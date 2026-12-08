"""The authoring archive: schema, importer of the pack folders, exporter, the committed overlay and the review flow.

See docs/adr/0027-sqlite-authoring-archive-and-exporter.md. In short:

- the pack folders (`AzerothUnspoken*/`) hold the **approved** content and stay what the game reads;
- `authoring/*.csv` (the overlay) holds what is not approved yet (drafts, content in review, retired content), the
  authors, the reviews and the changelog, as text that diffs well in a pull request;
- the SQLite file is generated from both (`build`) and is never committed;
- `export` writes the pack folders from the **approved** intentions and moves them out of the overlay.

The arc definitions, the dialogue scripts and the journal texts of the arcs (#143) are read from the folders into the
tables `arc`, `script` and `arc_text` and written back from them; they are approved content of the folders (they do not
go through the review flow or the overlay yet).
"""
import csv
import datetime
import hashlib
import io
import json
import os
import re
import sqlite3

import literary
import lualit
import packfiles
import structures
from lualit import Unsupported

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
OVERLAY_DIR = os.path.join(ROOT, "authoring")
DB_PATH = os.path.join(ROOT, "build", "authoring.sqlite")

STATES = ("draft", "review", "approved", "retired")
SPEAKERS = ("narrator", "inner", "character", "npc")
DEPTHS = ("natural", "literary", "elevated")
LEGACY = "legacy"

# the selection index of ADR 0024 (Engine.INDEX_DIMENSIONS): scope, condition, key prefix, kind of value
INDEX_DIMENSIONS = (
    (None, "zone", "z:", str), (None, "subzone", "s:", str), ("place", "mapID", "pm:", (int, float)),
    ("place", "zone", "pz:", str), (None, "class", "c:", str), (None, "race", "r:", str), (None, "mood", "m:", str),
    (None, "ctype", "t:", str), (None, "time", "h:", str),
)

PIECE_COLUMNS = ("intention_id", "meter", "rhyme_scheme", "lines", "stanzas", "refrain", "singable", "lore_ref",
                 "metre_status", "lore_status", "originality_status", "note")
# the fields of a piece a draft may give (`piece` in a drafts line) or `cli piece` may set
PIECE_FIELDS = ("meter", "rhyme_scheme", "lines", "stanzas", "refrain", "singable", "lore_ref", "note")
OVERLAY_TABLES = {
    # file: (table, columns, key)
    "authors.csv": ("author", ("id", "name", "kind", "note"), ("id",)),
    "intentions.csv": ("intention", ("id", "pack_id", "state", "author_id", "events", "category", "speaker", "form",
                                     "styles", "depth", "tags", "theme", "motifs", "tier", "kind", "parts", "part_order",
                                     "chainable", "genre", "purpose", "piece_origin", "stanza_show", "weight", "cooldown",
                                     "conditions", "extra", "attribution", "invented_lore"), ("id",)),
    "variants.csv": ("variant", ("intention_id", "lang", "ord", "text", "depth"), ("intention_id", "lang", "ord")),
    "reviews.csv": ("review", ("id", "intention_id", "reviewer", "verdict", "note", "date"), ("id",)),
    "changelog.csv": ("changelog", ("id", "date", "author", "action", "intention_id", "from_state", "to_state", "note"), ("id",)),
    # the editorial record of every literary piece (#128), approved ones too: the folders cannot hold it
    "pieces.csv": ("piece_meta", PIECE_COLUMNS, ("intention_id",)),
}
JSON_COLUMNS = {"events", "styles", "depth", "tags", "motifs", "tier", "parts", "chainable", "conditions", "extra"}
# monologues (#99): the rule field `order` is the column part_order (ORDER is an SQL keyword)
MONOLOGUE_PARTS = (2, 3)
PRIVATE_SPEAKERS = ("narrator", "inner")
# D16 (#130, #163): a literary form (tag lore or genre_*) is never in a public voice (the engine's PUBLIC_SPEAKERS)
PUBLIC_SPEAKERS = ("narrator", "character")
TIERS = {"generic": 0, "situation": 1, "region": 1, "zone": 2, "subzone": 3, "landmark": 4}
MAX_MOTIFS = 3
# the emotions of R4 (Engine.EMOTIONS in Engine/RuleEngine.lua; Tests/check_archive.py checks the two lists match)
EMOTIONS = ("serene", "happy", "determined", "curious", "worried", "tense", "furious", "melancholic", "nostalgic",
            "admiring")


class ArchiveError(Exception):
    """A request the archive refuses (unknown id, invalid transition, invalid content)."""


# ---- database ----------------------------------------------------------------------------------------------------

class Archive(sqlite3.Connection):
    """A connection that also carries the report of the import that built it."""
    report = None


def connect(path=":memory:"):
    if path != ":memory:":
        os.makedirs(os.path.dirname(os.path.abspath(path)), exist_ok=True)
    con = sqlite3.connect(path, factory=Archive)
    con.row_factory = sqlite3.Row
    con.execute("PRAGMA foreign_keys = ON")
    return con


def create_schema(con):
    with open(os.path.join(HERE, "schema.sql"), encoding="utf-8") as f:
        con.executescript(f.read())
    con.execute("INSERT INTO meta VALUES ('schema', '2')")


def now():
    """The time stamp of a review or changelog row (UTC, to the second); `AU_ARCHIVE_NOW` fixes it for the tests."""
    return os.environ.get("AU_ARCHIVE_NOW") or datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")


def row_id(*parts):
    """A sortable id: the time stamp and a short hash of what the row is about."""
    stamp = now().replace("-", "").replace(":", "")
    return stamp + "-" + hashlib.sha1("|".join(map(str, parts)).encode("utf-8")).hexdigest()[:10]


def jdump(v):
    return None if v is None else json.dumps(v, ensure_ascii=False, separators=(",", ":"))


def jload(s):
    return None if s is None else json.loads(s)


# ---- the selection index key of a rule (mirrors Engine.IndexKeys) --------------------------------------------------

def _pure(when):
    """No `chance`, no `func`, no code anywhere in the conditions: the rule can be placed in an index group."""
    if isinstance(when, dict):
        if lualit.LUA in when:
            return False
        for k, v in when.items():
            if k in ("chance", "func") or not _pure(v):
                return False
    elif isinstance(when, list):
        return all(_pure(x) for x in when)
    return True


def index_keys(when):
    """The groups of the selection index the conditions put a rule in (ADR 0024); ['*'] = the generic group."""
    if not isinstance(when, dict) or not _pure(when):
        return ["*"]
    for scope, name, prefix, kind in INDEX_DIMENSIONS:
        holder = when.get(scope) if scope else when
        if not isinstance(holder, dict):
            continue
        v = holder.get(name)
        values = v if isinstance(v, list) else [v] if v is not None else []
        if values and all(isinstance(x, kind) and not isinstance(x, bool) for x in values):
            keys = []
            for x in values:
                k = prefix + (x.lower() if isinstance(x, str) else str(x))
                if k not in keys:
                    keys.append(k)
            return keys
    return ["*"]


# ---- the closed vocabularies of themes and motifs (#90) ------------------------------------------------------------

_VOCAB = {}


def vocabulary(root=ROOT):
    """The themes and motifs declared by the base (`AzerothUnspoken/Data/Themes.lua`), read as data like the rules."""
    if root not in _VOCAB:
        path = os.path.join(root, "AzerothUnspoken", "Data", "Themes.lua")
        themes, motifs = set(), set()
        if os.path.exists(path):
            p = packfiles._parser(packfiles.read(path))
            if p.skip_to("RegisterPack"):
                p.expect("(")
                for f in p.table().fields:
                    if f.key in ("themes", "motifs") and isinstance(f.value, lualit.Table):
                        (themes if f.key == "themes" else motifs).update(lualit.to_python(f.value))
        _VOCAB[root] = (themes, motifs)
    return _VOCAB[root]


# ---- intentions ---------------------------------------------------------------------------------------------------

def ensure_author(con, id, name=None, kind="ai", note=""):
    if con.execute("SELECT 1 FROM author WHERE id = ?", (id,)).fetchone() is None:
        con.execute("INSERT INTO author VALUES (?, ?, ?, ?)", (id, name or id, kind, note))


