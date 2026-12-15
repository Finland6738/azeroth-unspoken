-- Base texts in itIT, ADR 0063: Races/Skyborne. One source per pack, context "race:skyborne": built at login only for a character of this race (LANG-2); the rules are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("race:skyborne", "itIT", "base_combat", [==[
	["race.skyborne.battle.sky1.001"] = {
		"Il vento alle spalle, e tu davanti. Mi basta!",
		"Ho imparato a combattere a un passo dall'orlo del cielo. Tu non mi spaventi!",
	},
	["race.skyborne.lowhp.sky1.001"] = {
		"Non qui. Chi saprebbe, quaggiù, che devono darmi al vento?",
		"Respira. C'è più aria di così. Ce n'è sempre stata di più.",
	},
	["race.skyborne.victory.sky1.001"] = {
		"Va' lieve. Il vento prende tutti, alla fine.",
		"È finita. Il resto lo tenga il vento.",
	},
	["race.skyborne.battle.w38.blade.001"] = {
		"Salve. E con le cortesie ho finito!",
		"Mi hanno insegnato che prima si saluta. Ecco, ho salutato.",
		"Prego, prima tu. No? Allora io!",
	},
	["race.skyborne.battle.w38.blade.002"] = {
		"Siamo pochi. Non posso permettermi di sprecarne uno, neanche quando tocca a me.",
		"Gli Skyborne non sono tanti da poterne smarrire uno per strada. Attenzione.",
	},
	["race.skyborne.battle.w38.blade.003"] = {
		"Quaggiù mi tengono tutti aperta la porta. Tu puoi farne a meno.",
		"Mi danno sempre della creatura delicata. Con molto garbo. Vogliamo verificare?",
		"Su, fa' pure conto che mi sia {g:perso|persa}!",
	},
	["race.skyborne.battle.w38.blade.004"] = {
		"Mi arrabbio tardi. Chiedi in giro quanto dura.",
		"Ce ne vuole, per farmi perdere la pazienza. Ecco, è persa, e adesso è un guaio per due.",
	},
	["race.skyborne.battle.w38.blade.005"] = {
		"stringe i gomiti al corpo, a suo agio in uno spazio da ripostiglio.",
		"fa un passo corto, e uno solo.",
		"si raccoglie in poco posto, e lì rimane.",
	},
	["race.skyborne.battle.w38.blade.006"] = {
		"Chi mi ha insegnato gridava una parola sola: piedi! E va bene. Piedi!",
		"Gomiti! Ginocchia! Mento! Ecco, ti ho presentato chi mi ha addestrato.",
	},
	["race.skyborne.battle.w38.blade.007"] = {
		"sospira come uno scolaro chiamato alla lavagna, e si mette all'opera.",
		"borbotta un vecchio esercizio, e i piedi ubbidiscono prima che abbia finito.",
		"si mette in una posa imparata a memoria, con tutti i segni della noia.",
	},
	["race.skyborne.battle.w38.blade.008"] = {
		"Odiavo gli allenamenti. Vorrei chiedere scusa agli allenamenti.",
		"Tutte quelle ore di esercizi, e io col muso dalla prima all'ultima. Dunque, quale piede andava avanti?",
	},
	["race.skyborne.battle.w38.blade.009"] = {
		"Detesto gli sprechi. Almeno facciamo presto.",
		"C'erano cento modi migliori di usare le forze, le tue e le mie.",
	},
	["race.skyborne.battle.w38.blade.010"] = {
		"Se era un discorso, taglia!",
		"Ho dormito in mezzo a burrasche più rumorose di te!",
		"Qualcosa da dire? Tra poco ho da fare.",
	},
	["race.skyborne.battle.w38.blade.011"] = {
		"dice una sola parola in darnassiano, breve. Un saluto non sembra.",
		"accenna un inchino piccolo e corretto: per un po', l'ultima gentilezza.",
		"abbassa le lunghe orecchie all'indietro e si protende.",
	},
	["race.skyborne.battle.w38.blade.012"] = {
		"Nella lettera a casa la chiamerò una divergenza. Breve, se possibile.",
		"Come si scrive una cosa così a una zia? Cara zia, mangio bene, e sul resto sorvoliamo.",
	},
	["race.skyborne.battle.w38.blade.013"] = {
		"Prima guarda. Poi muoviti.",
		"Dentro si è fatto silenzio. Bene. Tutto il resto gridi pure.",
		"Cerca il varco, e la paura lasciala a dopo. Non scappa.",
	},
	["race.skyborne.battle.w38.blade.014"] = {
		"Avevo pronta una frase pacata. Pazienza!",
		"Ah, questa rabbia la tenevo da parte!",
		"E addio calma. In guardia!",
	},
	["race.skyborne.battle.w38.blade.015"] = {
		"Ecco che mi scappa da ridere. Contegno, per favore.",
		"Non vedevo l'ora. Mia nonna non deve saperlo mai.",
	},
	["race.skyborne.battle.w38.blade.016"] = {
		"si guarda le mani, le trova pronte e le solleva.",
		"chiude gli occhi un istante. Quando li riapre, non hanno più domande da fare.",
	},
	["race.skyborne.battle.w38.high.001"] = {
		"Questo è contro il regolamento!",
		"Il rapporto su di te sarà breve.",
		"Nell'High Order c'è un elenco delle pessime decisioni. La tua è appena entrata!",
	},
	["race.skyborne.battle.w38.high.002"] = {
		"Prima osserva. Poi sbrigati.",
		"Tre istruttori, tre regole per questo momento, tutte diverse. Scegline una e via.",
	},
	["race.skyborne.battle.w38.high.003"] = {
		"misura la distanza una volta sola, e una volta basta.",
		"si mette in guardia come insegnano le figure, poi sposta un piede: le figure non hanno mai dovuto combattere.",
	},
	["race.skyborne.battle.w38.wind.001"] = {
		"Per l'Orda! Si dice così, vero?",
		"In ritardo con l'Orda, puntuale con te!",
		"Gli anziani aspetterebbero. Io no!",
	},
	["race.skyborne.battle.w38.wind.002"] = {
		"Nessun segno, nessun avviso. Nel mio ordine è la regola.",
		"Mi hanno insegnato ad ascoltare fino alla certezza. Eccola.",
	},
	["race.skyborne.battle.w38.wind.003"] = {
		"snocciola una benedizione dei Windshaper saltando tutte le pause.",
		"resta in ascolto un lungo istante, all'uso dei Windshaper, poi ne ha sentito abbastanza.",
	},
	["race.skyborne.lowhp.w38.blade.001"] = {
		"Due respiri, un passo. Che il conto torni, per favore.",
		"Dentro contando due, fuori contando tre. Quel che avanza, alle gambe.",
		"Ho fiato per un'idea buona. Che arrivi.",
	},
	["race.skyborne.lowhp.w38.blade.002"] = {
		"Qui, chi saprebbe a chi scrivere?",
		"Siamo pochi. Qualcuno dovrebbe apparecchiare per uno di meno. Resisti.",
		"Aspetterebbero le mie lettere per un pezzo, prima di capire. Non farglielo.",
	},
	["race.skyborne.lowhp.w38.blade.003"] = {
		"No, grazie!",
		"Mi vedo {g:costretto|costretta} a declinare!",
		"Morire, che offerta generosa. La respingo, con i miei omaggi!",
	},
	["race.skyborne.lowhp.w38.blade.004"] = {
		"Cenere lo divento quando pare a me!",
		"Cenere di me non ne fai. Ho troppe cose lasciate a metà!",
	},
	["race.skyborne.lowhp.w38.blade.005"] = {
		"Testa fredda. Fredda, ho detto.",
		"Lascia perdere la ferita. Da dove arriva la prossima?",
		"Ho imparato a camminare accanto al vuoto. So tenermi in piedi.",
	},
	["race.skyborne.lowhp.w38.blade.006"] = {
		"si fa sottile come una porta socchiusa.",
		"barcolla, ritrova l'equilibrio e se lo tiene stretto.",
		"stringe le labbra, e di terreno non ne cede più.",
	},
	["race.skyborne.lowhp.w38.blade.007"] = {
		"Non posso. Devo ancora dei soldi a un cugino.",
		"Ho in testa una lettera per casa, scritta a metà. Come finale, questo è pessimo.",
	},
	["race.skyborne.threat.w38.blade.001"] = {
		"Questa è la mia voce gentile. Ne ho un'altra.",
		"Dicono che ho modi squisiti. Mi spiacerebbe perderli per te.",
		"Pensaci bene. Aspetto. Poco.",
	},
	["race.skyborne.threat.w38.blade.002"] = {
		"Fa' un altro passo, e smetto di fare l'ospite.",
		"In ogni terra mi comporto da ospite come si deve. So fare anche un'eccezione.",
	},
	["race.skyborne.threat.w38.blade.003"] = {
		"dice una parola sola, vattene, e la dice pianissimo.",
		"tiene lo sguardo fisso davanti a sé, finché il resto non lo dice il silenzio.",
	},
	["race.skyborne.victory.w38.blade.001"] = {
		"tende le mani, i palmi in giù, e aspetta che smettano di tremare.",
		"si accovaccia con le braccia attorno alle ginocchia, e non dice una parola.",
		"si scioglie le dita a una a una; il mignolo è l'ultimo a convincersi.",
	},
	["race.skyborne.victory.w38.blade.002"] = {
		"Il silenzio torna tutto insieme, come un ospite che non sa dove sedersi.",
		"Quanto gridavo. Me ne accorgo adesso.",
		"Prima finisce il rumore. Poi lo vengono a sapere le ginocchia.",
	},
	["race.skyborne.victory.w38.blade.003"] = {
		"Da queste parti sono in casa d'altri, e guarda in che stato lascio le cose.",
		"Chiedo scusa al posto. Metterei in ordine, se sapessi dove va ogni cosa.",
	},
	["race.skyborne.victory.w38.blade.004"] = {
		"Sarà sconveniente avere tanta fame subito dopo. Chi ha del pane?",
		"Adesso mangerei una pagnotta intera, a due mani, senza rivolgere la parola a nessuno fino alle briciole.",
	},
	["race.skyborne.victory.w38.blade.005"] = {
		"Non ci passo sopra. Faccio il giro. Mi costa quattro passi.",
		"Prima di andare, guarda bene. Mia madre diceva che lo si deve anche a una tazza rotta.",
	},
	["race.skyborne.victory.w38.blade.006"] = {
		"La prima volta, un'ora di racconto. La decima: c'è stato uno scontro, ho vinto, passami il sale.",
		"Ogni volta che racconto uno scontro tolgo qualcosa. Di solito il pezzo in cui correvo in tondo.",
		"Tra un mese sarà una frase sola, e più bella di quanto si meriti.",
	},
	["race.skyborne.victory.w38.blade.007"] = {
		"Chiedo scusa per il linguaggio di poco fa. Tutto quanto.",
		"È durata anche troppo. In parte per colpa mia.",
		"Ecco fatto. Dunque, le buone maniere dove le avevo messe?",
	},
	["race.skyborne.victory.w38.blade.008"] = {
		"Mi è piaciuto. Me ne vergognerò appena avrò finito di esserne {g:contento|contenta}.",
		"Nel bel mezzo mi stavo divertendo un mondo. Questo, a raccontarla, lo salto.",
	},
	["race.skyborne.victory.w38.blade.009"] = {
		"A casa non c'è nessuna notizia da portare. Il premio è tutto qui.",
		"Siamo così pochi che un nome in meno avrebbe zittito ogni tavola. Che mangino in pace.",
	},
	["race.skyborne.victory.w38.blade.010"] = {
		"si riordina i capelli con gran cura, e solo dopo si guarda intorno.",
		"scopre uno strappo nella manica, e sembra dispiacersene più che di tutto lo scontro.",
		"si inchina a chi è caduto, un po' troppo, e deve appoggiare una mano per non finire lungo.",
	},
	["race.skyborne.victory.w38.blade.011"] = {
		"Riposa. Nessuno ti chiederà più niente.",
		"La lite si ferma qui. Io la lascio dov'è.",
		"Mi spiace che si sia dovuta chiudere così. Ecco, l'ho detto.",
	},
	["race.skyborne.victory.w38.blade.012"] = {
		"Chi mi ha insegnato avrebbe trovato nove errori. Io ne ho trovati dieci: sto migliorando.",
		"Guardia troppo larga a sinistra, troppa superbia dappertutto. Per il resto, discreto.",
		"So benissimo che urlo mi prenderei adesso, e me lo meriterei.",
	},
	["race.skyborne.victory.w38.blade.013"] = {
		"Tutta quella forza, e ce la siamo spesa addosso.",
		"Possibile che non servissimo a niente di meglio, tu e io?",
		"Che spreco. Lo direi anche se avessi perso.",
	},
	["race.skyborne.victory.w38.blade.014"] = {
		"mormora qualche parola in darnassiano per chi è caduto, a voce troppo bassa perché si capisca.",
		"si fa da parte e abbassa lo sguardo, senza nessuna fretta di andarsene.",
	},
	["race.skyborne.victory.w38.high.001"] = {
		"Scrivilo semplice: c'è stato uno scontro, ed è finito. Tutto il resto è ornamento.",
		"Negli archivi dell'ordine una cosa così occupa una riga, e la riga non dice mai quanto rumore c'era.",
		"I vecchi rapporti avevano una parola per questo: risolto. L'ho copiata cento volte senza sentire quanto è fredda.",
	},
	["race.skyborne.victory.w38.high.002"] = {
		"Nel disegno era tutta un'altra cosa.",
		"A verbale: avevo un piano. Sempre a verbale: è durato finché non si è mosso qualcuno.",
	},
	["race.skyborne.victory.w38.wind.001"] = {
		"E adesso si ride, giusto? Gli orchi a questo punto ridono sempre. Ci sto prendendo la mano.",
		"Dunque: i tamburi prima, da bere dopo. Credo di aver capito l'Orda.",
		"Che gran baccano. Comincio a capire perché all'Orda piaccia tanto.",
	},
	["race.skyborne.victory.w38.wind.002"] = {
		"Addio, allora. Nel mio ordine mi hanno insegnato a dirlo anche agli sconosciuti. Vorrei solo poter promettere che c'è ancora chi lo sente.",
		"Mia nonna chiedeva agli spiriti di fare un pezzo di strada con chi moriva, nemici compresi. Lo chiedo anch'io. Chi venga, non so dirlo.",
	},
]==])

