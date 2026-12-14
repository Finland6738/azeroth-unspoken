-- Layout tests of the UI review leftovers (#179, #180, #182): the first-run guide laid out top-down, the settings rows
-- and the buttons of the journal and the soul window, in English and Italian. Only the mock client, with its opt-in
-- realistic text measure (REALISTIC_TEXT: width- and font-aware, 6.3 units a character in the 12-unit font): nothing
-- here has run in game, so the numbers are the review's estimates and the layout code measures with GetStringHeight()
-- and GetStringWidth() in the real client.
local NS = ...
local W, Wizard, Config = NS.Widgets, NS.Wizard, NS.Config

REALISTIC_TEXT = true

local function Units(text)
	local plain = tostring(text or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
	local _, chars = plain:gsub("[^\128-\191]", "")
	return chars * 6.3
end

-- where a widget sits, from the top-left corner of `parent` (down is negative), for the widgets placed with a number
-- anchor; nil otherwise. A text has the height the client would measure (GetStringHeight), a button its size.
local function Rect(w, parentW, parentH)
	local p = w._s.points and w._s.points[#w._s.points]
	if not p or type(p[2]) ~= "number" then return nil end
	local point, x, y = p[1], p[2], p[3]
	local width, height = w:GetWidth(), w:GetHeight()
	if w.kind == "FontString" then
		local text = w:GetText()
		if text == "" then return nil end
		width = w._s.w or math.ceil(w:GetStringWidth())
		height = w:GetStringHeight()
	end
	local left = point:find("RIGHT") and (parentW + x - width) or x
	local top = point:find("BOTTOM") and (-parentH + y + height) or y
	return { l = left, r = left + width, t = top, b = top - height, w = w }
end

local function Describe(r)
	return ("%s '%s' [%d,%d %d,%d]"):format(r.w.kind, tostring(r.w:GetText()):sub(1, 30), r.l, r.t, r.r, r.b)
end

local function Overlaps(a, b) return a.l < b.r and b.l < a.r and a.b < b.t and b.b < a.t end

-- every shown widget of `parent` lies inside it, no two overlap; `skip` leaves out the ones that overlap on purpose
local function CheckBlocks(parent, parentW, parentH, where, skip)
	local rects = {}
	for _, w in ipairs(parent.children) do
		if w:IsShown() and w.kind ~= "Texture" and not (skip and skip(w)) then
			local r = Rect(w, parentW, parentH)
			if r then table.insert(rects, r) end
		end
	end
	local bad = {}
	for i, a in ipairs(rects) do
		if a.l < 0 or a.r > parentW + 0.5 or a.t > 0 or a.b < -parentH then table.insert(bad, "outside: " .. Describe(a)) end
		for j = i + 1, #rects do
			if Overlaps(a, rects[j]) then table.insert(bad, Describe(a) .. " over " .. Describe(rects[j])) end
		end
	end
	T.eq(table.concat(bad, "; "), "", where .. ": nothing outside, nothing overlapping")
	return #rects
end

-- a label that does not wrap must fit its width; a button's label must fit the button (6 units a side)
local function Fits(bad, text, width, what)
	if Units(text) + 12 > width then table.insert(bad, ("%s '%s' (%d) in %d"):format(what, text, Units(text), width)) end
end

local function Restore()
	NS.db.locale = "en"
	NS.db.ui.wizardDone = true
	NS.db.ui.windowScale = 1
	AddOn_TotalRP3 = nil
	if Wizard:IsOpen() then Wizard:GetFrame():Hide() end
end

---------------------------------------------------------------------------
-- #179 #180: the first-run guide, every page, in both languages
---------------------------------------------------------------------------
T.run("#179 #180: every page of the guide is laid out top-down, nothing overlaps, in English and Italian", function()
	for _, lang in ipairs({ "en", "it" }) do
		for _, trp3 in ipairs({ false, true }) do
			Restore()
			NS.db.locale = lang
			AddOn_TotalRP3 = trp3 and {} or nil
			NS.db.ui.wizardDone = false
			Wizard:Open()
			local w = Wizard:GetFrame()
			for page = 1, Wizard:NumberOfPages() do
				local where = ("%s%s page %d"):format(lang, trp3 and " (Total RP 3)" or "", page)
				local f
				for _, p in ipairs(w.content.children) do if p:IsShown() then f = p end end
				T.ok(f ~= nil, where .. ": a page is shown")
				local contentH = w:GetHeight() - 120
				CheckBlocks(f, 520, contentH, where)
				-- the window is as tall as the page needs: the lowest block ends above the footer
				local lowest = 0
				for _, c in ipairs(f.children) do
					local r = c:IsShown() and c.kind ~= "Texture" and Rect(c, 520, contentH)
					if r and r.b < lowest then lowest = r.b end
				end
				T.ok(-lowest <= contentH, where .. (": the page ends at %d of %d"):format(-lowest, contentH))
				-- the cards say what they say inside their own box
				for _, c in ipairs(f.children) do
					if c.auCard and c:IsShown() then
						local need = 8 + math.ceil(c.title:GetStringHeight()) + 4 + math.ceil(c.sub:GetStringHeight()) + 10
						T.ok(need <= c:GetHeight(), where .. (": card '%s' holds its text (%d of %d)"):format(
							tostring(c.title:GetText()):sub(1, 24), need, c:GetHeight()))
					end
				end
				-- the footer: Skip, Back and Next each fit their label and do not touch
				local bad = {}
				for _, b in ipairs({ w.skip, w.back, w.next }) do
					if b:IsShown() then Fits(bad, b:GetText(), b:GetWidth(), "footer") end
				end
				T.eq(table.concat(bad, "; "), "", where .. ": the footer labels fit")
				T.ok(16 + w.skip:GetWidth() + 8 <= 520 - 16 - w.next:GetWidth() - 8 - (w.back:IsShown() and w.back:GetWidth() or 0),
					where .. ": Skip does not reach Back")
				w.next:Click()
			end
			w.skip:Click()
		end
	end
	Restore()
end)

T.run("#179: a longer text pushes the next block down and grows the window", function()
	Restore()
	NS.db.locale = "en"
	NS.db.ui.wizardDone = false
	Wizard:Open()
	local w = Wizard:GetFrame()
	for _ = 1, 5 do w.next:Click() end   -- the chat page (no Total RP 3: page 6 is skipped)
	local page
	for _, p in ipairs(w.content.children) do if p:IsShown() then page = p end end
	local heights = {}
	for _, c in ipairs(page.children) do if c.auCard then table.insert(heights, c:GetHeight()) end end
	T.eq(#heights, 4, "four chat modes")
	local before = w:GetHeight()
	-- a translation three times as long: the cards grow, the blocks under them move, the window follows
	local saved = NS.languages.en.ui.wiz_mode_AUTO_ONLY_IF_ALLOWED
	NS.languages.en.ui.wiz_mode_AUTO_ONLY_IF_ALLOWED = saved .. " " .. saved .. " " .. saved
	Wizard:Render()
	CheckBlocks(page, 520, w:GetHeight() - 120, "long automatic text")
	T.ok(w:GetHeight() >= before, "the window did not shrink")
	local autoCard
	for _, c in ipairs(page.children) do if c.auCard and c.sub:GetText():find(saved, 1, true) then autoCard = c end end
	T.ok(autoCard ~= nil and autoCard:GetHeight() > 74, "the automatic card grew past its minimum")
	NS.languages.en.ui.wiz_mode_AUTO_ONLY_IF_ALLOWED = saved
	w.skip:Click()
	Restore()
end)

T.run("#180: a button wider than its maximum is cut and shows the whole text in its tooltip", function()
	local b = W.FlatButton(UIParent, "", 100, 24, nil)
	b:SetText("a label that is much too long for such a button")
	local width = W.FitButton(b, 60, 140)
	T.eq(width, 140, "it stops at the maximum")
	T.ok(b.auClipped, "and knows it is cut")
	T.ok(b.label._s.w == 132 and b.label._s.wrap == false, "the label does not wrap and stays inside")
	b:SetText("ok")
	T.eq(W.FitButton(b, 60, 140), 60, "a short label takes the minimum")
	T.ok(not b.auClipped, "and is not cut")
	b:SetText("medium label")
	local medium = W.FitButton(b, 60, 140)
	T.ok(medium > 60 and medium < 140 and not b.auClipped, "a medium one is as wide as its label: " .. medium)
end)

---------------------------------------------------------------------------
-- #180: the settings panel
---------------------------------------------------------------------------
T.run("#180: settings labels and value buttons fit, in English and Italian", function()
	local panel = NS.SettingsFrame.panel
	T.ok(panel ~= nil, "the panel exists")
	panel:SetPoint("TOPLEFT", UIParent, "TOPLEFT", 0, 0)   -- the canvas the client gives it
	panel:SetSize(680, 560)
	for _, lang in ipairs({ "en", "it" }) do
		NS.db.locale = lang
		panel:Refresh()
		local bad = {}
		for key, row in pairs(panel.rows) do
			if row.label and row.label:GetText() ~= "" then
				-- the label does not wrap (a cut label shows "..."): it fits its width
				Fits(bad, row.label:GetText(), row.label._s.w or 226, "label")
			end
			if row.button then Fits(bad, row.button:GetText(), row.button:GetWidth(), "button " .. key) end
			-- a menu's field: every value it can show, up to its arrow
			if row.select then
				for _, c in ipairs(row.select.choices) do
					if Units(c.text) + 12 + 32 > row.select:GetWidth() and not (key == "opt_wheel_preset" or key == "opt_wheel_emote") then
						table.insert(bad, ("value %s '%s' in %d"):format(key, c.text, row.select:GetWidth()))
					end
				end
			end
			-- the words of a switch, whatever it says, up to the edge of its card
			if row.switch and row.text then
				local words = { "on", "off" }
				if key == "opt_auto" then words = { "consent_off_reading", "consent_off_ready", "consent_auto_fallback", "on", "off" }
				elseif key == "opt_trp3_others" or key == "opt_romance_adult" then words = { "consent_off_reading", "consent_off_ready", "on", "off" } end
				for _, k in ipairs(words) do
					if row.text:GetLeft() + Units(NS:L(k)) > row.switch.parent:GetRight() - 8 then table.insert(bad, ("switch %s '%s'"):format(key, NS:L(k))) end
				end
			end
		end
		table.sort(bad)
		T.eq(table.concat(bad, "; "), "", lang .. ": every label and value fits")
	end
	NS.db.locale = "en"
end)

---------------------------------------------------------------------------
-- #180 #182: the other windows, also the tabs and pages added by the songbook, the nemesis and the pets
---------------------------------------------------------------------------
-- every shown button of a window has its label inside it (or says it is cut), and the widgets laid out from the top
-- do not overlap
local function CheckWindow(frame, where, maxHeight)
	local bad = {}
	local function Walk(f)
		for _, c in ipairs(f.children or {}) do
			if c:IsShown() and c.kind == "Button" and c.label and c.label.GetText and c:GetText() ~= "" and not c.auClipped then
				Fits(bad, c:GetText(), c:GetWidth(), "button")
			end
			if c:IsShown() then Walk(c) end
		end
	end
	Walk(frame)
	T.eq(table.concat(bad, "; "), "", where .. ": every button label fits")
	if maxHeight then T.ok(frame:GetHeight() <= maxHeight, where .. (": at most %d tall (%d)"):format(maxHeight, frame:GetHeight())) end
end

T.run("#180 #182: journal tabs, the songbook and the soul window, in English and Italian", function()
	for _, lang in ipairs({ "en", "it" }) do
		Restore()
		NS.db.locale = lang
		NS.db.ui.wizardDone = true
		for _, id in ipairs({ "memories", "places", "flags", "session", "stories", "relations", "people", "songbook" }) do
			NS.JournalFrame:Open(id)
			local f = _G.AzerothUnspokenJournal
			CheckWindow(f, ("%s journal %s"):format(lang, id), 680)
			T.eq(table.concat(LAYOUT(f), "; "), "", ("%s journal %s: nothing over another, nothing outside, no words cut"):format(lang, id))
			NS.JournalFrame:Close()
		end
		NS.ProfileFrame:Open()
		local p = _G.AzerothUnspokenProfile
		CheckWindow(p, lang .. " soul window", 720)
		AddOn_TotalRP3 = {}
		NS.ProfileFrame:Refresh()
		CheckWindow(p, lang .. " soul window with Total RP 3", 720)
		T.eq(table.concat(LAYOUT(p), "; "), "", lang .. " soul window: nothing overlaps")
		NS.ProfileFrame:Close()
		AddOn_TotalRP3 = nil
	end
	Restore()
end)

-- UI-ECO UI-3: the contrast of the widgets in every theme (the rules of the UI review, ADR 0058 "Invariants"): every text
-- of a widget 4.5:1 on the surface it sits on, every control's edge or track 3:1 against the window. The pairs are the
-- ones UI/Widgets.lua and UI/Widgets/*.lua draw; a token with alpha is laid over its surface first.
T.run("UI-3: the widgets keep their contrast in the three themes", function()
	local Th = NS.Theme
	local function C(token, id, over)
		local c = { Th.Color(token, id) }
		if over then c = Th.Over(c, over) end
		return c
	end
	local TEXT = {
		-- label, on (surface)
		{ "on-accent", "accent", "primary button" }, { "text-1", "surface-3", "secondary button" },
		{ "text-2", "bg", "ghost button" }, { "text-1", "surface-1", "neon button" }, { "err", "bg", "danger button" },
		{ "on-error", "err", "danger button, armed" }, { "accent-text", "bg", "text button" },
		{ "text-1", "surface-1", "title bar" }, { "text-3", "surface-1", "subtitle" }, { "bg", "text-1", "tooltip" },
		{ "text-1", "surface-1", "card title" }, { "text-2", "surface-1", "card text" }, { "text-1", "raised", "chosen card" },
		{ "text-1", "bg", "active tab" }, { "text-3", "bg", "other tabs" }, { "text-1", "raised", "chosen segment" },
		{ "text-3", "surface-2", "other segments" }, { "surface-1", "control-active", "chosen chip, the thumb of a switch that is on" }, { "text-2", "bg", "chip" },
		{ "text-1", "surface-2", "edit box" }, { "text-1", "raised", "chosen row of a list" }, { "text-2", "surface-2", "row of a list" },
		{ "text-1", "raised", "toast" }, { "text-1", "surface-1", "dialog title" }, { "text-2", "surface-1", "dialog text" },
		{ "text-3", "surface-2", "table header" }, { "accent-text", "surface-2", "sorted header" }, { "accent-text", "bg", "table numbers" },
		{ "text-1", "bg", "window text (adopted)" }, { "accent-text", "bg", "window heading (adopted)" }, { "text-2", "bg", "small text (adopted)" },
		{ "text-3", "bg", "muted words (W.Hex)" }, { "ok", "bg", "a chosen answer (W.Hex)" }, { "warn", "bg", "a warning (W.Hex)" },
	}
	for _, id in ipairs(Th.ORDER) do
		for _, pair in ipairs(TEXT) do
			local bg = C(pair[2], id, C("bg", id))
			local ratio = Th.Contrast(C(pair[1], id, bg), bg)
			T.ok(ratio >= 4.5, ("%s, %s: %s on %s %.2f"):format(id, pair[3], pair[1], pair[2], ratio))
		end
		-- the badge: the tone's text on its own pill (16 %) over a card
		for tone, token in pairs(W.BADGE_TONES) do
			local card = C("surface-1", id)
			local pill = Th.Over({ Th.Color(token, id) }, card)
			pill = Th.Over({ pill[1], pill[2], pill[3], W.BADGE_ALPHA }, card)
			local ratio = Th.Contrast(C(token, id), pill)
			T.ok(ratio >= 4.5, ("%s, badge %s: %.2f"):format(id, tone, ratio))
		end
		-- controls: 3:1 against the window
		for _, pair in ipairs({ { W.SLIDER_TRACK, "bg", "slider track" }, { "text-1", "bg", "slider thumb" },
			{ "outline", "surface-3", "switch ring, off" }, { "control-active", "bg", "switch, on" }, { "err", "bg", "danger ring" },
			{ "accent", "bg", "selected ring and bar" }, { "accent", "bg", "tab indicator" } }) do
			local bg = C(pair[2], id)
			local ratio = Th.Contrast(C(pair[1], id, bg), bg)
			T.ok(ratio >= 3, ("%s, %s: %.2f"):format(id, pair[3], ratio))
		end
	end
end)

-- UI-ECO UI-5: the texts of the journal and of the relationships window, on the window and on the row under the mouse (a row
-- of a table is surface-2 while hovered), in every theme. Every pair is 4.5:1; a bar or an edge is 3:1.
T.run("UI-5: the journal's and the relationships' texts keep their contrast in the three themes", function()
	local Th = NS.Theme
	local function C(token, id) return { Th.Color(token, id) } end
	local PAIRS = {
		-- text, surface, what it is
		{ "text-1", "bg", "a row's text" }, { "text-1", "surface-2", "a row's text, hovered" },
		{ "accent-text", "bg", "a number in the mono font" }, { "accent-text", "surface-2", "a number, hovered" },
		{ "text-3", "bg", "a muted word in a row" }, { "text-3", "surface-2", "a muted word, hovered" },
		{ "ok", "surface-2", "a chosen answer in a row, hovered" }, { "warn", "surface-2", "a warning, hovered" },
		{ "text-2", "bg", "the intro, a note, the summary" }, { "warn", "bg", "the memory state in a note" },
		{ "text-2", "bg", "a tab under the mouse" }, { "text-1", "bg", "the tab chosen" }, { "text-3", "bg", "the other tabs" },
		{ "text-3", "surface-2", "an empty table's message and the headers" }, { "accent-text", "surface-2", "the sorted header" },
		{ "err", "bg", "a danger button in the footer" }, { "err", "surface-2", "a danger button in a row, hovered" },
		{ "err", "surface-1", "the danger button of the dialog" }, { "text-1", "surface-3", "a secondary button" },
		{ "text-2", "surface-1", "the dialog's question" }, { "text-1", "surface-1", "the dialog's title" },
		{ "text-1", "raised", "the toast" }, { "text-1", "surface-2", "the search box and the copy box" },
		{ "text-1", "raised", "the chosen segment of the kind filter" }, { "text-3", "surface-2", "the other segments" },
	}
	for _, id in ipairs(Th.ORDER) do
		for _, pair in ipairs(PAIRS) do
			local bg = Th.Over(C(pair[2], id), C("bg", id))
			local ratio = Th.Contrast(Th.Over(C(pair[1], id), bg), bg)
			T.ok(ratio >= 4.5, ("%s, %s: %s on %s %.2f"):format(id, pair[3], pair[1], pair[2], ratio))
		end
		-- the sliding bar of the tabs is a graphic: 3:1 against the window
		T.ok(Th.Contrast(C("accent", id), C("bg", id)) >= 3, id .. ", the tab bar")
	end
end)

-- UI-ECO UI-4: the voices of the narrator keep their contrast (spec section 2.3). A voice colour is a token (voice-*); the box
-- is the `bg` surface, opaque or translucent over the world. Body text and the label are 4.5:1 on the opaque surface in
-- every theme; over a translucent box the contrast is worked out over a white world (the rule of docs/design/UI_REVIEW.md)
-- and over a black one (the worst for the light theme); where a voice colour would not reach 4.5:1 the narrator writes the
-- text in text-1, which the floor of the box keeps at 4.5:1 (Narrator:Floor).
T.run("UI-4: the voice colours and the narrator's texts keep their contrast in the three themes", function()
	local Th, Narrator = NS.Theme, NS.Narrator
	local voices = { "narrator", "inner", "character", "npc", "bard", "romance" }   -- the Bard: ADR 0060; romance: ADR 0061
	local function C(token, id) return { Th.Color(token, id) } end
	local function Surface(id, alpha, scene)
		local r, g, b = Th.Color("bg", id)
		return Th.Over({ r, g, b, alpha }, scene)
	end
	local WHITE, BLACK = { 1, 1, 1, 1 }, { 0, 0, 0, 1 }
	local saved = NS.db.ui.theme
	for _, id in ipairs(Th.ORDER) do
		Th.Apply(id)
		local bg = C("bg", id)
		for _, speaker in ipairs(voices) do
			local token = "voice-" .. speaker
			-- the opaque surface (a world as opaque as the box)
			T.ok(Th.Contrast(C(token, id), bg) >= 4.5, ("%s, %s on the opaque surface: %.2f"):format(id, token, Th.Contrast(C(token, id), bg)))
			-- the accent bar and the time line are a graphic of the voice: 3:1 on the opaque surface
			T.ok(Th.Contrast(C(token, id), bg) >= 3, id .. ", " .. token .. " as a bar")
			-- over a white world at the default opacity (0.8): a voice that does not reach 4.5:1 there is not used for text
			local over = Th.Contrast(C(token, id), Surface(id, 0.8, WHITE))
			local _, ink = Narrator:VoiceColors(speaker, 0.8)
			T.ok(ink == token and Narrator.WorstContrast(token, 0.8) >= 4.5 or ink == "text-1",
				("%s, %s at 0.8: the text is the voice's or text-1 (%.2f over white)"):format(id, speaker, over))
			T.ok(Narrator.WorstContrast(ink, 0.8) >= 4.5, ("%s, %s at 0.8: the text %s keeps 4.5:1 over any world (%.2f)"):format(id, speaker, ink, Narrator.WorstContrast(ink, 0.8)))
			-- at the floor: always readable
			local _, atFloor = Narrator:VoiceColors(speaker, Narrator:Floor())
			T.ok(Narrator.WorstContrast(atFloor, Narrator:Floor()) >= 4.5, ("%s, %s at the floor %.2f: the text %s"):format(id, speaker, Narrator:Floor(), atFloor))
		end
		-- Nebula's voices all read over a white world at the default opacity (the tokens were chosen for it)
		if id == "nebula" then
			for _, speaker in ipairs(voices) do
				T.ok(Th.Contrast(C("voice-" .. speaker, id), Surface(id, 0.8, WHITE)) >= 4.5, "nebula: " .. speaker .. " at 0.8 over a white world")
			end
		end
		-- text-1, text-2 and the label over the box at the floor and at the default opacity, over both worlds
		for _, alpha in ipairs({ Narrator:Floor(), 0.8, 1 }) do
			T.ok(Narrator.WorstContrast("text-1", alpha) >= 4.5, ("%s: text-1 at %.2f over any world"):format(id, alpha))
			local ink = Narrator:Ink("text-2", alpha)
			T.ok(Narrator.WorstContrast(ink, alpha) >= 4.5, ("%s: the muted words (%s) at %.2f"):format(id, ink, alpha))
		end
		-- the pieces of the box: the byte counter (on the editor's surface-2), the Paused badge, the speak button's icon
		for _, pair in ipairs({ { "text-3", "surface-2", "byte counter" }, { "err", "surface-2", "byte counter, over the limit" },
			{ "text-2", "surface-2", "channel chip" } }) do
			local ratio = Th.Contrast(C(pair[1], id), Th.Over(C(pair[2], id), C("bg", id)))
			T.ok(ratio >= 4.5, ("%s, %s: %s on %s %.2f"):format(id, pair[3], pair[1], pair[2], ratio))
		end
		for _, pair in ipairs({ { "text-3", "surface-1", "the speak button's quiet icon" }, { "accent-text", "surface-1", "its lit icon" } }) do
			local surf = Th.Over(C(pair[2], id), C("bg", id))
			local ratio = Th.Contrast(Th.Over(C(pair[1], id), surf), surf)
			T.ok(ratio >= 3, ("%s, %s: %.2f"):format(id, pair[3], ratio))
		end
	end
	Th.Apply(saved)
end)

-- UI-ECO UI-6: the Section surface of the soul window and of the settings page (surface-1): the texts on it and its controls.
-- Every text pair is 4.5:1, a control's edge or track 3:1 against the section, in every theme.
T.run("UI-6: the texts and controls on the sections keep their contrast in the three themes", function()
	local Th = NS.Theme
	local function C(token, id) return { Th.Color(token, id) } end
	local TEXT = {
		{ "text-1", "surface-1", "a section's title and a row's label" }, { "text-2", "surface-1", "the state in words, a note, the archetype's help" },
		{ "text-3", "surface-1", "a value that is not set" }, { "accent-text", "surface-1", "a number in the mono font" },
		{ "text-1", "surface-2", "the chosen segment's text over its pill" }, { "text-3", "surface-2", "the other segments" },
		{ "text-1", "raised", "the chosen segment" }, { "text-1", "surface-3", "a button in a section" },
		{ "err", "surface-1", "the danger button" }, { "accent-text", "bg", "the guide's number" }, { "text-1", "bg", "the guide's texts" },
		{ "text-2", "bg", "the guide's help, the soul window's introduction" }, { "accent-text", "bg", "the guide's small heading" },
		{ "text-1", "raised", "the chosen language" }, { "text-2", "surface-2", "the other languages" },
	}
	for _, id in ipairs(Th.ORDER) do
		for _, pair in ipairs(TEXT) do
			local bg = Th.Over(C(pair[2], id), C("bg", id))
			local ratio = Th.Contrast(Th.Over(C(pair[1], id), bg), bg)
			T.ok(ratio >= 4.5, ("%s, %s: %s on %s %.2f"):format(id, pair[3], pair[1], pair[2], ratio))
		end
		-- a source badge on a section: every tone is 4.5:1 on its own pill (the same rule as the Journal's badges)
		for _, pair in ipairs({ { W.SLIDER_TRACK, "surface-1", "slider track" }, { "text-1", "surface-1", "slider thumb" },
			{ "outline", "surface-1", "switch ring, off" }, { "control-active", "surface-1", "switch, on" }, { "accent", "surface-1", "the thin bar's fill" },
			{ "outline", "surface-1", "the segmented pill's edge" }, { "control-active", "surface-2", "the chosen segment's edge" } }) do
			local bg = Th.Over(C(pair[2], id), C("bg", id))
			local ratio = Th.Contrast(Th.Over(C(pair[1], id), bg), bg)
			T.ok(ratio >= 3, ("%s, %s: %.2f"):format(id, pair[3], ratio))
		end
	end
end)

-- UI-AC1 (#499, #385, #501): the pairs of the issues, in the three themes and the three colour-vision modes; the narrator at
-- its least, default and full opacity, over a white and a black world. fn("theme/mode") runs with that look applied.
local function EachLook(fn)
	local Th = NS.Theme
	local theme, mode = Th.Current(), Th.Vision()
	for _, id in ipairs(Th.ORDER) do
		for _, vision in ipairs(Th.VISIONS) do
			Th.Apply(id); Th.ApplyVision(vision)
			fn(id .. "/" .. vision)
		end
	end
	Th.Apply(theme); Th.ApplyVision(mode)
end

T.run("#499: everything drawn straight on the narrator's box reads over any world, at every opacity", function()
	local Th, Narrator = NS.Theme, NS.Narrator
	EachLook(function(look)
		for _, alpha in ipairs({ Narrator:Floor(), 0.8, 1 }) do
			for _, token in ipairs({ "text-1", "text-2", "accent-text", "accent-hover" }) do
				local ink = Narrator:Ink(token, alpha)
				local ratio = Narrator.WorstContrast(ink, alpha)
				T.ok(ratio >= 4.5, ("%s: a %s text at %.2f is %s, %.2f:1"):format(look, token, alpha, ink, ratio))
			end
			for _, token in ipairs({ "outline", "text-2" }) do
				local ink = Narrator:Ink(token, alpha, 3)
				T.ok(Narrator.WorstContrast(ink, alpha) >= 3, ("%s: a %s edge or icon at %.2f is %s"):format(look, token, alpha, ink))
			end
			for speaker in pairs(Th.VOICE_TOKENS) do
				local accent, ink = Narrator:VoiceColors(speaker, alpha)
				T.ok(Narrator.WorstContrast(accent, alpha) >= 3 and Narrator.WorstContrast(ink, alpha) >= 4.5,
					("%s: the voice %s at %.2f"):format(look, speaker, alpha))
				if alpha == 1 then T.eq(ink, "voice-" .. speaker, look .. ": opaque, the voice's own colour") end
				if alpha >= 0.8 then T.eq(accent, "voice-" .. speaker, look .. ": from the default opacity the bar and the icon keep the voice's colour") end
			end
		end
	end)
end)

T.run("#385: the speak button and its Paused badge read over a white, a grey and a black world", function()
	local Th = NS.Theme
	local function Over(token, alpha, under)
		local r, g, b = Th.Color(token)
		return Th.Over({ r, g, b, alpha }, under)
	end
	EachLook(function(look)
		-- the badge: its pill is opaque, so the world does not count for its words nor for its edge
		local pill = Over("warn", W.BADGE_ALPHA, { Th.Color("surface-1") })
		T.ok(Th.Contrast({ Th.Color("warn") }, pill) >= 4.5, ("%s: Paused on its pill %.2f"):format(look, Th.Contrast({ Th.Color("warn") }, pill)))
		for name, world in pairs({ white = { 1, 1, 1, 1 }, grey = { 0.5, 0.5, 0.5, 1 }, black = { 0, 0, 0, 1 } }) do
			for _, paused in ipairs({ false, true }) do
				local alpha = paused and NS.SpeakButton.PAUSED_ALPHA or 1
				local ring = Over(paused and "warn" or "outline", alpha, world)
				local disc = Over("surface-1", alpha, ring)
				local icon = Th.Contrast(Over("text-3", alpha, disc), disc)
				T.ok(icon >= 3, ("%s: the icon over %s, paused %s: %.2f"):format(look, name, tostring(paused), icon))
				T.ok(Th.Contrast(ring, disc) >= 3 or Th.Contrast(ring, world) >= 3 or Th.Contrast(disc, world) >= 3,
					("%s: the button stands out from %s, paused %s"):format(look, name, tostring(paused)))
			end
		end
	end)
end)

T.run("#501: a disabled control, the edge of a control and an active control against every surface", function()
	local Th = NS.Theme
	local function Over(token, alpha, under)
		local r, g, b = Th.Color(token)
		return Th.Over({ r, g, b, alpha }, under)
	end
	EachLook(function(look)
		for _, surface in ipairs({ "bg", "surface-1", "surface-2", "surface-3" }) do
			local under = { Th.Color(surface) }
			local container = Over("text-1", Th.STATE.disabledContainer, under)
			for what, back in pairs({ ["filled"] = container, ["ghost"] = under }) do
				local ratio = Th.Contrast(Over("text-1", Th.STATE.disabledContent, back), back)
				T.ok(ratio >= 3, ("%s: a disabled %s button on %s %.2f"):format(look, what, surface, ratio))
			end
			T.ok(Th.Contrast({ Th.Color("outline") }, under) >= 3, ("%s: the edge of a control on %s"):format(look, surface))
			T.ok(Th.Contrast({ Th.Color("control-active") }, under) >= 4.5, ("%s: an active control on %s"):format(look, surface))
		end
	end)
end)

-- the segmented controls of the settings page fit their room (section width minus the label column and the margin), in both
-- languages: a long word would push the pill past the section's edge
T.run("UI-6: the settings page's controls fit their sections, in English and Italian", function()
	local panel = NS.SettingsFrame.panel
	for _, lang in ipairs({ "en", "it" }) do
		NS.db.locale = lang
		panel:Refresh()
		for key, row in pairs(panel.rows) do
			local control = row.seg or row.slider or row.box or row.select or row.switch   -- UI-7: a copy box ends inside its section too
			if control then
				local section = control.parent
				T.ok(control:GetRight() <= section:GetRight() - 8, ("%s %s: ends at %d of %d"):format(lang, key, control:GetRight(), section:GetRight()))
			end
		end
		-- UI-7: the Info section's texts are one under the other, never over each other, and the section holds the boxes
		local info, order, prevBottom = panel.info, { "info_made_by", "info_nebula", "info_licence", "info_fanmade", "info_copy_hint" }, 0
		local logoBottom = -select(5, info.logo:GetPoint()) + info.logo:GetHeight()
		for _, id in ipairs(order) do
			local fs = info.texts[id]
			local top = -select(5, fs:GetPoint())
			T.ok(top >= prevBottom, ("%s %s: starts under the text before it (%d >= %d)"):format(lang, id, top, prevBottom))
			if id == "info_licence" then T.ok(top >= logoBottom, lang .. ": the wide texts start under the logo") end
			prevBottom = top + fs:GetStringHeight()
		end
		local section = info.links[1].box.parent
		for _, row in ipairs(info.links) do
			T.ok(-row.box._s.points[1][3] >= prevBottom, lang .. ": " .. row.key .. " is under the texts")
			T.ok(-row.box._s.points[1][3] + 24 <= section:GetHeight(), lang .. ": " .. row.key .. " is inside the section")
		end
	end
	NS.db.locale = "en"
end)

-- #296: the date column of the journal holds the whole stamp "%Y-%m-%d %H:%M" (16 mono characters, 0.6 em each in the 13-unit
-- Mono font, plus the 8 units a cell keeps), and the text column still has room in every tab
T.run("#296: the journal's date column fits the 16-character stamp, and every tab fits the window", function()
	local LM = NS.LivingMemory
	LM:Record({ kind = "first_visit", zone = "Elwynn Forest" })
	local stamp = LM.Stamp(os.time())
	T.eq(#stamp, 16, "the stamp has 16 characters")
	local need = math.ceil(#stamp * 0.6 * 13)   -- 124.8 units of Mono 13; the gap between two columns is the table's (W.TABLE_GAP)
	for _, tab in ipairs(NS.JournalFrame.tabs) do
		NS.JournalFrame:Open(tab.id)
		local j = _G.AzerothUnspokenJournal
		local tbl = j.table
		tbl:SetWidth(j:GetWidth() - 32); tbl:Layout()
		local pos = tbl.pos
		local total = 0
		for i = 1, #pos do total = total + pos[i].w end
		T.ok(total <= j:GetWidth() - 32 + 1, tab.id .. ": the columns fit the window (" .. total .. ")")
		if pos[2] and pos[2].w > 0 then
			T.ok(pos[2].w >= need, tab.id .. ": the date column (" .. pos[2].w .. ") holds the stamp (" .. need .. ")")
		end
		T.ok(pos[1].w >= 300, tab.id .. ": the text column keeps its room (" .. pos[1].w .. ")")
		T.eq(W.Adopt(j), 0, tab.id .. ": W.Adopt still finds nothing")
	end
	NS.JournalFrame:Close()
end)

-- #297: "how you see them" is the title of a card, one line, and every menu is under it, in both languages; the explanation is in
-- the menus' tooltip
T.run("#297: the traits title is one line and the menus are below it", function()
	NS.Relationships:AddPlayer("Dara-Stormrage", "user")
	for _, lang in ipairs({ "en", "it" }) do
		NS.db.locale = lang
		NS.RelationsFrame:Open({ kind = "player", key = "Dara-Stormrage" })
		local f = _G.AzerothUnspokenRelations
		local title = f.dSees.title
		T.ok(title:GetStringHeight() <= title:FontSize() + 2 and not title:IsTruncated(), lang .. ": the title is one line, whole")
		for trait, b in pairs(f.dTraits) do
			T.ok(b:GetTop() <= title:GetBottom(), lang .. ": " .. trait .. " starts under the title")
		end
		T.ok(NS:L("rel_trait_tip"):find(lang == "en" and "leaves it to the addon" or "lascia decidere all'addon", 1, true) ~= nil,
			lang .. ": the tooltip carries the explanation")
		T.eq(W.Adopt(f), 0, lang .. ": W.Adopt still finds nothing")
	end
	NS.db.locale = "en"
	NS.RelationsFrame:Close()
end)

-- #502: a long answer of the NPC dialogue wraps and its button grows: no words that only the mouse can show
T.run("#502: the NPC dialogue: a long line and long answers are whole, in English and Italian", function()
	local F = NS.DialogueFrame
	local long = "Dove porta la strada, oltre il vecchio mulino e l'ansa del fiume dove aspettano i lupi, e chi la percorre ancora di notte?"
	for _, lang in ipairs({ "en", "it" }) do
		NS.db.locale = lang
		F:Render({ state = "opened", roleLabel = "Guard", name = "Tom", line = ("Stay a while and listen, traveller. "):rep(5),
			choices = { { text = "Why?" }, { text = long }, { text = long, romance = true }, { text = "Who?" } } })
		FINISH_ANIMATIONS()
		local f = F:GetFrame()
		T.eq(table.concat(LAYOUT(f), "; "), "", lang .. ": nothing over another, nothing cut")
		local b = f.choiceButtons
		T.ok(b[2]:GetText() == "2. " .. long and not b[2].label:IsTruncated(), lang .. ": the whole answer")
		T.ok(b[1]:GetHeight() == 24 and b[2]:GetHeight() > 24 and b[2]:GetHeight() >= b[2].label:GetStringHeight() + 8, lang .. ": its button is as tall as its lines")
		T.ok(b[3].heart:GetLeft() >= b[3]:GetLeft() + 4, lang .. ": the heart of a flirt answer stays inside")
		F:Hide()
	end
	NS.db.locale = "en"
end)

-- the measure itself (LAYOUT, MockWoWAPI.lua) finds what it is for
T.run("UI-AC2: the layout check finds a text out of its window, two over each other and one cut", function()
	local f = CreateFrame("Frame", nil, UIParent)
	f:SetSize(200, 100)
	f:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
	local function Text(words, x, y, width)
		local fs = W.Text(f, "Body", "text-1")
		fs:SetPoint("TOPLEFT", f, "TOPLEFT", x, -y)
		fs:SetText(words)
		if width then fs:SetWidth(width); fs:SetWordWrap(false) end
		return fs
	end
	Text("one", 10, 10)
	T.eq(#LAYOUT(f), 0, "one text: nothing to say")
	local over = Text("two", 12, 12)
	T.eq(#LAYOUT(f), 1, "one over another")
	over:Hide()
	local out = Text("a long line of words that leaves the frame", 10, 40)
	T.ok(LAYOUT(f)[1]:find("out of its side", 1, true) ~= nil, "a text out of its window")
	out:Hide()
	Text("a long line of words", 10, 70, 60)
	T.ok(LAYOUT(f)[1]:find("cut", 1, true) ~= nil, "a text with dots and no tooltip")
	local b = W.Button(f, { height = 24 })
	b:SetText("Go"); b:SetPoint("TOPLEFT", f, "TOPLEFT", 150, -10)
	local c = W.Button(f, { height = 24 })
	c:SetText("Stop"); c:SetPoint("TOPLEFT", f, "TOPLEFT", 160, -14)
	T.ok(table.concat(LAYOUT(f), ";"):find("Button 'Go' over Button 'Stop'", 1, true) ~= nil, "two buttons over each other")
	f:Hide()
end)

-- UI-AC2: every view of the kit, in both languages, in the three themes and at the smallest, the usual and the largest window scale:
-- nothing over another, nothing outside, no words cut without a tooltip that says them whole. The longest real contents: long names,
-- notes at their limit, a table with more rows than it shows.
T.run("UI-AC2: every view opens whole, in English and Italian, at scale 0.8, 1 and 1.5", function()
	local LM, R, Pers = NS.LivingMemory, NS.Relationships, NS.Personality
	Restore()
	for i = 1, 30 do LM:Record({ kind = "first_visit", zone = "Stranglethorn Vale, the long road to Booty Bay " .. i }) end
	local key = "Maximilianus-Argentdawnkeep"
	R:AddPlayer(key, "user")
	R:SetNote("player", key, ("A note as long as the field allows, and then some more. "):rep(4):sub(1, R.NOTE_LEN))
	R:SetTags("player", key, "guild, fair, old friend of the road, smith")
	for i = 1, 20 do R:AddPlayer("Friend" .. i .. "-Argentdawnkeep", "user") end
	R:Propose("Brenna-Argentdawnkeep", "group")
	Pers:SetArchetype("veteran")
	local J, RF = NS.JournalFrame, NS.RelationsFrame
	local views = {
		soul = function() NS.ProfileFrame:Open() return _G.AzerothUnspokenProfile end,
		export = function() J:ShowExport(("a line of the journal "):rep(300)) return _G.AzerothUnspokenJournalExport end,
		["relations list"] = function() RF:Open("list") return _G.AzerothUnspokenRelations end,
		["relations people"] = function() RF:Open("people") return _G.AzerothUnspokenRelations end,
		["relations options"] = function() RF:Open("options") return _G.AzerothUnspokenRelations end,
		["relations detail"] = function() RF:Open({ kind = "player", key = key }) return _G.AzerothUnspokenRelations end,
		["relations question"] = function()
			RF:Open("list")
			_G.AzerothUnspokenRelations.reset:Click()
			return _G.AzerothUnspokenRelations.dialog
		end,
		settings = function()
			local p = NS.SettingsFrame.panel
			p:ClearAllPoints()
			p:SetPoint("TOPLEFT", UIParent, "TOPLEFT", 0, 0)
			p:SetSize(680, 560)
			p:Show(); p:Refresh()
			return p
		end,
	}
	for page = 1, Wizard:NumberOfPages() do
		views["guide " .. page] = function()
			NS.db.ui.wizardDone = false
			Wizard:Open()
			for _ = 2, page do Wizard:GetFrame().next:Click() end
			return Wizard:GetFrame()
		end
	end
	for _, tab in ipairs(J.tabs) do
		views["journal " .. tab.id] = function() J:Open(tab.id) return _G.AzerothUnspokenJournal end
	end
	for _, lang in ipairs({ "en", "it" }) do
		for _, scale in ipairs({ 0.8, 1, 1.5 }) do
			NS.db.locale = lang
			Config:Set("ui.windowScale", scale)
			Config:Set("ui.theme", ({ [0.8] = "accord", [1] = "nebula", [1.5] = "aurora" })[scale])
			for name, open in pairs(views) do
				local f = open()
				FINISH_ANIMATIONS()
				T.ok(f:IsVisible(), ("%s %s at %s: opens"):format(lang, name, scale))
				T.eq(table.concat(LAYOUT(f), "; "), "", ("%s %s at %s: whole"):format(lang, name, scale))
				local w = f
				while w.parent and w.parent ~= UIParent do w = w.parent end
				w:Hide()
			end
		end
	end
	Config:Set("ui.theme", "nebula")
	for _, id in ipairs({ "Maximilianus-Argentdawnkeep" }) do R:Remove("player", id) end
	for i = 1, 20 do R:Remove("player", "Friend" .. i .. "-Argentdawnkeep") end
	Pers:Reset()
	Restore()
end)

REALISTIC_TEXT = false
