"""One folder per language against today's folders (LANG-0, #525). Offline (lupa); never shipped.

Usage: python -I -X utf8 Tests/bench_lang_folder.py [--scales 1,3,5] [--lang itIT] [--own WARRIOR/Orc]
                                                   [--layouts today,one] [--policies none,compact,protect]
                                                   [--keep 32768] [--work DIR] [--json FILE]

Since LANG-1 the repository has the one-folder layout, so only `one` can be built from it; ADR 0063 compared the two
at commit c0c0131 (run the script from there to build `today`). Since LANG-2 the class and race files of the language
folder are sources (only the character's are built) and guard 2 of ADR 0063 is in Core/Packs.lua: the script drives
the real background encoding (Packs.encode) one frame at a time after the login and after every change, outside the
change, and reports its CPU time and frames; the policies compact and protect are then only for older commits.

The script builds throwaway copies of the folders of the download in --work (outside the addon tree; the scratch
folder of the system by default), at each content scale, in two layouts:

  today  the folders of the repository: AzerothUnspoken_<lang> holds the base texts, and the regional texts are in
         AzerothUnspoken_Kalimdor_<lang> and AzerothUnspoken_EasternKingdoms_<lang>, loaded on entering the continent;
  one    the regional texts of the language move into AzerothUnspoken_<lang>/Regions/<Continent>/ and that folder's
         .toc lists them: the client reads them all at login, with the base texts. The regional rules folders
         (AzerothUnspoken_Kalimdor, AzerothUnspoken_EasternKingdoms) stay as they are, loaded on entering the continent.

A scale of N clones every entry of the base rules (AzerothUnspoken/Data/Registry*.lua), of the base texts of the
language, of the regional rules and of the regional texts of every language N - 1 times, with a new id (".x2", ".x3"...).
The variants of a clone are the original's with their words rotated, so the clone's strings are new strings (Lua would
share identical ones) with the same words (the source codec of ADR 0049 sees the same tokens). The rules of a clone are
the original's. The folders of the other languages are scaled the same way: only the language switch reads them.

Then the real addon runs in the mock client (Tests/MockWoWAPI.lua) for one character (--own, the lines of its class
and race only, as in the client since ADR 0053) with --lang chosen, and the script measures:

  - the load of the language: CPU time of LoadAddOn of the language folder (the client reads every file of a folder in
    one call: it cannot be split), the bytes it reads, and the share of the regional files;
  - the memory at login, after a full collection, with no area entered yet, and its peak from ADDON_LOADED to the end
    of the language load, the collector running as usual (sampled every 1,000 Lua instructions);
  - the regional sources kept, all and idle (of the keys that are not built), against Packs.KEEP_KB: the bound of
    Packs:Trim (ADR 0049);
  - the first area (Durotar, the login area of an orc): the change spread over frames (Packs.BUDGET_MS), the frames
    that load a folder, the memory after it;
  - a journey through every area with regional content, Kalimdor first, then the Eastern Kingdoms: after each change
    the memory, the sources kept and the areas released by Packs:Trim. An area released BEFORE its first visit is a
    defect (its lines never speak in that session): the script counts them and names the step of the first one.

Policies (bench-only patches of Core/Packs.lua, to measure a mitigation before writing it):
  none     the code of main;
  compact  after the language load and after every change, every idle source is cut and encoded (Core/SourceCodec.lua),
           as a background job would do; its CPU time is reported (in the client it would be spread over frames);
  protect  compact, and Packs:Trim never releases a key that was never built: only areas visited and left.

The numbers are a projection from lupa on the machine that runs the script, not a measurement in the client. Memory is
exact for the Lua heap of lupa's Lua 5.1; times are the CPU time of the thread (bench_scale.cpu_clock).
"""
import argparse, json, os, re, shutil, statistics, sys, tempfile, time

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import bench_scale as B  # noqa: E402
from lupa import lua51  # noqa: E402

BASE = "AzerothUnspoken"
CONTINENTS = (("Kalimdor", "kalimdor"), ("EasternKingdoms", "eastern"))
MEDIA = (".ttf", ".tga", ".blp", ".png", ".ogg", ".mp3", ".jpg", ".gif", ".md")

ENTRY = re.compile(r'^(\t*)\["([^"]+)"\] = \{')
STRING = re.compile(r'"(?:[^"\\\n]|\\.)*"')


# ---------------------------------------------------------------------------
# Scaling the content
# ---------------------------------------------------------------------------
def entry_runs(lines):
    """Runs of entries `["id"] = { ... },` at one indentation: [(indent, [(first line, end line), ...]), ...]. An entry
    is its first line, every following line indented deeper, and a closing line at its indentation that starts with }."""
    runs, i, n = [], 0, len(lines)
    while i < n:
        m = ENTRY.match(lines[i])
        if not m:
            i += 1
            continue
        d, run = len(m.group(1)), []
        while i < n:
            m = ENTRY.match(lines[i])
            if not m or len(m.group(1)) != d:
                break
            s = i
            i += 1
            while i < n:
                line = lines[i]
                ind = len(line) - len(line.lstrip("\t"))
                if line.strip() and ind > d:
                    i += 1
                    continue
                if line.strip().startswith("}") and ind == d:
                    i += 1
                break
            run.append((s, i))
        runs.append((d, run))
    return runs