NS:RegisterContextTexts("race:skyborne", "itIT", "base_exploration", [==[
	["race.skyborne.muse.sky1.001"] = {
		"Dove sono {g:cresciuto|cresciuta} la terra aveva un bordo, e si imparava presto fin dove era prudente andare. Quaggiù continua e basta.",
		"Quaggiù nessuno cerca il bordo prima di sedersi. Non c'è nessun bordo. Io lo cerco lo stesso.",
	},
	["race.skyborne.muse.sky1.002"] = {
		"Cosa darei per una mela delle tempeste. Una come si deve, appena staccata dal ramo.",
		"Qui mi chiedono da dove vengo e io indico in alto. Si fa prima, e non serve mai a niente.",
	},
	["race.skyborne.muse.sky1.003"] = {
		"A casa le cose antiche non sono di nessuno. Se ne ha cura per un po', poi si passano a qualcun altro. Qui ci mettono le serrature.",
		"Mi hanno insegnato che un cimelio è di tutti quelli che verranno dopo. Cerco di trattare così anche le strade prese in prestito.",
	},
	["race.skyborne.muse.sky1.004"] = {
		"I miei anziani mi hanno insegnato a chiedere prima al vento. Ha smesso di rispondere qualche anno fa. Io chiedo ancora.",
		"Gli spiriti del vento hanno taciuto, e non abbiamo mai saputo perché. Quando parliamo, una pausa per loro la lasciamo ancora.",
	},
	["race.skyborne.muse.sky1.005"] = {
		"I magister da cui discendiamo leggevano le linee di faglia come i marinai leggono le stelle. Quaggiù mi basterebbe saper leggere qualcosa.",
		"Diecimila anni di appunti scrupolosi, e non una pagina su come si attraversa un campo pieno di fango.",
	},
	["race.skyborne.landmark.w38.ground.001"] = {
		"{landmark}. A sentirlo raccontare era più grande. Succede, quando chi racconta vuole un'altra birra.",
		"Di {landmark} mi aveva parlato un ambulante, che lo sapeva da un cuoco. In due ne avevano azzeccata una: il nome.",
		"{landmark}. La gente ci si orienta. «Non puoi sbagliare», mi hanno detto. Si vede che non mi conoscevano.",
	},
	["race.skyborne.landmark.w38.ground.002"] = {
		"osserva {landmark} senza fretta, le mani dietro la schiena, come si fa nel salotto buono degli altri.",
		"percorre {landmark} con lo sguardo da un capo all'altro e ritorno, con lo scrupolo di chi sarà interrogato.",
		"davanti a {landmark} si fa più {g:silenzioso|silenziosa}, e dire che non stava parlando.",
	},
	["race.skyborne.landmark.w38.ground.003"] = {
		"{landmark}. Qui qualcuno ci ha messo tanta fatica. Vorrei che sapesse che si vede.",
		"Datemi un momento per {landmark}. Ho sempre fretta, e dopo me ne pento.",
	},
	["race.skyborne.muse.w38.ground.001"] = {
		"Sulle loro monete c'è una faccia. Ho chiesto di chi fosse. La fornaia l'ha guardata per la prima volta in vita sua e ha detto: lo zio di qualcuno, direi.",
		"Le monete con la faccia più buona le metto da parte. Come economia è un disastro: ce ne sono undici di rame che non ho cuore di spendere.",
		"Una volta, di resto, mi hanno dato una monetina di rame così liscia che mento e corona erano la stessa cosa. Per quante tasche sarà passata? Nel dubbio, sapone.",
	},
	["race.skyborne.muse.w38.ground.002"] = {
		"Mi ha spillato quattro monete d'argento di troppo e mi ha fatto un pacchetto splendido. Ci torno di sicuro: dove lo trovo un servizio così?",
		"Se ti portano la merce fino in strada e ti salutano con la mano, hai pagato il doppio.",
	},
	["race.skyborne.muse.w38.ground.003"] = {
		"La prima volta che ho contrattato, lei ha detto nove e io ho detto che mi pareva giusto. C'è rimasta così male che le ho offerto dieci.",
		"Mi alleno a tirare sul prezzo a mente, facendo tutte e due le parti. Vince sempre chi vende.",
		"Il trucco, mi avevano spiegato, è voltare le spalle e andarsene. L'ho fatto. Non mi ha rincorso nessuno, e sono tuttora senza padella.",
	},
	["race.skyborne.muse.w38.ground.004"] = {
		"«Subito dopo il mulino», dicono. Ormai chiedo quale mulino, e se per caso è bruciato quando il nonno era ragazzo.",
		"C'è vicino, c'è abbastanza vicino, e c'è «ma sì, sono due passi». Per i due passi conviene portarsi il pranzo.",
		"Girato l'angolo, mi ha detto il contadino. Due vesciche dopo avrei discusso volentieri con lui di che cosa sia un angolo.",
	},
	["race.skyborne.muse.w38.ground.005"] = {
		"Chi pianta i cartelli non si è mai perso in vita sua. Si capisce da dove non li mette.",
		"Quattro miglia, diceva il cartello. Quattro anche il successivo, e quello dopo. Almeno non si contraddicono.",
	},
	["race.skyborne.muse.w38.ground.006"] = {
		"Due contadini mi hanno mostrato il confine tra i loro campi. Ho guardato bene: orzo di qua, orzo di là. Uno dei due, per quel confine, zoppica.",
		"Hanno lo stesso pozzo, lo stesso fornaio e le stesse parolacce per i buoi. Non si rivolgono la parola per un fosso che i loro nonni hanno scavato insieme.",
	},
	["race.skyborne.muse.w38.ground.007"] = {
		"Una stretta di mano, quanto dura? Quella del mugnaio l'ho mollata troppo presto. Quella della moglie del mugnaio, decisamente troppo tardi.",
		"Ho scoperto che si può gridare per affetto. Per tutta una cena ho creduto di assistere alla fine di un matrimonio. Parlavano di rape.",
		"Ho pagato la mia birra e al tavolo è sceso il gelo. Pare che si paghi quella di un altro, e poi si aspetti, finché i conti tornano e nessuno sta più in piedi.",
	},
	["race.skyborne.muse.w38.ground.008"] = {
		"si gratta via il fango da un tacco con la punta dell'altro stivale, e riesce a peggiorarli tutti e due.",
		"si guarda gli stivali, che ormai hanno addosso terra di quattro colori, e non pare affatto {g:pentito|pentita}.",
		"batte i tacchi uno contro l'altro, e un bel pezzo di chissà quale strada si stacca a scaglie.",
	},
	["race.skyborne.muse.w38.ground.009"] = {
		"Per una settimana ho detto a tutti «sono una delizia», e volevo dire «è una delizia». Mai una correzione. Sorridevano e mi passavano il sale.",
		"Quella parola io la dicevo a modo mio, l'oste a modo suo, e avanti così, finché un terzo l'ha detta così male da metterci d'accordo.",
		"Puoi sapere una lingua parola per parola, e restare in silenzio davanti a uno a cui è morta la vacca.",
	},
	["race.skyborne.muse.w38.ground.010"] = {
		"Ho riso. Non avevo capito niente, ma ci aveva messo tanto impegno.",
		"Quella delle tre figlie del mugnaio? L'ho sentita in cinque villaggi. Sulla terza ridono tutti, e a me nessuno spiega perché.",
	},
	["race.skyborne.muse.w38.ground.011"] = {
		"Per educazione, una volta, ho mangiato una cosa con le zampe. Vorrei che mi venisse riconosciuto.",
		"Cavoli in salamoia: una schifezza la prima volta, la seconda e pure la terza. Alla quarta li ho ordinati io.",
		"Che cosa c'era nella salsiccia me l'hanno detto dopo il bis. Certe notizie vanno date prima.",
	},
	["race.skyborne.muse.w38.ground.012"] = {
		"Sì, lassù. No, non rotola giù nessuno. Sì, abbiamo le cucine.",
		"In ogni taverna le solite sei domande. Ormai ho un tariffario: una risposta, un bicchiere.",
		"Chiedetemi del pane, delle scarpe, di mio cugino che canta da cani. Di tutto, tranne come facciamo a stare su.",
	},
	["race.skyborne.muse.w38.ground.013"] = {
		"Due volte, prima di pranzo, mi hanno preso per un elfo della notte. Non correggo più nessuno: si scusano, e poi fanno una domanda peggiore.",
		"Mi ha rivolto quello che credeva un vero saluto kaldorei, con tanto di inchino e discorsetto. Era venuto così bene che ho ricambiato senza dire niente.",
	},
	["race.skyborne.muse.w38.ground.014"] = {
		"Una bambina mi ha fissato le orecchie per tutta la cena. Uscendo si è tirata le sue, per vedere se crescevano.",
		"Lasciateli guardare, i bambini. Almeno vengono vicino e non fanno finta di niente. I genitori mi studiano le scarpe.",
	},
	["race.skyborne.muse.w38.ground.015"] = {
		"Tante tombe, e così poche parole su ciascuna. Ho preso l'abitudine di leggere la fila intera. Ci vuole tempo, ma per chi passa mi sembra il minimo.",
		"Tra due tombe grandi ne ho vista una piccola, con sopra un carretto giocattolo. La vernice era fresca. Qualcuno ci torna, con un pennello.",
		"Seppelliscono i morti lungo la strada, dove può fermarsi chiunque. All'inizio mi pareva trascuratezza. Adesso sono tra quelli che si fermano.",
	},
	["race.skyborne.muse.w38.ground.016"] = {
		"Dicono «la guerra» e danno per scontato che io sappia quale. Taccio e mi guardo intorno: a lui mancano due dita, lei ha messo in tavola un piatto di troppo.",
		"Il traghettatore mi ha chiesto dov'ero durante la guerra. Lontano, ho detto. Ha remato per un po'. «Meno male», ha detto poi. «Almeno qualcuno.»",
	},
	["race.skyborne.muse.w38.ground.017"] = {
		"ripete una parola sottovoce, spostando ogni volta l'accento, e non si decide per nessuna versione.",
		"borbotta una frase breve, aggrotta la fronte sull'ultima parola e la ridice smussando gli spigoli.",
	},
	["race.skyborne.muse.w38.ground.018"] = {
		"si stacca dalla manica un seme pieno di uncini, lo esamina con rispetto e se lo mette in tasca.",
		"resta immobile mentre una bestiolina con moltissime zampe attraversa tutta la manica e prosegue per la sua strada.",
		"si dà uno schiaffo sul collo, manca il bersaglio, e segue il colpevole con una certa ammirazione.",
	},
	["race.skyborne.muse.w38.ground.019"] = {
		"comincia un inchino, a metà lo trasforma in un saluto con la mano, e finisce per tirarsi giù le pieghe dei vestiti.",
		"stringe l'aria come si stringe una mano: forte, poi meno forte, poi più o meno giusto.",
		"prova un inchino molto profondo, preso in prestito dalle usanze altrui, e ne riemerge a tappe.",
	},
	["race.skyborne.muse.w38.ground.020"] = {
		"Al mercato mi hanno dato spintoni, gridato nelle orecchie, pestato un piede, e nessuno sapeva di chi fossi parente. Ho aspettato lì finché hanno smontato i banchi.",
		"Dove ho imparato a camminare, per una commissione ci vuole mezza giornata: si chiede a tutti come va il ginocchio. Qui compro il filo e ho finito. Sarà un guadagno?",
		"Qui nessuno può dirmi che ho il caratteraccio di mio zio. Ero {g:curioso|curiosa} di vedere che effetto fa. Sono la persona di prima, solo un po' più silenziosa.",
	},
	["race.skyborne.muse.w38.ground.021"] = {
		"Quel letto aveva una conca con la forma di qualcun altro. Non siamo andati d'accordo.",
		"«Paglia appena cambiata», mi hanno detto. Cambiata con che cosa?",
		"Due monete d'argento per una coperta. Tre per una coperta senza precedenti.",
	},
	["race.skyborne.muse.w38.ground.022"] = {
		"si ferma con una mano sulla cintura, lo sguardo lontanissimo, e poi torna senza dire una parola.",
		"lascia a metà un gesto qualunque, come succede quando un odore riporta indietro una cucina intera.",
	},
	["race.skyborne.muse.w38.ground.023"] = {
		"È amicizia, se finora mi ha parlato solo del suo mal di schiena? Però mi tiene da parte il culetto del pane. Si è accorto che mi piace.",
		"«È dei nostri», ha detto di me agli altri. Il resto del discorso l'ho perso. Stavo ancora pensando a quelle tre parole.",
		"Da queste parti ho un amico. L'ho scoperto per caso, quando ho capito che gli stavo tenendo in serbo una storia da raccontare.",
	},
	["race.skyborne.muse.w38.ground.024"] = {
		"Ho spedito ai miei dei semi di senape, con una pagina di istruzioni. Prima che arrivino mi sarà venuto in mente tutto quello che ho dimenticato di scrivere.",
		"Che cosa si manda a chi è rimasto a casa? Ho scelto un nastro, un ditale e un mio brutto disegno di una mucca. Se hanno riso, lo saprò tra mesi.",
	},
	["race.skyborne.muse.w38.ground.025"] = {
		"trova nei vestiti un vecchio rammendo, fatto con un filo di un colore appena diverso, e lo liscia con cura.",
		"comincia a tirare un filo allentato, si interrompe, e lo rimbocca dove lo voleva chi ha cucito.",
		"si sistema i vestiti con calma, un pezzo per volta, come prima di far visita a qualcuno a cui si tiene.",
	},
	["race.skyborne.muse.w38.ground.026"] = {
		"Quando racconterò tutto a casa ci metterò i mercati, il pane, la locanda con le scale storte. Non dirò per quanto tempo ho smesso di scrivere.",
		"Mi lamento del chiasso, del fango, dei prezzi. Poi uno della valle accanto mi dà ragione, e mi ritrovo a difenderli tutti e tre. Questa a casa non la racconto.",
	},
	["race.skyborne.muse.w38.ground.027"] = {
		"fa un conto muovendo appena le labbra, arriva al totale e ci resta visibilmente male.",
		"si tasta una tasca, la trova più leggera del previsto, e ripassa gli ultimi affari con la fronte sempre più scura.",
	},
	["race.skyborne.muse.w38.high.001"] = {
		"Il vecchio scrivano che mi insegnò a copiare aveva una regola: i morti non si abbreviano. Nome intero, bella grafia, niente fretta.",
		"Una volta sbagliai a scrivere il nome di una persona morta. Lo scrivano mi fece rifare tutta la pagina, e restò seduto accanto a me fino all'ultima riga.",
		"Un errore su un vivo si corregge: basta chiedere a lui. Con i morti bisogna scrivere giusto la prima volta.",
	},
	["race.skyborne.muse.w38.high.002"] = {
		"Nel mio ordine c'è uno scaffale di appunti che nessuno riesce a decifrare. Lo spolveriamo, lo cataloghiamo e ne andiamo fierissimi.",
		"Ho visto tre studiosi litigare un pomeriggio intero su una parola a margine. Era una macchia. Allora si sono messi a litigare sulla macchia.",
	},
	["race.skyborne.muse.w38.high.003"] = {
		"Il mio ordine in una frase? Studiamo come sta insieme il mondo, e litighiamo sull'ortografia.",
		"Quello che facciamo è semplice. Immagina una biblioteca che dice la sua. No, aspetta, ricomincio.",
		"Leggiamo le linee di faglia. No, non a voce alta. E no, non ci sono le figure.",
	},
	["race.skyborne.muse.w38.high.004"] = {
		"All'esame dei magister mi hanno bocciato due volte. La seconda mi hanno detto che i miei errori erano migliorati.",
		"Mi chiesero che cosa fa una linea di faglia quando ne incontra un'altra. Risposi che chiede scusa. La commissione mise a verbale, senza un sorriso.",
		"Chi è arrivato primo all'esame se lo ricordano tutti. Anche chi è arrivato ultimo, purtroppo. Parlo per esperienza.",
	},
	["race.skyborne.muse.w38.high.005"] = {
		"allarga una mano, dal pollice al mignolo, ci misura il proprio avambraccio e poi lo rimisura, come si usa nell'High Order.",
		"segue con la punta del dito i punti di un orlo, muovendo le labbra; perde il conto quasi alla fine e riparte dal primo, senza protestare.",
	},
	["race.skyborne.muse.w38.high.006"] = {
		"L'Alleanza ha monumenti a guerre di cui noi non sapevamo nulla. Leggo i nomi piano, tutti. È il minimo, per chi arriva tardi.",
		"Seppellivano amici insieme da molto prima che noi firmassimo qualcosa. Cerco di ricordarmelo, prima di dire la mia.",
		"Siamo entrati per ultimi, e ci hanno già fatto posto. Vorrei che ce lo fossimo meritato, per quando qualcuno lo chiederà.",
	},
	["race.skyborne.muse.w38.high.007"] = {
		"Uno stendardo per il re, uno per la città, uno per il reggimento. Ma chi li lava?",
		"Ho provato a marciare al passo. Andava tutto bene, finché non ho contato anch'io e ho corretto il tamburino.",
		"Nell'Alleanza si fa il saluto a qualunque cosa stia ferma abbastanza a lungo. Per prudenza ho cominciato a rispondere.",
	},
	["race.skyborne.muse.w38.high.008"] = {
		"Un impiegato umano ha girato il mio modulo e ha battuto il dito sulla riga che avevo saltato. Non una parola, non un sorriso. L'avrei abbracciato.",
		"Mi dicono che a Stormwind ci siano scrivani che temperano tre penne prima di mettere una data. A gente così affiderei le chiavi di casa.",
	},
	["race.skyborne.muse.w38.high.009"] = {
		"traccia una parola sul palmo con la punta del dito, si ferma a metà e la cancella con un solo tratto pulito.",
		"sottolinea il nulla con grande cura, ci riflette, poi aggiunge una seconda riga per dargli importanza.",
	},
	["race.skyborne.muse.w38.high.010"] = {
		"Ho discusso due ore di un ponte con un Windshaper. Eravamo d'accordo su tutto. È questo che mi ha dato fastidio.",
		"I Windshaper dicono che noi, prima di aprire una porta, le chiediamo i documenti. E di chi sarebbe la porta, scusa?",
		"Chiedi a un Windshaper quanto manca e ti dà una sensazione. Noi ti diamo una cifra. In ritardo ci arrivi comunque.",
	},
	["race.skyborne.muse.w38.high.011"] = {
		"Qualcuno, una volta, scrisse un sette che sembrava un uno, e il mio ordine costruì sull'uno per generazioni. Ci penso ogni volta che una cosa mi pare ovvia.",
		"Una cifra sbagliata in bella grafia fa più strada di una giusta scarabocchiata. Ne abbiamo le prove. Interi scaffali di prove.",
		"L'errore lo trovò una ragazza che era lì solo per spazzare. La ringraziarono, e poi le chiesero a chi altro l'avesse detto.",
	},
	["race.skyborne.muse.w38.high.012"] = {
		"L'ordine misurò tutto quello che gli venne in mente, e andò storta l'unica cosa a cui nessuno aveva pensato. In una relazione, questa frase devo ancora trovarla.",
		"Certe nostre pagine antiche dicono soltanto: osservato, non compreso. Una volta le saltavo. Adesso sono quelle di cui mi fido.",
		"Abbiamo volumi interi sul silenzio degli spiriti del vento: date, luoghi, chi se ne accorse per primo. Alla voce cause, qualcuno lasciò la pagina bianca. Lo rispetto.",
	},
	["race.skyborne.muse.w38.high.013"] = {
		"comincia una frase, torna indietro per metterci una condizione, poi una condizione alla condizione, e alla fine lascia perdere tutto.",
		"mormora due versioni dello stesso rapporto, quella sincera e quella per la commissione, e aggrotta la fronte: si somigliano ben poco.",
	},
	["race.skyborne.muse.w38.home.001"] = {
		"Mia zia e mia nonna fanno lo stesso stufato, e ognuna chiama quello dell'altra un incidente. Io li lodo tutti e due. Ci tengo, alla pelle.",
		"Da prima che io nascessi, i miei parenti litigano su quando vanno messe le cipolle. Ho mangiato da entrambe le parti e non ho mai testimoniato.",
		"Sapevo a memoria la focaccia di mia nonna. Poi mia zia l'ha corretta, e un cugino ha corretto mia zia. Adesso conosco tre modi di bruciarla.",
	},
	["race.skyborne.muse.w38.home.002"] = {
		"Mio zio mi ha tenuto un posto in bottega per un bel pezzo dopo il mio no. Non ne ha mai parlato. Ho solo visto che un chiodo, alla parete, restava vuoto.",
		"Potevo imparare la falegnameria da mio zio. Ci penso quando un cassetto chiude bene: ecco una vita tranquilla, e scorre che è un piacere.",
	},
	["race.skyborne.muse.w38.home.003"] = {
		"Ho imparato a camminare negli stivali di un cugino, due misure in più. Il passo lungo mi è rimasto.",
		"Nella mia infanzia di nuovo non c'era niente. Ero {g:il quarto padrone|la quarta padrona} di ogni cosa, battute comprese.",
		"Se una manica mi copre tutta la mano, mi sento al sicuro. Colpa dei cugini che l'hanno portata prima.",
	},
	["race.skyborne.muse.w38.home.004"] = {
		"Il mio letto era quello accanto alle scale. Riconoscevo tutti da come salivano, e sapevo chi andava piano per non svegliarmi.",
		"Quel letto vicino alle scale era il peggiore della casa: chi rientrava tardi mi sfilava accanto alla testa. Ne ho avuti di migliori, e ci ho dormito peggio.",
	},
	["race.skyborne.muse.w38.home.005"] = {
		"Chi cucina non lava. È l'unica legge che abbia mai visto rispettare a tavola.",
		"I piatti li lavo io. Li lavo male, lo dico subito: così me lo chiedono una volta sola.",
		"Chi ha sporcato undici pentole per lessare due cipolle vada pure a cercarsi lo straccio.",
	},
	["race.skyborne.muse.w38.home.006"] = {
		"attacca con un pettegolezzo di famiglia, lo tronca con evidente fatica e pare molto {g:fiero|fiera} di tanta discrezione.",
		"si china come per confidare qualcosa, poi si raddrizza. Il segreto, a quanto pare, per adesso è salvo.",
	},
	["race.skyborne.muse.w38.home.007"] = {
		"L'uomo che aggiustava pentole prestava gli attrezzi a chiunque, una volta. Se tornavano puliti, anche la seconda. Ho conosciuto pochi giudici così giusti.",
		"Si restituisce più pulito di come si è avuto. Vale per i martelli, per i pettini e, quando ci riesco, per la fiducia.",
		"C'è un vicino a cui non ho mai reso la lesina. Ho rimandato tanto che ormai, insieme alla lesina, dovrei portargli una storia.",
	},
	["race.skyborne.muse.w38.home.008"] = {
		"Un cugino mi deve nove monete d'argento. Ne pagherei dieci per non sentire più il perché.",
		"Ho prestato denaro in famiglia, una volta. Me lo stanno rendendo in consigli, con gli interessi.",
	},
	["race.skyborne.muse.w38.home.009"] = {
		"Mia cugina era più brava di me in tutto, e per giunta gentile: neanche un torto a cui aggrapparmi. Eppure l'ho cercato, e a lungo.",
		"Di una cugina invidiavo la calligrafia, la pazienza e il mantello azzurro. Le ho confessato solo il mantello: delle tre, era l'unica cosa che potesse prestarmi.",
	},
	["race.skyborne.muse.w38.home.010"] = {
		"La prima moneta che ho avuto quaggiù portava una faccia così severa che l'ho girata, sperando in un umore migliore dall'altra parte.",
		"Il mio primo rame, quaggiù, se n'è andato in una pagnotta. Fissavo tanto la figurina che il fornaio mi ha chiesto se volessi pagare o sposarla.",
		"Dischetti di metallo con una figura sopra, e la gente di qui ci perde il sonno. Ho studiato la mia prima manciata per capirne il segreto. Erano soprattutto ditate.",
	},
	["race.skyborne.muse.w38.home.011"] = {
		"esamina una cucitura della propria manica, trova i punti un po' vagabondi e gira il braccio perché quel lato non si veda.",
		"dà uno strattone al rammendo sul gomito. Il rammendo tiene, e lo stupore è sincero.",
		"stacca coi denti un filo che pende dal polsino, poi sorveglia il resto della cucitura, che pare intenzionata a seguirlo.",
	},
	["race.skyborne.muse.w38.home.012"] = {
		"segna un ballo con due dita sull'avambraccio: tacco, punta, giro. Neanche un errore.",
		"batte col piede il tempo di un ballo che nessuno suona, e sull'ultima battuta ci mette quel ghirigoro che viene solo con l'esercizio.",
	},
	["race.skyborne.muse.w38.home.013"] = {
		"Ballo benissimo. Quaggiù non me l'ha chiesto nessuno, quindi mi tocca dirlo da me.",
		"Trovatemi un po' di musica e vi faccio vedere. È l'unica cosa di casa che non ha bisogno di spiegazioni.",
	},
	["race.skyborne.muse.w38.home.014"] = {
		"Il pane di quaggiù è morbido e in due giorni non sa più chi è. Quello di casa scheggia i gradini. Darei una settimana di paga per un cantuccio raffermo.",
		"Ho lodato tre fornai di qui per la crosta dura, e tutti e tre si sono scusati. Mi toccherà imparare ad ammirare il pane molle.",
		"Il pane lo mangiano anche qui. Che sollievo, scoprirlo. Potevo sbagliare tutte le altre usanze, ma a tavola avrei saputo dove mettere le mani.",
	},
	["race.skyborne.muse.w38.home.015"] = {
		"In famiglia la persona silenziosa ero io. Figurarsi il baccano.",
		"Non sto gridando. Eravamo in sette a tavola, e il sale si otteneva così.",
		"Se taccio io, niente paura. Se tace mia zia, conviene uscire.",
	},
	["race.skyborne.muse.w38.home.016"] = {
		"Una lettera per casa ci mette tanto che racconto guai già risolti. Quando si preoccupano, sto bene. Quando si rallegrano, si è rotto qualcos'altro.",
		"Ho scritto a casa che mangio come si deve. Quel giorno non era vero. Da allora mangio come si deve, perché sia vero quando lo leggeranno.",
		"Una risposta da casa, in ritardo di settimane: mia zia furiosa con un vicino. Avranno fatto pace ben prima che a me passasse la rabbia per lei.",
	},
	["race.skyborne.muse.w38.home.017"] = {
		"In famiglia ho un nomignolo. No, non lo dico. È un ortaggio.",
		"Il nome, qui, me lo accorciano tutti, e va bene. Ma di corsa vengo solo per quello che gridano a casa.",
	},
	["race.skyborne.muse.w38.home.018"] = {
		"ripassa sottovoce i nomi di una famiglia numerosa, si ferma su uno e fa una smorfia: un compleanno, già passato.",
		"si immobilizza, fa il conto dei giorni e borbotta gli auguri a qualcuno che non c'è, con un ritardo imperdonabile.",
	},
	["race.skyborne.muse.w38.home.019"] = {
		"C'è chi conserva un ritratto. Io ho l'odore dell'olio da lampada: mia nonna che accorcia lo stoppino, dice che è tardi e non mi manda a letto.",
		"Basta poco. Un velo d'olio da lampada sulle dita di qualcuno, e sono sul pavimento della cucina, con le gambe di tutti che mi passano accanto.",
		"Le mani di mia nonna sanno di olio da lampada. Una volta ne ho versato un po' sulle mie, e per tutto il giorno non le ho lavate.",
	},
	["race.skyborne.muse.w38.home.020"] = {
		"strofina una macchia sulla manica, e continua a lungo dopo che è sparita, dietro a un pensiero.",
		"scioglie con le dita i nodi dei capelli, con pazienza, quasi fossero domande e il segreto stesse nel non tirare.",
	},
	["race.skyborne.muse.w38.home.021"] = {
		"Ho promesso di scrivere. Lo promettono tutti, partendo. Ma l'inchiostro in borsa l'ha messo mia zia, per togliermi ogni scusa, e pesa più del dovuto.",
		"Sono in ritardo con una promessa: scrivere a casa. Non era un giuramento. Solo che, lontano da qui, qualcuno chiede ogni giorno se è arrivato niente.",
	},
	["race.skyborne.muse.w38.home.022"] = {
		"Mi hanno {g:viziato|viziata} da cima a fondo. È stato bellissimo, lo consiglio.",
		"Mia nonna mi teneva sempre da parte l'angolo croccante del pasticcio. Da allora, a tavola, non mi si sopporta.",
	},
	["race.skyborne.muse.w38.home.023"] = {
		"stringe le labbra, non basta, e ride di qualcosa che non si potrebbe spiegare a nessuno.",
		"trattiene una risata finché le spalle non {g:lo|la} tradiscono, poi si studia gli stivali, con grande gravità.",
		"sbuffa dal ridere e cerca subito intorno qualcuno a cui dare la colpa.",
	},
	["race.skyborne.muse.w38.home.024"] = {
		"Ci ho messo mezza infanzia a imparare a chiedere scusa senza spiegare. È dalle spiegazioni che la lite rientra in casa.",
		"Devo delle scuse a qualcuno. Le parole sono pronte da un pezzo. È attraversare la stanza che continuo a rimandare.",
		"Mia madre diceva che le scuse vanno fatte corte, così si riesce a guardare l'altro fino in fondo. Le mie vengono sempre un po' lunghe.",
	},
	["race.skyborne.muse.w38.home.025"] = {
		"Russate pure. A svegliarmi è il silenzio.",
		"Se parlo nel sonno, non rispondete. I miei cugini rispondevano, e così ho promesso di tutto.",
		"Si dormiva in quattro per letto. Datemi un materasso intero e mi metto in un angolo, per educazione.",
	},
	["race.skyborne.muse.w38.home.026"] = {
		"Una volta ho avuto in cura una delle cose antiche: un piccolo fermaglio consumato. L'ho passato quando me l'hanno chiesto. Il pollice l'ha cercato per settimane.",
		"Nel consegnare la cosa antica che avevo in cura, ne ho detto anche i difetti: il cardine che si blocca, la crepa che è solo un graffio. Pareva un addio.",
		"Quel cimelio non è mai stato mio. L'ho tenuto all'asciutto e l'ho passato. Hanno lodato la cura. Nessuno ha detto quanto ci ho messo ad aprire la mano.",
	},
	["race.skyborne.muse.w38.home.027"] = {
		"Siamo un popolo piccolo. Litighi con una persona e prima di cena hai litigato con una prozia, due cugini e quella che vende il filo.",
		"Siamo così pochi che nessuno è un estraneo. Una volta mi consolava. Ma vuol dire anche che ogni sciocco che ho offeso sa dove abita mia nonna.",
		"Ho fatto i conti: a Zephras non c'è nessuno che io possa insultare senza dover poi chiedere scusa a un suo parente.",
	},
	["race.skyborne.muse.w38.wind.001"] = {
		"Il mio vicino, ai riti, sentiva sempre qualcosa. Sempre. Di solito, che noialtri dovevamo sederci più in là.",
		"Chi finge di aver sentito una risposta si riconosce: la riferisce parola per parola, e guarda caso gli dà ragione.",
		"Ho detto che non avevo sentito niente, e tutto il cerchio mi ha guardato come se avessi rovesciato il latte. Dopo, in disparte, due mi hanno confessato: neanche loro.",
	},
	["race.skyborne.muse.w38.wind.002"] = {
		"La pazienza è un mestiere come gli altri. Per un pezzo la fai male, ti duole la schiena, e il giorno che diventi capace non se ne accorge nessuno.",
		"Mi hanno insegnato ad ascoltare senza promettermi niente in cambio. Ho brontolato tutte le volte. Forse è la cosa più utile che abbia mai ricevuto.",
		"Certi Windshaper aspettano come altri fanno la maglia: mani tranquille, e intanto qualcosa si allunga. Le mie stanno ancora imparando.",
	},
	["race.skyborne.muse.w38.wind.003"] = {
		"Ce l'ho con gli spiriti del vento. Ecco, l'ho pensato. I miei anziani parlano di dolore e di prove. Io sono in collera, come con un amico che se n'è andato senza una parola.",
		"Hanno portato in salvo la nostra gente dalla rovina di ogni cosa, e poi, un giorno, più niente. Chi è che ti salva e dopo ti toglie la parola?",
		"Né un addio né un perché. Agli spiriti il silenzio, credo, potrei perdonarlo. Non perdono quanto fosse normale quel giorno, finché non ce ne siamo accorti.",
	},
	["race.skyborne.muse.w38.wind.004"] = {
		"Un vecchio orco mi ha detto che il suo popolo, una volta, perse gli spiriti per colpa propria, e poi li ritrovò. Ho chiesto quanto ci volle. Mi ha versato da bere.",
		"Gli orchi sanno cosa vuol dire chiamare e non ricevere risposta. Nessuno di loro mi ha detto di avere fede. Si sono stretti e mi hanno fatto posto accanto al fuoco.",
		"Continuo a chiedere agli orchi come siano tornati i loro spiriti. I racconti non combaciano mai. La faccia che fanno arrivati a quel punto, invece, sì.",
	},
	["race.skyborne.muse.w38.wind.005"] = {
		"Una volta un tauren ci ha messo tanto a rispondermi che ho finito il pane. Era una bella risposta. I miei anziani l'avrebbero adottato.",
		"A un Windshaper e a un tauren bastano due giorni per decidere quando partire. A tutti e due, poi, è sembrata una scelta un po' affrettata.",
	},
	["race.skyborne.muse.w38.wind.006"] = {
		"I troll parlano ai loro morti come attraverso una porta: a voce un po' alta, sicuri che di là si senta. Ne ho ascoltato uno a lungo. Provavo invidia, e me ne vergognavo.",
		"Ho raccontato a un troll che i nostri spiriti non rispondono più. Mi ha chiesto, con molto garbo, che cosa gli avessimo fatto. Da allora ripasso l'elenco.",
	},
	["race.skyborne.muse.w38.wind.007"] = {
		"Siamo entrati tardi nell'Orda, lo so. Tenetemi un posto accanto al fuoco e raccontatemi le battute che mi mancano.",
		"Nell'Orda si dice quel che si pensa. Nel mio ordine, prima, ci vogliono una teiera e due silenzi.",
		"Un orco mi ha dato della testa dura e mi ha passato il pane. Mi sa che adesso siamo amici.",
	},
	["race.skyborne.muse.w38.wind.008"] = {
		"I miei cugini dell'High Order scrivono tutto. Basta non chiedergli dove l'hanno messo.",
		"Ho uno zio nell'High Order. Da quando ho imparato a parlare, discutiamo dello stesso steccato.",
	},
	["race.skyborne.muse.w38.wind.009"] = {
		"Conoscevo un tale che giurava di vedere tutto, con la skysight. La trave bassa, però, non l'ha mai vista.",
		"Quando uno grida ai quattro angoli che ha la skysight, io mi tengo stretta la borsa.",
		"Nel mio ordine, i veggenti di cui mi fido dicono quasi sempre forse. Se uno ti dà una data precisa, cambia strada.",
	},
	["race.skyborne.muse.w38.wind.010"] = {
		"Posso dirti una cosa? Io gli spiriti del vento non li ho mai sentiti. Nemmeno prima che tacessero.",
		"Ho assistito a tutti i riti a cui mi hanno chiamato, e non potrei giurarti che ci fosse qualcuno.",
		"Ai miei anziani non dirlo, per piacere. Certi giorni gli spiriti li ascolto solo per buona educazione.",
	},
	["race.skyborne.muse.w38.wind.011"] = {
		"attacca sottovoce le prime parole di un rito dei Windshaper, si perde al terzo verso e ricomincia dal primo, senza la minima fretta.",
		"tace e tende l'orecchio, poi riprende tranquillamente, da persona che ha una lunga pratica nel non sentire niente.",
		"tiene i palmi aperti come insegnano i suoi anziani, aspetta, guarda storto il sinistro e ci riprova con tutta la buona volontà.",
	},
	["race.skyborne.muse.w38.wind.012"] = {
		"prova a mezza voce un'imprecazione orchesca, la trova povera di ghiaia e la ripete, stavolta di pancia.",
		"ripassa qualche parola di orchesco: prima quelle educate, poi quelle che gli orchi {g:gli|le} hanno insegnato ridendo un po' troppo.",
	},
	["race.skyborne.muse.w38.wind.013"] = {
		"mormora il ringraziamento agli spiriti del vento, parola per parola, anche se da anni nulla dice che arrivi a destinazione.",
		"rivolge piano qualche frase in darnassiano agli spiriti che un tempo portarono in salvo la sua gente, e dopo non sembra più triste del solito.",
	},
	["race.skyborne.subzone_enter.w38.ground.001"] = {
		"{subzone}. Per i posti degli altri mia nonna aveva una regola: non toccare niente, loda una cosa sola, e lodala sul serio.",
		"Si entra piano, con le mani bene in vista. Con gli estranei funziona. Magari funziona anche con {subzone}.",
		"{subzone}. Prima di dare fastidio a qualcuno, posso almeno provare a essere un buon ospite.",
	},
	["race.skyborne.subzone_enter.w38.ground.002"] = {
		"{subzone}. Chi li battezza, questi posti, e che giornata aveva avuto? Di solito si indovina.",
		"Ho chiesto a due persone come si pronuncia {subzone}. Mi hanno dato tre risposte.",
		"Quaggiù metà dei nomi sono lamentele e l'altra metà vanterie. {subzone}: devo decidere in quale mucchio metterlo.",
	},
	["race.skyborne.subzone_enter.w38.ground.003"] = {
		"Ah, {subzone} è questo. Me l'ero immaginato tutto diverso, e alla mia versione ero {g:affezionato|affezionata}.",
		"{subzone}? Allora l'ho detto storto a tutti quelli a cui ho chiesto. Ecco spiegato il giro lungo.",
	},
	["race.skyborne.subzone_enter.w38.ground.004"] = {
		"{subzone}. Fate come se non ci fossi, do solo un'occhiata.",
		"C'è nessuno? No? Allora pazienza se sono {g:entrato|entrata} dalla parte sbagliata.",
	},
	["race.skyborne.subzone_enter.w38.ground.005"] = {
		"L'odore è la prima cosa che imparo di un posto, e la prima che smetto di sentire. Una bella annusata a {subzone}, quindi, finché dura.",
		"{subzone}. Tra un minuto il naso ci avrà fatto l'abitudine. Meglio stare attenti adesso.",
	},
	["race.skyborne.subzone_enter.w38.ground.006"] = {
		"{subzone}. Quasi nessuno di quelli con cui sono {g:cresciuto|cresciuta} metterà mai piede qui. Guardo un po' più a lungo, anche per loro.",
		"Chi è nato dalle parti di {subzone} magari ha passato la vita senza sapere che esistevamo. Mi sarebbe piaciuto fare le presentazioni.",
		"{subzone}. Un nome in più per mio zio, che vuole sempre sapere i nomi e mai le storie.",
	},
	["race.skyborne.subzone_enter.w38.ground.007"] = {
		"{subzone}. Qual è il davanti? Mi seccherebbe arrivare dal retro.",
		"Fatemi indovinare: {subzone} dà il meglio in un'altra stagione. Me lo dicono dappertutto.",
		"Avevo giurato di trovarlo senza aiuto. Ringrazio le quattro persone che mi hanno indicato la strada.",
	},
	["race.skyborne.subzone_enter.w38.ground.008"] = {
		"rallenta davanti a {subzone}, si dà una sistemata ai vestiti ed entra come un ospite arrivato un po' in anticipo.",
		"arriva a {subzone} tenendosi di lato, mai nel mezzo, guardando tutto e non toccando niente.",
	},
	["race.skyborne.subzone_enter.w38.ground.009"] = {
		"pronuncia sottovoce il nome di {subzone} in due modi diversi, ed entra senza aver scelto.",
		"guarda {subzone} due volte: una per sé, e una per qualche cugina lontana che vorrà sapere tutto.",
	},
	["race.skyborne.subzone_enter.w38.ground.010"] = {
		"{subzone}. Scommetto che c'è chi vuole bene a questo posto, o lo maledice ogni giorno. Starei a sentire volentieri l'uno e l'altro.",
		"Piano, adesso. Vorrei ascoltare {subzone} prima di farmi sentire.",
	},
	["race.skyborne.subzone_enter.w38.ground.011"] = {
		"{subzone}. Bene. Cominciavo a pensare di averlo inventato io.",
		"Eccoci qua. Ma è sempre stato di queste dimensioni?",
		"{subzone}, e mi presento a mani vuote. Mia madre sprofonderebbe dalla vergogna.",
	},
	["race.skyborne.subzone_enter.w38.high.001"] = {
		"{subzone}. Sulle mappe dell'ordine qui c'è un vuoto. Un vuoto garbato, con una cornice sottile.",
		"Su {subzone} il mio ordine non ha nemmeno una pagina. Meglio guardare bene: un giorno la fonte potrei essere io.",
	},
	["race.skyborne.subzone_enter.w38.high.002"] = {
		"pronuncia piano il nome, {subzone}, poi lo compita sottovoce, per amore di qualche futuro copista.",
		"rallenta entrando in {subzone} e si guarda attorno come un testimone a cui chiederanno i particolari.",
	},
	["race.skyborne.subzone_enter.w38.wind.001"] = {
		"{subzone}. Prima ascolto e poi guardo, come si usa tra i Windshaper. La gente, va detto, crede che io abbia smarrito la strada.",
		"Prima le orecchie, poi gli occhi, mi ripetevano gli anziani. Allora, {subzone}: sentiamo che suono hai.",
	},
	["race.skyborne.subzone_enter.w38.wind.002"] = {
		"La Grand Skyseer, su {subzone}, troverebbe parole profonde. A me viene soltanto: ma guarda un po'.",
		"E così questo posto è {subzone}. Nessuna visione mi ha fatto da guida: ho seguito i piedi, come tutti.",
	},
	["race.skyborne.muse.w39.city.001"] = {
		"Al vento parlo sempre, per cortesia. Mi dico che certe risposte ci mettono più di altre.",
		"Dalle mie parti si impara presto da che parte pende l'aria. Io lo faccio a mente, mentre la gente mi parla.",
	},
	["race.skyborne.subzone_enter.w39.city.001"] = {
		"{subzone}. Io l'avrei disegnato dall'alto, tralasciando tutto quello che conta.",
		"Sulla mappa {subzone} è una parola e un puntino. Mi hanno insegnato a diffidare dei puntini: da vicino crescono sempre.",
	},
]==])

