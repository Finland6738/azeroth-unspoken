-- AzerothLib-Jobs-1.0: long work cut into slices, so that no frame of the game waits for it. Lua 5.1, no dependency but
-- LibStub.
-- Copyright (c) 2026 Finland6738. MIT License: https://github.com/Finland6738/azeroth-lib/blob/main/LICENSE
--
--   local jobs = LibStub("AzerothLib-Jobs-1.0"):New("MyAddon", opts)
--   jobs:Run(fn [, key [, options]])     runs fn(yield), now when the frame has room, else in the next frames
--       returns a handle, or nil when the client has no frames: fn is then neither kept nor run. Wrong arguments raise.
--   yield()                              inside fn, between two units of work: gives way when the time of the frame is over
--   yield(seconds)                       gives way in any case, for that long at least; 0 is the next frame
--   handle:Cancel()                      -> true when it was not over: nothing of it runs after its next yield
--   handle:Waiting()                     -> true until it has ended
--   jobs:Cancel(key), jobs:Waiting(key)  the same for the jobs with a key: the one that has begun and the one behind it
--   jobs:Count()                         how many have not ended
--   jobs:SetPaused(group, paused)        true: the jobs of that group stop, and cost no frame anything; false: they go on
--   jobs:SetMaxMs(ms)                    changes the option maxMs of New, from the next slice on; nil takes it away
--   jobs:DebugLines(), jobs.errors, jobs.errorCount
--
--   options (all optional):
--     priority     a number, 0 when not given: the higher goes first, among the jobs of this object
--     combat       true: works in combat too, with a smaller limit. The others wait for its end
--     group        any value but NaN: the group of the job, for jobs:SetPaused
--   opts (all optional):
--     hold         fn(key, options) -> true: this job does not work now. Asked again after half a second at most
--     maxMs        ms of each frame this addon takes at most, a number above 0. It only lowers the limit that all share
--     onError      fn(err, key, stack)
--     cleanError   fn(err) -> the text kept in jobs.errors
--     quietErrors  true: errors never go to the game's error handler, only to jobs.errors and onError
--     onMeasure    fn(ms, key, fn), after each slice; not called where the client has no debugprofilestop
--
-- Rules (docs/adr/0011, 0015 for maxMs and for the frames in which nothing may run, 0016 for the groups):
--   * one limit for each frame, shared by all the addons: LIMIT ms, COMBAT ms in a fight. A frame is held for the limit and
--     one unit of work at most, so the units must be small;
--   * the addon that has used the least time goes first, so none waits for ever. Objects with one name are one addon;
--   * maxMs belongs to the name too: the last one set counts for all its objects. What it leaves of a frame is for the others;
--   * a frame in which no waiting job may run looks at none of them: it asks the client for the time and for combat, no more;
--   * one key, one job that waits: a newer one gives it its fn. One that has begun is not replaced, the newer waits behind;
--   * the jobs of a paused group are in no list that a frame looks at. They come back to their place: priority, then age;
--   * a job that raises stops no other; each distinct error text goes once to the game's error handler;
--   * Lua 5.1 cannot give way from inside a pcall, a metamethod or an iterator in C: that is an error with kind = "yield";
--   * no clock in the client: one unit for each frame.
local MAJOR, MINOR = "AzerothLib-Jobs-1.0", 2
local lib = LibStub:NewLibrary(MAJOR, MINOR)
if not lib then return end

local type, tostring, ipairs, pairs, pcall, error, max, min, huge = type, tostring, ipairs, pairs, pcall, error, math.max, math.min, math.huge
local setmetatable, getmetatable, tinsert, tremove = setmetatable, getmetatable, table.insert, table.remove
local create, resume, status, running, giveWay = coroutine.create, coroutine.resume, coroutine.status, coroutine.running, coroutine.yield

