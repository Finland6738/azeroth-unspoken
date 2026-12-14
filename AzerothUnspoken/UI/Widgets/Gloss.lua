-- Azeroth Unspoken: W.GlossButton, the glossy pill of Azeroth Guild Finder in the colours of the theme (docs/specs/ui-style.md section 6.6).
-- It is in the kit and **no view uses it**: the owner says where, if anywhere (spec section 11, question 5).
-- Adapted from Azeroth Accord (`AzerothAccord/UI/Widgets/Gloss.lua`), which ported it from Azeroth Guild Finder; same owner, GPL-3.0.
-- Lua 5.1. Not tried in the game client.
--   W.GlossButton(parent, { text, kind = "primary" | "tonal", size = "sm" | "md" | "lg", width, onClick }); :SetText, :GetText, :SetEnabled
local ADDON, NS = ...
local W, Theme, Assets = NS.Widgets, NS.Theme, NS.Assets

W.GLOSS = {
	HEIGHT = { sm = 30, md = 36, lg = 44 }, PAD = { sm = 14, md = 20, lg = 28 },
	KINDS = {
		primary = { fill = "accent", ink = "on-accent", ring = "neon", gloss = 0.55 },
		tonal = { fill = "secondary-container", ink = "on-secondary-container", ring = "border", gloss = 0.35 },
	},
}

-- a pill of the 64x64 texture `key` around `frame`, `out` points outside it: the two ends are a half of it each, so they stay round at
-- any height
local function Pill(frame, key, sub, out)
	local parts, half = {}, (frame:GetHeight() + 2 * out) / 2
	for i, side in ipairs({ "LEFT", "RIGHT" }) do
		local t = frame:CreateTexture(nil, "BACKGROUND", nil, sub)
		t:SetTexture(Assets.textures[key].path)
		t:SetTexCoord(i == 1 and 0 or 0.5, i == 1 and 0.5 or 1, 0, 1)
		t:SetPoint("TOP" .. side, frame, "TOP" .. side, i == 1 and -out or out, out)
		t:SetPoint("BOTTOM" .. side, frame, "BOTTOM" .. side, i == 1 and -out or out, -out)
		t:SetWidth(half)
		parts[i] = t
	end
	local m = frame:CreateTexture(nil, "BACKGROUND", nil, sub)
	m:SetTexture(Assets.textures[key].path)
	m:SetTexCoord(0.5, 0.5, 0, 1)
	m:SetPoint("TOPLEFT", parts[1], "TOPRIGHT", 0, 0)
	m:SetPoint("BOTTOMRIGHT", parts[2], "BOTTOMLEFT", 0, 0)
	parts[3] = m
	return parts
end

function W.GlossButton(parent, opts)
	local G = W.GLOSS
	local size = G.HEIGHT[opts.size] and opts.size or "md"
	local k = G.KINDS[opts.kind] or G.KINDS.tonal
	local b = CreateFrame("Button", nil, parent)
	b:SetHeight(G.HEIGHT[size])
	local layers = { ring = Pill(b, "pill_fill", -3, 3), rim = Pill(b, "pill_fill", -2, 2), fill = Pill(b, "pill_fill", 0, 0),
		gloss = Pill(b, "pill_gloss", 1, 0), edge = Pill(b, "pill_rim", 2, 0) }
	b.over = W.StateLayer(b, k.ink, { shape = W.FullRadius(G.HEIGHT[size]) })
	b.label = Theme.NewText(b, size == "lg" and "title-medium" or "label-large", k.ink)
	b.label:SetPoint("CENTER", b, "CENTER", 0, 0)
	local function Tint(parts, token, alpha) for _, t in ipairs(parts) do Theme.Tint(t, token, alpha) end end
	local function Paint()
		local on = b:IsEnabled()
		Tint(layers.ring, k.ring, on and 0.45 or 0.12)
		Tint(layers.rim, "scrim")
		Tint(layers.edge, "scrim", 0.6)
		Tint(layers.fill, on and k.fill or "text-1", not on and Theme.STATE.disabledContainer or nil)
		-- the gloss is white light, the same in every theme: the one white of the kit that is not a token
		for _, t in ipairs(layers.gloss) do t:SetVertexColor(1, 1, 1, on and k.gloss or 0) end -- colour-ok: the gloss is white light in every theme
		Theme.Text(b.label, on and k.ink or "text-1")
		b.label:SetAlpha(on and 1 or W.DISABLED_ALPHA)
		W.SetState(b.over, W.StateOf(b))
	end
	function b:SetText(text)
		self.label:SetText(text or "")
		self:SetWidth(math.max(opts.width or 2 * G.HEIGHT[size], 2 * G.PAD[size] + math.ceil(self.label:GetStringWidth() or 0)))
	end
	function b:GetText() return self.label:GetText() end
	local enable = b.SetEnabled
	function b:SetEnabled(on)
		enable(self, on and true or false)
		Paint()
	end
	W.TrackState(b, Paint)
	if opts.onClick then b:SetScript("OnClick", opts.onClick) end
	b:SetText(opts.text)
	Paint()
	return b
end
