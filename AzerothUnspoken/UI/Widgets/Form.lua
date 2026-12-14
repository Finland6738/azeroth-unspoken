-- Azeroth Unspoken: the form kit (UI-AC3, docs/specs/ui-style.md section 6.10): what lets a page of the main window follow its width
-- and the size of its text. W.Grid puts cards in columns that fill the page, W.Form lays the rows of a card out (the label beside
-- its control, or over it when the two do not fit), W.Options is a choice of one that is a segmented button while there is room
-- and a menu when there is not.
-- The grid is Azeroth Accord's (View.Grid of `AzerothAccord/UI/Settings.lua`), same owner, GPL-3.0 (ADR 0064); the rest is this
-- addon's. Nothing here makes a frame while it lays out, so a window can be resized by hand without leaving anything behind.
-- Ordinary unprotected frames; texts come in already translated. Lua 5.1. Not tried in the game client.
local ADDON, NS = ...
local W = NS.Widgets
local max, min, ceil, floor = math.max, math.min, math.ceil, math.floor

-- --- Grid ------------------------------------------------------------------------------------------------------------------

W.GRID = { gap = 16, least = 420, most = 3 }

---How many columns of cards a page `width` points wide has: three from 1292, two from 856, one under that.
---@param width number
---@param most? integer
---@return integer columns
---@return number columnWidth
function W.Columns(width, most)
	local G = W.GRID
	local n = max(1, min(most or G.most, floor((width + G.gap) / (G.least + G.gap))))
	return n, floor((width - (n - 1) * G.gap) / n)
end

