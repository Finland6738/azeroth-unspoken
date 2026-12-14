-- Tests of the emote wheel (ADR 0059): the geometry (angle, slice, dead zone, cursor scale, the place on the screen), the
-- settings and their defaults, the client's emote list and its fallback, the locale keys, the key binding (never taken by
-- itself, never in combat), the wheel held and released, the watchdog, the closings, the motion, the sounds, the themes, the
-- Settings section and /au wheel. Only the mock client: the binding's key state, the emotes, the sounds, the cursor scale,
-- the look and the timings have not been tried in the game.
local NS = ...
local Wheel, M, Emotes, Config, Theme = NS.EmoteWheel, NS.EmoteWheel.Math, NS.Emotes, NS.Config, NS.Theme
local PI, TAU = math.pi, 2 * math.pi

local function Near(a, b, eps) return math.abs(a - b) < (eps or 1e-6) end
local function Clear(t) for k in pairs(t) do t[k] = nil end end
-- the saved emote of slice i in the preset shown
local function Slot(i) return NS.db.ui.wheel.sets[Emotes:Active()][i] end

local function Reset()
	Wheel:Cancel(true)
	NS.db.enabled = true
	NS.db.ui.animations = true
	NS.db.ui.wheel = Config.DeepCopy(Config.defaults.ui.wheel)
	Clear(EMOTES_DONE); Clear(SOUNDS_PLAYED); Clear(BINDINGS); Clear(HELD)
	CURSOR[1], CURSOR[2] = 512, 384
	P.combat = false
	FINISH_ANIMATIONS()
	Theme.Apply("nebula")
end

-- moves the cursor to an offset from the wheel's centre and lets one frame pass
local function MoveTo(dx, dy)
	local st = Wheel.state
	CURSOR[1], CURSOR[2] = st.cx + dx, st.cy + dy
	Wheel.frame.scripts.OnUpdate(Wheel.frame, 0.016)
end

---------------------------------------------------------------------------
-- the geometry
---------------------------------------------------------------------------
T.run("the angle is 0 at the top and grows clockwise, always in [0, 2π)", function()
	T.ok(Near(M.Angle(0, 1), 0), "up: 0")
	T.ok(Near(M.Angle(1, 0), PI / 2), "right: π/2")
	T.ok(Near(M.Angle(0, -1), PI), "down: π")
	T.ok(Near(M.Angle(-1, 0), 3 * PI / 2), "left: 3π/2")
	T.ok(Near(M.Angle(-0.001, 1), TAU - 0.001, 1e-5), "just left of the top: just under 2π, never negative")
	for _, d in ipairs({ { 3, 4 }, { -3, 4 }, { -3, -4 }, { 3, -4 }, { 0, 0 } }) do
		local a = M.Angle(d[1], d[2])
		T.ok(a >= 0 and a < TAU, "in range for " .. d[1] .. "," .. d[2])
	end
end)

T.run("the slices are centred on their angle, slice 1 at the top, and the 0/360 boundary is slice 1", function()
	for n = 4, 12 do
		local w = TAU / n
		for i = 1, n do
			T.eq(M.SliceOf(M.SliceAngle(i, n), n), i, n .. " slices: the middle of slice " .. i)
			T.eq(M.SliceOf((M.SliceAngle(i, n) + w / 2 - 1e-6) % TAU, n), i, n .. " slices: the end of slice " .. i)
			T.eq(M.SliceOf((M.SliceAngle(i, n) - w / 2 + 1e-6) % TAU, n), i, n .. " slices: the start of slice " .. i)
		end
		T.eq(M.SliceOf(TAU - 1e-9, n), 1, n .. " slices: just under 360 degrees is slice 1")
		T.eq(M.SliceOf(0, n), 1, n .. " slices: 0 degrees is slice 1")
	end
	-- eight slices: 45 degrees each; 22.5 degrees is the boundary of slices 1 and 2
	T.eq(M.SliceOf(math.rad(22), 8), 1, "22 degrees: slice 1")
	T.eq(M.SliceOf(math.rad(23), 8), 2, "23 degrees: slice 2")
	T.eq(M.SliceOf(math.rad(338), 8), 1, "338 degrees: slice 1")
	T.eq(M.SliceOf(math.rad(337), 8), 8, "337 degrees: slice 8")
	T.eq(M.SliceOf(math.rad(180), 8), 5, "straight down: slice 5")
end)

T.run("the dead zone cancels near the centre; out of it the direction alone decides", function()
	T.eq(M.Pick(0, 29.9, 8, 30), nil, "inside the dead zone: nothing")
	T.eq(M.Pick(20, 20, 8, 30), nil, "28 units away, diagonal: still inside")
	T.eq(M.Pick(0, 30, 8, 30), 1, "on its edge: the slice above")
	T.eq(M.Pick(0, 900, 8, 30), 1, "far beyond the wheel: still the slice in that direction")
	T.eq(M.Pick(100, 0, 8, 30), 3, "to the right: slice 3 of 8")
	T.eq(M.Pick(-100, 0, 4, 30), 4, "to the left: slice 4 of 4")
	T.eq(M.Pick(0, 0, 8, 0), 1, "no dead zone: the centre counts as the top")
end)

