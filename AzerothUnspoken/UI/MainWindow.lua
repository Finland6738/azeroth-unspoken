-- Azeroth Unspoken: the main window (UI-AC3, docs/specs/ui-style.md section 7.1, ADR 0064): one window of its own for the Journal,
-- Relationships, the Soul, the Settings and Info. This file is the window (its size, its place, its scale, the title bar, the grip
-- and the room it gives the narrator); UI/Shell.lua is what it shows (the rail, the row of tabs, the pages).
-- Adapted from Azeroth Accord (`AzerothAccord/UI/Window.lua`), same owner, GPL-3.0 (ADR 0064), with the fixes it needed in the game:
-- * the place is the window's centre, from the centre of the screen and in the screen's units, so a change of scale never moves it;
--   the window is always whole on the screen and never larger than it, at every scale, after a resize and on another screen;
-- * it is moved by what the pointer moves, not with the client's StartMoving, which stuck to the edges of the screen; OnUpdate runs
--   only while it is dragged;
-- * the corner that is dragged stops at the edge of the screen.
-- From Azeroth Threatwarden (same owner, GPL-3.0): a saved size too large for this screen is shown smaller and is not rewritten, and a
-- click on the grip that moves nothing saves nothing.
-- This addon's own: the largest scale is the one at which the smallest window still fits the screen (#383), so no page is ever
-- narrower than it was drawn for; and the dock, the strip at the bottom where the narrator's box goes when no room is left beside
-- the window (#377).
-- Every frame is ordinary and unprotected: opening, closing, moving and resizing are allowed in a fight. Lua 5.1. Not tried in the
-- game client.
local ADDON, NS = ...
local W, Theme = NS.Widgets, NS.Theme
local max, min, floor, abs = math.max, math.min, math.floor, math.abs

---@class AUMainWindow
local MainWindow = NS:RegisterModule("mainWindow")
NS.MainWindow = MainWindow

MainWindow.NAME = "AzerothUnspokenWindow"
-- in the window's own units: at scale 1 they are the screen's
MainWindow.WIDTH, MainWindow.HEIGHT = 1040, 700
MainWindow.MIN_WIDTH, MainWindow.MIN_HEIGHT = 760, 520
MainWindow.MAX_WIDTH, MainWindow.MAX_HEIGHT = 1600, 1000
MainWindow.ROOM_W, MainWindow.ROOM_H = 40, 80   -- what the first size leaves of a small screen around it
MainWindow.DOCK_GAP = 8
-- the windows before UI-AC3, in the order their place is taken: the size each one had, to find its centre
MainWindow.OLD = {
	{ "AzerothUnspokenJournal", 860, 640 }, { "AzerothUnspokenRelations", 860, 640 }, { "AzerothUnspokenProfile", 944, 660 },
}
MainWindow.OLD_EXPORT = "AzerothUnspokenJournalExport"

local frame

---------------------------------------------------------------------------
-- Arithmetic (no frames: the tests call it)
---------------------------------------------------------------------------
---The screen in its own units, or nil while the client has none.
function MainWindow.Screen()
	local w, h = UIParent:GetWidth(), UIParent:GetHeight()
	if type(w) == "number" and type(h) == "number" and w > 0 and h > 0 then return w, h end
	return nil
end

---The scale of the window: the player's, or less on a screen where the smallest window would not fit at it.
---@return number
function MainWindow.Scale()
	return W.FitScale(W.WindowScale(), MainWindow.MIN_WIDTH, MainWindow.MIN_HEIGHT)
end

---A size inside the bounds that fits a screen `sw` by `sh` at scale `k`. Without a size, the first one.
---@return number width
---@return number height
function MainWindow.FitSize(w, h, sw, sh, k)
	local M = MainWindow
	if not (w and h) then
		w, h = M.WIDTH, M.HEIGHT
		if sw then w, h = min(w, (sw - M.ROOM_W) / k), min(h, (sh - M.ROOM_H) / k) end
	end
	w, h = max(M.MIN_WIDTH, min(M.MAX_WIDTH, w)), max(M.MIN_HEIGHT, min(M.MAX_HEIGHT, h))
	if sw then w, h = min(w, sw / k), min(h, sh / k) end
	return w, h
end

---The centre nearest to x, y (from the centre of the screen) that keeps a window `w` by `h` (in the screen's units) whole on it.
function MainWindow.ClampCenter(x, y, w, h, sw, sh)
	local rx, ry = max(0, (sw - w) / 2), max(0, (sh - h) / 2)
	return max(-rx, min(rx, x)), max(-ry, min(ry, y))
end

---------------------------------------------------------------------------
-- The saved place: AzerothUnspokenCharacterDB.windows[NAME] = { "CENTER", "CENTER", x, y, w = , h = }
---------------------------------------------------------------------------
local function Places()
	local c = NS.cdb
	if type(c) ~= "table" then return nil end
	if type(c.windows) ~= "table" then c.windows = {} end
	return c.windows
end

---The centre of a window saved before UI-AC3 (an anchor of the screen and an offset in the units of that window, `k` its scale).
---@return number? x
---@return number? y
function MainWindow.OldCentre(pos, w, h, k, sw, sh)
	if not W.IsPosition(pos) then return nil end
	local function Along(point, width, height)
		local x = point:find("LEFT") and -width / 2 or point:find("RIGHT") and width / 2 or 0
		local y = point:find("BOTTOM") and -height / 2 or point:find("TOP") and height / 2 or 0
		return x, y
	end
	local rx, ry = Along(pos[2], sw, sh)
	local px, py = Along(pos[1], w * k, h * k)
	return rx + tonumber(pos[3]) * k - px, ry + tonumber(pos[4]) * k - py
end

---The first time, the main window takes the place of the window it replaces that the player moved (the journal's, else the
---Relationships', else the soul's). The old entries and the export's are then dropped.
function MainWindow.Migrate()
	local list = Places()
	local sw, sh = MainWindow.Screen()
	if not list or not sw then return end
	for _, old in ipairs(MainWindow.OLD) do
		if not list[MainWindow.NAME] then
			local x, y = MainWindow.OldCentre(list[old[1]], old[2], old[3], W.WindowScale(), sw, sh)
			if x then list[MainWindow.NAME] = { "CENTER", "CENTER", x, y } end
		end
	end
	for _, old in ipairs(MainWindow.OLD) do list[old[1]] = nil end
	list[MainWindow.OLD_EXPORT] = nil
end

local function Saved()
	local list = Places()
	local pos = list and list[MainWindow.NAME]
	if not W.IsPosition(pos) then return nil end
	return pos
end

local function Save(size)
	local list = Places()
	if not list or not frame then return end
	local old = Saved()
	list[MainWindow.NAME] = { "CENTER", "CENTER", floor(frame.x * 10 + 0.5) / 10, floor(frame.y * 10 + 0.5) / 10,
		w = size and floor(frame.w + 0.5) or old and old.w, h = size and floor(frame.h + 0.5) or old and old.h }
end

---------------------------------------------------------------------------
-- Place and size
---------------------------------------------------------------------------
-- puts the frame where frame.x, frame.y say (the centre, in the screen's units), with the size frame.w, frame.h (its own units),
-- always whole on the screen
local function Put()
	local sw, sh = MainWindow.Screen()
	local k = MainWindow.Scale()
	if frame:GetScale() ~= k then
		frame:SetScale(k)
		Theme.RefreshLines()   -- whole pixels of the new scale (#470)
	end
	frame.w, frame.h = MainWindow.FitSize(frame.w, frame.h, sw, sh, k)
	if sw then frame.x, frame.y = MainWindow.ClampCenter(frame.x, frame.y, frame.w * k, frame.h * k, sw, sh) end
	frame:SetSize(frame.w, frame.h)
	frame:ClearAllPoints()
	frame:SetPoint("CENTER", UIParent, "CENTER", frame.x / k, frame.y / k)
end

-- the place this character left it in, else the middle of the screen
local function Place()
	MainWindow.Migrate()
	local pos = Saved()
	frame.x, frame.y = pos and tonumber(pos[3]) or 0, pos and tonumber(pos[4]) or 0
	frame.w, frame.h = pos and pos.w or nil, pos and pos.h or nil
	Put()
end

-- after a move or a change of size: the pages are laid out again and the narrator finds its place beside the window
local function Moved(resized)
	if resized and NS.Shell then NS.Shell:Layout() end
	if NS.Windows then NS.Windows:Avoid() end
end

-- the pointer in the screen's units
local function Cursor()
	local x, y = NS.Compat.SafeCall("GetCursorPosition")
	local s = UIParent:GetEffectiveScale()
	if type(x) ~= "number" or type(y) ~= "number" or type(s) ~= "number" or s <= 0 then return nil end
	return x / s, y / s
end

-- The window follows the pointer by what the pointer moves, held inside the screen: pushed against an edge it stops there, and it
-- comes away from it as soon as the pointer turns back.
local function FollowMove()
	local d = frame.drag
	local cx, cy = Cursor()
	if not (d and cx) then return end
	frame.x, frame.y = frame.x + cx - d.x, frame.y + cy - d.y
	d.x, d.y = cx, cy
	Put()
end

-- the bottom right corner follows the pointer and stops at the edge of the screen; the top left one stays where it is
local function FollowSize()
	local d = frame.sizing
	local cx, cy = Cursor()
	local sw, sh = MainWindow.Screen()
	if not (d and cx and sw) then return end
	local k = MainWindow.Scale()
	local w = max(MainWindow.MIN_WIDTH, min(MainWindow.MAX_WIDTH, d.w + (cx - d.x) / k, (sw / 2 - d.left) / k))
	local h = max(MainWindow.MIN_HEIGHT, min(MainWindow.MAX_HEIGHT, d.h - (cy - d.y) / k, (d.top + sh / 2) / k))
	if abs(w - frame.w) >= 0.5 or abs(h - frame.h) >= 0.5 then
		frame.w, frame.h = w, h
		frame.x, frame.y = d.left + w * k / 2, d.top - h * k / 2
		Put()
		d.stale = true
	end
	-- the page is laid out at most twenty times a second while the corner moves, and once more when it is let go
	local now = GetTime()
	if d.stale and now - (d.drawn or 0) >= 0.05 then
		d.drawn, d.stale = now, nil
		Moved(true)
	end
end

local function Follow(fn) frame.mover:SetScript("OnUpdate", fn) end

function MainWindow:BeginMove()
	if not frame or frame.drag or frame.sizing then return end
	local x, y = Cursor()
	if not x then return end
	W.HideTip()
	frame.drag = { x = x, y = y }
	Follow(FollowMove)
end

function MainWindow:EndMove()
	if not frame or not frame.drag then return end
	FollowMove()
	frame.drag = nil
	Follow(nil)
	Save()
	Moved(false)
end

function MainWindow:BeginResize()
	if not frame or frame.sizing then return end
	self:EndMove()
	local x, y = Cursor()
	if not x then return end
	W.HideTip()
	local k = MainWindow.Scale()
	frame.sizing = { x = x, y = y, w = frame.w, h = frame.h, left = frame.x - frame.w * k / 2, top = frame.y + frame.h * k / 2 }
	Follow(FollowSize)
end

function MainWindow:EndResize()
	local d = frame and frame.sizing
	if not d then return end
	FollowSize()
	frame.sizing = nil
	Follow(nil)
	if abs(frame.w - d.w) >= 0.5 or abs(frame.h - d.h) >= 0.5 then Save(true) end   -- else clicked and let go where it was
	Moved(true)
end

---Where the window is on the screen: left, bottom, right, top in the screen's units (UI/Windows.lua).
function MainWindow:Rect()
	local sw, sh = MainWindow.Screen()
	if not frame or not sw then return nil end
	local k = MainWindow.Scale()
	local cx, cy, w, h = sw / 2 + frame.x, sh / 2 + frame.y, frame.w * k, frame.h * k
	return cx - w / 2, cy - h / 2, cx + w / 2, cy + h / 2
end

---------------------------------------------------------------------------
-- The narrator's dock (#377)
---------------------------------------------------------------------------
---Room for the narrator's box, `width` by `height` in the screen's units, when none is left around the window: a strip over the
---window's bottom edge. The page above gets shorter for as long as the box is there, so neither covers the other. nil height: the
---strip goes. Returns where the box goes (its bottom left corner on the screen).
---@param width? number
---@param height? number
---@param left? number where the player keeps the box: it stays as near to it as the window allows
---@return number? left
---@return number? bottom
function MainWindow:Dock(width, height, left)
	if not frame then return nil end
	local k, gap = MainWindow.Scale(), MainWindow.DOCK_GAP
	local room = height and height / k + 2 * gap or 0
	if abs(room - frame.dockRoom) > 0.5 then
		frame.dockRoom = room
		frame.body:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 0, room)
		frame.dockLine:SetShown(room > 0)
		frame.dockLine:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 0, room)
		if NS.Shell then NS.Shell:Layout() end   -- which sets the rail, and the line's left end with it
	end
	if not height then return nil end
	local l, b, r = self:Rect()
	local least, most = l + (frame.rail + gap) * k, r - width - 32 * k   -- the grip keeps its corner
	return max(least, min(max(most, least), left or least)), b + gap * k
end

---The width of the rail: the strip is at its right.
---@param width number
function MainWindow:SetRail(width)
	frame.rail = width
	frame.dockLine:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", width, frame.dockRoom)
end

---@return boolean docked the narrator's box is inside the window now
function MainWindow:IsDocked() return frame ~= nil and frame.dockRoom > 0 end

---------------------------------------------------------------------------
-- The frame
---------------------------------------------------------------------------
local function BuildTitleBar(f)
	local bar = W.TitleBar(f, { title = NS.name, subtitle = NS.version, onClose = function() MainWindow:Close() end })
	bar:SetPoint("TOPLEFT", f, "TOPLEFT", 0, 0)
	bar:SetPoint("TOPRIGHT", f, "TOPRIGHT", 0, 0)
	bar:EnableMouse(true)
	bar:RegisterForDrag("LeftButton")
	bar:SetScript("OnDragStart", function() MainWindow:BeginMove() end)
	bar:SetScript("OnDragStop", function() MainWindow:EndMove() end)
	bar:SetScript("OnMouseDown", function() NS.Windows:Raise(f) end)
	W.Tooltip(bar.close, function() return NS:L("win_close_tip") end, "BOTTOM")
	-- #490: the pause of the narrator, always at hand while the window is open; the badge says it in words
	bar.pause = W.IconButton(bar, { icon = "pause", onClick = function() NS.Director:TogglePause() end })
	bar.pause:SetPoint("RIGHT", bar.close, "LEFT", -4, 0)
	W.Tooltip(bar.pause, function() return NS:L(NS.paused and "opt_resume" or "opt_pause") end, "BOTTOM")
	bar.status:ClearAllPoints()
	bar.status:SetPoint("RIGHT", bar.pause, "LEFT", -8, 0)
	f.titleBar, f.title, f.subtitle, f.closeBox = bar, bar.title, bar.subtitle, bar.close
	function f:SetStatus(text, tone) self.titleBar:SetStatus(text, tone) end
end

local function BuildGrip(f)
	local grip = CreateFrame("Button", nil, f)
	grip:SetSize(24, 24)   -- the area that answers the pointer; the mark in its corner is 16
	grip:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -1, 1)
	grip:SetFrameLevel((f:GetFrameLevel() or 1) + 60)   -- over the pages
	grip.icon = W.Icon(grip, "south_east", 16, "text-3")
	grip.icon:SetPoint("BOTTOMRIGHT", grip, "BOTTOMRIGHT", -3, 3)
	grip:SetScript("OnEnter", function(self) Theme.Tint(self.icon, "accent-text") end)
	grip:SetScript("OnLeave", function(self) Theme.Tint(self.icon, "text-3") end)
	W.Tooltip(grip, function() return not frame.sizing and NS:L("win_resize_tip") or nil end, "LEFT")
	grip:SetScript("OnMouseDown", function() MainWindow:BeginResize() end)
	grip:SetScript("OnMouseUp", function() MainWindow:EndResize() end)
	f.grip = grip
end

-- the pause, in the title bar
function MainWindow:PaintPause()
	if not frame then return end
	frame.titleBar.pause:SetIcon(NS.paused and "play_arrow" or "pause")
	frame:SetStatus(NS.paused and NS:L("paused_badge") or nil, "warn")
end

local function Build()
	local f = CreateFrame("Frame", MainWindow.NAME, UIParent)
	f:Hide()   -- #192: hidden before anything else can fail, so a broken build never leaves a frame that blocks clicks
	frame = f
	f.auName, f.auTextScope, f.dockRoom, f.rail = MainWindow.NAME, true, 0, 0
	f:SetMovable(true)
	f:SetClampedToScreen(true)
	-- the client must not keep a place of its own for it: the addon saves it
	if f.SetDontSavePosition then f:SetDontSavePosition(true) end
	f:EnableMouse(true)   -- a click on the window does not fall through to the world
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", function() MainWindow:BeginMove() end)
	f:SetScript("OnDragStop", function() MainWindow:EndMove() end)
	f.mover = CreateFrame("Frame", nil, f)
	f.chrome = Theme.Panel(f, { radius = 12, fill = "bg", border = "border", shadow = true, highlight = true })
	BuildTitleBar(f)
	f.chrome.band = f.titleBar
	f.body = CreateFrame("Frame", nil, f)
	f.body:SetPoint("TOPLEFT", f, "TOPLEFT", 0, -W.TITLEBAR)
	f.body:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", 0, 0)
	f.dockLine = W.Divider(f, "border", "BORDER")
	f.dockLine:Hide()
	BuildGrip(f)
	-- hidden while it is dragged (Esc, a command): it stops where it is
	f:SetScript("OnHide", function(self)
		MainWindow:EndMove()
		MainWindow:EndResize()
		W.HideTip()
		W.StopTyping()   -- what was being written is saved, whatever hides the window
		-- hidden with the whole interface (Alt+Z, a cinematic) it is still open: the page stays as it is
		if NS.Shell and not self:IsShown() then NS.Shell:Left() end
	end)
	f.auMoved = true   -- it has a place of its own: never shifted over another window (UI/Windows.lua)
	f.auRect = function() return MainWindow:Rect() end
	f.auFollow = function() MainWindow:Follow() end
	f.auReset = function() MainWindow:ResetPosition() end
	table.insert(W.windows, f)
	W.ListenToSettings()
	W.CloseOnEscape(MainWindow.NAME)
	NS.Windows:Register(f)
	-- another scale of the interface or another resolution: whole on the screen again
	f.screenWatch = CreateFrame("Frame")
	NS.Compat:RegisterEvent(f.screenWatch, "UI_SCALE_CHANGED")
	NS.Compat:RegisterEvent(f.screenWatch, "DISPLAY_SIZE_CHANGED")
	f.screenWatch:SetScript("OnEvent", function()
		Put()
		Moved(true)
	end)
	Place()
	return f
end

---The frame, built the first time it is needed. nil when it cannot be built (the commands answer in the chat).
---@return table? frame
function MainWindow:Frame()
	if not frame then
		local ok, err = pcall(Build)
		if not ok then
			frame = nil
			NS.Diagnostics:Error("mainWindow", tostring(err))
		end
	end
	return frame
end

-- the size the player gave it, or the first one, in the screen and the scale of now
local function Fit()
	local pos = Saved()
	frame.w, frame.h = pos and pos.w or nil, pos and pos.h or nil
	Put()
end

---A change of the settings (the scale, the size of the text, the language, the theme): the window keeps its centre.
function MainWindow:Follow()
	if not frame or frame.drag or frame.sizing then return end
	Fit()
	if frame:IsShown() then
		self:PaintPause()
		NS.Shell:Refresh()
		NS.Windows:Avoid()
	end
end

---The first place and size again, and what was saved is forgotten (Settings, W.ResetPositions).
function MainWindow:ResetPosition()
	local list = Places()
	if list then list[MainWindow.NAME] = nil end
	if not frame then return end
	frame.drag, frame.sizing = nil, nil
	Follow(nil)
	Place()
	Moved(true)
end

---@return boolean
function MainWindow:IsOpen() return frame ~= nil and frame:IsShown() end

---Shows the window. UI/Shell.lua calls it with a page chosen (NS.Shell:Open).
function MainWindow:Show()
	local f = self:Frame()
	if not f then return false end
	if not f:IsShown() then
		Fit()
		self:PaintPause()
		f:Show()
	else
		NS.Windows:Raise(f)
	end
	return true
end

function MainWindow:Close()
	if frame then frame:Hide() end
end
