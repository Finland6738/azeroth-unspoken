-- Azeroth Unspoken: the small helpers that several files used to write each for itself (CODE-2, docs/roadmap-code.md).
-- Each user keeps a local name (`local IsNumber = NS.Util.IsNumber`), so a call costs what it cost before.
-- A helper lives here only when every copy did the same thing; the ones that share a name but not a meaning
-- (InCombat, Trim, CleanText, CleanTags, the Clip of ChatGateway) stay where they are.
local ADDON, NS = ...

local Util = {}
NS.Util = Util

---A finite number: not a string, not NaN, not an infinity.
---@param v any
---@return boolean
function Util.IsNumber(v)
	return type(v) == "number" and v == v and v ~= math.huge and v ~= -math.huge
end

---`v` between `lo` and `hi`.
---@param v number
---@param lo number
---@param hi number
---@return number
function Util.Clamp(v, lo, hi)
	return math.max(lo, math.min(hi, v))
end

---The date: seconds since 1970 (`time()`), 0 where there is no such function. The global is read at each call.
---@return number
function Util.EpochNow()
	return (time and time()) or 0
end

---The clock of the session: seconds as the client counts them (`GetTime()`), 0 where there is no such function. The global
---is read at each call.
---@return number
function Util.SessionNow()
	return (GetTime and GetTime()) or 0
end

---`s` cut to `n` bytes without splitting a UTF-8 character; nil if it is not a string.
---@param s any
---@param n integer
---@return string|nil
function Util.ClipBytes(s, n)
	if type(s) ~= "string" then return nil end
	if #s <= n then return s end
	local cut = n
	while cut > 0 do
		local b = s:byte(cut + 1)
		if b and b >= 0x80 and b < 0xC0 then cut = cut - 1 else break end
	end
	return s:sub(1, cut)
end

---The empty table to read from in place of a missing one (`x or EMPTY`). Nobody writes into it: it is shared.
---A file that hands it to someone else (a field of the context, a return value of its public functions) keeps its own.
Util.EMPTY = {}