def insert_intention(con, id, pack_id, rule, state="approved", author=LEGACY, attribution="", invented_lore=False,
                     origin="folders"):
    """Inserts one intention from a normalized rule dict (see packfiles.rule_data)."""
    pack = con.execute("SELECT region, area FROM pack WHERE id = ?", (pack_id,)).fetchone()
    if pack is None:
        raise ArchiveError("unknown pack: %s" % pack_id)
    rule = dict(rule)
    events = rule.pop("event", None) or []
    known = {k: rule.pop(k, None) for k in ("category", "speaker", "form", "styles", "depth", "tags", "weight", "cooldown",
                                            "conditions", "theme", "motifs", "tier", "kind", "parts", "order", "chainable",
                                            "genre", "purpose", "origin", "show")}
    extra = dict(rule) or None
    keys = index_keys(known["conditions"])
    con.execute(
        "INSERT INTO intention (id, pack_id, state, author_id, events, category, speaker, form, styles, depth, tags, theme,"
        " motifs, tier, kind, parts, part_order, chainable, genre, purpose, piece_origin, stanza_show, weight, cooldown,"
        " conditions, extra, ctx, region, area, attribution, invented_lore, origin)"
        " VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)",
        (id, pack_id, state, author, jdump(events), known["category"], known["speaker"], known["form"],
         jdump(known["styles"]), jdump(known["depth"]), jdump(known["tags"]), known["theme"], jdump(known["motifs"]),
         jdump(known["tier"]), known["kind"], jdump(known["parts"]), known["order"], jdump(known["chainable"]),
         known["genre"], known["purpose"], known["origin"], known["show"], known["weight"], known["cooldown"],
         jdump(known["conditions"]), jdump(extra), ",".join(keys), pack["region"], pack["area"], attribution or "", int(bool(invented_lore)),
         origin))


def _depth_column(d):
    """The depth of a variant as a column: a name, or a JSON list when the variant is written for several depths (the
    road songs of the verses pack, #128)."""
    return jdump(d) if isinstance(d, list) else d


def _depth_value(s):
    return jload(s) if s and s.startswith("[") else s


def set_variants(con, id, lang, variants):
    con.execute("DELETE FROM variant WHERE intention_id = ? AND lang = ?", (id, lang))
    con.executemany("INSERT INTO variant VALUES (?,?,?,?,?)",
                    [(id, lang, i, v["text"], _depth_column(v.get("depth"))) for i, v in enumerate(variants)])


def reindex(con, ids=None):
    """Rebuilds the search indexes (intention_event, _register, _depth, _tag, _motif) from the JSON of the intentions."""
    where, args = "", ()
    if ids is not None:
        ids = list(ids)
        where, args = " WHERE id IN (%s)" % ",".join("?" * len(ids)), tuple(ids)
        for t in ("event", "register", "depth", "tag"):
            con.execute("DELETE FROM intention_%s WHERE intention_id IN (%s)" % (t, ",".join("?" * len(ids))), args)
        con.execute("DELETE FROM intention_motif WHERE intention_id IN (%s)" % ",".join("?" * len(ids)), args)
    rows = con.execute("SELECT id, events, styles, depth, tags, motifs FROM intention" + where, args).fetchall()
    for table, col in (("event", "events"), ("register", "styles"), ("depth", "depth"), ("tag", "tags"), ("motif", "motifs")):
        con.executemany("INSERT OR IGNORE INTO intention_%s VALUES (?,?,?)" % table,
                        [(r["id"], i, str(v)) for r in rows for i, v in enumerate(jload(r[col]) or [])])
    if ids is None:
        reindex_structures(con)


def reindex_structures(con):
    """Rebuilds the search indexes of the arcs (`arc_step`) and the scripts (`script_node`, `script_reply`)."""
    for t in ("arc_step", "script_node", "script_reply"):
        con.execute("DELETE FROM " + t)
    for r in con.execute("SELECT id, definition FROM arc").fetchall():
        for i, st in enumerate(jload(r["definition"]).get("steps") or []):
            if isinstance(st, dict):
                con.execute("INSERT INTO arc_step VALUES (?,?,?,?,?,?,?)", (r["id"], i, st.get("from"), st.get("to"),
                            jdump(st.get("on")), st.get("wait"), st.get("choose")))
    for r in con.execute("SELECT key, definition FROM script").fetchall():
        d = jload(r["definition"])
        for n, node in (d.get("nodes") or {}).items():
            con.execute("INSERT INTO script_node VALUES (?,?,?,?)", (r["key"], n, node.get("event"), jdump(node.get("choices"))))
        for rid, c in (d.get("choices") or {}).items():
            con.execute("INSERT INTO script_reply VALUES (?,?,?,?,?,?)", (r["key"], rid, c.get("go"), c.get("flag"),
                        c.get("relation"), jdump(c.get("label"))))


def get_rule(con, id):
    """The rule of an intention as normalized data, the inverse of insert_intention."""
    r = con.execute("SELECT * FROM intention WHERE id = ?", (id,)).fetchone()
    if r is None:
        raise ArchiveError("unknown intention: %s" % id)
    out = {"event": jload(r["events"])}
    for k in ("category", "speaker", "form"):
        if r[k] is not None:
            out[k] = r[k]
    for k in ("styles", "depth", "tags", "conditions"):
        if r[k] is not None:
            out[k] = jload(r[k])
    for k in ("weight", "cooldown"):
        if r[k] is not None:
            out[k] = r[k]
    if r["tier"] is not None:
        out["tier"] = jload(r["tier"])
    if r["theme"] is not None:
        out["theme"] = r["theme"]
    if r["motifs"] is not None:
        out["motifs"] = jload(r["motifs"])
    if r["kind"] is not None:
        out["kind"] = r["kind"]
    if r["parts"] is not None:
        out["parts"] = jload(r["parts"])
    if r["part_order"] is not None:
        out["order"] = r["part_order"]
    if r["chainable"] is not None:
        out["chainable"] = jload(r["chainable"])
    for k, col in (("genre", "genre"), ("purpose", "purpose"), ("origin", "piece_origin"), ("show", "stanza_show")):
        if r[col] is not None:
            out[k] = r[col]
    out.update(jload(r["extra"]) or {})
    return out


def get_variants(con, id, lang):
    out = []
    for v in con.execute("SELECT text, depth FROM variant WHERE intention_id = ? AND lang = ? ORDER BY ord", (id, lang)):
        item = {"text": v["text"]}
        if v["depth"]:
            item["depth"] = _depth_value(v["depth"])
        out.append(item)
    return out


def get_arc(con, id):
    """The definition of an arc as data (what `NS:RegisterArcs` takes)."""
    r = con.execute("SELECT definition FROM arc WHERE id = ?", (id,)).fetchone()
    if r is None:
        raise ArchiveError("unknown arc: %s" % id)
    return jload(r["definition"])


def get_arc_text(con, id, lang):
    """The journal texts of an arc in a language (what `NS:AddArcTexts` takes), or None."""
    r = con.execute("SELECT text FROM arc_text WHERE arc_id = ? AND lang = ?", (id, lang)).fetchone()
    return jload(r["text"]) if r else None


def get_script(con, key):
    """A dialogue script as data (what `NS:RegisterDialogues` takes under `scripts`)."""
    r = con.execute("SELECT definition FROM script WHERE key = ?", (key,)).fetchone()
    if r is None:
        raise ArchiveError("unknown script: %s" % key)
    return jload(r["definition"])


# ---- the pack folders ---------------------------------------------------------------------------------------------

def parse_toc(path):
    meta, files = {}, []
    with open(path, encoding="utf-8") as f:
        for line in f.read().splitlines():
            line = line.strip()
            m = re.match(r"##\s*([^:]+):\s*(.*)$", line)
            if m:
                meta[m.group(1).strip()] = m.group(2).strip()
            elif line and not line.startswith("#"):
                files.append(line.replace("\\", "/"))
    return meta, files


def discover(root):
    """The files of the folders the archive reads: [(role, relative path, region, lang)]. Folders without a language or
    a region (the base, the example, the verses) are read only for the rules of `Data/Registry*.lua` of the base and for its
    arc definitions (`Data/Arcs.lua`) and dialogue scripts (`Data/Dialogues.lua`), and in another folder (the verses,
    #128) for its `Registry*.lua` and `Texts*.lua`, whose language is the one their `AddTexts` call names (lang None).
    A language folder holds base and regional texts in the tree of ADR 0063 (`packfiles.tree_region` tells them apart)."""
    base = "AzerothUnspoken"
    out = []
    for d in sorted(os.listdir(root)):
        toc = os.path.join(root, d, d + ".toc")
        if not (d.startswith(base) and os.path.isfile(toc)):
            continue
        meta, files = parse_toc(toc)
        # C0b: the dictionary of the compact sources (tools/build_codec.py) is not content; ADR 0063 (LANG-3): nor the
        # interface, grammar and key binding names of a language folder (Interface/), which the archive does not hold
        files = [f for f in files if os.path.basename(f) != "Codec.lua" and not f.startswith("Interface/")]
        lang, region = meta.get("X-AzerothUnspoken-Language"), meta.get("X-AzerothUnspoken-Region")
        if d == base:
            out += [("rules", "%s/%s" % (d, f), None, None) for f in files if re.match(r"Data/Registry[A-Za-z]*\.lua$", f)]
            out += [("arcs", "%s/%s" % (d, f), None, None) for f in files if f == "Data/Arcs.lua"]
            out += [("scripts", "%s/%s" % (d, f), None, None) for f in files if f == "Data/Dialogues.lua"]
        elif lang:
            out += [("texts", "%s/%s" % (d, f), region or packfiles.tree_region(f), lang)
                    for f in files if f.endswith(".lua")]
        elif region:
            out += [("rules", "%s/%s" % (d, f), region, None) for f in files if f.endswith(".lua")]
        else:
            out += [("rules", "%s/%s" % (d, f), None, None) for f in files if re.match(r"Registry[A-Za-z]*\.lua$", f)]
            out += [("texts", "%s/%s" % (d, f), None, None) for f in files if re.match(r"Texts[A-Za-z0-9_]*\.lua$", f)]
    return out