def rotate(lit, k):
    """A variant of a clone: the words of the string literal rotated by k (a placeholder has no blank inside)."""
    body = lit[1:-1]
    words = body.split(" ")
    if len(words) < 2:
        return lit
    k %= len(words)
    return '"' + " ".join(words[k:] + words[:k]) + '"'


def is_variant(line, start):
    """Is the string literal at `start` a variant (an item of a list), not a field value or a key?"""
    j = start - 1
    while j >= 0 and line[j] in " \t":
        j -= 1
    return j < 0 or line[j] in "{,"


def clone_entry(lines, k, texts):
    first = ENTRY.sub(lambda m: f'{m.group(1)}["{m.group(2)}.x{k}"] = {{', lines[0], count=1)
    out = [first] + lines[1:]
    if texts:
        out = [STRING.sub(lambda m, l=l: rotate(m.group(0), k - 1) if is_variant(l, m.start()) else m.group(0), l)
               for l in out]
    return out


def count_variants(lines):
    n = 0
    for _, run in entry_runs(lines):
        for s, e in run:
            for l in lines[s:e]:
                n += sum(1 for m in STRING.finditer(l) if is_variant(l, m.start()))
    return n


def scale_file(src, dst, scale, texts):
    """Writes src to dst with every entry cloned scale - 1 times. Returns (entries, variants) of the original."""
    lines = open(src, encoding="utf-8").read().split("\n")
    runs = entry_runs(lines)
    entries = sum(len(r) for _, r in runs)
    variants = count_variants(lines) if texts else 0
    if scale > 1 and runs:
        out, pos = [], 0
        for _, run in runs:
            end = run[-1][1]
            out.extend(lines[pos:end])
            for k in range(2, scale + 1):
                for s, e in run:
                    out.extend(clone_entry(lines[s:e], k, texts))
            pos = end
        out.extend(lines[pos:])
        lines = out
    os.makedirs(os.path.dirname(dst), exist_ok=True)
    with open(dst, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(lines))
    return entries, variants


def toc_lines(path):
    return open(path, encoding="utf-8").read().split("\n")


def write_toc(path, lines):
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(lines))


def regional_file(f):
    """Is a file of a language folder a regional one (read at login, built with its area)?"""
    return f.replace("\\", "/").startswith(("Texts/Regions/", "Texts/Continents/", "Texts/Dungeons/", "Regions/"))


def build_tree(dest, scale, lang, layout):
    """The folders of the download at `scale`, in `layout`. Returns the counts of the language (originals)."""
    if os.path.isdir(dest):
        shutil.rmtree(dest)
    os.makedirs(dest)
    counts = {"base_rules": 0, "base_entries": 0, "base_variants": 0, "regional_rules": 0, "regional_entries": 0,
              "regional_variants": 0}
    # the base addon: everything but media, with its rules scaled
    shutil.copytree(os.path.join(ROOT, BASE), os.path.join(dest, BASE),
                    ignore=lambda d, names: [n for n in names if n.lower().endswith(MEDIA)])
    data = os.path.join(ROOT, BASE, "Data")
    for f in sorted(os.listdir(data)):
        if f.startswith("Registry") and f.endswith(".lua"):
            e, _ = scale_file(os.path.join(data, f), os.path.join(dest, BASE, "Data", f), scale, False)
            counts["base_rules"] += e
    # the language folders, every language scaled (the counts are those of the chosen one)
    for d in sorted(os.listdir(ROOT)):
        if not d.startswith(BASE + "_") or not os.path.isfile(os.path.join(ROOT, d, d + ".toc")):
            continue
        parts = d[len(BASE) + 1:].split("_")
        is_lang = len(parts) == 1 and len(parts[0]) == 4 and parts[0][2:].isupper()
        is_region = parts[0] in dict(CONTINENTS)
        if not (is_lang or is_region):
            continue   # the example, the verses and the 18+ pack are not part of this measure
        src = os.path.join(ROOT, d)
        out = os.path.join(dest, d)
        shutil.copytree(src, out, ignore=lambda dd, names: [n for n in names if n.endswith(".md")])
        mine = (is_lang and parts[0] == lang) or (is_region and (len(parts) == 1 or parts[1] == lang))
        for f in toc_files(src, d):
            if f == "Codec.lua":
                continue
            f = f.replace("\\", "/")
            texts = is_lang or len(parts) == 2
            e, v = scale_file(os.path.join(src, f), os.path.join(out, f), scale, texts)
            if not mine:
                continue
            if is_lang and not regional_file(f):
                counts["base_entries"] += e
                counts["base_variants"] += v
            elif is_lang or len(parts) == 2:
                counts["regional_entries"] += e
                counts["regional_variants"] += v
            else:
                counts["regional_rules"] += e
    if layout == "one":
        # every regional texts folder moves into the language folder of its language, under Regions/<Continent>/
        for d in sorted(os.listdir(dest)):
            parts = d[len(BASE) + 1:].split("_") if d.startswith(BASE + "_") else []
            if len(parts) != 2 or parts[0] not in dict(CONTINENTS):
                continue
            target = os.path.join(dest, BASE + "_" + parts[1])
            files = toc_files(os.path.join(dest, d), d)
            toc = toc_lines(os.path.join(target, BASE + "_" + parts[1] + ".toc"))
            while toc and not toc[-1].strip():
                toc.pop()
            for f in files:
                os.makedirs(os.path.join(target, "Regions", parts[0]), exist_ok=True)
                shutil.move(os.path.join(dest, d, f), os.path.join(target, "Regions", parts[0], f))
                toc.append("Regions\\" + parts[0] + "\\" + f)
            write_toc(os.path.join(target, BASE + "_" + parts[1] + ".toc"), toc + [""])
            shutil.rmtree(os.path.join(dest, d))
    return counts