NS:RegisterContextTexts("race:skyborne", "itIT", "base_social", [==[
	["race.skyborne.farewell.sky1.001"] = {
		"Che i venti ti guidino.",
		"Buona strada. E se il vento gira, gira con lui.",
	},
	["race.skyborne.greet.sky1.001"] = {
		"I venti siano con te.",
		"Saluti di burrasca. Da dove vengo io si dice così.",
	},
	["race.skyborne.farewell.w38.talk.001"] = {
		"Va' e sta' bene. Ti penserò nei momenti più strani, e sempre con affetto.",
		"Addio, per ora. Lascia qui qualcosa a metà, così ti toccherà tornare.",
	},
	["race.skyborne.farewell.w38.talk.002"] = {
		"Su, va'. Questa parte mi riesce male, quindi fa' in fretta.",
		"Alla prossima. Io avrò un mantello migliore e tu una storia più lunga.",
	},
	["race.skyborne.greet.w38.talk.001"] = {
		"Buongiorno a te. Siediti, resta in piedi, lamentati: fa' come ti viene.",
		"Salve. Hai la faccia di chi ha una storia migliore della mia.",
		"Ti do il benvenuto, ovunque siamo.",
	},
	["race.skyborne.greet.w38.talk.002"] = {
		"Salve. Ho un nome difficile: dillo come ti riesce, e io mi giro.",
		"Un saluto a te. Me ne hanno insegnato uno più lungo, ma quaggiù se ne vanno tutti prima della fine.",
		"Buongiorno a te, e a chi ti tiene in caldo la cena.",
	},
	["race.skyborne.jest.w38.talk.001"] = {
		"A un sarto ho chiesto qualcosa senza tempo. Mi ha promesso un mantello senza data di consegna.",
		"Mio cugino è talmente educato che bussa anche per uscire. Certi giorni aspetta la risposta.",
	},
	["race.skyborne.jest.w38.talk.002"] = {
		"Con i soldi ho un talento: nessuno me ne ha mai trovati addosso.",
		"Due cuochi hanno assaggiato il mio pane. Uno ha chiesto la ricetta, l'altro un testimone.",
	},
	["race.skyborne.pray.w38.talk.001"] = {
		"A voi che avete smesso di parlare: non chiedo risposta. Sappiate soltanto che qualcuno vi parla.",
		"Venti, se non potete parlare, restate e basta. Per un po' parleremo noi.",
		"A nessuno in particolare: abbi cura di chi non riesco a raggiungere. A chi posso, penso io.",
	},
	["race.skyborne.thanks.w38.talk.001"] = {
		"Grazie. A me resterà in mente più a lungo che a te.",
		"È stata una gentilezza. Non lo dico alla leggera, e non lo dirò forte.",
		"Hai il mio grazie, tutto intero. Non ne ho tenuto da parte neanche un po'.",
	},
	["race.skyborne.thanks.w38.talk.002"] = {
		"Grazie. Tengo il conto dei favori, e mi hai appena rovinato la pagina più in ordine.",
		"Mille grazie. Mia nonna, per una cosa così, ti farebbe una torta. Con il mio grazie rischi meno.",
	},
	["race.skyborne.thanks.w38.talk.003"] = {
		"Grazie. Quaggiù è la parola che ho consumato di più, e non me ne lamento.",
		"Ti ringrazio. Su queste strade ho trovato più gentilezza di quanta me ne avessero annunciata.",
	},
	["race.skyborne.toast.w38.talk.001"] = {
		"A chi ci ha tenuto il posto, e a chi troverà il suo tenuto da noi!",
		"Alle cene cattive in buona compagnia! E che nessuno si ricordi la cena!",
	},
]==])

