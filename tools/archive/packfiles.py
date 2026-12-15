"""The pack folders as the archive sees them: discovery, reading and writing of the Lua data files.

A *rules file* holds one `NS:RegisterPack({ ... registry = { ["id"] = { rule }, ... } })` (base) or one
`AU:RegisterRegionalPack(key, function() return { ... } end)` (regional: the key is an area, "durotar", or the
continent, ADR 0048). A *texts file* holds one
`NS:AddTexts(lang, { ["id"] = { variants } }, packId)` or one `AU:RegisterRegionalTexts(region, lang, packId, function()
return { ... } end)`. C0b (ADR 0049): a regional file may give its entries as a source instead,
`AU:RegisterRegionalPack(key, { id = ..., name = ... }, [==[ ["id"] = { rule }, ... ]==])` and
`AU:RegisterRegionalTexts(key, lang, packId, [==[ ["id"] = { variants }, ... ]==])` (the form of the download): the
entries are read inside the string, which plays the part of the table's braces. LANG-2 (ADR 0063): a class or a race
file of a language folder holds one `NS:RegisterContextTexts(context, lang, packId, [==[ ... ]==])` per pack, a source of
the same form under a context key ("class:warrior", "race:orc"). Everything else in the file (header
comments, the pack's name, other calls) is kept verbatim.

A file is read as `prelude` + chunks + `epilogue`. A chunk is a *gap* (blank lines and comments between entries) or an
*entry* (`["id"] = value,`, its exact source). Writing a file back is the concatenation of its parts, so a file that
did not change comes out byte for byte; an entry whose data changed is rendered again in the canonical style, a new
entry is appended at the end of the table.

Three more kinds of table are read the same way (ADR 0027, #143): the arc definitions of
`NS:RegisterArcs({ pack = ..., arcs = { [id] = { states, choices, steps } } })` (role `arcs`), the dialogue scripts of
`NS:RegisterDialogues({ pack = ..., scripts = { [key] = { role, start, nodes, choices } } })` (role `scripts`) and the
journal texts of an arc in a language, `NS:AddArcTexts(lang, { [id] = { title, summary, states, choices } }, packId)`
(role `arc_texts`). A file can hold more than one table (a language file of arcs has the arc texts and the lines): it is
then `prelude + table + gap + table + ... + epilogue`, one `SourceFile` per table, `part` giving the order.
"""
import hashlib
import json
import os
import re

import lualit
from lualit import Unsupported

BASE = "AzerothUnspoken"
RULE_KEYS = ("event", "category", "speaker", "form", "styles", "depth", "tags", "weight", "cooldown", "tier", "theme",
             "motifs", "kind", "order", "parts", "chainable", "conditions", "genre", "purpose", "origin", "show")
# the literary metadata of a rule (#119), rendered on a line of their own
LITERARY_KEYS = ("genre", "purpose", "origin")
VARIANT_KEYS = ("depth",)


class Entry:
    """One entry of a table, as data: `id`, its `data` (Python value), the source `text` and a signature of the data."""

    def __init__(self, id, data, text):
        self.id, self.data, self.text = id, data, text
        self.sig = signature(data)


class SourceFile:
    """A pack file split into prelude, chunks and epilogue (see the module docstring)."""

    def __init__(self, path, role, prelude, epilogue):
        self.path = path          # relative to the repository root, forward slashes
        self.role = role          # "rules" or "texts"
        self.prelude, self.epilogue = prelude, epilogue
        self.chunks = []          # ("gap", None, text) or ("entry", id, text, sig)
        self.pack_id = None
        self.pack_name = None
        self.languages = []
        self.region = None
        self.area = None          # the area key of a regional rules file (None: built on the whole continent)
        self.lang = None
        self.context = None       # LANG-2: the context key of a class or race source ("class:warrior")
        self.entries = {}         # id -> Entry (the entries of the chunks)
        self.part = 0             # the order of the table in its file (a file can hold several, see `link`)
        self.span = None          # (start, end) of the table in the source


def signature(data):
    """A short hash of a value, independent of the order of keys."""
    return hashlib.sha1(json.dumps(data, sort_keys=True, ensure_ascii=False).encode("utf-8")).hexdigest()[:16]


def read(path):
    with open(path, encoding="utf-8", newline="") as f:
        return f.read()


