"""Generates every picture of the interface into docs/specs/mockups/: the design-system sheet and each window, page, popup and
state of the addon, in English and in Italian, the main ones in the three themes (Nebula, Aurora, Accord). The wiki, the
READMEs, the manual and the assets/ gallery (tools/build_assets.py) all show these files.

Adapted from the sister addon's tools/make_mockups.py (same owner, GPL-3.0-or-later): an HTML page per scene, rendered by
headless Chrome or Edge and saved as WebP with Pillow. The windows are not drawn by hand: tools/ui_render.py runs the
addon's own Lua in the mock client of the tests and draws the frames it makes. HTML is used only for what is not the
addon's: the landscape behind the popups, the swatches of the design system, and the client's own frames (its chat frame,
its AddOns list, its reload question), drawn as plain grey stand-ins. A picture is cut around what it shows.

Nothing has run in the WoW client yet, so every image carries a strip that says "mockup, not a game screenshot".
Invented characters; the only pictures are the addon's own textures and logo and the NEBULA community logo of assets/
(used with its owner's permission). Never Blizzard art.

The files are docs/specs/mockups/au-<scene>-<theme>[-<vision>]-<lang>.webp (unique names: the wiki publishes every image in one
flat folder). docs/specs/mockups/README.md is written by hand; check() below is what Tests/check_mockups.py calls.

Usage:
    python -I -X utf8 tools/make_mockups.py               all images (about a quarter of an hour)
    python -I -X utf8 tools/make_mockups.py journal       only the scenes whose name contains the text
    python -I -X utf8 tools/make_mockups.py --lang en     only one language (en or it)
    python -I -X utf8 tools/make_mockups.py --html        write the HTML pages to a temporary folder instead (no browser)

Needs headless Chrome or Edge (CHROME or MOCKUP_BROWSER overrides the search), Pillow and lupa.
"""
import os
import re
import shutil
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
OUT = os.path.join(ROOT, "docs", "specs", "mockups")
sys.path.insert(0, HERE)

import mockup_lib as M  # noqa: E402
import ui_render as U  # noqa: E402
from scenery import scene_svg  # noqa: E402

W, H, STRIP = 1200, 800, 34
LANGS = ("en", "it")
THEMES = ("nebula", "aurora", "accord")
PLAYER = "Elyra"   # invented
LINE = {"en": "stands still a moment as the light drains from between the trunks and the wood fills with crickets.",
        "it": "resta un momento immobile mentre la luce si ritira tra i tronchi e il bosco si riempie di grilli."}
INNER = {"en": "Shadows stretch long across the ground, and the air cools by a breath.",
         "it": "Le ombre si allungano sul terreno, e l'aria si raffredda di un soffio."}
GREET = {"en": "Good evening, if there are still good ones left.", "it": "Buona sera, se ancora ne esistono di buone."}
NPC = {"en": "Welcome, traveler. There's room by the fire, if the road has worn you down.",
       "it": "Benvenuta, viandante. C'è posto vicino al fuoco, se la strada ti ha stancato."}


def T(lang, key, *a):
    return M.L(lang, key, *a)


# ---- the scenes -----------------------------------------------------------------------------------------------------
_clients = {}

# what the invented character has lived, for the windows
DATA = """
local LM, R = NS.LivingMemory, NS.Relationships
FAKE_EPOCH = 1794000000
P.name = "Elyra"   -- invented, like everyone here
NS.db.intensity = 0   -- no line of its own gets in a picture
ChatFrame_OpenChat = function() end
NS.db.ui.animations = true
GetRealmName = function() return "Moonwake" end
GetNormalizedRealmName = GetRealmName
local kinds = { "level", "death", "first_visit", "return", "flight" }
local zones = { "Duskwood", "Westfall", "Elwynn Forest", "Darkshire", "Stormwind City", "Stranglethorn Vale" }
for i = 1, 26 do
	local e = LM:Record({ kind = kinds[(i % 5) + 1], zone = zones[(i % 6) + 1], importance = 4, level = 10 + i })
	if e then
		e.t = 1793000000 + i * 40000
		if i % 7 == 0 then e.perm, e.pin = true, true end
	end
end
for i, z in ipairs(zones) do LM:Data().places[z] = { name = z, first = 1792000000, last = 1793000000 + i * 90000, visits = i * 3 } end
for i, n in ipairs({ "Torvan", "Mirelle", "Sela", "Corwyn" }) do
	local key = R.PlayerKey(n)
	R:AddPlayer(n, "user")
	R:SetAxis("player", key, "trust", 80 - i * 25)
	R:SetAxis("player", key, "affection", 60 - i * 20)
	R:SetAxis("player", key, "familiarity", 20 + i * 12)
end
R:SetNote("player", R.PlayerKey("Torvan"), "He knows every inn between here and the coast.")
R:SetFeelings("player", R.PlayerKey("Torvan"), { "liking" })
NS.Personality:SetArchetype("traveler")
NS.Personality:SetTrait("curiosity", 85)
NS.Personality:SetTrait("irony", 30)
NS.Personality:ToggleTopic("blood")
-- what a longer play adds: facts, letters and griefs, pieces of the songbook, stories, NPCs, people who wait
for i, f in ipairs({ "met_the_hermit", "swore_by_the_lake", "lost_the_old_blade" }) do LM:SetFlag(f, "user") end
NS.Songbook:Add("versi.road.song.01") NS.Songbook:Add("versi.inn.rhyme.01") NS.Songbook:Add("versi.inscription.ruin.01", "learned")
NS.Songbook:SetFavourite("versi.road.song.01", true)
local a, t = NS.StoryArcs:Data(), 1793000000
a.items.fallen = { state = "DISCOVERED", mode = "active", since = t, t = { DISCOVERED = t }, choices = {}, pending = { step = 2, t = t } }
a.items.knownface = { state = "RESOLVED", mode = "active", since = t, t = { RESOLVED = t + 90000 }, choices = {}, ended = t + 90000 }
a.items["nemesis#501"] = { state = "HAUNTED", mode = "active", since = t, t = { MARKED = t, HAUNTED = t + 80000 }, choices = {},
	subject = { npcID = 501, name = "Old Greyjaw" } }
NS.StoryArcs:Sanitize()
for _, n in ipairs({ { 295, "Bram Ashcombe", 62, 40 }, { 1402, "Sister Odile", 70, 66 }, { 620, "Warden Kessick", -80, -70 } }) do
	R:RecordNPC(n[1], n[2], "target")
	R:SetAxis("npc", n[1], "trust", n[3])
	R:SetAxis("npc", n[1], "affection", n[4])
	R:SetAxis("npc", n[1], "familiarity", 45)
end
for _, e in ipairs(LM:List()) do if e.kind == "relation" then LM:Delete(e.id) end end   -- one of each is enough
R:Propose("Kesh", "group") R:Propose("Anwen", "trp3") R:Propose("Dorrik", "trade")
LM:Record({ kind = "grief_npc", tags = { "npc295" }, zone = "Darkshire", importance = 4 })
LM:Record({ kind = "letter", tags = { "npc1402", "questgiver", "v2" }, importance = 3 })
"""


def client(lang):
    """The addon in the mock client with the verses pack (the client loads it at login) and the invented character."""
    c = U.Client(lang, W, H)
    import harness
    for f in harness.toc_files(harness.VERSI, "AzerothUnspoken_Versi"):
        harness.run_file(c.lua, os.path.join(harness.VERSI, f), f, "AzerothUnspoken_Versi", c.lua.table())
    c.run(DATA)
    return c


_boxes = []   # what the scene being built draws, as (left, top, right, bottom): the picture is cut around it


def bounds(c, roots):
    for e in c.elements(roots):
        alpha = (1 if e.a is None else e.a) * e.parent
        if alpha <= 0.004 or e.w <= 0 or e.h <= 0:
            continue
        left, right, bottom, top = e.l, e.l + e.w, e.b, e.b + e.h
        if e.clip:
            left, bottom = max(left, e.clip[1]), max(bottom, e.clip[2])
            right, top = min(right, e.clip[3]), min(top, e.clip[4])
        if right > left and top > bottom:
            _boxes.append((left, H - top, right, H - bottom))


def ui(lang, theme, code, roots, vision="normal"):
    """The frames `roots` as the addon's own Lua makes them, after `code`; every other window is closed first."""
    if lang not in _clients:
        _clients[lang] = client(lang)
    c = _clients[lang]
    c.run("""NS.Shell:Close() NS.Narrator:Clear() if NS.Narrator:GetFrame() then NS.Narrator:GetFrame():Hide() end
for _, w in ipairs(NS.Widgets.windows) do if not w.auRect then w:Hide() w:ClearAllPoints() w:SetPoint('CENTER') end end
NS.Widgets.Menu.Hide() NS.db.ui.textSize, NS.db.ui.railLabels = "normal", false NS.Theme.SetupFonts() NS.MainWindow:ResetPosition()
if NS.Shell.snackbar then NS.Shell.snackbar:Dismiss() end
NS.SettingsFrame.panel:Hide() NS.DialogueFrame:Hide() NS.Widgets.HideTip() if KIT then KIT:Hide() end if STATES then STATES:Hide() end
NS.Consent:Reset() NS.RomanceFrame.state = nil NS.RomanceFrame:GetFrame():Hide() NS.EmoteWheel:Cancel(true) NS.Narrator.historyFrame:Hide() NS.Gateway:Discard() NS.Bard:Stop("stop")
NS.db.ui.narrator.fontSize, NS.db.ui.dialogue.fontSize, NS.db.ui.narrator.voiceMark, NS.db.ui.narrator.pos = 14, 13, "bar", nil NS.Narrator:ApplySettings() NS.Narrator:Clear()
NS.paused = false NS.Narrator.historyFrame:Hide() if NS.JournalFrame.Forget then NS.JournalFrame:Forget() end NS.RelationsFrame:CloseSubject() if SHEET then SHEET:Hide() end""")
    c.look(theme, vision)
    c.run(code)
    bounds(c, roots)
    return f'<div class="ui" style="position:absolute;left:0;top:0;width:{W}px;height:{H}px">{c.body(roots)}</div>'


