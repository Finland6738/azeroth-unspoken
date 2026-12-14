"""Builds what the repository shows about the interface from the pictures of docs/specs/mockups/ (tools/make_mockups.py):

  * assets/README.md, the gallery: every case of the interface, with links to its other themes and to Italian;
  * assets/curseforge/: fourteen of them as PNG, in the order of a tour, and README.md with the titles and descriptions
    to paste on CurseForge (English and Italian);
  * assets/interface-tour.gif and assets/narrator-demo.gif, the animations of the READMEs and the wiki.

    .venv/Scripts/python -I -X utf8 tools/build_assets.py          (after tools/make_mockups.py)

Needs Pillow and lupa. No browser: the pictures are already made.
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
ASSETS = os.path.join(ROOT, "assets")
sys.path.insert(0, HERE)

from PIL import Image, ImageChops, ImageDraw, ImageFont  # noqa: E402

import make_mockups as mm  # noqa: E402


def picture(scene, theme, lang):
    return os.path.join(mm.OUT, mm.filename(scene, theme, lang))


FAR = 10   # a pixel whose colour moved more than this (of 255, on any channel) is given a colour of its own


def _cut(img, n):
    """The `n` colours (or fewer) a median cut finds in the picture."""
    q = img.quantize(colors=n, method=Image.Quantize.MEDIANCUT, dither=Image.Dither.NONE)
    flat = q.getpalette()
    return [tuple(flat[3 * i:3 * i + 3]) for _count, i in q.getcolors()]


def _mapped(img, colours):
    """The picture in these colours, each pixel the nearest one, no dithering."""
    palette = Image.new("P", (1, 1))
    palette.putpalette([v for c in colours + [colours[0]] * (256 - len(colours)) for v in c])
    return img.quantize(palette=palette, dither=Image.Dither.NONE)


def palettise(img, theme):
    """The picture in 256 colours that keep what covers few pixels. A median cut alone gives its colours to the large areas, so
    an accent, a badge or the logo turns grey: the theme's own colours go in first, then the picture's, and the room left goes
    to the pixels that are still far from their colour."""
    colours = list(dict.fromkeys(mm.M.rgba(v)[:3] for v in mm.M.THEMES[theme].values() if v.startswith("#")))
    colours = list(dict.fromkeys(colours + _cut(img, 144)))
    diff = ImageChops.difference(img, _mapped(img, colours).convert("RGB")).split()
    far = ImageChops.lighter(ImageChops.lighter(diff[0], diff[1]), diff[2]).point(lambda v: 255 if v > FAR else 0)
    data = img.tobytes()
    pixels = b"".join(data[3 * i:3 * i + 3] for i, moved in enumerate(far.tobytes()) if moved)
    if pixels and len(colours) < 256:
        colours += _cut(Image.frombytes("RGB", (len(pixels) // 3, 1), pixels), 256 - len(colours))
    return _mapped(img, colours[:256])


# ---------------------------------------------------------------------------------------------------------------
# the gallery: the scenes of make_mockups by group, each shown in its first theme
# ---------------------------------------------------------------------------------------------------------------
GROUPS = (
    ("Design system", ("design-system", "colour-vision")),
    ("Narrator box", ("narrator", "narrator-voices", "voice-", "narrator-", "text-large", "voice-marks", "bard")),
    ("Chat proposals and the Speak button", ("proposal", "speak-")),
    ("Journal and songbook", ("journal", "dialog", "export", "songbook")),
    ("Relationships and character soul", ("relationship", "soul")),
    ("Settings", ("settings-", "window-")),
    ("Consents", ("consent",)),
    ("First-run guide", ("wizard",)),
    ("NPC dialogue, romance and emote wheel", ("dialogue", "romance", "emote-wheel", "wheel-")),
    ("Chat commands and the client's own frames", ("chat-", "addons-list", "language-reload")),
)


def group_of(name):
    """The group of a scene: an exact name first, then the longest prefix."""
    best = None
    for title, keys in GROUPS:
        for k in keys:
            if name == k:
                return title
            if name.startswith(k) and (best is None or len(k) > best[0]):
                best = (len(k), title)
    if best is None:
        sys.exit(f"tools/build_assets.py: the scene {name} is in no group of the gallery")
    return best[1]


def rel(path):
    return os.path.relpath(path, ASSETS).replace("\\", "/")


def write_index():
    groups = {title: [] for title, _keys in GROUPS}
    for name, caption, _fn, _scenery in mm.SCENES:
        groups[group_of(name)].append((name, caption[0]))
    out = ["# Interface pictures\n",
           "One picture for every case of the Azeroth Unspoken interface, so you can see what the addon looks like before you "
           "install it. *Italiano: ogni immagine ha anche la versione italiana, al collegamento* it.\n",
           "These are **illustrative mockups, not in-game screenshots**: the windows are drawn by the addon's own code outside "
           "the game ([`tools/ui_render.py`](../tools/ui_render.py)), the lines are real lines of the phrase packs, the people "
           "are invented. The client's own chat frame and lists are plain grey stand-ins. No Blizzard art, icon, font or "
           "screenshot is used. The files are in [docs/specs/mockups](../docs/specs/mockups/README.md).\n",
           "Regenerate them after a change to the interface:\n",
           "```\n.venv/Scripts/python -I -X utf8 tools/make_mockups.py\n.venv/Scripts/python -I -X utf8 tools/build_assets.py\n```\n",
           "Animations: [the interface tour](interface-tour.gif) and [the narrator in action](narrator-demo.gif). For the "
           "CurseForge gallery: [curseforge/](curseforge/README.md).\n",
           "## Contents\n"]
    out += [f"- [{g}](#{''.join(c for c in g.lower().replace(' ', '-') if c.isalnum() or c == '-')}) ({len(v)})"
            for g, v in groups.items()]
    out.append("")
    for title, items in groups.items():
        out.append(f"## {title}\n")
        out.append("| Picture | What it shows |\n|---|---|")
        for name, caption in items:
            looks = mm.looks(name)
            theme, vision = looks[0]
            first = rel(os.path.join(mm.OUT, mm.filename(name, theme, "en", vision)))
            others = []
            for t, v in looks:
                for lang in mm.LANGS:
                    if (t, v, lang) == (theme, vision, "en"):
                        continue
                    label = mm.M.THEME_NAMES[t] + (f" {v}" if v else "") + f" {lang}"
                    others.append(f"[{label}]({rel(os.path.join(mm.OUT, mm.filename(name, t, lang, v)))})")
            out.append(f'| <a href="{first}"><img src="{first}" width="320" alt="Illustrative mockup: {caption}"></a> | '
                       f"{caption}<br>{' · '.join(others)} |")
        out.append("")
    with open(os.path.join(ASSETS, "README.md"), "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(out))


# ---------------------------------------------------------------------------------------------------------------
# the CurseForge gallery: a few pictures in the order of a tour, each with a title and a description in English and
# Italian, ready to paste.
# (file name in assets/curseforge/, (scene, theme, language), title, description, Italian title, Italian description)
# ---------------------------------------------------------------------------------------------------------------
GALLERY = [
    ("01-a-narrator-only-you-see", ("narrator-context", "accord", "en"), "A narrator only you can see",
     "When something happens (a new zone, a fight, a level, dusk in a forest), a small box near the bottom of the "
     "screen shows a hand-written line that fits the moment. Only you see it: nothing goes to chat unless you choose. "
     "It works offline, with no AI.",
     "Un narratore che vedi solo tu",
     "Quando succede qualcosa (una nuova zona, un combattimento, un livello, il tramonto in un bosco), un riquadro "
     "in basso mostra una frase scritta a mano per quel momento. La vedi solo tu: in chat non va nulla, se non lo "
     "scegli tu. Funziona offline, senza IA."),
    ("02-four-voices", ("narrator-voices", "nebula", "en"), "Four voices",
     "The narrator, your character's inner voice, your character and the NPCs each have their own colour, and the "
     "inner voice has its own typeface: you can tell at a glance who is speaking.",
     "Quattro voci",
     "Il narratore, la voce interiore, il personaggio e gli NPC hanno ciascuno il proprio colore, e la voce interiore "
     "il proprio carattere: si capisce a colpo d'occhio chi sta parlando."),
    ("03-your-pace-your-style", ("settings-narrator", "accord", "en"), "Your pace, your style",
     "Intensity (0-100) sets how often the narrator speaks; the prose depth (Natural, Literary, Elevated) sets its "
     "tone. Here, Settings > Narrator. Silence is fine too: never a flood of messages.",
     "Il tuo ritmo, il tuo stile",
     "L'intensità (0-100) decide quanto spesso parla il narratore; la profondità (Naturale, Letteraria, Elevata) ne "
     "decide il tono. Qui, Impostazioni > Narratore. Anche il silenzio va bene: mai una pioggia di messaggi."),
    ("04-say-it-aloud-if-you-want", ("proposal", "nebula", "en"), "Say it aloud, if you want",
     "Choose the confirm mode and a line your character could say becomes a chat proposal: send it, edit it, ask for "
     "another or discard it. Nothing is sent without your click, unless you turn on automatic sending yourself.",
     "Dillo ad alta voce, se vuoi",
     "Con la modalità di conferma, una frase che il tuo personaggio potrebbe dire diventa una proposta per la chat: "
     "inviala, modificala, chiedine un'altra o scartala. Senza il tuo clic non parte nulla, a meno che tu non attivi "
     "l'invio automatico."),
    ("05-edit-before-you-send", ("proposal-editor", "aurora", "en"), "Edit before you send",
     "The editor opens on the proposed line: change a word, add a name, then send it to /say or /emote.",
     "Modifica prima di inviare",
     "L'editor si apre sulla frase proposta: cambia una parola, aggiungi un nome, poi inviala in /say o /emote."),
    ("06-songs-rhymes-and-verses", ("narrator-reading", "nebula", "en"), "Songs, rhymes and verses",
     "Some moments bring a longer piece, such as an innkeeper's rhyme, a road song or an old inscription, revealed "
     "line by line. The pieces you hear are kept in the journal's songbook.",
     "Canzoni, filastrocche e versi",
     "Alcuni momenti portano un brano più lungo, come la filastrocca di un locandiere, una canzone di strada o "
     "un'antica iscrizione, che appare riga dopo riga. I brani ascoltati restano nel canzoniere del diario."),
    ("07-npc-alive", ("dialogue", "nebula", "en"), "NPC Alive: ambient dialogues",
     "At a vendor, a flight master or a trainer, or with an innkeeper, a small window offers a short simulated "
     "conversation: a line from the NPC and up to three answers. It is clearly labelled, never goes to chat and "
     "changes nothing in the game.",
     "NPC Alive: dialoghi d'ambiente",
     "Da un mercante, un maestro di volo o un istruttore, o con un locandiere, una piccola finestra propone una breve "
     "conversazione simulata: una battuta dell'NPC e fino a tre risposte. È ben segnalata, non va mai in chat e non "
     "cambia nulla nel gioco."),
    ("08-a-journal-that-remembers", ("journal", "nebula", "en"), "A journal that remembers",
     "/au journal lists what your character has lived: first visits, returns, deaths, levels, letters from friends. "
     "Keep a memory, delete it, or export the journal as text. The narrator only recalls what really happened.",
     "Un diario che ricorda",
     "/au journal elenca ciò che il tuo personaggio ha vissuto: prime visite, ritorni, morti, livelli, lettere degli "
     "amici. Tieni un ricordo, cancellalo o esporta il diario come testo. Il narratore ricorda solo ciò che è "
     "successo davvero."),
    ("09-personal-stories", ("journal-stories", "accord", "en"), "Personal stories",
     "Story Arcs are small tellings that begin from real events: a fall and the return, a face you keep meeting, a "
     "foe that keeps bringing you down. They are not quests: no rewards, and you can pause or skip them at any time.",
     "Storie personali",
     "Le Story Arcs sono piccoli racconti che nascono da eventi veri: una caduta e il ritorno, un volto che continui a "
     "incontrare, un nemico che continua ad abbatterti. Non sono missioni: niente ricompense, e puoi sospenderle o "
     "saltarle quando vuoi."),
    ("10-relationships", ("relationship-npc", "accord", "en"), "Relationships",
     "The addon remembers how you stand with NPCs and with the players you choose: trust, respect, affection, a bond "
     "from Hated to Deep bond, the first meeting, favours and nicknames. Narration only: no NPC behaves differently "
     "in the game.",
     "Relazioni",
     "L'addon ricorda come stai con gli NPC e con i giocatori che scegli tu: fiducia, rispetto, affetto, un legame da "
     "Odiato a Legame profondo, il primo incontro, i favori e i soprannomi. Solo narrazione: nessun NPC si comporta "
     "diversamente nel gioco."),
    ("11-your-characters-soul", ("soul", "nebula", "en"), "Your character's soul",
     "Give your character a personality (idealist or cynical, curious, ambitious, with or without an inner voice), "
     "and the lines that fit come up more often. With Total RP 3 it can start from your profile.",
     "L'anima del personaggio",
     "Dai al tuo personaggio una personalità (idealista o cinico, curioso, ambizioso, con o senza voce interiore) e le "
     "frasi adatte arrivano più spesso. Con Total RP 3 può partire dal tuo profilo."),
    ("12-a-guided-first-launch", ("wizard-language", "aurora", "en"), "A guided first launch",
     "A short guide, which you can skip, sets language, experience, intensity, style, modules, chat and keys in "
     "seven steps (eight with Total RP 3), with a test line along the way.",
     "Una guida al primo avvio",
     "Una breve guida, che puoi saltare, imposta lingua, esperienza, intensità, stile, moduli, chat e tasti in sette "
     "passi (otto con Total RP 3), con una frase di prova lungo il percorso."),
    ("13-every-part-on-or-off", ("settings-modules", "aurora", "en"), "Every part on or off",
     "Each module has its own switch in Settings > Modules: personal lines, the world, NPC dialogues, memory, "
     "emotions, relationships, stories, chat proposals. Every option is also a slash command (/au help).",
     "Ogni parte, accesa o spenta",
     "Ogni modulo ha il suo interruttore in Impostazioni > Moduli: frasi personali, il mondo, dialoghi con gli "
     "NPC, memoria, emozioni, relazioni, storie, proposte per la chat. Ogni opzione è anche un comando (/au help)."),
    ("14-english-and-italian", ("proposal", "nebula", "it"), "In English and Italian",
     "Every line and the whole interface exist in English and in Italian. Here, the narrator box and a chat proposal "
     "in Italian.",
     "In inglese e in italiano",
     "Tutte le frasi e tutta l'interfaccia esistono in inglese e in italiano. Qui, il riquadro del narratore e una "
     "proposta per la chat in italiano."),
]
CURSEFORGE = os.path.join(ASSETS, "curseforge")
DESCRIPTION_MAX = 256   # CurseForge accepts at most 256 characters in the description of a gallery image
NOTE_EN = "Images: illustrative mockups built from the addon code, not in-game screenshots."
NOTE_IT = "Immagini: mockup illustrativi costruiti dal codice dell'addon, non screenshot del gioco."


def build_gallery():
    long_ = [(g[0], lang, len(d)) for g in GALLERY for lang, d in (("en", g[3]), ("it", g[5]))
             if len(d) > DESCRIPTION_MAX]
    if long_:
        sys.exit(f"gallery descriptions over {DESCRIPTION_MAX} characters (CurseForge's limit): {long_}")
    os.makedirs(CURSEFORGE, exist_ok=True)
    keep = set()
    for name, source, *_ in GALLERY:
        # 256 colours: a third of the size, and a flat interface loses nothing to see
        img = palettise(Image.open(picture(*source)).convert("RGB"), source[1])
        img.save(os.path.join(CURSEFORGE, name + ".png"), optimize=True)
        keep.add(name + ".png")
    for f in os.listdir(CURSEFORGE):
        if f.endswith(".png") and f not in keep:
            os.remove(os.path.join(CURSEFORGE, f))


# UI-ECO UI-7: the credits for the project description on CurseForge; owner rule 2026-11-24: Ko-fi is the only link
# (no NEBULA site, no GitHub pages). (The logo is the NEBULA community's, used with its
# owner's permission: docs/third-party.md). Paste the text of each fence; upload the two logos from assets/nebula/.
CREDITS_EN = ("Made by Finland, with thanks to the NEBULA community, whose look and logo the addon shares. "
              "The logo is used with its owner's permission and is not "
              "covered by the code licence. Licence: code GPL-3.0-or-later; phrases and narrative data all rights reserved; "
              "example pack MIT; documentation CC BY 4.0. Fan-made: not affiliated with or endorsed by Blizzard Entertainment. "
              "Optional support: https://ko-fi.com/finland6738")
CREDITS_IT = ("Di Finland, con un ringraziamento alla community NEBULA, di cui l'addon condivide lo stile e il logo. "
              "Il logo è usato con il permesso del suo proprietario e non è "
              "coperto dalla licenza del codice. Licenza: codice GPL-3.0 o successiva; frasi e dati narrativi tutti i diritti "
              "riservati; pacchetto di esempio MIT; documentazione CC BY 4.0. Opera di fan: non affiliata a Blizzard "
              "Entertainment né da essa approvata. "
              "Sostegno facoltativo: https://ko-fi.com/finland6738")
CREDITS_SECTION = [
    "## Credits\n",
    "The credits for the project description, with the NEBULA community logo (the dark art for a dark page, the light art for "
    "a light one). The logo files are in [assets/nebula](../nebula/); the logo is used with its owner's permission and is not "
    "covered by the code licence ([docs/third-party.md](../../docs/third-party.md)).\n",
    '<picture>\n  <source media="(prefers-color-scheme: dark)" srcset="../nebula/nebula-logo-dark.png">\n'
    '  <source media="(prefers-color-scheme: light)" srcset="../nebula/nebula-logo-light.png">\n'
    '  <img src="../nebula/nebula-logo-light.png" alt="NEBULA community logo" width="160">\n</picture>\n',
    "**Credits**\n", "```text\n" + CREDITS_EN + "\n```\n",
    "**Crediti**\n", "```text\n" + CREDITS_IT + "\n```\n",
]


def write_gallery_index():
    fence = lambda text: "```text\n" + text + "\n```\n"  # noqa: E731   GitHub shows a copy button on a fence
    out = ["# CurseForge gallery\n",
           "A short tour of Azeroth Unspoken for the project's gallery on CurseForge, in the order to upload it. For each "
           "image: the title and the description to paste, in English and in Italian (each description is at most "
           f"{DESCRIPTION_MAX} characters, CurseForge's limit: the build stops on a longer one). The images are the mockups of "
           "[the gallery](../README.md), saved as PNG; each still says it is a mockup.\n",
           "A line for the project description, so that nobody takes the gallery for screenshots:\n",
           fence(NOTE_EN), fence(NOTE_IT),
           "Regenerate with `.venv/Scripts/python -I -X utf8 tools/build_assets.py` (the texts are in its `GALLERY` "
           "list).\n"]
    for name, _src, title, desc, title_it, desc_it in GALLERY:
        out += [f"## {name}.png\n", f'<a href="{name}.png"><img src="{name}.png" width="480" alt="{title}"></a>\n',
                "**Title**\n", fence(title), f"**Description** ({len(desc)} characters)\n", fence(desc),
                "**Titolo**\n", fence(title_it), f"**Descrizione** ({len(desc_it)} caratteri)\n", fence(desc_it)]
    out += CREDITS_SECTION
    with open(os.path.join(CURSEFORGE, "README.md"), "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(out))


# ---------------------------------------------------------------------------------------------------------------
# the animations: one picture per frame under a bar with its caption
# (scene, theme, caption, seconds). The tour is the order of the wiki page "Interface tour".
# ---------------------------------------------------------------------------------------------------------------
TOUR = (
    ("narrator-voices", "nebula", "The narrator box: four voices, seen only by you", 3.5),
    ("proposal", "nebula", "A line proposed for chat: nothing is sent until you confirm", 3.5),
    ("proposal-editor", "aurora", "Edit opens the line in an editor before sending", 3.0),
    ("narrator-reading", "nebula", "A long private reading appears line by line", 3.5),
    ("narrator-history", "accord", "The history of recent lines", 3.0),
    ("bard", "nebula", "The Bard: a song you can share", 3.0),
    ("dialogue", "nebula", "Ambient dialogue with an NPC", 3.0),
    ("journal", "nebula", "Journal: memories, letters and griefs", 3.5),
    ("journal-stories", "accord", "Journal: stories, with the nemeses", 3.0),
    ("songbook", "aurora", "Journal: the songbook", 3.0),
    ("relationships", "accord", "Relationships: the list", 3.0),
    ("relationship-npc", "accord", "Relationships: an NPC beside the list", 3.5),
    ("soul", "nebula", "Character soul: personality and culture of origin", 3.5),
    ("settings-general", "nebula", "Settings", 3.0),
    ("settings-look", "accord", "Settings > Appearance: three themes and colour vision", 3.5),
    ("settings-info", "aurora", "Info: who made it, the NEBULA community", 3.0),
    ("romance", "nebula", "Active romance", 3.0),
    ("emote-wheel", "nebula", "The emote wheel", 3.0),
    ("wizard-chat", "accord", "First-run guide: what may reach chat", 3.0),
    ("consent", "nebula", "A consent: the whole warning, then Turn on", 3.0),
)
DEMO = (
    ("narrator-context", "accord", "Arriving in a forest at dusk", 3.6),
    ("voice-character", "nebula", "A battle begins", 2.8),
    ("voice-inner", "nebula", "An inner thought", 3.2),
    ("proposal", "nebula", "A line proposed for /say: nothing is sent yet", 3.0),
    ("proposal-editor", "nebula", "Edit: the line opens in the editor", 2.8),
    ("proposal-sent", "nebula", "Enter confirms: sent to /say", 3.6),
)
FRAME_W, FRAME_H, BAR = 960, 720, 40


def compose(i, count, scene, theme, caption):
    """Frame `i` of `count`: the picture under its bar."""
    img = Image.open(picture(scene, theme, "en")).convert("RGB")
    area = FRAME_H - BAR
    f = min(FRAME_W / img.width, area / img.height, 1.0)
    img = img.resize((round(img.width * f), round(img.height * f)), Image.Resampling.LANCZOS)
    out = Image.new("RGB", (FRAME_W, FRAME_H), (14, 11, 20))
    out.paste(img, ((FRAME_W - img.width) // 2, BAR + (area - img.height) // 2))
    d = ImageDraw.Draw(out)
    d.rectangle((0, 0, FRAME_W, BAR - 1), fill=(30, 22, 44))
    d.line((0, BAR - 1, FRAME_W, BAR - 1), fill=(180, 140, 255))
    d.text((14, BAR // 2), f"{i}/{count}  {caption}", font=ImageFont.load_default(size=19), fill=(255, 233, 168), anchor="lm")
    d.text((FRAME_W - 14, BAR // 2), "Illustrative mockup, not a game screenshot", font=ImageFont.load_default(size=14),
           fill=(200, 194, 208), anchor="rm")
    return out


def animation(name, frames):
    images, durations = [], []
    for i, (scene, theme, caption, seconds) in enumerate(frames, 1):
        # a palette per frame, no dithering: flat windows stay sharp and the file small
        images.append(palettise(compose(i, len(frames), scene, theme, caption), theme))
        durations.append(int(seconds * 1000))
    path = os.path.join(ASSETS, name)
    images[0].save(path, save_all=True, append_images=images[1:], duration=durations, loop=0, optimize=True, disposal=1)
    print(f"{name}: {len(images)} frames, {os.path.getsize(path) // 1024} KB")


def main():
    build_gallery()
    write_gallery_index()
    write_index()
    animation("interface-tour.gif", TOUR)
    animation("narrator-demo.gif", DEMO)


if __name__ == "__main__":
    main()
