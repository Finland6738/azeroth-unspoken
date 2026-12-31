-- Azeroth Unspoken: the Settings (GDD §12.2; UI-AC3, docs/specs/ui-style.md sections 6.10, 7.4 and 7.6): eight pages of the main window and
-- the Info page, and the same pages in one column in the client's own Settings (Game menu > Options > AddOns).
-- A page is a list of cards, each with its icon and title, in columns that fill the page (W.Grid); a card is a form (W.Form): the name of
-- a setting beside its control, or over it where there is no room, so it follows the width of the window and the size of its text.
-- A setting that is on or off is a W.Switch with its state in words (#493), a consent the same switch, which asks first; a choice of two
-- to five short words a W.Options (segments, or a menu in a narrow card), one of more or of longer words a W.Select (#491); a number a
-- W.Slider with its "-" and "+". The reason why something cannot be chosen is written on the page (#458). The options are grouped by what
-- they are about (#492), and those that only a command could reach are here too (#494).
-- * SettingsFrame.PAGES lists the pages, BUILD[id](b) makes one the first time it is opened, with the builder of NewView.
-- * Every change sends the one "settings changed" notice (Config:Changed, #192), which the window, the narrator and the NPC dialogue follow.
-- * Info (UI-7): the credits (Finland, the NEBULA community with its logo), the mixed licence, the fan-made notice and a read-only copy box
--   for Ko-fi, the only link (the game cannot open a web page: click, Ctrl+C). `/au about` opens it.
local ADDON, NS = ...
local W = NS.Widgets
local Theme, Shell = NS.Theme, NS.Shell
local SettingsFrame = NS:RegisterModule("settings")
NS.SettingsFrame = SettingsFrame
local Assets = NS.Assets

-- The links of the Info page, in order; the label of each is the locale key opt_link_<id>. They are data, not text.
-- Owner rule (2026-11-24): the addon carries one link only, Ko-fi; no link to the NEBULA community's site or to the
-- GitHub pages (they stay in the docs). Ko-fi is only here and in the docs: the addon never asks for it anywhere else.
SettingsFrame.LINKS = {
	{ id = "kofi", url = "https://ko-fi.com/finland6738" },
}
SettingsFrame.COMMUNITY = "NEBULA"   -- the name that stands in for the logo when the client cannot load it

SettingsFrame.PAGES = {
	{ id = "general", label = "opt_section_general", icon = "tune" },
	{ id = "appearance", label = "opt_section_look", icon = "palette" },
	{ id = "narrator", label = "opt_section_narrator", icon = "record_voice_over" },
	{ id = "chat", label = "opt_section_chat", icon = "chat" },
	{ id = "npcs", label = "opt_section_npcs", icon = "forum" },
	{ id = "wheel", label = "opt_section_wheel", icon = "mood" },
	{ id = "modules", label = "opt_section_modules", icon = "extension" },
	{ id = "privacy", label = "opt_section_privacy", icon = "privacy_tip" },
}

---The NEBULA community logo of a theme: the dark-theme art (own colours, white word) on Nebula and Accord, the light-theme art (black
---word) on Aurora. Returns the key of Assets.textures. The logo belongs to the community (docs/third-party.md).
---@param themeId? string
---@return string key
function SettingsFrame.LogoKey(themeId)
	local theme = Theme.themes[themeId or Theme.Current()]
	if theme and theme.dark == false then return "nebula_light_256" end
	return "nebula_dark_256"
end

---Puts the logo of a theme on `tex` (a theme entry: it runs now and at every theme change). A client that cannot load the file
---hides the texture and shows `tex.fallback`, the word NEBULA.
---@param tex table
---@param themeId? string
function SettingsFrame.ApplyLogo(tex, themeId)
	local ok, loaded = pcall(tex.SetTexture, tex, Assets.textures[SettingsFrame.LogoKey(themeId)].path)
	local shown = ok and loaded ~= false and not (tex.GetTexture and tex:GetTexture() == nil)
	tex:SetShown(shown)
	if tex.fallback then tex.fallback:SetShown(not shown) end
end

local MODULE_ORDER = { "personal", "world", "npc", "memory", "emotion", "relations", "storyArcs", "publicChat" }
local COOLDOWNS = { 15, 30, 45, 60, 90, 120, 180 }
local WAITS = { 25, 60, 120 }          -- seconds a proposal waits; after the longest, until it is closed (0, #177)
local SPEEDS = { 8, 11, 14, 18, 24 }   -- reading speed, characters a second (#177)
local COMBAT = NS.Config.COMBAT_SETTINGS   -- #185: show, chat frame only, hold until the fight ends, silent
local LITERARY = NS.Config.LITERARY_FREQUENCIES   -- #118: literary forms never, rare, normal
local NAME_STYLES = NS.Config.NAME_STYLES   -- #281: the character's name: first, last, both
local THEMES, FONT_SOURCES, TEXT_SIZES = NS.Config.THEMES, NS.Config.FONT_SOURCES, NS.Config.TEXT_SIZES
local VISIONS = NS.Config.VISIONS   -- UI-AC1 (ADR 0064): colour vision
-- #494: the events whose chance can be set here, in words (ev_<id>); /au chance knows every one
SettingsFrame.EVENTS = { "battle", "attack", "victory", "lowhp", "death", "rez", "heal", "rezother", "buff", "ally_death", "encounter_end",
	"levelup", "quest_progress", "quest_complete", "zone", "subzone_enter", "landmark", "journey", "travel", "rest_enter", "weather_change",
	"dawn", "dusk", "npc_meet", "reputation_change", "pet_mood", "lore_recall", "memory_return", "fishing" }

-- ADR 0063 §7: the languages whose folder is ticked in the AddOns list; the new folder loads at once (after the fight in
-- combat), and a reload, offered by the button beside the menu, only frees the memory of the previous one
local function SetLanguage(code)
	NS.db.locale = code
	NS.Packs:OnLanguageChanged()
end

local function OnOff(v) return v and NS:L("on") or NS:L("off") end
local function Percent(v) return v .. "%" end   -- a slider of a fraction counts in whole percent
local function Seconds(v) return v .. " s" end
local function Plain(v) return tostring(v) end
local function Round(x) return math.floor(x * 100 + 0.5) end   -- 0.55 -> 55

-- the state of a consent in words (#178): "on", "off", and for a question that is open "off, read the warning" or
-- "off, click again to confirm"; `needs` adds the dependency of a consent that is on but does nothing yet
local function ConsentState(id, on, needs)
	if on then return needs and NS:L("consent_on_needs", needs) or OnOff(true) end
	local state = NS.Consent:State(id)
	if state == "reading" then return NS:L("consent_off_reading") end
	if state == "ready" then return NS:L("consent_off_ready") end
	return OnOff(false)
end

---------------------------------------------------------------------------
-- A view: the pages in one place (the main window, the client's Settings), each one made when it is first shown
---------------------------------------------------------------------------
local BUILD = {}                -- page id -> function(b): its cards and rows
SettingsFrame.views = {}

-- what a page is built with: b.Card starts a card, the others add a row to it
local function NewBuilder(view, page)
	local b = { view = view, page = page }
	local body, card, form = page.area.body, nil, nil

	function b.Card(title, icon)
		card = W.Card(body, { icon = icon })
		form = W.Form(card)
		card.titleKey, card.form = title, form
		page.cards[#page.cards + 1] = card
		return card, form
	end
	local function Row(key, row)
		row.key = key
		row.label = not row.bare and W.Text(card, "BodyMedium", "text-1") or nil
		page.rows[#page.rows + 1] = row
		view.rows[key] = row
		return row
	end
	local function Tip(frame, tip)
		if tip then W.Tooltip(frame, function() return NS:L(tip) end) end
	end

	-- a name and a menu. `items()` -> { { id, text, note?, disabled? } } in the language of now, `get()` the value, `set(id)` stores it.
	-- opts: filter (a field to type in, over a long list), beside (a frame at the right of the menu, with the width it takes)
	function b.Choice(key, items, get, set, tip, opts)
		opts = opts or {}
		local row = Row(key, { get = get, items = items })
		row.select = W.Select(card, { width = 220, tip = tip and function() return NS:L(tip) end, filter = opts.filter, onSelect = function(id)
			set(id)
			NS.Config:Changed(key)
		end })
		form:Add({ label = row.label, control = row.select, want = 260, least = 170, resize = function(w) row.select:SetWidth(w) end })
		return row
	end
	-- the items of a list of ids, each one with its words; the value of now is always among them
	function b.Items(list, words, get)
		return function()
			local out, now, known = {}, get and get(), not get
			for i, id in ipairs(list) do
				out[i] = { id = id, text = words(id) }
				known = known or id == now
			end
			if not known then table.insert(out, 1, { id = now, text = words(now) }) end
			return out
		end
	end

	-- an on/off setting: a switch and its state in words next to it. `words(on)`: other words than on and off. `asks`: a consent: the
	-- click asks, the switch stays where it is until the answer (#178).
	function b.Switch(key, get, onClick, tip, opts)
		opts = opts or {}
		local row = Row(key, { get = get })
		local function Change()
			onClick()
			NS.Config:Changed(key)
		end
		row.switch = W.Switch(card, { words = function(on)
			return row.needs and row.needs() or (opts.words or OnOff)(on)
		end, ask = opts.asks and Change or nil, onChange = not opts.asks and Change or nil })
		row.text = row.switch.word
		form:Add({ label = row.label, control = row.switch, want = function() return 52 + math.ceil(row.text:GetStringWidth() or 0) end })
		Tip(row.switch, tip)
		return row
	end

	-- a choice of a few short words: `items` = { { id, text = function } }, `set(id)` stores it
	function b.Segment(key, items, get, set, tip)
		local row = Row(key, { get = get, items = items })
		local list = {}
		for i, it in ipairs(items) do list[i] = { id = it.id, text = it.text() } end
		row.options = W.Options(card, list, function(id)
			set(id)
			NS.Config:Changed(key)
		end, { tip = tip and function() return NS:L(tip) end })
		row.seg = row.options.seg
		form:Add({ label = row.label, control = row.options, want = function() return row.options:Want() end, least = 120,
			resize = function(w) row.options:Resize(w) end })
		return row
	end
	-- the items of b.Segment from a list of ids: their words are the locale keys prefix .. id
	function b.Words(list, prefix)
		local out = {}
		for i, id in ipairs(list) do out[i] = { id = id, text = function() return NS:L(prefix .. id) end } end
		return out
	end

	-- a number: a slider with "-" and "+" (#183) and its value in the mono font, `accent-text`.
	-- `get()` and `set(v)` count in whole units (percent for a fraction); the slider saves at the release or a step.
	function b.Slide(key, min, max, step, get, set, fmt, tip, tailWidth)
		local row = Row(key, { get = get, fmt = fmt })
		row.slider = W.Slider(card, 240, min, max, function(v, final)
			row.text:SetText(fmt(v))
			if final then
				set(v)
				NS.Config:Changed(key)
			end
		end, { step = step, buttons = true })
		-- the wheel scrolls the page: over a slider it must not change a setting by accident
		row.slider:EnableMouseWheel(false)
		row.minus, row.plus = row.slider.minus, row.slider.plus
		row.text = W.Text(card, "Mono", "accent-text")
		Tip(row.slider, tip)
		form:Add({ label = row.label, control = row.slider, want = 260, least = 170, tail = row.text, tailWidth = tailWidth or 56,
			resize = function(w) row.slider:Resize(w) end })
		return row
	end

	-- the buttons that open something or act once: { key, onClick, text()?, tip?, icon =, kind = }
	function b.Actions(list)
		local items = {}
		for i, a in ipairs(list) do
			local row = Row(a[1], { value = a[3], action = true, bare = true })
			row.button = W.Button(card, { height = W.HEIGHT.small, kind = a.kind, icon = a.icon, onClick = function()
				a[2]()
				NS.Config:Changed(a[1])
			end })
			Tip(row.button, a[4])
			items[i] = row.button
		end
		form:Add({ items = items, gap = 10 })
	end

	-- a paragraph: `text()` in the language of now; an empty one takes no room
	function b.Note(key, text, font, token)
		local row = Row(key, { bare = true, status = true, value = text })
		row.text = W.Text(card, font or "body-small", token or "text-2")
		form:Add({ text = row.text })
		return row
	end

	-- a state in words, not a control
	function b.State(key, text)
		local row = Row(key, { status = true, value = text })
		row.text = W.Text(card, "Body", "text-2")
		form:Add({ label = row.label, control = row.text, line = true, least = 120, want = function()
			return math.ceil(row.text.GetUnboundedStringWidth and row.text:GetUnboundedStringWidth() or row.text:GetStringWidth() or 0)
		end, resize = function(w) row.text:SetWidth(w) end })
		return row
	end

	-- a field that acts on Enter and empties itself (`url`: Refresh empties it like a copy box)
	function b.Box(key, tip, onEnter)
		local row = Row(key, { url = "" })
		row.box = W.EditBox(card, { width = 220, tip = function() return NS:L(tip) end, onEnter = function(word)
			row.box:SetText("")
			if word ~= "" then onEnter(word) end
		end })
		form:Add({ label = row.label, control = row.box, want = 260, least = 170, resize = function(w) row.box:SetWidth(w) end })
		return row
	end
	return b
end

-- the words and the values of a row again, from the settings
local function FillRow(r)
	if r.label then r.label:SetText(NS:L(r.key)) end
	if r.box then
		if not r.box:HasFocus() then
			r.box:SetText(r.url)   -- a copy box: always its link
			r.box:SetCursorPosition(0)
		end
	elseif r.action then
		r.button:SetText(r.value and r.value() or NS:L(r.key))
	elseif r.switch then
		r.switch:SetOn(r.get() and true or false, true)
		r.switch:SetEnabled(not (r.needs and r.needs()))
	elseif r.select then
		r.select:SetChoices(r.items())
		r.select:Select(r.get())
	elseif r.status then
		r.text:SetText(r.value())
	elseif r.options then
		for _, it in ipairs(r.items) do r.options:SetItemText(it.id, it.text()) end
		if not r.options:Select(r.get()) then r.options:Clear() end
		if r.after then r.after(r) end
	elseif r.slider then
		local v = r.get()
		r.slider:SetQuiet(v)
		r.text:SetText(r.fmt(v))
	elseif r.button then
		r.button:SetText(r.value())
	end
end

---@param parent table
---@return table view with .rows (every row of the pages made so far, by the key of its label) and .pages
local function NewView(parent)
	local view = { rows = {}, pages = {}, parent = parent }

	function view:Page(id)
		if self.pages[id] then return self.pages[id] end
		local page = { id = id, rows = {}, cards = {} }
		page.area = W.ScrollArea(parent)
		page.area:SetAllPoints(parent)
		page.area:Hide()
		self.pages[id] = page
		BUILD[id](NewBuilder(self, page))
		return page
	end
	---Draws the page on screen again: its words, its values, its cards in the width of now.
	function view:Draw(width)
		local page = self.pages[self.current]
		if not page then return end
		for _, card in ipairs(page.cards) do card:SetTitle(NS:L(card.titleKey)) end
		for _, r in ipairs(page.rows) do FillRow(r) end
		if page.before then page.before() end
		page.area:SetContentHeight(W.Grid(page.area.body, page.cards, width - W.SCROLL_LANE, page.most) + 4)
	end
	function view:Show(id, width)
		local page = self:Page(id)
		self.current = id
		for other, p in pairs(self.pages) do p.area:SetShown(other == id) end
		self:Draw(width)
		return page
	end
	table.insert(SettingsFrame.views, view)
	return view
end

---------------------------------------------------------------------------
-- General: the addon, the character's name, the stories, what is loaded
---------------------------------------------------------------------------
-- ADR 0063, beside the line that counts the packs: the folders of earlier versions that can be deleted, and a language
-- folder that was not updated with the others
local function FolderNotices()
	local out = {}
	local retired = NS.Packs:RetiredPresent()
	if #retired > 0 then out[1] = NS:L("packs_retired", table.concat(retired, ", ")) end
	for _, name in ipairs(NS.Packs:OldFolders()) do out[#out + 1] = NS:L("packs_old_layout", name) end
	return table.concat(out, "\n\n")
end

BUILD.general = function(b)
	b.Card("opt_card_addon", "tune")
	b.Switch("opt_enabled", function() return NS.db.enabled end, function() NS.db.enabled = not NS.db.enabled end)
	b.Choice("opt_language", function()
		local out = {}
		for i, code in ipairs(NS.Packs:Languages()) do out[i] = { id = code, text = NS.Packs:LanguageName(code) } end
		return out
	end, function() return NS:Lang() end, SetLanguage, "opt_language_tip")
	-- reload after a change of language (ADR 0063 §7): shown only while a previous language stays in memory
	b.Note("opt_reload_note", function()
		if not NS.Packs:NeedsReload() then return "" end
		local kept = {}
		for _, l in ipairs(NS.Packs:LoadedLanguages()) do table.insert(kept, NS.Packs:LanguageName(l)) end
		return NS:L("packs_reload_needed", table.concat(kept, ", "))
	end)
	b.Actions({
		{ "opt_reload", function() NS.Packs:Reload() end, function() return NS:L("packs_reload_btn") end, kind = "filled", icon = "refresh" },
		{ "opt_wizard", function() NS.Wizard:Open() end, icon = "school" },
	})
	b.Note("opt_readonly", function() return NS.Config:ReadOnlyNotice() or "" end, "Body", "warn")   -- #389: data of a newer version, or whose migration failed, is not saved

	b.Card("opt_card_name", "badge")
	b.Switch("opt_rpname", function() return NS.db.modules.totalRP3 == true end,
		function() NS.db.modules.totalRP3 = not NS.db.modules.totalRP3 end, "opt_rpname_tip")
	-- #281: how the character is named before an emote: first name, last name or both (the default)
	b.Choice("opt_namestyle", b.Items(NAME_STYLES, function(id) return NS:L("namestyle_" .. id) end), function() return NS.db.names.player end,
		function(id) NS.Config:Set("names.player", id) end, "opt_namestyle_tip")

	b.Card("opt_card_stories", "auto_stories")
	local two = { { id = 1, text = function() return "1" end }, { id = 2, text = function() return "2" end } }
	b.Segment("opt_stories_max", two, function() return NS.db.arcs.maxActive end,
		function(n) NS.StoryArcs:SetMaxActive(n) end, "opt_stories_max_tip")
	b.Note("opt_stories_note", function() return NS:L("opt_stories_note") end)

	b.Card("opt_card_content", "library_books")
	b.Note("opt_content", function()
		return NS:L("panel_content", NS.Engine:Stats(NS:TextLang()), #NS.Engine.packOrder)
	end, "Body")
	b.Note("opt_folders", FolderNotices)
	b.Note("opt_keys_note", function() return NS:L("panel_keys") end)
	-- the button that frees the memory shows only when there is something to free
	b.page.before = function()
		local row = b.view.rows.opt_reload
		row.button:SetShown(NS.Packs:NeedsReload())
	end
end

---------------------------------------------------------------------------
-- Appearance (UI-ECO UI-3, ADR 0058): each one changes the open windows at once, without /reload (Config:Set tells UI/Theme.lua).
-- "Animations" is the one switch for every motion of the addon, the narrator's fades included (UI-4).
---------------------------------------------------------------------------
BUILD.appearance = function(b)
	b.Card("opt_card_look", "palette")
	b.Segment("opt_theme", b.Words(THEMES, "theme_"), function() return Theme.Current() end,
		function(id) NS.Config:Set("ui.theme", id) end, "opt_theme_tip")
	-- UI-AC1 (ADR 0064): the colours of success, warning and error for a colour-vision deficiency, in every theme
	b.Segment("opt_vision", b.Words(VISIONS, "vision_"), function() return Theme.Vision() end,
		function(id) NS.Config:Set("ui.vision", id) end, "opt_vision_tip")
	b.Segment("opt_font", b.Words(FONT_SOURCES, "font_"), function() return Theme.FontSource() end,
		function(id) NS.Config:Set("ui.fontSource", id) end, "opt_font_tip")
	b.Switch("opt_neon", function() return NS.db.ui.neon end,
		function() NS.Config:Set("ui.neon", not NS.db.ui.neon) end, "opt_neon_tip")
	b.Switch("opt_motion", function() return Theme.AnimationsOn() end,
		function() NS.Config:Set("ui.animations", not Theme.AnimationsOn()) end, "opt_motion_tip")

	b.Card("opt_card_window", "format_size")
	-- #503: the text of the main window; the narrator's and the NPC dialogue's are in their own pages
	b.Segment("opt_textsize", b.Words(TEXT_SIZES, "textsize_"), function() return NS.db.ui.textSize end,
		function(id) NS.Config:Set("ui.textSize", id) end, "opt_textsize_tip")
	-- #182: the scale of the addon's windows and of the NPC dialogue, in whole percent
	b.Slide("opt_scale", 80, 150, 10, function() return Round(NS.db.ui.windowScale) end,
		function(v) NS.Config:Set("ui.windowScale", v / 100) end, Percent, "opt_scale_tip")
	b.Note("opt_scale_note", function()
		local real = NS.MainWindow.Scale()
		return real < W.WindowScale() - 0.005 and NS:L("opt_scale_note", math.floor(real * 100)) or ""
	end)
	b.Switch("opt_raillabels", function() return NS.db.ui.railLabels end,
		function() NS.Config:Set("ui.railLabels", not NS.db.ui.railLabels) end, "opt_raillabels_tip")
	b.Actions({
		{ "opt_resetwindows", function() W.ResetPositions() end, nil, "opt_resetwindows_tip", icon = "refresh", kind = "outlined" },
	})
end

---------------------------------------------------------------------------
-- Narrator: how much and how it speaks, its box, the Bard, what it comments on
---------------------------------------------------------------------------
BUILD.narrator = function(b)
	b.Card("opt_card_pace", "speed")
	b.Slide("opt_intensity", 0, 100, 10, function() return NS.db.intensity end,
		function(v) NS.Config:Set("intensity", v) end, Plain, "wiz_intensity_help")
	b.Segment("opt_depth", b.Words({ "natural", "literary", "elevated" }, "depth_"),
		function() return NS.db.proseDepth end, function(id) NS.db.proseDepth = id end, "wiz_depth_help")
	local function Pause() return NS.db.pacing.globalCooldownSeconds end
	b.Choice("opt_cooldown", b.Items(COOLDOWNS, Seconds, Pause), Pause, function(v) NS.db.pacing.globalCooldownSeconds = v end, "opt_cooldown_tip")
	-- #185: what a spontaneous line does during a fight; proposals for chat always wait for its end
	b.Choice("opt_combat", b.Items(COMBAT, function(id) return NS:L("combat_" .. id) end), function() return NS.Gateway:CombatSetting() end,
		function(id) NS.Config:Set("pacing.inCombat", id) end, "opt_combat_tip")
	b.Actions({
		{ "opt_pause", function() NS.Director:TogglePause() end, function() return NS:L(NS.paused and "opt_resume" or "opt_pause") end, icon = "pause" },
		{ "opt_test", function() NS.Narrator:ShowTest() end },
	})

	b.Card("opt_card_box", "record_voice_over")
	b.Switch("opt_narrator", function() return NS.db.output.privateNarrator end,
		function() NS.db.output.privateNarrator = not NS.db.output.privateNarrator end)
	b.Slide("opt_duration", 2, 30, 1, function() return NS.db.ui.narrator.duration end,
		function(v) NS.Config:Set("ui.narrator.duration", v) end, Seconds, "opt_duration_tip")
	-- #177: characters a second; 14 is about 0.07 s per character
	local function Speed() return NS.db.ui.narrator.readingSpeed end
	b.Choice("opt_reading", b.Items(SPEEDS, function(v) return NS:L("reading_cps", v) end, Speed), Speed,
		function(v) NS.Config:Set("ui.narrator.readingSpeed", v) end)
	-- #173: the opacity of the background only; the text stays at full opacity
	b.Slide("opt_alpha", 55, 100, 5, function() return Round(NS.db.ui.narrator.alpha) end,
		function(v) NS.Config:Set("ui.narrator.alpha", v / 100) end, Percent)
	b.Slide("opt_fontsize", 12, 28, 1, function() return NS.db.ui.narrator.fontSize end,
		function(v) NS.Config:Set("ui.narrator.fontSize", v) end, Plain)
	-- UI-AC1: the bar or one of the three coloured marks with the icon of the voice; a change shows at once
	b.Segment("opt_voicemark", b.Words(NS.Config.VOICE_MARKS, "voicemark_"), function() return NS.db.ui.narrator.voiceMark end,
		function(id) NS.Config:Set("ui.narrator.voiceMark", id) end, "opt_voicemark_tip")
	b.Switch("opt_locked", function() return NS.db.ui.narrator.locked end,
		function() NS.db.ui.narrator.locked = not NS.db.ui.narrator.locked end)
	b.Slide("opt_historysize", 5, 100, 5, function() return NS.db.ui.narrator.historySize end,
		function(v) NS.Config:Set("ui.narrator.historySize", v) end, Plain, "opt_historysize_tip")
	b.Actions({
		{ "opt_history", function() NS.Narrator:ToggleHistory() end, icon = "history" },
		{ "opt_resetpos", function() NS.Narrator:ResetPosition() end, icon = "refresh", kind = "outlined" },
	})

	-- #118: how often the literary forms come (private narrator only): never, rare (default), normal; ADR 0060: the Bard's box, its
	-- Share button and the channel of a share
	b.Card("opt_bard", "music_note")
	b.Segment("opt_literary", b.Words(LITERARY, "literary_"), function() return NS.db.literary.frequency end,
		function(id) NS.Config:Set("literary.frequency", id) end, "opt_literary_tip")
	b.Switch("opt_bard_box", function() return NS.db.bard.enabled end,
		function() NS.Config:Set("bard.enabled", not NS.db.bard.enabled) end, "opt_bard_tip")
	b.Switch("opt_bard_share", function() return NS.db.bard.share end,
		function() NS.Config:Set("bard.share", not NS.db.bard.share) end, "opt_bard_share_tip")
	b.Segment("opt_bard_channel", b.Words(NS.Config.BARD_CHANNELS, "channel_"), function() return NS.db.bard.channel end,
		function(id) NS.Config:Set("bard.channel", id) end, "opt_bard_channel_tip")

	-- #494: the chance of each event, the spells it never comments on, how long a line rests before it may come back
	b.Card("opt_card_events", "tune")
	local event = SettingsFrame.EVENTS[1]
	b.Choice("opt_event", function()
		local out = {}
		for _, id in ipairs(SettingsFrame.EVENTS) do
			if NS.DEFAULT_CHANCE[id] then out[#out + 1] = { id = id, text = NS:L("ev_" .. id) } end
		end
		return out
	end, function() return event end, function(id) event = id end, "opt_event_tip")
	b.Slide("opt_event_chance", 0, 100, 5, function() return NS:GetChance(event) end,
		function(v) NS.db.chance[event] = v end, Percent)
	b.Slide("opt_repeat", 5, 200, 5, function() return NS.db.pacing.recentPhraseWindow end,
		function(v) NS.Config:Set("pacing.recentPhraseWindow", v) end, Plain, "opt_repeat_tip")
	b.Box("opt_ignore", "opt_ignore_tip", function(word)
		NS.db.ignored[NS.Lower(word)] = true
		NS.Config:Changed("ignored")
	end)
	b.Choice("opt_ignored", function()
		local out = { { id = "", text = NS:L("opt_ignored_count", SettingsFrame.CountIgnored()) } }
		local names = {}
		for name in pairs(NS.db.ignored) do names[#names + 1] = name end
		table.sort(names)
		for _, name in ipairs(names) do out[#out + 1] = { id = name, text = name } end
		return out
	end, function() return "" end, function(name) if name ~= "" then NS.db.ignored[name] = nil end end, "opt_ignored_tip")
end

---@return integer
function SettingsFrame.CountIgnored()
	local n = 0
	for _ in pairs(NS.db.ignored) do n = n + 1 end
	return n
end

---------------------------------------------------------------------------
-- Chat: what may reach it, the Speak button, the etiquette of Total RP 3, the limits
---------------------------------------------------------------------------
local function WaitLabel(v)
	if v <= 0 then return NS:L("waits_forever") end
	return v .. " s"
end

BUILD.chat = function(b)
	b.Card("opt_card_reach", "chat")
	-- automatic sending is in the list to be seen, not to be taken: it is a consent, asked in the Privacy page (#178)
	b.Choice("opt_chatmode", function()
		local out, auto = {}, NS.Gateway:IsAutoActive()
		for i, mode in ipairs(NS.Config.CHAT_MODES) do
			local asks = mode == "AUTO_ONLY_IF_ALLOWED" and not auto
			out[i] = { id = mode, text = NS:L("chatmode_" .. mode .. "_short"), disabled = asks, note = asks and NS:L("opt_chatmode_ask") or nil }
		end
		return out
	end, function() return NS.Gateway:GetMode() end, function(mode) NS.Gateway:SetMode(mode) end)
	b.Note("opt_chatmode_note", function() return NS:L("chatmode_" .. NS.db.chat.mode .. "_help") end)
	b.Choice("opt_channel", b.Items(NS.Config.CHAT_CHANNELS, function(id) return NS:L("channel_" .. id) end),
		function() return NS.db.chat.channel end, function(id) NS.db.chat.channel = id end)
	-- #177: how long a proposal waits: 25, 60, 120 s or until it is closed
	local function Waits() return NS.db.chat.pendingSeconds end
	b.Choice("opt_waits", b.Items({ WAITS[1], WAITS[2], WAITS[3], 0 }, WaitLabel, Waits), Waits,
		function(v) NS.Config:Set("chat.pendingSeconds", v) end)

	b.Card("opt_card_button", "ink_pen")
	b.Switch("opt_button", function() return NS.db.ui.showButton end, function()
		NS.db.ui.showButton = not NS.db.ui.showButton
		NS.UpdateButton()
	end)
	b.Switch("opt_button_editor", function() return NS.db.ui.buttonOpensEditor end,
		function() NS.Config:Set("ui.buttonOpensEditor", not NS.db.ui.buttonOpensEditor) end, "opt_button_editor_tip")

	b.Card("opt_card_trp3", "badge")
	b.Switch("opt_ooc", function() return NS.db.chat.respectOOC end, function()
		NS.Config:Set("chat.respectOOC", not NS.db.chat.respectOOC)
		NS.Gateway:Changed()
	end, "opt_ooc_tip")
	b.Switch("opt_markup", function() return NS.db.chat.emoteMarkup end,
		function() NS.Config:Set("chat.emoteMarkup", not NS.db.chat.emoteMarkup) end, "opt_markup_tip")

	b.Card("opt_card_limits", "speed")
	b.Slide("opt_flood", 1, 60, 1, function() return NS.db.chat.floodSeconds end,
		function(v) NS.Config:Set("chat.floodSeconds", v) end, Seconds)
	b.Slide("opt_perminute", 1, 30, 1, function() return NS.db.chat.maxPerMinute end,
		function(v) NS.Config:Set("chat.maxPerMinute", v) end, Plain)
	b.Slide("opt_autoperminute", 1, 10, 1, function() return NS.db.chat.autoMaxPerMinute end,
		function(v) NS.Config:Set("chat.autoMaxPerMinute", v) end, Plain)
	b.Note("opt_limits_note", function() return NS:L("opt_limits_note") end)
end

---------------------------------------------------------------------------
-- NPCs: their dialogue, and romance (ADR 0061, step R2) with the axis it needs (#492)
---------------------------------------------------------------------------
BUILD.npcs = function(b)
	b.Card("opt_card_dialogue", "forum")
	b.Switch("opt_offer", function() return NS.db.npcAlive.autoOffer ~= false end,
		function() NS.Config:Set("npcAlive.autoOffer", NS.db.npcAlive.autoOffer == false) end, "opt_offer_tip")
	-- #182: the NPC dialogue's own text size and opacity
	b.Slide("opt_dialogue_size", 12, 24, 1, function() return NS.db.ui.dialogue.fontSize end,
		function(v) NS.Config:Set("ui.dialogue.fontSize", v) end, Plain)
	b.Slide("opt_dialogue_alpha", 30, 100, 5, function() return Round(NS.db.ui.dialogue.alpha) end,
		function(v) NS.Config:Set("ui.dialogue.alpha", v / 100) end, Percent)
	b.Switch("opt_dialogue_locked", function() return NS.db.ui.dialogue.locked == true end,
		function() NS.Config:Set("ui.dialogue.locked", NS.db.ui.dialogue.locked ~= true) end, "opt_dialogue_locked_tip")
	b.Note("opt_npcs_note", function() return NS:L("opt_npcs_note") end)

	-- Active romance (it needs the attraction axis, which is here too), the allowed tone, the 18+ consent (two steps on, one off; in
	-- the account) and the state of the optional 18+ pack. Not a module: README's list does not change.
	b.Card("opt_section_romance", "favorite")
	local Ro, R = NS.Romance, NS.Relationships
	b.Switch("opt_attraction", function() return R:Setting("attraction") end, function() R:ChangeSetting("attraction") end, "rel_opt_attraction_tip")
	local active = b.Switch("opt_romance_active", function() return NS.db.relations.romanceActive == true end, function()
		NS.db.relations.romanceActive = not NS.db.relations.romanceActive
	end, "opt_romance_active_tip")
	-- with the attraction axis off the switch is disabled and says what it needs
	active.needs = function()
		if not (R and R:AttractionOn()) then return NS:L("rom_needs_attraction") end
	end
	local tones = {}
	for i, id in ipairs({ "courteous", "intimate", "explicit" }) do
		tones[i] = { id = i, text = function() return NS:L("rom_tone_" .. id) end }
	end
	local tone = b.Segment("opt_romance_tone", tones, function() return Ro:SettingTone() end, function(id)
		local ok, why = Ro:SetTone(id)
		if not ok and why == "adult" then NS:Print(NS:L("rom_tone_needs_adult")) end
	end, "opt_romance_tone_tip")
	-- Explicit can be chosen only with the consent on (it reads as Intimate until the pack is loaded)
	tone.after = function(r) r.options:SetItemEnabled(3, Ro:AdultOn()) end
	-- #458: and the page says what it waits for, not only the tooltip of a button that cannot be pressed
	b.Note("opt_romance_tone_note", function() return Ro:AdultOn() and "" or NS:L("opt_romance_tone_wait") end)
	b.Switch("opt_romance_adult", function() return Ro:AdultOn() end, function()
		local r = Ro:SetAdult(not Ro:AdultOn())
		if r == "wait" then NS:Print(NS:L("consent_wait"))
		elseif r == "on" or r == "off" then NS:Print(NS:L(r == "on" and "rom_adult_on" or "rom_adult_off")) end
	end, "opt_romance_adult_tip", { asks = true, words = function(on) return ConsentState("romance_adult", on) end })
	-- the 18+ pack: not installed, installed, loaded (a status, not a control); where it comes from in plain words, no link (owner,
	-- 2026-11-25: the only link in the addon is Ko-fi)
	b.State("opt_romance_pack", function() return NS:L("rom_pack_" .. Ro:PackWord()) end)
	b.Note("opt_romance_pack_note", function() return NS:L("opt_romance_pack_note") end, nil, "text-3")
end

---------------------------------------------------------------------------
-- Emote wheel (ADR 0059): its key, its shape and the emote of each slice. The key ships unbound; the first row binds the middle mouse
-- button only on a second click, out of combat (the first click says what the button does now).
---------------------------------------------------------------------------
local ARMED = 10   -- seconds a button that asks twice waits for its second click

BUILD.wheel = function(b)
	local Emotes, wheel = NS.Emotes, function() return NS.db.ui.wheel end
	local slot, armedAt = 1, nil
	local function Armed() return armedAt ~= nil and GetTime() - armedAt < ARMED end
	local function ActionName(action)
		local name = _G["BINDING_NAME_" .. action]
		return type(name) == "string" and name or action
	end
	-- #464: the words of a button that waits for its second click go back when the wait ends
	local function Arm() NS.Compat.After(ARMED + 0.1, function() SettingsFrame:Refresh() end) end

	b.Card("opt_card_key", "keyboard")
	b.State("opt_wheel_key", function()
		if Emotes:MiddleBound() then return NS:L("wheel_key_middle") end
		local keys = Emotes:BoundKeys()
		if #keys > 0 then return NS:L("wheel_key_other", table.concat(keys, ", ")) end
		return NS:L("wheel_key_none")
	end)
	b.Actions({
		{ "opt_wheel_bind", function()
			if Emotes:MiddleBound() then return end
			if Armed() then
				armedAt = nil
				local r = Emotes:BindMiddleButton()
				NS:Print(NS:L(r == "ok" and "wheel_bind_done" or (r == "combat" and "wheel_bind_combat" or "wheel_bind_failed")))
			else
				armedAt = GetTime()
				Arm()
			end
		end, function()
			if not Armed() then return NS:L("opt_wheel_bind") end
			local action = Emotes:ActionOf(Emotes.MIDDLE)
			return action and NS:L("wheel_key_arm", ActionName(action)) or NS:L("wheel_key_arm_free")
		end, "opt_wheel_key_tip", icon = "keyboard" },
		{ "opt_wheel_unbind", function()
			local r = Emotes:UnbindMiddleButton()
			NS:Print(NS:L(r == "ok" and "wheel_unbind_done" or (r == "combat" and "wheel_bind_combat"
				or (r == "none" and "wheel_unbind_none" or "wheel_bind_failed"))))
		end, nil, "opt_wheel_unbind_tip", kind = "outlined" },
	})
	b.Segment("opt_wheel_mode", b.Words(NS.Config.WHEEL_MODES, "wheelmode_"), function() return wheel().mode end,
		function(id) NS.Config:Set("ui.wheel.mode", id) end, "opt_wheel_mode_tip")
	b.Slide("opt_wheel_delay", 0, 500, 50, function() return math.floor((tonumber(wheel().holdDelay) or 0) * 1000 + 0.5) end,
		function(v) NS.Config:Set("ui.wheel.holdDelay", v / 1000) end, function(v) return v .. " ms" end)   -- nolocale: a unit
	b.Slide("opt_wheel_deadzone", 16, 80, 2, function() return wheel().deadZone end,
		function(v) NS.Config:Set("ui.wheel.deadZone", v) end, Plain)
	b.Switch("opt_wheel_labels", function() return wheel().labels ~= false end,
		function() NS.Config:Set("ui.wheel.labels", wheel().labels == false) end)
	b.Switch("opt_wheel_sounds", function() return wheel().sounds ~= false end,
		function() NS.Config:Set("ui.wheel.sounds", wheel().sounds == false) end)

	b.Card("opt_card_slices", "mood")
	b.Slide("opt_wheel_slices", 4, 12, 1, function() return Emotes:Slices() end,
		function(v) NS.Config:Set("ui.wheel.slices", v) end, Plain)
	-- the emote of one slice of the preset shown: which slice (1-12; past the number of slices it is kept but not shown), then its emote
	b.Slide("opt_wheel_slot", 1, Emotes.MAX_SLICES, 1, function() return slot end, function(v) slot = v end,
		function(v) return v > Emotes:Slices() and NS:L("wheel_slot_hidden", v) or tostring(v) end, nil, 110)
	-- the emotes of the client, over a hundred: the menu has a field to type in
	local function EmoteWords(token)
		local cmd = Emotes:Command(token)
		return cmd and (Emotes:Label(token) .. "  " .. cmd) or Emotes:Label(token)
	end
	local function SliceEmote() return Emotes:SliceToken(slot) end
	b.Choice("opt_wheel_emote", function()
		local tokens = {}
		for i, e in ipairs(Emotes:List()) do tokens[i] = e.token end
		return b.Items(tokens, EmoteWords, SliceEmote)()
	end, SliceEmote, function(token) Emotes:SetSlice(slot, token) end, "opt_wheel_emote_tip", { filter = function() return NS:L("rel_search") end })
	-- or typed: an emote's name or command ("dance", "/lol"), Enter puts it in the chosen slice; an unknown one is said in chat
	b.Box("opt_wheel_type", "opt_wheel_type_tip", function(word)
		local token = Emotes:Resolve(word)
		if token then Emotes:SetSlice(slot, token) else NS:Print(NS:L("wheel_unknown", word)) end
	end)
	b.Actions({ { "opt_wheel_reset", function() Emotes:ResetSlices() end, icon = "refresh", kind = "outlined" } })

	b.Card("opt_card_presets", "list")
	-- the presets: the one shown, a new one by name (a copy of the one shown)
	b.Choice("opt_wheel_preset", function()
		local out = {}
		for i, name in ipairs(Emotes:Presets()) do out[i] = { id = name, text = Emotes:PresetLabel(name) } end
		return out
	end, function() return Emotes:Active() end, function(name) Emotes:UsePreset(name) end, "opt_wheel_preset_tip")
	b.Box("opt_wheel_preset_new", "opt_wheel_preset_new_tip", function(word)
		local r = Emotes:SavePreset(word)
		if r == "full" then NS:Print(NS:L("wheel_preset_full", Emotes.MAX_SETS))
		elseif r == "name" then NS:Print(NS:L("wheel_preset_badname", Emotes.MAX_NAME)) end
	end)
	W.FormKeys({ b.view.rows.opt_wheel_type.box, b.view.rows.opt_wheel_preset_new.box })   -- #502: Tab goes from one to the other
	local deleteArmed = nil   -- the preset waiting for its second click, and when
	local function Waiting(name) return deleteArmed ~= nil and deleteArmed.name == name and GetTime() - deleteArmed.at < ARMED end
	b.Actions({
		{ "opt_wheel_preset_delete", function()
			local name = Emotes:Active()
			if name == Emotes.DEFAULT_SET then deleteArmed = nil; return NS:Print(NS:L("wheel_preset_keep")) end
			if Waiting(name) then
				deleteArmed = nil
				if Emotes:DeletePreset(name) then NS:Print(NS:L("wheel_preset_deleted", name)) end
			else
				deleteArmed = { name = name, at = GetTime() }
				Arm()
			end
		end, function()
			local name = Emotes:Active()
			return Waiting(name) and NS:L("opt_wheel_preset_delete_arm", name) or NS:L("opt_wheel_preset_delete")
		end, "opt_wheel_preset_delete_tip", icon = "delete", kind = "danger" },
	})
end

---------------------------------------------------------------------------
-- Modules, and the packs of lines
---------------------------------------------------------------------------
BUILD.modules = function(b)
	b.Card("opt_section_modules", "extension")
	for _, module in ipairs(MODULE_ORDER) do
		b.Switch("module_" .. module, function() return NS.db.modules[module] == true end, function()
			NS.db.modules[module] = not NS.db.modules[module]
			NS.db.preset = "custom"
			if module == "publicChat" and not NS.db.modules.publicChat then NS.Gateway:Discard() end
			if module == "emotion" and not NS.db.modules.emotion and NS.Emotion then NS.Emotion:Reset() end
			-- the proximity events are registered only while the relations module and the option are on (#164)
			if module == "relations" and NS.Relationships then NS.Relationships:ApplyProximity() end
		end, "module_" .. module .. "_tip")
	end
	-- #494: the packs of lines, one at a time (there are more than twenty): which one, then on or off
	b.Card("opt_card_packs", "library_books")
	local pack
	local function Pack()
		pack = pack and NS.Engine.packs[pack] and pack or NS.Engine.packOrder[1]
		return pack
	end
	b.Choice("opt_pack", function()
		local out = {}
		for i, id in ipairs(NS.Engine.packOrder) do
			out[i] = { id = id, text = NS.Engine.packs[id].name or id, note = NS.db.disabledPacks[id] and NS:L("off") or nil }
		end
		return out
	end, Pack, function(id) pack = id end, "opt_pack_tip", { filter = function() return NS:L("rel_search") end })
	b.Switch("opt_pack_on", function() return Pack() ~= nil and not NS.db.disabledPacks[Pack()] end, function()
		local id = Pack()
		if id then NS.db.disabledPacks[id] = not NS.db.disabledPacks[id] or nil end
	end)
end

---------------------------------------------------------------------------
-- Privacy: the consents, each in words (#178), and what reaches chat
---------------------------------------------------------------------------
BUILD.privacy = function(b)
	b.Card("opt_card_consents", "privacy_tip")
	-- automatic sending is a choice of its own, with its warning and its confirmation
	-- #185: after a blocked automatic send the row says that the session works as "confirm to send"
	b.Switch("opt_auto", function() return NS.Gateway:IsAutoActive() end, function()
		if NS.Gateway:IsAutoActive() then NS.Gateway:SetMode("CONFIRM_TO_SEND") else NS.Gateway:SelectAuto() end
	end, "opt_auto_tip", { asks = true, words = function(on)
		if on and NS.Gateway.autoFallback then return NS:L("consent_auto_fallback") end
		return ConsentState("auto", on)
	end })
	-- the consent to read the public Total RP 3 profile of the other players: off by default (#37)
	-- #178: on in two steps (the warning, then the confirmation); it does nothing without "Name from Total RP 3"
	b.Switch("opt_trp3_others", function() return NS.db.interlocutor.trp3Others == true end, function()
		local r = NS.Interlocutor:ChangeTRP3Consent()
		if r == "on" or r == "off" then NS:Print(NS:L(r == "on" and "other_trp3_on" or "other_trp3_off"))
		elseif r == "wait" then NS:Print(NS:L("consent_wait")) end
	end, "opt_trp3_others_tip", { asks = true, words = function(on)
		return ConsentState("trp3others", on, not NS.db.modules.totalRP3 and NS:L("consent_needs_name_short") or nil)
	end })
	b.Note("opt_trp3_idle", function()
		return NS.db.interlocutor.trp3Others and not NS.db.modules.totalRP3 and NS:L("consent_trp3_idle") or ""
	end)
	b.Card("opt_card_elsewhere", "info")
	b.Note("opt_privacy_note", function() return NS:L("opt_privacy_note") end, "Body", "text-1")
end

---------------------------------------------------------------------------
-- Info: the credits beside the community's logo, the licence, the fan-made notice, the copy box
---------------------------------------------------------------------------
BUILD.info = function(b)
	local LOGO = 96
	b.page.most = 2
	local card, form = b.Card("opt_section_info", "info")
	local info = { texts = {}, links = {} }
	b.view.info = info
	local function InfoText(parent, id, font, token)
		local fs = W.Text(parent, font, token)
		fs:SetJustifyV("TOP")
		if fs.SetWordWrap then fs:SetWordWrap(true) end
		info.texts[id] = fs
	end
	InfoText(card, "info_made_by", "BodyMedium", "text-1")
	InfoText(card, "info_nebula", "Body", "text-2")
	InfoText(card, "info_licence", "Body", "text-2")
	InfoText(card, "info_fanmade", "Body", "text-2")
	-- the NEBULA logo: the art of the active theme, swapped by the theme registry (full colour, never tinted)
	info.logo = card:CreateTexture(nil, "ARTWORK")
	info.logo:SetSize(LOGO, LOGO)
	info.logo:SetPoint("TOPRIGHT", card, "TOPRIGHT", -W.CARD_PAD, -W.CARD_PAD)
	info.logo.fallback = W.Text(card, "H2", "text-2")
	info.logo.fallback:SetPoint("CENTER", info.logo, "CENTER", 0, 0)
	info.logo.fallback:SetText(SettingsFrame.COMMUNITY)
	Theme.Call(info.logo, function(tex, themeId) SettingsFrame.ApplyLogo(tex, themeId) end)
	local function Place(id, x, y, width)
		local fs = info.texts[id]
		fs:SetText(NS:L(id))
		fs:ClearAllPoints()
		fs:SetPoint("TOPLEFT", card, "TOPLEFT", x, -y)
		return y + W.TextHeight(fs, width) + 8
	end
	form:Add({ layout = function(x, y, width)
		local top, narrow = y, width - LOGO - 16
		y = Place("info_made_by", x, y, narrow)
		y = Place("info_nebula", x, y, narrow)
		y = math.max(y, W.CARD_PAD + LOGO + 8)   -- under the logo
		y = Place("info_licence", x, y, width)
		return Place("info_fanmade", x, y, width) - top
	end })
	local links, rows = b.Card("info_links_title", "favorite")
	-- the copy boxes: read-only (a change is put back at once), the text selected when the box takes the keyboard
	for _, link in ipairs(SettingsFrame.LINKS) do
		local row = { key = "opt_link_" .. link.id, url = link.url }
		row.label = W.Text(links, "BodyMedium", "text-1")
		row.box = W.EditBox(links, { width = 240 })
		row.box:SetText(link.url)
		row.box:SetCursorPosition(0)
		row.box:HookScript("OnEditFocusGained", function(self) self:HighlightText() end)
		row.box:HookScript("OnTextChanged", function(self, user)
			if user and self:GetText() ~= row.url then
				self:SetText(row.url)
				self:HighlightText()
			end
		end)
		b.page.rows[#b.page.rows + 1] = row
		b.view.rows[row.key] = row
		info.links[#info.links + 1] = row
		rows:Add({ label = row.label, control = row.box, want = 300, least = 200, resize = function(w) row.box:SetWidth(w) end })
	end
	InfoText(links, "info_copy_hint", "body-small", "text-2")
	local hint = info.texts.info_copy_hint
	rows:Add({ layout = function(x, y, width)
		hint:SetText(NS:L("info_copy_hint"))
		hint:ClearAllPoints()
		hint:SetPoint("TOPLEFT", links, "TOPLEFT", x, -(y + 4))
		return 4 + W.TextHeight(hint, width)
	end })
end

---------------------------------------------------------------------------
-- The main window: Settings and Info
---------------------------------------------------------------------------
local main, about   -- their views

Shell:Register({ id = "settings", label = "nav_settings", icon = "settings", bottom = true,
	build = function(host) main = NewView(host) end,
	draw = function(page, width) main:Show(page, width) end,
	pages = function()
		local out = {}
		for i, p in ipairs(SettingsFrame.PAGES) do out[i] = { id = p.id, label = NS:L(p.label), icon = p.icon } end
		return out
	end,
	leave = W.StopTyping })

Shell:Register({ id = "info", label = "nav_info", icon = "info", bottom = true,
	build = function(host) about = NewView(host) end,
	draw = function(_, width) about:Show("info", width) end,
	leave = W.StopTyping })

---The view of the Settings in the main window, with every page built and every row filled again (the tests; nothing else needs
---more than the page on screen).
---@return table view
function SettingsFrame:View()
	if not main then
		local open = NS.MainWindow:IsOpen()
		Shell:Open("settings")
		if not open then Shell:Close() end
	end
	for _, p in ipairs(self.PAGES) do main:Page(p.id) end
	for _, row in pairs(main.rows) do FillRow(row) end
	return main
end

---Opens the window on a page of the Settings, the one seen last without one.
---@param page? string
---@return boolean opened
function SettingsFrame:Open(page) return Shell:Open("settings", page) end
NS.OpenSettings = function(page) return SettingsFrame:Open(page) end

---`/au about`: Info. Without a window (it could not be built) the credits go to the chat (#365).
function SettingsFrame:OpenInfo()
	if not Shell:Open("info") then self:PrintCredits() end
end

---`/au about chat`: the credits and the links in the chat, where they can be selected and copied.
function SettingsFrame:PrintCredits()
	NS:Print(NS:L("info_chat_title"))
	for _, id in ipairs({ "info_made_by", "info_nebula", "info_licence", "info_fanmade" }) do NS:Print(NS:L(id)) end
	for _, link in ipairs(SettingsFrame.LINKS) do NS:Print(NS:L("opt_link_" .. link.id) .. ": " .. link.url) end
end

---------------------------------------------------------------------------
-- The client's own Settings (Game menu > Options > AddOns): the same pages in one column, a menu for the page and a button that opens
-- the main window. The frame is registered at login; what is in it is made when it is first shown.
---------------------------------------------------------------------------
local panel

local function FillPanel()
	panel.built = true
	panel.bg = panel:CreateTexture(nil, "BACKGROUND")   -- the theme's surface: the texts keep their contrast in every theme
	panel.bg:SetAllPoints(panel)
	Theme.Fill(panel.bg, "bg")
	panel.title = W.Text(panel, "title-large", "text-1")
	panel.title:SetPoint("TOPLEFT", panel, "TOPLEFT", 16, -16)
	panel.title:SetText(NS.name .. " " .. NS.version)
	panel.page = "general"
	panel.select = W.Select(panel, { width = 220, onSelect = function(id)
		panel.page = id
		panel:Refresh()
	end })
	panel.select:SetPoint("TOPLEFT", panel, "TOPLEFT", 16, -48)
	panel.open = W.Button(panel, { kind = "outlined", height = W.HEIGHT.small, icon = "settings", onClick = function()
		if panel.page == "info" then Shell:Open("info") else Shell:Open("settings", panel.page) end
	end })
	panel.open:SetPoint("LEFT", panel.select, "RIGHT", 12, 0)
	panel.host = CreateFrame("Frame", nil, panel)
	panel.host:SetPoint("TOPLEFT", panel, "TOPLEFT", 16, -92)
	panel.host:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -8, 8)
	panel.view = NewView(panel.host)
	panel.rows = panel.view.rows
end

local function CreatePanel()
	panel = CreateFrame("Frame", nil, UIParent)
	panel:Hide()
	panel.name = NS.name
	SettingsFrame.panel = panel
	function panel:Refresh()
		if not self:IsShown() then return end
		if not self.built then FillPanel() end
		local list = {}
		for i, p in ipairs(SettingsFrame.PAGES) do list[i] = { id = p.id, text = NS:L(p.label) } end
		list[#list + 1] = { id = "info", text = NS:L("nav_info") }
		self.select:SetChoices(list)
		self.select:Select(self.page)
		self.open:SetText(NS:L("opt_open_window"))
		self.view:Show(self.page, math.max(self.host:GetWidth() or 0, 200))
	end
	panel:SetScript("OnShow", function() panel:Refresh() end)
	panel:SetScript("OnSizeChanged", function() panel:Refresh() end)

	if Settings and Settings.RegisterCanvasLayoutCategory and Settings.RegisterAddOnCategory then
		local category = Settings.RegisterCanvasLayoutCategory(panel, panel.name)
		Settings.RegisterAddOnCategory(category)
		NS.settingsCategory = category
	elseif InterfaceOptions_AddCategory then
		InterfaceOptions_AddCategory(panel)
	end
end

---Draws the page on screen again, in the main window and in the client's Settings.
function SettingsFrame:Refresh()
	Shell:Redraw("settings")
	if panel then panel:Refresh() end
end

---The control of a row, by the key of its label; for the tests.
---@param key string
---@return table? row { label, button | switch | options + seg | select | slider | box, text }
function SettingsFrame:Row(key)
	return (key:find("^opt_link_") and self:InfoView() or self:View()).rows[key]
end

---The view of the Info page, built; for the tests.
---@return table view with .info { texts, links, logo }
function SettingsFrame:InfoView()
	if not about then
		local open = NS.MainWindow:IsOpen()
		Shell:Open("info")
		if not open then Shell:Close() end
	end
	return about
end

-- The one "settings changed" notice (#192): the panel redraws, the narrator applies its look and, when the addon or
-- the narrator box is turned off, the line on screen goes away; the dialogue window follows in UI/DialogueFrame.lua
-- and the main window in UI/MainWindow.lua.
local function FollowSettings()
	if panel then panel:Refresh() end
	local N = NS.Narrator
	if N then
		N:ApplySettings()
		if (not NS.db.enabled or not NS.db.output.privateNarrator) and N.current then N:Clear() end
	end
end

function SettingsFrame:OnInit()
	CreatePanel()
	NS.Config:OnChange(FollowSettings)
	-- the state of a consent changes with the time (the confirmation opens, the question expires)
	NS.Consent:OnChange(function() SettingsFrame:Refresh() end)
end