# the widgets of the kit in their states, on a card: the same calls the windows make
KIT = """
local W = NS.Widgets
if not KIT then
	KIT = CreateFrame("Frame", nil, UIParent)
	KIT:SetPoint("TOPLEFT", UIParent, "TOPLEFT", 40, -330)
	KIT:SetSize(1120, 450)
	local card = W.Card(KIT, { width = 1120, height = 450, title = NS:L("opt_section_look"), icon = "palette" })
	card:SetPoint("TOPLEFT")
	local function At(w, x, y) w:SetPoint("TOPLEFT", card, "TOPLEFT", x, -y) return w end
	local x = 16
	for _, b in ipairs({ { "filled", "btn_send" }, { "tonal", "mem_export", "file_export" }, { "outlined", "mem_close" }, { "text", "btn_discard" },
		{ "quiet", "btn_edit" }, { "danger", "mem_reset", "delete_sweep" }, { "romance", "opt_section_romance", "favorite" } }) do
		for row = 1, 2 do
			local w = At(W.Button(card, { kind = b[1], icon = b[3] }), x, 8 + row * 44)
			w:SetText(NS:L(b[2]))
			if row == 2 then w:SetEnabled(false) end
			KIT.last = w
		end
		x = x + KIT.last:GetWidth() + 12
	end
	At(W.Switch(card, { words = function(on) return NS:L(on and "on" or "off") end }), 16, 150):SetOn(true)
	At(W.Switch(card, { words = function(on) return NS:L(on and "on" or "off") end }), 130, 150):SetOn(false)
	local seg = At(W.Segmented(card, { { id = "n", text = NS:L("depth_natural") }, { id = "l", text = NS:L("depth_literary") }, { id = "e", text = NS:L("depth_elevated") } }), 260, 146)
	seg:Select("l")
	local sel = At(W.Select(card, { width = 240 }), 620, 146)
	sel:SetChoices({ { id = 1, text = NS:L("namestyle_both") } }) sel:Select(1)
	local box = At(W.EditBox(card, { width = 220, search = true }), 876, 146) box:SetHint(NS:L("rel_search"))
	At(W.Slider(card, 240, 0, 100, nil, { buttons = true }), 16, 196):SetQuiet(60)
	local chips = W.ChipRow(card, function() end)
	chips:SetItems({ { id = "all", text = NS:L("rel_filter_all") }, { id = "npc", text = NS:L("rel_filter_npcs") }, { id = "player", text = NS:L("rel_filter_players") } }, "all")
	At(chips, 290, 196)
	local check = At(W.Chip(card, {}), 620, 196) check:SetLabel(NS:L("trait_avoid_religion")) check:SetSelected(true)
	local off = At(W.Chip(card, {}), 760, 196) off:SetLabel(NS:L("trait_avoid_undead"))
	x = 16
	for _, b in ipairs({ { "soul_src_explicit", "accent" }, { "soul_src_trp3", "ok" }, { "paused_badge", "warn" }, { "act_forget", "err" }, { "soul_src_neutral", "neutral" } }) do
		local w = At(W.Badge(card, NS:L(b[1]), b[2]), x, 250)
		x = x + w:GetWidth() + 8
	end
	x = 520
	for _, n in ipairs({ "history_edu", "handshake", "psychology", "settings", "history", "location_on", "flag", "auto_stories", "queue_music", "record_voice_over", "privacy_tip", "menu_book", "visibility", "person", "forum", "music_note", "favorite" }) do
		At(W.Icon(card, n, 24, "text-1"), x, 248)
		At(W.Icon(card, n, 24, "accent-text", nil, true), x, 280)
		x = x + 34
	end
	KIT.table = W.DataTable(card, { { id = "text", flex = 1, title = NS:L("mem_col_text"), text = function(d) return d[1] end },
		{ id = "when", width = 150, title = NS:L("mem_col_when"), mono = true, text = function(d) return d[2] end } }, {})
	At(KIT.table, 16, 318) KIT.table:SetSize(700, 116)
	KIT.table:SetData({ { NS:L("rel_mem_level_up", "Bram Ashcombe"), "2026-10-31 21:40" }, { NS:L("rel_mem_grief_npc", "Old Fenwick"), "2026-10-30 23:02" } }, true)
	KIT.bar = At(W.ThinBar(card, { height = 4, width = 360 }), 744, 350) KIT.bar:SetFraction(0.6)
	local said = At(W.Text(card, "Body", "text-2"), 744, 372) W.Say(said, NS:L("rel_toast_added", "Mirelle"), "ok")
	local warn = At(W.Text(card, "Body", "text-2"), 744, 394) warn:SetWidth(360) W.Say(warn, NS:L("mem_state_off"), "warn")
end
KIT:Show()
"""


# the type roles, a card of each kind and a question, on a second sheet of the same page
SHEET = """
local W = NS.Widgets
if not SHEET then
	SHEET = CreateFrame("Frame", nil, UIParent)
	SHEET:SetPoint("TOPLEFT", UIParent, "TOPLEFT", 40, -40)
	SHEET:SetSize(1120, 330)
	local type_ = W.Card(SHEET, { width = 540, height = 330, title = NS:L("opt_textsize"), icon = "menu_book" })
	type_:SetPoint("TOPLEFT")
	local y = 52
	for _, f in ipairs({ { "Display", 30 }, { "DisplaySmall", 24 }, { "TitleLarge", 26 }, { "H1", 24 }, { "H2", 22 }, { "BodyLarge", 22 },
		{ "Body", 20 }, { "Eyebrow", 20 }, { "Mono", 20 } }) do
		local name = W.Text(type_, "Mono", "text-3")
		name:SetPoint("TOPLEFT", type_, "TOPLEFT", 16, -y)
		name:SetText(f[1])
		local s = W.Text(type_, f[1], "text-1")
		s:SetPoint("TOPLEFT", type_, "TOPLEFT", 130, -y)
		s:SetText(f[1] == "Display" and "Azeroth Unspoken" or NS:L("opt_privacy_note"):sub(1, 46))
		s:SetWidth(390)
		s:SetWordWrap(false)
		y = y + f[2] + 6
	end
	local host = CreateFrame("Frame", nil, SHEET)
	host:SetPoint("TOPRIGHT")
	host:SetSize(560, 330)
	local plain = W.Card(host, { width = 560, height = 330, outlined = true, title = NS:L("opt_card_consents"), icon = "privacy_tip" })
	plain:SetPoint("TOPLEFT")
	SHEET.dialog = W.Dialog(host, nil, { width = 440, free = true })
end
SHEET.dialog:Ask({ title = NS:L("mem_reset_dlg_title"), text = NS:L("mem_reset_dlg_text"), confirm = NS:L("mem_reset"), cancel = NS:L("consent_cancel"), danger = true })
SHEET:Show()
"""


def design_system(lang, theme):
    th = M.THEMES[theme]
    sw = "".join(f'<div class="swatch"><div style="height:20px;background:{th[k]}"></div><p>{k}<br>{th[k]}</p></div>' for k in M.TOKENS)
    board = f"""<div class="abs" data-theme="{theme}" style="left:40px;top:16px;width:{W - 80}px;display:flex;flex-direction:column;gap:12px">
<div style="display:flex;align-items:flex-end;gap:16px"><div><div class="f-Eyebrow" style="color:var(--accent-text)">DESIGN SYSTEM</div>
<div class="f-H1" style="font-size:22px;margin-top:4px">{M.esc(T(lang, "theme_" + theme))} · {len(M.TOKENS)} tokens</div></div><span style="flex:1"></span>
<div class="f-Display" style="color:var(--accent-text);text-transform:uppercase">Azeroth Unspoken</div></div>
<div style="display:grid;grid-template-columns:repeat(10,1fr);gap:6px">{sw}</div></div>"""
    second = ui(lang, theme, SHEET, "SHEET")
    return (f'<div class="abs" style="left:0;top:0;width:{W}px;height:{SHEET_H}px;background:var(--bg)"></div>' + board
            + ui(lang, theme, KIT, "KIT") + f'<div class="abs" style="left:0;top:{H}px">{second}</div>')


def lua(text):
    """A text as a Lua string."""
    return '"' + text.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n") + '"'