def import_folders(con, root):
    """Reads the pack folders into the database as approved intentions, arcs and scripts. Returns a report dict (counts,
    skipped files). A rules file whose rules are computed by code (a loop, a helper function) is not archived: it stays Lua."""
    ensure_author(con, LEGACY, "Content written before the archive", "legacy")
    files = discover(root)
    skipped, problems, parsed = [], [], []
    rules = {}
    for role, rel, region, lang in files:
        if role != "rules":
            continue
        src = packfiles.read(os.path.join(root, rel))
        try:
            sf = packfiles.parse_rules(rel, src, region)
        except Unsupported as e:
            m = re.search(r'RegisterPack\(\{\s*id\s*=\s*"([^"]+)"', src)
            skipped.append({"path": rel, "pack_id": m.group(1) if m else None,
                            "reason": "the rules are computed by code (%s)" % e})
            continue
        if sf.pack_id in rules:
            problems.append("pack %s is in two rules files" % sf.pack_id)
            continue
        rules[sf.pack_id] = sf
        parsed.append(sf)
    skipped_packs = {s["pack_id"] for s in skipped if s["pack_id"]}
    for sf in parsed:
        con.execute("INSERT INTO pack VALUES (?,?,?,?,?,?)", (sf.pack_id, sf.pack_name or "", sf.region, sf.area,
                                                              jdump(sf.languages), sf.path))
        _store_file(con, sf, sf.pack_id)
        for id, entry in sf.entries.items():
            if con.execute("SELECT 1 FROM intention WHERE id = ?", (id,)).fetchone():
                problems.append("intention %s is in two packs" % id)
                continue
            insert_intention(con, id, sf.pack_id, entry.data)
    for role, rel, region, lang in files:
        if role not in ("arcs", "scripts"):
            continue
        src = packfiles.read(os.path.join(root, rel))
        try:
            sf = (packfiles.parse_arcs if role == "arcs" else packfiles.parse_scripts)(rel, src)
        except Unsupported as e:
            m = re.search(r'Register(?:Arcs|Dialogues)\(\{\s*pack\s*=\s*"([^"]+)"', src)
            skipped.append({"path": rel, "pack_id": m.group(1) if m else None,
                            "reason": "the %s are computed by code (%s)" % ("arcs" if role == "arcs" else "scripts", e)})
            continue
        if sf.pack_id not in rules:
            problems.append("%s: %s of an unknown pack %s" % (rel, "arcs" if role == "arcs" else "scripts", sf.pack_id))
            continue
        packfiles.link(src, [sf])
        _store_file(con, sf, sf.pack_id)
        table = "arc" if role == "arcs" else "script"
        for id, entry in sf.entries.items():
            if con.execute("SELECT 1 FROM %s WHERE %s = ?" % (table, "id" if role == "arcs" else "key"), (id,)).fetchone():
                problems.append("%s %s is defined twice" % ("arc" if role == "arcs" else "script", id))
                continue
            con.execute("INSERT INTO %s VALUES (?,?,?)" % table, (id, sf.pack_id, jdump(entry.data)))
    skipped_texts = {}
    for role, rel, region, lang in files:
        if role != "texts":
            continue
        src = packfiles.read(os.path.join(root, rel))
        try:
            # one regional table, or every AddTexts table of the file (a class or race file holds one per pack)
            tables = [packfiles.parse_texts(rel, src, region)] if region else packfiles.parse_text_tables(rel, src)
            arc_texts = [packfiles.parse_arc_texts(rel, src)] if "AddArcTexts" in src else []
            packfiles.link(src, tables + arc_texts)
        except Unsupported as e:
            problems.append("%s: %s" % (rel, e))
            continue
        for sf in sorted(tables + arc_texts, key=lambda x: x.part):
            if sf.role == "arc_texts":
                if sf.pack_id not in skipped_packs:
                    _import_arc_texts(con, rel, sf, lang, rules, problems)
                continue
            if sf.pack_id in skipped_packs:
                skipped_texts.setdefault(sf.pack_id, {}).setdefault(sf.lang, 0)
                skipped_texts[sf.pack_id][sf.lang] += len(sf.entries)
                continue
            if sf.pack_id not in rules:
                problems.append("%s: texts of an unknown pack %s" % (rel, sf.pack_id))
                continue
            if lang is not None and sf.lang != lang:
                problems.append("%s: language %s in the file, %s in the .toc" % (rel, sf.lang, lang))
            if lang is None and sf.lang not in (jload(con.execute("SELECT languages FROM pack WHERE id = ?",
                                                                  (sf.pack_id,)).fetchone()["languages"]) or []):
                problems.append("%s: language %s is not one of the pack's" % (rel, sf.lang))
            _store_file(con, sf, sf.pack_id)
            for id, entry in sf.entries.items():
                row = con.execute("SELECT pack_id FROM intention WHERE id = ?", (id,)).fetchone()
                if row is None:
                    problems.append("%s: texts for the unknown intention %s" % (rel, id))
                elif row["pack_id"] != sf.pack_id:
                    problems.append("%s: %s belongs to the pack %s" % (rel, id, row["pack_id"]))
                else:
                    if con.execute("SELECT 1 FROM variant WHERE intention_id = ? AND lang = ?", (id, sf.lang)).fetchone():
                        problems.append("%s: texts of %s repeated in %s" % (rel, id, sf.lang))
                        continue
                    set_variants(con, id, sf.lang, entry.data)
    for s in skipped:
        s["texts"] = skipped_texts.get(s["pack_id"], {})
    con.execute("INSERT OR REPLACE INTO meta VALUES ('skipped', ?)", (jdump(skipped),))
    con.execute("INSERT OR REPLACE INTO meta VALUES ('problems', ?)", (jdump(problems),))
    return {"skipped": skipped, "problems": problems}


def _import_arc_texts(con, rel, at, lang, rules, problems):
    """The journal texts of one `AddArcTexts` table into the database."""
    if at.pack_id not in rules:
        problems.append("%s: arc texts of an unknown pack %s" % (rel, at.pack_id))
        return
    if at.lang != lang:
        problems.append("%s: arc texts in %s, the .toc says %s" % (rel, at.lang, lang))
    _store_file(con, at, at.pack_id)
    for id, entry in at.entries.items():
        row = con.execute("SELECT pack_id FROM arc WHERE id = ?", (id,)).fetchone()
        if row is None:
            problems.append("%s: journal texts for the unknown arc %s" % (rel, id))
        elif row["pack_id"] != at.pack_id:
            problems.append("%s: the arc %s belongs to the pack %s" % (rel, id, row["pack_id"]))
        elif con.execute("SELECT 1 FROM arc_text WHERE arc_id = ? AND lang = ?", (id, at.lang)).fetchone():
            problems.append("%s: journal texts of %s repeated in %s" % (rel, id, at.lang))
        else:
            con.execute("INSERT INTO arc_text VALUES (?,?,?)", (id, at.lang, jdump(entry.data)))


def _store_file(con, sf, pack_id):
    con.execute("INSERT INTO source_file VALUES (?,?,?,?,?,?,?,?)",
                (sf.path, sf.part, sf.role, pack_id, sf.region, sf.lang, sf.prelude, sf.epilogue))
    con.executemany("INSERT INTO source_chunk VALUES (?,?,?,?,?,?,?)",
                    [(sf.path, sf.part, i, c[0], c[1], c[3], c[2]) for i, c in enumerate(sf.chunks)])


