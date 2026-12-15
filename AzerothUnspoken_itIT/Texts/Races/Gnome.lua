-- Base texts in Italian, ADR 0063: the lines of the gnome only (a rule that asks exactly this race and no class). One
-- source per pack, context "race:gnome": built at login only for a character of this race, let go otherwise (LANG-2).
-- The rules are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("race:gnome", "itIT", "base_combat", [==[
	["battle.gnome.01"] = {
		"Calcolo le probabilità... no, meglio non saperle. All'attacco!",
		"Teoria interessante: se corro abbastanza veloce, non mi prende. Verifichiamo!",
	},
	["victory.gnome.01"] = {
		"Esattamente come previsto! Più o meno. Diciamo meno.",
		"Annotare: approccio diretto efficace, ma rumoroso. Molto rumoroso.",
	},
	["race.gnome.battle.001"] = {
		"Per Gnomeregan! E per il diritto di finire il mio pranzo!",
		"Gnomeregan non è perduta finché uno gnomo combatte ancora per lei!",
		"Ricordate Gnomeregan! Poi smettete di ricordare e abbassatevi!",
	},
	["race.gnome.battle.002"] = {
		"Taglia, velocità, portata. Pesa probabilmente il doppio di me. Va bene: il peso è solo un numero.",
		"Angoli, distanze, lo spiraglio sotto la sua guardia. I piccoli vedono i pezzi che i grandi dimenticano.",
		"Calma. Ragiona. Ogni macchina ha un bullone allentato, e anche ogni bruto.",
	},
	["race.gnome.battle.003"] = {
		"scarta di lato con un saltello rapido: un bersaglio minuscolo, e troppo veloce per essere facile.",
		"raddrizza le spalle strette e guarda in su con tutta la furia di una persona molto più grande.",
		"molleggia una volta sulle punte, come una molla caricata fino all'ultimo scatto.",
	},
	["race.gnome.lowhp.001"] = {
		"Danni critici. Deviare tutta l'energia sulle gambe. O sulle braccia. In un punto utile!",
		"Integrità strutturale: preoccupante. Avanti lo stesso, non c'è un ricambio.",
		"Spie d'allarme ovunque. Ignora quelle che non puoi riparare.",
	},
	["race.gnome.lowhp.002"] = {
		"Sto bene! Più o meno! Qualcuno, chiunque, una mano per favore!",
		"Questo non era nei piani. Vorrei rivedere i piani!",
	},
	["race.gnome.threat.001"] = {
		"So esattamente quali parti di te reggono il peso. Indietro.",
		"Attenzione. Piccolo non vuol dire innocuo: chiedi a chiunque abbia provato a pestarmi.",
	},
	["race.gnome.victory.001"] = {
		"Ipotesi confermata! Principalmente colpendolo finché non ha smesso.",
		"Dati sul campo eccellenti. Eccellentissimi. Qualcuno mi tenga gli appunti, mi tremano le mani.",
		"E questa, signore e signori, è scienza applicata.",
	},
	["race.gnome.victory.002"] = {
		"Una cosa in meno tra noi e la strada di casa. È una lista lunga, ma si accorcia.",
		"Per Gnomeregan. A bassa voce, così nessuno chiede perché mi si è incrinata.",
		"Le piccole vittorie si sommano. È così che si costruisce qualsiasi cosa, città comprese.",
	},
	["race.gnome.victory.003"] = {
		"Più sono grossi, più i calcoli danno soddisfazione.",
		"Leva, tempismo e un pizzico di cattiveria. I tre pilastri dell'ingegneria gnomesca.",
	},
	["race.gnome.battle.w09.001"] = {
		"Per Tinker Town, e per ogni gnomo uscito dal buio!",
		"Anche gli esuli di Gnomeregan combattono! Vieni a scoprire come!",
		"Per l'Alto Inventore! Attento agli stinchi!",
	},
	["race.gnome.battle.w09.002"] = {
		"Sei proprio grosso. Vuol dire solo che c'è più roba da colpire.",
		"Grosso, lento e in mezzo ai piedi. Due su tre li posso sistemare.",
		"Accidenti, quanto sei alto. Le cose alte cadono da più in alto, sai.",
	},
	["race.gnome.battle.w09.003"] = {
		"Respira, misura, muoviti. Il panico è solo un calcolo fatto troppo in fretta.",
		"Rallenta i pensieri, accelera i piedi. Il trucco è tutto lì.",
		"Prima si misura. Alla paura lascio gli avanzi.",
	},
	["race.gnome.battle.w09.004"] = {
		"si abbassa sotto il primo colpo con due dita di margine, che per uno gnomo è un margine generoso.",
		"sguscia in un varco dove nessun combattente più alto riuscirebbe mai a passare.",
	},
	["race.gnome.battle.w09.005"] = {
		"Ottimo! Una prova pratica! Adoro le prove pratiche!",
		"Collaudo sul campo numero uno: si comincia!",
	},
	["race.gnome.battle.w09.006"] = {
		"I sopravvissuti raccontano che i trogg salirono dal profondo senza preavviso. Questo, almeno, ha avuto la creanza di farsi vedere.",
		"Gnomeregan è caduta per colpa di cose strisciate su dagli abissi. Questo invece mi sta davanti, in piena vista. Meglio.",
	},
	["race.gnome.battle.w09.007"] = {
		"Avanti, sottovalutami. Lo fanno tutti, una volta.",
		"Guarda quaggiù. Sì, quaggiù. È l'ultimo errore che ti concedo.",
	},
	["race.gnome.battle.w09.008"] = {
		"pianta gli stivaletti ben larghi e sorride al nemico dal basso, perché è l'unica direzione disponibile.",
		"si piazza sulle gambe, rovescia la testa all'indietro per incrociare lo sguardo del nemico e si rifiuta di sembrare {g:impressionato|impressionata}.",
	},
	["race.gnome.battle.w09.009"] = {
		"Uscite individuate: a sinistra, a destra, e dritto fra le sue gambe. Adesso cerchiamo di non usarle.",
		"Tre vie di fuga, contando quella che gli passa sotto. Gli gnomi contano sempre quella che passa sotto.",
	},
	["race.gnome.battle.w09.010"] = {
		"Il popolo di Mekkatorque non scappa! Al massimo si ricolloca tatticamente, e oggi nemmeno quello!",
		"Gli gnomi non si ritirano! Si riposizionano! E in questo momento non ci riposizioniamo affatto!",
	},
	["race.gnome.battle.w09.011"] = {
		"Le probabilità sono pessime. Bene. È nelle probabilità pessime che stanno i risultati interessanti.",
		"Sulla carta i numeri sono brutti. Ma la carta non tiene mai conto di uno gnomo testardo.",
	},
	["race.gnome.battle.w09.012"] = {
		"Avevo dei piani per la prossima ora. Piani dettagliati. Tu non c'eri.",
		"Questo non era in agenda, e la mia agenda è molto accurata.",
	},
	["race.gnome.battle.w09.013"] = {
		"corregge la posizione di un pollice appena, con cura, come chi tara uno strumento delicato.",
		"flette una volta le dita minute, rapide e precise, come si prova una molla prima di caricarla.",
	},
	["race.gnome.battle.w09.014"] = {
		"Facciamo in fretta. Ho lasciato a metà un pensiero ottimo.",
		"Sbrighiamoci, per favore. Ero nel bel mezzo di un'idea.",
	},
	["race.gnome.battle.w09.015"] = {
		"Combatti come se la città fosse ancora laggiù ad aspettarci. In un certo senso, lo è.",
		"Sotto le montagne, Gnomeregan aspetta ancora. Vorrei essere {g:vivo|viva}, il giorno che torneremo a prenderla.",
	},
	["race.gnome.battle.w09.016"] = {
		"Ironforge non ci ha aperto le porte perché io perdessi contro una cosa così. Concentrati.",
		"I nani hanno dato un tetto al mio popolo. Il minimo che posso fare è non farmi schiacciare all'aperto.",
	},
	["race.gnome.battle.w09.017"] = {
		"Basso, svelto e molto arrabbiato! Tocca a te!",
		"Avanti, allora! Piccolo e veloce batte grosso e lento!",
		"Ho metà della tua altezza e il doppio del tuo fegato! Vediamo!",
	},
	["race.gnome.battle.w09.018"] = {
		"Forza! Gomiti fuori, testa bassa, cervello acceso!",
		"Ci siamo! Prima l'ingegno, tutto il resto dopo!",
		"Tutte le mani sul problema! Be', le mie due!",
	},
	["race.gnome.battle.w09.019"] = {
		"Il cuore batte come un pistone allentato. Va bene. Anche un pistone allentato fa girare la ruota.",
		"Ho paura. Bene. Uno gnomo spaventato nota tutto, e notare è metà della vittoria.",
	},
	["race.gnome.battle.w09.020"] = {
		"squadra il nemico dalla testa ai piedi, cosa che richiede un bel po', e stringe gli occhi davanti a ciò che vede.",
		"studia il nemico che avanza con occhi vivi e svelti, come un rompicapo che ha avuto la sciocca idea di reagire.",
	},
	["race.gnome.battle.w09.021"] = {
		"Oh, magnifico. Un'altra cosa enorme senza alcun senso dello spazio personale.",
		"Possibile che quaggiù sia tutto grosso il doppio di me e di pessimo umore?",
	},
	["race.gnome.lowhp.w09.001"] = {
		"Rapporto danni: ovunque. Morale: chissà come, ancora in funzione.",
		"Ogni indicatore sul rosso. Be', almeno il rosso è un colore allegro.",
		"Troppe falle per contarle. Tappa la più grossa e con le altre discuti dopo.",
	},
	["race.gnome.lowhp.w09.002"] = {
		"Non adesso! Non ho provato neanche la metà delle cose che volevo provare!",
		"Assolutamente no! Ho una lista, e sono {g:lontanissimo|lontanissima} dalla fine!",
	},
	["race.gnome.lowhp.w09.003"] = {
		"Non qui. Gnomeregan ha già perso abbastanza gnomi.",
		"No. Il mio popolo non può permettersi di perderne un altro. In piedi, pensa, esci di qui.",
		"Ne abbiamo lasciati troppi sotto la montagna. Non mi aggiungo a quel conto.",
	},
	["race.gnome.lowhp.w09.004"] = {
		"vacilla, si riprende e sbatte forte le palpebre, come una lampada che decide se restare accesa.",
		"ondeggia sui piedi minuti e scuote la testa di scatto, come per rimettere al suo posto qualcosa che si è allentato.",
	},
	["race.gnome.lowhp.w09.005"] = {
		"Bersaglio piccolo, sempre più piccolo! Qualcuno mi dica che è un bene!",
		"Sono un bersaglio difficile, e sempre di più! Soprattutto perché di me ne resta meno!",
	},
	["race.gnome.lowhp.w09.006"] = {
		"Pensa. Una scivolata, una torsione, un varco in cui infilarsi. Gli gnomi escono dai posti stretti: è quello che facciamo.",
		"C'è sempre un'uscita per chi è abbastanza piccolo da trovarla. Trovala.",
	},
	["race.gnome.lowhp.w09.007"] = {
		"Non ancora! Prima devo rivedere Gnomeregan!",
		"Non ho finito! C'è una città sotto le montagne che mi aspetta!",
		"Non mi avrai! Qualcuno deve riprendersi Gnomeregan, e mi sono {g:offerto|offerta} io!",
	},
	["race.gnome.threat.w09.001"] = {
		"Vattene. Sono {g:piccolo|piccola}, sono {g:furbo|furba}, e non ho niente di meglio da fare che rovinarti la giornata.",
		"Sparisci. Mi manca l'altezza, non le idee.",
		"Pensaci bene. Quello che mi manca in portata lo recupero in dispetto.",
	},
	["race.gnome.threat.w09.002"] = {
		"I trogg ci hanno preso un'intera città. Tu da me non avrai neanche un palmo.",
		"Il mio popolo ha perso Gnomeregan. Da allora siamo diventati molto testardi sul perdere altro.",
	},
	["race.gnome.victory.w09.001"] = {
		"Ed eccolo giù. La fisica resta imbattuta.",
		"Quasi tutto il lavoro l'ha fatto la gravità. Il merito me lo prendo lo stesso.",
	},
	["race.gnome.victory.w09.002"] = {
		"Ecco il tremito, puntuale con un minuto buono di ritardo. I nervi non sono mai stati la parte meglio tarata di uno gnomo.",
		"Adesso le mani tremano, a cose fatte. Chi ha progettato i nervi non li ha mai collaudati sotto sforzo.",
	},
	["race.gnome.victory.w09.003"] = {
		"si spolvera le maniche e si erge in tutta la sua statura, cosa che non richiede alcun tempo.",
		"si raddrizza il colletto con grande dignità, tutta concentrata in una persona molto piccola.",
	},
	["race.gnome.victory.w09.004"] = {
		"Se solo i trogg fossero caduti con questa facilità. Un'intera città avrebbe ancora le sue lampade accese.",
		"Questo è stato facile. I trogg no, ed è per questo che combatto quassù invece di vivere laggiù.",
	},
	["race.gnome.victory.w09.005"] = {
		"Hai visto? Raccontalo a qualcuno alto: a lui crederanno.",
		"Spero che qualcuno l'abbia visto. Raccontatelo a qualcuno di alto, che si sente più lontano.",
	},
	["race.gnome.victory.w09.006"] = {
		"Annotato: si sbilanciava da un lato e abbassava la guardia nel girarsi. Il prossimo durerà meno.",
		"Dati utili. Annunciava ogni colpo grosso con largo anticipo. Lo schema me lo ricordo.",
	},
	["race.gnome.victory.w09.007"] = {
		"La prossima volta prenditela con qualcuno della tua taglia. Ah, già. Della mia taglia non c'è nessuno. Che fortuna.",
		"Ecco cosa succede a guardare la gente dall'alto in basso. Alla lettera, in questo caso.",
	},
	["race.gnome.victory.w09.008"] = {
		"osserva il nemico caduto con franco interesse scientifico, poi si ricorda delle buone maniere e distoglie lo sguardo.",
		"si accovaccia a studiare come è caduto il nemico, solo per ricerca, e si rialza prima che qualcuno possa commentare.",
	},
	["race.gnome.victory.w09.009"] = {
		"Un altro scontro vinto. Gli gnomi sono bravi con le piccole vittorie: perdere una città ti insegna a collezionarle.",
		"Una vittoria piccola. Il mio popolo ha imparato a impilarle con cura, come mattoni per più avanti.",
	},
	["race.gnome.victory.w09.010"] = {
		"Tutto qui? Avevo preparato almeno altre quattro idee.",
		"Oh. Già finito? Avevo pronto un intero piano di riserva.",
	},
	["race.gnome.victory.w09.011"] = {
		"Di nuovo silenzio. Un momento per controllare cosa fa male; il resto lo registro dopo.",
		"Finita. Inventario: tutto attaccato, qualche ammaccatura nuova, niente che non vada via con una lucidata.",
	},
	["race.gnome.victory.w09.012"] = {
		"Un altro punto per il conto degli esuli! A Tinker Town vorranno sapere il numero.",
		"Segnate questa per Gnomeregan! Noi teniamo il conto.",
	},
	["race.gnome.victory.w09.013"] = {
		"si lascia sfuggire una risatina breve ed euforica, metà sollievo e metà pura gioia perché il piano ha funzionato davvero.",
		"fa un saltello di trionfo minuscolo, poi finge con grande impegno che non sia mai successo.",
	},
	["race.gnome.victory.w09.014"] = {
		"I corpi piccoli si rompono facilmente. Per questo i piccoli imparano a pensare in fretta. Stavolta ha vinto il pensiero.",
		"In uno scontro non ho molta stazza da sprecare. Così spendo ingegno, e me ne resta ancora parecchio.",
	},
	["race.gnome.victory.w09.015"] = {
		"Che resti agli atti: l'avversario aveva più peso e più portata, non più cervello.",
		"Si metta a verbale: più {g:piccolo|piccola}, più {g:leggero|leggera}, e ancora in piedi.",
	},
	["race.gnome.victory.w09.016"] = {
		"I nani dicono che uno gnomo in combattimento è tutto gomiti. Oggi i gomiti se la sono cavata bene.",
		"A Ironforge scherzano che gli gnomi combattono come un meccanismo che si è spaventato. Il meccanismo spaventato ha appena vinto.",
	},
	["race.gnome.victory.w09.017"] = {
		"Splendido! Farei un giro d'onore, ma prima le mie gambe vorrebbero dire la loro.",
		"Ah! Qualcuno porti una cassa: questo merita un discorso da un'altezza adeguata.",
	},
	["race.gnome.victory.w09.018"] = {
		"Vinto. A Tinker Town in questo momento staranno armeggiando con qualche macchina, senza saperne niente. In qualche modo, mi piace.",
		"Finita. Lontano, a Ironforge, gli esuli continuano ad armeggiare e a sperare. Scontri come questo tengono aperte le strade per loro.",
	},
	["race.gnome.victory.w09.019"] = {
		"lascia cadere le spalle, prende tre respiri rapidi e passa in rassegna mani minute, braccia e ginocchia con un'ispezione sbrigativa.",
		"si ferma a riprendere fiato, poi si tasta da capo a piedi con cura, come un meccanico che conta i bulloni dopo un collaudo.",
		"si asciuga la fronte col dorso della manica e rivolge al nemico caduto un breve cenno, da professionista.",
	},
]==])

