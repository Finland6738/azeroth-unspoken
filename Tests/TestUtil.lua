-- Tests of Core/Util.lua (CODE-2): the helpers that many files share, each at its limits. Tests/compare_versions.py does
-- not see a mistake in ClipBytes nor in the lower limit of Clamp, so they are checked here.
local NS = ...
local U = NS.Util

T.run("Util.IsNumber: a finite number and nothing else", function()
	for _, v in ipairs({ 0, -1, 1.5, -1e300, 1e300 }) do T.eq(U.IsNumber(v), true, "a number: " .. v) end
	T.eq(U.IsNumber(0 / 0), false, "not NaN")
	T.eq(U.IsNumber(math.huge), false, "not infinity")
	T.eq(U.IsNumber(-math.huge), false, "not minus infinity")
	T.eq(U.IsNumber("1"), false, "not a string")
	T.eq(U.IsNumber(nil), false, "not nil")
end)

T.run("Util.Clamp: both limits", function()
	T.eq(U.Clamp(-5, 0, 10), 0, "below the lower limit")
	T.eq(U.Clamp(15, 0, 10), 10, "above the upper limit")
	T.eq(U.Clamp(7, 0, 10), 7, "between the two")
	T.eq(U.Clamp(0, 0, 10), 0, "on the lower limit")
	T.eq(U.Clamp(10, 0, 10), 10, "on the upper limit")
end)

-- the bytes outside ASCII as numbers: half a character cannot be printed in the message of a failure
local function Clip(s, n)
	local cut = U.ClipBytes(s, n)
	return cut and (cut:gsub("[\128-\255]", function(c) return "<" .. c:byte() .. ">" end))
end

T.run("Util.ClipBytes: at most n bytes, never half a character", function()
	T.eq(Clip("abcdef", 6), "abcdef", "as long as the limit: whole")
	T.eq(Clip("abcdef", 5), "abcde", "one byte over: one byte less")
	T.eq(Clip("citt\195\160", 6), "citt<195><160>", "a two-byte character that fits")
	T.eq(Clip("citt\195\160", 5), "citt", "a two-byte character that does not fit goes whole")
	T.eq(Clip("ab\226\128\153cd", 4), "ab", "a three-byte character, cut inside")
	T.eq(Clip("ab\226\128\153cd", 5), "ab<226><128><153>", "a three-byte character, cut after it")
	T.eq(Clip("\195\160", 1), "", "nothing fits")
	T.eq(Clip(nil, 5), nil, "not a string")
	T.eq(Clip(12, 5), nil, "a number is not a string")
end)

T.run("Util: the date and the clock of the session read two different functions, at each call", function()
	local time0, GetTime0 = time, GetTime
	time, GetTime = function() return 1700000000 end, function() return 42.5 end
	local date, clock = U.EpochNow(), U.SessionNow()
	time, GetTime = nil, nil
	local noDate, noClock = U.EpochNow(), U.SessionNow()
	time, GetTime = time0, GetTime0
	T.eq(date, 1700000000, "the date comes from time()")
	T.eq(clock, 42.5, "the clock of the session comes from GetTime()")
	T.eq(noDate, 0, "0 without time()")
	T.eq(noClock, 0, "0 without GetTime()")
end)

T.run("Util.EMPTY: empty after everything has loaded", function()
	T.eq(next(U.EMPTY), nil, "nobody wrote into it")
end)
