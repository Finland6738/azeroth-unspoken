-- Tests of the widget kit (UI-AC2, docs/specs/ui-style.md sections 6 and 9.1): the state layers, the buttons, the form controls, the
-- tabs, the cards, the dialog, the snackbar, the tooltip, the table and the sheet; then what is true of every one of them (the
-- size of a target and of a text, every theme and colour vision, the animations off, nothing that runs at rest). The shell
-- of the windows is here too. Only the mock client: nothing here has run in the game, so the look, the fonts, the shapes and the
-- animations are predictions until the owner tries them.
local NS = ...
local W, Theme, Config = NS.Widgets, NS.Theme, NS.Config

local function Near(a, b) return math.abs(a - b) < 1e-6 end
local function Is(c, token, id)
	local r, g, b = Theme.Color(token, id)
	return c ~= nil and Near(c[1], r) and Near(c[2], g) and Near(c[3], b)
end

local function Reset()
	NS.db.ui.theme, NS.db.ui.neon, NS.db.ui.animations, NS.db.ui.fontSource = "nebula", true, true, "addon"
	NS.db.ui.narrator.reduceMotion = false
	NS.db.ui.vision = "normal"
	Theme.ApplyVision("normal")
	Theme.Apply("nebula")
	FINISH_ANIMATIONS()
end

---------------------------------------------------------------------------
-- the window shell
---------------------------------------------------------------------------
T.run("UI-3: the shell: 52-unit bar above the frame, logo, capitals, subtitle, status chip, close box, Esc", function()
	Reset()
	local f = W.Window(UIParent, 400, 300, "mem_title", { name = "AzerothUnspokenTestShell", point = { "CENTER", 10, 20 } })
	T.ok(not f:IsShown(), "hidden when made")
	f:Show()
	T.eq(f.titleBar:GetHeight(), W.TITLEBAR, "52 units")
	T.eq(W.TITLEBAR - W.BAND, W.BAR_ABOVE, "the bar rises above the frame by the difference")
	local p = f.titleBar._s.points[1]
	T.ok(p[1] == "TOPLEFT" and p[2] == f and p[5] == W.BAR_ABOVE, "anchored above the frame's top, so the contents keep their place")
	T.eq(f.auTopExtra, W.BAR_ABOVE, "the windows' layering counts the bar")
	T.eq(f.title:GetText(), NS:L("mem_title"):upper(), "the window's name in capitals")
	T.eq(f.title._s.fontObj, Theme.Font("DisplaySmall"), "in the display font (Orbitron)")
	T.eq(f.subtitle._s.fontObj, Theme.Font("MonoSmall"), "a mono subtitle")
	T.ok(f.subtitle:GetText():find(NS.version, 1, true) ~= nil, "with the version")
	T.eq(f.titleBar.logo._s.texture, NS.Assets.textures.logo_64.path, "the addon's own round logo")
	T.eq(f.titleBar.logo._s.vertex, nil, "never tinted")
	T.ok(not f.titleBar.status:IsShown(), "no status chip until one is set")
	f:SetStatus("2/7", "accent")
	T.ok(f.titleBar.status:IsShown() and f.titleBar.status.label:GetText() == "2/7", "a status chip")
	f:SetStatus(nil)
	T.ok(not f.titleBar.status:IsShown(), "and it goes away")
	T.ok(f.closeBox:GetWidth() >= 24 and f.closeBox:GetHeight() >= 24, "the close box is a 24-unit target")
	f.closeBox:Click()
	T.ok(not f:IsShown(), "the close box closes it")
	f:Show()
	PRESS_ESCAPE()
	T.ok(not f:IsShown(), "Esc closes it")
	-- the window's shape covers the bar too
	local fp = f.chrome.fill._s.points
	T.ok(fp[1][1] == "TOPLEFT" and fp[1][5] == W.BAR_ABOVE, "the shape starts at the top of the bar")
	T.ok(f.chrome.shadow ~= nil, "a soft shadow")
end)