NS:RegisterContextTexts("race:gnome", "itIT", "base_spells", [==[
	["race.gnome.attack.001"] = {
		"Forza applicata con l'angolo ottimale!",
		"Ecco una cosetta su cui stavo lavorando!",
		"Precisione! Be', entusiasmo. Più o meno è uguale!",
	},
	["race.gnome.buff.001"] = {
		"Potenziamento applicato, {target}! Gli effetti collaterali sono rari e di solito passeggeri.",
		"Ecco. Ora vai al centodieci per cento. Cerca di non surriscaldarti.",
	},
	["race.gnome.heal.001"] = {
		"Non agitarti, {target}, è solo una riparazione veloce. I rivetti quasi non si vedranno.",
		"Rattoppo fatto! Non è l'originale di fabbrica, ma funziona.",
	},
	["race.gnome.attack.w09.001"] = {
		"Misurato due volte, colpito una!",
		"Tarato, puntato, consegnato!",
		"Proprio nel segno! Ho controllato!",
	},
	["race.gnome.attack.w09.002"] = {
		"Da parte di Gnomeregan, con tanti saluti!",
		"Un regalino dagli esuli!",
	},
	["race.gnome.attack.w09.003"] = {
		"Basso e veloce. Le cose grosse si scordano sempre di guardare in giù.",
		"Mira alle ginocchia. Tanto sono all'altezza dei miei occhi.",
	},
	["race.gnome.attack.w09.004"] = {
		"scatta, colpisce, ed è già altrove prima che il nemico abbia finito di voltarsi.",
		"mette a segno il colpo con un saltello di slancio, piccolo e sorprendentemente preciso.",
		"s'infila sotto la guardia del nemico, colpisce e schizza fuori come un fermo che scatta.",
	},
	["race.gnome.buff.w09.001"] = {
		"Sistemi pronti. Qualunque cosa arrivi, troverà uno gnomo a pieno regime.",
		"Miglioria installata. Che bella sensazione, come una goccia d'olio fresco in ogni giuntura.",
		"Ecco, tutto a posto. Pronti a partire.",
	},
	["race.gnome.buff.w09.002"] = {
		"{g:Ottimizzato|Ottimizzata}! Andiamo a cercare qualcosa su cui provarlo.",
		"Tutto messo a punto. La strada faccia pure del suo peggio: io prendo appunti.",
	},
	["race.gnome.buff.w09.003"] = {
		"fa ruotare le spalle e annuisce brevemente, come se dentro qualcosa fosse appena scattato al suo posto.",
		"flette le dita minute una per una, come un artigiano che controlla ogni snodo di un meccanismo delicato.",
		"si raddrizza con un mormorio soddisfatto, {g:pronto|pronta} a qualunque cosa venga dopo.",
	},
	["race.gnome.buff.w09.004"] = {
		"Miglioria installata, {target}! Niente rimborsi, ma nemmeno spese.",
		"Ecco. Adesso funzioni con prestazioni migliori, {target}.",
		"Tutto pronto! Consideralo un potenziamento gratuito, garantito da uno gnomo.",
	},
	["race.gnome.heal.w09.001"] = {
		"Rattoppa e procedi. Le riparazioni sul campo non sono mai belle, solo veloci.",
		"Chiudi la falla, controlla la pressione, vai avanti.",
		"Ferita chiusa. Promemoria: meno ferite.",
	},
	["race.gnome.heal.w09.002"] = {
		"{g:Riparato|Riparata} e di nuovo in marcia! Qualche graffio, ma il telaio regge.",
		"Di nuovo in funzione! Garanzia decaduta, si capisce.",
	},
	["race.gnome.heal.w09.003"] = {
		"esamina la ferita che si chiude con l'occhio critico di chi deve dare il voto a una riparazione.",
		"tasta con cautela il punto rimesso a posto e gli concede, a malincuore, la sufficienza.",
	},
	["race.gnome.heal.w09.004"] = {
		"Sa di incidente di laboratorio, funziona come un piccolo miracolo. Le migliori fanno quasi sempre così.",
		"Frizzante, amara, vagamente luminosa. Giù tutta: gli gnomi si fidano di qualunque ricetta che brilli.",
	},
	["race.gnome.heal.w09.005"] = {
		"Rabbocco il demone con le mie riserve. Anche una fornace infernale va alimentata, e il combustibile ce lo metto io.",
		"La mia vita che gocciola nel demone. La manutenzione è manutenzione, qualunque sia la macchina.",
	},
	["race.gnome.heal.w09.006"] = {
		"impallidisce un poco mentre le sue forze scorrono nel demone, e tiene comunque il mento alto.",
		"guarda accigliato il demone che incombe su di sé mentre lo nutre del proprio vigore, come chi rifornisce un motore molto ingrato.",
	},
	["race.gnome.travel.w09.001"] = {
		"Un sassolino che ripiega tutta la strada in un istante. Darei molto per vedere l'incanto dall'interno, e la pietra non me lo perdonerebbe mai.",
		"Pietra in mano. È l'unico aggeggio che ho in tasca che non mi viene voglia di smontare, soprattutto perché poi non funzionerebbe più.",
		"La pietra si scalda e tira. Non ho idea di come funzioni, e per uno gnomo è il genere di magia più irritante che esista.",
	},
	["race.gnome.buff.w38.top.001"] = {
		"Ecco, {target}. A vederlo non è granché, ma ci ho messo parecchio pensiero.",
		"Portati dietro questo. Non pesa niente, e a me toglie una preoccupazione.",
	},
	["race.gnome.heal.w38.top.001"] = {
		"Se sei una persona alta, {target}, chinati un po'. Se non lo sei, che sollievo: resta così.",
		"Non serve inginocchiarsi, ci arrivo. È una vita che mi allungo per arrivare alle cose.",
		"Alla mia altezza si impara molto sulle ginocchia. Le tue reggeranno, {target}.",
	},
	["race.gnome.heal.w38.top.002"] = {
		"Luce, ecco qualcuno che merita il disturbo. Se fai presto, te ne renderò grazie.",
		"Alla Luce chiedo le cose con parole semplici, il nome per primo: {target}. Lettere più lunghe non le sono mai servite.",
		"Che arrivi in ogni punto che fa male, {target}, anche in quelli di cui non hai parlato.",
	},
	["race.gnome.heal.w38.top.003"] = {
		"Ogni volta provo a cogliere l'istante in cui la Luce arriva. Ogni volta batto le ciglia. Ormai non me la prendo più, ma continuo a provarci.",
		"Prima volevo sapere come funziona. Adesso mi chiedo piuttosto perché si prenda il disturbo, proprio con noi, e con tanta gentilezza.",
		"Non pesa niente, in un barattolo non ci resta, e grazie a lei qualcuno soffre di meno. Ho letto di miracoli più magri in libri più grossi.",
	},
	["race.gnome.heal.w38.top.004"] = {
		"Dalle mie parti non si chiede a chi tocca dare una mano. Ci si presenta con una lampada. Eccomi, dunque.",
		"Tu lo faresti per me, {target}. E se non è così, ti prego, non dirmelo mentre mi concentro.",
		"Una volta dei vicini l'hanno fatto per me, e avevano molto meno da dare. Resta dove sei.",
	},
	["race.gnome.heal.w38.top.005"] = {
		"Quando perdemmo la città, a tanti di noi questo mancò. Ci penso ogni volta che qualcuno lo riceve in tempo.",
		"Il giorno che perdemmo la città non c'erano abbastanza mani. Guardo le mie: sono piccole, e hanno da fare. È già qualcosa.",
	},
	["race.gnome.heal.w38.top.006"] = {
		"si alza in punta di piedi senza accorgersene, le mani levate, e parla alla Luce con la voce bassa che si usa con un buon vicino.",
		"si rimbocca le maniche fin sopra il gomito, due giri precisi per parte, e solo allora lascia che il chiarore si raccolga tra le mani.",
		"segue la luce al lavoro muovendo appena le labbra, come si fa a scuola quando la lezione è quella preferita.",
	},
	["race.gnome.heal.w38.top.007"] = {
		"Ecco, {target}. In ordine, senza confusione. I lavori lasciati storti non li sopporto.",
		"Lascia che lo faccia per bene. Le cose fatte in fretta si fanno due volte, e a te toccherebbe sopportarle entrambe.",
	},
	["race.gnome.heal.w38.top.008"] = {
		"Pizzica o fa il solletico? Ho sentito entrambe le versioni, {target}, e vorrei chiudere la questione.",
		"Dimmi dov'è che smette prima di far male. No, non mi serve saperlo. È che mi piacerebbe tanto.",
	},
	["race.gnome.heal.w38.top.009"] = {
		"Grazie a chi l'ha preparata. Posso suggerire un po' di menta?",
		"Tutta d'un sorso. L'etichetta la leggo dopo, quando ormai non può più scoraggiarmi.",
		"Puah. Sa di verde. Non di qualcosa di verde: di verde e basta.",
	},
	["race.gnome.heal.w38.top.010"] = {
		"Qualcuno che non conoscerò mai è stato per ore davanti a una pentola bollente perché adesso io stessi meglio. Spero che l'abbiano pagato puntualmente.",
		"Una bottiglina, e torna indietro una bella parte di me. Dopo la sciacquo sempre. Mi pare il minimo della cortesia.",
	},
	["race.gnome.heal.w38.top.011"] = {
		"Di me ce n'è poco, ed è per questo che lo tengo con cura.",
		"Va meglio. In uno gnomo c'è meno da curare che in tanti altri: è quasi un risparmio.",
		"Sto bene. L'ho detto anche prima, ma adesso è quasi vero.",
	},
	["race.gnome.heal.w38.top.012"] = {
		"Mi tremavano un po' le mani. Il lavoro l'hanno fatto lo stesso, e forse il coraggio è tutto qui.",
		"Si allenta. Mi accorgo solo adesso di quanto facesse male. Bel modo di badare a me.",
		"Prima io, poi quello che viene dopo. Ci ho messo un tempo imbarazzante a imparare quest'ordine.",
	},
	["race.gnome.heal.w38.top.013"] = {
		"La mia gente ne ha passate tante perché io arrivassi fin qui. Curarmi quando serve è il meno che possa fare.",
		"Persa la città, gli anziani passavano da ognuno di noi: ti fa male qualcosa? Sul serio? Me lo chiedo ancora adesso, con le loro voci.",
	},
	["race.gnome.heal.w38.top.014"] = {
		"ripete sottovoce i nomi delle ossa, dalla testa ai piedi, finché il dolore non molla la presa.",
		"per una volta tace, le piccole mani raccolte sul punto che duole, finché sulle guance non torna il colore.",
		"si tira i vestiti sopra la parte guarita, due strattoni svelti, come si raddrizza una tovaglia dopo gli ospiti.",
	},
	["race.gnome.heal.w38.top.015"] = {
		"No, nessuno stia in pena per me. Be', un pochino. Ecco, basta così.",
		"Se resta la cicatrice, la voglio dritta. Ho un certo decoro.",
	},
	["race.gnome.rezother.w38.top.001"] = {
		"Eccoti. Non parlare e non scusarti. Inspira, e poi fa' anche l'altra metà.",
		"Rieccoti. Non è successo quasi niente, e si è sentita parecchio la tua mancanza.",
		"Piano, piano. Vieni da molto lontano. Comincia dalle dita: di solito sono le prime a tornare.",
	},
	["race.gnome.rezother.w38.top.002"] = {
		"La mia gente sa cosa vuol dire gridare dei nomi in una galleria buia e non sentire niente. Stavolta qualcuno ha risposto.",
		"Ho chiesto indietro una persona. Una sola: so che altri aspettano. Nessuno ha preteso spiegazioni.",
		"Non ho idea di come si faccia, e l'ho appena fatto io. Adesso che è finita mi tremano le ginocchia.",
	},
]==])

NS:RegisterContextTexts("race:gnome", "itIT", "base_life", [==[
	["death.gnome.01"] = {
		"Nota per me {g:stesso|stessa}... rivedere i calcoli...",
		"Difetto di progettazione... nel progettista...",
	},
	["race.gnome.levelup.w09.001"] = {
		"Aggiornamento completato! Purtroppo l'altezza è sempre quella.",
		"{g:Migliorato|Migliorata} in tutto tranne una cosa. Certe specifiche sono fissate in fabbrica.",
	},
	["race.gnome.levelup.w09.002"] = {
		"Un po' più forte. Gnomeregan avrà bisogno di ogni gnomo al meglio, quando verrà il momento di riprenderla.",
		"Meglio di prima. Quando il mio popolo tornerà a Gnomeregan, voglio essere qualcuno che valga la pena di portarsi dietro.",
	},
]==])

