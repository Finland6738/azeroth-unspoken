-- AzerothLib-Store-1.0: saved data with a schema number, steps from one number to the next, and defaults.
-- Lua 5.1, no dependency but LibStub.
-- Copyright (c) 2026 Finland6738. MIT License: https://github.com/Finland6738/azeroth-lib/blob/main/LICENSE
--
--   local store = LibStub("AzerothLib-Store-1.0"):Open("MyAddonDB", { schema = 2, steps = steps })
--       at the addon's own ADDON_LOADED, once: before it the saved data is not there, and all the session would be lost
--   store:Fill(defaults)          puts in store.data what is missing; what has the wrong type is set aside
--   store:SetAside(path, value)   keeps a copy of value in the list `setAside` of the data (at most 10); nil is not kept
--
--   options
--     schema       required: the number this version of the addon writes, 1 or more
--     steps        steps[n](data, store) changes data of schema n - 1 into n, in place
--     field        where the number is: "schema", or a path such as "global.schema"
--     unnumbered   the schema of data without a number (0), or with a damaged one (without it that data is not touched)
--     check        check(new, old), two copies, after the steps: anything but true is a failure; a second result says why
--     within       another store: the name is then a table in its data, with a number of its own
--   store
--     data         the table to work on, always; never the global
--     readOnly     nil, or why nothing will be saved: "newer", "damaged", "failed"
--     why          after "failed", what happened
--     found, schema, fresh, problems = { { kind = "number" | "type" | "dropped", path, message } }
--
-- Rules (docs/adr/0010):
--   * data that is newer, damaged, or whose migration failed is never written: store.data is then a copy;
--   * the saved table is written after everything else went well, and either whole or not at all;
--   * nothing a step, a check or the defaults hold is shared with the data afterwards;
--   * what is in the file never raises; wrong arguments raise in the caller's line;
--   * the module keeps no list of stores, and does nothing at logout.
local MAJOR, MINOR = "AzerothLib-Store-1.0", 1
local lib = LibStub:NewLibrary(MAJOR, MINOR)
if not lib then return end

local type, tostring, next, ipairs, pcall, xpcall, error = type, tostring, next, ipairs, pcall, xpcall, error
local setmetatable, getmetatable, rawequal, rawget, rawset = setmetatable, getmetatable, rawequal, rawget, rawset
local gmatch, match, tremove, floor, huge = string.gmatch, string.match, table.remove, math.floor, math.huge

local MAX_ASIDE = 10        -- values kept in the list `setAside`
local MAX_PROBLEMS = 50
local PLAIN = { string = true, number = true, boolean = true }

-- A newer MINOR fills the same table again, so the stores already open get its code.
lib.prototype = lib.prototype or {}
lib.meta = lib.meta or { __index = lib.prototype }
-- A store has, besides the fields above: field; parts = names opened with `within` in its data; filled = names given to
-- Fill; migrating = true while its steps run
local Store = lib.prototype

---------------------------------------------------------------------------------------------------------------------
-- Values
---------------------------------------------------------------------------------------------------------------------
local function says(check, value, wanted) return check(value) == wanted end

-- Written the same in every module (docs/STRUCTURE.md): a check that raises, or answers anything but yes or no, means secret.
local function isSecret(value)
	local kind = type(value)
	if kind == "nil" then return false end
	if issecretvalue ~= nil then
		local ok, yes = pcall(says, issecretvalue, value, false)
		if not (ok and yes) then return true end
	end
	if canaccessvalue ~= nil then
		local ok, yes = pcall(says, canaccessvalue, value, true)
		if not (ok and yes) then return true end
	end
	if kind == "table" and canaccesstable ~= nil then
		local ok, yes = pcall(says, canaccesstable, value, true)
		if not (ok and yes) then return true end
	end
	return false
end

local function finite(n) return n == n and n ~= huge and n ~= -huge end

local function whole(n) return type(n) == "number" and finite(n) and n >= 0 and n == floor(n) end

-- An error, or a reason somebody gave, as a text.
local function words(value)
	if isSecret(value) then return "<secret>" end
	local ok, text = pcall(tostring, value)
	return ok and type(text) == "string" and text or "an error without a text"
end

