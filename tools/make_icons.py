"""Builds the icon atlas of AzerothUnspoken/Media/ from Google's Material Symbols Rounded (UI-AC2, docs/specs/ui-style.md
section 6.8; docs/specs/ui-icons.md says what each icon means).

Adapted from Azeroth Accord (tools/make_icons.py), same owner, GPL-3.0 (ADR 0064): no glyphs of our own, a smaller atlas, the
voices of the narrator, a PNG copy for the mockups.

Source: the official repository github.com/google/material-design-icons, Apache License 2.0, at the one commit named below
(COMMIT). The variable font, its list of code points and the licence text are read from tools/.cache/material-symbols/<commit>/
(git-ignored, never part of the addon) and downloaded there the first time; a file whose SHA-256 is not the recorded one is
refused. The font is not shipped: only the glyphs the addon uses, drawn into the atlas.

Output, all committed:
  AzerothUnspoken/Media/symbols.tga          512x512, 32-bit uncompressed TGA, 48 px cells, 10 per row; white glyphs on a
                                             transparent ground, tinted by the theme. The outlined cells first (FILL 0), then
                                             the filled ones (FILL 1) of the icons that show an active state
  AzerothUnspoken/Media/symbols-LICENSE.txt  the Apache 2.0 text of the source, which travels with the pictures
  docs/design/mockups/symbols.png            the same picture for the mockups (a CSS mask)

To add an icon: its Material Symbols name in GLYPHS (and in FILLED when it shows an active state), run the tool, mirror the
lists in UI/Assets.lua and add its row to docs/specs/ui-icons.md (both languages). Tests/check_media.py compares the lists; it
reads this file, so the top level needs nothing outside the standard library.

Rendering: weight 400, grade 0, optical size 24 (the size the addon shows them at), drawn at 8x and reduced.
Usage: python -I -X utf8 tools/make_icons.py   (needs Pillow; a network only for the first run)
"""
import hashlib
import os
import sys
import urllib.parse
import urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
MEDIA = os.path.join(ROOT, "AzerothUnspoken", "Media")
MOCKUP = os.path.join(ROOT, "docs", "design", "mockups", "symbols.png")
REPOSITORY = "google/material-design-icons"
COMMIT = "10ecc14790612ca8fd164e3f4ffe9c16fc50d5b7"   # 2026-10-23, the commit of Accord's atlas too
CACHE = os.path.join(ROOT, "tools", ".cache", "material-symbols", COMMIT)
FONT = "MaterialSymbolsRounded[FILL,GRAD,opsz,wght].ttf"
CODEPOINTS = "MaterialSymbolsRounded[FILL,GRAD,opsz,wght].codepoints"
# cache name -> (path in the repository, SHA-256)
SOURCES = {
    FONT: ("variablefont/" + FONT, "7e74e36533ccee12c2b81e75bfcf3ccf123d3bb7e7e46d65d94445f23db0c97c"),
    CODEPOINTS: ("variablefont/" + CODEPOINTS, "a7404d9e5a1b63f496cf05ace45d386075886b5a7f123fba9f29527cb6006fde"),
    "LICENSE": ("LICENSE", "58d1e17ffe5109a7ae296caafcadfdbe6a7d176f0bc4ab01e12a689b0499d8bd"),
}
CELL, ATLAS_WIDTH, ATLAS_HEIGHT, SUPERSAMPLE = 48, 512, 512, 8
PER_ROW, ROWS = ATLAS_WIDTH // CELL, ATLAS_HEIGHT // CELL
AXES = {b"Grade": 0, b"Optical Size": 24, b"Weight": 400}

# Material Symbols names, in the order of the cells (mirrored in UI/Assets.lua, Assets.glyphs).
GLYPHS = [
    # the marks of the controls
    "chevron_right", "check", "close", "south_east", "arrow_upward", "arrow_downward", "arrow_back", "add", "remove", "search",
    # states and results
    "info", "warning", "error", "check_circle", "help", "lock",
    # the destinations and their pages (ui-style section 7)
    "history_edu", "handshake", "psychology", "settings",
    "history", "location_on", "flag", "schedule", "auto_stories", "queue_music", "list", "person_search", "tune",
    "palette", "chat", "record_voice_over", "mood", "favorite", "extension", "privacy_tip", "school",
    # the actions
    "push_pin", "delete", "delete_sweep", "file_export", "edit", "person_add", "person_off", "restart_alt", "refresh",
    "keyboard", "content_copy", "share", "star",
    # the narrator and the Speak button
    "ink_pen", "pause", "play_arrow", "visibility_off", "menu_book", "visibility", "person", "forum", "music_note",
    # the emote wheel only (Emotes.ICONS)
    "waving_hand", "train", "swords", "shield", "skull", "crown", "notifications", "shopping_bag", "fiber_manual_record",
    # the cards of the Settings (UI-AC3)
    "format_size", "speed", "badge", "library_books",
]
# Also drawn filled: what marks an active state (the chosen tab or destination, the voice on screen, a favourite, a pinned memory).
FILLED = [
    "history_edu", "handshake", "psychology", "settings", "info",
    "history", "location_on", "flag", "schedule", "auto_stories", "queue_music", "list", "person_search", "tune",
    "palette", "chat", "record_voice_over", "mood", "favorite", "extension", "privacy_tip",
    "push_pin", "star",
    "menu_book", "visibility", "person", "forum", "music_note",
]


