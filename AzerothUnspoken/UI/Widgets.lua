-- Azeroth Unspoken: the widget kit, first part (UI-AC2, docs/specs/ui-style.md sections 6 and 9.1): the helpers of the windows,
-- the state layers, the buttons (W.Button, W.IconButton), the cards (W.Card, W.ChoiceCard) and the shell of every window
-- (W.Window: the 52-unit title bar, Esc, the scale, the position kept per character). The rest of the kit: Tooltip.lua,
-- Controls.lua (badge, title bar, chips, tabs, segmented button, switch, slider, snackbar, dialog, side sheet), Fields.lua
-- (text fields, scroll bars, lists, Select, Menu), DataTable.lua, Sheet.lua, ThinBar.lua and Gloss.lua in UI/Widgets/.
-- Adapted from Azeroth Accord (`AzerothAccord/UI/Widgets/`), same owner, GPL-3.0 (ADR 0064), which adapted it from Finland
-- Dragon Credit Points: the measures, colour roles, states and shapes are Accord's (Material 3), with this addon's 12-point
-- text, its disabled content at 55 % and its `danger` and `romance` buttons.
-- * Every widget is made of ordinary, unprotected frames and white textures tinted with a token of UI/Theme.lua: a change of
--   theme recolours it without /reload; motion comes from UI/Motion.lua.
-- * Text comes in already translated (NS:L): a widget never holds a sentence.
-- * Nothing here has run in the game client: the look, the fonts, the shapes and the motion are predictions until the owner
--   tries them.
local ADDON, NS = ...
local W = {}
NS.Widgets = W

local Theme, Motion, Assets = NS.Theme, NS.Motion, NS.Assets
local max, min, ceil, floor = math.max, math.min, math.ceil, math.floor

---------------------------------------------------------------------------
-- Helpers
---------------------------------------------------------------------------

---Contrast ratio of two opaque colours (WCAG relative luminance): the formula of UI/Theme.lua.
---@param a number[] { r, g, b } 0-1
---@param b number[]
---@return number ratio
function W.Contrast(a, b) return Theme.Contrast(a, b) end

---The colour code of a token in the current theme ("|cffRRGGBB"), for a word coloured inside a longer text. A window
---that uses it builds its text again when the theme changes (W.Window calls its refresh).
---@param token string
---@return string
function W.Hex(token)
	local r, g, b = Theme.Color(token)
	return ("|cff%02x%02x%02x"):format(math.floor(r * 255 + 0.5), math.floor(g * 255 + 0.5), math.floor(b * 255 + 0.5))
end

-- Saved position (#192): the frame's bottom-left corner, read with GetLeft/GetBottom, as { "BOTTOMLEFT", "BOTTOMLEFT",
-- x, y }. A box dragged by its top would otherwise keep the anchor of a raw GetPoint (TOP or CENTER), and when it grows
-- it would grow downwards over the action bars. Without a rectangle (not laid out yet) the raw anchor is kept.
---@param frame table
---@return table pos
function W.SavePosition(frame)
	local left, bottom = frame:GetLeft(), frame:GetBottom()
	if type(left) == "number" and type(bottom) == "number" and left == left and bottom == bottom then
		return { "BOTTOMLEFT", "BOTTOMLEFT", math.floor(left + 0.5), math.floor(bottom + 0.5) }
	end
	local point, _, relPoint, x, y = frame:GetPoint()
	return { point, relPoint, x, y }
end

---@param pos any
---@return boolean ok a position W.SavePosition could have written
function W.IsPosition(pos)
	return type(pos) == "table" and type(pos[1]) == "string" and type(pos[2]) == "string"
		and type(tonumber(pos[3])) == "number" and type(tonumber(pos[4])) == "number"
		and tonumber(pos[3]) == tonumber(pos[3]) and tonumber(pos[4]) == tonumber(pos[4])
		and math.abs(tonumber(pos[3])) < 100000 and math.abs(tonumber(pos[4])) < 100000
end

function W.RestorePosition(frame, pos, default)
	frame:ClearAllPoints()
	if W.IsPosition(pos) then
		frame:SetPoint(pos[1], UIParent, pos[2], tonumber(pos[3]), tonumber(pos[4]))
	else
		frame:SetPoint(default[1], UIParent, default[2], default[3], default[4])
	end
end

---------------------------------------------------------------------------
-- Icons and texts
---------------------------------------------------------------------------
---A square icon of the atlas (UI/Assets.lua), `size` points, tinted with `token`. `t:SetIcon(name, filled)` changes it.
---@param parent table
---@param name string a Material Symbols name
---@param size number
---@param token? string
---@param layer? string
---@param filled? boolean
---@return table texture
function W.Icon(parent, name, size, token, layer, filled)
	local t = parent:CreateTexture(nil, layer or "OVERLAY")
	function t:SetIcon(icon, full)
		self.iconName, self.iconFilled = icon, full == true
		Assets.SetIcon(self, icon, full)
	end
	t:SetIcon(name, filled)
	t:SetSize(size, size)
	if token then Theme.Tint(t, token) end
	return t
end

---A text in a font (a Theme font id or a type role) and a colour token, justified left unless told otherwise.
---@param parent table
---@param font string
---@param token? string
---@param justify? string
---@return table fontString
function W.Text(parent, font, token, justify)
	local fs = Theme.NewText(parent, font, token or "text-1")
	fs:SetJustifyH(justify or "LEFT")
	return fs
end

---Whether the client cuts the words of a one-line text with dots: its tooltip must say them whole.
---@param fs table
---@return boolean
function W.IsCut(fs)
	if type(fs.IsTruncated) ~= "function" then return false end
	return fs:IsTruncated() == true
end

