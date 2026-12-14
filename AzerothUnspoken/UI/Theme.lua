-- Theme: the tokens of docs/specs/ui-style.md in three themes (Nebula, Aurora, Accord), the colour-vision palettes, the
-- registry of tinted regions, font objects and type roles, the Px() and Line() helpers and the 9-slice shapes (UI-ECO step
-- UI-2, ADR 0058; UI-AC1, ADR 0064). Lua 5.1; UI only, no game data.
-- Adapted from Azeroth Accord (`AzerothAccord/UI/Theme.lua`), same owner, GPL-3.0 (ADR 0064), which adapted it from Finland
-- Dragon Credit Points: the token names and values are Accord's, plus this addon's six voices.
-- * Every texture is white; a region that shows a token registers itself (Theme.Tint / Fill / Text / Call ...) and
--   Theme.Apply recolours all of them without /reload. The registry has weak keys: a region that is gone costs nothing
--   (the functions given to Theme.Call must not capture the region they are registered for: they receive it as argument).
-- * A font that fails to load falls back to the game's font; the setting "font: game" forces the fallback.
-- * The five personal settings (Core/Config.lua, account): ui.theme, ui.vision, ui.neon, ui.animations, ui.fontSource.
-- Nothing here has run in the game client: SetFont with the bundled fonts, the 9-slice shapes, the ADD glows and the
-- gradients are predictions until the owner tries them.
local ADDON_NAME, NS = ...
NS = NS or {}

local Theme = NS.RegisterModule and NS:RegisterModule("theme") or {}
NS.Theme = Theme

local Assets = NS.Assets
local Compat = NS.Compat

-- --- tokens ------------------------------------------------------------------------------------------------------------

local function hex(s)
	return { tonumber(s:sub(2, 3), 16) / 255, tonumber(s:sub(4, 5), 16) / 255, tonumber(s:sub(6, 7), 16) / 255, 1 }
end
local function rgba(r, g, b, a) return { r / 255, g / 255, b / 255, a } end

-- Token names, in the order of the spec's table (section 5.1). Every theme defines every one of them (the tests check the
-- parity). They are Azeroth Accord's, without the tokens of the views this addon does not have (quests, recipes, notices,
-- graph). The last six are this addon's only addition (UI-4, spec section 2.3; the Bard since ADR 0060, romance since ADR
-- 0061): one colour per voice of the narrator, chosen to differ in lightness as well as in hue and to keep 4.5:1 on the
-- narrator's surface (Tests/TestLayout.lua). tools/mockup_lib.py has the same list (Tests/check_mockups.py).
Theme.TOKENS = { "bg", "surface-1", "surface-2", "surface-3", "raised", "border-subtle", "border", "border-strong",
	-- the outline of a control (a field, a chip, a button, a switch that is off): 3:1 on bg and surface-1..3, WCAG 1.4.11
	"outline",
	-- an active form control (a switch that is on, a selected chip or segment, a slider, the focused field): a teal that is
	-- no class colour of the game, 4.5:1 on every surface; what lies on it is surface-1
	"control-active",
	"text-1", "text-2", "text-3", "on-accent", "accent", "accent-hover", "accent-text", "accent-2", "neon", "neon-core",
	"ok", "warn", "err", "highlight", "scrim", "grad-1", "grad-2", "grad-3", "grad-4",
	-- the colour roles of Material 3 (spec section 6.1)
	"secondary-container", "on-secondary-container", "inverse-surface", "inverse-on-surface", "on-error",
	"voice-narrator", "voice-inner", "voice-character", "voice-npc", "voice-bard", "voice-romance" }
Theme.VOICE_TOKENS = { narrator = "voice-narrator", inner = "voice-inner", character = "voice-character", npc = "voice-npc",
	bard = "voice-bard", romance = "voice-romance" }

