-- Tests of UI/Assets.lua (UI-ECO step UI-1): the table of textures and fonts loads in the mock client and answers
-- AllPaths and IconCoords. Nothing is drawn: the files are checked offline by Tests/check_media.py, and loading them
-- in the client has not been tried.
local NS = ...
local A = NS.Assets

T.run("the Assets table exists and every path points into the addon's Media folder", function()
	T.ok(A ~= nil, "NS.Assets exists")
	T.eq(A.MEDIA, "Interface\\AddOns\\AzerothUnspoken\\Media\\", "the media folder")
	local paths = A.AllPaths()
	T.ok(#paths >= 21, "at least the 15 textures and the 6 fonts: " .. #paths)
	for _, p in ipairs(paths) do
		T.ok(p:sub(1, #A.MEDIA) == A.MEDIA, "path under Media: " .. p)
		T.ok(p:find("%.tga$") or p:find("%.ttf$"), "a texture or a font: " .. p)
	end
	for i = 2, #paths do T.ok(paths[i - 1] < paths[i], "sorted, no duplicates: " .. paths[i]) end
end)

T.run("every shape that is 9-sliced names its margin and every font has a game font to fall back to", function()
	for _, name in ipairs({ "rr_fill_8", "rr_fill_12", "rr_fill_18", "rr_ring_8", "rr_ring_12", "rr_ring_18", "shadow",
			"glow_s", "glow_l", "pill" }) do
		local t = A.textures[name]
		T.ok(t and t.slice and t.slice > 0 and t.slice * 2 <= math.min(t.w, t.h), name .. ": slice margin leaves a centre")
	end
	T.eq(A.textures.rr_fill_12.slice, 12, "rr_fill_12 margin equals its radius")
	for name, f in pairs(A.fonts) do
		T.ok(f.path and f.fallback, name .. ": a file and a fallback")
	end
	T.eq(A.fonts.display.fallback, "FRIZQT", "the title font falls back to the game's title font")
end)

local function Cell(name, l, r, t, b)
	local L, R, Tp, B = A.IconCoords(name)
	T.ok(L == l and R == r and Tp == t and B == b, name .. ": cell " .. tostring(L) .. "," .. tostring(R) .. "," ..
		tostring(Tp) .. "," .. tostring(B))
end

T.run("UI-AC2: IconCoords gives the cell of a glyph of the atlas, filled and outlined", function()
	T.eq(#A.glyphs, 72, "72 outlined glyphs")
	T.eq(#A.filled, 28, "28 of them filled too")
	local seen = {}
	for _, name in ipairs(A.glyphs) do
		T.ok(not seen[name], "once in the list: " .. name)
		seen[name] = true
		local l, r, t, b = A.IconCoords(name)
		T.ok(l and l >= 0 and r <= 1 and l < r and t >= 0 and b <= 1 and t < b, "a cell inside the atlas: " .. name)
	end
	for _, name in ipairs(A.filled) do
		T.ok(seen[name], "a filled glyph has its outline: " .. name)
		T.ok(table.concat({ A.IconCoords(name, true) }, ",") ~= table.concat({ A.IconCoords(name) }, ","), "another cell: " .. name)
	end
	T.eq(table.concat({ A.IconCoords("close", true) }, ","), table.concat({ A.IconCoords("close") }, ","), "no filled glyph: the outlined one")
	T.eq(A.IconCoords("no_such_icon"), nil, "an unknown icon has no cell")
end)
