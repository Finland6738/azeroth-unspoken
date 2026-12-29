"""Generates the textures of AzerothUnspoken/Media/ (UI-ECO step UI-1, UI-AC1; docs/specs/ui-style.md section 9.2).

Adapted from Finland Dragon Credit Points and Azeroth Accord (tools/make_media.py of both), same owner, GPL-3.0.

Every shape is WHITE with an alpha channel: the addon tints it with the colour of a theme token (SetVertexColor), so no
file belongs to a theme. All files are 32-bit uncompressed TGA with power-of-two sizes.

  rr_fill_<r>       64x64    filled rounded rectangle, 9-slice (margin = radius): r = 4, 8, 12, 16, 18, 20, 28
  rr_ring_<r>       64x64    1 px ring of the same shape, 9-slice
  rr_ring2_4/16     64x64    2 px ring of the same shape, 9-slice (the focus of a field, a highlight)
  shadow            128x128  blurred rounded rectangle for the soft shadow under windows and cards, 9-slice
  glow_s, glow_l    128x128  blurred rounded rectangle for the neon / amber glow (ADD blend), 9-slice
  pill              64x32    pill (half-circle ends), 9-slice on the left and right
  pill_fill, pill_gloss, pill_rim   64x64   NOT drawn here: the glossy pill, copied byte for byte from Azeroth Accord, which
                             copied it from Azeroth Guild Finder (same owner, GPL-3.0); see COPIED and docs/third-party.md
  circle            64x64    filled circle
  circle_ring_32    64x64    ring of that circle, 1 point wide at 32 high: the two ends of a segmented button (Accord's)
  blob_radial       128x128  radial fall-off for generated covers and soft spots
  disc_256          256x256  filled circle, large: the emote wheel's disc and dead zone keep a sharp edge (ADR 0059)
  wedge_4..wedge_12 256x256  one slice of a wheel of 4 to 12, centred at the top: the slice under the mouse, turned to its place
  ring_256          256x256  2 px ring of the same circle: the edge of the emote wheel and of its dead zone
  logo_256, logo_64          the addon's own logo from assets/logo-icon.jpg, with a round mask (full colour, never tinted)
  nebula_dark_256, nebula_light_256   the NEBULA community logo with its word, from assets/nebula/nebula-logo-dark.png (Nebula,
                             the dark theme) and assets/nebula/nebula-logo-light.png (Aurora): the credits on Settings > Info.
                             Full colour, never tinted; the 512x492 art is centred on a transparent square (UI-ECO step UI-7)

Usage: python -X utf8 tools/make_media.py   (needs Pillow; rewrites the files; the committed result is what ships)
The list of files and their slice margins is mirrored in AzerothUnspoken/UI/Assets.lua, which
Tests/check_media.py compares with the folder.
"""
import os
import sys

from PIL import Image, ImageChops, ImageDraw, ImageFilter

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(ROOT, "AzerothUnspoken", "Media")
SS = 4   # supersampling
# The square of assets/logo-icon.jpg (left, top, right, bottom) that the logo textures show: the picture without its empty
# margin, wide enough that a round mask cuts nothing that matters.
LOGO_CROP = (67, 44, 927, 904)
# Files of Media/ this tool does not make (the glossy pill of Azeroth Guild Finder, through Azeroth Accord)
COPIED = ("pill_fill", "pill_gloss", "pill_rim")


def white(mask):
    img = Image.new("RGBA", mask.size, (255, 255, 255, 0))
    img.putalpha(mask)
    return img


def rounded(size, radius, inset=0.0, ring=0.0):
    w, h = size
    big = Image.new("L", (w * SS, h * SS), 0)
    d = ImageDraw.Draw(big)
    box = [inset * SS, inset * SS, (w - inset) * SS - 1, (h - inset) * SS - 1]
    d.rounded_rectangle(box, radius=radius * SS, fill=255)
    if ring:
        inner = Image.new("L", big.size, 0)
        di = ImageDraw.Draw(inner)
        k = ring * SS
        di.rounded_rectangle([box[0] + k, box[1] + k, box[2] - k, box[3] - k], radius=max(0, (radius - ring)) * SS, fill=255)
        big = ImageChops.subtract(big, inner)
    return big.resize(size, Image.LANCZOS)


