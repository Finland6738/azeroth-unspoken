-- Tests of Systems/Notices.lua (CODE-3): the one gate of the private notices. One state at a time closes it, for the question
-- alone (Free) and for the two ways of showing; what each caller does with a closed gate is in the test file of its module.
local NS = ...
local Notices, Narrator = NS.Notices, NS.Narrator

local function Fresh()
	NS.db.enabled, NS.paused, NS.db.intensity = true, false, 50
	NS.db.output.privateNarrator = true
	P.combat, P.cinematic = false, false
	Narrator:Clear()
	Narrator:ClearHistory()
end

local function Shown()
	local n = 0
	for _, h in ipairs(Narrator.history) do if h.notice then n = n + 1 end end
	return n
end

T.run("Notices: a free moment shows the words and says so", function()
	Fresh()
	T.eq(Notices:Free(), true, "free")
	T.eq(Notices:Show("rel_letter_notice", "Farley"), true, "shown")
	T.eq(Shown(), 1, "one notice")
	local h = Narrator.history[#Narrator.history]
	T.eq(h.text, NS:L("rel_letter_notice", "Farley"), "the text of the key with its arguments")
	T.eq(Notices:ShowAfterFight("rel_letter_notice", "Farley"), true, "the other way too")
	T.eq(Shown(), 2, "a second one")
end)

T.run("Notices: each state that closes the gate, alone", function()
	local db, notice = NS.db, Narrator.Notice
	for _, case in ipairs({
		{ "paused", function() NS.paused = true end, function() NS.paused = false end },
		{ "intensity 0", function() NS.db.intensity = 0 end, function() NS.db.intensity = 50 end },
		{ "the narrator's box off", function() NS.db.output.privateNarrator = false end, function() NS.db.output.privateNarrator = true end },
		{ "a cinematic", function() P.cinematic = true end, function() P.cinematic = false end },
		{ "no narrator", function() Narrator.Notice = nil end, function() Narrator.Notice = notice end },
		{ "no settings yet", function() NS.db = nil end, function() NS.db = db end },
	}) do
		Fresh()
		case[2]()
		local free, held = Notices:Free(), Notices:Free(true)
		local shown, after = Notices:Show("rel_letter_notice", "Farley"), Notices:ShowAfterFight("rel_letter_notice", "Farley")
		case[3]()
		T.eq(free, false, case[1] .. ": not free")
		T.eq(held, false, case[1] .. ": not free after a fight either")
		T.eq(shown, false, case[1] .. ": Show says no")
		T.eq(after, false, case[1] .. ": ShowAfterFight says no")
		T.eq(Shown(), 0, case[1] .. ": nothing shown")
		ADVANCE(30)
		T.eq(Shown(), 0, case[1] .. ": nothing was queued")
		T.eq(Notices:Free(), true, case[1] .. ": over, free again")
	end
end)

T.run("Notices: a fight closes the gate, but not for a notice held until its end", function()
	Fresh()
	P.combat = true
	T.eq(Notices:Free(), false, "not free in a fight")
	T.eq(Notices:Show("rel_letter_notice", "Farley"), false, "Show says no")
	T.eq(Shown(), 0, "nothing shown")
	T.eq(Notices:Free(true), true, "the caller knows the fight is over")
	T.eq(Notices:ShowAfterFight("rel_letter_notice", "Farley"), true, "shown")
	T.eq(Shown(), 1, "one notice")
	P.combat = false
end)