NS:RegisterContextTexts("race:skyborne", "itIT", "base_world", [==[
	["race.skyborne.quest_complete.sky1.001"] = {
		"Fatto. A casa gli anziani l'avrebbero prima messo ai voti.",
		"Ecco, finito. Di' pure che {g:è stato l'elfo|è stata l'elfa} che indica il cielo quando si parla di casa.",
	},
	["race.skyborne.journey.w38.care.001"] = {
		"Dell'aria mi fido a occhi chiusi. È sulla fibbia che avrei qualche domanda.",
		"L'altezza, bene. La velocità, bene. Stare in groppa a qualcuno che nessuno mi ha presentato: questo mi mette a disagio.",
		"Sotto casa mia c'era un salto più lungo di questo. Però nessuno ci aveva mai legato sopra una sedia.",
	},
	["race.skyborne.journey.w38.care.002"] = {
		"Non ci conosciamo. La voce che chiede scusa a ogni curva sarà la mia.",
		"Tu sai la strada, io so stare in silenzio. Andremo d'accordo.",
	},
	["race.skyborne.journey.w38.care.003"] = {
		"Per un po' non c'è niente da tradurre. Avevo scordato quanto mi stanca tutto il resto.",
		"In aria le spalle mi si abbassano da sole. Solo quando la terra si allontana mi accorgo che le tenevo alte.",
		"Quassù è un po' come in una cucina di cui conosco ogni cassetto, anche al buio.",
	},
	["race.skyborne.journey.w38.care.004"] = {
		"sta a suo agio nell'aria che corre, e intanto stringe la sella con tutte e due le mani.",
		"guarda giù con vero piacere, poi guarda la staffa con vera diffidenza.",
	},
	["race.skyborne.journey.w38.care.005"] = {
		"{g:Nato|Nata} in cielo, e lo stomaco mi è rimasto qualche curva indietro. Che resti tra me e la bestia.",
		"Che uno di noi soffra il volo non si deve sapere. Finché non passa, farò finta di meditare.",
		"Mi aspettavo tutto, tranne le curve. A mio zio gira la testa sulle scale a pioli: gli devo delle scuse.",
	},
	["race.skyborne.journey.w38.care.006"] = {
		"Qui l'aria si paga. Ho pagato, eh. Lo dico e basta.",
		"Bel volo, bestia mia. Qualunque cosa chiedano per te, spero che te ne tocchi un po'.",
	},
	["race.skyborne.journey.w38.care.007"] = {
		"scende con leggerezza, poi uno stivale resta preso nella staffa e tocca ragionarci con pazienza.",
		"porge il palmo alla bestia, senza sapere se si usi, e lo ritira con tutte le dita.",
		"si liscia con le mani i capelli scompigliati, prima di affrontare chi magari sta guardando.",
	},
	["race.skyborne.journey.w38.care.008"] = {
		"Il volo lo capivo. Adesso vengono le facce, e quella breve attesa mentre decidono che cosa sono.",
		"È l'atterraggio la parte solitaria. In sella bastava reggersi. Qui mi tocca essere qualcuno, e non so mai chi si aspettano.",
	},
	["race.skyborne.journey.w38.high.001"] = {
		"Nessun modulo, nessun testimone, nessuna firma. Mi hanno messo in sella e via. Nell'High Order ci vorrebbe una settimana per autorizzarlo.",
		"La sella scricchiola, la bestia sa la strada, e nessuno mi ha detto qual è il margine d'errore.",
	},
	["race.skyborne.journey.w38.high.002"] = {
		"smonta, verifica che tutto quel che è partito sia anche arrivato, e solo allora lascia andare la sella.",
		"comunica alla bestia, con una certa gravità, che il volo verrà messo agli atti come soddisfacente.",
	},
	["race.skyborne.journey.w38.wind.001"] = {
		"Il mio ordine porta il nome del vento, e io sono qui che mi tengo con tutte e due le ginocchia.",
		"Un Windshaper, quassù, dovrebbe avere un'aria serena. Sospetto che il trucco sia soprattutto tenere la bocca chiusa.",
	},
	["race.skyborne.journey.w38.wind.002"] = {
		"Ho ascoltato per tutto il viaggio, come facciamo noi Windshaper. C'era solo il respiro della bestia, e mi ha fatto più compagnia del previsto.",
		"A terra. Una parte di me crede ancora che lassù, con meno rumore, gli spiriti possano parlare a un Windshaper. Niente. E le gambe chiedono un momento.",
	},
	["race.skyborne.quest_complete.w38.high.001"] = {
		"Fatto. C'è un modulo da firmare? Di solito c'è un modulo da firmare.",
		"Finito, e con i passaggi nell'ordine giusto. Questo vorrei che fosse messo agli atti.",
		"Sistemato. Se l'Alleanza lo vuole in tre copie, l'inchiostro lo porti l'Alleanza.",
	},
	["race.skyborne.quest_complete.w38.high.002"] = {
		"Nell'High Order non esiste una procedura per cose del genere. Ho fatto quel che mi sembrava giusto, un passo dopo l'altro, e il conto torna.",
		"I miei istruttori chiederebbero quale metodo ho seguito. Quello in cui si comincia, e poi si va avanti finché non è fatta.",
		"Continuavo a rimpiangere la pagina che spiega come si fa. Poi ho avuto troppo da fare per rimpiangerla, e la cosa si è fatta.",
	},
	["race.skyborne.quest_complete.w38.high.003"] = {
		"riflette su dove andrebbe archiviato il lavoro finito, e opta per due posti, con un rimando dall'uno all'altro.",
		"spunta una voce su un elenco invisibile e aspetta un momento, come si aspetta che asciughi l'inchiostro.",
	},
	["race.skyborne.quest_complete.w38.home.001"] = {
		"Un pezzo l'ho fatto due volte. La prima sarebbe passata, ed era proprio quello il guaio.",
		"Il primo tentativo bastava a chiunque, tranne che a me. Ecco dov'è finito il tempo.",
		"Nessuno saprà che la parte di mezzo l'ho rifatta da capo. Però lo so io, e sono una gran malalingua.",
	},
	["race.skyborne.quest_complete.w38.home.002"] = {
		"Qui non sanno niente della mia famiglia, né della mia strada, né se facevo i capricci. Sanno che l'avevo detto e che l'ho fatto. È un principio.",
		"Chi viene da fuori non ha parenti che garantiscano. Ha solo la parola mantenuta. Costa un po' di sudore, e niente di mio comprerebbe altrettanto.",
	},
	["race.skyborne.quest_complete.w38.home.003"] = {
		"Fatto, e per gente che, restando a casa, non avrei mai conosciuto.",
		"Finito. I miei cugini, che mi hanno {g:visto|vista} scappare dalle faccende, non ci crederebbero.",
		"Sistemato. Quaggiù non sono parente di nessuno: mi giudicheranno dal lavoro.",
	},
	["race.skyborne.quest_complete.w38.home.004"] = {
		"Quando si lavora per i parenti non si finisce mai: al massimo si viene dispensati. Questo lavoro invece aveva una fine. Potrei farci l'abitudine.",
		"In famiglia nessuno dice che un lavoro è finito. Dicono: già che ci sei. Questo è finito e basta, e io aspettavo il resto.",
	},
	["race.skyborne.quest_complete.w38.home.005"] = {
		"Se c'è una paga, è già spesa: un terzo in stivali, un terzo in cena, un terzo al cugino a cui devo dei soldi. E non ho messo via niente.",
		"Metà per il necessario, metà da parte, metà per una sciocchezza. I conti di casa, chissà perché, non me li hanno mai affidati.",
		"Qualunque sia la paga, l'ho già divisa a mente in quattro modi, e vincono sempre gli stivali.",
	},
	["race.skyborne.quest_complete.w38.home.006"] = {
		"Sentirmi utile mi fa bene. Non lo dico in giro, pare una frase ricamata su un cuscino. Però è vero.",
		"Finché è durato il lavoro, sapevo a che cosa mi servivano le mani. Vorrei ricordarmelo un po' più a lungo.",
		"C'era qualcosa da fare, e io ero una persona capace di farlo. Esistono felicità più grandi. Non ne ho sentito granché la mancanza.",
	},
	["race.skyborne.quest_complete.w38.home.007"] = {
		"Ecco. Le cose a metà non le so lasciare: la colazione, le discussioni, questa.",
		"Finito. Un lavoro lasciato a mezzo mi segue dappertutto e mi fissa.",
	},
	["race.skyborne.quest_complete.w38.home.008"] = {
		"Una sciocchezza, davvero. Contraddicetemi pure.",
		"Ma no, chiunque ci sarebbe riuscito. Magari non così bene, ecco.",
		"Niente complimenti, per carità. Al massimo uno, di buon gusto.",
	},
	["race.skyborne.quest_complete.w38.home.009"] = {
		"si scioglie pian piano, dal collo alle mani, e pare accorgersi soltanto adesso di quanto era {g:teso|tesa}.",
		"rilassa la mascella, sgranchisce dieci dita indolenzite e, per una volta, non ha fretta.",
		"chiude gli occhi un momento, come quando si posa un gran peso.",
	},
	["race.skyborne.quest_complete.w38.home.010"] = {
		"Finito. Presto, qualcuno guardi, prima che si disfi.",
		"Fatto. Sono a disposizione, ma non spargete la voce.",
	},
	["race.skyborne.quest_complete.w38.home.011"] = {
		"Il lavoro è finito e i miei piedi avrebbero una parola da dirmi. L'ho imparata da uno zio, e non si può ripetere.",
		"La testa è fiera di me. I piedi chiedono di restarne fuori.",
		"Cercasi sedia, catino, e nessuno che domandi com'è andata finché non li ho avuti tutti e due.",
	},
	["race.skyborne.quest_complete.w38.home.012"] = {
		"Nessuna canzone parlerà di questo lavoro. Meglio così. Le canzoni sbagliano i particolari, e io ai particolari ci ho badato.",
		"Quello che tiene su una casa non lo racconta nessuno: chi ha riempito le lampade, chi ha chiuso bene la porta. Questo lavoro sta lì in mezzo, e mi sta bene.",
		"Al prossimo pasto se ne saranno scordati tutti. Andava fatto, però, ed è stato fatto con cura. Mi basterebbe che si dicesse così di una vita intera.",
	},
	["race.skyborne.quest_complete.w38.home.013"] = {
		"si liscia le maniche, raddrizza il colletto e aspetta una lode o, in mancanza, la cena.",
		"si spolvera i palmi, li controlla e li spolvera una seconda volta, per fare bella figura.",
	},
	["race.skyborne.quest_complete.w38.home.014"] = {
		"Questa la metto nella lettera a casa, un po' più grande di com'era. Se scrivessi solo che lavoro e mi stanco, starebbero in pensiero.",
		"Vorrei che mia zia avesse visto. Avrebbe trovato l'unico angolo fatto in fretta, e poi l'avrebbe raccontato a tutta la strada.",
		"A chi lo racconto? Mi stavo già girando per dirlo a qualcuno che è lontanissimo da qui.",
	},
	["race.skyborne.quest_complete.w38.home.015"] = {
		"dice qualcosa di breve e soddisfatto nella lingua dell'infanzia, poi controlla se a qualcuno serve la traduzione.",
		"mormora sul lavoro finito una parola di casa, bassa e affettuosa, di quelle che tradotte perdono il sale.",
	},
	["race.skyborne.quest_complete.w38.home.016"] = {
		"Piano all'inizio e svelti alla fine: è la regola di mio zio per le mensole. Pare che valga anche per il resto.",
		"Comincio male, brontolo a metà e finisco bene. Chi vuole guardare, arrivi tardi.",
	},
	["race.skyborne.quest_complete.w38.home.017"] = {
		"Fatto, come promesso. Il mio nome scrivetelo pure come viene.",
		"Finito. Se serve qualcun altro, di solito sono nei paraggi, a perdermi apposta.",
		"Ecco. Quaggiù c'è una porta in più a cui bussare senza dire da dove vengo.",
	},
	["race.skyborne.quest_complete.w38.home.018"] = {
		"È fatto. La mia parola l'ho data qui, e qui voglio che valga qualcosa.",
		"Finito. Chi mi avrebbe {g:sgridato|sgridata} per un lavoro fatto male è lontano. L'ho fatto bene lo stesso.",
	},
	["race.skyborne.quest_complete.w38.home.019"] = {
		"sembra un ospite che ha lavato un piatto in casa d'altri e spera di averlo rimesso sullo scaffale giusto.",
		"raddrizza la schiena, un po' meno {g:forestiero|forestiera} di prima.",
		"si concede un sorriso piccolo, di quelli destinati a chi non è qui a vederlo.",
	},
	["race.skyborne.quest_complete.w38.home.020"] = {
		"Fatto, e senza farmelo ripetere. La mia reputazione non si riprenderà più.",
		"Finito! E non è servito nemmeno corrompermi con un dolce.",
		"Tutto a posto. Si sappia che ho brontolato soltanto dentro di me.",
	},
	["race.skyborne.quest_complete.w38.wind.001"] = {
		"Fatto a naso, come mi hanno insegnato. I miei cugini dell'High Order avrebbero voluto uno schema, e poi uno schema migliore.",
		"Niente progetti, niente appunti, niente misure, eppure è finito. Pagherei perché lo venisse a sapere un certo cugino dell'High Order.",
		"Ho tirato a indovinare due volte e ho chiesto una volta sola. Tra i Windshaper che conosco, questo si chiama metodo.",
	},
	["race.skyborne.quest_complete.w38.wind.002"] = {
		"Finito! Tra gli orchi, a questo punto, qualcuno sbatte il boccale e canta male. Io sono in voce.",
		"Va sul conto dell'Orda. E Windshaper si può scrivere come viene, tanto fanno tutti così.",
		"Un lavoro in più per gli ultimi arrivati. Vedrete che il resto dell'Orda lo raggiungiamo.",
	},
	["race.skyborne.quest_complete.w38.wind.003"] = {
		"Nessuno spirito mi ha detto se fosse la cosa giusta. Una volta credevo che sarebbe successo. L'ho fatta con cura, e la cura dovrà bastare.",
		"I miei anziani aspettavano un segno, prima di dire che una cosa era conclusa. Adesso segni non ne arrivano, e allora lo dico io: è conclusa.",
	},
	["race.skyborne.quest_progress.w38.care.001"] = {
		"Una parte è fatta. Il resto mi guarda come una pila di piatti da lavare.",
		"Un pezzo è sistemato. Festeggerei, ma mi conosco: farei tardi con tutto il resto.",
		"Per ora un pezzo. Di solito comincio dal più facile e la chiamo strategia.",
	},
	["race.skyborne.quest_progress.w38.care.002"] = {
		"Una parte è fatta, e fatta bene. Il resto merita altrettanto.",
		"Ho dato la parola a degli estranei: va mantenuta tutta. Vediamo il resto.",
	},
	["race.skyborne.quest_progress.w38.care.003"] = {
		"Tutto fatto. Ora devo tornare da chi me l'ha chiesto, per strade battezzate da gente che non ci ha mai camminato.",
		"C'è tutto. Torno a spiegarlo con il mio accento migliore, due volte.",
		"Finito. Il lavoro mi riesce. È il resoconto che mi sfianca, con gli estranei che aspettano mentre cerco la parola.",
	},
	["race.skyborne.quest_progress.w38.care.004"] = {
		"ripassa tutto il lavoro sottovoce, non trova niente che manchi e si insospettisce un po'.",
		"si rassetta i vestiti prima di tornare: un lavoro finito deve anche presentarsi bene.",
		"si concede un sorrisetto tutto suo, poi lo mette via per la strada del ritorno.",
	},
	["race.skyborne.reputation_change.w38.ground.001"] = {
		"Qualcuno ha speso una buona parola per me. Vorrei sapere quale, per continuare a meritarmela.",
		"Mi vogliono un po' più bene di prima. Ne vado più {g:fiero|fiera} di quanto sia decente.",
		"Hanno fatto il mio nome, e nessuno ha storto il naso. Si comincia così.",
	},
	["race.skyborne.rest_enter.w38.ground.001"] = {
		"In posti così sembrano sapere tutti dove mettersi. Scelgo la persona meno seccata e faccio come lei.",
		"Una regola che mi è costata cara: informarsi su che cosa si paga prima di sedercisi sopra.",
		"Per un po' posso smettere di stare in guardia. O stare in guardia da {g:seduto|seduta}, che è già qualcosa.",
	},
	["race.skyborne.rest_enter.w38.ground.002"] = {
		"Io mi fermo. Se è vietato, ditemelo quando mi sarò già {g:seduto|seduta}.",
		"C'è un posto dove non bisogna sedersi? C'è sempre, e lo trovo sempre io.",
	},
	["race.skyborne.rest_enter.w38.ground.003"] = {
		"allenta la cintura di un buco, e sembra che se ne vadano anche parecchie miglia.",
		"smette di camminare come chi è atteso altrove. Ci vuole qualche passo perché la fretta svanisca.",
	},
]==])

