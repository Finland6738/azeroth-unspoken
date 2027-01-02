-- Azeroth Unspoken: the one gate of the private notices (CODE-3, docs/roadmap-code.md). A notice is a short line the addon says to
-- the player alone: a level reached, a promise recalled, a letter, a song. Never chat, never a pick of the Director.
-- The rule is the same for everyone. What belongs to one caller (its option, its quota, whose turn a variant has, the quiet
-- hours) stays with the caller, which spends it only when the notice was shown. A notice that is not shown is lost, not
-- queued: who wants it later holds it, and what it announces is already in the journal, the songbook or the saved data.
-- Here and not in UI/: this is about the moment, not about the box that draws the line.
local ADDON, NS = ...

local Compat = NS.Compat

local Notices = {}
NS.Notices = Notices

---May the private narrator show a notice now? The narrator is there and its box is on, the addon is not paused, the
---intensity is above 0, no film or cinematic is on the screen and the character is not in a fight. Read at each call.
---
---`fightOver`: the caller held the notice during the fight and shows it on the event that ends it, so the fight is not
---asked. At that moment the client may still answer true to UnitAffectingCombat, and the notice, no longer held, would be lost.
---@param fightOver? boolean
---@return boolean
function Notices:Free(fightOver)
	local db = NS.db
	if not (db and NS.Narrator and NS.Narrator.Notice) or NS.paused or (db.intensity or 0) <= 0
		or not db.output.privateNarrator or Compat:InvasiveScreen() then return false end
	return fightOver == true or Compat.SafeCall("UnitAffectingCombat", "player") ~= true
end

-- the words are made only when the gate is open
local function Say(self, fightOver, key, ...)
	if not self:Free(fightOver) then return false end
	NS.Narrator:Notice(NS:L(key, ...))
	return true
end

---Shows a notice in the private narrator, if the moment allows it (Notices:Free).
---@param key string the key of the text, then its arguments (NS:L)
---@return boolean shown
function Notices:Show(key, ...)
	return Say(self, false, key, ...)
end

---The same for a notice held during a fight and shown on the event that ends it: the fight is not asked (see `fightOver`).
---@param key string
---@return boolean shown
function Notices:ShowAfterFight(key, ...)
	return Say(self, true, key, ...)
end