---A text at a size of its own (the narrator's, the NPC dialogue's, #182), in the typeface its font id has now: the caller asks again when
---the font setting changes (#470).
---@param fs table a FontString, an EditBox or a ScrollingMessageFrame
---@param fontId string
---@param points number
function W.SetFontSize(fs, fontId, points)
	local path, _, flags = fs:GetFont()
	fs:SetFont(Theme.FontPath(fontId) or path or STANDARD_TEXT_FONT, points, flags or "")
end

---The height of a control whose words are `points` high: `least` (32) until they need more.
---@param points number
---@param least? number
---@return number
function W.ControlHeight(points, least)
	return max(least or 32, ceil(points * 1.25) + 14)
end

-- The picture of a result line, by its tone: done, careful and wrong are not told by the colour alone.
W.TONE_ICONS = { ok = "check_circle", warn = "warning", err = "error" }

---A result line: `text` (nil or "": nothing) in the colour `token`; a done, a warning and an error start with their picture.
---@param fs table
---@param text? string
---@param token string
function W.Say(fs, text, token)
	text = text or ""
	local icon = text ~= "" and W.TONE_ICONS[token]
	if icon then text = Assets.IconText(icon, 14, Theme.Color(token)) .. " " .. text end
	fs:SetText(text)
	Theme.Text(fs, token)
end

---A line of one pixel in border-subtle between rows and sections; the caller anchors its two ends.
---@param parent table
---@param token? string
---@param layer? string
---@return table texture
function W.Divider(parent, token, layer)
	local t = parent:CreateTexture(nil, layer or "ARTWORK")
	Theme.Fill(t, token or "border-subtle")
	return Theme.Line(t)
end

---------------------------------------------------------------------------
-- State layers (docs/specs/ui-style.md section 6.2)
---------------------------------------------------------------------------
-- A layer lies between the container and the content, in the colour of the content, at the opacity of the state (Theme.STATE):
-- hover 8 %, focus 10 %, pressed 10 %; one at a time. A disabled control shows none: its content is at 55 % and its
-- container text-1 at 12 %, never the whole control faded (#501).
W.HOVER, W.PRESSED = Theme.STATE.hover, Theme.STATE.pressed
W.DISABLED_ALPHA = Theme.STATE.disabledContent

---A state layer of `frame`, invisible until a state shows it. opts: shape (a name of Theme.SHAPES or a radius; "circle";
---without it a plain square: the rows of a list), layer ("ARTWORK"), fade (false: the opacity changes at once), anchor (a
---region to cover instead of the whole frame).
---@param frame table
---@param token string the colour of the content
---@param opts? { shape?: string|number, layer?: string, fade?: boolean, anchor?: table }
---@return table texture
function W.StateLayer(frame, token, opts)
	opts = opts or {}
	local key = opts.shape ~= nil and opts.shape ~= "circle" and Theme.ShapeSlice(opts.shape) or nil
	local tex
	if key then
		tex = Theme.Slice(frame, key, nil, opts.layer or "ARTWORK")
	else
		tex = frame:CreateTexture(nil, opts.layer or "ARTWORK")
		tex:SetTexture(opts.shape == "circle" and Assets.textures.circle.path or "Interface\\Buttons\\WHITE8X8")
	end
	tex:SetAllPoints(opts.anchor or frame)
	tex:SetAlpha(0)
	Theme.Ink(tex, token)
	tex.auToken, tex.auFade = token, opts.fade ~= false
	return tex
end

---Shows a state on a layer: nil (none), "hover", "focus", "pressed".
---@param tex table
---@param state? string
function W.SetState(tex, state)
	local a = state and Theme.STATE[state] or 0
	if tex.auAlpha == a then return end
	tex.auState, tex.auAlpha = state, a
	if tex.auFade then Motion.Fade(tex, a, Motion.FAST) else tex:SetAlpha(a) end
end

---The content changed colour (a chip that is chosen): its layer follows it.
---@param tex table
---@param token string
function W.SetStateColor(tex, token)
	if tex.auToken == token then return end
	tex.auToken = token
	Theme.Ink(tex, token)
end

---The state of a frame with `.hot` (the mouse is on it), `.pressed` and `.focused`: pressed wins over focus, focus over hover.
---@param frame table
---@return string?
function W.StateOf(frame)
	if frame.IsEnabled and not frame:IsEnabled() then return nil end
	if frame.pressed then return "pressed" end
	if frame.focused then return "focus" end
	return frame.hot and "hover" or nil
end

---Hover and press call `paint(frame)`. Hooks: the frame keeps its own scripts, and a tooltip set later keeps these. A frame that
---is hidden under the mouse forgets both, so no veil is left on it when it comes back (#381).
---@param frame table
---@param paint fun(frame: table)
function W.TrackState(frame, paint)
	frame:HookScript("OnEnter", function(self) self.hot = true; paint(self) end)
	frame:HookScript("OnLeave", function(self) self.hot, self.pressed = false, false; paint(self) end)
	frame:HookScript("OnMouseDown", function(self) self.pressed = true; paint(self) end)
	frame:HookScript("OnMouseUp", function(self) self.pressed = false; paint(self) end)
	frame:HookScript("OnHide", function(self)
		if self.hot or self.pressed or self.focused then
			self.hot, self.pressed, self.focused = false, false, false
			paint(self)
		end
	end)
end

---The hover of a row of a list: a layer of text-1 under its texts, at once (no fade on forty rows).
---@param row table
---@return table texture also `row.hover`
function W.RowHover(row)
	row.hover = W.StateLayer(row, "text-1", { layer = "BACKGROUND", fade = false })
	W.TrackState(row, function(self) W.SetState(self.hover, W.StateOf(self)) end)
	return row.hover
end

---The fill of the chosen row of a list: secondary-container, radius 4, under everything else; hidden until it is shown.
---@param row table
---@return table texture
function W.Selection(row)
	local t = Theme.Slice(row, "rr_fill_4", "secondary-container", "BACKGROUND")
	t:SetDrawLayer("BACKGROUND", -1)
	t:SetAllPoints(row)
	t:Hide()
	return t
end

---------------------------------------------------------------------------
-- Buttons
---------------------------------------------------------------------------
-- The control heights: a button of a dialog, a control of a toolbar or of a line of a form, and the least click area.
W.HEIGHT = { button = 40, dense = 36, small = 32 }

---The radius of the full shape (half the height) among the slices of the media, for a control `height` points high.
---@param height number
---@return number
function W.FullRadius(height)
	if height >= 40 then return 20 end
	if height >= 36 then return 18 end
	if height >= 32 then return 16 end
	if height >= 24 then return 12 end
	return 8
end

-- The kinds (docs/specs/ui-style.md section 6.6): fill, label (`ink`) and edge (`ring`) tokens, the padding at each side, the
-- glow. A page or a dialog has at most one filled button; tonal is the default. This addon's own: `danger`, an action that
-- loses data (edge and label `err`, never a fill); `quiet`, a label in text-2 without a box (the narrator's bar); `romance`
-- (ADR 0061), a flirt answer and a date option.
W.BUTTON_KINDS = {
	filled   = { fill = "accent",              ink = "on-accent",              pad = 24, glow = "accent" },
	tonal    = { fill = "secondary-container", ink = "on-secondary-container", pad = 24 },
	outlined = { ring = "outline",             ink = "text-2",                 pad = 24 },
	text     = { ink = "accent-text",                                          pad = 12 },
	danger   = { ring = "err",                 ink = "err",                    pad = 24 },
	quiet    = { ink = "text-2",                                               pad = 12 },
	romance  = { fill = "surface-3", ring = "voice-romance", ink = "voice-romance", pad = 24 },
}

local function width_(b)
	local text = b.label:GetText() or ""
	local w = b.label:GetStringWidth()
	if type(w) ~= "number" or (w <= 0 and text ~= "") then w = #text * 7 end   -- a client that does not measure a hidden text
	return ceil(w)
end

---A button. opts: text, kind (W.BUTTON_KINDS, "tonal"), icon (an icon of the atlas before the label), width (without it the
---button fits its text; with it the button is at least that wide), height (36; 40 in a dialog, 32 in a row), compact (12 at
---each side, for a button in a row), pad (the room at each side, instead of the kind's), tip (a text or a function), onClick(self, button).
---`:SetText`, `:GetText`, `:SetKind(kind)`, `:SetEnabled(on)`, `:SetFocused(on)` (the keyboard's button of a dialog: a ring
---around it, not a colour only), `:Fit()`. A longer label always makes the button wider: it is never cut.
---`:SetTextSize(points)`: a label of that size, in a button that grows with it (#503: the narrator box and the NPC dialogue have a text
---size of their own); the caller asks again when the font setting changes.
---`b.inkOn(token, minimum)`, when the caller sets it, gives the colour really used by a button without a fill: the narrator's
---translucent box replaces one that would not read over the world behind it (#499).
---@param parent table
---@param opts? table
---@return table button
function W.Button(parent, opts)
	opts = opts or {}
	local height = opts.height or W.HEIGHT.dense
	local radius = W.FullRadius(height)
	local b = CreateFrame("Button", nil, parent)
	b:SetSize(opts.width or 64, height)
	b.variant = W.BUTTON_KINDS[opts.kind] and opts.kind or "tonal"
	b.fill = Theme.Slice(b, "rr_fill_" .. radius, "surface-3", "BACKGROUND")
	b.fill:SetAllPoints(b)
	b.ring = Theme.Slice(b, "rr_ring_" .. radius, "outline", "BORDER")
	b.ring:SetAllPoints(b)
	b.over = W.StateLayer(b, "text-1", { shape = radius })
	b.label = Theme.NewText(b, "Button", "text-1")
	if b.label.SetWordWrap then b.label:SetWordWrap(false) end
	local iconSize, iconGap = height >= 36 and 20 or 18, height >= 36 and 8 or 6
	if opts.icon then b.icon = W.Icon(b, opts.icon, iconSize) end

	local function pads(self)
		if opts.pad then return opts.pad, opts.pad end
		if opts.compact then return 12, 12 end
		local pad = W.BUTTON_KINDS[self.variant].pad
		return self.icon and min(pad, 16) or pad, pad
	end
	---The width the button needs for its label (and icon), at least the one it was given.
	function b:Fit()
		local lead, trail = pads(self)
		local extra = self.icon and iconSize + iconGap or 0
		self.label:ClearAllPoints()
		self.label:SetPoint("CENTER", self, "CENTER", (extra + lead - trail) / 2, 0)
		if self.icon then
			self.icon:ClearAllPoints()
			self.icon:SetPoint("RIGHT", self.label, "LEFT", -iconGap, 0)
		end
		self:SetWidth(max(opts.width or ((opts.compact or opts.pad) and 32 or 64), lead + extra + width_(self) + trail))
	end
	function b:SetTextSize(points)
		W.SetFontSize(self.label, "Button", points)
		self:SetHeight(W.ControlHeight(points, height))
		self:Fit()
	end
	function b:Paint()
		local k = W.BUTTON_KINDS[self.variant]
		local fill, ring, ink, faded = k.fill, k.ring, k.ink, nil
		local off = not self:IsEnabled()
		if off then
			ink, faded = "text-1", Theme.STATE.disabledContainer
			fill, ring = fill and ink, ring and not fill and ink or nil
		elseif not fill and self.inkOn then
			ink, ring = self.inkOn(ink), ring and self.inkOn(ring, 3)
		end
		if fill then Theme.Tint(self.fill, fill, faded) end
		self.fill:SetShown(fill ~= nil)
		if ring then Theme.Tint(self.ring, ring, faded) end
		self.ring:SetShown(ring ~= nil)
		Theme.Text(self.label, ink)
		self.label:SetAlpha(off and W.DISABLED_ALPHA or 1)
		if self.icon then
			Theme.Tint(self.icon, ink, off and W.DISABLED_ALPHA or nil)
		end
		if k.glow and not self.glow then
			self.glow = Theme.Glow(self, "glow_s", k.glow, { alpha = 0.3 })
			self.glow:SetPoint("TOPLEFT", self, "TOPLEFT", -18, 18)
			self.glow:SetPoint("BOTTOMRIGHT", self, "BOTTOMRIGHT", 18, -18)
			self.glow:SetDrawLayer("BACKGROUND", -1)   -- under the fill, never over it
		end
		if self.glow then Theme.GlowShow(self.glow, k.glow ~= nil and not off) end
		W.SetStateColor(self.over, ink)
		W.SetState(self.over, W.StateOf(self))
		if self.focusRing then self.focusRing:SetShown(self.focused == true) end
	end
	function b:SetText(text)
		self.label:SetText(text or "")
		self:Fit()
	end
	function b:GetText() return self.label:GetText() end
	function b:SetKind(kind)
		if not W.BUTTON_KINDS[kind] or self.variant == kind then return end
		self.variant = kind
		self:Paint()
		self:Fit()
	end
	function b:SetFocused(on)
		self.focused = on == true
		if on and not self.focusRing then
			self.focusRing = Theme.Slice(self, "rr_ring_20", "text-1", "OVERLAY")
			self.focusRing:SetPoint("TOPLEFT", self, "TOPLEFT", -3, 3)
			self.focusRing:SetPoint("BOTTOMRIGHT", self, "BOTTOMRIGHT", 3, -3)
		end
		self:Paint()
	end
	local enable = b.SetEnabled
	function b:SetEnabled(on)
		enable(self, on and true or false)
		if not on then self.hot, self.pressed = false, false end
		self:Paint()
	end
	W.TrackState(b, b.Paint)
	Motion.Press(b)
	if opts.onClick then b:SetScript("OnClick", opts.onClick) end
	if opts.tip then W.Tooltip(b, opts.tip) end
	b:SetText(opts.text)
	b:Paint()
	return b
end

---A button as wide as its column, for an answer or a choice in words (the NPC dialogue, the options of the romance popup): the words start
---at its left and take the lines they need, and the button grows with them (#495, #502: an answer is never cut). A W.Button with, besides its
---opts: width (required), height (the least). `:SetLead(icon, filled)` puts an icon before the words (nil: none), `:SetTrail(region, room)`
---keeps `room` points for a region of the caller at the right end; `:Resize(width)`.
---@param parent table
---@param opts table
---@return table button
function W.WideButton(parent, opts)
	local least, pad, icon = opts.height or W.HEIGHT.dense, 16, 18
	local b = W.Button(parent, { kind = opts.kind, height = least, width = opts.width, onClick = opts.onClick, tip = opts.tip })
	b.label:SetJustifyH("LEFT")
	b.label:SetWordWrap(true)
	b.lead = W.Icon(b, "chat", icon, "text-1")
	b.lead:SetPoint("LEFT", b, "LEFT", pad, 0)
	b.lead:Hide()
	local paint = b.Paint
	function b:Paint()
		paint(self)
		Theme.Tint(self.lead, W.BUTTON_KINDS[self.variant].ink)
	end
	function b:Fit()
		local left = pad + (self.lead:IsShown() and icon + 8 or 0)
		local right = pad + (self.trailRoom or 0)
		self.label:ClearAllPoints()
		self.label:SetPoint("LEFT", self, "LEFT", left, 0)
		self.label:SetWidth(max((self.auWidth or opts.width) - left - right, 1))
		self:SetHeight(max(least, ceil(self.label:GetStringHeight() or 0) + 16))
	end
	function b:SetTextSize(points)
		W.SetFontSize(self.label, "Button", points)
		self:Fit()
	end
	function b:SetLead(name, filled)
		if name then self.lead:SetIcon(name, filled) end
		self.lead:SetShown(name ~= nil)
		self:Fit()
	end
	function b:SetTrail(region, room)
		self.trailRoom = region and room or nil
		if region then
			region:ClearAllPoints()
			region:SetPoint("RIGHT", self, "RIGHT", -pad, 0)
		end
		self:Fit()
	end
	function b:Resize(width)
		self.auWidth = width
		self:SetWidth(width)
		self:Fit()
	end
	b:SetWidth(opts.width)
	b:SetText(opts.text)
	b:Paint()
	return b
end

---An icon alone: 32 points, the icon 20 in text-2, a round state layer. opts: icon, filled, size, iconSize, ink, tip (its
---name: an icon without a word always has one), onClick. `:SetIcon(name, filled)`, `:SetEnabled(on)`, `.inkOn` as W.Button.
---@param parent table
---@param opts table
---@return table button
function W.IconButton(parent, opts)
	local ink, size = opts.ink or "text-2", opts.size or W.HEIGHT.small
	local b = CreateFrame("Button", nil, parent)
	b:SetSize(size, size)
	b.over = W.StateLayer(b, ink, { shape = "circle", layer = "BACKGROUND" })
	b.icon = W.Icon(b, opts.icon, opts.iconSize or 20, ink, "ARTWORK", opts.filled)
	b.icon:SetPoint("CENTER", b, "CENTER", 0, 0)
	function b:Paint()
		local token = self.inkOn and self.inkOn(ink, 3) or ink
		Theme.Tint(self.icon, token, not self:IsEnabled() and W.DISABLED_ALPHA or nil)
		W.SetStateColor(self.over, token)
		W.SetState(self.over, W.StateOf(self))
	end
	function b:SetIcon(name, filled) self.icon:SetIcon(name, filled) end
	local enable = b.SetEnabled
	function b:SetEnabled(on)
		enable(self, on and true or false)
		if not on then self.hot, self.pressed = false, false end
		self:Paint()
	end
	W.TrackState(b, b.Paint)
	if opts.onClick then b:SetScript("OnClick", opts.onClick) end
	if opts.tip then W.Tooltip(b, opts.tip) end
	b:Paint()
	return b
end

---Places the shown `buttons` of a bar from its right end to the left, the main one first, and `lead` (a menu) at its left end. What does not
---fit in `room` goes on a row above, so nothing is over anything else or cut, whatever the language and the size of the text (#468,
---#503). Returns the height it takes, which the bar gets.
---@param bar table
---@param room number
---@param buttons table[]
---@param lead? table
---@return number height
function W.FlowEnd(bar, room, buttons, lead)
	local gap, h, x, row = 6, 0, 0, 0
	for _, b in ipairs(buttons) do if b:IsShown() then h = max(h, b:GetHeight()) end end
	for _, b in ipairs(buttons) do
		if b:IsShown() then
			if x > 0 and x + b:GetWidth() > room then x, row = 0, row + 1 end
			b:ClearAllPoints()
			b:SetPoint("BOTTOMRIGHT", bar, "BOTTOMRIGHT", -x, row * (h + gap))
			x = x + b:GetWidth() + gap
		end
	end
	if lead then
		if x + lead:GetWidth() > room then row = row + 1 end
		lead:ClearAllPoints()
		lead:SetPoint("BOTTOMLEFT", bar, "BOTTOMLEFT", 0, row * (h + gap))
	end
	local height = (row + 1) * h + row * gap
	bar:SetHeight(height)
	return height
end

---Places `items` (frames that have a width) left to right inside `width`, a new line when the next one does not fit. Lines are
---`rowHeight` high (32) and `gap` apart (8) both ways; x, y: where the first one starts, from the top left of `host`.
---@return number height the lines take
function W.Flow(host, items, width, x, y, rowHeight, gap)
	x, y, rowHeight, gap = x or 0, y or 0, rowHeight or W.HEIGHT.small, gap or 8
	local at, line = 0, 0
	for _, item in ipairs(items) do
		local w = item:GetWidth() or 0
		if at > 0 and at + w > width then at, line = 0, line + 1 end
		item:ClearAllPoints()
		item:SetPoint("TOPLEFT", host, "TOPLEFT", x + at, -(y + line * (rowHeight + gap)))
		at = at + w + gap
	end
	return #items > 0 and (line + 1) * (rowHeight + gap) - gap or 0
end

---------------------------------------------------------------------------
-- Cards
---------------------------------------------------------------------------
W.CARD_PAD = 16
W.CARD_TOP = 48   -- where the first row of a card with a title starts, from its top

---A card: surface-1, radius 12, the light line of the dark themes along its top, padding 16; the group of a page. opts: width,
---height, title (already translated), icon (before the title, in accent-text), outlined (`bg` with an edge), flat (no box and no
---padding: a part of a side sheet, which is a surface already).
---`:SetTitle(text)`, `:Fit(bottom)` sets the height from where the lowest row ends, plus the padding.
---@param parent table
---@param opts? table
---@return table card with .parts, .title, .icon
function W.Card(parent, opts)
	opts = opts or {}
	local c = CreateFrame("Frame", nil, parent)
	c:SetSize(opts.width or 200, opts.height or 100)
	c.auCardFrame = true
	c.pad, c.top = opts.flat and 0 or W.CARD_PAD, opts.flat and W.CARD_TOP - 8 or W.CARD_TOP
	c.parts = not opts.flat and Theme.Panel(c, { radius = "medium", fill = opts.outlined and "bg" or "surface-1",
		border = opts.outlined and "border" or false, highlight = true }) or {}
	local left = c.pad
	if opts.icon then
		c.icon = W.Icon(c, opts.icon, 20, "accent-text", "ARTWORK")
		left = left + 28
	end
	c.title = W.Text(c, "title-medium", "text-1")
	c.title:SetPoint("TOPLEFT", c, "TOPLEFT", left, -15)
	c.title:SetPoint("TOPRIGHT", c, "TOPRIGHT", -c.pad, -15)
	if c.title.SetWordWrap then c.title:SetWordWrap(false) end
	if c.icon then c.icon:SetPoint("RIGHT", c.title, "LEFT", -8, 0) end   -- level with its words, whatever their size
	function c:SetTitle(text) self.title:SetText(text or "") end
	---@param bottom number where the lowest row ends, from the top
	---@return number height
	function c:Fit(bottom)
		self:SetHeight(ceil(bottom) + self.pad)
		return self:GetHeight()
	end
	c:SetTitle(opts.title)
	return c
end

---A card that is clicked (#188): a title, a description and, at the top right, what it is: a radio mark for a choice of one (a
---filled dot in a ring), or a switch when it turns something on and off (`toggle`, #493). Chosen, its edge is control-active and
---its surface raised: never colour alone. `:SetCard(title, sub, on, tag)` redraws; `:GetText()` is the title; `:Fit(least)` gives
---it the height of what it says now (#179).
---opts: width, height, onClick, font (the description at body size: the text of a consent, #182), toggle.
---@param parent table
---@param opts table
---@return table card
function W.ChoiceCard(parent, opts)
	local width = opts.width
	local b = CreateFrame("Button", nil, parent)
	b:SetSize(width, opts.height or 52)
	b.auCard = true
	b.parts = Theme.Panel(b, { radius = "medium", fill = "surface-1", border = "border", highlight = true })
	b.over = W.StateLayer(b, "text-1", { shape = "medium" })
	local room
	if opts.toggle then
		b.switch = W.Switch(b, {})
		b.switch:SetPoint("TOPRIGHT", b, "TOPRIGHT", -12, -2)
		b.switch:EnableMouse(false)   -- the whole card is the control
		room = 12 + 40 + 8
	else
		b.markOff = b:CreateTexture(nil, "ARTWORK")
		b.markOff:SetTexture(Assets.textures.circle_ring_32.path)
		b.markOff:SetSize(16, 16)
		b.markOff:SetPoint("TOPRIGHT", b, "TOPRIGHT", -12, -10)
		b.mark = b:CreateTexture(nil, "ARTWORK", nil, 1)
		b.mark:SetTexture(Assets.textures.circle.path)
		b.mark:SetSize(8, 8)
		b.mark:SetPoint("CENTER", b.markOff, "CENTER", 0, 0)
		Theme.Tint(b.mark, "control-active")
		room = 12 + 16 + 8
	end
	b.title = W.Text(b, "BodyMedium", "text-1")
	b.title:SetPoint("TOPLEFT", 12, -10)
	b.title:SetWidth(width - 12 - room)   -- a width of its own, so that GetStringHeight() is what is drawn
	b.sub = W.Text(b, opts.font or "Small", "text-2")
	b.sub:SetPoint("TOPLEFT", b.title, "BOTTOMLEFT", 0, -4)
	b.sub:SetWidth(width - (opts.toggle and 12 + room or 24))
	b.sub:SetJustifyV("TOP")
	-- a card of the guide can ask for a consent: the question goes over the window the card is in
	if opts.onClick then b:SetScript("OnClick", function(self, button) NS.Consent:AskedFrom(self, opts.onClick, self, button) end) end
	function b:GetText() return self.title:GetText() end
	function b:SetCard(title, sub, on, tag)
		if title then self.title:SetText(tag and (title .. "  " .. W.Hex("accent-text") .. "(" .. tag .. ")|r") or title) end
		if sub then self.sub:SetText(sub) end
		self.on = on == true
		Theme.Tint(self.parts.ring, self.on and "control-active" or "outline")
		Theme.Tint(self.parts.fill, self.on and "raised" or "surface-1")
		if self.switch then
			self.switch:SetOn(self.on, true)
		else
			self.mark:SetShown(self.on)
			Theme.Tint(self.markOff, self.on and "control-active" or "outline")
		end
	end
	function b:Fit(least)
		local h = 10 + ceil(self.title:GetStringHeight() or 14) + 4 + ceil(self.sub:GetStringHeight() or 0) + 10
		self:SetHeight(max(least or 0, h))
		return self:GetHeight()
	end
	W.TrackState(b, function(self) W.SetState(self.over, W.StateOf(self)) end)
	b:SetCard(nil, nil, false)
	return b
end

---------------------------------------------------------------------------
-- Text colours of a text that has no token: a safety net (UI-3 .. UI-6)
---------------------------------------------------------------------------
-- Since UI-6 every window and the Settings page build their texts with Theme.NewText (a theme font and a token), so
-- W.Adopt finds nothing in any of them (Tests/TestWindows.lua proves it for each window and view). It stays in the window
-- shell as a net for a text a later change forgets: a text of a window that the theme does not colour takes the token
-- of its game font object (the game's gold becomes accent-text, its white text-1, the small white text-2), so it is never
-- white on white in Aurora. A frame marked `auKeepColours` (a surface of its own that colours its texts itself) is left as it is.
W.ADOPT = {
	GameFontNormal = "accent-text", GameFontNormalSmall = "accent-text", GameFontNormalLarge = "accent-text",
	GameFontHighlightSmall = "text-2",
}

local function FontObjectName(region)
	local f = region.GetFontObject and region:GetFontObject()
	if type(f) == "string" then return f end
	if type(f) == "table" and f.GetName then
		local ok, name = pcall(f.GetName, f)
		if ok and type(name) == "string" then return name end
	end
	return nil
end

local function Adopt(frame, depth)
	if type(frame) ~= "table" or frame.auKeepColours or depth > 16 then return 0 end
	local n = 0
	if frame.GetRegions then
		for _, r in ipairs({ frame:GetRegions() }) do
			if type(r) == "table" and not r.auThemed and r.GetObjectType and r:GetObjectType() == "FontString" then
				Theme.Text(r, W.ADOPT[FontObjectName(r) or ""] or "text-1")
				n = n + 1
			end
		end
	end
	if not frame.auThemed and frame.GetObjectType and frame:GetObjectType() == "EditBox" then
		Theme.Text(frame, "text-1")
		n = n + 1
	end
	if frame.GetChildren then
		for _, c in ipairs({ frame:GetChildren() }) do n = n + Adopt(c, depth + 1) end
	end
	return n
end

---Gives the theme's colours to the texts of `frame` that do not have one yet (see W.ADOPT). Cheap to call again: a
---text adopted once is skipped. Returns the number of texts adopted now.
---@param frame table
---@return number
function W.Adopt(frame)
	local ok, n = pcall(Adopt, frame, 0)
	if not ok then
		if NS.Diagnostics then NS.Diagnostics:Error("widgets:adopt", tostring(n)) end
		return 0
	end
	return n
end

---------------------------------------------------------------------------
-- Windows (#174, #187, #182, #192; UI-3: the NEBULA shell)
---------------------------------------------------------------------------
W.windows = {}   -- every window made by W.Window, in the order it was made
W.TITLEBAR = 52                     -- the height of the title bar (FDCP §3)
W.BAND = 36                         -- the part of the title bar inside the window's frame: the contents start under it
W.BAR_ABOVE = W.TITLEBAR - W.BAND   -- the title bar rises this much above the frame, so the contents keep their place
W.TOP = 46                          -- where the content of a window starts, from the top of its frame

---The scale of the addon's windows (#182): ui.windowScale, 0.8-1.5.
---@return number
function W.WindowScale()
	local s = NS.db and NS.db.ui and tonumber(NS.db.ui.windowScale)
	if not s or s ~= s then return 1 end
	return math.max(0.8, math.min(1.5, s))
end

---The largest scale up to `scale` at which something `width` by `height` still fits the screen (#383): a window is never larger
---than what shows it, so its title bar can always be reached.
---@param scale number
---@param width number
---@param height number
---@return number
function W.FitScale(scale, width, height)
	local sw, sh = UIParent:GetWidth(), UIParent:GetHeight()
	if type(sw) ~= "number" or type(sh) ~= "number" or sw <= 0 or sh <= 0 or width <= 0 or height <= 0 then return scale end
	return min(scale, sw / width, sh / height)
end

---@param frame table
function W.ApplyScale(frame)
	if not (frame and frame.SetScale) then return end
	frame:SetScale(W.FitScale(W.WindowScale(), frame:GetWidth() or 0, (frame:GetHeight() or 0) + (frame.auTopExtra or 0)))
	-- the 1-pixel lines are measured again when a pixel of this window is no longer what it was (#470)
	local pixel = Theme.PixelSize(frame)
	if frame.auPixel ~= pixel then
		frame.auPixel = pixel
		Theme.RefreshLines()
	end
end

-- the open windows follow a change of the settings (#192): scale, title, then their own redraw and the text colours
local function FollowSettings()
	for _, f in ipairs(W.windows) do
		if f.auFollow then f.auFollow()   -- the main window follows by itself (UI/MainWindow.lua), open or not
		elseif f:IsShown() then
			W.ApplyScale(f)
			if f.titleKey then f.title:SetText(NS:L(f.titleKey)) end
			if f.auRefresh then
				local ok, err = pcall(f.auRefresh)
				if not ok and NS.Diagnostics then NS.Diagnostics:Error("window:" .. tostring(f.auName), tostring(err)) end
			end
			W.Adopt(f)
		end
	end
end
W.FollowSettings = FollowSettings

---The windows follow the settings from the first one that is made.
function W.ListenToSettings()
	if W.following or not (NS.Config and NS.Config.OnChange) then return end
	W.following = true
	NS.Config:OnChange(FollowSettings)
end

---Lets Esc close a named window (#174): the client hides every frame named in UISpecialFrames when Esc is pressed,
---before it opens the game menu. Never for the NPC dialogue window (ADR 0020).
---@param name string
function W.CloseOnEscape(name)
	local list = type(UISpecialFrames) == "table" and UISpecialFrames or nil
	if not list or type(name) ~= "string" then return end
	for _, n in ipairs(list) do if n == name then return end end
	table.insert(list, name)
end

---The keyboard of a frame that wants some keys for itself (a Dialog, an open menu, the first-run guide): `keys[key](frame)` runs and the
---key stays with the frame, every other key goes on to the game. The client protects SetPropagateKeyboardInput in combat (#379):
--- * it is never called while InCombatLockdown() is true;
--- * at rest every key goes on. A key of `keys` turns that off for its own press only: it is put back on the next frame (the
---   client reads it after the handler returns), or when a fight starts (PLAYER_REGEN_DISABLED, before the lockdown);
--- * where it cannot be put back (a frame first built in combat, where the client's default keeps every key; an event
---   that comes after the lockdown) the frame lets go of the keyboard until the fight ends: no key is ever swallowed;
--- * EnableKeyboard is given to the client only when its value changes, as it may be protected too: in a fight a frame at
---   rest makes neither call. The two cases above that take the keyboard away are the only calls made in combat;
--- * a key in combat cannot be kept from the game, so this handler does nothing with it: the client's Esc hides every frame
---   of UISpecialFrames (the frame and the window under it), and their OnHide does the closing, once.
---@param frame table an unprotected frame
---@param keys table<string, fun(frame: table)> by the client's key name: ESCAPE, ENTER, TAB, UP...
---@param onCombat? fun() a fight has started
function W.CatchKeys(frame, keys, onCombat)
	local goesOn   -- the value last given to the client; nil: none yet
	local function InCombat() return NS.Compat.SafeCall("InCombatLockdown") == true end
	local function Pass(value)
		if goesOn == value then return true end
		if InCombat() or not frame.SetPropagateKeyboardInput then return false end
		frame:SetPropagateKeyboardInput(value)
		goesOn = value
		return true
	end
	local keyboard   -- the value last given to EnableKeyboard; nil: none yet
	-- the keyboard on with every key going on, or no keyboard at all
	local function Rest()
		local on = Pass(true)
		if keyboard == on then return end
		frame:EnableKeyboard(on)
		keyboard = on
	end
	frame:SetScript("OnKeyDown", function(_, key)
		if InCombat() then Rest() return end
		local mine = keys[key]
		Pass(mine == nil)
		if mine then
			NS.Compat.After(0, Rest)
			mine(frame)
		end
	end)
	local events = CreateFrame("Frame")
	NS.Compat:RegisterEvent(events, "PLAYER_REGEN_DISABLED")
	NS.Compat:RegisterEvent(events, "PLAYER_REGEN_ENABLED")
	events:SetScript("OnEvent", function(_, event)
		Rest()
		if event == "PLAYER_REGEN_DISABLED" and onCombat then onCombat() end
	end)
	Rest()
end

---Only Esc (the first-run guide): see W.CatchKeys.
---@param frame table
---@param onEscape fun()
---@param onCombat? fun()
function W.EscapeKey(frame, onEscape, onCombat)
	W.CatchKeys(frame, { ESCAPE = function() onEscape() end }, onCombat)
end

-- Positions per character (AzerothUnspokenCharacterDB.windows[global name]); nil before the saved data is loaded.
local function Positions()
	local c = NS.cdb
	if type(c) ~= "table" then return nil end
	if type(c.windows) ~= "table" then c.windows = {} end
	return c.windows
end

---Saves where a window is, for this character.
---@param f table a window made by W.Window
function W.SaveWindow(f)
	local list = Positions()
	if list and f.auName then list[f.auName] = W.SavePosition(f) end
end

---Every window goes back to its first place, and the places saved for this character are forgotten.
function W.ResetPositions()
	local list = Positions()
	if list then for k in pairs(list) do list[k] = nil end end
	for _, f in ipairs(W.windows) do
		local h = f.auHomePoint
		if f.auReset then f.auReset()
		elseif h then
			f:ClearAllPoints()
			f:SetPoint(h[1], UIParent, h[1], h[2], h[3])
		end
		f.auMoved, f.auPlaced = nil, true
	end
	if NS.DialogueFrame then NS.DialogueFrame:ResetPosition() end   -- #454: the NPC dialogue is one of them
	if NS.Windows and NS.Windows.Avoid then NS.Windows:Avoid() end
end

---The shell of every window of the addon (#187, UI-3): hidden at once (#192), movable, the 12-unit window shape with
---ring and shadow, the 52-unit title bar (round logo, the window's name in Orbitron, a mono subtitle, a status chip
---shown with :SetStatus, the close box), Esc (#174), the window scale (#182), a redraw when the settings change (#192),
---the position kept per character. The title bar rises W.BAR_ABOVE units above the frame, so the contents start
---W.TOP units from the frame's top as before.
---opts: name (the global name, needed for Esc and for the saved position), onClose (what the close box does; default:
---hide; Esc always hides, so a window that must do more on Esc does it in OnHide), refresh (the window's redraw, called
---when the settings change while it is open), noEscape, point ({ point, x, y } on UIParent).
---@param parent? table
---@param width number
---@param height number
---@param title? string key of the title
---@param opts? { name?: string, onClose?: fun(), refresh?: fun(), noEscape?: boolean, point?: table }
---@return table frame with .title, .subtitle, .closeBox, .titleBar, .chrome, :SetStatus(text, tone)
function W.Window(parent, width, height, title, opts)
	opts = opts or {}
	local f = CreateFrame("Frame", opts.name, parent or UIParent)
	f:Hide()   -- #192: hidden before anything else can fail, so a broken build never leaves a frame that blocks clicks
	f.auName = opts.name
	f.auTopExtra = W.BAR_ABOVE   -- Windows.lua counts the title bar above the frame when the narrator steps aside
	f:SetSize(width, height)
	local pt = opts.point or { "CENTER", 0, 0 }
	f.auHomePoint = { pt[1], pt[2], pt[3] }
	f:SetPoint(pt[1], pt[2], pt[3])
	f:SetMovable(true)
	f:EnableMouse(true)
	f:SetClampedToScreen(true)
	if f.SetClampRectInsets then f:SetClampRectInsets(0, 0, W.BAR_ABOVE, 0) end   -- the title bar too stays on the screen (#383)
	f:RegisterForDrag("LeftButton")

	-- the window's shape: fill, ring and shadow from the top of the title bar to the frame's bottom
	f.chrome = Theme.Panel(f, { radius = 12, fill = "bg", border = "border", shadow = true })
	for _, key in ipairs({ "fill", "ring" }) do
		local t = f.chrome[key]
		t:ClearAllPoints()
		t:SetPoint("TOPLEFT", f, "TOPLEFT", 0, W.BAR_ABOVE)
		t:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", 0, 0)
	end
	if f.chrome.shadow then
		f.chrome.shadow:ClearAllPoints()
		f.chrome.shadow:SetPoint("TOPLEFT", f, "TOPLEFT", -24, W.BAR_ABOVE + 16)
		f.chrome.shadow:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", 24, -32)
	end

	local close = opts.onClose or function() f:Hide() end
	local bar = W.TitleBar(f, { onClose = function() close() end })
	bar:SetPoint("TOPLEFT", f, "TOPLEFT", 0, W.BAR_ABOVE)
	bar:SetPoint("TOPRIGHT", f, "TOPRIGHT", 0, W.BAR_ABOVE)
	f.titleBar = bar
	f.chrome.band = bar
	f.title, f.subtitle, f.closeBox = bar.title, bar.subtitle, bar.close
	f.title:SetWidth(math.max(width - 140, 40))
	f.subtitle:SetText(NS.name .. "  " .. NS.version)
	W.Tooltip(f.closeBox, function() return NS:L("win_close_tip") end)
	---A short state in the title bar (a Badge left of the close box): text "" or nil hides it.
	---@param text? string
	---@param tone? string accent | ok | warn | err | neutral
	function f:SetStatus(text, tone) self.titleBar:SetStatus(text, tone) end

	-- moved by the frame or by its title bar; the place is kept for this character
	local function Dragged()
		f:StopMovingOrSizing()
		f.auMoved = true
		W.SaveWindow(f)
		if NS.Windows and NS.Windows.Avoid then NS.Windows:Avoid() end
	end
	f:SetScript("OnDragStart", function(self) self:StartMoving() end)
	f:SetScript("OnDragStop", Dragged)
	bar:EnableMouse(true)
	bar:RegisterForDrag("LeftButton")
	bar:SetScript("OnDragStart", function() f:StartMoving() end)
	bar:SetScript("OnDragStop", Dragged)
	bar:SetScript("OnMouseDown", function() if NS.Windows and NS.Windows.Raise then NS.Windows:Raise(f) end end)

	f.titleKey = title
	if opts.name and not opts.noEscape then W.CloseOnEscape(opts.name) end
	f.auRefresh = opts.refresh
	f:HookScript("OnShow", function(self)
		W.ApplyScale(self)
		if self.titleKey then self.title:SetText(NS:L(self.titleKey)) end
		-- the first time it opens in a session: the place this character left it in
		if not self.auPlaced then
			self.auPlaced = true
			local list = Positions()
			local saved = list and self.auName and list[self.auName]
			if W.IsPosition(saved) then
				W.RestorePosition(self, saved, { pt[1], pt[1], pt[2], pt[3] })
				self.auMoved = true
			end
		end
		W.Adopt(self)
	end)
	f:HookScript("OnHide", function() W.HideTip() end)
	table.insert(W.windows, f)
	W.ListenToSettings()
	return f
end
