-- #379: the keyboard of the Dialog and of the first-run guide in combat. The client protects SetPropagateKeyboardInput
-- there (to be confirmed in game): the addon never calls it in a fight, and no key may stay swallowed. The mock counts a
-- call made in combat (PROPAGATE_BLOCKED) and gives keys as the client does (PRESS_KEY). Only the mock client.
local NS = ...
local W, Wizard = NS.Widgets, NS.Wizard

NS.db.ui.wizardDone = true

-- the fight, in the order of the client: PLAYER_REGEN_DISABLED, then the lockdown. `late`: the other way round
local function Fight(late)
	if late then P.combat = true end
	FIRE("PLAYER_REGEN_DISABLED")
	P.combat = true
end
local function Peace()
	P.combat = false
	FIRE("PLAYER_REGEN_ENABLED")
end
local function Reset()
	Peace()
	if Wizard:IsOpen() then Wizard:GetFrame():Hide() end
	NS.db.ui.wizardDone = true
	ADVANCE(1)
	PRESS_ESCAPE()
	PROPAGATE_BLOCKED = 0
end
-- neither typing nor moving nor Enter is kept by the frame
local function KeysReachTheGame(frame, what)
	for _, key in ipairs({ "W", "SPACE", "ENTER", "1" }) do
		T.ok(PRESS_KEY(frame, key), what .. ": " .. key .. " reaches the game")
	end
end
-- how many times the guide ends while `act` runs
local function Ends(act)
	local print_, n = NS.Print, 0
	NS.Print = function(self, text, ...)
		if text == NS:L("wiz_done") then n = n + 1 end
		return print_(self, text, ...)
	end
	act()
	NS.Print = print_
	return n
end
local function Guide()
	NS.db.ui.wizardDone = false
	T.ok(Wizard:Open(), "the guide opens")
	return Wizard:GetFrame()
end

-- a window with its dialog, as the Journal, the Profile and Relationships make them
local serial = 0
local function Window()
	serial = serial + 1
	local name = "AzerothUnspokenKeyboardTest" .. serial
	local win = CreateFrame("Frame", name, UIParent)
	win:Show()
	W.CloseOnEscape(name)
	return win, W.Dialog(win, name .. "Dialog")
end
local function Ask(d)
	local said = { yes = 0, no = 0 }
	d:Ask({ title = "Forget?", text = "Gone.", confirm = "Forget", cancel = "Keep", danger = true,
		onConfirm = function() said.yes = said.yes + 1 end, onCancel = function() said.no = said.no + 1 end })
	return said
end

---------------------------------------------------------------------------
-- the guide. The first test builds it, in combat: it must stay the first one
---------------------------------------------------------------------------
T.run("#379: a guide first built in combat takes no keyboard until the fight ends", function()
	Reset()
	T.eq(Wizard:GetFrame(), nil, "not built yet")
	Fight()
	local w = Guide()
	T.eq(PROPAGATE_BLOCKED, 0, "no call in combat")
	T.ok(w._s.keyboard == false, "without the keyboard: the client's default would keep every key")
	KeysReachTheGame(w, "guide")
	Peace()
	T.ok(w._s.keyboard == true and w._s.propagate == true, "the fight over, it takes the keyboard and lets keys go on")
	T.ok(not PRESS_KEY(w, "ESCAPE") and not Wizard:IsOpen(), "and Esc is its own again")
end)

T.run("#379: a fight leaves the guide open on its step, and keys go to the game", function()
	for _, late in ipairs({ false, true }) do
		Reset()
		local w = Guide()
		w.next:Click()
		w.next:Click()
		Fight(late)
		T.ok(Wizard:IsOpen() and Wizard:Step() == 3, "open, on the same step")
		T.ok(not NS.db.ui.wizardDone, "and not marked as done")
		KeysReachTheGame(w, "guide")
		T.eq(PROPAGATE_BLOCKED, 0, "no call in combat")
	end
end)

T.run("#379: Esc in combat reaches the game, whose Esc ends the guide once", function()
	Reset()
	local w = Guide()
	Fight()
	local reached
	local ends = Ends(function() reached = PRESS_KEY(w, "ESCAPE") end)
	T.ok(reached, "the key goes on: it cannot be kept in combat")
	T.ok(not Wizard:IsOpen() and NS.db.ui.wizardDone, "the client's Esc closes the guide")
	T.eq(ends, 1, "and it ends once")
	T.eq(PROPAGATE_BLOCKED, 0, "no call in combat")
end)

T.run("#379: Esc ends the guide, then a fight, then the guide again: nothing is swallowed", function()
	-- the fight comes a frame later, or in the same frame as Esc, or with its event late
	for _, case in ipairs({ { wait = true }, {}, { late = true } }) do
		Reset()
		local w = Guide()
		T.ok(not PRESS_KEY(w, "ESCAPE") and w._s.propagate == false, "Esc stays with the guide")
		if case.wait then
			ADVANCE(0.1)
			T.eq(w._s.propagate, true, "the next frame puts the value back")
		end
		Fight(case.late)
		ADVANCE(0.1)
		Guide()
		KeysReachTheGame(w, "guide reopened in combat")
		T.eq(PROPAGATE_BLOCKED, 0, "no call in combat")
		Peace()
		T.ok(w._s.keyboard == true and w._s.propagate == true, "the fight over, Esc is its own again")
	end
end)