NS:RegisterContextTexts("race:gnome", "itIT", "base_exploration", [==[
	["muse.gnome.01"] = {
		"Ho una teoria su tutto. Purtroppo, nessuna sulla vita.",
		"Se potessi smontare la nostalgia, scommetto che dentro ci troverei un ingranaggio storto.",
	},
	["race.gnome.muse.001"] = {
		"Gnomeregan è ancora laggiù, con tutte le sue luci e i suoi ingranaggi, piena di trogg e di veleno. Cerco di non immaginare le officine.",
		"La città più bella mai costruita, e abbiamo dovuto lasciarla ai trogg e alle radiazioni. Ogni gnomo ne porta ancora il progetto in testa.",
		"Sotto Dun Morogh i grandi ingranaggi girano ancora, per nessuno.",
	},
	["race.gnome.muse.002"] = {
		"Ogni grande invenzione comincia con una piccola esplosione. Alcune delle mie non hanno mai superato quella fase.",
		"Prima regola di chi armeggia con le macchine: tieni le sopracciglia in un posto sicuro.",
		"Sette idee geniali questa settimana. Solo quattro hanno preso fuoco: è il mio record personale.",
	},
	["race.gnome.muse.003"] = {
		"L'Alto Inventore Mekkatorque giura che ci riprenderemo Gnomeregan. Gli credo, soprattutto nelle giornate buone.",
		"Mekkatorque ha dei piani per riconquistare la città. Mekkatorque ha sempre dei piani: in fondo è per questo che lo seguiamo.",
		"Un giorno gli Esuli marceranno verso casa sotto lo stendardo di Mekkatorque. Io tengo gli attrezzi ben oliati, per quel giorno.",
	},
	["race.gnome.muse.004"] = {
		"Nuvole, maree, il modo in cui le foglie cambiano colore: tutto un meccanismo, se guardi abbastanza a lungo. Un meccanismo che non posso aprire, ed è esasperante.",
		"In questo mondo tutto funziona secondo qualche regola. Solo che non ho ancora trovato dove tengono gli schemi.",
		"Una cascata non è che un tubo molto grande e regolato malissimo. Bella, però. Questo glielo concedo.",
	},
	["race.gnome.muse.005"] = {
		"tira fuori un piccolo cacciavite da una tasca, lo rigira tra le dita con aria pensosa e lo rimette a posto senza usarlo.",
		"scarabocchia un rapido schema sul margine di qualcosa, poi lo fissa socchiudendo gli occhi, come se gli avesse risposto male.",
		"conta qualcosa sulle dita, perde il filo e ricomincia con evidente entusiasmo.",
	},
	["race.gnome.muse.006"] = {
		"I nani ci hanno dato Tinker Town quando non avevamo niente. Le loro sale sono troppo grandi e la loro birra troppo forte, e non smetterò mai di essergliene {g:grato|grata}.",
		"Forgiardente ci ha accolti con la fuliggine in faccia e le tasche vuote. Uno gnomo non scorda una gentilezza così.",
		"Ora siamo ospiti in una montagna di nani. Padroni di casa generosi, mobili enormi.",
	},
	["race.gnome.muse.007"] = {
		"Non tutti sono usciti da Gnomeregan. Alcuni sono ancora là dentro, cambiati dal veleno, e nessuno ama finire questa frase.",
		"Thermaplugg disse all'Alto Inventore che le radiazioni erano l'unica soluzione. Certi consigli si pagano con un'intera città.",
		"Quando sento uno gnomo ridere troppo forte, a volte mi chiedo chi abbia lasciato indietro, in quelle sale buie.",
	},
	["race.gnome.muse.008"] = {
		"Un destriero meccanico non si stanca, non morde e non ti mangia il pranzo. Prendete nota, arieti.",
		"Datemi due gambe d'acciaio buono e un giroscopio, al posto di qualunque bestia con delle opinioni.",
		"Un cavallo lo cavalcano tutti. Un destriero meccanico richiede calibrazione.",
	},
	["race.gnome.muse.009"] = {
		"Il mondo è stato costruito per gente più alta. Pazienza: le parti che mi servono le ricostruisco io.",
		"La gente grande risolve i problemi sollevandoli. Noi li risolviamo pensandoci sotto.",
		"Essere piccoli vuol dire che tutto il mondo è un po' in salita. Fa bene alle gambe, e ancora meglio alla testa.",
	},
	["race.gnome.muse.010"] = {
		"A Gnomeregan c'era sempre un ronzio: ventole, pompe, mille motori. Il silenzio mi fa ancora controllare se qualcosa si è rotto.",
		"Sono {g:cresciuto|cresciuta} con il ronzio dei motori nei muri. I posti silenziosi mi sembrano una macchina che si è fermata.",
		"Pochi posti ronzano come casa mia. Continuo a tendere l'orecchio verso le macchine della città, come altri fanno con gli uccelli.",
	},
	["race.gnome.subzone_enter.001"] = {
		"si guarda intorno, a {subzone}, con occhi vivaci che prendono le misure, come se stesse già disegnando migliorie.",
		"si ferma al limite di {subzone}, la testa inclinata, come un inventore che ascolta un motore.",
		"osserva {subzone} con occhiate rapide, archiviando ogni dettaglio per dopo.",
	},
	["race.gnome.landmark.w02.01"] = {
		"{landmark}. Comincio a contare: pali, porte, comignoli, qualunque cosa ci sia. I numeri rendono meno estraneo qualsiasi posto.",
		"{landmark}. Nemmeno un ingranaggio in vista, eppure funziona. La gente è una macchina straordinaria.",
	},
	["race.gnome.subzone_enter.w02.01"] = {
		"{subzone}! Bene. Promemoria: farne una mappa dopo, come si deve, con le misure.",
		"{subzone}. Interessante. Tutto è interessante, ma questo lo è in un modo tutto suo.",
	},
	["race.gnome.landmark.w09.001"] = {
		"si ferma davanti a {landmark} e piega la testa all'indietro per vedere fin dove arriva, poi ancora di più, poi ancora un pochino.",
		"gira lentamente intorno a {landmark}, come in cerca del marchio del costruttore.",
		"squadra {landmark} a lungo, con occhio da perito, e le dita fremono come se volessero smontare qualcosa per capire com'è fatto.",
	},
	["race.gnome.landmark.w09.002"] = {
		"{landmark}. Un nome da conservare. Lo scrivo due volte, nel caso una pagina prenda fuoco.",
		"{landmark}. Ogni luogo celebre è la prova che qualcuno è passato di qui. Gnomeregan era la nostra. Spero che a questo vada meglio.",
		"{landmark}. Mi piacerebbe sapere chi ne ha fatto il progetto, e se ne ha conservato i disegni.",
	},
	["race.gnome.muse.w09.001"] = {
		"Sotto le montagne a ovest di Kharanos ci sono officine con nomi gnomeschi ancora dipinti sulle porte. Adesso sulle panche dormono i trogg.",
		"Ogni tanto percorro i corridoi di Gnomeregan con la testa: a sinistra, a destra, giù con l'ascensore, e mi fermo appena prima del punto in cui tutto è andato storto.",
		"Chiedi a uno gnomo la strada per un angolo qualsiasi di Gnomeregan e te la darà, fino all'ultimo gradino. Chiedigli perché non ci abita più, e la conversazione finisce lì.",
	},
	["race.gnome.muse.w09.002"] = {
		"Ho fatto i calcoli. Con abbastanza sgabelli arrivo a qualunque cosa in tutto Azeroth.",
		"Maniglie all'altezza degli occhi di un nano, banconi all'altezza del mento di un umano. Ho imparato ad arrampicarmi con dignità.",
		"Chi è alto vede lontano. Chi è piccolo vede cosa c'è per terra, ed è lì che stanno le monete cadute.",
	},
	["race.gnome.muse.w09.003"] = {
		"Un boccale nanico contiene più o meno il mio volume. Mi hanno detto che non è un buon motivo per fermarmi a metà.",
		"I nani versano la birra agli gnomi esattamente come la versano a sé stessi. È generosità pura, ed è così che uno gnomo impara a camminare di sbieco.",
		"A Kharanos fanno una birra scura che potrebbe alimentare un motore a vapore. Ho chiesto, molto sul serio, se qualcuno ci avesse provato.",
	},
	["race.gnome.muse.w09.004"] = {
		"Il Deeprun Tram corre sotto il mare fra Ironforge e Stormwind, scavato da gnomi e nani insieme. Chi ci sale dovrebbe appiccicare il naso al vetro e contare i pesci.",
		"Sotto il mare, in un tubo di pietra e vetro, un vagone va avanti e indietro tutto il giorno. Testa gnomesca, scavo nanico. Non è un cattivo matrimonio.",
		"La prova migliore che gnomi e nani sanno lavorare insieme è il Deeprun Tram. La seconda è che, finiti i lavori, si rivolgono ancora la parola.",
	},
	["race.gnome.muse.w09.005"] = {
		"Quelli rimasti dentro Gnomeregan non sono più del tutto gnomi, si dice. Il male li ha consumati, e non sanno più chi eravamo per loro.",
		"«Gnomi lebbrosi», li chiama la gente, come se fosse una razza. Un tempo erano inventori, scrivani, cuochi, e il veleno che abbiamo liberato si è preso il resto.",
		"Nel cuore della vecchia città vagano gnomi che non ricordano più il proprio nome. A Tinker Town nessuno lo dice ad alta voce.",
	},
	["race.gnome.muse.w09.006"] = {
		"Goblin e gnomi amano entrambi le macchine. La differenza è che le nostre devono funzionare, le loro devono vendersi.",
		"Un goblin la costruisce in fretta e a poco. Uno gnomo la costruisce bene e in ritardo. Esplodono tutte e due, ma le nostre esplodono puntuali.",
		"Mai prestare una chiave inglese a un goblin. Te la riporta con tanto di fattura.",
	},
	["race.gnome.muse.w09.007"] = {
		"Ci chiamiamo Gnomeregan Exiles: esuli, non «gli gnomi di Ironforge». Quel nome è una promessa che continuiamo a fare alla città.",
		"Un esule è qualcuno che sa ancora benissimo dov'è casa sua. Per questo abbiamo scelto la parola.",
		"Chiedi a uno gnomo da dove viene e la risposta è sempre Gnomeregan, mai Tinker Town. Siamo testardi sui nostri indirizzi.",
	},
	["race.gnome.muse.w09.008"] = {
		"batte due volte le nocche su una superficie vicina, ascoltando con attenzione, come se si aspettasse che dichiari la sua lega.",
		"si mette in punta di piedi per vedere oltre qualcosa, ci rinuncia, e si mette invece a calcolare gli angoli.",
		"borbotta sottovoce una fila di numeri, annuisce con profonda soddisfazione, e non spiega mai a cosa servissero.",
	},
	["race.gnome.muse.w09.009"] = {
		"A Stormwind gli umani dicono che gli gnomi stanno all'arcano come i pesci all'acqua. Secondo me è più semplice: la magia è solo ingegneria che si rifiuta di mostrare gli ingranaggi.",
		"Il potere arcano segue delle regole. Regole strane, documentate male, ma regole. Per questo tanti di noi non sanno resistergli.",
		"C'è chi armeggia con l'ottone, chi con l'arcano, qualcuno con cose più oscure. Sotto, è lo stesso prurito: capire come è cablato il mondo.",
	},
	["race.gnome.muse.w09.010"] = {
		"Thermaplugg siede ancora dentro Gnomeregan, si dice, e dà ordini ai trogg e a quel che resta dei nostri. Un traditore con un trono in una città avvelenata. Se lo goda, per ora.",
		"Ogni popolo ha un traditore nella sua storia. Il nostro ha un nome, un titolo e, a sentire le voci, un trono ricavato dalla nostra stessa città.",
		"Il guaio di un traditore intelligente è che il piano, sul momento, sembrava così ragionevole. Thermaplugg sapeva esattamente come ragioniamo.",
	},
	["race.gnome.muse.w09.011"] = {
		"Probabilità che oggi qualcosa vada storto: alta. Probabilità che ne impari qualcosa: più alta. Per me è una buona giornata.",
		"Ogni fallimento è solo un dato con pessime maniere. Ne ho raccolti parecchi.",
		"Uno gnomo non fallisce. Uno gnomo porta a termine una prova che rivela margini di miglioramento.",
	},
	["race.gnome.muse.w09.012"] = {
		"Al mondo ci sono meno gnomi di prima. Lo noti da piccole cose: una panca di Tinker Town con posto in avanzo, un nome a cui nessuno risponde.",
		"Non siamo mai stati tanti, e Gnomeregan ce ne è costati troppi. Ogni gnomo che incontri per strada è qualcuno che è riuscito a uscirne.",
		"Quando vedo un altro gnomo lontano da Ironforge, lo saluto agitando il braccio come {g:un matto|una matta}. Siamo rimasti troppo pochi per fare i distaccati.",
	},
	["race.gnome.muse.w09.013"] = {
		"In mezzo a una folla di umani mi oriento con le fibbie delle cinture. Funziona sorprendentemente bene.",
		"Per uno gnomo la folla è un percorso a ostacoli. Ormai sono {g:un esperto|un'esperta} di ginocchia.",
		"Farsi pestare i piedi è un rischio del mestiere, alla mia altezza. Ho cominciato a vestirmi di colori vivaci per legittima difesa.",
	},
	["race.gnome.muse.w09.014"] = {
		"Tinker Town sa di olio, di metallo caldo e del pane che qualcuno ha tostato troppo. Non è casa. È la migliore imitazione di casa che siamo riusciti a costruire in fretta.",
		"A Tinker Town c'è sempre qualcosa che ticchetta, sibila o su cui si discute. Per un angolo preso in prestito, ci somiglia in modo notevole.",
		"Il nostro quartiere a Ironforge è piccolo, ingombro e rumoroso. Se strizzi gli occhi e il vapore è quello giusto, sembra quasi una strada della vecchia città.",
	},
	["race.gnome.muse.w09.015"] = {
		"I trogg salirono dal basso, più di quanti avessimo numeri per contarli. È una frase rara in bocca a uno gnomo: più di quanti avessimo numeri.",
		"Avevamo costruito una città capace di resistere a qualunque cosa venisse dall'alto. Nessuno pensò a chiedersi cosa ci fosse sotto. Me lo tengo come lezione su dove guardare.",
		"I trogg non sono intelligenti. Non ne avevano bisogno. Erano semplicemente più di noi, e non si fermavano.",
	},
	["race.gnome.muse.w09.016"] = {
		"Corde, radici, reti, ragnatele appiccicose: devo ancora trovare un nodo da cui uno gnomo non sgusci fuori con un po' di pazienza e qualche contorsione.",
		"Lega uno gnomo e gli hai regalato un rompicapo. Non restiamo perplessi a lungo.",
		"Giunture piccole, dita svelte, una profonda antipatia per l'essere bloccati. Liberarsi è quasi un passatempo gnomesco.",
	},
	["race.gnome.muse.w09.017"] = {
		"Ogni mappa di Azeroth che ho visto è sbagliata da qualche parte. Non è una lamentela. È un invito.",
		"Qualcuno dovrebbe misurare per bene tutto questo mondo, da costa a costa, in unità coerenti. Propongo uno gnomo. Anzi, parecchi.",
		"Gli umani disegnano le mappe con mostri marini negli spazi vuoti. Gli gnomi li lasciano vuoti e ci scrivono «in sospeso».",
	},
	["race.gnome.muse.w09.018"] = {
		"si ferma per un attimo, gli occhi fissi sul nulla, con lo sguardo che hanno gli gnomi quando qualcuno nomina la vecchia città.",
		"smette di trafficare con quello che ha a portata di mano, e per una volta le mani indaffarate restano semplicemente ferme.",
		"canticchia qualche nota di qualcosa di allegro, si interrompe, e lascia andare il motivetto senza finirlo.",
	},
	["race.gnome.muse.w09.019"] = {
		"Gli umani pensano che l'altezza di uno gnomo valga il giudizio di un bambino. Poi ci vedono fare i conti. È una conversazione breve e molto soddisfacente.",
		"Gli umani di Stormwind sono adorabili. Si chinano anche verso di me e mi parlano piano. Io rispondo con parole lunghissime finché non smettono.",
		"Gli umani costruiscono in alto, pensano in fretta e vivono poco. Andiamo d'accordo; solo che teniamo orologi diversi.",
	},
	["race.gnome.muse.w09.020"] = {
		"Gli elfi della notte fanno crescere le cose invece di costruirle. In tutta Darnassus non c'è un solo bullone. Mi inquieta e mi colpisce più o meno in parti uguali.",
		"Chiedi a un kaldorei i calcoli dei carichi del loro grande albero e ottieni un silenzio lungo e paziente. Io quei numeri vorrei vederli lo stesso.",
		"Gli elfi della notte sono altissimi, vecchissimi e calmissimi. Accanto a uno di loro, uno gnomo si sente un orologio da taschino vicino all'orologio di una torre.",
	},
	["race.gnome.muse.w09.021"] = {
		"Le regole di sicurezza gnomesche stanno su un solo cartoncino. Il cartoncino è ignifugo. Questo ti dice quasi tutto quello che c'è da sapere.",
		"A Tinker Town, mi dicono, qualcuno tiene il conto dei piccoli incendi. Il numero sale ogni settimana, e tutti ne vanno stranamente fieri.",
		"Il fumo di un'officina gnomesca ha tre colori: normale, interessante e scappa.",
	},
	["race.gnome.muse.w09.022"] = {
		"Quando l'Alleanza ebbe bisogno di ali e di navi che nuotassero sott'acqua, a costruirle furono gli gnomi, dicono i vecchi inventori. Noi i debiti li paghiamo in ottone e ingegno.",
		"Le nostre macchine volanti hanno combattuto nella Seconda Guerra, amano ripetere i vecchi inventori. Amano anche raccontare quante di loro atterrarono di proposito.",
		"L'Alleanza ci ha tenuto un posto dopo Gnomeregan, quando non avevamo niente da offrire. Uno gnomo un debito così lo restituisce, con gli interessi.",
	},
	["race.gnome.muse.w09.023"] = {
		"Idea! No, aspetta. Idea migliore. Un momento, me ne stanno venendo diverse.",
		"Una soluzione c'è. C'è sempre. A volte è solo nascosta molto, molto bene.",
		"Dammi un minuto e un pezzo di carta e avrò migliorato qualcosa. Forse non la cosa giusta.",
	},
	["race.gnome.muse.w09.024"] = {
		"Abbiamo inondato i nostri stessi corridoi di veleno per fermare i trogg. Ha funzionato, come funziona un incendio su una casa piena di topi.",
		"Le radiazioni dovevano uccidere gli invasori e risparmiare tutti gli altri. Gli gnomi sono bravi con i piani. Meno con la parte in cui i piani incontrano il mondo.",
		"I trogg hanno sopportato le radiazioni meglio di noi. A Tinker Town nessuno lo trova divertente, e gli gnomi trovano divertente quasi tutto.",
	},
	["race.gnome.muse.w09.025"] = {
		"I nani sono gli amici alti della mia vita. Glielo dico. Non sanno mai se sentirsi lusingati.",
		"Per uno gnomo un nano è un vicino piacevolmente alto, con una barba in cui ci si potrebbe nascondere. Non ci ho ancora provato. Non ancora.",
		"I nani si lamentano che gli umani li sovrastano. Io annuisco con aria comprensiva, da qualche parte all'altezza della loro cintura.",
	},
	["race.gnome.muse.w09.026"] = {
		"Un uccello è un progetto meraviglioso: ossa cave, ali efficienti, documentazione pessima.",
		"Guarda un gatto che cammina su una staccionata e dimmi che la natura non capisce l'equilibrio. Mi piacerebbe vedere il suo giroscopio.",
		"Le bestie sono macchine che nessuno ha costruito. Non lo dico con freddezza. È il complimento più alto che uno gnomo conosca.",
	},
	["race.gnome.muse.w09.027"] = {
		"La gente crede che gli gnomi siano allegri perché non capiscono cosa hanno perso. Lo capiamo benissimo. Siamo allegri lo stesso, apposta.",
		"L'allegria è uno strumento. Gli gnomi l'hanno imparato quando non restava altro. Io la mia la tengo ben lucidata.",
		"Il lutto sta sotto tutto quello che facciamo, come delle fondamenta. Sopra delle fondamenta si può costruire qualcosa di luminoso. Noi lo facciamo.",
	},
	["race.gnome.muse.w09.028"] = {
		"Gli occhialoni non sono una scelta di moda. Sono uno stile di vita, e una precauzione.",
		"Ogni gnomo dovrebbe portare con sé tre cose: una matita, una matita di scorta e una scusa.",
		"Se è bloccato, pensa. Se è ancora bloccato, pensa di più. Se è ancora bloccato, dagli un calcetto gentile. Metodo gnomesco.",
	},
	["race.gnome.muse.w09.029"] = {
		"Dun Morogh ha insegnato il freddo a un intero popolo di inventori abituati a stare al chiuso. Ci abbiamo fatto l'abitudine. Soprattutto a forza di sciarpe.",
		"Gnomeregan era una città di gallerie e di lampade. A molti di noi il cielo aperto sopra Dun Morogh sembra ancora un soffitto che qualcuno ha dimenticato di finire.",
		"Sui pendii di Dun Morogh il vento trova ogni cucitura di un cappotto. I corpi piccoli si raffreddano in fretta; noi rimediamo con sciarpe enormi.",
	},
	["race.gnome.muse.w09.030"] = {
		"L'Alto Inventore Mekkatorque ha perso una città e ha tenuto insieme un popolo. Chissà se il secondo non fosse il trucco più difficile.",
		"Mekkatorque avrebbe potuto passare le giornate a darsi la colpa. Invece conta i sopravvissuti, prepara piani e ascolta. Questa è una guida vera, a misura di gnomo e a misura di chiunque.",
		"Un Alto Inventore senza una città in cui armeggiare tiene comunque il titolo. Credo che lo tenga per noi.",
	},
	["race.gnome.muse.w09.031"] = {
		"Uno gnomo che smette di fare domande è uno gnomo che ha preso una brutta botta in testa. Mi controllo regolarmente.",
		"La curiosità nello zaino non pesa niente. È l'unico carico che uno gnomo si trascina ovunque volentieri.",
		"Ogni domanda che trova risposta ne lascia dietro due nuove. Per qualcuno è sfiancante. Per uno gnomo è lavoro assicurato.",
	},
	["race.gnome.muse.w09.032"] = {
		"A Tinker Town si racconta che, quando Gnomeregan cadde, Magni Bronzebeard non chiese cosa potessimo pagare. Chiese quanti letti ci servissero. Uno gnomo non dimentica una domanda così.",
		"I nani discutono su tutto, tranne che sull'aiutare un vicino nei guai. Su questo, a Ironforge, non si è nemmeno votato.",
		"Arrivammo al portone dei nani con le ustioni, i polmoni malati e niente da scambiare. Lo aprirono lo stesso. Questa è tutta la storia, e basta.",
	},
	["race.gnome.muse.w09.033"] = {
		"Fuori da Tinker Town le porzioni a misura di gnomo non esistono. Altrove mi danno un pasto e una sfida.",
		"Il pane dei nani è così compatto che ci si potrebbe costruire. Ho smesso di scherzarci, perché a Tinker Town qualcuno ci starà provando.",
		"Una colazione nanica completa mi terrebbe in piedi per tre giorni. A quanto pare la colazione non funziona così.",
	},
	["race.gnome.muse.w09.034"] = {
		"Riprendersi Gnomeregan non sarà una carica eroica e basta. Saranno mille piccole riparazioni: un corridoio ripulito, una pompa rimessa in moto, una porta che si apre di nuovo. Nelle piccole riparazioni gli gnomi sono bravi.",
		"Quando ci riprenderemo la città, qualcuno dovrà strofinare via il veleno da ogni tubo. Nella mia testa mi sono già {g:offerto|offerta}.",
		"Quando sarà di nuovo nostra, la vecchia città avrà bisogno di tutto: mani, idee, pazienza. Mi sto allenando su tutte e tre.",
	},
	["race.gnome.muse.w09.035"] = {
		"raccoglie da terra un pezzetto di filo, lo attorciglia in una minuscola spirale senza guardare, e osserva il risultato con evidente piacere.",
		"socchiude gli occhi davanti al cardine, alla porta o alla fibbia più vicina, componendo di sicuro un elenco di migliorie che nessuno ha chiesto.",
		"disegna nell'aria con un dito un rapido marchingegno, aggrotta la fronte, e lo cancella con un gesto della mano.",
	},
	["race.gnome.muse.w09.036"] = {
		"Prendo appunti su tutto: distanze, prezzi, quali ponti scricchiolano. Nessuno li leggerà mai. Non è per questo che li scrivo.",
		"Le tasche mi si riempiono di foglietti pieni di numeri. Ogni tanto li riordino, e ogni volta ci trovo un'idea migliore che avevo dimenticato.",
		"Scrivere una cosa è il modo in cui uno gnomo la costringe a stare ferma abbastanza a lungo da capirla.",
	},
	["race.gnome.muse.w09.037"] = {
		"Negli Shimmering Flats gnomi e goblin fanno correre le loro macchine su un lago di sale secco, per l'onore dei rispettivi ingegneri. È la guerra più sensata di cui abbia mai sentito parlare.",
		"Al Mirage Raceway gnomi e goblin regolano la loro rivalità a colpi di velocità e di schianti spettacolari. Nessuno vince a lungo, e tutti imparano qualcosa.",
		"Se ogni lite di Azeroth si risolvesse come la gara di Thousand Needles, ci sarebbero più rottami e molte meno tombe.",
	},
	["race.gnome.muse.w09.038"] = {
		"Gli gnomi non parlano molto di morire. Parlano di manutenzione. Alla fine è la stessa cosa, con probabilità migliori.",
		"Tutto si consuma: ingranaggi, stivali, città, gnomi. Il trucco è rendersi utili finché i pezzi girano ancora.",
		"Mi piacerebbe una fine ordinata, con gli appunti al loro posto. Non andrà così. Agli gnomi l'ordine riesce di rado.",
	},
	["race.gnome.muse.w09.039"] = {
		"Gli avversari più grossi continuano a mirare dove si aspetterebbero una testa. La testa di uno gnomo è da tutt'altra parte. È l'unico vantaggio di cui non mi lamenterò mai.",
		"Essere piccoli non vuol dire essere poca cosa. Chiedilo a chi ha sottovalutato uno gnomo. Se lo trovi.",
		"Il coraggio non si misura in altezza. Per fortuna, altrimenti gli gnomi sarebbero vigliacchi per definizione.",
	},
	["race.gnome.muse.w09.040"] = {
		"In questo momento, a Tinker Town, qualcuno sta aggiustando qualcosa. Lo trovo molto confortante.",
		"Gnomeregan sarà anche perduta, ma gli gnomi no. C'è una differenza, e intendo mantenerla.",
		"Su con la vita, gente. Statisticamente, prima o poi le cose devono migliorare.",
	},
	["race.gnome.muse.w09.041"] = {
		"Nessuno sa davvero da dove siano venuti i trogg, solo che sono saliti dal profondo e non hanno smesso. Uno gnomo odia una domanda senza risposta quasi quanto odia un trogg.",
		"I trogg sono sgorgati dalla terra sotto Gnomeregan come acqua da un tubo incrinato. Darei molto per sapere cosa si è incrinato.",
		"Sotto la vecchia città c'è il posto dove stavano i trogg prima di trovarci. Mi piacerebbe vederlo, da molto lontano, con parecchi amici.",
	},
	["race.gnome.muse.w09.042"] = {
		"Le strade sono invenzioni meravigliose. Con chi ha progettato le colline lì intorno bisognerebbe fare due chiacchiere.",
		"Il passo di uno gnomo è corto, quindi per noi il mondo è più grande che per chiunque. Ho deciso di considerarlo un vantaggio.",
		"Ogni miglio è più lungo sulle gambe corte. Ogni panorama, però, è altrettanto ampio. Siamo pari.",
	},
	["race.gnome.muse.w09.043"] = {
		"I vecchi inventori di Tinker Town discutono ancora su come fossero bilanciati gli ascensori di Gnomeregan. Discuterne è un modo per tenerli in funzione.",
		"Ascolta dei vecchi inventori parlare di lavoro: una frase su due comincia con «a Gnomeregan». Nessuno fa notare come gli cambi la voce su quella parola.",
		"Ricordiamo la città attraverso le sue macchine: i grandi ascensori, le pompe, le lampade che non si spegnevano mai. È più facile che ricordarne le facce.",
	},
	["race.gnome.muse.w09.044"] = {
		"No, non faccio da apprendista a un nano. Sì, ne sono {g:sicuro|sicura}. No, non vado a prendere niente.",
		"Sono {g:cresciuto|cresciuta} benissimo, grazie. Gli gnomi esistono semplicemente nel formato efficiente.",
		"{g:Compatto|Compatta}. La parola che stai cercando è {g:compatto|compatta}.",
	},
	["race.gnome.muse.w09.045"] = {
		"Ogni gnomo sulle strade di Azeroth fa due lavori: quello che la giornata chiede, e mostrare al mondo che non siamo finiti.",
		"Ogni gnomo che si fa un nome là fuori rende le cose più facili al prossimo. Mi piacerebbe renderle ancora un po' più facili.",
		"Abbiamo perso una città, non la nostra utilità. Qui fuori posso dimostrarlo un pochino ogni giorno.",
	},
	["race.gnome.muse.w09.046"] = {
		"I nani hanno cento barzellette sugli gnomi. Noi ne abbiamo centouno sui nani. Solo che le nostre le raccontiamo più in fretta.",
		"I nani ridono delle nostre invenzioni finché una non funziona. Allora chiedono di prenderla in prestito. Poi ridono di nuovo quando si rompe. È una bella amicizia.",
		"Un nano e uno gnomo entrano in una taverna. Uno dei due riesce a vedere oltre il bancone. La barzelletta è tutta qui, e il nano non smette mai di trovarla divertente.",
	},
	["race.gnome.muse.w09.047"] = {
		"Ironforge è costruita su una scala che fa sentire uno gnomo come un bullone in un ponte: piccolo, ma regge qualcosa.",
		"Le sale di Ironforge rimbombano. Là dentro i passi di uno gnomo contano poco, ma i miei pensieri diventano rumorosissimi.",
		"A Ironforge tutto è grande, caldo e fatto per durare per sempre. Gli gnomi costruiscono per ingegno, i nani per l'eternità. Vivere in casa loro è una scuola.",
	},
	["race.gnome.muse.w09.048"] = {
		"Quando vedo qualcosa di rotto lungo la strada, un carro, uno steccato, una pompa, mi prudono le dita. Ci vuole vera disciplina per tirare dritto.",
		"Un carro rotto sul ciglio della strada è un po' una tragedia e un po' un invito. Di solito mi fermo almeno a guardare l'asse.",
		"Gli altri vedono rottami. Uno gnomo vede pezzi di ricambio.",
	},
	["race.gnome.muse.w09.049"] = {
		"Non sono {g:fatto|fatta} per l'odio; gli gnomi lo sono di rado. Ma quando vedo un trogg, qualcosa di freddo e preciso si sveglia in me e comincia a prendere le misure.",
		"Trogg nelle nostre officine, trogg nelle nostre case, trogg che dormono dove stavano i grandi motori. Sulla maggior parte delle cose riesco a restare {g:allegro|allegra}. Su questo no.",
		"Gli gnomi perdonano facilmente. Solo che tengono registri molto accurati.",
	},
	["race.gnome.muse.w09.050"] = {
		"Ovunque i nani montino una forgia, entro una settimana spunta uno gnomo che si offre di migliorare il mantice.",
		"Gli umani hanno le fattorie, i nani le miniere, i kaldorei le foreste. Gli gnomi hanno le domande. Ogni alleanza ha bisogno di qualcuno che le faccia.",
		"L'Alleanza è una gran macchina dai pezzi molto spaiati. Proprio per questo mi interessa.",
	},
	["race.gnome.muse.w09.051"] = {
		"Casa è una città in cui non posso entrare e un quartiere che non è mio. Nel mezzo, anche la strada è diventata un po' casa.",
		"Gli gnomi in esilio imparano a farsi una casa da un angolo: una lampada, una panca, una pila di carte. Dammi questo e me la caverò ovunque.",
		"Più che una casa ho un indirizzo conteso. I trogg l'hanno occupato abusivamente. Prima o poi la questione la risolveremo.",
	},
	["race.gnome.muse.w09.052"] = {
		"alza lo sguardo verso un passante alto con paziente cortesia, nel modo in cui gli gnomi imparano a guardare quasi tutto il mondo.",
		"sale sulla cassa o sul gradino più vicino per vedere meglio, come se fosse la cosa più naturale del mondo.",
		"si tasta una tasca dopo l'altra, trova quello che cercava proprio nell'ultima, e ha tutta l'aria di chi l'aveva previsto fin dall'inizio.",
	},
	["race.gnome.muse.w09.053"] = {
		"La magia è come il vapore: fa un lavoro meraviglioso e non ha alcun senso dell'umorismo verso chi è sbadato.",
		"Alcuni degli gnomi più brillanti di cui ho sentito parlare sono stati rovinati da un esperimento di troppo. La curiosità è un ottimo motore senza freni.",
		"L'arcano premia una mente attenta e punisce all'istante quella distratta. Gli gnomi apprezzano un riscontro così chiaro.",
	},
	["race.gnome.muse.w09.054"] = {
		"La nostra città era giovane, per essere una città. Le montagne e la terra stessa erano molto più vecchie. Prima o poi uno gnomo impara l'umiltà dalla roccia.",
		"Gnomeregan è durata a lungo per gli gnomi e quasi niente per la montagna. In quella differenza c'è una lezione che non ho ancora finito di risolvere.",
		"Le montagne di Dun Morogh sono sopravvissute a re e città. Sopravvivranno anche a Thermaplugg. Una montagna paziente mi consola.",
	},
	["race.gnome.muse.w09.055"] = {
		"Gnomeregan rivedrà accese le sue lampade. Segnati le mie parole, e le mie misure.",
		"Un giorno apriremo il portone di Gnomeregan dall'interno. Ci scommetto il mio ultimo rame.",
		"Perduto non vuol dire scomparso. Gnomeregan aspetta solo la squadra di riparazione giusta.",
	},
	["race.gnome.muse.w09.056"] = {
		"Oggi le mie gambe hanno fatto il lavoro di un nano e sono state pagate a tariffa gnomo. Più tardi presenterò reclamo a me {g:stesso|stessa}.",
		"La stanchezza è solo la lettura di un manometro. Mi dice quanta strada ho fatto, non se posso farne ancora.",
		"Anche l'ottimismo ha bisogno di riposo, ogni tanto. Il mio gira al minimo, non è spento.",
	},
	["race.gnome.muse.w09.057"] = {
		"Uno gnomo viaggia meglio in compagnia, se non altro perché qualcuno deve passargli le cose dagli scaffali alti.",
		"Gli amici sono l'unica macchina che nessuno può costruire da solo. Aggiungo sempre volentieri un pezzo.",
		"Mi piace chi chiede «come funziona?» invece di «a cosa serve?». La seconda domanda arriva dopo, e di solito si risponde da sola.",
	},
	["race.gnome.muse.w09.058"] = {
		"Sotto il cielo della notte le stelle sono sparse come lampade d'officina viste da lontano. So quale città mi ricordano.",
		"Il cielo della notte è l'unico soffitto che nessuno gnomo abbia provato a riparare. Dateci tempo.",
	},
	["race.gnome.muse.w09.059"] = {
		"Neve. L'esilio a Dun Morogh ha reso ogni gnomo un esperto in materia, e nessuno di noi un appassionato.",
		"I fiocchi di neve si posano sulla manica, ognuno un piccolo reticolo perfetto. Li ammirerei di più se non mi colassero giù per il colletto.",
	},
	["race.gnome.muse.w09.060"] = {
		"Pioggia. Acqua che cade senza tubature, ovunque, tutta insieme. Uno gnomo può ammirare il sistema e voler comunque sporgere reclamo.",
		"Ogni goccia di questa pioggia va da qualche parte senza il minimo progetto. Qualcuno dovrebbe montare le grondaie al cielo.",
	},
	["race.gnome.muse.w09.061"] = {
		"Ci sono bambini gnomi che hanno conosciuto solo Tinker Town. Disegnano Gnomeregan dai racconti dei grandi e ci mettono sempre troppe lampade. Nessuno li corregge.",
		"A Ironforge ci sono gnomi piccini convinti che una città sia qualcosa che si prende in prestito dai nani. Un giorno vorrei che vedessero quella vera.",
		"Chiedi a un bambino gnomo com'è una città gnomesca e sentirai parlare di ascensori, lampade e tantissima speranza. I dettagli sono presi in prestito. La speranza no.",
	},
	["race.gnome.muse.w09.062"] = {
		"In segreto ogni gnomo crede che il mondo vada un po' indietro e vada regolato. Io lo ammetto e basta.",
		"La pazienza è una virtù, dicono. Gli gnomi preferiscono l'efficienza, che è pazienza con una tabella di marcia.",
		"Farei di più se le giornate fossero più lunghe. Ho studiato la faccenda. A quanto pare il sole non si regola.",
	},
	["race.gnome.muse.w09.063"] = {
		"Prima del decollo un grifone squadra uno gnomo a lungo, con aria pensierosa. Preferisco non sapere cosa pensa.",
		"Grifoni e gnomi hanno un'intesa: io non faccio movimenti bruschi, e lui non si chiede se sono uno spuntino.",
		"I grifoni non sono stati progettati pensando agli gnomi. E nemmeno le selle, le staffe o chi le fabbrica.",
	},
	["race.gnome.subzone_enter.w09.001"] = {
		"entra in {subzone} e comincia subito a misurare le distanze a passi, muovendo le labbra mentre conta.",
		"entra in {subzone} con passi rapidi e leggeri, lanciando un'occhiata a ogni cardine, carrucola e palo che incontra.",
		"si ferma ai margini di {subzone} per tirare fuori di tasca un mozzicone di matita, come se il posto andasse annotato subito.",
	},
	["race.gnome.subzone_enter.w09.002"] = {
		"{subzone}. Prima impressione: costruito da qualcuno di alto, per qualcuno di alto. Seconda impressione: interessante lo stesso.",
		"{subzone}. Faccio una stima veloce di quanti gnomi ci starebbero. La risposta è sempre più di quanto si creda.",
		"{subzone}. Qui tutto è un po' fuori portata. Annotato, e perdonato.",
	},
	["race.gnome.subzone_enter.w09.003"] = {
		"{subzone}. Ogni posto in cui entro lo confronto, senza volerlo, con una città sotto le montagne. Non è una gara leale. Qui, per dirne una, niente è avvelenato.",
		"{subzone}. Qualcuno lo chiama casa. Gli auguro più fortuna nel tenerselo di quanta ne abbiamo avuta noi.",
		"{subzone}. Un nome su una mappa, e gente che lotterebbe per tenerselo. Gli gnomi lo capiscono meglio di molti altri.",
	},
	["race.gnome.subzone_enter.w09.004"] = {
		"{subzone}! Che bello. Chi si occupa della manutenzione?",
		"{subzone}. Bene, vediamo cosa fa girare questo posto.",
		"Oh, {subzone}. Ho già delle domande.",
	},
	["race.gnome.subzone_enter.w09.005"] = {
		"{subzone}. Per prima cosa conto le uscite. Gli gnomi, dopo aver perso una città in fretta e furia, non perdono più l'abitudine.",
		"{subzone}. Dove va l'acqua, dove va il fumo, dove andrei io se le cose si mettessero male? Le prime tre domande di uno gnomo, ovunque.",
		"{subzone}. Bel posto. Dov'è la porta sul retro? Vecchia abitudine di un popolo che ha dovuto scappare.",
	},
	["race.gnome.subzone_enter.w09.006"] = {
		"entra in {subzone} a mento alto e spalle indietro, sfruttando ogni centimetro.",
		"entra in {subzone} con un passo svelto da gnomo, due falcate per ognuna della gente più alta.",
		"arriva a {subzone} col fiato un po' corto per aver tenuto il passo del mondo, e con l'aria di chi è felicissimo di trovarsi lì.",
	},
	["race.gnome.subzone_enter.w09.007"] = {
		"{subzone}. Con una settimana qui mapperei ogni sentiero e darei un nome a ogni sasso. Ho pochi minuti. Darò un nome ai sassi importanti.",
		"{subzone}. Una pagina pulita sul taccuino. Gli gnomi non si stancano mai di una pagina pulita.",
		"{subzone}. Mi piace già, e non ho ancora scoperto come funziona niente qui.",
	},
	["race.gnome.subzone_enter.w09.008"] = {
		"{subzone}. Chi ha messo insieme questo posto aveva un martello e un sogno. Uno gnomo ci avrebbe aggiunto una livella.",
		"{subzone}. Qui niente è perfettamente in squadra. Scelgo di trovarlo grazioso.",
		"{subzone}. Resisto alla tentazione di aggiustare cose che non sono mie. È una lotta quotidiana.",
	},
	["race.gnome.subzone_enter.w09.009"] = {
		"{subzone}. Gnomo piccolo, posto grande. Come ogni posto, a dire il vero. Si entra.",
		"{subzone}. Il mondo non si rimpicciolisce per adattarsi a me. Così ci entro come se l'avesse fatto.",
		"{subzone}. Quello che mi aspetta qui è probabilmente più alto di me. Lo è quasi tutto. Finora non ha mai fermato uno gnomo.",
	},
	["race.gnome.subzone_enter.w09.010"] = {
		"{subzone}. Qualcuno mi ricordi di misurarlo per bene più tardi.",
		"{subzone}, eh? Prima di andarmene voglio dare un'occhiata seria a come è fatto questo posto.",
	},
	["race.gnome.subzone_enter.w39.city.001"] = {
		"{subzone}! Secondo i miei calcoli dovevo arrivare quattordici minuti fa. Qualcuno ha sbagliato, e accuso la mappa.",
		"Ah, {subzone}. La scala è sbagliata di un pollice. Uno dei miei, non di quelli umani.",
	},
]==])