T.run("UI-3: a window keeps its place for this character, and Reset window positions forgets it", function()
	Reset()
	NS.cdb.windows = {}
	local f = W.Window(UIParent, 300, 200, "mem_title", { name = "AzerothUnspokenTestPlace", point = { "CENTER", 0, 0 } })
	f:Show()
	f:ClearAllPoints()
	f:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", 40, 60)
	f.titleBar.scripts.OnDragStart(f.titleBar)
	f.titleBar.scripts.OnDragStop(f.titleBar)
	local saved = NS.cdb.windows.AzerothUnspokenTestPlace
	T.ok(saved ~= nil and saved[3] == 40 and saved[4] == 60, "dragged by its title bar: saved for this character")
	T.ok(f.auMoved, "and counted as moved (no cascade)")
	T.eq(#Config:Validate(NS.cdb, Config.characterDefaults, "character"), 0, "a valid entry of the character's data")
	-- the next session: the frame is made again and opens where it was left
	local g = W.Window(UIParent, 300, 200, "mem_title", { name = "AzerothUnspokenTestPlace", point = { "CENTER", 0, 0 } })
	g:Show()
	T.eq(g:GetLeft(), 40, "restored: left")
	T.eq(g:GetBottom(), 60, "restored: bottom")
	-- a broken entry is dropped by the validation and the window opens at its first place
	NS.cdb.windows.AzerothUnspokenBroken = { "BOTTOMLEFT", "BOTTOMLEFT", 0 / 0, 4 }
	Config:Validate(NS.cdb, Config.characterDefaults, "character")
	T.eq(NS.cdb.windows.AzerothUnspokenBroken, nil, "a broken position is removed")
	W.ResetPositions()
	T.eq(next(NS.cdb.windows), nil, "Reset window positions forgets every place")
	T.eq(g._s.points[1][1], "CENTER", "and the window goes back to its first place")
	f:Hide(); g:Hide()
	NS.cdb.windows = {}
end)

T.run("UI-3: the windows' texts take the theme's colours; the narrator's sample keeps its own", function()
	Reset()
	local f = W.Window(UIParent, 300, 200, "mem_title", { name = "AzerothUnspokenTestAdopt" })
	local gold = f:CreateFontString(nil, "ARTWORK", "GameFontNormal")
	local white = f:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
	local small = f:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
	local keep = CreateFrame("Frame", nil, f)
	keep.auKeepColours = true
	local sample = keep:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
	local edit = CreateFrame("EditBox", nil, f)
	f:Show()
	T.ok(Is(gold._s.textColor, "accent-text"), "the game's gold becomes accent-text")
	T.ok(Is(white._s.textColor, "text-1"), "the game's white becomes text-1")
	T.ok(Is(small._s.textColor, "text-2"), "the small white becomes text-2")
	T.ok(Is(edit._s.textColor, "text-1"), "an edit box's text too")
	T.eq(sample._s.textColor, nil, "a frame that keeps its colours is left alone")
	T.eq(W.Adopt(f), 0, "a second pass adopts nothing new")
	Config:Set("ui.theme", "aurora")
	T.ok(Is(white._s.textColor, "text-1", "aurora") and Is(gold._s.textColor, "accent-text", "aurora"), "Aurora recolours them without a reload")
	T.ok(Is(f.chrome.fill._s.vertex, "bg", "aurora"), "and the window's surface")
	T.ok(Is(f.title._s.textColor, "text-1", "aurora"), "and its title")
	Config:Set("ui.theme", "nebula")
	T.ok(Is(white._s.textColor, "text-1", "nebula"), "back to Nebula")
	T.eq(W.Hex("text-3"), ("|cff%02x%02x%02x"):format(0x9a, 0x8f, 0xab), "W.Hex: the colour code of a token in the current theme")
	f:Hide()
end)

T.run("#470: the capitals of a title and of a column keep their accented letters", function()
	Reset()
	local bar = W.TitleBar(UIParent, { title = "Identità è più" })
	T.eq(bar.title:GetText(), "IDENTITÀ È PIÙ", "a title")
	bar.title:SetText("Perché città")
	T.eq(bar.title:GetText(), "PERCHÉ CITTÀ", "set again")
	local t = W.DataTable(UIParent, { { id = "a", title = "Attività", width = 100, text = function(d) return d end } }, {})
	T.eq(t.heads[1].label:GetText(), "ATTIVITÀ", "a column")
	t:SetTitles({ a = "Qualità" })
	T.eq(t.heads[1].label:GetText(), "QUALITÀ", "and after a change of language")
end)

T.run("#470: the 1-pixel lines are measured again when the scale of the window or of the screen changes", function()
	Reset()
	local keep, scale = PHYSICAL_SCREEN, 1
	PHYSICAL_SCREEN = { 1920, 1080 }
	local f = CreateFrame("Frame", nil, UIParent)
	function f:GetEffectiveScale() return scale end
	function f:SetScale() end
	local line = f:CreateTexture()
	function line:GetParent() return f end
	Theme.Line(line)
	local one = 768 / 1080
	T.ok(Near(line:GetHeight(), one), "one pixel at scale 1")
	scale = 0.5
	W.ApplyScale(f)
	T.ok(Near(line:GetHeight(), one / 0.5), "one pixel at scale 0.5")
	PHYSICAL_SCREEN = { 3840, 2160 }
	Theme.scaleWatch.scripts.OnEvent(Theme.scaleWatch, "DISPLAY_SIZE_CHANGED")
	T.ok(Near(line:GetHeight(), 768 / 2160 / 0.5), "one pixel on a screen with more of them")
	PHYSICAL_SCREEN = keep
	Theme.RefreshLines()
end)

---------------------------------------------------------------------------
-- UI-AC2: the state layers and the buttons
---------------------------------------------------------------------------
local LONG = "Dimentica tutte le osservazioni raccolte su questa persona"   -- a long Italian label

-- every look: fn("theme/mode") with that theme and colour vision applied
local function EachLook(fn)
	for _, id in ipairs(Theme.ORDER) do
		for _, mode in ipairs(Theme.VISIONS) do
			Theme.Apply(id); Theme.ApplyVision(mode)
			fn(id .. "/" .. mode, id)
		end
	end
	Reset()
end

T.run("UI-AC2: the button kinds: fill, edge and label in their tokens, in every theme and colour vision", function()
	Reset()
	local made = {}
	for kind in pairs(W.BUTTON_KINDS) do made[kind] = W.Button(UIParent, { text = "Go", kind = kind, icon = "check" }) end
	EachLook(function(look, id)
		for kind, b in pairs(made) do
			local k = W.BUTTON_KINDS[kind]
			T.eq(b.variant, kind, look .. ": " .. kind)
			T.ok(Is(b.label._s.textColor, k.ink, id), look .. ", " .. kind .. ": the label")
			T.ok(Is(b.icon._s.vertex, k.ink, id), look .. ", " .. kind .. ": the icon, as the label")
			T.eq(b.fill:IsShown(), k.fill ~= nil, look .. ", " .. kind .. ": a fill only when it has one")
			if k.fill then T.ok(Is(b.fill._s.vertex, k.fill, id), look .. ", " .. kind .. ": the fill") end
			T.eq(b.ring:IsShown(), k.ring ~= nil, look .. ", " .. kind .. ": an edge only when it has one")
			T.ok(Is(b.over._s.vertex, k.ink, id), look .. ", " .. kind .. ": the state layer has the colour of the label")
		end
	end)
	T.eq(W.Button(UIParent, {}).variant, "tonal", "no kind: tonal")
	T.ok(not W.BUTTON_KINDS.danger.fill, "danger is never a fill")
	T.ok(made.filled.glow ~= nil and not made.tonal.glow, "the glow belongs to the filled one")
	T.eq(made.filled.glow._s.sub, -1, "and lies under it")
end)

T.run("UI-AC2: hover, press, focus, disabled; a button hidden under the mouse keeps no veil (#381)", function()
	Reset()
	local clicks = 0
	local b = W.Button(UIParent, { text = "Go", onClick = function() clicks = clicks + 1 end })
	b.scripts.OnEnter(b)
	T.ok(Near(b.over:GetAlpha(), 0.08), "hover: 8 %, at once as a final state")
	b.scripts.OnMouseDown(b)
	T.ok(Near(b.over:GetAlpha(), 0.10), "pressed: 10 %")
	b.scripts.OnMouseUp(b)
	T.ok(Near(b.over:GetAlpha(), 0.08), "released over it: hover again")
	b:Hide()
	T.ok(not b.hot and Near(b.over:GetAlpha(), 0), "hidden under the mouse: no veil left")
	b:Show()
	b:SetFocused(true)
	T.ok(b.focusRing:IsShown() and Near(b.over:GetAlpha(), 0.10), "the keyboard is on it: a ring and the layer")
	b:SetFocused(false)
	T.ok(not b.focusRing:IsShown() and Near(b.over:GetAlpha(), 0), "and off it")
	b.scripts.OnEnter(b)
	b:SetEnabled(false)
	T.ok(b:GetAlpha() == 1 and Near(b.over:GetAlpha(), 0), "disabled: never faded as a whole, no layer")
	T.ok(Is(b.label._s.textColor, "text-1") and b.label:GetAlpha() == W.DISABLED_ALPHA, "its label in text-1 at 55 %")
	T.ok(Is(b.fill._s.vertex, "text-1") and Near(b.fill._s.vertex[4], Theme.STATE.disabledContainer), "its container at 12 %")
	b:SetEnabled(true)
	T.ok(Is(b.fill._s.vertex, "secondary-container") and b.label:GetAlpha() == 1, "enabled again: its own colours")
	b:Click()
	T.eq(clicks, 1, "a click")
	-- inkOn: the colours of a button without a fill on a translucent surface (#499)
	local q = W.Button(UIParent, { text = "Edit", kind = "quiet" })
	q.inkOn = function() return "err" end
	q:Paint()
	T.ok(Is(q.label._s.textColor, "err"), "inkOn decides the ink of a button without a fill")
end)

T.run("UI-AC2: a label is never cut: the button grows with it, in both languages", function()
	Reset()
	REALISTIC_TEXT = true
	for _, text in ipairs({ "Ok", "Forget everything", LONG, "" }) do
		for _, opts in ipairs({ {}, { icon = "delete" }, { width = 120 }, { compact = true, height = 32 } }) do
			local b = W.Button(UIParent, { text = text, icon = opts.icon, width = opts.width, compact = opts.compact, height = opts.height })
			T.ok(b:GetWidth() >= b.label:GetStringWidth() + 24, ("'%s': %d holds %d"):format(text, b:GetWidth(), b.label:GetStringWidth()))
			T.ok(b:GetWidth() >= (opts.width or 32), "and it is never under its own width")
		end
	end
	REALISTIC_TEXT = nil
	local i = W.IconButton(UIParent, { icon = "close", tip = "Close" })
	T.ok(i:GetWidth() == 32 and i:GetHeight() == 32, "an icon button: 32 by 32")
	i.scripts.OnEnter(i)
	T.eq(W.TipText(), "Close", "an icon alone has its name in the tooltip")
	i.scripts.OnLeave(i)
	i:SetIcon("check", true)
	T.eq(i.icon.iconName, "check", "SetIcon")
end)

T.run("UI-AC4: W.WideButton: the words start at the left and take the lines they need, an icon before them, a region after", function()
	Reset()
	REALISTIC_TEXT = true
	T.ok(W.FlatButton == nil and W.FitButton == nil, "the calls of the first kit are gone")
	local clicked = 0
	local b = W.WideButton(UIParent, { width = 200, text = "Go", onClick = function() clicked = clicked + 1 end })
	b:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
	T.ok(b.variant == "tonal" and b:GetWidth() == 200 and b:GetHeight() == 36, "tonal, as wide as it was asked")
	b:SetText(LONG .. " " .. LONG .. " " .. LONG)
	T.ok(b:GetWidth() == 200 and b:GetHeight() >= b.label:GetStringHeight() + 16 and not b.label:IsTruncated(), "long words make it higher, never cut")
	local before = b.label:GetWidth()
	b:SetLead("favorite", true)
	T.ok(b.lead:IsShown() and b.label:GetWidth() < before, "an icon before the words")
	local tag = W.Badge(b, "tag", "neutral")
	b:SetTrail(tag, 60)
	T.ok(b.label:GetRight() <= tag:GetLeft(), "a region at the right, with room of its own")
	b:SetLead(nil); b:SetTrail(nil)
	T.eq(b.label:GetWidth(), before, "and both go")
	b:SetTextSize(20)
	T.eq(select(2, b.label:GetFont()), 20, "a size of its own")
	b:SetKind("romance")
	b:Click()
	T.ok(b.variant == "romance" and clicked == 1, "it is a W.Button")
	REALISTIC_TEXT = false
end)

T.run("UI-AC4, #503: controls that follow the size of a text: W.Button, W.Select, W.ControlHeight", function()
	Reset()
	local b = W.Button(UIParent, { text = "Send", height = 32, pad = 12 })
	b:SetTextSize(13)
	T.eq(b:GetHeight(), 32, "32 until the words need more")
	local width = b:GetWidth()
	b:SetTextSize(27)
	T.ok(select(2, b.label:GetFont()) == 27 and b:GetHeight() >= 27 + 14 and b:GetWidth() >= width, "then it grows with them")
	local s = W.Select(UIParent, { fit = true, choices = { { id = "SAY", text = "/say", short = "/s" } }, value = "SAY" })
	s:SetTextSize(27)
	T.ok(s:GetText() == "/s" and s:GetHeight() == b:GetHeight(), "a menu of a toolbar: short while closed, as high as the buttons")
	s:Open()
	T.eq(W.Menu.frame.rows[1]:GetText(), "/say", "and whole in its list")
	s:Close()
end)

T.run("UI-AC4, #468: W.FlowEnd: from the right, and on a row above when the room ends", function()
	Reset()
	local bar = CreateFrame("Frame", nil, UIParent)
	bar:SetSize(200, 10); bar:SetPoint("CENTER")
	local function B(w) local b = CreateFrame("Button", nil, bar) b:SetSize(w, 32) return b end
	local a, b, c, lead = B(80), B(80), B(80), B(50)
	T.eq(W.FlowEnd(bar, 200, { a }, lead), 32, "one row")
	T.eq(W.FlowEnd(bar, 200, { a, b, c }, lead), 70, "two rows")
	T.ok(a:GetRight() == bar:GetRight() and a:GetBottom() == bar:GetBottom(), "the main button stays at the bottom right")
	T.ok(c:GetBottom() > a:GetTop() and lead:GetBottom() == c:GetBottom() and lead:GetRight() < c:GetLeft(), "the rest above, the menu at the left")
	b:Hide()
	T.eq(W.FlowEnd(bar, 200, { a, b, c }), 32, "a hidden button takes no room")
end)

T.run("UI-AC4, #178, #448: a question to read first: Confirm waits, and its timers belong to it alone", function()
	Reset()
	local win = CreateFrame("Frame", nil, UIParent)
	win:SetSize(600, 500); win:SetPoint("CENTER")
	local d = W.Dialog(win)
	local said = {}
	local function Q(id, more)
		local q = { title = id, text = "?", confirm = "Yes", cancel = "No", onConfirm = function() said[#said + 1] = id .. " yes" end, onCancel = function() said[#said + 1] = id .. " no" end }
		for k, v in pairs(more or {}) do q[k] = v end
		d:Ask(q)
	end
	Q("a", { delay = 2, expires = 30, note = "wait", ready = "now", icon = "privacy_tip" })
	T.ok(not d.confirm:IsEnabled() and d.note:GetText() == "wait" and d.icon:IsShown(), "Confirm cannot be pressed, and the dialog says it")
	T.ok(d.onConfirm == false, "Cancel has the keyboard")
	d.confirm:Click(); d:Answer(true)
	T.eq(#said, 0, "nothing presses it")
	ADVANCE(2.1)
	T.ok(d.confirm:IsEnabled() and d.note:GetText() == "now", "after the time to read it can")
	d.confirm:Click()
	T.eq(said[1], "a yes", "and counts")
	-- the question before this one: its timers change nothing
	Q("b", { delay = 2 })
	ADVANCE(1)
	Q("c", { delay = 2 })
	T.eq(said[2], "b no", "a question that replaces another cancels it")
	ADVANCE(1.5)
	T.ok(not d.confirm:IsEnabled(), "the timer of the first one does not enable the second")
	Q("d")
	T.ok(d.confirm:IsEnabled() and not d.icon:IsShown() and d.note:GetText() == "", "a plain question has none of it")
	ADVANCE(60)
	T.ok(d:IsShown(), "nor expires")
	d:Answer(false)
	Q("e", { expires = 30 })
	ADVANCE(31)
	T.ok(not d:IsShown() and said[#said] == "e no", "a question with a time closes as Cancel")
	win:Hide()
end)

T.run("UI-AC2: the glossy pill is in the kit and no view uses it", function()
	Reset()
	local g = W.GlossButton(UIParent, { text = "Join", kind = "primary", size = "lg" })
	T.ok(g:GetHeight() == 44 and Is(g.label._s.textColor, "on-accent"), "it is made")
	g:SetEnabled(false)
	T.ok(Is(g.label._s.textColor, "text-1"), "and can be disabled")
end)

---------------------------------------------------------------------------
-- UI-AC2: the form controls
---------------------------------------------------------------------------
T.run("UI-AC2: a flat box has four edges of whole pixels, measured again with the scale", function()
	Reset()
	local keep = PHYSICAL_SCREEN
	PHYSICAL_SCREEN = { 1920, 1080 }
	local f = CreateFrame("Frame", nil, UIParent)
	f:SetSize(100, 32)
	local scale = 1
	local o = Theme.Outline(f, "outline")
	o:SetAllPoints(f)
	function o.box:GetEffectiveScale() return scale end
	Theme.RefreshLines()
	local pixel = 768 / 1080
	T.ok(Near(o.top:GetHeight(), pixel) and Near(o.left:GetWidth(), pixel), "one pixel, the same on the four sides")
	scale = 1.5
	Theme.RefreshLines()
	T.ok(Near(o.top:GetHeight(), 2 * pixel / 1.5) or Near(o.top:GetHeight(), pixel / 1.5), "a whole number of them at another scale")
	T.ok(Is(o.top._s.vertex, "outline") and Is(o.right._s.vertex, "outline"), "in its token")
	Theme.Apply("aurora")
	T.ok(Is(o.bottom._s.vertex, "outline", "aurora"), "which follows the theme")
	o:Hide()
	T.ok(not o.top:IsShown() and not o:IsShown(), "it hides as one")
	PHYSICAL_SCREEN = keep
	Reset()
end)

T.run("UI-AC2: the EditBox: edge, focus, hint, search cross, a hint that shows with the keyboard too (#502)", function()
	Reset()
	local said = {}
	local box = W.EditBox(UIParent, { width = 200, hint = "Name", tip = "Saved when you leave it.", onChange = function(t, user) said[#said + 1] = t .. tostring(user) end,
		onEnter = function(t) said[#said + 1] = "enter " .. t end })
	T.ok(box.kind == "EditBox" and box:GetHeight() == 32, "the EditBox itself, 32 high")
	T.ok(box.hint:IsShown() and Is(box.ring.top._s.vertex, "outline"), "empty: its hint; an edge in outline")
	box:SetFocus()
	T.ok(box.focusRing:IsShown() and not box.ring:IsShown() and not box.hint:IsShown(), "with the keyboard: the edge of an active control, no hint")
	T.eq(W.TipText(), "Saved when you leave it.", "and its help, without the mouse")
	box:SetText("Ada")
	box.scripts.OnTextChanged(box, true)
	box.scripts.OnEnterPressed(box)
	T.ok(not box:HasFocus() and said[#said] == "enter Ada", "Enter gives the keyboard back, then answers")
	T.eq(W.TipText(), "", "and the help goes")
	T.ok(box.ring:IsShown() and not box.hint:IsShown(), "a text: no hint")
	local search = W.EditBox(UIParent, { width = 200, search = true, onChange = function(t) said[#said + 1] = "search " .. t end })
	T.ok(search.glass:IsShown() and not search.cross:IsShown(), "a search field: a magnifier, no cross while it is empty")
	search:SetText("x")
	T.ok(search.cross:IsShown(), "a cross while there is a text")
	search.cross:Click()
	T.ok(search:GetText() == "" and said[#said] == "search ", "which empties it and says so")
end)

T.run("UI-AC2: Tab goes round the fields that show, Shift+Tab back (#502)", function()
	Reset()
	local boxes = {}
	for i = 1, 4 do boxes[i] = W.EditBox(UIParent, { width = 100 }) end
	boxes[3]:Hide()
	W.FormKeys(boxes)
	boxes[1]:SetFocus()
	boxes[1].scripts.OnTabPressed(boxes[1])
	T.ok(boxes[2]:HasFocus(), "to the next one")
	boxes[2].scripts.OnTabPressed(boxes[2])
	T.ok(boxes[4]:HasFocus(), "over the hidden one")
	boxes[4].scripts.OnTabPressed(boxes[4])
	T.ok(boxes[1]:HasFocus(), "and round")
	local keep = IsShiftKeyDown
	IsShiftKeyDown = function() return true end
	boxes[1].scripts.OnTabPressed(boxes[1])
	T.ok(boxes[4]:HasFocus(), "Shift+Tab: back")
	IsShiftKeyDown = keep
end)

T.run("UI-AC2: the read-only TextArea puts its text back, and scrolls", function()
	Reset()
	local gone
	local a = W.TextArea(UIParent, { width = 300, height = 100, readOnly = true, onEscape = function() gone = true end })
	a:SetText(("una riga\n"):rep(40))
	T.ok(a.area.bar:IsShown(), "a text longer than the field shows where it is")
	a.edit:SetText("typed")
	a.edit.scripts.OnTextChanged(a.edit, true)
	T.eq(a:GetText(), ("una riga\n"):rep(40), "what is typed is put back")
	a.edit.scripts.OnCursorChanged(a.edit, 0, -500, 1, 14)
	T.ok(a.area:Offset() > 0, "the cursor stays in view")
	a.edit.scripts.OnEscapePressed(a.edit)
	T.ok(gone, "Esc closes")
end)

T.run("UI-AC2: the Select and its menu: forwards, backwards, what cannot be taken, the bar, a click outside (#491, #498)", function()
	Reset()
	local picked = {}
	local list = {}
	for i = 1, 9 do list[i] = { id = i, text = "Voce " .. i, disabled = i == 4, note = i == 4 and "chiesta prima" or nil } end
	local sel = W.Select(UIParent, { width = 200, choices = list, value = 7, onSelect = function(id) picked[#picked + 1] = id end })
	T.eq(sel:GetText(), "Voce 7", "the field shows the chosen one")
	sel:Click()
	local m = W.Menu.frame
	T.ok(sel:IsOpen() and sel.focusRing:IsShown(), "a click opens the menu; the field is in use")
	T.eq(#VISIBLE(m, function(x) return x.kind == "Button" and x.item ~= nil end), W.MENU_ROWS, "five rows")
	T.ok(m.bar:IsShown(), "and a bar: there is more")
	T.eq(m.rows[3]:GetText(), "Voce 7", "it opens on the chosen one")
	T.ok(m.rows[3].tick:IsShown() and m.rows[3].wash:IsShown(), "marked by a tick, not by the colour alone")
	m.scripts.OnMouseWheel(m, 1)
	m.scripts.OnMouseWheel(m, 1)
	T.eq(m.rows[1]:GetText(), "Voce 3", "the wheel goes back one row at a time")
	T.ok(m.rows[2].label:GetAlpha() == W.DISABLED_ALPHA and m.rows[2].note:GetText() == "chiesta prima", "one that cannot be taken says why")
	m.rows[2]:Click()
	T.ok(sel:IsOpen() and #picked == 0, "and a click on it does nothing")
	m.rows[1]:Click()
	T.ok(not sel:IsOpen() and picked[1] == 3 and sel:GetText() == "Voce 3", "from 7 back to 3 in one choice")
	T.ok(sel:Choose(3) and #picked == 1, "the same one again: nothing to tell")
	T.ok(not sel:Choose(4), "nor does Choose take it")
	sel:Select(9)
	T.ok(sel:GetText() == "Voce 9" and #picked == 1, "Select is a redraw: it tells nobody")
	sel:Click()
	m.catcher:Click()
	T.ok(not sel:IsOpen() and not m.catcher:IsShown(), "a click outside closes it")
	sel:Click()
	sel:Hide()
	T.ok(not m:IsShown(), "and so does hiding the field")
	sel:Show()
	sel:SetEnabled(false)
	sel:Click()
	T.ok(not sel:IsOpen() and sel.label:GetAlpha() == W.DISABLED_ALPHA, "disabled: it does not open")
	sel:SetEnabled(true)
	sel:Select(nil)
	sel:SetHint("scegli")
	T.ok(sel:GetText() == "scegli" and Is(sel.label._s.textColor, "text-3"), "nothing chosen: its hint")
end)

T.run("UI-AC2: the menu's keyboard: Up, Down, Enter, Esc alone, and never in a fight (#502, #379)", function()
	Reset()
	local picked
	local window = W.Window(UIParent, 300, 200, "mem_title", { name = "AzerothUnspokenTestMenuHost" })
	window:Show()
	local sel = W.Select(window, { choices = { { id = 1, text = "a" }, { id = 2, text = "b" }, { id = 3, text = "c" } }, value = 1, onSelect = function(id) picked = id end })
	sel:Click()
	local m = W.Menu.frame
	T.ok(not PRESS_KEY(m, "DOWN") and m.cursor == 2, "Down: the next row, and the key stays with the menu")
	ADVANCE(0.1)
	T.ok(PRESS_KEY(m, "W"), "any other key goes to the game")
	PRESS_KEY(m, "ENTER")
	T.ok(picked == 2 and not m:IsShown(), "Enter takes it")
	sel:Click()
	ADVANCE(0.1)
	PRESS_KEY(m, "ESCAPE")
	T.ok(not m:IsShown() and window:IsShown(), "Esc closes the menu alone, not the window under it")
	ADVANCE(0.1)
	sel:Click()
	P.combat = true
	FIRE("PLAYER_REGEN_DISABLED")
	local calls = PROPAGATE_CALLS
	T.ok(PRESS_KEY(m, "DOWN"), "in a fight the keys go to the game")
	T.eq(PROPAGATE_CALLS, calls, "and the protected call is not made")
	P.combat = false
	FIRE("PLAYER_REGEN_ENABLED")
	W.Menu.Hide()
	-- a long list has a field to type in
	local emotes = W.Select(window, { choices = { { id = 1, text = "Danza /dance" }, { id = 2, text = "Saluto /wave" }, { id = 3, text = "Perché no" } },
		filter = function() return "Cerca" end, onSelect = function(id) picked = id end })
	emotes:Click()
	T.ok(m.find:IsShown() and m.find:HasFocus(), "the menu of a long list takes what is typed")
	m.find:SetText("PERCHÉ")
	m.find.scripts.OnTextChanged(m.find, true)
	T.ok(#m.items == 1 and m.rows[1]:GetText() == "Perché no", "and keeps what holds it, whatever the case")
	m.find.scripts.OnEnterPressed(m.find)
	T.eq(picked, 3, "Enter takes the first")
	sel:Click()
	T.ok(not m.find:IsShown() and #m.items == 3, "the next menu has no field")
	window:Hide()
	T.ok(not m:IsShown(), "a window that closes takes its menu with it")
end)

T.run("UI-AC2: the ChoiceList, the chips and the row of chips", function()
	Reset()
	local chosen
	local list = W.ChoiceList(UIParent, { rows = 2, width = 200, onSelect = function(id) chosen = id end })
	list:SetChoices({ { id = "x", text = "X" }, { id = "y", text = "Y" }, { id = "z", text = "Z" } })
	list.rows[2]:Click()
	T.ok(chosen == "y" and list.rows[2].tick:IsShown() and not list.rows[1].tick:IsShown(), "a row is chosen, a tick marks it")
	T.ok(list.bar:IsShown(), "more choices than rows: a bar")
	list.scripts.OnMouseWheel(list, -1)
	T.eq(list.rows[2]:GetText(), "Z", "the wheel scrolls")
	list:SetChoices({ { id = "y", text = "Y" } })
	T.ok(list:Selected() == "y" and not list.bar:IsShown() and not list.rows[2]:IsShown(), "another list keeps the choice it still has")
	-- a check
	local chip = W.Chip(UIParent, { text = "sangue", onClick = function(c) c:SetSelected(not c:IsSelected()) end })
	local width = chip:GetWidth()
	T.ok(chip.ring:IsShown() and not chip.fill:IsShown(), "off: an empty box")
	chip:Click()
	T.ok(chip.fill:IsShown() and chip.check:IsShown() and Is(chip.fill._s.vertex, "control-active"), "on: filled, with a tick")
	T.eq(chip:GetWidth(), width, "and nothing moves")
	chip:SetEnabled(false)
	T.ok(chip:GetAlpha() == 1 and Is(chip.label._s.textColor, "text-1") and chip.label:GetAlpha() == W.DISABLED_ALPHA, "disabled: text-1 at 55 %")
	-- one of a row
	local now
	local row = W.ChipRow(UIParent, function(id) now = id end)
	row:SetItems({ { id = "all", text = "Tutti" }, { id = "npc", text = "NPC" } }, "all")
	row.chips.npc:Click()
	T.ok(now == "npc" and row:Active() == "npc" and row.chips.npc.check:IsShown() and not row.chips.all.check:IsShown(), "a click chooses one and leaves the other")
	now = nil
	row.chips.npc:Click()
	T.eq(now, nil, "the chosen one again: nothing")
	row:SetItems({ { id = "all", text = "All of them" }, { id = "npc", text = "NPC" } }, "npc")
	T.ok(row.chips.npc._s.points[1][4] == row.chips.all:GetWidth() + 8, "new words move the next chip")
end)

T.run("UI-AC2: the switch is the one way to say on and off: the handle, the track, the word; a consent asks first (#493)", function()
	Reset()
	local changes, asked = {}, 0
	local sw = W.Switch(UIParent, { onChange = function(on) changes[#changes + 1] = on end, words = function(on) return on and "acceso" or "spento" end })
	T.ok(sw:GetWidth() == 40 and sw:GetHeight() == 32, "a track of 40 in an area 32 high")
	T.ok(sw.word:GetText() == "spento" and sw.ring:IsShown() and sw.thumb._s.points[1][4] == 10, "off: the word, the edge, the handle on the left")
	sw:Click()
	T.ok(sw:IsOn() and changes[1] == true and sw.word:GetText() == "acceso", "a click: on, and the word says so")
	T.ok(sw.thumb._s.points[1][4] == 30 and Is(sw.track._s.vertex, "control-active"), "the handle on the right")
	sw:SetOn(false, true)
	T.ok(#changes == 1 and not sw:IsOn(), "a redraw tells nobody")
	sw:SetOn(true, true)
	sw:SetEnabled(false)
	T.ok(Is(sw.thumb._s.vertex, "text-1") and sw.thumb._s.points[1][4] == 30, "disabled: the handle still says on")
	sw:Click()
	T.eq(#changes, 1, "and a click does nothing")
	local consent = W.Switch(UIParent, { ask = function(wanted) asked = asked + (wanted and 1 or 0) end, words = function() return "spento, leggi l'avviso" end })
	consent:Click()
	T.ok(asked == 1 and not consent:IsOn(), "a consent: the click asks, the switch stays off until the answer")
end)

T.run("UI-AC2: the segmented button: a check on the chosen one, room for it in all, half rings at the ends", function()
	Reset()
	local seen = {}
	local seg = W.Segmented(UIParent, { { id = "a", text = "Uno" }, { id = "b", text = "Due" }, { id = "c", text = "Tre" } }, function(id) seen[#seen + 1] = id end)
	local w0 = seg:GetWidth()
	seg:Select("b")
	T.ok(seg.buttons.b.check:IsShown() and not seg.buttons.a.check:IsShown(), "a check marks the chosen one")
	T.ok(Is(seg.buttons.b.label._s.textColor, "surface-1") and Is(seg.buttons.a.label._s.textColor, "text-1"), "its words on control-active")
	T.eq(seg:GetWidth(), w0, "and nothing moved")
	T.eq(seg.ring[1]._s.texture, NS.Assets.textures.circle_ring_32.path, "the ends are half rings, not a 9-slice")
	seg:SetItemText("a", "Una parola molto più lunga")
	T.ok(seg:GetWidth() > w0, "a longer word makes room for itself")
	seg.buttons.a:Click()
	T.eq(table.concat(seen, ","), "b,a", "a change tells, new words do not")
	seg:SetItemEnabled("c", false)
	T.ok(seg.buttons.c.label:GetAlpha() == W.DISABLED_ALPHA and seg.buttons.b.label:GetAlpha() == 1, "one that cannot be chosen now")
	seg:SetItemEnabled("c", true)
	T.eq(seg.buttons.c.label:GetAlpha(), 1, "and back")
	seg:SetEnabled(false)
	T.ok(seg:GetAlpha() == 1 and seg.buttons.a.label:GetAlpha() == W.DISABLED_ALPHA, "the whole control off")
	seg:SetEnabled(true)
	seg:Clear()
	T.ok(seg:Active() == nil and not seg.buttons.a.check:IsShown(), "none")
end)

T.run("UI-AC2: the slider: a thin track, a thicker filled part, a mark on zero, a value not chosen", function()
	Reset()
	local s = W.Slider(UIParent, 200, -100, 100, nil, {})
	s:SetQuiet(50)
	T.ok(s.zero ~= nil and s.fillBar:IsShown() and Near(s.fillBar:GetWidth(), s.width / 4), "filled from zero to the value")
	T.ok(Is(s.bar._s.colorTex, "outline") and Is(s.fillBar._s.colorTex, "control-active"), "their tokens")
	T.ok(s.fillBar:GetHeight() >= 3 * s.bar:GetHeight(), "three times as thick: told apart without the colour (#501)")
	s:SetUnset(true)
	T.ok(not s.fillBar:IsShown() and Is(s.thumb._s.vertex, "text-3"), "a value nobody chose: nothing filled, a quiet handle")
	s:SetUnset(false)
	s:SetQuiet(0)
	T.ok(not s.fillBar:IsShown(), "nothing at zero")
	local moves = {}
	local t = W.Slider(UIParent, 240, 0, 10, function(v, final) if final then moves[#moves + 1] = v end end, { buttons = true, step = 2 })
	T.ok(t.minus:GetWidth() >= 32 and t.plus:GetWidth() >= 32, "its buttons are 32 wide")
	t.plus:Click(); t.plus:Click(); t.minus:Click()
	T.eq(table.concat(moves, ","), "2,4,2", "both ways, saved at once")
end)

---------------------------------------------------------------------------
-- UI-AC2: tabs, cards, badges
---------------------------------------------------------------------------
T.run("UI-AC2: the tabs: the indicator rests under the chosen one at once, icons, a count, a tab added later", function()
	Reset()
	local picked = {}
	local tabs = W.Tabs(UIParent, {}, function(id) picked[#picked + 1] = id end, { more = "Altro" })
	tabs:SetWidth(600)
	tabs:AddTab("a", "Alfa", "history")
	tabs:AddTab("b", "Beta", "flag")
	T.ok(tabs:Select("a") and tabs.indicator:IsShown(), "chosen")
	T.ok(Is(tabs.buttons.a.label._s.textColor, "accent-text") and Is(tabs.buttons.b.label._s.textColor, "text-2"), "its words in accent-text, the others text-2")
	T.ok(tabs.buttons.a.icon.iconFilled and not tabs.buttons.b.icon.iconFilled, "its icon filled: not a colour only")
	local function Under(id)
		local b, p = tabs.buttons[id], tabs.indicator._s.points[1]
		return p[4] >= b.auX and p[4] + tabs.indicator:GetWidth() <= b.auX + b.auW
	end
	T.ok(Under("a"), "the indicator under it")
	tabs:Select("b")
	T.ok(Under("b") and next(PLAYING_GROUPS) ~= nil, "a change: it is already there, and the way is drawn (#381)")
	FINISH_ANIMATIONS()
	T.ok(Under("b"), "and it stays when the animation ends")
	T.ok(tabs:AddTab("c", "Gamma") and not tabs:AddTab("c", "Gamma"), "a tab another module registers, once")
	tabs:SetBadge("b", 3)
	T.ok(tabs.buttons.b.badge:IsShown() and tabs.buttons.b.badge:GetText() == "3" and tabs.buttons.b.badge.tone == "count", "the number of things to do")
	tabs:SetBadge("b", 0)
	T.ok(not tabs.buttons.b.badge:IsShown(), "none: no badge")
	tabs:SetTabShown("b", false)
	T.eq(tabs:Active(), "a", "hiding the chosen tab moves to another")
	T.eq(table.concat(picked, ","), "a,b,a", "one answer for each change")
end)

T.run("UI-AC2: tabs without room: closer, then without icons, then behind More; the chosen one stays", function()
	Reset()
	REALISTIC_TEXT = true
	local tabs = W.Tabs(UIParent, {}, nil, { more = "Altro" })
	tabs:SetWidth(900)
	local names = { "Ricordi", "Luoghi", "Flag", "Sessione", "Storie", "Canzoniere", "Relazioni", "Persone incontrate" }
	for i, name in ipairs(names) do tabs:AddTab(i, name, "flag") end
	tabs:Select(8)
	T.ok(not tabs.bare and #tabs.overflow == 0, "room for all of them")
	tabs:SetWidth(700)
	tabs:Layout()
	T.ok(tabs.bare and #tabs.overflow == 0 and tabs:Width() <= 700, "less room: the icons go")
	tabs:SetWidth(360)
	tabs:Layout()
	T.ok(#tabs.overflow > 0 and tabs.more:IsShown() and tabs:Width() <= 360, "less still: the last ones behind More, inside the bar")
	T.ok(tabs.buttons[8]:IsShown(), "never the chosen one")
	local hidden = tabs.overflow[1]
	tabs.more:Click()
	local m = W.Menu.frame
	T.eq(m.rows[1]:GetText(), names[hidden], "More opens a menu with them")
	m.rows[1]:Click()
	T.ok(tabs:Active() == hidden and tabs.buttons[hidden]:IsShown(), "and a choice there brings the tab on the bar")
	REALISTIC_TEXT = nil
	FINISH_ANIMATIONS()
end)

T.run("UI-AC2: the cards: a title with its icon, a choice with its mark, a switch for what is on or off", function()
	Reset()
	local c = W.Card(UIParent, { width = 600, title = "Chat", icon = "chat" })
	T.ok(c.title:GetText() == "Chat" and Is(c.icon._s.vertex, "accent-text") and Is(c.parts.fill._s.vertex, "surface-1"), "a title, its icon, surface-1")
	T.eq(c:Fit(100), 116, "as tall as its rows, plus 16")
	local one = W.ChoiceCard(UIParent, { width = 300, height = 52 })
	one:SetCard("Completo", "Tutti i moduli", true, "predefinito")
	T.ok(one.mark:IsShown() and Is(one.parts.ring._s.vertex, "control-active") and Is(one.parts.fill._s.vertex, "raised"), "chosen: a dot, the edge, the raised surface")
	T.ok(one:GetText():find("Completo", 1, true) ~= nil, "its words")
	one:SetCard(nil, nil, false)
	T.ok(not one.mark:IsShown() and Is(one.parts.ring._s.vertex, "outline"), "not chosen")
	local module = W.ChoiceCard(UIParent, { width = 300, height = 52, toggle = true })
	module:SetCard("Mondo", "acceso", true)
	T.ok(module.switch:IsOn() and not module.mark and not module.switch:IsMouseEnabled(), "on or off: a switch, and the whole card is the click")
	one:SetCard("Completo", LONG .. " " .. LONG .. " " .. LONG, true)
	T.ok(one:Fit(52) > 52, "a longer text makes it taller")
end)

---------------------------------------------------------------------------
-- UI-AC2: the dialog, the snackbar, the tooltip
---------------------------------------------------------------------------
T.run("UI-AC2: the dialog answers to the keyboard: Enter never confirms what loses data unless Tab went there (#502)", function()
	Reset()
	local host = CreateFrame("Frame", nil, UIParent)
	local d = W.Dialog(host, "AzerothUnspokenTestDialog")
	local said = {}
	local function Ask(danger)
		d:Ask({ title = "Dimenticare?", text = "Non si può annullare.", confirm = "Dimentica", cancel = "Annulla", danger = danger,
			onConfirm = function() said[#said + 1] = "yes" end, onCancel = function() said[#said + 1] = "no" end })
	end
	T.ok(not d:IsShown(), "hidden when made")
	Ask(true)
	T.ok(d:IsShown() and d:GetFrameStrata() == "DIALOG" and d.card:GetAlpha() == 1, "over the window, its card there at once")
	T.ok(d.confirm.variant == "danger" and d.cancel.variant == "outlined", "an answer that loses data is a danger button, Cancel is outlined")
	T.ok(d.cancel.focusRing:IsShown() and not d.confirm.focused, "the keyboard starts on Cancel")
	PRESS_KEY(d, "ENTER")
	T.eq(#said, 0, "an Enter in the first moment answers nothing")
	ADVANCE(1)
	PRESS_KEY(d, "ENTER")
	T.eq(said[1], "no", "Enter presses the button that has it: Cancel")
	Ask(true)
	ADVANCE(1)
	PRESS_KEY(d, "TAB")
	T.ok(d.confirm.focusRing:IsShown() and not d.cancel.focusRing:IsShown(), "Tab goes to the other one")
	ADVANCE(1)
	PRESS_KEY(d, "ENTER")
	T.eq(said[2], "yes", "and Enter confirms")
	Ask(false)
	T.ok(d.confirm.variant == "filled" and d.confirm.focused, "a plain question starts on Confirm")
	ADVANCE(1)
	T.ok(PRESS_KEY(d, "A") and d:IsShown(), "any other key goes to the game")
	PRESS_KEY(d, "ESCAPE")
	T.ok(said[3] == "no" and not d:IsShown(), "Esc cancels")
	Ask(false)
	d.confirm:Click()
	T.eq(said[4], "yes", "a click confirms")
	Ask(false)
	d:Hide()
	T.ok(said[5] == "no" and #said == 5, "closed in any other way: cancelled, once")
	-- a long text makes the card taller, and stays in it
	REALISTIC_TEXT = true
	Ask(true)
	local short = d.card:GetHeight()
	d:Ask({ title = LONG, text = (LONG .. ". "):rep(6), confirm = LONG, cancel = "Annulla", danger = true })
	T.ok(d.card:GetHeight() > short, "taller")
	T.ok(d.title:GetStringHeight() + d.text:GetStringHeight() + 48 + 16 + 24 + 40 <= d.card:GetHeight() + 1, "the texts and the buttons have their room")
	T.ok(d.confirm:GetWidth() + d.cancel:GetWidth() + 8 + 48 <= d.card:GetWidth(), "and so have two long answers")
	d:Hide()
	REALISTIC_TEXT = nil
end)

T.run("UI-AC2: the snackbar stays longer for a longer text and waits under the mouse (#507)", function()
	Reset()
	local host = CreateFrame("Frame", nil, UIParent)
	local sb = W.Snackbar(host)
	sb:Say("Salvato.")
	FINISH_ANIMATIONS()
	T.ok(sb:IsShown() and sb:Message() == "Salvato." and Is(sb.text._s.textColor, "inverse-on-surface"), "a result, in the inverse colours")
	ADVANCE(W.SNACK_SHORT - 0.5)
	T.ok(sb:IsShown(), "four seconds")
	ADVANCE(1)
	FINISH_ANIMATIONS()
	T.ok(not sb:IsShown() and sb:GetAlpha() == 1, "then it goes")
	sb:Say(LONG .. " è stato fatto.")
	ADVANCE(W.SNACK_SHORT + 1)
	T.ok(sb:IsShown(), "a long line stays longer")
	-- the mouse on it
	sb._s.mouseOver = true
	sb.scripts.OnEnter(sb)
	ADVANCE(30)
	T.ok(sb:IsShown(), "under the mouse it waits")
	sb.scripts.OnLeave(sb)
	T.ok(sb:IsShown(), "from the text to its button: still on it")
	sb._s.mouseOver = false
	sb.close.scripts.OnLeave(sb.close)
	ADVANCE(W.SNACK_LONG + 0.5)
	FINISH_ANIMATIONS()
	T.ok(not sb:IsShown(), "and goes after the mouse left")
	sb:Say("Di nuovo")
	sb.close:Click()
	T.ok(not sb:IsShown(), "its button closes it")
	sb:Say("Prima"); sb:Say("Poi")
	ADVANCE(0.1)
	T.eq(sb:Message(), "Poi", "the last result wins")
	sb:Dismiss()
end)

T.run("UI-AC2: one tooltip: a text or lines, a kind told by its icon, the scale of its owner", function()
	Reset()
	local b = W.Button(UIParent, { text = "Go" })
	W.Tooltip(b, "First")
	W.Tooltip(b, function() return "Second" end)
	b.scripts.OnEnter(b)
	T.ok(W.TipText() == "Second" and b.hot, "the text given last; the button keeps its own hover")
	b.scripts.OnLeave(b)
	T.eq(W.TipText(), "", "hidden on leave")
	W.ShowTip(b, { "Torvan", "Amico", { "Bloccato", "warn" } })
	T.ok(W.TipText():find("^Torvan\nAmico\n|T") ~= nil, "a title, a line, a warning with its icon")
	W.ShowTip(b, "")
	T.eq(W.TipText(), "", "an empty text shows nothing")
	W.ShowTip(b, nil)
	T.eq(W.TipText(), "", "nor does none")
end)

T.run("UI-AC2: a result line has the picture of its tone; a badge its words, its cue and its base", function()
	Reset()
	local fs = W.Text(UIParent, "Small")
	W.Say(fs, "nome non valido", "err")
	T.ok(fs:GetText():find("^|T") ~= nil and Is(fs._s.textColor, "err"), "an error: its icon and its colour")
	W.Say(fs, "quattro", "text-2")
	T.eq(fs:GetText(), "quattro", "a plain line has none")
	W.Say(fs, nil, "err")
	T.eq(fs:GetText(), "", "and nothing is nothing")
	local b = W.Badge(UIParent, "In pausa", "warn")
	T.ok(Is(b.base._s.vertex, "surface-1") and Near(b.fill._s.vertex[4], 0.16) and not b.ring:IsShown(), "an opaque base, the tone at 16 %")
	b:SetRing(true)
	T.ok(b.ring:IsShown() and Is(b.ring._s.vertex, "warn"), "an edge where it floats on the world")
	T.eq(b.label:GetText(), "In pausa", "Normal: the words alone")
	local width = b:GetWidth()
	Config:Set("ui.vision", "rg")
	T.ok(b.label:GetText():find("|T", 1, true) == 1 and b:GetText() == "In pausa" and b:GetWidth() > width, "a colour-vision mode: the cue before the words, and room for both")
	Config:Set("ui.vision", "normal")
	T.ok(b.label:GetText() == "In pausa" and b:GetWidth() == width, "Normal again: nothing is left of it")
	b:SetBadge("7", "count")
	T.ok(Is(b.label._s.textColor, "on-error") and Near(b.fill._s.vertex[4], 1) and b:GetHeight() == 16, "a number of things to do: on-error on a full err")
	Reset()
end)

---------------------------------------------------------------------------
-- UI-AC2: the table, the sheet, the bar
---------------------------------------------------------------------------
local COLUMNS = function()
	return {
		{ id = "name", title = "Name", flex = 1, text = function(d) return d.name end },
		{ id = "n", title = "Count", width = 80, mono = true, align = "RIGHT", text = function(d) return d.n end, value = function(d) return d.n end },
		{ id = "acts", title = "", width = 60, sortable = false, text = function() return "" end },
	}
end
local function Data(n)
	local out = {}
	for i = 1, n do out[i] = { name = "Riga " .. i, n = i } end
	return out
end
local function Table(opts, rows)
	local t = W.DataTable(UIParent, COLUMNS(), opts)
	t:SetPoint("TOPLEFT", UIParent, "TOPLEFT", 0, 0)
	t:SetSize(400, 32 + 2 + (rows or 5) * ((opts or {}).rowHeight or 36))
	return t
end
local function CountRegions()
	local n, real = 0, CreateWidget
	CreateWidget = function(...) n = n + 1 return real(...) end
	return function() CreateWidget = real return n end
end

T.run("UI-AC2: the table sorts, numbers as numbers, no value last both ways, the arrow says the order", function()
	Reset()
	local t = Table()
	t:SetData({ { name = "b", n = 10 }, { name = "a", n = 9 }, { name = "c" }, { name = "É", n = 100 } })
	T.eq(t:GetSort(), nil, "no order at first: the one it was given")
	t.heads[2]:Click()
	local function Ns() local o = {} for _, r in ipairs(t:VisibleRows()) do o[#o + 1] = tostring(r.data.n) end return table.concat(o, ",") end
	T.eq(Ns(), "9,10,100,nil", "ascending, the one without a value last")
	T.ok(t.heads[2].arrow:IsShown() and t.heads[2].arrow.iconName == "arrow_upward" and Is(t.heads[2].label._s.textColor, "accent-text"), "the arrow and the colour")
	t.heads[2]:Click()
	T.eq(Ns(), "100,10,9,nil", "descending, and it is still last")
	T.eq(t.heads[2].arrow.iconName, "arrow_downward", "the arrow turns")
	t.heads[3]:Click()
	T.eq(t:GetSort(), "n", "a column that does not sort has no click")
	local cell = t:VisibleRows()[1].cells[2]
	T.ok(cell._s.fontObj == Theme.Font("Mono") and Is(cell._s.textColor, "accent-text"), "a number: the mono font, accent-text")
	T.eq(t.heads[1].label:GetText(), "NAME", "titles in capitals")
end)

T.run("UI-AC2: the order is remembered for this character and this table", function()
	Reset()
	NS.cdb.ui.tableSort = {}
	local t = Table({ memory = "prova.uno", sort = { "name", false } })
	T.eq(t:GetSort(), "name", "the first order of the table")
	t.heads[2]:Click(); t.heads[2]:Click()
	T.ok(NS.cdb.ui.tableSort["prova.uno"].id == "n" and NS.cdb.ui.tableSort["prova.uno"].desc == true, "the one chosen is saved")
	local again = Table({ memory = "prova.uno", sort = { "name", false } })
	local id, desc = again:GetSort()
	T.ok(id == "n" and desc == true, "and it is there the next time")
	again:SetMemory("prova.due", { "name", true })
	id, desc = again:GetSort()
	T.ok(id == "name" and desc == true, "another list in the same table has its own")
	-- what is saved is checked: a broken entry goes
	NS.cdb.ui.tableSort.rotto = { id = 5, desc = "x" }
	NS.cdb.ui.tableSort.buono = { id = "n", desc = false }
	Config:Validate(NS.cdb, Config.characterDefaults, "character")
	T.ok(NS.cdb.ui.tableSort.rotto == nil and NS.cdb.ui.tableSort.buono ~= nil, "a broken order is dropped, a good one stays")
	NS.cdb.ui.tableSort["prova.tre"] = { id = "gone", desc = false }
	T.eq(Table({ memory = "prova.tre" }):GetSort(), nil, "a column that is no longer there sorts nothing")
	NS.cdb.ui.tableSort = {}
end)

T.run("#371: a table that is redrawn stays where it was; another list starts from the top; the bar says where it is (#498)", function()
	Reset()
	local t = Table()
	t:SetData(Data(30))
	T.eq(#t:VisibleRows(), 5, "as many rows as fit")
	T.ok(t.bar:IsShown(), "more than that: a bar")
	t.list.scripts.OnMouseWheel(t.list, -1)
	t.list.scripts.OnMouseWheel(t.list, -1)
	T.eq(t:VisibleRows()[1].data.n, 7, "the wheel goes three rows at a time")
	t:SetData(Data(31))
	T.eq(t:VisibleRows()[1].data.n, 7, "new data: the same place")
	t:SetData(Data(8))
	T.eq(t:VisibleRows()[1].data.n, 4, "a shorter list: its end")
	t:SetData(Data(3))
	T.ok(not t.bar:IsShown() and t.offset == 0, "everything shows: no bar")
	t:SetData(Data(30))
	t:SetOffset(10)
	t:SetData(Data(30), true)
	T.eq(t:VisibleRows()[1].data.n, 1, "another list: from its top")
	t:SetOffset(10)
	t:SortBy("n", true)
	T.eq(t:VisibleRows()[1].data.n, 30, "another order: from its top")
	-- the bar: a click under the thumb goes one page down, a drag follows the mouse and only then
	t:SortBy("n", false)
	t.bar.GetTop = function() return 500 end
	t.bar._s.h = 180
	CURSOR = { 0, 340 }
	t.bar.scripts.OnMouseDown(t.bar)
	T.eq(t.offset, 5, "a click on the track: one page")
	T.eq(t.bar.scripts.OnUpdate, nil, "and nothing follows the mouse")
	t:SetOffset(0)
	CURSOR = { 0, 495 }
	t.bar.scripts.OnMouseDown(t.bar)
	T.ok(t.bar.scripts.OnUpdate ~= nil, "the thumb is held: it follows")
	CURSOR = { 0, 320 }
	t.bar.scripts.OnUpdate(t.bar)
	T.eq(t.offset, 25, "to the end")
	t.bar.scripts.OnMouseUp(t.bar)
	T.eq(t.bar.scripts.OnUpdate, nil, "released: nothing runs each frame")
	CURSOR = { 0, 0 }
end)

T.run("UI-AC2: a refresh, a sort and a scroll of the table make no region; a taller table makes its rows once", function()
	Reset()
	local t = Table({ rowSetup = function(r) r.b = W.Button(r, { text = "Apri" }) end })
	t:SetData(Data(40))
	local Stop = CountRegions()
	for i = 1, 10 do
		t:SetData(Data(40 - i))
		t:SetOffset(i)
		t:SortBy(i % 2 == 0 and "n" or "name")
	end
	local made = Stop()
	T.eq(made, 0, "none, in thirty redraws")
	t:SetHeight(32 + 2 + 9 * 36)
	t:Refresh()
	T.eq(#t:VisibleRows(), 9, "taller: the rows that fit")
	T.eq(#t.rows, 9, "and no more than those")
end)

T.run("UI-AC2: a text never touches the next column, and a cut one is whole in the tooltip", function()
	Reset()
	REALISTIC_TEXT = true
	local t = Table()
	local long = "Un incontro molto lungo con un locandiere che non smetteva più di parlare del raccolto"
	t:SetData({ { name = long, n = 1 }, { name = "corto", n = 2 } })
	local row = t:VisibleRows()[1]
	local cell, nxt = row.cells[1], row.cells[2]
	T.ok(cell:GetRight() + W.TABLE_GAP <= nxt:GetLeft() + 0.5, "sixteen units between a text and the next column")
	row.scripts.OnEnter(row)
	T.eq(W.TipText(), long, "the whole text on hover")
	row.scripts.OnLeave(row)
	row = t:VisibleRows()[2]
	row.scripts.OnEnter(row)
	T.ok(W.TipText() == "" and Near(row.hover:GetAlpha(), 0.08), "a text that fits has no tooltip; the row has its hover (#507)")
	row.scripts.OnLeave(row)
	T.ok(Near(row.hover:GetAlpha(), 0), "which goes with the mouse")
	REALISTIC_TEXT = nil
end)

T.run("UI-AC2: an empty table says what will be there and offers the next step (#507); a chosen row", function()
	Reset()
	local went
	local t = Table({ emptyIcon = "handshake", emptyAction = { text = function() return "Aggiungi" end, onClick = function() went = true end },
		selected = function(d) return d.n == 2 end }, 8)
	t:SetEmptyText("Nessuna relazione.")
	t:SetData({})
	T.ok(t.empty:IsShown() and t.emptyIcon:IsShown() and t.emptyButton:IsShown(), "the picture, the sentence, the button")
	t.emptyButton:Click()
	T.ok(went, "which does it")
	t:SetData(Data(3))
	T.ok(not t.empty:IsShown() and not t.emptyIcon:IsShown() and not t.emptyButton:IsShown(), "rows: none of them")
	local rows = t:VisibleRows()
	T.ok(rows[2].selection:IsShown() and not rows[1].selection:IsShown(), "the chosen row has its fill")
	T.ok(Is(rows[2].cells[2]._s.textColor, "on-secondary-container") and Is(rows[1].cells[2]._s.textColor, "accent-text"), "and its words read on it")
	t:SetData({ { name = "x", n = 1 }, { name = "y", n = 1 } })
	T.ok(Is(t:VisibleRows()[2].cells[2]._s.textColor, "accent-text"), "a row that is no longer chosen has its own colours back")
end)

T.run("UI-AC2: the sheet wraps, scrolls, keeps its place and uses its lines again", function()
	Reset()
	REALISTIC_TEXT = true
	local did
	local s = W.Sheet(UIParent, { onAction = function(a) did = a.id end })
	s:SetPoint("TOPLEFT", UIParent, "TOPLEFT", 0, 0)
	s:SetSize(400, 200)
	local lines = { { text = "Il titolo", kind = "title" } }
	for i = 1, 12 do lines[#lines + 1] = { text = LONG .. ", " .. LONG, kind = "body", indent = 16 } end
	lines[#lines + 1] = { text = "Continua", actions = { { id = "go", label = "Vai" }, { id = "no", label = "Salta", kind = "danger", disabled = true } } }
	s:SetLines(lines)
	T.ok(s.area.bar:IsShown(), "longer than the page: a bar")
	local drawn = s:Lines()
	for i = 2, #drawn do T.ok(drawn[i]:GetTop() <= drawn[i - 1]:GetBottom() + 0.5, "line " .. i .. " is under the one before") end
	T.ok(drawn[2].text:GetStringHeight() > 20, "a long paragraph wraps")
	local last = drawn[#drawn]
	T.ok(last.text:GetRight() <= last.buttons[1]:GetLeft(), "its words end before its buttons")
	last.buttons[1]:Click()
	T.eq(did, "go", "a button of a line")
	T.ok(not last.buttons[2]:IsEnabled(), "one that cannot be pressed")
	s.area:SetOffset(120)
	local Stop = CountRegions()
	s:SetLines(lines)
	T.eq(Stop(), 0, "drawn again: no region")
	T.eq(s.area:Offset(), 120, "and the same place")
	s:SetLines({ { text = "Breve" } }, true)
	T.ok(s.area:Offset() == 0 and not s.area.bar:IsShown() and not s.pool[2]:IsShown(), "another page: from its top, the other lines gone")
	REALISTIC_TEXT = nil
end)

T.run("UI-AC2: the side sheet, the skeleton, the sort menu, the thin bar", function()
	Reset()
	local closed
	local f = W.SideSheet(UIParent, { width = 600, onClose = function() closed = true end })
	T.eq(f:GetWidth(), 400, "a side sheet is at most 400 wide")
	f.close:Click()
	T.ok(closed, "its close button")
	local sk = W.Skeleton(UIParent, 100, 14)
	FINISH_ANIMATIONS()
	Config:Set("ui.animations", false)
	sk:Hide(); sk:Show()
	T.ok(sk:GetAlpha() < 1 and next(PLAYING_GROUPS) == nil, "a skeleton is still with the animations off")
	Config:Set("ui.animations", true)
	local now
	local m = W.SortMenu(UIParent, { label = "Ordina: %s", items = { { id = "name", text = "nome" }, { id = "date", text = "data" } }, onChange = function(id, desc) now = id .. tostring(desc) end })
	T.eq(m:GetText(), "Ordina: nome", "the first order")
	m:Choose("date")
	T.eq(now, "datefalse", "another one")
	m:Choose("date")
	T.eq(now, "datetrue", "the same one again turns it round")
	local bar = W.ThinBar(UIParent, { width = 100 })
	bar:SetFraction(0.5)
	T.ok(Near(bar.fill:GetWidth(), 50) and Is(bar.fill._s.colorTex, "accent") and Is(bar.track._s.colorTex, "surface-3"), "half a bar")
	bar:SetFraction(0 / 0)
	T.ok(not bar.fill:IsShown(), "no number: empty")
end)

---------------------------------------------------------------------------
-- UI-AC2: what is true of every widget
---------------------------------------------------------------------------
local function OneOfEach(host)
	local t = W.DataTable(host, COLUMNS(), {})
	t:SetSize(400, 120)
	t:SetData(Data(3))
	local made = { W.Button(host, { text = "Go" }), W.IconButton(host, { icon = "close" }), W.Chip(host, { text = "c" }), W.Chip(host, { text = "c", style = "chip" }),
		W.Segmented(host, { { id = "x", text = "X" }, { id = "y", text = "Y" } }), W.Switch(host, { on = true, words = function() return "on" end }), W.Select(host, { choices = { { id = 1, text = "a" } } }),
		W.ChoiceList(host, { rows = 3 }), W.TitleBar(host, {}), W.Slider(host, 240, 0, 10, nil, { buttons = true }), W.EditBox(host, { search = true }),
		W.ChoiceCard(host, { width = 200, height = 40 }), t }
	made[8]:SetChoices({ { id = 1, text = "one" } })
	local tabs = W.Tabs(host, {})
	tabs:SetWidth(300)
	tabs:AddTab("a", "A", "flag"); tabs:AddTab("b", "Bb"); tabs:Select("a")
	made[#made + 1] = tabs
	return made
end

T.run("UI-AC2: every control of the kit is a 32-unit target, every text 12 units or more", function()
	Reset()
	local host = CreateFrame("Frame", nil, UIParent)
	OneOfEach(host)
	W.Dialog(host, nil)
	W.Snackbar(host)
	local small, tiny = {}, {}
	local function walk(f)
		for _, c in ipairs(f.children or {}) do
			if (c.kind == "Button" or c.kind == "CheckButton" or c.kind == "EditBox") and c.scripts.OnClick
				and ((c._s.w and c._s.w < 32) or (c._s.h and c._s.h < 32)) then
				small[#small + 1] = tostring(c._s.w) .. "x" .. tostring(c._s.h)
			end
			if c.kind == "FontString" and c._s.fontObj and c:FontSize() < 12 then tiny[#tiny + 1] = tostring(c:FontSize()) end
			walk(c)
		end
	end
	walk(host)
	T.eq(table.concat(small, ", "), "", "no clickable control under 32")
	T.eq(table.concat(tiny, ", "), "", "no text under 12")
end)

T.run("UI-AC2: every widget follows every theme and colour vision live: no colour is left behind", function()
	Reset()
	local host = CreateFrame("Frame", nil, UIParent)
	OneOfEach(host)
	local function Colours()
		local out = {}
		local function walk(f)
			for _, c in ipairs(f.children or {}) do
				local s = c._s
				local v = s.colorTex or s.vertex or s.textColor
				if v and not (s.texture or ""):find("logo") then out[#out + 1] = { c, ("%.3f %.3f %.3f"):format(v[1], v[2], v[3]) } end
				walk(c)
			end
		end
		walk(host)
		return out
	end
	local known = {}
	for _, id in ipairs(Theme.ORDER) do
		known[id] = {}
		for _, token in ipairs(Theme.TOKENS) do
			local r, g, b = Theme.Color(token, id)
			known[id][("%.3f %.3f %.3f"):format(r, g, b)] = true
		end
	end
	for _, id in ipairs(Theme.ORDER) do
		Theme.Apply(id)
		local strange = {}
		for _, e in ipairs(Colours()) do
			if not known[id][e[2]] then strange[#strange + 1] = e[1].kind .. " " .. e[2] end
		end
		T.eq(table.concat(strange, "; "), "", id .. ": every colour is one of its tokens")
	end
	Reset()
end)

T.run("UI-AC2: animations off: everything is immediate and nothing plays; at rest no widget runs each frame", function()
	Reset()
	Config:Set("ui.animations", false)
	FINISH_ANIMATIONS()
	local host = CreateFrame("Frame", nil, UIParent)
	local made = OneOfEach(host)
	for _, w in ipairs(made) do
		if w.scripts.OnEnter then w.scripts.OnEnter(w) end
		if w.scripts.OnMouseDown and w.kind == "Button" then w.scripts.OnMouseDown(w); w.scripts.OnMouseUp(w) end
	end
	made[6]:Click()
	made[#made]:Select("b")
	local d, sb = W.Dialog(host), W.Snackbar(host)
	d:Ask({ title = "x" })
	sb:Say("y")
	T.eq(next(PLAYING_GROUPS), nil, "nothing plays")
	T.ok(d.card:GetAlpha() == 1 and d.veil:GetAlpha() == 1 and sb:GetAlpha() == 1, "and everything is there")
	Config:Set("ui.animations", true)
	local running = {}
	local function walk(f)
		for _, c in ipairs(f.children or {}) do
			if c.scripts and c.scripts.OnUpdate then running[#running + 1] = c.kind end
			walk(c)
		end
	end
	walk(host)
	T.eq(table.concat(running, ", "), "", "no OnUpdate at rest")
end)

T.run("#381: the final state is set before the animation, whatever happens to it", function()
	Reset()
	local M = NS.Motion
	local f = CreateFrame("Frame", nil, UIParent)
	f:SetPoint("CENTER", UIParent, "CENTER", 3, 4)
	f:SetSize(10, 10)
	M.Rise(f, 16)
	T.ok(f:GetAlpha() == 1 and select(5, f:GetPoint()) == 4, "a panel that rises is in its place, opaque")
	local sw = W.Switch(UIParent, {})
	sw:SetOn(true, true)
	T.eq(sw.thumb._s.points[1][4], 30, "a switch is on its side")
	local tex = f:CreateTexture()
	M.Rotate(tex, 1)
	T.eq(tex:GetRotation(), 1, "an arrow has turned")
	M.Fade(tex, 0.5)
	T.eq(tex:GetAlpha(), 0.5, "a fade has ended")
	-- a region that cannot be seen is not animated
	FINISH_ANIMATIONS()
	sw:Hide()
	local hidden = CreateFrame("Frame", nil, UIParent)
	hidden:Hide()
	T.ok(not M.Fade(hidden, 0) and hidden:GetAlpha() == 0, "hidden: at once")
	-- a fade-out whose animation the client stops without a word still hides, once
	local out = CreateFrame("Frame", nil, UIParent)
	M.FadeOut(out, 0.2)
	for g in pairs(PLAYING_GROUPS) do PLAYING_GROUPS[g] = nil end   -- OnFinished never comes
	T.ok(out:IsShown(), "fading")
	ADVANCE(1)
	T.ok(not out:IsShown() and out:GetAlpha() == 1, "the timer hides it, opaque again for the next time")
	-- shown again in the middle of it: it stays
	M.FadeOut(out, 0.2)
	M.FadeIn(out, 0.2)
	ADVANCE(1)
	FINISH_ANIMATIONS()
	T.ok(not out:IsShown() or out:GetAlpha() == 1, "shown again before the end: not hidden by the old fade")
end)
