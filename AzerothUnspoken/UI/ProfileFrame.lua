-- Azeroth Unspoken: finestra del profilo del personaggio (Character Soul, GDD §7.1).
-- Scelta dell'archetipo (una preimpostazione), un cursore da 0 a 100 per ogni intensità (R4, #96), voce interiore,
-- the culture of origin (#124: chosen by hand, never from race or class),
-- argomenti da evitare, consenso a Total RP 3 e profilo neutro.
-- Ogni cambiamento vale subito (le frasi successive usano già il nuovo profilo) e si salva per personaggio.
-- Si apre con /au soul o dal pannello delle impostazioni. Il guscio è W.Window (#187): bordo, fascia del titolo, pulsante
-- di chiusura, Esc e scala.
-- UI-AC2: three W.Cards on the widgets of Azeroth Accord's kit. On the left the archetype (a W.Select, #491), how many traits the player
-- chose and a W.Slider for each one, with its value in words, a W.Badge that says where the value comes from and a cross that
-- takes the choice back; on the right the inner voice and the culture of origin (two W.Selects, "not set" among their
-- choices), and the topics to avoid (checks). The Total RP 3 consent is a W.Switch (#493). "Neutral profile" removes every
-- choice: it asks through the W.Dialog and says the result in the W.Snackbar (#190). UI-AC3 puts the cards in the Soul page.
local ADDON, NS = ...
local W = NS.Widgets
local Theme = NS.Theme
local Traits, Personality = NS.Traits, NS.Personality
---@class AUProfileFrame
local ProfileFrame = NS:RegisterModule("profile")
NS.ProfileFrame = ProfileFrame

local frame
local rows = {}        -- [tratto] = { label, slider + text + clear + source | value + source }
local topics = {}      -- [argomento] = chip
ProfileFrame.rows = rows   -- per i test
local WIDTH = 944
local LEFT_W, RIGHT_W = 660, 240   -- the two columns of cards, 16 units from each edge and 12 between them
local INNER_R = RIGHT_W - 2 * W.CARD_PAD
local SLIDER_STEP = 5       -- #183: the "-", "+" and mouse wheel of a trait slider (0-100)
local ROW_HEIGHT = 34
local LABEL_W = 156
local CONTROL_X = W.CARD_PAD + LABEL_W + 4   -- the slider of a row
local SLIDER_W = 212
local TEXT_X = CONTROL_X + SLIDER_W + 10     -- the value in words
local TEXT_W = 124
local SOURCE_X = TEXT_X + TEXT_W + 4         -- the badge that says where a value comes from
local FOOT = 64             -- the buttons at the bottom of the window and the space around them
local SOURCE_TONE = { explicit = "accent", trp3 = "ok", game = "neutral" }   -- a tone and always the word too

local function Explicit(id)
	return Personality:Profile().traits[id]
end

local function Change(fn)
	fn()
	ProfileFrame:Refresh()
end

local function Place(widget, parent, x, y)
	widget:SetPoint("TOPLEFT", parent, "TOPLEFT", x, -y)
	return widget
end

-- the name of a control: before it (32 high, on one line) or over it
local function Caption(parent, x, y, width, over)
	local fs = Place(W.Text(parent, "BodyMedium", "text-1"), parent, x, over and y or y + 8)
	fs:SetWidth(width)
	if fs.SetWordWrap then fs:SetWordWrap(false) end
	return fs
end

-- a trait with a scale: the value changes while the handle moves and is saved at the release. #183: "-" and "+" at its ends and the
-- mouse wheel move it by SLIDER_STEP, saved at once
local function BuildScale(card, id, y)
	local def, row = Traits.defs[id], {}
	row.label = Caption(card, W.CARD_PAD, y, LABEL_W)
	row.slider = Place(W.Slider(card, SLIDER_W, def.min, def.max, function(v, final)
		row.text:SetText(Personality:DescribeTrait(id, { [id] = v }) or "")
		if final then Change(function() Personality:SetTrait(id, v) end) end
	end, { step = SLIDER_STEP, buttons = true }), card, CONTROL_X, y)
	W.Tooltip(row.slider, function() return NS:L("soul_slider_tip") end)
	W.Tooltip(row.slider.minus, function() return NS:L("soul_step_tip", SLIDER_STEP) end)
	W.Tooltip(row.slider.plus, function() return NS:L("soul_step_tip", SLIDER_STEP) end)
	row.text = Place(W.Text(card, "Mono", "accent-text"), card, TEXT_X, y + 8)
	row.text:SetWidth(TEXT_W)
	if row.text.SetWordWrap then row.text:SetWordWrap(false) end
	row.source = Place(W.Badge(card, "", "neutral"), card, SOURCE_X, y + 6)
	row.clear = W.IconButton(card, { icon = "close", iconSize = 18, tip = function() return NS:L("soul_clear_tip") end,
		onClick = function() Change(function() Personality:SetTrait(id, nil) end) end })
	row.clear:SetPoint("TOPRIGHT", card, "TOPRIGHT", -10, -y)
	rows[id] = row
end

-- a choice with its name over it (the inner voice, the culture of origin); "not set" is its first value, so nothing else takes the
-- choice back. Returns where the next one starts.
local NONE = "none"
local function BuildChoice(card, y, tip, onSelect)
	local row = {}
	row.label = Caption(card, W.CARD_PAD, y, INNER_R, true)
	row.value = Place(W.Select(card, { width = INNER_R, tip = tip, onSelect = function(id)
		Change(function() onSelect(id ~= NONE and id or nil) end)
	end }), card, W.CARD_PAD, y + 20)
	row.source = Place(W.Badge(card, "", "neutral"), card, W.CARD_PAD, y + 58)
	return row, y + 92
end

---Puts the cards under the introduction, whatever its height, and gives the window the height they need.
function ProfileFrame:Layout()
	if not frame then return end
	local top = W.TOP + math.max(14, math.ceil(frame.intro:GetStringHeight() or 0)) + 12
	for _, card in ipairs({ frame.traits, frame.origin, frame.avoid }) do card:ClearAllPoints() end
	Place(frame.traits, frame, 16, top)
	Place(frame.origin, frame, 16 + LEFT_W + 12, top)
	Place(frame.avoid, frame, 16 + LEFT_W + 12, top + frame.origin:GetHeight() + 12)
	local tall = math.max(frame.traits:GetHeight(), frame.origin:GetHeight() + 12 + frame.avoid:GetHeight())
	frame.traits:SetHeight(tall)   -- the two columns end together
	frame:SetHeight(top + tall + FOOT)
end

local function Build()
	-- the shell (#187): hidden at once (#192), title band, close box, Esc (#174), scale (#182)
	frame = W.Window(UIParent, WIDTH, 660, "soul_title", { name = "AzerothUnspokenProfile", point = { "CENTER", 0, 10 },
		refresh = function() ProfileFrame:Refresh() end })
	-- a closed window keeps nothing open: a question that waits is cancelled, the message goes (#190)
	frame:SetScript("OnHide", function()
		if frame.dialog:IsShown() then frame.dialog:Hide() end
		frame.snackbar:Dismiss()
	end)

	-- what the profile does and never does, in the 12-unit font (#182)
	frame.intro = W.Text(frame, "Small", "text-2")
	frame.intro:SetPoint("TOPLEFT", 16, -W.TOP)
	frame.intro:SetWidth(WIDTH - 32)
	frame.intro:SetJustifyV("TOP")

	-- the archetype, how many traits are chosen, a row for each trait with a scale
	local card = W.Card(frame, { width = LEFT_W, icon = "psychology" })
	frame.traits = card
	local y = W.CARD_TOP
	frame.archLabel = Caption(card, W.CARD_PAD, y, LABEL_W)
	frame.arch = Place(W.Select(card, { width = SLIDER_W, onSelect = function(id)
		Change(function() Personality:SetArchetype(id) end)
	end }), card, CONTROL_X, y)
	frame.archHelp = Place(W.Text(card, "Small", "text-2"), card, TEXT_X, y)
	frame.archHelp:SetWidth(LEFT_W - TEXT_X - W.CARD_PAD)
	frame.archHelp:SetJustifyV("TOP")
	y = y + 44
	-- how many of the traits the player chose: a number and a thin bar (the rest come from Total RP 3, the game or stay neutral)
	frame.progress = Place(W.Text(card, "Small", "text-2"), card, TEXT_X, y)
	frame.progressBar = Place(W.ThinBar(card, { height = 4, width = SLIDER_W }), card, CONTROL_X, y + 6)
	y = y + 24
	local choices = {}
	for _, id in ipairs(Personality.TRAIT_ORDER) do
		local kind = Traits.defs[id].kind
		if kind == "scale" then
			BuildScale(card, id, y)
			y = y + ROW_HEIGHT
		elseif kind ~= "set" then
			choices[#choices + 1] = id
		end
	end
	card:Fit(y - 4)

	-- the inner voice (and any other trait that is a choice), the culture of origin: #124 (D17), chosen by hand and never deduced from
	-- race or class
	card = W.Card(frame, { width = RIGHT_W, icon = "record_voice_over" })
	frame.origin = card
	y = W.CARD_TOP
	for _, id in ipairs(choices) do
		rows[id], y = BuildChoice(card, y, nil, function(value) Personality:SetTrait(id, value) end)
	end
	frame.culture, y = BuildChoice(card, y, function() return NS:L("soul_culture_tip") end, function(value) Personality:SetCulture(value) end)
	card:Fit(y - 14)

	-- the topics to avoid: a check for each one
	card = W.Card(frame, { width = RIGHT_W, icon = "visibility_off" })
	frame.avoid = card
	frame.avoidNote = Place(W.Text(card, "Small", "text-2"), card, W.CARD_PAD, W.CARD_TOP - 6)
	y = W.CARD_TOP + 12
	for _, topic in ipairs(Traits.defs.avoid.values) do
		topics[topic] = Place(W.Chip(card, { onClick = function() Change(function() Personality:ToggleTopic(topic) end) end }), card, 10, y)
		y = y + W.HEIGHT.small
	end
	card:Fit(y - 8)

	-- "Neutral profile" removes every choice of the character: it asks through a Dialog (#190), in the style of the actions that
	-- lose data (#187); the consent to read the own Total RP 3 profile, a switch; Close
	frame.dialog = W.Dialog(frame, "AzerothUnspokenProfileDialog", { width = 440 })
	frame.snackbar = W.Snackbar(frame)
	frame.reset = W.Button(frame, { kind = "danger", icon = "restart_alt", tip = function() return NS:L("soul_reset_tip") end,
		onClick = function()
			frame.dialog:Ask({ title = NS:L("soul_reset_dlg"), text = NS:L("soul_reset_dlg_text"), confirm = NS:L("soul_reset"),
				cancel = NS:L("dlg_cancel"), danger = true, onConfirm = function()
					Change(function() Personality:Reset() end)
					frame.snackbar:Say(NS:L("soul_toast_reset"))
				end })
		end })
	frame.reset:SetPoint("BOTTOMLEFT", 16, 14)
	frame.trp3 = W.Switch(frame, { tip = function() return NS:L("soul_trp3_tip") end,
		words = function(on) return NS:L("soul_trp3_consent") .. ": " .. NS:L(on and "on" or "off") end,
		onChange = function(on) Change(function() Personality:SetTRP3Consent(on) end) end })
	frame.trp3:SetPoint("LEFT", frame.reset, "RIGHT", 24, 0)
	frame.close = W.Button(frame, { kind = "outlined", onClick = function() ProfileFrame:Close() end })
	frame.close:SetPoint("BOTTOMRIGHT", -16, 14)
	NS.Windows:Register(frame)   -- #181
end

-- the words of a source: the badge of a value
local function ShowSource(badge, src)
	badge:SetBadge(NS:L("soul_src_" .. (src or "neutral")), SOURCE_TONE[src or ""] or "neutral")
end

function ProfileFrame:Refresh()
	if not frame or not frame:IsShown() then return end
	local effective, sources = Personality:Effective()
	local profile = Personality:Profile()
	frame.title:SetText(NS:L("soul_title"))
	frame.intro:SetText(NS:L("soul_intro"))
	frame.traits:SetTitle(NS:L("soul_section_traits"))
	frame.origin:SetTitle(NS:L("soul_section_origin"))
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
			-- senza valore il cursore sta al centro, ma il testo dice che il tratto non è impostato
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
	frame.close:SetText(NS:L("soul_close"))
	self:Layout()
end

function ProfileFrame:IsOpen()
	return frame ~= nil and frame:IsShown()
end

---@return boolean opened
function ProfileFrame:Open()
	if not frame then
		local ok, err = pcall(Build)
		if not ok then
			frame = nil
			NS.Diagnostics:Error("profile", tostring(err))
			return false
		end
	end
	frame.dialog:Hide()
	frame.snackbar:Dismiss()
	frame:Show()
	self:Refresh()
	return true
end

function ProfileFrame:Close()
	if frame then frame:Hide() end
end

---Apre o chiude la finestra. false se non si può costruire (i comandi ripiegano sul testo).
---@return boolean handled
function ProfileFrame:Toggle()
	if self:IsOpen() then
		self:Close()
		return true
	end
	return self:Open()
end