def blurred(size, radius, inset, blur):
    mask = rounded(size, radius, inset)
    return mask.filter(ImageFilter.GaussianBlur(blur))


def circle(size):
    big = Image.new("L", (size * SS, size * SS), 0)
    ImageDraw.Draw(big).ellipse([0, 0, size * SS - 1, size * SS - 1], fill=255)
    return big.resize((size, size), Image.LANCZOS)


def wedge(n, size=256):
    """A slice of a circle cut in n, centred at the top, from the centre to the edge."""
    big = size * SS
    m = Image.new("L", (big, big), 0)
    ImageDraw.Draw(m).pieslice((0, 0, big - 1, big - 1), -90 - 180 / n, -90 + 180 / n, fill=255)
    return m.resize((size, size), Image.LANCZOS)


def radial(size):
    img = Image.new("L", (size, size), 0)
    c = (size - 1) / 2
    px = img.load()
    for y in range(size):
        for x in range(size):
            d = (((x - c) ** 2 + (y - c) ** 2) ** 0.5) / c
            v = max(0.0, 1.0 - d)
            px[x, y] = int(255 * v * v * (3 - 2 * v))   # smoothstep
    return img


def logo_round(size):
    """The addon's own logo drawn for small sizes (assets/logo-icon.jpg, no transparency) cut to a circle: the title bar and the credits show
    it round. Full colour, anti-aliased edge, never tinted."""
    logo = Image.open(os.path.join(ROOT, "assets", "logo-icon.jpg")).convert("RGBA")
    img = logo.crop(LOGO_CROP).resize((size, size), Image.LANCZOS)
    img.putalpha(circle(size))
    return img


def nebula_logo(variant, size=256):
    """The NEBULA community logo (assets/nebula/nebula-logo-<variant>.png, the owner's art cropped to its content box, 512x492 RGBA):
    centred on a transparent square, then scaled. Full colour, never tinted; the file is used with its owner's permission and is
    not covered by the code licence (docs/third-party.md)."""
    art = Image.open(os.path.join(ROOT, "assets", "nebula", f"nebula-logo-{variant}.png")).convert("RGBA")
    side = max(art.size)
    square = Image.new("RGBA", (side, side), (0, 0, 0, 0))
    square.paste(art, ((side - art.width) // 2, (side - art.height) // 2))
    return square.resize((size, size), Image.LANCZOS)


def save(img, name):
    path = os.path.join(OUT, name + ".tga")
    img.save(path, compression=None)   # uncompressed 32-bit
    return path


def main():
    os.makedirs(OUT, exist_ok=True)
    made = []
    for r in (4, 8, 12, 16, 18, 20, 28):
        made.append(save(white(rounded((64, 64), r)), f"rr_fill_{r}"))
        made.append(save(white(rounded((64, 64), r, ring=1.0)), f"rr_ring_{r}"))
    for r in (4, 16):
        made.append(save(white(rounded((64, 64), r, ring=2.0)), f"rr_ring2_{r}"))
    made.append(save(white(blurred((128, 128), 18, 40, 9)), "shadow"))
    made.append(save(white(blurred((128, 128), 14, 46, 5)), "glow_s"))
    made.append(save(white(blurred((128, 128), 20, 34, 12)), "glow_l"))
    made.append(save(white(rounded((64, 32), 16)), "pill"))
    made.append(save(white(circle(64)), "circle"))
    made.append(save(white(rounded((64, 64), 32, ring=2.0)), "circle_ring_32"))   # 1 point wide when it is drawn 32 high
    made.append(save(white(radial(128)), "blob_radial"))
    made.append(save(white(circle(256)), "disc_256"))
    for n in range(4, 13):
        made.append(save(white(wedge(n)), f"wedge_{n}"))
    made.append(save(white(rounded((256, 256), 128, ring=2.0)), "ring_256"))
    for size in (256, 64):
        made.append(save(logo_round(size), f"logo_{size}"))
    for variant in ("dark", "light"):
        made.append(save(nebula_logo(variant), f"nebula_{variant}_256"))
    total = 0
    for p in made:
        n = os.path.getsize(p)
        total += n
        print(f"{os.path.relpath(p, ROOT)}: {n} bytes")
    print(f"total {total} bytes")
    return 0


if __name__ == "__main__":
    sys.exit(main())
