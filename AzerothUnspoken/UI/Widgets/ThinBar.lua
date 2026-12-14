-- Azeroth Unspoken: the ThinBar, a progress bar (docs/specs/ui-style.md section 6.6): a track of 4 points in surface-3 and a fill in
-- one colour, the accent or a voice: how many traits the player chose, the narrator's time line. Adapted from Azeroth Accord
-- (`AzerothAccord/UI/Widgets/ThinBar.lua`), same owner, GPL-3.0 (ADR 0064). Lua 5.1. Not tried in the game client.
--   bar = W.ThinBar(parent, { height = 4, width = 200, token = "accent" }); bar:SetFraction(0..1); bar:GetFraction(); bar:SetToken(token)
local ADDON, NS = ...
local W, Theme = NS.Widgets, NS.Theme

function W.ThinBar(parent, opts)
	opts = opts or {}
	local bar = CreateFrame("Frame", nil, parent)
	bar:SetHeight(opts.height or 4)
	if opts.width then bar:SetWidth(opts.width) end
	bar.track = bar:CreateTexture(nil, "BACKGROUND")
	Theme.Fill(bar.track, "surface-3")
	bar.track:SetAllPoints(bar)
	bar.fill = bar:CreateTexture(nil, "ARTWORK")
	Theme.Fill(bar.fill, opts.token or "accent")
	bar.fill:SetPoint("TOPLEFT", bar, "TOPLEFT", 0, 0)
	bar.fill:SetPoint("BOTTOMLEFT", bar, "BOTTOMLEFT", 0, 0)
	bar.fraction = 0

	local function paint()
		local w = bar:GetWidth() or 0
		if w <= 1 then w = opts.width or 200 end
		if bar.fraction <= 0 then bar.fill:Hide() else
			bar.fill:SetWidth(math.max(w * bar.fraction, 1))
			bar.fill:Show()
		end
	end
	function bar:SetFraction(f)
		f = tonumber(f) or 0
		if f ~= f then f = 0 end
		self.fraction = math.min(math.max(f, 0), 1)
		paint()
	end
	function bar:GetFraction() return self.fraction end
	function bar:SetToken(token) Theme.Fill(self.fill, token) end
	bar:SetScript("OnSizeChanged", paint)
	paint()
	return bar
end