T.run("the cursor in UI units, the place of a slice and the wheel kept on the screen", function()
	local x, y = M.ToUI(900, 600, 0.75)
	T.ok(Near(x, 1200) and Near(y, 800), "pixels divided by the effective scale")
	x, y = M.ToUI(900, 600, 1.5)
	T.ok(Near(x, 600) and Near(y, 400), "a larger scale")
	x, y = M.ToUI(900, 600, 0)
	T.ok(Near(x, 900) and Near(y, 600), "a broken scale counts as 1")
	x, y = M.ToUI(900, 600, 0 / 0)
	T.ok(Near(x, 900), "NaN counts as 1")
	x, y = M.Polar(M.SliceAngle(3, 8), 100)
	T.ok(Near(x, 100) and Near(y, 0, 1e-9), "slice 3 of 8 sits to the right")
	x, y = M.Clamp(10, 760, 140, 1024, 768)
	T.ok(Near(x, 140) and Near(y, 628), "near a corner: moved in by the radius")
	x, y = M.Clamp(500, 300, 140, 1024, 768)
	T.ok(Near(x, 500) and Near(y, 300), "in the middle: unchanged")
	x, y = M.Clamp(10, 10, 400, 600, 2000)
	T.ok(Near(x, 300) and Near(y, 400), "a screen narrower than the wheel: centred on that side")
	T.eq(M.Radius(8), 140, "eight slices: radius 140")
	T.eq(M.Radius(12), 192, "twelve slices: a wider wheel")
end)