NS:RegisterContextTexts("race:skyborne", "itIT", "base_spells", [==[
	["race.skyborne.attack.w38.blade.001"] = {
		"Con permesso!",
		"Perdona la fretta!",
		"Attenzione, prego!",
	},
	["race.skyborne.attack.w38.blade.002"] = {
		"Tocca a te. Sbrigati!",
		"Quello era l'esercizio. Ora la lezione!",
		"Troppo lento? Prova questo!",
	},
	["race.skyborne.attack.w38.blade.003"] = {
		"Gomito stretto. Meglio.",
		"Colpo, passo, fiato. E non fermarti a guardare com'è venuto.",
	},
	["race.skyborne.attack.w38.blade.004"] = {
		"tiene il conto in darnassiano, un numero per ogni mossa.",
		"si muove, e ha già cambiato piede.",
		"soffia tra i denti per lo sforzo.",
	},
	["race.skyborne.attack.w38.blade.005"] = {
		"Posso continuare quanto voglio!",
		"Dove ho imparato questa, ne insegnavano parecchie altre!",
	},
	["race.skyborne.buff.w38.care.001"] = {
		"Fibbia, cinghia, nodo, tasca. La tasca con la sicurezza non c'entra: è che mi piace saperla chiusa.",
		"Controllo tutto due volte, tranne la cosa che poi si slaccia. Vorrei sapere con che criterio.",
		"Tutto a posto. L'ho detto anche quella volta che sono {g:partito|partita} con la cintura al rovescio.",
	},
	["race.skyborne.buff.w38.care.002"] = {
		"resta un momento con le mani ferme, finché ogni piega della stoffa non trova il suo posto.",
		"tira ogni nodo, lascia per ultimo quello del colletto, e solo allora abbassa le mani.",
	},
	["race.skyborne.buff.w38.care.003"] = {
		"Un cordaio che conoscevo provava i nodi a occhi chiusi: gli occhi, diceva, si accontentano di poco. Chiudo i miei.",
		"Quando ho paura mi preparo con calma, quando non ne ho faccio in fretta. Stavolta con calma.",
		"C'è una quiete, nel prepararsi, a cui mi sono {g:affezionato|affezionata}. Non è ancora andato storto niente.",
	},
	["race.skyborne.buff.w38.care.004"] = {
		"Eccomi. Se sembro in ansia, è solo la faccia che si mette in posizione.",
		"Dovrebbe bastare. Le strade, quaggiù, si mangiano i lacci: i miei hanno il nodo doppio.",
	},
	["race.skyborne.buff.w38.care.005"] = {
		"È solo la mia, di benedizione, {target}. Piccola, ma data di cuore.",
		"Che ti reggano i nodi, la pazienza e chi ti sta accanto.",
		"Altri ti direbbero di andare piano, {target}. Io ti dico di tornare.",
	},
	["race.skyborne.buff.w38.care.006"] = {
		"Niente grazie, ma su con la schiena: così cade meglio.",
		"Ti sembrerà di aver guadagnato un palmo d'altezza, {target}. Non è vero. Alle porte, però, bada lo stesso.",
	},
	["race.skyborne.heal.w38.care.001"] = {
		"Come paziente sono una frana: chiedo quanto ci vuole, e a metà mi alzo.",
		"Agli altri raccomando sempre il riposo, e con che tono. Io, intanto, sto già pensando a dove andare.",
		"Una metà di me guarisce. L'altra vuole sapere perché ci mette tanto.",
	},
	["race.skyborne.heal.w38.care.002"] = {
		"Mia zia curava tutto con l'aceto caldo e il suo parere. Dell'aceto si poteva fare a meno.",
		"A questo punto mia zia arriverebbe con aceto, cipolle e l'elenco completo dei miei errori.",
	},
	["race.skyborne.heal.w38.care.003"] = {
		"preme il palmo sul punto che duole e aspetta, come si aspetta accanto a un bambino che non vuol dire che cos'ha.",
		"piega le dita una per una, adagio, e si sofferma su quella che ha tardato a rispondere.",
		"tace finché il dolore non si decide, con lo sguardo fermo su niente.",
	},
	["race.skyborne.heal.w38.care.004"] = {
		"Quaggiù nessuno sa quali storie raccontarmi mentre fa male. Me le racconto da me, saltando quelle tristi.",
		"A casa qualcuno mi terrebbe per il gomito parlando del prezzo della farina. Era metà della cura, e non l'avevo capito.",
	},
	["race.skyborne.heal.w38.care.005"] = {
		"Se proprio deve restare il segno, che sia bello. E in un posto da mostrare senza togliersi gli stivali.",
		"Primo pensiero: me la caverò? Secondo, un po' troppo a ridosso: si vedrà?",
		"Dovesse venirne fuori una cicatrice, sulla forma vorrei dire la mia.",
	},
	["race.skyborne.heal.w38.care.006"] = {
		"Quaggiù la buttano giù senza una smorfia. A me la smorfia scappa sempre.",
		"Prima amara, poi dolce, poi una terza cosa di cui preferisco non parlare.",
	},
	["race.skyborne.heal.w38.care.007"] = {
		"beve tutto d'un fiato e solo dopo annusa la boccetta: l'ordine sbagliato.",
		"tiene la boccetta capovolta finché l'ultima goccia non si arrende, per una questione di principio.",
		"manda giù, strizza gli occhi e rimette il tappo alla boccetta vuota, per pura buona educazione.",
	},
	["race.skyborne.heal.w38.care.008"] = {
		"Chi sta ore davanti a una pentola a fare pozioni non sa mai a chi toccherà l'ultima goccia. Strano mestiere. Gentile, credo.",
		"Raccogliere, seccare, mescolare per ore, e in due sorsi è sparita. Cerco almeno di fare attenzione al secondo.",
	},
	["race.skyborne.heal.w38.care.009"] = {
		"Non troppo stretta, non troppo lenta. So solo questo, e il nodo mi preoccupa già.",
		"Ho imparato sui gomiti e sulle ginocchia dei cugini. Si lamentavano meno di me.",
	},
	["race.skyborne.heal.w38.care.010"] = {
		"Un giro sopra, uno sotto. Mi hanno insegnato a cominciare lontano dalla ferita e ad arrivarci piano, come si porta una cattiva notizia.",
		"Il lato pulito all'interno. Le mani più lente della paura. Il resto è solo stoffa.",
		"Al primo giro di benda arriva sempre il momento in cui bisogna guardare davvero. E allora guardo.",
	},
	["race.skyborne.heal.w38.care.011"] = {
		"Prima il caldo, poi l'indolenzimento, poi la stanchezza che tenevo fuori dalla porta. Va bene. Entrino pure, senza spingere.",
		"Passa da fuori verso dentro. La parte più fonda molla per ultima, come un pugno che ci si è dimenticati di aprire.",
	},
	["race.skyborne.heal.w38.care.012"] = {
		"Non ti agitare, {target}. Il coraggio lo tiri fuori quando ho finito.",
		"Non dirmi che non è niente. Si vede da qui, e senza nemmeno sforzarsi.",
		"Guarda me, {target}, non lì. Ecco. E brontola pure quanto vuoi: mi tranquillizza.",
	},
	["race.skyborne.heal.w38.care.013"] = {
		"Il conto sarà salatissimo. Non lo manderò mai, ma ci tengo che tu sappia la cifra.",
		"Questa me la devi, {target}. Mi dicono che quaggiù si paga da bere.",
	},
	["race.skyborne.heal.w38.care.014"] = {
		"Io continuo a parlare, {target}. Non serve che mi ascolti: basta che resti dove senti la mia voce.",
		"Te la stai cavando bene. Lo dico a tutti, ma stavolta lo penso.",
		"Appoggiati a me, se serve. Reggo più di quanto sembri, e non ti mollo.",
	},
	["race.skyborne.heal.w38.care.015"] = {
		"Queste mani hanno imparato sui cugini sbucciati, tra acqua sporca e strilli. L'essenziale se lo ricordano: piano, e mai fermarsi a metà.",
		"I miei guai si zittiscono, quando mi occupo del dolore di un altro. Virtù non può essere: è troppo un sollievo.",
		"Non ho mai saputo guardare una ferita senza guardare anche il viso. Mi rallenta, e ho smesso di dispiacermene.",
	},
	["race.skyborne.heal.w38.care.016"] = {
		"parla per tutto il tempo a voce bassa, soprattutto di un tetto che perde, così che il dolore abbia altro da ascoltare.",
		"si scalda le mani l'una con l'altra prima di tenderle, e con lo sguardo chiede il permesso.",
	},
	["race.skyborne.heal.w38.care.017"] = {
		"Quaggiù nessuno mi chiede dove ho imparato. Meglio: la risposta onesta comprende un cugino, una scala a pioli e parecchi tentativi.",
		"Si lasciano curare da me senza sapere chi sono i miei, chi mi ha insegnato, né che scrittura ho. Lo trovo un gran coraggio.",
	},
	["race.skyborne.heal.w38.care.018"] = {
		"Fa' due passi, {target}, che mi godo il lavoro.",
		"Se fa ancora male, dimmelo. Se prude, dillo a qualcun altro.",
		"Tu lo faresti per me. Non rispondere subito: ci tengo a crederlo.",
	},
	["race.skyborne.rezother.w38.care.001"] = {
		"Con calma. Vieni da lontano. Nessuno pretende che parli.",
		"Eccoti. Resta giù finché ti serve: ci sono qui io.",
		"Questa è la mia mano. Prendila, e non avere fretta.",
	},
	["race.skyborne.rezother.w38.care.002"] = {
		"Le mani sono rimaste ferme finché non ha funzionato. Adesso guardale.",
		"Prima si muovono le dita, poi arriva il broncio. Vedere qualcuno di malumore non mi ha mai fatto tanto piacere.",
		"Temevo di sbagliare una parola. Forse l'ho pure sbagliata. È bastato lo stesso.",
	},
	["race.skyborne.travel.w38.ground.001"] = {
		"La pietra mi porta in una locanda, non dai miei. Ai miei l'ho dovuto spiegare due volte.",
		"Tutta quella strada a piedi, e un sassolino la cancella. I miei piedi vorrebbero dirgliene quattro.",
		"Tra poco, da dietro un bancone, mi diranno «ancora tu». E scopro che non vedo l'ora.",
	},
]==])

