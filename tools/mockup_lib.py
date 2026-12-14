"""Building blocks of the pictures of tools/make_mockups.py: the tokens of AzerothUnspoken/UI/Theme.lua, the fonts the addon
ships, and the interface texts read from the addon's own locale files. The windows themselves are not here: since UI-AC5 every
window in a picture is drawn by the addon's own Lua (tools/ui_render.py).

Adapted from the sister addon's tools/mockup_lib.py (same owner, GPL-3.0-or-later): pure string helpers, no browser, no network.

Rules of every picture:
- THEMES below must equal Theme.lua token by token, in the three themes, and VISION its Theme.vision (Tests/check_mockups.py proves it).
- Every visible text of the interface comes from the addon; sample data (names, memories) is invented.
- Original art only: the addon's own logo, icons and textures, the NEBULA community logo (used with its owner's permission).
  Never Blizzard art.
"""
import html
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
ADDON = os.path.join(ROOT, "AzerothUnspoken")

# ---- tokens: UI/Theme.lua Theme.TOKENS and Theme.themes, the same values ---------------------------------------------
TOKENS = ["bg", "surface-1", "surface-2", "surface-3", "raised", "border-subtle", "border", "border-strong",
          "outline", "control-active", "text-1", "text-2", "text-3", "on-accent", "accent", "accent-hover", "accent-text", "accent-2", "neon", "neon-core",
          "ok", "warn", "err", "highlight", "scrim", "grad-1", "grad-2", "grad-3", "grad-4",
          "secondary-container", "on-secondary-container", "inverse-surface", "inverse-on-surface", "on-error",
          "voice-narrator", "voice-inner", "voice-character", "voice-npc", "voice-bard", "voice-romance"]

