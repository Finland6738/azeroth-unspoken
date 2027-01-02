-- The sessions of the comparison of two versions (CODE-1, Tests/compare_versions.py). They are written as a player's
-- moves, with the words of Tests/compare_client.lua (C): nothing here names the simulated client, and what a session does to
-- the addon goes through the commands, the events, the windows and the few public names gathered in `The addon` below.
--
-- A session: about = what it touches; player = the character (fields of the client); stages = one function for each
-- login, or { run = function, character = "name", player = {...}, language = "it" } to come back with another character of
-- the same account, or with the addon left in another language;
-- saved = a file of Tests/fixtures, account/character = saved data as Lua text, epoch = the clock at the start,
-- client = a function run before the addon loads; long = played only with --long.

---------------------------------------------------------------------------
-- The addon: the public names the sessions use besides the commands
---------------------------------------------------------------------------
local function Set(NS, key, value) C.Do("setting " .. key .. " " .. tostring(value), function() NS.Config:Set(key, value) end) end
-- a player who wants to hear everything: no pause between the lines, every event likely
local function Loud(NS, language)
	C.Escape()                      -- the welcome guide of a new install
	C.Cmd("cooldown 0")
	C.Cmd("intensity 100")
	if language then C.Cmd("language " .. language) end
end
local function Axes(who, axes)
	for _, a in ipairs({ "familiarity", "trust", "respect", "affection", "fear", "loyalty", "attraction" }) do
		if axes[a] then C.Cmd(("relationships set %s %s %s"):format(who, a, axes[a])) end
	end
end
local FRIEND = { affection = 60, trust = 40, familiarity = 50 }
local CLOSE = { affection = 85, trust = 75, familiarity = 80, loyalty = 60, respect = 60 }
-- the ambient dialogue with the NPC in front: opens it, gives the answers of the list and closes it
local function Dialogue(npc, answers)
	C.Talk(npc, "GOSSIP_SHOW", function()
		AzerothUnspoken_NPCDialogue()
		C.Pass(1)
		for _, n in ipairs(answers or { 1, 2 }) do AzerothUnspoken_NPCAnswer(n) C.Pass(2) end
	end)
	C.Cmd("talk close")
end
-- the flirt or the moment among the answers of the dialogue (kind "flirt" or "moment"): gives the first one
local function Flirt(NS, npc, kind)
	C.Talk(npc, "GOSSIP_SHOW", function()
		AzerothUnspoken_NPCDialogue()
		C.Pass(1)
		local s = NS.NPCAlive.session
		for i, c in ipairs(s and s.choices or {}) do
			if c.romance and (kind == "moment") == (c.moment ~= nil) then
				REC.Line("flirt    " .. tostring(c.label or c.text or i))
				AzerothUnspoken_NPCAnswer(i)
				C.Pass(3)
				break
			end
		end
	end)
	C.Cmd("romance why")
end
-- the popup of a moment: answers it (a date by its option) and closes it
local function Moment(NS, date)
	C.Do("popup " .. tostring(date or "yes"), function() NS.RomanceFrame:Choose(date) C.Pass(8) end)
	C.Do("popup close", function() NS.RomanceFrame:Close() C.Pass(1) end)
end
local function People(NS, kind, key)
	C.Do(("window person %s %s"):format(kind, tostring(key)), function() NS.RelationsFrame:SelectSubject(kind, key) C.Pass(0.5) end)
end

---------------------------------------------------------------------------
-- People met everywhere
---------------------------------------------------------------------------
local MALE, FEMALE = 2, 3
local function Goldshire()
	return {
		farley = C.Npc(295, "Innkeeper Farley", { sex = MALE, race = "Human" }),
		argus = C.Npc(514, "Smith Argus", { sex = MALE, race = "Human" }),
		corina = C.Npc(54, "Corina Steele", { sex = FEMALE, race = "Human" }),
		dughan = C.Npc(240, "Marshal Dughan", { sex = MALE, race = "Human", boss = true }),
		dobbs = C.Npc(253, "William Pestle", { sex = MALE }),
		allison = C.Npc(6740, "Innkeeper Allison", { sex = FEMALE, race = "Human" }),
		guard = C.Npc(68, "Stormwind City Guard", { sex = MALE, race = "Human" }),
	}
end

local ELANE = { name = "Elane", class = "MAGE", race = "Human", faction = "Alliance", sex = FEMALE, level = 12,
	zone = "Elwynn Forest", subzone = "Goldshire", mapID = 1429 }
local THARGA = { name = "Tharga", class = "WARRIOR", race = "Orc", faction = "Horde", sex = FEMALE, level = 30,
	zone = "Durotar", subzone = "Razor Hill", mapID = 1411 }