local LIMIT = 4            -- ms of work in a frame, of all the addons together
local COMBAT = 1           -- the same in combat, for the jobs that ask for it
local LOOK = 0.5           -- seconds until a job that is held is looked at again
local SAME = 50            -- looks at the clock in a frame that may say the same time: it is coarse, or it stands
local LEAST = 0.01         -- ms that a slice counts at least: with a clock that says 0 a frame ends all the same
local MAX_ERRORS = 10      -- errors kept in jobs.errors
local MAX_LENGTH = 160     -- characters kept of each
local MAX_NAME = 48        -- bytes a name may take, in the lines of DebugLines
local MAX_REPORTED = 50    -- distinct texts sent to the game's handler: a text with a changing value cannot flood it

-- What a newer MINOR finds and goes on with. It fills the method tables again, and what has begun calls lib._Yield.
lib.prototype = lib.prototype or {}
lib.meta = lib.meta or { __index = lib.prototype }
lib.handlePrototype = lib.handlePrototype or {}
lib.handleMeta = lib.handleMeta or { __index = lib.handlePrototype }
lib.busy = lib.busy or {}       -- the addons that have jobs
lib.used = lib.used or {}       -- name of an addon -> ms it has used, to share the frames
lib.top = lib.top or 0          -- the highest of them
lib.floor = lib.floor or 0      -- what the addon that worked last had used: who comes back starts from here
lib.own = lib.own or {}         -- name of an addon with maxMs -> { max = ms, spent = ms, frame, at }: what it used, and in which frame
lib.frames = lib.frames or 0    -- how many frames were begun; one in which all the addons rest is not
lib.time = lib.time or 0        -- seconds until this frame, those of the rests included
lib.spent = lib.spent or 0      -- ms of work in this frame
lib.limit = lib.limit or 0      -- the limit of this frame
-- lib.at: GetTime of this frame. lib.timed: it rose since the frame before. lib.seen: GetTime of a rest. lib.drawn: the OnUpdate has run. lib.fighting.
-- lib.clock: nil when it cannot be trusted. lib.stood: its reading when the frame began. lib.from: its latest reading.
-- lib.same: how often in this frame it did not rise. lib.working: jobs are chosen or run. lib.current: the job that runs,
-- which goes on until the clock is at lib.til
-- A job, which is its handle: { owner, fn, key, options, priority, combat, group, number, waiting, co, slices, yield, after, asked, told }
-- One that waits has those up to `waiting`: eight, without `combat`. A ninth doubles the memory of its table.
-- An addon rests when none of its jobs may run before lib.time is past `wake`, or a fight begins or ends (`fought`), or its list
-- changes. The length of the list, `count`, shows also what a function of MINOR 1 did that an addon has kept in a local.
local Jobs, Handle = lib.prototype, lib.handlePrototype

-- The limit of an addon, nil or math.huge for none. It raises in the line that called the function that called it.
local function setLimit(name, ms, what)
	if ms ~= nil and not (type(ms) == "number" and ms > 0) then error(MAJOR .. ": " .. what .. " must be a number above 0", 3) end
	local own = ms and ms < huge and (lib.own[name] or { spent = 0 }) or nil
	if own then own.max = ms end
	lib.own[name] = own
end