def toc_files(folder, name):
    return B.toc_files(folder, name)


def area_keys(dest):
    """[(continent token, area key)] of the regional rules, in file order; the continent keys themselves excluded."""
    out = []
    for folder, token in CONTINENTS:
        d = os.path.join(dest, BASE + "_" + folder)
        for f in toc_files(d, BASE + "_" + folder):
            for key in re.findall(r'RegisterRegionalPack\("([a-z_]+)"', open(os.path.join(d, f), encoding="utf-8").read()):
                if key != token and (token, key) not in out:
                    out.append((token, key))
    return out


# ---------------------------------------------------------------------------
# What share of the base texts a context holds (class, race, faction)
# ---------------------------------------------------------------------------
SHARES_LUA = r"""
PACKS, TEXTS = {}, {}
local noop = function() end
STUB = setmetatable({
	RegisterPack = function(self, p) table.insert(PACKS, p) end,
	AddTexts = function(self, lang, map) table.insert(TEXTS, map) end,
	-- LANG-2: a class or race file of a language folder gives its entries as a source
	RegisterContextTexts = function(self, ctx, lang, pack, src)
		table.insert(TEXTS, assert(loadstring("return {" .. src .. "}"))())
	end,
}, { __index = function() return noop end })
local function Plain(v)
	if type(v) == "string" then return { v } end
	if type(v) ~= "table" then return nil end
	local out = {}
	for _, x in ipairs(v) do if type(x) == "string" then out[#out + 1] = x end end
	return #out > 0 and out or nil
end
local function Bytes(list)
	if type(list) == "string" then return #list end
	local n = 0
	for _, v in ipairs(type(list) == "table" and list or {}) do
		if type(v) == "string" then n = n + #v elseif type(v) == "table" and type(v[1]) == "string" then n = n + #v[1] end
	end
	return n
end
function SHARES()
	local bind = {}
	for _, p in ipairs(PACKS) do
		for id, e in pairs(p.registry or {}) do
			local c = type(e) == "table" and (e.conditions or e.when) or nil
			if type(c) == "table" then bind[id] = { class = Plain(c.class), race = Plain(c.race), faction = Plain(c.faction) } end
		end
	end
	local out = { total = 0, class = 0, race = 0, faction = 0, byClass = {}, byRace = {}, byFaction = {}, ids = 0 }
	for _, map in ipairs(TEXTS) do
		for id, list in pairs(map) do
			local b = Bytes(list)
			out.total, out.ids = out.total + b, out.ids + 1
			local k = bind[id]
			if k and k.class then
				out.class = out.class + b
				for _, x in ipairs(k.class) do out.byClass[x] = (out.byClass[x] or 0) + b / #k.class end
			elseif k and k.race then
				out.race = out.race + b
				for _, x in ipairs(k.race) do out.byRace[x] = (out.byRace[x] or 0) + b / #k.race end
			elseif k and k.faction then
				out.faction = out.faction + b
				for _, x in ipairs(k.faction) do out.byFaction[x] = (out.byFaction[x] or 0) + b / #k.faction end
			end
		end
	end
	return out
end
"""


def context_shares(lang):
    """Bytes of the base texts of `lang` (the variants) by the context their rule asks: a class, else a race, else a
    faction of the character; the rest is general. Read with a stub of the addon: nothing is registered."""
    lua = lua51.LuaRuntime(unpack_returned_tuples=True)
    lua.execute(SHARES_LUA)
    stub = lua.globals().STUB
    data = os.path.join(ROOT, BASE, "Data")
    for f in sorted(os.listdir(data)):
        if f.startswith("Registry") and f.endswith(".lua"):
            B.run_file(lua, os.path.join(data, f), f, BASE, stub)
    folder = os.path.join(ROOT, BASE + "_" + lang)
    lua.globals().AzerothUnspoken = stub
    for f in toc_files(folder, BASE + "_" + lang):
        if f != "Codec.lua":
            B.run_file(lua, os.path.join(folder, f.replace("\\", "/")), f, BASE + "_" + lang, stub)
    r = lua.globals().SHARES()
    tab = lambda t: {k: v for k, v in sorted(t.items(), key=lambda kv: -kv[1])}  # noqa: E731
    return {"ids": r.ids, "total": r.total, "class": r["class"], "race": r.race, "faction": r.faction,
            "byClass": tab(dict(r.byClass.items())), "byRace": tab(dict(r.byRace.items())),
            "byFaction": tab(dict(r.byFaction.items()))}