def load_file(con, path, part=0):
    """A SourceFile from the database (what export needs to write a file back)."""
    f = con.execute("SELECT * FROM source_file WHERE path = ? AND part = ?", (path, part)).fetchone()
    sf = packfiles.SourceFile(path, f["role"], f["prelude"], f["epilogue"])
    sf.pack_id, sf.region, sf.lang, sf.part = f["pack_id"], f["region"], f["lang"], part
    for c in con.execute("SELECT kind, ref, text, sig FROM source_chunk WHERE path = ? AND part = ? ORDER BY seq", (path, part)):
        sf.chunks.append((c["kind"], c["ref"], c["text"], c["sig"]))
    return sf


def _db_ids(con, sf):
    """The ids the database holds for the group of files of `sf` (the same role, pack and language)."""
    if sf.role == "texts":
        return {r["id"] for r in con.execute(
            "SELECT DISTINCT intention_id AS id FROM variant v JOIN intention i ON i.id = v.intention_id"
            " WHERE i.pack_id = ? AND v.lang = ?", (sf.pack_id, sf.lang))}
    if sf.role == "arcs":
        return {r["id"] for r in con.execute("SELECT id FROM arc WHERE pack_id = ?", (sf.pack_id,))}
    if sf.role == "scripts":
        return {r["key"] for r in con.execute("SELECT key FROM script WHERE pack_id = ?", (sf.pack_id,))}
    return {r["id"] for r in con.execute("SELECT arc_id AS id FROM arc_text t JOIN arc a ON a.id = t.arc_id"
                                         " WHERE a.pack_id = ? AND t.lang = ?", (sf.pack_id, sf.lang))}


def _db_data(con, sf, id):
    """The data of one entry of the group of `sf`, or None when the database no longer holds it as approved content."""
    if sf.role == "texts":
        row = con.execute("SELECT state FROM intention WHERE id = ?", (id,)).fetchone()
        v = get_variants(con, id, sf.lang)
        return v if row and row["state"] == "approved" and v else None
    if sf.role == "arcs":
        return get_arc(con, id)
    if sf.role == "scripts":
        return get_script(con, id)
    return get_arc_text(con, id, sf.lang)


RENDERERS = {"rules": packfiles.render_rule, "texts": packfiles.render_variants, "arcs": packfiles.render_arc,
             "scripts": packfiles.render_script, "arc_texts": packfiles.render_arc_text}


# The entries a texts file written as a table holds at most (#138): an intention is about 3.5 constants in a language (its
# id and its variants), so 20,000 stay near 70,000 of the 262,143 constants Lua allows in one function (packfiles). Past it
# the new entries of the pack and language go to the next file, `<name>_2.lua`, listed in the .toc after the last one.
TEXTS_PER_FILE = 20000


def _is_source(sf):
    """C0b: the entries of the file are a source string (`[==[`), read in pieces: one constant, whatever its size."""
    return re.search(r"\[=*\[\Z", sf.prelude) is not None


def _continued(path):
    """The first lines of the file that continues `path`."""
    return ("-- Continued from %s: a file holds at most %s entries (Lua keeps at most %s constants in a function, "
            "#138).\n" % (os.path.basename(path), "{:,}".format(TEXTS_PER_FILE), "{:,}".format(packfiles.LUA_MAX_CONSTANTS)))


def _next_file(sf, taken, n):
    """A new, empty texts file after `sf` in its group: the n-th one (`Classes_2.lua`), with the prelude of the first file
    of the group (`sf`) and the end of its call."""
    stem, ext = os.path.splitext(re.sub(r"_\d+(\.lua)$", r"\1", sf.path))
    while "%s_%d%s" % (stem, n, ext) in taken:
        n += 1
    new = packfiles.SourceFile("%s_%d%s" % (stem, n, ext), sf.role, _continued(sf.path) + sf.prelude,
                               sf.epilogue.split("\n", 1)[0] + "\n")
    new.pack_id, new.region, new.lang = sf.pack_id, sf.region, sf.lang
    return new, n


def _toc_insert(root, out_root, after, path):
    """Lists `path` in the .toc of its folder right after `after` (paths relative to the repository); with no `after`,
    after the last file of the same directory, or at the end."""
    folder, name = path.split("/", 1)
    toc = folder + "/" + folder + ".toc"
    src = os.path.join(out_root, toc) if os.path.exists(os.path.join(out_root, toc)) else os.path.join(root, toc)
    lines = packfiles.read(src).split("\n")
    listed = [l.strip().replace("\\", "/") for l in lines]
    rel_after = after and after.split("/", 1)[1]
    found = [i for i, l in enumerate(listed) if (l == rel_after if after else l and os.path.dirname(l) == os.path.dirname(name))]
    at = found[-1] if found else max(i for i, l in enumerate(lines) if l.strip())
    # the .toc of the download writes its paths with backslashes
    lines.insert(at + 1, name.replace("/", "\\"))
    packfiles.write(os.path.join(out_root, toc), "\n".join(lines))
    return toc


# the folders of the tree of a language folder that hold base texts (ADR 0063)
_TREE = re.compile(r"^([^/]+)/Texts/(?:General|Classes|Races)/[^/]+\.lua$")


def _tree_file(path, lang):
    """The start of a new base texts file of a language folder (a class, a race or a category with no file yet)."""
    kind, stem = path.rsplit("/", 2)[1:]
    context = packfiles.context_key(path.split("/", 1)[1])
    what = ("One source per pack, context \"%s\": built at login only for a character of this %s (LANG-2)" % (
        context, context.split(":")[0])) if context else "One call per pack"
    return ("-- Base texts in %s, ADR 0063: %s/%s. %s; the rules are in Data/Registry*.lua of the base addon.\n"
            "local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first\n"
            % (lang, kind, stem[:-4], what))


def _route_tree(con, folder, first, new, files, keys, added, tocs, members):
    """Sends the new ids of a base pack and language to the files the tree of ADR 0063 names (`packfiles.tree_path`):
    the class, the race or the category of each rule; past TEXTS_PER_FILE entries, `<name>_2.lua`. A file that does not
    hold the pack yet gets a new call: `AddTexts` in a general file, a `RegisterContextTexts` source in a class or a race
    file (LANG-2); a file that does not exist yet is made and listed in the .toc."""
    rules_path = con.execute("SELECT rules_path FROM pack WHERE id = ?", (first.pack_id,)).fetchone()["rules_path"]
    category = re.sub(r"^Registry", "", os.path.splitext(os.path.basename(rules_path))[0])

    def held(path):
        return sum(1 for k in keys if k[0] == path for c in files[k].chunks if c[0] == "entry") + \
            sum(len(added.get(k, ())) for k in keys if k[0] == path)

    for id in new:
        dest = "%s/%s" % (folder, packfiles.tree_path(category, get_rule(con, id)))
        path, n, before = dest, 1, None
        while held(path) >= TEXTS_PER_FILE:
            n += 1
            path, before = "%s_%d.lua" % (dest[:-4], n), path
        k = next((k for k in members if k[0] == path), None)
        if k is None:
            parts = [x for x in keys if x[0] == path]
            context = packfiles.context_key(path.split("/", 1)[1])
            if context:
                call = '\nNS:RegisterContextTexts("%s", "%s", "%s", [==[' % (context, first.lang, first.pack_id)
                end = "]==])\n"
            else:
                call, end = '\nNS:AddTexts("%s", {' % first.lang, '}, "%s")\n' % first.pack_id
            if not parts:
                tocs.append((before, path))
                head = _tree_file(path, first.lang)
                call = (_continued(before) + head if before else head) + call
            sf = packfiles.SourceFile(path, "texts", call, end)
            sf.pack_id, sf.lang, sf.context = first.pack_id, first.lang, context
            sf.part = max((files[x].part for x in parts), default=-1) + 1
            k = (path, sf.part)
            files[k] = sf
            keys.append(k)
            members.append(k)
        added.setdefault(k, []).append(id)


