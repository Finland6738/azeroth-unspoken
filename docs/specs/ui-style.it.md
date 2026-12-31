# Stile dell'interfaccia: il look NEBULA e l'interfaccia di Azeroth Accord in Azeroth Unspoken

> Versione italiana. Il gemello inglese è [ui-style.md](ui-style.md); quando differiscono, si correggono entrambi.
>
> Sezioni da 1 a 3: specifica del passo **UI-0** del piano UI-ECO. Decisione: [ADR 0058](../adr/0058-nebula-ecosystem-look-and-credits.md) (in inglese).
> Issue di tracciamento: [#284](https://github.com/Finland6738/azeroth-unspoken/issues/284). Passi: [ROADMAP.md](../../ROADMAP.md), sezione "UI-ECO".
>
> **Stato delle sezioni da 1 a 3: definitivo.** Tutti i passi di UI-ECO (da UI-0 a UI-8) sono uniti; la sezione 3 li elenca. Le anteprime di
> queste sezioni (il design system e ogni finestra in Nebula e Aurora, in inglese e in italiano, accanto all'addon
> gemello) sono in [mockups/](mockups/README.md). Nulla è ancora verificato nel client di gioco.
>
> **Dal 2026-12-08 l'interfaccia segue Azeroth Accord** ([ADR 0064](../adr/0064-the-interface-follows-azeroth-accord-material-3-rules-three-themes-colour-vision-one-main-window.md), in inglese;
> issue di tracciamento [#532](https://github.com/Finland6738/azeroth-unspoken/issues/532), sezione "UI-AC" della ROADMAP). Le sezioni da 4 a 11 sono la
> specifica del passo **UI-AC0**: le regole di Material 3, i tre temi, la visione dei colori, la mappa delle destinazioni, i widget e i media da aggiungere.
> Dove le sezioni da 4 a 11 e le sezioni da 1 a 3 dicono cose diverse, **valgono le sezioni da 4 a 11**; le sezioni da 1 a 3 descrivono il codice come
> l'ha lasciato UI-ECO, finché i passi da UI-AC1 a UI-AC5 non lo cambiano. **Stato delle sezioni da 4 a 11: UI-AC1 (il tema), UI-AC2 (i widget), UI-AC3 (la finestra
> principale), UI-AC4 (i popup) e UI-AC5 (immagini e testi) sono costruiti**; nulla è stato visto nel client (i passi sono nella sezione 10,
> le verifiche in [#566](https://github.com/Finland6738/azeroth-unspoken/issues/566)).

## 1. La fonte, e cos'è questo file

Il look di Azeroth Unspoken è il look di Finland Dragon Credit Points (FDCP), l'addon gemello della community NEBULA.
La specifica di FDCP è la fonte e **non si copia qui**:

- nel repository fratello, clonato accanto a questo: `../finland-dragon-credit-points/docs/specs/ui-style.md` (in italiano);
- su GitHub: [`docs/specs/ui-style.md` di FDCP](https://github.com/Finland6738/finland-dragon-credit-points/blob/main/docs/specs/ui-style.md), con la sua decisione nell'[ADR 0004](https://github.com/Finland6738/finland-dragon-credit-points/blob/main/docs/adr/0004-interface-style-of-the-community-site.md).

**Si legge prima la specifica di FDCP.** I suoi numeri di sezione sono scritti qui "FDCP §n". Tutto ciò che contiene vale per questo addon,
salvo dove questo file dice altro. Qui ci sono solo le **differenze**: dove Azeroth Unspoken (AU) fa un'altra cosa, e che cosa gli è proprio. Un passo che
cerca un token, un componente, la misura di una texture, una regola dei font o un verdetto di fattibilità li guarda in FDCP; un passo che vuole sapere
che cosa AU fa di diverso guarda qui.

Che cosa si prende senza cambiarlo:

| Da FDCP | Che cosa |
|---|---|
| §2 | i token (nomi e valori), forme, ombre, bagliori, durate, curve, spaziatura; le dimensioni del testo, con l'eccezione del §2.4 qui sotto |
| §3 | i componenti e come si costruiscono in gioco: texture bianche tinte a runtime, 9-slice, il registro del tema che ricolora senza `/reload`, tooltip proprio, lista di scelta propria (niente `UIDropDownMenu`) |
| §4 | i font e le loro licenze (Outfit, JetBrains Mono, Orbitron, SIL OFL 1.1) e il ripiego sui font del gioco, con l'impostazione *Font: Addon / Gioco* |
| §5 | i verdetti di fattibilità (niente sfocatura dello sfondo, niente spaziatura fra le lettere, niente curve a molla, gradienti a due colori) |
| §7 | le texture e le regole di prestazione: al massimo quattro regioni per card, righe da pool, nessun `OnUpdate` fisso, nessun frame protetto |

## 2. Differenze

### 2.1 Finestre separate, non una sola finestra a schede

> **Superata dall'ADR 0064** (sezione 7 più sotto): Diario, Relazioni, Anima, Impostazioni e Info diventano una sola finestra principale come
> quella di Azeroth Accord; il narratore e la sua cronologia restano separati, i popup restano popup. Questa sezione descrive il codice prima del passo UI-AC3; la sezione 7 è il codice di oggi.

FDCP ha una finestra principale con schede orizzontali (FDCP §6). AU **no**: tiene le sue finestre separate, perché il narratore deve restare
visibile accanto ad esse e ogni finestra si apre da sola, con un comando o un pulsante
([#181](https://github.com/Finland6738/azeroth-unspoken/issues/181)). Ogni finestra è costruita da `W.Window` (il nome resta) sul guscio di FDCP:
barra del titolo di 52 punti (il logo tondo di Azeroth Unspoken, `assets/logo-icon.jpg`, il nome della finestra in Orbitron, un sottotitolo mono, un chip di stato quando la finestra ne ha uno, il pulsante di chiusura), forma
della finestra a 12 con il suo anello e l'ombra, trascinabile, trattenuta nello schermo, Esc la chiude, la scala delle finestre di
[#182](https://github.com/Finland6738/azeroth-unspoken/issues/182). `Windows.lua` continua a impilarle, a portarle in primo piano e a spostare il narratore. Una finestra con
sezioni usa le Schede (FDCP §3) *dentro* di sé, mai per contenere altre finestre. La posizione si ricorda per personaggio.

### 2.2 Le finestre e i frame di AU, e i componenti che ognuno usa

I componenti sono quelli di FDCP §3 (i tipi di Button *primary*, *secondary*, *ghost* e *neon*, e i due in più di AU, *danger* e
*text*). "Guscio" è il guscio di finestra di FDCP del §2.1. I passi sono quelli della sezione "UI-ECO" del ROADMAP.

| Finestra o frame (nome globale) | Guscio | Componenti | Passo |
|---|---|---|---|
| Riquadro del narratore (`AzerothUnspokenNarrator`) | frame proprio, non il guscio | Panel (traslucido, §2.3), etichetta e barra d'accento della voce, pulsanti icona ghost, Chip (canale), barra della proposta con un pulsante primario e altri discreti, ThinBar (tempo) | UI-4 |
| Cronologia del narratore (`AzerothUnspokenNarratorHistory`) | frame proprio (Panel), Esc la chiude | una ScrollingMessageFrame (un messaggio per verso; una DataTable spezzerebbe i versi), una maniglia per trascinarla, un pulsante di chiusura ghost | UI-4 |
| Pulsante "parla" (`AzerothUnspokenButton`) | frame proprio | un disco e un anello (`circle`), la penna del foglio di icone, Badge, Tooltip proprio, lo stato di pausa detto anche a parole | UI-4 |
| Ruota delle emote (`AzerothUnspokenEmoteWheel`, [ADR 0059](../adr/0059-a-radial-emote-wheel-held-on-a-key.md)) | frame proprio, `FULLSCREEN_DIALOG`, non prende mai il mouse | `disc_256` in `surface-1` all'86 % e `ring_256` in `border-strong`; la zona morta in `surface-3` con la croce del foglio di icone; separatori in `border-subtle`; icone del foglio (aggiunte mano, nota, sorriso, treno) ed etichette Small in `text-2`; la fetta accesa una forma `accent` (`rr_fill_12`) con l'inchiostro `on-accent` e l'unico bagliore della vista; una didascalia (Panel, `surface-2`) che nomina l'emote accesa o dice Annulla; `Motion.PopIn` 0,15 s da 0,85 e una dissolvenza di 0,1 s | dopo UI-8 |
| Proposta e editor del Chat Gateway | dentro il riquadro del narratore | Chip, FlatButton, EditBox con contatore di byte | UI-4 |
| Dialogo degli NPC (`AzerothUnspokenDialogue`) | frame proprio, **non si chiude con Esc** (ADR 0020) | Panel, un Badge "dialogo ambientale dell'addon" sempre presente, il titolo dell'NPC nel token della voce, FlatButton per le risposte (una ChoiceList è una lista a scelta unica: una risposta agisce subito, quindi non va bene) | UI-4 |
| Diario (`AzerothUnspokenJournal`) | guscio | Tabs (una per ogni sezione registrata: otto oggi, con l'indicatore che scorre), DataTable ordinabile delle righe della sezione, Button, Dialog per le azioni irreversibili, Toast per gli esiti; nessun Segmented qui (nessuna sezione ha un filtro suo) | UI-5 |
| Esportazione del diario (`AzerothUnspokenJournalExport`) | guscio | EditBox di sola lettura con Ctrl+C su un campo `surface-2`, Button, Toast | UI-5 |
| Relazioni (`AzerothUnspokenRelations`) | guscio | Tabs (elenco, persone, opzioni), DataTable ordinabile, Segmented (filtro per tipo), EditBox, Dialog, Toast, il dettaglio del giocatore su due colonne | UI-5 |
| Anima del personaggio (`AzerothUnspokenProfile`) | guscio | due Section (una scheda quieta con titolo e filetto), Slider per ogni tratto con il valore in mono, Badge per l'origine di un valore, ThinBar per quanti tratti sono scelti, Button (valori che girano, argomenti), Dialog per il profilo neutro, Toast | UI-6 |
| Procedura guidata del primo avvio (`AzerothUnspokenWizard`) | guscio | Segmented (l'indicatore dei passi, numerato), ChoiceList (la lingua), Card (risposte a scelta singola e consensi), Button primario e secondario, l'esempio del narratore (UI-4) | UI-6 |
| Impostazioni (il canvas delle Impostazioni del client) | **nessun guscio**: il frame lo disegna il client | una superficie `bg` sua, una Section per ogni gruppo, Switch, Segmented, Slider (con - e +), Button (le scelte troppo lunghe o troppo numerose per un segmento, e i consensi); il contenuto è sul tema (§2.5) | UI-6 |
| Conferme, esiti | Dialog (strato `DIALOG`) e Toast, dalle finestre del guscio | Dialog, Toast | UI-3 |

### 2.3 Che cosa è proprio di AU

- **Il narratore non è una finestra.** Sta sopra il mondo di gioco, con l'opacità scelta dal giocatore. La regola di FDCP per l'effetto vetro,
  una superficie quasi opaca, non gli si adatta. Il narratore tiene le regole della revisione dell'interfaccia: l'impostazione di opacità vale per lo
  sfondo soltanto, il testo resta del tutto opaco, lo sfondo effettivo è almeno 0,55 ([#173](https://github.com/Finland6738/azeroth-unspoken/issues/173)) e il
  contrasto si calcola contro una scena bianca in entrambi i temi, come in `docs/design/UI_REVIEW.md`.
- **Le voci** (narratore, voce interiore, personaggio, NPC, il Bardo dall'[ADR 0060](../adr/0060-the-bard-voice-and-sharing-a-piece.md) e il romanticismo dall'[ADR 0061](../adr/0061-active-romance-flirt-answers-an-affinity-table-one-beloved-and-three-tone-tiers.md)) sono l'unica aggiunta di AU all'elenco dei token di FDCP (UI-4): un token di colore per voce e per tema,
  scelti in modo che differiscano per luminosità oltre che per tinta, e che superino la prova di contrasto in Nebula e in Aurora. Una voce si riconosce
  anche dall'etichetta scritta, dalla barra d'accento e dal carattere della voce interiore
  ([#186](https://github.com/Finland6738/azeroth-unspoken/issues/186)); un colore non è mai l'unica differenza. I colori di Personaggio e NPC devono
  distinguersi per un protanope (il rapporto delle loro luminanze è almeno 1,8:1 in entrambi i temi, `Tests/TestNarrator.lua`).

  | Token | Nebula (scuro) | Aurora (chiaro) | Usato per |
  |---|---|---|---|
  | `voice-narrator` | `#C4B0FF` | `#4B2BB3` | la barra, la linea del tempo, l'etichetta e il testo delle frasi del narratore |
  | `voice-inner` | `#7FD4FF` | `#005F8F` | la voce interiore |
  | `voice-character` | `#FFE08A` | `#935E00` | le parole del personaggio |
  | `voice-npc` | `#5BBF66` | `#0E5A28` | le parole dell'NPC e il titolo NPC del dialogo ambientale |
  | `voice-bard` | `#FF8FB8` | `#9C1F5E` | il riquadro del Bardo (ADR 0060): le canzoni, i versi e i racconti che il personaggio ricorda; anche la sua icona della nota |
  | `voice-romance` | `#FF7F6E` | `#A3301F` | il romanticismo attivo (ADR 0061): le risposte romantiche del dialogo ambientale, la barra, l'etichetta e il cuore del popup |

  I token hanno **4,5:1 o più sulla superficie opaca `bg`** in entrambi i temi (il più basso è il Personaggio di Aurora, 5,1). Su un riquadro
  traslucido il testo è il token della voce **solo dove tiene 4,5:1 sul mondo più chiaro e su quello più scuro a quell'opacità** (`Narrator:Ink`), e
  `text-1` altrimenti, che il minimo qui sopra tiene a 4,5:1: le quattro voci di Nebula si leggono nel loro colore da 0,8 in su, un'opacità più bassa dà
  `text-1`, e quelle di Aurora danno `text-1` su un mondo scuro se il riquadro non è opaco. La barra e la linea del tempo sono sempre il token della
  voce (un elemento grafico, 3:1). Le parole attenuate (`text-2`) seguono la stessa regola. UI-8 confronta i token delle anteprime con `Theme.TOKENS`, che
  ora ha 32 nomi: i 27 di FDCP e questi cinque.
- **Tipi di pulsante.** *danger* (un'azione che perde dati: il token `err` per contorno ed etichetta, mai un riempimento) e *text* (un pulsante simile a un
  collegamento, per "Salta" nella procedura guidata). Non aggiungono token di colore: *danger* usa `err`.
- **Consensi.** Il testo che il giocatore legge per dare un consenso, e ogni nota sulla privacy, è di 12 unità o più. Un consenso attivo mostra lo
  stato a parole, non solo con il colore. Un'azione irreversibile si chiede con un Dialog.

### 2.4 Nessun terzo tema, e le misure che AU non segue

> **Superata dall'ADR 0064** (sezione 5 più sotto): tre temi, Nebula, Aurora e Accord, con i valori di Accord, dal passo UI-AC1; aree di clic
> di 32 punti. Il minimo di 12 punti per il testo resta.

- **Solo due temi**: **Nebula** (scuro, predefinito) e **Aurora** (chiaro). Il terzo tema di FDCP, **Drago**, non si costruisce; la sua colonna nel §2.1 di FDCP si
  ignora. I nomi dei token sono gli stessi, quindi un tema resta solo una tabella di colori e un terzo si può aggiungere senza toccare le finestre.
- **Nessun testo sotto le 12 unità.** FDCP scrive i sopratitoli a 11 pt e le intestazioni di tabella a 10 pt (FDCP §2.3). In AU entrambi sono a 12 (la revisione dell'interfaccia,
  [#182](https://github.com/Finland6738/azeroth-unspoken/issues/182)); il testo è a 13, i numeri mono a 12 o 13. Le aree di clic sono almeno 24 per 24 unità.
- **Densità.** Le righe di tabella di 36-40 unità di FDCP restano, con il testo a 13.
- **Che cosa ha FDCP e AU no**: niente finestre Roster, Crediti, Progress o Loot, niente nomi di classe con il quadratino luminoso, niente copertine di istanza,
  niente schermate di esportazione del sito. Dei componenti di FDCP, AU usa quelli del §2.2 e nient'altro.

### 2.5 Nomi, file e dati salvati

| | FDCP | Azeroth Unspoken |
|---|---|---|
| Cartella e toc | `FinlandDragonCreditPoints/` | `AzerothUnspoken/` (`AzerothUnspoken.toc`, resta `## Author: Finland6738`) |
| Namespace e prefisso | `FDCP` | `AU` (nomi globali `AzerothUnspoken...`, tabella dei moduli `NS`) |
| Variabili salvate | quelle del suo addon | `AzerothUnspokenDB` (account) e `AzerothUnspokenCharacterDB` (personaggio) |
| File dell'interfaccia | `UI/Assets.lua`, `Theme.lua`, `Motion.lua`, `Widgets.lua`, `Widgets/{Controls,DataTable,ThinBar}.lua`, `Windows/About.lua` | gli stessi nomi sotto `AzerothUnspoken/UI/`; le finestre tengono i loro file (`JournalFrame.lua`, `RelationsFrame.lua`, ...) |
| Media | `Media/*.tga`, `Media/Fonts/` | `AzerothUnspoken/Media/` e `AzerothUnspoken/Media/Fonts/`, elencati in `UI/Assets.lua`, un testo OFL per famiglia di font |
| Strumenti | `tools/make_media.py`, `make_fonts.py`, `mockup_lib.py`, `make_mockups.py`, `check_addon.py`, `check_locale.py` | copiati e adattati in `tools/` e `Tests/` (i controlli entrano nella suite) |
| Testo | chiavi di localizzazione | ogni stringa visibile è una chiave di localizzazione, enUS e itIT ([ADR 0023](../adr/0023-english-first-addon-and-english-command-names.md)); niente è scritto nel codice |

| Impostazioni personali dell'aspetto (UI-2) | il profilo del suo database (`theme`, `effects`, `animations`, `fontSource`) | `AzerothUnspokenDB.settings.ui`, **nell'account** come `windowScale` e non per personaggio: `ui.theme` (`nebula` \| `aurora`), `ui.neon` (bagliori e ombre, `effects` in FDCP), `ui.animations`, `ui.fontSource` (`addon` \| `game`). Predefiniti Nebula, sì, sì, addon; `Config.THEMES` elenca gli id dei temi e `Tests/TestTheme.lua` li confronta con `Theme.ORDER`. `Theme.Set(id)` o `Config:Set("ui.theme", id)` cambia tema dal vivo. Le righe delle Impostazioni sono in Impostazioni > Aspetto da UI-3 (sotto) |
| Posizione delle finestre (UI-3) | per personaggio | `AzerothUnspokenCharacterDB.windows[<nome globale>]` = `{ punto, punto relativo, x, y }`, scritta quando una finestra si trascina (dal suo frame o dalla barra del titolo), ripristinata la prima volta che si apre in una sessione; una voce rovinata la toglie `Config:Validate`. Impostazioni > Aspetto > *Riposiziona le finestre* le dimentica |

**Widget e guscio (UI-3).** `UI/Widgets.lua` e `UI/Widgets/{Controls,DataTable,ThinBar}.lua` contengono i componenti di FDCP §3, tutti
costruiti su `NS.Theme` e `NS.Motion`: i tipi di pulsante (`W.FlatButton(parent, text, width, height, onClick, kind)`, il tipo predefinito è
*secondary*, un pulsante con il riquadro), Card, Badge, Chip, Tabs, Segmented, TitleBar, Dialog, Toast, DataTable, EditBox, ChoiceList, Select,
Switch, Slider, ThinBar e il Tooltip dell'addon (invertito: superficie `text-1`, testo `bg`; `GameTooltip` resta solo per gli oggetti del gioco).
La tavolozza piatta di bronzo (`W.PALETTE`, `W.BRAND`) non c'è più; il riquadro del narratore e il dialogo degli NPC sono stati rifatti in UI-4 e `W.LegacyFlatButton`, `W.Button`, `W.Background`,
`W.SetBackgroundAlpha` e `W.SetFontSize` non ci sono più. La fascia di 36 unità è diventata la barra del titolo di 52, che sale di 16 unità sopra il frame della finestra
(`W.BAR_ABOVE`), così il contenuto di ogni finestra resta al suo posto (`W.TOP`, 46 unità dalla cima del frame); `Windows.lua` conta la barra quando il narratore si sposta. Il nome della finestra è scritto in maiuscolo in Orbitron; il
sottotitolo monospazio è il nome dell'addon con la versione; `:SetStatus(testo, tono)` mostra un chip di stato. Da UI-6 ogni testo di ogni finestra è un font del tema con un token (il diario e le relazioni da UI-5), quindi `W.Adopt`
(l'oro del gioco diventa `accent-text`, il bianco `text-1`, il bianco piccolo `text-2`) non ha più nulla da fare; resta nel guscio come rete di sicurezza, e una parola colorata dentro una riga usa `W.Hex(token)`; la pagina delle
Impostazioni ha una superficie `bg` sua dentro il frame del client, così i suoi testi tengono il contrasto anche in Aurora. L'esempio del
narratore nella guida è, da UI-4, l'aspetto vero del narratore (un Panel, la barra d'accento, il testo in `voice-narrator`). La DataTable prende il primo motore che il client
offre: lo ScrollBox con una vista lineare e un DataProvider, poi un FauxScrollFrame, poi un gruppo di righe che scorre con la rotella
(`Core/Compat.lua` crea ognuno dentro `pcall`; uno ScrollBox che fallisce mentre si riempie fa passare la tabella al successivo per sempre).

**Animazioni: una sola impostazione (UI-3).** Impostazioni > Aspetto ha *Tema* (Nebula, Aurora), *Effetti neon*, *Animazioni* e *Caratteri*
(addon, gioco), ognuna dal vivo con `Config:Set`, senza `/reload`. La vecchia riga del narratore *Riduci il movimento* **confluisce in
Animazioni**: la riga scrive solo `ui.animations`. Da UI-4 il riquadro del narratore prende il movimento da `NS.Motion` (la breve dissolvenza
d'ingresso, la linea del tempo, i versi che compaiono uno alla volta) e `ui.narrator.reduceMotion` **non viene più né scritto né letto**:
`Theme.AnimationsOn()` legge solo `ui.animations`, e la migrazione di `Config:Load` (qui sotto) ha portato chi aveva la vecchia impostazione a
`ui.animations = false`, una volta sola. Una sola impostazione, perché il motivo per spegnere il movimento (il mal di movimento, un client lento) è
lo stesso per il narratore e per le finestre. Dal #186 il narratore non aveva una dissolvenza propria da sostituire (il riquadro se ne va quando la
linea del tempo è finita, l'alpha del frame resta 1: #173); UI-4 aggiunge solo l'ingresso.

**Narratore, pulsante "parla", Chat Gateway e dialogo (UI-4).** Il riquadro del narratore (`UI/NarratorFrame.lua`) è un Panel (raggio 12, `bg`, anello,
ombra) con la barra d'accento della voce sul bordo sinistro dentro gli angoli, un'etichetta (il nome della voce nel suo colore, poi il conto alla
rovescia della proposta o il canale, in tono attenuato), tre pulsanti icona *ghost* di 24 unità (pausa, cronologia, nascondi: disegnati con texture in
`text-2`, `text-1` al passaggio; il foglio non ha icone di pausa né di cronologia, e la croce è quella del foglio), il testo in una casella che scorre
come prima, una ThinBar per il tempo (2 unità, il token della voce) e, per una proposta, un Chip con una freccia per il canale (clic: canale
successivo), un discreto *Scarta* (tipo *text*), *Un'altra*, *Modifica* e *Nella chat* (*ghost*) e l'unico *Invia* primario con il tasto di "parla". L'editor
della proposta è una EditBox del tema con un **contatore di byte** sulla destra: i byte che la riga occuperà in chat (`Gateway:TextFor`, quindi contano il nome
o gli asterischi di un'emote) sul limite del canale, in `text-3`, in `err` e con la parola "(tagliato)" oltre il limite (mai solo il colore); Invio
invia ed Esc lo chiude come prima. La cronologia (`AzerothUnspokenNarratorHistory`) ha la stessa superficie, opaca almeno 0,8, una maniglia, un pulsante di chiusura
*ghost*, Esc, e i suoi colori scritti nel testo (nome e testo della voce, orari) seguono il tema. Un cambio di tema o dell'impostazione dei caratteri
ridisegna il riquadro, l'etichetta e la cronologia (`Theme.OnChange`, `Config:OnChange`). Il pulsante "parla" (`UI/SpeakButton.lua`) è un disco di 36 unità
in un anello (`circle`), la **penna** del foglio al posto del libro del gioco, un anello d'accento, l'icona accesa e un bagliore d'accento mentre una proposta
attende, il **tooltip** dell'addon (`W.Tooltip`, le righe una sotto l'altra) e un Badge *In pausa* sotto. Il dialogo degli NPC (`UI/DialogueFrame.lua`)
è un Panel con la barra d'accento dell'NPC, il Badge *dialogo ambientale dell'addon* nell'intestazione (sempre visibile), il titolo in `voice-npc`, le risposte
come FlatButton *secondary* ("1. ..." e il tasto come prima), *Ascolta* come *primary* e un ingresso con dissolvenza di `NS.Motion`; non è ancora in
`UISpecialFrames`: **niente Esc** (ADR 0020). La sua impostazione di opacità (0,3-1, per 0,85) sale al minimo del narratore.

**Diario e Relazioni (UI-5).** I contenuti delle due finestre sono rifatti con i widget di UI-3 e non hanno più bisogno di `W.Adopt` (ogni testo è un
`Theme.NewText`: `Tests/TestWindows.lua` controlla che `W.Adopt` non trovi nulla in nessuna vista). *Diario* (`UI/JournalFrame.lua`, 760 per 540 unità): la
presentazione, `W.Tabs` (una scheda per ogni sezione registrata, la barra di 2 unità che scorre sotto quella scelta in 200 ms con `Motion.Slide`, subito con
le Animazioni spente; `bar:AddTab` aggiunge una sezione che un altro modulo registra dopo), la nota della sezione e una **DataTable ordinabile**: una colonna di testo
(flessibile), una di date (`mono`, in `accent-text`, 104 unità) e una di al più due pulsanti di riga (196 unità); una sezione senza date o senza azioni lascia quello
spazio al testo. Non ci sono pagine: la tabella scorre (ScrollBox, FauxScrollFrame o il gruppo di righe con la rotella). Ogni sezione tiene l'ordine scelto dal giocatore
finché la finestra è aperta (`sorts[id]`); le storie e un brano aperto sono `plain` (si leggono nel loro ordine): niente intestazione, niente ordinamento
(`DataTable:SetHeaderShown`, `:SetSortable`, `:ClearSort`). Una riga di una scheda è `{ text, t?, actions? }`: `t` è la data della voce. Un'azione che non si può
annullare (`confirm = <chiave della domanda>`, `done = <chiave del toast>`) chiede con il **W.Dialog** della finestra (titolo: la domanda; testo: "Non si può annullare.";
il pulsante rosso di conferma porta la parola dell'azione; **Esc** annulla la domanda e nient'altro: il Dialog prende la tastiera finché è aperto e non lascia andare
Esc al client, che chiuderebbe anche la finestra sotto) e poi dice l'esito con un **W.Toast** (in basso a destra, sopra il piede). Chiudere la
finestra annulla una domanda aperta. L'*esportazione* ha la casella di copia di sola lettura su un campo `surface-2` e un toast a sinistra del piede che dice che il testo
è selezionato. *Relazioni* (`UI/RelationsFrame.lua`, 720 per 680 unità, l'altezza cresce con una presentazione più lunga): `W.Tabs` per elenco, persone
e opzioni (la scheda delle persone porta il numero di proposte in attesa; il dettaglio di una persona appartiene alla scheda dell'elenco); nell'elenco un **`W.Segmented`**
(Tutti, NPC, Giocatori), il filtro per etichetta, la casella di ricerca e una DataTable ordinabile (nome, tipo, etichetta, disposizione, ultima vista e incontri, le date e i conteggi in mono /
`accent-text`; all'inizio ordinata per l'ultimo incontro, il più recente prima, poi l'ordine scelto dal giocatore); nella scheda delle persone la casella del nome e una DataTable ordinabile (nome,
dove l'addon l'ha vista, i pulsanti **+** e **x**); il dettaglio e le opzioni tengono la loro disposizione con testi del tema. Dimentica le osservazioni, Rimuovi la persona e Dimentica
tutto chiedono con il Dialog e dicono l'esito con un Toast. Le parole colorate dentro una riga usano `W.Hex(token)` e sono ridisegnate da `Refresh`, che la finestra esegue a ogni cambio di tema.

**La guida, la finestra dell'anima e la pagina delle Impostazioni (UI-6).** Le ultime tre superfici sono rifatte con i widget di UI-3 e non hanno più bisogno
di `W.Adopt` (`Tests/TestWindows.lua` controlla ogni pagina, nelle due lingue, con e senza Total RP 3). `W.Confirm` (il pulsante a due clic) non c'è più: ogni azione
che non si può annullare chiede con un Dialog. I widget guadagnano `W.Section` (una scheda quieta `surface-1` con un titolo nel font H2 e un filetto, per i gruppi
di una finestra; `W.Card` resta quella selezionabile), `W.Segmented:SetItemText/:SetItemShown/:Layout` (le parole cambiano con la lingua, una pagina che la
guida salta non ha il segmento) e un testo su ogni riga di `W.ChoiceList`. *La guida* (`UI/Wizard.lua`, 520 per 500 unità, più alta quando una pagina lo chiede): l'indicatore
dei passi è un `W.Segmented` di segmenti numerati sotto la barra del titolo (il passo scelto è quello rialzato e luminoso, il chip di stato dice "passo n di N" a parole,
un clic su un numero va a quella pagina: le risposte sono indipendenti), la lingua è una `W.ChoiceList`, le altre risposte e i consensi sono `W.Card` a scelta singola
(segno, bordo e fondo rialzato; portano una descrizione che una riga di elenco semplice non può), ogni testo è `Theme.NewText` con uno stile (titolo, corpo, piccolo,
etichetta, numero), le pagine dei consensi tengono parole e dialoghi. *La finestra dell'anima* (`UI/ProfileFrame.lua`, larga 700, alta circa 715): due `W.Section`,
*Archetipo e tratti* (l'archetipo, una `W.ThinBar` e "n tratti su 11 scelti", una riga per ogni tratto con uno `W.Slider` e i suoi "-" e "+", il valore in mono in
`accent-text` e un `W.Badge` che dice a parole da dove viene, poi la voce interiore e la cultura d'origine) e *Argomenti da evitare*; il **profilo neutro** chiede con un
`W.Dialog` (Esc lo annulla e nient'altro) e dice l'esito con un `W.Toast` in alto nella finestra. *La pagina delle Impostazioni* (`UI/SettingsFrame.lua`, contenuto largo 640):
una `W.Section` per ognuna di Generale, Aspetto, Chat, Narratore, Moduli, Privacy e Informazioni; un'impostazione acceso/spento è uno `W.Switch` con *acceso* o *spento* scritto accanto,
una scelta fra due e quattro parole brevi (tema, caratteri, profondità dello stile, forme letterarie, quanto attende una proposta) un `W.Segmented`, un numero uno
`W.Slider` con "-" e "+" (percentuale intera per una frazione; la rotella fa scorrere la pagina e non muove mai questi cursori), e un pulsante che mostra il valore e passa
al successivo per le scelte troppo numerose o troppo lunghe per un segmento (lingua, modalità della chat, canale, pausa, velocità di lettura, combattimento, il nome del
personaggio) e per i due consensi, che si chiedono in due passi e dicono il loro stato a parole. Non c'è nessun `UIDropDownMenu`, e nemmeno `W.Select` qui: il suo elenco
verrebbe tagliato dal canvas che scorre. `SettingsFrame.panel.sections` elenca le sezioni; la sezione Info (UI-7, §2.6) è l'ultima, dopo Privacy.

**Migrazione (UI-2).** Chi aveva spento le dissolvenze del narratore (`ui.narrator.reduceMotion`, [#177](https://github.com/Finland6738/azeroth-unspoken/issues/177)) parte con
`ui.animations = false`: lo fa `Config:Load` una volta sola, solo quando `ui.animations` non è ancora nel file. L'impostazione del narratore ferma
comunque le animazioni (`Theme.AnimationsOn()` legge entrambe), quindi nulla di ciò che il giocatore ha scelto si disfa. La versione dello schema non cambia:
`Merge` aggiunge le chiavi nuove e `Validate` riporta un tema o una sorgente di font sbagliati al predefinito.

**Testo scritto nel codice (UI-2).** `Tests/check_locale.py` (lo esegue `Tests/run_tests.py`) fallisce quando una stringa di `AzerothUnspoken/UI/*.lua` è
testo visibile: argomento di `SetText`, `Print`, `AddMessage` e simili, valore di un campo come `text`, `title`, `label` o `tooltip`, o
qualunque cosa che sembri una frase (due parole con uno spazio). Una chiave come `help_depth` non è testo. La sintassi di un comando
(`usage = "mode private / preview"`) è in inglese per l'ADR 0023. Una riga che non ha testo da tradurre (il formato di una riga di comando, una
diagnostica per chi sviluppa) lo dice con `-- nolocale: il motivo`; senza motivo fallisce. Lo stesso controllo confronta le tabelle `ui` di
`AzerothUnspoken/Data/enUS/*UI.lua` e `AzerothUnspoken_itIT/Interface/*UI.lua` (le stesse chiavi, gli stessi segnaposto `%s`; ADR 0063) e che ogni `NS:L("chiave")` dell'interfaccia esista.

### 2.6 La pagina Info e i crediti

FDCP mostra i crediti in una scheda About della sua finestra principale. AU non ha quella scheda: la **pagina Info sta nel canvas delle Impostazioni del client** (una
ultima sezione di `UI/SettingsFrame.lua`, con `SettingsFrame.LINKS`, `LogoKey` e `ApplyLogo`; AU non ha `UI/Windows/About.lua`). `/au about` apre le Impostazioni e scorre fino ad essa, e `/au about chat` stampa nella chat gli stessi
crediti e i link. La pagina mostra il credito a Finland e alla community NEBULA, la licenza (codice GPL-3.0-or-later, frasi e dati narrativi tutti i diritti riservati, pacchetto
d'esempio MIT, documenti CC BY 4.0), l'avviso di opera di fan (non affiliata né approvata da Blizzard Entertainment) e un solo link, Ko-fi (regola del proprietario del 2026-11-24: l'addon non contiene link al sito NEBULA né alle pagine GitHub), in una casella di sola lettura (`W.EditBox`:
il testo si seleziona quando la casella prende la tastiera, e una modifica viene rimessa a posto subito) da copiare con Ctrl+C. I testi si dispongono in `Refresh`, perché la loro altezza dipende dalla lingua. **Ko-fi compare solo lì e nei documenti, mai come richiesta.** La
pagina Info mostra anche il **logo della community NEBULA**, un'immagine a sé (non il logo tondo dell'addon della barra del titolo): a colori pieni e mai tinta, in una variante scura
per Nebula e una chiara per Aurora, scambiate con il tema senza `/reload` ([ADR 0058](../adr/0058-nebula-ecosystem-look-and-credits.md), decisione 7). Il logo della community si usa con il permesso del proprietario
e non è coperto dalla licenza del codice; lo dice `docs/third-party.md`. I sorgenti sono `assets/nebula/nebula-logo-dark.png` e `-light.png` (ritagliati sul contenuto); `tools/make_media.py` fa `Media/nebula_dark_256.tga` e `nebula_light_256.tga` (l'immagine centrata su un quadrato trasparente, 256 per 256), elencati in `UI/Assets.lua`. `Theme.Call` cambia il file con il tema; un client che non lo carica mostra al suo posto la parola NEBULA.

### 2.7 Invarianti di accessibilità

Le regole della revisione dell'interfaccia (#171-#194) sono nell'[ADR 0058](../adr/0058-nebula-ecosystem-look-and-credits.md), sezione "Invariants that must survive". Hanno
la precedenza su un token o un componente di FDCP dove i due non concordano. In breve: le prove di contrasto passano in entrambi i temi, aree di clic di 24 per 24,
testo di 12 o più, la selezione mai solo con il colore, Esc chiude ogni finestra (tranne il dialogo degli NPC), l'impostazione *Animazioni: no* rende tutto immediato,
il testo del narratore resta opaco, la scala delle finestre e i font di ripiego continuano a funzionare.

## 3. Stato

Ogni riga si compila quando la sua pull request viene unita. Nulla è verificato nel client di gioco finché non lo dice il proprietario: il look, i font, le forme 9-slice,
i bagliori e le animazioni sono previsioni fino ad allora.

| Passo | Che cosa | Pull request | Stato |
|---|---|---|---|
| UI-0 | ADR 0058, questa specifica e il suo gemello inglese, la sezione del ROADMAP, l'issue #284 | [#285](https://github.com/Finland6738/azeroth-unspoken/pull/285) | fatto (solo documenti) |
| UI-1 | media: `make_media.py`, `make_fonts.py`, texture, font e testi OFL, `UI/Assets.lua`, pacchetto, `docs/third-party.md` | [#289](https://github.com/Finland6738/azeroth-unspoken/pull/289) | fatto: file generati e controllati fuori dal gioco; **non provati nel client** (caricamento dei TGA, glifi dei font) |
| UI-2 | `UI/Theme.lua`, `UI/Motion.lua`, chiavi di configurazione, prove del tema, il controllo del testo scritto nel codice | [#290](https://github.com/Finland6738/azeroth-unspoken/pull/290) | fatto: token uguali a quelli di FDCP, cambio di tema senza ricarica, contrasto dei due temi, `Tests/TestTheme.lua` e `Tests/check_locale.py`; **non provato nel client** (`SetFont` con i font inclusi, 9-slice, bagliori ADD, gradienti, animazioni) |
| UI-3 | widget, barra del titolo di 52 punti, `W.Window`, impostazioni di aspetto | [#291](https://github.com/Finland6738/azeroth-unspoken/pull/291) | fatto: ogni widget di FDCP §3 sul tema, le finestre sul nuovo guscio, posizione per personaggio, Impostazioni > Aspetto dal vivo, Riduci il movimento confluito in Animazioni, contrasto di ogni widget nei due temi (`Tests/TestLayout.lua`), `Tests/TestWidgets.lua`; **non provato nel client** (l'aspetto, i font, il 9-slice, i bagliori, le animazioni, lo ScrollBox e il FauxScrollFrame, il salvataggio della posizione) |
| UI-4 | riquadro del narratore, pulsante "parla", proposta e editor del Chat Gateway, finestra di dialogo, i quattro token delle voci | [#292](https://github.com/Finland6738/azeroth-unspoken/pull/292) | fatto: narratore, pulsante "parla", barra e editor della proposta (con un contatore di byte) e dialogo degli NPC sul tema, token `voice-*` nei due temi, il minimo del riquadro calcolato dai token, Riduci il movimento non più scritto né letto, rimossi `W.LegacyFlatButton`, `W.Button`, `W.Background`, `W.SetBackgroundAlpha` e `W.SetFontSize`, contrasto di ogni voce nei due temi (`Tests/TestLayout.lua`), `Tests/TestNarrator.lua`; **non provato nel client** (l'aspetto, i font, le dissolvenze, i colori delle voci su scene vere, la traslucenza, l'editor e il suo contatore, il tooltip del pulsante "parla") |
| UI-5 | Diario e Relazioni | [#293](https://github.com/Finland6738/azeroth-unspoken/pull/293) | fatto: schede con la barra che scorre, DataTable ordinabili con numeri mono (senza pagine), filtro per tipo con Segmented, Dialog e Toast per ciò che non si annulla e per gli esiti, ogni testo un font del tema (niente `W.Adopt` in queste due finestre), `Tests/TestWidgets.lua`, `Tests/TestMemory.lua`, `Tests/TestRelations.lua`, `Tests/TestLayout.lua`; **non provato nel client** (l'aspetto, i font, lo ScrollBox e il FauxScrollFrame, lo scorrere della barra, il dialogo e il suo Esc, il toast, l'ordinamento) |
| UI-6 | procedura guidata, Anima del personaggio, il canvas delle Impostazioni | [#294](https://github.com/Finland6738/azeroth-unspoken/pull/294) | fatto: la guida con un indicatore numerato e un elenco di lingue, l'anima su due Section con cursori, badge e una barra sottile, le Impostazioni su Section con interruttori, segmenti e cursori, un Dialog e un Toast per il profilo neutro, `W.Confirm` tolto, ogni testo un font del tema (nessuna finestra ha più lavoro per `W.Adopt`), `Tests/TestWindows.lua`, `Tests/TestLayout.lua`, `Tests/TestWidgets.lua`, `Tests/TestWizardConsent.lua`, `Tests/TestSoul.lua`, `Tests/TestNarrator.lua`; **non provato nel client** (l'aspetto, i caratteri, l'indicatore numerato e l'elenco delle lingue, cursori e interruttori nel canvas del client e la sua barra di scorrimento, il dialogo e il suo Esc, il toast) |
| UI-7 | crediti: la pagina Info con il logo della community NEBULA (scuro e chiaro), il comando `about`, README, pagina About del wiki, testo di CurseForge | [#295](https://github.com/Finland6738/azeroth-unspoken/pull/295) | fatto: la sezione Info (crediti, licenza, avviso di opera di fan, quattro caselle da copiare, il logo del tema), `/au about` e `/au about chat`, `make_media.py` fa i due loghi a colori pieni, crediti del README e del wiki con `prefers-color-scheme`, `docs/third-party.md`, `Tests/TestWindows.lua`, `TestLayout.lua`, `TestNarrator.lua`; **non provato nel client** (il logo e il caricamento del suo TGA, le caselle da copiare e Ctrl+C, lo scorrimento fino a Info, il cambio con il tema) |
| UI-8 | anteprime e asset rigenerati, GIF del README, Interface Tour del wiki, stato finale di questa specifica | [#298](https://github.com/Finland6738/azeroth-unspoken/pull/298) | fatto: `tools/mockup_lib.py` (i 31 token di `Theme.lua`, i font, i widget, i testi delle lingue) e `tools/make_mockups.py` (`docs/specs/mockups/`: il design system e ogni finestra nei due temi e nelle due lingue, accanto a FDCP), le anteprime del wiki e il loro indice, la galleria di `assets/` (con le sezioni Aspetto e Info e Aurora), le due GIF e l'Interface Tour ridisegnati, `Tests/check_mockups.py` (token delle anteprime = `Theme.lua`) e `Tests/check_theme_colors.py` (colori solo in `Theme.lua`); **non provato nel client**: le anteprime sono disegnate dal codice e da questa specifica, non sono screenshot |

## 4. La fonte: Azeroth Accord, e come si leggono le sezioni da 4 a 11

L'interfaccia di Azeroth Unspoken (AU) è, da UI-AC1 in poi, l'interfaccia di **Azeroth Accord**, l'altro addon del proprietario per lo stesso
client (Interface 16001, Lua 5.1). Accord si **legge soltanto**: da qui non si modifica mai. La parte comune passa al kit condiviso quando il kit la contiene
([ADR 0068](../adr/0068-shared-code-comes-from-azeroth-lib-and-the-kit.md)). Le sue fonti:

- nel repository fratello, clonato accanto a questo: `../azeroth-accord`; su GitHub: `Finland6738/azeroth-accord`;
- le sue decisioni: ADR 0021 (il look della famiglia FDCP) e ADR 0027 (le regole di Material 3 adattate ad Accord);
- la sua specifica `docs/specs/ui-style.md` (in italiano; scritta "Accord §n" qui sotto): §3 (viste e stati del kit), §4 (i tre temi, il
  contrasto), §9 (Material 3: §9.1 ruoli di colore, §9.2 stati, §9.3 forme, §9.4 tipografia, §9.5 spaziatura, §9.6 componenti, §9.7 cosa non si
  prende, §9.8 come si applica, §9.9 tabelle ordinabili, §9.10 Material Symbols, §9.11 navigazione a due livelli, §9.12 avvisi sullo schermo,
  §9.13 pagine delle Impostazioni a tutta larghezza, §9.14 il grafo dei gruppi) e §10 (visione dei colori); e `docs/specs/ui-icons.md` ("un nome,
  un'icona");
- il suo codice: `AzerothAccord/UI/Theme.lua`, `UI/Shell.lua`, `UI/Window.lua`, `UI/Toast.lua` e `UI/Widgets/` (`Core.lua`, `Controls.lua`,
  `DataTable.lua`, `Gloss.lua`, `Sheet.lua`, `ThinBar.lua`, `Tooltip.lua`).

**Material 3 dà la struttura, FDCP e Accord danno l'aspetto** (ADR 0027 di Accord). Material 3 decide il ruolo di colore di ogni parte di un widget,
gli strati di stato, la scala delle forme, i ruoli tipografici, le misure dei componenti e quale componente serve a quale scopo; i font di FDCP e i
tre temi di Accord danno i colori e i caratteri. Le sezioni da 5 a 9 riportano le regole di Accord **adattate ad AU**: ogni adattamento è detto dove
si fa, con il motivo. Dove una regola di Accord e un invariante dell'[ADR 0058](../adr/0058-nebula-ecosystem-look-and-credits.md) non vanno
d'accordo, **vale la più severa** (testo di almeno 12 punti, contrasto in ogni tema, Esc, movimento ridotto, leggibilità del narratore).

**Copiare il codice.** Quello che `azeroth-lib` o il kit hanno già non si copia: si incorpora da lì ([ADR 0068](../adr/0068-shared-code-comes-from-azeroth-lib-and-the-kit.md)). Per il resto, il codice di Accord è GPL-3.0 dello stesso proprietario: un passo può copiare un file di Accord e adattarlo (`NS` per `ns`,
`W` e `NS.Widgets` per `Widgets`, i nomi globali `AzerothUnspoken...`, `AzerothUnspokenDB` e `AzerothUnspokenCharacterDB`, le chiavi di locale
delle cartelle di lingua, ADR 0063). L'intestazione del file dice "Adapted from Azeroth Accord (`AzerothAccord/UI/...`), same owner, GPL-3.0 (ADR
0064)", e il passo aggiunge il file a `docs/third-party.md`, come UI-ECO fece per FDCP. La pillola lucida è arrivata ad Accord da Azeroth Guild Finder
(stesso proprietario, GPL-3.0): il suo credito li nomina entrambi. I moduli di Accord che ad AU non servono **non** si copiano: la veste della
finestra Gilda, il centro notifiche e i suoi riquadri sullo schermo (Accord §9.12), il grafo dei gruppi (§9.14), il grafico a linee, la riga della
provenienza, il segno di classe, i colori delle missioni e delle ricette.

## 5. I tre temi

**Nebula** (scuro, il predefinito), **Aurora** (chiaro) e **Accord** (scuro: il verde-petrolio scuro, l'oro e la menta del logo di Accord). AU prende
**i valori dei token di Accord** in tutti e tre (decisione 2 del proprietario del 2026-12-08). La palette del logo di Accord sta bene anche ad AU: il
logo di AU è una pergamena con un filo verde su un fondo verde-petrolio scuro. Gli id dei temi sono `nebula`, `aurora`, `accord` (`Theme.ORDER`,
`Config.THEMES`).

### 5.1 I token

L'elenco dei token ha **40 nomi**: i 27 di FDCP, `outline` e `control-active` di Accord, i cinque ruoli M3 di Accord e le sei voci di AU. I token di
Accord per missioni, ricette, avvisi e grafo non si prendono (AU non ha quelle viste).

I valori sono quelli del `main` di Accord al commit `be42a07a` (2026-12-13), letti in UI-AC1. **Che cosa era cambiato in Accord dalla prima stesura di
questa specifica**, e qui si segue: il token nuovo `control-active` (issue #437 di Accord, 2026-12-02); `err` in Aurora (`#C0262D` → `#B02329`) e in
Accord (`#FF6B5E` → `#FF877C`), perché i tre stati tengano 4,5:1 su ogni superficie; nove colori delle palette della visione dei colori (sezione 8); e i
contorni piatti dei controlli (sezione 6.3), che sono di UI-AC2.

- **Nebula**: i valori di FDCP, invariati (come oggi), più `outline` e i ruoli M3 qui sotto.
- **Aurora**: i valori di FDCP con **le tre correzioni di Accord**: `ok` `#176A46` (era `#1B7A50`), `warn` `#835300` (era `#8F5B00`) ed `err`
  `#B02329` (era `#C0262D`), perché un badge di stato tenga 4,5:1 sulla sua tinta al 16 %; più `outline` e i ruoli M3.
- **Accord**: tutto Accord §4.1:

| Token | Accord | Uso (come in FDCP) |
|---|---|---|
| `bg` | `#04171A` | fondo della finestra |
| `surface-1` / `surface-2` / `surface-3` | `#0A2327` / `#102E31` / `#16393B` | card e barra del titolo / intestazioni di tabella, campi, riga al passaggio del mouse / chip, contenitori annidati |
| `raised` | `#1D4546` | la superficie più alta |
| `border-subtle` / `border` / `border-strong` | `rgba(232,243,236,.08)` / `.14` / `.26` | divisori di riga / finestra e campi / card aperta o sotto il mouse |
| `text-1` / `text-2` / `text-3` | `#E8F3EC` / `#BFD6CB` / `#8FB0A3` | testo principale, secondario, attenuato |
| `on-accent` | `#261C00` | testo sul pulsante pieno |
| `accent` / `accent-hover` / `accent-text` | `#D9B54E` / `#E8CB72` / `#D9B54E` | l'oro dello stendardo: selezione, indicatore della scheda, pulsante pieno / il suo passaggio del mouse / numeri, colonna ordinata, scheda attiva |
| `accent-2` | `#4FBF8E` | menta, il secondo colore di un gradiente |
| `neon` / `neon-core` | `#7DE8B5` / `#3FB07F` | l'unico elemento neon di una vista |
| `ok` / `warn` / `err` | `#5CCB8D` / `#F2B33D` / `#FF877C` | stati |
| `highlight` | `rgba(255,255,255,.06)` | la riga di luce di 1 pixel in cima a una card |
| `scrim` | `rgba(1,10,12,.72)` | dietro un dialog |
| `grad-1` ... `grad-4` | `#D9B54E` → `#9FE3A8` → `#4FBF8E` → `#1F7A64` | barre sottili (oro → menta → verde) |

**Nuovi in tutti e tre i temi** (Accord §9.1 e §9.10):

| Token | Nebula | Aurora | Accord | Ruolo M3 e uso |
|---|---|---|---|---|
| `outline` | `#6D637D` | `#748493` | `#65867F` | outline: il bordo di un campo, di un chip, di un pulsante contornato o segmentato, di un interruttore spento; 3:1 su `bg` e `surface-1..3` (WCAG 1.4.11) |
| `control-active` | `#2EC4A6` | `#00695F` | `#3DD9BA` | *(Accord)* un controllo in uso: un interruttore acceso, un chip, un segmento o una card scelti, la parte piena di un cursore, il campo con il focus, un Select aperto; un verde acqua che non è il colore di nessuna classe, 4,5:1 su ogni superficie. Ciò che sta sopra è `surface-1`. `accent` resta alle schede e al pulsante pieno |
| `secondary-container` | `#3B2A52` | `#C8DAF0` | `#3D4426` | il riempimento tonale: pulsante tonale, riga scelta |
| `on-secondary-container` | `#EBDDF8` | `#0A2A4F` | `#F1E7BE` | testo e icone sopra |
| `inverse-surface` | `#E9E2F0` | `#24303D` | `#DDEBE3` | il tooltip semplice, la snackbar |
| `inverse-on-surface` | `#251B30` | `#EEF3F7` | `#10292A` | il testo sopra |
| `on-error` | `#3D0509` | `#FFFFFF` | `#3D0702` | il testo su `err` (il badge delle cose da fare) |

**Le voci di AU nel tema Accord.** I sei token delle voci (sezione 2.3) vogliono un valore nel tema nuovo. In UI-AC1 il tema Accord
prende **i valori delle voci di Nebula**, perché sono due temi scuri. Calcolati per questa specifica con la formula WCAG:

| Voce | Valore | Su `bg` | Peggiore su `bg`, `surface-1..3`, `raised` | Nel suo colore sul riquadro da |
|---|---|---|---|---|
| `voice-narrator` | `#C4B0FF` | 9,63 | 5,52 | 0,77 |
| `voice-inner` | `#7FD4FF` | 11,17 | 6,41 | 0,72 |
| `voice-character` | `#FFE08A` | 14,25 | 8,17 | 0,66 |
| `voice-npc` | `#5BBF66` | 7,95 | 4,56 | 0,82 |
| `voice-bard` | `#FF8FB8` | 8,64 | 4,96 | 0,79 |
| `voice-romance` | `#FF7F6E` | 7,45 | **4,27** su `raised` | 0,84 |

Ogni voce rispetta la regola della sezione 2.3 (4,5:1 sul `bg` opaco); `voice-romance` scende sotto 4,5:1 solo su `raised` e su
`secondary-container`, dove AU non scrive testo di una voce (un test di UI-AC1 lo dice). Personaggio e NPC tengono il loro rapporto di luminosità
(1,79, lo stesso di Nebula). Il pavimento del narratore (`Narrator:Floor()`) nel tema Accord è **0,62** (Nebula 0,59, Aurora 0,55): `text-1` tiene
4,5:1 su un mondo bianco e su uno nero. L'ultima colonna è l'opacità da cui `Narrator:Ink` scrive la voce nel suo colore; sotto, il testo è
`text-1`. I test ricalcolano tutti questi numeri in `Tests/TestLayout.lua` e `Tests/TestNarrator.lua`; se il proprietario vuole voci proprie per il
tema Accord, sono una colonna di `Theme.lua`.

### 5.2 Contrasto

Le regole di Accord §4.2 e §9.1, controllate da `Tests/TestTheme.lua` e `Tests/TestLayout.lua` nei **tre temi e nelle tre modalità della visione dei
colori** (nove aspetti). Il caso peggiore è quello calcolato per AU in UI-AC1:

| Regola | Minimo | Caso peggiore |
|---|---|---|
| `text-1`, `text-2` su `bg`, `surface-1..3`, `raised` | 4,5:1 | `text-2` su `raised`, Accord: 6,88 |
| `text-3` su `bg`, `surface-1..3` / su `raised` | 4,5:1 / 3:1 | Aurora su `surface-3`: 4,97 / Accord 4,47 (lì non si scrive nulla così) |
| `accent-text` su ogni superficie | 4,5:1 | Accord su `raised`: 5,36 |
| `on-accent` su `accent` e su `accent-2` (i due capi del pulsante pieno) | 4,5:1 | Nebula su `accent-2`: 5,26 |
| `ok`, `warn`, `err` su ogni superficie | 4,5:1 | 4,50 (Accord, `err` su `raised`, le due modalità per il daltonismo) |
| un badge: il suo tono sul proprio 16 % sopra `bg` o `surface-1` | 4,5:1 | Nebula, rosso-verde, `ok`: 4,68 |
| `control-active` su ogni superficie; `surface-1` sopra | 4,5:1 | Aurora su `surface-3`: 5,37; 6,59 |
| `outline` su `bg`, `surface-1..3` | 3:1 | 3,13 su `surface-3`, ogni tema |
| un controllo disattivato: il contenuto sul contenitore (sezione 6.2) | 3:1 | Aurora: 3,42 |
| `accent` su `bg` (non testo) | 3:1 | Aurora: 6,69 |
| `on-secondary-container` su `secondary-container` | 4,5:1 | Accord: 8,24 |
| `inverse-on-surface` su `inverse-surface` | 4,5:1 | Aurora: 12,01 |
| `on-error` su `err` | 4,5:1 | Nebula, blu-giallo: 4,93 |
| `secondary-container` su `surface-1` (un riempimento, non un bordo) | 1,3:1 | Aurora: 1,42 |
| `inverse-surface` su `bg` (il tooltip si stacca) | 3:1 | Aurora: 12,58 |
| una voce su `bg`, `surface-1`, `surface-2` | 4,5:1 | Aurora, Personaggio su `surface-2`: sopra 4,5 |

**Sul riquadro del narratore** (#499), al suo pavimento, a 0,8 e opaco, sopra un mondo bianco e uno nero: tutto ciò che è disegnato direttamente sulla
superficie traslucida prende il colore da `Narrator:Ink(token, alfa, minimo)`: 4,5:1 per un testo (l'etichetta, Scarta, i pulsanti discreti, il canale),
3:1 per un segno (la barra e l'icona della voce, la linea del tempo, il bordo del chip). Un token che non ci arriva lascia il posto a un ripiego
(`accent-text` → `text-2` → `text-1`; `outline` → `text-3` → `text-2` → `text-1`; una voce → `text-1`), e `text-1` lo garantisce il pavimento.
Dall'opacità predefinita in su, la barra e l'icona di ogni voce tengono il loro colore nei tre temi.

**Sul mondo** (#385): il badge In pausa ha una base opaca e un bordo nel suo tono; l'anello del pulsante Parla è `outline` (`warn` in pausa), e in pausa
il pulsante sta al 90 %, mai sotto l'80: icona e bordo restano a 3:1 sopra un mondo bianco, grigio e nero.

Un test confronta i nomi dei token dei tre temi (parità), e `Tests/check_mockups.py` li confronta con `tools/mockup_lib.py`.

## 6. Le regole di Material 3, adattate ad AU

Accord §9 è il riferimento; questa sezione ripete ciò che serve a un passo e dice dove AU fa diversamente. Le misure sono in punti del gioco (i dp di M3).

### 6.1 Ruoli di colore

Ogni parte di un widget usa un **ruolo**, mai un token scelto a occhio. Un colore *on-...* va solo sul suo contenitore.

| Ruolo M3 | Token | Uso |
|---|---|---|
| surface | `bg` | la finestra principale, il corpo di una pagina, il riquadro del narratore |
| surface container lowest / low | `bg` / `surface-1` | card piene, barra del titolo, side sheet, barra di navigazione |
| surface container | `surface-2` | intestazioni di tabella, menu, campi |
| surface container high | `surface-3` | contenitori annidati, tooltip ricchi, dialog |
| surface container highest | `raised` | una card in evidenza, il binario dell'interruttore spento |
| on surface / on surface variant | `text-1` / `text-2` | testo e icone principali / testo secondario, etichette delle schede inattive, icone |
| *(AU e Accord)* | `text-3` | metadati (ore, conteggi), mai testo che si deve leggere per agire |
| outline / outline variant | `outline` / `border` (divisori `border-subtle`) | bordi dei controlli / divisori, card contornate, la finestra |
| primary / on primary | `accent` / `on-accent` | pulsante pieno, indicatore della scheda |
| *(Accord)* controllo attivo | `control-active`, con `surface-1` sopra | interruttore acceso, chip, segmento e card scelti, cursore, campo con il focus, Select aperto |
| primary come testo | `accent-text` | etichetta e icona della scheda attiva, colonna ordinata, pulsanti di testo, l'icona attiva della barra |
| secondary container / on secondary container | `secondary-container` / `on-secondary-container` | pulsante tonale, riga scelta |
| tertiary | `accent-2` | il secondo colore del gradiente del titolo con gli effetti |
| error / on error | `err` / `on-error` | errori, il badge delle cose da fare |
| inverse surface / inverse on surface | `inverse-surface` / `inverse-on-surface` | tooltip semplice, snackbar |
| scrim | `scrim` | dietro un dialog dentro la finestra principale |
| *(solo AU)* | `voice-*` | le voci del riquadro del narratore, del dialogo con l'NPC e del popup del romanticismo (sezione 2.3) |

### 6.2 Strati di stato

Uno **strato di stato** sta tra il contenitore e il contenuto, nel **colore del contenuto**, con un'opacità fissa: passaggio del mouse 8 %, focus 10 %,
pressione 10 %, trascinamento 16 %. Il disattivato non ha strato: il contenuto al **55 %** e il contenitore al 12 % di `text-1`, mai
tutto il controllo sbiadito. (Material 3 e Accord hanno il 38 % per il contenuto, che in Aurora scende a 2,2:1; AU tiene 3:1,
[#501](https://github.com/Finland6738/azeroth-unspoken/issues/501).) Uno strato alla volta. La
pressione rimpicciolisce anche il controllo a 0,97 (`Motion.Press`) se le animazioni sono accese. Nel codice (Accord §9.2): `Theme.STATE`,
`W.StateLayer(frame, token, opts)`, `W.SetState(strato, stato)`, `W.TrackState(frame, strato)`; lo strato di una texture la cui opacità la decide lo
stato si registra con `Theme.Ink` (nel gioco l'alfa di `SetVertexColor` e `SetAlpha` sono un solo valore). Sostituisce il passaggio del mouse bianco
di UI-ECO, che in Aurora non si vede, e dà uno stato al passaggio del mouse a ogni controllo che non l'ha (UI-AC1 ha `Theme.STATE` e `Theme.Ink`; UI-AC2
gli strati di ogni controllo e di ogni riga: [#507](https://github.com/Finland6738/azeroth-unspoken/issues/507)).

### 6.3 Forme

La scala di M3 **0, 4, 8, 12, 16, 28, piena** (`Theme.SHAPES`: `none`, `extra-small`, `small`, `medium`, `large`, `extra-large`, `full`;
`Theme.ShapeSlice(forma, "fill" | "ring")`). I raggi 18 e 20 disegnano la forma piena dei controlli alti 36 e 40 (`W.FullRadius`).

| Raggio | Componenti in AU |
|---|---|
| 0 | righe delle tabelle, divisori, barre |
| 4 | menu, tooltip semplici, campi di testo e l'editor della proposta, snackbar, riga scelta |
| 8 | chip, intestazioni delle tabelle, piccoli contenitori |
| 12 | card, la finestra principale, tooltip ricchi, il riquadro del narratore, la cronologia del narratore |
| 16 | il side sheet (il dettaglio di una persona) |
| 28 | dialog, il popup del romanticismo, i consensi |
| piena | pulsanti, pulsanti segmentati, badge, interruttori, lo strato di stato della barra, il disco del pulsante Parla |

**Controlli piatti (UI-AC2).** Dal 2026-12-02 Accord disegna campi, Select, menu e chip di scelta come **riquadri piatti di raggio 0** con quattro lati
pieni di pixel fisici interi (Accord §9.3, la sua issue #436), perché un anello morbido di 1 punto cade tra due pixel a una scala frazionaria. La tabella
qui sopra è la regola più vecchia: UI-AC2 ha preso quella nuova di Accord con i suoi widget (`Theme.Flat`, `Theme.Outline`, `Theme.LineWidth`; è la
proposta della sezione 11, domanda 10). Pulsanti, badge, interruttori e pulsante segmentato tengono la forma piena.

### 6.4 Ruoli tipografici

I ruoli e gli oggetti font di Accord (Accord §9.4), con **il pavimento di 12 punti di AU** (ADR 0058): dove Accord usa 10 o 11, AU usa 12.

| Ruolo M3 | Oggetto font | Accord | **AU** | Uso |
|---|---|---|---|---|
| headline small | `Display` (Orbitron) | 22 | 22 | il titolo "AZEROTH UNSPOKEN" nella barra del titolo |
| title large | `TitleLarge` (Outfit SemiBold) | 18 | 18 | titoli dei dialog, il nome della destinazione nella riga delle schede, il titolo del side sheet |
| title medium | `H1` | 16 | 16 | titoli delle card |
| title small | `H2`, `Tab` | 14 | 14 | etichette delle schede, titoli delle sezioni |
| body large | `BodyLarge` | 14 | 14 | testo lungo: una storia, una canzone, le pagine della procedura guidata |
| body medium | `Body`, `BodyMedium` | 13 | 13 | testo e celle delle tabelle |
| body small | `Small` | 11 | **12** | aiuto, note sotto la riga delle schede, tooltip |
| label large | `Button` | 13 | 13 | pulsanti, chip |
| label medium | `Eyebrow` | 11 | **12** | intestazioni delle colonne, sopratitoli |
| label small | `Th`, `MonoSmall` | 10 | **12** | badge, piccole etichette |

`Theme.TYPE_ROLES` lega un ruolo a un oggetto font; `Theme.Font`, `Theme.NewText` e `W.Text` accettano il nome di un ruolo o un id. Il riquadro del
narratore tiene la sua impostazione della dimensione del testo (`ui.narrator.fontSize`); un'impostazione della dimensione del testo per le altre
superfici ([#503](https://github.com/Finland6738/azeroth-unspoken/issues/503)) è una domanda aperta (sezione 11). I titoli in maiuscolo usano `NS.Upper`,
che conosce la lingua, mai `string.upper` su un testo con gli accenti ([#470](https://github.com/Finland6738/azeroth-unspoken/issues/470)).

### 6.5 Spaziatura, densità ed elevazione

- Una **griglia di 4 punti**: margine della pagina 16, spazio tra le card 12 (16 nella griglia delle Impostazioni), padding delle card 16.
- **Densità** −2 per tabelle, barre degli strumenti e menu: controlli e righe di tabella da 32 a 36. L'area di clic minima è **32 punti** (l'ADR 0058
  aveva 24); le icone da 24 del narratore stanno in pulsanti icona da 32.
- **Elevazione tonale**: i livelli sono contenitori di superficie, non ombre. Un'**ombra** solo per ciò che galleggia: la finestra principale, il
  riquadro del narratore e la sua cronologia, i menu, i dialog, i tooltip ricchi, il side sheet, i popup.
- Le **linee** sono di un pixel fisico (`Theme.Line`, rimisurate quando cambia la scala della finestra o dello schermo), mai una texture scalata a una frazione ([#470](https://github.com/Finland6738/azeroth-unspoken/issues/470)).

### 6.6 Componenti

| Componente | Misure (punti) | Colori e forma | Quando lo usa AU |
|---|---|---|---|
| **Schede** (primarie) | alte 48; indicatore di 3 sotto l'etichetta, arrotondato in alto, largo almeno 24; divisore di 1 sotto la riga; icona 20 | etichetta e icona attive `accent-text` (icona piena), inattive `text-2`; indicatore `accent`; strato di stato sulla scheda; niente bagliore né riempimento | le pagine di una destinazione (sezione 7) |
| **Pulsante pieno** | 40 (36 nelle barre degli strumenti), padding 24 (16 con un'icona) | `accent` / `on-accent`, forma piena; con gli effetti, il bagliore dell'accento | **una sola** azione principale per pagina o dialog: Invia nella barra della proposta, Ascolta nel dialogo con l'NPC, Fine nella procedura guidata |
| **Pulsante tonale** | come il pieno | `secondary-container` / `on-secondary-container` | azioni secondarie importanti, un pulsante ripetuto su ogni riga; il tipo predefinito |
| **Pulsante contornato** | come il pieno, bordo di 1 | bordo `outline`, etichetta `text-2` | alternative, Annulla |
| **Pulsante di testo** | 40, padding 12 | etichetta `accent-text`, nessun contenitore | azioni minori: Scarta, Salta, Chiudi accanto a un'azione |
| **Pericolo** *(AU, tenuto da UI-ECO)* | come il contornato | bordo ed etichetta `err`, mai un riempimento | un'azione che perde dati, e la conferma del suo Dialog |
| **Pulsante icona** | 40 (32 denso), icona 20 (24 nel narratore) | icona `text-2`, strato di stato rotondo, un tooltip con il suo nome | chiudi, pausa, cronologia, nascondi, aiuto |
| **Chip filtro** | 32, padding 16 (8 con un'icona), icona 18 | spento: bordo `outline`, etichetta `text-2`; acceso: `control-active`, senza bordo, **spunta** a sinistra, etichetta `surface-1`; raggio 8 (oggi in Accord: piatto) | i filtri delle Relazioni (tipo, etichetta) |
| **Pulsanti segmentati** | 32 (40 fuori dalle barre), bordo 1 | il segmento scelto `control-active` con la spunta, scritta in `surface-1`; forma piena; ogni segmento tiene il posto della spunta | **scelte** esclusive da 2 a 5 parole brevi: tema, font, visione dei colori, profondità, forme letterarie; mai per navigare |
| **Select** (menu) | campo 32, menu largo da 112 a 280 (quanto il suo campo), righe 32, al massimo 5 righe poi una barra di scorrimento | `surface-2`, raggio 4, ombra; la voce scelta con la spunta | una scelta di più di cinque voci o di parole lunghe: lingua, modalità della chat, canale, pausa, velocità di lettura, combattimento, nome; sostituisce i pulsanti che girano solo in avanti ([#491](https://github.com/Finland6738/azeroth-unspoken/issues/491)) |
| **Campo di testo** | 40 (36 denso), raggio 4 | bordo `outline`, al focus 2 punti `control-active` (`rr_ring2_4`) | ricerca, una nota, un nome, l'editor della proposta (con il contatore dei byte) |
| **Area di testo** | come il campo, più righe | la stessa | una nota più lunga; la casella di esportazione di sola lettura con Ctrl+C |
| **Card** | padding 16, raggio 12; un titolo in title medium con la sua icona in `accent-text` | piena `surface-1`, contornata `bg` + `border`; la riga di luce in cima nei temi scuri | i gruppi di una pagina (Impostazioni, Anima, Informazioni) |
| **Tabella** (DataTable) | righe 32 (36 con un pulsante, 44 con due righe), intestazione 32 | intestazione `surface-2` raggio 8, label medium `text-3`, colonna ordinata `accent-text` con la freccia; strato al passaggio 8 % di `text-1`; riga scelta `secondary-container` | ogni elenco a colonne (sezione 6.7) |
| **Side sheet** | largo fino a 400, padding 24, intestazione 72 | `surface-1`, raggio 16, ombra | il dettaglio di una persona accanto all'elenco delle Relazioni |
| **Dialog** | largo da 280 a 560 (un testo lungo o un'esportazione possono essere più larghi), padding 24, 8 tra i pulsanti | `surface-3`, raggio 28, `scrim` dietro (solo dentro la finestra principale); titolo in title large; la conferma a destra, Annulla contornato | ciò che non si annulla, i consensi, le esportazioni |
| **Tooltip semplice** | alto almeno 24, padding 8 | `inverse-surface` / `inverse-on-surface`, raggio 4, body small | una riga breve: il nome di un'icona, un suggerimento |
| **Tooltip ricco** | padding 16 | `surface-3`, raggio 12, ombra; titolo `accent-text` | più righe: il pulsante Parla, una riga del diario |
| **Badge** | piccolo: un punto di 6; grande: alto 16, padding 4, largo al massimo 34 | `err` / `on-error`, forma piena | cose da fare (persone in attesa); un'etichetta di stato (In pausa, una fonte) è lo stesso widget nel suo tono al 16 % con la parola |
| **Interruttore** | binario 40 × 20 in un'area di clic 40 × 32; maniglia 12 spento, 14 acceso | acceso: binario `control-active`, maniglia `surface-1`; spento: binario `raised`, bordo 2 `outline`; la `pill` intera, mai a 9 sezioni; accanto la parola *sì* o *no* | ogni impostazione sì/no, in un solo modo ([#493](https://github.com/Finland6738/azeroth-unspoken/issues/493)) |
| **Cursore** | binario 4, maniglia 20, valore in mono `accent-text`, "-" e "+" | binario una linea sottile in `outline`, parte piena spessa il triplo in `control-active`: in Aurora nessuna coppia di colori è a 3:1 fra loro e dalla finestra, quindi li distingue lo spessore (#501) | intensità, opacità, i tratti dell'anima |
| **Barra di avanzamento** (ThinBar) | binario 4 | `accent` (o una voce) su `surface-3` | la linea del tempo del narratore, il numero di tratti scelti |
| **Snackbar** | 380 × 48, raggio 4 | `inverse-surface` / `inverse-on-surface`; nessun segno colorato del tono | l'esito di un'azione (sezione 6.9) |
| **Skeleton** | come il contenuto | `surface-3`, raggio 4, una pulsazione lenta (anche con le animazioni spente) | una pagina mentre le sue righe si costruiscono (il diario di un personaggio di lunga data) |
| **Pulsante lucido** | 30 / 36 / 44, la pillola con lucido e bordo | tipi `primary` (`accent` / `on-accent`, anello `neon`) e `tonal` | solo dove lo chiede il proprietario (sezione 11) |
| **Divisore** | 1 | `border-subtle` (`border` sulla barra) | righe, sezioni |

Non si usano in AU: il FAB e il pulsante elevato (come in Accord), il segno di classe, i riquadri degli avvisi di Accord.

### 6.7 Tabelle ordinabili

- **Ogni elenco a colonne** è una `W.DataTable` con l'intestazione. Un clic ordina crescente, un secondo decrescente; la colonna ordinata ha la freccia e
  `accent-text`; i valori vuoti vanno **in fondo** nei due versi; a parità resta l'ordine dato dalla pagina. Una colonna che non ha senso ordinare
  (pulsanti) non ha clic né freccia.
- L'ordine scelto si ricorda **per personaggio e per tabella** (`AzerothUnspokenCharacterDB.ui.tableSort[<tabella>]`); una tabella può dare un primo
  ordine (Relazioni: ultimo incontro, il più recente prima).
- **Le pagine che sono testo, non elenchi** (una storia, una canzone aperta: oggi `plain`) sono **fogli** (`W.Sheet`, una pagina di testo che scorre),
  letti nel loro ordine, senza intestazione e senza ordinamento. Un elenco di card senza colonne ha un menu **Ordina per** (`W.SortMenu`).
- Una tabella vuota mostra l'icona della sua pagina (32, `text-3`) con una frase e, dove c'è un passo ovvio, un pulsante tonale (`emptyIcon`,
  `emptyAction`).
- Una colonna di **nomi** (`name`, `who`...) è larga almeno quanto 30 caratteri del font Body (`W.NameWidth()`).
- La tabella è quella di Accord: **un pool proprio di righe** che scorre con la rotella, con un indicatore sottile della posizione; sostituisce i tre
  motori di AU (ScrollBox, FauxScrollFrame, pool), così si comporta allo stesso modo su ogni client. Nessuna regione nasce durante un aggiornamento.

### 6.8 Icone: Material Symbols

- Ogni icona dell'interfaccia propria di AU viene da **Material Symbols Rounded** (Google, **Apache 2.0**, compatibile con GPL-3.0; il testo della
  licenza in `Media/symbols-LICENSE.txt`, citata in `docs/third-party.md` e nella pagina Informazioni), **vuota** di norma e **piena** per lo stato
  attivo (la destinazione e la scheda attive, un chip acceso).
- **Un solo atlante**, `Media/symbols.tga`, con i soli glifi che AU usa, costruito da uno strumento adattato da `tools/make_icons.py` di Accord a partire
  dal font variabile ufficiale (`google/material-design-icons`, un commit fissato e uno SHA-256, scaricato in `tools/.cache/`, mai distribuito), peso
  400, grado 0, dimensione ottica 24, celle di 48 px. Il vecchio foglio disegnato a mano `Media/icons.tga` non c'è più; `Assets.IconCoords(nome, piena)`
  prende solo i nomi di Material Symbols (quelli vecchi, nella tabella della sezione 9.3, sono usciti dal codice).
- **Misure**: 24 sulla barra di navigazione, 20 in schede e pulsanti, 18 in chip e menu, 14 dentro una riga di testo, 12 la freccia dell'ordinamento;
  i pulsanti icona del narratore e la ruota delle emote tengono 24.
- **Le icone del gioco** restano dove dicono una cosa del gioco (gli incantesimi di `/au cast`, nessuna nell'interfaccia di oggi).
- Un'icona sola, senza testo, ha **sempre** un tooltip con il suo nome.
- **Un nome, un'icona** (`ui-icons.md` di Accord): la stessa parola ha la stessa icona ovunque in AU, e un'icona ha un solo significato. Dove AU ha un
  significato in comune con Accord prende l'icona di Accord (`history`, `location_on`, `flag`, `schedule`, `list`, `person_search`, `tune`, `info`,
  `settings`, `favorite`, `share`, `edit`, `delete`, `close`, `check`, `chat`, `content_copy`, `file_export`, `search`). La mappa della sezione 7 è
  l'elenco dei nomi di AU; [ui-icons.it.md](ui-icons.it.md) (con il suo gemello inglese) è il riferimento, icona per icona, e `Tests/check_media.py` lo
  confronta con l'atlante e con il codice, come fa Accord.
- Lo strumento dell'atlante ha controllato ogni nome sul font (UI-AC2): il font li ha tutti, quindi nessun nome è stato sostituito.

### 6.9 Snackbar al posto dei toast fissi

Gli esiti di un'azione (un ricordo dimenticato, una persona aggiunta, il profilo neutro, un'esportazione selezionata) li dice una **snackbar** (`W.Snackbar`
di Accord): 380 × 48 in basso a destra della finestra principale, `inverse-surface` con `inverse-on-surface`, raggio 4, una dissolvenza in entrata e in
uscita. Sostituisce il `W.Toast` di UI-ECO, che restava 4 secondi fissi ovunque fosse il mouse. **Adattamento di AU** ([#507](https://github.com/Finland6738/azeroth-unspoken/issues/507)):
4 secondi per una riga breve e 6 da 60 caratteri, **il tempo si ferma mentre il mouse è sopra**, e un pulsante icona per chiuderla. Un esito che conta
dopo non sta mai solo in una snackbar: anche la pagina mostra il nuovo stato. I riquadri degli avvisi sullo schermo di Accord (§9.12) non si prendono:
i messaggi sullo schermo di AU sono il narratore.

### 6.10 Pagine delle Impostazioni a tutta larghezza

Ogni pagina della destinazione Impostazioni mette le sue **card in colonne che riempiono la larghezza** (Accord §9.13, `View.Grid`): tre colonne da
1292 punti di pagina, due da 856, una sotto (il pannello Impostazioni del client, sezione 7.6). Nessuna colonna più stretta di 420 quando sono due o
più; 16 punti tra le card; ogni card va nella colonna più corta, in ordine; la disposizione si rifà quando la pagina cambia misura. Un'etichetta e un
controllo che non stanno affiancati vanno uno sopra l'altro. La pagina Informazioni si ferma a due colonne.

### 6.11 Cosa non si prende

Da M3 (come in Accord §9.7): i colori dinamici e la palette di base, Roboto, le aree di clic da 48 e le righe di lista da 56, il movimento a molla
(restano le dissolvenze brevi di `Motion`, da 100 a 320 ms, spente con *Animazioni*), il pulsante elevato e il FAB. Da Accord: ciò che elenca la
sezione 4, e il testo sotto i 12 punti.

## 7. Navigazione e la mappa delle destinazioni

Decisione 1 del proprietario del 2026-12-08: **una sola finestra principale come quella di Accord** per Diario, Relazioni, Anima, Impostazioni e
Informazioni; la finestra dei messaggi del narratore resta separata; il dialogo con l'NPC, la ruota delle emote, il popup del romanticismo, i
consensi e la procedura guidata restano popup.

### 7.1 La finestra principale

- Una finestra, `AzerothUnspokenWindow`, sul guscio FDCP della sezione 2.1: la barra del titolo di 52 punti (il logo tondo dell'addon, "AZEROTH
  UNSPOKEN" in Orbitron, il sottotitolo mono con la versione, il pulsante icona di chiusura), raggio 12, `bg`, anello, ombra, si sposta, Esc la chiude
  (`UISpecialFrames`; un Dialog aperto sopra prende Esc per primo, come oggi).
- **Misura** (proposta): 1040 × 700 di norma, mai più grande dello schermo; almeno 760 × 520, al massimo 1600 × 1000; si ridimensiona con la
  maniglia `south_east` in basso a destra (area di clic 24 × 24). La scala è l'attuale `ui.windowScale` (da 0,8 a 1,5, #182). 1040 lascia una
  pagina di circa 940 punti: due colonne di card delle Impostazioni.
- **Posizione**: il centro e la misura della finestra si salvano per personaggio e la finestra resta sempre tutta sullo schermo (`Window.ClampCenter`
  di Accord, correzione del 2026-11-29). La prima volta prende il posto che il giocatore aveva dato alla finestra del Diario (o, se non c'è, a quella
  delle Relazioni, poi a quella dell'Anima); le voci vecchie poi si tolgono.
- `Windows.lua` tiene il riquadro del narratore fuori dalla sua strada, come oggi per le finestre separate, e porta ancora sopra la cronologia del
  narratore e la procedura guidata.

### 7.2 Livello 1: la barra di navigazione

Una **barra di navigazione** verticale a sinistra (Accord §9.11): larga 64 punti con **le sole icone** di norma, elementi alti 56, icona 24 (vuota,
`text-2`; la destinazione attiva **piena in `accent-text`**, senza indicatore dietro), uno strato di stato tondo di 40 solo sotto il mouse, il nome in
un tooltip semplice a destra. *Impostazioni → Aspetto → Nomi nella barra laterale* (spento di norma, `ui.railLabels`) mostra i nomi sotto le icone, larga 88 (ai nomi italiani servono).
I badge di M3 su un elemento: la somma dei conteggi delle sue pagine. **Impostazioni** e **Informazioni** stanno in fondo, sotto un divisore di 1 punto
in `border` rientrato di 16. Un clic apre la pagina della destinazione vista per ultima, altrimenti la prima.

### 7.3 Livello 2: la riga delle schede

In cima al contenuto, **una sola riga** uguale in ogni destinazione: il nome della destinazione in title large, poi le **schede primarie** delle sue
pagine (alte 48, un'icona da 20 ciascuna, piena sulla pagina aperta), e a destra ciò che la pagina offre (la casella di ricerca di un elenco). Una
destinazione con una sola pagina mostra solo il nome. Quando la riga è corta si stringono prima gli spazi, poi vanno via le icone, poi le ultime
schede vanno dietro **Altro**. **Nessun terzo livello**: le sotto-categorie sono filtri (chip) o un menu, il controllo segmentato serve solo per le
scelte. La nota di una pagina (oggi la `note` di una scheda del diario, come "Solo di questa sessione: si dimenticano alla chiusura.") è una riga di body small
`text-2` sotto la riga.

### 7.4 Le destinazioni e le loro pagine

La chiave di una pagina è `destinazione:pagina`, quella che si ricorda per personaggio e che si passa a `Open`. I nomi delle icone sono di Material
Symbols (sezione 6.8).

| Destinazione (id, icona della barra) | Pagina (scheda, chiave, icona) | Contenuto, e che cos'era | Azioni principali (icone) |
|---|---|---|---|
| **Diario** (`journal`, `history_edu`) | Ricordi, `journal:memories`, `history` | la scheda *Ricordi* di `AzerothUnspokenJournal` | fissa `push_pin`, elimina `delete`, esporta `file_export`, dimentica tutto `delete_sweep` |
| | Luoghi, `journal:places`, `location_on` | scheda *Luoghi* | dimentica un luogo `delete` |
| | Fatti, `journal:flags`, `flag` | scheda *Flag* (rinominata, #497) | togli `close` |
| | Sessione, `journal:session`, `schedule` | scheda *Sessione* (nota: solo questa sessione) | |
| | Storie, `journal:stories`, `auto_stories` | scheda *Storie*: un foglio, letto in ordine (sezione 6.7) | le scelte della storia `check` |
| | Canzoniere, `journal:songbook`, `queue_music` | scheda *Canzoniere*: una tabella dei pezzi; una canzone aperta è un foglio | impara, silenzia, preferito `star`, condividi `share` |
| **Relazioni** (`relations`, `handshake`; badge: persone in attesa) | Elenco, `relations:list`, `list` | la finestra `AzerothUnspokenRelations`, scheda *Relazioni*: chip filtro per il tipo (NPC, Giocatori) e per l'etichetta, la ricerca a destra della riga, una tabella ordinabile; il **dettaglio di una persona** in un side sheet accanto (sezione 6.6) | nota `edit`, dimentica le osservazioni `delete`, togli la persona `person_off`, esporta `file_export` |
| | Persone incontrate, `relations:people`, `person_search` (badge: suggerimenti e domande d'identità in attesa; oggi "(n)" nel nome) | scheda *Persone incontrate*: la casella del nome e la tabella | aggiungi `person_add`, scarta `close` |
| | Opzioni, `relations:options`, `tune` | scheda *Opzioni*: i consensi e gli interruttori del modulo, in card per argomento | (dimentica tutto è nell'elenco) |
| **Anima** (`soul`, `psychology`) | una pagina, `soul` | la finestra `AzerothUnspokenProfile`: le card *Archetipo e tratti* (cursori, il badge della fonte con la sua parola, la barra sottile dei tratti scelti, voce interiore, cultura) e *Argomenti da evitare*, nella griglia della sezione 6.10 | profilo neutro `restart_alt` (chiede con un Dialog) |
| **Impostazioni** (`settings`, `settings`; in fondo) | Generale, `settings:general`, `tune` | la sezione *Generale* del pannello Impostazioni del client (`UI/SettingsFrame.lua`); i suoi pulsanti che aprono Diario, Relazioni e Anima vanno via (lo fa la barra), *Riapri la procedura guidata* resta | |
| | Aspetto, `settings:appearance`, `palette` | sezione *Aspetto*: tema (segmentato, tre), **visione dei colori** (segmentato, sezione 8), effetti neon, animazioni, font, scala delle finestre, nomi nella barra, ripristina le posizioni delle finestre | ripristina `refresh` |
| | Chat, `settings:chat`, `chat` | sezione *Chat*: modalità, canale, combattimento come menu Select (#491) | |
| | Narratore, `settings:narrator`, `record_voice_over` | sezione *Narratore* | |
| | Ruota delle emote, `settings:wheel`, `mood` | sezione *Ruota delle emote*: spicchi, etichette, preset, il tasto | assegna `keyboard` |
| | NPC, `settings:npcs`, `forum` | il dialogo con gli NPC (era in *Narratore*) e la sezione *Romanticismo* (ADR 0061), con l'asse attrazione che le serve | |
| | Moduli, `settings:modules`, `extension` | sezione *Moduli* | |
| | Privacy, `settings:privacy`, `privacy_tip` | sezione *Privacy*: i consensi (due passi, il loro stato a parole) | |
| **Informazioni** (`info`, `info`; in fondo) | una pagina, `info` | la sezione *Informazioni*: i crediti a Finland e alla community NEBULA con il logo della community (scuro in Nebula e Accord, chiaro in Aurora), la licenza, l'avviso di fan-made, **Ko-fi** in una casella di sola lettura da copiare (l'unico link); al massimo due colonne | copia `content_copy` |

Le otto pagine delle Impostazioni sono le nove sezioni di oggi meno *Informazioni*, che diventa una destinazione a sé; raggrupparle in schede risponde a
[#492](https://github.com/Finland6738/azeroth-unspoken/issues/492). Ogni card di una pagina delle Impostazioni ha la sua icona in `accent-text` prima del titolo.

**Le due schede prestate al diario.** Oggi `RelationsFrame.lua` aggiunge al Diario due schede, *Relazioni* e *Persone incontrate*, che ripetono in breve
la finestra delle Relazioni. Nella finestra principale la destinazione Relazioni è a un clic, quindi **non si riportano** (proposta; i dati e ogni
azione restano in Relazioni > Elenco e Persone incontrate). La sezione 11 lo chiede al proprietario.

**Costruito in UI-AC3**: `UI/MainWindow.lua` (la finestra), `UI/Shell.lua` (la barra, la riga, le pagine), `UI/Widgets/Form.lua` (la disposizione). Dove è
diverso dalle sezioni qui sopra, e perché:

- **Le pagine delle Impostazioni** sono Generale, Aspetto, Narratore, Chat, **NPC**, Ruota delle emote, Moduli, Privacy: la ruota viene dopo ciò che si usa di
  più, e *NPC* ha il dialogo con gli NPC e il romanticismo, con l'asse attrazione come prima riga della card del romanticismo, perché nulla
  diceva dove fosse (#492). Il nome del personaggio è in Generale, il Bardo e il tempo tra le frasi in Narratore.
- **Ogni card è un modulo**: un nome accanto al suo controllo, o sopra se i due non ci stanno, così una pagina segue la larghezza della finestra, la lingua e
  la dimensione del testo. Una scelta i cui segmenti non stanno nella card lì è un menu (`W.Options`).
- **Le opzioni che si raggiungevano solo con un comando, o con nulla,** hanno un controllo (#494): storie insieme, la proposta del dialogo con l'NPC, il silenzio
  fuori dal personaggio, le emote tra asterischi, l'editor con un clic, la probabilità di ogni momento, gli incantesimi esclusi, i pacchetti di frasi,
  i limiti della chat, le frasi prima di ripetersi, la lunghezza della cronologia.
- **La scala** è quella del giocatore o, dove la finestra più piccola non starebbe nello schermo, la più grande che ci sta (al 150 % su uno schermo di 1024 × 768,
  il 135 %); le Impostazioni lo dicono. Nessuna pagina è mai più stretta di quanto danno 760 × 520. La stessa regola vale per la procedura guidata. La
  finestra si trascina con il movimento del puntatore, non con `StartMoving` del client, come in Accord; una misura salvata più grande dello schermo
  si mostra più piccola e resta salvata, come in Azeroth Threatwarden.
- **La posizione** si salva come centro, nelle unità dello schermo, con la misura quando il giocatore l'ha cambiata: `windows.AzerothUnspokenWindow = {
  "CENTER", "CENTER", x, y, w =, h = }`. Le voci vecchie si leggono e si tolgono la prima volta che la finestra si apre; una rovinata si toglie e basta.
- **Il narratore** va sotto, sopra, a sinistra o a destra della finestra. Se non c'è posto da nessun lato la finestra gli dà una **striscia tutta sua sul suo
  bordo inferiore**, a destra della barra: la pagina si accorcia finché il riquadro è sullo schermo ([#377](https://github.com/Finland6738/azeroth-unspoken/issues/377)). La cronologia del narratore si apre sopra la finestra.
- **Il dettaglio di una persona** è il side sheet, accanto all'elenco da 840 punti di pagina e sopra di esso sotto quella misura. Accanto al pannello, e in una
  finestra piccola, la tabella toglie le colonne che contano meno; il tooltip di una riga dice tutto.
- **La ricerca** dell'elenco sta con i suoi filtri, non nella riga delle schede: in italiano, e alla misura più piccola, la riga non ha posto.
- **Il testo da copiare** è un dialog con un solo frame per ogni esportazione e rapporto (`AzerothUnspokenExport`); aperto a finestra chiusa, si porta via la finestra.
- **La barra del titolo** ha la pausa del narratore (#490), e il suo badge dice *In pausa*.
- **Le impostazioni del client** hanno le pagine in una colonna, fatte quando si mostrano la prima volta; Informazioni è una di loro.
- Quattro glifi completano l'atlante: `format_size`, `speed`, `badge`, `library_books` (100 celle su 100).
- *Non fatto*: il pulsante `help` di una pagina (di Accord), uno Skeleton (nessuna pagina aspetta nulla), `W.SortMenu` (nessun elenco senza colonne).

### 7.5 Le finestre separate e i popup

| Pezzo (nome globale) | Che cosa resta | Nuovo aspetto in UI-AC4 (e correzioni) | Icone | Si apre con |
|---|---|---|---|---|
| Riquadro del narratore (`AzerothUnspokenNarrator`) | un frame separato sopra il mondo, mai dentro la finestra principale | raggio 12, la sua opacità e il suo pavimento (sezione 2.3, pavimento di Accord 0,62), pulsanti icona da 24 in 32, il tempo come ThinBar, la barra della proposta: il canale come menu Select (#491), *Scarta* di testo, *Un'altra*, *Modifica* e *In chat* contornati, *Invia* l'unico pulsante pieno; l'editor un campo di testo con il contatore dei byte e l'anello di focus di 2 punti; contrasto del narratore nei tre temi ([#499](https://github.com/Finland6738/azeroth-unspoken/issues/499)) | pausa `pause` / `play_arrow`, cronologia `history`, nascondi `visibility_off`, canale `forum` | il narratore stesso; tasti AZEROTHUNSPOKEN_REROLL, _DISCARD, _EDIT, _CHANNEL, _PAUSE |
| Cronologia del narratore (`AzerothUnspokenNarratorHistory`) | separata, Esc la chiude | la stessa superficie (almeno 0,8), un pulsante icona per chiudere | `history`, `close` | `/au narrator history`, tasto AZEROTHUNSPOKEN_HISTORY, il pulsante cronologia del riquadro |
| Pulsante Parla (`AzerothUnspokenButton`) | separato, si trascina con il tasto destro | il disco di 36 punti (forma piena) con il logo dell'addon (`logo_64`, a colori, mai tinto, dentro una fascia del disco di 1 punto; lo stato è nell'anello e nell'alone: `outline` a riposo, accento al passaggio del mouse, accento e alone mentre una proposta aspetta, `warn` e logo grigio in pausa), un tooltip ricco di ciò che fa un clic, il badge *In pausa* (tono `warn` con la parola); un menu rapido delle destinazioni ([#488](https://github.com/Finland6738/azeroth-unspoken/issues/488): **costruito in UI-AC3**, con un clic destro; Maiusc e un clic sinistro mettono in pausa) | `ink_pen` | sempre sullo schermo (`/au button`); tasto AZEROTHUNSPOKEN_SPEAK |
| Dialogo con l'NPC (`AzerothUnspokenDialogue`) | un popup, **senza Esc** (ADR 0020) | una card di raggio 12 con ombra, la barra d'accento dell'NPC in `voice-npc`, il badge *dialogo ambientale dell'addon*, le risposte come pulsanti tonali con il loro numero e tasto, *Ascolta* l'unico pulsante pieno, una risposta di corteggiamento con `favorite` in `voice-romance` | `forum`, `favorite` | tasti AZEROTHUNSPOKEN_NPC e da _ANSWER1 a _ANSWER5; `/au talk test` |
| Popup del romanticismo (`AzerothUnspokenRomance`) | un popup, Esc è *Non ora* | la forma del dialog (raggio 28, `surface-3`), senza velo (sta sopra il mondo), barra, etichetta e cuore in `voice-romance`, un pulsante pieno | `favorite` (piena) | un momento del romanticismo (ADR 0061) |
| Procedura guidata (`AzerothUnspokenWizard`) | una finestra popup con la sua barra del titolo | l'indicatore dei passi come schede primarie numerate (serve a navigare, quindi non un controllo segmentato), la lingua un elenco, le risposte e i consensi card, *Indietro* contornato, *Avanti* / *Fine* pieni, *Salta* di testo; Esc fa ciò che fa *Salta*, anche nei suoi dialog ([#452](https://github.com/Finland6738/azeroth-unspoken/issues/452)) | `school` | primo avvio; `/au wizard`; Impostazioni > Generale > *Riapri la procedura guidata* |
| Consensi | dialog della procedura guidata, di Impostazioni > Privacy e di Relazioni > Opzioni | dialog di M3 (raggio 28, `scrim` sulla finestra che li ospita, title large), il testo di 12 o più, due passi, lo stato a parole, Esc annulla ([#452](https://github.com/Finland6738/azeroth-unspoken/issues/452)) | `privacy_tip` | l'interruttore o la card del consenso |
| Ruota delle emote (`AzerothUnspokenEmoteWheel`, ADR 0059) | un popup, `FULLSCREEN_DIALOG`, non prende mai il mouse | le icone dall'atlante (sezione 9.3), la didascalia che nomina l'emote accesa ([#469](https://github.com/Finland6738/azeroth-unspoken/issues/469)); lo spicchio acceso tiene `accent` / `on-accent` | `Emotes.ICONS`, tradotte | tasto AZEROTHUNSPOKEN_WHEEL (tenuto) e _WHEEL_NEXT |
| Esportazione del diario (`AzerothUnspokenJournalExport`) | **andata via**: un Dialog largo della finestra principale (`AzerothUnspokenExport`) con un'area di testo di sola lettura e il suggerimento Ctrl+C | fatto in UI-AC3 | `file_export` | `/au journal export`, `/au relationships export`, i pulsanti Esporta |

**Costruito in UI-AC4**, ogni riga della tabella, nei tre temi e nelle modalità della visione dei colori. Dove è diverso dalla tabella, e perché:

- **La dimensione del testo** ([#503](https://github.com/Finland6738/azeroth-unspoken/issues/503)): il nome della voce, la sua icona, i tre pulsanti, la barra della proposta, l'editor con il contatore e la cronologia
  seguono la dimensione che il giocatore ha dato al narratore (da 12 a 28); le risposte, i tasti e i pulsanti del dialogo con l'NPC seguono quella del dialogo (da 12 a 24), e così la
  finestra del romanticismo, che nasce da lì. La guida tiene la sua: per lei c'è la scala delle finestre.
- **La barra non si sovrappone mai** ([#468](https://github.com/Finland6738/azeroth-unspoken/issues/468)): ciò che non sta in una riga va su una riga sopra (`W.FlowEnd`), con le parole e non con le sole icone. Alla dimensione solita basta una riga
  in tutte e due le lingue. Il contatore dell'editor è sotto il campo, a destra, dove lo mette Material 3.
- **Il canale** è un menu dei canali che si possono usare adesso; chiuso, mostra il comando. Sceglierne uno non invia nulla. Mentre è aperto la proposta aspetta.
- **Lo strato del riquadro** ([#375](https://github.com/Finland6738/azeroth-unspoken/issues/375)): sempre `MEDIUM`, sotto il menu del gioco, le sue finestre di conferma e la mappa, anche con una proposta. Solo mentre una finestra dell'addon è aperta, e il riquadro
  ha una proposta o la striscia della finestra, va nello strato di quelle finestre (`HIGH`) e resta sopra di loro.
- **I consensi** sono il Dialog del kit sopra la finestra in cui è il giocatore (la guida, la finestra principale), o una card senza velo quando vengono da un comando; lo
  `StaticPopup` del client, che è condiviso, non si usa più per loro ([#448](https://github.com/Finland6738/azeroth-unspoken/issues/448), [#452](https://github.com/Finland6738/azeroth-unspoken/issues/452)). Il primo paragrafo dell'avviso è il titolo; una riga sotto dice a parole che è
  spento e perché *Attiva* aspetta; una domanda alla volta; Esc, Annulla, 30 secondi, un'altra pagina o un combattimento la annullano.
- **Il dialogo con l'NPC** è largo 420 (prima 380) e le risposte iniziano da sinistra, così una lunga si legge come un testo; il tasto assegnato a una risposta è alla sua destra. *Chiudi* è un pulsante di solo testo.
  *Posizione bloccata* è un'impostazione, e *Riposiziona le finestre* lo comprende ([#454](https://github.com/Finland6738/azeroth-unspoken/issues/454)); `output.npcDialogues`, che nulla poteva cambiare, non c'è più.
- **La finestra del romanticismo** ha un `surface-3` opaco, non l'opacità del narratore: è un dialogo. Il nome dell'NPC è il suo titolo.
- **L'ultima pagina della guida** ([#489](https://github.com/Finland6738/azeroth-unspoken/issues/489)) presenta ogni tasto con la sua parte dell'addon, la sua icona e il tasto assegnato adesso, e il Bardo.
  La lingua non vuole un ricaricamento da LANG-3.
- **La ruota delle emote** ([#504](https://github.com/Finland6738/azeroth-unspoken/issues/504), [#469](https://github.com/Finland6738/azeroth-unspoken/issues/469)): la didascalia resta sullo schermo con lei; cresce fino a un raggio di 200 per i nomi lunghi e un nome di due parole prende due righe; un
  nome che ancora non ci sta è intero nella didascalia. Il nome del preset ha una superficie sua. *Premi e scegli* (`ui.wheel.mode`, spento di base) è il solo modo in cui
  prende il mouse, sopra il suo disco, e, fuori dal combattimento, i tasti da 1 a 9 e 0. La levetta destra di un controller è letta, mai presa. Nella visuale libera la ruota chiede
  al client di terminarla.
- **Lo spicchio sotto il mouse** (proprietario, 2026-12-14) è colorato per intero, in `accent` dal centro al bordo (da `wedge_4` a `wedge_12`, girato al suo posto), al posto del riquadro dietro
  l'icona e del suo bagliore. L'emote scelta tiene un segno tondo di 38 dietro l'icona (`accent` con `on-accent`, al contrario sullo spicchio colorato): per 0,35 s prima che la ruota se ne vada (non con le
  animazioni spente) e le volte dopo che si apre, fino alla fine della sessione. Non si salva nulla. Le fette non portano un numero
  (proprietario, 2026-12-14): i tasti da 1 a 9 e 0 contano dall'alto, in senso orario.
- Le icone della ruota sono quelle di UI-AC2: non serviva un glifo più vicino, quindi l'atlante non è cambiato.
- `W.FlatButton` e `W.FitButton` non ci sono più. Il kit ha in più `W.WideButton`, `W.FlowEnd`, `W.ControlHeight`, `W.SetFontSize`, `:SetTextSize` su pulsante, Select e badge,
  e un Dialog con `icon`, `note`, `ready`, `delay`, `expires` e `free`.
- *Non fatto*: la domanda di ricaricare dopo un cambio di lingua è ancora la finestra del client (non è un consenso); gli spicchi 11 e 12 della ruota non hanno un tasto numerico (nessun
  tasto ha lo stesso nome su tutte le tastiere).

### 7.6 Comandi, tasti e il pannello Impostazioni del client

| Comando o tasto | Oggi apre | Dopo UI-AC3 apre |
|---|---|---|
| `/au journal`, tasto AZEROTHUNSPOKEN_JOURNAL | la finestra del Diario (apri/chiudi) | la finestra principale sul Diario, la sua ultima pagina (apri/chiudi: la chiude se il Diario è la destinazione aperta) |
| `/au stories journal` | il Diario sulle Storie | Diario > Storie |
| `/au songbook` | il Diario sul Canzoniere | Diario > Canzoniere |
| `/au relationships`, `/au rel`, `/au relations` | la finestra delle Relazioni (apri/chiudi) | Relazioni, la sua ultima pagina (apri/chiudi) |
| `/au soul` | la finestra dell'Anima (apri/chiudi) | Anima (apri/chiudi) |
| `/au options`, `/au settings` | il pannello Impostazioni del client | Impostazioni, la sua ultima pagina (Generale la prima volta) |
| `/au about` | il pannello Impostazioni, sulla sezione Informazioni | Informazioni (i crediti vanno in chat se non si può costruire nessuna finestra, #365) |
| `/au about chat`, `/au wizard`, `/au narrator history`, `/au talk test` | come oggi | come oggi |
| gli altri tasti (parla, un'altra, scarta, modifica, canale, pausa, cronologia, NPC, risposte, ruota) | come oggi | come oggi |

- UI-AC3 aggiunge le parole che nomina l'issue #532: *settings* per il comando `options` e *relations* per `relationships`, così, con `journal`,
  `soul` e `about`, ogni destinazione ha un comando con il suo nome. Sono in inglese in ogni lingua, come ogni comando (ADR 0023).
- **Tasti** (costruiti in UI-AC3, senza tasto di norma): AZEROTHUNSPOKEN_RELATIONS, AZEROTHUNSPOKEN_SOUL e AZEROTHUNSPOKEN_SETTINGS, con i nomi nelle
  cartelle di lingua (ADR 0063).
- `/au journal` si apre anche con la memoria spenta: la pagina si può leggere, e ci sono le storie e il canzoniere ([#460](https://github.com/Finland6738/azeroth-unspoken/issues/460)).
- `NS.OpenSettings` apre la destinazione Impostazioni; anche il pulsante *Opzioni* della procedura guidata porta lì.
- **Il pannello Impostazioni del client** (Menu di gioco > Opzioni > AddOn > Azeroth Unspoken) resta, come quello di Accord: le stesse pagine delle
  Impostazioni, **in una colonna**, con un selettore delle pagine in alto (non ha la riga delle schede) e un pulsante che apre la finestra principale.
  Anche Informazioni è una pagina lì.

## 8. Visione dei colori

Decisione 3 del proprietario del 2026-12-08: **esattamente come Accord** (Accord §10). Un'impostazione a parte dal tema, *Impostazioni → Aspetto →
Visione dei colori*, salvata per account (`ui.vision`), applicata subito senza `/reload`: `Theme.ApplyVision` ridipinge ogni regione registrata e le
pagine ridisegnano i segni nei loro testi (AU non ha un evento apposta: lo fanno gli ascoltatori di `Config:OnChange` e `Theme.OnChange`).

| Modalità | Per chi | Successo | Attenzione | Errore |
|---|---|---|---|---|
| **Normale** (`normal`, predefinita) | tutti | il tema com'è | il tema com'è | il tema com'è |
| **Rosso-verde** (`rg`) | deuteranopia, protanopia | blu | ambra-giallo | vermiglione |
| **Blu-giallo** (`by`) | tritanopia | verde acqua | rosa | rosso |

- **Cambiano solo i token che portano un significato** (`Theme.VISION_TOKENS`). In AU sono **`ok`, `warn` ed `err`**: gli stati dei badge, di un
  esito, del contatore dei byte, di una scheda bloccata. AU non ha livelli delle missioni, colori delle ricette né grafo, quindi gli altri token di
  visione di Accord qui non esistono. Sfondi, testi, accento, bordi e **le voci** restano come li ha il tema: una voce si riconosce dalla sua etichetta
  scritta, da **un'icona piena tutta sua** (sezione 9.3) nel segno scelto dal giocatore (sezione 10) e, la voce interiore, dal suo carattere (#186), come
  in Accord un colore di classe si riconosce dal nome della classe. Il colore da solo non basta: nella simulazione Narratore e voce interiore distano 2,8
  (CIEDE2000) per un deuteranope in Nebula e Accord, NPC e romanticismo 2,9 per un protanope in Aurora (`tools/check_colour_vision.py --voices`).
- **Normale è il tema, esattamente**: nessun colore e nessun segno cambia. Un test lo verifica token per token.
- **Le palette di Accord**, `Theme.vision[tema][modalità]`, lette da `Theme.Color(token, tema, modalità)` prima del tema:

| Tema | Rosso-verde: `ok` / `warn` / `err` | Blu-giallo: `ok` / `warn` / `err` |
|---|---|---|
| Nebula | `#268AF5` / `#FBC837` / `#CA765F` | `#19EBBF` / `#FAA7DE` / `#FE431E` |
| Aurora | `#065BB5` / `#7D4D05` / `#845144` | `#146350` / `#9F0F80` / `#B12307` |
| Accord | `#6DACFE` / `#FBC837` / `#DF9885` | `#19EBBF` / `#F77FD9` / `#FF8773` |

- **Come sono stati scelti** (Accord §10.2): dalle tinte del proprietario, con una ricerca su una griglia OKLCH, tenendo il contrasto WCAG (testo 4,5:1
  sulle superfici e su `secondary-container`, `on-error` 4,5:1 su `err`, in Aurora anche il badge al 16 %) e una distanza CIEDE2000 di almeno 10 fra i
  tre stati, con la vista normale e con la deficienza simulata (Machado, Oliveira e Fernandes 2009, gravità 1, RGB lineare). `tools/check_colour_vision.py`
  (quello di Accord, per i tre stati; lo lancia `Tests/check_theme_colors.py`) rifà la simulazione: la coppia più vicina dista 10,9 (Aurora, rosso-verde).
  `Tests/TestTheme.lua` controlla il contrasto in ogni tema × modalità.
- **Mai solo il colore** (Accord §10.3). In una modalità per il daltonismo (`Theme.VisionOn()`) uno stato ha un secondo segno, una forma nel suo colore
  davanti al testo: una spunta (`check`) per `ok`, un triangolo (`warning`) per `warn`, una croce (`close`) per `err` (`Theme.Cue(token)`,
  `Theme.WithCue(token, testo)`; vuoto in Normale). I posti di AU dove uno stato è colorato hanno tutti già delle parole (i badge, il "(tagliato)" del
  contatore dei byte, la frase della scheda bloccata, l'opzione scelta di una storia): il segno si aggiunge davanti; nessuno si legge dal solo colore.
- *(UI-AC2)* Una riga di esito (`W.Say`) comincia con l'icona del suo tono in ogni modalità (`check_circle`, `warning`, `error`), come in Accord.

Con l'icona di ogni voce, risolve [#500](https://github.com/Finland6738/azeroth-unspoken/issues/500).

## 9. Widget e media da aggiungere o cambiare

### 9.1 Il kit dei widget (UI-AC2)

Il kit di AU è `UI/Widgets.lua` e `UI/Widgets/{Controls,DataTable,ThinBar}.lua` (UI-ECO). Rispetto a `UI/Widgets/` di Accord:

| AU oggi | Accord | Che cosa fa UI-AC2 |
|---|---|---|
| nessuno strato di stato; un passaggio del mouse bianco su alcuni controlli | `StateLayer`, `SetState`, `SetStateColor`, `TrackState`, `Theme.STATE`, `Theme.Ink` | **aggiunge**; ogni controllo li usa (sezione 6.2) |
| `W.FlatButton(parent, testo, l, a, onClick, tipo)`: *primary*, *secondary*, *ghost*, *neon*, *danger*, *text* | `Widgets.Button(parent, opts)`: *filled*, *tonal* (predefinito), *outlined*, *text*, con un'icona, `dense`, `compact`, `:SetIconOnly`; `Widgets.HEIGHT` 40 / 36 / 32 | **cambia** in quello di Accord; *primary* → filled, *secondary* → tonal, *ghost* → outlined (o un pulsante icona), *neon* → filled, *text* → text; **tiene *danger*** (bordo ed etichetta `err`); `W.FlatButton` resta un involucro sottile mentre le viste si spostano |
| nessuno | `IconButton` | **aggiunge** (narratore, chiusure, aiuto) |
| `W.Chip` (un interruttore senza spunta) | `Chip` con la spunta quando è acceso, `opts.icon`, `ChipRow`, `Flow` | **cambia** |
| `W.Segmented` (riempimento rialzato) | `Segmented` con la spunta, denso 32 | **cambia** |
| `W.Select` (senza barra di scorrimento; non usato nelle Impostazioni perché il pannello lo tagliava) | `Select` (5 righe poi una barra di scorrimento), `Menu` (`Menu.Show`), `ModeMenu`, `SideMenu` | **cambia** in `Select` e `Menu`; `ModeMenu` e `SideMenu` solo se una pagina li vuole |
| `W.EditBox(parent, l, a)` | `EditBox(parent, opts)` (lente e croce per svuotare, anello di focus), `TextArea` | **cambia** e **aggiunge** `TextArea` |
| `W.Tooltip`, `W.ShowTip` (il semplice invertito) | `Tooltip.Show/Attach` in due forme: semplice (`inverse-surface`, raggio 4) e ricco (`surface-3`, raggio 12, titolo `accent-text`); `Tooltip.Item` solo per gli oggetti | **cambia**: il tooltip a tema semplice e ricco |
| `W.Toast(host)` (4 s fissi) | `Snackbar(host)` | **cambia** nella snackbar della sezione 6.9 (con la pausa sotto il mouse di AU) |
| nessuno | `Skeleton` | **aggiunge** |
| nessuno | `SideSheet` | **aggiunge** (il dettaglio di una persona) |
| `W.Tabs` (barra di 2 punti che scorre, senza icone) | `Tabs`: alte 48, indicatore 3, un'icona per scheda piena quando attiva, `:SetBadge`, le eccedenti dietro Altro | **cambia** |
| `W.TitleBar`, `W.Window` (barra di 52 punti, una finestra ciascuno) | `TitleBar`; `UI/Window.lua` (misura, limiti, scala, ridimensionamento) e `UI/Shell.lua` (barra di navigazione, riga delle schede) | **cambia** `TitleBar` in UI-AC2; la finestra e il guscio sono **UI-AC3** |
| `W.Dialog` | `Dialog` (raggio 28, `surface-3`, `scrim`, `:SetTitle`, `Widgets.DIALOG`) | **cambia** |
| `W.Card`, `W.Section` | `Card` (padding 16, raggio 12, titolo con un'icona, `SECTION_ICONS`), `Divider` | **cambia**; `W.Section` diventa una Card con titolo |
| `W.Badge` (toni) | `Badge` (`err` / `on-error` per le cose da fare; un tono al 16 % con la sua parola per uno stato) | **cambia** |
| `W.Switch` | `Switch` (binario 40 × 20 in un'area alta 32, la pillola intera) con la parola sì/no | **cambia** |
| `W.Slider` | `Slider` | **cambia** (binario in `outline`) |
| `W.ChoiceList` | `ChoiceList` (con la sua barra di scorrimento) | **cambia** |
| `W.DataTable` (ScrollBox / FauxScrollFrame / pool) | `DataTable` (pool proprio, memoria dell'ordine, `PERSON_IDS`, `NameWidth`, stato vuoto, `SetMetrics`), `Sorted`, `Sheet`, `SortMenu` | **cambia** in quella di Accord (sezione 6.7) |
| `W.ThinBar` | `ThinBar` | **cambia** (binario 4; il narratore può tenere 2, sezione 11) |
| nessuno | `Say` (una riga di esito con l'icona del tono), `Text` (ruoli tipografici), `RowHover`, `Selection` | **aggiunge** |
| nessuno | `GlossButton` (la pillola di Guild Finder) | **aggiunge**, usato solo dove lo chiede il proprietario (sezione 11) |
| `W.Adopt`, `W.FitButton`, `W.Hex`, `W.SavePosition` / `RestorePosition` | (nessuno) | `W.Hex` resta; `W.Adopt` resta come rete fino a UI-AC3; le posizioni passano al codice della finestra |

Non si portano: `LineChart`, `Provenance`, `ClassMark`, `PaintName`, i pulsanti degli avvisi (`notice`, `noticeText`).

**Costruito in UI-AC2** (file: `UI/Widgets.lua`, `UI/Widgets/{Tooltip,Controls,Fields,DataTable,Sheet,ThinBar,Gloss}.lua`). Ogni vista esistente è su
questi widget. Dove il kit è diverso dalla tabella, e perché:

- **Un solo tooltip**, non uno semplice e uno ricco: Accord li ha sostituiti con una forma sola dopo che questa sezione è stata scritta (la sua issue #391).
- `W.Button` ha due tipi in più di Accord: *quiet* (solo parole in `text-2`, per *Un'altra*, *Modifica*, *In chat* del narratore) e *romance* (il colore del
  cuore). `W.FlatButton` era l'involucro sottile per i pezzi che UI-AC4 ha rifatto; non c'è più.
- `W.EditBox` restituisce la casella stessa, non un riquadro intorno. Un campo mostra il suo tooltip mentre ha la tastiera, e `W.FormKeys` fa girare Tab
  in un modulo ([#502](https://github.com/Finland6738/azeroth-unspoken/issues/502)).
- **Un solo riquadro di menu** per ogni Select e menu dell'addon (Accord ne fa uno per campo), nella scala della finestra a cui appartiene.
- **Il colore dei badge di stato** resta al 16 % con la parola (alti 20); il badge con il numero è quello di Accord.
- Il dettaglio di una persona resta una **pagina** della finestra Relazioni: accanto a un elenco largo 860 il foglio laterale non ci sta. UI-AC3 lo mette in
  `W.SideSheet`. `W.Skeleton`, `W.SortMenu` e la pillola lucida sono nel kit e nulla li usa.
- `W.Sheet` (una storia, una canzone: una pagina letta nel suo ordine, con le sue azioni) è scritto per AU; quello di Accord è un elenco di righe.
- *Non portati*: `ModeMenu` e `SideMenu` (nessuna pagina ne ha bisogno), `PERSON_IDS`, `NameWidth`, `SetMetrics`.
- **Da Azeroth Threatwarden** (stesso proprietario, GPL-3.0): l'area di sola lettura da cui si copia un'esportazione, e una scelta che si vede ma non si
  può prendere, con il motivo accanto (l'invio automatico fra le modalità della chat).
- L'ordine di una tabella si ricorda per ogni personaggio (`AzerothUnspokenCharacterDB.ui.tableSort`); lo scorrimento resta dov'è dopo un
  aggiornamento e quando si chiude la pagina di una persona ([#371](https://github.com/Finland6738/azeroth-unspoken/issues/371)).
- Movimento ([#381](https://github.com/Finland6738/azeroth-unspoken/issues/381)): lo stato finale si imposta prima, l'animazione disegna solo la strada.
- Il diario e Relazioni sono 860 × 640, la finestra dell'anima è larga 944: con i controlli più grandi le vecchie misure tagliavano le parole italiane. Alla
  **scala 1,5** erano più alte di uno schermo di 768 unità: UI-AC3 l'ha corretto.
- Il riquadro del narratore, il dialogo con gli NPC, la procedura guidata, il popup del romanticismo e la ruota usano i widget nuovi nella disposizione che
  avevano. Una cosa è cambiata: una risposta lunga del dialogo con gli NPC prende le righe che le servono, invece di essere tagliata con il testo
  intero in un tooltip.

### 9.2 Media (UI-AC1, e l'atlante in UI-AC2)

`tools/make_media.py` li disegna come forme bianche (il tema le colora), `UI/Assets.lua` li elenca, `Tests/check_media.py` controlla entrambi,
`docs/third-party.md` li cita.

| File | Misura | A che serve | Passo |
|---|---|---|---|
| `rr_fill_4`, `rr_ring_4` | 64 × 64, fetta 4 | raggio 4: menu, tooltip semplici, campi, snackbar, riga scelta | UI-AC1 |
| `rr_fill_16`, `rr_ring_16` | 64 × 64, fetta 16 | raggio 16: il side sheet | UI-AC1 |
| `rr_fill_20`, `rr_ring_20` | 64 × 64, fetta 20 | la forma piena di un controllo alto 40 (la `pill` è esatta solo a 32 e non ha anello) | UI-AC1 |
| `rr_fill_28`, `rr_ring_28` | 64 × 64, fetta 28 | raggio 28: dialog, il popup del romanticismo, i consensi | UI-AC1 |
| `rr_ring2_4`, `rr_ring2_16` | 64 × 64 | anelli di 2 punti: il focus di un campo di testo (4), un risalto di raggio 16 | UI-AC1 |
| `pill_fill`, `pill_gloss`, `pill_rim` | 64 × 64 | la pillola lucida (riempimento sfumato, lucido sulla metà alta, bordo di 1 pixel): copiati da Accord, che li copiò byte per byte da Azeroth Guild Finder | UI-AC1 |
| `symbols.tga` e `symbols-LICENSE.txt` | 512 × 512, celle di 48, 10 per 10 | l'atlante di Material Symbols: 72 glifi vuoti e 28 pieni (quattro aggiunti da UI-AC3), tutte le 100 celle | UI-AC2 |
| `circle_ring_32` | 64 × 64 | i mezzi anelli alle estremità del pulsante segmentato (il client disegna più squadrato l'angolo di una 9 sezioni, Accord #440) | UI-AC2 |
| `icons.tga`, `voices.tga` | | **tolti** in UI-AC2: 384 KB di fogli sostituiti dall'atlante da 1 MB, in memoria solo quando si vede un'icona | UI-AC2 |

Restano gli attuali `rr_fill_8/12/18`, `rr_ring_8/12/18`, `shadow`, `glow_s`, `glow_l`, `pill`, `circle`, `blob_radial`, `disc_256`, `ring_256` (e, da UI-AC4, da `wedge_4` a `wedge_12`, 256 × 256: uno spicchio della ruota delle emote), i loghi
e i font.

Li ha fatti UI-AC1: le forme arrotondate e gli anelli escono da `tools/make_media.py` uguali byte per byte a quelli di Accord, e la pillola è copiata.
Nessun widget usa ancora quelli nuovi, quindi all'accesso non si carica nulla di più; sul disco sono 213 KB.

### 9.3 Le icone: i vecchi nomi di AU e i loro Material Symbols

Come sono passati i nomi del vecchio foglio (UI-AC2; il codice dice solo quelli nuovi, anche nella ruota delle emote di `Core/Emotes.lua`). **L'elenco di oggi è
[ui-icons.it.md](ui-icons.it.md)**: un glifo di questa tabella che nulla usa non è nell'atlante.

| Vecchio nome | Material Symbols | | Vecchio nome | Material Symbols |
|---|---|---|---|---|
| `chevron` | `chevron_right` | | `crown` | `crown` |
| `check` | `check` | | `coin` | `paid` |
| `cross` | `close` | | `refresh` | `refresh` |
| `dashed` | `south_east` | | `download` / `upload` | `download` / `upload` |
| `skull` | `skull` | | `bell` | `notifications` |
| `shield` | `shield` | | `flag` | `flag` |
| `heal` | `medical_services` | | `minus` | `remove` |
| `sword` | `swords` | | `gem` | `diamond` |
| `star` | `star` | | `bag` | `shopping_bag` |
| `gear` | `settings` | | `book` | `menu_book` |
| `arrow_up` / `arrow_down` | `arrow_upward` / `arrow_downward` | | `link` | `link` |
| `lock` | `lock` | | `arrow_left` | `arrow_back` |
| `eye` | `visibility` | | `heart` | `favorite` |
| `dot` | `fiber_manual_record` | | `quill` | `ink_pen` |
| `plus` | `add` | | `chat` | `chat` |
| `info` | `info` | | `scroll` | `history_edu` |
| `warn` | `warning` | | `hand` | `waving_hand` |
| `search` | `search` | | `note` | `music_note` |
| `filter` | `filter_alt` | | `smile` | `mood` |
| `copy` | `content_copy` | | `train` | `train` |
| `trash` | `delete` | | `share` | `share` |
| `edit` | `edit` | | `calendar` | `calendar_month` |
| `clock` | `schedule` | | `user` / `users` | `person` / `group` |

**Le voci del narratore** (UI-AC1, richiesta del proprietario del 2026-12-14) hanno già i Material Symbols **pieni**: narratore `menu_book`, voce
interiore `visibility`, personaggio `person`, NPC `forum`, Bardo `music_note`, romanticismo `favorite`. Sono celle piene dell'atlante
(`Assets.VOICE_ICONS`, `Assets.VoiceCoords`); UI-AC1 le aveva in un piccolo foglio a parte, tolto da UI-AC2.

Nuove per le pagine e le azioni di AU (sezione 7): `handshake`, `psychology`, `auto_stories`, `queue_music`, `push_pin`, `delete_sweep`,
`person_add`, `person_off`, `person_search`, `list`, `tune`, `palette`, `record_voice_over`, `extension`, `privacy_tip`, `restart_alt`,
`keyboard`, `forum`, `school`, `pause`, `play_arrow`, `visibility_off`, `file_export`, `location_on`, `history`, `south_east`, `help`,
`check_circle`, `error`. La ruota delle emote tiene i suoi gruppi di `Emotes.ICONS` (saluti, musica, risate, applausi, inchini...) con i glifi di questa
tabella; UI-AC4 li ha tenuti.

## 10. Impostazioni dell'aspetto, dati salvati e passi

**Impostazioni** (account, `AzerothUnspokenDB.settings.ui`, come quelle di UI-ECO): `ui.theme` acquista `accord` (`nebula` | `aurora` | `accord`,
predefinito `nebula`); `ui.vision` (`normal` | `rg` | `by`, predefinito `normal`); `ui.railLabels` (predefinito `false`); `ui.textSize` (`normal` | `large` | `larger`, predefinito `normal`; UI-AC3: il testo della finestra principale al 100, 115 o 130 %). `ui.neon`, `ui.animations`,
`ui.fontSource` e `ui.windowScale` restano. `ui.narrator.voiceMark` (`bar` | `small` | `large` | `band`, predefinito `bar`; proprietario, 2026-12-14) è il
modo in cui il riquadro del narratore segna la voce: la barra lungo il bordo sinistro con l'icona prima del nome; un quadrato di 24 punti accanto al nome;
un quadrato di 40 accanto al testo; una fascia di 52 alta quanto il riquadro, sopra i suoi pulsanti. Il quadrato e la fascia hanno il colore della voce,
opaco, con l'icona in `bg` sopra (almeno 4,5:1 in ogni tema, qualunque sia il mondo dietro). **Per personaggio** (`AzerothUnspokenCharacterDB`): il centro e la misura della finestra principale (in
`windows`, sotto il suo nome globale), la sua ultima pagina (`ui.page`, "destinazione:pagina") e l'ordine delle tabelle. `Config:Merge` aggiunge le chiavi nuove e `Config:Validate` riporta
un valore sbagliato al predefinito; la versione dello schema non cambia, come in UI-2. Nient'altro dei dati salvati, nessun dato delle frasi, nessun id
di frase e nessun formato dei pacchetti cambia (issue #532, regole).

| Passo | Che cosa | Pull request | Stato |
|---|---|---|---|
| UI-AC0 | ADR 0064, le sezioni da 4 a 11 di questa specifica e del suo gemello inglese (la sezione "UI-AC" della ROADMAP la scrive la sessione madre da questa pull request). Solo documenti | questa | fatto (solo documenti; nulla da verificare in gioco) |
| UI-AC1 | Tema: il tema Accord e i valori di Accord, `outline` e i ruoli M3 nei tre temi, le voci in Accord, `Theme.STATE`, `Theme.SHAPES`, `Theme.TYPE_ROLES` (pavimento di 12 punti), i media della sezione 9.2 (non l'atlante), la visione dei colori (`ui.vision`, `Theme.vision`, i segni, lo strumento di controllo), il cambio senza `/reload`; test di parità dei token, contrasto e palette della visione | [#561](https://github.com/Finland6738/azeroth-unspoken/pull/561) | fatto: tutto, più `control-active`, un'icona per ogni voce, la scelta del segno della voce con icone piene, `Narrator:Ink` per tutto ciò che sta sul riquadro traslucido, i controlli disattivati, i bordi in `outline`, il cursore, il badge opaco, `Theme.Line`, le maiuscole con gli accenti, i caratteri che seguono l'impostazione; issue #385, #470, #499, #500 e #501. **Non provato nel client** (sezione 11) |
| UI-AC2 | Widget sul kit di Accord (sezione 9.1) e l'atlante `symbols.tga` con il suo strumento, la licenza e i crediti, [ui-icons.it.md](ui-icons.it.md); ogni vista esistente si apre ancora; test offline aggiornati | [#563](https://github.com/Finland6738/azeroth-unspoken/pull/563) | fatto: il kit, l'atlante (96 glifi, `icons.tga` e `voices.tga` tolti), ogni vista sui widget nuovi, Motion (#381), tabelle che tengono il posto e l'ordine (#371), barre di scorrimento (#498), interruttori per ogni acceso/spento (#493), menu per ogni scelta (#491), passaggio del mouse, snackbar e pagine vuote (#507), Tab, Invio e risposte che vanno a capo (#502), i motivi scritti sulla pagina (#458); anteprime disegnate dai riquadri veri dell'addon (`tools/ui_render.py`). Le differenze sono nella sezione 9.1. **Non provato nel client** (sezione 11) |
| UI-AC3 | Guscio: `AzerothUnspokenWindow`, la barra di navigazione e la riga delle schede, le destinazioni della sezione 7.4, pagine delle Impostazioni a tutta larghezza, il pannello del client in una colonna, comandi e tasti della sezione 7.6, le posizioni spostate | [#564](https://github.com/Finland6738/azeroth-unspoken/pull/564) | fatto: tutto, più la dimensione del testo (#503), le opzioni senza un controllo (#494), il loro raggruppamento (#492), un nome solo per ogni cosa (#496), parole semplici (#497), il menu del pulsante Parla (#488), la pausa sullo schermo (#490), la striscia del narratore (#377), la finestra intera a ogni scala (#383). Le differenze sono nella sezione 7.4. **Non provato nel client** (sezione 11) |
| UI-AC4 | I pezzi separati della sezione 7.5 sul kit nuovo: narratore e cronologia, pulsante Parla, dialogo con l'NPC, procedura guidata e consensi, popup del romanticismo, ruota delle emote | [#565](https://github.com/Finland6738/azeroth-unspoken/pull/565) | fatto: tutto; issues [#503](https://github.com/Finland6738/azeroth-unspoken/issues/503), [#489](https://github.com/Finland6738/azeroth-unspoken/issues/489), [#495](https://github.com/Finland6738/azeroth-unspoken/issues/495), [#504](https://github.com/Finland6738/azeroth-unspoken/issues/504), [#469](https://github.com/Finland6738/azeroth-unspoken/issues/469), [#375](https://github.com/Finland6738/azeroth-unspoken/issues/375), [#452](https://github.com/Finland6738/azeroth-unspoken/issues/452), [#448](https://github.com/Finland6738/azeroth-unspoken/issues/448), [#450](https://github.com/Finland6738/azeroth-unspoken/issues/450), [#454](https://github.com/Finland6738/azeroth-unspoken/issues/454), [#468](https://github.com/Finland6738/azeroth-unspoken/issues/468) (di #504 il controller è solo letto). Differenze nella sezione 7.5. **Non provato nel client** (sezione 11) |
| UI-AC5 | Anteprime nei tre temi, un foglio del design system, un confronto Accord-Unspoken, wiki, README e README.it, CHANGELOG, un'issue `in-game` | questa | fatto: ogni immagine è prodotta da [`tools/make_mockups.py`](../../tools/make_mockups.py) (l'insieme disegnato a mano di `docs/design/mockups` è rimosso), la galleria e le GIF di `assets/` da `tools/build_assets.py`; i [fogli del design system](mockups/README.md#the-design-system), il [confronto con Accord](accord-comparison.md), #505, #506, [#566](https://github.com/Finland6738/azeroth-unspoken/issues/566) |

## 11. Cosa non è verificato nel client, e domande aperte

**Nulla di questa parte è stato provato nel client di gioco**, da UI-AC1 a UI-AC4 compresi. Da provare in gioco prima di fidarsi dei dettagli
(ogni passo ripete il suo elenco):

- il **tema Accord** sullo schermo (i suoi colori sono stati scelti dal logo di Accord, mai visti nelle viste di AU), e i tre temi che cambiano senza
  `/reload`, compreso il riquadro del narratore;
- i **nuovi raggi a 9 sezioni** (4, 16, 20, 28) e gli anelli di 2 punti a scale dell'interfaccia frazionarie, e la pillola lucida;
- l'**atlante `symbols.tga`**: il caricamento del TGA (un file nuovo vuole il riavvio del client), i glifi da 14 a 24 punti, vuoti e pieni;
- gli **strati di stato** con `SetVertexColor` e `SetAlpha` (nel gioco sono un solo valore: `Theme.Ink`), e il rimpicciolimento alla pressione;
- la **finestra principale**: la sua misura predefinita su schermi piccoli, il limite allo schermo, la maniglia di ridimensionamento, la scala, la
  barra di navigazione con e senza nomi, la riga delle schede in italiano (le eccedenti dietro Altro), Esc con un Dialog aperto, il narratore che si sposta;
- ciò che aggiunge UI-AC3: il trascinamento contro i bordi dello schermo, la striscia del narratore mentre la pagina si accorcia, il testo al 115 e al 130 %, il
  clic destro del pulsante Parla accanto al suo trascinamento (il client dice quale dei due è stato), le pagine nelle impostazioni del client, i
  tre tasti nuovi;
- ciò che aggiunge UI-AC4: il riquadro sotto il menu, le finestre di conferma e la mappa del gioco, e sopra la finestra dell'addon mentre una proposta aspetta (`SetToplevel`, `Raise`); il menu del
  canale sopra il riquadro; un consenso sopra la guida e il suo Esc; il consenso libero sopra le impostazioni del client; i testi a 28 e 24 punti; il modo «premi e
  scegli» della ruota (il mouse, i tasti numerici, la seconda pressione), la fine della visuale libera (`MouselookStop`), la levetta destra (il suo numero e la sua direzione), i separatori
  della ruota (una texture ruotata);
- il **menu Select** sopra la finestra principale e sopra il pannello Impostazioni del client (strato, taglio), la barra di scorrimento di un menu lungo;
- i **widget di UI-AC2**: i riquadri piatti e i loro bordi a scale frazionarie, i mezzi cerchi del pulsante segmentato, Tab e Invio nel dialogo (e che
  Invio non apra anche la chat), le barre di scorrimento trascinate, i campi della pagina Impostazioni (fuoco, Tab), il menu sopra di essa;
- la **snackbar** che si ferma sotto il mouse; il **side sheet**; i **fogli** di una storia e di una canzone;
- la **visione dei colori**: le palette sullo schermo vero, le icone dei segni dentro una riga di testo (`|T...|t`, misura e allineamento);
- lo spostamento delle **posizioni salvate delle finestre** nella finestra principale;
- i colori delle voci del tema Accord sulle scene vere, e il suo pavimento del narratore di 0,62;
- i **quattro segni della voce** (UI-AC1): le icone piene a 16, 24 e 28 punti, gli angoli della fascia, un testo lungo accanto al quadrato
  grande.

**Domande aperte per il proprietario** (ogni passo può andare avanti con la proposta scritta qui):

1. **Le voci nel tema Accord**: UI-AC1 le ha costruite con i valori di Nebula (sezione 5.1). Voci proprie per il tema verde-petrolio e oro?
2. **Le schede Relazioni e Persone incontrate del Diario**: tolte in UI-AC3, perché la destinazione Relazioni è a un clic (la proposta, sezione 7.4). Va
   bene, o devono tornare come pagine del Diario?
3. **Anima**: una pagina con due card, come proposto (UI-AC3). Va bene, o due schede (*Tratti*, *Argomenti da evitare*)?
4. **Il menu rapido del pulsante Parla** ([#488](https://github.com/Finland6738/azeroth-unspoken/issues/488)): quale clic lo apre (oggi il tasto destro
   trascina il pulsante), e quali voci? UI-AC3: lo apre un clic destro senza movimento, il trascinamento col destro sposta ancora il pulsante, le voci sono
   quelle proposte (Diario, Relazioni, Anima, Impostazioni, Pausa). Va bene?
5. **La pillola lucida**: dove, se da qualche parte (*Invia* del narratore, *Fine* della procedura guidata, il popup del romanticismo)? Accord la usa solo
   nella sua pagina della gilda. UI-AC4 non la usa da nessuna parte (era la proposta). Va bene?
6. **La dimensione del testo** fuori dal narratore e dal dialogo ([#503](https://github.com/Finland6738/azeroth-unspoken/issues/503)): un'impostazione che
   scala il testo della finestra principale, o basta la scala della finestra? UI-AC3 l'ha costruita: *Normale*, *Grande*, *Massima* (100, 115, 130 %). UI-AC4:
   il riquadro del narratore e il dialogo con l'NPC seguono le loro dimensioni, pulsanti compresi; la guida ne tiene una sola.
7. **La misura predefinita della finestra principale** (1040 × 700, minimo 760 × 520): va bene accanto al narratore sullo schermo del proprietario?
8. **Tasti nuovi** per Relazioni, Anima e Impostazioni (sezione 7.6): aggiunti in UI-AC3, senza un tasto assegnato. Servono?
9. **La linea del tempo del narratore**: 2 punti come oggi, o i 4 di Accord? UI-AC4 tiene i 2 (era la proposta). Va bene?
10. **Controlli piatti** (sezione 6.3): campi, Select e chip di Accord sono ora quadrati, con i lati pieni. UI-AC2 l'ha seguito (era la
    proposta). Va bene, o si torna a quelli arrotondati?
11. **La pagina *NPC* delle Impostazioni** (UI-AC3): il dialogo con gli NPC e il romanticismo insieme, al posto della pagina *Romanticismo* della sezione 7.4. Va
    bene?
12. **La striscia del narratore** (UI-AC3): senza posto intorno alla finestra la pagina si accorcia mentre c'è una frase sullo schermo. Va bene, o il riquadro
    deve coprire un angolo della finestra?
13. **Una proposta in attesa sotto le finestre del gioco** (UI-AC4, #375): la mappa o un pannello del gioco possono nasconderla finché non li chiudi. Va bene?
14. **I consensi chiesti da un comando** (UI-AC4): una card in mezzo allo schermo, senza velo. Va bene, o in alto come le finestre del gioco?
15. **Il modo «premi e scegli» della ruota** (UI-AC4): spento di base, come chiede l'ADR. Va bene?
