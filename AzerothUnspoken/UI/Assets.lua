-- Assets: the one table of every texture and font file of the addon (docs/specs/ui-style.md, FDCP §3, §4, §7). Lua 5.1.
-- Tests/check_media.py checks that every path below exists in Media/ and that every file of Media/ is listed here.
-- The shapes are white: the theme tints them (UI/Theme.lua, step UI-2). `slice` is the 9-slice margin in texels. The two
-- logos are full colour and are never tinted.
local ADDON_NAME, NS = ...
NS = NS or {}

local Assets = {}
NS.Assets = Assets

local MEDIA = "Interface\\AddOns\\" .. ADDON_NAME .. "\\Media\\"
Assets.MEDIA = MEDIA

Assets.textures = {
	-- the shape scale (spec section 6.3): 18 and 20 draw the full shape of a 36- and 40-point control
	rr_fill_4  = { path = MEDIA .. "rr_fill_4.tga",  w = 64,  h = 64,  slice = 4 },
	rr_fill_8  = { path = MEDIA .. "rr_fill_8.tga",  w = 64,  h = 64,  slice = 8 },
	rr_fill_12 = { path = MEDIA .. "rr_fill_12.tga", w = 64,  h = 64,  slice = 12 },
	rr_fill_16 = { path = MEDIA .. "rr_fill_16.tga", w = 64,  h = 64,  slice = 16 },
	rr_fill_18 = { path = MEDIA .. "rr_fill_18.tga", w = 64,  h = 64,  slice = 18 },
	rr_fill_20 = { path = MEDIA .. "rr_fill_20.tga", w = 64,  h = 64,  slice = 20 },
	rr_fill_28 = { path = MEDIA .. "rr_fill_28.tga", w = 64,  h = 64,  slice = 28 },
	rr_ring_4  = { path = MEDIA .. "rr_ring_4.tga",  w = 64,  h = 64,  slice = 4 },
	rr_ring_8  = { path = MEDIA .. "rr_ring_8.tga",  w = 64,  h = 64,  slice = 8 },
	rr_ring_12 = { path = MEDIA .. "rr_ring_12.tga", w = 64,  h = 64,  slice = 12 },
	rr_ring_16 = { path = MEDIA .. "rr_ring_16.tga", w = 64,  h = 64,  slice = 16 },
	rr_ring_18 = { path = MEDIA .. "rr_ring_18.tga", w = 64,  h = 64,  slice = 18 },
	rr_ring_20 = { path = MEDIA .. "rr_ring_20.tga", w = 64,  h = 64,  slice = 20 },
	rr_ring_28 = { path = MEDIA .. "rr_ring_28.tga", w = 64,  h = 64,  slice = 28 },
	-- rings of 2 points: the focus of a field, a highlight
	rr_ring2_4 = { path = MEDIA .. "rr_ring2_4.tga", w = 64,  h = 64,  slice = 4 },
	rr_ring2_16 = { path = MEDIA .. "rr_ring2_16.tga", w = 64,  h = 64,  slice = 16 },
	shadow     = { path = MEDIA .. "shadow.tga",     w = 128, h = 128, slice = 48 },
	glow_s     = { path = MEDIA .. "glow_s.tga",     w = 128, h = 128, slice = 48 },
	glow_l     = { path = MEDIA .. "glow_l.tga",     w = 128, h = 128, slice = 56 },
	pill       = { path = MEDIA .. "pill.tga",       w = 64,  h = 32,  slice = 16 },
	-- the glossy pill: its shaded fill, the gloss of the top half, its 1 px edge. Copied from Azeroth Accord, which copied
	-- them from Azeroth Guild Finder (same owner, GPL-3.0; docs/third-party.md)
	pill_fill  = { path = MEDIA .. "pill_fill.tga",  w = 64,  h = 64 },
	pill_gloss = { path = MEDIA .. "pill_gloss.tga", w = 64,  h = 64 },
	pill_rim   = { path = MEDIA .. "pill_rim.tga",   w = 64,  h = 64 },
	circle     = { path = MEDIA .. "circle.tga",     w = 64,  h = 64 },
	blob_radial = { path = MEDIA .. "blob_radial.tga", w = 128, h = 128 },
	-- the emote wheel (ADR 0059): a large disc and its 2 px ring, so the edge stays sharp at the wheel's size
	disc_256   = { path = MEDIA .. "disc_256.tga",   w = 256, h = 256 },
	ring_256   = { path = MEDIA .. "ring_256.tga",   w = 256, h = 256 },
	icons      = { path = MEDIA .. "icons.tga",      w = 256, h = 256, cell = 16 },
	-- the filled icons of the narrator's voices, Google's Material Symbols Rounded (tools/make_voice_icons.py, Apache 2.0)
	voices     = { path = MEDIA .. "voices.tga",     w = 256, h = 128, cell = 48 },
	-- the addon's own logo (assets/logo-source.webp), cut round, full colour
	logo_256   = { path = MEDIA .. "logo_256.tga",   w = 256, h = 256 },
	logo_64    = { path = MEDIA .. "logo_64.tga",    w = 64,  h = 64 },
	-- the NEBULA community logo (assets/nebula/): the dark-theme art for Nebula, the light-theme art for Aurora; full colour,
	-- never tinted, used with its owner's permission (docs/third-party.md); shown on Settings > Info
	nebula_dark_256  = { path = MEDIA .. "nebula_dark_256.tga",  w = 256, h = 256 },
	nebula_light_256 = { path = MEDIA .. "nebula_light_256.tga", w = 256, h = 256 },
}

