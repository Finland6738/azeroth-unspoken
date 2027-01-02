# Third-party material and licences

Azeroth Unspoken has a mixed licence: the code is GPL-3.0-or-later, the phrases and narrative data are all rights reserved,
the example pack is MIT, the documents are CC BY 4.0 ([LICENSING.md](../LICENSING.md)). This page records where every
library, font and picture that ships in the addon folder comes from and under which licence. It is the single place to update when
one is added (UI-ECO step UI-1, [ADR 0058](adr/0058-nebula-ecosystem-look-and-credits.md)). The fonts and pictures are in
`AzerothUnspoken/Media/`; the table of them is `AzerothUnspoken/UI/Assets.lua`; `Tests/check_media.py` fails when a file is
missing from the table, when a path of the table has no file, or when a font family has no licence text.

## Libraries (`AzerothUnspoken/Libs/`)

The only third-party code. It is committed as it is at its tag, byte for byte, and never edited here
([ADR 0069](adr/0069-the-port-to-azeroth-lib-takes-jobs-and-store-only.md)). The table of `tools/fetch_libs.py` holds each file
with its SHA-256; the tool downloads it, and `--check` compares without a network. `Tests/check_package.py` fails when a file
is changed, missing or unlisted, or is not in the package.

| Library | Pinned tag | Source | Files shipped | Licence, as the library states it |
|---|---|---|---|---|
| **LibStub** | `Release-r1403` of Ace3 | <https://github.com/WoWUIDev/Ace3> | `LibStub/LibStub.lua` | public domain (its header). No other part of Ace3 is taken |
| **azeroth-lib** | `v1.0.0` | <https://github.com/Finland6738/azeroth-lib> | `AzerothLib/AzerothLib-Jobs-1.0/AzerothLib-Jobs-1.0.lua` (step U2), `AzerothLib/AzerothLib-Store-1.0/AzerothLib-Store-1.0.lua` (step U3) and `AzerothLib/LICENSE` | MIT, Copyright (c) 2026 Finland6738, `Libs/AzerothLib/LICENSE` |

## The kit (`vendor/AzerothKit/`, not shipped)

