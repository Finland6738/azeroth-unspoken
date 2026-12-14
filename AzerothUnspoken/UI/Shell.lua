-- Azeroth Unspoken: what the main window shows (UI-AC3, docs/specs/ui-style.md sections 7.2 to 7.4): the navigation rail on the left,
-- the row with the name of the destination and the tabs of its pages, and the page. Two levels and no third one.
-- Adapted from Azeroth Accord (`AzerothAccord/UI/Shell.lua`), same owner, GPL-3.0 (ADR 0064).
-- * A view registers a destination: NS.Shell:Register{ id, label (a locale key), icon, bottom?, pages = function() -> { { id, label (a
--   text), icon, badge? } } (nil: the destination is one page), build = function(frame), draw = function(page, width), leave? = function()
--   (its page is no longer on screen), badge? = function() -> number (without pages) }.
-- * A page has a key, "destination:page" ("journal:places"), or the destination alone when it has one page ("soul"). The last one is
--   kept for each character (AzerothUnspokenCharacterDB.ui.page); a destination opens on the page that was seen last in it.
-- * A destination is built the first time it is opened, never at login. One that cannot be built answers false, and the command that
--   asked for it falls back to the chat.
-- * The question (a W.Dialog), the message (a W.Snackbar) and the text to copy are one for the whole window.
-- Ordinary unprotected frames. Lua 5.1. Not tried in the game client.
local ADDON, NS = ...
local W, Theme = NS.Widgets, NS.Theme
local MainWindow = NS.MainWindow
local max, min, ceil = math.max, math.min, math.ceil

---@class AUShell
local Shell = NS:RegisterModule("shell")
NS.Shell = Shell

Shell.RAIL, Shell.RAIL_LABELLED = 64, 88   -- the width of the rail: icons alone, or with their names (ui.railLabels)
Shell.ITEM = 56            -- the height of an item
Shell.ROUND = 40           -- the state layer behind an icon
Shell.PAD = 16             -- around the page
Shell.BOTTOM = 26           -- under the page: the grip of the window has its own corner
Shell.ROW = W.TAB_HEIGHT   -- the row of the destination's name and its tabs
Shell.TITLE_GAP = 24       -- between the name and the first tab
Shell.ORDER = { "journal", "relations", "soul", "settings", "info" }   -- from the top; `bottom` ones end the rail

Shell.views = {}           -- id -> what Register was given
local last = {}            -- id -> the page seen last in this session
local current              -- the destination on screen
local parts                -- the rail, the row, the frames of the destinations; nil until the window is built

---------------------------------------------------------------------------
-- Destinations and pages
---------------------------------------------------------------------------
---@param view table
function Shell:Register(view)
	self.views[view.id] = view
end

---@param key any
---@return string? dest
---@return string? page
function Shell.Split(key)
	if type(key) ~= "string" then return nil end
	local dest, page = key:match("^([a-z]+):([a-z_]+)$")
	if dest then return dest, page end
	return key:match("^[a-z]+$"), nil
end

function Shell:Pages(dest)
	local view = self.views[dest]
	return view and view.pages and view.pages() or nil
end

local function Has(list, id)
	for _, p in ipairs(list or {}) do if p.id == id then return true end end
	return false
end

---The page of a destination: the one seen last, else its first; nil when it has one page only.
---@param dest string
---@return string?
function Shell:PageOf(dest)
	local list = self:Pages(dest)
	if not list or #list == 0 then return nil end
	return Has(list, last[dest]) and last[dest] or list[1].id
end

---@return string? dest
---@return string? page
function Shell:Current() return current, current and self:PageOf(current) end

---@param dest string
---@return boolean the destination is on screen
function Shell:IsOn(dest) return MainWindow:IsOpen() and current == dest end

local function Remember()
	local ui = NS.cdb and NS.cdb.ui
	if type(ui) ~= "table" or not current then return end
	local page = Shell:PageOf(current)
	ui.page = page and (current .. ":" .. page) or current
end

-- the page of the last session, when it still exists
local function Remembered()
	local ui = NS.cdb and NS.cdb.ui
	local dest, page = Shell.Split(type(ui) == "table" and ui.page or nil)
	if not dest or not Shell.views[dest] then return nil end
	if page and Has(Shell:Pages(dest), page) then last[dest] = page end
	return dest
end

---------------------------------------------------------------------------
-- The rail
---------------------------------------------------------------------------
local function Labelled() return NS.db.ui.railLabels == true end
local function RailWidth()
	if not Labelled() then return Shell.RAIL end
	return ceil(Shell.RAIL_LABELLED * Theme.TextScale())