def print_shares(sh, own):
    t = sh["total"]
    pc = lambda x: 100 * x / t if t else 0  # noqa: E731
    print(f"base texts of the language: {sh['ids']} ids, {t / 1048576:.2f} MB of variants")
    print(f"  bound to a class {pc(sh['class']):.1f}%, else to a race {pc(sh['race']):.1f}%, else to a faction "
          f"{pc(sh['faction']):.1f}%, general {pc(t - sh['class'] - sh['race'] - sh['faction']):.1f}%")
    print("  by class: " + ", ".join(f"{k} {pc(v):.1f}%" for k, v in sh["byClass"].items()))
    print("  by race (not class-bound): " + ", ".join(f"{k} {pc(v):.1f}%" for k, v in sh["byRace"].items()))
    print("  by faction (neither): " + ", ".join(f"{k} {pc(v):.1f}%" for k, v in sh["byFaction"].items()))
    mine = sh["byClass"].get(own[0], 0) + sh["byRace"].get(own[1], 0)
    other = sh["class"] + sh["race"] - mine
    print(f"  for the character {own[1]} {own[0]}: {pc(other):.1f}% of the base texts are read at login and never registered "
          f"(other classes and races)")
    sys.stdout.flush()


# ---------------------------------------------------------------------------
# The measure
# ---------------------------------------------------------------------------
BENCH_LUA = r"""
local clock = debugprofilestop
FILE_LOG = {}
local function ReadFile(path)
	local f = assert(io.open(path, "rb"))
	local s = f:read("*a")
	f:close()
	return s
end
-- RUN_FOLDER of the mock, timed per file (CPU ms and bytes)
function RUN_FOLDER(dir, name)
	local files = READ_TOC(dir, name)
	local ns = {}
	for _, f in ipairs(files) do
		local t0 = clock()
		local s = ReadFile(dir .. "/" .. f)
		local bytes = #s
		local chunk = assert(loadstring(s, "@" .. name .. "/" .. f))
		s = nil
		chunk(name, ns)
		chunk = nil
		-- the bytes of the string read (LANG-2: reading the file again to count them put a copy of every file into the
		-- garbage of the load, which moved the highest memory measured during it)
		table.insert(FILE_LOG, { folder = name, file = f, ms = clock() - t0, bytes = bytes })
	end
end
BENCH = { place = nil, policy = "none" }
function BENCH_PATCH(policy)
	local Packs = AzerothUnspoken.Packs
	BENCH.policy = policy
	Packs.CurrentPlace = function() if BENCH.place then return BENCH.place[1], BENCH.place[2] end return nil end
	local trim = Packs.Trim
	Packs.Trim = function(self)
		if BENCH.policy ~= "none" then BENCH_COMPACT() end
		if BENCH.policy ~= "protect" then return trim(self) end
		-- protect: as Packs:Trim, but a key never built is never released
		local keys, total = {}, 0
		for key, b in pairs(self.builders) do
			if not self.active[key] and self.used[key] then
				local bytes = 0
				for _, e in ipairs(b.rules) do
					if type(e) == "table" and not e.src.released then bytes = bytes + e.src.bytes end
				end
				for _, list in pairs(b.texts) do
					for _, t in ipairs(list) do
						if t.src and not t.src.released then bytes = bytes + t.src.bytes end
					end
				end
				if bytes > 0 then table.insert(keys, key); total = total + bytes end
			end
		end
		if total <= self.KEEP_KB * 1024 then return end
		table.sort(keys, function(x, y) return (self.used[x] or 0) < (self.used[y] or 0) end)
		for _, key in ipairs(keys) do
			if total <= self.KEEP_KB * 1024 then break end
			local b = self.builders[key]
			local function Release(S)
				if S and not S.released then
					total = total - S.bytes
					S.released, S.raw, S.pieces, S.plain, S.bytes = true, nil, {}, {}, 0
				end
			end
			for _, e in ipairs(b.rules) do Release(type(e) == "table" and e.src) end
			for _, list in pairs(b.texts) do for _, t in ipairs(list) do Release(t.src) end end
			self.released[key] = true
		end
	end
end
-- the background job of the policies compact and protect: every idle source cut and encoded
BENCH.compactMs = 0
function BENCH_COMPACT()
	local Packs = AzerothUnspoken.Packs
	local t0 = clock()
	for key, b in pairs(Packs.builders) do
		for _, e in ipairs(b.rules) do
			if type(e) == "table" and not e.src.released then while e.src.raw do Packs.Cut(e.src) end end
		end
		for _, list in pairs(b.texts) do
			for _, t in ipairs(list) do
				if t.src and not t.src.released then while t.src.raw do Packs.Cut(t.src) end end
			end
		end
	end
	Packs:Compact()
	local ms = clock() - t0
	BENCH.compactMs = BENCH.compactMs + ms
	return ms
end
-- LANG-2, guard 2 of ADR 0063: the background encoding of the idle sources, one frame of AzerothLib-Jobs at a time while it may run
-- (the login is over, no change running); none before LANG-2. Returns its frames (CPU ms each)
BENCH.encodeMs, BENCH.encodeFrames, BENCH.encodeMax = 0, 0, 0
function BENCH_ENCODE()
	local Packs = AzerothUnspoken.Packs
	local frames = {}
	while Packs.encode and Packs.settled and not Packs.job do
		local t0 = clock()
		JOBS_FRAME()
		local ms = clock() - t0
		frames[#frames + 1] = ms
		BENCH.encodeMs, BENCH.encodeFrames = BENCH.encodeMs + ms, BENCH.encodeFrames + 1
		if ms > BENCH.encodeMax then BENCH.encodeMax = ms end
	end
	return frames
end
-- the highest memory while fn runs, the collector running as usual: sampled every 1,000 VM instructions (what the C
-- code of the parser allocates is seen at the next instruction)
function BENCH_PEAK(fn, ...)
	local top = collectgarbage("count")
	debug.sethook(function()
		local c = collectgarbage("count")
		if c > top then top = c end
	end, "", 1000)
	local a, b, c, d, e, f, g = fn(...)
	debug.sethook()
	local now = collectgarbage("count")
	if now > top then top = now end
	return top, a, b, c, d, e, f, g
end
function BENCH_MEM()
	collectgarbage("collect"); collectgarbage("collect")
	return collectgarbage("count")
end
-- AzerothLib-Jobs keeps coroutine.create when it loads: this one is there before it, and hooks when BENCH.hook asks
local create = coroutine.create
function coroutine.create(f)
	local co = create(f)
	if BENCH.hook then debug.sethook(co, BENCH.hook, "", 1000) end
	return co
end
-- one change towards (region, area): Update, then one frame of AzerothLib-Jobs at a time until it ends
function BENCH_CHANGE(region, area, peak)
	local Packs = AzerothUnspoken.Packs
	local before = BENCH_MEM()
	local top = before
	local function hook()
		local c = collectgarbage("count")
		if c > top then top = c end
	end
	-- a hook is per coroutine in Lua 5.1: the change runs in the job's coroutine, hooked when it is made
	if peak then
		debug.sethook(hook, "", 1000)
		BENCH.hook = hook
	end
	BENCH.place = { region, area }
	local frames, loads = {}, {}
	local n0, t0 = #LOAD_CALLS, clock()
	Packs:Update()
	frames[1], loads[1] = clock() - t0, #LOAD_CALLS - n0
	while Packs.job do
		n0, t0 = #LOAD_CALLS, clock()
		JOBS_FRAME()
		table.insert(frames, clock() - t0)
		table.insert(loads, #LOAD_CALLS - n0)
	end
	-- guard 2: the encoding the change asked for (a rules folder loaded) runs in the frames after it
	BENCH_ENCODE()
	if peak then
		debug.sethook()
		BENCH.hook = nil
		hook()
	end
	local kept, idle = Packs:SourceBytes()
	return before, top, BENCH_MEM(), frames, loads, kept, idle
end
-- a change of language without /reload (LANG-3, ADR 0063 section 7): the real path of a click in the settings. The folder
-- of the other language is loaded at once (its files run in one LoadAddOn call), the previous language's regional
-- sources are let go and the area the character is in is built again over frames; then guard 2 encodes the new
-- regional sources in the background. Before LANG-3 the script only timed LoadLanguage
function BENCH_SWITCH(lang)
	local NS = AzerothUnspoken
	local Packs, Engine = NS.Packs, NS.Engine
	local before = BENCH_MEM()
	NS.db.locale = lang
	local t0 = clock()
	NS.Packs:OnLanguageChanged()
	local click = clock() - t0
	local loadMs = Packs.switch and Packs.switch.ms or 0
	local frames, rebuild, top = 0, 0, 0
	while Packs.job do
		local t = clock()
		JOBS_FRAME()
		local d = clock() - t
		frames, rebuild = frames + 1, rebuild + d
		if d > top then top = d end
	end
	local enc0, encF0 = BENCH.encodeMs, BENCH.encodeFrames
	BENCH_ENCODE()
	local after = BENCH_MEM()
	-- the texts of rules never registered (other classes and races) left waiting as pending tables: none since LANG-3
	local n = 0
	for id in pairs(Engine.pendingTexts) do
		if not Engine.ordOf[id] then n = n + 1 end
	end
	return loadMs, click, frames, rebuild, top, BENCH.encodeMs - enc0, BENCH.encodeFrames - encF0, before, after, n,
		Packs.switch and Packs.switch.freed or 0
end
function BENCH_RELEASED()
	local Packs, out = AzerothUnspoken.Packs, {}
	for key in pairs(Packs.released) do out[#out + 1] = key end
	table.sort(out)
	return out
end
function BENCH_USED(key) return AzerothUnspoken.Packs.used[key] ~= nil end
function BENCH_ERRORS()
	local D, out = AzerothUnspoken.Diagnostics, {}
	for _, e in ipairs(D and D.errors or {}) do out[#out + 1] = tostring(e.module) .. ": " .. tostring(e.message):sub(1, 160) end
	return out
end
"""