Theme.themes = {
	nebula = {
		name = "Nebula", dark = true,
		bg = hex("#0B0612"), ["surface-1"] = hex("#110A1A"), ["surface-2"] = hex("#170F22"), ["surface-3"] = hex("#1E142C"),
		raised = hex("#2A1D3B"),
		outline = hex("#6D637D"), ["control-active"] = hex("#2EC4A6"),
		["border-subtle"] = rgba(243, 238, 247, .08), border = rgba(243, 238, 247, .14), ["border-strong"] = rgba(243, 238, 247, .26),
		["text-1"] = hex("#F3EEF7"), ["text-2"] = hex("#C3B8D1"), ["text-3"] = hex("#9A8FAB"),
		["on-accent"] = hex("#1A0710"), accent = hex("#FC7E46"), ["accent-hover"] = hex("#FDA877"), ["accent-text"] = hex("#FC8C46"),
		["accent-2"] = hex("#EE4662"), neon = hex("#C45BC4"), ["neon-core"] = hex("#9A2A9A"),
		ok = hex("#46C28F"), warn = hex("#F2B33D"), err = hex("#FF6369"),
		highlight = rgba(255, 255, 255, .06), scrim = rgba(5, 2, 10, .72),
		["grad-1"] = hex("#FC8C46"), ["grad-2"] = hex("#EE4662"), ["grad-3"] = hex("#9A2A9A"), ["grad-4"] = hex("#702AA8"),
		["secondary-container"] = hex("#3B2A52"), ["on-secondary-container"] = hex("#EBDDF8"),
		["inverse-surface"] = hex("#E9E2F0"), ["inverse-on-surface"] = hex("#251B30"), ["on-error"] = hex("#3D0509"),
			-- the voices (light on the dark surface; Character and NPC differ in lightness 1.9:1, for a protanope)
			["voice-narrator"] = hex("#C4B0FF"), ["voice-inner"] = hex("#7FD4FF"), ["voice-character"] = hex("#FFE08A"), ["voice-npc"] = hex("#5BBF66"),
			-- ADR 0060: the Bard, a rose apart from the narrator's violet and the inner voice's cyan
			["voice-bard"] = hex("#FF8FB8"),
			-- ADR 0061: active romance, a coral apart from the Bard's rose in hue and from the NPC's green in lightness
			["voice-romance"] = hex("#FF7F6E"),
	},
	aurora = {
		name = "Aurora", dark = false,
		bg = hex("#F5F8FA"), ["surface-1"] = hex("#FFFFFF"), ["surface-2"] = hex("#EAF0F4"), ["surface-3"] = hex("#E1E9EF"),
		raised = hex("#FFFFFF"),
		outline = hex("#748493"), ["control-active"] = hex("#00695F"),
		["border-subtle"] = rgba(11, 27, 43, .07), border = rgba(11, 27, 43, .13), ["border-strong"] = rgba(11, 27, 43, .24),
		["text-1"] = hex("#0B1B2B"), ["text-2"] = hex("#3C4E60"), ["text-3"] = hex("#526476"),
		["on-accent"] = hex("#FFFFFF"), accent = hex("#0054B6"), ["accent-hover"] = hex("#003F8A"), ["accent-text"] = hex("#0054B6"),
		["accent-2"] = hex("#00766C"), neon = hex("#008F84"), ["neon-core"] = hex("#009A9A"),   -- the site's #00A89A darkened to 3:1 on the light surface
		ok = hex("#176A46"), warn = hex("#835300"), err = hex("#B02329"),   -- darker than FDCP's: 4.5:1 as a badge (Accord)
		highlight = rgba(255, 255, 255, .6), scrim = rgba(11, 27, 43, .45),
		["grad-1"] = hex("#0054B6"), ["grad-2"] = hex("#007EA8"), ["grad-3"] = hex("#00A89A"), ["grad-4"] = hex("#70C446"),
		["secondary-container"] = hex("#C8DAF0"), ["on-secondary-container"] = hex("#0A2A4F"),
		["inverse-surface"] = hex("#24303D"), ["inverse-on-surface"] = hex("#EEF3F7"), ["on-error"] = hex("#FFFFFF"),
			-- the voices (dark on the light surface; Character and NPC differ in lightness 1.9:1, for a protanope)
			["voice-narrator"] = hex("#4B2BB3"), ["voice-inner"] = hex("#005F8F"), ["voice-character"] = hex("#935E00"), ["voice-npc"] = hex("#0E5A28"),
			-- ADR 0060: the Bard, a wine red apart from the narrator's indigo and the inner voice's blue
			["voice-bard"] = hex("#9C1F5E"),
			-- ADR 0061: active romance, a brick red apart from the Bard's wine red
			["voice-romance"] = hex("#A3301F"),
	},
	-- the palette of Accord's logo: dark teal, gold and mint (ADR 0064)
	accord = {
		name = "Accord", dark = true,
		bg = hex("#04171A"), ["surface-1"] = hex("#0A2327"), ["surface-2"] = hex("#102E31"), ["surface-3"] = hex("#16393B"),
		raised = hex("#1D4546"),
		outline = hex("#65867F"), ["control-active"] = hex("#3DD9BA"),
		["border-subtle"] = rgba(232, 243, 236, .08), border = rgba(232, 243, 236, .14), ["border-strong"] = rgba(232, 243, 236, .26),
		["text-1"] = hex("#E8F3EC"), ["text-2"] = hex("#BFD6CB"), ["text-3"] = hex("#8FB0A3"),
		["on-accent"] = hex("#261C00"), accent = hex("#D9B54E"), ["accent-hover"] = hex("#E8CB72"), ["accent-text"] = hex("#D9B54E"),
		["accent-2"] = hex("#4FBF8E"), neon = hex("#7DE8B5"), ["neon-core"] = hex("#3FB07F"),
		ok = hex("#5CCB8D"), warn = hex("#F2B33D"), err = hex("#FF877C"),
		highlight = rgba(255, 255, 255, .06), scrim = rgba(1, 10, 12, .72),
		["grad-1"] = hex("#D9B54E"), ["grad-2"] = hex("#9FE3A8"), ["grad-3"] = hex("#4FBF8E"), ["grad-4"] = hex("#1F7A64"),
		["secondary-container"] = hex("#3D4426"), ["on-secondary-container"] = hex("#F1E7BE"),
		["inverse-surface"] = hex("#DDEBE3"), ["inverse-on-surface"] = hex("#10292A"), ["on-error"] = hex("#3D0702"),
			-- the voices: Nebula's values, both themes being dark (spec section 5.1)
			["voice-narrator"] = hex("#C4B0FF"), ["voice-inner"] = hex("#7FD4FF"), ["voice-character"] = hex("#FFE08A"), ["voice-npc"] = hex("#5BBF66"),
			["voice-bard"] = hex("#FF8FB8"), ["voice-romance"] = hex("#FF7F6E"),
	},
}

-- --- colour vision (docs/specs/ui-style.md section 8) ---------------------------------------------------------------------

-- A setting apart from the theme, saved per account (ui.vision): "normal" leaves every colour as the theme has it; "rg"
-- (red-green: deuteranopia, protanopia) and "by" (blue-yellow: tritanopia) replace only the tokens that carry a meaning, in
-- every theme. Accord's palettes, chosen there with a Machado 2009 simulation; tools/check_colour_vision.py keeps them
-- apart for the deficiency, Tests/TestTheme.lua keeps their WCAG contrast.
Theme.VISIONS = { "normal", "rg", "by" }   -- the same ids as Config.VISIONS (a test compares them)
Theme.VISION_DEFAULT = "normal"
Theme.VISION_TOKENS = { "ok", "warn", "err" }   -- the tokens a mode may replace; nothing else ever changes

local function visionSet(ok, warn, err) return { ok = hex(ok), warn = hex(warn), err = hex(err) } end

-- theme -> mode -> token -> colour. tools/check_colour_vision.py reads these lines: keep one visionSet per line.
Theme.vision = {
	nebula = {
		rg = visionSet("#268AF5", "#FBC837", "#CA765F"),
		by = visionSet("#19EBBF", "#FAA7DE", "#FE431E"),
	},
	aurora = {
		rg = visionSet("#065BB5", "#7D4D05", "#845144"),
		by = visionSet("#146350", "#9F0F80", "#B12307"),
	},
	accord = {
		rg = visionSet("#6DACFE", "#FBC837", "#DF9885"),
		by = visionSet("#19EBBF", "#F77FD9", "#FF8773"),
	},
}