THEMES = {
    "nebula": {
        "bg": "#0B0612", "surface-1": "#110A1A", "surface-2": "#170F22", "surface-3": "#1E142C", "raised": "#2A1D3B",
        "border-subtle": "rgba(243,238,247,0.08)", "border": "rgba(243,238,247,0.14)", "border-strong": "rgba(243,238,247,0.26)",
        "text-1": "#F3EEF7", "text-2": "#C3B8D1", "text-3": "#9A8FAB", "on-accent": "#1A0710",
        "accent": "#FC7E46", "accent-hover": "#FDA877", "accent-text": "#FC8C46", "accent-2": "#EE4662",
        "neon": "#C45BC4", "neon-core": "#9A2A9A", "ok": "#46C28F", "warn": "#F2B33D", "err": "#FF6369",
        "highlight": "rgba(255,255,255,0.06)", "scrim": "rgba(5,2,10,0.72)",
        "grad-1": "#FC8C46", "grad-2": "#EE4662", "grad-3": "#9A2A9A", "grad-4": "#702AA8",
        "outline": "#6D637D", "control-active": "#2EC4A6",
        "secondary-container": "#3B2A52", "on-secondary-container": "#EBDDF8", "inverse-surface": "#E9E2F0",
        "inverse-on-surface": "#251B30", "on-error": "#3D0509",
        "voice-narrator": "#C4B0FF", "voice-inner": "#7FD4FF", "voice-character": "#FFE08A", "voice-npc": "#5BBF66",
        "voice-bard": "#FF8FB8", "voice-romance": "#FF7F6E",
    },
    "aurora": {
        "bg": "#F5F8FA", "surface-1": "#FFFFFF", "surface-2": "#EAF0F4", "surface-3": "#E1E9EF", "raised": "#FFFFFF",
        "border-subtle": "rgba(11,27,43,0.07)", "border": "rgba(11,27,43,0.13)", "border-strong": "rgba(11,27,43,0.24)",
        "text-1": "#0B1B2B", "text-2": "#3C4E60", "text-3": "#526476", "on-accent": "#FFFFFF",
        "accent": "#0054B6", "accent-hover": "#003F8A", "accent-text": "#0054B6", "accent-2": "#00766C",
        "neon": "#008F84", "neon-core": "#009A9A", "ok": "#176A46", "warn": "#835300", "err": "#B02329",
        "highlight": "rgba(255,255,255,0.6)", "scrim": "rgba(11,27,43,0.45)",
        "grad-1": "#0054B6", "grad-2": "#007EA8", "grad-3": "#00A89A", "grad-4": "#70C446",
        "outline": "#748493", "control-active": "#00695F",
        "secondary-container": "#C8DAF0", "on-secondary-container": "#0A2A4F", "inverse-surface": "#24303D",
        "inverse-on-surface": "#EEF3F7", "on-error": "#FFFFFF",
        "voice-narrator": "#4B2BB3", "voice-inner": "#005F8F", "voice-character": "#935E00", "voice-npc": "#0E5A28",
        "voice-bard": "#9C1F5E", "voice-romance": "#A3301F",
    },
    "accord": {
        "bg": "#04171A", "surface-1": "#0A2327", "surface-2": "#102E31", "surface-3": "#16393B", "raised": "#1D4546",
        "border-subtle": "rgba(232,243,236,0.08)", "border": "rgba(232,243,236,0.14)", "border-strong": "rgba(232,243,236,0.26)",
        "text-1": "#E8F3EC", "text-2": "#BFD6CB", "text-3": "#8FB0A3", "on-accent": "#261C00",
        "accent": "#D9B54E", "accent-hover": "#E8CB72", "accent-text": "#D9B54E", "accent-2": "#4FBF8E",
        "neon": "#7DE8B5", "neon-core": "#3FB07F", "ok": "#5CCB8D", "warn": "#F2B33D", "err": "#FF877C",
        "highlight": "rgba(255,255,255,0.06)", "scrim": "rgba(1,10,12,0.72)",
        "grad-1": "#D9B54E", "grad-2": "#9FE3A8", "grad-3": "#4FBF8E", "grad-4": "#1F7A64",
        "outline": "#65867F", "control-active": "#3DD9BA",
        "secondary-container": "#3D4426", "on-secondary-container": "#F1E7BE", "inverse-surface": "#DDEBE3",
        "inverse-on-surface": "#10292A", "on-error": "#3D0702",
        "voice-narrator": "#C4B0FF", "voice-inner": "#7FD4FF", "voice-character": "#FFE08A", "voice-npc": "#5BBF66",
        "voice-bard": "#FF8FB8", "voice-romance": "#FF7F6E",
    },
}
# Theme.vision: theme -> mode -> (ok, warn, err)
VISION = {
    "nebula": {"rg": ("#268AF5", "#FBC837", "#CA765F"), "by": ("#19EBBF", "#FAA7DE", "#FE431E")},
    "aurora": {"rg": ("#065BB5", "#7D4D05", "#845144"), "by": ("#146350", "#9F0F80", "#B12307")},
    "accord": {"rg": ("#6DACFE", "#FBC837", "#DF9885"), "by": ("#19EBBF", "#F77FD9", "#FF8773")},
}
THEME_NAMES = {"nebula": "Nebula", "aurora": "Aurora", "accord": "Accord"}
DARK = {"nebula": True, "aurora": False, "accord": True}
VOICE_TOKENS = {"narrator": "voice-narrator", "inner": "voice-inner", "character": "voice-character", "npc": "voice-npc", "bard": "voice-bard", "romance": "voice-romance"}


def rgba(value):
    """A token value as (r, g, b, a), 0-255 and 0-1."""
    if value.startswith("#"):
        return int(value[1:3], 16), int(value[3:5], 16), int(value[5:7], 16), 1.0
    r, g, b, a = re.fullmatch(r"rgba\((\d+),(\d+),(\d+),([\d.]+)\)", value).groups()
    return int(r), int(g), int(b), float(a)


def _lum(c):
    def ch(v):
        v /= 255
        return v / 12.92 if v <= 0.03928 else ((v + 0.055) / 1.055) ** 2.4
    return 0.2126 * ch(c[0]) + 0.7152 * ch(c[1]) + 0.0722 * ch(c[2])