def write(path, text):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w", encoding="utf-8", newline="") as f:
        f.write(text)


# ---- reading -----------------------------------------------------------------------------------------------------

def _split(src, table, sf, convert):
    """Fills `sf` from the entries of `table` (a parsed `Table` with ["id"] = value fields)."""
    sf.prelude = src[:table.start + 1]
    sf.epilogue = src[table.end - 1:]
    sf.span = (table.start, table.end)
    pos = table.start + 1
    for fld in table.fields:
        if not isinstance(fld.key, str):
            raise Unsupported("entry without a string id at %d" % fld.start)
        if pos < fld.start:
            sf.chunks.append(("gap", None, src[pos:fld.start], None))
        data = convert(fld.key, lualit.to_python(fld.value))
        entry = Entry(fld.key, data, src[fld.start:fld.end])
        if fld.key in sf.entries:
            raise Unsupported("id repeated in one file: " + fld.key)
        sf.entries[fld.key] = entry
        sf.chunks.append(("entry", fld.key, entry.text, entry.sig))
        pos = fld.end
    if pos < table.end - 1:
        sf.chunks.append(("gap", None, src[pos:table.end - 1], None))


def rule_data(id, d):
    """The rule record as normalized data: `when` becomes `conditions`, `event` is always a list."""
    if not isinstance(d, dict):
        raise Unsupported("rule %s is not a table" % id)
    out = {}
    for k, v in d.items():
        k = "conditions" if k == "when" else k
        if k in out:
            raise Unsupported("rule %s has both conditions and when" % id)
        out[k] = v
    ev = out.get("event")
    if isinstance(ev, str):
        out["event"] = [ev]
    return out


def variants_data(id, d):
    """The texts of one id and one language as a list of {"text": ..., "depth": ...}."""
    items = [d] if isinstance(d, str) else d
    if not isinstance(items, list):
        raise Unsupported("texts of %s: not a string or a list" % id)
    out = []
    for v in items:
        if isinstance(v, str):
            out.append({"text": v})
        elif isinstance(v, dict) and set(v) <= {lualit.POS, "depth"} and isinstance(v.get(lualit.POS), list) \
                and len(v[lualit.POS]) == 1 and isinstance(v[lualit.POS][0], str):
            item = {"text": v[lualit.POS][0]}
            if "depth" in v:
                item["depth"] = v["depth"]
            out.append(item)
        else:
            raise Unsupported("variant of %s with an unknown shape: %r" % (id, v))
    return out


# Lua 5.1 keeps at most 262,143 constants (MAXARG_Bx) in one function, and a data file is one function (its chunk): every
# distinct string and number of a table written in it is a constant. A file past it does not load ("constant table
# overflow"); the exporter stays well under it (store.TEXTS_PER_FILE) and refuses to write a file over SAFE_CONSTANTS.
LUA_MAX_CONSTANTS = 262143
SAFE_CONSTANTS = 200000


def constants(src):
    """An upper bound of the constants of the largest function of a Lua file: its distinct strings and numbers, counted as
    if the whole file were one function (a source `[==[ ... ]==]` is one string)."""
    return len({(k, t) for k, t, _, _ in lualit.tokenize(src) if k in ("string", "number")})


def _parser(src):
    p = lualit.Parser(src)
    lualit.collect_constants(src, p)
    return p


def _source_table(p):
    """C0b (ADR 0049): the entries of a regional source, `[==[ ["id"] = { ... }, ... ]==]`, read as the fields of a table
    whose braces are the brackets of the string: the prelude ends with `[==[`, the epilogue starts with `]==]`, and every
    entry keeps its exact span in the file."""
    kind, _, start, end = p.peek()
    m = re.match(r"\[(=*)\[", p.src[start:end]) if kind == "string" else None
    if not m:
        raise Unsupported("expected the source of the entries at %d" % start)
    p.take()
    inner_start, inner_end = start + len(m.group(0)), end - len(m.group(1)) - 2
    tokens = [("punct", "{", inner_start - 1, inner_start)]
    tokens += [(k, t, s + inner_start, e + inner_start) for k, t, s, e in lualit.tokenize(p.src[inner_start:inner_end])]
    tokens.append(("punct", "}", inner_end, inner_end + 1))
    sub = lualit.Parser(p.src, tokens)
    sub.env = p.env
    return sub.table()