NS:RegisterContextTexts("race:gnome", "itIT", "base_social", [==[
	["greet.gnome.01"] = {
		"Salve salve! Hai per caso visto una vite dentata da tre quarti? No? Peccato.",
		"Ciao! Non toccare quel congegno. No, nemmeno quello.",
	},
	["jest.gnome.01"] = {
		"Non sono {g:basso|bassa}. Sono efficiente in altezza.",
		"L'altezza? Sopravvalutata. Le frecce mi passano sopra.",
	},
	["pray.gnome.01"] = {
		"O grande Ingranaggio dell'universo, fa' che oggi nulla esploda. Tranne i nemici.",
		"Se esiste un dio degli ingranaggi, oggi gli chiedo solo un po' d'olio.",
	},
	["race.gnome.farewell.w09.001"] = {
		"Ciao per ora! Occhio alla gente alta: non sempre guarda in basso.",
		"Vai pure! Se si rompe qualcosa, mandala a me. Se sei tu a romperti, rivolgiti a un sacerdote.",
		"Arrivederci! Si torna al lavoro. Da qualche parte c'è qualcosa da regolare.",
	},
	["race.gnome.farewell.w09.002"] = {
		"Abbi cura di te. Noi gnomi sappiamo quanto in fretta si perde una casa: non perderti anche tu.",
		"Ciao, e a presto. Vieni a trovarmi a Tinker Town quando puoi. Metterò su il bollitore.",
		"Buona strada. Scrivimi, se puoi. Mi piacciono le lettere: sono l'unica cosa che non smonterei mai.",
	},
	["race.gnome.greet.w09.001"] = {
		"Ciao! Non badare a me, sono solo quaggiù a essere {g:delizioso|deliziosa}.",
		"Oh, ciao! È una fibbia nuova, quella? È una buona fibbia.",
		"Salve! Domanda veloce, senza nesso: quanto misuri, di preciso? Per la scienza.",
	},
	["race.gnome.greet.w09.002"] = {
		"Eccoti! Ottimo, ora ho qualcuno a cui spiegare la mia ultima idea.",
		"Ciao, ciao! Vieni, siediti, raccontami tutto, soprattutto le parti complicate.",
		"Che bell'incontro! Gnomeregan ti manda i suoi saluti. Da lontano. Molto lontano, per ora.",
	},
	["race.gnome.jest.w09.001"] = {
		"Quanti gnomi servono per aggiustare una lampada? Uno, ma dopo la lampada suona anche musica e ti dice che tempo fa.",
		"I nani ci chiamano bassi. Noi li chiamiamo «piacevolmente imbottiti». Tutti contenti.",
	},
	["race.gnome.pray.w09.001"] = {
		"Chiunque mandi avanti questo mondo: un po' meno guasti, oggi, per favore, e un po' più di fortuna. Al resto penso io.",
		"Se lassù qualcuno ascolta: tieni interi i miei amici e confusi i trogg. È tutta la richiesta. Grazie!",
	},
	["race.gnome.thanks.w09.001"] = {
		"Grazie! Era proprio l'aiuto che mi serviva, fino alla terza cifra decimale.",
		"Oh, grazie! Mi hai risparmiato un sacco di preoccupazioni, e noi gnomi ci preoccupiamo in modo molto efficiente.",
		"Ti sono {g:obbligato|obbligata}! Ricambierò con gli interessi. Interessi composti, se hai pazienza.",
	},
	["race.gnome.thanks.w09.002"] = {
		"Grazie. Da quando la città è caduta, la gentilezza degli altri è ciò che ha tenuto in piedi il mio popolo. Ne conto ogni briciola.",
		"Grazie, davvero. Noi gnomi abbiamo perso molto, ma non le buone maniere. E nemmeno la gratitudine.",
	},
	["race.gnome.toast.w09.001"] = {
		"A Gnomeregan! Che possiamo rivederne le sale, ripulite e ronzanti!",
		"Alzate i boccali! Alle mani ingegnose, ai piedi veloci, e al giorno in cui torneremo a casa.",
	},
]==])

