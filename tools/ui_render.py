"""Draws the addon's own interface outside the game (UI-AC2): the Lua of AzerothUnspoken/UI runs on the mock client of the
tests, with the real fonts measured by Pillow, and what its frames hold (anchors, textures, texts, colours, levels) becomes an
HTML page that a headless browser can photograph. Nothing is drawn by hand: a text that does not fit, two controls that
overlap or a wrong colour show in the picture as the code makes them.

It is not the client. What it takes from it: the geometry of the anchors, the 9-slice margins, the draw layers, the clipping of
a scroll frame, texts cut with dots. What it cannot know: how the client really draws a font, snaps a pixel or blends a glow.

Used by tools/make_mockups.py for the windows of docs/specs/mockups/, and by hand:

    python -X utf8 tools/ui_render.py --lang it --theme accord --open "NS.JournalFrame:Open()" --out page.html

Needs lupa and Pillow. `Client.page()` gives the HTML; tools/make_mockups.py has the browser.
"""
import html
import os
import re
import sys
import shutil
import tempfile
import atexit

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ADDON = os.path.join(ROOT, "AzerothUnspoken")
MEDIA = os.path.join(ADDON, "Media")
LINE = 1.22   # the height of a line of text over its size

_png = {}
_fonts = {}


def file_url(path):
    return "file:///" + os.path.abspath(path).replace("\\", "/").replace(" ", "%20")


def png_of(name, folder):
    """A texture of Media/ as a PNG the browser can read."""
    if name not in _png:
        from PIL import Image
        out = os.path.join(folder, name[:-4] + ".png")
        Image.open(os.path.join(MEDIA, name)).convert("RGBA").save(out)
        _png[name] = file_url(out)
    return _png[name]


def font_file(path):
    """The font of a WoW path: the addon's own file, or Outfit for a font of the game (it cannot be shipped)."""
    name = os.path.basename(path.replace("\\", "/"))
    own = os.path.join(MEDIA, "Fonts", name)
    return name if os.path.isfile(own) else "Outfit-Regular.ttf"


def font(path, size):
    key = (font_file(path), size)
    if key not in _fonts:
        from PIL import ImageFont
        _fonts[key] = ImageFont.truetype(os.path.join(MEDIA, "Fonts", key[0]), max(int(round(size * 8)), 8))
    return _fonts[key]


ESCAPE = re.compile(r"\|c([0-9a-fA-F]{8})|\|r|\|T([^|]*)\|t")


def runs(text):
    """A text of the client as a list of (kind, value, colour): "text" a piece of words, "icon" a picture inside the line."""
    out, colour, at = [], None, 0
    for m in ESCAPE.finditer(text):
        if m.start() > at:
            out.append(("text", text[at:m.start()], colour))
        if m.group(1):
            colour = "#" + m.group(1)[2:]
        elif m.group(2) is not None:
            out.append(("icon", m.group(2), colour))
        else:
            colour = None
        at = m.end()
    if at < len(text):
        out.append(("text", text[at:], colour))
    return out


def width_of(text, path, size):
    total = 0.0
    for kind, value, _ in runs(text):
        if kind == "text":
            total += font(path, size).getlength(value) / 8
        else:
            total += float(value.split(":")[1] or size)
    return total


def lines_of(text, path, size, width):
    """The lines the client breaks a text into at `width` (None: it does not wrap)."""
    out = []
    for raw in text.replace("\r", "").replace("|n", "\n").split("\n"):
        if width is None or width_of(raw, path, size) <= width:
            out.append(raw)
            continue
        line, colour = "", ""
        for word in raw.split(" "):
            trial = word if line == "" else line + " " + word
            if line != "" and width_of(trial, path, size) > width:
                out.append(line)
                line = colour + word
            else:
                line = trial
            for m in ESCAPE.finditer(word):
                if m.group(1):
                    colour = "|c" + m.group(1)
                elif m.group(0) == "|r":
                    colour = ""
        out.append(line)
    return out


def cut(text, path, size, width):
    """A line that does not fit ends with dots."""
    if width_of(text, path, size) <= width:
        return text
    out = ""
    for piece in re.findall(r"\|c[0-9a-fA-F]{8}|\|r|\|T[^|]*\|t|[^|]", text):
        if width_of(out + piece + "...", path, size) > width:
            break
        out += piece
    return out.rstrip() + "..."


HOOKS = """
-- the real fonts measure the texts, and the frames know their size as in the client
return function(widthOf, heightOf)
	function UI_FONT(w)
		local f = w._s.font or (w._s.fontObj and w._s.fontObj._s and w._s.fontObj._s.font)
		if f then return f[1], f[2] end
		return "Outfit-Regular.ttf", ({ GameFontNormalSmall = 10, GameFontHighlightSmall = 10, GameFontNormalLarge = 16, ChatFontNormal = 14 })[w._s.fontObject or ""] or 12
	end
	UI_WIDTH, UI_HEIGHT = widthOf, heightOf
end
"""