end

local function BadgeText(n) return n > 99 and "99+" or tostring(n) end

local function NewItem(rail, view)
	local item = CreateFrame("Button", nil, rail)
	item.hit = CreateFrame("Frame", nil, item)
	item.hit:SetSize(Shell.ROUND, Shell.ROUND)
	item.over = W.StateLayer(item, "text-2", { shape = "circle", anchor = item.hit, layer = "BORDER" })
	W.TrackState(item, function(self) W.SetState(self.over, W.StateOf(self)) end)
	item.icon = W.Icon(item, view.icon, 24, "text-2", "ARTWORK")
	item.hit:SetPoint("CENTER", item.icon, "CENTER", 0, 0)
	item.name = W.Text(item, "label-medium", "text-2", "CENTER")
	if item.name.SetWordWrap then item.name:SetWordWrap(false) end
	function item:GetText() return self.name:GetText() end
	item.badge = W.Badge(item, "", "count")
	item.badge:SetPoint("BOTTOMLEFT", item.icon, "TOPRIGHT", -10, -8)
	item.badge:Hide()
	-- the active destination has its icon filled and in accent-text, and nothing behind it
	function item:SetActive(on)
		self.active = on
		self.icon:SetIcon(view.icon, on)
		Theme.Tint(self.icon, on and "accent-text" or "text-2")
		Theme.Text(self.name, on and "accent-text" or "text-2")
		W.SetStateColor(self.over, on and "accent-text" or "text-2")
	end
	-- an icon alone always has its name in a tooltip; with the name on the rail only one that does not fit
	W.Tooltip(item, function(self)
		if Labelled() and not W.IsCut(self.name) then return nil end
		return NS:L(view.label)
	end, "RIGHT")
	item:SetScript("OnClick", function() Shell:Open(view.id) end)
	return item
end

local function LayoutRail()
	local rail, labelled = parts.rail, Labelled()
	local width = RailWidth()
	rail:SetWidth(width)
	local top, bottom = 8, 8
	local function Place(item, edge, y)
		item:SetSize(width, Shell.ITEM)
		item:ClearAllPoints()
		item:SetPoint(edge .. "LEFT", rail, edge .. "LEFT", 0, y)
		item.icon:ClearAllPoints()
		item.icon:SetPoint("CENTER", item, "CENTER", 0, labelled and 9 or 0)
		item.name:ClearAllPoints()
		item.name:SetPoint("BOTTOMLEFT", item, "BOTTOMLEFT", 4, 4)
		item.name:SetPoint("BOTTOMRIGHT", item, "BOTTOMRIGHT", -4, 4)
		item.name:SetShown(labelled)
	end
	for _, id in ipairs(Shell.ORDER) do
		local item, view = parts.items[id], Shell.views[id]
		if item and not view.bottom then
			Place(item, "TOP", -top)
			top = top + Shell.ITEM
		end
	end
	for i = #Shell.ORDER, 1, -1 do
		local item, view = parts.items[Shell.ORDER[i]], Shell.views[Shell.ORDER[i]]
		if item and view.bottom then
			Place(item, "BOTTOM", bottom)
			bottom = bottom + Shell.ITEM
		end
	end
	rail.divider:ClearAllPoints()
	rail.divider:SetPoint("BOTTOMLEFT", rail, "BOTTOMLEFT", 16, bottom + 4)
	rail.divider:SetPoint("BOTTOMRIGHT", rail, "BOTTOMRIGHT", -16, bottom + 4)
end

---The counts on the rail and on the tabs: the sum of what waits in the pages of each destination.
function Shell:UpdateBadges()
	if not parts or not MainWindow:IsOpen() then return end
	for id, item in pairs(parts.items) do
		local view, n = self.views[id], 0
		for _, p in ipairs(self:Pages(id) or {}) do n = n + (p.badge or 0) end
		if view.badge then n = n + (view.badge() or 0) end
		if n > 0 then item.badge:SetBadge(BadgeText(n), "count") end
		item.badge:SetShown(n > 0)
	end
	local tabs = current and parts.tabs[current]
	if tabs then for _, p in ipairs(self:Pages(current)) do tabs:SetBadge(p.id, p.badge) end end
end

---------------------------------------------------------------------------
-- The row of the destination: its name, its tabs
---------------------------------------------------------------------------
local syncing = false

