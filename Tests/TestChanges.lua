-- Tests of Core/Changes.lua (CODE-4): a system says what changed, the windows listen. First the mechanism, on an instance of its
-- own; then who says what and who listens, in the addon as it is loaded.
local NS = ...

-- the file again, alone: nobody listens yet
local function New()
	local errors = {}
	local own = { Diagnostics = { Error = function(_, module, message) table.insert(errors, { module = module, message = tostring(message) }) end } }
	assert(loadfile(REPO_ROOT .. "/AzerothUnspoken/Core/Changes.lua"))("AzerothUnspoken", own)
	return own.Changes, errors
end

T.run("Changes: nobody listening does no harm", function()
	local C, errors = New()
	for _, what in ipairs({ "journal", "relationships", "soul", "cultures" }) do C:Tell(what) end
	T.eq(#errors, 0, "no error")
end)

T.run("Changes: everyone who listens is called at once, in order, and only for their own name", function()
	local C = New()
	local heard = {}
	C:Listen("journal", function() table.insert(heard, "first") end)
	C:Listen("journal", function() table.insert(heard, "second") end)
	C:Listen("soul", function() table.insert(heard, "soul") end)
	C:Tell("journal")
	T.eq(table.concat(heard, " "), "first second", "both, in the order they came, before Tell returns")
	C:Tell("journal")
	T.eq(#heard, 4, "each Tell is one round")
end)

T.run("Changes: one that fails is written down and stops nobody", function()
	local C, errors = New()
	local heard, after = 0, false
	C:Listen("journal", function() error("listener boom") end)
	C:Listen("journal", function() heard = heard + 1 end)
	C:Tell("journal")
	after = true
	T.ok(after, "who said it goes on")
	T.eq(heard, 1, "the next one is called")
	T.eq(#errors, 1, "one error")
	T.eq(errors[1] and errors[1].module, "changes:journal", "with the name of the change")
	T.ok(errors[1] and errors[1].message:find("listener boom", 1, true), "and its message")
	C:Tell("journal")
	T.eq(heard, 2, "the next round runs as usual")
end)

T.run("Changes: a listener that says it again does not start another round, a different one it may say", function()
	local C, errors = New()
	local journal, soul = 0, 0
	-- a circle of two; it ends by itself after a few rounds, so that a broken guard fails here and does not hang
	C:Listen("journal", function() journal = journal + 1 if journal < 5 then C:Tell("journal") C:Tell("soul") end end)
	C:Listen("soul", function() soul = soul + 1 if soul < 5 then C:Tell("journal") end end)
	C:Tell("journal")
	T.eq(journal, 1, "one round")
	T.eq(soul, 1, "the other name goes through, once")
	T.eq(#errors, 0, "no error")
	C:Tell("soul")
	T.eq(soul, 2, "nothing stays closed")
	T.eq(journal, 2, "nor the first name")
end)

T.run("Changes: a wrong name is an error at once", function()
	local C = New()
	T.eq(pcall(C.Listen, C, "jurnal", function() end), false, "to listen")
	T.eq(pcall(C.Tell, C, "jurnal"), false, "to tell")
end)

T.run("Changes: saying it makes no garbage", function()
	local C = New()
	C:Listen("journal", function() end)
	C:Tell("journal")
	collectgarbage("collect")
	collectgarbage("stop")
	local before = collectgarbage("count")
	for _ = 1, 1000 do C:Tell("journal") end
	local after = collectgarbage("count")
	collectgarbage("restart")
	T.eq(after - before, 0, "KB after 1000 calls")
end)

---------------------------------------------------------------------------
-- The addon
---------------------------------------------------------------------------
-- runs fn and gives back the windows asked to draw themselves, in order
local function Asked(fn)
	local out, kept = {}, {}
	local frames = { journal = NS.JournalFrame, relations = NS.RelationsFrame, soul = NS.ProfileFrame }
	for name, f in pairs(frames) do
		kept[name] = f.Refresh
		f.Refresh = function() table.insert(out, name) end
	end
	local ok, err = pcall(fn)
	for name, f in pairs(frames) do f.Refresh = kept[name] end
	T.ok(ok, tostring(err))
	return table.concat(out, " ")
end

T.run("Changes: each window listens to what it shows", function()
	T.eq(Asked(function() NS.Changes:Tell("journal") end), "journal", "the journal")
	T.eq(Asked(function() NS.Changes:Tell("relationships") end), "relations", "the relationships")
	T.eq(Asked(function() NS.Changes:Tell("soul") end), "soul", "the soul")
end)

T.run("Changes: what the systems say, and how often", function()
	local LM, P = NS.LivingMemory, NS.Personality
	T.eq(Asked(function() NS.Relationships:Changed() end), "relations journal", "the relationships first, then the journal that names them")
	local e
	T.eq(Asked(function() e = LM:Record({ kind = "level", level = 12 }) end), "journal", "a memory")
	T.eq(Asked(function() LM:SetPermanent(e.id, true) end), "journal", "a memory kept")
	T.eq(Asked(function() LM:Delete(e.id) end), "journal", "a memory deleted")
	LM:Data().places["changes test"] = { name = "Changes Test", visits = 1 }
	T.eq(Asked(function() T.eq(LM:ForgetPlace("Changes Test"), true, "a place is there to forget") end), "journal", "a place forgotten")
	T.eq(Asked(function() LM:SetFlag("saw_the_sea", "user") end), "journal", "a new fact")
	T.eq(Asked(function() LM:SetFlag("saw_the_sea", "user") end), "", "one that is there already")
	T.eq(Asked(function() LM:ClearFlag("saw_the_sea") end), "journal", "a fact taken away")
	T.eq(Asked(function() LM:Reset("flags") end), "journal", "a reset")
	T.eq(Asked(function() P:SetCulture(nil) end), "soul", "the culture of origin")
	T.eq(Asked(function() P:Command("optimism high") end), "soul", "a trait by the command")
	T.eq(Asked(function() NS.StoryArcs:Command("off") end), "journal", "the stories off: no word of their page says it, so no session sees it")
	T.eq(Asked(function() NS.StoryArcs:Command("on") end), "journal", "and on")
end)

T.run("Changes: a new culture reaches the soul and its window; one already known does not", function()
	local P = NS.Personality
	local rev = P.rev
	T.eq(Asked(function() NS:RegisterLiterary({ cultures = { "lakefolk" } }, "lake") end), "soul", "the window once")
	T.eq(P.rev, rev + 1, "what was kept of the profile is made again")
	T.eq(Asked(function() NS:RegisterLiterary({ cultures = { "lakefolk" } }, "lake") end), "", "nothing new, nothing said")
	T.eq(P.rev, rev + 1, "nor made again")
end)

T.run("Changes: a window draws once when it is on screen and not at all when it is closed", function()
	local view, drawn = NS.Shell.views.soul, 0
	local draw = view.draw
	view.draw = function(...) drawn = drawn + 1 return draw(...) end
	NS.ProfileFrame:Open()
	drawn = 0
	NS.Personality:SetCulture(nil)
	T.eq(drawn, 1, "open: once")
	NS.Changes:Tell("journal")
	T.eq(drawn, 1, "the change of another page does not draw this one")
	NS.ProfileFrame:Close()
	NS.Personality:SetCulture(nil)
	T.eq(drawn, 1, "closed: not at all")
	view.draw = draw
end)

T.run("Changes: a window that breaks does not stop the system nor the other window", function()
	local R, J = NS.RelationsFrame, NS.JournalFrame
	local r, j, heard, went = R.Refresh, J.Refresh, 0, false
	R.Refresh = function() error("window boom") end
	J.Refresh = function() heard = heard + 1 end
	local ok = pcall(function() NS.Relationships:Changed() went = true end)
	R.Refresh, J.Refresh = r, j
	T.ok(ok and went, "the system goes on")
	T.eq(heard, 1, "the journal is drawn")
	local found
	for _, e in ipairs(NS.Diagnostics.errors) do
		if e.module == "changes:relationships" and e.message:find("window boom", 1, true) then found = true end
	end
	T.ok(found, "the error is in /au debug")
end)
