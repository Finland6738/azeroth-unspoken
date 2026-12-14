-- Azeroth Unspoken: the character's journal (GDD §12.2): memories, visited places, flags and the moments of the session,
-- with selective deletion, permanent memories and a manual text export in a copyable window (the addon cannot write
-- files). It opens with /au journal or from the settings panel.
-- The tabs are data: JournalFrame:RegisterTab(id, def) adds one (S6b puts the relationships here, S9 the arcs).
-- UI-AC2: the widgets of Azeroth Accord's kit. A section is a sortable W.DataTable (a column of text, one of dates in the mono font, one of
-- at most two actions); a page that is read in its own order (the stories, an open song) is a W.Sheet with whole, wrapped
-- paragraphs. An action that cannot be undone asks through the W.Dialog, a result is said by the W.Snackbar, and the reason why the
-- memory cannot be changed is written on the page, not only in a tooltip (#458). Every text is a Theme font: the window
-- needs no W.Adopt. It is drawn again on a theme change (W.Window's `refresh`).
local ADDON, NS = ...
local W = NS.Widgets
local LM = NS.LivingMemory
local Theme = NS.Theme

---@class AUJournalAction
---@field label string short text of the button
---@field tip? string tooltip
---@field confirm? string key of the question: the action cannot be undone, so it asks through a Dialog first
---@field warn? string what the Dialog says under the question (default: that it cannot be undone)
---@field done? string key of the message that says the action was done (after the confirmation)
---@field fn fun() what to do; the list redraws by itself

---@class AUJournalRow
---@field text string
---@field t? number time of the entry: shown in the date column and used to sort by date
---@field actions? AUJournalAction[] at most two
---@field kind? string a line of a page read in order: title, heading, body, note or row (W.SHEET_LINES)
---@field indent? number units before the text of such a line

---@class AUJournalTab
---@field id string
---@field label string key of the interface text
---@field rows fun(): AUJournalRow[]
---@field note? string key of a note under the tabs
---@field memory? boolean a tab of the memory: off or read-only, it can only be read
---@field plain? boolean|fun(): boolean a page to read in its order (headings, a story, a song): a sheet, not a table
---@field icon? string its icon (docs/specs/ui-icons.md)
---@field empty? string key of what an empty section says: what will be here, and how it gets here
---@field back? fun(): fun()? on a page inside the section (a story, a song): what goes back to the list, nil on the list

---@class AUJournalFrame
local JournalFrame = NS:RegisterModule("journal")
NS.JournalFrame = JournalFrame

local WIDTH, HEIGHT = 860, 640
local INNER = WIDTH - 32            -- usable width of the window
local ROW_H = 36                    -- 32-unit buttons with room around them
local ACT_GAP = 8                   -- between the two actions of a row
local FOOT = 88                     -- the list ends this high above the bottom: the summary and the buttons are under it

---@type AUJournalTab[]
JournalFrame.tabs = {}
local frame, exportFrame
local state = { tab = "memories" }
local shownPage                     -- what the window shows now: the section, and the page open inside it

---Adds or replaces a tab.
---@param id string
---@param def table the fields of AUJournalTab without the id
function JournalFrame:RegisterTab(id, def)
	if type(id) ~= "string" or type(def) ~= "table" or type(def.rows) ~= "function" then return false end
	local tab = { id = id, label = def.label, rows = def.rows, note = def.note, memory = def.memory == true, plain = def.plain,
		icon = def.icon, empty = def.empty, back = def.back }
	for i, t in ipairs(self.tabs) do
		if t.id == id then
			self.tabs[i] = tab
			return true
		end
	end
	table.insert(self.tabs, tab)
	return true
end

---Can the memory be changed? nil if yes, else the key of the reason (read-only or module off).
---@return string?
function JournalFrame:MemoryLock()
	if LM.readOnly then return "mem_state_readonly" end
	if NS.db and NS.db.modules and NS.db.modules.memory == false then return "mem_state_off" end
	return nil
end

local function CurrentTab()
	for _, t in ipairs(JournalFrame.tabs) do
		if t.id == state.tab then return t end
	end
	return JournalFrame.tabs[1]
end

---------------------------------------------------------------------------
-- The base tabs
---------------------------------------------------------------------------
-- UI-3: the colours of words inside a line are tokens of the current theme (W.Hex); a theme change redraws the window
local function Muted(text) return W.Hex("text-3") .. text .. "|r" end
-- a mark before the words of a row: a kept memory, a favourite piece
local function Mark(icon, filled)
	local r, g, b = Theme.Color("accent-text")
	return NS.Assets.IconText(icon, 14, r, g, b, filled) .. " "
end

-- #361: the button says what a click does. "Keep" pins the memory (also a permanent one the addon recorded) and never
-- removes anything; "Release" makes one the player keeps ordinary, and asks first when that would compact the journal
local function KeepAction(e, drops)
	local id = e.id
	if e.pin then
		return { label = NS:L("act_release"), tip = NS:L("mem_release_tip"), confirm = drops > 0 and "mem_confirm_release" or nil,
			warn = drops > 0 and NS:L("mem_release_warn", drops) or nil, fn = function() LM:SetPermanent(id, false) end }
	end
	return { label = NS:L("act_keep"), tip = NS:L(e.perm and "mem_keep_perm_tip" or "mem_perm_tip"), fn = function()
		local ok, why = LM:SetPermanent(id, true)
		if not ok and why == "limit" then NS:Print(NS:L("mem_perm_limit")) end
	end }
end

JournalFrame:RegisterTab("memories", { label = "mem_tab_memories", icon = "history", empty = "mem_empty_memories", memory = true, rows = function()
	local out = {}
	local drops = LM:CompactionOnRelease()
	for _, e in ipairs(LM:List()) do
		local id = e.id
		table.insert(out, {
			text = (e.perm and Mark("push_pin") or "") .. LM:Describe(e), t = e.t,
			actions = {
				KeepAction(e, drops),
				{ label = NS:L("act_delete"), tip = NS:L("mem_delete_tip"), confirm = "mem_confirm_delete", done = "mem_toast_deleted",
					fn = function() LM:Delete(id) end },
			},
		})
	end
	return out
end })

JournalFrame:RegisterTab("places", { label = "mem_tab_places", icon = "location_on", empty = "mem_empty_places", memory = true, rows = function()
	local out = {}
	for _, p in ipairs(LM:Places()) do
		local name = p.key or p.name
		table.insert(out, {
			text = LM:DescribePlace(p), t = p.last,
			actions = { { label = NS:L("act_forget"), tip = NS:L("mem_forget_tip"), confirm = "mem_confirm_forget", done = "mem_toast_place",
				fn = function() LM:ForgetPlace(name) end } },
		})
	end
	return out
end })

JournalFrame:RegisterTab("flags", { label = "mem_tab_flags", icon = "flag", empty = "mem_empty_flags", memory = true, rows = function()
	local out = {}
	local data = LM:Data()
	for _, name in ipairs(LM:FlagNames()) do
		table.insert(out, {
			text = name, t = data.flags[name].t,
			actions = { { label = NS:L("act_clear"), tip = NS:L("mem_flag_tip"), confirm = "mem_confirm_flag", done = "mem_toast_flag",
				fn = function() LM:ClearFlag(name) end } },
		})
	end
	return out
end })

JournalFrame:RegisterTab("session", { label = "mem_tab_session", icon = "schedule", empty = "mem_empty_session", note = "mem_session_note", memory = true, rows = function()
	local out = {}
	for _, e in ipairs(LM:SessionList()) do
		table.insert(out, { text = LM:Describe(e), t = e.t })
	end
	return out
end })

---------------------------------------------------------------------------
-- Storie (S9): in corso, disponibili, concluse, saltate; il dettaglio mostra il racconto e le scelte fatte
---------------------------------------------------------------------------
local SA = NS.StoryArcs
local selectedArc            -- id dell'arco aperto nel dettaglio (solo sessione)

local function Heading(text) return { text = text, kind = "heading" } end
local function Note(text) return { text = text, kind = "note" } end
local function Body(text, indent) return { text = text, kind = "body", indent = indent } end

-- #183: an action is a short word ("Open", "Pause"), not a symbol explained only by its tooltip
local function ArcAction(labelKey, tipKey, fn) return { label = NS:L(labelKey), tip = NS:L(tipKey), fn = fn } end

local function ArcRows()
	local out = {}
	if not SA then return out end
	if selectedArc then
		local rec = SA:Record(selectedArc, nil)
		if rec then
			table.insert(out, { text = rec.title, kind = "title" })
			table.insert(out, Body(rec.summary))
			table.insert(out, Note(NS:L("arc_detail_state", rec.stateLabel, NS:L("arc_mode_" .. rec.mode))))
			if rec.subject then table.insert(out, Note(NS:L("arc_detail_about", rec.subject))) end
			-- il racconto: gli stati attraversati, in ordine, con la scelta fatta in ciascuno
			for _, h in ipairs(rec.history) do
				table.insert(out, Heading(h.label .. "  " .. Muted(LM.Stamp(h.t))))
				table.insert(out, Body(h.line, 16))
			end
			for _, c in ipairs(rec.choices) do
				table.insert(out, Note(W.Hex("ok") .. Theme.WithCue("ok", NS:L("arc_detail_chosen", c.prompt)) .. "|r"))
				table.insert(out, Body(c.label .. (c.note and (" – " .. c.note) or ""), 16))
			end
			local id = rec.id
			if rec.offer then
				if rec.offer.prompt and #rec.offer.options > 0 then table.insert(out, Heading(rec.offer.prompt)) end
				if #rec.offer.options == 0 then
					table.insert(out, { text = NS:L("arc_detail_go"),
						actions = { ArcAction("act_go", "arc_tip_go", function() SA:Choose(id) end) } })
				end
				for _, o in ipairs(rec.offer.options) do
					local option = o.id
					table.insert(out, { text = NS:L("arc_detail_pick", o.label),
						actions = { ArcAction("act_pick", "arc_tip_pick", function() SA:Choose(id, option) end) } })
				end
			end
			if rec.bucket == "available" and rec.mode == "active" then
				table.insert(out, { text = NS:L("arc_action_start"), actions = { ArcAction("act_start", "arc_tip_start", function()
					local ok, why = SA:Start(id)
					if not ok then NS:Print(NS:L("arc_why_" .. tostring(why))) end
				end) } })
			end
			if rec.bucket ~= "resolved" then
				if rec.mode == "active" then
					table.insert(out, { text = NS:L("arc_action_suspend"), actions = { ArcAction("act_pause", "arc_tip_suspend", function() SA:Suspend(id) end) } })
				elseif rec.mode == "suspended" or rec.mode == "skipped" then
					table.insert(out, { text = NS:L("arc_action_resume"), actions = { ArcAction("act_resume", "arc_tip_resume", function()
						local ok, why = SA:Resume(id)
						if not ok then NS:Print(NS:L("arc_why_" .. tostring(why))) end
					end) } })
				elseif rec.mode == "off" then
					table.insert(out, { text = NS:L("arc_action_enable"), actions = { ArcAction("act_enable", "arc_tip_enable", function() SA:Enable(id) end) } })
				end
				if rec.mode ~= "skipped" then
					table.insert(out, { text = NS:L("arc_action_skip"), actions = { ArcAction("act_skip", "arc_tip_skip", function() SA:Skip(id) end) } })
				end
				if rec.mode ~= "off" then
					table.insert(out, { text = NS:L("arc_action_disable"), actions = { ArcAction("act_disable", "arc_tip_disable", function() SA:Disable(id) end) } })
				end
			elseif rec.ended or rec.state == "RESOLVED" then
				table.insert(out, Note(NS:L("arc_detail_memory")))
			end
			return out
		end
		selectedArc = nil
	end

	local list = SA:Listing()
	local function Open(id) return ArcAction("act_open", "arc_tip_open", function() selectedArc = id end) end
	if #list.active > 0 then
		table.insert(out, Heading(NS:L("arc_hdr_active", SA:ActiveCount(), SA:MaxActive())))
		for _, rec in ipairs(list.active) do
			local id = rec.id
			local mode = rec.mode ~= "active" and (" [" .. NS:L("arc_mode_" .. rec.mode) .. "]") or ""
			local text = rec.offer and NS:L("arc_row_waiting", rec.title) or NS:L("arc_row", rec.title, rec.stateLabel)
			table.insert(out, { text = text .. mode, actions = { Open(id), ArcAction("act_skip", "arc_tip_skip", function() SA:Skip(id) end) } })
		end
	end
	-- N7: the stories of an arc told for many NPCs (the nemeses), under the arc's title with their own slots
	local base
	for _, rec in ipairs(list.many) do
		if rec.base ~= base then
			base = rec.base
			table.insert(out, Heading(NS:L("arc_hdr_many", SA:Title(base), SA:InstanceCount(base), SA.defs[base].instances)))
		end
		local id = rec.id
		local mode = rec.mode ~= "active" and (" [" .. NS:L("arc_mode_" .. rec.mode) .. "]") or ""
		table.insert(out, { text = NS:L("arc_row", rec.title, rec.stateLabel) .. mode,
			actions = { Open(id), ArcAction("act_skip", "arc_tip_skip", function() SA:Skip(id) end) } })
	end
	if #list.available > 0 then
		table.insert(out, Heading(NS:L("arc_hdr_available")))
		for _, rec in ipairs(list.available) do
			local id = rec.id
			table.insert(out, { text = NS:L("arc_row_available", rec.title), actions = { Open(id), ArcAction("act_skip", "arc_tip_skip", function() SA:Skip(id) end) } })
		end
	end
	if #list.resolved > 0 then
		table.insert(out, Heading(NS:L("arc_hdr_resolved")))
		for _, rec in ipairs(list.resolved) do
			table.insert(out, { text = rec.title .. "  " .. Muted(LM.Stamp(rec.ended)), actions = { Open(rec.id) } })
		end
	end
	if #list.skipped > 0 then
		table.insert(out, Heading(NS:L("arc_hdr_skipped")))
		for _, rec in ipairs(list.skipped) do
			table.insert(out, { text = rec.title .. " [" .. NS:L("arc_mode_" .. rec.mode) .. "]", actions = { Open(rec.id) } })
		end
	end
	if #list.active > 0 or #list.many > 0 or #list.available > 0 then
		table.insert(out, { text = Muted(NS:L("arc_all_suspend")), actions = { ArcAction("act_pause", "arc_tip_suspend", function() SA:ForAll("suspend") end) } })
		table.insert(out, { text = Muted(NS:L("arc_all_skip")), actions = { ArcAction("act_skip", "arc_tip_skip", function() SA:ForAll("skip") end) } })
	end
	return out
end

-- headings, a story told in lines: read in their order, never sorted
JournalFrame:RegisterTab("stories", { label = "arc_tab", icon = "auto_stories", empty = "arc_empty", note = "arc_note", plain = true,
	rows = ArcRows, back = function() return selectedArc and function() selectedArc = nil end end })

---------------------------------------------------------------------------
-- Songbook (#122, ADR 0044): the pieces heard or read, the whole text read from the loaded pack (the songbook keeps
-- only ids and times), the user's marks. A piece whose pack is gone is listed by its id and can be forgotten.
---------------------------------------------------------------------------
local SB = NS.Songbook
local selectedPiece          -- id of the piece open in the detail (session only)

-- a user mark: on or off, and a word when the songbook refuses it (full, read-only, memory off)
local function SongMark(fn, id, on)
	return function()
		local ok, why = fn(SB, id, on)
		if not ok then NS:Print(NS:L("song_why_" .. tostring(why))) end
	end
end

local function SongRows()
	local out = {}
	if not SB then return out end
	local list = SB:Entries()
	if selectedPiece then
		local e
		for _, x in ipairs(list) do
			if x.id == selectedPiece then e = x; break end
		end
		if e then
			local id = e.id
			table.insert(out, { text = e.present and e.title or NS:L("song_missing", id), kind = "title" })
			local text = e.present and SB:FullText(id)
			if text then
				-- one line a verse (a long one wraps); an empty line between stanzas stays empty
				for line in (text .. "\n"):gmatch("([^\n]*)\n") do table.insert(out, Body(line, 16)) end
			else
				table.insert(out, Note(NS:L("song_detail_missing")))
			end
			if e.t > 0 then table.insert(out, Note(NS:L("song_detail_heard", LM.Stamp(e.t)))) end
			table.insert(out, { text = NS:L(e.learned and "song_state_learned" or "song_state_heard"), actions = {
				ArcAction(e.learned and "act_unlearn" or "act_learn", e.learned and "song_tip_unlearn" or "song_tip_learn",
					SongMark(SB.SetLearned, id, not e.learned)) } })
			table.insert(out, { text = NS:L(e.favourite and "song_state_favourite" or "song_state_plain"), actions = {
				ArcAction(e.favourite and "act_unfavourite" or "act_favourite", "song_tip_favourite",
					SongMark(SB.SetFavourite, id, not e.favourite)) } })
			table.insert(out, { text = NS:L(e.muted and "song_state_muted" or "song_state_speaks"), actions = {
				ArcAction(e.muted and "act_unmute" or "act_mute", e.muted and "song_tip_unmute" or "song_tip_mute",
					SongMark(SB.SetMuted, id, not e.muted)) } })
			-- ADR 0060: a Bard piece can be shown again in the Bard's box and shared, on /say or /emote, by a click
			local rule = NS.Engine.byId[id]
			if e.present and NS.Bard and NS.Bard:Enabled() and NS.db.bard.share and NS.Bard.IsBardRule(rule)
				and NS.Bard.Parts(text or "", rule.genre) then
				local function Sing(channel)
					return function()
						local ok, why = NS.Gateway:PlayerAction(function() return NS.Bard:ShareFromSongbook(id, channel) end)
						if not ok then NS.Bard:Explain(why) end
					end
				end
				table.insert(out, { text = NS:L("song_share_row"), actions = {
					ArcAction("channel_SAY", "song_tip_share_say", Sing("SAY")),
					ArcAction("channel_EMOTE", "song_tip_share_emote", Sing("EMOTE")) } })
			end
			table.insert(out, { text = Muted(NS:L("song_forget_row")), actions = {
				{ label = NS:L("act_forget"), tip = NS:L("song_tip_forget"), confirm = "song_confirm_forget", done = "song_toast_forgot",
					fn = function()
						SB:Forget(id)
						selectedPiece = nil
					end } } })
			return out
		end
		selectedPiece = nil
	end
	for _, e in ipairs(list) do
		local id = e.id
		local marks = {}
		if e.favourite then table.insert(marks, NS:L("song_mark_favourite")) end
		if e.learned then table.insert(marks, NS:L("song_mark_learned")) end
		if e.muted then table.insert(marks, NS:L("song_mark_muted")) end
		local title = e.present and e.title or NS:L("song_missing", id)
		if e.muted or not e.present then title = Muted(title) end
		local text = (e.favourite and Mark("star", true) or "") .. title
		if #marks > 0 then text = text .. "  " .. Muted("[" .. table.concat(marks, ", ") .. "]") end
		table.insert(out, { text = text, t = e.t > 0 and e.t or nil, actions = {
			ArcAction("act_open", "song_tip_open", function() selectedPiece = id end),
			{ label = NS:L("act_forget"), tip = NS:L("song_tip_forget"), confirm = "song_confirm_forget", done = "song_toast_forgot",
				fn = function() SB:Forget(id) end },
		} })
	end
	return out
end

-- the list of pieces sorts; one piece open (its verses) is read in order
JournalFrame:RegisterTab("songbook", { label = "song_tab", icon = "queue_music", empty = "song_empty", note = "song_note", memory = true,
	rows = SongRows, plain = function() return selectedPiece ~= nil end,
	back = function() return selectedPiece and function() selectedPiece = nil end end })

---Opens the journal on a piece of the songbook (its whole text and marks).
---@param id string
---@return boolean opened
function JournalFrame:OpenPiece(id)
	selectedPiece = id
	return self:Open("songbook")
end

---------------------------------------------------------------------------
-- The window
---------------------------------------------------------------------------
local function Say(key, ...)
	if frame then frame.snackbar:Say(NS:L(key, ...)) end
end

-- an action of a row or of a line: one that cannot be undone asks through the Dialog (its Confirm button carries the action's own
-- word), then says what happened; the others just run
local function Do(a)
	a.fn()
	if a.done then Say(a.done) end
	JournalFrame:Refresh()
end

local function RunAction(a)
	if not a then return end
	if a.confirm then
		frame.dialog:Ask({ title = NS:L(a.confirm), text = a.warn or NS:L("dlg_undone"), confirm = a.label, cancel = NS:L("dlg_cancel"),
			danger = true, onConfirm = function() Do(a) end })
	else
		Do(a)
	end
end

-- a row of the table: its two action buttons are made once with the row's frame
local function RowSetup(r)
	r.acts = {}
	for k = 1, 2 do
		local b = W.Button(r, { height = W.HEIGHT.small, compact = true, onClick = function()
			if r.data and not r.data.locked then RunAction(r.data.actions[k]) end
		end })
		W.Tooltip(b, function()
			local a = r.data and r.data.actions[k]
			return a and (r.data.locked and NS:L(r.data.locked) or a.tip)
		end)
		r.acts[k] = b
	end
end

-- #183: the buttons are short words ("Open", "Keep"), each as wide as its word, from the right margin
local function RowUpdate(r, data)
	local x = 4
	for k = 2, 1, -1 do
		local a, b = data.actions[k], r.acts[k]
		b:SetShown(a ~= nil)
		if a then
			-- an action that cannot be undone has the style of the destructive actions (#187)
			b:SetKind(a.confirm and "danger" or "tonal")
			b:SetText(a.label)
			b:SetEnabled(not data.locked)
			b:ClearAllPoints()
			b:SetPoint("RIGHT", r, "RIGHT", -x, 0)
			x = x + b:GetWidth() + ACT_GAP
		end
	end
end

local COLUMNS = {
	{ id = "text", title = "", flex = 1, text = function(d) return d.text end, value = function(d) return d.sortText end },
	{ id = "when", title = "", width = 10, mono = true, text = function(d) return d.when end, value = function(d) return d.t end },
	{ id = "acts", title = "", width = 10, sortable = false, text = function() return "" end },
}

local function Build()
	-- the shell (#187): hidden at once (#192), title bar, close box, Esc (#174), scale (#182)
	frame = W.Window(UIParent, WIDTH, HEIGHT, "mem_title", { name = "AzerothUnspokenJournal", point = { "CENTER", 0, 10 },
		refresh = function() JournalFrame:Refresh() end })
	-- the window closes (button, Esc, command): a question that was open is cancelled, the message goes
	frame:SetScript("OnHide", function()
		if frame.dialog:IsShown() then frame.dialog:Hide() end
		frame.snackbar:Dismiss()
	end)

	-- the introduction says what is kept and what never is: 12 units (#182)
	frame.intro = W.Text(frame, "Small", "text-2")
	frame.intro:SetPoint("TOPLEFT", 16, -W.TOP)
	frame.intro:SetWidth(INNER)
	-- measures the buttons and the dates of a section, never shown
	frame.measure = Theme.NewText(frame, "Button", "text-1")
	frame.measure:Hide()

	frame.tabBar = W.Tabs(frame, {}, function(id)
		if frame.syncing then return end
		state.tab = id
		JournalFrame:Refresh()
	end)
	frame.tabBar:SetWidth(INNER)

	-- what takes back to the list from a story or a song
	frame.back = W.Button(frame, { kind = "text", height = W.HEIGHT.small, icon = "arrow_back", onClick = function()
		local tab = CurrentTab()
		local back = tab and tab.back and tab.back()
		if back then back() end
		JournalFrame:Refresh()
	end })

	-- the note of the section, or why the memory cannot be changed (#458): a line of its own above the list
	frame.note = W.Text(frame, "Small", "text-2")
	frame.note:SetWidth(INNER)

	frame.table = W.DataTable(frame, COLUMNS, { rowHeight = ROW_H, rowSetup = RowSetup, rowUpdate = RowUpdate, emptyIcon = "history" })
	frame.sheet = W.Sheet(frame, { onAction = RunAction })

	frame.stats = W.Text(frame, "Small", "text-2")
	frame.stats:SetPoint("BOTTOMLEFT", 16, 62)
	frame.stats:SetWidth(INNER)
	if frame.stats.SetWordWrap then frame.stats:SetWordWrap(false) end

	frame.export = W.Button(frame, { icon = "file_export", onClick = function() JournalFrame:ShowExport() end })
	frame.export:SetPoint("BOTTOMLEFT", 16, 14)
	-- "Forget everything" asks through the Dialog; a destructive action, so the danger style (#187)
	frame.reset = W.Button(frame, { kind = "danger", icon = "delete_sweep", onClick = function()
		frame.dialog:Ask({ title = NS:L("mem_reset_dlg_title"), text = NS:L("mem_reset_dlg_text"), confirm = NS:L("mem_reset"),
			cancel = NS:L("dlg_cancel"), danger = true, onConfirm = function()
				LM:Reset("all")
				Say("mem_toast_reset")
				JournalFrame:Refresh()
			end })
	end, tip = function() return NS:L(JournalFrame:MemoryLock() or "mem_reset_tip") end })
	frame.reset:SetPoint("LEFT", frame.export, "RIGHT", 8, 0)
	frame.close = W.Button(frame, { kind = "outlined", onClick = function() JournalFrame:Close() end })
	frame.close:SetPoint("BOTTOMRIGHT", -16, 14)

	frame.dialog = W.Dialog(frame, "AzerothUnspokenJournalDialog", { width = 440 })
	frame.snackbar = W.Snackbar(frame)
	NS.Windows:Register(frame)   -- #181: raised on a click, cascaded, the narrator steps aside
end

-- the tabs of the window follow JournalFrame.tabs: a tab another module registered later is added, one removed is hidden
local function SyncTabs()
	local bar = frame.tabBar
	frame.syncing = true
	bar:SetMoreText(NS:L("tab_more"))
	local seen = {}
	for _, t in ipairs(JournalFrame.tabs) do
		seen[t.id] = true
		bar:AddTab(t.id, NS:L(t.label), t.icon)
		bar:SetTabText(t.id, NS:L(t.label))
		bar:SetTabShown(t.id, true)
	end
	for id in pairs(bar.buttons) do
		if not seen[id] then bar:SetTabShown(id, false) end
	end
	bar:Select(CurrentTab().id)
	frame.syncing = false
end

local function Plain(tab)
	local p = tab.plain
	if type(p) == "function" then p = p() end
	return p == true
end

-- the width a text takes in a font, and a section's column of actions: its widest row
local function Width(font, text)
	frame.measure:SetFontObject(Theme.Font(font))
	frame.measure:SetText(text)
	return math.ceil(frame.measure:GetStringWidth() or 0)
end
local function ActionsWidth(list)
	local widest, known = 0, {}
	for _, item in ipairs(list) do
		local w = 0
		for _, a in ipairs(item.actions or {}) do
			known[a.label] = known[a.label] or math.max(32, Width("Button", a.label) + 24)
			w = w + known[a.label] + ACT_GAP
		end
		widest = math.max(widest, w)
	end
	return widest
end

-- the rows of a section in the table: the columns it has, the order this character gave it
local function FillTable(tab, list, locked, fresh)
	local t = frame.table
	local data, hasWhen = {}, false
	for i, item in ipairs(list) do
		local words = tostring(item.text or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("|T.-|t *", "")
		local when = item.t and item.t > 0 and item.t or nil
		hasWhen = hasWhen or when ~= nil
		data[i] = { text = item.text or "", sortText = words, t = when, when = when and LM.Stamp(when) or "", actions = item.actions or {},
			locked = locked }
	end
	local acts = ActionsWidth(list)
	COLUMNS[2].hidden, COLUMNS[2].width = not hasWhen, Width("Mono", "0000-00-00 00:00") + W.TABLE_GAP
	COLUMNS[3].hidden, COLUMNS[3].width = acts == 0, acts
	if fresh then
		t:SetMemory("journal." .. tab.id)
		t.emptyIcon:SetIcon(tab.icon or "history")
	end
	t:SetTitles({ text = NS:L("mem_col_text"), when = NS:L("mem_col_when") })
	t:SetEmptyText(NS:L(tab.empty or "mem_empty"))
	t:SetData(data, fresh)
end

-- a page read in its order: its lines as they are; the actions keep their words, and the ones that lose data their style
local function FillSheet(tab, list, locked, fresh)
	local lines = {}
	for i, item in ipairs(list) do
		local actions
		for k, a in ipairs(item.actions or {}) do
			actions = actions or {}
			actions[k] = { label = a.label, tip = locked and NS:L(locked) or a.tip, disabled = locked ~= nil, kind = a.confirm and "danger" or "tonal",
				fn = a.fn, confirm = a.confirm, warn = a.warn, done = a.done }
		end
		lines[i] = { text = item.text, kind = item.kind, indent = item.indent, actions = actions }
	end
	if #lines == 0 then lines[1] = { text = NS:L(tab.empty or "mem_empty"), kind = "body" } end
	frame.sheet:SetLines(lines, fresh)
end

---Redraws the window (if it is open).
function JournalFrame:Refresh()
	if not frame or not frame:IsShown() then return end
	frame.title:SetText(NS:L("mem_title"))
	frame.intro:SetText(NS:L("mem_intro"))
	SyncTabs()
	local tab = CurrentTab()
	local lock = self:MemoryLock()
	local locked = tab.memory and lock or nil
	local list = tab.rows()
	local plain, back = Plain(tab), tab.back and tab.back()

	-- from the top: the introduction, the tabs under it (#182), the way back, the note, the list
	local top = W.TOP + math.ceil(frame.intro:GetStringHeight() or 14) + 4
	frame.tabBar:ClearAllPoints()
	frame.tabBar:SetPoint("TOPLEFT", frame, "TOPLEFT", 16, -top)
	top = top + W.TAB_HEIGHT + 8
	frame.back:SetShown(back ~= nil)
	if back then
		frame.back:SetText(NS:L("arc_tip_back"))
		frame.back:ClearAllPoints()
		frame.back:SetPoint("TOPLEFT", frame, "TOPLEFT", 8, -top)
		top = top + W.HEIGHT.small + 4
	end
	local note = locked and NS:L(locked) or tab.note and not back and NS:L(tab.note) or ""
	frame.note:SetShown(note ~= "")
	if note ~= "" then
		W.Say(frame.note, note, locked and "warn" or "text-2")
		frame.note:ClearAllPoints()
		frame.note:SetPoint("TOPLEFT", 16, -top)
		top = top + math.ceil(frame.note:GetStringHeight() or 0) + 8
	end
	local shown, other = plain and frame.sheet or frame.table, plain and frame.table or frame.sheet
	other:Hide()
	shown:ClearAllPoints()
	shown:SetPoint("TOPLEFT", frame, "TOPLEFT", 16, -top)
	shown:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -16, FOOT)
	shown:Show()
	-- another section or another page starts from its top; the same one stays where the player left it (#371)
	local page = tab.id .. (back and "/" .. (selectedArc or selectedPiece or "") or "")
	local fresh = page ~= shownPage
	shownPage = page
	if plain then FillSheet(tab, list, locked, fresh) else FillTable(tab, list, locked, fresh) end

	-- #458: why "Forget everything" cannot be pressed, in the footer, whatever section is open
	local st = LM:Stats()
	if lock then W.Say(frame.stats, NS:L(lock), "warn")
	else W.Say(frame.stats, NS:L("mem_summary", st.memories, st.permanent, st.places, st.flags), "text-2") end
	frame.export:SetText(NS:L("mem_export"))
	frame.reset:SetText(NS:L("mem_reset"))
	frame.reset:SetEnabled(lock == nil)
	frame.close:SetText(NS:L("mem_close"))
end

---@return boolean
function JournalFrame:IsOpen()
	return frame ~= nil and frame:IsShown()
end

---@param tab? string id of a tab
---@return boolean opened
function JournalFrame:Open(tab)
	if not frame then
		local ok, err = pcall(Build)
		if not ok then
			frame = nil
			NS.Diagnostics:Error("journal", tostring(err))
			return false
		end
	end
	if tab then state.tab = tab end
	if frame.dialog:IsShown() then frame.dialog:Hide() end   -- a question left over from before is cancelled
	frame:Show()
	self:Refresh()
	return true
end

function JournalFrame:Close()
	if frame then frame:Hide() end
	if exportFrame then exportFrame:Hide() end
end

---Opens or closes the window. false if it cannot be built (the commands fall back to text).
---@return boolean handled
function JournalFrame:Toggle()
	if self:IsOpen() then
		self:Close()
		return true
	end
	return self:Open()
end

-- key binding (#183): open or close the journal
function AzerothUnspoken_Journal()
	if NS.db then JournalFrame:Toggle() end
end

---------------------------------------------------------------------------
-- Export: a text to select and copy
---------------------------------------------------------------------------
local EXPORT_W, EXPORT_H = 600, 440

local function BuildExport()
	exportFrame = W.Window(UIParent, EXPORT_W, EXPORT_H, "mem_export", { name = "AzerothUnspokenJournalExport" })
	exportFrame:SetFrameStrata("FULLSCREEN_DIALOG")
	exportFrame.help = W.Text(exportFrame, "Small", "text-2")
	exportFrame.help:SetPoint("TOPLEFT", 16, -W.TOP)
	exportFrame.help:SetWidth(EXPORT_W - 32)
	-- read only: what is typed is put back as it was, so it can only be selected and copied
	exportFrame.area = W.TextArea(exportFrame, { width = EXPORT_W - 32, height = EXPORT_H - 84 - 64, readOnly = true,
		onEscape = function() exportFrame:Hide() end })
	exportFrame.area:SetPoint("TOPLEFT", 16, -84)
	exportFrame.box = exportFrame.area.edit
	exportFrame.close = W.Button(exportFrame, { kind = "outlined", onClick = function() exportFrame:Hide() end })
	exportFrame.close:SetPoint("BOTTOMRIGHT", -16, 14)
	-- the message that the text is ready sits at the left of the footer: it never covers the text to copy
	exportFrame.snackbar = W.Snackbar(exportFrame)
	exportFrame.snackbar:ClearAllPoints()
	exportFrame.snackbar:SetPoint("BOTTOMLEFT", exportFrame, "BOTTOMLEFT", 16, 8)
	exportFrame:HookScript("OnHide", function() exportFrame.snackbar:Dismiss() end)
end

---Opens the window with a text, already selected, ready for Ctrl+C: the journal, or what other modules pass (the
---relationships of S6b).
---@param text? string the text (default: the journal's export)
---@param titleKey? string key of the title (default: mem_export)
---@return boolean opened false if the window cannot be built
function JournalFrame:ShowExport(text, titleKey)
	if not exportFrame then
		local ok, err = pcall(BuildExport)
		if not ok then
			exportFrame = nil
			NS.Diagnostics:Error("journal:export", tostring(err))
			return false
		end
	end
	exportFrame.titleKey = titleKey or "mem_export"
	exportFrame.title:SetText(NS:L(exportFrame.titleKey))
	exportFrame.help:SetText(NS:L("mem_export_help"))
	exportFrame.close:SetText(NS:L("mem_close"))
	exportFrame:Show()
	exportFrame.area:SetText(text or LM:ExportText())
	exportFrame.area:SelectAll()
	exportFrame.snackbar:Say(NS:L("mem_toast_export"))
	return true
end

---@return boolean
function JournalFrame:IsExportOpen()
	return exportFrame ~= nil and exportFrame:IsShown()
end