NS:RegisterContextTexts("race:gnome", "itIT", "base_memory", [==[
	["mem.ret.gnome.w09.001"] = {
		"{zone}, ancora. Confronto i vecchi appunti con quello che vedo: uno steccato spostato, un sentiero allargato. A uno gnomo piace un posto che tiene aggiornati i suoi numeri.",
		"Rieccomi a {zone}. Un terreno conosciuto è solo un problema risolto che posso godermi una seconda volta.",
		"Conosco {zone}. Un posto noto è come un cardine ben oliato: niente cigolii e, con un po' di fortuna, niente sorprese.",
	},
]==])

NS:RegisterContextTexts("race:gnome", "itIT", "base_relations", [==[
	["race.gnome.relation_player.001"] = {
		"{other}. Una persona a cui passerei la chiave inglese mentre ho le dita dentro il macchinario.",
		"Ecco {other}. Nel mio mestiere si direbbe un pezzo portante: se lo togli, cede tutto.",
		"{other}. I pezzi affidabili sono rari. Le persone affidabili, ancora di più.",
	},
	["race.gnome.thanks.001"] = {
		"Grazie! Se mai ti servisse qualcosa da costruire, da aggiustare o da far saltare un pochino in aria, chiedi di me.",
		"Molto gentile! Ti farei una medaglia, ma ho finito l'ottone.",
	},
	["race.gnome.relation_player.w02.01"] = {
		"{other}! La mia giornata ha appena ricevuto un piccolo, piacevole aggiornamento.",
		"Ecco {other}. Certe persone sono come un cardine ben oliato: intorno a loro tutto gira più liscio.",
	},
	["race.gnome.relation_npc.w09.001"] = {
		"Un volto che conosco! Tengo un archivio mentale su chiunque abbia incontrato. Questo fascicolo è spesso e piacevole.",
		"Ancora {other}. I volti familiari sono come gli attrezzi familiari: li cerchi senza pensarci.",
		"Ah, una conoscenza. Da quando la città è perduta, ogni volto amico in un posto estraneo è un pezzetto di casa.",
	},
	["race.gnome.relation_player.w09.001"] = {
		"{other}. Se questa persona mi dicesse che un ponte regge, lo attraverserei senza controllare i rivetti. È un complimento enorme.",
		"Ecco {other}. Ho collaudato la mia fiducia in questa persona sotto carico, due volte. Regge.",
		"{other}. Persona tarata, affidabile, precisa.",
	},
	["race.gnome.relation_player.w09.002"] = {
		"{other}! Mi fremono le orecchie. È la versione gnomesca di una festa.",
		"Oh, {other}. Certe persone sono come trovare il pezzo mancante in fondo alla scatola: un piccolo, felice clic.",
	},
	["race.gnome.relation_player.w09.003"] = {
		"Sono in debito con {other}. L'ho annotato, e gli gnomi non perdono gli appunti. Li smarriscono, e poi li ritrovano nel momento peggiore.",
		"{other}. Un favore che non ho ancora ricambiato. Sto lavorando a un ringraziamento adeguato. Richiede una certa progettazione.",
	},
	["race.gnome.relation_player.w09.004"] = {
		"{other}. Sorrisi, cenni, tutte le parole giuste. Come Thermaplugg, dicono i vecchi meccanici.",
		"Ecco {other}. Sarò cordiale e terrò le tasche abbottonate. Essere piccoli ti insegna dove vanno le mani.",
		"{other}. Occhi in alto, tasche chiuse.",
	},
	["race.gnome.relation_player.w09.005"] = {
		"{other}. Ho buona memoria per i pezzi difettosi e per chi me li ha venduti.",
		"Ecco {other}. Gli gnomi sono allegri, dicono. Quasi sempre. C'è un angolino di me, piccolo e preciso, che non lo è, e questa persona ci abita.",
	},
	["race.gnome.relation_player.w09.006"] = {
		"{other}. Ogni rivale è un banco di prova. Intendo superare questa persona di un margine misurabile.",
		"Ah, {other}. Bene. Qualunque cosa tu abbia, la eguaglio e ci aggiungo una funzione.",
	},
	["race.gnome.relation_player.w09.007"] = {
		"{other}. Abbiamo combattuto fianco a fianco. Questa persona teneva d'occhio il terreno intorno a me, che alla mia altezza è dove cominciano tutti i guai.",
		"Ecco {other}, che ha affrontato con me la stessa battaglia. Gli gnomi ricordano chi li ha coperti. Ci tocca: è facile pestarci.",
	},
	["race.gnome.relation_player.w09.008"] = {
		"{other}! Un bel po' di tempo. Nel frattempo ho avuto tre idee nuove e ne ho abbandonate due. Lascia che ti racconti la terza.",
		"Ecco {other}, dopo parecchio. Cominciavo a chiedermelo. Gli gnomi si preoccupano in fretta e in silenzio, come un orologio che ticchetta.",
	},
	["race.gnome.relation_player.w09.009"] = {
		"{other}! Esuli tutti e due, e per giunta in amicizia. Un giorno percorreremo insieme le sale di Gnomeregan. Fino ad allora, Tinker Town andrà bene.",
		"Ecco {other}. Due gnomi che si ritrovano lontano da casa: comitato immediato.",
	},
	["race.gnome.relation_player.w09.010"] = {
		"{other}. Ho calcolato diciassette modi in cui potrebbe andare. Non me ne piace nessuno, quindi continuo a camminare.",
		"Ecco {other}. Il mio popolo sa quanto costa un tradimento: ci è costato una città. Non pagherò quel prezzo due volte.",
		"{other}. Non ne vale la pena.",
	},
	["race.gnome.relation_player.w09.011"] = {
		"{other}. Abbiamo già duellato. Ho preso appunti. Sto ancora rivedendo il mio metodo.",
		"Ecco {other}. Bel duello, quello. Ho perso in statura e vinto in faccia tosta, secondo i miei conti.",
	},
	["race.gnome.relation_player.w09.012"] = {
		"{other}. Le creature piccole imparano presto quando restare immobili. Le mie ginocchia hanno deciso che è adesso.",
		"Ecco {other}. Sto calcolando le uscite. Sono due, e tutte e due dietro di me.",
	},
]==])