NS:RegisterContextTexts("race:skyborne", "itIT", "base_life", [==[
	["race.skyborne.levelup.w38.blade.001"] = {
		"Quello che sbagliavo sempre mi è appena venuto giusto, mentre pensavo al pranzo.",
		"I piedi ormai fanno da soli, senza consultarmi. Quelle ore noiose, allora, da qualche parte sono finite.",
	},
	["race.skyborne.levelup.w38.blade.002"] = {
		"Più forza di prima! Ho un cugino che non ci crederà nemmeno se giuro.",
		"I vestiti mi cadono in un altro modo. Anche l'opinione che ho di me.",
	},
]==])

NS:RegisterContextTexts("race:skyborne", "itIT", "base_context", [==[
	["race.skyborne.npc_meet.w38.high.001"] = {
		"Posso vedere la registrazione? La fiducia è totale. È che una colonna ben tenuta mi mette di buon umore.",
		"Firmo qui, qui e anche qui? Volentieri. Nell'High Order ti adorerebbero.",
		"Ho elencato tutto due volte, per grandezza e per data. Usa pure l'elenco che preferisci.",
	},
	["race.skyborne.npc_meet.w38.high.002"] = {
		"{other} racconta alla rinfusa: il punto, poi i motivi, poi un nome che mi serviva all'inizio. Metto in fila io mentre ascolto. Vizio da High Order.",
		"Metà di queste cose io le avrei messe in nota. Probabilmente la metà che conta.",
		"Nell'High Order, per una conversazione così ci sarebbe voluto un presidente. Qui si parla e basta. Che i furbi siamo noi, comincio a dubitarne.",
	},
	["race.skyborne.npc_meet.w38.high.003"] = {
		"Una volta un magister mi corresse davanti a un'aula piena, e per un anno non feci più domande. Quell'anno persi parecchio. Stavolta chiedo.",
		"Ci hanno insegnato a dire: sto riesaminando la questione. La frase difficile è: non me lo ricordo, fammi vedere. Adesso ci provo.",
	},
	["race.skyborne.npc_meet.w38.talk.001"] = {
		"Il mio nome, nelle locande, si pronuncia in otto modi, e il mio non c'è. Rispondo a tutti e otto: si mangia lo stesso.",
		"Dico il nome una volta, ben chiaro, e aspetto. Gli osti ne scrivono sempre uno più corto. A quello corto, ormai, mi sono {g:affezionato|affezionata}.",
		"Se mi chiedono come si scrive, qui si fredda la cena a qualcuno.",
	},
	["race.skyborne.npc_meet.w38.talk.002"] = {
		"Un letto d'angolo, se c'è. Mi piace avere il muro da due parti e nessuno a cui chiedere scusa.",
		"La camera più lontana da chi canta. Finché non ho dormito sono di pessima compagnia.",
	},
	["race.skyborne.npc_meet.w38.talk.003"] = {
		"Queste monete le so contare. È che non le sento andare via: potrebbero essere bottoni.",
		"Nove monete d'argento per una cintura sono tante? Ho deciso: qualunque sia la cifra, farò una faccia un po' offesa.",
		"Quanto debba costare una pagnotta lo sanno tutti tranne me. Di solito guardo la faccia degli altri clienti e pago di conseguenza.",
	},
	["race.skyborne.npc_meet.w38.talk.004"] = {
		"prende in mano la cosa meno cara, la loda con calore e la rimette giù esattamente com'era.",
		"comincia dal prezzo più piccolo e sale, con crescente rispetto.",
	},
	["race.skyborne.npc_meet.w38.talk.005"] = {
		"Do solo un'occhiata. Ti avverto: è la cosa che mi riesce peggio.",
		"Prima che io compri qualcosa per pura educazione: cosa vendi che mi serva davvero?",
		"Una mia cugina esce da una bottega con una frase sola. Io non ci riesco: abbi pietà.",
	},
	["race.skyborne.npc_meet.w38.talk.006"] = {
		"Il miglior maestro che ho avuto quaggiù è salito su una cassa per sgridarmi. Prego, sgrida pure.",
		"Imparo meglio da chi non si commuove per la strada che ho fatto. Comincia da dove vado peggio.",
	},
	["race.skyborne.npc_meet.w38.talk.007"] = {
		"Con me va' piano. Imparo bene una cosa, e poi quella dopo.",
		"Se dico di sì troppo in fretta, fammelo ripetere. A volte è solo educazione.",
		"Fermami subito. Un errore imparato bene, poi, non me lo toglie più nessuno.",
	},
	["race.skyborne.npc_meet.w38.talk.008"] = {
		"Le mie mani hanno abitudini di cui non vado {g:fiero|fiera}. Chi sa insegnare le vede prima che io abbia detto una parola.",
		"Qualcuno ha insegnato a chi insegna, e qualcun altro a quello prima. Vorrei meritarmi il posto in fondo a una fila così lunga.",
		"Farsi correggere da chi non si conosce costa. Anche correggere costa. Pagheremo tutti e due.",
	},
	["race.skyborne.npc_meet.w38.talk.009"] = {
		"Dimmi anche la parte che vorresti tacere. Di solito è quella utile.",
		"Ti ascolto. Parti dall'inizio, o da dove fa più male.",
		"Eccomi. Dillo chiaro: per i sottintesi non ho talento.",
	},
	["race.skyborne.npc_meet.w38.talk.010"] = {
		"A chi viene da fuori si raccontano guai che al vicino si nasconderebbero. Cerco di meritarmelo, e i nomi non li ripeto mai.",
		"Dove sono {g:cresciuto|cresciuta}, i guai di ciascuno si sapevano prima di colazione. Qui qualcuno deve fidarsi abbastanza da dirmeli.",
		"Adesso fra me e {other} c'è una faccenda. Quaggiù, a quanto pare, le conoscenze cominciano così.",
	},
	["race.skyborne.npc_meet.w38.talk.011"] = {
		"Una volta ho tenuto in cura una cosa di tutti, e l'ho resa il giorno promesso. Qui pago qualcuno perché faccia lo stesso con le mie calze.",
		"Un cassetto chiuso a chiave con dentro roba mia. Per convincermi che esiste, chiedo di vederlo fin troppo spesso.",
		"Cosa merita una cassaforte? Nel mio caso, qualche lettera mai spedita e una camicia buona.",
	},
	["race.skyborne.npc_meet.w38.talk.012"] = {
		"firma con grande cura, aggiunge uno svolazzo sotto il nome e soffia piano sull'inchiostro.",
		"mette le monete in pile uguali, raddrizza le pile, e solo allora le spinge dall'altra parte.",
	},
	["race.skyborne.npc_meet.w38.talk.013"] = {
		"Chi noleggia le cavalcature ha sempre la stessa battuta sul posto da cui vengo, e io rido ogni volta. Costa meno della corsa.",
		"Pagare per staccarsi da terra! I miei vicini si farebbero raccontare la storia due volte, e il prezzo tre.",
		"Prima guardo la bestia, poi le fibbie, poi {other}. Viste le fibbie, divento più cordiale.",
	},
	["race.skyborne.npc_meet.w38.talk.014"] = {
		"Faccio silenzio e mi siedo dove mi dici. Qual è la bestia più tranquilla che hai?",
		"Prima lascia che la bestia mi annusi la mano. Vorrei lo stesso riguardo, se qualcuno dovesse sedermisi addosso.",
	},
	["race.skyborne.npc_meet.w38.talk.015"] = {
		"Mani bene in vista, un saluto chiaro. Con le guardie è come con le porte: mai spingere all'improvviso.",
		"Qualcuno ha detto a questa guardia cosa pensare degli stranieri. Vorrei essere io a complicarle un po' le idee.",
		"Meglio uno sguardo franco che il sorriso di chi mi sta contando le tasche.",
	},
	["race.skyborne.npc_meet.w38.talk.016"] = {
		"si ferma alla distanza che non costringe la guardia a fare un passo, e da lì saluta con garbo.",
		"si lascia squadrare dagli stivali alle orecchie, senza mettere fretta alla guardia.",
	},
	["race.skyborne.npc_meet.w38.wind.001"] = {
		"Qui si insegna con le parole. I miei anziani direbbero che è avere fretta.",
		"Chi mi ha insegnato ad ascoltare passava quasi tutta la lezione in silenzio. Può darsi che {other} abbia un altro metodo.",
		"Spero che a un certo punto si possano fare domande, e che qualcuno risponda. Nelle lezioni del mio ordine, ultimamente, questa parte manca.",
	},
	["race.skyborne.npc_meet.w38.wind.002"] = {
		"Fa' con comodo. Mi hanno cresciuto i Windshaper: in pazienza batto le scale.",
		"C'è del pane? Il mio ordine sa ascoltare per giorni interi, ma al pane qualcuno deve pur pensare.",
		"Se mi cerca un mio zio dell'High Order, non ci sono. E lo steccato resta dov'è.",
	},
	["race.skyborne.npc_meet.w38.wind.003"] = {
		"ascolta {other} fino all'ultima parola e anche un po' oltre, per quell'abitudine dei Windshaper di accertarsi che nessuno volesse aggiungere altro.",
		"ascolta prima la voce e solo dopo le parole, come i suoi anziani {g:gli|le} hanno insegnato a fare con le voci che parole non ne avevano.",
	},
	["race.skyborne.other_action.w38.talk.001"] = {
		"Insieme, allora. Le battute dovrai dirmele due volte: rido alla seconda.",
		"Volentieri. C'è chi guida, o prima si litiga? A me va bene in tutti e due i modi.",
		"Con piacere. Tengo il passo di chiunque e non fischietto mai.",
	},
	["race.skyborne.other_action.w38.talk.002"] = {
		"ricambia la cortesia per intero, nella versione lunga, senza saltarne neanche un pezzo.",
		"risponde portando due dita al colletto, e dopo tiene la schiena un po' più dritta.",
	},
	["race.skyborne.other_action.w38.talk.003"] = {
		"D'accordo. A chi perde tocca raccontarla, con il diritto di abbellirla.",
		"E va bene. Cortesia prima e cortesia dopo. Nel mezzo non prometto niente.",
		"Un duello? E dire che queste maniche mi stavano finalmente a posto.",
	},
	["race.skyborne.other_action.w38.talk.004"] = {
		"dispone in fila quel che ha da offrire, gira ogni cosa dal lato migliore e aspetta.",
		"guarda prima le mani di chi ha davanti, poi la merce, e si concede mezzo passo indietro, con educazione.",
	},
	["race.skyborne.other_action.w38.talk.005"] = {
		"Ho detto di sì prima di aver capito bene la domanda. Il sì vale lo stesso.",
		"Sì è una parola corta in tutte le lingue che parlo. Il lavoro è sempre più lungo.",
		"Una promessa a chi conosco appena. Mi vergognerei di mantenerla peggio di una fatta a un amico.",
	},
	["race.skyborne.other_action.w38.talk.006"] = {
		"si ripete le istruzioni a mezza voce, ne salta una e deve tornare a prenderla.",
		"ripassa parola per parola quel che c'è da fare, come si controlla un nodo.",
	},
	["race.skyborne.other_action.w38.talk.007"] = {
		"Tu, naturalmente. Se l'avessi chiesto ad altri ci sarei {g:rimasto|rimasta} male.",
		"Bene. Avevo da parte un errore che non hai mai visto.",
	},
]==])