-- the tabs of a destination are made once and follow its pages: one that another module registered later is added, one that is
-- gone is hidden
local function SyncTabs(dest)
	local list = Shell:Pages(dest)
	for id, tabs in pairs(parts.tabs) do if id ~= dest then tabs:Hide() end end
	if not list then return end
	local tabs = parts.tabs[dest]
	if not tabs then
		tabs = W.Tabs(parts.row, {}, function(id) if not syncing then Shell:Open(dest, id) end end)
		tabs.line:Hide()   -- the row has its own, under the name too
		parts.tabs[dest] = tabs
	end
	syncing = true
	tabs:ClearAllPoints()
	local x = ceil(parts.name:GetStringWidth() or 0) + Shell.TITLE_GAP
	tabs:SetPoint("BOTTOMLEFT", parts.row, "BOTTOMLEFT", x, 0)
	tabs:SetPoint("BOTTOMRIGHT", parts.row, "BOTTOMRIGHT", 0, 0)
	tabs:SetMoreText(NS:L("tab_more"))
	for _, p in ipairs(list) do
		tabs:AddTab(p.id, p.label, p.icon)
		tabs:SetTabText(p.id, p.label)
		tabs:SetTabShown(p.id, true)
	end
	for id in pairs(tabs.buttons) do
		if not Has(list, id) then tabs:SetTabShown(id, false) end
	end
	tabs:Show()
	tabs:Select(Shell:PageOf(dest))
	tabs:Layout()
	syncing = false
end

---------------------------------------------------------------------------
-- Building
---------------------------------------------------------------------------
local function Build()
	local f = MainWindow:Frame()
	if not f then return false end
	local p = { items = {}, tabs = {}, frames = {} }
	local rail = CreateFrame("Frame", nil, f.body)
	rail:SetPoint("TOPLEFT", f.body, "TOPLEFT", 0, 0)
	rail:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", 0, 0)   -- the narrator's dock shortens the page, not the rail
	rail.line = rail:CreateTexture(nil, "BORDER")
	Theme.Fill(rail.line, "border-subtle")
	rail.line:SetPoint("TOPRIGHT", rail, "TOPRIGHT", 0, 0)
	rail.line:SetPoint("BOTTOMRIGHT", rail, "BOTTOMRIGHT", 0, 0)
	rail.line:SetWidth(Theme.Px(1))
	rail.divider = W.Divider(rail, "border", "BORDER")
	p.rail = rail
	for _, id in ipairs(Shell.ORDER) do
		if Shell.views[id] then p.items[id] = NewItem(rail, Shell.views[id]) end
	end
	p.row = CreateFrame("Frame", nil, f.body)
	p.row:SetHeight(Shell.ROW)
	p.row.line = W.Divider(p.row, "border", "BORDER")
	p.row.line:SetPoint("BOTTOMLEFT", p.row, "BOTTOMLEFT", 0, 0)
	p.row.line:SetPoint("BOTTOMRIGHT", p.row, "BOTTOMRIGHT", 0, 0)
	p.name = W.Text(p.row, "title-large", "text-1")
	p.name:SetPoint("LEFT", p.row, "LEFT", 0, 0)
	p.page = CreateFrame("Frame", nil, f.body)
	-- one question, one message for the window, over the page that is on screen
	Shell.dialog = W.Dialog(f, "AzerothUnspokenWindowDialog", { width = 440, area = f.body })
	Shell.snackbar = W.Snackbar(f)
	Shell.snackbar:ClearAllPoints()
	Shell.snackbar:SetPoint("BOTTOMRIGHT", f.body, "BOTTOMRIGHT", -Shell.PAD, Shell.BOTTOM + 44)   -- over the buttons of the page
	parts = p
	Shell.parts = p
	return true
end

-- the frame of a destination, built the first time it is opened
local function FrameOf(dest)
	if parts.frames[dest] then return parts.frames[dest] end
	local host = CreateFrame("Frame", nil, parts.page)
	host:Hide()
	host:SetAllPoints(parts.page)
	host.dialog, host.snackbar = Shell.dialog, Shell.snackbar
	local ok, err = pcall(Shell.views[dest].build, host)
	if not ok then
		NS.Diagnostics:Error("shell:" .. dest, tostring(err))
		return nil
	end
	parts.frames[dest] = host
	return host
end

---------------------------------------------------------------------------
-- Drawing
---------------------------------------------------------------------------
---The width of the page on screen.
---@return number
function Shell:PageWidth() return parts and max(parts.page:GetWidth() or 0, 1) or 1 end

