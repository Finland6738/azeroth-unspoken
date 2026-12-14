-- Azeroth Unspoken: the widget kit, third part (UI-AC2, docs/specs/ui-style.md sections 6.3, 6.6 and 9.1): the text fields
-- (EditBox, TextArea) and their keyboard, the thin scroll bar and the scrolling area, the list of single choices, the Menu and
-- the Select that opens it. Every one is a flat box with solid edges of whole pixels (Theme.Flat, Theme.Outline).
-- Adapted from Azeroth Accord (`AzerothAccord/UI/Widgets/Core.lua` and `Controls.lua`), same owner, GPL-3.0 (ADR 0064). Two
-- ideas are Azeroth Threatwarden's (same owner, GPL-3.0): the read-only area to copy from, and a choice that is shown but cannot
-- be taken, with the reason next to it. This addon's own: one menu frame for every Select and every menu (Accord makes one for each
-- field), a hint that a field shows while it has the keyboard (#502).
-- No UIDropDownMenu (it taints). Ordinary unprotected frames; text comes in already translated. Lua 5.1. Not tried in the
-- game client.
local ADDON, NS = ...
local W, Theme, Motion = NS.Widgets, NS.Theme, NS.Motion
local max, min, ceil, floor = math.max, math.min, math.ceil, math.floor

---Gives `frame`, a child of the screen, the scale of `owner` (a menu, a tooltip: their words are as large as the ones they belong to).
---@param frame table
---@param owner table
function W.ScaleLike(frame, owner)
	local mine = owner.GetEffectiveScale and owner:GetEffectiveScale()
	local screen = UIParent.GetEffectiveScale and UIParent:GetEffectiveScale()
	if type(mine) ~= "number" or type(screen) ~= "number" or mine <= 0 or screen <= 0 then return end
	if math.abs((frame:GetScale() or 0) - mine / screen) > 1e-4 then   -- the client keeps a scale in 32 bits
		frame:SetScale(mine / screen)
		Theme.RefreshLines()
	end
end

-- --- the flat box of a field ---------------------------------------------------------------------------------------------

-- surface-2 in an edge of `outline` (text-2 under the mouse), 2 points of control-active while the field is in use
local function Box(f, fill)
	f.fill = Theme.Flat(f, fill or "surface-2")
	f.fill:SetAllPoints(f)
	f.ring = Theme.Outline(f, "outline")
	f.ring:SetAllPoints(f)
	f.focusRing = Theme.Outline(f, "control-active", { points = 2 })
	f.focusRing:SetAllPoints(f)
	f.focusRing:Hide()
	function f:PaintEdge(active)
		local off = self.IsEnabled and not self:IsEnabled()
		active = active and not off
		self.focusRing:SetShown(active)
		self.ring:SetShown(not active)
		Theme.Tint(self.ring, off and "text-1" or (self.hot and "text-2" or "outline"), off and Theme.STATE.disabledContainer or nil)
	end
end

-- --- EditBox ---------------------------------------------------------------------------------------------------------------

local typing   -- the field of the addon that has the keyboard

---Takes the keyboard from the field that has it, which saves its draft as any other loss of focus does. A click on a button does not do
---it in the client, so a question and a menu ask for it before they open: the keys are theirs.
function W.StopTyping()
	if typing then typing:ClearFocus() end
end

---A one-line text field, the EditBox itself: 32 high, surface-2, the body font. opts: width, height, letters (the most it takes),
---hint (shown in text-3 while it is empty and not in use), search (a magnifier at the left and a cross that empties it while there
---is text), tip, onChange(text, byUser), onEnter(text), onEscape(), onFocus(), onBlur(). Esc and Enter give the keyboard back. A
---field with a tooltip shows it also while it has the keyboard, so its help is not only for the mouse (#502).
---`:SetHint(text)`, and the EditBox's own methods.
---@param parent table
---@param opts? table
---@return table editBox
function W.EditBox(parent, opts)
	opts = opts or {}
	local box = CreateFrame("EditBox", nil, parent)
	box:SetSize(opts.width or 120, opts.height or W.HEIGHT.small)
	box:SetAutoFocus(false)
	Box(box)
	box:SetFontObject(Theme.FontFor(box, "Body") or ChatFontNormal)
	Theme.Text(box, "text-1")
	Theme.Highlight(box)
	if opts.letters then box:SetMaxLetters(opts.letters) end
	local left, right = opts.search and 34 or 10, opts.search and 34 or 10
	box:SetTextInsets(left, right, 0, 0)
	box.hint = W.Text(box, "Body", "text-3")
	box.hint:SetPoint("LEFT", box, "LEFT", left, 0)
	box.hint:SetPoint("RIGHT", box, "RIGHT", -right, 0)
	if box.hint.SetWordWrap then box.hint:SetWordWrap(false) end
	if opts.search then
		box.glass = W.Icon(box, "search", 18, "text-2", "OVERLAY")
		box.glass:SetPoint("LEFT", box, "LEFT", 9, 0)
		box.cross = W.IconButton(box, { icon = "close", iconSize = 16, tip = opts.clearTip, onClick = function()
			box:SetText("")
			box:ClearFocus()
			if opts.onChange then opts.onChange("", true) end
		end })
		box.cross:SetPoint("RIGHT", box, "RIGHT", 0, 0)
		box.cross:Hide()
	end
	local function Words()
		local empty = (box:GetText() or "") == ""
		box.hint:SetShown(empty and not box.active)
		if box.cross then box.cross:SetShown(not empty) end
	end
	function box:SetHint(text)
		self.hint:SetText(text or "")
		Words()
	end
	box:HookScript("OnEnter", function(self) self.hot = true; self:PaintEdge(self.active) end)
	box:HookScript("OnLeave", function(self) self.hot = false; self:PaintEdge(self.active) end)
	box:SetScript("OnEditFocusGained", function(self)
		self.active = true
		typing = self
		self:PaintEdge(true)
		Words()
		if self.auTip then W.ShowTip(self, W.TipOf(self), self.auTipAnchor) end
		if opts.onFocus then opts.onFocus() end
	end)
	box:SetScript("OnEditFocusLost", function(self)
		self.active = false
		if typing == self then typing = nil end
		self:PaintEdge(false)
		Words()
		if self.auTip then W.HideTip() end
		if opts.onBlur then opts.onBlur() end
	end)
	box:SetScript("OnTextChanged", function(self, byUser)
		Words()
		if opts.onChange then opts.onChange(self:GetText() or "", byUser) end
	end)
	box:SetScript("OnEscapePressed", function(self)
		if opts.onEscape then opts.onEscape() end
		self:ClearFocus()
	end)
	box:SetScript("OnEnterPressed", function(self)
		local text = self:GetText() or ""
		self:ClearFocus()
		if opts.onEnter then opts.onEnter(text) end
	end)
	if opts.tip then W.Tooltip(box, opts.tip) end
	box:SetHint(opts.hint)
	return box
end

---Tab goes to the next field that is shown, Shift+Tab to the one before, round the list (#502).
---@param fields table[] edit boxes, in the order Tab takes them
function W.FormKeys(fields)
	for i, box in ipairs(fields) do
		box:SetScript("OnTabPressed", function()
			local step = NS.Compat.SafeCall("IsShiftKeyDown") and -1 or 1
			for k = 1, #fields - 1 do
				local other = fields[(i - 1 + k * step) % #fields + 1]
				if other:IsVisible() and other:IsEnabled() then
					other:SetFocus()
					return
				end
			end
		end)
	end
end

-- --- ScrollBar ---------------------------------------------------------------------------------------------------------------

W.SCROLL_LANE, W.SCROLL_WIDTH, W.SCROLL_MIN = 12, 6, 24   -- the lane that answers the mouse, the bar that is drawn, the least thumb
-- the thumb at rest, under the mouse and while it is held: 3:1 on every surface in every theme (WCAG 1.4.11)
W.SCROLL_TOKENS = { track = "border-subtle", thumb = "text-3", hover = "text-2", drag = "text-1" }

---The thin bar that says where a list is and that there is more (#498): the thumb is dragged, a click on the track goes one page
---towards the mouse. `range()` answers how much there is, how much shows and how much is scrolled past (rows or points);
---`set(offset)` scrolls. The caller anchors it (its height is the track's) and calls `:Paint()` after every change: it hides while
---everything shows. The frame follows the mouse (OnUpdate) only while the thumb is held.
---@param parent table
---@param range fun(): number, number, number
---@param set fun(offset: number)
---@return table bar
function W.ScrollBar(parent, range, set)
	local K = W.SCROLL_TOKENS
	local bar = CreateFrame("Button", nil, parent)
	bar:SetWidth(W.SCROLL_LANE)
	bar.track = Theme.Slice(bar, "rr_fill_4", K.track, "BACKGROUND")
	bar.track:SetWidth(W.SCROLL_WIDTH)
	bar.track:SetPoint("TOP", bar, "TOP", 0, 0)
	bar.track:SetPoint("BOTTOM", bar, "BOTTOM", 0, 0)
	bar.thumb = Theme.Slice(bar, "rr_fill_4", K.thumb, "ARTWORK")
	bar.thumb:SetWidth(W.SCROLL_WIDTH)
	local grab   -- where the thumb was taken, from its top; nil while it is not held
	-- the height of the thumb, its distance from the top of the track, the height of the track
	local function Thumb()
		local total, shown, offset = range()
		local h = bar:GetHeight() or 0
		local size = min(max(h * shown / max(total, 1), W.SCROLL_MIN), h)
		return size, (h - size) * offset / max(total - shown, 1), h
	end
	local function Ink()
		local token = grab and K.drag or (bar.hot and K.hover or K.thumb)
		if bar.inkOn then token = bar.inkOn(token, 3) end
		Theme.Tint(bar.thumb, token)
	end
	bar.Ink = Ink
	function bar:Paint()
		local total, shown = range()
		self:SetShown(total > shown)
		if total <= shown then return end
		local size, top = Thumb()
		self.thumb:ClearAllPoints()
		self.thumb:SetPoint("TOP", self, "TOP", 0, -top)
		self.thumb:SetHeight(size)
		Ink()
	end
	local function Pointer()
		local _, y = NS.Compat.SafeCall("GetCursorPosition")
		local top, scale = bar:GetTop(), bar:GetEffectiveScale()
		if type(y) ~= "number" or type(top) ~= "number" or type(scale) ~= "number" or scale <= 0 then return nil end
		return top - y / scale
	end
	local function Follow()
		local at = Pointer()
		if not (at and grab) then return end
		local size, _, h = Thumb()
		local total, shown, offset = range()
		local to = floor(min(max((at - grab) / max(h - size, 1), 0), 1) * max(total - shown, 0) + 0.5)
		if to ~= offset then set(to) end
	end
	local function Stop()
		grab = nil
		bar:SetScript("OnUpdate", nil)
		Ink()
	end
	bar:SetScript("OnMouseDown", function()
		local at = Pointer()
		if not at then return end
		local size, top = Thumb()
		if at < top or at > top + size then
			local total, shown, offset = range()
			set(min(max(offset + (at < top and -shown or shown), 0), max(total - shown, 0)))
			return
		end
		grab = at - top
		Ink()
		bar:SetScript("OnUpdate", Follow)
	end)
	bar:SetScript("OnMouseUp", Stop)
	bar:SetScript("OnEnter", function() bar.hot = true; Ink() end)
	bar:SetScript("OnLeave", function() bar.hot = false; Ink() end)
	bar:SetScript("OnHide", function() bar.hot = false; Stop() end)
	bar:Hide()
	return bar
end

-- --- ScrollArea ----------------------------------------------------------------------------------------------------------------

---An area that scrolls what it holds: put the contents in `.body` (as wide as the area less the lane of the bar) and call
---`:SetContentHeight(h)`. The wheel scrolls it by `step` points (48). `:SetOffset(points)`, `:Offset()`, `:Reveal(top, bottom)`.
---The client's own scroll template is not used: its bar has another look and needs a global name.
---@param parent table
---@param opts? { step?: number }
---@return table area with .scroll, .body, .bar
function W.ScrollArea(parent, opts)
	local step = opts and opts.step or 48
	local a = CreateFrame("Frame", nil, parent)
	a.offset, a.content = 0, 0
	a.scroll = CreateFrame("ScrollFrame", nil, a)
	a.scroll:SetPoint("TOPLEFT", a, "TOPLEFT", 0, 0)
	a.scroll:SetPoint("BOTTOMRIGHT", a, "BOTTOMRIGHT", -W.SCROLL_LANE, 0)
	a.body = CreateFrame("Frame", nil, a.scroll)
	a.body:SetSize(1, 1)
	a.scroll:SetScrollChild(a.body)
	local function View() return max(a:GetHeight() or 0, 1) end
	a.bar = W.ScrollBar(a, function() return a.content, View(), a.offset end, function(offset) a:SetOffset(offset) end)
	a.bar:SetPoint("TOPRIGHT", a, "TOPRIGHT", 0, 0)
	a.bar:SetPoint("BOTTOMRIGHT", a, "BOTTOMRIGHT", 0, 0)
	function a:Offset() return self.offset end
	function a:SetOffset(points)
		self.offset = min(max(points, 0), max(self.content - View(), 0))
		self.scroll:SetVerticalScroll(self.offset)
		self.bar:Paint()
	end
	function a:SetContentHeight(h)
		self.content = max(ceil(h), 1)
		self.body:SetHeight(self.content)
		self:SetOffset(self.offset)
	end
	---Scrolls the least that shows what lies between `top` and `bottom`, from the top of the contents.
	function a:Reveal(top, bottom)
		if top < self.offset then self:SetOffset(top)
		elseif bottom > self.offset + View() then self:SetOffset(bottom - View()) end
	end
	a:EnableMouseWheel(true)
	a:SetScript("OnMouseWheel", function(self, delta) self:SetOffset(self.offset - delta * step) end)
	a:SetScript("OnSizeChanged", function(self, w)
		self.body:SetWidth(max((w or self:GetWidth() or 0) - W.SCROLL_LANE, 1))
		self:SetOffset(self.offset)
	end)
	return a
end

-- --- TextArea ------------------------------------------------------------------------------------------------------------------

---A field of several lines that scrolls. `readOnly`: what is typed is put back at once and the text stays selected, so it can only
---be copied (an export). opts: width, height, readOnly, letters, onEscape(). `:SetText(text)`, `:GetText()`, `:SelectAll()`, `.edit`.
---@param parent table
---@param opts table
---@return table area
function W.TextArea(parent, opts)
	local f = CreateFrame("Frame", nil, parent)
	f:SetSize(opts.width, opts.height)
	Box(f)
	f.area = W.ScrollArea(f)
	f.area:SetPoint("TOPLEFT", f, "TOPLEFT", 10, -8)
	f.area:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -4, 8)
	local width = opts.width - 14 - W.SCROLL_LANE
	local edit = CreateFrame("EditBox", nil, f.area.body)
	edit:SetPoint("TOPLEFT", f.area.body, "TOPLEFT", 0, 0)
	edit:SetMultiLine(true)
	edit:SetAutoFocus(false)
	edit:SetWidth(width)
	-- the chat font covers every glyph a name can have
	edit:SetFontObject(ChatFontNormal or GameFontHighlight)
	Theme.Text(edit, "text-1")
	Theme.Highlight(edit)
	if opts.letters then edit:SetMaxLetters(opts.letters) end
	-- measures the text in the font and the width of the field, never shown
	f.measure = f:CreateFontString(nil, "ARTWORK", "ChatFontNormal")
	f.measure.auThemed = true
	f.measure:SetWidth(width)
	f.measure:SetJustifyH("LEFT")
	f.measure:Hide()
	f.edit, f.text = edit, ""
	local function Fit()
		f.measure:SetText(edit:GetText() or "")
		local h = ceil(f.measure:GetStringHeight() or 0) + 16
		edit:SetHeight(max(h, f.area:GetHeight() or 0))
		f.area:SetContentHeight(h)
	end
	edit:SetScript("OnTextChanged", function(self, byUser)
		if byUser and opts.readOnly then
			self:SetText(f.text)
			self:HighlightText()
		end
		Fit()
	end)
	edit:SetScript("OnCursorChanged", function(_, _, y, _, h)
		local top = -(tonumber(y) or 0)
		f.area:Reveal(top, top + (tonumber(h) or 14))
	end)
	edit:SetScript("OnEditFocusGained", function(self)
		f:PaintEdge(true)
		if opts.readOnly then self:HighlightText() end
	end)
	edit:SetScript("OnEditFocusLost", function() f:PaintEdge(false) end)
	edit:SetScript("OnEscapePressed", function(self)
		self:ClearFocus()
		if opts.onEscape then opts.onEscape() end
	end)
	function f:SetText(text)
		self.text = text or ""
		edit:SetText(self.text)
		edit:SetCursorPosition(0)
		Fit()
		self.area:SetOffset(0)
	end
	function f:GetText() return edit:GetText() or "" end
	---Another size: the text wraps again to the new width.
	function f:Resize(w, h)
		self:SetSize(w, h)
		width = max(w - 14 - W.SCROLL_LANE, 40)
		edit:SetWidth(width)
		f.measure:SetWidth(width)
		Fit()
	end
	function f:SelectAll()
		edit:SetFocus()
		edit:HighlightText()
	end
	return f
end

-- --- the rows of a list and of a menu ------------------------------------------------------------------------------------------

W.ROW_HEIGHT = 32

-- A pool of `rows` rows in `f` that show a part of `f.items` from `f.offset`: the one under the mouse has a state layer, the chosen one
-- a wash of control-active and a tick at its right (a shape, not a colour only), one that cannot be taken its words at 55 % and the
-- reason at the right. `pick(item)` runs on a click.
local function Rows(f, rows, inset, pick)
	f.rows, f.offset, f.items, f.rowsShown = {}, 0, {}, rows
	f.bar = W.ScrollBar(f, function() return #f.items, f.rowsShown, f.offset end, function(offset)
		f.offset = offset
		f:PaintRows()
	end)
	f.bar:SetPoint("TOPRIGHT", f, "TOPRIGHT", -3, -(f.top or 4))
	for i = 1, rows do
		local b = CreateFrame("Button", nil, f)
		b:SetHeight(W.ROW_HEIGHT)
		b.wash = b:CreateTexture(nil, "BACKGROUND")
		Theme.Fill(b.wash, "control-active", Theme.CONTROL_ROW_ALPHA)
		b.wash:SetAllPoints(b)
		b.over = W.StateLayer(b, "text-1", { layer = "BORDER", fade = false })
		b.label = W.Text(b, "Body", "text-1")
		if b.label.SetWordWrap then b.label:SetWordWrap(false) end
		b.note = W.Text(b, "Small", "text-2", "RIGHT")
		b.tick = W.Icon(b, "check", 18, "control-active", "ARTWORK")
		b.tick:SetPoint("RIGHT", b, "RIGHT", -10, 0)
		b.label:SetPoint("LEFT", b, "LEFT", 12, 0)
		function b:GetText() return self.label:GetText() end   -- a row says its words (the tests read them)
		W.TrackState(b, function(self)
			W.SetState(self.over, (self.hot or f.cursor == self.index) and self.item and not self.item.disabled and (self.pressed and "pressed" or "hover") or nil)
		end)
		-- a row cut by the width says its whole text
		W.Tooltip(b, function(self)
			if self.item and W.IsCut(self.label) then return self.item.text end
		end, "RIGHT")
		b:SetScript("OnClick", function(self) if self.item and not self.item.disabled then pick(self.item) end end)
		b:Hide()
		f.rows[i] = b
	end
	function f:PaintRows()
		self.offset = min(max(self.offset, 0), max(#self.items - self.rowsShown, 0))
		local lane = #self.items > self.rowsShown and W.SCROLL_LANE + 4 or inset
		for i, b in ipairs(self.rows) do
			local item = i <= self.rowsShown and self.items[self.offset + i] or nil
			b.item, b.index = item, self.offset + i
			b:SetShown(item ~= nil)
			if item then
				local y = -(self.top or 4) - (i - 1) * W.ROW_HEIGHT
				b:ClearAllPoints()
				b:SetPoint("TOPLEFT", self, "TOPLEFT", inset, y)
				b:SetPoint("TOPRIGHT", self, "TOPRIGHT", -lane, y)
				b.label:SetText(item.text or "")
				b.label:SetAlpha(item.disabled and W.DISABLED_ALPHA or 1)
				b.note:SetText(item.note or "")
				b.wash:SetShown(item.checked == true)
				b.tick:SetShown(item.checked == true)
				b.note:ClearAllPoints()
				b.note:SetPoint("RIGHT", b, "RIGHT", item.checked and -34 or -12, 0)
				b.label:SetPoint("RIGHT", b.note, "LEFT", -8, 0)
				W.SetState(b.over, (b.hot or self.cursor == b.index) and not item.disabled and "hover" or nil)
			end
		end
		self.bar:SetHeight(self.rowsShown * W.ROW_HEIGHT)
		self.bar:Paint()
	end
	---Scrolls the least that shows item `i`.
	function f:RevealRow(i)
		if i <= self.offset then self.offset = i - 1
		elseif i > self.offset + self.rowsShown then self.offset = i - self.rowsShown end
		self:PaintRows()
	end
	f:EnableMouseWheel(true)
	f:SetScript("OnMouseWheel", function(self, delta)
		self.offset = self.offset - delta
		self:PaintRows()
	end)
end

---A list of single choices in a field, always on the page (the language in the guide). choices = { { id, text, note?, disabled? } };
---`rows` show at once, the wheel and the bar scroll the rest. opts: rows (6), width, onSelect(id). `:SetChoices(list)`, `:Select(id)`,
---`:Selected()`, `:Count()`.
---@param parent table
---@param opts? table
---@return table list
function W.ChoiceList(parent, opts)
	opts = opts or {}
	local f = CreateFrame("Frame", nil, parent)
	f:SetSize(opts.width or 240, (opts.rows or 6) * W.ROW_HEIGHT + 8)
	Box(f)
	local function Has(id)
		for _, c in ipairs(f.items) do if c.id == id then return true end end
		return false
	end
	local function Mark()
		for _, c in ipairs(f.items) do c.checked = f.value ~= nil and c.id == f.value end
		f:PaintRows()
	end
	Rows(f, opts.rows or 6, 2, function(item) f:Select(item.id) end)
	function f:SetChoices(list)
		self.items = list or {}
		if self.value ~= nil and not Has(self.value) then self.value = nil end
		Mark()
	end
	function f:Select(id)
		if not Has(id) then return false end
		local changed = self.value ~= id
		self.value = id
		Mark()
		if changed and opts.onSelect then opts.onSelect(id) end
		return true
	end
	function f:Selected() return self.value end
	function f:Count() return #self.items end
	return f
end

-- --- Menu ------------------------------------------------------------------------------------------------------------------------

W.MENU_ROWS, W.MENU_MIN, W.MENU_MAX = 5, 112, 320   -- the rows before the bar; the width (as wide as its field, or wider for its words)

---The one menu of the addon, under what opened it: a flat box in surface-3 over every window, at most five rows and then a bar. One
---is open at a time; a click anywhere else closes it, and so does the hiding of what opened it. The keyboard, out of combat: up
---and down move, Enter takes, Esc closes the menu alone and not the window under it; every other key goes on to the game.
---`W.Menu.Show(anchor, items, opts)`: items = { { text, onClick(item), checked?, disabled?, note? } }; opts: width (the least), filter
---(the hint of a field over the rows that keeps the ones holding what is typed, for a long list), onHide().
---`W.Menu.Hide()`, `W.Menu.Owner()` (what opened it, nil when it is closed), `W.Menu.frame` (`.rows`, `.items`).
local Menu = {}
W.Menu = Menu
Menu.NAME = "AzerothUnspokenMenu"

local function Plain(text) return NS.Lower((tostring(text or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""))) end

local function BuildMenu()
	local m = CreateFrame("Frame", Menu.NAME, UIParent)
	m:Hide()
	m:SetFrameStrata("FULLSCREEN_DIALOG")
	m:SetClampedToScreen(true)
	m:EnableMouse(true)
	m.top = 4
	Box(m, "surface-3")
	m.catcher = CreateFrame("Button", nil, UIParent)
	m.catcher:Hide()
	m.catcher:SetAllPoints(UIParent)
	m.catcher:SetFrameStrata("FULLSCREEN")
	m.catcher:RegisterForClicks("AnyUp")
	m.catcher:SetScript("OnClick", function() Menu.Hide() end)
	local function Pick(item)
		Menu.Hide()
		if item.onClick then item.onClick(item) end
	end
	Rows(m, W.MENU_ROWS, 2, Pick)
	m.find = W.EditBox(m, { search = true, onChange = function(text, byUser) if byUser then Menu.Filter(text) end end,
		onEscape = function() Menu.Hide() end,
		-- the row the arrows are on, or the first one that holds what was typed; with neither, nothing changes
		onEnter = function(text)
			local item = m.items[m.cursor or (text ~= "" and 1 or 0)]
			if item and not item.disabled then Pick(item) else Menu.Hide() end
		end })
	m.find:SetPoint("TOPLEFT", m, "TOPLEFT", 4, -4)
	m.find:SetPoint("TOPRIGHT", m, "TOPRIGHT", -4, -4)
	m:SetScript("OnHide", function(self)
		self.catcher:Hide()
		self.find:ClearFocus()
		local done = self.onHide
		self.owner, self.onHide = nil, nil
		if done then done() end
	end)
	local function Move(step)
		local n = #m.items
		if n == 0 then return end
		local at = m.cursor
		if not at then
			for i, item in ipairs(m.items) do if item.checked then at = i end end
			at = at or (step > 0 and 0 or n + 1)
		end
		m.cursor = min(max(at + step, 1), n)
		m:RevealRow(m.cursor)
	end
	-- the field over the rows has the keyboard while it is there: the arrows still move along them
	if m.find.SetAltArrowKeyMode then m.find:SetAltArrowKeyMode(false) end
	m.find:SetScript("OnArrowPressed", function(_, key)
		if key == "UP" then Move(-1) elseif key == "DOWN" then Move(1) end
	end)
	W.CloseOnEscape(Menu.NAME)   -- the client's own Esc, in a fight
	W.CatchKeys(m, { ESCAPE = function() Menu.Hide() end, UP = function() Move(-1) end, DOWN = function() Move(1) end,
		ENTER = function()
			local item = m.cursor and m.items[m.cursor]
			if item and not item.disabled then Pick(item) else Menu.Hide() end
		end }, function() Menu.Hide() end)
	Menu.frame = m
	return m
end

-- the width of the words alone: the row may still have the room of the menu before
local function Natural(fs)
	return fs.GetUnboundedStringWidth and fs:GetUnboundedStringWidth() or fs:GetStringWidth() or 0
end

local function Size(m)
	m.rowsShown = max(1, min(W.MENU_ROWS, #m.items))
	m:SetHeight(m.top + m.rowsShown * W.ROW_HEIGHT + 4)
	m.bar:ClearAllPoints()
	m.bar:SetPoint("TOPRIGHT", m, "TOPRIGHT", -3, -m.top)
	m:PaintRows()
end

---Keeps the items whose words hold `text`, whatever its case.
---@param text string
function Menu.Filter(text)
	local m = Menu.frame
	if not m or not m.all then return end
	local needle = Plain(text):gsub("^ +", ""):gsub(" +$", "")
	m.items = {}
	for _, item in ipairs(m.all) do
		if needle == "" or Plain(item.text):find(needle, 1, true) then m.items[#m.items + 1] = item end
	end
	m.cursor, m.offset = nil, 0
	Size(m)
end

---@param anchor table
---@param items table[]
---@param opts? { width?: number, filter?: string, onHide?: fun() }
---@return table menu
function Menu.Show(anchor, items, opts)
	opts = opts or {}
	local m = Menu.frame or BuildMenu()
	if m:IsShown() then m:Hide() end
	W.StopTyping()
	W.HideTip()
	m.owner, m.onHide, m.all, m.items, m.cursor, m.offset = anchor, opts.onHide, items, items, nil, 0
	if not anchor.auMenuHooked then
		anchor.auMenuHooked = true
		anchor:HookScript("OnHide", function(self) if Menu.Owner() == self then Menu.Hide() end end)
	end
	m.top = opts.filter and W.HEIGHT.small + 8 or 4
	m.find:SetShown(opts.filter ~= nil)
	m.find:SetText("")
	m.find:SetHint(opts.filter)
	-- as wide as its field, wider for its longest words, up to MENU_MAX
	local probe, need = m.rows[1], 0
	for _, item in ipairs(items) do
		probe.label:SetText(item.text or "")
		probe.note:SetText(item.note or "")
		local w = Natural(probe.label) + Natural(probe.note)
		need = max(need, ceil(w) + 12 + 8 + 34 + W.SCROLL_LANE + 6)
	end
	local least = max(W.MENU_MIN, opts.width or 0)
	m:SetWidth(max(least, min(W.MENU_MAX, need)))
	for i, item in ipairs(items) do if item.checked then m.offset = max(0, i - 3) end end
	Size(m)
	W.ScaleLike(m, anchor)
	-- under its field, or over it when the screen ends first
	local bottom, scale = anchor:GetBottom(), m:GetScale()
	local over = type(bottom) == "number" and bottom * (anchor:GetEffectiveScale() or 1) / (UIParent:GetEffectiveScale() or 1) < (m:GetHeight() + 8) * scale
	m:ClearAllPoints()
	if over then m:SetPoint("BOTTOMLEFT", anchor, "TOPLEFT", 0, 4) else m:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", 0, -4) end
	m.catcher:Show()
	m:Raise()
	Motion.FadeIn(m, Motion.FAST)
	-- a field to type in takes every key: never in a fight
	if opts.filter and not NS.Compat.SafeCall("InCombatLockdown") then m.find:SetFocus() end
	return m
end

function Menu.Hide()
	if Menu.frame and Menu.frame:IsShown() then Menu.frame:Hide() end
end

---@return table? owner what opened the menu, nil when it is closed
function Menu.Owner()
	local m = Menu.frame
	return m and m:IsShown() and m.owner or nil
end

-- --- Select ------------------------------------------------------------------------------------------------------------------------

---A choice of one among many, or of long words (#491: every value is one click away, forwards and backwards): a field 32 high that
---shows the chosen text and opens the menu. choices = { { id, text, note?, disabled? } }. opts: width, choices, value, onSelect(id),
---hint (shown while nothing is chosen), filter (a field to type in, over a long list: its hint), tip, fit (as wide as what it shows, for a
---toolbar; a choice with `short` shows that while closed: "/s" for "/say").
---`:SetChoices(list)`, `:Select(id)` (silent: a redraw), `:Choose(id)` (as a click in the menu), `:Selected()`, `:GetText()`, `:Open()`,
---`:Close()`, `:IsOpen()`, `:SetEnabled(on)`, `:SetHint(text)`, `:SetTextSize(points)` as W.Button.
---@param parent table
---@param opts? table
---@return table select
function W.Select(parent, opts)
	opts = opts or {}
	local sel = CreateFrame("Button", nil, parent)
	sel:SetSize(opts.width or 200, W.HEIGHT.small)
	Box(sel)
	sel.over = W.StateLayer(sel, "text-1", { fade = false })
	sel.label = W.Text(sel, "Body", "text-1")
	sel.label:SetPoint("LEFT", sel, "LEFT", opts.fit and 10 or 12, 0)
	if not opts.fit then sel.label:SetPoint("RIGHT", sel, "RIGHT", -32, 0) end
	if sel.label.SetWordWrap then sel.label:SetWordWrap(false) end
	sel.arrow = W.Icon(sel, "chevron_right", 18, "text-2")
	sel.arrow:SetPoint("RIGHT", sel, "RIGHT", opts.fit and -4 or -8, 0)
	Motion.Rotate(sel.arrow, -math.pi / 2, 0)   -- the chevron of the atlas points right: down while closed
	sel.choices = {}

	local function ChoiceOf(id)
		for _, c in ipairs(sel.choices) do if c.id == id then return c end end
	end
	local function Paint()
		local c = sel.value ~= nil and ChoiceOf(sel.value) or nil
		local off = not sel:IsEnabled()
		sel.label:SetText(c and (opts.fit and c.short or c.text) or opts.hint or "")
		if opts.fit then sel:SetWidth(10 + ceil(sel.label:GetStringWidth() or 0) + 6 + sel.arrow:GetWidth()) end
		Theme.Text(sel.label, (c or off) and "text-1" or "text-3")
		sel.label:SetAlpha(off and W.DISABLED_ALPHA or 1)
		Theme.Tint(sel.arrow, off and "text-1" or "text-2", off and W.DISABLED_ALPHA or nil)
		sel:PaintEdge(sel:IsOpen())
		W.SetState(sel.over, W.StateOf(sel))
	end
	function sel:IsOpen() return Menu.Owner() == self end
	function sel:SetTextSize(points)
		W.SetFontSize(self.label, "Body", points)
		self:SetHeight(W.ControlHeight(points))
		self.arrow:SetSize(max(18, points + 4), max(18, points + 4))
		Paint()
	end
	function sel:GetText() return self.label:GetText() end
	function sel:Selected() return self.value end
	function sel:SetHint(text)
		opts.hint = text
		Paint()
	end
	function sel:SetChoices(list)
		self.choices = list or {}
		Paint()
	end
	function sel:Select(id)
		if id ~= nil and not ChoiceOf(id) then return false end
		self.value = id
		Paint()
		return true
	end
	function sel:Choose(id)
		local c = ChoiceOf(id)
		if not c or c.disabled or not self:IsEnabled() then return false end
		self:Close()
		if self.value == id then return true end
		self:Select(id)
		if opts.onSelect then opts.onSelect(id) end
		return true
	end
	function sel:Open()
		if not self:IsEnabled() or #self.choices == 0 or self:IsOpen() then return end
		W.StopTyping()   -- first: a draft that is saved may redraw the choices
		local items = {}
		for i, c in ipairs(self.choices) do
			items[i] = { text = c.text, note = c.note, disabled = c.disabled, checked = c.id == self.value, id = c.id,
				onClick = function() self:Choose(c.id) end }
		end
		Menu.Show(self, items, { width = self:GetWidth(), filter = opts.filter and opts.filter(), onHide = function()
			Motion.Rotate(self.arrow, -math.pi / 2, Motion.BASE)
			Paint()
		end })
		Motion.Rotate(self.arrow, math.pi / 2, Motion.BASE)
		Paint()
	end
	function sel:Close() if self:IsOpen() then Menu.Hide() end end
	local enable = sel.SetEnabled
	function sel:SetEnabled(on)
		enable(self, on and true or false)
		if not on then
			self.hot, self.pressed = false, false
			self:Close()
		end
		Paint()
	end
	W.TrackState(sel, Paint)
	W.Tooltip(sel, function(self)
		if self:IsOpen() then return nil end
		local tip = type(opts.tip) == "function" and opts.tip() or opts.tip
		if W.IsCut(self.label) then return tip and { self:GetText(), tip } or self:GetText() end
		return tip
	end)
	sel:SetScript("OnClick", function(self) if self:IsOpen() then self:Close() else self:Open() end end)
	sel:SetChoices(opts.choices)
	sel:Select(opts.value)
	return sel
end
