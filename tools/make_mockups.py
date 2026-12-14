"""Generates the mockups of docs/specs/ui-style.md into docs/specs/mockups/ (UI-ECO step UI-8): the design system of
the two first themes and every window of the addon in Nebula and in Aurora, each in English and in Italian; since UI-AC1 also
a small set in the Accord theme and the colour-vision modes (LOOKS below; the whole set in three themes is step UI-AC5).

Adapted from the sister addon's tools/make_mockups.py (same owner, GPL-3.0-or-later): an HTML page per scene, built on
tools/mockup_lib.py (the tokens of UI/Theme.lua, the texts of the locale files), rendered by headless Chrome or Edge and saved as WebP with Pillow.
Since UI-AC2 the windows, and since UI-AC4 the narrator, the Bard, the romance popup, the emote wheel, the voice marks and the
colour-vision page too, are not drawn by hand: tools/ui_render.py runs the addon's own Lua in the mock client and draws the frames it
makes. Only the swatches of the design system are HTML.
Nothing has run in the WoW client yet, so every image carries a strip that says "mockup, not an in-game screenshot".
Invented characters; original shapes and icons; the only pictures are the addon's own logo and the NEBULA community logo
of assets/ (used with its owner's permission). Never Blizzard art.

The files are docs/specs/mockups/au-<scene>-<theme>[-<vision>]-<lang>.webp (unique names: the wiki publishes every image in one
flat folder). docs/specs/mockups/README.md (the index, with the side-by-side comparison with the sister addon) is
written by hand; check() below is what Tests/check_mockups.py calls.

Usage:
    python -I -X utf8 tools/make_mockups.py               all images
    python -I -X utf8 tools/make_mockups.py journal       only the scenes whose name contains the text
    python -I -X utf8 tools/make_mockups.py --lang en     only one language (en or it)
    python -I -X utf8 tools/make_mockups.py --html        write the HTML pages to a temporary folder instead (no browser)

Needs headless Chrome or Edge (CHROME or MOCKUP_BROWSER overrides the search), Pillow and lupa.
"""
import os
import shutil
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
KIT = os.path.join(ROOT, "docs", "design", "mockups", "tools")
OUT = os.path.join(ROOT, "docs", "specs", "mockups")
sys.path.insert(0, HERE)
sys.path.insert(0, KIT)

import mockup_lib as M  # noqa: E402
import ui_render as U  # noqa: E402
from mockkit import scene_svg  # noqa: E402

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
"""


def ui(lang, theme, code, roots, vision="normal"):
    """The frames `roots` as the addon's own Lua makes them, after `code`; every other window is closed first."""
    if lang not in _clients:
        _clients[lang] = U.Client(lang, W, H)
        _clients[lang].run(DATA)
    c = _clients[lang]
    c.run("""NS.Shell:Close() NS.Narrator:Clear() if NS.Narrator:GetFrame() then NS.Narrator:GetFrame():Hide() end
for _, w in ipairs(NS.Widgets.windows) do if not w.auRect then w:Hide() w:ClearAllPoints() w:SetPoint('CENTER') end end
NS.Widgets.Menu.Hide() NS.db.ui.textSize, NS.db.ui.railLabels = "normal", false NS.Theme.SetupFonts() NS.MainWindow:ResetPosition()
if NS.Shell.snackbar then NS.Shell.snackbar:Dismiss() end
NS.SettingsFrame.panel:Hide() NS.DialogueFrame:Hide() NS.Widgets.HideTip() if KIT then KIT:Hide() end if STATES then STATES:Hide() end
NS.Consent:Reset() NS.RomanceFrame.state = nil NS.RomanceFrame:GetFrame():Hide() NS.EmoteWheel:Cancel(true) NS.Narrator.historyFrame:Hide() NS.Gateway:Discard() NS.Bard:Stop("stop")
NS.db.ui.narrator.fontSize, NS.db.ui.dialogue.fontSize, NS.db.ui.narrator.voiceMark, NS.db.ui.narrator.pos = 14, 13, "bar", nil NS.Narrator:ApplySettings() NS.Narrator:Clear()""")
    c.look(theme, vision)
    c.run(code)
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


def design_system(lang, theme):
    th = M.THEMES[theme]
    sw = "".join(f'<div class="swatch"><div style="height:20px;background:{th[k]}"></div><p>{k}<br>{th[k]}</p></div>' for k in M.TOKENS)
    board = f"""<div class="abs" data-theme="{theme}" style="left:40px;top:16px;width:{W - 80}px;display:flex;flex-direction:column;gap:12px">
<div style="display:flex;align-items:flex-end;gap:16px"><div><div class="f-Eyebrow" style="color:var(--accent-text)">DESIGN SYSTEM</div>
<div class="f-H1" style="font-size:22px;margin-top:4px">{M.esc(T(lang, "theme_" + theme))} · {len(M.TOKENS)} tokens</div></div><span style="flex:1"></span>
<div class="f-Display" style="color:var(--accent-text);text-transform:uppercase">Azeroth Unspoken</div></div>
<div style="display:grid;grid-template-columns:repeat(10,1fr);gap:6px">{sw}</div></div>"""
    return f'<div class="abs" style="left:0;top:0;width:{W}px;height:{H}px;background:var(--bg)"></div>' + board + ui(lang, theme, KIT, "KIT")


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