-- The two answers of `copy` for what cannot be saved.
local function refuse(path, what) error((path == "" and "the data" or path) .. ": " .. what, 0) end
local function name(_, _, value) return type(value) end

-- A copy of `value`, tables included; a table met twice becomes two, as in the file. Without `odd` it is copied as it is.
-- With it, what the client cannot save is given to odd(path, what, value), whose answer takes its place; such a key is
-- left out. With `name` a number that is not finite becomes a text. `made`: the tables around this one -> their copies.
local function copy(value, odd, path, made)
	if odd and isSecret(value) then return odd(path, "a secret value", value) end
	local kind = type(value)
	if kind ~= "table" then
		if odd and not PLAIN[kind] then return odd(path, "a " .. kind, value) end
		if odd == name and kind == "number" and not finite(value) then return tostring(value) end
		return value
	end
	if made[value] then
		if odd then return odd(path, "a table inside itself", value) end
		return made[value]
	end
	local out = {}
	made[value] = out
	for k, v in next, value do
		if not odd then
			out[k] = type(v) == "table" and copy(v, nil, path, made) or v
		elseif isSecret(k) then
			odd(path, "a key that is a secret value", k)
		elseif not PLAIN[type(k)] then
			odd(path, "a key that is a " .. type(k), k)
		else
			local inner = path
			if not PLAIN[type(v)] then inner = (path == "" and "" or path .. ".") .. tostring(k) end
			out[k] = copy(v, odd, inner, made)
		end
	end
	made[value] = nil
	return out
end

-- The same content. Only for values that `copy` went through with `name`: nothing secret, no table inside itself.
local function same(a, b)
	if type(a) ~= "table" or type(b) ~= "table" then return a == b or (a ~= a and b ~= b) end
	for k, v in next, a do if not same(v, b[k]) then return false end end
	for k in next, b do if a[k] == nil then return false end end
	return true
end

local function problem(store, kind, path, message)
	if #store.problems < MAX_PROBLEMS then store.problems[#store.problems + 1] = { kind = kind, path = path, message = message } end
end

---------------------------------------------------------------------------------------------------------------------
-- Set aside
---------------------------------------------------------------------------------------------------------------------
-- True for a list this module made: { { path, value }, ... } and nothing else.
local function isAside(list)
	if type(list) ~= "table" then return false end
	local n = 0
	for _ in next, list do n = n + 1 end
	for i = 1, n do
		if type(list[i]) ~= "table" or type(list[i].path) ~= "string" then return false end
	end
	return true
end