Theme.ORDER = { "nebula", "aurora", "accord" }   -- the same ids as Config.THEMES (a test compares them)
Theme.DEFAULT = "nebula"

function Theme.Has(id) return Theme.themes[id] ~= nil end
function Theme.List() return Theme.ORDER end
function Theme.Name(id) return Theme.themes[id] and Theme.themes[id].name or id end

local current = Theme.DEFAULT
function Theme.Current() return current end
function Theme.IsDark() return Theme.themes[current].dark end

local vision = Theme.VISION_DEFAULT
function Theme.HasVision(id) return id == "normal" or (id ~= nil and Theme.vision[Theme.DEFAULT][id] ~= nil) end
-- The colour-vision mode in use; VisionOn() is true for a deficiency mode (red-green or blue-yellow), never for normal.
function Theme.Vision() return vision end
function Theme.VisionOn() return vision ~= Theme.VISION_DEFAULT end

-- The colour of a token in the current theme (or `themeId`) and colour-vision mode (or `visionId`): r, g, b, a. An unknown
-- token is magenta, so a typo shows.
function Theme.Color(token, themeId, visionId)
	local id = Theme.themes[themeId or current] and (themeId or current) or Theme.DEFAULT
	local override = Theme.vision[id] and Theme.vision[id][visionId or vision]
	local c = (override and override[token]) or Theme.themes[id][token]
	if not c then return 1, 0, 1, 1 end
	return c[1], c[2], c[3], c[4]
end

-- The opacities of the state layers (spec section 6.2): a layer in the colour of the element's content over the container,
-- one at a time. Disabled shows no layer: the container at 12 % of text-1 and the content at 55 % of its opacity. Material
-- 3 and Accord have 38 % there, which falls to 2.2:1 in Aurora; 55 % keeps 3:1 in the three themes (#501, ADR 0058: the
-- stricter rule wins).
Theme.STATE = { hover = 0.08, focus = 0.10, pressed = 0.10, dragged = 0.16, disabledContent = 0.55, disabledContainer = 0.12 }

-- --- contrast (WCAG 2.1) -----------------------------------------------------------------------------------------------

local function channel(v)
	if v <= 0.03928 then return v / 12.92 end
	return ((v + 0.055) / 1.055) ^ 2.4
end

-- Relative luminance of an opaque colour {r, g, b} (0-1).
function Theme.Luminance(c)
	return 0.2126 * channel(c[1]) + 0.7152 * channel(c[2]) + 0.0722 * channel(c[3])
end

-- A colour with alpha laid over an opaque one: {r, g, b, 1}.
function Theme.Over(fg, bg)
	local a = fg[4] or 1
	return { fg[1] * a + bg[1] * (1 - a), fg[2] * a + bg[2] * (1 - a), fg[3] * a + bg[3] * (1 - a), 1 }
end

-- The contrast ratio of two opaque colours, 1 to 21.
function Theme.Contrast(a, b)
	local la, lb = Theme.Luminance(a), Theme.Luminance(b)
	if la < lb then la, lb = lb, la end
	return (la + 0.05) / (lb + 0.05)
end

-- --- the registry of tinted regions -----------------------------------------------------------------------------------

local function report(what, err)
	if NS.Diagnostics and NS.Diagnostics.Error then NS.Diagnostics:Error("theme", what .. ": " .. tostring(err):sub(1, 80)) end
end

-- region -> list of { kind, token, ... }. Weak keys: a destroyed or collected region drops out by itself.
local registry = setmetatable({}, { __mode = "k" })

-- Text in the colour of a class stays legible: the class colour is used only when it keeps 4.5:1 on the lightest surface of the
-- dark theme (`raised`); otherwise, and always in the light theme, the text is `text-1` (the square next to it carries the colour).
local CLASS_MIN_CONTRAST = 4.5

local function classColour(classFile)
	local r, g, b
	if Compat and Compat.ClassColor then r, g, b = Compat:ClassColor(classFile) end
	if not r then return nil end
	if not Theme.IsDark() then return nil end
	local rr, gg, bb = Theme.Color("raised")
	if Theme.Contrast({ r, g, b, 1 }, { rr, gg, bb, 1 }) < CLASS_MIN_CONTRAST then return nil end
	return r, g, b
end

-- The colour of a class for a coloured mark (a square, a bar): the class colour whatever the theme, or nil when the client does not say.
function Theme.ClassColor(classFile)
	if not (Compat and Compat.ClassColor) then return nil end
	return Compat:ClassColor(classFile)
end