-- Cells of the icon sheet, in the order of tools/make_media.py (16 per row).
-- 49 icons (docs/third-party.md): FDCP's 40, then heart, quill, chat, scroll (UI-1), then hand, note, smile, train (the
-- emote wheel, ADR 0059), drawn for this addon; then share (the Bard's Share button, ADR 0060), Google's Material Symbols.
Assets.icons = { "chevron", "check", "cross", "dashed", "skull", "shield", "heal", "sword", "star", "gear", "arrow_up",
	"arrow_down", "lock", "eye", "dot", "plus",
	"info", "warn", "search", "filter", "copy", "trash", "edit", "calendar", "clock", "user", "users", "crown",
	"coin", "refresh", "download", "upload",
	"bell", "flag", "minus", "gem", "bag", "book", "link", "arrow_left",
	"heart", "quill", "chat", "scroll", "hand", "note", "smile", "train",
	"share" }

-- Fonts. Orbitron ships whole (it declares a Reserved Font Name): it is used for the title only, in capitals, and has
-- no middle dot or arrow. `fallback` is the game font used when SetFont fails or the user chose the game fonts.
local FONTS = MEDIA .. "Fonts\\"
Assets.fonts = {
	display      = { path = FONTS .. "Orbitron-Bold.ttf",        fallback = "FRIZQT" },
	text         = { path = FONTS .. "Outfit-Regular.ttf",       fallback = "STANDARD" },
	textMedium   = { path = FONTS .. "Outfit-Medium.ttf",        fallback = "STANDARD" },
	textSemiBold = { path = FONTS .. "Outfit-SemiBold.ttf",      fallback = "STANDARD" },
	mono         = { path = FONTS .. "JetBrainsMono-Regular.ttf", fallback = "STANDARD" },
	monoMedium   = { path = FONTS .. "JetBrainsMono-Medium.ttf", fallback = "STANDARD" },
}

-- Every file path of the table, for the offline check and the probes.
function Assets.AllPaths()
	local out = {}
	for _, t in pairs(Assets.textures) do out[#out + 1] = t.path end
	for _, f in pairs(Assets.fonts) do out[#out + 1] = f.path end
	table.sort(out)
	return out
end

-- Texture coordinates of an icon of the sheet: left, right, top, bottom.
function Assets.IconCoords(name)
	for i, n in ipairs(Assets.icons) do
		if n == name then
			local sheet = Assets.textures.icons
			local per = sheet.w / sheet.cell
			local col, row = (i - 1) % per, math.floor((i - 1) / per)
			local s = sheet.cell / sheet.w
			return col * s, (col + 1) * s, row * s, (row + 1) * s
		end
	end
end

-- An icon of the sheet inside a text (the client's |T...|t escape), `size` points high and tinted r, g, b (0-1).
function Assets.IconText(name, size, r, g, b)
	local left, right, top, bottom = Assets.IconCoords(name)
	if not left then return "" end
	local sheet = Assets.textures.icons
	local function byte(v) return math.floor(v * 255 + 0.5) end
	return ("|T%s:%d:%d:0:0:%d:%d:%d:%d:%d:%d:%d:%d:%d|t"):format(sheet.path, size, size, sheet.w, sheet.h, left * sheet.w,
		right * sheet.w, top * sheet.h, bottom * sheet.h, byte(r), byte(g), byte(b))
end

-- The cells of voices.tga, 5 per row, in the order of tools/make_voice_icons.py.
Assets.voices = { "narrator", "inner", "character", "npc", "bard", "romance" }

-- Texture coordinates of the icon of a voice: left, right, top, bottom (the narrator's for an unknown voice).
function Assets.VoiceCoords(voice)
	local cell = 1
	for i, v in ipairs(Assets.voices) do if v == voice then cell = i end end
	local sheet = Assets.textures.voices
	local per = math.floor(sheet.w / sheet.cell)
	local col, row = (cell - 1) % per, math.floor((cell - 1) / per)
	local sx, sy = sheet.cell / sheet.w, sheet.cell / sheet.h
	return col * sx, (col + 1) * sx, row * sy, (row + 1) * sy
end