function Store:SetAside(path, value)
	if type(path) ~= "string" then error(MAJOR .. ": SetAside: the path must be a text", 2) end
	if type(value) == "nil" then return end
	local ok, kept = pcall(copy, value, name, "", {})
	if not ok then kept = type(value) end      -- a table that cannot be gone through
	local data = self.data
	local list = data.setAside
	-- the whole data, or a copy of it: without this list, or each time would double the file
	if type(kept) == "table" and list ~= nil and (rawequal(value, data) or same(kept.setAside, list)) then kept.setAside = nil end
	if list == nil then
		list = {}
	elseif not isAside(list) then
		list = { { path = "setAside", value = list } }      -- something else was there under this name
	end
	data.setAside = list
	-- the same value for the same path is kept once: what is wrong at every login does not push the others out
	for _, entry in ipairs(list) do
		if entry.path == path and same(entry.value, kept) then return end
	end
	list[#list + 1] = { path = path, value = kept }
	if #list > MAX_ASIDE then
		local oldest = tremove(list, 1).path
		problem(self, "dropped", oldest, ("more than %d values were set aside: the oldest was dropped"):format(MAX_ASIDE))
	end
end

---------------------------------------------------------------------------------------------------------------------
-- The number
---------------------------------------------------------------------------------------------------------------------
-- What is at `field`, the table that holds it and its key there. Nothing when a table on the way is missing; false alone
-- when something else stands in its place.
local function numberIn(data, field)
	local holder, key
	for part in gmatch(field, "[^.]+") do
		if data == nil then return nil end
		if type(data) ~= "table" then return false end
		holder, key, data = data, part, data[part]
	end
	return data, holder, key
end

local function writeNumber(store, field, schema)
	local at, path = store.data, ""
	for part, more in gmatch(field, "([^.]+)(%.?)") do
		if more == "" then
			at[part] = schema
			return
		end
		path = path .. part
		if type(at[part]) ~= "table" then
			store:SetAside(path, at[part])
			at[part] = {}
		end
		at, path = at[part], path .. "."
	end
end

---------------------------------------------------------------------------------------------------------------------
-- Fill
---------------------------------------------------------------------------------------------------------------------
-- `defaults` is a copy made for this call: its tables go into the data as they are.
local function fill(store, data, defaults, prefix)
	for k, default in next, defaults do
		local value, path = data[k], prefix .. tostring(k)
		local kind, wanted = type(value), type(default)
		if kind == "nil" then
			data[k] = default
		elseif kind ~= wanted or isSecret(value) or (kind == "number" and not finite(value) and value ~= default) then
			store:SetAside(path, value)
			data[k] = default
			problem(store, "type", path, ("a %s that cannot be used, where a %s was expected"):format(kind, wanted))
		elseif kind == "table" and default[1] == nil then      -- a list is given whole or not at all
			fill(store, value, default, path .. ".")
		end
	end
end

function Store:Fill(defaults)
	if type(defaults) ~= "table" then error(MAJOR .. ": Fill: the defaults must be a table", 2) end
	if defaults.setAside ~= nil then error(MAJOR .. ": Fill: the name setAside belongs to the module", 2) end
	local ok, own = pcall(copy, defaults, refuse, "", {})
	if not ok then error(MAJOR .. ": Fill: the defaults cannot be saved: " .. words(own), 2) end
	local number, holder, key = numberIn(own, self.field)
	if number ~= nil and not whole(number) then
		error(MAJOR .. ": Fill: " .. self.field .. " is the place of the number of the data, not of a default", 2)
	end
	if holder then holder[key] = nil end
	for part in next, self.parts do own[part] = nil end      -- a part has its own store, and may be newer
	if not self.migrating then
		for given in next, own do self.filled[given] = true end
	end
	fill(self, self.data, own, "")
	-- a reset that emptied the data took the number too: without it all the steps would run again on today's data
	if not self.readOnly and not self.migrating then writeNumber(self, self.field, self.schema) end
end

---------------------------------------------------------------------------------------------------------------------
-- Migration
---------------------------------------------------------------------------------------------------------------------
local function tell(err) geterrorhandler()(err) end

-- fn(a, b): true and what it returned, or false and the text of its error, which goes to the game's error handler too.
local function run(fn, a, b)
	local text
	local ok, first, second = xpcall(function() return fn(a, b) end, function(err)
		text = words(err)
		if geterrorhandler then pcall(tell, err) end
		return text
	end)
	if ok then return true, first, second end
	return false, text or words(first)
end

-- Makes `into` hold what `from` holds. The new values first: only a key that was not there can need memory, so this may
-- raise only in the first loop, when no key is gone yet.
local function write(into, from)
	for k, v in next, from do rawset(into, k, v) end
	for k in next, into do
		if rawget(from, k) == nil then rawset(into, k, nil) end
	end
end

-- The same, whole or not at all: true, or false when the client had no memory left. Going back needs none.
local function replace(saved, result)
	local before = {}
	for k, v in next, saved do before[k] = v end
	if pcall(write, saved, result) then return true end
	write(saved, before)
	return false
end

-- Brings `saved` from schema `from` to today's. Returns nothing, or why it could not: `saved` is then as it was.
local function migrate(store, saved, from, field, schema, steps, check)
	local data = copy(saved, nil, "", {})
	store.data = data
	local number, holder = numberIn(data, field)
	if holder and number ~= nil and not whole(number) then store:SetAside(field, number) end
	for n = from + 1, schema do
		local step = steps and steps[n]
		if type(step) ~= "function" then return ("step %d: missing"):format(n) end
		local ok, text = run(step, data, store)
		if not ok then return ("step %d: %s"):format(n, text) end
		if store.data ~= data then return ("step %d: store.data was replaced; change the table in place"):format(n) end
	end
	writeNumber(store, field, schema)
	-- a copy goes into the file: whoever kept a table of `data` does not hold the saved one, and `check` cannot change it
	local ok, result = pcall(copy, data, refuse, "", {})
	if not ok then return "result: " .. words(result) end
	if check then
		local _, text = run(function()
			local yes, reason = check(data, copy(saved, nil, "", {}))
			return yes ~= true and (reason == nil and "the answer was not true" or words(reason)) or nil
		end)
		if text then return "check: " .. text end
	end
	if not replace(saved, result) then return "result: no memory left to write it" end
end

---------------------------------------------------------------------------------------------------------------------
-- Open
---------------------------------------------------------------------------------------------------------------------
local SAVED = { ["nil"] = true, string = true, number = true, boolean = true, table = true }

-- level 3: the error names the line that called Open
local function need(yes, text)
	if not yes then error(MAJOR .. ": Open: " .. text, 3) end
end

function lib:Open(global, options)
	need(type(global) == "string" and global ~= "", "the name of the saved variable must be a text")
	need(type(options) == "table", "it needs a table of options")
	local schema, steps, field, unnumbered = options.schema, options.steps, options.field or "schema", options.unnumbered
	local check, within = options.check, options.within
	need(whole(schema) and schema >= 1, "schema must be a whole number of 1 or more")
	need(steps == nil or type(steps) == "table", "steps must be a table of functions")
	need(type(field) == "string" and not ("." .. field .. "."):find("..", 1, true), "field must be a name, or names joined by dots")
	need(unnumbered == nil or (whole(unnumbered) and unnumbered <= schema), "unnumbered must be a whole number, not above schema")
	need(match(field, "^[^.]+") ~= "setAside", "the name setAside belongs to the module")
	need(check == nil or type(check) == "function", "check must be a function")
	if within ~= nil then
		need(type(within) == "table" and getmetatable(within) == lib.meta, "within must be a store")
		need(global ~= "setAside", "the name setAside belongs to the module")
		need(global ~= match(within.field, "^[^.]+"), "the outer data has its number at " .. within.field)
		need(not within.migrating, "a part cannot be opened inside a step, whose data is a copy")
		need(within.parts[global] or not within.filled[global], "open the part " .. global .. " before Fill gives it defaults")
	end
	local root = within and within.data or _G
	local saved = root[global]
	need(SAVED[type(saved)], global .. " is a " .. type(saved) .. ", not a saved variable")

	local isTable = type(saved) == "table"
	local store = setmetatable({ schema = schema, field = field, fresh = saved == nil or (isTable and next(saved) == nil), problems = {},
		parts = {}, filled = {} }, lib.meta)
	if not isTable and saved ~= nil then
		problem(store, "type", "", ("the saved variable is a %s, not a table"):format(type(saved)))
	end

	if store.fresh or (not isTable and unnumbered) then      -- nothing to bring up: only the number
		store.data = isTable and saved or {}
		if not isTable then store:SetAside("", saved) end
		writeNumber(store, field, schema)
		root[global] = store.data
	elseif not isTable then
		store.readOnly = "damaged"
	else
		local number, from = numberIn(saved, field), nil
		if whole(number) then
			store.found, from = number, number
		else
			from = unnumbered or (number == nil and 0 or nil)
			if number ~= nil then problem(store, "number", field, "the number is there, and is not a whole number of 0 or more") end
		end
		if not from then
			store.readOnly = "damaged"
		elseif from > schema then
			store.readOnly = "newer"
		elseif store.found == schema then
			store.data = saved
		else
			local noted = #store.problems
			store.migrating = true
			store.why = migrate(store, saved, from, field, schema, steps, check)
			store.migrating, store.schema, store.readOnly = nil, schema, nil      -- whatever a step did with them
			if store.why then
				store.readOnly = "failed"
				for i = #store.problems, noted + 1, -1 do store.problems[i] = nil end      -- they tell of a copy thrown away
			else
				store.data = saved
			end
		end
	end
	if store.readOnly then store.data = isTable and copy(saved, nil, "", {}) or {} end

	if within then
		within.parts[global] = true
		-- the addon is too old for the data around the part: that comes before anything else to say
		if within.readOnly == "newer" then
			store.readOnly = "newer"
		elseif within.readOnly and not store.readOnly then
			store.readOnly, store.why = within.readOnly, within.why
		end
	end
	return store
end
