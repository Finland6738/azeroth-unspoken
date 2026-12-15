-- Azeroth Unspoken: pulsante "pronuncia", la conferma del Chat Gateway
-- The look (UI-4, UI-AC4): a round button of 36 units: the addon's own logo (`logo_64`, round, full colour, never tinted) fills the
-- disc inside a ring, never the game's art; an accent ring and glow while a proposal waits, the accent ring on hover, the addon's own
-- tooltip (a title, then what each click does) and, paused, a `warn` ring, a grey logo and a Badge that says "Paused" in words.
-- Not tried in the client.
-- UI-AC3: a right click opens a menu with the pages of the main window and the pause (#488), Shift and a left click pause at once
-- (#490). A drag with the right button still moves the button: the client calls it a click only when the mouse did not move.
local ADDON, NS = ...
local SpeakButton = NS:RegisterModule("speakButton")
NS.SpeakButton = SpeakButton
local W, Theme, Motion, Assets = NS.Widgets, NS.Theme, NS.Motion, NS.Assets

---------------------------------------------------------------------------
-- Pulsante "pronuncia": il clic è un'azione del giocatore. Conferma (o apre l'editor di) la proposta
-- in attesa; senza proposte, improvvisa una frase adatta al momento, sempre come proposta.
-- In modalità privata non c'è mai una proposta: il clic mostra una frase nel riquadro del narratore, solo a te.
---------------------------------------------------------------------------
local button

-- accanto al riquadro del narratore (BOTTOM, 0, 240, largo 440), non più in mezzo allo schermo sopra il
-- personaggio (UI-19, #189): chi ha già spostato il pulsante tiene la sua posizione
SpeakButton.PAUSED_ALPHA = 0.9   -- #385: its edge keeps 3:1 over any world (Tests/TestLayout.lua)
SpeakButton.DEFAULT_POS = { "BOTTOMLEFT", "BOTTOM", 236, 240 }

-- the ring and the glow follow the state: a proposal waits (accent ring, glow) or not (quiet), and the hover (accent ring); the logo
-- is never tinted, only grey while paused; the state is also in words in the tooltip, and "Paused" is a word under the button
local function Paint()
	local waiting = button.waiting == true
	local lit = waiting or button.hover == true
	-- #385: `outline` is 3:1 or more over a white and over a black world; paused, the ring has the badge's colour
	Theme.Tint(button.ring, lit and "accent" or (NS.paused and "warn" or "outline"))
	button.logo:SetVertexColor(1, 1, 1, 1)   -- full colour: the logo is never tinted
	if button.logo.SetDesaturated then button.logo:SetDesaturated(NS.paused == true) end
	Theme.GlowShow(button.glow, waiting)
end

local function UpdateButton()
	if not button then return end
	if not NS.db.ui.showButton then button:Hide() return end
	button:Show()
	button.waiting = NS.Gateway:GetPending() ~= nil
	Paint()
	-- paused, the button stays, a little dimmer, and says it in words (#183): the badge is not dimmed with it
	button:SetAlpha(NS.paused and SpeakButton.PAUSED_ALPHA or 1)
	button.badge:SetBadge(NS:L("paused_badge"), "warn")
	button.badge:SetShown(NS.paused == true)
end

local function Place()
	local pos = NS.db.ui.buttonPos
	button:ClearAllPoints()
	if type(pos) == "table" and type(pos[1]) == "string" and type(pos[2]) == "string" and tonumber(pos[3]) and tonumber(pos[4]) then
		button:SetPoint(pos[1], UIParent, pos[2], pos[3], pos[4])
	else
		local d = SpeakButton.DEFAULT_POS
		button:SetPoint(d[1], UIParent, d[2], d[3], d[4])
	end
end

---Rimette il pulsante al suo posto predefinito (/au button reset).
function SpeakButton:ResetPosition()
	NS.db.ui.buttonPos = nil
	if button then Place() end
end

---Il clic: con `ui.buttonOpensEditor` una proposta in attesa si apre nell'editor invece di partire (#189).
---Il tasto e /au speak inviano come sempre.
function SpeakButton:Click()
	if NS.Compat.SafeCall("IsShiftKeyDown") then NS.Director:TogglePause() return end
	if NS.db.ui.buttonOpensEditor and NS.Gateway:GetPending() and NS.Narrator and NS.Narrator:OpenEditor() then return end
	NS.Gateway:Confirm()
end

---#488: the menu of the right click: where the pages are, for who does not know a command, and the pause.
function SpeakButton:ShowMenu()
	if not button then return end
	local items = {}
	for _, id in ipairs({ "journal", "relations", "soul", "settings" }) do
		items[#items + 1] = { text = NS:L("nav_" .. id), onClick = function() NS.Shell:Open(id) end }
	end
	items[#items + 1] = { text = NS:L(NS.paused and "opt_resume" or "opt_pause"), onClick = function() NS.Director:TogglePause() end }
	W.Menu.Show(button, items)
end

---Le righe del suggerimento, fedeli a ciò che farà il clic nella modalità attuale (UI-19, #189): in modalità
---privata non si invia mai nulla, e il suggerimento non deve dire "pronuncia".
---@return { [1]: string }[] lines the title, then what the click does (the addon's tooltip shows them one under the other)
function SpeakButton:TooltipLines()
	local lines = { { NS.name } }
	local p = NS.Gateway:GetPending()
	local hint
	if p then
		table.insert(lines, { p.edited or p.text })
		table.insert(lines, { NS:L("button_channel", NS:L("channel_" .. p.channel)) })
		if NS.db.ui.buttonOpensEditor then
			hint = "button_hint_editor"
		elseif NS.Gateway:EffectiveMode() == "PREVIEW" and not p.reviewed then
			hint = "button_hint_review"
		else
			hint = "button_hint_send"
		end
	elseif NS.Gateway:EffectiveMode() == "PRIVATE" then
		table.insert(lines, { NS:L("button_idle_private") })
		hint = "button_hint_private"
	else
		table.insert(lines, { NS:L("button_idle") })
		hint = "button_hint_new"
	end
	table.insert(lines, { NS:L(hint) })
	table.insert(lines, { NS:L("button_hint_more") })
	return lines
end

local function CreateButton()
	button = CreateFrame("Button", "AzerothUnspokenButton", UIParent)
	button:SetSize(36, 36)
	button:SetFrameStrata("MEDIUM")
	button:SetMovable(true)
	button:SetClampedToScreen(true)
	button:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	button:RegisterForDrag("RightButton")

	-- a ring and a disc (`circle`, white, tinted by Paint), the addon's logo over the disc, a glow
	button.ring = button:CreateTexture(nil, "BACKGROUND")
	button.ring:SetTexture(Assets.textures.circle.path)
	button.ring:SetAllPoints(button)
	button.disc = button:CreateTexture(nil, "BORDER")
	button.disc:SetTexture(Assets.textures.circle.path)
	button.disc:SetPoint("TOPLEFT", button, "TOPLEFT", 2, -2)
	button.disc:SetPoint("BOTTOMRIGHT", button, "BOTTOMRIGHT", -2, 2)
	Theme.Tint(button.disc, "surface-1")
	-- the logo is already round: it fills the disc but for a band of 1 unit, 30 units (logo_64 is twice that at scale 1, sharp
	-- at the larger UI scales); the band keeps the dark logo apart from a dark ring (Aurora's accent and warn) over a dark world (#385)
	button.logo = button:CreateTexture(nil, "ARTWORK")
	button.logo:SetTexture(Assets.textures.logo_64.path)
	button.logo:SetPoint("TOPLEFT", button.disc, "TOPLEFT", 1, -1)
	button.logo:SetPoint("BOTTOMRIGHT", button.disc, "BOTTOMRIGHT", -1, 1)
	button.glow = Theme.Glow(button, "glow_s", "accent", { layer = "BACKGROUND", alpha = 0.5 })
	button.glow:SetPoint("TOPLEFT", button, "TOPLEFT", -14, 14)
	button.glow:SetPoint("BOTTOMRIGHT", button, "BOTTOMRIGHT", 14, -14)
	Theme.GlowShow(button.glow, false)

	-- #183: "Paused" in words under the button, at full opacity
	local badge = W.Badge(button, NS:L("paused_badge"), "warn")
	badge:SetPoint("TOP", button, "BOTTOM", 0, -4)
	if badge.SetIgnoreParentAlpha then badge:SetIgnoreParentAlpha(true) end
	badge:SetRing(true)   -- #385: it floats on the world: an opaque pill with an edge
	badge:Hide()
	button.badge, button.badgeText = badge, badge.label

	Place()

	local dragged = false   -- a drag that a client also reports as a click does not open the menu
	button:SetScript("OnClick", function(_, which)
		if which ~= "RightButton" then SpeakButton:Click()
		elseif not dragged then SpeakButton:ShowMenu() end
	end)
	button:SetScript("OnDragStart", function(self)
		dragged = true
		W.HideTip()
		W.Menu.Hide()
		self:StartMoving()
	end)
	button:SetScript("OnDragStop", function(self)
		self:StopMovingOrSizing()
		NS.Compat.After(0, function() dragged = false end)
		local p, _, rp, x, y = self:GetPoint()
		NS.db.ui.buttonPos = { p, rp, x, y }
	end)
	-- the addon's own tooltip (W.Tooltip): what the click will do in the mode the player is in
	W.Tooltip(button, function() return SpeakButton:TooltipLines() end)
	button:HookScript("OnEnter", function(self) self.hover = true; Paint() end)
	button:HookScript("OnLeave", function(self) self.hover = false; Paint() end)
	Motion.Press(button)

	-- la proposta in attesa scade: aggiorna l'aspetto ogni tanto
	NS.Compat.Ticker(2, function()
		if NS.Gateway.pending then NS.Gateway:GetPending() end
	end)
	UpdateButton()
end
NS.UpdateButton = UpdateButton

function SpeakButton:OnInit()
	CreateButton()
end
