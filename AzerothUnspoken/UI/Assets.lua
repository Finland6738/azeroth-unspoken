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
	-- the ends of a segmented button: half of this ring on each side (a 9-slice corner is drawn squarer by the client: Accord #440)
	circle_ring_32 = { path = MEDIA .. "circle_ring_32.tga", w = 64, h = 64 },
	blob_radial = { path = MEDIA .. "blob_radial.tga", w = 128, h = 128 },
	-- the emote wheel (ADR 0059): a large disc and its 2 px ring, so the edge stays sharp at the wheel's size
	disc_256   = { path = MEDIA .. "disc_256.tga",   w = 256, h = 256 },
	ring_256   = { path = MEDIA .. "ring_256.tga",   w = 256, h = 256 },
	-- one slice of a wheel of that many, centred at the top: the wheel turns the one it needs (the others are never loaded)
	wedge_4    = { path = MEDIA .. "wedge_4.tga", w = 256, h = 256 },
	wedge_5    = { path = MEDIA .. "wedge_5.tga", w = 256, h = 256 },
	wedge_6    = { path = MEDIA .. "wedge_6.tga", w = 256, h = 256 },
	wedge_7    = { path = MEDIA .. "wedge_7.tga", w = 256, h = 256 },
	wedge_8    = { path = MEDIA .. "wedge_8.tga", w = 256, h = 256 },
	wedge_9    = { path = MEDIA .. "wedge_9.tga", w = 256, h = 256 },
	wedge_10   = { path = MEDIA .. "wedge_10.tga", w = 256, h = 256 },
	wedge_11   = { path = MEDIA .. "wedge_11.tga", w = 256, h = 256 },
	wedge_12   = { path = MEDIA .. "wedge_12.tga", w = 256, h = 256 },
	-- every icon of the interface: Google's Material Symbols Rounded, Apache License 2.0 (tools/make_icons.py;
	-- docs/specs/ui-icons.md says what each one means). 48-pixel cells, 10 per row, the outlined ones first
	symbols    = { path = MEDIA .. "symbols.tga",    w = 512, h = 512, cell = 48 },
	-- the addon's own logo (assets/logo-source.webp), cut round, full colour
	logo_256   = { path = MEDIA .. "logo_256.tga",   w = 256, h = 256 },
	logo_64    = { path = MEDIA .. "logo_64.tga",    w = 64,  h = 64 },
	-- the NEBULA community logo (assets/nebula/): the dark-theme art for Nebula, the light-theme art for Aurora; full colour,
	-- never tinted, used with its owner's permission (docs/third-party.md); shown on Settings > Info
	nebula_dark_256  = { path = MEDIA .. "nebula_dark_256.tga",  w = 256, h = 256 },
	nebula_light_256 = { path = MEDIA .. "nebula_light_256.tga", w = 256, h = 256 },
}

-- The cells of symbols.tga, in the order of tools/make_icons.py (Tests/check_media.py compares the lists): the outlined
-- glyphs, then the ones that are also drawn filled (what marks an active state: the chosen tab, the voice on screen).
Assets.glyphs = {
	"chevron_right", "check", "close", "south_east", "arrow_upward", "arrow_downward", "arrow_back", "add", "remove",
	"search", "info", "warning", "error", "check_circle", "help", "lock", "history_edu", "handshake", "psychology",
	"settings", "history", "location_on", "flag", "schedule", "auto_stories", "queue_music", "list", "person_search",
	"tune", "palette", "chat", "record_voice_over", "mood", "favorite", "extension", "privacy_tip", "school", "push_pin",
	"delete", "delete_sweep", "file_export", "edit", "person_add", "person_off", "restart_alt", "refresh", "keyboard",
	"content_copy", "share", "star", "ink_pen", "pause", "play_arrow", "visibility_off", "menu_book", "visibility",
	"person", "forum", "music_note", "waving_hand", "train", "swords", "shield", "skull", "crown", "notifications",
	"shopping_bag", "fiber_manual_record", "format_size", "speed", "badge", "library_books" }
Assets.filled = {
	"history_edu", "handshake", "psychology", "settings", "info", "history", "location_on", "flag", "schedule",
	"auto_stories", "queue_music", "list", "person_search", "tune", "palette", "chat", "record_voice_over", "mood",
	"favorite", "extension", "privacy_tip", "push_pin", "star", "menu_book", "visibility", "person", "forum", "music_note" }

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

local cellOf, filledOf = {}, {}
for i, name in ipairs(Assets.glyphs) do cellOf[name] = i end
for i, name in ipairs(Assets.filled) do filledOf[name] = #Assets.glyphs + i end

---Texture coordinates of an icon of the atlas: left, right, top, bottom; nil for a name it does not have. `filled` takes
---the filled glyph when there is one, the outlined one otherwise.
---@param name string a Material Symbols name
---@param filled? boolean
---@return number? left
---@return number? right
---@return number? top
---@return number? bottom
function Assets.IconCoords(name, filled)
	local cell = (filled and filledOf[name]) or cellOf[name]
	if not cell then return nil end
	local sheet = Assets.textures.symbols
	local per = math.floor(sheet.w / sheet.cell)
	local col, row = (cell - 1) % per, math.floor((cell - 1) / per)
	local sx, sy = sheet.cell / sheet.w, sheet.cell / sheet.h
	return col * sx, (col + 1) * sx, row * sy, (row + 1) * sy
end

---Puts an icon of the atlas on a texture (a name the atlas does not have: the `info` icon, so that the mistake shows).
---@param texture table
---@param name string
---@param filled? boolean
function Assets.SetIcon(texture, name, filled)
	if not cellOf[name] then name = "info" end
	texture:SetTexture(Assets.textures.symbols.path)
	texture:SetTexCoord(Assets.IconCoords(name, filled))
end

---An icon of the atlas inside a text (the client's |T...|t escape), `size` points high and tinted r, g, b (0-1).
---@param name string
---@param size number
---@param r number
---@param g number
---@param b number
---@param filled? boolean
---@return string
function Assets.IconText(name, size, r, g, b, filled)
	local left, right, top, bottom = Assets.IconCoords(name, filled)
	if not left then return "" end
	local sheet = Assets.textures.symbols
	local function byte(v) return math.floor(v * 255 + 0.5) end
	return ("|T%s:%d:%d:0:0:%d:%d:%d:%d:%d:%d:%d:%d:%d|t"):format(sheet.path, size, size, sheet.w, sheet.h, left * sheet.w,
		right * sheet.w, top * sheet.h, bottom * sheet.h, byte(r), byte(g), byte(b))
end

-- The icon of each voice of the narrator, always filled (owner, 2026-12-14; ui-style section 9.3).
Assets.VOICE_ICONS = { narrator = "menu_book", inner = "visibility", character = "person", npc = "forum",
	bard = "music_note", romance = "favorite" }

---Texture coordinates of the icon of a voice (the narrator's for an unknown voice).
---@param voice string
---@return number? left
---@return number? right
---@return number? top
---@return number? bottom
function Assets.VoiceCoords(voice)
	return Assets.IconCoords(Assets.VOICE_ICONS[voice] or Assets.VOICE_ICONS.narrator, true)
end