def box(lang, theme, x, y, speaker, text, proposal=False, code="", mark="bar", size=14, vision="normal", more=""):
    """The narrator box at x, y (from the bottom left) with a line, or a proposal of the character for /say; `code` after it."""
    say = (f'NS.db.chat.mode, NS.db.chat.pendingSeconds = "CONFIRM_TO_SEND", 30 NS.Gateway:Propose({{ text = {lua(text)}, form = "say", event = "muse", speaker = "{speaker}" }}, {{ player = "{PLAYER}" }}, {{}})'
           if proposal else f'NS.Narrator:Present({{ speaker = "{speaker}", display = {lua(text)} }})')
    return ui(lang, theme, f"""NS.db.ui.narrator.voiceMark, NS.db.ui.narrator.fontSize, NS.db.ui.narrator.alpha = "{mark}", {size}, 0.85
NS.db.ui.narrator.pos = {{ "BOTTOMLEFT", "BOTTOMLEFT", {x}, {y} }} NS.Narrator:ApplySettings() {say}
NS.Narrator.elapsed = 2 NS.Narrator:UpdateTimeLine() {code}""", "NS.Narrator:GetFrame()" + more, vision)


# the Speak button beside the box; one client serves every scene, so the hover an earlier scene left on it is cleared
BUTTON = ("local b = AzerothUnspokenButton b:ClearAllPoints() b:SetPoint('BOTTOMLEFT', UIParent, 'BOTTOMLEFT', %d, %d) b.hover = false NS.UpdateButton() ")


def narrator_scene(lang, theme):
    """Three voices, the proposal with its bar, the same with its editor open, the menu of the channel, the Speak button."""
    edit = "NS.Narrator:OpenEditor()"
    menu = "NS.Narrator:GetFrame().channelBtn:Open()"
    return (box(lang, theme, 120, 620, "narrator", f"{PLAYER} {LINE[lang]}")
            + box(lang, theme, 120, 490, "inner", INNER[lang])
            + box(lang, theme, 120, 360, "npc", NPC[lang])
            + box(lang, theme, 120, 180, "character", GREET[lang], True, BUTTON % (572, 180), more=", AzerothUnspokenButton")
            + box(lang, theme, 660, 560, "character", GREET[lang], True, edit)
            + box(lang, theme, 660, 330, "character", GREET[lang], True, "IsInGroup = function() return true end IsInGuild = IsInGroup NS.Narrator:Refresh() " + menu
                  + " IsInGroup, IsInGuild = nil, nil", more=", AzerothUnspokenMenu"))


def large_scene(lang, theme):
    """#503: the largest text of the narrator and of the NPC dialogue: the buttons, the header and the icons follow it."""
    return (box(lang, theme, 80, 420, "character", GREET[lang], True, size=28)
            + box(lang, theme, 80, 60, "inner", INNER[lang], size=28)
            + dialogue(lang, theme, 660, 60, size=24))


def history_scene(lang, theme):
    """The narrator's history over the box, and the tooltip of the Speak button."""
    lines = ", ".join(f'{{ "{who}", {lua(text)} }}' for who, text in (("narrator", f"{PLAYER} {LINE[lang]}"), ("inner", INNER[lang]), ("npc", NPC[lang]), ("character", GREET[lang])))
    return box(lang, theme, 200, 200, "inner", INNER[lang], code=f"""NS.Narrator.history = {{}} for i, l in ipairs({{ {lines} }}) do
table.insert(NS.Narrator.history, {{ time = "21:4" .. i, speaker = l[1], text = l[2], sentTo = l[1] == "character" and "SAY" or nil }}) end
NS.db.ui.narrator.historyPos = nil NS.Narrator:ToggleHistory() """ + BUTTON % (760, 330)
               + "b.scripts.OnEnter(b)", more=", NS.Narrator.historyFrame, AzerothUnspokenButton, " + TIP)


WINDOW = "AzerothUnspokenWindow"
JOURNAL = "NS.JournalFrame.frame"
RELATIONS = "NS.RelationsFrame.frame"
TIP = "VISIBLE(UIParent, function(x) return x._s.strata == 'TOOLTIP' end)[1]"


def page(lang, theme, key, code="", more=""):
    """A page of the main window, as the addon opens it; `code` after it, `more`: other frames to draw."""
    return ui(lang, theme, f'NS.Shell:Open("{key}") {code}', WINDOW + more)


def journal_scene(lang, theme):
    """Many rows, the scroll bar, a snackbar, the tooltip of a row's action."""
    return page(lang, theme, "journal:memories", f'NS.Shell.snackbar:Say(NS:L("mem_toast_deleted")) '
                f'local b = VISIBLE_BUTTONS({JOURNAL}.table:VisibleRows()[6])[1] b.scripts.OnEnter(b)', ", " + TIP)


def journal_empty_scene(lang, theme):
    return page(lang, theme, "journal:flags")


def dialog_scene(lang, theme):
    return page(lang, theme, "journal:memories", f"{JOURNAL}.reset:Click()")


def export_scene(lang, theme):
    return page(lang, theme, "journal:memories", "NS.JournalFrame:ShowExport()")


def relations_scene(lang, theme):
    return page(lang, theme, "relations:list", f"local r = {RELATIONS}.listTable:VisibleRows()[2] r.scripts.OnEnter(r) NS.Widgets.HideTip()")


def person_scene(lang, theme):
    """A person in the side sheet, beside the list."""
    return ui(lang, theme, 'NS.RelationsFrame:Open({ kind = "player", key = NS.Relationships.PlayerKey("Torvan") })', WINDOW)


def options_scene(lang, theme):
    return page(lang, theme, "relations:options")


def soul_scene(lang, theme):
    return page(lang, theme, "soul")


def wizard_scene(lang, theme):
    return ui(lang, theme, "NS.Wizard:Open() NS.Wizard:GoTo(6)", "AzerothUnspokenWizard")


def settings_scene(key, code="", more=""):
    return lambda lang, theme: page(lang, theme, key, code, more)


def canvas_scene(lang, theme):
    """The client's own Settings: the same page in one column."""
    return ui(lang, theme, "local p = NS.SettingsFrame.panel p:ClearAllPoints() p:SetPoint('TOP', UIParent, 'TOP', 0, -16) p:SetSize(640, 768) "
              "p:Show() p.page = 'chat' p:Refresh()", "NS.SettingsFrame.panel")


def docked_scene(lang, theme):
    """No room around the window: the line has a strip of its own at the bottom of it."""
    return ui(lang, theme, 'NS.Shell:Open("journal:places") NS.Gateway:Propose({ text = "%s", form = "say", event = "muse", speaker = "inner" }, '
              '{ player = "Elyra" }, {})' % INNER[lang], WINDOW + ", NS.Narrator:GetFrame()")


def small_scene(lang, theme):
    """The smallest window, the largest text and the names on the rail."""
    return ui(lang, theme, 'NS.db.ui.textSize, NS.db.ui.railLabels = "larger", true NS.Theme.SetupFonts() '
              'NS.cdb.windows.AzerothUnspokenWindow = { "CENTER", "CENTER", 0, 0, w = 760, h = 520 } NS.MainWindow:Follow() '
              'NS.Shell:Open("settings:appearance")', WINDOW)


def menu_scene(lang, theme):
    """The right click of the Speak button."""
    return ui(lang, theme, "local b = AzerothUnspokenButton b:ClearAllPoints() b:SetPoint('CENTER', UIParent, 'CENTER', -60, 80) b.hover = false NS.UpdateButton() "
              "NS.SpeakButton:ShowMenu()", "AzerothUnspokenButton, AzerothUnspokenMenu")