---------------------------------------------------------------------------
-- settings, locale keys, the binding
---------------------------------------------------------------------------
T.run("the settings have defaults and rules, and a broken value goes back to its default", function()
	local d = Config.defaults.ui.wheel
	T.eq(d.slices, 8, "eight slices"); T.eq(d.labels, true, "labels on"); T.eq(d.deadZone, 30, "dead zone 30")
	T.eq(d.holdDelay, 0, "opens on press"); T.eq(d.sounds, true, "sounds on")
	T.eq(d.active, "default", "the default preset is shown")
	T.eq(#d.sets.default, 12, "twelve slices of emotes")
	for i, t in ipairs(Emotes.DEFAULTS) do T.eq(d.sets.default[i], t, "slice " .. i .. " is " .. t) end
	Reset()
	local w = NS.db.ui.wheel
	w.slices, w.deadZone, w.holdDelay, w.labels = 20, 3, 9, "yes"
	w.sets.party = { "DANCE", "CHEER" }
	w.sets.broken = { "DANCE", "dance!" }
	w.sets.odd = { [20] = "DANCE" }
	w.sets.default[3] = nil
	Config:Validate(NS.db)
	T.eq(w.slices, 12, "slices at most 12"); T.eq(w.deadZone, 16, "dead zone at least 16")
	T.eq(w.holdDelay, 0.5, "hold delay at most 0.5 s"); T.eq(w.labels, true, "a wrong type: the default")
	T.ok(w.sets.party ~= nil, "a good preset stays")
	T.eq(w.sets.broken, nil, "a preset with a malformed token is dropped")
	T.eq(w.sets.odd, nil, "a preset with a slice past 12 is dropped")
	T.eq(Emotes:SliceToken(3), "BOW", "a missing slice shows its default")
	w.active = "gone"
	T.eq(Emotes:Active(), "default", "an active preset that does not exist: the default one")
	T.ok(Config:Set("ui.wheel.slices", 4), "Config:Set works on the wheel")
	T.eq(Emotes:Slices(), 4, "four slices")
	Reset()
end)

T.run("every default emote, the binding and the wheel's texts have their English and Italian words", function()
	local en, it = NS.languages.en.ui, NS.languages.it.ui
	for _, t in ipairs(Emotes.DEFAULTS) do
		T.ok(type(en["emote_" .. t]) == "string" and type(it["emote_" .. t]) == "string", t .. ": a name in both languages")
	end
	for _, k in ipairs({ "wheel_cancel", "opt_section_wheel", "opt_wheel_key", "opt_wheel_key_tip", "help_wheel", "wheel_usage" }) do
		T.ok(en[k] and it[k] and en[k] ~= it[k], k .. ": in English and in Italian")
	end
	T.ok(type(BINDING_NAME_AZEROTHUNSPOKEN_WHEEL) == "string", "the binding has a name in the Key Bindings")
	T.ok(type(AzerothUnspoken_EmoteWheel) == "function", "the binding's handler exists")
	NS.db.locale = "en"
	T.eq(Emotes:Label("DANCE"), "Dance", "English")
	NS.db.locale = "it"
	T.eq(Emotes:Label("DANCE"), "Balla", "Italian")
	T.eq(Emotes:Label("FORTHEALLIANCE"), "forthealliance", "an emote with no key: the client's own command")
	T.eq(Emotes:Label("XYZZY"), "XYZZY", "an emote the client does not know: its token")
end)

T.run("the emote list comes from the client, with every command, and a built-in list when the client has none", function()
	Emotes:Reset()
	local list, fromClient = Emotes:List()
	T.ok(fromClient, "read from the client")
	T.eq(#list, 15, "every EMOTE<n>_TOKEN, across the gap in the numbers")
	T.ok(Emotes:Knows("FORTHEALLIANCE"), "an emote the built-in list lacks: the client adds it")
	T.eq(Emotes:Resolve("/lol"), "LAUGH", "a second command")
	T.eq(Emotes:Resolve("Thanks"), "THANK", "a command without its slash, any case")
	T.eq(Emotes:Resolve("dance"), "DANCE", "the usual command")
	T.eq(Emotes:Resolve("FARTS"), nil, "an emote the client does not list")
	T.eq(Emotes:Command("BYE"), "/bye", "the first command")
	T.eq(Emotes:Step("WAVE", 1), "FORTHEALLIANCE", "the next of the list")
	T.eq(Emotes:Step("FORTHEALLIANCE", 1), "AGREE", "and around")
	T.eq(Emotes:Step("AGREE", -1), "FORTHEALLIANCE", "the previous one")
	-- a client with no emote strings
	local saved = {}
	for k, v in pairs(_G) do
		if type(k) == "string" and k:match("^EMOTE%d+_") then saved[k] = v; _G[k] = nil end
	end
	Emotes:Reset()
	list, fromClient = Emotes:List()
	T.ok(not fromClient, "nothing from the client")
	T.eq(#list, #Emotes.FALLBACK, "the built-in list")
	for _, t in ipairs(Emotes.DEFAULTS) do T.ok(Emotes:Knows(t), t .. " is in the built-in list") end
	T.eq(Emotes:Resolve("dance"), "DANCE", "a token still resolves")
	for k, v in pairs(saved) do _G[k] = v end
	Emotes:Reset()
end)

T.run("an emote is played with PerformEmote, or DoEmote when the client has only that", function()
	Reset()
	T.ok(Emotes:Perform("DANCE"), "played")
	T.eq(EMOTES_DONE[1], "DANCE", "through C_ChatInfo.PerformEmote")
	local perform = C_ChatInfo.PerformEmote
	C_ChatInfo.PerformEmote = nil
	T.ok(Emotes:Perform("MOO"), "played")
	T.eq(EMOTES_DONE[2], "DoEmote:MOO", "through DoEmote")
	C_ChatInfo.PerformEmote = function() error("refused") end
	T.ok(Emotes:Perform("BOW"), "an error of PerformEmote: DoEmote is tried")
	T.eq(EMOTES_DONE[3], "DoEmote:BOW", "and plays it")
	C_ChatInfo.PerformEmote = perform
	T.ok(not Emotes:Perform("not a token"), "a malformed token is never played")
end)

T.run("the key ships unbound; the middle button is bound only on request, never in combat, and given back", function()
	Reset()
	T.eq(#Emotes:BoundKeys(), 0, "no key at first")
	T.ok(not Emotes:MiddleBound(), "the middle button is not the wheel's")
	P.combat = true
	T.eq(Emotes:BindMiddleButton(), "combat", "in combat: refused, before the client is asked")
	T.eq(BINDINGS.BUTTON3, nil, "nothing changed")
	P.combat = false
	local saves = BINDINGS_SAVED
	T.eq(Emotes:BindMiddleButton(), "ok", "out of combat: bound")
	T.eq(BINDINGS.BUTTON3, "AZEROTHUNSPOKEN_WHEEL", "BUTTON3 opens the wheel")
	T.eq(BINDINGS_SAVED, saves + 1, "saved"); T.eq(BINDINGS_SET, 2, "in the current binding set")
	T.eq(Emotes:BoundKeys()[1], "BUTTON3", "the wheel's key")
	T.eq(Emotes:UnbindMiddleButton(), "ok", "given back")
	T.eq(BINDINGS.BUTTON3, nil, "BUTTON3 is free")
	T.eq(Emotes:UnbindMiddleButton(), "none", "not the wheel's: nothing to give back")
	BINDINGS.BUTTON3 = "MOVEFORWARD"
	T.eq(Emotes:UnbindMiddleButton(), "none", "another action on the button is never removed")
	T.eq(BINDINGS.BUTTON3, "MOVEFORWARD", "it stays")
	T.eq(Emotes.BaseKey("SHIFT-BUTTON3"), "BUTTON3", "a modifier is not part of the key held")
	T.eq(Emotes.BaseKey("CTRL-ALT-F"), "F", "two modifiers")
	HELD.MiddleButton = true
	T.eq(Emotes.IsHeld("SHIFT-BUTTON3"), true, "a mouse button: IsMouseButtonDown")
	HELD.F = true
	T.eq(Emotes.IsHeld("CTRL-F"), true, "a key: IsKeyDown")
	T.eq(Emotes.IsHeld("MOUSEWHEELUP"), nil, "a wheel turn cannot be held: unknown")
	Reset()
end)

---------------------------------------------------------------------------
-- the wheel
---------------------------------------------------------------------------
T.run("hold to open at the cursor, move to light a slice, release to play it", function()
	Reset()
	AzerothUnspoken_EmoteWheel("down")
	local f = _G.AzerothUnspokenEmoteWheel
	T.ok(f ~= nil and f:IsShown() and Wheel:IsOpen(), "open on press")
	T.ok(not f:IsMouseEnabled(), "the wheel never takes the mouse: the release reaches the binding")
	T.eq(f:GetFrameStrata(), "FULLSCREEN_DIALOG", "above the windows")
	local p = f._s.points[1]
	T.ok(p[1] == "CENTER" and p[2] == UIParent and p[3] == "BOTTOMLEFT" and Near(p[4], 512) and Near(p[5], 384), "centred on the cursor")
	T.eq(Wheel.state.lit, nil, "the cursor at the centre: nothing lit")
	T.eq(f.captionText:GetText(), NS:L("wheel_cancel"), "and the words say Cancel")
	MoveTo(0, 80)
	T.eq(Wheel.state.lit, 1, "up: slice 1")
	T.eq(SOUNDS_PLAYED[#SOUNDS_PLAYED], 1115, "a tick")
	T.ok(f.captionText:GetText():find(Emotes:Label("WAVE"), 1, true) == 1, "its name under the wheel")
	local ticks = #SOUNDS_PLAYED
	MoveTo(1, 90)
	T.eq(#SOUNDS_PLAYED, ticks, "the same slice: no second tick")
	MoveTo(80, 0)
	T.eq(Wheel.state.lit, 3, "right: slice 3")
	T.eq(#SOUNDS_PLAYED, ticks + 1, "a tick when the lit slice changes")
	MoveTo(-0.5, 80)
	T.eq(Wheel.state.lit, 1, "just left of the top: still slice 1 (the 0/360 boundary)")
	MoveTo(80, 0)
	AzerothUnspoken_EmoteWheel("up")
	T.eq(EMOTES_DONE[1], "BOW", "released on slice 3: its emote")
	T.eq(SOUNDS_PLAYED[#SOUNDS_PLAYED], 856, "the confirm sound")
	T.ok(not Wheel:IsOpen(), "no longer choosing")
	ADVANCE(Wheel.CHOSEN_TIME + 0.05)   -- what was chosen is shown for a moment first
	FINISH_ANIMATIONS()
	T.ok(not f:IsShown(), "gone after its fade-out")
	T.eq(f:GetAlpha(), 1, "and ready to be shown again")
	Reset()
end)

T.run("near a screen edge a quick tap selects nothing (#373)", function()
	-- the wheel is kept on the screen, so its centre can be far from the cursor: the cursor is what counts
	for _, c in ipairs({ { 512, 5, "bottom" }, { 512, 763, "top" }, { 5, 384, "left" }, { 1019, 384, "right" },
		{ 5, 5, "bottom-left corner" }, { 1019, 763, "top-right corner" } }) do
		Reset()
		CURSOR[1], CURSOR[2] = c[1], c[2]
		Wheel:Press()
		local st = Wheel.state
		T.ok(Wheel:IsOpen(), c[3] .. ": open")
		T.ok(math.abs(st.cx - c[1]) + math.abs(st.cy - c[2]) > st.dead, c[3] .. ": the centre is moved away from the cursor")
		T.eq(st.lit, nil, c[3] .. ": nothing lit when it opens")
		Wheel.frame.scripts.OnUpdate(Wheel.frame, 0.016)
		T.eq(st.lit, nil, c[3] .. ": nothing lit a frame later, the mouse has not moved")
		T.eq(Wheel:Release(), "cancel", c[3] .. ": a quick tap cancels")
		T.eq(#EMOTES_DONE, 0, c[3] .. ": nothing sent")
	end
	Reset()
end)

T.run("near a screen edge, moving past the dead zone lights the slice under the cursor (#373)", function()
	Reset()
	CURSOR[1], CURSOR[2] = 512, 5
	Wheel:Press()
	local st = Wheel.state
	local function Move(dx, dy)
		CURSOR[1], CURSOR[2] = 512 + dx, 5 + dy
		Wheel.frame.scripts.OnUpdate(Wheel.frame, 0.016)
	end
	Move(0, st.dead - 5)
	T.eq(st.lit, nil, "inside the dead zone from where it opened: nothing")
	Move(0, st.dead + 5)
	-- the wheel is drawn above the cursor, so the cursor is below its centre: the slice at the bottom
	T.ok(st.cy > 5 + st.dead, "the wheel is drawn higher than the cursor")
	T.eq(st.lit, 5, "the slice under the cursor on the wheel as drawn")
	Move(0, st.cy - 5 + 80)
	T.eq(st.lit, 1, "above the wheel's centre: slice 1")
	Move(st.cx - 512 + 80, st.cy - 5)
	T.eq(st.lit, 3, "to the right of the wheel's centre: slice 3")
	T.eq(Wheel:Release(), "BOW", "released there: that emote")
	Reset()
	-- the cursor cannot be read when the wheel opens: nothing is chosen until it has been seen and has moved
	CURSOR[1], CURSOR[2] = nil, nil
	Wheel:Press()
	T.ok(Wheel:IsOpen(), "opens at the centre of the screen")
	T.eq(Wheel:Release(), "cancel", "no reading at all: cancelled")
	Reset()
	CURSOR[1], CURSOR[2] = nil, nil
	Wheel:Press()
	CURSOR[1], CURSOR[2] = 100, 100
	Wheel.frame.scripts.OnUpdate(Wheel.frame, 0.016)
	T.eq(Wheel.state.lit, nil, "the first reading is the starting point")
	T.eq(Wheel:Release(), "cancel", "released there: cancelled")
	Reset()
end)

T.run("releasing in the dead zone cancels; a release with nothing open does nothing", function()
	Reset()
	AzerothUnspoken_EmoteWheel("down")
	MoveTo(0, 80)
	MoveTo(5, 10)
	T.eq(Wheel.state.lit, nil, "back to the centre: nothing lit")
	T.eq(Wheel:Release(), "cancel", "released there: cancelled")
	T.eq(#EMOTES_DONE, 0, "nothing played")
	T.eq(SOUNDS_PLAYED[#SOUNDS_PLAYED], 1115, "no confirm sound")
	T.eq(Wheel:Release(), nil, "a second release: nothing")
	NS.db.ui.wheel.deadZone = 80
	Wheel:Press()
	MoveTo(0, 70)
	T.eq(Wheel.state.lit, nil, "a wider dead zone: 70 units still cancels")
	Reset()
end)

T.run("the motion: a 0.15 s scale-in and fade-in, a 0.1 s fade-out, nothing with animations off", function()
	Reset()
	Wheel:Press()
	local f = Wheel.frame
	local pop
	for g in pairs(PLAYING_GROUPS) do
		for _, a in ipairs(g.animations or {}) do
			if a._s.animKind == "Scale" then pop = g end
		end
	end
	local scale, alpha
	if pop then
		for _, a in ipairs(pop.animations) do
			if a._s.animKind == "Scale" then scale = a end
			if a._s.animKind == "Alpha" then alpha = a end
		end
	end
	T.ok(scale ~= nil and alpha ~= nil, "a scale and a fade play together")
	if scale then
		T.ok(Near(scale._s.duration, 0.15) and Near(scale._s.scaleFrom[1], 0.85) and Near(scale._s.scaleTo[1], 1), "0.15 s from 0.85")
		T.ok(Near(alpha._s.duration, 0.15) and alpha._s.fromAlpha == 0 and alpha._s.toAlpha == 1, "fading in")
	end
	Wheel:Release()
	local fade
	for g in pairs(PLAYING_GROUPS) do
		for _, a in ipairs(g.animations or {}) do
			if a._s.animKind == "Alpha" and a._s.toAlpha == 0 then fade = a end
		end
	end
	T.ok(fade ~= nil and Near(fade._s.duration, 0.10), "a 0.1 s fade-out")
	T.ok(f:IsShown(), "shown while it fades")
	FINISH_ANIMATIONS()
	T.ok(not f:IsShown(), "then hidden")
	-- opened again during its fade-out: the fade stops and does not hide the new wheel
	Wheel:Press(); FINISH_ANIMATIONS(); Wheel:Release()
	Wheel:Press()
	FINISH_ANIMATIONS()
	T.ok(f:IsShown() and Wheel:IsOpen(), "opened again during the fade-out: it stays")
	Wheel:Cancel(true)
	NS.db.ui.animations = false
	Wheel:Press()
	T.ok(f:IsShown() and f:GetAlpha() == 1, "animations off: shown at once")
	T.eq(next(PLAYING_GROUPS), nil, "and nothing plays")
	MoveTo(0, 80)
	Wheel:Release()
	T.ok(not f:IsShown(), "and gone at once")
	Reset()
end)

T.run("the watchdog cancels a release that never came; it stands aside when the client cannot tell", function()
	Reset()
	BINDINGS.BUTTON3 = "AZEROTHUNSPOKEN_WHEEL"
	HELD.MiddleButton = true
	AzerothUnspoken_EmoteWheel("down")
	T.ok(Wheel.state.trusted, "the client says the key is held: the watchdog trusts it")
	MoveTo(0, 80)
	HELD.MiddleButton = nil   -- the release went to another frame
	ADVANCE(0.05); MoveTo(0, 80)
	T.ok(Wheel:IsOpen(), "a short grace")
	ADVANCE(0.1); MoveTo(0, 80)
	T.ok(not Wheel:IsOpen(), "then cancelled")
	T.eq(#EMOTES_DONE, 0, "nothing played")
	AzerothUnspoken_EmoteWheel("up")
	T.eq(#EMOTES_DONE, 0, "the late release plays nothing")
	-- a key the client never reports as held: the watchdog stays out, the timeout remains
	Reset()
	BINDINGS.F = "AZEROTHUNSPOKEN_WHEEL"
	AzerothUnspoken_EmoteWheel("down")
	T.ok(not Wheel.state.trusted, "the client says the key is up while it opens: not trusted")
	ADVANCE(1); MoveTo(0, 80)
	T.ok(Wheel:IsOpen(), "still open")
	ADVANCE(Wheel.TIMEOUT); MoveTo(0, 80)
	T.ok(not Wheel:IsOpen(), "closed after the timeout")
	T.eq(#EMOTES_DONE, 0, "nothing played")
	Reset()
end)

T.run("Esc, combat, leaving the world, a cinematic and a hidden interface close it without playing anything", function()
	for _, how in ipairs({ "escape", "PLAYER_REGEN_DISABLED", "PLAYER_LEAVING_WORLD", "CINEMATIC_START", "LOADING_SCREEN_ENABLED", "hide" }) do
		Reset()
		Wheel:Press()
		MoveTo(0, 80)
		if how == "escape" then PRESS_ESCAPE()
		elseif how == "hide" then Wheel.frame:Hide()
		else FIRE(how) end
		T.ok(not Wheel:IsOpen() and not Wheel.frame:IsShown(), how .. ": closed")
		AzerothUnspoken_EmoteWheel("up")
		T.eq(#EMOTES_DONE, 0, how .. ": nothing played, even by the release after it")
	end
	Reset()
	UIParent.shown = false
	Wheel:Press()
	T.ok(not Wheel:IsOpen(), "the interface hidden (Alt+Z): it does not open")
	UIParent.shown = true
	NS.db.enabled = false
	Wheel:Press()
	T.ok(not Wheel:IsOpen(), "the addon off: it does not open")
	Reset()
	P.combat = true
	Wheel:Press()
	T.ok(Wheel:IsOpen(), "already in combat: it opens (emotes are not protected)")
	Reset()
end)

T.run("the hold delay: a short click does nothing, a hold opens it; without keystate a press then a release", function()
	Reset()
	NS.db.ui.wheel.holdDelay = 0.2
	AzerothUnspoken_EmoteWheel("down")
	T.ok(not Wheel:IsOpen(), "not yet")
	T.eq(Wheel:Release(), "early", "released before the delay: nothing")
	ADVANCE(0.3)
	T.ok(not Wheel:IsOpen(), "and the timer does not open it later")
	AzerothUnspoken_EmoteWheel("down")
	ADVANCE(0.25)
	T.ok(Wheel:IsOpen(), "held past the delay: open")
	Reset()
	AzerothUnspoken_EmoteWheel(nil)
	T.ok(Wheel:IsOpen(), "no key state: the first call opens")
	MoveTo(0, 80)
	AzerothUnspoken_EmoteWheel(nil)
	T.eq(EMOTES_DONE[1], "WAVE", "the second one releases")
	Reset()
	AzerothUnspoken_EmoteWheel("down")
	AzerothUnspoken_EmoteWheel("down")
	T.ok(Wheel:IsOpen(), "a second press (a second bound key) changes nothing")
	Reset()
end)

T.run("slices, labels, sounds off, the cursor scale and the themes", function()
	Reset()
	NS.db.ui.wheel.slices = 12
	Wheel:Press()
	local f = Wheel.frame
	T.ok(f:GetWidth() >= 2 * M.Radius(12) and f:GetWidth() <= 2 * Wheel.MAX_RADIUS, "twelve slices: a wider wheel")
	MoveTo(-80, 0)
	T.eq(Wheel.state.lit, 10, "left: slice 10 of 12")
	Wheel:Cancel(true)
	NS.db.ui.wheel.slices = 4
	NS.db.ui.wheel.labels = false
	Wheel:Press()
	MoveTo(-80, 0)
	T.eq(Wheel.state.lit, 4, "left: slice 4 of 4")
	Wheel:Cancel(true)
	-- sounds off: neither tick nor confirm
	NS.db.ui.wheel.slices = 8
	NS.db.ui.wheel.sounds = false
	Clear(SOUNDS_PLAYED)
	Wheel:Press(); MoveTo(0, 80); Wheel:Release()
	T.eq(#SOUNDS_PLAYED, 0, "sounds off: silent")
	T.eq(EMOTES_DONE[1], "WAVE", "the emote still plays")
	FINISH_ANIMATIONS()
	-- the cursor scale: GetCursorPosition is in pixels, the wheel in its own units
	Reset()
	local eff = f.GetEffectiveScale
	f.GetEffectiveScale = function() return 0.8 end
	CURSOR[1], CURSOR[2] = 400, 300
	Wheel:Press()
	local p = f._s.points[1]
	T.ok(Near(p[4], 500) and Near(p[5], 375), "the centre at the cursor in the wheel's units")
	CURSOR[1], CURSOR[2] = 400, 300 + 0.8 * 60
	Wheel.frame.scripts.OnUpdate(f, 0.016)
	T.eq(Wheel.state.lit, 1, "60 units up after the scale: slice 1")
	f.GetEffectiveScale = eff
	Wheel:Cancel(true)
	-- the themes: the disc and the lit slice change with the theme, without reopening
	Reset()
	Wheel:Press()
	local function Same(c, token, id, alpha)
		local r, g, b, a = Theme.Color(token, id)
		return c and Near(c[1], r) and Near(c[2], g) and Near(c[3], b) and Near(c[4], (a or 1) * (alpha or 1))
	end
	T.ok(Same(f.disc._s.vertex, "surface-1", "nebula", Wheel.BG_ALPHA), "Nebula: the disc is surface-1, semi-transparent")
	Theme.Apply("aurora")
	T.ok(Same(f.disc._s.vertex, "surface-1", "aurora", Wheel.BG_ALPHA), "Aurora: recoloured at once")
	T.ok(Same(f.ring._s.vertex, "border-strong", "aurora"), "its ring")
	Reset()
end)

T.run("the Settings section: the key in two clicks, the slices, and the emote of each slice", function()
	Reset()
	T.ok(NS.OpenSettings("wheel"), "a page of its own")
	local state, key = NS.SettingsFrame:Row("opt_wheel_key"), NS.SettingsFrame:Row("opt_wheel_bind")
	T.eq(state.text:GetText(), NS:L("wheel_key_none"), "not bound")
	BINDINGS.BUTTON3 = "CAMERAORSELECTORMOVE"
	key.button:Click()
	T.eq(BINDINGS.BUTTON3, "CAMERAORSELECTORMOVE", "the first click binds nothing")
	T.eq(key.button:GetText(), NS:L("wheel_key_arm", "CAMERAORSELECTORMOVE"), "it says what the button does now")
	key.button:Click()
	T.eq(BINDINGS.BUTTON3, "AZEROTHUNSPOKEN_WHEEL", "the second click binds it")
	T.eq(state.text:GetText(), NS:L("wheel_key_middle"), "and the row says so")
	NS.SettingsFrame:Row("opt_wheel_unbind").button:Click()
	T.eq(BINDINGS.BUTTON3, nil, "the unbind button gives it back")
	-- the first click expires: a click much later starts again
	key.button:Click()
	T.ok(key.button:GetText() ~= NS:L("opt_wheel_bind"), "it asks for the second click")
	ADVANCE(11)
	T.eq(key.button:GetText(), NS:L("opt_wheel_bind"), "#464: the words go back by themselves when the wait ends")
	key.button:Click()
	T.eq(BINDINGS.BUTTON3, nil, "a second click after 10 s is a first click again")
	P.combat = true
	key.button:Click()
	T.eq(BINDINGS.BUTTON3, nil, "in combat: refused")
	P.combat = false
	-- the number of slices
	local slices = NS.SettingsFrame:Row("opt_wheel_slices")
	slices.plus:Click()
	T.eq(NS.db.ui.wheel.slices, 9, "+1 slice")
	T.eq(slices.text:GetText(), "9", "in words")
	-- the emote of slice 2
	local slot = NS.SettingsFrame:Row("opt_wheel_slot")
	slot.plus:Click()
	T.eq(slot.text:GetText(), "2", "slice 2 chosen")
	local emote = NS.SettingsFrame:Row("opt_wheel_emote")
	T.ok(emote.select:GetText():find(Emotes:Label("DANCE"), 1, true) == 1, "its emote: Dance")
	T.ok(emote.select:Choose(Emotes:Step("DANCE", 1)), "any emote of the client's list, in a menu (#491)")
	T.eq(Slot(2), Emotes:Step("DANCE", 1), "chosen")
	T.ok(emote.select:Choose("DANCE"), "and back in one click")
	T.eq(Slot(2), "DANCE", "Dance again")
	-- the field over the list: Enter with nothing typed changes nothing; the arrows move along the rows; what is typed is taken
	local find
	emote.select:Click()
	find = NS.Widgets.Menu.frame.find
	T.ok(find:HasFocus(), "the list opens on its field")
	find:TypeEnter("")
	T.ok(Slot(2) == "DANCE" and not emote.select:IsOpen(), "Enter alone only closes it")
	emote.select:Click()
	find.scripts.OnArrowPressed(find, "DOWN")
	find:TypeEnter("")
	T.eq(Slot(2), Emotes:Step("DANCE", 1), "down, then Enter: the next one")
	emote.select:Choose("DANCE")
	emote.select:Click()
	find:SetText("/moo")
	find.scripts.OnTextChanged(find, true)
	find.scripts.OnEnterPressed(find)
	T.eq(Slot(2), "MOO", "typed: the one that holds it")
	emote.select:Choose("DANCE")
	-- typed: a name or a command, Enter puts it in the chosen slice; an unknown one changes nothing and is said
	local typed = NS.SettingsFrame:Row("opt_wheel_type")
	typed.box:TypeEnter("/lol")
	T.eq(Slot(2), "LAUGH", "a typed command goes into slice 2")
	T.eq(typed.box:GetText(), "", "and the box is empty again")
	Clear(SENT)
	typed.box:TypeEnter("forthealliance")
	T.eq(Slot(2), "FORTHEALLIANCE", "an emote only the client lists")
	typed.box:TypeEnter("notanemote")
	T.eq(Slot(2), "FORTHEALLIANCE", "an unknown word changes nothing")
	T.ok(T.sentContains(NS:L("wheel_unknown", "notanemote")), "and is said in the chat")
	NS.db.ui.wheel.sets[Emotes:Active()][2] = "MOO"
	NS.SettingsFrame:Row("opt_wheel_reset").button:Click()
	T.eq(Slot(2), "DANCE", "every slice back to its default")
	for _ = 1, 10 do slot.plus:Click() end
	T.eq(slot.text:GetText(), NS:L("wheel_slot_hidden", 12), "slice 12 is kept, and said not shown")
	NS.db.ui.wheel.labels = true
	local labels = NS.SettingsFrame:Row("opt_wheel_labels")
	labels.switch:Click()
	T.eq(NS.db.ui.wheel.labels, false, "labels off")
	local sounds = NS.SettingsFrame:Row("opt_wheel_sounds")
	sounds.switch:Click()
	T.eq(NS.db.ui.wheel.sounds, false, "sounds off")
	local delay = NS.SettingsFrame:Row("opt_wheel_delay")
	delay.plus:Click()
	T.ok(Near(NS.db.ui.wheel.holdDelay, 0.05), "hold delay +50 ms")
	T.eq(delay.text:GetText(), "50 ms", "in milliseconds")
	T.eq(#Config:Validate(NS.db), 0, "every value valid")
	Reset()
end)

T.run("presets: save, switch, change one without the others, the next key, delete, and the limits", function()
	Reset()
	T.eq(table.concat(Emotes:Presets(), ","), "default", "one preset at first")
	T.eq(Emotes:PresetLabel("default"), NS:L("wheel_preset_default"), "its name in the interface language")
	local r, name = Emotes:SavePreset("  Taverna  ")
	T.ok(r == "ok" and name == "Taverna", "a new preset, the spaces around trimmed")
	T.eq(Emotes:Active(), "Taverna", "and shown")
	T.eq(Emotes:SliceToken(2), "DANCE", "a copy of the one shown")
	Emotes:SetSlice(2, "MOO")
	T.eq(Emotes:SliceToken(2), "MOO", "changed in Taverna")
	T.ok(Emotes:UsePreset("default"), "back to the default")
	T.eq(Emotes:SliceToken(2), "DANCE", "the default preset is untouched")
	T.eq(select(1, Emotes:SavePreset("taverna")), "exists", "a name that exists, any case: not a second one")
	T.eq(Emotes:Active(), "Taverna", "it is shown instead")
	T.eq(select(1, Emotes:SavePreset("a|b")), "name", "a name with | is refused")
	T.eq(select(1, Emotes:SavePreset(string.rep("x", 25))), "name", "a name too long is refused")
	Emotes:SavePreset("Battaglia")
	T.eq(table.concat(Emotes:Presets(), ","), "default,Battaglia,Taverna", "default first, then alphabetical")
	-- the wheel shows the preset's emotes and its name
	Emotes:UsePreset("Taverna")
	Wheel:Press()
	T.ok(Wheel.frame.presetText:IsShown() and Wheel.frame.presetText:GetText() == "Taverna", "the preset's name above the wheel")
	MoveTo(80 * math.sin(math.rad(45)), 80 * math.cos(math.rad(45)))
	T.eq(Wheel.state.lit, 2, "slice 2")
	-- the next-preset key while the wheel is held: laid out again, still open
	AzerothUnspoken_EmoteWheelNext()
	T.eq(Emotes:Active(), "default", "after Taverna, around to the default")
	T.ok(Wheel:IsOpen(), "the wheel stays open")
	T.eq(Wheel.frame.presetText:GetText(), NS:L("wheel_preset_default"), "and names the new preset")
	Wheel:Release()
	T.eq(EMOTES_DONE[#EMOTES_DONE], "DANCE", "the slice of the preset now shown")
	FINISH_ANIMATIONS()
	Clear(SENT)
	AzerothUnspoken_EmoteWheelNext()
	T.eq(Emotes:Active(), "Battaglia", "closed: the next preset")
	T.ok(T.sentContains(NS:L("wheel_preset_now", "Battaglia")), "and the chat says which")
	-- deleting
	T.ok(not Emotes:DeletePreset("default"), "the default preset is never deleted")
	T.ok(Emotes:DeletePreset("Battaglia"), "another is")
	T.eq(Emotes:Active(), "default", "the wheel goes back to the default")
	for i = 1, 20 do Emotes:SavePreset("P" .. i) end
	T.eq(#Emotes:Presets(), Emotes.MAX_SETS, "at most ten presets")
	T.eq(select(1, Emotes:SavePreset("One more")), "full", "the eleventh is refused")
	T.eq(#Config:Validate(NS.db), 0, "every preset valid")
	-- one preset left: no name above the wheel
	Reset()
	Wheel:Press()
	T.ok(not Wheel.frame.preset:IsShown(), "a single preset: no name above the wheel")
	Reset()
end)

T.run("presets in the Settings: shown, the next, a new one by name, deleted in two clicks", function()
	Reset()
	NS.OpenSettings("wheel")
	local row = NS.SettingsFrame:Row("opt_wheel_preset")
	T.eq(row.select:GetText(), NS:L("wheel_preset_default"), "the preset shown")
	NS.SettingsFrame:Row("opt_wheel_preset_new").box:TypeEnter("Taverna")
	T.eq(Emotes:Active(), "Taverna", "a name and Enter: a new preset, shown")
	T.eq(row.select:GetText(), "Taverna", "the row follows")
	NS.SettingsFrame:Row("opt_wheel_slot").slider:Set(1, true)
	NS.SettingsFrame:Row("opt_wheel_type").box:TypeEnter("moo")
	T.eq(Slot(1), "MOO", "the slice changes in Taverna")
	row.select:Choose("default")
	T.eq(Emotes:Active(), "default", "the other preset, in the menu")
	T.eq(Emotes:SliceToken(1), "WAVE", "with its own emotes")
	row.select:Choose("Taverna")
	local del = NS.SettingsFrame:Row("opt_wheel_preset_delete")
	del.button:Click()
	T.ok(Emotes:Presets()[2] == "Taverna", "the first click deletes nothing")
	T.eq(del.button:GetText(), NS:L("opt_wheel_preset_delete_arm", "Taverna"), "it asks for a second one")
	del.button:Click()
	T.eq(#Emotes:Presets(), 1, "the second click deletes it")
	Clear(SENT)
	del.button:Click()
	T.ok(T.sentContains(NS:L("wheel_preset_keep")), "the default preset is kept, and the chat says so")
	Reset()
end)

T.run("/au wheel: the state, set, reset, list, bind and unbind", function()
	Reset()
	local function Cmd(s) Clear(SENT); SlashCmdList.AZEROTHUNSPOKEN("wheel " .. s) end
	Cmd("")
	T.ok(T.sentContains(NS:L("wheel_status_unbound", "")), "no key yet")
	Cmd("set 3 /lol")
	T.eq(Slot(3), "LAUGH", "a command sets a slice")
	T.ok(T.sentContains(NS:L("wheel_set_done", 3, Emotes:Label("LAUGH"))), "and says so")
	Cmd("set 3 farts")
	T.eq(Slot(3), "LAUGH", "an unknown emote changes nothing")
	T.ok(T.sentContains(NS:L("wheel_unknown", "farts")), "and says so")
	Cmd("set 13 dance")
	T.ok(T.sentContains(NS:L("wheel_set_usage")), "slice 13 does not exist")
	Cmd("reset")
	T.eq(Slot(3), "LAUGH", "reset asks first (#369)")
	Cmd("reset")
	T.eq(Slot(3), "BOW", "reset")
	Cmd("list")
	T.ok(T.sentContains(NS:L("wheel_list_client", 15)), "the client's list")
	Clear(SENT); SlashCmdList.AZEROTHUNSPOKEN("emotes")
	T.ok(T.sentContains(NS:L("wheel_list_client", 15)) and T.sentContains("forthealliance"), "/au emotes prints it too")
	Cmd("bind")
	T.eq(BINDINGS.BUTTON3, "AZEROTHUNSPOKEN_WHEEL", "bind")
	Cmd("")
	T.ok(T.sentContains(NS:L("wheel_status_bound", "BUTTON3")), "the key is named")
	Cmd("unbind")
	T.eq(BINDINGS.BUTTON3, nil, "unbind")
	Cmd("save Taverna")
	T.ok(Emotes:Active() == "Taverna" and T.sentContains(NS:L("wheel_preset_saved", "Taverna")), "save <name>")
	Cmd("use default")
	T.eq(Emotes:Active(), "default", "use <name>")
	Cmd("use " .. NS:L("wheel_preset_default"))
	T.eq(Emotes:Active(), "default", "the default preset by its word too")
	Cmd("next")
	T.eq(Emotes:Active(), "Taverna", "next")
	Cmd("presets")
	T.ok(T.sentContains(NS:L("wheel_presets", NS:L("wheel_preset_default") .. ", > Taverna")), "presets: the active one marked")
	Cmd("use nowhere")
	T.ok(T.sentContains(NS:L("wheel_preset_unknown", "nowhere")), "an unknown preset")
	Cmd("delete default")
	T.ok(T.sentContains(NS:L("wheel_preset_keep")), "the default preset is kept")
	Cmd("delete taverna")
	T.eq(#Emotes:Presets(), 2, "delete asks first (#369)")
	Cmd("delete taverna")
	T.ok(#Emotes:Presets() == 1 and T.sentContains(NS:L("wheel_preset_deleted", "Taverna")), "delete <name>")
	Reset()
end)