def parse_rules(path, src, region=None):
    """A rules file. Raises `Unsupported` when the rules are computed by code."""
    p = _parser(src)
    regional = p.skip_to("RegisterRegionalPack") if region else p.skip_to("RegisterPack")
    if not regional:
        raise Unsupported("no RegisterPack call")
    if region:
        # C0 (ADR 0048): the key of the builder is the area, unless it is the continent itself
        p.expect("(")
        key = p.value()
        if isinstance(key, str) and key != region:
            area = key
        else:
            area = None
        p.expect(",")
        # C0b: the pack without its registry, then the registry entries as a source (or, before, a builder function)
        source = p.peek()[1] == "{"
        if not source and not p.skip_to("return"):
            raise Unsupported("no return in the regional builder")
    else:
        p.expect("(")
        source = False
    pack = p.table()
    registry = None
    if source:
        p.expect(",")
        registry = _source_table(p)
    sf = SourceFile(path, "rules", "", "")
    sf.region = region
    sf.area = area if region else None
    for f in pack.fields:
        if f.key == "registry" and isinstance(f.value, lualit.Table) and not source:
            registry = f.value
        elif f.key in ("id", "name") and isinstance(f.value, str):
            setattr(sf, "pack_id" if f.key == "id" else "pack_name", f.value)
        elif f.key == "languages" and isinstance(f.value, lualit.Table):
            sf.languages = lualit.to_python(f.value)
    if registry is None or sf.pack_id is None:
        raise Unsupported("the pack has no literal registry or no id")
    _split(src, registry, sf, rule_data)
    return sf


def parse_texts(path, src, region=None, lang=None):
    """A texts file (also for a pack whose rules are code: the caller decides what to do with it)."""
    p = _parser(src)
    sf = SourceFile(path, "texts", "", "")
    if region:
        if not p.skip_to("RegisterRegionalTexts"):
            raise Unsupported("no RegisterRegionalTexts call")
        p.expect("(")
        r = p.value()
        p.expect(",")
        sf.lang = p.value()
        p.expect(",")
        sf.pack_id = p.value()
        sf.region = r
        p.expect(",")
        if p.peek()[0] == "string":
            table = _source_table(p)   # C0b: the entries as a source
        else:
            if not p.skip_to("return"):
                raise Unsupported("no return in the regional texts")
            table = p.table()
    else:
        while True:
            if not p.skip_to("AddTexts"):
                raise Unsupported("no AddTexts call")
            if p.peek()[1] == "(":
                break
        p.expect("(")
        sf.lang = p.value()
        p.expect(",")
        table = p.table()
        if p.peek()[1] == ",":
            p.take()
            sf.pack_id = p.value()
    _split(src, table, sf, variants_data)
    return sf


def parse_text_tables(path, src):
    """Every table of a texts file that is not regional, in source order: the `NS:AddTexts` calls of a general file and,
    LANG-2 (ADR 0063), the `NS:RegisterContextTexts` sources of a class or a race file (one call per pack). Raises
    `Unsupported` when there is none."""
    p = _parser(src)
    out = []
    while p.i < len(p.tokens):
        kind, name, _, _ = p.take()
        if kind != "name" or name not in ("AddTexts", "RegisterContextTexts") or p.peek()[1] != "(":
            continue
        p.take()
        sf = SourceFile(path, "texts", "", "")
        if name == "RegisterContextTexts":
            sf.context = p.value()
            p.expect(",")
            sf.lang = p.value()
            p.expect(",")
            sf.pack_id = p.value()
            p.expect(",")
            table = _source_table(p)
        else:
            sf.lang = p.value()
            p.expect(",")
            table = p.table()
            if p.peek()[1] == ",":
                p.take()
                sf.pack_id = p.value()
        _split(src, table, sf, variants_data)
        out.append(sf)
    if not out:
        raise Unsupported("no AddTexts or RegisterContextTexts call")
    return out


# ---- the tree of a language folder (ADR 0063, section 5) ---------------------------------------------------------

