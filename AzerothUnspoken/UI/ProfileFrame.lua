-- Azeroth Unspoken: the Soul, a destination of the main window with one page (Character Soul, GDD §7.1; UI-AC3): the archetype (a
-- preset), a slider from 0 to 100 for each intensity (R4, #96), the inner voice, the culture of origin (#124: chosen by hand, never
-- from race or class), the topics to avoid, the consent to read the own Total RP 3 profile, the neutral profile.
-- Every change counts at once (the next lines use the new profile) and is saved for the character. It opens with /au soul, from the
-- rail or from the Speak button's menu.
-- Two W.Cards in the grid of section 6.10. *Archetype and traits*: the archetype (a W.Select, #491), how many traits the player chose and
-- a W.Slider for each one, with its value in words, a W.Badge that says where the value comes from and a cross that takes the choice
-- back; then the inner voice and the culture of origin. *Topics to avoid*: checks. The Total RP 3 consent is a W.Switch (#493).
-- "Neutral profile" removes every choice: it asks through the W.Dialog and says the result in the W.Snackbar (#190).
local ADDON, NS = ...
local W = NS.Widgets
local Theme, Shell = NS.Theme, NS.Shell
local Traits, Personality = NS.Traits, NS.Personality
---@class AUProfileFrame
local ProfileFrame = NS:RegisterModule("profile")
NS.ProfileFrame = ProfileFrame

local frame            -- its frame in the main window, once it was opened
local rows = {}        -- [trait] = { label, slider + text + clear + source | value + source }
local topics = {}      -- [topic] = chip
ProfileFrame.rows = rows   -- for the tests
local SLIDER_STEP = 5       -- #183: the "-" and "+" of a trait slider (0-100)
local SIDE = 300            -- the card of the topics beside a wide card of the traits, and the gap
local WIDE = 880            -- from this width of the page the two cards are side by side
local ONE_LINE = 560        -- from this width inside a card a trait is one line: name, slider, value, source
local VALUE_W = 116         -- the value of a trait in words
local SOURCE_TONE = { explicit = "accent", trp3 = "ok", game = "neutral" }   -- a tone and always the word too

local function Explicit(id)
	return Personality:Profile().traits[id]
end

local function Change(fn)
	fn()
	ProfileFrame:Refresh()
end

local function Caption(parent)
	local fs = W.Text(parent, "BodyMedium", "text-1")
	if fs.SetWordWrap then fs:SetWordWrap(false) end
	return fs
end

local function Put(widget, card, x, y)
	widget:ClearAllPoints()
	widget:SetPoint("TOPLEFT", card, "TOPLEFT", x, -y)
end

-- a trait with a scale: the value changes while the handle moves and is saved at the release. #183: "-" and "+" at its ends
-- move it by SLIDER_STEP, saved at once. On a wide card one line (name, slider, value, where it comes from, the cross),
-- on a narrow one two: the name and its source over the slider and its value.
local function BuildScale(card, form, id)
	local def, row = Traits.defs[id], {}
	row.label = Caption(card)
	row.slider = W.Slider(card, 212, def.min, def.max, function(v, final)
		row.text:SetText(Personality:DescribeTrait(id, { [id] = v }) or "")
		if final then Change(function() Personality:SetTrait(id, v) end) end
	end, { step = SLIDER_STEP, buttons = true })
	row.slider:EnableMouseWheel(false)   -- the wheel scrolls the page: it must never change a trait by accident
	W.Tooltip(row.slider, function() return NS:L("soul_slider_tip") end)
	W.Tooltip(row.slider.minus, function() return NS:L("soul_step_tip", SLIDER_STEP) end)
	W.Tooltip(row.slider.plus, function() return NS:L("soul_step_tip", SLIDER_STEP) end)
	row.text = W.Text(card, "Mono", "accent-text")
	if row.text.SetWordWrap then row.text:SetWordWrap(false) end
	row.source = W.Badge(card, "", "neutral")
	row.clear = W.IconButton(card, { icon = "close", iconSize = 18, tip = function() return NS:L("soul_clear_tip") end,
		onClick = function() Change(function() Personality:SetTrait(id, nil) end) end })
	rows[id] = row
	form:Add({ gap = 2, layout = function(x, y, width)
		local grow = Theme.TextScale()
		local value = math.ceil(VALUE_W * grow)
		local right = x + width - 32   -- the cross has its place also when there is nothing to take back
		Put(row.clear, card, right + 4, y)
		if width >= ONE_LINE * grow then
			local name = form.names
			local badge = math.ceil(84 * grow)
			local room = width - 32 - name - value - badge - 16
			row.label:SetWidth(name - 8)
			Put(row.label, card, x, y + 8)
			row.slider:Resize(room)
			Put(row.slider, card, x + name, y)
			row.text:SetWidth(value - 8)
			row.text:ClearAllPoints()
			row.text:SetPoint("LEFT", row.slider, "RIGHT", 8, 0)
			row.source:ClearAllPoints()
			row.source:SetPoint("LEFT", row.slider, "RIGHT", 8 + value, 0)
			return 34
		end
		row.source:ClearAllPoints()
		row.source:SetPoint("RIGHT", row.clear, "LEFT", -8, 0)
		row.label:SetWidth(width - 32 - row.source:GetWidth() - 20)
		Put(row.label, card, x, y + 8)
		row.slider:Resize(width - value - 8)
		Put(row.slider, card, x, y + 32)
		row.text:SetWidth(value)
		row.text:ClearAllPoints()
		row.text:SetPoint("LEFT", row.slider, "RIGHT", 8, 0)
		return 68
	end })
end

-- a choice of a few words (the inner voice, the culture of origin); "not set" is its first value, so nothing else takes the choice
-- back; the badge says where it comes from
local NONE = "none"
local function BuildChoice(card, form, tip, onSelect)
	local row = {}
	row.label = Caption(card)
	row.value = W.Select(card, { width = 220, tip = tip, onSelect = function(id)
		Change(function() onSelect(id ~= NONE and id or nil) end)
	end })
	row.source = W.Badge(card, "", "neutral")
	row.source:SetPoint("LEFT", row.value, "RIGHT", 8, 0)
	form:Add({ label = row.label, control = row.value, want = function() return 300 end, least = 160, gap = 8, resize = function(w)
		row.value:SetWidth(math.max(112, w - row.source:GetWidth() - 8))
	end })
	return row
end

local function Build(host)
	frame = host
	ProfileFrame.frame = host
	frame.area = W.ScrollArea(frame)
	frame.area:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, 0)
	local body = frame.area.body
	-- what the profile does and never does, in the 12-unit font (#182)
	frame.intro = W.Text(body, "body-small", "text-2")
	frame.intro:SetPoint("TOPLEFT", body, "TOPLEFT", 0, 0)

	-- the archetype, how many traits are chosen, a row for each trait with a scale, then the voice and the origin
	local card = W.Card(body, { icon = "psychology" })
	local form = W.Form(card)
	frame.traits, frame.form = card, form
	frame.archLabel = Caption(card)
	frame.arch = W.Select(card, { width = 220, onSelect = function(id)
		Change(function() Personality:SetArchetype(id) end)
	end })
	form:Add({ label = frame.archLabel, control = frame.arch, want = 340, least = 160, resize = function(w) frame.arch:SetWidth(w) end })
	frame.archHelp = W.Text(card, "body-small", "text-2")
	form:Add({ text = frame.archHelp })
	-- how many of the traits the player chose: a number and a thin bar (the rest come from Total RP 3, the game or stay neutral)
	frame.progress = W.Text(card, "body-small", "text-2")
	frame.progressBar = W.ThinBar(card, { height = 4, width = 120 })
	form:Add({ layout = function(x, y, width)
		frame.progress:SetWidth(0)
		Put(frame.progress, card, x, y)
		local words = math.ceil(frame.progress:GetStringWidth() or 0) + 12
		frame.progressBar:ClearAllPoints()
		frame.progressBar:SetPoint("LEFT", card, "TOPLEFT", x + words, -(y + 8))
		frame.progressBar:SetWidth(math.max(width - words, 8))
		return 20
	end })
	local choices = {}
	for _, id in ipairs(Personality.TRAIT_ORDER) do
		local kind = Traits.defs[id].kind
		if kind == "scale" then
			BuildScale(card, form, id)
		elseif kind ~= "set" then
			choices[#choices + 1] = id
		end
	end
	for _, id in ipairs(choices) do
		rows[id] = BuildChoice(card, form, nil, function(value) Personality:SetTrait(id, value) end)
	end
	frame.culture = BuildChoice(card, form, function() return NS:L("soul_culture_tip") end, function(value) Personality:SetCulture(value) end)

	-- the topics to avoid: a check for each one
	local avoid = W.Card(body, { icon = "visibility_off" })
	form = W.Form(avoid)
	frame.avoid = avoid
	frame.avoidNote = W.Text(avoid, "body-small", "text-2")
	form:Add({ text = frame.avoidNote })
	for _, topic in ipairs(Traits.defs.avoid.values) do
		topics[topic] = W.Chip(avoid, { onClick = function() Change(function() Personality:ToggleTopic(topic) end) end })
		form:Add({ control = topics[topic], gap = 0 })
	end

	-- the foot: the consent to read the own Total RP 3 profile, a switch; "Neutral profile", which removes every choice of the character:
	-- it asks through a Dialog (#190), in the style of the actions that lose data (#187)
	frame.trp3 = W.Switch(frame, { tip = function() return NS:L("soul_trp3_tip") end,
		words = function(on) return NS:L("soul_trp3_consent") .. ": " .. NS:L(on and "on" or "off") end,
		onChange = function(on) Change(function() Personality:SetTRP3Consent(on) end) end })
	frame.trp3:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", 0, 2)
	frame.reset = W.Button(frame, { kind = "danger", icon = "restart_alt", tip = function() return NS:L("soul_reset_tip") end,
		onClick = function()
			frame.dialog:Ask({ title = NS:L("soul_reset_dlg"), text = NS:L("soul_reset_dlg_text"), confirm = NS:L("soul_reset"),
				cancel = NS:L("dlg_cancel"), danger = true, onConfirm = function()
					Change(function() Personality:Reset() end)
					Shell:Say(NS:L("soul_toast_reset"))
				end })
		end })
	frame.reset:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 0, 0)
	frame.area:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 0, 48)
end

-- the words of a source: the badge of a value
local function ShowSource(badge, src)
	badge:SetBadge(NS:L("soul_src_" .. (src or "neutral")), SOURCE_TONE[src or ""] or "neutral")
end

-- the cards: the topics beside the traits on a wide page, under them on a narrow one
local function Arrange(width)
	local room = width - W.SCROLL_LANE
	local top = W.TextHeight(frame.intro, room) + 12
	local body, gap = frame.area.body, W.GRID.gap
	local beside = room >= WIDE
	local widest = 0   -- the column of the names of the traits: the longest one
	for _, row in pairs(rows) do
		if row.slider then
			row.label:SetWidth(0)
			widest = math.max(widest, math.ceil(row.label:GetStringWidth() or 0))
		end
	end
	frame.form.names = widest + 12
	frame.traits:Layout(beside and room - SIDE - gap or room)
	frame.avoid:Layout(beside and SIDE or room)
	Put(frame.traits, body, 0, top)
	if beside then Put(frame.avoid, body, room - SIDE, top) else Put(frame.avoid, body, 0, top + frame.traits:GetHeight() + gap) end
	local tall = beside and math.max(frame.traits:GetHeight(), frame.avoid:GetHeight()) or frame.traits:GetHeight() + gap + frame.avoid:GetHeight()
	frame.area:SetContentHeight(top + tall + 4)
end

local function Draw(_, width)
	local effective, sources = Personality:Effective()
	local profile = Personality:Profile()
	frame.intro:SetText(NS:L("soul_intro"))
	frame.traits:SetTitle(NS:L("soul_section_traits"))
	frame.avoid:SetTitle(NS:L("soul_avoid_title"))
	frame.avoidNote:SetText(NS:L("soul_avoid_note"))
	frame.archLabel:SetText(NS:L("soul_archetype"))
	local list = {}
	for i, a in ipairs(Personality.archetypes) do list[i] = { id = a.id, text = Personality:ArchetypeLabel({ archetype = a.id }) } end
	frame.arch:SetChoices(list)
	-- an archetype with traits changed by hand is none of the list: the field says what it comes from
	frame.arch:SetHint(Personality:ArchetypeLabel(profile))
	frame.arch:Select(profile.archetype ~= "custom" and profile.archetype or nil)
	frame.archHelp:SetText(Personality:ArchetypeHelp(profile.archetype == "custom" and profile.base or profile.archetype))
	local chosen, total = 0, 0
	for id, row in pairs(rows) do
		row.label:SetText(Traits.Name(id))
		local text = Personality:DescribeTrait(id, effective)
		if row.slider then
			total = total + 1
			if Explicit(id) ~= nil then chosen = chosen + 1 end
			-- without a value the handle rests in the middle, but the words say that the trait is not set
			row.slider:SetQuiet(effective[id] or 50)
			row.slider:SetUnset(text == nil)
			row.text:SetText(text or NS:L("soul_none"))
			Theme.Text(row.text, text and "accent-text" or "text-3")
			row.clear:SetShown(Explicit(id) ~= nil)
		else
			local values = { { id = NONE, text = NS:L("soul_none") } }
			for i, v in ipairs(Traits.defs[id].values) do values[i + 1] = { id = v, text = Traits.ValueName(id, v) } end
			row.value:SetChoices(values)
			row.value:Select(effective[id] or NONE)
		end
		ShowSource(row.source, sources[id])
	end
	frame.progress:SetText(NS:L("soul_progress", chosen, total))
	frame.progressBar:SetFraction(total > 0 and chosen / total or 0)
	-- #124: the culture of origin
	local culture, cr = Personality:Culture(), frame.culture
	local cultures = { { id = NONE, text = NS:L("soul_none") } }
	for i, c in ipairs(NS.Engine.CULTURE_ORDER) do cultures[i + 1] = { id = c, text = Personality:CultureName(c) } end
	cr.label:SetText(NS:L("soul_culture"))
	cr.value:SetChoices(cultures)
	cr.value:Select(culture or NONE)
	if culture then ShowSource(cr.source, "explicit") else cr.source:SetBadge(NS:L("soul_culture_unset"), "neutral") end
	local avoided = effective.avoid or {}
	for topic, chip in pairs(topics) do
		chip:SetLabel(Traits.ValueName("avoid", topic))
		chip:SetSelected(avoided[topic] == true)
	end
	local present = NS.TotalRP3 and NS.TotalRP3:IsPresent()
	frame.trp3:SetShown(present and true or false)
	frame.trp3:SetOn(profile.trp3 == true, true)
	frame.reset:SetText(NS:L("soul_reset"))
	Arrange(width)
end

Shell:Register({ id = "soul", label = "nav_soul", icon = "psychology", build = Build, draw = Draw })

---Draws the page again, when it is on screen.
function ProfileFrame:Refresh() Shell:Redraw("soul") end
NS.Changes:Listen("soul", function() ProfileFrame:Refresh() end)

---@return boolean
function ProfileFrame:IsOpen() return Shell:IsOn("soul") end

---@return boolean opened
function ProfileFrame:Open() return Shell:Open("soul") end

function ProfileFrame:Close()
	if self:IsOpen() then Shell:Close() end
end

---Opens the window on the Soul, or closes it. false if it cannot be built (the commands fall back to text).
---@return boolean handled
function ProfileFrame:Toggle() return Shell:Toggle("soul") end