**azeroth-kit** (<https://github.com/Finland6738/azeroth-kit>, same owner, GPL-3.0) is named in `.pkgmeta` at `v1.1.0`. It is fetched by `tools/kit.py`, never committed, not loaded by the game and in no
package ([ADR 0071](adr/0071-the-kit-enters-fetched-beside-the-addon-not-loaded-not-shipped.md)). The one file of it that is committed is `tools/kit.py`, an exact copy. When the kit ships, its licence and those of its fonts and
icons ship with it ([the plan](roadmap-kit.md)).

## Fonts (`AzerothUnspoken/Media/Fonts/`)

The fonts are the same files that Finland Dragon Credit Points (FDCP), the sister addon, ships, under the same licences.

| Family | Files | Licence | Notes |
|---|---|---|---|
| **Outfit** (The Outfit Project Authors) | `Outfit-Regular.ttf`, `Outfit-Medium.ttf`, `Outfit-SemiBold.ttf` | SIL Open Font License 1.1, text in `Outfit-OFL.txt` | Static instances cut from the variable font and reduced to the Latin subset by `tools/make_fonts.py`. No Reserved Font Name. |
| **JetBrains Mono** (The JetBrains Mono Project Authors) | `JetBrainsMono-Regular.ttf`, `JetBrainsMono-Medium.ttf` | SIL Open Font License 1.1, text in `JetBrainsMono-OFL.txt` | Same treatment. No Reserved Font Name. |
| **Orbitron** (Matt McInerney, The League of Moveable Type) | `Orbitron-Bold.ttf` | SIL Open Font License 1.1, text in `Orbitron-OFL.txt` | Declares the Reserved Font Name "Orbitron", so the file ships **whole and unmodified**. Meant for the window title only, in capitals: it has no middle dot and no arrows. |

The OFL allows bundling the fonts in software under any licence provided the fonts are not sold on their own, the licence
text accompanies them and a modified version does not reuse a Reserved Font Name. The licence texts are copied as they
are (the copyright line of `Orbitron-OFL.txt` names its author's published contact address; `Tests/check_privacy.py` allows exactly that file and address). The logo font of the NEBULA community site (Atomed) has no licence that allows redistribution and is **not**
included. The addon falls back to the game's own fonts when a file cannot be loaded, and a setting will let the player
choose them (step UI-3). Nothing uses the fonts yet: the widgets that do arrive in steps UI-2 and UI-3.

## Icons (`Media/symbols.tga`)

Every icon of the interface, the voices of the narrator and the emote wheel included, comes from **Google's Material Symbols Rounded**
([google/material-design-icons](https://github.com/google/material-design-icons), commit `10ecc14790612ca8fd164e3f4ffe9c16fc50d5b7`, file
`variablefont/MaterialSymbolsRounded[FILL,GRAD,opsz,wght].ttf`), under the **Apache License 2.0**, whose text is in `Media/symbols-LICENSE.txt`
(owner's permission: 2026-11-24). `tools/make_icons.py` (adapted from Azeroth Accord's) downloads the font at that commit, checks its SHA-256 and draws
72 glyphs outlined and 28 filled, weight 400, grade 0, optical size 24, as white pictures of 48 px in one sheet; the theme tints them at run time. The font
itself is not shipped. The glyphs are not changed in any other way.

[docs/specs/ui-icons.md](specs/ui-icons.md) lists every icon and what it means here; the names and their order are in `UI/Assets.lua` and in the tool, and
`Tests/check_media.py` keeps them, the document and the code equal. The sheet drawn by hand (`icons.tga`, until 0.3.5) and the small sheet of the voices
(`voices.tga`) are gone.

## From Azeroth Accord (GPL-3.0, same owner)

Step UI-AC1 ([ADR 0064](adr/0064-the-interface-follows-azeroth-accord-material-3-rules-three-themes-colour-vision-one-main-window.md)) adapted these from Azeroth Accord
(`Finland6738/azeroth-accord`, commit `be42a07a`):

| Here | From Accord | What |
|---|---|---|
| `AzerothUnspoken/UI/Theme.lua` | `AzerothAccord/UI/Theme.lua` | the values of the three themes, the colour-vision palettes and cues, state opacities, shapes, type roles |
| `tools/check_colour_vision.py` | `tools/check_colour_vision.py` | the colour-vision check, for the three states |
| `Media/rr_*.tga` of radius 4, 16, 20 and 28, `rr_ring2_4.tga`, `rr_ring2_16.tga` | `tools/make_media.py` | drawn by this repository's `tools/make_media.py`, equal byte for byte to Accord's |
| `Media/pill_fill.tga`, `pill_gloss.tga`, `pill_rim.tga` | the same files | the glossy pill, **copied byte for byte**; Accord had copied them from **Azeroth Guild Finder** (same owner, GPL-3.0, made by its `tools/make_media.py`). Only `W.GlossButton` draws it, and no window uses that yet |

Step UI-AC2 took the widgets, from the same commit:

| Here | From Accord | What |
|---|---|---|
| `AzerothUnspoken/UI/Widgets.lua`, `UI/Widgets/Controls.lua`, `UI/Widgets/Fields.lua` | `AzerothAccord/UI/Widgets/Core.lua`, `Controls.lua` | state layers, buttons, chips, tabs, segmented button, switch, slider, dialog, snackbar, side sheet, skeleton, fields, menus, scroll bar |
| `UI/Widgets/Tooltip.lua`, `UI/Widgets/DataTable.lua`, `UI/Widgets/Gloss.lua` | `UI/Widgets/Tooltip.lua`, `DataTable.lua`, `Gloss.lua` | the tooltip, the table, the glossy pill |
| `UI/Motion.lua`, `UI/Theme.lua` (`Theme.Flat`, `Theme.Outline`) | the same files | animations that only draw the way to a state already set; flat boxes with edges of whole pixels |
| `tools/make_icons.py`, `docs/specs/ui-icons.md` | the same files | the atlas and its reference |

Two ideas come from **Azeroth Threatwarden** (`Finland6738/azeroth-threatwarden`, commit `55c272a`, same owner, GPL-3.0): the read-only area an export is copied from,
and a choice that is shown but cannot be taken, with its reason beside it.

## Textures (`Media/*.tga`)

The rounded rectangles and rings, the shadow, the two glows, the pill, the circle, the radial fall-off and the large disc
and ring of the emote wheel (`disc_256`, `ring_256`, `wedge_4` to `wedge_12`) are generated by
`tools/make_media.py` (white shapes that the theme tints at run time). Nothing in them comes from outside the repository;
they are covered by GPL-3.0-or-later like the tool that makes them.

## The addon's own logo (`Media/logo_256.tga`, `Media/logo_64.tga`)

Made by `tools/make_media.py` from `assets/logo-icon.jpg`, the addon's own logo drawn for small sizes (an open scroll with a green wisp rising
from it), supplied by the repository owner, cut to a circle with an anti-aliased edge. It is a picture of the project and
not part of the code: the GPL-3.0 of the code does not by itself grant a right to use the logo to present another project.

## The NEBULA community logo (`Media/nebula_dark_256.tga`, `Media/nebula_light_256.tga`)

The logo of the NEBULA community, in two variants supplied by the repository owner: the dark-theme art (an orange, pink and
purple swirl with white stars and the word NEBULA in white, shown with the Nebula and Accord themes) and the light-theme art (a blue and
green swirl with black stars and word, shown with the Aurora theme). The sources are `assets/nebula/nebula-logo-dark.png` and
`assets/nebula/nebula-logo-light.png` (the owner's 1024 by 1024 files, cropped to their content, 512 by 492); `tools/make_media.py`
centres each on a transparent square and scales it to 256 by 256. They are full colour and are never tinted. The Settings > Info
page shows the one of the active theme (`UI/SettingsFrame.lua`); the README, the wiki About page and the CurseForge text show both
with `prefers-color-scheme`.

**Licence.** The logo is used with its owner's permission. It is a picture of the NEBULA community, **not** part of the code:
the GPL-3.0-or-later of the code does not grant a right to use it, and it is covered by no licence of this repository. A
copy of the repository that is shared again must remove it or ask its owner. Everything else in this page is original or
under a licence that allows bundling.

## Mockups

The mockups of `docs/specs/mockups/`, and what `assets/` makes of them, are made by `tools/make_mockups.py` and
`tools/mockup_lib.py`, adapted from FDCP's tools of the same name (same owner, GPL-3.0-or-later). The windows in them are
drawn by the addon's own code (`tools/ui_render.py`), with the fonts and icons above and the addon's own logo and the
NEBULA community logo (under the terms just above); the landscapes are SVG drawings of `tools/scenery.py`. The pages that
compare the interface with its sister addons ([accord-comparison.md](specs/accord-comparison.md),
[mockups/README.md](specs/mockups/README.md)) link their pictures from their own repositories; none is copied here.

## Game art

No Blizzard artwork is copied into the repository: every shape and icon is drawn by the tools above, and the addon draws
no art from the game's own files. World of Warcraft, Azeroth and the names of the game are trademarks of Blizzard
Entertainment, Inc.; Azeroth Unspoken is an independent fan project, not affiliated with or endorsed by Blizzard.
