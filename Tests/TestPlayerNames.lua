-- Tests of the names of players on WoW Forever (ADR 0070): shown "Anna Bell", saved "Anna-Bell-Forever".
-- The client is played in both ways: without realms (P.forever: the realm is "", a unit gives first name and surname) and
-- with realms ("Name-Realm", as before). The saved data of people is the point: no note and no choice may be lost.
-- Every name here is invented.
local NS = ...
local Config, R, LM, I = NS.Config, NS.Relationships, NS.LivingMemory, NS.Interlocutor
local RelationsFrame, Triggers = NS.RelationsFrame, NS.Triggers

local G1, G2 = "Player-1-0000AAAA", "Player-1-0000BBBB"
local ANNA = "Anna-Bell-Forever"

-- the client: forever = no realm; the character is Tarin Vale there
local function Client(forever, surname)
	P.forever, P.realm = forever, not forever and "Stormrage" or nil
	P.name, P.surname, P.player = "Tarin", forever and (surname or "Vale") or nil, true
	if surname == false then P.surname = nil end
	R.ForgetOwnRealm()
end

-- a login with these saved data (nil = none): the character's `relationships` and the account's `sharedPlayers`
local function Login(relationships, shared, sharing)
	NS.cdb.relationships, NS.cdb.memories = relationships, nil
	Config.Merge(Config.characterDefaults, NS.cdb)
	NS.gdb.sharedPlayers = shared
	LM.readOnly = false
	LM:StartSession()
	LM:Sanitize()
	for k, v in pairs(Config.defaults.relations) do NS.db.relations[k] = v end
	NS.db.relations.sharePlayers = sharing == true
	for k in pairs(NS.db.modules) do NS.db.modules[k] = k ~= "audio" end
	NS.Config.readOnly = nil
	R.readOnly, R.sharedReadOnly = false, nil
	NS.Diagnostics.errors = {}
	P.target, P.npc, P.party, P.group, P.raid = nil, nil, nil, false, false
	SECRET_UNITS = {}
	NS.db.locale, NS.db.enabled, NS.paused, NS.db.names = "en", true, false, { player = "both" }
	R:OnInit()
	SENT = {}
end

local function Fresh(forever, surname)
	Client(forever ~= false, surname)
	Login(nil, nil, false)
end

local function Deep(v)
	if type(v) ~= "table" then return v end
	local out = {}
	for k, x in pairs(v) do out[k] = Deep(x) end
	return out