# the folder of a continent under Texts/ -> its key (ctx.place.continent)
CONTINENT_FOLDERS = {"Kalimdor": "kalimdor", "EasternKingdoms": "eastern"}
CLASS_FILES = {"WARRIOR": "Warrior", "PRIEST": "Priest", "ROGUE": "Rogue", "PALADIN": "Paladin", "SHAMAN": "Shaman",
               "DRUID": "Druid", "WARLOCK": "Warlock", "HUNTER": "Hunter", "MAGE": "Mage"}


def peoples():
    """The playable peoples of WoW Forever, the one table of them (tools/archive/peoples.json, ADR 0066): name, token,
    faction, start, classes."""
    with open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "peoples.json"), encoding="utf-8") as f:
        return json.load(f)["peoples"]


RACE_FILES = tuple(sorted({p["token"] for p in peoples()}))


def tree_region(rel):
    """The continent of a regional texts file of a language folder (`rel` is its path inside the folder):
    Texts/Regions/<Continent>/<Area>.lua, Texts/Continents/<Continent>.lua, Texts/Dungeons/<Continent>.lua. None for any
    other file."""
    m = re.match(r"Texts/(?:Regions/(\w+)/[^/]+|(?:Continents|Dungeons)/([A-Za-z]+)(?:_\d+)?)\.lua$", rel)
    return CONTINENT_FOLDERS.get(m.group(1) or m.group(2)) if m else None


def _only(v):
    """The single plain value of a condition, or None."""
    if isinstance(v, list) and len(v) == 1:
        v = v[0]
    return v if isinstance(v, str) else None


def context_key(rel):
    """LANG-2 (ADR 0063): the context key of a class or a race file of a language folder (`rel` inside the folder):
    Texts/Classes/Warrior.lua -> "class:warrior", Texts/Races/NightElf_2.lua -> "race:nightelf"; None for any other file."""
    m = re.match(r"Texts/(Classes|Races)/([A-Za-z]+)(?:_\d+)?\.lua$", rel)
    if not m:
        return None
    return "%s:%s" % ("class" if m.group(1) == "Classes" else "race", m.group(2).lower())


def tree_path(category, rule):
    """Where the texts of a base rule go inside a language folder (ADR 0063, section 5): the file of its class when the
    rule asks exactly one class of the character, of its race when it asks exactly one race and no class, else the file
    of its category (the name of its rules file: Data/Registry<Category>.lua)."""
    conditions = rule.get("conditions") or {}
    cls, race = _only(conditions.get("class")), _only(conditions.get("race"))
    if cls:
        return "Texts/Classes/%s.lua" % CLASS_FILES.get(cls.upper(), cls.title())
    if conditions.get("class") is None and race:
        return "Texts/Races/%s.lua" % race
    return "Texts/General/%s.lua" % category


def structure_data(id, d):
    """An arc definition, a dialogue script or the texts of an arc: a table of keyed fields, kept as data."""
    if not isinstance(d, dict):
        raise Unsupported("%s is not a table of fields" % id)
    return d


def _call_table(src, call, field):
    """`call({ pack = "id", <field> = { ... } })`: the pack id and the table of the field."""
    p = _parser(src)
    if not p.skip_to(call):
        raise Unsupported("no %s call" % call)
    p.expect("(")
    spec = p.table()
    table, pack = None, None
    for f in spec.fields:
        if f.key == field and isinstance(f.value, lualit.Table):
            table = f.value
        elif f.key == "pack" and isinstance(f.value, str):
            pack = f.value
    if table is None:
        raise Unsupported("%s has no literal %s table" % (call, field))
    if pack is None:
        raise Unsupported("%s has no pack id" % call)
    return table, pack


def parse_arcs(path, src):
    """The arc definitions of a data file (`NS:RegisterArcs`). Raises `Unsupported` when they are computed by code."""
    table, pack = _call_table(src, "RegisterArcs", "arcs")
    sf = SourceFile(path, "arcs", "", "")
    sf.pack_id = pack
    _split(src, table, sf, structure_data)
    return sf


def parse_scripts(path, src):
    """The dialogue scripts of a data file (`NS:RegisterDialogues`)."""
    table, pack = _call_table(src, "RegisterDialogues", "scripts")
    sf = SourceFile(path, "scripts", "", "")
    sf.pack_id = pack
    _split(src, table, sf, structure_data)
    return sf


