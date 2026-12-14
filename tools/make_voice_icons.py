"""Builds AzerothUnspoken/Media/voices.tga: the filled icons of the narrator's voices, from Google's Material Symbols Rounded
(UI-AC1, docs/specs/ui-style.md section 9.3). UI-AC2 moves them into the atlas of every icon.

Adapted from Azeroth Accord (tools/make_icons.py), same owner, GPL-3.0 (ADR 0064).

Source: the official repository github.com/google/material-design-icons, Apache License 2.0, at the one commit named below. The
font and its list of code points are read from tools/.cache/material-symbols/<commit>/ (git-ignored, never shipped), or from the
folder given with --source; a file whose SHA-256 is not the recorded one is refused. Only the six glyphs are shipped.

Output (both committed):
  AzerothUnspoken/Media/voices.tga            256x128, 32-bit uncompressed TGA, 48 px cells, 5 per row, in the order of VOICES;
                                              white glyphs, tinted by the theme. The licence text is voices-LICENSE.txt
  docs/design/mockups/voices.png              the same picture for the mockups (a CSS mask)

Rendering: filled, weight 400, grade 0, optical size 24, drawn at 8x and reduced.
Usage: python -I -X utf8 tools/make_voice_icons.py [--source FOLDER]   (needs Pillow; no network)
"""
import hashlib
import os
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
MEDIA = os.path.join(ROOT, "AzerothUnspoken", "Media")
COMMIT = "10ecc14790612ca8fd164e3f4ffe9c16fc50d5b7"   # google/material-design-icons, 2026-10-23
FONT = "MaterialSymbolsRounded[FILL,GRAD,opsz,wght].ttf"
CODEPOINTS = "MaterialSymbolsRounded[FILL,GRAD,opsz,wght].codepoints"
SHA256 = {
    FONT: "7e74e36533ccee12c2b81e75bfcf3ccf123d3bb7e7e46d65d94445f23db0c97c",
    CODEPOINTS: "a7404d9e5a1b63f496cf05ace45d386075886b5a7f123fba9f29527cb6006fde",
    "LICENSE": "58d1e17ffe5109a7ae296caafcadfdbe6a7d176f0bc4ab01e12a689b0499d8bd",
}
# voice -> glyph, in the order of the cells; mirrored in UI/Assets.lua (Assets.voices), compared by Tests/check_media.py
VOICES = [("narrator", "menu_book"), ("inner", "visibility"), ("character", "person"), ("npc", "forum"),
          ("bard", "music_note"), ("romance", "favorite")]
CELL, WIDTH, HEIGHT, SUPERSAMPLE = 48, 256, 128, 8


def source(folder, name):
    path = os.path.join(folder, name)
    if not os.path.isfile(path):
        raise SystemExit(f"{name} is missing in the source folder: take it from google/material-design-icons at {COMMIT}")
    with open(path, "rb") as f:
        data = f.read()
    if hashlib.sha256(data).hexdigest() != SHA256[name]:
        raise SystemExit(f"{name}: the SHA-256 is not the recorded one")
    return data


def main():
    from PIL import Image, ImageDraw, ImageFont

    argv = sys.argv[1:]
    folder = argv[argv.index("--source") + 1] if "--source" in argv else \
        os.path.join(ROOT, "tools", ".cache", "material-symbols", COMMIT)
    source(folder, FONT)
    points = {n: int(c, 16) for n, c in (l.split() for l in source(folder, CODEPOINTS).decode("utf-8").splitlines() if l.strip())}
    licence = source(folder, "LICENSE").decode("utf-8").replace("\r\n", "\n")
    side = CELL * SUPERSAMPLE
    font = ImageFont.truetype(os.path.join(folder, FONT), side)
    axes = {b"Fill": 1, b"Grade": 0, b"Optical Size": 24, b"Weight": 400}
    font.set_variation_by_axes([axes[a["name"]] for a in font.get_variation_axes()])
    sheet = Image.new("L", (WIDTH, HEIGHT), 0)
    for i, (_, glyph) in enumerate(VOICES):
        mask = Image.new("L", (side, side), 0)
        ImageDraw.Draw(mask).text((0, side), chr(points[glyph]), font=font, fill=255, anchor="ls")
        mask = mask.point(lambda v: 255 if v > 64 else 0)   # no seam where two contours of the font meet
        per = WIDTH // CELL
        sheet.paste(mask.resize((CELL, CELL), Image.LANCZOS), ((i % per) * CELL, (i // per) * CELL))
    picture = Image.new("RGBA", sheet.size, (255, 255, 255, 0))
    picture.putalpha(sheet)
    picture.save(os.path.join(MEDIA, "voices.tga"), compression=None)
    picture.save(os.path.join(ROOT, "docs", "design", "mockups", "voices.png"), optimize=True)
    with open(os.path.join(MEDIA, "voices-LICENSE.txt"), "w", encoding="utf-8", newline="\n") as f:
        f.write(licence)
    print(f"voices.tga: {len(VOICES)} filled glyphs")
    return 0


if __name__ == "__main__":
    sys.exit(main())