function lib:New(name, opts)
	if type(name) ~= "string" or name == "" then error(MAJOR .. ": New: the name of the addon must be a text", 2) end
	if opts ~= nil and type(opts) ~= "table" then error(MAJOR .. ": New: the options must be a table", 2) end
	opts = opts or {}
	if opts.hold ~= nil and type(opts.hold) ~= "function" then error(MAJOR .. ": New: hold must be a function", 2) end
	if opts.maxMs ~= nil then setLimit(name, opts.maxMs, "New: maxMs") end
	return setmetatable({
		name = name,
		list = {},                   -- the jobs that have not ended and are not paused, the first to run first
		paused = {},                 -- group -> its jobs in the same order, only while it is paused; nil in an object of MINOR 1
		newest = 0,                  -- the number of its newest job: they count up. nil in an object of MINOR 1 too
		queued = {}, begun = {},     -- key -> the job that has not begun, and the one that has
		errors = {}, errorCount = 0,
		reported = {}, reportedCount = 0,
		place = nil,                 -- in `list`, the last job looked at when `hold` took all the time of a frame
		wake = nil,                  -- while the addon rests, until when; nil: the jobs must be looked at
		fought = nil, count = nil,   -- with it: whether there was a fight, and how many jobs were looked at
		look = nil,                  -- lib.time at which the jobs that `hold` holds are asked for again, all together
		hold = opts.hold, onError = opts.onError, cleanError = opts.cleanError, quietErrors = opts.quietErrors,
		onMeasure = opts.onMeasure,
	}, lib.meta)
end

---------------------------------------------------------------------------------------------------------------------
-- Errors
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

-- The text kept of an error, never more than MAX_LENGTH. A secret one is neither measured nor used as a key.
local function textOf(self, err)
	local ok, text = true, nil
	if self.cleanError then ok, text = pcall(self.cleanError, err) end
	if not ok or type(text) ~= "string" then
		if isSecret(err) then return "<secret>" end
		ok, text = pcall(tostring, err)
		if not ok or type(text) ~= "string" then return "<an error without a text>" end
	end
	if isSecret(text) then return "<secret>" end
	return text:sub(1, MAX_LENGTH)
end

