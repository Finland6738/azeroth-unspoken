-- Tests of step UI-AC4 (issue #532): the pieces outside the main window, on the widgets of Azeroth Accord. The layout of every one of them,
-- in both languages, at the window scales 0.8, 1 and 1.5, at the smallest and the largest size of the text and with the four marks of
-- the voice; then the bugs fixed with them, by issue. Only the mock client, with its realistic measure of the texts: the layers, the
-- free look, the stick of a controller, the keys of the wheel and every look have not been tried in the game.
local NS = ...
local W, Theme, Config, Consent = NS.Widgets, NS.Theme, NS.Config, NS.Consent
local Narrator, Gateway, Windows = NS.Narrator, NS.Gateway, NS.Windows
local Dialogue, Romance, Wheel, Wizard, Emotes = NS.DialogueFrame, NS.RomanceFrame, NS.EmoteWheel, NS.Wizard, NS.Emotes
local box = Narrator:GetFrame()
REALISTIC_TEXT = true
ChatFrame_OpenChat = function() end   -- "To chat" is there

local LINE = "Good evening to you, if there are still good ones left on a road as long as this one."
local SCALES, LANGS = { 0.8, 1, 1.5 }, { "en", "it" }

local function Reset()
	Consent:Reset()
	W.Menu.Hide()
	Wheel:Cancel(true)
	Dialogue:Hide()
	Romance:Close()
	for _, w in ipairs(Windows.list) do w:Hide() end
	Gateway:Discard()
	Narrator:Clear()
	Narrator.historyFrame:Hide()
	P.combat = false
	IsMouselooking, MouselookStop, C_GamePad, GetBindingKey = nil, nil, nil, nil
	NS.db.enabled, NS.paused = true, false
	NS.db.ui.wizardDone = true
	NS.db.ui.animations = false
	NS.db.chat.mode = "CONFIRM_TO_SEND"
	NS.db.locale = "en"
	NS.db.ui.wheel = Config.DeepCopy(Config.defaults.ui.wheel)
	NS.db.ui.narrator.pos, NS.db.ui.dialogue.pos = nil, nil
	Config:Set("ui.windowScale", 1)
	Config:Set("ui.textSize", "normal")
	Config:Set("ui.narrator.fontSize", 14)
	Config:Set("ui.narrator.voiceMark", "bar")
	Config:Set("ui.dialogue.fontSize", 13)
	Config:Set("ui.vision", "normal")
	NS.cdb.windows = {}
	CURSOR[1], CURSOR[2] = 512, 384
	FINISH_ANIMATIONS()
end

local function Propose(text, speaker)
	Gateway:Propose({ text = text or LINE, form = "say", event = "muse", speaker = speaker or "character" }, { player = "Garrosh" }, {})
	return Gateway:GetPending()
end

-- nothing over another, nothing outside, nothing cut; and every button as wide as its words (LAYOUT measures the words alone)
local function Whole(root, where)
	T.eq(table.concat(LAYOUT(root), "; "), "", where)
	for _, b in ipairs(VISIBLE_BUTTONS(root)) do
		if b.label and b.variant and b:GetText() ~= "" then
			T.ok(b.label:GetLeft() >= b:GetLeft() - 0.5 and b.label:GetLeft() + math.min(b.label:GetStringWidth(), b.label:GetWidth()) <= b:GetRight() + 0.5,
				where .. ": the words stay in the button: " .. b:GetText())
		end
	end
end

-- on the screen, whole (1024 by 768)
local function OnScreen(f, where, below, above)
	local k = f:GetEffectiveScale() / UIParent:GetEffectiveScale()
	local l, b, r, t = f:GetLeft() * k, (f:GetBottom() - (below or 0)) * k, f:GetRight() * k, (f:GetTop() + (above or 0)) * k
	T.ok(l >= -0.5 and b >= -0.5 and r <= UIParent:GetWidth() + 0.5 and t <= UIParent:GetHeight() + 0.5,
		("%s: whole on the screen (%d, %d, %d, %d)"):format(where, l, b, r, t))
end

---------------------------------------------------------------------------
-- The layout of every popup
---------------------------------------------------------------------------
T.run("UI-AC4, #468, #503: the narrator box in every state, language, size and mark", function()
	for _, lang in ipairs(LANGS) do
		for _, size in ipairs({ 12, 14, 28 }) do
			for _, mark in ipairs(Config.VOICE_MARKS) do
				Reset()
				NS.db.locale = lang
				Config:Set("ui.narrator.fontSize", size)
				Config:Set("ui.narrator.voiceMark", mark)
				local where = ("%s, text %d, %s"):format(lang, size, mark)
				Narrator:Present({ speaker = "inner", display = LINE })
				Whole(box, where .. ": a line")
				NS.Director:SetPaused(true)
				Narrator:Refresh()
				Whole(box, where .. ": paused")
				NS.Director:SetPaused(false)
				-- every channel a proposal can have, with the longest name; the speak key
				IsInRaid, GetBindingKey = function() return true end, function(n) return n == "AZEROTHUNSPOKEN_SPEAK" and "CTRL-SHIFT-F12" or nil end
				Propose()
				Gateway:SetChannel("RAID")
				T.eq(box.channelBtn:GetText(), "/raid", where .. ": the channel")
				Whole(box, where .. ": a proposal")
				Narrator:OpenEditor()
				box.editor:SetText(("è"):rep(130))
				Config:Set("ui.vision", "rg")
				Narrator:UpdateCounter()
				Whole(box, where .. ": the editor, over the limit")
				T.ok(box.counter:GetTop() <= box.editor:GetBottom() and box.counter:GetBottom() >= box.bar:GetTop(), where .. ": the counter has a line of its own")
				Config:Set("ui.vision", "normal")
				Narrator:CloseEditor()
				Gateway:Discard()
				IsInRaid = nil
				-- a song that scrolls, its share and the history
				Narrator:Clear()
				Narrator:Present({ speaker = "narrator", display = "The old song.\n" .. ("A verse of the road goes on\n"):rep(20), voice = "bard" })
				Narrator.current.voice = "bard"
				Narrator:Refresh()
				if Narrator:ShowsShare() then Whole(box.shareBar, where .. ": the share bar") end
				Narrator:ToggleHistory()
				Whole(Narrator.historyFrame, where .. ": the history")
			end
		end
	end
	Reset()
end)

T.run("UI-AC4, #495, #503: the NPC dialogue at every size, with long answers, a flirt and the keys", function()
	local long = "I am looking for a place to rest, somewhere dry and far from the road, if there is one left at this hour."
	for _, lang in ipairs(LANGS) do
		for _, scale in ipairs(SCALES) do
			for _, size in ipairs({ 12, 24 }) do
				Reset()
				NS.db.locale = lang
				Config:Set("ui.windowScale", scale)
				Config:Set("ui.dialogue.fontSize", size)
				local where = ("%s, scale %s, text %d"):format(lang, scale, size)
				Dialogue:Render({ state = "offered", roleLabel = "Innkeeper", name = "Bram Ashcombe" })
				Whole(Dialogue:GetFrame(), where .. ": the offer")
				GetBindingKey = function(n) return n:find("ANSWER") and "CTRL-SHIFT-" .. n:sub(-1) or nil end
				Dialogue:Render({ state = "opened", roleLabel = "Innkeeper", name = "Bram Ashcombe", line = LINE,
					choices = { { text = "Why?" }, { text = long }, { text = "Farewell." }, { text = long, romance = true } } })
				local f = Dialogue:GetFrame()
				Whole(f, where .. ": the answers")
				for i = 1, 4 do
					local b = f.choiceButtons[i]
					T.ok(not b.label:IsTruncated() and b:GetHeight() >= b.label:GetStringHeight() + 15, where .. ": answer " .. i .. " is whole, on as many lines as it needs")
					T.ok(b.key:GetText() == "CTRL-SHIFT-" .. i and b.label:GetRight() <= b.key:GetLeft(), where .. ": with its key beside it")
				end
				T.eq(select(2, f.choiceButtons[1].label:GetFont()), size, where .. ": the answers have the size of the text")
				GetBindingKey = nil
				Dialogue:ApplySettings()
				T.ok(not f.choiceButtons[1].key:IsShown(), where .. ": no key, nothing written")
			end
		end
	end
	Reset()
end)

T.run("UI-AC4: the romance popup: a dialog of its own, whole at every size", function()
	for _, lang in ipairs(LANGS) do
		for _, scale in ipairs(SCALES) do
			for _, size in ipairs({ 12, 24 }) do
				Reset()
				NS.db.locale = lang
				Config:Set("ui.windowScale", scale)
				Config:Set("ui.dialogue.fontSize", size)
				for _, moment in ipairs({ "declaration", "vow", "date" }) do
					local dates = {}
					for _, d in ipairs(NS.Romance.config.dates) do if #dates < Romance.MAX_OPTIONS then dates[#dates + 1] = d end end
					Romance.state = { id = 1, npcID = 1, name = "Innkeeper Allison of the Goldshire road", moment = moment, phase = "open", text = LINE .. " " .. LINE, tier = 3,
						options = moment == "date" and dates or nil }
					local f = Romance:GetFrame()
					f:ClearAllPoints()
					f:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
					f:Show()
					Romance:Render()
					local where = ("%s, scale %s, text %d, %s"):format(lang, scale, size, moment)
					Whole(f, where)
					T.ok(f:GetHeight() * f:GetScale() <= UIParent:GetHeight() + 0.5, where .. ": it fits the screen")
					Romance.state.phase = "welcome"
					Romance:Render()
					Whole(f, where .. ": the outcome")
				end
			end
		end
	end
	-- its surface is opaque, and every voice written on it reads
	T.eq(Romance:GetFrame().parts.fill._asset, "rr_fill_28", "the shape of a dialog")
	for _, id in ipairs(Theme.ORDER) do
		for _, token in ipairs({ "voice-romance", "text-1", "text-2" }) do
			local ratio = Theme.Contrast({ Theme.Color(token, id) }, { Theme.Color(Romance.FILL, id) })
			T.ok(ratio >= 4.5, ("%s on the popup in %s: %.2f"):format(token, id, ratio))
		end
	end
	Reset()
end)

T.run("UI-AC4, #452: the guide and its consents, whole at every scale and size of the text", function()
	AddOn_TotalRP3 = {}
	for _, lang in ipairs(LANGS) do
		for _, scale in ipairs(SCALES) do
			for _, size in ipairs({ "normal", "larger" }) do   -- the text of the main window: the guide keeps its own
				Reset()
				NS.db.locale = lang
				Config:Set("ui.windowScale", scale)
				Config:Set("ui.textSize", size)
				GetBindingKey = function(n) return n:find("ANSWER") and nil or "CTRL-SHIFT-X" end
				Wizard:Open()
				local f = Wizard:GetFrame()
				for page = 1, Wizard:NumberOfPages() do
					if page > 1 then Wizard:GoTo(page) end
					local where = ("%s, scale %s, text %s, page %d"):format(lang, scale, size, page)
					Whole(f, where)
					-- where it goes is the client's SetClampedToScreen, which the mock does not have: its size must allow it
					T.ok((f:GetHeight() + W.BAR_ABOVE) * f:GetScale() <= UIParent:GetHeight() + 0.5, where .. ": it fits the screen")
				end
				for _, id in ipairs({ "auto", "share", "proximity", "trp3others", "romance_adult" }) do
					Consent:Ask(id)
					local d = Consent:Dialog()
					Whole(d, ("%s, scale %s, text %s, %s: in the guide"):format(lang, scale, size, id))
					T.ok(d:GetParent() == f and d.card:GetHeight() < f:GetHeight() + W.BAR_ABOVE, id .. ": over the guide, inside it")
					Consent:Cancel(id)
				end
			end
		end
	end
	AddOn_TotalRP3 = nil
	Reset()
end)

T.run("UI-AC4, #469, #504: the emote wheel: every name, at every number of slices, whole on the screen in every corner", function()
	for _, lang in ipairs(LANGS) do
		for _, scale in ipairs(SCALES) do
			for _, slices in ipairs({ 4, 8, 12 }) do
				for _, mode in ipairs(Config.WHEEL_MODES) do
					Reset()
					NS.db.locale = lang
					Config:Set("ui.windowScale", scale)
					NS.db.ui.wheel.slices, NS.db.ui.wheel.mode = slices, mode
					Emotes:SavePreset("Tavern")
					-- the longest names a client can have
					Emotes:SetSlice(2, "CONGRATULATE"); Emotes:SetSlice(3, "SALUTE"); Emotes:SetSlice(4, "SURRENDER")
					for _, at in ipairs({ { 0, 0 }, { 1024, 768 }, { 0, 768 }, { 1024, 0 }, { 512, 0 }, { 512, 384 } }) do
						CURSOR[1], CURSOR[2] = at[1], at[2]
						Wheel:Open()
						local where = ("%s, scale %s, %d slices, %s, at %d %d"):format(lang, scale, slices, mode, at[1], at[2])
						OnScreen(Wheel.frame, where, Wheel.CAPTION, Wheel.CAPTION)
						if at[1] == 512 and at[2] == 384 then
							for i = 1, slices do
								Wheel.state.armed = true
								Wheel:Point(NS.EmoteWheel.Math.Polar(NS.EmoteWheel.Math.SliceAngle(i, slices), 80))
								local token = Emotes:SliceToken(i)
								T.eq(Wheel.state.lit, i, where .. ": slice " .. i)
								T.ok(Wheel.frame.captionText:GetText():find(Emotes:Label(token), 1, true) == 1, where .. ": the whole name is under the wheel: " .. token)
								T.ok(Wheel.frame.captionText:GetStringWidth() + 16 <= Wheel.frame.caption:GetWidth(), where .. ": and fits there")
							end
							-- the names themselves: none over another, none out of the disc
							T.eq(table.concat(LAYOUT(Wheel.frame, function(w)
								return w == Wheel.frame.caption or w == Wheel.frame.preset or (w.kind == "FontString" and w:IsTruncated())
							end), "; "), "", where .. ": the names")
						end
						Wheel:Cancel(true)
					end
				end
			end
		end
	end
	Reset()
end)

---------------------------------------------------------------------------
-- The narrator
---------------------------------------------------------------------------
T.run("#503: the name of the voice, the icons, the buttons, the editor and the history follow the size of the text", function()
	Reset()
	Propose()
	local function Sizes()
		return { label = select(2, box.label:GetFont()), send = select(2, box.sendBtn.label:GetFont()), channel = select(2, box.channelBtn.label:GetFont()),
			editor = select(2, box.editor:GetFont()), counter = select(2, box.counter:GetFont()), icon = box.pauseBtn.icon:GetWidth(), button = box.sendBtn:GetHeight(),
			mark = box.voiceIcon:GetWidth(), title = select(2, Narrator.historyFrame.title:GetFont()) }
	end
	local usual = Sizes()
	T.ok(usual.icon == 24 and usual.button == 32, "the usual size: icons of 24, buttons of 32")
	Config:Set("ui.narrator.fontSize", 28)
	local large = Sizes()
	for k, v in pairs(large) do T.ok(v > usual[k], ("%s: %s, then %s"):format(k, usual[k], v)) end
	Config:Set("ui.narrator.fontSize", 12)
	for k, v in pairs(Sizes()) do T.ok(v >= 12, k .. " is never under 12: " .. v) end
	-- the font setting reaches them at once
	Config:Set("ui.fontSource", "game")
	T.ok(not tostring(box.sendBtn.label:GetFont()):find("Outfit", 1, true), "the game's font")
	Config:Set("ui.fontSource", "addon")
	T.ok(tostring(box.sendBtn.label:GetFont()):find("Outfit", 1, true) ~= nil, "and back")
	Reset()
end)

T.run("#491: the channel of a proposal is a menu: it lists what is possible now, sends nothing, and holds the waiting time", function()
	Reset()
	SENT = {}
	local p = Propose()
	IsInGroup = function() return true end
	Narrator:Refresh()
	box.channelBtn:Click()
	local menu = W.Menu.frame
	T.ok(menu:IsShown() and #menu.items == 3, "say, emote, party")
	T.eq(menu.items[3].text, NS:L("channel_PARTY"), "by name")
	menu.rows[3]:Click()
	T.ok(p.channel == "PARTY" and box.channelBtn:GetText() == "/p", "the third one is one click away")
	T.ok(Gateway:GetPending() == p and #SENT == 0, "nothing was sent")
	T.ok(not Gateway:SetChannel("GUILD"), "a channel that is not open is refused")
	-- while the menu is open the proposal does not expire
	local hovered
	local set = Gateway.SetHovered
	Gateway.SetHovered = function(self, on) hovered = on return set(self, on) end
	box.channelBtn:Open()
	box.scripts.OnUpdate(box, 0.1)
	T.eq(hovered, true, "the menu is part of the box")
	W.Menu.Hide()
	Gateway.SetHovered = set
	-- the key still goes round
	Gateway:CycleChannel()
	T.eq(p.channel, "SAY", "from the last channel to the first")
	IsInGroup = nil
	Reset()
end)

T.run("#375: a proposal never covers the game's menu, its popups or the map; over a window of the addon only while one is open", function()
	Reset()
	Propose()
	T.eq(box:GetFrameStrata(), "MEDIUM", "a proposal with no window open: the layer of an ordinary element")
	Wizard:Open()
	T.ok(box:GetFrameStrata() == "HIGH", "with the guide open: the layer of the windows")
	T.ok(not Wizard:GetFrame():IsToplevel(), "and a click in the guide does not raise it over the box")
	NS.JournalFrame:Open()
	T.ok(not _G.AzerothUnspokenWindow:IsToplevel(), "nor one in a window opened later")
	local layers = { BACKGROUND = 1, LOW = 2, MEDIUM = 3, HIGH = 4, DIALOG = 5 }
	T.ok(layers[box:GetFrameStrata()] < layers.DIALOG, "never as high as the client's dialogs")
	for _, w in ipairs(Windows.list) do w:Hide() end
	T.ok(box:GetFrameStrata() == "MEDIUM" and Wizard:GetFrame():IsToplevel(), "closed: everything as before")
	Gateway:Discard()
	Reset()
end)

---------------------------------------------------------------------------
-- The consents, the guide, the romance popup, the NPC dialogue
---------------------------------------------------------------------------
T.run("#452: Esc cancels the consent and nothing else: the guide stays on its page", function()
	Reset()
	NS.db.ui.wizardDone = false
	Wizard:Open()
	Wizard:GoTo(7)
	Gateway:SelectAuto()
	local d, f = Consent:Dialog(), Wizard:GetFrame()
	T.ok(d:IsShown() and d:GetParent() == f, "the question is over the guide")
	T.ok(not PRESS_KEY(d, "ESCAPE"), "Esc stays with the question")
	T.ok(not d:IsShown() and not Consent:IsOpen("auto"), "which is cancelled")
	T.ok(f:IsShown() and Wizard:Step() == 7 and not NS.db.ui.wizardDone, "the guide is where it was")
	T.ok(not NS.db.output.autoPublicSay, "and nothing was turned on")
	-- the second Esc is the guide's
	PRESS_KEY(f, "ESCAPE")
	T.ok(not f:IsShown() and NS.db.ui.wizardDone, "then Esc skips the guide")
	-- a guide that closes takes the question with it
	Wizard:Open(); Wizard:GoTo(7)
	Gateway:SelectAuto()
	f.skip:Click()
	T.ok(not Consent:IsOpen("auto") and not d:IsVisible(), "Skip cancels an open question")
	Reset()
end)

T.run("#448, UI-AC4: the question is over the window the player is in, one at a time, and its timers touch nothing else", function()
	Reset()
	NS.OpenSettings("privacy")
	Consent:Ask("auto")
	T.eq(Consent:Dialog(), NS.Shell.dialog, "the main window: its own dialog")
	Consent:Ask("trp3others")
	T.ok(not Consent:IsOpen("auto") and Consent:IsOpen("trp3others"), "a second consent takes the place of the first")
	Consent:Cancel("trp3others")
	-- a question of another kind in the same dialog, while the consent's time runs
	Consent:Ask("auto")
	ADVANCE(1)
	NS.Shell.dialog:Ask({ title = "Forget?", text = "Gone.", confirm = "Forget", cancel = "Keep", danger = true, delay = 5 })
	T.ok(not Consent:IsOpen("auto"), "the consent is withdrawn")
	ADVANCE(1.5)
	T.ok(not NS.Shell.dialog.confirm:IsEnabled(), "its timer does not enable the button of the other question")
	NS.Shell.dialog:Answer(false)
	NS.Shell:Close()
	-- a command, with no window open
	Consent:Ask("auto")
	local free = Consent:Dialog()
	T.ok(free:GetParent() == UIParent and free:IsShown(), "no window: a card on the screen")
	T.ok(not free:IsMouseEnabled() and not free.veil.fill:IsShown(), "with no veil: the game under it still answers")
	T.ok(not PRESS_KEY(free, "ESCAPE") and not Consent:IsOpen("auto"), "Esc cancels it")
	Consent:Ask("auto")
	FIRE("PLAYER_REGEN_DISABLED")
	T.ok(not Consent:IsOpen("auto") and not NS.db.output.autoPublicSay, "and so does a fight")
	FIRE("PLAYER_REGEN_ENABLED")
	-- the page under the question closes: the consent is cancelled, not left waiting
	NS.OpenSettings("privacy")
	Consent:Ask("auto")
	NS.Shell:Open("journal")
	T.ok(not Consent:IsOpen("auto"), "another page cancels it")
	Reset()
end)

T.run("#489: the last page of the guide presents every key binding, and a language chosen on the first one is there at once", function()
	Reset()
	local seen = {}
	for _, part in ipairs(Wizard.TOUR) do
		for _, k in ipairs(part.keys) do
			T.ok(_G["BINDING_NAME_AZEROTHUNSPOKEN_" .. k] ~= nil, k .. " is a binding")
			seen["BINDING_NAME_AZEROTHUNSPOKEN_" .. k] = true
		end
		T.ok(NS.Assets.IconCoords(part.icon) ~= nil, part.id .. ": an icon of the atlas")
		for _, lang in ipairs(LANGS) do
			NS.db.locale = lang
			T.ok(NS:L("wiz_tour_" .. part.id) ~= "wiz_tour_" .. part.id and NS:L("wiz_tour_" .. part.id .. "_text") ~= "wiz_tour_" .. part.id .. "_text", lang .. ": " .. part.id)
		end
	end
	local n = 0
	for k in pairs(_G) do
		if type(k) == "string" and k:find("^BINDING_NAME_AZEROTHUNSPOKEN_") then
			n = n + 1
			T.ok(seen[k], "the guide presents " .. k)
		end
	end
	T.ok(n >= 19, "every binding of the addon: " .. n)
	NS.db.locale = "en"
	GetBindingKey = function(k) return k == "AZEROTHUNSPOKEN_WHEEL" and "BUTTON3" or nil end
	Wizard:Open(); Wizard:GoTo(8)
	local told = false
	for _, text in ipairs(VISIBLE_TEXTS(Wizard:GetFrame())) do if text:find("BUTTON3", 1, true) then told = true end end
	T.ok(told, "and the key bound to it now")
	GetBindingKey = nil
	Wizard:GoTo(1)
	local list = Wizard:GetFrame().content.children[1].languages
	list:Select("it")
	T.eq(NS:L("btn_discard"), "Scarta", "the interface")
	T.eq(Wizard:GetFrame().next:GetText(), NS:L("wiz_next"), "and the guide with it (the lines: TestPacks, LANG-3)")
	Reset()
end)

T.run("#450: the romance popup survives Alt+Z, and Esc is still Not now", function()
	Reset()
	Romance.state = { id = 9, npcID = 1, name = "Mara", moment = "declaration", phase = "open", text = LINE }
	local f = Romance:GetFrame()
	f:Show()
	Romance:Render()
	f.scripts.OnHide(f)   -- the client runs it for a frame whose parent is hidden: the frame itself is still shown
	T.ok(Romance:IsOpen() and f.goBtn:IsShown(), "back with the interface, it still works")
	PRESS_ESCAPE()
	T.ok(not Romance:IsOpen() and Romance.state == nil and Romance.last == "escape", "Esc: Not now")
	Reset()
end)

T.run("#454: the NPC dialogue: its place is reset with the windows, it can be locked, and no option is out of reach", function()
	Reset()
	local f = Dialogue:GetFrame()
	Dialogue:Render({ state = "offered", roleLabel = "Guard", name = "Tom" })
	local home = { Windows.Rect(f) }
	NS.db.ui.dialogue.pos = { "BOTTOMLEFT", "BOTTOMLEFT", 20, 30 }
	Dialogue:Place(true)
	T.eq(select(1, Windows.Rect(f)), 20, "dragged away")
	NS.SettingsFrame:Row("opt_resetwindows")
	W.ResetPositions()
	T.eq(NS.db.ui.dialogue.pos, nil, "Reset window positions forgets it")
	T.eq(select(1, Windows.Rect(f)), home[1], "and it goes back at once")
	local row = NS.SettingsFrame:Row("opt_dialogue_locked").switch
	T.ok(not row:IsOn(), "unlocked")
	row:Click()
	T.eq(NS.db.ui.dialogue.locked, true, "the switch locks it")
	f.header.scripts.OnDragStart(f.header)
	T.ok(not f._s.moving, "and it does not move")
	row:Click()
	f.header.scripts.OnDragStart(f.header)
	T.ok(f._s.moving, "unlocked, it does")
	f:StopMovingOrSizing()
	T.eq(Config.defaults.output.npcDialogues, nil, "the second switch of the NPC dialogues, which nothing could change, is gone")
	T.ok(not W.CloseOnEscape or not (function() for _, n in ipairs(UISpecialFrames) do if n == "AzerothUnspokenDialogue" then return true end end end)(), "still no Esc (ADR 0020)")
	Reset()
end)

---------------------------------------------------------------------------
-- The emote wheel
---------------------------------------------------------------------------
local function Frame() Wheel.frame.scripts.OnUpdate(Wheel.frame, 0.016) end
local function At(dx, dy)
	CURSOR[1], CURSOR[2] = (Wheel.state.cx + dx) * Wheel.frame:GetEffectiveScale(), (Wheel.state.cy + dy) * Wheel.frame:GetEffectiveScale()
	Frame()
end
local function Clean(t) for k in pairs(t) do t[k] = nil end end

T.run("#469: in free look the wheel asks the client for the cursor; with a controller it does not", function()
	Reset()
	local looking, stopped = true, 0
	IsMouselooking = function() return looking end
	MouselookStop = function() looking = false; stopped = stopped + 1 end
	Wheel:Key("down")
	T.ok(stopped == 1 and Wheel:IsOpen(), "opened while the camera turns: the free look ends")
	looking = true
	Frame()
	T.eq(stopped, 2, "and again when it starts over the open wheel")
	Wheel:Cancel(true)
	looking = true
	C_GamePad = { IsEnabled = function() return true end, GetDeviceMappedState = function() return nil end }
	Wheel:Open()
	T.eq(stopped, 2, "with a controller free look is how its stick works")
	Reset()
	-- a client without either function
	Wheel:Open()
	T.ok(Wheel:IsOpen(), "it opens all the same")
	Reset()
end)

T.run("#504: hold and release is the default, and takes neither the mouse nor the keyboard", function()
	Reset()
	T.eq(Config.defaults.ui.wheel.mode, "hold", "the default")
	T.ok(not Config:Set("ui.wheel.mode", "toggle"), "another word is refused")
	Wheel:Key("down")
	T.ok(not Wheel.frame:IsMouseEnabled() and not Wheel.frame.keys:IsShown(), "the held wheel has no mouse and no keys")
	Clean(EMOTES_DONE)
	At(0, 80)
	Wheel:Key("up")
	T.eq(EMOTES_DONE[1], "WAVE", "the release plays")
	Reset()
end)

T.run("#504: press, then choose: a click, a number key, and every way to close it", function()
	Reset()
	local row = NS.SettingsFrame:Row("opt_wheel_mode").seg or NS.SettingsFrame:Row("opt_wheel_mode").options
	T.ok(row ~= nil, "a row in the settings")
	Config:Set("ui.wheel.mode", "press")
	BINDINGS.F = "AZEROTHUNSPOKEN_WHEEL"
	HELD.F = true
	Wheel:Key("down")
	HELD.F = nil
	Wheel:Key("up")
	ADVANCE(1); Frame()
	T.ok(Wheel:IsOpen() and Wheel.frame:IsMouseEnabled(), "one press opens it and it stays, with the mouse")
	Clean(EMOTES_DONE)
	At(80, 0)
	T.eq(Wheel.state.lit, 3, "the slice under the cursor is lit")
	At(400, 0)
	T.eq(Wheel.state.lit, nil, "outside the disc nothing is: a click there is the game's")
	At(80, 0)
	Wheel.frame.scripts.OnMouseUp(Wheel.frame, "LeftButton")
	T.ok(EMOTES_DONE[1] == "BOW" and not Wheel:IsOpen() and not Wheel.frame:IsMouseEnabled(), "a click plays it, and the mouse is free again at once")
	-- the centre, another button, Esc, the key again
	for _, how in ipairs({ "centre", "right", "escape", "key" }) do
		Wheel:Cancel(true)
		Clean(EMOTES_DONE)
		Wheel:Key("down")
		At(how == "centre" and 0 or 80, 0)
		if how == "centre" then Wheel.frame.scripts.OnMouseUp(Wheel.frame, "LeftButton")
		elseif how == "right" then Wheel.frame.scripts.OnMouseDown(Wheel.frame, "RightButton")
		elseif how == "escape" then T.ok(not PRESS_KEY(Wheel.frame.keys, "ESCAPE"), "Esc stays with the wheel")
		else Wheel:Key("down") end
		T.ok(not Wheel:IsOpen() and #EMOTES_DONE == 0, how .. " closes it and plays nothing")
	end
	-- the number keys
	Wheel:Cancel(true)
	Wheel:Key("down")
	T.ok(Wheel.frame.keys:IsShown() and not PRESS_KEY(Wheel.frame.keys, "4"), "4 is the wheel's")
	T.eq(EMOTES_DONE[1], "CHEER", "and plays the fourth slice")
	Wheel:Cancel(true)
	Wheel:Key("down")
	Clean(EMOTES_DONE)
	PRESS_KEY(Wheel.frame.keys, "9")
	T.ok(Wheel:IsOpen() and #EMOTES_DONE == 0, "a number with no slice does nothing")
	ADVANCE(0.1)
	T.ok(PRESS_KEY(Wheel.frame.keys, "W"), "every other key goes on to the game")
	local numbers = 0
	for _, text in ipairs(VISIBLE_TEXTS(Wheel.frame)) do if text:match("^%d$") then numbers = numbers + 1 end end
	T.eq(numbers, 0, "the slices carry no number (owner, 2026-12-14)")
	-- a fight: the keys are the game's (the client lets no addon keep one), the mouse still works
	Wheel:Cancel(true)
	P.combat = true
	Wheel:Key("down")
	T.ok(PRESS_KEY(Wheel.frame.keys, "4"), "in a fight 4 goes to the game")
	Clean(EMOTES_DONE)
	At(80, 0)
	Wheel.frame.scripts.OnMouseUp(Wheel.frame, "LeftButton")
	T.eq(EMOTES_DONE[1], "BOW", "a click plays")
	P.combat = false
	FIRE("PLAYER_REGEN_ENABLED")
	BINDINGS.F = nil
	Reset()
end)

T.run("#504: the right stick of a controller points, without being taken; a client without one changes nothing", function()
	Reset()
	local stick = { x = 0, y = 0, len = 0 }
	C_GamePad = { IsEnabled = function() return true end, GetDeviceMappedState = function() return { sticks = { { x = -1, y = 0, len = 1 }, stick } } end }
	Wheel:Key("down")
	Frame()
	T.eq(Wheel.state.lit, nil, "at rest nothing is lit, and the left stick (the walk) does not count")
	stick.x, stick.y = 0.9, 0.1
	Frame()
	T.eq(Wheel.state.lit, 3, "pushed to the right")
	stick.x, stick.y = 0.1, 0.1
	Frame()
	T.eq(Wheel.state.lit, 3, "let go: what it pointed at stays lit")
	Clean(EMOTES_DONE)
	Wheel:Key("up")
	T.eq(EMOTES_DONE[1], "BOW", "the release of the key plays it")
	-- press mode: the same key again plays what the stick chose
	Config:Set("ui.wheel.mode", "press")
	Wheel:Cancel(true)
	Wheel:Key("down")
	stick.x, stick.y = 0, 1
	Frame()
	stick.y = 0
	Frame()
	Clean(EMOTES_DONE)
	Wheel:Key("down")
	T.eq(EMOTES_DONE[1], "WAVE", "the second press plays it")
	Reset()
end)

---------------------------------------------------------------------------
-- What the review of the step found
---------------------------------------------------------------------------
T.run("UI-AC4: a question survives Alt+Z with the interface, and goes for good with its window", function()
	Reset()
	Wizard:Open(); Wizard:GoTo(7)
	Gateway:SelectAuto()
	local d, f = Consent:Dialog(), Wizard:GetFrame()
	d.scripts.OnHide(d)   -- the whole interface is hidden: the dialog and the guide are still shown
	T.ok(Consent:IsOpen("auto") and d.question ~= nil and d:IsShown(), "Alt+Z: still open")
	ADVANCE(Consent.MIN_DELAY + 0.1)
	T.ok(d.confirm:IsEnabled(), "and its button wakes up")
	f.shown = false
	d.scripts.OnHide(d)   -- the guide closes: the client tells its children
	T.ok(not d:IsShown() and not Consent:IsOpen("auto"), "with the guide it goes, and is not there when the guide opens again")
	f.shown = true
	-- /au wizard with a question open: another page
	Wizard:GoTo(7)
	Gateway:SelectAuto()
	Wizard:Open()
	T.ok(not Consent:IsOpen("auto") and not d:IsShown(), "the guide from the start cancels it")
	Reset()
end)

T.run("UI-AC4: the question goes over the window of the control that asks, whichever was raised last", function()
	Reset()
	Wizard:Open(); Wizard:GoTo(7)
	local guide = Wizard:GetFrame()
	NS.OpenSettings("privacy")
	T.eq(Windows:Top(), _G.AzerothUnspokenWindow, "the main window was raised last")
	for _, b in ipairs(VISIBLE_BUTTONS(guide)) do
		if b.auCard and b:GetText():find(NS:L("chatmode_AUTO_ONLY_IF_ALLOWED_short"), 1, true) then b:Click() end
	end
	local over
	for _, c in ipairs(guide.children) do if c.question and c.question.consent == "auto" then over = c end end
	T.ok(over ~= nil and over:IsShown(), "over the guide, whose card was clicked")
	Consent:Reset()
	Wizard:GetFrame().scripts.OnMouseDown(guide)
	NS.SettingsFrame:Row("opt_auto").switch:Click()
	T.ok(NS.Shell.dialog.question ~= nil and NS.Shell.dialog:IsShown(), "over the main window, whose switch was clicked")
	Reset()
end)

T.run("UI-AC4: the channel that is refused does not stay in the menu; the counter that grows gets its room", function()
	Reset()
	local p = Propose()
	IsInGroup = function() return true end
	box.channelBtn:Open()
	IsInGroup = function() return false end
	W.Menu.frame.rows[3]:Click()
	T.ok(p.channel == "SAY" and box.channelBtn:GetText() == "/s", "the group ended: the menu says what the proposal has")
	Config:Set("ui.narrator.fontSize", 28)
	NS.db.locale = "it"
	Narrator:OpenEditor()
	box.editor:SetText(("x"):rep(400))
	Narrator:UpdateCounter()
	T.ok(box.counter:GetBottom() >= box.bar:GetTop(), "the counter on two lines is still over the buttons")
	Reset()
end)

T.run("UI-AC4: the wheel of the press mode: nothing lit, nothing played; Alt+Z does not leave it there", function()
	Reset()
	Config:Set("ui.wheel.mode", "press")
	Wheel:Open()
	Clean(EMOTES_DONE)
	local r = Wheel.state.r - 4
	At(r, r)   -- a corner of its square, outside the disc
	T.eq(Wheel.state.lit, nil, "nothing is lit")
	Wheel.frame.scripts.OnMouseUp(Wheel.frame, "LeftButton")
	T.ok(#EMOTES_DONE == 0 and not Wheel:IsOpen(), "and the click plays nothing")
	Wheel:Cancel(true)
	Wheel:Open()
	Wheel.frame.scripts.OnHide(Wheel.frame)
	T.ok(not Wheel:IsOpen() and not Wheel.frame:IsShown() and not Wheel.frame:IsMouseEnabled() and not Wheel.frame.keys:IsShown(), "hidden with the interface: gone, with its mouse and its keys")
	Reset()
end)

T.run("the wheel (owner, 2026-12-14): the whole slice is coloured under the mouse, the emote chosen keeps a round mark", function()
	Reset()
	local f = nil
	local function Round()
		local out = {}
		for _, t in ipairs(VISIBLE(Wheel.frame, function(x) return x.kind == "Texture" and x._s.texture == NS.Assets.textures.circle.path end)) do out[#out + 1] = t end
		return out
	end
	for n = 4, 12 do
		NS.db.ui.wheel.slices = n
		Wheel.state.chosen = nil
		Wheel:Open()
		f = Wheel.frame
		T.ok(not f.wedge:IsShown() and #Round() == 0, n .. " slices: nothing is marked at the start")
		Wheel.state.armed = true
		Wheel:Point(Wheel.Math.Polar(Wheel.Math.SliceAngle(3, n), 80))
		T.ok(f.wedge:IsShown() and f.wedge._s.texture == NS.Assets.textures["wedge_" .. n].path, n .. " slices: a slice of that size")
		T.ok(math.abs(f.wedge._s.rotation + Wheel.Math.SliceAngle(3, n)) < 1e-6 and f.wedge:GetWidth() == f:GetWidth(), "turned to its place, as large as the wheel")
		Wheel:Cancel(true)
	end
	NS.db.ui.wheel.slices = 8
	NS.db.ui.animations = true
	Wheel:Open()
	FINISH_ANIMATIONS()
	Wheel.state.armed = true
	Wheel:Point(80, 0)
	Wheel:Choose(3)
	T.ok(not Wheel:IsOpen() and f:IsShown() and not f.wedge:IsShown() and #Round() == 1, "chosen: the round mark, for a moment")
	T.ok(not f:IsMouseEnabled() and not f.keys:IsShown(), "with neither the mouse nor the keys")
	ADVANCE(Wheel.CHOSEN_TIME + 0.05)
	FINISH_ANIMATIONS()
	T.ok(not f:IsShown(), "then it goes")
	Wheel:Open()
	FINISH_ANIMATIONS()
	T.eq(#Round(), 1, "the next time the mark is still there")
	local r, g, b = Theme.Color("accent")
	local c = Round()[1]._s.vertex
	T.ok(math.abs(c[1] - r) < 1e-6 and math.abs(c[2] - g) < 1e-6 and math.abs(c[3] - b) < 1e-6, "in the accent")
	-- opened again while the last choice was still on screen: the old timer does not close it
	Wheel:Choose(1)
	Wheel:Open()
	ADVANCE(Wheel.CHOSEN_TIME + 0.05)
	FINISH_ANIMATIONS()
	T.ok(Wheel:IsOpen() and f:IsShown(), "opened again at once, it stays")
	Wheel.state.chosen = nil
	Reset()
end)

T.run("UI-AC4: no error intercepted", function()
	local said = {}
	for _, e in ipairs(NS.Diagnostics.errors) do said[#said + 1] = tostring(type(e) == "table" and e.message or e) end
	T.eq(table.concat(said, "; "), "", "no error")
end)

ChatFrame_OpenChat = nil
REALISTIC_TEXT = false