def parse_arc_texts(path, src):
    """The journal texts of the arcs in one language (`NS:AddArcTexts(lang, { ... }, packId)`)."""
    p = _parser(src)
    while True:
        if not p.skip_to("AddArcTexts"):
            raise Unsupported("no AddArcTexts call")
        if p.peek()[1] == "(":
            break
    p.expect("(")
    sf = SourceFile(path, "arc_texts", "", "")
    sf.lang = p.value()
    p.expect(",")
    table = p.table()
    if p.peek()[1] == ",":
        p.take()
        sf.pack_id = p.value()
    if sf.pack_id is None:
        raise Unsupported("AddArcTexts without a pack id")
    _split(src, table, sf, structure_data)
    return sf


def link(src, parts):
    """Makes the `SourceFile`s read from one file (one per table) concatenate to the file: each keeps the text from the end
    of the previous table up to its own opening brace, and the last one the text after its closing brace. Returns them in
    the order of the source."""
    parts = sorted(parts, key=lambda sf: sf.span[0])
    prev = 0
    for i, sf in enumerate(parts):
        a, b = sf.span
        sf.part = i
        sf.prelude = src[prev:a + 1]
        sf.epilogue = src[b - 1:] if i == len(parts) - 1 else src[b - 1:b]
        prev = b
    return parts


# ---- writing -----------------------------------------------------------------------------------------------------

# the order of the fields in the canonical rendering of an arc, a script and arc texts (what is not listed follows)
ARC_ORDER = ("id", "pack", "subject", "topic", "states", "choices", "steps")
STEP_ORDER = ("from", "to", "on", "wait", "choose", "when")
SCRIPT_ORDER = ("role", "npcID", "extends", "start", "nodes", "choices")
NODE_ORDER = ("event", "choices")
REPLY_ORDER = ("label", "go", "flag", "relation", "when", "editable")
ARC_TEXT_ORDER = ("title", "summary", "stateNames", "states", "choices")
OPTION_ORDER = ("label", "note")


def _ordered(d, order):
    if not isinstance(d, dict):
        return d
    out = {k: d[k] for k in order if k in d}
    out.update({k: v for k, v in d.items() if k not in out})
    return out


def canonical_arc(d):
    d = _ordered(d, ARC_ORDER)
    if isinstance(d.get("steps"), list):
        d["steps"] = [_ordered(x, STEP_ORDER) for x in d["steps"]]
    return d


def canonical_script(d):
    d = _ordered(d, SCRIPT_ORDER)
    if isinstance(d.get("nodes"), dict):
        d["nodes"] = {k: _ordered(v, NODE_ORDER) for k, v in d["nodes"].items()}
    if isinstance(d.get("choices"), dict):
        d["choices"] = {k: _ordered(v, REPLY_ORDER) for k, v in d["choices"].items()}
    return d


def canonical_arc_text(d):
    d = _ordered(d, ARC_TEXT_ORDER)
    if isinstance(d.get("choices"), dict):
        out = {}
        for k, c in d["choices"].items():
            c = dict(c) if isinstance(c, dict) else c
            if isinstance(c, dict) and isinstance(c.get("options"), dict):
                c["options"] = {o: _ordered(v, OPTION_ORDER) for o, v in c["options"].items()}
            out[k] = c
        d["choices"] = out
    return d


def _render_structure(id, data, indent, canon):
    level = indent.count("\t")
    key = lualit.key_source(id)
    return "%s = %s," % (key, lualit.pretty(canon(data), level, block=True, col=len(indent.expandtabs(4)) + len(key) + 3))


def render_arc(id, data, indent):
    """The canonical text of an arc definition entry (`id = { ... },`): the fields in the order of `ARC_ORDER`, one step
    per line (a long `when` on the next one)."""
    return _render_structure(id, data, indent, canonical_arc)


def render_script(id, data, indent):
    """The canonical text of a dialogue script entry: role and start, then the nodes, then the replies."""
    return _render_structure(id, data, indent, canonical_script)


def render_arc_text(id, data, indent):
    """The canonical text of the journal texts of one arc in one language."""
    return _render_structure(id, data, indent, canonical_arc_text)