-- A message as DebugLines shows it. One that was cut may end in half a name or half a link: a report made of these lines could not hide
-- it, so the last word goes, or the last bytes of a word too long to be a name, and a link without its end.
local function shown(text)
	if #text < MAX_LENGTH then return text end
	local word = #text:match("[^ \t\n]*$")
	if word > MAX_NAME then word = #text:match("[A-Za-z0-9#'\128-\255-]*$") end
	text = text:sub(1, #text - min(word, MAX_NAME)):gsub("[\192-\255][\128-\191]*$", "")
	local link = text:match("^.*()|H")
	if link and not text:find("|h.-|h", link) then text = text:sub(1, link - 1) end
	return (text:gsub("[ \t\n]+$", ""))
end

local function tell(err) geterrorhandler()(err) end

-- Keeps an error and tells whoever wants to know. It never raises. co: the coroutine that holds the stack of the error.
local function record(self, err, key, kind, co)
	local text = textOf(self, err)
	self.errorCount = self.errorCount + 1
	tinsert(self.errors, { key = key, message = text, kind = kind })
	if #self.errors > MAX_ERRORS then tremove(self.errors, 1) end
	if self.onError then
		local had, stack = false, nil
		if co and debugstack then had, stack = pcall(debugstack, co) end
		pcall(self.onError, err, key, had and stack or nil)
	end
	if self.quietErrors or not geterrorhandler then return end
	if not self.reported[text] and self.reportedCount < MAX_REPORTED then
		self.reported[text], self.reportedCount = true, self.reportedCount + 1
		pcall(tell, err)
	end
end

local INSIDE = "yield() was called inside a pcall, a metamethod or an iterator in C: the job could not give way"

local function misuse(job, text)
	if job.told then return end
	job.told = true
	record(job.owner, text, job.key, "yield")
end

---------------------------------------------------------------------------------------------------------------------
-- What waits
---------------------------------------------------------------------------------------------------------------------
local function take(list, what)
	for at, entry in ipairs(list) do
		if entry == what then tremove(list, at) return end
	end
end

-- The jobs of the group of this one, while it is paused; else nil.
local function pausedWith(job)
	local paused = job.owner.paused
	return paused and paused[job.group]
end

-- Puts a job in its place in one of the lists of its addon, `at` or before it, and returns that place.
local function put(list, job, at)
	local self, other = job.owner, list[at - 1]
	if #list == 0 and list == self.list then      -- an addon without jobs rests
		if #lib.busy == 0 then lib.floor = lib.top end      -- nobody was waiting: the same as in lib._Update
		tinsert(lib.busy, self)
		self.wake, self.fought, self.count = huge, lib.fighting, 0
		lib.frame:Show()
	end
	-- one of MINOR 1 has no number: it is older
	while other and (other.priority < job.priority or other.priority == job.priority and (other.number or 0) > job.number) do
		at = at - 1
		other = list[at - 1]
	end
	tinsert(list, at, job)
	return at
end

local function enter(job)
	local self, list = job.owner, pausedWith(job) or job.owner.list
	self.newest = (self.newest or 0) + 1
	job.number = self.newest
	put(list, job, #list + 1)
	if job.key ~= nil then self.queued[job.key] = job end
	job.waiting = true
end

-- The list of an addon has lost jobs: another may run now, or there is none.
local function shrunk(self)
	self.wake = nil
	if #self.list == 0 then take(lib.busy, self) end
	if #lib.busy == 0 then lib.frame:Hide() end
end

local function leave(job)
	local self, key = job.owner, job.key
	job.waiting = false
	take(pausedWith(job) or self.list, job)
	if key ~= nil then
		if self.queued[key] == job then self.queued[key] = nil end
		if self.begun[key] == job then self.begun[key] = nil end
	end
	shrunk(self)
end

function Handle:Cancel()
	if not self.waiting then return false end
	leave(self)
	if lib.current == self then lib.til = -huge end      -- its next yield does not come back
	return true
end

function Handle:Waiting() return self.waiting end

local function isHandle(what) return type(what) == "table" and getmetatable(what) == lib.handleMeta end

function Jobs:Cancel(key)
	if key == nil then return false end
	if isHandle(key) then return key.owner == self and key:Cancel() end
	local begun, queued = self.begun[key], self.queued[key]
	if queued then queued:Cancel() end
	if begun then begun:Cancel() end
	return begun ~= nil or queued ~= nil
end

function Jobs:Waiting(key)
	if key == nil then return false end
	if isHandle(key) then return key.owner == self and key.waiting end
	return self.begun[key] ~= nil or self.queued[key] ~= nil
end

function Jobs:Count()
	local n = #self.list
	for _, jobs in pairs(self.paused or {}) do n = n + #jobs end
	return n
end

function Jobs:SetPaused(group, paused)
	if group == nil or group ~= group then error(MAJOR .. ": SetPaused: the group must be a value, and not NaN", 2) end
	self.paused = self.paused or {}
	local list, jobs = self.list, self.paused[group]
	if not jobs == not paused then return end
	if paused then
		jobs = {}
		self.paused[group] = jobs
		local kept = 0
		for at = 1, #list do
			local job = list[at]
			list[at] = nil
			if pausedWith(job) then
				jobs[#jobs + 1] = job
				if lib.current == job then lib.til = -huge end      -- it gives way at its next yield
			else
				kept = kept + 1
				list[kept] = job
			end
		end
		if #jobs > 0 then shrunk(self) end
	else
		self.paused[group] = nil
		local place = #list + 1      -- both lists are in order: from the last to the first, one walk is enough
		for at = #jobs, 1, -1 do place = put(list, jobs[at], place) end
	end
	self.place = nil
end

function Jobs:SetMaxMs(ms)
	setLimit(self.name, ms, "SetMaxMs: the ms")
end

---------------------------------------------------------------------------------------------------------------------
-- The frame and its limit
---------------------------------------------------------------------------------------------------------------------
-- What a function of the client answers, or nil when it is missing, raises, or gives a secret value.
local function ask(fn)
	if type(fn) ~= "function" then return nil end
	local ok, answer = pcall(fn)
	if ok and not isSecret(answer) then return answer end
end

local function inFight() return ask(InCombatLockdown) and true or false end

-- A clock that says the same as in the frame before stands still: with it a job would never give way.
-- elapsed: of the OnUpdate, for a client without GetTime. What passed before a frame is no part of the wait of its jobs.
local function newFrame(time, elapsed)
	local passed = type(time) == "number" and type(lib.at) == "number" and time - lib.at or 0
	lib.timed = passed > 0 and passed < huge
	if not lib.timed then passed = type(elapsed) == "number" and elapsed > 0 and elapsed or 0.01 end
	lib.time = lib.time + passed
	local ms = ask(debugprofilestop)
	lib.clock = type(ms) == "number" and ms == ms and ms ~= lib.stood and debugprofilestop or nil
	lib.stood = ms
	lib.fighting = inFight()
	lib.frames = lib.frames + 1
	lib.at, lib.spent, lib.limit, lib.same = time, 0, lib.fighting and COMBAT or LIMIT, 0
end

-- False when the clock went back, because somebody started it again, or when it stands.
local function rises(ms)
	if ms > lib.from then lib.from = ms return true end
	if ms == lib.from and lib.same < SAME then lib.same = lib.same + 1 return true end
	return false
end

-- What an addon with a limit of its own has used in this frame. `at` too: MINOR 1 does not count the frames it begins.
local function spentBy(own) return own.frame == lib.frames and own.at == lib.at and own.spent or 0 end

-- The ms this addon may still use in this frame, by its own limit alone.
local function left(self)
	local own = lib.own[self.name]
	return own and own.max - spentBy(own) or huge
end

local function used(self) return max(lib.used[self.name] or 0, lib.floor) end

-- What passed since `before` is taken from this frame and written to the addon. A time that is not known is a whole limit.
local function pay(self, before)
	local now = lib.clock and lib.clock()
	local ms = now and rises(now) and now - before or lib.limit
	if not (ms < huge) then ms = lib.limit end
	ms = max(ms, LEAST)
	lib.used[self.name] = used(self) + ms
	lib.top = max(lib.top, lib.used[self.name])
	lib.spent = lib.spent + ms
	local own = lib.own[self.name]
	if own then own.spent, own.frame, own.at = spentBy(own) + ms, lib.frames, lib.at end
	return now
end

local function isHeld(hold, key, options) return hold(key, options) and true or false end

-- A job of this addon waits until then: the addon rests no longer.
local function restUntil(self, time)
	if self.wake and time < self.wake then self.wake = time end
end

-- One that waits for the end of the fight, or for the job before it with its key, has no time of its own: that change ends the rest.
local function ready(job)
	local self, key = job.owner, job.key
	if lib.fighting and not job.combat then return false end
	if job.after and lib.time <= job.after then
		restUntil(self, job.after)
		return false
	end
	if key ~= nil and not job.co and self.begun[key] then return false end
	if self.hold then
		local before = lib.from
		local ok, held = pcall(isHeld, self.hold, key, job.options)
		if lib.clock then pay(self, before) end
		if not ok then record(self, held, key)      -- and it works: held for ever would be lost
		elseif held then
			-- together with those held already: jobs that came one by one would each want a look at the whole list
			if not self.look or lib.time >= self.look then self.look = lib.time + LOOK end
			job.after = self.look
			restUntil(self, job.after)
			return false
		end
	end
	job.after = nil
	return job.waiting and not pausedWith(job)
end

-- True when all the addons rest in this frame; then what GetTime said, if it was asked. The seconds are not added here: the next
-- frame that works adds them all, from lib.at. So with a GetTime that is missing or stands nobody rests, and each frame looks.
local function allRest()
	local busy, wake, fought = lib.busy, huge, nil
	if not lib.timed then return false end
	for at = 1, #busy do
		local addon = busy[at]
		local till = addon.wake
		if not till or till <= lib.time or addon.count ~= #addon.list or at > 1 and addon.fought ~= fought then return false end
		if till < wake then wake = till end
		fought = addon.fought
	end
	if inFight() ~= fought then return false end
	if wake == huge then return true end      -- no job waits for a time
	local time = ask(GetTime)
	if type(time) ~= "number" or time < lib.at or time == lib.seen then return false, time end
	lib.seen = time      -- the same in two frames: it stands
	return lib.time + time - lib.at <= wake, time
end

local function toTheEnd(self)
	if #self.list == 0 then return end
	take(lib.busy, self)
	tinsert(lib.busy, self)
end

-- The job to run now, or nil: of the addon that has used the least time, the first that can work. `hold` may change the
-- lists meanwhile, and when it takes all the time, of the frame or of its addon, the next frame goes on from there, addon.place.
-- asked: known to be ready. An addon whose whole list was looked at for nothing rests.
local function choose(asked)
	local busy, best, least = lib.busy, nil, nil
	for at = 1, #busy do
		local addon = busy[at]
		if not addon then break end
		if (not best or used(addon) < least) and left(addon) > 0
			and not (addon.wake and lib.time <= addon.wake and addon.fought == lib.fighting and addon.count == #addon.list) then
			local list, from, spent = addon.list, addon.place or 0, lib.own[addon.name] and lib.spent
			addon.place = nil
			addon.wake, addon.fought, addon.count = from == 0 and huge or nil, lib.fighting, #list
			for place = from + 1, #list do
				local job = list[place]
				if not job then break end
				if job == asked or ready(job) then
					best, least = job, used(addon)
					addon.place = from > 0 and place - 1 or nil      -- another addon may still go before it
					addon.wake = nil
					break
				end
				local full = lib.spent >= lib.limit
				if full or spent and lib.spent > spent and left(addon) <= 0 then
					addon.place, addon.wake = place, nil
					if not full then break end
					toTheEnd(addon)      -- the others are looked at first the next time
					return best
				end
			end
		end
	end
	return best
end

-- The yield of a job. In the common case only the clock is read.
function lib._Yield(job, seconds)
	if seconds == nil then
		local clock = lib.clock
		if clock and lib.current == job then
			local ms = clock()
			if ms < lib.til and rises(ms) then return end
		end
	elseif type(seconds) ~= "number" or seconds ~= seconds or seconds == huge then
		error(MAJOR .. ": yield: the seconds must be a finite number", 3)
	end
	if running() ~= job.co then return misuse(job, "yield() was called outside its job, or in a coroutine inside it: it did nothing") end
	if job.asked then misuse(job, INSIDE) end
	job.after = seconds and lib.time + max(seconds, 0) or nil
	job.asked = true
	giveWay()              -- where Lua cannot, this raises, and `asked` stays
	job.asked = nil
end

local function slice(job)
	local self, key, clock = job.owner, job.key, lib.clock
	if not job.co then
		job.co, job.slices = create(job.fn), 0
		job.yield = function(seconds) lib._Yield(job, seconds) end
		if key ~= nil then self.queued[key], self.begun[key] = nil, job end
	end
	local from = lib.from
	lib.til, lib.current, self.place = from + min(lib.limit - lib.spent, left(self)), job, nil
	local ok, err = resume(job.co, job.yield)
	lib.current, lib.til = nil, -huge
	job.slices = job.slices + 1
	-- paid before anything of the addon runs again
	lib.floor = used(self)
	local now = pay(self, from)
	if now and self.onMeasure then pcall(self.onMeasure, max(now - from, 0), key, job.fn) end
	if not ok or status(job.co) == "dead" then
		leave(job)
		local lua = not ok and not isSecret(err) and type(err) == "string" and err:find("attempt to yield", 1, true)
		if job.asked and not lua then misuse(job, INSIDE) end
		if not ok then record(self, err, key, job.asked and lua and "yield" or nil, job.co) end
	end
	if now and (self.onMeasure or not ok) then pay(self, now) end
	toTheEnd(self)      -- objects with the same name take turns
end

-- The next slice, or false when there is none, or `only` is given and another job goes first.
local function step(only)
	lib.from = lib.clock and lib.clock() or 0
	local job
	if not only or ready(only) then job = choose(only)
	elseif only.owner.wake and only.owner.fought == lib.fighting then
		only.owner.count = only.owner.count + 1      -- it was looked at: the others need no look because of it
	end
	-- a `hold` asked after it was chosen may have cancelled or paused it
	if job and job.waiting and not pausedWith(job) and (not only or job == only) then slice(job) return true end
	if lib.clock then lib.spent = lib.spent + max(lib.clock() - lib.from, 0) end
	return false
end

function lib._Update(elapsed)
	local rest, time = allRest()
	if rest then
		lib.drawn, lib.floor = true, lib.top
		return
	end
	if time == nil then time = ask(GetTime) end
	if time == nil or time ~= lib.at or lib.drawn then newFrame(time, elapsed) end
	lib.drawn, lib.working = true, true
	while lib.spent < lib.limit and step() do end
	if lib.spent < lib.limit then lib.floor = lib.top end      -- time was left: what was used before is forgotten
	lib.working = false
end

function Jobs:Run(fn, key, options)
	if type(fn) ~= "function" then error(MAJOR .. ": Run: fn must be a function", 2) end
	if options ~= nil and type(options) ~= "table" then error(MAJOR .. ": Run: the options must be a table", 2) end
	local group = options and options.group
	if key ~= key or group ~= group or isHandle(key) then error(MAJOR .. ": Run: NaN and a handle cannot be a key, nor NaN a group", 2) end
	local priority = options and options.priority or 0
	if type(priority) ~= "number" or priority ~= priority then error(MAJOR .. ": Run: the priority must be a number", 2) end
	local job = key ~= nil and self.queued[key]
	if job then
		job.fn = fn
		return job
	end
	if not lib.frame then return nil end
	job = setmetatable({ owner = self, fn = fn, key = key, options = options, priority = priority,
		combat = options and options.combat, group = group }, lib.handleMeta)
	local time = not lib.working and ask(GetTime) or nil
	if time ~= nil and time ~= lib.at then
		newFrame(time)
		lib.drawn = false
	end
	enter(job)
	if not lib.working and not pausedWith(job) and lib.spent < lib.limit and left(self) > 0 then
		lib.working = true
		step(job)
		lib.working = false
	end
	return job
end

if type(CreateFrame) == "function" then
	if not lib.frame then
		lib.frame = CreateFrame("Frame")
		lib.frame:Hide()
		lib.stood = ask(debugprofilestop)
	end
	lib.frame:SetScript("OnUpdate", function(_, elapsed) lib._Update(elapsed) end)
end

---------------------------------------------------------------------------------------------------------------------
-- Looking inside
---------------------------------------------------------------------------------------------------------------------
function Jobs:DebugLines()
	local own = lib.own[self.name]
	local lines = { ("Jobs: %d waiting, %d error(s)%s"):format(self:Count(), self.errorCount, own and (", at most %g ms a frame"):format(own.max) or "") }
	local lists = { self.list }
	for _, jobs in pairs(self.paused or {}) do lists[#lists + 1] = jobs end
	for _, jobs in ipairs(lists) do
		for _, job in ipairs(jobs) do
			lines[#lines + 1] = ("%s: %s%s%s"):format(job.key == nil and "-" or tostring(job.key),
				job.co and ("begun, %d slice(s)"):format(job.slices) or "not begun",
				job.priority ~= 0 and (", priority %g"):format(job.priority) or "",
				pausedWith(job) and ", paused with " .. tostring(job.group) or "")
		end
	end
	for _, e in ipairs(self.errors) do lines[#lines + 1] = ("  error in %s: %s"):format(tostring(e.key or "-"), shown(e.message)) end
	return lines
end
