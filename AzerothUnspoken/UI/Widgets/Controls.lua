-- Azeroth Unspoken: the widget kit, second part (UI-AC2, docs/specs/ui-style.md sections 6.6 and 9.1): Badge, TitleBar, Chip,
-- ChipRow, Tabs, Segmented, Switch, Slider, Skeleton, Snackbar, Dialog and SideSheet.
-- Adapted from Azeroth Accord (`AzerothAccord/UI/Widgets/Core.lua` and `Controls.lua`), same owner, GPL-3.0 (ADR 0064). This
-- addon's own: the cues and the opaque base of the badges, tabs that other modules add, a switch that says its state in words
-- and one that asks first (a consent), the two-sided slider with its track in `outline`, a snackbar that waits under the
-- mouse, a dialog that asks one question and answers to the keyboard.
-- Ordinary unprotected frames; every colour is a theme token and every text comes in already translated. Lua 5.1. Not tried in
-- the game client.
local ADDON, NS = ...
local W, Theme, Motion, Assets = NS.Widgets, NS.Theme, NS.Motion, NS.Assets
local max, min, ceil, floor = math.max, math.min, math.ceil, math.floor

local function Circle(parent, layer, sub)
	local t = parent:CreateTexture(nil, layer, nil, sub)
	t:SetTexture(Assets.textures.circle.path)
	return t
end

-- --- Badge -----------------------------------------------------------------------------------------------------------

W.BADGE_TONES = { accent = "accent-text", ok = "ok", warn = "warn", err = "err", neutral = "text-2" }
W.BADGE_ALPHA = 0.16   -- the tone of a badge's pill over its opaque base, in every theme (Accord; Tests/TestLayout.lua)