local SESSIONS = {
	-------------------------------------------------------------------------
	friends = {
		about = "levels, temperament, promises and oaths kept, late and broken, towns, titles, rivals, favours, nicknames, letters",
		player = ELANE,
		stages = {
			function(NS)
				local g = Goldshire()
				Loud(NS)
				C.Talk(g.farley)
				C.Talk(g.farley, "CONFIRM_BINDER", function() C.Event("HEARTHSTONE_BOUND") end)
				C.Buy(g.corina)
				C.Buy(g.argus)
				C.Talk(g.dobbs, "TRAINER_SHOW")
				C.Accept(g.dughan, 62)          -- a plain promise
				C.Accept(g.dughan, 76, true)    -- a quest the client does not show
				C.TurnIn(g.dughan, 62)
				C.Abandon(76)                   -- a promise broken
				for _, n in ipairs({ 295, 514, 54, 240, 253 }) do Axes("npc:" .. n, FRIEND) end
				C.Accept(g.dughan, 40)          -- an oath, kept
				C.Accept(g.farley, 41)          -- an oath, late
				C.Accept(g.argus, 42)           -- an oath, broken later
				C.Accept(g.corina, 43)          -- never done: let go
				C.TurnIn(g.dughan, 40)
				for _ = 1, 3 do C.Talk(g.farley) C.Buy(g.argus) C.Talk(g.corina) end
				Axes("npc:295", CLOSE)
				Axes("npc:240", CLOSE)
				C.Talk(g.farley) C.Talk(g.dughan)
				Axes("npc:253", { familiarity = 50, trust = 40, affection = 45 })
				for i = 1, 3 do C.Accept(g.dobbs, 100 + i) C.TurnIn(g.dobbs, 100 + i) end      -- a level reached by itself
				C.Accept(g.dobbs, 110)
				C.Fight(C.Npc(3128, "Wolf", { reaction = 2, hostile = true, ctype = "Beast", ctypeID = 1 }), { during = function() C.Abandon(110, "dialog") end })
				C.Cmd("relationships")          -- the window
				People(NS, "npc", 295)
				C.TurnIn(g.farley, 120)         -- things change while the window shows them
				C.Cmd("relationships set npc:295 respect 70")
				C.Cmd("relationships note npc:295 keeps the good ale for friends")
				People(NS, "npc", 514)
				C.Cmd("relationships")
				C.Cmd("relationships list")
				C.Cmd("relationships detail npc:295")
				C.Cmd("relationships detail npc:514")
				C.Go("Stormwind City", "Trade District", 1453, "screen")
				C.Talk(g.allison)               -- the rival noticed
				C.Talk(g.guard)
				C.Logout()
			end,
			{ language = "it", run = function(NS)
				local g = Goldshire()
				C.Days(9)
				C.Go("Elwynn Forest", "Lion's Pride Inn", 1429, "screen")
				C.Rest(true)
				C.Talk(g.farley)                -- the promise recalled
				C.TurnIn(g.farley, 41)          -- late: relief
				C.Talk(g.corina)
				C.Abandon(42, "dialog")         -- the oath broken
				C.Talk(g.argus)
				C.Talk(g.corina)
				for _ = 1, 4 do C.Talk(g.farley) C.Buy(g.corina) C.Talk(g.dughan) end
				C.Days(1)
				C.Talk(g.farley) C.Talk(g.dughan) C.Buy(g.corina)
				C.Go("Westfall", "Sentinel Hill", 1436)
				C.Go("Elwynn Forest", "Goldshire", 1429)
				C.Talk(g.dughan)
				C.Cmd("relationships detail npc:295")
				C.Cmd("relationships detail npc:240")
				C.Cmd("journal list")
				C.Cmd("relationships export")
				C.Escape()
				C.Days(130)                     -- promises forgotten, familiarity lost, a letter
				C.Event("PLAYER_ENTERING_WORLD", false, false)
				C.Wait(60)
				C.Talk(g.farley) C.Talk(g.dughan) C.Talk(g.argus)
				C.Cmd("journal")
				C.Cmd("journal")
				C.Cmd("relationships list")
				C.Confirm("relationships remove npc:253")
				C.Confirm("relationships reset npcs")
				C.Cmd("relationships list")
			end },
		},
	},

	-------------------------------------------------------------------------
	players = {
		about = "people added, edited, removed, proposed, observed, recognised; GUID; nameplates; the account's list; every word of the command",
		player = ELANE,
		stages = {
			{ character = "Elane", run = function(NS)
				local aldric = C.Player("Aldric", "0000AAAA", { realm = "Stormrage" })
				local brenna = C.Player("Brenna", "0000BBBB", { realm = "Stormrage", race = "Dwarf", class = "PRIEST", sex = FEMALE })
				local corvin = C.Player("Corvin", "0000CCCC", { realm = "Stormrage", class = "ROGUE" })
				Loud(NS)
				C.Cmd("relationships people")
				C.Cmd("relationships add Aldric-Stormrage")
				C.Cmd("relationships add Aldric-Stormrage")
				C.Cmd("relationships add 123")
				C.Cmd("relationships add Elane-TestRealm")
				C.Cmd("relationships add Dara-Stormrage")
				C.Cmd("relationships add Dara-Kirintor")
				C.Cmd("relationships note Aldric a good healer, always late")
				C.Cmd("relationships tags Aldric healer, friend, guild")
				C.Cmd("relationships label Aldric mentor")
				C.Cmd("relationships label Aldric friend")
				C.Cmd("relationships set Aldric trust 60")
				C.Cmd("relationships set Aldric courage 60")
				C.Cmd("relationships set Aldric affection 999")
				C.Cmd("relationships feeling Aldric trust gratitude")
				C.Cmd("relationships feeling Aldric trust preset")
				C.Cmd("relationships feeling Aldric anger")
				C.Cmd("relationships feeling Aldric none")
				C.Cmd("relationships detail Aldric")
				C.Cmd("relationships detail Dara")          -- two of them
				C.Cmd("relationships detail Nobody")
				C.Cmd("who trait temperament cheerful")
				C.Group(aldric, brenna)
				C.Cmd("relationships people")
				C.Cmd("relationships")
				People(NS, "player", "Aldric-Stormrage")
				C.Cmd("relationships tags Aldric healer, late")
				C.Event("CHAT_MSG_WHISPER_INFORM", "a private word", "Edda-Stormrage")
				C.Cmd("relationships")
				C.Cmd("relationships dismiss Brenna")
				C.Cmd("relationships dismiss Nobody")
				C.Group()
				C.Event("CHAT_MSG_WHISPER_INFORM", "a private word", "Corvin-Stormrage")
				C.Talk(corvin, "TRADE_SHOW")
				C.Cmd("relationships add Corvin")
				C.Event("DUEL_REQUESTED", "Aldric-Stormrage")
				C.Event("PARTY_INVITE_REQUEST", "Aldric-Stormrage", false, false, true, true, false, "Player-1-0000AAAA", false)
				C.Event("CHAT_MSG_TEXT_EMOTE", "Aldric bows before you.", "Aldric-Stormrage")
				Set(NS, "relations.recognizeTarget", true)
				C.Target(aldric)
				C.Cmd("who trait temperament cheerful")
				C.Cmd("who")
				C.Target(C.Player("Aldric", "0000AAA2", { realm = "Stormrage" }))     -- the same name, another GUID
				C.Cmd("relationships identity")
				C.Cmd("relationships identity accept Nobody")
				C.Cmd("relationships identity keep Aldric")
				C.Target(C.Player("Aldo", "0000AAAA", { realm = "Stormrage" }))       -- the same GUID, another name
				C.Target(brenna)
				C.Cmd("relationships add Brenna-Stormrage")
				C.Cmd("relationships add Corvin-Stormrage")
				C.Target(corvin) C.Target(C.Player("Corvin", "0000CCC2", { realm = "Stormrage" }))      -- two questions at once
				C.Cmd("relationships identity")
				C.Cmd("relationships identity accept Aldric")
				C.Cmd("relationships detail Aldo")
				C.Cmd("relationships guid off")
				C.Cmd("relationships guid on")
				C.Confirm("relationships guid clear")
				C.Confirm("relationships proximity on")
				C.Wait(3)
				local aldo = C.Player("Aldo", "0000AAAA", { realm = "Stormrage" })
				C.Plate(1, aldo) C.Plate(2, corvin) C.Over(corvin) C.Plate(3, C.Player("Somebody", "0000FFFF"))
				C.Talk(corvin, "TRADE_SHOW")
				C.Secret("mouseover", true) C.Over(aldric) C.Secret("mouseover", false)
				C.Cmd("relationships proximity off")
				C.Cmd("relationships auto on")
				C.Group(C.Player("Edda", "0000EEEE"), aldric)
				C.Cmd("relationships auto off")
				C.Cmd("relationships auto")
				C.Group()
				C.Confirm("relationships forget Aldo")
				C.Cmd("relationships scope Aldo shared")
				C.Cmd("relationships share all")
				C.Cmd("relationships share copy")
				C.Confirm("relationships share on")
				C.Cmd("relationships share")
				C.Cmd("relationships share all")
				C.Cmd("relationships scope Aldo shared")
				C.Cmd("relationships scope Aldo nowhere")
				C.Cmd("relationships")
				People(NS, "player", "Aldo-Stormrage")
				C.Cmd("relationships")
				C.Cmd("relationships note Corvin met by the trade post")
				C.Cmd("relationships scope Dara-Kirintor character")
				C.Cmd("relationships export")
				C.Escape()
				C.Cmd("relationships dance")
				C.Cmd("relationships reset everything")
				C.Logout()
			end },
			{ character = "Torvin", language = "it", player = { name = "Torvin", class = "WARRIOR", race = "Dwarf", sex = MALE, level = 8, zone = "Dun Morogh",
				subzone = "Kharanos", mapID = 1426 }, run = function(NS)
				local aldo = C.Player("Aldo", "0000AAAA", { realm = "Stormrage" })
				Loud(NS)
				C.Cmd("relationships list")
				C.Cmd("relationships detail Aldo")
				local firebrew = C.Npc(5111, "Innkeeper Firebrew", { sex = MALE, race = "Dwarf" })
				C.Talk(firebrew)
				C.Cmd("relationships detail npc:5111")
				C.Group(aldo)                                -- known through the account's list
				C.Cmd("relationships note Aldo shares his ale")
				C.Cmd("relationships tags Aldo ale")
				C.Cmd("relationships scope Aldo character")
				C.Cmd("relationships set Aldo trust 20")
				C.Cmd("relationships scope Aldo shared")
				C.Cmd("relationships share copy")
				C.Confirm("relationships remove Corvin")
				C.Cmd("relationships")
				C.Cmd("relationships")
				C.Logout()
			end },
			{ character = "Elane", language = "en", run = function(NS)
				C.Cmd("relationships list")
				C.Cmd("relationships detail Aldo")
				C.Cmd("relationships share off")
				C.Cmd("relationships list")
				C.Confirm("relationships share on")
				C.Confirm("relationships reset shared")
				C.Confirm("relationships reset players")
				C.Confirm("relationships reset")
				C.Cmd("relationships list")
				Set(NS, "modules.relations", false)
				C.Cmd("relationships list")
			end },
		},
	},

	-------------------------------------------------------------------------
	names = {
		about = "a client without realms: names and surnames, the saved names of older releases converted, two people with one name",
		player = { name = "Anna", surname = "Bell", forever = true, class = "PRIEST", race = "Human", faction = "Alliance", sex = FEMALE, level = 20,
			zone = "Elwynn Forest", subzone = "Goldshire", mapID = 1429 },
		account = [[{["schemaVersion"]=7,["settings"]={["relations"]={["sharePlayers"]=true}},["sharedPlayers"]={["version"]=1,["players"]={
			["Oren-Vale"]={["source"]="user",["user"]={["note"]="from the account",["tags"]={[1]="smith"}}},
			["Mira Stone"]={["source"]="user",["user"]={["label"]="friend"}}}}}]],
		character = [[{["relationships"]={["version"]=13,["npcs"]={},["players"]={
			["Oren-Vale"]={["source"]="user",["user"]={["note"]="an old note",["axes"]={["trust"]=40}},["seen"]={["first"]=100,["last"]=300,["count"]=3,["kinds"]={["group"]=3},["facts"]={[1]={["k"]="group",["t"]=300}},["guid"]="Player-1-0000AAAA"}},
			["Oren Vale"]={["source"]="auto",["user"]={["note"]="another note",["tags"]={[1]="guild"}},["seen"]={["first"]=50,["last"]=200,["count"]=2,["kinds"]={["trade"]=2},["facts"]={[1]={["k"]="trade",["t"]=200}}}},
			["Mira-Stone"]={["source"]="user",["user"]={},["seen"]={["first"]=10,["last"]=20,["count"]=1,["kinds"]={["group"]=1},["facts"]={},["guid"]="Player-1-0000BBBB"}},
			["Mira Stone"]={["source"]="user",["user"]={},["seen"]={["first"]=10,["last"]=20,["count"]=1,["kinds"]={["group"]=1},["facts"]={},["guid"]="Player-1-0000BBB2"}},
			["Solo"]={["source"]="user",["user"]={["label"]="rival"},["seen"]={["first"]=10,["last"]=20,["count"]=1,["kinds"]={["group"]=1},["facts"]={}}}},
			["oldNames"]={["Oren-Vale-Forever"]={{["key"]="Oren-Vale",["t"]=90,["rec"]={["source"]="user",["user"]={["note"]="older still"}}}},["Gone-Away-Forever"]={{["key"]="Gone-Away",["t"]=90,["rec"]={["source"]="user",["user"]={}}}}}}}]],
		stages = {
			function(NS)
				Loud(NS)
				C.Cmd("relationships list")
				C.Cmd("relationships detail oren vale")
				C.Cmd("relationships detail Oren")
				C.Cmd("relationships detail Mira")
				C.Cmd("relationships add Anna Bell")
				C.Cmd("relationships add Anna Stone")
				C.Cmd("relationships note Anna Stone a friend of the road")
				C.Group(C.Player("Anna", "0000DDDD", { surname = "Marsh" }), C.Player("Oren", "0000AAAA", { surname = "Vale" }))
				C.Cmd("relationships note Anna Marsh is a good healer")      -- whose note is it?
				C.Cmd("relationships note Anna Marsh is a good healer")
				C.Cmd("relationships people")
				C.Cmd("relationships add Anna Marsh")
				C.Target(C.Player("Oren", "0000AAAA", { surname = "Vale" }))
				C.Event("CHAT_MSG_TEXT_EMOTE", "Oren Vale waves at you.", "Oren Vale")
				C.Event("CHAT_MSG_WHISPER_INFORM", "a word", "Lena Frost")
				C.Cmd("relationships")
				People(NS, "player", "Oren-Vale-Forever")
				C.Cmd("relationships")
				C.Cmd("relationships export")
				C.Escape()
				C.Cmd("relationships scope Oren Vale character")
				C.Logout()
			end,
			{ language = "it", run = function(NS)
				C.Cmd("relationships list")
				C.Cmd("relationships feeling Oren Vale trust")
				C.Target(C.Player("Oren", "0000AAAA", { surname = "Hale" }))     -- a new surname
				C.Cmd("relationships identity accept Oren")
				C.Confirm("relationships remove Anna Stone")
				C.Confirm("relationships forget Oren Hale")
				C.Confirm("relationships guid clear")
				C.Cmd("relationships list")
			end },
		},
	},

	-------------------------------------------------------------------------
	foes = {
		client = function() C.Verses() end,
		about = "attacks, betrayals, witnesses, grudges, a town that remembers, the host of the hearth, a nemesis and its fall",
		player = THARGA,
		stages = {
			function(NS)
				local grosk = C.Npc(6928, "Innkeeper Grosk", { sex = MALE, race = "Orc", faction = "Horde" })
				local gor = C.Npc(3143, "Gar'Thok", { sex = MALE, race = "Orc", faction = "Horde", boss = true })
				local smith = C.Npc(3165, "Ghrawt", { sex = MALE, faction = "Horde" })
				Loud(NS)
				C.Set("bind", "Razor Hill")
				C.Talk(grosk, "CONFIRM_BINDER", function() C.Event("HEARTHSTONE_BOUND") end)
				C.Talk(grosk) C.Talk(gor) C.Buy(smith)
				-- your own people: a betrayal, seen
				C.Fight(C.Npc(3165, "Ghrawt", { reaction = 5, hostile = true, faction = "Horde" }), { first = "swing",
					plates = { C.Npc(3143, "Gar'Thok", { reaction = 5, near = true, faction = "Horde" }), C.Npc(99, "Grunt", { reaction = 5, near = true }) } })
				C.Talk(smith)
				C.Cmd("relationships detail npc:3165")
				C.Talk(gor)
				-- someone neutral, killed by the pet's hand, and one who struck first
				C.Fight(C.Npc(3339, "Captain Thalo'thas", { reaction = 4, hostile = true, cls = "elite" }), { first = "spell", kill = "me" })
				C.Fight(C.Npc(3340, "Drifter", { reaction = 4, hostile = true }), { first = "them", kill = "other" })
				C.Fight(C.Npc(3341, "Wild Boar", { reaction = 2, hostile = true, ctype = "Beast", ctypeID = 1 }), { kill = "me", low = true })
				-- the other faction
				C.Go("Elwynn Forest", "Goldshire", 1429, "screen")
				C.Fight(C.Npc(240, "Marshal Dughan", { reaction = 2, hostile = true, faction = "Alliance", race = "Human", boss = true }), { first = "swing", kill = "me",
					plates = { C.Npc(68, "Guard", { reaction = 2, threat = 3, faction = "Alliance" }) } })
				C.Talk(C.Npc(295, "Innkeeper Farley", { sex = MALE, race = "Human" }))
				C.Talk(C.Npc(240, "Marshal Dughan", { sex = MALE, race = "Human" }))
				C.Cmd("relationships list")
				-- home after a long road
				C.Days(7)
				C.Go("Durotar", "Razor Hill", 1411, "screen")
				C.Rest(true)
				C.Wait(700)
				C.Talk(grosk)
				C.Rest(false)
				-- the host struck
				C.Fight(C.Npc(6928, "Innkeeper Grosk", { reaction = 5, hostile = true, faction = "Horde" }), { first = "swing" })
				C.Talk(grosk)
				C.Cmd("relationships detail npc:6928")
				-- a nemesis: three defeats
				local grim = C.Npc(5001, "Grimtusk", { reaction = 2, hostile = true, cls = "rareelite", race = nil })
				for _ = 1, 3 do
					C.Fight(grim, { first = "them", die = true })
					C.Revive()
					C.Wait(120)
				end
				C.Cmd("stories")
				C.Logout()
			end,
			{ language = "it", run = function(NS)
				C.Days(200)
				local grim = C.Npc(5001, "Grimtusk", { reaction = 2, hostile = true, cls = "rareelite", spawn = "0000A2E9B7" })
				C.Target(grim)
				C.Wait(5)
				C.Fight(grim, { first = "swing", kill = "me" })
				C.Wait(120)
				C.Cmd("stories list")
				C.Cmd("songbook")
				C.Cmd("songbook")
				C.Cmd("journal list")
				Set(NS, "relations.eternalGrudge", false)
				local smith = C.Npc(3165, "Ghrawt", { sex = MALE, faction = "Horde" })
				C.Talk(smith) C.Buy(smith) C.Accept(smith, 801) C.TurnIn(smith, 801)
				C.Cmd("relationships detail npc:3165")
				C.Cmd("relationships")
				People(NS, "npc", 3165)
				C.Cmd("relationships")
				-- another nemesis, met in a fight seen from afar
				C.Fight(C.Npc(5002, "Gravemaw", { reaction = 2, hostile = true, cls = "elite" }), { first = "them", die = true })
				C.Revive()
				C.Instance("party", "Ragefire Chasm", 389)
				C.Fight(C.Npc(5003, "Oggleflint", { reaction = 2, hostile = true, cls = "elite" }), { first = "them", die = true })
				C.Revive()
				C.Instance(nil)
				C.Cmd("relationships export")
			end },
		},
	},

	-------------------------------------------------------------------------
	hunter = {
		client = function() C.Verses() end,
		about = "the companion: bond, moods, call and dismissal, a new name, its death and lament; grief for an NPC and an ally; letters",
		player = { name = "Rokhan", class = "HUNTER", race = "Troll", faction = "Horde", sex = MALE, level = 40, zone = "The Barrens", subzone = "The Crossroads", mapID = 1413 },
		stages = {
			function(NS)
				local boorand = C.Npc(3934, "Innkeeper Boorand Plainswind", { sex = MALE, race = "Tauren" })
				local fang = C.PetUnit("Fang", "Pet-0-3134-0-6-3128-0000F0E9A1", "Wolf")
				local ally = C.Player("Zelda", "0000AAAA", { faction = "Horde", race = "Troll" })
				Loud(NS)
				C.Pet(fang, 3)
				C.PetMood(1) C.Wait(1000) C.PetMood(3) C.PetMood(2)
				C.Days(0.1) C.Wait(60)
				C.Pet(nil)
				C.Wait(30)
				C.Pet(fang, 2)
				for _ = 1, 5 do C.Wait(36000) end
				C.Do("pet renamed", function() fang.name = "Fangor" C.Event("UNIT_NAME_UPDATE", "pet") end)
				C.Fight(C.Npc(3128, "Scorpid", { reaction = 2, hostile = true, ctype = "Beast", ctypeID = 1 }), { kill = "pet" })
				C.Talk(boorand) C.Talk(boorand)
				Axes("npc:3934", CLOSE)
				C.Talk(boorand)
				C.Do("pet dies", function() fang.dead = true C.Event("UNIT_DIED", fang.guid) C.Pass(10) end)
				C.Wait(30)
				C.Group(ally)
				C.Cmd("relationships add Zelda-Stormrage")
				Axes("Zelda-Stormrage", { trust = 80, affection = 80 })
				C.Target(ally)
				C.Dies(ally)
				C.Wait(20)
				C.Group()
				C.Target(boorand)
				C.Dies(boorand)
				C.Wait(60)
				C.Cmd("songbook")
				C.Cmd("songbook")
				C.Cmd("journal list")
				for _, tab in ipairs({ "memories", "places", "flags", "session", "stories", "songbook" }) do
					C.Do("window journal " .. tab, function() NS.JournalFrame:Open(tab) C.Pass(0.5) end)
				end
				C.Cmd("journal")
				C.Logout()
			end,
			{ language = "it", run = function(NS)
				local cat = C.PetUnit("Ombra", "Pet-0-3134-0-6-3425-0000F0E9A2", "Cat")
				C.Pet(cat, 1)
				C.Wait(20000)
				C.Wait(30000)
				C.Event("PLAYER_LEAVING_WORLD")
				C.Days(30)
				C.Event("PLAYER_ENTERING_WORLD", false, false)
				C.Wait(30)
				Set(NS, "relations.companion", false)
				C.Pet(nil)
				C.Days(40)                     -- a letter waits at the login
				C.Event("PLAYER_ENTERING_WORLD", true, false)
				C.Wait(30)
				C.Cmd("journal list")
				C.Cmd("debug")
			end },
		},
	},

	-------------------------------------------------------------------------
	romance = {
		client = function() C.Install("AzerothUnspoken_Romance18") end,
		about = "flirts welcomed, cold and refused, the declaration, dates, the vow, jealousy, the break-up, the same sex, those left out, the older slow romance",
		player = { name = "Edric", class = "PALADIN", race = "Human", faction = "Alliance", sex = MALE, level = 30, zone = "Stormwind City", subzone = "Trade District", mapID = 1453, resting = true },
		stages = {
			function(NS)
				local allison = C.Npc(6740, "Innkeeper Allison", { sex = FEMALE, race = "Human" })
				local corina = C.Npc(54, "Corina Steele", { sex = FEMALE, race = "Human" })
				local farley = C.Npc(295, "Innkeeper Farley", { sex = MALE, race = "Human" })
				local child = C.Npc(14305, "Human Orphan", { sex = FEMALE, race = "Human" })
				Loud(NS)
				C.Cmd("romance")
				C.Cmd("romance on")
				C.Cmd("relationships attraction on")
				C.Cmd("romance")
				C.Cmd("romance tone intimate")
				C.Cmd("romance tone explicit")
				C.Confirm("romance adult on")
				C.Cmd("romance tone explicit")
				C.Cmd("romance adult")
				C.Cmd("romance adult off")
				C.Cmd("romance tone wild")
				C.Cmd("romance tone courteous")
				C.Cmd("soul optimism high")
				C.Cmd("soul altruism low")
				C.Cmd("romance why")
				for _, n in ipairs({ allison, corina, farley, child }) do C.Talk(n) end
				Axes("npc:6740", FRIEND) Axes("npc:54", FRIEND) Axes("npc:295", FRIEND) Axes("npc:14305", FRIEND)
				Dialogue(allison)
				C.Target(allison)
				C.Cmd("who trait temperament cheerful")
				for _ = 1, 4 do Flirt(NS, allison, "flirt") C.Days(0.3) end
				Flirt(NS, child, "flirt")
				for _ = 1, 5 do Flirt(NS, farley, "flirt") C.Days(1.2) end
				Axes("npc:54", { affection = 20, trust = 20, familiarity = 40 })      -- an acquaintance: colder answers
				for _ = 1, 5 do Flirt(NS, corina, "flirt") C.Days(1) end
				Axes("npc:54", FRIEND)
				local stranger = C.Npc(1302, "Bernard Gump", { sex = FEMALE })
				C.Target(stranger)
				C.Talk(stranger)
				C.Cmd("talk role merchant")
				C.Cmd("talk role king")
				Axes("npc:1302", FRIEND)
				Flirt(NS, stranger, "flirt")
				C.Cmd("relationships set npc:6740 attraction 55")
				Axes("npc:6740", CLOSE)
				C.Target(allison)
				C.Cmd("romance")                 -- the declaration, if it is due
				Moment(NS)
				Flirt(NS, allison, "moment")
				Moment(NS)
				C.Days(4)
				C.Cmd("romance")
				Moment(NS)
				C.Days(8)
				C.Cmd("romance")
				Moment(NS)
				C.Target(nil)
				C.Cmd("relationships")
				People(NS, "npc", 6740)
				C.Cmd("relationships")
				C.Logout()
			end,
			{ language = "it", run = function(NS)
				local allison = C.Npc(6740, "Innkeeper Allison", { sex = FEMALE, race = "Human" })
				local corina = C.Npc(54, "Corina Steele", { sex = FEMALE, race = "Human" })
				C.Days(2)
				C.Target(allison)
				C.Cmd("relationships set npc:6740 attraction 70")
				C.Cmd("romance") Moment(NS, "walk")
				C.Days(1)
				C.Set("hour", 23)
				C.Cmd("romance tone intimate")
				C.Cmd("romance") Moment(NS, "supper")
				C.Days(1)
				C.Confirm("romance adult on")
				C.Cmd("romance tone explicit")
				C.Cmd("romance") Moment(NS, "night")
				Flirt(NS, allison, "flirt")
				C.Cmd("romance adult off")
				C.Cmd("relationships set npc:6740 attraction 95")
				C.Cmd("relationships set npc:6740 affection 95")
				C.Cmd("relationships set npc:6740 loyalty 95")
				C.Talk(allison)
				C.Cmd("romance") Moment(NS)      -- the vow
				C.Target(nil)
				-- someone else: jealousy
				C.Cmd("relationships set npc:54 attraction 30")
				for _ = 1, 4 do Flirt(NS, corina, "flirt") C.Days(1) end
				C.Talk(allison)
				Flirt(NS, allison, "flirt")
				C.Cmd("romance")
				C.Cmd("romance end")
				C.Wait(4)
				C.Cmd("romance end")
				C.Talk(allison)
				Flirt(NS, allison, "flirt")
				C.Days(31)
				C.Talk(allison)
				-- the slow romance without the popup
				C.Cmd("romance off")
				C.Cmd("relationships set npc:54 attraction 90")
				C.Cmd("relationships set npc:54 affection 95")
				C.Cmd("relationships set npc:54 trust 90")
				C.Cmd("relationships set npc:54 loyalty 90")
				C.Talk(corina) C.Accept(corina, 91) C.TurnIn(corina, 91) C.Talk(corina)
				C.Cmd("relationships detail npc:54")
				C.Cmd("relationships attraction off")
				C.Cmd("romance")
				C.Cmd("romance end")
				C.Cmd("romance dance")
				C.Cmd("journal list")
			end },
		},
	},

	-------------------------------------------------------------------------
	stories = {
		about = "the story arcs from the first step to the last, and every word of /au stories",
		player = { name = "Naru", class = "DRUID", race = "Tauren", faction = "Horde", sex = FEMALE, level = 11, zone = "Mulgore", subzone = "Bloodhoof Village", mapID = 1412 },
		stages = {
			function(NS)
				Loud(NS)
				C.Cmd("stories")
				C.Cmd("stories max 5")
				C.Cmd("stories max 2")
				C.Level(12)
				C.Go("The Barrens", "The Crossroads", 1413)
				C.Wait(60)
				C.Go("Mulgore", "Bloodhoof Village", 1412)          -- the path
				C.Wait(150)
				C.Go("Mulgore", "Red Rocks", 1412)
				C.Cmd("stories")
				C.Cmd("stories choose path")
				C.Cmd("stories choose path gratitude")
				C.Wait(90)
				local kauth = C.Npc(6747, "Innkeeper Kauth", { sex = MALE, race = "Tauren" })
				C.Talk(kauth)
				C.Cmd("relationships set npc:6747 familiarity 60")
				C.Buy(kauth)                                        -- a known face, now that the trade is known too
				C.Days(0.1) C.Wait(4000)
				C.Talk(kauth)
				C.Cmd("stories journal")
				C.Cmd("journal")
				C.Cmd("stories choose knownface thank")
				C.Wait(4000)
				C.Talk(kauth)
				C.Go("The Barrens", "The Crossroads", 1413)
				C.Fight(C.Npc(3128, "Scorpid", { reaction = 2, hostile = true }), { die = true })      -- the place of the fall
				C.Revive()
				C.Go("Mulgore", "", 1412)
				C.Wait(2000)
				C.Go("The Barrens", "The Crossroads", 1413)
				C.Cmd("stories choose fallen onward")
				C.Wait(400)
				C.Level(13)
				C.Cmd("stories list")
				C.Logout()
			end,
			{ language = "it", run = function(NS)
				C.Cmd("soul avoid war")
				C.Go("Thunder Bluff", "", 1456, "screen")
				C.Go("Orgrimmar", "Valley of Strength", 1454, "screen")      -- the capitals
				C.Go("Undercity", "", 1458, "screen")
				C.Wait(700)
				C.Cmd("stories choose capitals crossroads")
				C.Go("Tirisfal Glades", "", 1420)
				C.Wait(90)
				C.Go("Tirisfal Glades", "Brill", 1420)
				C.Cmd("stories status")
				C.Cmd("stories suspend fallen")
				C.Cmd("stories resume fallen")
				C.Cmd("stories skip fallen")
				C.Cmd("stories start fallen")
				C.Cmd("stories disable path")
				C.Cmd("stories enable path")
				C.Cmd("stories start path")
				C.Cmd("stories start nothing")
				C.Cmd("stories suspend all")
				C.Cmd("stories skip all")
				C.Cmd("stories start all")
				C.Cmd("stories disable all")
				C.Cmd("stories enable all")
				C.Cmd("stories off")
				C.Cmd("stories")
				C.Cmd("stories on")
				C.Cmd("stories dance")
				C.Do("stories check", function() for _, p in ipairs((NS.StoryArcs:Check())) do REC.Line("problem  " .. tostring(p)) end end)
			end },
		},
	},

	-------------------------------------------------------------------------
	newcomer = {
		about = "a new character: the first login, the soul, the emotion, the journal and its places, the chat, travel, weather, combat",
		player = { name = "Ulla", class = "SHAMAN", race = "Orc", faction = "Horde", sex = FEMALE, level = 1, zone = "Durotar", subzone = "Valley of Trials", mapID = 1411 },
		stages = {
			function(NS)
				C.Wait(10)
				C.Escape()
				Loud(NS)
				C.Cmd("help all")
				for _, w in ipairs({ "soul", "soul list", "soul archetype paladin", "soul archetype nobody", "soul optimism high", "soul optimism 20", "soul optimism none", "soul irony",
					"soul culture", "soul culture orc", "soul culture none", "soul avoid death", "soul avoid", "soul avoid none", "soul temperament fierce", "soul temperament", "soul temperament none", "soul trp3 on", "soul trp3 off", "soul dance" }) do C.Cmd(w) end
				C.Ask("soul archetypes", function() return NS.Personality:Summary() end)
				C.Cmd("soul")
				C.Cmd("soul")
				C.Go("Durotar", "Razor Hill", 1411)
				C.Level(2)
				C.Fight(C.Npc(3098, "Mottled Boar", { reaction = 4, hostile = true, ctype = "Beast", ctypeID = 1 }), { kill = "me", low = true })
				C.Cmd("emotion")
				C.Fight(C.Npc(3099, "Dire Boar", { reaction = 2, hostile = true }), { first = "them", die = true })
				C.Cmd("emotion")
				C.Revive()
				for _, w in ipairs({ "greet", "farewell", "toast", "muse", "threat", "battlecry", "victory", "pray", "thanks", "jest" }) do C.Cmd(w .. " Thrall") end
				C.Cmd("mode preview")
				C.Cmd("greet") C.Cmd("another") C.Cmd("speak") C.Cmd("greet") C.Cmd("cancel")
				C.Cmd("mode private")
				C.Set("weather", { type = 1, intensity = 0.6 })
				C.Event("WEATHER_CHANGED")
				C.Go("Orgrimmar", "Valley of Strength", 1454, "screen")
				C.Rest(true)
				C.Set("onTaxi", true)
				C.Event("PLAYER_CONTROL_LOST") C.Go("The Barrens", "", 1413)
				C.Set("onTaxi", false)
				C.Event("PLAYER_CONTROL_GAINED") C.Wait(20)
				C.Go("Durotar", "Razor Hill", 1411, "screen")
				for _, w in ipairs({ "journal list", "journal places", "journal flag saw_the_sea", "journal flag saw_the_sea", "journal flag again", "journal flag", "journal pin 1", "journal pin 1", "journal delete 99", "journal export" }) do C.Cmd(w) end
				C.Escape()
				C.Cmd("journal")
				C.Cmd("journal")
				C.Confirm("journal delete 2")
				C.Confirm("journal forget Durotar")
				C.Cmd("journal forget Nowhere")
				C.Cmd("journal dance")
				C.Logout()
			end,
			function(NS)
				C.Cmd("language it")
				C.Days(20)
				C.Event("PLAYER_ENTERING_WORLD", true, false)
				C.Wait(30)
				C.Go("The Barrens", "Ratchet", 1413)
				C.Go("Durotar", "Razor Hill", 1411)
				C.Go("Durotar", "Sen'jin Village", 1411)
				C.Instance("party", "Ragefire Chasm", 389)
				C.Event("ENCOUNTER_START", 1443, "Adarogg", 1)
				C.Event("ENCOUNTER_END", 1443, "Adarogg", 1, 5, 1)
				C.Instance(nil)
				C.Dies(C.Npc(1, "Someone"))
				Dialogue(C.Npc(6929, "Innkeeper Gryshka", { sex = FEMALE, race = "Orc" }), { 1, 2, 1 })
				Dialogue(C.Npc(3313, "Trak'gen", { sex = MALE, race = "Orc" }))
				C.Cmd("talk test jovial") C.Cmd("talk close")
				C.Cmd("talk status") C.Cmd("who") C.Cmd("place") C.Cmd("stats") C.Cmd("narrator history")
				C.Cmd("emotion off") C.Cmd("emotion on") C.Cmd("emotion reset")
				C.Confirm("journal reset ordinary") C.Confirm("journal reset flags") C.Confirm("journal reset places") C.Cmd("journal reset things")
				C.Confirm("journal reset")
				C.Confirm("soul neutral")
				Set(NS, "modules.memory", false)
				C.Cmd("journal list")
				C.Cmd("memory")
				C.Cmd("off") C.Cmd("greet") C.Cmd("on") C.Cmd("greet")
				C.Cmd("pause") C.Cmd("greet") C.Cmd("pause")
				C.Cmd("debug full")
			end,
		},
	},

	-------------------------------------------------------------------------
	-- The gates: the same notice falls due in every state a gate may ask about (C.Everywhere). Seven copies of the gate live in five
	-- files and do not ask the same questions: these sessions say what each one does today.
	-------------------------------------------------------------------------
	["gates-people"] = {
		about = "the gates of Relationships.lua: a new level, a promise broken, a nickname and a favour, the private vow, in every state",
		player = ELANE,
		stages = {
			function(NS)
				Loud(NS)
				C.Cmd("relationships attraction on")
				local function Folk(first, i, sex) return C.Npc(first + i, "Neighbour " .. (first + i), { sex = sex or FEMALE, spawn = ("0000A2%04d"):format(first + i) }) end
				-- a level reached by a quest handed in (held during a fight)
				C.Everywhere(NS, function(i)
					local who = Folk(81000, i)
					C.Talk(who)
					Axes("npc:" .. (81000 + i), { familiarity = 10, trust = 12, affection = 10, respect = 5 })
					C.TurnIn(who, 8100 + i)
				end)
				-- a level held during a fight that ends under a film
				local late = Folk(81000, 20)
				C.Talk(late)
				Axes("npc:81020", { familiarity = 10, trust = 12, affection = 10, respect = 5 })
				C.In(NS, "in a fight", function()
					C.TurnIn(late, 8120)
					C.Do("a film starts", function() P.cinematic = true end)
				end)
				C.Do("the film ends", function() P.cinematic = false C.Pass(5) end)
				-- a word not kept
				C.Everywhere(NS, function(i)
					local who = Folk(82000, i)
					C.Accept(who, 8200 + i)
					C.Abandon(8200 + i, "dialog")
				end)
				-- a friend with a nickname to give, then one with a favour to ask
				local close, friend = Folk(83000, 1), Folk(83000, 2)
				C.Talk(close) C.Talk(friend)
				Axes("npc:83001", CLOSE)
				Axes("npc:83002", { familiarity = 50, trust = 40, affection = 45, respect = 20 })
				C.Everywhere(NS, function() C.Talk(close) end)
				C.Everywhere(NS, function() C.Talk(friend) end)
				for _ = 1, 6 do C.Talk(friend) end
				-- the vow, once for each person: it is kept in the journal whether it can be said or not
				C.Cmd("romance off")
				C.Everywhere(NS, function(i)
					local who = Folk(84000, i, MALE)
					C.Talk(who)
					Axes("npc:" .. (84000 + i), { familiarity = 90, trust = 90, affection = 95, loyalty = 95, respect = 80, attraction = 90 })
					C.TurnIn(who, 8400 + i)
				end)
			end,
		},
	},
	["gates-romance"] = {
		about = "the gate of Romance.lua: the beloved who heard of a flirt, and the end of a romance, in every state",
		player = { name = "Edric", class = "PALADIN", race = "Human", faction = "Alliance", sex = MALE, level = 30, zone = "Stormwind City", subzone = "Trade District", mapID = 1453, resting = true },
		stages = {
			function(NS)
				local allison = C.Npc(6740, "Innkeeper Allison", { sex = FEMALE, race = "Human" })
				local other = C.Npc(1302, "Bernarda Gump", { sex = FEMALE, race = "Human" })
				Loud(NS)
				C.Cmd("romance on")
				C.Cmd("relationships attraction on")
				C.Cmd("romance tone courteous")
				C.Cmd("soul optimism high")
				C.Talk(allison) C.Buy(other)               -- a shop opened: her trade is known, and with it her dialogue
				local function Beloved()                    -- from a stranger to the vow
					Axes("npc:6740", { familiarity = 80, trust = 75, affection = 85, loyalty = 60, respect = 60, attraction = 55 })
					C.Talk(allison)
					Flirt(NS, allison, "moment")
					Moment(NS)
					C.Days(1)
					Axes("npc:6740", { trust = 95, affection = 95, loyalty = 95, attraction = 95 })
					C.Target(allison)
					C.Talk(allison)
					C.Cmd("romance")
					Moment(NS)
					C.Target(nil)
				end
				Axes("npc:1302", { familiarity = 60, trust = 60, affection = 60, attraction = 60 })
				Beloved()
				C.Everywhere(NS, function() C.Talk(allison) end, function()
					C.Days(1)
					Flirt(NS, other, "flirt")
				end)
				C.Everywhere(NS, function() C.Cmd("romance end") C.Wait(4) C.Cmd("romance end") end, function(i)
					if i > 1 then C.Days(31) Beloved() end
				end)
			end,
		},
	},
	["gates-companion"] = {
		client = function() C.Verses() end,
		about = "the gate of Companion.lua: a lament for a companion and a letter at the login, in every state",
		player = { name = "Rokhan", class = "HUNTER", race = "Troll", faction = "Horde", sex = MALE, level = 40, zone = "The Barrens", subzone = "The Crossroads", mapID = 1413 },
		stages = {
			function(NS)
				Loud(NS)
				local fang = C.PetUnit("Fang", "Pet-0-3134-0-6-3128-0000F0E9A1", "Wolf")
				C.Pet(fang, 3)
				C.Everywhere(NS, function()
					C.Do("pet back", function() fang.dead = nil C.Event("UNIT_PET", "player") end)
					C.Wait(20)
					C.Do("pet dies", function() fang.dead = true C.Event("UNIT_DIED", fang.guid) C.Pass(5) end)
					C.Wait(20)
				end)
				for i = 1, #C.STATES do
					C.Talk(C.Npc(85000 + i, "Old friend " .. i, { sex = MALE, spawn = ("0000A3%04d"):format(i) }))
				end
				C.Days(22)
				C.Everywhere(NS, function(i)
					C.Days(8)
					Axes("npc:" .. (85000 + i), { familiarity = 95, trust = 95, affection = 95, loyalty = 95, respect = 80 })
					C.Event("PLAYER_ENTERING_WORLD", true, false)
					C.Wait(30)
				end)
			end,
		},
	},
	["gates-stories"] = {
		client = function() C.Verses() end,
		about = "the gates of StoryArcs.lua and Nemesis.lua: a story that waits for a place, a choice to make, the song of a fall, in every state",
		player = { name = "Naru", class = "DRUID", race = "Tauren", faction = "Horde", sex = FEMALE, level = 20, zone = "The Barrens", subzone = "The Crossroads", mapID = 1413 },
		stages = {
			function(NS)
				local kauth = C.Npc(6747, "Innkeeper Kauth", { sex = MALE, race = "Tauren" })
				Loud(NS)
				C.Cmd("stories max 1")
				C.Go("Mulgore", "Bloodhoof Village", 1412)          -- the path takes the only place
				C.Talk(kauth)
				C.Cmd("relationships set npc:6747 familiarity 60")
				C.Everywhere(NS, function()
					C.Talk(kauth, "MERCHANT_SHOW")                  -- a known face: it waits
					C.Cmd("stories skip knownface")
					C.Cmd("stories resume knownface")
				end)
				C.Cmd("stories disable knownface")
				C.Wait(200)
				C.Everywhere(NS, function(i)
					C.Go("Mulgore", "Bloodhoof Village", 1412)      -- the choice of the path
				end, function()
					C.Cmd("stories skip path")
					C.Cmd("stories resume path")
					C.Go("The Barrens", "The Crossroads", 1413)
				end)
				-- a nemesis for each state, and its fall
				local foe
				C.Everywhere(NS, function()
					C.Fight(foe, { first = "swing", kill = "me" })
					C.Wait(5)
				end, function(i)
					foe = C.Npc(86000 + i, "Gravemaw " .. i, { reaction = 2, hostile = true, cls = "elite", spawn = ("0000A4%04d"):format(i) })
					C.Fight(foe, { first = "them", die = true })
					C.Revive()
					C.Wait(120)
				end)
				C.Cmd("songbook")
			end,
		},
	},
	-------------------------------------------------------------------------
	-- The redraws: sixteen calls of the systems ask a window to draw itself again. Each has its window open, on the right page, when
	-- the thing changes, and its words are read after; then the same with the window closed (Twice).
	-------------------------------------------------------------------------
	redraws = {
		client = function() C.Verses() end,
		about = "the windows that follow what changes while they are open: journal, soul, relationships, narrator; and the same changes with them closed",
		player = { name = "Rokhan", class = "HUNTER", race = "Troll", faction = "Horde", sex = MALE, level = 10, zone = "The Barrens", subzone = "The Crossroads", mapID = 1413 },
		stages = {
			function(NS)
				Loud(NS)
				C.Cmd("intensity 0")     -- a line that appears moves the window out of its way and draws it again: here nobody speaks
				local function Journal(page) return function() NS.JournalFrame:Open(page) end end
				local function Soul() NS.ProfileFrame:Open() end
				-- opens a window, changes something under it, closes it, changes again, opens it to read
				local function Twice(what, open, change, ready)
					if ready then ready(1) end
					C.Do("window " .. what, function() open() C.Pass(0.5) end)
					change(1)
					C.Escape()
					if ready then ready(2) end
					change(2)
					C.Do("window " .. what, function() open() C.Pass(0.5) end)
					C.Escape()
				end
				-- the journal: a memory comes, is kept, goes; facts; places
				Twice("session", Journal("session"), function(n) C.Level(10 + n) end)
				Twice("memories", Journal("memories"), function() C.Cmd("journal pin 1") end)
				Twice("flags", Journal("flags"), function(n) C.Cmd("journal flag saw_the_sea" .. n) end)
				Twice("flags", Journal("flags"), function(n) C.Cmd("journal flag saw_the_sea" .. n) end)
				C.Go("Durotar", "Razor Hill", 1411)
				C.Wait(60)
				C.Go("The Barrens", "The Crossroads", 1413)
				C.Wait(60)
				Twice("places", Journal("places"), function(n)     -- a zone only crossed on the road is taken back
					C.Go("The Barrens", "The Crossroads", 1413)
				end, function(n) C.Go(n == 1 and "Mulgore" or "Ashenvale", "", n == 1 and 1412 or 1440) end)
				Twice("places", Journal("places"), function(n) C.Confirm("journal forget " .. (n == 1 and "Durotar" or "The Barrens")) end)
				-- a companion with a page in the journal, renamed; then the page deleted
				local fang = C.PetUnit("Fang", "Pet-0-3134-0-6-3128-0000F0E9A1", "Wolf")
				C.Pet(fang, 3)
				C.Wait(20)
				C.Do("pet dies", function() fang.dead = true C.Event("UNIT_DIED", fang.guid) C.Pass(5) end)
				C.Do("pet back", function() fang.dead = nil C.Event("UNIT_PET", "player") end)
				Twice("memories", Journal("memories"), function(n)
					C.Do("pet renamed", function() fang.name = "Fangor" .. n C.Event("UNIT_NAME_UPDATE", "pet") end)
				end)
				Twice("memories", Journal("memories"), function(n) C.Confirm("journal delete " .. n + 1) end)
				Twice("memories", Journal("memories"), function() C.Confirm("journal reset") end, function() C.Go("Durotar", "Razor Hill", 1411) C.Wait(700) C.Go("The Barrens", "The Crossroads", 1413) end)
				-- the soul: a trait by the command, the culture by the window's own list
				Twice("soul", Soul, function(n) C.Cmd("soul optimism " .. (n == 1 and "high" or "low")) end)
				-- the same without the command around it, which changes the settings and so draws everything again after it
				Twice("soul", Soul, function(n) C.Ask("soul trait", function() return NS.Personality:Command("altruism " .. (n == 1 and "high" or "low")) end) end)
				Twice("soul", Soul, function(n) C.Ask("soul culture", function() return NS.Personality:SetCulture(n == 1 and "orc" or nil) end) end)
				-- the relationships: someone met while their page is open
				local boorand = C.Npc(3934, "Innkeeper Boorand Plainswind", { sex = MALE, race = "Tauren" })
				C.Talk(boorand)
				Twice("person", function() NS.RelationsFrame:SelectSubject("npc", 3934) end, function(n) C.Accept(boorand, 870 + n) end)
				C.Cmd("intensity 100")
				-- the narrator: a pause with a line on screen, a proposal made and dropped, its message blocked by the client
				C.Do("a line", function() NS.Narrator:Notice("A line that stays on screen for a while.") end)
				C.Cmd("pause") C.Cmd("pause")
				C.Cmd("mode preview")
				C.Cmd("greet") C.Cmd("another") C.Cmd("cancel")
				C.Cmd("greet")
				C.Wait(200)
				C.Set("combat", true) C.Cmd("greet") C.Set("combat", false)
				C.Cmd("greet") C.Cmd("speak")
				C.Cmd("narrator off") C.Cmd("pause") C.Cmd("pause") C.Cmd("greet") C.Cmd("cancel")
			end,
		},
	},
	["redraws-stories"] = {
		about = "the stories page of the journal open while stories wait, ask for a choice, go on, stop and start again; and the same with it closed",
		player = { name = "Naru", class = "DRUID", race = "Tauren", faction = "Horde", sex = FEMALE, level = 20, zone = "The Barrens", subzone = "The Crossroads", mapID = 1413 },
		stages = {
			function(NS)
				local kauth = C.Npc(6747, "Innkeeper Kauth", { sex = MALE, race = "Tauren" })
				Loud(NS)
				C.Cmd("intensity 0")
				local function Twice(change, ready)
					for n = 1, 2 do
						if ready then ready(n) end
						if n == 1 then C.Do("window stories", function() NS.JournalFrame:Open("stories") C.Pass(0.5) end) end
						change(n)
						if n == 2 then C.Do("window stories", function() NS.JournalFrame:Open("stories") C.Pass(0.5) end) end
						C.Escape()
					end
				end
				C.Cmd("stories max 1")
				-- without the journal's memory no flag and no page of it asks for the redraw: only the stories do
				Set(NS, "modules.memory", false)
				-- the path begins, asks for a choice and ends on the road, where no person's page asks for the redraw either
				C.Do("window stories", function() NS.JournalFrame:Open("stories") C.Pass(0.5) end)
				C.Go("Mulgore", "Bloodhoof Village", 1412)
				C.Escape()
				C.Wait(200)
				Twice(function() C.Go("Mulgore", "Bloodhoof Village", 1412) end, function(n)
					if n == 2 then C.Cmd("stories skip path") C.Cmd("stories resume path") end
					C.Go("The Barrens", "The Crossroads", 1413)
				end)
				C.Cmd("stories choose path silence")
				C.Wait(90)
				C.Go("The Barrens", "The Crossroads", 1413)
				C.Go("Mulgore", "Bloodhoof Village", 1412)
				C.Talk(kauth)
				C.Cmd("relationships set npc:6747 familiarity 30")
				Twice(function() C.Talk(kauth, "MERCHANT_SHOW") end, function(n)          -- a known face: the first step
					if n == 2 then C.Cmd("stories skip knownface") C.Cmd("stories resume knownface") end
				end)
				Twice(function(n)                                                     -- the place of a fall waits for its turn
					C.Fight(C.Npc(3128 + n, "Scorpid", { reaction = 2, hostile = true }), { die = true })
				end, function(n)
					C.Revive()
					if n == 2 then C.Cmd("stories skip fallen") C.Cmd("stories resume fallen") end
				end)
				C.Revive()
				C.Cmd("relationships set npc:6747 familiarity 60")
				Twice(function() C.Talk(kauth, "MERCHANT_SHOW") end, function(n)          -- the choice
					C.Wait(4000)
					if n == 2 then C.Cmd("stories skip knownface") C.Cmd("stories resume knownface") end
				end)
				for _, word in ipairs({ "suspend knownface", "resume knownface", "disable fallen", "enable fallen", "skip knownface", "resume knownface", "off", "on" }) do
					C.Do("window stories", function() NS.JournalFrame:Open("stories") C.Pass(0.5) end)
					C.Cmd("stories " .. word)
					C.Escape()
				end
				for _, word in ipairs({ "suspend knownface", "resume knownface", "disable fallen", "enable fallen", "skip knownface", "off" }) do C.Cmd("stories " .. word) end
				C.Do("window stories", function() NS.JournalFrame:Open("stories") C.Pass(0.5) end)
				C.Cmd("stories on")
				C.Escape()
				-- a pack that declares its cultures while the soul is open: the list of the origins has them (no verses here, so no others)
				for n = 1, 2 do
					C.Do("window soul", function() NS.ProfileFrame:Open() C.Pass(0.5) end)
					if n == 1 then C.Do("a pack with a culture", function() NS:RegisterLiterary({ cultures = { "riverfolk" } }, "river") end) end
					C.Click("AzerothUnspokenWindow", "not set", true)
					C.Wheel("AzerothUnspokenMenu", 30)
					C.Escape()
					C.Escape()
				end
			end,
		},
	},
	-------------------------------------------------------------------------
	-- What the other sessions enter but do not try both ways: a switch off, and the moments that come seldom.
	["switched-off"] = {
		about = "the same moves with the relationships off, with their switches off one at a time, and with everything on",
		player = { name = "Rokhan", class = "HUNTER", race = "Troll", faction = "Horde", sex = MALE, level = 40, zone = "The Barrens", subzone = "The Crossroads", mapID = 1413 },
		client = function() C.Verses() end,
		stages = {
			function(NS)
				local boorand = C.Npc(3934, "Innkeeper Boorand Plainswind", { sex = MALE, race = "Tauren", faction = "Horde" })
				local kauth = C.Npc(6747, "Innkeeper Kauth", { sex = MALE, race = "Tauren", faction = "Horde" })
				local fang = C.PetUnit("Fang", "Pet-0-3134-0-6-3128-0000F0E9A1", "Wolf")
				local quest, level, struck, met, asked = 200, 40, 0, 0, 0
				Loud(NS)
				C.Cmd("relationships attraction on")
				C.Cmd("romance on")
				C.Talk(boorand) C.Talk(kauth)
				local MOVES = {
					talk = function() C.Talk(boorand) end,
					buy = function() C.Buy(kauth) end,
					promise = function() quest = quest + 1 C.Accept(boorand, quest) C.Abandon(quest, "dialog") end,
					kept = function() quest = quest + 1 C.Accept(kauth, quest) C.TurnIn(kauth, quest) end,
					level = function() C.Cmd("relationships set npc:3934 trust 20") quest = quest + 1 C.Accept(boorand, quest) C.TurnIn(boorand, quest) end,
					levelup = function() level = level + 1 C.Level(level) end,
					struck = function() struck = struck + 1 C.Fight(C.Npc(3480 + struck, "Moorane " .. struck, { reaction = 5, hostile = true, faction = "Horde", boss = true }), { kill = "me", plates = { boorand } }) end,
					pet = function() C.Pet(fang, 2) C.PetMood(1) C.Wait(1200) C.PetMood(3) C.Pet(nil) C.Wait(30) end,
					petdies = function()
						local cat = C.PetUnit("Ombra" .. struck, "Pet-0-3134-0-6-3425-0000F0E9A" .. struck, "Cat")
						C.Pet(cat, 3)
						C.Dies(cat)
						C.Pet(nil)
					end,
					mourned = function()
						local friend = C.Npc(3934, "Innkeeper Boorand Plainswind", { sex = MALE, race = "Tauren", faction = "Horde" })
						C.Target(friend) C.Dies(friend) C.Target(nil)
					end,
					ally = function() local z = C.Player("Zelda", "0000AAAA", { faction = "Horde", race = "Troll" }) C.Group(z) C.Dies(z) C.Group() end,
					stranger = function()
						met = met + 1
						local name = ({ "Arn", "Bel", "Cor", "Dov", "Eda", "Fen", "Gil", "Hob" })[met]
						C.Event("CHAT_MSG_WHISPER_INFORM", "a private word", name .. "-Stormrage")
						C.Target(C.Player(name, "0000BB0" .. met, { faction = "Horde" }))
						C.Cmd("relationships people")
					end,
					town = function() C.Go("Thunder Bluff", "", 1456) C.Talk(kauth) C.Rest(true) C.Rest(false) C.Go("The Barrens", "The Crossroads", 1413) end,
					letters = function() C.Days(60) Axes("npc:6747", CLOSE) C.Event("PLAYER_ENTERING_WORLD", true, false) C.Wait(30) end,
					trade = function() C.Talk(C.Player("Zelda", "0000AAAA", { faction = "Horde", race = "Troll" }), "TRADE_SHOW") end,
				}
				-- six people fond enough to ask a favour: now and then one does
				function MOVES.favours()
					for _ = 1, 6 do
						asked = asked + 1
						local who = C.Npc(3500 + asked, "Asker " .. asked, { sex = MALE, race = "Orc", faction = "Horde" })
						C.Talk(who)
						Axes("npc:" .. 3500 + asked, FRIEND)
						C.Talk(who)
					end
				end
				local function Play(...) for _, m in ipairs({ ... }) do MOVES[m]() end end
				local function Off(key, ...) Set(NS, key, false) Play(...) Set(NS, key, true) end
				Axes("npc:3934", CLOSE) Axes("npc:6747", FRIEND)
				C.Cmd("relationships add Zelda-Stormrage")
				Off("modules.relations", "talk", "buy", "promise", "kept", "levelup", "struck", "pet", "petdies", "mourned", "ally", "stranger", "town", "letters", "trade")
				Off("relations.npcAuto", "talk", "buy", "struck", "promise")
				Off("relations.proposePlayers", "stranger")
				Off("relations.guidAid", "trade", "stranger")
				Off("relations.levelNotices", "level")
				Off("relations.promiseNotices", "promise")
				Off("relations.nicknames", "talk")
				Off("relations.favours", "favours")
				Off("relations.localNotices", "town", "kept")
				Off("relations.hostilityNotices", "struck")
				Off("relations.companion", "pet", "petdies", "mourned")
				Off("relations.letters", "letters")
				Off("relations.romanceActive", "talk")
				Off("modules.memory", "promise", "mourned", "levelup")
				-- and the same with everything on
				Play("talk", "buy", "favours", "promise", "kept", "level", "levelup", "struck", "pet", "petdies", "ally", "stranger", "town", "trade", "letters", "mourned", "mourned")
				C.Cmd("relationships list")
				C.Cmd("journal list")
			end,
		},
	},

	-------------------------------------------------------------------------
	allowances = {
		about = "what Relationships.lua allows only so many times: the notices of a level, shown and held, and the open favours; and the switches of the levels, the nicknames and the grudge",
		player = ELANE,
		stages = (function()
			local EDGE = { familiarity = 10, trust = 12, affection = 10, respect = 5 }      -- a quest handed in from here is a new level
			local function Folk(id, sex) return C.Npc(id, "Neighbour " .. id, { sex = sex or FEMALE, spawn = ("0000A4%04d"):format(id % 10000) }) end
			local function Rises(id)
				local who = Folk(id)
				C.Talk(who)
				Axes("npc:" .. id, EDGE)
				C.TurnIn(who, id)
			end
			-- twelve friends met one after the other: some ask, until no more may
			local function Friends(first)
				for id = first, first + 11 do
					local who = Folk(id)
					C.Talk(who)
					Axes("npc:" .. id, FRIEND)
					C.Talk(who)
				end
			end
			return {
				function(NS)
					Loud(NS)
					-- the switches: off, then on
					Set(NS, "relations.levelNotices", false)
					Rises(86001)
					Set(NS, "relations.levelNotices", true)
					for id = 86002, 86007 do Rises(id) end               -- one after the other, more than a session tells
					local close = Folk(86020)
					C.Talk(close)
					Set(NS, "relations.nicknames", false)
					Axes("npc:86020", CLOSE)
					C.Talk(close) C.Talk(close)
					Set(NS, "relations.nicknames", true)
					C.Talk(close) C.Talk(close)
					-- a grudge that ends after half a year, and the one that does not
					local function Struck(id)
						local foe = C.Npc(id, "Struck " .. id, { sex = MALE, reaction = 5, hostile = true, boss = true })
						C.Fight(foe, {})
						return C.Npc(id, "Struck " .. id, { sex = MALE, reaction = 5 })
					end
					local a, b = Struck(86030), Struck(86031)
					C.TurnIn(a, 86030)
					C.Days(200)
					C.TurnIn(a, 86040)
					Set(NS, "relations.eternalGrudge", false)
					C.TurnIn(b, 86041)
					Set(NS, "relations.eternalGrudge", true)
					C.Cmd("relationships detail npc:86030") C.Cmd("relationships detail npc:86031")
					Friends(86100)
				end,
				function(NS)
					Friends(86200)
					-- a fight with more levels than it holds, and one person who moves twice in it
					C.In(NS, "in a fight", function()
						Rises(86050)
						Axes("npc:86050", { familiarity = 30, trust = 25, affection = 42, respect = 15 })
						C.TurnIn(Folk(86050), 86060)
						for id = 86051, 86054 do Rises(id) end
					end)
					Rises(86055) Rises(86056)
				end,
				function() Friends(86300) end,                            -- three favours open: nobody asks a fourth
			}
		end)(),
	},

	-------------------------------------------------------------------------
	seldom = {
		about = "fights of every ending, witnesses of every kind, blood under the host's roof, griefs not due, each favour done or lapsed, the list in every order",
		player = THARGA,
		character = function()
			local now = 1700000000
			local npcs = {}
			for i, f in ipairs({ { "buy", 0.2, 3 }, { "buy", 0.01, 3 }, { "visit", 1, 6, "The Barrens" }, { "return", 1, 3 }, { "return", 0.1, 3 }, { "rest", 1, 3, "Durotar", 1411 }, { "rest", 9, -1, "Durotar", 1411 }, { "buy", 9, -1 }, { "visit", 9, -1, "Ashenvale" } }) do
				npcs[i] = ("[%d]={name=\"Asker %d\",trust=45,affection=60,familiarity=55,count=%d,first=%d,last=%d,role=\"merchant\",town=\"Razor Hill\",favourN=%d,favour={k=%q,t=%d,e=%d%s%s}}"):format(
					9000 + i, i, i, now - 40 * 86400, now - 86400 * i, i % 3, f[1], now - math.floor(f[2] * 86400), now + math.floor(f[3] * 86400), f[4] and (",zone=%q"):format(f[4]) or "", f[5] and ",map=" .. f[5] or "")
			end
			npcs[#npcs + 1] = "[9100]={name=\"Twin\",trust=10,count=3,first=1699000000,last=1699100000}"
			npcs[#npcs + 1] = "[9101]={name=\"Twin\",trust=12,count=5,first=1699000000,last=1699200000,mourned=1699900000,affection=60,familiarity=60}"
			npcs[#npcs + 1] = "[9102]={name=\"Old Foe\",trust=50,affection=70,familiarity=60,count=2,first=1699000000,last=1699200000,foe={t=1699900000,n=1}}"
			npcs[#npcs + 1] = "[9103]={name=\"Dear One\",trust=60,affection=70,familiarity=60,count=9,first=1690000000,last=1699999000}"
			return "{relationships={version=9,npcs={" .. table.concat(npcs, ",") .. "},players={[\"Aldric-Stormrage\"]={source=\"user\",user={label=\"friend\",note=\"kept\"},seen={first=1699000000,last=1699500000,count=4,kinds={group=4},facts={}}},"
				.. "[\"Brenna-Stormrage\"]={source=\"auto\",user={},seen={first=1699000000,last=1699600000,count=1,kinds={group=1},facts={}}}},promises={[301]={npc=9103,t=1698000000},[302]={npc=9103,t=1698100000,oath=true,map=1411},[303]={npc=9101,t=1698200000}}}}"
		end,
		stages = {
			function(NS)
				local function Npc(i, more) local o = { sex = MALE, race = "Orc", faction = "Horde" } for k, v in pairs(more or {}) do o[k] = v end return C.Npc(9000 + i, i == 103 and "Dear One" or "Asker " .. i, o) end
				Loud(NS)
				-- favours: bought too early and in time, a place reached, met too early and in time, a rest, and those that lapsed
				C.Buy(Npc(1)) C.Buy(Npc(2)) C.Buy(Npc(8))
				C.Talk(Npc(3))
				C.Go("The Barrens", "The Crossroads", 1413)
				C.Talk(Npc(3))
				C.Rest(true) C.Rest(false)
				C.Go("Durotar", "Razor Hill", 1411)
				C.Rest(true)
				C.Talk(Npc(4)) C.Talk(Npc(5)) C.Talk(Npc(6)) C.Talk(Npc(9))
				C.Rest(false)
				C.Cmd("relationships detail npc:9005")
				-- an oath and a promise open for weeks: reminded, ready, gone from the log, done without the addon seeing it
				C.Talk(Npc(103))
				C.Days(1)
				C.Quest(301, "ready")
				C.Talk(Npc(103))
				C.Quest(301, "gone")
				C.Talk(Npc(103))
				C.Quest(303, "done")
				C.Abandon(303)
				C.Accept(Npc(103), 304)
				C.Abandon(304)                -- an oath of today, broken: the place and the person remember it
				C.Talk(Npc(103)) C.Talk(Npc(1))
				C.Go("Orgrimmar", "", 1454, "screen") C.Go("Durotar", "Razor Hill", 1411, "screen")
				C.Talk(Npc(1))
				-- the list in every order, and filtered
				for _, by in ipairs({ "name", "kind", "label", "disposition", "last", "count", "familiarity" }) do
					for _, desc in ipairs({ false, true }) do
						C.Ask(("rows by %s%s"):format(by, desc and " down" or ""), function()
							local out = {}
							for i, row in ipairs(NS.Relationships:Rows({ sort = by, desc = desc })) do out[i] = tostring(row.key) end
							return table.concat(out, " ")
						end)
					end
				end
				for what, filter in pairs({ text = { text = "Twin" }, empty = { text = "" }, label = { label = "friend" }, players = { kind = "player" }, nobody = { text = "zzz", kind = "npc" } }) do
					C.Ask("rows with " .. what, function()
						local out = {}
						for i, row in ipairs(NS.Relationships:Rows(filter)) do out[i] = tostring(row.key) end
						return table.concat(out, " ")
					end)
				end
				C.Cmd("relationships detail Twin") C.Cmd("relationships detail dear one") C.Cmd("relationships forget npc:9100") C.Cmd("relationships scope npc:9100 shared")
				C.Cmd("relationships feeling npc:9100") C.Cmd("relationships label npc:9100 rival") C.Cmd("relationships tags npc:9100 loud, late") C.Cmd("relationships note npc:9100 owes me")
				C.Cmd("relationships proximity on") C.Cmd("relationships proximity on")
				C.Cmd("relationships proximity") C.Cmd("relationships share on") C.Cmd("relationships share on")
				C.Cmd("relationships reset npcs") C.Cmd("relationships reset nobody")
				C.Cmd("relationships remove npc:9100") C.Wait(4) C.Cmd("relationships remove npc:9100") C.Cmd("relationships remove Nobody")
				-- a fight of every ending; each against someone else of the same town
				local n = 0
				local function Foe(more) n = n + 1 local o = { reaction = 5, hostile = true, faction = "Horde", boss = true, sex = MALE } for k, v in pairs(more or {}) do o[k] = v end return C.Npc(9200 + n, "Peon " .. n, o) end
				local seen = { Npc(1, { near = true }), Npc(3, { near = false }), Npc(1, { near = true, spawn = "0000A2E9B1" }), Npc(5, { reaction = 4, near = true }), C.Player("Aldric", "0000AAAA", { near = true }), C.PetUnit("Rex", "Pet-0-3134-0-6-3128-0000F0E9A1", "Wolf") }
				C.Pet(C.PetUnit("Fang", "Pet-0-3134-0-6-3128-0000F0E9A9", "Wolf"), 3)
				C.Fight(Foe(), { kill = "pet", plates = seen })
				C.Fight(Foe(), { kill = "died", plates = seen })
				C.Fight(Foe(), { kill = "other", plates = seen })
				C.Fight(Foe({ tapDenied = true }), { kill = "died" })
				C.Group(C.Player("Aldric", "0000AAAA"))
				C.Fight(Foe(), { kill = "died" })
				C.Group()
				local late = Foe()
				C.Fight(late, { during = function() late.dead = true end })            -- dead at the end, and no event said so
				C.Fight(Foe(), { kill = "died", die = true }) C.Revive()
				C.Fight(Foe({ faction = false }), { kill = "me" })
				C.Fight(Foe({ faction = false, reaction = 4 }), { kill = "me" })
				C.Fight(Foe({ faction = false, reaction = 4, ctype = "Beast", ctypeID = 1 }), { kill = "me" })
				C.Do("a target already fighting", function() local t = Foe() t.combat = true C.Fight(t, { kill = "me" }) end)
				C.Secret("target", true) C.Fight(Foe(), { kill = "me" }) C.Secret("target", false)
				C.Fight(Foe(), { during = function() C.Target(Npc(7)) end })          -- another target before the end
				C.Do("two fights, one after the other", function() for _ = 1, 2 do C.Fight(Foe(), { busy = 1 }) end end)
				-- the host's roof: in a capital the inn has a name of its own, and someone else is struck in it
				C.Go("Orgrimmar", "Valley of Strength", 1454, "screen")
				C.Set("bind", "Valley of Strength")
				C.Talk(Npc(103), "CONFIRM_BINDER", function() C.Event("HEARTHSTONE_BOUND") end)
				C.Fight(Foe(), { kill = "me", plates = seen })
				C.Set("bind", "Crossroads")                                       -- another hearth since then: nobody's roof
				C.Fight(Foe(), { kill = "me", plates = seen })
				C.Cmd("relationships detail npc:9103")
				C.Go("Durotar", "Razor Hill", 1411, "screen")
				-- griefs: mourned not long ago, an enemy, someone hardly known, one of the character's own fight, hidden
				for _, who in ipairs({ C.Npc(9101, "Twin"), C.Npc(9102, "Old Foe"), C.Npc(9001, "Asker 1", { spawn = "0000A2E9B4" }), C.Npc(9777, "Nobody Known") }) do C.Target(who) C.Dies(who) end
				local own = Npc(4, { hostile = true })
				C.Fight(own, { kill = "me" })
				C.Dies(own)
				local hidden = Npc(3)
				C.Target(hidden) C.Secret("target", true) C.Dies(hidden) C.Secret("target", false)
				C.Target(nil)
				-- a companion of the road: feigning, hidden, twice in a short time, in a battleground
				local zel, yor = C.Player("Zelda", "0000AAA1", { faction = "Horde" }), C.Player("Yorik", "0000AAA2", { faction = "Horde" })
				C.Group(zel, yor)
				C.Do("feigns", function() zel.feign = true C.Dies(zel) zel.feign, zel.dead = nil, nil end)
				C.Secret("party1", true) C.Dies(zel) C.Secret("party1", false)
				C.Do("lives again", function() zel.dead = nil end)
				C.Dies(zel) C.Dies(yor)
				C.Do("lives again", function() zel.dead, yor.dead = nil, nil end)
				C.Wait(400) C.Dies(zel) C.Dies(yor)
				C.Instance("pvp", "Warsong Gulch", 489) C.Do("lives again", function() yor.dead = nil end) C.Wait(400) C.Dies(yor) C.Instance(nil)
				C.Group()
				C.Cmd("relationships") C.Cmd("relationships")
				C.Cmd("journal list")
			end,
		},
	},

	-------------------------------------------------------------------------
	["romance-closed"] = {
		about = "each reason that closes a romance: no axis, the option, the soul, a stranger, one's own sex, those left out, a foe, the level, a fight, death, a film, a wait",
		player = { name = "Edric", class = "PALADIN", race = "Human", faction = "Alliance", sex = MALE, level = 30, zone = "Stormwind City", subzone = "Trade District", mapID = 1453, resting = true },
		stages = {
			function(NS)
				local o = { sex = FEMALE, race = "Human" }
				local allison, corina, farley = C.Npc(6740, "Innkeeper Allison", o), C.Npc(54, "Corina Steele", o), C.Npc(295, "Innkeeper Farley", { sex = MALE, race = "Human" })
				local timmy, wolf = C.Npc(8666, "Lil Timmy", o), C.Npc(3128, "Wolf", { ctype = "Beast", ctypeID = 1 })
				Loud(NS)
				local function Tries(why, ...)
					for _, who in ipairs({ ... }) do
						C.Target(who)
						C.Ask(("gate %s, %s"):format(who.name, why), function()
							local id = tonumber(who.guid:match("%-(%d+)%-%x+$"))
							local ok, reason = NS.Romance:Gate(id)
							return ok, reason, (select(2, NS.Romance:Gate(id, { sameSex = true }))), (select(2, NS.Romance:Gate(id, { calm = false }))), NS.Relationships:Get("npc", id) and NS.Romance:DueMoment(id, NS.Relationships:Get("npc", id))
						end)
						C.Cmd("romance")
					end
					C.Target(nil)
				end
				Tries("never met", allison)
				for _, n in ipairs({ allison, corina, farley, timmy, wolf }) do C.Talk(n) end
				Tries("no axis", allison)
				C.Cmd("relationships attraction on")
				C.Cmd("romance off") Tries("off", allison) C.Cmd("romance on")
				Tries("strangers", allison)
				for _, id in ipairs({ 6740, 54, 295, 8666, 3128 }) do Axes("npc:" .. id, FRIEND) end
				Tries("friends", allison, farley, timmy, wolf)
				C.Cmd("soul avoid romance") Tries("a soul that avoids it", allison) C.Cmd("soul avoid romance")
				C.Cmd("soul")
				for _, state in ipairs({ "in a fight", "in a cinematic" }) do C.In(NS, state, function() Tries(state, allison) end) end
				C.Set("dead", true) Tries("dead", allison) C.Set("dead", false)
				C.Secret("target", true) C.Cmd("romance") C.Secret("target", false)
				-- answers of every kind, one after the other, until the wait
				Axes("npc:6740", { attraction = 55, affection = 80 })
				for i = 1, 6 do Flirt(NS, allison, "flirt") if i % 2 == 0 then C.Days(0.5) end end
				Axes("npc:54", { affection = 22, trust = 5, respect = 1, familiarity = 30, attraction = 1 })
				for i = 1, 8 do Flirt(NS, corina, "flirt") C.Days(0.8) end
				Tries("after them", allison, corina)
				C.Cmd("who trait temperament grumpy")
				-- a declaration refused, and taken back by time; a date with the night, the inn, the feast and the rain
				Axes("npc:54", { attraction = 60, affection = 45, trust = 45, respect = 30, familiarity = 60, loyalty = 10 })
				C.Target(corina) C.Cmd("romance") Moment(NS) C.Cmd("romance why") Tries("declared to", corina)
				C.Days(40)
				Axes("npc:6740", CLOSE) Axes("npc:6740", { attraction = 70 })
				C.Target(allison) C.Cmd("romance") Moment(NS) C.Cmd("romance why")
				for i = 1, 4 do
					C.Days(4)
					C.Set("resting", i % 2 == 0) C.Set("hour", ({ 23, 8, 15, 21 })[i])
					C.Target(allison) C.Cmd("romance")
					C.Ask("dates", function()
						local out = {}
						for k, d in ipairs(NS.Romance:DateOptions(6740, NS:BuildContext({}))) do out[k] = d.id .. " " .. tostring(d.tier) end
						return out
					end)
					Moment(NS, ({ "walk", "supper", "walk", "nowhere" })[i])
				end
				-- struck: a foe has no romance
				C.Fight(C.Npc(6740, "Innkeeper Allison", { sex = FEMALE, race = "Human", reaction = 5, hostile = true, faction = "Alliance" }))
				Tries("struck", allison)
				C.Cmd("relationships") People(NS, "npc", 6740) C.Cmd("relationships")
				C.Cmd("romance end") C.Wait(4) C.Cmd("romance end")
				Tries("over", allison, corina)
				C.Cmd("journal list")
			end,
		},
	},

	-------------------------------------------------------------------------
	["validator-rules"] = {
		about = "the messages the first session of the validator does not bring out: each wrong value of a condition, romance, recalls, chains, categories, situations, bytes",
		player = THARGA,
		stages = {
			function(NS)
				local function Good(more)
					local e = { event = "cmp_muse", speaker = "inner", styles = { "intimate" }, tags = { "lore" } }
					for k, v in pairs(more or {}) do e[k] = v end
					return e
				end
				local function Problems(label, when) C.Ask(label, function() return NS.Engine.CheckConditions(when) end) end
				C.Do("vocabularies", function()
					NS:RegisterCondition("cmp_any", function() return true end) NS:RegisterCondition("cmp_word") NS:RegisterCondition("cmp_num", nil, "num") NS:RegisterCondition("cmp_what", nil, "nokind")
					NS:RegisterCondition("") NS:RegisterCondition(3)
				end)
				-- every condition the engine knows, with a value of each kind: what the closed lists and the types say
				local VALUES = { { "true", true }, { "-1", -1 }, { "0.5", 0.5 }, { "7", 7 }, { "500", 500 }, { "a word", "zzz" }, { "no list", {} }, { "numbers", { 1, 2 } }, { "turned", { 9, 2 } }, { "words", { "zzz", "yyy" } }, { "mixed", { "zzz", 3, true } },
					{ "named", { joy = 0.5, optimism = 50 } }, { "joy", { joy = 2 } }, { "optimism", { optimism = 500 } }, { "irony", { irony = 1 } }, { "within", { "loot", within = -1 } }, { "within too", { "loot", within = 5, often = true } }, { "groups", { { level = 3 }, 4 } } }
				C.Ask("conditions", function()
					local out = {}
					for name in pairs(NS.Engine.CONDITIONS) do
						for _, v in ipairs(VALUES) do out[("%s %s"):format(name, v[1])] = table.concat(NS.Engine.CheckConditions({ [name] = v[2] }), " | ") end
					end
					local text = {}
					for k, v in pairs(out) do if v ~= "" then text[#text + 1] = k .. ": " .. v end end
					table.sort(text)
					return text
				end)
				C.Ask("fields", function()
					local text = {}
					for scope, fields in pairs(NS.Engine.SUB_FIELDS) do
						for field in pairs(fields) do
							for _, v in ipairs(VALUES) do
								local got = table.concat(NS.Engine.CheckConditions({ [scope] = { [field] = v[2] } }), " | ")
								if got ~= "" then text[#text + 1] = ("%s: %s"):format(v[1], got) end
							end
						end
					end
					table.sort(text)
					return text
				end)
				Problems("groups", { any = { { level = "x" }, { nosuch = 1 } }, ["not"] = { class = "BARD" }, other = { any = { { role = "king" } }, ["not"] = 3, nosuch = 1 }, place = 4 })
				Problems("moods", { mood = { "calm", "town", "nomood" } })
				Problems("no table", 3)
				C.Do("packs", function()
					NS:RegisterEvent("cmp_muse", { category = "reflection" })
					NS:RegisterEvent("cmp_lost", { category = "reflection", fallback = "cmp_nowhere" })
					NS:RegisterEvent("cmp_a", { category = "reflection", fallback = "cmp_b" })
					NS:RegisterEvent("cmp_b", { category = "reflection", fallback = "cmp_a" })
					NS:RegisterCategory("cmp_slow", { budget = 0, window = 0, cooldown = -1 })
					NS:RegisterCategory("cmp_slower", { budget = 2, minCooldown = -1 })
					NS:RegisterCategory("cmp_fine", { budget = 2, window = 60, cooldown = 5, minCooldown = 1 })
					NS.Engine.QUOTAS.cmp_q1, NS.Engine.QUOTAS.cmp_q2, NS.Engine.QUOTAS.cmp_q3 = { share = 2 }, { share = 0.1, window = 0 }, { share = 0.1, window = 5, span = 10 }
					NS.Engine.HUNGER.cmp_h1, NS.Engine.HUNGER.cmp_h2, NS.Engine.HUNGER.cmp_h3 = { factor = 9 }, { factor = 2, after = -1 }, { factor = 2, after = 60 }
					NS:RegisterSituation("cmp_s1", { lead = "cmp_nowhere" }, "cmp_rules")
					NS:RegisterSituation("cmp_s2", { lead = "cmp_muse", with = { "cmp_nowhere" }, withAny = "battle", within = 9999, when = { nosuch = 1 } }, "cmp_rules")
					NS:RegisterSituation("cmp_s3", { lead = "cmp_muse", with = { "battle" }, within = 10, when = 4 }, "cmp_rules")
					NS:RegisterEventStyles("cmp_muse", { "tragik" })
					NS:RegisterMoodStyles({ calm = { "nostyle" } })
					NS:RegisterDialogues({ cmp_talk = { nodes = { start = { choices = { { to = "nowhere" } } } } } })
					NS:RegisterArcs({ pack = "cmp_rules", arcs = { cmp_arc = { states = { "LOCKED", "HERE" }, steps = { { from = "LOCKED", to = "THERE", on = { "nothing" } } } },
						cmp_arc2 = { states = { "LOCKED", "MID", "RESOLVED" }, topic = 3, steps = { { from = "LOCKED", to = "MID", on = { "zone" }, wait = -1, choose = "x" }, { from = "RESOLVED", to = "MID", on = {} } } } } })
					NS:RegisterLandmarks({ { id = "cmp_land" }, { zone = "Durotar" } })
					NS:RegisterPack({ id = "cmp_rules", languages = { "enUS", "itIT", "xxXX" },
						registry = {
							["r.lead"] = Good({ conditions = { situation = "cmp_s2" }, event = "battle" }), ["r.recall"] = Good({ event = "memory_return" }), ["r.light"] = Good({ event = "memory_return", styles = { "ironic" }, conditions = { repeatVisit = true } }),
							["r.rom"] = Good({ event = "romance_inner" }), ["r.rom3"] = Good({ event = "romance_inner", conditions = { romanceTier = 3 } }), ["r.romvoice"] = Good({ event = "romance_scene", conditions = { romanceTier = 1 } }),
							["r.romself"] = Good({ event = "romance_scene", speaker = "character", conditions = { romanceTier = 1 } }), ["r.rel"] = Good({ event = "relation_npc" }), ["r.warm"] = Good({ event = "greet", tags = { "warm" } }),
							["r.warm2"] = Good({ event = "greet", tags = { "warm" }, conditions = { ["not"] = { relation = { "enemy", "disliked", "wary", "feared" } } } }), ["r.warm3"] = Good({ event = "greet", tags = { "warm" }, conditions = { relation = "friend" } }),
							["r.warm4"] = Good({ event = "greet", tags = { "warm", "ironic" } }), ["r.warm5"] = Good({ event = "greet", tags = { "warm" }, conditions = { affectionMin = 10 } }), ["r.warm6"] = Good({ event = "greet", tags = { "warm" }, conditions = { any = { { trustMin = 5 }, { level = 3 } } } }),
							["r.tag"] = Good({ tags = { "trait:nothing", "req:irony:huge", "topic:nowhere" } }), ["r.emote"] = Good({ form = "emote" }), ["r.depth"] = Good({ depth = { "bottomless" } }), ["r.theme"] = Good({ theme = "notheme", motifs = { "nomotif", "b", "c", "d", "e", "f" } }),
							["r.cat"] = Good({ category = "nocat" }), ["r.style"] = Good({ styles = {} }), ["r.empty"] = Good(), ["r.hollow"] = Good(), ["r.bytes"] = Good(), ["r.user"] = Good({ event = "battle", speaker = "character", form = "say" }), ["r.lines"] = Good({ event = "battle", speaker = "character", form = "say" }),
							["r.case"] = Good({ event = "battle", speaker = "character", form = "emote" }), ["r.slots"] = Good(), ["r.visit"] = Good({ event = "zone_enter" }), ["r.death"] = Good({ event = "memory_return", conditions = { lastVisitBad = true } }), ["r.words"] = Good({ event = "zone_enter" }), ["r.agree"] = Good(),
							["r.day"] = Good({ event = "zone_enter", conditions = { dayTime = true } }), ["r.hour"] = Good({ event = "zone_enter", conditions = { hour = { 20, 4 } } }), ["r.weather"] = Good({ event = "zone_enter", conditions = { weather = "rain" } }), ["r.deepvar"] = Good(),
						},
						texts = {
							enUS = { ["r.lead"] = "a", ["r.recall"] = "b", ["r.light"] = "c", ["r.rom"] = "d", ["r.rom3"] = "e", ["r.romvoice"] = "f", ["r.romself"] = "g", ["r.rel"] = "h", ["r.warm"] = "i", ["r.warm2"] = "i", ["r.warm3"] = "i", ["r.warm4"] = "i", ["r.warm5"] = "i", ["r.warm6"] = "i", ["r.tag"] = "j", ["r.emote"] = "smiles",
								["r.depth"] = "k", ["r.theme"] = "l", ["r.cat"] = "m", ["r.style"] = "n", ["r.empty"] = { "", "  ", "full" }, ["r.hollow"] = { "" }, ["r.bytes"] = { "high \239\191\189", "three \226\130\172", "four \240\159\152\128", "cut \226\130", "alone \128", "low \192\175", "surrogate \237\160\128", "zero \1" },
								["r.user"] = "{note} says so", ["r.lines"] = "one\ntwo", ["r.case"] = "Raises the axe.", ["r.slots"] = "{zone} and {race}", ["r.visit"] = "Here again, as the first time I saw it.", ["r.death"] = "I died here.", ["r.words"] = "Morning rain under the moon.", ["r.agree"] = "I am tired.",
								["r.day"] = "The sun at noon.", ["r.hour"] = "The night is dark.", ["r.weather"] = "Snow and rain.", ["r.deepvar"] = { { t = "deep", depth = "bottomless" }, { "x" }, 4, "plain" } },
							itIT = { ["r.slots"] = "{zone} e basta", ["r.visit"] = "Di nuovo qui, come la prima volta.", ["r.death"] = "Qui sono morto.", ["r.words"] = "Pioggia del mattino sotto la luna.", ["r.agree"] = { "Sono stanco e mi sono perduto.", "Siamo arrivati, vi siete salutati.", "Mi sento stanca.", "si alza sicuro", "Vi siete mai visti?" },
								["r.day"] = "Il sole a mezzogiorno.", ["r.hour"] = "La notte è buia.", ["r.weather"] = "Neve e pioggia." },
						},
						frames = { { id = "r.f1", event = "cmp_nowhere", styles = { "tragik" }, themes = { "notheme", 3 }, en = { "", "{line} {nobody}", "{note}: {line}" }, it = "manca", conditions = { nosuch = 1 }, tags = { "trait:nothing" } } },
						vocab = { cmpword2 = { { en = { "", "\195" }, it = "{line}" } } } })
					NS:RegisterPack({ id = "cmp_adult", romance18 = true, languages = { "enUS" },
						registry = { ["a.soft"] = Good({ event = "romance_inner", conditions = { romanceTier = 1 } }), ["a.fine"] = Good({ event = "romance_inner", conditions = { romanceTier = 3 } }), ["a.other"] = Good() },
						texts = { enUS = { ["a.soft"] = "x", ["a.fine"] = "y", ["a.other"] = "z" } } })
				end)
				C.Ask("run on them", function() return NS.Validator:Run({ packs = { "cmp_rules", "cmp_adult" } }) end)
				C.Ask("run on all", function()
					local out = {}
					local result = NS.Validator:Run()
					for _, kind in ipairs({ "errors", "warnings" }) do for i, issue in ipairs(result[kind]) do out[#out + 1] = ("%s %s %s %s %s %s"):format(issue.level, issue.code, tostring(issue.pack), tostring(issue.id), tostring(issue.lang), tostring(issue.msg)) end end
					return out
				end)
				C.Cmd("validate cmp_rules")
				C.Cmd("validate full cmp_rules")
			end,
		},
	},

	-------------------------------------------------------------------------
	validator = {
		about = "the messages of the validator and their order with packs wrong on purpose; every condition of a rule",
		player = THARGA,
		stages = {
			function(NS)
				local function Good(more)
					local e = { event = "battle", speaker = "character", styles = { "epic" } }
					for k, v in pairs(more or {}) do e[k] = v end
					return e
				end
				C.Cmd("validate full")
				C.Cmd("language it") C.Cmd("language en")      -- both languages in memory: the checks that compare them
				C.Do("packs", function()
					NS:RegisterEvent("cmp_muse", { category = "reflection", chance = 100, cooldown = 0 })
					NS:RegisterPack({ id = "cmp_bad", languages = { "itIT", "enUS" },
						registry = {
							["battle.gen.01"] = Good(), ["cmp.style"] = Good({ styles = { "tragik" } }), ["cmp.event"] = Good({ event = "no_such_event" }),
							["cmp.voice"] = Good({ speaker = "choir" }), ["cmp.cond"] = Good({ conditions = { nosuch = 1, class = "BARD", hpBelow = 3 } }),
							["cmp.lang"] = Good(), ["cmp.token"] = Good(), ["cmp.gender"] = Good(), ["cmp.long"] = Good(), ["cmp.utf"] = Good(), ["cmp.none"] = Good(),
							["cmp.same"] = Good(), ["cmp.time"] = Good({ event = "zone_enter", speaker = "inner" }), ["cmp.func"] = Good({ conditions = { func = 3 } }),
						},
						texts = {
							itIT = { ["cmp.style"] = "a", ["cmp.event"] = "b", ["cmp.voice"] = "c", ["cmp.cond"] = "d", ["cmp.token"] = "{nessuno} cade", ["cmp.gender"] = "sono {g:pronto}",
								["cmp.long"] = ("parola "):rep(60), ["cmp.same"] = { "uguale", "uguale" }, ["cmp.time"] = "Nella notte piove sulla neve.", ["cmp.func"] = "e", ["cmp.utf"] = "rotto \195" },
							enUS = { ["cmp.style"] = "a", ["cmp.event"] = "b", ["cmp.voice"] = "c", ["cmp.cond"] = "d", ["cmp.lang"] = "only here", ["cmp.token"] = "{nobody} falls", ["cmp.gender"] = "I am ready",
								["cmp.long"] = ("word "):rep(80), ["cmp.same"] = "same", ["cmp.time"] = "Rain at night, on the snow.", ["cmp.func"] = "e", ["cmp.utf"] = "fine", ["cmp.orphan"] = "no rule" },
						},
						vocab = { cmpword = { { it = "parola" } } }, categories = { cmpcat = { budget = 0, cooldown = -1 } },
						frames = { { event = "cmp_muse", it = "senza la battuta" } } })
					NS:RegisterPack({ id = "cmp_verse", languages = { "enUS", "itIT" },
						registry = {
							["cmpv.cat"] = { event = "cmp_muse", speaker = "inner", category = "reflection", tags = { "lore" } },
							["cmpv.pub"] = { event = "cmp_muse", speaker = "narrator", form = "emote", category = "lore" },
							["cmpv.song"] = { event = "cmp_muse", speaker = "inner", category = "verse", tags = { "verse" }, stanza = { lines = 4, rhyme = "ABAB", syllables = 8 } },
							["cmpv.meta"] = { event = "cmp_muse", speaker = "inner", category = "verse", tags = { "verse" }, literary = { form = "sonnet", origin = "copied", title = 3 } },
							["cmpv.mono"] = { event = "cmp_muse", speaker = "inner", category = "monologue", tags = { "monologue" } },
							["cmpv.recall"] = { event = "memory_return", speaker = "inner", recall = { kind = "nothing" } },
						},
						texts = {
							enUS = { ["cmpv.cat"] = "a verse:\none\ntwo", ["cmpv.pub"] = "sings:\none\ntwo", ["cmpv.song"] = "The road is long\nThe night is near\nI sing a song\nThat none will hear", ["cmpv.meta"] = "One line\nand two",
								["cmpv.mono"] = "Short.", ["cmpv.recall"] = "I was here before." },
							itIT = { ["cmpv.song"] = "La strada è lunga e piana\nla notte si avvicina\ncanto la mia campana\nfino a domattina", ["cmpv.mono"] = "Breve.", ["cmpv.recall"] = "Ci sono già stato." } } })
					-- songs of stanzas, monologues, the frames that bring a piece back
					local function Song(more)
						local e = { event = "cmp_muse", speaker = "inner", styles = { "intimate" }, tags = { "lore" }, genre = "song", purpose = "remember", origin = "common", kind = "stanzas", show = 2 }
						for k, v in pairs(more or {}) do e[k] = v end
						return e
					end
					local function Part(more)
						local e = { event = "cmp_muse", speaker = "inner", styles = { "intimate" }, theme = "journey", chainable = "only" }
						for k, v in pairs(more or {}) do e[k] = v end
						return e
					end
					local function Mono(parts, more)
						local e = Part(more)
						e.kind, e.parts, e.chainable = "monologue", parts, nil
						return e
					end
					local frame, a, b, c = "A song of proof:\n{stanzas}\n\nAnd so it ends.", "one goes\ntwo stays\nthree falls", "the crow\nthe stone\nthe rain", ("a long verse of the song that goes on "):rep(9) .. "\nand on\nand on"
					NS:RegisterPack({ id = "cmp_lit", languages = { "enUS", "itIT" }, literary = { genres = { "riddle" } },
						registry = {
							["cmpl.song"] = Song(), ["cmpl.genre"] = Song({ genre = "riddle", show = 9 }), ["cmpl.langs"] = Song(), ["cmpl.mark"] = Song(), ["cmpl.long"] = Song(),
							["cmpl.p1"] = Part(), ["cmpl.p2"] = Part(), ["cmpl.loud"] = Part({ speaker = "character", styles = { "epic" }, theme = "war" }), ["cmpl.free"] = Part({ chainable = false }), ["cmpl.longpart"] = Part(),
							["cmpl.good"] = Mono({ "cmpl.p1", "cmpl.p2" }), ["cmpl.one"] = Mono({ "cmpl.p1" }, { order = "any" }), ["cmpl.two"] = Mono({ "cmpl.p1", "cmpl.p1", "cmpl.nowhere", "cmpl.good" }, { theme = false }),
							["cmpl.three"] = Mono({ "cmpl.p1", "cmpl.loud", "cmpl.free", "cmpl.longpart" }, { speaker = "character", category = "combat" }),
						},
						texts = {
							enUS = { ["cmpl.song"] = { frame, a, b }, ["cmpl.genre"] = { frame, a, b }, ["cmpl.langs"] = { frame, a, b, a }, ["cmpl.mark"] = { "A song with no place for them.", a, b }, ["cmpl.long"] = { frame, c, c },
								["cmpl.p1"] = "First this.", ["cmpl.p2"] = "Then that.", ["cmpl.loud"] = "To arms!", ["cmpl.free"] = "Alone.", ["cmpl.longpart"] = ("on and on "):rep(40), ["cmpl.one"] = "Words of its own." },
							itIT = { ["cmpl.song"] = { frame, a, b }, ["cmpl.genre"] = { frame, a, b }, ["cmpl.langs"] = { frame, a, "due versi\nsoltanto" }, ["cmpl.mark"] = { "Un canto senza posto.", a, b }, ["cmpl.long"] = { frame, c, c },
								["cmpl.p1"] = "Prima questo.", ["cmpl.p2"] = "Poi quello.", ["cmpl.loud"] = "All'armi!", ["cmpl.free"] = "Da sola.", ["cmpl.longpart"] = ("ancora e ancora "):rep(40) } },
						frames = {
							{ id = "cmpl.f.mode", mode = "dream", genres = { "verse" }, en = "In a dream:\n{line}", it = "In sogno:\n{line}" },
							{ id = "cmpl.f.event", mode = "recall", event = "zone", genres = { "verse", "nogenre" }, en = "Back: {line}", it = "Torna: {line}" },
							{ id = "cmpl.f.genre", mode = "recall", en = "Back:\n{line}", it = "Torna:\n{line}" } } })
				end)
				C.Cmd("validate cmp_bad")
				C.Cmd("validate cmp_verse")
				C.Cmd("validate cmp_lit")
				C.Cmd("validate nothing")
				C.Ask("validator run", function() return NS.Validator:Run({ packs = { "cmp_bad", "cmp_verse", "cmp_lit" } }) end)
				C.Ask("syllables", function() return NS.Validator.Syllables("La donzelletta vien dalla campagna", "it"), NS.Validator.Syllables("The curfew tolls the knell of parting day", "en") end)
				-- what each condition answers here, one by one
				local ctx = NS:BuildContext({ target = "Hogger", spell = "Charge", other = { kind = "npc", name = "Hogger", level = 11, role = "guard", hostile = true } })
				local WHEN = { { levelMin = 20 }, { levelMax = 20 }, { hpAbove = 0.5 }, { hpBelow = 0.5 }, { intensityMin = 10 }, { intensityMax = 10 }, { spell = "Charge" }, { castOnSelf = true },
					{ hour = { 6, 20 } }, { visitsMax = 3 }, { visitsMin = 1 }, { relMetHere = true }, { dayTime = "day" }, { onFlight = false }, { questActive = 1 }, { questReady = 1 }, { journeyMin = 5 },
					{ emotionMax = { joy = 40 } }, { emotionMin = { joy = 40 } }, { mood = "calm" }, { chance = 100 }, { zone = "Durotar" }, { subzone = "Razor Hill" }, { race = "Orc" }, { class = "MAGE" },
					{ sex = "female" }, { faction = "Horde" }, { target = "Hogger" }, { ["not"] = { race = "Orc" } }, { any = { { race = "Troll" }, { class = "WARRIOR" } } }, { func = function(c) return c.level == 30 end },
					{ func = function() error("on purpose") end }, { other = { levelMin = 5, levelMax = 12, name = "hogg", role = { "guard" } } }, { other = { ["not"] = { role = "guard" } } }, { other = { any = { { role = "banker" }, { level = 11 } } } },
					{ other = { func = function(o) return o.level > 3 end } }, { other = { func = function() error("on purpose") end } }, { place = { zone = "Durotar", subzone = "Razor Hill", capital = false } }, { place = { encounter = true } },
					{ place = { lastEncounter = false } }, { place = { tags = { "coast", "desert" } } }, { nosuch = true } }
				-- what a pack or another module can add to a soul
				C.Do("soul of a pack", function()
					NS.Personality:RegisterArchetype("cmp_wanderer", { optimism = 70, irony = "high" }, { name = { en = "Wanderer", it = "Viandante" } })
					NS.Personality:RegisterGameLayer("cmp", function() return { stoicism = 90 } end)
					NS.Personality:RegisterGameLayer("cmp_wrong", function() error("on purpose") end)
				end)
				C.Cmd("soul archetype cmp_wanderer")
				C.Ask("soul", function() return NS.Personality:Effective() end)
				C.Cmd("test battle")
				C.Ask("conditions", function()
					local out = {}
					for i, when in ipairs(WHEN) do out[i] = NS.Engine.SafeMatch(when, ctx) == true end
					return out
				end)
			end,
		},
	},

	-------------------------------------------------------------------------
	limits = {
		about = "saved files over every limit: what is let go, and in what order",
		player = ELANE,
		account = function()
			local shared = {}
			for i = 1, 305 do shared[i] = ("[\"Sharer%s%s-Stormrage\"]={source=\"user\",user={%s}}"):format(string.char(97 + i % 26), string.char(97 + math.floor(i / 26)), i % 4 == 0 and "" or "note=\"kept\"") end
			return "{schemaVersion=7,settings={relations={sharePlayers=true}},sharedPlayers={version=1,players={" .. table.concat(shared, ",") .. "}}}"
		end,
		character = function()
			local npcs, players, entries, flags, places, towns, promises = {}, {}, {}, {}, {}, {}, {}
			local arcs = {}
			for i = 1, 120 do arcs[i] = ("[\"nemesis#%d\"]={state=%q,mode=\"active\",since=%d,subject={npcID=%d,name=\"Foe %d\"},t={MARKED=%d}%s}"):format(20000 + i, ({ "MARKED", "HAUNTED", "RESOLVED", "LOCKED" })[i % 4 + 1],
				1690000000 + (i * 7919) % 900000, 20000 + i, i, 1690000000 + i, i % 4 == 3 and ",waiting=true" or "") end
			for i = 1, 66 do towns[i] = ("[\"Town %d\"]={axes={trust=%d},t=%d%s}"):format(i, i % 15, 1690000000 + (i * 7919) % 900000, i % 9 == 0 and ",title=\"friend\"" or "") end
			for i = 1, 46 do promises[i] = ("[%d]={npc=%d,t=%d}"):format(i, 20012 + i, 1699000000 + (i * 7919) % 900000) end
			for i = 1, 1012 do
				npcs[i] = ("[%d]={name=%q,count=%d,first=%d,last=%d,trust=%d%s%s}"):format(20000 + i, "Npc " .. i, i % 9, 1690000000 + i * 60, 1690000000 + (i * 7919) % 900000, i % 50,
					i % 100 == 0 and ",noted={vow=true},attraction=90" or "", i % 90 == 0 and ",grudge=true" or "")
			end
			for i = 1, 306 do
				players[i] = ("[%q]={source=%q,user=%s,seen={first=%d,last=%d,count=%d,kinds={group=%d},facts={}}}"):format("Person" .. string.char(97 + i % 26) .. string.char(97 + math.floor(i / 26)) .. "-Stormrage",
					i % 3 == 0 and "user" or "auto", i % 3 == 0 and "{note=\"kept\"}" or "{}", 1690000000, 1690000000 + (i * 7919) % 900000, i % 9, i % 9)
			end
			for i = 1, 530 do
				entries[i] = ("{id=%d,kind=%q,t=%d,importance=%d,level=10,source=\"auto\",tags={\"visit\"},zone=\"Zone %d\"%s}"):format(i, i % 2 == 0 and "level" or "first_visit", 1690000000 + i * 600, i % 5 + 1, i % 40, i % 2 == 0 and "" or ",perm=" .. tostring(i < 430))
			end
			for i = 1, 1010 do flags[i] = ("[\"flag_%d\"]={source=%q,t=%d}"):format(i, i % 4 == 0 and "user" or "addon", 1690000000 + (i * 7919) % 900000) end
			for i = 1, 310 do places[i] = ("[\"Place %d\"]={key=\"Place %d\",name=\"Place %d\",first=1690000000,last=%d,arrived=1690000000,visits=%d,deaths=0}"):format(i, i, i, 1690000000 + (i * 7919) % 900000, i % 7 + 1) end
			return "{relationships={version=9,npcs={" .. table.concat(npcs, ",") .. "},towns={" .. table.concat(towns, ",") .. "},promises={" .. table.concat(promises, ",") .. "},players={" .. table.concat(players, ",") .. "}},memories={version=3,nextId=531,stats={},entries={" .. table.concat(entries, ",")
				.. "},flags={" .. table.concat(flags, ",") .. "},places={" .. table.concat(places, ",") .. "}},arcs={version=2,stats={},items={" .. table.concat(arcs, ",") .. "}}}"
		end,
		stages = {
			function(NS)
				Loud(NS)
				C.Talk(C.Npc(295, "Innkeeper Farley", { sex = MALE, race = "Human" }))
				C.Talk(C.Npc(54, "Corina Steele", { sex = FEMALE, race = "Human" }))
				C.Cmd("relationships add Newcomer-Stormrage")
				C.Cmd("relationships add Another-Stormrage")
				C.Go("Westfall", "Sentinel Hill", 1436)
				C.Cmd("journal flag one_more")
				C.Cmd("relationships")
				C.Cmd("relationships")
				local crowd = {}
				for i = 1, 39 do crowd[i] = C.Player("Stranger" .. string.char(96 + i % 26 + 1) .. string.char(97 + math.floor(i / 26)), "0001" .. i) end
				C.Group(unpack(crowd))
				C.Group(C.Player("Later", "00020001"), C.Player("Latest", "00020002"), C.Player("Last", "00020003"))
				C.Cmd("relationships people")
				C.Cmd("relationships share copy")
				C.Cmd("relationships share all")
			end,
		},
	},

	-------------------------------------------------------------------------
	damaged = {
		about = "saved files with wrong types, numbers out of range and records of the first versions",
		player = ELANE,
		account = [[{schemaVersion="seven",settings={intensity="loud",relations={npcAuto=3,sharePlayers=true,romanceTone=9},pacing="fast",chat={mode="SHOUT",floodSeconds=-4},chance={battle=900,zone_enter="x"},locale="xx"},
			sharedPlayers={version=1,players={["Aldric-Stormrage"]={user={note=5,axes={trust=900,courage=3},tags={"a",7,"b"}}},[3]={},["bad name 1"]={user={}}}}}]],
		character = [[{relationships={version=1,beloved=295,letterT="soon",marks={[1429]=1699990000,x=3},
			npcs={[295]={name="Innkeeper Farley",trust=400,affection=-900,familiarity=0/0,count=-3,first="then",last=1/0,romance={st="wed",mm=900},favour={id="dance",e=5},rival={npc="x"},foe=7,noted={vow=true},today={day="x"}},
				["54"]={name="Corina Steele"},[514]="Smith Argus",[14305]={name="Human Orphan",attraction=80,noted={vow=true},romance={st="vowed"}},[6740]={name="Innkeeper Allison",attraction=3,romance={st="interest",t=1699999990},last=1699999000,count=4,first=1699000000},
				[253]={name="William Pestle",romance={st="samesex",t=1699999990,cd=1799999999},last=1699999000,count=4,first=1699000000,nick="gone",oathT="x",town=7,met={zone=3,time="noon",level=-4}}},
			players={["Aldric-Stormrage"]={trust=40,label="friend",note="an old one",first=1690000000,last=1695000000,count=7,source="user"},["Brenna-Stormrage"]={user={axes={trust=1e9},feeling={"trust","anger","fear"},traits={temperament="odd"}},seen={first=-1,last="x",count=1e99,kinds={group="many",dance=3},facts={{k="group",t=5},{k=3},7},guid="nonsense"}},[7]={},Elane={}},
			promises={[62]={npc=295,t=1699990000},[63]={npc=99999,t=1699990000},[64]={npc=295,t="x"},x={}},pets={{name="Fang",hours=-5,species="x"},{name=7},"Rex"},petNext="x",
			towns={Goldshire={axes={trust=900},title="king",map="x"},[4]={}},home={npc="x"}},
			personality={version=1,archetype="custom",traits={temperament="resolute",morality="righteous",faith="odd",curiosity=900,avoid={"death","war"},irony="high"},trp3="yes"},
			emotion={version=1,values={joy={v=900,t=1/0},dance={v=3},fear="high"}},
			memories={version=1,entries={{id=1,kind="level",t=1699990000,tags={"visit"}},{id=1,kind="level",t=1699990001},{id="x"},7,{id=4,kind=3,t="x"},{id=9,kind="first_visit",t=1699990002,importance=99,tags="x",zone="Durotar"}},flags={Saw_The_Sea=true,["bad flag!"]={},low={t="x"}},places={Durotar={visits=-3,last="x"},[3]={}},nextId="x"},
			arcs={version=0,items={path={state="NOWHERE",mode="loud"},fallen={state="DISCOVERED",t={DISCOVERED="x"},mode="active",since=1699990000},["nemesis#5001"]={state="MARKED",mode="active",since=1699990000,subject={npcID=5001,name="Grimtusk"},t={MARKED=1699990000}},["nemesis#x"]={},odd={state="LOCKED"}},stats={resolved=-2}},
			songbook=7,memory={uses=3,last="x"}}]],
		stages = {
			function(NS)
				C.Cmd("debug full")
				C.Cmd("relationships list")
				C.Cmd("relationships detail npc:295")
				C.Cmd("relationships detail Brenna")
				C.Cmd("journal list")
				C.Cmd("journal places")
				C.Cmd("stories list")
				C.Cmd("soul list")
				C.Cmd("soul temperament") C.Cmd("soul temperament fierce") C.Cmd("soul temperament none") C.Cmd("soul faith")
				C.Cmd("emotion")
				C.Cmd("soul")
				C.Cmd("soul")
				C.Talk(C.Npc(295, "Innkeeper Farley", { sex = MALE, race = "Human" }))
				C.Logout()
			end,
			function(NS)
				C.Cmd("relationships list")
				C.Cmd("debug")
			end,
		},
	},

	-------------------------------------------------------------------------
	newer = {
		about = "saved files of a later version: read, never written",
		player = ELANE,
		character = [[{relationships={version=99,npcs={[295]={name="Innkeeper Farley",trust=40,affection=60,familiarity=50,count=4,first=1699000000,last=1699990000}},players={["Aldric-Stormrage"]={user={note="kept"},seen={first=1,last=2,count=1,kinds={},facts={}}}}},
			personality={version=99,archetype="neutral",traits={optimism=80}},emotion={version=99,values={}},
			memories={version=99,entries={{id=1,kind="level",t=1699990000,tags={}}},flags={},places={},nextId=2},arcs={version=99,items={path={state="DISCOVERED",mode="active",since=1,t={}}}}}]],
		stages = {
			function(NS)
				local farley = C.Npc(295, "Innkeeper Farley", { sex = MALE, race = "Human" })
				Loud(NS)
				for _, w in ipairs({ "relationships", "relationships list", "relationships add Brenna", "relationships set npc:295 trust 10", "soul optimism low", "soul list", "emotion reset", "journal", "journal", "journal flag seen",
					"journal reset", "stories", "stories skip path", "stories start fallen", "romance", "debug" }) do C.Cmd(w) end
				C.Talk(farley)
				C.Accept(farley, 62)
				C.Level(13)
				C.Go("Westfall", "Sentinel Hill", 1436)
				C.Group(C.Player("Aldric", "0000AAAA", { realm = "Stormrage" }))
			end,
		},
	},
}

---------------------------------------------------------------------------
-- The saved files written by the released versions (Tests/fixtures): a login, a look at everything, a meeting, a second login
---------------------------------------------------------------------------
for version, long in pairs({ ["0.2.1"] = false, ["0.3.0"] = true, ["0.3.4"] = true, ["0.3.5"] = true, ["0.3.6"] = true, ["0.3.7"] = true, ["0.3.8"] = false }) do
	SESSIONS["saved-" .. version] = {
		about = "a character saved by release " .. version,
		saved = "saved-" .. version .. ".lua",
		long = long,
		player = THARGA,
		stages = {
			function(NS)
				C.Days(1)
				for _, w in ipairs({ "relationships list", "relationships detail npc:1234", "relationships detail Aldric", "journal list", "journal places", "stories", "soul list", "emotion", "songbook list", "debug full" }) do C.Cmd(w) end
				C.Talk(C.Npc(1234, "Pip", { sex = MALE }))
				C.Group(C.Player("Aldric", "0000AAAA", { realm = "Stormrage" }))
				C.Cmd("relationships")
				C.Cmd("relationships")
				C.Go("The Barrens", "The Crossroads", 1413)
				C.Logout()
			end,
		},
	}
end

return SESSIONS