def contrast(a, b):
    """WCAG contrast of two opaque token values (the formula of Theme.Contrast)."""
    la, lb = _lum(rgba(a)), _lum(rgba(b))
    la, lb = max(la, lb), min(la, lb)
    return (la + 0.05) / (lb + 0.05)


# ---- fonts: UI/Theme.lua Theme.fontSpecs; the files are the ones of AzerothUnspoken/Media/Fonts ------------------------
FONT_FILES = [("AU Orbitron", "Orbitron-Bold.ttf", 700), ("AU Outfit", "Outfit-Regular.ttf", 400),
              ("AU Outfit", "Outfit-Medium.ttf", 500), ("AU Outfit", "Outfit-SemiBold.ttf", 600),
              ("AU Mono", "JetBrainsMono-Regular.ttf", 400), ("AU Mono", "JetBrainsMono-Medium.ttf", 500)]
FAMILY = {"display": "'AU Orbitron', 'Bahnschrift', sans-serif", "text": "'AU Outfit', 'Segoe UI', sans-serif",
          "mono": "'AU Mono', 'Cascadia Mono', Consolas, monospace",
          # the inner voice: the client's Arial Narrow (Fonts\\ARIALN.TTF, #186), not shipped by the addon
          "inner": "'Arial Narrow', 'Roboto Condensed', Arial, sans-serif"}
# id -> (family, weight, size)
FONTS = {"Display": ("display", 700, 22), "DisplaySmall": ("display", 700, 15), "TitleLarge": ("text", 600, 18),
         "H1": ("text", 600, 16),
         "H2": ("text", 600, 14), "BodyLarge": ("text", 400, 14), "Body": ("text", 400, 13), "BodyMedium": ("text", 500, 13), "Small": ("text", 400, 12),
         "Eyebrow": ("text", 500, 12), "Th": ("text", 600, 12), "Tab": ("text", 500, 14), "Button": ("text", 500, 13),
         "Mono": ("mono", 400, 13), "MonoMedium": ("mono", 500, 13), "MonoSmall": ("mono", 400, 12)}


sys.path.insert(0, HERE)
import languages  # noqa: E402

LANGS = {short: code for code, short in languages.codes().items()}
_TEXTS = {}


def _load(lang):
    from lupa import lua51
    lua = lua51.LuaRuntime(unpack_returned_tuples=True)
    capture = lua.eval("""function(src, name)
        local out = {}
        local NS = { RegisterLanguage = function(_, code, info) out[#out + 1] = { code = code, ui = info.ui or {} } end }
        AzerothUnspoken = NS
        assert(loadstring(src, name))("AzerothUnspoken", NS)
        AzerothUnspoken = nil
        return out
    end""")
    table = {}
    folder = languages.interface_dir(ROOT, LANGS[lang])
    for name in sorted(os.listdir(folder)):
        if languages.is_interface_file(name):
            src = open(os.path.join(folder, name), encoding="utf-8").read()
            regs = capture(src, "@" + name)
            for i in range(1, len(regs) + 1):
                if regs[i]["code"] == lang:
                    for k, v in regs[i]["ui"].items():
                        table[k] = v if isinstance(v, str) else [v[j] for j in range(1, len(v) + 1)]
    return table


def L(lang, key, *args):
    """NS:L(key, ...) in `lang` (en | it): the language's text, else the English one (Core/Bootstrap.lua). A missing key
    is an error here, never a silent fallback: a mockup cannot show a text the addon does not have."""
    for code in (lang, "en"):
        if code not in _TEXTS:
            _TEXTS[code] = _load(code)
    s = _TEXTS[lang].get(key, _TEXTS["en"].get(key))
    if s is None:
        raise KeyError(f"locale key {key!r} is not in the English interface (AzerothUnspoken/Data/enUS)")
    return s % args if args else s


def has_key(key):
    if "en" not in _TEXTS:
        _TEXTS["en"] = _load("en")
    return key in _TEXTS["en"]