---Puts the cards that show in columns that fill `width`, each one in the shortest column, in order. A card has `:Layout(width)`, which
---gives it its width and its height. Returns the height the columns take.
---@param host table
---@param cards table[]
---@param width number
---@param most? integer
---@return number height
function W.Grid(host, cards, width, most)
	local shown = {}
	for _, card in ipairs(cards) do if card:IsShown() then shown[#shown + 1] = card end end
	local n, w = W.Columns(width, min(most or W.GRID.most, max(#shown, 1)))
	local ends = {}
	for i = 1, n do ends[i] = 0 end
	for _, card in ipairs(shown) do
		local col = 1
		for i = 2, n do if ends[i] < ends[col] then col = i end end
		card:Layout(w)
		card:ClearAllPoints()
		card:SetPoint("TOPLEFT", host, "TOPLEFT", (col - 1) * (w + W.GRID.gap), -ends[col])
		ends[col] = ends[col] + card:GetHeight() + W.GRID.gap
	end
	local tall = 0
	for i = 1, n do tall = max(tall, ends[i] - W.GRID.gap) end
	return tall
end

-- --- Form ------------------------------------------------------------------------------------------------------------------

W.FORM = { row = 32, gap = 4, label = 12, share = 0.5 }   -- a control, between two rows, after a label, the labels' most

local function Natural(fs)
	local w = fs.GetUnboundedStringWidth and fs:GetUnboundedStringWidth() or fs:GetStringWidth()
	return ceil(w or 0)
end

---The height of a text `width` wide; a client that does not measure a hidden text gets a guess that never hides a line.
---@param fs table
---@param width number
---@return number
function W.TextHeight(fs, width)
	fs:SetWidth(width)
	local h = fs:GetStringHeight()
	if type(h) ~= "number" or h <= 0 then h = 16 * ceil(#(fs:GetText() or "") * 7 / width) end
	return ceil(h)
end

---Rows inside a card (or any frame with `.pad` and `.top`). A row is one of:
---  { label = fs, control = frame, want = number | function(), least = number?, resize = fn(width)?, tail = fs?, tailWidth = n? }
---    a label and its control: side by side when both fit, else one over the other. `want` is the width the control asks for, `least`
---    the least it can take (default: `want`), `resize` gives it another width; `tail`: the value in words at its right;
---    `line`: the control is a line of text, level with its label;
---  { text = fs }: a paragraph as wide as the card, hidden while it is empty;
---  { items = { frames } }: buttons or chips, left to right and then on another line;
---  { layout = fn(x, y, width) -> height }: anything else.
---A control without a label goes under the one before it when `under` is set, as far from the edge as that one.
---Every row may have `shown` (a function: no, and it takes no room) and `gap` (the room over it). `:Add(row)` returns the row.
---`card:Layout(width)` is made here: it places the rows and fits the card.
---@param card table
---@return table form with .rows
function W.Form(card)
	local F = W.FORM
	local form = { rows = {}, card = card }
	function form:Add(row)
		self.rows[#self.rows + 1] = row
		return row
	end
	local function Shown(row)
		local on = row.shown == nil or row.shown() and true or false
		if row.text then on = on and (row.text:GetText() or "") ~= "" end
		for _, f in ipairs({ row.label or false, row.control or false, row.tail or false, row.text or false }) do
			if f then f:SetShown(on) end
		end
		if row.frames then for _, f in ipairs(row.frames) do f:SetShown(on) end end
		return on
	end
	local function Want(row) return type(row.want) == "function" and row.want() or row.want or row.control:GetWidth() or 0 end

	function form:Layout(width)
		local pad = card.pad or W.CARD_PAD
		local inner = max(width - 2 * pad, 40)
		local y = card.top or W.CARD_TOP
		-- the column of the labels: as wide as the longest one that leaves half of the card to the controls
		local most, column = floor(inner * F.share), 0
		local rows = {}
		for _, row in ipairs(self.rows) do
			if Shown(row) then
				rows[#rows + 1] = row
				if row.label then
					row.natural = Natural(row.label) + F.label
					if row.natural <= most then column = max(column, row.natural) end
				end
			end
		end
		local indent = 0   -- where the control before starts: 0, or the column of the labels
		for i, row in ipairs(rows) do
			y = y + (i > 1 and (row.gap or F.gap) or 0)
			if row.control then
				local tail = row.tail and (row.tailWidth or 64) + 8 or 0
				local want = Want(row)
				local least = min(row.least or want, want)
				local beside = row.label ~= nil and row.natural <= column and column + least + tail <= inner
				local x, room = pad, inner
				if row.under then x, room = pad + indent, inner - indent end
				if row.label then
					row.label:ClearAllPoints()
					if beside then
						row.label:SetWidth(column - F.label)
						local h = W.TextHeight(row.label, column - F.label)
						row.label:SetPoint("TOPLEFT", card, "TOPLEFT", pad, -(y + max(floor((F.row - h) / 2), 0)))
						x, room = pad + column, inner - column
					else
						local h = W.TextHeight(row.label, inner)
						row.label:SetPoint("TOPLEFT", card, "TOPLEFT", pad, -(y + 4))
						y = y + 4 + h + 4
					end
				end
				indent = x - pad
				if row.resize then row.resize(max(least, min(want, room - tail))) end
				row.control:ClearAllPoints()
				local drop = row.line and max(floor((F.row - (row.control:GetStringHeight() or 14)) / 2), 0) or 0
				row.control:SetPoint("TOPLEFT", card, "TOPLEFT", x, -(y + drop))
				if row.tail then
					row.tail:ClearAllPoints()
					row.tail:SetWidth(row.tailWidth or 64)
					row.tail:SetPoint("LEFT", row.control, "RIGHT", 8, 0)
				end
				if row.after then row.after(x, y, room) end
				y = y + max(row.control:GetHeight() or F.row, F.row)
			elseif row.text then
				local h = W.TextHeight(row.text, inner)
				row.text:ClearAllPoints()
				row.text:SetPoint("TOPLEFT", card, "TOPLEFT", pad, -(y + 2))
				y = y + 2 + h + 4
			elseif row.items then
				y = y + W.Flow(card, row.items, inner, pad, y)
			elseif row.layout then
				y = y + row.layout(pad, y, inner)
			end
		end
		return y
	end

	function card:Layout(width)
		self:SetWidth(width)
		self:Fit(form:Layout(width))
	end
	return form
end

-- --- Options -----------------------------------------------------------------------------------------------------------------

---A choice of one among a few words: the segmented button, or a menu where its card is too narrow for all the segments (#492: it never
---goes past the edge, in any language and at any size of the text). items = { { id, text } }. `:Select(id)`, `:Active()`, `:Clear()`,
---`:SetItemText(id, text)`, `:SetItemEnabled(id, on)`, `:Want()` the width of the segments, `:Resize(room)` chooses the form; `.seg`, and
---`.menu` once it was needed. onSelect(id) after a change made by the player.
---@param parent table
---@param items { id: any, text: string }[]
---@param onSelect fun(id: any)
---@param opts? { tip?: fun(): string }
---@return table options
function W.Options(parent, items, onSelect, opts)
	opts = opts or {}
	local o = CreateFrame("Frame", nil, parent)
	o:SetSize(100, W.HEIGHT.small)
	local quiet = false
	o.seg = W.Segmented(o, items, function(id) if not quiet then onSelect(id) end end)
	o.seg:SetPoint("LEFT", o, "LEFT", 0, 0)
	if opts.tip then for _, b in pairs(o.seg.buttons) do W.Tooltip(b, opts.tip) end end
	local off = {}
	local function FillMenu()
		if not o.menu then return end
		local list = {}
		for i, item in ipairs(items) do list[i] = { id = item.id, text = o.seg.buttons[item.id]:GetText(), disabled = off[item.id] } end
		o.menu:SetChoices(list)
		o.menu:Select(o.seg:Active())
	end
	function o:Select(id)
		quiet = true
		local ok = self.seg:Select(id)
		quiet = false
		FillMenu()
		return ok
	end
	function o:Active() return self.seg:Active() end
	function o:Clear()
		self.seg:Clear()
		FillMenu()
	end
	function o:SetItemText(id, text) self.seg:SetItemText(id, text) end
	function o:SetItemEnabled(id, on)
		off[id] = not on or nil
		self.seg:SetItemEnabled(id, on)
		FillMenu()
	end
	function o:Want()
		self.seg:Layout()   -- the same words take another width at another size of the text
		return self.seg:GetWidth()
	end
	function o:Resize(room)
		local want = self:Want()
		local asMenu = want > room
		if asMenu and not self.menu then
			self.menu = W.Select(self, { width = room, tip = opts.tip, onSelect = function(id) onSelect(id) end })
			self.menu:SetPoint("LEFT", self, "LEFT", 0, 0)
			FillMenu()
		end
		if self.menu then
			self.menu:SetShown(asMenu)
			self.menu:SetWidth(min(room, 280))
		end
		self.seg:SetShown(not asMenu)
		self:SetWidth(asMenu and min(room, 280) or want)
	end
	return o
end

-- --- the foot of a page ------------------------------------------------------------------------------------------------------

---The last line of a page: its buttons at the right, what it counts at the left of them (over them when they leave too little room).
---Places them at the bottom of `host` and returns the height they take, with the room above.
---@param host table
---@param text table a FontString
---@param buttons table[] from the left; the hidden ones take no room
---@param width number
---@return number height
function W.Foot(host, text, buttons, width)
	local x, tall = 0, 0
	for i = #buttons, 1, -1 do
		local b = buttons[i]
		if b:IsShown() then
			b:ClearAllPoints()
			b:SetPoint("BOTTOMRIGHT", host, "BOTTOMRIGHT", -x, 0)
			x, tall = x + b:GetWidth() + 8, max(tall, b:GetHeight())
		end
	end
	local room = width - x - 8
	local over = room < 200
	if over then room = width end
	local h = (text:GetText() or "") ~= "" and W.TextHeight(text, room) or 0
	text:ClearAllPoints()
	if over then
		text:SetPoint("BOTTOMLEFT", host, "BOTTOMLEFT", 0, tall + 8)
		return tall + 8 + h + 12
	end
	tall = max(tall, h)
	text:SetPoint("BOTTOMLEFT", host, "BOTTOMLEFT", 0, floor((tall - h) / 2))
	return tall + 12
end
