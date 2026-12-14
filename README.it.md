# Azeroth Unspoken

<img src="assets/logo-source.webp" alt="Logo di Azeroth Unspoken" width="160" align="right">

*An immersive roleplay companion for World of Warcraft*

> 🇬🇧 [English version](README.md)

Un compagno narrativo immersivo per World of Warcraft, distintivo e misterioso, che richiama i pensieri e le storie non espresse.

![Mockup illustrativo, non uno screenshot del gioco: un giro animato tra le finestre di Azeroth Unspoken, dal riquadro del narratore e dalle proposte per la chat al dialogo con gli NPC, al diario, alle relazioni, all'anima del personaggio, alle impostazioni, alla guida iniziale e all'output in chat](docs/design/mockups/interface-tour.gif)

*Mockup illustrativi costruiti dal codice dell'addon, non screenshot del gioco: l'addon non è ancora stato provato nel client vero. I testi delle finestre sono quelli inglesi, e il diario, le relazioni, l'anima e le impostazioni vi compaiono ancora come finestre separate, prima di diventare una sola (si ridisegnano nel passo UI-AC5). Ogni finestra con una didascalia: l'[Interface tour](https://github.com/Finland6738/azeroth-unspoken/wiki/Interface-Tour) nel wiki (in inglese) e [docs/design/mockups](docs/design/mockups/README.md). Un'immagine per ogni caso dell'interfaccia, ciascuna con una didascalia di una riga (il narratore in ogni voce e profondità, ogni passo della guida, ogni parte delle impostazioni, i comandi in chat, l'interfaccia in italiano): la cartella [assets](assets/README.md).*

Azeroth Unspoken è un addon per **World of Warcraft: Forever** (Interface `16001`). Contiene un motore narrativo locale e un database di frasi curate, in italiano e in inglese, che reagiscono ai luoghi, agli eventi e alle azioni del personaggio: una zona nuova, un combattimento, una ferita grave, un livello guadagnato, un saluto.

> **Stato: in sviluppo (versione 0.3.5 nel `.toc`), funzioni delle milestone M0–M3 scritte.** Il codice è stato provato solo fuori dal gioco, con un client simulato. **Nessuna prova nel client vero è ancora stata fatta** (checklist [G1](docs/G1_checklist.md): prove G1, G2 e G3, 108 passi numerati più le sezioni R): aspettati sorprese. Vedi [Stato del progetto](#stato-del-progetto).

## Indice

- [Cosa fa e cosa non fa](#cosa-fa-e-cosa-non-fa)
- [Requisiti](#requisiti)
- [Installazione](#installazione)
- [Primo avvio](#primo-avvio)
- [Comandi](#comandi)
- [Impostazioni](#impostazioni)
- [Privacy e chat](#privacy-e-chat)
- [Total RP 3](#total-rp-3)
- [Pacchetti di frasi](#pacchetti-di-frasi)
- [Stato del progetto](#stato-del-progetto)
- [Sviluppo e test](#sviluppo-e-test)
- [Documentazione](#documentazione)
- [Supporto e feedback](#supporto-e-feedback)
- [Sostieni il progetto](#sostieni-il-progetto)
- [Licenza](#licenza)
- [Crediti](#crediti)

## Cosa fa e cosa non fa

**Cosa fa (oggi, su `main`)**

- **Narratore privato.** Ascolta alcuni eventi del gioco (entrata in una zona, inizio e fine di un combattimento, salute bassa, morte e ritorno in vita, livello, incantesimi lanciati, saluti e incontri) e, con una probabilità e una pausa regolate dall'intensità che scegli, ti mostra una frase adatta al momento in un **riquadro** solo tuo: spostabile, con durata, opacità e dimensione regolabili, cronologia recente e pausa immediata.
- **Frasi intere e scritte a mano**, non composte a caso da frammenti: **45.161 intenzioni** (la base e i pacchetti regionali; i pacchetti facoltativi dei versi e di esempio si aggiungono), con **107.464 varianti per lingua** (italiano e inglese). Ogni intenzione dice la stessa cosa con parole diverse; le varianti non si ripetono di fila. Sono divise in quattro voci: *personaggio* 12.915, *voce interiore* 20.715, *narratore* 10.002, *NPC* 1.529. Sono organizzate per evento, registro (antico, epico, tragico, intimo, quotidiano, ironico, cerimoniale) e condizioni (razza, classe, zona, ora del giorno, bersaglio, gruppo, istanza, ricordi, relazioni, interlocutore, luogo...).
- **Intensità e profondità.** L'intensità (0–100) dice quanto spesso parla il narratore; lo stile (*Naturale*, *Letterario*, *Elevato*) fa preferire le frasi scritte per quel tono: per i momenti chiave (arrivo in una foresta, ritorno, morte, livello, vittoria, saluti) ci sono varianti scritte apposta per tutte e tre. Il silenzio è un esito valido: niente cascate di messaggi, un solo intervento per momento.
- **Chat Gateway.** Se vuoi, le frasi del personaggio diventano **proposte per la chat** che confermi, modifichi o scarti tu. Vedi [Privacy e chat](#privacy-e-chat).
- **Personalità** (Character Soul, facoltativa). Dai al personaggio un carattere fatto di intensità da 0 a 100 che possono convivere (cinico o idealista, sognatore o pragmatico, pessimista o ottimista, altruismo, stoicismo, ambizione, spiritualità, patriottismo, curiosità, sete di vendetta), ironia, voce interiore e argomenti da evitare, partendo se vuoi da un archetipo pronto: le frasi in sintonia escono più spesso e quelle che contraddicono ciò che hai escluso non escono mai. Senza scelte il narratore resta neutro. Con [Total RP 3](#total-rp-3) e un consenso a parte può partire dai tratti del tuo profilo. Vedi `/au soul`.
- **Emozioni** (facoltative, accese di base). Il personaggio ha un umore che gli eventi cambiano e il tempo guarisce: preoccupato dopo una morte, sereno in locanda, nostalgico a un ritorno. Il carattere lo modella e le frasi lo seguono senza nominarlo: niente saluto allegro al posto dove sei appena morto. `/au emotion off` le spegne. Vedi `/au emotion`.
- **Memoria e diario.** Ricorda i momenti significativi del personaggio (la prima volta in una zona, il ritorno, una visita finita male, le morti, i livelli) e li ritrova nelle frasi: **solo se il ricordo esiste davvero**. Il **diario** (`/au journal`) li mostra, li fa cancellare o rendere permanenti e li esporta come testo da copiare.
- **Relazioni.** Ricorda **come stai con le persone**: sei assi indipendenti (familiarità, fiducia, rispetto, affetto, timore, lealtà; l'attrazione è facoltativa e spenta) danno un'etichetta (sconosciuto, conoscente, amico, compagno d'armi, rivale rispettato, nemico...) e una disposizione. Gli **NPC** si calcolano da soli (dialoghi, quest, mercanti, voli, locandieri), ognuno con il suo passo (un locandiere si affeziona in fretta, una guardia piano, i popoli longevi si affezionano piano e dimenticano piano); la scheda di ogni persona mostra il **livello** del legame (da Odiato a Legame profondo) e il **primo incontro** (ora del giorno, meteo, zona, il tuo livello di allora), e una rara riga privata segna un cambio di livello, mai in combattimento. Una missione presa da un NPC è **una promessa**: abbandonarla costa la sua fiducia, una promessa lasciata aperta a lungo te la ricorda quando lo incontri, e un giuramento fatto a un amico e infranto lascia un segno che svanisce piano e che anche la sua città ricorda. Un amico può chiederti **un piccolo favore** che il gioco sa verificare (tornare, comprare, riposare nella sua locanda, visitare una zona), che si compie da sé, e un grande amico dà al tuo personaggio **un soprannome** che poi usa. **Le voci corrono** in un luogo (chi non ti conosce ancora può accoglierti più caldo, o più freddo), abbastanza stima lì ti vale un **titolo d'onore** come *Amico di Goldshire*, e alcuni **rivali** scelti a mano notano quando stringi amicizia con l'altro. Colpisci per primo un NPC con un nome e **ti porterà rancore** (Odiato, per sempre se non cambi l'opzione), i testimoni portano la voce al suo luogo, il luogo della tua fazione ricorda il **tradimento**, la città dell'altra fazione ricorda un nemico, e il locandiere del tuo focolare è **casa**: alzare la mano sotto il suo tetto è il tradimento più grave (letto senza registro di combattimento, non ancora provato nel gioco). Il **famiglio** del cacciatore o dello stregone diventa un compagno il cui legame cresce con le ore passate insieme; il narratore **piange** una volta quando cade, quando trovi morto un NPC a cui eri legato o quando un compagno di gruppo muore accanto a te (un lamento entra nel canzoniere), e un NPC caro che non vedi da settimane può lasciarti una **lettera** nel diario all'accesso (mai posta del gioco). Solo narrazione: nessun NPC si comporta diversamente nel gioco. I **giocatori** li scegli tu: l'addon propone, non registra nessuno senza un tuo clic. Il narratore cambia tono col rapporto, dal formale all'intimo. Per ogni giocatore l'addon tiene **ciò che hai scelto** (assi, etichetta, sentimenti a parole come fiducia o rancore, nota, tag) separato da **ciò che ha osservato** (quante volte vi siete incontrati, di che tipo, dove e quando: mai ciò che è stato detto), non cambia mai il primo da solo e ogni tanto può riconoscere un giocatore noto. Due opzioni, entrambe **spente di base**: riconoscere i giocatori noti da **nameplate o mouseover** (solo per la sessione, non aggiunge né salva nessuno) e una **lista condivisa dai tuoi personaggi** (prima un avviso; di base ogni personaggio ha la sua). Vedi `/au relationships`.
- **Interlocutore e luogo.** Le frasi cambiano secondo **chi hai davanti** (ruolo, carattere, razza, classe, azioni recenti: una quest appena data, un duello, un'emote) e **dove sei** (zona, capitale amica o nemica, territorio, dungeon, incursione, campo di battaglia, arena, scontri con i boss). Il ritmo si adatta: più sobrio in incursione e contro i boss, frasi brevi in campo di battaglia. Vedi `/au who` e `/au place`.
- **Il mondo intorno a te.** Nota ciò che il gioco dice del mondo: il **meteo** (pioggia, neve, temporale, nebbia), l'**alba e il tramonto**, una **sottozona** nuova e alcuni luoghi con un nome (una locanda, un villaggio, un cimitero), le tue **missioni** (un passo compiuto, una missione consegnata, con più calore dopo molti tentativi), un cambio di **reputazione**, il **riposo** in locanda e l'inizio e la fine di un **volo**. Se il gioco non dice qualcosa all'addon, l'addon non ne parla; il testo delle missioni non viene mai letto né conservato. Queste letture non sono ancora state provate nel client vero.
- **NPC Alive** (dialoghi con gli NPC). Quando apri il mercato, il volo o l'addestramento di un NPC, o parli con un locandiere noto, compare un piccolo pulsante; premendolo (o col tasto dedicato) si apre una finestra separata, etichettata **«dialogo ambientale dell'addon»**, con una battuta dell'NPC e da una a tre risposte neutre. È un dialogo **simulato**: non compare mai in chat, non tocca gossip, quest o commercio, e non cambia nulla nel gioco; le scelte lasciano solo un fatto nel diario. L'NPC parla secondo il suo carattere (burbero, gioviale...) e se lo conosci. Ci sono cinque archetipi (locandiere, mercante, guardia, maestro di volo, addestratore) e 169 battute. Vedi `/au talk` (con `test` per provare la finestra senza un NPC vero).
- **Story Arcs** (storie personali). Quattro piccole storie del tuo personaggio: il ritorno nel luogo da cui è cominciata l'avventura, un volto che incontri sempre più spesso, una caduta e il ritorno, il viaggio tra le capitali. Sono racconti, **non missioni**: nessuna ricompensa, nessun effetto sul gioco. Cominciano solo da un evento vero, sono al massimo due alla volta, le scelte che contano le fai tu, e le puoi sospendere, saltare o disattivare quando vuoi (`/au stories`, pagina «Storie» del diario). Alla fine lasciano un ricordo nel diario.
- **Il Bardo.** Le canzoni, i versi e i racconti che il personaggio ricorda compaiono in un riquadro del loro colore, intitolato **Bardo**, un verso alla volta. Se vuoi, il suo pulsante **Condividi** canta il brano in chat: un'emote (*intona una vecchia canzone:*) e poi un verso per messaggio, in `/say` o in `/emote`, con calma e dentro i limiti della chat, solo quando lo clicchi (mai da solo, in nessuna modalità). Le iscrizioni e i canti degli NPC restano nella loro voce. Vedi `/au bard` e la pagina del wiki [Literary Forms](docs/wiki/Literary-Forms.md#the-bard) (in inglese). Non ancora provato nel client di gioco.
- **Romanticismo attivo** (facoltativo, con l'asse dell'Attrazione acceso). Con un NPC del sesso opposto che conosci bene, dopo le risposte consuete può comparire una risposta romantica, segnata da un cuore; l'NPC la accoglie, risponde con freddezza o la rifiuta con garbo, senza mai chiudere l'amicizia. Un NPC del tuo stesso sesso declina sempre, con chiarezza e garbo, con le parole di Azeroth. Una dichiarazione, gli appuntamenti e il voto aprono una piccola finestra tutta loro, solo con un tuo clic; una sola persona amata alla volta, un po' di gelosia dopo il voto, e una fine solo se la scegli tu. Il tono è Cortese di base, quello Intimo sfuma nel buio; qui non c'è nulla di esplicito: un pacchetto 18+ separato e facoltativo, con pochi esempi maturi e mai espliciti nei dettagli (`AzerothUnspoken_Romance18`), arriva come zip a sé nei rilasci su GitHub dalla 0.3.4 (mai su CurseForge), muto finché non si danno il consenso 18+ in due passi e il tono Esplicito; il suo [README](AzerothUnspoken_Romance18/README.it.md) spiega come scrivere per lui. Privato, mai in chat. Vedi `/au romance` e [Relationships](docs/wiki/Relationships.md#romance) (in inglese). Le sue frasi (45 risposte romantiche, le repliche degli NPC per temperamento e mestiere, le scene della finestra, i pensieri privati) sono in italiano e in inglese; non ancora provato nel client di gioco.
- **Una sola finestra.** Il diario, le relazioni, l'anima, le impostazioni e i crediti sono le parti di una finestra sola, con una barra laterale e le schede: la sposti, la ridimensioni, scegli la grandezza del testo, e per ogni personaggio ricorda il posto e l'ultima pagina. Si apre con un comando, con un tasto che scegli tu o con un clic destro sul pulsante «pronuncia».
- **Ruota delle emote.** Tieni premuto un tasto (il tasto centrale del mouse, quando lo scegli) e una ruota con le emote del gioco si apre sul cursore: punta un'emote e rilascia, e il personaggio la esegue (`/wave`, `/dance`, `/train`, `/moo`...); rilascia al centro per annullare. Da 4 a 12 fette, qualsiasi emote del gioco, e i **preset**: ruote intere tue (una per la taverna, una per il combattimento...) da scambiare con un clic, un comando o un tasto. Il tasto non è assegnato: lo assegni nei Tasti di scelta rapida, o con due clic in *Impostazioni → Ruota delle emote*. Vedi `/au wheel` e la pagina del wiki [Emote Wheel](docs/wiki/Emote-Wheel.md) (in inglese). Non ancora provata nel client di gioco.
- **Procedura guidata** al primo avvio, saltabile, e **diagnostica** (`/au debug`) che mostra che cosa il tuo client permette di fare all'addon.
- Si estende con **pacchetti di frasi** in addon separati (anche dialoghi, archi, luoghi e NPC), senza toccare il motore, con un **validatore** (`/au validate`) che controlla i testi.

**Cosa non fa**

- Non si connette a internet: nessun servizio esterno, nessuna intelligenza artificiale, nessuna telemetria.
- Non scrive in chat pubblica da solo con le impostazioni predefinite, e mai senza un'azione del giocatore (tranne la modalità `auto`, che scegli tu con una conferma).
- Non genera testi: sceglie fra quelli che esistono.
- Non legge il log di combattimento e non prende decisioni sui valori che il client nasconde agli addon.
- Non salva il contenuto della chat, né i testi dei whisper.
- Non inventa missioni né ricompense: le storie e i dialoghi sono racconti dell'addon, non quest del server.

**Previsto, ma non ancora presente** (vedi [ROADMAP.md](ROADMAP.md)): il gioco sociale tra giocatori (messaggi tra addon, solo con consenso esplicito; traguardo M10), l'audio e la release 1.0 (M11). L'obiettivo di contenuti del piano iniziale, 1.000 intenzioni, è superato da tempo (oggi 45.161). Nelle impostazioni non ci sono più moduli segnaposto.

## Requisiti

- **World of Warcraft: Forever**, `## Interface: 16001`. La build di riferimento è la 1.60.1.70658 (client in inglese).
- Nessuna dipendenza obbligatoria.
- Facoltativo: **Total RP 3**.

Altri client (retail, Classic Era, ecc.) non sono supportati né provati. L'addon controlla le API che usa, quindi un client diverso dovrebbe al più disattivare delle funzioni, ma non è garantito.

## Installazione

L'ultima release è la **0.3.5**, un'anteprima di sviluppo come le precedenti. Mette ogni lingua in **una sola cartella** (vedi *Aggiornare* qui sotto), porta le ondate di contenuto da W23 a W35 (45.161 intenzioni, 107.464 varianti per lingua) e le correzioni della revisione del 2026-12-06, prima di tutto quelle di riservatezza. Non è ancora stata provata a fondo in gioco. Il **pacchetto 18+** facoltativo del romance attivo resta un download a parte solo nella release su GitHub, mai su CurseForge.

1. Scarica `AzerothUnspoken-<versione>.zip` dalla [pagina Releases](https://github.com/Finland6738/azeroth-unspoken/releases) e decomprimilo: contiene solo le cartelle dell'addon. (Lo stato di sviluppo più recente è il repository stesso: `Code` → `Download ZIP`, oppure `git clone https://github.com/Finland6738/azeroth-unspoken`.)
2. Copia **tutte le cartelle il cui nome comincia con `AzerothUnspoken`** in `World of Warcraft\_forever_\Interface\AddOns\`: l'addon (`AzerothUnspoken`), una cartella per lingua, con tutto ciò che è in quella lingua (`AzerothUnspoken_enUS`, `AzerothUnspoken_itIT`), e i due continenti (`AzerothUnspoken_Kalimdor`, `AzerothUnspoken_EasternKingdoms`). L'addon carica da solo solo la lingua scelta e solo il continente in cui ti trovi, fuori dal combattimento: non devi mai scegliere una cartella.
3. Facoltativo: `AzerothUnspoken_Example`, un pacchetto di frasi di esempio (una frase per la pesca e alcune legate a luoghi), e `AzerothUnspoken_Versi`, un prototipo di forme letterarie: iscrizioni, versi ricordati, filastrocche da locanda, canzoni di viaggio, un inno e un lamento, solo nel tuo narratore privato.
4. Alla schermata di selezione del personaggio apri **AddOn** e controlla che tutte le voci *Azeroth Unspoken* siano spuntate (le cartelle delle lingue e dei continenti sono segnate *Caricamento su richiesta*: è normale). Nell'elenco una lingua è una sola voce (*Azeroth Unspoken: English*, *Azeroth Unspoken: Italian*): togli la spunta per spegnere quella lingua. Sparisce dalla scelta della lingua dell'addon e, se era quella scelta, l'addon ne usa un'altra e conserva la tua scelta.

Le cartelle `Tests`, `docs`, `archive` e il resto del repository non servono al gioco: non copiarli.

Per aggiornare, cancella tutte le cartelle `AzerothUnspoken*` e copia le nuove (una versione nuova può aggiungere o ritirare cartelle). Cambiare lingua ha effetto subito (interfaccia e frasi insieme); la lingua di prima resta in memoria fino a un ricaricamento, che l'addon propone con un pulsante. Le lingue proposte sono le cartelle di lingua con la spunta nell'elenco degli addon. Le impostazioni stanno in `WTF\Account\<account>\SavedVariables\AzerothUnspokenDB.lua` e, per personaggio, in `AzerothUnspokenCharacterDB.lua`: non vengono toccate.

**Aggiornare dalla 0.3.4 o precedenti** (dalla 0.3.5 ogni lingua è una sola cartella): cancella tutte le cartelle `AzerothUnspoken*`, poi estrai il nuovo zip; se usi il pacchetto 18+, installa anche il suo nuovo zip. I dati salvati stanno in `WTF` e restano. Se le quattro vecchie cartelle di frasi regionali restano sul disco non fanno danni: l'addon non le carica mai e le nomina una volta, così puoi cancellarle.

## Primo avvio

Pochi secondi dopo l'ingresso in gioco (quando il gioco ha finito di caricare e mai in combattimento) compare una **guida** di 7 passi (8 se Total RP 3 è presente): benvenuto con un esempio vivo del narratore e la lingua, tipo di esperienza, intensità, stile, moduli, Total RP 3, cosa può arrivare in chat e una pagina finale con i tasti, il pulsante e dove sono le impostazioni. Ogni passo è saltabile e si riapre con `/au wizard`.

Con le impostazioni predefinite l'addon è **silenzioso verso gli altri**: le frasi compaiono solo nel riquadro del narratore, in basso al centro.

Scrivi `/au` per l'elenco dei comandi e `/au debug` per controllare che tutto sia a posto. Se qualcosa non funziona, `/au debug full` stampa una riga per ogni capacità del client.

## Comandi

L'addon è **prima di tutto in inglese**: un'installazione nuova parte in inglese, sia per l'interfaccia sia per le frasi, e l'italiano è la seconda lingua (si sceglie nella procedura guidata o con `/au language it`; una scelta italiana già salvata resta). **I nomi dei comandi e dei loro argomenti sono sempre in inglese**, in qualunque lingua dell'interfaccia: la lingua cambia le descrizioni e i messaggi, mai le parole da digitare. Se scrivi una parola italiana come `/au diario`, l'addon ti indica il comando inglese (`/au journal`).

L'addon risponde a `/au` e a `/unspoken`. Ogni comando ha un solo nome, inglese; le uniche altre forme sono le forme brevi `/au lang`, `/au rel`, `/au relations` e `/au settings`, i nomi dei canali `s`, `e`, `p`, `g`, `i` e qualche parola di riserva per un valore (`yes`/`no`, `1`/`0`, `off` per *never*, `chat` per *chatframe*, `full` per *both*; l'elenco è nel wiki *Commands*).

| Comando | Effetto |
|---|---|
| `/au help [group]` | i gruppi di comandi (anche `/au` da solo); `/au help all` elenca tutti i comandi |
| `/au on` · `/au off` | accende o spegne le frasi automatiche |
| `/au pause` | pausa immediata del narratore, solo per la sessione; di nuovo per riprendere |
| `/au language [it\|en]` | lingua delle frasi e dell'interfaccia (forma breve `/au lang`); la predefinita è l'inglese |
| `/au intensity <0-100>` | quanto spesso parla il narratore: 0 = muto per gli eventi spontanei, 50 = bilanciato, 100 = intenso |
| `/au depth natural\|literary\|elevated` | stile: le frasi scritte per quel tono pesano di più (le altre restano possibili) |
| `/au literary never\|rare\|normal` | forme letterarie (versi, canzoni, racconti, solo nel narratore privato): rare di base, circa una ogni 20-30 minuti |
| `/au bard [on\|off\|share on/off\|channel say/emote\|sing\|next\|stop]` | il Bardo: il riquadro delle canzoni e dei versi che il personaggio ricorda, il suo pulsante Condividi (canta un brano in chat riga per riga, solo con un tuo clic) e il suo canale |
| `/au name first\|last\|both` | come si chiama il tuo personaggio davanti a un'emote (riquadro del narratore, emote proposte fuori da `/e`): solo il nome, solo il cognome o entrambi (predefinito). Su `/e` il nome WoW lo scrive il gioco |
| `/au mode private\|preview\|confirm\|auto` | che cosa può arrivare in chat; predefinito: `private`. `auto` non si attiva al primo comando: mostra un avviso e va ripetuto dopo un paio di secondi (entro 30) |
| `/au channel auto\|say\|emote\|party\|raid\|guild\|instance` | canale predefinito delle proposte (forme brevi `s`, `e`, `p`, `g`, `i`) |
| `/au speak` | come il tasto "pronuncia": conferma la proposta in attesa, oppure ne propone una nuova |
| `/au cancel` | scarta la proposta in attesa |
| `/au another` | un'altra frase al posto di quella in attesa, o una nuova proposta (è anche il pulsante «Un'altra» del riquadro) |
| `/au copy` | copia la proposta nella casella della chat (la invii tu con Invio): è il pulsante "Nella chat" |
| `/au narrator [history\|reset\|clear]` | senza argomenti mostra una frase di prova; `history` apre le frasi recenti, `reset` riporta il riquadro al centro, `clear` svuota la cronologia |
| `/au greet` · `farewell` · `toast` · `muse` · `threat` · `battlecry` · `pray` · `victory` · `thanks` · `jest` | chiede una frase per quel momento. Compare come proposta o nel narratore, secondo la modalità chat |
| `/au cast <spell>` | frase per un incantesimo, utile nelle macro |
| `/au event <name>` | lancia un evento con il nome dato (anche definito da un pacchetto) |
| `/au test <event>` | anteprima in chat locale (non invia nulla) |
| `/au chance [<event> <0-100>]` | probabilità di un evento; senza argomenti elenca i valori |
| `/au cooldown <seconds>` | pausa minima tra due frasi automatiche |
| `/au ignore <spell>` | un incantesimo non produce più frasi; senza argomenti elenca quelli ignorati |
| `/au button [on/off/reset/editor on/off]` | mostra, nasconde o rimette a posto il pulsante "pronuncia"; `editor on`: il clic apre l'editor invece di inviare |
| `/au soul` | apre la finestra sull'anima del personaggio (carattere, voce interiore, argomenti da evitare). Anche `list`, `neutral`, `archetype <id>`, `trp3 on\|off`, `<trait> <0-100>` (`idealism`, `concreteness`, `optimism`, `altruism`, `stoicism`, `ambition`, `spirituality`, `patriotism`, `curiosity`, `vengefulness`, `irony`; `voice`; `-` toglie la scelta) e `avoid <topic>` |
| `/au emotion` | l'umore del personaggio; `on`, `off`, `reset` |
| `/au journal` | apre la finestra sul diario (ricordi, luoghi, fatti, sessione, storie, canzoniere). Anche `list`, `places`, `flag <name>`, `export`, `pin <n>`, `delete <n>`, `forget <place>` e `reset [all\|memories\|ordinary\|places\|flags]`. Un comando che cancella chiede prima: ripetilo entro 30 secondi |
| `/au songbook` | il canzoniere: versi e canti che il personaggio ha sentito (solo quali e quando, mai le parole), nella pagina «Canzoniere» del diario; `list`, `reset` |
| `/au stories` | le storie personali: `list`, `journal`, `choose <arc> <option>`, `start`, `suspend`, `resume`, `skip`, `disable`, `enable` (un arco o `all`), `max <1\|2>`, `on`, `off`, `status` |
| `/au relationships` | apre la finestra sulle relazioni (elenco ordinabile e filtrabile, persone proposte, opzioni; un riquadro per ogni persona con cursori, note e tag); forme brevi `/au rel`, `/au relations`. Anche `list`, `people`, `add <name>`, `dismiss <name>`, `remove <name\|npc:ID>`, `detail <name>`, `note`, `tags`, `label`, `set <name> <axis> <value>`, `feeling <name> <feeling> [preset]`, `forget <name>`, `export`, `auto on\|off`, `attraction on\|off`, `proximity on\|off`, `share [on\|off\|all\|copy]`, `scope <name> shared\|character`, `identity [accept\|keep <name>]`, `guid on\|off\|clear`, `reset` |
| `/au romance [on\|off\|tone courteous/intimate/explicit\|adult on/off\|end\|why]` | romanticismo attivo: la fase con il bersaglio e il suo momento (lo apre), l'impostazione, il tono, il consenso 18+, la fine di una storia, perché un NPC ha risposto così |
| `/au place` | dove sei secondo l'addon: zona, uiMapID, territorio, tag, istanza, scontro, ruolo nel gruppo (serve a verificare i dati dei luoghi in gioco) |
| `/au who` | chi hai davanti secondo l'addon (ruolo, carattere, razza, azioni recenti, rapporto e fonte di ogni dato). Anche `trp3 on\|off` (consenso a leggere il profilo pubblico Total RP 3 **degli altri**) e `trait <trait> <value>` per correggere a mano un tratto dell'interlocutore |
| `/au talk` | il dialogo con l'NPC in corso, oppure apre l'offerta se c'è un'interazione valida. Anche `test` (NPC di prova, senza tracce), `close`, `role <role>` (dici tu che ruolo ha l'NPC), `offer on\|off` (il pulsante automatico), `status` |
| `/au packs` · `/au pack <id> on\|off` | elenca o accende e spegne i pacchetti di frasi |
| `/au validate [full\|<pack>]` | il validatore dei testi: id doppi, lingue mancanti, segnaposto, condizioni, lunghezze, tag, copioni e archi (`full` mostra ogni problema) |
| `/au stats` | quante frasi sono disponibili, per evento |
| `/au memory` | azzera la memoria delle **frasi usate** (quelle già dette, per non ripeterle; senza conferma). Non tocca i ricordi del diario: per quelli c'è `/au journal reset` |
| `/au options` | apre la finestra sulle impostazioni; forma breve `/au settings` |
| `/au wizard` | riapre la procedura guidata |
| `/au wheel [set <fetta> <emote>\|reset\|bind\|unbind]` | la ruota delle emote: senza argomento dice il suo tasto e le sue fette; `set` mette un'emote in una fetta (`/au wheel set 3 dance`), `reset` quelle predefinite, `bind` le dà il tasto centrale del mouse (in due passi nelle impostazioni; mai in combattimento), `unbind` lo toglie; `presets`, `save <nome>`, `use <nome>`, `next` e `delete <nome>` gestiscono i preset |
| `/au emotes` | tutte le emote del gioco, con il loro comando |
| `/au about [chat]` | apre la finestra su **Informazioni** (crediti, licenza, avviso di opera di fan e il link di Ko-fi da copiare); `chat` stampa in chat gli stessi crediti e il link |
| `/au debug [full\|trace]` | diagnostica: capacità del client, ultimi eventi, errori intercettati; `trace` stampa ogni evento riconosciuto, per la sessione |
| `/au prof [reset\|copy]` | profilo della sessione: tempi della scelta delle frasi, memoria, quante volte il narratore ha parlato o taciuto e perché; `copy` apre un riquadro per copiarlo |
| `/au probe [reset\|stop\|copy]` | prova le API del client che servono alle prossime funzioni e stampa AVAILABLE / MISSING / RESTRICTED con un esempio; conta i loro eventi per la sessione |

**Tasti.** In *Opzioni → Comandi → AddOn → Azeroth Unspoken* si possono assegnare, tra gli altri: *Conferma e pronuncia la frase proposta (o improvvisa)* (`AZEROTHUNSPOKEN_SPEAK`), *Un'altra frase* (`AZEROTHUNSPOKEN_REROLL`), *Pausa immediata del narratore* (`AZEROTHUNSPOKEN_PAUSE`), *Dialogo con l'NPC* (`AZEROTHUNSPOKEN_NPC`: apre o chiude il dialogo), *Diario*, *Relazioni*, *Anima* e *Impostazioni* (ognuno apre o chiude quella parte della finestra) e *Ruota delle emote (tieni premuto, rilascia per scegliere)* (`AZEROTHUNSPOKEN_WHEEL`). Nessuno ha un tasto predefinito; l'elenco completo è nella pagina [Commands](docs/wiki/Commands.md#key-bindings) del wiki.

## Impostazioni

Il diario, le relazioni, l'anima, le impostazioni e le informazioni sono parti di **una sola finestra**: una barra del titolo con il pulsante della pausa, una barra laterale con un'icona per ogni parte e le schede per le sue pagine. Si sposta dalla barra del titolo e si ridimensiona dall'angolo in basso a destra; posto, dimensioni e ultima pagina si ricordano per ogni personaggio. Le impostazioni si aprono con `/au options` o con un clic destro sul pulsante «pronuncia». Nelle *Opzioni → AddOn → Azeroth Unspoken* del gioco ci sono le stesse pagine in una colonna sola (questa registrazione non è ancora stata verificata nel client vero). Le pagine:

- **Generale**: l'addon acceso o spento; la **lingua** delle frasi e dell'interfaccia, indipendente dalla lingua del client, con due limiti su un client in un'altra lingua: i nomi delle sottozone sono solo in inglese e gli incantesimi si riconoscono dai nomi inglesi e italiani (zone e tipi di creatura si leggono per numero; vedi la wiki *Languages*); il nome da Total RP 3 e come si chiama il personaggio (*Nome o cognome*); quante storie insieme; di nuovo la procedura guidata.
- **Aspetto**: il tema (Nebula, Aurora o Accord), la visione dei colori (normale, rosso-verde, blu-giallo), i caratteri, gli effetti neon, le animazioni, la dimensione del testo della finestra (normale, grande, massima), la scala delle finestre, i nomi nella barra laterale, le posizioni delle finestre.
- **Narratore**: **intensità** (0–100), **stile** (Naturale, Letterario, Elevato), **tempo tra le frasi** (45 secondi predefiniti), che cosa fa in combattimento, pausa e prova; il suo riquadro (durata del testo, velocità di lettura, opacità, dimensione del testo, il segno della voce: una barra, un quadrato piccolo o grande, una fascia; posizione bloccata, cronologia); il Bardo e le forme letterarie; la probabilità di ogni momento, le frasi prima di ripetersi, gli incantesimi esclusi.
- **Chat**: la modalità, il canale predefinito, quanto aspetta una proposta; il pulsante «pronuncia»; che cosa fare con Total RP 3 (*Silenzio fuori dal personaggio*, *Emote tra asterischi*); i limiti dei messaggi.
- **NPC**: il dialogo con gli NPC (*Proponilo da solo*, dimensione del testo, opacità) e il romanticismo.
- **Ruota delle emote**: il tasto (il tasto centrale del mouse dopo un secondo clic), il numero di fette (4-12), i nomi delle emote, la zona per annullare, l'attesa prima di aprire, i suoni, i preset (mostrato, nuovo, eliminato) e l'emote di ogni fetta (scelta dall'elenco del gioco o scritta).
- **Moduli**: Personale, Mondo, Dialoghi NPC, Memoria, Emozioni, Relazioni, Storie, Proposte in chat (più i preset *Completo*, *RPG personale* e *Mondo narrativo*, che si scelgono nella procedura guidata). Nella stessa pagina, i pacchetti di frasi, da accendere o spegnere uno per uno.
- **Privacy**: i due consensi che si chiedono prima: l'invio automatico e la lettura dei profili pubblici degli altri (*Total RP 3 degli altri*). Gli altri consensi stanno accanto a ciò che riguardano: in *Relazioni → Opzioni* (riconoscere chi è vicino, condividere l'elenco con l'account) e in *NPC* (testi 18+).
- **Informazioni** (una parte a sé, l'ultima icona della barra laterale): chi ha fatto l'addon, la community NEBULA con il suo logo, la licenza, l'avviso di opera di fan e una casella di sola lettura con l'unico link che l'addon contiene, Ko-fi: cliccala e premi Ctrl+C. Anche `/au about`.

Le scelte sulle persone sono in *Relazioni → Opzioni*, il carattere del personaggio in *Anima*, ogni storia in *Diario → Storie*. Quasi ogni impostazione ha anche un comando.

## Privacy e chat

- **Tutto resta sul tuo computer.** L'addon non apre connessioni, non scarica nulla e non invia dati. Non c'è nemmeno un modulo social attivo (è pianificato, con consenso esplicito; oggi il modulo Social è solo un segnaposto e non fa nulla).
- **Non viene salvato il contenuto della chat**, né i whisper: l'addon non conserva mai il testo di un messaggio. Di un'emote rivolta a te ricorda in sessione solo *che* è arrivata (il testo si scarta), e di un whisper che hai inviato solo il nome del destinatario, in memoria, per proporlo come persona da aggiungere.
- **Che cosa viene salvato.** Per account: le impostazioni e, **solo se attivi la lista condivisa** (`/au relationships share on`), le scelte che hai fatto sui giocatori (`AzerothUnspokenDB`, `sharedPlayers`: solo le tue scelte, nessuna osservazione). Per personaggio (`AzerothUnspokenCharacterDB`): la memoria delle frasi usate, la personalità scelta, la parte lenta e forte dell'umore (solo numeri e un orario, cancellata se le emozioni sono spente), i **ricordi** del diario (luoghi, momenti significativi, fatti), le **relazioni** (gli NPC incontrati, con le circostanze del primo incontro e le missioni che hai promesso loro, solo come numeri, e, **solo i giocatori che hai scelto tu**, il loro nome con le note, i tag e le etichette *personali* che scrivi tu) e lo stato delle **storie**. Non c'è nessun testo di chat, nessuna battuta dei dialoghi, nessun dato di un giocatore che non hai aggiunto tu. Il diario e le relazioni si possono cancellare in ogni momento (`/au journal reset`, `/au relationships reset`). La cronologia del narratore sta solo in memoria e sparisce con la sessione.
- **Relazioni.** Un giocatore entra nella lista delle relazioni **solo con un tuo clic o comando**; l'opzione «registra automaticamente chi incontro» esiste ma è spenta per impostazione predefinita. L'addon *propone* (gruppo, scambi, persone a cui hai risposto), non registra. Gli incontri (gruppo, scambio, duello, invito, un'emote rivolta a te, il bersaglio) si contano solo per chi è già in lista, come tipo, luogo e momento, mai come testo; **Dimentica le osservazioni** li cancella e lascia la persona.
- **Total RP 3 degli altri, solo con consenso.** I dati pubblici (razza, classe e tratti psicologici) dei profili Total RP 3 di altri giocatori si leggono **solo** se attivi `/au who trp3 on` (o l'opzione nelle impostazioni), spento per impostazione predefinita; mai note, storia o campi privati, e non si salvano.
- **Nulla in chat senza un'azione del giocatore.** Il *Chat Gateway* ha quattro modalità:

| Modalità | Che cosa succede |
|---|---|
| `private` (privato; predefinita) | le frasi restano nel narratore, mai in chat |
| `preview` (anteprima) | le frasi del personaggio diventano proposte; il tasto "pronuncia" apre l'editor e invii con Invio |
| `confirm` (conferma) | la proposta è pronta e un clic, un tasto o `/au speak` la inviano; puoi modificarla, cambiare canale o scartarla |
| `auto` | **solo se la scegli tu, con un avviso e una conferma**: partono da sole le emote e, nelle istanze, `/say`; tutto il resto resta una proposta |

- La voce *interiore* e quella degli *NPC* non vanno mai in chat. Nemmeno i dialoghi con gli NPC e le storie personali: restano nel narratore e nella loro finestra.
- Ci sono limiti di frequenza (di base almeno 4 secondi tra due invii, al massimo 6 al minuto, 2 in automatico; si cambiano in *Impostazioni → Chat*), un tetto di 255 byte per messaggio e nessun invio durante il blocco della chat del client.
- La regola "emote da sole, `/say` da solo solo nelle istanze" è un'ipotesi prudente sul comportamento del client, **non ancora misurata in gioco**.

Le decisioni dietro a questi comportamenti sono nelle [ADR](docs/adr/README.md), in particolare la [0002](docs/adr/0002-fully-offline-no-ai.md) e la [0003](docs/adr/0003-private-narrator-and-chat-gateway.md).

## Total RP 3

L'integrazione è **facoltativa**: l'addon funziona al 100% anche senza. Se Total RP 3 è presente, può leggere tre cose, ciascuna con un suo interruttore:

1. **Il nome del tuo profilo**, nome e cognome (*Nome da Total RP 3* nelle impostazioni, acceso per impostazione predefinita) per usarlo nelle frasi; *Nome o cognome* nelle impostazioni, o `/au name`, sceglie solo il nome, solo il cognome o entrambi (predefinito).
2. **I tratti psicologici pubblici del tuo profilo** (`/au soul trp3 on`, spento per impostazione predefinita) per il carattere del personaggio; una scelta fatta a mano ha sempre la precedenza.
3. **I dati pubblici di altri giocatori** (`/au who trp3 on`, o *Total RP 3 degli altri* nelle impostazioni, spento per impostazione predefinita; serve anche il punto 1): solo razza, classe e tratti caratteriali, per far reagire il narratore a chi hai davanti. Mai note, storia o campi privati, e non si salva nulla di ciò che si legge.

L'addon non scrive nulla in Total RP 3. Se le API di Total RP 3 mancano o cambiano, l'integrazione si spegne da sola. Vedi [ADR 0004](docs/adr/0004-total-rp-3-optional-with-adapter.md) e [ADR 0016](docs/adr/0016-character-soul-opt-in-traits-and-total-rp-3-with-consent.md).

## Pacchetti di frasi

Le frasi non stanno nel motore: stanno in pacchetti. Quelli di base sono in `AzerothUnspoken/Data/`; altri si aggiungono come addon separati che dipendono da `AzerothUnspoken` (vedi `AzerothUnspoken_Example`). Un pacchetto può aggiungere frasi, cornici narrative, vocabolario, traduzioni, nuove lingue, nuovi eventi, luoghi, NPC, dialoghi e storie.

La guida completa è in [AzerothUnspoken/PACK_FORMAT.md](AzerothUnspoken/PACK_FORMAT.md): descrive lo schema dati v2 (regole separate dai testi, varianti, voci, registri, profondità, tag di personalità, condizioni di memoria, relazioni, interlocutore e luogo), i dialoghi ambientali e le storie personali. **Gli esempi della guida sono provati dai test** come pacchetti esterni. Per scrivere frasi buone, leggi anche [CONTRIBUTING.md](CONTRIBUTING.md).

## Stato del progetto

| Cosa | Stato |
|---|---|
| **M0 Fondamenta**: architettura, compatibilità, diagnostica (S1); narratore privato, Chat Gateway, impostazioni, procedura guidata (S2) | **fatto**, provato solo fuori dal gioco |
| G1 Prova in gioco ([checklist](docs/G1_checklist.md)) | **da fare**, rimandata: serve l'utente con il client vero |
| **M1 Narrative Alpha**: schema dati v2 e validatore (S3), Narrative Director (S4), personalità e Total RP 3 (S5), memoria e diario (S6), relazioni (S6b), interlocutore e luogo (S6c), contenuti Alpha (S7) | **fatto**, provato solo fuori dal gioco |
| G2 Prova in gioco: arrivo nella foresta e ritorno (passi 65–68) | **da fare** |
| **M2 Living NPC**: NPC Alive, dialoghi ambientali (S8) | **fatto**, non provato in gioco |
| G3 Prova in gioco: il locandiere (passi 75–83) | **da fare** |
| **M3 Personal Stories**: Story Arcs (S9) | **fatto**, non provato in gioco (passi 84–92) |
| **R0–R4 e L0 Realismo**: misure e sonda delle API (R0), pacchetti di lingua e regionali (R1), l'archivio (R2), varietà della scelta, il mondo che descrive il client e i monologhi (R3a–R3c), emozioni e relazioni con i giocatori (R4, R4b), versi letterari (L0) | **fatto**, non provato in gioco (le sezioni R della checklist) |
| M4 Social RP (S10, prova G4 con due client), M5 release 1.0 (S11–S12) | da fare |

**Che cosa non è verificato.** Tutto ciò che richiede il client vero: gli eventi e le API del client (gossip, mercante, mappe, istanze, scontri), i numeri dei luoghi e degli NPC (`uiMapID`, `instanceID`, `npcID`: vengono dalla numerazione di Classic Era, issue [#36](https://github.com/Finland6738/azeroth-unspoken/issues/36)), l'aspetto reale delle finestre, il salvataggio delle SavedVariables, l'integrazione con Total RP 3 e, soprattutto, **il tono, il ritmo e la frequenza** delle frasi: i test controllano struttura, conteggi e regole, non la qualità letteraria. Le prove in gioco (G1–G4) sono nella [checklist](docs/G1_checklist.md); i problemi trovati diventeranno issue con l'etichetta `in-game`.

Il piano dettagliato, gli step e le note per chi sviluppa sono in [ROADMAP.md](ROADMAP.md). Le modifiche rilevanti per versione sono in [CHANGELOG.md](CHANGELOG.md). I problemi noti e le idee sono nelle [issue](https://github.com/Finland6738/azeroth-unspoken/issues).

## Sviluppo e test

Il repository ha questa struttura:

| Percorso | Contenuto |
|---|---|
| `AzerothUnspoken/` | l'addon (`Core/`, `Engine/`, `Systems/`, `Integration/`, `UI/`, `Data/`) |
| `AzerothUnspoken_enUS/`, `AzerothUnspoken_itIT/` | pacchetti di lingua: tutte le frasi di una lingua, divise per contesto sotto `Texts/`, caricate solo per la lingua scelta |
| `AzerothUnspoken_Kalimdor/`, `AzerothUnspoken_EasternKingdoms/` | pacchetti regionali: le regole delle frasi legate a un continente, caricate solo lì (i testi stanno nelle cartelle di lingua) |
| `AzerothUnspoken_Example/` | pacchetto di frasi di esempio |
| `AzerothUnspoken_Versi/` | pacchetto dei versi: prototipo di forme letterarie (iscrizioni, canzoni, filastrocche) |
| `Tests/` | test fuori dal gioco |
| `docs/` | specifica (GDD), architettura, ADR, riferimenti tecnici, checklist di prova |
| `archive/VociDiAzeroth*/` | prototipo originale, solo come riferimento |
| `ROADMAP.md` | milestone, step e stato di avanzamento |

**Test fuori dal gioco.** Usano [lupa](https://github.com/scoder/lupa), cioè Lua 5.1 come WoW, e un client simulato (`Tests/MockWoWAPI.lua`). Dalla radice del progetto:

```bash
python -m venv .venv
.venv/Scripts/python -m pip install lupa
.venv/Scripts/python -I -X utf8 Tests/run_tests.py AzerothUnspoken
```

Su Linux e macOS il percorso è `.venv/bin/python`. Il comando esce con codice 1 se un controllo fallisce. La cartella `.venv/` è locale e non va nel repository.

**Editor.** Il progetto è pensato per JetBrains WebStorm con i plugin **EmmyLua** e **WoW Lua Language Server**. `.luarc.json` imposta Lua 5.1, le variabili globali dell'addon e le cartelle da ignorare; le API di WoW sono fornite dal plugin e non si duplicano nel progetto. Le API pubbliche e le strutture dati sono annotate con EmmyLua.

**Dump delle API di Forever.** Per sapere se una funzione o un evento esistono nel client si consulta il dump di [Atraeau/WoW-Addons](https://github.com/Atraeau/WoW-Addons), clonato accanto al progetto (`..\WoW-Addons`) e **mai copiato** nel nostro repository. Vedi [docs/REFERENCES.md](docs/REFERENCES.md) e l'[ADR 0010](docs/adr/0010-forever-api-dump-as-reference.md).

Per contribuire (frasi, pacchetti, codice, issue) leggi [CONTRIBUTING.md](CONTRIBUTING.md).

## Documentazione

**Manuale per i giocatori:** il [wiki](https://github.com/Finland6738/azeroth-unspoken/wiki) è una guida completa all'uso (installazione, tutti i comandi e le impostazioni, ogni funzione, privacy, risoluzione dei problemi, domande frequenti), in inglese. La sua fonte è [docs/wiki/](docs/wiki/Home.md).

L'indice completo è in [docs/README.md](docs/README.md). La documentazione è in inglese, tranne la checklist delle prove in gioco e la specifica di progetto originale, che sono in italiano. I punti di partenza (in inglese, salvo diversa indicazione):

- [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md): moduli, flusso di un evento, dati, punti di estensione.
- [docs/adr/README.md](docs/adr/README.md): le decisioni di progetto, una per file.
- [docs/Immersion_Director_GDD_v1.0.md](docs/Immersion_Director_GDD_v1.0.md): la specifica di prodotto, in italiano (nel GDD il prodotto si chiama ancora "Immersion Director").
- [AzerothUnspoken/PACK_FORMAT.md](AzerothUnspoken/PACK_FORMAT.md): come scrivere un pacchetto.
- [docs/G1_checklist.md](docs/G1_checklist.md): la checklist delle prove in gioco, in italiano.

## Supporto e feedback

- **Bug e richieste di funzioni:** apri una issue con uno dei [moduli per le issue](https://github.com/Finland6738/azeroth-unspoken/issues/new/choose). Il modulo **Bug report** serve per qualcosa che non funziona come previsto (chiede la versione dell'addon, la build e la lingua del client e che cosa è successo); il modulo **Feature request** serve a proporre una nuova funzione o un miglioramento, descritta dal punto di vista del tuo gioco di ruolo. Non incollare in una issue nomi di altri giocatori, whisper, log della chat, nomi di account o percorsi di cartelle del tuo PC: usa segnaposto come `<player>` o `<account>`.
- **Feedback, idee e domande:** usa la [categoria Feedback delle GitHub Discussions](https://github.com/Finland6738/azeroth-unspoken/discussions/categories/feedback), per commenti generali, per parlarne prima di una richiesta formale o quando non sei sicuro che sia un bug.
- Scrivi issue e feedback preferibilmente **in inglese**, ma l'italiano va bene.

## Sostieni il progetto

Azeroth Unspoken è gratuito e resterà gratuito: ogni funzione è disponibile per tutti. Se ti piace e vuoi sostenerne lo sviluppo, puoi offrire un caffè all'autore su [Ko-fi](https://ko-fi.com/finland6738). Le donazioni sono del tutto facoltative e non sbloccano nulla. L'addon non le chiede mai: l'unico punto del gioco in cui compare il link a Ko-fi è la parte **Informazioni** della finestra dell'addon (`/au about`), fra i crediti, come casella da copiare.

## Licenza

Azeroth Unspoken è gratuito e il suo codice è aperto. Le sue frasi sono protette. I termini completi sono in [LICENSING.md](LICENSING.md) (in inglese); le ragioni nell'[ADR 0034](docs/adr/0034-licensing-gpl-code-reserved-phrases.md).

- **Codice:** [GPL-3.0 o successiva](LICENSE). Puoi studiarlo, modificarlo e condividerlo; le versioni condivise restano aperte con la stessa licenza. I pacchetti di frasi che usano solo l'interfaccia pubblica dei pacchetti possono avere qualunque licenza.
- **Frasi e dati narrativi:** [tutti i diritti riservati](LICENSE-CONTENT.md). Puoi giocarci, citarne brevi estratti, mostrarle in screenshot, video e dirette, e proporre correzioni e traduzioni. Copiarle in altre opere, ripubblicarle o usarle per addestrare sistemi di IA richiede un permesso scritto.
- **Pacchetto di esempio e guida ai pacchetti:** [MIT](AzerothUnspoken_Example/LICENSE), liberi da copiare per il tuo pacchetto.
- **Font, icone e logo** inclusi nella cartella dell'addon (`AzerothUnspoken/Media/`): i font sono sotto la SIL Open Font License, le icone e le forme sono disegnate dallo strumento del progetto e non si usa nessuna grafica di Blizzard. L'origine di ognuno è in [docs/third-party.md](docs/third-party.md) (in inglese).
- **Il logo della community NEBULA** (`assets/nebula/`, `Media/nebula_*_256.tga`) è usato con il permesso del suo proprietario e **non** è coperto dalla licenza del codice: non fa parte di ciò che concede la GPL-3.0 o successiva. Vedi [docs/third-party.md](docs/third-party.md) (in inglese).
- **Il nome "Azeroth Unspoken"** non è concesso in licenza: una versione modificata condivisa con altri deve avere un altro nome.

## Crediti

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/nebula/nebula-logo-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="assets/nebula/nebula-logo-light.png">
  <img src="assets/nebula/nebula-logo-light.png" alt="Logo della community NEBULA" width="160">
</picture>

- Ideazione e sviluppo: Finland.
- Un ringraziamento alla community **NEBULA**, di cui l'addon condivide lo stile e il logo. Il logo qui sopra è usato con il permesso del suo proprietario e non è coperto dalla licenza del codice ([docs/third-party.md](docs/third-party.md), in inglese). Gli stessi crediti sono nel gioco: la parte **Informazioni** della finestra dell'addon, oppure `/au about`.
- Licenza: il codice è GPL-3.0 o successiva, le frasi e i dati narrativi sono tutti i diritti riservati, il pacchetto di esempio è MIT e la documentazione è CC BY 4.0 (vedi [Licenza](#licenza)).
- Riferimenti tecnici consultati (non copiati): [Atraeau/WoW-Addons](https://github.com/Atraeau/WoW-Addons) per il dump delle API di Forever; [Warcraft Wiki](https://warcraft.wiki.gg/wiki/World_of_Warcraft_API) per la documentazione generale delle API. Elenco completo in [docs/REFERENCES.md](docs/REFERENCES.md).
- [Total RP 3](https://totalrp3.info/) è un addon dei suoi autori; Azeroth Unspoken lo usa solo come integrazione facoltativa.
- Se in futuro si useranno dati di [ForeverDB.net](https://foreverdb.net/) per preparare i registri locali, verrà citato qui con un link visibile.

*World of Warcraft® è un marchio di Blizzard Entertainment, Inc. Azeroth Unspoken è un addon fatto dai fan: un progetto indipendente, non affiliato a Blizzard Entertainment né da essa approvato. Le frasi sono originali e non riproducono testi del gioco.*
