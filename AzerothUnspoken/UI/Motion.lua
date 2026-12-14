-- Motion: the transitions of docs/specs/ui-style.md (FDCP §2.2 and §5) — 120 ms for states and buttons, 200 ms for tabs and chips,
-- 320 ms for panels and the accordion, always the game's OUT curve (no spring: the engine has none). UI-ECO step UI-2. Lua 5.1.
-- * Everything is an AnimationGroup of the game (Alpha, Scale, Translation, Rotation); the groups are made once per region and
--   reused, so a window that is drawn again creates none (the spec's pool rule). No OnUpdate.
-- * "Animations: off" (ui.animations, which also took over the narrator's older reduceMotion) makes every call finish at once: the end
--   state is set directly and no group is played. A client without AnimationGroups behaves the same way.
-- * The final state never depends on OnFinished (#381): a call first puts the region in its final state, and the group only
--   draws the way there over it (from the old value to the one the region already has). A group that the client stops, a
--   window closed in the middle, a region that is hidden: what is left is the final state. A region that is not visible is
--   not animated at all. Only the hiding at the end of a fade-out has to wait: a timer does it if OnFinished does not.
-- Not tried in the game client: the groups, the curves and the timings are predictions.
local ADDON_NAME, NS = ...
NS = NS or {}

local Motion = {}
NS.Motion = Motion

local Theme = NS.Theme

Motion.FAST, Motion.BASE, Motion.SLOW = 0.12, 0.20, 0.32   -- seconds: states, tabs and chips, panels
Motion.PRESS = 0.97                                         -- a pressed button shrinks to this scale
Motion.SMOOTHING = "OUT"

function Motion.On() return Theme.AnimationsOn() end

-- Animations are played only when the setting is on, the region can make a group and it can be seen.
local function animates(region)
	return Motion.On() and region ~= nil and region.CreateAnimationGroup ~= nil
		and not (region.IsVisible and not region:IsVisible())
end

-- The state of a region's animations: one table per region, kept out of the region itself.
local state = setmetatable({}, { __mode = "k" })
local function of(region)
	local s = state[region]
	if not s then s = {}; state[region] = s end
	return s
end

local function alphaOf(region)
	return (region.GetAlpha and region:GetAlpha()) or 1
end

-- Fades `region` to alpha `to` in `duration` seconds (BASE by default): the alpha is `to` at once, the group draws the
-- way from the old one. `done` runs once, when it ends (at once when nothing is played, and by a timer when the client
-- stops the group without saying so). Returns true when an animation was started.
function Motion.Fade(region, to, duration, done)
	duration = duration or Motion.BASE
	local s = of(region)
	if s.fade then
		s.fade.done = nil
		s.fade.group:Stop()
	end
	local from = alphaOf(region)
	region:SetAlpha(to)
	if not animates(region) or duration <= 0 then
		if done then done() end
		return false
	end
	local function finish(f)
		local cb = f.done
		f.done = nil
		if cb then cb() end
	end
	if not s.fade then
		local group = region:CreateAnimationGroup()
		local anim = group:CreateAnimation("Alpha")
		anim:SetSmoothing(Motion.SMOOTHING)
		s.fade = { group = group, anim = anim }
		group:SetScript("OnFinished", function() finish(s.fade) end)
	end
	s.fade.done = done
	s.fade.anim:SetFromAlpha(from)
	s.fade.anim:SetToAlpha(to)
	s.fade.anim:SetDuration(duration)
	s.fade.group:Play()
	if done then
		NS.Compat.After(duration + 0.1, function()
			if s.fade.done == done then finish(s.fade) end
		end)
	end
	return true
end

-- Shows a hidden region with a fade from 0 to `to` (1 by default).
function Motion.FadeIn(region, duration, to)
	region:SetAlpha(0)
	region:Show()
	return Motion.Fade(region, to or 1, duration or Motion.BASE)
end

-- Fades a region out and hides it (it is at full alpha again for the next Show).
function Motion.FadeOut(region, duration)
	return Motion.Fade(region, 0, duration or Motion.BASE, function()
		region:Hide()
		region:SetAlpha(1)
	end)
end

-- A group that moves a region that is already where it ends: first, in no time, back to where it came from, then the way to
-- the place it has. `kind` is "Translation" or "Rotation".
local function wayBack(region, kind)
	local group = region:CreateAnimationGroup()
	local back, go = group:CreateAnimation(kind), group:CreateAnimation(kind)
	back:SetOrder(1); back:SetDuration(0)
	go:SetOrder(2); go:SetSmoothing(Motion.SMOOTHING)
	return { group = group, back = back, go = go }
end

-- A panel enters: it rises `rise` points while it fades in (the dialog and the popup card, 320 ms). The frame keeps its
-- anchors and its full alpha: only the drawing starts lower and transparent. Returns true when it animates.
function Motion.Rise(frame, rise, duration)
	duration = duration or Motion.SLOW
	rise = rise or 12
	local s = of(frame)
	if s.rise then s.rise.group:Stop() end
	frame:SetAlpha(1)
	frame:Show()
	if not animates(frame) then return false end
	if not s.rise then
		local r = wayBack(frame, "Translation")
		r.clear = r.group:CreateAnimation("Alpha")   -- transparent while it is put lower
		r.clear:SetOrder(1); r.clear:SetDuration(0); r.clear:SetFromAlpha(0); r.clear:SetToAlpha(0)
		r.fade = r.group:CreateAnimation("Alpha")
		r.fade:SetOrder(2); r.fade:SetSmoothing(Motion.SMOOTHING); r.fade:SetFromAlpha(0); r.fade:SetToAlpha(1)
		s.rise = r
	end
	s.rise.back:SetOffset(0, -rise)
	s.rise.go:SetOffset(0, rise)
	s.rise.go:SetDuration(duration); s.rise.fade:SetDuration(duration)
	s.rise.group:Play()
	return true
end

-- A popup appears where it is: it grows from `fromScale` (0.85 by default) to its size while it fades in, in `duration`
-- seconds (the emote wheel: 0.15 s, ADR 0059). Shows the frame; with animations off it is simply shown at full alpha.
-- Returns true when it animates.
function Motion.PopIn(frame, duration, fromScale)
	duration = duration or Motion.FAST
	fromScale = fromScale or 0.85
	local s = of(frame)
	if s.fade then s.fade.group:Stop() end
	if s.pop then s.pop.group:Stop() end
	frame:SetAlpha(1)   -- the end state; the Alpha animation starts from 0 itself
	frame:Show()
	if not animates(frame) or duration <= 0 then return false end
	if not s.pop then
		local group = frame:CreateAnimationGroup()
		local grow = group:CreateAnimation("Scale")
		grow:SetSmoothing(Motion.SMOOTHING)
		grow:SetOrigin("CENTER", 0, 0)
		grow:SetScaleTo(1, 1)
		local fade = group:CreateAnimation("Alpha")
		fade:SetSmoothing(Motion.SMOOTHING)
		fade:SetFromAlpha(0); fade:SetToAlpha(1)
		s.pop = { group = group, grow = grow, fade = fade }
	end
	s.pop.grow:SetScaleFrom(fromScale, fromScale)
	s.pop.grow:SetDuration(duration); s.pop.fade:SetDuration(duration)
	s.pop.group:Play()
	return true
end

-- Stops every animation of a region where it is, with none of their end callbacks (a popup closed in the middle of its
-- entrance, the wheel opened again during its fade-out).
function Motion.Stop(region)
	local s = state[region]
	if not s then return end
	for _, key in ipairs({ "fade", "pop", "rise", "slide", "rotate" }) do
		if s[key] and s[key].group then
			if key == "fade" then s.fade.done = nil end
			s[key].group:Stop()
		end
	end
end

-- Turns a texture to `radians` in `duration` seconds (the arrow of a menu): the angle is set at once, the group draws the
-- turn from the old one.
function Motion.Rotate(texture, radians, duration)
	duration = duration or Motion.SLOW
	local s = of(texture)
	local from = s.angle or 0
	if s.rotate then s.rotate.group:Stop() end
	s.angle = radians
	texture:SetRotation(radians)
	if not animates(texture) or duration <= 0 or from == radians then return false end
	if not s.rotate then
		s.rotate = wayBack(texture, "Rotation")
		s.rotate.back:SetOrigin("CENTER", 0, 0)
		s.rotate.go:SetOrigin("CENTER", 0, 0)
	end
	s.rotate.back:SetRadians(from - radians)
	s.rotate.go:SetRadians(radians - from)
	s.rotate.go:SetDuration(duration)
	s.rotate.group:Play()
	return true
end

-- Moves a region by (dx, dy) in `duration` seconds (the handle of a switch, the indicator of the tabs): `place()` anchors
-- it where it ends, at once, and the group draws the way from where it was.
function Motion.Slide(region, dx, dy, duration, place)
	duration = duration or Motion.BASE
	local s = of(region)
	if s.slide then s.slide.group:Stop() end
	place()
	if not animates(region) or duration <= 0 then return false end
	if not s.slide then s.slide = wayBack(region, "Translation") end
	s.slide.back:SetOffset(-dx, -dy)
	s.slide.go:SetOffset(dx, dy)
	s.slide.go:SetDuration(duration)
	s.slide.group:Play()
	return true
end

-- The press of a button: down shrinks it to 0.97 in 120 ms and holds, up returns it in 120 ms. Hooks the mouse scripts, so
-- a widget that sets its own keeps them. Does nothing with animations off or in a client without AnimationGroups.
function Motion.Press(button, scale)
	scale = scale or Motion.PRESS
	if not button.CreateAnimationGroup then return nil end
	local down = button:CreateAnimationGroup()
	local shrink = down:CreateAnimation("Scale")
	shrink:SetScaleFrom(1, 1); shrink:SetScaleTo(scale, scale); shrink:SetDuration(Motion.FAST)
	shrink:SetSmoothing(Motion.SMOOTHING); shrink:SetOrigin("CENTER", 0, 0); shrink:SetOrder(1)
	local hold = down:CreateAnimation("Scale")   -- stays at the pressed size until the mouse is released
	hold:SetScaleFrom(scale, scale); hold:SetScaleTo(scale, scale); hold:SetDuration(30); hold:SetOrder(2)
	hold:SetOrigin("CENTER", 0, 0)
	local up = button:CreateAnimationGroup()
	local grow = up:CreateAnimation("Scale")
	grow:SetScaleFrom(scale, scale); grow:SetScaleTo(1, 1); grow:SetDuration(Motion.FAST)
	grow:SetSmoothing(Motion.SMOOTHING); grow:SetOrigin("CENTER", 0, 0)
	local s = of(button)
	s.press = { down = down, up = up }
	local function release()
		if down:IsPlaying() then
			down:Stop()
			if Motion.On() then up:Play() end
		end
	end
	button:HookScript("OnMouseDown", function(self)
		if Motion.On() and self:IsEnabled() then up:Stop(); down:Play() end
	end)
	button:HookScript("OnMouseUp", release)
	button:HookScript("OnHide", function() down:Stop(); up:Stop() end)
	return s.press
end

-- A pulse between two alphas, repeating while the region is shown (the loading skeleton). Still, at the mid alpha, with
-- animations off.
function Motion.Pulse(region, low, high, duration)
	low, high, duration = low or 0.35, high or 1, duration or 0.9
	local s = of(region)
	if not s.pulse and region.CreateAnimationGroup then
		local group = region:CreateAnimationGroup()
		group:SetLooping("BOUNCE")
		local anim = group:CreateAnimation("Alpha")
		anim:SetSmoothing("IN_OUT")
		s.pulse = { group = group, anim = anim }
	end
	local p = s.pulse or {}
	p.low, p.high = low, high
	if p.anim then
		p.anim:SetFromAlpha(low); p.anim:SetToAlpha(high); p.anim:SetDuration(duration)
	end
	function p.Start()
		if p.group and Motion.On() then
			region:SetAlpha(low)
			p.group:Play()
		else
			if p.group then p.group:Stop() end
			region:SetAlpha((low + high) / 2)
		end
	end
	function p.Stop()
		if p.group then p.group:Stop() end
		region:SetAlpha(high)
	end
	s.pulse = p
	return p
end