def render_rule(id, rule, indent):
    """The canonical text of a rule entry (from `["id"]` to the comma, no newline at the end): the identity on the first
    line, then tags, depth, weight and cooldown, then theme, motifs and tier (#89, #90), then the literary metadata
    (#119), then the monologue and stanza fields (#99, #127), then the conditions. `indent` is the indentation of the
    entry."""
    first, second, theme, literary, chain, third = [], [], [], [], [], []
    ev = rule.get("event")
    if isinstance(ev, list) and len(ev) == 1:
        ev = ev[0]
    if ev is not None:
        first.append("event = " + lualit.literal(ev))
    for k in ("category", "speaker", "form"):
        if k in rule:
            first.append("%s = %s" % (k, lualit.literal(rule[k])))
    if "styles" in rule:
        first.append("styles = " + lualit.literal(rule["styles"]))
    for k in ("tags", "depth", "weight", "cooldown"):
        if k in rule:
            second.append("%s = %s" % (k, lualit.literal(rule[k])))
    for k in ("theme", "motifs", "tier"):
        if k in rule:
            theme.append("%s = %s" % (k, lualit.literal(rule[k])))
    for k in rule:
        if k not in RULE_KEYS:
            second.append("%s = %s" % (k, lualit.literal(rule[k])))
    for k in LITERARY_KEYS:
        if k in rule:
            literary.append("%s = %s" % (k, lualit.literal(rule[k])))
    for k in ("kind", "show", "order", "parts", "chainable"):
        if k in rule:
            chain.append("%s = %s" % (k, lualit.literal(rule[k])))
    if "conditions" in rule:
        third.append("conditions = " + lualit.literal(rule["conditions"]))
    lines = [", ".join(g) for g in (first, second, theme, literary, chain, third) if g]
    return "[%s] = { %s }," % (lualit.quote(id), (",\n" + indent + "\t").join(lines))


def render_variants(id, variants, indent):
    """The canonical text of a texts entry: one variant per line."""
    lines = ["[%s] = {" % lualit.quote(id)]
    for v in variants:
        if v.get("depth"):
            lines.append("%s\t{ %s, depth = %s }," % (indent, lualit.quote(v["text"]), lualit.literal(v["depth"])))
        else:
            lines.append("%s\t%s," % (indent, lualit.quote(v["text"])))
    lines.append(indent + "},")
    return "\n".join(lines)


def entry_indent(sf):
    """The indentation of the entries of a file: the one of its first entry, else one level deeper than the table."""
    last = ""
    for kind, ref, text, sig in sf.chunks:
        if kind == "gap":
            last = text
        else:
            return last.rsplit("\n", 1)[-1] if "\n" in last else "\t\t"
    return re.match(r"[ \t]*", sf.prelude.rsplit("\n", 1)[-1]).group(0) + "\t"


def build(sf, current, render):
    """The text of a file holding the entries in `current` (id -> data): an entry that did not change is kept as written
    (its source), one that changed is rendered again, one that is not in `current` is dropped (the comments before it stay
    with the next entry) and the ids the file does not hold are added at the end, in id order."""
    indent = entry_indent(sf)
    parts = [sf.prelude]
    held = set()
    gap = ""
    for kind, ref, text, sig in sf.chunks:
        if kind == "gap":
            gap += text
            continue
        held.add(ref)
        if ref not in current:
            gap = re.sub(r"\n[ \t]*\Z", "", gap)   # the line break that led to the dropped entry
            continue
        parts.append(gap)
        gap = ""
        parts.append(text if signature(current[ref]) == sig else render(ref, current[ref], indent))
    new = sorted(i for i in current if i not in held)
    if new:
        # the whitespace that closes the table (after the last entry) stays last; the new entries go before it
        closing = re.search(r"\n[ \t]*\Z", gap)
        if closing:
            gap = gap[:closing.start()]
            closing = closing.group(0)
        else:
            closing = "\n" + indent[:-1]
        parts.append(gap)
        for i in new:
            parts.append("\n" + indent + render(i, current[i], indent))
        parts.append(closing)
    else:
        parts.append(gap)
    # C0b: in a source (`[==[ ... ]==]`) no entry may hold the closing brackets
    m = re.search(r"\[(=*)\[\Z", sf.prelude)
    if m and ("]%s]" % m.group(1)) in "".join(parts[1:]):
        raise Unsupported("%s: an entry holds the closing brackets of the source" % sf.path)
    parts.append(sf.epilogue)
    return "".join(parts)