def marks_scene(lang, theme):
    """The four marks of the voice (ui.narrator.voiceMark), each on a line and on a proposal of the character."""
    out = ""
    for i, mark in enumerate(("bar", "small", "large", "band")):
        x, y = (120, 640)[i % 2], (430, 60)[i // 2]
        out += M.text(T(lang, "voicemark_" + mark), "H1", None, extra=";color:#fff;text-shadow:0 1px 3px #000", left=x, top=H - y - 310)
        out += box(lang, theme, x, y + 170, "inner", INNER[lang], mark=mark)
        out += box(lang, theme, x, y, "character", GREET[lang], True, mark=mark)
    return out


# the states of the widgets, on a card of their own
STATES = """
if not STATES then
	local W = NS.Widgets
	STATES = CreateFrame("Frame", nil, UIParent)
	STATES:SetSize(440, 300) STATES:SetPoint("TOPLEFT", UIParent, "TOPLEFT", 90, -60)
	local card = W.Card(STATES, { width = 440, height = 300, title = NS:L("opt_vision"), icon = "palette" }) card:SetPoint("TOPLEFT")
	local function At(w, x, y) w:SetPoint("TOPLEFT", card, "TOPLEFT", x, -y) return w end
	STATES.seg = At(W.Segmented(card, { { id = "normal", text = NS:L("vision_normal") }, { id = "rg", text = NS:L("vision_rg") }, { id = "by", text = NS:L("vision_by") } }), 16, 56)
	local x = 16
	STATES.badges = {}
	for i, b in ipairs({ { "soul_src_trp3", "ok" }, { "paused_badge", "warn" }, { "mem_reset", "err" } }) do
		STATES.badges[i] = At(W.Badge(card, NS:L(b[1]), b[2]), x, 108)
		x = x + 130
	end
	W.Say(At(W.Text(card, "Body", "text-2"), 16, 148), NS:L("rel_toast_added", "Mirelle"), "ok")
	W.Say(At(W.Text(card, "Body", "text-2"), 16, 174), NS:L("narrator_paused"), "warn")
	W.Say(At(W.Text(card, "Body", "text-2"), 16, 200), NS:L("gw_bytes_over", 301, 255), "err")
end
STATES.seg:Select("%s") STATES:Show()
"""


def vision_scene(lang, theme, vision):
    """Colour vision (spec section 8): the places where a state has a colour, in one mode: the badges, the result lines, the byte counter
    over the limit, the Paused badge on the world; and the chooser in Settings."""
    over = f"NS.Narrator:OpenEditor() local e = NS.Narrator:GetFrame().editor e:SetText({lua((GREET[lang] + ' ') * 7)}) NS.Narrator:UpdateCounter()"
    return (ui(lang, theme, STATES % vision, "STATES", vision)
            + box(lang, theme, 660, 560, "inner", INNER[lang], vision=vision)
            + box(lang, theme, 660, 300, "character", GREET[lang], True, over, vision=vision)
            + ui(lang, theme, "NS.paused = true " + BUTTON % (880, 180) + "NS.paused = false", "AzerothUnspokenButton", vision))


ANSWERS = {"en": ["What news is going round?", "I am looking for a place to rest, somewhere dry and far from the road, if there is one left at this hour.", "Farewell."],
           "it": ["Che notizie girano?", "Cerco un posto dove riposare, all'asciutto e lontano dalla strada, se a quest'ora ne resta ancora uno.", "Addio."]}
FLIRT = {"en": "The road was worth it, if it ends with your smile.", "it": "La strada valeva la pena, se finisce con il tuo sorriso."}


def dialogue(lang, theme, x, y, size=13, state="opened", keys=False):
    role = {"en": "Innkeeper", "it": "Locandiere"}[lang]
    choices = ", ".join(f"{{ text = {lua(a)} }}" for a in ANSWERS[lang]) + f", {{ text = {lua(FLIRT[lang])}, romance = true }}"
    bound = 'GetBindingKey = function(n) return n:match("ANSWER(%d)$") and "ALT-" .. n:match("%d$") or nil end' if keys else ""
    return ui(lang, theme, f"""{bound} NS.db.ui.dialogue.fontSize = {size} NS.DialogueFrame:Render({{ state = "{state}", roleLabel = "{role}", name = "Bram Ashcombe",
line = {lua(NPC[lang])}, choices = {{ {choices} }} }}) GetBindingKey = nil
local f = NS.DialogueFrame:GetFrame() f:ClearAllPoints() f:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", {x}, {y})""", "AzerothUnspokenDialogue")


def dialogue_scene(lang, theme):
    """The offer, and the line with its answers: a long one, the keys bound to them, a flirt answer."""
    return dialogue(lang, theme, 120, 520, state="offered") + dialogue(lang, theme, 600, 260, keys=True)


def romance_scene(lang, theme):
    """The romance popup (ADR 0061): a declaration, and a date with its options."""
    text = {"en": "The inn has emptied. Bram wipes the same glass for the third time and does not look up. \"You are still here,\" he says, and it is not a question.",
            "it": "La locanda si è svuotata. Bram asciuga lo stesso bicchiere per la terza volta e non alza gli occhi. «Sei ancora qui», dice, e non è una domanda."}[lang]
    def popup(x, moment, options=""):
        return ui(lang, theme, f"""local RF = NS.RomanceFrame RF.state = {{ id = 1, npcID = 1, name = "Bram Ashcombe", moment = "{moment}", phase = "open",
text = {lua(text)}, tier = 1 {options} }} RF:GetFrame():Show() RF:Render() local f = RF:GetFrame() f:ClearAllPoints() f:SetPoint("CENTER", UIParent, "LEFT", {x}, 0)""", "AzerothUnspokenRomance")
    dates = ", options = (function() local o = {} for _, d in ipairs(NS.Romance.config.dates) do if #o < 4 then o[#o + 1] = d end end return o end)()"
    return popup(320, "declaration") + popup(860, "date", dates)


def consent_scene(lang, theme):
    """A consent asked from the settings: the question over the window, after the time to read it."""
    return page(lang, theme, "settings:privacy", 'NS.Consent:Reset() NS.Consent:Ask("auto") ADVANCE(NS.Consent.MIN_DELAY + 0.1)', )


def guide_consent_scene(lang, theme):
    """A consent asked in the guide, while it is read: Turn on cannot be pressed yet."""
    return ui(lang, theme, 'NS.Wizard:Open() NS.Wizard:GoTo(7) NS.Consent:Reset() NS.Consent:Ask("auto")', "AzerothUnspokenWizard")


def guide_keys_scene(lang, theme):
    """The last page of the guide: every key and what it opens."""
    return ui(lang, theme, 'local keys = { AZEROTHUNSPOKEN_SPEAK = "F6", AZEROTHUNSPOKEN_WHEEL = "BUTTON3", AZEROTHUNSPOKEN_JOURNAL = "ALT-J" } '
              'GetBindingKey = function(n) return keys[n] end NS.Wizard:Open() NS.Wizard:GoTo(8) GetBindingKey = nil', "AzerothUnspokenWizard")


def bard_piece(lang):
    """The road song of the verses pack (AzerothUnspoken_Versi/Texts_<lang>.lua), its first variant: a Bard piece."""
    import re
    src = open(os.path.join(ROOT, "AzerothUnspoken_Versi", "Texts_%s.lua" % {"en": "enUS", "it": "itIT"}[lang]),
               encoding="utf-8").read()
    block = re.search(r'\["versi\.road\.song\.01"\] = \{(.*?)\n\t\},', src, re.S).group(1)
    first = re.search(r'"((?:[^"\\]|\\.)*)"', block).group(1)
    return first.replace("\\n", "\n").replace('\\"', '"')


def bard_scene(lang, theme):
    """ADR 0060: the Bard's box with its Share bar, and the same piece being shared (the second verse next)."""
    piece = bard_piece(lang)
    show = "NS.Narrator:Clear() NS.db.bard.share = true NS.Narrator:Present({ speaker = \"narrator\", display = %s, voice = \"bard\" }) NS.Narrator.verses = nil NS.Narrator:Refresh() " % lua(piece)
    share = "ADVANCE(120) " + show + "NS.Gateway:PlayerAction(function() NS.Bard:Share(%s, \"song\", \"EMOTE\") end) NS.Narrator:Refresh() " % lua(piece)
    return (box(lang, theme, 120, 260, "narrator", piece, code=show)
            + box(lang, theme, 640, 260, "narrator", piece, code=share))


def wheel_scene(lang, theme):
    """The wheel held on its key with a slice coloured under the mouse, and the same in the press mode, with a second preset and
    the round mark of the emote chosen last."""
    def wheel(x, mode, slices, code=""):
        return ui(lang, theme, f"""NS.db.ui.wheel.mode, NS.db.ui.wheel.slices = "{mode}", {slices} {code}
GetCursorPosition = function() return {x}, 400 end NS.EmoteWheel:Open() NS.EmoteWheel.state.armed = true NS.EmoteWheel:Point(60, 70, true)""", "AzerothUnspokenEmoteWheel")
    one = wheel(340, "hold", 8, 'NS.Emotes:DeletePreset("RP") NS.EmoteWheel.state.chosen = nil')
    two = wheel(860, "press", 12, 'NS.Emotes:SavePreset("RP") NS.EmoteWheel.state.chosen = "CHEER"')
    return one + two


SONG_LONG = "versi.road.stanzas.01"


def piece(lang, rule, stanzas=(1, 2)):
    """A piece of the verses pack as the narrator says it: its first variant, a song of stanzas with two of them."""
    import re
    src = open(os.path.join(ROOT, "AzerothUnspoken_Versi", "Texts_%s.lua" % {"en": "enUS", "it": "itIT"}[lang]), encoding="utf-8").read()
    block = re.search(r'\["' + re.escape(rule) + r'"\] = \{(.*?)\n\t\},', src, re.S).group(1)
    texts = [m.replace("\\n", "\n").replace('\\"', '"') for m in re.findall(r'"((?:[^"\\]|\\.)*)"', block)]
    if "{stanzas}" in texts[0]:
        return texts[0].replace("{stanzas}", "\n\n".join(texts[i] for i in stanzas))
    return texts[0]


def shot(lang, theme, x, y, speaker, text, code="", more="", button=False):
    """One line in the narrator box, alone."""
    extra = (BUTTON % (x + 452, y) + code) if button else code
    return box(lang, theme, x, y, speaker, text, code=extra, more=(", AzerothUnspokenButton" if button else "") + more)


def voices_scene(lang, theme):
    """The four voices, one under the other."""
    return (shot(lang, theme, 380, 560, "narrator", f"{PLAYER} {LINE[lang]}") + shot(lang, theme, 380, 440, "inner", INNER[lang])
            + shot(lang, theme, 380, 320, "character", GREET[lang]) + shot(lang, theme, 380, 200, "npc", NPC[lang]))


def single(speaker):
    text = {"narrator": lambda lang: f"{PLAYER} {LINE[lang]}", "inner": INNER.get, "character": GREET.get, "npc": NPC.get}[speaker]
    return lambda lang, theme: shot(lang, theme, 380, 330, speaker, text(lang))


def reading_scene(lang, theme):
    """A rhyme revealed line by line: some lines shown."""
    return shot(lang, theme, 380, 300, "npc", piece(lang, "versi.inn.rhyme.01"), "NS.Narrator.elapsed = 7 NS.Narrator:UpdateVerses() NS.Narrator:UpdateTimeLine()")


def scroll_scene(lang, theme):
    """A reading longer than the box: it scrolls inside it."""
    return shot(lang, theme, 380, 200, "inner", piece(lang, SONG_LONG),
                "NS.Narrator.elapsed = 500 NS.Narrator.remaining = 900 NS.Narrator:UpdateVerses() NS.Narrator:UpdateTimeLine()")


def notices_scene(lang, theme):
    notes = (T(lang, "rel_level_up_1", "Bram Ashcombe", {"en": "Acquaintance", "it": "Conoscente"}[lang], {"en": "Friend", "it": "Amico"}[lang]),
             T(lang, "rel_letter_notice", "Sister Odile"))
    return "".join(shot(lang, theme, 380, 420 - i * 140, "narrator", t) for i, t in enumerate(notes))


def paused_scene(lang, theme):
    return box(lang, theme, 300, 330, "inner", INNER[lang], code="NS.paused = true NS.Narrator:Refresh() " + BUTTON % (770, 330)
               + "NS.UpdateButton()", more=", AzerothUnspokenButton")


def context_scene(lang, theme):
    """Where the box and the Speak button are on the screen of a new character (1200 x 800)."""
    return ui(lang, theme, "NS.Narrator:Present({ speaker = \"narrator\", display = %s }) NS.Narrator.elapsed = 2 NS.Narrator:UpdateTimeLine() "
              "local b = AzerothUnspokenButton b:ClearAllPoints() b:SetPoint('BOTTOMLEFT', UIParent, 'BOTTOMLEFT', 830, 240) b.hover = false NS.UpdateButton()"
              % lua(f"{PLAYER} {LINE[lang]}"), "NS.Narrator:GetFrame(), AzerothUnspokenButton")


def proposal(speaker="character", code="", more="", emote=False):
    def scene(lang, theme):
        text = f"{PLAYER} {LINE[lang]}" if emote else GREET[lang]
        say = 'form = "emote", ' if emote else 'form = "say", '
        out = ui(lang, theme, f"""NS.db.ui.narrator.alpha = 0.9 NS.db.ui.narrator.pos = {{ "BOTTOMLEFT", "BOTTOMLEFT", 380, 330 }} NS.Narrator:ApplySettings()
NS.db.chat.mode, NS.db.chat.pendingSeconds = "CONFIRM_TO_SEND", 30
NS.Gateway:Propose({{ text = {lua(text)}, {say} event = "muse", speaker = "{speaker}" }}, {{ player = "{PLAYER}" }}, {{}}) NS.Narrator.elapsed = 2 NS.Narrator:UpdateTimeLine() {code}""",
                 "NS.Narrator:GetFrame()" + more)
        return out
    return scene


HELD = "NS.Narrator:Present({ speaker = 'inner', display = %s }) NS.Narrator:Refresh()"


def held_scene(lang, theme):
    return proposal(code=HELD % lua(INNER[lang]))(lang, theme)


def speak_scene(lang, theme):
    """The Speak button and its tooltip: in private mode, and with a proposal waiting."""
    def one(x, code):
        return ui(lang, theme, code + BUTTON % (x, 320) + "local b = AzerothUnspokenButton b.scripts.OnEnter(b)", "AzerothUnspokenButton, " + TIP)
    return (one(380, 'NS.db.chat.mode = "PRIVATE" ')
            + one(800, f'NS.db.chat.mode, NS.db.chat.pendingSeconds = "CONFIRM_TO_SEND", 30 NS.Gateway:Propose({{ text = {lua(GREET[lang])}, form = "say", event = "muse", speaker = "character" }}, {{ player = "{PLAYER}" }}, {{}}) '))


def journal_page(key, code="", more=""):
    return lambda lang, theme: page(lang, theme, key, code, more)


def open_row(match):
    """Lua: the first action of the row of a page of the journal whose text holds `match`."""
    return (f'for _, t in ipairs(NS.JournalFrame.tabs) do if t.id == JOURNAL_TAB then for _, row in ipairs(t.rows()) do '
            f'if row.actions and row.actions[1] and row.text:find("{match}", 1, true) then row.actions[1].fn() return end end end end')


def story_scene(match):
    def scene(lang, theme):
        return ui(lang, theme, f'JOURNAL_TAB = "stories" local function go() {open_row(match[lang] if isinstance(match, dict) else match)} end go() '
                  'NS.Shell:Open("journal:stories")', WINDOW)
    return scene


def piece_scene(lang, theme):
    return ui(lang, theme, 'NS.JournalFrame:OpenPiece("versi.road.song.01")', WINDOW)


def row_button(table_code, row, n):
    return f"local b = VISIBLE_BUTTONS({table_code}:VisibleRows()[{row}])[{n}] "


def delete_scene(lang, theme):
    return page(lang, theme, "journal:memories", row_button(f"{JOURNAL}.table", 3, 2) + "b:Click()")


def relation(kind, key, down=False):
    """A person beside the list; `down`: the sheet scrolled to its end, where what the addon knows is."""
    scroll = " local a = NS.RelationsFrame.frame.page a:SetOffset(100000)" if down else ""
    return lambda lang, theme: ui(lang, theme, f'NS.RelationsFrame:Open({{ kind = "{kind}", key = {key} }}){scroll}', WINDOW)


def consent(page_key, kind):
    def scene(lang, theme):
        return page(lang, theme, page_key, f'NS.Consent:Reset() NS.Consent:Ask("{kind}") ADVANCE(NS.Consent.MIN_DELAY + 0.1)')
    return scene


def soul_reset_scene(lang, theme):
    return page(lang, theme, "soul", "NS.ProfileFrame.frame.reset:Click()")


def wizard_page(n, code=""):
    return lambda lang, theme: ui(lang, theme, f"NS.Wizard:Open() NS.Wizard:GoTo({n}) {code}", "AzerothUnspokenWizard")


def wizard_trp3_scene(lang, theme):
    return ui(lang, theme, "local had = NS.TotalRP3.Installed NS.TotalRP3.Installed = function() return true end NS.Wizard:Open() NS.Wizard:GoTo(6) NS.TotalRP3.Installed = had",
              "AzerothUnspokenWizard")


def wizard_test_scene(lang, theme):
    """'Try the narrator': the box above the guide."""
    return ui(lang, theme, "NS.Wizard:Open() NS.Wizard:GoTo(7) NS.Narrator:ShowTest()", "AzerothUnspokenWizard, NS.Narrator:GetFrame()")


def wheel_one(slices, x=600, code="", point=(60, 70)):
    def scene(lang, theme):
        return ui(lang, theme, f"""NS.db.ui.wheel.mode, NS.db.ui.wheel.slices = "hold", {slices} {code}
GetCursorPosition = function() return {x}, 400 end NS.EmoteWheel:Open() NS.EmoteWheel.state.armed = true NS.EmoteWheel:Point({point[0]}, {point[1]}, true)""", "AzerothUnspokenEmoteWheel")
    return scene


def romance_fade_scene(lang, theme):
    text = {"en": "Bram closes the shutters one by one. The fire is low, and neither of you gets up to feed it. Later.",
            "it": "Bram chiude le imposte una a una. Il fuoco è basso e nessuno dei due si alza per ravvivarlo. Più tardi."}[lang]
    return ui(lang, theme, f"""local RF = NS.RomanceFrame RF.state = {{ id = 1, npcID = 1, name = "Bram Ashcombe", moment = "date", phase = "welcome", text = {lua(text)}, tier = 2 }}
RF:GetFrame():Show() RF:Render() local f = RF:GetFrame() f:ClearAllPoints() f:SetPoint("CENTER", UIParent, "CENTER", 0, 0)""", "AzerothUnspokenRomance")


# ---- the client's own frames: plain grey stand-ins, never the addon's look ---------------------------------------------
STAND = "font:13px/1.45 Arial,sans-serif;background:rgba(8,6,14,.95);border:2px solid #7b7b8f;border-radius:6px"


def chat_output(commands, lines=40):
    """What the addon prints for `commands`, captured from the addon itself, in a plain chat frame."""
    def scene(lang, theme):
        c = _clients.get(lang) or client(lang)
        _clients[lang] = c
        out = []
        for command in commands:
            c.run("SENT = {} SlashCmdList.AZEROTHUNSPOKEN(%s)" % lua(command))
            sent = c.lua.globals().SENT
            out += [sent[i][len("PRINT: "):] for i in range(1, len(sent) + 1) if sent[i].startswith("PRINT: ")]
        body = "".join(f"<div>{M.wow(l)}</div>" for l in out[:lines])
        rows = sum(1 + len(l) // 150 for l in out[:lines])   # a long line wraps
        _boxes.append((120, 40, 1080, 40 + 19 * rows + 70))
        return (f'<div class="abs" style="left:120px;top:40px;width:960px;padding:12px 16px;{STAND};color:#fff">{body}'
                f'<div style="margin-top:10px;border:1px solid #555;padding:2px 8px;color:#ccc">/au {M.esc(commands[0])}</div></div>')
    return scene


def toc_title(folder):
    src = open(os.path.join(ROOT, folder, folder + ".toc"), encoding="utf-8").read()
    return re.search(r"^## Title: *(.*?)\s*$", src, re.M).group(1), "## LoadOnDemand: 1" in src


ADDON_FOLDERS = ("AzerothUnspoken", "AzerothUnspoken_enUS", "AzerothUnspoken_itIT", "AzerothUnspoken_EasternKingdoms",
                 "AzerothUnspoken_Kalimdor", "AzerothUnspoken_Example", "AzerothUnspoken_Versi")


def addons_scene(lang, theme):
    rows = ""
    for i, folder in enumerate(ADDON_FOLDERS):
        title, on_demand = toc_title(folder)
        rows += (f'<div style="display:flex;gap:10px;padding:5px 8px;background:{"rgba(255,255,255,.05)" if i % 2 == 0 else "transparent"}">'
                 f'<span style="color:#ffd100">&#10003;</span><span style="color:#ffd100">{M.esc(title)}</span>'
                 f'<span style="margin-left:auto;color:#999;font-size:11px">{"Load on demand" if on_demand else ""}</span></div>')
    _boxes.append((340, 160, 860, 200 + 30 * len(ADDON_FOLDERS)))
    return (f'<div class="abs" style="left:340px;top:160px;width:520px;padding:12px;{STAND}">'
            f'<div style="color:#fff;font-weight:bold;text-align:center;margin-bottom:8px">AddOns</div>{rows}</div>')


def reload_scene(lang, theme):
    """The one question the client still draws (Core/Packs.lua, StaticPopup): after a change of language."""
    b = 'style="width:170px;padding:3px;border:1px solid #777;border-radius:4px;background:#3a3a3a;color:#ffd100;text-align:center"'
    _boxes.append((370, 300, 830, 460))
    return (f'<div class="abs" style="left:370px;top:300px;width:460px;padding:16px;{STAND};color:#fff;text-align:center">'
            f'<div>{M.esc(T(lang, "packs_reload_popup", {"en": "English", "it": "italiano"}[lang]))}</div>'
            f'<div style="display:flex;justify-content:center;gap:12px;margin-top:14px"><div {b}>{M.esc(T(lang, "packs_reload_btn"))}</div>'
            f'<div {b}>{M.esc(T(lang, "packs_later"))}</div></div></div>')


def dialogue_last_scene(lang, theme):
    """The last line of a dialogue: nothing left to answer, only Close."""
    role = {"en": "Innkeeper", "it": "Locandiere"}[lang]
    line = {"en": "You've come to the right place to stop walking. For a while, at least.",
            "it": "Sei nel posto giusto per smettere di camminare. Almeno per un po'."}[lang]
    return ui(lang, theme, f'''NS.db.ui.dialogue.fontSize = 13 NS.DialogueFrame:Render({{ state = "opened", roleLabel = "{role}", name = "Bram Ashcombe", line = {lua(line)}, choices = {{}} }})
local f = NS.DialogueFrame:GetFrame() f:ClearAllPoints() f:SetPoint("CENTER", UIParent, "CENTER", 0, 0)''', "AzerothUnspokenDialogue")


SCENES = [
    ("design-system", ("Tokens, widgets and fonts of the theme", "Token, widget e font del tema"), design_system, None),
    ("narrator", ("The narrator box: the voices, a proposal, its editor, the menu of the channel, the Speak button",
                  "Il riquadro del narratore: le voci, una proposta, il suo editor, il menu del canale, il pulsante «pronuncia»"), narrator_scene, "dusk"),
    ("narrator-history", ("The narrator's history over its box, and what a click on the Speak button does",
                          "La cronologia del narratore sopra il riquadro, e che cosa fa un clic sul pulsante «pronuncia»"), history_scene, "dusk"),
    ("text-large", ("The largest text of the narrator and of the NPC dialogue: buttons, icons and header follow it",
                    "Il testo più grande del narratore e del dialogo con gli NPC: pulsanti, icone e intestazione lo seguono"), large_scene, "dusk"),
    ("journal", ("The journal: tabs with icons, a table with its scroll bar, a tooltip, a snackbar",
                 "Il diario: schede con le icone, una tabella con la barra, un suggerimento, un avviso"), journal_scene, "neutral"),
    ("journal-empty", ("The journal: a section with nothing in it yet", "Il diario: una sezione ancora vuota"), journal_empty_scene, "neutral"),
    ("dialog", ("A question before something is lost: Cancel has the focus", "Una domanda prima di perdere qualcosa: il fuoco è su Annulla"), dialog_scene, "neutral"),
    ("relationships", ("Relationships: filters, search and the sortable list", "Relazioni: filtri, ricerca e l'elenco ordinabile"),
     relations_scene, "neutral"),
    ("relationship-person", ("Relationships: a player beside the list", "Relazioni: un giocatore accanto all'elenco"), person_scene, "neutral"),
    ("soul", ("Character soul: cards, sliders, menus, topics to avoid",
              "Anima del personaggio: schede, cursori, menu, argomenti da evitare"), soul_scene, "neutral"),
    ("wizard", ("First-run guide: the numbered steps and the cards", "Guida al primo avvio: i passi numerati e le schede"),
     wizard_scene, "neutral"),
    ("wizard-keys", ("First-run guide, the last page: every key and what it opens", "Guida al primo avvio, ultima pagina: ogni tasto e ciò che apre"),
     guide_keys_scene, "neutral"),
    ("wizard-consent", ("First-run guide: a consent while it is read; Esc cancels only the question",
                        "Guida al primo avvio: un consenso mentre lo leggi; Esc annulla solo la domanda"), guide_consent_scene, "neutral"),
    ("consent", ("A consent: the second step, over the settings", "Un consenso: il secondo passo, sopra le impostazioni"), consent_scene, "neutral"),
    ("export", ("A text to copy, over the page it comes from", "Un testo da copiare, sopra la pagina da cui viene"), export_scene, "neutral"),
    ("relationship-options", ("Relationships > Options: the switches by subject, what asks first", "Relazioni > Opzioni: gli interruttori per argomento, cosa chiede prima"),
     options_scene, "neutral"),
    ("settings-general", ("Settings > General", "Impostazioni > Generale"), settings_scene("settings:general"), "neutral"),
    ("settings-look", ("Settings > Appearance: the three themes, colour vision, the size of the text and of the window",
                       "Impostazioni > Aspetto: i tre temi, la visione dei colori, la dimensione del testo e della finestra"),
     settings_scene("settings:appearance"), "neutral"),
    ("settings-narrator", ("Settings > Narrator: how much it speaks, its box, the Bard, what it comments on",
                           "Impostazioni > Narratore: quanto parla, il riquadro, il Bardo, cosa commenta"), settings_scene("settings:narrator"), "neutral"),
    ("settings-chat", ("Settings > Chat: what may reach it, the Speak button, the limits", "Impostazioni > Chat: cosa può arrivarci, il pulsante, i limiti"),
     settings_scene("settings:chat"), "neutral"),
    ("settings-npcs", ("Settings > NPCs: the dialogue and romance", "Impostazioni > NPC: il dialogo e il romanticismo"), settings_scene("settings:npcs"), "neutral"),
    ("settings-wheel", ("Settings > Emote wheel", "Impostazioni > Ruota delle emote"), settings_scene("settings:wheel"), "neutral"),
    ("settings-info", ("Info: who made it, the NEBULA community and its logo, the Ko-fi link to copy",
                       "Informazioni: chi l'ha fatto, la community NEBULA e il suo logo, il link da copiare"),
     settings_scene("info"), "neutral"),
    ("settings-client", ("The client's own Settings: the same pages in one column", "Le impostazioni del client: le stesse pagine in una colonna"),
     canvas_scene, "neutral"),
    ("window-small", ("The smallest window, with the largest text and the names on the side bar",
                      "La finestra più piccola, con il testo più grande e i nomi nella barra laterale"), small_scene, "neutral"),
    ("window-narrator", ("The narrator beside the window: with no room around it, the line has its own strip",
                         "Il narratore accanto alla finestra: se non c'è posto intorno, la frase ha una striscia sua"), docked_scene, "dusk"),
    ("speak-menu", ("The right click of the Speak button: the pages and the pause", "Il clic destro sul pulsante «pronuncia»: le pagine e la pausa"),
     menu_scene, "dusk"),
    ("voice-marks", ("The narrator box: the four marks of the voice to choose from (Settings > Narrator > Voice mark)",
                     "Il riquadro del narratore: i quattro segni della voce tra cui scegliere (Impostazioni > Narratore > Segno della voce)"),
     marks_scene, "dusk"),
    ("colour-vision", ("Colour vision: where a state has a colour, it also has a shape in the two deficiency modes",
                       "Visione dei colori: dove uno stato ha un colore, nelle due modalità ha anche una forma"), vision_scene, "dusk"),
    ("dialogue", ("Ambient NPC dialogue: the badge, the NPC voice, numbered answers",
                  "Dialogo ambientale con un NPC: il badge, la voce dell'NPC, risposte numerate"), dialogue_scene, "warm"),
    ("romance", ("The romance popup (ADR 0061): a declaration, and a date with its options", "La finestra del romanticismo (ADR 0061): una dichiarazione e un appuntamento con le sue scelte"),
     romance_scene, "warm"),
    ("bard", ("The Bard's box (ADR 0060): a song in its own colour, Share, and a share under way",
              "Il riquadro del Bardo (ADR 0060): una canzone nel suo colore, Condividi, e una condivisione in corso"),
     bard_scene, "dusk"),
    ("emote-wheel", ("The emote wheel (ADR 0059): held on its key, and opened with one press, with the emote chosen last",
                     "La ruota delle emote (ADR 0059): tenuta sul suo tasto, e aperta con una pressione, con l'ultima emote scelta"),
     wheel_scene, "dusk"),
    # ---- the narrator box, one case at a time
    ("narrator-voices", ("The four voices of the narrator box", "Le quattro voci del riquadro del narratore"), voices_scene, "dusk"),
    ("voice-narrator", ("The narrator voice: a line about your character, only for you", "La voce del narratore: una frase sul tuo personaggio, solo per te"), single("narrator"), "dusk"),
    ("voice-inner", ("The inner voice: your character's thoughts", "La voce interiore: i pensieri del personaggio"), single("inner"), "night"),
    ("voice-character", ("The character voice: something your character could say", "La voce del personaggio: ciò che potrebbe dire"), single("character"), "battle"),
    ("voice-npc", ("The NPC voice", "La voce di un NPC"), single("npc"), "warm"),
    ("narrator-reading", ("A long private reading appears line by line", "Una lunga lettura privata appare riga dopo riga"), reading_scene, "warm"),
    ("narrator-reading-scroll", ("A reading longer than the box scrolls inside it", "Una lettura più lunga del riquadro scorre al suo interno"), scroll_scene, "night"),
    ("narrator-notices", ("Private notices: a bond that grew, a letter waiting", "Avvisi privati: un legame cresciuto, una lettera in attesa"), notices_scene, "dusk"),
    ("narrator-paused", ("Paused: the box and the Speak button say so", "In pausa: lo dicono il riquadro e il pulsante «pronuncia»"), paused_scene, "dusk"),
    ("narrator-context", ("The narrator box and the Speak button over the world", "Il riquadro del narratore e il pulsante «pronuncia» sopra il mondo"), context_scene, "dusk"),
    # ---- the chat proposals
    ("proposal", ("A line proposed for chat: nothing is sent until you confirm", "Una frase proposta per la chat: non parte nulla senza la tua conferma"), proposal(), "dusk"),
    ("proposal-editor", ("The editor: change the line before you send it", "L'editor: cambia la frase prima di inviarla"), proposal(code="NS.Narrator:OpenEditor()"), "dusk"),
    ("proposal-sent", ("The line after it was sent to /s", "La frase dopo l'invio in /s"), proposal(code="NS.Gateway:Discard() NS.Narrator:NoteSent('SAY') NS.Narrator:Refresh()"), "dusk"),
    ("proposal-emote", ("A narrator line proposed as an emote", "Una frase del narratore proposta come emote"), proposal("narrator", emote=True), "dusk"),
    ("proposal-held", ("A private line that arrives while a proposal waits goes to the history", "Una frase privata che arriva mentre una proposta aspetta va nella cronologia"), held_scene, "dusk"),
    ("speak-button", ("The Speak button and its tooltip, in private mode and with a proposal waiting", "Il pulsante «pronuncia» e il suo suggerimento, in privato e con una proposta in attesa"), speak_scene, "neutral"),
    # ---- the journal
    ("journal-places", ("Journal: the places, and how it went", "Diario: i luoghi e com'è andata"), journal_page("journal:places"), "neutral"),
    ("journal-session", ("Journal: what happened in this session", "Diario: che cosa è successo in questa sessione"), journal_page("journal:session"), "neutral"),
    ("journal-facts", ("Journal: the facts the stories remember", "Diario: i fatti che le storie ricordano"), journal_page("journal:flags"), "neutral"),
    ("journal-delete", ("Deleting a memory asks first", "Cancellare un ricordo chiede conferma"), delete_scene, "neutral"),
    ("journal-stories", ("Journal: the stories, with the nemeses", "Diario: le storie, con le nemesi"), journal_page("journal:stories"), "neutral"),
    ("journal-story", ("A story waiting for your choice", "Una storia che aspetta la tua scelta"), story_scene({"en": "Fall", "it": "caduta"}), "neutral"),
    ("journal-nemesis", ("A nemesis: a foe that brought you down", "Una nemesi: un nemico che ti ha abbattuto"), story_scene("Greyjaw"), "neutral"),
    ("songbook", ("The songbook: the pieces heard and read", "Il canzoniere: i brani ascoltati e letti"), journal_page("journal:songbook"), "neutral"),
    ("songbook-piece", ("A piece of the songbook, open", "Un brano del canzoniere, aperto"), piece_scene, "neutral"),
    # ---- relationships and the soul
    ("relationship-npc", ("Relationships: an NPC beside the list", "Relazioni: un NPC accanto all'elenco"), relation("npc", 295, down=True), "neutral"),
    ("relationship-foe", ("Relationships: an NPC you have made an enemy of", "Relazioni: un NPC che hai reso nemico"), relation("npc", 620), "neutral"),
    ("relationship-people", ("Relationships: the people who wait for an answer", "Relazioni: le persone che aspettano una risposta"), journal_page("relations:people"), "neutral"),
    ("consent-share", ("A consent: share the list with the account", "Un consenso: condividere l'elenco con l'account"), consent("relations:options", "share"), "neutral"),
    ("consent-proximity", ("A consent: recognise nearby people", "Un consenso: riconoscere le persone vicine"), consent("relations:options", "proximity"), "neutral"),
    ("consent-trp3", ("A consent: read other players' Total RP 3 profiles", "Un consenso: leggere i profili Total RP 3 degli altri"), consent("settings:privacy", "trp3others"), "neutral"),
    ("consent-romance", ("The 18+ consent of active romance", "Il consenso 18+ del romanticismo attivo"), consent("settings:npcs", "romance_adult"), "neutral"),
    ("soul-reset", ("Character soul: a neutral profile asks first", "Anima del personaggio: il profilo neutro chiede conferma"), soul_reset_scene, "neutral"),
    ("settings-modules", ("Settings > Modules and packs", "Impostazioni > Moduli e pacchetti"), settings_scene("settings:modules"), "neutral"),
    ("settings-privacy", ("Settings > Privacy: what asks first", "Impostazioni > Privacy: cosa chiede prima"), settings_scene("settings:privacy"), "neutral"),
    # ---- the guide
    ("wizard-language", ("First-run guide: welcome and language", "Guida al primo avvio: benvenuto e lingua"), wizard_page(1), "neutral"),
    ("wizard-experience", ("First-run guide: the kind of experience", "Guida al primo avvio: il tipo di esperienza"), wizard_page(2), "neutral"),
    ("wizard-intensity", ("First-run guide: how often the narrator speaks", "Guida al primo avvio: quanto spesso parla il narratore"), wizard_page(3), "neutral"),
    ("wizard-style", ("First-run guide: the prose depth", "Guida al primo avvio: lo stile"), wizard_page(4), "neutral"),
    ("wizard-modules", ("First-run guide: the modules", "Guida al primo avvio: i moduli"), wizard_page(5), "neutral"),
    ("wizard-trp3", ("First-run guide: the Total RP 3 step, only when it is installed", "Guida al primo avvio: il passo di Total RP 3, solo se è installato"), wizard_trp3_scene, "neutral"),
    ("wizard-chat", ("First-run guide: what may reach chat, and a test line", "Guida al primo avvio: cosa può arrivare in chat, e una frase di prova"), wizard_page(7), "neutral"),
    ("wizard-test", ("Try the narrator: its box while the guide is open", "Prova il narratore: il riquadro mentre la guida è aperta"), wizard_test_scene, "dusk"),
    # ---- the wheel and romance
    ("wheel-cancel", ("The emote wheel: the cursor in the centre cancels", "La ruota delle emote: il cursore al centro annulla"), wheel_one(8, point=(4, -3)), "dusk"),
    ("wheel-twelve", ("The emote wheel with twelve slices", "La ruota delle emote con dodici fette"), wheel_one(12, point=(-90, 14)), "dusk"),
    ("dialogue-last", ("Ambient NPC dialogue: the last line, with Close", "Dialogo con un NPC: l'ultima battuta, con Chiudi"), dialogue_last_scene, "warm"),
    ("romance-fade", ("An intimate scene fades to black", "Una scena intima sfuma nel nero"), romance_fade_scene, "night"),
    # ---- the client's own frames and the chat
    ("chat-help", ("/au help in the chat frame", "/au help nella chat"), chat_output(("help",)), "neutral"),
    ("chat-help-all", ("/au help all: every command", "/au help all: tutti i comandi"), chat_output(("help all",), lines=200), "neutral"),
    ("chat-debug", ("/au debug: the report to paste into a bug", "/au debug: il rapporto da incollare in una segnalazione"), chat_output(("debug",), lines=24), "neutral"),
    ("addons-list", ("The client's AddOns list: one entry per language", "L'elenco degli addon del client: una voce per lingua"), addons_scene, "neutral"),
    ("language-reload", ("After a change of language the client asks to reload (its own dialog)", "Dopo un cambio di lingua il client chiede di ricaricare (la sua finestra)"), reload_scene, "neutral"),
]

# the sheet is taller than a screen; every other picture is cut around what it draws
SHEET_H = H + 390
MIN_W, MIN_H, PAD = 760, 300, 32


# the scenes that run the addon's Lua (tools/ui_render.py)
FRAMES = tuple(s[2] for s in SCENES)

# The looks of a scene: (theme, vision). Every scene is in the three themes; colour vision in its three modes, in one.
ALL = tuple((t, None) for t in THEMES)
# the states and the single cases are in one theme (Nebula unless said), the windows and the popups in all three
ONE = {name: ((theme, None),) for theme, names in (
    ("nebula", ("voice-narrator", "voice-inner", "voice-character", "voice-npc", "narrator-reading", "narrator-reading-scroll",
                "narrator-notices", "proposal-sent", "proposal-emote", "proposal-held", "journal-places", "journal-session",
                "journal-facts", "journal-story", "journal-nemesis", "songbook-piece", "relationship-foe", "consent-share",
                "consent-proximity", "consent-trp3", "consent-romance", "wizard-experience", "wizard-intensity", "wizard-style",
                "wizard-modules", "wizard-trp3", "wizard-test", "dialogue-last", "wheel-cancel", "wheel-twelve", "romance-fade", "chat-help-all",
                "chat-debug", "addons-list", "language-reload", "soul-reset")),
    ("aurora", ("journal-delete", "settings-modules", "wizard-language", "narrator-paused")),
    ("accord", ("narrator-context", "relationship-npc", "relationship-people", "settings-privacy", "wizard-chat", "chat-help")),
) for name in names}
LOOKS = dict(ONE, **{"colour-vision": (("accord", "normal"), ("accord", "rg"), ("accord", "by"))})


def looks(name):
    return LOOKS.get(name, ALL)


def filename(name, theme, lang, vision=None):
    return f"au-{name}-{theme}-{vision + '-' if vision else ''}{lang}.webp"


def frame(name):
    """(left, top, width, height) of the picture: around what the scene drew; the design sheet is whole."""
    if name == "narrator-context":   # where the box is on the screen: the whole of it
        return 0, 0, W, H
    if name == "design-system" or not _boxes:
        return 0, 0, W, SHEET_H if name == "design-system" else H
    left = min(b[0] for b in _boxes) - PAD
    top = min(b[1] for b in _boxes) - PAD - (24 if name == "voice-marks" else 0)
    right = max(b[2] for b in _boxes) + PAD
    bottom = max(b[3] for b in _boxes) + PAD

    def fit(lo, hi, least, most):
        size = min(max(hi - lo, least), most)
        start = min(max((lo + hi - size) / 2, 0), most - size)
        return int(start), int(round(size))

    x, w = fit(left, right, MIN_W, W)
    y, h = fit(top, bottom, MIN_H, max(H, int(bottom)))
    return x, y, w, h


def build(name, caption, fn, scenery, theme, lang, vision=None):
    """(the HTML page, its width, its height) of one scene in one theme, colour-vision mode (None: the scene does not show
    one) and language."""
    _boxes.clear()
    body = fn(lang, theme, vision) if vision else fn(lang, theme)
    states = M.vision_vars(theme, vision) if vision else ""
    if states:   # every element that sets its theme gets the states of the mode
        body = body.replace(f'data-theme="{theme}" style="', f'data-theme="{theme}" style="{states}')
    cap = caption[0] if lang == "en" else caption[1]
    strip = ("MOCKUP · NOT A GAME SCREENSHOT", "Nothing verified in the game yet") if lang == "en" else \
            ("MOCKUP · NON È UNO SCREENSHOT", "Nulla ancora verificato in gioco")
    x, y, w, h = frame(name)
    full = max(H, y + h)
    world = scene_svg(scenery, W, full, seed=sum(map(ord, name))) if scenery else ""
    bg = {"nebula": "#05030A", "aurora": "#C9D3DB", "accord": "#020C0E"}[theme]
    page_ = f"""<!doctype html><html lang="{lang}"><head><meta charset="utf-8"><title>{name}</title><style>{M.css()}{U.Client.css()}
.dp {{ height: {STRIP}px; width: {w}px; display: flex; align-items: center; gap: 14px; padding: 0 16px; background: #000; color: #bbb;
  font: 12px/1 'Segoe UI', sans-serif; }} .dp b {{ color: #fff; letter-spacing: .12em; white-space: nowrap; }} .dp .r {{ margin-left: auto; color: #888; white-space: nowrap; }}
.dp span {{ white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }}
</style></head><body style="margin:0;background:{bg}"><div style="position:relative;overflow:hidden;width:{w}px;height:{h}px">
<div class="stage" data-theme="{theme}" style="{states}position:absolute;left:{-x}px;top:{-y}px;width:{W}px;height:{full}px;background:{bg}">
{world}{body}</div></div><div class="dp"><b>{strip[0]}</b><span>{M.esc(cap)} · {M.THEME_NAMES[theme]}{" · " + M.esc(T(lang, "vision_" + vision)) if vision else ""}</span><span class="r">{strip[1]}</span></div></body></html>"""
    return page_, w, h


def find_browser():
    pf, pf86 = os.environ.get("ProgramFiles", ""), os.environ.get("ProgramFiles(x86)", "")
    for p in [os.environ.get("CHROME", ""), os.environ.get("MOCKUP_BROWSER", ""),
              os.path.join(pf, "Google", "Chrome", "Application", "chrome.exe"),
              os.path.join(pf86, "Microsoft", "Edge", "Application", "msedge.exe"),
              os.path.join(pf, "Microsoft", "Edge", "Application", "msedge.exe"), "/usr/bin/google-chrome", "/usr/bin/chromium"]:
        if p and os.path.exists(p):
            return p
    for n in ("google-chrome", "chromium", "chrome", "msedge"):
        if shutil.which(n):
            return shutil.which(n)
    sys.exit("No Chrome or Edge found: set the CHROME environment variable to its path.")


def check(problems):
    """Called by Tests/check_mockups.py (no browser): every scene builds in its looks and languages, every image is
    there, and no image is left that the generator does not make."""
    try:
        names = [s[0] for s in SCENES]
        try:
            import PIL  # noqa: F401 - the CI's test job has only lupa: the scenes drawn from the addon's frames need the fonts measured
            frames = True
        except ImportError:
            frames = False
            print("  --  Pillow is not installed: the scenes made from the addon's own frames are not built here, only their images are looked for")
        if len(names) != len(set(names)):
            problems.append("tools/make_mockups.py: two scenes have the same name")
        for name, caption, fn, scenery in SCENES:
            for theme, vision in looks(name):
                for lang in LANGS:
                    if (frames or fn not in FRAMES) and len(build(name, caption, fn, scenery, theme, lang, vision)[0]) < 4000:
                        problems.append(f"tools/make_mockups.py: the scene {name} ({theme}, {lang}) is almost empty")
                    if not os.path.isfile(os.path.join(OUT, filename(name, theme, lang, vision))):
                        problems.append(f"docs/specs/mockups/{filename(name, theme, lang, vision)} is missing: run tools/make_mockups.py")
        known = {filename(s[0], t, lang, v) for s in SCENES for t, v in looks(s[0]) for lang in LANGS}
        for f in sorted(os.listdir(OUT)) if os.path.isdir(OUT) else []:
            if f.endswith(".webp") and f not in known:
                problems.append(f"docs/specs/mockups/{f} is not made by tools/make_mockups.py (an obsolete image: delete it)")
    except Exception as e:  # noqa: BLE001 - a broken generator is a problem to report, not a crash
        problems.append(f"tools/make_mockups.py: the scenes do not build: {type(e).__name__}: {e}")


def main():
    argv = sys.argv[1:]
    langs = LANGS
    if "--lang" in argv:
        i = argv.index("--lang")
        langs = (argv[i + 1],)
        del argv[i:i + 2]
    only = next((a for a in argv if not a.startswith("--")), "")
    html_only = "--html" in argv
    os.makedirs(OUT, exist_ok=True)
    chrome = None if html_only else find_browser()
    tmp = tempfile.mkdtemp(prefix="au-specs-mockups-")
    try:
        for name, caption, fn, scenery in SCENES:
            if only and only not in name:
                continue
            for theme, vision in looks(name):
                for lang in langs:
                    base = filename(name, theme, lang, vision)[:-5]
                    src = os.path.join(tmp, base + ".html")
                    html_, w, h = build(name, caption, fn, scenery, theme, lang, vision)
                    with open(src, "w", encoding="utf-8", newline="\n") as f:
                        f.write(html_)
                    if chrome is None:
                        print(src)
                        continue
                    png = os.path.join(tmp, base + ".png")
                    profile = tempfile.mkdtemp(prefix="au-chrome-")
                    subprocess.run([chrome, "--headless=new", f"--user-data-dir={profile}", "--disable-gpu",
                                    "--hide-scrollbars", "--force-device-scale-factor=1", "--allow-file-access-from-files",
                                    f"--window-size={w},{h + STRIP}", "--virtual-time-budget=3000", f"--screenshot={png}",
                                    "file:///" + src.replace("\\", "/")],
                                   stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, timeout=120)
                    shutil.rmtree(profile, ignore_errors=True)
                    from PIL import Image
                    out = os.path.join(OUT, base + ".webp")
                    Image.open(png).convert("RGB").save(out, "WEBP", quality=82, method=6)
                    print(f"{base}.webp  {os.path.getsize(out) // 1024} KB", flush=True)
    finally:
        if not html_only:
            shutil.rmtree(tmp, ignore_errors=True)


if __name__ == "__main__":
    main()