# the Speak button beside the box
BUTTON = ("local b = AzerothUnspokenButton b:ClearAllPoints() b:SetPoint('BOTTOMLEFT', UIParent, 'BOTTOMLEFT', %d, %d) NS.UpdateButton() ")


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
    return ui(lang, theme, "local b = AzerothUnspokenButton b:ClearAllPoints() b:SetPoint('CENTER', UIParent, 'CENTER', -60, 80) b:Show() "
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
    share = show + "NS.Gateway:PlayerAction(function() NS.Bard:Share(%s, \"song\", \"EMOTE\") end) NS.Narrator:Refresh() " % lua(piece)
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


# name, caption (en, it), function, scenery of the world behind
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
    ("relationship-person", ("Relationships: a person, with a menu open", "Relazioni: una persona, con un menu aperto"), person_scene, "neutral"),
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
]


# the scenes that run the addon's Lua (tools/ui_render.py)
FRAMES = tuple(s[2] for s in SCENES)

# The looks of a scene: (theme, vision). Every scene is in the three themes; colour vision in its three modes, in one.
ALL = tuple((t, None) for t in THEMES)
LOOKS = {"colour-vision": (("accord", "normal"), ("accord", "rg"), ("accord", "by"))}


def looks(name):
    return LOOKS.get(name, ALL)


def filename(name, theme, lang, vision=None):
    return f"au-{name}-{theme}-{vision + '-' if vision else ''}{lang}.webp"


def build(name, caption, fn, scenery, theme, lang, vision=None):
    """The HTML page of one scene in one theme, colour-vision mode (None: the scene does not show one) and language."""
    body = fn(lang, theme, vision) if vision else fn(lang, theme)
    states = M.vision_vars(theme, vision) if vision else ""
    if states:   # every element that sets its theme gets the states of the mode
        body = body.replace(f'data-theme="{theme}" style="', f'data-theme="{theme}" style="{states}')
    cap = caption[0] if lang == "en" else caption[1]
    strip = ("MOCKUP · NOT A GAME SCREENSHOT", "Nothing verified in the game yet") if lang == "en" else \
            ("MOCKUP · NON È UNO SCREENSHOT", "Nulla ancora verificato in gioco")
    world = scene_svg(scenery, W, H, seed=sum(map(ord, name))) if scenery else ""
    bg = {"nebula": "#05030A", "aurora": "#C9D3DB", "accord": "#020C0E"}[theme]
    return f"""<!doctype html><html lang="{lang}"><head><meta charset="utf-8"><title>{name}</title><style>{M.css()}{U.Client.css()}
.dp {{ height: {STRIP}px; display: flex; align-items: center; gap: 14px; padding: 0 16px; background: #000; color: #bbb;
  font: 12px/1 'Segoe UI', sans-serif; }} .dp b {{ color: #fff; letter-spacing: .12em; white-space: nowrap; }} .dp .r {{ margin-left: auto; color: #888; }}
.dp span {{ white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }}
</style></head><body style="margin:0;background:{bg}"><div class="stage" data-theme="{theme}" style="{states}width:{W}px;height:{H}px;background:{bg}">
{world}{body}</div><div class="dp"><b>{strip[0]}</b><span>{M.esc(cap)} · {M.THEME_NAMES[theme]}{" · " + M.esc(T(lang, "vision_" + vision)) if vision else ""}</span><span class="r">{strip[1]}</span></div></body></html>"""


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
        M.set_base(M.file_url(ROOT))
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
                    if (frames or fn not in FRAMES) and len(build(name, caption, fn, scenery, theme, lang, vision)) < 4000:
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
    M.set_base(M.file_url(ROOT))   # the pages live in a temporary folder: fonts and logos by absolute file URL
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
                    with open(src, "w", encoding="utf-8", newline="\n") as f:
                        f.write(build(name, caption, fn, scenery, theme, lang, vision))
                    if chrome is None:
                        print(src)
                        continue
                    png = os.path.join(tmp, base + ".png")
                    profile = tempfile.mkdtemp(prefix="au-chrome-")
                    subprocess.run([chrome, "--headless=new", f"--user-data-dir={profile}", "--disable-gpu",
                                    "--hide-scrollbars", "--force-device-scale-factor=1", "--allow-file-access-from-files",
                                    f"--window-size={W},{H + STRIP}", "--virtual-time-budget=3000", f"--screenshot={png}",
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