NS:RegisterContextTexts("race:skyborne", "itIT", "base_dialogues", [==[
	["race.skyborne.npcd_flightmaster_bye.w38.top.001"] = {
		"Cinghie strette? Allora via. E durante il tragitto guardati tutto per bene: adesso, se ti va, è anche casa tua.",
		"Su, si parte. All'arrivo di' due parole alla bestia nella tua lingua. Mi piacerebbe sapere che cosa fa.",
	},
	["race.skyborne.npcd_flightmaster_open.w38.top.001"] = {
		"Ho sentito che siete abituati alle navi che volano. Questa mangia di più, ha un caratteraccio, e il parapetto non è compreso.",
		"Oh, finalmente qualcuno che non mi chiede se si va tanto in alto.",
	},
	["race.skyborne.npcd_flightmaster_route.w38.top.001"] = {
		"Quanto basta per indolenzirsi. Mi chiedono tutti dell'altezza, e della sella mai. Il guaio è la sella.",
		"Fa un giro suo, che non è il più corto. Non correggere la bestia, nemmeno se ne sai di più. Soprattutto se ne sai di più.",
	},
	["race.skyborne.npcd_guard_bye.w38.top.001"] = {
		"Va' pure. E se la gente ti guarda a bocca aperta, tu fa' lo stesso. Si stancano prima loro.",
		"Va' con prudenza. Se lassù c'è chi ti aspetta, vorrei che ti rivedesse {g:intero|intera}.",
	},
	["race.skyborne.npcd_guard_danger.w38.top.001"] = {
		"Certe bestie, là fuori, sembrano mezze addormentate. Non lo sono. Forse nessuno te l'ha detto, e allora te lo dico io: passa al largo.",
		"Se uno sconosciuto tutto sorrisi si offre di accompagnarti perché sei {g:nuovo|nuova} del posto, digli che una guida ce l'hai già. Di' che sono io, e indicami.",
	},
	["race.skyborne.npcd_guard_directions.w38.top.001"] = {
		"Da queste parti chiedi una via e ti raccontano del forno che ci è bruciato. Lasciali finire: la strada arriva in fondo al discorso.",
		"Chiedi prima ai bambini. Sanno tutte le scorciatoie, sono contenti di servire a qualcosa, e nessuno gli ha raccontato sciocchezze sulla tua gente.",
		"Mi dicono che dalle vostre parti ci si orienta col vento. Noi abbiamo i cartelli, e un idiota che li gira. Se due su tre vanno d'accordo, fidati.",
	},
	["race.skyborne.npcd_guard_open.w38.top.001"] = {
		"Sei {g:uno di quegli elfi nuovi|una di quelle elfe nuove}. Su di voi ci hanno mandato una pagina intera, e diceva quasi solo di non fissarvi. Allora, che ti serve?",
		"Chi è lontano da casa crede che per parlare con una guardia ci voglia un motivo. Non ci vuole. Dimmi.",
		"Niente saluti militari, per favore. Qualcuno vi ha detto che ci fanno piacere. Macché: poi ci tocca rispondere.",
	},
	["race.skyborne.npcd_innkeeper_bye.w38.top.001"] = {
		"Occhio alla strada. Se qualcuno ti fa troppe domande, chiedigli delle ginocchia. Dopo i quarant'anni funziona con tutti.",
		"Buon viaggio. Al prossimo giro saprò dirti buongiorno nella tua lingua. In cucina c'è chi ha un cugino che sostiene di conoscerla.",
		"Va', allora. Hai lasciato il tavolo più pulito di come l'hai trovato. Di' pure ai tuoi che qui certe cose si notano.",
	},
	["race.skyborne.npcd_innkeeper_news.w38.top.001"] = {
		"Un ambulante mi ha giurato che nella vostra lingua manca la parola per il fango. Per me è una sciocchezza. C'è in ballo mezzo boccale, quindi non dirmelo subito.",
		"I carrettieri dicono che alla tua gente si sono aperte molte porte, e qualcuna si è chiusa. Si parla di più di quelle chiuse. Va sempre così.",
		"Per strada non si parla che della vostra isola. Uno la racconta tutta di vetro, il seguente grande come un campo di fieno. Io verso da bere e ascolto.",
	},
	["race.skyborne.npcd_innkeeper_open.w38.top.001"] = {
		"Ultimamente ne sono passati alcuni, dei tuoi. Tranquilli, educati, e tutti a chiedere cosa c'è nello stufato. Patate, te lo dico subito.",
		"{g:Uno degli elfi nuovi|Una delle elfe nuove}! Bene. In cucina abbiamo scommesso: le cipolle le mangiate, sì o no? Pensaci con calma.",
	},
	["race.skyborne.npcd_innkeeper_open.w38.top.002"] = {
		"Entra pure. Non devi spiegarmi da dove vieni: metà dei miei ospiti arriva da posti di cui preferisce non parlare.",
		"Siete arrivati da poco, lo so. Qui l'usanza è semplice: tu ti accomodi, io chiedo cosa ti serve, e nessuno ti fissa. A quest'ultima cosa ci penso io.",
	},
	["race.skyborne.npcd_innkeeper_rest.w38.top.001"] = {
		"Uno dei tuoi mi ha chiesto se il pavimento, di sopra, si muove mai. No. Scricchiola e basta. Dormi senza pensieri.",
		"Prendi la camera in fondo. La coperta l'ha fatta mia nonna: è brutta, ed è la più calda che ho. Quando casa è lontana ci vuole quella calda.",
	},
	["race.skyborne.npcd_innkeeper_sit.w38.top.001"] = {
		"Siediti dove vuoi. Dico sul serio, non c'è un ordine. I clienti fissi fanno finta di sì, ma non c'è.",
		"Quella è la sedia buona. Appena ti sistemi, gli altri attaccheranno con le domande. Rispondi solo a quelle che ti piacciono.",
	},
	["race.skyborne.npcd_innkeeper_thanks.w38.top.001"] = {
		"Non c'è di che. Però lo dici con tanta cura che mi viene voglia di andare a spolverare qualcosa.",
		"Prego. E lo intendo alla lettera: prego, entra, ogni volta che passi di qua.",
	},
	["race.skyborne.npcd_merchant_bye.w38.top.001"] = {
		"Affare fatto. Se ti dà problemi riportalo qui, non da quello che ride del tuo accento.",
		"Stammi bene. La borsa spingila bene in fondo, prima di finire tra la folla. Lo dico a tutti; a te lo dico due volte.",
		"Buona strada. Una mia vicina colleziona parole forestiere: la prossima volta portane una. Va bene anche piccola.",
	},
	["race.skyborne.npcd_merchant_news.w38.top.001"] = {
		"I collezionisti cercano qualunque cosa venga dalla vostra isola, maniglie comprese. Se uno sconosciuto ti offre oro per un bottone, chiedigli perché.",
		"Da quando siete arrivati gli affari vanno in modo strano. Tutti vogliono vendervi qualcosa, e pochi hanno pensato a chiedervi cosa vi serve. Ecco, io lo chiedo.",
	},
	["race.skyborne.npcd_merchant_open.w38.top.001"] = {
		"Prendi pure in mano la roba. I tuoi chiedono sempre il permesso, e io sempre a ripetere che è merce: sta fuori apposta.",
		"A chi è appena arrivato non lo spiega nessuno, quindi lo faccio io. Quello che ha un prezzo è in vendita. Quello che non ce l'ha è il mio pranzo.",
	},
	["race.skyborne.npcd_merchant_open.w38.top.002"] = {
		"Una cosa, prima di cominciare. Tu paghi quello che pagano i miei vicini. C'è chi ai tuoi chiede il doppio, ma non sono io.",
		"Dalle tue parti si usano le monete, o si divide tutto? Fa lo stesso. Il resto lo conto piano, e se qualcosa non torna mi fermi.",
	},
	["race.skyborne.npcd_merchant_thanks.w38.top.001"] = {
		"Grazie a te. Racconterò ai vicini che ho servito {g:un elfo venuto|un'elfa venuta} dal cielo, e prima di cena la storia parlerà di un gigante.",
		"Il grazie è mio. Un cliente nuovo, una volta, capita a tutti. A me farebbe piacere rivederti.",
	},
	["race.skyborne.npcd_merchant_wares.w38.top.001"] = {
		"Calzini. Non sarà roba da signori, ma chi dei tuoi si mette in strada torna sempre per i calzini. Poi vediamo il resto.",
		"È tutta roba fatta a pochi giorni di cammino da qui, e da nessuno di famoso. Però serve. Rivoltala, guarda com'è fatta: non mi offendo.",
	},
	["race.skyborne.npcd_trainer_open.w38.top.001"] = {
		"Se a casa ti hanno insegnato in un altro modo, tieni quello che funziona. Io discuterò solo con il resto.",
		"Di voi, a lezione, ne ho visti pochi. Facciamo così: tu mi dici quando non mi spiego, e io ti dico quando annuisci solo per educazione.",
	},
]==])

