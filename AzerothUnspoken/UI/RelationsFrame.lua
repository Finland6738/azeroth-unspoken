-- Azeroth Unspoken: the "Relationships" window (S6b, GDD §7.4, §12.2).
-- Three tabs and a detail: the list (a sortable table, filtered by NPCs / players, by label and by name), the people met
-- (suggestions of the system: they join the list only with a click of the user), the options (automatic NPCs,
-- attraction, register by itself, suggestions, recognition, shared list) and the detail of one relationship, with
-- sliders for the axes, label, note, tags and the pickers of the traits and role of the other person (#37). At the
-- bottom, the text export. It opens with /au relationships or from the journal.
-- No chat or whisper content is shown or saved: only names, axes, notes and tags chosen by the user.
-- The detail of a player has two sections (#107): "What you chose" (axes, label, feelings, note, tags, traits: only the
-- user changes them) and "What the addon observed" (encounters by kind, last facts, no texts), with two distinct
-- actions: "Forget observations" and "Remove person".
-- The label, note and tags boxes save when they lose focus, to the person they were opened for (#184).
-- UI-AC2: the widgets of Azeroth Accord's kit. Every view is a frame of its own under the tabs: the list (chips for the kind, a menu
-- for the label, a search field, a sortable W.DataTable), the people met (a name field that says on the page why a name cannot be
-- added, #507, and their table), the detail and the options (cards in a W.ScrollArea, so nothing is cut whatever the language). A
-- choice of one among many is a W.Select (#491), an on/off setting a W.Switch with its state in words (#493), a consent the same
-- switch, which asks first. The actions that cannot be undone ask through the W.Dialog and their result is said by the W.Snackbar.
-- UI-AC3 puts the detail in a side sheet beside the list.
local ADDON, NS = ...
local W = NS.Widgets
local R = NS.Relationships
local Theme = NS.Theme

---@class AURelationsFrame
local RelationsFrame = NS:RegisterModule("relationsframe")
NS.RelationsFrame = RelationsFrame

local WIDTH, HEIGHT = 860, 640   -- every view; at most 680 units, so it fits a 768-unit screen (#172)
local INNER = WIDTH - 32         -- usable width between the 16-unit margins
local FOOT = 88                  -- the lists end this high above the bottom: the summary and the buttons are under them
-- the person's traits and role in the detail (source 1 of the profile, Systems/Interlocutor.lua)
local TRAITS = { "role", "temperament", "morality", "goals", "speech" }
local PAGE_W = INNER - W.SCROLL_LANE - 4          -- the cards of the detail and of the options
local COL_W = (PAGE_W - 12) / 2                   -- two columns of them
local ROW, CAPTION_W = 36, 120                    -- a line of a card: a control 32 high; its caption
local FIELD_W = COL_W - 2 * W.CARD_PAD - CAPTION_W

local frame
local axisRows = {}
local view = { name = "list", subject = nil }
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
local function Place(widget, parent, x, y)
	widget:SetPoint("TOPLEFT", parent, "TOPLEFT", x, -y)
	return widget
end

-- the caption of a control 32 high at `y`, on one line
local function Caption(parent, x, y, width)
	local fs = Place(W.Text(parent, "BodyMedium", "text-1"), parent, x, y + 8)
	fs:SetWidth(width)
	if fs.SetWordWrap then fs:SetWordWrap(false) end
	return fs
end

-- a short result in the window's snackbar (nothing if the window is not built)
local function Say(key, ...)
	if frame then frame.snackbar:Say(NS:L(key, ...)) end
end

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
	local s = box.owner or view.subject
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
			local s = view.subject
			box.owner = s and { kind = s.kind, key = s.key } or nil
		end,
		onBlur = function() if box.owner then Commit(box, edit) end end,
		onEscape = function()
			local saved = SavedText(edit, box.owner or view.subject)
			box.owner = nil
			if saved then box:SetText(saved) end
		end })
	return box
end

---Saves the drafts of the detail and takes the keyboard from every box (before any change of view).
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

-- the table of the list: name, type, label, disposition, last seen, number of encounters. The order of a column is
-- the one of its value (a name without case, the disposition's number, the date, the count); the sorted column is
-- in accent-text with an arrow.
local function ListColumns()
	return {
		{ id = "name", flex = 1, text = function(d) return d.name end },
		{ id = "kind", width = 84, text = function(d) return NS:L("rel_kind_" .. d.kind) end, value = function(d) return d.kind end },
		{ id = "label", width = 130, text = function(d) return d.info.text end },
		{ id = "disposition", width = 150,
			text = function(d) return ("%s (%d)"):format(d.info.dispositionText, math.floor(d.info.dispositionValue + 0.5)) end,
			value = function(d) return d.info.dispositionValue end },
		{ id = "last", width = 112, mono = true, text = function(d) return Stamp(R.SeenOf(d.rec).last) end,
			value = function(d) return R.SeenOf(d.rec).last end },
		{ id = "count", width = 124, mono = true, align = "RIGHT", text = function(d) return tostring(R.SeenOf(d.rec).count or 0) end,
			value = function(d) return R.SeenOf(d.rec).count or 0 end },
	}
end

-- the list: the kind (chips, one chosen), the label (a menu), the name (a search field), the table
local function BuildList(v)
	frame.kindRow = Place(W.ChipRow(v, function(id)
		filter.kind = id ~= "all" and id or nil
		RelationsFrame:Refresh()
	end), v, 0, 0)
	frame.labelSelect = W.Select(v, { width = 200, onSelect = function(id)
		filter.label = id ~= "any" and id or nil
		RelationsFrame:Refresh()
	end })
	frame.labelSelect:SetPoint("LEFT", frame.kindRow, "RIGHT", 12, 0)
	frame.search = W.EditBox(v, { search = true, letters = 32, clearTip = function() return NS:L("field_clear_tip") end,
		onChange = function(text, byUser)
			if not byUser then return end
			filter.text = text
			RelationsFrame:Refresh()
		end })
	frame.search:SetPoint("TOPRIGHT", v, "TOPRIGHT", 0, 0)
	-- a click on a row opens the person; a cut cell ends with dots and the tooltip has the whole row (#180)
	frame.listTable = W.DataTable(v, ListColumns(), { rowHeight = 32, memory = "relations.list", sort = { "last", true },
		emptyIcon = "handshake", emptyAction = { text = function() return NS:L("rel_add_player") end,
			onClick = function() RelationsFrame:ShowView("people") end },
		onRowClick = function(d) RelationsFrame:SelectSubject(d.kind, d.key) end, tip = RowTip })
	frame.listTable:SetPoint("TOPLEFT", v, "TOPLEFT", 0, -40)
	frame.listTable:SetPoint("BOTTOMRIGHT", v, "BOTTOMRIGHT", 0, 0)
end

-- the people met: a person to add by name, then the table of the suggestions (and the questions about a changed identity)
local function BuildPeople(v)
	frame.addLabel = Caption(v, 0, 0, 130)
	local function AddTyped()
		local name = frame.addBox:GetText()
		if name ~= "" then RelationsFrame:AddPlayer(name) end
	end
	frame.addBox = Place(W.EditBox(v, { width = 260, letters = 48, onEnter = AddTyped,
		onChange = function(_, byUser) if byUser then frame.addSaid:SetText("") end end }), v, 138, 0)
	frame.addBtn = W.Button(v, { height = W.HEIGHT.small, icon = "person_add", onClick = AddTyped })
	frame.addBtn:SetPoint("LEFT", frame.addBox, "RIGHT", 8, 0)
	-- #507: why a name was not added, on the page under the field and not only in chat
	frame.addSaid = Place(W.Text(v, "Small", "text-2"), v, 138, 38)
	frame.addSaid:SetWidth(INNER - 138)
	frame.peopleNote = Place(W.Text(v, "Small", "text-2"), v, 0, 60)
	frame.peopleNote:SetWidth(INNER)
	-- a row is a suggested person, or (#112) a question about a listed person's identity: the first button says yes, the other no
	frame.peopleTable = W.DataTable(v, {
		{ id = "name", flex = 1, text = function(d) return d.text end },
		{ id = "source", width = 230, text = function(d) return d.source end },
		{ id = "acts", width = 76, sortable = false, text = function() return "" end },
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

-- a person: what the user chose on the left, how the user sees them on the right, what the addon observed under both
local function BuildDetail(v)
	frame.dTitle = Place(W.Text(v, "title-large", "text-1"), v, 0, 2)
	frame.dTitle:SetWidth(INNER - 260)
	if frame.dTitle.SetWordWrap then frame.dTitle:SetWordWrap(false) end
	frame.dSummary = Place(W.Text(v, "Body", "text-2"), v, 0, 26)
	frame.dSummary:SetWidth(INNER - 260)
	if frame.dSummary.SetWordWrap then frame.dSummary:SetWordWrap(false) end
	-- #114: with the shared list on, whose choices count for this person (one list for the account, or this character's own)
	frame.dScope = W.Select(v, { width = 250, tip = function() return NS:L("rel_scope_tip") end, onSelect = function(scope)
		local s = view.subject
		if s and s.kind == "player" then
			local ok, why = R:SetScope(s.key, scope)
			if not ok and why == "limit" then Say("rel_scope_limit", R.MAX_PLAYERS) end
		end
		RelationsFrame:Refresh()   -- here and below: a choice that was refused is drawn back
	end })
	frame.dScope:SetPoint("TOPRIGHT", v, "TOPRIGHT", 0, -6)
	frame.page = W.ScrollArea(v)
	frame.page:SetPoint("TOPLEFT", v, "TOPLEFT", 0, -52)
	frame.page:SetPoint("BOTTOMRIGHT", v, "BOTTOMRIGHT", 0, 0)
	local body, x = frame.page.body, W.CARD_PAD

	-- the axes, the label and the feelings
	local card = W.Card(body, { width = COL_W, icon = "tune" })
	frame.dUser = card
	for i, axis in ipairs(R.axes) do
		local row = { axis = axis.id }
		row.label = Caption(card, x, 0, CAPTION_W - 4)
		row.slider = W.Slider(card, FIELD_W - 44, axis.min, axis.max, function(value, final)
			row.value:SetText(tostring(value))
			if final and view.subject then R:SetAxis(view.subject.kind, view.subject.key, axis.id, value) end
		end, { step = R.SLIDER_STEP, buttons = true })
		row.slider:EnableMouseWheel(false)   -- the wheel scrolls the page: it must never change a person by accident
		row.minus, row.plus = row.slider.minus, row.slider.plus
		row.value = W.Text(card, "Mono", "accent-text", "RIGHT")
		row.value:SetWidth(40)
		W.Tooltip(row.slider, function() return { R:AxisName(axis.id), axis.help and (axis.help[NS:Lang()] or axis.help.en) or nil } end)
		axisRows[i] = row
	end
	frame.dLabelTitle = Caption(card, x, 0, CAPTION_W - 4)
	frame.dLabel = W.Select(card, { width = FIELD_W, tip = function() return NS:L("rel_label_tip") end, onSelect = function(id)
		local s = view.subject
		if s then R:SetLabel(s.kind, s.key, id ~= "auto" and id or nil) end
		RelationsFrame:Refresh()
	end })
	frame.dCustom = SavedField(card, EDITS[1], FIELD_W, R.LABEL_LEN, "rel_custom_tip")
	-- feelings in words (#109): two slots and the typical axes of the first, all chosen by the user
	frame.dFeelingTitle = Caption(card, x, 0, CAPTION_W - 4)
	frame.dFeelings = {}
	for slot = 1, 2 do
		frame.dFeelings[slot] = W.Select(card, { width = FIELD_W, tip = function() return NS:L("rel_feeling_tip") end, onSelect = function(id)
			local s = view.subject
			local rec = s and R:Get(s.kind, s.key)
			if not rec then return end
			local now = R.UserOf(rec).feeling or {}
			local list = { now[1], now[2] }
			list[slot] = id ~= "none" and id or nil
			R:SetFeelings(s.kind, s.key, list[1] and list or {})   -- without a first feeling there is no second
			RelationsFrame:Refresh()
		end })
	end
	frame.dPreset = W.Button(card, { kind = "outlined", height = W.HEIGHT.small, tip = function() return NS:L("rel_feeling_preset_tip") end,
		onClick = function() if view.subject then R:ApplyFeelingPreset(view.subject.kind, view.subject.key) end end })

	-- how the user sees them (traits and role), then the note and the tags
	local right = W.Card(body, { width = COL_W, icon = "psychology" })
	frame.dSees, frame.dTraits, frame.dTraitTitles = right, {}, {}
	local y = W.CARD_TOP
	for _, trait in ipairs(TRAITS) do
		frame.dTraitTitles[trait] = Caption(right, x, y, CAPTION_W - 4)
		frame.dTraits[trait] = Place(W.Select(right, { width = FIELD_W, tip = function() return NS:L("rel_trait_tip") end,
			onSelect = function(value)
				local s = view.subject
				if s then NS.Interlocutor:SetTrait(s.kind, s.key, trait, value ~= "unknown" and value or nil) end
				RelationsFrame:Refresh()
			end }), right, x + CAPTION_W, y)
		y = y + ROW
	end
	y = y + 4
	frame.dNoteTitle = Caption(right, x, y, COL_W - 32)
	frame.dNote = Place(SavedField(right, EDITS[2], COL_W - 32, R.NOTE_LEN, "rel_edit_tip"), right, x, y + 28)
	y = y + 68
	frame.dTagsTitle = Caption(right, x, y, COL_W - 32)
	frame.dTags = Place(SavedField(right, EDITS[3], COL_W - 32, 160, "rel_edit_tip"), right, x, y + 28)
	right:Fit(y + 60)
	W.FormKeys({ frame.dCustom, frame.dNote, frame.dTags })   -- #502: Tab goes round them

	-- what the addon observed (players) or knows (NPCs: level, temperament, first meeting), never editable
	frame.dSeen = W.Card(body, { width = PAGE_W, icon = "visibility", outlined = true })
	frame.dSeenLine = Place(W.Text(frame.dSeen, "Body", "text-1"), frame.dSeen, x, W.CARD_TOP)
	frame.dSeenLine:SetWidth(COL_W - 2 * x)
	frame.dSeenFacts = Place(W.Text(frame.dSeen, "Body", "text-2"), frame.dSeen, COL_W + 12 + x, W.CARD_TOP)
	frame.dSeenFacts:SetWidth(COL_W - 2 * x)

	-- the actions on the person, in the footer (the window's own Export and Forget everything are for the list)
	frame.dBack = W.Button(frame, { kind = "text", icon = "arrow_back", onClick = function() RelationsFrame:ShowView("list") end })
	frame.dForget = W.Button(frame, { kind = "danger", tip = function() return NS:L("rel_forget_tip") end, onClick = function()
		local s = view.subject
		if not s or s.kind ~= "player" then return end
		local key = s.key
		frame.dialog:Ask({ title = NS:L("rel_forget_dlg"), text = NS:L("rel_forget_tip"), confirm = NS:L("rel_forget"),
			cancel = NS:L("dlg_cancel"), danger = true, onConfirm = function()
				R:ForgetObservations(key)
				Say("rel_toast_forgot")
				RelationsFrame:Refresh()
			end })
	end })
	-- ADR 0061: the beloved's detail has End the romance (a danger button and a Dialog that says what happens)
	frame.dEndRomance = W.Button(frame, { kind = "danger", tip = function() return NS:L("rel_rom_end_tip") end, onClick = function()
		local s = view.subject
		local Ro = NS.Romance
		if not (s and s.kind == "npc" and Ro and Ro:Beloved() == s.key) then return end
		frame.dialog:Ask({ title = NS:L("rel_rom_end_dlg"), text = NS:L("rel_rom_end_text", R:DisplayName("npc", s.key), Ro.config.breakup.restDays),
			confirm = NS:L("rel_rom_end"), cancel = NS:L("dlg_cancel"), danger = true, onConfirm = function()
				if Ro:BreakUp() then Say("rel_toast_romance_ended") end
				RelationsFrame:Refresh()
			end })
	end })
	frame.dDelete = W.Button(frame, { kind = "danger", icon = "person_off", onClick = function()
		local s = view.subject
		if not s then return end
		local shared = R:Sharing() and s.kind == "player"
		frame.dialog:Ask({ title = NS:L("rel_delete_dlg"), text = NS:L(shared and "rel_delete_shared_tip" or "rel_delete_dlg_text"),
			confirm = NS:L("rel_delete"), cancel = NS:L("dlg_cancel"), danger = true, onConfirm = function()
				RelationsFrame:RemoveSubject()
				Say("rel_toast_removed")
			end })
	end, tip = function()
		return R:Sharing() and view.subject and view.subject.kind == "player" and NS:L("rel_delete_shared_tip") or nil
	end })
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

-- the options: a card of switches in two columns, then the two consents with what they do and the privacy note. A consent asks first
-- (the warning, then the confirmation after a moment): its switch stays off until the answer, and the words next to it say so.
local function BuildOptions(v)
	frame.optionsPage = W.ScrollArea(v)
	frame.optionsPage:SetAllPoints(v)
	local body, x = frame.optionsPage.body, W.CARD_PAD
	frame.options = {}
	local function Row(card, opt, cx, y, labelW, wordW, ask)
		local o = { key = opt[1], text = opt[2] }
		o.label = Caption(card, cx, y, labelW)
		o.switch = Place(W.Switch(card, { ask = ask, tip = function() return NS:L(opt[2] .. "_tip") end, words = function(on)
			local state = not on and opt[3] and NS.Consent:State(opt[3])
			if state == "reading" or state == "ready" then return NS:L("consent_off_" .. state) end
			return NS:L(on and "on" or "off")
		end }), card, cx + labelW + 8, y)
		o.switch.word:SetWidth(wordW)
		frame.options[#frame.options + 1] = o
	end
	frame.optionsCard = W.Card(body, { width = PAGE_W, icon = "handshake" })
	local half = (PAGE_W - 2 * x - 24) / 2
	for i, opt in ipairs(OPTIONS) do
		Row(frame.optionsCard, opt, x + ((i - 1) % 2) * (half + 24), W.CARD_TOP + math.floor((i - 1) / 2) * ROW, half - 8 - 40 - 10 - 56, 56, function()
			R:ChangeSetting(opt[1])
			RelationsFrame:Refresh()
		end)
	end
	frame.optionsCard:Fit(W.CARD_TOP + math.ceil(#OPTIONS / 2) * ROW)

	frame.askCard = W.Card(body, { width = PAGE_W, icon = "privacy_tip" })
	for i, opt in ipairs(CONSENTS) do
		Row(frame.askCard, opt, x, W.CARD_TOP + (i - 1) * ROW, 240, PAGE_W - 2 * x - 240 - 8 - 40 - 10, function()
			-- #178: on in two steps, off in one
			if opt[1] ~= "sharePlayers" then R:ChangeSetting(opt[1])
			elseif R:Setting("sharePlayers") then R:StopSharing() else R:StartSharing() end
			RelationsFrame:Refresh()
		end)
	end
	local function Note(font, token)
		local fs = W.Text(frame.askCard, font, token)
		fs:SetWidth(PAGE_W - 2 * x)
		return fs
	end
	frame.warning = Note("Body", "text-1")        -- the warning of the consent being asked, under its switch
	frame.optionsHint = Note("Small", "text-2")   -- what the two consents do, then the privacy note
	frame.privacy = Note("Small", "text-2")
end

local function Build()
	-- the shell (#187): hidden at once (#192), title bar, close box, Esc (#174), scale (#182)
	frame = W.Window(UIParent, WIDTH, HEIGHT, "rel_title", { name = "AzerothUnspokenRelations", point = { "CENTER", 0, 10 },
		refresh = function() RelationsFrame:Refresh() end })
	-- closing the window (button, Esc, command, journal) keeps what was typed (#184); a question that was open is
	-- cancelled (#190) and the message goes
	frame:SetScript("OnHide", function()
		CommitEdits()
		if frame.dialog:IsShown() then frame.dialog:Hide() end
		frame.snackbar:Dismiss()
	end)

	-- what the window keeps and what it never does: a privacy note, 12 units (#182)
	frame.intro = W.Text(frame, "Small", "text-2")
	frame.intro:SetPoint("TOPLEFT", 16, -W.TOP)
	frame.intro:SetWidth(INNER)
	-- the three views; the detail of a person belongs to the list
	frame.tabBar = W.Tabs(frame, {}, function(id)
		if not frame.syncing then RelationsFrame:ShowView(id) end
	end)
	frame.tabBar:SetWidth(INNER)
	for _, t in ipairs({ { "list", "list" }, { "people", "person_search" }, { "options", "tune" } }) do frame.tabBar:AddTab(t[1], "", t[2]) end

	frame.views = {}
	for _, v in ipairs({ { "list", BuildList }, { "people", BuildPeople }, { "detail", BuildDetail }, { "options", BuildOptions } }) do
		local f = CreateFrame("Frame", nil, frame)
		f:SetPoint("TOPLEFT", frame, "TOPLEFT", 16, -W.TOP)
		f:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -16, FOOT)
		f:Hide()
		frame.views[v[1]] = f
		v[2](f)
	end

	frame.stats = W.Text(frame, "Small", "text-2")
	frame.stats:SetPoint("BOTTOMLEFT", 16, 62)
	frame.stats:SetWidth(INNER)
	if frame.stats.SetWordWrap then frame.stats:SetWordWrap(false) end

	frame.export = W.Button(frame, { icon = "file_export", onClick = function() RelationsFrame:ShowExport() end })
	frame.export:SetPoint("BOTTOMLEFT", 16, 14)
	-- Forget everything asks through the Dialog; a destructive action, so the danger style
	frame.reset = W.Button(frame, { kind = "danger", icon = "delete_sweep", onClick = function()
		frame.dialog:Ask({ title = NS:L("rel_reset_dlg"), text = NS:L("rel_reset_dlg_text"), confirm = NS:L("rel_reset"),
			cancel = NS:L("dlg_cancel"), danger = true, onConfirm = function()
				R:Reset("all")
				Say("rel_toast_reset")
				RelationsFrame:Refresh()
			end })
	end })
	frame.reset:SetPoint("LEFT", frame.export, "RIGHT", 8, 0)
	frame.close = W.Button(frame, { kind = "outlined", onClick = function() RelationsFrame:Close() end })
	frame.close:SetPoint("BOTTOMRIGHT", -16, 14)

	frame.dialog = W.Dialog(frame, "AzerothUnspokenRelationsDialog", { width = 460 })
	frame.snackbar = W.Snackbar(frame)
	NS.Windows:Register(frame)   -- #181
	-- a question that opens (after the pause for reading) or expires changes the words without a click (#178)
	NS.Consent:OnChange(function() RelationsFrame:Refresh() end)
end

---------------------------------------------------------------------------
-- Drawing
---------------------------------------------------------------------------
local shownFilter   -- what the list showed: another filter starts from the top, the same one keeps its place (#371)

local function RefreshList()
	frame.kindRow:SetItems({ { id = "all", text = NS:L("rel_filter_all") }, { id = "npc", text = NS:L("rel_filter_npcs") },
		{ id = "player", text = NS:L("rel_filter_players") } }, filter.kind or "all")
	local labels = { { id = "any", text = NS:L("rel_filter_label_any") } }
	for i, id in ipairs(R:LabelIds()) do labels[i + 1] = { id = id, text = NS:L("rel_filter_label", R:LabelName(id)) } end
	frame.labelSelect:SetChoices(labels)
	frame.labelSelect:Select(filter.label or "any")
	frame.search:SetHint(NS:L("rel_search"))
	frame.search:SetWidth(math.min(240, INNER - frame.kindRow:GetWidth() - 12 - frame.labelSelect:GetWidth() - 12))
	local t = frame.listTable
	local titles = {}
	for _, col in ipairs(t.columns) do titles[col.id] = NS:L("rel_col_" .. col.id) end
	t:SetTitles(titles)
	t:SetEmptyText(NS:L((filter.kind or filter.label or filter.text ~= "") and "rel_empty_filter" or "rel_empty"))
	local now = ("%s|%s|%s"):format(tostring(filter.kind), tostring(filter.label), filter.text)
	t:SetData(R:Rows({ kind = filter.kind, label = filter.label, text = filter.text }), now ~= shownFilter)
	shownFilter = now
end

local function RefreshPeople()
	frame.addLabel:SetText(NS:L("rel_add_player"))
	frame.addBox:SetHint(NS:L("rel_add_hint"))
	frame.addBtn:SetText(NS:L("rel_add_btn"))
	frame.peopleNote:SetText(NS:L("rel_people_note"))
	-- the questions about identity (#112) come first: the user is asked, and nothing changes until they answer
	local data = {}
	for _, c in ipairs(R:IdentityList()) do
		data[#data + 1] = { cand = c, source = "",
			text = c.kind == "renamed" and NS:L("rel_id_renamed", c.key, c.newKey) or NS:L("rel_id_guid", c.key) }
	end
	for _, c in ipairs(R:Candidates()) do
		data[#data + 1] = { cand = c, text = c.key, source = NS:L("rel_src_" .. c.source) }
	end
	local t = frame.peopleTable
	t:ClearAllPoints()
	t:SetPoint("TOPLEFT", frame.views.people, "TOPLEFT", 0, -(60 + math.ceil(frame.peopleNote:GetStringHeight() or 14) + 8))
	t:SetPoint("BOTTOMRIGHT", frame.views.people, "BOTTOMRIGHT", 0, 0)
	t:SetTitles({ name = NS:L("rel_col_name"), source = NS:L("rel_col_source") })
	t:SetEmptyText(NS:L("rel_no_candidates"))
	t:SetData(data)
end

local function RefreshOptions()
	for _, o in ipairs(frame.options) do
		o.label:SetText(NS:L(o.text))
		o.switch:SetOn(R:Setting(o.key), true)
	end
	frame.optionsCard:SetTitle(NS:L("rel_opts_card"))
	frame.askCard:SetTitle(NS:L("rel_opts_ask"))
	local text
	for _, c in ipairs(CONSENTS) do
		if NS.Consent:IsOpen(c[3]) then text = NS:L("consent_" .. c[3] .. "_text") end
	end
	frame.warning:SetText(text or "")
	frame.warning:SetShown(text ~= nil)
	frame.optionsHint:SetText(NS:L("rel_options_hint"))
	frame.privacy:SetText(NS:L("rel_privacy"))
	local y = W.CARD_TOP + #CONSENTS * ROW + 4
	for _, fs in ipairs({ frame.warning, frame.optionsHint, frame.privacy }) do
		if fs:IsShown() then
			fs:ClearAllPoints()
			Place(fs, frame.askCard, W.CARD_PAD, y)
			y = y + math.ceil(fs:GetStringHeight() or 14) + 10
		end
	end
	frame.askCard:Fit(y - 10)
	local body = frame.optionsPage.body
	Place(frame.optionsCard, body, 0, 0)
	frame.askCard:ClearAllPoints()
	Place(frame.askCard, body, 0, frame.optionsCard:GetHeight() + 12)
	frame.optionsPage:SetContentHeight(frame.optionsCard:GetHeight() + 12 + frame.askCard:GetHeight())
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

-- the card of what the user chose: the axes in use, the label, the feelings, one under the other
local function RefreshUser(user, info)
	local card, x, y = frame.dUser, W.CARD_PAD, W.CARD_TOP
	card:SetTitle(NS:L("rel_section_user"))
	local function Line(title, control)
		if title then
			title:ClearAllPoints()
			Place(title, card, x, y + 8)
		end
		control:ClearAllPoints()
		Place(control, card, x + CAPTION_W, y)
		y = y + ROW
	end
	local active = {}
	for _, a in ipairs(R:ActiveAxes()) do active[a.id] = true end
	for _, row in ipairs(axisRows) do
		local on = active[row.axis] == true
		for _, w in ipairs({ row.label, row.slider, row.value }) do w:SetShown(on) end
		if on then
			local value = info.axes[row.axis] or 0
			row.label:SetText(R:AxisName(row.axis))
			row.slider:SetQuiet(value)
			row.value:SetText(tostring(math.floor(value + 0.5)))
			row.value:ClearAllPoints()
			row.value:SetPoint("TOPRIGHT", card, "TOPRIGHT", -x, -(y + 8))
			Line(row.label, row.slider)
		end
	end
	y = y + 4
	frame.dLabelTitle:SetText(NS:L("rel_label"))
	local labels = { { id = "auto", text = NS:L("rel_label_auto", info.derived and R:LabelName(info.derived) or "?") } }
	for i, id in ipairs(R:LabelIds()) do labels[i + 1] = { id = id, text = R:LabelName(id) } end
	-- a label in the user's own words is in the box under the menu; the menu shows it too, with nothing chosen
	local own = user.label and not R.labelById[user.label] and user.label or nil
	frame.dLabel:SetHint(own)
	frame.dLabel:SetChoices(labels)
	frame.dLabel:Select(not own and (user.label or "auto") or nil)
	Line(frame.dLabelTitle, frame.dLabel)
	frame.dCustom:SetHint(NS:L("rel_custom_hint"))
	if not frame.dCustom:HasFocus() then frame.dCustom:SetText(own or "") end   -- a box being typed in keeps its draft (#184)
	Line(nil, frame.dCustom)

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
		Line(slot == 1 and frame.dFeelingTitle or nil, sel)
	end
	frame.dPreset:SetText(NS:L("rel_feeling_preset"))
	frame.dPreset:SetEnabled(first)
	Line(nil, frame.dPreset)
	card:Fit(y - 4)
end

local function RefreshDetail()
	local s = view.subject
	local rec = s and R:Get(s.kind, s.key)
	if not rec then
		RelationsFrame:ShowView("list")
		return
	end
	local user, info = R.UserOf(rec), R:Resolve(s.kind, rec)
	local shared = s.kind == "player" and R:Sharing()
	frame.dTitle:SetText(("%s  %s"):format(R:DisplayName(s.kind, s.key), Muted("(" .. NS:L("rel_kind_" .. s.kind) .. ")")))
	frame.dSummary:SetText(("%s: %s   %s: %s (%d)"):format(NS:L("rel_col_label"), info.text, NS:L("rel_col_disposition"),
		info.dispositionText, math.floor(info.dispositionValue + 0.5)))
	frame.dScope:SetShown(shared)
	frame.dScope:SetChoices({ { id = "shared", text = NS:L("rel_scope_btn_shared") }, { id = "character", text = NS:L("rel_scope_btn_character") } })
	if shared then frame.dScope:Select(R:ScopeOf(s.key) == "shared" and "shared" or "character") end
	RefreshUser(user, info)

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
	if not frame.dNote:HasFocus() then frame.dNote:SetText(user.note or "") end
	frame.dTagsTitle:SetText(NS:L("rel_tags"))
	if not frame.dTags:HasFocus() then frame.dTags:SetText(user.tags and table.concat(user.tags, ", ") or "") end

	local title, line, facts = SeenTexts(s, rec, info)
	frame.dSeen:SetTitle(NS:L(title))
	frame.dSeenLine:SetText(line)
	frame.dSeenFacts:SetText(facts)
	frame.dSeen:Fit(W.CARD_TOP + math.max(math.ceil(frame.dSeenLine:GetStringHeight() or 14),
		facts ~= "" and math.ceil(frame.dSeenFacts:GetStringHeight() or 0) or 0))

	-- the cards: two beside each other, the third under the taller one
	local body, tall = frame.page.body, math.max(frame.dUser:GetHeight(), frame.dSees:GetHeight())
	Place(frame.dUser, body, 0, 0)
	Place(frame.dSees, body, COL_W + 12, 0)
	frame.dSeen:ClearAllPoints()
	Place(frame.dSeen, body, 0, tall + 12)
	frame.page:SetContentHeight(tall + 12 + frame.dSeen:GetHeight())
end

-- the footer: Export and Forget everything for the lists; for a person Back, Forget observations (players), End the romance (the
-- beloved), Remove person; Close always
local function Footer(detail)
	local s = view.subject
	local isPlayer = detail and s and s.kind == "player"
	local beloved = detail and s and s.kind == "npc" and NS.Romance ~= nil and NS.Romance:Beloved() == s.key
	frame.export:SetText(NS:L("rel_export"))
	frame.reset:SetText(NS:L("rel_reset"))
	frame.close:SetText(NS:L("rel_close"))
	frame.dBack:SetText(NS:L("rel_back"))
	frame.dForget:SetText(NS:L("rel_forget"))
	frame.dEndRomance:SetText(NS:L("rel_rom_end"))
	frame.dDelete:SetText(NS:L("rel_delete"))
	frame.export:SetShown(not detail)
	frame.reset:SetShown(not detail)
	local x = 8
	for _, b in ipairs({ { frame.dBack, detail }, { frame.dForget, isPlayer }, { frame.dEndRomance, beloved }, { frame.dDelete, detail } }) do
		b[1]:SetShown(b[2] and true or false)
		if b[2] then
			b[1]:ClearAllPoints()
			b[1]:SetPoint("BOTTOMLEFT", x, 14)
			x = x + b[1]:GetWidth() + 8
		end
	end
end

---Redraws the window (if it is open).
function RelationsFrame:Refresh()
	if not frame or not frame:IsShown() then return end
	frame.title:SetText(NS:L("rel_title"))
	frame.intro:SetText(NS:L("rel_intro"))
	-- #182: the tabs sit under the intro, whatever its number of lines, and the views under the tabs
	local top = W.TOP + math.ceil(frame.intro:GetStringHeight() or 28) + 4
	local bar, st = frame.tabBar, R:Stats()
	bar:ClearAllPoints()
	bar:SetPoint("TOPLEFT", frame, "TOPLEFT", 16, -top)
	top = top + W.TAB_HEIGHT + 12
	bar:SetMoreText(NS:L("tab_more"))
	bar:SetTabText("list", NS:L("rel_tab"))
	bar:SetTabText("people", NS:L("rel_tab_people"))
	bar:SetTabText("options", NS:L("rel_tab_options"))
	bar:SetBadge("people", st.candidates + st.identity)   -- the suggestions and the questions that wait
	frame.syncing = true
	bar:Select(view.name == "detail" and "list" or view.name)
	frame.syncing = false
	local listed = view.name == "list" or view.name == "people"
	for name, v in pairs(frame.views) do
		v:ClearAllPoints()
		v:SetPoint("TOPLEFT", frame, "TOPLEFT", 16, -top)
		v:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -16, listed and FOOT or 62)
		v:SetShown(name == view.name)
	end
	frame.stats:SetShown(listed)
	frame.stats:SetText(NS:L("rel_summary", st.npcs, st.players, st.candidates))
	Footer(view.name == "detail")
	if view.name == "list" then RefreshList()
	elseif view.name == "people" then RefreshPeople()
	elseif view.name == "options" then RefreshOptions()
	else RefreshDetail() end
end

---------------------------------------------------------------------------
-- Actions (the same as the buttons: the tests and the commands call them directly)
---------------------------------------------------------------------------
---@param name "list"|"people"|"options"|"detail"
function RelationsFrame:ShowView(name)
	CommitEdits()
	view.name = name
	if frame and frame.dialog:IsShown() then frame.dialog:Hide() end
	if name ~= "detail" then view.subject = nil end
	self:Refresh()
end

---Apre il dettaglio di una relazione.
---@param kind AURelationKind
---@param key integer|string
function RelationsFrame:SelectSubject(kind, key)
	if not R:Get(kind, key) then return false end
	-- a draft typed for the person on screen stays with that person, never with the next one (#184)
	CommitEdits()
	local s = view.subject
	if frame and not (s and s.kind == kind and s.key == key) then frame.page:SetOffset(0) end   -- another person: from the top
	view.subject = { kind = kind, key = key }
	view.name = "detail"
	if frame and frame.dialog:IsShown() then frame.dialog:Hide() end
	self:Refresh()
	return true
end

---L'utente sceglie di aggiungere un giocatore (un candidato o un nome scritto): l'unico modo per entrarci.
---@param name string
---@return boolean ok
function RelationsFrame:AddPlayer(name)
	local rec, why = R:AddPlayer(name, "user")
	if rec and why ~= "exists" then
		NS:Print(NS:L("rel_added", R.PlayerKey(name) or name))
		Say("rel_toast_added", R.PlayerKey(name) or name)
		if frame then
			frame.addBox:SetText("")
			frame.addSaid:SetText("")
		end
		self:Refresh()
		return true
	end
	local said = NS:L(why == "exists" and "rel_exists" or "rel_add_failed", name, NS:L("rel_why_" .. tostring(why)))
	NS:Print(said)
	-- #507: the reason stays on the page, under the field, until the name changes
	if frame then W.Say(frame.addSaid, said, why == "exists" and "warn" or "err") end
	return false
end

---The user answers a question about a person's identity (#112) with a click: yes changes the record, no leaves it.
function RelationsFrame:AnswerIdentity(key, yes)
	if yes then
		local ok, why = R:AcceptIdentity(key)
		NS:Print(ok and NS:L("rel_id_accepted", key) or NS:L("rel_id_failed", key, NS:L("rel_id_why_" .. tostring(why))))
	else
		R:KeepIdentity(key)
	end
	self:Refresh()
	return true
end

function RelationsFrame:RemoveSubject()
	local s = view.subject
	if s then R:Remove(s.kind, s.key) end
	view.subject = nil
	self:ShowView("list")
end

---@return boolean
function RelationsFrame:IsOpen()
	return frame ~= nil and frame:IsShown()
end

---@return string? view list | people | options | detail
function RelationsFrame:CurrentView()
	return frame and view.name or nil
end

---@param where? "list"|"people"|"options"|{kind: string, key: any}
---@return boolean opened
function RelationsFrame:Open(where)
	if not frame then
		local ok, err = pcall(Build)
		if not ok then
			frame = nil
			NS.Diagnostics:Error("relations:ui", tostring(err))
			return false
		end
	end
	if frame.dialog:IsShown() then frame.dialog:Hide() end   -- a question left over from before is cancelled (#190)
	frame:Show()
	if type(where) == "table" then
		if not self:SelectSubject(where.kind, where.key) then self:ShowView("list") end
	elseif where == "people" or where == "list" or where == "options" then
		self:ShowView(where)
	else
		self:Refresh()
	end
	return true
end

function RelationsFrame:Close()
	if frame then frame:Hide() end
end

---Opens or closes the window. false if it cannot be built (the commands fall back to text).
---@return boolean handled
function RelationsFrame:Toggle()
	if self:IsOpen() then
		self:Close()
		return true
	end
	return self:Open()
end

---The text to copy (in the journal's export window).
---@return boolean opened
function RelationsFrame:ShowExport()
	if not NS.JournalFrame then return false end
	return NS.JournalFrame:ShowExport(R:ExportText(), "rel_export")
end

---------------------------------------------------------------------------
-- The journal hosts two tabs: the relationships and the people met
---------------------------------------------------------------------------
if NS.JournalFrame then
	NS.JournalFrame:RegisterTab("relations", { label = "rel_tab", icon = "handshake", empty = "rel_empty", note = "rel_journal_note",
		rows = function()
		local out = {}
		for i, row in ipairs(R:Rows({ sort = "last" })) do
			if i > 200 then break end
			local kind, key = row.kind, row.key
			table.insert(out, {
				text = ("%s  %s  %s"):format(row.name, row.info.text, Muted(("%s (%d)"):format(row.info.dispositionText,
					math.floor(row.info.dispositionValue + 0.5)))),
				actions = { { label = NS:L("act_open"), tip = NS:L("rel_open_tip"), fn = function()
					RelationsFrame:Open({ kind = kind, key = key })
				end } },
			})
		end
		return out
	end })
	NS.JournalFrame:RegisterTab("people", { label = "rel_tab_people", icon = "person_search", empty = "rel_no_candidates", note = "rel_people_note",
		rows = function()
		local out = {}
		for _, it in ipairs(R:IdentityList()) do
			local key = it.key
			table.insert(out, {
				text = it.kind == "renamed" and NS:L("rel_id_renamed", key, it.newKey) or NS:L("rel_id_guid", key),
				actions = {
					{ label = NS:L("act_add"), tip = NS:L("rel_id_accept_" .. it.kind .. "_tip"), fn = function() RelationsFrame:AnswerIdentity(key, true) end },
					{ label = NS:L("act_dismiss"), tip = NS:L("rel_id_keep_tip"), fn = function() RelationsFrame:AnswerIdentity(key, false) end },
				},
			})
		end
		for _, c in ipairs(R:Candidates()) do
			local key = c.key
			table.insert(out, {
				text = ("%s  %s"):format(key, Muted(NS:L("rel_src_" .. c.source))),
				actions = {
					{ label = NS:L("act_add"), tip = NS:L("rel_cand_add_tip"), fn = function() RelationsFrame:AddPlayer(key) end },
					{ label = NS:L("act_dismiss"), tip = NS:L("rel_cand_dismiss_tip"), fn = function() R:Dismiss(key) end },
				},
			})
		end
		return out
	end })
end
