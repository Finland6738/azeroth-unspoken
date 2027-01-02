-- Azeroth Unspoken: the character's journal (GDD §12.2), the first destination of the main window (UI-AC3): memories, visited places,
-- facts, the moments of the session, stories and the songbook, with selective deletion, permanent memories and a text to copy (the
-- addon cannot write files). It opens with /au journal, from the rail or from the Speak button's menu.
-- The pages are data: JournalFrame:RegisterTab(id, def) adds one. A page is a sortable W.DataTable (a column of text, one of dates in
-- the mono font, one of at most two actions), or a W.Sheet with whole, wrapped paragraphs when it is read in its own order (the
-- stories, an open song). An action that cannot be undone asks through the window's W.Dialog, a result is said by its W.Snackbar,
-- and the reason why the memory cannot be changed is written on the page, not only in a tooltip (#458).
local ADDON, NS = ...
local W = NS.Widgets
local LM = NS.LivingMemory
local Theme = NS.Theme
local Shell = NS.Shell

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

local ROW_H = 36                    -- 32-unit buttons with room around them
local ACT_GAP = 8                   -- between the two actions of a row

---@type AUJournalTab[]
JournalFrame.tabs = {}
local frame                         -- its frame in the main window, once it was opened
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
	local id = Shell:PageOf("journal")
	for _, t in ipairs(JournalFrame.tabs) do
		if t.id == id then return t end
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

JournalFrame:RegisterTab("memories", { label = "mem_tab_memories", icon = "history", empty = "mem_empty_memories", note = "mem_intro", memory = true, rows = function()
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
-- The pages
---------------------------------------------------------------------------
-- an action of a row or of a line: one that cannot be undone asks through the Dialog (its Confirm button carries the action's own
-- word), then says what happened; the others just run
local function Do(a)
	a.fn()
	if a.done then Shell:Say(NS:L(a.done)) end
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

-- `natural`: these widths are measured in the font of the window, so they do not grow again with its text
local COLUMNS = {
	{ id = "text", title = "", flex = 1, text = function(d) return d.text end, value = function(d) return d.sortText end },
	{ id = "when", title = "", width = 10, natural = true, mono = true, text = function(d) return d.when end, value = function(d) return d.t end },
	{ id = "acts", title = "", width = 10, natural = true, sortable = false, text = function() return "" end },
}

local function Build(host)
	frame = host
	JournalFrame.frame = host
	-- the note of the page: what it keeps and what it never does, or why the memory cannot be changed (#458), 12 units (#182)
	frame.note = W.Text(frame, "body-small", "text-2")
	-- measures the buttons and the dates of a section, never shown
	frame.measure = Theme.NewText(frame, "Button", "text-1")
	frame.measure:Hide()
	-- what takes back to the list from a story or a song
	frame.back = W.Button(frame, { kind = "text", height = W.HEIGHT.small, icon = "arrow_back", onClick = function()
		local tab = CurrentTab()
		local back = tab and tab.back and tab.back()
		if back then back() end
		JournalFrame:Refresh()
	end })
	frame.table = W.DataTable(frame, COLUMNS, { rowHeight = ROW_H, rowSetup = RowSetup, rowUpdate = RowUpdate, emptyIcon = "history" })
	frame.sheet = W.Sheet(frame, { onAction = RunAction })
	frame.stats = W.Text(frame, "body-small", "text-2")
	frame.export = W.Button(frame, { icon = "file_export", onClick = function() JournalFrame:ShowExport() end })
	-- "Forget everything" asks through the Dialog; a destructive action, so the danger style (#187)
	frame.reset = W.Button(frame, { kind = "danger", icon = "delete_sweep", onClick = function()
		frame.dialog:Ask({ title = NS:L("mem_reset_dlg_title"), text = NS:L("mem_reset_dlg_text"), confirm = NS:L("mem_reset"),
			cancel = NS:L("dlg_cancel"), danger = true, onConfirm = function()
				LM:Reset("all")
				Shell:Say(NS:L("mem_toast_reset"))
				JournalFrame:Refresh()
			end })
	end, tip = function() return NS:L(JournalFrame:MemoryLock() or "mem_reset_tip") end })
end

local function Plain(tab)
	local p = tab.plain
	if type(p) == "function" then p = p() end
	return p == true
end

-- the width a text takes in a font of the window, and a section's column of actions: its widest row
local function Width(font, text)
	frame.measure:SetFontObject(Theme.FontFor(frame.measure, font))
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

local function Draw(_, width)
	local tab = CurrentTab()
	local lock = JournalFrame:MemoryLock()
	local locked = tab.memory and lock or nil
	local list = tab.rows()
	local plain, back = Plain(tab), tab.back and tab.back()

	-- the foot: what the journal holds (or why it cannot be changed, #458), the export, Forget everything
	local st = LM:Stats()
	if lock then W.Say(frame.stats, NS:L(lock), "warn")
	else W.Say(frame.stats, NS:L("mem_summary", st.memories, st.permanent, st.places, st.flags), "text-2") end
	frame.export:SetText(NS:L("mem_export"))
	frame.reset:SetText(NS:L("mem_reset"))
	frame.reset:SetEnabled(lock == nil)
	local foot = W.Foot(frame, frame.stats, { frame.reset, frame.export }, width)

	-- from the top: the way back, the note, the list
	local top = 0
	frame.back:SetShown(back ~= nil)
	if back then
		frame.back:SetText(NS:L("arc_tip_back"))
		frame.back:ClearAllPoints()
		frame.back:SetPoint("TOPLEFT", frame, "TOPLEFT", -8, 0)
		top = W.HEIGHT.small + 4
	end
	local note = tab.note and not back and not locked and NS:L(tab.note) or ""
	frame.note:SetText(note)
	frame.note:SetShown(note ~= "")
	if note ~= "" then
		frame.note:ClearAllPoints()
		frame.note:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, -top)
		top = top + W.TextHeight(frame.note, width) + 10
	end
	local shown, other = plain and frame.sheet or frame.table, plain and frame.table or frame.sheet
	other:Hide()
	shown:ClearAllPoints()
	shown:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, -top)
	shown:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 0, foot)
	shown:Show()
	-- another section or another page starts from its top; the same one stays where the player left it (#371)
	local page = tab.id .. (back and "/" .. (selectedArc or selectedPiece or "") or "")
	local fresh = page ~= shownPage
	shownPage = page
	if plain then FillSheet(tab, list, locked, fresh) else FillTable(tab, list, locked, fresh) end
end

Shell:Register({ id = "journal", label = "nav_journal", icon = "history_edu", build = Build, draw = Draw, pages = function()
	local out = {}
	for i, t in ipairs(JournalFrame.tabs) do out[i] = { id = t.id, label = NS:L(t.label), icon = t.icon } end
	return out
end })

---Draws the page again, when it is on screen.
function JournalFrame:Refresh() Shell:Redraw("journal") end
NS.Changes:Listen("journal", function() JournalFrame:Refresh() end)

---@return boolean
function JournalFrame:IsOpen() return Shell:IsOn("journal") end

---@param tab? string id of a section
---@return boolean opened
function JournalFrame:Open(tab) return Shell:Open("journal", tab) end

function JournalFrame:Close()
	if self:IsOpen() then Shell:Close() end
end

---Opens the window on the journal, or closes it. false if it cannot be built (the commands fall back to text).
---@return boolean handled
function JournalFrame:Toggle() return Shell:Toggle("journal") end

---The journal as a text to select and copy (Shell:ShowExport).
---@return boolean opened
function JournalFrame:ShowExport() return Shell:ShowExport(LM:ExportText(), "mem_export") end