def measure(dest, lang, own, policy, keep_kb, budget):
    lua = lua51.LuaRuntime(unpack_returned_tuples=True)
    lua.execute(open(os.path.join(HERE, "MockWoWAPI.lua"), encoding="utf-8").read())
    G = lua.globals()
    B.use_cpu_clock(lua)
    lua.execute(BENCH_LUA)
    short = lang[:2]
    lua.execute(f'AzerothUnspokenDB = {{ schemaVersion = 7, settings = {{ locale = "{short}" }} }}')
    lua.execute(f'AZEROTHUNSPOKEN_ALL_LINES = nil; P.class, P.race = "{own[0]}", "{own[1]}"')
    addon = os.path.join(dest, BASE)
    ns = lua.table()
    clock = G.debugprofilestop
    t0 = clock()
    for f in toc_files(addon, BASE):
        B.run_file(lua, os.path.join(addon, f.replace("\\", "/")), f, BASE, ns)
    base_ms = clock() - t0
    folders = sorted(d for d in os.listdir(dest) if d.startswith(BASE + "_"))
    G.INSTALL_PACKS(dest.replace("\\", "/"), lua.table_from(folders), False)
    lua.eval("function(p, keep, budget) BENCH_PATCH(p); AzerothUnspoken.Packs.KEEP_KB = keep; "
             "AzerothUnspoken.Packs.BUDGET_MS = budget end")(policy, keep_kb, budget)
    base_kb = B.memory_kb(lua)
    # the language: ADDON_LOADED of the base runs Packs:OnInit (Discover, StartLanguage: LoadAddOn of the language)
    login_peak_kb = lua.eval("""function()
        collectgarbage("collect"); collectgarbage("collect")
        return (BENCH_PEAK(FIRE, "ADDON_LOADED", "AzerothUnspoken"))
    end""")()
    files = [dict(x) for x in G.FILE_LOG.values()]
    lang_folder = BASE + "_" + lang
    lang_files = [f for f in files if f["folder"] == lang_folder]
    lang_ms = sum(f["ms"] for f in lang_files)
    lang_bytes = sum(f["bytes"] for f in lang_files)
    regional_bytes = sum(f["bytes"] for f in lang_files if regional_file(f["file"]))
    regional_ms = sum(f["ms"] for f in lang_files if regional_file(f["file"]))
    G.ENTER_GAME(True, False)   # no place yet: nothing regional is built
    login_before_kb = B.memory_kb(lua)
    compact_login_ms = 0.0
    if policy != "none":
        compact_login_ms = lua.eval("function() return BENCH_COMPACT() end")()
    # LANG-2: the background encoding after the login, over frames (none before LANG-2)
    enc = list(lua.eval("function() return BENCH_ENCODE() end")().values())
    encode_login_ms, encode_login_frames = sum(enc), len(enc)
    login_kb = B.memory_kb(lua)
    # LANG-2: the class and race contexts after the login, before the switch of language at the end
    contexts = lua.eval("""function()
        local P, out = AzerothUnspoken.Packs, {}
        for _, k in ipairs(P.BuiltContexts and P:BuiltContexts() or {}) do out[#out + 1] = k end
        local n, bytes = 0, 0
        if P.ReleasedContexts then n, bytes = P:ReleasedContexts() end
        return table.concat(out, ","), n, bytes
    end""")()
    kept0, idle0 = lua.eval("function() return AzerothUnspoken.Packs:SourceBytes() end")()
    text_lang = lua.eval("function() return AzerothUnspoken.Packs.textLang end")()

    keys = area_keys(dest)
    order = [k for k in keys if k[0] == "kalimdor"]
    order.sort(key=lambda k: (k[1] != "durotar",))   # the login area of an orc first
    order += [k for k in keys if k[0] == "eastern"]
    change = lua.eval("function(r, a, peak) return BENCH_CHANGE(r, a, peak) end")
    rows, visited, defects, first_defect = [], set(), set(), None
    for i, (region, area) in enumerate(order):
        before, top, after, frames, loads, kept, idle = change(region, area, i in (0, len(order) - len([k for k in keys if k[0] == "eastern"])))
        frames, loads = list(frames.values()), list(loads.values())
        visited.add(area)
        released = list(lua.eval("function() return BENCH_RELEASED() end")().values())
        bad = [k for k in released if k not in visited and k not in ("kalimdor", "eastern")]
        for k in bad:
            if k not in defects and first_defect is None:
                first_defect = (i + 1, area, k)
            defects.add(k)
        rows.append({"step": i + 1, "region": region, "area": area, "before_kb": before, "peak_kb": top,
                     "after_kb": after, "frames": frames, "loads": loads, "kept_kb": kept / 1024, "idle_kb": idle / 1024,
                     "released": released, "never_visited_released": bad})
    errors = list(lua.eval("function() return BENCH_ERRORS() end")().values())
    other = "en" if short != "en" else "it"
    (switch_ms, switch_click_ms, switch_frames, switch_rebuild_ms, switch_frame_max, switch_encode_ms,
     switch_encode_frames, switch_before, switch_after, orphans, switch_freed) = lua.eval(
        "function(l) return BENCH_SWITCH(l) end")(other)
    # the LoadAddOn of the other language's folder, in the bench's clock (CPU of the thread): the CPU of its files
    other_folder = BASE + "_" + {"en": "enUS", "it": "itIT"}.get(other, other)
    switch_ms = sum(dict(x)["ms"] for x in G.FILE_LOG.values() if dict(x)["folder"] == other_folder)
    compact_ms = lua.eval("function() return BENCH.compactMs end")()
    encode_ms, encode_frames, encode_max = lua.eval(
        "function() return BENCH.encodeMs, BENCH.encodeFrames, BENCH.encodeMax end")()
    load_calls = [dict(x)["name"] for x in G.LOAD_CALLS.values()]
    return {"policy": policy, "text_lang": text_lang, "base_load_ms": base_ms, "base_kb": base_kb,
            "lang_load_ms": lang_ms, "lang_bytes": lang_bytes, "lang_regional_bytes": regional_bytes,
            "lang_regional_ms": regional_ms, "login_peak_kb": login_peak_kb, "login_kb": login_kb,
            "login_sources_kb": kept0 / 1024, "login_idle_kb": idle0 / 1024, "compact_login_ms": compact_login_ms,
            "compact_ms": compact_ms, "login_before_encode_kb": login_before_kb, "encode_login_ms": encode_login_ms,
            "encode_login_frames": encode_login_frames, "encode_ms": encode_ms, "encode_frames": encode_frames,
            "encode_max_ms": encode_max, "contexts_built": contexts[0], "contexts_released": contexts[1],
            "contexts_released_kb": contexts[2] / 1024, "rows": rows, "defects": sorted(defects), "first_defect": first_defect,
            "errors": errors, "load_calls": load_calls, "switch_to": other, "switch_ms": switch_ms,
            "switch_click_ms": switch_click_ms, "switch_frames": switch_frames, "switch_rebuild_ms": switch_rebuild_ms,
            "switch_frame_max_ms": switch_frame_max, "switch_encode_ms": switch_encode_ms,
            "switch_encode_frames": switch_encode_frames, "switch_freed_kb": switch_freed / 1024,
            "switch_kb": switch_after - switch_before, "switch_orphans": orphans,
            "folder_ms": {f"{x['folder']}/{x['file']}": round(x["ms"], 2) for x in files if x["folder"] != BASE}}


