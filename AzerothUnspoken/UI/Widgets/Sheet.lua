-- Azeroth Unspoken: the Sheet, a page of text read in its own order (a story, an open song: UI-AC2, docs/specs/ui-style.md section
-- 6.7), and the "Sort by" menu of a list without columns. Lua 5.1; ordinary frames. Not tried in the game client.
-- The idea is Azeroth Accord's (`AzerothAccord/UI/Widgets/Sheet.lua`, same owner, GPL-3.0); its lines have one height and hold tables,
-- these wrap, scroll by points and may have buttons at their right.
local ADDON, NS = ...
local W, Theme = NS.Widgets, NS.Theme
local max, ceil = math.max, math.ceil

-- how a line is drawn: font, colour, the room over it
W.SHEET_LINES = {
	title = { "title-large", "text-1", 4 },
	heading = { "title-small", "accent-text", 16 },
	body = { "body-large", "text-1", 4 },
	note = { "body-small", "text-2", 8 },
	row = { "body-medium", "text-1", 0 },
}

---A scrolling page of lines. A line is { text, kind? (W.SHEET_LINES, "row"), indent? (points), right? (a short text at the right, in the
---mono font: a date), actions? = { { label, kind?, icon?, tip?, disabled?, fn() } } (buttons at the right) }. The frames are kept and used
---again: a page that is drawn again makes none, unless it is longer than every page before it.
---opts: onAction(action). `:SetLines(list, fromTop)`, `:Lines()` (the line frames that show: `.text`, `.buttons`), `.area`.
---@param parent table
---@param opts? table
---@return table sheet
function W.Sheet(parent, opts)
	opts = opts or {}
	local s = CreateFrame("Frame", nil, parent)
	s.area = W.ScrollArea(s)
	s.area:SetAllPoints(s)
	s.pool, s.data = {}, {}

	local function NewButton(line)
		local b
		b = W.Button(line, { height = W.HEIGHT.small, compact = true, onClick = function()
			if b.action and opts.onAction then opts.onAction(b.action) end
		end })
		W.Tooltip(b, function() return b.action and b.action.tip end)
		return b
	end
	local function NewLine()
		local line = CreateFrame("Frame", nil, s.area.body)
		line.text = W.Text(line, "body-medium", "text-1")
		line.text:SetJustifyV("TOP")
		if line.text.SetWordWrap then line.text:SetWordWrap(true) end
		line.right = W.Text(line, "Mono", "accent-text", "RIGHT")
		line.rule = W.Divider(line, "border-subtle", "BORDER")
		line.rule:SetPoint("BOTTOMLEFT", line, "BOTTOMLEFT", 0, 0)
		line.rule:SetPoint("BOTTOMRIGHT", line, "BOTTOMRIGHT", 0, 0)
		line.buttons = {}
		return line
	end

	local function Draw()
		local width = max((s:GetWidth() or 0) - W.SCROLL_LANE - 8, 100)
		local y = 0
		for i, item in ipairs(s.data) do
			local line = s.pool[i] or NewLine()
			s.pool[i] = line
			line.item = item
			local look = W.SHEET_LINES[item.kind or "row"]
			-- the buttons from the right margin, the date before them, the words in what is left
			local x, tall = 4, 0
			local n = item.actions and #item.actions or 0
			for k = max(n, #line.buttons), 1, -1 do
				local a = item.actions and item.actions[k]
				local b = line.buttons[k]
				if a and not b then b = NewButton(line); line.buttons[k] = b end
				if b then b:SetShown(a ~= nil) end
				if a then
					b.action = a
					b:SetKind(a.kind or "tonal")
					b:SetText(a.label)
					b:SetEnabled(not a.disabled)
					b:ClearAllPoints()
					b:SetPoint("RIGHT", line, "RIGHT", -x, 0)
					x, tall = x + b:GetWidth() + 8, W.HEIGHT.small + 4
				end
			end
			line.right:SetText(item.right or "")
			line.right:ClearAllPoints()
			line.right:SetPoint("RIGHT", line, "RIGHT", -x, 0)
			if item.right then x = x + ceil(line.right:GetStringWidth() or 0) + W.TABLE_GAP end
			local left = item.indent or 0
			line.text:SetFontObject(Theme.FontFor(line, look[1]))
			Theme.Text(line.text, look[2])
			line.text:SetWidth(max(width - left - x - (n > 0 and W.TABLE_GAP or 0), 80))
			line.text:SetText(item.text or "")
			local h = max(ceil(line.text:GetStringHeight() or 14), 8)
			local row = (item.kind or "row") == "row"
			line:SetHeight(max(h + (row and 12 or 4), tall))
			line.text:ClearAllPoints()
			if row then line.text:SetPoint("LEFT", line, "LEFT", left, 0) else line.text:SetPoint("TOPLEFT", line, "TOPLEFT", left, -2) end
			line.rule:SetShown(n > 0)
			y = y + (i > 1 and look[3] or 0)
			line:ClearAllPoints()
			line:SetPoint("TOPLEFT", s.area.body, "TOPLEFT", 0, -y)
			line:SetWidth(width)
			line:Show()
			y = y + line:GetHeight()
		end
		for i = #s.data + 1, #s.pool do s.pool[i]:Hide() end
		s.area:SetContentHeight(y + 8)
	end

	---@param list table[]
	---@param fromTop? boolean another page: read it from its beginning
	function s:SetLines(list, fromTop)
		self.data = list or {}
		Draw()
		if fromTop then self.area:SetOffset(0) end
	end
	function s:Lines()
		local out = {}
		for i = 1, #self.data do out[i] = self.pool[i] end
		return out
	end
	s:SetScript("OnSizeChanged", Draw)
	return s
end

---The order of a list without columns: a button that says it and opens a menu; a second click on the chosen one turns it round.
---opts: label ("Sort by: %s", translated), items = { { id, text } }, memory (as the DataTable's), onChange(id, descending).
---`:Get()` -> id, descending; `:Choose(id)`. No list of this addon needs it today.
---@param parent table
---@param opts table
---@return table button
function W.SortMenu(parent, opts)
	local b = W.Button(parent, { kind = "outlined", height = W.HEIGHT.small, icon = "arrow_upward" })
	local id, desc = W.SortMemory.Get(opts.memory)
	local function TextOf(which)
		for _, item in ipairs(opts.items) do if item.id == which then return item.text end end
	end
	if not (id and TextOf(id)) then id, desc = opts.items[1].id, false end
	local function Paint()
		b.icon:SetIcon(desc and "arrow_downward" or "arrow_upward")
		b:SetText(opts.label:format(TextOf(id)))
	end
	function b:Get() return id, desc end
	function b:Choose(which)
		if not TextOf(which) then return false end
		id, desc = which, which == id and not desc
		W.SortMemory.Set(opts.memory, id, desc)
		Paint()
		if opts.onChange then opts.onChange(id, desc) end
		return true
	end
	b:SetScript("OnClick", function(self)
		local items = {}
		for i, item in ipairs(opts.items) do
			items[i] = { text = item.text, checked = item.id == id, onClick = function() self:Choose(item.id) end }
		end
		W.Menu.Show(self, items)
	end)
	Paint()
	return b
end
