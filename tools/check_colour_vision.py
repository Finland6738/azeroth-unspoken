"""Colour-vision check of the theme overrides (docs/specs/ui-style.md section 8). No network, standard library only.

Adapted from Azeroth Accord (tools/check_colour_vision.py), same owner, GPL-3.0 (ADR 0064): only the three states exist here.

The setting "Colour vision" (Settings > Appearance) replaces the tokens that carry a meaning (ok, warn, err), in every
theme, with colours that stay apart for a red-green (deuteranopia, protanopia) or a blue-yellow (tritanopia) deficiency.
This tool reads the overrides from AzerothUnspoken/UI/Theme.lua (the visionSet lines of Theme.vision), simulates the
deficiency with the matrices of Machado, Oliveira and Fernandes (2009, severity 1, in linear RGB) and checks that the
three states stay apart: the smallest CIEDE2000 difference between two of them, seen with normal vision and with each
simulated deficiency of the mode, is at least MIN_DE.

The WCAG contrast of the same colours on the theme's surfaces is checked by Tests/TestTheme.lua.

  python -I -X utf8 tools/check_colour_vision.py            prints every smallest difference; exit 1 on a problem
  python -I -X utf8 tools/check_colour_vision.py --voices   also prints the closest pair of voices (information only:
                                                            a voice is told by its icon and its name, not by its colour)

Also called by Tests/check_theme_colors.py.
"""
import math
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
THEME = os.path.join(ROOT, "AzerothUnspoken", "UI", "Theme.lua")

# Machado, Oliveira, Fernandes 2009, severity 1.0, applied to linear RGB.
MACHADO = {
    "protan": ((0.152286, 1.052583, -0.204868), (0.114503, 0.786281, 0.099216), (-0.003882, -0.048116, 1.051998)),
    "deutan": ((0.367322, 0.860646, -0.227968), (0.280085, 0.672501, 0.047413), (-0.011820, 0.042940, 0.968881)),
    "tritan": ((1.255528, -0.076749, -0.178779), (-0.078411, 0.930809, 0.147602), (0.004733, -0.691367, 1.687316)),
}
MODE_SIMS = {"rg": ("protan", "deutan"), "by": ("tritan",)}

MIN_DE = 10.0   # the smallest CIEDE2000 difference two states must keep: 10 reads as clearly different


def hex2rgb(h):
    h = h.lstrip("#")
    return tuple(int(h[i:i + 2], 16) / 255 for i in (0, 2, 4))


def lin(c):
    return c / 12.92 if c <= 0.04045 else ((c + 0.055) / 1.055) ** 2.4


def gam(c):
    c = max(0.0, min(1.0, c))
    return c * 12.92 if c <= 0.0031308 else 1.055 * c ** (1 / 2.4) - 0.055


def simulate(c, kind):
    if kind is None:
        return c
    m, v = MACHADO[kind], [lin(x) for x in c]
    return tuple(gam(sum(m[i][j] * v[j] for j in range(3))) for i in range(3))


def lab(c):
    r, g, b = (lin(v) for v in c)
    x = (0.4124 * r + 0.3576 * g + 0.1805 * b) / 0.95047
    y = 0.2126 * r + 0.7152 * g + 0.0722 * b
    z = (0.0193 * r + 0.1192 * g + 0.9505 * b) / 1.08883

    def f(t):
        return t ** (1 / 3) if t > 216 / 24389 else (24389 / 27 * t + 16) / 116
    fx, fy, fz = f(x), f(y), f(z)
    return 116 * fy - 16, 500 * (fx - fy), 200 * (fy - fz)


def de2000(c1, c2):
    """CIEDE2000 (Sharma, Wu, Dalal 2005) between two sRGB colours."""
    L1, a1, b1 = lab(c1)
    L2, a2, b2 = lab(c2)
    cb = (math.hypot(a1, b1) + math.hypot(a2, b2)) / 2
    g = 0.5 * (1 - math.sqrt(cb ** 7 / (cb ** 7 + 25 ** 7)))
    a1p, a2p = (1 + g) * a1, (1 + g) * a2
    c1p, c2p = math.hypot(a1p, b1), math.hypot(a2p, b2)
    h1p = math.degrees(math.atan2(b1, a1p)) % 360
    h2p = math.degrees(math.atan2(b2, a2p)) % 360
    dlp, dcp = L2 - L1, c2p - c1p
    if c1p * c2p == 0:
        dhp = 0.0
    elif abs(h2p - h1p) <= 180:
        dhp = h2p - h1p
    elif h2p - h1p > 180:
        dhp = h2p - h1p - 360
    else:
        dhp = h2p - h1p + 360
    dHp = 2 * math.sqrt(c1p * c2p) * math.sin(math.radians(dhp / 2))
    lbp, cbp = (L1 + L2) / 2, (c1p + c2p) / 2
    if c1p * c2p == 0:
        hbp = h1p + h2p
    elif abs(h1p - h2p) <= 180:
        hbp = (h1p + h2p) / 2
    elif h1p + h2p < 360:
        hbp = (h1p + h2p + 360) / 2
    else:
        hbp = (h1p + h2p - 360) / 2
    t = (1 - 0.17 * math.cos(math.radians(hbp - 30)) + 0.24 * math.cos(math.radians(2 * hbp))
         + 0.32 * math.cos(math.radians(3 * hbp + 6)) - 0.20 * math.cos(math.radians(4 * hbp - 63)))
    dth = 30 * math.exp(-(((hbp - 275) / 25) ** 2))
    rc = 2 * math.sqrt(cbp ** 7 / (cbp ** 7 + 25 ** 7))
    sl = 1 + 0.015 * (lbp - 50) ** 2 / math.sqrt(20 + (lbp - 50) ** 2)
    sc = 1 + 0.045 * cbp
    sh = 1 + 0.015 * cbp * t
    rt = -math.sin(math.radians(2 * dth)) * rc
    return math.sqrt((dlp / sl) ** 2 + (dcp / sc) ** 2 + (dHp / sh) ** 2 + rt * (dcp / sc) * (dHp / sh))