# ---- text ----------------------------------------------------------------------------------------------------------
def esc(s):
    return html.escape(str(s), quote=False)


def wow(s):
    """A WoW string as HTML, read the way the client reads its escapes: |cffRRGGBB ... |r colours, || one bar, |n and \\n
    a new line. |c{token} ... |r is a word in a theme colour (W.Hex(token) in the code)."""
    out, depth = [], 0
    for tok in re.split(r"(\|\||\|c[fF]{2}[0-9a-fA-F]{6}|\|c\{[a-z0-9-]+\}|\|r|\|n)", str(s)):
        if tok == "||":
            out.append("|")
        elif tok == "|n":
            out.append("<br>")
        elif re.fullmatch(r"\|c[fF]{2}[0-9a-fA-F]{6}", tok):
            out.append(f'<span style="color:#{tok[4:]}">')
            depth += 1
        elif re.fullmatch(r"\|c\{[a-z0-9-]+\}", tok):
            out.append(f'<span style="color:var(--{tok[3:-1]})">')
            depth += 1
        elif tok == "|r":
            if depth:
                out.append("</span>")
                depth -= 1
        else:
            out.append(esc(tok).replace("\n", "<br>"))
    out.append("</span>" * depth)
    return "".join(out)


def style(**p):
    parts = []
    for k, v in p.items():
        if v is None:
            continue
        k = k.replace("_", "-")
        parts.append(f"{k}:{v}px" if isinstance(v, (int, float)) else f"{k}:{v}")
    return ";".join(parts)


def token_vars(theme):
    return "".join(f"--{k}:{v};" for k, v in THEMES[theme].items())


def vision_vars(theme, mode):
    """The states of a colour-vision mode, as a style to put on the element that has the theme ("" for normal)."""
    return "".join(f"--{k}:{v};" for k, v in zip(("ok", "warn", "err"), VISION[theme][mode])) if mode != "normal" else ""


def css():
    """The style of every page: the three themes (the stage picks one with data-theme), the fonts and the few classes of the
    HTML around the addon's frames."""
    faces = "\n".join(f"@font-face {{ font-family: '{fam}'; src: url('{file_url(os.path.join(ADDON, 'Media', 'Fonts', f))}'); font-weight: {w}; }}"
                      for fam, f, w in FONT_FILES)
    fonts = "\n".join(f".f-{fid} {{ font: {w} {size}px/1.25 {FAMILY[fam]}; }}" for fid, (fam, w, size) in FONTS.items())
    themes = "\n".join(f'[data-theme="{t}"] {{ {token_vars(t)} }}' for t in THEMES)
    return f"""{faces}
{themes}
* {{ box-sizing: border-box; margin: 0; padding: 0; }}
body {{ font: 400 13px/1.25 {FAMILY['text']}; }}
.stage {{ position: relative; overflow: hidden; color: var(--text-1); font: 400 13px/1.25 {FAMILY['text']}; }}
.stage > svg.scene {{ position: absolute; inset: 0; width: 100%; height: 100%; }}
.abs {{ position: absolute; }}
.fs {{ position: absolute; white-space: pre-wrap; overflow-wrap: break-word; }}
.fs.nowrap {{ white-space: pre; }}
{fonts}
.upper {{ text-transform: uppercase; }}
.swatch p {{ font: 400 9px/1.3 {FAMILY['mono']}; color: var(--text-2); }}
"""


def file_url(path):
    return "file:///" + os.path.abspath(path).replace("\\", "/").replace(" ", "%20") + ("/" if os.path.isdir(path) else "")


def text(s, font="Body", token="text-1", extra="", **pos):
    """A line of the picture's own HTML (a label beside the addon's frames) in a font role and a theme token."""
    klass = f"fs f-{font}" + ("" if "width" in pos else " nowrap")
    color = f"color:var(--{token});" if token else ""
    return f'<div class="{klass}" style="{color}{style(**pos)}{extra}">{wow(s)}</div>'
