-- Azeroth Unspoken: the first-run guide (GDD §12.1, #188, #178, #181).
-- Optional: "Skip" (and the close box, and Esc) is always there and leaves the defaults, which are the safe values.
-- It reopens with /au wizard. Pages:
--   1 welcome and language (a live sample of the narrator) · 2 preset · 3 intensity · 4 style · 5 modules
--   6 Total RP 3 (only when it is installed) · 7 what may reach chat and a test of the narrator
--   8 every key and what it opens, with the key bound to it now, and where the settings are (#489)
-- The pages are built once, the first time they are shown, and every text is set again on each render, so a change of
-- language is followed everywhere. UI-AC2: the widgets of Azeroth Accord's kit: the step indicator is a row of numbered W.Tabs
-- under the title bar (it navigates; the status badge says "step n of N" in words), the language a W.ChoiceList, the other
-- answers W.ChoiceCards: a radio mark for a choice of one, a switch for what is on or off (#493). Every text is a Theme font
-- with a token (no W.Adopt). The defaults the guide states are read from Config.defaults, never written twice.
-- It opens after PLAYER_ENTERING_WORLD, outside combat. A consent (automatic sending, reading others' Total RP 3)
-- is asked in a dialog over the guide, never by a second click (Core/Consent.lua); Esc cancels the question and the guide stays (#452). The shell is W.Window (#187), like
-- every other window; Esc does what Skip does (#174). The text of a consent is in the 12-unit font (#182).
-- Every page lays its blocks out top-down (#179): each block sits under the one above it, measured with
-- GetStringHeight() (a card with Card:Fit()), and the window grows when a page needs more than HEIGHT. Buttons are as
-- wide as their label, between a minimum and a maximum, with the whole text in the tooltip when it is cut (#180).
local ADDON, NS = ...
local W = NS.Widgets
local Wizard = NS:RegisterModule("wizard")
NS.Wizard = Wizard

local frame, pageFrames, step = nil, {}, 1
local syncing = false   -- the step indicator follows the page: its own change must not go back to the page
local MODULE_ORDER = { "personal", "world", "npc", "memory", "relations", "storyArcs" }
local Theme = NS.Theme
local WIDTH, HEIGHT = 520, 500
local CONTENT_TOP, CONTENT_BOTTOM = 100, 64    -- the title band with the step indicator under it, and the footer around the page
local INNER = WIDTH - 40                    -- 20 units of margin on each side
local MAX_STEPS = 8                         -- the tabs of the step indicator (one per page)
local OPEN_DELAY = 3                        -- seconds after PLAYER_ENTERING_WORLD
local RETRY = 5                             -- seconds before asking again while in combat

local pages = {}

local function Defaults() return NS.Config.defaults end

local function Words(on) return NS:L(on and "on" or "off") end

-- the looks of a page's texts: a Theme font and a token (Theme.NewText: the theme recolours it without /reload)
local STYLE = {
	body = { "Body", "text-1" },          -- 13 units: the text of a consent is never smaller than 12 (#182)
	small = { "Small", "text-2" },        -- 12 units
	label = { "Eyebrow", "accent-text" },
	title = { "H1", "text-1" },
	number = { "MonoMedium", "accent-text" },
}

-- text of a page: a style, a width, set again on every render; Flow gives it its place
local function Text(parent, y, style, width)
	local st = STYLE[style or "body"]
	local fs = Theme.NewText(parent, st[1], st[2])
	fs:SetPoint("TOPLEFT", 20, y)
	fs:SetWidth(width or INNER)
	fs:SetJustifyH("LEFT")
	fs:SetJustifyV("TOP")
	fs.auText = true
	return fs
end

-- the heading of a page
local function Head(parent, key)
	local h = Text(parent, -2, "title")
	return function() h:SetText(NS:L(key)) end
end

local START = 30        -- where the blocks of a page start, under the heading
local GAP = 8           -- the space under a block when the row does not say otherwise
local BOTTOM_MARGIN = 10

-- the height of a block: a card fits its description, a text is measured, anything else keeps its size
local function Measure(r)
	if r.auCard then return r:Fit(r.minHeight) end
	if r.auText then return math.ceil(r:GetStringHeight() or 0) end
	return r:GetHeight()
end

---#179: lays the rows of a page out top-down from `y`; every row sits under the one above, as tall as its tallest
---block (the cards of a row become equally tall). A row is a list of blocks, side by side from x = 20 with `sep` units
---between them (8), `gap` units under the row (GAP), and `dy` (a block's offset down, for a value next to a button).
---@param rows table[]
---@param y? number
---@return number bottom where the next block would start
local function Flow(rows, y)
	y = y or START
	for _, row in ipairs(rows) do
		local x, h = 20, 0
		for i, r in ipairs(row) do
			r:ClearAllPoints()
			r:SetPoint("TOPLEFT", row.x and row.x[i] or x, -(y + (row.dy and row.dy[i] or 0)))
			h = math.max(h, Measure(r))
			x = (row.x and row.x[i] or x) + r:GetWidth() + (row.sep or 8)
		end
		for _, r in ipairs(row) do if r.auCard then r:SetHeight(h) end end
		y = y + h + (row.gap or GAP)
	end
	return y
end

---The defaults the guide states, from Config.defaults: one line, so the guide cannot disagree with the addon.
---@return string
function Wizard:DefaultsLine()
	local d = Defaults()
	return NS:L("wiz_defaults", d.intensity, d.pacing.globalCooldownSeconds, d.chat.pendingSeconds,
		NS:L("chatmode_" .. d.chat.mode .. "_short"), Words(d.ui.showButton), Words(d.interlocutor.trp3Others),
		Words(d.relations.proximity), Words(d.relations.sharePlayers))
end

-- "default" next to the option that is the default
local function Tag(isDefault) return isDefault and NS:L("wiz_default_tag") or nil end

-- 1: welcome and language
pages[1] = { title = "wiz_step_language", build = function(p)
	local head = Head(p, "wiz_step_language")
	local intro = Text(p, -30)
	-- a live sample of the narrator: the voice, then a line, before any setting
	local box = CreateFrame("Frame", nil, p)
	box:SetSize(INNER, 52)
	-- the sample is the narrator's own look (UI-4): the same Panel surface, the accent bar and the text in the voice's
	-- colour token, on the window as it is (the box over the game world is as opaque as the setting says)
	box.parts = NS.Theme.Panel(box, { radius = 12, fill = "bg", border = "border-strong" })
	local bar = box:CreateTexture(nil, "ARTWORK")
	bar:SetWidth(3)
	bar:SetPoint("TOPLEFT", 0, -12)
	bar:SetPoint("BOTTOMLEFT", 0, 12)
	NS.Theme.Fill(bar, NS.Theme.VOICE_TOKENS.narrator)
	local mark = W.Icon(box, NS.Assets.VOICE_ICONS.narrator, 16, NS.Theme.VOICE_TOKENS.narrator, "ARTWORK", true)
	local voice = NS.Theme.NewText(box, "BodyMedium", NS.Theme.VOICE_TOKENS.narrator)
	voice:SetPoint("TOPLEFT", 34, -8)
	mark:SetPoint("RIGHT", voice, "LEFT", -4, 0)
	local sample = NS.Theme.NewText(box, "Body", NS.Theme.VOICE_TOKENS.narrator)
	sample:SetPoint("TOPLEFT", voice, "BOTTOMLEFT", -20, -4)
	sample:SetWidth(INNER - 28)
	sample:SetJustifyH("LEFT")
	local label = Text(p, -134, "label")
	-- the language: one row for each, the chosen one with a dot and a raised background (a ChoiceList)
	local listSync = false
	local list = W.ChoiceList(p, { rows = math.max(2, math.min(#NS.Packs:Languages(), 5)), width = INNER,
		onSelect = function(code)
			if listSync then return end
			NS.db.locale = code
			-- ADR 0063 §7: the folder of the new language loads at once (its interface with it), so the next step is in
			-- that language; a reload only frees the previous one, offered at the end
			NS.Packs:OnLanguageChanged()
			Wizard:Render()
		end })
	p.languages = list
	local note = Text(p, -222, "small")
	return function()
		head()
		intro:SetText(NS:L("wiz_welcome_text"))
		voice:SetText(NS:L("voice_narrator"))
		local name = NS:PlayerName()   -- #281: as the setting `names.player` names the character
		sample:SetText(NS:L("wiz_sample", type(name) == "string" and name ~= "" and name or NS:L("wiz_sample_name")))
		label:SetText(NS:L("wiz_language_label"))
		local choices = {}
		for _, code in ipairs(NS.Packs:Languages()) do table.insert(choices, { id = code, text = NS.Packs:LanguageName(code) }) end
		listSync = true
		list:SetChoices(choices)
		list:Select(NS:Lang())
		listSync = false
		note:SetText(NS:L("wiz_language_help"))
		-- the sample box grows with a sample that takes a second line
		local boxH = math.max(52, 8 + math.ceil(voice:GetStringHeight() or 14) + 4 + math.ceil(sample:GetStringHeight() or 14) + 10)
		box:SetHeight(boxH)
		return Flow({ { intro, gap = 12 }, { box, gap = 12 }, { label, gap = 6 }, { list, gap = 8 }, { note } })
	end
end }

-- 2: preset
pages[2] = { title = "wiz_step_preset", build = function(p)
	local head = Head(p, "wiz_step_preset")
	local intro = Text(p, -30, "small")
	local cards = {}
	for _, name in ipairs(NS.Config.PRESET_ORDER) do
		local c = W.ChoiceCard(p, { width = INNER, height = 52, onClick = function()
			NS.Config:ApplyPreset(name)
			Wizard:Render()
		end })
		c.minHeight = 52
		cards[name] = c
	end
	return function()
		head()
		intro:SetText(NS:L("wiz_preset_help"))
		local rows = { { intro, gap = 10 } }
		for _, name in ipairs(NS.Config.PRESET_ORDER) do
			local c = cards[name]
			c:SetCard(NS:L("preset_" .. name), NS:L("preset_" .. name .. "_help"), NS.db.preset == name,
				Tag(Defaults().preset == name))
			table.insert(rows, { c, gap = 6 })
		end
		return Flow(rows)
	end
end }

-- 3: intensity
pages[3] = { title = "wiz_step_intensity", build = function(p)
	local head = Head(p, "wiz_step_intensity")
	local intro = Text(p, -30)
	local function Step(delta)
		NS.db.intensity = math.max(0, math.min(100, NS.db.intensity + delta))
		Wizard:Render()
	end
	local minus = W.IconButton(p, { icon = "remove", onClick = function() Step(-10) end })
	local value = Text(p, -88, "number", 60)
	value:SetJustifyH("CENTER")
	local plus = W.IconButton(p, { icon = "add", onClick = function() Step(10) end })
	local example = Text(p, -130)
	return function()
		head()
		intro:SetText(NS:L("wiz_intensity_help"))
		value:SetText(tostring(NS.db.intensity))
		local i = NS.db.intensity
		local band = (i == 0 and 0) or (i <= 20 and 1) or (i <= 40 and 2) or (i <= 60 and 3) or (i <= 80 and 4) or 5
		example:SetText(NS:L("intensity_band_" .. band)
			.. (i == Defaults().intensity and ("\n\n" .. NS:L("wiz_suggested")) or ""))
		return Flow({ { intro, gap = 14 }, { minus, value, plus, x = { 20, 56, 120 }, dy = { 0, 8, 0 }, gap = 16 },
			{ example } })
	end
end }

-- 4: style
pages[4] = { title = "wiz_step_depth", build = function(p)
	local head = Head(p, "wiz_step_depth")
	local intro = Text(p, -30, "small")
	local cards = {}
	for _, depth in ipairs({ "natural", "literary", "elevated" }) do
		local c = W.ChoiceCard(p, { width = INNER, height = 70, onClick = function()
			NS.db.proseDepth = depth
			Wizard:Render()
		end })
		c.minHeight = 70
		cards[depth] = c
	end
	return function()
		head()
		intro:SetText(NS:L("wiz_depth_help"))
		local rows = { { intro, gap = 10 } }
		for _, depth in ipairs({ "natural", "literary", "elevated" }) do
			cards[depth]:SetCard(NS:L("depth_" .. depth), NS:L("depth_" .. depth .. "_example"), NS.db.proseDepth == depth,
				Tag(Defaults().proseDepth == depth))
			table.insert(rows, { cards[depth], gap = 6 })
		end
		return Flow(rows)
	end
end }

-- 5: modules (the state is also written in words)
pages[5] = { title = "wiz_step_modules", build = function(p)
	local head = Head(p, "wiz_step_modules")
	local intro = Text(p, -30, "small")
	local cards, byRow = {}, {}
	for i, module in ipairs(MODULE_ORDER) do
		local c = W.ChoiceCard(p, { width = (INNER - 8) / 2, height = 44, onClick = function()
			NS.db.modules[module] = not NS.db.modules[module]
			NS.db.preset = "custom"
			Wizard:Render()
		end, toggle = true })
		c.minHeight = 44
		cards[module] = c
		local r = math.floor((i - 1) / 2) + 1
		byRow[r] = byRow[r] or {}
		table.insert(byRow[r], c)
	end
	return function()
		head()
		intro:SetText(NS:L("wiz_modules_help"))
		for module, c in pairs(cards) do
			c:SetCard(NS:L("module_" .. module), Words(NS.db.modules[module]), NS.db.modules[module])
		end
		local rows = { { intro, gap = 10 } }
		for _, row in ipairs(byRow) do
			row.gap = 6
			table.insert(rows, row)
		end
		return Flow(rows)
	end
end }

-- 6: Total RP 3 (skipped when it is not installed)
pages[6] = { title = "wiz_step_trp3", skip = function()
	return not (NS.TotalRP3 and NS.TotalRP3:IsPresent())
end, build = function(p)
	local head = Head(p, "wiz_step_trp3")
	local intro = Text(p, -30)
	local name = W.ChoiceCard(p, { width = INNER, height = 62, onClick = function()
		NS.db.modules.totalRP3 = not NS.db.modules.totalRP3
		Wizard:Render()
	end, toggle = true })
	name.minHeight = 62
	-- reading the profiles of OTHERS is a consent: off by default, on only through the confirmation dialog (#178)
	local others = W.ChoiceCard(p, { width = INNER, height = 112, onClick = function()
		local r = NS.Interlocutor:ChangeTRP3Consent()
		if r == "wait" then NS:Print(NS:L("consent_wait")) end
		Wizard:Render()
	end, font = "Body", toggle = true })
	others.minHeight = 112
	NS.Consent:OnChange(function() if Wizard:IsOpen() then Wizard:Render() end end)
	return function()
		head()
		intro:SetText(NS:L("wiz_trp3_help"))
		name:SetCard(NS:L("opt_rpname"), Words(NS.db.modules.totalRP3), NS.db.modules.totalRP3)
		local on = NS.db.interlocutor.trp3Others
		local state = Words(on)
		if on and not NS.db.modules.totalRP3 then
			state = NS:L("consent_on_needs", NS:L("opt_rpname"))
		elseif not on then
			local q = NS.Consent:State("trp3others")
			if q == "reading" then state = NS:L("consent_off_reading") elseif q == "ready" then state = NS:L("consent_off_ready") end
		end
		others:SetCard(NS:L("opt_trp3_others"), state .. ". " .. NS:L("wiz_trp3_others_help"), on)
		return Flow({ { intro, gap = 12 }, { name, gap = 10 }, { others } })
	end
end }

-- 7: what may reach chat, and a test of the narrator
pages[7] = { title = "wiz_step_chat", build = function(p)
	local head = Head(p, "wiz_step_chat")
	local intro = Text(p, -26, "body")
	local cards = {}
	for _, mode in ipairs(NS.Gateway.MODES) do
		-- what reaches chat is read in the 12-unit font; automatic sending has the longest text (#182)
		local c = W.ChoiceCard(p, { width = INNER, height = mode == "AUTO_ONLY_IF_ALLOWED" and 74 or 50, onClick = function()
			-- automatic sending is not chosen with one click: a dialog shows the whole warning first
			if mode == "AUTO_ONLY_IF_ALLOWED" then
				if NS.Gateway:SelectAuto() == "wait" then NS:Print(NS:L("consent_wait")) end
			else
				NS.Gateway:SetMode(mode)
			end
			Wizard:Render()
		end, font = "Body" })
		c.minHeight = mode == "AUTO_ONLY_IF_ALLOWED" and 74 or 50
		cards[mode] = c
	end
	NS.Consent:OnChange(function() if Wizard:IsOpen() then Wizard:Render() end end)
	local test = W.Button(p, { height = W.HEIGHT.small, onClick = function() NS.Narrator:ShowTest() end })
	local hint = Text(p, 0, "small", 240)
	return function()
		head()
		intro:SetText(NS:L("wiz_chat_help"))
		local rows = { { intro, gap = 10 } }
		for _, mode in ipairs(NS.Gateway.MODES) do
			local c = cards[mode]
			local isAuto = mode == "AUTO_ONLY_IF_ALLOWED"
			local chosen = isAuto and NS.Gateway:IsAutoActive() or (not isAuto and NS.Gateway:GetMode() == mode)
			local sub = NS:L("wiz_mode_" .. mode)
			if isAuto and not chosen then
				local q = NS.Consent:State("auto")
				if q == "reading" then sub = sub .. " " .. NS:L("consent_off_reading")
				elseif q == "ready" then sub = sub .. " " .. NS:L("consent_off_ready") end
			end
			c:SetCard(NS:L("chatmode_" .. mode .. "_short"), sub, chosen, Tag(Defaults().chat.mode == mode))
			table.insert(rows, { c, gap = 4 })
		end
		test:SetText(NS:L("wiz_test"))
		hint:SetWidth(INNER - test:GetWidth() - 12)
		hint:SetText(NS:L("wiz_test_hint"))
		rows[#rows].gap = 10
		table.insert(rows, { test, hint, sep = 12 })
		return Flow(rows)
	end
end }

-- 8: every key and what it opens (#489), with the key bound to it now; then the commands and the defaults. Each one has the icon it has in
-- the rest of the addon; `keys`: its bindings (Bindings.xml)
local TOUR = {
	{ id = "speak", icon = "ink_pen", keys = { "SPEAK" } },
	{ id = "proposal", icon = "edit", keys = { "REROLL", "EDIT", "DISCARD", "CHANNEL" } },
	{ id = "pause", icon = "pause", keys = { "PAUSE" } },
	{ id = "history", icon = "history", keys = { "HISTORY" } },
	{ id = "npc", icon = "forum", keys = { "NPC", "ANSWER1", "ANSWER2", "ANSWER3", "ANSWER4", "ANSWER5" } },
	{ id = "wheel", icon = "mood", keys = { "WHEEL", "WHEEL_NEXT" } },
	{ id = "journal", icon = "history_edu", keys = { "JOURNAL" } },
	{ id = "relations", icon = "handshake", keys = { "RELATIONS" } },
	{ id = "soul", icon = "psychology", keys = { "SOUL" } },
	{ id = "settings", icon = "settings", keys = { "SETTINGS" } },
	{ id = "bard", icon = "music_note", keys = {} },   -- no key: it speaks by itself
}
Wizard.TOUR = TOUR

-- the keys bound to a part of the addon, as the client writes them; "" without one
local function KeysOf(part)
	local out = {}
	for _, name in ipairs(part.keys) do
		local key = NS.Compat.SafeCall("GetBindingKey", "AZEROTHUNSPOKEN_" .. name)
		if type(key) == "string" and key ~= "" then
			out[#out + 1] = tostring(NS.Compat.SafeCall("GetBindingText", key) or key)
		end
	end
	return table.concat(out, ", ")
end

pages[8] = { title = "wiz_step_keys", build = function(p)
	local head = Head(p, "wiz_step_keys")
	local intro = Text(p, -30)
	local cells, half = {}, (INNER - 16) / 2
	for i, part in ipairs(TOUR) do
		local c = CreateFrame("Frame", nil, p)
		c:SetSize(half, 48)
		c.icon = W.Icon(c, part.icon, 20, "accent-text", "ARTWORK")
		c.icon:SetPoint("TOPLEFT", c, "TOPLEFT", 0, 0)
		c.name = W.Text(c, "BodyMedium", "text-1")
		c.name:SetPoint("TOPLEFT", c, "TOPLEFT", 28, -1)
		c.name:SetWidth(half - 28)
		c.sub = W.Text(c, "Small", "text-2")
		c.sub:SetPoint("TOPLEFT", c.name, "BOTTOMLEFT", 0, -2)
		c.sub:SetWidth(half - 28)
		cells[i] = c
	end
	p.cells = cells
	local where = Text(p, -140, "small")
	local defaults = Text(p, -214, "small")
	local bind = W.Button(p, { height = W.HEIGHT.small, compact = true, icon = "keyboard", onClick = function() Wizard:OpenKeyBindings() end })
	local options = W.Button(p, { height = W.HEIGHT.small, compact = true, icon = "settings", onClick = function() if NS.OpenSettings then NS.OpenSettings() end end })
	return function()
		head()
		intro:SetText(NS:L("wiz_keys_intro"))
		local rows = { { intro, gap = 12 } }
		for i, c in ipairs(cells) do
			local part = TOUR[i]
			local key = KeysOf(part)
			c.name:SetText(NS:L("wiz_tour_" .. part.id) .. (key ~= "" and "   " .. W.Hex("accent-text") .. key .. "|r" or ""))
			c.sub:SetText(NS:L("wiz_tour_" .. part.id .. "_text"))
			c:SetHeight(1 + math.ceil(c.name:GetStringHeight() or 14) + 2 + math.ceil(c.sub:GetStringHeight() or 12))
			local row = math.floor((i - 1) / 2) + 2
			rows[row] = rows[row] or { sep = 16, gap = 8 }
			table.insert(rows[row], c)
		end
		where:SetText(NS:L("wiz_where"))
		defaults:SetText(Wizard:DefaultsLine())
		bind:SetText(NS:L("wiz_open_bindings"))
		options:SetText(NS:L("wiz_open_settings"))
		rows[#rows].gap = 12
		table.insert(rows, { where, gap = 6 })
		table.insert(rows, { defaults, gap = 12 })
		table.insert(rows, { bind, options, sep = 8 })
		return Flow(rows)
	end
end }

---Opens the client's key bindings, when the client lets an addon do it; otherwise says where they are.
---@return boolean opened
function Wizard:OpenKeyBindings()
	local open, id = NS.Compat.Resolve("Settings.OpenToCategory"), NS.Compat.Resolve("Settings.KEYBINDINGS_CATEGORY_ID")
	local opened = type(open) == "function" and id ~= nil and pcall(open, id) or false
	if not opened then NS:Print(NS:L("wiz_bindings_where")) end
	return opened
end

---------------------------------------------------------------------------
-- Structure
---------------------------------------------------------------------------
local function Visible(i)
	local page = pages[i]
	return page and not (page.skip and page.skip())
end

local function Neighbour(from, dir)
	local i = from + dir
	while pages[i] and not Visible(i) do i = i + dir end
	return pages[i] and i or nil
end

function Wizard:NumberOfPages()
	local total = 0
	for i = 1, #pages do if Visible(i) then total = total + 1 end end
	return total
end

function Wizard:Step() return step end

function Wizard:Render()
	if not frame then return end
	for i, f in pairs(pageFrames) do f:SetShown(i == step) end
	local page = pages[step]
	if not pageFrames[step] then
		local f = CreateFrame("Frame", nil, frame.content)
		f:SetAllPoints()
		pageFrames[step] = f
		page.update = page.build(f)
		for i, other in pairs(pageFrames) do other:SetShown(i == step) end
	end
	local bottom = page.update and page.update()
	-- #179: the window is as tall as the page needs, never less than HEIGHT
	local needed = (type(bottom) == "number" and bottom or 0) + BOTTOM_MARGIN + CONTENT_TOP + CONTENT_BOTTOM
	frame:SetHeight(math.max(HEIGHT, math.ceil(needed)))
	W.ApplyScale(frame)   -- a taller page: still whole on the screen (#383)
	local total, number = self:NumberOfPages(), 0
	for i = 1, step do if Visible(i) then number = number + 1 end end
	frame.title:SetText(NS:L("wiz_title"))
	frame:SetStatus(NS:L("wiz_step", number, total), "accent")
	-- the step indicator: one numbered tab for each page the guide shows; "step n of N" in the status badge says it in words too. A
	-- click on a tab goes to that page (the answers are all independent).
	local n = 0
	syncing = true
	for i = 1, MAX_STEPS do
		local shown = Visible(i)
		if shown then
			n = n + 1
			frame.steps:SetTabText(i, tostring(n))
		end
		frame.steps:SetTabShown(i, shown)
	end
	frame.steps:Select(step)
	syncing = false
	frame.skip:SetText(NS:L("wiz_skip"))
	frame.back:SetText(NS:L("wiz_back"))
	frame.back:SetShown(Neighbour(step, -1) ~= nil)
	frame.next:SetText(Neighbour(step, 1) and NS:L("wiz_next") or NS:L("wiz_finish"))
end

function Wizard:Next()
	local n = Neighbour(step, 1)
	if n then step = n; self:Render() else self:Finish() end
end

function Wizard:Back()
	local n = Neighbour(step, -1)
	if n then step = n; self:Render() end
end

---Goes to a page of the guide (a click on a tab of the step indicator); a page the guide skips is not a destination.
---@param page number
---@return boolean moved
function Wizard:GoTo(page)
	if not frame or not Visible(page) or page == step then return false end
	NS.Consent:LeavePage(frame)
	step = page
	self:Render()
	return true
end

-- the end of the guide, once per opening: the choices made so far stay, the rest stays at its default
local ending = false
local function Ended()
	NS.db.ui.wizardDone = true
	if NS.Narrator then NS.Narrator:ApplySettings() end
	NS:Print(NS:L("wiz_done"))
	if NS.Packs:NeedsReload() then NS.Packs:OfferReload() end
end

---Skip, the close box, Esc and Finish all end here.
function Wizard:Finish()
	ending = true
	if frame then frame:Hide() end
	ending = false
	Ended()
end

local function Build()
	-- the shell (#187): hidden at once (#192), title band, close box, Esc (#174), scale (#182). The close box is Skip.
	frame = W.Window(UIParent, WIDTH, HEIGHT, "wiz_title", { name = "AzerothUnspokenWizard", point = { "CENTER", 0, 40 },
		onClose = function() Wizard:Finish() end, refresh = function() Wizard:Render() end })

	-- title bar: the name, "step n of N" in its status badge, the close box; the step indicator under it
	frame.count = frame.titleBar.status.label
	frame.close = frame.closeBox
	W.Tooltip(frame.close, function() return NS:L("wiz_skip_tip") end)
	frame.steps = W.Tabs(frame, {}, function(i) if not syncing then Wizard:GoTo(i) end end)
	frame.steps:SetPoint("TOPLEFT", frame, "TOPLEFT", 20, -(W.TOP - 4))
	frame.steps:SetWidth(INNER)
	for i = 1, MAX_STEPS do
		frame.steps:AddTab(i, tostring(i))
		W.Tooltip(frame.steps.buttons[i], function() return pages[i] and NS:L(pages[i].title) or "" end)
	end
	local rule = W.Divider(frame, "border")
	rule:SetPoint("BOTTOMLEFT", 1, 60)
	rule:SetPoint("BOTTOMRIGHT", -1, 60)

	frame.content = CreateFrame("Frame", nil, frame)
	frame.content:SetPoint("TOPLEFT", 0, -CONTENT_TOP)
	frame.content:SetPoint("BOTTOMRIGHT", 0, CONTENT_BOTTOM)

	frame.skip = W.Button(frame, { kind = "text", onClick = function() Wizard:Finish() end, tip = function() return NS:L("wiz_skip_tip") end })
	frame.skip:SetPoint("BOTTOMLEFT", 8, 12)
	frame.next = W.Button(frame, { kind = "filled", width = 96, onClick = function() Wizard:Next() end })
	frame.next:SetPoint("BOTTOMRIGHT", -16, 12)
	frame.back = W.Button(frame, { kind = "outlined", onClick = function() Wizard:Back() end })
	frame.back:SetPoint("RIGHT", frame.next, "LEFT", -8, 0)

	-- the keyboard: Esc is Skip (the defaults stay); every other key goes on to the game. Enter too (#367): it opens
	-- the chat, and as a shortcut for Next a few presses closed the guide unread. The Next button advances.
	-- A fight leaves the guide open on its step (#379; W.EscapeKey says what Esc does during it): hiding it would mark it
	-- as done, unread.
	W.EscapeKey(frame, function() Wizard:Finish() end)
	-- however it is closed, a closed guide counts as skipped: it does not come back at every login. Esc hides it through
	-- UISpecialFrames (#174), and then ends it as Skip does. A guide hidden with the whole interface (Alt+Z, a
	-- cinematic) is still shown: it does not end.
	frame:SetScript("OnHide", function(self)
		if self:IsShown() then return end
		NS.db.ui.wizardDone = true
		if not ending then Ended() end
	end)
	NS.Windows:Register(frame)   -- #181: DIALOG, raised on a click, the narrator steps aside for its test line
end

---@return boolean opened
function Wizard:Open()
	if not frame then
		local ok, err = pcall(Build)
		if not ok then
			frame = nil
			NS.Diagnostics:Error("wizard", tostring(err))
			return false
		end
	end
	NS.Consent:LeavePage(frame)
	step = 1
	frame:Show()
	self:Render()
	return true
end

function Wizard:IsOpen()
	return frame ~= nil and frame:IsShown()
end

---@return table? frame
function Wizard:GetFrame() return frame end

-- First run: after the game has finished loading (PLAYER_ENTERING_WORLD), and never in combat or over a loading screen:
-- it asks again a few seconds later until the player is free.
local function TryOpen()
	if NS.db.ui.wizardDone or Wizard:IsOpen() then return end
	local busy = NS.Compat.SafeCall(InCombatLockdown)
	if busy then
		C_Timer.After(RETRY, TryOpen)
		return
	end
	Wizard:Open()
end
Wizard.TryOpen = TryOpen

function Wizard:OnInit()
	if NS.db.ui.wizardDone then return end
	local waiter = CreateFrame("Frame")
	waiter:RegisterEvent("PLAYER_ENTERING_WORLD")
	waiter:SetScript("OnEvent", function(self)
		self:UnregisterAllEvents()
		C_Timer.After(OPEN_DELAY, TryOpen)
	end)
end