def summarize(r):
    rows = r["rows"]
    mb = lambda kb: kb / 1024  # noqa: E731
    first = rows[0]
    n_kal = sum(1 for x in rows if x["region"] == "kalimdor")
    east = rows[n_kal]
    plain = [f for x in rows for f, n in zip(x["frames"], x["loads"]) if n == 0]
    loading = [(x["area"], f) for x in rows for f, n in zip(x["frames"], x["loads"]) if n > 0]
    return {
        "lang_load_ms": r["lang_load_ms"], "lang_mb": r["lang_bytes"] / 1048576,
        "lang_regional_mb": r["lang_regional_bytes"] / 1048576,
        "login_mb": mb(r["login_kb"]), "login_peak_mb": mb(r["login_peak_kb"]),
        "login_sources_mb": mb(r["login_sources_kb"]), "login_idle_mb": mb(r["login_idle_kb"]),
        "first_area_mb": mb(first["after_kb"]), "first_area_peak_mb": mb(first["peak_kb"] - first["before_kb"]),
        "first_area_load_frames_ms": [round(f, 1) for a, f in loading if a == first["area"]],
        "first_area_idle_mb": first["idle_kb"] / 1024,
        "east_mb": mb(east["after_kb"]), "east_load_frames_ms": [round(f, 1) for a, f in loading if a == east["area"]],
        "end_mb": mb(rows[-1]["after_kb"]), "end_kept_mb": rows[-1]["kept_kb"] / 1024,
        "max_idle_mb": max(x["idle_kb"] for x in rows) / 1024,
        "max_mb": mb(max(x["after_kb"] for x in rows)),
        "frame_mean_ms": statistics.mean(plain), "frame_max_ms": max(plain),
        "load_frame_max_ms": max((f for _, f in loading), default=0),
        "defects": len(r["defects"]), "first_defect": r["first_defect"],
        "compact_login_ms": r["compact_login_ms"], "compact_ms": r["compact_ms"], "errors": len(r["errors"]),
        "login_before_encode_mb": mb(r["login_before_encode_kb"]), "encode_login_ms": r["encode_login_ms"],
        "encode_login_frames": r["encode_login_frames"], "encode_ms": r["encode_ms"], "encode_frames": r["encode_frames"],
        "encode_max_ms": r["encode_max_ms"],
        "switch_ms": r["switch_ms"], "switch_mb": mb(r["switch_kb"]), "switch_orphans": r["switch_orphans"],
        "switch_click_ms": r["switch_click_ms"], "switch_frames": r["switch_frames"],
        "switch_rebuild_ms": r["switch_rebuild_ms"], "switch_frame_max_ms": r["switch_frame_max_ms"],
        "switch_encode_ms": r["switch_encode_ms"], "switch_encode_frames": r["switch_encode_frames"],
        "switch_freed_mb": r["switch_freed_kb"] / 1024,
    }