NS:RegisterContextTexts("race:gnome", "itIT", "base_context", [==[
	["race.gnome.npc_meet.001"] = {
		"Qualcuno che insegna! Splendido. Ho una lista di quaranta domande e cercherò di fermarmi a venti.",
		"Lezioni. La mia cosa preferita, subito dopo smontare le cose.",
	},
	["race.gnome.npc_meet.002"] = {
		"Bestie volanti. Creature splendide, ma continuo a pensare a quanto sarebbero migliori con un rotore.",
		"Niente motore, niente indicatore del carburante, solo ali. Primitivo. Affascinante, ma primitivo.",
	},
	["race.gnome.other_action.001"] = {
		"Un duello? Splendido! Era tempo che volevo collaudare qualche teoria sul campo.",
		"Accetto! Se perdo, era un esperimento controllato.",
	},
	["race.gnome.npc_meet.w02.01"] = {
		"Merce! Do solo un'occhiata. Più o meno. Quello è un cardine a molla?",
		"Pagherei il doppio per qualsiasi cosa con degli ingranaggi dentro. Speriamo che il mercante non se ne accorga.",
		"Vediamo la merce. Cercherò di non smontare niente prima di averlo pagato.",
	},
	["race.gnome.other_action.w02.01"] = {
		"Un invito! Splendido. Io porto gli attrezzi, qualcun altro porti i muscoli.",
		"Un gruppo! Eccellente. Il lavoro di squadra è ingegneria, solo con le persone dentro.",
	},
	["race.gnome.npc_meet.w09.001"] = {
		"Una stanza, per favore, e uno sgabello per il banco. Di quelli alti. No, più alto.",
		"Qualcosa di caldo, e un cuscino su cui sedermi per vedere oltre la scodella. Grazie!",
		"Un letto, un pasto e {g:uno gnomo piccolo|una gnoma piccola}. Quasi non ti accorgerai di me, finché non comincerò a chiederti come tira il camino.",
	},
	["race.gnome.npc_meet.w09.002"] = {
		"Una sala comune calda e piena di chiasso. I vecchi meccanici dicono che le locande di Gnomeregan ronzavano di macchinari invece che di canzoni. Mi manca un ronzio che ricordo appena. Anche le canzoni, però, non sono male.",
		"Un letto di sopra, e da nessuna parte una porta a misura di gnomo. Da quando abbiamo perso la città, ogni letto in cui dormo è stato fatto per qualcun altro.",
	},
	["race.gnome.npc_meet.w09.003"] = {
		"Ospitalità nanica! La vostra gente ci ha accolti quando la città è caduta, e non ho ancora offerto un solo giro per sdebitarmi. Comincio adesso.",
		"Gente della montagna alla spina. Allora sarà una versata come si deve, e mi serviranno due mani per il boccale.",
	},
	["race.gnome.npc_meet.w09.004"] = {
		"Puoi tirarmi giù quello dallo scaffale in alto? Non il prezzo. Be', anche quello, se ti va.",
		"Lo prendo. Ne hai uno grande un terzo? No? Allora lo prendo e lo adatto.",
		"Prezzo giusto. L'ho controllato entrando: io controllo tutto, entrando. Abitudine di chi è piccolo in un mondo grande.",
	},
	["race.gnome.npc_meet.w09.005"] = {
		"Guarda la cerniera di quel baule. Qualcuno ci ha messo cura. Noi gnomi le notiamo, queste cose, che si armeggi con gli attrezzi o no.",
		"Il mercante si sporge oltre il banco per trovarmi. Saluto con la mano. Succede una dozzina di volte a settimana: ho imparato a salutare in anticipo.",
	},
	["race.gnome.npc_meet.w09.006"] = {
		"Quel prezzo ha una molla dentro: è scattato appena mi sono {g:avvicinato|avvicinata}. Ingegnoso. Lo ammirerei di più se non dovessi pagarlo io.",
		"Un mercante che adora le monete. Va bene. Io adoro una bella discussione, e ho la testa piena di numeri.",
	},
	["race.gnome.npc_meet.w09.007"] = {
		"Ehilà, lassù! Sì, quaggiù. Tutto tranquillo durante il tuo turno?",
		"Bella armatura. Buone cinghie. Chi ha fatto quelle fibbie sapeva il fatto suo.",
		"Continua così. Noi gnomi dormiamo meglio sapendo che c'è gente alta con le lance che resta sveglia.",
	},
	["race.gnome.npc_meet.w09.008"] = {
		"Una guardia dell'Orda. Sono {g:piccolissimo|piccolissima}, faccio pochissimo rumore, e spero tantissimo che basti.",
		"Acciaio dell'Orda, e io bene in vista. Noi gnomi abbiamo un talento per sgusciare via da qualunque presa. Potrei averne bisogno a breve.",
	},
	["race.gnome.npc_meet.w09.009"] = {
		"Una guardia nanica. Quando la città cadde, furono i nani alle porte di Ironforge a farci entrare. A questa rivolgo un cenno come si deve.",
		"Spalle larghe, un martello grosso come un battente, e la pazienza della montagna. Con quella guardia alle spalle mi sento più al sicuro che dietro molti muri.",
	},
	["race.gnome.npc_meet.w09.010"] = {
		"La bestia volante mi guarda come uno spuntino con la sella. Le spiego con fermezza che sono {g:un passeggero|una passeggera}. Non sembra convinta.",
		"C'è un limite di peso? No? Allora porto lo zaino in più e non lo dico.",
		"Bella bestia. Legami due volte, per favore. Sono {g:così leggero|così leggera} che una buona raffica ha delle opinioni su di me.",
	},
	["race.gnome.npc_meet.w09.011"] = {
		"Wildhammer o Bronzebeard che sia, la gente della montagna con un grifone conosce il cielo. Di' alla bestia che sono un carico, non un pranzo.",
		"Gente della montagna al posatoio. Bene. Cinghie robuste, nodi stretti, e niente acrobazie alla Wildhammer per me, grazie.",
	},
	["race.gnome.npc_meet.w09.012"] = {
		"Insegnami tutto. Poi spiegami perché funziona. Poi spiegami perché funziona il perché. Aspetto.",
		"Ora di lezione! Prenderò appunti. Piccoli, con una calligrafia minuscola, sul dorso della mano se necessario.",
		"Fammelo vedere una volta piano, una volta veloce, e una volta a testa in giù, se è previsto.",
	},
	["race.gnome.npc_meet.w09.013"] = {
		"Un insegnamento severo. Va bene. A Tinker Town mi hanno raccontato che anche i vecchi maestri di Gnomeregan urlavano agli apprendisti: voleva dire che tenevano al risultato.",
		"Modi spicci, poche parole, zero lodi. Le lodi me le faccio per conto mio: {g:bravo|brava}, io. E adesso di nuovo.",
	},
	["race.gnome.npc_meet.w09.014"] = {
		"Un deposito, per favore. Occhio a quella scatola: è etichettata, contro-etichettata, e c'è un biglietto che spiega le etichette.",
		"Tienimeli al sicuro. Tutto ciò che la nostra gente ha lasciato a Gnomeregan è laggiù con i trogg. Questa roba vorrei tenermela.",
		"La cassaforte è robusta? Lavoro nanico? Allora smetto di preoccuparmi. Quasi. Mi preoccuperò in silenzio.",
	},
	["race.gnome.npc_meet.w09.015"] = {
		"Un problema! Che bello. Descrivimelo per bene, senza tralasciare niente, soprattutto le parti che sembrano sciocche.",
		"Ti serve una mano? Ne ho due piccole e una testa molto grande. Scegli tu.",
		"Dimmi cos'è rotto. Gente, bestie, banditi, tubature: è tutto un rompicapo con i denti.",
	},
	["race.gnome.npc_meet.w09.016"] = {
		"Qualcuno del mio popolo che chiede aiuto. Da quando la città è caduta, ci chiediamo aiuto a vicenda di continuo. E rispondiamo sempre.",
		"Gente nostra con un problema. Gli esuli di Tinker Town si prendono cura dei loro: non ho nemmeno bisogno di sentire prima i dettagli.",
	},
	["race.gnome.npc_meet.w09.017"] = {
		"Gli umani chiedono sempre aiuto come se stesse cadendo il cielo. Avendo perso un'intera città, li prendo sul serio.",
		"Un volto umano preoccupato. La loro gente ha perso Lordaeron, la mia Gnomeregan. Le nostre facce si capiscono.",
	},
	["race.gnome.npc_meet.w09.018"] = {
		"L'Alto Inventore Mekkatorque. Ha guidato il nostro popolo fuori quando la città è andata perduta, e parla ancora di riprendercela. Lo seguirei nelle gallerie anche domani.",
		"L'Alto Inventore in persona. Piccolo come tutti noi, e con sulle spalle il peso di un intero popolo. Mi raddrizzo un poco.",
		"Gelbin Mekkatorque. La nostra guida in esilio, che scarabocchia piani per il giorno in cui torneremo a casa. Spero di esserci, quel giorno.",
	},
	["race.gnome.npc_meet.w09.019"] = {
		"si arrampica sullo sgabello più vicino senza aspettare l'invito e attende, con pazienza e un sorriso, che {other} se ne accorga.",
		"bussa due volte sul banco da sotto, poi un'altra volta, un po' più forte, finché chi sta al banco non abbassa lo sguardo.",
	},
	["race.gnome.npc_meet.w09.020"] = {
		"Una bottega gnomesca! Prezzi in colonne ordinate, un registro per il registro. Mi sento già a casa.",
		"Gente nostra che vende. Contratteremo da gnomi come si deve: in fretta, e con i diagrammi.",
	},
	["race.gnome.npc_meet.w09.021"] = {
		"Insegna qualcuno del mio popolo! Allora possiamo saltare la spiegazione lenta e passare direttamente agli errori interessanti.",
		"Gente nostra in cattedra. Facciamolo alla maniera di Gnomeregan: in fretta, con curiosità, e con una piccola esplosione solo se necessario.",
	},
	["race.gnome.npc_meet.w09.022"] = {
		"Oh, allegria anche da parte tua! Ottimo. In due potremmo alimentare una piccola lampada.",
		"Buonumore! Contagioso, vero? Noi gnomi andiamo avanti soprattutto con quello. Quello e il tè.",
	},
	["race.gnome.other_action.w09.001"] = {
		"Una compagnia! Splendido. Mettimi dove vedo tutto e dove nessuno mi pesta.",
		"Ci sto. {g:Piccolo, veloce e pieno|Piccola, veloce e piena} di suggerimenti, quasi tutti buoni.",
		"Sì! Porto il mio ingegno, e lo terrò puntato su qualunque cosa cerchi di morderci.",
	},
	["race.gnome.other_action.w09.002"] = {
		"Un incontro tra amici! Ottimo. Regole: non si mira al cappello.",
		"Io e te? Ah! Va bene. Chi vince offre il tè, chi perde spiega com'è andata.",
		"Volentieri! Ho un trucco nuovo da provare, e su chi provarlo se non su una persona amica?",
	},
	["race.gnome.other_action.w09.003"] = {
		"risponde salutando con entrambe le mani e saltellando un po' sulle punte per farsi vedere.",
		"ricambia il gesto con un inchino ampio che arriva quasi a terra, il che per uno gnomo non è lontano.",
		"risponde con un gran sorriso e un saluto rapido, due dita alla fronte.",
	},
	["race.gnome.other_action.w09.004"] = {
		"Uno scambio? Magnifico. Preparo una lista. Una lista corta. Media. Non preoccuparti della lista.",
		"Scambiamo. Tutto ciò che offro è stato ispezionato, collaudato ed etichettato con lettere piccolissime.",
	},
	["race.gnome.other_action.w09.005"] = {
		"Un nuovo incarico! Problema ricevuto, parametri annotati, soluzione in arrivo. Che bello.",
		"Un altro lavoro. Ogni commissione portata a termine è un passo in più verso il giorno in cui ci riprenderemo la città. Almeno, io le conto così.",
	},
]==])

