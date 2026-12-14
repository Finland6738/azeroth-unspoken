-- Tests of the main window (UI-AC3, docs/specs/ui-style.md section 7): the shell (destinations, pages, commands, key bindings), its
-- place and size on every screen and at every scale, the places saved before it, a fight, the narrator's box beside it, the Speak
-- button's menu, the size of the text and the client's own Settings. Only the mock client: nothing here has run in the game.
local NS = ...
local W, Config, Shell, Main, Narrator, Gateway = NS.Widgets, NS.Config, NS.Shell, NS.MainWindow, NS.Narrator, NS.Gateway
local NAME = "AzerothUnspokenWindow"

local DEFAULTS = { windowScale = 1, textSize = "normal", railLabels = false, theme = "nebula" }

local function Screen(w, h)
	SCREEN_W, SCREEN_H = w, h
	UIParent._s.w, UIParent._s.h = w, h
end

local function Reset()
	P.combat, P.target = false, nil
	NS.db.locale = "en"
	NS.db.ui.wizardDone = true
	NS.db.chat.mode = "PRIVATE"
	if NS.paused then NS.Director:SetPaused(false) end
	Gateway:Discard()
	Narrator:Clear()
	Shell:Close()
	Screen(1024, 768)
	for k, v in pairs(DEFAULTS) do if NS.db.ui[k] ~= v then Config:Set("ui." .. k, v) end end
	NS.cdb.windows = {}
	Main:ResetPosition()
	NS.Diagnostics.errors = {}
	SENT = {}
	ADVANCE(100)
end

local function Cmd(text)
	SENT = {}
	SlashCmdList.AZEROTHUNSPOKEN(text)
	return table.concat(SENT, "\n")
end

-- the window on the screen, in the screen's units, from where its frame is anchored and how large it is
local function OnScreen()
	local f = _G[NAME]
	local point, rel, relPoint, x, y = f:GetPoint()
	T.ok(point == "CENTER" and rel == UIParent and relPoint == "CENTER", "anchored by its centre")
	local k = f:GetScale()
	local cx, cy, w, h = SCREEN_W / 2 + x * k, SCREEN_H / 2 + y * k, f:GetWidth() * k, f:GetHeight() * k
	return cx - w / 2, cy - h / 2, cx + w / 2, cy + h / 2
end

local function Whole(where)
	local l, b, r, t = OnScreen()
	T.ok(l >= -0.01 and b >= -0.01 and r <= SCREEN_W + 0.01 and t <= SCREEN_H + 0.01,
		("%s: whole on the screen [%.1f %.1f %.1f %.1f]"):format(where, l, b, r, t))
	local f = _G[NAME]
	T.ok(f:GetWidth() >= Main.MIN_WIDTH - 0.01 and f:GetHeight() >= Main.MIN_HEIGHT - 0.01, where .. ": never narrower than its pages need")
	local ml, mb, mr, mt = Main:Rect()
	T.ok(math.abs(ml - l) < 0.01 and math.abs(mb - b) < 0.01 and math.abs(mr - r) < 0.01 and math.abs(mt - t) < 0.01, where .. ": and it knows where it is")
end