WALK = r"""
return function(rootsCode)
	local out, seq = {}, 0
	local STRATA = { BACKGROUND = 1, LOW = 2, MEDIUM = 3, HIGH = 4, DIALOG = 5, FULLSCREEN = 6, FULLSCREEN_DIALOG = 7, TOOLTIP = 8 }
	local LAYER = { BACKGROUND = 1, BORDER = 2, ARTWORK = 3, OVERLAY = 4, HIGHLIGHT = 5 }
	local function rect(w)
		local l, b, width, h = w:GetRect()
		if not l then return nil end
		return l, b, width, h
	end
	local function walk(w, strata, level, alpha, clip)
		if not w.shown then return end
		local s = w._s
		local kind = w.kind
		seq = seq + 1
		if kind == "Texture" or kind == "FontString" then
			local l, b, width, h = rect(w)
			if not l then return end
			local e = { kind = kind, l = l, b = b, w = width, h = h, strata = strata, level = level, layer = LAYER[s.layer or (kind == "FontString" and "OVERLAY" or "ARTWORK")] or 3,
				sub = s.sub or 0, seq = seq, clip = clip, parent = alpha }
			if kind == "Texture" then
				if s.colorTex then
					e.r, e.g, e.bl, e.a = s.colorTex[1], s.colorTex[2], s.colorTex[3], (s.colorTex[4] or 1) * (s.alpha or 1)
				else
					local v = s.vertex or { 1, 1, 1, 1 }
					e.texture, e.r, e.g, e.bl = s.texture, v[1], v[2], v[3]
					-- in the client the alpha of SetVertexColor and SetAlpha are one value
					e.a = s.alpha or v[4] or 1
					e.slice = s.slice and s.slice[1]
					if s.texCoord then e.u1, e.u2, e.v1, e.v2 = s.texCoord[1], s.texCoord[2], s.texCoord[3], s.texCoord[4] end
					e.add = s.blend == "ADD"
					e.grey = s.desaturated == true
				end
				e.rot = s.rotation
			else
				e.text = w:GetText()
				e.font, e.size = UI_FONT(w)
				local c = s.textColor or { 1, 1, 1, 1 }
				e.r, e.g, e.bl, e.a = c[1], c[2], c[3], (c[4] or 1) * (s.alpha or 1)
				e.justify, e.valign, e.nowrap = s.justifyH, s.justifyV, s.wrap == false
				e.bounded = s.w ~= nil and s.w > 0 or ANCHORED_SIZE(w, "w") ~= nil
			end
			out[#out + 1] = e
			return
		end
		strata = s.strata and (STRATA[s.strata] or 3) or strata
		level = s.level or level + 1
		alpha = alpha * (s.alpha or 1)
		if kind == "EditBox" then
			local l, b, width, h = rect(w)
			local path, size = UI_FONT(w)
			local c, ins = s.textColor or { 1, 1, 1, 1 }, s.insets or { 0, 0 }
			if l and w:GetText() ~= "" then
				seq = seq + 1
				out[#out + 1] = { kind = "FontString", l = l + ins[1], b = b, w = width - ins[1] - ins[2], h = h, strata = strata, level = level, layer = 4, sub = 1, seq = seq, clip = clip,
					parent = alpha, text = w:GetText(), font = path, size = size, r = c[1], g = c[2], bl = c[3], a = 1, justify = "LEFT", valign = s.multi and "TOP" or "MIDDLE",
					nowrap = not s.multi, bounded = true }
			end
		end
		if kind == "ScrollingMessageFrame" and s.messages then
			-- the last messages, from the bottom up, each on the lines it needs
			local l, b, width, h = rect(w)
			local path, size = UI_FONT(w)
			local c, y = s.textColor or { 1, 1, 1, 1 }, b or 0
			for i = #s.messages, 1, -1 do
				local tall = UI_HEIGHT(s.messages[i], path, size, width)
				if not l or y + tall > b + h then break end
				seq = seq + 1
				out[#out + 1] = { kind = "FontString", l = l, b = y, w = width, h = tall, strata = strata, level = level, layer = 4, sub = 1, seq = seq, parent = alpha,
					text = s.messages[i], font = path, size = size, r = c[1], g = c[2], bl = c[3], a = 1, justify = "LEFT", valign = "TOP", bounded = true }
				y = y + tall
			end
		end
		if kind == "ScrollFrame" then
			local l, b, width, h = rect(w)
			if l then clip = { l, b, l + width, b + h } end
		end
		for _, c in ipairs(w.children) do walk(c, strata, level, alpha, clip) end
	end
	local roots = { rootsCode() }
	for _, root in ipairs(roots) do walk(root, 3, 1, 1, nil) end
	table.sort(out, function(a, b)
		if a.strata ~= b.strata then return a.strata < b.strata end
		if a.level ~= b.level then return a.level < b.level end
		if a.layer ~= b.layer then return a.layer < b.layer end
		if (a.kind == "FontString") ~= (b.kind == "FontString") then return b.kind == "FontString" end
		if a.sub ~= b.sub then return a.sub < b.sub end
		return a.seq < b.seq
	end)
	return out
end
"""