def export_folders(con, root, out_root=None, canonical=False):
    """Writes the pack folders from the approved intentions, the arcs and the scripts. `root` is where the folders are read
    for their layout (the layout is in the database), `out_root` where they are written (default: `root`). With
    `canonical`, every entry is rendered again instead of being kept as written (used to test the renderer). Returns the
    paths written. The ids no file holds yet go to the first file of their group (the same role, pack and language); a
    texts file written as a table takes them while it holds fewer than TEXTS_PER_FILE entries, then the next file of
    the group, then a new file (added to the .toc). In the tree of a language folder (ADR 0063) a new base line goes to
    the file of its class, race or category instead (`_route_tree`). A file over packfiles.SAFE_CONSTANTS is refused."""
    out_root = out_root or root
    written = []
    keys = [(r["path"], r["part"]) for r in con.execute("SELECT path, part FROM source_file ORDER BY path, part")]
    files = {k: load_file(con, *k) for k in keys}
    group = lambda sf: (sf.role, sf.pack_id, sf.lang)   # noqa: E731
    held = {}      # group -> ids some file of the database holds
    members = {}   # group -> its files, in order
    for k in keys:
        sf = files[k]
        if sf.role != "rules":
            held.setdefault(group(sf), set()).update(c[1] for c in sf.chunks if c[0] == "entry")
            members.setdefault(group(sf), []).append(k)
    added = {}     # file -> the ids no file holds that go to it
    tocs = []
    for g, ks in members.items():
        first = files[ks[0]]
        ids = _db_ids(con, first)
        new = sorted(i for i in ids - held[g] if _db_data(con, first, i) is not None)
        if not new:
            continue
        # ADR 0063: a base line of a language folder goes to the file of its class, race or category, whether the first
        # file of its group is a table (a general file) or a source (a class or a race file, LANG-2)
        tree = _TREE.match(first.path) if first.role == "texts" else None
        if tree:
            _route_tree(con, tree.group(1), first, new, files, keys, added, tocs, ks)
            continue
        if first.role != "texts" or _is_source(first):
            added[ks[0]] = new
            continue
        for k in ks:
            room = TEXTS_PER_FILE - sum(1 for c in files[k].chunks if c[0] == "entry" and c[1] in ids)
            added[k], new = new[:max(0, room)], new[max(0, room):]
        n = 2
        while new:
            sf, n = _next_file(first, {p for p, _ in files} | {p for p, _ in keys}, n)
            k = (sf.path, 0)
            keys.append(k)
            files[k] = sf
            tocs.append((ks[-1][0], sf.path))
            ks.append(k)
            added[k], new = new[:TEXTS_PER_FILE], new[TEXTS_PER_FILE:]
    texts = {}
    for k in sorted(keys):
        sf = files[k]
        if sf.role == "rules":
            current = {r["id"]: get_rule(con, r["id"]) for r in con.execute(
                "SELECT id FROM intention WHERE pack_id = ? AND state = 'approved' ORDER BY id", (sf.pack_id,))}
        else:
            have = {c[1] for c in sf.chunks if c[0] == "entry"} | set(added.get(k, ()))
            current = {}
            for id in sorted(have & _db_ids(con, sf)):
                data = _db_data(con, sf, id)
                if data is not None:
                    current[id] = data
        if canonical:
            sf.chunks = [c if c[0] == "gap" else (c[0], c[1], c[2], "-") for c in sf.chunks]
        texts.setdefault(k[0], []).append(packfiles.build(sf, current, RENDERERS[sf.role]))
    texts = {p: "".join(parts) for p, parts in texts.items()}
    for p, text in texts.items():
        n = packfiles.constants(text)
        if n > packfiles.SAFE_CONSTANTS:
            raise Unsupported("%s: about %s constants in one function (Lua allows %s): split the file" % (
                p, "{:,}".format(n), "{:,}".format(packfiles.LUA_MAX_CONSTANTS)))
    tocs = [_toc_insert(root, out_root, after, p) for after, p in tocs]
    for p, text in texts.items():
        target = os.path.join(out_root, p)
        if not os.path.exists(target) or packfiles.read(target) != text:
            packfiles.write(target, text)
            written.append(p)
    return written + sorted(set(tocs))


# ---- the overlay (committed text) ---------------------------------------------------------------------------------

def _csv_text(columns, rows):
    buf = io.StringIO(newline="")
    w = csv.writer(buf, lineterminator="\n")
    w.writerow(columns)
    w.writerows(rows)
    return buf.getvalue()


def overlay_rows(con, name):
    """The rows of one overlay table as lists of strings, sorted by key. The overlay holds the intentions that are not in
    the folders as approved content: drafts, content in review, retired, and approved ones waiting for `export`."""
    table, columns, key = OVERLAY_TABLES[name]
    order = ", ".join(key)
    cols = ", ".join(columns)
    if table == "intention":
        rows = con.execute("SELECT %s FROM intention WHERE state != 'approved' OR origin = 'overlay' ORDER BY %s" % (cols, order))
    elif table == "variant":
        rows = con.execute("SELECT %s FROM variant WHERE intention_id IN (SELECT id FROM intention WHERE state != 'approved'"
                           " OR origin = 'overlay') ORDER BY %s" % (cols, order))
    elif table == "author":
        rows = con.execute("SELECT %s FROM author WHERE id != ? ORDER BY %s" % (cols, order), (LEGACY,))
    else:
        rows = con.execute("SELECT %s FROM %s ORDER BY %s" % (cols, table, order))
    out = []
    for r in rows:
        out.append(["" if r[c] is None else str(r[c]) for c in columns])
    return out


def save_overlay(con, directory=OVERLAY_DIR):
    """Writes the overlay files (LF, UTF-8, sorted): the same database always gives the same text."""
    for name, (table, columns, key) in OVERLAY_TABLES.items():
        rows = overlay_rows(con, name)
        path = os.path.join(directory, name)
        if not rows and not os.path.exists(path):
            continue
        text = _csv_text(columns, rows)
        if not os.path.exists(path) or packfiles.read(path) != text:
            packfiles.write(path, text)


def load_overlay(con, directory=OVERLAY_DIR):
    """Reads the overlay into the database; an intention of the overlay replaces the one of the folders with the same id."""
    ensure_author(con, LEGACY, "Content written before the archive", "legacy")
    data = {}
    for name, (table, columns, key) in OVERLAY_TABLES.items():
        path = os.path.join(directory, name)
        if not os.path.exists(path):
            data[name] = []
            continue
        with open(path, encoding="utf-8", newline="") as f:
            reader = csv.reader(f)
            header = next(reader, None)
            if header is not None and tuple(header) != columns:
                raise ArchiveError("%s: unexpected columns %s" % (path, header))
            data[name] = [row for row in reader if row]
    for row in data["authors.csv"]:
        con.execute("INSERT OR REPLACE INTO author VALUES (?,?,?,?)", row)
    _, cols, _ = OVERLAY_TABLES["intentions.csv"]
    replaced = []
    for row in data["intentions.csv"]:
        r = dict(zip(cols, row))
        if con.execute("SELECT 1 FROM intention WHERE id = ?", (r["id"],)).fetchone():
            con.execute("DELETE FROM intention WHERE id = ?", (r["id"],))   # variants and indexes go with it
        rule = {"event": json.loads(r["events"])}
        for k in ("category", "speaker", "form"):
            if r[k] != "":
                rule[k] = r[k]
        for k in ("styles", "depth", "tags", "motifs", "tier", "parts", "chainable", "conditions"):
            if r[k] != "":
                rule[k] = json.loads(r[k])
        if r["theme"] != "":
            rule["theme"] = r["theme"]
        if r["kind"] != "":
            rule["kind"] = r["kind"]
        if r["part_order"] != "":
            rule["order"] = r["part_order"]
        for k, col in (("genre", "genre"), ("purpose", "purpose"), ("origin", "piece_origin")):
            if r[col] != "":
                rule[k] = r[col]
        if r["stanza_show"] != "":
            rule["show"] = int(r["stanza_show"])
        for k in ("weight", "cooldown"):
            if r[k] != "":
                rule[k] = json.loads(r[k])
        if r["extra"] != "":
            rule.update(json.loads(r["extra"]))
        ensure_author(con, r["author_id"])
        insert_intention(con, r["id"], r["pack_id"], rule, r["state"], r["author_id"], r["attribution"],
                         r["invented_lore"] == "1", origin="overlay")
        replaced.append(r["id"])
    for row in data["variants.csv"]:
        iid, lang, ord_, text, depth = row
        con.execute("INSERT INTO variant VALUES (?,?,?,?,?)", (iid, lang, int(ord_), text, depth or None))
    for row in data["pieces.csv"]:
        r = dict(zip(PIECE_COLUMNS, row))
        if con.execute("SELECT 1 FROM intention WHERE id = ?", (r["intention_id"],)).fetchone() is None:
            continue   # the record of a piece that no longer exists: dropped at the next save
        for k in ("lines", "stanzas"):
            r[k] = int(r[k]) if r[k] != "" else None
        for k in ("refrain", "singable"):
            r[k] = int(r[k] or 0)
        con.execute("INSERT OR REPLACE INTO piece_meta (%s) VALUES (%s)" % (", ".join(PIECE_COLUMNS),
                    ",".join("?" * len(PIECE_COLUMNS))), [r[c] for c in PIECE_COLUMNS])
    for row in data["reviews.csv"]:
        con.execute("INSERT OR REPLACE INTO review VALUES (?,?,?,?,?,?)", row)
    for row in data["changelog.csv"]:
        con.execute("INSERT OR REPLACE INTO changelog VALUES (?,?,?,?,?,?,?,?)", [x if x != "" else None for x in row[:5]] + [
            row[5] or None, row[6] or None, row[7]])
    return replaced