local function EveryPage()
	local keys = {}
	for _, dest in ipairs(Shell.ORDER) do
		local pages = Shell:Pages(dest)
		if pages then for _, p in ipairs(pages) do keys[#keys + 1] = dest .. ":" .. p.id end else keys[#keys + 1] = dest end
	end
	return keys
end

---------------------------------------------------------------------------
-- The shell
---------------------------------------------------------------------------
T.run("UI-AC3: nothing is built at login: the window when it is opened, a destination when it is seen", function()
	T.eq(_G[NAME], nil, "no window yet")
	T.eq(_G.AzerothUnspokenJournal, nil, "and none of the windows it replaces")
	T.eq(_G.AzerothUnspokenRelations, nil, "nor Relationships")
	T.eq(_G.AzerothUnspokenProfile, nil, "nor the soul")
	T.ok(NS.SettingsFrame.panel ~= nil and not NS.SettingsFrame.panel.built, "the client's Settings have an empty frame")
	NS.db.ui.wizardDone = true
	T.ok(Shell:Open("soul"), "the soul opens")
	T.ok(_G[NAME] ~= nil and _G[NAME]:IsShown(), "in the window")
	local n = 0
	for _ in pairs(Shell.parts.frames) do n = n + 1 end
	T.eq(n, 1, "only the soul is built")
	Shell:Open("settings:chat")
	local pages = 0
	for _ in pairs(NS.SettingsFrame.views[1].pages) do pages = pages + 1 end
	T.eq(pages, 1, "and of the settings only the page on screen")
	Shell:Close()
end)

T.run("UI-AC3: every destination and every page opens, says its name and is remembered", function()
	Reset()
	local keys = EveryPage()
	T.eq(table.concat(keys, " "), "journal:memories journal:places journal:flags journal:session journal:stories journal:songbook "
		.. "relations:list relations:people relations:options soul settings:general settings:appearance settings:narrator settings:chat "
		.. "settings:npcs settings:wheel settings:modules settings:privacy info", "the map of section 7.4")
	for _, key in ipairs(keys) do
		T.ok(Shell:Open(key), key .. ": opens")
		local dest, page = Shell:Current()
		T.eq(page and dest .. ":" .. page or dest, key, key .. ": on screen")
		T.eq(NS.cdb.ui.page, key, key .. ": remembered for the character")
		local parts = Shell.parts
		T.eq(parts.name:GetText(), NS:L("nav_" .. dest), key .. ": the row says the destination")
		for id, item in pairs(parts.items) do T.eq(item.active, id == dest, key .. ": the rail marks it, and only it (" .. id .. ")") end
		for id, f in pairs(parts.frames) do T.eq(f:IsShown(), id == dest, key .. ": one page at a time (" .. id .. ")") end
		local tabs = parts.tabs[dest]
		T.eq(tabs ~= nil, page ~= nil, key .. ": tabs only with more than one page")
		if tabs then T.ok(tabs:IsShown() and tabs:Active() == page, key .. ": its tab is chosen") end
		for id, other in pairs(parts.tabs) do T.eq(other:IsShown(), id == dest, key .. ": no other row of tabs (" .. id .. ")") end
	end
	T.eq(#NS.Diagnostics.errors, 0, "no failure")
	-- a click on the rail: the page seen last in that destination
	Shell:Open("journal:places")
	Shell.parts.items.settings:Click()
	T.eq(table.concat({ Shell:Current() }, ":"), "settings:privacy", "the rail goes back to the page seen last")
	Shell.parts.items.journal:Click()
	T.eq(table.concat({ Shell:Current() }, ":"), "journal:places", "and back")
	Shell.parts.tabs.journal.buttons.songbook:Click()
	T.eq(table.concat({ Shell:Current() }, ":"), "journal:songbook", "a click on a tab")
	-- a page that does not exist opens the destination all the same; a destination that does not exist opens nothing
	T.ok(Shell:Open("journal:nothing") and select(2, Shell:Current()) == "songbook", "an unknown page: the last one")
	T.ok(not Shell:Open("nothing"), "an unknown destination: no")
	Reset()
end)

T.run("UI-AC3: a destination that cannot be built answers no, and the rest goes on", function()
	Reset()
	Shell:Register({ id = "broken", label = "nav_info", icon = "info", build = function() error("no") end, draw = function() end })
	T.ok(not Shell:Open("broken"), "it says no: the command can answer in the chat")
	T.eq(#NS.Diagnostics.errors, 1, "the failure is in /au debug")
	T.ok(Shell:Open("journal"), "and the journal opens")
	Shell.views.broken = nil
	Reset()
end)

T.run("UI-AC3: every command opens its page; journal, relationships and soul close it when it is the one on screen", function()
	Reset()
	for _, case in ipairs({ { "journal", "journal", true }, { "stories journal", "journal:stories" }, { "songbook", "journal:songbook" },
		{ "relationships", "relations", true }, { "rel", "relations", true }, { "relations", "relations", true }, { "soul", "soul", true },
		{ "options", "settings" }, { "settings", "settings" }, { "about", "info" } }) do
		Shell:Close()
		Cmd(case[1])
		local dest, page = Shell:Current()
		T.ok(Main:IsOpen() and (case[2] == dest or case[2] == dest .. ":" .. tostring(page)), "/au " .. case[1] .. ": " .. case[2])
		-- from another destination it goes to its own, without closing
		Shell:Open(dest == "info" and "journal" or "info")
		Cmd(case[1])
		T.ok(Main:IsOpen() and Shell:Current() == dest, "/au " .. case[1] .. " from another page")
		Cmd(case[1])
		T.eq(Main:IsOpen(), not case[3], "/au " .. case[1] .. " again: " .. (case[3] and "closes" or "stays"))
	end
	T.eq(#NS.Diagnostics.errors, 0, "no failure")
	Reset()
end)

T.run("UI-AC3: the key bindings: each one opens and closes its destination, none is bound by the addon", function()
	Reset()
	for dest, fn in pairs({ journal = AzerothUnspoken_Journal, relations = AzerothUnspoken_Relations, soul = AzerothUnspoken_Soul,
		settings = AzerothUnspoken_Settings }) do
		fn()
		T.ok(Shell:IsOn(dest), dest .. ": opens")
		fn()
		T.ok(not Main:IsOpen(), dest .. ": closes")
	end
	for _, key in ipairs({ "RELATIONS", "SOUL", "SETTINGS" }) do
		T.ok(type(_G["BINDING_NAME_AZEROTHUNSPOKEN_" .. key]) == "string", key .. " has a name in the client's list")
		T.ok(NS.languages.it.bindings[key] ~= nil, key .. " in Italian")
	end
	Reset()
end)

T.run("UI-AC3: the page of the last session opens again, a page that is gone does not", function()
	Reset()
	Shell:Open("settings:wheel")
	Shell:Close()
	T.eq(NS.cdb.ui.page, "settings:wheel", "saved")
	Shell:Open()
	T.eq(table.concat({ Shell:Current() }, ":"), "settings:wheel", "without a page: the last one")
	T.eq(#Config:Validate(NS.cdb, Config.characterDefaults, "character"), 0, "what is saved is valid")
	T.eq(Shell.Split("journal:places"), "journal", "a key is a destination and a page")
	T.eq(Shell.Split("x y"), nil, "anything else is not a key")
	T.eq(Shell.Split(5), nil, "nor is a number")
	Reset()
end)

T.run("UI-AC3: the rail: icons alone with their name in a tooltip, or the names under them; the count of who waits", function()
	Reset()
	local R = NS.Relationships
	Shell:Open("journal")
	local items = Shell.parts.items
	T.eq(Shell.parts.rail:GetWidth(), Shell.RAIL, "narrow at first")
	for id, item in pairs(items) do
		T.ok(not item.name:IsShown() and item:GetWidth() >= 32 and item:GetHeight() >= 32, id .. ": an icon, easy to hit")
		T.eq(W.TipOf(item), NS:L("nav_" .. id), id .. ": its name in the tooltip")
	end
	T.ok(items.settings:GetTop() < items.soul:GetBottom() and items.info:GetBottom() >= _G[NAME]:GetBottom(), "Settings and Info at the bottom")
	Config:Set("ui.railLabels", true)
	T.ok(Shell.parts.rail:GetWidth() > Shell.RAIL and items.journal.name:IsShown() and W.TipOf(items.journal) == nil, "with the names: wider, no tooltip")
	Config:Set("ui.railLabels", false)
	R:Propose("Brenna-Stormrage", "group")
	R:Propose("Kesh-Stormrage", "trp3")
	Shell:UpdateBadges()
	T.ok(items.relations.badge:IsShown() and items.relations.badge:GetText() == "2", "two people wait: the rail says it")
	Shell:Open("relations:list")
	T.eq(Shell.parts.tabs.relations.buttons.people.badge:GetText(), "2", "and the tab")
	R:Dismiss("Brenna-Stormrage"); R:Dismiss("Kesh-Stormrage")
	NS.RelationsFrame:Refresh()
	T.ok(not items.relations.badge:IsShown(), "nobody waits: no badge")
	Reset()
end)

---------------------------------------------------------------------------
-- Place and size
---------------------------------------------------------------------------
T.run("#383: the window is whole on the screen at every scale and screen, when it opens and after a change", function()
	Reset()
	for _, screen in ipairs({ { 1024, 768 }, { 1365, 768 }, { 1365, 1024 }, { 2048, 1152 }, { 800, 600 } }) do
		Screen(screen[1], screen[2])
		for _, scale in ipairs({ 0.8, 1, 1.5 }) do
			for _, saved in ipairs({ false, { "CENTER", "CENTER", 0, 0 }, { "CENTER", "CENTER", 900, -700, w = 1600, h = 1000 },
				{ "CENTER", "CENTER", -5000, 5000, w = 300, h = 100 } }) do
				Shell:Close()
				NS.cdb.windows[NAME] = saved or nil
				NS.db.ui.windowScale = scale
				Main:ResetPosition()
				NS.cdb.windows[NAME] = saved or nil
				local where = ("%dx%d at %.1f %s"):format(screen[1], screen[2], scale, saved and table.concat({ saved[3], saved[4] }, ",") or "first time")
				Shell:Open("journal")
				Whole(where)
				Config:Set("ui.windowScale", scale == 1.5 and 0.8 or 1.5)
				Whole(where .. ", another scale while it is open")
			end
		end
	end
	-- the scale is the player's where it fits, less where the smallest window would not
	Screen(1365, 1024)
	Config:Set("ui.windowScale", 1.5)
	T.eq(_G[NAME]:GetScale(), 1.5, "150% on a screen that holds it")
	Screen(1024, 768)
	Main:Follow()
	T.ok(_G[NAME]:GetScale() < 1.5 and _G[NAME]:GetScale() > 1.3, "as large as a 1024 by 768 screen allows: " .. _G[NAME]:GetScale())
	T.ok(NS.SettingsFrame:Row("opt_scale_note").text:GetText() ~= "", "and the settings say why")
	T.eq(NS.db.ui.windowScale, 1.5, "the choice is kept for another screen")
	Reset()
end)

T.run("#383: another resolution or scale of the interface brings the window back on the screen", function()
	Reset()
	Screen(2048, 1152)
	NS.cdb.windows[NAME] = { "CENTER", "CENTER", 500, 200, w = 1000, h = 700 }
	Main:ResetPosition()
	NS.cdb.windows[NAME] = { "CENTER", "CENTER", 500, 200, w = 1000, h = 700 }
	Shell:Open("soul")
	Screen(1024, 768)
	FIRE("DISPLAY_SIZE_CHANGED")
	Whole("a smaller screen")
	T.eq(NS.cdb.windows[NAME].w, 1000, "the size the player gave it is not rewritten")
	Reset()
end)

T.run("UI-AC3: it is moved by its title bar, stops at the edges of the screen and comes away from them at once; its place is kept", function()
	Reset()
	Screen(1365, 1024)
	for _, scale in ipairs({ 0.8, 1, 1.2 }) do
		Main:ResetPosition()
		Config:Set("ui.windowScale", scale)
		Shell:Open("journal")
		local f = _G[NAME]
		local bar = f.titleBar
		CURSOR = { 600, 600 }
		bar.scripts.OnDragStart(bar)
		T.ok(f.mover.scripts.OnUpdate ~= nil, "OnUpdate while it is dragged")
		CURSOR = { 620, 590 }
		UPDATE(0.02)
		local l1 = OnScreen()
		CURSOR = { 9000, 9000 }   -- far over the edge
		UPDATE(0.02)
		Whole(scale .. ": pushed against the corner")
		local _, _, r, t = OnScreen()
		T.ok(math.abs(r - SCREEN_W) < 0.01 and math.abs(t - SCREEN_H) < 0.01, "it stops there")
		CURSOR = { 8990, 8995 }
		UPDATE(0.02)
		local _, _, r2, t2 = OnScreen()
		T.ok(math.abs(r - r2 - 10) < 0.01 and math.abs(t - t2 - 5) < 0.01, "and comes away from it as the pointer turns back")
		bar.scripts.OnDragStop(bar)
		T.eq(f.mover.scripts.OnUpdate, nil, "no OnUpdate at rest")
		local saved = NS.cdb.windows[NAME]
		T.ok(saved and saved[1] == "CENTER" and saved.w == nil, "the place is kept; the size is not the player's yet")
		local l = OnScreen()
		Shell:Close()
		Shell:Open("journal")
		T.ok(math.abs(OnScreen() - l) < 0.2, "it opens where it was left")
		T.ok(l1 ~= l, "it moved")
		Shell:Close()
	end
	-- hidden in the middle of a drag (Esc): it ends there
	Shell:Open("journal")
	Main:BeginMove()
	PRESS_ESCAPE()
	T.ok(not Main:IsOpen() and _G[NAME].drag == nil and _G[NAME].mover.scripts.OnUpdate == nil, "closed while it was dragged: the drag ends")
	Reset()
end)

T.run("UI-AC3: the grip: between the least and the largest size, never past the screen; the pages follow", function()
	Reset()
	Screen(1365, 1024)
	for _, scale in ipairs({ 0.8, 1, 1.2 }) do
		Config:Set("ui.windowScale", scale)
		Main:ResetPosition()
		Shell:Open("settings:appearance")
		local f = _G[NAME]
		local l, _, _, t = OnScreen()
		CURSOR = { 700, 300 }
		f.grip.scripts.OnMouseDown(f.grip)
		CURSOR = { 5000, -5000 }
		UPDATE(0.02)
		Whole(scale .. ": as large as it goes")
		local l2, _, _, t2 = OnScreen()
		T.ok(math.abs(l - l2) < 0.01 and math.abs(t - t2) < 0.01, "the top left corner stays where it is")
		CURSOR = { -5000, 5000 }
		UPDATE(0.02)
		T.ok(math.abs(f:GetWidth() - Main.MIN_WIDTH) < 0.01 and math.abs(f:GetHeight() - Main.MIN_HEIGHT) < 0.01, "and as small as it goes")
		ADVANCE(0.1)
		UPDATE(0.02)   -- the page follows at most twenty times a second, also when the pointer rests
		T.eq(#NS.SettingsFrame.views[1].pages.appearance.cards, 2, "two cards")
		local cards = NS.SettingsFrame.views[1].pages.appearance.cards
		T.ok(cards[2]:GetTop() < cards[1]:GetBottom(), "in one column in the smallest window")
		f.grip.scripts.OnMouseUp(f.grip)
		T.ok(NS.cdb.windows[NAME].w == Main.MIN_WIDTH and NS.cdb.windows[NAME].h == Main.MIN_HEIGHT, "the size is kept")
		T.eq(f.mover.scripts.OnUpdate, nil, "no OnUpdate at rest")
		-- a click that moves nothing saves nothing
		NS.cdb.windows = {}
		f.grip.scripts.OnMouseDown(f.grip)
		f.grip.scripts.OnMouseUp(f.grip)
		T.eq(NS.cdb.windows[NAME], nil, "clicked and let go: nothing is saved")
		Shell:Close()
	end
	Reset()
end)

T.run("UI-AC3: reset window positions: the first place and size, for a closed and an open window", function()
	Reset()
	NS.cdb.windows[NAME] = { "CENTER", "CENTER", 10, 20, w = 800, h = 560 }
	Shell:Open("settings:appearance")
	T.eq(_G[NAME]:GetWidth(), 800, "the size of before")
	NS.SettingsFrame:Row("opt_resetwindows").button:Click()
	T.eq(NS.cdb.windows[NAME], nil, "nothing saved any more")
	T.eq(_G[NAME]:GetWidth(), 984, "as wide as a 1024 screen allows, with some of it around")
	Whole("after the reset")
	Reset()
end)

---------------------------------------------------------------------------
-- What was saved before
---------------------------------------------------------------------------
T.run("UI-AC3: the window takes the place of the journal's, else Relationships', else the soul's, and drops the old ones", function()
	Reset()
	Screen(2048, 1152)
	local function Opens(windows, scale)
		Shell:Close()
		NS.db.ui.windowScale = scale or 1
		NS.cdb.windows = windows
		Main.Migrate()
		return NS.cdb.windows
	end
	-- the corner of the journal at 100, 200: 860 by 640, so its centre was at 530, 520 of a 2048 by 1152 screen
	local got = Opens({ AzerothUnspokenJournal = { "BOTTOMLEFT", "BOTTOMLEFT", 100, 200 }, AzerothUnspokenRelations = { "BOTTOMLEFT", "BOTTOMLEFT", 1, 1 },
		AzerothUnspokenProfile = { "BOTTOMLEFT", "BOTTOMLEFT", 2, 2 }, AzerothUnspokenJournalExport = { "BOTTOMLEFT", "BOTTOMLEFT", 3, 3 },
		AzerothUnspokenWizard = { "BOTTOMLEFT", "BOTTOMLEFT", 4, 4 } })
	T.ok(got[NAME][1] == "CENTER" and got[NAME][3] == 530 - 1024 and got[NAME][4] == 520 - 576, "the journal's centre")
	for _, old in ipairs({ "AzerothUnspokenJournal", "AzerothUnspokenRelations", "AzerothUnspokenProfile", "AzerothUnspokenJournalExport" }) do
		T.eq(got[old], nil, old .. " is dropped")
	end
	T.ok(got.AzerothUnspokenWizard ~= nil, "the guide keeps its own")
	-- the saved numbers were in the window's own units: at scale 1.5 the corner was at 150, 300 of the screen
	got = Opens({ AzerothUnspokenRelations = { "BOTTOMLEFT", "BOTTOMLEFT", 100, 200 } }, 1.5)
	T.ok(got[NAME][3] == 150 + 645 - 1024 and got[NAME][4] == 300 + 480 - 576, "Relationships', at another scale")
	got = Opens({ AzerothUnspokenProfile = { "TOP", "TOP", 0, -50 } })
	T.ok(got[NAME][3] == 0 and got[NAME][4] == 576 - 50 - 330, "the soul's, from an older anchor")
	-- damaged entries are not used, and go away like the others
	got = Opens({ AzerothUnspokenJournal = { "BOTTOMLEFT" }, AzerothUnspokenRelations = { "BOTTOMLEFT", "BOTTOMLEFT", 0 / 0, 5 }, AzerothUnspokenProfile = "x" })
	T.eq(next(got), nil, "nothing to take: the first place, and nothing left behind")
	-- a place of the main window itself is never overwritten by an old one
	got = Opens({ [NAME] = { "CENTER", "CENTER", 7, 8 }, AzerothUnspokenJournal = { "BOTTOMLEFT", "BOTTOMLEFT", 100, 200 } })
	T.ok(got[NAME][3] == 7 and got.AzerothUnspokenJournal == nil, "the window's own place wins")
	-- and it opens whole, wherever the old window was
	Screen(1024, 768)
	Opens({ AzerothUnspokenJournal = { "BOTTOMLEFT", "BOTTOMLEFT", 100, 700 } })
	Main:ResetPosition()
	NS.cdb.windows = { AzerothUnspokenJournal = { "BOTTOMLEFT", "BOTTOMLEFT", 100, 700 } }
	Shell:Open("journal")
	Whole("from an old place at the edge")
	Reset()
end)

T.run("UI-AC3: a damaged place or page in the saved data is repaired, the others stay", function()
	Reset()
	local function Check(entry)
		local data = Config.DeepCopy(Config.characterDefaults)
		data.windows = { [NAME] = entry, AzerothUnspokenWizard = { "BOTTOMLEFT", "BOTTOMLEFT", 4, 4 } }
		Config:Validate(data, Config.characterDefaults, "character")
		T.ok(data.windows.AzerothUnspokenWizard ~= nil, "the other entries stay")
		return data.windows[NAME]
	end
	T.ok(Check({ "CENTER", "CENTER", 1, 2 }) ~= nil, "a place alone")
	T.ok(Check({ "CENTER", "CENTER", 1, 2, w = 900, h = 600 }) ~= nil, "a place and a size")
	for what, entry in pairs({ ["no numbers"] = { "CENTER", "CENTER", "1", 2 }, ["not a number"] = { "CENTER", "CENTER", 0 / 0, 2 },
		["half a size"] = { "CENTER", "CENTER", 1, 2, w = 900 }, ["a size of words"] = { "CENTER", "CENTER", 1, 2, w = "900", h = 600 },
		["a size of nothing"] = { "CENTER", "CENTER", 1, 2, w = 0, h = 600 }, ["an endless size"] = { "CENTER", "CENTER", 1, 2, w = math.huge, h = 600 },
		["a word"] = "CENTER" }) do
		T.eq(Check(entry), nil, what .. ": dropped")
	end
	local data = Config.DeepCopy(Config.characterDefaults)
	data.ui.page = 5
	Config:Validate(data, Config.characterDefaults, "character")
	T.eq(data.ui.page, "", "a page that is not a word goes back to none")
	-- a page of another version
	NS.cdb.ui.page = "guild:roster"
	T.ok(Shell:Open(), "a page this version does not have opens the window all the same")
	local settings = Config.DeepCopy(Config.defaults)
	settings.ui.textSize, settings.ui.railLabels, settings.ui.narrator.fontSize, settings.ui.dialogue.fontSize = "huge", "yes", 10, 10
	Config:Validate(settings)
	T.ok(settings.ui.textSize == "normal" and settings.ui.railLabels == false, "a wrong text size and a wrong switch go back to their defaults")
	T.ok(settings.ui.narrator.fontSize == 12 and settings.ui.dialogue.fontSize == 12, "#503: a text of 10 points becomes 12")
	Reset()
end)

---------------------------------------------------------------------------
-- A fight (#379)
---------------------------------------------------------------------------
T.run("#379: in a fight the window opens, closes, moves, changes size and page without one call the client protects", function()
	Reset()
	Shell:Open("journal")
	NS.JournalFrame.frame.reset:Click()   -- a question, so that the dialog exists
	Shell:Close()
	Shell:ShowExport("text", "mem_export")
	Shell:Close()
	NS.SpeakButton:ShowMenu()   -- and the one menu
	W.Menu.Hide()
	P.combat = true
	FIRE("PLAYER_REGEN_DISABLED")
	local blocked, keyboard = PROPAGATE_BLOCKED, KEYBOARD_CALLS
	for _, key in ipairs(EveryPage()) do T.ok(Shell:Open(key), key .. ": opens") end
	CURSOR = { 500, 500 }
	Main:BeginMove(); CURSOR = { 520, 480 }; UPDATE(0.02); Main:EndMove()
	Main:BeginResize(); CURSOR = { 480, 500 }; UPDATE(0.02); Main:EndResize()
	Config:Set("ui.windowScale", 1.2)
	Config:Set("ui.windowScale", 1)
	PRESS_ESCAPE()
	T.ok(not Main:IsOpen(), "Esc closes it, by the client's own list")
	AzerothUnspoken_Settings()
	T.ok(Shell:IsOn("settings"), "a key opens it")
	AzerothUnspoken_Settings()
	T.ok(not Main:IsOpen(), "and closes it")
	NS.SpeakButton:ShowMenu()
	W.Menu.Hide()
	T.eq(PROPAGATE_BLOCKED, blocked, "no protected call was refused")
	T.eq(KEYBOARD_CALLS, keyboard, "and the keyboard was not touched")
	P.combat = false
	FIRE("PLAYER_REGEN_ENABLED")
	T.eq(#NS.Diagnostics.errors, 0, "no failure")
	Reset()
end)

T.run("UI-AC3: hidden with the whole interface (Alt+Z, a cinematic) the page stays as it is", function()
	Reset()
	local key = "Dara-Stormrage"
	NS.Relationships:AddPlayer(key, "user")
	NS.RelationsFrame:Open({ kind = "player", key = key })
	local f = _G[NAME]
	f.scripts.OnHide(f)   -- the client runs it for a frame whose parent is hidden: the frame itself is still shown
	T.eq(NS.RelationsFrame:CurrentView(), "detail", "the person is still open")
	Shell:Close()
	T.eq(NS.RelationsFrame:CurrentView(), "list", "and goes only when the window closes")
	NS.Relationships:Remove("player", key)
	Reset()
end)

T.run("UI-AC3: a text to copy survives Alt+Z, and never takes a window that was open before it", function()
	Reset()
	local f = _G[NAME]
	Shell:ShowExport("text", "mem_export")   -- with the window closed: it opens for the text alone
	f.scripts.OnHide(f)
	T.ok(Shell:IsExportOpen(), "still there when the interface comes back")
	Shell:Close()   -- the window goes by itself, not from the text's own button
	T.ok(not Shell.export:IsShown(), "gone with the window")
	Shell:Open("journal")
	Shell:ShowExport("text", "mem_export")
	Shell.export.close:Click()
	T.ok(not Shell.export:IsShown() and Main:IsOpen(), "opened from a page, closing it leaves the page")
	Reset()
end)

T.run("UI-AC3: Esc: the question first, then the window", function()
	Reset()
	Shell:Open("journal")
	NS.JournalFrame.frame.reset:Click()
	T.ok(Shell.dialog:IsShown(), "a question")
	PRESS_KEY(Shell.dialog, "ESCAPE")
	T.ok(not Shell.dialog:IsShown() and Main:IsOpen(), "Esc cancels the question alone")
	PRESS_ESCAPE()
	T.ok(not Main:IsOpen(), "and then closes the window")
	Reset()
end)

---------------------------------------------------------------------------
-- The narrator beside the window (#377)
---------------------------------------------------------------------------
local LINE = { text = "The road is long.", form = "say", event = "muse", speaker = "narrator" }

T.run("#377: with room beside the window the narrator goes there, and no strip is taken", function()
	Reset()
	Screen(2048, 768)
	Shell:Open("journal")
	Narrator:ShowTest()
	local f = Narrator:GetFrame()
	local l, b, r, t = NS.Windows.Rect(f)
	local wl, wb, wr, wt = Main:Rect()
	T.ok(r <= wl or l >= wr or t <= wb or b >= wt, "the box is beside the window")
	T.ok(not Narrator.docked and not Main:IsDocked() and not Narrator.crowded, "no strip")
	T.eq(Shell.parts.page:GetBottom(), _G[NAME]:GetBottom() + Shell.BOTTOM, "the page keeps its height")
	Reset()
end)

T.run("#377: without room the window gives the line a strip, for as long as it is there, at every scale", function()
	for _, scale in ipairs({ 0.8, 1, 1.5 }) do
		Reset()
		Config:Set("ui.windowScale", scale)
		NS.cdb.windows[NAME] = { "CENTER", "CENTER", 0, 0, w = 1600, h = 1000 }   -- the whole screen
		Shell:Open("journal")
		local page = Shell.parts.page
		local f = Narrator:GetFrame()
		local function PageBottom()   -- on the screen
			local _, wb = Main:Rect()
			return wb + (_G[NAME].dockRoom + Shell.BOTTOM) * Main.Scale()
		end
		local free = page:GetHeight()
		Gateway:Propose(LINE, { player = "Garrosh" }, {})   -- private mode: a line, only in the box
		T.ok(f:IsShown() and Narrator.docked, scale .. ": the line has its strip")
		local l, b, r, t = NS.Windows.Rect(f)
		local wl, wb, wr = Main:Rect()
		T.ok(t <= PageBottom() + 0.01 and b >= wb and l >= wl and r <= wr, scale .. ": the box is in it, under the page")
		T.ok(page:GetHeight() < free and page:GetHeight() > 200, scale .. ": the page is shorter, and still a page: " .. page:GetHeight())
		T.ok(f:GetFrameStrata() == NS.Windows.STRATA and not _G[NAME]:IsToplevel(), scale .. ": in the window's layer, and a click on the window does not raise it over the box")
		T.eq(table.concat(LAYOUT(_G[NAME]), "; "), "", scale .. ": and nothing of the page is over another")
		Narrator:Clear()
		f:Hide()
		T.eq(page:GetHeight(), free, scale .. ": the line is gone, and so is the strip")
		T.ok(not Main:IsDocked() and not Narrator.docked, scale .. ": nothing is left of it")
		T.ok(f:GetFrameStrata() == "MEDIUM" and _G[NAME]:IsToplevel(), scale .. ": the window is raised by a click again")
	end
	Reset()
end)

T.run("#377: a box dragged out of its strip and dropped on the window goes back to a free place", function()
	Reset()
	NS.cdb.windows[NAME] = { "CENTER", "CENTER", 0, 0, w = 1600, h = 1000 }
	Shell:Open("journal")
	Gateway:Propose(LINE, { player = "Garrosh" }, {})
	local f = Narrator:GetFrame()
	T.ok(Narrator.docked, "in its strip")
	f.header.scripts.OnDragStart(f.header)
	f:ClearAllPoints()
	f:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
	f.header.scripts.OnDragStop(f.header)
	local _, b, _, t = NS.Windows.Rect(f)
	local _, wb = Main:Rect()
	T.ok(Narrator.docked and b >= wb and t <= wb + _G[NAME].dockRoom * Main.Scale() + 0.01, "and in it again")
	-- the line over the strip starts at the right of the rail, whatever its width
	NS.Config:Set("ui.railLabels", true)
	T.eq(_G[NAME].dockLine:GetLeft(), _G[NAME]:GetLeft() + _G[NAME].rail, "the line keeps off the rail")
	NS.Config:Set("ui.railLabels", false)
	Narrator:Clear()
	f:Hide()
	NS.db.ui.narrator.pos = nil
	Reset()
end)

T.run("#377: the narrator's history is never opened under the window", function()
	Reset()
	Shell:Open("journal")
	Narrator:ToggleHistory()
	local h = Narrator.historyFrame
	T.ok(h:IsShown() and h:GetFrameStrata() == NS.Windows.STRATA and h:IsToplevel() and h._s.raised == RAISES, "raised over it")
	Narrator:ToggleHistory()
	Reset()
end)

---------------------------------------------------------------------------
-- The Speak button (#488, #490) and the pause in the title bar
---------------------------------------------------------------------------
T.run("#488: a right click on the Speak button opens the menu: the pages and the pause; a right drag moves it as before", function()
	Reset()
	local button = _G.AzerothUnspokenButton
	button.scripts.OnClick(button, "RightButton")
	local menu = W.Menu.frame
	T.ok(W.Menu.Owner() == button, "the menu")
	local words = {}
	for i, item in ipairs(menu.items) do words[i] = item.text end
	T.eq(table.concat(words, ", "), "Journal, Relationships, Soul, Settings, Pause the narrator", "its entries")
	for i, dest in ipairs({ "journal", "relations", "soul", "settings" }) do
		NS.SpeakButton:ShowMenu()
		menu.rows[i]:Click()
		T.ok(Shell:IsOn(dest) and W.Menu.Owner() == nil, dest .. ": the entry opens it, and the menu goes")
	end
	NS.SpeakButton:ShowMenu()
	menu.rows[5]:Click()
	T.ok(NS.paused, "the pause")
	NS.SpeakButton:ShowMenu()
	T.eq(menu.items[5].text, "Resume the narrator", "and then the menu offers to go on")
	menu.rows[5]:Click()
	T.ok(not NS.paused, "resumed")
	-- the drag: the same button of the mouse, with a movement
	button.scripts.OnDragStart(button)
	button.scripts.OnDragStop(button)
	button.scripts.OnClick(button, "RightButton")
	T.eq(W.Menu.Owner(), nil, "the end of a drag is not a click")
	ADVANCE(1)
	button.scripts.OnClick(button, "RightButton")
	T.eq(W.Menu.Owner(), button, "a click after it is")
	W.Menu.Hide()
	local tip = NS.SpeakButton:TooltipLines()
	T.eq(tip[#tip][1], NS:L("button_hint_more"), "the tooltip says it")
	NS.db.ui.buttonPos = nil
	Reset()
end)

T.run("#490: the pause on the screen: Shift and a click on the Speak button, the title bar of the window", function()
	Reset()
	local button = _G.AzerothUnspokenButton
	local shift = IsShiftKeyDown
	IsShiftKeyDown = function() return true end
	button:Click()
	T.ok(NS.paused, "Shift and a click pause the narrator")
	button:Click()
	T.ok(not NS.paused, "and again")
	IsShiftKeyDown = shift
	Shell:Open("journal")
	local bar = _G[NAME].titleBar
	T.ok(not bar.status:IsShown() and bar.pause.icon.iconName == "pause", "nothing to say")
	bar.pause:Click()
	T.ok(NS.paused and bar.status:IsShown() and bar.status:GetText() == NS:L("paused_badge"), "paused: the title bar says it in words")
	T.eq(bar.pause.icon.iconName, "play_arrow", "and its button goes on")
	Cmd("pause")
	T.ok(not NS.paused and not bar.status:IsShown(), "the command is heard by the window")
	Reset()
end)

---------------------------------------------------------------------------
-- The size of the text (#503)
---------------------------------------------------------------------------
T.run("#503: the text of the window has its own size: the window's and no other", function()
	Reset()
	Shell:Open("settings:appearance")
	local row = NS.SettingsFrame:Row("opt_textsize")
	local tip = row.label
	local before, height = tip:FontSize(), row.label:GetStringHeight()
	local elsewhere = NS.Theme.NewText(UIParent, "Body", "text-1")
	local outside = elsewhere:FontSize()
	row.seg.buttons.larger:Click()
	T.eq(NS.db.ui.textSize, "larger", "chosen")
	for id, b in pairs(row.seg.buttons) do
		T.ok(b:GetWidth() >= b.label:GetStringWidth() + 40, id .. ": a choice grows with its word: " .. b:GetWidth())
	end
	T.eq(tip:FontSize(), math.floor(before * 1.3 + 0.5), "the texts of the window grow at once")
	T.eq(elsewhere:FontSize(), outside, "a text of another window does not")
	T.eq(_G[NAME].title:FontSize(), NS.Theme.fontSpecs.DisplaySmall[2], "nor the title bar")
	T.ok(height > 0, "measured")
	Config:Set("ui.fontSource", "game")
	T.eq(tip:FontSize(), math.floor(before * 1.3 + 0.5), "with the game's fonts too")
	Config:Set("ui.fontSource", "addon")
	row.seg.buttons.normal:Click()
	T.eq(tip:FontSize(), before, "and back")
	Reset()
end)

---------------------------------------------------------------------------
-- Every page at every size, in both languages
---------------------------------------------------------------------------
REALISTIC_TEXT = true
T.run("UI-AC3: no page has a text over another, cut or outside, at the smallest, the first and the largest size, in both languages", function()
	Reset()
	local LM, R, Soul = NS.LivingMemory, NS.Relationships, NS.Personality
	for i = 1, 40 do LM:Record({ kind = "first_visit", zone = "Stranglethorn Vale, the long road to Booty Bay " .. i }) end
	local key = "Maximilianus-Argentdawnkeep"
	R:AddPlayer(key, "user")
	R:SetNote("player", key, ("A note as long as the field allows, and then some more. "):rep(4):sub(1, R.NOTE_LEN))
	R:SetTags("player", key, "guild, fair, old friend of the road, smith")
	for i = 1, 30 do R:AddPlayer("Friend" .. i .. "-Argentdawnkeep", "user") end
	R:Propose("Brenna-Argentdawnkeep", "group")
	R:SetSetting("attraction", true)
	Soul:SetArchetype("veteran")
	AddOn_TotalRP3 = {}
	Screen(2000, 1200)
	local views = {}
	for _, page in ipairs(EveryPage()) do views[#views + 1] = { page, function() Shell:Open(page) return _G[NAME] end } end
	views[#views + 1] = { "a person", function() NS.RelationsFrame:Open({ kind = "player", key = key }) return _G[NAME] end }
	views[#views + 1] = { "a question", function() Shell:Open("journal:memories") NS.JournalFrame.frame.reset:Click() return Shell.dialog end }
	views[#views + 1] = { "a text to copy", function() Shell:ShowExport(("a line of the journal "):rep(300), "rel_export") return _G.AzerothUnspokenExport end }
	for _, lang in ipairs({ "en", "it" }) do
		NS.db.locale = lang
		for _, look in ipairs({ { "normal", false }, { "larger", true } }) do
			Config:Set("ui.textSize", look[1])
			Config:Set("ui.railLabels", look[2])
			for _, size in ipairs({ { 760, 520 }, { 1040, 700 }, { 1600, 1000 } }) do
				NS.cdb.windows[NAME] = { "CENTER", "CENTER", 0, 0, w = size[1], h = size[2] }
				Main:Follow()
				for _, v in ipairs(views) do
					local f = v[2]()
					FINISH_ANIMATIONS()
					local where = ("%s %s %s %dx%d"):format(lang, v[1], look[1], size[1], size[2])
					T.ok(f:IsVisible(), where .. ": opens")
					T.eq(table.concat(LAYOUT(f), "; "), "", where .. ": whole")
					Shell:Close()
				end
			end
		end
	end
	AddOn_TotalRP3 = nil
	R:SetSetting("attraction", false)
	R:Reset("all")
	LM:Reset("all")
	Soul:Reset()
	Reset()
end)
REALISTIC_TEXT = false

---------------------------------------------------------------------------
-- The options that only a command could reach (#494)
---------------------------------------------------------------------------
T.run("#494: the options without a control have one now, and every one writes its setting", function()
	Reset()
	local S = NS.SettingsFrame
	local function Row(key) return S:Row(key) end
	local db = NS.db
	Row("opt_stories_max").seg.buttons[1]:Click()
	T.eq(db.arcs.maxActive, 1, "stories at once")
	Row("opt_stories_max").seg.buttons[2]:Click()
	for key, path in pairs({ opt_offer = { "npcAlive", "autoOffer" }, opt_ooc = { "chat", "respectOOC" }, opt_markup = { "chat", "emoteMarkup" },
		opt_button_editor = { "ui", "buttonOpensEditor" } }) do
		local was = db[path[1]][path[2]]
		Row(key).switch:Click()
		T.eq(db[path[1]][path[2]], not was, key .. ": the other way")
		Row(key).switch:Click()
		T.eq(db[path[1]][path[2]], was, key .. ": and back")
	end
	for key, path in pairs({ opt_flood = { "chat", "floodSeconds" }, opt_perminute = { "chat", "maxPerMinute" }, opt_autoperminute = { "chat", "autoMaxPerMinute" },
		opt_repeat = { "pacing", "recentPhraseWindow" }, opt_historysize = { db.ui.narrator, "historySize" } }) do
		local holder = type(path[1]) == "table" and path[1] or db[path[1]]
		local was = holder[path[2]]
		Row(key).plus:Click()
		T.ok(holder[path[2]] > was, key .. ": more")
		Row(key).minus:Click()
		T.eq(holder[path[2]], was, key .. ": and back")
	end
	-- the chance of a moment
	local event = Row("opt_event")
	T.ok(event.select:Choose("zone"), "a moment")
	Row("opt_event_chance").slider:Set(85, true)
	T.eq(NS:GetChance("zone"), 85, "its chance")
	T.eq(db.chance.zone, 85, "saved as /au chance does")
	db.chance.zone = nil
	for _, id in ipairs(S.EVENTS) do
		T.ok(NS:L("ev_" .. id) ~= "ev_" .. id, id .. ": has its words")
		T.ok(NS.DEFAULT_CHANCE[id] ~= nil, id .. ": is an event of the addon")
	end
	-- the spells left out
	Row("opt_ignore").box:TypeEnter("Fireball")
	T.ok(db.ignored.fireball, "a spell left out")
	T.ok(Row("opt_ignored").select:Choose("fireball"), "in the list")
	T.eq(db.ignored.fireball, nil, "choosing it brings it back")
	-- the packs of lines
	local pack = Row("opt_pack")
	T.ok(#pack.select.choices == #NS.Engine.packOrder, "every pack is in the menu")
	pack.select:Choose("base_world")
	Row("opt_pack_on").switch:Click()
	T.ok(db.disabledPacks.base_world, "a pack off")
	Row("opt_pack_on").switch:Click()
	T.eq(db.disabledPacks.base_world, nil, "and on")
	T.eq(#Config:Validate(db), 0, "every value valid")
	Reset()
end)

---------------------------------------------------------------------------
-- The client's own Settings
---------------------------------------------------------------------------
T.run("UI-AC3: the client's Settings: the same pages in one column, made when they are shown, and a way to the window", function()
	Reset()
	local panel = NS.SettingsFrame.panel
	panel:ClearAllPoints()
	panel:SetPoint("TOPLEFT", UIParent, "TOPLEFT", 0, 0)
	panel:SetSize(680, 560)
	REALISTIC_TEXT = true
	panel:Show()
	T.ok(panel.built and panel.select:Selected() == "general", "General first")
	for _, lang in ipairs({ "en", "it" }) do
		NS.db.locale = lang
		for _, c in ipairs(panel.select.choices) do
			panel.select:Choose(c.id)
			panel:Refresh()
			FINISH_ANIMATIONS()
			T.eq(table.concat(LAYOUT(panel), "; "), "", lang .. " " .. c.id .. ": whole")
			T.eq(W.Adopt(panel), 0, lang .. " " .. c.id .. ": every text has a token")
			local left
			for _, card in ipairs(panel.view.pages[c.id].cards) do
				left = left or card:GetLeft()
				T.eq(card:GetLeft(), left, lang .. " " .. c.id .. ": one column")
			end
		end
	end
	REALISTIC_TEXT = false
	NS.db.locale = "en"
	-- a change made there is the same setting, and the window follows it
	panel.select:Choose("appearance")
	panel.rows.opt_neon.switch:Click()
	T.eq(NS.db.ui.neon, false, "a switch of the client's Settings")
	T.ok(not NS.SettingsFrame:Row("opt_neon").switch:IsOn(), "the window shows it too")
	panel.rows.opt_neon.switch:Click()
	panel.open:Click()
	T.eq(table.concat({ Shell:Current() }, ":"), "settings:appearance", "the button opens the same page in the window")
	panel.select:Choose("info")
	panel.open:Click()
	T.ok(Shell:IsOn("info"), "Info too")
	panel:Hide()
	Reset()
end)

T.run("UI-AC3: a text to copy: over the page when the window is open, alone when it is not", function()
	Reset()
	Cmd("relationships export")
	local d = _G.AzerothUnspokenExport
	T.ok(Shell:IsExportOpen() and Main:IsOpen(), "the text, in the window opened for it")
	T.ok(d.box:HasFocus() and d.title:GetText() == NS:L("rel_export"), "selected, with its title")
	d.close:Click()
	T.ok(not Main:IsOpen(), "closing it closes the window it opened")
	Shell:Open("soul")
	Cmd("journal export")
	d.close:Click()
	T.ok(Shell:IsOn("soul"), "over a page: the page stays")
	Cmd("prof copy")
	T.ok(Shell:IsExportOpen(), "the reports of /au prof and /au probe too")
	Shell:Close()
	T.ok(not d:IsShown() and not d.box:HasFocus(), "the window closes with it open: the text goes")
	Shell:Open("journal")
	T.ok(not Shell:IsExportOpen(), "and does not come back")
	Reset()
end)
