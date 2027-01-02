-- Azeroth Unspoken: Relationships, a destination of the main window (S6b, GDD §7.4, §12.2; UI-AC3): three pages and a side sheet.
-- * List: a sortable table, filtered by NPCs or players (chips), by label (a menu) and by name (a search field). A click on a row
--   opens the person in a W.SideSheet beside the list (over it on a narrow page): sliders for the axes, label, feelings, the traits
--   and role of the other person (#37), note, tags, then what the addon observed, never editable (#107).
-- * People met: the suggestions of the system and its questions about a changed identity (#112). Nobody joins the list without a click
--   of the player; a name that cannot be added says why on the page, under the field (#507).
-- * Options: the switches of the module in cards and the two consents, each with what it does. A consent asks first.
-- The sheet has two distinct actions: "Forget observations" and "Remove person". What cannot be undone asks through the window's
-- W.Dialog, and its result is said by the W.Snackbar. The label, note and tags boxes save when they lose focus, to the person they
-- were opened for (#184). No chat or whisper content is shown or saved: only names, axes, notes and tags chosen by the user.
local ADDON, NS = ...
local W = NS.Widgets
local R = NS.Relationships
local Theme, Shell = NS.Theme, NS.Shell

---@class AURelationsFrame
local RelationsFrame = NS:RegisterModule("relationsframe")
NS.RelationsFrame = RelationsFrame

-- the person's traits and role in the detail (source 1 of the profile, Systems/Interlocutor.lua)
local TRAITS = { "role", "temperament", "morality", "goals", "speech" }
local SHEET_W = 400       -- the side sheet of a person
local BESIDE = 840        -- from this width of the page the sheet stays beside the list
local FIELD_W = 220       -- what a menu or a text field of the sheet starts with

local frame               -- its frame in the main window, once it was opened
local axisRows = {}
local subject             -- the person whose sheet is open: { kind, key }
local filter = { text = "" }     -- kind, label, text: what the list shows (the table keeps the order)

-- UI-3: a token of the current theme (W.Hex); a theme change redraws the window
local function Muted(text) return W.Hex("text-3") .. text .. "|r" end

local function Stamp(t)
	if date and type(t) == "number" and t > 0 then return date("%Y-%m-%d", t) end
	return "-"
end

---------------------------------------------------------------------------
-- Building
---------------------------------------------------------------------------
local function Put(widget, parent, x, y)
	widget:ClearAllPoints()
	widget:SetPoint("TOPLEFT", parent, "TOPLEFT", x, -y)
	return widget
end

-- the name of a control (W.Form places it)
local function Caption(parent) return W.Text(parent, "BodyMedium", "text-1") end

local function Say(key, ...) Shell:Say(NS:L(key, ...)) end

-- #184: the label, note and tags boxes. Each one remembers the person it was focused for and saves to that person when
-- it loses focus (Enter, a click on another box, a change of view, closing the window). Esc puts the saved text back.
local EDITS = {
	{ field = "dCustom", saved = function(user) return user.label and not R.labelById[user.label] and user.label or "" end,
		save = function(s, text) R:SetLabel(s.kind, s.key, text) end },
	{ field = "dNote", saved = function(user) return user.note or "" end,
		save = function(s, text) R:SetNote(s.kind, s.key, text) end },
	{ field = "dTags", saved = function(user) return user.tags and table.concat(user.tags, ", ") or "" end,
		save = function(s, text) R:SetTags(s.kind, s.key, text) end },
}

local function SavedText(edit, s)
	local rec = s and R:Get(s.kind, s.key)
	return rec and edit.saved(R.UserOf(rec)) or nil
end

-- saves the box to its person if the text changed; the box forgets the person
local function Commit(box, edit)
	local s = box.owner or subject
	box.owner = nil
	if not s then return end
	local saved = SavedText(edit, s)
	local text = box:GetText() or ""
	if saved ~= nil and text ~= saved then edit.save(s, text) end
end

-- a field of the detail that saves itself
local function SavedField(parent, edit, width, letters, tip)
	local box
	box = W.EditBox(parent, { width = width, letters = letters, tip = function() return NS:L(tip) end,
		onFocus = function()
			local s = subject
			box.owner = s and { kind = s.kind, key = s.key } or nil
		end,
		onBlur = function() if box.owner then Commit(box, edit) end end,
		onEscape = function()
			local saved = SavedText(edit, box.owner or subject)
			box.owner = nil
			if saved then box:SetText(saved) end
		end })
	return box
end

---Saves the drafts of the detail and takes the keyboard from every box (before another person, another page, the closing of the window).
local function CommitEdits()
	if not frame then return end
	for _, edit in ipairs(EDITS) do
		local box = frame[edit.field]
		if box:HasFocus() or box.owner then
			Commit(box, edit)
			box:ClearFocus()
		end
	end
	frame.search:ClearFocus()
	frame.addBox:ClearFocus()
end

local function RowTip(item)
	local lines = { item.name }
	table.insert(lines, NS:L("rel_col_kind") .. ": " .. NS:L("rel_kind_" .. item.kind))
	table.insert(lines, NS:L("rel_col_label") .. ": " .. item.info.text)
	table.insert(lines, ("%s: %s (%d)"):format(NS:L("rel_col_disposition"), item.info.dispositionText,
		math.floor(item.info.dispositionValue + 0.5)))
	local seen = R.SeenOf(item.rec)
	table.insert(lines, NS:L("rel_col_last") .. ": " .. Stamp(seen.last))
	table.insert(lines, NS:L("rel_col_count") .. ": " .. tostring(seen.count or 0))
	table.insert(lines, Muted(NS:L("rel_row_tip")))
	return lines
end

-- the table of the list: name, type, label, disposition, last seen, number of encounters. The order of a column is the one of its value
-- (a name without case, the disposition's number, the date, the count). Beside an open sheet, or in a small window, the columns with
-- `drop` go first (the tooltip of the row says everything).
local function ListColumns()
	return {
		{ id = "name", flex = 1, text = function(d) return d.name end },
		{ id = "kind", width = 84, drop = 2, text = function(d) return NS:L("rel_kind_" .. d.kind) end, value = function(d) return d.kind end },
		{ id = "label", width = 130, text = function(d) return d.info.text end },
		{ id = "disposition", width = 150, drop = 1,
			text = function(d) return ("%s (%d)"):format(d.info.dispositionText, math.floor(d.info.dispositionValue + 0.5)) end,
			value = function(d) return d.info.dispositionValue end },
		{ id = "last", width = 112, mono = true, drop = 3, text = function(d) return Stamp(R.SeenOf(d.rec).last) end,
			value = function(d) return R.SeenOf(d.rec).last end },
		{ id = "count", width = 124, mono = true, align = "RIGHT", drop = 4, text = function(d) return tostring(R.SeenOf(d.rec).count or 0) end,
			value = function(d) return R.SeenOf(d.rec).count or 0 end },
	}
end

-- the list: what it keeps and never does, the kind (chips, one chosen), the label (a menu), the name (a search field), the table
local function BuildList(v)
	frame.intro = W.Text(v, "body-small", "text-2")
	frame.kindRow = W.ChipRow(v, function(id)
		filter.kind = id ~= "all" and id or nil
		RelationsFrame:Refresh()
	end)
	frame.labelSelect = W.Select(v, { width = 200, onSelect = function(id)
		filter.label = id ~= "any" and id or nil
		RelationsFrame:Refresh()
	end })
	frame.search = W.EditBox(v, { search = true, letters = 32, clearTip = function() return NS:L("field_clear_tip") end,
		onChange = function(text, byUser)
			if not byUser then return end
			filter.text = text
			RelationsFrame:Refresh()
		end })
	-- a click on a row opens the person; a cut cell ends with dots and the tooltip has the whole row (#180)
	frame.listTable = W.DataTable(v, ListColumns(), { rowHeight = 32, memory = "relations.list", sort = { "last", true },
		emptyIcon = "handshake", emptyAction = { text = function() return NS:L("rel_add_player") end,
			onClick = function() Shell:Open("relations", "people") end },
		selected = function(d) return subject ~= nil and d.kind == subject.kind and d.key == subject.key end,
		onRowClick = function(d) RelationsFrame:SelectSubject(d.kind, d.key) end, tip = RowTip })
	frame.listFoot = CreateFrame("Frame", nil, v)   -- as wide as the list: the summary and the buttons under it
	frame.listFoot:SetPoint("BOTTOMLEFT", v, "BOTTOMLEFT", 0, 0)
	frame.stats = W.Text(v, "body-small", "text-2")
	frame.export = W.Button(v, { icon = "file_export", onClick = function() RelationsFrame:ShowExport() end })
	-- Forget everything asks through the Dialog; a destructive action, so the danger style
	frame.reset = W.Button(v, { kind = "danger", icon = "delete_sweep", onClick = function()
		frame.dialog:Ask({ title = NS:L("rel_reset_dlg"), text = NS:L("rel_reset_dlg_text"), confirm = NS:L("rel_reset"),
			cancel = NS:L("dlg_cancel"), danger = true, onConfirm = function()
				subject = nil
				R:Reset("all")
				Say("rel_toast_reset")
				RelationsFrame:Refresh()
			end })
	end })
end

-- the people met: a person to add by name, then the table of the suggestions (and the questions about a changed identity)
local function BuildPeople(v)
	frame.addLabel = Caption(v)
	if frame.addLabel.SetWordWrap then frame.addLabel:SetWordWrap(false) end
	local function AddTyped()
		local name = frame.addBox:GetText()
		if name ~= "" then RelationsFrame:AddPlayer(name) end
	end
	frame.addBox = W.EditBox(v, { width = 260, letters = 48, onEnter = AddTyped,
		onChange = function(_, byUser) if byUser then frame.addSaid:SetText("") end end })
	frame.addBtn = W.Button(v, { height = W.HEIGHT.small, icon = "person_add", onClick = AddTyped })
	frame.addBtn:SetPoint("LEFT", frame.addBox, "RIGHT", 8, 0)
	-- #507: why a name was not added, on the page under the field and not only in chat
	frame.addSaid = W.Text(v, "body-small", "text-2")
	frame.peopleNote = W.Text(v, "body-small", "text-2")
	-- a row is a suggested person, or (#112) a question about a listed person's identity: the first button says yes, the other no
	frame.peopleTable = W.DataTable(v, {
		{ id = "name", flex = 1, text = function(d) return d.text end },
		{ id = "source", width = 230, text = function(d) return d.source end },
		{ id = "acts", width = 76, natural = true, sortable = false, text = function() return "" end },
	}, { memory = "relations.people", emptyIcon = "person_search",
		rowSetup = function(r)
			r.dismiss = W.IconButton(r, { icon = "close", onClick = function()
				local c = r.data and r.data.cand
				if c and c.kind then R:KeepIdentity(c.key) elseif c then R:Dismiss(c.key) end
				RelationsFrame:Refresh()
			end, tip = function()
				local c = r.data and r.data.cand
				return NS:L(c and c.kind and "rel_id_keep_tip" or "rel_cand_dismiss_tip")
			end })
			r.dismiss:SetPoint("RIGHT", r, "RIGHT", -4, 0)
			r.add = W.IconButton(r, { icon = "person_add", onClick = function()
				local c = r.data and r.data.cand
				if not c then return end
				if c.kind then RelationsFrame:AnswerIdentity(c.key, true) else RelationsFrame:AddPlayer(c.key) end
			end, tip = function()
				local c = r.data and r.data.cand
				return NS:L(c and c.kind and ("rel_id_accept_" .. c.kind .. "_tip") or "rel_cand_add_tip")
			end })
			r.add:SetPoint("RIGHT", r.dismiss, "LEFT", -4, 0)
		end,
		rowUpdate = function(r, d) r.add:SetIcon(d.cand.kind and "check" or "person_add") end })
end

-- the sheet of a person: what the user chose, how the user sees them, the note and the tags, what the addon observed; under them the
-- actions on the person
local function BuildDetail(v)
	local sheet = W.SideSheet(v, { width = SHEET_W, onClose = function() RelationsFrame:CloseSubject() end,
		closeTip = function() return NS:L("rel_back") end })
	sheet:Hide()
	sheet:EnableMouse(true)
	frame.sheet = sheet
	frame.dTitle, frame.dSummary = sheet.title, sheet.subtitle
	if frame.dTitle.SetWordWrap then frame.dTitle:SetWordWrap(true) end   -- a long name takes two lines
	frame.page = W.ScrollArea(sheet)
	local body = frame.page.body
	frame.cards = {}
	local function Section(icon)
		local card = W.Card(body, { icon = icon, flat = true })
		frame.cards[#frame.cards + 1] = card
		return card, W.Form(card)
	end

	-- the axes, the label and the feelings
	local card, form = Section("tune")
	frame.dUser = card
	-- #114: with the shared list on, whose choices count for this person (one list for the account, or this character's own)
	frame.dScope = W.Select(card, { width = FIELD_W, tip = function() return NS:L("rel_scope_tip") end, onSelect = function(scope)
		local s = subject
		if s and s.kind == "player" then
			local ok, why = R:SetScope(s.key, scope)
			if not ok and why == "limit" then Say("rel_scope_limit", R.MAX_PLAYERS) end
		end
		RelationsFrame:Refresh()   -- here and below: a choice that was refused is drawn back
	end })
	form:Add({ control = frame.dScope, want = 280, least = 160, resize = function(w) frame.dScope:SetWidth(w) end,
		shown = function() return subject ~= nil and subject.kind == "player" and R:Sharing() end })
	for i, axis in ipairs(R.axes) do
		local row = { axis = axis.id }
		row.label = Caption(card)
		row.slider = W.Slider(card, 200, axis.min, axis.max, function(value, final)
			row.value:SetText(tostring(value))
			if final and subject then R:SetAxis(subject.kind, subject.key, axis.id, value) end
		end, { step = R.SLIDER_STEP, buttons = true })
		row.slider:EnableMouseWheel(false)   -- the wheel scrolls the page: it must never change a person by accident
		row.minus, row.plus = row.slider.minus, row.slider.plus
		row.value = W.Text(card, "Mono", "accent-text", "RIGHT")
		W.Tooltip(row.slider, function() return { R:AxisName(axis.id), axis.help and (axis.help[NS:Lang()] or axis.help.en) or nil } end)
		form:Add({ label = row.label, control = row.slider, want = 260, least = 170, tail = row.value, tailWidth = 40,
			resize = function(w) row.slider:Resize(w) end, shown = function() return row.active end })
		axisRows[i] = row
	end
	local function Field(title, control, gap)
		form:Add({ label = title, control = control, under = title == nil, want = 280, least = 150, gap = gap, resize = function(w) control:SetWidth(w) end })
	end
	frame.dLabelTitle = Caption(card)
	frame.dLabel = W.Select(card, { width = FIELD_W, tip = function() return NS:L("rel_label_tip") end, onSelect = function(id)
		local s = subject
		if s then R:SetLabel(s.kind, s.key, id ~= "auto" and id or nil) end
		RelationsFrame:Refresh()
	end })
	Field(frame.dLabelTitle, frame.dLabel, 10)
	frame.dCustom = SavedField(card, EDITS[1], FIELD_W, R.LABEL_LEN, "rel_custom_tip")
	Field(nil, frame.dCustom)
	-- feelings in words (#109): two slots and the typical axes of the first, all chosen by the user
	frame.dFeelingTitle = Caption(card)
	frame.dFeelings = {}
	for slot = 1, 2 do
		frame.dFeelings[slot] = W.Select(card, { width = FIELD_W, tip = function() return NS:L("rel_feeling_tip") end, onSelect = function(id)
			local s = subject
			local rec = s and R:Get(s.kind, s.key)
			if not rec then return end
			local now = R.UserOf(rec).feeling or {}
			local chosen = { now[1], now[2] }
			chosen[slot] = id ~= "none" and id or nil
			R:SetFeelings(s.kind, s.key, chosen[1] and chosen or {})   -- without a first feeling there is no second
			RelationsFrame:Refresh()
		end })
		Field(slot == 1 and frame.dFeelingTitle or nil, frame.dFeelings[slot], slot == 1 and 10 or nil)
	end
	frame.dPreset = W.Button(card, { kind = "outlined", height = W.HEIGHT.small, tip = function() return NS:L("rel_feeling_preset_tip") end,
		onClick = function() if subject then R:ApplyFeelingPreset(subject.kind, subject.key) end end })
	form:Add({ items = { frame.dPreset } })

	-- how the user sees them (traits and role), then the note and the tags
	card, form = Section("psychology")
	frame.dSees, frame.dTraits, frame.dTraitTitles = card, {}, {}
	for _, trait in ipairs(TRAITS) do
		frame.dTraitTitles[trait] = Caption(card)
		frame.dTraits[trait] = W.Select(card, { width = FIELD_W, tip = function() return NS:L("rel_trait_tip") end,
			onSelect = function(value)
				local s = subject
				if s then NS.Interlocutor:SetTrait(s.kind, s.key, trait, value ~= "unknown" and value or nil) end
				RelationsFrame:Refresh()
			end })
		Field(frame.dTraitTitles[trait], frame.dTraits[trait])
	end
	local function Wide(title, box)
		form:Add({ text = title, gap = 8 })
		form:Add({ control = box, want = 2000, least = 100, resize = function(w) box:SetWidth(w) end })
	end
	frame.dNoteTitle = Caption(card)
	frame.dNote = SavedField(card, EDITS[2], FIELD_W, R.NOTE_LEN, "rel_edit_tip")
	Wide(frame.dNoteTitle, frame.dNote)
	frame.dTagsTitle = Caption(card)
	frame.dTags = SavedField(card, EDITS[3], FIELD_W, 160, "rel_edit_tip")
	Wide(frame.dTagsTitle, frame.dTags)
	W.FormKeys({ frame.dCustom, frame.dNote, frame.dTags })   -- #502: Tab goes round them

	-- what the addon observed (players) or knows (NPCs: level, temperament, first meeting), never editable
	card, form = Section("visibility")
	frame.dSeen = card
	frame.dSeenLine = W.Text(card, "Body", "text-1")
	frame.dSeenFacts = W.Text(card, "Body", "text-2")
	form:Add({ text = frame.dSeenLine })
	form:Add({ text = frame.dSeenFacts })

	-- the actions on the person
	frame.sheetFoot = CreateFrame("Frame", nil, sheet)
	frame.sheetFoot:SetPoint("BOTTOMLEFT", sheet, "BOTTOMLEFT", sheet.pad, 16)
	local function Action(tip, onClick, opts)
		return W.Button(sheet, { kind = "danger", height = W.HEIGHT.small, icon = opts and opts.icon, tip = tip, onClick = onClick })
	end
	frame.dForget = Action(function() return NS:L("rel_forget_tip") end, function()
		local s = subject
		if not s or s.kind ~= "player" then return end
		local key = s.key
		frame.dialog:Ask({ title = NS:L("rel_forget_dlg"), text = NS:L("rel_forget_tip"), confirm = NS:L("rel_forget"),
			cancel = NS:L("dlg_cancel"), danger = true, onConfirm = function()
				R:ForgetObservations(key)
				Say("rel_toast_forgot")
				RelationsFrame:Refresh()
			end })
	end)
	-- ADR 0061: the beloved's detail has End the romance (a danger button and a Dialog that says what happens)
	frame.dEndRomance = Action(function() return NS:L("rel_rom_end_tip") end, function()
		local s = subject
		local Ro = NS.Romance
		if not (s and s.kind == "npc" and Ro and Ro:Beloved() == s.key) then return end
		frame.dialog:Ask({ title = NS:L("rel_rom_end_dlg"), text = NS:L("rel_rom_end_text", R:DisplayName("npc", s.key), Ro.config.breakup.restDays),
			confirm = NS:L("rel_rom_end"), cancel = NS:L("dlg_cancel"), danger = true, onConfirm = function()
				if Ro:BreakUp() then Say("rel_toast_romance_ended") end
				RelationsFrame:Refresh()
			end })
	end)
	frame.dDelete = Action(function()
		return R:Sharing() and subject and subject.kind == "player" and NS:L("rel_delete_shared_tip") or nil
	end, function()
		local s = subject
		if not s then return end
		local shared = R:Sharing() and s.kind == "player"
		frame.dialog:Ask({ title = NS:L("rel_delete_dlg"), text = NS:L(shared and "rel_delete_shared_tip" or "rel_delete_dlg_text"),
			confirm = NS:L("rel_delete"), cancel = NS:L("dlg_cancel"), danger = true, onConfirm = function()
				RelationsFrame:RemoveSubject()
				Say("rel_toast_removed")
			end })
	end, { icon = "person_off" })
end

local OPTIONS = {
	{ "npcAuto", "rel_opt_npc" }, { "proposePlayers", "rel_opt_propose" }, { "autoRegisterPlayers", "rel_opt_auto" },
	{ "attraction", "rel_opt_attraction" }, { "recognizeTarget", "rel_opt_target" }, { "levelNotices", "rel_opt_levels" },
	{ "promiseNotices", "rel_opt_promises" }, { "favours", "rel_opt_favours" }, { "nicknames", "rel_opt_nicknames" },
	{ "localNotices", "rel_opt_local" }, { "eternalGrudge", "rel_opt_grudge" }, { "hostilityNotices", "rel_opt_hostility" },
	{ "companion", "rel_opt_companion" }, { "letters", "rel_opt_letters" }, { "guidAid", "rel_opt_guid" },
}
-- the consents of this window and the question each one keeps open (#178)
local CONSENTS = { { "sharePlayers", "rel_opt_share", "share" }, { "proximity", "rel_opt_proximity", "proximity" } }

-- the cards of the switches, by what they are about (#492)
local GROUPS = {
	{ title = "rel_opts_npcs", icon = "forum", "npcAuto", "favours", "nicknames", "attraction", "eternalGrudge" },
	{ title = "rel_opts_players", icon = "person_search", "proposePlayers", "autoRegisterPlayers", "recognizeTarget", "guidAid" },
	{ title = "rel_opts_notices", icon = "record_voice_over", "levelNotices", "promiseNotices", "localNotices", "hostilityNotices", "companion", "letters" },
}

-- the options: the cards of switches, then the two consents with what they do and the privacy note. A consent asks first (the
-- warning, then the confirmation after a moment): its switch stays off until the answer, and the words next to it say so.
local function BuildOptions(v)
	frame.optionsPage = W.ScrollArea(v)
	frame.optionsPage:SetAllPoints(v)
	local body = frame.optionsPage.body
	frame.options, frame.optionCards = {}, {}
	local function Row(card, form, opt, ask)
		local o = { key = opt[1], text = opt[2] }
		o.label = Caption(card)
		o.switch = W.Switch(card, { ask = ask, tip = function() return NS:L(opt[2] .. "_tip") end, words = function(on)
			local state = not on and opt[3] and NS.Consent:State(opt[3])
			if state == "reading" or state == "ready" then return NS:L("consent_off_" .. state) end
			return NS:L(on and "on" or "off")
		end })
		form:Add({ label = o.label, control = o.switch, want = function() return 50 + math.ceil(o.switch.word:GetStringWidth() or 0) end })
		frame.options[#frame.options + 1] = o
	end
	local byKey = {}
	for _, opt in ipairs(OPTIONS) do byKey[opt[1]] = opt end
	for i, group in ipairs(GROUPS) do
		local card = W.Card(body, { icon = group.icon })
		local form = W.Form(card)
		for _, key in ipairs(group) do
			Row(card, form, byKey[key], function()
				R:ChangeSetting(key)
				RelationsFrame:Refresh()
			end)
		end
		frame.optionCards[i] = card
	end
	local card = W.Card(body, { icon = "privacy_tip" })
	local form = W.Form(card)
	frame.askCard = card
	for _, opt in ipairs(CONSENTS) do
		Row(card, form, opt, function()
			-- #178: on in two steps, off in one
			if opt[1] ~= "sharePlayers" then R:ChangeSetting(opt[1])
			elseif R:Setting("sharePlayers") then R:StopSharing() else R:StartSharing() end
			RelationsFrame:Refresh()
		end)
	end
	frame.warning = W.Text(card, "Body", "text-1")               -- the warning of the consent being asked, under its switch
	frame.optionsHint = W.Text(card, "body-small", "text-2")     -- what the two consents do, then the privacy note
	frame.privacy = W.Text(card, "body-small", "text-2")
	for _, fs in ipairs({ frame.warning, frame.optionsHint, frame.privacy }) do form:Add({ text = fs, gap = 8 }) end
	frame.optionCards[#frame.optionCards + 1] = card
end

local function Build(host)
	frame = host
	RelationsFrame.frame = host
	frame.views = {}
	for _, v in ipairs({ { "list", BuildList }, { "people", BuildPeople }, { "options", BuildOptions } }) do
		local f = CreateFrame("Frame", nil, frame)
		f:SetAllPoints(frame)
		f:Hide()
		frame.views[v[1]] = f
		v[2](f)
	end
	BuildDetail(frame.views.list)
	-- a question that opens (after the pause for reading) or expires changes the words without a click (#178)
	NS.Consent:OnChange(function() RelationsFrame:Refresh() end)
end

---------------------------------------------------------------------------
-- Drawing
---------------------------------------------------------------------------
local shownFilter   -- what the list showed: another filter starts from the top, the same one keeps its place (#371)

-- the filters over a list `room` wide: the chips and the menu, the search field after them, or on another line
local function PlaceFilters(v, room, top)
	Put(frame.kindRow, v, 0, top)
	local x, y = frame.kindRow:GetWidth() + 12, top
	if x + 160 > room then x, y = 0, y + W.HEIGHT.small + 8 end
	frame.labelSelect:SetWidth(math.min(200, room - x))
	Put(frame.labelSelect, v, x, y)
	x = x + frame.labelSelect:GetWidth() + 12
	if x + 140 > room then x, y = 0, y + W.HEIGHT.small + 8 end
	local w = math.min(240, room - x)
	frame.search:SetWidth(w)
	Put(frame.search, v, x == 0 and 0 or room - w, y)
	return y + W.HEIGHT.small + 8
end

local function DrawTable(room)
	local v, st = frame.views.list, R:Stats()
	frame.intro:SetText(NS:L("rel_intro"))
	Put(frame.intro, v, 0, 0)
	local top = W.TextHeight(frame.intro, room) + 10
	frame.kindRow:SetItems({ { id = "all", text = NS:L("rel_filter_all") }, { id = "npc", text = NS:L("rel_filter_npcs") },
		{ id = "player", text = NS:L("rel_filter_players") } }, filter.kind or "all")
	local labels = { { id = "any", text = NS:L("rel_filter_label_any") } }
	for i, id in ipairs(R:LabelIds()) do labels[i + 1] = { id = id, text = NS:L("rel_filter_label", R:LabelName(id)) } end
	frame.labelSelect:SetChoices(labels)
	frame.labelSelect:Select(filter.label or "any")
	frame.search:SetHint(NS:L("rel_search"))
	top = PlaceFilters(v, room, top)
	frame.stats:SetText(NS:L("rel_summary", st.npcs, st.players, st.candidates))
	frame.export:SetText(NS:L("rel_export"))
	frame.reset:SetText(NS:L("rel_reset"))
	frame.listFoot:SetSize(room, 1)
	local foot = W.Foot(frame.listFoot, frame.stats, { frame.reset, frame.export }, room)
	local t = frame.listTable
	t:ClearAllPoints()
	t:SetPoint("TOPLEFT", v, "TOPLEFT", 0, -top)
	t:SetPoint("BOTTOMRIGHT", v, "BOTTOMLEFT", room, foot)
	local titles = {}
	for _, col in ipairs(t.columns) do titles[col.id] = NS:L("rel_col_" .. col.id) end
	t:SetTitles(titles)
	t:SetEmptyText(NS:L((filter.kind or filter.label or filter.text ~= "") and "rel_empty_filter" or "rel_empty"))
	local now = ("%s|%s|%s"):format(tostring(filter.kind), tostring(filter.label), filter.text)
	t:SetData(R:Rows({ kind = filter.kind, label = filter.label, text = filter.text }), now ~= shownFilter)
	shownFilter = now
end

local function DrawPeople(width)
	local v = frame.views.people
	frame.addLabel:SetText(NS:L("rel_add_player"))
	frame.addBox:SetHint(NS:L("rel_add_hint"))
	frame.addBtn:SetText(NS:L("rel_add_btn"))
	frame.peopleNote:SetText(NS:L("rel_people_note"))
	frame.addLabel:SetWidth(0)
	local x = math.ceil(frame.addLabel:GetStringWidth() or 0) + 12
	Put(frame.addLabel, v, 0, 8)
	local top = 0
	if x + 200 + 8 + frame.addBtn:GetWidth() > width then x, top = 0, 28 end
	Put(frame.addBox, v, x, top)
	frame.addBox:SetWidth(math.min(300, width - x - 8 - frame.addBtn:GetWidth()))
	top = top + W.HEIGHT.small + 6
	Put(frame.addSaid, v, x, top)
	top = top + math.max((frame.addSaid:GetText() or "") ~= "" and W.TextHeight(frame.addSaid, width - x) or 0, 16) + 6
	Put(frame.peopleNote, v, 0, top)
	top = top + W.TextHeight(frame.peopleNote, width) + 10
	-- the questions about identity (#112) come first: the user is asked, and nothing changes until they answer
	local data = {}
	for _, c in ipairs(R:IdentityList()) do
		data[#data + 1] = { cand = c, source = "",
			text = c.kind == "renamed" and NS:L("rel_id_renamed", R.ShownName(c.key), R.ShownName(c.newKey))
				or NS:L("rel_id_guid", R.ShownName(c.key)) }
	end
	for _, c in ipairs(R:Candidates()) do
		data[#data + 1] = { cand = c, text = R.ShownName(c.key), source = NS:L("rel_src_" .. c.source) }
	end
	local t = frame.peopleTable
	t:ClearAllPoints()
	t:SetPoint("TOPLEFT", v, "TOPLEFT", 0, -top)
	t:SetPoint("BOTTOMRIGHT", v, "BOTTOMRIGHT", 0, 0)
	t:SetTitles({ name = NS:L("rel_col_name"), source = NS:L("rel_col_source") })
	t:SetEmptyText(NS:L("rel_no_candidates"))
	t:SetData(data)
end

local function DrawOptions(width)
	for _, o in ipairs(frame.options) do
		o.label:SetText(NS:L(o.text))
		o.switch:SetOn(R:Setting(o.key), true)
	end
	for i, group in ipairs(GROUPS) do frame.optionCards[i]:SetTitle(NS:L(group.title)) end
	frame.askCard:SetTitle(NS:L("rel_opts_ask"))
	local text
	for _, c in ipairs(CONSENTS) do
		if NS.Consent:IsOpen(c[3]) then text = NS:L("consent_" .. c[3] .. "_text") end
	end
	frame.warning:SetText(text or "")
	frame.optionsHint:SetText(NS:L("rel_options_hint"))
	frame.privacy:SetText(NS:L("rel_privacy"))
	frame.optionsPage:SetContentHeight(W.Grid(frame.optionsPage.body, frame.optionCards, width - W.SCROLL_LANE) + 4)
end

-- what the addon observed of a player, or knows of an NPC: the key of the title, a line, the facts
local function SeenTexts(s, rec, info)
	if s.kind ~= "player" then
		-- N2 (#214): the visible level, the temperament, the first meeting; ADR 0061: the stage of a romance; N3 (#215): the private
		-- vow; N4 (#216): the word given to the NPC; N5 (#217): the nickname and the favours; N6 (#218): their town, your title
		-- there and their rivals; N1 (#213): the grudge, the hearth, a betrayal their town remembers
		local facts = { R:MetText(rec, Stamp) }
		for _, text in ipairs({ NS.Romance and NS.Romance:Text(s.key, rec) or "", R:VowText(rec), R:PromiseText(s.key, rec), R:FavourText(rec),
			R:TownText(s.key, rec), R:FoeText(s.key, rec) }) do
			if text ~= "" then facts[#facts + 1] = text end
		end
		return "rel_section_npc", R:LevelText(info) .. "\n" .. R:TemperText(s.key, rec), table.concat(facts, "\n")
	end
	local seen, facts = R.SeenOf(rec), {}
	for i = #(seen.facts or {}), 1, -1 do
		local f = seen.facts[i]
		local kind = NS:L("rel_enc_" .. f.k)
		facts[#facts + 1] = NS:L("rel_seen_fact", Stamp(f.t), kind == "rel_enc_" .. f.k and f.k or kind, f.z and ("  (" .. f.z .. ")") or "")
	end
	if (seen.count or 0) == 0 and #facts == 0 then return "rel_section_seen", NS:L("rel_seen_none"), "" end
	return "rel_section_seen", NS:L("rel_seen_line", Stamp(seen.first), Stamp(seen.last), R:EncountersText(rec)),
		#facts > 0 and (NS:L("rel_seen_facts") .. "\n" .. table.concat(facts, "\n")) or ""
end

-- the part of what the user chose: the axes in use, the label, the feelings
local function FillUser(user, info)
	frame.dUser:SetTitle(NS:L("rel_section_user"))
	local active = {}
	for _, a in ipairs(R:ActiveAxes()) do active[a.id] = true end
	for _, row in ipairs(axisRows) do
		row.active = active[row.axis] == true
		if row.active then
			local value = info.axes[row.axis] or 0
			row.label:SetText(R:AxisName(row.axis))
			row.slider:SetQuiet(value)
			row.value:SetText(tostring(math.floor(value + 0.5)))
		end
	end
	frame.dLabelTitle:SetText(NS:L("rel_label"))
	local labels = { { id = "auto", text = NS:L("rel_label_auto", info.derived and R:LabelName(info.derived) or "?") } }
	for i, id in ipairs(R:LabelIds()) do labels[i + 1] = { id = id, text = R:LabelName(id) } end
	-- a label in the user's own words is in the box under the menu; the menu shows it too, with nothing chosen
	local own = user.label and not R.labelById[user.label] and user.label or nil
	frame.dLabel:SetHint(own)
	frame.dLabel:SetChoices(labels)
	frame.dLabel:Select(not own and (user.label or "auto") or nil)
	frame.dCustom:SetHint(NS:L("rel_custom_hint"))
	if not frame.dCustom:HasFocus() then frame.dCustom:SetText(own or "") end   -- a box being typed in keeps its draft (#184)

	-- the second feeling and the typical axes need a first one: the field says so (#458)
	local first = info.feelings[1] ~= nil
	frame.dFeelingTitle:SetText(NS:L("rel_feeling"))
	for slot, sel in ipairs(frame.dFeelings) do
		local list = { { id = "none", text = NS:L("rel_feeling_none") } }
		for _, f in ipairs(R.feelings) do
			if f.id ~= info.feelings[3 - slot] then list[#list + 1] = { id = f.id, text = R:FeelingName(f.id) } end
		end
		sel:SetHint(NS:L("rel_feeling_first"))
		sel:SetChoices(list)
		sel:Select((slot == 1 or first) and (info.feelings[slot] or "none") or nil)
		sel:SetEnabled(slot == 1 or first)
	end
	frame.dPreset:SetText(NS:L("rel_feeling_preset"))
	frame.dPreset:SetEnabled(first)
end

local function DrawSheet(rec, width)
	local s, sheet = subject, frame.sheet
	local user, info = R.UserOf(rec), R:Resolve(s.kind, rec)
	sheet:ClearAllPoints()
	sheet:SetPoint("TOPRIGHT", frame.views.list, "TOPRIGHT", 0, 0)
	sheet:SetPoint("BOTTOMRIGHT", frame.views.list, "BOTTOMRIGHT", 0, 0)
	sheet:SetWidth(width)
	local inner = width - 2 * sheet.pad
	frame.dTitle:SetText(("%s  %s"):format(R:DisplayName(s.kind, s.key), Muted("(" .. NS:L("rel_kind_" .. s.kind) .. ")")))
	frame.dSummary:SetText(("%s: %s   %s: %s (%d)"):format(NS:L("rel_col_label"), info.text, NS:L("rel_col_disposition"),
		info.dispositionText, math.floor(info.dispositionValue + 0.5)))
	frame.dScope:SetChoices({ { id = "shared", text = NS:L("rel_scope_btn_shared") }, { id = "character", text = NS:L("rel_scope_btn_character") } })
	if s.kind == "player" and R:Sharing() then frame.dScope:Select(R:ScopeOf(s.key) == "shared" and "shared" or "character") end
	FillUser(user, info)

	frame.dSees:SetTitle(NS:L("rel_traits_title"))
	for trait, sel in pairs(frame.dTraits) do
		local value, auto = NS.Interlocutor:GetUserTrait(s.kind, s.key, trait)
		frame.dTraitTitles[trait]:SetText(NS.Traits.Name(trait))
		local list = { { id = "unknown", text = NS:L("rel_trait_unknown") } }
		for i, v in ipairs(NS.Traits.defs[trait].values) do
			local text = NS.Traits.ValueName(trait, v)
			if auto and v == value then text = ("%s (%s)"):format(text, NS:L("rel_trait_auto")) end
			list[i + 1] = { id = v, text = text }
		end
		sel:SetChoices(list)
		sel:Select(value or "unknown")
	end
	frame.dNoteTitle:SetText(NS:L("rel_note"))
	if not frame.dNote:HasFocus() then
		frame.dNote:SetMaxLetters(math.max(R.NOTE_LEN, #(user.note or "")))   -- a note joined from two records is longer (ADR 0070)
		frame.dNote:SetText(user.note or "")
	end
	frame.dTagsTitle:SetText(NS:L("rel_tags"))
	if not frame.dTags:HasFocus() then frame.dTags:SetText(user.tags and table.concat(user.tags, ", ") or "") end

	local title, line, facts = SeenTexts(s, rec, info)
	frame.dSeen:SetTitle(NS:L(title))
	frame.dSeenLine:SetText(line)
	frame.dSeenFacts:SetText(facts)

	-- the actions: Forget observations (players), End the romance (the beloved), Remove person
	frame.dForget:SetText(NS:L("rel_forget"))
	frame.dEndRomance:SetText(NS:L("rel_rom_end"))
	frame.dDelete:SetText(NS:L("rel_delete"))
	frame.dForget:SetShown(s.kind == "player")
	frame.dEndRomance:SetShown(s.kind == "npc" and NS.Romance ~= nil and NS.Romance:Beloved() == s.key)
	local acts = {}
	for _, b in ipairs({ frame.dForget, frame.dEndRomance, frame.dDelete }) do if b:IsShown() then acts[#acts + 1] = b end end
	local foot = W.Flow(frame.sheetFoot, acts, inner, 0, 0)
	frame.sheetFoot:SetSize(inner, foot)

	local header = 16 + W.TextHeight(frame.dTitle, inner - 40) + 4 + W.TextHeight(frame.dSummary, inner) + 12
	frame.page:ClearAllPoints()
	frame.page:SetPoint("TOPLEFT", sheet, "TOPLEFT", sheet.pad, -header)
	frame.page:SetPoint("BOTTOMRIGHT", sheet, "BOTTOMRIGHT", -sheet.pad + W.SCROLL_LANE, 16 + foot + 12)
	frame.page:SetContentHeight(W.Grid(frame.page.body, frame.cards, inner) + 4)
end

local LIST_PARTS = { "intro", "kindRow", "labelSelect", "search", "listTable", "stats", "export", "reset" }

local function DrawList(width)
	local rec = subject and R:Get(subject.kind, subject.key)
	if not rec then subject = nil end   -- the person is gone: the list alone
	local beside = width >= BESIDE
	local list = not rec or beside
	for _, key in ipairs(LIST_PARTS) do frame[key]:SetShown(list) end
	if list then DrawTable(rec and width - SHEET_W - 16 or width) end
	frame.sheet:SetShown(rec ~= nil)
	if rec then DrawSheet(rec, beside and SHEET_W or width) end
end

local function Draw(page, width)
	for name, v in pairs(frame.views) do v:SetShown(name == page) end
	if page == "people" then DrawPeople(width) elseif page == "options" then DrawOptions(width) else DrawList(width) end
end

Shell:Register({ id = "relations", label = "nav_relations", icon = "handshake", build = Build, draw = Draw,
	pages = function()
		local st = R:Stats()
		return {
			{ id = "list", label = NS:L("rel_tab_list"), icon = "list" },
			{ id = "people", label = NS:L("rel_tab_people"), icon = "person_search", badge = st.candidates + st.identity },   -- what waits
			{ id = "options", label = NS:L("rel_tab_options"), icon = "tune" },
		}
	end,
	leave = function()   -- what was typed is kept (#184), the person is closed
		CommitEdits()
		subject = nil
	end })

---Draws the page again, when it is on screen.
function RelationsFrame:Refresh() Shell:Redraw("relations") end
NS.Changes:Listen("relationships", function() RelationsFrame:Refresh() end)

---------------------------------------------------------------------------
-- Actions (the same as the buttons: the tests and the commands call them directly)
---------------------------------------------------------------------------
---Opens the sheet of a person beside the list.
---@param kind AURelationKind
---@param key integer|string
---@return boolean
function RelationsFrame:SelectSubject(kind, key)
	if not R:Get(kind, key) then return false end
	if not self:IsOpen() or Shell:PageOf("relations") ~= "list" then
		if not Shell:Open("relations", "list") then return false end
	end
	-- a draft typed for the person on screen stays with that person, never with the next one (#184)
	CommitEdits()
	local s = subject
	if not (s and s.kind == kind and s.key == key) then frame.page:SetOffset(0) end   -- another person: from the top
	subject = { kind = kind, key = key }
	if frame.dialog:IsShown() then frame.dialog:Hide() end
	self:Refresh()
	return true
end

---Back to the list alone.
function RelationsFrame:CloseSubject()
	CommitEdits()
	subject = nil
	self:Refresh()
end

---The user chooses to add a player (a candidate or a name that was typed): the only way in.
---@param name string
---@return boolean ok
function RelationsFrame:AddPlayer(name)
	local rec, why = R:AddPlayer(name, "user")
	if rec and why ~= "exists" then
		local shown = R.ShownName(R.PlayerKey(name) or name)
		NS:Print(NS:L("rel_added", shown))
		Say("rel_toast_added", shown)
		if frame then
			frame.addBox:SetText("")
			frame.addSaid:SetText("")
		end
		self:Refresh()
		return true
	end
	local said = NS:L(why == "exists" and "rel_exists" or "rel_add_failed",
		why == "exists" and R.ShownName(R.PlayerKey(name)) or name, NS:L("rel_why_" .. tostring(why)))
	NS:Print(said)
	-- #507: the reason stays on the page, under the field, until the name changes
	if frame then
		W.Say(frame.addSaid, said, why == "exists" and "warn" or "err")
		self:Refresh()
	end
	return false
end

---The user answers a question about a person's identity (#112) with a click: yes changes the record, no leaves it.
function RelationsFrame:AnswerIdentity(key, yes)
	if yes then
		local ok, why = R:AcceptIdentity(key)
		NS:Print(ok and NS:L("rel_id_accepted", R.ShownName(key)) or NS:L("rel_id_failed", R.ShownName(key), NS:L("rel_id_why_" .. tostring(why))))
	else
		R:KeepIdentity(key)
	end
	self:Refresh()
	return true
end

function RelationsFrame:RemoveSubject()
	local s = subject
	subject = nil
	if s then R:Remove(s.kind, s.key) end
	self:Refresh()
end

---@return boolean
function RelationsFrame:IsOpen() return Shell:IsOn("relations") end

---@return string? view list | people | options | detail (the list with a person open)
function RelationsFrame:CurrentView()
	if not frame then return nil end
	return subject and "detail" or Shell:PageOf("relations")
end

---@param where? "list"|"people"|"options"|{kind: string, key: any}
---@return boolean opened
function RelationsFrame:Open(where)
	if type(where) == "table" then
		if not Shell:Open("relations", "list") then return false end
		if not self:SelectSubject(where.kind, where.key) then self:CloseSubject() end
		return true
	end
	if where and self:IsOpen() and subject then self:CloseSubject() end
	return Shell:Open("relations", where)
end

function RelationsFrame:Close()
	if self:IsOpen() then Shell:Close() end
end

---Opens the window on Relationships, or closes it. false if it cannot be built (the commands fall back to text).
---@return boolean handled
function RelationsFrame:Toggle() return Shell:Toggle("relations") end

---The relationships as a text to select and copy.
---@return boolean opened
function RelationsFrame:ShowExport() return Shell:ShowExport(R:ExportText(), "rel_export") end