def build_db(path=":memory:", root=ROOT, overlay=OVERLAY_DIR):
    """A fresh database from the pack folders and the overlay. Returns the connection."""
    if path != ":memory:" and os.path.exists(path):
        os.remove(path)
    con = connect(path)
    create_schema(con)
    report = import_folders(con, root)
    replaced = load_overlay(con, overlay)
    reindex(con)
    con.commit()
    con.execute("INSERT OR REPLACE INTO meta VALUES ('overlay_replaced', ?)", (jdump(replaced),))
    con.commit()
    con.report = report
    return con


# ---- arcs and scripts ----------------------------------------------------------------------------------------------

ARC_EVENTS = ("arc_open", "arc_step", "arc_resolve")


def check_structures(con):
    """The problems of the arc definitions and the dialogue scripts of the archive, as `(level, ref, message)`: dangling
    transitions, unreachable states and nodes, missing languages, replies that put words in the player's mouth (see
    `structures.py`), and the lines of the arc events that do not name their arc. Errors block; warnings inform."""
    out = []
    languages = {r["id"]: jload(r["languages"]) or [] for r in con.execute("SELECT id, languages FROM pack")}
    speakers, arc_lines = {}, {}
    for r in con.execute("SELECT id, events, speaker, conditions FROM intention WHERE state = 'approved'"):
        cond = jload(r["conditions"]) or {}
        arc = cond.get("arc") if isinstance(cond, dict) else None
        for ev in jload(r["events"]) or []:
            speakers.setdefault(ev, set()).add(r["speaker"])
            if ev in ARC_EVENTS:
                if not isinstance(arc, dict) or not isinstance(arc.get("id"), str):
                    out.append(("error", r["id"], "the event '%s' needs a condition arc = { id = ... }" % ev))
                    continue
                st = arc.get("state")
                for state in (st if isinstance(st, list) else [st]):
                    arc_lines.setdefault(arc["id"], set()).add((ev, state))
    arcs = {r["id"]: (r["pack_id"], jload(r["definition"])) for r in con.execute("SELECT id, pack_id, definition FROM arc")}
    for id, (pack, d) in sorted(arcs.items()):
        texts = {r["lang"]: jload(r["text"]) for r in con.execute("SELECT lang, text FROM arc_text WHERE arc_id = ?", (id,))}
        out += structures.check_arc(id, d, texts, languages.get(pack, []), arc_lines.get(id, set()))
        states = d.get("states") or list(structures.BASE_STATES)
        for ev, state in sorted(arc_lines.get(id, set()), key=str):
            if state is not None and state not in states:
                out.append(("error", id, "a line of the event %s names the state '%s', which the arc does not have" % (ev, state)))
    for ref, st in sorted({(a, None) for a in arc_lines if a not in arcs}):
        out.append(("warning", ref, "lines of the arc events for an arc that this archive does not hold"))
    scripts = {r["key"]: (r["pack_id"], jload(r["definition"])) for r in con.execute("SELECT key, pack_id, definition FROM script")}
    raw = {k: d for k, (_, d) in scripts.items()}
    for key, (pack, _) in sorted(scripts.items()):
        out += structures.check_script(key, raw, languages.get(pack, []), speakers)
    return out


# ---- the review flow ----------------------------------------------------------------------------------------------

TRANSITIONS = {
    "submit": ("review", ("draft",)),
    "reject": ("draft", ("review",)),
    "approve": ("approved", ("draft", "review")),
    "retire": ("retired", ("draft", "review", "approved")),
    "restore": ("draft", ("retired",)),
}


def _emotion_problems(tags, cond):
    """R4: an `emo:` tag and the conditions `emotion`, `emotionMin`, `emotionMax` name known emotions (0..1)."""
    problems = []
    for t in tags if isinstance(tags, list) else []:
        if isinstance(t, str) and t.startswith("emo:") and t[4:] not in EMOTIONS:
            problems.append("unknown emotion in tag: %s" % t)
    if not isinstance(cond, dict):
        return problems
    wanted = cond.get("emotion")
    for e in wanted if isinstance(wanted, list) else ([wanted] if wanted is not None else []):
        if e not in EMOTIONS:
            problems.append("unknown emotion: %s" % e)
    for key in ("emotionMin", "emotionMax"):
        m = cond.get(key)
        if m is None:
            continue
        if not isinstance(m, dict) or not m:
            problems.append("%s must be { emotion = 0..1 }" % key)
            continue
        for e, n in m.items():
            if e not in EMOTIONS or isinstance(n, bool) or not isinstance(n, (int, float)) or not 0 <= n <= 1:
                problems.append("%s: %s = %s is not an emotion from 0 to 1" % (key, e, n))
    return problems


def _monologue_problems(con, r):
    """#99: a monologue chains two or three existing chainable phrases of a private voice; a chainable phrase is private;
    a rule field of a monologue is only on a monologue. The engine's validator checks the rest (form, register, theme,
    length) when the folders are loaded."""
    problems = []
    kind, parts, order, chainable = r["kind"], jload(r["parts"]), r["part_order"], jload(r["chainable"])
    if kind is not None and kind not in ("monologue", "stanzas"):
        problems.append("kind must be monologue or stanzas")
    if chainable is not None and chainable not in (True, False, "only"):
        problems.append('chainable must be true or "only"')
    if chainable and r["speaker"] not in PRIVATE_SPEAKERS:
        problems.append("a chainable phrase is for private voices (narrator, inner)")
    if kind != "monologue":
        if parts is not None or order is not None:
            problems.append("parts and order belong to a monologue")
        return problems
    if r["speaker"] not in PRIVATE_SPEAKERS:
        problems.append("a monologue is for private voices (narrator, inner)")
    if order is not None and order not in ("fixed", "free"):
        problems.append("order must be fixed or free")
    if not isinstance(parts, list) or not MONOLOGUE_PARTS[0] <= len(parts) <= MONOLOGUE_PARTS[1]:
        problems.append("a monologue has %d to %d parts" % MONOLOGUE_PARTS)
        return problems
    for part in parts:
        q = con.execute("SELECT kind, chainable, speaker, state FROM intention WHERE id = ?", (part,)).fetchone()
        if q is None:
            problems.append("part %s does not exist" % part)
        elif q["kind"] is not None or not jload(q["chainable"]):
            problems.append("part %s is not a chainable phrase" % part)
        elif q["speaker"] != r["speaker"]:
            problems.append("part %s speaks as %s, the monologue as %s" % (part, q["speaker"], r["speaker"]))
    return problems


def _literary_problems(con, r, rule):
    """#119, #127: the vocabularies of a piece, its fields only on a literary form, no placeholder in a song or a formula,
    and the shape of a song of stanzas (its frame, three to six stanzas of as many verses, the same in every language).
    The metre of the stanzas and the warnings are the engine's validator's and `literary_report`'s."""
    problems = []
    lit = literary.data(ROOT)
    if r["genre"] is not None and r["genre"] not in lit["genres"]:
        problems.append("unknown genre: %s" % r["genre"])
    if r["purpose"] is not None and r["purpose"] not in lit["purposes"]:
        problems.append("unknown purpose: %s" % r["purpose"])
    if r["piece_origin"] is not None:
        why = literary.origin_problem(r["piece_origin"], lit.get("cultures"))
        if why:
            problems.append(why)
    if not literary.is_literary(rule):
        if r["purpose"] is not None or r["piece_origin"] is not None:
            problems.append("purpose and origin belong to a literary form (a genre, the tag lore or genre_*)")
        return problems
    if r["category"] not in (None, "lore"):
        problems.append("a literary form is in the category lore, not %s (#118)" % r["category"])
    texts = {}
    for v in con.execute("SELECT lang, text FROM variant WHERE intention_id = ? ORDER BY lang, ord", (r["id"],)):
        texts.setdefault(v["lang"], []).append(v["text"])
    stanzas = r["kind"] == "stanzas"
    if r["stanza_show"] is not None and not stanzas:
        problems.append("show belongs to a song of stanzas (kind = stanzas)")
    for lang, items in texts.items():
        for i, t in enumerate(items):
            plain = t.replace(literary.STANZA_MARK, "", 1) if stanzas and i == 0 else t
            if r["genre"] in literary.FIXED_GENRES and re.search(r"\{[^{}]*\}", plain):
                problems.append("a %s keeps its words, no placeholder (%s)" % (r["genre"], lang))
                break
    if not stanzas:
        return problems
    if r["genre"] != "song":
        problems.append("a song of stanzas has genre song")
    if r["stanza_show"] is not None and r["stanza_show"] not in range(1, literary.STANZAS_SHOW_MAX + 1):
        problems.append("show must be 1 to %d" % literary.STANZAS_SHOW_MAX)
    shapes = {}
    for lang, items in texts.items():
        if items[0].count(literary.STANZA_MARK) != 1:
            problems.append("the first text in %s is the frame, with %s once" % (lang, literary.STANZA_MARK))
        if not literary.STANZAS[0] <= len(items) - 1 <= literary.STANZAS[1]:
            problems.append("%d stanzas in %s: a song has %d to %d" % ((len(items) - 1, lang) + literary.STANZAS))
        counts = {len(literary.verses(t)) for t in items[1:]}
        if len(counts) > 1:
            problems.append("the stanzas in %s have different numbers of verses %s" % (lang, sorted(counts)))
        shapes[lang] = literary.stanza_shape(items)
    if len(set(shapes.values())) > 1:
        problems.append("not the same stanzas in every language: %s" % sorted(shapes.items()))
    return problems