NS:RegisterContextTexts("race:gnome", "itIT", "base_world", [==[
	["race.gnome.journey.001"] = {
		"Decollo! Mi piacerebbe vedere da vicino la meccanica delle ali. Da una distanza di sicurezza. Che non è questa.",
		"Quota in aumento. Battito cardiaco anche. Entrambi entro limiti accettabili, spero.",
		"Si sale! Promemoria: progettare qualcosa che voli senza bisogno di mangiare.",
	},
	["race.gnome.quest_complete.001"] = {
		"Incarico completato! Efficienza: accettabile. Esplosioni: nessuna degna di nota.",
		"Lavoro fatto, e niente ha preso fuoco. Qualcuno se lo segni.",
		"Finito! Farei un rapporto, ma finirei per riprogettare il modulo.",
	},
	["race.gnome.quest_complete.002"] = {
		"Fatto. Annotato ciò che ha funzionato, annotato ciò che non ha funzionato. La seconda lista è sempre la più utile.",
		"Un altro problema risolto. Non con eleganza, ma risolto: l'eleganza può aspettare la seconda versione.",
		"Ogni incarico concluso è il prototipo del successivo. Questo mi ha insegnato parecchio.",
	},
	["race.gnome.quest_complete.003"] = {
		"spunta una casella immaginaria nell'aria con un piccolo gesto preciso.",
		"si sfrega le mani come un inventore che guarda una macchina accendersi, finalmente.",
		"annota qualcosa di minuscolo in un taccuino ancora più minuscolo e lo sottolinea due volte.",
	},
	["race.gnome.quest_progress.001"] = {
		"Progressi: misurabili. Completamento: in attesa. Morale: sorprendentemente alto.",
		"La prima parte funziona. Dalla seconda in poi, vedremo.",
	},
	["race.gnome.journey.w02.01"] = {
		"Carrello d'atterraggio: gambe. Prestazioni: traballanti ma accettabili.",
		"Atterraggio confermato. Promemoria: progettare un atterraggio più morbido.",
	},
	["race.gnome.journey.w09.001"] = {
		"Le ali battono, la terra scende, e ogni istinto gnomesco che ho dice che servirebbero più rivetti.",
		"Volo a piume e muscoli. Grazioso, davvero. Le nostre macchine volanti delle vecchie guerre avevano almeno un manuale.",
		"Si sale. Ho calcolato le probabilità di cadere. Scelgo di non ricordarmele.",
	},
	["race.gnome.journey.w09.002"] = {
		"stringe la sella con entrambe le mani, i piedi che penzolano ben lontani dalle staffe, e assume un'espressione coraggiosa e scientifica.",
		"si sistema su una sella fatta per qualcuno grande il doppio e si aggrappa con una determinazione cupa e allegra.",
		"sbircia oltre il fianco mentre la terra si allontana, scarabocchia un appunto frettoloso sull'angolo delle ali, poi ci ripensa e si tiene forte.",
	},
	["race.gnome.journey.w09.003"] = {
		"Da quassù il mondo sembra un modellino sul banco da lavoro, ogni strada e ogni fiume disposti in bell'ordine. Mi viene sempre voglia di sistemare qualcosa.",
		"La terra di sotto diventa una mappa, e le mappe sono un conforto per uno gnomo. Tutto al suo posto, a distanza di sicurezza.",
		"Sempre più in alto. I paesi si rimpiccioliscono in schemi ordinati. Vorrei che quelli veri lo fossero la metà.",
	},
	["race.gnome.journey.w09.004"] = {
		"Esiste un manuale per questa creatura? No? Ovviamente no.",
		"Ali, a posto. Cinghie, a posto. {g:Gnomo|Gnoma}, {g:quasi calmo|quasi calma}.",
		"Vola dritto, per favore. Gli gnomi rimbalzano, ma male.",
	},
	["race.gnome.journey.w09.005"] = {
		"Terra solida. Le ginocchia approvano, lo stomaco sta ancora esaminando la questione.",
		"A terra, e tutto in un pezzo. Più tardi scriverò il resoconto del volo: velocità eccellente, comodità discutibile, nemmeno un rivetto.",
		"Di nuovo coi piedi per terra. Volare è meraviglioso, e lo è anche stare in piedi su qualcosa che non sbatte le ali.",
	},
	["race.gnome.journey.w09.006"] = {
		"scivola giù dalla sella, atterra con un saltello, e dà alla bestia una pacca educata e un po' diffidente.",
		"salta giù dalla sella da un'altezza un po' maggiore del previsto, si sistema il cappotto e prosegue come se fosse tutto calcolato.",
		"scende con cautela, controlla una tasca dopo l'altra, e ha l'aria di chi è contento che niente sia rimasto lassù in cielo.",
	},
	["race.gnome.journey.w09.007"] = {
		"Eccoci. Terreno nuovo, problemi nuovi, e molto probabilmente cose nuove da smontare. Che bello.",
		"Finalmente qui. Il volo era la parte facile; ora le gambe si ricordano di essere corte.",
		"Piedi a terra, appunti alla mano. Qualunque cosa serva a questo posto, preferisco saperlo prima che lo chieda.",
	},
	["race.gnome.journey.w09.008"] = {
		"Grazie, mezzo di trasporto piumato. L'atterraggio però è da rivedere.",
		"Bel volo. Più o meno. Ho degli appunti, se a qualcuno interessano.",
	},
	["race.gnome.quest_complete.w09.001"] = {
		"Finito, e tutti i pezzi con cui avevo cominciato sono ancora attaccati. Per me è un collaudo perfetto.",
		"Fatto! Niente fumo, niente scintille, e un solo strillo piccolino, che ho deciso di non contare.",
	},
	["race.gnome.quest_complete.w09.002"] = {
		"Un altro lavoro finito per gente che di uno gnomo non aveva alcun bisogno. Un giorno vorrei finirne uno per Gnomeregan.",
		"Lavoro fatto bene, paga onesta. Eppure non è quello che vorrei fare più di tutto: riaprire i cancelli di casa.",
	},
	["race.gnome.quest_complete.w09.003"] = {
		"si spolvera le mani piccole con due colpi secchi, come un artigiano che chiude il coperchio di una scatola finita.",
		"si alza in punta di piedi per consegnare l'ultima parte, poi si dondola sui talloni con l'aria di chi è molto, molto contento.",
		"fa un cenno rapido e compiaciuto, quello che uno gnomo tiene da parte per un ingranaggio che finalmente ingrana.",
	},
	["race.gnome.quest_complete.w09.004"] = {
		"Problema risolto. Trattenete gli applausi: sono {g:basso|bassa}, e mi passano sopra la testa.",
		"Ecco, sistemato. Potete ringraziarmi quaggiù, un po' sotto il livello degli occhi.",
	},
	["race.gnome.quest_complete.w09.005"] = {
		"Fatto. Ho già annotato tre cose che farei in un altro modo. Non è rimpianto: è una revisione.",
		"Finito, e gli appunti sono più lunghi del lavoro. Per uno gnomo è tempo speso benissimo.",
		"Concluso. Adesso viene il bello: capire perché ha funzionato.",
	},
	["race.gnome.quest_complete.w09.006"] = {
		"Fatto, e fatto per l'Alleanza. Gli esuli di Gnomeregan i debiti li pagano, un incarico dopo l'altro.",
		"Un'altra commissione chiusa per l'Alleanza. Un popolo in esilio deve rendersi utile il doppio, e a me non pesa affatto.",
	},
	["race.gnome.quest_complete.w09.007"] = {
		"Una ricompensa quasi troppo pesante da portare. Per uno gnomo non esiste problema più bello.",
		"Grazie! Per questa borsa mi servono tutte e due le braccia, ed è proprio così che mi piacciono le borse.",
	},
	["race.gnome.quest_complete.w09.008"] = {
		"conta la ricompensa moneta per moneta, aggrotta la fronte e la riconta con la cura di chi verifica una misura.",
		"soppesa il compenso nel palmo minuto, fa un rapido conto a fior di labbra e lo mette via con aria soddisfatta.",
	},
	["race.gnome.quest_complete.w09.009"] = {
		"I sopravvissuti dicono che fu Thermaplugg a consigliare di inondare Gnomeregan di veleno per salvarla. Quello che aggiusto io, lo aggiusto perché il paziente viva.",
		"Mekkatorque diede ascolto al consigliere sbagliato, raccontano gli esuli, e una città intera ne pagò il prezzo. Le mie soluzioni le controllo due volte.",
	},
	["race.gnome.quest_complete.w09.010"] = {
		"Incarico completato. Archiviatelo sotto: cose finite da qualcuno di piccolo dopo che l'avevano chiesto a qualcuno di grosso.",
		"Tutto fatto. Buffo quante volte il lavoro finisca a chi sta più vicino al pavimento.",
	},
	["race.gnome.quest_complete.w09.011"] = {
		"Un lavoro finito è la prova che il mondo si può ancora aggiustare. Agli gnomi una prova così serve, ogni tanto.",
		"Qualcosa era rotto, e adesso non lo è più. Dopo Gnomeregan, quella sensazione non mi stanca mai.",
		"Una cosa rimessa a posto. Non ripara una città, ma ripara il mio umore, ed è già qualcosa.",
	},
	["race.gnome.quest_complete.w09.012"] = {
		"Fatto! Vorrei una ricevuta, un panino e la prossima cosa impossibile, in quest'ordine.",
		"Finito! Allora, c'è qualcosa da mangiare e qualcosa di più difficile da fare? Meglio tutte e due.",
		"Sistemato. Che altro avete che nessuno vuole toccare?",
	},
	["race.gnome.quest_complete.w09.013"] = {
		"si arrampica sulla cassa più vicina per dare la buona notizia da un'altezza più dignitosa.",
		"si schiarisce la voce, si drizza quanto più può e annuncia il successo alla fibbia della cintura di qualcuno.",
	},
	["race.gnome.quest_complete.w09.014"] = {
		"Sotto Dun Morogh, in qualche galleria, gli gnomi che non sono riusciti a uscire vagano ancora per i corridoi, malati e perduti. Ogni buona azione quassù è una parola che vorrei mandare giù fino a loro.",
		"Gli gnomi lebbrosi si aggirano ancora in ciò che resta di Gnomeregan. Finisco il mio lavoro quassù e penso a loro, ogni volta.",
	},
	["race.gnome.quest_complete.w09.015"] = {
		"Finito. Cos'altro c'è di rotto?",
		"Sistemato. Avete qualcosa di più difficile?",
		"Fatto. Il prossimo problema, prego.",
	},
	["race.gnome.quest_complete.w09.016"] = {
		"Hanno affidato il lavoro alla persona più piccola della stanza. La persona più piccola della stanza l'ha appena finito.",
		"Da una taglia come la mia nessuno si aspettava granché. Le aspettative, a quanto pare, si possono regolare.",
	},
	["race.gnome.quest_complete.w09.017"] = {
		"Felice di aiutare! Se si rompe qualcos'altro, chiedete dello gnomo. Di solito ce n'è uno nei paraggi, tra i piedi.",
		"{g:Ben lieto|Ben lieta} di dare una mano. Mani piccole, ma arrivano dove quelle grosse non entrano.",
	},
	["race.gnome.quest_complete.w09.018"] = {
		"Fatto, e le mie gambe hanno camminato il doppio di quelle di chiunque altro. La prossima volta mi faccio prestare un mechanostrider.",
		"Finito. Passi corti, commissioni lunghe: qualcuno dovrebbe inventare un rimedio, e tanto vale che sia uno gnomo.",
	},
	["race.gnome.quest_complete.w09.019"] = {
		"Problema, tentativo, fallimento, tentativo migliore, soluzione. L'ordine non cambia mai: cambia solo quanti fallimenti ci stanno in mezzo.",
		"Provare, sbagliare, correggere, riprovare. È il ritmo dei vecchi artigiani gnomi, e ha funzionato anche stavolta.",
	},
	["race.gnome.quest_complete.w09.020"] = {
		"canticchia tre note allegre e stonate di trionfo e intasca la ricompensa.",
		"si lascia scappare un fischietto contento fra i denti e saluta il lavoro finito con una pacca.",
		"si illumina di un sorriso largo e improvviso da gnomo, che occupa quasi tutto un viso piccolo.",
	},
	["race.gnome.quest_complete.w09.021"] = {
		"Fatto, e al primo colpo. Be', al primo colpo che contava.",
		"Riuscito al primo tentativo! Il primo che qualcuno abbia visto, almeno.",
	},
	["race.gnome.quest_complete.w09.022"] = {
		"Un nano alzerebbe le spalle e la chiamerebbe una giornata di lavoro onesto. Uno gnomo ne disegnerebbe un grafico. Io faccio tutte e due le cose.",
		"I nani di Ironforge finiscono un lavoro e vanno a farsi una birra. Gli gnomi finiscono un lavoro e vanno a prendere la matita. Per stavolta provo la birra.",
	},
	["race.gnome.quest_complete.w09.023"] = {
		"Tinker Town ne sentirà parlare, e probabilmente con molti più dettagli di quanti ne voglia.",
		"A Tinker Town qualcuno si sentirà raccontare tutta la storia, con tanto di schemi, che l'abbia chiesto o no.",
	},
	["race.gnome.quest_complete.w09.024"] = {
		"Che resti agli atti: l'ha fatto uno gnomo! Mani piccole, risultati grandi!",
		"Scrivetelo da qualche parte: portato a termine da uno gnomo di Gnomeregan, in esilio e in forma smagliante!",
		"Mettete il nome del mio popolo su questo. Gli gnomi: quelli bassi che le cose le finiscono!",
	},
	["race.gnome.quest_complete.w09.025"] = {
		"Ogni lavoro finito quaggiù è un'abilità in più che gli gnomi potranno portare a casa, quando ci sarà di nuovo una casa dove portarla.",
		"Con queste commissioni continuo a imparare. Gnomeregan la ricostruiranno gnomi che, nell'attesa, avranno imparato moltissimo.",
	},
	["race.gnome.quest_complete.w09.026"] = {
		"traccia nell'aria con un dito un rapido schema di quanto è appena successo, poi gli rivolge un cenno soddisfatto.",
		"si picchietta due volte la tempia, come per archiviare tutta la faccenda in un posto sicuro, da studiare più tardi.",
	},
	["race.gnome.quest_complete.w09.027"] = {
		"Finito come si deve, non soltanto finito. C'è differenza, e uno gnomo se ne accorge sempre.",
		"Funziona, e continuerà a funzionare. È la seconda parte quella che conta.",
		"Fatto con una cura sotto cui metterei la firma. L'Alto Inventore non chiederebbe niente di meno.",
	},
	["race.gnome.quest_complete.w09.028"] = {
		"Ecco qua, tutto aggiustato. Se mai dovesse guastarsi di nuovo, farò finta di stupirmi.",
		"È tutto tuo, in buon ordine. Trattalo con garbo, e lui farà lo stesso con te.",
	},
	["race.gnome.quest_progress.w09.001"] = {
		"Fase uno completata. Fase due: la stessa cosa, solo di più.",
		"Risultati parziali. E anche promettenti.",
		"Una parte è fatta. Il resto è questione di ripetere e correggere.",
	},
	["race.gnome.quest_progress.w09.002"] = {
		"Ci sono tutti i pezzi! Si torna da chi l'ha chiesto: voglio vedere che faccia fa.",
		"Raccolto tutto! È ora del giro di consegna.",
	},
	["race.gnome.quest_progress.w09.003"] = {
		"conta sulle dita minute quello che è fatto, finisce le dita e ricomincia con un sorriso.",
		"depenna un'altra riga di una lista tenuta tutta a mente, e canticchia.",
	},
	["race.gnome.quest_progress.w09.004"] = {
		"Qui ho finito. Il ritorno a piedi è l'unica parte di tutto questo che non riesco a ottimizzare.",
		"Fatto. Adesso il lungo viaggio di ritorno su gambe corte, l'unico difetto di un progetto per il resto eccellente.",
	},
	["race.gnome.reputation_change.w09.001"] = {
		"Adesso hanno più stima di me. Un popolo in esilio impara che la benevolenza vale più dell'oro.",
		"Un po' di fiducia in più, guadagnata. Gli gnomi tengono registri accurati, e questa va nella colonna buona.",
		"La mia reputazione migliora. Ironforge ha insegnato al mio popolo cosa significa quando degli sconosciuti decidono di fidarsi.",
	},
	["race.gnome.rest_enter.w09.001"] = {
		"Un posto per riposare. Prima trovo una sedia della mia misura, cosa che richiederà un po', poi riposerò il doppio.",
		"Finalmente riposo. Le mie gambe hanno fatto doppio lavoro tutto il giorno solo per stare al passo col mondo.",
		"Un posto sicuro dove sedersi. Uno gnomo si ricarica in fretta, con un cuscino e cinque minuti senza esplosioni.",
	},
	["race.gnome.rest_enter.w09.002"] = {
		"si arrampica su una panca pensata per gente più alta, le gambe a penzoloni, e si lascia sfuggire un lungo sospiro soddisfatto.",
		"avvicina uno sgabello al calore, tira fuori di tasca un taccuino spiegazzato, e si dimentica subito di aprirlo.",
	},
	["race.gnome.rest_enter.w09.003"] = {
		"Riposare in stanze prese in prestito è ormai una specialità gnomesca. Si tira fuori l'essenziale, si prende il posto più caldo, e per un'ora è casa abbastanza.",
		"Una locanda, un letto, una porta che si chiude. Cose semplici. L'esilio ci ha insegnato a non chiamarle piccole.",
	},
]==])

