-- Azeroth Unspoken: narratore privato (GDD §12.2, "Narrator Overlay").
-- Riquadro discreto e non bloccante: solo l'intestazione e i pulsanti ricevono il mouse, il testo
-- lascia passare i clic. Si sposta trascinando l'intestazione. Durata, opacità e dimensione del testo
-- sono regolabili. Tiene una cronologia recente (solo in memoria, mai salvata).
-- Le proposte per la chat compaiono qui, con la barra: canale, Scarta, Un'altra, Modifica, Nella chat, Invia.
-- One source of truth (#176): while the Gateway holds a proposal, the box shows it. Other lines go to the history at
-- once and to the box after the proposal is sent, discarded or expired.
-- The look (#186, UI-ECO UI-4): the NEBULA look of UI/Theme.lua and the widgets of UI/Widgets: a rounded Panel surface in
-- the `bg` token whose opacity is the player's setting (the text is never faded), a voice accent bar, a voice label and
-- text in the voice's colour token, another typeface for the inner voice, icon buttons of 32 units, a menu for the channel,
-- one filled button in the proposal bar and a ThinBar for the time. Colours are tokens (Theme.TOKENS, voice-*): a change of
-- theme or of colour vision recolours the box at once. Everything drawn straight on the translucent surface (texts, buttons,
-- icons, the voice's bar and time line) takes its colour through Narrator:Ink, which replaces one that would not
-- read over the world (#499), and every voice has its own icon before its name (#500). Motion comes from NS.Motion and stops with the setting "Animations".
-- UI-AC4: the name of the voice, the icons, the buttons and the editor follow the size of the text (#503); the bar takes a second row when
-- its words do not fit one (#468); the box is never over the game's own menu, popups or map (#375).
-- Long private reading (#126, D20): a text with line breaks (a verse, a song, a tale) keeps them (#117), appears one line
-- at a time (the time to read the line before, and a short pause) and scrolls with the mouse wheel inside a box of at
-- most MAX_LINES lines. The history keeps the line breaks too.
-- The Bard (ADR 0060): a song, a verse or a tale (NS.Bard:Claims) is shown in the Bard's look: rec.voice = "bard", the
-- label "Bard", the token voice-bard, the note icon before the label, and a Share bar (the channel menu, Share or "Next
-- verse", Stop). The record keeps its speaker: the Gateway's privacy guard reads it. While a share runs, the box stays
-- and other lines wait in the history, as behind a proposal.
local ADDON, NS = ...
local W = NS.Widgets
local Theme, Motion = NS.Theme, NS.Motion
---@class AUNarratorEntry
---@field time string
---@field speaker string
---@field text string
---@field sentTo? string
---@field notice? boolean a story notice (#177)
local Narrator = NS:RegisterModule("narrator")
NS.Narrator = Narrator

local WIDTH = 440
local DEFAULT_POS = { "BOTTOM", "BOTTOM", 0, 240 }
local GRACE = 1.5             -- once the mouse leaves, the box stays at least this long (#21)
local HELD_MAX = 3            -- #176: lines held back while a proposal waits (the most recent ones)
local HELD_MAX_AGE = 120      -- a held line older than this stays only in the history
local MIN_BACKGROUND = 0.55   -- #173: the box is never thinner than this (Narrator:Floor() raises it where the theme's text needs it)
local ACCENT = 3              -- #186: the bar in the voice colour along the left edge
local PAD = 14                -- text margin from the left edge (after the accent bar) and from the right edge
local RADIUS = 12             -- the Panel's corner (FDCP: the window shape is 12)
local MIN_CONTRAST = 4.5      -- UI review and ADR 0058: body text over the box
local MARK_CONTRAST = 3       -- a mark that is not text: the voice's bar, its icon, the time line, the edge of a button
local ICON_GAP = 2            -- between the icon buttons of the header: each has 4 units of its own around the icon
local BAR_RIGHT, BAR_BOTTOM = 8, 8   -- the room at the right of the bar with the buttons and under it
local BAR_ROOM = WIDTH - PAD - BAR_RIGHT
local HISTORY_LINES = 8       -- the history is as tall as eight lines of the narrator text (#182)
local MAX_LINES = 12          -- #126: the text box grows up to this many lines, then the text scrolls
local VERSE_PAUSE = 0.8       -- #126: seconds between a line read and the next one appearing
local HISTORY_INDENT = "    " -- #117: the lines after the first of an entry in the history
-- UI-AC1: the mark of the voice (ui.narrator.voiceMark). Every one has the voice's icon (#500); `label` and `text` are where the
-- name and the text start, `icon` the size of the icon, `tile` the side of the square, `band` the width of the band, `least`
-- the least height of the header and the text together, so that the text box is never shorter than the mark
-- (`k`: how much larger than usual the name is, so that the mark beside it grows with it, #503)
local MARKS = {
	bar = function(k) local icon = math.floor(16 * k) return { label = PAD + icon + 4, text = PAD, icon = icon, least = 0 } end,
	small = function(k)
		local tile = math.floor(24 * k)
		return { label = 10 + tile + 10, text = PAD, icon = math.floor(16 * k), tile = tile, x = 10, header = tile + 12, least = 0 }
	end,
	large = function() return { label = 64, text = 64, icon = 24, tile = 40, x = 12, y = 10, least = 60 } end,
	band = function() return { label = 66, text = 66, icon = 28, band = 52, least = 60 } end,
}
local INNER_FONT = "Fonts\\ARIALN.TTF"   -- #186: the inner voice in another typeface, a cue that needs no colour

-- the colour of each voice (GDD §5.3) is a theme token: Theme.VOICE_TOKENS (voice-narrator, voice-inner, voice-character,
-- voice-npc), a pair per theme that differs in lightness too and keeps 4.5:1 on the box (Tests/TestLayout.lua). The rest
-- of the header label and the times in the history are text-2.
local VOICE_TOKEN = NS.Theme.VOICE_TOKENS
local MUTED = "text-2"
-- the colours to try, in order, where a token does not read over the box; text-1 comes last (the floor guarantees it)
local FALLBACK = { ["text-3"] = { "text-2" }, ["accent-text"] = { "text-2" }, ["accent-hover"] = { "text-2" }, outline = { "text-3", "text-2" } }
-- a translucent box lets the world through: the contrast is worked out over the brightest and the darkest world there is
local SCENES = { { 1, 1, 1, 1 }, { 0, 0, 0, 1 } }   -- colour-ok: the brightest and the darkest world, for the contrast only
local CHANNEL_NAME = {
	SAY = "/s", EMOTE = "/e", YELL = "/y", PARTY = "/p", RAID = "/raid", GUILD = "/g", INSTANCE_CHAT = "/i",
}

---@class AUNarrator
---@field history AUNarratorEntry[]
---@field current? AUPhraseRecord
---@field proposal? AUProposal the proposal the box shows: always the Gateway's pending one, or nil
---@field held { rec: AUPhraseRecord, at: number }[] lines waiting for the proposal to be resolved (#176)
---@field historyFrame? table
Narrator.history = {}     -- { time, speaker, text, sentTo }, la più recente per ultima
Narrator.current = nil    -- { speaker, display, proposal, sentTo, notice }
Narrator.held = {}
local frame

local function Cfg() return NS.db.ui.narrator end

-- #503: every size of the box comes from the size of its text: the name of the voice, the words of the buttons, the icons (24 in a button
-- of 32 until the text is larger) and the height of a control
local function LabelSize() return math.max(12, Cfg().fontSize - 2) end
local function ControlSize() return math.max(12, Cfg().fontSize - 1) end
local function IconSize() return math.max(24, Cfg().fontSize + 6) end
local function ButtonSize() return IconSize() + 8 end

-- the geometry of the voice's mark chosen in the settings, at the size of the name
local marks = {}
local function Mark()
	local id, k = MARKS[Cfg().voiceMark] and Cfg().voiceMark or "bar", math.min(1.75, LabelSize() / 12)
	local key = id .. k
	marks[key] = marks[key] or MARKS[id](k)
	return marks[key]
end
-- the width of the text (and of the time line under it)
local function TextWidth() return WIDTH - Mark().text - PAD end

---@param speaker string narrator | inner | character | npc | bard
---@return string
function Narrator:VoiceLabel(speaker)
	return NS:L("voice_" .. tostring(speaker))
end

---The voice a record is shown in: the Bard's for a Bard piece (ADR 0060), else its speaker.
---@param rec { speaker: string, voice?: string }
---@return string
function Narrator.VoiceOf(rec)
	return rec.voice or rec.speaker
end
local VoiceOf = Narrator.VoiceOf

-- a word in the colour of a token, as an inline colour code (the label and the history are one FontString each); the
-- label and the history are written again when the theme changes (Narrator:ApplySettings)
local function Colored(token, text)
	return W.Hex(token) .. text .. "|r"
end

-- caratteri UTF-8, non byte: "è" conta uno
local function CharCount(text)
	local _, n = text:gsub("[^\128-\191]", "")
	return n
end

---The lines of a text (#117): one per verse, "" for the empty line between two stanzas.
---@param text? string
---@return string[]
function Narrator.Lines(text)
	local out = {}
	for line in ((text or "") .. "\n"):gmatch("([^\n]*)\n") do table.insert(out, line) end
	return out
end

---When each line of a text with line breaks appears (#126): the first at once, each next one after the time to read the
---one before at the chosen speed and VERSE_PAUSE; an empty line comes with the verse after it. nil for one line.
---@param text? string
---@return string[]? lines
---@return number[]? at seconds from the start, per line
---@return number? total the time to read every line
function Narrator:RevealTimes(text)
	if type(text) ~= "string" or not text:find("\n", 1, true) then return nil end
	local speed = Cfg().readingSpeed
	local lines, at, t = self.Lines(text), {}, 0
	for i, line in ipairs(lines) do
		at[i] = t
		if line ~= "" then t = t + CharCount(line) / speed + VERSE_PAUSE end
	end
	return lines, at, t
end

---Seconds a line stays on screen: the base duration plus the time to read it at the chosen speed (#177). A text with
---line breaks has the time of each line and the pause after it (#126).
---@param text string
---@return number seconds
function Narrator:ReadingTime(text)
	local cfg = Cfg()
	local _, _, verses = self:RevealTimes(text)
	if verses then return cfg.duration + verses end
	return cfg.duration + CharCount(text or "") / cfg.readingSpeed
end

-- #126: the height of a line of the narrator text, like the history's (#182)
local function LineHeight()
	return math.ceil(Cfg().fontSize * 1.25)
end

---The tallest the text box grows (#126): MAX_LINES lines; a longer text scrolls.
---@return number
function Narrator:MaxTextHeight()
	return MAX_LINES * LineHeight()
end

---The contrast of a token's colour over the box when its surface has opacity `alpha`, in the worse of the two worlds a
---translucent box can sit over (the brightest and the darkest: UI review, ADR 0058).
---@param token string
---@param alpha number
---@return number ratio
function Narrator.WorstContrast(token, alpha)
	local r, g, b = Theme.Color(token)
	local br, bg, bb = Theme.Color("bg")
	local worst = math.huge
	for _, scene in ipairs(SCENES) do
		worst = math.min(worst, Theme.Contrast({ r, g, b, 1 }, Theme.Over({ br, bg, bb, alpha }, scene)))
	end
	return worst
end

local floors = {}   -- theme id -> the least opacity at which text-1 keeps MIN_CONTRAST

---The least opacity of the background (#173): MIN_BACKGROUND, or more where the theme's text needs it to keep 4.5:1 over the
---world (Nebula's light text needs 0.6 over a white scene). Worked out from the tokens, once per theme.
---@return number alpha
function Narrator:Floor()
	local id = Theme.Current()
	if not floors[id] then
		local pct = math.floor(MIN_BACKGROUND * 100 + 0.5)
		while pct < 100 and Narrator.WorstContrast("text-1", pct / 100) < MIN_CONTRAST do pct = pct + 1 end
		floors[id] = pct / 100
	end
	return floors[id]
end

---The background opacity actually drawn: the setting, never under the floor (#173). The text is not faded.
---@return number alpha
function Narrator:BackgroundAlpha()
	return math.max(self:Floor(), Cfg().alpha)
end

---The history is a little more opaque than the box (#174, #182): at least 0.8.
---@return number alpha
function Narrator:HistoryAlpha()
	return math.max(self:Floor(), 0.8, Cfg().alpha)
end

-- the answers of Narrator:Ink for the current theme: minimum -> opacity -> token -> token. The label's countdown asks every
-- frame, so the contrast is worked out once per opacity
local inks, inksTheme = {}, nil

---A colour over the box: `token` where it keeps `minimum` (4.5:1, a text) at this opacity over any world, else the first of
---its fallbacks that does, at last text-1 (which the floor guarantees).
---@param token string
---@param alpha? number the surface's opacity (the box's, by default)
---@param minimum? number 3 for a mark that is not text
---@return string token
function Narrator:Ink(token, alpha, minimum)
	alpha, minimum = alpha or self:BackgroundAlpha(), minimum or MIN_CONTRAST
	if inksTheme ~= Theme.Current() then inks, inksTheme = {}, Theme.Current() end
	local byMin = inks[minimum]
	if not byMin then byMin = {}; inks[minimum] = byMin end
	local known = byMin[alpha]
	if not known then known = {}; byMin[alpha] = known end
	local ink = known[token]
	if not ink then
		ink = "text-1"
		if Narrator.WorstContrast(token, alpha) >= minimum then
			ink = token
		else
			for _, other in ipairs(FALLBACK[token] or {}) do
				if Narrator.WorstContrast(other, alpha) >= minimum then ink = other break end
			end
		end
		known[token] = ink
	end
	return ink
end

---The colours of a voice (#186, spec section 2.3): the token of its accent (bar, icon, time line) and the token of its text
---and label, each the voice's own where it reads over the box (3:1 for a mark, 4.5:1 for a text) and text-1 where not (#499).
---@param speaker string
---@param alpha? number the surface's opacity (the box's, by default)
---@return string accent token
---@return string ink token
function Narrator:VoiceColors(speaker, alpha)
	local token = VOICE_TOKEN[speaker] or "text-1"
	return self:Ink(token, alpha, MARK_CONTRAST), self:Ink(token, alpha)
end

---The font of a voice's text (#186): the inner voice in another typeface, a unit larger (its letters are narrower).
---@param speaker string
---@return string? path nil before the box is built
---@return number size
function Narrator:BodyFont(speaker)
	local size = Cfg().fontSize
	if speaker == "inner" then return INNER_FONT, size + 1 end
	return frame and frame.bodyFont, size
end

---------------------------------------------------------------------------
-- Pezzi del riquadro (#186, UI-4): the buttons and the chip on the widgets of the theme
---------------------------------------------------------------------------
-- the buttons drawn straight on the translucent surfaces: painted again when the opacity changes (#499)
local onBox = {}
local function BoxInk(token, minimum) return Narrator:Ink(token, nil, minimum) end
local function HistoryInk(token, minimum) return Narrator:Ink(token, Narrator:HistoryAlpha(), minimum) end
local function OnBox(control, ink)
	control.inkOn = ink or BoxInk
	table.insert(onBox, control)
	control:Paint()
	return control
end
-- an icon button of a header: the icon 24 in a button of 32, larger with the text (SizeIcons)
local function IconButton(parent, icon, tip, onClick, ink)
	return OnBox(W.IconButton(parent, { icon = icon, iconSize = 24, onClick = onClick, tip = tip }), ink)
end
local function SizeIcons(...)
	for _, b in ipairs({ ... }) do
		b:SetSize(ButtonSize(), ButtonSize())
		b.icon:SetSize(IconSize(), IconSize())
	end
end

-- the channel (#491): a menu that shows the slash command while it is closed and the channel's name in its list; `fill` gives it its
-- choices again when it opens (a group joined while the proposal waits)
local function ChannelSelect(parent, tip, onSelect, fill)
	local s = W.Select(parent, { fit = true, tip = function() return NS:L(tip) end, onSelect = onSelect })
	local open = s.Open
	function s:Open()
		if fill then fill() end
		open(self)
	end
	return s
end
local function ChannelChoices(list)
	local out = {}
	for i, c in ipairs(list) do out[i] = { id = c, text = NS:L("channel_" .. c), short = CHANNEL_NAME[c] or c } end
	return out
end

-- the key bound to "speak", shown on Send (#186)
local function SpeakKey()
	local key = NS.Compat.SafeCall("GetBindingKey", "AZEROTHUNSPOKEN_SPEAK")
	if type(key) ~= "string" or key == "" then return nil end
	return key
end

---------------------------------------------------------------------------
-- Cronologia
---------------------------------------------------------------------------
local function AddHistory(rec)
	local list = Narrator.history
	local entry = {
		time = date and date("%H:%M") or "", speaker = VoiceOf(rec), text = rec.display, sentTo = rec.sentTo,
		notice = rec.notice,
	}
	table.insert(list, entry)
	local max = Cfg().historySize
	while #list > max do table.remove(list, 1) end
	return entry
end

function Narrator:RefreshHistory()
	local h = self.historyFrame
	if not h or not h:IsShown() then return end
	h.title:SetText(NS:L("tip_history"))
	h.messages:Clear()
	local alpha = self:HistoryAlpha()
	local muted = W.Hex(self:Ink(MUTED, alpha))
	for _, e in ipairs(self.history) do
		local tag = e.sentTo and (" " .. muted .. "(" .. NS:L("sent_to", CHANNEL_NAME[e.sentTo] or e.sentTo) .. ")|r") or ""
		local _, ink = self:VoiceColors(e.speaker, alpha)
		local tint = W.Hex(ink)
		-- #117: a text with line breaks keeps them, one message per line, the later ones indented
		local lines = self.Lines(e.text)
		h.messages:AddMessage(("%s%s|r %s %s%s|r%s"):format(muted, e.time,
			tint .. self:VoiceLabel(e.speaker) .. "|r", tint, lines[1], tag))
		for i = 2, #lines do
			h.messages:AddMessage(("%s%s%s|r"):format(tint, HISTORY_INDENT, lines[i] ~= "" and lines[i] or " "))
		end
	end
	h.messages:ScrollToBottom()
	h.bar:Paint()
end

-- the history keeps its own saved place once dragged; until then it sits above the box and hides with it (#174)
local function OwnPlace()
	local pos = Cfg().historyPos
	return type(pos) == "table" and pos[1] ~= nil and pos[2] ~= nil and tonumber(pos[3]) ~= nil and tonumber(pos[4]) ~= nil
end

function Narrator:PlaceHistory()
	local h = self.historyFrame
	if not h then return end
	if OwnPlace() then
		W.RestorePosition(h, Cfg().historyPos, DEFAULT_POS)
	else
		h:ClearAllPoints()
		h:SetPoint("BOTTOM", frame, "TOP", 0, 4)
	end
end

function Narrator:ToggleHistory()
	if not self.historyFrame then return end
	local h = self.historyFrame
	if h:IsShown() then
		h:Hide()
	else
		self:PlaceHistory()
		h:Show()
		h:Raise()   -- over the main window, when the two overlap
		self:RefreshHistory()
	end
end

-- La proposta sostituita da "Un'altra" non è stata detta: esce dalla cronologia (tra le ultime voci: dopo di lei ci
-- possono essere le frasi trattenute mentre attendeva, #176)
---@param p AUProposal
function Narrator:ForgetProposal(p)
	for i = #self.history, math.max(1, #self.history - HELD_MAX), -1 do
		local e = self.history[i]
		if not e.sentTo and e.text == p.display then
			table.remove(self.history, i)
			self:RefreshHistory()
			return
		end
	end
end

function Narrator:ClearHistory()
	self.history = {}
	self:RefreshHistory()
end

---------------------------------------------------------------------------
-- Aspetto e stato
---------------------------------------------------------------------------
-- #182: the header grows with its label, so a large label never runs under the buttons or into the text
local function HeaderHeight()
	local _, size = frame.label:GetFont()
	local words = frame.label:GetText() and math.ceil(frame.label:GetStringHeight() or 0) or 0
	return math.max(ButtonSize() + 4, Mark().header or 0, math.max(math.ceil(tonumber(size) or 12), words) + 12)
end

-- the mark of the voice in its colour, with the icon of the voice: the bar (the icon before the name, in the accent that reads
-- over the box), or a square or a band, opaque, with the icon in `bg` on it: it reads whatever the world behind (#499)
local function PaintMark(speaker, accent)
	local m, voice = Mark(), VOICE_TOKEN[speaker] or "text-1"
	local bar = not (m.tile or m.band)
	frame.accent:SetShown(bar)
	if bar then Theme.Fill(frame.accent, accent) end
	local icon = frame.voiceIcon
	icon:SetTexCoord(NS.Assets.VoiceCoords(speaker))
	icon.auVoice = speaker
	icon:SetSize(m.icon, m.icon)
	icon:ClearAllPoints()
	frame.tile:SetShown(m.tile ~= nil)
	for _, part in ipairs(frame.band) do part:SetShown(m.band ~= nil) end
	if m.tile then
		frame.tile:SetSize(m.tile, m.tile)
		frame.tile:ClearAllPoints()
		if m.y then
			frame.tile:SetPoint("TOPLEFT", frame, "TOPLEFT", m.x, -m.y)
		else
			frame.tile:SetPoint("LEFT", frame.header, "LEFT", m.x, 0)
		end
		Theme.Tint(frame.tile, voice)
		icon:SetPoint("CENTER", frame.tile, "CENTER", 0, 0)
	elseif m.band then
		for _, part in ipairs(frame.band) do Theme.Tint(part, voice) end
		icon:SetPoint("CENTER", frame.band[1], "CENTER", 0, 0)
	else
		icon:SetPoint("LEFT", frame.header, "LEFT", PAD, 0)
	end
	Theme.Tint(icon, bar and accent or "bg")
	if frame.marked ~= m then   -- another mark: the name, the text and the time line move
		frame.marked = m
		frame.label:SetPoint("LEFT", m.label, 0)
		frame.label:SetWidth(WIDTH - m.label - (BAR_RIGHT + 3 * ButtonSize() + 2 * ICON_GAP + 6))   -- stops before the three buttons
		frame.scroll:SetPoint("TOPLEFT", frame.header, "BOTTOMLEFT", m.text, -2)
		frame.body:SetWidth(TextWidth())
		frame.text:SetWidth(TextWidth())
		frame.timeline:ClearAllPoints()
		frame.timeline:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", m.text, 3)
		frame.timeline:SetWidth(TextWidth())
	end
end

-- the band ends above the editor and the buttons (`below` units from the bottom), with square corners there
local function PlaceBand(below)
	local fill, side, corner = frame.band[1], frame.band[2], frame.band[3]
	fill:ClearAllPoints()
	fill:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, 0)
	fill:SetPoint("BOTTOMRIGHT", frame, "BOTTOMLEFT", Mark().band or 0, below)
	corner:SetShown(Mark().band ~= nil and below > 0)
	side:ClearAllPoints()
	side:SetPoint("TOPLEFT", fill, "TOPLEFT", RADIUS, 0)
	side:SetPoint("BOTTOMRIGHT", fill, "BOTTOMRIGHT", 0, 0)
end

-- the accent bar, the time line, the text colour and the typeface of the voice on screen (#186)
local function PaintVoice(speaker)
	local accent, ink = Narrator:VoiceColors(speaker)
	PaintMark(speaker, accent)
	frame.timeline:SetToken(accent)
	Theme.Text(frame.text, ink)
	-- the typeface follows the font setting (Theme.SetupFonts changes the font object, not the texts that had a size set)
	frame.bodyFont = Theme.FontPath("Body") or frame.bodyFont or STANDARD_TEXT_FONT
	local path, size = Narrator:BodyFont(speaker)
	local _, _, flags = frame.text:GetFont()
	-- a client without the typeface keeps the standard one
	if frame.text:SetFont(path, size, flags or "") == false then frame.text:SetFont(frame.bodyFont, size, flags or "") end
end

---Paints the box again: its surface, the voice on screen, the label and the history. Called by the settings (opacity, text
---size, the font) and by a change of theme (Theme.OnChange), so the colours written inline follow the theme.
function Narrator:ApplySettings()
	if not frame then return end
	local cfg = Cfg()
	W.SetFontSize(frame.label, "BodyMedium", LabelSize())
	local size = ControlSize()
	SizeIcons(frame.closeBtn, frame.historyBtn, frame.pauseBtn)
	for i, b in ipairs({ frame.closeBtn, frame.historyBtn, frame.pauseBtn }) do
		b:SetPoint("RIGHT", -BAR_RIGHT - (i - 1) * (ButtonSize() + ICON_GAP), 0)
	end
	for _, b in ipairs(frame.controls) do b:SetTextSize(size) end
	W.SetFontSize(frame.editor, "Body", size)
	frame.editor:SetHeight(W.ControlHeight(size))
	W.SetFontSize(frame.counter, "MonoSmall", math.max(12, size - 1))
	frame.marked = nil   -- the room of the name follows the buttons
	self:UpdateCounter()
	PaintVoice(self.current and VoiceOf(self.current) or "narrator")
	-- #173: the setting is the background's opacity only, applied once; the frame alpha is never changed
	Theme.Tint(frame.bg, "bg", self:BackgroundAlpha())
	for _, control in ipairs(onBox) do control:Paint() end   -- #499: their inks follow the opacity
	frame.labelText = nil
	self:UpdateLabel()
	local h = self.historyFrame
	if h then
		-- #182: the history follows the narrator's text size, and its height follows the lines
		Theme.Tint(frame.historyBg, "bg", self:HistoryAlpha())
		W.SetFontSize(h.messages, "Body", cfg.fontSize)
		W.SetFontSize(h.title, "BodyMedium", LabelSize())
		SizeIcons(h.close)
		local head = ButtonSize() + 8
		h.handle:SetPoint("TOPRIGHT", -head, 0)
		h.handle:SetHeight(head)
		h.messages:SetPoint("TOPLEFT", PAD, -(head + 2))
		h.bar:SetPoint("TOPRIGHT", h, "TOPRIGHT", -2, -(head + 2))
		h:SetHeight(head + 2 + HISTORY_LINES * math.ceil(cfg.fontSize * 1.25) + 12)
		self:RefreshHistory()
	end
	self:Layout()
end

---The box never sits under a window, nor over what the player does in one (#181, #377): it goes to the player's own place, and,
---while a window covers that place, beside the window. When no side has room for it, the main window gives it a strip of its own
---at its bottom edge for as long as it is on screen. The saved place is not touched.
function Narrator:Avoid()
	if not frame or not NS.Windows or self.dragging then return end
	local Main = NS.MainWindow
	W.RestorePosition(frame, Cfg().pos, DEFAULT_POS)
	local left, bottom, crowded = NS.Windows:SpotFor(frame)
	local docked = false
	if crowded and Main and Main:IsOpen() and frame:IsShown() then
		local l, b = Main:Dock(frame:GetWidth(), frame:GetHeight(), left)
		if l then left, bottom, docked, crowded = l, b, true, false end
	elseif Main then
		Main:Dock()
	end
	self.crowded, self.docked = crowded == true, docked
	if left then
		frame:ClearAllPoints()
		frame:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", left, bottom)
	end
	self.avoiding = left ~= nil
	self:UpdateLayer()
end

---The box is an ordinary HUD element, under the game's own menu, its popups and the map, also while a proposal waits: they must never
---have its buttons over theirs (#375). Only while a window of the addon is open does it go to the layer of those windows, on top of them: in the
---strip the main window gives it, and with a proposal or the guide's test line when no place around the window was free (#181).
function Narrator:UpdateLayer()
	if not frame then return end
	local windows = NS.Windows
	local up = (self.proposal ~= nil) or (self.current ~= nil and self.current.test == true)
	local high = frame:IsShown() and (self.docked == true or (up and windows ~= nil and windows:Top() ~= nil))
	local strata = high and windows.STRATA or "MEDIUM"
	if frame:GetFrameStrata() ~= strata then frame:SetFrameStrata(strata) end
	if high then frame:Raise() end
	-- the client raises a window when anything in it is clicked: not over the box
	if windows and self.holdsTop ~= high then
		self.holdsTop = high
		windows:SetRaising(not high)
	end
end

---The thin time line along the bottom edge (#186): it shrinks as the line's time runs out and stops while the box is
---hovered. Not drawn for a waiting proposal (its label counts down) or with "Animations: off".
function Narrator:UpdateTimeLine()
	if not frame then return end
	local t = frame.timeline
	local remaining = self.remaining or 0
	local waiting = self.proposal ~= nil and NS.Gateway:GetPending() ~= nil
	local left = remaining > 0 and math.max(0, math.min(1, 1 - (self.elapsed or 0) / remaining)) or 0
	local w = math.floor(TextWidth() * left)
	if waiting or not Motion.On() or w < 1 then
		t:Hide()
	else
		t:SetFraction(left)
		t:Show()
	end
end

-- the channels the waiting proposal can take, and the one it has
local function FillChannels()
	local p, list = NS.Gateway:GetPending(), frame.channelBtn
	if not p then return end
	local channels, known = NS.Gateway:Channels(), false
	for _, c in ipairs(channels) do if c == p.channel then known = true end end
	if not known then table.insert(channels, 1, p.channel) end
	list:SetChoices(ChannelChoices(channels))
	list:Select(p.channel)
end

-- the proposal bar (#186): the channel on the left; on the right Discard (words alone), Another, Edit, To chat and Send, the one filled
-- button, with its key where the key does not cost another row. Returns its height
local function LayoutBar()
	FillChannels()
	-- senza una casella della chat da riempire il pulsante non c'è (GDD §3.8)
	frame.copyBtn:SetShown(NS.Compat:CanOpenChat())
	local key, send = SpeakKey(), NS:L("btn_send")
	local function Arrange(text)
		frame.sendBtn:SetText(text)
		return W.FlowEnd(frame.bar, BAR_ROOM, { frame.sendBtn, frame.copyBtn, frame.editBtn, frame.anotherBtn, frame.discardBtn }, frame.channelBtn)
	end
	local height = Arrange(send)
	if key and Arrange(send .. "  " .. key) > height then Arrange(send) end
	return height
end

-- the height of the whole text and of the part on screen (#126: the lines revealed so far)
local function TextHeights()
	local shown = frame.text:GetStringHeight()
	local cur, v = Narrator.current, Narrator.verses
	if not (cur and v and v.rec == cur and v.shown < #v.lines) then return shown, shown end
	local part = frame.text:GetText()
	frame.text:SetText(cur.display)
	local full = frame.text:GetStringHeight()
	frame.text:SetText(part)
	return full, shown
end

---#126: the box follows the line just revealed, unless the player scrolled. #336: only while a reveal runs (or has run, its
---verses are kept); a text shown whole (animations off, a proposal, a line asked for during a pause) opens at its
---beginning, not scrolled to the end.
---@param shown number height of the text on screen
function Narrator:FollowText(shown)
	if not frame or self.userScrolled then return end
	local v = self.verses
	local revealing = v ~= nil and v.rec == self.current
	local offset = revealing and math.max(0, math.min(self.scrollMax or 0, shown - (self.viewHeight or shown))) or 0
	if offset ~= self.scrollOffset then
		self.scrollOffset = offset
		frame.scroll:SetVerticalScroll(offset)
	end
	frame.scrollBar:Paint()
end

---The mouse wheel over a text taller than the box (#126): a step of two lines. The box keeps the place the player chose.
---@param delta number 1 up, -1 down
---@return boolean scrolled
function Narrator:Scroll(delta)
	if not frame or not self.overflow then return false end
	local offset = math.max(0, math.min(self.scrollMax or 0, (self.scrollOffset or 0) - delta * 2 * LineHeight()))
	self.userScrolled = true
	self.scrollOffset = offset
	frame.scroll:SetVerticalScroll(offset)
	frame.scrollBar:Paint()
	return true
end

---ADR 0060: whether the box shows the Share bar: a Bard piece on screen, Share on in the settings, no proposal.
---@return boolean
function Narrator:ShowsShare()
	local cur = self.current
	return cur ~= nil and VoiceOf(cur) == "bard" and not cur.proposal and NS.db.bard.share == true
		and NS.Bard ~= nil and NS.Bard.Parts(cur.display) ~= nil
end

---ADR 0060: the Share bar: the channel on the left; on the right Share, or "Next verse" and Stop while this piece is being
---shared.
---@return number height
function Narrator:LayoutShare()
	local cur, Bard = self.current, NS.Bard
	local sb = frame.shareBar
	local sharing = cur and Bard:IsSharing(cur.display)
	local channel = sharing and Bard.share.channel or NS.db.bard.channel
	sb.channel:SetChoices(ChannelChoices(NS.Config.BARD_CHANNELS))
	sb.channel:Select(channel)
	sb.channel:SetEnabled(not Bard:IsSharing())   -- a share stays on the channel it began on
	if sharing then
		local n, total = Bard:Progress()
		sb.shareBtn:SetText(NS:L("btn_share_next", n - 1, total - 1))
	else
		sb.shareBtn:SetText(NS:L("btn_share"))
	end
	sb.stopBtn:SetText(NS:L("btn_share_stop"))
	sb.stopBtn:SetShown(sharing and true or false)
	return W.FlowEnd(sb, BAR_ROOM, { sb.shareBtn, sb.stopBtn }, sb.channel)
end

---ADR 0060: Share (or "Next verse") clicked: the player's action, so the share may start or move on.
---@return boolean ok
function Narrator:ShareClick()
	local cur, Bard = self.current, NS.Bard
	if not cur or not Bard then return false end
	local ok, why = NS.Gateway:PlayerAction(function()
		if Bard:IsSharing(cur.display) then return Bard:Next() end
		local rule = cur.id and NS.Engine.byId[cur.id]
		return Bard:Share(cur.display, rule and rule.genre, NS.db.bard.channel)
	end)
	if not ok then Bard:Explain(why) end
	self:Refresh()
	return ok
end

---ADR 0060: the channel of the Share bar, /say or /emote (not while a share runs).
---@param channel string
function Narrator:SetShareChannel(channel)
	if NS.Bard:IsSharing() then return end
	NS.Config:Set("bard.channel", channel)
	self:Refresh()
end

function Narrator:Layout()
	if not frame then return end
	local p = self.proposal and NS.Gateway:GetPending() or nil
	local head = HeaderHeight()
	frame.header:SetHeight(head)
	-- #126: the box is as tall as the whole text from the start, up to MAX_LINES lines; the rest scrolls
	local full, shown = TextHeights()
	local view = math.min(full, self:MaxTextHeight())
	self.viewHeight, self.scrollMax = view, math.max(0, full - view)
	self.overflow = self.scrollMax > 0
	frame.scroll:SetHeight(math.max(1, view))
	frame.body:SetHeight(math.max(1, full))
	-- only a text that does not fit takes the mouse wheel; nothing in the text takes a click
	frame.scroll:EnableMouseWheel(self.overflow)
	if not self.overflow and self.scrollOffset ~= 0 then
		self.scrollOffset = 0
		frame.scroll:SetVerticalScroll(0)
	end
	self:FollowText(shown)
	-- from the bottom: the bar, a rule, the editor's count of bytes, the editor
	local share, below = not p and self:ShowsShare(), 0
	if p then below = LayoutBar() elseif share then below = self:LayoutShare() end
	if below > 0 then below = BAR_BOTTOM + below + 8 end
	if frame.editor:IsShown() then
		local words = math.ceil(frame.counter:GetStringHeight() or 12)
		frame.editor:SetPoint("BOTTOMLEFT", PAD, below + 6 + words + 4)
		below = below + 6 + words + 4 + frame.editor:GetHeight() + 4
	end
	frame:SetHeight(math.max(head + 2 + view + 12, Mark().least) + below)
	PlaceBand(below)
	frame.bar:SetShown(p ~= nil)
	frame.shareBar:SetShown(share)
	self:UpdateTimeLine()
	self:Avoid()
end

-- the voice, then the proposal's countdown (#177) or the channel it was sent to, and the held lines; the channel of a
-- proposal is in its menu (#186)
local function LabelText(cur)
	local meta = {}
	local p = Narrator.proposal or cur.proposal
	if cur.proposal and p then
		table.insert(meta, NS:L("proposal_tag"))
		local left = NS.Gateway:PendingLeft(p)
		if left then table.insert(meta, NS:L("proposal_left", math.max(0, math.ceil(left)))) end
	elseif cur.sentTo then
		table.insert(meta, NS:L("sent_to", CHANNEL_NAME[cur.sentTo] or cur.sentTo))
	end
	if #Narrator.held > 0 then table.insert(meta, NS:L("narrator_held", #Narrator.held)) end
	-- #183: a line asked for while paused says so in words, not only through the dimmed speak button
	if NS.paused then table.insert(meta, NS:L("narrator_paused")) end
	-- ADR 0060: a share of this piece is under way, and on which channel (its progress is on the Next verse button)
	if NS.Bard and NS.Bard:IsSharing(cur.display) then
		local channel = NS.Bard.share.channel
		table.insert(meta, NS:L("bard_sharing", CHANNEL_NAME[channel] or channel))
	end
	local voice = VoiceOf(cur)
	local _, ink = Narrator:VoiceColors(voice)
	local label = Colored(ink, Narrator:VoiceLabel(voice))
	if #meta > 0 then label = label .. Colored(Narrator:Ink(MUTED), " · " .. table.concat(meta, " · ")) end
	return label
end

-- rewrites the label only when it changes (the countdown calls it every frame)
function Narrator:UpdateLabel()
	local cur = self.current
	if not frame or not cur then return end
	local text = LabelText(cur)
	if text ~= frame.labelText then
		frame.labelText = text
		frame.label:SetText(text)
		-- a label that takes another line (a large text): the header grows with it
		local lines = math.ceil(frame.label:GetStringHeight() or 0)
		if frame.labelLines ~= lines then
			frame.labelLines = lines
			self:Layout()
		end
	end
end

-- Rilegge lo stato: proposta in attesa, pausa, testo attuale.
function Narrator:Refresh()
	if not frame then return end
	local cur = self.current
	local pending = NS.Gateway:GetPending()
	-- la proposta mostrata non è più in attesa (inviata, scartata, scaduta)
	if self.proposal and self.proposal ~= pending then
		-- il testo scritto nell'editor non si perde in silenzio: se la proposta è sparita (sostituita da
		-- una richiesta del giocatore, scartata altrove) lo si restituisce in chat locale
		local gone = self.proposal
		if frame.editor:IsShown() then
			local typed = frame.editor:GetText()
			if typed ~= "" and typed ~= (gone.edited or gone.text) then NS:Print(NS:L("gw_text_kept", typed)) end
		end
		self.proposal = nil
		self:CloseEditor()
		if cur and cur.proposal then
			-- a proposal no longer waiting stays three more seconds, then the held lines follow (#176)
			cur.proposal = nil
			self.remaining = (self.elapsed or 0) + 3
		end
	end
	if self.proposal and cur then cur.display = self.proposal.display end
	if cur then
		self:UpdateLabel()
		frame.text:SetText(cur.display)
		-- #126: only the lines revealed so far
		local v = self.verses
		if v and v.rec == cur then
			v.shown = 0
			self:UpdateVerses()
		end
		PaintVoice(VoiceOf(cur))
	end
	frame.pauseBtn:SetIcon(NS.paused and "play_arrow" or "pause")
	-- i testi dei pulsanti seguono la lingua scelta
	frame.sendBtn:SetText(NS:L("btn_send"))
	frame.editBtn:SetText(NS:L("btn_edit"))
	frame.anotherBtn:SetText(NS:L("btn_another"))
	frame.discardBtn:SetText(NS:L("btn_discard"))
	frame.copyBtn:SetText(NS:L("btn_copy"))
	self:Layout()
end

---#126: the lines of a text with line breaks that are due by now are on screen; the box follows the last one.
function Narrator:UpdateVerses()
	local v = self.verses
	if not frame or not v or v.rec ~= self.current then return end
	local n, elapsed = 1, self.elapsed or 0
	while v.at[n + 1] and v.at[n + 1] <= elapsed do n = n + 1 end
	if n == v.shown then return end
	v.shown = n
	frame.text:SetText(table.concat(v.lines, "\n", 1, n))
	self:FollowText(frame.text:GetStringHeight())
end

---#536: the pause is over and the frozen line goes on: the lines held behind it did not age while it lasted.
---@param seconds number how long the pause was
function Narrator:NotePause(seconds)
	if type(seconds) ~= "number" or seconds <= 0 then return end
	for _, h in ipairs(self.held) do h.at = h.at + seconds end
end

function Narrator:Clear()
	self.current = nil
	self.verses = nil
	self.proposal = nil
	self.held = {}
	self:CloseEditor()
	self:UpdateLayer()
	if frame then frame:Hide() end
end

---"x" (#186, #183): hides the box and drops the lines held behind a proposal (they are in the history). A waiting
---proposal is never discarded here: it stays in the Gateway, comes back with the next line or the speak key
---(BringBack), and its bar has Discard. Text typed in the editor is kept as the proposal's edited text.
function Narrator:Dismiss()
	-- ADR 0060: "x" over a piece being shared ends the share
	if NS.Bard and self.current and NS.Bard:IsSharing(self.current.display) then NS.Bard:Stop("stop") end
	self.held = {}
	self:KeepTyped()
	if frame then frame:Hide() end
end

---Closes the editor and keeps what was typed as the proposal's edited text (the "x" of the box, the start of a fight).
function Narrator:KeepTyped()
	if not frame or not frame.editor:IsShown() then return end
	local typed = frame.editor:GetText()
	self:CloseEditor()
	if typed ~= "" then NS.Gateway:SetPendingText(typed) end
end

---#185: the fight begins and the Gateway holds the proposal: the box no longer shows it (nor its bar) and hides; the
---proposal comes back with ShowProposal when the fight ends. The lines held behind it are in the history.
---@param p AUProposal
function Narrator:HideProposal(p)
	local cur = self.current
	if self.proposal ~= p and not (cur and cur.proposal == p) then return end
	self:KeepTyped()
	self.proposal = nil
	if cur then cur.proposal = nil end
	self.held = {}
	if frame then frame:Hide() end
end

---------------------------------------------------------------------------
-- Presentazione
---------------------------------------------------------------------------
local function Reveal(rec, seconds)
	Narrator.current = rec
	Narrator.proposal = rec.proposal
	Narrator.elapsed = 0
	Narrator.remaining = seconds
	-- #126: a text with line breaks appears one line at a time, unless motion is reduced (then all at once, with the
	-- same reading time); the box starts at the top
	Narrator.verses = nil
	-- #536: a line that comes in during a pause (one the player asked for) shows whole: its verses would wait for the time
	-- that is frozen
	if not rec.proposal and Motion.On() and not NS.paused then
		local lines, at = Narrator:RevealTimes(rec.display)
		if lines then Narrator.verses = { rec = rec, lines = lines, at = at, shown = 0 } end
	end
	Narrator.userScrolled, Narrator.scrollOffset = false, 0
	frame.scroll:SetVerticalScroll(0)
	-- the box comes in with a short fade (NS.Motion; at once with "Animations: off"). It leaves without one: its time line
	-- has run out, and #173 keeps the frame at alpha 1 for as long as it is read
	local was = frame:IsShown()
	frame:Show()
	if not was then Motion.FadeIn(frame, Motion.FAST) end
	Narrator:Refresh()
	Narrator:ApplySettings()
end

-- the box shows the waiting proposal (again)
local function ShowPending(p)
	Reveal({ speaker = p.speaker, display = p.display, proposal = p }, Narrator:ReadingTime(p.display))
end

---The speak key with a waiting proposal the box does not show (hidden with "x"): the proposal comes back on screen
---instead of leaving unseen (#176, #186). The next press sends it.
---@param p AUProposal
---@return boolean shown the proposal was off screen and is shown now
function Narrator:BringBack(p)
	if not frame or not NS.db.output.privateNarrator or frame:IsShown() then return false end
	ShowPending(p)
	return true
end

---#185: a proposal held during a fight waits again: the box shows it (it is already in the history).
---@param p AUProposal
---@return boolean shown
function Narrator:ShowProposal(p)
	if not frame or not NS.db.output.privateNarrator then return false end
	ShowPending(p)
	return true
end

-- Una frase del narratore: rec = { speaker, display, proposal?, sentTo? }
---Mostra una frase nel narratore (o nella chat locale se il riquadro è spento).
---#185: opts.chatFrame writes it in the chat frame only (the "In combat" setting), opts.queue lets it wait behind the
---line on screen (the lines released at the end of a fight).
---@param rec AUPhraseRecord
---@param opts? { chatFrame?: boolean, queue?: boolean }
function Narrator:Present(rec, opts)
	-- ADR 0060: a song, a verse or a tale is shown in the Bard's look (the speaker stays: the Gateway reads it)
	if NS.Bard and not rec.proposal and NS.Bard:Claims(rec) then
		rec.voice = "bard"
		NS.Bard:NoteShown(rec)
	end
	-- the entry is kept on the line: after a send it is marked even when held lines came after it (#176)
	rec.historyEntry = AddHistory(rec)
	self:RefreshHistory()
	if not frame or not NS.db.output.privateNarrator or (opts and opts.chatFrame) then
		-- ripiego: riquadro assente o disattivato, la frase compare nella chat locale, visibile solo a te
		NS:Print(("|cffffffff[%s]|r %s"):format(self:VoiceLabel(VoiceOf(rec)), rec.display))   -- colour-ok: white in the chat frame, not a theme surface
		return
	end
	-- #176: a waiting proposal is never pushed off the box, or the speak key would send a line no longer on screen.
	-- The other line is already in the history; it reaches the box once the proposal is resolved.
	local pending = NS.Gateway:GetPending()
	if pending and rec.proposal ~= pending then
		table.insert(self.held, { rec = rec, at = GetTime() })
		while #self.held > HELD_MAX do table.remove(self.held, 1) end
		if self.proposal ~= pending or not frame:IsShown() then ShowPending(pending) else self:UpdateLabel() end
		return
	end
	-- ADR 0060: while the piece on screen is being shared, the box keeps it; the other line waits like a queued one
	local sharing = frame:IsShown() and self.current and NS.Bard and NS.Bard:IsSharing(self.current.display)
	if (sharing or (opts and opts.queue)) and frame:IsShown() and self.current then
		table.insert(self.held, { rec = rec, at = GetTime() })
		while #self.held > HELD_MAX do table.remove(self.held, 1) end
		self:UpdateLabel()
		return
	end
	Reveal(rec, self:ReadingTime(rec.display))
end

---After a proposal, the lines held back while it waited, oldest first. A line held longer than HELD_MAX_AGE is not
---shown: it is in the history.
---@return boolean shown
function Narrator:NextHeld()
	if not frame then return false end
	local now = GetTime()
	while #self.held > 0 do
		local h = table.remove(self.held, 1)
		if now - h.at <= HELD_MAX_AGE then
			Reveal(h.rec, self:ReadingTime(h.rec.display))
			return true
		end
	end
	return false
end

-- A story notice (#177): the normal reading time and a place in the history, like any other line
---@param text string
function Narrator:Notice(text)
	local rec = { speaker = "narrator", display = text, notice = true }
	if not frame or not NS.db.output.privateNarrator then
		AddHistory(rec)
		self:RefreshHistory()
		return
	end
	self:Present(rec)
end

-- dopo un invio riuscito: la frase resta per un attimo con l'indicazione del canale
---@param channel string
function Narrator:NoteSent(channel)
	local cur = self.current
	if cur and frame and frame:IsShown() then
		cur.sentTo = channel
		cur.proposal = nil
		self.remaining = math.min(self.remaining, 3)
		self.elapsed = 0
		self:Refresh()
	end
	local entry = cur and cur.historyEntry
	if not entry then
		local last = self.history[#self.history]
		entry = last and not last.sentTo and last or nil
	end
	if entry and not entry.sentTo then
		entry.sentTo = channel
		if cur and cur.historyEntry == entry then entry.text = cur.display end   -- the text sent, if it was edited
		self:RefreshHistory()
	end
end

-- il client ha bloccato un invio che sembrava riuscito (#55): la frase non è partita e torna una proposta
---@param channel string
---@param proposal AUProposal
function Narrator:NoteBlocked(channel, proposal)
	local cur = self.current
	if frame and cur and cur.sentTo == channel and frame:IsShown() then
		cur.sentTo, cur.proposal = nil, proposal
		self.proposal = proposal
		self:Refresh()
	elseif frame and NS.db.output.privateNarrator and NS.Gateway:GetPending() == proposal then
		-- #176: the box shows another line by now: the proposal that is waiting again comes back on screen
		ShowPending(proposal)
	end
	for i = #self.history, math.max(1, #self.history - 3), -1 do
		local h = self.history[i]
		if h.sentTo == channel then h.sentTo = nil; self:RefreshHistory() break end
	end
end

-- frase di prova, solo privata (wizard, impostazioni, /au narrator prova)
function Narrator:ShowTest()
	local ctx = NS:BuildContext()
	NS.Gateway:Narrate("muse", ctx, { privateOnly = true })
	-- #181: the test line is above the windows (the wizard that asked for it included) and out from under them
	if self.current then
		self.current.test = true
		self:UpdateLayer()
		self:Avoid()
	end
end

---------------------------------------------------------------------------
-- Editor della proposta
---------------------------------------------------------------------------
---@return boolean opened
function Narrator:OpenEditor()
	if not frame then return false end
	local p = NS.Gateway:GetPending()
	if not p then return false end
	-- #185: the editor takes every key: never in combat
	if NS.Gateway:InCombat() then return false end
	-- never an editor in a hidden box: the proposal hidden with "x" comes back first (#186); with the box off there
	-- is nothing to type in
	if not frame:IsShown() then
		if not NS.db.output.privateNarrator then return false end
		ShowPending(p)
	end
	self.proposal = p
	frame.editor:SetText(p.edited or p.text)
	frame.editor:Show()
	frame.editor:SetFocus()
	frame.editor:HighlightText()
	self:UpdateCounter()
	-- con l'editor aperto la proposta non scade e non viene sostituita da frasi spontanee
	NS.Gateway:SetEditing(true)
	self:Layout()
	return true
end

function Narrator:CloseEditor()
	if not frame then return end
	if frame.editor:IsShown() then
		frame.editor:ClearFocus()
		frame.editor:Hide()
		NS.Gateway:SetEditing(false)
		self:Layout()
	end
end

---@return boolean editing l'editor della proposta è aperto
function Narrator:IsEditing()
	return frame ~= nil and frame.editor:IsShown() and true or false
end

---Edit, from the bar's button or its key (#183): the editor, or the reason it does not open.
---@return boolean opened
function Narrator:Edit()
	if self:OpenEditor() then return true end
	if not NS.Gateway:GetPending() then
		NS:Print(NS:L("gw_edit_empty"))
	elseif NS.Gateway:InCombat() then
		NS:Print(NS:L("gw_combat_no_editor"))
	end
	return false
end

-- tasti assegnati (#183): Edit and History
function AzerothUnspoken_Edit()
	if NS.db then Narrator:Edit() end
end

function AzerothUnspoken_History()
	if NS.db then Narrator:ToggleHistory() end
end

---The count of bytes the editor's line will take in chat (what Gateway:TextFor makes of it) over the channel's limit, under the right
---end of the editor, where no text can run under it (#468); the colour of an excess is `err`, and the words say it as well (never
---colour alone).
---@return number? used
---@return number? limit
function Narrator:UpdateCounter()
	if not frame or not frame.editor:IsShown() then return nil end
	local p = NS.Gateway:GetPending()
	local limit = p and (NS.Config.CHAT_LIMITS[p.channel] or 255) or 255
	local typed = frame.editor:GetText() or ""
	local used = #(p and NS.Gateway:TextFor(p.form, typed, p.channel, p.player) or typed)
	local over = used > limit
	local words = NS:L(over and "gw_bytes_over" or "gw_bytes", used, limit)
	frame.counter:SetText(over and Theme.WithCue("err", words) or words)
	Theme.Text(frame.counter, BoxInk(over and "err" or "text-3"))
	local lines = math.ceil(frame.counter:GetStringHeight() or 0)
	if frame.counterLines ~= lines then   -- it takes another line (a large text): the box makes room
		frame.counterLines = lines
		self:Layout()
	end
	return used, limit
end

---------------------------------------------------------------------------
-- Costruzione
---------------------------------------------------------------------------
-- #174, #182: the history has the box's surface and font, a handle to drag it, a close box, and Esc closes it
local function BuildHistory()
	local h = CreateFrame("Frame", "AzerothUnspokenNarratorHistory", UIParent)
	h:SetSize(WIDTH, 190)
	h:SetFrameStrata("HIGH")   -- with the windows, not under them: the one opened or clicked last is on top
	if h.SetToplevel then h:SetToplevel(true) end
	h:SetClampedToScreen(true)
	h:SetMovable(true)
	h.parts = Theme.Panel(h, { radius = RADIUS, fill = "bg", border = "border", shadow = true, shadowAlpha = 0.5 })
	frame.historyBg = h.parts.fill
	h:Hide()

	local handle = CreateFrame("Frame", nil, h)
	handle:SetPoint("TOPLEFT", 0, 0)
	handle:SetPoint("TOPRIGHT", -40, 0)   -- its height, and the place of what is under it: ApplySettings
	handle:SetHeight(40)
	handle:EnableMouse(true)
	handle:RegisterForDrag("LeftButton")
	handle:SetScript("OnDragStart", function()
		if not Cfg().locked then h.moving = true; h:StartMoving() end
	end)
	handle:SetScript("OnDragStop", function()
		if not h.moving then return end
		h:StopMovingOrSizing()
		h.moving = false
		-- from now on the history keeps this place and no longer hides with the box
		Cfg().historyPos = W.SavePosition(h)
	end)
	W.Tooltip(handle, function() return NS:L("tip_history_drag") end)
	-- the grip: two columns of three dots
	for i = 0, 5 do
		local dot = handle:CreateTexture(nil, "ARTWORK")
		dot:SetSize(2, 2)
		dot:SetPoint("LEFT", 12 + (i % 2) * 4, 4 - math.floor(i / 2) * 4)
		Theme.Fill(dot, "text-2")
	end
	h.title = Theme.NewText(handle, "BodyMedium", "text-1")
	h.title:SetPoint("LEFT", 26, 0)
	h.title:SetText(NS:L("tip_history"))
	h.handle = handle
	h.close = IconButton(h, "close", function() return NS:L("tip_history_close") end, function() h:Hide() end, HistoryInk)
	h.close:SetPoint("TOPRIGHT", -4, -4)

	local m = CreateFrame("ScrollingMessageFrame", nil, h)
	m:SetPoint("TOPLEFT", PAD, -42)
	m:SetPoint("BOTTOMRIGHT", -16, 10)
	-- the narrator's own font, at its size (ApplySettings)
	m:SetFontObject(Theme.Font("Body") or GameFontHighlight)
	Theme.Text(m, "text-1")
	m:SetJustifyH("LEFT")
	m:SetMaxLines(400)   -- #117: an entry with line breaks takes one line per verse
	m:SetFading(false)
	m:EnableMouseWheel(true)
	m:SetScript("OnMouseWheel", function(self, delta)
		if delta > 0 then self:ScrollUp() else self:ScrollDown() end
		h.bar:Paint()
	end)
	h.messages = m
	-- #498: where the history is, in the lane at its right. How far it can scroll is known from the client's own methods
	-- (FrameXML, not in the API dump): without them there is no bar, and the wheel works as before
	local function Ask(method)
		local ok, n = pcall(function() return m[method](m) end)
		return ok and type(n) == "number" and n or nil
	end
	h.bar = W.ScrollBar(h, function()
		local most, at = Ask("GetMaxScrollRange"), Ask("GetScrollOffset")
		if not most or not at then return 0, 1, 0 end
		local shown = math.max(1, math.floor((m:GetHeight() or 0) / LineHeight()))
		return most + shown, shown, most - at
	end, function(offset)
		pcall(function() m:SetScrollOffset(Ask("GetMaxScrollRange") - offset) end)
		h.bar:Paint()
	end)
	h.bar.inkOn = HistoryInk
	h.bar:SetPoint("TOPRIGHT", h, "TOPRIGHT", -2, -42)
	h.bar:SetPoint("BOTTOMRIGHT", h, "BOTTOMRIGHT", -2, 10)
	h:HookScript("OnShow", function() h.bar:Paint() end)
	-- Esc closes it (FrameXML hides the frames named in UISpecialFrames)
	if type(UISpecialFrames) == "table" then table.insert(UISpecialFrames, "AzerothUnspokenNarratorHistory") end
	Narrator.historyFrame = h
	Narrator:PlaceHistory()
end

local function Build()
	frame = CreateFrame("Frame", "AzerothUnspokenNarrator", UIParent)
	frame:SetSize(WIDTH, 60)
	frame:SetFrameStrata("MEDIUM")
	frame:SetMovable(true)
	frame:SetClampedToScreen(true)
	-- the surface: a rounded Panel in `bg` whose opacity is the player's setting (ApplySettings); the ring and the shadow
	-- keep their own strength
	frame.parts = Theme.Panel(frame, { radius = RADIUS, fill = "bg", border = "border", shadow = true, shadowAlpha = 0.5 })
	frame.bg = frame.parts.fill
	W.RestorePosition(frame, Cfg().pos, DEFAULT_POS)
	frame:Hide()

	-- #186: the voice's accent bar along the left edge (inside the corners) and the time line along the bottom
	frame.accent = frame:CreateTexture(nil, "ARTWORK")
	frame.accent:SetPoint("TOPLEFT", 0, -RADIUS)
	frame.accent:SetPoint("BOTTOMLEFT", 0, RADIUS)
	frame.accent:SetWidth(ACCENT)
	Theme.Fill(frame.accent, VOICE_TOKEN.narrator)
	-- the other marks (PaintMark): a square, and a band of three parts: rounded on the left, straight on the right and, over the
	-- buttons, at its bottom corner
	frame.tile = Theme.Slice(frame, "rr_fill_8", VOICE_TOKEN.narrator, "ARTWORK")
	frame.tile:Hide()
	frame.band = { Theme.Slice(frame, "rr_fill_12", VOICE_TOKEN.narrator, "ARTWORK") }
	for i = 2, 3 do
		local part = frame:CreateTexture(nil, "ARTWORK")
		part:SetTexture("Interface\\Buttons\\WHITE8X8")
		Theme.Tint(part, VOICE_TOKEN.narrator)
		frame.band[i] = part
	end
	frame.band[3]:SetSize(RADIUS, RADIUS)
	frame.band[3]:SetPoint("BOTTOMLEFT", frame.band[1], "BOTTOMLEFT", 0, 0)
	for _, part in ipairs(frame.band) do part:Hide() end
	frame.timeline = W.ThinBar(frame, { height = 2, width = WIDTH - 2 * PAD, token = VOICE_TOKEN.narrator })
	frame.timeline:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", PAD, 3)

	-- intestazione: voce, pausa, cronologia, chiudi. È l'unica parte che riceve il mouse.
	local header = CreateFrame("Frame", nil, frame)
	header:SetPoint("TOPLEFT", 0, 0)
	header:SetPoint("TOPRIGHT", 0, 0)
	header:SetHeight(36)
	header:EnableMouse(true)
	header:RegisterForDrag("LeftButton")
	header:SetScript("OnDragStart", function()
		if not Cfg().locked then Narrator.dragging = true; frame:StartMoving() end
	end)
	header:SetScript("OnDragStop", function()
		frame:StopMovingOrSizing()
		Narrator.dragging = false
		Cfg().pos = W.SavePosition(frame)
		Narrator:Avoid()   -- dropped on a window: beside it, or in its strip (#377)
	end)
	frame.header = header

	-- #500: the icon of the voice, before its name (PaintVoice)
	frame.voiceIcon = header:CreateTexture(nil, "ARTWORK")
	frame.voiceIcon:SetTexture(NS.Assets.textures.symbols.path)
	frame.label = Theme.NewText(header, "BodyMedium", "text-2")
	frame.label:SetPoint("LEFT", PAD + 20, 0)   -- its width stops before the three buttons (PaintMark); a longer one takes a second line
	frame.label:SetJustifyH("LEFT")
	frame.label:SetWordWrap(true)

	-- their places from the right end: ApplySettings
	frame.closeBtn = IconButton(header, "visibility_off", function() return NS:L("tip_close") end, function() Narrator:Dismiss() end)
	frame.historyBtn = IconButton(header, "history", function() return NS:L("tip_history") end, function() Narrator:ToggleHistory() end)
	frame.pauseBtn = IconButton(header, "pause", function() return NS:L(NS.paused and "tip_resume" or "tip_pause") end, function() NS.Director:TogglePause() end)

	-- #182: the text starts under the header, whatever its height. #126: inside a scroll box, as tall as the text up to
	-- MAX_LINES lines (Layout); it takes the mouse wheel only when the text does not fit, never a click
	frame.scroll = CreateFrame("ScrollFrame", nil, frame)
	frame.scroll:SetPoint("TOPLEFT", header, "BOTTOMLEFT", PAD, -2)
	frame.scroll:SetPoint("TOPRIGHT", header, "BOTTOMRIGHT", -PAD, -2)
	frame.scroll:SetHeight(1)
	frame.scroll:EnableMouse(false)
	frame.scroll:EnableMouseWheel(false)
	frame.scroll:SetScript("OnMouseWheel", function(_, delta) Narrator:Scroll(delta) end)
	frame.body = CreateFrame("Frame", nil, frame.scroll)
	frame.body:SetSize(WIDTH - 2 * PAD, 1)
	frame.scroll:SetScrollChild(frame.body)
	frame.text = Theme.NewText(frame.body, "Body", "text-1")
	frame.text:SetPoint("TOPLEFT", frame.body, "TOPLEFT", 0, 0)
	frame.text:SetWidth(WIDTH - 2 * PAD)
	frame.text:SetJustifyH("LEFT")
	frame.text:SetJustifyV("TOP")
	frame.text:SetWordWrap(true)
	-- #498: a text longer than the box says so at its right; the bar takes no click, as nothing in the text does
	frame.scrollBar = W.ScrollBar(frame, function() return Narrator.viewHeight and Narrator.viewHeight + (Narrator.scrollMax or 0) or 0,
		Narrator.viewHeight or 1, Narrator.scrollOffset or 0 end, function() end)
	frame.scrollBar:EnableMouse(false)
	frame.scrollBar.inkOn = BoxInk
	frame.scrollBar:SetPoint("TOPRIGHT", frame.scroll, "TOPRIGHT", W.SCROLL_LANE, 0)
	frame.scrollBar:SetPoint("BOTTOMRIGHT", frame.scroll, "BOTTOMRIGHT", W.SCROLL_LANE, 0)
	frame.bodyFont = frame.text:GetFont() or STANDARD_TEXT_FONT   -- read again from the font object by PaintVoice

	-- editor della proposta: the themed EditBox (UI-4), with the count of bytes the line will take in chat under its right end
	frame.editor = W.EditBox(frame, { width = WIDTH - 2 * PAD, letters = 240 })
	frame.editor:SetPoint("BOTTOMLEFT", PAD, 60)
	frame.counter = Theme.NewText(frame.editor, "MonoSmall", "text-3")
	frame.counter:SetPoint("TOPRIGHT", frame.editor, "BOTTOMRIGHT", 0, -4)
	frame.counter:SetWidth(WIDTH - 2 * PAD)   -- a large text takes a second line
	frame.counter:SetJustifyH("RIGHT")
	frame.editor:HookScript("OnTextChanged", function() Narrator:UpdateCounter() end)
	frame.editor:Hide()
	frame.editor:SetScript("OnEnterPressed", function(self)
		local text = self:GetText()
		-- Invio è un tasto premuto dal giocatore: l'invio parte da qui
		NS.Gateway:PlayerAction(function()
			if NS.Gateway:SetPendingText(text) then
				NS.Gateway:SendPending()
			else
				-- la proposta non c'è più (o il testo è vuoto): lo si dice, il testo resta leggibile in chat
				NS:Print(NS:L("gw_expired", text))
			end
		end)
	end)
	frame.editor:SetScript("OnEscapePressed", function() Narrator:CloseEditor() end)

	-- the bars of the box, in the same place at its bottom, with a rule above (W.FlowEnd places what is in them)
	local function Bar()
		local bar = CreateFrame("Frame", nil, frame)
		bar:SetPoint("BOTTOMLEFT", PAD, BAR_BOTTOM)
		bar:SetPoint("BOTTOMRIGHT", -BAR_RIGHT, BAR_BOTTOM)
		bar:SetHeight(32)
		bar:Hide()
		local rule = bar:CreateTexture(nil, "BORDER")
		rule:SetPoint("TOPLEFT", ACCENT - PAD, 8)
		rule:SetPoint("TOPRIGHT", BAR_RIGHT, 8)
		Theme.Line(rule)
		Theme.Fill(rule, "border")
		return bar
	end
	local PADS = { filled = 12, outlined = 10, text = 8 }
	local function Btn(bar, key, kind, tip, onClick, look)
		return OnBox(W.Button(bar, { text = NS:L(key), kind = kind, icon = look and look.icon, height = W.HEIGHT.small, pad = PADS[kind], onClick = onClick,
			tip = tip }))
	end
	local function Tip(key) return function() return NS:L(key) end end

	-- barra della proposta (#186): the channel, Discard in words alone, the others outlined and one filled button, Send
	local bar = Bar()
	frame.bar = bar
	frame.channelBtn = ChannelSelect(bar, "tip_channel", function(channel)
		-- a group that ended while the menu was open: the menu goes back to the channel the proposal has
		if not NS.Gateway:SetChannel(channel) then FillChannels() end
	end, FillChannels)
	frame.sendBtn = Btn(bar, "btn_send", "filled", nil, function()
		NS.Gateway:PlayerAction(function() NS.Gateway:SendPending() end)
	end)
	frame.copyBtn = Btn(bar, "btn_copy", "outlined", Tip("tip_copy"), function() NS.Gateway:CopyToChat() end)
	frame.editBtn = Btn(bar, "btn_edit", "outlined", nil, function() Narrator:Edit() end)
	frame.anotherBtn = Btn(bar, "btn_another", "outlined", Tip("tip_another"), function() NS.Gateway:Reroll() end)
	frame.discardBtn = Btn(bar, "btn_discard", "text", nil, function() NS.Gateway:Discard() end)

	-- ADR 0060: the Share bar of a Bard piece: the channel, Share (filled, with the `share` icon) and Stop in words alone
	local sb = Bar()
	frame.shareBar = sb
	sb.channel = ChannelSelect(sb, "tip_bard_channel", function(channel) Narrator:SetShareChannel(channel) end)
	sb.shareBtn = Btn(sb, "btn_share", "filled", function()
		return NS:L(NS.Bard and NS.Bard:IsSharing() and "tip_share_next" or "tip_share")
	end, function() Narrator:ShareClick() end, { icon = "share" })
	sb.stopBtn = Btn(sb, "btn_share_stop", "text", Tip("tip_share_stop"), function()
		NS.Bard:Stop("stop")
		Narrator:Refresh()
	end)
	-- the controls whose words follow the size of the text
	frame.controls = { frame.channelBtn, frame.sendBtn, frame.copyBtn, frame.editBtn, frame.anotherBtn, frame.discardBtn, sb.channel,
		sb.shareBtn, sb.stopBtn }

	frame:SetScript("OnUpdate", function(self, dt)
		-- the open menu of the channel is part of the box
		local hovered = NS.Compat:IsMouseOver(self) or frame.channelBtn:IsOpen() or sb.channel:IsOpen()
		-- #177: the mouse over the box stops the proposal's waiting time too, not only the time line (#536: so does a pause)
		NS.Gateway:SetHovered(hovered)
		-- #536: a pause freezes the line, its time and its verses, and the waiting proposal: nothing moves, nothing expires,
		-- and no held line comes in. Resume goes on from the same moment.
		if NS.paused then
			if Narrator.proposal and NS.Gateway:GetPending() then Narrator:UpdateLabel() end
			Narrator:UpdateTimeLine()
			return
		end
		Narrator.elapsed = (Narrator.elapsed or 0) + dt
		local remaining = Narrator.remaining or 0
		-- una proposta in attesa, un editor aperto o il mouse sul riquadro fermano il tempo
		local waiting = Narrator.proposal and NS.Gateway:GetPending()
		if waiting then Narrator:UpdateLabel() end   -- the countdown
		-- ADR 0060: a piece being shared stays on screen until the share ends
		local cur = Narrator.current
		if not waiting and cur and NS.Bard and NS.Bard:IsSharing(cur.display) then waiting = true end
		if waiting or self.editor:IsShown() or hovered then
			-- il tempo (and the time line) stops GRACE seconds before the end: once the mouse leaves, the box stays a
			-- moment longer instead of vanishing under the hand (#21)
			Narrator.elapsed = math.min(Narrator.elapsed, math.max(0, remaining - GRACE))
			Narrator:UpdateVerses()
			Narrator:UpdateTimeLine()
			return
		end
		if Narrator.proposal then Narrator:Refresh() end   -- la proposta è scaduta
		if Narrator.elapsed >= remaining then
			-- #186: no fade (#173 keeps the frame alpha at 1); the time line has run out and the box goes
			if not Narrator:NextHeld() then self:Hide() end
		else
			Narrator:UpdateVerses()
			Narrator:UpdateTimeLine()
		end
	end)
	frame:SetScript("OnHide", function()
		-- a hidden box is not under the mouse: the proposal's waiting time goes on
		NS.Gateway:SetHovered(false)
		frame:SetAlpha(1)   -- a hidden box is not left half-faded by an entrance that was still running
		-- #174: the history that sits above the box hides with it; one dragged to its own place stays
		local h = Narrator.historyFrame
		if h and not OwnPlace() then h:Hide() end
		-- the strip in the main window goes with the box (#377)
		if NS.MainWindow and not frame:IsShown() then
			Narrator.docked = false
			NS.MainWindow:Dock()
		end
		Narrator:UpdateLayer()
	end)
	frame:HookScript("OnShow", function() Narrator:Avoid() end)

	BuildHistory()
end

function Narrator:ResetPosition()
	Cfg().pos = nil
	Cfg().historyPos = nil
	if frame then W.RestorePosition(frame, nil, DEFAULT_POS) end
	self:PlaceHistory()
	self:Avoid()
end

---@return table? frame
function Narrator:GetFrame() return frame end

function Narrator:OnInit()
	local ok, err = pcall(Build)
	if not ok then
		-- se il riquadro non si può costruire resta il ripiego nella chat locale
		frame = nil
		self.historyFrame = nil
		NS.Diagnostics:Error("narrator", tostring(err))
		return
	end
	self:ApplySettings()
	-- a change of theme paints the box and the history again (the inline colours of the label and of the history too); a
	-- change of the font setting (Theme.SetupFonts runs first, it is registered earlier) gives the texts their new typeface
	Theme.OnChange(function() Narrator:ApplySettings() end)
	-- ADR 0060: a share that starts, moves on or ends changes the label and the Share bar
	if NS.Bard then
		NS.Bard:OnChange(function()
			if not frame:IsShown() then return end
			-- a share just over: the piece stays three more seconds, like a proposal just sent
			if not NS.Bard:IsSharing() and Narrator.current and VoiceOf(Narrator.current) == "bard" then
				Narrator.remaining = math.max(Narrator.remaining or 0, (Narrator.elapsed or 0) + 3)
			end
			Narrator:Refresh()
		end)
	end
	NS.Config:OnChange(function(path)
		if path == nil or path == "ui.fontSource" then Narrator:ApplySettings() end
	end)
end
