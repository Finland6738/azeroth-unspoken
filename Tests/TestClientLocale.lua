-- #484 (M-14): the addon on a client whose language is not English and has no language folder of its own. The mock client
-- of this file answers GetLocale with "deDE" from the first line of the addon (Tests/harness.py, CLIENT_LOCALES), so the
-- startup, the choice of language and the first lines run as they do on a German client. (TestLocale covers the names of
-- places, spells and creature types on an Italian client; this file is the startup and the language.)
local NS = ...
local Engine, Director, Narrator = NS.Engine, NS.Director, NS.Narrator

T.run("the client really is German, and the addon starts without a single error", function()
	T.eq(GetLocale(), "deDE", "the mock client's language")
	-- the one entry is the note that tells which names the addon cannot read on this client (Place:LocaleNote): by design
	local others = {}
	for _, e in pairs(NS.Diagnostics.errors) do
		local text = tostring(e.message or e.msg or e)
		if not text:find("client locale deDE", 1, true) then table.insert(others, text) end
	end
	T.eq(#others, 0, "no error at startup but the note about the client's language: " .. table.concat(others, "; "))
	T.eq(NS.Compat:GetBuildInfo().locale, "deDE", "the client language is read through Compat")
end)

T.run("the addon's language is the player's choice, never the client's", function()
	-- (Tests/harness.py leaves this file's language at its default)
	T.eq(NS.db.locale, "en", "a new install on a German client starts in English")
	T.eq(NS.Config:NormalizeLocale("de"), nil, "there is no German to choose")
	local codes = {}
	for _, c in ipairs(NS.Packs:Languages()) do codes[c] = true end
	T.ok(codes.en and codes.it, "English and Italian are in the list")
	T.ok(not codes.de, "German is not")
	T.eq(NS:L("on"), "on", "the interface is English")
	-- the language can still be changed to Italian and back
	NS.db.locale = "it"
	NS.Config:Changed("locale")
	T.eq(NS:L("on"), "ON", "Italian by choice")
	NS.db.locale = "en"
	NS.Config:Changed("locale")
end)

T.run("a count of one has its own text, in both languages (#505)", function()
	for lang, want in pairs({ en = { "1 visit", "2 visits" }, it = { "1 visita", "2 visite" } }) do
		NS.db.locale = lang
		NS.Config:Changed("locale")
		T.eq(NS:N("mem_place_visits", 1), want[1], lang .. ": one")
		T.eq(NS:N("mem_place_visits", 2), want[2], lang .. ": more than one")
		T.eq(NS:N("mem_summary", 1, 0, 1, 1), NS:L("mem_summary", 1, 0, 1, 1), lang .. ": a key without the form is unchanged")
	end
	NS.db.locale = "en"
	NS.Config:Changed("locale")
end)

T.run("lines come out on a client in another language, in the addon's own", function()
	P.zone, P.mapID, P.subzone, P.target, P.combat = "Durotar", 1411, "", nil, false
	local ctx = NS:BuildContext()
	local seen = 0
	for _, ev in ipairs({ "muse", "zone", "greet" }) do
		local rec = NS.Gateway:PickRecord(ev, ctx, nil)
		if rec then
			seen = seen + 1
			T.ok(type(rec.display or rec.text) == "string" and (rec.text or "") ~= "", ev .. ": a line of English text")
		end
	end
	T.ok(seen >= 1, "at least one event has a line")
end)

T.run("/au debug and the language command work and say what follows the client", function()
	SENT = {}
	NS.Commands.Run("language")
	T.ok(T.sentContains("en = English") and T.sentContains("it = Italiano"), "the list of languages")
	SENT = {}
	NS.Commands.Run("language de")
	T.ok(NS.db.locale == "en", "an unknown language changes nothing")
	T.eq(#NS.Diagnostics.errors, 1, "and raises no error (only the note about the client's language is there)")
	SENT = {}
	NS.Commands.Run("debug")
	T.ok(#SENT > 0, "the diagnostic report answers")
end)
