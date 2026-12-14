-- Azeroth Unspoken: the addon's own tooltip (UI-AC2): one frame for the whole addon, in one form: surface-3, radius 8, an edge, a
-- soft shadow, 12 points of padding, at most 280 wide. Of several lines the first is the title (medium weight); a line of a kind
-- (ok, warn, err) has the icon of the kind before it, so the meaning is never told by colour alone. GameTooltip is kept for the
-- game's items only, and the addon shows none today.
-- Adapted from Azeroth Accord (`AzerothAccord/UI/Widgets/Tooltip.lua`), same owner, GPL-3.0 (ADR 0064). Accord had a plain and a
-- rich form until its issue #391 (owner, 2026-12-02); this is the one that replaced them. Lua 5.1; not tried in the game client.
local ADDON, NS = ...
local W, Theme, Motion, Assets = NS.Widgets, NS.Theme, NS.Motion, NS.Assets
local max, min, ceil = math.max, math.min, math.ceil

W.TIP_WIDTH = 280   -- the widest line of the tooltip before it wraps
local PAD, TITLE_GAP, LINE_GAP, OFFSET = 12, 6, 4, 6

local tip
local function TipFrame()
	if tip then return tip end
	tip = CreateFrame("Frame", nil, UIParent)
	tip:Hide()
	tip:SetFrameStrata("TOOLTIP")
	tip:SetClampedToScreen(true)
	tip:EnableMouse(false)   -- it never takes a click: the pointer goes through to what is under it
	tip.parts = Theme.Panel(tip, { radius = "small", fill = "surface-3", border = "border-strong", shadow = true, shadowAlpha = 0.4 })
	tip.lines = {}
	return tip
end

local function Line(i)
	local fs = tip.lines[i]
	if not fs then
		fs = W.Text(tip, "Body", "text-1")
		if fs.SetWordWrap then fs:SetWordWrap(true) end
		tip.lines[i] = fs
	end
	return fs
end

local ANCHORS = { TOP = { "BOTTOM", "TOP", 0, OFFSET }, BOTTOM = { "TOP", "BOTTOM", 0, -OFFSET },
	RIGHT = { "LEFT", "RIGHT", OFFSET, 0 }, LEFT = { "RIGHT", "LEFT", -OFFSET, 0 } }

---Shows the addon's tooltip next to `owner`. `content` is a text, or a list { "title", "line", { text, token } ... } (nothing for an
---empty one). It has the scale of its owner, so its words are as large as the ones it explains.
---@param owner table
---@param content? string|table
---@param anchor? "TOP"|"BOTTOM"|"LEFT"|"RIGHT" default TOP
function W.ShowTip(owner, content, anchor)
	local list = type(content) == "table" and content or { content }
	if content == "" or #list == 0 then W.HideTip() return end
	local t = TipFrame()
	t.owner = owner
	local widest = 24
	for i, entry in ipairs(list) do
		local fs = Line(i)
		local text, token = entry, nil
		if type(entry) == "table" then text, token = entry.text or entry[1], entry.token or entry[2] end
		local icon = token and W.TONE_ICONS[token]
		if icon then text = Assets.IconText(icon, 14, Theme.Color(token)) .. " " .. text end
		fs:SetFontObject(Theme.Font((i == 1 and #list > 1) and "BodyMedium" or "Body"))
		Theme.Text(fs, (token and not icon) and token or "text-1")
		fs:SetWidth(W.TIP_WIDTH)
		fs:SetText(text)
		widest = max(widest, min(W.TIP_WIDTH, ceil(fs:GetStringWidth() or W.TIP_WIDTH)))
	end
	local y = PAD
	for i = 1, #list do
		local fs = t.lines[i]
		if i > 1 then y = y + (i == 2 and TITLE_GAP or LINE_GAP) end
		fs:SetWidth(widest)
		fs:ClearAllPoints()
		fs:SetPoint("TOPLEFT", t, "TOPLEFT", PAD, -y)
		fs:Show()
		y = y + ceil(fs:GetStringHeight() or 14)
	end
	for i = #list + 1, #t.lines do t.lines[i]:Hide() end
	t:SetSize(widest + 2 * PAD, y + PAD)
	W.ScaleLike(t, owner)
	local a = ANCHORS[anchor or "TOP"]
	t:ClearAllPoints()
	t:SetPoint(a[1], owner, a[2], a[3], a[4])
	Motion.FadeIn(t, Motion.FAST)
end

function W.HideTip()
	if tip and tip:IsShown() then tip:Hide() end
end

---The text the tooltip shows now, its lines one under the other, "" when it is hidden (for the tests).
---@return string
function W.TipText()
	if not tip or not tip:IsShown() then return "" end
	local out = {}
	for _, fs in ipairs(tip.lines) do if fs:IsShown() then out[#out + 1] = fs:GetText() or "" end end
	return table.concat(out, "\n")
end

---The content of the tooltip of `frame` now (its source may be a function), or nil.
---@param frame table
---@return string|table|nil
function W.TipOf(frame)
	local t = frame.auTip
	if type(t) == "function" then t = t(frame) end
	if t == "" or (type(t) == "table" and #t == 0) then return nil end
	return t
end

---A tooltip on `frame`: a text, a list of lines or a function that returns one (empty: no tooltip). Calling it again changes
---it; the frame's own OnEnter and OnLeave are kept (hooks). A text field shows it also while it has the keyboard (#502).
---@param frame table
---@param content string|table|fun(frame: table): string|table|nil
---@param anchor? string
function W.Tooltip(frame, content, anchor)
	frame.auTip, frame.auTipAnchor = content, anchor
	if frame.auTipHooked then return end
	frame.auTipHooked = true
	frame:HookScript("OnEnter", function(self) W.ShowTip(self, W.TipOf(self), self.auTipAnchor) end)
	frame:HookScript("OnLeave", function() W.HideTip() end)
	frame:HookScript("OnHide", function(self) if tip and tip.owner == self then W.HideTip() end end)
end