T.run("#379: the next frame after Esc can be in combat already", function()
	Reset()
	local w = Guide()
	PRESS_KEY(w, "ESCAPE")
	P.combat = true   -- no event at all
	ADVANCE(0.1)
	Guide()
	KeysReachTheGame(w, "guide")
	T.eq(PROPAGATE_BLOCKED, 0, "no call in combat")
end)

T.run("#379: in a fight a frame at rest makes no keyboard call", function()
	for _, late in ipairs({ false, true }) do
		Reset()
		local w = Guide()
		local win, d = Window()
		Ask(d)
		local propagate, keyboard = PROPAGATE_CALLS, KEYBOARD_CALLS
		Fight(late)
		Ask(d)   -- the fight cancelled the first question
		for _, frame in ipairs({ d, w }) do KeysReachTheGame(frame, "at rest") end
		PRESS_KEY(d, "ESCAPE")   -- the client's Esc closes both
		T.ok(not d:IsShown() and not Wizard:IsOpen() and not win:IsShown(), "both heard the keys until closed")
		T.eq(PROPAGATE_CALLS, propagate, "no SetPropagateKeyboardInput" .. (late and ", late event" or ""))
		T.eq(KEYBOARD_CALLS, keyboard, "no EnableKeyboard" .. (late and ", late event" or ""))
	end
end)

---------------------------------------------------------------------------
-- the Dialog
---------------------------------------------------------------------------
T.run("#379: outside combat Esc cancels the dialog only, and other keys make no call", function()
	Reset()
	local win, d = Window()
	local said = Ask(d)
	local calls = PROPAGATE_CALLS
	-- UI-AC2: Tab and Enter are the dialog's, as Esc is; every other key goes on
	for _, key in ipairs({ "W", "SPACE", "1" }) do T.ok(PRESS_KEY(d, key), "dialog: " .. key .. " reaches the game") end
	T.eq(PROPAGATE_CALLS, calls, "the value is already right")
	T.ok(not PRESS_KEY(d, "ESCAPE"), "Esc stays with the dialog")
	T.ok(not d:IsShown() and win:IsShown(), "the dialog closes, the window stays")
	T.ok(said.no == 1 and said.yes == 0, "as a cancel")
	ADVANCE(0.1)
	T.eq(d._s.propagate, true, "and the value is put back on the next frame")
end)

T.run("#379: a fight cancels an open question, as Cancel does", function()
	for _, late in ipairs({ false, true }) do
		Reset()
		local win, d = Window()
		local said = Ask(d)
		Fight(late)
		T.ok(not d:IsShown() and win:IsShown(), "the dialog closes, the window stays")
		T.ok(said.no == 1 and said.yes == 0, "cancelled once, never confirmed")
		Peace()
		Fight(late)
		T.eq(said.no, 1, "a second fight cancels nothing")
		T.eq(PROPAGATE_BLOCKED, 0, "no call in combat")
	end
end)

T.run("#379: a dialog first built in combat takes no keyboard; the client's Esc cancels it once", function()
	Reset()
	Fight()
	local win, d = Window()
	local said = Ask(d)
	T.ok(d._s.keyboard == false, "no keyboard: the client's default would keep every key")
	KeysReachTheGame(d, "dialog")
	T.ok(PRESS_KEY(d, "ESCAPE"), "Esc goes on to the game")
	T.ok(not d:IsShown() and not win:IsShown(), "whose Esc closes the dialog and the window under it")
	T.ok(said.no == 1 and said.yes == 0, "cancelled once")
	T.eq(PROPAGATE_BLOCKED, 0, "no call in combat")
	Peace()
	T.ok(d._s.keyboard == true and d._s.propagate == true, "the fight over, it takes the keyboard again")
end)

T.run("#379: a question asked in combat on a dialog built before: the client's Esc cancels it once", function()
	Reset()
	local win, d = Window()
	Fight()
	local said = Ask(d)
	KeysReachTheGame(d, "dialog")
	T.ok(PRESS_KEY(d, "ESCAPE"), "Esc goes on to the game")
	T.ok(not d:IsShown() and said.no == 1 and said.yes == 0, "cancelled once")
	T.eq(PROPAGATE_BLOCKED, 0, "no call in combat")
	T.ok(not win:IsShown(), "with its window")
end)

T.run("#379: Esc on a dialog, then a fight, then a question again: nothing is swallowed", function()
	for _, case in ipairs({ { wait = true }, {}, { late = true } }) do
		Reset()
		local win, d = Window()
		Ask(d)
		PRESS_KEY(d, "ESCAPE")
		if case.wait then ADVANCE(0.1) end
		Fight(case.late)
		ADVANCE(0.1)
		local said = Ask(d)
		KeysReachTheGame(d, "dialog reopened in combat")
		T.eq(PROPAGATE_BLOCKED, 0, "no call in combat")
		d:Answer(false)
		Peace()
		T.ok(d._s.keyboard == true and d._s.propagate == true, "the fight over, Esc is its own again")
		said = Ask(d)
		T.ok(not PRESS_KEY(d, "ESCAPE") and win:IsShown() and said.no == 1, "and cancels the dialog only")
	end
end)