end
local function Keys(t)
	local out = {}
	for k in pairs(t or {}) do out[#out + 1] = tostring(k) end
	table.sort(out)
	return table.concat(out, ", ")
end
local function Cmd(text)
	SENT = {}
	SlashCmdList.AZEROTHUNSPOKEN(text)
	local out = {}
	for _, s in ipairs(SENT) do if s:find("^PRINT:") then out[#out + 1] = s end end
	return table.concat(out, "\n")
end
local function Has(text, what) return text:find(what, 1, true) ~= nil end
local function Players() return NS.cdb.relationships.players end
local function Note(key) local r = R:Get("player", key); return r and R.UserOf(r).note end

-- a saved player record
local function Rec(user, seen, more)
	local rec = { user = user or {}, seen = seen or { first = 100, last = 200, count = 1, kinds = { group = 1 }, facts = {} }, source = "user" }
	for k, v in pairs(more or {}) do rec[k] = v end
	return rec
end
local function Data(players) return { version = R.VERSION, npcs = {}, players = players } end
local function Shared(players) return { version = R.SHARED_VERSION, players = players } end

---------------------------------------------------------------------------
-- 1. The key
---------------------------------------------------------------------------
T.run("names: one person, one key, from every source", function()
	Fresh()
	for _, form in ipairs({ { "Anna", "Bell" }, { "Anna Bell" }, { "Anna-Bell" }, { "Anna-Bell-Forever" }, { "  Anna   Bell " },
		{ "Anna Bell-Forever" }, { "Anna-Bell-Stormrage" }, { "Anna Bell-Stormrage" }, { "Anna-Bell-" }, { "Anna Bell", "" },
		{ "Anna Bell", MakeSecret() }, { "Anna-Bell-Forever", "Bell" } }) do
		T.eq(R.PlayerKey(form[1], form[2]), ANNA, "from " .. tostring(form[1]))
	end
	-- made again from itself, a key does not change
	for _, name in ipairs({ "Anna Bell", "Anna", "Anna Van Bell", "Élise Duchêne", "Anna O'Bell", "Anna-Bell-Stormrage-Forever", "Anna2 Bell",
		"Anna Bell_x", ("a"):rep(30) .. " " .. ("b"):rep(26), ("a"):rep(30) .. " " .. ("b"):rep(30), ("a"):rep(40) .. " " .. ("b"):rep(40) }) do
		local key = R.PlayerKey(name)
		T.eq(R.PlayerKey(key), key, "the same key again: " .. name)
		T.ok(#key <= R.NAME_LEN, "within the limit: " .. key)
	end
	T.eq(R.PlayerKey("Anna"), "Anna", "without a surname the first name alone: nothing is guessed")
	T.eq(R.PlayerKey("Anna", ""), "Anna", "an empty surname is no surname")
	T.eq(R.PlayerKey("Anna-Forever"), "Anna", "Forever is not a surname")
	T.eq(R.PlayerKey("Anna Van Bell"), "Anna-Van Bell-Forever", "a surname of two words stays whole")
	T.eq(R.PlayerKey("Élise", "Duchêne"), "Élise-Duchêne-Forever", "accented letters")
	T.eq(R.PlayerKey("Anna-Bell-Stormrage-Forever"), "Anna-Bell-Stormrage-Forever", "a realm before Forever, if it ever comes, does not break")
	T.eq(R.ShownName("Anna-Bell-Stormrage-Forever"), "Anna Bell", "and is shown as name and surname")
	for _, bad in ipairs({ "", 42, false }) do T.eq(R.PlayerKey(bad), nil, "no name, no key") end
	T.eq(R.PlayerKey(nil), nil, "nil")
	T.eq(R.PlayerKey(MakeSecret()), nil, "a secret name")
	-- the longest names: 0.3.9 drops a key of more than 64 bytes, so the key goes without "-Forever"
	local long = R.PlayerKey(("a"):rep(30), ("b"):rep(30))
	T.eq(long, ("a"):rep(30) .. "-" .. ("b"):rep(30), "a name that long has no room for Forever")
	T.eq(R.ShownName(long), ("a"):rep(30) .. " " .. ("b"):rep(30), "and is shown well all the same")
end)

T.run("names: with realms everything is as before", function()
	Fresh(false)
	T.eq(R.PlayerKey("Anna"), "Anna-Stormrage", "the character's own realm")
	T.eq(R.PlayerKey("Anna", "Argent Dawn"), "Anna-ArgentDawn", "the unit's realm")
	T.eq(R.PlayerKey("Anna-Azshara"), "Anna-Azshara", "a whole name")
	T.eq(R.ShownName("Anna-Azshara"), "Anna-Azshara", "shown whole")
	T.eq(R.ShownName("Anna-Bell-Forever"), "Anna Bell", "a name saved without realms is still shown well")
	Login(Data({ ["Anna-Azshara"] = Rec({ note = "a" }), ["Anna-Draenor"] = Rec({ note = "b" }), ["Anna"] = Rec({ note = "c" }) }))
	T.eq(Keys(Players()), "Anna, Anna-Azshara, Anna-Draenor", "nothing is converted")
	T.eq(NS.cdb.relationships.oldNames, nil, "and there is no safety copy")
	T.ok(Has(Cmd("relationships note Anna x"), "Anna-Azshara, Anna-Draenor") or Players()["Anna"].user.note == "x", "the commands as before")
	T.eq(NS:PlayerName(), "Tarin", "the character's name")
	T.eq(R:AddPlayer("Tarin-Stormrage", "user"), nil, "the character cannot be added")
	T.ok(R:AddPlayer("Tarin-Azshara", "user"), "a namesake from another realm can")
end)

---------------------------------------------------------------------------
-- 2. The character itself
---------------------------------------------------------------------------
T.run("names: the character is never a person of the list nor a suggestion", function()
	Fresh()
	for _, name in ipairs({ "Tarin", "Tarin Vale", "Tarin-Vale", "Tarin-Vale-Forever", "Tarin-Vale-Stormrage" }) do
		local rec, why = R:AddPlayer(name, "user")
		T.ok(rec == nil and why == "self", "that is you: " .. name)
		T.eq(R:Propose(name, "whisper"), nil, "not suggested: " .. name)
	end
	T.ok(R:AddPlayer("Tarin Stone", "user"), "a namesake with another surname is another person")
	T.eq(R:Propose("Tarin Reed", "whisper"), "Tarin-Reed-Forever", "and can be suggested")
	P.party, P.group = { { name = "Tarin", surname = "Vale", player = true }, { name = "Anna", surname = "Bell", player = true } }, true
	FIRE("GROUP_ROSTER_UPDATE"); ADVANCE(2)
	local seen = {}
	for _, c in ipairs(R:Candidates()) do seen[c.key] = true end
	T.ok(seen[ANNA] and not seen["Tarin-Vale-Forever"], "the group scan suggests Anna, not the character")
end)

T.run("names: the character's surname may come late", function()
	Fresh(true, false)
	T.eq(NS:PlayerName(), "Tarin", "the first name until then")
	T.eq(R:Propose("Tarin Vale", "whisper"), nil, "who could be the character is not suggested")
	T.eq(R:Suggest("Tarin-Vale-Forever", "whisper"), nil, "in no way")
	T.eq(#R:Candidates(), 0, "no suggestion")
	T.eq(Keys(Players()), "", "and nothing was saved")
	T.eq(R:Propose("Anna Bell", "whisper"), ANNA, "the others are")
	P.surname = "Vale"
	T.eq(NS:PlayerName(), "Tarin Vale", "the surname as soon as the client gives it")
	T.eq(select(2, R:AddPlayer("Tarin Vale", "user")), "self", "the character")
	T.eq(R:Propose("Tarin Stone", "whisper"), "Tarin-Stone-Forever", "and a namesake is another person now")
	-- a character without a surname at all stays usable
	P.surname = nil
	T.eq(select(2, R:AddPlayer("Tarin", "user")), "self", "the bare name is the character")
	T.ok(R:AddPlayer("Tarin Reed", "user"), "the player's own word counts for a namesake")
end)

T.run("names: the name in the narration follows the setting with the surname of the client", function()
	Fresh()
	for style, want in pairs({ both = "Tarin Vale", first = "Tarin", last = "Vale" }) do
		NS.db.names.player = style
		T.eq(NS:PlayerName(), want, style)
		T.eq(NS:BuildContext().player, want, style .. ", in the context")
	end
	T.ok(Has(Cmd("name both"), "Tarin Vale"), "/au name both says it")
	T.eq(NS:CharacterName(), "Tarin Vale", "the name in the game")
	FAKE_TRP3({ first = "Lord Tarin", last = "of the Vale" })
	NS.db.modules.totalRP3 = true
	T.eq(NS:PlayerName("both"), "Lord Tarin of the Vale", "the Total RP 3 name still wins")
	T.eq(NS:CharacterName(), "Tarin Vale", "but not in the titles of the exports")
	AddOn_TotalRP3 = nil
	P.surname = "  Vale  "
	T.eq(NS:PlayerName("both"), "Tarin Vale", "spaces cleaned")
	P.surname = MakeSecret()
	T.eq(NS:PlayerName("both"), "Tarin", "a secret surname is no surname")
end)

T.run("names: a gesture and an emote for the character are known with the surname too", function()
	Fresh()
	for _, target in ipairs({ "Tarin", "Tarin Vale", "Tarin-Vale", "Tarin-Vale-Forever" }) do
		T.eq(Triggers.CastOnSelf(target), true, "a cast on oneself: " .. target)
		T.eq(I.EmoteIsForMe("Anna waves.", target), true, "an emote for the character: " .. target)
	end
	T.eq(Triggers.CastOnSelf("Tarin Stone"), false, "a namesake is not the character")
	T.eq(Triggers.CastOnSelf("Anna Bell"), false, "nor is another")
	T.eq(I.EmoteIsForMe("Anna waves at Tarin Stone.", "Tarin Stone"), false, "an emote for a namesake")
	T.eq(Triggers.CastOnSelf(nil), true, "no target is oneself")
	Fresh(false)
	T.eq(Triggers.CastOnSelf("Tarin"), true, "with realms as before")
	T.eq(Triggers.CastOnSelf("Anna"), false, "with realms, another")
	T.eq(I.EmoteIsForMe("Anna waves.", "Tarin-Stormrage"), true, "with realms, an emote for the character")
end)

---------------------------------------------------------------------------
-- 3. On the screen
---------------------------------------------------------------------------
local function Texts()
	local out = {}
	local function Walk(w)
		for _, c in ipairs(w.children or {}) do
			if c.kind == "FontString" and c:IsShown() then
				local t = c:GetText()
				if t and t ~= "" then out[#out + 1] = t end
			end
			Walk(c)
		end
	end
	if RelationsFrame.frame then Walk(RelationsFrame.frame) end
	return table.concat(out, "\n")
end

T.run("names: people are shown with name and surname everywhere, the saved key nowhere", function()
	Fresh()
	local out = Cmd("relationships add Anna Bell")
	T.ok(Has(out, "Anna Bell") and not Has(out, "Forever"), "added: " .. out)
	T.eq(Keys(Players()), ANNA, "saved with the key")
	out = Cmd("relationships add Anna-Bell")
	T.ok(Has(out, "Anna Bell") and not Has(out, "Forever"), "already in the list: " .. out)
	T.eq(R:DisplayName("player", ANNA), "Anna Bell", "the name of the row")
	T.eq(R:Rows({ kind = "player" })[1].name, "Anna Bell", "in the list")
	T.eq(#R:Rows({ kind = "player", text = "anna be" }), 1, "the search finds the shown name")
	R:Propose("Bram Oakes", "whisper")
	out = Cmd("relationships people")
	T.ok(Has(out, "Bram Oakes") and not Has(out, "Forever"), "the suggestions: " .. out)
	local export = R:ExportText()
	T.ok(Has(export, "Tarin Vale") and Has(export, "Anna Bell") and not Has(export, "Forever"), "the export: " .. export)
	T.ok(Has(LM:ExportText(), "Tarin Vale"), "the title of the memories' export")
	RelationsFrame:Open("list")
	ADVANCE(1)
	local page = Texts()
	RelationsFrame:Open("people")
	ADVANCE(1)
	page = page .. Texts()
	T.ok(Has(page, "Anna Bell") and Has(page, "Bram Oakes") and not Has(page, "-Forever"), "the window")
	RelationsFrame:Close()
	-- a question about who someone is
	P.party, P.group = { { name = "Anna", surname = "Bell", player = true, guid = G1 } }, true
	FIRE("GROUP_ROSTER_UPDATE"); ADVANCE(2)
	P.party, P.group = nil, false
	FIRE("GROUP_ROSTER_UPDATE"); ADVANCE(2)
	SENT = {}
	P.party, P.group = { { name = "Annie", surname = "Bell", player = true, guid = G1 } }, true
	FIRE("GROUP_ROSTER_UPDATE"); ADVANCE(2)
	local said = table.concat(SENT, "\n")
	T.ok(Has(said, "Anna Bell") and Has(said, "Annie Bell") and not Has(said, "Forever"), "the question in the chat window: " .. said)
	out = Cmd("relationships identity")
	T.ok(Has(out, "Annie Bell") and not Has(out, "Forever"), "the list of questions")
	out = Cmd("relationships identity accept Anna Bell")
	T.ok(Has(out, "Anna Bell") and not Has(out, "Forever"), "and the answer: " .. out)
	T.eq(Keys(Players()), "Annie-Bell-Forever", "the person moved to the new name")
	T.ok(not Has(R:Status(), "Bell"), "/au debug never shows a name")
end)

T.run("names: the fields say how to write a name, in both languages", function()
	Fresh()
	for lang, want in pairs({ en = "Name Surname", it = "Nome Cognome" }) do
		NS.db.locale = lang
		T.eq(NS:L("rel_add_hint"), want, lang .. ": the box")
		T.ok(Has(NS:L("rel_ambiguous", "a", "b"), want), lang .. ": the answer to a short name")
	end
end)

---------------------------------------------------------------------------
-- 4. The commands
---------------------------------------------------------------------------
T.run("names: the commands find a person in any form and any case", function()
	Fresh()
	Cmd("relationships add Anna Bell")
	for i, form in ipairs({ "Anna Bell", "Anna-Bell", "Anna-Bell-Forever", "Anna", "anna bell", "ANNA-BELL", "anna", "Anna-Bell-Stormrage" }) do
		-- with the first name alone it asks before it replaces what is written there
		local times = form:lower() == "anna" and 2 or 1
		for _ = 1, times do Cmd("relationships note " .. form .. " note " .. i) end
		T.eq(Note(ANNA), "note " .. i, "note, " .. form)
		for _ = 1, times do Cmd("relationships tags " .. form .. " healer, tag" .. i) end
		T.eq(table.concat(R:Get("player", ANNA).user.tags, "|"), "healer|tag" .. i, "tags, " .. form)
		Cmd("relationships set " .. form .. " trust " .. (i * 10))
		T.eq(R:Get("player", ANNA).user.axes.trust, i * 10, "set, " .. form)
		T.ok(Has(Cmd("relationships detail " .. form), "Anna Bell"), "detail, " .. form)
	end
	Cmd("relationships feeling anna bell gratitude")
	T.eq((R:Get("player", ANNA).user.feeling or {})[1], "gratitude", "feeling")
	Cmd("relationships label Anna Bell friend")
	T.eq(R:Get("player", ANNA).user.label, "friend", "label")
	-- a namesake: the first name alone is not enough any more
	Cmd("relationships add Anna Stone")
	local out = Cmd("relationships note Anna hello")
	T.ok(Has(out, "Anna Bell, Anna Stone") and Has(out, "Name Surname"), "it lists both and asks for the surname: " .. out)
	T.eq(Note(ANNA), "note 8", "nothing changed")
	Cmd("relationships note anna stone hello there")
	T.eq(Note("Anna-Stone-Forever"), "hello there", "the whole name does")
	-- a bare name in the list is found by itself
	Cmd("relationships add Bram")
	Cmd("relationships note Bram Met at the inn")
	T.eq(Note("Bram"), "Met at the inn", "a person with no surname")
	-- a surname of two words
	Cmd("relationships add Cora Van Bell")
	Cmd("relationships note cora van bell kind")
	T.eq(Note("Cora-Van Bell-Forever"), "kind", "a surname of two words")
	-- suggestions
	R:Propose("Dale Reed", "whisper")
	T.ok(Has(Cmd("relationships dismiss dale reed"), "Dale Reed"), "dismiss")
	T.eq(#R:Candidates(), 0, "dismissed")
	-- remove and forget ask twice and name the person
	out = Cmd("relationships remove Anna Bell")
	T.ok(Has(out, "Anna Bell") and Players()[ANNA], "asks first")
	Cmd("relationships remove Anna Bell")
	T.eq(Players()[ANNA], nil, "removed")
	T.ok(Has(Cmd("relationships remove Anna Bell"), "not found"), "a person who is not there is not another Anna")
	T.ok(Players()["Anna-Stone-Forever"], "who is still in the list")
end)

---------------------------------------------------------------------------
-- 5. The conversion of who is saved
---------------------------------------------------------------------------
T.run("names: every saved form becomes the new one", function()
	Client(true)
	Login(Data({
		["Anna-Bell"] = Rec({ note = "from a unit" }), ["Bram Oakes"] = Rec({ note = "from chat" }),
		["Cora-Lane-Stormrage"] = Rec({ note = "with a realm" }), ["Dale"] = Rec({ note = "bare" }),
		["Elsa-Reed-Forever"] = Rec({ note = "new already" }), ["Finn2 Moss"] = Rec({ note = "not clearly a name" }),
	}))
	T.eq(Keys(Players()), "Anna-Bell-Forever, Bram-Oakes-Forever, Cora-Lane-Forever, Dale, Elsa-Reed-Forever, Finn2 Moss", "the keys")
	T.eq(Note(ANNA), "from a unit", "with what they held")
	T.eq(Note("Bram-Oakes-Forever"), "from chat", "with what they held")
	T.eq(Note("Dale"), "bare", "a bare name stays")
	T.eq(Note("Finn2 Moss"), "not clearly a name", "what is not clear stays")
	local old = NS.cdb.relationships.oldNames
	T.eq(Keys(old), "Anna-Bell-Forever, Bram-Oakes-Forever, Cora-Lane-Forever", "the safety copy has who changed")
	T.eq(old["Cora-Lane-Forever"][1].key, "Cora-Lane-Stormrage", "with the old name, realm included")
	T.eq(NS.cdb.relationships.version, 13, "the version of the data is the one 0.3.9 reads")
	-- the second time nothing changes
	local once = SERIALIZE(NS.cdb.relationships)
	for _ = 1, 3 do Login(NS.cdb.relationships); T.eq(SERIALIZE(NS.cdb.relationships), once, "the same data again") end
	-- the diagnostics count and never name
	Login(Data({ ["Anna-Bell"] = Rec() }))
	local text = SERIALIZE(NS.Diagnostics.errors)
	T.ok(Has(text, "1 names saved as") and not Has(text, "Anna") and not Has(text, "Bell"), "counted, not named: " .. text)
end)

T.run("names: two records of one person become one and lose nothing", function()
	Client(true)
	local unit = Rec({ axes = { trust = 60 }, note = "Healed me in the mines", tags = { "healer" }, feeling = { "gratitude" }, label = "friend" },
		{ first = 500, last = 900, count = 3, kinds = { group = 3 }, guid = G1, facts = { { t = 500, k = "group" }, { t = 900, k = "group" } } }, { noted = { friend = true } })
	local chat = Rec({ axes = { trust = -20, affection = 30 }, note = "Sings well", tags = { "singer", "healer" }, feeling = { "trust" }, label = "rival" },
		{ first = 300, last = 1000, count = 2, kinds = { whisper = 2 }, facts = { { t = 300, k = "whisper" }, { t = 1000, k = "whisper" } } })
	Login(Data({ ["Anna-Bell"] = Deep(unit), ["Anna Bell"] = Deep(chat) }))
	T.eq(Keys(Players()), ANNA, "one person")
	local rec = Players()[ANNA]
	T.eq(rec.user.note, "Healed me in the mines / Sings well", "both notes")
	T.ok(rec.user.axes.trust == 60 and rec.user.axes.affection == 30, "the unit's trust, the affection only the other had")
	T.eq(rec.user.label, "friend", "one label: the unit's")
	T.eq(table.concat(rec.user.tags, "|"), "healer|singer", "the tags of both, once")
	T.eq(table.concat(rec.user.feeling, "|"), "gratitude|trust", "the feelings of both")
	T.ok(rec.seen.first == 300 and rec.seen.last == 1000 and rec.seen.count == 5, "met five times between the first and the last")
	T.ok(rec.seen.kinds.group == 3 and rec.seen.kinds.whisper == 2 and rec.seen.guid == G1, "in both ways, the GUID kept")
	T.eq(#rec.seen.facts, 4, "the facts of both")
	T.eq(rec.seen.facts[1].t, 300, "in order of time")
	T.ok(rec.noted.friend, "what was noted")
	local old = NS.cdb.relationships.oldNames[ANNA]
	T.eq(#old, 2, "the safety copy has both records")
	T.eq(SERIALIZE(old[1].rec.user), SERIALIZE(R.UserOf(unit)), "as they were")
	T.eq(old[2].rec.user.label, "rival", "with the choice that gave way")
	-- a role or a trait only one of them has
	Login(Data({ ["Anna-Bell"] = Rec({ traits = { temperament = "cheerful" } }), ["Anna-Bell-Stormrage"] = Rec({ note = "third", role = "innkeeper", roleSource = "user" }), ["Anna Bell"] = Rec({ note = "second" }) }))
	T.eq(Note(ANNA), "second / third", "three records, always in the same order")
	local user = Players()[ANNA].user
	T.ok(user.traits.temperament == "cheerful" and user.role == "innkeeper" and user.roleSource == "user", "the trait of one, the role of the other")
	-- the same note twice is one note
	Login(Data({ ["Anna-Bell"] = Rec({ note = "kind" }), ["Anna Bell"] = Rec({ note = "kind" }) }))
	T.eq(Note(ANNA), "kind", "not repeated")
	-- a record made by the addon alone and one of the player's: the player's word wins
	Login(Data({ ["Anna-Bell"] = Rec({}, nil, { source = "auto" }), ["Anna Bell"] = Rec({}) }))
	T.eq(Players()[ANNA].source, "user", "added by the player")
end)

T.run("names: two long notes are kept whole, and edits do not cut them", function()
	Client(true)
	local a, b = ("a"):rep(230), ("b"):rep(235)
	Login(Data({ ["Anna-Bell"] = Rec({ note = a }), ["Anna Bell"] = Rec({ note = b }) }))
	local whole = a .. " / " .. b
	T.eq(Note(ANNA), whole, "both, whole")
	Login(NS.cdb.relationships)
	T.eq(Note(ANNA), whole, "after another login too")
	RelationsFrame:Open({ kind = "player", key = ANNA })
	ADVANCE(1)
	T.eq(RelationsFrame.frame.dNote:GetText(), whole, "the box shows it all")
	RelationsFrame:Close()
	R:SetNote("player", ANNA, whole:sub(1, 300))
	T.eq(#Note(ANNA), 300, "a shorter one that is still long stays")
	-- release 0.3.9 cuts a note to 240 when it loads: the whole one comes back
	Login(Data({ ["Anna-Bell"] = Rec({ note = a }), ["Anna Bell"] = Rec({ note = b }) }))
	Players()[ANNA].user.note = whole:sub(1, R.NOTE_LEN)
	Login(NS.cdb.relationships)
	T.eq(Note(ANNA), whole, "whole again after 0.3.9 cut it")
	-- also when 0.3.9 moved the person back to the old form (the player said yes to its question about the name)
	local d = NS.cdb.relationships
	d.players["Anna-Bell"], d.players[ANNA] = d.players[ANNA], nil
	d.players["Anna-Bell"].user.note = whole:sub(1, R.NOTE_LEN)
	Login(d)
	T.ok(Note(ANNA) == whole and Keys(Players()) == ANNA, "whole again, under the new form")
	T.ok(#NS.cdb.relationships.oldNames[ANNA] >= 2, "and the copy is still there")
	-- but a note changed in 0.3.9 is the player's
	Players()[ANNA].user.note = "new words"
	Login(NS.cdb.relationships)
	T.eq(Note(ANNA), "new words", "a note changed there is not replaced")
	-- the note of someone who was not joined, and of an NPC, has the usual limit
	R:AddPlayer("Bram Oakes", "user")
	R:SetNote("player", "Bram-Oakes-Forever", ("x"):rep(400))
	T.eq(#Note("Bram-Oakes-Forever"), R.NOTE_LEN, "a typed note as before")
end)

T.run("names: two GUIDs are two people and nothing is joined", function()
	Client(true)
	local d = Data({ ["Anna-Bell"] = Rec({ note = "one" }, { first = 1, last = 2, count = 1, kinds = {}, facts = {}, guid = G1 }),
		["Anna Bell"] = Rec({ note = "two" }, { first = 1, last = 2, count = 1, kinds = {}, facts = {}, guid = G2 }) })
	Login(d)
	T.eq(Keys(Players()), "Anna Bell, Anna-Bell", "both as they were")
	T.ok(Note("Anna-Bell") == "one" and Note("Anna Bell") == "two", "with their notes")
	T.eq(NS.cdb.relationships.oldNames, nil, "nothing changed, no copy")
	T.ok(Has(SERIALIZE(NS.Diagnostics.errors), "2 names left as they were"), "counted")
	T.eq(R:DisplayName("player", "Anna-Bell"), "Anna Bell (Anna-Bell)", "shown so that they can be told apart")
	Cmd("relationships note Anna-Bell first")
	T.ok(Note("Anna-Bell") == "first" and Note("Anna Bell") == "two", "and each can be reached")
	-- the same GUID twice is one person, joined before the clean-up of the GUIDs drops one of them
	Login(Data({ ["Anna-Bell"] = Rec({ note = "one" }, { first = 1, last = 2, count = 1, kinds = {}, facts = {}, guid = G1 }),
		["Anna Bell"] = Rec({ note = "two" }, { first = 1, last = 2, count = 1, kinds = {}, facts = {}, guid = G1 }) }))
	T.ok(Note(ANNA) == "one / two" and Players()[ANNA].seen.guid == G1, "one person, with the GUID")
end)

T.run("names: the limit of the list counts people, not records", function()
	Client(true)
	local players = {}
	local function Name(i) return ("Anna"):rep(1) .. string.char(97 + i % 26, 97 + math.floor(i / 26)) end
	for i = 0, R.MAX_PLAYERS - 1 do
		players[Name(i) .. "-Bell"] = Rec({ note = "n" .. i })
		players[Name(i) .. " Bell"] = Rec({}, nil, { source = "auto" })
	end
	Login(Data(players))
	local n = 0
	for key, rec in pairs(Players()) do
		n = n + 1
		T.ok(key:find("%-Bell%-Forever$") and rec.user.note and rec.seen.count == 2, "joined: " .. key)
	end
	T.eq(n, R.MAX_PLAYERS, "everybody is there, nobody was dropped")
end)

---------------------------------------------------------------------------
-- 6. The account's list and the other characters
---------------------------------------------------------------------------
T.run("names: the shared list is converted too, whoever logs in first", function()
	Client(true)
	local function Account() return Shared({ ["Anna-Bell"] = { user = { note = "shared one" }, source = "user" },
		["Anna Bell"] = { user = { note = "shared two", label = "friend" }, source = "user" } }) end
	local function One() return Data({ ["Anna-Bell"] = Rec({}, nil, { via = "shared" }) }) end
	local function Two() return Data({ ["Anna Bell"] = Rec({ note = "mine" }, nil, { scope = "character" }) }) end
	local results = {}
	for _, order in ipairs({ { One, Two }, { Two, One } }) do
		local account, chars = Account(), {}
		for _, make in ipairs(order) do
			Login(make(), account, true)
			account = NS.gdb.sharedPlayers
			chars[make == One and 1 or 2] = Deep(NS.cdb.relationships)
			T.eq(Keys(account.players), ANNA, "the account's list has one Anna")
			T.eq(account.players[ANNA].user.note, "shared one / shared two", "with both notes")
			T.eq(account.players[ANNA].user.label, "friend", "and the label")
		end
		results[#results + 1] = SERIALIZE({ account, chars })
	end
	T.eq(results[1], results[2], "the same result in either order")
	-- what each character sees
	Login(One(), Account(), true)
	T.eq(Note(ANNA), "shared one / shared two", "the first one sees the shared notes")
	T.eq(Players()[ANNA].seen.count, 1, "with its own meetings")
	Login(Two(), Account(), true)
	T.ok(Has(Note(ANNA), "mine"), "the second one keeps its own note")
	T.eq(NS.gdb.sharedPlayers.version, 1, "the version of the shared list is the one 0.3.9 reads")
end)

T.run("names: no note a character could see goes out of sight", function()
	Client(true)
	-- this character saw two rows: its own Anna, and the account's under the other form
	local mine, account = Data({ ["Anna-Bell"] = Rec({ note = "mine" }, nil, { scope = "character" }) }), Shared({ ["Anna Bell"] = { user = { note = "shared", tags = { "singer" } }, source = "user" } })
	Login(mine, account, true)
	T.eq(Keys(Players()), ANNA, "one person")
	T.eq(Note(ANNA), "mine / shared", "both notes are still visible")
	T.eq(NS.gdb.sharedPlayers.players[ANNA].user.note, "shared", "the account's is as it was")
	-- changed afterwards, it does not come back
	R:SetNote("player", ANNA, "only this")
	Login(NS.cdb.relationships, NS.gdb.sharedPlayers, true)
	T.eq(Note(ANNA), "only this", "an edit stays")
	-- a character that logs in much later, with sharing off, converts its own list alone
	Login(Data({ ["Bram Oakes"] = Rec({ note = "late" }) }), NS.gdb.sharedPlayers, false)
	T.eq(Note("Bram-Oakes-Forever"), "late", "converted at its own login")
end)

T.run("names: data that cannot be written is not touched", function()
	Client(true)
	local newer = Data({ ["Anna-Bell"] = Rec({ note = "x" }) })
	newer.version = R.VERSION + 1
	local before = SERIALIZE(newer.players)
	Login(newer)
	T.eq(SERIALIZE(Players()), before, "data of a newer version")
	T.eq(NS.cdb.relationships.oldNames, nil, "with no copy")
	local account = Shared({ ["Anna-Bell"] = { user = { note = "x" }, source = "user" } })
	account.version = R.SHARED_VERSION + 1
	before = SERIALIZE(account)
	Login(nil, account, true)
	T.eq(SERIALIZE(NS.gdb.sharedPlayers), before, "a newer shared list")
	Login(nil, nil)
end)

---------------------------------------------------------------------------
-- 7. The safety copy
---------------------------------------------------------------------------
T.run("names: the safety copy follows what the player does", function()
	Client(true)
	local function Start(sharing)
		Login(Data({ ["Anna-Bell"] = Rec({ note = "one" }, { first = 1, last = 2, count = 1, kinds = { group = 1 }, facts = {}, guid = G1 }), ["Bram Oakes"] = Rec({ note = "two" }) }),
			Shared({ ["Anna-Bell"] = { user = { note = "s" }, source = "user" } }), sharing)
		return NS.cdb.relationships, NS.gdb.sharedPlayers
	end
	local d, s = Start(true)
	T.ok(d.oldNames[ANNA] and s.oldNames[ANNA] and d.oldNames["Bram-Oakes-Forever"], "both lists have one")
	T.eq(s.oldNames[ANNA][1].rec.seen, nil, "the account's holds no observations")
	T.ok(R:Remove("player", ANNA), "removed")
	T.eq(Keys(d.oldNames), "Bram-Oakes-Forever", "gone from the copy too")
	T.eq(s.oldNames, nil, "in the account too")
	d, s = Start(false)
	R:Remove("player", ANNA)
	T.ok(s.oldNames[ANNA], "sharing off: the account's list is not touched, as before")
	d = Start(false)
	R:Reset("players")
	T.eq(d.oldNames, nil, "erase the players")
	d, s = Start(true)
	R:Reset("shared")
	T.ok(s.oldNames == nil and d.oldNames, "erase the shared list")
	d = Start(false)
	R:ForgetObservations(ANNA)
	T.ok(d.oldNames[ANNA][1].rec.seen == nil and d.oldNames[ANNA][1].rec.user.note == "one", "forget the observations: the choices stay")
	d = Start(false)
	R:ClearGuids()
	T.ok(not Has(SERIALIZE(d), G1), "clear the GUIDs: none is left anywhere")
	-- renamed
	d = Start(false)
	R.session.identity = { [ANNA] = { kind = "renamed", key = ANNA, newKey = "Annie-Bell-Forever", guid = G1, t = time() } }
	T.ok(R:AcceptIdentity(ANNA), "renamed")
	T.ok(d.oldNames["Annie-Bell-Forever"] and not d.oldNames[ANNA], "the copy goes with the person")
	-- removed in an older release, which does not know the copy
	d = Start(false)
	d.players[ANNA] = nil
	Login(d)
	T.eq(Keys(NS.cdb.relationships.oldNames), "Bram-Oakes-Forever", "gone at the next login")
	-- a broken copy does no harm
	for _, bad in ipairs({ 5, { [ANNA] = 5 }, { [ANNA] = { 5, { rec = 5 }, note = 5 } }, { [3] = {} } }) do
		d = Start(false)
		d.oldNames = bad
		Login(d)
		T.eq(Note(ANNA), "one", "a broken copy")
		R:ForgetObservations(ANNA); R:ClearGuids(); R:Remove("player", ANNA)
	end
end)

T.run("names: a note for someone who is not in the list does not replace the note of a namesake", function()
	local STONE = "Anna-Stone-Forever"
	local function User() return R:Get("player", STONE).user end
	Fresh()
	NS.Consent:Disarm()
	Cmd("relationships add Anna Stone")
	-- nothing to lose: it writes, and the answer says whose note it is
	T.ok(Has(Cmd("relationships note Anna Met at the inn"), "Anna Stone"), "the answer names the person")
	T.eq(Note(STONE), "Met at the inn", "an empty note is written at once")
	Cmd("relationships tags Anna Stone healer"); Cmd("relationships label Anna Stone friend")
	for _, c in ipairs({ { "note", "Bell hello" }, { "note", "bell hello" }, { "tags", "Bell singer" }, { "label", "Bell rival" } }) do
		local out = Cmd(("relationships %s Anna %s"):format(c[1], c[2]))
		T.ok(Has(out, "Anna Stone") and Has(out, "repeat the same command"), c[1] .. ": it asks and says whose: " .. out)
		T.eq(Note(STONE), "Met at the inn", c[1] .. ": the note is safe")
		T.eq(table.concat(User().tags, "|"), "healer", c[1] .. ": the tags are safe")
		T.eq(User().label, "friend", c[1] .. ": the label is safe")
	end
	-- another text is another command; the same one again does it
	Cmd("relationships note Anna one"); Cmd("relationships note Anna two")
	T.eq(Note(STONE), "Met at the inn", "a different text asks again")
	Cmd("relationships note Anna two")
	T.eq(Note(STONE), "two", "the same command again writes it")
	T.ok(not Has(Cmd("relationships note Anna two"), "repeat"), "the text that is there already loses nothing")
	-- the whole name never asks
	Cmd("relationships note anna stone three")
	T.eq(Note(STONE), "three", "the whole name writes at once")
	-- the name of someone met now is not a text for a namesake, also when there is nothing to lose
	Cmd("relationships note Anna Stone")
	T.eq(Note(STONE), nil, "emptied")
	R:Propose("Anna Bell", "whisper")
	T.ok(Has(Cmd("relationships note Anna Bell hello"), "Anna Stone"), "someone met: it asks")
	T.eq(Note(STONE), nil, "and writes nothing")
	Cmd("relationships add Anna Bell"); Cmd("relationships note Anna Bell hello")
	T.eq(Note(ANNA), "hello", "once added, the note is hers")
	T.eq(Note(STONE), nil, "and not of the other")
	-- both languages have the question
	for _, lang in ipairs({ "en", "it" }) do
		NS.db.locale = lang
		T.ok(Has(NS:L("rel_whose_confirm", "Anna", "Anna Stone", 30), "Anna Stone"), lang .. ": the question")
	end
	-- with realms the command is as before
	Fresh(false)
	Cmd("relationships add Aldric"); Cmd("relationships note Aldric one"); Cmd("relationships note Aldric two")
	T.eq(Note("Aldric-Stormrage"), "two", "with realms the first name is the name")
	Fresh()
end)

T.run("names: what release 0.3.9 adds under the old form is joined at the next login", function()
	Client(true)
	Login(Data({ ["Anna-Bell"] = Rec({ note = "one" }) }))
	local d = NS.cdb.relationships
	d.players["Anna-Bell"] = Rec({ note = "added in 0.3.9", axes = { trust = 10 } })
	Login(d)
	T.eq(Keys(Players()), ANNA, "one person")
	T.eq(Note(ANNA), "one / added in 0.3.9", "both notes")
	T.eq(Players()[ANNA].user.axes.trust, 10, "and the choice made there")
	T.eq(#NS.cdb.relationships.oldNames[ANNA], 3, "the copy holds each record as it was")
end)

Client(false)
P.realm = nil
R.ForgetOwnRealm()