def check_content(con, id, stage="approve"):
    """The problems of an intention's content for a stage: "draft" (the shape is valid), "review" (and every language of
    the pack has a text) or "approve" (and invented lore in a narrator line has an attribution, decision D7). An empty
    list means the intention can go to that stage."""
    r = con.execute("SELECT * FROM intention WHERE id = ?", (id,)).fetchone()
    problems = []
    if not jload(r["events"]):
        problems.append("no event")
    if r["speaker"] not in SPEAKERS:
        problems.append("voice must be one of %s" % ", ".join(SPEAKERS))
    for d in jload(r["depth"]) or []:
        if d not in DEPTHS:
            problems.append("unknown depth: %s" % d)
    if r["weight"] is not None and not (isinstance(r["weight"], (int, float)) and r["weight"] > 0):
        problems.append("weight must be greater than 0")
    if r["conditions"] and lualit.LUA in r["conditions"]:
        problems.append("conditions with code cannot be written through the archive")
    themes, motifs = vocabulary()
    if r["theme"] is not None and r["theme"] not in themes:
        problems.append("unknown theme: %s" % r["theme"])
    ms = jload(r["motifs"]) or []
    if not isinstance(ms, list) or len(ms) > MAX_MOTIFS:
        problems.append("motifs must be a list of at most %d" % MAX_MOTIFS)
    else:
        for m in ms:
            if m not in motifs:
                problems.append("unknown motif: %s" % m)
    problems.extend(_emotion_problems(jload(r["tags"]) or [], jload(r["conditions"])))
    problems.extend(_monologue_problems(con, r))
    lit_tags = [t for t in (jload(r["tags"]) or []) if t == "lore" or str(t).startswith("genre_")]
    if lit_tags and r["speaker"] in PUBLIC_SPEAKERS:
        problems.append("tag %s: a literary form is for private voices (inner, npc), not %s (D16)" % (lit_tags[0], r["speaker"]))
    monologue = r["kind"] == "monologue"
    tier = jload(r["tier"])
    if tier is not None and tier not in TIERS and tier not in TIERS.values():
        problems.append("tier must be 0-4 or one of %s" % ", ".join(TIERS))
    pack = con.execute("SELECT languages FROM pack WHERE id = ?", (r["pack_id"],)).fetchone()
    langs = jload(pack["languages"]) or []
    for lang in sorted({v[0] for v in con.execute("SELECT lang FROM variant WHERE intention_id = ?", (id,))} | set(langs)):
        texts = [v["text"] for v in con.execute("SELECT text FROM variant WHERE intention_id = ? AND lang = ?", (id, lang))]
        if not texts and stage != "draft" and lang in langs and not monologue:
            problems.append("no text in %s" % lang)
        if texts and monologue:
            problems.append("a monologue has no texts of its own (%s): its parts are said" % lang)
        if len(set(texts)) != len(texts):
            problems.append("repeated variant in %s" % lang)
        for t in texts:
            if t != t.strip() or not t:
                problems.append("empty text or spaces around it in %s" % lang)
            if t.count("{") != t.count("}"):
                problems.append("unbalanced braces in %s: %s" % (lang, t[:40]))
    if stage == "approve" and r["invented_lore"] and r["speaker"] == "narrator" and not r["attribution"].strip():
        problems.append("invented lore in a narrator line needs an attribution (decision D7)")
    rule = get_rule(con, id)
    problems.extend(_literary_problems(con, r, rule))
    # #128: a piece is approved after its metre and language review, its lore review and its originality check
    if stage == "approve" and literary.is_literary(rule):
        m = con.execute("SELECT * FROM piece_meta WHERE intention_id = ?", (id,)).fetchone()
        if m is None:
            problems.append("a literary piece needs its editorial record (cli piece)")
        else:
            missing = [s for s in literary.REVIEW_STEPS if m[s + "_status"] == "pending"]
            if missing:
                problems.append("a literary piece is approved after its review: %s pending" % ", ".join(missing))
    return problems


def set_piece(con, id, author, fields=None, step=None, status=None):
    """The editorial record of a literary piece (#128): the fields of PIECE_FIELDS and one review step at a time, in the
    order metre -> lore -> originality (a step is `ok` only after the steps before it; `lore` may be `none` when the piece
    names no lore). Every change is a changelog row. Returns the record."""
    r = con.execute("SELECT * FROM intention WHERE id = ?", (id,)).fetchone()
    if r is None:
        raise ArchiveError("unknown intention: %s" % id)
    if not literary.is_literary(get_rule(con, id)):
        raise ArchiveError("%s is not a literary piece (no genre, no tag lore or genre_*)" % id)
    ensure_author(con, author)
    con.execute("INSERT OR IGNORE INTO piece_meta (intention_id) VALUES (?)", (id,))
    notes = []
    for k, v in (fields or {}).items():
        if k not in PIECE_FIELDS:
            raise ArchiveError("%s: unknown field of a piece: %s" % (id, k))
        if k in ("lines", "stanzas", "refrain", "singable") and v is not None:
            v = int(v)
        con.execute("UPDATE piece_meta SET %s = ? WHERE intention_id = ?" % k, (v, id))
        notes.append("%s=%s" % (k, v))
    if step is not None:
        if step not in literary.REVIEW_STEPS:
            raise ArchiveError("%s: the review steps are %s" % (id, ", ".join(literary.REVIEW_STEPS)))
        allowed = ("pending", "ok", "none") if step == "lore" else ("pending", "ok")
        if status not in allowed:
            raise ArchiveError("%s: %s can be %s" % (id, step, ", ".join(allowed)))
        m = con.execute("SELECT * FROM piece_meta WHERE intention_id = ?", (id,)).fetchone()
        before = literary.REVIEW_STEPS[:literary.REVIEW_STEPS.index(step)]
        if status != "pending" and any(m[s + "_status"] == "pending" for s in before):
            raise ArchiveError("%s: %s comes after %s" % (id, step, " and ".join(before)))
        if step == "metre" and status == "ok":
            bad = [p for p in _literary_problems(con, r, get_rule(con, id))]
            if bad:
                raise ArchiveError("%s: %s" % (id, "; ".join(bad)))
        con.execute("UPDATE piece_meta SET %s_status = ? WHERE intention_id = ?" % step, (status, id))
        notes.append("%s=%s" % (step, status))
    seq = con.execute("SELECT COUNT(*) FROM changelog WHERE intention_id = ?", (id,)).fetchone()[0]
    con.execute("INSERT INTO changelog VALUES (?,?,?,?,?,?,?,?)",
                (row_id("c", id, "piece", seq, *notes), now(), author, "piece", id, r["state"], r["state"], ", ".join(notes)))
    return con.execute("SELECT * FROM piece_meta WHERE intention_id = ?", (id,)).fetchone()


