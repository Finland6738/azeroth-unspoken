-- Azeroth Unspoken: the DataTable (UI-AC2, docs/specs/ui-style.md section 6.7): a header on surface-2 outside the list, columns that
-- sort (the sorted one in accent-text with an arrow, not a colour only), rows from a pool of its own that the wheel and a thin bar
-- scroll. The client's ScrollBox and FauxScrollFrame are not used any more: the table behaves the same on every client.
-- Adapted from Azeroth Accord (`AzerothAccord/UI/Widgets/DataTable.lua`), same owner, GPL-3.0 (ADR 0064), without its nested rows,
-- its member card and its set of columns that changes. This addon's own: a table keeps its place when it is redrawn (#371).
-- * Rows: a table makes as many as fit in its height and one more set only when it gets taller; :SetData, a sort and a scroll
--   fill the rows that exist and create no region.
-- * Sort: ascending first, then descending; rows without a value (nil or "") go last both ways, ties keep the order given. With
--   opts.memory the choice is remembered for this character (AzerothUnspokenCharacterDB.ui.tableSort[memory]).
-- columns: { { id, title (translated), width? (fixed, the gap included), flex? (its share of what is left), align? "LEFT" | "RIGHT",
--   sortable? (default true), mono? (a number: the mono font in accent-text), text = function(data) -> string,
--   token? = function(data) -> token, value? = function(data) -> sort key (default: the text), hidden?, drop? (a number: in a table
--   too narrow for every column the one with the highest goes first, and the row's tooltip still says it) } }
-- opts: rowHeight (36; 32 for a table without buttons), memory (the name its sort is remembered under), sort = { id, descending }
--   (the first order), emptyIcon, emptyAction = { text(), onClick() } (the next step of an empty table), onRowClick(data, row),
--   rowSetup(row) (a row is made), rowUpdate(row, data) (a row is filled), tip(data, cut) -> tooltip content (`cut`: the whole texts
--   of the cells that do not fit; by default those), selected(data) -> bool (the chosen row), flexLeast (the least width of a flexible
--   column before a column with `drop` goes; 160). A fixed width grows with the text of the main window (ui.textSize).
-- Methods: :SetData(list, fromTop), :SortBy(id, descending), :GetSort(), :SetOffset(n), :Refresh(), :Layout() (a column changed),
--   :SetTitles({ [id] = text }), :SetMemory(key, sort) (another list in the same table), :SetEmptyText(text), :VisibleRows(), :GetData(), :Capacity().
-- Lua 5.1; ordinary frames. Not tried in the game client.
local ADDON, NS = ...
local W, Theme = NS.Widgets, NS.Theme
local floor, max, min, ceil = math.floor, math.max, math.min, math.ceil

W.TABLE_GAP = 16    -- between the text of a cell and the next column: a long text never touches the date beside it
W.TABLE_EDGE = 12   -- before the first column
W.TABLE_HEAD = 32

local function TextOf(col, data)
	local v = col.text(data)
	return v == nil and "" or tostring(v)
end

-- the key a row sorts by: numbers before words, words without case; nil (no value) goes last
local function KeyOf(col, data)
	local v
	if col.value then v = col.value(data) else v = TextOf(col, data) end
	if type(v) == "string" then
		if v == "" then return nil end
		return NS.Lower(v)
	end
	if v ~= v then return nil end   -- NaN would break table.sort
	return v
end

---A stable order of `list` by value(item): see the rules of the sort above. Returns a new list.
---@param list table[]
---@param value fun(item: any): any
---@param descending? boolean
---@return table[]
function W.Sorted(list, value, descending)
	local order = {}
	for i, d in ipairs(list) do order[i] = { d = d, i = i, k = value(d) } end
	table.sort(order, function(a, b)
		if a.k == b.k then return a.i < b.i end
		if a.k == nil or b.k == nil then return b.k == nil end
		local less
		if type(a.k) ~= type(b.k) then less = type(a.k) == "number" else less = a.k < b.k end
		if descending then return not less end
		return less
	end)
	local out = {}
	for i, o in ipairs(order) do out[i] = o.d end
	return out
end

-- the remembered orders of this character
local Memory = {}
W.SortMemory = Memory
local function Sorts()
	local ui = NS.cdb and NS.cdb.ui
	return type(ui) == "table" and type(ui.tableSort) == "table" and ui.tableSort or nil
end
---@return string? id
---@return boolean? descending
function Memory.Get(key)
	local s = key and Sorts() and Sorts()[key]
	if type(s) == "table" and type(s.id) == "string" then return s.id, s.desc == true end
end
function Memory.Set(key, id, descending)
	if key and Sorts() then Sorts()[key] = { id = id, desc = descending == true } end
end

function W.DataTable(parent, columns, opts)
	opts = opts or {}
	local rowH, gap = opts.rowHeight or 36, W.TABLE_GAP
	local t = CreateFrame("Frame", nil, parent)
	t.columns, t.data, t.sorted, t.rows, t.offset, t.rowH = columns, {}, {}, {}, 0, rowH

	t.head = CreateFrame("Frame", nil, t)
	t.head:SetHeight(W.TABLE_HEAD)
	t.head:SetPoint("TOPLEFT", t, "TOPLEFT", 0, 0)
	t.head:SetPoint("TOPRIGHT", t, "TOPRIGHT", 0, 0)
	t.head.fill = Theme.Slice(t.head, "rr_fill_8", "surface-2", "BACKGROUND")
	t.head.fill:SetAllPoints(t.head)
	t.list = CreateFrame("Frame", nil, t)
	t.list:SetPoint("TOPLEFT", t.head, "BOTTOMLEFT", 0, -2)
	t.list:SetPoint("BOTTOMRIGHT", t, "BOTTOMRIGHT", 0, 0)
	t.list:EnableMouseWheel(true)
	t.list:SetScript("OnMouseWheel", function(_, delta) t:SetOffset(t.offset - delta * 3) end)
	-- the lane of the bar is always kept: a table that starts to scroll does not move its columns, and no button goes under it
	t.bar = W.ScrollBar(t.list, function() return #t.sorted, t:Capacity(), t.offset end, function(offset) t:SetOffset(offset) end)
	t.bar:SetPoint("TOPRIGHT", t.list, "TOPRIGHT", 0, -2)
	t.bar:SetPoint("BOTTOMRIGHT", t.list, "BOTTOMRIGHT", 0, 2)

	-- an empty table helps: the picture of its page, a sentence, the next step
	t.empty = W.Text(t.list, "BodyLarge", "text-2", "CENTER")
	if opts.emptyIcon then t.emptyIcon = W.Icon(t.list, opts.emptyIcon, 32, "text-3", "ARTWORK") end
	if opts.emptyAction then
		t.emptyButton = W.Button(t.list, { kind = "tonal", onClick = opts.emptyAction.onClick })
	end
	local function PaintEmpty()
		local shown = #t.sorted == 0 and (t.empty:GetText() or "") ~= ""
		t.empty:SetShown(shown)
		if t.emptyIcon then t.emptyIcon:SetShown(shown) end
		if t.emptyButton then t.emptyButton:SetShown(shown) end
		if not shown then return end
		local width = min(max((t.list:GetWidth() or 0) - 64, 100), 520)
		t.empty:SetWidth(width)
		local y = 32
		if t.emptyIcon then
			t.emptyIcon:ClearAllPoints()
			t.emptyIcon:SetPoint("TOP", t.list, "TOP", 0, -y)
			y = y + 32 + 12
		end
		t.empty:ClearAllPoints()
		t.empty:SetPoint("TOP", t.list, "TOP", 0, -y)
		if t.emptyButton then
			t.emptyButton:SetText(opts.emptyAction.text())
			t.emptyButton:ClearAllPoints()
			t.emptyButton:SetPoint("TOP", t.list, "TOP", 0, -(y + ceil(t.empty:GetStringHeight() or 16) + 16))
		end
	end

	-- the place of every column: the fixed ones keep their width, the flexible ones share what is left
	local function Places()
		local room = max((t:GetWidth() or 0) - W.SCROLL_LANE - W.TABLE_EDGE, 100)
		local grow = Theme.TextScaleOf(t)
		local fixed, flex
		for _, c in ipairs(columns) do c.dropped = nil end
		while true do
			fixed, flex = 0, 0
			local least, last = 0, nil
			for _, c in ipairs(columns) do
				if not c.hidden and not c.dropped then
					if c.width then fixed = fixed + (c.natural and c.width or floor(c.width * grow)) else
						flex = flex + (c.flex or 1)
						least = least + floor((opts.flexLeast or 160) * grow)
					end
					if c.drop and (not last or c.drop > last.drop) then last = c end
				end
			end
			if not last or fixed + least <= room then break end
			last.dropped = true
		end
		local free, x, pos = max(room - fixed, 0), W.TABLE_EDGE, {}
		for i, c in ipairs(columns) do
			local w = (c.hidden or c.dropped) and 0 or c.width and (c.natural and c.width or floor(c.width * grow)) or floor(free * (c.flex or 1) / flex)
			pos[i] = { x = x, w = w }
			x = x + w
		end
		t.pos = pos
	end

	local function PlaceCells(r)
		for i, c in ipairs(columns) do
			local fs, p = r.cells[i], t.pos[i]
			fs:ClearAllPoints()
			fs:SetWidth(max(p.w - gap, 1))
			fs:SetPoint("LEFT", r, "LEFT", p.x, 0)
			fs:SetShown(not (c.hidden or c.dropped))
		end
	end

	---The whole texts of the cells of a row that do not fit in their column.
	local function Cut(r)
		local out = {}
		for i, c in ipairs(columns) do
			if not c.hidden and not c.dropped and W.IsCut(r.cells[i]) then out[#out + 1] = r.cells[i]:GetText() end
		end
		return out
	end
	t.CutTexts = Cut

	local function NewRow(i)
		local r = CreateFrame("Button", nil, t.list)
		r:SetHeight(rowH)
		r:SetPoint("TOPLEFT", t.list, "TOPLEFT", 0, -(i - 1) * rowH)
		r:SetPoint("TOPRIGHT", t.list, "TOPRIGHT", -W.SCROLL_LANE, -(i - 1) * rowH)
		r.selection = W.Selection(r)
		W.RowHover(r)
		r.line = W.Divider(r, "border-subtle", "BORDER")
		r.line:SetPoint("BOTTOMLEFT", r, "BOTTOMLEFT", 0, 0)
		r.line:SetPoint("BOTTOMRIGHT", r, "BOTTOMRIGHT", 0, 0)
		r.cells = {}
		for ci, c in ipairs(columns) do
			local fs = W.Text(r, c.mono and "Mono" or "Body", c.mono and "accent-text" or "text-1", c.align)
			if fs.SetWordWrap then fs:SetWordWrap(false) end
			if fs.SetMaxLines then fs:SetMaxLines(1) end
			r.cells[ci] = fs
		end
		W.Tooltip(r, function(self)
			if not self.data then return nil end
			local cut = Cut(self)
			if opts.tip then return opts.tip(self.data, cut) end
			return #cut > 0 and cut or nil
		end)
		r:SetScript("OnClick", function(self) if opts.onRowClick and self.data then opts.onRowClick(self.data, self) end end)
		if opts.rowSetup then opts.rowSetup(r) end
		r:Hide()
		return r
	end

	-- a set of rows as tall as the table: the pool grows only with the height of the table, and a refresh of one that has its rows makes
	-- no region
	local function Grow()
		for i = #t.rows + 1, min(floor((t.list:GetHeight() or 0) / rowH), 100) do
			t.rows[i] = NewRow(i)
			if t.pos then PlaceCells(t.rows[i]) end
		end
	end

	-- the header: one button for each column, its words where the cells' are, the arrow after them
	t.heads = {}
	for i, c in ipairs(columns) do
		local b = CreateFrame("Button", nil, t.head)
		b:SetHeight(W.TABLE_HEAD)
		b.col = c
		b.label = W.Text(b, "label-medium", "text-3", c.align)
		if b.label.SetWordWrap then b.label:SetWordWrap(false) end
		b.arrow = W.Icon(b, "arrow_upward", 14, "accent-text", "ARTWORK")
		b.arrow:Hide()
		function b:GetText() return self.label:GetText() end
		if c.sortable ~= false then
			b.over = W.StateLayer(b, "text-1", { fade = false, shape = 4 })
			W.TrackState(b, function(self) W.SetState(self.over, W.StateOf(self)) end)
			b:SetScript("OnClick", function()
				t:SortBy(c.id)
				Memory.Set(opts.memory, t.sortId, t.sortDesc)
			end)
		end
		t.heads[i] = b
	end
	local function PlaceHead(b, p)
		local right = b.col.align == "RIGHT"
		b:SetShown(not (b.col.hidden or b.col.dropped))
		b:ClearAllPoints()
		b:SetPoint("LEFT", t.head, "LEFT", p.x - 6, 0)
		b:SetWidth(max(p.w - gap + 12, 1))
		b.label:ClearAllPoints()
		b.arrow:ClearAllPoints()
		b.label:SetWidth(0)
		local room = max(p.w - gap - 16, 1)   -- the arrow always has its place
		local w = min(ceil(b.label:GetStringWidth() or 0), room)
		b.label:SetWidth(w)
		if right then
			b.label:SetPoint("RIGHT", b, "RIGHT", -6, 0)
			b.arrow:SetPoint("RIGHT", b.label, "LEFT", -2, 0)
		else
			b.label:SetPoint("LEFT", b, "LEFT", 6, 0)
			b.arrow:SetPoint("LEFT", b.label, "RIGHT", 2, 0)
		end
	end

	function t:Layout()
		self.laidWidth = self:GetWidth()
		Places()
		for i, b in ipairs(self.heads) do PlaceHead(b, self.pos[i]) end
		for _, r in ipairs(self.rows) do PlaceCells(r) end
	end

	---How many rows the list shows at once: a table that got shorter (a smaller window) keeps its other rows hidden.
	function t:Capacity() return min(#self.rows, max(floor((self.list:GetHeight() or 0) / rowH), 0)) end

	local function ColumnOf(id)
		for _, c in ipairs(columns) do if c.id == id then return c end end
	end
	local function Order()
		local col = t.sortId and ColumnOf(t.sortId)
		if col then
			t.sorted = W.Sorted(t.data, function(d) return KeyOf(col, d) end, t.sortDesc)
		else
			t.sorted = t.data
		end
		for _, b in ipairs(t.heads) do
			local on = col ~= nil and b.col == col
			Theme.Text(b.label, on and "accent-text" or "text-3")
			b.arrow:SetShown(on)
			if on then b.arrow:SetIcon(t.sortDesc and "arrow_downward" or "arrow_upward") end
		end
	end

	---Sorts by a column; without `descending`, ascending, and the other way round when it is the sorted one already.
	function t:SortBy(id, descending)
		local col = ColumnOf(id)
		if not col or col.sortable == false then return false end
		if descending == nil then descending = self.sortId == id and not self.sortDesc end
		self.sortId, self.sortDesc = id, descending and true or false
		Order()
		self.offset = 0
		self:Refresh()
		return true
	end
	function t:GetSort() return self.sortId, self.sortDesc end
	function t:GetData() return self.sorted end

	---The rows. The table stays where the player left it (#371: something that changes in the background never throws them back to
	---the top), unless `fromTop`: another list (a filter, another page).
	function t:SetData(list, fromTop)
		self.data = list or {}
		Order()
		if fromTop then self.offset = 0 end
		self:Refresh()
	end

	function t:SetOffset(n)
		self.offset = n
		self:Refresh()
	end

	function t:Refresh()
		if not self.pos or self.laidWidth ~= self:GetWidth() then self:Layout() end
		Grow()
		local cap = self:Capacity()
		self.offset = min(max(self.offset, 0), max(#self.sorted - cap, 0))
		for i, r in ipairs(self.rows) do
			local data = i <= cap and self.sorted[self.offset + i] or nil
			r.data = data
			if data then
				local on = opts.selected ~= nil and opts.selected(data) == true
				r.selection:SetShown(on)
				W.SetStateColor(r.hover, on and "on-secondary-container" or "text-1")
				for ci, c in ipairs(columns) do
					local fs = r.cells[ci]
					if not c.hidden and not c.dropped then
						fs:SetText(TextOf(c, data))
						Theme.Text(fs, c.token and c.token(data) or (c.mono and "accent-text" or "text-1"))
					end
				end
				if opts.rowUpdate then opts.rowUpdate(r, data) end
				if on or r.onSelection then
					Theme.OnSelection(r, on)
					r.onSelection = on
				end
				r:Show()
			else
				r:Hide()
			end
		end
		PaintEmpty()
		self.bar:Paint()
	end

	function t:VisibleRows()
		local out = {}
		for _, r in ipairs(self.rows) do if r:IsShown() then out[#out + 1] = r end end
		return out
	end
	function t:SetEmptyText(text)
		self.empty:SetText(text or "")
		PaintEmpty()
	end
	function t:SetTitles(list)
		for i, c in ipairs(columns) do
			if list[c.id] then
				c.title = list[c.id]
				self.heads[i].label:SetText(NS.Upper(c.title))
			end
		end
		self:Layout()
	end

	t:SetScript("OnSizeChanged", function(self) self:Refresh() end)
	for i, c in ipairs(columns) do t.heads[i].label:SetText(NS.Upper(c.title or "")) end
	---The name this table's order is remembered under, and its first order: a table that shows another list (a section of the journal)
	---takes the order this character gave to that one. The rows go back to the top.
	function t:SetMemory(key, sort)
		opts.memory, opts.sort = key, sort
		local id, desc = Memory.Get(key)
		if not (id and ColumnOf(id)) then id, desc = nil, nil end
		if not id and sort then id, desc = sort[1], sort[2] end
		self.sortId, self.sortDesc, self.offset = id, desc == true, 0
		Order()
	end
	t:SetMemory(opts.memory, opts.sort)
	return t
end