-- The texts on a selected row (secondary-container): the colours of a state and the metadata would not read there, so they
-- give way to on-secondary-container until the row is no longer selected (Accord, its issue #495).
local onSelection = setmetatable({}, { __mode = "k" })
local GIVES_WAY = { ["text-1"] = true, ["text-2"] = true, ["text-3"] = true, ["accent-text"] = true, ok = true, warn = true, err = true }

local function applyOne(region, entry)
	local kind = entry.kind
	if kind == "vertex" then
		local r, g, b, a = Theme.Color(entry.token)
		region:SetVertexColor(r, g, b, (a or 1) * (entry.alpha or 1))
	elseif kind == "ink" then
		local r, g, b = Theme.Color(entry.token)
		region:SetVertexColor(r, g, b, region:GetAlpha() or 1)   -- the opacity stays the one of the state shown
	elseif kind == "color" then
		local r, g, b, a = Theme.Color(entry.token)
		region:SetColorTexture(r, g, b, (a or 1) * (entry.alpha or 1))
	elseif kind == "text" then
		local r, g, b, a = Theme.Color(onSelection[region] and GIVES_WAY[entry.token] and "on-secondary-container" or entry.token)
		region:SetTextColor(r, g, b, a or 1)
	elseif kind == "rgb" then
		region:SetTextColor(entry.r, entry.g, entry.b, 1)   -- a colour of the game (item quality), not of a theme
	elseif kind == "class" then
		local r, g, b = classColour(entry.class)
		if r then
			region:SetTextColor(r, g, b, 1)
		else
			local tr, tg, tb, ta = Theme.Color("text-1")
			region:SetTextColor(tr, tg, tb, ta or 1)
		end
	elseif kind == "fn" then
		entry.fn(region, current)
	end
end

-- The colour of a text is one thing: a token ("text"), a class colour ("class") or a game colour ("rgb"); setting one
-- replaces the others, so a pooled row that is filled again never keeps the colour of its previous data.
local TEXT_COLOUR = { text = true, class = true, rgb = true }
-- A texture shows one vertex colour: "vertex" (Tint) and "ink" (Ink) replace each other.
local VERTEX_COLOUR = { vertex = true, ink = true }

-- applies one entry; a failing one is reported to the diagnostics and never stops the caller
local function applySafely(region, entry)
	local ok, err = pcall(applyOne, region, entry)
	if not ok then report("apply", err) end
end

local function add(region, entry)
	local list = registry[region]
	if not list then list = {}; registry[region] = list end
	-- one entry per kind: registering again replaces the token (a button that changes style)
	for i, e in ipairs(list) do
		if e.kind ~= "fn" and (e.kind == entry.kind or (TEXT_COLOUR[e.kind] and TEXT_COLOUR[entry.kind])
			or (VERTEX_COLOUR[e.kind] and VERTEX_COLOUR[entry.kind])) then
			list[i] = entry; applySafely(region, entry); return region
		end
	end
	list[#list + 1] = entry
	applySafely(region, entry)
	return region
end

-- A white texture shows `token` through SetVertexColor; `alpha` multiplies the token's own alpha.
function Theme.Tint(region, token, alpha) return add(region, { kind = "vertex", token = token, alpha = alpha }) end
-- A white texture whose opacity somebody else sets (a state layer) shows `token` and keeps that opacity, here and on Apply:
-- in the game SetVertexColor's alpha and SetAlpha are one value, so Tint would make an invisible layer opaque.
function Theme.Ink(region, token) return add(region, { kind = "ink", token = token }) end
-- A solid-colour texture (SetColorTexture) in `token`.
function Theme.Fill(region, token, alpha) return add(region, { kind = "color", token = token, alpha = alpha }) end
-- A FontString (or font object) coloured with `token`.
-- A text coloured by the theme is marked (`auThemed`), so UI/Widgets.lua W.Adopt leaves it as it is.
function Theme.Text(region, token) region.auThemed = true; return add(region, { kind = "text", token = token }) end
-- A FontString in a colour of the game (r, g, b in 0..1): the item quality. It survives Apply.
function Theme.TextRGB(region, r, g, b) region.auThemed = true; return add(region, { kind = "rgb", r = r, g = g, b = b }) end
-- A player's name: the class colour (read from the client, never written here) on the dark theme when it stays legible,
-- `text-1` otherwise.
function Theme.ClassText(region, classFile) region.auThemed = true; return add(region, { kind = "class", class = classFile }) end
-- Tells the texts of `frame` and of its children that they lie on a selected row, or no longer do. A text keeps its token:
-- Theme.Text while the row is selected still shows the selection's colour, and the token comes back with the row.
function Theme.OnSelection(frame, selected)
	selected = selected and true or nil
	for _, region in ipairs({ frame:GetRegions() }) do
		if onSelection[region] ~= selected then
			onSelection[region] = selected
			for _, entry in ipairs(registry[region] or {}) do
				if entry.kind == "text" then applySafely(region, entry) end
			end
		end
	end
	for _, child in ipairs({ frame:GetChildren() }) do Theme.OnSelection(child, selected) end
end
-- A free function fn(region, themeId) that sets whatever a token cannot (a gradient, a blend mode); runs now and on Apply.
function Theme.Call(region, fn) return add(region, { kind = "fn", fn = fn }) end

function Theme.Count()
	local n = 0
	for _ in pairs(registry) do n = n + 1 end
	return n
end

-- --- the personal settings ---------------------------------------------------------------------------------------------

local function setting(path, default)
	local cfg = NS.Config
	local v = cfg and cfg.Get and cfg:Get(path)
	if v == nil then return default end
	return v
end

-- "Neon effects" (glows and shadows), on by default; a client without a database yet answers the default.
function Theme.NeonOn() return setting("ui.neon", true) ~= false end
-- "Animations", on by default: the one switch of every motion of the addon, the narrator's included. A player who had turned
-- the narrator's fades off (ui.narrator.reduceMotion, #177) was moved to ui.animations = false once, by Config:Load; the old
-- key is no longer read.
function Theme.AnimationsOn()
	return setting("ui.animations", true) ~= false
end
function Theme.FontSource()
	local v = setting("ui.fontSource", "addon")
	return v == "game" and "game" or "addon"
end

-- A soft glow of Media/glow_s or glow_l behind `parent`, white and tinted with `token`. The dark theme adds it to the picture
-- (blend mode ADD, the site's neon); the light theme draws it as an ordinary soft shadow. Its strength is `alpha` alone: in the
-- game SetAlpha and the alpha of SetVertexColor are one value, so a SetAlpha here would undo it (Accord). It is hidden with
-- "neon: off". opts: layer, alpha. Returns the texture; the caller anchors it. One neon element per view (spec §3).
function Theme.Glow(parent, key, token, opts)
	opts = opts or {}
	local tex = Theme.Slice(parent, key, token, opts.layer or "BACKGROUND", opts.alpha or 0.4)   -- no token: the caller tints it
	tex._glow = true
	Theme.Call(tex, function(region, id)
		local dark = Theme.themes[id].dark
		if region.SetBlendMode then region:SetBlendMode(dark and "ADD" or "BLEND") end
		region:SetShown(Theme.NeonOn() and region._want ~= false)
		region._additive = dark
	end)
	return tex
end

-- Shows or hides a glow on purpose (the one neon element of a view): it still disappears with "neon: off".
function Theme.GlowShow(tex, shown)
	tex._want = shown and true or false
	tex:SetShown(tex._want and Theme.NeonOn())
end

-- A text glow for the one display title of a view: a coloured shadow of the font, dark theme and neon on only.
function Theme.TextGlow(fs, token)
	Theme.Call(fs, function(region, id)
		local on = Theme.themes[id].dark and Theme.NeonOn()
		local r, g, b = Theme.Color(token or "accent", id)
		if region.SetShadowColor then region:SetShadowColor(r, g, b, on and 0.55 or 0) end
		if region.SetShadowOffset then region:SetShadowOffset(0, on and -1 or 0) end
		region._glowing = on
	end)
end

-- A colour given to SetGradient: an object of the game when it has CreateColor, a table with the same fields otherwise.
local function gradientColor(token, id)
	local r, g, b, a = Theme.Color(token, id)
	local create = Compat and Compat.Resolve("CreateColor")
	if type(create) == "function" then return create(r, g, b, a) end
	return { r = r, g = g, b = b, a = a }
end

-- A gradient of two tokens on a white texture (the game's SetGradient has two colours: spec §5), recoloured by Apply.
function Theme.Gradient(region, fromToken, toToken, orientation)
	Theme.Call(region, function(r, id)
		if r.SetGradient then r:SetGradient(orientation or "HORIZONTAL", gradientColor(fromToken, id), gradientColor(toToken, id)) end
	end)
	return region
end

-- --- applying and switching the theme --------------------------------------------------------------------------------

local listeners = {}

-- fn(themeId) runs after every Apply; a failing listener is reported and does not stop the others.
function Theme.OnChange(fn)
	listeners[#listeners + 1] = fn
end

-- Recolours every registered region (and the glows and shadows, which follow the neon setting); with an id it switches the
-- theme first. Returns true when the theme exists.
function Theme.Apply(id)
	if id ~= nil then
		if not Theme.themes[id] then return false end
		current = id
	end
	for region, list in pairs(registry) do
		for _, entry in ipairs(list) do
			applySafely(region, entry)
		end
	end
	for _, fn in ipairs(listeners) do
		local ok, err = pcall(fn, current)
		if not ok then report("listener", err) end
	end
	return true
end

-- Reads the saved theme and colour vision (account settings) and applies them; called at start and when the settings change.
function Theme.Load()
	local id = setting("ui.theme", Theme.DEFAULT)
	if not Theme.themes[id] then id = Theme.DEFAULT end
	local v = setting("ui.vision", Theme.VISION_DEFAULT)
	vision = Theme.HasVision(v) and v or Theme.VISION_DEFAULT
	return Theme.Apply(id)
end

-- Switches the colour-vision mode and repaints at once (no /reload): the listeners of OnChange redraw the cues written in
-- their texts. It only applies; Config:Set("ui.vision", id) saves it and comes here. Returns true when the mode exists.
function Theme.ApplyVision(id)
	if not Theme.HasVision(id) then return false end
	vision = id
	return Theme.Apply()
end

-- --- the second cue: never colour alone (spec section 8) -------------------------------------------------------------------

-- The shape of a state: a check, a triangle, a cross.
Theme.CUE_ICONS = { ok = "check", warn = "warning", err = "close" }

-- The second cue of a colour that carries a meaning, as a text to put before it: "" in the normal mode and for a token
-- without a meaning; in a deficiency mode the state's icon in its colour. `size` in points (default 12).
function Theme.Cue(token, size)
	local icon = Theme.VisionOn() and Theme.CUE_ICONS[token]
	if not icon then return "" end
	local r, g, b = Theme.Color(token)
	return Assets.IconText(icon, size or 12, r, g, b)
end

-- `text` with its cue before it; with no cue (the normal mode) `text` exactly as it was.
function Theme.WithCue(token, text, size)
	local cue = Theme.Cue(token, size)
	if cue == "" then return text end
	return cue .. " " .. tostring(text)
end

-- Saves and applies a theme. Returns ok, and false when the theme does not exist or the setting cannot be written.
function Theme.Set(id)
	if not Theme.themes[id] then return false end
	local cfg = NS.Config
	if cfg and NS.db then
		return cfg:Set("ui.theme", id) and true or false   -- Set tells the listeners, and the one below applies it
	end
	Theme.Apply(id)   -- no database yet (the first frames of a load): only the session changes
	return true
end

-- --- Px and snapping ---------------------------------------------------------------------------------------------------

-- One physical pixel in UI units of `frame` (UIParent by default): lines of 1 px stay sharp at any UI scale.
function Theme.PixelSize(frame)
	frame = frame or UIParent
	local scale = frame and frame.GetEffectiveScale and frame:GetEffectiveScale() or 1
	if type(scale) ~= "number" or scale <= 0 then scale = 1 end
	local physical = Compat and Compat.PhysicalScreenHeight and Compat:PhysicalScreenHeight() or nil
	return (768 / (physical or 768)) / scale
end

function Theme.Px(n, frame) return (n or 1) * Theme.PixelSize(frame) end

-- The horizontal lines (texture -> true, weak keys). A line is one physical pixel high at any scale: it is measured when it
-- is made and again by RefreshLines (#470).
local lines = setmetatable({}, { __mode = "k" })
local function measure(line)
	line:SetHeight(Theme.Px(1, line.GetParent and line:GetParent() or nil))
end

-- Makes `texture` a horizontal line one physical pixel high and keeps it so. The caller anchors it left and right.
function Theme.Line(texture)
	lines[texture] = true
	Theme.Crisp(texture)
	measure(texture)
	return texture
end

-- `points` as a whole number of physical pixels (at least one) at the effective scale of `frame`, in its units.
function Theme.LineWidth(points, frame)
	local pixel = Theme.PixelSize(frame)
	return math.max(1, math.floor((points or 1) / pixel + 0.5)) * pixel
end

local outlines = setmetatable({}, { __mode = "k" })
-- A new UI scale, window scale or resolution: every line and outline measures its pixels again. Never called per frame.
function Theme.RefreshLines()
	for line in pairs(lines) do measure(line) end
	for o in pairs(outlines) do o:Layout() end
end

-- Turns off the engine's pixel snapping for a texture (thin lines at fractional scales); each call is guarded.
function Theme.Crisp(texture)
	if texture.SetSnapToPixelGrid then texture:SetSnapToPixelGrid(false) end
	if texture.SetTexelSnappingBias then texture:SetTexelSnappingBias(0) end
	return texture
end

-- --- fonts -------------------------------------------------------------------------------------------------------------

-- Font objects: id -> { key of Assets.fonts, size }. Names are AzerothUnspokenFont<Id>. No text under 12 units (the UI review, #182).
Theme.fontSpecs = {
	Display = { "display", 22 }, DisplaySmall = { "display", 15 },
	TitleLarge = { "textSemiBold", 18 }, H1 = { "textSemiBold", 16 }, H2 = { "textSemiBold", 14 },
	BodyLarge = { "text", 14 }, Body = { "text", 13 }, BodyMedium = { "textMedium", 13 }, Small = { "text", 12 },
	Eyebrow = { "textMedium", 12 }, Th = { "textSemiBold", 12 }, Tab = { "textMedium", 14 }, Button = { "textMedium", 13 },
	Mono = { "mono", 13 }, MonoMedium = { "monoMedium", 13 }, MonoSmall = { "mono", 12 },
}

-- The Material 3 type roles (spec section 6.4) and the font object each one uses. Accord's, with this addon's floor of 12
-- points (ADR 0058) where Accord has 10 or 11. Theme.Font and Theme.NewText take a role name as well as a font id.
Theme.TYPE_ROLES = {
	["headline-small"] = "Display",   -- 22: the title of the main window
	["title-large"] = "TitleLarge",   -- 18: dialogs, the name of a destination
	["title-medium"] = "H1",          -- 16: card titles
	["title-small"] = "H2",           -- 14: section titles (a tab's label uses Tab, the same size)
	["body-large"] = "BodyLarge",     -- 14: long text (a story, a song, the guide)
	["body-medium"] = "Body",         -- 13: text and table cells
	["body-small"] = "Small",         -- 12: help, notes, tooltips
	["label-large"] = "Button",       -- 13: buttons, chips
	["label-medium"] = "Eyebrow",     -- 12: column headers, eyebrows
	["label-small"] = "Th",           -- 12: badges, small labels
}
-- The font id of a role or of an id ("title-large" -> "TitleLarge", "Body" -> "Body").
function Theme.FontId(idOrRole) return Theme.TYPE_ROLES[idOrRole] or idOrRole end
Theme.fontStatus = {}   -- id -> "addon" | "game"
Theme.fontObjects = {}  -- id -> font object

-- UI-AC3 (#503): the text of the main window has a size of its own (ui.textSize): a second set of font objects, made as they are
-- needed, for every text under a frame marked `auTextScope = true`. The narrator box and the NPC dialogue have theirs in points.
Theme.TEXT_SIZES = { normal = 1, large = 1.15, larger = 1.3 }
Theme.windowFonts = {}  -- id -> font object of the main window

local function setFont(obj, path, size)
	local ok, result = pcall(obj.SetFont, obj, path, size, "")
	return ok and result ~= false
end

-- Builds or refreshes every font object. `source` is "addon" (the files of Media/Fonts) or "game"; a file that does not
-- load falls back to the game font for that object. Returns the number of objects that use the game font.
function Theme.SetupFonts(source)
	source = source or Theme.FontSource()
	local fallbacks = 0
	for id, spec in pairs(Theme.fontSpecs) do
		local asset = Assets.fonts[spec[1]]
		local obj = Theme.fontObjects[id]
		if not obj then
			obj = Compat and Compat.CreateFont and Compat:CreateFont("AzerothUnspokenFont" .. id) or nil
			Theme.fontObjects[id] = obj or nil
		end
		if obj then
			local window = Theme.windowFonts[id]
			if window then Theme.SizeWindowFont(id, window, source) end
			local addon = false
			if source ~= "game" and Compat:FontLoads(asset.path, spec[2]) ~= false then
				addon = setFont(obj, asset.path, spec[2])
			end
			if not addon then
				setFont(obj, Compat:GameFontPath(asset.fallback), spec[2])
				Theme.fontStatus[id] = "game"
				fallbacks = fallbacks + 1
			else
				Theme.fontStatus[id] = "addon"
			end
		end
	end
	return fallbacks
end

function Theme.Font(id) return Theme.fontObjects[Theme.FontId(id)] or Theme.fontObjects.Body end

-- How much larger than usual the text of the main window is (1, 1.15 or 1.3).
function Theme.TextScale() return Theme.TEXT_SIZES[setting("ui.textSize", "normal")] or 1 end

-- Whether `frame` is in the main window, whose text follows ui.textSize: the nearest frame around it that says so decides.
function Theme.InTextScope(frame)
	local guard = 0
	while type(frame) == "table" and guard < 40 do
		if frame.auTextScope ~= nil then return frame.auTextScope == true end
		frame = frame.GetParent and frame:GetParent() or nil
		guard = guard + 1
	end
	return false
end

-- The factor of the text of `frame`: 1 outside the main window.
function Theme.TextScaleOf(frame) return Theme.InTextScope(frame) and Theme.TextScale() or 1 end

function Theme.SizeWindowFont(id, obj, source)
	local spec = Theme.fontSpecs[id]
	local asset, size = Assets.fonts[spec[1]], math.floor(spec[2] * Theme.TextScale() + 0.5)
	if (source or Theme.FontSource()) ~= "game" and Compat:FontLoads(asset.path, spec[2]) ~= false and setFont(obj, asset.path, size) then return end
	setFont(obj, Compat:GameFontPath(asset.fallback), size)
end

-- The font object of `id` for a text of `frame`: the main window's own set, or the common one.
function Theme.FontFor(frame, id)
	id = Theme.FontId(id)
	if not Theme.fontObjects[id] or not Theme.InTextScope(frame) then return Theme.Font(id) end
	local obj = Theme.windowFonts[id]
	if not obj then
		obj = Compat:CreateFont("AzerothUnspokenWindowFont" .. id)
		if not obj then return Theme.Font(id) end
		Theme.windowFonts[id] = obj
		Theme.SizeWindowFont(id, obj)
	end
	return obj
end
-- The typeface file a font object uses now (the addon's, or the game's after a fallback or by choice): for a text that has a
-- size of its own (the narrator's) and must still follow the font setting (#470). nil before the fonts are built.
function Theme.FontPath(id)
	local obj = Theme.Font(id)
	local path = obj and obj.GetFont and obj:GetFont()
	return type(path) == "string" and path or nil
end
function Theme.FontName(id) return "AzerothUnspokenFont" .. id end

-- A FontString of `parent` in font `id` (or a type role) and colour `token` (registered).
function Theme.NewText(parent, id, token, layer)
	local fs = parent:CreateFontString(nil, layer or "OVERLAY")
	-- UI-3: a client without CreateFont still gets a font on every text (a FontString with no font cannot show one)
	id = Theme.FontId(id)
	if Theme.fontObjects[id] then fs:SetFontObject(Theme.FontFor(parent, id)) else fs:SetFontObject("GameFontHighlight") end
	Theme.Text(fs, token or "text-1")
	return fs
end

-- --- shapes: 9-slice fills, rings, shadows and glows --------------------------------------------------------------------

local SLICE_STRETCHED = (Enum and Enum.UITextureSliceMode and Enum.UITextureSliceMode.Stretched) or 0

-- A 9-slice texture of the Media sheet `key` on `parent`: white, tinted with `token`.
function Theme.Slice(parent, key, token, layer, alpha)
	local a = Assets.textures[key]
	local tex = parent:CreateTexture(nil, layer or "BACKGROUND")
	tex:SetTexture(a.path)
	if a.slice and tex.SetTextureSliceMargins then
		tex:SetTextureSliceMargins(a.slice, a.slice, a.slice, a.slice)
		if tex.SetTextureSliceMode then tex:SetTextureSliceMode(SLICE_STRETCHED) end
	end
	Theme.Crisp(tex)
	tex._asset = key
	if token then Theme.Tint(tex, token, alpha) end
	return tex
end

-- --- flat boxes and outlines (spec section 6.3) -------------------------------------------------------------------------

-- A form control (a field, a Select, a menu, a check) is a flat box: a plain square fill and four solid edges of whole
-- physical pixels, never a 9-slice ring: a soft ring of 1 point falls between two pixels at a fractional scale, one side sharp
-- and another half gone. Accord found it on the real client (its issue #436, 2026-12-02).
local WHITE = "Interface\\Buttons\\WHITE8X8"   -- a white square of the game, tinted like the addon's own textures

-- The opacities of control-active as a wash under a text: the chosen row of a menu, the selected text of a field.
Theme.CONTROL_ROW_ALPHA, Theme.CONTROL_SELECTION_ALPHA = 0.24, 0.40

-- A plain square texture in `token`.
function Theme.Flat(parent, token, layer, alpha, sub)
	local tex = parent:CreateTexture(nil, layer or "BACKGROUND", nil, sub)
	tex:SetTexture(WHITE)
	tex._asset = "flat"
	if token then Theme.Tint(tex, token, alpha) end
	return tex
end

local EDGES = { "top", "bottom", "left", "right" }
-- The methods of an outline: it is placed and shown like the one texture it replaces.
local Outline = {}
function Outline:Layout()
	local t = Theme.LineWidth(self.points, self.box)
	if t == self.thickness then return end
	self.thickness = t
	local box, top, bottom, left, right = self.box, self.top, self.bottom, self.left, self.right
	for _, name in ipairs(EDGES) do self[name]:ClearAllPoints() end
	top:SetPoint("TOPLEFT", box, "TOPLEFT", 0, 0)
	top:SetPoint("TOPRIGHT", box, "TOPRIGHT", 0, 0)
	top:SetHeight(t)
	bottom:SetPoint("BOTTOMLEFT", box, "BOTTOMLEFT", 0, 0)
	bottom:SetPoint("BOTTOMRIGHT", box, "BOTTOMRIGHT", 0, 0)
	bottom:SetHeight(t)
	-- the sides stop short of the two lines: a translucent token is never drawn twice at a corner
	left:SetPoint("TOPLEFT", box, "TOPLEFT", 0, -t)
	left:SetPoint("BOTTOMLEFT", box, "BOTTOMLEFT", 0, t)
	left:SetWidth(t)
	right:SetPoint("TOPRIGHT", box, "TOPRIGHT", 0, -t)
	right:SetPoint("BOTTOMRIGHT", box, "BOTTOMRIGHT", 0, t)
	right:SetWidth(t)
end
function Outline:SetVertexColor(r, g, b, a)
	self.vertex = { r, g, b, a or 1 }
	for _, name in ipairs(EDGES) do self[name]:SetVertexColor(r, g, b, a or 1) end
end
function Outline:GetVertexColor()
	local v = self.vertex or { 1, 1, 1, 1 }
	return v[1], v[2], v[3], v[4]
end
function Outline:SetShown(shown)
	self.shown = shown and true or false
	for _, name in ipairs(EDGES) do self[name]:SetShown(self.shown) end
end
function Outline:Show() self:SetShown(true) end
function Outline:Hide() self:SetShown(false) end
function Outline:IsShown() return self.shown end
function Outline:SetAllPoints(region) self.box:SetAllPoints(region) end
function Outline:SetPoint(...) self.box:SetPoint(...) end
function Outline:ClearAllPoints() self.box:ClearAllPoints() end
function Outline:SetSize(w, h) self.box:SetSize(w, h) end

-- A flat outline of `points` (1 by default) in `token` on `parent`: four solid textures on `layer` ("BORDER"), each a whole
-- number of physical pixels, so that the four sides are the same at any scale. The caller places it like a texture. It
-- measures again when it is shown, resized, or Theme.RefreshLines runs. opts: points, layer, alpha, sub.
function Theme.Outline(parent, token, opts)
	opts = opts or {}
	local o = { points = opts.points or 1, shown = true, _asset = "outline" }
	for name, fn in pairs(Outline) do o[name] = fn end
	o.box = CreateFrame("Frame", nil, parent)   -- carries the geometry and tells when to measure; it draws nothing
	for _, name in ipairs(EDGES) do
		local tex = parent:CreateTexture(nil, opts.layer or "BORDER", nil, opts.sub)
		tex:SetTexture(WHITE)
		o[name] = Theme.Crisp(tex)
	end
	o.box:SetScript("OnShow", function() o:Layout() end)
	o.box:SetScript("OnSizeChanged", function() o:Layout() end)
	o:Layout()
	outlines[o] = true
	if token then Theme.Tint(o, token, opts.alpha) end
	return o
end

-- The selected text of an edit box in control-active; a client without SetHighlightColor keeps its own.
function Theme.Highlight(edit)
	if not edit.SetHighlightColor then return end
	Theme.Call(edit, function(region, id)
		local r, g, b = Theme.Color("control-active", id)
		region:SetHighlightColor(r, g, b, Theme.CONTROL_SELECTION_ALPHA)
	end)
end

local RADII = { [4] = true, [8] = true, [12] = true, [16] = true, [18] = true, [20] = true, [28] = true }

-- The Material 3 shape scale (spec section 6.3): shape name -> radius in points. "none" is a plain square texture, "full"
-- the pill. 18 and 20 are not in the scale: they draw the full shape of a control 36 and 40 points high.
Theme.SHAPES = { none = 0, ["extra-small"] = 4, small = 8, medium = 12, large = 16, ["extra-large"] = 28, full = "full" }

-- The Media key of a shape: Theme.ShapeSlice("large") -> "rr_fill_16", Theme.ShapeSlice("small", "ring") -> "rr_ring_8".
-- `shape` is a name of Theme.SHAPES or a radius; kind is "fill" (default) or "ring". "full" is the pill for a fill and has
-- no ring (nil); "none" and an unknown shape have no slice (nil: the caller uses a plain texture).
function Theme.ShapeSlice(shape, kind)
	local r = Theme.SHAPES[shape] or shape
	kind = kind == "ring" and "ring" or "fill"
	if r == "full" then return kind == "fill" and "pill" or nil end
	if not RADII[r] then return nil end
	return "rr_" .. kind .. "_" .. r
end

-- Fill + 1 px ring (+ optional shadow and highlight line) behind `frame`: returns the table of the regions. opts: radius
-- (4|8|12|16|18|20|28, or the name of a shape), fill token, border token, shadow (bool), shadowAlpha, highlight (bool).
function Theme.Panel(frame, opts)
	opts = opts or {}
	local r = Theme.SHAPES[opts.radius] or opts.radius
	r = RADII[r] and r or 12
	local p = {}
	if opts.shadow then
		p.shadow = Theme.Slice(frame, "shadow", "scrim", "BACKGROUND", opts.shadowAlpha or 0.6)
		p.shadow:SetPoint("TOPLEFT", frame, "TOPLEFT", -24, 16)
		p.shadow:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 24, -32)
		Theme.Call(p.shadow, function(region) region:SetShown(Theme.NeonOn()) end)   -- "neon: off" is flat
	end
	if opts.fill ~= false then
		p.fill = Theme.Slice(frame, "rr_fill_" .. r, opts.fill or "surface-1", "BACKGROUND")
		p.fill:SetAllPoints(frame)
	end
	if opts.border ~= false then
		p.ring = Theme.Slice(frame, "rr_ring_" .. r, opts.border or "border", "BORDER")
		p.ring:SetAllPoints(frame)
	end
	if opts.highlight then
		-- "on the dark the depth comes from the light": a 1 px line of `highlight` along the top edge, inside the corners
		p.highlight = frame:CreateTexture(nil, "BORDER", nil, 1)
		Theme.Fill(p.highlight, "highlight")
		p.highlight:SetPoint("TOPLEFT", frame, "TOPLEFT", r, -1)
		p.highlight:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -r, -1)
		Theme.Line(p.highlight)
	end
	return p
end

-- --- start and follow the settings ---------------------------------------------------------------------------------

-- Config:Set("ui.theme" | "ui.vision" | "ui.neon" | "ui.fontSource", ...) and Config:Changed() (a profile reset) reach here: the theme is
-- applied again (this also redraws the glows, shadows and text glows, which read the neon setting) and the fonts are rebuilt.
if NS.Config and NS.Config.OnChange then
	NS.Config:OnChange(function(path)
		if path == nil or path == "ui.theme" or path == "ui.vision" or path == "ui.neon" then Theme.Load() end
		if path == nil or path == "ui.fontSource" or path == "ui.textSize" then Theme.SetupFonts() end
	end)
end

-- The saved settings exist once Config:Load has run: fonts first, then the theme.
function Theme:OnInit()
	Theme.SetupFonts()
	Theme.Load()
	if CreateFrame and not Theme.scaleWatch then
		local watch = CreateFrame("Frame")
		Compat:RegisterEvent(watch, "UI_SCALE_CHANGED")
		Compat:RegisterEvent(watch, "DISPLAY_SIZE_CHANGED")
		watch:SetScript("OnEvent", function() Theme.RefreshLines() end)
		Theme.scaleWatch = watch
	end
end

-- What the client answered about the things the look depends on (a probe for /au debug later, spec §7). Nothing here is a verdict:
-- the owner reads the lines in game.
function Theme.Probes()
	local res = {}
	local probe = Theme.probeFrame
	if not probe and CreateFrame then
		probe = CreateFrame("Frame")
		Theme.probeFrame = probe
		probe:Hide()
	end
	local tex = probe and probe:CreateTexture(nil, "BACKGROUND")
	res.slicing = tex ~= nil and tex.SetTextureSliceMargins ~= nil
	res.addBlend = tex ~= nil and tex.SetBlendMode ~= nil
	res.gradient = tex ~= nil and tex.SetGradient ~= nil
	res.animations = probe ~= nil and probe.CreateAnimationGroup ~= nil
	res.pixel = Theme.PixelSize()
	res.scale = UIParent and UIParent:GetEffectiveScale() or 1
	local game = 0
	for _, status in pairs(Theme.fontStatus) do
		if status == "game" then game = game + 1 end
	end
	res.fontsOnGame = game
	return res
end