-- the places of the rail, of the row and of the page
local function Arrange()
	local f, rail = MainWindow:Frame(), RailWidth()
	LayoutRail()
	MainWindow:SetRail(rail)
	parts.row:ClearAllPoints()
	parts.row:SetPoint("TOPLEFT", f.body, "TOPLEFT", rail + Shell.PAD, 0)
	parts.row:SetPoint("TOPRIGHT", f.body, "TOPRIGHT", -Shell.PAD, 0)
	parts.page:ClearAllPoints()
	parts.page:SetPoint("TOPLEFT", parts.row, "BOTTOMLEFT", 0, -12)
	parts.page:SetPoint("BOTTOMRIGHT", f.body, "BOTTOMRIGHT", -Shell.PAD, Shell.BOTTOM)
end

local function Draw()
	local view = Shell.views[current]
	local ok, err = pcall(view.draw, Shell:PageOf(current), Shell:PageWidth())
	if not ok then NS.Diagnostics:Error("shell:" .. current, tostring(err)) end
end

---Another size of the window: the same page in its new room.
function Shell:Layout()
	if not parts or not current or not MainWindow:IsOpen() then return end
	Arrange()
	local tabs = parts.tabs[current]
	if tabs then tabs:Layout() end
	if self.export and self.export:IsShown() then self.export:Fit() end
	Draw()
end

---Everything again: the words, the rail, the tabs, the page (a change of the settings, of the language, of the theme).
function Shell:Refresh()
	if not parts or not current or not MainWindow:IsOpen() then return end
	Arrange()
	for id, item in pairs(parts.items) do
		item.name:SetText(NS:L(self.views[id].label))
		item:SetActive(id == current)
	end
	parts.name:SetText(NS:L(self.views[current].label))
	SyncTabs(current)
	self:UpdateBadges()
	Draw()
	W.Adopt(MainWindow:Frame())
end

---A view draws itself again after something changed: only when it is on screen, with the counts of the rail.
---@param dest string
function Shell:Redraw(dest)
	if not parts then return end
	if self:IsOn(dest) then Draw() end
	self:UpdateBadges()
end

-- a page leaves the screen: its drafts are saved, the question that waited is cancelled, the message goes
function Shell:Left()
	if not parts then return end
	if current and self.views[current].leave then self.views[current].leave() end
	if self.dialog:IsShown() then self.dialog:Hide() end
	if self.export then
		self.export.alone = nil   -- the window is already going
		if self.export:IsShown() then self.export:Hide() end
	end
	self.snackbar:Dismiss()
end

---------------------------------------------------------------------------
-- Opening
---------------------------------------------------------------------------
---Opens the window on a page: "journal", "journal:places", or the destination and the page. Without a page, the one seen last
---there; without anything, the page of the last time.
---@param dest? string
---@param page? string
---@return boolean opened false when it cannot be built (the command answers in the chat)
function Shell:Open(dest, page)
	if not NS.db then return false end
	if not parts and not Build() then return false end
	if dest and not page then dest, page = Shell.Split(dest) end
	local wanted = dest or current or Remembered() or "journal"
	local view = self.views[wanted]
	if not view then return false end
	local host = FrameOf(wanted)
	if not host then return false end
	if not MainWindow:IsOpen() and not current then Remembered() end   -- the page of each destination, from the last session
	if current and (current ~= wanted or (page and page ~= self:PageOf(current))) and MainWindow:IsOpen() then self:Left() end
	if page and Has(self:Pages(wanted), page) then last[wanted] = page end
	for id, f in pairs(parts.frames) do f:SetShown(id == wanted) end
	current = wanted
	last[wanted] = self:PageOf(wanted)
	Remember()
	if not MainWindow:Show() then return false end
	self:Refresh()
	return true
end

function Shell:Close() MainWindow:Close() end

---Opens the window on a destination, or closes it when that destination is the one on screen (a command, a key binding).
---@param dest string
---@return boolean handled
function Shell:Toggle(dest)
	if self:IsOn(dest) then
		self:Close()
		return true
	end
	return self:Open(dest)
end

-- the one that tells the player how an action went
---@param text string
function Shell:Say(text)
	if parts and MainWindow:IsOpen() then self.snackbar:Say(text) end
end