NS:RegisterContextTexts("race:gnome", "itIT", "base_dialogues", [==[
	["race.gnome.npcd_flightmaster_bye.w09.001"] = {
		"Allaccia le cinghie due volte: con quel peso piuma basta una folata a portarti via. Ecco. Si parte.",
		"Tieniti al pomo, non alle piume. L'ultimo gnomo che ho mandato su ha passato tutto il viaggio a studiare le giunture delle ali.",
	},
	["race.gnome.npcd_flightmaster_open.w09.001"] = {
		"Su, ti do una spinta. C'è più sella che gnomo, quindi siediti al centro.",
		"In sella. La bestia quasi non si accorge del peso di uno gnomo, e per te vuol dire un viaggio liscio.",
	},
	["race.gnome.npcd_flightmaster_route.w09.001"] = {
		"Non lungo. Abbastanza per contare i rivetti delle briglie, cosa che a quanto pare fanno tutti gli gnomi.",
		"Abbastanza tranquillo. Gli gnomi di solito lo passano a capire come renderlo più veloce. Dimmelo, se ci riesci.",
	},
	["race.gnome.npcd_guard_bye.w09.001"] = {
		"Va' con prudenza. Là fuori la gente piccola passa inosservata: a volte è una fortuna, a volte no.",
		"Vai pure. Se qualcosa di grosso ti viene addosso, mi dicono che gli gnomi sono bravissimi a non trovarsi dove atterra.",
	},
	["race.gnome.npcd_guard_danger.w09.001"] = {
		"I trogg. Dove c'è una grotta c'è il rischio di trovarli, e alla tua gente hanno già fatto abbastanza male.",
		"Là fuori, essere piccoli vuol dire che certe bestie ti prendono per uno spuntino. Fagli capire subito che non è così.",
	},
	["race.gnome.npcd_guard_directions.w09.001"] = {
		"Tieniti al bordo della strada, che la gente grossa non ti calpesti, e segui la via principale. Se la perdi, chiedi ancora.",
		"Ti farei una mappa, ma finiresti per migliorarla. Strada principale, poi segui il fiuto: voi gnomi fate sempre così.",
		"Te la caveresti in un labirinto a ingranaggi: qualche strada non ti darà problemi. Punta all'angolo più affollato e chiedi lì.",
	},
	["race.gnome.npcd_guard_open.w09.001"] = {
		"Eh? Ah, {g:uno gnomo|una gnoma}. Scusa, guardavo sopra la tua testa. Che c'è?",
		"La perdita di Gnomeregan è una brutta storia. Se posso fare qualcosa per qualcuno della sua gente, dimmelo.",
		"Gli gnomi: svelti, piccoli, educati. Se tutti i visitatori fossero come voi non avrei niente da fare. Parla pure.",
	},
	["race.gnome.npcd_innkeeper_bye.w09.001"] = {
		"Vai pure. Attenzione agli stivaloni per strada: non tutti guardano dove mettono i piedi.",
		"Buona strada. E quando Gnomeregan tornerà vostra, tienimi una stanza laggiù.",
		"Arrivederci! Torna con un'altra idea: l'ultimo gnomo me ne ha lasciate tre, e non ne ho ancora capita una.",
	},
	["race.gnome.npcd_innkeeper_news.w09.001"] = {
		"Da Dun Morogh dicono che i trogg continuano a sciamare dalle parti di Gnomeregan. Mi dispiace: so che preferiresti sentire qualcosa di allegro.",
		"Si dice che Mekkatorque non abbia smesso un solo giorno di progettare la riconquista della vostra città. Voi gnomi non vi arrendete mai, eh?",
		"A Ironforge si torna a parlare di Thermaplugg, ancora rintanato laggiù con le sue macchine. Un traditore in un palazzo di latta, lo chiamano.",
	},
	["race.gnome.npcd_innkeeper_open.w09.001"] = {
		"Chi è? Ah, laggiù! Entra. Tengo una cassetta accanto al bancone per gli gnomi: sali e parliamo guardandoci negli occhi.",
		"Avanti, avanti. C'è uno sgabello col gradino, fatto per la tua gente. Non lasciarlo prendere agli altri.",
	},
	["race.gnome.npcd_innkeeper_open.w09.002"] = {
		"{g:Uno gnomo|Una gnoma}! Siediti vicino al fuoco e chiacchiera: la tua gente porta sempre la conversazione migliore oltre quella porta.",
		"Entra pure. Ti taglio il pane piccolo: ho imparato che gli gnomi mangiano come passerotti e cinguettano come uno stormo intero.",
	},
	["race.gnome.npcd_innkeeper_rest.w09.001"] = {
		"Ti do la stanzetta sotto le scale. Non ridere: per uno gnomo è praticamente un salone.",
		"I letti sono tutti fatti per gente più grossa. Avrai tanto spazio da poter dormire di traverso senza arrivare al bordo.",
	},
	["race.gnome.npcd_innkeeper_sit.w09.001"] = {
		"Siediti, siediti. I piedi non arriveranno a terra, ma non importa a nessuno: metà degli gnomi che conosco li fanno dondolare apposta.",
		"Fa' come a casa tua. Gli gnomi trovano sempre l'angolo più accogliente della sala: vediamo quale sceglierai tu.",
	},
	["race.gnome.npcd_innkeeper_thanks.w09.001"] = {
		"Figurati! La tua gente dice grazie più di tutti i miei clienti, e due volte più in fretta.",
		"Nessun disturbo. Il grazie di uno gnomo arriva sempre con un consiglio sul camino. Ci penserò.",
	},
	["race.gnome.npcd_merchant_bye.w09.001"] = {
		"Buoni affari. Se lo migliori, riportamelo: magari te lo ricompro io.",
		"Arrivederci. Occhio al gradino: per qualcuno è più alto di quanto sembra.",
		"Stammi bene. Gli gnomi escono sempre dalla mia bottega con più domande che pacchi. Ci ho preso gusto.",
	},
	["race.gnome.npcd_merchant_news.w09.001"] = {
		"Rame e stagno costano cari di questi tempi: a Tinker Town gli gnomi comprano tutto quello che arriva. La tua gente fa lavorare le fonderie.",
		"Dicono che il Deeprun Tram viaggi sempre pieno. Metà dei passeggeri sono gnomi diretti a Stormwind per una commissione o l'altra.",
	},
	["race.gnome.npcd_merchant_open.w09.001"] = {
		"Vedo spuntare la cima di una testa dal banco: dev'essere uno gnomo. Cosa ti do?",
		"Monta pure sulla cassa, se vuoi. Il mio banco l'hanno fatto per gente più alta, ma i tuoi soldi valgono uguale.",
	},
	["race.gnome.npcd_merchant_open.w09.002"] = {
		"Ah, {g:uno gnomo|una gnoma}. Chiederai come funziona ogni cosa prima di chiedere quanto costa. Fai pure, le domande mi piacciono.",
		"Agli gnomi piace vedere cosa c'è dentro le cose, lo so. Guarda quanto vuoi: se lo smonti, l'hai comprato.",
	},
	["race.gnome.npcd_merchant_thanks.w09.001"] = {
		"Grazie a te! Gli gnomi sono i clienti più educati che servo, e la concorrenza è agguerrita.",
		"Prego. Torna a dirmi come ha retto: la tua gente fa sempre rapporto, e nei dettagli.",
	},
	["race.gnome.npcd_merchant_wares.w09.001"] = {
		"Le taglie piccole sono in quell'angolo: guanti e stivali su misura per gli gnomi. Li tengo perché nessun altro si prende il disturbo.",
		"Fil di ferro, molle, minuterie d'ottone e mantelli caldi per le strade di montagna. Quasi tutto lo comprano gli gnomi.",
	},
	["race.gnome.npcd_trainer_open.w09.001"] = {
		"{g:Uno gnomo|Una gnoma}. Capirai l'idea prima che io abbia finito di spiegarla: il difficile sarà la pratica.",
		"Statura piccola, mente svelta e una testa piena di domande. Bene: falle tutte, ma tra un esercizio e l'altro.",
	},
]==])