def min_de(colours, mode):
    """The smallest difference between two of `colours`, seen with normal vision and with each deficiency of `mode`."""
    worst = math.inf
    for kind in (None,) + MODE_SIMS[mode]:
        seen = [simulate(c, kind) for c in colours]
        for i in range(len(seen)):
            for j in range(i + 1, len(seen)):
                worst = min(worst, de2000(seen[i], seen[j]))
    return worst


HEX = r'"(#[0-9A-Fa-f]{6})"'


def read_overrides(text):
    """{(theme, mode): [ok, warn, err]} from Theme.lua's Theme.vision."""
    block = re.search(r"\nTheme\.vision = \{(.*?)\n\}", text, re.S)
    if not block:
        raise ValueError("Theme.vision not found in Theme.lua")
    out, theme = {}, None
    for line in block.group(1).splitlines():
        m = re.match(r"\s*(\w+) = \{\s*$", line)
        if m:
            theme = m.group(1)
            continue
        m = re.match(r"\s*(rg|by) = visionSet\((.*)\),\s*$", line)
        if not m:
            continue
        colours = re.findall(HEX, m.group(2))
        if len(colours) != 3:
            raise ValueError(f"{theme}/{m.group(1)}: {len(colours)} colours, expected 3")
        out[(theme, m.group(1))] = colours
    return out


def results(overrides):
    """[(theme, mode, smallest difference)] for every override."""
    return [(theme, mode, min_de([hex2rgb(c) for c in colours], mode)) for (theme, mode), colours in sorted(overrides.items())]


def voices(text):
    """[(theme, deficiency, difference, voice, voice)]: the closest pair of voices of every theme, as each eye sees it."""
    rows = []
    for theme, block in re.findall(r"\n\t(\w+) = \{\n\t\tname = (.*?)\n\t\},", text, re.S):
        found = {v: hex2rgb(c) for v, c in re.findall(r'\["voice-(\w+)"\] = hex\(' + HEX + r'\)', block)}
        names = sorted(found)
        for kind in (None, "protan", "deutan", "tritan"):
            pairs = [(de2000(simulate(found[a], kind), simulate(found[b], kind)), a, b)
                     for i, a in enumerate(names) for b in names[i + 1:]]
            if pairs:
                rows.append((theme, kind or "normal") + min(pairs))
    return rows


def check(problems, text=None):
    """Adds a line to `problems` for every mode whose states are not far enough apart (Tests/check_theme_colors.py)."""
    try:
        if text is None:
            with open(THEME, encoding="utf-8") as f:
                text = f.read()
        overrides = read_overrides(text)
    except (OSError, ValueError) as e:
        problems.append(f"colour vision: {e}")
        return
    if len(overrides) != 6:
        problems.append(f"colour vision: {len(overrides)} theme/mode sets in Theme.vision, expected 6 (3 themes x 2 modes)")
    for theme, mode, de in results(overrides):
        if de < MIN_DE:
            problems.append(f"colour vision: the states of {theme}/{mode} are only {de:.1f} apart (minimum {MIN_DE})")
    # a self-test of the simulation: pure red and green collapse for a deutan, stay apart for a tritan
    rg = de2000(simulate((1, 0, 0), "deutan"), simulate((0, 0.5, 0), "deutan"))
    if not (de2000((1, 0, 0), (0, 0.5, 0)) > 40 and rg < de2000(simulate((1, 0, 0), "tritan"), simulate((0, 0.5, 0), "tritan"))):
        problems.append("colour vision: the simulation self-test failed")


def main():
    with open(THEME, encoding="utf-8") as f:
        text = f.read()
    for theme, mode, de in results(read_overrides(text)):
        print(f"{theme:7} {mode}  ok, warn, err: smallest difference {de:5.1f}" + ("" if de >= MIN_DE else f"  <- below {MIN_DE}"))
    if "--voices" in sys.argv[1:]:
        for theme, kind, de, a, b in voices(text):
            print(f"{theme:7} {kind:6} closest voices {de:5.1f}  {a} / {b}")
    problems = []
    check(problems, text)
    for p in problems:
        print(p)
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main())
