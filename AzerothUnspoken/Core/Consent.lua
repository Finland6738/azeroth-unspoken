-- Azeroth Unspoken: consents that cannot be given by mistake (#178, ADR 0003, D12 and D11 in #130).
-- Four settings need a deliberate yes: automatic sending in chat, the account-shared list, reading other players'
-- Total RP 3 profiles and proximity. Turning one ON takes two steps, and the second one can never be a double-click:
--   1. the player asks (a click, a command): the full warning appears in a dialog (W.Dialog, over the window the player is in) with
--      the explicit buttons, or, when no dialog can be built, in chat; nothing changes yet;
--   2. the answer counts only after MIN_DELAY seconds (the dialog's Turn on button is disabled until then) and within
--      WINDOW seconds: the same button again, the same command again, or the dialog's Turn on.
-- Turning a consent OFF is always one step. Every consent has an `id` and a definition from the module that owns it:
--   { text = <interface key of the warning>, accept = function() ... end }
local ADDON, NS = ...
local Compat = NS.Compat
---@class AUConsent
local Consent = NS:RegisterModule("consent")
NS.Consent = Consent

Consent.MIN_DELAY = 2   -- seconds the confirmation stays blocked after the warning appears: time to read it
Consent.WINDOW = 30     -- seconds the question stays open (it is asked again after that)

local items = {}        -- [id] = { text, accept }
local asked = {}        -- [id] = GetTime() of the warning
local listeners = {}

---@param id string
---@param def { text: string, accept: fun() }
function Consent:Register(id, def)
	items[id] = def
end

---Windows that show a consent register a function to redraw it when its state changes with the time.
---@param fn fun()
function Consent:OnChange(fn)
	table.insert(listeners, fn)
end

local function Notify()
	for _, fn in ipairs(listeners) do pcall(fn) end
end

---@param id string
---@return "idle"|"reading"|"ready" state idle: not asked (or expired); reading: the warning is up, not confirmable yet
function Consent:State(id)
	local t = asked[id]
	if not t then return "idle" end
	local elapsed = GetTime() - t
	if elapsed > self.WINDOW then return "idle" end
	if elapsed < self.MIN_DELAY then return "reading" end
	return "ready"
end

---@param id string
---@return boolean open the question is open (reading or ready)
function Consent:IsOpen(id)
	return self:State(id) ~= "idle"
end

-- The question is a dialog of the addon (UI-AC4, W.Dialog), over the window the player is in: the setup guide, the main window, or
-- neither (a command, the client's own Settings): then a card in the middle of the screen. It is not the client's StaticPopup: that frame
-- is shared with the game, so a timer could enable a button that asked something else by then (#448), and its Esc reached the window under
-- it (#452). Here Esc cancels the question and nothing else.
local open           -- { id, dialog } while a question is on screen
local free, guides   -- the dialog with no window under it; the ones of other windows, by window

local from           -- the window of the control that is asking: nil when nobody said it, false outside every window of the addon

---Runs `fn` as the click of `control`: a question it asks goes over the window the control is in. The window raised last is not always
---that one: the client raises a window also for a click on something in it, and tells nobody.
---@param control table
---@param fn fun(...)
function Consent:AskedFrom(control, fn, ...)
	local before, w = from, control
	from = false
	while type(w) == "table" and w ~= UIParent and not from do
		for _, window in ipairs(NS.Windows.list) do if window == w then from = w end end
		w = w:GetParent()
	end
	local ok, err = pcall(fn, ...)
	from = before
	if not ok then error(err, 0) end
end

---Cancels the question that is over `window` (it goes to another page).
---@param window table
function Consent:LeavePage(window)
	if open and open.dialog:GetParent() == window then self:Cancel(open.id) end
end

---The dialog for a question asked now, built the first time; nil when the client cannot build one (the warning goes to the chat).
---@return table? dialog
function Consent:Dialog()
	local W, Shell, Windows = NS.Widgets, NS.Shell, NS.Windows
	if not W then return nil end
	local top = from
	if from == nil then top = Windows and Windows:Top() end
	local ok, d = pcall(function()
		if top and Shell and Shell.dialog and Shell.dialog:GetParent() == top then return Shell.dialog end
		if top then
			guides = guides or {}
			guides[top] = guides[top] or W.Dialog(top, (top.auName or "AzerothUnspoken") .. "Question", { width = 440 })
			return guides[top]
		end
		if not free then
			free = W.Dialog(UIParent, "AzerothUnspokenQuestion", { width = 440, free = true })
			free:SetFrameStrata("FULLSCREEN_DIALOG")   -- over the client's Settings too, where a consent can be turned on
		end
		return free
	end)
	if not ok then
		NS.Diagnostics:Error("consent", tostring(d))
		return nil
	end
	return d
end

-- takes the question off the screen without answering it
local function HideDialog(id)
	if not open or open.id ~= id then return end
	local d = open.dialog
	open = nil
	if d.question and d.question.consent == id then
		d.question = nil
		d:Hide()
	end
end

---Shows the warning: its first paragraph is the title. False when there is no dialog (the caller falls back to chat).
local function ShowDialog(id, def)
	local d = Consent:Dialog()
	if not d then return false end
	local text = NS:L(def.text)
	local title, rest = text:match("^(.-)\n\n(.+)$")
	d:Ask({ consent = id, icon = "privacy_tip", title = title or "", text = rest or text,
		confirm = NS:L("consent_turn_on"), cancel = NS:L("consent_cancel"),
		-- Turn on cannot be pressed while the player reads: a double-click cannot reach it
		delay = Consent.MIN_DELAY, expires = Consent.WINDOW,
		note = NS:L("consent_note_wait"), ready = NS:L("consent_note_ready"),
		onConfirm = function() open = nil; Consent:Confirm(id) end,
		onCancel = function() open = nil; Consent:Cancel(id) end })
	if d == free then NS.Widgets.ApplyScale(d.card) end   -- the windows give their own scale to theirs
	open = { id = id, dialog = d }
	return true
end

---Opens the question: shows the warning, changes nothing.
---@param id string
---@return "asked"|"none" result
function Consent:Ask(id)
	local def = items[id]
	if not def then return "none" end
	if open and open.id ~= id then self:Cancel(open.id) end   -- one question at a time
	if not ShowDialog(id, def) then NS:Print(NS:L(def.text)) end
	asked[id] = GetTime()
	C_Timer.After(self.MIN_DELAY, Notify)
	C_Timer.After(self.WINDOW + 0.5, Notify)
	Notify()
	return "asked"
end

---The answer: counts only when the warning has been up for MIN_DELAY seconds and not longer than WINDOW.
---@param id string
---@return "confirmed"|"wait"|"none" result wait: too early, or nothing was asked
function Consent:Confirm(id)
	local def = items[id]
	if not def then return "none" end
	local state = self:State(id)
	if state == "idle" then return "none" end
	if state == "reading" then return "wait" end
	asked[id] = nil
	HideDialog(id)
	def.accept()
	Notify()
	return "confirmed"
end

---The one entry for a click or a command that wants the consent ON: asks the first time, confirms when the second
---step comes late enough, and ignores a second step that comes too early (the double-click).
---@param id string
---@return "asked"|"wait"|"confirmed"|"none" result
function Consent:Step(id)
	local state = self:State(id)
	if state == "ready" then return self:Confirm(id) end
	if state == "reading" then return "wait" end
	return self:Ask(id)
end

---Withdraws the question (the player chose something else, the consent was turned off, a reset).
---@param id string
function Consent:Cancel(id)
	if asked[id] == nil then return end
	asked[id] = nil
	HideDialog(id)
	Notify()
end

---Forgets every open question (tests, reset).
function Consent:Reset()
	for id in pairs(asked) do self:Cancel(id) end
	self:Disarm()
end

---------------------------------------------------------------------------
-- Destructive commands (#369): one rule for all of them
---------------------------------------------------------------------------
-- A command that deletes something and cannot be undone changes nothing the first time: it says what would be lost. The
-- same command again within REPEAT_SECONDS does it. One command waits at a time, so a different destructive command, or
-- the same one on a different target, asks again. The windows ask the same question with a dialog or a second click.
Consent.REPEAT_SECONDS = 30
local waiting     -- { action, untilT }

---@param action string the command and its resolved target, e.g. "journal delete 12"
---@return boolean confirmed true: this is the second time, do it; false: ask
function Consent:Repeated(action)
	local now = GetTime()
	if waiting and waiting.action == action and now <= waiting.untilT then
		waiting = nil
		return true
	end
	waiting = { action = action, untilT = now + self.REPEAT_SECONDS }
	return false
end

---Forgets the command that waits (a mistyped argument arms nothing, #359).
function Consent:Disarm()
	waiting = nil
end