def literary_report(con, root=ROOT, states=("approved", "review")):
    """The warnings of the literary pieces (#120, #128), as (id, message): the genre x situation matrix, the warning words,
    the warning phrases of CONTRIBUTING.md, the verses across languages, a piece without its editorial record, a record
    whose verses or stanzas differ from the texts, an approved piece whose review is not complete. Never an error."""
    out = []
    where = ",".join("?" * len(states))
    for r in con.execute("SELECT * FROM intention WHERE state IN (%s) ORDER BY id" % where, states):
        rule = get_rule(con, r["id"])
        if not literary.is_literary(rule):
            continue
        texts = {}
        for v in con.execute("SELECT lang, text FROM variant WHERE intention_id = ? ORDER BY lang, ord", (r["id"],)):
            texts.setdefault(v["lang"], []).append(v["text"])
        for msg in literary.warnings(rule, texts, root):
            out.append((r["id"], msg))
        m = con.execute("SELECT * FROM piece_meta WHERE intention_id = ?", (r["id"],)).fetchone()
        if m is None:
            out.append((r["id"], "no editorial record (authoring/pieces.csv): metre, rhyme scheme, review"))
            continue
        stanzas = r["kind"] == "stanzas"
        for lang, items in sorted(texts.items()):
            body = items[1:] if stanzas else items[:1]
            # the verses of the first text after its attribution line (of the first stanza for a song of stanzas)
            n = len(literary.verses(body[0])) - (0 if stanzas else 1) if body else 0
            if m["lines"] is not None and n != m["lines"]:
                out.append((r["id"], "%s: %d verses, the record says %d" % (lang, n, m["lines"])))
            if stanzas and m["stanzas"] is not None and len(body) != m["stanzas"]:
                out.append((r["id"], "%s: %d stanzas, the record says %d" % (lang, len(body), m["stanzas"])))
        if r["state"] == "approved":
            missing = [s for s in literary.REVIEW_STEPS if m[s + "_status"] == "pending"]
            if missing:
                out.append((r["id"], "approved, but its review is not complete: %s pending" % ", ".join(missing)))
    return out


def transition(con, action, id, author, note=""):
    """Moves an intention along the review states, with a review row and a changelog row. Refuses what the rules refuse."""
    if action not in TRANSITIONS:
        raise ArchiveError("unknown action: %s" % action)
    r = con.execute("SELECT state FROM intention WHERE id = ?", (id,)).fetchone()
    if r is None:
        raise ArchiveError("unknown intention: %s" % id)
    new, allowed = TRANSITIONS[action]
    if r["state"] not in allowed:
        raise ArchiveError("%s: cannot %s from %s (allowed from: %s)" % (id, action, r["state"], ", ".join(allowed)))
    if action in ("submit", "approve"):
        problems = check_content(con, id, "review" if action == "submit" else "approve")
        if problems:
            raise ArchiveError("%s: %s" % (id, "; ".join(problems)))
    ensure_author(con, author)
    old = r["state"]
    # an approved intention of the folders that changes state becomes a row of the overlay: it keeps its content there
    con.execute("UPDATE intention SET state = ?, origin = 'overlay' WHERE id = ?", (new, id))
    verdict = {"approve": "approved", "reject": "changes", "retire": "retired"}.get(action, "comment")
    con.execute("INSERT INTO review VALUES (?,?,?,?,?,?)", (row_id("r", id, action), id, author, verdict, note, now()))
    con.execute("INSERT INTO changelog VALUES (?,?,?,?,?,?,?,?)",
                (row_id("c", id, action), now(), author, action, id, old, new, note))
    return old, new


def add_draft(con, d, default_author="ai"):
    """Adds an intention described by a dict (one line of a drafts file, see CONTRIBUTING.md) as a draft."""
    id = d.get("id")
    if not isinstance(id, str) or not re.fullmatch(r"[A-Za-z0-9_][A-Za-z0-9_.-]*", id):
        raise ArchiveError("invalid id: %r" % (id,))
    if con.execute("SELECT 1 FROM intention WHERE id = ?", (id,)).fetchone():
        raise ArchiveError("%s: the id exists already" % id)
    pack = d.get("pack")
    row = con.execute("SELECT languages FROM pack WHERE id = ?", (pack,)).fetchone()
    if row is None:
        raise ArchiveError("%s: unknown pack %r" % (id, pack))
    unknown = set(d) - {"id", "pack", "event", "events", "category", "speaker", "form", "styles", "depth", "tags", "weight",
                        "cooldown", "conditions", "theme", "motifs", "tier", "kind", "parts", "order", "chainable", "texts",
                        "author", "attribution", "invented_lore", "genre", "purpose", "origin", "show", "piece"}
    if unknown:
        raise ArchiveError("%s: unknown fields %s" % (id, ", ".join(sorted(unknown))))
    rule = {"event": d.get("event") or d.get("events") or []}
    if isinstance(rule["event"], str):
        rule["event"] = [rule["event"]]
    for k in ("category", "speaker", "form", "styles", "depth", "tags", "weight", "cooldown", "conditions", "theme",
              "motifs", "tier", "kind", "parts", "order", "chainable", "genre", "purpose", "origin", "show"):
        if d.get(k) is not None:
            rule[k] = d[k]
    texts = d.get("texts") or {}
    langs = jload(row["languages"]) or []
    for lang in texts:
        if langs and lang not in langs:
            raise ArchiveError("%s: language %s is not one of the pack's (%s)" % (id, lang, ", ".join(langs)))
    author = d.get("author") or default_author
    ensure_author(con, author)
    insert_intention(con, id, pack, rule, "draft", author, d.get("attribution", ""), d.get("invented_lore", False), "overlay")
    for lang, items in texts.items():
        variants = []
        for it in items:
            variants.append({"text": it} if isinstance(it, str) else {"text": it["text"], **({"depth": it["depth"]} if it.get("depth") else {})})
        set_variants(con, id, lang, variants)
    reindex(con, [id])
    bad = check_content(con, id, "draft")
    piece = d.get("piece")
    if piece is not None and not literary.is_literary(rule):
        bad.append("`piece` is the editorial record of a literary form")
    elif piece is not None and (not isinstance(piece, dict) or set(piece) - set(PIECE_FIELDS)):
        bad.append("`piece` takes %s" % ", ".join(PIECE_FIELDS))
    if bad:
        con.execute("DELETE FROM intention WHERE id = ?", (id,))
        raise ArchiveError("%s: %s" % (id, "; ".join(bad)))
    con.execute("INSERT INTO changelog VALUES (?,?,?,?,?,?,?,?)",
                (row_id("c", id, "add"), now(), author, "add", id, None, "draft", ""))
    # a literary piece starts its editorial record with the draft (#128): every review step pending
    if literary.is_literary(rule):
        set_piece(con, id, author, piece or {})
    return id


def publish(con, root=ROOT, overlay=OVERLAY_DIR, out_root=None):
    """Writes the pack folders from the approved intentions, then the overlay without them (they live in the folders now)."""
    written = export_folders(con, root, out_root)
    con.execute("UPDATE intention SET origin = 'folders' WHERE state = 'approved'")
    save_overlay(con, overlay)
    return written


def _no_overlay():
    import tempfile
    return os.path.join(tempfile.gettempdir(), "au-no-overlay-%d" % os.getpid())   # a folder that does not exist


def roundtrip(root=ROOT, canonical=False):
    """Imports the folders (no overlay) and exports them into a temporary copy. Returns the files that differ from
    `root`: the empty list is the guarantee that the archive loses nothing of what is in the folders. With `canonical`
    the entries are rendered again instead of being kept as written, the copy is imported once more and the ids whose
    data changed are returned: it tests the renderer, which new and edited entries go through."""
    import shutil
    import tempfile
    con = build_db(":memory:", root, _no_overlay())
    with tempfile.TemporaryDirectory() as tmp:
        for d in os.listdir(root):
            if d.startswith("AzerothUnspoken") and os.path.isdir(os.path.join(root, d)):
                shutil.copytree(os.path.join(root, d), os.path.join(tmp, d))
        export_folders(con, tmp, canonical=canonical)
        diffs = []
        if canonical:
            again = build_db(":memory:", tmp, _no_overlay())
            langs = [r[0] for r in con.execute("SELECT DISTINCT lang FROM variant")]
            for r in con.execute("SELECT id FROM intention"):
                same = json.dumps(get_rule(con, r["id"]), sort_keys=True) == json.dumps(get_rule(again, r["id"]), sort_keys=True)
                same = same and all(get_variants(con, r["id"], l) == get_variants(again, r["id"], l) for l in langs)
                if not same:
                    diffs.append(r["id"])
            for table, key in (("arc", "id"), ("script", "key"), ("arc_text", "arc_id || '/' || lang")):
                a = {r[0]: r[1] for r in con.execute("SELECT %s, %s FROM %s" % (key, "definition" if table != "arc_text" else "text", table))}
                b = {r[0]: r[1] for r in again.execute("SELECT %s, %s FROM %s" % (key, "definition" if table != "arc_text" else "text", table))}
                for k in sorted(set(a) | set(b)):
                    if k not in a or k not in b or json.dumps(json.loads(a[k]), sort_keys=True) != json.dumps(json.loads(b[k]), sort_keys=True):
                        diffs.append("%s %s" % (table, k))
            return diffs
        for p in [r["path"] for r in con.execute("SELECT DISTINCT path FROM source_file ORDER BY path")]:
            if packfiles.read(os.path.join(tmp, p)) != packfiles.read(os.path.join(root, p)):
                diffs.append(p)
        return diffs