---------------------------------------------------------------------------
-- A text to copy (an export, a report): a wide dialog with the text selected, ready for Ctrl+C
---------------------------------------------------------------------------
local function BuildExport()
	local f = MainWindow:Frame()
	local d = CreateFrame("Frame", "AzerothUnspokenExport", f)
	d:Hide()
	d:SetAllPoints(f)
	d:SetFrameStrata("DIALOG")
	d:EnableMouse(true)
	d:EnableMouseWheel(true)
	d:SetScript("OnMouseWheel", function() end)
	d.veil = Theme.Slice(d, "rr_fill_12", "scrim", "BACKGROUND")
	d.veil:SetAllPoints(d)
	d.card = CreateFrame("Frame", nil, d)
	d.card:SetFrameLevel((d:GetFrameLevel() or 1) + 2)
	d.card:EnableMouse(true)
	d.card.parts = Theme.Panel(d.card, { radius = "extra-large", fill = "surface-3", border = false, shadow = true })
	d.title = W.Text(d.card, "title-large", "text-1")
	d.title:SetPoint("TOPLEFT", d.card, "TOPLEFT", 24, -24)
	d.help = W.Text(d.card, "body-small", "text-2")
	d.area = W.TextArea(d.card, { width = 600, height = 300, readOnly = true, onEscape = function() d:Hide() end })
	d.box = d.area.edit
	d.said = W.Text(d.card, "body-small", "text-2")
	d.said:SetPoint("BOTTOMLEFT", d.card, "BOTTOMLEFT", 24, 36)
	d.close = W.Button(d.card, { kind = "outlined", height = W.HEIGHT.button, onClick = function() d:Hide() end })
	d.close:SetPoint("BOTTOMRIGHT", d.card, "BOTTOMRIGHT", -24, 24)
	function d:Fit()
		local w = min(720, f.body:GetWidth() - 2 * Shell.PAD)
		local h = min(560, f.body:GetHeight() - 2 * Shell.PAD)
		self.card:SetSize(w, h)
		self.card:ClearAllPoints()
		self.card:SetPoint("CENTER", f.body, "CENTER", 0, 0)
		local top = 24 + ceil(self.title:GetStringHeight() or 18) + 8
		self.help:ClearAllPoints()
		self.help:SetPoint("TOPLEFT", self.card, "TOPLEFT", 24, -top)
		top = top + W.TextHeight(self.help, w - 48) + 12
		self.area:ClearAllPoints()
		self.area:SetPoint("TOPLEFT", self.card, "TOPLEFT", 24, -top)
		self.area:Resize(w - 48, h - top - 24 - W.HEIGHT.button - 16)
		self.said:SetWidth(w - 48 - 16 - self.close:GetWidth())
	end
	-- the window that was opened for the text alone closes with it
	d:SetScript("OnHide", function(self)
		self.box:ClearFocus()
		if self.alone and not self:IsShown() then   -- not when the whole interface is hidden (Alt+Z, a cinematic)
			self.alone = nil
			MainWindow:Close()
		end
	end)
	W.CloseOnEscape("AzerothUnspokenExport")
	W.EscapeKey(d, function() d:Hide() end)
	Shell.export = d
end

---@param text string
---@param titleKey string key of the title
---@return boolean opened false if the window cannot be built
function Shell:ShowExport(text, titleKey)
	local alone = not MainWindow:IsOpen()
	if alone and not self:Open() then return false end
	if not self.export then
		local ok, err = pcall(BuildExport)
		if not ok then
			NS.Diagnostics:Error("shell:export", tostring(err))
			return false
		end
	end
	local d = self.export
	d.titleKey = titleKey
	d.alone = alone or d.alone
	d.title:SetText(NS:L(titleKey))
	d.help:SetText(NS:L("mem_export_help"))
	d.close:SetText(NS:L("mem_close"))
	d.said:SetText(NS:L("mem_toast_export"))
	W.StopTyping()
	d:Show()
	d:Fit()
	d.area:SetText(text)
	d.area:SelectAll()
	return true
end

---@return boolean
function Shell:IsExportOpen() return self.export ~= nil and self.export:IsVisible() end

---------------------------------------------------------------------------
-- Key bindings (Bindings.xml; unbound until the player chooses): open or close a destination
---------------------------------------------------------------------------
function AzerothUnspoken_Journal() if NS.db then Shell:Toggle("journal") end end
function AzerothUnspoken_Relations() if NS.db then Shell:Toggle("relations") end end
function AzerothUnspoken_Soul() if NS.db then Shell:Toggle("soul") end end
function AzerothUnspoken_Settings() if NS.db then Shell:Toggle("settings") end end