class Client:
    """The addon loaded in the mock client, in one language. `theme`, `vision` and `scale` are settings like the player's."""

    def __init__(self, lang="en", width=1200, height=800):
        sys.path.insert(0, os.path.join(ROOT, "Tests"))
        argv, sys.argv = sys.argv, [sys.argv[0]]
        import harness
        sys.argv = argv
        self.lang, self.width, self.height = lang, width, height
        self.lua, self.ns = harness.load_addon(packs="lazy", with_example=False)
        self.tmp = tempfile.mkdtemp(prefix="au-ui-")
        atexit.register(shutil.rmtree, self.tmp, True)   # the PNG copies of the textures the pages read
        L = self.lua
        L.execute("SCREEN_W, SCREEN_H = %d, %d; UIParent._s.w, UIParent._s.h = %d, %d; NS = AzerothUnspoken" % (width, height, width, height))
        L.execute(HOOKS)(self._width, self._height)
        # the widgets' own measures, with the fonts of the addon
        L.execute("""
local meta = getmetatable(UIParent)
local base = meta.__index
meta.__index = function(t, k)
	if k == "GetStringWidth" then return function(w) return UI_WIDTH(w._s.text or "", UI_FONT(w)) end end
	if k == "GetStringHeight" then return function(w)
		local path, size = UI_FONT(w)
		local width = w._s.wrap ~= false and (w._s.w and w._s.w > 0 and w._s.w or ANCHORED_SIZE(w, "w")) or 0
		return UI_HEIGHT(w._s.text or "", path, size, width)
	end end
	return base(t, k)
end""")
        self.walk = L.execute(WALK)
        L.execute('NS.db.locale = "%s"; NS.Packs:OnLanguageChanged(); NS.db.ui.animations = false; NS.Narrator:Clear()' % lang)

    def _width(self, text, path, size):
        return max((width_of(x, path, size) for x in text.replace("|n", "\n").split("\n")), default=0)

    def _height(self, text, path, size, width):
        if text == "":
            return 0
        return len(lines_of(text, path, size, width or None)) * size * LINE

    def run(self, code):
        """Lua that puts the addon in the state to draw; `NS` is the addon."""
        return self.lua.execute(code)

    def look(self, theme="nebula", vision="normal", scale=1):
        self.run('NS.db.ui.theme, NS.db.ui.vision = "%s", "%s"; NS.Theme.Load()' % (theme, vision))
        self.scale = scale

    def elements(self, roots):
        return list(self.walk(self.lua.eval("function() return %s end" % roots)).values())

    def body(self, roots):
        """The HTML of the frames `roots` (a Lua expression) and everything on them."""
        out = []
        for e in self.elements(roots):
            alpha = (1 if e.a is None else e.a) * e.parent
            if alpha <= 0.004 or e.w <= 0 or e.h <= 0:
                continue
            rgb = "%d,%d,%d" % tuple(round(255 * (c or 0)) for c in (e.r, e.g, e.bl))
            box = "left:%.2fpx;top:%.2fpx;width:%.2fpx;height:%.2fpx;" % (e.l, self.height - e.b - e.h, e.w, e.h)
            if e.clip:
                cl, cb, cr, ct = (e.clip[i] for i in (1, 2, 3, 4))
                if e.l >= cr or e.l + e.w <= cl or e.b >= ct or e.b + e.h <= cb:
                    continue
                box += "clip-path:inset(%.1fpx %.1fpx %.1fpx %.1fpx);" % (max(e.b + e.h - ct, -60), max(e.l + e.w - cr, -60), max(cb - e.b, -60), max(cl - e.l, -60))
            if e.kind == "FontString":
                out.append(self._text(e, box, rgb, alpha))
                continue
            style = box + "background:rgba(%s,%.3f);" % (rgb, alpha)
            name = os.path.basename((e.texture or "").replace("\\", "/"))
            if name and name != "WHITE8X8":
                if not os.path.isfile(os.path.join(MEDIA, name)):
                    continue   # a texture of the game
                url = png_of(name, self.tmp)
                if name.startswith(("logo", "nebula")):
                    style = box + "background:url('%s') center/100%% 100%%;opacity:%.3f;" % (url, alpha)
                    if e.grey:
                        style += "filter:grayscale(1);"   # SetDesaturated: the client's grey
                elif e.slice:
                    style += "-webkit-mask-box-image:url('%s') %d fill/%dpx stretch;" % (url, e.slice, e.slice)
                else:
                    u1, u2, v1, v2 = e.u1 or 0, e.u2 if e.u2 is not None else 1, e.v1 or 0, e.v2 if e.v2 is not None else 1
                    du, dv = max(abs(u2 - u1), 1e-4), max(abs(v2 - v1), 1e-4)
                    sw, sh = e.w / du, e.h / dv
                    style += "-webkit-mask:url('%s') %.2fpx %.2fpx/%.2fpx %.2fpx no-repeat;" % (url, -min(u1, u2) * sw, -min(v1, v2) * sh, sw, sh)
                if e["add"]:
                    style += "mix-blend-mode:plus-lighter;"
            if e.rot:
                style += "transform:rotate(%.3frad);" % -e.rot
            out.append('<i style="%s"></i>' % style)
        return "\n".join(out)

    def _text(self, e, box, rgb, alpha):
        size, path = e.size, e.font
        if e.nowrap:
            lines = [cut(x, path, size, e.w + 0.5) if e.bounded else x for x in e.text.split("\n")]
        else:
            lines = lines_of(e.text, path, size, e.w + 0.5 if e.bounded else None)
        rows = []
        for line in lines:
            cells = []
            for kind, value, colour in runs(line):
                if kind == "text":
                    cells.append('<span%s>%s</span>' % (' style="color:%s"' % colour if colour else "", html.escape(value)))
                else:
                    cells.append(self._icon(value))
            rows.append("<div>%s</div>" % ("".join(cells) or "&nbsp;"))
        justify = {"LEFT": "left", "RIGHT": "right"}.get(e.justify or "CENTER", "center")
        valign = {"TOP": "flex-start", "BOTTOM": "flex-end"}.get(e.valign or "MIDDLE", "center")
        return ('<b style="%scolor:rgba(%s,%.3f);font:%.2fpx/%.3f \'%s\';text-align:%s;justify-content:%s">%s</b>'
                % (box, rgb, alpha, size, LINE, font_file(path)[:-4], justify, valign, "".join(rows)))

    def _icon(self, value):
        p = value.split(":")
        name, size = os.path.basename(p[0].replace("\\", "/")), float(p[1] or 12)
        tw, th, left, right, top = float(p[5]), float(p[6]), float(p[7]), float(p[8]), float(p[9])
        k = size / (right - left)
        rgb = ",".join(p[11:14]) if len(p) >= 14 else "255,255,255"
        return ('<span style="display:inline-block;width:%gpx;height:%gpx;vertical-align:-0.15em;background:rgb(%s);-webkit-mask:url(\'%s\') %.2fpx %.2fpx/%.2fpx %.2fpx no-repeat"></span>'
                % (size, size, rgb, png_of(name, self.tmp), -left * k, -top * k, tw * k, th * k))

    @staticmethod
    def css():
        faces = "".join("@font-face{font-family:'%s';src:url('%s')}" % (f[:-4], file_url(os.path.join(MEDIA, "Fonts", f)))
                        for f in sorted(os.listdir(os.path.join(MEDIA, "Fonts"))) if f.endswith(".ttf"))
        return faces + (".ui{position:relative;overflow:hidden}.ui>i,.ui>b{position:absolute;display:block;margin:0}"
                        ".ui>b{display:flex;flex-direction:column;font-weight:normal;white-space:pre;overflow:visible}")

    def page(self, roots, background="#05030A", under=""):
        return ('<!doctype html><html><head><meta charset="utf-8"><style>body{margin:0}%s</style></head><body><div class="ui" style="width:%dpx;height:%dpx;background:%s">%s%s</div></body></html>'
                % (self.css(), self.width, self.height, background, under, self.body(roots)))

    def overflow(self, roots):
        """The texts that end with dots on the page now: [(the text, the room it has)]."""
        return [(e.text, round(e.w)) for e in self.elements(roots)
                if e.kind == "FontString" and e.nowrap and e.bounded and e.text and width_of(e.text, e.font, e.size) > e.w + 0.5]


def main():
    import argparse
    a = argparse.ArgumentParser()
    a.add_argument("--lang", default="en")
    a.add_argument("--theme", default="nebula")
    a.add_argument("--vision", default="normal")
    a.add_argument("--open", default="NS.JournalFrame:Open()")
    a.add_argument("--roots", default="AzerothUnspokenWindow")
    a.add_argument("--out", default="page.html")
    o = a.parse_args()
    c = Client(o.lang)
    c.look(o.theme, o.vision)
    c.run(o.open)
    with open(o.out, "w", encoding="utf-8", newline="\n") as f:
        f.write(c.page(o.roots))
    print(o.out, c.overflow(o.roots))


if __name__ == "__main__":
    main()