-- the words of a badge with the cue of its tone in a colour-vision mode, and the width they take (a theme entry of the
-- label: it runs again when the mode changes)
local function BadgeWords(label)
	local f = label:GetParent()
	local more = f.points and max(0, f.points - 12) or floor((Theme.TextScaleOf(f) - 1) * 12 + 0.5)   -- the larger text of the main window (#503)
	if f.tone == "count" then
		label:SetText(label.auWords or "")
		f:SetSize(min(34 + 2 * more, max(16 + more, ceil(label:GetStringWidth() or 0) + 8)), 16 + more)
		return
	end
	label:SetText(Theme.WithCue(label.auToken, label.auWords or ""))
	f:SetSize(max(24, ceil(label:GetStringWidth() or 0) + 16), 20 + more)
end

---A status label (20 high) whose width follows its words: an opaque base in surface-1 with the tone's colour at 16 % over it, the
---words in the tone's. The base keeps them legible on anything (the world, a translucent box: #385). Tone "count" is the badge
---of Material 3, the number of things to do: 16 high, on-error on a full err. `:SetRing(true)` adds an edge in the tone, for a
---badge that floats on the world. In a colour-vision mode the words of a state (ok, warn, err) have its icon before them.
---`:SetBadge(words, tone)`; `:GetText()` is the words without the cue.
---@param parent table
---@param text? string
---@param tone? string accent | ok | warn | err | neutral | count
---@return table badge
function W.Badge(parent, text, tone)
	local f = CreateFrame("Frame", nil, parent)
	f.base = Theme.Slice(f, "rr_fill_8", "surface-1", "BACKGROUND")
	f.base:SetAllPoints(f)
	f.fill = Theme.Slice(f, "rr_fill_8", "text-2", "BORDER", W.BADGE_ALPHA)
	f.fill:SetAllPoints(f)
	f.ring = Theme.Slice(f, "rr_ring_8", "text-2", "ARTWORK")
	f.ring:SetAllPoints(f)
	f.ring:Hide()
	f.label = Theme.NewText(f, "Th", "text-2")
	f.label:SetPoint("CENTER", f, "CENTER", 0, 0)
	function f:SetBadge(words, newTone)
		self.tone = (W.BADGE_TONES[newTone or ""] or newTone == "count") and newTone or self.tone or "neutral"
		local count = self.tone == "count"
		local t = count and "err" or W.BADGE_TONES[self.tone]
		Theme.Tint(self.fill, t, not count and W.BADGE_ALPHA or nil)
		Theme.Tint(self.ring, t)
		Theme.Text(self.label, count and "on-error" or t)
		self.label.auToken, self.label.auWords = t, words or ""
		BadgeWords(self.label)
	end
	---Words of a size of their own (the NPC dialogue's, #503).
	function f:SetTextSize(points)
		self.points = points
		W.SetFontSize(self.label, "Th", points)
		BadgeWords(self.label)
	end
	function f:SetRing(shown) self.ring:SetShown(shown == true) end
	f:SetBadge(text, tone or "neutral")
	Theme.Call(f.label, BadgeWords)
	function f:GetText() return self.label.auWords end
	return f
end

-- --- TitleBar ----------------------------------------------------------------------------------------------------------

---The title bar of a window: 52 units, surface-1, the addon's round logo with a small accent glow, the title in the display
---font (capitals: Orbitron has no middle dot nor arrows), a mono subtitle, a status badge and the close icon button.
---opts: title, subtitle, onClose. :SetStatus(text, tone).
---@param parent table
---@param opts? { title?: string, subtitle?: string, onClose?: fun() }
---@return table bar with .logo, .title, .subtitle, .status, .close
function W.TitleBar(parent, opts)
	opts = opts or {}
	local bar = CreateFrame("Frame", nil, parent)
	bar.auTextScope = false   -- its height is fixed: its texts keep their size whatever ui.textSize says (#503)
	bar:SetHeight(W.TITLEBAR)
	bar.fill = Theme.Slice(bar, "rr_fill_12", "surface-1", "BACKGROUND")
	bar.fill:SetAllPoints(bar)
	-- only the corners of the window are round: the two under the bar are filled
	bar.foot = Theme.Flat(bar, "surface-1")
	bar.foot:SetPoint("BOTTOMLEFT", bar, "BOTTOMLEFT", 0, 0)
	bar.foot:SetPoint("BOTTOMRIGHT", bar, "BOTTOMRIGHT", 0, 0)
	bar.foot:SetHeight(12)
	bar.line = W.Divider(bar, "border", "BORDER")
	bar.line:SetPoint("BOTTOMLEFT", bar, "BOTTOMLEFT", 0, 0)
	bar.line:SetPoint("BOTTOMRIGHT", bar, "BOTTOMRIGHT", 0, 0)

	bar.logoGlow = Theme.Glow(bar, "glow_s", "accent", { layer = "ARTWORK", alpha = 0.35 })
	bar.logoGlow:SetSize(64, 64)
	bar.logoGlow:SetPoint("LEFT", bar, "LEFT", -2, 0)
	bar.logo = bar:CreateTexture(nil, "OVERLAY")
	bar.logo:SetTexture(Assets.textures.logo_64.path)   -- full colour and already round: never tinted
	bar.logo:SetSize(32, 32)
	bar.logo:SetPoint("LEFT", bar, "LEFT", 14, 0)

	bar.title = W.Text(bar, "DisplaySmall", "text-1")
	bar.title:SetPoint("TOPLEFT", bar, "TOPLEFT", 58, -10)
	if bar.title.SetWordWrap then bar.title:SetWordWrap(false) end
	-- Orbitron is written in capitals only, accented letters too (NS.Upper: string.upper works on bytes, #470)
	local setTitle = bar.title.SetText
	bar.title.SetText = function(self, text) setTitle(self, type(text) == "string" and NS.Upper(text) or text) end
	Theme.TextGlow(bar.title, "accent")
	bar.subtitle = W.Text(bar, "MonoSmall", "text-3")
	bar.subtitle:SetPoint("TOPLEFT", bar.title, "BOTTOMLEFT", 0, -4)
	if bar.subtitle.SetWordWrap then bar.subtitle:SetWordWrap(false) end

	bar.close = W.IconButton(bar, { icon = "close", onClick = opts.onClose and function() opts.onClose() end })
	bar.close:SetPoint("RIGHT", bar, "RIGHT", -10, 0)
	bar.status = W.Badge(bar, "", "neutral")
	bar.status:SetPoint("RIGHT", bar.close, "LEFT", -10, 0)
	bar.status:Hide()
	function bar:SetStatus(text, tone)
		if type(text) ~= "string" or text == "" then self.status:Hide() return end
		self.status:SetBadge(text, tone)
		self.status:Show()
	end
	bar.title:SetText(opts.title or "")
	bar.subtitle:SetText(opts.subtitle or "")
	return bar
end

-- --- Chip --------------------------------------------------------------------------------------------------------------

W.CHECK = { box = 18, edge = 6, gap = 8, after = 10, tick = 16 }   -- a check: its box, and what is around it and its words

---A choice that turns on and off. `style = "check"` (the default): a square box, empty or filled in control-active with a tick,
---before the words; its width never changes. `style = "chip"`, for a choice of one (W.ChipRow) and a tag that is clicked: a flat
---box with an edge in `outline`, filled in control-active with a check before the words when it is chosen; it keeps the room of
---the check, so nothing moves. opts: text, icon, style, height (32), onClick(chip), tip, font, noCheck (a chip that only opens a
---choice: no check, less room), trail (the room after the words). `:SetSelected(on)`, `:IsSelected()`, `:SetLabel(text)`,
---`:SetEnabled(on)`, `.inkOn` as W.Button.
---@param parent table
---@param opts? table
---@return table chip
function W.Chip(parent, opts)
	opts = opts or {}
	local boxed = opts.style ~= "chip"
	local height = opts.height or W.HEIGHT.small
	local K = W.CHECK
	local c = CreateFrame("Button", nil, parent)
	c:SetHeight(height)
	c.style = boxed and "check" or "chip"
	c.over = W.StateLayer(c, "text-2", { fade = false, layer = "BORDER" })
	if boxed then
		c.ring = Theme.Outline(c, "outline", { points = 2, layer = "ARTWORK" })
		c.ring:SetSize(K.box, K.box)
		c.ring:SetPoint("LEFT", c, "LEFT", K.edge, 0)
		c.fill = Theme.Flat(c, "control-active", "ARTWORK")
		c.fill:SetSize(K.box, K.box)
		c.fill:SetPoint("LEFT", c, "LEFT", K.edge, 0)
	else
		c.fill = Theme.Flat(c, "control-active", "BACKGROUND")
		c.fill:SetAllPoints(c)
		c.ring = Theme.Outline(c, "outline")
		c.ring:SetAllPoints(c)
	end
	c.check = W.Icon(c, "check", K.tick, "surface-1", "OVERLAY")
	if boxed then c.check:SetPoint("CENTER", c.fill, "CENTER", 0, 0) else c.check:SetPoint("LEFT", c, "LEFT", 8, 0) end
	if opts.icon then c.icon = W.Icon(c, opts.icon, 18, "text-2", "OVERLAY") end
	c.label = Theme.NewText(c, opts.font or "Button", "text-2")
	if c.label.SetWordWrap then c.label:SetWordWrap(false) end

	function c:Paint()
		local off, on = not self:IsEnabled(), self.selected == true
		local faint = off and Theme.STATE.disabledContainer or nil
		local ink = on and (boxed and "text-1" or "surface-1") or "text-2"
		if off then ink = "text-1" elseif not on and self.inkOn then ink = self.inkOn(ink) end
		local edge = self.hot and "text-2" or "outline"
		if self.inkOn then edge = self.inkOn(edge, 3) end
		Theme.Tint(self.ring, off and "text-1" or edge, off and (boxed and W.DISABLED_ALPHA or faint) or nil)
		self.ring:SetShown(not on)
		Theme.Tint(self.fill, off and "text-1" or "control-active", off and (boxed and W.DISABLED_ALPHA or faint) or nil)
		self.fill:SetShown(on)
		self.check:SetShown(on and not opts.noCheck)
		Theme.Tint(self.check, (off and not boxed) and "text-1" or "surface-1", (off and not boxed) and W.DISABLED_ALPHA or nil)
		if self.icon then
			self.icon:SetIcon(opts.icon, on)
			Theme.Tint(self.icon, ink, off and W.DISABLED_ALPHA or nil)
		end
		Theme.Text(self.label, ink)
		self.label:SetAlpha(off and W.DISABLED_ALPHA or 1)
		-- the room of the check is always there, so nothing around the chip moves; without the check the word is in its middle
		if not boxed and not self.icon and not opts.noCheck and self.labelX then
			self.label:ClearAllPoints()
			if on then self.label:SetPoint("LEFT", self, "LEFT", self.labelX, 0) else self.label:SetPoint("CENTER", self, "CENTER", 0, 0) end
		end
		W.SetStateColor(self.over, ink)
		W.SetState(self.over, W.StateOf(self))
	end
	function c:SetLabel(text)
		self.label:SetText(text or "")
		local x = boxed and (K.edge + K.box + K.gap) or (opts.noCheck and 10 or 8 + K.tick + 6)
		if self.icon then
			self.icon:ClearAllPoints()
			self.icon:SetPoint("LEFT", self, "LEFT", x, 0)
			x = x + 18 + 6
		end
		self.label:ClearAllPoints()
		self.label:SetPoint("LEFT", self, "LEFT", x, 0)
		self:SetWidth(max(height, x + ceil(self.label:GetStringWidth() or 0) + (opts.trail or (boxed and K.after or 16))))
		self.labelX = x
		self:Paint()
	end
	function c:GetText() return self.label:GetText() end
	function c:SetSelected(on)
		self.selected = on and true or false
		self:Paint()
	end
	function c:IsSelected() return self.selected == true end
	local enable = c.SetEnabled
	function c:SetEnabled(on)
		enable(self, on and true or false)
		if not on then self.hot, self.pressed = false, false end
		self:Paint()
	end
	W.TrackState(c, c.Paint)
	if opts.onClick then c:SetScript("OnClick", function(self) if self:IsEnabled() then opts.onClick(self) end end) end
	if opts.tip then W.Tooltip(c, opts.tip) end
	c:SetLabel(opts.text)
	c:Paint()
	return c
end

---A row of chips of which one is chosen (a filter). `:SetItems({ { id, text, icon } }, activeId)` makes, names and places them;
---`:Select(id)` chooses one without telling; `.chips[id]`, `:Active()`. onSelect(id) after a click on another one.
---@param parent table
---@param onSelect fun(id: any)
---@return table row
function W.ChipRow(parent, onSelect)
	local row = CreateFrame("Frame", nil, parent)
	row:SetSize(10, W.HEIGHT.small)
	row.chips = {}
	function row:Select(id)
		self.active = id
		for other, c in pairs(self.chips) do c:SetSelected(other == id) end
	end
	function row:Active() return self.active end
	function row:SetItems(items, active)
		local x = 0
		for _, item in ipairs(items) do
			local c = self.chips[item.id]
			if not c then
				c = W.Chip(self, { style = "chip", icon = item.icon, onClick = function()
					if self.active == item.id then return end
					self:Select(item.id)
					onSelect(item.id)
				end })
				self.chips[item.id] = c
			end
			c:SetLabel(item.text)
			c:ClearAllPoints()
			c:SetPoint("LEFT", self, "LEFT", x, 0)
			x = x + c:GetWidth() + 8
		end
		self:SetWidth(max(x - 8, 1))
		self:Select(active)
	end
	return row
end

-- --- Tabs --------------------------------------------------------------------------------------------------------------

W.TAB_HEIGHT = 48
local TAB_PAD, TAB_TIGHT, TAB_ICON, TAB_ICON_GAP = 16, 8, 20, 8

---The primary tabs of Material 3: 48 high, the chosen one's words and icon in accent-text (the icon filled), the others text-2, a
---state layer on the whole tab; under the chosen one an indicator in `accent`, 3 high, rounded on top, as wide as its content,
---that slides to the next tab in 200 ms. A line runs under the row.
---tabs: { { id, text, icon? }, ... }. When they ask for more room than the bar has, the space around them shrinks first, then
---the icons go, then the last tabs go behind a tab `opts.more` (its words) that opens a menu; the chosen one always stays.
---`:Select(id)`, `:Active()`, `:AddTab(id, text, icon)` (a tab another module registers later), `:SetTabShown(id, on)`,
---`:SetTabText(id, text)`, `:SetBadge(id, count)` (a number of things to do; nil or 0 takes it away), `:SetMoreText(text)`, `:Layout()`.
---onSelect(id) runs after a change. Accord's, with the fix it needed in the game: the indicator slides only from a place
---measured in the same layout (found there on 2026-11-27: after a resize it came from outside the window).
---@param parent table
---@param tabs table[]
---@param onSelect? fun(id: any)
---@param opts? { more?: string }
---@return table bar
function W.Tabs(parent, tabs, onSelect, opts)
	opts = opts or {}
	local bar = CreateFrame("Frame", nil, parent)
	bar:SetHeight(W.TAB_HEIGHT)
	bar.buttons, bar.order, bar.hidden, bar.overflow = {}, {}, {}, {}
	bar.line = W.Divider(bar, "border", "BORDER")
	bar.line:SetPoint("BOTTOMLEFT", bar, "BOTTOMLEFT", 0, 0)
	bar.line:SetPoint("BOTTOMRIGHT", bar, "BOTTOMRIGHT", 0, 0)

	-- the indicator: a frame over the tabs, a bar with two quarter circles as its top corners
	local ind = CreateFrame("Frame", nil, bar)
	ind:SetHeight(3)
	ind:SetFrameLevel((bar:GetFrameLevel() or 1) + 4)
	ind.middle = ind:CreateTexture(nil, "ARTWORK")
	Theme.Fill(ind.middle, "accent")
	ind.middle:SetPoint("TOPLEFT", ind, "TOPLEFT", 3, 0)
	ind.middle:SetPoint("BOTTOMRIGHT", ind, "BOTTOMRIGHT", -3, 0)
	for _, side in ipairs({ "LEFT", "RIGHT" }) do
		local t = Circle(ind, "ARTWORK")
		t:SetTexCoord(side == "LEFT" and 0 or 0.5, side == "LEFT" and 0.5 or 1, 0, 0.5)
		t:SetSize(3, 3)
		t:SetPoint("TOP" .. side, ind, "TOP" .. side, 0, 0)
		Theme.Tint(t, "accent")
	end
	ind:Hide()
	bar.indicator = ind

	local function NewTab(text, icon)
		local b = CreateFrame("Button", nil, bar)
		b:SetHeight(W.TAB_HEIGHT)
		b.label = Theme.NewText(b, "Tab", "text-2")
		b.label:SetText(text or "")
		if icon then b.icon = W.Icon(b, icon, TAB_ICON, "text-2", "ARTWORK") end
		b.over = W.StateLayer(b, "text-2", { layer = "BACKGROUND" })
		W.TrackState(b, function(self) W.SetState(self.over, W.StateOf(self)) end)
		function b:GetText() return self.label:GetText() end
		return b
	end

	-- the width of a tab (its content and `pad` at each side) and of its content
	local function Wanted(b, pad)
		local content = ceil(b.label:GetStringWidth() or 0)
		if b.icon and not bar.bare then content = content + TAB_ICON + TAB_ICON_GAP end
		if b.count then content = content + b.badge:GetWidth() + 6 end
		return max(48, content + 2 * pad), content
	end
	local function Put(b, x, pad)
		local w, content = Wanted(b, pad)
		b:SetWidth(w)
		b:ClearAllPoints()
		b:SetPoint("BOTTOMLEFT", bar, "BOTTOMLEFT", x, 0)
		b:Show()
		b.auX, b.auW, b.auContent = x, w, content
		local left = (w - content) / 2
		if b.icon then
			b.icon:SetShown(not bar.bare)
			b.icon:ClearAllPoints()
			b.icon:SetPoint("LEFT", b, "LEFT", left, 0)
			if not bar.bare then left = left + TAB_ICON + TAB_ICON_GAP end
		end
		b.label:ClearAllPoints()
		b.label:SetPoint("LEFT", b, "LEFT", left, 0)
		if b.badge then
			b.badge:ClearAllPoints()
			b.badge:SetPoint("LEFT", b.label, "RIGHT", 6, 0)
		end
		return x + w
	end
	local function MoreTab()
		if bar.more then return bar.more end
		local more = NewTab(opts.more or "...")
		more:SetScript("OnClick", function(self)
			local items = {}
			for i, id in ipairs(bar.overflow) do
				local b = bar.buttons[id]
				items[i] = { text = b:GetText() .. (b.count and (" (" .. b.count .. ")") or ""),
					onClick = function() bar:Select(id) end }
			end
			W.Menu.Show(self, items)
		end)
		bar.more = more
		return more
	end

	local function Layout()
		local ids = {}
		for _, id in ipairs(bar.order) do
			if bar.hidden[id] then bar.buttons[id]:Hide() else ids[#ids + 1] = id end
		end
		local room = bar:GetWidth() or 0
		local function Total(pad)
			local sum = 0
			for _, id in ipairs(ids) do sum = sum + Wanted(bar.buttons[id], pad) end
			return sum
		end
		bar.bare = false
		local pad = Total(TAB_PAD) > room and TAB_TIGHT or TAB_PAD
		if Total(pad) > room then
			bar.bare = true
			pad = Total(TAB_PAD) > room and TAB_TIGHT or TAB_PAD
		end
		local shown = ids
		bar.overflow = {}
		if Total(pad) > room then
			local left = room - Wanted(MoreTab(), pad)
			local active = bar.active and not bar.hidden[bar.active] and bar.buttons[bar.active]
			if active then left = left - Wanted(active, pad) end
			local full = false
			shown = {}
			for _, id in ipairs(ids) do
				local need = Wanted(bar.buttons[id], pad)
				if id == bar.active then
					shown[#shown + 1] = id
				elseif not full and need <= left then
					shown[#shown + 1] = id
					left = left - need
				else
					full = true
					bar.overflow[#bar.overflow + 1] = id
					bar.buttons[id]:Hide()
				end
			end
		end
		local x = 0
		for _, id in ipairs(shown) do x = Put(bar.buttons[id], x, pad) end
		if #bar.overflow > 0 then x = Put(bar.more, x, pad) elseif bar.more then bar.more:Hide() end
		bar.used = x
	end

	-- the indicator under the chosen tab: from its old place it slides, when that place belongs to the same layout
	local function Place(slide)
		local b = bar.active and bar.buttons[bar.active]
		if not b or bar.hidden[bar.active] or not b.auX then
			ind:Hide()
			bar.ix = nil
			return
		end
		local w = max(24, b.auContent)
		local x, barW = b.auX + (b.auW - w) / 2, bar:GetWidth() or 0
		local from = slide and ind:IsShown() and bar.ixW == barW and bar.ix or nil
		local function Rest()
			ind:ClearAllPoints()
			ind:SetPoint("BOTTOMLEFT", bar, "BOTTOMLEFT", x, 0)
			ind:SetWidth(w)
			ind:Show()
		end
		bar.ix, bar.ixW = x, barW
		if from and from ~= x then
			Motion.Slide(ind, x - from, 0, Motion.BASE, Rest)
		else
			Motion.Stop(ind)
			Rest()
		end
	end

	local function Paint()
		for id, b in pairs(bar.buttons) do
			local on = id == bar.active
			local ink = on and "accent-text" or "text-2"
			Theme.Text(b.label, ink)
			W.SetStateColor(b.over, ink)
			if b.icon then
				b.icon:SetIcon(b.icon.iconName, on)
				Theme.Tint(b.icon, ink)
			end
		end
	end

	function bar:Select(id)
		if not self.buttons[id] or self.hidden[id] then return false end
		local changed = self.active ~= id
		self.active = id
		Paint()
		Layout()
		Place(changed)
		if changed and onSelect then onSelect(id) end
		return true
	end
	function bar:Active() return self.active end
	function bar:Layout()
		Layout()
		Place(false)
	end
	---The width the tabs take.
	function bar:Width() return self.used or 0 end
	function bar:SetTabShown(id, shown)
		if not self.buttons[id] or (self.hidden[id] == nil) == (shown and true or false) then return end
		self.hidden[id] = not shown or nil
		if not shown and self.active == id then
			for _, other in ipairs(self.order) do
				if not self.hidden[other] then self:Select(other) break end
			end
		end
		self:Layout()
	end
	function bar:SetTabText(id, text)
		local b = self.buttons[id]
		if not b or b.label:GetText() == text then return end
		b.label:SetText(text or "")
		self:Layout()
	end
	function bar:SetMoreText(text)
		opts.more = text
		if self.more then
			self.more.label:SetText(text)
			self:Layout()
		end
	end
	function bar:SetBadge(id, count)
		local b = self.buttons[id]
		if not b then return end
		count = (tonumber(count) or 0) > 0 and (count > 99 and "99+" or tostring(count)) or nil
		if b.count == count then return end
		b.count = count
		if count then
			b.badge = b.badge or W.Badge(b, count, "count")
			b.badge:SetBadge(count, "count")
		end
		if b.badge then b.badge:SetShown(count ~= nil) end
		self:Layout()
	end
	function bar:AddTab(id, text, icon)
		if self.buttons[id] then return false end
		local b = NewTab(text, icon)
		b.id = id
		b:SetScript("OnClick", function() bar:Select(id) end)
		self.buttons[id] = b
		self.order[#self.order + 1] = id
		self:Layout()
		return true
	end
	bar:SetScript("OnSizeChanged", function(self) self:Layout() end)
	for _, t in ipairs(tabs) do bar:AddTab(t.id, t.text, t.icon) end
	return bar
end

-- --- Segmented button ----------------------------------------------------------------------------------------------------

---A choice of one among 2 to 5 short words (never navigation): segments side by side in one outline with the full shape, 32 high;
---the chosen one filled in control-active with a check before its word, both in surface-1. Every segment keeps the room of the
---check, so nothing moves. The two ends are half circles and the half rings of circle_ring_32, never a 9-slice, whose corners the
---client draws squarer (Accord, its issue #440).
---items: { { id, text } }. `:Select(id)`, `:Active()`, `:Clear()`, `:SetEnabled(on)`, `:SetItemEnabled(id, on)`, `:SetItemText(id, text)`.
---onSelect(id) after a change.
---@param parent table
---@param items { id: any, text: string }[]
---@param onSelect? fun(id: any)
---@return table seg
function W.Segmented(parent, items, onSelect)
	local HEIGHT, HALF, CHECK, GAP, PAD = 32, 16, 16, 6, 12
	local seg = CreateFrame("Frame", nil, parent)
	seg:SetHeight(HEIGHT)
	seg.buttons, seg.order = {}, {}
	local function Half(owner, key, side, layer)
		local t = owner:CreateTexture(nil, layer)
		t:SetTexture(Assets.textures[key].path)
		t:SetTexCoord(side == "LEFT" and 0 or 0.5, side == "LEFT" and 0.5 or 1, 0, 1)
		t:SetSize(HALF, HEIGHT)
		t:SetPoint(side, owner, side, 0, 0)
		return t
	end
	-- the outline lies over the segments, so their fills never cover it: a half ring at each end, a line above and below
	local edge = CreateFrame("Frame", nil, seg)
	edge:SetAllPoints(seg)
	edge:SetFrameLevel((seg:GetFrameLevel() or 1) + 5)
	seg.ring = { Half(edge, "circle_ring_32", "LEFT", "BORDER"), Half(edge, "circle_ring_32", "RIGHT", "BORDER") }
	for _, side in ipairs({ "TOP", "BOTTOM" }) do
		local line = Theme.Crisp(Theme.Flat(edge, nil, "BORDER"))
		line:SetPoint(side .. "LEFT", edge, side .. "LEFT", HALF, 0)
		line:SetPoint(side .. "RIGHT", edge, side .. "RIGHT", -HALF, 0)
		line:SetHeight(1)   -- as wide as the half rings
		seg.ring[#seg.ring + 1] = line
	end

	local function Paint()
		for id, b in pairs(seg.buttons) do
			local on, off = id == seg.active, not b:IsEnabled()
			local ink = (on and not off) and "surface-1" or "text-1"
			for _, part in ipairs(b.fills) do
				Theme.Tint(part, off and "text-1" or "control-active", off and Theme.STATE.disabledContainer or nil)
				part:SetShown(on)
			end
			for _, part in ipairs(b.overs) do
				W.SetStateColor(part, ink)
				W.SetState(part, W.StateOf(b))
			end
			Theme.Text(b.label, ink)
			b.label:SetAlpha(off and W.DISABLED_ALPHA or 1)
			b.label:ClearAllPoints()
			b.label:SetPoint("CENTER", b, "CENTER", on and (CHECK + GAP) / 2 or 0, 0)
			Theme.Tint(b.check, ink, off and W.DISABLED_ALPHA or nil)
			b.check:SetShown(on)
		end
		local off = seg.enabled == false
		for _, part in ipairs(seg.ring) do Theme.Tint(part, off and "text-1" or "outline", off and Theme.STATE.disabledContainer or nil) end
	end

	function seg:Select(id)
		if not self.buttons[id] then return false end
		local changed = self.active ~= id
		self.active = id
		Paint()
		if changed and onSelect then onSelect(id) end
		return true
	end
	function seg:Active() return self.active end
	function seg:Clear()
		self.active = nil
		Paint()
	end
	function seg:SetEnabled(on)
		self.enabled = on ~= false
		for _, b in pairs(self.buttons) do b:SetEnabled(self.enabled) end
		Paint()
	end
	---One segment that cannot be chosen now (the others can).
	function seg:SetItemEnabled(id, on)
		local b = self.buttons[id]
		if not b or b:IsEnabled() == (on and true or false) then return end
		b:SetEnabled(on and true or false)
		Paint()
	end
	function seg:Layout()
		local x = 0
		for _, id in ipairs(self.order) do
			local b = self.buttons[id]
			b:SetWidth(max(48, ceil(b.label:GetStringWidth() or 0) + 2 * PAD + CHECK + GAP))
			b:ClearAllPoints()
			b:SetPoint("LEFT", self, "LEFT", x, 0)
			x = x + b:GetWidth()
		end
		self:SetWidth(x)
	end
	function seg:SetItemText(id, text)
		local b = self.buttons[id]
		if not b or b.label:GetText() == text then return end
		b.label:SetText(text or "")
		self:Layout()
	end

	for i, item in ipairs(items) do
		local first, last = i == 1, i == #items
		local b = CreateFrame("Button", nil, seg)
		b:SetHeight(HEIGHT)
		-- a fill and a state layer in the same pieces: a flat middle, closed by a half circle at an end of the row
		local function Shape(layer)
			local flat = Theme.Flat(b, nil, layer)
			flat:SetPoint("TOPLEFT", b, "TOPLEFT", first and HALF or 0, 0)
			flat:SetPoint("BOTTOMRIGHT", b, "BOTTOMRIGHT", last and -HALF or 0, 0)
			local parts = { flat }
			if first then parts[#parts + 1] = Half(b, "circle", "LEFT", layer) end
			if last then parts[#parts + 1] = Half(b, "circle", "RIGHT", layer) end
			return parts
		end
		b.fills, b.overs = Shape("BACKGROUND"), Shape("ARTWORK")
		for _, part in ipairs(b.overs) do
			part:SetAlpha(0)
			Theme.Ink(part, "text-1")
			part.auToken, part.auFade = "text-1", true
		end
		if not first then
			b.divider = b:CreateTexture(nil, "OVERLAY")
			Theme.Fill(b.divider, "outline")
			b.divider:SetPoint("TOPLEFT", b, "TOPLEFT", 0, 0)
			b.divider:SetPoint("BOTTOMLEFT", b, "BOTTOMLEFT", 0, 0)
			b.divider:SetWidth(Theme.Px(1))
		end
		b.label = Theme.NewText(b, "Button", "text-1")
		b.label:SetText(item.text or "")
		b.check = W.Icon(b, "check", CHECK, "surface-1")
		b.check:SetPoint("RIGHT", b.label, "LEFT", -GAP, 0)
		function b:GetText() return self.label:GetText() end
		W.TrackState(b, Paint)
		b:SetScript("OnClick", function() seg:Select(item.id) end)
		seg.buttons[item.id] = b
		seg.order[i] = item.id
	end
	seg:Layout()
	Paint()
	return seg
end

-- --- Switch ---------------------------------------------------------------------------------------------------------------

-- the track is the `pill` drawn whole, never 9-sliced, so that its ends stay round at every scale (Accord)
local SWITCH = { w = 40, h = 20, edge = 2, off = { size = 12, at = 10 }, on = { size = 14, at = 30 } }

---The one way this addon shows something that is on or off (#493): a track of 40 by 20 in a click area 32 high, the handle on the right
---and the track in control-active when it is on, and the word next to it when `words` is given. opts: on, onChange(on) after a
---click, words(on) -> text ("on", "off, read the warning"), ask(wanted) (a setting that asks first, a consent: the click calls it and
---changes nothing; the caller shows the real state with :SetOn), tip.
---`:IsOn()`, `:SetOn(on, silent)`, `:SetEnabled(on)`, `:Say()` writes the word again (a change of language), `.word`.
---@param parent table
---@param opts? table
---@return table switch
function W.Switch(parent, opts)
	opts = opts or {}
	local b = CreateFrame("CheckButton", nil, parent)
	b:SetSize(SWITCH.w, W.HEIGHT.small)
	local function Pill(layer)
		local t = b:CreateTexture(nil, layer)
		t:SetTexture(Assets.textures.pill.path)
		t:SetSize(SWITCH.w, SWITCH.h)
		t:SetPoint("CENTER", b, "CENTER", 0, 0)
		return Theme.Crisp(t)
	end
	b.ring = Pill("BACKGROUND")   -- the edge of a switch that is off: what the smaller track leaves around itself
	b.track = Pill("BORDER")
	b.thumb = Circle(b, "ARTWORK", 1)
	b.over = W.StateLayer(b, "text-1", { shape = "circle" })
	b.over:ClearAllPoints()
	b.over:SetSize(28, 28)
	b.over:SetPoint("CENTER", b.thumb, "CENTER", 0, 0)
	b.on = opts.on and true or false
	local function Rest()
		local look = b.on and SWITCH.on or SWITCH.off
		b.thumb:SetSize(look.size, look.size)
		b.thumb:ClearAllPoints()
		b.thumb:SetPoint("CENTER", b, "LEFT", look.at, 0)
	end
	local function Paint()
		local off = not b:IsEnabled()
		local edged = not b.on and not off
		b.track:SetSize(SWITCH.w - (edged and 2 * SWITCH.edge or 0), SWITCH.h - (edged and 2 * SWITCH.edge or 0))
		Theme.Tint(b.track, off and "text-1" or (b.on and "control-active" or "raised"), off and Theme.STATE.disabledContainer or nil)
		b.ring:SetShown(edged)
		Theme.Tint(b.ring, "outline")
		Theme.Tint(b.thumb, off and "text-1" or (b.on and "surface-1" or "text-2"), off and W.DISABLED_ALPHA or nil)
		W.SetStateColor(b.over, b.on and "control-active" or "text-1")
		W.SetState(b.over, W.StateOf(b))
	end
	if opts.words then
		b.word = W.Text(b, "Body", "text-2")
		b.word:SetPoint("LEFT", b, "RIGHT", 10, 0)
	end
	function b:Say() if self.word then self.word:SetText(opts.words(self.on) or "") end end
	function b:IsOn() return self.on end
	function b:SetOn(on, silent)
		on = on and true or false
		if on ~= self.on then
			local from = (self.on and SWITCH.on or SWITCH.off).at
			self.on = on
			Paint()
			Motion.Slide(self.thumb, (on and SWITCH.on or SWITCH.off).at - from, 0, Motion.BASE, Rest)
			if not silent and opts.onChange then opts.onChange(on) end
		end
		self:Say()
	end
	local enable = b.SetEnabled
	function b:SetEnabled(on)
		enable(self, on and true or false)
		if not on then self.hot, self.pressed = false, false end
		Paint()
	end
	W.TrackState(b, Paint)
	b:SetScript("OnClick", function(self)
		if not self:IsEnabled() then return end
		if opts.ask then NS.Consent:AskedFrom(self, opts.ask, not self.on) else self:SetOn(not self.on) end
	end)
	if opts.tip then W.Tooltip(b, opts.tip) end
	Paint()
	Rest()
	b:Say()
	return b
end

-- --- Slider ---------------------------------------------------------------------------------------------------------------

-- The track is a thin line in `outline` (#183: 3:1 against the window in every theme, Tests/TestKeyboard.lua); the part up to
-- the handle is a bar three times as thick in control-active: no pair of colours is 3:1 from each other and from the window
-- in the light theme, so the thickness tells the filled part from the track (#501; Accord's track does not reach 3:1). The
-- handle is a text-1 circle; a scale with negative values has a mark on zero.
W.SLIDER_TRACK, W.SLIDER_FILL = "outline", "control-active"
W.SLIDER_TRACK_H, W.SLIDER_FILL_H = 2, 6
W.SLIDER_STEP_BUTTON, W.SLIDER_GAP = 32, 4   -- the "-" and "+" of a slider

---A slider. `onChange(value, final)` runs at every move (final = false) and when the mouse is released (final = true): who saves the
---data does it then. The wheel moves it by one step (#183); with `opts.buttons` it carries its own "-" and "+" at the ends of
---`width`, and the track is the space between them. The frame follows the cursor (OnUpdate) only while the button is down.
---`:Set(v, final)`, `:SetQuiet(v)` (a redraw), `:SetUnset(on)` (no value chosen), `:Step(n)` (saved at once).
---@param parent table
---@param width number the whole width, buttons included
---@param least number
---@param most number
---@param onChange? fun(value: number, final: boolean)
---@param opts? { step?: number, buttons?: boolean }
---@return table slider
function W.Slider(parent, width, least, most, onChange, opts)
	opts = opts or {}
	local s = CreateFrame("Frame", nil, parent)
	s:SetSize(width, W.HEIGHT.small)
	s:EnableMouse(true)
	local inset = opts.buttons and (W.SLIDER_STEP_BUTTON + W.SLIDER_GAP + 8) or 10
	s.min, s.max, s.value, s.width, s.inset = least, most, least, width - 2 * inset, inset
	s.step = opts.step or max(1, floor((most - least) / 20 + 0.5))
	s.bar = s:CreateTexture(nil, "BACKGROUND")
	s.bar:SetPoint("LEFT", s, "LEFT", inset, 0)
	s.bar:SetSize(s.width, W.SLIDER_TRACK_H)
	Theme.Fill(s.bar, W.SLIDER_TRACK)
	local origin = (least < 0 and most > 0) and (-least) / (most - least) or 0
	s.fillBar = s:CreateTexture(nil, "BORDER")
	s.fillBar:SetHeight(W.SLIDER_FILL_H)
	Theme.Fill(s.fillBar, W.SLIDER_FILL)
	if least < 0 and most > 0 then
		s.zero = s:CreateTexture(nil, "ARTWORK")
		s.zero:SetPoint("CENTER", s, "LEFT", inset + s.width * origin, 0)
		s.zero:SetSize(2, 12)
		Theme.Fill(s.zero, "text-1")
	end
	s.thumb = Circle(s, "OVERLAY")
	s.thumb:SetSize(16, 16)
	Theme.Tint(s.thumb, "text-1")
	s.over = W.StateLayer(s, "text-1", { shape = "circle" })
	s.over:ClearAllPoints()
	s.over:SetSize(28, 28)
	s.over:SetPoint("CENTER", s.thumb, "CENTER", 0, 0)
	W.TrackState(s, function(self) W.SetState(self.over, W.StateOf(self)) end)

	local function Place()
		local f = (s.value - s.min) / (s.max - s.min)
		s.thumb:ClearAllPoints()
		s.thumb:SetPoint("CENTER", s, "LEFT", s.inset + s.width * f, 0)
		local a, b = min(origin, f), max(origin, f)
		s.fillBar:ClearAllPoints()
		s.fillBar:SetPoint("LEFT", s, "LEFT", s.inset + s.width * a, 0)
		s.fillBar:SetWidth(max(s.width * (b - a), 1))
		s.fillBar:SetShown(b - a > 0 and not s.unset)
		Theme.Tint(s.thumb, s.unset and "text-3" or "text-1")
	end
	---A value nobody has chosen yet: the handle rests in text-3 and nothing is filled.
	function s:SetUnset(on)
		self.unset = on == true
		Place()
	end
	---@param v number
	---@param final? boolean
	function s:Set(v, final)
		v = max(self.min, min(self.max, floor((tonumber(v) or self.min) + 0.5)))
		self.value = v
		Place()
		if onChange then onChange(v, final == true) end
	end
	---Sets the value without onChange (a redraw of the window).
	---@param v number
	function s:SetQuiet(v)
		self.value = max(self.min, min(self.max, tonumber(v) or self.min))
		Place()
	end
	---Another width, buttons included (a form that follows its window).
	function s:Resize(w)
		w = max(w, 2 * self.inset + 24)
		if self.width == w - 2 * self.inset then return end
		self:SetWidth(w)
		self.width = w - 2 * self.inset
		self.bar:SetWidth(self.width)
		if self.zero then
			self.zero:ClearAllPoints()
			self.zero:SetPoint("CENTER", self, "LEFT", self.inset + self.width * origin, 0)
		end
		Place()
	end
	---Moves by `n` steps (the "-" and "+", the wheel) and saves at once.
	---@param n number
	function s:Step(n) self:Set(self.value + n * self.step, true) end
	local function FromCursor()
		local x = NS.Compat.SafeCall("GetCursorPosition")
		local scale, left = s:GetEffectiveScale(), s:GetLeft()
		if type(x) ~= "number" or type(scale) ~= "number" or type(left) ~= "number" or scale == 0 then return nil end
		local f = max(0, min(1, (x / scale - left - s.inset) / s.width))
		return s.min + f * (s.max - s.min)
	end
	-- #183: follows the cursor only while dragging; idle, the slider costs nothing per frame
	local function Follow()
		local v = FromCursor()
		if v then s:Set(v, false) end
	end
	local function StopFollowing()
		s.dragging = false
		s:SetScript("OnUpdate", nil)
	end
	s:HookScript("OnMouseDown", function()
		s.dragging = true
		s:SetScript("OnUpdate", Follow)
		Follow()
	end)
	s:HookScript("OnMouseUp", function()
		if not s.dragging then return end
		StopFollowing()
		s:Set(FromCursor() or s.value, true)
	end)
	-- a window closed while the button is down ends the drag where it is
	s:HookScript("OnHide", function()
		if s.dragging then
			StopFollowing()
			s:Set(s.value, true)
		end
	end)
	s:EnableMouseWheel(true)
	s:SetScript("OnMouseWheel", function(_, delta) s:Step(delta > 0 and 1 or -1) end)
	if opts.buttons then
		s.minus = W.IconButton(s, { icon = "remove", onClick = function() s:Step(-1) end })
		s.minus:SetPoint("LEFT", s, "LEFT", 0, 0)
		s.plus = W.IconButton(s, { icon = "add", onClick = function() s:Step(1) end })
		s.plus:SetPoint("RIGHT", s, "RIGHT", 0, 0)
	end
	Place()
	return s
end

-- --- Skeleton ---------------------------------------------------------------------------------------------------------------

---A placeholder while something is made ready: a rounded surface-3 rectangle whose alpha pulses while it is shown (still with
---animations off). No page of this addon waits for anything today.
---@param parent table
---@param width number
---@param height? number
---@return table frame
function W.Skeleton(parent, width, height)
	local f = CreateFrame("Frame", nil, parent)
	f:SetSize(width, height or 14)
	f.fill = Theme.Slice(f, "rr_fill_4", "surface-3", "BACKGROUND")
	f.fill:SetAllPoints(f)
	f.pulse = Motion.Pulse(f, 0.35, 1, 0.9)
	f:SetScript("OnShow", function() f.pulse.Start() end)
	f:SetScript("OnHide", function() f.pulse.Stop() end)
	return f
end

-- --- Snackbar ----------------------------------------------------------------------------------------------------------------

W.SNACK_SHORT, W.SNACK_LONG, W.SNACK_CHARS = 4, 6, 60   -- seconds for a short line and from 60 characters (#507)

---The result of an action, at the bottom right of `host`, over its row of buttons: 380 wide, radius 4, inverse-surface, no coloured mark (its words say what
---happened). It stays 4 seconds, 6 for a long line, waits while the mouse is on it (#507: the time starts again when the mouse
---leaves) and has a close button. `:Say(text, seconds)`, `:Dismiss()`, `:Message()`.
---@param host table
---@return table snackbar
function W.Snackbar(host)
	local sb = CreateFrame("Frame", nil, host)
	sb:Hide()
	sb:SetSize(380, 48)
	sb:SetFrameStrata("DIALOG")
	sb:SetPoint("BOTTOMRIGHT", host, "BOTTOMRIGHT", -16, 60)
	sb:EnableMouse(true)
	sb.parts = Theme.Panel(sb, { radius = "extra-small", fill = "inverse-surface", border = false, shadow = true })
	sb.text = W.Text(sb, "Body", "inverse-on-surface")
	sb.text:SetPoint("LEFT", sb, "LEFT", 16, 0)
	sb.text:SetWidth(380 - 16 - 48)
	sb.close = W.IconButton(sb, { icon = "close", ink = "inverse-on-surface", iconSize = 18, onClick = function() sb:Dismiss() end })
	sb.close:SetPoint("RIGHT", sb, "RIGHT", -8, 0)
	W.Tooltip(sb.close, function() return NS:L("win_close_tip") end)
	local ticket, seconds = 0, W.SNACK_SHORT
	local function Hold() ticket = ticket + 1 end   -- a timer that runs finds another ticket and does nothing
	local function Wait()
		Hold()
		local mine = ticket
		-- without a timer in the client it stays until it is closed
		NS.Compat.After(seconds, function()
			if ticket == mine and sb:IsShown() then Motion.FadeOut(sb, Motion.BASE) end
		end)
	end
	for _, f in ipairs({ sb, sb.close }) do
		f:HookScript("OnEnter", Hold)
		f:HookScript("OnLeave", function()
			if sb:IsShown() and not NS.Compat:IsMouseOver(sb) then Wait() end
		end)
	end
	function sb:Say(text, time)
		self.message = text or ""
		self.text:SetText(self.message)
		local _, chars = self.message:gsub("[^\128-\191]", "")
		seconds = time or (chars >= W.SNACK_CHARS and W.SNACK_LONG or W.SNACK_SHORT)
		self:SetHeight(max(48, ceil(self.text:GetStringHeight() or 14) + 28))
		-- over its window, also one that is higher than the others (the export)
		local strata = host.GetFrameStrata and host:GetFrameStrata()
		self:SetFrameStrata((strata == "FULLSCREEN" or strata == "FULLSCREEN_DIALOG") and strata or "DIALOG")
		self:SetFrameLevel((host.GetFrameLevel and host:GetFrameLevel() or 1) + 20)
		Motion.FadeIn(self, Motion.BASE)
		if NS.Compat:IsMouseOver(self) then Hold() else Wait() end
	end
	function sb:Dismiss()
		Hold()
		self:Hide()
		self:SetAlpha(1)
	end
	function sb:Message() return self.message or "" end
	return sb
end

-- --- Dialog --------------------------------------------------------------------------------------------------------------

W.DIALOG = { pad = 24, gap = 8, guard = 0.4 }

---A question over `parent` (a window): a dark veil with a card in the middle, surface-3, radius 28, that rises while it fades in.
---`:Ask{ title, text, confirm, cancel, danger, onConfirm, onCancel }` (texts already translated) fills it and opens it.
---The keyboard (#502): Tab moves between the two buttons, a ring shows which one has it, Enter presses it, Esc
---cancels. The keyboard starts on Confirm, and on Cancel when the answer loses data (`danger`): an Enter meant for the chat never
---deletes anything. Enter counts after 0.4 s, so the press that opened the question does not answer it. A fight cancels the
---question as Cancel does (#379; W.CatchKeys says what the keys do during one). `:Open()`, `:Close()`, `.card`. opts: width, area (the
---region the card is in the middle of, when it is not the whole window), free (over the game world, with no window under it: no veil,
---and the clicks around the card go to the game).
---A question that must be read first (a consent, #178): `icon` before the title, `delay` seconds during which Confirm cannot be pressed
---(not with Enter either), `note` the words that say so and `ready` the ones after it; `expires` seconds and it closes as Cancel does. The
---timers belong to one question: they never touch the next one (#448).
---@param parent? table
---@param name? string the global name (the client's Esc, in a fight)
---@param opts? { width?: number, area?: table }
---@return table dialog
function W.Dialog(parent, name, opts)
	opts = opts or {}
	local D = W.DIALOG
	local host, width = parent or UIParent, max(280, opts.width or 420)
	local d = CreateFrame("Frame", name, host)
	d:Hide()
	d:SetAllPoints(host)
	d:SetFrameStrata("DIALOG")
	d:EnableMouse(not opts.free)   -- the veil swallows the clicks, and the wheel: the list under it does not scroll
	d:EnableMouseWheel(not opts.free)
	d:SetScript("OnMouseWheel", function() end)
	-- the veil has the shape of the window, its title bar included; a frame of its own fades it in (the opacity of the scrim and a
	-- SetAlpha on the same texture would be one value in the client)
	d.veil = CreateFrame("Frame", nil, d)
	d.veil:SetAllPoints(d)
	d.veil.fill = Theme.Slice(d.veil, "rr_fill_12", "scrim", "BACKGROUND")
	d.veil.fill:SetAllPoints(host.chrome and host.chrome.fill or d)
	d.veil.fill:SetShown(not opts.free)
	d.card = CreateFrame("Frame", nil, d)
	d.card:SetFrameLevel((d:GetFrameLevel() or 1) + 2)
	d.card:SetSize(width, 200)
	d.card:SetPoint("CENTER", opts.area or d, "CENTER", 0, 0)
	d.card:EnableMouse(true)
	d.card.parts = Theme.Panel(d.card, { radius = "extra-large", fill = "surface-3", border = false, shadow = true })
	d.title = W.Text(d.card, "title-large", "text-1")
	d.title:SetPoint("TOPLEFT", d.card, "TOPLEFT", D.pad, -D.pad)
	d.title:SetWidth(width - 2 * D.pad)
	d.icon = W.Icon(d.card, "info", 24, "accent-text")
	d.icon:SetPoint("TOPLEFT", d.card, "TOPLEFT", D.pad, -D.pad)
	d.text = W.Text(d.card, "BodyLarge", "text-2")
	d.text:SetPoint("TOPLEFT", d.title, "BOTTOMLEFT", 0, -16)
	d.text:SetWidth(width - 2 * D.pad)
	d.text:SetJustifyV("TOP")
	d.note = W.Text(d.card, "body-small", "text-1")
	d.note:SetPoint("TOPLEFT", d.text, "BOTTOMLEFT", 0, -16)
	d.confirm = W.Button(d.card, { kind = "filled", height = W.HEIGHT.button, onClick = function() d:Answer(true) end })
	d.confirm:SetPoint("BOTTOMRIGHT", d.card, "BOTTOMRIGHT", -D.pad, D.pad)
	d.cancel = W.Button(d.card, { kind = "outlined", height = W.HEIGHT.button, onClick = function() d:Answer(false) end })
	d.cancel:SetPoint("RIGHT", d.confirm, "LEFT", -D.gap, 0)
	if name then W.CloseOnEscape(name) end

	local function Focus(onConfirm)
		d.onConfirm = onConfirm
		d.confirm:SetFocused(onConfirm)
		d.cancel:SetFocused(not onConfirm)
	end
	function d:Open()
		self.openedAt = GetTime()
		self:Show()
		self:Raise()
		Motion.FadeIn(self.veil, Motion.BASE)
		Motion.Rise(self.card, 16, Motion.SLOW)
	end
	function d:Close() self:Hide() end
	function d:Ask(q)
		W.StopTyping()
		-- a question that replaces one still open: the old one was not answered
		local before = self.question
		self.question = nil
		if before and before.onCancel then before.onCancel() end
		self.question = q
		self.title:SetText(q.title or "")
		self.text:SetText(q.text or "")
		self.confirm:SetText(q.confirm or "")
		self.cancel:SetText(q.cancel or "")
		self.confirm:SetKind(q.danger and "danger" or "filled")
		self.confirm:SetEnabled(not q.delay)
		Focus(not q.danger and not q.delay)
		self.icon:SetShown(q.icon ~= nil)
		if q.icon then self.icon:SetIcon(q.icon) end
		self.note:SetText(q.note or "")
		-- two long answers (an Italian one) make the card wider, never go out of it
		local room = max(width, 2 * D.pad + self.confirm:GetWidth() + D.gap + self.cancel:GetWidth())
		self.card:SetWidth(room)
		local lead = q.icon and 36 or 0
		self.title:ClearAllPoints()
		self.title:SetPoint("TOPLEFT", self.card, "TOPLEFT", D.pad + lead, -D.pad)
		self.title:SetWidth(room - 2 * D.pad - lead)
		self.text:ClearAllPoints()
		self.text:SetPoint("TOPLEFT", self.title, "BOTTOMLEFT", -lead, -16)
		self.text:SetWidth(room - 2 * D.pad)
		self.note:SetWidth(room - 2 * D.pad)
		self.card:SetHeight(2 * D.pad + ceil(self.title:GetStringHeight() or 18) + 16 + ceil(self.text:GetStringHeight() or 0) + 24
			+ (q.note and 16 + ceil(self.note:GetStringHeight() or 12) or 0) + W.HEIGHT.button)
		self:Open()
		if q.delay then
			NS.Compat.After(q.delay, function()
				if self.question ~= q then return end   -- another question by now, or none
				self.confirm:SetEnabled(true)
				if q.ready then self.note:SetText(q.ready) end
			end)
		end
		if q.expires then
			NS.Compat.After(q.expires, function() if self.question == q then self:Answer(false) end end)
		end
	end
	-- the answer: Confirm, Cancel, or Esc and any other way the dialog closes (cancel)
	function d:Answer(yes)
		if yes and not self.confirm:IsEnabled() then return end
		local q = self.question
		self.question = nil
		self:Hide()
		if q then
			local fn = yes and q.onConfirm or q.onCancel
			if fn then fn() end
		end
	end
	d:SetScript("OnHide", function(self)
		-- hidden with the whole interface (Alt+Z, a cinematic) the question is still open, and comes back as it was; hidden because its
		-- window closed it is cancelled, and does not wait there for the window to open again
		if self:IsShown() and (host == UIParent or host:IsShown()) then return end
		local q = self.question
		self.question = nil
		if self:IsShown() then self:Hide() end
		if q and q.onCancel then q.onCancel() end
	end)
	local function Move() Focus(not d.onConfirm and d.confirm:IsEnabled()) end
	W.CatchKeys(d, {
		ESCAPE = function() d:Answer(false) end,
		ENTER = function()
			if d.question and GetTime() - (d.openedAt or 0) >= D.guard then d:Answer(d.onConfirm) end
		end,
		TAB = Move,
	}, function()
		if d.question then d:Answer(false) end
	end)
	return d
end

-- --- Side sheet ------------------------------------------------------------------------------------------------------------

---The detail of one thing beside a list: surface-1, radius 16, a shadow, at most 400 wide, a header of 72 with a title, a subtitle
---and a close button; padding 24. UI-AC3 puts a person's detail in it, beside the list, when there is one window wide enough.
---opts: width, height, onClose, closeTip. `.title`, `.subtitle`, `.close`, `.pad`, `.header` (where its contents start).
---@param parent table
---@param opts? table
---@return table sheet
function W.SideSheet(parent, opts)
	opts = opts or {}
	local f = CreateFrame("Frame", nil, parent)
	f:SetSize(min(opts.width or 400, 400), opts.height or 200)
	f.parts = Theme.Panel(f, { radius = "large", fill = "surface-1", border = false, shadow = true })
	f.pad, f.header = 24, 72
	f.title = W.Text(f, "title-large", "text-1")
	f.title:SetPoint("TOPLEFT", f, "TOPLEFT", f.pad, -16)
	f.title:SetPoint("RIGHT", f, "RIGHT", -(f.pad + 32), 0)
	if f.title.SetWordWrap then f.title:SetWordWrap(false) end
	f.subtitle = W.Text(f, "body-small", "text-2")
	f.subtitle:SetPoint("TOPLEFT", f.title, "BOTTOMLEFT", 0, -4)
	f.close = W.IconButton(f, { icon = "close", onClick = opts.onClose, tip = opts.closeTip })
	f.close:SetPoint("TOPRIGHT", f, "TOPRIGHT", -16, -20)
	return f
end
