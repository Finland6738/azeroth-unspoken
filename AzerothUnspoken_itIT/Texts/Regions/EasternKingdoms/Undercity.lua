-- Italian texts of the regional pack eastern_undercity (content wave W01). The rules are in AzerothUnspoken_EasternKingdoms/Undercity.lua.
local AU = AzerothUnspoken

AU:RegisterRegionalTexts("tirisfalglades", "itIT", "eastern_undercity", [==[
	["und.journey.arrival.01"] = {
		"scende dal pipistrello sul lastricato spaccato tra le rovine, poi si avvia agli ascensori che sprofondano verso la città.",
		"atterra all'ombra del palazzo caduto e si volta verso i grandi ascensori, mentre il bagliore verde sale già dal basso.",
		"scivola giù dalla groppa del pipistrello tra colonne spezzate, con le membra rigide per il volo, e cerca la via per scendere.",
	},
	["und.journey.arrival.02"] = {
		"Casa, o quello che ne abbiamo fatto. Le rovine sopra, la città sotto, e in mezzo la pace della Dama Oscura.",
		"Sotto Lordaeron, ancora una volta. Non è calda e non è luminosa, ma è nostra, e nessuno ce l'ha regalata.",
	},
	["und.journey.arrival.03"] = {
		"Giù dal pipistrello. Le ginocchia sono rimaste lassù.",
		"Mai più su quell'affare. Fino alla prossima volta, s'intende.",
	},
	["und.journey.start.01"] = {
		"risale dalle profondità della città e monta sul pipistrello che aspetta; un attimo dopo le rovine sono una macchia grigia là sotto.",
		"si lascia alle spalle il bagliore verde della città per l'aria aperta, aggrappandosi a un pipistrello che sale a colpi d'ala oltre le torri spezzate.",
		"scambia i canali col cielo in un solo balzo, mentre l'addestratore dei pipistrelli torna già verso le rovine.",
	},
	["und.journey.start.02"] = {
		"Fuori dalla città e dritti nel cielo. Dopo la melma, persino il vento profuma di regalo.",
		"Su, lontano dal verde. Qualunque cosa ci aspetti là fuori, almeno ha il cielo per soffitto.",
	},
	["und.journey.start.03"] = {
		"Pipistrelli. Ma certo, pipistrelli. I Reietti non fanno mai niente nel modo più comodo.",
		"Piano, ali. Non sono mica una falena.",
		"Stai fermo, coso di cuoio. Vorrei atterrare in un pezzo solo.",
	},
	["und.muse.01"] = {
		"I canali emanano un verde malato, denso come una zuppa, e qui nessuno ci getta nemmeno un'occhiata.",
		"Melma verde in ogni canale, che illumina la pietra dal basso. Quaggiù passa per un fiume.",
		"L'intera città è illuminata dalla sua melma. Quel verde ti entra nei vestiti e non se ne va più.",
	},
	["und.muse.02"] = {
		"osserva un abominio passare durante la ronda, la carne cucita che ondeggia, il pavimento di pietra che trema appena a ogni passo.",
		"si fa da parte per un enorme abominio di pattuglia; quello non abbassa lo sguardo, e il suolo vibra sotto il suo peso.",
	},
	["und.muse.03"] = {
		"Più in basso, nel Quartiere Reale, la Regina Banshee tiene la sua corte. Tutta la città sembra trattenere il fiato attorno a lei.",
		"La Dama Oscura governa dalla sala più interna. Qui tutto si piega verso quel silenzio, come l'acqua verso uno scolo.",
	},
	["und.muse.04"] = {
		"Dopo un po' l'odore non lo senti più. È questo che mi preoccupa.",
		"Posto incantevole. Porta uno stomaco forte, oppure nessuno.",
	},
	["und.muse.05"] = {
		"Sopra le nostre teste la sala del trono di Lordaeron è aperta al cielo. Noi viviamo nelle sue cantine, e certi giorni mi sembra proprio giusto.",
		"Un tempo i vivi passeggiavano nelle sale lassù e seppellivano i loro morti quaggiù. Ora i morti tengono casa di sotto, e le sale sono macerie.",
		"Forse una volta stavo nella piazza qui sopra, ad applaudire una parata. Il ricordo c'è, sotto tutto il resto, come una moneta sotto le assi del pavimento.",
	},
	["und.muse.06"] = {
		"L'Apothecarium ronza di vetri che gorgogliano e di voci sommesse. Preferirei non sapere cosa c'è nei grandi tini. E vorrei tanto saperlo.",
		"Dall'Apothecarium escono fumi di colori che non dovrebbero esistere. Là dentro qualcuno è molto indaffarato, e molto soddisfatto.",
	},
	["und.muse.07"] = {
		"Niente cielo, quaggiù. Alzo gli occhi per abitudine e trovo pietra. Ai Reietti non sembra mancare.",
		"Un'intera città senza vento né stagioni. I miei alleati qui stanno a loro agio; io continuo a contare i passi fino agli ascensori.",
	},
	["und.muse.08"] = {
		"Nel Quartiere del Commercio gli affari vanno bene. La morte non ha guarito nessuno dal vizio di mercanteggiare.",
		"Mercanti che gridano i prezzi tutt'attorno all'anello, impiegati della banca che contano alla luce delle lampade. Certi mestieri sopravvivono a chi li fa.",
	},
	["und.muse.09"] = {
		"Ogni anello di questo posto è uguale a quello prima. Da che parte erano gli ascensori?",
		"È la seconda volta che faccio questo giro. La città mi sta prendendo in giro, ne sono {g:sicuro|sicura}.",
	},
	["und.muse.10"] = {
		"ascolta i rumori della città: acqua che gocciola, martelli lontani, una voce che si alza tra le volte e che la pietra inghiotte.",
		"si ferma sotto le arcate buie, dove ogni passo rimbalza due volte, un po' più lento di come è partito.",
	},
	["und.npc.banker.01"] = {
		"Tienimelo al sicuro, va bene? Non che qui qualcuno abbia fretta di spenderlo.",
		"Chiudilo bene. In questa città perfino le monete hanno l'aria stanca.",
	},
	["und.npc.guard.01"] = {
		"La guardia mi guarda passare senza una parola né un battito di ciglia. In questa città niente spreca fatica.",
		"Una sentinella della città, immobile, paziente come la pietra che la circonda. Dubito che le sfugga granché.",
	},
	["und.npc.innkeeper.01"] = {
		"riceve dall'oste un inchino che scricchiola un poco, e l'offerta di un angolo tranquillo.",
		"scambia due parole con l'oste, di una cortesia impeccabile e con un sorriso che ormai è soprattutto un ricordo.",
	},
	["und.quest.01"] = {
		"Fatto. Quaggiù persino la gratitudine arriva un po' fredda.",
		"Finito. Qualcuno in questa città se ne ricorderà, a modo suo, asciutto.",
		"Sistemato. Ora, sotto queste volte dev'esserci pure una panca che non sia umida.",
	},
	["und.quest.02"] = {
		"Un servizio reso alla Dama Oscura. Ci ha restituito la volontà; il minimo che posso fare è usare la mia.",
		"Siamo pochi, quindi ogni compito portato a termine conta. Questo l'ho portato a termine.",
		"Fatto, per Sylvanas e per chi tra noi, al risveglio, non aveva più nessuno da ritrovare.",
	},
	["und.quest.03"] = {
		"prende il compenso sotto il bagliore verde della città e lo mette via senza contarlo.",
		"riceve un asciutto ringraziamento e qualche moneta, poi torna nel lento viavai dell'anello.",
	},
	["und.rest.01"] = {
		"Al sicuro sotto la pietra. La strada può aspettare fuori, in cima agli ascensori, dove deve stare.",
		"Dentro la città, o meglio sotto. Le spalle si sciolgono, che io lo voglia o no.",
		"Quaggiù niente mi dà la caccia. È uno strano conforto, ma è un conforto.",
	},
	["und.rest.inn.01"] = {
		"si sistema in un angolo della locanda del Quartiere del Commercio, dove gli avventori parlano piano e il silenzio non disturba nessuno.",
		"si siede nella locanda del Quartiere del Commercio; una tazza compare sul tavolo senza che nessuno l'abbia chiesta.",
	},
	["und.ret.01"] = {
		"La stessa luce verde, gli stessi echi lenti. La città non è cambiata dall'ultima volta che sono {g:sceso|scesa} quaggiù, e scopro di esserne {g:contento|contenta}.",
		"Eccomi ancora quaggiù. So quale ascensore cigola e quale mercante fa la cresta sul prezzo. È un modo di sentirsi a casa.",
	},
	["und.sub.magic.01"] = {
		"Il Quartiere della Magia. Qui l'aria pizzica, e le ombre negli angoli non corrispondono sempre a chi le proietta.",
		"Gli incantesimi restano sospesi nell'aria del Quartiere della Magia come la polvere in una biblioteca. Meglio non toccare niente.",
	},
	["und.sub.rogues.01"] = {
		"entra nel Quartiere dei Ladri, dove le conversazioni calano a un mormorio e riprendono solo dopo il suo passaggio.",
		"entra nel Quartiere dei Ladri sotto gli occhi di figure che sembrano non avere niente da fare, e lo fanno con molta attenzione.",
	},
	["und.sub.trade.01"] = {
		"entra nel Quartiere del Commercio, un ampio anello di botteghe, banchieri e banditori, dove ogni voce rimbalza sulla pietra delle volte.",
		"si immerge nel viavai del Quartiere del Commercio, coi mercanti che chiamano dalle nicchie e un odore di pergamena vecchia e olio di lampada sospeso su tutto.",
	},
	["und.sub.war.01"] = {
		"Il Quartiere della Guerra. Bene. Mi serviva il suono dell'acciaio.",
		"Quartiere della Guerra. Lame affilate, pazienza corta. Mi troverò bene.",
	},
	["und.wc.rain.01"] = {
		"Piove sulle rovine, a sentire il rumore. Quaggiù arriva come un gocciolio lento attraverso la pietra, e arriva tardi.",
		"Lassù sta piovendo su Lordaeron. La città se ne accorge solo dall'umido che striscia lungo i muri.",
		"I canali salgono di un dito: lassù piove, dunque. Quaggiù nessuno alza lo sguardo.",
	},
	["und.greet.w02.01"] = {
		"Buonasera, o buongiorno. Quaggiù è difficile dirlo. Salute, in ogni caso.",
		"Salute. Attenzione ai canali: quello che ci cade dentro non lo restituiscono.",
	},
	["und.muse.w02.01"] = {
		"Accanto alla Regina Banshee c'è un signore del terrore, tutto ali e cortesia. Qui, quando se ne parla, si abbassa la voce, e se ne parla di rado.",
		"Varimathras non lascia il Royal Quarter e sorride al nulla. I Reietti lo tengono d'occhio come si guarda un fuoco acceso troppo vicino al tetto di paglia.",
	},
	["und.muse.w02.02"] = {
		"segue la curva dell'anello oltre nicchie dove un tempo giacevano bare, ora piene di casse e di pezze di stoffa.",
		"passa davanti a un'alcova scavata per i morti tanto tempo fa, dove adesso un mercante tiene la bilancia e una lampada.",
	},
	["und.muse.w02.03"] = {
		"Ratti in ogni angolo, grassi e per niente intimoriti. Nessuno qui sembra badarci, e non so bene cosa dica di questa gente.",
		"Un ratto mi ha appena guardato come se {g:l'intruso|l'intrusa} fossi io. Quaggiù, forse, non ha tutti i torti.",
	},
	["und.muse.w02.04"] = {
		"In città si dice che gli speziali stiano preparando una nuova piaga, da rivolgere contro il Flagello. Nessuno dice contro cos'altro potrebbe rivolgersi.",
		"Una piaga per combattere una piaga. Quaggiù la voce gira così, a mezza bocca, e nessuno sembra trovarla strana.",
	},
	["und.quest_complete.w02.01"] = {
		"riceve un cenno da un viso che ormai si muove poco, e scopre che vale più di tanti sorrisi.",
		"si scosta dal banco mentre il compenso viene posato da dita grigie e attente.",
	},
	["und.quest_complete.w02.02"] = {
		"Fatto. Non applaudite tutti insieme. O non applaudite affatto, va bene lo stesso.",
		"Finito. Direi che ha rallegrato il posto, ma per quello ci vorrebbe ben altro.",
	},
	["und.weather_change.w02.01"] = {
		"Tuoni lassù, smorzati da tutta quella pietra. Quaggiù sembra qualcuno che sposta i mobili in una stanza lontana.",
		"Un temporale sulle rovine, a giudicare dal brontolio. Le lampade non tremano nemmeno.",
	},
	["und.dawn.w05.001"] = {
		"nota che chi scende dagli ascensori è cambiato: meno lanterne in mano, più facce che sbattono le palpebre per l'alba di lassù.",
		"sente le guardie degli ascensori darsi il cambio mentre l'alba spunta sopra le rovine, invisibile e ignorata quaggiù.",
		"non vede nessuna alba, solo i primi corrieri della giornata che scendono di fretta le rampe con il freddo del mattino ancora addosso.",
	},
	["und.dusk.w05.001"] = {
		"Il tramonto, lassù a Tirisfal. Quaggiù le lampade erano già accese, e accese resteranno. La città non conosce la sera.",
		"Lassù la luce se ne va. Quaggiù esce più gente, come se il crepuscolo fosse il mattino della città.",
		"Il giorno finisce sopra le rovine, e le volte si animano un po'. A quanto pare, molti Reietti preferiscono mettersi in strada al crepuscolo.",
	},
	["und.farewell.w05.001"] = {
		"Addio. Non sporgerti sui canali: si sporgono anche loro.",
		"Io vado. Saluta gli ascensori da parte mia, e da parte delle mie ginocchia.",
		"Stammi bene. E se un ratto ti propone un affare, rifiuta.",
	},
	["und.farewell.w05.002"] = {
		"Buon cammino, e che la strada ti riporti in queste sale.",
		"Strade sicure, lassù. La città resterà qui, come sempre.",
	},
	["und.farewell.w05.003"] = {
		"Alla prossima. Stai alla larga dalle porte dell'Apothecarium: da lì le cose escono di corsa.",
		"Arrivederci. Su con l'ascensore, e occhio ai pipistrelli all'uscita.",
	},
	["und.greet.w05.001"] = {
		"Salute. Occhio a dove metti i piedi: quaggiù il pavimento suda.",
		"Ciao. Vieni, spostiamoci dal viavai degli ascensori.",
	},
	["und.greet.w05.002"] = {
		"Che piacere incontrarti sotto il tetto della Dama Oscura.",
		"Salve. Che le lampade di questa città ti rischiarino la strada.",
	},
	["und.greet.w05.003"] = {
		"Ehi, tranquillità: quaggiù nessuno morde. Be', quasi nessuno.",
		"Ehilà! Che bello incontrare qualcuno in una città dove quasi tutti saltano i convenevoli.",
	},
	["und.jest.w05.001"] = {
		"Undercity: l'unica città dove 'stanco morto' è una voce del censimento.",
		"Ho chiesto a uno speziale qualcosa per il mal di testa. Mi ha chiesto quale testa, e di chi.",
		"A Undercity l'affitto costa poco. I vecchi inquilini non ci abitavano più.",
	},
	["und.journey.w05.001"] = {
		"scende con l'ascensore dentro la pietra, mentre l'apertura del pozzo si restringe lassù fino a diventare un ricordo.",
		"resta sulla piattaforma che scende mentre l'aria si fa fresca e immobile, e l'ultimo vento del volo si perde a ogni braccio di discesa.",
		"mette piede in fondo al pozzo con il volo che ancora ronza nelle gambe, e i primi odori della città {g:gli|le} vengono incontro.",
	},
	["und.journey.w05.002"] = {
		"Dalla groppa del pipistrello la città non si vede affatto: solo un castello spezzato su un'altura. Undercity comincia soltanto quando ci passi sotto.",
		"Lassù Lordaeron è una rovina che si potrebbe credere deserta. Poi l'ascensore ti porta giù, e la rovina si rivela una cantina piena di gente.",
	},
	["und.journey.w05.003"] = {
		"Tutto quello che ho addosso adesso sa di pipistrello. La città non se ne accorgerà; io sì.",
		"Il mantello puzza come l'interno di un campanile. Delizioso. Quaggiù mi mimetizzo alla perfezione.",
		"Vento lassù, umido quaggiù. Il cappello l'ho perso da qualche parte nel mezzo.",
	},
	["und.journey.w05.004"] = {
		"Ho ancora nelle orecchie il battito di quelle ali di cuoio. Quaggiù svanisce piano, dentro il gocciolio e le voci basse.",
		"Per un po' le ali del pipistrello sono state la cosa più rumorosa del mondo. Ora lo è una goccia, da qualche parte alla mia sinistra, e ne sono {g:grato|grata}.",
	},
	["und.journey.w05.005"] = {
		"Fuori dal cielo aperto e di nuovo sotto la pietra. I vivi lo chiamano scendere; per noi è entrare.",
		"Il volo è roba da vivi, vento compreso. Questo, il fresco e il silenzio sotto la pietra, è fatto per quelli come me.",
	},
	["und.journey.w05.006"] = {
		"A metà discesa l'aria cambia: il freddo pulito lascia il posto a un odore fresco e chiuso, con qualcosa di amaro sotto. Undercity, dunque.",
		"Prima il vento, poi le rovine, poi questo: aria ferma che sa appena di olio da lampada e pietra vecchia. I polmoni ci mettono un momento ad abituarsi.",
	},
	["und.journey.w05.007"] = {
		"scende dalla notte di lassù in una città che non si è mai accorta che fosse notte, con le lampade accese come sempre.",
		"lascia il buio delle rovine per il buio delle volte, e scopre che il secondo è meglio illuminato.",
		"arriva da un cielo notturno pieno di vento nelle volte senza vento, dove l'ora non conta e le lampade non dormono mai.",
	},
	["und.journey.w05.008"] = {
		"scende la rampa dagli ascensori dopo il lungo volo, una mano sulla parete fredda finché il pavimento smette di ondeggiare.",
		"arriva ai piedi degli ascensori con le membra rigide per il lungo volo, e si concede un momento perché la pietra smetta di muoversi sotto i piedi.",
	},
	["und.journey.w05.009"] = {
		"Tanto tempo in groppa a un pipistrello. Le mani stringono ancora, anche se non c'è più niente da stringere.",
		"Un volo lungo, e adesso una lunga camminata attorno agli anelli. Chi ha progettato questa città non ha mai dovuto portare uno zaino.",
	},
	["und.journey.w05.010"] = {
		"scende con l'ascensore con la pioggia che ancora cola dal mantello, lasciando sulla pietra una scia scura che l'umido della città inghiotte presto.",
		"esce dall'ascensore {g:fradicio|fradicia} per il volo sotto la pioggia, scuotendo una manica mentre le gocce ticchettano sulla piattaforma.",
	},
	["und.journey.w05.011"] = {
		"Arrivando su Tirisfal nella nebbia non ho visto che grigio, finché le rovine non sono spuntate di colpo. Quaggiù almeno il buio è onesto.",
		"La nebbia si è mangiata tutto il volo. Sotto terra, per una volta, vedo più lontano che in cielo.",
	},
	["und.journey.w05.012"] = {
		"Pipistrello, ascensore, rampa. Adesso, da che parte è la banca, prima che mi scordi il motivo del viaggio?",
		"Finalmente giù. Qualcuno mi indichi il Trade Quarter: ho monete che mi bruciano in tasca.",
	},
	["und.journey.w05.013"] = {
		"passa davanti alle guardie silenziose ai piedi degli ascensori, ancora {g:intento|intenta} a sciogliere dai capelli i nodi del volo.",
		"si allontana dagli ascensori sotto lo sguardo delle sentinelle di guardia, il vento del viaggio ancora impigliato nei vestiti.",
	},
	["und.journey.w05.014"] = {
		"Dall'alto Tirisfal sembrava quasi tranquilla: campi grigi, una strada spezzata, un castello senza tetto. Cosa ci vive lo scopri solo atterrando.",
		"Ho visto la vecchia capitale di Lordaeron venir fuori dai boschi grigi e ho pensato: qualcuno, una volta, è stato felice qui. Poi il pipistrello è sceso, e il pensiero con lui.",
	},
	["und.journey.w05.015"] = {
		"Sotto il tetto della Dama Oscura. Se c'è bisogno di me, sono qui.",
		"Eccomi, al servizio della città. Indicatemi dove servo.",
	},
	["und.journey.w05.016"] = {
		"Freddo lassù in cielo, freddo quaggiù, ma non è lo stesso freddo. Quello del cielo morde; questo aspetta.",
		"Ho scambiato il freddo del vento con quello della pietra. Il primo ti schiaffeggia, il secondo si sistema per restare a lungo.",
		"Il gelo del cielo era tagliente e pulito. Questo è più morbido e più vecchio, e ha intenzione di farmi compagnia.",
	},
	["und.journey.w05.017"] = {
		"si toglie un ciuffo di pelo di pipistrello da una spalla, poi un altro, poi rinuncia ed entra in città con il resto addosso.",
		"annusa i guanti, fa una smorfia per l'odore di cuoio e di bestia, e decide che i canali lo copriranno.",
	},
	["und.journey.w05.018"] = {
		"In fondo agli ascensori la città si apre, e tutti i suoi suoni si fondono in un unico lungo mormorio, raccolto nella pietra come acqua in una coppa.",
		"Dopo l'aria aperta, le volte sembrano l'interno di una grande conchiglia. Ci appoggi l'orecchio e senti tutta la città sussurrare.",
	},
	["und.journey.w05.019"] = {
		"Promemoria per la prossima volta: il pipistrello non rallenta per le rovine.",
		"Quel pipistrello ha preso l'ultima torre così da vicino che avrei potuto spolverarla.",
		"I miei complimenti al pipistrello. Le mie lamentele a chi gli ha insegnato ad atterrare.",
	},
	["und.journey.w05.020"] = {
		"Adesso sono tra i Reietti. Alleati, dice il Capoguerra. Io abbasso comunque la voce, come si fa in casa d'altri.",
		"La loro città, il loro silenzio. Quaggiù sono ospite, e ogni lampada sembra saperlo.",
	},
	["und.journey.w05.021"] = {
		"scende dagli ascensori con ancora negli occhi la sala di sopra: colonne spaccate, un podio vuoto, edera nelle giunture della pietra.",
		"arriva dalle rovine di sopra, dove l'antico splendore di Lordaeron giace in pezzi, nella città cresciuta nelle sue cantine.",
	},
	["und.journey.w05.022"] = {
		"Sulle rovine stava spuntando l'alba quando il pipistrello è arrivato. Quaggiù è la solita ora illuminata dalle lampade, e a nessuno sembra importare.",
		"Sono {g:arrivato|arrivata} in volo con l'alba e sono {g:sceso|scesa} dall'ascensore in nessuna ora. La città tiene il suo tempo, e ho il sospetto che sia tardi.",
	},
	["und.journey.w05.023"] = {
		"si unisce al lento flusso dell'anello ai piedi degli ascensori, mentre il viaggio si rimpicciolisce alle spalle a ogni passo.",
		"si lascia gli ascensori alle spalle e si fa portare dalla curva dell'anello, oltre le prime lampade e le prime porte aperte.",
	},
	["und.journey.w05.024"] = {
		"Arrivo in una città di morti, a dorso di pipistrello, passando per un palazzo in rovina. Detta ad alta voce, la mia giornata sembra un delirio da febbre.",
		"Pipistrello, rovina, ascensore, cripta. Certi viaggi finiscono in una locanda accogliente. I miei finiscono in una volta di pietra.",
	},
	["und.journey.w05.025"] = {
		"Un pavimento che sta fermo. Un momento: lo stomaco sta ancora scendendo.",
		"Piedi sulla pietra, finalmente. Quell'ascensore scende più in fretta del pipistrello.",
	},
	["und.memory_return.w05.001"] = {
		"scende dall'ascensore e si dirige alla banca senza guardarsi intorno, come fanno i frequentatori abituali di questa città.",
		"percorre l'anello con il passo calmo di chi non ha più bisogno di leggere le insegne.",
		"prende una scorciatoia per un passaggio laterale che conoscono solo gli habitué, e sbuca esattamente dove si aspettava.",
	},
	["und.memory_return.w05.002"] = {
		"Settimane in giro, e mi aspettavo quasi che la città fosse andata avanti senza di me. Non è così. Quaggiù niente va avanti: in fondo è proprio questo il senso.",
		"Tanto tempo via, e Undercity ha conservato tutto com'era, fino al gocciolio vicino alla banca. I morti sono bravi a conservare le cose.",
	},
	["und.muse.w05.001"] = {
		"L'ascensore geme per tutta la discesa, le catene reggono il peso, e l'apertura lassù si restringe a una moneta, poi a niente.",
		"Ogni discesa con l'ascensore è come farsi calare in un pozzo che qualcuno ha dimenticato di riempire. Le catene si lamentano, e qui nessuno le sente più.",
		"A furia di prendere l'ascensore impari quale cigolio vuol dire metà strada. Lo sto imparando. Non so se ci tengo.",
	},
	["und.muse.w05.002"] = {
		"Niente canto d'uccelli, niente cani che abbaiano, niente bambini tra i piedi. Una città, scopro, è soprattutto il rumore dei vivi, e questa ne fa a meno.",
		"Più della luce, quaggiù manca il rumore minuto: un bambino da qualche parte, un cane a una porta, una gallina che protesta. Il silenzio occupa il posto che hanno lasciato.",
		"Tra le volte risuona un colpo di tosse, e tre Reietti si voltano a guardare. Quaggiù i rumori dei vivi arrivano lontano, e si fanno notare.",
	},
	["und.muse.w05.003"] = {
		"La Regina Banshee era un tempo generale dei ranger, e difendeva le foreste del suo popolo dallo stesso principe che poi la uccise. Ora regna sotto le sale di suo padre. C'è una forma, in tutto questo, che non riesco a smettere di guardare.",
		"Cadde difendendo Quel'Thalas, e il campione del Re dei Lich ne fece la sua serva. Lei si riprese la volontà. Tutto, in questa città, comincia da lì.",
	},
	["und.muse.w05.004"] = {
		"Un mercante si è appena rilegato un dito con un pezzo di spago, e ha continuato a contare il resto. Ho visto gente fare più storie per una manica strappata.",
		"Punti alla mandibola, fil di ferro al polso, una pezza di tela dove c'era una spalla. I Reietti si rammendano come un contadino aggiusta un recinto: senza cerimonie.",
		"Un impiegato della banca si è fermato a rimettersi a posto un occhio, si è scusato e ha finito le mie carte. Il servizio qui è impeccabile.",
	},
	["und.muse.w05.005"] = {
		"Qui chi vende cibo vende soprattutto funghi. Cresciuti da qualche parte nel buio, immagino, e ho deciso di non chiedere su cosa.",
		"Funghi in un cesto, pallidi, grassi e un po' umidi. A Undercity questa è verdura fresca, e il mercante ne va giustamente fiero.",
		"Ho comprato un tortino di funghi per educazione. Era sorprendentemente buono, e non ho intenzione di chiedermi perché.",
	},
	["und.muse.w05.006"] = {
		"Alcuni sacerdoti dei Reietti invocano ancora la Luce, e lei risponde, a modo suo. Altri l'hanno lasciata per l'ombra e dicono che la Luce non è mai venuta mentre morivano. Sembrano tutti molto sicuri.",
		"I Reietti ora hanno una fede tutta loro, la Forgotten Shadow, per chi è stato deluso dalla Luce. È un credo duro. Si addice alle cantine.",
	},
	["und.muse.w05.007"] = {
		"Ogni Reietto qui è stato un tempo un burattino del Re dei Lich. Parlano del Flagello come un prigioniero liberato parla del carceriere: a bassa voce, e con un coltello a portata di mano.",
		"La guerra che conta per questa città non è contro l'Alleanza. È a est, nelle Plaguelands, contro il padrone che avevano un tempo.",
	},
	["und.muse.w05.008"] = {
		"I soldati dei Reietti tengono il Bulwark, al limite delle Plaguelands, tra Tirisfal e il Flagello. Ogni cassa che lascia il Trade Quarter diretta a est sembra finire lì.",
		"Quaggiù si parla del Bulwark come altre città parlano di una muraglia: sottile, fredda, e l'unica cosa tra la città e i morti che ancora obbediscono.",
	},
	["und.muse.w05.009"] = {
		"A sud, oltre Silverpine, i Reietti premono contro i lupi di Arugal e i cancelli chiusi di Gilneas. Gli umani si sono murati dentro. I morti hanno abbastanza pazienza da aspettare fuori.",
		"Più a sud, a Shadowfang Keep, un mago folle tiene un branco di worgen. I Reietti ne tornano con rapporti, e con la pazienza molto corta.",
	},
	["und.muse.w05.010"] = {
		"A Hillsbrad i Reietti di Tarren Mill e gli umani di Southshore si guardano in cagnesco da un capo all'altro di pochi campi. Quaggiù ne parlano come di una partita su una scacchiera, e dei contadini come di pedine.",
		"Gli speziali mandano i loro intrugli più nuovi a sud, alle fattorie di Hillsbrad, si dice, per scoprire cosa fanno ai vivi. Qui nessuno pensa che serva abbassare la voce.",
	},
	["und.muse.w05.011"] = {
		"In questa città nessuno ti chiede come stai. Viste le risposte che riceverebbe, è una gentilezza.",
		"Ho detto a un mercante che lo trovavo bene. Ha riso così forte che ha dovuto risistemarsi la mascella.",
	},
	["und.muse.w05.012"] = {
		"si stringe nel mantello contro un freddo umido che sembra uscire dai muri stessi.",
		"si sfrega le mani contro il freddo delle volte, che penetra e si sistema, paziente come un pigionante.",
	},
	["und.muse.w05.013"] = {
		"segue con un dito un nome inciso in un pilastro tanto tempo fa, le lettere quasi lisciate dalle spalle di chi passa.",
		"si ferma sotto un arco dove è ancora scolpito lo stemma del vecchio regno, scheggiato ma ostinatamente leggibile.",
		"spolvera una ghirlanda di pietra scolpita su un muro, fatta per gente in lutto che non immaginava chi un giorno ci sarebbe passato davanti.",
	},
	["und.muse.w05.014"] = {
		"Una tauren attraversa il Trade Quarter a corna basse sotto ogni arco, e chiede scusa alla pietra ogni volta che la sfiora.",
		"Un orco alla banca tiene una mano vicino all'ascia e l'altra sul naso. Alleati, ha detto il Capoguerra. Nessuno ha promesso che sarebbe stato comodo.",
	},
	["und.muse.w05.015"] = {
		"Furono i tauren a parlare per i Reietti davanti al fuoco del Capoguerra, sperando che si trovasse una cura. Non tutti i Reietti ne vogliono una. È difficile da spiegare a un popolo gentile.",
		"Una cura: questo speravano i tauren quando garantirono per i Reietti. Quaggiù quella speranza viene messa da parte con garbo, come un regalo della taglia sbagliata.",
	},
	["und.muse.w05.016"] = {
		"Ho smesso di chiedere cosa ci sia nei barili, quaggiù. Le risposte non erano mai di quelle rassicuranti.",
		"Ogni cassa di questa città ha un'etichetta scritta con cura, e nessuna dice cosa c'è dentro. Lo rispetto.",
		"Quel barattolo si è appena mosso. No, non lo compro. No, non voglio sapere.",
	},
	["und.muse.w05.017"] = {
		"Le mani ricordano un mestiere che non serve più: il nodo di una rete, il peso di un mestolo, qualcosa. Il resto di me ha dimenticato quale. Le mani continuano a esercitarsi lo stesso.",
		"Ho visto gli attrezzi di un bottaio sul banco di un mercante, e le dita ci sono andate prima che capissi perché. I pezzi della vecchia vita tornano di sbieco.",
	},
	["und.muse.w05.018"] = {
		"Nessuno possiede più la mia volontà. Certi giorni mi siedo in un angolo di questa città solo per sentire l'assenza della voce che dava gli ordini.",
		"La voce del Re dei Lich se n'è andata dalla mia testa. Quello che resta è mio, e silenzioso, e sto ancora imparando a riempirlo.",
	},
	["und.muse.w05.019"] = {
		"I vivi trasaliscono quando passiamo, anche quelli che ci chiamano alleati. Non gliene faccio una colpa. All'inizio trasalivo davanti alle mie stesse mani.",
		"Ho visto la mia faccia in una bacinella d'acqua ferma, e non ho distolto lo sguardo. Piccole vittorie. Questa città è costruita su queste.",
	},
	["und.muse.w05.020"] = {
		"Uno stregone passa a passeggio con un voidwalker che gli fluttua dietro come un livido paziente. A Undercity nessuno gli concede un'occhiata.",
		"Imp che litigano sui gradini del Magic Quarter mentre i padroni fanno compere. In qualunque altra città qualcuno chiamerebbe le guardie.",
		"Un felhunter annusa la borsa di un mago, e il mago si sforza moltissimo di non accorgersene. Quaggiù anche le bestiole hanno la loro politica.",
	},
	["und.muse.w05.021"] = {
		"Nel Rogues' Quarter vendono veleni in fiale etichettate su scaffali aperti, come spezie. I prezzi sono onesti. È questo che inquieta.",
		"Un venditore di veleni mi ha appena consigliato qualcosa «per una giornata lenta». Ho annuito come se avessi capito, e ho tenuto le mani in tasca.",
	},
	["und.muse.w05.022"] = {
		"sussulta quando una goccia gelida cade dalla volta e trova la nuca con una mira inquietante.",
		"aggira una pozza scura sul lastricato senza guardare troppo da vicino di che colore sia.",
	},
	["und.muse.w05.023"] = {
		"Queste sale erano un tempo le cripte e le fogne di una città reale. I Reietti hanno preso ciò che i vivi nascondevano sottoterra e ne hanno fatto il loro mondo intero.",
		"Qualcuno ha posato queste fogne con cura, per tenere pulita la città di un re. Non poteva immaginare chi ci avrebbe abitato.",
	},
	["und.muse.w05.024"] = {
		"La Scarlet Crusade direbbe che l'intera città è una tomba da purificare. I Reietti direbbero che la descrizione è giusta, e il piano pessimo.",
		"Su per la strada, al loro monastero, i crociati pregano per il giorno in cui scenderanno con questi ascensori. Le guardie qui non ci perdono il sonno. Non sembrano dormire affatto.",
	},
	["und.muse.w05.025"] = {
		"A est di qui il Flagello insegna la negromanzia in una scuola a Caer Darrow, e Stratholme giace in rovina nelle Plaguelands. I Reietti conoscono quelle lezioni dall'interno.",
		"La Scholomance sulla sua isola, Stratholme tra le sue ceneri, Naxxramas sospesa sopra tutto. Da Undercity l'intero est sembra una ferita aperta.",
	},
	["und.muse.w05.026"] = {
		"Dite quello che volete: è tranquillo, è fresco e nessuno cerca di vendermi una canzone. Potrei farci l'abitudine.",
		"Sinceramente? Il segreto meglio custodito dell'Orda. Portatevi una lampada e il senso dell'umorismo.",
	},
	["und.muse.w05.027"] = {
		"Ho lasciato i miei risparmi a un banchiere senza polso e senza appetito. Difficile immaginare un custode meno tentato.",
		"Gli impiegati della banca qui non si stancano, non mangiano, non alzano mai gli occhi. Le mie monete non sono mai state così al sicuro, né così poco amate.",
		"Deposito, prelievo, un cenno. La faccia del banchiere non si muove mai. Ho avuto rapporti più cordiali con una cassaforte.",
	},
	["und.muse.w05.028"] = {
		"guarda un manovale dei Reietti strofinare lo stesso tratto di pavimento con colpi lenti e senza fine, come se il tempo fosse l'unica cosa di cui questa città abbonda.",
		"si ferma per lasciar passare due facchini dei Reietti curvi sotto una cassa grande come una bara, nessuno dei due col fiato corto, nessuno dei due col fiato.",
	},
	["und.muse.w05.029"] = {
		"Le candele quaggiù bruciano dritte dritte. Nessuna corrente a piegarle, nessun respiro abbastanza vicino. Le fiamme più immobili che abbia mai visto.",
		"Lampade in gabbie di ferro lungo ogni muro. Qualcuno le cura una per una, per tutto il giro di ogni anello, e nessuno sembra mai ringraziarlo.",
	},
	["und.muse.w05.030"] = {
		"Orgrimmar e Undercity si stringono la mano coi guanti. L'Orda ha bisogno dell'astuzia dei Reietti; i Reietti hanno bisogno dei numeri dell'Orda. L'amore non c'entra.",
		"Un'alleanza di disperati: gli orchi volevano alleati, i Reietti volevano chiunque. Regge come regge una corda, perché si tira da entrambi i capi.",
	},
	["und.muse.w05.031"] = {
		"In ogni nicchia, quaggiù, c'è qualcuno immobile che osserva. Salve. Sì. Sono solo di passaggio.",
		"Ho salutato con la mano un Reietto su una soglia. Ha ricambiato dopo una pausa così lunga da sembrare un commento.",
		"Se quello nell'angolo è una statua, ha appena sbattuto le palpebre. Se non lo è, chiedo scusa per averlo fissato.",
	},
	["und.muse.w05.032"] = {
		"Al cimitero di Deathknell si risvegliano ancora nuovi Reietti, confusi e rigidi, e qualcuno li accompagna fin qui a vedere cosa sono diventati. Dev'essere un primo giorno difficile.",
		"Tra questa folla c'è chi si è rialzato da poche settimane, e sta ancora imparando che fame e freddo non vogliono più dire quello che volevano. Nessuno qui gli mette fretta.",
	},
	["und.muse.w05.033"] = {
		"Il trono di Lordaeron sta ancora lassù tra le rovine, all'aria aperta, e la Regina Banshee non l'ha mai voluto. Governa da sotto. Tutta la sua politica sta in quella scelta.",
		"Un trono vuoto sopra, una corte piena sotto. I Reietti non si sono presi la corona di Lordaeron: si sono presi le fondamenta.",
	},
	["und.muse.w05.034"] = {
		"A Undercity nessuno corre. I Reietti camminano come chi ha già mancato l'unico appuntamento che contava.",
		"Qui tutto procede al passo: i facchini, le guardie, i pettegolezzi. Solo i visitatori vivi vanno di fretta, e ci fanno una figura da sciocchi.",
		"Un corriere dei Reietti passa a passo svelto, la cosa più simile a una corsa che abbia visto qui. La gente si scansa come per un cavallo al galoppo.",
	},
	["und.muse.w05.035"] = {
		"Che il Flagello venga pure quaggiù. Ogni anima di questa città ha un conto da regolare con lui.",
		"Il Re dei Lich ha creato questa città per sbaglio. Arriverà a rimpiangerlo, quello sbaglio.",
		"Se il Flagello rivuole Lordaeron, può mettersi in fila agli ascensori come tutti.",
	},
	["und.muse.w05.036"] = {
		"sente una sarta dei Reietti canticchiare al lavoro, un motivo sottile e antico che forse un tempo si cantava a una fiera del raccolto.",
		"coglie qualche nota di liuto da qualche parte tra le volte, suonata con cura da dita che devono ricordare più di quanto sentano.",
	},
	["und.muse.w05.037"] = {
		"Colletti alti, cappucci profondi, guanti lunghi. I Reietti si vestono come chi ha qualcosa da nascondere, e a dire il vero si tratta per lo più di se stessi.",
		"Un sarto del Trade Quarter vende guanti di ogni misura, e qualcuno per mani a cui manca un dito o due. Buon fiuto per gli affari.",
	},
	["und.muse.w05.038"] = {
		"In cima agli ascensori e oltre le radure, le torri degli zeppelin aspettano chi va a Orgrimmar o a Grom'gol. Da quaggiù il resto dell'Orda sembra molto lontano, e tenuto insieme da motori goblin.",
		"Brill è appena su per la strada, con la sua locanda e il suo cimitero uno accanto all'altro. Anche ai morti piace cambiare aria.",
	},
	["und.muse.w05.039"] = {
		"Per una città costruita in una cantina, ha ambizione: soffitti a volta, anelli larghi, ponti sopra i canali. I Reietti non si sono accontentati di un buco. Ne hanno fatto una capitale.",
		"Chi ha scavato queste volte voleva impressionare i morti. Funziona anche coi vivi.",
		"Oltre la penombra, le proporzioni sono da re: archi da far vergognare una cattedrale, scale larghe abbastanza per una processione. I Reietti hanno tenuto tutto, e l'hanno riempito di sé.",
	},
	["und.muse.w05.040"] = {
		"Camminando tra i risorti, sento il mio cuore più del solito. Quaggiù sembra rumoroso, un po' sciocco, e molto prezioso.",
		"Ogni volto dei Reietti è la risposta a una domanda che preferirei non farmi. Vado avanti e continuo a respirare, apposta.",
	},
	["und.muse.w05.041"] = {
		"Gente vivace, oggi. Be'. Relativamente.",
		"Che ressa, quaggiù. Tutti a morire dalla voglia di arrivare in banca.",
		"Attenti a dove mettete i piedi. Qui c'è gente più vecchia del pavimento.",
	},
	["und.muse.w05.042"] = {
		"Fra tutti i visitatori, i troll sembrano i più a loro agio. I Darkspear frequentano spiriti e morti da molto tempo; una città intera di loro è solo una versione più affollata.",
		"Un troll chiacchiera con una bottegaia dei Reietti come con una vecchia vicina, e ride alle sue battute asciutte. Certi popoli sono semplicemente meno schizzinosi.",
	},
	["und.muse.w05.043"] = {
		"alza gli occhi alla volta come se si aspettasse, quasi, di vedere le rovine della vecchia città attraverso la pietra.",
		"piega indietro la testa per seguire un arco fin dentro il buio, dove la luce delle lampade si arrende molto prima della pietra.",
	},
	["und.muse.w05.044"] = {
		"Qualunque cosa si dica dei Reietti, ognuno di loro ha scelto di stare qui. Non molte città possono dirlo di tutti i loro abitanti.",
		"Hanno perso tutto, hanno tenuto la volontà, e con quel che restava hanno costruito una città. Ho conosciuto vivi con molto di più che ne facevano molto meno.",
	},
	["und.muse.w05.045"] = {
		"Su Tirisfal è scesa la notte, mi dice una guardia senza che io chieda. Quaggiù le lampade restano esattamente com'erano, e così tutti quanti.",
		"Sopra tutta questa pietra, ormai, le radure sono buie, e i corvi tacciono. La città non se n'è accorta, e non se ne accorgerà.",
	},
	["und.muse.w05.046"] = {
		"Lassù il giorno va avanti sui campi grigi, per quel che vale. I Reietti lo lasciano volentieri dov'è.",
		"Il sole, lassù, fa del suo meglio con Tirisfal. Quaggiù nessuno gli ha chiesto di impegnarsi di più.",
	},
	["und.muse.w05.047"] = {
		"I guerrieri dei Reietti si addestrano nel War Quarter senza grugnire, senza sudare, senza fermarsi. È il non fermarsi che mette a disagio gli orchi.",
		"Lame che risuonano nel War Quarter, e nemmeno un grido di fatica. I polmoni, a quanto pare, servono soprattutto per fare scena.",
	},
	["und.muse.w05.048"] = {
		"Credo che quella guardia mi abbia appena sorriso. O le manca un pezzo di labbro. In ogni caso, ho ricambiato.",
		"Quello speziale mi squadrava come un ingrediente interessante. Me ne vado.",
	},
	["und.muse.w05.049"] = {
		"Alcuni maghi dei Reietti hanno studiato a Dalaran quando ancora respiravano. Ora le sue mura stanno dietro una barriera, ai piedi dell'Alterac, e ne parlano come di un vecchio amore che non nominano.",
		"Chiedi a un mago dei Reietti dove ha imparato l'arte e a volte otterrai una lunga pausa, poi il nome di una città viola che non lo lascia più entrare.",
	},
	["und.muse.w05.050"] = {
		"Sotto la città ci sono le vecchie fogne, e ci vivono cose che perfino i Reietti definiscono sgradevoli. Mi fido della loro parola.",
		"Le grate delle fogne ronzano appena per l'acqua che scorre sotto. Laggiù qualcosa sciaguatta quando non dovrebbe, e nessuno va a vedere.",
	},
	["und.muse.w05.051"] = {
		"La pestilenza arrivò a Lordaeron in sacchi di grano, consegnati in ogni villaggio. Un regno ucciso dal proprio pane. I Reietti non mangiano molto pane.",
		"I granai di Andorhal spedirono la pestilenza insieme al raccolto. Metà della gente di questa città è morta di un buon pasto. Dopo, il gusto per i funghi si capisce meglio.",
	},
	["und.muse.w05.052"] = {
		"guarda due Reietti fuori servizio lanciare astragali contro un muro, senza che nessuno dei due si prenda la briga di dire di chi fossero.",
		"si ferma accanto a due Reietti che giocano a carte su una cassa rovesciata, così immobili tra una mossa e l'altra da sembrare parte dell'arredo.",
	},
	["und.muse.w05.053"] = {
		"A Stormwind o a Southshore c'è chi piange ancora una persona che quaggiù sta comprando olio per lampade. Mi chiedo se qualcuno dei due vorrebbe saperlo.",
		"Ogni Reietto ha avuto una famiglia, un tempo. Alcune di quelle famiglie vivono ancora, nei villaggi dell'Alleanza, e accendono candele per morti che non lo sono del tutto.",
	},
	["und.muse.w05.054"] = {
		"Giù, giù, e ancora più giù. Questa città non suggerisce mai di salire.",
		"Se prendo quell'ascensore un'altra volta, chiedo una quota della catena.",
		"Qualcuno dovrebbe dipingere «su» sull'ascensore. Così, per lasciare una speranza ai visitatori.",
	},
	["und.muse.w05.055"] = {
		"Né vivi né del Re dei Lich: i Reietti abitano la stretta terra di mezzo, e l'hanno scavata a fondo. Questa città ne è la forma.",
		"Né vivi, né Flagello, né di nessuno. La parola «Reietti» suona amara finché non la senti dire da loro. Allora suona come una porta chiusa dall'interno.",
	},
	["und.muse.w05.056"] = {
		"I vivi ci chiamano mostri, il Flagello ci chiama traditori. Quaggiù sono solo qualcuno che sbriga le sue commissioni. È più dignità di quanta pensassi di trovare dopo la morte.",
		"Non ho bisogno di respirare, ma sospiro lo stesso, per abitudine, quando la fila alla banca è lunga. È un conforto, quanto questa città mi lasci essere normale.",
	},
	["und.muse.w05.057"] = {
		"Alcuni vecchi passaggi che si aprono sugli anelli sono murati, e i mattoni sono più recenti della pietra. Qualunque cosa i Reietti abbiano trovato là dietro, hanno deciso che poteva restarci.",
		"Non tutte le porte quaggiù si aprono, e non tutte quelle chiuse hanno una serratura. Una città di morti tiene per sé i suoi pensieri.",
	},
	["und.muse.w05.058"] = {
		"Lunga vita alla Dama Oscura. Be', lunga non-vita. Il senso è chiaro.",
		"Alla Regina Banshee, e a chi strofina questi pavimenti. Lavorano sodo tutti e due.",
	},
	["und.muse.w05.059"] = {
		"si sporge su un canale e vede il proprio riflesso affiorare dalla melma, poi decide che non è il caso di sporgersi oltre.",
		"si ferma sul bordo di una passerella a guardare una bolla grossa come un pugno salire, gonfiarsi e scoppiare nel canale di sotto.",
	},
	["und.muse.w05.060"] = {
		"Quaggiù l'umidità entra nelle giunture. I Reietti non la sentono, o dicono di non sentirla. Le mie ginocchia sono meno diplomatiche.",
		"Un'ora sotto questa pietra e le ossa mi fanno male come una vecchia casa nell'umido.",
	},
	["und.muse.w05.061"] = {
		"Qualcuno ha messo un vaso di muschio pallido sul davanzale di una finestra che non c'è. È la cosa più piena di speranza che abbia visto in questa città.",
		"Un rametto di qualcosa di grigio e testardo spunta da una crepa nella volta. Nessuno l'ha strappato. Mi piace pensare che sia voluto.",
		"Un uccellino di legno intagliato sta sullo scaffale di un mercante, con la scritta «non in vendita». Di chiunque fosse un tempo, qualcuno quaggiù lo tiene ancora.",
	},
	["und.muse.w05.062"] = {
		"Cupa, fredda e aperta per affari. Undercity sa esattamente cos'è.",
		"Echi, piedi strascicati e prezzi onestissimi. Quasi quasi la chiamerei accogliente.",
		"Volte fredde, vicini silenziosi, nessuno che canta sotto la finestra. Ci sono posti peggiori dove tenere i propri soldi.",
	},
	["und.muse.w05.063"] = {
		"La locanda quaggiù tiene da mangiare per gli ospiti vivi e da conversare per tutti gli altri. I Reietti vengono per la compagnia, non per lo stufato.",
		"Un'ostessa dei Reietti che sostiene di non sentire il sapore dello stufato lo sala comunque con grande cura. Questo è orgoglio professionale.",
	},
	["und.muse.w05.064"] = {
		"si fa indietro mentre un cavallo scheletrico attraversa un ponte, gli zoccoli che suonano a vuoto e il cavaliere che ondeggia con la disinvoltura della lunga pratica.",
		"guarda una cavalcatura tutta ossa aspettare fuori dalla banca senza essere legata, perfettamente disposta a restare lì un anno.",
	},
	["und.muse.w05.065"] = {
		"Ai Reietti non era rimasto da aspettare altro che una seconda morte, e hanno costruito una città lo stesso. Qualunque cosa sia il coraggio, abita anche quaggiù.",
		"Ci vuole un fegato testardo per andare avanti quando persino il corpo ha smesso di insistere per te. Ogni Reietto di questa sala ce l'ha, e lo porta senza ostentarlo.",
	},
	["und.muse.w05.066"] = {
		"A Undercity i pettegolezzi viaggiano al passo, come tutto il resto, ma arrivano dappertutto. Quando raggiungo la banca, l'impiegato sa già dove sono {g:stato|stata}.",
		"Qui nessuno alza la voce, eppure tutti sentono tutto. Le volte portano un sussurro più lontano di un grido.",
	},
	["und.muse.w05.067"] = {
		"La Dama Oscura si porta ancora come la ranger che era: mai ferma, sempre a sorvegliare i margini. L'intera città ha imparato a stare così.",
		"Qualunque cosa voglia Sylvanas, non l'ha mai spiegata ai vivi. Ai Reietti non sembra servire una spiegazione.",
	},
	["und.muse.w05.068"] = {
		"chiude una mano a coppa attorno a una candela che vacilla in una nicchia finché la fiamma non si ferma, poi prosegue senza voltarsi.",
		"rimette un guanto caduto sul bordo del banco di un mercante, dove il proprietario lo ritroverà, se se ne ricorda.",
	},
	["und.muse.w05.069"] = {
		"I Reietti hanno tutto il tempo del mondo, e si vede nel loro lavoro: registri in una calligrafia minuta e perfetta, ogni incastro di ogni cassa preciso.",
		"La pazienza costa poco a chi non si stanca mai. Quaggiù un impiegato ricopia una pagina tre volte per sistemare una sola lettera.",
	},
	["und.muse.w05.070"] = {
		"Questo ai Reietti lo concedo: qui nessuno ha mai cercato di vendermi un portafortuna. La fortuna, per quasi tutti loro, è passata e se n'è andata.",
		"Bella città. Fresca, tranquilla, e nessuno mi invita mai a ballare.",
	},
	["und.muse.w05.071"] = {
		"posa una mano sul parapetto di un ponte e sente, debole attraverso il ferro, il lento girare di qualche grande ruota nel profondo dei muri.",
		"aspetta ai piedi di una scala mentre una colonna di guardie scende, le armature che sussurrano invece di sferragliare.",
	},
	["und.npc_meet.w05.001"] = {
		"passa accanto a una guardia i cui occhi ardono di un giallo tenue sotto l'elmo e seguono il passaggio senza che la testa si muova affatto.",
		"passa accanto a una sentinella in maglia scura, così immobile che una falena le si è posata sullo spallaccio.",
		"riceve dalla guardia sotto l'arco un'occhiata lunga e fissa, poi la guardia torna a sorvegliare il vuoto.",
	},
	["und.npc_meet.w05.002"] = {
		"Turno tranquillo? Domanda sciocca. Quaggiù ogni turno è tranquillo.",
		"Non badare a me. Sto solo attraversando il tuo corridoio così solenne.",
	},
	["und.npc_meet.w05.003"] = {
		"Un oste che serve cibo senza assaggiarlo, e chiede comunque se era buono. Quel genere di cortesia sopravvive a parecchie cose.",
		"L'oste dispone pane e formaggio con cura, il piatto girato per bene. Qualcuno gliel'ha insegnato tanto tempo fa, in una stanza più calda.",
		"Dietro il banco, una tazza già pulita viene lucidata ancora una volta. Certe abitudini sopravvivono ai loro motivi.",
	},
	["und.npc_meet.w05.004"] = {
		"Un angolo tranquillo e qualcosa di caldo, se quaggiù c'è ancora qualcosa di caldo.",
		"Un posto per una persona, grazie. Il più lontano possibile dall'odore dei canali.",
	},
	["und.npc_meet.w05.005"] = {
		"si vede offrire un barattolo di qualcosa sottaceto da un mercante che giura si conservi per sempre, e dovrebbe saperlo.",
		"curiosa tra le merci di una bancarella dove ogni oggetto ha un cartellino in una grafia sottile e ordinata, prezzo compreso, contrattazioni sconsigliate.",
		"osserva un mercante pesare le monete su una minuscola bilancia d'ottone, lentamente, come se il tempo fosse l'unica cosa che abbonda.",
	},
	["und.npc_meet.w05.006"] = {
		"Quanto è fresco il fresco, quaggiù? Non rispondere. Lo prendo.",
		"Avete qualcosa in vendita che non sia stato dissotterrato prima? Chiedo per un conoscente.",
	},
	["und.npc_meet.w05.007"] = {
		"Metà della merce su questo banco so dire cos'è. L'altra metà preferirei non toccarla senza guanti.",
		"Il sorriso dall'altra parte del banco è più che altro un'abitudine, ma i prezzi sono onesti. Mi va bene così.",
	},
	["und.npc_meet.w05.008"] = {
		"Il banchiere annota il mio deposito senza fretta. Quaggiù nessuno ha paura di restare senza tempo, solo di perdere il conto.",
		"Una cassaforte dentro una cripta dentro un regno morto. Il mio pugno di monete non è mai stato sepolto così a fondo.",
	},
	["und.npc_meet.w05.009"] = {
		"consegna un fagotto oltre il banco della banca, dove sparisce nel buio senza che nessuno ne guardi il contenuto.",
		"aspetta al banco mentre una figura grigia conta, riconta e annota tutto, in perfetto silenzio.",
	},
	["und.npc_meet.w05.010"] = {
		"Qui chi insegna ha avuto una vita intera per imparare il mestiere e una morte per ripensarci. Ascolterò con attenzione.",
		"Correzioni asciutte, esatte, nessuna lode. Forse insegnava nelle sale di sopra, quando c'erano ancora delle sale.",
		"Niente parole sprecate, niente gesti sprecati. Qualunque cosa la piaga si sia presa, il talento l'ha lasciato.",
	},
	["und.npc_meet.w05.011"] = {
		"si sottopone all'esame di chi addestra, che {g:gli|le} gira intorno una volta, piano, e con un colpetto corregge l'angolo di una spalla.",
		"aspetta il verdetto; arriva come un solo cenno del capo, concesso come qui si spende una moneta: con parsimonia.",
	},
	["und.npc_meet.w05.012"] = {
		"Hai l'aria di chi ha un problema e niente tempo. Per tua fortuna, il tempo ce l'ho io.",
		"C'è qualcosa da fare? Dimmi prima la parte noiosa: quella macabra la indovino da me.",
	},
	["und.npc_meet.w05.013"] = {
		"passa accanto a una figura reietta immobile vicino a un canale, lo sguardo nel vuoto, le labbra che ripetono un nome.",
		"scambia un cenno con qualcuno che indossa un cappotto liso, elegante un tempo, i bottoni lucidati fino all'ultimo.",
	},
	["und.npcd_flightmaster_open.w05.001"] = {
		"I pipistrelli hanno mangiato e sono irrequieti. Tieniti con tutte e due le mani: non amano i passeggeri che mollano la presa.",
		"Dove si va? I miei pipistrelli conoscono la strada per Silverpine, per Hillsbrad e oltre, se hai le monete.",
	},
	["und.npcd_guard_bye.w05.001"] = {
		"Prosegui. E stai fuori dalle fogne, a meno che qualcuno non ti ci mandi.",
		"Va' pure. Gli ascensori sono da quella parte, se il buio comincia a pesarti.",
	},
	["und.npcd_guard_directions.w05.001"] = {
		"La banca e la casa d'aste sono nel Trade Quarter. Anche la locanda è lì, se ti serve un letto.",
		"Maestri? I maghi al Magic Quarter, i guerrieri al War Quarter, e i tipi silenziosi al Rogues' Quarter.",
		"Gli speziali stanno nella loro ala, l'Apothecarium. Vai se proprio devi, e non toccare niente.",
	},
	["und.npcd_guard_open.w05.001"] = {
		"Resta sull'anello e tieni le mani dove possiamo vederle. Qui vale la pace della Dama Oscura.",
		"Cammina piano. Questa città ha orecchie lunghe, e memoria ancora più lunga.",
	},
	["und.npcd_guard_open.w05.002"] = {
		"Respiri ancora o hai smesso? Non importa. Occhio ai canali lo stesso.",
		"Dichiara i tuoi affari, oppure guarda in silenzio. Qui sono permesse entrambe le cose.",
	},
	["und.npcd_innkeeper_bye.w05.001"] = {
		"Buon viaggio lassù. Portaci qualche notizia: quaggiù arrivano quasi solo notizie vecchie.",
		"Vai pure. Il tuo letto sarà qui, e anch'io. Nessuno dei due si muove mai.",
	},
	["und.npcd_innkeeper_news.w05.001"] = {
		"Si dice che gli speziali cerchino di nuovo volontari. Nessuno che conosco si è offerto. Nessuno che conosco è stato richiesto due volte.",
		"Le guardie di Brill dicono che i crociati si fanno più audaci sulle strade. Come il mese scorso. Come ogni mese.",
	},
	["und.npcd_innkeeper_open.w05.001"] = {
		"Avanti, avanti. I letti sono asciutti, quasi tutti, e lo stufato era caldo non molto tempo fa.",
		"Accomodati dove vuoi. Qui nessuno si offende se fissi il muro per un po'.",
	},
	["und.npcd_innkeeper_open.w05.002"] = {
		"Clienti! Che tu respiri ancora o no, un letto è un letto, e il prezzo è lo stesso.",
		"Gente di passaggio. Vorrai da mangiare, un letto o un po' di silenzio. Posso darti tutte e tre le cose; il silenzio è gratis.",
	},
	["und.npcd_merchant_bye.w05.001"] = {
		"Attenzione a come lo porti su per gli ascensori. Niente si rompe come il vetro che cade in un pozzo.",
		"Arrivederci. Tienilo lontano dall'umido: quaggiù arrugginisce tutto, tranne i clienti.",
	},
	["und.npcd_merchant_news.w05.001"] = {
		"Il cuoio è di nuovo caro. Dicono che tutti i cacciatori di Tirisfal siano a Silverpine, e i worg non sono in vendita.",
		"Una carovana da Hillsbrad è arrivata mezza vuota. Guai al fronte, dicono i carrettieri, e non dicono altro.",
	},
	["und.npcd_merchant_open.w05.001"] = {
		"Avvicinati, la luce è scarsa. Qui è tutto in buono stato, qualunque aspetto abbia.",
		"Guardi o compri? In ogni caso, fai con calma. Il tempo è l'unica cosa che non ci manca.",
	},
	["und.npcd_merchant_open.w05.002"] = {
		"Merce fresca! Be'. Merce. A Undercity la freschezza è relativa.",
		"Benvenuti al mio banco. Niente rimborsi, niente trattative, niente lamentele sull'odore.",
	},
	["und.npcd_merchant_wares.w05.001"] = {
		"Filo, fiaschette, bende, e una lampada che non si spegne con l'umido. Tutto quel che serve quaggiù, a chi è vivo e a chi no.",
		"Oli da imbalsamazione, candele, corda bella robusta. Non chiedere a cosa serviva prima: adesso è pulita.",
	},
	["und.npcd_trainer_open.w05.001"] = {
		"Sei qui per imparare. Bene. La morte mi ha insegnato la pazienza; io cercherò di insegnarti qualcosa di più rapido.",
		"Schiena dritta, e fammi vedere cosa sai. Poi vedremo cosa non sai.",
	},
	["und.pray.w05.001"] = {
		"Qualunque cosa ascolti ancora così in profondità sotto la pietra, la Luce o qualcosa di più antico: tieni accese le lampade di questa città, e saldi i miei passi.",
		"Se qualche potenza ascolta le preghiere tra i morti, ne ascolti un'altra: chi riposa qui riposi, e chi cammina cammini senza catene.",
		"Luce, o chiunque risponda al tuo posto quaggiù: chiedo poco. Una mente lucida, e la strada per risalire.",
	},
	["und.quest_complete.w05.001"] = {
		"conta la ricompensa alla luce di una lampada appesa, mentre dietro i muri una pompa continua ad ansimare.",
		"fa scivolare il compenso in una borsa e resta un istante nel silenzio delle volte, la faccenda chiusa.",
		"prende le monete, fa un cenno e torna a confondersi nella lenta processione attorno all'anello.",
	},
	["und.quest_complete.w05.002"] = {
		"I Reietti pagano esattamente quanto promesso. Il calore non faceva parte dell'accordo, e nessuno finge il contrario.",
		"Quaggiù un grazie viene dosato come una medicina: la quantità giusta, non una goccia di più. E scopro che non mi dispiace.",
		"Qui nessuno si sbilancia. Il cenno che ho ricevuto era preciso come un peso sulla bilancia, e valeva altrettanto.",
	},
	["und.quest_complete.w05.003"] = {
		"Annotalo in qualunque registro tengano i morti: è finita.",
		"Ecco, tutto sistemato. Puoi anche concederti un'aria compiaciuta: non lo dirò a nessuno.",
		"Lavoro fatto, e pure spolverato. Siamo a Undercity, la polvere non manca.",
	},
	["und.quest_complete.w05.004"] = {
		"Il patto tra Orgrimmar e questa città non è nato dall'affetto. Regge su favori come questo, uno sopra l'altro.",
		"Thrall e la Dama Oscura hanno bisogno l'uno dell'altra più di quanto ammetterebbero. Commissioni come questa sono la calce che li tiene insieme.",
		"Orco, tauren, troll o Reietto, l'Orda sta insieme grazie a chi sbriga faccende per gli altri. Ecco un altro nodo stretto.",
	},
	["und.quest_complete.w05.005"] = {
		"Per anni la voce del Re dei Lich ha scelto ogni mio passo. Questo compito l'ho preso con le mie mani, e con le mie mani l'ho posato.",
		"Nessuna voce nella testa me l'ha ordinato. L'ho fatto perché l'avevo detto. Una piccolezza. Non per me.",
	},
	["und.quest_complete.w05.006"] = {
		"Pagato. E adesso, dove trova da mangiare uno stomaco ancora vivo, in questa città?",
		"Bene. Prossima domanda: chi vende pane quaggiù che non sia più vecchio di me?",
	},
	["und.quest_complete.w05.007"] = {
		"sente una penna grattare su uno scrittoio vicino mentre le monete passano di mano, come se la città stessa prendesse nota.",
		"chiude la faccenda sul graffio della penna di qualche scrivano lì accanto: in questa città tutto finisce messo per iscritto.",
	},
	["und.quest_complete.w05.008"] = {
		"Non ho chiesto a cosa servisse. A Undercity, il non chiedere fa parte della paga.",
		"Quello che ne sarà adesso succederà dietro porte chiuse. Ho imparato a tenere la mia curiosità in buona salute.",
		"Meglio non sapere dove andrà a finire. Undercity tiene per sé i suoi consigli, e le sue cantine.",
	},
	["und.quest_complete.w05.009"] = {
		"Per l'Orda e per le sale della Dama Oscura: è fatta.",
		"Un'altra pietra nel muro dell'Orda. Stavolta, pietra di questa città.",
	},
	["und.quest_complete.w05.010"] = {
		"Questa gente ha perso tutto una volta, vita compresa, e continua a tenere i conti e a saldare i debiti. C'è una lezione, lì dentro, che non sono {g:pronto|pronta} a imparare.",
		"Una città di morti che salda i conti come un qualunque borgo di mercato. In qualche modo è la cosa più triste che abbia visto oggi, e la più piena di speranza.",
	},
	["und.quest_complete.w05.011"] = {
		"intasca la ricompensa e lancia un'occhiata verso gli ascensori, già pensando alla lunga risalita verso la superficie.",
		"chiude la faccenda e guarda lungo l'anello, verso gli ascensori e la lunga salita all'aria aperta.",
	},
	["und.quest_complete.w05.012"] = {
		"Le monete di una mano fredda si spendono come quelle di una mano calda. I mercanti del Trade Quarter me lo dimostreranno entro un'ora.",
		"Le monete sono gelide: sono rimaste in una cripta sotto un regno morto. Nella mia borsa si scalderanno, per poco.",
		"La borsa pesa di più, e sa appena della cripta da cui viene. Erbe da imbalsamatore, o carta vecchia. Non lo chiederò.",
	},
	["und.quest_complete.w05.013"] = {
		"Chiuso. Se quaggiù c'è altro da far finire, sai dove trovarmi.",
		"Tutto a posto. La prossima volta mandami a fare qualcosa di più duro: le fogne, magari.",
	},
	["und.quest_complete.w05.014"] = {
		"Rampe, anelli e corridoi che curvano tutti dallo stesso lato. Gli stivali si sono guadagnati la loro parte di questa ricompensa.",
		"Tutto quel salire e scendere nella pietra, ed ecco come finisce: qualche moneta e un po' di quiete. Mi basta.",
	},
	["und.quest_complete.w05.015"] = {
		"riceve i ringraziamenti proprio mentre il canale più vicino lascia salire una bolla grassa e lenta, che quaggiù forse vale come applauso.",
		"sente dichiarare chiusa la faccenda, e la melma del canale lì sotto fa un rutto solo, come per approvare.",
	},
	["und.quest_complete.w05.016"] = {
		"Lassù le sale di Lordaeron sono macerie ed erbacce. Quaggiù le loro cantine vanno avanti a favori e paghe oneste.",
		"Sopra queste volte è caduto un regno, pietra dopo pietra. Chi gli è sopravvissuto continua a scambiarsi favori là sotto, e paga quello che deve.",
	},
	["und.quest_complete.w05.017"] = {
		"Come richiesto, e per intero. Non serve aggiungere altro: questa città non lo fa mai.",
		"È sistemato. Tieniti il discorso: quaggiù sono brevi comunque.",
	},
	["und.quest_complete.w05.018"] = {
		"Ogni commissione quaggiù mi insegna un'altra curva di questi anelli: quale scala è viscida, quale scrivano non alza mai gli occhi.",
		"Un po' alla volta la città smette di essere un labirinto. Oggi ne ho imparato un altro angolo, e la lezione me l'hanno pure pagata.",
	},
	["und.quest_complete.w05.019"] = {
		"sente il breve ringraziamento rotolare via lungo la volta e tornare più sottile da un punto lontano dell'anello.",
		"riceve poche parole sommesse che la pietra si porta subito via, passandole di arco in arco finché si spengono.",
	},
	["und.quest_complete.w05.020"] = {
		"Questa merita da bere. Chi offre? Ah. Io, a quanto pare.",
		"Qualcuno mi versi qualcosa di forte. Un bicchiere me lo sono guadagnato, e le cantine di questa città sono profonde.",
	},
	["und.quest_complete.w05.021"] = {
		"Nessuno lungo l'anello gira la testa. In una città così silenziosa, un lavoro finito non fa più rumore di una porta che si chiude.",
		"Il lavoro è consegnato, e il passo strascicato della città continua senza una pausa. Mi sta bene così.",
	},
	["und.quest_complete.w05.022"] = {
		"si fa da parte per lasciar passare due figure in tunica con una cassa coperta tra loro, e non chiede cosa contenga.",
		"con la ricompensa in mano cede il passo a un carretto spinto da qualcuno con un pesante grembiule, il carico nascosto sotto una tela cerata.",
	},
	["und.quest_complete.w05.023"] = {
		"I Reietti ricordano i nomi come ricordano i torti: molto a lungo. Che ricordino il mio per questo.",
		"Anche qui, dove nessuno sorride, un nome può crescere. Il mio è appena entrato un po' più a fondo in qualche memoria fredda.",
	},
	["und.quest_complete.w05.024"] = {
		"Bene. La prossima volta, un lavoro in un posto con un cielo sopra.",
		"Perfetto. Il prossimo incarico lo vorrei in superficie, se qualcuno accetta richieste.",
		"Splendido. Il prossimo lavoro potrebbe avere una finestra? Anche piccola.",
	},
	["und.quest_complete.w05.025"] = {
		"mette via la ricompensa mentre un ascensore si mette in moto cigolando da qualche parte in alto, catene che sferragliano, a portare qualcun altro verso le rovine.",
		"ripone le monete mentre il grande ascensore si scuote e comincia a salire, e tutta la volta sembra fermarsi ad ascoltarlo.",
	},
	["und.quest_complete.w05.026"] = {
		"Era un sorriso? Poteva essere un tic. Quaggiù lo conto come sorriso.",
		"Mi è parso che un angolo della bocca si muovesse. A Undercity è praticamente una festa.",
	},
	["und.quest_complete.w05.027"] = {
		"L'incarico è chiuso, e la mia parola con lui. Chiamatemi di nuovo quando la città avrà bisogno.",
		"Come promesso. Quando questa città chiede, io rispondo.",
	},
	["und.quest_complete.w05.028"] = {
		"Qualunque cosa abbia appena aiutato a fare finirà imbottigliata, archiviata o sepolta da qualche parte sotto queste volte. Cerco di non indovinare quale delle tre.",
		"Certe commissioni, qui, sembrano un solo punto di un arazzo molto grande e molto scuro. Io vedo sempre e solo il mio punto.",
	},
	["und.reputation_change.w05.001"] = {
		"Da qualche parte un registro freddo adesso dice di me qualcosa di più caldo. In una città che non dimentica niente, vale la pena averlo.",
		"Il mio nome sale un po' nei conti di qualcuno, quaggiù. È una salita lenta, come quella degli ascensori, ma sale.",
	},
	["und.rest_enter.w05.001"] = {
		"Lascio scivolare lo zaino dalla spalla. In questa città le cose peggiori stanno dalla nostra parte, e in un certo senso è un conforto.",
		"Mura sicure e tanta pietra sopra la testa. Qui posso smettere di ascoltare i passi alle mie spalle.",
		"Il silenzio della città mi fa l'effetto di una coperta. Non calda, ma pesante, e per ora pesante basta.",
	},
	["und.rest_enter.w05.002"] = {
		"trova una panca di pietra in un'alcova lungo l'anello e si siede, lasciando che il fresco del muro {g:gli|le} entri nella schiena.",
		"posa lo zaino accanto a una colonna e resta lì {g:appoggiato|appoggiata} per un po', con gli occhi socchiusi, mentre la città passa strascicando i piedi.",
	},
	["und.rest_enter.w05.003"] = {
		"Non ci stanchiamo come i vivi. Ma qualcosa in me posa il suo carico quando l'ascensore arriva in fondo.",
		"Il riposo, adesso, è un'altra cosa. Il corpo quasi non lo chiede; la mente sì, e quaggiù finalmente ne ha un po'.",
	},
	["und.rest_enter.w05.004"] = {
		"Finalmente una città dove nessuno si offende se sembro {g:mezzo morto|mezza morta}.",
		"Riposo, finalmente. E per una volta non sono la faccia più pallida della stanza.",
	},
	["und.rest_enter.w05.005"] = {
		"Riposare tra i Reietti. Non russano, non si agitano e non fanno domande. Vicini ideali, a pensarci.",
		"Strano posto per rilassarsi, sotto un regno morto. Ancora più strano che funzioni.",
		"Attorno a me i Reietti riposano senza un rumore, fermi come statue. Mi sorprendo a respirare più piano, per educazione.",
	},
	["und.rest_enter.w05.006"] = {
		"si lascia avvolgere dai suoni lenti della città: il gemito di un ascensore lontano, l'acqua che ticchetta in una grondaia, una voce che legge ad alta voce chissà dove.",
		"si riposa un po', ascoltando il respiro delle volte: pompe al lavoro dietro i muri, passi che svaniscono, il mormorio pigro dei canali.",
		"si appoggia all'indietro e sente i piccoli rumori della città: un mestolo che gratta una pentola, una pagina girata, il gocciolio lento che non smette mai.",
	},
	["und.rest_enter.w05.007"] = {
		"Neanche una finestra. Potrei sdraiarmi in questa città e perdermi una settimana senza che nessuno se ne accorga.",
		"Quaggiù nessuno tiene il conto delle ore. Per una volta potrei riposare finché sono {g:riposato|riposata}, e non un momento prima.",
	},
	["und.subzone_enter.w05.001"] = {
		"entra nel Royal Quarter, dove le guardie stanno più vicine fra loro e perfino il gocciolio dell'acqua sembra aspettare il suo turno.",
		"mette piede nel Royal Quarter sotto gli occhi di sentinelle alte e immobili, e il brusio della città resta indietro.",
		"passa nel Royal Quarter, dove l'aria è più fredda e ogni passo suona come un'intrusione.",
	},
	["und.subzone_enter.w05.002"] = {
		"Più avanti la Regina Banshee tiene corte. Mi sorprendo a sistemarmi il colletto, come se potesse notarlo. Potrebbe.",
		"Il quartiere della Dama Oscura. Qualunque cosa abbia in mente per Lordaeron, la decide qui, a poche stanze da dove mi trovo.",
	},
	["und.subzone_enter.w05.003"] = {
		"L'Apothecarium. Serpentine di vetro, fiasche che ribollono, e speziali che alzano gli occhi giusto il tempo di stabilire che non sono un ingrediente.",
		"Su ogni tavolo c'è qualcosa con un'etichetta scritta con cura. Ne leggo una, e decido di smettere di leggere etichette.",
		"La Royal Apothecary Society al lavoro. Il solo odore scrosterebbe la vernice: provo a respirare attraverso la manica e il buon senso.",
	},
	["und.subzone_enter.w05.004"] = {
		"Nessuno tocchi niente. Soprattutto io.",
		"Che profumino. Deve far lacrimare gli occhi, o è un omaggio della casa?",
	},
	["und.subzone_enter.w05.005"] = {
		"Il Trade Quarter. Banca, aste, e mercanti che hanno avuto tantissimo tempo per perfezionare i loro prezzi.",
		"Botteghe nelle vecchie cripte, una banca nelle volte. La borsa mi sembra già più leggera.",
	},
	["und.subzone_enter.w05.006"] = {
		"entra nel Magic Quarter, dove piccole luci restano sospese nell'aria senza sostegno e il ronzio degli incantesimi si sente dietro i denti.",
		"attraversa il Magic Quarter, dove figure in tunica mormorano su libri aperti e sotto la volta aleggia un vago odore di temporale.",
	},
	["und.subzone_enter.w05.007"] = {
		"Il War Quarter. Qui le esercitazioni sono lente e precise: nessuno sbuffa, nessuno si vanta. È questo che mette paura.",
		"Soldati che si addestrano senza una parola sotto le volte. Quando i Reietti preparano una guerra, lo fanno come chi ne ha già persa una e se la ricorda.",
	},
	["und.subzone_enter.w05.008"] = {
		"Rogues' Quarter. Tengo una mano sulla borsa e l'altra bene in vista.",
		"Bel quartiere. Qui sono tutti molto cordiali, e molto interessati alla mia cintura.",
	},
	["und.subzone_enter.w05.009"] = {
		"passa sotto un altro arco ed entra in {subzone}, dove le volte grigie si ripetono come se i costruttori non se ne stancassero mai.",
		"entra in {subzone}, dove le lampade pendono più in basso e la pietra trasuda un po' nell'aria fresca.",
		"svolta un angolo ed entra in {subzone}; più avanti la volta si allarga e le voci cambiano.",
	},
	["und.subzone_enter.w05.010"] = {
		"{subzone}, a quanto pare. L'avrei capito dall'odore, se ogni quartiere non avesse lo stesso odore.",
		"Quartiere nuovo, umidità di sempre. Sto imparando a distinguerli dai rumori: martelli, sussurri o vetri.",
	},
	["und.subzone_enter.w05.011"] = {
		"Queste sale furono scavate per i morti di Lordaeron, molto prima che i morti tornassero a governarle. Cammino piano lo stesso.",
		"Ogni quartiere di questa città un tempo era una cripta. Da qualche parte, sotto le botteghe e le esercitazioni, i vecchi nomi devono essere ancora incisi.",
	},
	["und.subzone_enter.w05.012"] = {
		"Occhio al gradino. Ogni quartiere quaggiù ne ha uno di cui nessuno ti avverte.",
		"Gomiti stretti. Questi corridoi sono stati scavati per le bare, non per la folla.",
	},
	["und.thanks.w05.001"] = {
		"Grazie. Una mano gentile è rara lassù; quaggiù lo è ancora di più.",
		"Grazie di cuore. In questa città fredda, è la cosa più calda che abbia incontrato oggi.",
		"Grazie. Non me lo scorderò: questa città mi ha insegnato quanto può durare un ricordo.",
	},
	["und.thanks.w05.002"] = {
		"Grazie mille. La prossima volta che passo dal Trade Quarter, la prima bevanda senza melma la offro io.",
		"Grazie davvero. Ti offrirei una calda stretta di mano, ma quaggiù niente resta caldo.",
	},
	["und.toast.w05.001"] = {
		"A Undercity! Cantine fredde, compagnia fredda, e i segreti meglio custoditi di Lordaeron.",
		"In alto i bicchieri: a tutti quelli quaggiù che bevono ancora, che ne sentano il sapore o no.",
		"Alla città della Dama Oscura, dove la birra è fresca e nessuno fa domande sul tuo pallore.",
	},
	["und.travel.w05.001"] = {
		"La pietra del ritorno si scalda nel palmo, l'unica cosa calda in tutta la città. Poi le volte si ripiegano e spariscono.",
		"Stringo la pietra in mano. L'ultima cosa che sento sono i canali, e poi nemmeno quelli.",
	},
	["und.travel.w05.002"] = {
		"lascia crescere il bagliore della pietra del ritorno nella penombra delle volte; chi passa non si volta nemmeno a {g:guardarlo|guardarla} sparire.",
		"rigira una volta la pietra del ritorno sotto una lampada appesa, e svanisce tra una goccia dal soffitto e la successiva.",
	},
	["und.weather_change.w05.001"] = {
		"Un tauren è appena sceso dall'ascensore con addosso odore di pelo bagnato. È così che scopri che a Tirisfal piove.",
		"Dall'ascensore continua a scendere gente con il cappuccio gocciolante. Piove sulle rovine, dunque; quaggiù arrivano solo le pozzanghere che si portano dietro.",
		"Qualcuno scuote un mantello zuppo ai piedi degli ascensori e maledice la pioggia di Tirisfal. Colgo l'allusione e resto sottoterra.",
	},
	["und.weather_change.w05.002"] = {
		"nota un nuovo filo d'acqua che scende lungo una vecchia giuntura della volta: la pioggia di sopra trova pazientemente la strada verso la città.",
		"sente un ticchettio lieve e costante provenire da una grata in alto nel muro, dove la pioggia sulle rovine scola giù nel buio.",
		"si ferma sotto un arco da cui hanno cominciato a cadere gocce una alla volta, sempre sullo stesso punto scuro: pioggia, molto più in alto.",
	},
	["und.weather_change.w05.003"] = {
		"Tuoni su Lordaeron. Quaggiù arrivano più dal pavimento che dall'aria, un brivido lento nella pietra.",
		"Il temporale è quasi troppo in alto per sentirlo. Poi una catena dell'ascensore oscilla da sola, e una guardia alza lo sguardo.",
		"Un temporale sopra di noi, e le vecchie cantine della capitale lo incassano come hanno incassato tutto il resto: in silenzio.",
	},
	["und.weather_change.w05.004"] = {
		"osserva una sottile nebbia grigia scendere strisciando lungo il pozzo dell'ascensore: la nebbia di Tirisfal fa una rara visita alla città.",
		"vede filamenti di nebbia scendere dall'alto e posarsi sui canali, pallidi sulla melma, finché il calore delle lampade non li sfilaccia.",
		"nota che la nebbia posata sulle radure di sopra allunga qualche dito freddo giù nelle volte.",
	},
	["und.weather_change.w05.005"] = {
		"Lassù c'è nebbia, dicono. Bella giornata per starci sotto.",
		"Qualcuno dice che lassù la nebbia è così fitta che le rovine non si vedono. Da qui non si vedono comunque. Pari.",
	},
	["und.weather_change.w05.006"] = {
		"L'aria che scende dal pozzo dell'ascensore ha perso l'umido. Sereno su Tirisfal, dunque, per chi lassù può godersela.",
		"Cielo sereno, lassù, dice un corriere che scende. Nelle volte non cambia niente, ma tengo la notizia come una moneta in tasca.",
	},
	["und.muse.w25.accord.001"] = {
		"Thrall ha accolto i Reietti nell'Orda con un occhio sempre aperto, dicono gli orchi. I Reietti se ne sono accorti, e lo tengono d'occhio a loro volta, con tutti e due.",
		"Un orco alla locanda mi ha detto che il Capoguerra non si fida dei Reietti, e ai Reietti non serve che si fidi. Gli serve che mantenga la parola. Finora l'ha mantenuta.",
		"Thrall ha preso i Reietti nell'Orda senza mai voltargli del tutto le spalle, mi ha confessato un emissario orco. I Reietti, ha detto, l'hanno preso come un complimento.",
	},
	["und.muse.w25.accord.002"] = {
		"Fu Cairne Bloodhoof a parlare per i Reietti quando l'Orda discuteva di loro. La parola di un tauren, data per i morti. Quaggiù non hanno dimenticato di chi era.",
		"Il capo dei tauren ha garantito per questa città col proprio nome. Reietti che non si fidano di nessuno fanno comunque un cenno a un tauren che passa, e credo che venga da lì.",
		"Una promessa tauren ha aperto l'Orda a questa città. I Reietti ne parlano con la lieve sorpresa di chi non si aspettava più promesse.",
	},
	["und.muse.w25.accord.003"] = {
		"osserva un emissario orco e un funzionario reietto percorrere l'anello fianco a fianco parlando d'affari, ognuno un passo più lontano di quanto la cortesia richieda.",
		"nota lo stendardo dell'Orda appeso accanto a quello dei Reietti in un passaggio, tutti e due perfettamente dritti, nessuno dei due che sfiori l'altro.",
		"sbircia oltre la spalla di uno scrivano reietto che ricopia due versioni dello stesso avviso, una per la città e una per gli emissari dell'Orda, con piccole differenze accurate.",
	},
	["und.muse.w25.accord.004"] = {
		"Alleati. Questa è la parola. Nessuno ha detto amici, e quaggiù nessuno ci crederebbe.",
		"L'Orda e i Reietti: un matrimonio di convenienza, con camere ben separate.",
		"Orda e Reietti. Dalla stessa parte in ogni battaglia, ai capi opposti di ogni tavola.",
	},
	["und.muse.w25.accord.005"] = {
		"La guerra per Lordaeron non finì quando cadde la capitale. Cambiò solo mani: il Flagello, la Crusade, i Reietti, l'Alleanza, tutti ancora a contendersi i campi di un unico regno morto.",
		"Quattro eserciti reclamano la terra sopra questa città, e solo uno ci abita. I Reietti pensano che questo dovrebbe chiudere la questione. Nessun altro è d'accordo.",
		"Ogni esercito dell'est crede di combattere per Lordaeron. Quaggiù, la gente di Lordaeron pensa per lo più che sia un gran baccano sopra la testa.",
	},
	["und.muse.w25.accord.006"] = {
		"Il mio Capoguerra chiama i Reietti alleati, e io lo rispetto. Ma camminando per le loro sale capisco perché abbia scelto la parola con tanta cura.",
		"Con questa gente condividiamo uno stendardo. Non un passato, non una speranza: uno stendardo e un elenco di nemici. Ho visto reggere fondamenta peggiori.",
		"Thrall ci ha detto che sono alleati. Non ci ha mai detto che dovevano piacerci le scale.",
	},
	["und.muse.w25.accord.007"] = {
		"Il nostro capo ha dato la sua parola per questa gente. Camminando tra loro cerco di esserne all'altezza, anche quando ogni istinto mi dice di risalire in superficie.",
		"Cairne ha parlato per i Reietti davanti a tutta l'Orda. Un poco di quella promessa la porto con me in ogni corridoio, che loro se ne accorgano o no.",
	},
	["und.muse.w25.accord.008"] = {
		"L'Orda ci ha accolti quando il resto del mondo ci voleva bruciati. Non la amo per questo. Ma quando conterà, starò nella sua fila.",
		"Gli orchi ci guardano come se potessimo rivoltarci da un momento all'altro. Giusto. Noi li guardiamo allo stesso modo. Si chiama alleanza.",
		"La parola di Cairne ci ha procurato un posto accanto al fuoco dell'Orda. Non ci sediamo vicini, e non ne abbiamo bisogno. Un posto è un posto.",
	},
	["und.muse.w25.accord.009"] = {
		"guarda un orco tendere la mano a una guardia reietta, e la guardia stringerla dopo una pausa, brevemente, come se firmasse qualcosa.",
		"vede una tauren chinare educatamente il capo davanti a un ufficiale reietto di passaggio, e l'ufficiale ricambiare con una cortesia rigida ed esatta.",
	},
	["und.muse.w25.accord.010"] = {
		"Gli orchi ricordano cosa vuol dire essere legati a una volontà oscura, e spezzarla. Forse è per questo che Thrall ha lasciato entrare i Reietti. Forse è anche per questo che li sorveglia.",
		"Orchi e Reietti si sono scrollati di dosso un padrone che li usava. Dovrebbe renderli fratelli. Invece ognuno vede nell'altro quello che teme di essere ancora.",
	},
	["und.muse.w25.accord.011"] = {
		"Orgrimmar è lontana. Lo capisci da quanto diventano silenziosi gli orchi, quaggiù.",
		"Qualcuno dica al Capoguerra che i suoi alleati tengono la città in ordine. Cupa, ma in ordine.",
		"Alleati, ha detto il Capoguerra. Mi ci attengo. Solo che mi ci attengo vicino agli ascensori.",
	},
	["und.muse.w25.accord.012"] = {
		"Gli emissari reietti vanno a Orgrimmar e rientrano parlando del caldo. Gli emissari orchi vengono qui e ripartono parlando del silenzio. Del trattato, a quanto pare, non parla nessuno.",
		"Qualcuno in questa città tiene un registro di ogni favore chiesto dall'Orda e di ogni favore reso. Ci scommetterei. I Reietti tengono il conto di tutto.",
	},
	["und.muse.w25.accord.013"] = {
		"Al di là dell'acqua l'Alleanza chiama ancora suo questo regno, e abusivi i Reietti. Anche i Reietti hanno una parola per l'Alleanza. Davanti agli ospiti non la usano.",
		"Gli umani del sud reclamano ancora Lordaeron per diritto di sangue. I Reietti la reclamano per diritto di esserci morti. Difficile dire quale titolo sia più antico.",
		"C'è ancora chi, nell'Alleanza, chiama sua Lordaeron. Sono i benvenuti in visita, mi ha detto una guardia reietta, e non l'ha detto con gentilezza.",
	},
	["und.muse.w25.accord.014"] = {
		"osserva una colonna di Deathguard diretta verso Tirisfal, le armature rattoppate in una dozzina di punti, e ogni toppa una scaramuccia della lunga guerra per questa terra.",
		"si fa da parte mentre un ufficiale reietto legge un breve elenco di nomi dalla guerra di sopra, e chi ascolta lo accoglie senza una parola, come si accoglie un brivido.",
		"nota un Deathguard appoggiato alla lancia ai piedi di una rampa, gli occhi socchiusi: un soldato di una guerra che è durata più del regno in cui è cominciata.",
	},
	["und.muse.w25.accord.015"] = {
		"Thunder Bluff e questo posto, fianco a fianco nella stessa Orda. Una città in una cripta e una città sugli altipiani. Qualcuno a Orgrimmar deve avere il senso dell'umorismo.",
		"Orchi, troll, tauren e i morti di Lordaeron. Se l'Orda darà mai un banchetto, basterà la disposizione dei posti a scatenare una guerra.",
	},
	["und.muse.w25.accord.016"] = {
		"Il patto regge come regge un ponte: perché la gente continua ad attraversarlo. Ogni orco che scende qui a fare un deposito è un'asse in più.",
		"I trattati li fanno i capi e li mantengono i facchini, mi ha detto uno scrivano reietto. Ogni cassa che l'Orda fa passare per questa città è una firma.",
		"I trattati non vivono nella tenda di un Capoguerra. Vivono nelle piccole cortesie di una fila in banca, in una città di morti.",
	},
	["und.muse.w25.accord.017"] = {
		"Strana guerra. Tutti si contendono un regno, e la gente di quel regno è già morta e abita al piano di sotto.",
		"Si combatterà per i campi di Lordaeron ancora molto dopo che l'ultimo stendardo sarà marcito. Ai campi non importerà. Ai morti forse sì.",
		"Tutti rivogliono questo regno. Buffo che nessuno chieda a chi ne abita la cantina.",
	},
	["und.muse.w25.accord.018"] = {
		"I Reietti hanno chiesto all'Orda nient'altro che un posto nella fila. È la cosa più piccola che un popolo possa chiedere, e chissà perché la più difficile da concedere.",
		"Attorno al fuoco del Capoguerra nessuno voleva rompere il silenzio dicendo sì ai morti. Uno lo fece, e i Reietti lo segnano ancora a suo favore.",
	},
	["und.muse.w25.arch.001"] = {
		"sale una breve scala con i gradini consumati come catini poco profondi, ognuno avvallato al centro da piedi innumerevoli.",
		"nota come i gradini della scala siano scavati al centro e ancora vivi ai bordi, dove nessuno cammina mai.",
	},
	["und.muse.w25.arch.002"] = {
		"Metà delle vecchie scale sono state tagliate a rampa. Più comode per i carri, per gli abomini, per chi ha le ginocchia rigide. I resti dei gradini spuntano ancora dal pendio come denti.",
		"Qualcuno ha raso i gradini di questo passaggio per farne una rampa e non ha finito del tutto. Si può ancora inciampare nel fantasma di uno scalino.",
		"Le rampe sono più recenti delle scale che hanno sostituito; si capisce dallo scalpello, ruvido dove i vecchi gradini erano lisci. Ha vinto la funzione, come sempre quaggiù.",
	},
	["und.muse.w25.arch.003"] = {
		"Quella porta un tempo era più larga. Si vedono gli stipiti vecchi, e dentro un secondo paio più stretto, murato dopo da qualcuno che voleva una porta da poter chiudere.",
		"Molti archi lungo l'anello sono stati riempiti a metà, con un'apertura più piccola costruita dentro quella antica. Una città aperta è diventata una città che si può sbarrare.",
		"Guarda le pietre intorno a quella porta: un vecchio arco largo, e dentro un altro più nuovo e più stretto, come un cappotto ristretto alle cuciture.",
	},
	["und.muse.w25.arch.004"] = {
		"Chi costruisce una scala con gradini di tre altezze diverse? Qualcuno che aveva fretta, o che odiava gli ospiti.",
		"Ogni gradino di questa scala è una sorpresa. Vorrei scambiare due parole con il muratore.",
	},
	["und.muse.w25.arch.005"] = {
		"attraversa uno dei corti ponti su un canale e ne sente la gobba sotto gli stivali, l'arco di pietra che si alza appena quanto basta per scavalcare la corrente.",
		"fa una sosta a metà di un ponte, dove il parapetto è stato rattoppato con una lastra che non c'entra niente, più scura e più grezza del resto.",
	},
	["und.muse.w25.arch.006"] = {
		"Ogni arco dell'anello è fatto degli stessi conci a cuneo, tagliati su un unico modello. Un muratore, chissà dove, aveva una sagoma di legno e l'ha usata mille volte.",
		"I conci di questi archi sono così uguali che sembrano colati. Una sagoma, una squadra testarda e secoli senza crollare.",
		"Il primo concio di questi archi lo tagliò un muratore, e ne fece un modello. Il millesimo combacia come il primo. Invidio chiunque sia così sicuro di una forma.",
	},
	["und.muse.w25.arch.007"] = {
		"si scansa sotto un arco per lasciar passare due Reietti con una lunga tavola, e per un momento i tre girano insieme in una danza lenta e attenta.",
		"aspetta nella strettoia di un arco mentre un facchino passa all'indietro con una scala a pioli, inclinandola un dito alla volta per non toccare la chiave.",
	},
	["und.muse.w25.arch.008"] = {
		"Sopra un arco le vecchie lettere sono state scalpellate via, con cura, una per una. Qualunque cosa dicessero, qualcuno ha pensato che i nuovi inquilini non dovessero leggerla.",
		"Su quella porta un tempo c'era una riga di parole incise; ora al loro posto c'è una cicatrice liscia. Darei qualcosa per sapere se era un augurio o un nome.",
		"Qualcuno ha preso a scalpellate le parole sopra quell'arco, con pazienza, finché non è rimasta che una fascia chiara e liscia. Cancellare richiede più tempo che incidere. Chi l'ha fatto ne era convinto.",
	},
	["und.muse.w25.arch.009"] = {
		"Quarantuno gradini dall'anello di sotto a quello di sopra. Li ho contati due volte, perché la prima non ci credevo.",
		"La scala fra questi livelli ha un pianerottolo proprio dove le ginocchia cominciano a protestare. Chi l'ha progettata aveva delle ginocchia.",
	},
	["und.muse.w25.arch.010"] = {
		"Quel ponte l'hanno rattoppato tante volte che di quello originale resta ben poco.",
		"Tre tipi di pietra in un ponte solo. Qualcuno lo ripara con quello che trova in giro.",
	},
	["und.muse.w25.arch.011"] = {
		"passa accanto a un arco ancora sorretto da sotto da una centina di vecchio legno, lasciata al suo posto molto dopo che la malta avrebbe dovuto far presa.",
		"nota un puntello di legno incastrato sotto un arco che cede, nero di vecchiaia, come se qualcuno avesse voluto ripararlo per bene e poi fosse stato chiamato altrove.",
	},
	["und.muse.w25.arch.012"] = {
		"I costruttori orchi avrebbero usato legno e pelli e sarebbero passati oltre. Quaggiù è tutto pietra su pietra, posata per sopravvivere a chi la posa. Due idee diverse di città.",
		"A Orgrimmar un muro è una cosa che si alza in fretta e si difende. Qui un muro si eredita. Non so quale delle due sia più saggia.",
	},
	["und.muse.w25.arch.013"] = {
		"Alcuni archi lungo il muro non si aprono su niente: archi ciechi, pieni di pietra fin dall'inizio. Decorazione, o porte di stanze mai finite.",
		"Una fila di archi incassati nel muro, ognuno chiuso dalla stessa pietra antica della parete. Non sono mai stati porte. A qualcuno piaceva soltanto il loro ritmo.",
		"Gli archi ciechi lungo questo muro sono l'unico lusso della città: pietra sagomata senza altro scopo che sembrare una porta che non userai mai.",
	},
	["und.muse.w25.arch.014"] = {
		"cerca il corrimano della scala e trova solo una fila di alloggiamenti di ferro vuoti, dove un tempo era fissato e poi è stato preso in prestito.",
		"allunga la mano verso una ringhiera che non c'è più; restano solo i monconi arrugginiti dei sostegni, segati a filo del muro.",
	},
	["und.muse.w25.arch.015"] = {
		"I vivi si lamentano delle scale di questa città. Dovrebbero provarle con le ginocchia tenute insieme dal fil di ferro. Le rampe, ho imparato, le hanno tagliate i Reietti per i Reietti.",
		"Le mie giunture schioccano a ogni gradino come il conto di uno scalpellino. Chi ha tagliato le rampe accanto sapeva bene di cosa hanno bisogno i morti.",
	},
	["und.muse.w25.arch.016"] = {
		"Sotto un arco il pavimento conserva ancora i solchi dove si facevano rotolare le botti. Prima di diventare una strada era la cantina da vino di qualcuno, forse perfino di un re.",
		"Nell'intradosso di quell'arco ci sono ganci arrugginiti fino a chiudersi, di quelli per appendere prosciutti ed erbe. La vecchia capitale teneva la dispensa quaggiù, accanto ai suoi morti.",
		"La vecchia cantina si ritrova ancora nella strada, se guardi in basso: solchi di botti nel pavimento, uno scolo per il vino versato, una nicchia nel muro della misura esatta di un barile.",
	},
	["und.muse.w25.arch.017"] = {
		"Bell'arco. Chi l'ha costruito probabilmente è ancora in giro, ed è questa la cosa strana.",
		"La buona muratura dura. Quaggiù durano anche i muratori.",
	},
	["und.muse.w25.arch.018"] = {
		"Nel War Quarter gli archi sono sfregiati all'altezza della spalla, intaccati e scheggiati dove le armi in addestramento sono passate troppo larghe. La pietra si prende gli errori, così gli istruttori non devono farlo.",
		"I pilastri del War Quarter portano una frangia di piccole tacche, tutte all'altezza di un colpo distratto. Nessuno le ripara. Pare facciano parte dell'addestramento.",
		"Ogni pilastro del War Quarter è intaccato alla stessa altezza, quella di un'arma tesa. Gli allievi imparano fin dove arriva l'acciaio dalle cicatrici della pietra.",
	},
	["und.muse.w25.arch.019"] = {
		"Rampe per i carri, scale per i testardi. Indovina quali continuo a prendere.",
		"La rampa è più lunga, la scala più ripida. Nessuna delle due è corta.",
	},
	["und.muse.w25.aside.001"] = {
		"sente un orco in fondo all'anello lanciare un saluto, e lo vede fare una smorfia quando le volte glielo rimandano tre volte.",
		"guarda due orchi interrompersi a metà lite quando le loro voci gli tornano indietro dalla volta, più forti di come le avevano mandate.",
	},
	["und.muse.w25.aside.002"] = {
		"Un tauren attraversa un ponte con una cura enorme, guardando ogni passo per non pestare i ratti. Uno zoccolo ne schiaccerebbe una dozzina. I ratti non lo sanno; il tauren, si vede, non riesce a pensare ad altro.",
		"Un tauren si è fermato di colpo sull'anello per lasciar passare un ratto. Il ratto se l'è presa comoda. Il tauren ha aspettato, solenne come un sacerdote.",
	},
	["und.muse.w25.aside.003"] = {
		"Un orco vicino alla banca conta le guardie con lo sguardo, come fanno i soldati in un accampamento altrui. Alleati, certo. Vecchie abitudini, pure.",
		"L'orco accanto a me ha già individuato ogni uscita di questo anello. L'ho visto farlo. Non credo che se ne sia nemmeno accorto.",
	},
	["und.muse.w25.aside.004"] = {
		"osserva un troll stappare una fiaschetta a una bancarella, annusarla con autentico interesse e cominciare a contrattare, mentre il venditore, un Reietto, ha l'aria quasi soddisfatta.",
		"vede un troll e un Reietto chini sullo stesso barattolo di radici secche, a scambiarsi pareri sottovoce come due vecchi erboristi.",
	},
	["und.muse.w25.aside.005"] = {
		"L'odore di questa città, quando smetti di sussultare, è fatto a strati: olio di lampada in cima, pietra bagnata sotto, e in fondo qualcosa di amaro dagli speziali, che ho deciso di chiamare carattere.",
		"Ormai ho il naso allenato. Capisco quando qualcuno è appena sceso da lassù: si porta dietro un odore d'erba e di terra umida, che dura più o meno quanto una voce di corridoio.",
	},
	["und.muse.w25.aside.006"] = {
		"Tieni, mastica una foglia di menta. No, non serve. Dà solo alla faccia qualcos'altro da fare.",
		"Menta? Con l'odore non aiuta. Ti dà solo qualcos'altro a cui pensare.",
		"Tappati il naso, se proprio devi. Ma prima di passare davanti al mercante, non sotto i suoi occhi.",
	},
	["und.muse.w25.aside.007"] = {
		"vede un tauren mormorare una benedizione della Madre Terra sulla cassa di un facchino dei Reietti; il facchino, dopo una pausa, ringrazia con un cenno e va avanti.",
		"guarda un vecchio tauren posare una mano sulla spalla di un mercante dei Reietti per salutarlo; il mercante resta immobile, dopo, come se ascoltasse il punto dove era stata.",
	},
	["und.muse.w25.aside.008"] = {
		"Bella lampada. Lo stoppino l'ha regolato lei? Ottimo lavoro. No, non è una stranezza, faccio conversazione.",
		"Bella volta, questa. Buone proporzioni. Mi dicono che quaggiù si dice così, invece di chiedere come va la salute.",
		"Bella lanterna, quella. Davvero. Ultimamente guardo un sacco di lanterne.",
	},
	["und.muse.w25.aside.009"] = {
		"Un orco e un Reietto sono usciti dalla banca discutendo di interessi e se ne sono andati discutendo ancora, divertendosi tutti e due. Gli alleati, quando va bene, somigliano parecchio a questo.",
		"Due alleati alla casa d'aste: un orco che brontola sui prezzi, un Reietto che gli dà ragione su tutto e intanto li alza.",
	},
	["und.muse.w25.aside.010"] = {
		"I Reietti non mi danno fastidio. Spiriti e morti sono vecchi vicini, per un Darkspear. È il silenzio che non mi va giù: quaggiù nessuno suona i tamburi.",
		"Sulle Echo Isles i morti avevano un bel commiato e poi restavano dov'erano. Qui mandano avanti le botteghe. Ho visto cose più strane, ma non molte.",
	},
	["und.muse.w25.aside.011"] = {
		"si accorge di un filo di ragnatela che pende dalla manica, raccolto chissà dove lungo l'anello, e decide di tenerlo come ricordo.",
		"trova sugli stivali una polvere grigia sottile che poco fa non c'era, e la scrolla via battendo i piedi al primo arco, senza troppe speranze.",
	},
	["und.muse.w25.aside.012"] = {
		"Non fissare le cuciture. Guardali negli occhi, un cenno, e avanti. Quaggiù nessuno vuole altro.",
		"Regola prima coi Reietti: non sobbalzare. Regola seconda: se sobbalzi, non chiedere scusa. È peggio.",
		"Parla con loro come con chiunque. Erano chiunque, una volta, e quasi tutti lo sono ancora.",
	},
	["und.muse.w25.aside.013"] = {
		"Le dita mi si sono intorpidite con l'umido delle volte, e ogni fibbia dello zaino è diventata un piccolo rompicapo.",
		"Quaggiù le mani sono sempre fredde. Conto le monete con lentezza a ogni bancarella e mi dico che è prudenza.",
	},
	["und.muse.w25.aside.014"] = {
		"sente gli zoccoli sulla pietra molto prima che il loro tauren sbuchi dalla curva, ogni passo che rintocca lungo il corridoio come una campana lenta.",
		"si scosta al passaggio di un tauren, e il rumore degli zoccoli sulle vecchie lastre è così forte che un impiegato lì vicino perde il conto.",
	},
	["und.muse.w25.aside.015"] = {
		"Un orco aspetta su una panca vicino alla banca, braccia conserte, mentre il compagno dei Reietti sbriga gli affari dentro. Ha l'aria di uno che fa la guardia a una porta di cui non si fida.",
		"Certi orchi scendono solo fin dove serve. Ne ho visto uno porgere una lettera sigillata a un impiegato dei Reietti a braccio teso, come una torcia passata dentro una grotta.",
	},
	["und.muse.w25.aside.016"] = {
		"Gli alleati non sono obbligati ad amare le città gli uni degli altri. Questa la difendo comunque.",
		"Dite quel che volete di Undercity, è pietra dell'Orda. Ma ditelo piano. Sentono tutto.",
		"Questa città è dalla nostra parte. Strana compagnia. Buona compagnia.",
	},
	["und.muse.w25.aside.017"] = {
		"Essere la cosa più calda di una stanza fa uno strano effetto. Quaggiù lo sono sempre.",
		"Qui mi accorgo delle mie mani come non mi succede altrove: il loro calore, il colore, il modo in cui si agitano. Le mani dei Reietti riposano. Le mie non sanno come si fa.",
	},
	["und.muse.w25.aside.018"] = {
		"Guardo gli ospiti vivi entrare nella nostra città con le spalle fin sopra le orecchie. Io ero così, una volta, per qualunque cosa. Passa. Quasi sempre.",
		"Gli orchi si tappano il naso, i tauren abbassano la voce, i troll ridono. I troll mi piacciono di più. Ma sui ponti faccio posto a tutti.",
	},
	["und.muse.w25.aside.019"] = {
		"Sorridi, amico. Alleati. ... Va bene, non sorridere. Smetti solo di ringhiare all'impiegato.",
		"Calma. Quello è un mercante, non una minaccia. Solo molto pallido e molto paziente.",
	},
	["und.muse.w25.aside.020"] = {
		"osserva un tauren comprare una bracciata di olio per lampade da un mercante perplesso, deciso a quanto pare a illuminare ogni angolo che la città ha lasciato in penombra.",
		"nota la lanterna di un tauren, più luminosa di qualunque lampada dell'anello, e i Reietti che passano abbassare gli occhi come davanti a una battuta sgarbata.",
	},
	["und.muse.w25.banshee.001"] = {
		"Alcune delle ranger della regina portano ancora i cappucci di Quel'Thalas, ora scuri. Un tempo erano elfe, e arciere, e la seconda cosa l'hanno conservata.",
		"Le ranger oscure attraversano la città come un tempo attraversavano i boschi degli elfi: silenziose, senza fretta, attente agli spazi tra le cose.",
		"Passa una ranger oscura con l'arco a tracolla, e la folla si apre senza che nessuno lo chieda. L'ha addestrata Quel'Thalas, l'ha uccisa il Re dei Lich, la tiene la regina.",
	},
	["und.muse.w25.banshee.002"] = {
		"Il principe avrebbe potuto lasciarla morire. Le strappò invece lo spirito e lo incatenò, per punirla di essersi battuta bene. Ogni Reietto conosce questa storia. Per questo qui la parola pietà si usa con cautela.",
		"Una banshee, mi ha detto un sacerdote reietto, è uno spirito a cui è negato il riposo. La loro regina fu resa tale di proposito, dall'uomo che aveva combattuto. Lei quel proposito non l'ha dimenticato.",
	},
	["und.muse.w25.banshee.003"] = {
		"sente pronunciare il nome della regina a un bancone, e nota che i Reietti vicini si fermano esattamente per il tempo che serve.",
		"nota come i Reietti parlano della loro regina: mai ad alta voce, mai per scherzo, e sempre col titolo completo.",
		"osserva che nessun Reietto finisce mai una battuta che cominci col nome della regina: la cominciano, si trattengono e la lasciano a metà.",
	},
	["und.muse.w25.banshee.004"] = {
		"Quando la presa del Re dei Lich si allentò, Sylvanas fu tra le prime a sentirlo. Non fuggì. Radunò ogni mente che si era liberata insieme alla sua, e le diede un nome.",
		"La rottura, la chiamano i Reietti: l'istante in cui la voce del nord vacillò e alcuni morti si ritrovarono soli nella propria testa. Sylvanas fece un esercito di quella solitudine.",
		"La voce del padrone vacillò, e in quel silenzio un'elfa morta disse di no. Il resto di questa città ha seguito quella parola fin quaggiù.",
	},
	["und.muse.w25.banshee.005"] = {
		"Dopo la caduta della capitale, tre signori demoniaci cercarono di regnare sulle sue rovine. I Reietti li cacciarono, tutti tranne uno, che si inginocchiò. Uno scrivano me l'ha raccontato con un mezzo sorriso, e ha cambiato discorso.",
		"Un tempo le rovine erano dei signori del terrore, mormorano le guardie, e la Dama Oscura li abbatté. Uno restò a servirla. Di solito il mormorio si ferma lì, apposta.",
		"Le guardie dicono che un signore del terrore preferì inginocchiarsi piuttosto che cadere. Lo dicono come si parla di un cane che morde: tenuto, nutrito, sorvegliato.",
	},
	["und.muse.w25.banshee.006"] = {
		"Un demone al servizio di una regina banshee in una città di morti. E c'è chi dice che l'Orda manca di varietà.",
		"Varimathras serve la regina. O almeno così dicono tutti, a voce alta, ogni volta che potrebbe sentire.",
		"Ho chiesto a una guardia del signore del terrore. Dice che la regina lo tiene con sé. Ho chiesto a che scopo. Dice che la regina lo tiene con sé.",
	},
	["und.muse.w25.banshee.007"] = {
		"Oltre le Plaguelands gli elfi di Quel'Thalas custodiscono ancora le loro foreste, e la ricordano come la loro ranger. Quaggiù è un'altra cosa. Mi chiedo a quale delle due pensi lei.",
		"Difese fino all'ultimo una foresta di foglie dorate. Ora regna sotto la pietra, tra i morti di un altro popolo. Uno studioso reietto l'ha chiamata la strada più lunga verso una corona.",
	},
	["und.muse.w25.banshee.008"] = {
		"Qui nel Royal Quarter le guardie stanno più vicine tra loro, e si parla della guerra della regina, mai del suo passato. Il passato resta fuori dalla porta.",
		"Il Royal Quarter ha il silenzio di una vecchia corte. Alcuni dei Reietti che servono qui un tempo servivano dei re. Sanno come si sta in piedi.",
	},
	["und.muse.w25.banshee.009"] = {
		"Prese le rovine della capitale con un esercito di morti liberati e le tenne contro il Flagello e contro i demoni. I Reietti non lo chiamano un miracolo. Lo chiamano un assedio vinto.",
		"Morti liberati, una capitale sottratta, una regina che nessuno ha incoronato. Ogni regno nuovo comincia con un furto, mi ha detto un Reietto. Il loro almeno lo ammette.",
		"Una ranger morta con un esercito di contadini morti strappò una capitale ai demoni. Detta così sembra una storia da osteria. Una guardia reietta me l'ha raccontata proprio così, senza sorridere.",
	},
	["und.muse.w25.banshee.010"] = {
		"osserva una guardia reietta sistemare con grande cura le pieghe di uno stendardo scuro, come se qualcuno d'importante potesse passare e notare una piega storta.",
		"vede due guardie mettersi sull'attenti alla semplice menzione della regina, poi rilassarsi quando la conversazione va altrove.",
	},
	["und.muse.w25.banshee.011"] = {
		"I primi liberati udirono il suo richiamo nell'istante in cui la voce del Re dei Lich mollò la presa. Io mi sono {g:svegliato|svegliata} dopo, in una tomba di Deathknell. Eppure il suo nome mi arriva dentro come se ci fossi {g:stato|stata}.",
		"Mi ha restituito la mia testa prima ancora di sapere come mi chiamo. Qualunque cosa sia, le devo questo, e intendo pagarlo.",
	},
	["und.muse.w25.banshee.012"] = {
		"Una regina mai incoronata, una corte in una cripta e un demone a libro paga. Per essere un governo, è di un'onestà rinfrescante.",
		"Ogni trono che conosco vanta un diritto dalla Luce o dal sangue antico. Questo lo vanta da un rancore. Se non altro è preciso.",
	},
	["und.muse.w25.banshee.013"] = {
		"Chiedi a chiunque qui perché la segue e la risposta è sempre quella: è lei che li ha lasciati andare.",
		"Strana cosa, la Dama Oscura. Quaggiù nessuno la ama. Ma nessuno la cambierebbe con un'altra.",
		"Non ha bisogno di piacere. Qui, aver avuto ragione sul Re dei Lich è bastato.",
	},
	["und.muse.w25.banshee.014"] = {
		"Cosa vuole una banshee, un'elfa morta alla guida di umani morti? I Reietti tirano a indovinare, sottovoce, in banca e alla locanda. Nessuno indovina mai due volte la stessa cosa.",
		"Era un'elfa. Il suo popolo erano quasi tutti contadini e scrivani umani. Non è la parentela a tenerli insieme. Un Reietto mi ha detto che è più semplice: lei ha detto di no per prima.",
	},
	["und.muse.w25.banshee.015"] = {
		"sorprende una guardia reietta che racconta a un troll in visita, con dettagli asciutti, come i signori del terrore furono cacciati dalle rovine; il troll annuisce piano, colpito suo malgrado.",
		"ascolta un Reietto raccontare la rivolta a due orchi, in breve e senza fronzoli, con tutta la gloria accuratamente tolta via.",
		"sente un Reietto correggere un orco in visita: non ribelli, liberati. L'orco ci rimugina un poco, poi annuisce, come se la cosa gli importasse.",
	},
	["und.muse.w25.banshee.016"] = {
		"Con lei entrarono in questa città alcuni elfi morti, un tempo ranger ai suoi ordini. Ai morti umani non parlano delle foreste. Certe perdite non si traducono.",
		"Sotto un solo stendardo camminano qui due lutti diversi: gli umani che hanno perso un regno e gli elfi che seguirono la loro ranger fuori da una foresta. Ciascuno è gentile col lutto dell'altro.",
	},
	["und.muse.w25.banshee.017"] = {
		"Alla salute di chi ha detto di no al Re dei Lich. Qualcuno doveva farlo per primo.",
		"Qualunque cosa sia, la Regina Banshee ha tenuto la testa sulle spalle quando contava. Lo rispetto, a debita distanza.",
	},
	["und.muse.w25.banshee.018"] = {
		"Il Re dei Lich perse in un colpo solo i servi di un regno intero, dicono i Reietti, e non li ha mai riavuti. Lo dicono come un vanto e come un avvertimento insieme.",
		"Lontano, al nord, un padrone gelido conta i morti sfuggiti alla sua catena. Quaggiù tengono il conto anche loro, e il loro cresce.",
	},
	["und.muse.w25.crusade.001"] = {
		"La Scarlet Crusade nacque da sopravvissuti che giurarono di bruciare la piaga fuori da Lordaeron. Strada facendo smisero di distinguere la piaga dalla gente.",
		"I crociati hanno perso lo stesso regno dei Reietti. Lo piangono con le torce. I Reietti lo piangono abitandoci.",
		"Sopravvissuti alla stessa piaga, i crociati e i Reietti. Una parte ha deciso che chiunque fosse morto era il nemico. L'altra parte era chiunque fosse morto.",
	},
	["und.muse.w25.crusade.002"] = {
		"nota un brandello di stoffa rossa inchiodato a un palo vicino a un posto di guardia, squarciato: una tabarda Scarlet, tenuta come trofeo o come avvertimento.",
		"passa accanto a una guardia reietta che gratta via il rosso dei crociati da un elmo ammaccato preso a Tirisfal, con una cura lenta e poco amichevole.",
	},
	["und.muse.w25.crusade.003"] = {
		"Per la Scarlet Crusade chiunque cammini per questi anelli è già dannato. I Reietti si limitano a farti pagare l'olio delle lampade. Si può avere vicini peggiori, e qualcuno li ha.",
		"La Crusade dice che i morti vanno purificati. I morti rispondono che la piaga li ha purificati abbastanza, grazie, e che vorrebbero tornare alle loro compere.",
		"La Crusade chiama abominio ogni Reietto. Gli abomini, noto, sono gli unici quaggiù a non offendersi mai.",
	},
	["und.muse.w25.crusade.004"] = {
		"Una scrivana reietta mi ha detto che suo fratello cavalca con la Scarlet Crusade, vivo e sicuro di sé. Se mai si incontreranno, ha detto, uno dei due avrà una brutta sorpresa, e lei preferirebbe non essere quella.",
		"La guerra con la Crusade è una lite di famiglia, mi ha detto una volta una guardia: stessi villaggi, stessi campi, stesse tombe. Per questo nessuno dei due riesce a lasciar perdere.",
	},
	["und.muse.w25.crusade.005"] = {
		"Tabarde rosse e torce. La Crusade non ha mai imparato un altro modo di salutare.",
		"Gli Scarlet brucerebbero tutta la città per salvarla. Che generosità.",
		"Se quaggiù vedi una tabarda rossa, è appesa a un muro. O in una cassa. Mai addosso a qualcuno.",
	},
	["und.muse.w25.crusade.006"] = {
		"Qui nel War Quarter metà dell'addestramento guarda a est, alle colline della Scarlet Crusade. I sergenti elencano le tattiche dei crociati come una lezione imparata a memoria.",
		"Nel War Quarter ci si allena contro crociati di paglia con stracci rossi legati addosso. Nessuno finge che il prossimo scontro sarà contro qualcun altro.",
	},
	["und.muse.w25.crusade.007"] = {
		"I crociati predicano che la Luce vuole i morti bruciati. Qualche sacerdote reietto, da vivo, predicava più o meno lo stesso dagli altari del regno. Sentirselo dire dall'altro capo cambia una predica.",
		"Chiedi a un sacerdote reietto della Crusade e non troverai furia, solo una competenza vecchia e stanca, come un medico che descrive una febbre avuta tanto tempo fa.",
	},
	["und.muse.w25.crusade.008"] = {
		"sente un mercante reietto fissare il prezzo di uno stendardo Scarlet catturato, aggiungendo con una risatina secca che i vecchi proprietari possono riaverlo al doppio.",
		"osserva una guardia reietta gettare l'elmo piumato di rosso di un crociato in una cassa di rottami senza degnarlo di uno sguardo.",
	},
	["und.muse.w25.crusade.009"] = {
		"L'ultima di Lordaeron, così si proclama la Crusade. Quaggiù c'è un'intera città che non è d'accordo, e ha la pietra stessa del regno per dimostrarlo.",
		"Due eredi di un solo regno morto: i fanatici sulle colline e i morti nelle cantine. Nessuno dei due lascerà l'eredità all'altro.",
		"I crociati giurano di restaurare Lordaeron. I Reietti ci si sono già trasferiti. Il possesso, mi ha detto uno speziale, è gran parte di qualunque ragione.",
	},
	["und.muse.w25.crusade.010"] = {
		"Le pattuglie dei crociati battono le strade di Tirisfal a caccia dei risorti di fresco, dicono le guardie. Chiedi in giro e quasi ogni Reietto sa nominare qualcuno che non è mai arrivato in città.",
		"La Crusade aspetta sulle strade i morti appena risvegliati, che ancora non distinguono un amico da un nemico. È la cosa più crudele che ho sentito di loro, e le guardie la raccontano senza battere ciglio.",
	},
	["und.muse.w25.crusade.011"] = {
		"Pare che la Crusade odi tutti, quaggiù. Così scegliere da che parte stare è facile.",
		"Fanatici sulla collina, morti in cantina. Scelgo la cantina. La cantina non dà fuoco alle cose.",
		"Fanatici pronti a bruciare chiunque non sia d'accordo. E poi la gente dice che questa città è cupa.",
	},
	["und.muse.w25.crusade.012"] = {
		"Il rosso dei crociati è il rosso della stanza di un malato, mi ha detto un Reietto: bende, febbre e roghi. Portano addosso l'anno peggiore di Lordaeron e lo chiamano devozione.",
		"Lo scarlatto, mi ha detto una sarta reietta, nel regno era una tinta costosa, roba da ricchi per le feste. Ora significa torce sulla strada. Lei non lo tiene in bottega.",
	},
	["und.muse.w25.crusade.013"] = {
		"osserva due guardie reiette confrontare i turni di sentinella della Crusade, contandoli sulle dita ossute con la calma di due bottegai.",
		"si ritrova accanto a un Deathguard in licenza che brontola contro i crociati, togliendosi uno spezzone d'asta da uno spallaccio con la noncuranza di chi toglie un pelucco.",
		"ascolta un esploratore reietto descrivere un accampamento di crociati con dettagli asciutti e precisi, fino al numero delle pentole, a uno scrivano che annota tutto.",
	},
	["und.muse.w25.crusade.014"] = {
		"Odiati dalla Crusade perché morti, dal Flagello perché liberi, dall'Alleanza per principio. Qualcosa di giusto i Reietti dovranno pur farlo.",
		"Nemici su ogni strada che esce da Tirisfal, e i Reietti trovano ancora il tempo di litigare sul prezzo del filo. Anche questa è una vittoria.",
	},
	["und.muse.w25.crusade.015"] = {
		"Tra i crociati ci sarà pure qualcuno che dubita. I Reietti dicono di non averlo mai incontrato. Dicono anche che continuano a cercarlo.",
		"Una guardia mi ha detto che a volte i crociati catturati chiedono di vedere la città prima del giudizio, e a metà dell'anello ammutoliscono. Vederla, ha detto, è già l'argomento.",
	},
	["und.muse.w25.crusade.016"] = {
		"Che venga pure, la Crusade. Troverà ad aspettarla i morti di un regno intero, e nessuno di loro ha fretta.",
		"Gli Scarlet rivogliono Lordaeron? È quaggiù, e non riceve visite in rosso.",
		"Se mai la Crusade scenderà quaggiù, porti pure le torce. Le volte sono umide, e le guardie pazienti.",
	},
	["und.muse.w25.crusade.017"] = {
		"Molti crociati erano un tempo i cavalieri del regno, giurati a difendere proprio quei paesani che ora camminano per questi anelli. Il giuramento è sopravvissuto a ciò che proteggeva, ha detto un Reietto. I giuramenti sono fatti così.",
		"Un crociato un tempo giurò di proteggere i contadini di questo regno. Alcuni di quei contadini ora montano la guardia quaggiù. Nessuno gli ha detto che il giuramento lo sta mantenendo l'altra parte.",
	},
	["und.muse.w25.crusade.018"] = {
		"passa vicino a un Reietto il cui mantello copre vecchie bruciature, di quelle che lasciano le torce dei crociati, e nota come gli altri lascino a quella spalla un po' più di spazio.",
		"si fa da parte per un Reietto con una mano annerita e deformata dal fuoco, che ringrazia con un cenno e la tiene nascosta nella manica.",
	},
	["und.muse.w25.crypt.001"] = {
		"passa davanti a una fila di coperchi di sepolcro murati in piedi lungo il bordo del passaggio, con le figure scolpite rivolte alla strada e i piedi consumati dai carri.",
		"nota che un tratto di pavimento è fatto di vecchie lastre tombali posate a faccia in giù, con l'orlo di una lettera incisa che spunta da sotto una di esse.",
	},
	["und.muse.w25.crypt.002"] = {
		"Le antiche famiglie della capitale avevano qui sotto le loro cripte, ognuna dietro il suo cancello di ferro. I cancelli sono quasi tutti spariti. I nomi incisi sopra erano fatti per durare, e sono durati.",
		"Una cripta con il nome di una famiglia scolpito a fondo sopra la porta, e sotto nient'altro che il banco di un calzolaio e un mucchio di ritagli. Il nome è sopravvissuto alla famiglia, e di molto.",
		"Sopra le porte delle vecchie cripte di famiglia i nomi sono ancora incisi a fondo, netti. Le famiglie sono sparite, i cancelli pure; le lettere sono rimaste, troppo fiere per consumarsi.",
	},
	["und.muse.w25.crypt.003"] = {
		"In quasi tutte le città una casa ricavata in una cripta costerebbe di più, per il fresco e la quiete. Qui è la sistemazione standard.",
		"Cantine, cripte e catacombe, tutte sfondate in un unico spazio. Qualcuno ha guardato un cimitero e ci ha visto una pianta.",
	},
	["und.muse.w25.crypt.004"] = {
		"passa il pollice lungo la parete di una vecchia cantina dove i segni del piccone sono ancora netti, brevi colpi obliqui in file, ognuno opera di un braccio morto da tempo.",
		"studia i segni di scalpello sulla parete di una cripta, fitti e regolari vicino al pavimento, più larghi e disordinati in alto, dove la stanchezza doveva farsi sentire.",
		"preme la punta di un dito in uno dei segni di piccone sul muro di una cantina; ci entra, un piccolo incavo lasciato da un operaio che nessuno ricorda.",
	},
	["und.muse.w25.crypt.005"] = {
		"Uno speziale mi ha detto che alcune di queste cripte sono più antiche del regno stesso, scavate da gente di cui nessuno ha conservato il nome. Non so se sia vero. La pietra ha l'aria di saperlo.",
		"Le cantine più profonde hanno una pietra diversa, più scura e tagliata più rozzamente. Più antica di tutto ciò che sta sopra, dicono le guardie. Lordaeron ha costruito sui morti di qualcun altro.",
		"Le pietre più basse quaggiù sono più grezze di qualsiasi cosa sopra, tagliate con attrezzi più rozzi. Una guardia mi ha giurato che sono più antiche del regno. La pietra non lo smentisce.",
	},
	["und.muse.w25.crypt.006"] = {
		"Questa era una cripta. Adesso è una bottega. I vecchi inquilini non hanno lasciato un recapito.",
		"Cantina accogliente. Chissà quanto l'hanno pagata i primi inquilini.",
	},
	["und.muse.w25.crypt.007"] = {
		"Il cambiamento si legge nei pavimenti: quelli delle vecchie cantine sono terra battuta e mattoni, i più recenti larghe lastre posate piatte, per il passaggio. Una cantina serve a conservare. Una città serve a far muovere.",
		"I vecchi costruttori facevano stanze per riporre le cose, i nuovi passaggi per farle viaggiare. Ovunque le due idee si sono incontrate, la pietra è stata sfondata e rimessa insieme a fatica.",
		"Mattoni e terra battuta dov'erano le vecchie cantine, larghe lastre dove i Reietti hanno posato le loro strade. Si può scavalcare la cucitura fra un magazzino e una città con un solo passo.",
	},
	["und.muse.w25.crypt.008"] = {
		"si ferma davanti a un'effigie di pietra in una nicchia, un cavaliere disteso con le mani giunte e il volto consumato fino a non averne più; qualcuno gli ha messo un mozzicone di candela ai piedi.",
		"lancia un'occhiata a una figura scolpita distesa su un sarcofago in una volta laterale, l'arma spezzata all'elsa e i lineamenti levigati, con una sola candela accesa accanto.",
	},
	["und.muse.w25.crypt.009"] = {
		"I vivi vedono una cripta e abbassano la voce. Io vedo una stanza asciutta, con muri spessi e una porta che si chiude. Morire cambia ciò che conta in una stanza.",
		"Una cripta è un buon alloggio: asciutta, fresca, muri sani. I vivi rabbrividiscono quando lo dico. Ho notato che nessuno di loro ha mai dovuto cercarsi una stanza in questa città.",
	},
	["und.muse.w25.crypt.010"] = {
		"Le vecchie cantine furono scavate a livelli, e ogni soffitto è un poco più basso di quello sopra, come se chi scavava diventasse più stanco o più timoroso man mano che scendeva.",
		"Scendendo da un livello di cantine all'altro i soffitti calano di un palmo ogni volta. Lavoro più antico, meno ambizione, o soltanto molta più terra che preme sopra.",
	},
	["und.muse.w25.crypt.011"] = {
		"Ogni tanto nella volta si apre uno stretto condotto, un buco quadrato che sale nel buio. Prese d'aria per una cantina che non doveva mai ospitare tanta gente, viva o no.",
		"Qualcuno ha tagliato piccole canne quadrate nella roccia sopra, per arieggiare le cripte. L'aria che portano giù sa di pietra vecchia e, appena, di un altro posto.",
	},
	["und.muse.w25.crypt.012"] = {
		"guarda un contabile dei Reietti usare il coperchio di un vecchio sarcofago come bancone, con i registri aperti sopra il bordo scolpito a foglie di quercia.",
		"nota un sarcofago di pietra messo in piedi e svuotato per farne un armadio, con il coperchio appeso a cardini di ferro nuovi come un'anta.",
	},
	["und.muse.w25.crypt.013"] = {
		"Ogni tomba che ho visto quaggiù è vuota. Dove sono finiti i loro ospiti? Alcuni in polvere, alcuni nel Flagello, e alcuni, sospetto, mi passano accanto con un cesto.",
		"Le bare delle vecchie cripte sono aperte e spoglie. Qualcuno dei morti che ci giacevano forse sta facendo compere nell'anello accanto. Qui nessuno lo trova divertente, e io ho smesso di provarci.",
		"Le vecchie tombe sono aperte, tutte. Chi ci giaceva è finito in polvere, o nel Flagello, o forse soltanto su per la rampa accanto con un sacco di reagenti.",
	},
	["und.muse.w25.crypt.014"] = {
		"Muri spessi più di un braccio e mezzo. Qualunque cosa succeda nella stanza accanto, non la sentirò mai, e mi sta bene.",
		"Le cripte hanno muri eccellenti. Nessuno si è mai lamentato dei vicini.",
	},
	["und.muse.w25.crypt.015"] = {
		"La cripta reale della stirpe di Lordaeron stava da qualche parte sotto tutto questo, dicono le guardie, molto sotto la corte della regina. Dubito che i re deposti lì immaginassero cosa ci avrebbero costruito sopra.",
		"Sotto il Royal Quarter, si mormora, riposavano gli antichi re di Lordaeron. I loro eredi sono dispersi, la corona è spezzata, e la corte che sta sopra di loro non è una che riconoscerebbero.",
	},
	["und.muse.w25.crypt.016"] = {
		"nota una crosta bianca che fiorisce sulle pietre basse del muro di una cripta, sale tirato fuori dalla roccia da secoli di umidità, che si sfalda al tocco.",
		"passa una mano alla base di un vecchio muro di cantina e la ritira coperta di una polvere bianca e fine: la lenta fioritura di sali che ogni vecchia cantina mette.",
	},
	["und.muse.w25.crypt.017"] = {
		"Alcune vecchie porte di cantina pendono ancora dai cardini originali, ferro nero spesso un pollice. Il legno è stato cambiato due volte, a quanto pare. Il ferro mai.",
		"Una porta di cantina quaggiù può essere tre porte in una: assi nuove, rinforzi più vecchi, e cardini forgiati quando ancora nessuno conosceva la parola Flagello.",
		"Le porte delle cantine qui vengono rifatte attorno ai cardini, non il contrario. Il legno marcisce, asse dopo asse. Il buon ferro aspetta e basta.",
	},
	["und.muse.w25.crypt.018"] = {
		"Nel Royal Quarter la pietra antica dà il meglio di sé: giunti così sottili che la punta di un coltello non entrerebbe, muri di cripta levigati. I re di Lordaeron riservavano i muratori migliori alla cantina sotto i propri piedi.",
		"Il Royal Quarter è fatto della pietra più antica e meglio tagliata della città, ogni blocco squadrato come un dado. Chiunque regnasse qui prima dei morti, sulle fondamenta non ha risparmiato nulla.",
	},
	["und.muse.w25.crypt.019"] = {
		"Costruita per le bare, usata per il commercio. Sinceramente, un uso migliore dello spazio.",
		"Una cripta con dentro un bancone. A Orgrimmar non se ne vedono.",
	},
	["und.muse.w25.district.001"] = {
		"Qui nel Trade Quarter l'anello è consumato in un solco poco profondo dove passa la gente, lucidato da piedi che in buona parte il freddo non lo sentono più.",
		"Il pavimento del Trade Quarter ti dice dove sono le botteghe buone: la pietra è incavata davanti a ogni banco affollato e intatta davanti ai cattivi.",
		"La pietra del Trade Quarter è più scura lungo i banchi, macchiata da tutti i gomiti che ci si sono appoggiati per discutere un prezzo.",
	},
	["und.muse.w25.district.002"] = {
		"si lascia portare dalla lenta corrente del Trade Quarter, oltre un calzolaio, un candelaio e un tale che vende soltanto ganci.",
		"si lascia trascinare dalla folla del Trade Quarter da un banco all'altro: bottoni, stoppini, corde, un intero tavolo di chiavi per porte che nessuno ricorda più.",
	},
	["und.muse.w25.district.003"] = {
		"Nel Magic Quarter i mercanti vendono a pizzichi e a gocce. Niente costa poco, e tutto è incartato come se potesse mordere.",
		"I reagenti del Magic Quarter si vendono in minuscoli cartocci sigillati con la ceralacca, il prezzo scritto su ognuno con una grafia fitta. Il potere, pare, si compra a spiccioli.",
	},
	["und.muse.w25.district.004"] = {
		"osserva uno stregone del Magic Quarter frugare in un vassoio di candele nere, annusarne una, rimetterla a posto e sceglierne un'altra con la cura di un cuoco al mercato.",
		"si scosta, nel Magic Quarter, per lasciar passare un acquirente in tunica che discute il prezzo del gesso; anche la stregoneria ha bisogno di forniture comuni.",
	},
	["und.muse.w25.district.005"] = {
		"Nel Rogues' Quarter nessuno espone la merce. Chiedi, qualcuno ti squadra, e poi qualcosa spunta da una manica. La bottega è la persona.",
		"I trafficanti qui nel Rogues' Quarter non hanno banchi. Stanno appoggiati agli stipiti, e un affare è un cenno, quattro passi e un pacchetto che nessuno ha visto passare di mano.",
		"Chiedi qualcosa nel Rogues' Quarter e ti dicono che nessuno la vende. Aspetti un poco, e qualcuno che non avevi notato ti sta già accanto.",
	},
	["und.muse.w25.district.006"] = {
		"nota che ogni venditore del Rogues' Quarter porta i guanti, e che i guanti vengono cambiati tra un cliente e l'altro.",
		"vede un venditore di veleni del Rogues' Quarter avvolgere un acquisto in tre strati di carta oleata e poi pulire il banco, due volte, con un panno a parte.",
	},
	["und.muse.w25.district.007"] = {
		"Qui nel War Quarter il commercio è fatto di riparazioni: ammaccature battute via, cinghie sostituite, taglienti riaffilati. Gli istruttori mandano i clienti dai fabbri, e i fabbri li rimandano indietro.",
		"Ogni istruttore del War Quarter pare conoscere un fabbro, e ogni fabbro sa esattamente quale istruttore ti ha mandato. Affari in cerchio, come la città.",
	},
	["und.muse.w25.district.008"] = {
		"rimane ai margini di un'esercitazione nel War Quarter, mentre un istruttore corregge la posizione di un allievo con due dita e un lungo silenzio.",
		"si ferma a guardare un istruttore del War Quarter che fa ripetere a una fila di allievi la stessa guardia, senza dire nulla, sistemando un gomito qui, un tallone là.",
	},
	["und.muse.w25.district.009"] = {
		"Nel Royal Quarter nessuno vende niente. Il mercanteggiare degli anelli esterni si spegne strada facendo, e qui perfino le monete sembrano stare ferme nelle borse.",
		"Il Royal Quarter non ha banchi né prezzi. Il chiasso del mercato resta indietro, e il cambio è come una porta che si chiude alle spalle.",
	},
	["und.muse.w25.district.010"] = {
		"Il banco delle aste, qui nel Trade Quarter, è l'unico posto dove vivi e morti stanno spalla a spalla senza che nessuno ci faccia caso. Il profitto è un ottimo diplomatico.",
		"La folla al banco delle aste del Trade Quarter è la più mescolata della città: orchi, troll, tauren, morti, tutti ugualmente in ansia per una vendita.",
	},
	["und.muse.w25.district.011"] = {
		"Il Trade Quarter. Tenete stretta la borsa: è l'unica parte di me che qui interessi a qualcuno.",
		"Trade Quarter. Odore d'olio di lampada, e il rumore dei miei soldi che se ne vanno.",
	},
	["und.muse.w25.district.012"] = {
		"Prezzi da Magic Quarter. Dovrei essere {g:un mago|una maga} solo per permettermi di dare un'occhiata.",
		"Il bagliore si paga a parte, o è compreso nel vasetto?",
	},
	["und.muse.w25.district.013"] = {
		"Qui nessuno vende, naturalmente. E nessuno compra. Resto qui immobile a non comprare niente insieme a voi.",
		"Non cerco niente. Se cercassi qualcosa, cercherei altrove. Probabilmente.",
	},
	["und.muse.w25.district.014"] = {
		"Buon acciaio, prezzi onesti, e qui nessuno spreca parole. Mi va benissimo.",
		"Cinghie, rivetti, una cote. Il War Quarter vende la parte noiosa della guerra, e la vende bene.",
	},
	["und.muse.w25.district.015"] = {
		"Ogni quartiere della città ha la sua moneta di rispetto. Nel Trade Quarter sono i soldi, nel War Quarter la fermezza, nel Rogues' Quarter il non fare domande.",
		"Passi da un quartiere all'altro e cambia il modo di contrattare: rumoroso e svelto attorno alla banca, lento e scarno tra gli istruttori, muto tra i trafficanti nell'ombra.",
	},
	["und.muse.w25.district.016"] = {
		"I maghi del Magic Quarter comprano l'inchiostro a brocche. Qualunque cosa sia la magia, a quanto pare comporta un gran lavoro di scrittura.",
		"Ho incrociato un mercante che portava una cassa di inchiostro e penne verso il Magic Quarter. I tomi, pare, non si ricopiano da soli.",
	},
	["und.muse.w25.drip.001"] = {
		"Sopra l'anello c'è una goccia che cade in una tazza di latta lasciata lì apposta. Plin. Plin. A giudicare dalla ruggine, la tazza è lì da un bel pezzo.",
		"Una delle perdite della volta ha la sua tazza, ammaccata e cerchiata di ruggine, messa lì da qualcuno che voleva almeno un gocciolio ordinato.",
		"Plin, nella tazza di latta accanto al muro. Qualcuno l'ha svuotata da poco: la nota è alta, nuova. Quaggiù c'è chi si prende cura persino della goccia.",
	},
	["und.muse.w25.drip.002"] = {
		"osserva una sola goccia raccogliersi sulla punta di un arco, gonfiarsi, esitare e cadere, e poi aspetta, senza volerlo, la successiva.",
		"si sorprende a contare le gocce che cadono da una chiave di volta incrinata su una macchia scura del pavimento.",
	},
	["und.muse.w25.drip.003"] = {
		"Ogni goccia di questa città ha scavato la sua piccola conca nella pietra. Alcune sono tanto profonde da tenerci una moneta. Ecco da quanto l'acqua ci lavora.",
		"Le gocce hanno scavato coppette nel pavimento, là dove cadono, tutte perfettamente rotonde. Pazienza scritta nella pietra dall'unica mano che non si stanca mai.",
	},
	["und.muse.w25.drip.004"] = {
		"È la terza goccia sulla stessa spalla. O il soffitto mi ha preso in simpatia, o prende la mira.",
		"Se mi cade un'altra goccia sul colletto, alla volta faccio pagare l'affitto.",
	},
	["und.muse.w25.drip.005"] = {
		"Tutto ciò che è di metallo, in questa città, è freddo al tatto: ringhiere, anelli, il fermaglio del mio stesso mantello. Le dita hanno cominciato a cercare il legno.",
		"Tocchi una ringhiera di ferro e il gelo ti sale lungo il braccio fino al gomito. Quando posso tengo le mani su stoffa e cuoio.",
	},
	["und.muse.w25.drip.006"] = {
		"infila le dita gelate sotto le ascelle e si guadagna un lungo sguardo asciutto da un Reietto che il freddo non lo sente da anni.",
		"flette le dita intorpidite dentro i guanti, una per una, come si controlla che in un servizio non manchi nessun pezzo.",
	},
	["und.muse.w25.drip.007"] = {
		"Una pozzanghera ai piedi di una scala tiene una copia perfetta della volta, luce verde compresa. Ci cade una goccia e tutto il soffitto rabbrividisce.",
		"In una pozza ferma lungo il muro gli archi pendono a testa in giù, illuminati di verde. Poi cade una goccia, e la città sotto la città si rompe in cerchi.",
	},
	["und.muse.w25.drip.008"] = {
		"I topi di questa città stanno lungo le giunture dei muri e si muovono a scatti brevi, fermandosi di colpo tra uno e l'altro. Hanno imparato il trucco delle guardie: stare immobili.",
		"Un topo, seduto su una sporgenza, si liscia i baffi con gran cura. Persino i parassiti, quaggiù, hanno una certa dignità.",
	},
	["und.muse.w25.drip.009"] = {
		"sente le unghie di un topo zampettare su una sporgenza in alto, un picchiettio secco che cessa nell'istante in cui alza lo sguardo.",
		"nota una fila di topi che attraversa il fondo di un corridoio uno dietro l'altro, senza fretta, come impiegati a fine turno.",
		"sente, dietro un muro, un intero nido di topi litigare con vocine minuscole, e zittirsi di colpo al suo passaggio.",
	},
	["und.muse.w25.drip.010"] = {
		"Fa sempre così freddo, o è la città che non mi sopporta?",
		"Fa abbastanza freddo da conservarci la carne. Se è quello lo scopo, non ditemelo.",
		"Mi si sono intorpidite le dita solo a stare qui. Come si fa a cucire con questo gelo?",
	},
	["und.muse.w25.drip.011"] = {
		"La goccia non si ferma e non ha mai fretta. Se restassi qui abbastanza, credo che durerebbe più di me, più di chiunque conosca, e continuerebbe a cadere.",
		"Goccia dopo goccia, lo stesso punto, la stessa nota. Qualunque cosa succeda lassù, questo piccolo suono continuerà a tenere il conto quaggiù.",
		"Quella goccia cade sulla stessa pietra da prima della piaga. Della piaga non sa niente. Non ne ha bisogno.",
	},
	["und.muse.w25.drip.012"] = {
		"sente il gelo salire dalle suole degli stivali, lento e costante, come se il pavimento volesse qualcosa da chiunque non si muova per troppo tempo.",
		"si sposta da un piede all'altro sulle lastre gelide, che non restituiscono niente.",
	},
	["und.muse.w25.drip.013"] = {
		"Il mantello, in questa città, non si asciuga mai del tutto. Non è bagnato, a dire il vero. Solo che non ha mai avuto occasione di essere altro.",
		"L'umidità entra nelle cuciture di tutto, quaggiù. I guanti restano un po' freddi anche dopo averli portati a lungo.",
	},
	["und.muse.w25.drip.014"] = {
		"Plin. Plin. Plin. Se quella goccia ha un ritmo, mi metto a ballare, e nessuno mi fermerà.",
		"Quella goccia tiene il tempo da quando sono qui. Qualcuno le dia un liuto e un contratto.",
	},
	["und.muse.w25.drip.015"] = {
		"Tutta quest'acqua, un tempo, è caduta lassù su campi e tetti. Ha fatto la strada lunga per scendere fin qui, e ci è arrivata scolorita.",
		"Ogni goccia che arriva su questa volta è scesa attraverso la terra e le vecchie fondamenta, adagio, come le notizie arrivano a un eremita.",
	},
	["und.muse.w25.drip.016"] = {
		"tende il palmo sotto una goccia che cade e la lascia posarsi, fredda come la pietra che ha attraversato, prima di scrollarla via.",
		"raccoglie una goccia su un dito e la osserva nella luce verde, una cosa piccola e limpida in una città che non è quasi mai né l'una né l'altra.",
		"si asciuga una goccia fredda dalla guancia e alza lo sguardo nel buio della volta, dove le sue sorelle si stanno già radunando.",
	},
	["und.muse.w25.drip.017"] = {
		"Un topo si è appena portato via una crosta da accanto alla porta della locanda, regolare e tranquillo come un facchino. Nessuno l'ha fermato. Non so se qui qualcuno lo consideri un furto.",
		"Ho visto un topo trascinare un intero tozzo di pane attraverso l'anello senza che nessuno lo inseguisse. Forse è l'unica città dove i topi si sentono in diritto di avere la loro parte.",
	},
	["und.muse.w25.drip.018"] = {
		"posa una mano aperta su un pilastro e la ritira in fretta: la pietra è fredda come l'acqua profonda, fino in fondo.",
		"si appoggia un attimo a un muro e si raddrizza quasi subito, il gelo della pietra già oltre il cappotto.",
	},
	["und.muse.w25.drip.019"] = {
		"Persino le gocce, qui nel Rogues' Quarter, fanno meno rumore. Sospetto che qualcuno gliel'abbia insegnato.",
		"Il Rogues' Quarter è l'unico posto della città dove le perdite sembrano cadere in punta di piedi. Cortesia professionale, forse.",
	},
	["und.muse.w25.drip.020"] = {
		"Attenzione alla chiazza bagnata. Qui ogni lastra ha la sua perdita personale.",
		"Guarda dove metti i piedi: quella pozzanghera è lì da prima della banca.",
	},
	["und.muse.w25.echo.001"] = {
		"Tre anelli più in là cade un mestolo, e ne sento ogni rimbalzo. Questa città non tiene niente per sé, tanto meno i rumori.",
		"Un mestolo cade in fondo alla curva, e la pietra mi passa il fracasso come una diceria.",
		"Cade un vassoio in qualche cucina lontana, e lo sa ogni anello. A Undercity la riservatezza consiste nel non far mai cadere niente.",
	},
	["und.muse.w25.echo.002"] = {
		"si lascia sfuggire una moneta e resta ad ascoltarne il tintinnio che corre lungo la curva, molto oltre il punto in cui è rotolata.",
		"lascia cadere una moneta sul selciato, e la volta ne restituisce tre copie più piccole, ognuna più fioca e più educata.",
	},
	["und.muse.w25.echo.003"] = {
		"Certi echi quaggiù arrivano prima che io ne trovi l'origine. Comincio a pensare che alcuni un'origine non l'abbiano più.",
		"Nelle volte tornano suoni senza niente dietro: un colpo, uno sfregamento, una parola a metà. Rumori vecchi, forse, che cercano ancora l'uscita.",
		"Un colpo risponde a un colpo che nessuno ha dato. Queste volte fanno eco da così tanto che in parte sarà solo abitudine.",
	},
	["und.muse.w25.echo.004"] = {
		"Attenti a quello che borbottate qui. I muri ripetono tutto, e non correggono niente.",
		"Sussurra un insulto in questa città e ti torna indietro più forte. Ho provato. Non farlo.",
		"Occhio alla lingua. In questa città la più pettegola di tutti è la pietra.",
	},
	["und.muse.w25.echo.005"] = {
		"Il martellare dei fabbri arriva in ogni anello, ma la pietra ne lima gli spigoli. Quando giunge fin qui sembra qualcuno che bussa con pazienza.",
		"Colpi di martello da lontano, smussati da tutta questa roccia in un picchiettio sordo e regolare, come un orologio in una casa vuota.",
	},
	["und.muse.w25.echo.006"] = {
		"si ferma a un incrocio di corridoi dove si incontrano quattro mormorii diversi, e non riesce a capire quale sia il più vicino.",
		"sosta dove due passaggi si incrociano; le voci vengono da entrambi, da nessuno, dalla pietra stessa, e sceglie una strada a caso.",
	},
	["und.muse.w25.echo.007"] = {
		"Ogni tanto quaggiù qualcuno ride, e la volta non sa che farsene. Il suono va in giro come un ospite che ha sbagliato porta.",
		"Dall'altra parte dell'anello si è levata una risata. L'eco è tornata sottile e perplessa, come se la pietra dovesse cercare la parola sul dizionario.",
	},
	["und.muse.w25.echo.008"] = {
		"Di' il mio nome una volta qui dentro e lo senti quattro volte. Molto lusinghiero. Molto inquietante.",
		"C'è nessuno? ... Nessuno. Nessuno. Sì, grazie, volta, ho sentito.",
	},
	["und.muse.w25.echo.009"] = {
		"sente una porta chiudersi nel fondo della pietra; il suono continua a chiudersi a lungo dopo che la porta ha finito.",
		"ascolta il tonfo di una porta pesante, lontano, che rotola lungo le volte e si spegne a fatica, come un vecchio che si siede.",
		"sente un coperchio pesante posato da qualche parte sotto il pavimento, un tonfo lento di pietra che sale dagli stivali prima di arrivare alle orecchie.",
	},
	["und.muse.w25.echo.010"] = {
		"Qualcuno canta, piano piano, in un passaggio che non vedo. Le volte portano la melodia ma non le parole: potrebbe essere una ninna nanna o un lamento funebre. Un tempo, forse, tutte e due.",
		"Un motivo sale da sotto l'anello, e quando arriva a me ha perso le parole. La pietra si tiene la musica e lascia cadere il resto.",
	},
	["und.muse.w25.echo.011"] = {
		"Sotto le voci e lo strascichio dei passi c'è sempre l'acqua che corre nelle fogne. Una volta che la senti, la senti dappertutto.",
		"Sotto ogni altro suono scorre il fruscio basso dei canali sotto il pavimento. La città ci chiacchiera sopra, come al mulino nessuno bada più alla ruota.",
	},
	["und.muse.w25.echo.012"] = {
		"nota un Reietto con l'orecchio vicino a un pilastro, intento ad ascoltare qualcosa che la pietra porta da lontano, e ogni tanto annuisce.",
		"vede una guardia appoggiare la guancia a una colonna, gli occhi socchiusi, come se la pietra le portasse notizie dall'altra parte della città.",
	},
	["und.muse.w25.echo.013"] = {
		"Quaggiù non suona nessuna campana. Una città regale doveva averne a decine, un tempo. Chissà se qualcuna è ancora lassù tra le macerie, crepata e muta.",
		"Per una città così grande è strano non sentire mai una campana: nessuna ora battuta, nessuna funzione annunciata. Quel che tiene il conto quaggiù lo fa senza un suono.",
		"In questa città non rintocca niente. Nessuna campana per il turno di guardia, nessuna per i morti. I Reietti ne hanno abbastanza di essere chiamati a raccolta.",
	},
	["und.muse.w25.echo.014"] = {
		"Qualcosa squittisce nel muro. Ho deciso che è un topo. Le alternative sono peggiori.",
		"Sentite questo raspare? Topi. Devono essere topi. Che nessuno mi corregga.",
	},
	["und.muse.w25.echo.015"] = {
		"Ho appena detto qualcosa ad alta voce tra me e me, una cosa da niente, e la volta me l'ha restituita con un vuoto che io non ci avevo messo.",
		"Parlare da soli è una cattiva abitudine, quaggiù. La pietra risponde, e non ti dà mai ragione.",
	},
	["und.muse.w25.echo.016"] = {
		"si ferma su una grata nel pavimento e sente, molto in basso, una voce che risponde a un'altra voce, troppo in profondità per appartenere a un anello che conosca.",
		"coglie, da una grata di ferro sotto i piedi, un mormorio di voci da un livello più in basso del suo, e nessuna scala in vista che ci porti.",
	},
	["und.muse.w25.echo.017"] = {
		"Un orco ha appena provato a sussurrare. Gli orchi sussurrano come le valanghe camminano in punta di piedi. Mezzo anello ora sa tutto dei suoi stivali.",
		"Quaggiù il borbottio garbato di un tauren rimbomba come il grido di un araldo. Quel poveretto trasale a ogni parola che dice.",
	},
	["und.muse.w25.echo.018"] = {
		"C'è un punto accanto a un pilastro dove il rumore della città sparisce del tutto, come se la pietra ci avesse posato sopra una mano. A volte mi ci fermo, senza un motivo che saprei dire.",
		"Basta mettersi dietro la colonna giusta e il chiasso dell'anello si fa sordo e lontano. Una tasca di silenzio, scavata nel rumore come una nicchia nel muro.",
	},
	["und.muse.w25.echo.019"] = {
		"Hai sentito? No? Allora erano i muri, e io smetto di ascoltare.",
		"Qualcosa ha appena detto il mio nome. O un nome. Le volte non vanno tanto per il sottile.",
		"Qualcuno bussa. Alla porta non c'è nessuno. Splendido.",
	},
	["und.muse.w25.echo.020"] = {
		"ascolta l'acciaio del War Quarter che risuona contro le volte, ogni colpo moltiplicato finché una sola esercitazione sembra una battaglia.",
		"resta ai margini delle esercitazioni, dove due armi che si incontrano diventano venti nell'eco, e nessun soldato batte ciglio.",
	},
	["und.muse.w25.echo.021"] = {
		"Qui nel Magic Quarter gli echi fanno i capricci. Una formula esce dalla bocca di un mago e torna indietro in una tonalità appena diversa.",
		"Nel Magic Quarter i suoni si piegano. Una parola detta accanto ai banchi dei libri torna dal lato sbagliato, come se avesse fatto il giro lungo.",
	},
	["und.muse.w25.echo.022"] = {
		"Ogni parola che dico quaggiù torna indietro più saggia di come è partita. Dovrei parlare solo sotto le volte.",
		"L'acustica mi lusinga. Ho appena detto 'banca' e sembrava una profezia.",
	},
	["und.muse.w25.errand.001"] = {
		"Tre tappe: banca, cassetta della posta, istruttore. Quaggiù è un pellegrinaggio.",
		"Banca, poi la posta, poi l'istruttore. Ho fatto viaggi più brevi da un capo all'altro del continente.",
		"Banca, posta, istruttore, locanda. Ho disegnato il percorso sulla mano, e l'inchiostro sta già colando.",
	},
	["und.muse.w25.errand.002"] = {
		"La cassetta della posta è la cosa più indaffarata della città. Le lettere ci entrano asciutte e, mi dicono, all'altro capo escono che sanno di canale.",
		"Ho imbucato una lettera e ho immaginato qualcuno, lontano, che la apre e arriccia il naso. Undercity firma tutto quello che spedisce.",
	},
	["und.muse.w25.errand.003"] = {
		"attende alla casa d'aste mentre un banditore dei Reietti legge l'elenco dei lotti con una voce che sembra una pagina voltata.",
		"si appoggia al banco della casa d'aste e guarda un'offerta salire un rame dopo l'altro tra due compratori che non si guardano mai.",
	},
	["und.muse.w25.errand.004"] = {
		"Superato di un rame. Qualcuno quaggiù ha tutto il tempo del mondo, e lo spende contro di me.",
		"Asta persa per un rame solo. I morti non hanno fretta, ma l'orologio lo guardano eccome.",
		"Lo stesso compratore mi ha battuto due volte per un rame. Vorrei conoscerlo. O forse no.",
	},
	["und.muse.w25.errand.005"] = {
		"C'è la fila dall'istruttore: un orco, un Reietto e io. Nessuno parla. L'orco batte il piede; il Reietto no, e chissà come si sente di più.",
		"Aspetto il mio turno per la lezione dietro altri due. L'orco si agita, il Reietto sta lì come un mantello appeso al chiodo, e io cerco di stare a metà.",
	},
	["und.muse.w25.errand.006"] = {
		"Mi aggiusta questa cinghia? Sta su per abitudine e buona volontà.",
		"Una fibbia, una cucitura strappata e, spero, un fabbro molto paziente.",
		"Solo una riparazione veloce, se ha tempo. Che sciocchezza. Certo che ha tempo.",
	},
	["und.muse.w25.errand.007"] = {
		"svuota lo zaino sul banco della banca, un oggetto dopo l'altro, e l'impiegato riceve ciascuno come fosse l'ultimo della sua specie.",
		"fruga in uno zaino pesante davanti alla banca, decidendo cosa lasciare sotto tutta quella pietra e cosa riportare su nel mondo.",
	},
	["und.muse.w25.errand.008"] = {
		"Avevo scritto le commissioni su un foglietto per non scordarle. Quaggiù la carta mi si è afflosciata in tasca prima che ne spuntassi una.",
		"La lista delle commissioni si è ammorbidita con l'umido. Leggo ancora 'banca'. Il resto è intuito e buone intenzioni.",
	},
	["und.muse.w25.errand.009"] = {
		"Un rocchetto di filo, per favore. Di quello robusto. Quello che qui usano per le cose importanti.",
		"Filo, del tipo resistente. Ho visto cosa tiene insieme in questa città: ce la farà con la mia manica.",
		"Anche un ago, per favore. Di quelli curvi. Sì, lo so chi li compra di solito.",
	},
	["und.muse.w25.errand.010"] = {
		"La fila alla banca, qui nel Trade Quarter, va al passo dell'impiegato, cioè al passo di una candela che si consuma.",
		"Anche la coda in banca ha le sue buone maniere, qui nel Trade Quarter: nessuno spinge, nessuno sbuffa, e l'unico cliente vivo davanti a me canticchia per riempire il silenzio.",
	},
	["und.muse.w25.errand.011"] = {
		"Niente nella cassetta. Persino i creditori hanno smesso di cercarmi quaggiù.",
		"Posta per me? Ah. Un conto. È arrivato fin qui, sotto tutta questa pietra. Quasi lo ammiro.",
		"Una lettera! Per me! ... Indirizzata a qualcun altro. La cassetta ha il senso dell'umorismo.",
	},
	["und.muse.w25.errand.012"] = {
		"si appunta il numero di un lotto sul dorso del guanto con un mozzicone di carbone, mentre il banditore snocciola le offerte con voce lenta e secca.",
		"sta tra gli offerenti della casa d'aste: metà immobili, l'altra metà viva, che si dondola da un piede all'altro.",
	},
	["und.muse.w25.errand.013"] = {
		"Quaggiù nessuna commissione è rapida, perché nessuno ha fretta di sbrigarsi di te. Cercavo una borsa e mi è toccata la storia di ogni borsa che il mercante abbia mai venduto.",
		"Un acquisto semplice, pensavo. Il venditore voleva raccontarmi del cuoio, delle cuciture e del conciatore che l'ha fatta, che a quanto pare lavora ancora due archi più in là.",
	},
	["und.muse.w25.errand.014"] = {
		"Banca, posta, due parole con l'istruttore. Essere morti, a quanto pare, è soprattutto scartoffie.",
		"Commissioni. Anche dopo la tomba, ci sono le commissioni. Lo trovo stranamente rassicurante.",
	},
	["und.muse.w25.errand.015"] = {
		"L'istruttore ha detto il prezzo al rame e non ha voluto una moneta in più quando ho arrotondato. Qui l'onestà è esatta, non generosa.",
		"Ho offerto qualcosa in più all'istruttore, per la pazienza. Me l'ha reso senza una parola, e la lezione è andata avanti.",
	},
	["und.muse.w25.errand.016"] = {
		"imbuca una lettera e la sente cadere a lungo prima che tocchi il fondo.",
		"si ferma alla cassetta della posta, rilegge due volte un indirizzo alla luce della lampada, poi lascia andare la lettera.",
	},
	["und.muse.w25.errand.017"] = {
		"Quello è il prezzo di partenza? Coraggioso. Il coraggio lo rispetto. Ma non lo pago.",
		"Uno, due... quaggiù ci mettono così tanto che a quest'ora l'avrei venduto da me.",
		"Offro un argento. Uno. E non un rame di più, a meno che non mi tremino le gambe.",
	},
	["und.muse.w25.errand.018"] = {
		"A un Reietto in banca è caduta una manciata di monete, e con quelle dita rigide raccoglierle era lavoro lungo. Ho dato una mano. Non ci siamo detti niente; è parsa comunque una vera conversazione.",
		"Una moneta è rotolata fino al mio stivale e l'ho resa al proprietario, mano grigia contro la mia. Un cenno, uno scricchiolio del collo. Chiacchiere, all'uso di Undercity.",
	},
	["und.muse.w25.errand.019"] = {
		"Ho comprato due candele in più per il mio angolo alla locanda. Il candelaio le ha incartate e me le ha consegnate con la serietà di un testamento.",
		"Le candele quaggiù costano poco e si vendono con grande serietà. Il candelaio mi ha chiesto a cosa servissero, ha ascoltato e mi ha consigliato uno stoppino più lungo.",
		"Ho preso l'abitudine di comprare una candela a ogni visita, giusto per avere in questa città una fiamma che spetta a me spegnere.",
	},
	["und.muse.w25.fallen.001"] = {
		"La piaga non arrivò con un esercito. Arrivò con una tosse, poi una febbre, poi un vicino che non voleva saperne di restare morto. I Reietti che c'erano dicono che il peggio era il silenzio.",
		"La caduta della capitale durò una stagione, mi ha raccontato uno speziale reietto, e il primo segno fu un fornaio che smise di aprire la porta.",
		"Prima la tosse nei villaggi, poi il silenzio nella capitale. Un facchino reietto mi ha descritto la caduta come una perdita d'acqua: nessun istante preciso, solo sempre meno.",
	},
	["und.muse.w25.fallen.002"] = {
		"Ogni Reietto di questa città è morto almeno una volta, quasi tutti negli stessi pochi mesi terribili. Chiedine a due e le loro date staranno vicine come case confinanti.",
		"Quasi tutta la città condivide lo stesso anno di morte. Ne nasce una parentela strana: non nati insieme, ma caduti insieme.",
		"Chiedi a un Reietto quando è morto e quasi tutti ti diranno la stessa stagione, settimana più, settimana meno. Un'intera città con un solo brutto ricordo in comune.",
	},
	["und.muse.w25.fallen.003"] = {
		"sente due Reietti discutere pacatamente su quale porta della capitale cadde per prima, tranquilli come due contadini che litigano su un cippo di confine.",
		"ascolta una guardia reietta descrivere il Flagello che scavalcava le mura lassù, con la voce annoiata di chi legge un registro.",
		"coglie un frammento di discorso fra due Reietti sull'ultima campana suonata nella capitale lassù, su chi la suonò e su che fine fece il campanaro.",
	},
	["und.muse.w25.fallen.004"] = {
		"Il Flagello non bruciò la capitale. La svuotò e rimise in piedi i suoi abitanti. Camminando per queste volte continuo a pensare che bruciarla sarebbe stato più gentile.",
		"Cade una città, e la sua gente si rialza dalle strade e si mette in marcia per un nuovo padrone. I Reietti ricordano quella marcia. È quello che non perdonano.",
	},
	["und.muse.w25.fallen.005"] = {
		"Non ricordo di essere {g:morto|morta}. Ricordo un carro, la febbre, e poi un lungo tempo passato a obbedire. Il morire dev'essere lì sotto, sepolto sotto gli ordini.",
		"Il mio ultimo ricordo da {g:vivo|viva} è una cosa qualunque, un cancello, un secchio, non so. Dopo c'è solo la voce e la marcia. Darei tutta la marcia per il resto di quel secchio.",
		"Tra la mia ultima febbre e il mio primo pensiero libero c'è la caduta di un regno. C'ero per tutto il tempo, e non ne ricordo niente.",
	},
	["und.muse.w25.fallen.006"] = {
		"Un regno intero, sparito in una sola brutta stagione. I miei guai sembrano piccoli, e un po' maleducati.",
		"Hanno perso un regno e tenuto i registri. Non so se ammirarli o preoccuparmi.",
		"Cade il regno, muoiono tutti, si rialzano tutti e aprono bottega. Signore e signori, Lordaeron.",
	},
	["und.muse.w25.fallen.007"] = {
		"Quando arrivò la piaga, i guaritori del regno lavorarono finché non raggiunsero i loro malati. Alcuni ora lavorano all'Apothecarium, mi ha detto un Reietto. Le abitudini del capezzale non li hanno mai lasciati del tutto.",
		"Un'alchimista reietta mi ha raccontato di aver curato gli appestati finché non è diventata una di loro. Si lava ancora le mani prima di ogni lavoro, per un motivo che non sa dire.",
	},
	["und.muse.w25.fallen.008"] = {
		"passa davanti a una parete di vecchie nicchie dove qualcuno ha scritto nomi in gesso fresco sopra quelli scolpiti e consumati, come a correggere il registro.",
		"si ferma presso una cornice di pietra dove alcune piccole cose sono disposte in fila con cura, un cucchiaio, un ditale, un bottone, ciascuna lasciata lì da qualcuno che ha perso più dell'oggetto.",
	},
	["und.muse.w25.fallen.009"] = {
		"Per i vivi la caduta di Lordaeron è una storia. Per i Reietti è un indirizzo. Quasi tutti saprebbero accompagnarti nella strada dove gli è successo.",
		"Per i Reietti la storia ha degli indirizzi. L'angolo dove cadde un calzolaio, il pozzo dove una guardia si rialzò. Danno indicazioni così.",
	},
	["und.muse.w25.fallen.010"] = {
		"Il Flagello si è preso un regno intero e non è riuscito a tenerselo. Lavoro approssimativo, davvero.",
		"Conquistare un regno, a quanto pare, è facile. Il difficile è tenere in riga i suoi morti.",
		"Il Re dei Lich aveva un regno pieno di servi. Ora ha una città piena di ex servi con la memoria lunga.",
	},
	["und.muse.w25.fallen.011"] = {
		"I Reietti non dicono «quando morii». Dicono «quando cadde la città», come se fosse la stessa cosa. Per quasi tutti lo era.",
		"Ascoltali abbastanza e noti che i Reietti datano tutto dalla caduta. Prima della caduta, dopo la caduta. Quaggiù non esiste altro calendario.",
		"La caduta è il cardine di ogni racconto, in questa città. Un Reietto ti cita una ricetta e aggiunge senza pensarci che era di prima.",
	},
	["und.muse.w25.fallen.012"] = {
		"si sofferma su un tratto di muro annerito tanto tempo fa, la fuliggine sigillata sotto pietre più recenti, e lo guarda a lungo.",
		"nota segni di bruciatura su un vecchio architrave, mezzo nascosti da murature più nuove: il genere di segno che una città si porta dietro dalla settimana peggiore della sua vita.",
	},
	["und.muse.w25.fallen.013"] = {
		"Certi Reietti sono contenti di ricordare poco della caduta. Altri ne cercano ogni briciola. Una guardia mi ha detto che non c'è un modo giusto di portarsela dietro: c'è solo portarla.",
		"Dimenticare è una grazia che alcuni morti hanno ricevuto e altri hanno rifiutato. Li distingui da quello che chiedono agli sconosciuti su Lordaeron.",
	},
	["und.muse.w25.fallen.014"] = {
		"Prima della piaga, nei villaggi, si mormorava di un culto che prometteva la vita eterna, mi ha detto uno scrivano reietto. Non mentivano. Hanno solo tralasciato i dettagli.",
		"Qualcuno predicava la vita eterna nei villaggi di Lordaeron, prima del contagio. I Reietti l'hanno avuta, eccome, e sulle clausole scritte in piccolo hanno parecchio da ridire.",
	},
	["und.muse.w25.fallen.015"] = {
		"Proprio sopra queste volte è caduta una capitale, e io sono qui per la banca. Mi sembra il caso di bisbigliare.",
		"Qui dove sto qualcuno è morto. Probabilmente parecchi qualcuno. Vi spiace se continuo a camminare?",
		"Difficile lamentarsi delle scale quando lassù è caduto un regno intero. Non che mi fermi. Mi lamento solo più piano.",
	},
	["und.muse.w25.fallen.016"] = {
		"I Reietti nominano di rado i loro morti, e mai i vivi che hanno lasciato. Solo una volta un facchino mi ha detto il nome di sua figlia, e poi per un bel pezzo nient'altro.",
		"In questa città i nomi affiorano nei momenti strani: su un registro, a un bancone. Un Reietto ne pronuncia uno, e la parola dopo riguarda sempre i prezzi.",
	},
	["und.muse.w25.fallen.017"] = {
		"osserva un sarto reietto cucire una striscia di stoffa del vecchio regno nella fodera di un cappotto nuovo, dove solo chi lo indossa saprà che c'è.",
		"vede un mercante reietto avvolgere qualcosa in una tabarda sbiadita dei colori del regno e riporla con cura sotto il banco, non in vendita.",
		"si ferma a una bancarella dove una spilla smaltata del regno giace tra i bottoni, a un prezzo più basso dei bottoni, come se il padrone volesse liberarsene.",
	},
	["und.muse.w25.fallen.018"] = {
		"Questa città è ciò che i morti di un regno hanno costruito dopo che il regno gli è stato tolto. Non una tomba: una risposta.",
		"Il regno è caduto, e i suoi morti non sono rimasti a terra. Quaggiù non è più una maledizione. È l'inizio della storia che raccontano.",
	},
	["und.muse.w25.fume.001"] = {
		"Ogni tanto lungo l'anello arriva un odore che con il resto della città non c'entra niente: zucchero bruciato, aceto, e qualcosa di aspro dietro a entrambi. Gli speziali stanno cucinando.",
		"Dalla curva dell'anello arriva un sentore di zucchero strinato e aceto, seguito da qualcosa che un nome non ce l'ha. All'Apothecarium qualcuno ha acceso un bruciatore.",
		"Di tanto in tanto l'aria lungo l'anello diventa insieme dolce e pungente, come un frutteto dato alle fiamme. All'Apothecarium qualcuno è arrivato alla parte interessante.",
	},
	["und.muse.w25.fume.002"] = {
		"scorge una scia di vapore violetto che segue uno speziale lungo l'anello, aggrappata all'orlo della veste come un animaletto che non vuole tornarsene a casa.",
		"guarda uno speziale passare lasciandosi dietro nell'aria un velo lilla, che resta sospeso un istante, valuta la folla e si dissolve.",
		"individua un nastro di vapore arancio che sale dalla borsa di uno speziale di passaggio, tracciando una linea lenta nell'aria dell'anello.",
	},
	["und.muse.w25.fume.003"] = {
		"Mi bruciano gli occhi ogni volta che mi arriva l'aria dalla parte dell'Apothecarium. I Reietti che camminano con me non battono ciglio. Qualche comodità la morte la regala.",
		"Qualunque cosa stiano facendo bollire laggiù, arriva agli occhi prima che al naso. I Reietti attorno a me non fanno una piega. In questo corridoio il brutto momento lo sto passando solo io.",
	},
	["und.muse.w25.fume.004"] = {
		"È una mia impressione, o l'aria comincia a sapere di rame?",
		"Qualcosa sa di fiammifero spento dentro un vaso di sottaceti. Do la colpa agli speziali. La do sempre agli speziali.",
		"Quell'odore ha un colore. Non sapevo che gli odori potessero averne.",
	},
	["und.muse.w25.fume.005"] = {
		"Una guardia mi ha detto che gli speziali ormai sentono a malapena l'odore del loro lavoro, e lo giudicano dal colore e dal suono che fa quando bolle. Questo spiega parecchio, dell'aria.",
		"Gli speziali, dicono le guardie, hanno perso quasi tutto l'olfatto insieme al resto. Ora si regolano su colore e bolle. I visitatori si regolano tirandosi su il bavero.",
		"A quanto pare ogni tanto gli speziali chiedono ai vivi di annusare i loro intrugli, visto che di nasi funzionanti ne hanno pochi. Ho deciso che non è il genere di favore che faccio.",
	},
	["und.muse.w25.fume.006"] = {
		"vede una mercante di stoffe gettare un lenzuolo sulle pezze appena un vapore giallastro e acido arriva dalla parte dell'Apothecarium.",
		"nota un sarto lungo l'anello coprire la stoffa buona con un vecchio lenzuolo al passaggio di un vapore pungente, con un gesto così abituale che non ci pensa nemmeno.",
	},
	["und.muse.w25.fume.007"] = {
		"Sotto il tanfo più acuto del loro lavoro, gli speziali sanno di canfora e chiodi di garofano. Le stesse erbe che i vivi mettevano nei sudari. Vecchie abitudini, o vecchie scorte.",
		"Sotto il morso dei loro intrugli, gli speziali si portano dietro un odore di canfora e garofano, le erbe dei funerali di un tempo. Non capisco se sia per il lavoro o per sé stessi.",
		"Rosmarino, catrame e qualcosa di più aspro: gli speziali passano lasciandosi dietro l'odore di un vecchio funerale mai finito del tutto.",
	},
	["und.muse.w25.fume.008"] = {
		"All'Apothecarium i fumi si dividono per peso: qualcosa di dolciastro all'altezza della testa, qualcosa di amaro che ristagna attorno alle caviglie. Ho imparato a tenere il mento alto.",
		"Qui l'aria è a strati. Ti chini e morde; ti raddrizzi e si limita a tenere il broncio. Gli speziali sono tutti molto alti, o lo sembrano.",
	},
	["und.muse.w25.fume.009"] = {
		"Qualunque cosa stiano preparando là dietro, avrà bisogno di una porta più grande.",
		"Fumi, fumi, e un delizioso retrogusto di altri fumi.",
	},
	["und.muse.w25.fume.010"] = {
		"Un vecchio facchino reietto mi ha detto che certi fumi dell'Apothecarium sanno di carri del grano, come nell'ultima estate del regno. L'ha detto senza tono, e ha tirato dritto.",
		"Una guardia accanto al muro ha arricciato quel che le resta del naso e ha detto che l'aria sapeva di granai, poco prima della fine. Poi è tornata a starsene immobile.",
	},
	["und.muse.w25.fume.011"] = {
		"osserva la fiamma di una lampada a muro farsi verde per un attimo, poi blu, quando ci passa attraverso un filo di vapore dalla parte degli speziali.",
		"vede una lampada nella sua gabbia di ferro accendersi di un colore ramato dove la sfiora un vapore di passaggio, per poi tornare com'era, come se niente fosse.",
	},
	["und.muse.w25.fume.012"] = {
		"Ho comprato una sola fialetta da uno speziale, e ora tutto lo zaino ne ha preso l'odore: pepe e ferro bagnato. Durerà più della fiala.",
		"Una fiala, pagata pochi spiccioli, e il suo odore si è trasferito in ogni piega dello zaino. Pepe, ruggine, e un accenno di qualcosa di fiorito e sbagliato.",
	},
	["und.muse.w25.fume.013"] = {
		"osserva uno speziale spingersi verso il viso un ricciolo di vapore con la mano, verso un naso che quasi non c'è più, rifletterci, e scrivere due parole su un registro.",
		"vede uno speziale sventolare con una mano grigia un filo di vapore da una ciotola, chinarsi, e tracciare su una lavagnetta un piccolo segno soddisfatto.",
	},
	["und.muse.w25.fume.014"] = {
		"I fumi da qualche parte dovranno pur finire. Su per i vecchi pozzi, fino alle rovine, dice una guardia, e forse per questo nel cortile lassù non cresce niente di verde.",
		"Qualcuno ha costruito sfiati per tutto questo vapore, su attraverso la pietra fino alle rovine. Lassù le erbacce crescono gialle, dice la gente, e nessuno pianta niente.",
	},
	["und.muse.w25.fume.015"] = {
		"vede uno sbuffo di vapore bianco uscire da una grata nel pavimento, salire fino al ginocchio e allontanarsi rotolando, mentre i passanti ci camminano in mezzo senza guardare.",
		"nota un pennacchio improvviso di vapore pallido che esce da una bocchetta bassa nel muro, si avvolge attorno a qualche caviglia e svanisce, banale quaggiù come una folata lassù.",
	},
	["und.muse.w25.fume.016"] = {
		"Quell'odore, qualunque cosa sia, mi sta seguendo.",
		"Ho sentito odori migliori in una conceria. E una conceria l'ho annusata davvero.",
		"Sa di qualcuno che ha dato fuoco a una mensola di spezie e poi si è scusato con un secchio di liscivia.",
	},
	["und.muse.w25.fume.017"] = {
		"alza lo sguardo dove i fumi dell'Apothecarium si raccolgono sotto la volta e vi galleggiano, lenti e appena tinti, come inchiostro caduto in acqua ferma.",
		"segue con gli occhi i vapori di una dozzina di banchi fin dove si incontrano sotto l'alta pietra e restano lì insieme, un lento soffitto di molti colori tutto loro.",
	},
	["und.muse.w25.fume.018"] = {
		"Il resto della città ha lo stesso odore da una visita all'altra. L'aria che arriva dall'Apothecarium mai: una volta resina di pino, la volta dopo capelli strinati, poi qualcosa come ferro bagnato su una forgia.",
		"L'Apothecarium è l'unico angolo di Undercity il cui odore continua a cambiare. Ho cominciato a leggerlo come una bacheca: amaro vuol dire lavoro, dolce vuol dire guai.",
	},
	["und.muse.w25.gait.001"] = {
		"Ogni Reietto ha il suo passo. Uno trascina uno stivale, uno cammina rigido dai fianchi, uno ondeggia come se il pavimento fosse il ponte di una nave. Chi arriva lo capisci dal rumore.",
		"Potrei riconoscere una dozzina di Reietti di questa città solo dai passi: uno strascico e un colpetto, un trascinare e una pausa, un trotterellare svelto e sbilenco.",
		"Dietro di me sull'anello: strascico, colpetto, strascico. Lo conosco. È il calzolaio col ginocchio rigido, diretto in banca.",
	},
	["und.muse.w25.gait.002"] = {
		"ha addosso lo sguardo di una guardia sul ponte, che si volta col busto intero perché il collo, ormai, da solo non gira più.",
		"nota che le guardie di ronda prendono le curve larghe e squadrate, come carri, senza mai voltarsi a guardare oltre la spalla.",
		"attira l'attenzione di una guardia ai piedi di una rampa: tutta la figura ruota su un tallone, lenta come una porta dai cardini arrugginiti, per non {g:perderlo|perderla} di vista.",
	},
	["und.muse.w25.gait.003"] = {
		"Un abominio aspetta a un angolo che passi un carretto, paziente come una vacca davanti a un cancello, le braccia incrociate sulla gran pancia cucita.",
		"Ho visto un abominio fermarsi a metà passo per far passare un facchino carico. Cortesia o ordini, non saprei dire.",
		"L'abominio sul ponte ha scavalcato con cura un guanto caduto e ha tirato dritto. Qualcuno gli ha insegnato le buone maniere, o il guanto gli ha fatto paura.",
	},
	["und.muse.w25.gait.004"] = {
		"Attenti all'abominio. No, tranquilli, gira intorno. Gira sempre intorno.",
		"Ecco il bestione che fa il suo giro. Non salutatelo, si confonde.",
	},
	["und.muse.w25.gait.005"] = {
		"guarda una Reietta avvolgere pezze di stoffa su un telaio, giro dopo giro, le braccia che tengono un ritmo che nessuna fatica spezza.",
		"aspetta mentre un facchino reietto posa una cassa pesante, scioglie le spalle per vecchia abitudine e la risolleva senza averne bisogno.",
		"tiene il passo per un tratto con un carrettiere reietto che spinge una carriola carica su per una rampa, con la stessa andatura lenta dal fondo alla cima, come se la salita fosse una diceria.",
	},
	["und.muse.w25.gait.006"] = {
		"Nessun Reietto si appoggia mai a niente: né muri, né banconi, né colonne. Forse appoggiarsi è roba da gambe che protestano.",
		"Non ho mai visto un Reietto sedersi per riposare. Si siedono per parlare, per scrivere, per giocare, mai perché sfiniti.",
	},
	["und.muse.w25.gait.007"] = {
		"Le guardie di ronda passano sotto lo stesso arco allo stesso numero di passi. Ho cominciato a regolare le mie commissioni su di loro, come su un orologio che cammina.",
		"Osserva le guardie abbastanza a lungo e prevedi le ronde passo per passo. Non hanno fretta, non ciondolano: arrivano e basta.",
		"Due guardie si incontrano ogni volta esattamente a metà del ponte, si fanno un cenno e si separano. Li ho contati più volte: non sbagliano mai.",
	},
	["und.muse.w25.gait.008"] = {
		"Il mio ginocchio sinistro ha smesso di piegarsi bene da un pezzo. Ora cammino ondeggiando, e non la sento più come un'andatura zoppa. È solo il mio passo.",
		"In vita correvo ovunque. Ora percorro gli anelli col passo dei Reietti, e arrivo lo stesso.",
	},
	["und.muse.w25.gait.009"] = {
		"si scosta mentre due guardie reiette passano in marcia, gli stivali che battono la pietra perfettamente a tempo, anche se una delle due trascina un piede.",
		"sente una pattuglia prima di vederla: lo strisciare misurato di stivali ferrati, un colpo sempre un po' in ritardo, come se zoppicasse la pietra.",
	},
	["und.muse.w25.gait.010"] = {
		"Ho visto un Reietto minuto camminare accanto a un abominio con una pertica uncinata, guidandolo dietro un angolo come una chiatta. Se sia il mestiere di qualcuno, non saprei.",
		"Un abominio è rimasto fermo a un incrocio finché un Reietto esile col grembiule non gli ha toccato il gomito e indicato la strada. Allora è andato dove gli era stato indicato.",
	},
	["und.muse.w25.gait.011"] = {
		"Prego, dopo di te. Prenditi tutto il tempo che vuoi; mi pare che non ti manchi.",
		"Vai pure avanti. Mi adeguo al tuo passo: sto imparando quello del posto.",
		"No, no, prima tu. Non ho impegni che non possano aspettare.",
	},
	["und.muse.w25.gait.012"] = {
		"Un vecchio Reietto vicino al ponte cammina con due bastoni e tanta volontà. La morte gli ha preso la forza e lasciato l'ostinazione, che è l'ordine giusto.",
		"Due bastoni, la schiena curva e una camminata lentissima fino alla banca e ritorno. Quel Reietto rifarà il tragitto finché non si consumerà prima la pietra.",
		"Ogni pochi passi il vecchio Reietto coi bastoni si ferma, li pianta dritti e riparte. Nessuno gli offre il braccio. Credo che il rispetto sia quello.",
	},
	["und.muse.w25.gait.013"] = {
		"si ritrova dietro un Reietto lento su una passerella stretta, e scopre che non c'è modo di sorpassare, né motivo di provarci.",
		"segue un Reietto strascicato lungo una cornice stretta dell'anello, adeguandosi al passo, finché i due non si muovono come un unico pensiero lento.",
	},
	["und.muse.w25.gait.014"] = {
		"Nessun vivo sta in piedi come un Reietto. Nessun peso spostato da un piede all'altro, nessuna oscillazione. Quando si fermano, si fermano del tutto, come un orologio trattenuto con un dito.",
		"In fila, un Reietto è immobile, senza la minima oscillazione. I vivi dietro di lui si agitano per due.",
		"Quaggiù l'immobilità è un'arte. Un Reietto sa aspettare a un banco così a fondo che l'impiegato si scorda che c'è qualcuno.",
	},
	["und.muse.w25.gait.015"] = {
		"nota che le guardie qui nel Royal Quarter tengono le alabarde a terra tutte con la stessa inclinazione, come se un unico righello avesse misurato ogni asta.",
		"passa davanti alle sentinelle del Royal Quarter, coi mantelli così immobili da sembrare dipinti e gli occhi che si muovono appena quanto basta a contare chi passa.",
	},
	["und.muse.w25.gait.016"] = {
		"Mi hanno detto che i Reietti ballano ancora, ogni tanto, in una stanza sul retro vicino alla locanda. Rigidi, diceva la guardia, ma i passi sono quelli di una volta.",
		"Una guardia mi ha giurato che certi Reietti conservano le vecchie danze di corte e le provano negli angoli tranquilli. Mi piacerebbe vederlo. E anche essere {g:invitato|invitata}.",
	},
	["und.muse.w25.gait.017"] = {
		"Cammini come se avessi un posto dove andare. Rarità, quaggiù.",
		"Che passo svelto. Qualcuno ti aspetta, immagino?",
	},
	["und.muse.w25.gait.018"] = {
		"Piano e costante, come tutti in questa città. Comincio a capirne il senso.",
		"A Undercity nessuno ha fretta, vero? Bene. I miei piedi sono d'accordo.",
	},
	["und.muse.w25.gloom.001"] = {
		"Quaggiù nessuno sa dirti che ora è guardandosi intorno. Lo chiedi, e ti rispondono con quello che stanno facendo, che è la cosa più vicina a una risposta.",
		"Sapere l'ora, in questa città, è impossibile. L'ho chiesto a una guardia; mi ha risposto 'turno', che può essere l'ora o il suo mestiere. Probabilmente tutte e due.",
		"L'unico orologio di queste volte è il lavoro. Quando i facchini si danno il cambio, qualcosa è passato. Cosa, nessuno saprebbe dirtelo.",
	},
	["und.muse.w25.gloom.002"] = {
		"solleva una mano nella luce verde e la guarda prendere il colore del rame vecchio, poi la riabbassa senza commenti.",
		"rigira una moneta nel bagliore di un canale; il volto coniato sopra ha preso il verde delle alghe di stagno.",
	},
	["und.muse.w25.gloom.003"] = {
		"Quaggiù la mia ombra non è mai nera. Viene fuori di un verde scuro e malaticcio, e pende dalla parte sbagliata ogni volta che passo accanto a una lampada.",
		"Tra il verde che sale dal basso e le lampade sui muri, getto due ombre, a volte tre, e nessuna va d'accordo con le altre.",
	},
	["und.muse.w25.gloom.004"] = {
		"In questa luce sembrano tutti malati, e io non faccio eccezione. I Reietti almeno hanno una scusa; io sembro solo uno che deve dei soldi a qualcuno.",
		"Il verde non fa favori a nessuno. Ho intravisto la mia faccia in un piatto lucido e mi è venuto il dubbio che qualcuno mi avesse avvelenato.",
	},
	["und.muse.w25.gloom.005"] = {
		"Qui le lampade non respingono il buio: lo tengono a distanza di braccio. Passa in mezzo a due di loro e lo senti che aspetta.",
		"La luce, in questa città, arriva a pozze, e tra una pozza e l'altra il buio è così fitto che ci si potrebbe appoggiare.",
		"Ogni lampada tiene in piedi un'isoletta. Tra un'isola e l'altra il buio si attraversa come si guada un torrente gelato: in fretta, e senza guardare in basso.",
	},
	["und.muse.w25.gloom.006"] = {
		"Che ore sono? No, non dirmelo. Quaggiù non lo sa nessuno, e tireresti a indovinare.",
		"Sono quaggiù da un'ora o da una settimana. I miei stivali dicono una settimana.",
		"Qualcuno mi avvisi se nel frattempo passa una stagione. Quaggiù nessuno lo farebbe.",
	},
	["und.muse.w25.gloom.007"] = {
		"Con sopra la testa solo pietra, ho smesso di sentire quando arriva la stanchezza e ho cominciato a deciderlo io. Quaggiù ci si riposa con l'orologio che ognuno si porta dentro.",
		"Lassù è la luce a dirti quando fermarti. Quaggiù non te lo dice niente, e mi ritrovo ogni volta con un anello in più nelle gambe.",
	},
	["und.muse.w25.gloom.008"] = {
		"esce da un tratto buio di corridoio nel verde, e per un attimo tutta la sala sembra salire dal fondo di uno stagno.",
		"passa dalla luce delle lampade a quella dei canali e poi indietro, e il colore delle sue mani cambia ogni pochi passi.",
	},
	["und.muse.w25.gloom.009"] = {
		"La luce verde non tremola mai, non cala, non si scalda. Cerco in lei un cambiamento qualsiasi per misurare il tempo, e non me ne concede nessuno.",
		"Una lampada che si consuma, una candela che si accorcia: è tutto l'orologio che questa città possiede. Il verde, sotto, non cambia mai.",
	},
	["und.muse.w25.gloom.010"] = {
		"Lassù magari piove. O magari no. O a Orgrimmar è in corso una festa. Quaggiù nessuno lo saprebbe, e nessuno si prenderebbe la briga di dirlo.",
		"Ho perso del tutto il conto del mondo di sopra. Per quanto ne so, lassù le stagioni sono cambiate due volte e nessuno ha pensato di avvisare le volte.",
	},
	["und.muse.w25.gloom.011"] = {
		"guarda la propria ombra allungarsi e accorciarsi lungo la curva dell'anello man mano che le lampade sfilano, una lunga compagna grigia che non tiene mai il passo.",
		"entra nel buio tra due lampade e aspetta che gli occhi si abituino; non ci riescono mai del tutto.",
	},
	["und.muse.w25.gloom.012"] = {
		"Ho provato poco fa a immaginare una luce bianca qualunque, quella che entra da una finestra, e il verde ci si è messo in mezzo.",
		"Pochi minuti in questo bagliore e non ricordo più bene di che colore dovrebbe essere il mondo.",
		"Il verde è paziente. Restaci dentro abbastanza e ogni altro colore comincia a sembrarti una storia che ti hanno raccontato.",
	},
	["und.muse.w25.gloom.013"] = {
		"È tardi? Mi sembra tardi. Quaggiù sembra sempre tardi.",
		"Nessuno sbadiglia, in questa città. Ecco come capisci che non è mai ora di andare a letto.",
	},
	["und.muse.w25.gloom.014"] = {
		"I Reietti hanno scelto di vivere dove la luce non cambia mai. Credo di capirlo: quando ogni ora è uguale all'altra, nessuna può essere l'ora della propria morte.",
		"Una città dove la luce non gira mai è una città senza anniversari. Forse è una grazia, per chi ha una data da cui preferisce non contare.",
	},
	["und.muse.w25.gloom.015"] = {
		"nota che nel Royal Quarter la luce cambia: meno verde, più un viola freddo, come se anche il bagliore avesse ricevuto l'ordine di vestirsi a modo.",
		"entra nella luce più fredda e fioca del Royal Quarter, dove le lampade bruciano basse e niente ronza.",
	},
	["und.muse.w25.gloom.016"] = {
		"Ho chiesto a un mercante Reietto a che ora chiude la bottega. Lo sguardo che ho ricevuto diceva che la domanda non aveva senso, e forse non l'aveva mai avuto.",
		"Quaggiù le botteghe non chiudono. Ne ho chiesto a un commesso e mi è stato detto, con molta gentilezza, che chiudere è roba per chi ha di meglio da fare altrove.",
	},
	["und.muse.w25.gloom.017"] = {
		"Certi angoli, qui, sono più bui di quanto dovrebbero, con tutte queste lampade. Non li fisso a lungo. Non giurerei che sarebbero loro ad abbassare lo sguardo per primi.",
		"Ci sono macchie di buio, quaggiù, che la luce delle lampade si limita ad aggirare, come l'acqua intorno a un sasso.",
	},
	["und.muse.w25.gloom.018"] = {
		"guarda giù da una passerella nelle profondità, dove il verde si addensa finché sembra meno una luce che un liquido fermo sul fondo di un pozzo.",
		"osserva il bagliore che sale dal basso arrampicarsi su un pilastro, sbiadendo mentre sale, e arrendersi poco prima della cima.",
	},
	["und.muse.w25.gloom.019"] = {
		"I vivi strizzano gli occhi nella nostra luce e la chiamano malsana. I miei occhi ormai sono fatti per lei. Le lampade delle altre città mi sembrano troppo chiassose.",
		"Non mi manca, la luce di lassù, come i vivi pensano che dovrebbe. Mi manca il fatto di desiderarlo.",
	},
	["und.muse.w25.gloom.020"] = {
		"Che luce lusinghiera, quaggiù. Per una rana.",
		"Chiederei più lampade, ma sospetto che la risposta sia no, e sospetto che sia verde.",
	},
	["und.muse.w25.gloom.021"] = {
		"Dovevo fare una commissione sola. Lassù, intanto, potrebbe essere cambiata la stagione.",
		"Da quanto tempo sono sottoterra? Non rispondere. Lo scoprirò quando la luce lassù mi coglierà di sorpresa.",
	},
	["und.muse.w25.haggle.001"] = {
		"Ho offerto quattro monete d'argento. Il volto del mercante non si è mosso, perché non può più, e alla fine ne ho pagate cinque.",
		"Impossibile leggere un venditore i cui lineamenti si sono arresi da un pezzo. Quaggiù tratto alla cieca, e perdo con garbo.",
		"Inutile aspettare che l'altro tradisca un fremito, se quella faccia ha smesso di fremere. Ho pagato il prezzo pieno e l'ho chiamata diplomazia.",
	},
	["und.muse.w25.haggle.002"] = {
		"Tre d'argento per del filo? Spero che il ragno sia stato pagato il giusto.",
		"Questo è il prezzo per i vivi, vero? Lo capisco dal sorriso.",
		"Facciamo a metà? No? Allora facciamo come dice lei, e io fingo di aver vinto.",
	},
	["und.muse.w25.haggle.003"] = {
		"posa una moneta sul banco, poi una seconda accanto, e aspetta; il dito ossuto del mercante rispinge indietro la seconda senza una parola.",
		"allinea un pugno di rame sul legno e osserva un polpastrello grigio rimandarne indietro metà: il prezzo, a quanto pare, non era mai stato in discussione.",
		"conta due volte il prezzo richiesto prima che il mercante lo accetti, gli occhi spenti che seguono ogni moneta fino al legno.",
	},
	["und.muse.w25.haggle.004"] = {
		"I Reietti contrattano a mezza voce, come se un prezzo detto troppo forte potesse svegliare qualcosa. Metà degli affari del Trade Quarter si chiude col tono di una confessione.",
		"Quaggiù nessuno grida un prezzo. Le offerte vanno e vengono in un sussurro roco, due voci chine insieme su un vassoio di bottoni.",
		"Qui gli affari si fanno da vicino, quasi guancia a guancia, le cifre scambiate in un sussurro. A pochi passi di distanza sembrano due persone che si confidano un segreto.",
	},
	["und.muse.w25.haggle.005"] = {
		"Di' a un mercante reietto che ripasserai più tardi, e ti risponderà con un lento cenno del capo. Di più tardi ne ha quanto ne vuole. Quel bluff funziona solo coi vivi.",
		"Il trucco più vecchio, andarsene dal banco, in questa città non vale nulla. Il venditore sarà ancora lì quando ripassi, e il prezzo pure.",
		"Ho fatto finta di andarmene, per far scendere il prezzo. Il mercante ha aspettato e basta, contentissimo, e alla fine ero davanti al banco con l'aria di chi ha fatto una sciocchezza.",
	},
	["und.muse.w25.haggle.006"] = {
		"vede un orco battere il pugno sul banco per chiudere un prezzo; il Reietto dall'altra parte aspetta che le assi smettano di tremare, poi ripete la stessa cifra.",
		"sente un orco abbaiare un'offerta che arriva fino a due archi più in là, e il mercante rispondergli con un sussurro che, chissà come, la spunta.",
		"guarda il più bel ruggito indignato di un orco scontrarsi col paziente silenzio di un Reietto; il silenzio dura di più, e il prezzo resta dov'era.",
	},
	["und.muse.w25.haggle.007"] = {
		"Un troll prova a pagare con conchiglie e un dente intagliato. Il mercante ci pensa sul serio, rigirando il dente sotto la lampada. Su questi banchi non si parla solo la lingua delle monete.",
		"Un Darkspear stende perline e un piccolo amuleto intagliato al posto dell'argento, e il mercante reietto li soppesa uno a uno sul palmo, con vero interesse.",
		"Il mercante ha accettato la perlina intagliata del troll come parte del prezzo, poi l'ha posata su una mensola dietro al banco insieme ad altre simili: un piccolo museo di affari.",
	},
	["und.muse.w25.haggle.008"] = {
		"D'accordo. Il tuo prezzo. Ma racconterò a tutti che hai sorriso.",
		"Affare fatto, e a quel prezzo voglio la ricevuta incisa nella pietra.",
	},
	["und.muse.w25.haggle.009"] = {
		"Il mercante continuava a chiedere un po' di più, e poi ho capito: non per guadagnarci. Per farmi parlare ancora un po'. Quaggiù pochi clienti si fermano a chiacchierare.",
		"Quella trattativa è andata avanti ben oltre il buon senso. Credo che al venditore piacesse soltanto avere qualcuno che ribattesse.",
		"Non c'era alcun bisogno di contrattare; il mercante l'ha tirata in lungo lo stesso, domanda dopo domanda. Credo che quaggiù scarseggi la conversazione, non il denaro.",
	},
	["und.muse.w25.haggle.010"] = {
		"All'asta nessuno contratta. Scrivi una cifra, aspetti, e da qualche parte un estraneo decide se hai fatto una sciocchezza.",
		"I banditori si prendono la merce e la speranza, e ti restituiscono un foglietto. Il mercanteggiare avviene tra sconosciuti che non si incontrano mai.",
	},
	["und.muse.w25.haggle.011"] = {
		"sosta accanto a due Reietti che contrattano su un solo bottone d'ottone con la serietà di un trattato; nessuno dei due ha fretta di vincere.",
		"indugia presso un banco dove due Reietti mercanteggiano su un unico bottone, con calma e scrupolo, come fosse l'ultimo di Lordaeron.",
		"resta presso un banco dove due Reietti mercanteggiano da così tanto su un solo bottone che si è radunato un piccolo pubblico, che in silenzio parteggia.",
	},
	["und.muse.w25.haggle.012"] = {
		"Non tutto si paga in monete. Ho visto un soldato della Deathguard scambiare un fascio di candele con una promessa, e tutti e due sembravano convinti di averci guadagnato.",
		"Un Deathguard ha appena pagato una cinghia nuova con un racconto invece che con l'argento. Il conciatore l'ha ascoltato fino in fondo, poi ha annuito: prezzo giusto.",
	},
	["und.muse.w25.haggle.013"] = {
		"Ne prendo due, se togli quel rame che tanto avresti dimenticato.",
		"Arrotonda per difetto e non nominerò mai più l'odore, giuro.",
		"Questo è il prezzo, o il prezzo prima che io cominci a lamentarmi?",
	},
	["und.muse.w25.haggle.014"] = {
		"Il resto me l'hanno dato in monete col volto di un re, consumate quasi lisce. Denaro di Lordaeron, che passa ancora di mano in mano nelle cantine di Lordaeron.",
		"Nel resto c'è una moneta d'argento che mostra ancora una testa coronata, quasi cancellata dall'uso. Quaggiù nessuno chiede di chi sia. Le monete sopravvivono ai regni che le hanno battute.",
		"Parte dell'argento di questa città porta ancora la vecchia testa coronata di Lordaeron. Si spende come qualunque altro, ma la gente lo guarda un attimo di più.",
	},
	["und.muse.w25.haggle.015"] = {
		"Una tauren ha chiesto il prezzo di una lanterna, l'ha sentito ed è rimasta immobile per un bel pezzo. Credo stesse contando quante pelli le sarebbero servite.",
		"Il tauren al banco accanto contratta come la gente delle pianure: lentamente, con lunghi silenzi. Il mercante reietto, per una volta, ha trovato qualcuno paziente quanto lui.",
		"Un tauren e un mercante reietto sono in silenzio davanti al banco da un bel po'. Non capisco se stiano contrattando o se si godano semplicemente la pazienza l'uno dell'altro.",
	},
	["und.muse.w25.haggle.016"] = {
		"nota una lite su una pezza di stoffa risolta da una guardia di passaggio, che esamina la trama, dice una cifra e se ne va prima che qualcuno possa obiettare.",
		"vede finire una disputa sul prezzo di un tessuto appena una guardia vi si ferma accanto; la guardia pronuncia un solo numero, e i due mercanti lo accettano come una sentenza.",
	},
	["und.muse.w25.haggle.017"] = {
		"Contratto ancora, per abitudine. Non ho bocche da sfamare né molto da mettere da parte, ma un prezzo giusto è una piccola prova che sono ancora qualcuno, con le sue idee.",
		"Mercanteggiare è una delle poche cose che la morte non mi ha tolto. Discuto per un rame e per un momento mi ritrovo per intero.",
		"Una bella discussione sul prezzo del filo è una delle cose più calde che mi restino. La faccio durare.",
	},
	["und.muse.w25.haggle.018"] = {
		"Ho visto prezzi migliori a Orgrimmar. E anche modi peggiori. Diciamo che siamo pari.",
		"Tratti duro, per chi ha tutto il tempo del mondo.",
		"Questa è una rapina. Educata, silenziosa e molto ben illuminata.",
	},
	["und.muse.w25.haggle.019"] = {
		"Qui il credito si concede volentieri, mi dicono, e per il motivo più strano: i mercanti sanno che il debitore resterà nei paraggi per moltissimo tempo.",
		"Un venditore ha lasciato che un Reietto prendesse una lanterna a credito con un solo cenno. In questa città un debito può aspettare; nessuno se ne va, e il debitore meno di tutti.",
	},
	["und.muse.w25.haggle.020"] = {
		"Un mercante reietto mi ha detto che i vivi sono i clienti migliori: vogliono sempre qualcosa, e la vogliono sempre presto. I morti, per lo più, vogliono essere lasciati in pace.",
		"I mercanti sembrano rianimarsi, per quanto possono, quando arriva un cliente vivo. L'impazienza fa bene agli affari, e la portano solo i vivi.",
	},
	["und.muse.w25.hush.001"] = {
		"Qui nessuno nomina la Dama Oscura per caso. Quando il suo nome viene fuori, viene fuori di proposito, e la voce di chi parla scende di mezzo tono.",
		"Si capisce quando qualcuno, qui, parla di Sylvanas senza sentire il nome. Le spalle cambiano prima della voce.",
		"Nessuno, qui, dice 'la regina' ad alta voce. Lo dicono come si posa una cosa pesante in una stanza silenziosa.",
	},
	["und.muse.w25.hush.002"] = {
		"La regina di questa città è da qualche parte sotto di me, o davanti, dietro più muri di quanti ne possa contare. Non l'ho mai vista. Eppure in certi tratti dell'anello mi ritrovo a raddrizzare la schiena.",
		"Strano, come una sovrana che non vedrai mai si possa sentire in un corridoio. Le guardie stanno come se qualcuno le guardasse. Forse è così.",
	},
	["und.muse.w25.hush.003"] = {
		"nota come i discorsi lungo l'anello si diradano man mano che la curva piega verso il Royal Quarter: non si fermano, diventano solo prudenti.",
		"sente le conversazioni spegnersi per gradi via via che la strada si avvicina al cuore della città, come se ogni voce sapesse di chi sono le stanze più avanti.",
	},
	["und.muse.w25.hush.004"] = {
		"Quaggiù niente si muove se qualcuno non lo muove. Nessuna corrente solleva una pagina, nessuno spiffero gira uno stendardo. Una piuma caduta resterebbe dov'è per anni.",
		"Gli stendardi di questa città pendono dritti dalle aste, e così restano. Ne ho guardato uno per un po', aspettando che si muovesse. Aveva tutto il tempo del mondo, e non si è mosso.",
	},
	["und.muse.w25.hush.005"] = {
		"La polvere, in questa città, si posa e nessuno la solleva più. Sui cornicioni alti sta come feltro grigio, morbida e intatta, più vecchia di qualsiasi rancore.",
		"Guarda un qualsiasi cornicione fuori dalla portata del braccio: la polvere è spessa come stoffa. Niente l'ha toccata da quando il regno è caduto. Forse niente la toccherà mai.",
	},
	["und.muse.w25.hush.006"] = {
		"sta nel silenzio del Royal Quarter, dove persino l'armatura delle guardie sembra essersi accordata per non scricchiolare, con la sensazione di uno sguardo che non viene da nessuna parte precisa.",
		"indugia un momento nel Royal Quarter; oltre le guardie e le porte, la regina di questa città medita in silenzio, e tutto il luogo sembra tendere l'orecchio verso di lei.",
	},
	["und.muse.w25.hush.007"] = {
		"Il silenzio quaggiù non è vuoto. È il silenzio di una stanza dove, tanto tempo fa, è stata detta una cosa seria, e da allora nessuno ha più parlato.",
		"Quasi ovunque il silenzio è un'assenza. Qui sembra una decisione, presa insieme e mantenuta.",
		"Non è il silenzio di un posto vuoto. È il silenzio di un posto pieno, dove tutti si sono messi d'accordo su qualcosa.",
	},
	["und.muse.w25.hush.008"] = {
		"Sss. Nessun motivo. È solo il genere di posto dove viene da abbassare la voce.",
		"Che silenzio, eh? Non pace. Solo silenzio.",
		"Senti? Niente. Un'intera città di niente.",
	},
	["und.muse.w25.hush.009"] = {
		"si accorge di aver cominciato a camminare più piano senza averlo deciso, tallone e punta, come si fa nella stanza di un malato.",
		"si sorprende a posare lo zaino con una cura esagerata, per non fare rumore in tutta quella quiete.",
	},
	["und.muse.w25.hush.010"] = {
		"Un Reietto se ne sta nella stessa nicchia da così tanto che ho cominciato a usarlo come punto di riferimento. A sinistra dopo il tipo immobile, poi giù per la rampa.",
		"Nelle altre città le indicazioni si danno con le botteghe. Quaggiù si danno con chi sta fermo e dove: oltre la guardia immobile, a destra dopo quello silenzioso col cappello.",
	},
	["und.muse.w25.hush.011"] = {
		"Una guardia mi ha detto, senza che glielo chiedessi, che la Dama Oscura sente tutto quello che si dice in questa città. Non sembrava una vanteria. Sembrava un avvertimento gentile.",
		"I Reietti dicono che la loro regina non dorme mai, e che da qualche parte nel Royal Quarter ascolta sempre. Non so se lo intendano come conforto o come monito. Credo non lo sappiano nemmeno loro.",
	},
	["und.muse.w25.hush.012"] = {
		"La voce della Regina Banshee, si dice, può fermare un cuore. Quaggiù nessuno canta molto, né grida. Mi chiedo se sia prudenza o rispetto per una voce che potrebbe farlo.",
		"Si dice che il lamento di una banshee sia stato l'ultimo suono udito da molti del Flagello. Nella sua città i morti tengono la voce bassa, e non credo sia solo buona educazione.",
	},
	["und.muse.w25.hush.013"] = {
		"passa accanto a un tavolo dove una partita a carte è stata lasciata a metà, le carte intatte sotto un velo di polvere, come se i giocatori fossero usciti e non avessero mai avuto bisogno di tornare.",
		"nota una scopa appoggiata in un angolo esattamente dove qualcuno l'ha lasciata, le setole piegate dalla stessa parte da così tanto che ormai hanno preso la forma.",
	},
	["und.muse.w25.hush.014"] = {
		"Quaggiù c'è abbastanza silenzio da sentire i propri vestiti: lo scricchiolio di una cinghia, il fruscio di una manica contro la cintura. Lassù non ci farei mai caso.",
		"In questa quiete ogni fibbia che porto ha una voce. Non sapevo che la mia roba fosse così chiacchierona.",
	},
	["und.muse.w25.hush.015"] = {
		"È da così tanto che cerco di camminare in silenzio che anche le mie ginocchia hanno cominciato a tenere segreti.",
		"Se qualcuno mi cerca, sono laggiù, a fare silenzio come tutti. È più difficile di quanto sembri.",
	},
	["und.muse.w25.hush.016"] = {
		"Alleati, li chiama l'Orda. Camminando nel silenzio della loro regina, tengo comunque in ordine i pensieri, come un ospite che sospetta che il padrone di casa legga le lettere.",
		"La città di un alleato, e la regina di un alleato da qualche parte nel suo cuore. Non l'ho mai vista, eppure bado alle buone maniere come se fosse al mio fianco.",
	},
	["und.muse.w25.hush.017"] = {
		"Nelle altre città la gente chiama un amico dall'altra parte della strada. Qui si attraversa e si parla piano, faccia a faccia. Il silenzio costa qualche passo, e lo pagano ogni volta.",
		"Chiamare qualcuno a voce alta, in questa città, non usa. Se vuoi dire una parola a qualcuno, vai da lui e gliela dici da vicino. Così ogni conversazione sembra una confidenza.",
	},
	["und.muse.w25.hush.018"] = {
		"resta immobile un momento in un tratto di corridoio vuoto e non sente niente, nemmeno la città, e scopre che il silenzio ha un peso, come una mano sulla spalla.",
		"si ferma dove l'anello curva lontano dalle orecchie di tutti, e la quiete si posa così completa che la pietra stessa sembra aspettare qualcosa.",
	},
	["und.muse.w25.hush.019"] = {
		"La Dama Oscura non l'ho mai vista da vicino, e non credo che succederà. Non importa. Quaggiù la sua volontà è il pavimento sotto i miei piedi: non lo guardo, ci sto sopra.",
		"La nostra regina tiene le distanze, e mi va bene così. Un sovrano a portata di mano è un sovrano che si impiccia. La nostra regge la città e basta, da qualche parte dove non si vede.",
	},
	["und.muse.w25.hush.020"] = {
		"Basta fermarsi abbastanza a lungo e la città sembra fermarsi anche lei, come se aspettasse che io finissi per poter ascoltare come si deve.",
		"Ogni tanto tutto l'anello tace di colpo, per nessun motivo che si sappia dire, e poi il mormorio riprende come se niente fosse.",
	},
	["und.muse.w25.jaw.001"] = {
		"Mascelle tenute chiuse da una striscia di lino annodata sulla testa, come chi ha mal di denti. I Reietti che la portano parlano lo stesso, aggirando il nodo.",
		"Metà delle mascelle di questa città sta su grazie a qualcosa: un cordino, una fibbia, un fil di ferro sotto il mento. La conversazione va avanti lo stesso, un po' smorzata.",
		"Fascia di lino sotto il mento o no, quel Reietto parla svelto come chiunque; solo che ogni parola esce rimboccata, come una lettera nella busta.",
	},
	["und.muse.w25.jaw.002"] = {
		"sorprende una guardia reietta a sbadigliare per pura abitudine, la mascella che scende molto più di quanto farebbe quella di un vivo, poi si richiude con uno scatto.",
		"sente la mascella di un impiegato reietto chiudersi con uno schiocco su uno sbadiglio di cui nessuno ha più bisogno, tanto forte da far sobbalzare il cliente dopo.",
	},
	["und.muse.w25.jaw.003"] = {
		"I Reietti raccontano barzellette senza sorridere, e capisci che era una battuta solo quando chi la dice aspetta. L'attesa è la battuta.",
		"Qui l'umorismo è così secco che ci accenderesti un fiammifero. Un gioielliere reietto mi ha detto che gli anelli non passano mai di moda, le dita sì.",
		"Lo spirito dei Reietti arriva in ritardo e se ne va zitto. Ridi mentre vai in banca, tre archi dopo la battuta.",
	},
	["und.muse.w25.jaw.004"] = {
		"Era una battuta? Dammi un attimo, la tua faccia non aiuta.",
		"Con voi non capisco mai quando scherzate. E il bello, sospetto, è proprio quello.",
		"Ah! Ci ho messo un po'. Potevi avvisarmi con un sopracciglio.",
	},
	["und.muse.w25.jaw.005"] = {
		"Vicino alla banca c'è qualcuno senza più la mandibola, solo una maschera di cuoio fine dal naso in giù. Scrive su una lavagnetta quando serve, e annuisce quando no.",
		"Un Reietto lungo il canale parla solo col gesso: niente più mascella per farlo, ma una calligrafia elegantissima sulla lavagnetta.",
		"La lavagnetta pende da un cordino al collo, e il gesso è sempre appuntito. Quel che la maschera nasconde, la calligrafia lo restituisce.",
	},
	["und.muse.w25.jaw.006"] = {
		"incrocia lo sguardo di un Reietto oltre una bancarella; la luce nelle orbite si stringe, come a soppesare, poi si addolcisce in quello che potrebbe essere un benvenuto.",
		"sente su di sé a lungo due punte di luce gialla sotto un cappuccio, poi il cappuccio si china una volta, con garbo.",
	},
	["und.muse.w25.jaw.007"] = {
		"Senza labbra, il sorriso di un Reietto è sempre e solo denti. Così sorridono con gli occhi, con le mani, con un piegare della testa. Ci vuole un po' per imparare il dialetto.",
		"Le loro facce ormai fanno poco, e i Reietti parlano con le spalle. In questa città un'alzata di spalle dice più di un discorso.",
		"Sto imparando la grammatica delle facce dei Reietti: un cenno di lato per il sì, l'immobilità per il no, e un lento abbassare di palpebre per 'stai pagando troppo'.",
	},
	["und.muse.w25.jaw.008"] = {
		"Scusa, non riesco a leggerti in faccia. È un sì? Sembra un sì.",
		"Dimmelo chiaro, per favore. La tua faccia non mi dà molti indizi.",
	},
	["und.muse.w25.jaw.009"] = {
		"Alla locanda, una Reietta si è fatta mettere un dente d'argento dove ne mancava uno, e ci picchietta sopra con l'unghia quando pensa.",
		"Un dente d'argento luccica nel ghigno di un Reietto vicino alla banca. Vanità, o l'ultimo resto di una fortuna, tenuto dove un ladro dovrebbe chiedere permesso.",
	},
	["und.muse.w25.jaw.010"] = {
		"Quando una lampada si spegne, i Reietti intorno non spariscono nel buio. Gli occhi restano accesi, una piccola corona di braci dove c'era la folla.",
		"Si è spenta una lampada vicino al ponte e per un attimo ho visto solo occhi, a coppie, sospesi nel buio all'altezza di una persona.",
		"Spegni tutte le lampade di Undercity e potresti contarne gli abitanti lo stesso. Ognuno si porta dietro due piccole luci sue.",
	},
	["und.muse.w25.jaw.011"] = {
		"Elegante, eh. Quel cordino nuovo alla mascella ti dona.",
		"Bella fibbia, quella sul sottogola. Molto distinta.",
		"È nuova quella fascia sotto il mento? Blu scuro. Scelta audace. Mi piace.",
	},
	["und.muse.w25.jaw.012"] = {
		"Lungo il canale un Reietto leggeva ad alta voce a un altro, piano, la mascella che lavorava su ogni parola. Chi ascoltava non ha mai messo fretta a chi leggeva.",
		"Due Reietti con un libro tra loro, uno legge e l'altro ascolta, e la mascella di chi legge schiocca a ogni fine riga. Nessuno dei due ci bada.",
	},
	["und.muse.w25.jaw.013"] = {
		"Ho legato la mascella con un cordino nuovo e adesso sta meglio. Piccola consolazione, una mascella che resta dove la metti.",
		"La mia mascella cigola sulle consonanti dure. Ho cominciato a scegliere parole più morbide, e la cosa, chi l'avrebbe detto, mi ha insegnato la cortesia.",
		"La cerniera della mia mascella scatta su ogni 'c' dura. Sto pensando a un vocabolario senza cavalli né castelli.",
	},
	["und.muse.w25.jaw.014"] = {
		"Ogni Reietto che incontro ha una faccia che ne ha passate tante. È stranamente riposante: quaggiù nessuno ti giudica se hai l'aria stanca.",
		"In una città di facce così, nessuno ti fa notare un taglio di capelli venuto male.",
	},
	["und.muse.w25.jaw.015"] = {
		"Qui nel Trade Quarter i banditori hanno le mascelle meglio tenute della città: non si gridano offerte per ore con una mascella allentata.",
		"I banditori qui nel Trade Quarter tengono la mascella ben legata col fil di ferro. Una parola biascicata al momento sbagliato può costare una fortuna.",
	},
	["und.muse.w25.jaw.016"] = {
		"La risata di un Reietto è una cosa strana: uno sbuffo secco, con le spalle che fanno quasi tutto. Ho imparato a sentirla volentieri.",
		"Quando un Reietto ride sembra qualcuno che sbatte un sacco impolverato. Dopo un po', ti contagia.",
		"La risata è appena un suono, un colpetto di tosse divertita. Ma gli occhi si accendono, ed è quello che devi guardare.",
	},
	["und.muse.w25.jaw.017"] = {
		"vede un mercante reietto masticare il vuoto mentre fa i conti, la mascella che macina lenta, come i vivi rosicchiano una penna.",
		"guarda uno scrivano reietto muovere la bocca vuota per concentrarsi, vecchia abitudine di quando forse ci teneva il cannello di una pipa.",
	},
	["und.muse.w25.jaw.018"] = {
		"assiste mentre un mercante reietto alza una tazza in un brindisi con un vicino, la sfiora coi denti e la posa intatta: il gesto è completo così.",
		"vede due Reietti far tintinnare le tazze senza bere nulla e rimetterle sullo scaffale piene com'erano, il brindisi rispettato lo stesso.",
	},
	["und.muse.w25.keepsake.001"] = {
		"Anelli su dita ossute, fedi nuziali quasi tutti, larghi e fermati con un giro di fil di ferro. Quaggiù nessuno se li toglie.",
		"Tanti Reietti portano ancora la fede. Le dita si sono assottigliate e l'anello scivola, così lo legano col filo. Qualunque cosa volesse dire la promessa, l'anello l'hanno tenuto.",
		"Una semplice fede d'oro legata col filo a un dito che è quasi solo nocca. Il matrimonio è finito, a ogni conto. L'anello non lo sa.",
	},
	["und.muse.w25.keepsake.002"] = {
		"passa accanto a un Reietto con un camiciotto da contadino, un rametto di lavanda ancora appuntato sul petto, ridotto a polvere e stelo.",
		"nota che una guardia reietta porta, sotto la maglia scura della città, il colletto di una camicia di pizzo fine, di chissà quale altra vita.",
	},
	["und.muse.w25.keepsake.003"] = {
		"Quasi tutti i Reietti hanno tenuto il loro nome. Uno che ho conosciuto ne aveva uno lungo, in tre parti, con un 'il giovane' in fondo, e l'ha recitato tutto senza fretta.",
		"Alcuni Reietti al risveglio si sono scelti un nome nuovo; i più hanno tenuto il vecchio. Chiedi, e capirai quale dal tempo che lasciano passare prima di rispondere.",
		"Un impiegato reietto ha scritto il mio nome nel registro e poi, senza che glielo chiedessi, il suo accanto, con grande cura. Come se dovesse restare scritto da qualche parte anche quello.",
	},
	["und.muse.w25.keepsake.004"] = {
		"Davanti a una tazza, alla locanda, un Reietto soffia sul tè prima di bere, anche se non scotta e non esce niente a raffreddarlo. L'abitudine si ricorda da sola.",
		"Ho visto un Reietto tastarsi la manica in cerca del fazzoletto, trovarlo e rimetterlo via senza usarlo, come se tutto stesse nel controllare.",
		"Quaggiù le piccole abitudini sopravvivono a tutto: un Reietto che si pulisce ancora gli stivali prima di entrare in un'alcova vuota, come se a qualcuno importasse del pavimento.",
	},
	["und.muse.w25.keepsake.005"] = {
		"scorge un Reietto davanti a uno specchio incrinato su una bancarella, intento a sistemarsi il colletto e a inclinare il cappello con la cura di un damerino vivo e vegeto.",
		"intravede una Reietta che si ferma un nastro sbiadito in quel che resta dei capelli, lo controlla al tatto e lo risistema per sicurezza.",
	},
	["und.muse.w25.keepsake.006"] = {
		"Un medaglione pende al collo di un Reietto, ben chiuso. Non so di chi sia il volto dentro, e sospetto che chi lo porta abbia smesso di aprirlo da tempo.",
		"Medaglioni, chiavi di case bruciate, un fischietto di latta da bambino appeso a un cordino: i Reietti portano il passato al collo e ne parlano di rado.",
		"Al collo di quel mercante pende una chiave di casa legata a uno spago. La porta che apriva è cenere, da qualche parte a Lordaeron. La chiave è tenuta oliata.",
	},
	["und.muse.w25.keepsake.007"] = {
		"Bell'anello. Lavoro dell'antica Lordaeron, vero? Scusa, non dovrei chiedere.",
		"Bella spilla. Ce l'hai da molto? Ah. Da prima. Certo.",
	},
	["und.muse.w25.keepsake.008"] = {
		"Un calzolaio reietto batte ancora ogni stivale finito due volte sul banco prima di consegnarlo. Gliel'avrà insegnato qualche maestro, in una bottega che non esiste più.",
		"I vecchi mestieri viaggiano nelle mani dei Reietti: il modo in cui un ex marinaio fa ogni nodo, in cui un vecchio scrivano asciuga la pagina due volte. La morte non ne ha sciolto nessuno.",
		"Guarda un Reietto piegare una camicia e indovini cos'era. Quello piega come un drappiere; quest'altro come un soldato che fa lo zaino.",
	},
	["und.muse.w25.keepsake.009"] = {
		"Tengo in tasca un bottone di un cappotto che non ricordo di aver avuto. Lo strofino quando penso. È mio: è tutto quello che ne so.",
		"Con me è arrivato un cucchiaio di latta storto, da dove non so. Lo porto come altri portano un amuleto.",
	},
	["und.muse.w25.keepsake.010"] = {
		"Alcuni Reietti ricordano la data della propria morte, mi ha detto una guardia, altri quella del risveglio. Pochissimi ricordano quella della nascita.",
		"Due anniversari, quaggiù, mi ha detto un Reietto: la morte e il risveglio. Solo il secondo vale un brindisi.",
	},
	["und.muse.w25.keepsake.011"] = {
		"rallenta quando un Reietto si arresta davanti a un vassoio di anelli da poco, ne prende uno, lo gira verso la lampada e lo rimette giù con delicatezza, come se l'avesse riconosciuto.",
		"indugia a una bancarella dove un Reietto sfoglia un mazzo di vecchie lettere senza leggerne nessuna, sfiorando soltanto le firme.",
		"si fa da parte per un Reietto che ha appena comprato una tazza sbeccata dipinta a fiori azzurri, pagata senza contrattare, e se la porta via con tutte e due le mani.",
	},
	["und.muse.w25.keepsake.012"] = {
		"Quaggiù cammina tutto il guardaroba del vecchio regno: il grembiule di un mugnaio, le maniche di un cortigiano, stivali da soldato sotto una veste da studioso. Si vestono per la città che hanno perso.",
		"Metà dei vestiti di questa città furono cuciti per spalle vive. Ora cadono larghi, e i Reietti li stringono con pieghe e spilli piuttosto che rinunciarvi.",
		"Quella tunica porta il ricamo di qualche gilda della vecchia Lordaeron, sbiadito quasi del tutto. Chi la indossa non ha mai scucito lo stemma.",
	},
	["und.muse.w25.keepsake.013"] = {
		"Bel cappello, davvero. Non ne fanno più così. A dire il vero, non fanno più niente così.",
		"Quel cappotto è più vecchio della città, ci scommetto, e porta meglio gli anni.",
	},
	["und.muse.w25.keepsake.014"] = {
		"Sono gli alleati più strani dell'Orda, e mi accorgo che mi piacciono per le piccole cose: gli anelli vecchi, i cappotti curati, i nomi che hanno tenuto.",
		"Alleati dell'Orda, questi. Cupi, sì, e fieri. Ma ognuno ha tenuto qualcosa di ciò che era, e viene voglia di sapere cosa.",
	},
	["und.muse.w25.keepsake.015"] = {
		"Un vecchio mago reietto, qui nel Magic Quarter, porta ancora gli occhiali appesi a una catenella, anche se gli occhi dietro le lenti brillano troppo per averne bisogno.",
		"Tra le pagine di un libro molto cupo, uno stregone reietto qui nel Magic Quarter tiene un fiore pressato. Non ho chiesto. Ho notato.",
	},
	["und.muse.w25.keepsake.016"] = {
		"Apparecchia ancora per due, mi ha raccontato una Reietta. Non ha detto per chi, e io non l'ho chiesto.",
		"Un Reietto tiene un secondo sgabello accanto alla bancarella, sempre vuoto, sempre spolverato. I vicini ci girano intorno senza una parola.",
		"Due tazze sullo scaffale dietro quel banco, sempre due, anche se il mercante non beve da nessuna. Ho smesso di chiedermelo e ho cominciato a salutarle entrambe.",
	},
	["und.muse.w25.keepsake.017"] = {
		"guarda una guardia reietta infilare una lettera piegata piccola nel polsino del guanto d'arme, e dare un colpetto al polsino prima di riprendere la ronda.",
		"vede un facchino reietto fermarsi a raccogliere un rame caduto, pulirlo sulla manica e intascarlo con la cura di chi mette da parte per qualcosa.",
	},
	["und.muse.w25.keepsake.018"] = {
		"Quaggiù tutti portano addosso qualcosa di prima. Non chiedo più, mi limito a notare.",
		"Anelli, medaglioni, vecchi cappotti. Questa città è un baule di cimeli dove i cimeli camminano e tengono bottega.",
	},
	["und.muse.w25.lodging.001"] = {
		"scosta una sedia alla locanda; quella si lamenta con un lungo cigolio, e due Reietti al tavolo accanto annuiscono come se ne riconoscessero la voce.",
		"si siede su uno sgabello della locanda, e il legno emette un gemito così umano che l'avventore accanto si volta a guardare, comprensivo.",
	},
	["und.muse.w25.lodging.002"] = {
		"Alla locanda c'è un registro degli ospiti. La calligrafia cambia ogni poche righe: una mano accurata dei Reietti, lo scarabocchio pesante di un orco, il segno di un tauren, e poi la mia, più piccola di quanto volessi.",
		"Ho firmato il libro della locanda sotto un nome scritto da una mano tremante, per l'età o per altro. La mia, accanto, sembra giovanissima.",
	},
	["und.muse.w25.lodging.003"] = {
		"Un tavolo vicino al muro, per favore. Quello che non gocciola.",
		"Va bene qualunque angolo tranquillo. Cioè qualunque angolo, immagino.",
		"Vicino al muro, per favore. Mi piace avere qualcosa di solido alle spalle, anche qui.",
	},
	["und.muse.w25.lodging.004"] = {
		"La locanda è la stanza più rumorosa della città, e rumorosa non è. Due orchi che litigano sui dadi, un troll che canticchia, un Reietto che spiega le regole a entrambi. Quaggiù passa per una sommossa.",
		"Se c'è rumore da qualche parte a Undercity, è alla locanda: un bussolotto di dadi, un boccale caduto, un orco che ha scordato dov'è. Le volte lo assorbono come una spugna.",
	},
	["und.muse.w25.lodging.005"] = {
		"La stanza della locanda ha quattro muri, e nessuno dà su qualcosa. Continuo a voltarmi verso quello che dovrebbe avere una vista.",
		"Una stanza senza vista su niente, il che quaggiù vuol dire una stanza come tutte. Appoggio lo zaino dove ci sarebbe un davanzale, per abitudine.",
	},
	["und.muse.w25.lodging.006"] = {
		"Una chiave della stanza, pesante quanto basta per aprire una cripta. Immagino che un tempo lo facesse.",
		"Mi hanno dato una chiave grande come la mia mano. Quaggiù anche le serrature sono fatte per l'eternità.",
		"Una chiave così pesante dovrebbe avere un facchino in dotazione.",
	},
	["und.muse.w25.lodging.007"] = {
		"mette gli stivali accanto al braciere della locanda, dove un Reietto non ha messo niente eppure siede vicino lo stesso, per guardare la fiamma.",
		"siede vicino al braciere della locanda con gli ospiti vivi, mentre un Reietto al bordo del cerchio tende le mani grigie verso un calore che ormai significa poco.",
	},
	["und.muse.w25.lodging.008"] = {
		"Ho lasciato una moneta sul tavolo per chi lo sparecchia. Me l'hanno resa alla porta con un piccolo inchino, come se l'avessi persa. Forse è l'usanza. Forse l'avevo persa davvero.",
		"La mancia qui non usa, sembra. Chi serviva ha guardato la mia moneta come si guarda un fiore regalato in una cripta: con gentilezza, e senza idea di dove metterlo.",
	},
	["und.muse.w25.lodging.009"] = {
		"Ci vediamo alla locanda. È l'unico posto quaggiù con sedie che si aspettano che tu resti.",
		"Alla locanda, direi. Hanno le uniche sedie della città che sembrano contente di vedere qualcuno.",
		"Locanda. Subito. I miei piedi hanno un appuntamento con una panca.",
	},
	["und.muse.w25.lodging.010"] = {
		"Tra la banca e il chiasso, proprio qui nel Trade Quarter, sta la locanda. È il posto dove conti le monete dopo la banca e prima di cambiare idea.",
		"Nel Trade Quarter la locanda è il posto dove gli affari vanno a riposare. Metà degli avventori ripassa i registri, l'altra metà fa finta di non leggerli.",
	},
	["und.muse.w25.lodging.011"] = {
		"spiega una coperta piegata della locanda e la trova inamidata, rigida, con un vago odore d'erbe: piegata da qualcuno con tutta la pazienza del mondo.",
		"passa una mano sulle lenzuola della locanda, stirate e squadrate agli angoli con una cura che nessuna cameriera viva avrebbe il tempo di metterci.",
	},
	["und.muse.w25.lodging.012"] = {
		"Un Reietto alla locanda mi ha chiesto che sapore ha la birra, di questi tempi. Ho provato a dirlo, e ho capito di non averci mai pensato.",
		"Al tavolo accanto qualcuno voleva sapere se il pane ha ancora l'odore di una volta. Ho detto di sì, più o meno. Pareva la risposta giusta.",
	},
	["und.muse.w25.lodging.013"] = {
		"Un po' fresca, per essere una locanda. D'altra parte non ne ho mai vista una con tanti ospiti silenziosi.",
		"Bella locanda. Niente bardo, niente risse, e il pavimento resta dove l'hanno messo.",
		"Non conosco locanda più silenziosa. La consiglierei a chiunque ne abbia abbastanza dei bardi.",
	},
	["und.muse.w25.lodging.014"] = {
		"I boccali della locanda sono di peltro vecchio, ammaccati e rattoppati, e uno ha uno stemma mezzo consumato. Qualcuno li ha portati giù dalla città di sopra, immagino, prima che ce ne fosse una di sotto.",
		"La mia tazza alla locanda è più vecchia della locanda. Intorno al fondo c'è un giro di lettere minuscole, il nome di un artigiano di un regno che non ha più artigiani.",
	},
	["und.muse.w25.lodging.015"] = {
		"si sposta sulla panca della locanda per far posto a un tauren, che ci si piega sopra con gran cura e fa comunque sobbalzare tutte le tazze sul tavolo.",
		"guarda un tauren provare tre sedie della locanda una dopo l'altra, per poi sedersi per terra contro il muro, con l'aria di chi avrebbe dovuto cominciare da lì.",
	},
	["und.muse.w25.lodging.016"] = {
		"Travi basse, porte strette, sedie fatte per gente più piccola. Passo metà delle visite qui a testa bassa, come un vecchio giunco. I Reietti sono gentili, a modo loro: fanno finta di non vedere.",
		"La Madre Terra è molto lontana, sopra tutta questa pietra. Le parlo lo stesso, piano, al tavolo della locanda. Mi ha sentito in posti più strani.",
	},
	["und.muse.w25.lodging.017"] = {
		"Birra fresca, pietra fresca, compagnia silenziosa. Non è Orgrimmar. Ma la birra è birra.",
		"Niente fossa del fuoco, niente tamburi, niente urla. La locanda più strana in cui abbia bevuto, e la birra è onesta.",
		"Quaggiù la birra la versano giusta. Non morirebbero, se urlassero un po'.",
	},
	["und.muse.w25.lodging.018"] = {
		"Le notizie di lassù scendono a riposare alla locanda: chi si è visto per strada, cosa dicono i Deathguard di Brill, quale passaggio sorveglia la Scarlet Crusade. Metà è sbagliata. Ma è tutta benvenuta.",
		"Tutto quel che so di quanto succede lassù l'ho imparato ai tavoli della locanda, da viaggiatori che si erano appena scrollati la strada dagli stivali.",
	},
	["und.muse.w25.lodging.019"] = {
		"La locanda è silenziosa come una tomba. A sua discolpa, mezza città lo era davvero.",
		"Una locandina accogliente. Ha un che di cripta, ma accogliente.",
		"Locanda dignitosa. Muri spessi, tazze pulite, e un soffitto che regge un regno da secoli.",
	},
	["und.muse.w25.lodging.020"] = {
		"sparge qualche moneta su un tavolo della locanda, qui nel Trade Quarter, e le conta due volte sotto la lampada, mentre l'avventore di fronte non conta niente e guarda con blando interesse.",
		"siede alla locanda del Trade Quarter con una tazza che si raffredda tra le mani, ascoltando attraverso il muro il tintinnio lontano della banca.",
	},
	["und.muse.w25.lost.001"] = {
		"Il guaio di un anello è che non ha angoli. Non posso nemmeno indicare il punto in cui ho sbagliato.",
		"In una città di cerchi non c'è una svolta sbagliata da incolpare, solo il lento sospetto che questa lampada l'ho già vista.",
	},
	["und.muse.w25.lost.002"] = {
		"trova sul pilastro uno sgorbio di gesso che indica una direzione, firmato da nessuno, e lo segue senza troppa fiducia.",
		"si ferma davanti a un pilastro segnato da una decina di graffietti, ognuno rivolto da una parte diversa: tracce di visitatori tutti sicurissimi.",
	},
	["und.muse.w25.lost.003"] = {
		"Scusi, la locanda? ... A sinistra, poi giù, poi ancora a sinistra? Quaggiù è tutto a sinistra.",
		"Perdoni, da che parte è la banca? Ah. 'Segui l'anello.' Grazie. Precisissimo.",
		"La casa d'aste? Oltre il... quel coso, e intorno al... ah. Sì. Grazie. La troverò.",
	},
	["und.muse.w25.lost.004"] = {
		"Ho chiesto a un vecchio Reietto la strada per la banca. Le indicazioni sono arrivate coi nomi di vie che stavano lassù prima della caduta. Ho annuito a ognuna.",
		"La strada per la casa d'aste, spiegata da qualcuno che ragiona ancora con le vie della vecchia città: oltre il bottaio, sotto la sala della gilda, a sinistra al pozzo che non c'è più.",
	},
	["und.muse.w25.lost.005"] = {
		"si accoda a un facchino con una cassa, nella convinzione che sia diretta in banca, e finisce davanti alla porta di un magazzino, col facchino che aspetta educatamente.",
		"segue un viaggiatore vivo che cammina con gran decisione, finché diventa chiaro che non sa dove va più di chiunque, solo che lo fa più in fretta.",
	},
	["und.muse.w25.lost.006"] = {
		"Smarrire la strada, io? Sto solo facendo il giro lungo. In un anello, il giro è uno.",
		"Orientamento? Ottimo. Sto solo conoscendo la città molto, molto a fondo.",
		"So esattamente dove sono. È tutto il resto che non so dove sia.",
	},
	["und.muse.w25.lost.007"] = {
		"Ho cominciato a orientarmi a orecchio. Il tintinnio della banca, lo stridio dei fabbri, un sibilo dalle parti degli speziali. Quaggiù sono gli occhi a cedere per primi.",
		"Indicazioni, a naso: la polvere della casa d'aste, il sego vicino alla locanda, e i fumi amari che vogliono dire troppo in là, dall'altra parte.",
	},
	["und.muse.w25.lost.008"] = {
		"esce da un passaggio laterale, guarda a destra e a sinistra e riconosce il mercante di poco fa, lo stesso del cenno di saluto.",
		"arriva a un ponte, aggrotta la fronte e conta sulle dita i ponti già attraversati, ottenendo ogni volta un totale diverso.",
	},
	["und.muse.w25.lost.009"] = {
		"Un anello nasconde il proprio futuro. Quel che mi aspetta è sempre appena dietro la curva, e lo stesso vale per quel che cerco.",
		"In una strada dritta vedi dove vai. Qui il muro si piega via a ogni passo, e tiene segreta la bottega seguente finché non ci sbatto contro.",
	},
	["und.muse.w25.lost.010"] = {
		"È lo stesso ponte? È lo stesso ponte. Quella crepa ormai la riconoscerei ovunque.",
		"Terza volta davanti a questa bancarella. Il padrone ha cominciato a salutarmi come un cliente fisso.",
		"Aspetta. Quel ratto. L'ho già visto, quel ratto.",
	},
	["und.muse.w25.lost.011"] = {
		"Un troll mi ha chiesto la strada per il War Quarter. Ho indicato con gran sicurezza. Credo che stiamo per perderci in due.",
		"Due ospiti smarriti, un orco e io, a confrontare appunti sotto un arco. La sua ipotesi era peggio della mia. Abbiamo seguito la sua.",
	},
	["und.muse.w25.lost.012"] = {
		"scende per una rampa per fare prima, poi ne risale un'altra per rimediare, e torna esattamente al punto di partenza, con ancora meno certezze.",
		"ferma una guardia per chiedere la strada, riceve un unico dito puntato e lo segue a lungo prima di sospettare che indicasse il pavimento.",
	},
	["und.muse.w25.lost.013"] = {
		"Il War Quarter. Non era dove volevo andare. Cercavo la cassetta della posta e ho trovato un campo d'addestramento, che è l'opposto di una cassetta della posta sotto ogni aspetto.",
		"Per sbaglio, il War Quarter. Qui sono tutti molto impegnati a colpire qualcosa, e nessuno ha l'aria di chi dà indicazioni.",
	},
	["und.muse.w25.lost.014"] = {
		"Chissà come, i miei passi mi hanno portato nel Magic Quarter. I maghi alzano gli occhi, decidono che non valgo la pena e li riabbassano. Vale quanto una mappa che dice di andarsene.",
		"Il Magic Quarter, e non saprei dire come. Ogni tunica qui ha un posto dove andare. A quanto pare a stare fermi a leggere i muri c'è solo chi si è smarrito.",
	},
	["und.muse.w25.lost.015"] = {
		"Se qualcuno mi vede ripassare davanti a questo pilastro, per favore, mi indichi la strada e basta.",
		"Qualcuno dovrebbe vendere mappe di questo posto. Probabilmente qualcuno lo fa. Non trovo nemmeno lui.",
		"Nota per chi progetterà la prossima città: gli angoli. Alla gente piacciono gli angoli.",
	},
	["und.muse.w25.lost.016"] = {
		"Tutto questo tempo in città e ogni tanto sbaglio ancora rampa. La morte ha sistemato parecchie cose di me. Il senso dell'orientamento no.",
		"Anche noi ci perdiamo, quaggiù, checché ne pensino i vivi. Solo che non ne facciamo un dramma. Restiamo fermi finché la città torna ad avere senso.",
	},
	["und.muse.w25.lost.017"] = {
		"sceglie come punto di riferimento uno stendardo con un angolo sfilacciato, poi fa il giro dell'anello e trova tutti gli stendardi sfilacciati allo stesso angolo.",
		"decide di ricordare la strada grazie a una lampada col vetro incrinato, e ne supera altre tre incrinate allo stesso modo prima di vedere comparire la banca.",
	},
	["und.muse.w25.lost.018"] = {
		"Certe volte mi perdo apposta. La città si mostra di più a chi non cerca di andarsene.",
		"C'è una specie di pace nel non sapere sotto quale arco mi trovo. Nessuno mi aspetta, e prima o poi l'anello mi riporta al punto giusto.",
	},
	["und.muse.w25.lost.019"] = {
		"La banca è da questa parte. Probabilmente. Seguitemi con fiducia; la fiducia ce la metto io.",
		"Fidatevi, conosco una scorciatoia. Non so dove porta, ma so che è corta.",
		"Statemi vicino. Se ci perdiamo, ci perdiamo insieme, ed è praticamente una visita guidata.",
	},
	["und.muse.w25.lost.020"] = {
		"Il Rogues' Quarter, a quanto pare. Un passo sbagliato, e ogni figura nell'ombra l'ha notato, archiviato, ed è tornata a fingere che io non ci sia.",
		"Chiedere indicazioni qui nel Rogues' Quarter è un errore due volte: nessuno risponde, e tre persone mi seguono in silenzio per vedere dove vado a finire.",
	},
	["und.muse.w25.masonry.001"] = {
		"C'è una crepa in quel pilastro riempita di malta color pappa d'avena, lisciata col pollice e lasciata indurire come le pareva.",
		"Muratura vecchia, toppe nuove. Le toppe sono bitorzolute e grigie, e nessuno ha provato a nasconderle. Nascondere le riparazioni è una vanità che i vivi possono tenersi.",
	},
	["und.muse.w25.masonry.002"] = {
		"nota una striscia di gesso spalmata di traverso su una crepa del muro, segnata con tre tacche: il modo di qualcuno per controllare se la crepa continua ad allargarsi. Continua.",
		"indugia davanti a una crepa in un pilastro dove sono state battute piccole zeppe di ardesia a intervalli, ognuna un po' più in alto della precedente, come le tacche di un conto.",
	},
	["und.muse.w25.masonry.003"] = {
		"Le riparazioni dei Reietti hanno uno stile tutto loro: pietrame, moltissima malta, e una sola piattina di ferro imbullonata sopra a tutto, per sicurezza.",
		"Distinguo il lavoro vecchio dal nuovo senza sforzo. Gli antichi costruttori nascondevano ogni giunto. I costruttori dei Reietti sembrano pensare che un giunto in vista sia un giunto onesto.",
		"Le riparazioni dei Reietti non chiedono scusa. Un grumo di malta, una piattina di ferro, fatto, e se si vede dove il muro era rotto, tanto meglio.",
	},
	["und.muse.w25.masonry.004"] = {
		"osserva un Reietto in cima a una scala alta riappendere uno stendardo ai ganci di ferro lungo l'anello, raddrizzando ogni piega con strattoni lenti e studiati.",
		"passa sotto un lungo stendardo dei Reietti appeso a un arco, l'orlo inferiore appesantito da una barra di ferro perché penda perfettamente dritto nell'aria ferma.",
	},
	["und.muse.w25.masonry.005"] = {
		"Gli stendardi più vicini al centro sono più nuovi, il colore ancora intenso. Sulla curva più lontana dell'anello sono appesi da così tanto che la tintura è diventata color tè lungo. L'età di una città si vede nella stoffa prima che nella pietra.",
		"La stoffa si consuma molto prima della pietra. Gli stendardi qui vengono sostituiti; gli archi a cui pendono ne vedranno passare ancora una dozzina.",
		"Gli stendardi più vecchi sulla curva esterna sono sbiaditi fino al colore delle foglie secche. La pietra a cui pendono, nel frattempo, non è cambiata affatto.",
	},
	["und.muse.w25.masonry.006"] = {
		"Tutta la ferramenta lungo i muri è artigli, spine e dorsi ricurvi, mensole a forma di creature acquattate. I fabbri di Lordaeron amavano il ferro elaborato. Scommetto che le punte le hanno aggiunte i Reietti.",
		"Ogni mensola da lampada qui è una piccola bestia di ferro col dorso inarcato, aggrappata al muro. Ho cominciato a salutare quelle che incrocio più spesso.",
	},
	["und.muse.w25.masonry.007"] = {
		"Quel muro l'hanno riparato con una ruota di carro. Non scherzo. Guarda, c'è il mozzo.",
		"Meglio non appoggiarsi a quel pilastro. Lo tengono insieme la malta e le buone intenzioni.",
	},
	["und.muse.w25.masonry.008"] = {
		"Qua e là la pietra antica è annerita in lunghe lingue, in basso sui muri. La capitale bruciò quando cadde, e parte di quel fuoco dev'essere scesa fin quaggiù. Nessuno l'ha mai tolta.",
		"Macchie di fumo sulla volta, vecchie e profonde, dei fuochi della caduta. I Reietti strofinano i pavimenti senza sosta, ma queste le lasciano dove sono.",
		"La fuliggine della caduta scurisce ancora alcune volte basse. I Reietti strofinano pavimenti, lampade, ponti; quella sola macchia la lasciano, come un nome inciso sopra una porta.",
	},
	["und.muse.w25.masonry.009"] = {
		"resta a guardare due Reietti muratori rimettere a posto un blocco caduto: uno fa leva con una sbarra di ferro, l'altro lo accompagna nella sede con colpetti piatti e senza fretta.",
		"si sofferma su un muratore dei Reietti che batte una pietra nel suo letto, fa un passo indietro, piega la testa e la batte un'altra volta, scontento di un capello.",
	},
	["und.muse.w25.masonry.010"] = {
		"Metà delle toppe in questi muri sono pietre delle rovine di sopra, portate giù una per una. Si riconoscono: un rosone scolpito capovolto, un pezzo di davanzale, l'angolo della soglia di qualcuno.",
		"I Reietti usano la vecchia capitale come cava per le loro riparazioni. Un pilastro crepato quaggiù è rattoppato con una lastra di una scala di palazzo, che mostra ancora lo spigolo arrotondato del gradino.",
		"Gira la testa mentre cammini e vedrai la vecchia capitale riusata in ogni toppa: mezza rosetta scolpita, un moncone di balaustra, l'orlo consumato di un gradino di palazzo.",
	},
	["und.muse.w25.masonry.011"] = {
		"Ogni angolo di ogni anello è scavato all'altezza dei mozzi, dove i carri prendono la curva troppo stretta da più tempo di quanto chiunque ricordi. I Reietti hanno imbullonato piastre di ferro sugli angoli peggiori. I carri hanno cominciato col ferro.",
		"Gli angoli qui portano scarpe di ferro, piastre imbullonate dove le ruote continuavano a mordere la pietra. La pietra ringrazia. Il ferro, a giudicare dalle ammaccature, meno.",
		"Piastre di ferro proteggono gli angoli dove girano i carri, e le piastre sono già piegate e rigate. La pietra dietro, finalmente, si riposa.",
	},
	["und.muse.w25.masonry.012"] = {
		"passa accanto a un angolo dove la muratura crollata è stata ammucchiata in una sponda ordinata contro il muro e lasciata lì, pezzi accostati come un secondo muro, più modesto.",
		"scorge un mucchio di pietre squadrate impilate per misura in un passaggio laterale, numerate col gesso, in attesa di un muratore che prima o poi avrà bisogno proprio di quel blocco.",
	},
	["und.muse.w25.masonry.013"] = {
		"Adesso questa città tocca a noi ripararla. Nessuno viene a sistemarci i muri; se si apre una crepa, uno di noi la riempie. Scopro che mi piace più di quanto pensassi.",
		"Nessun re paga più i muratori quaggiù. Quando un muro si crepa, se ne occupa un Reietto con un secchio di malta. È la prima città che contribuisco a tenere in piedi.",
	},
	["und.muse.w25.masonry.014"] = {
		"Nella volta sono fissati a intervalli grandi anelli di ferro, larghi ciascuno come la bocca di una botte, arrugginiti contro la pietra. Per le lampade, per i paranchi, per qualcosa di più pesante. Ora nessuno li usa.",
		"Qua e là nelle pietre del soffitto sono impiombati enormi occhielli di ferro, vuoti. Qualunque cosa ci pendesse un tempo, aveva bisogno di un anello spesso come il mio polso.",
		"Anelli di ferro pendono vuoti dalla volta, troppo grandi per una lampada. Qualunque cosa reggessero, gli antichi costruttori si fidavano che la pietra la tenesse, e la pietra la terrebbe ancora.",
	},
	["und.muse.w25.masonry.015"] = {
		"Chi ha posato questo muro conosceva il mestiere. Neanche una pietra fuori squadra in tutto il tratto.",
		"Bel muro, quello. Vecchio, semplice e assolutamente sicuro di sé.",
	},
	["und.muse.w25.masonry.016"] = {
		"Niente, nel Magic Quarter, è rimasto come l'ha lasciato il muratore: chiazze vetrose, piccoli crateri, una bruciatura che ha esattamente la forma di una mano colta di sorpresa. Le riparazioni sono frequenti e rassegnate.",
		"Nel Magic Quarter i muri sono stati rattoppati così spesso che le toppe hanno le loro toppe. L'esercizio, a quanto pare, è duro per la muratura.",
	},
	["und.muse.w25.masonry.017"] = {
		"Qui nell'Apothecarium le pietre del pavimento sono corrose a chiazze pallide, intaccate dagli schizzi. Sopra le peggiori hanno posato piastre di ferro, e anche le piastre si stanno bucherellando.",
		"Le lastre dell'Apothecarium sono macchiate di cerchi e spruzzi, alcuni affondati di un dito nella pietra. Qualunque cosa versino lì, dura più del granito.",
	},
	["und.muse.w25.masonry.018"] = {
		"alza gli occhi su un architrave spaccato tenuto insieme da una grappa di ferro, le due estremità affogate nel piombo, e il metallo che lascia colare una lunga striscia bruna sulla pietra sotto.",
		"si ferma sotto un architrave crepato ricucito con tre grappe di ferro, ognuna impiombata nella pietra e arrugginita del colore della corteccia vecchia.",
	},
	["und.muse.w25.masonry.019"] = {
		"Qualcuno stira questi stendardi. Ci scommetterei l'ultimo spicciolo. Niente pende così dritto per caso.",
		"Non c'è una piega in nessuno stendardo di questo anello. I Reietti avranno perso tanto, ma non il decoro.",
	},
	["und.muse.w25.masonry.020"] = {
		"Metà di questo muro è toppe. L'altra metà aspetta il suo turno.",
		"La chiamerei crepa, ma quaggiù è probabilmente una caratteristica.",
	},
	["und.muse.w25.mortar.001"] = {
		"Chiama uno di loro alchimista e ti correggeranno, con garbo e a lungo. Gli alchimisti fanno pozioni. Gli speziali, mi dicono, servono la regina.",
		"Ho fatto l'errore di dire 'alchimista' vicino a uno di loro. 'Speziale,' mi è stato risposto, col peso di un titolo e il freddo di una porta che si chiude.",
		"'Speziale reale,' ha detto la figura in veste, quando io avevo chiesto solo la strada. Prima il titolo, poi le indicazioni, ed entrambi precisi.",
	},
	["und.muse.w25.mortar.002"] = {
		"sente da qualche parte vicino il colpo regolare di un pestello, due battute e una grattata, due battute e una grattata, preciso come un orologio di cui quaggiù nessuno ha bisogno.",
		"distingue, tra i rumori della città, lo stridio di un pestello in un mortaio di pietra, che gira e gira in qualche nicchia nascosta.",
		"lascia che la macinatura sorda e uguale di un pestello, da qualche parte dietro il muro, detti per un po' il ritmo dei suoi passi, senza volerlo davvero.",
	},
	["und.muse.w25.mortar.003"] = {
		"Gli speziali hanno le maniere migliori della città: un piccolo inchino, un saluto corretto, un titolo per chiunque. È pur sempre la Royal Apothecary Society, e nessuno di loro ti lascia dimenticare quel 'Royal'.",
		"Ogni speziale con cui ho parlato mi saluta con un piccolo inchino e la formula giusta, come un funzionario della vecchia corte. Il resto della conversazione diventa più inquietante, non meno.",
		"Per grado o per mestiere, mai per nome: così gli speziali si rivolgono a tutti, con un piccolo inchino alla fine. È impeccabile, e tiene tra te e loro un tavolo intero di distanza.",
	},
	["und.muse.w25.mortar.004"] = {
		"I miei complimenti alla Royal Apothecary Society. Davvero. Da qui.",
		"Bel lavoro, qualunque cosa sia. Lo ammiro da una distanza di sicurezza.",
	},
	["und.muse.w25.mortar.005"] = {
		"Due speziali litigano nel corridoio su una sola misura, un pizzico in più o in meno, con la furia fredda degli studiosi. Nessuno dei due alza la voce. Stanno vincendo entrambi, è evidente.",
		"Una lite sull'anello: due speziali, una ricetta, e un disaccordo su un granello di polvere. Va avanti da un pezzo. Nessuno osa intromettersi.",
		"Due speziali discutono una ricetta da una parte all'altra di un banco, con grande cortesia, chiamandosi a vicenda 'collega' con un tono che vuol dire tutt'altro.",
	},
	["und.muse.w25.mortar.006"] = {
		"nota quanti degli speziali che passano sull'anello portino lo stesso pesante grembiule, bruciacchiato sull'orlo, indossato più come un distintivo che come un indumento.",
		"riconosce gli speziali tra la folla dai lunghi grembiuli di cuoio, rigidi di vecchie colature e bucherellati da piccole bruciature tonde, mai tolti.",
	},
	["und.muse.w25.mortar.007"] = {
		"L'Apothecarium è più silenzioso di quanto pensassi: gorgoglii, penne che grattano, ogni tanto una parola a bassa voce. Una biblioteca dove di quando in quando i libri traboccano.",
		"Qui il rumore più forte è quello di una penna. Poi qualcosa su un banco scoppietta, e nessuno alza gli occhi dalla pagina.",
	},
	["und.muse.w25.mortar.008"] = {
		"riceve da uno speziale al banco un cenno piccolo ed esatto, quel genere di cenno che prende atto di un visitatore e gli chiede di non toccare niente.",
		"si guadagna un'occhiata da uno speziale chino su una ciotola, abbastanza lunga da essere contata e archiviata, poi il lavoro riprende.",
	},
	["und.muse.w25.mortar.009"] = {
		"Uno speziale mi ha detto, senza che glielo chiedessi, che la Royal Apothecary Society ha salvato più Reietti di qualunque esercito. Non ho capito se fosse orgoglio o pubblicità. Quaggiù sono parenti stretti.",
		"Parlano della Royal Apothecary Society come i vecchi soldati parlano del loro reggimento: con orgoglio, e un elenco di nomi che non leggono ad alta voce. Comunque la si pensi, nel loro lavoro ci credono.",
	},
	["und.muse.w25.mortar.010"] = {
		"Sul banco di un venditore c'è un mortaio di pietra consumato a tal punto dalla macinatura che la conca è quasi una tazza. Generazioni di mani l'hanno scavato. Forse, in parte, sempre le stesse mani.",
		"Il mortaio su quel banco ha un solco scavato all'interno da anni dello stesso movimento circolare. Il pestello accanto ci entra come una chiave nella serratura.",
	},
	["und.muse.w25.mortar.011"] = {
		"Scusate. È questa la strada per l'Apothecarium, o quella per allontanarsene? Preferirei la seconda.",
		"Attenti alle maniche vicino ai tavoli degli speziali. Lì la roba si attacca.",
	},
	["und.muse.w25.mortar.012"] = {
		"Ho chiesto a una speziale 'quella roba per le bruciature'. Me l'ha nominata col suo nome, me l'ha sillabata, e solo allora me l'ha venduta. Ne esco con qualche nozione in più e qualche moneta in meno.",
		"Sbaglia la pronuncia di un reagente e il venditore te lo ripete giusto finché non lo dici giusto anche tu. È l'unica bottega che conosco con la lezione compresa nel prezzo.",
	},
	["und.muse.w25.mortar.013"] = {
		"si sofferma accanto a un lungo tavolo dell'Apothecarium, dove un registro spesso giace aperto, incatenato al suo leggio, ogni pagina fitta di colonne di numeri minuscoli.",
		"indugia accanto a un leggio su cui è incatenato un libro pesante, aperto, le pagine divise in colonne e riempite fino ai margini da mani diverse.",
	},
	["und.muse.w25.mortar.014"] = {
		"I vivi hanno i loro sacerdoti e i loro sciamani. Noi abbiamo gli speziali: gente che ha conservato la mente quando il Re dei Lich si è preso tutto il resto, e l'ha messa al lavoro. Ne vado {g:fiero|fiera}, e mi tengo a distanza.",
		"I nostri speziali sono le menti più acute che la piaga non è riuscita a ottundere. Affiderei loro il futuro della città. Una mia mano di riserva, invece, no.",
	},
	["und.muse.w25.mortar.015"] = {
		"guarda uno speziale correggere un aiutante senza dire una parola: un dito grigio posato sul barattolo sbagliato, tenuto lì, poi sollevato.",
		"vede un aiutante allungare la mano verso una bottiglia, irrigidirsi sotto un'occhiata dello speziale accanto, e sceglierne un'altra.",
	},
	["und.muse.w25.mortar.016"] = {
		"Anche gli speziali hanno i loro apprendisti: un Reietto con un vassoio ne segue uno lungo l'anello, ripetendo ogni istruzione in un sussurro, come gli allievi hanno sempre fatto.",
		"Un apprendista segue uno speziale a due passi, portando la borsa e mormorando ogni parola a ripetizione. La morte ha cambiato molte cose, ma non il modo di imparare un mestiere.",
	},
	["und.muse.w25.mortar.017"] = {
		"assiste all'incontro di due speziali sull'anello: si inchinano l'uno all'altro con la rigidità della vecchia corte, si scambiano tre parole sottovoce e si separano come dopo un trattato.",
		"scorge due speziali che si incrociano, si fermano, chinano il capo esattamente della stessa misura, e proseguono senza un sorriso.",
	},
	["und.muse.w25.mortar.018"] = {
		"Il sigillo della Royal Apothecary Society, una volta che lo riconosci, è dappertutto: sulle casse, sulle sponde dei carretti, impresso nella cera sopra i tappi. Quaggiù apre più porte di una borsa piena.",
		"Un sigillo di cera su una cassa, e le guardie la lasciano passare senza un'occhiata. Qualunque cosa la Royal Apothecary Society chieda in questa città, a quanto pare la ottiene.",
	},
	["und.muse.w25.mortar.019"] = {
		"segue con lo sguardo uno speziale che percorre l'anello col naso nel taccuino, e la folla che si apre attorno alla veste come l'acqua attorno a un sasso.",
		"fa strada a uno speziale che passa leggendo, gli occhi sempre sulla pagina, svoltando agli angoli a memoria e scavalcando una cassa senza abbassare lo sguardo.",
	},
	["und.muse.w25.mortar.020"] = {
		"Niente sonno, niente sedie, nessun segno di sosta: gli speziali vanno avanti e basta. Mi chiedo se, dopo tanto tempo ai banchi, qualcuno di loro ricordi ancora la domanda da cui era partito.",
		"Lavoro senza riposo, per gente che il riposo non lo chiede più. Sembra libertà, finché non vedi uno speziale mescolare la stessa ciotola per la millesima volta.",
	},
	["und.muse.w25.mortar.021"] = {
		"Una volta ho fatto i complimenti a uno speziale per il suo lavoro. Ne è uscita una lezione. Ho smesso di fare complimenti.",
		"Mai chiedere a uno speziale come funziona una cosa. A meno di non avere niente da fare per un bel pezzo.",
	},
	["und.muse.w25.mortar.022"] = {
		"Mani in tasca, tutti. Anche i gomiti, se ci stanno.",
		"Ecco dove lavora la Royal Apothecary Society. Più piccolo di quanto dicono le voci. E più rumoroso.",
	},
	["und.muse.w25.mortar.023"] = {
		"All'Apothecarium mazzi di erbe pendono a seccare da ogni trave, tanti che camminarci sotto è come attraversare un campo capovolto.",
		"Erbe secche penzolano a mazzi dalle travi e mi sfiorano la testa mentre passo: menta, qualcosa di amaro, qualcosa che spero non sia cicuta.",
	},
	["und.muse.w25.quip.001"] = {
		"Ho raccontato una barzelletta sui Reietti a un Reietto. Il silenzio dopo è stato lungo, professionale e, credo, di apprezzamento.",
		"Credo di aver fatto ridere una guardia. Sembrava una porta con un cardine storto. Me lo prendo.",
		"Mi pare di aver strappato una risata a uno speziale. O quello, o è traboccato qualcosa.",
	},
	["und.muse.w25.quip.002"] = {
		"Undercity non finge. È una cantina enorme con opinioni molto ferme, e chiude tardi.",
		"Niente fontane, niente giardini, niente vasi di fiori. Questo posto ha deciso cos'è, e non c'è verso di fargli cambiare idea.",
		"Undercity non ha mai provato a incantarmi. Lo trovo incantevole.",
	},
	["und.muse.w25.quip.003"] = {
		"Ho comprato un rametto di lavanda secca per l'odore. La città l'ha sconfitto in un minuto, e ne cercava dell'altro.",
		"Profumo? Quaggiù? Risparmia la moneta. Con il naso, la città vince ogni discussione.",
		"Qualcuno vende olio profumato vicino alla banca. Anima coraggiosa. Causa persa, ma coraggiosa.",
	},
	["und.muse.w25.quip.004"] = {
		"Qui sono tutti così calmi. Immagino che passare una volta per il peggio ti tolga il panico di dosso.",
		"A Undercity nessuno si agita. Hanno già ricevuto la notizia peggiore che esista; tutto il resto è una nota a margine.",
		"Panico? Quaggiù? Il loro l'hanno già avuto. Hanno chiuso.",
	},
	["und.muse.w25.quip.005"] = {
		"Ho smesso di indovinare l'età della gente, quaggiù. Nato quando, morto quando, e quale conta? Ogni risposta è una scortesia.",
		"Quanti anni avrà quel mercante? Due numeri, probabilmente, e chiederne uno è un ottimo modo per perdere lo sconto.",
	},
	["und.muse.w25.quip.006"] = {
		"Com'è lassù, mi chiedi? Grigio. È sempre grigio. Non ti perdi granché.",
		"Lassù? Come sempre: grigio, umido, e pieno di gente che chiede com'è quaggiù.",
		"Sopra? Cupo, grigio e pieno di corvi. Ti piacerebbe un sacco.",
	},
	["und.muse.w25.quip.007"] = {
		"Ho chiesto a un Reietto che ore fossero. Lo sguardo che ho ricevuto avrebbe fermato un orologio.",
		"Mai chiedere l'ora, quaggiù. Nessuno la sa, a nessuno importa, e tutti si ricorderanno che l'hai chiesto.",
		"L'ora? Tra tardi e più tardi. Quaggiù nessuno ti darà di meglio.",
	},
	["und.muse.w25.quip.008"] = {
		"Un consiglio: quaggiù non appoggiarti a niente finché non hai la certezza che non sia qualcuno.",
		"Regola d'oro di questa città: prima di sederti, controlla che la panca non sia un facchino che si riposa.",
		"Prima di appoggiarti a quella colonna, salutala. Non si sa mai.",
	},
	["und.muse.w25.quip.009"] = {
		"La faccia impassibile migliore del mondo ce l'hanno i Reietti. Anni di pratica, e una faccia che aiuta.",
		"Quaggiù una gara di sguardi non la vinci. Ci ho provato. Due volte. Non battono ciglio e non si annoiano mai.",
		"Ho provato a battere un Reietto in pazienza, in coda. Ho perso. Malamente. Con dignità, ma malamente.",
	},
	["und.muse.w25.quip.010"] = {
		"Ridere a Undercity è come far cadere una padella in biblioteca. Tutti ti perdonano; nessuno dimentica.",
		"Ho riso una volta vicino alla banca. La risata è andata giù per tre archi ed è tornata indietro tutta imbarazzata.",
		"Sussurra, ed è buona educazione. Alza la voce, ed è una notizia. Ridi, ed è leggenda.",
	},
	["und.muse.w25.quip.011"] = {
		"Ogni volta che me ne vado, mi porto la città su con me, nei vestiti. Quelli di Brill sanno sempre da dove vengo.",
		"Il mantello conserva un ricordo di ogni visita quaggiù. Lassù nessuno ha mai bisogno di chiedere.",
		"Una visita quaggiù e lo zaino sa di biblioteca annegata.",
	},
	["und.muse.w25.quip.012"] = {
		"Chiunque abbia messo i parapetti su questi ponti: grazie. Non saprai mai quante volte.",
		"Su ogni ponte di questa città mi tengo al parapetto. Non per paura. Per rispetto di quel che c'è sotto.",
		"Parapetti su ogni ponte. Qualcuno quaggiù si preoccupa che gli ospiti non finiscano di sotto. Commovente.",
	},
	["und.muse.w25.quip.013"] = {
		"Con questa luce verde sembrano tutti malati, i vivi più di tutti. Mette tutti sullo stesso piano.",
		"Quaggiù nessuno ha una bella cera, e nessuno ci prova. Riposante, a dirla tutta.",
		"Luce verde, facce grigie, e io con l'aria di chi deve soldi a qualcuno. Siamo tutti intonati.",
	},
	["und.muse.w25.quip.014"] = {
		"Qui nessuno mi chiede da dove vengo. Nessuno chiede niente. Potrei affezionarmici.",
		"Nemmeno un mercante mi ha chiesto com'è andato il viaggio. Potrei baciarli. Non lo farò. Ma potrei.",
		"Un'intera città che non fa domande. Non sapevo quanto mi pesasse rispondere.",
	},
	["und.muse.w25.quip.015"] = {
		"Qualcuno mette all'asta uno stivale solo. Qualcun altro fa un'offerta. Undercity, non deludi mai.",
		"Un guanto sinistro, un po' consumato, base d'asta due d'argento. Non mi stupisco nemmeno; mi incuriosisce chi vincerà.",
		"C'è un lotto all'asta con scritto solo 'effetti personali'. Ho deciso di non fare offerte sui misteri.",
	},
	["und.muse.w25.quip.016"] = {
		"Quaggiù nessuno ti augura un buon niente. Nessuno sa che ora è. Ricevi un cenno, e quello copre tutto.",
		"Saluti in questa città: un cenno del capo. Vale per ciao, arrivederci e 'ti vedo e ho delle opinioni'.",
		"Ho imparato il saluto del posto. Alzi il mento di un dito e non dici niente. Mi dicono che ho un accento terribile.",
	},
	["und.muse.w25.rasp.001"] = {
		"Le voci dei Reietti sono secche come carta vecchia piegata in due. Ti sporgi per sentirle, ed è così che ti costringono ad ascoltare.",
		"La voce quaggiù è un raschio, un sussurro con dentro la ghiaia. Anche i più cordiali sembrano confidarti un segreto.",
		"Parlare con un Reietto è come sentire qualcuno sfogliare un registro antichissimo. Ti ritrovi ad abbassare la voce per stargli dietro.",
	},
	["und.muse.w25.rasp.002"] = {
		"riceve il saluto di un passante reietto: due dita portate alla fronte, un lieve cenno del capo, nessuna parola.",
		"si sente salutare da una bottegaia reietta con un secco 'ben trovati' e un inchino che si ferma a metà, fin dove la schiena lo permette.",
		"riceve un cenno da un Reietto a una bancarella, poi un secondo, più piccolo, come se il primo fosse per la città e questo personale.",
	},
	["und.muse.w25.rasp.003"] = {
		"'La mia volontà è mia.' L'ho sentito tre volte in un solo giro dell'anello, da tre Reietti diversi, con tre toni: fiero, stanco e divertito.",
		"Lo si dice come altri dicono 'stammi bene': la volontà di un Reietto è sua. A sentirlo spesso non suona più piccolo.",
		"Un facchino reietto ha fatto cadere una cassa, l'ha raccolta e ha borbottato: 'Volontà mia, guaio mio.' Quaggiù anche il credo serve per le piccole cose.",
	},
	["und.muse.w25.rasp.004"] = {
		"Che piacere vederti. Che la tua volontà resti tua.",
		"Salute. Che nessuno ti tiri mai i fili.",
	},
	["und.muse.w25.rasp.005"] = {
		"sente due Reietti litigare per un debito con voci non più forti di una pagina voltata, ciascuno che si sporge più vicino per spuntarla.",
		"passa accanto a una lite tra due Reietti combattuta tutta a colpi di sopracciglia alzate, o di quel che ne resta.",
		"sente due Reietti risolvere una disputa su una cassa con tre parole secche a testa e una lunga occhiata gelida che finisce in un cenno.",
	},
	["und.muse.w25.rasp.006"] = {
		"Certe voci dei Reietti si incrinano a metà, e una voce più antica spunta attraverso quella nuova, più aspra. Per mezza parola senti chi erano.",
		"Ogni tanto un Reietto parla e da sotto il raschio scivola fuori qualcosa di più morbido, come la fodera che spunta da un cappotto strappato. Poi sparisce.",
		"Un mercante mi ha ripetuto il prezzo, e sull'ultima cifra il raschio ha ceduto a una voce giovane e limpida. È durata una parola. Alla bancarella nessuno ci ha fatto caso.",
	},
	["und.muse.w25.rasp.007"] = {
		"Hai una bella voce. Come una penna d'oca sulla pergamena. Lo dico con affetto.",
		"Puoi ripetere? Più lentamente. Le volte se ne sono tenute metà.",
	},
	["und.muse.w25.rasp.008"] = {
		"sente un vecchio Reietto a una bancarella rimproverarne uno più giovane per un'etichetta storta, con un raschio che porta tutto il peso di un lungo apprendistato.",
		"sente per caso un maestro reietto e il suo apprendista bisticciare su un nodo, la voce del vecchio secca come legna da ardere, quella del giovane secca anche lei, solo meno sicura.",
	},
	["und.muse.w25.rasp.009"] = {
		"Quaggiù nessuno grida da un capo all'altro della sala. Un Reietto si avvicina e lo dice a bassa voce. È educazione, e poi di voce da lanciare ne resta poca.",
		"Per chiamare un amico dall'altra parte dell'anello, un Reietto alza una mano e aspetta. Funziona. Ci ho provato anch'io, e sono arrivate tre persone.",
		"Se un Reietto ti cerca, viene a mettersi accanto al tuo gomito e aspetta che te ne accorga. Funziona benissimo, e mette un filo d'inquietudine.",
	},
	["und.muse.w25.rasp.010"] = {
		"La libera volontà, dicono i Reietti, è l'unica cosa che si sono ripresi senza che nessuno gliela desse. Tutto il resto, in questa città, è recuperato.",
		"Chiedi a un Reietto cosa possiede e spesso la risposta è breve: 'Me stesso.' Sembra una vanteria, finché non pensi a chi lo possedeva prima.",
		"Il Re dei Lich teneva al guinzaglio ognuna di queste persone. Ciò di cui parlano meno, e che sentono di più, è il guinzaglio che non c'è più.",
	},
	["und.muse.w25.rasp.011"] = {
		"La mia voce ormai è un raschio. Quando canticchio esce come il vento da una serratura, e canticchio lo stesso.",
		"Parlo meno di prima. Non per tristezza: le parole costano più fiato di quanto ne abbia, e io non ne ho.",
		"La voce che ho è quella che la tomba mi ha restituito, incrinata e secca. Le voglio bene, ormai. Suona come me.",
	},
	["und.muse.w25.rasp.012"] = {
		"nota due guardie reiette scambiarsi insulti durante la ronda, così secchi e pacati che solo l'ultima parola, e uno sbuffo, tradiscono lo scherzo.",
		"coglie una guardia reietta che borbotta qualcosa a un compagno, e le spalle del compagno sussultano una volta, in silenzio, sotto la maglia di ferro.",
	},
	["und.muse.w25.rasp.013"] = {
		"Libera volontà, dicono quaggiù. Mi piace come suona. Meglio dell'alternativa.",
		"Padroni di nessuno, burattini di nessuno. Ci brinderei.",
		"Fili tagliati, tutti quanti. Per me vale una città intera.",
	},
	["und.muse.w25.rasp.014"] = {
		"I Reietti dicono per favore e grazie con molta cura, come se avessero deciso che la cortesia era fra le cose da portarsi dietro.",
		"Un facchino reietto si è scusato con me per aver ingombrato la passerella: tre frasi intere, perfette. Ho ricevuto scuse più brevi da araldi di re.",
	},
	["und.muse.w25.rasp.015"] = {
		"Qui nel Rogues' Quarter anche il sussurro di un Reietto è più basso che altrove. Parlano col raschio che sta sotto il raschio.",
		"Nel Rogues' Quarter le voci scendono a un fruscio secco, come foglie morte rimestate in tasca. Tutti sentono, nessuno lo ammette.",
	},
	["und.muse.w25.rasp.016"] = {
		"Due Reietti discutevano se uno di loro possa ancora cambiare idea, o se la morte l'abbia fissata per sempre. Nessuno dei due ha cambiato la sua, e la questione è rimasta aperta.",
		"Vicino alla banca ho sentito una disputa: una volontà liberata resta libera per sempre? Uno diceva di sì. L'altro, che è proprio quello che al primo avrebbero fatto dire.",
	},
	["und.muse.w25.rasp.017"] = {
		"sente una guardia reietta schiarirsi una gola che non ha niente da schiarire, solo per farsi notare.",
		"evita una chiazza bagnata grazie a un Reietto che tossisce con garbo, un suono secco come un cassetto aperto di colpo.",
		"si ferma a un incrocio per il secco 'ehm' di un Reietto, che a quanto pare vuol dire solo che arriva un carretto.",
	},
	["und.muse.w25.rasp.018"] = {
		"Più forte? No, lascia stare. Mi avvicino io. Mi pare che qui si faccia così.",
		"Scusa, non ho afferrato. La voce, non il senso. Me lo ridici?",
	},
	["und.muse.w25.retort.001"] = {
		"Uno speziale mi passa accanto con un rotolo di tubi di vetro in spalla, portato come un marinaio porta la cima. Da qualche parte un banco aspetta le sue tubature.",
		"Passa una matassa di tubi di vetro sulla spalla di uno speziale, avvolta come una fune. In qualche angolo della città un alambicco aspetta le sue vene.",
		"Tubi di vetro piegati ad anelli e a spirale passano sulla schiena di un facchino come un fascio di strane corna. Gli speziali, sento dire, li ordinano a metri.",
	},
	["und.muse.w25.retort.002"] = {
		"osserva uno speziale lungo l'anello picchiettare un'ampolla con l'unghia e portarsela all'orecchio, in cerca di un difetto come farebbe un fonditore di campane.",
		"si ferma mentre uno speziale dà un colpetto d'unghia a un'ampolla e se la accosta all'orecchio, in ascolto di una crepa che nessun altro sentirebbe.",
		"resta a guardare uno speziale che alza un'ampolla verso una lampada e la gira piano, a caccia di una bolla nel vetro come un usuraio cerca una moneta tosata.",
	},
	["und.muse.w25.retort.003"] = {
		"Davanti a una goccia che si forma in punta a un tubo, uno speziale reietto sa aspettare tutto il tempo che serve. Nessun alchimista vivo che ho conosciuto aveva quella pazienza: a un certo punto volevano tutti pranzare.",
		"La goccia dell'alambicco cade quando vuole, e gli speziali la aspettano senza battere ciglio. Gli alchimisti vivi camminano avanti e indietro. Questi non ne hanno bisogno.",
		"Il vero mestiere degli speziali è aspettare. Il fuoco e il vetro servono solo a far passare il tempo.",
	},
	["und.muse.w25.retort.004"] = {
		"Quel vetro dovrebbe fumare? No, non dirmelo. Allungo il passo e basta.",
		"Quell'ampolla sta ronzando. Scelgo di credere che sia un ronzio contento.",
		"Se la bottiglia comincia a fischiare, mi dicono, si scappa. Buono a sapersi. Dove, nessuno l'ha detto.",
	},
	["und.muse.w25.retort.005"] = {
		"nota una fila di fiammelle azzurre sotto una fila di pance di vetro, sorvegliate da un unico speziale che scorre la linea e le regola di un soffio.",
		"segue il lavoro di uno speziale che percorre una fila di piccoli bruciatori, abbassando ogni fiamma azzurra di un niente, per poi ripartire dalla prima.",
	},
	["und.muse.w25.retort.006"] = {
		"Tutta quella vetreria, e continuo a chiedermi chi la soffi. A un vetraio reietto servirebbero polmoni funzionanti, e quaggiù non ne ho visti molti.",
		"Qualcuno dovrà pur soffiarlo, tutto quel vetro. Ho provato a immaginare un Reietto che lo fa, guance gonfie, e l'immagine continua a perdere aria da tutte le parti.",
	},
	["und.muse.w25.retort.007"] = {
		"In una cassa contro il muro, vetri rotti raccolti con grande cura: ogni scheggia di una grossa storta, conservata. Gli speziali non buttano via niente, nemmeno i loro errori.",
		"Contro il muro c'è una cassa di cocci, i pezzi di qualcosa di tondo e sottile. Qui nessuno getta via un fallimento: lo si conserva, e lo si studia.",
		"Persino le ampolle rotte finiscono etichettate in una scatola. Se questa città avesse un museo, sarebbe un museo degli errori, e lo gestirebbero gli speziali.",
	},
	["und.muse.w25.retort.008"] = {
		"si fa da parte con tutti gli altri mentre uno speziale attraversa l'anello reggendo un'ampolla tappata a braccio teso, ben dritta, piano piano.",
		"lascia passare, come il resto della folla sull'anello, uno speziale con un'ampolla sigillata tenuta davanti a sé come una lanterna accesa in una corrente d'aria.",
	},
	["und.muse.w25.retort.009"] = {
		"Da qualche punto della pietra arriva il suono sottile e chiaro di un vetro che si rompe, poi un silenzio, poi una voce calmissima che dice una parola che non ripeterò.",
		"Un tintinnio di vetro rotto, lontano lungo le volte, e subito dopo un'imprecazione lunga e piatta. Persino quando imprecano dosano le parole.",
		"Fuori vista si rompe un vetro; poi una pausa, poi il passaggio tranquillo di una scopa. Qui niente resta un'emergenza a lungo.",
	},
	["und.muse.w25.retort.010"] = {
		"Parte della vetreria degli speziali, mi ha detto un impiegato, è stata ripescata dalle infermerie della vecchia capitale: ampolle che contenevano cure per i vivi, e ora contengono questa roba.",
		"Le ampolle più vecchie, mi dicono, vengono dalle cantine dei medici di Lordaeron. Un tempo ci tenevano i decotti per la febbre. Cosa ci tengano adesso, qui nessuno lo dice.",
	},
	["und.muse.w25.retort.011"] = {
		"Un bel po' di vetro per un carretto solo. Serve una mano, o la mia mano darebbe solo fastidio?",
		"Attenzione con quella cassa. Se si rompe, preferirei non scoprire in cosa sto camminando.",
	},
	["und.muse.w25.retort.012"] = {
		"sente la vetreria sui banchi ticchettare e tintinnare mentre si raffredda, una musica minuta e irregolare sotto il grattare delle penne.",
		"resta tra i banchi, dove le storte che si raffreddano schioccano piano una dopo l'altra, come una stanza piena di insetti pazienti.",
	},
	["und.muse.w25.retort.013"] = {
		"Con una piuma infilata su un fil di ferro, uno speziale lucida l'interno di un'ampolla, piano, in tondo, e non fa altro. Ho visto trattare reliquie con meno devozione.",
		"Una piuma su un fil di ferro gira e rigira dentro un'ampolla, tra le dita di uno speziale che evidentemente non fa altro da un bel pezzo. Pulito, quaggiù, ha un significato più severo.",
		"Strofinare, alzare verso la luce, aggrottare la fronte, ricominciare da capo: una bottiglia, uno speziale. Per loro la pulizia è una questione morale.",
	},
	["und.muse.w25.retort.014"] = {
		"Le mani dei morti non tremano. Non l'avevo mai visto come un vantaggio, finché non ho guardato uno speziale versare da un tubo sottile all'altro senza perdere una perla.",
		"Il liquido passa da un tubicino sottile come un capello a un altro, e non ne sfugge una goccia. Qualunque cosa la morte abbia tolto agli speziali, si è presa anche il tremito.",
	},
	["und.muse.w25.retort.015"] = {
		"passa accanto a una nicchia dove un piccolo alambicco di rame lavora da solo, con una goccia lenta che cade in un barattolo che nessuno sorveglia.",
		"nota un tozzo alambicco di rame lasciato acceso in una nicchia del corridoio, la sua unica goccia che cade in un vaso con la pazienza della città intera.",
		"dà un'occhiata in una nicchia dove un alambicco dall'aria dimenticata va avanti per conto suo, goccia dopo goccia, come se il padrone se ne fidasse più che di qualunque aiutante.",
	},
	["und.muse.w25.retort.016"] = {
		"È vetro o ghiaccio? Lascia stare. Non passarmelo.",
		"Gran bella fattura, quell'ampolla. A chi mi rivolgo per non toccarla mai?",
	},
	["und.muse.w25.retort.017"] = {
		"Gli speziali maneggiano il vetro come i Reietti maneggiano sé stessi: sapendo esattamente quanto può reggere, e neanche un colpo di più.",
		"Cose fragili, portate con gran cura da gente che la fragilità la conosce da dentro. Non avevo mai pensato agli speziali come a gente delicata. Lo sono, col vetro.",
	},
	["und.muse.w25.retort.018"] = {
		"Le ampolle migliori arrivano in zeppelin dalle vetrerie dei goblin, mi ha detto un venditore, imballate nella paglia. Metà arrivano intere. L'altra metà arriva sotto forma di lite.",
		"Il vetro dei goblin, nella paglia e spedito in zeppelin, è quello che gli speziali preferiscono, mi dicono. Si lamentano del prezzo e dei cocci in parti esattamente uguali.",
		"Sull'anello hanno aperto una cassa di ampolle nuove, paglia dappertutto, e uno speziale ha contato ad alta voce quelle rotte col dolore di un pastore dopo il passaggio dei lupi.",
	},
	["und.muse.w25.shadowcult.001"] = {
		"indugia ai margini di un capannello intorno a un sacerdote in tunica, che predica senza mai alzare la voce e si fa sentire fino all'ultima fila.",
		"passa accanto a un sacerdote dell'Ombra Dimenticata che parla a pochi ascoltatori in un mormorio piatto e paziente; nessuno annuisce, nessuno se ne va.",
	},
	["und.muse.w25.shadowcult.002"] = {
		"L'anima, dicono i sacerdoti dell'Ombra Dimenticata, non è una fiamma ma una forma, e una forma si può conservare anche quando la cera non c'è più. Non so se sia vero. Sembra una cosa che quaggiù bisogna credere.",
		"Una forma, non una fiamma: così i sacerdoti dell'ombra chiamano l'anima. Le fiamme si spengono. Le forme, dicono, hanno solo bisogno di qualcuno abbastanza testardo da tenerle insieme.",
		"Un sacerdote dell'ombra mi ha detto che l'anima è ciò che rifiuta. Rifiuta la tomba, rifiuta il padrone, rifiuta di farsi dire cosa fare. Non ho obiettato. Non era quel genere di conversazione.",
	},
	["und.muse.w25.shadowcult.003"] = {
		"Ho sentito due Reietti discutere se abbiano ancora un'anima. Senza rabbia. Come due contadini che discutono di un confine: nessuno dei due può farci granché, qualunque sia la risposta.",
		"'Se non avessi un'anima, chi è che si preoccupa?' ha chiesto una Reietta alla sua amica. L'amica non ha saputo rispondere, e la cosa sembrava consolarla.",
	},
	["und.muse.w25.shadowcult.004"] = {
		"Mai fare una domanda breve a un sacerdote Reietto. Sull'anima, a quanto pare, risposte brevi non ce ne sono.",
		"Ho chiesto a un sacerdote, quaggiù, cosa succede dopo la morte. Mi ha risposto 'questo', con un gesto. Giusto.",
		"Quel sacerdote dell'ombra mi fissa come una predica che aspetta solo di cominciare. Io vado.",
	},
	["und.muse.w25.shadowcult.005"] = {
		"I sacerdoti dell'ombra non hanno altari, che io veda: niente statue, niente candele in fila. Solo una figura in tunica, qualche ascoltatore e una voce che non chiede a nessuno di inginocchiarsi.",
		"Qualunque cosa sia l'Ombra Dimenticata, i suoi sacerdoti non le fanno addobbi. Niente oro, niente incenso, niente teste chine. Parlano, e chi ascolta sta dritto.",
	},
	["und.muse.w25.shadowcult.006"] = {
		"sente un sacerdote parlare piano a un Reietto seduto a capo chino: nessun conforto, solo una domanda, ripetuta più volte, sottovoce: 'E questa, di chi è la volontà?'",
		"vede un sacerdote dell'Ombra Dimenticata posare una mano guantata sulla spalla di un ascoltatore, dire tre parole troppo basse per coglierle, e andarsene.",
	},
	["und.muse.w25.shadowcult.007"] = {
		"Una Reietta alla locanda mi ha detto che l'anima è come l'eco di queste volte: dura più della voce che l'ha fatta, ma svanisce se nessuno ascolta. L'ha detto come se fosse ovvio.",
		"Un morto mi ha detto che un'anima è fatta soprattutto di ricordi, e che i Reietti si sforzano tanto di ricordare perché non hanno altro posto dove custodirla.",
	},
	["und.muse.w25.shadowcult.008"] = {
		"Non so se credo a quello che i sacerdoti dicono dell'ombra. So che ho smesso di credere nella Luce mentre mi guardava marcire. Come predica mi è bastata.",
		"Niente dopo questo, ci promettono i sacerdoti, solo che questo è nostro. Dopo il Re dei Lich, mi è sembrato più che abbastanza.",
	},
	["und.muse.w25.shadowcult.009"] = {
		"I sacerdoti dell'Ombra Dimenticata non predicano ai vivi. Sono cortesi, rispondono se interrogati, e poi tornano ai loro. Non è una fede che cerca proseliti.",
		"Quaggiù nessuno ha provato a convertirmi. Un sacerdote dell'ombra ha risposto con garbo alla mia domanda e poi ha fatto capire che la conversazione era finita. Un credo dei morti, custodito dai morti.",
	},
	["und.muse.w25.shadowcult.010"] = {
		"Qualunque cosa sia l'anima, quaggiù nessuno sembra averla persa. Hanno solo dovuto averne più cura.",
		"La volontà è l'ultima cosa a morire, dicono i sacerdoti. Guardandomi intorno, in questa città, gli credo.",
	},
	["und.muse.w25.shadowcult.011"] = {
		"La morte, come la raccontano i sacerdoti dell'ombra, non è una porta ma un corridoio. Quasi tutti lo percorrono una volta e se ne vanno. I Reietti sono stati trascinati indietro a metà strada, e lasciati a cercarsi l'uscita da soli.",
		"Un sacerdote l'ha detto chiaro: i vivi temono la morte perché la immaginano. I Reietti non la temono: la ricordano, ed è peggio, e anche più semplice.",
		"Ai morti, insegnano i sacerdoti, non è stata data una seconda vita ma un secondo sguardo. Quello che ne fanno è l'unica predica che serve.",
	},
	["und.muse.w25.shadowcult.012"] = {
		"guarda un sacerdote dell'Ombra Dimenticata perdere una discussione sull'anima con un facchino Reietto, e accettarlo con un piccolo inchino asciutto.",
		"ascolta un sacerdote in tunica e una vecchia guardia Reietta discutere la natura della volontà con voci secche e annoiate, come due scrivani alle prese con un registro.",
	},
	["und.muse.w25.shadowcult.013"] = {
		"Non una potenza da lusingare ma una verità da guardare in faccia: così i sacerdoti descrivono l'Ombra Dimenticata. Ho sentito predicatori dei vivi che non potrebbero dire altrettanto della loro.",
		"Chiedi a un sacerdote dell'ombra cosa voglia l'Ombra Dimenticata e avrai un lungo sguardo e una risposta breve: 'Niente. È proprio questo il punto.'",
	},
	["und.muse.w25.shadowcult.014"] = {
		"Una Reietta, accanto a un muro, mormorava i nomi di persone conosciute da viva. Un sacerdote al suo fianco non diceva nulla, ascoltava soltanto, e quando lei ha finito ha annuito una volta, come se l'elenco fosse stato ricevuto da qualche parte.",
		"Alcuni morti vanno dai sacerdoti solo per dire dei nomi ad alta voce. I sacerdoti ascoltano e non rispondono. Sembra che il rito sia tutto qui.",
	},
	["und.muse.w25.shadowcult.015"] = {
		"Un credo senza feste e senza inni. Quaggiù conta come un pregio.",
		"I sacerdoti dell'ombra non passano col piattino delle offerte. Quasi mi insospettisce.",
	},
	["und.muse.w25.shadowcult.016"] = {
		"Cos'è un'anima che è stata posseduta e poi ripresa? I sacerdoti dicono che torna segnata e più forte, come un osso saldato male. Un Reietto a cui l'ho chiesto ha fatto spallucce e ha detto che torna stanca.",
		"Nei racconti dei sacerdoti, la volontà era una cosa che il Re dei Lich teneva in pugno, e che gli è scivolata tra le dita. Dicono 'scivolata' con una tale soddisfazione.",
	},
	["und.muse.w25.shadowcult.017"] = {
		"passa un angolo dove un sacerdote dell'ombra sta senza lampada, e predica dal buio ad ascoltatori fermi nella luce.",
		"nota che il sacerdote dell'Ombra Dimenticata ha scelto il punto più scuro dell'anello per parlare, e che gli ascoltatori l'hanno seguito senza lamentarsi.",
	},
	["und.muse.w25.shadowcult.018"] = {
		"La mia volontà è mia. Non c'è bisogno che lo dicano i sacerdoti: lo dico io per loro.",
		"La Luce non è venuta per noi. L'ombra non ne aveva bisogno. Ce l'abbiamo fatta per conto nostro.",
	},
	["und.muse.w25.shadowcult.019"] = {
		"È strano trovarsi in una città dove ogni passante potrebbe raccontarti cosa vuol dire morire, e nessuno si offre di farlo.",
		"Quaggiù la morte non è una diceria né una paura. È una cosa che i vicini hanno già fatto, e ne parlano come altri parlano di una lunga malattia: di rado, e senza drammi.",
	},
	["und.muse.w25.shadowcult.020"] = {
		"Tra chi ascolta i sacerdoti dell'ombra torna sempre un gesto: una mano premuta sul petto, poi abbassata lentamente. Un Reietto mi ha detto che significa 'ancora mia'.",
		"Chi lascia il discorso di un sacerdote dell'ombra fa un piccolo gesto, il palmo sullo sterno e poi via. 'Ancora mia,' mi ha spiegato una guardia quando l'ho chiesto. 'La volontà. Ancora mia.'",
	},
	["und.muse.w25.sluice.001"] = {
		"I canali scendono tutti un poco, livello dopo livello, verso il centro. Non molto: un dito ogni pochi passi. Quanto basta perché quaggiù niente ci ristagni mai.",
		"Basterebbe una riga lungo un canale per trovare la pendenza: così lieve che l'occhio non la vede, così costante che il flusso non si ferma mai.",
		"Niente in questi canali sta fermo. La pendenza è troppo lieve per vederla e troppo costante per arrestarla, e gli antichi ingegneri l'hanno misurata al capello.",
	},
	["und.muse.w25.sluice.002"] = {
		"sosta accanto a una paratoia incassata nella sponda di un canale, una lastra di ferro in una scanalatura di pietra, la ruota di manovra chiusa con un lucchetto più vecchio di molti abitanti della città.",
		"guarda un Reietto al lavoro appoggiarsi alla manovella di una chiusa: la paratoia di ferro risale di un palmo nella sua guida, e la corrente oltre cambia voce.",
	},
	["und.muse.w25.sluice.003"] = {
		"Qualcuno quaggiù sa quale chiusa apre quale canale. In ogni città c'è sempre qualcuno che lo sa. Spero che non vada mai in pensione.",
		"Deve esserci una pianta dei canali da qualche parte, con ogni paratoia e ogni grata segnata. Oppure c'è un vecchio Reietto che se la porta tutta nel cranio e non ha il permesso di andarsene.",
	},
	["und.muse.w25.sluice.004"] = {
		"I condotti delle fogne sono rivestiti di mattoni cotti, non di pietra: più economici, più rapidi, posati a migliaia. Il regno teneva la pietra buona per le parti che la gente avrebbe visto.",
		"Dove i canali passano sotto una passerella si vede il rivestimento cambiare, dalla pietra squadrata al mattone semplice. Gli antichi ingegneri sapevano bene dove l'occhio smette di guardare.",
		"Mattoni sotto, pietra fine in vista. Il regno costruiva le fogne come si vestiva per la corte: la stoffa buona solo dove la gente avrebbe guardato.",
	},
	["und.muse.w25.sluice.005"] = {
		"nota una linea scura lungo la sponda del canale, un palmo sopra il livello attuale, dove la corrente un tempo è salita e la pietra se lo ricorda.",
		"si accovaccia accanto a un canale dove uno sfioratore intagliato lascia colare l'eccesso in una canaletta più bassa: una soluzione piccola e pulita, tagliata da qualcuno morto da tempo.",
	},
	["und.muse.w25.sluice.006"] = {
		"Mi piacerebbe conoscere chi ha deciso da che parte scorre tutto questo. Solo per stringergli la mano. Con i guanti.",
		"Ogni scolo quaggiù va da qualche parte. Ho deciso che non ho bisogno di sapere dove.",
	},
	["und.muse.w25.sluice.007"] = {
		"Le grate sopra le bocche delle fogne sono lavorate a foglioline e riccioli, fatte per una città che voleva belli perfino gli scarichi. Ora le foglie sono ruggine ridotta a merletto.",
		"Qualcuno un tempo forgiò una grata di scolo con un disegno di tralci, per una canaletta in una cantina. Tanta cura per uno scarico dice quanto era ricco il regno, e quanto era sicuro di sé.",
		"Perfino le grate degli scoli erano forgiate con foglie di vite. Un regno che decora i propri scarichi crede di durare per sempre.",
	},
	["und.muse.w25.sluice.008"] = {
		"Ogni tanto una grata quaggiù si intasa di qualcosa, e ogni tanto arriva un Reietto con una lunga pertica uncinata a liberarla, senza una parola e senza guardare cosa fosse.",
		"C'è una squadra il cui unico lavoro è tenere puliti i canali. Portano rastrelli, uncini e moltissima pazienza, e non parlano mai, mai di quello che trovano.",
	},
	["und.muse.w25.sluice.009"] = {
		"si appoggia al parapetto di un ponte e guarda sotto il rostro della pila, il naso di pietra sagomato per dividere la corrente, viscido e scurito sulla linea dell'acqua.",
		"segue con lo sguardo il piede appuntito di una pila del ponte, costruito per fendere la corrente come la prua di una nave, levigato dove il flusso preme da secoli.",
	},
	["und.muse.w25.sluice.010"] = {
		"Gli ingegneri di Lordaeron muovevano l'acqua sotto un'intera capitale senza una sola pompa, per quanto vedo. Pendenza, pietra e pazienza. I Reietti non hanno dovuto inventare nulla: solo tenerlo in funzione.",
		"Un regno è caduto e le sue opere idrauliche hanno continuato a funzionare, chiusa dopo chiusa, come se nessuno le avesse avvisate. I morti hanno trovato una città che scolava ancora.",
		"Niente pompe, nessun congegno che io veda: solo pietra inclinata al punto giusto, e paratoie che si aprono quando qualcuno si ricorda di aprirle. Le opere idrauliche sono sopravvissute al regno semplicemente facendone a meno.",
	},
	["und.muse.w25.sluice.011"] = {
		"Un canale corre dritto contro il muro e ci passa sotto, attraverso un arco basso sbarrato di ferro. Le sbarre sono più recenti dell'arco. Qualcosa usciva, o qualcosa entrava.",
		"Dove il canale si infila sotto l'anello c'è un'inferriata, e dietro ne hanno imbullonata una seconda. Mi sarebbe piaciuto assistere alla riunione in cui l'hanno deciso.",
		"Un arco basso e sbarrato inghiotte il canale dove incontra il muro. Le sbarre sono spesse, nuove e fissate benissimo. Qualcuno era preoccupato, e a ragione, direi.",
	},
	["und.muse.w25.sluice.012"] = {
		"guarda un Reietto con lunghi stivali di cuoio percorrere un tratto asciutto di canaletta con una lanterna, battendo il mattone con un martello e ascoltando ogni colpo.",
		"passa accanto a un Reietto inginocchiato sul bordo di un canale, che raschia una fuga con un ferro uncinato e spinge dentro malta fresca col pollice.",
	},
	["und.muse.w25.sluice.013"] = {
		"I canali sono scavati molto più larghi della corrente che portano. Fatti per qualche grande piena che la vecchia città temeva, immagino, dal lago o dalle colline.",
		"Tanto canale per così poca corrente. Chi li ha scavati ha previsto la peggiore piena che riuscisse a immaginare, e poi è sceso di un palmo in più.",
		"Questi canali potrebbero portare dieci volte la loro corrente. Gli ingegneri scavarono per la piena che temevano, non per il rivolo che avevano.",
	},
	["und.muse.w25.sluice.014"] = {
		"Guarda le fughe lungo quel canale. Non c'è uno spiraglio dove infilare un coltello. Qualcuno si è fatto un vanto di una fogna.",
		"La fogna meglio posata che abbia mai visto. Non è una frase che pensavo di dire.",
	},
	["und.muse.w25.sluice.015"] = {
		"Ho imparato la città dalla sua acqua. Segui la corrente e arrivi al centro; risalila e trovi l'uscita. Nessun Reietto ha mai bisogno di una mappa.",
		"I canali sono l'unica mappa che serve a un Reietto: a valle il cuore della città, a monte la via d'uscita. Qualcuno me l'ha insegnato, e io lo insegno ai nuovi risorti.",
	},
	["und.muse.w25.sluice.016"] = {
		"Metà dei ponti sui canali non ha nessun parapetto, solo una campata piatta di pietra e un bel salto sotto. I Reietti non ci cadono. Non so cosa sappiano che io non so.",
		"Niente ringhiere su quel ponte. O i costruttori si fidavano dei piedi di tutti, o volevano tenere la popolazione umile.",
	},
	["und.muse.w25.sluice.017"] = {
		"arriva davanti a una breve rampa di gradini che scende nel canale e finisce sotto la corrente, fatta per qualcuno che un tempo doveva raggiungere l'acqua, per ragioni che qui nessuno ricorda.",
		"nota dei pioli di ferro infissi nella sponda del canale, che scendono oltre la superficie e spariscono, ognuno coperto da una crosta di ruggine.",
	},
	["und.muse.w25.sluice.018"] = {
		"Qui nel Trade Quarter le lastre del pavimento in certi punti suonano vuote, dove passano sotto gli scoli. I mercanti tengono le casse più pesanti ben lontane da lì, e credo che abbiano ragione.",
		"Alcune lastre del Trade Quarter risuonano cave sotto i piedi: coperchi sopra i vecchi scoli. I bancarellai le conoscono tutte e non ci ammucchiano mai niente di pesante.",
	},
	["und.muse.w25.sluice.019"] = {
		"Chi ha progettato queste chiuse lo assumerei subito. E non lo lascerei mai avvicinare alla mia cantina.",
		"Quella paratoia è stata girata così tante volte che la manovella ha preso la forma di un palmo. Non il mio, per fortuna.",
	},
	["und.muse.w25.sluice.020"] = {
		"Non salire su quella grata. Fidati.",
		"Chi pulisce le fogne qui si merita una statua. Possibilmente sopravvento.",
	},
	["und.muse.w25.specimen.001"] = {
		"Passa un carretto diretto all'Apothecarium con tre gabbie sotto un telo, e da una arriva un grattare paziente. Sull'anello nessuno lo guarda. Per solidarietà, io non guardo nessuno.",
		"Sotto la tela di sacco di quel carretto c'è una gabbia, e qualcosa dentro gratta, lento e regolare. Il facchino che spinge canticchia per coprire il rumore.",
		"Tre gabbie coperte su un carretto a mano, che sbatacchiano su un ponte. Una di loro risponde sbatacchiando.",
	},
	["und.muse.w25.specimen.002"] = {
		"Quaggiù si dice che gli speziali tengano prigionieri per i loro esperimenti. Nessuno lo dice forte, e nessuno di quelli a cui ho chiesto l'ha visto. A quanto pare non vederlo basta a tutti.",
		"Girano voci su cosa entra in gabbia all'Apothecarium e cosa ne esce. Le sento come si sente l'acqua dietro un muro: mai la fonte, sempre il rumore.",
		"Le chiacchiere sulle gabbie degli speziali non vengono mai da chi ci ha guardato dentro. Vengono da qualcuno che conosce qualcuno, e si fermano sempre sulla porta.",
	},
	["und.muse.w25.specimen.003"] = {
		"si ferma davanti a un barattolo alto su uno scaffale, dove qualcosa di pallido e pieno di zampe galleggia in un liquido ambrato, girando lentissimo come se sentisse dei passi.",
		"si sporge verso un barattolo sigillato in cui una creatura pallida e raggomitolata resta sospesa in un fluido giallo, e si raddrizza in fretta quando sembra voltarsi.",
	},
	["und.muse.w25.specimen.004"] = {
		"passa accanto a una pila di gabbie coperte ai margini dell'Apothecarium, ognuna con una lavagnetta appesa alle sbarre, ognuna segnata da tacche che nessuno spiega.",
		"cammina lungo una fila di gabbie avvolte nella tela di sacco, una lavagnetta legata a ciascuna, segni di gesso in colonne ordinate da cinque.",
	},
	["und.muse.w25.specimen.005"] = {
		"Quando il discorso cade sul grande lavoro degli speziali, quaggiù dicono 'il progetto' e basta, come in paese si dice 'la disgrazia' per una malattia nella casa accanto.",
		"Nessuno qui la chiama piaga. La chiamano 'il lavoro', o 'quello che sta facendo la Royal Apothecary Society', e poi cambiano discorso in fretta.",
		"Un mercante ha cominciato a dire la parola piaga, si è fermato a metà e ha detto 'malanno', guardando verso l'Apothecarium come se potesse averlo sentito.",
	},
	["und.muse.w25.specimen.006"] = {
		"I Reietti hanno paura di ben poco, a quanto vedo. Però attorno alle casse col timbro dell'Apothecarium allargano un po' il passo, e lo faccio anch'io.",
		"Ho visto Reietti passare accanto ad abomini e stregoni senza un'occhiata. Attorno alle casse sigillate degli speziali lasciano un passo di spazio in più.",
	},
	["und.muse.w25.specimen.007"] = {
		"Quella gabbia ha appena tossito. Le gabbie non dovrebbero tossire.",
		"Non chiedo cosa c'è sotto il telo. Però ci giro intorno.",
		"Qualunque cosa ci sia in quel barattolo, sta fissando il barattolo accanto. Li lascio alle loro faccende.",
	},
	["und.muse.w25.specimen.008"] = {
		"Uno speziale sull'anello mi ha chiesto, con molta cortesia, quanto misuro in altezza, e ha annotato la risposta. Da allora continuo a chiedermi perché.",
		"Uno col grembiule voleva sapere quanto sono grandi le mie mani, figurarsi, poi mi ha ringraziato e ha scritto un numero su una lavagnetta. Adesso tengo i guanti.",
	},
	["und.muse.w25.specimen.009"] = {
		"si scosta per lasciar passare uno speziale con una gabbietta di ratti, ognuno con una chiazza rasata sul dorso tinta di un colore diverso.",
		"nota una gabbia di vimini piena di ratti al fianco di uno speziale, ogni bestiola segnata da una macchia di vernice, rossa, blu o gialla, come pedine di un gioco.",
	},
	["und.muse.w25.specimen.010"] = {
		"Dietro il banco di un venditore c'è una teca di vetro e ferro, chiusa a doppia mandata, con dentro una sola fiala che non è mai in vendita. Quando ho chiesto, il venditore ha sorriso con mezza bocca.",
		"Su uno scaffale c'è una teca di ferro chiusa a chiave con una fiala sola, il liquido torbido e immobile. 'Non è in vendita,' mi hanno detto, prima ancora che chiedessi qualcosa.",
	},
	["und.muse.w25.specimen.011"] = {
		"Qualcuno della Royal Apothecary Society colleziona ragni. A dozzine, appuntati su tavolette in ordine di grandezza, con note in una calligrafia minuta. O è scienza, o è un passatempo molto inquietante.",
		"Accanto al banco di uno speziale è appesa una tavola di scarabei e ragni infilzati, ognuno con il suo numero. Ne ho contati quaranta, poi il venditore ha cominciato a contare me.",
	},
	["und.muse.w25.specimen.012"] = {
		"nota due Deathguard sull'anello che tacciono al passaggio di uno speziale con una cassetta sigillata, e riprendono a parlare solo quando la cassetta è sparita alla vista.",
		"vede due guardie interrompersi a metà parola mentre una cassetta di ferro sigillata passa tra le braccia di uno speziale, e seguirla con lo sguardo per tutta la curva.",
		"sorprende un Deathguard a fare un minuscolo passo indietro al passaggio di una cassetta sigillata dell'Apothecarium, e poi fingere che il passo fosse voluto.",
	},
	["und.muse.w25.specimen.013"] = {
		"Se le voci su una nuova piaga sono vere, mi chiedo a chi sia destinata davvero. Una piaga, dopotutto, non è mai stata fedele a chi l'ha preparata.",
		"Una piaga contro il Flagello, mormorano. Continuo a pensare a come si è diffusa l'ultima: a sacchi e a carri, a tutti, senza chiedere il permesso a nessuno.",
	},
	["und.muse.w25.specimen.014"] = {
		"Qui alcune gabbie sono vuote, lavate e impilate. Chissà perché, quelle vuote mi turbano più di quelle coperte.",
		"In un angolo dell'Apothecarium le gabbie sono impilate pulite e aperte, in attesa. Preferirei vederle piene piuttosto che chiedermi cosa aspettano.",
	},
	["und.muse.w25.specimen.015"] = {
		"Ogni tanto la Royal Apothecary Society chiede volontari tra noi. Ci ho pensato. Un corpo che non ha più bisogno di molto tanto vale che serva alla regina.",
		"Conosco Reietti che si lasciano provare addosso gli intrugli degli speziali, per la causa. Io no, finora. Ma il pensiero resta lì, come un debito da saldare.",
	},
	["und.muse.w25.specimen.016"] = {
		"Ogni Reietto di questa città è stato un tempo qualcosa che il Re dei Lich teneva e usava. Mi chiedo se gli speziali ci pensino quando chiudono una gabbia. Credo di sì, e la chiudono lo stesso.",
		"Un popolo che un tempo era solo uno strumento, e che ora tiene gabbie sue. Il pensiero mi pesa, e non trovo modo di posarlo.",
	},
	["und.muse.w25.specimen.017"] = {
		"guarda uno speziale sollevare il telo di una gabbietta, lasciarci cadere qualcosa con una lunga pinza, e riabbassare il telo prima che si possa vedere niente.",
		"vede una lunga pinza infilarsi sotto la copertura di una gabbia sul carretto di uno speziale, uscirne vuota, e la copertura venire raddrizzata con un colpetto pignolo.",
	},
	["und.muse.w25.specimen.018"] = {
		"Per gli speziali più che un ospite sono un bell'esemplare della specie viva. Uno di loro si è perfino complimentato per il mio colorito.",
		"Mentre pagavo uno speziale mi ha guardato il polso come un macellaio guarda un bel taglio. Alleati, certo. Le maniche però le tengo giù.",
	},
	["und.muse.w25.specimen.019"] = {
		"Un guaito sottile arriva lungo il corridoio dalla parte dell'Apothecarium, e una porta gli si chiude sopra. I Reietti lì intorno non reagiscono. Provo a imitarli, e non ci riesco.",
		"Qualcosa ha squittito, laggiù tra i banchi, acuto e breve. Poi una porta, e più niente. Ho deciso che era un cardine.",
	},
	["und.muse.w25.specimen.020"] = {
		"Gli inviati di Thrall tengono d'occhio gli speziali, mormorano gli orchi quaggiù. Gli alleati dovrebbero fidarsi. Ma un alleato con le gabbie piene di sussurri deve aspettarsi visite.",
		"Il Capoguerra affida ai Reietti una città e un esercito. Agli speziali, sussurrano i grunt, si affida un po' meno, e manda qualcuno a guardare.",
	},
	["und.muse.w25.stall.001"] = {
		"Un banco vende sacchettini di fiori secchi, con un'etichetta che dice 'per gli ospiti'. Gli orchi li comprano a dozzine e fanno finta di niente.",
		"Vicino alla banca qualcuno vende sacchetti di lavanda essiccata, con la scritta 'per i visitatori'. Ho visto due troll comprarne sei e tenerseli sotto il naso fino all'ascensore.",
	},
	["und.muse.w25.stall.002"] = {
		"C'è un banco che vende soltanto cose trovate nelle rovine di sopra: cucchiai, un batacchio, un fischietto di latta. I prezzi sono bassissimi. Nessuno sembra comprarle.",
		"Un rigattiere dispone su un panno nero i ritrovamenti della vecchia capitale: una coppa di peltro, mezzo paio d'occhiali, un batacchio a forma di leone. Ognuno ha un cartellino minuscolo e una storia minuscola che nessuno chiede.",
	},
	["und.muse.w25.stall.003"] = {
		"nota un banco senza nessuno, la merce sotto un panno e una sola moneta posata sopra, come se il prezzo dei guai fosse già stato pagato.",
		"passa accanto a un banco il cui padrone si è allontanato: la merce coperta e un biglietto appoggiato sopra, torno subito. Nessuno tocca niente.",
	},
	["und.muse.w25.stall.004"] = {
		"Un intero vassoio di bottoni, pettini e aghi d'osso, finissimi e bianchissimi. Ho deciso di non chiedere quale animale. L'ho deciso con molta fermezza.",
		"Il vassoio dell'intagliatore d'osso è un bel lavoro: pettini, alamari, un piccolo ditale. Qualcuno dovrà pur fornire l'osso. Ammiro l'arte e lascio stare i fornitori.",
	},
	["und.muse.w25.stall.005"] = {
		"Questo a cosa serve? No, aspetta. Dimmelo solo se è legale.",
		"Quanto per la lampada? Sarà la cosa più allegra che possiedo.",
	},
	["und.muse.w25.stall.006"] = {
		"sente un venditore annunciare la merce con una voce da porta su un cardine secco, sempre la stessa breve lista: stoppini, filo, aghi, stoppini.",
		"coglie il richiamo di un venditore che si ripete lungo l'anello, piatto, roco e perfettamente regolare, affidabile come un orologio in una casa disabitata.",
	},
	["und.muse.w25.stall.007"] = {
		"Su un banco si vendono mappe della città, disegnate a mano, ognuna un po' diversa. I venditori giurano sulle proprie e deridono quelle degli altri. Sospetto che gli anelli rifiutino semplicemente di farsi disegnare.",
		"Ogni venditore di mappe giura che quelle degli altri sono sbagliate. A giudicare dalle scale, potrebbero avere ragione tutti.",
	},
	["und.muse.w25.stall.008"] = {
		"Un vassoio contiene solo anelli, semplici fedi per lo più, vendute a peso. Un anello venduto a peso ha smesso di essere una promessa. Eppure il venditore le lucida una a una prima di esporle.",
		"Anelli venduti a peso, fedi semplici ammucchiate in una ciotola. Chi le portava aveva fatto promesse lassù, nel vecchio regno. Il venditore le lucida tutte prima di metterle nel mucchio.",
	},
	["und.muse.w25.stall.009"] = {
		"trattiene un sorriso mentre un tauren prova un mantello al banco di un sarto; gli arriva più o meno alle spalle, e il sarto, senza una parola, sta già prendendo altra stoffa.",
		"guarda un sarto misurare un tauren con una cordicella, poi prenderne una seconda, poi una terza, e annodarle insieme con una calma professionale e cupa.",
	},
	["und.muse.w25.stall.010"] = {
		"Un mercante tiene un piccolo scaffale di pane e formaggio per gli ospiti vivi, e lo spolvera più spesso di quanto ne venda. Il formaggio ha l'aria rassegnata.",
		"C'è un banco che vende cibo ai visitatori vivi, e il venditore maneggia ogni pagnotta con curiosità, come il reperto di una civiltà perduta.",
	},
	["und.muse.w25.stall.011"] = {
		"Un banco di roba usata: un guanto solo, un elmo ammaccato, una cintura con la fibbia a forma di cinghiale. Avanzi di avventurieri, rivenduti ad altri avventurieri con un modesto ricarico.",
		"Il vecchio spallaccio di qualcuno è posato sul tavolo di un mercante, con un prezzo onesto scritto col gesso. L'equipaggiamento gira per il mondo come le monete, e passa da questi anelli strada facendo.",
	},
	["und.muse.w25.stall.012"] = {
		"Ce l'avete in un colore che non sia nero? No? Prendo il nero.",
		"Questo, per favore. No, l'altro. Quello che sembra meno un funerale.",
	},
	["und.muse.w25.stall.013"] = {
		"I mercanti incartano con cura anche l'acquisto più misero: una piega, un giro di spago, un nodo ordinato. Il tempo speso per uno sconosciuto è l'unica cosa che possono permettersi di regalare.",
		"Il mio fascio di stoppini me l'hanno incartato come un regalo, lo spago annodato due volte e le punte rifilate. In questa città la cura costa poco, e nessuno ci risparmia.",
	},
	["und.muse.w25.stall.014"] = {
		"si sofferma davanti a un banco di trappole, molle e fil di ferro, dove un Reietto mostra un laccio per topi con l'orgoglio di un maestro e la pazienza di chi ne ha catturati diecimila.",
		"esamina un vassoio di minuscole trappole di ferro mentre il venditore spiega, a lungo e con evidente affetto, la differenza tra un ratto di fogna e un ratto di cripta.",
	},
	["und.muse.w25.stall.015"] = {
		"I prezzi sono scritti col gesso su piccole lavagne e cambiati con un pollice umido. Ne ho visto salire uno mentre mi avvicinavo. Forse me lo sono immaginato. Forse avevo l'aria di avere soldi.",
		"Il venditore ha cancellato un numero dalla lavagnetta e ne ha scritto uno più alto mentre arrivavo. O gli affari vanno a gonfie vele, o la mia giacca è troppo elegante.",
	},
	["und.muse.w25.stall.016"] = {
		"In un angolo un sarto vende abiti alla moda della vecchia corte: colletti alti, maniche a sbuffo, colori passati di moda da tempo. Chi li compra ricorda quando erano nuovi.",
		"In fondo al banco di un sarto pendono vecchi abiti di corte, colletti rigidi e broccato sbiadito. I Reietti che si fermano a toccarli non stanno facendo acquisti. Sono in visita.",
	},
	["und.muse.w25.stall.017"] = {
		"Ho comprato un rocchetto di quel filo grigioverde che i sarti vendono per rammendare ben altro che i cappotti. Mi si intona alla perfezione. È la cosa più simile alla vanità che mi resti.",
		"Il filo buono, quello robusto e cerato, lo tengono sotto il banco per i clienti abituali. Io sono tra quelli. Ho le cuciture per dimostrarlo.",
	},
	["und.muse.w25.stall.018"] = {
		"Tutto quello che c'è su questo vassoio, quanto? Non per comprarlo. Voglio solo sapere quanto costa l'eternità, di questi tempi.",
		"La polvere è compresa, o si paga a parte?",
	},
	["und.muse.w25.stall.019"] = {
		"passa accanto al tavolo di uno scrivano dove un Reietto detta una lettera, si interrompe, ricomincia, e alla fine paga un foglio bianco da portarsi via senza una parola scritta.",
		"rallenta presso il tavolo di uno scrivano; il cliente ha pagato una pagina intera e ha chiesto una sola riga, che lo scrivano traccia a lettere grandissime.",
	},
	["und.muse.w25.stall.020"] = {
		"Un molatore di lenti vende occhiali agli impiegati della banca. La morte, a quanto pare, non fa niente per la vista, e i registri sono scritti piccolissimi.",
		"Il vassoio dell'ottico è mezzo vuoto, e ogni impiegato dell'anello sembra portare la metà che manca.",
	},
	["und.muse.w25.stitch.001"] = {
		"I punti lungo l'avambraccio di quel facchino sono piccoli e regolari, opera di una mano paziente. In questa città qualcuno va fiero di come cuce i morti.",
		"A guardare bene le cuciture dei Reietti si distinguono le mani: c'è chi chiude con un doppio nodo, chi avvolge il filo come un merletto.",
		"Certe cuciture qui sono grezze come tela da sacco, altre fini da abito di battesimo. Si capisce chi ha avuto un buon rammendatore e chi ha fatto da sé, in un angolo.",
	},
	["und.muse.w25.stitch.002"] = {
		"osserva una Reietta infilare un ago ricurvo alla luce di una lampada e richiudere uno strappo sul proprio polso, tirando il filo con calma.",
		"nota un impiegato reietto fermarsi a metà frase, tirare un punto allentato sul gomito, guardarlo storto e spezzarlo coi denti.",
	},
	["und.muse.w25.stitch.003"] = {
		"Alle nocche della guardia sul ponte affiora l'osso, lucidato dove la pelle ha ceduto. Più che una ferita sembra l'usura sul manico di un vecchio attrezzo.",
		"Dove la pelle si è consumata sulle nocche di un Reietto, l'osso sotto è diventato liscio e chiaro come un ciottolo di fiume.",
		"Nocche consumate fino all'osso, e l'osso consumato fino a luccicare. Sui morti gli anni d'uso si vedono come su una soglia di casa.",
	},
	["und.muse.w25.stitch.004"] = {
		"Ho conosciuto sarti con meno aghi di quanti un Reietto qualunque ne tenga nella manica.",
		"Quaggiù tutti girano col filo in tasca. Senza un rocchetto comincio a sentirmi fuori posto.",
	},
	["und.muse.w25.stitch.005"] = {
		"Le toppe dei Reietti non si somigliano mai: tela cerata su un polpaccio, un quadrato di vecchia tenda all'altezza delle costole. Hanno usato quello che c'era quando serviva.",
		"Tela da vela, cuoio, un ritaglio di broccato: i Reietti chiudono i propri vuoti con ciò che trovano, e nessuno fa caso ai colori.",
		"La toppa di tenda sulle costole di quel mercante ha ancora la frangia. Da qualche parte una finestra è rimasta nuda perché un corpo stesse insieme.",
	},
	["und.muse.w25.stitch.006"] = {
		"La luce negli occhi dei Reietti non è uguale per tutti. In alcuni arde di un giallo duro, in altri tremola appena, come una lampada abbassata per risparmiare olio.",
		"Quaggiù ho cominciato a leggere l'umore negli occhi. Un bagliore più vivo quando qualcuno si diverte, più fioco quando riflette. O forse me lo invento.",
	},
	["und.muse.w25.stitch.007"] = {
		"si scosta per lasciar passare un Reietto con un braccio avvolto in tela cerata sotto il gomito, la manica corrispondente appuntata con cura, diretto da un rammendatore.",
		"fa spazio sulla passerella a un Reietto che porta una mano di ricambio in un fagotto di stoffa, come altri porterebbero a casa una pagnotta.",
		"cede il passo a un Reietto che si affretta, camminando, con un avambraccio incartato sotto il braccio come una mappa arrotolata.",
	},
	["und.muse.w25.stitch.008"] = {
		"Il mio punto più recente tira quando giro la testa di scatto. Continuo a dimenticarmelo, come un anello che ricordi solo quando si impiglia.",
		"Ho chiuso uno strappo nel mio avambraccio con una cucitura storta. Il rammendatore della bancarella ha dato un'occhiata, ha fatto un verso secco e ha disfatto tutto.",
		"Il mio cucito farebbe vergognare l'apprendista di un velaio. Il rammendatore qui mi fa pagare il doppio e la chiama lezione.",
	},
	["und.muse.w25.stitch.009"] = {
		"L'odore dei Reietti, più che di marcio, sa di erbe: sali d'imbalsamazione, salvia secca, qualcosa di amaro strofinato nelle cuciture. I più accurati profumano quasi di cassapanca.",
		"Da vicino, un Reietto che si cura sa di canfora ed erbe secche. Sono quelli che hanno smesso di badarci che senti dall'altro lato dell'anello.",
	},
	["und.muse.w25.stitch.010"] = {
		"Ti si sta aprendo una cucitura. Lì, sul colletto. No, dall'altra parte.",
		"Scusa, ti è caduto qualcosa dalla manica. Ah, un bottone. Meno male.",
		"Aspetta, ti pende un filo. Lo taglio, o quello tiene su qualcosa?",
	},
	["und.muse.w25.stitch.011"] = {
		"Certi Reietti lasciano l'osso scoperto e non si danno pena di coprirlo. Altri fasciano ogni vuoto con bende pulite, come se uno sconosciuto potesse svenire. Due dignità diverse allo stesso banco.",
		"Un Reietto nasconde ogni cucitura sotto una sciarpa avvolta tre volte; quello accanto va in giro con una costola in vista come una mensola. Nessuno dei due sembra disprezzare l'altro.",
	},
	["und.muse.w25.stitch.012"] = {
		"passa accanto alla nicchia di un rammendatore, dove aghi d'osso, di rame e d'acciaio pendono in fila per misura e il filo è avvolto su fusi più vecchi della città.",
		"indugia davanti a una nicchia dove un Reietto divide il filo per colore in vasetti di coccio, alzando ogni capo verso la lampada prima di scegliere.",
		"si ferma davanti al tavolo di un rammendatore, ordinato come quello di un cerusico: uncini, punteruoli, un vasetto di cera e un registro di nomi, ciascuno con la sua spunta.",
	},
	["und.muse.w25.stitch.013"] = {
		"I Reietti hanno le facce più sincere di Azeroth. Qualunque cosa sia successa loro è lì, cucita in bella vista.",
		"Quaggiù nessuno nasconde una cicatrice dietro un racconto. La cicatrice è il racconto, e i punti le fanno da punteggiatura.",
	},
	["und.muse.w25.stitch.014"] = {
		"Le dita di una guardia sono fasciate di cuoio dove i polpastrelli si sono consumati. Tamburellano lo stesso sull'asta dell'alabarda, per un'impazienza più vecchia della città.",
		"Cappucci di cuoio sui polpastrelli consumati, eppure la guardia li batte sull'asta dell'alabarda, irrequieta come ogni sentinella a fine turno.",
		"I guanti d'arme della guardia hanno le dita tagliate, e quel che spunta sotto è avvolto nello spago. Il tamburellare continua comunque.",
	},
	["und.muse.w25.stitch.015"] = {
		"Qui nel War Quarter i rammendatori sono i più svelti: un soldato si siede con l'avambraccio spaccato e poco dopo è di nuovo all'esercitazione, col filo nuovo.",
		"Nel War Quarter c'è un rammendatore accanto ai manichini. Nessuno sanguina, e le armi d'allenamento lasciano solo strappi da ricucire.",
	},
	["und.muse.w25.stitch.016"] = {
		"Quando l'osso mi è spuntato dal polso, l'ho fasciato per settimane. Ora lo lascio vedere. È mio, e ho smesso di chiedere scusa.",
		"Al polso mi si vede l'osso, dove la pelle ha ceduto. Prima lo nascondevo sotto il polsino. Ora tiro su la manica per contare le monete, come chiunque.",
	},
	["und.muse.w25.stitch.017"] = {
		"vede un Reietto fermarsi a una bancarella per comprare un solo ago, saggiandone la punta su un polpastrello che non sente niente.",
		"sta dietro a un Reietto che contratta sul prezzo del filo cerato con la stessa foga che altri mettono nel pane.",
		"nota un Reietto pagare un rocchetto di filo nero e avvolgersene subito qualche giro al polso, per non perderlo.",
	},
	["und.muse.w25.stitch.018"] = {
		"Bel lavoro, quella cucitura. Pagherei quel rammendatore per l'orlo del mantello.",
		"Che punti precisi. Meglio di qualunque rammendo abbia mai fatto a un calzino.",
	},
	["und.muse.w25.stitch.019"] = {
		"Una costola sporge dalla tunica di un Reietto, e qualcuno ne ha ricoperto la punta con un ditale d'ottone perché non si impigli nella stoffa. Gente pratica.",
		"Dove l'osso buca la pelle, i Reietti lo limano liscio perché non si impigli nelle maniche. La vanità non c'entra: è per le maniche.",
		"Un cappuccio d'ottone in cima a una costola nuda, per risparmiare la camicia. Ho visto meno buon senso nel vestire dei vivi.",
	},
	["und.muse.w25.tally.001"] = {
		"La banca tiene i suoi registri in una cripta che un tempo custodiva i morti. Gli scaffali vanno benissimo: erano fatti per cose lunghe e strette.",
		"Registri impilati nelle nicchie funerarie, col dorso in fuori, ciascuno con la sua etichetta. Le nicchie erano scavate per le bare. I conti, a quanto pare, ci riposano altrettanto bene.",
		"Le casseforti della banca stanno nelle vecchie alcove funerarie, una per nicchia, ordinate come i morti che ci giacevano prima.",
	},
	["und.muse.w25.tally.002"] = {
		"osserva un impiegato contare una pila d'argento solo al tatto, lo sguardo altrove, le dita che scorrono sulle monete come perline su un filo.",
		"aspetta mentre un impiegato conta le monete senza abbassare gli occhi; le dita rigide non ne sbagliano una, le labbra si muovono attorno a numeri che nessun altro sente.",
	},
	["und.muse.w25.tally.003"] = {
		"Da qualche parte in questa città dev'esserci un registro di tutti i debiti dei morti verso altri morti. Mi piacerebbe leggerlo. Non mi piacerebbe comparirci.",
		"Qui i debiti non muoiono col debitore: il debitore si rialza, e continua a pagare. Per uno strozzino dev'essere un sogno.",
		"Chiedi a un prestatore reietto degli interessi e otterrai un sorriso lungo e lento. Quando il tempo non costa niente, vince sempre chi sa aspettare.",
	},
	["und.muse.w25.tally.004"] = {
		"La casa d'aste va avanti a foglietti di carta, ciascuno numerato e appuntato: un'intera parete di piccole speranze. L'impiegato ne trova uno qualsiasi senza guardare.",
		"Dietro i banditori c'è una parete di foglietti appuntati, migliaia, e un Reietto che li conosce tutti a memoria. Anche ricordare è un mestiere.",
		"Il mio foglietto d'asta è da qualche parte su quella parete, fra migliaia. L'impiegato l'ha trovato subito, come si riconosce un volto noto in mezzo alla folla.",
	},
	["und.muse.w25.tally.005"] = {
		"Contale un'altra volta. Piano. Voglio godermela.",
		"Tutto qui? Nella borsa sembrava di più.",
		"Non arrotondare. Ogni rame di quelli è costato fatica.",
	},
	["und.muse.w25.tally.006"] = {
		"I registri più vecchi della banca sono tenuti a parte, legati con un cordino nero. Conti dei vivi, mi ha detto un impiegato, di prima della caduta. Nessuno li ha mai chiusi.",
		"Un impiegato ha accennato a conti aperti sotto il regno di Terenas e mai saldati. I correntisti sono morti, o peggio, o in fila dietro di me.",
		"Certi conti della banca sono più vecchi della città che li custodisce. L'impiegato sfoglia quelle pagine con più delicatezza delle altre.",
	},
	["und.muse.w25.tally.007"] = {
		"osserva un bottegaio impilare il rame in torrette da dieci, poi abbatterle e ricontarle una per una, come se le monete potessero aver cambiato idea.",
		"segue con lo sguardo un mercante che divide l'incasso in tre ciotole, rame, argento e oro; l'ultima è quasi vuota, eppure la tiene coperta con un panno.",
	},
	["und.muse.w25.tally.008"] = {
		"In cosa spende un Reietto? Filo, olio per lampade, reagenti, il rammendo di una giacca. Le piccole spese per tenere insieme un corpo e una dignità.",
		"Ho provato a indovinare per cosa risparmiasse il Reietto in fila davanti a me, in banca. Non cibo. Non una casa. Un buon cappotto, forse, e il lavoro d'ago per tenerlo addosso.",
		"Il denaro conta ancora per i morti. Non per il pane o per un letto, ma per le piccole cose dignitose: un cappotto, una candela, un cardine che non cigoli.",
	},
	["und.muse.w25.tally.009"] = {
		"Contando le monete in un angolo, alla luce di una lampada, mi accorgo che il suono si propaga. Tre archi più in là qualcuno si ferma ad ascoltare. In una città silenziosa il denaro parla forte.",
		"Ogni moneta che mi cade risuona sulla pietra e torna due volte. In una città così zitta, una borsa è una campana.",
		"Mi scivola un rame, e rotola e tintinna così a lungo che comincio a sentire di dover chiedere scusa alla città.",
	},
	["und.muse.w25.tally.010"] = {
		"Scrivilo. Due volte. Quaggiù non mi fido della mia memoria.",
		"Mettete il mio nome nel registro, per favore. Scritto bene: è tutto quello che ho.",
	},
	["und.muse.w25.tally.011"] = {
		"La banca non chiude mai, perché sotto terra nessuno saprebbe dire quando sia l'ora di chiudere. Gli impiegati restano, e le monete pure.",
		"Nessun orario appeso alla banca. Quando l'ho chiesto, l'impiegato ha avuto l'aria perplessa: essere aperta è semplicemente ciò che la banca è, come la pietra è ciò che sono i muri.",
	},
	["und.muse.w25.tally.012"] = {
		"lancia un'occhiata a un impiegato che ricopia a lume di candela una pagina di conti sbiadita, parola per parola, perché il vecchio inchiostro possa finalmente andarsene.",
		"trova un impiegato chino su due registri affiancati, intento a ricopiare con cura infinita quello che si sbriciola in quello nuovo, la candela consumata quasi fino al piattino.",
		"si attarda a guardare un impiegato che posa un righello sotto una riga di cifre sbiadite e la ricopia, numero per numero, in un registro pulito.",
	},
	["und.muse.w25.tally.013"] = {
		"Oro da Orgrimmar, argento da Thunder Bluff, e tutto finisce nella stessa cripta sotto Lordaeron. La borsa dell'Orda sta insieme come l'Orda stessa: con cura, e con un po' di diffidenza.",
		"Le monete del Capoguerra e quelle dei Reietti sono dello stesso metallo. Gli impiegati le contano senza commenti. Qualunque cosa pensino l'uno dell'altro i capi, la banca ha fatto la sua pace.",
		"L'oro degli orchi e quello dei Reietti dormono fianco a fianco nella stessa cripta. Alleati migliori in cassaforte che al tavolo del consiglio, forse.",
	},
	["und.muse.w25.tally.014"] = {
		"L'impiegato ha l'abitudine di battere due volte ogni moneta prima di impilarla. Forse un vezzo da mercante di prima, forse un tic lasciato dalla tomba. In ogni caso, è la cosa più vivace della sala.",
		"Tic, tic, in pila. Lo fa con ogni singola moneta, e si vede che lo fa da prima che questa città fosse una città.",
	},
	["und.muse.w25.tally.015"] = {
		"Leggi i prezzi dell'asta e sai cosa sta facendo il mondo: quando il lino è caro, da qualche parte qualcuno sta fasciando una guerra.",
		"Le tavole dei banditori valgono più di qualsiasi gazzetta. Ferro in rialzo, stoffa in calo, e metà degli avventurieri del mondo sono corsi dietro alla stessa voce.",
		"Quando all'asta il ferro sale, da qualche parte i fabbri hanno da fare. Le tavole dei prezzi si leggono come una lettera dal mondo di sopra.",
	},
	["und.muse.w25.tally.016"] = {
		"segue con gli occhi un giovane troll che conta il pagamento sulle dita lunghe, perde il conto e ricomincia, mentre il mercante aspetta senza il minimo segno di impazienza.",
		"guarda un troll ricontare per la terza volta un pugno d'argento; il mercante dietro al banco aspetta e basta, paziente come la pietra.",
	},
	["und.muse.w25.tally.017"] = {
		"Un impiegato mi ha spiegato che certi depositi non hanno un proprietario vivo, né uno morto che se ne ricordi. La banca li tiene comunque. Qualcuno potrebbe ancora venire a chiedere.",
		"In banca ci sono cassette che nessuno reclama da quando la città fu presa, dice l'impiegato. Le spolverano lo stesso, e anche la spolveratura finisce nel registro.",
		"Una cassetta mai reclamata porta un nome che l'impiegato non riesce più a leggere. La conservano lo stesso, nel caso arrivi qualcuno che ci riesca.",
	},
	["und.muse.w25.tally.018"] = {
		"Un deposito, grazie. E se qualcuno chiede, non mi avete mai visto e non ho un soldo.",
		"Mettetelo al sicuro. Più al sicuro di me, possibilmente.",
	},
	["und.muse.w25.tally.019"] = {
		"Un impiegato ha morso una moneta per provarla, per un'abitudine più vecchia dei denti che mordevano. I denti non sono più quelli di una volta. La moneta è passata lo stesso.",
		"Ho visto un mercante saggiare un pezzo d'oro su una pietra di paragone, poi su una seconda, poi alzarlo verso la lampada. I morti hanno tutte le ragioni per volerne essere certi.",
	},
	["und.muse.w25.tally.020"] = {
		"Oro, argento, rame e un bottone. Il bottone lo tengo.",
		"La banca chiede interessi, o soltanto pazienza?",
	},
	["und.muse.w25.tally.021"] = {
		"avanza lungo il banco delle aste dietro un orco, un troll e due Reietti, tutti intenti a leggere la stessa lista di lotti con lo stesso leggero cipiglio.",
		"aspetta al banco dei banditori mentre un impiegato legge un foglietto con voce secca e monotona, e tre popoli diversi si sporgono insieme per sentire la cifra.",
	},
	["und.muse.w25.terenas.001"] = {
		"Re Terenas regnava dalle sale proprio sopra queste pietre. I Reietti che ne ricordano il volto lo nominano di rado, e sempre con cautela.",
		"Alcuni dei morti di quaggiù si accalcavano lungo le strade al passaggio di re Terenas. Chiedi, e qualcuno ti dirà il colore del suo mantello, e niente di più.",
		"Terenas regnò a lungo e, a sentire i più quaggiù, bene. Me l'ha detto un facchino reietto, aggiungendo che un buon re non serve a niente contro il proprio figlio.",
	},
	["und.muse.w25.terenas.002"] = {
		"ascolta un anziano scrivano reietto elencare in ordine i re di Lordaeron, lentamente, fermandosi prima dell'ultimo.",
		"sente un Reietto ripetere a uno più giovane la linea dei re, come per controllare che i nomi siano ancora al loro posto.",
		"coglie un mercante reietto mentre corregge un cliente sull'anno dell'incoronazione di Terenas, con garbo e con assoluta certezza.",
	},
	["und.muse.w25.terenas.003"] = {
		"Il principe salì i gradini fino al trono del padre come per inginocchiarsi. Quello che fece invece è la ragione per cui questa città esiste.",
		"Un figlio entra nella sala del padre, si inginocchia e si rialza con la spada in pugno. Ogni Reietto a cui l'ho chiesto racconta questo pezzo allo stesso modo, piatto, come se lo annoiasse. Non lo annoia.",
		"Un padre sul trono, un figlio in ginocchio davanti a lui. Il resto i Reietti lo raccontano con meno parole possibili, e nessuna è «principe».",
	},
	["und.muse.w25.terenas.004"] = {
		"Terenas ha pagato tutta questa pietra e non è mai sceso a vederla. Peccato: ha retto meglio della sua dinastia.",
		"Volte magnifiche. Le ha pagate un re. Dubito che si immaginasse gli inquilini.",
		"Quaggiù era tutto proprietà della corona. I nuovi padroni non si sono presi il disturbo delle carte.",
	},
	["und.muse.w25.terenas.005"] = {
		"Ai suoi tempi Lordaeron era il più grande dei regni umani, dicono gli scrivani reietti: i campi più vasti, le strade più trafficate, più campane di tutti. Ora le sue campane finiscono nelle casse dei mercanti, vendute a peso.",
		"Un tempo questo era il cuore del regno umano più forte del nord. Me l'ha detto un mercante reietto mentre pesava chiodi, senza alzare gli occhi.",
		"Un tempo Tirisfal sfamava mezzo regno, mi ha detto uno scrivano reietto, battendo il dito su una colonna del registro. Tiene ancora i conti dei raccolti, per abitudine, di campi che nessuno semina.",
	},
	["und.muse.w25.terenas.006"] = {
		"Credo di essermi {g:inginocchiato|inginocchiata}, una volta, davanti al re. Non a Terenas in persona: al suo stendardo che passava. Le mie ginocchia lo ricordano meglio di me.",
		"Dentro di me c'è ancora un suddito di Terenas che pagava le tasse e brontolava. Di quella persona trovo poco altro. Il brontolio, soprattutto.",
	},
	["und.muse.w25.terenas.007"] = {
		"si ferma davanti a un frammento di vernice blu reale su un pilastro, il colore del regno, quasi tutto scrostato.",
		"passa il pollice su una striscia sbiadita di blu e oro alla base di un arco, l'ultimo resto di qualche decoro regale che nessuno si è preso la briga di raschiare.",
	},
	["und.muse.w25.terenas.008"] = {
		"Prima della capitale ci fu Stratholme: il principe diede alle fiamme un'intera città piuttosto che lasciarla alla piaga. Qualche Reietto dice che quella volta aveva ragione. Lo dice a voce bassissima.",
		"Chiedi di Stratholme e un Reietto ti dirà che il principe la rase al suolo prima che la piaga finisse il lavoro. Poi ti chiederà se tu avresti fatto meglio. Nessuno risponde.",
	},
	["und.muse.w25.terenas.009"] = {
		"Gli orchi che camminano in queste sale un tempo stavano chiusi nei campi di re Terenas. Ora ne visitano le cantine da alleati di chi ci abita. La storia ha un umorismo storto.",
		"Terenas pagava per tenere gli orchi dietro i recinti. Adesso gli orchi scendono le sue scale da ospiti, e della sua corte non è rimasto nessuno di vivo a protestare.",
		"Il regno che rinchiudeva gli orchi ora presta le fondamenta all'Orda di un orco. Uno scrivano reietto l'ha chiamata la barzelletta più lenta mai raccontata.",
	},
	["und.muse.w25.terenas.010"] = {
		"Strano. Quaggiù tutti sanno esattamente dove morì il re, e nessuno lo indica mai.",
		"Re Terenas salta fuori spesso, in questa città. Sempre a metà frase, mai all'inizio.",
		"Ci avete fatto caso? Qui nessuno lo chiama il re. Solo Terenas, come un vicino che ha cambiato casa.",
	},
	["und.muse.w25.terenas.011"] = {
		"Lassù, per le strade, la gente gettava petali quando il principe entrò in città. Alcuni di loro adesso sono quaggiù. Mi chiedo quanti ricordino di averli gettati.",
		"Una folla acclamò un figlio che rientrava, e il figlio uccise il re prima che le grida si spegnessero. Metà di quella folla ora vende candele e corde in questa città.",
		"La capitale acclamò il suo principe, mi ha raccontato una Reietta, e lei era tra la folla. Applaudiva anche lei. L'ha detto come si confessa un debito.",
	},
	["und.muse.w25.terenas.012"] = {
		"Nel Trade Quarter c'è un Reietto che usa ancora le misure del vecchio regno: l'oncia reale, la iarda reale. Nessun altro le adopera. Lui non pesa niente in nessun'altra misura.",
		"Certi Reietti fanno ancora i conti nella moneta della vecchia corona, come se il regno potesse un bel momento mandare qualcuno a controllare i registri.",
	},
	["und.muse.w25.terenas.013"] = {
		"osserva un facchino reietto portarsi due dita alla fronte sotto un arco regale, per quella che sembra un'abitudine radicatissima.",
		"nota una guardia reietta raddrizzarsi appena sotto il logoro fregio del regno, poi riprendersi e tirare dritto.",
		"nota un Reietto dall'aria anziana inchinarsi appena verso il soffitto e le sale in rovina che ci stanno sopra, prima di rimettersi a smistare chiodi.",
	},
	["und.muse.w25.terenas.014"] = {
		"Quello che i Reietti non perdonano, mi ha detto uno scrivano, non è la spada. È quanto il regno lo amava, prima.",
		"A Lordaeron il principe piaceva a tutti. Così mi ha detto un rammendatore reietto, cucendo, e ha tirato il filo più del necessario.",
	},
	["und.muse.w25.terenas.015"] = {
		"Ogni strada di Tirisfal un tempo portava alla capitale, e ogni carro portava qualcosa ai suoi mercati. Le strade lassù ci sono ancora. È la meta che è scesa di sotto.",
		"La grande strada di Lordaeron arrivava dritta alle porte di questa città. I morti continuano a percorrerla, per rispetto o per abitudine, difficile dire quale.",
	},
	["und.muse.w25.terenas.016"] = {
		"Le cripte di un re, il tradimento di un principe, la città di una regina. Lordaeron non ha mai fatto niente a metà.",
		"Cripte reali trasformate in capitale. Dite quel che volete, ma qui sanno come riciclare un edificio.",
		"L'hanno costruita i re, l'ha svuotata la piaga, ci si sono trasferiti i morti. Ogni città ha una storia. Questa ci ride sopra.",
	},
	["und.muse.w25.terenas.017"] = {
		"Da un tavolo del consiglio, lassù in quelle sale, Terenas teneva uniti i regni umani contro gli orchi. Adesso gli orchi fanno compere al piano di sotto.",
		"Qui batteva il cuore della vecchia Alleanza, prima che si spezzasse. Gli stendardi sotto le volte ora sono dei Reietti, e nessuno si è preso il disturbo di spiegarlo alla pietra.",
	},
	["und.muse.w25.terenas.018"] = {
		"indugia dove qualcuno ha disegnato col gesso una piccola corona su un muro e, sotto, un segno che la cancella. Nessuno l'ha mai pulita.",
		"trova graffita in basso su un muro la sagoma di una corona attraversata da una crepa, i contorni ammorbiditi da tante maniche passate di lì.",
		"s'imbatte in una piccola corona incisa su un gradino, resa poco profonda da anni di piedi che non guardano mai in basso.",
	},
	["und.muse.w25.tincture.001"] = {
		"A un banco di erbe, uno speziale rigira un mazzo di foglie argentate, non annusa niente, controlla gli steli contro la luce e paga senza contrattare. Sanno esattamente cosa vogliono.",
		"Vedere uno speziale comprare erbe è come vedere un gioielliere comprare pietre: ogni stelo alzato verso una lampada, ogni foglia contata, il prezzo pagato senza una parola.",
	},
	["und.muse.w25.tincture.002"] = {
		"si attarda davanti a una rastrelliera di fialette sul banco di un mercante, ognuna di un colore diverso, disposte dal paglierino più chiaro a un rosso così scuro da sembrare nero.",
		"si sofferma davanti a uno scaffale di fiale tappate disposte come la scatola di un pittore: ambra, un azzurro netto e tagliente, un rosa lattiginoso, e una che sembra non avere colore.",
		"scorre con lo sguardo la fila di tinture di un mercante e scopre che i colori si ripetono senza nessun ordine, come se seguissero una regola che un estraneo non deve conoscere.",
	},
	["und.muse.w25.tincture.003"] = {
		"La bottiglia più bella sullo scaffale di uno speziale è sempre quella messa fuori portata. Ho imparato ad ammirare i colori a distanza di cortesia.",
		"Un viola così limpido che sembra luce versata nel vetro. Il venditore l'ha spostato fuori dalla mia portata prima che chiedessi il prezzo. Giusto così.",
	},
	["und.muse.w25.tincture.004"] = {
		"Quanto per quella blu? E a cosa serve? Anzi, dimmi solo il prezzo.",
		"Prenderei qualcosa per il mal di schiena, se vendete roba che fa solo quello.",
		"Quella ha il colore di un livido. È un avvertimento o un consiglio?",
	},
	["und.muse.w25.tincture.005"] = {
		"I viaggiatori vendono agli speziali le cose più strane: una sacca di veleno di ragno, una manciata di muschio delle tombe, i denti di qualche bestia di palude. Le esaminano una per una come lettere di un vecchio amico.",
		"Porta a uno speziale un barattolo di qualcosa che nessuno vuole, una ghiandola, una zanna, un pezzo di squama, e guarda come gli cambia la faccia. È quanto di più simile alla gioia io abbia visto quaggiù.",
		"Nessun altro in città si illumina quanto più una cosa puzza. Porta agli speziali qualcosa di schifoso da un acquitrino e avrai la loro amicizia, o quel che ne fa le veci.",
	},
	["und.muse.w25.tincture.006"] = {
		"guarda un venditore contare le gocce da una bottiglia scura dentro una tazzina grande come un ditale, muovendo le labbra a ogni goccia, e fermarsi a un numero che non dice mai ad alta voce.",
		"resta accanto a un venditore reietto che lascia cadere le gocce una per una in una minuscola coppa, contando in silenzio, e tappa la bottiglia nell'istante giusto.",
	},
	["und.muse.w25.tincture.007"] = {
		"Non tutte le tinture di quaggiù sono veleni. Un'impiegata reietta mi ha mostrato una bottiglietta scura che si strofina sui polsi per rallentare l'usura. 'Manutenzione,' l'ha chiamata, e l'ha rimessa via.",
		"Certe bottiglie degli speziali, ho scoperto, servono solo a tenere insieme un corpo un po' più a lungo. I Reietti le comprano come i vivi comprano l'unguento: senza farne parola, e spesso.",
	},
	["und.muse.w25.tincture.008"] = {
		"I polpastrelli tradiscono uno speziale: macchiati di blu, di giallo, di un arancio ruggine, colori sovrapposti come gli anelli di un albero. Uno che ho incrociato aveva le dita come lo straccio di un pittore.",
		"Ogni speziale che incrocio ha i polpastrelli tinti a fasce, ocra su blu su un verde che non va più via. Anni di lavoro, scritti a macchie.",
		"Un pollice grigio tinto di viola scuro mi indica lo scaffale giusto. Le mani di ogni speziale sono un registro del lavoro, tenuto a colori.",
	},
	["und.muse.w25.tincture.009"] = {
		"No, non lo assaggio. La mia lingua mi piace del colore che ha.",
		"Quel giallo l'ho visto una volta sola, su una rana che stava molto male.",
	},
	["und.muse.w25.tincture.010"] = {
		"Qui gli scaffali di barattoli salgono lungo le pareti, e ognuno coglie la luce delle lampade nel suo colore. Se non fosse per l'odore, sarebbe la stanza più bella della città.",
		"L'Apothecarium brilla dei suoi scaffali: file di barattoli colorati, illuminati da dietro, come una vetrata colorata fatta a pezzi e messa in bottiglia.",
	},
	["und.muse.w25.tincture.011"] = {
		"osserva uno speziale pesare un sacchetto di radici secche contro un pesetto di ferro, aggrottare la fronte, togliere una radice e rimettere tutto sul piatto.",
		"vede uno speziale a un banco rovesciare un sacco di radici secche, dividerle per lunghezza con dita grigie e svelte, e restituire quelle corte.",
	},
	["und.muse.w25.tincture.012"] = {
		"Tanti speziali, si dice, erano medici ed erboriste a Lordaeron prima della piaga. Sanno ancora quale radice fa scendere la febbre. Solo che adesso ne fanno altri usi.",
		"Prima della caduta, qualcuno di loro avrà venduto sciroppo per la tosse nelle botteghe di paese. Le mani ricordano le erbe. È cambiato quello che le mani ne ricavano.",
	},
	["und.muse.w25.tincture.013"] = {
		"Mi è passata accanto una Reietta con una scia di lavanda, leggera e studiata. Qualcuno della Royal Apothecary Society, mi dicono, prepara roba del genere per conto suo, per chi vuole profumare come una persona, almeno per un po'.",
		"Quaggiù c'è un piccolo commercio di profumi, mi ha sussurrato un mercante, miscelati dagli speziali nei ritagli di tempo per i morti che hanno nostalgia di un odore gentile.",
	},
	["und.muse.w25.tincture.014"] = {
		"sussulta quando una fiala scivola dal vassoio di uno speziale di passaggio, e si rilassa solo quando una mano grigia la acchiappa al volo senza nemmeno guardare.",
		"coglie l'istante in cui una boccetta cade dal vassoio di uno speziale e viene afferrata a un palmo dalla pietra, senza che lo speziale rallenti il passo.",
	},
	["und.muse.w25.tincture.015"] = {
		"C'è un banco che non fa altro che ricomprare fiale vuote, sciacquate o no. Gli speziali pagano un rame l'una. In questa città anche i vuoti hanno una seconda vita.",
		"Un vecchio Reietto ritira bottiglie vuote a un rame l'una e le divide per misura in casse destinate agli speziali. Quaggiù niente di vetro muore facilmente.",
	},
	["und.muse.w25.tincture.016"] = {
		"aggira con cautela una sola goccia ambrata sul lastricato, che sta scavando in silenzio una piccola fossetta tonda nella pietra.",
		"nota sul pavimento una macchia grande come una moneta, dove qualcosa versato tempo fa ha corroso la pietra fino a farne una conca liscia e vetrosa.",
	},
	["und.muse.w25.tincture.017"] = {
		"Proprio ora uno speziale ha venduto una pozione curativa a un orco e gli ha spiegato la dose tre volte, piano, contando sulle dita. L'orco sembrava offeso. Lo speziale sembrava scrupoloso.",
		"Ho visto uno speziale dare un intruglio rosso a un troll con un avvertimento sulla dose, ripetuto due volte e poi inciso sul tappo. Qualunque cosa pensino dei vivi, gli sprechi non li sopportano.",
	},
	["und.muse.w25.tincture.018"] = {
		"Due di quelle verdi, una trasparente, e niente di quella roba che bolle per conto suo.",
		"Solo quelle curative, grazie. Le altre possono restare sullo scaffale a riflettere su quello che hanno fatto.",
	},
	["und.muse.w25.tincture.019"] = {
		"guarda la luce di una lampada attraversare una fiala sul banco di un mercante e posare sulla pietra dietro un piccolo punto tremolante di luce rosata.",
		"nota una bottiglia di tintura azzurra proiettare il suo colore sul muro dietro il banco, una macchiolina di luce fredda che trema quando passa qualcuno.",
		"vede la manica di un passante sfiorare il banco, e una dozzina di riflessi colorati saltare sulla pietra e posarsi, come pesci spaventati.",
	},
	["und.muse.w25.tincture.020"] = {
		"'Ogni rimedio è un veleno con le buone maniere,' mi ha detto uno speziale mentre incartava il mio acquisto. Non ho chiesto quale dei due avessi comprato.",
		"Senza che chiedessi, uno speziale mi ha spiegato che tra una cura e un veleno c'è di mezzo un cucchiaino. Poi mi ha dato il resto, e il cucchiaino.",
	},
	["und.muse.w25.trade.001"] = {
		"Un sarto lavora a un cappotto con gli spilli stretti fra le labbra, un'abitudine che da vivo non costava nulla e ora costa ancora meno. Le cuciture vengono dritte come righelli.",
		"I sarti di questa città cuciono con una regolarità che non ho visto altrove. Mani che non tremano e non si stancano fanno un orlo finissimo.",
		"Un sarto spezza un filo coi denti ingialliti, liscia la cucitura col pollice e solleva il cappotto verso la lampada. Nessun sarto vivo è mai sembrato più fiero.",
	},
	["und.muse.w25.trade.002"] = {
		"studia un conciatore che spinge una lesina attraverso una pelle spessa, il braccio rigido che compie lo stesso tragitto a ogni colpo, i fori regolari come una riga di stampa.",
		"indugia al banco di un conciatore, dove strisce di cuoio pendono da un'asta e una mano morta liscia un bordo con una stecca d'osso, avanti e indietro, paziente come l'acqua.",
	},
	["und.muse.w25.trade.003"] = {
		"Metà del cuoio buono di questa città è arrivata da Mulgore sulla schiena di un tauren, immagino, e l'altra metà viene da bestie che cercavano di mangiarsi chi le ha scuoiate.",
		"Le pelli migliori sulle rastrelliere dei conciatori vengono dalle pianure di Kalimdor. I Reietti sanno cucire qualsiasi cosa, ma non sanno allevare un kodo.",
	},
	["und.muse.w25.trade.004"] = {
		"Cosa vendono i morti ai vivi: filo, aghi, olio per lampade, vetro fine e una scorta infinita di pazienza. Cosa comprano: pelli, ferro e qualsiasi cosa venga da un campo che ancora dà frutti.",
		"I mercanti orchi portano ferro e pelli; i Reietti rimandano indietro vetreria, tinture e filo buono. Nessuna delle due parti ama l'odore dell'altra, e il commercio va avanti lo stesso.",
		"Il commercio coi vivi si regge sul bisogno, non sull'amicizia. Gli orchi hanno bisogno di vetro e filo, i Reietti di ferro e pelli. Ciascuno conta due volte le monete dell'altro.",
	},
	["und.muse.w25.trade.005"] = {
		"aggira una pila di casse imbrattate di segni goblin, mentre un facchino reietto controlla ogni coperchio su una lista con un dito ossuto.",
		"fa largo a un facchino che spinge casse odorose di catrame e di posti lontani; gli sgorbi goblin sui coperchi sono il colore più vivace del corridoio.",
	},
	["und.muse.w25.trade.006"] = {
		"Le fucine dei fabbri sono i posti più caldi della città, e i Reietti che ci lavorano sembrano non accorgersi affatto del calore. Gli orchi che comprano da loro stanno più vicini del necessario.",
		"Una fucina arde nel buio delle volte, e il fabbro accanto lavora a mani nude, indifferente alle scintille. Sono i clienti a sussultare.",
		"L'incudine del fabbro risuona sotto le volte, e ogni eco torna indietro un po' più fredda di come è partita.",
	},
	["und.muse.w25.trade.007"] = {
		"I tintori restano sui colori scuri: neri, verdi profondi, il viola degli stendardi. Un tintore mi ha detto che in questa città le stoffe vivaci si vendono male: nessuno vuole spiccare contro la pietra.",
		"Una pezza giallo acceso giace invenduta in fondo al tavolo del tintore, un po' sbiadita. I clienti comprano nero, prugna e verde bottiglia, e così sarà per sempre.",
	},
	["und.muse.w25.trade.008"] = {
		"indugia presso un candelaio che immerge gli stoppini in una pentola di sego, una volta dopo l'altra, e a ogni passata la candela ingrossa di un capello.",
		"conta le candele che si induriscono su una rastrelliera, cento o più, ciascuna intinta da un Reietto che non guarda mai la pentola.",
	},
	["und.muse.w25.trade.009"] = {
		"In una città senza finestre, i candelai devono essere gli artigiani più ricchi di tutti. La luce è l'unica cosa che compra ogni cliente.",
		"Olio, stoppini, ceri, vetri per lanterne: quaggiù il commercio della luce non rallenta mai. Ogni bottega ne vende un po', qualunque altra cosa venda.",
	},
	["und.muse.w25.trade.010"] = {
		"Avete qualcosa che tenga gli stivali asciutti, quaggiù? Lo pago il doppio.",
		"Vi capitano mai troll che chiedono qualcosa contro l'umidità? Ne prenderei due anch'io.",
	},
	["und.muse.w25.trade.011"] = {
		"Un fabbro orco e un fabbro reietto discutono su un cardine, ciascuno convinto che il metodo dell'altro sia sbagliato. È la lite più amichevole che abbia visto in città.",
		"Due fabbri, uno dalla pelle verde e uno morto da tempo, chini sullo stesso cardine a dissentire nei dettagli. Le alleanze sono fatte di momenti così.",
	},
	["und.muse.w25.trade.012"] = {
		"Mi ha detto un sarto che lassù, nella vecchia capitale, sarti e fabbri avevano le loro corporazioni, con sale, stendardi e giorni di festa. Qualcuno dei vecchi iscritti esercita ancora il mestiere sotto queste volte, senza le sale.",
		"Un fabbro mi ha raccontato che nella vecchia capitale c'erano corporazioni orgogliose, con sigilli e regolamenti. I regolamenti sono sopravvissuti meglio degli iscritti. Qualcuno li segue ancora, per testardaggine.",
	},
	["und.muse.w25.trade.013"] = {
		"osserva un calzolaio che applica un tacco nuovo a uno stivale consumato dagli anelli infiniti e lo posa accanto a una dozzina d'altri in attesa della stessa riparazione.",
		"passa davanti all'angolo di un calzolaio, dove le suole sul banco sono tutte consumate allo stesso modo, sul bordo esterno, da una città che gira sempre nello stesso senso.",
	},
	["und.muse.w25.trade.014"] = {
		"I conciatori di qui conoscono la concia meglio di molti nelle pianure. La Madre Terra ha dato le pelli al mio popolo; queste mani morte danno loro una seconda vita.",
		"Un conciatore reietto mi ha chiesto da quale mandria potesse venire una pelle appesa alla rastrelliera, e ha ascoltato la risposta fino all'ultima parola. Strano conforto, trovare rispetto per le pianure così in fondo sotto terra.",
	},
	["und.muse.w25.trade.015"] = {
		"L'acciaio dei Reietti è buono, glielo concedo. Forgiato a freddo, silenzioso, senza vanterie. Ma preferirei comprarlo da qualcuno che ride.",
		"Un fabbro reietto dice un prezzo onesto e non cerca di alzarlo discutendo. A Orgrimmar sarebbe un insulto. Qui è semplicemente il loro modo, e io quasi me ne offendo.",
	},
	["und.muse.w25.trade.016"] = {
		"Gli istruttori di mestiere insegnano ai vivi con la stessa pazienza piatta che riserverebbero ai morti. Un errore viene indicato, mai rimproverato. Si impara in fretta quando nessuno alza la voce.",
		"Ho visto un istruttore reietto mostrare a un troll come tenere un ago. Niente lodi, niente rimproveri: solo lo stesso gesto ripetuto finché la mano del troll non lo imitava.",
	},
	["und.muse.w25.trade.017"] = {
		"Chi ti ha insegnato quel punto? Chiunque fosse, aveva pazienza.",
		"Lavoro splendido. Accettate ordini anche dai vivi, o solo dai morti?",
		"Che cucitura. Chiederei quanto ci è voluto, ma temo che la risposta farebbe male.",
	},
	["und.muse.w25.trade.018"] = {
		"C'è un serraturiere, lungo l'anello, capace di aprire qualsiasi cosa, e glielo chiedono di continuo: Reietti che hanno dimenticato dove hanno messo una chiave, o di chi fosse.",
		"Il mestiere del serraturiere non rallenta mai. I morti perdono le chiavi come chiunque altro, e alcuni possiedono serrature più vecchie della città.",
	},
	["und.muse.w25.trade.019"] = {
		"guarda un cuoco reietto mescolare una pentola per gli ospiti paganti senza assaggiare nulla, giudicando lo stufato dal colore e dai versi che fanno gli orchi.",
		"nota un cuoco che a un banco condisce uno stufato a memoria, senza mai assaggiarlo, e i troll in attesa delle ciotole sembrano molto soddisfatti.",
	},
	["und.muse.w25.trade.020"] = {
		"scavalca un tratto di corda nuova stesa lungo il passaggio, mentre in fondo un cordaio cammina all'indietro torcendo i trefoli con un giro lento e regolare.",
		"aspetta che passi un cordaio che arretra svolgendo una corda che si tende man mano, l'intero corridoio trasformato in bottega per la lunghezza di una fune.",
	},
	["und.muse.w25.trade.021"] = {
		"Un tauren sta comprando aghi dei Reietti, i più fini dell'anello, e li solleva uno per uno tra due dita enormi come fili di paglia.",
		"I tauren scendono quaggiù per gli aghi, mi dicono. Nelle pianure nessuno li fa così sottili, e in questa città nessuno ha mani che li richiedano più grossi.",
	},
	["und.muse.w25.vault.001"] = {
		"Qui le volte sono a botte, semplici e pesanti: quelle che un muratore costruisce quando l'unica richiesta è che non crollino.",
		"Niente costoloni né fregi sulla maggior parte di questi soffitti: solo una lunga mezza botte di pietra, posata filare dopo filare, che regge una città in rovina senza lamentarsi.",
		"Volte nude, niente intagli, niente colore. Qualcuno ha costruito questi soffitti per portare peso, e non hanno mai finto altro.",
	},
	["und.muse.w25.vault.002"] = {
		"passa il palmo lungo la base di un contrafforte spesso come una casa, dove la pietra è diventata scura e liscia sotto secoli di mani di passaggio.",
		"si ferma accanto a uno dei grandi pilastri che reggono la volta dell'anello e lo squadra a lungo, come si guarderebbe un gigante addormentato.",
		"dà una pacca al fianco di un pilastro massiccio passandogli accanto, come a un vecchio cavallo da tiro, e la pietra la accoglie con la stessa pazienza.",
	},
	["und.muse.w25.vault.003"] = {
		"Sopra questa volta giacciono le macerie di un palazzo. Cerco di non calcolare quanto ne poggi sulla pietra che ho sulla testa.",
		"Tutto il peso di una capitale caduta, retto da archi pensati per una cantina. I muratori erano dei geni o molto fortunati, e preferisco non scoprire quale delle due.",
		"Ho contato i filari della volta sopra di me e a quaranta ho perso il conto. Su ognuno di loro aspettano le macerie di un palazzo.",
	},
	["und.muse.w25.vault.004"] = {
		"Gli anelli non furono scavati tutti insieme. Si capisce dai giunti: i muri interni sono più vecchi, più serrati, tagliati da scalpellini che dovevano rendere conto a un re.",
		"Camminando dal centro verso l'esterno la muratura ringiovanisce, anello dopo anello, come un tronco letto al contrario.",
		"I giunti raccontano la storia meglio di qualsiasi cronaca: stretti e fini dove ha costruito il regno, grossolani e abbondanti dove hanno scavato i morti, dopo.",
	},
	["und.muse.w25.vault.005"] = {
		"Chi ha costruito questo soffitto non ha mai pensato che qualcuno volesse guardarlo. Giusto. Nemmeno io.",
		"Bella volta. La ammirerò come si deve quando avrò la certezza che resta su.",
	},
	["und.muse.w25.vault.006"] = {
		"nota che le torce lungo l'anello sono fissate proprio dove la volta nasce dal muro, così che ogni arco sia illuminato dai propri piedi.",
		"segue la fila di mensole lungo la parete, una ai piedi di ogni costolone, ciascuna con la sua lampada dove gli antichi costruttori l'avevano voluta.",
		"osserva che ogni lampada lungo questa curva pende alla stessa altezza, un palmo sotto l'imposta dell'arco, come se i costruttori avessero misurato la luce insieme alla pietra.",
	},
	["und.muse.w25.vault.007"] = {
		"Una volta è una promessa fatta di pietra: tutto quello che sta sopra resterà sopra. Il regno ha infranto ogni promessa tranne, curiosamente, queste.",
		"È caduto il palazzo, sono cadute le mura, è caduto il re. Le volte delle cantine hanno tenuto. C'è una lezione, ma non so per chi.",
		"I re mancarono alla parola, le mura cedettero, la corona finì nel fango. Queste volte sono l'unica parte di Lordaeron che abbia fatto ciò per cui era stata costruita.",
	},
	["und.muse.w25.vault.008"] = {
		"Ogni arco di questo anello ha la sua chiave di volta, e su metà di esse qualcuno ha inciso un piccolo segno. Marchi di scalpellino o conti dei Reietti: in ogni caso, qualcuno tiene il conto.",
		"Sulle chiavi di volta ci sono piccoli segni incisi: una croce, un cerchio, un dente storto. Una guardia mi ha detto che sono i marchi degli antichi muratori, per farsi pagare ogni arco posato.",
	},
	["und.muse.w25.vault.009"] = {
		"Il grande anello l'avranno tracciato con un compasso grande come un campo: un picchetto al centro, una corda e una squadra che camminava lungo la curva. Sotto i piedi si sente ancora quanto è giusto.",
		"Un anello così largo non viene rotondo per caso. Qualcuno è rimasto in mezzo con una corda e molta pazienza, generazioni prima della piaga.",
		"Mettiti in qualunque punto del grande anello e guardalo per lungo: la curva non tentenna mai. L'ha tracciata una squadra con picchetti e corda, molto prima che chiunque qui fosse morto.",
	},
	["und.muse.w25.vault.010"] = {
		"alza lo sguardo quando un pizzico di polvere scende da una fessura della volta, e nota che i Reietti intorno non lo alzano affatto.",
		"si toglie dalla spalla una scaglia di vecchia malta, caduta da chissà quale altezza, e decide di non cercarne l'origine.",
	},
	["und.muse.w25.vault.011"] = {
		"Conosco questa volta dalle sue macchie, come i vivi conoscono un soffitto dalle crepe: quella a forma di mano, quella che si allarga un poco ogni anno.",
		"Sulla volta sopra la mia solita panca c'è una macchia d'acqua a forma di cane in corsa. L'ho vista crescere di un dito dal mio risveglio.",
	},
	["und.muse.w25.vault.012"] = {
		"Queste volte furono scavate basse e lunghe per le bare, non per la folla. I Reietti hanno alzato il pavimento in un punto e l'hanno abbassato in un altro per fare di una fila di sepolture una strada.",
		"Si vede dove finisce il vecchio soffitto della cripta e comincia il nuovo: il primo è liscio e paziente, il secondo scavato in fretta, da gente che aveva più bisogno di spazio che di bellezza.",
		"Una fila di sepolture è una cattiva forma per una strada, troppo lunga e troppo bassa, ma i Reietti l'hanno fatta funzionare. Hanno abbassato il pavimento di un gradino e trasformato i ripiani delle bare in panche.",
	},
	["und.muse.w25.vault.013"] = {
		"La spinta di una volta deve finire da qualche parte. Quaggiù finisce nella roccia stessa: per questo i muri si allargano alla base, come un facchino che si puntella per sollevare un carro.",
		"Sottoterra non servono archi rampanti; il lavoro lo fa la terra. I muri si limitano ad allargarsi alla base e a piantare i talloni.",
		"Ogni muro quaggiù è più grosso ai piedi che in cima. Non è stile: è un muro che spinge indietro con tutto il suo peso contro un soffitto che vorrebbe allargarsi.",
	},
	["und.muse.w25.vault.014"] = {
		"nota un piccolo volto scolpito su una mensola in alto nella volta, forse uno scherzo di scalpellino, con il naso di pietra consumato fino al moncone.",
		"scorge, all'imposta di un arco, una testina di pietra dalle guance gonfie, scolpita da qualcuno che non si aspettava che nessuno guardasse tanto in alto.",
	},
	["und.muse.w25.vault.015"] = {
		"L'anello curva quel tanto che basta perché non si veda mai oltre cento passi. Furbo per difendersi. Esasperante quando si cerca un mercante preciso.",
		"Chi voleva una città facile da difendere ha fatto le strade curve. Chi la voleva comoda per fare acquisti avrebbe scelto diversamente.",
	},
	["und.muse.w25.vault.016"] = {
		"Al cuore degli anelli il pavimento sprofonda in un ampio pozzo rotondo, e ogni livello vi si affaccia. È costruito come un teatro: perché tutti possano vedere il centro.",
		"Gli anelli scendono verso il centro come le gradinate di un'arena. Qualunque cosa volesse farne il vecchio regno, i Reietti ne hanno fatto la spina dorsale della città.",
		"Ogni anello è costruito per guardare verso l'interno. Sporgiti dal bordo e la città intera scende a gradini sotto di te, verso il vuoto che ha nel cuore.",
	},
	["und.muse.w25.vault.017"] = {
		"Quando la volta mi gocciola addosso non sussulto più. Il gelo è gelo; ho la stessa temperatura della pietra, e abbiamo fatto pace.",
		"La pietra e io abbiamo lo stesso gelo, ormai. Mi appoggio a questi muri e nessuno dei due scalda l'altro.",
	},
	["und.muse.w25.vault.018"] = {
		"Guarda lassù. Quella volta regge un palazzo sulla schiena e non ha fatto nemmeno uno scricchiolio.",
		"Se quel soffitto viene mai giù, voglio che risulti che prima l'ho ammirato.",
	},
	["und.quest_complete.w25.afterward.001"] = {
		"I Reietti hanno nemici da ogni parte: il Flagello a est, la Scarlet Crusade sulle colline. Qualunque cosa abbia appena fatto, qui qualcuno la metterà sul conto di uno dei due.",
		"Una città stretta tra il Flagello e la Scarlet Crusade non può sprecare nemmeno un favore. Troveranno a cosa serve questo prima che io arrivi alla prossima rampa.",
	},
	["und.quest_complete.w25.afterward.002"] = {
		"si allontana dal banco e lascia che la curva del camminamento {g:lo|la} porti avanti, oltre una fila di porte chiuse senza nomi.",
		"si volta e si unisce alla lenta curva del camminamento, dove nessuno ha fretta e nessuno si ferma.",
		"si avvia lungo l'anello con la ricompensa al sicuro, e al terzo arco la faccenda sembra già vecchia quanto la pietra.",
	},
	["und.quest_complete.w25.afterward.003"] = {
		"Tre passi dal banco e ho già scordato il viso. Non per scortesia: semplicemente non mi ha dato molto a cui aggrapparmi.",
		"Già all'arco successivo non saprei dire com'era la voce. Secca, credo. Lo sono quasi tutte.",
		"Il viso che mi ha pagato mi è già sfuggito: un cappuccio, una mascella, un cenno. La città sembra preferire così.",
	},
	["und.quest_complete.w25.afterward.004"] = {
		"Quando la ricompensa è passata di mano, due file di nocche ricucite si sono incontrate sul banco. Nessuno ha distolto lo sguardo. Quaggiù, essere a casa vuol dire questo.",
		"Le mie dita sono grigie quanto quelle che mi hanno pagato. Per una volta nessuno ha contato la ricompensa scrutandomi in faccia in cerca di marciume.",
	},
	["und.quest_complete.w25.afterward.005"] = {
		"Città alleata, grazie da alleati: brevi, secchi e onesti. L'Orda è stata costruita su roba peggiore.",
		"I Reietti non hanno mai chiesto all'Orda di amarli, solo di mantenere la parola. Ne ho appena mantenuto un pezzetto.",
	},
	["und.quest_complete.w25.afterward.006"] = {
		"Vivi o no, un lavoro fatto è un lavoro fatto, e questa gente lo sa meglio di molti. La ricompensa veniva da una mano fredda; la mia era calda abbastanza per tutte e due.",
		"La mia mano era l'unica cosa calda su quel banco. Lo sguardo che ha ricevuto non era ostile, solo curioso, come per una lampada che qualcuno ha dimenticato accesa.",
	},
	["und.quest_complete.w25.afterward.007"] = {
		"si ferma su un ponte sopra un canale, la ricompensa al sicuro, e guarda un pezzo di carta caduto scivolare piano verso la chiusa.",
		"attraversa un ponte stretto con la ricompensa in mano e si lascia la faccenda alle spalle, come un sasso che cade nel canale.",
	},
	["und.quest_complete.w25.afterward.008"] = {
		"In qualche angolo di queste volte uno scaffale sarà un po' più pieno, o una lista un po' più corta. Qui un lavoro vale questo, e chissà come basta.",
		"Nessuno qui racconterà quello che ho fatto. Lo useranno e basta, ed è un grazie che dura più di una canzone.",
	},
	["und.quest_complete.w25.afterward.009"] = {
		"I morti non hanno fretta. Ciò che ho aiutato a fare verrà usato piano, con cura, nel giro di anni. La fine non la vedrò, e stranamente mi rassicura.",
		"La pazienza è l'unica cosa che qui abbonda. La mia parte è finita; la loro è appena cominciata.",
	},
	["und.quest_complete.w25.afterward.010"] = {
		"si attarda accanto a un braciere sul camminamento e rigira una volta la ricompensa prima di riporla, come per assicurarsi che sia vera.",
		"si appoggia un momento a un pilastro freddo, la faccenda chiusa, e guarda il viavai della città come da una soglia.",
		"infila la ricompensa in una tasca interna e la batte due volte con la mano prima di riprendere il camminamento.",
	},
	["und.quest_complete.w25.afterward.011"] = {
		"Un posto della Deathguard su qualche strada isolata sarà un po' meglio rifornito grazie a questo. O meglio informato. In ogni caso, i morti di guardia non sapranno il mio nome, e non ne avranno bisogno.",
		"Fuori, nelle Tirisfal, una sentinella avrà un pensiero in meno per merito di questo. Non saprà chi ringraziare, ed è proprio come vorrei.",
	},
	["und.quest_complete.w25.afterward.012"] = {
		"Al banco accanto pagavano anche due orchi, rigidi come pali di staccionata. Tra il loro tavolo e il mio è passato un cenno: estranei nella stessa cantina.",
		"Accanto a me un troll consegnava il suo lavoro; ha incrociato il mio sguardo e ha alzato gli occhi verso la volta. Non serviva aggiungere altro.",
	},
	["und.quest_complete.w25.afterward.013"] = {
		"Undercity non distribuisce fama. Distribuisce altro lavoro, che qui, a quanto pare, è la stessa cosa.",
		"La fama è roba di superficie. Quaggiù un buon nome significa solo che il prossimo lavoro arriva prima a te.",
	},
	["und.quest_complete.w25.afterward.014"] = {
		"fa una dozzina di passi prima di accorgersi di stringere ancora la ricompensa nel pugno, e la ripone con una calma esagerata.",
		"si allontana con la ricompensa e per poco non urta una guardia della Deathguard che viene in senso opposto, e {g:lo|la} aggira senza uno sguardo.",
	},
	["und.quest_complete.w25.afterward.015"] = {
		"Dopo una consegna c'è più silenzio. Non nella città: in me. Qualunque cosa portassi per questo, ora non la porto più.",
		"Qualcosa si allenta quando il lavoro lascia le mie mani. Le volte restano uguali; io cambio, un poco.",
		"Mentre mi allontano, le spalle si abbassano di una tacca. Ora a preoccuparsi del lavoro sono loro.",
	},
	["und.quest_complete.w25.afterward.016"] = {
		"sale una breve rampa verso l'anello successivo con la ricompensa al sicuro, salutando con un cenno nessuno in particolare.",
		"prende la strada lunga attorno all'anello, la ricompensa in mano, oltre bancarelle dove nessuno chiama i clienti.",
	},
	["und.quest_complete.w25.coldthanks.001"] = {
		"guarda un membro della Deathguard tirare una riga su una voce di un lungo elenco, poi un'altra sotto: ed è tutta la cerimonia.",
		"viene {g:congedato|congedata} con un segno a margine di un ruolo di servizio e un gesto del guanto verso il camminamento, la faccenda già dimenticata.",
	},
	["und.quest_complete.w25.coldthanks.002"] = {
		"«Accettabile.» Una parola sola, e si capiva che era stata pesata prima di spenderla. In questa città vale una medaglia.",
		"«Servirà.» Tutto il discorso è stato questo. Da gente a cui ho tenuto la porta ho avuto grazie più lunghi.",
		"«Adeguato» ha detto la voce secca, e senza volerlo ho raddrizzato la schiena. Questo posto ti entra dentro.",
	},
	["und.quest_complete.w25.coldthanks.003"] = {
		"Non serve ringraziarmi. Davvero. Tanto non l'avresti fatto.",
		"Non sforzarti per me. Basta un cenno.",
		"Prendo questo silenzio per gratitudine. Sto imparando il dialetto.",
	},
	["und.quest_complete.w25.coldthanks.004"] = {
		"Nessun elogio, solo una pausa prima del nome successivo sulla lista. Ho imparato che l'elogio è la pausa.",
		"Nessuno ha detto «ben fatto». Hanno solo smesso di cercare qualcun altro da mandare. Qui si capisce così.",
	},
	["und.quest_complete.w25.coldthanks.005"] = {
		"Tutto qui? Va bene. Il cenno me lo incornicio.",
		"Grazie dei ringraziamenti. Di tutte e due le parole.",
		"Custodirò quel grugnito. Davvero. Lo metto in uno scrigno.",
	},
	["und.quest_complete.w25.coldthanks.006"] = {
		"viene {g:ringraziato|ringraziata} con quattro parole, posate una per una come pietre su un abaco.",
		"riceve un grazie così breve che è già finito quando sta appena per rispondere.",
		"ascolta un ringraziamento piatto e completo, senza nulla in più e nulla taciuto.",
	},
	["und.quest_complete.w25.coldthanks.007"] = {
		"Chi me l'ha chiesto sembrava più contento di ciò che ho portato di quanto chiunque sia mai stato di vedere me. Cerco di non prenderla sul personale.",
		"Alla consegna è andato uno sguardo pieno di calore. A me, quello che si riserva alla cassa in cui è arrivata.",
		"L'interesse di uno speziale lusinga, finché non ti chiedi cos'altro vorrebbe guardare così da vicino.",
	},
	["und.quest_complete.w25.coldthanks.008"] = {
		"Stavo ancora dicendo «prego» quando quella figura era già tornata al banco. La frase si è conclusa da sola, nella volta.",
		"A metà della mia risposta cortese, dall'altra parte la conversazione era già chiusa. L'ho finita lo stesso. L'educazione è educazione.",
	},
	["und.quest_complete.w25.coldthanks.009"] = {
		"riceve un pugno premuto su una tabarda lisa, lento e deliberato: un grazie, del tipo più serio.",
		"riceve in risposta un inchino rigido, dalla vita, una cortesia che pare più antica della città intorno.",
	},
	["und.quest_complete.w25.coldthanks.010"] = {
		"si sente dire che la Deathguard ne prende nota, e niente altro: pare sia la forma più alta di gratitudine che la Deathguard conosca.",
		"riceve un breve, piatto «preso nota» da sotto un elmo ammaccato, e un guanto che batte due volte sul tavolo.",
		"ottiene un colpo di nocche sul tavolo e l'ordine di presentarsi quando ci sarà bisogno.",
	},
	["und.quest_complete.w25.coldthanks.011"] = {
		"Ho deciso che il grazie dei Reietti esiste in una sola taglia: piccola. Sta in tasca. Ne conservo qualcuno.",
		"Colleziono i loro grazie come altri raccolgono sassolini: piccoli, grigi, difficili da distinguere, ognuno guadagnato.",
		"I loro grazie non crescono mai. Ho smesso di aspettarlo e ho cominciato a contarli. Il mucchio aumenta.",
	},
	["und.quest_complete.w25.coldthanks.012"] = {
		"Qui nessuno ti ringrazia per averci provato. Ti ringraziano per aver finito. Mi ci è voluto un po' per smettere di trovarlo freddo.",
		"Ai morti lo sforzo non dice niente; i risultati dicono tutto. Posso rispettarlo, quasi sempre.",
	},
	["und.quest_complete.w25.handover.001"] = {
		"porge quanto richiesto, e una mano con due dita legate da uno spago lo prende con una cura estrema, come se potesse ammaccarsi.",
		"posa la cosa sul banco; una mano grigia la trascina piano verso di sé, come si tratta un oggetto che è costato fatica a qualcuno.",
		"aspetta che le dita morte dall'altra parte del tavolo si chiudano sulla prova del lavoro, piegandosi giuntura dopo giuntura.",
	},
	["und.quest_complete.w25.handover.002"] = {
		"riceve la ricompensa da una mano che non trema, e si accorge che era già contata, pronta in un mucchietto in attesa.",
		"viene {g:pagato|pagata} da una piccola pila già messa da parte, contata prima ancora del suo ritorno, come se nessuno qui dubitasse dell'esito.",
		"trova la ricompensa già sul tavolo, allineata con precisione sul bordo, e la raccoglie senza che serva una parola.",
	},
	["und.quest_complete.w25.handover.003"] = {
		"Quegli occhi accesi hanno guardato a lungo ciò che ho portato, e me per niente. Ho avuto accoglienze più calde, e meno sincere.",
		"Gli occhi luminosi hanno passato al setaccio il mio lavoro come la lente di un gioielliere. Al mio viso non sono mai saliti. Giusto così: contava il lavoro.",
	},
	["und.quest_complete.w25.handover.004"] = {
		"osserva un naso consumato avvicinarsi alla consegna e annusarla; poco dopo una penna scrive una sola parola nel registro, illeggibile da questa parte del banco.",
		"consegna il carico e lo sente annusare, una volta e poi un'altra, prima che finisca su una rastrelliera accanto a una dozzina di altri uguali, con un'etichetta in calligrafia fitta.",
		"resta in piedi mentre la consegna viene inclinata verso la luce verde della lampada, girata, giudicata e infine messa da parte con un grugnito che potrebbe essere un'approvazione.",
	},
	["und.quest_complete.w25.handover.005"] = {
		"L'anello sulla mano che mi ha pagato ha fatto un giro intero quando le dita si sono aperte. Una fede, un tempo, scommetterei. Non ho chiesto.",
		"Un anello è scivolato sul dito che mi pagava ed è stato rimesso a posto senza neanche uno sguardo. Un ricordo degli anni da vivi, immagino. Certe cose le tengono strette.",
		"Alle nocche della mano che mi ha pagato si vede l'osso, e sopra c'è un anello largo, lucidato. Tra tutte le cose da tenere lucide, quaggiù.",
	},
	["und.quest_complete.w25.handover.006"] = {
		"Le dita si sono sfiorate mentre la ricompensa passava di mano: fredde dall'altra parte, secche come cuoio vecchio. Nessuno ha trasalito. Un po' me ne vanto.",
		"Per un attimo la mano che mi pagava si è posata sulla mia, fresca come un gradino di cantina. Poi si è ritratta con attenzione, come si posa una tazza.",
	},
	["und.quest_complete.w25.handover.007"] = {
		"riceve la ricompensa da larghe mani d'orco, e da occhi che continuano a cercare la volta, ansiosi di andarsene anche loro.",
		"si vede contare il compenso due volte, svelto, da lunghe dita di troll; le zanne fasciate contro l'umido si aprono in un ghigno storto, e la faccenda è chiusa.",
	},
	["und.quest_complete.w25.handover.008"] = {
		"riceve il compenso da sotto un cappuccio che non si abbassa, con una sola parola di ringraziamento, detta così piano che a stento esce dall'ombra.",
		"prende la ricompensa da una mano guantata che subito sparisce nel mantello scuro, mentre il capo incappucciato si china di un dito appena.",
		"incrocia due occhi che ardono pallidi sotto un cappuccio da ranger, li regge un istante, e viene {g:congedato|congedata} con la più piccola inclinazione del mento.",
	},
	["und.quest_complete.w25.handover.009"] = {
		"La ricompensa è arrivata incartata e sigillata, con la ceralacca schiacciata da un pollice che non ha lasciato impronta. La pelle morta non tiene i solchi, immagino.",
		"Il pacchetto era chiuso con la cera, schiacciata da un pollice che ha lasciato un incavo liscio e nient'altro. Niente linee, niente spirali. Continuo a guardarlo.",
	},
	["und.quest_complete.w25.handover.010"] = {
		"vede la ricompensa pesata prima su una bilancina d'ottone, come a provare che non ne manca nulla, e solo dopo se la vede porgere.",
		"guarda la ricompensa contata su un panno con piccoli scatti secchi, ogni pezzo spinto in fila da un solo dito ossuto.",
	},
	["und.quest_complete.w25.handover.011"] = {
		"La manica che mi ha porto la ricompensa era rattoppata con seta blu, fin troppo fine. Un ritaglio di qualche anno da vivi, conservato e rimesso in uso. Mi è piaciuto più della ricompensa.",
		"Polsino rattoppato, filo di seta, una fila ordinata di punti minuscoli. Chi mi ha pagato un tempo aveva tempo per il ricamo, e se lo prende ancora.",
	},
	["und.quest_complete.w25.handover.012"] = {
		"riceve la ricompensa insieme a un secco avvertimento di non farla cadere nel canale, che a quanto pare è successo l'ultima volta.",
		"ottiene la ricompensa e, con essa, l'asciutta istruzione di firmare la ricevuta: a inchiostro, in modo leggibile, e non a margine come l'ultima volta.",
	},
	["und.quest_complete.w25.handover.013"] = {
		"vede infilare un paio di guanti puliti, dito per dito, prima che la consegna venga accettata.",
		"consegna il lavoro a una figura con un grembiule di cuoio macchiato, che lo prende con le pinze, educatamente.",
	},
	["und.quest_complete.w25.handover.014"] = {
		"Una delle monete era vecchia, il volto quasi consumato. Un re, forse, di prima di tutto questo. Pesa meno di quanto sembri.",
		"Nel compenso c'era un pezzo antico con una corona impressa, quasi piatto sotto i pollici dei vivi. Lordaeron mi ha pagato, in un certo senso, con un po' di ritardo.",
	},
	["und.quest_complete.w25.spoken.001"] = {
		"Un piacere fare affari. Be', affari, comunque.",
		"È stato bello lavorare con te. Lo dico sul serio, con le dovute cautele.",
		"Uno scambio onesto. Tu il tuo lavoro, io la mia paga, e nessuno ha finto di gradire la chiacchierata.",
	},
	["und.quest_complete.w25.spoken.002"] = {
		"Con piacere. Non abbiamo tante mani da lasciare ferme le mie.",
		"Volentieri. La città è nostra: qualcuno deve pur mandarla avanti.",
	},
	["und.quest_complete.w25.spoken.003"] = {
		"Se serve altro, mi trovi sull'anello, a non trovare la banca.",
		"Per qualsiasi altra cosa, manda a dire. Mi riconoscerai: giro in tondo. Qui lo fanno tutti, a dire il vero.",
	},
	["und.quest_complete.w25.spoken.004"] = {
		"Che serva bene la città.",
		"Usatelo bene. È tutto il grazie che chiedo.",
		"Per la città, allora. Segnatelo e andiamo avanti.",
	},
	["und.quest_complete.w25.spoken.005"] = {
		"Sistemato. Se qualcuno chiede, non sono mai {g:stato|stata} qui. Anzi no, il contrario.",
		"Fatto a regola d'arte, l'unico modo in cui questa città accetta le cose.",
	},
	["und.quest_complete.w25.spoken.006"] = {
		"Paga giusta, grazie scarsi. Mi va bene così.",
		"Paga onesta e poche parole: il miglior tipo di committente.",
		"Breve e corretto. Mi piace fare affari quaggiù.",
	},
	["und.quest_complete.w25.spoken.007"] = {
		"Abbi cura di te, quaggiù. Dico sul serio.",
		"Stammi bene. Questa città è un lavoro lungo: non lasciare che ti consumi.",
	},
	["und.quest_complete.w25.spoken.008"] = {
		"Piacere mio. No, la stretta di mano risparmiamola: mi fido.",
		"Saltiamo la stretta di mano. E anche gli abbracci, a giudicare da tutti e due.",
	},
	["und.quest_complete.w25.spoken.009"] = {
		"Ora è tuo. Fanne qualcosa di cupo e ingegnoso.",
		"Eccolo. Spero che lo mettano al lavoro più in fretta di quanto abbiano fatto con me.",
	},
	["und.quest_complete.w25.spoken.010"] = {
		"C'è altro su quella tua lista? Meglio saperlo ora che cercarti per questi anelli più tardi.",
		"Uno in meno sulla lista. Leggimi il prossimo, se c'è un prossimo.",
		"Cancellalo pure. E dimmi cosa c'è sotto.",
	},
	["und.quest_complete.w25.spoken.011"] = {
		"Alla prossima. Ma non subito, eh.",
		"Chiamami quando ce n'è ancora. Solo non subito: lasciami prima trovare l'uscita.",
	},
	["und.quest_complete.w25.spoken.012"] = {
		"Qualunque sia lo scopo, spero che risparmi qualcosa a qualcuno.",
		"Spero che serva a qualcosa di buono. A questa città un po' non farebbe male.",
		"Usalo per qualcosa di gentile, se puoi. Non verrò a controllare.",
	},
	["und.quest_complete.w25.spoken.013"] = {
		"Se la gratitudine quaggiù fosse più secca, ci si accenderebbe il fuoco.",
		"Attenzione, tutto questo entusiasmo potrebbe crepare i muri.",
	},
	["und.dawn.w26.firstlight.001"] = {
		"vede gli impiegati della banca sciogliere i registri e allineare penne nuove in una fila ordinata, il primo gesto preciso dell'alba della città.",
		"osserva un banditore appendere alla bacheca i primi lotti dell'alba, lisciando ogni avviso col taglio della mano.",
		"sente le imposte ripiegarsi di bancarella in bancarella lungo l'anello, un mercante dopo l'altro: l'alba arriva quaggiù come un rumore di cardini.",
	},
	["und.dawn.w26.firstlight.002"] = {
		"I clienti vivi escono alla spicciolata dalle stanze della locanda, si strofinano la faccia, rigidi e con gli occhi socchiusi. È l'unica campana dell'alba che questa città possieda.",
		"Vicino alla locanda borbotta un bollitore per gli ospiti che hanno ancora bisogno di scaldarsi. Lassù dev'essere l'alba: i morti non si scomodano per un bollitore.",
		"Passa davanti alla banca un orco che sbadiglia tanto da far schioccare le zanne, e dietro di lui un troll coi capelli schiacciati da una parte. L'alba, dunque. I morti non hanno mai quell'aria.",
	},
	["und.dawn.w26.firstlight.003"] = {
		"Dev'essere l'alba. La fila alla banca è appena raddoppiata e sono tutti di malumore.",
		"Lassù è l'alba, direi. Gli speziali hanno acceso i primi fornelli.",
		"Odore d'alba: olio di lampada, inchiostro fresco e la prima lamentela di qualcuno.",
	},
	["und.dawn.w26.firstlight.004"] = {
		"sente partire, dalle parti del War Quarter, il primo cozzare cadenzato delle esercitazioni, gli istruttori che scandiscono il ritmo: l'alba arriva in città come un orario.",
		"nota che le bancarelle che vendono ai vivi sono le prime a esporre la merce: pane, formaggio, mele secche. Lassù è l'alba, e gli ospiti verranno a cercarla.",
		"conta un gruppetto di raccoglitori dei Reietti che si caricano in spalla i cesti vuoti e si dirigono insieme agli ascensori, come braccianti che all'alba partono per i campi.",
	},
	["und.farewell.w26.godspeed.001"] = {
		"Vai pure. Qualunque cosa tu stia per fare, io non ho visto uscire nessuno.",
		"Addio. Se qualcuno chiede, tu qui non c'eri, e io nemmeno.",
		"Va'. Questa città sa tenere i segreti: conta la tua partenza fra quelli.",
	},
	["und.farewell.w26.godspeed.002"] = {
		"Tieniti dal lato illuminato dei passaggi, e stammi bene.",
		"Arrivederci. Resta dove ci sono le torce: gli angoli bui hanno già i loro inquilini.",
		"Prendi la via più illuminata per uscire, se ce n'è una. Abbi cura di te.",
	},
	["und.farewell.w26.godspeed.003"] = {
		"Tieni stretta la tua volontà, e addio.",
		"Va' senza padroni. Nessuna voce di comando nella tua testa, ovunque tu cammini.",
		"Che la strada tu possa sempre sceglierla da te. Per questo diritto abbiamo lottato abbastanza.",
	},
	["und.farewell.w26.godspeed.004"] = {
		"Addio. Anche la parte dell'Orda che vive sotto una rovina ti augura ogni bene.",
		"Forza a te lungo la strada. Di' al Capoguerra che i Reietti tengono fede al patto.",
		"Buon viaggio, e tieni alto il nome dell'Orda, lassù.",
	},
	["und.farewell.w26.godspeed.005"] = {
		"Ciao. Mi fermo qui: questa città ripete tutto quello che dici.",
		"Ciao, ciao, ciao. Solo uno l'ho detto io.",
		"Addio! Ecco: le volte continueranno a ripeterlo per un bel pezzo.",
	},
	["und.farewell.w26.godspeed.006"] = {
		"Arrivederci! Se trovi l'uscita al primo colpo, non dirlo in giro: la gente si ingelosisce.",
		"Vai. A sinistra, poi a destra, poi chiedi a una guardia. Fanno tutti così.",
		"Ci vediamo. L'uscita è verso l'alto; oltre questo, non so aiutarti.",
	},
	["und.farewell.w26.godspeed.007"] = {
		"Addio. Se un pipistrello si interessa a te mentre esci, non dargli corda.",
		"Ciao, allora. E se qualcosa ti sbatte le ali vicino all'orecchio, tira dritto.",
		"Arrivederci. Ad accompagnarti fuori ci pensano i pipistrelli: accompagnano tutti, che lo si voglia o no.",
	},
	["und.farewell.w26.godspeed.008"] = {
		"Ti lascio andare. Piano, però: qui nessuno ama le porte sbattute.",
		"Va' in silenzio, e stammi bene. La città preferisce gli addii gentili.",
		"Vattene senza clamore: in questa città si fa così. Arrivederci.",
	},
	["und.farewell.w26.godspeed.009"] = {
		"Buona strada, che sia verso l'alto o ancora più giù.",
		"Buon viaggio, in qualunque direzione ti porti l'ascensore.",
		"Addio. C'è chi lascia questa città per Tirisfal, chi per posti più profondi. Scegli bene.",
	},
	["und.farewell.w26.godspeed.010"] = {
		"È tutto, allora. Fila via, e stai lontano dal verde.",
		"Su, vai. E qualunque cosa ti cada vicino a un canale, lasciala dov'è.",
		"Addio. Occhio alla melma, lungo la strada: è meno paziente di quanto sembri.",
	},
	["und.farewell.w26.godspeed.011"] = {
		"Arrivederci. E qualunque cosa ti offra uno speziale mentre esci, la risposta è no.",
		"Abbi cura di te. Non bere niente che bolla senza un fuoco sotto.",
		"Fila via, e alla larga dai campioni omaggio: in questa città non c'è niente di gratis.",
	},
	["und.farewell.w26.godspeed.012"] = {
		"Abbi riguardo di te. Questi anelli inghiottono la gente senza rumore: non lasciarti prendere.",
		"Va' con prudenza. Questa città perde le persone come le case vecchie perdono le chiavi.",
		"Fa' attenzione. Mi spiacerebbe sapere che hai sbagliato svolta finendo in qualche posto buio.",
	},
	["und.farewell.w26.godspeed.013"] = {
		"Addio, secondo l'antica cortesia: un inchino, una parola, e niente sguardi indietro.",
		"Prendo congedo come si faceva alla corte di Lordaeron, così mi dicono: con un inchino troppo profondo per l'occasione.",
		"Un inchino, allora, e mi congedo. Certe buone maniere sono sopravvissute al regno.",
	},
	["und.farewell.w26.godspeed.014"] = {
		"Buon cammino. La Deathguard veglia su Tirisfal; tu pensa a te.",
		"A presto. Se vai su, la Deathguard ti terrà d'occhio fino a Brill, più o meno.",
		"Va' con cautela. Le guardie possono sorvegliare le strade, non le tue spalle.",
	},
	["und.farewell.w26.godspeed.015"] = {
		"Addio. Tieni lo zaino chiuso: per i ratti una borsa aperta è un invito.",
		"Ciao. Occhio ai lacci della borsa: i ratti di questa città hanno i denti svelti.",
		"Vai pure. Controlla le tasche, una volta in cima: i ratti sono scrupolosi.",
	},
	["und.farewell.w26.godspeed.016"] = {
		"Fa' attenzione, lassù. La Scarlet Crusade accende i roghi prima di fare domande.",
		"Addio. Stai alla larga dalle strade della Scarlet Crusade: prima bruciano, poi pregano.",
		"Abbi cura di te. Tabarri rossi su una collina vogliono dire: fai il giro lungo.",
	},
	["und.farewell.w26.godspeed.017"] = {
		"A presto. Se ti servo, cercami in fila alla casa d'aste: ormai ci abito.",
		"Ciao! Sarò in banca, a litigare con un registro.",
		"Addio! Mi troverai dove la fila è più lunga.",
	},
	["und.farewell.w26.godspeed.018"] = {
		"Già te ne vai? Allora vai. La città resterà quaggiù, uguale a se stessa.",
		"Addio. Queste sale hanno visto andarsene un regno intero; una partenza in più non le turberà.",
	},
	["und.greet.w26.salute.001"] = {
		"Ciao! Se ho un colorito verdognolo, prenditela con le lampade: lo fanno a tutti.",
		"Salve. Tu sei verde, io sono verde: è la luce, non la compagnia.",
		"Ehilà. Non preoccuparti del colore della tua faccia: questa città tinge chiunque.",
	},
	["und.greet.w26.salute.002"] = {
		"Ciao. Scusa, ho preso il vizio del posto di parlare sottovoce.",
		"Che bello vederti. Perdona il tono basso: queste sale sembrano pretenderlo.",
		"Psst. Salve. Non so perché sto bisbigliando, ma lo fanno tutti.",
	},
	["und.greet.w26.salute.003"] = {
		"Salute a te. La tua mente è tua, la mia è mia: come saluto basta e avanza.",
		"Libero arbitrio a te. È l'unico dono che il Re dei Lich non può riprendersi.",
		"Salve. Nessuno ti tira i fili? Bene. Allora siamo in due a non avere padroni.",
	},
	["und.greet.w26.salute.004"] = {
		"Saluti, e che la Dama Oscura vegli su di te.",
		"Salute, nella città della Regina Banshee. Lei protegge tutti noi; il minimo che le dobbiamo è un cenno.",
		"Ciao. L'ombra della Dama Oscura copre tutta la città: sei in buone mani.",
	},
	["und.greet.w26.salute.005"] = {
		"Salute a chi sta con l'Orda. I nostri alleati tengono una casa strana, ma ben sorvegliata.",
		"Forza e onore, anche a questa profondità.",
		"Buon incontro. Anche sotto un regno in rovina, il patto tiene.",
	},
	["und.greet.w26.salute.006"] = {
		"Ciao. Se senti squittire alle tue spalle, è un ratto. Non io.",
		"Salve! Non badare al ratto sul mio stivale: crede che ci abbiano già presentati.",
		"Oh, ciao. Ti avevo scambiato per l'ennesimo ratto. Sei una compagnia molto migliore.",
	},
	["und.greet.w26.salute.007"] = {
		"Ti saluto secondo l'antica cortesia di Lordaeron. Qualcuno quaggiù dovrà pur mantenerla.",
		"Un inchino, come a corte quando lassù c'era ancora una corte. Ciao.",
		"Buon incontro. Mi dicono che i nobili di Lordaeron salutassero con la mano sul cuore: prendo in prestito l'usanza.",
	},
	["und.greet.w26.salute.008"] = {
		"Salute, e pace ai tuoi affari, quali che siano. Qui nessuno fa domande.",
		"Ciao. Non ti chiedo cosa ti porta qui: in questa città è la cosa educata da fare.",
		"Salve. Le tue faccende restano tue; volevo solo salutarti.",
	},
	["und.greet.w26.salute.009"] = {
		"Ciao. Mani fredde? Anche le mie. La pietra le raffredda a tutti.",
		"Salve. Perdona le dita gelide: queste volte lasciano il gelo addosso a tutto.",
		"Piacere. Sfregati pure le mani, se vuoi: qui nessuno lo troverà strano.",
	},
	["und.greet.w26.salute.010"] = {
		"Ciao. Accostati un attimo: sta passando qualcosa di grosso e ricucito.",
		"Salve. Lasciamo passare prima il bestione, poi parliamo.",
		"Ah, salve. Occhio ai piedi: la guardia più grossa della città sta facendo il suo giro.",
	},
	["und.greet.w26.salute.011"] = {
		"Salve. Ti offrirei da accendere, ma questa città di torce ne ha d'avanzo.",
		"Ciao! Torce in abbondanza, verde in abbondanza. Che bello vedere una faccia lì in mezzo.",
		"Piacere di conoscerti. Mettiti vicino alla torcia: per un bel tratto è la cosa più amichevole che ci sia.",
	},
	["und.greet.w26.salute.012"] = {
		"Ciao. Qualunque cosa ti abbia portato sotto le rovine, spero valesse la discesa.",
		"Salve. Fin quaggiù la strada è lunga; bel gesto, averla fatta.",
		"Eccoti qui, in fondo a tutto. Ciao.",
	},
	["und.greet.w26.salute.013"] = {
		"Ciao. Fa bene sentire una voce, in questa città, che non stia contando monete o dando ordini.",
		"Salve. Quasi tutte le voci in queste sale abbaiano o borbottano. Spero che la tua no.",
		"Ah, un saluto. Quaggiù è più raro dell'oro, quindi: ciao.",
	},
	["und.greet.w26.salute.014"] = {
		"Ti saluto come, a sentire una guardia, i custodi delle cripte salutavano chi veniva a piangere: piano, tenendo la porta.",
		"Sottovoce, allora, come si parlava in queste cripte quando furono scavate. Salve.",
		"Ciao, a voce bassa, per un vecchio rispetto. Queste sale hanno accolto i morti molto prima di accogliere una città.",
	},
	["und.greet.w26.salute.015"] = {
		"Ciao! Anche tu in fila? I cassieri della banca se la prendono comoda con ogni moneta.",
		"Salve. Se aspetti i banditori dell'asta, mettiti l'anima in pace: non hanno fretta.",
		"Ehi. Affari nel Trade Quarter, o sei solo di passaggio per gli anelli?",
	},
	["und.greet.w26.salute.016"] = {
		"Salve. Facciamola breve: i miei piedi hanno già fatto sei giri di anelli.",
		"Ciao. Il saluto è tutto qui: questa città non premia quelli lunghi.",
		"Mh. Ciao. Non badare al muso lungo: ce l'ho con l'umidità.",
	},
	["und.greet.w26.salute.017"] = {
		"Ciao. Abbassati un po': ai pipistrelli piace questa altezza, chissà perché.",
		"Salve! Qualcosa di coriaceo mi ha sfiorato i capelli. Voglio credere che fosse un pipistrello.",
	},
	["und.greet.w26.salute.018"] = {
		"Ciao. Per un attimo ho scambiato la tua sagoma per un'ombra sul muro. Meglio una faccia.",
		"Salve. Con questa luce tutti sembrano sagome finché non aprono bocca. Tu l'hai aperta: ciao.",
		"Ah, c'è davvero qualcuno. Ciao. La luce delle torce fa scherzi su questi muri.",
	},
	["und.greet.w26.salute.019"] = {
		"Ciao! Puzzo di Apothecarium? Ci sono {g:passato|passata} davanti una volta e l'odore non se n'è più andato.",
		"Salve. Se strizzo gli occhi, è colpa dei fumi degli speziali, non tua.",
		"Ehi. Non starmi troppo vicino: ho girato intorno ai tini degli speziali.",
	},
	["und.greet.w26.salute.020"] = {
		"Un cenno del capo per te, e pure un saluto come si deve. Al fresco le buone maniere si conservano.",
		"Saluti, come si deve. In una città di cenni secchi, mi piace dire la parola intera.",
		"Ciao, con tanto di inchino. La città sarà cupa, ma io non devo per forza esserlo.",
	},
	["und.greet.w26.salute.021"] = {
		"Ciao. Ciao. Il secondo l'hanno detto le volte: rispondono al posto mio.",
		"Salve, piano. Di' qualcosa più forte e gli archi te lo ripetono.",
		"Ehi! Pardon, mi è uscito più forte del previsto. La pietra lo fa rimbalzare ovunque.",
	},
	["und.greet.w26.salute.022"] = {
		"Salve. Mezzo mondo vorrebbe questa città bruciata: una parola gentile vale il doppio.",
		"Ciao. Con tanta gente lassù che vorrebbe veder sparire questo posto, saluto chiunque posso.",
		"Piacere di conoscerti. La Scarlet Crusade predica il rogo per queste sale; io preferisco offrire un saluto.",
	},
	["und.greet.w26.salute.023"] = {
		"Ciao. Fai un sorriso alla guardia: le piace sapere chi parla con chi.",
		"Salve. Le guardie tengono d'occhio questa chiacchierata: diamo loro qualcosa di noioso da riferire.",
	},
	["und.memory_return.w26.return.001"] = {
		"attraversa un ponte senza sfiorare il parapetto, e all'ultimo afferra il paletto allentato prima che dondoli, come sa fare solo chi ci passa spesso.",
		"scavalca senza guardare la sola lastra incrinata ai piedi di una rampa: i suoi piedi l'hanno imparata qualche visita fa.",
		"percorre la lunga curva dell'anello con passo regolare, e svolta un passo prima dell'arco che cerca.",
	},
	["und.memory_return.w26.return.002"] = {
		"Ho riconosciuto la città dall'orecchio prima che dagli occhi: il clangore di un certo cancello, lo stridio di una cassa trascinata nel solito solco. La mia memoria tiene i suoni meglio dei volti.",
		"Strano che cosa torna per primo. Non gli archi: un cancello lungo l'anello che, quando si chiude, batte due colpi. Sempre due.",
	},
	["und.memory_return.w26.return.003"] = {
		"Più di un mese via, e la cassa che qualcuno ha lasciato vicino alla banca è ancora lì, inchiodata. Quaggiù nessuno ha fretta di scoprire che cosa c'è dentro le cose.",
		"Oltre un mese, e quella cassa accanto alla banca non si è spostata di un dito. Comincio a pensare che abiti qui.",
		"Un mese abbondante lassù, e la città ha cambiato una sola cosa che io veda: una lampada nuova sulla curva dove inciampavo sempre. Dev'essere inciampato qualcun altro.",
	},
	["und.memory_return.w26.return.004"] = {
		"incrocia un facchino curvo sotto una cassa, e ha la strana impressione che siano lo stesso facchino e la stessa cassa di una settimana fa.",
		"riconosce sull'anello un facchino, una settimana più vecchio e identico a prima, sempre con qualcosa di pesante da portare altrove.",
	},
	["und.memory_return.w26.return.005"] = {
		"Non conto più gli anelli mentre li percorro. Li contano i piedi per me, e finora non hanno mai sbagliato.",
		"A un certo punto, tra una visita e l'altra, ho smesso di leggere gli archi. Ora so dove sono come so qual è la destra e qual è la sinistra.",
		"C'era un tempo in cui mi servivano le insegne. Non saprei dire quando è finito: so solo che, qualche visita fa, ho smesso di alzare gli occhi.",
	},
	["und.memory_return.w26.return.006"] = {
		"Eccomi quaggiù. Qualcuno avverta i ratti, vorranno dare una sistemata.",
		"Sono {g:tornato|tornata}. No, non alzatevi, nessuno. Non che ci pensaste.",
	},
	["und.memory_return.w26.return.007"] = {
		"Questa pietra non tiene traccia dell'ultima volta che l'ho percorsa. Io invece la tengo tutta, curva per curva. Non mi pare uno scambio equo.",
		"Io ricordo questa città nei dettagli; lei di me non ricorda niente. È il solito accordo fra le persone e la pietra.",
	},
	["und.memory_return.w26.return.008"] = {
		"Casa, per quanto ne abbia una. L'umido mi torna nelle giunture come un gatto nella sua poltrona, e non mi dispiace.",
		"L'ultima rampa, e qualcosa nelle mie spalle ricucite si scioglie. Il mondo di sopra è in prestito. Questo è nostro.",
		"Gli stendardi della Dama Oscura, il passo lento della mia gente. Tornare è l'unica parte del viaggio che non ho mai dovuto imparare.",
	},
	["und.memory_return.w26.return.009"] = {
		"Ho imparato a portarmi i guanti, quaggiù. Il freddo di queste volte cerca prima le dita dei vivi, e le mie se le ricorda.",
		"A ogni visita mi vesto un po' meglio per questo posto: mantello più pesante, guanti più caldi. Ai morti non servono, e mi guardano imbacuccarmi con educato interesse.",
	},
	["und.memory_return.w26.return.010"] = {
		"Fa piacere vedere la città dei nostri alleati ancora in piedi. Dite a chi si occupa dell'umido che l'Orda gli manda i suoi saluti.",
		"Rieccomi tra gli alleati. Ancora non sorridono, e io ancora non me lo aspetto. Funziona così.",
	},
	["und.memory_return.w26.return.011"] = {
		"Ormai ho una panca. Non me l'ha data nessuno: mi ci sono {g:seduto|seduta} tante volte che ha cominciato a sembrarmi mia.",
		"C'è un tratto di muro vicino alla banca che combacia esattamente con la mia schiena. Non l'ho scelto io; visita dopo visita, ha scelto lui me.",
		"Qualche visita fa ho preso l'abitudine di sedermi sempre nello stesso punto vicino alla casa d'aste. Adesso mi sembrerebbe strano sedermi altrove.",
	},
	["und.memory_return.w26.return.012"] = {
		"scambia un breve cenno con un mercante dietro il banco; nessuno dei due parla, ed entrambi sembrano considerare la faccenda chiusa.",
		"incrocia lo sguardo di una guardia al suo posto e riceve in cambio la più piccola inclinazione di elmo: da quella guardia, vale come un benvenuto.",
	},
	["und.memory_return.w26.return.013"] = {
		"Settimane lontano, e i miei occhi ricordano ancora la penombra verde di quaggiù. Ogni volta ci si abituano più in fretta, come una chiave nella serratura che conosce.",
		"Più di due settimane via, e il primo tratto dell'anello è una macchia verde. Poi gli occhi ritrovano il trucco di questo posto, e gli angoli riaffiorano uno per uno.",
	},
	["und.memory_return.w26.return.014"] = {
		"Chiedetemi la strada, forza. Sbaglio molto meno di una volta.",
		"Ormai conosco questi anelli abbastanza da dare indicazioni. Giuste, per lo più.",
		"Serve una mano a orientarsi? Vengo qui da abbastanza tempo da sapermi perdere come si deve.",
	},
	["und.memory_return.w26.return.015"] = {
		"Nel mio ricordo l'anello curvava a sinistra. Curva a destra. Mi sono {g:portato|portata} dietro questa città allo specchio, e mi è servita benissimo.",
		"Avrei giurato che la banca stesse dall'altra parte. La memoria è una cartografa distratta, eppure fin qui mi ci ha portato.",
	},
	["und.memory_return.w26.return.016"] = {
		"L'ultima volta qui è finita male. Adesso cammino più piano, come se il pavimento potesse ricordarselo.",
		"La mia ultima visita mi ha lasciato l'amaro in bocca. La città non se n'è accorta, e quell'indifferenza è una gentilezza che accetto.",
		"L'altra volta me ne sono {g:andato|andata} da qui in pessimo stato. Quaggiù nessuno fa domande su certe cose. Mai provata tanta gratitudine per le buone maniere di una città.",
	},
	["und.memory_return.w26.return.017"] = {
		"si ferma un attimo ai piedi di una rampa, come per un pensiero arrivato in ritardo, poi scende senza voltarsi.",
		"indugia su un ponte più del necessario, una mano sul parapetto, prima di riprendere a camminare con passo più fermo.",
	},
	["und.memory_return.w26.return.018"] = {
		"L'ultima volta questa città mi ha visto al mio peggio. Va bene: adesso mi vedrà andare via con le cose a posto.",
		"Alla mia ultima visita le cose sono andate storte. Torno con la mano più ferma e meno illusioni; vediamo che ne pensa la città.",
		"Qui, l'altra volta, ho perso qualche pezzo per strada. Stavolta intendo tenerli tutti al loro posto.",
	},
	["und.memory_return.w26.return.019"] = {
		"Com'è andata la mia ultima visita? Male. Non parliamone, e cerchiamo di non farne un'altra uguale.",
		"L'altra volta qui è andata male. Stavolta mi accontento della noia.",
	},
	["und.memory_return.w26.return.020"] = {
		"Qui la gente è abituata a chi torna in condizioni peggiori di quando è partito. Nessuno chiede, e quel non chiedere è una cortesia di cui non sapevo di avere bisogno.",
		"In una città di gente tornata dal peggio, la mia brutta visita sembra piccola. Non più leggera: solo più piccola, accanto alle loro.",
	},
	["und.memory_return.w26.return.021"] = {
		"Poco più di una settimana via. I canali non sono saliti né scesi di un dito, per quanto vedo. Mi accorgo che un po' me lo aspettavo.",
		"Più di una settimana, e mi sorprendo a frugare la città in cerca di cambiamenti, come una tasca in cerca di monete. Non manca niente. E non c'è niente in più.",
	},
	["und.memory_return.w26.return.022"] = {
		"passa dritto davanti al richiamo ben rodato di un mercante senza rallentare, con la serena sordità di chi l'ha sentito a ogni visita.",
		"gira con precisione attorno al banco dove aspetta il venditore più rumoroso: una deviazione imparata qualche visita fa, a cui ormai non pensa più.",
	},
	["und.npc_meet.w26.asker.001"] = {
		"deve aspettare che chi chiede finisca una riga di scrittura, la tamponi due volte e chiuda il calamaio; solo allora comincia la richiesta, con una voce che sembra un fruscio di pagine.",
		"resta davanti allo scrittoio finché l'ultima parola di una lettera non è scritta e asciugata col polverino, e allora riceve l'attenzione intera, e piuttosto inquietante, di chi ha da chiedere.",
		"aspetta che una penna d'oca finisca il suo lavoro, che si prema la carta assorbente, che si chiuda un cassetto, e solo allora riceve uno sguardo, come chi risponde a una convocazione.",
	},
	["und.npc_meet.w26.asker.002"] = {
		"Altrove ti dicono che solo tu puoi aiutare. Quaggiù mi si dice che vado bene. Stranamente, mi fido di più.",
		"Nessuna lusinga nella richiesta. «Sei disponibile», mi si dice, «e tanto basta». Ho avuto lettere di raccomandazione peggiori.",
		"«Andrai bene», dice chi chiede, e in un'altra città farebbe male. Qui suona come una serratura girata dal verso giusto.",
	},
	["und.npc_meet.w26.asker.003"] = {
		"Se l'hai provata e riprovata, sono {g:pronto|pronta} a sentire la versione definitiva.",
		"Comincia da dove comincia. Ti sto dietro.",
		"Lascia stare le cortesie. Qui sono bellissime, ma ti sto già ascoltando.",
	},
	["und.npc_meet.w26.asker.004"] = {
		"Prima di dire una parola, chi chiede guarda oltre la mia spalla, poi oltre l'altra. In questa città una richiesta è una cosa che nessun altro deve sentire.",
		"Un'occhiata a sinistra, una a destra, un passo più in fondo alla nicchia. Quello che viene dopo è per me e per i muri, per nessun altro.",
		"Chi chiede aspetta che due Reietti di passaggio girino l'angolo prima di aprire bocca. Quaggiù i muri hanno orecchie, e le orecchie prendono appunti.",
	},
	["und.npc_meet.w26.asker.005"] = {
		"sente chi chiede presentarsi con un nome, un titolo e il nome dell'ufficio che concede quel titolo, tutto in un'unica frase polverosa e senza pause.",
		"riceve un breve inchino formale e una lunga presentazione formale, ogni grado e ogni incarico elencati, come se la vecchia corte tenesse ancora i verbali.",
	},
	["und.npc_meet.w26.asker.006"] = {
		"Chi chiede parla di compenso prima di qualunque altra cosa. Non è avidità, credo. A Undercity è il modo di far capire che si fa sul serio.",
		"Prima le condizioni, poi il guaio. È al contrario di come si fa altrove, e molto meno incline a finire in lite.",
		"Il compenso si sistema in una frase, prima ancora di dare un nome al guaio. Comincia a piacermi come si fanno gli affari da queste parti.",
	},
	["und.npc_meet.w26.asker.007"] = {
		"nota che chi chiede piega un pezzetto di carta in quadrati sempre più piccoli per tutto il preambolo, finché non diventa grande come un'unghia.",
		"guarda un foglietto venire piegato, e ripiegato, da dita che sembrano non accorgersene, mentre la richiesta si prende il suo tempo.",
		"vede un'unghia andare avanti e indietro sul bordo del tavolo, lungo un solco che chi chiede scava evidentemente da anni.",
	},
	["und.npc_meet.w26.asker.008"] = {
		"«Un tempo avrei fatto da me», comincia così. Nessuna spiegazione di cosa sia cambiato. In questa città la risposta è quasi sempre la stessa, e non serve dirla.",
		"Il preambolo si apre con ciò che chi chiede sapeva fare, una volta. Il resto resta sospeso nella pausa, e io non la riempio.",
	},
	["und.npc_meet.w26.asker.009"] = {
		"È una pausa molto lunga. È per effetto, o stai decidendo se valgo la pena?",
		"Posso aspettare quanto te. Anzi, no, credo proprio di no. Dimmi pure.",
		"Le prove dei silenzi le fai sempre, o questo l'hai tenuto per me?",
	},
	["und.npc_meet.w26.asker.010"] = {
		"La parola «Orda» arriva con una piccola pausa davanti, come se la si stesse provando addosso. I Reietti non si sono ancora abituati a chiedere favori all'Orda.",
		"Ogni frase di chi chiede finisce con «per il patto», detto con cura, come una parola d'ordine. Chiedere favori all'Orda, quaggiù, è un'abitudine ancora nuova.",
	},
	["und.npc_meet.w26.asker.011"] = {
		"si vede avvicinare una lampada al viso per un momento, mentre chi chiede ne studia i tratti in cerca di qualunque cosa qui si cerchi in una faccia.",
		"viene {g:esaminato|esaminata} alla luce di una lampada, in fretta e senza riguardi, prima che chi chiede la posi e sembri aver deciso qualcosa.",
		"resta per un lungo momento nel giallo di una lanterna, poi ne viene {g:liberato|liberata}, come se chi chiede avesse letto quanto bastava.",
	},
	["und.npc_meet.w26.asker.012"] = {
		"Prima della richiesta mi si offre da sedere: il coperchio di una vecchia bara posato su due casse. Rifiutare sembra scortese. Chiedere di chi fosse la bara, ancora di più.",
		"Chi chiede batte la mano su una panca per me, una lastra di marmo antico con le lettere consumate sul davanti. Mi siedo. È chiaramente a questo che serve, adesso.",
	},
	["und.npc_meet.w26.asker.013"] = {
		"si sente rivolgere la parola a metà frase, come se chi chiede stesse spiegando la faccenda al muro da un pezzo e avesse appena trovato qualcuno che ascolta meglio.",
		"arriva nel mezzo di un discorso già cominciato, che chi chiede prosegue senza fermarsi, solo che adesso {g:lo|la} guarda in faccia.",
	},
	["und.npc_meet.w26.asker.014"] = {
		"La cortesia è perfetta, e proprio per questo ascolto con più attenzione quello che c'è sotto. In questa città una richiesta è raramente solo ciò che dice.",
		"Educata, precisa, calmissima. Ho imparato a riascoltare le richieste tranquille di Undercity una seconda volta, dopo che la prima è finita.",
		"Ogni cortesia è al suo posto, ogni parola scelta. Annuisco e tengo una piccola parte di me in piedi vicino all'uscio.",
	},
	["und.npc_meet.w26.asker.015"] = {
		"Dillo come ti serve dirlo. Giudicherò dopo, non durante.",
		"Ascolto tutto prima di rispondere. Ti pare giusto?",
	},
	["und.npc_meet.w26.asker.016"] = {
		"viene {g:chiamato|chiamata} dentro dal corridoio da una mano che spunta da una porta socchiusa, e trova chi chiede già a sedere, come se il colloquio fosse stato prenotato.",
		"si accorge di chi chiede, fermo sulla soglia di una porta che un attimo prima era vuota, una mano alzata, non per salutare, solo per farsi vedere.",
	},
	["und.npc_meet.w26.asker.017"] = {
		"Sul tavolo di chi chiede c'è un piccolo ritratto in cornice, a faccia in giù. Resta così per tutto il tempo, e così le mie domande.",
		"Sul tavolo c'è un ritrattino girato contro il legno. Mi accorgo di non essere l'unica persona a evitare con cura di guardarlo.",
	},
	["und.npc_meet.w26.asker.018"] = {
		"Quando chiede un altro Reietto, il preambolo è breve. Nessun sussulto, nessuna cortesia imbarazzata sulla mia faccia. Solo la faccenda, tra colleghi della tomba.",
		"Nessuno finge di non vedere quel che resta della mia faccia, e nessuno la fissa. Tra i Reietti una richiesta può cominciare dalla richiesta.",
	},
	["und.npc_meet.w26.asker.019"] = {
		"si sente chiedere, prima di ogni altra cosa, se sa leggere; la risposta viene annotata, e la richiesta prosegue.",
		"deve rispondere prima di tutto, con grande serietà, a domande sulla propria calligrafia, e solo dopo a qualunque altra cosa.",
	},
	["und.npc_meet.w26.asker.020"] = {
		"Ti ascolto. Non prometto. Ascolto.",
		"Vai piano. Quaggiù ho imparato che contano i dettagli.",
	},
	["und.npc_meet.w26.hostess.001"] = {
		"Il primo sguardo dell'oste va ai miei stivali: quanta strada, quanta usura, quanta stanchezza. La faccia viene dopo, e a quel punto il prezzo della stanza è già deciso.",
		"Prima gli stivali, poi le spalle, poi la faccia. Quando arriva il benvenuto, tutta la mia strada è già stata letta dai piedi.",
		"Gli osti di ogni dove leggono gli stivali prima della faccia. Questo lo fa più lentamente e con più scrupolo, e non gli sfugge niente.",
	},
	["und.npc_meet.w26.hostess.002"] = {
		"si sente chiedere dall'oste, con educazione perfetta, che tipo di pasto desideri: quello che si mangia, o quello che ci si tiene davanti per compagnia.",
		"sente l'oste porre la domanda senza il minimo imbarazzo: un piatto da mangiare, o un piatto per tenere occupate le mani?",
		"si vede proporre due liste con la stessa voce pacata, una per chi mangia e una per chi si limita a ricordare di averlo fatto.",
	},
	["und.npc_meet.w26.hostess.003"] = {
		"L'oste volta il registro degli ospiti su una pagina bianca. Le prime pagine, intravedo, sono in un'altra grafia e un altro inchiostro: nomi scritti dai vivi, prima della caduta.",
		"Un registro pesante sul banco, aperto verso il fondo. Il davanti è più vecchio, tutto nomi sbiaditi. Qualcuno di loro, sospetto, adesso siede a questi tavoli.",
		"Il registro è così vecchio che le prime pagine si sfogliano con due dita, con cautela, oltre i nomi dei vivi, fino a quella dove andrà il mio.",
	},
	["und.npc_meet.w26.hostess.004"] = {
		"Un'offerta: fare di questa locanda la mia casa, con le parole che dicono tutti gli osti del mondo. Dette in una cripta, da un padrone di casa morto, suonano più strane e in qualche modo più sincere.",
		"«Fai di questo posto la tua casa», dice l'oste, la stessa formula che ho sentito in ogni paese con un focolare. Qui sembra meno una formula e più un'offerta.",
		"Lo dice come lo dicono tutti gli osti: questa locanda può essere casa tua. In una città costruita dentro una tomba, non mi aspettavo che l'offerta mi toccasse.",
	},
	["und.npc_meet.w26.hostess.005"] = {
		"nota che l'oste cura il piccolo fuoco tenuto per gli ospiti vivi stando a distanza di un braccio, lo alimenta con le molle e non ci scalda mai una mano.",
		"vede l'oste ravvivare le braci del braciere degli ospiti con un lungo ferro, tenendosi ben indietro, come si maneggia qualcosa di utile e poco amichevole.",
		"si accorge che l'oste gira intorno al fuoco degli ospiti invece di passarci accanto, con una curva larga ed educata, come si aggira un cane addormentato sul pavimento.",
	},
	["und.npc_meet.w26.hostess.006"] = {
		"Una sedia, una lampada, e nessuna domanda su dove sono {g:stato|stata}. L'ultima cosa la pago a parte.",
		"Solo un angolo e una candela. Il resto del mondo può aspettare fuori dalla tua porta.",
	},
	["und.npc_meet.w26.hostess.007"] = {
		"Senza guardare il registro, l'oste indica la stanza libera. Il terzo letto a sinistra scricchiola; il secondo non scricchiola dai tempi della piaga. Prendo il secondo.",
		"Chiedi un letto silenzioso e l'oste ti presenta la voce di ogni letto, uno per uno, come un canattiere presenta i suoi segugi. Il mio, pare, sospira.",
		"Ogni letto ha il suo carattere, spiega l'oste, e per me raccomanda il più mite. Vuol dire, scopro, quello che si lamenta meno.",
	},
	["und.npc_meet.w26.hostess.008"] = {
		"guarda l'oste tirare fuori una panca larga e bassa senza che nessuno glielo chieda, mentre un tauren si china sotto l'architrave, e sistemarla dove il soffitto è più alto.",
		"assiste mentre l'oste va a prendere sul retro uno sgabello largo il doppio degli altri, appena le corna di un tauren compaiono sulla porta.",
	},
	["und.npc_meet.w26.hostess.009"] = {
		"Il benvenuto è perfetto parola per parola, il calore proprio dove dovrebbe stare quello di un oste. Come una vecchia aria su un violino incrinato: tutte le note giuste, e sotto le note manca qualcosa.",
		"Ogni cortesia al suo posto, ogni frase lucidata. L'oste suona l'ospitalità come un musicista esegue a memoria un pezzo che non sente più.",
	},
	["und.npc_meet.w26.hostess.010"] = {
		"Notizie da lassù? Le rovine sono sempre in rovina e la strada per Brill è sempre la strada per Brill.",
		"Vuoi notizie? Il cortile è a pezzi come prima, Tirisfal è grigia come sempre, e i crociati sono scontenti come al solito.",
	},
	["und.npc_meet.w26.hostess.011"] = {
		"Niente cibo offerto, e nessuno se l'aspettava. L'oste mette fuori una sedia, una candela e gli ultimi pettegolezzi. Per chi è morto è tutto il menù, ed è servito bene.",
		"Tra due morti l'oste salta del tutto lo stufato e il discorso dei letti. Una sedia, un cenno, due chiacchiere sugli speziali. Mi sento di casa.",
	},
	["und.npc_meet.w26.hostess.012"] = {
		"trova la candela del tavolo più vicino già smoccolata prima di arrivarci; l'oste ha il dono di vedere la strada di un ospite qualche passo prima.",
		"viene {g:indirizzato|indirizzata} verso un tavolo dall'oste con un piccolo giro di polso, e ne trova lo stoppino appena tagliato, la sedia scostata proprio all'angolo giusto.",
		"viene {g:accompagnato|accompagnata} a una sedia che l'oste ha già scostato dal tavolo, la candela accanto appena accesa, come se il suo arrivo fosse atteso da un po'.",
	},
	["und.npc_meet.w26.hostess.013"] = {
		"Prima di tutto arrivano le scuse per l'umido delle stanze, come se fosse una mancanza personale. È l'unica cosa, a Undercity, per cui qualcuno sembri chiedere scusa.",
		"Una parola di rammarico per l'umido, dall'oste, prima di ogni altra cosa. Quaggiù la cortesia si è conservata meglio della biancheria asciutta.",
		"Prima del prezzo, prima del benvenuto, l'oste si dice dispiaciuto per l'umido. In questa città nessuno chiede scusa per il buio; per l'umido, pare, è diverso.",
	},
	["und.npc_meet.w26.hostess.014"] = {
		"viene {g:accolto|accolta} da un oste col grembiule stirato in pieghe così nette da poterci tagliare il pane, e le mani giunte sopra finché non c'è qualcosa da fare.",
		"nota il grembiule dell'oste: immacolato, inamidato, con le pieghe di un'alta uniforme, l'unica cosa ben tesa in una stanza dove tutto il resto si è afflosciato per l'umido.",
	},
	["und.npc_meet.w26.hostess.015"] = {
		"Prendo la sedia che sceglieresti tu, se fossi tipo da sedersi.",
		"Mettimi dove c'è meno rumore. Tu lo sai: è da più tempo di chiunque che ascolti questa stanza.",
		"C'è posto per un'altra persona? Non darò fastidio. Farò meno chiasso dei canali, almeno.",
	},
	["und.npc_meet.w26.hostess.016"] = {
		"Stanchezza, soldi in tasca, poca voglia di risse: il verdetto dell'oste, raggiunto in un'occhiata e scritto da nessuna parte. Vorrei sapere cos'altro c'era nella colonna.",
		"Un'occhiata oltre il banco e sono già {g:catalogato|catalogata}: paga, resta, niente guai. Gli osti tengono un registro in testa, e questo ha avuto parecchio tempo per tenerlo aggiornato.",
		"Gli occhi dell'oste fanno i conti prima che la bocca faccia il benvenuto: cosa vorrò, cosa pagherò, cosa romperò. Mi pare di uscirne bene.",
	},
	["und.npc_meet.w26.hostess.017"] = {
		"vede l'oste alzare gli occhi verso la porta a ogni passo nuovo, in fretta e poi via, come chi aspetti ancora, a metà, una certa faccia.",
		"non può fare a meno di notare come gli occhi dell'oste vadano alla porta ogni volta che si muove, e tornino indietro ogni volta un po' più piano.",
		"sorprende l'oste a guardare oltre {g:lui|lei}, verso la porta, solo per un attimo, come si controlla se è arrivata una lettera attesa da tempo.",
	},
	["und.npc_meet.w26.hostess.018"] = {
		"Sento l'oste salutare un orco con una parola nella lingua degli orchi, pronunciata con cura, un po' rigida. Imparata per mestiere, e imparata abbastanza bene da essere sentita.",
		"L'oste ha qualche parola per la lingua di ogni ospite: quella degli orchi per i soldati, qualcosa di basso e rotondo per i tauren. Poca roba. Abbastanza per posare un boccale con gentilezza.",
	},
	["und.npc_meet.w26.hostess.019"] = {
		"sente {other} frugare in un pesante mazzo di chiavi, molte più chiavi che stanze, ciascuna ancora col suo cartellino a inchiostro sbiadito.",
		"guarda l'oste scegliere una chiave da un mazzo che ne tiene tre volte più delle porte della locanda, come se le altre non fossero mai state buttate.",
	},
	["und.npc_meet.w26.sentry.001"] = {
		"passa accanto a una guardia la cui maglia è stata rammendata col fil di ferro dovunque gli anelli hanno ceduto: ogni riparazione è precisa, nessuna dello stesso colore del resto.",
		"supera un Deathguard dalla maglia rattoppata con giri di filo nero, tanti che ormai l'armatura è più rammendo che metallo.",
		"nota che la guardia in fondo alla rampa porta una maglia rammendata come una calza, col filo di ferro passato in ogni buco aperto dagli anni.",
	},
	["und.npc_meet.w26.sentry.002"] = {
		"Prima mi arriva «{g:cittadino|cittadina}», poi una pausa, poi «viandante». Vecchie parole di un regno che aveva dei cittadini: l'abitudine muore più piano di quanto sia morto il regno.",
		"«{g:Cittadino|Cittadina}», attacca la guardia, poi s'interrompe e ripiega su «viandante». Sotto quell'elmo, Lordaeron continua a distribuire titoli.",
		"Per poco la guardia non mi chiama {g:cittadino|cittadina}. La parola è già a metà strada quando si ricorda che non resta più un regno di cui essere cittadini.",
	},
	["und.npc_meet.w26.sentry.003"] = {
		"osserva una guardia dare indicazioni col calcio dell'alabarda, girata a indicare un corridoio, mentre la mano libera non lascia mai l'asta.",
		"vede una guardia mostrare a qualcuno la rampa giusta puntando col fondo dell'arma invece che con un dito, e battere due colpi sulla pietra dove arriva la svolta.",
		"sorprende una guardia a rispondere a un tauren smarrito con una spazzata del piede dell'alabarda verso il ponte giusto, la presa sull'asta ferma come tutto il resto.",
	},
	["und.npc_meet.w26.sentry.004"] = {
		"Questa guardia mi legge in un ordine preciso: prima le mani, poi la cintura, poi gli stivali, e solo alla fine la faccia. Quaggiù le facce mentono. Le mani si nascondono peggio.",
		"Mani, cintura, stivali, faccia. È questo il percorso degli occhi della guardia, ogni volta, come se qualcuno l'avesse inculcato alla ronda tanto tempo fa e fosse rimasto lì.",
		"Prima le mani. Poi la cintura, gli stivali, e la faccia per ultima. Lo sguardo della guardia rispetta quell'ordine come una pattuglia rispetta il suo giro.",
	},
	["und.npc_meet.w26.sentry.005"] = {
		"La voce della guardia esce dall'elmo un po' in ritardo sulle parole, come se avesse dovuto risalire da un punto molto più in basso.",
		"Quando la guardia parla, l'elmo le dà un filo di latta, e la frase finisce piatta, senza salire. Domande e ordini suonano tali e quali.",
		"Una parola breve da sotto la visiera, vuota e secca. Non so se fosse un saluto o un avvertimento, e sospetto che alla guardia vadano bene entrambi.",
	},
	["und.npc_meet.w26.sentry.006"] = {
		"passa accanto a una guardia che tiene tutto il peso su una gamba sola; l'altra è fasciata con stecche di legno e cuoio, e il posto lo tiene lo stesso.",
		"nota un Deathguard piantato sotto l'arco su una gamba sana e una steccata con listelli e spago, dritto quanto gli altri.",
		"trova una guardia che ha dipinto la gamba steccata dello stesso scuro dell'armatura, così che a prima vista il rimedio sembra far parte della divisa.",
	},
	["und.npc_meet.w26.sentry.007"] = {
		"Le mani dove si vedono, lo so. Potresti dirmi dove, di preciso.",
		"Mani bene in vista, come sempre. Se le vuoi più in alto, basta un cenno.",
	},
	["und.npc_meet.w26.sentry.008"] = {
		"Della guardia è tutto vecchio: la maglia, gli stivali, la sopravveste diventata marrone. Tutto tranne il filo dell'alabarda, oliato e lucente, più nuovo della mano che la regge.",
		"Stivali rattoppati, una sopravveste sbiadita, un elmo con un'ammaccatura che nessuno ha raddrizzato. E poi il ferro dell'alabarda, tenuto come uno specchio. So bene a cosa tiene la guardia.",
		"In questa guardia niente è nuovo, tranne l'acciaio in cima all'asta. Quello lo è parecchio. Ne prendo nota, e tiro dritto.",
	},
	["und.npc_meet.w26.sentry.009"] = {
		"cammina sotto lo sguardo di una guardia con un elmo di foggia reale, lo stemma limato via dalla fronte e il punto nudo più chiaro del resto dell'acciaio.",
		"scorge una guardia il cui elmo ha ancora la forma di quelli delle truppe di palazzo, anche se lo stemma che portava è stato raschiato via.",
		"si sente osservare da sotto un vecchio elmo della guardia di palazzo, con lo stemma tolto chissà quando: ne restano solo quattro buchi di ribattino a ricordarlo.",
	},
	["und.npc_meet.w26.sentry.010"] = {
		"Strano: la guardia non guarda me, ma la mia ombra sul muro, allungata dalla luce delle torce. Forse un'ombra dice più di una faccia.",
		"Lo sguardo della guardia si posa sulla mia sagoma, là dove la torcia la proietta su per la pietra. Qualunque cosa ci legga, sembra bastarle, e distoglie gli occhi.",
	},
	["und.npc_meet.w26.sentry.011"] = {
		"vede una guardia rendere il saluto a un orco di passaggio, pugno sul pettorale, con un attimo di ritardo e molta precisione, come una parola imparata in una lingua straniera.",
		"osserva un Deathguard rispondere al colpo sul petto di un soldato orco con lo stesso gesto, rigido, come un copista che riproduce una firma da un modello.",
	},
	["und.npc_meet.w26.sentry.012"] = {
		"Le mie cuciture vengono esaminate come un sarto controlla un orlo, con professionalità, e poi la guardia fa un piccolo cenno. Sono in regola. Quaggiù vale come un bentornato a casa.",
		"Un'occhiata ai punti sul mio polso, una alla faccia, un cenno. Tra i morti le guardie ti esaminano le cuciture come i vivi ti esaminano i documenti.",
	},
	["und.npc_meet.w26.sentry.013"] = {
		"Non serve che ti volti. La strada la conosco, e so che mi guarderai percorrerla.",
		"Non ti chiedo indicazioni. Indicheresti e basta, e poi staresti a guardare se ho dato retta.",
		"Risparmia la fatica agli occhi: so dove vado. Tanto mi seguirai lo stesso con lo sguardo, vero?",
	},
	["und.npc_meet.w26.sentry.014"] = {
		"Il cenno che la guardia mi fa è preciso al dito: il cenno per un alleato, misurato sul trattato. Non un dito più caldo, e nemmeno più freddo.",
		"Per chi è dell'Orda la guardia ha un cenno tutto suo. Ho visto quello per gli estranei. Il nostro è appena più profondo, e per niente più amichevole.",
	},
	["und.npc_meet.w26.sentry.015"] = {
		"nota file di piccole tacche incise sull'asta dell'alabarda di una guardia, raggruppate a cinque a cinque, senza che si possa capire cosa contino.",
		"intravede segni di conteggio incisi lungo l'arma di una guardia, centinaia, consumati in basso fino a non leggersi più e freschi in cima.",
		"scorge una colonna di graffi lungo l'asta che una guardia stringe, ordinata come un registro; qualunque cosa contino, il conto non è finito.",
	},
	["und.npc_meet.w26.sentry.016"] = {
		"Niente da segnalare, immagino? Lo dici benissimo, anche senza dirlo.",
		"Non voglio disturbare il tuo stare immobile: si vede che ci hai lavorato.",
		"Ti chiederei come va il turno, ma credo di avere la risposta davanti agli occhi.",
	},
	["und.npc_meet.w26.sentry.017"] = {
		"La guardia mi chiede il nome e non annota niente. Credo che sia solo per sentirne pronunciare uno che non sia una parola d'ordine o un comando.",
		"«Nome?», chiede la guardia, e io lo dico, e niente viene scritto. Lo ripete una volta sola, piano, come per saggiarne il peso.",
	},
	["und.npc_meet.w26.sentry.018"] = {
		"Qualcuno dovrebbe ringraziarti per stare qui di guardia. Consideralo fatto.",
		"Tu tieni quest'arco, io mi tengo al centro del passaggio. Ti pare un buon accordo?",
		"Calma, sto solo passando. Non avrai niente da mettere a rapporto su di me.",
	},
	["und.npc_meet.w26.sentry.019"] = {
		"vede una guardia infilare sotto il polsino del guanto qualcosa di piccolo e secco, forse un fiore pressato, prima di tornare a fissare il corridoio.",
		"sorprende una guardia a rigirare tra due dita un rametto secco, che sparisce sotto una cinghia appena qualcuno si avvicina.",
	},
	["und.npc_meet.w26.tutor.001"] = {
		"deve ripetere lo stesso piccolo gesto finché smette di sembrare una domanda, e solo allora chi insegna apre bocca.",
		"ripete un movimento semplice su richiesta dell'insegnante, una volta e poi un'altra, finché quella testa si inclina di un soffio e resta così.",
		"esegue il primo gesto sotto uno sguardo che non sbatte mai le palpebre, e si sente dire, piano, di ricominciare dai piedi.",
	},
	["und.npc_meet.w26.tutor.002"] = {
		"La prima cosa che fa l'insegnante è cercare una pagina pulita e scriverci in cima il mio nome. Sopra, pagine e pagine di altri nomi, qualcuno cancellato con una riga ordinata.",
		"Il mio nome finisce in un registro di allievi prima ancora che abbia imparato qualcosa. Alcuni nomi sopra il mio sono attraversati da una riga sottile. Nessuno spiega la riga.",
	},
	["und.npc_meet.w26.tutor.003"] = {
		"Posso tornare dopo, se prima preferisci finire di fissarmi.",
		"Fai pure con calma a squadrarmi. Ho capito che qui si usa così.",
		"È una smorfia o è solo la tua faccia a riposo? In ogni caso, sono {g:pronto|pronta}.",
	},
	["und.npc_meet.w26.tutor.004"] = {
		"Le correzioni arrivano in un linguaggio antico e cortese, le buone maniere che Lordaeron insegnava prima di cadere. È come prendere lezione da un libro che ha imparato a stare in piedi.",
		"Parole formali, pause formali, un inchino prima della prima istruzione. Qualunque scuola abbia formato questa persona, ha chiuso insieme al regno.",
	},
	["und.npc_meet.w26.tutor.005"] = {
		"aspetta mentre l'insegnante pareggia lo stoppino di una lampada con due dita, lo regola, lo studia, e solo allora si volta a guardare.",
		"resta in piedi mentre si pareggia uno stoppino, si liscia una manica e si piega l'angolo di una pagina: la lezione, a quanto pare, comincia quando la stanza è in ordine.",
	},
	["und.npc_meet.w26.tutor.006"] = {
		"«Accettabile», dice l'insegnante, e un apprendista nell'angolo alza la testa di scatto. Devo dedurne che in questa città è un gran complimento.",
		"Per il mio impegno ricevo una parola sola: «adeguato». Da come si volta qualcuno che passa, potrei aver appena ricevuto tutti gli onori.",
	},
	["und.npc_meet.w26.tutor.007"] = {
		"Dimmi cosa sbaglio. Tutto quanto. Meglio sentirlo quaggiù che scoprirlo là fuori.",
		"Non addolcirlo per me. Dillo chiaro e lo correggo.",
		"Ogni mia cattiva abitudine, indicala. Non me la prenderò.",
	},
	["und.npc_meet.w26.tutor.008"] = {
		"Chi insegna qui non mi guarda mai in faccia. Sono le mie mani a essere studiate, come un orafo studia un castone. Quaggiù i volti dicono poco, le mani dicono tutto.",
		"Occhi sulle mie mani, per tutto il tempo. Non è scortesia, credo. In una città dove i volti hanno smesso di raccontare, una persona la si legge dalle mani.",
		"Le mie mani vengono prese e girate, palmi, nocche, polsi, come fa chi compra con un attrezzo. Solo dopo vengo {g:guardato|guardata} in faccia.",
	},
	["und.npc_meet.w26.tutor.009"] = {
		"osserva l'angolo dell'insegnante lungo l'anello: una sedia, un tavolo, una rastrelliera di attrezzi coperta da un drappo scuro, ogni cosa collocata come se fosse stata misurata.",
		"si accorge che nella nicchia di chi insegna niente è fuori posto: la sedia in squadra col tavolo, il drappo sulla rastrelliera piegato ad angoli esatti.",
	},
	["und.npc_meet.w26.tutor.010"] = {
		"Sono {g:morto|morta} sapendo meno di quanto so adesso. Ogni lezione quaggiù è un piccolo furto alla tomba, e chi mi insegna sembra provarci lo stesso gusto silenzioso.",
		"Il Re dei Lich ci istruiva a forza di comandi. Qui invece mi si chiede di provare. Dopo quello, essere {g:corretto|corretta} sembra quasi una cortesia.",
	},
	["und.npc_meet.w26.tutor.011"] = {
		"deve avvicinarsi per cogliere le prime parole dell'insegnante, dette appena sopra il gocciolio dei muri, e sospetta che sporgersi fosse già la prima lezione.",
		"si china per sentire un'istruzione detta quasi sottovoce, e riceve un lieve cenno del capo per lo sforzo.",
		"impara, prima di ogni altra cosa, che chi insegna non alzerà quella voce sottile per farsi sentire, e fa un passo avanti perché non serva.",
	},
	["und.npc_meet.w26.tutor.012"] = {
		"Sono qui per imparare, non per piacere. Comincia quando vuoi.",
		"Qualunque cosa insegni, insegnala come se mi servisse davvero. Probabilmente mi servirà.",
		"Niente complimenti. Dimmi solo dove mettermi.",
	},
	["und.npc_meet.w26.tutor.013"] = {
		"C'è una panca per chi aspetta il proprio turno, e due ci sono già prima di me: un orco che batte il tallone, un Reietto che non si è mosso una volta. La prima lezione, qui, è la panca.",
		"Aspetto il mio turno dietro un troll che continua a sospirare e un Reietto che resta perfettamente immobile. Chi studia con questa persona impara prima di tutto ad aspettare, a quanto pare in due stili.",
		"Una fila su una panca: un tauren raccolto per occupare poco, un orco che fa scrocchiare le nocche, un Reietto con un libro aperto e non letto. Mi siedo in fondo e divento parte dell'arredo.",
	},
	["und.npc_meet.w26.tutor.014"] = {
		"si vede indicare un tratto di pavimento consumato e sbiadito da una lunga fila di allievi precedenti, e ci si mette, come richiesto, sulle orme di tutti loro.",
		"prende posto su una chiazza di pavimento levigata da ogni allievo venuto prima, e sente i piedi sistemarsi lì senza che nessuno lo dica.",
		"finisce, su indicazione di un dito ricurvo, sopra un segno chiaro consumato nel pavimento, e ci resta, sapendo quanti ci sono stati prima.",
	},
	["und.npc_meet.w26.tutor.015"] = {
		"Niente «buona fortuna» al congedo, come dicono gli insegnanti altrove. Solo «più tardi, un'altra volta». La fortuna non sembra una cosa in cui questa città creda.",
		"Altri insegnanti mi augurano buona fortuna quando me ne vado. Qui mi si dice soltanto quando tornare. Credo che, quaggiù, sia il congedo più affettuoso.",
	},
	["und.npc_meet.w26.tutor.016"] = {
		"nota sulla giacca dell'insegnante un contorno sbiadito dove un tempo era cucito uno stemma del vecchio regno, scucito con cura e mai sostituito.",
		"scorge, sul petto della giacca di chi insegna, la forma tenue di un distintivo tolto da tempo, la stoffa lì più scura, come un'ombra conservata apposta.",
		"fa caso ai polsini dell'insegnante, fermati con vecchio ottone, in ordine come per una sfilata, su una giacca sopravvissuta al suo reggimento.",
	},
	["und.npc_meet.w26.tutor.017"] = {
		"Fammelo vedere una volta. Se mi serve la seconda, te lo chiedo.",
		"Comincia pure. Ascolto meglio di quanto sembri.",
	},
	["und.npc_meet.w26.tutor.018"] = {
		"Chi starà qui fra cent'anni potrebbe sentire queste stesse correzioni, con questa stessa voce asciutta. In questa città niente sembra avere in programma di andarsene.",
		"Ho la sensazione che questa persona abbia già detto ognuna di queste frasi mille volte, e che ne dirà altre mille ad allievi non ancora nati. Mi fa ascoltare con più attenzione.",
	},
	["und.npc_meet.w26.tutor.019"] = {
		"guarda l'insegnante tirare una pesante tenda davanti alla nicchia, riducendo l'anello là fuori a un brusio, prima di spendere anche una sola parola.",
		"viene {g:fatto|fatta} passare oltre una tenda socchiusa, che l'insegnante richiude senza commenti, e il rumore del corridoio si allontana.",
	},
	["und.npc_meet.w26.tutor.020"] = {
		"Chi insegna non è più tra i vivi; io sì. Continuo ad aspettare che la cosa conti, e non conta: un angolo sbagliato è sbagliato in qualunque città.",
		"Mi aspettavo, quasi, che i morti insegnassero in un altro modo. Non è così. Una cattiva abitudine riceve qui la stessa occhiata piatta che riceve ovunque sopra terra.",
	},
	["und.npc_meet.w26.vaultkeep.001"] = {
		"guarda chi sta al banco girare le pagine di un registro con una lunga spatola di legno lucidato, senza mai sfiorare la carta con un polpastrello.",
		"vede aprire al banco un registro spesso come un gradino, trovare la pagina giusta senza cercarla e posare un righello sotto la riga.",
		"osserva il registro aperto su un leggio inclinato, fermato a ogni angolo da un piccolo blocco di piombo, perché le pagine restino distese sotto una mano che non avrà fretta.",
	},
	["und.npc_meet.w26.vaultkeep.002"] = {
		"Chiedo se i miei risparmi qui renderanno qualcosa. Risposta, asciuttissima: «In questa cassaforte non cresce niente». Decido che è una regola, non una battuta.",
		"Niente interessi, niente commissioni, niente promesse. «Le monete al buio non si moltiplicano», mi si dice. Quaggiù suona quasi come una legge di natura.",
		"«Le monete si conservano. Non figliano», mi si risponde quando chiedo se rendono, e la penna torna a scrivere.",
	},
	["und.npc_meet.w26.vaultkeep.003"] = {
		"si sente rileggere il contenuto della propria cassetta con voce piatta e uniforme, ogni oggetto in ordine, fino all'ultimo rame piegato, senza che si guardi alcun elenco.",
		"ascolta chi sta al banco elencare ciò che ha lasciato in custodia, pezzo per pezzo, a memoria, col tono di un notaio che legge un testamento.",
	},
	["und.npc_meet.w26.vaultkeep.004"] = {
		"I guanti di chi sta al banco sono rammendati su ogni polpastrello, con ordine, molte volte. Chi li porta maneggia le cose altrui con grande cura, e da parecchio tempo.",
		"Guanti sottili, rammendati e rirammendati sulle punte. Non si consumano così dei guanti trattando male ciò che non è tuo.",
		"Guanti grigi, così spesso rammendati sulle punte che il rammendo è diventato il guanto. Mani attente, dunque, e da moltissimo tempo.",
	},
	["und.npc_meet.w26.vaultkeep.005"] = {
		"Contale due volte, se vuoi. Io non ho fretta, e tu evidentemente nemmeno.",
		"Mettilo in un posto buio e noioso. Mi dicono che qui ne avete in abbondanza.",
		"Il solito. Tienilo, dimentica che c'è, ridammelo quando lo chiedo.",
	},
	["und.npc_meet.w26.vaultkeep.006"] = {
		"si accorge che chi sta al banco scrive con la lampada abbassata, il viso vicino alla pagina, come se gli occhi stessi bastassero a vederci.",
		"vede chi tiene il registro chinarsi sulla pagina finché il lieve chiarore di due occhi non vi si posa, e la lampada lì accanto sembra servire soprattutto agli ospiti.",
	},
	["und.npc_meet.w26.vaultkeep.007"] = {
		"Neanche una domanda su da dove venga tutta questa roba. Qui, credo, è una faccenda privata, come la causa di un decesso.",
		"Un fagotto macchiato e uno pulitissimo vengono accolti con la stessa espressione. Chiedere la provenienza delle cose, in questa città, sembra cattiva educazione.",
		"Al banco nessuno domanda da dove arrivi la mia roba. Qui la discrezione non è un servizio. È semplicemente lo stile della casa.",
	},
	["und.npc_meet.w26.vaultkeep.008"] = {
		"intravede, in un vassoio dietro il banco, una manciata di vecchie monete con la testa di un re, tenute in disparte e mai date come resto.",
		"nota accanto al gomito di chi sta al banco una ciotolina di monete annerite del vecchio regno, tenute da parte, lucidate, e chiaramente non da spendere.",
	},
	["und.npc_meet.w26.vaultkeep.009"] = {
		"Le mie dita armeggiano con una fibbia, e chi sta al banco semplicemente aspetta, immobile, finché non ho finito. È l'attesa meno impaziente che mi sia mai stata concessa.",
		"Mi cade una moneta e la inseguo sotto il banco. Quando riemergo, dall'altra parte nessuno si è mosso di un pollice, la penna ancora sospesa, come se il tempo si fosse fermato ad aspettarmi.",
		"Sbaglio due volte la fibbia della sacca. Dall'altra parte del banco nessun sospiro, nessun dito che tamburella: solo immobilità, che aspetta esattamente quanto serve.",
	},
	["und.npc_meet.w26.vaultkeep.010"] = {
		"guarda una campanella d'ottone suonare una volta sul banco, e una figura incappucciata sbucare dal retro con la sua cassetta, silenziosa all'andata come al ritorno.",
		"sente un solo tocco di campanello, e dal buio dietro il banco emerge una figura che posa una cassetta e se ne va senza un rumore.",
	},
	["und.npc_meet.w26.vaultkeep.011"] = {
		"Dietro il banco, file di cassette senza un granello di polvere, e in fondo alcune che ne sono coperte. Non chiedo quali proprietari abbiano smesso di venire. Al banco lo sanno benissimo.",
		"Alcune cassette sugli scaffali sono legate con un filo nero. Dall'altra parte del banco si accorgono che l'ho notato, e nessuno dice nulla, il che è già una risposta.",
		"Qualche cassetta sullo scaffale alto è diventata morbida di polvere, l'unica polvere di tutta la banca. Non chiedo di chi siano. Credo di preferire non saperlo.",
	},
	["und.npc_meet.w26.vaultkeep.012"] = {
		"Tutto dentro, niente fuori. Tornerò a prenderlo quando mi servirà.",
		"La mia cassetta, se sei così gentile. Saprai tu quale.",
	},
	["und.npc_meet.w26.vaultkeep.013"] = {
		"si vede porgere un foglietto col deposito trascritto in una grafia così piccola e regolare da sembrare incisa, e l'inchiostro, chissà come, già asciutto.",
		"riceve una ricevuta grande come una carta da gioco, riempita da un bordo all'altro di lettere minuscole, e il consiglio, non richiesto, di non perderla mai.",
	},
	["und.npc_meet.w26.vaultkeep.014"] = {
		"C'è una sola persona in tutta Azeroth che sa esattamente cosa possiedo, fino all'ultimo bottone spaiato, ed è chi sta zitto dietro un banco, in una cantina. Lo trovo stranamente rassicurante.",
		"Al banco conoscono l'inventario completo della mia vita meglio di me. Dovrebbe mettermi a disagio. Invece mi sento {g:custodito|custodita}.",
	},
	["und.npc_meet.w26.vaultkeep.015"] = {
		"sente un mazzo di chiavi muoversi alla cintura di chi sta al banco, una piccola musica secca, e tace mentre quella giusta viene scelta senza guardare.",
		"nota la lunga catena di chiavi appesa al fianco della persona al banco, ognuna con un cartellino d'osso, e nessuna che vada mai cercata.",
	},
	["und.npc_meet.w26.vaultkeep.016"] = {
		"Per quel che ne so, i miei risparmi riposano a poche volte di distanza dalla mia prima tomba. Al banco non la trovano divertente. Io, un poco sì.",
		"Adesso tengo le monete in una cripta. Prima ci stavo io. È un progresso, in un certo senso, e dal banco arriva un cenno, come se fosse una battuta comune tra i clienti.",
	},
	["und.npc_meet.w26.vaultkeep.017"] = {
		"Abbine cura. Tornerò a prenderlo, in un modo o nell'altro.",
		"Custodiscilo bene. Ogni briciola di questa roba mi è costata fatica.",
	},
	["und.npc_meet.w26.vaultkeep.018"] = {
		"guarda chi sta al banco spingere le sue monete in pile da dieci con la punta della penna, pareggiarle, e solo allora degnarsi di scrivere una cifra.",
		"vede le monete sparse sul banco radunate in colonnine ordinate da un solo polpastrello, tutte della stessa altezza, prima che venga registrato alcunché.",
		"deve aspettare che un mucchietto di rame diventi una fila di torrette identiche, allineate col fondo di una penna.",
	},
	["und.npc_meet.w26.vaultkeep.019"] = {
		"Prima di riporre qualunque cosa, al banco mi chiedono una parola, una qualsiasi, e la scrivono accanto al mio nome. Ne scelgo una che ricorderò. Somiglia stranamente a un giuramento.",
		"Una parola scelta da me finisce nel registro accanto al mio nome, perché nessun altro possa reclamare la mia cassetta. La scelgo con cura. Quaggiù è la cosa più vicina a una firma che possiedo.",
	},
	["und.npc_meet.w26.vaultkeep.020"] = {
		"Non serve sorridere. Mi fido di più quando non lo fai.",
		"Non dirmi dove lo tieni. Mi preoccuperei e basta.",
	},
	["und.npc_meet.w26.vendor.001"] = {
		"guarda il mercante avvolgere l'acquisto di un cliente in un foglio strappato da un vecchio proclama del regno, il sigillo reale piegato all'interno senza pensarci due volte.",
		"scopre che la carta in cui il mercante incarta la merce è vecchia stampa: un decreto di Lordaeron, strappato in comodi quadrati, col sigillo reale che spunta su un pacchetto ogni tre.",
		"osserva il mercante strappare una pagina da un grosso fascio di vecchi avvisi del regno, coprifuoco e ruoli delle tasse, e usarla per incartare un mozzicone di candela.",
	},
	["und.npc_meet.w26.vendor.002"] = {
		"Due colpetti sul banco, sempre, prima che il mercante parli. Come un tempo un banditore suonava la campanella, forse, ridotto alla punta di un dito.",
		"Il mercante bussa due volte sul legno prima di ogni prezzo, piano, come a chiedere il permesso al tavolo. Finisco per aspettarlo.",
		"Toc, toc sulle assi, e poi il prezzo. Un'abitudine di qualche mercato di sopra, dove voleva dire qualcosa. Quaggiù vuol dire solo: ascolta.",
	},
	["und.npc_meet.w26.vendor.003"] = {
		"vede il mercante alzare la lampada per un cliente orco e riabbassarla per il Reietto che viene dopo, una piccola cortesia in un senso e nell'altro.",
		"vede la lampada del banco ravvivarsi per un tauren e abbassarsi appena si fa avanti un compratore morto, come se la luce si offrisse secondo i gusti.",
		"scorge il mercante regolare lo stoppino a ogni nuovo compratore: più alto per gli occhi dei vivi, più basso per i morti, che sembrano preferirla fioca.",
	},
	["und.npc_meet.w26.vendor.004"] = {
		"Fammi vedere cosa compreresti tu. Mi fido più di quello che di qualunque cartello.",
		"Lascia stare il più venduto. Quale terresti per te?",
	},
	["und.npc_meet.w26.vendor.005"] = {
		"Qual è la cosa più vecchia su questo banco? Non è in vendita? Allora la seconda più vecchia.",
		"Quale di queste è qui da più tempo? Mi piace comprare ciò che aspetta.",
	},
	["und.npc_meet.w26.vendor.006"] = {
		"C'è uno sgabello dalla mia parte del banco e nessuno dalla parte del mercante. Uno dei due potrebbe stancarsi; la bancarella è stata sistemata pensando a questo.",
		"L'unica seduta della bancarella è per i clienti. Il mercante sta in piedi, ci è sempre stato, e ci starà quando ripasserò di qui.",
		"Uno sgabello, e sta dalla parte del cliente. Il mercante sta dietro quel banco da abbastanza tempo da essersi scordato che sedersi abbia mai fatto parte del mestiere.",
	},
	["und.npc_meet.w26.vendor.007"] = {
		"osserva il mercante misurare la corda all'antica, come al mercato, dalla punta delle dita alla spalla, un tratto dopo l'altro, contandoli con un mormorio secco.",
		"vede vendere la stoffa a braccia a una bancarella: il mercante tende ogni tratto lungo un braccio rigido e scandisce il conto ad alta voce, senza fretta.",
	},
	["und.npc_meet.w26.vendor.008"] = {
		"Niente richiami, niente imbonimenti. Il mercante ha solo inclinato un po' ogni oggetto, perché la luce della lampada lo trovi, e lascia parlare la merce.",
		"La bancarella non dice una parola. Tutto è girato un poco verso la lampada, fibbie, coltelli e bottiglie, e questa è tutta la reclame.",
		"Da questo mercante nemmeno una parola d'imbonimento. Ogni bottiglia e ogni fibbia è invece inclinata verso la lampada, così a vendere ci pensa la luce.",
	},
	["und.npc_meet.w26.vendor.009"] = {
		"Tra il resto nel vassoio del mercante, qualche vecchia moneta di Lordaeron, tutte girate a faccia in giù. Quaggiù nessuno vuole il profilo del vecchio re che lo guarda dal basso.",
		"Il vassoio delle monete del mercante tiene una manciata del vecchio argento del regno, tutto a faccia in giù. Non chiedo di chi sia la faccia. Credo di saperlo.",
		"Vecchio argento del regno nella cassa del mercante, ogni pezzo a faccia in giù, come se il profilo inciso fosse uno sguardo che nessuno vuole incrociare.",
	},
	["und.npc_meet.w26.vendor.010"] = {
		"si sente dire il prezzo in un sussurro, il mercante chino in avanti come se la cifra fosse un segreto fra loro due e la bancarella accanto non dovesse sentire.",
		"sente il prezzo mormorato oltre il banco, basso e confidenziale, anche se niente in un rotolo di corda sembra richiedere discrezione.",
		"si sporge per afferrare il prezzo, che il mercante pronuncia in un mormorio pensato per un solo ascoltatore, come se contrattare fosse una specie di confessione.",
	},
	["und.npc_meet.w26.vendor.011"] = {
		"Gli occhi del mercante vanno allo zaino prima che alla borsa: quanto è pieno, quanto pesa, quanto può ancora contenere. Un tipo pratico. Una vendita che nessuno riesce a portare non è una vendita.",
		"Prima di una parola di benvenuto, un'occhiata alle cinghie della mia sacca, a misurare lo spazio che resta. Il mercante vende alla sacca, non a me.",
	},
	["und.npc_meet.w26.vendor.012"] = {
		"Tutto su questo banco è stato riparato almeno una volta: uno stivale risuolato, un secchio con un cerchio nuovo, una lanterna con un vetro di corno. In questa città non si butta niente che possa ancora servire.",
		"Rattoppato, rilegato, ricucito, col manico rifatto: il mercante non vende niente che non sia già stato salvato una volta. Le seconde vite sembrano la specialità della casa.",
		"Uno stivale rattoppato, una cintura con una fibbia nuova, un bollitore col beccuccio rifatto. Qui niente è nuovo, e niente è rotto. Il mercante vende dei sopravvissuti.",
	},
	["und.npc_meet.w26.vendor.013"] = {
		"Nel Drag un mercante mi avrebbe gridato il prezzo da una parte all'altra della strada prima ancora che mi fermassi. Questo aspetta in silenzio che io chieda, come se chiedere fosse il primo pagamento.",
		"I mercati dell'Orda sono rumorosi; sono {g:abituato|abituata} a farmi vendere le cose. Qui il mercante aspetta che sia io a parlare, e il silenzio mi fa venir voglia di comprare qualcosa.",
	},
	["und.npc_meet.w26.vendor.014"] = {
		"resta al banco mentre il mercante allunga una mano all'indietro senza voltarsi e tira fuori proprio l'oggetto giusto da una parete di cassetti tutti uguali, come se la mano conoscesse la bottega meglio degli occhi.",
		"vede un mercante rispondere a una richiesta aprendo un cassettino fra cinquanta, senza guardare, e posare la cosa sul banco prima che la domanda sia finita.",
		"segue le dita di un mercante fino a un solo rocchetto di filo in un mobile di cento cassetti, trovato al primo colpo mentre gli occhi non lasciano mai il cliente.",
	},
	["und.npc_meet.w26.vendor.015"] = {
		"Il mercante lascia cadere il sorriso riservato ai clienti vivi appena mi avvicino. Tra due morti sono affari e basta, e scopro che mi piace di più.",
		"Per me niente spettacolo: niente benvenuto, niente chiacchiere, niente finta che la merce sia fresca. Un morto che vende a un altro. È riposante.",
	},
	["und.npc_meet.w26.vendor.016"] = {
		"Fai con calma. Io non ho fretta, e dubito che tu ne abbia mai avuta.",
		"Nessuna fretta. Qualunque cosa tu stia contando, contala due volte: aspetto.",
	},
	["und.npc_meet.w26.vendor.017"] = {
		"legge la tavola dipinta sopra una bancarella, e sotto le lettere fresche affiora il fantasma di un'insegna più vecchia: un altro mestiere, un'altra strada, da tempo scomparsi.",
		"si accorge che la tavola del mercante è stata ridipinta almeno due volte, e che le lettere più vecchie, ancora appena leggibili, appartengono a una bottega della città viva di sopra.",
		"alza gli occhi alla tavola di una bancarella, scritta di fresco, e attraverso la vernice intravede la forma sbiadita di un nome più vecchio, di quando la bottega stava nella città di sopra.",
	},
	["und.npc_meet.w26.vendor.018"] = {
		"Uno dei pesi sulla bilancia del mercante è un semplice anello d'oro. Pesa giusto, pare. Non chiedo a cos'altro servisse un tempo.",
		"Tra i pesi d'ottone della bilancia c'è un anello, sottile e d'oro. Il mercante lo usa per le misure più piccole e lo pulisce dopo ogni pesata.",
	},
	["und.npc_meet.w26.vendor.019"] = {
		"posa una fibbia dopo averla esaminata, e {other} la fa scivolare indietro di un dito, esattamente dove stava prima, senza commenti.",
		"prende in mano una lampada per guardarla e la rimette giù; il mercante subito la gira di un quarto, perché torni a guardare il passaggio come tutte le altre.",
	},
	["und.npcd_guard_open.w26.gopen.001"] = {
		"Resta sulle passerelle e lontano dai parapetti. Erano già vecchi quando la città di sopra era ancora in piedi.",
		"I ponti si attraversano, non ci si appoggia. Il ferro è più antico della mia postazione, e la mia postazione non è giovane.",
		"Stai lontano dalle ringhiere. Hanno retto a lungo, e nessuno ha promesso che reggeranno anche per te.",
	},
	["und.npcd_guard_open.w26.gopen.002"] = {
		"Chiedi. Ho sentito ogni domanda almeno due volte.",
		"La tua domanda. In breve.",
	},
	["und.npcd_guard_open.w26.gopen.003"] = {
		"Cammini sotto lo stendardo della Dama Oscura. Ogni corridoio della sua città è sorvegliato, e puoi chiedere la strada per ciascuno.",
		"Questa città la reggono la volontà della Dama Oscura e la nostra guardia. Qui dentro avrai risposta. Che cosa cerchi?",
		"Nel nome della Regina Banshee, le vie sono aperte a chi ne rispetta la pace. Chiedi.",
	},
	["und.npcd_guard_open.w26.gopen.004"] = {
		"Se è per gli ascensori, non li manovro, non li riparo, e ho smesso di scusarmi per loro.",
		"Fammi indovinare: gli ascensori. La prima lamentela di tutti, e l'ultima di nessuno.",
	},
	["und.npcd_guard_open.w26.gopen.005"] = {
		"Parla chiaro. La Scarlet Crusade manda gente dalle parole mielose, che guarda dappertutto tranne che me.",
		"Guardami mentre parli. Chi non lo fa, di solito, ha un motivo che sa di Scarlet Crusade.",
		"Parole semplici, grazie. Sono quelli con la lingua dolce che teniamo d'occhio.",
	},
	["und.npcd_guard_open.w26.gopen.006"] = {
		"Occhio a dove metti i piedi. Alcune pietre lungo l'anello sono coperchi, e quello che c'è sotto un tempo era qualcuno.",
		"Passo leggero vicino ai muri. Erano cripte prima di essere strade, e i vecchi nomi sono ancora sotto la polvere.",
	},
	["und.npcd_guard_open.w26.gopen.007"] = {
		"Vieni nella luce della lampada. Mi piace vedere con chi parlo, e lo stesso vale per il mio collega di fronte.",
		"Più vicino, dove arriva la torcia. Rispondo meglio quando vedo una faccia.",
		"Nella luce, per cortesia. Le ombre sono per il Rogues' Quarter, e se le tengano pure.",
	},
	["und.npcd_guard_open.w26.gopen.008"] = {
		"Non badare se non sbatto le palpebre: ho smesso da un pezzo. La tua domanda?",
		"Ti ascolto. Ascolto sempre. È quasi tutto il mestiere, ed è l'unico divertimento.",
		"Non c'è bisogno di gridare. In questa città un sussurro arriva in fondo all'anello prima che tu l'abbia finito.",
	},
	["und.npcd_guard_open.w26.gopen.009"] = {
		"Colori dell'Orda. Bene. Gli alleati della Dama Oscura girano liberi nella sua città; basta che ne rispettino le usanze.",
		"Chi sta con il Capoguerra è il benvenuto, sotto questa guardia. Che cosa ti serve?",
	},
	["und.npcd_guard_open.w26.gopen.010"] = {
		"Se non hai dove andare, continua a camminare; se ce l'hai, fatti da parte. In ogni caso, non in mezzo al ponte.",
		"Chiedi pure camminando. Io indico. Ho fatto pratica.",
		"Prima o poi da questa postazione passa tutto il traffico della città. Qualcosa mi dice che ne cerchi un pezzo in particolare.",
	},
	["und.npcd_innkeeper_open.w26.iopen.001"] = {
		"Gli ospiti vivi mi chiedono coperte, gli altri silenzio. Tu che cosa cerchi?",
		"Coperte o silenzio? Ne ho in abbondanza di tutti e due, e gli ospiti si regolano da soli.",
		"C'è chi vuole calore e chi vuole quiete. Dimmi quale, e ti indico l'angolo giusto.",
	},
	["und.npcd_innkeeper_open.w26.iopen.002"] = {
		"Siediti vicino al braciere, se l'umido ti è entrato nelle giunture. È l'unico angolo caldo che posso promettere a chiunque.",
		"Prendi lo sgabello accanto alle braci. Qualunque cosa tu sia, quaggiù l'umido prima o poi entra in tutti.",
	},
	["und.npcd_innkeeper_open.w26.iopen.003"] = {
		"Ti do il benvenuto sotto il tetto della Dama Oscura. Nel mio piccolo angolo, almeno, e gli sgabelli li offro io.",
		"La regina custodisce la città; io questa stanza. Entra, e lasciati custodire un po'.",
		"Entra, lascia il corridoio. Nella città della Dama Oscura poche porte si possono dire calde; questa è una.",
	},
	["und.npcd_innkeeper_open.w26.iopen.004"] = {
		"Fare l'oste in una città dove metà degli ospiti non dorme mai. Mi tiene con i piedi per terra, e le lenzuola pulite.",
		"Il riposo è uno strano mestiere tra gente che ne ha così poco bisogno. Eppure i letti sono fatti. Qualcuno arriva sempre.",
		"Metà dei miei ospiti il letto non lo tocca nemmeno: si prende la sedia. Io non discuto; anche una sedia si affitta.",
	},
	["und.npcd_innkeeper_open.w26.iopen.005"] = {
		"Prendi uno sgabello. Chi scende da lassù ha notizie attaccate agli stivali, e io le colleziono.",
		"Siedi, siedi. Hai l'aria di chi è stato in giro per il mondo, e quaggiù di mondo ce n'è sempre poco.",
	},
	["und.npcd_innkeeper_open.w26.iopen.006"] = {
		"Gli stivali giù dal tavolo, le armi giù dal letto, e per il resto fai come vuoi.",
		"Le regole della casa sono poche: niente stivali sul tavolo, niente lame sul cuscino. Il resto sono affari tuoi.",
		"Due regole sotto questo tetto. Gli stivali restano a terra, l'acciaio lontano dalle lenzuola. Accomodati.",
	},
	["und.npcd_innkeeper_open.w26.iopen.007"] = {
		"La stanza tranquilla in fondo è libera. Dentro c'è solo una candela, e la candela si fa gli affari suoi.",
		"C'è una stanza sul retro dove il rumore dell'anello non arriva. Prendila, se hai qualcosa a cui pensare.",
		"Se cerchi pace, l'ultima stanza ce l'ha: muri spessi, una porta che si chiude, e nessun vicino che parla.",
	},
	["und.npcd_innkeeper_open.w26.iopen.008"] = {
		"Occhio al gradino, entrando. Tutti ci fanno conoscenza una volta; dopo, siete vecchi amici.",
		"Attenzione, c'è un gradino. C'è sempre un gradino. I costruttori di questo posto adoravano i gradini.",
		"Avanti dentro, e un gradino giù. Tutti si scordano il gradino; il gradino non si scorda di nessuno.",
	},
	["und.npcd_innkeeper_open.w26.iopen.009"] = {
		"Posa quello che ti porti dietro: borse, pensieri, la strada. Almeno delle prime mi occupo io.",
		"Metti giù lo zaino. Qualunque altra cosa ti porti addosso, questo è un buon posto per posare anche quella.",
	},
	["und.npcd_innkeeper_open.w26.iopen.010"] = {
		"Un tempo, mi dicono, questa stanza custodiva l'argenteria di una grande famiglia. L'argenteria non c'è più; la stanza è ancora brava a tenere le cose al sicuro, persone comprese.",
		"Prima della caduta era il magazzino di una bella casa di sopra. Ora ci si mettono i viaggiatori. Entra: ha visto carichi peggiori.",
	},
	["und.npcd_merchant_open.w26.mopen.001"] = {
		"Tutto quello che c'è su questi scaffali è stato contato all'apertura e verrà contato alla chiusura. Guarda quanto vuoi.",
		"Curiosa pure. Conto la merce due volte: i miei occhi non hanno niente di meglio da fare.",
		"Fai con calma. Gli scaffali sono contati, e così le dita di chiunque li tocchi. Scherzo. Più o meno.",
	},
	["und.npcd_merchant_open.w26.mopen.002"] = {
		"Entra, lascia la passerella. La merce si conserva meglio lontano dall'aria dei canali, e anche i clienti.",
		"Vieni dentro, via dal corridoio: lo spiffero dei canali entra dappertutto. Anche nella mia merce, se glielo permetto.",
	},
	["und.npcd_merchant_open.w26.mopen.003"] = {
		"La pace della Dama Oscura fa bene ai commerci onesti. Al mio banco nessuno grida, e nessuno scappa senza saldare.",
		"Sotto la legge della regina un patto è un patto. Io mantengo i miei, e mi aspetto lo stesso. Allora, che cosa ti colpisce?",
		"La nostra città commercia più lenta di altre, ma non dimentica mai un debito, e nemmeno chi tratta onestamente.",
	},
	["und.npcd_merchant_open.w26.mopen.004"] = {
		"Non badare alla polvere. Non è trascuratezza, è carattere, e viene in omaggio con ogni acquisto.",
		"Sì, c'è polvere. La polvere è il segno che una cosa è durata. Qui tutto è durato.",
		"Impolverato, sì. In questa città la polvere è una forma di rispetto: vuol dire che le cose si lasciano in pace.",
	},
	["und.npcd_merchant_open.w26.mopen.005"] = {
		"Giralo verso la lampada e guarda bene. Preferisco che il difetto lo trovi qui, piuttosto che per strada.",
		"Alzalo alla luce, su. Un venditore che non ti lascia guardare ti sta vendendo il buio.",
		"Portalo sotto la lampada. Non voglio che si dica che lascio vendere la penombra al posto mio.",
	},
	["und.npcd_merchant_open.w26.mopen.006"] = {
		"Parla un po' più forte, le orecchie non sono più quelle di una volta. Niente di me è più quello di una volta, tranne la merce, che è migliorata.",
		"Più forte, per cortesia. L'udito se n'è andato come il resto di me. Chi mercanteggia, però, lo sento benissimo.",
	},
	["und.npcd_merchant_open.w26.mopen.007"] = {
		"Prenditi tutto il tempo che serve. Una volta ho visto un cliente consumare mezza candela per scegliere un ago. Un buon ago, alla fine.",
		"Al mio banco non si ha fretta. C'è chi è rimasto qui per tutta una candela davanti a un rocchetto di filo, ed è andato via contento.",
		"Guarda con calma. Un acquisto fatto di fretta torna al banco, e non piace a nessuno.",
	},
	["und.npcd_merchant_open.w26.mopen.008"] = {
		"La moneta dell'Orda vale bene a questo banco. Agli alleati della Dama Oscura, bilancia onesta e risposte dritte.",
		"Vedo i colori dell'Orda. Il denaro dei nostri alleati, qui, vale quanto il nostro, e così lo tratterò.",
	},
	["und.npcd_merchant_open.w26.mopen.009"] = {
		"Gran parte di ciò che vendo è scesa dalle rovine di sopra, pulita e aggiustata. Ogni pezzo era di qualcuno. Ora può essere tuo.",
		"Roba aggiustata, per lo più. Lordaeron si è lasciata dietro un sacco di cose, e io do loro una seconda vita.",
	},
	["und.npcd_merchant_open.w26.mopen.010"] = {
		"Ah, qualcuno che si ferma invece di tirare dritto. Già il mio preferito del turno.",
		"Hai rallentato. Quasi tutti tirano dritto verso la banca. Lascia che la sosta valga la pena.",
		"Bene, qualcuno con un momento libero. La casa d'aste può aspettare; il mio banco no, non a lungo.",
	},
	["und.quest_complete.w26.aftermath.001"] = {
		"Alle mie spalle uno scrivano ha già chiamato il nome successivo. La mia parte negli affari della città si è chiusa con una sola intinta di penna.",
		"Prima che mi voltassi, già facevano cenno al prossimo. La città archivia le commissioni come archivia tutto: in fretta, e senza guardarsi indietro.",
		"Il banco era già sgombro per il prossimo prima che i miei stivali se ne staccassero. Qui nessuno lascia in giro una cosa finita.",
	},
	["und.quest_complete.w26.aftermath.002"] = {
		"passa accanto a un Reietto che spazza lo stesso tratto di camminamento con una scopa consumata fino al manico, e che non alza gli occhi al suo passaggio.",
		"supera uno spazzino chino su una scopa ridotta quasi alla legatura; la scopa non perde il ritmo, e del lavoro appena consegnato nessuno si accorge.",
		"scavalca la punta di una scopa mentre uno spazzino Reietto lavora lì accanto, e non ottiene nemmeno una pausa nel gesto.",
	},
	["und.quest_complete.w26.aftermath.003"] = {
		"Nessuno mi ferma per chiedermi com'è andata. Mi accorgo di aver preparato comunque una risposta, modesta, e ora me la porto in giro senza sapere dove posarla.",
		"Avevo pronto un discorsetto, se qualcuno avesse chiesto. Non ha chiesto nessuno. Il discorso è ancora in tasca, accanto alla paga.",
	},
	["und.quest_complete.w26.aftermath.004"] = {
		"La città non se n'è accorta. Pazienza, me ne accorgo io per lei.",
		"Neanche una testa si è girata. Bene: gli applausi me li faccio da me, sottovoce.",
		"Nessuno ha alzato lo sguardo. Lo prendo come l'applauso del posto.",
	},
	["und.quest_complete.w26.aftermath.005"] = {
		"si fa da parte per un carretto di bottiglie vuote che sferraglia verso l'Apothecarium, poi riprende il cammino nel varco che lascia.",
		"lascia passare per primo un carretto di fiaschi vuoti che tintinnano, poi lo segue nello spazio libero alle sue spalle.",
	},
	["und.quest_complete.w26.aftermath.006"] = {
		"Il ferro battuto ad ali sopra l'arco mi guarda esattamente come prima. Non so cosa mi aspettassi: un occhiolino, forse.",
		"I doccioni di ferro sull'arco non hanno cambiato opinione su di me. Non ne avevano una neanche prima.",
	},
	["und.quest_complete.w26.aftermath.007"] = {
		"La cosa strana del finire sono le mani: restano pronte per un po', come se il lavoro potesse tornare a prenderle.",
		"Alle mani nessuno ha detto che è finita. Restano socchiuse per qualche passo, pronte per un lavoro che non c'è.",
		"Le dita continuano a chiudersi sul vuoto. Ci vuole un tratto intero di camminamento perché credano che il lavoro non c'è più.",
	},
	["und.quest_complete.w26.aftermath.008"] = {
		"si ferma sul bordo del camminamento e guarda giù, nel cuore profondo della città, dove piccole figure badano ai propri affari.",
		"si sporge da un parapetto di pietra e osserva l'anello di sotto, dove nessuno sa né si chiede che cosa sia stato appena sistemato quassù.",
	},
	["und.quest_complete.w26.aftermath.009"] = {
		"Una guardia sul ponte sposta la lancia sull'altra spalla mentre passo. È quanto di più simile a una fanfara riceverò, e non era nemmeno voluto.",
		"L'unico saluto mentre me ne andavo è stato una sentinella che passava la lancia da una mano all'altra. Ho deciso di contarlo.",
	},
	["und.quest_complete.w26.aftermath.010"] = {
		"Sistemato, e la pietra non ha fatto neanche uno scricchiolio. Pubblico difficile.",
		"Finito, e la città è andata avanti come se avessi starnutito. Gente dura.",
		"Lavoro finito, e i muri non hanno battuto ciglio. Sala difficile.",
	},
	["und.quest_complete.w26.aftermath.011"] = {
		"Dopo ogni lavoro c'è un istante, subito dopo, in cui non sono nessuno in particolare. Undercity è bravissima con quell'istante: lo fa durare.",
		"Tra un lavoro e l'altro sono solo un mantello in più sull'anello. Questa città lascia durare quel momento più di altre.",
	},
	["und.quest_complete.w26.aftermath.012"] = {
		"si guarda attorno in cerca di qualcuno a cui raccontarlo, ma trova solo un Reietto che ripara una lanterna, tutto preso da uno stoppino testardo.",
		"si guarda intorno come per dare la notizia, e incontra solo la schiena di un lampionaio alle prese con uno stoppino che non vuole prendere.",
	},
	["und.quest_complete.w26.aftermath.013"] = {
		"Nessuno mi guarderà due volte mentre me ne vado. Grigio fra il grigio, torno a confondermi nella città, e dopo un lavoro quella semplicità è come una coperta.",
		"Tra la mia gente, finire un incarico non vale né uno sguardo né una cerimonia. Torno nella città come una pagina dentro un libro.",
	},
	["und.quest_complete.w26.aftermath.014"] = {
		"si allontana attraversando un capannello di tauren fermi a una bancarella, che si aprono attorno a {g:lui|lei} senza interrompere il loro parlottare sommesso.",
		"si fa strada tra alcuni tauren davanti a una bancarella; si scostano senza smettere di parlare, piano, con quelle voci profonde.",
	},
	["und.quest_complete.w26.aftermath.015"] = {
		"L'anello curva davanti e dietro, così il banco da cui vengo sparisce quasi subito. Comodo: venti passi e il lavoro è fuori vista.",
		"Le curve di Undercity nascondono tutto dopo pochi passi, anche il posto dove mi hanno appena pagato. Lasciar andare diventa facile.",
	},
	["und.quest_complete.w26.aftermath.016"] = {
		"sente alle spalle un grosso libro che si chiude di colpo e non si volta: qualunque cosa vi sia scritta, non ha più bisogno di {g:lui|lei}.",
		"coglie dietro di sé il tonfo di un tomo che si chiude, e continua a camminare.",
	},
	["und.quest_complete.w26.aftermath.017"] = {
		"Qualcuno vuole sapere com'è andata? No? Risposta giusta, a dirla tutta.",
		"Potrei raccontarla. A giudicare dalle facce, lascio perdere.",
		"Ci sarebbe una bella storia, se qualcuno chiedesse. Non chiederà nessuno. Giusto così.",
	},
	["und.quest_complete.w26.aftermath.018"] = {
		"Dopo un lavoro mi aspetto quasi che la città sembri più leggera. Pesa esattamente come prima, e chissà perché mi rassicura.",
		"Penso sempre che le volte sembreranno diverse, a lavoro finito. Non lo sono mai: la stessa umidità, la stessa pietra, la stessa vaga amarezza che arriva dall'Apothecarium.",
	},
	["und.quest_complete.w26.aftermath.019"] = {
		"rallenta accanto a un Reietto che rattoppa uno stendardo strappato, teso su un telaio, e guarda l'ago entrare e uscire qualche volta prima di riprendere il cammino.",
		"sosta un attimo presso uno stendardo che qualcuno rammenda su un telaio di legno, segue l'ago con lo sguardo distratto, poi riparte.",
	},
	["und.quest_complete.w26.aftermath.020"] = {
		"Mi sono appena passate accanto tre persone con la faccia che dovevo avere io all'andata: qualcosa da consegnare, e nient'altro al mondo. Mi fanno quasi pena.",
		"Chi va nella direzione opposta ha un incarico nella piega delle spalle. Il mio l'ho deposto. Chissà se si vede.",
	},
	["und.quest_complete.w26.aftermath.021"] = {
		"arriva a un bivio del camminamento e ci resta più a lungo di quanto la scelta meriti, senza più niente di urgente da decidere.",
		"indugia dove due passaggi si dividono e guarda dall'uno all'altro, per una volta senza fretta di scegliere.",
		"arriva dove si incontrano tre passaggi e sceglie quello di mezzo, per nessun motivo migliore del fatto che sta in mezzo.",
	},
	["und.quest_complete.w26.aftermath.022"] = {
		"Esco dalla città di un alleato con la paga di un alleato. Thrall voleva che l'Orda si fidasse di questa gente; forse la fiducia, vista da terra, è solo questo: un piccolo lavoro fatto, senza clamore.",
		"I dubbi di Thrall su questa città non sono un segreto. Ogni lavoro come questo è un piccolo argomento contrario, fatto senza dire una parola.",
	},
	["und.quest_complete.w26.aftermath.023"] = {
		"Se inciampassi e cadessi lungo disteso adesso, la città mi aggirerebbe con la stessa cortese indifferenza. È stranamente confortante, contare così poco.",
		"Nessuno qui si accorgerebbe se non mi muovessi da questo punto finché le lampade non si consumano. C'è una specie di libertà, in questo.",
	},
	["und.quest_complete.w26.aftermath.024"] = {
		"si allontana passando accanto a due Deathguard che giocano a dadi su una cassa rovesciata, e che non alzano mai gli occhi dal gioco.",
		"supera due guardie fuori servizio chine su una partita a dadi sopra una cassa; una impreca piano per un tiro, e nessuna delle due alza lo sguardo.",
	},
	["und.quest_complete.w26.aftermath.025"] = {
		"Trovo l'uscita da me. Quaggiù lo faccio sempre.",
		"Niente scorta, grazie. L'uscita la conosco, più o meno.",
		"Non alzatevi. La rampa la trovo da me.",
	},
	["und.quest_complete.w26.ledgerline.001"] = {
		"firma dove batte un dito ossuto, poi ancora dove batte una seconda volta, poi mette le iniziali in un terzo punto che nessuno spiega.",
		"mette il nome sulla riga indicata e un secondo segno accanto, e si sente dire che la terza copia la compilerà qualcun altro più tardi.",
	},
	["und.quest_complete.w26.ledgerline.002"] = {
		"Firmo, faccio un segno, o basta un cenno? Ogni scrivania quaggiù ha la sua regola.",
		"Firmo qui, o lì? In questa città ho imparato a non tirare a indovinare.",
	},
	["und.quest_complete.w26.ledgerline.003"] = {
		"Il registro era così vecchio che le prime pagine erano di una mano viva: lettere più tonde, un inchiostro più bruno. Poi un vuoto. Poi la nuova scrittura fitta, che riprende il conto.",
		"Ho intravisto l'inizio del libro mentre lo aprivano: una grafia ordinata e attenta per una pagina o due, poi fogli bianchi, poi questa mano più aguzza che riprende la conta dove l'altra si era fermata.",
	},
	["und.quest_complete.w26.ledgerline.004"] = {
		"guarda la riga fresca spolverata di sabbia fine da un corno, la sabbia rimessa nel corno e il registro chiuso con un colpo leggero.",
		"aspetta che l'inchiostro della nuova riga venga asciugato con un pizzico di polvere e che il libro venga girato verso di {g:lui|lei}, un istante, a cosa fatta.",
		"vede la sua riga nel libro tamponata con un quadrato di feltro che serve solo a quello, premuto una volta, sollevato e rimesso nella sua scatolina.",
	},
	["und.quest_complete.w26.ledgerline.005"] = {
		"Nel loro libro il mio nome è scritto sbagliato. Ho deciso di tacere. Se qualcosa va storto, se la prenderanno con la versione sbagliata di me.",
		"Hanno scritto il mio nome con una lettera fuori posto. L'ho lasciato così. Il merito, e i guai, se li prenda un me leggermente diverso.",
	},
	["und.quest_complete.w26.ledgerline.006"] = {
		"Scrivilo semplice. Niente svolazzi: non lo rileggerò.",
		"Scrivilo breve. Fatto, pagato, chiuso. Non serve altro.",
	},
	["und.quest_complete.w26.ledgerline.007"] = {
		"guarda un ufficiale della Deathguard premere un sigillo nella ceralacca calda in fondo alla pagina, tenerlo giù per un lento conto fino a cinque e sollevarlo pulito.",
		"si raddrizza un poco senza volerlo mentre un ufficiale della Deathguard sigilla il verbale, il timbro premuto a lungo, con calma.",
	},
	["und.quest_complete.w26.ledgerline.008"] = {
		"Ogni riga di quella pagina era una commissione finita. Ho provato a contarle a rovescio mentre aspettavo, e ho rinunciato. Questa città va avanti grazie a gente come me.",
		"Vista capovolta dalla mia parte della scrivania, la pagina era una colonna di commissioni chiuse, ognuna con un nome e una spunta. La mia è finita in fondo. Sembrava piccolissima, e in perfetto ordine.",
	},
	["und.quest_complete.w26.ledgerline.009"] = {
		"È una spunta o una croce? Da qui non capisco se ho superato l'esame.",
		"Una spunta, spero. Di croci ne ho viste abbastanza per una vita intera.",
	},
	["und.quest_complete.w26.ledgerline.010"] = {
		"resta in attesa mentre un mago trascrive i particolari del lavoro in un libretto col lucchetto, lo chiude e mette in tasche diverse la chiave e il libro.",
		"vede il verbale scritto due volte, una in inchiostro comune e una in una grafia che si muove appena mentre asciuga, da un mago che non spiega né l'una né l'altra.",
	},
	["und.quest_complete.w26.ledgerline.011"] = {
		"Prima della ricompensa volevano un resoconto di tutto, in ordine. L'ho dato asciutto. Quaggiù l'asciuttezza è una cortesia.",
		"Ho dovuto raccontare tutto dall'inizio, piano, mentre una penna mi teneva dietro. Nessuna domanda. Solo la penna, che non perdeva una parola.",
	},
	["und.quest_complete.w26.ledgerline.012"] = {
		"Niente ricevuta? Allora mi fido della tua memoria. Dicono che quaggiù sia lunga.",
		"Solo la tua parola, niente carta? Va bene. Si dice che i morti non dimentichino niente.",
	},
	["und.quest_complete.w26.ledgerline.013"] = {
		"guarda un mercante incidere una tacca in un bastone di conto, spaccarlo per il lungo e tenerne metà, porgendo l'altra con un piccolo inchino asciutto.",
		"riceve, con la ricompensa, metà di un bastone di conto spaccato in due, le tacche identiche a quelle della metà che resta al mercante.",
	},
	["und.quest_complete.w26.ledgerline.014"] = {
		"La penna con cui mi hanno fatto firmare era una piuma di corvo ridotta a un mozzicone. Qui tutto si usa finché non resta più niente da usare.",
		"Ho firmato con una penna consumata al punto che le nocche finivano nell'inchiostro. In questa città non si butta niente finché scrive.",
	},
	["und.quest_complete.w26.ledgerline.015"] = {
		"guarda la consegna ricevere un'etichetta, un numero e una riga nel registro prima che il suo nome compaia da qualche parte.",
		"nota che la consegna entra nel libro per prima, con cura, e {g:lui|lei} viene dopo, in lettere più piccole.",
	},
	["und.quest_complete.w26.ledgerline.016"] = {
		"Segnalo come fatto. Non come tentato. Fatto.",
		"Scrivi «finito», non «provato». C'è differenza, e la voglio sulla pagina.",
	},
	["und.quest_complete.w26.ledgerline.017"] = {
		"Il mio nome è finito nel registro accanto al compito, con lo stesso inchiostro di tutti. Non «servo di», non «schiavo». Solo un nome, e un lavoro portato a termine. A volte la libertà ha questa faccia.",
		"In questo libro sono scritto come qualcuno che ha fatto un lavoro, non come una cosa che è stata usata. Dopo il Re dei Lich, quella riga l'ho letta due volte.",
	},
	["und.quest_complete.w26.ledgerline.018"] = {
		"sbava la firma con una manica e si vede porgere, senza una parola, una pagina nuova da firmare da capo.",
		"macchia per sbaglio il proprio nome e guarda chi paga strappare l'intera pagina, piegarla in quattro e riporla in un cassetto pur di non sprecarla.",
	},
	["und.quest_complete.w26.ledgerline.019"] = {
		"La scrivania ha un solco consumato dove mille ricompense sono state spinte dall'altra parte. La mia l'ha seguito come l'acqua.",
		"Al centro di quel tavolo c'è una pista liscia, lucidata da tutto ciò che vi è stato fatto scivolare. La mia paga è arrivata per la stessa strada consumata.",
	},
	["und.quest_complete.w26.ledgerline.020"] = {
		"Me lo rileggi? Vorrei sapere per cosa mi ricorderanno.",
		"Prima di chiudere il libro: cosa hai scritto? Accontentami.",
	},
	["und.quest_complete.w26.ledgerline.021"] = {
		"vede un inviato troll tracciare un segno in un suo registrino con una cura esagerata, la lingua tra le zanne, e poi mostrarlo come fosse un dipinto.",
		"trova un troll che firma con un lungo segno svolazzante e sorride allo scrivano reietto che lo fissa accigliato.",
	},
	["und.quest_complete.w26.ledgerline.022"] = {
		"L'inchiostro che tengono per le firme sa di ferro e di qualcosa di più pungente. Ho firmato in fretta senza annusare il pennino.",
		"Il loro inchiostro è liquido, color ruggine, e pizzica il naso. Ho scritto il mio nome senza chiedere di cosa sia fatto. Un'abitudine saggia, in questa città.",
	},
	["und.quest_complete.w26.ledgerline.023"] = {
		"Iniziali o nome intero? Nome intero, allora. L'inchiostro me lo sono guadagnato.",
		"Il nome completo, se non ti dispiace. Lo voglio agli atti da qualche parte di solido.",
		"Tutto, lettera per lettera. Un lavoro così merita la firma intera.",
	},
	["und.quest_complete.w26.ledgerline.024"] = {
		"Ho cercato di leggere la colonna accanto alla mia voce. «Esito», diceva, e poi una parola in cifra. Non saprò mai cosa ho ottenuto, ufficialmente.",
		"Accanto al mio nome, nel libro, c'è una colonna per le note. Ci hanno scritto qualcosa. Poco. Al rovescio non riuscivo a leggerlo, e chiedere non era il caso.",
		"In quel registro c'è una colonna per le osservazioni. Nella mia c'è una parola sola, e ci penserò per un bel pezzo.",
	},
	["und.quest_complete.w26.ledgerline.025"] = {
		"Hanno inclinato la lampada perché la luce cadesse dalla mia parte mentre firmavo, e poi l'hanno riportata dalla loro. Quaggiù si consegna anche la luce.",
		"La lampada è stata girata verso di me per la firma e di nuovo via per la conta. Un gesto piccolo, ripetuto ogni volta, immagino.",
		"La luce, come tutto qui, si presta per la durata dell'affare. La lampada è tornata dalla loro parte appena ho posato la penna.",
	},
	["und.quest_complete.w26.ledgerline.026"] = {
		"Mi hanno chiesto il segno due volte: una per la ricompensa, una per confermare di aver ricevuto la ricompensa. A Undercity si firma anche per la firma.",
		"Due firme: una per dire che mi hanno pagato, una per dire che confermo il pagamento. I morti sono scrupolosi. Con questo registro non litigherà mai nessuno.",
	},
	["und.quest_complete.w26.ledgerline.027"] = {
		"Lo scrivano mi ha riletto la voce perché la confermassi: il mio nome, il compito in tre parole, e «concluso». Tre parole: più o meno quanto vorrei se ne dicesse.",
		"«Concluso», ha letto lo scrivano, e ha alzato gli occhi per il mio assenso. Ho assentito. È una bella parola: non si vanta.",
	},
	["und.quest_complete.w26.nod.001"] = {
		"trova la ricompensa in equilibrio sul flettente di un arco senza corda, tenuto in orizzontale e immobile finché non la prende.",
		"prende il pagamento dalla punta dell'arco di una ranger oscura, offerto di piatto sul tavolo come un filo girato con cura di lato.",
	},
	["und.quest_complete.w26.nod.002"] = {
		"Lo speziale mi ha ringraziato senza alzare gli occhi dal fornello. Credo. Forse parlava col fornello.",
		"«Bene», ha detto lo speziale, alla fiaschetta. Ho deciso che un po' era rivolto a me.",
	},
	["und.quest_complete.w26.nod.003"] = {
		"Non serve alzarsi. La fine di questa chiacchierata la raggiungo da me.",
		"Niente cerimonie. So dove finisce il discorso.",
	},
	["und.quest_complete.w26.nod.004"] = {
		"riceve il saluto di un ufficiale della Deathguard, secco, preciso e con un lieve scricchiolio al gomito, e risponde con qualcosa di più sciolto.",
		"ottiene un saluto, guanto alla fronte, con uno scricchiolio di cuoio vecchio; il gesto con cui risponde arriva con mezzo tempo di ritardo.",
	},
	["und.quest_complete.w26.nod.005"] = {
		"Il ringraziamento del mercante è arrivato con un elenco di altre cose che avrei potuto comprare, già che c'ero. La gratitudine all'uso di Undercity: con catalogo.",
		"«Grazie», ha detto il mercante, e senza pausa: ecco cos'altro c'è in vendita. Ne apprezzo l'economia.",
	},
	["und.quest_complete.w26.nod.006"] = {
		"si sente ringraziare da un mago che chiaramente si è scritto le parole in anticipo e le legge da un cartoncino, poi lo mette via per il prossimo.",
		"ascolta un breve grazie letto da un cartoncino da un mago, che lo ripone in una pila di cartoncini identici.",
	},
	["und.quest_complete.w26.nod.007"] = {
		"Alla fine chi mi pagava ha detto il mio nome. Solo quello, come per verificare che fosse giusto. È la cosa più vicina al calore che ho trovato quaggiù, ed è bastata.",
		"Mi hanno ringraziato chiamandomi per nome. Non «tu», non «corriere». Una piccolezza. È arrivata.",
	},
	["und.quest_complete.w26.nod.008"] = {
		"Puoi dire «ben fatto». Non va a male. Quaggiù non va a male niente.",
		"«Ben fatto» sono solo due parole. Non dirò a nessuno che le hai spese.",
	},
	["und.quest_complete.w26.nod.009"] = {
		"si prende una pacca sulla spalla da un inviato orco, che subito si guarda intorno per vedere se i Reietti vicini l'hanno trovata volgare.",
		"si prende una manata sul braccio da un orco che poi lancia un'occhiata agli scrivani silenziosi lungo il camminamento e incrocia le braccia, come per riprendersela.",
	},
	["und.quest_complete.w26.nod.010"] = {
		"Con una mano continuavano a smistare fiale, con l'altra mi pagavano. Due lavori insieme, e il mio era il meno interessante.",
		"Metà dell'attenzione per me, metà per il vassoio di fiale che non hanno mai smesso di ordinare. Mi hanno ringraziato persone più indaffarate. Non molte.",
	},
	["und.quest_complete.w26.nod.011"] = {
		"I miei rispetti a chiunque stia sopra di te.",
		"Porta i miei saluti più in alto. So che la catena non finisce a questa scrivania.",
	},
	["und.quest_complete.w26.nod.012"] = {
		"riceve il ringraziamento di un tauren in un brontolio basso che alle volte sembra piacere, e che gira la curva più lontano di quanto arrivino mai le voci della città.",
		"ascolta il ringraziamento di un inviato tauren, a voce piena e gentile; qualche testa incappucciata si volta a sentire tanto calore.",
	},
	["und.quest_complete.w26.nod.013"] = {
		"Due dita sollevate dalla scrivania: ringraziamento e congedo insieme. Ormai lo leggo anche da un capo all'altro della sala.",
		"Un breve alzare di due dita, e gli occhi di nuovo sulle carte. Grazie e arrivederci in un solo gesto. Gente efficiente.",
		"Due dita, alzate e riabbassate. In certe città sarebbe scortese. Qui è un intero discorso di ringraziamento, e ho smesso di volerne uno più lungo.",
	},
	["und.quest_complete.w26.nod.014"] = {
		"Se il prossimo è pulito come questo, torno.",
		"Tienimi da parte il prossimo. Mi piace come mandi avanti questa scrivania.",
	},
	["und.quest_complete.w26.nod.015"] = {
		"riceve i ringraziamenti di uno stregone mentre un piccolo imp sulla scrivania conta la ricompensa ad alta voce, sbagliando, e nessuno gli bada.",
		"prende la ricompensa dalla scrivania di uno stregone, dove un piccolo imp borbotta il totale, lo sbaglia, e viene spinto giù dal bordo con un colpetto.",
	},
	["und.quest_complete.w26.nod.016"] = {
		"Per un attimo chi mi pagava mi ha guardato come si guarda da una finestra una strada dove si è abitato. Poi è passato, ed è uscita la ricompensa.",
		"Mentre aspettavo, su quel viso immobile è passato qualcosa, uno sguardo rivolto oltre me, a qualche anno da vivo. È durato un istante. Poi gli affari.",
	},
	["und.quest_complete.w26.nod.017"] = {
		"Lok'tar, amico. La vostra città è troppo silenziosa per me, ma la vostra parola vale.",
		"Buon lavoro, paga onesta. Di' alla tua regina che l'Orda se n'è accorta.",
	},
	["und.quest_complete.w26.nod.018"] = {
		"sopporta uno sguardo da sopra un paio di occhiali che non possono più servire a nulla, poi un ringraziamento, poi un altro sguardo.",
		"subisce lo sguardo di spesse lenti, un ringraziamento, e daccapo lo sguardo, come per controllare che il grazie sia andato alla persona giusta.",
	},
	["und.quest_complete.w26.nod.019"] = {
		"Lo sportello dei Reietti mi ha pagato come membro dell'Orda, con una voce che lo faceva sembrare una clausola di contratto. Lo è. L'ho firmato anch'io.",
		"«A nome dell'Orda», ha detto lo scrivano, piatto come un sigillo sulla cera. Alleati per trattato, non per affetto. Mi sta bene: i trattati durano di più.",
	},
	["und.quest_complete.w26.nod.020"] = {
		"Niente discorsi. Mi piaci già.",
		"Breve e chiuso. Faresti carriera in qualunque esercito.",
	},
	["und.quest_complete.w26.nod.021"] = {
		"guarda chi paga esitare, alzarsi a metà come per porgere la mano, ripensarci, e limitarsi a un cenno del capo.",
		"vede chi paga allungarsi sul tavolo, fermarsi, e trasformare il gesto in un cenno, un po' rigido, un po' gentile.",
	},
	["und.quest_complete.w26.nod.022"] = {
		"Il ringraziamento è arrivato a nome della Royal Apothecary Society, tutta quanta, per esteso. Non mi aveva mai ringraziato un'istituzione. È stato come ricevere un timbro.",
		"Il grazie è arrivato a nome della Society, non dello speziale in persona. Molto formale. Mi aspettavo quasi un sigillo sulla fronte.",
	},
	["und.quest_complete.w26.nod.023"] = {
		"Per la Dama Oscura. Fa' sapere più in alto che è stato qualcuno dei suoi.",
		"Segnalo come nostro. La città deve sapere che i suoi morti fanno ancora la loro parte.",
	},
	["und.quest_complete.w26.nod.024"] = {
		"I Reietti pagano come parlano: non più del necessario. Tra i Darkspear un lavoro così vale una bevuta e una canzone. Qui è valso un cenno. Contano tutti e due, mon.",
		"I Darkspear ci avrebbero bevuto sopra. I morti ci fanno un cenno. Mi prendo il cenno; la bevuta me la trovo da me.",
	},
	["und.quest_complete.w26.nod.025"] = {
		"si china per cogliere un ringraziamento detto con una voce consumata fino a un raschio secco, e lo coglie.",
		"deve chiedere che il ringraziamento venga ripetuto, tanto era roco; chi paga lo ripete, parola per parola, senza alzare la voce.",
	},
	["und.quest_complete.w26.nod.026"] = {
		"L'ufficiale ha fatto una sola domanda, quella giusta, e ha annotato la risposta senza commenti. Tanti capitani vivi avrebbero ascoltato meno.",
		"Una domanda dalla Deathguard, secca e precisa. Una risposta da parte mia. Poi la ricompensa. Mi piacciono gli ufficiali che non fanno perdere tempo a nessuno.",
		"Nessuna lode dall'ufficiale, solo una domanda da cui si capiva che il lavoro era stato compreso fino all'ultimo dettaglio. È quella, la lode.",
	},
	["und.quest_complete.w26.nod.027"] = {
		"guarda un quartiermastro spuntare la ricompensa da un elenco di scorte, aggrottare la fronte per un ammanco altrove sulla pagina e consegnarla ancora accigliato, ma non con {g:lui|lei}.",
		"ottiene la ricompensa da un quartiermastro impegnato a discutere di corde mancanti con qualcuno fuori vista; arriva a metà frase.",
		"prende la ricompensa da un quartiermastro che interrompe la conta delle scorte per porgerla e la riprende dal numero giusto senza guardare.",
	},
	["und.quest_complete.w26.nod.028"] = {
		"Chi mi pagava mi ha ringraziato come si ringrazia chi ha chiuso una finestra: sinceramente, in breve, già col pensiero alla prossima corrente d'aria.",
		"Il loro grazie era vero. Piccolo e preciso, come la chiave giusta.",
		"Ho imparato a sentire il grazie dentro le parole d'ufficio. «Ricevuto» vuol dire grazie. «Ricevuto bene» vuol dire parecchio di più.",
	},
	["und.quest_complete.w26.nod.029"] = {
		"Il tuo silenzio ha classe. Lo dico come complimento.",
		"Nemmeno una parola sprecata. Avrei da imparare.",
		"Che brevità. Non cambiarla per me.",
	},
	["und.quest_complete.w26.nod.030"] = {
		"Mentre contavano la ricompensa qualcuno mi ha spinto davanti uno sgabello. Nessun altro a quella scrivania ne avrebbe mai avuto bisogno. Mi sono {g:seduto|seduta}, e l'ho preso per la gentilezza che era.",
		"Chi pagava mi ha offerto una sedia, che a nessun morto servirebbe. Qualcuno qui si ricorda che i vivi si stancano. Mi sono {g:seduto|seduta}, per educazione.",
	},
	["und.quest_complete.w26.onward.001"] = {
		"Prima la banca, per mettere tutto al sicuro. Poi la casa d'aste, a guardare cose che non posso permettermi. È la mia idea di premio.",
		"Banca, poi un giro lento davanti alle bacheche delle aste, poi dove vogliono i piedi. È quanto di più simile a una festa offra questa città.",
	},
	["und.quest_complete.w26.onward.002"] = {
		"si avvia verso la banca a passo svelto e deciso, che al secondo ponte è già diventato un andare a zonzo.",
		"punta verso l'anello esterno col proposito di andare dritto in banca, e dopo una dozzina di passi si lascia distrarre dal banco di un calzolaio.",
	},
	["und.quest_complete.w26.onward.003"] = {
		"Potrei prendere un altro lavoro. Potrei anche sedermi su quella panca a guardare il muro. Il muro sta vincendo.",
		"Su qualche scrivania qui vicino c'è di sicuro altro lavoro. C'è anche una panca, vuota, proprio lì. So già cosa scelgo.",
		"Qualcuno, in qualche punto di questi anelli, ha un altro incarico col mio nome sopra. Può aspettare mentre ammiro questo pilastro.",
	},
	["und.quest_complete.w26.onward.004"] = {
		"La locanda. Poi tutto il resto.",
		"Prima un posto alla locanda. Il resto del mondo può fare la fila.",
		"Prima la locanda. Pensare, dopo.",
	},
	["und.quest_complete.w26.onward.005"] = {
		"si siede su un gradino di pietra al bordo del camminamento e allunga le gambe, senza intralciare nessuno e senza fretta.",
		"si cala su una sporgenza accanto a un pilastro e fa ruotare una caviglia rigida, poi l'altra.",
		"trova un gradino fuori dal viavai e si siede, i gomiti sulle ginocchia, lasciando scorrere la città all'altezza degli occhi.",
	},
	["und.quest_complete.w26.onward.006"] = {
		"I miei piedi hanno parecchio da dire su queste rampe. Mi siedo e li lascio parlare.",
		"Le ginocchia vorrebbero scambiare due parole su tutto questo salire. Le ascolto, appena trovo una panca.",
	},
	["und.quest_complete.w26.onward.007"] = {
		"Vicino alla banca c'è una cassetta della posta. Potrei scrivere a qualcuno. Oppure no, e godermi il fatto di non dover rendere conto a nessuno.",
		"Potrei spedire una lettera dalla cassetta vicino alla banca. O potrei solo restarle accanto, e godermi il non dover fare rapporto a nessuno.",
	},
	["und.quest_complete.w26.onward.008"] = {
		"Il prossimo lavoro può aspettare. I miei stivali no.",
		"Qualunque cosa venga dopo, aspetta che io trovi una sedia.",
		"Altro lavoro? Dopo. I piedi hanno presentato reclamo.",
	},
	["und.quest_complete.w26.onward.009"] = {
		"va alla deriva verso la casa d'aste e si ferma in fondo al piccolo capannello, solo a guardare, la paga ancora intatta.",
		"si unisce ai perdigiorno al margine della sala delle aste, mani giunte dietro la schiena, a godersi i prezzi da distanza di sicurezza.",
	},
	["und.quest_complete.w26.onward.010"] = {
		"Su questo anello c'è un istruttore che sarebbe felice delle mie monete. Altrove c'è un angolo tranquillo. L'angolo non mi ha mai chiesto di esercitarmi.",
		"Dovrei passare da un istruttore, già che sono in città. Dovrei fare un sacco di cose. L'angolo tranquillo accanto a quel pilastro è più vicino di tutte.",
	},
	["und.quest_complete.w26.onward.011"] = {
		"Il guaio di essere pagati è che poi tocca decidere per cosa. Preferivo quando decideva il lavoro.",
		"Un lavoro dice alle mani cosa fare. La paga no: se ne sta lì, ad aspettare che io abbia un'idea.",
	},
	["und.quest_complete.w26.onward.012"] = {
		"Qual è l'angolo più tranquillo di questa città? Lo chiedo per i miei piedi.",
		"Qualcuno conosce un angolo quaggiù dove nessuno ha bisogno di niente? Pagherei. Poco.",
		"C'è una sporgenza, quaggiù, che non sia il posto di guardia di qualcuno? La prendo io.",
	},
	["und.quest_complete.w26.onward.013"] = {
		"si massaggia la nuca con una mano e fa ruotare le spalle finché qualcosa non cede.",
		"scioglie un nodo in una spalla premendo col palmo, gli occhi socchiusi.",
		"allunga le braccia sopra la testa finché le giunture protestano, poi le lascia ricadere con un grugnito soddisfatto.",
	},
	["und.quest_complete.w26.onward.014"] = {
		"Stanchezza, ma di quella buona: quella che accompagna una cosa finita, non una in attesa.",
		"La fatica dopo un lavoro è tutt'altra bestia rispetto a quella durante. Questa mi permette di sedermi.",
	},
	["und.quest_complete.w26.onward.015"] = {
		"La locanda ha un fuoco, più o meno, e una sedia che non traballa se ti siedi sulla sinistra. Vado lì.",
		"Conosco una sedia della locanda che traballa solo se ti appoggi a destra. Vado ad appoggiarmi a sinistra, e a lungo.",
	},
	["und.quest_complete.w26.onward.016"] = {
		"tira fuori di tasca un pezzo di carta, cancella qualcosa con l'unghia del pollice e guarda quel che resta con una smorfia leggera.",
		"estrae una lista sgualcita, depenna una riga con l'unghia e aggrotta la fronte davanti a quelle che restano sotto.",
		"spiega un biglietto spiegazzato, lo legge due volte e lo ripone, decidendo che qualunque cosa dica può aspettare.",
	},
	["und.quest_complete.w26.onward.017"] = {
		"Il prossimo incarico della mia lista mi aspetta di sicuro da qualche altra parte. Gli lascerò il tempo di sentire la mia mancanza.",
		"Quel che viene dopo può imparare la pazienza dai Reietti. Io non ho fretta di incontrarlo.",
	},
	["und.quest_complete.w26.onward.018"] = {
		"Troppi archi bassi per delle corna come le mie. Cercherò un posto dal soffitto alto e ci resterò un po', solo per raddrizzarmi.",
		"Ogni arco quaggiù è stato costruito per qualcuno più basso. Anche il collo ha pagato questo lavoro; ora cerco una sala alta dove stare finalmente dritto.",
	},
	["und.quest_complete.w26.onward.019"] = {
		"si dirige verso la locanda, si ferma a metà, pensa alla casa d'aste, e alla fine non va da nessuna parte: sceglie un tratto di muro tranquillo a cui appoggiarsi.",
		"esita tra la banca e la locanda tanto a lungo che due passanti devono cambiare strada.",
	},
	["und.quest_complete.w26.onward.020"] = {
		"Ora rammendo quel che c'è da rammendare: una cinghia, una fibbia, una cucitura sfilacciata. Piccoli lavori per le mie mani, per una volta.",
		"Una cinghia sfilacciata, una fibbia allentata: adesso tocca alle mie piccole riparazioni. Nessuno le paga, e nessuno mi mette fretta.",
	},
	["und.quest_complete.w26.onward.021"] = {
		"E questa è fatta. Ora qualcuno mi indichi qualcosa che non sia un lavoro.",
		"C'è qualcosa da fare in questa città che non sia lavorare? Lo chiedo sul serio.",
		"Finito. Allora, cosa si fa qui per divertirsi? No, non rispondere.",
	},
	["und.quest_complete.w26.onward.022"] = {
		"Farò un giro completo dell'anello senza motivo. Non per consegnare, non per cercare qualcuno. Solo per vedere la città senza un incarico davanti agli occhi.",
		"Un giro dell'anello senza niente da cercare e niente da portare. Non ho mai visto questa città così. Voglio sapere com'è.",
	},
	["und.quest_complete.w26.onward.023"] = {
		"si siede su una panca tra altri Reietti a riposo e resta come loro: perfettamente immobile, una figura di pietra paziente.",
		"prende posto tra i morti che riposano lungo l'anello e diventa immobile quanto loro, senza il minimo sforzo.",
	},
	["und.quest_complete.w26.onward.024"] = {
		"Vicino alla locanda c'è un braciere che scalda davvero un poco. Qualche minuto con le mani sopra la fiamma, e me lo sono meritato tutto.",
		"Le dita mi si sono irrigidite col gelo umido di queste volte. Prossima tappa: il braciere più vicino, e non lo divido con nessuno.",
	},
	["und.quest_complete.w26.onward.025"] = {
		"rallenta per leggere a una a una le insegne dipinte sopra le botteghe, come si fa solo quando non si deve andare da nessuna parte.",
		"indugia a ogni porta lungo l'anello, leggendo le insegne, con un ozio che il lavoro non permetteva.",
	},
	["und.quest_complete.w26.onward.026"] = {
		"Gli ascensori sono lì, e lassù c'è il mondo intero. Prima resto qui ancora un momento.",
		"In cima a quegli ascensori c'è altro lavoro, altra strada, altro di tutto. Quaggiù, per un momento, ci siamo solo io e un muro.",
	},
	["und.quest_complete.w26.onward.027"] = {
		"strizza gli occhi lungo la curva del camminamento verso la lanterna della locanda, misurando la distanza contro il dolore alle gambe.",
		"guarda la lunga curva fino alla locanda, poi quella più breve fino a una panca, e lascia decidere alle gambe.",
	},
	["und.quest_complete.w26.paid.001"] = {
		"Esattamente quanto pattuito. Di qualcosa in più avrei sospettato.",
		"È la cifra che avevamo detto. Bene. La generosità, quaggiù, mi preoccuperebbe.",
	},
	["und.quest_complete.w26.paid.002"] = {
		"Ho controllato la ricompensa prima di lasciare il banco. Non per sfiducia: chi pagava mi guardava controllare, e sembrava approvare.",
		"Ho esaminato il pagamento lì, davanti a loro. Hanno annuito, come se contare fosse la cosa educata e intascare senza guardare quella scortese.",
	},
	["und.quest_complete.w26.paid.003"] = {
		"Ah. La paga nella valuta locale: monete e silenzio.",
		"Monete e nemmeno una parola in più. La tariffa solita, insomma.",
	},
	["und.quest_complete.w26.paid.004"] = {
		"si vede offrire la ricompensa e, quando esita, chi paga la avvicina di un dito, non di più.",
		"indugia un attimo di troppo sulla ricompensa, e quella viene spinta un poco più vicino, con pazienza, dall'angolo di un registro.",
	},
	["und.quest_complete.w26.paid.005"] = {
		"Ho detto «grazie» per abitudine, e nel silenzio ha suonato storto, troppo squillante, come un cucchiaio caduto. Lo ridirei uguale, però.",
		"Il mio grazie è uscito più forte di quanto volessi. Quaggiù succede a ogni voce non abituata alle volte. Hanno finto di non accorgersene, ed è stato gentile.",
	},
	["und.quest_complete.w26.paid.006"] = {
		"Saldato per intero. Ricordiamocelo tutti e due così.",
		"Chiuso, e chiuso onestamente. Lo dirò a chiunque me lo chieda.",
	},
	["und.quest_complete.w26.paid.007"] = {
		"riceve la ricompensa legata con una striscia di vecchio stendardo, e al nodo si vede ancora un lembo sbiadito di qualche colore di Lordaeron.",
		"rigira una volta tra le mani un fagotto avvolto in un ritaglio di vecchio gagliardetto, i colori sbiaditi oltre ogni nome, prima di accettarlo.",
	},
	["und.quest_complete.w26.paid.008"] = {
		"Ho preso la ricompensa con dita che non ne sentono più il peso. Così l'ho contata a vista. Le abitudini cambiano quando cambia il corpo.",
		"Le mie dita non mi dicono più quanto pesa una borsa. Ho stimato a occhio e mi sono {g:fidato|fidata} di chi pagava. Stiamo tutti imparando nuovi modi di contare.",
	},
	["und.quest_complete.w26.paid.009"] = {
		"Generoso. Per quaggiù. Altrove lo chiamerei modesto, ma altrove non paga nessuno.",
		"Una somma onesta. Non grandiosa. Il grandioso, sotto questa luce, stonerebbe.",
	},
	["und.quest_complete.w26.paid.010"] = {
		"ritira la ricompensa attraverso una fessura stretta in una grata di ferro, appena abbastanza larga, dietro la quale si vedono solo gli occhi dello scrivano.",
		"riscuote da uno sportello in una finestra a sbarre: la ricompensa esce su una paletta di legno e lo sportello si richiude con uno scatto.",
	},
	["und.quest_complete.w26.paid.011"] = {
		"Ho chiesto a cosa sarebbe servito. Chi pagava ha continuato a porgermi la ricompensa finché non l'ho presa: risposta sufficiente.",
		"Una domanda me la sono concessa. In risposta, la ricompensa, allungata un po' di più. Ho incassato l'allusione insieme alla paga.",
	},
	["und.quest_complete.w26.paid.012"] = {
		"Dammela pure. Le braccia sono stanche, ma non fino a quel punto.",
		"Passala qua. Piano, se puoi: per un po' ho già sollevato abbastanza.",
	},
	["und.quest_complete.w26.paid.013"] = {
		"deve sollevare la ricompensa verso la lampada e ammettere ad alta voce che è integra, prima che chi paga lasci chiudere la faccenda.",
		"deve dichiarare, parola per parola, che la ricompensa è intera e come promesso; solo allora il libro si chiude.",
	},
	["und.quest_complete.w26.paid.014"] = {
		"La ricompensa è utile. Continuo ad aspettare la fregatura. In questa città la fregatura, di solito, è che non c'è, e già questo inquieta.",
		"Paga onesta, nessun laccio. I lacci li ho cercati due volte. È difficile fidarsi di Undercity quando si comporta bene.",
	},
	["und.quest_complete.w26.paid.015"] = {
		"Affari dell'Orda, sbrigati all'uso dell'Orda. Grazie alla gente della tua regina.",
		"Tra alleati: paga giusta, e buon incontro.",
	},
	["und.quest_complete.w26.paid.016"] = {
		"La Madre Terra insegna che ciò che si prende va restituito. Questa gente ha dimenticato molto, ma non questo. Su questo terreno posso stare al loro fianco.",
		"Tra i tauren un lavoro concluso si guadagna un racconto accanto al fuoco. Quaggiù si è guadagnato un prezzo onesto e un cenno. Canti diversi, lo stesso rispetto.",
	},
	["und.quest_complete.w26.paid.017"] = {
		"ha appena sollevato la ricompensa che uno straccio passa sul punto dove stava, e il banco è pronto per chi viene dopo.",
		"vede il banco ripassato con lo straccio dietro la ricompensa mentre la prende, come se lo scambio avesse lasciato un segno da togliere.",
	},
	["und.quest_complete.w26.paid.018"] = {
		"Dietro di me aspettava qualcuno con il suo lavoro da consegnare, pazientissimo, silenziosissimo. Ho preso la ricompensa più in fretta di quanto volessi.",
		"Una figura incappucciata è rimasta dietro di me tutto il tempo, senza agitarsi, senza sbuffare. Una pazienza così mette fretta più di uno spintone.",
		"Dietro di me, il prossimo della fila aspettava senza spostare un piede. Ho fatto in fretta lo stesso, anche se nessuno me l'aveva chiesto.",
	},
	["und.quest_complete.w26.paid.019"] = {
		"Non chiedo quanto ti sia costato mettere da parte questo. Grazie.",
		"So che viene dalle scorte di qualcuno. Lo farò fruttare.",
	},
	["und.quest_complete.w26.paid.020"] = {
		"ascolta le parole di chiusura dell'affare pronunciate in una formula fissa: le stesse, a giudicare dal tono, dette a chiunque si sia mai fermato a quella scrivania.",
		"sente l'affare dichiarato chiuso con una frase di rito, consumata dall'uso, e vi riconosce la cadenza di un'antica corte di Lordaeron.",
	},
	["und.quest_complete.w26.paid.021"] = {
		"Le braccia si sono accorte di cosa portavano solo quando l'hanno lasciato. La ricompensa pesa meno, e la differenza la apprezzo.",
		"Posare il lavoro su quel banco è stato meglio che esserne pagati. La paga andava bene. Il posare, meglio.",
	},
	["und.quest_complete.w26.paid.022"] = {
		"Tutto qui? Niente trombe? Meglio, detesto le trombe.",
		"Niente fanfara. Bene. Farebbe solo eco.",
	},
	["und.quest_complete.w26.paid.023"] = {
		"Chi pagava teneva una distanza educata dalla mia parte della scrivania, come se il calore di un corpo vivo fosse una corrente d'aria da cui guardarsi. Ho fatto un passo indietro per rendere tutto più semplice.",
		"Ho notato che si scostavano, appena, dal calore vivo che mi porto addosso. Non per scortesia: quasi per riguardo. Ho preso la ricompensa e ho lasciato loro spazio.",
	},
	["und.quest_complete.w26.paid.024"] = {
		"si vede consegnare la ricompensa, poi fermare con un dito alzato mentre una monetina viene ripresa: un pagamento in eccesso, corretto senza scuse.",
		"vede un rame di troppo sparire dal mucchio all'ultimo istante: i conti di chi paga, a quanto pare, contano più delle apparenze.",
		"per un attimo è sotto di un rame, poi la cifra torna esatta: chi paga trova il pezzo mancante in un polsino e lo aggiunge con grave precisione.",
	},
	["und.quest_complete.w26.paid.025"] = {
		"Mi è uscito un «tutto in ordine, grazie» con una voce secca e piatta che non sapevo di avere. L'accento di questa città ti entra dentro prima di tutto al banco.",
		"Il mio grazie è uscito asciutto e piatto, proprio come il loro. Qualche consegna quaggiù e cominci a parlare come la scrivania.",
	},
	["und.quest_complete.w26.quietpay.001"] = {
		"Con una parte di questa paga comprerò qualcosa di inutile. Poco. Quanto basta a dimostrare che i soldi sono miei e non del lavoro.",
		"Un acquisto piccolo e sciocco: è la mia regola a lavoro finito. Un nastro, un gingillo, una bottiglia graziosa. La prova che sono più del lavoro.",
		"Una parte va in sciocchezze, per principio. Il resto può essere giudizioso. Le sciocchezze vengono prima.",
	},
	["und.quest_complete.w26.quietpay.002"] = {
		"compra a una bancarella una cosetta di nessuna utilità, e se la rigira fra le dita con evidente soddisfazione.",
		"spende una sola moneta per un gingillo preso da un vassoio, e lo intasca con la cura che altri riservano a un tesoro.",
		"compra da un vassoio di cianfrusaglie un bottoncino di legno scuro intagliato e lo mette via, sorridendo appena al nulla.",
	},
	["und.quest_complete.w26.quietpay.003"] = {
		"Il meglio di un lavoro non è la paga. È la camminata subito dopo, quando nessuno ha bisogno di me e ogni svolta è facoltativa.",
		"Il compenso va bene. Il vero salario è la camminata, con le mani sciolte e la testa vuota.",
	},
	["und.quest_complete.w26.quietpay.004"] = {
		"Mi concedo un regalo. Non chiedere quale; non l'ho ancora deciso.",
		"Qualcosa di bello per me, direi. Undercity permettendo.",
		"Mi spetta un piccolo premio. Il debitore sono io, e i debiti li pago.",
	},
	["und.quest_complete.w26.quietpay.005"] = {
		"Prenderò una tazza alla locanda e la terrò in mano più del necessario. Il tenerla è la ricompensa.",
		"Una tazza dall'oste, stretta fra le mani, appena toccata. Certe ricompense consistono soprattutto nell'avere in mano qualcosa che non sia lavoro.",
	},
	["und.quest_complete.w26.quietpay.006"] = {
		"Continuo a toccare la tasca dove sta la paga. Non per paura dei ladri: è bello avere qualcosa da mostrare, anche solo a me.",
		"Ogni pochi passi la mano ritrova la paga attraverso la stoffa. Non è avidità. È solo bello avere una prova.",
	},
	["und.quest_complete.w26.quietpay.007"] = {
		"si ferma a un banco di vetrerie, si fa mostrare dal mercante una dozzina di boccette minuscole, non ne compra nessuna e se ne va con l'aria contenta lo stesso.",
		"passa un po' a contemplare il vassoio di fiale colorate di un mercante senza comprare niente, cosa che il mercante sembrava aver previsto.",
	},
	["und.quest_complete.w26.quietpay.008"] = {
		"In questa città una ricompensa è una ricompensa: nessuno la incarta nei discorsi. La incarterò io, in un angolo tranquillo, con gli stivali tolti.",
		"Qui nessuno abbellisce la paga. Ci penso io: via gli stivali, la schiena al muro, niente da fare.",
	},
	["und.quest_complete.w26.quietpay.009"] = {
		"Ci vuole un piccolo festeggiamento. Molto piccolo. Non voglio spaventare nessuno.",
		"Festeggio. In silenzio. Questa città non gradirebbe l'altro modo.",
		"Questa è la mia parata. Consiste in me che allungo un po' il passo.",
	},
	["und.quest_complete.w26.quietpay.010"] = {
		"La paga è la metà più piccola. Quella grande è sapere che avevo detto che l'avrei fatto, e l'ho fatto. Questo nessuno può metterlo all'asta.",
		"Le monete si spendono. La parola mantenuta no: resta lì, e mi piace che resti.",
	},
	["und.quest_complete.w26.quietpay.011"] = {
		"trova una nicchia nel muro larga appena per sedersi e ci si rannicchia, fuori dal traffico, con l'aria di chi è contento.",
		"si infila in un'alcova vuota a lato del camminamento, fuori dal passaggio di tutti, e ci resta un po' senza fare niente.",
	},
	["und.quest_complete.w26.quietpay.012"] = {
		"Nel Durotar un lavoro finito vale una coppa di grog e un urlo. Qui mi accontento del grog, se lo trovo, e l'urlo lo faccio dentro di me.",
		"A Orgrimmar questo varrebbe un ruggito e un giro di bevute. Quaggiù il giro me lo offro io, e il ruggito lo tengo per me.",
	},
	["und.quest_complete.w26.quietpay.013"] = {
		"Una cosa piccola per me: un paio di lacci nuovi. Tutto qui. Sembra assurdamente un premio.",
		"Lacci nuovi per gli stivali, da una bancarella dell'anello. Non mi servivano. Volevo comprare qualcosa che nessuno mi avesse chiesto.",
	},
	["und.quest_complete.w26.quietpay.014"] = {
		"Soldi in tasca e nessuno che mi aspetta. Le due notizie migliori del mondo.",
		"Paga in tasca, e nessuna commissione. Le prenderei in qualunque ordine.",
		"Paga riscossa, e nessuno che mi reclami. Bellissimo.",
	},
	["und.quest_complete.w26.quietpay.015"] = {
		"Ne metterò da parte un po', senza motivo, in un sacchetto a sé. Prima o poi me ne dimenticherò, lo ritroverò, e sarà come essere pagati due volte.",
		"Una parte di ogni ricompensa finisce in un sacchetto che non apro mai. Prima o poi mi sorprenderà. Questo è il piano.",
	},
	["und.quest_complete.w26.quietpay.016"] = {
		"contratta al banco di un mercante per una sciocchezza, la spunta per una moneta di rame, e se ne va con un'aria di trionfo assurda.",
		"strappa a un mercante un solo rame di sconto su un nonnulla, e se ne va come dopo una battaglia vinta.",
	},
	["und.quest_complete.w26.quietpay.017"] = {
		"Per un po' la paga resta intera. Spesa, diventa solo cose. Non spesa, è ancora il lavoro, finito.",
		"Non la tocco, per qualche tempo. Finché è intatta sembra ancora il lavoro stesso, compiuto e solido nella tasca.",
	},
	["und.quest_complete.w26.quietpay.018"] = {
		"si toglie uno stivale su un gradino a lato del camminamento, ne fa cadere un sassolino e lo rimette con la cura lenta di chi se l'è guadagnato.",
		"si accomoda per togliere un sasso da uno stivale, e ci mette molto più tempo di quanto il sasso richieda.",
	},
	["und.quest_complete.w26.quietpay.019"] = {
		"Il premio che mi do è semplice: non muovermi e lasciare che la città mi giri attorno.",
		"Un piccolo lusso: essere l'unica cosa su questo anello che non va da nessuna parte.",
	},
	["und.quest_complete.w26.quietpay.020"] = {
		"Con questa mi ci pago il prossimo paio di stivali. O mezzo. Un buon tacco, almeno.",
		"Ecco il mio mantello nuovo. Be', l'orlo.",
	},
	["und.quest_complete.w26.quietpay.021"] = {
		"C'è un piacere nell'essere pagati da gente che non finge. La paga è onesta; me la godo senza dovere un sorriso a nessuno.",
		"Niente allegria forzata, niente lusinghe: solo la paga. È più facile godersi una ricompensa che nessuno ha cercato di addolcire.",
	},
	["und.quest_complete.w26.quietpay.022"] = {
		"canticchia qualche nota stonata lungo l'anello, poi smette, un po' a disagio, quando la volta gliele restituisce.",
		"si concede tre note canticchiate di qualche motivo, prima che l'immobilità dell'anello le zittisca.",
	},
	["und.quest_complete.w26.quietpay.023"] = {
		"La ricompensa che preferisco è quella che nessuno mi consegna: un po' di tempo che non appartiene a nessun altro.",
		"Nessuno la porge da un banco, ma è la parte della paga a cui tengo di più: qualche minuto che nessuno reclama.",
	},
	["und.quest_complete.w26.quietpay.024"] = {
		"Una sedia me la sono guadagnata, e intendo riscuoterla.",
		"Qualcuno mi deve una sedia. Io, credo. Passo a riscuotere.",
	},
	["und.quest_complete.w26.quietpay.025"] = {
		"Non mi stanco come i vivi, ma dopo un lavoro resta una rigidità nelle giunture che gli speziali mi hanno rimesso a posto. Un giro lento dell'anello la scioglie. È il mio premio.",
		"Le giunture scricchiolano dove le cuciture sono più vecchie. Un giro dell'anello e una lunga sosta le faranno tacere. Non chiedo altro.",
	},
	["und.quest_complete.w26.quietpay.026"] = {
		"compra da un ambulante un cartoccio di qualcosa dal profumo dolce, lo tiene vicino un momento e lo mette via ancora chiuso, un vizio senza spiegazioni.",
		"paga a un ambulante un rametto di erbe secche, se lo porta al viso per un momento e accenna un sorriso.",
	},
	["und.quest_complete.w26.quietpay.027"] = {
		"Ho diritto a compiacermi di me per la lunghezza di un anello. Poi si torna a essere giudiziosi.",
		"Un anello intero di aria compiaciuta: questa è la razione. Ho intenzione di camminare piano.",
	},
	["und.quest_complete.w26.receipt.001"] = {
		"aspetta che la ricompensa venga liberata da un quadrato di tela cerata, confrontata con un foglietto e richiusa prima di passare dall'altra parte.",
		"guarda il pagamento uscire da una scatola di latta chiusa a chiave: due giri di una chiavetta, e la scatola torna esattamente dov'era.",
	},
	["und.quest_complete.w26.receipt.002"] = {
		"Prima di accettare, mi hanno fatto ripetere parola per parola cosa mi era stato chiesto. Per vedere se avevo capito, immagino. O se ero davvero io.",
		"Prima che uscisse la ricompensa ho dovuto ridire il compito, come uno scolaro interrogato. Esame superato, a quanto pare.",
	},
	["und.quest_complete.w26.receipt.003"] = {
		"Contala pure davanti a me. Preferisco che lo sappiamo tutti e due.",
		"Avanti, controlla. Aspetto: al tuo posto farei lo stesso.",
	},
	["und.quest_complete.w26.receipt.004"] = {
		"incassa la paga alla luce di un mozzicone di candela, che chi paga spegne tra le dita appena l'affare è chiuso.",
		"attende mentre si accende una candela al solo scopo di leggere la prova, e due dita secche la spengono non appena letta.",
	},
	["und.quest_complete.w26.receipt.005"] = {
		"La ricompensa era avvolta in una pagina di un vecchio almanacco: date di semina, date di fiere, il calendario intero di un regno. Quaggiù nessuno semina più. La carta, però, serve ancora.",
		"Il pagamento me l'hanno dato avvolto in un foglio strappato da un almanacco di Lordaeron. Date di semina per campi finiti alle erbacce. Le ho lette due volte prima di piegarlo.",
	},
	["und.quest_complete.w26.receipt.006"] = {
		"si sente chiedere di arretrare di un passo dal banco prima che la ricompensa venga posata, poi di avanzare di un passo per prenderla: un piccolo ballo a cui chi paga sembra tenere molto.",
		"arretra a un cenno, poi si avvicina a un altro; la ricompensa tocca il legno solo quando nessuno ci sta appoggiato.",
	},
	["und.quest_complete.w26.receipt.007"] = {
		"Esatto. Non un rame in più, non un rame in meno. In altre città mi hanno strapagato, e mi è piaciuto meno.",
		"La somma corrispondeva alla promessa fino all'ultimo rame. C'è qualcosa di riposante nell'essere pagati da gente che non arrotonda mai.",
	},
	["und.quest_complete.w26.receipt.008"] = {
		"fa scivolare la prova del lavoro sul banco, e quella viene subito girata a faccia in giù, come se nemmeno il banco dovesse leggerla.",
		"posa quanto richiesto e lo vede sparire sotto un panno prima che qualcun altro sul camminamento possa sbirciare.",
	},
	["und.quest_complete.w26.receipt.009"] = {
		"No, non incartarla. La porto così. Che si veda che qualcuno è stato pagato.",
		"Lasciala scoperta. Che tutto l'anello veda un lavoro pagato.",
	},
	["und.quest_complete.w26.receipt.010"] = {
		"L'inviato tauren mi ha messo la ricompensa in mano con tutte e due le sue, come fosse un dono e non una paga. Fuori posto, quaggiù, tanta gentilezza. L'ho tenuta lo stesso.",
		"Mi ha pagato un tauren, lento e solenne, con un piccolo inchino delle corna che per poco non buttava giù una lanterna. Nessun altro in questa città si inchina così.",
		"Di tutti quelli che mi hanno pagato in questa città, il tauren è quello che ha trattenuto più a lungo: una paga consegnata come un dono. Quaggiù stonava. Non mi è dispiaciuto.",
	},
	["und.quest_complete.w26.receipt.011"] = {
		"riceve la ricompensa da un ufficiale della Deathguard che non si siede nemmeno: la conta in piedi, come se una sedia fosse una debolezza.",
		"prende la ricompensa da un ufficiale della Deathguard ritto dietro il tavolo, la schiena dritta, la sedia vuota spinta in ordine sotto il piano.",
		"accetta il pagamento da un ufficiale della Deathguard che si alza per porgerlo e torna a sedersi appena lascia il guanto d'arme.",
	},
	["und.quest_complete.w26.receipt.012"] = {
		"Il mago non ha mai toccato la ricompensa. È scivolata sulla scrivania fino a me da sola, con un tenue luccichio viola, e il mago era già tornato a leggere.",
		"Nessuna mano mi ha passato niente. La ricompensa è scivolata sul tavolo a un colpetto di dito e si è fermata dalla mia parte. I maghi: troppo occupati persino per sporgersi.",
	},
	["und.quest_complete.w26.receipt.013"] = {
		"No, non te la rivendo subito a prezzo scontato. Bel tentativo, però.",
		"Gentile, offrirti di ricomprarla seduta stante. A metà prezzo, noto. La tengo.",
	},
	["und.quest_complete.w26.receipt.014"] = {
		"si sente chiedere di posare la consegna su un quadrato di ardesia, non sul legno, e di prendere la ricompensa da una ciotola dall'altra parte, mai da una mano.",
		"segue un gesto secco: il lavoro sull'ardesia, la ricompensa dalla ciotola, e niente che passi di mano in mano sul banco dello speziale.",
	},
	["und.quest_complete.w26.receipt.015"] = {
		"La ranger oscura ha posato la ricompensa e se n'è allontanata di un passo intero, come ci si scosta da una trappola appena tesa. L'ho presa lo stesso.",
		"La ranger ha lasciato il pagamento sul tavolo tra noi e si è ritratta prima che potessi allungarmi. Vecchie abitudini dei boschi, forse, in una città senza un solo albero.",
	},
	["und.quest_complete.w26.receipt.016"] = {
		"È tutto, o c'è una seconda metà che tieni da parte per scaramanzia?",
		"Tutto? Allora siamo pari, e non ti faccio ricontare.",
	},
	["und.quest_complete.w26.receipt.017"] = {
		"riceve la ricompensa insieme a un foglietto che spiega, in quattro punti numerati, come non va usata.",
		"ottiene la ricompensa con un biglietto di istruzioni appuntato sopra, così breve e severo da sembrare una condanna.",
	},
	["und.quest_complete.w26.receipt.018"] = {
		"La scatoletta della ricompensa aveva ancora un nome inciso a fuoco sul coperchio, mezzo carteggiato via. Non di chi mi pagava, credo. Di qualcuno, un tempo.",
		"Qualcuno aveva provato a raschiare via il nome di una casata dal cofanetto della mia paga. C'era quasi riuscito. Il resto non ho provato a leggerlo.",
	},
	["und.quest_complete.w26.receipt.019"] = {
		"Grazie. So che qui non si usa ricambiarlo, quindi lo dico per tutti e due.",
		"Grazie. No, non serve rispondere. Le due metà le porto io.",
	},
	["und.quest_complete.w26.receipt.020"] = {
		"assiste mentre un inviato orco sbatte la ricompensa sul tavolo con un grugnito; poi l'orco si guarda intorno nel silenzio del camminamento e finisce il ringraziamento a mezza voce.",
		"sente il ringraziamento di un orco partire come un urlo da accampamento e calare a un borbottio a metà, quando le volte glielo rimandano troppo forte.",
	},
	["und.quest_complete.w26.receipt.021"] = {
		"C'è stato un attimo in cui nessuno dei due sapeva chi dovesse mollare per primo. I morti sanno aspettare; ho mollato io.",
		"Per un istante abbiamo tenuto la ricompensa in due, ognuno ad aspettare l'altro. Ho ceduto io. In questa città le gare di pazienza non le vince nessuno.",
	},
	["und.quest_complete.w26.receipt.022"] = {
		"accetta la ricompensa da un vassoio di peltro ammaccato porto a braccio teso, come un piatto offerto a un ospite a cui non si affida del tutto la tavola.",
		"si vede offrire la ricompensa su un vassoietto, il braccio che lo regge tutto teso, e la prende con la strana sensazione di essere a cena.",
	},
	["und.quest_complete.w26.receipt.023"] = {
		"Avevo preparato una frase modesta per quando mi avrebbero ringraziato. La conservo. Si mantiene bene, come tutto quaggiù.",
		"Avevo pronta una risposta garbata in caso di lodi. È ancora piegata in tasca, intatta.",
	},
	["und.quest_complete.w26.receipt.024"] = {
		"Lo scrivano mi ha chiesto se volevo la ricompensa subito o se me la teneva da parte. Da parte dove? Non mi andava di scoprire in quale cripta.",
		"Si sono offerti di custodirmi la ricompensa al sicuro finché non mi servisse. In questa città, al sicuro ha troppi significati. L'ho presa subito.",
		"«Gliela teniamo da parte?» Da chi, dentro cosa, per quanto? Ho detto subito, grazie, e lo pensavo parola per parola.",
	},
	["und.quest_complete.w26.receipt.025"] = {
		"deve lasciarsi confrontare, tratto per tratto, con le poche righe di descrizione di un cartoncino prima che la ricompensa venga consegnata.",
		"aspetta che uno scrivano legga una breve descrizione da un cartoncino, alzi gli occhi, rilegga, e alla fine sembri convinto che sia davvero chi dice di essere.",
		"si lascia confrontare con una descrizione scritta: gli occhi dello scrivano vanno dal cartoncino al suo viso tre volte.",
	},
	["und.quest_complete.w26.receipt.026"] = {
		"Mi hanno fatto aspettare che finissero di scrivere una frase su tutt'altro. Una frase lunga. Poi la ricompensa, come se non fosse passato un attimo.",
		"Hanno alzato un dito, finito una loro riga, messo il punto, e solo allora mi hanno guardato. Le priorità, scritte a inchiostro.",
		"La penna non si è fermata per me. Ha finito la frase, il punto, il piccolo svolazzo, e poi c'è stato posto per la mia ricompensa.",
	},
	["und.quest_complete.w26.receipt.027"] = {
		"Hai trattato onestamente. Mi ricorderò quale banco era.",
		"Affari onesti. Tornerò a questo banco prima che a qualunque altro.",
	},
	["und.quest_complete.w26.receipt.028"] = {
		"Lasciala sul legno. Da lì la prendo io.",
		"Posala pure; la raccolgo io. Mi pare sia l'usanza.",
		"Mettila sul banco. Non serve che me la passi.",
	},
	["und.quest_complete.w26.receipt.029"] = {
		"In un angolo della scrivania, sotto una piccola campana di vetro, c'era un fiore pressato del mondo di sopra, ormai bruno. Quaggiù nessuno tiene niente senza motivo. L'ho guardato per tutto il tempo che mi pagavano.",
		"Un fiore secco sotto vetro accanto al gomito di chi mi pagava, bruno come il tè. Ho preso la ricompensa senza chiedere niente, ma il fiore me lo ricorderò più a lungo della ricompensa.",
	},
	["und.quest_complete.w26.receipt.030"] = {
		"La ricompensa era legata con un nodo che non conoscevo, piatto e stretto, impossibile da sciogliere con una mano sola. Lo imparerò. Qui tutto è legato per restare legato.",
		"Un nodo piatto e duro sul fagotto, di quelli che userebbe un becchino. Ci ho armeggiato per tutto il ringraziamento senza riuscire ad allentarlo.",
	},
	["und.quest_complete.w26.weighing.001"] = {
		"Continuo a soppesarlo: poca cosa per me, forse molta per loro. O il contrario. I morti sono difficili da leggere.",
		"Per me era un lavoro. Per loro può essere un vero passo avanti, o una nota a margine. Qui nessuno ti dice quale.",
	},
	["und.quest_complete.w26.weighing.002"] = {
		"A chi è servito? Alla città, alla Dama Oscura, a qualche speziale con un conto in sospeso? Su per la rampa la domanda mi cammina ancora accanto.",
		"Qui ogni lavoro passa per così tante mani prima di arrivare al suo scopo che non ne vedo la fine. Mi dico che è normale. Me lo dico due volte.",
		"La paga era pulita. Sulle mani per cui il lavoro passerà adesso, e su quelle dopo, sono meno tranquillo.",
	},
	["und.quest_complete.w26.weighing.003"] = {
		"Spero fosse per la parte giusta. Qualunque sia, quaggiù.",
		"Vorrei credere che abbia aiutato le persone giuste. Vorrei tante cose.",
		"Scelgo di credere che servisse a qualcosa di buono. Qui scegliere è permesso, mi dicono.",
	},
	["und.quest_complete.w26.weighing.004"] = {
		"Siamo pochi, e la Scarlet Crusade brucia tutto quello che prende. Un incarico finito è un muro un po' più spesso. Non mi servono i ringraziamenti; mi serve il muro.",
		"Ogni commissione fatta per questa città è una debolezza in meno che i vivi possono usare contro di noi. È l'unica ricompensa che conto davvero.",
	},
	["und.quest_complete.w26.weighing.005"] = {
		"La paga è giusta. Il dubbio è se lo sono io, a prenderla senza fare altre domande.",
		"Paga onesta per un lavoro che non ho capito fino in fondo. Ho fatto affari peggiori, e dopo avevo la coscienza più pulita.",
	},
	["und.quest_complete.w26.weighing.006"] = {
		"si ferma in mezzo al camminamento, aggrotta la fronte verso il nulla e sembra rigirare ancora una volta la faccenda conclusa, prima di riprendere a camminare.",
		"si arresta a metà passo, come se soppesasse qualcosa nel palmo, poi scuote appena la testa e prosegue.",
		"rallenta, le labbra strette, con l'aria di chi ripercorre la faccenda appena chiusa, poi la lascia andare con una piccola scrollata di spalle.",
	},
	["und.quest_complete.w26.weighing.007"] = {
		"In questa città il valore di un lavoro non sta mai nella paga. Sta in ciò di cui la Deathguard può smettere di preoccuparsi, e in ciò che gli speziali possono cominciare.",
		"Faccio i conti mentre cammino: un po' di paga per me, una preoccupazione in meno per qualcuno su un muro dove non salirò mai, una riga in più per uno scrivano. Somme piccole. Qualcuno qui le somma tutte.",
	},
	["und.quest_complete.w26.weighing.008"] = {
		"Se chi sta dietro a tutto questo è soddisfatto, vorrei sapere perché. Se non lo è, vorrei saperlo lo stesso. Non saprò né l'una né l'altra cosa.",
		"Quaggiù un silenzio soddisfatto e uno deluso suonano identici. Me ne vado senza sapere quale dei due mi è toccato.",
	},
	["und.quest_complete.w26.weighing.009"] = {
		"Ne valeva la pena? Chiedimelo quando avrò speso la paga.",
		"Se ne valeva la pena? Te lo dico quando saprò a cosa serviva.",
		"Valeva la camminata? La paga dice di sì. Le ginocchia si astengono.",
	},
	["und.quest_complete.w26.weighing.010"] = {
		"Io sono tra i vivi e loro no, eppure ho appena fatto il loro lavoro e preso la loro paga come un qualsiasi bracciante. La cosa più strana è quanto poco strana mi sia sembrata.",
		"Un paio di mani vive al servizio dei morti, pagate con la stessa moneta di chiunque. Credevo che mi avrebbe pesato di più.",
	},
	["und.quest_complete.w26.weighing.011"] = {
		"L'Orda non saprà mai di questo lavoro. Orgrimmar no, Thunder Bluff nemmeno. Eppure, nell'equilibrio tra quelle città e questa, un granello si è spostato.",
		"Non lo canteranno a Orgrimmar né lo racconteranno a Thunder Bluff. Ma l'Orda è una bilancia, e io ho appena posato un granello sul piatto di Undercity.",
		"È un peso piccolo, ma il patto tra i Reietti e il resto dell'Orda è fatto di pesi piccoli. Questo l'ho posato io.",
	},
	["und.quest_complete.w26.weighing.012"] = {
		"C'è un orgoglio che nasce dal far bene una cosa per gente che non la loderà mai. Non so se sia un orgoglio sano. Me lo tengo lo stesso.",
		"L'orgoglio senza pubblico è una cosa quieta e testarda. Questa città ne è piena, e a quanto pare comincio a prenderlo anch'io.",
	},
	["und.quest_complete.w26.weighing.013"] = {
		"si volta una sola volta verso il banco, uno sguardo breve e illeggibile, come per una domanda arrivata troppo tardi per farla.",
		"lancia un'occhiata alle spalle, poi distoglie gli occhi: una domanda chiaramente rimasta in gola.",
	},
	["und.quest_complete.w26.weighing.014"] = {
		"Altrove un lavoro così ti vale una pacca sulla spalla. Qui ti vale un silenzio, e comincio a pensare che il silenzio sia la moneta più pesante.",
		"Una pacca sulla spalla dura un attimo. Il silenzio che questa città dà al suo posto mi accompagna per un anello intero.",
	},
	["und.quest_complete.w26.weighing.015"] = {
		"Non saprò mai se ha funzionato. È il prezzo di lavorare per una città che tiene i suoi segreti sotto vetro.",
		"Se ha funzionato, se è servito: le risposte restano nelle cantine della città, dietro porte che nessuno mi inviterà a varcare.",
	},
	["und.quest_complete.w26.weighing.016"] = {
		"Ho fatto quel che mi hanno chiesto. Come lo useranno, pesa sulla loro coscienza, non sulla mia. Credo.",
		"La mia parte è pulita. La loro non saprei.",
		"Il lavoro l'ho fatto. Il resto è sulle spalle di chi l'ha ordinato.",
	},
	["und.quest_complete.w26.weighing.017"] = {
		"Ai Reietti non avanza niente: alleati, tempo, pazienza con i vivi. Un lavoro finito è una delle poche cose che possono sempre usare.",
		"A questa città manca quasi tutto, tranne il bisogno. Ne ho appena colmato una scheggia.",
	},
	["und.quest_complete.w26.weighing.018"] = {
		"Per chi ho lavorato davvero? Lo scrivano, la Deathguard, la Dama Oscura, la città stessa? Probabilmente per tutti, a distanze diverse, come anelli attorno allo stesso centro profondo.",
		"Il mio lavoro è entrato dall'anello esterno e rotolerà verso l'interno, di mano in mano, verso un centro che non vedrò mai. La città è fatta così.",
	},
	["und.quest_complete.w26.weighing.019"] = {
		"riprende il cammino con un passo più lento di prima, come se il lavoro finito avesse lasciato qualcos'altro da portare.",
		"si allontana senza fretta, le spalle stranamente più pesanti per chi ha appena posato un fardello.",
	},
	["und.quest_complete.w26.weighing.020"] = {
		"Avevo deciso di smettere di chiedermi a cosa servono questi lavori. Dieci passi fuori, e me lo chiedo.",
		"Ogni volta la stessa promessa: niente domande. Ogni volta le domande cominciano prima del prossimo arco.",
	},
	["und.quest_complete.w26.weighing.021"] = {
		"È una bella sensazione, rendersi utili. Quaggiù però arriva con una piccola ombra attaccata: utili a cosa, di preciso?",
		"Rendersi utili dovrebbe essere più semplice di così. In questa città arriva sempre con una nota a piè di pagina.",
	},
	["und.quest_complete.w26.weighing.022"] = {
		"Aiuterà qualcuno. Vorrei solo sapere chi.",
		"Qualcuno quaggiù ora sta meglio. Spero se lo meriti.",
		"Bene. Con un po' di fortuna, chi ne trae vantaggio è qualcuno che mi starebbe simpatico.",
	},
	["und.quest_complete.w26.weighing.023"] = {
		"Il lavoro ora non pesa niente; ha lasciato le mie mani. Quello che ne penso pesa un poco, e quello resta a me.",
		"Un lavoro, una volta consegnato, è leggero. Il pensarci è la parte che mi porto via.",
	},
	["und.quest_complete.w26.weighing.024"] = {
		"Gli anziani Darkspear dicono che un favore fatto ai morti si ripaga piano, ma si ripaga. Questi morti pagano subito. Non so cosa pensarne.",
		"Un favore ai morti, direbbe un anziano della mia tribù, ti torna indietro in una moneta strana. Questo mi è tornato in moneta comune, ed è ancora più strano.",
	},
	["und.quest_complete.w26.weighing.025"] = {
		"Mi chiedo se chi me l'ha chiesto sappia almeno a cosa serve. Quaggiù gli ordini arrivano da più in basso.",
		"Forse non lo sa nemmeno chi mi ha pagato. In questa città ognuno prende istruzioni da un anello più interno.",
	},
	["und.quest_complete.w26.weighing.026"] = {
		"passa accanto a una cassa destinata alla Royal Apothecary Society e rallenta, come se all'improvviso si chiedesse cosa contiene e per chi sia.",
		"rallenta accanto a una cassa sigillata in attesa sul camminamento, la osserva con un interesse nuovo e inquieto, e prosegue.",
	},
	["und.quest_complete.w26.weighing.027"] = {
		"Segnatelo come favore all'Orda. Qualcuno dovrà pur tenere il punteggio.",
		"Uno per l'Orda, immagino. O per chiunque stia tenendo il conto.",
		"Dite a chi tiene il registro dell'Orda: uno in più da questa città.",
	},
	["und.quest_complete.w26.weighing.028"] = {
		"In qualche angolo di questa città il mio piccolo lavoro si unisce a cento altri che nessuno elencherà mai insieme. Nessun monumento, dunque: solo una città che continua a funzionare.",
		"Non ci sarà nessuna statua per tutto questo. Il monumento è la città stessa: funziona, e dura, costruita con lavori come il mio.",
	},
	["und.rest_enter.w26.bench.001"] = {
		"prende posto in fondo a una panca di pietra, accanto a un Reietto che non si muove, non si volta e non ne ha bisogno. La panca basta per due.",
		"occupa la metà libera di una panca dove siede già un Reietto immobile; nessuno dei due parla, e la cosa sembra andare bene a entrambi.",
	},
	["und.rest_enter.w26.bench.002"] = {
		"Il Reietto di fronte a me tiene aperta la stessa pagina dal mio arrivo. Non legge, credo. Le fa solo compagnia.",
		"Sulla panca accanto una Reietta tiene un libro chiuso sulle ginocchia e guarda il nulla. Provo il suo modo di riposare. È più difficile di quanto sembri.",
	},
	["und.rest_enter.w26.bench.003"] = {
		"si cala su un gradino consumato al centro e lascia che il proprio peso scivoli nell'incavo lasciato da tanti altri prima di {g:lui|lei}.",
		"si abbassa su uno scalino logoro, dove innumerevoli altri si sono seduti e hanno lasciato la pietra della forma giusta.",
		"sceglie uno scalino dallo spigolo arrotondato da anni di gente seduta, e aggiunge la sua piccola parte a quel consumarsi.",
	},
	["und.rest_enter.w26.bench.004"] = {
		"Un tauren è sdraiato lungo una panca fatta per qualcuno grande la metà, con gli zoccoli che penzolano oltre il bordo. Sembra il più felice della città.",
		"C'è un orco che sonnecchia in piedi contro una colonna, a braccia conserte, in pace con tutto. Lo invidio e non so nemmeno bene perché.",
	},
	["und.rest_enter.w26.bench.005"] = {
		"si mette sul bordo di un ponte con i piedi sopra il canale, a guardare la superficie verde e lenta che non porta niente da nessuna parte.",
		"si appollaia sul ciglio di un ponte di pietra, le gambe a penzoloni sopra il canale, e segue un'increspatura pigra finché si arrende.",
	},
	["und.rest_enter.w26.bench.006"] = {
		"La nicchia dove sono {g:seduto|seduta} un tempo era scavata per una bara. Accoglie una schiena viva o una morta più o meno allo stesso modo. Nessuno ha da ridire sul cambio d'inquilino.",
		"Quest'alcova era fatta per custodire i morti di Lordaeron. Adesso custodisce chiunque abbia bisogno di sedersi, e ho idea che la pietra preferisca così.",
	},
	["und.rest_enter.w26.bench.007"] = {
		"È libero questo posto? No? Allora per un po' è mio.",
		"Le spiace se mi siedo? Non risponda: ormai è fatta.",
		"Fatti un po' più in là. Ecco. Ci stiamo tutti e due.",
	},
	["und.rest_enter.w26.bench.008"] = {
		"divide una panca con un troll che intaglia qualcosa di piccolo con grande pazienza. Nessuno dei due chiede all'altro i fatti suoi. I trucioli si ammucchiano tra i loro piedi.",
		"si ferma vicino a un troll che lavora di coltello un pezzetto di legno chiaro, e guarda la lama girare e girare finché non resta altro da guardare.",
	},
	["und.rest_enter.w26.bench.009"] = {
		"Certi Reietti stanno seduti così immobili che accanto a loro è la pietra a sembrare irrequieta. Ci provo, e mi arrendo quando il piede comincia a battere.",
		"Intorno a me i Reietti siedono come se qualcuno li avesse posati lì e dimenticati. Io ci riesco peggio. Mi sposto, mi guardo intorno, torno a spostarmi.",
	},
	["und.rest_enter.w26.bench.010"] = {
		"resta a portata di una torcia a muro e guarda la fiamma stare dritta nell'aria ferma, come se anche lei non avesse un posto dove andare.",
		"si sistema sotto una torcia la cui fiamma quasi non si muove, e ci lascia posare lo sguardo come una mano si posa su un tavolo.",
	},
	["und.rest_enter.w26.bench.011"] = {
		"Sotto di me non c'è terra, solo pietra tagliata. La Madre Terra è molto più su di queste volte, ma una panca è una panca, e le mie gambe le sono grate.",
		"Lontano dall'erba e da tutto ciò che la Madre Terra fa crescere. Eppure sedersi è uguale ovunque: il peso scende, e i pensieri salgono.",
	},
	["und.rest_enter.w26.bench.012"] = {
		"Uff. La pietra è fredda, ma non si muove. Me la prendo.",
		"Ah. Sedile freddo, muri saldi. Mi basta.",
	},
	["und.rest_enter.w26.bench.013"] = {
		"si siede su una cassa rovesciata accanto a un banco; il mercante lancia un'occhiata, capisce che non comprerà niente e {g:lo|la} lascia in pace.",
		"prende in prestito una cassa vuota vicino al tavolo di un venditore, si guadagna un'occhiata di valutazione e da quel momento viene {g:trattato|trattata} come parte dell'arredamento.",
	},
	["und.rest_enter.w26.bench.014"] = {
		"Due Reietti sulla panca dietro di me discutono sul modo giusto di piegare una mappa. Non riesco a smettere di ascoltare. È la lite più tranquilla che abbia mai sentito.",
		"Dietro di me due Reietti battibeccano piano su chi debba andare a prendere l'olio per le lampade. Nessuno alza la voce. Potrei starli a sentire per un'ora.",
		"Qualcuno vicino a me sta spiegando, con calma e senza fretta, perché una certa porta di cantina si inceppa. Spero che la spiegazione sia lunga.",
	},
	["und.rest_enter.w26.bench.015"] = {
		"si accomoda vicino a due Reietti che parlano, con voce bassa e attenta, di una strada di Lordaeron che non esiste più. Non li interrompe: per loro sembra una specie di riposo.",
		"trova posto accanto a due Reietti che si scambiano ricordi di una piazza del mercato scomparsa da tempo, e resta in silenzio, come si fa davanti a qualcosa di privato.",
	},
	["und.rest_enter.w26.bench.016"] = {
		"Le giunture scricchiolano quando mi siedo. Osso contro osso, un po' asciutto. I vivi gemono nello stesso momento; io faccio solo un rumore diverso.",
		"Quando mi siedo, le ginocchia rispondono con uno schiocco secco. Anche le giunture morte si lamentano. Quaggiù nessuno si volta a guardare.",
	},
	["und.rest_enter.w26.bench.017"] = {
		"Per terra, con la schiena contro una colonna. Poco dignitoso. Molto efficace.",
		"Schiena alla colonna, gambe allungate, zaino come bracciolo. La poltrona migliore della città, e nessuno me la contende.",
		"Una colonna dietro, le lastre sotto, niente davanti. Come mobilio basta e avanza.",
	},
	["und.rest_enter.w26.bench.018"] = {
		"si siede vicino all'ingresso della locanda senza entrare, abbastanza vicino da sentire il brusio di dentro e abbastanza lontano da non farne parte.",
		"si sistema sul gradino fuori dalla locanda, prendendo in prestito il suo brusio senza pagarne le sedie.",
	},
	["und.rest_enter.w26.bench.019"] = {
		"Nessuno mi ha offerto una sedia, una tazza o una parola. Raramente un'accoglienza mi è piaciuta tanto.",
		"In quasi tutte le città qualcuno mi chiederebbe se ho perso la strada. Qui mi lasciano in un angolo finché non capisco da me dove sono.",
	},
	["und.rest_enter.w26.bench.020"] = {
		"C'è posto per un altro su questa panca? Non faccio rumore, promesso.",
		"Mi siedo qui e per un po' mi faccio scambiare per un pezzo di muro.",
	},
	["und.rest_enter.w26.repose.001"] = {
		"Alle mie spalle un Deathguard sta di guardia, così non devo farlo io. Sento il debito, e lo sento scivolarmi via dalla nuca.",
		"La guardia adesso tocca a qualcun altro. I Deathguard sorvegliano gli angoli di questa città, e i miei occhi possono smettere di controllarli tutti.",
		"In questa città ogni posto di guardia ha la sua sentinella. Vuol dire che, per un po', nessuno di quei posti ha bisogno di me.",
	},
	["und.rest_enter.w26.repose.002"] = {
		"guarda una guardia della città passare lungo l'anello, senza fretta, e conta i passi fino alla successiva. Al terzo giro ha smesso di contare.",
		"segue il giro lento delle guardie lungo l'anello, sempre con lo stesso passo, e lascia che sia quel ritmo regolare a stare all'erta al posto suo.",
	},
	["und.rest_enter.w26.repose.003"] = {
		"La locanda è una possibilità. Una panca è un'altra. La fila della banca, a dirla tutta, è la terza: lì dentro nessuno si muove per un bel pezzo.",
		"In questa città non mancano i posti dove fermarsi. La locanda ha le sedie, le alcove hanno la pietra, e la coda alla banca ha gente immobile come un muro.",
	},
	["und.rest_enter.w26.repose.004"] = {
		"pensa alla locanda del Trade Quarter, decide che è troppo rumorosa e si prende invece il primo tratto di muro libero.",
		"per un attimo valuta la locanda, poi si accontenta di un arco tranquillo che non chiede nulla e non presenta il conto.",
		"mette sulla bilancia una stanza alla locanda e un angolo spoglio dell'anello, e sceglie l'angolo, che una moneta non l'ha mai pretesa.",
	},
	["und.rest_enter.w26.repose.005"] = {
		"Su nelle Tirisfal Glades la Scarlet Crusade brucerebbe metà della gente di questa sala. Quaggiù siedono con le spalle alla porta, e lo faccio anch'io.",
		"Qui nessuno aspetta che io abbassi la guardia. Il riposo è tutto lì: non il silenzio, solo il fatto che nessuno cerca un varco.",
	},
	["und.rest_enter.w26.repose.006"] = {
		"Mi siedo. Chi mi cerca sa dove trovarmi: qui, e immobile.",
		"Se qualcuno chiede, ho un impegno importante: questa panca.",
		"Non fateci caso. Resto qui fermo come un palo a pensare a niente.",
	},
	["und.rest_enter.w26.repose.007"] = {
		"passa sotto uno stendardo dei Reietti che pende floscio nell'aria ferma, e lì sotto le spalle {g:gli|le} si abbassano di un dito.",
		"si attarda sotto uno stendardo afflosciato dei Reietti, dove le guardie sono più fitte, e lascia che la loro vigilanza faccia le veci della propria.",
	},
	["und.rest_enter.w26.repose.008"] = {
		"Queste cripte furono costruite per il riposo più lungo che ci sia. Mi sembra giusto prenderne in prestito un poco, di quello breve, e restituirlo quando me ne vado.",
		"I re di Lordaeron furono deposti in queste volte per riposare per sempre. A me ne basta una briciola, e intendo prendermela.",
	},
	["und.rest_enter.w26.repose.009"] = {
		"posa lo zaino a terra invece di lasciarlo cadere, come se meritasse un trattamento migliore, e gli si mette accanto.",
		"appoggia con cura lo zaino sulle lastre di pietra e non se ne allontana, come da un compagno a cui si deve un po' di riguardo.",
	},
	["und.rest_enter.w26.repose.010"] = {
		"A Undercity nessuno ti dice di tirarti su. È la cosa più riposante di tutto il posto.",
		"Questa città non mi chiede mai come sto. Mi lascia stare come sto, che è più di quanto sappiano fare quasi tutte le locande.",
		"Quaggiù nessuno pretende che io abbia l'aria contenta. La faccia può fare quel che vuole, e quel che vuole è niente.",
	},
	["und.rest_enter.w26.repose.011"] = {
		"Casa, per quanto ormai qualcosa possa esserlo. La pietra non trasale per quello che sono, e nemmeno chi mi passa accanto.",
		"Questo è nostro. Non le rovine lassù, non il regno che fu: questi anelli, questi archi. Mi concedo di starci dentro.",
	},
	["und.rest_enter.w26.repose.012"] = {
		"tasta una tasca per abitudine, ci trova ancora le monete e sembra vagamente {g:sorpreso|sorpresa} che la città non faccia pagare il privilegio di sedersi.",
		"controlla la borsa per riflesso, la trova piena come prima, e si mette più comodo come se fosse quello il vero segno di sicurezza.",
	},
	["und.rest_enter.w26.repose.013"] = {
		"Niente da sorvegliare, niente da recuperare, nessuno da trovare. Mi siedo con la lista vuota e la lascio così.",
		"Per una volta non c'è una cosa dopo. Continuo a cercarla per abitudine, e la mano si chiude sul vuoto.",
		"Nessuna commissione mi tira per la manica. È una sensazione strana, come una cinghia che si allenta.",
	},
	["und.rest_enter.w26.repose.014"] = {
		"Bene. Un posto dove posso fermarmi.",
		"Può andare. Muri, guardie, un posto per sedersi.",
	},
	["und.rest_enter.w26.repose.015"] = {
		"La città di un alleato, non la mia, ma le guardie ai loro posti starebbero anche per me, se servisse. Basta per sedersi in pace.",
		"Questa pace la tengono i Reietti, e il patto me la presta. La prendo volentieri, e ringrazio col mio silenzio.",
	},
	["und.rest_enter.w26.repose.016"] = {
		"trova un'alcova con un solo ingresso e si sistema in fondo, dove niente può arrivare alle spalle e niente ha bisogno di farlo.",
		"sceglie una nicchia con un'unica apertura e si accomoda nel fondo, lo sguardo verso l'esterno, e la vecchia abitudine, soddisfatta, finalmente tace.",
	},
	["und.rest_enter.w26.repose.017"] = {
		"Il posto più sicuro che conosco è pieno di morti e ha l'odore della settimana storta di uno speziale. Ho smesso di discuterne.",
		"Continuo a cercare la fregatura. La fregatura è che alla città non importa abbastanza di me per averne una.",
	},
	["und.rest_enter.w26.repose.018"] = {
		"Il riposo comincia prima che io abbia scelto dove prenderlo. Tra l'arco e la panca, la strada molla la presa.",
		"Non mi sono ancora {g:seduto|seduta} e qualcosa ha già mollato. La città fa così: il riposo te lo comincia lei.",
	},
	["und.rest_enter.w26.repose.019"] = {
		"Le guardie qui non sorridono mai e non hanno mai fretta. Mi fido di tutte e due le cose più di quanto mi fiderei di un benvenuto.",
		"Nessuna guardia mi ha chiesto cosa ci faccio. Sorvegliano la città, non me, ed è il genere di sorveglianza sotto cui si riesce a riposare.",
		"Un Deathguard mi lancia un'occhiata e la distoglie, come si controlla che una porta sia chiusa. Da lì in poi sono solo una delle cose tenute al sicuro.",
	},
	["und.rest_enter.w26.repose.020"] = {
		"Quaggiù non mi insegue nessuno. Quasi non ricordavo com'era.",
		"Guardie a ogni angolo. Finalmente tocca a qualcun altro preoccuparsi.",
	},
	["und.rest_enter.w26.stillhour.001"] = {
		"La mente continua a camminare dopo che i piedi si sono fermati. Torna indietro lungo la strada e raccoglie cose: una parola che non dovevo dire, una svolta che dovevo prendere.",
		"Le gambe hanno smesso, ma i pensieri sono ancora là fuori, a ripercorrere la strada e a controllare ogni scelta come una guardia controlla le porte.",
		"Io mi sono {g:fermato|fermata}. La testa no. È ancora per strada, a decidere cose che ho già deciso.",
	},
	["und.rest_enter.w26.stillhour.002"] = {
		"resta {g:seduto|seduta} immobile, gli occhi nel vuoto, le labbra che ogni tanto si muovono appena, come se ripassasse una conversazione provando altre risposte.",
		"riposa con lo sguardo lontano, e a un certo punto scuote appena la testa, come se discutesse con qualcosa successo per strada.",
	},
	["und.rest_enter.w26.stillhour.003"] = {
		"Ripasso i conti a mente: quanto ho speso, quanto ho guadagnato, quanto ho perso da un buco in tasca. Il totale viene come sempre. Più o meno.",
		"Conto le monete a mente perché sto troppo bene per contarle in mano. Il risultato è 'qualcuna'. Basta così.",
	},
	["und.rest_enter.w26.stillhour.004"] = {
		"Non pensare a niente è più difficile di quanto sembri. Un volto incontrato per strada continua a tornare. Lo lascio sedere con me; sembra che anche lui voglia riposare.",
		"Provo a svuotare la testa e la faccia di uno sconosciuto incontrato per strada ci entra dritta. Va bene. Siediti, allora. C'è posto.",
	},
	["und.rest_enter.w26.stillhour.005"] = {
		"tira fuori un pezzo di carta, ci scrive tre parole, ne cancella due e lo rimette via con aria soddisfatta.",
		"annota qualcosa in un taccuino, lo guarda con la fronte aggrottata, aggiunge una riga e chiude la copertina come se la faccenda fosse sistemata.",
	},
	["und.rest_enter.w26.stillhour.006"] = {
		"Metà della gente in questa sala la fine l'ha già attraversata, ed è uscita dall'altra parte. In confronto, le mie preoccupazioni tornano a una misura ragionevole.",
		"È difficile fare un dramma di un piccolo guaio in una città dove la gente è sopravvissuta alla propria morte. Le mie preoccupazioni si siedono in silenzio, come il resto di me.",
	},
	["und.rest_enter.w26.stillhour.007"] = {
		"Fammi pensare. Anzi, fammi non pensare. Così va meglio.",
		"Silenzio, per favore. Sto facendo un pensiero, e vorrei che fosse l'ultimo per un bel po'.",
	},
	["und.rest_enter.w26.stillhour.008"] = {
		"Qui la luce non cambia mai, e così il riposo non ha bordi. Mi alzerò quando avrò finito, non quando me lo diranno le lampade.",
		"Quaggiù nessuna luce si allunga o si fa sottile. Senza quel richiamo non so da quanto sono qui, e scopro che non mi importa.",
	},
	["und.rest_enter.w26.stillhour.009"] = {
		"lascia che i pensieri arrivino uno dopo l'altro e se ne vadano allo stesso modo, come viandanti lungo l'anello: un cenno a ciascuno, nessuno trattenuto.",
		"guarda passare i propri pensieri come guarderebbe i passanti su un ponte: un'occhiata a ognuno, nessuna conversazione.",
	},
	["und.rest_enter.w26.stillhour.010"] = {
		"In tutto quel camminare ho imparato qualcosa. Scoprirò cosa quando sarà passato abbastanza tempo perché venga a galla.",
		"La strada appena fatta ha una lezione da dare; di solito ce l'ha. Se non mi muovo verrà su da sola. In questa città le cose fanno così.",
	},
	["und.rest_enter.w26.stillhour.011"] = {
		"comincia a pianificare la prossima commissione, si ferma a metà e decide, si vede, che il piano può aspettare in fila come tutti.",
		"si mette a contare le cose ancora da fare, arriva a quattro e rinuncia con una piccola alzata di spalle verso il soffitto.",
	},
	["und.rest_enter.w26.stillhour.012"] = {
		"Il riposo è quando la strada ti raggiunge. Le cose che là fuori non ho avuto tempo di sentire mi aspettano sulla panca, accanto a me.",
		"Finché camminavo non dovevo guardare niente di tutto questo. Adesso mi sono {g:fermato|fermata}, e tutto arriva e si siede, educato e paziente.",
		"Là fuori riuscivo a restare un passo avanti. Qui dentro mi viene dietro, prende il posto alla mia sinistra e aspetta che mi volti.",
	},
	["und.rest_enter.w26.stillhour.013"] = {
		"Avevo un piano per quello che c'era da fare dopo. L'ho dimenticato. Che meraviglia.",
		"Dovevo fare qualcosa. Se è importante, saprà dove trovarmi.",
	},
	["und.rest_enter.w26.stillhour.014"] = {
		"Ho ancora in testa un motivo sentito per strada. Quaggiù, senza niente di più forte, finalmente arriva in fondo e si spegne.",
		"Una melodia di là fuori mi è venuta dietro fin qui. La lascio finire. La città è abbastanza silenziosa da sentirne l'ultima nota.",
	},
	["und.rest_enter.w26.stillhour.015"] = {
		"chiude gli occhi per un lento conto fino a dieci, li riapre e trova la città esattamente dove l'aveva lasciata.",
		"abbassa le palpebre un istante, solo per smettere di guardare, e le rialza sulla stessa pietra paziente.",
	},
	["und.rest_enter.w26.stillhour.016"] = {
		"Un tempo riposare voleva dire dormire. Ora vuol dire questo: stare fermi mentre la mente fa ciò di cui il corpo non ha più bisogno. Ho fatto pace con lo scambio.",
		"Non mi stanco più come prima. Quello che si consuma è l'attenzione, il continuo leggere le facce dei vivi. Tra i Reietti posso metterla giù.",
	},
	["und.rest_enter.w26.stillhour.017"] = {
		"Tra i morti mi accorgo di quanto rumore fa un corpo vivo anche solo a stare seduto: lo scricchiolio della panca, il fruscio della stoffa, il continuo agitarsi. Provo a fare più piano e non ci riesco.",
		"Su questa panca nessun altro, più tardi, avrà bisogno di cena. È un pensiero stranamente amichevole: io l'ospite, loro i padroni di casa pazienti.",
	},
	["und.rest_enter.w26.stillhour.018"] = {
		"passa il pollice sul bordo della mappa, la piega e la mette via senza leggerla. Le direzioni possono aspettare.",
		"apre una mappa, la guarda senza vederla e la richiude. La strada ci sarà ancora, dopo.",
	},
	["und.rest_enter.w26.stillhour.019"] = {
		"si rigira tra le dita una piccola cosa, un sassolino raccolto chissà dove lungo la strada, come se contenesse tutto il viaggio.",
		"tira fuori un piccolo ricordo della strada, un bottone o un sasso, lo guarda a lungo e se lo rimette in tasca.",
	},
	["und.rest_enter.w26.stillhour.020"] = {
		"Datemi un momento. Sto mettendo via i pensieri.",
		"Un attimo. Lasciate che la testa raggiunga i piedi.",
	},
	["und.rest_enter.w26.stillhour.021"] = {
		"Buffo. Appena mi siedo, mi ricordo tutto quello che ho dimenticato di fare.",
		"Altro che testa sgombra. La mia è piena di strada.",
	},
	["und.rest_enter.w26.unclench.001"] = {
		"si ritrova il pugno serrato attorno a una cinghia e lo apre, dito dopo dito, finché la mano resta distesa sul ginocchio.",
		"lascia ricadere la mano dalla cinghia dello zaino, che stringeva da chissà quanto senza accorgersene.",
	},
	["und.rest_enter.w26.unclench.002"] = {
		"Ho tenuto le spalle all'altezza delle orecchie per tutta la strada. Me ne accorgo solo adesso, mentre scendono.",
		"Spalle giù. Non sapevo nemmeno che fossero su. Lo erano da miglia e miglia.",
	},
	["und.rest_enter.w26.unclench.003"] = {
		"allarga le dita, poi le richiude, poi le lascia penzolare, come chi controlla che le mani siano ancora sue.",
		"piega lentamente le dita fredde, mentre la rigidità se ne va dalle nocche poco a poco.",
		"preme i palmi ben aperti sulle cosce e li tiene lì finché il tremito si arrende.",
	},
	["und.rest_enter.w26.unclench.004"] = {
		"Ho un ronzio nelle orecchie che ci ha messo la strada. Quaggiù svanisce piano, come una campana che nessuno batte più.",
		"Le orecchie mi fischiano di tutti i rumori di là fuori. In questa quiete il fischio scola via, e torno a sentire la pietra.",
	},
	["und.rest_enter.w26.unclench.005"] = {
		"I piedi. Ah, i miei piedi. Qualcuno se li porti via e me ne porti di nuovi.",
		"Un po' di riposo per i piedi. Non chiedo altro. Solo per i piedi.",
		"Seduti. Subito. Prima che decidano le gambe al posto mio.",
	},
	["und.rest_enter.w26.unclench.006"] = {
		"scioglie la mascella, rimasta serrata a lungo come in attesa di un colpo mai arrivato.",
		"lascia che i denti si separino e la mascella si allenti, e l'ultima tensione della strada scivola via dal viso.",
	},
	["und.rest_enter.w26.unclench.007"] = {
		"Il muro dietro la schiena è freddo e non cede. Ci appoggio tutto il mio peso, come non farei mai con una persona.",
		"Do al muro tutto il mio peso. Lui lo prende senza commenti. Non sono molte le cose al mondo che lo fanno.",
	},
	["und.rest_enter.w26.unclench.008"] = {
		"posa lo zaino e resta lì un momento con le braccia che si sollevano appena, come se avessero dimenticato come si sta a mani vuote.",
		"lascia cadere lo zaino, e senza il suo peso le braccia salgono un po' per conto loro, disabituate a non portare niente.",
	},
	["und.rest_enter.w26.unclench.009"] = {
		"Adesso che può, arriva il dolore. Ha aspettato educatamente per tutta la strada, e ora vuole dire la sua.",
		"Finché camminavo non mi faceva male niente. Mi siedo, e ogni livido si fa avanti a presentarsi.",
		"Buffo come le botte della strada sappiano stare al loro posto. Nessuna si è lamentata finché non mi sono {g:fermato|fermata}.",
	},
	["und.rest_enter.w26.unclench.010"] = {
		"esce da una postura che teneva senza saperlo: il peso via dalle punte, giù sui talloni, le ginocchia morbide.",
		"sposta il peso indietro, via dalle punte dei piedi; la tensione di chi aspetta guai {g:lo|la} abbandona, e resta semplicemente in piedi.",
	},
	["und.rest_enter.w26.unclench.011"] = {
		"Le mani continuano a scivolare verso dove di solito arrivano i guai. Sinistra, destra, dietro. Guai non ce ne sono. Prima o poi lo capiranno.",
		"Ogni tanto la mano scivola alla cintura, pronta a qualcosa. Le dico che non c'è niente. Non mi ascolta, ma sta imparando.",
	},
	["und.rest_enter.w26.unclench.012"] = {
		"Quello che in me passa per muscolo si allenta un po'. I punti smettono di tirare. Tra i Reietti non devo tenermi insieme con tanta fatica.",
		"Fuori mi porto con attenzione, perché i vivi non fissino le cuciture. Qui lascio che le cuciture siano cuciture.",
	},
	["und.rest_enter.w26.unclench.013"] = {
		"si appoggia all'indietro e lascia la testa contro la pietra, consegnandone il peso al muro con un lungo, lento abbandono.",
		"piega la testa all'indietro contro una colonna e la lascia lì, pesante e incustodita.",
	},
	["und.rest_enter.w26.unclench.014"] = {
		"Ecco. Adesso posso posare tutto.",
		"Qui posso smettere di tenere duro. Bene.",
	},
	["und.rest_enter.w26.unclench.015"] = {
		"Le ginocchia hanno le loro opinioni sulla strada. Le lascio sfogare, in silenzio, mentre resto qui.",
		"Gambe rigide, un peso dietro gli occhi. Cose normali. Quaggiù ho il tempo di accorgermene.",
	},
	["und.rest_enter.w26.unclench.016"] = {
		"si inginocchia per allentare un laccio dello stivale troppo stretto, e il sollievo {g:gli|le} si legge chiaro in faccia.",
		"allenta uno stivale dal tallone, lo lascia infilato ma lento, e ci distende dentro le dita dei piedi.",
	},
	["und.rest_enter.w26.unclench.017"] = {
		"Ci vuole un po' per smettere di stare all'erta. La prontezza mi scola via piano, come acqua da un vaso incrinato.",
		"Stare in guardia è un'abitudine, e le abitudini se ne vanno adagio. Mi siedo e aspetto che questa si accorga di non servire.",
	},
	["und.rest_enter.w26.unclench.018"] = {
		"La mia faccia è rimasta in posizione 'non disturbare' così a lungo che si è incastrata. La lascerò scivolare via da sola.",
		"Ho guardato storto gli sconosciuti per tutta la strada. Qui, senza nessuno che lo meriti, la fronte finalmente si arrende.",
	},
	["und.rest_enter.w26.unclench.019"] = {
		"Ah. Era da un pezzo che le spalle non stavano così al loro posto.",
		"Calma. Qui dentro nessuno ha bisogno di un pugno chiuso.",
	},
	["und.subzone_enter.w26.apoth.001"] = {
		"trova due speziali della Royal Apothecary Society che tengono una fiala alzata verso la luce verde, discutendo a mezza voce se il giallo sia della sfumatura giusta.",
		"rallenta vicino a un banco dove una coppia di speziali inclina avanti e indietro un campione sotto una lampada, in disaccordo sul colore coi toni precisi e gelidi dei vecchi colleghi.",
		"sorprende nell'Apothecarium una discussione condotta solo a bisbigli: uno speziale dice ambra, l'altro dice paglia, e il campione in questione continua a scurirsi mentre decidono.",
	},
	["und.subzone_enter.w26.apoth.002"] = {
		"Le porte dell'Apothecarium restano chiuse, e capisco presto perché: su un banco si pesa una polvere in grani così fini che uno spiffero dal corridoio spazzerebbe via ore di lavoro.",
		"Uno speziale pesa un pizzico di polvere grigia su una bilancia coi piatti grandi come monete, e si irrigidisce quando entro. Chiudo la porta alle mie spalle con estrema delicatezza.",
		"Piccole bilance d'ottone su ogni tavolo, e a una di esse uno speziale che ripara il piatto con la mano a coppa. Qui dentro la cosa peggiore che un ospite possa portare è un soffio d'aria.",
	},
	["und.subzone_enter.w26.apoth.003"] = {
		"passa accanto a un aiutante dell'Apothecarium che strofina un grande tino di rame con sabbia e un liquido che frigge al contatto, il cappuccio calato, insistendo sullo stesso punto finché non brilla.",
		"scivola oltre un aiutante incappucciato piegato dentro un tino, intento a raschiarne il fondo con sabbia e qualcosa che sibila piano, la spazzola che gira con la pazienza di uno sguattero.",
		"schiva una pozza che si allarga da un tino in pulizia nell'Apothecarium; l'aiutante al lavoro non alza gli occhi, si limita a scostare col piede la sabbia bagnata dagli stivali di chi passa.",
	},
	["und.subzone_enter.w26.apoth.004"] = {
		"Io resto qui vicino alla porta. Vicino alla porta non si rovescia mai niente.",
		"Non fate caso a me. Sono qui solo per guardare, a rispettosa distanza, vicino all'uscita.",
	},
	["und.subzone_enter.w26.apoth.005"] = {
		"Le etichette dell'Apothecarium usano i vecchi segni dei chimici di Lordaeron, gli stessi che un erborista di villaggio a Brill avrebbe tracciato col gesso su un vaso. Il lavoro è cambiato. La calligrafia no.",
		"Riconosco i simboli su queste bottiglie: l'abbreviazione comune degli speziali del regno dei vivi, per un pizzico, una dramma, un'ebollizione. Ora la usano per cose che nessun guaritore di villaggio ha mai preparato.",
		"C'è qualcosa di casalingo nella notazione di qui, gli stessi segni stentati che si vedevano in qualunque bottega di speziale della vecchia Lordaeron. Rende più difficile guardare ciò che preparano, non più facile.",
	},
	["und.subzone_enter.w26.apoth.006"] = {
		"Nell'Apothecarium dei discorsi su una nuova piaga si sente solo un bisbiglio, e chi bisbiglia tace quando passa uno speziale della Society. Poi ricomincia, un po' più piano.",
		"Fra due aiutanti colgo una parola, piaga, poi uno speziale anziano gira l'angolo ed entrambi si ritrovano improvvisamente assorti a sciacquare vetri.",
		"Qui le voci vivono negli angoli: qualcosa di nuovo, qualcosa per il Flagello, o per qualcun altro. Nessuno lo dice apertamente, e i capi banco si assicurano che resti così.",
	},
	["und.subzone_enter.w26.apoth.007"] = {
		"Gli stessi banchi dell'Apothecarium sfornano rimedi e veleni, a volte dalla stessa pentola, a un'ora di distanza. L'unica differenza che vedo è il colore del tappo.",
		"Un tavolo qui prepara pozioni curative; quello accanto qualcosa che nessuno berrebbe due volte. Gli speziali passano dall'uno all'altro senza cambiare guanti né espressione.",
		"Rimedio o veleno, il lavoro sembra identico: lo stesso versare attento, lo stesso mescolare, la stessa etichetta con la stessa grafia. L'intenzione è l'unico ingrediente che non vedo.",
	},
	["und.subzone_enter.w26.apoth.008"] = {
		"sente uno scricchiolio regolare venire da un mortaio in un angolo dell'Apothecarium, getta un'occhiata da quella parte, e decide di non chiedere cosa stiano macinando.",
		"si accorge di una macinatura secca al banco accanto, un pestello che riduce in polvere qualcosa di friabile, e tiene lo sguardo ostinatamente fisso sul muro di fronte.",
		"ascolta uno speziale pestare qualcosa in una ciotola di pietra con colpi lenti e uguali; qualunque cosa sia, crepita come un rametto, e preferisce non guardare più da vicino.",
	},
	["und.subzone_enter.w26.apoth.009"] = {
		"Fu l'alchimia a mettere nel grano la piaga che mi ha ucciso. Nell'Apothecarium la Society intende rispondere al Flagello con un'alchimia tutta sua. Cerco di trovarlo giusto.",
		"La piaga che svuotò Lordaeron cominciò in fiale e sacchi di grano. Sto fra le fiale della Society e mi ripeto che queste puntano dall'altra parte.",
	},
	["und.subzone_enter.w26.apoth.010"] = {
		"Gli antidoti hanno un'etichetta di un altro colore? Lo chiedo per la mia tranquillità.",
		"Qual è la cura, fra tutte queste? Giusto per sapere verso quale correre.",
	},
	["und.subzone_enter.w26.apoth.011"] = {
		"nota che il grembiule di cuoio di uno speziale al banco più vicino è crivellato di piccoli buchi bruciati, ognuno rattoppato con un quadratino di pelle ordinato.",
		"scorge un grembiule appeso a un gancio dell'Apothecarium così punteggiato di bruciature e toppe da sembrare trapuntato; il padrone ne indossa uno più nuovo, già segnato.",
		"dà un'occhiata ai guanti di uno speziale che passa: macchiati fino al polso di una dozzina di colori, rammendati sulla punta delle dita, il cuoio consumato a chiazze.",
	},
	["und.subzone_enter.w26.apoth.012"] = {
		"Una tavola dell'Apothecarium è piena di falene appuntate in file ordinate, ognuna col suo cartellino di carta. Quaggiù perfino gli insetti di Tirisfal finiscono in catalogo.",
		"Qualcuno tiene una raccolta di scarabei e falene su un pannello di sughero, etichettati con una grafia minuscola. Non tutto nell'Apothecarium è sinistro; certe cose sono solo molto meticolose.",
	},
	["und.subzone_enter.w26.apoth.013"] = {
		"fa posto a un facchino orco che posa una cassa di erbe secche sulla soglia dell'Apothecarium, si fa firmare la ricevuta e se ne va più svelto di come è arrivato, pulendosi le mani sui calzoni.",
		"tiene d'occhio un portatore tauren che consegna sacchi di radici delle Barrens al banco di uno speziale, accetta un cenno come pagamento ed esce dalla stanza a ritroso, senza mai voltarsi del tutto.",
		"incontra sulla porta dell'Apothecarium un corriere troll che consegna un fascio d'erbe, rifiuta l'invito a entrare con un largo sorriso cortese e sparisce prima che l'inchiostro della ricevuta si sia asciugato.",
	},
	["und.subzone_enter.w26.apoth.014"] = {
		"Un filtro dell'Apothecarium gocciola in un becher, lento come un orologio: una perla, una lunga pausa, un'altra. Qualcuno deve sapere con esattezza quante gocce fanno un giorno di lavoro.",
		"Nel mormorio dei banchi continuo a sentire un solo suono, una goccia che cade da un filtro nel vetro, regolare come un conto che non tocca a me tenere. Perdo il filo a quaranta.",
		"Il lavoro più lento qui è un gocciolio: un cono di stoffa sopra una fiasca, una perla per volta che filtra. Lo speziale accanto ha un libro aperto e non sembra curarsi dell'attesa.",
	},
	["und.subzone_enter.w26.apoth.015"] = {
		"Se qualcosa qui dentro mi soffia contro, me ne vado, e non chiederò se era la pentola.",
		"La prima cosa che gorgoglia nella mia direzione, sparisco. Senza offesa per le bolle.",
	},
	["und.subzone_enter.w26.apoth.016"] = {
		"nota una vasca di pietra con acqua pulita appena dentro l'Apothecarium, un mestolo sul bordo e un panno piegato accanto, per chi si schizza addosso qualcosa.",
		"scorge una vasca d'acqua fresca vicino all'ingresso dell'Apothecarium, l'unica acqua limpida in vista, con un cartello sopra a lettere chiare: prima sciacquare, poi riferire.",
		"vede un aiutante immergere un avambraccio nella vasca di risciacquo accanto alla porta dell'Apothecarium, tenerlo giù a lungo, poi asciugarlo e tornare al banco senza una parola.",
	},
	["und.subzone_enter.w26.apoth.017"] = {
		"Dei pozzi nel soffitto dell'Apothecarium tirano via i fumi verso l'alto, verso le rovine di sopra. Lassù a Tirisfal, immagino, c'è un pezzo di terra che ha un odore molto strano.",
		"Le prese d'aria qui risucchiano i vapori verso l'alto con un sospiro debole e senza fine. Qualunque cosa cucini la Society, il cortile del vecchio palazzo si prende gli avanzi.",
	},
	["und.subzone_enter.w26.apoth.018"] = {
		"Gli speziali guardano un visitatore vivo con un interesse cortese e misurato, come un fornaio guarda un sacco di buona farina. Io continuo a camminare.",
		"Essere vivi nell'Apothecarium mi frutta più attenzione di quanta ne vorrei: uno sguardo da ogni banco, breve e professionale, come un sarto che indovina una taglia.",
	},
	["und.subzone_enter.w26.magicq.001"] = {
		"guarda un apprendista del Magic Quarter evocare una pagnottella, aggrottare la fronte davanti alla crosta e dissolverla nel nulla per ricominciare.",
		"vede un giovane mago alzare verso la luce una pagnotta evocata, giudicarla storta e lasciarla svanire dal palmo, mentre il maestro tace del tutto.",
		"assiste mentre una studentessa di magia fa comparire una coppa d'acqua, la annusa e la lascia svanire, col maestro accanto che già indica il pavimento per un altro tentativo.",
	},
	["und.subzone_enter.w26.magicq.002"] = {
		"Maghi e stregoni si dividono il Magic Quarter e poco altro. Ognuno tiene il suo lato della sala, come due famiglie a un funerale che nessuno ha mai presentato.",
		"Due arti sotto la stessa volta. I maghi camminano a sinistra, gli stregoni a destra, e il centro del pavimento resta stranamente vuoto.",
		"Nessuno ha tracciato una riga in mezzo al Magic Quarter, ma tutti camminano come se ci fosse: vesti di un taglio da questa parte, vesti di un altro da quella.",
	},
	["und.subzone_enter.w26.magicq.003"] = {
		"passa accanto a un imp appollaiato su una ringhiera del Magic Quarter, che commenta ogni passante con una voce da bollitore sul fuoco.",
		"si becca gli sberleffi di un imp accovacciato su una sporgenza fuori dalla porta di uno stregone: la bestiola ha un'opinione sui suoi stivali, e la condivide.",
	},
	["und.subzone_enter.w26.magicq.004"] = {
		"Il pavimento del Magic Quarter è un palinsesto di cerchi di gesso, mezzi cancellati e ridisegnati, coi cerchi vecchi che traspaiono sotto i nuovi come vene.",
		"Cerchi di gesso ovunque sotto i piedi: alcuni netti e freschi, altri poco più che fantasmi nella grana della pietra. Qui nessuno sembra mai finire di pulire il pavimento.",
		"Su una sola lastra conto tre cerchi disegnati uno sull'altro, ognuno di una mano diversa, ognuno mezzo sbiadito. Il pavimento del Magic Quarter è un quaderno che nessuno butta.",
	},
	["und.subzone_enter.w26.magicq.005"] = {
		"Attenti a dove mettete i piedi. Certi segni di gesso hanno l'aria di essere ancora svegli.",
		"Io i cerchi li giro attorno, grazie. Non ho nessuna voglia di scoprire a cosa servono.",
	},
	["und.subzone_enter.w26.magicq.006"] = {
		"Uno dei vecchi maghi del Magic Quarter, mi dicono, aveva le sue stanze a Dalaran prima della piaga. Ordina ancora i libri come faceva il Kirin Tor, e non lascia che nessuno li sposti.",
		"Una guardia dice che metà delle vesti grigie di qui hanno studiato col Kirin Tor, quando Dalaran era intera e Lordaeron aveva un re. Insegnano come chi cita una scuola che non c'è più.",
		"Si mormora che alcuni maestri del Magic Quarter si siano formati a Dalaran, a pochi giorni di cavallo dalla capitale, quando andarci era ancora un viaggio piacevole.",
	},
	["und.subzone_enter.w26.magicq.007"] = {
		"vede una studentessa copiare i segni incisi su un muro del Magic Quarter alla luce fioca della punta del suo stesso dito, un bagliore che saltella lungo le righe mentre legge.",
		"trova un allievo rannicchiato contro un pilastro, che trascrive vecchie figure scolpite alla luce di una fiammella tenuta fra pollice e indice, un foglio in bilico su un ginocchio.",
	},
	["und.subzone_enter.w26.magicq.008"] = {
		"Ogni tanto un tonfo morbido d'aria spostata attraversa il Magic Quarter, come una porta che si chiude in un'altra stanza. Nessuno si volta nemmeno.",
		"Dietro un pilastro l'aria schiocca, un piccolo colpo sordo, e un mago se n'è andato oppure è arrivato. Gli altri continuano a leggere.",
		"Il Magic Quarter ha una sua punteggiatura: uno schiocco attutito ogni tanto, un mago che entra o esce dal nulla. Sono {g:l'unico|l'unica} a sobbalzare.",
	},
	["und.subzone_enter.w26.magicq.009"] = {
		"sfila davanti a un voidwalker che aspetta fuori dalla porta di un maestro del Magic Quarter, curvo e paziente come un servitore col cappotto del padrone sul braccio.",
		"nota un voidwalker sospeso vicino a una soglia, le braccia incrociate sulla sua mole cupa, il ritratto di un lacchè a cui è stato detto di aspettare e che intende aspettare per sempre.",
		"scivola accanto a un voidwalker parcheggiato contro il muro del Magic Quarter; quello gira la testa senza volto per seguirne il passo un tratto, poi perde interesse.",
	},
	["und.subzone_enter.w26.magicq.010"] = {
		"Tutti che borbottano da soli, e per una volta nessuno lo trova strano.",
		"Magic Quarter. Se qui parli da solo, ti mimetizzi alla perfezione.",
		"Sento un ronzio attraverso gli stivali. È normale, o bisogna avvisare qualcuno?",
	},
	["und.subzone_enter.w26.magicq.011"] = {
		"Certi tratti della pietra del Magic Quarter sono tiepidi al tatto, in una città dove ogni muro è freddo. Lì si è fatto esercizio di qualcosa, e la pietra non l'ha ancora lasciato andare.",
		"Appoggio una mano a un pilastro e la ritiro: la pietra è tiepida, qui e in nessun altro punto della sala. Lavoro avanzato, le ore di pratica di qualcuno assorbite nella roccia.",
	},
	["und.subzone_enter.w26.magicq.012"] = {
		"Gli stregoni del Magic Quarter mi guardano un istante di troppo, come se potessero leggere la negromanzia che mi ha rialzato, firmata in fondo alla pagina.",
		"Qui c'è chi studia proprio le arti che mi hanno trascinato fuori dalla tomba. Quando gli occhi di una figura in tunica si posano sulle mie cuciture, non so se sia compassione o interesse di mestiere.",
	},
	["und.subzone_enter.w26.magicq.013"] = {
		"rallenta mentre un maestro del Magic Quarter corregge il gesto di un allievo, prendendogli il polso grigio fra due dita e girandolo di un niente.",
		"ascolta un precettore di magia interrompere una recitazione con la mano alzata, ripetere piano una sola sillaba e aspettare che l'allievo la ridica finché la vocale non esce giusta.",
	},
	["und.subzone_enter.w26.magicq.014"] = {
		"Un cartello accanto alla porta di un maestro del Magic Quarter chiede ai visitatori, in due lingue, di non bussare durante le dimostrazioni. La porta di fianco è stata sostituita almeno una volta.",
		"Qualcuno ha inchiodato un avviso a una porta: non bussare durante la lezione. La bruciatura attorno allo stipite fa pensare che la regola sia venuta dopo la lezione, non prima.",
		"La porta più nuova del Magic Quarter è quella con l'avviso gentile. Posso immaginare perché sia la più nuova.",
	},
	["und.subzone_enter.w26.magicq.015"] = {
		"si ferma sotto una volta del Magic Quarter dove deboli simboli sono stati incisi nelle chiavi di volta, alcuni ancora tenuemente accesi, altri spenti da tempo e pieni di polvere.",
		"alza lo sguardo agli archi del Magic Quarter, dove segni scolpiti corrono lungo ogni costolone, e qualcuno brilla ancora da dentro come brace sotto la cenere.",
	},
	["und.subzone_enter.w26.magicq.016"] = {
		"Tanti libri, e nemmeno uno che oserei aprire qui dentro.",
		"Ogni tunica di questo quartiere ha un libro sottobraccio. Io ho una mappa. Mi sento fuori posto.",
		"Silenzioso, indaffarato e vagamente bruciacchiato. Il Magic Quarter è proprio come lo immaginavo.",
	},
	["und.subzone_enter.w26.magicq.017"] = {
		"Nel Magic Quarter un mago reietto e un apprendista troll litigano su uno schema, picchiettando entrambi la stessa riga, entrambi sicurissimi. Lo studio rende tutti strani vicini.",
		"Vicino a un leggio un orco con una tunica in prestito ascolta uno studioso reietto spiegare qualcosa col gesso. Non sono d'accordo; e non smettono. Sembra quasi amicizia.",
	},
	["und.subzone_enter.w26.magicq.018"] = {
		"si scosta per lasciar passare un mago del Magic Quarter che spazza via dalle lastre una brina sottile, anche se nella sala nient'altro è tanto freddo da gelare.",
		"scavalca una chiazza di brina che luccica sul pavimento del Magic Quarter, dove l'esercizio di un allievo è andato fuori bersaglio; un mago più anziano la sta già raschiando col bordo di una lavagnetta.",
		"gira attorno a un apprendista armato di scopa che ripulisce un mucchietto di brina da sotto un leggio, borbottando come se la colpa fosse della brina.",
	},
	["und.subzone_enter.w26.magicq.019"] = {
		"Quasi tutte le vesti del Magic Quarter sono state tagliate per corpi vivi e poi aggiustate: strette sulle costole, appuntate alla spalla, le maniche rimboccate. Abiti sopravvissuti alla vita per cui erano fatti.",
		"Guardando bene le vesti degli studiosi si vedono le vecchie cuciture allargate e poi ristrette. Qualcuno le aveva cucite per un mago vivo. Lo stesso mago le porta ancora, più strette adesso.",
		"Belle vesti nel Magic Quarter, e quasi tutte rifatte: una pince in vita, una piega al colletto. La buona stoffa, a quanto pare, regge alla morte del padrone meglio del padrone.",
	},
	["und.subzone_enter.w26.roguesq.001"] = {
		"scorre con lo sguardo uno scaffale di cassette malconce nel Rogues' Quarter, ogni serratura circondata da graffi sottili, e una scatta aperta fra le mani di un allievo proprio mentre passa.",
		"considera una fila di cofanetti di ferro allineati come pagnotte sulla rastrelliera di un fornaio, tutti segnati attorno alla serratura, e un giovane ladro che ne lavora uno con due grimaldelli sottili e l'aria assente.",
		"osserva a un tavolo del Rogues' Quarter un maestro che posa una serratura davanti a un allievo, capovolge una piccola clessidra e aspetta.",
	},
	["und.subzone_enter.w26.roguesq.002"] = {
		"Nel Rogues' Quarter le lampade pendono basse e lontane fra loro, messe in modo che gli angoli restino al buio. Qualcuno ha scelto ognuna di quelle ombre.",
		"Qui nessuno si è dimenticato di illuminare gli angoli. I bracci delle lampade sono disposti in modo che il buio si raccolga proprio dove uno vorrebbe mettersi.",
		"Nel resto della città le ombre capitano. Nel Rogues' Quarter sembrano sistemate, come i mobili.",
	},
	["und.subzone_enter.w26.roguesq.003"] = {
		"Gli stivali mi scricchiolano sul pavimento del Rogues' Quarter. C'è della graniglia sparsa, fine e uniforme. Nessuno la spazza, e sospetto che sia proprio quello lo scopo: nessuno entra senza farsi sentire.",
		"Un velo di graniglia copre le lastre, e ogni mio passo suona come una confessione. Chi vive qui, chissà come, non fa nessun rumore.",
	},
	["und.subzone_enter.w26.roguesq.004"] = {
		"vede una figura incappucciata staccarsi da un muro del Rogues' Quarter al suo avvicinarsi e allontanarsi dall'altra parte, senza fretta, come se un turno di guardia fosse appena passato di mano.",
		"nota una sagoma in una soglia uscire, confondersi coi passanti e sparire due passi dopo; la soglia alle sue spalle è già occupata da qualcun altro.",
	},
	["und.subzone_enter.w26.roguesq.005"] = {
		"Nessuno mi segue. Ho controllato due volte. È questo che mi inquieta.",
		"Se qualcuno qui mi cerca, di sicuro sa già dove sto andando.",
		"Che bel silenzio in questo quartiere. Di quelli che ascoltano.",
	},
	["und.subzone_enter.w26.roguesq.006"] = {
		"Nel Rogues' Quarter tutti stanno con un muro alle spalle. Dopo un minuto qui lo faccio anch'io, e non l'ho deciso.",
		"Mi accorgo che in questo quartiere nessuno resta allo scoperto. Ogni schiena ha una pietra dietro. Al secondo angolo, anche la mia.",
		"Non c'è nessun cartello, ma tutto il quartiere rispetta la regola: spalle al muro, occhi sulla sala. Il corpo la impara prima che la mente sia d'accordo.",
	},
	["und.subzone_enter.w26.roguesq.007"] = {
		"guarda due allievi del Rogues' Quarter battersi con coltelli di legno, così veloci e silenziosi che l'unico suono è il tocco sordo del legno su una manica di cuoio.",
		"resta a guardare due ladri che si scambiano finte con coltelli d'allenamento spuntati; ogni colpo andato a segno è salutato da un cenno, mai da una parola, e si rimettono in guardia come se niente fosse.",
	},
	["und.subzone_enter.w26.roguesq.008"] = {
		"Se le voci sono vere, alcune delle ombre del Rogues' Quarter facevano questo stesso lavoro per la corte di Terenas, ascoltando alle porte di un palazzo ancora vivo.",
		"Si mormora che le spie del vecchio re siano ancora quaggiù, morte adesso, con le loro abitudini di sempre. Servivano la corona di Lordaeron, e ora servono chi siede nella sua cantina.",
		"Un mercante sostiene che metà dei maestri di questo quartiere abbiano imparato il mestiere al servizio della corona di Lordaeron. Vero o no, si muovono come chi un tempo aveva un palazzo da infestare.",
	},
	["und.subzone_enter.w26.roguesq.009"] = {
		"incrocia un maestro di ladri che fa camminare una moneta sulle nocche di una mano grigia mentre parla a un allievo, senza mai abbassare gli occhi.",
		"vede una moneta danzare sulle nocche di un maestro del Rogues' Quarter, sparire e ricomparire nella tasca dell'allievo; l'allievo controlla, due volte.",
	},
	["und.subzone_enter.w26.roguesq.010"] = {
		"Qui i maestri parlano per frasi brevi, e metà sono gesti: un colpetto sul polso, due dita alzate, un palmo girato verso il basso. Intere lezioni passano senza una parola.",
		"Una conversazione, nel Rogues' Quarter, può essere due colpetti di dito e una piega della testa. Credo di averne colta una. Non giurerei su cosa dicesse.",
	},
	["und.subzone_enter.w26.roguesq.011"] = {
		"Fra i vivi sono troppo {g:silenzioso|silenziosa}, troppo immobile. Nel Rogues' Quarter non sono difetti. Sono le prime due lezioni, e le conoscevo già entrando.",
		"Un corpo che non si agita, non scricchiola, non ha bisogno di spostare il peso. Lassù nel mondo mette a disagio. Quaggiù un maestro mi lancia un'occhiata di approvazione.",
	},
	["und.subzone_enter.w26.roguesq.012"] = {
		"distingue una fila di pioli nel Rogues' Quarter carichi di mantelli tutti dello stesso colore cupo e spento, come se l'intero quartiere si fosse messo d'accordo su un'unica tinta per non farsi vedere.",
		"costeggia una rastrelliera di mantelli col cappuccio appesi vicino alla nicchia di un maestro, tutti dello stesso nero fangoso, con gli orli scuriti dalla sporcizia dei canali.",
	},
	["und.subzone_enter.w26.roguesq.013"] = {
		"Passo e basta. Piano. Niente da rubare, niente da vendere.",
		"Non fate caso a me. Sono la borsa meno interessante di tutto il quartiere.",
	},
	["und.subzone_enter.w26.roguesq.014"] = {
		"Fuori dalla vista, in un angolo del Rogues' Quarter, qualcuno mescola un mazzo di carte, ancora e ancora, e il fruscio non si ferma mai abbastanza da distribuire una mano.",
		"Continuo a sentire carte: il sussurro di un mazzo tagliato e mescolato dietro un pilastro. Non diventa mai una partita. Sono solo mani che si tengono in esercizio.",
		"Un frullo di carte mi accompagna lungo la sala, sempre dalla nicchia accanto. Quando guardo, al tavolo non c'è nessuno.",
	},
	["und.subzone_enter.w26.roguesq.015"] = {
		"scorge una piccola lastra di metallo lucidato fissata in alto, in un angolo del Rogues' Quarter, inclinata in modo che chi sta sotto veda oltre la curva senza sporgersi.",
		"nota piccoli specchi d'acciaio opaco fissati alle svolte dei passaggi del Rogues' Quarter, e in uno di questi un paio d'occhi luminosi che sbattono le palpebre e spariscono.",
	},
	["und.subzone_enter.w26.roguesq.016"] = {
		"Un fantoccio d'allenamento del Rogues' Quarter indossa un'intera armatura vecchia, ed è forato solo alle giunture: l'ascella, il dietro del ginocchio, la fessura sotto l'elmo. Una lezione su dove finisce l'armatura.",
		"Il fantoccio qui non è malconcio dappertutto come quelli del War Quarter. La vecchia armatura è intatta, tranne piccoli fori ordinati dove le piastre si incontrano.",
		"Qualcuno ha dipinto sottili anelli bianchi sulle giunture di un fantoccio. Dentro ogni anello la tela è consumata; fuori, nemmeno un segno.",
	},
	["und.subzone_enter.w26.roguesq.017"] = {
		"indugia ai margini della penombra del Rogues' Quarter, dove un Reietto solitario siede su un gradino e unge un paio di guanti con lenta cura, l'unico nei paraggi che non sorveglia nessuno.",
		"fa una pausa accanto a una figura appollaiata su una cassa, che rammenda a tentoni la fodera di un cappuccio nel quasi buio, l'ago che entra ed esce senza uno sguardo.",
	},
	["und.subzone_enter.w26.roguesq.018"] = {
		"In questo quartiere ogni soglia sembra occupata. Le affittano un tanto all'ora?",
		"Quanta gente ferma sulle soglie. C'è una lista d'attesa per quelle buone?",
	},
	["und.subzone_enter.w26.roguesq.019"] = {
		"Nel Rogues' Quarter nessuno pronuncia un nome ad alta voce. Sento 'tu', 'quello là', 'l'amico vicino al canale'. I nomi sono l'unica cosa che qui nessuno regala.",
		"Ascolta abbastanza a lungo in questo quartiere e ti accorgi di cosa manca: i nomi. La gente è 'lui', 'lo spilungone', 'il tuo uomo'. Un nome, qui, si paga.",
		"Perfino i saluti, nel Rogues' Quarter, arrivano senza nome. Un cenno, un 'ancora tu', e la conversazione comincia come se entrambi avessero deciso di dimenticare chi è l'altro.",
	},
	["und.subzone_enter.w26.roguesq.020"] = {
		"sente un fischio basso attraversare il Rogues' Quarter da un capo all'altro, due note, a cui ne rispondono altre due da un altro punto, e poi più niente.",
		"coglie un fischio leggero di due note che passa da una nicchia all'altra, ripreso e consegnato oltre come un messaggio di mano in mano, finché si spegne dietro l'arco successivo.",
	},
	["und.subzone_enter.w26.royalq.001"] = {
		"attraversa un pavimento di vecchie piastrelle nel Royal Quarter dove lo stemma di Lordaeron è ancora inserito nel disegno, consumato al centro fino a un pallido fantasma dai piedi dei morti.",
		"cammina sullo stemma intarsiato del vecchio regno, mezzo cancellato, la corona e la cornice tenui come una filigrana; le guardie del Royal Quarter ci passano sopra senza abbassare gli occhi.",
		"calpesta un emblema reale incastonato nelle lastre, i colori svaniti da tempo, solo il contorno della corona rimasto dove ogni visitatore del Royal Quarter è costretto a passarci sopra.",
	},
	["und.subzone_enter.w26.royalq.002"] = {
		"Sulle panche del Royal Quarter aspettano i postulanti, Reietti per lo più, carte piegate in grembo. Nessuno parla. Nessuno sembra aspettarsi una risposta a breve, e nessuno se ne va.",
		"Una fila di panche lungo il muro, e su di esse una fila di Reietti con lettere piegate, immobili come la pietra. La corte, a quanto pare, ha ancora le sue anticamere.",
		"Passo accanto ai postulanti: una fila di morti con le loro richieste arrotolate strette, i bordi ammorbiditi dal tanto maneggiarle. Per quanto abbiano già atteso, sembrano pronti ad attendere ancora un po'.",
	},
	["und.subzone_enter.w26.royalq.003"] = {
		"si fa da parte mentre una banshee attraversa la sala del Royal Quarter sospesa a un palmo dal pavimento, con una nota sottile e senza parole che le va dietro come lo strascico di un abito.",
		"sente il gelo di una banshee che {g:gli|le} passa accanto nel Royal Quarter, pallida e presente a metà, mentre canticchia qualcosa di troppo basso per essere una melodia; le guardie non girano la testa.",
	},
	["und.subzone_enter.w26.royalq.004"] = {
		"Oltre queste sale, si mormora, il signore del terrore Varimathras tiene il suo posto al fianco della regina. Nel Royal Quarter pronunciano il suo nome come si gira attorno a un buco nel pavimento.",
		"Varimathras. Sento il nome una volta sola nel Royal Quarter, da una guardia all'altra, sottovoce, e poi il discorso cambia come se gli avessero chiuso una porta in faccia.",
		"La corte ha un signore del terrore al suo servizio, dicono i sussurri. In questo quartiere nessuno lo dice ad alta voce; dicono 'lui', e lanciano un'occhiata alle porte interne.",
	},
	["und.subzone_enter.w26.royalq.005"] = {
		"Abbasso la voce. Non si sa mai che arrivi fin là dentro.",
		"Passi leggeri, parole brevi. Questo non è un quartiere da chiacchiere.",
	},
	["und.subzone_enter.w26.royalq.006"] = {
		"passa davanti a un impiegato seduto a uno scrittoio stretto sotto gli archi del Royal Quarter, che alza gli occhi, scrive una sola riga in un registro e posa la penna fino al visitatore seguente.",
		"nota uno scrivano del Royal Quarter annotare qualcosa in un libretto sottile al suo passaggio, senza fare domande e senza una parola di spiegazione.",
		"si attira un'occhiata da un impiegato appollaiato dietro uno scrittoio ai margini del Royal Quarter, e sente il graffio di una penna che registra, si presume, che qualcuno è entrato.",
	},
	["und.subzone_enter.w26.royalq.007"] = {
		"Sopra tutto questo, in qualche punto, c'è la sala del trono dove Terenas morì per mano del figlio. La nuova corte siede sotto la vecchia, come una radice che ha continuato a crescere sotto un albero abbattuto.",
		"Lassù, fra le rovine, c'è la sala dove Arthas tornò a casa e uccise il padre. Quaggiù un'altra corona tiene corte, nel profondo sotto la vecchia, nelle cantine dello stesso palazzo.",
		"Il Royal Quarter è costruito sotto le ossa di un palazzo. Il re dei vivi cadde lassù; la regina dei morti regna quaggiù. Le stesse pietre, a pochi piani di distanza.",
	},
	["und.subzone_enter.w26.royalq.008"] = {
		"assiste a un cambio della guardia nel Royal Quarter fatto senza un solo ordine: una sentinella entra, una esce, e il posto non resta vuoto nemmeno per un istante.",
		"vede due guardie del Royal Quarter scambiarsi di posto davanti a una soglia in perfetto silenzio, un mezzo passo, una giravolta, e quella smontata se ne va come se quel posto non l'avesse mai occupato.",
		"si imbatte nel cambio della guardia del Royal Quarter: nessuna parola, nessun saluto, solo una figura in armatura che scivola nello spazio lasciato da un'altra, liscia come un chiavistello nel suo alloggio.",
	},
	["und.subzone_enter.w26.royalq.009"] = {
		"Il quartiere della nostra regina. Non ho bisogno di vederla per sentire che la città ha un centro, e che quel centro è a pochi passi da me.",
		"Il Royal Quarter. Lei ci ha liberati, e qui custodisce quella libertà. Senza volerlo, cammino un po' più dritto.",
	},
	["und.subzone_enter.w26.royalq.010"] = {
		"Il ferro battuto del Royal Quarter è il migliore della città: punte arricciate come spine lungo ogni ringhiera, e ogni punta limata affilata, come se l'ornamento si aspettasse di servire.",
		"Qui perfino le ringhiere sono fatte per avvertire. Il ferro nero si attorce in uncini e barbe, bello e un po' troppo appuntito, quel genere di bellezza che ti tiene a distanza.",
		"Mi fermo a guardare una ringhiera del Royal Quarter: spine forgiate, foglie ricurve di ferro, e fra loro punte capaci di tracciare una riga su un dito. Non ci provo.",
	},
	["und.subzone_enter.w26.royalq.011"] = {
		"Buone maniere, adesso. Qualunque cosa pensi il Capoguerra di questa corte, ci sono ospite.",
		"Thrall ha stretto il patto; io lo rispetto. Spalle dritte, bocca chiusa.",
	},
	["und.subzone_enter.w26.royalq.012"] = {
		"si scosta per un corriere che attraversa di fretta il Royal Quarter con una borsa di lettere sigillate con ceralacca nera; le guardie si aprono per lui e si richiudono senza perdere la loro immobilità.",
		"osserva un messaggero reietto superare le sentinelle del Royal Quarter quasi di corsa, un pugno di dispacci sigillati stretto al petto, senza che nessuno lo fermi né gli chieda niente.",
		"viene {g:superato|superata} da un corriere diretto verso l'interno con lettere dal sigillo nero, che rallenta a un passo dignitoso proprio davanti alle guardie e riprende ad affrettarsi appena le ha oltrepassate.",
	},
	["und.subzone_enter.w26.royalq.013"] = {
		"I pavimenti del Royal Quarter sono gli unici puliti della città. Qualcuno li lava, e non l'ho mai colto sul fatto.",
		"Non una macchia, non una pozzanghera, non un brandello di stoffa: il Royal Quarter è tenuto come la sala di un palazzo, da servitori che spariscono appena qualcuno guarda.",
		"Ovunque a Undercity il pavimento racconta chi è passato. Nel Royal Quarter non racconta proprio niente. Qualcuno se ne occupa, di continuo.",
	},
	["und.subzone_enter.w26.royalq.014"] = {
		"Un tempo era generale dei ranger di Quel'Thalas. Mi sorprendo a cercare qualcosa di elfico nel Royal Quarter, una foglia nel ferro, una curva delle antiche foreste. Se c'è, è stato messo via.",
		"Nel gusto di questa corte dovrebbe esserci qualcosa di Quel'Thalas, la terra che la sua regina morì difendendo. Lo cerco negli intagli e trovo soltanto la pietra di Lordaeron.",
	},
	["und.subzone_enter.w26.royalq.015"] = {
		"si ferma sotto un arazzo logoro rimasto appeso nel Royal Quarter, una processione di cavalieri del vecchio regno i cui colori hanno preso la tinta del tè freddo.",
		"si arresta sotto un lungo arazzo di cavalieri e stendardi, sfrangiato all'orlo e sbiadito quasi in un solo colore, lasciato al suo posto da una corte che ha tolto tutto il resto.",
		"nota un vecchio arazzo lungo un muro del Royal Quarter, il re e i cavalieri ricamati ormai pallidi, un solo filo d'oro ancora acceso alla luce delle lampade.",
	},
	["und.subzone_enter.w26.royalq.016"] = {
		"Niente botteghe, niente grida. Qui dentro si sentono i propri stivali, e i miei parlano troppo.",
		"Royal Quarter. Abbastanza quiete da sentirmi pensare, il che di rado è una buona notizia.",
		"Nemmeno una bancarella. Non sapevo che in questa città ci fosse un posto dove nessuno vuole i miei soldi.",
	},
	["und.subzone_enter.w26.royalq.017"] = {
		"nota un emissario orco che aspetta nel Royal Quarter con un tubo sigillato sottobraccio, ritto come un fuso, chiaramente a disagio fra i morti e chiaramente deciso a non mostrarlo.",
		"segue per un tratto due emissari troll accompagnati da una scorta attraverso il Royal Quarter; chiacchierano a bassa voce fino agli archi interni, poi tacciono di colpo.",
	},
	["und.subzone_enter.w26.royalq.018"] = {
		"nota che le guardie del Royal Quarter stanno con le spalle alle porte interne e il viso rivolto alla sala, così che quanto c'è al di là resti precluso a ogni visitatore allo stesso modo.",
		"osserva la disposizione delle guardie nel Royal Quarter: ognuna guarda verso l'esterno, verso i visitatori, e nessuna ha un'occhiata da concedere alle porte che ha alle spalle.",
	},
	["und.subzone_enter.w26.tradeq.001"] = {
		"Nel Trade Quarter girano ancora monete col profilo di re Terenas. I mercanti le accettano senza dire niente e le posano a faccia in giù.",
		"Ai banchi spunta ancora l'argento di Lordaeron, col volto del re morto consumato dalle dita. Nessuno lo rifiuta. Nessuno lo guarda a lungo, però.",
		"Una moneta con Terenas sopra rotola giù da un banco e tintinna sul pavimento. Il bottegaio la raccoglie, la gira col re verso il legno e riprende a contare.",
	},
	["und.subzone_enter.w26.tradeq.002"] = {
		"sente la carriola di un facchino cigolare lungo l'anello del Trade Quarter; il lamento si allontana e torna dall'altro lato della curva quando il facchino è già sparito.",
		"segue lo stridio di una ruota secca lungo la curva del Trade Quarter: passa un facchino curvo sotto le casse, e la carriola continua a lagnarsi anche dopo che lui ha girato l'angolo.",
	},
	["und.subzone_enter.w26.tradeq.003"] = {
		"Il Trade Quarter piega via da entrambi i lati, così il mercato non finisce mai sotto gli occhi. C'è sempre un'altra bottega che spunta dalla curva.",
		"Qui nessuna strada va dritta. L'anello si incurva piano fuori dalla vista, e ogni pochi passi mi porge un banco che non avevo notato.",
		"Un mercato costruito in cerchio non ha l'ultima bancarella. Io cammino, e la tenda successiva continua ad arrivare, paziente come la marea.",
	},
	["und.subzone_enter.w26.tradeq.004"] = {
		"guarda un sarto prendere due volte la misura delle spalle a un cliente reietto, segnare col gesso una cucitura ben larga e non spiegare il perché.",
		"si ferma davanti alla nicchia di un sarto che allarga una veste per un compratore reietto, lasciando ai bordi lo spazio per punti di sutura di cui il cliente non parla.",
		"ammira un sarto del Trade Quarter appuntare con cura un orlo attorno a uno stinco che è più osso che gamba, svelto e pratico, come qualunque sarto lavora attorno a uno zoppo.",
	},
	["und.subzone_enter.w26.tradeq.005"] = {
		"Nel Trade Quarter le lavagne dei prezzi sono scritte due volte: una con la grafia ordinata dei bottegai di Lordaeron, e sotto, a grossi tratti, in orchesco per gli alleati.",
		"Ogni prezzo col gesso compare in due scritture, le vecchie lettere di Lordaeron in alto e l'orchesco in basso, un po' storto, come aggiunto di corsa dopo il patto.",
		"Due alfabeti su ogni lavagna: le lettere pulite del mercante, e sotto la stessa cifra in orchesco. L'alleanza, a quanto vedo, è fatta soprattutto di gesso.",
	},
	["und.subzone_enter.w26.tradeq.006"] = {
		"Ma in questo quartiere chiudono mai bottega? Non ho ancora visto una sola serranda abbassata.",
		"Banchi tutti aperti, lampade tutte accese. Nel Trade Quarter qualcuno torna mai a casa?",
		"Nemmeno una porta chiusa su tutto l'anello. Comincio a credere che se ne siano scordati il modo.",
	},
	["und.subzone_enter.w26.tradeq.007"] = {
		"passa sotto un addetto alle lampade che lavora il Trade Quarter dall'alto di una scala, rabbocca stoppino dopo stoppino e sposta la scala lungo l'anello di un passo alla volta.",
		"gira attorno alla base di una scala dove un lampionaio allunga il braccio verso un bracciale di ferro, lo pareggia, scende e porta la scala alla lampada successiva, senza fretta.",
	},
	["und.subzone_enter.w26.tradeq.008"] = {
		"Una mercante mi ha detto che le nicchie del Trade Quarter ospitavano le bare dei maestri delle gilde di Lordaeron. L'ha detto con leggerezza, e la merce la tiene lo stesso sui vecchi ripiani.",
		"Le nicchie delle botteghe hanno proprio la profondità giusta per una bara, e una bottegaia giura che servivano a quello, per i morti ricchi della città. Adesso ci stanno corde e candele.",
		"Secondo la donna che vende filo, sono davanti a un antico loculo. I suoi rocchetti stanno dove giaceva un maestro di gilda. Lei pensa che non gli dispiaccia, il commercio.",
	},
	["und.subzone_enter.w26.tradeq.009"] = {
		"segue con lo sguardo un tauren che si china sotto un architrave del Trade Quarter fatto per teste umane, sbaglia di un corno e si attira l'attenzione muta di tutti i bottegai nei paraggi.",
		"vede un cliente tauren piegarsi quasi in due per passare sotto l'arco di una bottega del Trade Quarter, mentre il negoziante aspetta con la pazienza di chi ha visto molte corna incontrare quella pietra.",
	},
	["und.subzone_enter.w26.tradeq.010"] = {
		"Un conciatore del Trade Quarter tiene le pelli tese su telai lungo il muro, e l'odore aspro della corteccia di Tirisfal per la concia taglia ogni altro odore dell'anello.",
		"Un tratto dell'anello è tutto telai di pelli messe ad asciugare. Il conciatore lavora i bordi con un raschietto smussato, e sul suo angolo aleggia l'odore di corteccia delle Glades.",
		"Vicino ai telai del conciatore l'aria si fa amara di quercia. Per qualche passo il Trade Quarter sa di sottobosco di Tirisfal, poi smette.",
	},
	["und.subzone_enter.w26.tradeq.011"] = {
		"passa accanto a due bottegai reietti chini su una partita fra un cliente e l'altro, coi pezzi di tre scacchiere diverse sullo stesso tavoliere, una sfida che sembra andare avanti da settimane.",
		"nota una partita disposta su una cassa capovolta fra due banchi, pezzi spaiati a metà mossa; quando arriva un cliente il giocatore si alza, vende, e torna a sedersi a riflettere.",
	},
	["und.subzone_enter.w26.tradeq.012"] = {
		"Quaggiù nessuno contratta ad alta voce. Dicono un prezzo e aspettano che ti senta sciocco.",
		"Niente grida, niente trattative, solo una cifra piatta e un lungo silenzio. Va bene. Pagherò il silenzio.",
		"In altri mercati mi urlerebbero di comprare. Qui aspettano e basta, e chissà come funziona meglio.",
	},
	["und.subzone_enter.w26.tradeq.013"] = {
		"sosta accanto alla cassetta della posta del Trade Quarter, dove un impiegato reietto smista un mazzo di lettere nelle fessure e indugia su una indirizzata con la grafia tonda di un bambino vivo.",
		"osserva un addetto alla posta del Trade Quarter pareggiare una pila di buste, leggere ogni nome sotto la lampada e infilarle dentro con un colpetto lieve e regolare.",
		"si trattiene accanto alla cassetta della posta quanto basta per vedere un Reietto imbucare la sua lettera, esitare, e fermarsi un istante con la mano vuota ancora alzata davanti alla fessura.",
	},
	["und.subzone_enter.w26.tradeq.014"] = {
		"La banca del Trade Quarter tiene gli impiegati dietro un bancone così alto che spuntano soltanto gli occhi. Due lanterne verdi, una penna, e i miei risparmi.",
		"Qui i banchieri ti scrutano da sopra il bancone come gufi da una sporgenza. Il bagliore dei loro occhi è l'unica luce da quel lato del legno.",
	},
	["und.subzone_enter.w26.tradeq.015"] = {
		"Il Trade Quarter. So quale banco dà il peso giusto, quale impiegato conta piano apposta e dove mettermi per non intralciare. Fa bene conoscere un mercato a memoria.",
		"Il mercato della mia città. Potrei fare il giro dell'anello a occhi chiusi e riconoscere ogni banco dal rumore: la bilancia, le forbici, lo scricchiolio dei telai del conciatore.",
		"Torno fra le nostre bancarelle. Nessuno mi fissa la mascella o mi conta i punti di sutura; contano solo le mie monete, ed è un'attenzione che posso permettermi.",
	},
	["und.subzone_enter.w26.tradeq.016"] = {
		"Il mercato di un alleato. Pago i loro prezzi e mi tengo le mie opinioni: a questo serve un patto.",
		"I Reietti vendono all'Orda a peso onesto. Il minimo che posso fare è comprare senza smorfie.",
	},
	["und.subzone_enter.w26.tradeq.017"] = {
		"sente i banditori del Trade Quarter leggere un lotto con voci piatte come l'ardesia, mentre un campanello d'ottone segna ogni offerta chiusa con un solo colpo secco.",
		"indugia al banco delle aste, dove un impiegato legge i lotti a voce uguale e un campanellino suona una volta ogni volta che una vendita è conclusa, come un cucchiaio contro una tazza.",
		"ascolta la lenta liturgia del banco delle aste: un nome, una cifra, un tocco di campanello, e il nome dopo, mai più forte, mai più in fretta.",
	},
	["und.subzone_enter.w26.tradeq.018"] = {
		"Un banco di cibi nel Trade Quarter vende solo agli ospiti vivi, e la padrona, che non sente più nessun sapore, dosa le spezie leggendo una ricetta e guardando la faccia dei clienti.",
		"Il banco del cibo qui è di una Reietta che non mangia più. Legge le spezie su un biglietto macchiato e osserva l'orco al banco masticare, in attesa del verdetto.",
		"Quaggiù qualcuno tiene una cucina per gli alleati. Lei non assaggia niente, quindi guarda i clienti mangiare, molto da vicino, come uno studioso su una pagina difficile.",
	},
	["und.subzone_enter.w26.tradeq.019"] = {
		"Banca da una parte, aste dall'altra. La mia borsa è la corda di questo tiro alla fune.",
		"Fra il caveau e il campanello delle aste, le mie monete hanno due posti dove morire. Scegliete bene, monete.",
	},
	["und.subzone_enter.w26.warq.001"] = {
		"fa scorrere lo sguardo su una rastrelliera del War Quarter dove ogni impugnatura è stata fasciata di cuoio nuovo e ruvido, spesso abbastanza per dita che non si chiudono più forte come una volta.",
		"nota che le armi d'allenamento del War Quarter hanno tutte impugnature nuove di pelle grezza, avvolte spesse e appiccicose, perché una mano morta tenga la presa quanto una viva.",
		"osserva una rastrelliera di armi da esercizio coi manici fasciati e rifasciati di cuoio, strato su strato, ingrossati per mani che hanno perso un po' di presa.",
	},
	["und.subzone_enter.w26.warq.002"] = {
		"Un maestro del War Quarter tiene un registro degli allievi su un leggio vicino al muro. Alcuni nomi sono cancellati con una riga netta, e accanto a ogni riga, con la stessa mano, un luogo delle Glades.",
		"Su un leggio vicino all'esercitazione c'è un elenco di nomi. Qualcuno è depennato, con cura, mai scarabocchiato. Il maestro gira pagina senza guardarli, che è un modo come un altro di guardarli.",
		"L'elenco degli allievi del War Quarter è lungo, e qua e là un nome è barrato con un solo tratto dritto. Nessuno mi dice dove siano finiti quei soldati. Lo dice il registro: una parola, Scarlet, scritta piccola.",
	},
	["und.subzone_enter.w26.warq.003"] = {
		"rimane a guardare un orco e un Reietto che si battono nel War Quarter: l'orco ruggisce a ogni colpo, il Reietto risponde senza un suono, ed entrambi lanciano occhiate al maestro in attesa del verdetto.",
		"indugia accanto a una coppia di duellanti del War Quarter, un orco che sbraita e un Reietto che non fa mai rumore, il fracasso e il silenzio che si danno il turno come se avessero provato la scena.",
	},
	["und.subzone_enter.w26.warq.004"] = {
		"Olio, cuoio vecchio e ferro freddo. L'odore più onesto di tutta la città.",
		"Qui dentro c'è odore di caserma. Dopo il resto di Undercity, è un complimento.",
		"War Quarter. Ruggine, grasso e cinghie buone. Potrei fermarmi un po'.",
	},
	["und.subzone_enter.w26.warq.005"] = {
		"Il campo d'allenamento del War Quarter è cosparso di segatura chiara e resinosa. Qualcuno la porta giù dalle segherie di pini di Tirisfal, e qualcuno la spazza via quando diventa scura di sporco.",
		"Segatura fresca sul pavimento dell'esercitazione, che sa ancora di pino. Deve scendere dalle Glades a carrettate, l'unico odore pulito in un quartiere d'olio e di ferro.",
	},
	["und.subzone_enter.w26.warq.006"] = {
		"Sotto gli stendardi dei Reietti nel War Quarter pende un panno più vecchio, di un azzurro e un bianco sbiaditi: un pennone dell'esercito di Lordaeron, conservato da qualcuno e appeso più in basso, dove non contraddice i colori nuovi.",
		"Dietro il cortile delle esercitazioni, sotto le insegne nuove, scorgo un brandello dell'azzurro e bianco del vecchio regno. Nessuno l'ha tolto. Nessuno l'ha appeso in alto, però.",
		"Nel War Quarter c'è un pennone che non si intona: l'azzurro e il bianco dei vecchi reggimenti del re, sfilacciato fino a sembrare una grata. Pende sotto gli altri come un ufficiale subalterno che non vuole andare in pensione.",
	},
	["und.subzone_enter.w26.warq.007"] = {
		"Occhio ai piedi nel War Quarter. Qualcuno ha sempre lasciato cadere un elmo.",
		"Attenti al guanto di ferro per terra. Ce n'è sempre uno, e non è mai di nessuno.",
	},
	["und.subzone_enter.w26.warq.008"] = {
		"si arresta mentre un sergente del War Quarter legge un elenco di destinazioni con voce secca, Brill, il Bulwark, la costa, e i soldati avanzano al loro nome senza una parola.",
		"incappa in un sergente che fa l'appello per i turni della Deathguard nelle Glades, ogni nome che riceve in risposta un solo passo avanti e uno strascico di stivali sulla pietra.",
		"aspetta mentre un ufficiale del War Quarter appunta a un pilastro un foglio nuovo di destinazioni; in pochi istanti un cerchio di soldati reietti si è raccolto a leggerlo, muto, senza fretta.",
	},
	["und.subzone_enter.w26.warq.009"] = {
		"Da un angolo del War Quarter arriva il giro di una mola a pedale, il lungo raschio di un filo che gira e gira, regolare come un carro su una strada lastricata.",
		"La mola qui sembra non fermarsi mai. Chi la lavora tiene il pedale allo stesso ritmo, e il sibilo del metallo sulla pietra diventa il pavimento su cui cammino.",
		"Sotto il rumore delle esercitazioni ce n'è uno più quieto: una ruota da affilare che gira, uno sfregamento lento, una pausa, e lo sfregamento che riprende. La parte paziente della guerra.",
	},
	["und.subzone_enter.w26.warq.010"] = {
		"Anche orchi e troll si esercitano nel War Quarter, sotto gli occhi dei Reietti. Il patto dà il meglio di sé in posti come questo: una parte grugnisce a ogni colpo, l'altra non fa mai un suono, e il maestro corregge entrambe.",
		"Un troll che duella con un Reietto, un tauren che regge il fantoccio per tutti e due. Qualunque cosa pensino i capi gli uni degli altri, quaggiù l'Orda si allena bene insieme.",
	},
	["und.subzone_enter.w26.warq.011"] = {
		"Lungo un muro del War Quarter stanno pettorali ammaccati come una fila di sentinelle, ognuno con un cerchio di gesso attorno all'ammaccatura peggiore e una parola accanto: alto, tardi, scoperto.",
		"I maestri tengono in mostra i loro errori: vecchie armature sui sostegni, ogni ammaccatura cerchiata di gesso con una nota. Una dice soltanto 'ripeti'. Un'altra dice 'mai'.",
		"Una fila di corazze rovinate su supporti di legno, ogni ferita nel metallo indicata col gesso. Il War Quarter insegna con l'armatura di chi la lezione l'ha imparata nel modo peggiore.",
	},
	["und.subzone_enter.w26.warq.012"] = {
		"si sofferma al banco di un armaiolo che adatta un elmo a un soldato reietto, imbottendo di feltro il punto dove manca una guancia perché l'acciaio stia dritto.",
		"dà un'occhiata nella nicchia di un armaiolo mentre un fabbro modella la fodera di un elmo su un volto reietto, premendo l'imbottitura coi pollici dove si vede l'osso, accigliato finché non calza a dovere.",
		"scorge un armaiolo del War Quarter che sistema una gorgiera a un soldato dalla mascella legata col fil di ferro, allenta una cinghia, ne stringe un'altra, con la cura di un sarto a un matrimonio.",
	},
	["und.subzone_enter.w26.warq.013"] = {
		"Se mi alleno qui abbastanza a lungo, imparo a colpire senza grugnire?",
		"Qui nessuno urla quando colpisce. Ci provo. In silenzio. Probabilmente male.",
	},
	["und.subzone_enter.w26.warq.014"] = {
		"Ai margini del War Quarter vecchie tombe mostrano ancora i loro cavalieri scolpiti, mani di pietra giunte su elsi di pietra. L'esercitazione continua tutt'attorno, e nessuno appoggia un'arma su un coperchio.",
		"Coperchi di cripta corrono lungo i muri del cortile, ognuno con un cavaliere in rilievo, il volto consumato e liscio. Un tempo furono sepolti con gli onori. Ora guardano l'addestramento, e l'addestramento sta attento a loro.",
		"Prima di essere una caserma il War Quarter era una cripta di soldati, e si vede: effigi di uomini in armatura giacciono lungo i muri, i guanti incrociati, ancora in servizio a modo loro.",
	},
	["und.subzone_enter.w26.warq.015"] = {
		"sente un istruttore del War Quarter scandire il ritmo con voce piatta, numeri e nient'altro, e una fila di soldati muoversi a ogni numero come tirata dallo stesso filo.",
		"ascolta un maestro chiamare i colpi, uno, due, tre, quattro, senza tono come un conteggio, mentre una dozzina di allievi risponde a ogni numero con un solo movimento e nessun altro suono.",
		"segue l'esercitazione del War Quarter a orecchio: una voce morta che conta, una dozzina di stivali che battono il pavimento insieme, una pausa, il conto che ricomincia.",
	},
	["und.subzone_enter.w26.warq.016"] = {
		"Qui i maestri non chiedono mai a un Reietto cos'era prima. Nel War Quarter sei quello che riesci ancora a sollevare, e per quanto tempo lo tieni su.",
		"Nel War Quarter nessuno mi chiede della mia vecchia vita. Controllano la presa, la postura, quali giunture si piegano ancora. Il resto resta sepolto, dove l'ho lasciato.",
	},
	["und.subzone_enter.w26.warq.017"] = {
		"guarda un allievo alle rastrelliere del maestro d'armi del War Quarter sollevare a turno un'arma in asta, una mazza e una pesante ascia, soppesarle accigliato e rimetterle a posto tutte e tre.",
		"si attarda vicino all'angolo del maestro d'armi, dove un giovane soldato prova su due dita il bilanciamento di un'arma dopo l'altra mentre il maestro, appoggiato al muro, aspetta quella giusta.",
		"squadra le lunghe rastrelliere del maestro d'armi del War Quarter, ogni tipo d'arma appeso al suo posto, e il maestro che osserva un allievo scegliere, senza dire niente finché l'allievo non sceglie male.",
	},
	["und.subzone_enter.w26.warq.018"] = {
		"Il martello di una forgia del War Quarter cerca di tenere il tempo dell'esercitazione senza mai riuscirci, sempre mezzo colpo indietro, come un soldato che non ha imparato il conto.",
		"L'incudine e l'esercitazione litigano sotto la volta: il martello del fabbro cade col suo ritmo, gli allievi con un altro, e ogni tanto si trovano d'accordo per caso.",
		"Due ritmi riempiono il War Quarter, il conto dell'esercitazione e il martello di un fabbro, e non si incontrano mai del tutto. I miei piedi non sanno quale seguire.",
	},
	["und.thanks.w26.grateful.001"] = {
		"Ti ringrazio. Sotto queste volte poco si dà per niente, e questo vale di più.",
		"In una città che conta ogni moneta, un dono si nota. Grazie.",
		"Gratitudine, detta semplice. Le cose fatte gratis quaggiù sono rare.",
	},
	["und.thanks.w26.grateful.002"] = {
		"Ti sono in debito, e in questa città i debiti non marciscono. Te lo renderò.",
		"Grazie. Consideralo messo per iscritto: i banchieri di qui non lasciano mai sbiadire un registro.",
		"Allora è un debito. Quaggiù durano più dei loro padroni.",
	},
	["und.thanks.w26.grateful.003"] = {
		"Grazie. {g:Morto|Morta} o no, una gentilezza la riconosco ancora quando mi trova.",
		"Grazie. La tomba mi ha tolto parecchio, ma non le buone maniere.",
		"Hai la mia gratitudine, per quel che vale quella di {g:un morto|una morta}. Più di quanto credi.",
	},
	["und.thanks.w26.grateful.004"] = {
		"Bene. Grazie. Non dire alle guardie che ho ringraziato: penseranno che stia covando qualcosa.",
		"Grazie. E non dirlo a nessuno: ho una faccia cupa da difendere.",
		"{g:Obbligato|Obbligata}. Fermiamoci qui, prima che qualcuno prenda appunti.",
	},
	["und.thanks.w26.grateful.005"] = {
		"Se al Trade Quarter qualcuno chiede, ti ho pagato profumatamente. Grazie!",
		"Ti sono {g:obbligato|obbligata}. Racconta ai mercanti che ti ho lasciato una bella mancia: farà bene alla mia reputazione.",
		"Grazie. In questa città le voci corrono: che dicano che sono {g:stato generoso|stata generosa}.",
	},
	["und.thanks.w26.grateful.006"] = {
		"Una gentilezza che non mi aspettavo, sotto le rovine. Grazie.",
		"La gentilezza è l'ultima cosa che uno cerca quaggiù. Grazie di avermi smentito.",
		"Un gesto gentile, e inatteso. Ti ringrazio.",
	},
	["und.thanks.w26.grateful.007"] = {
		"Con gratitudine, all'antica maniera di Lordaeron: capo chino, mano aperta.",
		"Ti ringrazio come si usava un tempo alla corte di sopra: in breve, e con un inchino.",
		"Grazie, e un inchino che il vecchio regno avrebbe approvato.",
	},
	["und.thanks.w26.grateful.008"] = {
		"Grazie, e un cenno del capo. I Reietti mi hanno insegnato che un cenno può portare tutto il resto.",
		"Un cenno, dunque, e la mia riconoscenza. Questa città mi ha reso {g:avaro|avara} di parole.",
		"Riconoscenza, e basta: niente discorsi lunghi, solo questo cenno. Ma è sincero.",
	},
	["und.thanks.w26.grateful.009"] = {
		"Agli speziali piacerebbe sapere cosa rende qualcuno così perbene. Grazie; non glielo dirò.",
		"Ah, grazie. Una gentilezza così, l'Apothecarium vorrebbe imbottigliarla.",
		"Davvero, ti sono riconoscente. Continua così e qualcuno col grembiule macchiato vorrà studiarti.",
	},
	["und.thanks.w26.grateful.010"] = {
		"Che gentilezza. Sul serio.",
		"Lo apprezzo. In questa città non è una parola che uso alla leggera.",
		"Poche parole, ma le penso tutte: grazie.",
	},
	["und.thanks.w26.grateful.011"] = {
		"Grazie! È la prima cosa da un bel po' che non sa di canali.",
		"Grazie mille. Le lampade sembrano un filo meno verdi, chissà come.",
		"Oh, grazie. Persino i ferri battuti sulle pareti sembrano più cordiali, adesso.",
	},
	["und.thanks.w26.grateful.012"] = {
		"Grazie. Lo dico piano: qui le voci viaggiano, e questa è per te.",
		"Grazie, sottovoce. Non tutto quello che si dice in queste sale ha bisogno di pubblico.",
		"Il mio grazie, a voce bassa. Questi archi non farebbero che passarselo.",
	},
	["und.thanks.w26.grateful.013"] = {
		"Questa città è fatta di cose che ognuno ha fatto per sé. Questa no. Grazie.",
		"Quasi tutte le mani, qui, badano agli affari propri. Le tue no. Grazie.",
	},
	["und.thanks.w26.grateful.014"] = {
		"Grazie mille. La prossima volta che c'è da fare la fila in banca, ti tengo il posto io.",
		"Grazie! Cercami, se mai ti serve qualcuno per portare una cassa su per una rampa.",
	},
	["und.travel.w26.homestone.001"] = {
		"C'era un'offerta alla casa d'aste che stavo guardando salire. Si chiuderà senza di me, e non saprò mai chi volesse tanto quella cosa.",
		"Qualcuno sta per aggiudicarsi l'asta che seguivo. Non saprò mai chi. La pietra non aspetta i pettegolezzi.",
		"Due sconosciuti stavano rilanciando l'uno sull'altro, e la pietra mi porta via prima della fine. Quaggiù, per me, ogni storia si interrompe a metà.",
	},
	["und.travel.w26.homestone.002"] = {
		"chiude la mano sulla pietra del ritorno mentre un impiegato è ancora a metà frase; la frase si conclude educatamente, davanti a un pezzo di pavimento vuoto.",
		"lascia crescere il bagliore della pietra proprio mentre un mercante lì vicino attacca una lunga spiegazione, che finirà per ascoltare solo la lampada.",
	},
	["und.travel.w26.homestone.003"] = {
		"Per un istante la luce chiara della pietra e il verde della città si contendono le mie mani. Vince la pietra, come sempre.",
		"La pietra del ritorno manda una luce semplice, pulita, l'unica quaggiù che non sia verde. Poi è l'unica luce che resta.",
		"Da una parte il verde delle lampade, dall'altra il chiarore della pietra. Si incontrano sulle mie nocche, e le volte mi lasciano andare.",
	},
	["und.travel.w26.homestone.004"] = {
		"Tienimi da parte quel pensiero, poi torno a prenderlo. Forse.",
		"Non aspettatemi. Lo dico con affetto.",
		"Mi tieni il posto? Non ci metto molto. Credo.",
	},
	["und.travel.w26.homestone.005"] = {
		"Nessuno mi guarda partire. Nessuno mi ha guardato arrivare, del resto. La città tiene gli occhi sul suo lavoro e lascia passare i viaggiatori come spifferi.",
		"I morti continuano le loro faccende mentre la luce mi porta via. Sono un piccolo disturbo in più, in una città che ne ha superati di ben più grandi.",
	},
	["und.travel.w26.homestone.006"] = {
		"fa salire il bagliore della pietra sotto una sporgenza dove un ratto si sta lavando il muso. Il ratto si ferma, ci pensa su, e riprende a lavarsi.",
		"ha un solo testimone mentre la luce della pietra si raccoglie: un ratto su un tubo, che ha visto sparire cose più strane e torna alla sua briciola.",
	},
	["und.travel.w26.homestone.007"] = {
		"Gli archi se ne vanno per ultimi. Si richiudono uno nell'altro come un ventaglio di carte che si stringe in mano, e la città viene messa via.",
		"Prima si diradano le voci, poi le lampade. Le volte resistono più a lungo, curva dopo curva, finché anche loro cedono alla luce della pietra.",
		"Un arco, poi quello dietro, poi il buio ancora più in là: la città si chiude anello dopo anello, da dentro verso fuori.",
	},
	["und.travel.w26.homestone.008"] = {
		"L'umido mi resterà nel mantello ancora per un bel po'. Undercity viaggia sempre un tratto insieme a chi la lascia.",
		"Ovunque finisca, per un po' avrò addosso l'odore di queste volte. La città ti manda dietro un po' di sé, che tu lo chieda o no.",
		"L'odore pungente degli speziali mi è ancora nelle maniche mentre la luce sale. Sarà l'ultima cosa della città a lasciarmi.",
	},
	["und.travel.w26.homestone.009"] = {
		"piega a metà una lista di commissioni, tre ancora da sbrigare, e lascia che la pietra del ritorno {g:lo|la} porti via tra due archi.",
		"rimette in tasca le commissioni non finite, per un'altra visita, e sparisce dall'anello prima che passi il facchino successivo.",
	},
	["und.travel.w26.homestone.010"] = {
		"Il freddo delle volte mi lascia le dita per ultimo. Un freddo così non se ne va: semmai, viene lasciato indietro.",
		"Tutto sparisce in un colpo, tranne il freddo nelle mani. Resta un attimo in più: la presa della città che si allenta, un dito dopo l'altro.",
		"Quando arriva la luce, le mani sono le ultime a ricordare le volte: rigide, fredde, e poi d'improvviso altrove.",
	},
	["und.weather_change.w26.drench.001"] = {
		"si sofferma accanto a una guardia della Deathguard ai piedi di una rampa che strizza l'orlo di una casacca fradicia, lentamente e con cura, come fosse un compito di servizio.",
		"trova una guardia appena scesa dalle rovine che torce una casacca zuppa di pioggia, giro dopo giro paziente, sul selciato.",
		"incrocia un Deathguard di ritorno da un posto di guardia lassù, che si spreme una manica gocciolante senza una parola e senza fretta.",
	},
	["und.weather_change.w26.drench.002"] = {
		"La lettera che mi aspetta alla cassetta ha gli angoli molli e l'inchiostro sbavato. A Tirisfal piove, dunque, e la posta ci è passata in mezzo.",
		"La posta è scesa umida. La calligrafia attenta di qualcuno si è sciolta in tanti rivoli azzurri: pioggia sulla strada di sopra.",
		"Ogni lettera nella cassetta, stavolta, sembra una foglia bagnata. Piove su Tirisfal, e i corrieri non si sono presi la briga della tela cerata.",
	},
	["und.weather_change.w26.drench.003"] = {
		"si ferma per lasciare che un mercante trascini una cassa di candele lontano dal muro, dove un velo d'acqua piovana ha cominciato a scorrere sulla vecchia pietra.",
		"gira attorno a una venditrice che porta via le pezze di stoffa da sotto un arco: la pietra alle loro spalle è diventata all'improvviso scura e lucida di pioggia.",
		"nota un bottegaio spingere ogni scatola del banco di un palmo verso l'interno, gli occhi sul muro, dove la pioggia di lassù si è aperta un varco.",
	},
	["und.weather_change.w26.drench.004"] = {
		"Lassù piove. Si capisce: chiunque scenda ha la faccia di chi ha perso una lite con un secchio.",
		"Diluvia su Tirisfal. Guarda i cappucci di chi arriva da sopra: tengono tutti il muso.",
		"Piove, di sopra, ci scommetto. Nessuno cammina così cupo se non ha gli stivali pieni d'acqua.",
	},
	["und.weather_change.w26.drench.005"] = {
		"Al tallone del corriere davanti a me è rimasta attaccata una foglia bagnata, bruna e lucida di pioggia. È scesa fin quaggiù da Tirisfal senza che nessuno glielo chiedesse.",
		"Qualcuno si è trascinato dietro un odore intero, giù per la rampa: terra bagnata, foglie marce, pioggia su vecchi frutteti. Per un attimo la volta sa di Tirisfal.",
		"Dev'essere un acquazzone, su Tirisfal. Vicino agli ascensori l'aria sa di terra smossa e corteccia fradicia, un odore che la città non sa fare da sé.",
	},
	["und.weather_change.w26.drench.006"] = {
		"sente una nota nuova sotto il solito brusio della città: i vecchi canali di scolo pieni e veloci, che portano la pioggia di Lordaeron ancora più in fondo.",
		"sosta accanto a un tombino ad ascoltare l'acqua che corre lì sotto, rumorosa e frettolosa: la pioggia di sopra attraversa la città senza fermarsi, diretta più giù.",
		"avverte nel selciato un fruscio basso e costante: gli antichi scoli sotto l'anello inghiottono tutto ciò che la pioggia rovescia sulle rovine.",
	},
	["und.weather_change.w26.drench.007"] = {
		"Piove, di sopra, e l'umido si infila nelle mie bende. Per un po' saprò di tomba più del solito. Qui nessuno ci farà caso.",
		"Una volta la pioggia mi scivolava addosso. Adesso filtra giù nelle volte e nelle mie cuciture, e i punti si stringono come corda bagnata.",
		"Tempo umido su Tirisfal. Le mie giunture lo sanno prima degli scoli: le vecchie crepe che ho addosso bevono l'umido come il muro di una cantina.",
	},
	["und.weather_change.w26.drench.008"] = {
		"guarda un ratto issarsi fuori da uno scolo che trabocca, scrollarsi l'acqua di dosso con un brivido furioso e andarsene con l'aria offesa.",
		"fa un passo indietro mentre un ratto fradicio si arrampica da un canaletto allagato sulla passerella, si scuote i baffi e lancia un'occhiataccia verso l'alto.",
		"scorge tre ratti seduti in fila su una sporgenza asciutta, sopra una grata che gorgoglia, ad aspettare che spiova come viandanti sotto una tettoia.",
	},
	["und.weather_change.w26.drench.009"] = {
		"Le rampe sono stampate di fango: stivali, zoccoli, zampe, tutti freschi di pioggia. Un Reietto con la scopa li segue in discesa e cancella la mappa.",
		"Orme bagnate dagli ascensori in giù, un registro fangoso di chi è entrato venendo dalla pioggia. Vicino alla banca si diradano; alla locanda sono sparite.",
		"Qualcuno spinge l'acqua piovana dalla passerella nel canale con una larga scopa di legno, un colpo dopo l'altro. È un mestiere che esiste solo quando Tirisfal è bagnata.",
	},
	["und.weather_change.w26.drench.010"] = {
		"Sali? Prendi un cappuccio. Le guardie dicono che i gradini verso le rovine scorrono come un ruscello.",
		"Se vai di sopra, avvolgi lo zaino. Viene giù forte, a giudicare da come gocciola tutto.",
		"Occhio alle mappe, se sali. Piove su Tirisfal, e la carta è la prima cosa che se ne va.",
	},
	["und.weather_change.w26.drench.011"] = {
		"Una guardia vicino alla rampa unge ogni anello della cotta borbottando sulla ruggine. La pioggia non l'ha nemmeno sfiorata. Si prepara per principio.",
		"Due guardie discutono della pioggia di lassù, se finirà nei cardini dei cancelli. Nessuna delle due ci è salita da quando è cominciato il turno.",
		"Piove sulle rovine, dice la guardia, e torna a spalmare grasso sul guanto d'arme con la faccia di chi questa battaglia l'ha già persa altre volte.",
	},
	["und.weather_change.w26.drench.012"] = {
		"coglie lo sfrigolio di una torcia vicino ai pozzi degli ascensori, dove la pioggia la raggiunge dall'alto, finché una guardia non la stacca dal supporto e la sistema più all'interno.",
		"tiene d'occhio una lampada nella sua gabbia, vicino agli ascensori, che tossicchia a ogni goccia che cade, il fumo che si arriccia, mentre un Reietto le fa scivolare sopra con pazienza un coperchio di ferro.",
		"trasale appena quando un braciere vicino all'ingresso manda un sibilo secco: qualche goccia di pioggia ha fatto tutta quella strada solo per finirci dentro.",
	},
	["und.weather_change.w26.drench.013"] = {
		"I mazzi dell'erborista sono scesi fradici, e lei li stende su una rastrelliera ad asciugare. Uno speziale sta già contrattando, pioggia o non pioggia.",
		"Erbe bagnate al banco, i fiori flosci come lattuga vecchia. La venditrice dà la colpa alla pioggia su Tirisfal e il prezzo resta quello.",
		"Uno speziale rimanda indietro un cesto di radici bagnate e le pretende asciutte. Il corriere indica in alto, verso la pioggia, e fa la scrollata di spalle di tutto il mestiere.",
	},
	["und.weather_change.w26.drench.014"] = {
		"si scosta mentre un Reietto scende dall'ascensore bagnato fradicio, l'acqua che cola da mantello, cappuccio e mascella allo stesso modo, e prosegue senza nemmeno scuotere una manica.",
		"vede arrivare un Reietto gocciolante di pioggia che si limita a lasciarla gocciolare, senza fretta, come se l'essere bagnati fosse una faccenda degli altri.",
		"si fa da parte per un corriere dei Reietti che scende inzuppato, la pioggia in gocce sull'osso nudo, e non ne asciuga nemmeno una.",
	},
	["und.weather_change.w26.fairsky.001"] = {
		"osserva il rivolo sotto un vecchio arco ridursi a un gocciolio, poi a niente, e una mercante portarsi via il secchio che ci aveva messo sotto: il tempo di sopra ha mollato la presa.",
		"sente una perdita sopra una bancarella esitare e fermarsi; la venditrice alza gli occhi, annuisce una volta e svuota il secchio nel canale. Bel tempo su Tirisfal.",
		"nota che la striscia bagnata sul muro di una volta ha smesso di allargarsi, gli orli già più chiari: sulle rovine il tempo deve aver girato.",
	},
	["und.weather_change.w26.fairsky.002"] = {
		"Gli stivali che scendono le rampe adesso sono impolverati, non infangati. Bel tempo su Tirisfal, dunque: la strada si è asciugata.",
		"Polvere, non fango, sugli orli dei viaggiatori. Ecco com'è il bel tempo visto da quaggiù: un po' di cipria grigia su un mantello.",
		"Lo zaino di qualcuno ha lasciato sul banco una sbavatura secca e chiara di polvere di strada. Tirisfal si è asciugata, se la polvere vuol dire qualcosa.",
	},
	["und.weather_change.w26.fairsky.003"] = {
		"Lassù il tempo si è messo al bello, dicono. Magnifico per chi ha fretta. Guardati intorno: non c'è nessuno.",
		"Sereno su Tirisfal, a quanto pare. Qualcuno lo dica alla città. Anzi, no. Non le importerebbe.",
		"Bel tempo a Tirisfal. Me lo segno, subito sotto 'ancora sottoterra'.",
	},
	["und.weather_change.w26.fairsky.004"] = {
		"alza gli occhi mentre una foglia secca scende roteando dal buio sopra una passerella e si posa ai piedi di un Reietto, che la raccoglie, la gira e la lascia cadere nel canale.",
		"scorge una foglia fragile e croccante saltellare sul selciato vicino agli ascensori, spinta giù dalla brezza di bel tempo sulle rovine.",
		"si ferma quando una foglia accartocciata e frusciante scende lungo un pozzo e si posa sulla pietra, secca come carta: a Tirisfal è tornato il sereno.",
	},
	["und.weather_change.w26.fairsky.005"] = {
		"Un troll scende dall'ascensore strizzando gli occhi, ancora pieni della luce di lassù. Gli ci vuole un bel po' per trovare le lampade.",
		"La tauren che scende sbatte le palpebre e si strofina gli occhi, abbagliata dall'alto, e si infila nell'ombra di un pilastro con evidente sollievo.",
		"Chiunque arrivi strizza gli occhi per i primi metri, come se il buio fosse accecante. Il bel tempo di sopra gli ha guastato la vista per la città.",
	},
	["und.weather_change.w26.fairsky.006"] = {
		"vede la fila per gli ascensori in salita allungarsi più del solito, zaini in spalla: tutti vogliono mettersi in strada finché lassù il tempo regge.",
		"nota dei viaggiatori radunarsi ai piedi dei pozzi a controllare cinghie e fibbie, mentre fra loro passa la voce che su Tirisfal è sereno.",
		"osserva un'intera comitiva di orchi e troll avviarsi insieme verso gli ascensori: il bel tempo di sopra svuota la locanda più in fretta di qualunque campana.",
	},
	["und.weather_change.w26.fairsky.007"] = {
		"Bel tempo di sopra, e le guardie non sembrano contente. Strade sgombre vuol dire che le pattuglie della Scarlet Crusade si spingono più lontano, dice una di loro, e la Deathguard seppellisce più dei suoi.",
		"Le guardie accolgono con un grugnito la notizia del sereno lassù. I crociati marciano col bel tempo, dicono, e i morti di Tirisfal ne pagano il prezzo.",
		"Quaggiù nessuno festeggia una schiarita su Tirisfal. Una guardia me lo spiega in poche parole: ai crociati piacciono gli stivali asciutti.",
	},
	["und.weather_change.w26.fairsky.008"] = {
		"Lassù è sereno, dicono. Con questo tempo i crociati vedono lontano. Anche la Deathguard.",
		"Bel tempo su Tirisfal. Ottimo per le vedette, da qualunque parte stiano.",
		"Su Tirisfal si è schiarito. Ogni torre di guardia lassù si guadagnerà la paga.",
	},
	["und.weather_change.w26.fairsky.009"] = {
		"Le giunture scure della volta schiariscono, piano, dagli orli verso il centro. Lassù il tempo si è fatto asciutto, e la pietra è l'ultima a saperlo.",
		"Chiazze asciutte si allargano sul selciato dove l'umido è rimasto tanto a lungo, isolette chiare. Lassù fa bel tempo, e la città si asciuga coi suoi tempi.",
		"La macchia sul muro vicino alla scala si restringe. Il sereno su Tirisfal arriva quaggiù come un'asciugatura lenta, una marea che si ritira dalla pietra.",
	},
	["und.weather_change.w26.fairsky.010"] = {
		"si fa da parte per un corriere di erbe che scende con una bracciata di talee, secche e crepitanti, che sanno di campi aperti, raccolte finché su Tirisfal fa bel tempo.",
		"coglie l'odore di erba secca e steli schiacciati al passaggio di un raccoglitore col cesto pieno: il bel tempo di sopra spedito giù in un fascio.",
		"vede il corriere di uno speziale rovesciare su un banco un cesto di erbe secche e fruscianti, ogni stelo croccante per il sereno su Tirisfal.",
	},
	["und.weather_change.w26.fairsky.011"] = {
		"'Lassù è sereno', dice il banchiere all'impiegato, e l'impiegato al corriere, e il corriere a me. Quaggiù il bel tempo viaggia come un pettegolezzo.",
		"Che su Tirisfal sia sereno l'ho sentito dire quattro volte in un solo giro dell'anello, da quattro bocche diverse, e ognuna lo raccontava come uno scandalo.",
		"La notizia del bel tempo ha fatto il giro dell'anello più in fretta di qualunque corriere, di banco in banco, a mezza voce, come la chiacchiera su un matrimonio.",
	},
	["und.weather_change.w26.fairsky.012"] = {
		"si volta mentre un Deathguard scende da un posto di guardia di sopra e scuote un mantello che, per una volta, è perfettamente asciutto, una polvere fine che gli scivola dalle pieghe.",
		"sorprende una guardia tornata dai posti di sopra a sbattersi la polvere dai guanti con qualcosa di simile alla soddisfazione: il tempo lassù le ha regalato un turno asciutto.",
	},
	["und.weather_change.w26.fairsky.013"] = {
		"Un orco allo sportello della banca sta già girando le spalle verso gli ascensori. Lassù è sereno, dice a nessuno in particolare, e ha intenzione di starci sotto per un po'.",
		"I visitatori vivi sono irrequieti: una schiarita su Tirisfal li tira come una marea. Un tauren non ha nemmeno disfatto lo zaino.",
		"Un troll dice al suo compagno che di sopra fa bel tempo e che dovrebbero andare a starci, solo starci, per un po'. Il compagno si è già incamminato.",
	},
	["und.weather_change.w26.fairsky.014"] = {
		"Lassù fa bel tempo. Una volta sarei {g:salito|salita} a sentirmelo in faccia. Adesso mi basta sentirne parlare, e questa pace mi spaventa un poco.",
		"Sereno su Tirisfal, dice il corriere. Annuisco come a una notizia da una città lontana: felice per lei, nessuna fretta di andarci.",
		"Sapere che lassù è sereno fa sembrare la città qualche braccio più profonda. Casa, immagino, è il posto da cui non devi arrampicarti fuori.",
	},
	["und.weather_change.w26.murk.001"] = {
		"nota minuscole gocce d'acqua aggrappate alle sopracciglia e alle ciglia di chiunque scenda dall'alto: la nebbia di Tirisfal indossata come un velo.",
		"fa largo a un troll sceso con zanne e trecce ingioiellate di goccioline, la nebbia di Tirisfal ancora addosso come rugiada su uno steccato.",
		"osserva il mantello scuro di una viaggiatrice rivelarsi, sotto una lampada, imperlato di nebbia, ogni filo argentato.",
	},
	["und.weather_change.w26.murk.002"] = {
		"I corrieri sono in ritardo, tutti. Nebbia su Tirisfal, dice l'ultima arrivata: ha trovato la strada toccando i paletti dei recinti, uno dopo l'altro.",
		"Un messaggero arriva in ritardo e per niente pentito. Lassù c'è una nebbia così fitta, dice, che l'ultimo miglio l'ha fatto seguendo il rumore del fiume.",
		"La posta va a rilento. Una corriera spiega all'impiegato, a lungo, che con questa nebbia la strada per Brill continua ad andarsene per conto suo.",
	},
	["und.weather_change.w26.murk.003"] = {
		"Nebbia su Tirisfal, dice la guardia. La Deathguard raddoppierà i posti lungo la strada. A nessuno piace un crociato che non si vede.",
		"Ho sentito che su Tirisfal è calata la nebbia. Brutto tempo per le sentinelle. Ottimo per chi si muove di nascosto.",
		"Nebbia di sopra. Se esci, resta sulla strada e di' chi sei prima che qualcuno debba chiederlo.",
	},
	["und.weather_change.w26.murk.004"] = {
		"sente un freddo morbido e umidiccio raccolto ai piedi degli ascensori, di quelli che non soffiano ma si posano: la nebbia di sopra che preme giù per i pozzi.",
		"entra in una sacca di gelo umido e fermo in fondo ai pozzi e ne riesce, come se avesse attraversato l'orlo della nebbia posata su Tirisfal.",
		"si attarda dove scendono gli ascensori e trova l'aria densa e quieta, con un vago sapore d'erba bagnata: il freddo della nebbia venuto in visita.",
	},
	["und.weather_change.w26.murk.005"] = {
		"lancia un'occhiata a una guardia degli ascensori che passa uno straccio su tutta l'alabarda, togliendo un velo grigio di umido di nebbia, e poi ricomincia da capo.",
		"osserva una guardia appena scesa dalle rovine tamponarsi le feritoie dell'elmo con un guanto, ancora appannate dalla nebbia di Tirisfal.",
		"nota che le guardie che smontano dai posti di sopra hanno tutte sulla cotta lo stesso velo opaco, la nebbia di Tirisfal seccata addosso come rugiada su una lama.",
	},
	["und.weather_change.w26.murk.006"] = {
		"Le ringhiere di ferro lungo la passerella sono imperlate d'acqua fredda. Nebbia su Tirisfal: il metallo, quaggiù, fa sempre la spia.",
		"Ogni ringhiera che tocco mi lascia la mano bagnata. La nebbia quaggiù non c'è, ma il suo freddo sì, e trasuda dal ferro.",
		"Catene, cardini, sbarre delle gabbie delle lampade: tutto piange gocce minuscole. È la nebbia di Tirisfal, scritta in brutta copia dalla ruggine.",
	},
	["und.weather_change.w26.murk.007"] = {
		"Un contadino lassù ha perso un carro intero nella nebbia, dicono le guardie. Il cavallo è tornato da solo, e con l'aria compiaciuta.",
		"A Tirisfal c'è una nebbia così fitta, dicono, che un carro è sparito fra due paletti. Il cavallo ha ritrovato la strada. Il conducente è ancora là fuori, che litiga con un albero.",
		"Carro perso, cavallo ritrovato, conducente disperso. Ecco il bollettino della nebbia, dal piano di sopra.",
	},
	["und.weather_change.w26.murk.008"] = {
		"Un'erborista fra le bancarelle si riempie la bisaccia in tutta fretta. Lassù c'è nebbia, dice: le piante di Tirisfal si aprono con l'umido e si lasciano cogliere quasi senza fatica.",
		"I raccoglitori salgono finché dura la nebbia. Funghi e muschi, mi dice un'erborista dei Reietti, non sono mai così pungenti come quando hanno bevuto la nebbia.",
		"Nebbia vuol dire che i corrieri degli speziali escono in massa, con i cesti al braccio. C'è qualcosa, a Tirisfal, che si lascia prendere solo quando l'aria è umida e grigia.",
	},
	["und.weather_change.w26.murk.009"] = {
		"vede ogni lampada vicino ai pozzi degli ascensori avvolta in un tenue alone di foschia: l'umido spinto giù dalla nebbia ammorbidisce ogni fiamma.",
		"trova le torce vicino agli ascensori sfocate e cerchiate d'alone, la luce sbavata da un'aria fredda e bagnata scesa da Tirisfal.",
		"indugia dove le lampade più vicine ai pozzi brillano dentro piccoli globi di bruma, come candele viste attraverso un vetro sporco.",
	},
	["und.weather_change.w26.murk.010"] = {
		"Una guardia della Deathguard mi ha detto, mezzo scherzando, che la nebbia su Tirisfal sono i vecchi morti del regno che non si sono mai rialzati. Alla fine non ha riso.",
		"Quando la nebbia si posa su Tirisfal, dice una vecchia guardia, sono quelli che la piaga si è presa e tenuta, che camminano per i campi dove c'erano le fattorie. Lo dice come un bollettino del tempo.",
		"Fra le guardie gira un detto, mi raccontano: la nebbia su Tirisfal è la vecchia capitale che si ricorda di sé. Quaggiù nessuno lo ripete ad alta voce.",
	},
	["und.weather_change.w26.murk.011"] = {
		"Lassù c'è nebbia, dicono. Aspetto che passi. Le rovine hanno resistito fin qui, resisteranno ancora un po'.",
		"Nessuna fretta di salire con questa nebbia. Lordaeron è già caduta una volta, e preferirei non inciampare nei pezzi.",
	},
	["und.weather_change.w26.murk.012"] = {
		"vede un viaggiatore scendere dall'ascensore con una lanterna ancora accesa e alzata, servita a ogni passo nella nebbia di sopra, e spegnerne lo stoppino fra le dita con aria un po' imbarazzata.",
		"osserva un orco scendere con la lanterna alta davanti a sé, come se la nebbia lo avesse seguito dentro, e poi abbassarla piano quando le lampade della città prendono il suo posto.",
		"nota una corriera arrivare con una lanterna accesa in piena luce di lampade, dimenticata in mano dai tempi della nebbia, e soffocarla sotto il guanto.",
	},
	["und.weather_change.w26.murk.013"] = {
		"Meno facce vive del solito lungo l'anello. La nebbia su Tirisfal tiene i viaggiatori nelle locande lungo la strada, dice l'oste, e gli ascensori scendono mezzi vuoti.",
		"Gli ascensori continuano ad arrivare senza nessuno sopra. Nebbia di sopra: i vivi restano dove riescono a vedersi le mani.",
		"Calma alla banca, calma alla casa d'aste. Nessuno attraversa Tirisfal con una nebbia così se non è costretto, mi dice un impiegato, e i costretti sono meno di quanto si pensi.",
	},
	["und.weather_change.w26.murk.014"] = {
		"passa accanto a una fila di mantelli appesi ai pioli vicino a un braciere della locanda, che fumano piano mentre perdono la nebbia di Tirisfal.",
		"scorge l'aiutante dell'oste stendere mantelli da viaggio su una sbarra accanto al fuoco, grigi d'umido di nebbia, un vapore leggero che sale da ogni piega.",
		"gira attorno a una fila di stivali messi ad asciugare vicino a un braciere, ogni paio imperlato dell'umido sottile della nebbia di sopra, il cuoio che schiarisce asciugandosi.",
	},
	["und.weather_change.w26.rumble.001"] = {
		"segue con lo sguardo un velo sottile di polvere che cade da una giuntura della volta a ogni tuono lontano e si posa sul banco di una mercante, finché lei non copre la merce con un telo.",
		"si scuote dalla spalla una polvere finissima: il temporale di sopra stacca un po' del vecchio soffitto a ogni tuono.",
		"osserva la polvere colare tra due pietre della volta ogni volta che il temporale rotola lassù, una lenta clessidra che nessuno ha girato.",
	},
	["und.weather_change.w26.rumble.002"] = {
		"sente una fila di fiale di vetro tintinnare su uno scaffale mentre il tuono attraversa la pietra, e vede l'alchimista dietro il banco posarci sopra una mano aperta senza alzare gli occhi.",
		"nota le fiasche appese di una bancarella picchiettarsi a vicenda a ogni schianto lontano del temporale, e le dita lunghe del venditore fermarle una a una.",
		"coglie il tintinnio lieve di un intero scaffale di bottiglie che tremano insieme: molto più in alto, il fulmine è appena caduto vicino alle rovine.",
	},
	["und.weather_change.w26.rumble.003"] = {
		"Senti? È un tuono. O l'Apothecarium. In ogni caso non salgo a controllare.",
		"Quel brontolio o è un temporale su Tirisfal o è un esperimento finito male. Mi tengo il temporale.",
		"Un tuono, credo. Quaggiù si impara a non chiedersi cos'altro potrebbe essere.",
	},
	["und.weather_change.w26.rumble.004"] = {
		"Nei canali c'è una corrente che non avevo mai visto: l'acqua scivola verso gli scoli profondi, spinta da quella del temporale che entra dalle rovine.",
		"Temporale di sopra. I canali sotto le passerelle corrono svelti e mossi, schiaffeggiano la pietra, come se qualcuno avesse inclinato la città intera.",
		"Di solito l'acqua verde se ne sta ferma. Adesso si muove, increspata e frettolosa, nutrita da ogni grondaia che il temporale riempie lassù.",
	},
	["und.weather_change.w26.rumble.005"] = {
		"sente il vento del temporale trovare i pozzi degli ascensori e suonarli come il collo di una bottiglia, una lunga nota cava sospesa su tutto l'anello.",
		"si ferma quando dai pozzi scende un gemito profondo e tremolante: la burrasca su Tirisfal che soffia sulle bocche dei vecchi pozzi.",
		"ascolta un ululato basso che sale e scende da qualche parte sopra gli ascensori: il temporale suona la città come un fischietto d'argilla.",
	},
	["und.weather_change.w26.rumble.006"] = {
		"Una corriera scende con mezzo mantello; l'altra metà, dice, a quest'ora sarà sopra Brill. Il temporale lassù ha le sue idee.",
		"Il messaggero appena arrivato ha i capelli dritti in ogni direzione e un graffio lasciato da un ramo volante. Temporale su Tirisfal, dice, e le rovine ululano.",
		"Una messaggera entra pestando i piedi, gli occhi spiritati, il mantello a brandelli. Il vento lassù, racconta alla guardia, per poco non l'ha portata nel lago.",
	},
	["und.weather_change.w26.rumble.007"] = {
		"vede tutte le torce lungo l'anello piegarsi insieme dalla stessa parte, spinte da una raffica cacciata giù per i pozzi, e poi raddrizzarsi piano come se niente fosse.",
		"osserva le fiamme nelle gabbie di ferro appiattirsi e stirarsi di lato per un istante: il temporale lassù spinge aria dentro la città.",
		"nota la luce delle lampade tremare lungo tutto il corridoio in un'unica onda, dagli ascensori verso l'interno: il vento del temporale arriva dove non dovrebbe.",
	},
	["und.weather_change.w26.rumble.008"] = {
		"Temporale su Tirisfal. Bene. Che i crociati si lucidino l'armatura sotto quella roba.",
		"Tuoni lassù. Chissà dove, un soldato della Scarlet Crusade fa la guardia in una pozzanghera, e la cosa mi riposa moltissimo.",
	},
	["und.weather_change.w26.rumble.009"] = {
		"Dal temporale non mi arriva un suono, non davvero. Solo una pressione nelle orecchie, lenta e pesante, ogni volta che il tuono si appoggia sulla pietra di sopra.",
		"Non è proprio udire. Il temporale su Tirisfal arriva come una spinta sorda dietro le orecchie, e poi un ronzio leggero quando molla la presa.",
		"Il tuono, attraverso tutta questa roccia, si avverte più che sentirlo: un ingombro nei timpani, un fremito nei denti, sparito prima che riesca a dargli un nome.",
	},
	["und.weather_change.w26.rumble.010"] = {
		"osserva due Reietti appoggiarsi con tutto il peso a una botola di ferro nel muro e sprangarla, troncando il ruggito dell'acqua di tempesta che scendeva da un condotto dimenticato.",
		"vede un operaio calare una paratia di traverso su un canale; l'acqua torbida del temporale di sopra si accumula dietro, schiumosa e furiosa.",
		"si scosta per lasciar passare un Reietto con un lungo uncino di ferro diretto a una grata, dove il temporale ha incastrato rami e foglie strappati a Tirisfal.",
	},
	["und.weather_change.w26.rumble.011"] = {
		"Una vecchia guardia vicino alla banca smette di parlare a ogni tuono e comincia a contare sottovoce. Un'abitudine, dice, dell'assedio, quando le pietre volavano oltre le mura.",
		"Ogni volta che il temporale schiocca, la contabile dei Reietti accanto a me sussulta e poi liscia il registro, come se il tuono fosse una cosa che le hanno insegnato a ignorare, tanto tempo fa.",
		"Una guardia mi dice che il tuono le ricorda ancora la città che cade. Era sulle mura quando successe, racconta, e ogni temporale glielo riporta giù.",
	},
	["und.weather_change.w26.rumble.012"] = {
		"Le mie ginocchia sapevano del temporale prima del tuono. Pietra sopra, pietra sotto, e il tempo trova lo stesso le giunture.",
		"Un dolore sordo nelle spalle, e poi il primo brontolio lontano. Qualunque cosa la città tenga fuori, il temporale entra lo stesso, passando dalle spalle.",
		"Strano: sotto tutta questa roccia, il temporale lo sento ancora nei polsi, un brontolio sordo che arriva appena prima di quello vero.",
	},
	["und.weather_change.w26.rumble.013"] = {
		"vede le panche vicino alla locanda riempirsi di orchi e troll bagnati, che hanno deciso che sarà il temporale ad aspettare loro, e non il contrario.",
		"scorge un capannello di viaggiatori sistemarsi accanto alla porta della locanda con gli zaini ancora in spalla, la testa inclinata a ogni brontolio, per nulla ansiosi di risalire.",
		"passa accanto a un tauren seduto a terra vicino alla locanda, la schiena contro un pilastro, le orecchie che scattano a ogni rombo, ad aspettare che passi con la pazienza di una pietra.",
	},
	["und.weather_change.w26.rumble.014"] = {
		"Dai pozzi degli ascensori scende un odore acre di bruciato, come una selce colpita grande quanto una casa. Un fulmine, dicono le guardie, da qualche parte fra le rovine.",
		"Vicino agli ascensori l'aria sa per un attimo di ferro rovente e pietra spaccata. Una delle vecchie torri lassù è stata colpita, borbotta una guardia, come se se lo fosse meritato.",
		"Lassù fra le rovine è stato colpito qualcosa: lo si sente persino qui, un bruciato netto e pungente, e le guardie degli ascensori si guardano senza dire niente.",
	},
	["und.dawn.w28.dawn.001"] = {
		"guarda una pattuglia della Deathguard tornare giù dagli ascensori all'alba, con le armature imperlate dell'umido di Tirisfal.",
		"vede una pattuglia di ritorno scendere dall'ascensore all'alba e fermarsi un attimo, come se aspettasse che la città la riconoscesse.",
	},
	["und.dawn.w28.dawn.002"] = {
		"L'oste spazza via le briciole di ieri. Questa è l'alba, per quel che la città ne sa.",
		"Qualcuno spazza il pavimento della locanda e mette le sedie sui tavoli. I vivi hanno finito con i tavoli: è l'alba, dunque.",
	},
	["und.dawn.w28.dawn.003"] = {
		"Lassù è l'alba. Si capisce da quanta gente quaggiù ha improvvisamente fretta.",
		"L'alba, credo. Camminano tutti più svelti.",
	},
	["und.dawn.w28.dawn.004"] = {
		"nota fango fresco sulle piattaforme degli ascensori all'alba: i primi stivali della giornata si portano giù un po' di Tirisfal.",
		"vede scendere all'alba i primi erboristi, con la terra di Tirisfal ancora sui guanti.",
	},
	["und.dusk.w28.dusk.001"] = {
		"sente un banditore chiamare gli ultimi lotti della giornata, con la voce ormai roca: dev'essere il crepuscolo, lassù sopra le rovine.",
		"nota la bacheca delle aste che si svuota mentre si chiudono le ultime offerte del giorno. Sopra le rovine è arrivato il crepuscolo.",
	},
	["und.dusk.w28.dusk.002"] = {
		"Gli ospiti vivi tornano verso la locanda, fango sugli stivali e il crepuscolo sulle spalle. I morti non cambiano passo per niente.",
		"Facce stanche scendono dagli ascensori: viaggiatori tornati da Tirisfal prima del buio. Lassù è il crepuscolo.",
	},
	["und.dusk.w28.dusk.003"] = {
		"sente tacere l'addestramento verso il War Quarter: al crepuscolo gli addestratori congedano le reclute vive e tengono al lavoro quelle morte.",
		"si accorge che al crepuscolo il fracasso degli esercizi dal War Quarter si dirada, finché ai pali restano solo pochi Reietti instancabili.",
	},
	["und.dusk.w28.dusk.004"] = {
		"Direi che è il crepuscolo. Il venditore di formaggi mi ha appena chiuso bottega in faccia.",
		"Lassù deve farsi buio. La coda alla banca è sparita.",
	},
	["und.dusk.w28.dusk.005"] = {
		"Su Tirisfal sta calando la notte, immagino. Quaggiù il turno di notte è identico a quello di giorno, e sono svegli tutti e due.",
		"Lassù arriva il buio. Quaggiù non se n'è mai andato, così nessuno deve abituarcisi.",
	},
	["und.dusk.w28.dusk.006"] = {
		"nota i tavoli della locanda riempirsi mentre il crepuscolo scende sul mondo di sopra: escono i dadi, girano le coppe, le voci si abbassano.",
		"sente la locanda farsi più rumorosa a poco a poco: i vivi sono tornati dalle strade al crepuscolo e non hanno fretta di dormire.",
	},
	["und.dusk.w28.dusk.007"] = {
		"Al crepuscolo le pattuglie dei Reietti salgono con gli ascensori in silenzio. Qualunque cosa giri per Tirisfal di notte, vogliono incontrarla per prime.",
		"Il crepuscolo manda una fila di Deathguard su verso le rovine, armature opache, passi regolari. La notte di sopra è loro.",
	},
	["und.dusk.w28.dusk.008"] = {
		"Già il crepuscolo? La giornata è volata senza che me ne accorgessi.",
		"È già sera? Quaggiù non lo saprei mai, se qualcuno non me lo dicesse.",
		"Qualcuno dice che è il crepuscolo. Mi fido sulla parola.",
	},
	["und.dusk.w28.dusk.009"] = {
		"nota i mercanti che vendono ai vivi abbassare i prezzi al crepuscolo, per liberarsi del pane prima che indurisca.",
		"sente un venditore di pane gridare il prezzo del crepuscolo, la metà di prima, a chiunque mangi ancora.",
		"guarda le pagnotte del giorno andare via per poco a un banco vicino alla banca: la cosa più simile a un tramonto che questa città conosca.",
	},
	["und.jest.w28.jest.001"] = {
		"L'eco quaggiù è meravigliosa. Dici una cosa gentile e la città la sente tre volte.",
		"Grida sotto queste volte e l'eco ti risponde. La conversazione più educata che ho avuto in tutta la settimana.",
	},
	["und.jest.w28.jest.002"] = {
		"Ho chiesto indicazioni a una guardia e mi ha detto: 'in tondo'. Non aveva torto.",
		"Indicazioni per Undercity: gira intorno. Poi gira ancora un po'.",
	},
	["und.jest.w28.jest.003"] = {
		"Gli speziali hanno scritto 'non bere' su un barattolo. Trovo commovente che pensino ce ne sia bisogno.",
		"All'Apothecarium ogni bottiglia ha un'etichetta di avvertimento. Certe ne hanno due. Una dice soltanto: 'no'.",
	},
	["und.jest.w28.jest.004"] = {
		"Pure i topi, quaggiù, hanno l'aria di dover andare da qualche parte di importante.",
		"Ho visto un topo passare davanti a un formaggio intero senza fermarsi. Città indaffarata.",
	},
	["und.jest.w28.jest.005"] = {
		"L'oste ha detto che le stanze hanno vista. Sul muro. È un muro molto bello, va detto.",
		"Stanza con vista, mi avevano promesso. La vista è sulla pietra. Ottima pietra, per carità.",
	},
	["und.jest.w28.jest.006"] = {
		"A Undercity nessuno dice mai 'sul mio cadavere'. Sarebbe una scommessa troppo facile.",
		"Qui non minacci nessuno con 'sul mio cadavere'. Ti chiedono solo quale pezzo.",
	},
	["und.jest.w28.jest.007"] = {
		"Ho provato a mercanteggiare con un venditore quaggiù. Ha più pazienza di quanti anni ho io.",
		"Non contrattare mai con chi ha l'eternità dalla sua. Restereste lì tutti e due, ma solo a uno dei due darebbe fastidio.",
	},
	["und.jest.w28.jest.008"] = {
		"Le fogne qui fanno parte della città. E la città fa parte delle fogne. Su cosa sia venuto prima nessuno è d'accordo.",
		"È una città costruita in una fogna, o una fogna con dentro una città molto ambiziosa? Chiedo per un amico.",
	},
	["und.jest.w28.jest.009"] = {
		"La coda alla banca è l'unica cosa quaggiù più lenta degli ascensori.",
		"Sono in coda alla banca da così tanto che quello davanti a me ha cominciato a raccontarmi la sua vita. Tutta. Anzi, tutte e due.",
	},
	["und.jest.w28.jest.010"] = {
		"Ogni corridoio quaggiù l'ha costruito qualcuno che non si aspettava visite. Si vede.",
		"Questi corridoi non sono fatti per gli ospiti. Sono fatti per le bare, e le bare non chiedono cartelli.",
	},
	["und.npcd_guard_bye.w28.gbye.001"] = {
		"Va' pure. Resta sulle passerelle: i bordi dei canali sono viscidi.",
		"Tutto qui? Allora occhio ai bordi dei ponti. Le ringhiere, dove ci sono, non sono da fidarsi.",
	},
	["und.npcd_guard_bye.w28.gbye.002"] = {
		"Cammina con giudizio. La città si ricorda di chi ci ha fatto confusione.",
		"Io resto qui. Resto sempre qui. Cerca di non darmi un motivo per ricordarmi di te.",
	},
	["und.npcd_guard_bye.w28.gbye.003"] = {
		"Addio. Se vedi qualcosa di strano, probabilmente è normale. Se è molto strano, avvisa una guardia.",
		"Vai, vai. Qualcosa di insolito: segnalalo. Qualcosa di più insolito ancora: scappa, e poi segnalalo.",
	},
	["und.npcd_guard_bye.w28.gbye.004"] = {
		"Va'. La Dama Oscura tiene in ordine la sua città, e io il mio angolo.",
		"Vai in pace. Qui l'ordine regge perché quelli come me restano fermi molto, molto a lungo.",
	},
	["und.npcd_guard_bye.w28.gbye.005"] = {
		"Non fermarti lungo il giro degli abomini. Non si fermano, e non chiedono scusa.",
		"Fatti da parte quando passano quelli grossi. Vanno dove vanno, e basta.",
	},
	["und.npcd_guard_bye.w28.gbye.006"] = {
		"Buon viaggio, là sopra. Alla Scarlet Crusade non importa se arrivi o te ne vai.",
		"Su per gli ascensori e fuori, eh? Tieni d'occhio le strade di Tirisfal.",
	},
	["und.npcd_guard_bye.w28.gbye.007"] = {
		"Mh. Vai pure, allora.",
		"È tutto quello che ho da dirti. Torna alle tue faccende.",
	},
	["und.npcd_guard_bye.w28.gbye.008"] = {
		"Buon cammino. Il patto regge finché ognuno si ricorda le buone maniere.",
		"Gira pure come vuoi: l'Orda qui è di casa. Solo, tieni le mani dove le guardie possano vederle.",
	},
	["und.npcd_guard_directions.w28.gdir.001"] = {
		"La banca sta sull'anello esterno, nel Trade Quarter. Va' dietro a chiunque abbia la borsa piena: finiscono tutti lì.",
		"La banca? Anello esterno, Trade Quarter. Segui la folla e ci inciampi dentro.",
	},
	["und.npcd_guard_directions.w28.gdir.002"] = {
		"La casa d'aste è nel Trade Quarter, vicino alla banca. Porta pazienza: chi fa offerte quaggiù ne ha da vendere.",
		"Le aste si tengono nel Trade Quarter. Chiedi a chiunque stia gridando una cifra: ti indicherà la strada.",
	},
	["und.npcd_guard_directions.w28.gdir.003"] = {
		"La locanda è nel Trade Quarter. Letti per chi li usa, un angolo tranquillo per chi no.",
		"Ti serve la locanda? Trade Quarter, sull'anello esterno. L'oste tiene le lanterne accese a ogni ora.",
		"Riposo? La locanda, sull'anello del Trade Quarter. Di' all'oste che lo vuoi tranquillo: lo chiedono tutti.",
	},
	["und.npcd_guard_directions.w28.gdir.004"] = {
		"Maghi e stregoni stanno nel Magic Quarter. Quando l'aria comincia a sapere di rame, ci sei.",
		"Il Magic Quarter è in fondo ai corridoi che partono dall'anello. Giù le mani da tutto quello che ronza.",
	},
	["und.npcd_guard_directions.w28.gdir.005"] = {
		"Il War Quarter, per l'acciaio e l'addestramento. Segui il rumore di qualcuno che si prende una sgridata.",
		"Gli addestratori dei guerrieri stanno nel War Quarter. Lo riconosci dal fracasso, molto prima che dalle insegne.",
	},
	["und.npcd_guard_directions.w28.gdir.006"] = {
		"Il Rogues' Quarter? Cammina finché non hai la sensazione che qualcuno ti guardi. Poi cammina ancora un po'.",
		"Il Rogues' Quarter. Conta le monete prima di entrarci, e contale di nuovo quando ne esci.",
	},
	["und.npcd_guard_directions.w28.gdir.007"] = {
		"L'Apothecarium è dove lavora la Royal Apothecary Society. Bussa, aspetta, e non annusare niente.",
		"Alchimia ed erbe? L'Apothecarium. Se qualcosa là dentro ti gorgoglia contro, fa' un passo indietro: non ti sta facendo le feste.",
	},
	["und.npcd_guard_directions.w28.gdir.008"] = {
		"Il Royal Quarter è nel cuore della città, dove la Dama Oscura tiene corte. Vacci per affari, o non andarci.",
		"Al centro c'è il Royal Quarter. Le guardie lì parlano meno di me, e io non parlo molto.",
	},
	["und.npcd_guard_directions.w28.gdir.009"] = {
		"Per salire ci sono gli ascensori. Aspetta che la piattaforma si fermi del tutto prima di salirci: c'è chi se ne dimentica.",
		"Hai perso la strada? Segui l'anello finché non trovi un ascensore. Ce ne sono diversi, e nessuno ti giudicherà.",
		"Gli zeppelin? Non quaggiù. Prendi un ascensore, sali, e cerca la torre fuori, a Tirisfal.",
	},
	["und.npcd_innkeeper_bye.w28.ibye.001"] = {
		"Lascia pure qui la tua roba, se vuoi. Con questo freddo non si guasta niente, nemmeno i pettegolezzi.",
		"Esci? La lanterna vicino alla porta resta accesa per chi torna.",
	},
	["und.npcd_innkeeper_bye.w28.ibye.002"] = {
		"Attenzione all'ascensore, uscendo: verso la cima dà uno scossone.",
		"Occhio, salendo. La piattaforma trema sempre prima dell'ultimo tratto.",
	},
	["und.npcd_innkeeper_bye.w28.ibye.003"] = {
		"Torna quando la stanchezza si fa sentire. O anche prima: per me è lo stesso.",
		"Riposa bene, ovunque tu finisca. Se non è qui, ti perdono.",
	},
	["und.npcd_innkeeper_bye.w28.ibye.004"] = {
		"Arrivederci. A chi chiede, dirò che non ti ho mai visto. A meno che non paghi meglio.",
		"Addio. La discrezione è compresa nella stanza, senza sovrapprezzo.",
	},
	["und.npcd_innkeeper_bye.w28.ibye.005"] = {
		"Va' con prudenza. Gli ospiti che tornano mi piacciono: sono meno di quanto credi.",
		"Abbi cura di te, là fuori. Quaggiù una faccia nota è abbastanza rara da meritare di tenersela.",
	},
	["und.npcd_innkeeper_bye.w28.ibye.006"] = {
		"Vai, allora. Quando torni ci sarà una sedia libera contro il muro: di solito c'è.",
		"Vai pure. Ti tengo il tavolo d'angolo; tanto non lo vuole nessuno.",
	},
	["und.npcd_innkeeper_bye.w28.ibye.007"] = {
		"Già via? Certi ospiti hanno fretta, altri no. Ho smesso di indovinare chi è chi.",
		"Hai fretta? Vai, vai. Questa locanda ha aspettato più a lungo per molto meno.",
	},
	["und.npcd_innkeeper_bye.w28.ibye.008"] = {
		"Addio. Pulisciti gli stivali quando rientri: il fango delle fogne arriva dappertutto.",
		"Statti bene. E se torni con addosso l'odore dell'Apothecarium, la panca di lato, non il letto.",
	},
	["und.npcd_innkeeper_news.w28.inews.001"] = {
		"Un corriere è sceso da Tirisfal e se n'è andato senza un guanto. Sta sul mio bancone da tre giorni: nessuno lo reclama.",
		"Qualcuno ha lasciato un guanto solo sul bancone. Sono tre giorni. Comincio a pensare che la mano tornerà a prenderselo.",
	},
	["und.npcd_innkeeper_news.w28.inews.002"] = {
		"La Deathguard ha mandato giù una compagnia a riposare. I più silenziosi siedono in fondo e non dicono niente per ore.",
		"Sono arrivati soldati dai presidi della Deathguard. Di Tirisfal parlano poco: se ne stanno seduti, e basta.",
	},
	["und.npcd_innkeeper_news.w28.inews.003"] = {
		"Si dice che l'Apothecarium cerchi topi. Grossi. Nessuno ha chiesto a cosa servano.",
		"Gli speziali comprano topi un'altra volta. La mia cantina non è mai stata così frequentata.",
	},
	["und.npcd_innkeeper_news.w28.inews.004"] = {
		"La settimana scorsa ho avuto un tauren che ha sbattuto le corna contro ogni arco del Trade Quarter. Ogni volta chiedeva scusa.",
		"Il tauren che alloggia di sopra ha smesso di chiedere scusa agli stipiti. Sono arrivati a un accordo.",
	},
	["und.npcd_innkeeper_news.w28.inews.005"] = {
		"Qualcuno incide segni sui pali degli ascensori. Le guardie dicono che non è niente. L'hanno detto due volte.",
		"Ci sono graffi nuovi sui montanti degli ascensori. Niente di che, giurano le guardie. Ma intanto ci passano più spesso.",
	},
	["und.npcd_innkeeper_news.w28.inews.006"] = {
		"Un carico di sali per l'imbalsamazione è sparito tra la banca e l'Apothecarium. Un tragitto corto, per perderci un carro.",
		"Qualcuno ha perso un'intera cassa di sali diretta agli speziali. In un canale, pare. Nessuno ci entrerà a cercarla.",
	},
	["und.npcd_innkeeper_news.w28.inews.007"] = {
		"Due sacerdoti hanno discusso a quel tavolo finché la lampada non si è spenta: se un'anima si ricorda il corpo che ha lasciato. Non ha vinto nessuno.",
		"Due sacerdoti dell'Ombra Dimenticata sono rimasti ore su una sola coppa, a discutere dell'anima. La coppa è rimasta piena.",
	},
	["und.npcd_innkeeper_news.w28.inews.008"] = {
		"I custodi dei pipistrelli dicono che le bestie sono irrequiete. I pipistrelli, sostengono, sanno sempre le cose per primi.",
		"Dicono i custodi dei pipistrelli che le bestie non trovano pace. Quando i pipistrelli si agitano, giurano, sta arrivando qualcosa.",
	},
	["und.npcd_merchant_bye.w28.mbye.001"] = {
		"Torna quando la borsa si riempie. La merce cambia; i miei prezzi sono una questione di principio.",
		"Ripassa con più monete. Avrò cose nuove, e lo stesso sorriso.",
	},
	["und.npcd_merchant_bye.w28.mbye.002"] = {
		"Un piacere. Dillo ai tuoi amici, se ne hai. Se non ne hai, dillo ai nemici.",
		"Spargi la voce. Amici, rivali, chiunque ascolti: le monete valgono uguale da chiunque arrivino.",
	},
	["und.npcd_merchant_bye.w28.mbye.003"] = {
		"Fatto e pagato. Vai, prima che mi venga un attacco di generosità.",
		"È stato un piacere. Ora va', prima che ti convinca a prendere qualcosa che non ti serve.",
	},
	["und.npcd_merchant_bye.w28.mbye.004"] = {
		"Occhio al canale, uscendo. Quello che ci cade dentro non torna più.",
		"Tienilo stretto quando attraversi i ponti. Non vendo due volte quello che la melma si è già presa.",
	},
	["und.npcd_merchant_bye.w28.mbye.005"] = {
		"Usalo bene. Mi piace pensare che quello che vendo finisca in un posto migliore di questo banco.",
		"Trattalo bene. Quasi niente di ciò che esce da questo banco torna a raccontarmi com'è andata.",
	},
	["und.npcd_merchant_bye.w28.mbye.006"] = {
		"La pace della Dama Oscura sulla tua strada.",
		"Cammina nella pace della Dama Oscura, e spendi nella mia.",
	},
	["und.npcd_merchant_bye.w28.mbye.007"] = {
		"La prossima volta porta una sacca. Le casse non le presto.",
		"Con il ritmo con cui compri, ti servirà uno zaino più grande. Alla prossima, magari.",
	},
	["und.npcd_merchant_bye.w28.mbye.008"] = {
		"Statti bene. Di' a Orgrimmar che a Undercity si commercia onestamente.",
		"Addio. Le nostre merci arrivano fin dove arrivano gli zeppelin, e l'Orda lo sa.",
	},
	["und.npcd_merchant_news.w28.mnews.001"] = {
		"Il lino scarseggia: metà della stoffa di Tirisfal finisce dritta in bende.",
		"Il lino non resta sugli scaffali. Viene strappato per farne bende prima ancora di arrivare da me.",
	},
	["und.npcd_merchant_news.w28.mnews.002"] = {
		"All'asta i prezzi sono impazziti, questa settimana. Qualcuno compra ogni erba della città.",
		"Qualcuno sta facendo incetta di erbe. Tutto quanto, fino all'ultimo stelo. Gli speziali sono furiosi.",
	},
	["und.npcd_merchant_news.w28.mnews.003"] = {
		"Lo zeppelin da Orgrimmar è arrivato in ritardo con casse di pelli. Buon cuoio: sa ancora di polvere.",
		"Pelli da Durotar, con l'ultimo zeppelin. Sanno ancora di aria aperta, che quaggiù è un buon argomento di vendita.",
	},
	["und.npcd_merchant_news.w28.mnews.004"] = {
		"Si dice che la Deathguard voglia olio per lampade a barili. Vuol dire turni lunghi, da qualche parte.",
		"La Deathguard si è presa tutto il mio olio per lampade. Quando i soldati comprano luce, c'è qualcosa che li tiene all'erta.",
		"Manca l'olio per le lampade. La Deathguard ne ha portato un carro su a Tirisfal, e ai mercanti nessuno spiega perché.",
	},
	["und.npcd_merchant_news.w28.mnews.005"] = {
		"Dei mercanti goblin sono scesi con lo zeppelin e hanno abbassato i prezzi a mezzo anello. Se ne sono andati prima che qualcuno potesse lamentarsi.",
		"Sono passati i goblin, a vendere sottocosto. Ora se ne sono andati e vendiamo tutti sottocosto. Grazie, goblin.",
	},
	["und.npcd_merchant_news.w28.mnews.006"] = {
		"Le candele costano poco, questo mese: i candelai ne hanno fatte troppe per un raduno poi annullato.",
		"Candele a scatole, a metà prezzo. Un raduno è saltato e i candelai sono rimasti con tutta la merce.",
	},
	["und.npcd_merchant_wares.w28.mwares.001"] = {
		"Corda, ganci, una buona lanterna. Quaggiù servono tutte e tre più spesso di quanto pensi.",
		"Ganci per lanterne, catene, rotoli di corda catramata. Niente di bello. Tutto utile.",
	},
	["und.npcd_merchant_wares.w28.mwares.002"] = {
		"Fiale, tappi, mortai e pestelli. Gli speziali comprano all'ingrosso; tu puoi prenderne anche uno solo.",
		"Soprattutto vetreria. Fiasche, fiale, e i tappi giusti. In questa città tutti stanno distillando qualcosa.",
	},
	["und.npcd_merchant_wares.w28.mwares.003"] = {
		"Cibo per i vivi, oli per gli altri. Tengo tutt'e due, e non giudico nessuno.",
		"Pane e formaggio da quella parte, unguenti e oli conservanti da questa. Prendi quello che il tuo corpo chiede.",
		"Carne secca per chi mangia, ago e budello per chi si ricuce. Quasi tutti vogliono l'una o l'altra cosa.",
	},
	["und.npcd_merchant_wares.w28.mwares.004"] = {
		"Stoffa, filo, tinture in ogni sfumatura di scuro. Il nero va molto. Anche un nero leggermente diverso.",
		"Tinture? Ho il nero, il nero più scuro, e un viola che è quasi nero. Quaggiù vanno di moda.",
	},
	["und.npcd_merchant_wares.w28.mwares.005"] = {
		"Frecce, pallottole, qualche lama dal filo onesto. Niente di elegante, ma funziona tutto.",
		"Munizioni, pietre per affilare, una rastrelliera di acciaio semplice. Guarda quanto vuoi: toccare non costa niente, finché non si rompe.",
	},
	["und.npcd_merchant_wares.w28.mwares.006"] = {
		"Erbe, radici, qualche cosa in barattolo che preferisco non nominare. Tutto fresco, a modo suo.",
		"Erbe secche a sinistra, roba sotto aceto a destra. I barattoli non si aprono per annusare.",
	},
	["und.npcd_trainer_open.w28.topen.001"] = {
		"Entra. Prima le lezioni, poi le domande, le scuse mai.",
		"Le mie regole sono poche: ascolta, esercitati, e non farmi perdere tempo. Entra pure.",
	},
	["und.npcd_trainer_open.w28.topen.002"] = {
		"Bene, sei qui. Sono quelli che smettono di venire a preoccuparmi.",
		"Ah. Eccoti. Ogni visita è una piccola vittoria sulla pigrizia: la mia quanto la tua.",
	},
	["und.npcd_trainer_open.w28.topen.003"] = {
		"Piano, per favore. Per imparare serve una stanza silenziosa, e questa città ne ha in abbondanza.",
		"Abbassa la voce. La pietra porta lontano ogni suono, e preferisco che porti le lezioni.",
	},
	["und.npcd_trainer_open.w28.topen.004"] = {
		"Sei qui e mi ascolti. È già metà del lavoro.",
		"Guarda me. Imparare è per metà presentarsi e per l'altra metà non andarsene.",
	},
	["und.npcd_trainer_open.w28.topen.005"] = {
		"Vediamo quanto ti è rimasto dell'ultima lezione. Poi ci aggiungiamo qualcosa.",
		"Prima di cose nuove, dimmi cosa ricordi. La memoria è il primo attrezzo, e il più economico.",
	},
	["und.npcd_trainer_open.w28.topen.006"] = {
		"La Dama Oscura vuole la sua città piena di gente che conosce il proprio mestiere. Dunque: cominciamo.",
		"In questa città si insegna senza catene, e ci si aspetta che il sapere si usi allo stesso modo. Cominciamo.",
		"Volontà ed esercizio: è tutto ciò che posso darti. Il resto tocca a te portarlo.",
	},
	["und.pray.w28.pray.001"] = {
		"Qualunque cosa vegli nei luoghi profondi: che la pietra regga sopra questa città, e che le lampade durino più del buio.",
		"Potenze silenziose sotto la terra, tenete in piedi le volte ancora per un po'.",
	},
	["und.pray.w28.pray.002"] = {
		"Per chi riposava in queste cripte prima che arrivasse la città: che perdoni il rumore sopra di sé.",
		"Morti antichi di queste volte, quelli che non si sono mai svegliati: dormite pure. I nuovi inquilini non vogliono fare del male.",
	},
	["und.pray.w28.pray.003"] = {
		"Qualunque cosa ascolti nel buio: dammi una mente lucida e una volontà libera, e che nessuno mi tolga né l'una né l'altra.",
		"Buio che ascolti, fa' che i miei pensieri restino miei. Non chiedo altro a nessuna potenza.",
		"Che la mia volontà resti mia. Se qualcosa ascolta, abbia pure il mio grazie; nient'altro.",
	},
	["und.pray.w28.pray.004"] = {
		"Per il regno che sorgeva sopra queste cantine, e per la gente che non l'ha visto cadere: pace.",
		"Pace al Lordaeron che fu. Qualunque cosa ascolti le preghiere delle rovine, ascolti questa.",
	},
	["und.pray.w28.pray.005"] = {
		"Morti silenziosi, vegliate sulle strade di sopra mentre le percorro.",
		"Voi che riposate, vegliate sui vivi e su chi cammina pur essendo morto. Prenderò la parte che mi spetta.",
	},
	["und.pray.w28.pray.006"] = {
		"Luoghi profondi, più antichi di ogni re: ciò che è sepolto resti sepolto, a meno che non scelga di rialzarsi libero.",
		"Pietra antica, buio più antico: che qui non si svegli niente che non sia padrone di sé.",
	},
	["und.pray.w28.pray.007"] = {
		"Ombra Dimenticata, i sacerdoti dicono che ci hai ascoltati quando nient'altro voleva farlo. Ascolta me, adesso, almeno un poco.",
		"Ombra che ricordi i dimenticati, tieni lontane da me le catene che portavo un tempo.",
	},
	["und.pray.w28.pray.008"] = {
		"Spiriti, antenati, chiunque senta una voce viva così sottoterra: riportatemi su, all'aria aperta.",
		"Antenati, siamo lontani dalle vostre terre. Se mi sentite sotto tutta questa pietra, restatemi vicini.",
	},
	["und.pray.w28.pray.009"] = {
		"Per chiunque percorra questi anelli in solitudine: che qualcuno si fermi a parlargli.",
		"Che nessuno in questa città resti senza una parola. È tutta qui, la mia preghiera.",
		"Qualunque cosa ascolti le preghiere piccole: manda un po' di compagnia a chi quaggiù è rimasto solo.",
	},
	["und.reputation_change.w28.standing.001"] = {
		"si raddrizza un poco mentre percorre l'anello: da qualche parte, un nome è stato scritto con un po' più di benevolenza.",
		"prosegue con la leggerezza appena percettibile di chi ha visto crescere il proprio nome, anche se la pietra intorno non dà segno di accorgersene.",
	},
	["und.reputation_change.w28.standing.002"] = {
		"La fiducia, in una città di morti, è lenta, asciutta, e vale più delle monete. Adesso ne ho un po' di più.",
		"Qualcuno adesso ha un'opinione migliore di me. Qui, dove nessuno ha fretta di pensare qualcosa, conta.",
	},
	["und.reputation_change.w28.standing.003"] = {
		"Più in alto nei registri di qualcuno. Quaggiù è praticamente una parata.",
		"Qualcuno quaggiù mi apprezza un po' di più. Cercherò di non montarmi la testa.",
	},
	["und.reputation_change.w28.standing.004"] = {
		"Il mio nome adesso pesa qualcosa, sotto queste volte. Lo porterò con attenzione: qui si ricorda tutto.",
		"Tenuto in gran conto, direbbero. Una città che serba rancore così a lungo, a quanto pare, serba anche i debiti di gratitudine.",
	},
	["und.reputation_change.w28.standing.005"] = {
		"Qualcuno ha segnato il mio nome un po' più in basso. In una città che non dimentica niente, farò bene a ricordarmene anch'io.",
		"Uno sguardo più freddo, da qualche parte. Le volte non cambiano, ma il gelo lo sento lo stesso.",
	},
	["und.reputation_change.w28.standing.006"] = {
		"cammina con un po' più di cautela lungo l'anello, con un credito perduto da qualche parte alle spalle, come una moneta caduta.",
		"abbassa lo sguardo al passaggio di due guardie, sapendo che qualcuno, da qualche parte, adesso pensa un po' meno bene di {g:lui|lei}.",
		"si ferma su un ponte e stringe la mascella. Un favore è stato speso, e la città tiene i conti con cura.",
	},
	["und.toast.w28.toast.001"] = {
		"Lampade di Undercity, questa è per voi: non avete mai chiesto una volta di essere spente.",
		"Un brindisi alle lampade di quaggiù. Instancabili, tutte quante.",
		"Ai lampionai, ovunque si nascondano. Non ne ho mai visto uno, e le lampade sono sempre accese.",
	},
	["und.toast.w28.toast.002"] = {
		"Alle guardie degli ascensori: che le catene reggano e le chiacchiere restino brevi.",
		"Alla salute di chi ingrassa le catene degli ascensori. Nessuno lo ringrazia, e tutti gli devono qualcosa.",
	},
	["und.toast.w28.toast.003"] = {
		"Alla libera volontà! Bevetela finché ce l'avete, e tenetevi la coppa.",
		"Un brindisi allo scegliere da sé. Qualunque cosa ci sia nella coppa, almeno l'ho scelta io.",
	},
	["und.toast.w28.toast.004"] = {
		"Beviamo agli speziali, e a qualunque cosa ci abbiano messo dentro. Speriamo sia solo birra.",
		"Salute, Apothecarium. Questa coppa è normalissima, non c'è dubbio. O quasi.",
	},
	["und.toast.w28.toast.005"] = {
		"Ai ponti sopra i canali. Che nessuno li attraversi dopo questa coppa.",
		"Bevete, ma occhio al canale tornando. La melma non accetta scuse.",
	},
	["und.toast.w28.toast.006"] = {
		"Al Lordaeron di sopra, e a ciò che resiste sotto di lui.",
		"Un sorso per il regno che è caduto, e uno per la città che non ha voluto cadere.",
	},
	["und.toast.w28.toast.007"] = {
		"A noi, che siamo tornati senza che nessuno ce lo chiedesse e siamo rimasti senza permesso.",
		"Alzate le coppe, amici morti: una volta ci avevano dato per persi, e guardateci adesso, a bere.",
	},
	["und.toast.w28.toast.008"] = {
		"Al patto che ci ha portati qui. Che regga, e che la birra di quaggiù migliori.",
		"Alziamola per l'angolo più strano dell'Orda. Freddo, silenzioso, e dalla nostra parte.",
	},
	["und.toast.w28.toast.009"] = {
		"Su le coppe per l'oste, che non chiede mai che cosa sia un ospite, ma solo che cosa prenderà.",
		"Alla salute di un oste che serve vivi e morti dalla stessa botte.",
		"Una coppa per chi tiene questa locanda. Niente domande, bevande fresche, misure oneste.",
	},
]==])
