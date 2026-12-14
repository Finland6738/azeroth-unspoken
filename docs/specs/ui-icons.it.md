# Icone: un nome, un'icona

> Versione italiana. L'originale inglese è [ui-icons.md](ui-icons.md); se differiscono, si correggono tutti e due.
>
> Il riferimento di ogni icona dell'interfaccia (UI-AC2, [ADR 0064](../adr/0064-the-interface-follows-azeroth-accord-material-3-rules-three-themes-colour-vision-one-main-window.md)).
> Completa [ui-style.it.md](ui-style.it.md), sezioni 6.8 e 9.3. `Tests/check_media.py` legge questo file e fallisce quando il codice,
> l'atlante e la tabella qui sotto non dicono la stessa cosa.

## 1. La regola

- **Un nome, un'icona.** La stessa parola ha la stessa icona in tutto l'addon, e dove Azeroth Accord ha la stessa parola ha l'icona di
  Accord.
- **Un'icona, un significato.** Prima di usare un'icona per una cosa nuova si guarda la sezione 3: se dice già altro, se ne sceglie
  un'altra.
- Un'icona **da sola**, senza una parola, ha sempre un tooltip con il suo nome.
- **Al tratto** di norma, **piena** per ciò che è attivo: la scheda scelta, la voce sullo schermo, un preferito.
- Le icone del gioco restano dove dicono una cosa del gioco (nessuna nell'interfaccia di oggi).
- **Per aggiungerne una**, nella stessa pull request: il suo nome di Material Symbols in `tools/make_icons.py` (lo strumento rifiuta un nome
  che il font non ha), gli elenchi di `AzerothUnspoken/UI/Assets.lua`, la sua riga nella sezione 3 di questo file e del gemello. Un nome
  che l'atlante non ha mostra `info`, così l'errore si vede.

## 2. Da dove vengono

[Material Symbols Rounded](https://fonts.google.com/icons) di Google, licenza Apache 2.0 (`Media/symbols-LICENSE.txt`,
[third-party.md](../third-party.md)), disegnate da `tools/make_icons.py` dal font ufficiale a un commit fissato: peso 400, grado 0,
dimensione ottica 24. L'atlante è `Media/symbols.tga`, 512 per 512, celle di 48 pixel, dieci per riga: 68 glifi al tratto, poi
28 pieni (96 celle su 100). Dimensioni nell'interfaccia: 20 nei pulsanti e nelle schede, 18 nei chip e nei pulsanti piccoli,
14 dentro una riga di testo, 32 sopra una tabella vuota, 24 sulla ruota delle emote.

| Tabella nel codice | Che cosa sceglie |
|---|---|
| `Assets.VOICE_ICONS` | le voci del narratore (sempre piene; proprietario, 2026-12-14) |
| `W.TONE_ICONS` | com'è andata: una riga di esito, una riga di un tooltip |
| `Theme.CUE_ICONS` | il secondo segno di uno stato, nelle due modalità della visione dei colori |
| `Emotes.ICONS` | i gruppi di emote sulla ruota |

## 3. Le icone dell'atlante

"Dove" è dove il codice la usa oggi; "—" vuol dire che è nell'atlante per un passo ancora da fare, che il significato nomina.

| Icona | Anche piena | Significato | Dove |
|---|---|---|---|
| `chevron_right` |  | "Qui si apre una scelta": girata in giù su un menu chiuso, in su su uno aperto | Select, chip del canale |
| `check` |  | Scelto; fatto; sì | caselle, chip, pulsante segmentato, menu, una domanda su un'identità, il segno di `ok` |
| `close` |  | Chiudi, annulla, togli una scelta, svuota un campo, scarta | fascia del titolo, avviso, campo di ricerca, tratti, persone incontrate, il segno di `err` |
| `south_east` |  | La presa che ridimensiona una finestra (UI-AC3) | — |
| `arrow_upward` |  | Ordine crescente | intestazioni delle tabelle, "Ordina per" |
| `arrow_downward` |  | Ordine decrescente | intestazioni delle tabelle, "Ordina per" |
| `arrow_back` |  | Torna all'elenco | diario (una storia, una canzone), dettaglio di una persona |
| `add` |  | Un passo in più | cursori, intensità della guida |
| `remove` |  | Un passo in meno | cursori, intensità della guida |
| `search` |  | Cerca | campo di ricerca |
| `info` | sì | Info: chi ha fatto l'addon, la licenza; anche ciò che appare per un nome che l'atlante non ha | Impostazioni > Info |
| `warning` |  | Attenzione: una cosa da sapere prima di proseguire | righe di esito, tooltip, il segno di `warn` |
| `error` |  | Non è riuscito | righe di esito, tooltip |
| `check_circle` |  | È riuscito | righe di esito, tooltip |
| `help` |  | Aiuto su una pagina (UI-AC3) | — |
| `lock` |  | Una cosa bloccata (UI-AC3: il diario mentre la memoria è spenta) | — |
| `history_edu` | sì | Il Diario | Impostazioni > Generale |
| `handshake` | sì | Le Relazioni, chi conosci | scheda del diario, relazioni (elenco vuoto, opzioni), Impostazioni > Generale |
| `psychology` | sì | L'Anima: i tratti, tuoi o di un'altra persona | finestra dell'anima, dettaglio di una persona, Impostazioni > Generale |
| `settings` | sì | Le impostazioni | ultima pagina della guida |
| `history` | sì | Ciò che è successo: i ricordi, la cronologia del narratore | scheda del diario, riquadro del narratore, Impostazioni > Narratore |
| `location_on` | sì | Luoghi | scheda del diario |
| `flag` | sì | Flag | scheda del diario |
| `schedule` | sì | Questa sessione | scheda del diario |
| `auto_stories` | sì | Storie | scheda del diario |
| `queue_music` | sì | Il canzoniere | scheda del diario |
| `list` | sì | L'elenco di tutti | scheda delle relazioni |
| `person_search` | sì | Persone incontrate, in attesa di una scelta | scheda delle relazioni, scheda del diario, la sua tabella vuota |
| `tune` | sì | Opzioni; ciò che regoli tu | scheda delle relazioni, dettaglio di una persona, Impostazioni > Generale |
| `palette` | sì | Aspetto | Impostazioni > Aspetto |
| `chat` | sì | Chat: ciò che gli altri possono leggere; un'emote senza un disegno suo | Impostazioni > Chat, ruota delle emote |
| `record_voice_over` | sì | Una voce: le impostazioni del narratore, la voce interiore del personaggio | Impostazioni > Narratore, finestra dell'anima |
| `mood` | sì | Emote | Impostazioni > Ruota delle emote |
| `favorite` | sì | Romanticismo | finestrella del romanticismo, una risposta di corteggiamento, la voce del romanticismo, Impostazioni > Romanticismo |
| `extension` | sì | Moduli | Impostazioni > Moduli |
| `privacy_tip` | sì | Privacy e consensi: ciò che prima chiede | Impostazioni > Privacy, relazioni (opzioni) |
| `school` |  | La guida iniziale | Impostazioni > Generale |
| `push_pin` | sì | Tenuto per sempre | un ricordo permanente |
| `delete` |  | Elimina una cosa | Impostazioni > Ruota delle emote (un preset) |
| `delete_sweep` |  | Dimentica tutto | diario, relazioni |
| `file_export` |  | Esporta come testo da copiare | diario, relazioni |
| `edit` |  | Modifica un testo (UI-AC4: la proposta) | — |
| `person_add` |  | Aggiungi una persona | persone incontrate |
| `person_off` |  | Rimuovi una persona | dettaglio di una persona |
| `restart_alt` |  | Ricomincia da neutro | finestra dell'anima |
| `refresh` |  | Di nuovo al posto o ai valori iniziali | Impostazioni (posizioni delle finestre e del narratore, fette della ruota) |
| `keyboard` |  | Tasti | Impostazioni > Ruota delle emote, ultima pagina della guida |
| `content_copy` |  | Copia (UI-AC3: la casella di Ko-fi) | — |
| `share` |  | Condividi un pezzo del Bardo | riquadro del narratore |
| `star` | sì | Un preferito | canzoniere |
| `ink_pen` |  | Il pulsante per parlare: una frase del tuo personaggio | pulsante per parlare |
| `pause` |  | Metti in pausa il narratore | riquadro del narratore |
| `play_arrow` |  | Riprendi il narratore | riquadro del narratore |
| `visibility_off` |  | Fuori dalla vista: nascondi il riquadro; un argomento da evitare | riquadro del narratore, finestra dell'anima |
| `menu_book` | sì | La voce del narratore | riquadro del narratore |
| `visibility` | sì | La voce interiore; ciò che l'addon ha osservato | riquadro del narratore, dettaglio di una persona |
| `person` | sì | La voce del personaggio | riquadro del narratore |
| `forum` | sì | La voce di un PNG, un dialogo | riquadro del narratore |
| `music_note` | sì | La voce del Bardo | riquadro del narratore |
| `waving_hand` |  | Solo sulla ruota delle emote: saluti | ruota delle emote |
| `train` |  | Solo sulla ruota delle emote: il treno | ruota delle emote |
| `swords` |  | Solo sulla ruota delle emote: una provocazione | ruota delle emote |
| `shield` |  | Solo sulla ruota delle emote: mostrare la forza | ruota delle emote |
| `skull` |  | Solo sulla ruota delle emote: il pollo | ruota delle emote |
| `crown` |  | Solo sulla ruota delle emote: inchini | ruota delle emote |
| `notifications` |  | Solo sulla ruota delle emote: la mucca | ruota delle emote |
| `shopping_bag` |  | Solo sulla ruota delle emote: mangiare e bere | ruota delle emote |
| `fiber_manual_record` |  | Solo sulla ruota delle emote: lacrime e lutto | ruota delle emote |

## 4. Eccezioni volute

- **La ruota delle emote** distingue gruppi di emote, in un cerchio dove ogni fetta ha il nome sotto: lì un'icona sta per un gesto, non per
  una parte dell'addon. Può usare un'icona della tabella qui sopra (`favorite` per un bacio, `flag` per un saluto militare, `menu_book` per
  una preghiera, `schedule` per il riposo, `warning` per la rabbia, `star` per un'esultanza, `check` e `close` per sì e no, `arrow_upward` per
  indicare, `music_note` per un ballo, `mood` per una risata). UI-AC4 può scegliere glifi più vicini.
- **`visibility`** è la voce interiore e anche ciò che l'addon ha osservato di una persona: tutte e due sono uno sguardo, e non stanno mai
  nella stessa pagina.
