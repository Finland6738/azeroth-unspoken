-- Azeroth Unspoken: "this changed" (CODE-4, docs/roadmap-code.md). A system says what changed and does not know who shows it;
-- a window, or another system, listens. Config:Changed does the same for the settings.
-- It is a call, not an event: the listeners run at once, in the order they came, before Tell returns. So it is not on the
-- EventBus, which queues what is published during a delivery, makes an envelope and keeps it for /au debug.
local ADDON, NS = ...

local Changes = {}
NS.Changes = Changes

-- The closed list of what can change. A wrong name is an error at once, in Listen and in Tell.
local listeners = {
	journal = {},         -- what the journal shows: memories, flags, places, stories, and the names of the people in them
	relationships = {},   -- a bond, a promise, a person added or removed
	soul = {},            -- the character's profile, or the cultures it can be given
	cultures = {},        -- a pack declared new cultures (NS:RegisterLiterary)
}
local telling = {}        -- [what] = true while its listeners run

---@param what "journal"|"relationships"|"soul"|"cultures"
---@param fn fun()
function Changes:Listen(what, fn)
	table.insert(listeners[what], fn)
end

---Calls who listens to `what`, after the data has changed. An error of one goes to the diagnostics and stops nobody else. A
---listener that says the same thing again does not start another round; it may say a different one. Makes no table and no
---function: it runs often in play.
---@param what "journal"|"relationships"|"soul"|"cultures"
function Changes:Tell(what)
	local list = listeners[what]
	if telling[what] then return end
	telling[what] = true
	for i = 1, #list do
		local ok, err = pcall(list[i])
		if not ok then NS.Diagnostics:Error("changes:" .. what, err) end
	end
	telling[what] = nil
end