def cells():
    """[(glyph, filled)] in the order of the cells of the atlas."""
    return [(g, False) for g in GLYPHS] + [(g, True) for g in FILLED]


def sha256(data):
    return hashlib.sha256(data).hexdigest()


def fetch(name):
    """The bytes of a source file, from the cache or from the repository at COMMIT; the SHA-256 must be the recorded one."""
    path_in_repo, want = SOURCES[name]
    cached = os.path.join(CACHE, name)
    if os.path.isfile(cached):
        with open(cached, "rb") as f:
            data = f.read()
        if sha256(data) == want:
            return data
    url = f"https://raw.githubusercontent.com/{REPOSITORY}/{COMMIT}/{urllib.parse.quote(path_in_repo)}"
    print(f"downloading {url}")
    request = urllib.request.Request(url, headers={"User-Agent": "make-icons"})
    with urllib.request.urlopen(request, timeout=300) as response:
        data = response.read()
    if sha256(data) != want:
        raise SystemExit(f"{name}: SHA-256 {sha256(data)} is not the recorded one")
    os.makedirs(CACHE, exist_ok=True)
    with open(cached, "wb") as f:
        f.write(data)
    return data


def code_points(text):
    return {name: int(code, 16) for name, code in (line.split() for line in text.splitlines() if line.strip())}


def load_font(path, size, filled):
    from PIL import ImageFont

    font = ImageFont.truetype(path, size)
    wanted = dict(AXES)
    wanted[b"Fill"] = 1 if filled else 0
    names = [axis["name"] for axis in font.get_variation_axes()]
    unknown = [n for n in names if n not in wanted]
    if unknown:
        raise SystemExit(f"the font has axes the tool does not know: {unknown}")
    font.set_variation_by_axes([wanted[n] for n in names])
    return font


def build(font_path, points):
    from PIL import Image, ImageDraw

    todo = cells()
    if len(todo) > PER_ROW * ROWS:
        raise SystemExit(f"{len(todo)} cells do not fit a {ATLAS_WIDTH}x{ATLAS_HEIGHT} atlas of {CELL} px cells: "
                         "make it 1024 wide here and in UI/Assets.lua")
    missing = sorted({g for g, _ in todo if g not in points})
    if missing:
        raise SystemExit(f"names the font does not have: {missing}")
    side = CELL * SUPERSAMPLE
    fonts = {filled: load_font(font_path, side, filled) for filled in (False, True)}
    sheet = Image.new("L", (ATLAS_WIDTH, ATLAS_HEIGHT), 0)
    for i, (glyph, filled) in enumerate(todo):
        mask = Image.new("L", (side, side), 0)
        # the em square of the glyph fills the cell (the 24-unit grid of the symbols, with its own margin)
        ImageDraw.Draw(mask).text((0, side), chr(points[glyph]), font=fonts[filled], fill=255, anchor="ls")
        if not mask.getbbox():
            raise SystemExit(f"{glyph}: nothing was drawn")
        if filled:
            mask = mask.point(lambda v: 255 if v > 64 else 0)   # no seam where two contours of the font meet
        sheet.paste(mask.resize((CELL, CELL), Image.LANCZOS), ((i % PER_ROW) * CELL, (i // PER_ROW) * CELL))
    atlas = Image.new("RGBA", sheet.size, (255, 255, 255, 0))
    atlas.putalpha(sheet)
    return atlas


def main():
    for what, names in (("GLYPHS", GLYPHS), ("FILLED", FILLED)):
        if len(set(names)) != len(names):
            raise SystemExit(f"{what} has a name twice")
    unknown = [g for g in FILLED if g not in GLYPHS]
    if unknown:
        raise SystemExit(f"FILLED uses glyphs that are not in GLYPHS: {unknown}")
    fetch(FONT)
    points = code_points(fetch(CODEPOINTS).decode("utf-8"))
    licence = fetch("LICENSE").decode("utf-8").replace("\r\n", "\n")
    atlas = build(os.path.join(CACHE, FONT), points)
    atlas.save(os.path.join(MEDIA, "symbols.tga"), compression=None)
    atlas.save(MOCKUP, optimize=True)
    with open(os.path.join(MEDIA, "symbols-LICENSE.txt"), "w", encoding="utf-8", newline="\n") as f:
        f.write(licence)
    print(f"symbols.tga: {len(GLYPHS)} outlined and {len(FILLED)} filled glyphs, {len(cells())} of {PER_ROW * ROWS} cells")
    return 0


if __name__ == "__main__":
    sys.exit(main())