NS:RegisterContextTexts("race:skyborne", "itIT", "base_memory", [==[
	["mem.ret.skyborne.w38.001"] = {
		"Sono {g:tornato|tornata} a {zone}. È strano poterlo dire di un posto dove non sono {g:nato|nata}, e mi accorgo che mi piace dirlo.",
		"La prima volta, a {zone}, badavo soprattutto a me. Adesso posso guardare il posto.",
		"{zone}. Qualche nome ormai lo so. Me li ripeto strada facendo, con un pizzico di vanità.",
	},
]==])

NS:RegisterContextTexts("race:skyborne", "itIT", "base_relations", [==[
	["race.skyborne.relation_npc.w38.talk.001"] = {
		"Questa faccia la conosco. Le facce le ho imparate prima delle lettere, e mi riescono ancora meglio.",
		"{other}. Il nome mi è venuto prima del saluto. È una piccola vittoria, e me la tengo.",
		"Con {other} ho già scambiato due parole. È curioso quanto si scaldi un buongiorno, a usarlo più di una volta.",
	},
	["race.skyborne.relation_player.w38.talk.001"] = {
		"{other}. Mi sorprendo a tenere da parte le cose da raccontare: una battuta brutta, un pranzo peggiore, il prezzo della corda.",
		"Dove sono {g:cresciuto|cresciuta}, gli amici erano quelli della porta accanto. Con {other} è diverso: stavolta ho scelto io.",
		"È da sciocchi rallegrarsi tanto per {other}? Forse sì. Lo farò in silenzio.",
	},
	["race.skyborne.relation_player.w38.talk.002"] = {
		"{other} sa quali delle mie storie sono vere. È parecchio, da lasciare in custodia a qualcuno.",
		"Con {other} chiudo a chiave ben poco. Ci ho messo un po' ad accorgermi che avevo smesso.",
	},
	["race.skyborne.relation_player.w38.talk.003"] = {
		"{other}. Certe gentilezze non si restituiscono: si portano con cura. So bene da che parte del conto mi trovo.",
		"Ho un debito con {other}, e non me l'ha mai fatto notare. Così pesa di più, ed è più bello averlo.",
		"Un debito come il mio con {other}, gli altri come lo saldano? Con un dono, una canzone, due parole? Dovevo informarmi prima.",
	},
	["race.skyborne.relation_player.w38.talk.004"] = {
		"{other}. La risposta perfetta mi è venuta con giorni di ritardo. La conservo in ottimo stato.",
		"Avevo deciso di passarci sopra. Poi rispunta {other}, e mi torna in mente ogni parola, nell'ordine giusto.",
	},
	["race.skyborne.relation_player.w38.talk.005"] = {
		"{other}. È il momento delle mie maniere migliori. Hanno fermato cose peggiori.",
		"Con {other} parlo a frasi intere e le finisco tutte. Si lasciano meno spiragli.",
		"A {other} non potrei rimproverare niente di preciso. È proprio questo che mi dà da pensare.",
	},
	["race.skyborne.relation_player.w38.talk.006"] = {
		"{other}. Le ginocchia lo sanno già. Il resto di me cerca di darsi un contegno.",
		"Il coraggio davanti a {other} l'ho provato tante volte, sempre dove non c'era nessuno.",
	},
	["race.skyborne.relation_player.w38.talk.007"] = {
		"C'è chi dice amico dopo una cena sola. Con {other} ci ho messo di più, e non ho mai dovuto rimangiarmelo.",
		"{other}. Fra noi, ormai, un silenzio è soltanto un silenzio.",
		"Se {other} mi chiedesse qualcosa di grosso, prima brontolerei. A brontolio finito sarei già a metà strada.",
	},
	["race.skyborne.relation_player.w38.talk.008"] = {
		"{other}. Se un giorno smettesse di provarci, mi offenderei a nome di tutta la mia fatica.",
		"Mi esercito in cose che nemmeno mi piacciono, nel caso in cui a {other} riescano bene.",
		"Metà di quel che so fare l'ho imparato per far dispetto a {other}. Non averglielo mai detto è quasi scortese.",
	},
	["race.skyborne.relation_player.w38.talk.009"] = {
		"{other}. Quel nome lo conosco come la mano conosce la bruciatura.",
		"Una volta avrei spiegato le mie ragioni a {other}. Quel discorso ho smesso di prepararlo.",
	},
	["race.skyborne.relation_player.w38.talk.010"] = {
		"Io e {other} abbiamo diviso lo stesso scontro. Come presentazione è insolita, ma completa.",
		"Cosa piaccia a {other} per colazione non lo so. So che voce ha in mezzo ai guai.",
	},
	["race.skyborne.relation_player.w38.talk.011"] = {
		"{other}. Prima i convenevoli, poi un comportamento vergognoso da tutte e due le parti. Ricordo ogni cosa.",
		"In un duello si impara come uno sta in piedi, come aspetta, quando perde la pazienza. Conosco {other} meglio di certi miei cugini.",
	},
	["race.skyborne.relation_player.w38.talk.012"] = {
		"{other}. Quanto sarà passato? Abbastanza da dover rimettere in ordine i ricordi.",
		"Dall'ultima volta con {other} ho imparato un mese di cose nuove. Quasi tutte riguardano gli stivali.",
		"Chiedo le novità a {other}, o fingo di essere al corrente? Io avevo appena finito di pensare all'ultima conversazione.",
	},
]==])