def main(argv):
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--scales", default="1,3,5")
    ap.add_argument("--lang", default="itIT")
    ap.add_argument("--own", default="WARRIOR/Orc", help="CLASS/Race of the character (its lines only, ADR 0053)")
    ap.add_argument("--layouts", default="one", help="today needs the folders of commit c0c0131")
    ap.add_argument("--policies", default="none,compact,protect")
    ap.add_argument("--keep", type=float, default=32768, help="Packs.KEEP_KB")
    ap.add_argument("--budget", type=float, default=4.0, help="Packs.BUDGET_MS")
    ap.add_argument("--work", default=os.path.join(tempfile.gettempdir(), "au_bench_lang_folder"))
    ap.add_argument("--keep-trees", action="store_true", help="do not delete the throwaway trees at the end")
    ap.add_argument("--json")
    a = ap.parse_args(argv)
    own = tuple(a.own.split("/"))
    out = []
    shares = context_shares(a.lang)
    print_shares(shares, own)
    print(f"addon at commit {B.commit(os.path.join(ROOT, BASE))}; language {a.lang}; character {a.own}; "
          f"KEEP_KB {a.keep:.0f}; BUDGET_MS {a.budget}")
    for scale in [int(s) for s in a.scales.split(",") if s.strip()]:
        for layout in [l for l in a.layouts.split(",") if l]:
            dest = os.path.join(a.work, f"x{scale}_{layout}")
            t0 = time.perf_counter()
            counts = build_tree(dest, scale, a.lang, layout)
            built_s = time.perf_counter() - t0
            for policy in [p for p in a.policies.split(",") if p]:
                t0 = time.perf_counter()
                r = measure(dest, a.lang, own, policy, a.keep, a.budget)
                s = summarize(r)
                r.update({"scale": scale, "layout": layout, "counts": counts, "summary": s,
                          "texts": (counts["base_variants"] + counts["regional_variants"]) * scale,
                          "entries": (counts["base_entries"] + counts["regional_entries"]) * scale})
                out.append(r)
                print(f"\nx{scale} {layout:<5} {policy:<7} ({r['texts']} texts, {r['entries']} entries of {a.lang}; "
                      f"tree {built_s:.0f} s, run {time.perf_counter() - t0:.0f} s; phrase language {r['text_lang']})")
                print(f"  language load: {s['lang_load_ms']:.0f} ms CPU, {s['lang_mb']:.1f} MB read in one call "
                      f"({s['lang_regional_mb']:.1f} MB regional)")
                print(f"  login: {s['login_mb']:.1f} MB (peak during the load {s['login_peak_mb']:.1f} MB); sources "
                      f"kept {s['login_sources_mb']:.1f} MB, idle {s['login_idle_mb']:.1f} MB"
                      + (f"; compaction at login {s['compact_login_ms']:.0f} ms CPU" if policy != "none" else ""))
                if s["encode_frames"]:
                    print(f"  guard 2: login {s['login_before_encode_mb']:.1f} MB before the background encoding, "
                          f"{s['encode_login_ms']:.0f} ms CPU over {s['encode_login_frames']} frames after login; in all "
                          f"{s['encode_ms']:.0f} ms over {s['encode_frames']} frames, at most {s['encode_max_ms']:.1f} ms "
                          f"in one")
                if r["contexts_built"]:
                    print(f"  contexts built: {r['contexts_built']}; let go after login: {r['contexts_released']} "
                          f"sources, {r['contexts_released_kb'] / 1024:.1f} MB")
                print(f"  first area (durotar): {s['first_area_mb']:.1f} MB (peak +{s['first_area_peak_mb']:.1f} MB); "
                      f"frames that load folders {s['first_area_load_frames_ms']} ms; idle sources after it "
                      f"{s['first_area_idle_mb']:.1f} MB")
                print(f"  first area of the Eastern Kingdoms: {s['east_mb']:.1f} MB; frames that load folders "
                      f"{s['east_load_frames_ms']} ms")
                print(f"  journey ({len(r['rows'])} areas): max {s['max_mb']:.1f} MB, end {s['end_mb']:.1f} MB, sources kept "
                      f"at the end {s['end_kept_mb']:.1f} MB, idle at most {s['max_idle_mb']:.1f} MB; frame mean {s['frame_mean_ms']:.2f} ms, max "
                      f"{s['frame_max_ms']:.2f} ms; folder frames max {s['load_frame_max_ms']:.1f} ms"
                      + (f"; compaction in all {s['compact_ms']:.0f} ms CPU" if policy != "none" else ""))
                print(f"  areas released before their first visit: {s['defects']}"
                      + (f" (first at step {s['first_defect'][0]}, entering {s['first_defect'][1]}: "
                         f"{s['first_defect'][2]})" if s["first_defect"] else "") + f"; errors in /au debug {s['errors']}")
                print(f"  switch to {r['switch_to']} without /reload: LoadAddOn {s['switch_ms']:.0f} ms CPU in one call, "
                      f"the click's frame {s['switch_click_ms']:.0f} ms; the area again over {s['switch_frames']} frames "
                      f"({s['switch_rebuild_ms']:.0f} ms, at most {s['switch_frame_max_ms']:.1f} ms in one); guard 2 "
                      f"{s['switch_encode_ms']:.0f} ms over {s['switch_encode_frames']} frames; +{s['switch_mb']:.1f} MB "
                      f"until /reload ({s['switch_freed_mb']:.1f} MB of the previous regional sources let go); "
                      f"{s['switch_orphans']} texts of other classes and races left waiting")
                for e in r["errors"][:3]:
                    print(f"    {e}")
                sys.stdout.flush()
            if not a.keep_trees:
                shutil.rmtree(dest, ignore_errors=True)
    if a.json:
        slim = {"shares": shares,
                "runs": [{k: v for k, v in r.items() if k not in ("rows", "folder_ms")} for r in out]}
        with open(a.json, "w", encoding="utf-8", newline="\n") as f:
            json.dump(slim, f, indent=1)
    return out


if __name__ == "__main__":
    main(sys.argv[1:])
