-- Testi di base in italiano: zone e pensieri. Ogni id ha una o più varianti, tutte con lo stesso significato e registro.
-- Le regole stanno in Data/RegistryExploration.lua.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:AddTexts("itIT", {
	["zone.gen.01"] = {
		"{zone}. Ogni nome su una mappa è una storia che qualcuno ha pagato col sangue.",
		"{zone}. Che le strade di qui imparino il suono dei nostri passi.",
	},
	["zone.gen.02"] = {
		"{zone}... Chissà chi ha camminato qui prima di me, e cosa cercava.",
		"{zone}. Un nome sulla mappa, finché non ci metti piede. Poi diventa fango, sassi e odori nuovi.",
	},
	["zone.gen.03"] = {
		"{zone}. Mi avevano detto che era più vicina.",
		"{zone}. Bene. Qualcuno si ricorda da che parte siamo entrati?",
	},

	-- foreste
	["zone.forest.01"] = {
		"Gli alberi qui sono vecchi. Più vecchi dei re, più vecchi delle guerre.",
		{ "Questi tronchi non li abbraccerebbero in tre. Chissà quanti inverni hanno visto passare.", depth = "natural" },
		{ "Muschio sulle radici, resina sulla corteccia: il bosco tiene il conto degli anni a modo suo.", depth = "literary" },
		{ "Prima che si posasse la pietra di un solo trono, queste radici già bevevano dalla terra profonda.", depth = "elevated" },
	},
	["zone.forest.02"] = {
		"Cammina piano. Il bosco ascolta, e ricorda.",
		{ "Piano coi piedi. Un ramo spezzato qui lo sentono fino alla valle dopo.", depth = "natural" },
		{ "Niente asce e fuochi bassi. Qui siamo ospiti, e il padrone di casa ha radici.", depth = "literary" },
		{ "Parlate sommesso: sotto queste volte di foglie ogni parola è un dono, o un'offesa.", depth = "elevated" },
	},
	["zone.forest.dawn"] = {
		"Gli uccelli cominciano tutti insieme, come se qualcuno avesse dato il segnale.",
		{ "Stivali fradici di rugiada e naso pieno di muschio. Ci sono modi peggiori di cominciare.", depth = "natural" },
		{ "L'alba entra nel bosco in punta di piedi, ramo dopo ramo, e indora le ragnatele tese tra i tronchi.", depth = "elevated" },
	},
	["zone.forest.dusk"] = {
		"resta un momento immobile mentre la luce si ritira tra i tronchi e il bosco si riempie di grilli.",
		"rallenta: un cervo attraversa il sentiero, si volta un istante e sparisce nel sottobosco.",
		{ "osserva le radici di un vecchio albero, larghe abbastanza da dare riparo per la notte.", depth = "elevated" },
	},
	["zone.forest.night"] = {
		{ "Sentite? I grilli hanno smesso. Qualcosa li ha zittiti.", depth = "natural" },
		"Occhi gialli tra i cespugli. Il fuoco resta acceso, stanotte.",
		{ "Di notte il bosco cambia legge. Camminateci come chi bussa a una porta che non è sua.", depth = "elevated" },
	},

	["zone.dark.01"] = {
		"Qui persino la luce sembra avere paura di entrare.",
		"Nessun canto d'uccelli. Solo rami morti che si sfregano l'uno contro l'altro.",
	},
	["zone.dark.02"] = {
		"Tenete le torce alte e le voci basse. Qualcosa ci osserva.",
		"Restiamo sul sentiero. Chi si allontana, qui, non lo ritrova nessuno.",
	},
	["zone.dark.03"] = {
		"La nebbia sale dalle tombe come un respiro trattenuto troppo a lungo.",
		"Un lume acceso, laggiù. Qualcuno veglia, o qualcosa vuole che io lo creda.",
	},
	["zone.plains.01"] = {
		"Tanto cielo, e così poca ombra. Qui il vento racconta tutto.",
		"L'orizzonte da ogni parte. Nessun posto dove nascondersi, e per una volta nessun motivo per farlo.",
	},
	["zone.mountain.01"] = {
		"Le montagne non hanno fretta. Sono qui da prima che il mondo avesse un nome.",
		"Su per quei crinali, allora. Da lassù vedremo dove porta la strada, e quanto ci costerà.",
	},
	["zone.snow.01"] = {
		"La neve copre tutto: le orme, le tombe, i ricordi. Forse è misericordia.",
		"Il fiato si fa nuvola e sparisce. Qui anche i suoni sembrano avere freddo.",
	},
	["zone.snow.02"] = {
		"Freddo. Molto freddo. Ricordatemi perché siamo venuti qui.",
		"Non sento più le dita. Se qualcuno le trova, sono mie.",
	},
	["zone.jungle.01"] = {
		"Ogni foglia nasconde un dente. Ogni ombra, una lancia.",
		"Fiori grandi come scudi, e un profumo dolce che fa girare la testa. Qui anche la bellezza tende trappole.",
	},
	["zone.swamp.01"] = {
		"L'acqua ferma tiene i segreti meglio di qualunque tomba.",
		"Bolle che salgono dal fondo, lente. Come se la palude stesse pensando a qualcosa.",
	},
	["zone.swamp.02"] = {
		"Fango fino alle ginocchia. E io che avevo appena lucidato gli stivali.",
		"Zanzare grosse come passeri. E più avide di un mercenario.",
	},
	["zone.desert.01"] = {
		"Sotto questa sabbia dormono imperi. Speriamo continuino a dormire.",
		"Sete e sabbia fino all'orizzonte. Bene: le storie migliori nascono dove nessuno vuole andare.",
	},
	["zone.fire.01"] = {
		"L'aria sa di cenere e di ferro. Qui il mondo è ancora ferito.",
		"Rocce nere e lucide come vetro rotto. Qui non cresce nulla, e nulla ha voglia di crescere.",
	},
	["zone.fire.02"] = {
		"Il fuoco sotto la montagna non si è mai spento. Aspetta soltanto.",
		"Acqua a portata di mano e occhi sulle crepe. Questa terra morde.",
	},
	["zone.plague.01"] = {
		"Qui c'erano campi di grano, e bambini che correvano. Ora c'è solo il vento.",
		"Un'altalena di corda appesa a un ramo secco. Nessuno tornerà a spingerla.",
	},
	["zone.plague.02"] = {
		"Non bevete l'acqua. Non toccate il grano. Non fidatevi dei morti.",
		"Coprite naso e bocca. E se qualcuno vi chiama per nome da un fienile, non rispondete.",
	},
	["zone.ruin.01"] = {
		"Pietre cadute, colonne spezzate. Anche i grandi dimenticano di essere stati grandi.",
		{ "Qualcuno ci viveva, qui. Tra le pietre si vede ancora dov'era il focolare.", depth = "natural" },
		{ "Un gradino consumato al centro da mille passi. Poi, più nessuno.", depth = "literary" },
		{ "Dove un tempo si apparecchiavano banchetti, ora l'edera tesse la sua lenta tappezzeria.", depth = "elevated" },
	},
	["zone.coast.01"] = {
		"Il mare porta sempre qualcosa a riva. Quasi mai ciò che speri.",
		"Odore di alghe e di legno fradicio. L'onda arriva, si ritira, e ogni volta si porta via un po' di sabbia.",
	},
	["zone.sacred.01"] = {
		"Abbassate le armi. Questo luogo è più antico della guerra.",
		"Qui si parla piano e si resta sui sentieri. Non serve sapere perché.",
	},
	["zone.deep.01"] = {
		"Le profondità hanno fame. Restate vicini.",
		"Contate le torce. Se una si spegne, ditelo subito.",
	},
	["zone.city.01"] = {
		"Città: mura alte, birra cara, e qualcuno che ti chiede sempre un favore.",
		"Tre passi oltre le porte: due venditori e un borseggiatore. Tenete stretta la borsa.",
	},
	["zone.city.02"] = {
		"Pietra su pietra, generazione su generazione. Ecco cosa difendiamo.",
		"Ascoltate: martelli, campane, bambini che gridano. È questo il rumore che vale la pena difendere.",
	},

	-- zone con nome: nei pacchetti regionali (Texts/Continents e Texts/Regions, #101)

	-- narratore esterno
	["zone.e.01"] = {
		"si ferma ai margini di {zone}, e guarda a lungo la strada davanti a sé.",
		"si sistema la cinghia della sacca e muove i primi passi dentro {zone}.",
	},
	["zone.e.02"] = {
		"respira l'aria di {zone}, come per impararne il sapore.",
		"solleva lo sguardo verso i confini di {zone}, e per un momento resta in ascolto.",
	},
	["zone.e.03"] = {
		"stringe l'arma un po' più forte, senza un motivo che saprebbe spiegare.",
		"si guarda alle spalle una volta, poi un'altra, prima di proseguire.",
	},
	["zone.e.forest"] = {
		"si ferma sotto i rami bassi; da qualche parte, un picchio batte sulla corteccia.",
		"passa una mano sul tronco ruvido di un albero, e le dita restano appiccicose di resina.",
		"avanza tra le felci, che si richiudono alle sue spalle senza un rumore.",
	},
	["zone.e.dark"] = {
		"cammina più piano, e il fango del sentiero risucchia gli stivali a ogni passo.",
		"sussulta appena quando un corvo si alza gracchiando da un ramo spoglio.",
		"tira su il bavero contro l'aria umida, che sa di foglie marce.",
	},
	["zone.e.plains"] = {
		"si ferma su una piccola altura, e l'erba ondeggia tutt'intorno fino all'orlo del cielo.",
		"si fa schermo agli occhi con una mano e scruta la pianura, dove una mandria lontana solleva polvere.",
	},
	["zone.e.mountain"] = {
		"alza la testa verso i crinali, dove un falco gira in tondo senza fretta.",
		"riprende fiato a metà salita, mentre i sassi smossi rotolano giù per il pendio.",
	},
	["zone.e.snow"] = {
		"si stringe nel mantello, e ogni passo affonda nella neve con uno scricchiolio secco.",
		"si soffia sulle mani; il fiato sale in nuvolette bianche che si sfilacciano subito.",
	},
	["zone.e.jungle"] = {
		"si asciuga il sudore dalla fronte e scosta una liana che gocciola.",
		"si immobilizza un istante: tra il fogliame, qualcosa di grosso ha smesso di muoversi.",
		"avanza nel ronzio degli insetti, tra le grida lontane di uccelli invisibili.",
	},
	["zone.e.swamp"] = {
		"affonda fino agli stinchi nell'acqua scura, e le rane tacciono tutte insieme.",
		"scaccia dal viso una nuvola di moscerini, con scarsa fortuna.",
	},
	["zone.e.desert"] = {
		"si copre naso e bocca con un lembo di stoffa e socchiude gli occhi contro il riverbero.",
		"lascia sulla sabbia un'impronta che il primo soffio d'aria comincia già a cancellare.",
		"scuote la borraccia accanto all'orecchio, per sentire quanta acqua resta.",
	},
	["zone.e.coast"] = {
		"scende fin dove la sabbia si fa scura e bagnata, e un'onda viene a lambire gli stivali.",
		"si volta verso lo scricchiolio di un relitto mezzo sepolto, con le costole sbiancate dal sale.",
	},
	["zone.e.ruin"] = {
		"sfiora con le dita un'iscrizione consumata, di cui restano poche lettere.",
		"scavalca una colonna caduta, e una lucertola schizza via tra le crepe.",
	},
	["zone.e.sacred"] = {
		"abbassa la voce e il capo, senza che nessuno l'abbia chiesto.",
		"rallenta sull'erba morbida, e il tintinnio dell'equipaggiamento sembra di colpo fuori posto.",
	},
	["zone.e.city"] = {
		"si fa largo tra un carretto di cavoli e due bambini che si rincorrono.",
		"schiva per un soffio un secchio d'acqua sporca rovesciato da una finestra.",
		"si ferma un attimo sotto l'insegna cigolante di una locanda: il profumo di stufato arriva fin sulla strada.",
	},
	["zone.e.dawn"] = {
		"si avvia nella luce grigia dell'alba, con l'orlo del mantello bagnato di rugiada.",
		"sgranchisce le spalle intorpidite e guarda il cielo schiarirsi sopra {zone}.",
	},
	["zone.e.night"] = {
		"procede a passo cauto nel buio; ogni rametto spezzato risuona come un richiamo.",
		"si fa immobile: un fruscio, lontano, poi di nuovo silenzio.",
	},

	-- pensieri
	["muse.01"] = {
		"A volte mi chiedo se le canzoni ricorderanno i nomi giusti.",
		"Chissà se qualcuno, tra cent'anni, saprà che sono {g:passato|passata} di qui.",
	},
	["muse.02"] = {
		"Nessuno sceglie la stagione in cui nasce. Il raccolto, quello sì.",
		"Il mondo non chiede il permesso prima di cambiare. Chiede solo che ci siamo.",
	},
	["muse.03"] = {
		"Ogni grande storia comincia con qualcuno che decide di non restare a casa.",
		"Un giorno qualcuno racconterà questo viaggio. Facciamo in modo che valga la pena ascoltarlo.",
	},
	["muse.04"] = {
		"Dicono che il viaggio conti più della meta. Non hanno mai visto i miei stivali.",
		"Ho camminato così tanto che i miei piedi vogliono rinegoziare il contratto.",
	},
	["muse.05"] = {
		"Ho conosciuto eroi più coraggiosi di me. Sono quasi tutti sotto terra.",
		"Ogni tanto conto i compagni che ho perso. Smetto sempre prima di finire.",
	},
	["muse.06"] = {
		"Il mondo è più vecchio di quanto crediamo, e ricorda più di quanto vorremmo.",
		"Ogni sasso che calpesto è stato montagna, sabbia, fondo di mare. Io sono solo di passaggio.",
	},
	["muse.07"] = {
		"Anche la notte più lunga finisce. Non perché la luce sia forte, ma perché è ostinata.",
		"Una candela non vince la notte. Ma basta a vedere dove mettere il piede.",
	},
	["muse.08"] = {
		"C'è qualcosa sotto il mondo che sogna. Spero che non si svegli mai.",
		"Certe notti la terra trema appena, e nessuno ne parla. Come se sapessimo tutti che è meglio non chiedere.",
	},
	["muse.09"] = {
		"Il destino mi ha scelto. Vorrei sapere chi gli ha dato il permesso.",
		"Mi hanno detto che sono {g:destinato|destinata} a grandi cose. Per ora, soprattutto a grandi vesciche.",
	},
	["muse.10"] = {
		"Le guerre finiscono, i re cadono, ma le strade restano. Qualcuno dovrà percorrerle.",
		"Ogni ponte che attraversiamo l'ha costruito qualcuno che non conosceremo mai. Il minimo è arrivare dall'altra parte.",
	},
	["muse.night.01"] = {
		"Le stelle stanotte sono fredde e vicine. Come vecchi amici che non parlano più.",
		"Di notte il mondo si restringe al cerchio dei miei passi. È quasi un sollievo.",
	},
	["muse.night.02"] = {
		"Di notte i ricordi camminano più svelti di noi.",
		"Di notte ogni scricchiolio ha la voce di qualcuno che conoscevo.",
	},
	["muse.dawn.01"] = {
		"Un'altra alba. Non me ne è mai stata promessa nessuna.",
		"Il freddo dell'alba nelle ossa, e il primo uccello che prova la voce. Si ricomincia.",
	},
	["muse.dusk.01"] = {
		"Il sole si stende sulle colline come un vecchio cane stanco.",
		"A quest'ora i colori se ne vanno uno alla volta. Il rosso resta sempre per ultimo, ostinato.",
	},
	["muse.rest.01"] = {
		"Un tetto, un fuoco, e nessuno che vuole uccidermi. Quasi sospetto.",
		"Stivali tolti, piedi al caldo. Se adesso arriva un drago, dovrà fare la fila.",
		"Qualcosa di caldo nella scodella e una sedia che non traballa. Lusso.",
	},
	["muse.rest.02"] = {
		"Le locande sono piene di storie. La metà sono vere, e quelle sono le più tristi.",
		"Per una notte nessuno mi chiede di essere {g:coraggioso|coraggiosa}. Strano quanto pesi, quando lo posi.",
	},

	-- pensieri: narratore esterno
	["muse.e.01"] = {
		"guarda lontano, e per un momento sembra molto più {g:vecchio|vecchia} della sua età.",
		"si passa una mano sul viso, e per un attimo la stanchezza si vede tutta.",
	},
	["muse.e.02"] = {
		"canticchia a bassa voce una melodia antica, di cui ha dimenticato le parole.",
		"fischietta qualche nota stonata, si interrompe e ricomincia daccapo.",
	},
	["muse.e.03"] = {
		"controlla le cinghie dell'equipaggiamento una per una, con gesti abituali.",
		"raccoglie un sasso piatto dal sentiero, lo rigira tra le dita e poi se lo mette in tasca.",
	},
	["muse.e.night"] = {
		"alza gli occhi al cielo notturno e resta così, a lungo, con la testa all'indietro.",
		"si stringe nel mantello e ascolta i rumori della notte, uno per uno.",
	},
	["muse.e.rest"] = {
		"si siede sul bordo di un gradino e si scuote un sassolino dallo stivale.",
		"sbadiglia a lungo, coprendosi la bocca solo a metà.",
	},
	["muse.e.inn"] = {
		"allunga le gambe sotto il tavolo, mentre il chiacchiericcio della sala {g:gli|le} scivola addosso.",
		"si scalda le mani attorno a un boccale tiepido, seguendo con gli occhi il viavai della sala.",
		"appoggia la schiena al muro, e per la prima volta da ore le spalle si sciolgono.",
	},
	["muse.e.hearth"] = {
		"fissa le fiamme del camino mentre un ciocco crolla in uno sbuffo di scintille.",
		"tende le mani verso il fuoco, e il calore risale piano lungo le dita intirizzite.",
	},
	["faction.alliance.muse.01"] = {
		"Una sola bandiera, e sotto ci sta chi conta la vita in decenni e chi in secoli. Eppure sulla strada da prendere ci troviamo d'accordo.",
		"L'Alleanza è una lunga tavolata di ospiti strani sotto un'unica bandiera: lingue diverse, canti diversi, idee diverse su cosa sia un pasto come si deve. Chissà come, nessuno si alza da tavola.",
		"Estranei per nascita, fratelli per promessa, tutti sotto la stessa bandiera. Ecco l'Alleanza nei giorni buoni, e quasi tutti i giorni lo sono abbastanza.",
	},
	["faction.alliance.muse.02"] = {
		"L'Alleanza si è già spezzata, ed è stata ricucita. Dove l'hanno ricucita, tiene più forte.",
		"Ci hanno diviso e ci siamo rimessi insieme, più di una volta. Guarda bene: le cuciture reggono.",
		"Spezzata e poi riparata. Ogni volta l'Alleanza ne esce un po' più dura proprio nei punti di giuntura.",
	},
	["faction.alliance.muse.03"] = {
		"Là fuori c'è un esploratore dell'Orda che strizza gli occhi verso l'orizzonte e si chiede di me. Perdiamo il sonno in due, per degli sconosciuti.",
		"Ogni volta che controllo un crinale in cerca di stendardi rossi, immagino qualcuno dall'altra parte che cerca quelli blu. Un mondo intero di gente che si guarda alle spalle.",
		"L'Orda si preoccupa di noi, noi ci preoccupiamo dell'Orda. Fra tutti e due, la preoccupazione è in ottime mani.",
	},
	["faction.alliance.muse.04"] = {
		"Su ogni strada lontana c'è un piccolo avamposto con la nostra bandiera, tenuto da gente che non vede casa da anni. Ci penso quando mi fanno male i piedi.",
		"La nostra bandiera sventola in posti che a casa nessuno saprebbe trovare su una mappa. E sotto ognuna c'è qualcuno, ogni giorno.",
		"Ogni torre sperduta con la nostra bandiera vuol dire una manciata dei nostri che ha scelto di restare dove era dura. Gli devo più di un cenno.",
	},
	["faction.alliance.muse.05"] = {
		"canticchia qualche battuta di una canzone di marcia raccolta chissà dove sulle strade dell'Alleanza, stonando senza il minimo imbarazzo.",
		"fischietta a mezza voce una vecchia canzone di marcia dell'Alleanza, perde il motivo a metà e va avanti lo stesso.",
	},
	["faction.alliance.muse.06"] = {
		"Il nord è ancora perduto. Su ogni mappa dell'Alleanza c'è una macchia grigia dove una volta c'era un regno, e nessuno ha avuto cuore di ridisegnarla.",
		"Lordaeron era il cuore della vecchia Alleanza. Ora le mappe ne conservano il nome per abitudine; il resto appartiene ai morti.",
	},
	["faction.horde.muse.01"] = {
		"La vecchia Orda era un pugno chiuso da qualcun altro. Questa, nel bene e nel male, la mano se la chiude da sé.",
		"Nei regni umani si ricordano della vecchia Orda, e fanno bene. Questa cerca di essere un'altra cosa, ed è più difficile di qualunque guerra.",
		"Un tempo l'Orda era un'arma nella mano di qualcun altro. Adesso deve imparare a essere un popolo, e questo non lo insegna nessuno.",
	},
	["faction.horde.muse.02"] = {
		"L'Alleanza ha armature più lucide. Noi abbiamo tamburi più forti. So bene quale preferisco sentir arrivare.",
		"Che si lucidino pure le armature. Un tamburo dell'Orda arriva più lontano di qualunque riflesso.",
		"Le loro armature brillano, i nostri tamburi rimbombano. Solo una delle due cose funziona anche al buio.",
	},
	["faction.horde.muse.03"] = {
		"L'Orda non ti chiede dove sei {g:nato|nata}. Ti chiede se resterai in piedi quando conta.",
		"Nell'Orda a nessuno importa da dove vieni: importa se tieni quando la linea si piega.",
		"Per l'Orda. Non perché me l'hanno insegnato: perché ho visto chi mi sta accanto quando lo dico.",
	},
	["faction.horde.muse.04"] = {
		"Dovunque l'Orda abbia un accampamento, c'è un fuoco con posto per uno in più. Non sempre l'accoglienza è calda; il fuoco sì.",
		"Gli accampamenti dell'Orda non si somigliano tutti, ma in ognuno c'è un fuoco e qualcuno che ci gira il mestolo sopra. Ringrazio per l'uno e per l'altro.",
		"Non tutti i fuochi dell'Orda mi accolgono con calore. Tutti però mi lasciano sedere accanto.",
	},
	["faction.horde.muse.05"] = {
		"Non tutti nell'Orda vogliono bene a tutti gli altri dell'Orda. La pace la teniamo lo stesso: è questo il lavoro, e non finisce mai.",
		"Orchi e Reietti, troll e tauren: certe amicizie sono solo una tregua con le buone maniere. Anche le tregue contano.",
	},
	["faction.horde.muse.06"] = {
		"batte con due dita sulla coscia un ritmo di marcia dell'Orda, senza nemmeno farci caso.",
		"prende il passo di un tamburo di guerra dell'Orda che nessun altro sente.",
	},
	["faction.horde.muse.07"] = {
		"Il nostro Capoguerra è cresciuto in catene, in una fortezza umana. Forse per questo ha passato tanto tempo a spezzare quelle degli altri.",
		"Un Capoguerra che è stato schiavo. Qualunque altra cosa sia l'Orda, la guida qualcuno che sa quanto pesa una catena.",
	},
	["mood.city.muse.01"] = {
		"In città nessuno ti guarda due volte. Dopo le terre selvagge, non so se sia un riposo o un'offesa.",
		"Centinaia di persone, e a nessuna serve niente da me. Strano quanto riposi, e quanta solitudine si porti dietro.",
	},
	["mood.city.muse.02"] = {
		"Qui c'è gente che non ha mai lasciato la città. Tutto quello che sa delle terre selvagge l'ha sentito da quelli come me, e noi esageriamo.",
		"Metà di questa folla non ha mai dormito fuori da un letto. Un po' la invidio, e un po' di più la compatisco.",
	},
	["mood.city.muse.03"] = {
		"si scansa per lasciar passare un gruppetto di cittadini di fretta, e si ferma un attimo tra le voci di una città che bada ai fatti suoi.",
		"si ferma in mezzo alla folla e lascia scorrere cento voci, nessuna delle quali parla con {g:lui|lei}.",
	},
	["mood.city.subzone_enter.01"] = {
		"rallenta entrando in {subzone}, dove cambia la folla e cambia anche l'odore dell'aria.",
		"si inoltra in {subzone} e studia il posto come fa la gente di città: chi vende, chi osserva, chi ha fretta.",
		"svolta in {subzone}, un altro angolo della città con i suoi rumori e i suoi piccoli affari.",
	},
	["mood.dark.landmark.01"] = {
		"{landmark}. In una terra come questa, ogni nome sulla mappa è una piccola lanterna che qualcuno si è rifiutato di spegnere.",
		"{landmark}. Qualcuno ha tenuto duro in questo posto e gli ha dato un nome, cupezza o no. Vale pur qualcosa.",
	},
	["mood.dark.muse.01"] = {
		"Qui il silenzio non è vuoto. Ascolta.",
		"C'è qualcosa in questo posto che mi fa abbassare la voce, anche se nessuno me l'ha chiesto.",
		"Perfino l'aria sembra aspettare, qui, come se qualcosa non avesse ancora deciso cosa fare di me.",
	},
	["mood.dark.muse.02"] = {
		"Questo posto non mi piace, e ho idea che anche lui abbia le sue opinioni su di me.",
		"Fischiettare aiuta. Non molto, ma in un posto così mi accontento del poco.",
	},
	["mood.dark.muse.03"] = {
		"si guarda alle spalle per la terza volta, e ancora una volta non trova niente.",
		"si ferma, ascolta un silenzio troppo guardingo, e solo allora riprende a camminare.",
	},
	["mood.desert.muse.01"] = {
		"Qui ogni sorso d'acqua conta. Ho cominciato a sentirla sciabordare nell'otre come una canzone che non riesco a smettere di canticchiare.",
		"Da queste parti l'acqua smette di essere una cosa e diventa un pensiero. Ci penso spesso.",
		"Razziono l'acqua e conto i sorsi. La terra arida insegna l'aritmetica più in fretta di qualunque maestro.",
	},
	["mood.desert.muse.02"] = {
		"scuote la polvere da uno stivale, poi dall'altro, sapendo benissimo che se la ritroverà addosso entro una dozzina di passi.",
		"sputa un boccone di polvere e riprende a camminare, come se così la questione fosse chiusa.",
		"tira la sciarpa più su, sulla bocca, e lascia che l'aria secca e polverosa graffi la poca pelle rimasta scoperta.",
	},
	["mood.desert.subzone_enter.01"] = {
		"{subzone}. Polvere con un nome sopra.",
		"Ecco {subzone}: la solita polvere, con un altro nome.",
	},
	["mood.fire.muse.01"] = {
		"Caldo da ogni parte, come se la terra stessa mi respirasse addosso.",
		"Qui non c'è un riparo degno di questo nome. Il caldo respira da sotto quanto preme dall'alto.",
		"Ogni respiro sa di bruciato. La gola ha smesso di lamentarsi: ha capito che nessuno l'ascolta.",
	},
	["mood.fire.muse.02"] = {
		"Qui non cresce niente, non c'è niente di fresco e tutto vuole battersi. Incantevole.",
		"Se avessi voluto farmi arrostire, mi sarei {g:messo|messa} accanto a un cuoco.",
	},
	["mood.fire.muse.03"] = {
		"alza una mano davanti al viso contro il calore, come se bastasse a trattenerlo.",
		"strizza gli occhi nel tremolio dell'aria rovente e si tiene dal lato più fresco di ogni roccia.",
	},
	["mood.fire.subzone_enter.01"] = {
		"{subzone}. Ancora più caldo, ammesso che si possa, e un po' più rosso.",
		"Un altro nome sulla terra bruciata: {subzone}. Scotta come il precedente.",
	},
	["mood.jungle.muse.01"] = {
		"Qui tutto cresce, mangia o si nasconde, e quasi sempre fa due cose insieme.",
		"Tanto verde che gli occhi smettono di vederlo. Poi una foglia si muove nel verso sbagliato, e si svegliano di colpo.",
		"La giungla non si ferma mai. C'è sempre qualcosa che nasce, e qualcosa che viene inghiottito.",
	},
	["mood.jungle.muse.02"] = {
		"si dà una manata sul collo e si guarda il palmo. Niente. Eppure qualcosa c'era.",
		"scosta una cortina di liane e aspetta un respiro prima di passare, in ascolto del rumore umido e indaffarato della giungla.",
		"si asciuga l'umido dal viso per la decima volta, senza la minima speranza che sia l'ultima.",
	},
	["mood.jungle.subzone_enter.01"] = {
		"{subzone}. Sotto tutto questo verde dovrebbe esserci un sentiero.",
		"{subzone}, a quanto pare. Mi fido della giungla sulla parola.",
	},
	["mood.plague.muse.01"] = {
		"Questa terra apparteneva a un regno. Adesso appartiene alla peste, e la peste non tiene niente in ordine.",
		"In questo paese la gente viveva, seminava i campi, litigava sui confini. Il morbo si è preso tutto e ha lasciato solo i contorni.",
		"Un regno intero, e la peste l'ha attraversato come l'umidità attraversa la stoffa.",
	},
	["mood.plague.muse.02"] = {
		"aggira qualcosa a terra senza guardarlo troppo da vicino.",
		"gira largo attorno a una macchia scura sul terreno, e passa oltre senza voltarsi.",
	},
	["mood.plague.muse.03"] = {
		"Non toccate niente. Non mangiate niente. Non fidatevi di niente che stia fermo a terra.",
		"Regole del posto: si beve solo quello che ci si è portati, e si dà per scontato che i morti stiano solo riposando.",
	},
	["mood.plague.subzone_enter.01"] = {
		"{subzone}. Anche qui la peste ha lasciato le sue impronte.",
		"{subzone}. Il morbo è passato anche di qui: lo si sente nell'odore di ogni cosa.",
	},
	["mood.plains.landmark.01"] = {
		"{landmark}. Qualche tetto in mezzo a tutta questa terra aperta. Da queste parti, vale quanto una fortezza.",
		"{landmark}. Dopo tanta erba e tanto vento, un tetto qualunque sembra una gentilezza.",
	},
	["mood.plains.muse.01"] = {
		"Terra aperta. Vedo arrivare i guai da lontano, e i guai vedono me altrettanto bene.",
		"Qui non c'è dove nascondersi, e vale per tutti. Qualunque cosa mi osservi, la vedrò per prima, o per seconda.",
		"L'erba non nasconde niente di più alto di una lepre. È un conforto, finché non ricordo quanto sono {g:alto|alta} io.",
	},
	["mood.plains.muse.02"] = {
		"Erba fino alle ginocchia e strada fino all'orizzonte. Bel paese per camminare.",
		"Terra larga, cielo largo, e una strada che non sembra aver fretta di finire. Mi piace.",
		"Guardate quanto spazio. Si può camminare per giorni senza sbattere contro un muro.",
	},
	["mood.plains.muse.03"] = {
		"lascia che il vento {g:gli|le} spinga la schiena per un po', e cammina con lui invece che contro.",
		"si ferma a guardare il vento che corre sull'erba in lunghe onde d'argento, poi riprende il cammino.",
		"volta il viso verso il vento che spazza la terra aperta, e lascia che tiri capelli e mantello.",
	},
	["mood.plains.muse.04"] = {
		"Qui l'orizzonte è così lontano che un giorno intero di cammino sembra non spostarlo affatto.",
		"Tanto cielo sopra tanta terra. Quaggiù sento la mia misura, e non è granché.",
	},
	["mood.plains.subzone_enter.01"] = {
		"{subzone}. Altra erba, altro cielo, e un nome nuovo da appenderci sopra.",
		"Entro in {subzone}. Qui i confini sono solo nomi: l'erba non se ne accorge.",
		"{subzone}. Il vento è arrivato prima di me, come dappertutto in questa terra aperta.",
	},
	["band.b10_20.muse.01"] = {
		"Ho cominciato a disegnarmi una mappa sul retro di una lista di provviste. Le strade sono storte, le distanze sbagliate, e vado {g:fiero|fiera} di ogni riga.",
		"So quali incroci hanno un cartello onesto e quali mentono. Vale più di tutte le monete che ho guadagnato finora.",
		"Le strade cominciano ad avere un senso. Non tutte. Abbastanza da non dover più chiedere la via a ogni guardia.",
	},
	["band.b10_20.muse.02"] = {
		"Ormai so dare un voto a ogni letto di locanda in base a quante molle ti pungono la schiena. È una competenza.",
		"Mai fidarsi di uno stufato di cui non si vede il fondo. L'ho imparato a mie spese.",
		"Regola della strada: mangia quando c'è cibo, dormi quando c'è un tetto, e non chiedere mai cosa c'è dentro il pasticcio.",
	},
	["band.b10_20.muse.03"] = {
		"stringe le cinghie di uno zaino che si è fatto più pesante a ogni settimana di strada, e non sembra dispiacersene.",
		"controlla le suole degli stivali, aggrotta la fronte davanti a un buco nuovo scavato dalla strada, e riprende a camminare lo stesso.",
		"si ferma a guardare indietro lungo la strada, come {g:sorpreso|sorpresa} di quanta ne abbia già alle spalle.",
	},
	["band.b10_20.muse.04"] = {
		"Certe cose là fuori sono ancora troppo grosse per me. Ho imparato a vederle prima che vedano me, e a fare il giro largo.",
		"Ormai capisco a colpo d'occhio quali bestie sono alla mia portata e quali no. Alle seconde lascio molto spazio e tutto il mio rispetto.",
	},
	["band.b1_10.muse.01"] = {
		"Undici monete di rame, una sacca rattoppata e mezza pagnotta che si indurisce. Le ho contate due volte. Restano undici.",
		"Tengo i soldi in tre tasche diverse, così una giornata storta me ne porta via solo un terzo. Un terzo di poco, d'accordo.",
		"Ogni moneta di rame ha già il suo compito: il pane, una benda, un letto sotto un tetto. Nessuna resta in tasca a riposare.",
	},
	["band.b1_10.muse.02"] = {
		"Ogni ululato là fuori sembra sapere come mi chiamo. E dove dormo.",
		"Un lupo lo reggo. Due, se sono educati e fanno a turno.",
	},
	["band.b20_30.muse.01"] = {
		"I posti che erano solo nomi su una mappa diventano posti dove ho dormito. Il mondo si rimpicciolisce e intanto, chissà come, si allarga.",
		"Adesso cammino un giorno intero e mi resta ancora il fiato per un combattimento alla fine. Ricordo quando bastava una collina a svuotarmi.",
		"La strada non mi fa più paura. Tengo d'occhio piuttosto chi la percorre.",
	},
	["band.b20_30.muse.02"] = {
		"In ogni taverna c'è uno che giura di aver visto un drago. Ho smesso di offrirgli da bere, ma lo ascolto ancora.",
		"Metà delle voci che girano per strada sono bugie, e l'altra metà è peggio. Sto imparando da quale metà scappare.",
		"Ieri ho sentito la storia di una grotta piena d'oro. L'avevo già sentita sulla grotta precedente. Le grotte vanno di moda.",
	},
	["band.b20_30.muse.03"] = {
		"ricuce una cinghia strappata sul ciglio della strada con punti rapidi e sicuri, mani che non molto tempo fa erano goffe.",
		"pulisce, controlla e ripone l'equipaggiamento senza guardare, con le mani che si muovono come quelle di un cuoco nella sua cucina.",
		"legge il cielo, la polvere della strada e le tracce lì accanto, e sceglie un sentiero con la mano ferma sulla mappa.",
	},
	["band.b20_30.muse.04"] = {
		"La strada è piena di sconosciuti che dividono il fuoco per un'ora e spariscono alle prime luci. Ho smesso di aspettarmi di rivederli.",
		"Le facce nelle locande cambiano più in fretta di quanto riesca a impararle. Mi tengo quelle gentili e lascio sfumare le altre.",
		"Per strada incroci gente che va nella direzione opposta. A volte mi chiedo cosa si lascino alle spalle, e se sia proprio ciò verso cui sto andando.",
	},
	["band.b20_30.muse.05"] = {
		"Non sono più la persona che ha imboccato questa strada. Quella si sarebbe girata al primo fosso.",
		"Lungo la via ho smesso di essere alle prime armi. Nessuno me l'ha detto: me ne sono {g:accorto|accorta} e basta.",
		"Ci sono ancora tante cose che non so fare. Ma la lista di quelle che so fare è più lunga di prima.",
	},
	["band.b30_40.muse.01"] = {
		"Ho una cicatrice per quasi ogni lezione che ho imparato. Quelle senza cicatrice continuo a dimenticarle.",
		"Il mio corpo tiene il conto di questi anni meglio di qualsiasi diario. Ogni nodo, ogni cicatrice ha una data che quasi saprei dire.",
		"Le vecchie cicatrici fanno male prima di una giornata dura. Ho smesso di avercela con loro: sono i consiglieri più onesti che ho.",
	},
	["band.b30_40.muse.02"] = {
		"La mia mappa è stata piegata e ripiegata tante volte che le pieghe sono diventate strade anche loro.",
		"Ho dovuto comprare una mappa più grande. Quella vecchia non aveva più bordi da superare.",
		"Sulla mia mappa ci sono meno spazi bianchi di una volta, e non so se mi piace.",
	},
	["band.b30_40.muse.03"] = {
		"ruota una spalla rigida finché non dà uno schiocco sordo, un rumore che sembra conoscere bene.",
		"passa il pollice su una vecchia cicatrice sul dorso della mano, senza nemmeno accorgersene.",
		"si siede con la lentezza attenta di chi ha portato parecchia strada sulle ginocchia.",
	},
	["band.b30_40.muse.04"] = {
		"Ormai mi bastano poche parole per capire se un lavoro vale la pena. Il difficile è darmi retta.",
		"Quando qualcuno dice che un incarico è semplice, chiedo che fine ha fatto l'ultimo che ci ha provato. Si risparmia tempo.",
		"Ho imparato a leggere la pausa prima di una richiesta. Più è lunga, peggiore è il lavoro.",
	},
	["band.b30_40.muse.05"] = {
		"Il mondo è più vasto di quanto mi avessero detto, e più duro, e sono comunque {g:contento|contenta} di essermi {g:messo|messa} in cammino per vederlo.",
		"Ho camminato abbastanza da sapere che una fine non c'è. Non è un lamento.",
		"Ogni cresta che scalo me ne mostra altre tre. Certi giorni è un peso. Oggi è una promessa.",
	},
	["band.b30_40.muse.06"] = {
		"La paura non se n'è andata. Ha solo imparato ad aspettare il suo turno, come un cane vicino alla porta.",
		"Ho ancora paura. La differenza è che adesso so esattamente quanta, e di cosa.",
	},
	["band.b30_40.muse.07"] = {
		"Quelli alle prime armi si riconoscono da lontano. Stivali puliti, voce alta, nessuna idea.",
		"A volte vedo dei ragazzi caricare una bestia grossa il doppio di loro, e quasi li invidio. Quasi.",
	},
	["band.b40_50.muse.01"] = {
		"Più vado lontano, più vedo cosa non va nel mondo. Non più i piccoli torti. Quelli che chiedono anni ed eserciti.",
		"Una volta credevo che i pericoli finissero a un certo punto. Adesso so che invecchiano e si organizzano meglio.",
		"I guai che la gente mi porta sono cambiati. Meno 'lupi nel campo', più 'qualcosa si è svegliato sotto le colline'.",
	},
	["band.b40_50.muse.02"] = {
		"Non sobbalzo più ai rumori. Calcolo solo quanto sono lontani e quanto mi costeranno.",
		"Qui fuori tutto vuole mangiarmi, maledirmi o derubarmi. Chissà perché, lo trovo rassicurante. Almeno è onesto.",
	},
	["band.b40_50.muse.03"] = {
		"si ferma su un'altura e studia la terra davanti a sé come un mercante studia un registro, soppesando quanto costerà.",
		"controlla ogni fibbia e ogni cinghia con dita lente e scrupolose, un rito più vecchio della paura che per prima lo ha insegnato.",
		"resta a lungo sul bordo del sentiero, in ascolto, prima di fare anche un solo passo in più.",
	},
	["band.b40_50.muse.04"] = {
		"Ormai la gente si scansa quando passo. Non so se sia rispetto o la faccia che ho.",
		"C'è gente che non ho mai incontrato e che sa di me. Poco, e non sempre giusto, ma sa. È un mantello più pesante di quanto sembri.",
		"Gli sconosciuti mi chiedono aiuto come se fossi un muro a cui appoggiarsi. Spero di essere {g:solido|solida} quanto credono.",
	},
	["band.b40_50.muse.05"] = {
		"Più cammino, meno ho bisogno di dimostrare. È l'unica cosa che si è fatta più leggera.",
		"Adesso combatto meno per vincere e più per finire. C'è differenza, e mi ci sono voluti anni per trovarla.",
		"All'inizio della strada il coraggio costa poco. Qui fuori lo paghi ogni giorno, e continui a pagarlo.",
	},
	["band.b40_50.muse.06"] = {
		"Manco da così tanto che casa è diventata più una direzione che un luogo, una porta che indico senza vederla.",
		"Conoscevo ogni crepa della mia soglia. Adesso le soglie che conosco meglio sono quelle delle locande.",
		"Se qualcuno mi chiedesse da dove vengo, darei ancora la vecchia risposta e penserei alla vecchia porta. Solo che sono meno {g:sicuro|sicura} che sia vera.",
	},
	["band.b40_50.muse.07"] = {
		"Le mie giunture prevedono i guai meglio di qualunque veggente. Oggi dicono 'tutto', il che non aiuta.",
		"Sono a quel punto della carriera in cui controllo le uscite prima del menu.",
		"Ho messo insieme abbastanza scampati pericoli da riempire un libro. Nessuno ne crederebbe metà, e l'altra metà preferirei scordarla.",
	},
	["band.b50_60.muse.01"] = {
		"Sono sempre meno le persone che possono insegnarmi qualcosa. Il resto dovrà insegnarmelo il mondo, ed è un maestro severo.",
		"Gli istruttori adesso mi guardano in un altro modo. Meno come si guarda chi impara, più come un pari che deve loro ancora qualche moneta.",
		"Ho raggiunto il tratto di strada dove i consigli si fanno rari. Da qui in poi imparo soprattutto sopravvivendo.",
	},
	["band.b50_60.muse.02"] = {
		"La cima è abbastanza vicina da vederla. Sembra più piccola di come l'immaginavo, e più alta.",
		"Ci siamo quasi. E comincio a capire che 'arrivare' vuol dire solo vedere meglio il lavoro che resta.",
		"Manca poco alla fine della salita. Buffo: credevo che mi sarei {g:sentito|sentita} a posto. Mi sento solo {g:pronto|pronta}.",
	},
	["band.b50_60.muse.03"] = {
		"osserva la terra con l'attenzione tranquilla di chi ne ha percorsa gran parte, e ricorda quanto è costata ogni strada.",
		"saggia ogni cinghia e ogni cucitura per abitudine, come i vecchi marinai controllano i nodi fatti con le proprie mani.",
		"si appoggia a una pietra e lascia che il silenzio si allunghi, senza fretta, come chi se l'è guadagnato molte volte.",
	},
	["band.b50_60.muse.04"] = {
		"I guai di cui sento parlare adesso non sono guai da contadini. Hanno nomi che fanno abbassare la voce ai vecchi soldati.",
		"Ci sono cose in questo mondo che potrebbero porvi fine, e comincio a sentire che tocca anche a me sbarrare loro la strada.",
		"I discorsi attorno ai fuochi sono cambiati. Nessuno mi chiede più dei briganti. Chiedono delle vecchie cose terribili, e se si possono fermare.",
	},
	["band.b50_60.muse.05"] = {
		"Questa settimana mi hanno dato dell'eroe due volte. Tutte e due da qualcuno che voleva qualcosa. Anche l'eroismo ha il suo prezzo di mercato.",
		"Il mio equipaggiamento ha più toppe che cuciture originali, e non lo cambierei col guardaroba di un re.",
		"I giovani continuano a chiedermi come ho fatto ad arrivare fin qui. Rispondo: soprattutto evitando di morire, e un po' con la fortuna.",
	},
	["band.b50_60.muse.06"] = {
		"Ultimamente mi chiedo cosa farò quando non ci sarà più niente in cui crescere. Tenere la linea, probabilmente. Qualcuno deve farlo.",
		"La fine della salita è vicina, e continuo a pensare a chi è ancora in fondo. Bisognerebbe lasciare il sentiero migliore di come lo si è trovato.",
		"Non mi serve diventare molto più forte. Mi serve più saggezza su come usare la forza che ho.",
	},
	["band.b50_60.muse.07"] = {
		"I momenti tranquilli sono più rari, adesso, e più belli. Ho imparato a starci dentro senza allungare la mano verso la cosa successiva.",
		"Strano come più mi avvicino alla cima, più noto le piccole cose. Un uccello su uno steccato. Il pane ancora caldo.",
		"Ho visto abbastanza meraviglie da non fermarmi più per la maggior parte. Quelle che ancora ci riescono le tengo come monete in tasca.",
	},
	["band.b60.muse.01"] = {
		"Sopra di me non c'è più niente da raggiungere. Resta la domanda più difficile: a cosa tenersi, e per chi.",
		"Ho passato anni a diventare abbastanza forte. Ora passo le giornate a decidere cosa merita quella forza.",
		"La salita è finita. Resta da scegliere dove stare, e starci.",
	},
	["band.b60.muse.02"] = {
		"Ho guardato cose che, a descriverle, svuoterebbero una taverna. Non le descrivo. Certi ricordi è meglio custodirli che condividerli.",
		"Ho sentito da vicino il calore dei pericoli peggiori del mondo. Le paure ordinarie faticano a farsi notare, ormai.",
		"La maggior parte della gente non vede mai cosa c'è ai margini del mondo. Io sì, e per questo dormo meno e combatto meglio.",
	},
	["band.b60.muse.03"] = {
		"Un consiglio ai giovani: le battaglie sceglietele come si sceglie un cavallo. Con calma, e mai solo perché vi ha lanciato un'occhiata.",
		"Quando i ragazzi mi chiedono il segreto, rispondo che non c'è. C'è solo la prossima strada, e non mollarla.",
		"Tenete l'equipaggiamento in ordine e la pazienza lontana dal limite. È quasi tutto quello che so, e mi ci sono voluti anni.",
	},
	["band.b60.muse.04"] = {
		"osserva la strada con la pazienza di chi non ha più bisogno di affrettarsi da nessuna parte per dimostrare qualcosa.",
		"se ne sta immobile, e chi passa si tiene un po' più al largo di quanto il sentiero richieda.",
		"posa una mano su uno zaino consunto, il gesto di chi se l'è portato fino ai confini del mondo e poi indietro.",
	},
	["band.b60.muse.05"] = {
		"Quando aiuto qualcuno, adesso, non è per le monete né per fare pratica. È un favore al mondo, passato avanti da chi aiutò me agli inizi.",
		"Le ricompense non mi servono più. Accetto il lavoro perché un braccio forte lasciato fermo è una specie di furto.",
		"Ogni piccolo incarico che prendo adesso salda un debito con chi un tempo ha fatto lo stesso per chi cominciava e non poteva pagare.",
	},
	["band.b60.muse.06"] = {
		"Ormai i lupi attraversano la strada per evitarmi. C'è voluto il suo tempo.",
		"Continuano a chiamarmi leggenda. Le leggende non fanno la fila dal fabbro. Io sì, e i lupi mi guardano ancora gli stivali.",
		"Stare in cima vuol dire soprattutto che tutti si aspettano che tu conosca la strada. Io cammino con aria sicura e spero che i lupi siano d'accordo.",
	},
	["band.b60.muse.07"] = {
		"Sono forte quanto potrò mai esserlo. A quanto pare la forza non rende il mondo più leggero: ti permette solo di portarne di più.",
		"Dalla cima la vista è ampia, e mostra ogni posto che ha ancora bisogno d'aiuto. Un po' mi piaceva non saperlo.",
		"Quasi niente di quello che incontro mi sorprende, ormai. A volte mi manca: la meraviglia.",
	},
	["band.b60.muse.08"] = {
		"Venga pure il peggio che questo mondo sa sollevare. Ho passato una vita a prepararmi.",
		"Qualunque cosa si levi adesso, troverà qualcuno ad aspettarla. Ho avuto il tempo di prepararmi.",
		"Non ho scalato fin qui per starmene in cima ad ammirare il panorama. C'è lavoro a ogni bordo della mappa.",
	},
	["landmark.w02.01"] = {
		"{landmark}. Cime, catrame, pesce e una dozzina di lingue sul molo. I porti sono di chiunque sia di passaggio.",
		"{landmark}. Ogni nave ormeggiata qui è una strada che potrei prendere. Non lo farò, ma è bello sapere che c'è.",
		"{landmark}: gabbiani, casse e scaricatori che urlano. Qualunque cosa il mondo venda, prima o poi sbarca in un posto così.",
	},
	["landmark.w02.02"] = {
		"si ferma sul limitare di {landmark} il tempo di prenderne le misure, poi entra.",
		"legge il nome di {landmark} come fanno i viandanti, e lo aggiunge alla lunga lista che si porta in testa.",
		"rallenta arrivando a {landmark}, come si fa in ogni posto a cui qualcuno si è preso il disturbo di dare un nome.",
	},
	["mood.coast.landmark.w02.01"] = {
		"arriva a {landmark} con il vento che viene dall'acqua a {g:tirargli|tirarle} il mantello.",
		"raggiunge {landmark}, dove ogni asse e ogni cima sembrano odorare di salmastro.",
	},
	["mood.coast.muse.w02.01"] = {
		"La marea sale, la marea scende. Mantiene quell'appuntamento da più tempo di quanto chiunque abbia mai mantenuto una promessa.",
		"Sale sulle labbra e il lungo fruscio delle onde. Il mare parla di continuo e dice sempre la stessa cosa, e non mi annoia mai.",
		"Laggiù l'acqua corre fino al bordo del mondo. Certi giorni sembra libertà; altri, un muro.",
	},
	["mood.coast.muse.w02.02"] = {
		"alza la testa all'odore di salsedine portato dalla riva, e lo respira piano.",
		"ascolta il suono lontano della risacca, e per qualche passo ne segue il ritmo senza volerlo.",
	},
	["mood.coast.subzone_enter.w02.01"] = {
		"{subzone}. Da qui si sente il mare. Tutto quello che sta vicino all'acqua finisce per somigliargli un po'.",
		"{subzone}. Odore di sale e di legno bagnato. Non mi dispiace.",
		"{subzone}. Gabbiani in alto, a litigare come al solito. Certe cose sono uguali su ogni riva.",
	},
	["mood.deep.muse.w02.01"] = {
		"Niente cielo, quaggiù: solo il peso di tutto quello che sta sopra. Cerco di non pensare a quanto sia.",
		"Il buio, in questi posti, è così denso che ci si potrebbe appoggiare. Non lo faccio: qualcosa potrebbe appoggiarsi a me.",
	},
	["mood.desert.landmark.w02.01"] = {
		"{landmark}. Ombra, acqua, altra gente. In una terra arida un nome sulla mappa promette queste tre cose, o dovrebbe.",
		"{landmark}. Qualunque altra cosa sia, è un posto dove stare per un po' al riparo dalla polvere.",
	},
	["mood.desert.subzone_enter.w02.01"] = {
		"{subzone}. Ho già la polvere negli occhi prima di aver fatto dieci passi.",
		"{subzone}. Sabbia sotto i piedi, sabbia nel vento, e per sera sabbia negli stivali.",
	},
	["mood.fire.landmark.w02.01"] = {
		"{landmark}. Qualcuno tiene in vita un nome su questa terra bruciata. Una testardaggine così merita un cenno.",
		"{landmark}. Qui perfino un nome scotta al tatto.",
	},
	["mood.fire.subzone_enter.w02.01"] = {
		"entra in {subzone} con una mano alzata contro il calore che sale dalla roccia.",
		"socchiude gli occhi entrando in {subzone}, dove l'aria tremola e sa vagamente di cenere.",
	},
	["mood.forest.landmark.w02.01"] = {
		"arriva a {landmark} sotto i rami, dove gli alberi sembrano essersi scostati quel tanto che basta per fare spazio.",
		"raggiunge {landmark} e nota come il posto se ne stia all'ombra, quasi avesse chiesto al bosco il permesso di esserci.",
	},
	["mood.forest.muse.w02.01"] = {
		"Sotto gli alberi le ore passano in un altro modo. Ho smesso di contarle e ho cominciato a contare i richiami degli uccelli.",
		"Le foglie tengono su un sussurro continuo sopra la mia testa. Non parlano di me, ed è proprio questo che riposa.",
	},
	["mood.forest.muse.w02.02"] = {
		"Ogni albero somiglia a quello di prima. Se qualcuno vede un sentiero, lo gridi pure.",
		"Radici, felci, altre radici. Bellissimo, purché non si debba andare da nessuna parte in linea retta.",
	},
	["mood.forest.subzone_enter.w02.01"] = {
		"{subzone}. Abbassa la voce: il bosco la porta più lontano di quanto credi.",
		"{subzone}. Attenti alle radici. Erano qui prima di noi, e non si sposteranno per nessuno.",
	},
	["mood.jungle.landmark.w02.01"] = {
		"{landmark}. Qualcuno si è ritagliato un posto in tutto questo verde e continua a ritagliarlo. Basterebbe fermarsi una stagione e i rampicanti se lo riprenderebbero.",
		"{landmark}. Gente, tetti, voci: un'isoletta di ordine, con la giungla che preme ai bordi.",
	},
	["mood.mountain.landmark.w02.01"] = {
		"{landmark}. Chi si stabilisce in montagna lo fa per restare. Si vede da come si è piantato qui.",
		"{landmark}. Un tratto di terra in piano, conquistato e tenuto. Quassù non è poco.",
	},
	["mood.mountain.muse.w02.01"] = {
		"Quassù il terreno è tutto pendenza e discussione. Ogni passo va conquistato, e poi conquistato ancora.",
		"Le creste stanno lì intorno come vecchi soldati che hanno dimenticato la guerra, ma non il posto di guardia.",
	},
	["mood.mountain.muse.w02.02"] = {
		"aspetta che un rivolo di sassi finisca di rotolare giù dal pendio, poi sceglie un percorso più sicuro verso l'alto.",
		"si piega nella salita, una mano sulla roccia, e si concede un solo sguardo indietro su quanta strada ha fatto il sentiero.",
	},
	["mood.mountain.subzone_enter.w02.01"] = {
		"{subzone}. Attenti a dove mettete i piedi: qui i sassi smossi hanno le loro idee.",
		"{subzone}. In salita, ovviamente. È sempre in salita.",
	},
	["mood.plague.landmark.w02.01"] = {
		"{landmark}. Ogni nome in questo paese ha ormai due storie: quello che era, e quello che ne ha fatto il morbo.",
		"{landmark}. Cerco qui i segni dei vivi, e quando li trovo li conto con cura.",
	},
	["mood.plague.subzone_enter.w02.01"] = {
		"{subzone}. Respira attraverso la manica, e non toccare niente di ciò che cresce.",
		"{subzone}. Continuiamo a muoverci, e non beviamo niente di quello che c'è qui.",
	},
	["mood.plains.landmark.w02.01"] = {
		"raggiunge {landmark}, la prima cosa da un bel pezzo a stare più in alto dell'erba.",
		"arriva a {landmark} dopo un lungo tratto d'erba aperta, e rallenta per guardarsi intorno.",
	},
	["mood.plains.subzone_enter.w02.01"] = {
		"supera un lieve rialzo ed entra in {subzone}, fermandosi a guardare la lunga distesa aperta.",
		"entra in {subzone} col vento alle spalle, e l'erba si piega in avanti come a indicare la strada.",
	},
	["mood.ruin.muse.w02.01"] = {
		"Qualcuno ha tagliato queste pietre su misura, le ha messe a posto, ed era sicuro che sarebbero rimaste in piedi per sempre. Metà ci sono ancora.",
		"Una porta senza più una casa intorno: in un posto così se ne vedono parecchie. Mi viene sempre voglia di bussare.",
		"Ogni rovina è una discussione che qualcuno ha perso con il tempo. Il tempo non se ne vanta: va avanti e basta.",
	},
	["mood.ruin.subzone_enter.w02.01"] = {
		"{subzone}. Mi faccio strada fra pietre crollate, indovinando dove correvano un tempo i muri.",
		"{subzone}. Giro con cura intorno ai pezzi caduti, come se appartenessero ancora a qualcuno.",
	},
	["mood.snow.muse.w02.01"] = {
		"Il freddo entra dai polsini e dal colletto, paziente come un ladro. Continuo a muovermi: è l'unica moneta che non riesce a prendermi.",
		"Il fiato mi resta davanti, bianco e lento. Qui persino respirare lascia una traccia.",
		"Qui tutto è bianco e così immobile che perfino i miei passi sembrano maleducati.",
	},
	["mood.snow.subzone_enter.w02.01"] = {
		"arrivando a {subzone} batte i piedi per scacciare il freddo, il fiato che fuma nell'aria gelata.",
		"si tira su il bavero entrando in {subzone}, dove il vento arriva dal ghiaccio senza niente a frenarlo.",
	},
	["mood.swamp.muse.w02.01"] = {
		"Umido negli stivali, umido nel giaciglio, umido nel pane. La palude divide tutto quello che ha.",
		"Qualcosa gracida, qualcosa sciaborda, qualcosa mi ronza all'orecchio. La palude non sta mai zitta: cambia solo argomento.",
		"Ho smesso di cercare di restare {g:asciutto|asciutta}. Ora cerco solo di stare un passo avanti alle sanguisughe.",
	},
	["mood.swamp.subzone_enter.w02.01"] = {
		"{subzone}. Di terreno solido se ne vede poco. Prenderò quello che c'è, con gratitudine.",
		"{subzone}. Canne, fango e odore di acqua vecchia. La palude continua solo a cambiarsi nome.",
	},
	["muse.clear.w02.01"] = {
		"Nemmeno una nuvola. Il cielo non ha niente da nascondere, e per una volta neanch'io.",
		"Cielo sgombro. Le distanze sembrano più corte di quanto siano: le gambe scopriranno la verità.",
	},
	["muse.clear.w02.02"] = {
		"Tempo sereno. Oggi niente scuse.",
		"Aria limpida e fine. Perfino gli stivali sembrano più leggeri.",
	},
	["muse.clear.w02.03"] = {
		"alza lo sguardo al cielo aperto, non ci trova niente di cui preoccuparsi, e riprende il cammino con passo più leggero.",
		"respira a fondo l'aria limpida e pulita, come per metterne da parte un po' per i giorni peggiori.",
	},
	["muse.day.w02.01"] = {
		"Metà giornata, e già mezza spesa a camminare. L'altra metà avrà di sicuro i suoi piani.",
		"Buona luce per sbrigare le cose. Devo solo decidere quali, e in che ordine.",
		"Alla luce del giorno tutto sembra affrontabile. Me lo godo finché dura.",
	},
	["muse.day.w02.02"] = {
		"Pieno giorno. Qualunque cosa ci sia là fuori mi vede arrivare. Giusto così: anch'io la vedo.",
		"È giorno: ore di lavoro onesto. Guadagniamoci il pane.",
	},
	["muse.fog.w02.01"] = {
		"La nebbia inghiotte tutto oltre una dozzina di passi. Il mondo si è ridotto a una stanzetta grigia, e io ci sono dentro.",
		"Dalla nebbia emergono sagome che poi si rivelano rocce o alberi, quasi sempre. È quel «quasi» che mi tiene {g:sveglio|sveglia}.",
	},
	["muse.rain.w02.01"] = {
		"La pioggia tamburella sul cappuccio e trova il varco dietro il collo, come sempre.",
		"La pioggia trasforma ogni strada in un ruscello e ogni pensiero in un pensiero lento. Va bene: penserò piano.",
	},
	["muse.rain.w02.02"] = {
		"Pioggia. Magnifico. Lo zaino pesa il doppio e puzza di cane bagnato.",
		"Se va avanti così mi servirà una barca, altro che stivali.",
	},
	["muse.sand.w02.01"] = {
		"Sabbia fra i denti, sabbia negli stivali. Mi scuoterò questa tempesta dai vestiti per una settimana.",
		"Non si vede a dieci passi. Copriti la faccia e cammina: prima o poi il vento si stanca.",
	},
	["muse.snow.w02.01"] = {
		"si ferma a guardare la neve che scende, un fiocco lento dopo l'altro, e per un momento si scorda di avere freddo.",
		"si scrolla la neve dalle spalle, sapendo benissimo che il cielo ce la rimetterà.",
	},
	["subzone_enter.clear.w02.01"] = {
		"{subzone}, e neanche una nuvola sopra. Da qui si vede ogni angolo.",
		"{subzone}. Aria limpida. Bene: qualunque cosa ci sia, la vedrò arrivare.",
	},
	["subzone_enter.day.w02.01"] = {
		"{subzone}, in piena luce. Mi prendo il tempo di guardare bene: la luce non sarà sempre così generosa.",
		"{subzone}. Giorno pieno e nessuna fretta. Per una volta le ore sembrano stare dalla mia parte.",
	},
	["muse.w04.001"] = {
		"Piede sinistro, piede destro. Le grandi imprese che ho sentito raccontare erano solo questo, con più tamburi.",
		"Togli le canzoni a una marcia eroica e resta qualcuno che mette uno stivale davanti all'altro.",
		"Ogni strada finita in una canzone è stata percorsa con passi qualunque, uno dietro l'altro.",
	},
	["muse.w04.002"] = {
		"La strada non mi chiede mai dove vado. È l'unica a non farlo.",
		"La strada non domanda il perché. Corre avanti per conto suo e mi lascia andarle dietro.",
	},
	["muse.w04.003"] = {
		"Le scorciatoie. Tutte quelle che ho preso erano giri lunghi con un nome migliore.",
		"Basta scorciatoie. Sono deviazioni che mentono sulla propria lunghezza.",
		"Una scorciatoia è una promessa fatta da qualcuno che non l'ha mai percorsa.",
	},
	["muse.w04.004"] = {
		"Certe strade di questo mondo sono più vecchie di qualsiasi regno che le rivendica. Sopravvivranno anche ai prossimi.",
		"I regni mettono il proprio nome sulle strade come i bambini incidono un tavolo. La strada nemmeno se ne accorge.",
		"Sotto ogni strada ce n'è una più vecchia, e sotto quella le prime orme di qualcuno.",
	},
	["muse.w04.005"] = {
		"Non mi serve sapere dove finisce. Mi basta il prossimo miglio, e quello di solito lo conosco.",
		"La meta può restare un mistero. Il tratto che ho davanti è tutto quello che ho mai dovuto gestire.",
	},
	["muse.w04.006"] = {
		"Camminare è facile. Fa male fermarsi, quando le gambe si ricordano cosa hanno fatto finora.",
		"Le gambe non protestano finché vanno. Si tengono tutto per quando mi fermo.",
		"Finché vai avanti il corpo si dimentica. Fermati e ti presenta il conto intero.",
	},
	["muse.w04.007"] = {
		"si volta a guardare il cammino fatto, come per misurarlo.",
		"lancia un'occhiata lunga alle proprie spalle, a soppesare la distanza percorsa.",
	},
	["muse.w04.008"] = {
		"Metà delle facce che incrocio per strada non le rivedrò mai più. Ho smesso di trovarlo triste. Quasi.",
		"La gente incontrata in viaggio è come le pagine di un libro altrui. Ne leggo una riga e lo restituisco.",
		"Tanti sconosciuti, ognuno diretto in un posto che non saprò mai. Ci si sfiora come barche senza lanterna.",
	},
	["muse.w04.009"] = {
		"Bene. Avanti, allora. Le strade non si percorrono da sole.",
		"Su. Niente si è mai avvicinato a forza di guardarlo.",
		"In piedi e via. La distanza non si accorcia per buona educazione.",
	},
	["muse.w04.010"] = {
		"Ogni mappa che ho avuto l'ha disegnata qualcuno che non ha mai dovuto percorrerla.",
		"Le mappe sono bellissime. Piatte, asciutte, e lì sopra niente ti morde.",
	},
	["muse.w04.011"] = {
		"Dopo l'ultima collina ce n'è sempre un'altra. Spero che resti vero per sempre.",
		"Il mondo tiene un orizzonte di riserva dietro ogni orizzonte. Meglio così: odierei finirli.",
	},
	["muse.w04.012"] = {
		"Trova un passo che potresti tenere tutto il giorno, e tienilo. È quasi tutto quello che so sul viaggiare.",
		"Mai il passo più svelto. Quello che reggi fino all'arrivo. Il resto sono dettagli.",
	},
	["muse.w04.017"] = {
		"si tira lo zaino più in alto sulla schiena e ascolta che cosa tintinna.",
		"sposta il peso dello zaino da una spalla all'altra, aggrottando la fronte per l'equilibrio.",
		"si tasta le tasche una dopo l'altra, come fa chi sa benissimo cosa c'è dentro.",
	},
	["muse.w04.022"] = {
		"Niente di quello che cucino in viaggio sa di altro che fumo e fretta.",
		"Il cibo di strada ha un solo sapore, qualunque cosa finisca in pentola: fumo, con un retrogusto di stanchezza.",
	},
	["muse.w04.025"] = {
		"Mangia quando puoi, bevi quando puoi, siediti quando puoi. Il resto conta meno di quanto si dica.",
		"Prima regola del viaggio: mai rinunciare all'acqua pulita. Seconda regola: vedi la prima.",
	},
	["muse.w04.026"] = {
		"spezza una crosta in due, valuta le metà e comincia dalla più grande.",
		"ripesca un tozzo di pane da una tasca, lo esamina a lungo e lo mangia lo stesso.",
		"mastica qualcosa di coriaceo con cupa ostinazione, la mascella che lavora come una macina.",
	},
	["muse.w04.030"] = {
		"soppesa la borsa in una mano, sospira e la rimette al suo posto.",
		"si versa qualche moneta nel palmo, le guarda come si guarda chi ha tradito la fiducia, e le rimette via.",
	},
	["muse.w04.044"] = {
		"si ferma a metà passo e ascolta, la testa piegata di lato, finché il momento non passa.",
		"si immobilizza per un respiro, gli occhi che frugano intorno, poi lascia andare piano il fiato.",
		"si ferma, ascolta qualcosa che sembra sentire solo {g:lui|lei}, e lascia perdere.",
	},
	["muse.w04.047"] = {
		"si sfiora il petto con due dita, un piccolo gesto privato che ha un senso solo per {g:lui|lei}.",
		"traccia un segno rapido e minuto all'altezza del cuore, troppo piccolo perché altri lo capiscano.",
	},
	["muse.w04.054"] = {
		"fa ruotare le spalle finché qualcosa dentro non scrocchia con soddisfazione.",
		"si stira con una smorfia, saggiando ogni articolazione come per contare cosa funziona ancora.",
		"fa girare piano un polso indolenzito, la mascella serrata.",
	},
	["muse.w04.057"] = {
		"Ogni sconosciuto porta una storia più pesante del suo zaino. Posso solo provare a indovinarla.",
		"Tutti quelli che incrocio hanno un posto dove andare e qualcuno a cui pensare. Fa sentire piccoli, a lasciarlo fare.",
	},
	["muse.w04.058"] = {
		"Per strada, un cenno a tutti. Metà ricambiano, e l'altra metà te la ricordi.",
		"Un cenno del capo non costa niente. Ne regalo a chiunque, e qualcuno me lo ricambia.",
	},
	["muse.w04.081"] = {
		"Non mi sono {g:perso|persa}. Sto esplorando a fondo la direzione sbagliata.",
		"Smarrimento? No. Sto facendo un rilievo accuratissimo del posto dove non dovrei essere.",
		"So benissimo dove sono. È tutto il resto che è sparito.",
	},
	["muse.w04.119"] = {
		"La buona compagnia vale una deviazione. La cattiva ne vale due.",
		"Per una buona compagnia allungo la strada di un miglio. Per evitarne una cattiva, di due.",
	},
	["muse.w04.126"] = {
		"tamburella le dita sulla cintura, tenendo il tempo di una musica che sente solo {g:lui|lei}.",
		"batte un ritmo sulla coscia, dietro a una canzone che non arriva mai fino alle labbra.",
	},
	["muse.w04.127"] = {
		"rigira tra le dita qualcosa di piccolo, senza guardarlo.",
		"fissa il vuoto per un po', il pollice che scorre piano lungo una cinghia.",
		"tormenta distrattamente un filo scucito, con lo sguardo lontanissimo.",
	},
	["muse.w04.128"] = {
		"inspira a lungo dal naso ed espira piano, come chi posa qualcosa a terra.",
		"butta fuori il fiato con forza, e le spalle scendono di un dito.",
		"prende un respiro profondo e lo trattiene un attimo prima di lasciarlo andare.",
	},
	["muse.w04.129"] = {
		"mormora un elenco a mezza voce, spuntando le voci sulle dita.",
		"conta qualcosa sulle dita, aggrotta la fronte e ricomincia da capo.",
	},
	["muse.w04.130"] = {
		"si raschia qualcosa di sgradevole dalla suola di uno stivale, senza guardare troppo da vicino cosa sia.",
		"esamina la suola di uno stivale, ci trova un buco nuovo e lo guarda con aria tradita.",
		"solleva uno stivale, ne valuta le condizioni e lo rimette giù con un grugnito rassegnato.",
	},
	["muse.w04.131"] = {
		"resta in silenzio a lungo, come se ascoltasse qualcosa di molto lontano.",
		"tace, e il silenzio sembra fatto apposta per {g:lui|lei}.",
		"lascia che le voci nella testa si spengano, e si tiene la quiete che resta.",
	},
	["muse.w04.132"] = {
		"borbotta qualcosa di irripetibile all'indirizzo di nessuno in particolare, e sembra stare meglio.",
		"rivolge al mondo intero una parolaccia breve, e pare dirla con affetto.",
	},
	["muse.w04.133"] = {
		"sfiora l'arma senza guardarla, solo per accertarsi che sia dove deve stare.",
		"posa un attimo la mano sull'arma, come certi toccano lo stipite di una porta per buona sorte.",
		"controlla a tentoni che tutto ciò che deve essere a portata di mano lo sia davvero.",
	},
	["muse.w04.134"] = {
		"tace a lungo, con l'aria di chi rilegge una vecchia lettera che vede solo {g:lui|lei}.",
		"si raccoglie in sé per un po', come se ripercorresse una strada che ricorda solo {g:lui|lei}.",
	},
	["muse.w04.135"] = {
		"si annusa una manica, fa una smorfia e abbassa visibilmente le proprie pretese.",
		"sente il proprio odore, trasale e mantiene un contegno di grande dignità.",
	},
	["muse.w04.136"] = {
		"si siede un momento, con il sospiro profondo di chi se l'è guadagnato.",
		"si cala giù per un breve riposo, con le articolazioni che protestano fino in fondo.",
		"si concede un po' di riposo, le gambe allungate e gli stivali incrociati alle caviglie.",
	},
	["muse.w04.137"] = {
		"armeggia con una fibbia testarda, canticchiando stonato, finché quella non si arrende.",
		"ingaggia una breve lotta con una cinghia attorcigliata, e la vince di misura.",
		"tira un nodo che non vuole saperne di sciogliersi, lo rimprovera e ci prova con i denti.",
	},
	["muse.w04.138"] = {
		"piega le dita una per una, come per verificare che rispondano ancora tutte.",
		"apre e chiude piano le mani, guardandole come fossero quelle di un amico.",
	},
	["muse.w04.139"] = {
		"gira lentamente su se {g:stesso|stessa}, prendendo le misure a tutto quello che ha intorno.",
		"si guarda attorno con l'attenzione senza fretta di chi è abituato ai posti sconosciuti.",
		"fa l'inventario di ciò che ha intorno con un'unica occhiata lunga e paziente.",
	},
	["muse.w04.144"] = {
		"si concede un momento senza alcuna fretta, come se il mondo avesse accettato di aspettare.",
		"lascia cadere le spalle e respira, e basta, senza nessuna urgenza di essere altrove.",
	},
	["muse.w04.148"] = {
		"Di strada ce n'è ancora tanta. Anche di me. Vediamo chi finisce prima.",
		"Ancora molta strada. Bene. Nemmeno io ho finito.",
		"La strada non ha chiuso i conti con me, e io non li ho chiusi con lei.",
	},
	["muse.w04.150"] = {
		"Buona fortuna a chiunque stia andando dove non vorrebbe. Conosco la sensazione.",
		"A tutti quelli che sono in viaggio in questo momento: stivali sani e borsa ben stretta.",
	},
	["muse.w04.151"] = {
		"Alla strada che mi aspetta, e a tutti quelli che l'hanno consumata prima di me.",
		"I miei omaggi alle miglia che ho alle spalle. Sono state oneste, se non gentili.",
		"A chi ha camminato per primo su questo mondo, lasciando il sentiero a tutti gli altri.",
	},
	["band.b60.muse.w10.001"] = {
		"Ogni strada che esce da un primo villaggio ora mi sembra corta. Non è la strada ad essersi accorciata.",
		"C'è stato un tempo in cui una sola collina valeva una giornata di marcia. Le colline sono rimaste quelle. Le gambe no.",
		"Le prime strade della mia vita sembravano infinite. A ripensarci, erano lunghe quanto una buona litigata.",
	},
	["band.b60.muse.w10.002"] = {
		"cammina senza fretta, l'equipaggiamento consumato su ogni spigolo, con l'aria di chi la strada ha smesso di mettere alla prova.",
		"sistema una cinghia già sistemata mille volte, senza bisogno di guardarla.",
		"controlla una a una fibbie e cuciture, il lento inventario di chi ha imparato quanto costa una sola allentata.",
	},
	["band.b60.muse.w10.003"] = {
		"Prima o poi, a quest'altezza, ogni strada porta alle Plaguelands. Chi le percorre, dopo, ne parla poco.",
		"Nelle Plaguelands la forza scopre quanto vale. Il Flagello non smette mai di chiederlo.",
		"Su a nord è la terra stessa a essere malata, e l'Argent Dawn ci tiene una cappella con la testardaggine e poco altro. La testardaggine la capisco.",
	},
	["band.b60.muse.w10.004"] = {
		"Ormai metà delle mie monete va in riparazioni. Essere forti è soprattutto un modo costoso di farsi colpire da cose più grosse.",
		"In Blackrock c'è un paio di guanti che porta il mio nome. Devo solo convincerne il proprietario attuale.",
		"I riparatori, ovunque, sembrano felici di vedermi. Non è fama. È un cliente abituale.",
	},
	["band.b60.muse.w10.005"] = {
		"La forza è un debito. Il mondo mi ha prestato anni duri per costruirla, e si aspetta di essere ripagato allo stesso modo.",
		"Non ha senso essere così forti solo per sé. Uno scudo dietro cui non si ripara nessuno è soltanto una piastra pesante.",
		"Qualunque cosa io sia {g:diventato|diventata}, dovrebbe stare fra qualcosa di terribile e qualcuno che non può farlo.",
	},
	["band.b60.muse.w10.006"] = {
		"Certi giorni il corpo elenca ogni strada che ha percorso, un dolore dopo l'altro, e pretende che io ascolti.",
		"I principianti si stancano. Questa è un'altra cosa: la stanchezza di sapere esattamente quanto resta da fare.",
		"Potrei riposarmi. Nessuno me ne farebbe una colpa. È proprio per questo che è così difficile.",
	},
	["band.b60.muse.w10.007"] = {
		"Se sei all'inizio: compra bende prima di qualunque cosa luccichi. Fra una settimana mi ringrazierai.",
		"Prima lezione, gratis: la cosa che sembra innocua di solito è quella che morde.",
		"Un consiglio a chi comincia: scappa prima di quanto l'orgoglio vorrebbe. L'orgoglio guarisce più piano dei lividi.",
	},
	["band.b60.muse.w10.008"] = {
		"Gente che non ho mai visto riconosce la mia faccia. Non so se mi piace essere una storia che raccontano senza di me.",
		"Gli sconosciuti mi salutano come se avessimo diviso un fuoco da campo. Le voci viaggiano più lontano di quanto abbia mai fatto io.",
		"Il mio nome entra in ogni città prima di me, ormai. Passo metà del tempo a rincorrerlo.",
	},
	["band.b60.muse.w10.009"] = {
		"Gli stormi dei draghi si stanno muovendo. Il nero dentro la montagna, il verde ai margini dei grandi alberi, il blu sopra le rovine di Azshara. Qualunque cosa aspettino, non siamo noi.",
		"Un tempo i draghi erano una storia per bambini. A questo punto della strada sono una voce nell'elenco delle cose a cui prepararsi.",
		"Ogni stormo di draghi pare avere i suoi affari in questo mondo, e nessuno ci ha chiesto un parere.",
	},
	["band.b60.muse.w10.010"] = {
		"Tutti parlano del Molten Core come di una taverna dietro l'angolo. È un vulcano. Pieno di fuoco. Apposta.",
		"Vogliono quaranta persone che entrino in una montagna di fuoco a combattere il suo padrone. Quaranta. Io non riesco a metterne d'accordo quattro sul pranzo.",
		"La tana di Onyxia, il Molten Core, la città dei troll a Stranglethorn... Ogni tavolo di taverna ha un piano. Pochi hanno una data.",
	},
	["band.b60.muse.w10.011"] = {
		"Ricordo la paura della prima cosa che mi abbia mai ringhiato contro. Non la paura in sé, che è sparita, ma quanto era vera.",
		"Le prime paure erano piccole e oneste. Quelle che porto adesso sono più grandi e molto meglio vestite.",
		"Quello che mi spaventava all'inizio oggi mi farebbe a malapena girare la testa. Non so se sia soltanto una buona notizia.",
	},
	["band.b60.muse.w10.012"] = {
		"Blackrock Mountain contiene tre guerre in una: i Dark Iron sotto, la Dark Horde sopra, i draghi sopra entrambi. Nessuno con un po' di giudizio ci entra da solo, il che la dice lunga su chi ci entra.",
		"Quella montagna nelle Burning Steppes è il genere di posto in cui la gente scrive le sue lettere prima di entrare.",
		"Dentro Blackrock il caldo viene dalla pietra, l'odio da tutti quanti e il bottino, se arriva, arriva per ultimo.",
	},
	["band.b60.muse.w10.013"] = {
		"Silithus è sabbia, insetti grandi come carri e un muro che i kaldorei e i draghi sigillarono mille anni fa. La gente continua comunque ad avvicinarsi a quel muro.",
		"Cenarion Hold sorveglia un deserto che ronza. Sotto la sabbia qualcosa sta contando, e non conta a nostro favore.",
		"Il Twilight's Hammer si accampa a Silithus, gli alveari scavano lì sotto e le porte di Ahn'Qiraj restano chiuse. Per ora, che è la frase meno rassicurante che conosca.",
	},
	["band.b60.muse.w10.014"] = {
		"Ora la gente mi chiede cose vere. Non 'portami dieci pelli', ma 'riesci a fermarlo?'. Sto ancora imparando a dire di sì senza sussultare.",
		"Quando qualcuno chiede aiuto, oggi, mi guarda come se chiedere fosse la parte difficile. Per lui lo era.",
		"Chi ti assolda e chi ti chiede aiuto non sono la stessa cosa. Al primo devi il lavoro, al secondo devi la persona.",
	},
	["band.b60.muse.w10.015"] = {
		"Il Flagello mandi pure quello che vuole. Qualcuno deve affrontarlo, e io ho finito le ragioni per cui quel qualcuno non dovrei essere io.",
		"In questo mondo ci sono cose peggiori di me. Intendo trovarle prima che trovino qualcun altro.",
		"Il mondo è pieno di cose che si fermano solo se qualcuno le ferma. Va bene. È questo, il lavoro.",
	},
	["band.b60.muse.w10.016"] = {
		"dà un'occhiata a uno zaino pieno di cose che nessun principiante riconoscerebbe, e di qualcuna che nessun principiante dovrebbe toccare.",
		"conta le monete nella borsa, fa a mente il conto delle riparazioni, aggrotta la fronte e ricomincia a contare.",
		"si stiracchia finché qualcosa in una spalla risponde con uno schiocco, il suono di un lungo servizio.",
	},
	["band.b60.muse.w10.017"] = {
		"A Caer Darrow insegnano la negromanzia come un mestiere, con lezioni e maestri. È questo che non riesco a togliermi di dosso: quanto sia tutto ordinato.",
		"Stratholme è una città a cui nessuno ha lasciato finire di morire. Il Flagello ne tiene una metà, la Scarlet Crusade l'altra, e nessuno dei due la lascia in pace.",
		"Scholomance, Stratholme: nomi che i giovani avventurieri sussurrano per sembrare coraggiosi. Io ormai li pronuncio ad alta voce, ed è peggio.",
	},
	["band.b60.muse.w10.018"] = {
		"Gloria è una parola rumorosa per qualcosa che somiglia soprattutto alla pazienza e ai conti del fabbro.",
		"Le canzoni lo fanno sembrare un unico grande giorno. Sono diecimila giorni qualunque, quasi tutti nel fango.",
		"Nessuno scrive ballate sulla centesima discesa nello stesso dungeon. Eppure il lavoro vero sta proprio lì.",
	},
	["band.b60.muse.w10.019"] = {
		"Qualcuno va verso Blackrock? Sono di buona compagnia, e di compagnia migliore quando arrivano i draghi.",
		"Se a qualcuno serve un elemento in più per Blackrock Spire, ho tempo, provviste e un pessimo istinto di sopravvivenza.",
		"Cerco qualche persona salda per le Plaguelands. Nervi obbligatori, eroismi facoltativi.",
	},
	["band.b60.muse.w10.020"] = {
		"A quest'altezza sono meno quelli che mi camminano accanto. Non è solitudine, esattamente. È silenzio.",
		"Quasi tutte le facce delle prime strade hanno preso la loro via, tempo fa. Auguro loro ogni bene, ovunque la strada li abbia lasciati.",
		"La forza sfoltisce la compagnia. Non lo fa apposta: è solo che le strade si fanno più strette.",
	},
	["band.b60.muse.w10.021"] = {
		"Ogni luogo tranquillo ormai mi sembra una terra da principianti. Campi in pace, guai piccoli e qualcuno appena partito, convinto che sia il mondo intero.",
		"Le terre dolci mi piacciono più di quando erano tutto ciò che riuscivo a reggere. Bisogna aver visto le Plaguelands per amare davvero un prato qualunque.",
		"Gli angoli più morbidi del mondo sono quelli dove tutti cominciano. Mi fa piacere che esistano, e che qualcuno li tenga morbidi.",
	},
	["band.b60.muse.w10.022"] = {
		"Rend Blackhand siede nella Spire a giocare al capoguerra con un guinzaglio di drago al collo. Qualcuno dovrebbe dirgli che figura ci fa.",
		"I nani di Thaurissan continuano a scavare sotto la montagna, verso un padrone fatto di fuoco. C'è chi non impara mai da che parte sta il cielo.",
		"Ogni orrore del mondo ha una corte di gente che ha scelto di servirlo. Sono quelli che non riesco a perdonare.",
	},
	["band.b60.muse.w10.023"] = {
		"La cosa migliore che la lunga strada mi ha insegnato è quando non combattere. È stata la più lunga da imparare ed è quella che uso di più.",
		"L'esperienza è soprattutto un elenco di errori che non ho più tempo di commettere.",
		"Quello che so adesso starebbe in una lettera breve. Per scriverla mi c'è voluta tutta la strada.",
	},
	["band.b60.muse.w10.024"] = {
		"Si parla di una necropoli sospesa sopra le Plaguelands, una fortezza dei morti che galleggia nell'aria. Riderei, se l'Argent Dawn non fosse così silenziosa al riguardo.",
		"Il Lich King è lontano, dicono, oltre il mare, nel nord ghiacciato. Quel lontano ha uno strano modo di arrivare fin qui.",
		"I padroni del Flagello non mettono mai piede sul campo di persona. È questo a spaventarmi: chi muove i pezzi può permettersi di aspettare.",
	},
	["band.b60.muse.w10.025"] = {
		"Quando i bambini mi chiedono se ho mai combattuto un drago, rispondo 'non prima di colazione'. Così restano col dubbio.",
		"I più giovani pensano che io sappia tutto. Li lascio fare, finché non mi chiedono la strada.",
		"A quanto pare adesso sono qualcuno da ammirare. Cercherò di non inciampare mentre guardano.",
	},
	["band.b60.muse.w10.026"] = {
		"Ogni strada fino a quest'altezza è costeggiata da chi non ce l'ha fatta. La maggior parte non l'ho conosciuta. Ci penso lo stesso.",
		"La forza è in parte fortuna rimasta senza nome. Cerco di ricordarlo quando passo accanto ai tumuli lungo la via.",
		"Tanti più coraggiosi di me si sono fermati lungo la strada. Il fatto che io sia qui non è un giudizio su di loro.",
	},
	["band.b60.muse.w10.027"] = {
		"A Everlook i goblin vendono bevande calde a prezzi che dovrebbero essere un reato, e a Winterspring nessuno protesta. È così che capisci di essere davvero ai margini.",
		"Ai bordi della mappa abitano i guai interessanti: Winterspring, Silithus, le Plaguelands. Il centro del mondo è già stato messo in ordine.",
		"A questo punto gli angoli più remoti mi sembrano più vicini delle capitali. Conosco la strada per Everlook meglio di quella per un sarto decente.",
	},
	["band.b60.muse.w10.028"] = {
		"L'Argent Dawn vuole pietre del Flagello, i Timbermaw vogliono perline, la Thorium Brotherhood vuole minerale. Avere la fiducia degli altri, a quanto pare, è una commissione a tempo pieno.",
		"La reputazione si costruisce come un muro: una pietra noiosa dopo l'altra, e nessuno se ne accorge finché non regge.",
		"Ogni fazione che conta vuole prove, e le prove arrivano a sacchi. Di sacchi ne ho portati parecchi.",
	},
	["band.b60.muse.w10.029"] = {
		"sta ritto con la calma di una lama temprata da tempo, senza più niente da dimostrare e con tutto ancora da fare.",
		"alza lo sguardo senza fretta, come se prendesse le misure al mondo intero per un lavoro che resta da fare.",
		"espira piano, e tutta la lunga strada sembra posarsi sulle sue spalle e restarci, portata bene.",
	},
	["band.b60.muse.w10.030"] = {
		"Se tutta questa forza finisce in una locanda, a raccontare storie davanti a un boccale, l'avrò sprecata. C'è ancora lavoro.",
		"Quando sei debole, lo scopo è facile: diventare più forte. Adesso devo sceglierne uno, e nessuno te lo consegna.",
		"Il mondo non ha bisogno di un altro eroe. Ha bisogno di gente che continui a presentarsi quando le canzoni sono finite. Questo lo so fare.",
	},
	["band.b60.muse.w10.031"] = {
		"Tutto quello che indosso l'ho strappato a qualcosa che non voleva cederlo. La moda è un lavoro faticoso.",
		"Mi chiedono dove ho preso questi stivali. La risposta onesta è 'da qualcuno a cui non servivano più', e di solito la conversazione finisce lì.",
		"Niente di quello che indosso è coordinato, ma ogni pezzo è sopravvissuto a qualcosa. Anche questo è uno stile.",
	},
	["band.b60.muse.w10.032"] = {
		"Essere in cima significa solo che i pericoli rimasti sono quelli che aspettavano qualcuno come me.",
		"Ormai sono abbastanza forte da farmi notare dalle cose che contano. Non so se sia il complimento che sembra.",
		"Nel mondo ordinario non c'è più molto che possa farmi male. Ma è oltre l'ordinario che sto andando, comunque.",
	},
	["faction.alliance.muse.w10.001"] = {
		"La lingua comune è quella in cui commerciamo, marciamo e battibecchiamo. Ma mezza Alleanza conta, impreca e sogna in un'altra.",
		"Chiedi la strada in lingua comune a un nano, a uno gnomo e a un elfo: tre accenti e una strada sola. È l'Alleanza che funziona come deve.",
		"La lingua comune per gli ordini, quella di casa per le imprecazioni. In qualunque accampamento dell'Alleanza capisci chi ha sbattuto un piede dalla lingua in cui impreca subito dopo.",
	},
	["faction.alliance.muse.w10.002"] = {
		"I tagliapietre che ricostruirono Stormwind mandarono il conto ai nobili e in cambio ebbero il silenzio. Adesso la strada di Westfall riscuote da tutta l'Alleanza, con le maschere rosse.",
		"Chiunque dell'Alleanza vada a Stormwind passa prima per Westfall, e vede che faccia ha un debito non pagato quando impara a impugnare un coltello.",
		"Per un nano la paga di un muratore è sacra. I nobili di Stormwind l'hanno trovata trattabile, e i Defias da allora non hanno più smesso di trattare.",
	},
	["faction.alliance.muse.w10.003"] = {
		"Un marinaio a Menethil giurava che la nave di re Varian non è mai arrivata a Theramore. Una guardia di Stormwind giurava che il re la nave non l'ha mai raggiunta. Tutti d'accordo che è sparito; nessuno su dove.",
		"Un ambulante dà la colpa ai pirati, un sacerdote all'Orda, un ubriaco di Lakeshire ai nobili. Ogni storia sul re scomparso racconta più di chi la racconta che del re.",
		"Ogni taverna dell'Alleanza ha la sua versione di dove sia finito il re. Ho smesso di collezionarle: nessuna ha un'ultima pagina felice.",
	},
	["faction.alliance.muse.w10.004"] = {
		"Nella Stormwind Keep un ragazzo siede sotto una corona troppo grande per lui, e soldati di cinque popoli obbediscono in suo nome. Il peso lo porta Bolvar Fordragon; al ragazzo resta il nome.",
		"Sulla carta l'Alleanza risponde a un re bambino e a un reggente stanco. Spero che Bolvar Fordragon riesca a dormire filato almeno una volta l'anno, e che il ragazzo possa fare il ragazzo, ogni tanto.",
	},
	["faction.alliance.muse.w10.005"] = {
		"La grande forgia di Ironforge non si è mai raffreddata a memoria d'uomo, e la memoria dei nani è lunga. Qualunque cosa perda l'Alleanza, quel fuoco continua ad ardere sotto la montagna.",
		"Metà dell'acciaio che porta le nostre insegne è stato colato sotto una sola montagna. Chiunque siamo, un nano ha messo mano a tenerci interi.",
	},
	["faction.alliance.muse.w10.006"] = {
		"A Ironforge abbassano la voce quando parlano della figlia del re. Rapita dai Dark Iron, dice qualcuno; andata da loro di sua volontà, dicono altri. Magni Bronzebeard non dice niente.",
		"Un re che dissotterra il passato del mondo intero, e non riesce a tirar fuori sua figlia da sotto Blackrock. Nemmeno i muri spessi di Ironforge impediscono a questa storia di rimbombare.",
	},
	["faction.alliance.muse.w10.007"] = {
		"Un tempo Magni aveva due fratelli al suo fianco. Uno gira il mondo per la Explorers' League; l'altro partì verso nord con un principe di Lordaeron, e il nord se l'è tenuto.",
		"Alla casa reale di Ironforge mancano fratelli: Brann a scavare chissà dove, Muradin perso tra i ghiacci con il principe che era andato ad aiutare. Il più vecchio amico dell'Alleanza ha pagato la sua parte.",
	},
	["faction.alliance.muse.w10.008"] = {
		"Darnassus sta su un albero oltre il mare, lontana dal resto dell'Alleanza quanto può esserlo una capitale che manda ancora soldati. Certi giorni quella distanza sembra saggezza.",
		"Chiedi a un umano quanto dista Darnassus e ti dirà «una traversata». Chiedilo a un elfo della notte e ti dirà «quanto basta».",
		"Gli elfi della notte si sono uniti a noi tardi, e tengono la loro città oltre l'acqua, in cima a un albero. Si può essere buoni alleati e preferire comunque la propria quiete.",
	},
	["faction.alliance.muse.w10.009"] = {
		"Le Sentinelle difendono Ashenvale dai Warsong quasi da sole. Quando l'Alleanza parla della sua guerra con l'Orda, gli elfi potrebbero spiegarle due cose sul prezzo del legname.",
		"Ogni ascia dei Warsong ad Ashenvale morde un albero che qualche Sentinella ha giurato di proteggere. Il resto dell'Alleanza lo legge nei rapporti; gli elfi lo sentono nel legno.",
	},
	["faction.alliance.muse.w10.010"] = {
		"Qualche druido mormora che Teldrassil sia stato piantato senza la benedizione dei vecchi poteri. La capitale più giovane dell'Alleanza, e perfino la sua gente discute delle radici.",
		"Un grande albero cresciuto in fretta, dopo che un altro grande albero era andato perduto. Gli elfi la chiamano speranza. Ogni tanto un druido guarda le radici e tace, e quel silenzio pesa di più.",
	},
	["faction.alliance.muse.w10.011"] = {
		"Chiedi a uno gnomo che cosa fece l'Alleanza quando cadde Gnomeregan: ti risponde con un gran sorriso e cambia discorso. Il sorriso basta.",
		"Gli gnomi hanno perso una città intera e continuano ad aggiustare i congegni di tutti gli altri. Se l'Alleanza marcerà mai su Gnomeregan, la prima fila gliela deve.",
	},
	["faction.alliance.muse.w10.012"] = {
		"Lady Proudmoore mantiene una tregua con il Capoguerra al di là dell'acqua. C'è chi nell'Alleanza la chiama politica e chi un tradimento in attesa di una data. Theramore intanto tiene aperti i cancelli.",
		"Theramore parla con Orgrimmar; Stormwind no. L'Alleanza ha più di un'idea di pace, e ognuna viene con le sue mura.",
	},
	["faction.alliance.muse.w10.013"] = {
		"Diciamo «la guerra con l'Orda» come se fosse una sola. Ad Ashenvale è legname, a Hillsbrad sono campi, nell'Arathi una miniera e una fucina. Ovunque, è il fratello di qualcuno.",
		"La guerra con l'Orda non ha un fronte, solo steccati: un crinale a Hillsbrad, un campo di taglialegna ad Ashenvale, un incrocio a Stranglethorn. Impari dove corrono gli steccati guardando dove stanno le tombe.",
	},
	["faction.alliance.muse.w10.014"] = {
		"L'Alleanza discute di Westfall e di Ashenvale mentre i morti si tengono tutto il nord. Certi giorni penso che il Flagello sia l'unico a non distrarsi.",
		"In ogni consiglio dell'Alleanza c'è una sedia per la questione dell'Orda, una per i Defias, una per la città degli gnomi. Al Flagello la sedia non è mai servita: ha il nord.",
	},
	["faction.alliance.muse.w10.015"] = {
		"Dietro la prima Alleanza c'erano sette regni umani, più i nani e gli elfi. Conta le bandiere di quell'elenco che sventolano ancora: ti avanzano dita.",
		"Lordaeron caduta, Alterac venduta, Gilneas murata, Stromgarde in rovina, Dalaran chiusa per anni sotto una cupola. La prima Alleanza non ha perso una guerra: ha perso i suoi membri uno alla volta.",
	},
	["faction.alliance.muse.w10.016"] = {
		"A Light's Hope l'Argent Dawn accoglie chiunque sia disposto a opporsi ai morti, Alleanza e Orda allo stesso modo. Il Flagello è riuscito dove nessun re ce l'ha fatta: ha fatto dividere una cappella alle due parti.",
		"Nelle Plaguelands un soldato dell'Alleanza e uno dell'Orda possono fare la guardia sullo stesso muro, sotto l'Argent Dawn. Nessuno la chiama pace. Ma nessuno la chiama nemmeno guerra.",
	},
	["faction.alliance.muse.w10.017"] = {
		"Nell'Alterac i nani Stormpike scavano per i loro diritti e i Frostwolf difendono l'unica casa che hanno. Ciascuno ha le sue ragioni, ed è proprio per questo che la valle non resta mai tranquilla.",
		"La Stormpike Guard chiama volontari, e l'Alleanza li manda su, tra le montagne dell'Alterac. I Frostwolf c'erano prima; i nani ci sono arrivati con un documento firmato. Lassù i documenti non li legge nessuno.",
	},
	["faction.alliance.muse.w10.018"] = {
		"Le Silverwing Sentinels tengono una gola dove i Warsong hanno abbattuto la foresta. Una bandiera va da una parte, una dall'altra, e gli alberi non hanno mai voce in capitolo.",
		"Warsong Gulch: l'Alleanza porta via la loro bandiera, l'Orda porta via la nostra. Sembra un gioco finché non hai visto i ceppi.",
	},
	["faction.alliance.muse.w10.019"] = {
		"La League of Arathor combatte i Defilers per una fattoria, una miniera, un mulino, una stalla e una fucina. Su quelle stesse colline sono nati regni per molto meno. E per molto meno si sono persi.",
		"Le colline dell'Arathi furono la culla del primo impero umano. Adesso l'Alleanza e l'Orda fanno a gara per le stalle e il mulino di una conca, e le pietre consumate stanno a guardare.",
	},
	["faction.alliance.muse.w10.020"] = {
		"Nelle città i campi di battaglia li chiamano gloria. Da vicino sono una lite con l'Orda che nessuno ha l'autorità di chiudere.",
		"Medaglie, marchi d'onore, un cenno da un generale. Tutto per tenere un campo che l'Orda si riprenderà entro la settimana prossima.",
	},
	["faction.alliance.muse.w10.021"] = {
		"La nave tra Menethil e Auberdine è il posto dove l'Alleanza si incontra davvero: nani aggrappati al parapetto, gnomi che cronometrano le onde, elfi che fingono di non avere il mal di mare.",
		"I marinai di Kul Tiras traghettano l'Alleanza da una costa all'altra e nessuno li ringrazia finché la nave non è in ritardo. Allora tutti sanno come si chiamano.",
	},
	["faction.alliance.muse.w10.022"] = {
		"Grifoni a est, ippogrifi a ovest. L'Alleanza non riesce a mettersi d'accordo nemmeno su cosa far volare, e tutti e due ti portano a destinazione.",
		"Piume e becco in ogni caso. Nani ed elfi discutono per un'ora su quale bestia sia migliore, e alle bestie non potrebbe importare di meno.",
	},
	["faction.alliance.muse.w10.023"] = {
		"I Wildhammer stanno nell'Alleanza come una raffica sta in una nave: arrivano quando vogliono, da Aerie Peak, in groppa ai grifoni, urlando. Bisogna dire che di solito arrivano.",
		"Non tutti i nani rispondono a Ironforge. I Wildhammer decidono per conto loro negli Hinterlands e prestano all'Alleanza i loro grifoni, il loro caratteraccio e, quando conta, i loro martelli.",
	},
	["faction.alliance.muse.w10.024"] = {
		"Non tutti i nani stanno con l'Alleanza. I Dark Iron si sono incoronati un imperatore sotto Blackrock, e la ferita tra i clan non si è mai chiusa.",
		"I Dark Iron hanno spezzato il Thandol Span, e la strada tra Ironforge e il sud ha un buco nel mezzo. Sono anni che l'Alleanza getta assi sopra buchi come quello.",
	},
	["faction.alliance.muse.w10.025"] = {
		"Gilneas ha chiuso il cancello, Quel'Thalas se n'è andata, Stromgarde ha preso la sua strada. L'Alleanza ha perso più membri per i musi lunghi che per l'Orda.",
		"Ogni tanto un regno sbatte la porta in faccia all'Alleanza e giura che è per sempre. La porta è ancora sui cardini: l'Alleanza è fatta soprattutto di porte così.",
	},
	["faction.alliance.muse.w10.026"] = {
		"Un tempo l'Alleanza era fatta di corone umane, con nani ed elfi al seguito per la guerra. Questa è più strana: un re bambino, un re nano, un'alta sacerdotessa, un inventore in esilio, degli studiosi venuti dal cielo, e una gran quantità di lettere.",
		"L'Orda ha un solo Capoguerra. Noi abbiamo il reggente di Stormwind, il re di Ironforge, la sacerdotessa di Darnassus, l'inventore di Gnomeregan e gli studiosi di Zephras, e un corriere che non ha mai avuto un giorno libero.",
	},
	["faction.alliance.muse.w10.027"] = {
		"Ogni popolo dell'Alleanza tiene un registro: chi è venuto quando cadevano i cancelli, chi ha mandato una lettera al suo posto. Nessun registro torna, e marciamo insieme lo stesso.",
		"I vecchi debiti tengono unita l'Alleanza meglio dei giuramenti nuovi. I nani ricordano chi combatté per Ironforge, gli umani chi combatté per Stormwind, e tutti ricordano chi non venne.",
	},
	["faction.alliance.muse.w10.028"] = {
		"A Hyjal, raccontano i veterani, orchi, umani ed elfi della notte combatterono spalla a spalla contro la Legione. Poi i fuochi si spensero, e ciascuno riprese le sue vecchie liti.",
		"Una volta, sotto una montagna in fiamme, l'Alleanza e l'Orda combatterono dalla stessa parte. Oggi lo si racconta come una favola, e in un certo senso lo è diventata.",
	},
	["faction.alliance.muse.w10.029"] = {
		"Nethergarde Keep sorveglia, nelle Blasted Lands, un Dark Portal spento da anni. L'Alleanza paga maghi bravi per fissare una rovina, non si sa mai. Lo trovo stranamente rassicurante.",
		"Nella landa rossa una fortezza piena di maghi dell'Alleanza tiene d'occhio un portale che nessuno usa più. È così che si riconosce un popolo che è già stato preso di sorpresa.",
	},
	["faction.alliance.muse.w10.030"] = {
		"In un ufficio di Stormwind un furiere conta frecce per Ashenvale, stivali per l'Arathi e bende per le Plaguelands, chiedendosi chi pagherà. L'Alleanza va avanti grazie a quell'unico impiegato stanco.",
		"Nelle canzoni le guerre le vincono gli eroi, nei registri gli scrivani. L'Alleanza ha più canzoni che scrivani, e si vede.",
	},
	["faction.alliance.muse.w10.031"] = {
		"Gli umani si rivolgono alla Luce, gli elfi della notte a Elune, i nani scavano in cerca dei loro creatori e gli gnomi ricontrollano i conti. A una sepoltura dell'Alleanza, però, chiniamo il capo tutti nello stesso istante.",
		"L'Alleanza non ha un solo credo e non gliene serve uno. Un paladino, una sacerdotessa della luna e un nano con la lanterna possono stare davanti alla stessa tomba e voler dire la stessa cosa.",
	},
	["faction.alliance.muse.w10.032"] = {
		"La Explorers' League dissotterra i segreti più vecchi del mondo e li consegna all'Alleanza come ricordini. Certi ricordini mordono.",
		"Nani armati di pala hanno insegnato all'Alleanza sulla nascita del mondo più di qualunque biblioteca. Soprattutto aprendo cose sigillate per un buon motivo.",
	},
	["faction.alliance.muse.w10.033"] = {
		"L'Alleanza manda la sua gente lontano da dove è nata: nani nelle foreste degli elfi, elfi sulle strade degli umani, gnomi ovunque ci sia un banco da lavoro. La nostalgia è l'unica cosa che abbiamo tutti in comune.",
		"In ogni guarnigione dell'Alleanza c'è qualcuno a cui manca casa: una montagna, una foresta, una città di ingranaggi, un campo di grano, un'isola nel cielo. Mettili insieme e hai tutta l'Alleanza, con il suo mal di casa.",
	},
	["faction.alliance.muse.w10.034"] = {
		"Una cena dell'Alleanza: pane umano, formaggio dei nani, frutta degli elfi e un aggeggio gnomesco che scalda tutto un po' troppo.",
		"Cinque popoli, una sola pentola. Lo stufato non piace a nessuno, tutti lo mangiano: ecco l'Alleanza in una scodella.",
	},
	["faction.alliance.muse.w10.035"] = {
		"Stormwind allinea davanti alla porta eroi di pietra che passarono il Dark Portal e restarono dall'altra parte. L'Alleanza scolpisce statue per chi non può andare a riprendersi.",
		"Passa sotto le statue alla porta di Stormwind e ti senti {g:osservato|osservata}, con gentilezza, da gente che si aspettava di più da noi. Lì cerco di camminare a testa un po' più alta.",
	},
	["faction.alliance.muse.w10.036"] = {
		"L'Alterac vendette la prima Alleanza all'Orda, e adesso le sue rovine appartengono al Syndicate. Il tradimento non finisce mai davvero: cambia solo padrone.",
		"Ogni alleato ha un nome da sputare. Per la prima Alleanza era Perenolde, il signore che aprì i passi all'Orda. L'Alterac non è mai stato perdonato, e le sue colline hanno smesso di chiederlo.",
	},
	["faction.alliance.muse.w10.037"] = {
		"Westfall brucia perché una città non volle pagare; il nord marcisce perché un principe non volle fermarsi. Le ferite peggiori dell'Alleanza le ha inferte la sua stessa mano.",
		"Guarda bene i nemici dell'Alleanza e troverai facce note: muratori non pagati, un principe perduto, nobili che vendettero un passo. L'Orda è l'unico nemico che non è cresciuto in casa nostra.",
	},
	["faction.alliance.muse.w10.038"] = {
		"conta sulle dita le capitali dell'Alleanza, esita su Gnomeregan e la conta lo stesso.",
		"spunta Stormwind, Ironforge e Darnassus su tre dita, ne alza una quarta per Gnomeregan e la tiene su un attimo più delle altre.",
	},
	["faction.alliance.muse.w10.039"] = {
		"borbotta un pensiero in lingua comune, aggrotta la fronte e lo riprova sottovoce in un'altra lingua, come per vedere quale calzi meglio.",
		"prova qualche parola cortese nella lingua di un altro popolo dell'Alleanza, storpia l'ultima e decide che andava bene così.",
	},
	["faction.alliance.muse.w10.040"] = {
		"Dite quel che volete dei consigli dell'Alleanza. Quando i morti scesero a sud, quasi tutti i nostri cancelli si aprirono per chi fuggiva davanti a loro.",
		"Con tutte le nostre liti, l'Alleanza ha accolto chi scappava dal Flagello. Ricordatevelo, la prossima volta che i nobili vi annoiano.",
	},
	["faction.alliance.muse.w10.041"] = {
		"A Booty Bay i goblin versano da bere all'Alleanza e all'Orda dallo stesso barile, e sorridono a tutti e due. C'è una lezione lì dentro; solo non so se mi piaccia.",
		"Le città dei goblin vendono corda a noi e corda a loro, e al cappio non importa chi l'ha comprata. L'Alleanza ha bisogno dei goblin e detesta averne bisogno.",
	},
	["faction.alliance.muse.w10.042"] = {
		"Tanti soldati dell'Alleanza sono nati dopo la distruzione del Dark Portal. Per loro la vecchia Orda è una storia, e la nuova è semplicemente la gente sull'altro crinale.",
		"I veterani combattono l'Orda che ricordano. Le reclute combattono quella che hanno davanti. Non sempre sono d'accordo su quale sia peggio.",
	},
	["faction.alliance.muse.w10.043"] = {
		"A Darnassus un piccolo elfo impara la lingua comune da un mercante umano, e le parolacce per prime. L'Alleanza se la caverà.",
		"Un apprendista gnomo insegna a un bambino nano a contare gli ingranaggi, e in cambio impara a imprecare. È così che le alleanze sopravvivono ai trattati.",
	},
	["faction.alliance.muse.w10.044"] = {
		"Stormwind è convinta di guidare l'Alleanza. Ironforge è convinta di pagarla. Darnassus è convinta che nessuna delle due stia facendo attenzione.",
		"Ogni capitale dell'Alleanza è segretamente sicura di essere quella che regge le altre. Hanno tutte un po' ragione, ed è questo il guaio.",
	},
	["faction.alliance.muse.w10.045"] = {
		"I cavalieri della Silver Hand erano l'orgoglio della prima Alleanza. Ora l'ordine è disperso: chi con l'Argent Dawn, chi nella follia della Scarlet Crusade, e pochi ancora in ginocchio nella cattedrale di Stormwind.",
		"I paladini dell'Alleanza giurano ancora sulla Luce, ma l'ordine che li formò si è spezzato insieme a Lordaeron. Ognuno ne porta un frammento, nessuno l'intero.",
	},
	["faction.alliance.muse.w10.046"] = {
		"Popoli diversi, dèi diversi, una sola linea. Tenetela.",
		"L'Alleanza non è mai stata un solo popolo. È una promessa di restare uniti, e io la mia parte intendo mantenerla.",
	},
	["faction.horde.muse.w10.001"] = {
		"Cinque popoli, cinque modi di pregare, una sola lingua per dare ordini. L'orchesco è l'unica cosa che tutta l'Orda ha in comune, e anche quella ognuno la pronuncia a modo suo.",
		"I tauren lo brontolano, i troll lo strascicano, i Reietti lo raschiano, gli orchi lo abbaiano. Eppure nell'Orda gli ordini li capiscono tutti.",
		"Nell'Orda l'orchesco è la lingua comune, e la lingua madre soltanto degli orchi. Gli altri l'hanno imparato come si impara una strada: percorrendola in compagnia.",
	},
	["faction.horde.muse.w10.002"] = {
		"Thrall avrebbe potuto chiedere terre più verdi. Ha preso il Durotar: polvere rossa, scorpioni, e nessun altro che lo volesse. Un popolo che cerca la pace comincia dove nessuno gli contende il terreno.",
		"Il Durotar è una terra dura, scelta apposta. La terra che nessuno invidia è terra che nessuno viene a prendersi.",
		"Orgrimmar è sorta dove la terra è rossa e l'acqua scarseggia. Il Capoguerra aveva capito che la casa più sicura è quella che nessuno desidera.",
	},
	["faction.horde.muse.w10.003"] = {
		"Cairne Bloodhoof parla piano, e l'Orda ha imparato ad aspettare la fine delle sue frasi. Un popolo che ha fretta ha bisogno di qualcuno che non ne abbia.",
		"Quando il consiglio del Capoguerra alza la voce, si racconta che Cairne lo lasci sfogare e poi pronunci tre parole. Di solito sono le tre giuste.",
	},
	["faction.horde.muse.w10.004"] = {
		"I Darkspear hanno giurato fedeltà all'Orda quando Thrall si rifiutò di salpare lasciandoli ai loro nemici. Vol'jin ha tenuto fede a quel giuramento in ogni stagione difficile. Debiti così tengono insieme un patto meglio di qualunque trattato.",
		"Sen'jin è morto perché la sua tribù potesse seguire il Capoguerra. Vol'jin non lascia che l'Orda lo dimentichi, e non lascia che i Darkspear dimentichino la promessa.",
	},
	["faction.horde.muse.w10.005"] = {
		"I Reietti stanno nell'Orda come un ospite sta vicino alla porta: dentro, benvenuti sulla carta, e sorvegliati. Cairne ha parlato per loro. Non tutti l'hanno ascoltato.",
		"Nell'Orda c'è ancora chi si conta le dita dopo aver stretto la mano a un Reietto. I Reietti se ne accorgono. Hanno la memoria lunga e ben poco da perdere.",
		"I Reietti sono stati accolti nell'Orda con una mano e tenuti a distanza con l'altra. La fiducia arriva, piano, come la sensibilità che torna in un arto intorpidito.",
	},
	["faction.horde.muse.w10.006"] = {
		"Fuori da Undercity nessuno sa bene cosa distillino nei loro tini gli speziali della Royal Apothecary Society. Sylvanas giura che è tutto destinato al Flagello. L'Orda ha scelto di crederle, per ora.",
		"Un'alleata che tiene chiuse a chiave le sue cantine. L'Orda combatte al fianco della Dama Oscura e non fa domande sul vetro verde. Un giorno qualcuno dovrà farle.",
	},
	["faction.horde.muse.w10.007"] = {
		"Il sangue del demone è stato bruciato via dagli orchi solo quando Grom Hellscream è caduto uccidendo Mannoroth. Ogni popolo dell'Orda adesso cammina su quel prezzo, orco o no.",
		"Ogni passo libero dell'Orda è stato comprato a Demon Fall Canyon, con la vita di chi per primo aveva bevuto il dono del demone.",
	},
	["faction.horde.muse.w10.008"] = {
		"Metà dell'unità dell'Orda è appesa a zeppelin goblin che scricchiolano come botti vecchie. Se i goblin alzano il prezzo del biglietto, il Capoguerra si ritroverà una guerra senza nemmeno un nemico in vista.",
		"Orgrimmar, Undercity, Grom'gol: l'Orda sta insieme grazie a palloni di stoffa e corde goblin. Meglio non pensarci, alla prossima traversata.",
		"Un pilota goblin, un pallone rattoppato in quattro colori, e tutto il collegamento dell'Orda fra due continenti. Ammirevole, a modo suo. Terrificante, in tutti gli altri.",
	},
	["faction.horde.muse.w10.009"] = {
		"Orgrimmar ha bisogno di legname e il Durotar non ne fa crescere. Così le asce vanno in Ashenvale, e le Sentinelle escono dagli alberi. Il bisogno da una parte, il lutto dall'altra, e hanno ragione tutti e due.",
		"Ogni trave di Orgrimmar ha dentro un pezzo d'Ashenvale, e il prezzo di una freccia. Non so dire se questo renda la città meno nostra, o la guerra più onesta.",
		"Gli accampamenti Warsong tagliano, la foresta sanguina, gli elfi della notte rispondono. In quella guerra nessuno è il cattivo ai propri occhi.",
	},
	["faction.horde.muse.w10.010"] = {
		"Gli alberi di Ashenvale sono troppo alti per il loro bene. Le Sentinelle non sono d'accordo, e lo spiegano a lungo, con le frecce.",
		"Gli elfi della notte la chiamano foresta sacra. A Splintertree la chiamano la legna del mese prossimo. Qualcuno dovrà pur cedere.",
	},
	["faction.horde.muse.w10.011"] = {
		"Nella vecchia Orda l'onore voleva dire uccidere bene. In questa vuol dire sapere quando non farlo. La seconda cosa è più difficile da insegnare, e nessuno ne è ancora del tutto sicuro.",
		"La nuova Orda tiene la vecchia parola, onore, e cerca di versarci dentro qualcosa di meglio. Certi giorni la parola sa ancora di quello che conteneva prima.",
		"L'onore, come lo intende il Capoguerra, vuol dire che un nemico battuto può andarsene. Nell'Orda c'è chi la chiama debolezza. Non ha mai visto quanto è costata l'altra strada.",
	},
	["faction.horde.muse.w10.012"] = {
		"L'Orda ricorda i campi d'internamento, anche i popoli che non ci sono mai finiti dentro. Un patto è anche questo: portare le cicatrici di un alleato come fossero le proprie.",
		"Qualche Reietto, da vivo, forse ha fatto la guardia ai campi d'internamento. Adesso marcia sotto la stessa bandiera di quelli che sorvegliava. Nell'Orda se ne parla poco.",
	},
	["faction.horde.muse.w10.013"] = {
		"Lok'tar ogar. Vittoria o morte, dicono gli orchi, e il resto dell'Orda ha imparato a dirlo con loro.",
		"Vittoria o morte. Ogni popolo dell'Orda ormai lo dice in orchesco, e lo intende nella propria lingua.",
	},
	["faction.horde.muse.w10.014"] = {
		"L'Orda è una manciata di avamposti tenuti in piedi dalla testardaggine: Kargath, Stonard, Grom'gol, Hammerfall, Tarren Mill. Sulla mappa sembra poca cosa. Sul terreno sembra gente che si rifiuta di andarsene.",
		"Segna gli accampamenti dell'Orda su una mappa dei Regni Orientali e ottieni qualche puntino in terra ostile. Ogni puntino è il fuoco di guardia di qualcuno, e nessuno si spegne.",
		"Ogni avamposto dell'Orda nei Regni Orientali è lontanissimo da Orgrimmar e si comporta come se non lo fosse. Quella testardaggine è metà di ciò che lo tiene in piedi.",
	},
	["faction.horde.muse.w10.015"] = {
		"Il cibo dei troll brucia, quello dei tauren riempie, quello degli orchi si difende, e su quello dei Reietti meglio non fare domande. Un banchetto dell'Orda è un atto di diplomazia.",
		"Nell'Orda, dividere un pasto richiede coraggio. Il piatto di qualcuno finirà sempre per incendiare la lingua di qualcun altro.",
	},
	["faction.horde.muse.w10.016"] = {
		"Il Flagello tiene il nord di Lordaeron, e la volontà del Re dei Lich muove ogni cadavere che ci si trova. L'Orda ha cento litigi con l'Alleanza, e uno solo con i morti che non può permettersi di perdere.",
		"Quando attorno a un fuoco dell'Orda si nominano le Plaguelands, le voci si abbassano. Di qualunque popolo si sia, in quell'esercito non vuole finirci nessuno.",
		"L'Alleanza è una rivale. Il Flagello è una fine. L'Orda conosce la differenza, anche quando le sue voci più forti se ne dimenticano.",
	},
	["faction.horde.muse.w10.017"] = {
		"L'Orda combatte i morti che camminano con l'aiuto di altri morti che camminano. Nessuno l'aveva previsto. La guerra fa alleati più strani di quanti ne oserebbe qualunque consiglio.",
		"Un esercito di morti a nord, un'alleata dei morti a Undercity. La differenza è una volontà propria, e l'Orda ci ha scommesso parecchio.",
	},
	["faction.horde.muse.w10.018"] = {
		"Nella Warsong Gulch gli Outriders combattono perché le asce possano continuare a lavorare in Ashenvale. Una bandiera riportata a casa laggiù è un albero abbattuto da un'altra parte. La guerra è di rado semplice come uno stendardo.",
		"I Warsong Outriders e le Silverwing Sentinels hanno fatto di una gola una lite con le regole. Due bandiere, due basi, e dietro il punteggio un'intera foresta.",
	},
	["faction.horde.muse.w10.019"] = {
		"I Defilers si contendono la miniera, la segheria e le stalle dell'Arathi Basin. La gloria finisce nelle canzoni, il minerale e il legname nei rapporti, e all'Orda servono di più i rapporti.",
		"Nell'Arathi Basin i Defilers affrontano la League of Arathor: i morti del vecchio regno contro i suoi vivi, per campi che qualcuno di loro arava da vivo.",
	},
	["faction.horde.muse.w10.020"] = {
		"Il clan Frostwolf ha conservato le vecchie usanze nell'alta valle dell'Alterac mentre il resto degli orchi stava nei campi. Ora gli Stormpike scavano in quella valle, e tutta l'Orda è invitata a rispondere.",
		"L'Alterac Valley è dei Frostwolf per il diritto più antico che ci sia: ci sono sopravvissuti quando nessuno lo voleva. I nani Stormpike reclamano le stesse colline per le loro miniere.",
	},
	["faction.horde.muse.w10.021"] = {
		"A Theramore una donna umana mantiene col Capoguerra una tregua che metà della sua gente chiamerebbe tradimento. Jaina Proudmoore e Thrall hanno scommesso sulla stessa corda sottile.",
		"La pace con l'Alleanza ha una porta sola, e si apre da Theramore. Jaina Proudmoore si è messa contro suo padre per tenerla socchiusa. L'Orda se lo ricorda, a denti stretti.",
		"Si dice che Thrall e Jaina Proudmoore si scrivano, e che tutti e due tengano le lettere lontane dai loro consigli. È il fronte più silenzioso della guerra, e forse quello che conta di più.",
	},
	["faction.horde.muse.w10.022"] = {
		"L'Alleanza racconta ai suoi bambini che l'Orda se li mangia. L'Orda racconta ai suoi giovani che l'Alleanza si lava troppo spesso. Solo una delle due è una calunnia.",
		"Nelle storie dell'Alleanza siamo i mostri ai margini della mappa. Nelle nostre sono loro quelli che alzano muri e lo chiamano civiltà. Tutte e due le storie andrebbero corrette.",
		"L'Alleanza ha re, consigli e grandi sale di pietra. L'Orda ha un Capoguerra, qualche capotribù e un sacco di urla. Entrambe concludono qualcosa; noi lo facciamo con più rumore.",
	},
	["faction.horde.muse.w10.023"] = {
		"Nell'Orda adesso ci sono giovani guerrieri che non hanno mai visto un campo, una catena o un demone. Combattono per qualcosa in cui sono semplicemente nati. È per questo che i vecchi hanno sanguinato.",
		"Cresce una generazione intera convinta che l'Orda sia sempre stata così: tamburi, consigli, alleati. Lasciamoglielo credere. È il dono migliore che qualcuno potesse farle.",
	},
	["faction.horde.muse.w10.024"] = {
		"L'Orda non ha una fede sola. Gli spiriti per gli orchi, la Madre Terra per i tauren, i loa per i troll, e per i Reietti più che altro domande. Marcia lo stesso. Forse anche questa è una fede.",
		"Chiedi a quattro soldati dell'Orda chi veglia su di loro e avrai quattro risposte e un'alzata di spalle. Nessuno cerca di convincere nessuno. Forse è la regola migliore dell'Orda.",
	},
	["faction.horde.muse.w10.025"] = {
		"L'Orda combatte per l'acqua, il legno e il minerale più che per la gloria. Le terre buone di Kalimdor erano già prese molto prima che arrivassero gli orchi, e il bisogno è un pessimo diplomatico.",
		"La fame ha cominciato più battaglie dell'Orda di quante ne abbia mai cominciate l'orgoglio. L'orgoglio, poi, se ne prende il merito.",
	},
	["faction.horde.muse.w10.026"] = {
		"sistema l'equipaggiamento con la cura sbrigativa di un soldato che ha consumato molte strade dell'Orda.",
		"raddrizza le spalle come se un ufficiale dell'Orda fosse appena passato, anche se non è passato nessuno.",
	},
	["faction.horde.muse.w10.027"] = {
		"borbotta sottovoce qualche parola d'orchesco, come fanno i viaggiatori per non lasciar arrugginire una lingua comune.",
		"canticchia qualche battuta di un'aria di marcia sentita in un accampamento dell'Orda, poi smette di colpo, come {g:colto|colta} in fallo.",
	},
	["faction.horde.muse.w10.028"] = {
		"Un orco, un troll, un tauren, un Reietto, e adesso uno Skyborne. Sembra l'inizio di una barzelletta. È l'inizio di un esercito.",
		"Cinque popoli che non avrebbero mai diviso una strada, e adesso litigano su a chi tocca cucinare. Questa è l'Orda.",
		"Una bandiera, cinque popoli, e nessuno d'accordo sul passo di marcia. Eppure l'esercito arriva.",
	},
	["faction.horde.muse.w10.029"] = {
		"L'Orda chiede molto. D'altra parte, prima ha dato molto: una casa, un nome, un posto nella fila.",
		"La forza si trova facilmente. Quella che mantiene la parola è ciò che manca all'Orda. Intendo esserne un pezzo.",
	},
	["faction.horde.muse.w10.030"] = {
		"Thrall è giovane, per essere un Capoguerra. Eppure a volte mi chiedo chi terrebbe insieme tutti questi popoli senza di lui. Poi smetto di chiedermelo: una buona risposta non c'è.",
		"L'Orda poggia su poche paia di spalle: quelle di Thrall, di Cairne, di Vol'jin, della Dama Oscura. Spalle forti. Ma poche.",
	},
	["faction.horde.muse.w10.031"] = {
		"La Dark Horde di Rend Blackhand sventola ancora i vecchi colori a Blackrock Spire. L'Orda non li chiama proprio nemici. Più che altro un brutto ricordo armato d'ascia.",
		"La Burning Blade sussurra ancora agli orchi nelle grotte che i doni dei demoni erano veri. Ogni accampamento dell'Orda tiene un orecchio teso verso quel sussurro.",
	},
	["faction.horde.muse.w10.032"] = {
		"Viverne a Kalimdor, pipistrelli a Lordaeron. L'Orda viaggia sulle bestie che i suoi popoli hanno addomesticato, e alle bestie nessuno chiede un parere.",
		"I primi popoli del patto hanno portato ognuno qualcosa di suo. Gli orchi i lupi, i troll i raptor, i tauren i kodo, i Reietti cavalli tutt'ossa e una lunga pazienza.",
	},
	["faction.horde.muse.w10.033"] = {
		"Ogni popolo dell'Orda è stato braccato, ridotto in schiavitù o maledetto da qualcuno. Forse è questo a tenerla unita: qui tutti sanno cosa vuol dire essere messi all'angolo.",
		"Gli orchi fuori dai campi, i tauren incalzati dai centauri, i Darkspear cacciati dalle loro isole, i Reietti strappati alla presa del Re dei Lich. L'Orda è un raduno di fughe.",
		"Nessuno è entrato nell'Orda stando comodo. Ogni popolo che ne fa parte ci è arrivato fuggendo da un disastro tutto suo.",
	},
	["faction.horde.muse.w10.034"] = {
		"Grunt a Orgrimmar, sentinelle sulle mese, deathguard a Undercity, lance al Sen'jin Village. Nomi diversi per lo stesso mestiere: stare dove i guai arrivano per primi.",
		"Ogni capitale dell'Orda veste le sue guardie a modo suo e le addestra allo stesso modo: guardare, tenere, chiamare aiuto presto. La vecchia Orda l'ultima parte non l'ha mai imparata.",
	},
	["faction.horde.muse.w10.035"] = {
		"Alla banca di Orgrimmar un tauren aspetta dietro un troll, che aspetta dietro un Reietto, che aspetta dietro un orco. Nessuno spinge. È un piccolo miracolo, e nessuno se ne accorge.",
		"I pipistrelli di Undercity portano cavalieri tauren, gli ascensori di Thunder Bluff cigolano sotto il peso dei Reietti. Il patto si vede meglio nei posti noiosi.",
	},
	["faction.horde.muse.w10.036"] = {
		"Quando l'Orda perde qualcuno, ogni popolo piange a modo suo: le pire degli orchi, la terra dei tauren, i canti dei troll, il silenzio dei Reietti. Una sola guerra, e quattro modi di dire addio.",
		"I funerali dell'Orda sono affollati. Ognuno porta un'usanza sua e assiste con educazione a quelle degli altri.",
	},
	["faction.horde.muse.w10.037"] = {
		"I goblin vendono all'Orda e all'Alleanza dalla stessa cassa, con lo stesso sorriso. Neutrali, si definiscono. Io li chiamo l'unica parte che non perde mai.",
		"Booty Bay, Gadgetzan, Ratchet: città goblin dove una lama dell'Orda e una dell'Alleanza bevono allo stesso bancone. I bruiser fanno in modo che restino tutte e due nel fodero.",
		"La neutralità goblin è l'unico trattato che Orda e Alleanza rispettano entrambe. È scritto in monete, e a farlo rispettare ci pensano i bruiser.",
	},
	["faction.horde.muse.w10.038"] = {
		"Tarren Mill e Southshore stanno a due passi l'una dall'altra e si odiano per ognuno di quei passi. I Reietti ricordano quelle colline da quando respiravano ancora. L'Alleanza le ricorda come sue.",
		"A Hillsbrad l'Orda e l'Alleanza hanno smesso di fingere. La strada fra Tarren Mill e Southshore è corta, e nessuno la percorre disarmato.",
	},
	["faction.horde.muse.w10.039"] = {
		"Nessuna canzone nominerà le commissioni che sbrigo per il furiere di qualche avamposto. L'Orda è fatta di quelle commissioni molto più che di canzoni.",
		"Le guerre si ricordano per le battaglie. L'Orda sopravvive grazie ai rifornimenti, a chi porta l'acqua e a chi risponde all'avviso appeso al palo.",
	},
	["mood.city.muse.w10.001"] = {
		"Ogni città ha le stesse tre persone: una che vende, una che guarda chi vende, e una guardia che finge di non guardare nessuna delle due.",
		"In città tutti hanno un'opinione sulla guerra e nessuno ci è mai andato vicino. Ascolto e annuisco: costa meno che discutere.",
		"In una di queste strade un mercante si sta arricchendo con roba che ho trovato a prezzo di sangue. Buon per lui, immagino.",
	},
	["mood.city.muse.w10.002"] = {
		"Tutte queste porte, e dietro ognuna una vita che non ha niente a che fare con la mia. Lo trovo stranamente consolante.",
		"Migliaia di persone vivono a pochi passi da qui. Nessuna conosce il mio nome, e a nessuna serve conoscerlo.",
		"La folla è il posto migliore per stare da soli. Nessuno ti chiede da dove vieni, quando tutti hanno fretta di arrivare altrove.",
	},
	["mood.city.muse.w10.003"] = {
		"si ferma a guardare una trattativa per una sola moneta che dura molto più di quanto la moneta meriti.",
		"scavalca un gruppetto di apprendisti seduti in mezzo al passaggio, che litigano su quale maestro sia il più severo.",
		"si attarda davanti a un banco quanto basta per sentirsi gridare un prezzo, e riparte prima che arrivi il secondo.",
	},
	["mood.city.muse.w10.004"] = {
		"Troppa gente, troppo poco spazio, e camminano tutti più piano di me.",
		"Là fuori affronto un branco di qualunque cosa. Qui dentro non riesco ad attraversare una strada senza chiedere scusa quattro volte.",
		"Guardie ovunque, regole ovunque. Preferivo quando l'unica regola era non farsi mangiare.",
	},
	["mood.city.muse.w10.005"] = {
		"Là fuori dimentico a cosa servono le guardie di queste strade. Poi vedo un bottegaio contare l'incasso senza guardarsi alle spalle neanche una volta, e me ne ricordo.",
		"Qui nessuno deve riposare con la mano sull'arma. Qualcuno, là fuori, l'ha pagato, e continua a pagarlo.",
	},
	["mood.city.muse.w10.006"] = {
		"Dopo le terre selvagge, una città è troppo tutta insieme: cento rumori, e le orecchie vogliono controllarli uno per uno.",
		"A ogni grido la mano mi scivola verso l'arma. In città è una cattiva abitudine; là fuori mi ha tenuto in vita.",
		"Vengo in città per fare pace con tavole e letti. La tregua non dura mai più di qualche giorno.",
	},
	["mood.city.muse.w10.007"] = {
		"Guardali tutti. Ognuno con un posto dove andare e qualcuno che l'aspetta. Dev'essere bello.",
		"Senti che rumore: forge, venditori, pettegolezzi, passi. Una città suona come tanta gente che ha deciso di andare avanti.",
	},
	["mood.city.subzone_enter.w10.001"] = {
		"svolta in {subzone} e adatta il passo alla folla, né il più svelto né il più lento.",
		"entrando in {subzone}, scansa con garbo un facchino piegato in due sotto una cassa.",
		"prosegue verso {subzone} tenendo una mano vicina alla borsa, per vecchia abitudine.",
	},
	["mood.city.subzone_enter.w10.002"] = {
		"{subzone}. Banchi diversi, prezzi uguali: troppo alti.",
		"{subzone}. Se mi fermo un attimo, qualcuno cercherà di vendermi qualcosa. Tiro dritto.",
		"{subzone}. Una città non è che tanti piccoli paesi con un solo capitano delle guardie.",
	},
	["mood.city.subzone_enter.w10.003"] = {
		"{subzone}. Bene, e il fabbro da qui dov'è?",
		"{subzone}. Destra o sinistra? Ogni angolo qui assomiglia a quello di prima.",
		"{subzone}. So dove sono. Più o meno. Quasi.",
	},
	["mood.city.subzone_enter.w10.004"] = {
		"{subzone}. Facce sconosciute, faccende altrui. In città puoi camminare a lungo senza essere nessuno.",
		"{subzone}. Chi abita qui mi passa accanto senza guardarmi. Per loro quest'angolo è casa; per me è un nome su un'insegna.",
		"{subzone}. Qualcuno ride sulla soglia di una porta. Non conosco la battuta, ma mi fa piacere che qualcuno la racconti.",
	},
	["mood.city.subzone_enter.w10.005"] = {
		"passa in {subzone} e studia il posto come un esploratore studia una valle: le uscite, la folla, le guardie e dove stanno.",
		"mette piede in {subzone} e prende nota, senza volerlo, di ogni guardia e di ogni via d'uscita.",
		"arriva in {subzone} e si lascia portare un po' dal viavai, gli occhi che passano da un viso all'altro.",
	},
	["mood.dark.landmark.w10.001"] = {
		"raggiunge {landmark}, e la penombra sembra sollevarsi di un palmo, non di più.",
		"si ferma presso {landmark} e osserva il posto a lungo, come si osserva uno sconosciuto incontrato su una strada deserta.",
	},
	["mood.dark.muse.w10.001"] = {
		"La luce qui arriva sottile e stanca, come se avesse fatto tanta strada e al confine le fosse mancato il coraggio.",
		"Perfino la mia sagoma sembra seguirmi controvoglia, in questo posto.",
		"Qualcosa qui fa sembrare troppo forte ogni rumore: un passo, un colpo di tosse, il mio stesso respiro.",
	},
	["mood.dark.muse.w10.002"] = {
		"Qualunque cosa stia guardando, può continuare a guardare. Non mi fermo a presentarmi.",
		"Occhi avanti, gambe in movimento. Non è un posto dove trattenersi, e non ho intenzione di diventarne parte.",
	},
	["mood.dark.subzone_enter.w10.001"] = {
		"rallenta al margine di {subzone}, lascia che gli occhi si abituino alla penombra, poi prosegue.",
		"si addentra in {subzone} e si accorge di camminare più piano senza averlo deciso.",
	},
	["mood.dark.subzone_enter.w10.002"] = {
		"{subzone}. Qui la penombra ha un odore: umido, vecchio, paziente.",
		"{subzone}. Mi segno il nome e la via d'uscita più vicina, in quest'ordine. Qui, forse, nell'ordine inverso.",
	},
	["mood.deep.muse.w10.001"] = {
		"Quaggiù le orecchie fanno il lavoro che gli occhi non possono fare. Ogni goccia, ogni graffio viene pesato e messo da parte.",
		"Tengo una mano sulla parete di roccia, come un bambino si tiene a una manica. Nessuno deve saperlo.",
	},
	["mood.deep.subzone_enter.w10.001"] = {
		"{subzone}. Più in fondo, e la strada del ritorno si allunga a ogni nome.",
		"{subzone}. Qui l'aria è chiusa e stagnante; ogni rumore torna indietro dalla roccia con un attimo di ritardo.",
	},
	["mood.desert.landmark.w10.001"] = {
		"{landmark}. Un nome sulla terra secca. Quando qui si dà un nome a un posto, di solito è perché si è trovata l'acqua, o si è perso qualcuno a cercarla.",
		"{landmark}. Perfino le pietre qui sembrano assetate, e so benissimo come si sentono.",
	},
	["mood.desert.muse.w10.001"] = {
		"La terra secca ha una voce sua: la sabbia che sibila sulla pietra, e sotto un silenzio così vasto che rimbomba.",
		"Qui la terra è consumata fino all'osso. Ogni cresta sembra qualcosa che un tempo era più alto.",
		"I posti secchi conservano. Ossa, monete, vecchi muri: la sabbia li nasconde per un'era e li restituisce quando le gira.",
	},
	["mood.desert.muse.w10.002"] = {
		"Ogni stivale, ogni cucitura, ogni piega dello zaino: la polvere ci ha preso casa e non ha intenzione di sloggiare.",
		"Se qualcuno trova un briciolo d'ombra, mi chiami. Pago bene.",
	},
	["mood.desert.muse.w10.003"] = {
		"si passa la lingua sulle labbra screpolate e decide, per ora, di non bere.",
		"versa un filo d'acqua su un panno e se lo preme sulla nuca, come se maneggiasse una cosa preziosa.",
	},
	["mood.desert.subzone_enter.w10.001"] = {
		"avanza in {subzone} da una chiazza d'ombra all'altra, dove ce n'è.",
		"calca un terreno cotto come terracotta entrando in {subzone}.",
		"raggiunge {subzone} e soppesa l'otre per capire quanta acqua resta, prima di proseguire.",
	},
	["mood.fire.landmark.w10.001"] = {
		"{landmark}. Gente che tiene duro con tutto questo caldo: o molto coraggiosa, o senza altre scelte. Di solito tutte e due.",
		"{landmark}. Chi manda avanti un posto in questa fornace ha la pelle come cuoio da stivali, e probabilmente un carattere uguale.",
	},
	["mood.fire.muse.w10.001"] = {
		"Qui non c'è terra, solo cenere che si ricorda di essere stata terra. Passeranno ere prima che qualcosa ci metta radici.",
		"Per abitudine continuo a cercare qualcosa di verde. Questo suolo è stato cotto tanto tempo fa e non ha più niente da dare.",
		"La roccia è ancora tiepida sotto il palmo, come il fianco di qualcosa che dorme. Ritiro la mano in fretta.",
	},
	["mood.fire.muse.w10.002"] = {
		"Ho l'otre così calda che ci si potrebbe fare il tè. E non è un complimento.",
		"Chi si stabilisce di proposito in questo caldo deve avercela con le comodità.",
		"Sudore negli occhi, fuliggine fra i denti. Ricordatemi cosa c'è da queste parti che valga la pena.",
	},
	["mood.fire.muse.w10.003"] = {
		"si passa una manica sulla fronte e la ritrova ruvida di fuliggine.",
		"respira piano, col naso, come se l'aria calda andasse razionata.",
		"batte un colpo di tallone su una lastra scura per sentire se suona vuota, e solo allora ci sposta sopra il proprio peso.",
	},
	["mood.fire.muse.w10.004"] = {
		"Qui il fuoco non è qualcosa che si accende. È il carattere stesso della terra, e non si è mai raffreddato del tutto.",
		"Quello che ha bruciato questa terra non ha ancora finito. Il calore mi sale dagli stivali come un rancore covato.",
		"Cenere dappertutto: nel cibo, nelle pieghe delle mani. Questa terra è un focolare che nessuno ha mai spazzato.",
	},
	["mood.fire.muse.w10.005"] = {
		"Fibbie, anelli, qualunque cosa di metallo mi porti addosso è diventata rovente al tatto. Ho imparato quali smettere di toccare.",
		"Dopo un po' non sento più l'odore di bruciato nell'aria, e questo mi preoccupa più dell'odore stesso.",
	},
	["mood.fire.subzone_enter.w10.001"] = {
		"{subzone}. Il caldo non ha saputo che ho cambiato posto.",
		"{subzone}. Nome nuovo, stesso forno.",
		"{subzone}. Qualcuno si è preso la briga di dare un nome a un pezzo di roccia bruciata. Ammiro l'ottimismo.",
	},
	["mood.fire.subzone_enter.w10.002"] = {
		"attraversa un velo di cenere tiepida, che si solleva a ogni passo, per entrare in {subzone}.",
		"si pulisce la fuliggine dalle labbra arrivando in {subzone}, con il sapore del fumo in bocca.",
		"mette piede in {subzone} e guarda a lungo il terreno spaccato prima di scegliere dove appoggiare i piedi.",
	},
	["mood.fire.subzone_enter.w10.003"] = {
		"{subzone}. Guardate dove mettete i piedi. Parte di questa roccia non ha ancora deciso se essere solida.",
		"{subzone}. Avanti. Qui il terreno scotta abbastanza da punire chi sta fermo.",
	},
	["mood.forest.landmark.w10.001"] = {
		"{landmark}. Qualcuno si è fatto un po' di spazio fra gli alberi. Gentili, gli alberi, a permetterlo.",
		"{landmark}. Un posto con un nome, e la foresta che preme vicina da ogni lato, come per curiosità.",
	},
	["mood.forest.muse.w10.001"] = {
		"Tra le fronde c'è sempre qualcosa che si muove: un uccello, uno scoiattolo, un ramo che si assesta. La foresta non è mai ferma, solo silenziosa.",
		"Gli alberi sono vicini lenti. Sopravvivranno a ogni lite fatta sotto di loro, e non prendono mai le parti di nessuno.",
	},
	["mood.forest.muse.w10.002"] = {
		"si toglie un riccio di bardana dalla manica, poi un altro, poi rinuncia ai restanti.",
		"si ferma per lasciar attraversare il sentiero a uno scarabeo, cosa che richiede più tempo del previsto.",
	},
	["mood.forest.subzone_enter.w10.001"] = {
		"{subzone}. Felci fino al ginocchio e un odore di muschio e foglie vecchie. Si cammina bene, finché nelle felci nessuno ha niente da ridire.",
		"{subzone}. Più dentro, tra i tronchi, dove il sentiero si riduce a un'ipotesi. Qui potrei perdermi volentieri, ed è il modo più pericoloso di perdersi.",
	},
	["mood.jungle.muse.w10.001"] = {
		"Nella giungla niente resta morto a lungo. Un albero caduto è un banchetto alla pioggia successiva, e un giardino a quella dopo.",
		"Da quando sono qui non ho più avuto un vestito asciutto. Ho smesso di sperarci: adesso li strizzo e intanto ascolto se arriva qualcosa con i denti.",
	},
	["mood.jungle.subzone_enter.w10.001"] = {
		"si china sotto un groviglio pendente ed entra in {subzone}, i vestiti appiccicati addosso e ogni foglia intorno che gocciola.",
		"si apre la strada in {subzone} attraverso un muro di vapore e di verde, e più avanti qualcosa di invisibile scappa via con fracasso.",
		"si blocca entrando in {subzone}, mentre una lunga sagoma scivola giù da un ramo vicino e sparisce nel verde.",
	},
	["mood.plague.landmark.w10.001"] = {
		"{landmark}. Lo segno sulla mappa con cura. In una terra così malata, sapere esattamente dove ti trovi è già una forma di difesa.",
		"{landmark}. Un nome su cui orientarsi. Qui preferisco contare i nomi che le tombe.",
	},
	["mood.plague.muse.w10.001"] = {
		"La malattia non si è fermata alle persone. È entrata nel suolo, nell'acqua, perfino nel legno. Qui non si è salvato niente, nemmeno la terra.",
		"Qui tutto ha un odore vagamente dolce e sbagliato, come frutta dimenticata troppo a lungo in una stanza chiusa.",
	},
	["mood.plague.muse.w10.002"] = {
		"Se si muove e non dovrebbe, colpiscilo. Se non si muove e dovrebbe, cammina più in fretta.",
		"Dopo, lavatevi le mani. Due volte. Poi bruciate i guanti.",
	},
	["mood.plague.subzone_enter.w10.001"] = {
		"entra in {subzone} con un panno premuto su naso e bocca, gli occhi che passano in rassegna ogni mucchio e ogni avvallamento.",
		"rallenta arrivando in {subzone}, dove l'aria ristagna pesante e acida, e si volta a controllare che niente si sia messo a seguire i suoi passi.",
	},
	["mood.plains.subzone_enter.w10.001"] = {
		"{subzone}. Vento in faccia e una strada senza fretta. Mi va bene.",
		"{subzone}. Erba alta, vista lunga, cammino lungo. Li prendo tutti e tre.",
	},
	["mood.ruin.landmark.w10.001"] = {
		"{landmark}. Un nome attaccato a vecchie pietre. Chi l'ha chiamato così per primo probabilmente non l'ha costruito.",
		"{landmark}. Qui qualcuno ha fatto un posto con quello che restava. Le rovine sanno essere la seconda occasione di qualcuno.",
	},
	["mood.ruin.muse.w10.001"] = {
		"Chi abitava qui ragionava in numeri più grandi dei miei: sale più larghe, scale più alte, ere più lunghe. Eppure è venuto giù tutto.",
		"Le rovine sono oneste come le città non sanno essere. Qui niente finge di durare.",
		"Continuo a trovare intagli consumati fino a sparire. Qualcuno voleva essere ricordato, e il tempo ha tenuto solo il contorno.",
	},
	["mood.ruin.muse.w10.002"] = {
		"Quante pietre rotte per un posto solo. Qualcuno ha passato un secolo molto brutto.",
		"Occhio ai muri. È da un pezzo che aspettano di cadere addosso a qualcuno.",
	},
	["mood.ruin.subzone_enter.w10.001"] = {
		"entra in {subzone} passando per un arco crollato, chinandosi sotto una pietra che da secoli sta per cadere.",
		"si apre un varco in {subzone} sul selciato spaccato, saggiando ogni lastra prima di fidarsi.",
		"arriva in {subzone} e appoggia la mano su una colonna incrinata, come per controllare che stia ancora in piedi.",
	},
	["mood.snow.landmark.w10.001"] = {
		"{landmark}. Ditemi che da qualche parte dentro c'è un fuoco. Mentite, se serve.",
		"{landmark}. Un comignolo che fuma, adesso, sarebbe la vista più bella del mondo.",
	},
	["mood.snow.muse.w10.001"] = {
		"Il freddo rende tutto semplice. Continua a muoverti, mangia, tieni le mani al riparo dal vento. Il resto conta poco.",
		"La neve inghiotte i suoni. Tra un passo e l'altro sento il mio stesso cuore, e ne farei volentieri a meno.",
		"La neve conserva ogni traccia: le mie, quelle di un lupo, quelle di qualcosa di più grosso. Qui sai sempre chi è passato, e mai bene quando.",
	},
	["mood.snow.subzone_enter.w10.001"] = {
		"si apre la strada in {subzone} nella neve che scricchiola sotto i piedi, le spalle incassate contro il freddo.",
		"raggiunge {subzone} e batte gli stivali contro una roccia per staccarne la neve pressata.",
	},
	["mood.swamp.landmark.w10.001"] = {
		"raggiunge {landmark} e pesta con gratitudine un terreno che non cede sotto i piedi.",
		"arriva sguazzando a {landmark}, lasciandosi dietro una scia di fango.",
	},
	["mood.swamp.muse.w10.001"] = {
		"In una palude impari a leggere il colore dell'acqua. Marrone è fango, verde è marcio, nero è profondo, e limpido è una bugia.",
		"Ogni tronco potrebbe essere un tronco. Li tratto tutti come se non lo fossero, e finora ho conservato tutte le dita dei piedi.",
	},
	["mood.swamp.subzone_enter.w10.001"] = {
		"{subzone}. Se affondo, almeno saprò dov'è il punto profondo.",
		"{subzone}. Bagnato, più bagnato, e questa roba qui, qualunque cosa sia.",
	},
	["time.dawn.muse.w10.001"] = {
		"L'alba. Il buio cede terreno un poco alla volta, come un esercito che sa di aver perso.",
		"Prima luce, grigia e sottile, e già sta vincendo. Ogni giorno comincia con una piccola vittoria che nessuno festeggia.",
		"All'alba tornano per primi i contorni delle cose: un tetto, un albero, una mano alzata davanti agli occhi.",
	},
	["time.dawn.muse.w10.002"] = {
		"In piedi con la prima luce, cioè troppo presto per chiunque non sia un gallo o un soldato.",
		"L'alba. Il mio corpo ha delle opinioni in proposito, e nessuna è educata.",
		"Le prime ore hanno un freddo tutto loro. Ti entra nelle giunture e ci si accomoda, soddisfatto.",
	},
	["time.dawn.muse.w10.003"] = {
		"guarda la prima luce strisciare sulla terra, respirando piano, come per non disturbarla.",
		"resta immobile mentre sale l'alba, e lascia che il grigio intorno diventi colore.",
		"si stira nella luce del primo mattino, una giuntura alla volta, e strizza gli occhi verso il giorno che comincia.",
	},
	["time.dawn.muse.w10.004"] = {
		"Arriva la luce. Meglio partire prima che la giornata si faccia venire delle idee.",
		"Si parte presto. La strada non è mai così vuota come adesso.",
		"L'alba. Bene. Per un'oretta, tutto è possibile.",
	},
	["time.dawn.subzone_enter.w10.001"] = {
		"{subzone}, che si sta appena svegliando. La prima luce ci arriva prima di chiunque altro.",
		"{subzone} all'alba. Qualunque cosa la giornata abbia in serbo per questo posto, non è ancora cominciata.",
		"{subzone}. Luce grigia, aria fredda, e tutto che deve ancora decidere cosa essere oggi.",
	},
	["time.dawn.subzone_enter.w10.002"] = {
		"entra in {subzone} con la prima luce, e i passi suonano forti nella quiete del primo mattino.",
		"raggiunge {subzone} mentre spunta l'alba, e si ferma a lasciare che il posto si svegli intorno a sé.",
	},
	["time.day.landmark.w10.001"] = {
		"{landmark}, ben visibile nella luce del giorno. A quest'ora un posto somiglia più che mai a se stesso.",
		"{landmark}. La luce del giorno mi lascia giudicare il posto per quello che è, senza che il buio ci metta del suo.",
	},
	["time.day.landmark.w10.002"] = {
		"si ferma davanti a {landmark} e se lo studia alla luce del giorno, senza fretta, come chi controlla un cavallo prima di comprarlo.",
		"osserva {landmark} nella luce piena del giorno, notando cosa è stato riparato e cosa no.",
	},
	["time.day.muse.w10.001"] = {
		"Alla luce del giorno una strada è solo una strada: tanti passi, tante colline, nessun inganno. La prendo in parola.",
		"Di giorno le distanze sono oneste. Quella cresta è lontana esattamente quanto sembra, cioè troppo, ma almeno non mente.",
		"Le ore di luce servono a macinare strada. I pensieri possono aspettare il buio: tanto ci tengono, ad aspettarlo.",
	},
	["time.day.muse.w10.002"] = {
		"Pieno orario di lavoro. Un fornaio, in qualunque città, ha già finito e se ne vanta.",
		"Mezza giornata andata e niente da far cantare a un bardo. Meglio. I bardi fanno sembrare tutto faticoso.",
		"C'è ancora tanta luce. È quello che si dice un attimo prima di perdersi.",
	},
	["time.day.muse.w10.003"] = {
		"Il giorno è di tutti gli altri: le loro commissioni, i loro mestieri, le loro liti sul prezzo della corda. Io ci passo in mezzo e basta.",
		"Di giorno il mondo è troppo indaffarato per accorgersi di un viandante in più. C'è una specie di riposo, in questo.",
		"Le ore di luce non mi chiedono niente di personale. È il buio che vuole parlare.",
	},
	["time.day.muse.w10.004"] = {
		"Giornata lunga, e non ha ancora finito con me. La luce durerà più della mia pazienza, come al solito.",
		"In mezzo a ogni giornata c'è un tratto in cui il lavoro smette di sembrare una scelta e diventa come il tempo che fa. Lo si attraversa e basta.",
		"Mezza giornata alle spalle. Le mani lo sanno prima che il resto di me lo ammetta.",
	},
	["time.day.muse.w10.005"] = {
		"Con questa luce vedo ogni piega del terreno: dove il sentiero scende, dove deve correre un ruscello, dove qualcosa potrebbe stare in agguato.",
		"Si vede bene. Mi prendo il tempo di leggere il terreno come fanno i battitori, finché la luce è disposta a collaborare.",
		"Di giorno, qui fuori, tutto ha i contorni netti. Perfino gli alberi in lontananza sembrano lì da contare, uno per uno.",
	},
	["time.day.muse.w10.006"] = {
		"si ferma a scrutare la terra davanti finché la luce è buona, e segna con lo sguardo i sentieri che valgono la pena.",
		"approfitta della luce del giorno per controllare cinghie e fibbie una per una, senza fretta.",
		"si ferma allo scoperto e si gira piano, come per fissarsi in mente la forma del paese prima che la luce cambi.",
	},
	["time.day.muse.w10.007"] = {
		"La luce del giorno mostra tutto, compreso quanto fango ho raccolto da colazione a ora. Certe cose stanno meglio al buio.",
		"Con una buona luce si vede tutta la fatica del viaggio che ho addosso. Niente da nascondere, finché non accendono le lanterne.",
		"Alla luce del giorno ogni macchia e ogni toppa di un viandante è in mostra. Il buio è più clemente con il guardaroba.",
	},
	["time.day.muse.w10.008"] = {
		"Qualunque cosa vegli sul mondo, la Luce, gli spiriti o qualcosa senza nome, di giorno sembra più paziente.",
		"Ho sentito una dozzina di popoli ringraziare per il giorno in una dozzina di lingue. Nessuno ringrazia il buio allo stesso modo.",
		"Il giorno non promette niente. Si limita a presentarsi, il che vale più di molte promesse che ho sentito.",
	},
	["time.day.muse.w10.009"] = {
		"La luce è buona. Nessun motivo per starsene seduti. Andiamo.",
		"C'è ancora un bel pezzo di giornata, e tanto da farci. Muoviamoci.",
		"La luce del giorno è per lavorare. Le lamentele aspettano il fuoco.",
	},
	["time.day.muse.w10.010"] = {
		"La gente pensa che il giorno sia sicuro. Non lo è. Di giorno vedi arrivare il pericolo, e il pericolo vede te.",
		"La luce non rende più gentili le terre selvagge. Toglie solo la scusa di non aver visto.",
		"Nessuno si nasconde meglio di chi non ne ha bisogno. Molti cacciatori lavorano di giorno.",
	},
	["time.day.muse.w10.011"] = {
		"Più o meno a quest'ora una persona sensata si fermerebbe a mangiare. Vediamo se lo sono.",
		"Il mio stomaco batte le ore del giorno meglio di qualsiasi campanile, e dice che è ora.",
		"La giornata è nel pieno del da fare, e il mio stomaco pure. Uno dei due dovrà cedere per primo.",
	},
	["time.day.muse.w10.012"] = {
		"si guarda intorno nella luce piena del giorno, come per controllare che il mondo sia ancora dove l'aveva lasciato.",
		"strizza gli occhi nella luce del giorno e scioglie le spalle, {g:pronto|pronta} a quello che porteranno le ore.",
	},
	["time.day.muse.w10.013"] = {
		"Sulla strada i giorni si confondono. Mi accorgo che uno se n'è andato solo quando la luce comincia ad andarsene con lui.",
		"Ogni giorno di luce è uno in più di quanti ne abbiano i morti. Cerco di spenderlo come se contasse.",
		"Quanti giorni come questo restano a ciascuno? Nessuno li conta, finché il conto non si fa corto.",
	},
	["time.day.muse.w10.014"] = {
		"Bell'ora per viaggiare. Non che sappia riconoscerne una brutta: viaggio anche in quelle.",
		"È giorno, sono {g:sveglio|sveglia} e non ho nessun posto urgente dove andare. Qualcosa non va di sicuro.",
	},
	["time.day.muse.w10.015"] = {
		"Alla luce del giorno i vecchi muri e le pietre lungo la strada sembrano solo vecchi. Serve il buio perché sembrino ricordare.",
		"Di giorno le rovine lungo la strada sono solo pietre nell'erba. Le loro storie fanno altri orari.",
	},
	["time.day.subzone_enter.w10.001"] = {
		"{subzone}. Con questa luce lo guardo come si deve: chi ci vive, cosa ci tiene, dove portano i sentieri.",
		"{subzone}: di giorno si legge come una mappa. Bene. Mi piacciono i posti che scoprono le carte.",
		"{subzone}. È giorno, e ogni angolo è in vista. Gli angoli me li ricorderò.",
	},
	["time.day.subzone_enter.w10.002"] = {
		"entra in {subzone} in piena luce, e lo sguardo corre da un capo all'altro del luogo.",
		"entra in {subzone} senza fretta, lasciando che la luce del giorno {g:gli|le} mostri com'è fatto il posto.",
		"raggiunge {subzone} con il giorno ancora alto, e abbraccia il posto con un'occhiata.",
	},
	["time.day.subzone_enter.w10.003"] = {
		"{subzone}, di giorno. Vediamo com'è prima che qualcuno mi racconti com'è.",
		"{subzone}. Buona ora per arrivare ovunque: botteghe aperte, gente sveglia, tutti un po' meno sospettosi.",
		"Ah, {subzone}. E pure con una bella luce. Piccole grazie.",
	},
	["time.day.subzone_enter.w10.004"] = {
		"{subzone}. La luce del giorno è generosa con i luoghi: mostra il lavoro che la gente ci ha messo, e nasconde ciò che ha perso.",
		"{subzone} alla luce del giorno. Qualunque cosa sia successa qui, il giorno ha deciso di non parlarne.",
	},
	["time.day.subzone_enter.w10.005"] = {
		"{subzone}. C'è ancora luce per passare e andare oltre prima di aver bisogno di un tetto. Non perdiamo tempo.",
		"{subzone}. Resta un bel pezzo di giornata: posso guardarmi intorno per bene e ripartire comunque per tempo.",
	},
	["time.dusk.muse.w10.001"] = {
		"Imbrunire. La luce non cala, si assottiglia, finché mi accorgo che strizzo gli occhi da un pezzo.",
		"Il giorno se ne va, e con calma, come un ospite che non sa se qualcuno voglia che resti.",
		"L'ora di mezzo: troppo buio per leggere, troppo chiaro per le lanterne. Ho sempre l'impressione che dovrei già essere altrove.",
	},
	["time.dusk.muse.w10.002"] = {
		"La luce se ne va. È ora di pensare a dove sarò quando sarà sparita.",
		"Il crepuscolo è una domanda: quanto manca al prossimo tetto? Vorrei una risposta prima che me la dia il buio.",
		"Giornata finita. Quello che non ho fatto lo farò domani, se la notte lo permette.",
	},
	["time.dusk.muse.w10.003"] = {
		"si ferma mentre la luce defluisce dalla terra, e guarda i luoghi lontani spegnersi per primi.",
		"resta un poco nella luce che manca, finché i contorni del mondo cominciano a sfumare.",
		"si volta verso la strada da cui è {g:venuto|venuta}, dove il crepuscolo se l'è già mangiata.",
	},
	["time.dusk.muse.w10.004"] = {
		"Ecco finita la giornata. Qualcuno, chissà dove, sta accendendo un fuoco, e mi piacerebbe starci vicino.",
		"Si fa buio. L'ora in cui la gente sensata rientra e noialtri continuiamo a camminare.",
		"Sta venendo sera. Buona ora per un pasto caldo e una storia brutta.",
	},
	["time.dusk.subzone_enter.w10.001"] = {
		"{subzone}, nell'ultima luce. Meglio guardare bene adesso: tra poco non ci sarà più niente da vedere.",
		"{subzone} al crepuscolo. Il posto sta ripiegando la sua giornata, e io arrivo in ritardo.",
		"{subzone}. Lanterne o no, quando arriverà il buio sarò qui.",
	},
	["time.dusk.subzone_enter.w10.002"] = {
		"entra in {subzone} mentre il crepuscolo si addensa, gli occhi già in cerca di una luce.",
		"raggiunge {subzone} quando il giorno è quasi finito, e le forme intorno si fanno morbide e grigie.",
	},
	["time.night.landmark.w10.001"] = {
		"{landmark}, o la sua sagoma scura. Domani tornerà un posto; per ora è un profilo con le sue opinioni.",
		"{landmark}. Di notte anche un luogo conosciuto sembra preso in prestito, come se i padroni potessero tornare da un momento all'altro.",
		"{landmark} a quest'ora. Se c'è una luce accesa qui intorno, vado verso quella.",
	},
	["time.night.muse.w10.001"] = {
		"Di notte mi fido più delle orecchie che degli occhi. Se lo sono guadagnato: gli occhi continuano a inventare.",
		"Il buio in fondo non nasconde granché. Mi costringe solo a fare la fatica di indovinare.",
		"Notte, e ogni suono arriva senza una faccia. Gliela metto io, quasi sempre sbagliata.",
	},
	["time.night.muse.w10.002"] = {
		"Il sonno continua a chiedere, e io continuo a rispondere più tardi. Una di queste notti smetterà di chiedere.",
		"A quest'ora ogni creatura sensata dorme. Io non ho mai preteso di esserlo.",
		"Il mio corpo ha votato per il letto ore fa. Il resto di me sta ancora contando le schede.",
	},
	["time.night.muse.w10.003"] = {
		"In ogni città qualche finestra resta accesa tutta la notte. Dietro ognuna c'è qualcuno che aspetta, o che non riesce a smettere di pensare.",
		"La notte è lunga per chi ha qualcuno che manca. L'ho sentito dire a ogni focolare, dalle montagne alla costa.",
		"Di notte gli assenti vengono a sederti accanto. Non dicono granché. Non ne hanno bisogno.",
	},
	["time.night.muse.w10.004"] = {
		"Buio come dentro uno stivale. Occhio a dove metti i piedi, e anche ai miei.",
		"Non vedo niente. Benissimo. Spero che non ci veda niente nemmeno il resto.",
		"Che silenzio, qui fuori. Troppo silenzio, come dicono i cattivi narratori. E di solito hanno ragione, proprio i cattivi.",
	},
	["time.night.muse.w10.005"] = {
		"resta immobile al buio per un po', lasciando che gli occhi trovino quel poco che la notte concede.",
		"rallenta il passo nel buio e posa ogni piede con cura, come se la terra stessa dormisse.",
		"si alza il bavero contro il freddo della notte e prosegue senza fare rumore, come l'ora stessa.",
	},
	["time.night.muse.w10.006"] = {
		"A quest'ora c'è sempre qualcuno di guardia: su un muro, a un cancello, accanto a un fuoco. Ci penso, e il buio mi sembra meno vuoto.",
		"Il turno di notte è il lavoro più solitario che esista. Ogni guardia che ho conosciuto dice così, e nessuna lo cambierebbe.",
		"Di notte, chi resta sveglio risponde di tutti gli altri. È un peso grosso da portare in silenzio.",
	},
	["time.night.muse.w10.007"] = {
		"A quest'ora il freddo sale dalla terra. Trova prima le ginocchia, poi la pazienza.",
		"Aria di notte, tagliente abbastanza da svegliarmi meglio di qualsiasi intruglio. Forse più tardi ne sarò {g:grato|grata}.",
		"Di notte il calore se ne va dalle cose: le pietre, l'acqua, il ferro di una fibbia. Solo i vivi si tengono stretto il loro.",
	},
	["time.night.muse.w10.008"] = {
		"La notte è più vecchia di qualsiasi regno. Ogni popolo vissuto ha dovuto farci pace, in un modo o nell'altro.",
		"Tutto ciò che il mondo ha dimenticato di giorno torna di notte, a vedere se qualcuno ascolta ancora.",
		"La notte appartiene a cose che c'erano prima di noi. Noi la prendiamo in prestito, e pure male.",
	},
	["time.night.muse.w10.009"] = {
		"Piano. Là fuori c'è solo il buio, e il buio non ha mai fatto male a nessuno. È quello che c'è dentro.",
		"Ore silenziose. Le migliori per pensare, le peggiori per camminare.",
		"Poco da vedere. Molto da sentire. Mi accontento.",
	},
	["time.night.muse.w10.010"] = {
		"Cielo limpido e più stelle di quante se ne possano contare. Ci provo lo stesso, perdo il segno e ricomincio.",
		"Stanotte ci sono tutte, le stelle. Qualunque altra cosa vada storta, loro agli appuntamenti non mancano.",
		"Sotto tutte queste stelle le mie preoccupazioni sembrano quello che sono: piccole, e quasi tutte mie.",
	},
	["time.night.subzone_enter.w10.001"] = {
		"{subzone}, all'ora in cui ogni sagoma potrebbe essere qualcosa. Vado piano.",
		"{subzone} al buio. Com'è fatto lo scoprirò domani; stanotte scoprirò che rumori fa.",
		"{subzone}. Di notte conosco un posto prima con i piedi e con le orecchie, e non mi fido di nessuno dei due.",
	},
	["time.night.subzone_enter.w10.002"] = {
		"entra in {subzone} in silenzio, una figura di cui la notte quasi non si accorge.",
		"scivola in {subzone} approfittando del buio, posando ogni passo con cura.",
		"raggiunge {subzone} nel cuore della notte, e lascia che la quiete si richiuda alle sue spalle.",
	},
	["time.night.subzone_enter.w10.003"] = {
		"{subzone}. Un bel posto, immagino. Saprò dire qualcosa quando farà giorno.",
		"{subzone}, a quest'ora. Chi ci vive dorme, e fa bene.",
	},
	["time.night.subzone_enter.w10.004"] = {
		"{subzone} di notte. I luoghi sono più sinceri al buio: smettono di fingersi indaffarati.",
		"{subzone}. Senza la luce del giorno addosso, un posto mostra le ossa. Questo ha ossa interessanti.",
	},
	["weather.clear.landmark.w10.001"] = {
		"{landmark}, ben in vista sotto un cielo aperto. Non ha niente di nascosto; lo leggo come un avviso inchiodato a una porta.",
		"{landmark}. Con un'aria così limpida ne distinguo ogni dettaglio già dal sentiero.",
	},
	["weather.clear.landmark.w10.002"] = {
		"si ferma a osservare {landmark}, ogni suo contorno netto nell'aria pulita.",
		"esamina {landmark} senza niente nell'aria ad addolcirlo, e annuisce come se avesse superato un'ispezione tutta sua.",
	},
	["weather.clear.muse.w10.001"] = {
		"Un'aria così pulita porta i suoni lontano. Un martello sull'incudine, un cane, due che mercanteggiano sul prezzo: sento gli affari di mezza campagna.",
		"Con il cielo sgombro i suoni viaggiano. Qualcuno, lontano, sta spaccando legna, e potrei contare i colpi.",
		"L'aria tersa avvicina la distanza all'orecchio. Un grido, una campana, una ruota di carro che stride: niente è vicino, tutto si sente chiaro.",
	},
	["weather.clear.muse.w10.002"] = {
		"Neanche una nuvola. Se adesso mi perdo, posso prendermela solo con i miei piedi.",
		"Stivali asciutti, zaino asciutto, tutto asciutto. Quasi non so di cosa lamentarmi.",
		"Bel tempo. Il che vuol dire che anche tutti i briganti delle strade sono fuori a goderselo.",
	},
	["weather.clear.muse.w10.003"] = {
		"approfitta del tempo asciutto per stendere una coperta umida su una roccia e lasciarla all'aria.",
		"controlla cinghie e fibbie finché il tempo è clemente, come fanno i viaggiatori accorti quando non gocciola niente.",
		"si ferma a togliersi un sassolino dallo stivale, e indugia un po' più del necessario, visto che il terreno è abbastanza asciutto da sedercisi.",
	},
	["weather.clear.muse.w10.004"] = {
		"Nemmeno una nuvola a cui dare la colpa del mio umore. Alla pioggia avrei potuto darla. Un cielo vuoto mi lascia {g:solo|sola} con lui.",
		"Il brutto tempo fa da alibi a un cuore cupo. Sotto un cielo così pulito, la malinconia è soltanto mia.",
	},
	["weather.clear.muse.w10.005"] = {
		"Nessuna pioggia ad ammorbidire il terreno, e così la strada conserva ogni segno: impronte di stivali, di zoccoli, il lungo graffio di un carro.",
		"Dal cielo non cade niente che cancelli una pista. La strada ricorda chi è passato di recente meglio di qualunque guardia alla porta.",
		"Con un tempo così asciutto le tracce restano. Chi mi seguisse leggerebbe il mio cammino come un cartello; meglio che nessuno mi segua.",
	},
	["weather.clear.muse.w10.006"] = {
		"Con un tempo così, chiunque stia in alto mi vede arrivare da una lega. Il cielo sereno vale per tutti e due.",
		"Aria pulita e vista lunga. Buona per scorgere i guai, e altrettanto buona perché i guai scorgano me.",
		"Nell'aria non c'è niente dietro cui nascondersi. Tengo il terreno basso e i margini delle cose, per abitudine.",
	},
	["weather.clear.muse.w10.007"] = {
		"Cielo vuoto, strada asciutta. Qualcuno se lo goda al posto mio; io lavoro.",
		"Tempo splendido. Lo ammirerò come si deve quando avrò finito il lavoro.",
	},
	["weather.clear.muse.w10.008"] = {
		"Niente pioggia da cui ripararsi, e allora escono tutti: uccelli in alto, bestie allo scoperto. Il bel tempo svuota ogni tana.",
		"Senza intemperie da cui ripararsi, la natura selvatica si lascia vedere. Perfino gli avvoltoi volteggiano più in alto.",
		"Aria asciutta, e le bestie del posto si muovono libere, senza fretta. Riconoscono un tempo clemente meglio di qualunque almanacco.",
	},
	["weather.clear.muse.w10.009"] = {
		"Niente che mi cada addosso, solo la strada da combattere. Eppure le mie gambe la trovano lunga lo stesso.",
		"Tempo perfetto per camminare, direbbero. I miei piedi vorrebbero scambiare due parole con chi lo dice.",
		"Il bel tempo toglie ogni scusa per fermarsi, e il mio corpo continua a inventarne di nuove.",
	},
	["weather.clear.muse.w10.010"] = {
		"Col tempo sereno la terra mostra tutto il suo disegno: dove scorre l'acqua, dove si incrociano i sentieri, dove ci si accamperebbe in caso di bisogno. La leggo come una mappa fresca d'inchiostro.",
		"L'aria limpida fa del paese una lezione. Qui il torrente piega, là il sentiero sale, laggiù il terreno si fa molle. Imparo più in un'ora così che in una settimana di nebbia.",
		"In un'aria così niente confonde i contorni. Segno a mente i valichi e l'acqua, nel caso il tempo cambi e debba ritrovarli alla cieca.",
	},
	["weather.clear.muse.w10.011"] = {
		"si ferma su un'altura a guardare il paese aperto in ogni direzione, e si prende un momento per scegliere il prossimo tratto di strada.",
		"si volta piano tutt'intorno, abbracciando con lo sguardo la campagna sgombra da ogni lato prima di scegliere una direzione.",
		"prosegue con passo lungo e tranquillo, sotto un cielo aperto che non chiede niente.",
	},
	["weather.clear.subzone_enter.w10.001"] = {
		"{subzone}. Terreno asciutto sotto i piedi e niente sopra la testa. Lo prendo come un buon inizio.",
		"{subzone}, e un'aria così pulita che se ne sente il sapore. Comunque sia il posto, lo incontrerò con gli stivali asciutti.",
		"Dentro {subzone} sotto un cielo vuoto. Qui non si nasconde nessuno, {g:me compreso|me compresa}.",
	},
	["weather.clear.subzone_enter.w10.002"] = {
		"entra in {subzone} con l'aria ben sveglia di chi vede ogni sentiero e ogni avvallamento davanti a sé.",
		"arriva in {subzone} con i piedi asciutti e lo sguardo limpido, e prende le misure del posto senza fretta.",
		"entra in {subzone} lanciando un'occhiata al cielo aperto, come per assicurarsi che abbia intenzione di restare così.",
	},
	["weather.clear.subzone_enter.w10.003"] = {
		"{subzone}. Bel tempo per dare un'occhiata in giro.",
		"{subzone}. Aria limpida. Vediamo un po' che posto sei.",
		"{subzone}. Asciutto e sereno. Bene: non mi andava di arrivare {g:fradicio|fradicia}.",
	},
	["weather.fog.muse.w10.001"] = {
		"Nella nebbia i suoni arrivano dai posti sbagliati. Un uccello alla mia sinistra si rivela alla mia destra, e vicino.",
		"La nebbia piega ogni rumore. Un passo dietro di me, una voce davanti; mi fermo, e si fermano anche loro.",
		"La nebbia rende bugiardo l'orecchio. L'acqua che giurerei scorrere accanto a me è a un tiro di sasso.",
	},
	["weather.fog.muse.w10.002"] = {
		"La mano la vedo. Quasi tutta. Dovrà bastare.",
		"Nebbia. Passo lento, voce alta, e speriamo che là fuori facciano tutti lo stesso.",
	},
	["weather.fog.subzone_enter.w10.001"] = {
		"{subzone}. O almeno così dicono; ne vedo una decina di passi.",
		"{subzone}, un nome nella nebbia. Il resto del posto se ne sta per conto suo.",
		"{subzone}. La nebbia tiene il posto per sé e mi presta solo i prossimi passi.",
	},
	["weather.rain.landmark.w10.001"] = {
		"raggiunge {landmark} con la pioggia che gocciola dal naso, e cerca prima di tutto l'angolo più asciutto.",
		"si ferma davanti a {landmark} sotto la pioggia, e tutto il posto luccica come appena lavato.",
	},
	["weather.rain.muse.w10.001"] = {
		"La pioggia entra prima nello zaino. Poi nel pane, poi nelle bende, poi in quella cosa che più volevo tenere asciutta.",
		"Tutto quello che porto sta imparando a essere bagnato. Le cinghie si sono fatte scure e rigide, e la tela cerata si è arresa da un pezzo.",
		"La pioggia trova le cuciture. Ogni punto del mio equipaggiamento è una porticina, e lei bussa a tutte.",
	},
	["weather.rain.muse.w10.002"] = {
		"Qualcuno è mai riuscito ad accendere un fuoco con questa pioggia? Chiedo per un amico. L'amico sono io.",
		"La buona notizia: niente polvere. La cattiva: tutto il resto.",
		"Ho smesso di cercare di restare {g:asciutto|asciutta}. Adesso cerco solo di restare di buonumore, e va anche peggio.",
	},
	["weather.rain.muse.w10.003"] = {
		"La pioggia copre ogni rumore. Buon per chiunque voglia avvicinarsi di soppiatto; buon per me, se sono {g:più svelto|più svelta}.",
		"Con questa pioggia non sento i miei passi. E nemmeno chi sta là fuori li sente. È un'arma a doppio taglio, e bagnata su entrambi i lati.",
		"Il fruscio della pioggia si mangia i rumori piccoli: un ramoscello, un respiro, una spada che esce dal fodero. Guardo il doppio per compensare.",
	},
	["weather.rain.muse.w10.004"] = {
		"aggira una pozzanghera e mette il piede dritto in un'altra nascosta sotto il fango, e rinuncia agli stivali asciutti con un sospiro.",
		"arranca lungo una strada ridotta a una minestra marrone, e ogni passo si stacca con un risucchio bagnato.",
		"si ferma a vuotare uno stivale dall'acqua, considera la strada che resta e se lo rimette senza il minimo entusiasmo.",
	},
	["weather.rain.muse.w10.005"] = {
		"La pioggia risveglia l'odore di ogni cosa: terra bagnata, foglie schiacciate, legno vecchio, il mio stesso mantello. Per il naso, il mondo alza la voce.",
		"Sotto la pioggia il terreno manda un odore come di qualcosa appena sfornato. Fango, d'accordo, ma fango onesto.",
		"Pietra bagnata, corteccia bagnata, lana bagnata. La pioggia mi ricorda che sotto tutta la sua polvere il mondo ha un odore.",
	},
	["weather.rain.subzone_enter.w10.001"] = {
		"{subzone}, dietro un velo di pioggia. Com'è da asciutto lo scoprirò un'altra volta.",
		"{subzone}. L'acqua cola da ogni bordo. Sotto la pioggia qualunque posto ha l'aria un po' mogia.",
		"{subzone}. La pioggia è arrivata prima di me e si è già messa comoda.",
	},
	["weather.rain.subzone_enter.w10.002"] = {
		"entra in {subzone} sguazzando, con l'acqua che cola dal cappuccio, e cerca con gli occhi qualcosa che possa passare per un riparo.",
		"arriva in {subzone} a testa bassa, leggendo il terreno in cerca di pozzanghere invece che il posto in cerca di cose da vedere.",
		"entra in {subzone} con passo pesante e inzuppato, mentre la pioggia sfuma ogni contorno.",
	},
	["weather.sand.muse.w10.001"] = {
		"La sabbia entra dappertutto: nelle cuciture, nella borraccia, nelle pieghe delle palpebre. Perfino battere le ciglia scricchiola.",
		"La sabbia sibila sul terreno come un sussurro con i denti. Cammino con gli occhi socchiusi e la bocca chiusa del tutto.",
	},
	["weather.snow.muse.w10.001"] = {
		"La neve fresca tiene ogni traccia. Leggo chi è passato prima di me, e chi viene dietro legge me con la stessa facilità.",
		"Neve alla caviglia, e sale. Ogni passo è una piccola trattativa, e la neve ne vince quasi tutte.",
	},
	["weather.storm.muse.w10.001"] = {
		"Il lampo mostra tutta la terra in un colpo, ogni sasso e ogni ramo, e poi se la riprende. Cammino a forza di quegli sprazzi.",
		"In campo aperto, durante un temporale, chiunque è la cosa più alta nei paraggi. Tengo la testa bassa e continuo a camminare.",
		"Il lampo, poi la conta, poi il tuono. La conta si accorcia, e la mia pazienza pure.",
	},
	["weather.storm.muse.w10.002"] = {
		"Che baccano lassù, eh? Qualcuno sta perdendo una lite con il cielo.",
		"Lontano dai crinali. Il cielo sta scegliendo i bersagli.",
	},
	["weather.storm.muse.w10.003"] = {
		"sussulta a uno schianto di tuono, poi finge con grande impegno che fosse solo per sgranchirsi.",
		"si curva contro il vento mentre la tempesta batte la terra, il mantello che schiocca come una bandiera.",
	},
	["weather.storm.subzone_enter.w10.001"] = {
		"{subzone}, a lampi. Non è il posto al suo meglio, e nemmeno io al mio.",
		"{subzone}, tra un tuono e l'altro. Guarderò meglio quando il cielo smetterà di urlare.",
	},
	["muse.w11.body.006"] = {
		"preme il pollice su un punto dolente della spalla e fa una smorfia: eccolo, trovato.",
		"tasta con due dita prudenti un punto sensibile lungo le costole, poi decide di non volerne sapere di più.",
	},
	["muse.w11.body.014"] = {
		"fruga nello zaino in cerca di qualcosa da mangiare e ne tira fuori una mela schiacciata, che andrà benissimo.",
		"rovista nelle borse in cerca di cibo, trova sul fondo un frutto appiattito e lo accoglie con un'alzata di spalle.",
	},
	["muse.w11.body.019"] = {
		"si massaggia la nuca, lavorando su una rigidità che non vuole saperne di andarsene.",
		"piega piano la testa da un lato e dall'altro, a caccia di un torcicollo.",
	},
	["muse.w11.body.028"] = {
		"tira una cinghia che {g:gli|le} morde la spalla e la allenta di un foro, con un grugnito di sollievo.",
		"allenta di un buco una fibbia sul fianco, e si vede che la perdona.",
	},
	["muse.w11.body.041"] = {
		"risistema con grande cura il contenuto delle borse, senza guadagnare un dito di spazio.",
		"sposta roba da una borsa all'altra, come se il problema fosse dove stanno e non quante sono.",
	},
	["muse.w11.body.045"] = {
		"esamina un graffio fresco sull'equipaggiamento con aria acida, già intento a calcolare quanto costerà.",
		"passa il pollice su un nuovo graffio dell'equipaggiamento e sospira come davanti a un debito.",
		"scopre un'ammaccatura nuova sull'equipaggiamento, aggrotta la fronte e la aggiunge a una lunga lista mentale.",
	},
	["muse.w11.body.051"] = {
		"solleva verso la luce un oggetto da poco, valuta se valga la pena portarselo dietro e lo tiene per puro ottimismo.",
		"rigira in mano un ninnolo senza valore, sospira e lo ricaccia in una borsa già stracolma.",
		"medita di buttare qualcosa, esita e lo rimette nella borsa con aria sconfitta.",
	},
	["muse.w11.body.058"] = {
		"sbatte forte le palpebre un paio di volte, come per scrollarsi la stanchezza dagli occhi.",
		"si preme per un momento i palmi sugli occhi, poi riprende.",
		"strizza gli occhi, li spalanca e cerca di sembrare più {g:sveglio|sveglia} di quanto sia.",
	},
	["muse.w11.body.067"] = {
		"si siede di peso, mangia in fretta qualcosa dallo zaino ed è di nuovo in piedi prima che cada l'ultima briciola.",
		"si lascia cadere sul primo posto libero, ingolla un boccone di qualcosa preso dalla borsa e si rialza subito.",
	},
	["muse.w11.body.071"] = {
		"si affloscia per un momento come un sacco posato a terra, poi si raccoglie di nuovo.",
		"si incurva un poco dove si trova, poi se ne accorge e si raddrizza, come se qualcuno l'avesse {g:chiamato|chiamata} per nome.",
	},
	["muse.w11.body.082"] = {
		"srotola una benda macchiata, studia con distacco quel che c'è sotto e ne avvolge una pulita.",
		"annoda una striscia di stoffa pulita attorno all'avambraccio, stringendo il nodo con i denti.",
		"controlla una fasciatura, decide che reggerà ancora un po' e rimbocca il lembo libero.",
	},
	["muse.w11.body.088"] = {
		"serra la mascella, ignora quello che fa male e raddrizza le spalle.",
		"si raddrizza con una piccola smorfia, come se rifiutasse un'offerta dei propri dolori.",
		"scioglie la rigidità del collo, pianta bene i piedi a terra ed è {g:pronto|pronta}.",
	},
	["muse.w11.body.096"] = {
		"rifà un nodo che reggeva benissimo, giusto per sicurezza.",
		"raddoppia un nodo sullo zaino, poi lo raddoppia ancora, e finalmente ha l'aria soddisfatta.",
		"scioglie un laccio e lo riallaccia più stretto, con la cura di chi si aspetta che prima o poi ceda.",
	},
	["muse.w11.body.105"] = {
		"si massaggia un polpaccio con entrambe le mani, piano, sciogliendo un nodo.",
		"siede con i gomiti sulle ginocchia e le mani a penzoloni, aspettando che le gambe smettano di ronzare.",
	},
	["muse.w11.body.112"] = {
		"morde una moneta per saggiarla, come fanno i mercanti, e non ne sa più di prima.",
		"fa scorrere una moneta sulle nocche, la lascia cadere e finge che fosse quello il trucco.",
	},
	["muse.w11.body.119"] = {
		"stappa una fiaschetta, ne annusa il contenuto con profondo sospetto e beve lo stesso.",
		"beve un lungo sorso da una fiaschetta, fa una smorfia e riavvita il tappo con un rispetto cupo.",
	},
	["muse.w11.body.124"] = {
		"lucida una fibbia graffiata contro la manica finché non restituisce un riflesso opaco.",
		"passa uno straccio sull'equipaggiamento con colpi lenti e regolari, senza fretta, come un artigiano.",
	},
	["muse.w11.body.131"] = {
		"risparmia una gamba per qualche passo, poi si ostina a smettere di risparmiarla.",
		"smaltisce camminando una fitta al ginocchio, rifiutandosi di concederle la soddisfazione di zoppicare.",
	},
	["muse.w11.body.137"] = {
		"si dà una pacca sullo stomaco, ascolta e sembra ricevere brutte notizie.",
		"guarda nella sacca dei viveri, poi in alto, poi di nuovo dentro, come sperando che si riempia per pietà.",
		"fruga in cerca di uno spuntino, trova solo briciole e le mangia con dignità.",
	},
	["muse.w11.body.141"] = {
		"appoggia un piede sulla prima cosa a portata e riallaccia lo stivale sopra una caviglia dolorante.",
		"allenta uno stivale che stringeva, muove il piede dentro e lo richiude di un buco più largo.",
	},
	["muse.w11.history.011"] = {
		"disegna qualcosa nell'aria con un dito, come uno stratega che ripassa una battaglia finita da tempo, poi lascia ricadere la mano.",
		"muove una mano nell'aria come per disporre eserciti su un tavolo, e si ferma, come chi ricorda come andò a finire.",
	},
	["muse.w11.history.019"] = {
		"china il capo per un momento, un piccolo inchino a nessuno in particolare, di quelli che si rivolgono ai morti delle vecchie guerre.",
		"si ferma e abbassa appena la testa, come se in qualche luogo stessero leggendo ad alta voce un lungo elenco di caduti.",
	},
	["muse.w11.history.033"] = {
		"studia per un po' il filo consumato della propria arma, come chiedendosi quante vecchie guerre abbia visto lo stesso modello.",
		"rigira l'arma e la guarda per quello che è: un attrezzo semplice, come le migliaia lasciate ad arrugginire sui vecchi campi di battaglia.",
	},
	["muse.w11.history.044"] = {
		"lancia un'occhiata verso nord senza volerlo davvero, come fanno in tanti dagli anni della pestilenza.",
		"guarda per un attimo verso nord, come fa la gente quando nei discorsi salta fuori il Flagello, poi distoglie lo sguardo.",
	},
	["muse.w11.history.053"] = {
		"si raddrizza un poco, come si fa quando salta fuori il nome di un vecchio eroe, poi ha l'aria vagamente imbarazzata.",
		"raddrizza le spalle come sotto lo sguardo di qualche famoso capitano morto da tempo, poi le lascia riposare.",
	},
	["muse.w11.history.059"] = {
		"posa per un momento il palmo a terra, come fa certa gente sui vecchi campi di battaglia, e poi si rialza.",
		"si accovaccia a sfiorare il suolo con due dita, come per salutare chiunque possa giacerci sotto, e si raddrizza.",
	},
	["muse.w11.history.067"] = {
		"lascia cadere le spalle e scuote la testa, come chi soppesa tutte le vecchie guerre insieme e trova la somma troppo pesante.",
		"scuote la testa a nessuno in particolare, con la pazienza di chi ascolta una storia sentita troppe volte e mai digerita.",
	},
	["muse.w11.history.075"] = {
		"si porta una mano alla fronte in un breve saluto a nessuno, di quelli che si rivolgono ai vecchi stendardi che passano.",
		"rivolge all'aria vuota un saluto piccolo e rigido, e poi sembra lievemente {g:sorpreso|sorpresa} di se {g:stesso|stessa}.",
	},
	["muse.w11.history.084"] = {
		"serra la mascella, con la faccia che fa la gente quando il discorso cade sugli anni della pestilenza.",
		"si fa {g:silenzioso|silenziosa} e duro nello sguardo, come chi ricorda certe notizie arrivate un tempo dal nord.",
	},
	["muse.w11.history.091"] = {
		"resta a fissare la lontananza, come se cercasse di immaginare la terra com'era prima che il mondo si spaccasse.",
		"studia l'orizzonte lontano aggrottando la fronte, come chi lo confronta con una mappa molto più vecchia.",
		"resta {g:fermo|ferma} per un po', gli occhi lontanissimi, come chi cerca di vedere com'erano le cose molto prima che qualcuno tenesse il conto.",
	},
	["muse.w11.history.099"] = {
		"muove le labbra senza voce, forse un nome, come per saggiare se abbia ancora un peso.",
		"mormora qualcosa che somiglia a un nome, piano piano, come si nominano quelli che non ci sono più da tanto.",
		"tace un momento, le labbra che si muovono su una parola che non esce.",
	},
	["muse.w11.history.107"] = {
		"stringe una cinghia con uno strattone deciso, come chi per oggi ne ha abbastanza delle vecchie guerre e vuole passare a quel che viene dopo.",
		"si spolvera le mani con energia, come chi chiude un lungo libro di storia e lo rimette sullo scaffale.",
		"fa un breve cenno col capo, come per dare ragione a qualche vecchio cronista, e passa oltre.",
	},
	["muse.w11.history.111"] = {
		"sbuffa piano, come chi sente un racconto eroico da cui hanno tagliato tutte le parti noiose.",
		"alza appena gli occhi al cielo, come davanti a qualche vecchia leggenda diventata troppo grandiosa a forza di raccontarla.",
		"fa un piccolo sorriso asciutto, come chi ascolta qualcuno chiamare gloria quello che fu soprattutto fango.",
	},
	["muse.w11.history.112"] = {
		"solleva un poco il mento, come fa chi decide di mettersi all'altezza di una vecchia storia.",
		"si pianta meglio sulle gambe, come se una vecchia storia {g:gli|le} avesse appena posto una domanda che merita risposta.",
		"annuisce piano tra sé, come chi ha deciso che un vecchio esempio vale la pena di seguirlo.",
	},
	["muse.w11.history.113"] = {
		"abbassa lo sguardo sul terreno come chiedendosi cosa ci sia sepolto sotto, e mette i piedi con un po' più di cura.",
		"struscia il tallone a terra e guarda giù, come se si aspettasse una risposta da qualche vecchio osso.",
		"per un po' cammina con attenzione, come se tutto quel che calpesta potesse essere la storia di qualcuno.",
	},
	["muse.w11.history.114"] = {
		"resta un momento col mento in mano, con tutta l'aria di {g:uno studente|una studentessa} {g:bloccato|bloccata} su un capitolo difficile di storia.",
		"si pulisce piano le mani, come uno studioso che ha appena posato qualcosa di molto vecchio e molto fragile.",
		"aggrotta la fronte, le labbra strette, come chi cerca di mettere in ordine tre vecchie guerre.",
	},
	["muse.w11.history.115"] = {
		"resta così immobile che per un po' potrebbe passare per la statua di un'epoca più antica.",
		"rimane in un lungo silenzio, paziente come un vecchio monumento che nessuno visita più.",
		"osserva un silenzio lungo, di quelli che di solito si riservano alle rovine.",
	},
	["muse.w11.history.129"] = {
		"si massaggia la nuca, come chi si è visto consegnare un libro di storia spessissimo da leggere entro domani.",
		"fa una smorfia a nessuno, la smorfia di un allievo a cui hanno appena detto quante guerre deve imparare a memoria.",
		"si gratta piano la testa, con l'aria di chi ha perso il filo delle dinastie reali tre re fa.",
	},
	["muse.w11.history.130"] = {
		"si ferma e guarda in basso per un momento, come si guarda una pietra il cui nome si è consumato.",
		"indugia sul posto un po' più del necessario, con l'aria paziente di chi rende omaggi che nessuno ha chiesto.",
	},
	["muse.w11.memory.008"] = {
		"si ferma di colpo, come se una parola mezza dimenticata {g:gli|le} avesse battuto sulla spalla, poi scuote la testa e riprende.",
		"apre la bocca per dire un nome, poi la richiude: non ricorda più bene come finisce.",
	},
	["muse.w11.memory.017"] = {
		"si gira per dire qualcosa a qualcuno che non c'è, e lascia le parole dove sono.",
		"si volta a metà, come per confidare un pensiero a una persona che non {g:gli|le} è accanto, e se lo tiene.",
	},
	["muse.w11.memory.025"] = {
		"muove le labbra senza voce, come chi ripassa qualcosa per non perderlo.",
		"ripete qualcosa a mezza voce tre volte, come chi fa un nodo a un pensiero.",
	},
	["muse.w11.memory.034"] = {
		"si tocca una tasca dove ormai non tiene più niente, un'abitudine rimasta senza scopo.",
		"cerca alla cintura qualcosa che non c'è, e non c'è da un pezzo, poi lascia ricadere la mano.",
	},
	["muse.w11.memory.045"] = {
		"traccia una piccola forma sul palmo con un dito, la guarda un momento e chiude la mano sopra.",
		"disegna qualcosa nell'aria con la punta di un dito, forse il profilo di una porta, poi lascia cadere la mano.",
		"sorride a niente in particolare, il sorriso di chi si ricorda una battuta sentita molto lontano da qui.",
	},
	["muse.w11.memory.054"] = {
		"si guarda le mani per un momento, come se sapessero qualcosa che {g:lui|lei} ha dimenticato.",
		"aggrotta la fronte a vuoto, dietro a un pensiero che {g:gli|le} sfugge sempre di un passo.",
		"si immobilizza, poi schiocca le dita, poi sospira: qualunque cosa fosse, è sparita di nuovo.",
	},
	["muse.w11.memory.062"] = {
		"dispone le sue poche cose in fila ordinata, come chi rende suo un angolo per un po'.",
		"liscia con una mano il punto dove sta per sedersi, un piccolo rito per farlo proprio.",
		"si sistema con cura, come se quel posto fosse una stanza in cui tornare.",
	},
	["muse.w11.memory.069"] = {
		"si ferma un momento con lo sguardo lontano di chi conta i giorni all'indietro.",
		"tace per un po', gli occhi persi, le labbra che si muovono appena come leggendo un elenco di nomi.",
		"lascia scivolare lo sguardo oltre tutto ciò che ha vicino, verso qualcosa che solo la memoria può mostrare.",
	},
	["muse.w11.memory.076"] = {
		"rallenta per un passo, come davanti alla porta di una casa che un tempo voleva dire qualcosa.",
		"esita a metà passo, come se qualcuno {g:lo|la} chiamasse con un vecchio nome, poi riprende a camminare.",
		"sussulta a un piccolo rumore, aspettandosi per metà una voce che non può essere quella, e lascia passare il momento.",
	},
	["muse.w11.memory.087"] = {
		"tira fuori dalla tasca un pezzetto di carta, lo rilegge due volte e lo rimette via senza cambiare espressione.",
		"estrae qualcosa di piccolo e consunto, lo guarda come si consulta una mappa e lo rimette al suo posto.",
		"rilegge un biglietto piegato che è stato evidentemente letto molte volte, poi lo ripiega lungo le stesse pieghe stanche.",
	},
	["muse.w11.memory.093"] = {
		"se ne sta un po' col mento sul pugno, del tutto altrove.",
		"posa il mento su una mano e guarda il nulla, come fa chi va a trovare le stanze che ha nella testa.",
		"si siede un po' con i gomiti sulle ginocchia, disegnando cerchi distratti con il pollice, con la testa lontana chilometri.",
	},
	["muse.w11.memory.100"] = {
		"dice a mezza voce una parola sola, forse un nome, e dopo non aggiunge altro.",
		"mormora qualcosa che potrebbe essere un nome, poi serra le labbra come per tenersi dentro il resto.",
	},
	["muse.w11.memory.106"] = {
		"si volta una volta sola, non a lungo, come chi controlla di aver chiuso bene una porta.",
		"si raddrizza, come se posasse qualcosa di pesante che non teneva affatto in mano.",
		"fa un piccolo cenno a nessuno, il cenno di chi accetta di lasciar andare qualcosa.",
	},
	["muse.w11.memory.112"] = {
		"si ferma a guardare qualcosa di piccolo e comune, con l'attenzione morbida di chi ha appena ritrovato un ricordo.",
		"raccoglie un piccolo oggetto qualunque, lo studia come se {g:gli|le} ricordasse qualcosa e lo rimette giù con cura.",
	},
	["muse.w11.memory.119"] = {
		"resta un attimo a capo chino, per un motivo che nessuno saprebbe dire.",
		"china il capo per un momento, un omaggio privato a qualcuno che non è presente.",
	},
	["muse.w11.memory.126"] = {
		"si siede con i piedi raccolti, come si sta nella propria cucina, senza difese per un momento.",
		"allenta una cinghia e si appoggia all'indietro, con la faccia, per un momento, di chi è a casa.",
	},
	["muse.w11.memory.129"] = {
		"conta sottovoce sulle dita: non monete, stavolta, ma giorni.",
		"tiene un conto sulle dita, lo perde, e sembra decidere che comunque è passato abbastanza tempo.",
		"intravede il proprio riflesso in una fibbia lucida e lo studia, come per controllare chi c'è ancora lì dentro.",
	},
	["muse.w11.memory.130"] = {
		"piega qualcosa con cura e se lo infila sotto i vestiti, vicino, come si tiene una cosa che non si può sostituire.",
		"controlla, come per vecchia abitudine, che una certa tasca contenga ancora ciò che deve, e si distende.",
		"posa per un momento la mano aperta su una tasca, come se bastasse sentire cosa c'è dentro.",
	},
	["muse.w11.people.007"] = {
		"alza la mano in un piccolo saluto rivolto a nessuno in particolare, poi sembra vagamente in imbarazzo.",
		"accenna un saluto con la mano, ci ripensa e finge di sistemare una cinghia.",
	},
	["muse.w11.people.018"] = {
		"si volta come per dire qualcosa a qualcuno al suo fianco, poi richiude la bocca.",
		"comincia a dire un pensiero ad alta voce, si ferma a metà e tiene per sé il resto.",
	},
	["muse.w11.people.026"] = {
		"borbotta un prezzo a mezza voce, ci toglie un quarto e annuisce, come se un mercante avesse appena accettato.",
		"prova a bassa voce una contrattazione, facendo entrambe le parti, e sembra perderla.",
	},
	["muse.w11.people.033"] = {
		"mette una moneta in una tasca a parte, separata dalle altre, come fa chi tiene qualcosa da parte per chi ne avrà più bisogno.",
		"separa un solo rame dagli altri, come se appartenesse già a qualcun altro.",
	},
	["muse.w11.people.040"] = {
		"si massaggia la nuca come chi sta rivivendo parola per parola una conversazione imbarazzante.",
		"fa una smorfia appena accennata, con l'aria di chi ricorda cosa ha detto invece di cosa intendeva dire.",
	},
	["muse.w11.people.046"] = {
		"si scosta senza pensarci, lasciando posto a qualcuno che non c'è, e lascia che lo spazio resti vuoto.",
		"lancia un'occhiata di lato, come chi si aspetta una faccia conosciuta, poi torna piano a guardare avanti.",
	},
	["muse.w11.people.050"] = {
		"prova un sorriso cordiale, lo trova un po' rigido e ci lavora finché non calza.",
		"prova un cenno educato del capo rivolto a nessuno, come per esercitarsi in vista del prossimo incontro.",
	},
	["muse.w11.people.056"] = {
		"annuisce una volta, piano, come per dare ragione a qualcuno che non è lì a sentirlo.",
		"fa un breve cenno col capo a una voce del ricordo, come per chiudere una vecchia discussione.",
		"mormora «d'accordo» a nessuno, concedendo un punto segnato tanto tempo fa.",
	},
	["muse.w11.people.062"] = {
		"si tasta in fretta la borsa, come fa chi ha appena sfiorato uno sconosciuto, e si rilassa solo un poco.",
		"controlla che la borsa sia al suo posto, con il riflesso di chiunque sia passato per un mercato.",
	},
	["muse.w11.people.067"] = {
		"sorride appena a una gentilezza ricordata, piccola e privata, e se la tiene per sé.",
		"si addolcisce per un momento, come se {g:gli|le} fosse tornato in mente il buon gesto di uno sconosciuto.",
	},
	["muse.w11.people.073"] = {
		"raddrizza le spalle come fa chi sta per entrare in una stanza piena di sconosciuti.",
		"si drizza e compone il viso in un'espressione calma ed educata, pronta per chiunque arrivi.",
	},
	["muse.w11.people.078"] = {
		"ridacchia per una battuta sentita tanto tempo fa, ancora divertente senza un vero motivo.",
		"ride piano, una volta sola, per qualcosa che nessun altro ha sentito, poi scuote la testa.",
	},
	["muse.w11.people.089"] = {
		"prova a mezza voce delle scuse, aggrotta la fronte per come suonano e ricomincia.",
		"muove le labbra su qualche parola di scusa, poi la accorcia, come se la sincerità venisse meglio con meno parole.",
	},
	["muse.w11.people.096"] = {
		"aggrotta la fronte su qualche vecchio torto, poi lo lascia andare con un piccolo scuotere di testa, senza annunciarlo a nessuno.",
		"lascia cadere un rancore con una scrollata di spalle, come si posa qualcosa di pesante che non valeva la pena portare.",
	},
	["muse.w11.people.102"] = {
		"ripete un nome a mezza voce un paio di volte, come fa chi ha intenzione di ricordarselo.",
		"mormora tra sé un nome due volte, fissandolo come un nodo tirato stretto.",
	},
	["muse.w11.people.108"] = {
		"imita a mezza voce il modo di parlare tronfio di qualcuno, poi ha l'aria di sentirsi un po' in colpa.",
		"fa sottovoce un'imitazione poco caritatevole di qualche sconosciuto pieno di sé, e sorride suo malgrado.",
	},
	["muse.w11.people.117"] = {
		"mette da parte il boccone migliore senza averlo davvero deciso, come se lo tenesse per qualcuno.",
		"spezza un pezzo di qualcosa da mangiare e lo porge per riflesso, poi con un'alzata di spalle se lo mangia da sé.",
	},
	["muse.w11.people.123"] = {
		"sistema l'equipaggiamento con una cura insolita, come se potesse guardare qualcuno il cui giudizio conta.",
		"si scrolla di dosso la polvere peggiore, come fa chi sta per incontrare qualcuno a cui vuole fare buona impressione.",
	},
	["muse.w11.people.129"] = {
		"borbotta qualche parola scelta su un certo tipo di persona, senza dire quale, e sembra {g:sollevato|sollevata}.",
		"alza gli occhi al cielo, con grande scrupolo, al ricordo delle vanterie di qualcuno.",
	},
	["muse.w11.people.134"] = {
		"serra la mascella come chi decide di essere {g:quello saldo|quella salda}, per chiunque ne abbia bisogno.",
		"si raddrizza un poco, con l'aria di chi ha scelto di essere affidabile, oggi.",
	},
	["muse.w11.people.140"] = {
		"si ferma a raccogliere qualcosa che qualcun altro ha perso, si guarda intorno cercando il proprietario e infine lo posa dove sia facile trovarlo.",
		"sposta col piede un sasso fuori posto, una piccola cortesia per chiunque passi dopo.",
	},
	["muse.w11.people.145"] = {
		"conta sulle dita i favori da restituire e quelli da riscuotere, e aggrotta la fronte davanti al saldo.",
		"fa un conto a mezza voce, chi ha dato una mano e chi ne aspetta ancora una, e finisce le dita.",
	},
	["muse.w11.road.006"] = {
		"traccia un percorso sul palmo con un dito, aggrotta la fronte e lo ripassa per un'altra via.",
		"indica una direzione, poi un'altra, e alla fine torna alla prima con un cenno deciso del capo.",
	},
	["muse.w11.road.013"] = {
		"spiega una mappa sgualcita, la gira dal verso giusto, poi dall'altro verso giusto.",
		"studia una mappa a braccio teso, poi la avvicina, come se la distanza potesse cambiare la risposta.",
		"ripiega una mappa lungo pieghe che chiaramente non vuole, e si arrende a metà.",
	},
	["muse.w11.road.022"] = {
		"stringe i lacci di uno stivale, poi dell'altro, e batte un piede a terra per assestarli.",
		"chiude un laccio con un doppio nodo, come si fa prima di una lunga camminata.",
	},
	["muse.w11.road.032"] = {
		"guarda avanti a lungo, come se cercasse di vedere oltre la prossima svolta.",
		"socchiude gli occhi verso la strada da fare, soppesando quanta ne resta.",
	},
	["muse.w11.road.040"] = {
		"esita, gira a sinistra, torna indietro e prende a destra con grande dignità.",
		"fa un lento giro su se {g:stesso|stessa} per orientarsi, poi finge che fosse questo il piano fin dall'inizio.",
	},
	["muse.w11.road.049"] = {
		"allunga il collo per vedere meglio la strada davanti, poi torna giù con un piccolo grugnito.",
		"scruta avanti come se la meta potesse lasciarsi convincere ad avvicinarsi un po'.",
	},
	["muse.w11.road.056"] = {
		"fa qualche passo, si ferma, ne fa qualche altro, come per verificare che le gambe siano d'accordo col piano.",
		"batte i piedi a terra un paio di volte, per svegliarli in vista del cammino.",
	},
	["muse.w11.road.064"] = {
		"sistema lo zaino con un piccolo saltello, come fanno i viaggiatori prima di un lungo tratto.",
		"si assesta lo zaino sulle spalle e parte senza voltarsi.",
		"dà un ultimo strattone alle cinghie dello zaino e si volta verso la strada da fare.",
	},
	["muse.w11.road.072"] = {
		"rallenta, si guarda intorno per orientarsi e fa un piccolo cenno soddisfatto.",
		"si ferma a capire da che parte è cosa, muovendo le labbra senza suono.",
	},
	["muse.w11.road.080"] = {
		"ripete a mezza voce una serie di indicazioni come una lezione imparata a memoria, e s'inceppa sull'ultima svolta.",
		"borbotta «a sinistra, poi a sinistra, poi...» e si interrompe con un'aria profondamente sospettosa.",
	},
	["muse.w11.road.089"] = {
		"si spazzola dalle maniche la polvere del cammino, senza grandi speranze che resti via.",
		"batte gli stivali contro la prima cosa dura che trova per staccarne il fango secco, prima uno, poi l'altro.",
		"si dà qualche pacca sui vestiti, solleva una nuvoletta di viaggio e lascia perdere.",
	},
	["muse.w11.road.097"] = {
		"si ferma sul punto di partire, un piede già rivolto verso la strada da fare.",
		"indugia ancora un momento, come per salutare in silenzio quel posto, poi riparte.",
		"si guarda intorno ancora una volta prima di andare, come chi controlla una stanza per vedere se ha dimenticato qualcosa.",
	},
	["muse.w11.road.105"] = {
		"guarda la strada davanti, poi gli stivali, come per chiedere loro se se la sentono.",
		"rivolge ai piedi un'occhiata lunga e dubbiosa, e alla strada da fare una ancora più lunga.",
	},
	["muse.w11.road.114"] = {
		"fa qualche passo lungo, poi qualcuno corto, cercando il ritmo del cammino.",
		"prende un'andatura sciolta, le braccia che dondolano libere.",
		"si assesta su un passo regolare e senza fretta, di quelli che divorano la distanza senza darlo a vedere.",
	},
	["muse.w11.road.122"] = {
		"fa un cenno del capo verso la strada da fare, come per accordarsi con lei sui termini.",
		"dà due colpetti allo zaino, un piccolo segnale privato che è ora di muoversi.",
		"raddrizza le spalle e parte, come se varcasse una linea che vede solo {g:lui|lei}.",
	},
	["muse.w11.road.136"] = {
		"alza una mano in un piccolo saluto al posto, anche se non c'è nessuno a vederlo.",
		"rivolge al luogo un breve cenno di ringraziamento prima di ripartire, come fanno a volte i viaggiatori.",
	},
	["muse.w11.voices.025"] = {
		"slaccia un borsello, ci sbircia dentro come aspettandosi una sorpresa, e lo richiude senza averne trovate.",
		"apre un borsello, ne studia a lungo il contenuto e lo richiude con un piccolo cenno del capo.",
	},
	["muse.w11.voices.026"] = {
		"guarda a sinistra, poi a destra, poi di nuovo a sinistra, come se il mondo potesse essersi spostato di nascosto.",
		"lancia intorno un'occhiata vagamente sospettosa, come per controllare che tutto sia rimasto dov'era.",
	},
	["muse.w11.voices.027"] = {
		"canticchia qualche battuta di niente in particolare, perde il filo e prosegue in un'altra tonalità.",
		"canterella a bocca chiusa, sempre le stesse quattro note che girano in tondo.",
		"attacca a canticchiare qualcosa, si ferma a pensare come continuava e ci rinuncia con un'alzata di spalle.",
	},
	["muse.w11.voices.028"] = {
		"batte piano un piede, come chi aspetta qualcosa che è in ritardo.",
		"scandisce un ritmo lento e spazientito con la punta di uno stivale.",
	},
	["muse.w11.voices.029"] = {
		"divide le monete in piccole pile sul palmo, perde il conto alla terza e ricomincia da capo.",
		"allinea qualche moneta in ordine di grandezza, ammira un attimo la disposizione e intasca tutto.",
		"batte una moneta contro i denti, decide che il metallo è onesto e la fa sparire in tasca.",
	},
	["muse.w11.voices.030"] = {
		"intreccia le dita e spinge le braccia in avanti, ben tese, finché le nocche non protestano.",
		"si piega da un lato e poi dall'altro, a sciogliere la rigidità del busto.",
	},
	["muse.w11.voices.031"] = {
		"stringe una cinghia di un buco, ci riflette su e la riallenta.",
		"sistema qualcosa alla cintura, poi lo rimette esattamente com'era.",
		"armeggia con una fibbia finché non sta proprio come deve, con l'aria di chi ha risolto un problema.",
	},
	["muse.w11.voices.032"] = {
		"alza il mento e studia i dintorni come chi legge una pagina scritta male.",
		"socchiude gli occhi verso la strada davanti, come se quella {g:gli|le} avesse mancato di rispetto.",
	},
	["muse.w11.voices.033"] = {
		"emette un piccolo verso rassegnato, rivolto a nessuno in particolare.",
		"schiocca la lingua, scuote la testa e lascia correre.",
	},
	["muse.w11.voices.034"] = {
		"si accoscia per un momento, gli avambracci sulle ginocchia, a studiare il nulla.",
		"si abbassa sui talloni e resta così per un po', con lo sguardo lontano.",
	},
	["muse.w11.voices.035"] = {
		"pulisce l'arma con un angolo di stoffa, più per abitudine che per necessità.",
		"gira e rigira l'arma, in cerca di qualche intacco o di una crepa.",
	},
	["muse.w11.voices.036"] = {
		"sorride a qualcosa di suo, e se lo tiene.",
		"ride brevemente di una battuta tutta sua, senza spiegarla a nessuno.",
	},
	["muse.w11.voices.037"] = {
		"svuota una tasca nel palmo: un bottone, un sassolino, un pezzo di spago. Poi rimette tutto a posto.",
		"trova in una tasca qualcosa di dimenticato, lo guarda con la fronte aggrottata e decide di tenerlo ancora un po'.",
	},
	["muse.w11.voices.038"] = {
		"annuisce una volta, con decisione, come se una questione privata fosse appena stata risolta.",
		"fa un piccolo cenno risoluto rivolto a nessuno, e raddrizza le spalle.",
		"serra la mascella e annuisce tra sé, la faccenda ormai decisa.",
	},
	["muse.w11.voices.039"] = {
		"si massaggia la nuca e fa ruotare piano la testa da una parte all'altra.",
		"si strizza un nodo alla base del collo, con una smorfia che somiglia al sollievo.",
	},
	["muse.w11.voices.040"] = {
		"si fa scrocchiare le nocche una per una, poi ha l'aria vagamente colpevole.",
		"preme i palmi l'uno contro l'altro finché le nocche non schioccano, e il rumore sembra {g:piacergli|piacerle}.",
	},
	["muse.w11.voices.067"] = {
		"posa lo zaino, ci fruga fino in fondo, e scopre che la cosa stava nella tasca di sopra fin dall'inizio.",
		"rivolta lo zaino da cima a fondo cercando qualcosa, poi si accorge di averlo già in mano.",
		"fruga nello zaino con crescente irritazione, borbotta qualcosa e rinuncia a mani vuote.",
	},
	["muse.w11.voices.068"] = {
		"si raddrizza, si sistema i vestiti e cerca di avere l'aria di chi ha un piano.",
		"si spazzola via di dosso lo sporco peggiore, e per il resto si arrende.",
	},
	["muse.w11.voices.069"] = {
		"muove le labbra su qualche numero, la fronte aggrottata, come se un conto si rifiutasse di tornare.",
		"fa un calcolo a mente, e il risultato non è per niente quello sperato.",
	},
	["muse.w11.voices.070"] = {
		"borbotta tra sé un commento continuo, per niente lusinghiero.",
		"brontola piano per qualcosa, a metà perde interesse e smette.",
	},
	["muse.w11.voices.071"] = {
		"esamina un graffio sul dorso della mano, decide che sopravviverà e se ne dimentica.",
		"gira verso la luce un graffio recente, lo giudica poca cosa e passa oltre.",
	},
	["muse.w11.voices.072"] = {
		"fa roteare gli occhi con tanta forza che quasi si sente.",
		"fa roteare gli occhi senza un motivo preciso, e sembra trarne sollievo.",
	},
	["muse.w11.voices.073"] = {
		"strofina una macchia ostinata sull'equipaggiamento con il palmo, finché non si arrende.",
		"sfrega una macchia sulla manica, la peggiora e smette.",
	},
	["muse.w11.voices.074"] = {
		"si siede sui talloni e passa in rassegna l'equipaggiamento sparpagliato intorno, come un generale davanti a una mappa.",
		"dispone l'equipaggiamento in una fila ordinata, lo esamina e lo rimette via tutto in un ordine diverso.",
		"divide le sue cose in mucchietti che, a giudicare dall'aria, si chiamano utile, forse e perché.",
	},
	["muse.w11.voices.075"] = {
		"lancia una rapida occhiata alle spalle, non vede niente e la trattiene un istante in più, per sicurezza.",
		"controlla alle proprie spalle, due volte, per una ragione che non saprebbe spiegare.",
	},
	["muse.w11.voices.076"] = {
		"alza il mento e fissa un punto lontano, con l'aria di chi non si lascia scomporre da niente.",
		"si erge in tutta la sua altezza e compone il viso in qualcosa che somiglia alla sicurezza.",
	},
	["muse.w11.voices.077"] = {
		"muove le labbra senza voce, come se provasse qualcosa che un giorno intende dire a qualcuno.",
		"prova in silenzio una conversazione, le labbra che si muovono, e scuote la testa alle proprie battute.",
	},
	["muse.w11.voices.078"] = {
		"scuote le braccia e saltella leggero sul posto, come chi sta per entrare in un'arena.",
		"fa ruotare il collo, scioglie le mani e pianta bene i piedi.",
	},
	["muse.w11.voices.079"] = {
		"incide un piccolo segno sull'equipaggiamento con l'unghia, come per tenere un conto tutto suo.",
		"aggiunge un'altra tacca a un conto che sembra capire solo {g:lui|lei}.",
	},
	["muse.w11.voices.080"] = {
		"fa una smorfia rivolta al nulla, poi la cancella prima che qualcuno la veda.",
		"storce la bocca in una smorfia acida, e la lascia svanire piano.",
	},
	["muse.w11.voices.081"] = {
		"si mordicchia l'interno della guancia, mentre rimugina su qualcosa.",
		"aggrotta la fronte verso un punto indefinito, masticando un problema.",
	},
	["muse.w11.voices.082"] = {
		"sposta il peso da un piede all'altro, con l'irrequietezza di chi non sa stare fermo.",
		"non riesce a stare {g:fermo|ferma}: tormenta una cinghia, una tasca, di nuovo la cinghia.",
	},
	["muse.w11.voices.083"] = {
		"china il capo per un momento, come per qualcuno che non c'è.",
		"abbassa lo sguardo e resta un attimo in un silenzio che sembra appartenere a qualcun altro.",
	},
	["muse.w11.voices.084"] = {
		"appoggia il mento sul pugno e fissa il vuoto, nel mezzo di una discussione con se {g:stesso|stessa}.",
		"si regge il mento con una mano e lascia che i pensieri se ne vadano a spasso senza di {g:lui|lei}.",
	},
	["muse.w11.voices.115"] = {
		"socchiude gli occhi verso qualcosa in lontananza, decide che non ne vale la pena e distoglie lo sguardo.",
		"fissa con insistenza un punto lontano, poi alza le spalle, per niente {g:convinto|convinta}.",
	},
	["muse.w11.voices.116"] = {
		"alza le spalle verso nessuno, come chi concede un punto in una discussione che nessun altro ha sentito.",
		"fa spallucce, non dice niente e lascia andare qualunque cosa fosse.",
	},
	["muse.w11.voices.117"] = {
		"si gratta la testa e aggrotta la fronte, come davanti a un indovinello.",
		"si massaggia le tempie con due dita, piano, come chi ha un pensiero che non vuole posarsi.",
	},
	["muse.w11.voices.118"] = {
		"intona a bocca chiusa qualcosa di basso e senza parole, che sale e scende come una culla che dondola.",
		"emette un ronzio basso e stonato, il genere di suono che fa compagnia.",
	},
	["muse.w11.voices.119"] = {
		"tiene in equilibrio una moneta sul dorso di un dito, e la guarda scivolare giù nel palmo.",
		"fa girare una moneta sul palmo e la guarda rallentare fino a fermarsi.",
	},
	["muse.w11.voices.120"] = {
		"sbatte piano le palpebre, come chi riemerge da un sogno a occhi aperti.",
		"ha un piccolo sussulto, come destandosi da un pensiero, e si guarda intorno per vedere se qualcuno se n'è accorto.",
	},
	["muse.w11.voices.121"] = {
		"si strofina forte gli occhi con il palmo delle mani, poi sbatte le palpebre finché il mondo non torna a fuoco.",
		"si stringe la radice del naso e resta così per un lungo momento.",
	},
	["muse.w11.voices.122"] = {
		"si siede di peso, i gomiti sulle ginocchia, e lascia ciondolare la testa per un po'.",
		"si lascia cadere sulla prima superficie piana a portata e resta lì, le mani a penzoloni tra le ginocchia.",
		"si mette giù con un grugnito e dà a ogni muscolo il permesso di fermarsi.",
	},
	["muse.w11.voices.123"] = {
		"si avvolge una striscia di stoffa sulle nocche, stretta, e prova la presa.",
		"riavvolge con calma la fascia consunta sull'impugnatura dell'arma.",
	},
	["muse.w11.voices.124"] = {
		"dà una rapida occhiata all'equipaggiamento: c'è tutto, è tutto allacciato, è tutto lercio.",
		"si dà un'occhiata veloce: è tutto al suo posto, anche se non proprio presentabile.",
	},
	["muse.w11.voices.125"] = {
		"fa un sorriso storto, come davanti a uno scherzo che il mondo {g:gli|le} ha giocato.",
		"fa una breve risata amara e scuote la testa.",
	},
	["muse.w11.voices.126"] = {
		"fulmina con lo sguardo la strada davanti, come se fosse in debito con {g:lui|lei}.",
		"rivolge al cammino davanti un'occhiata lunga e poco amichevole.",
	},
	["muse.w11.voices.127"] = {
		"traccia nell'aria una linea lenta con un dito, seguendo un percorso che vede solo {g:lui|lei}.",
		"indica vagamente una direzione, poi un'altra, poi abbassa la mano, senza aver deciso.",
	},
	["muse.w11.voices.128"] = {
		"dà un calcio a un sassolino e lo segue per qualche passo, come in un gioco da soli.",
		"spinge distrattamente un sassolino con la punta dello stivale.",
	},
	["muse.w11.voices.129"] = {
		"annuisce lentamente, d'accordo con una voce interiore, poi scuote la testa, di nuovo in disaccordo.",
		"discute qualcosa in silenzio, le sopracciglia che salgono e scendono, e sembra avere la peggio.",
	},
	["muse.w11.voices.130"] = {
		"raddrizza una cinghia storta, poi quella accanto, poi tutte quante, in un improvviso accesso d'ordine.",
		"si rassetta con gesti rapidi ed efficienti, come se fosse imminente un'ispezione.",
	},
	["muse.w11.voices.131"] = {
		"resta immobile per un momento, la mascella contratta, aspettando che qualcosa dentro si posi.",
		"chiude gli occhi per un istante, e li riapre su un viso più duro di prima.",
	},
	["muse.w11.voices.132"] = {
		"sorride all'improvviso, largo e senza pentimenti, a qualcosa che nessun altro vede.",
		"si apre in un ghigno, di quelli che promettono guai a qualcuno.",
	},
	["muse.w11.voices.133"] = {
		"batte un piede, poi l'altro, per sistemarsi bene negli stivali.",
		"dondola dal tallone alla punta e ritorno, assestando il peso.",
	},
	["muse.w11.voices.134"] = {
		"alza un boccale immaginario verso nessuno, e brinda.",
		"fa un piccolo brindisi a mano vuota, a chiunque stia guardando.",
	},
	["muse.w11.voices.141"] = {
		"si ferma, come se un nome {g:gli|le} fosse arrivato sulla punta della lingua, e lo lascia andare senza dirlo.",
		"fa per dire qualcosa, ci ripensa e richiude la bocca.",
		"apre la bocca per parlare a qualcuno che non c'è, e la richiude con un piccolo sorriso storto.",
	},
	["muse.w11.voices.142"] = {
		"stringe la presa sull'arma finché le nocche non sporgono.",
		"aggiusta la presa sull'arma, finché non sta proprio come deve.",
		"solleva l'arma, ne studia l'equilibrio con la fronte aggrottata e sposta la presa di un dito.",
	},
	["muse.w11.voices.143"] = {
		"alza una mano in segno di saluto verso nessuno in particolare, così, per sicurezza.",
		"fa un cenno cortese al nulla, come si fa con uno sconosciuto per strada.",
		"accenna un saluto con la mano in nessuna direzione precisa, e sembra un po' in imbarazzo.",
	},
	["muse.w11.voices.144"] = {
		"lascia cadere le spalle, poi le rialza a forza di volontà.",
		"si affloscia per un attimo, poi si riprende e si raddrizza.",
		"si incurva a vista d'occhio, se ne accorge e si corregge con uno sforzo.",
	},
	["muse.w11.wonder.007"] = {
		"si sfrega i polpastrelli, come per saggiare nell'aria una carica leggerissima.",
		"alza una mano come per sentire da che parte soffi qualcosa di invisibile, poi la lascia ricadere.",
		"inclina la testa e aggrotta la fronte, come chi ha appena sentito una nota che nessuno ha suonato.",
	},
	["muse.w11.wonder.032"] = {
		"si ferma per lasciare che uno scarabeo finisca la sua traversata, con grande pazienza.",
		"segue i progressi di una bestiolina che striscia con aria sinceramente interessata, poi la scavalca con cura.",
		"si accovaccia a guardare una creaturina che bada ai fatti suoi, e non sembra avere nessuna fretta di badare ai propri.",
	},
	["muse.w11.wonder.041"] = {
		"si volta di scatto a guardare il nulla alle proprie spalle, poi ride piano di sé.",
		"trasale a un rumore minuscolo, poi scuote la testa con un mezzo sorriso imbarazzato.",
	},
	["muse.w11.wonder.052"] = {
		"raddrizza le spalle come chi sta per entrare in un'acqua gelida, e va avanti.",
		"serra la mascella, fa un cenno secco a nessuno e avanza di un passo.",
		"si ferma sull'orlo di qualcosa che vede solo {g:lui|lei}, poi prende la sua decisione.",
	},
	["muse.w11.wonder.067"] = {
		"lancia una moneta, la riprende e la mette via senza guardare quale faccia sia uscita.",
		"fa roteare una moneta sulle nocche, osservandola con l'aria di chi le sta facendo una domanda.",
		"lancia una moneta, dà un'occhiata al risultato e alza le spalle, come se avesse solo confermato qualcosa.",
	},
	["muse.w11.wonder.068"] = {
		"si ferma, le labbra che scorrono mute su poche parole, poi riprende come se niente fosse.",
		"china il capo per il tempo di qualche parola sommessa, e lo rialza senza spiegazioni.",
	},
	["muse.w11.wonder.069"] = {
		"si stacca un riccio di bardana dalla manica, ne studia gli uncini minuscoli con interesse e lo getta via con un colpetto.",
		"tira fuori da una piega della stoffa un seme vagabondo, lo gira alla luce e invece di buttarlo se lo mette via.",
	},
	["muse.w11.wonder.070"] = {
		"osserva un granello di polvere che gira piano nell'aria, come se fosse la cosa più interessante del mondo.",
		"segue con gli occhi qualcosa di minuscolo che fluttua nell'aria, finché non sparisce.",
	},
	["muse.w11.wonder.082"] = {
		"tende il palmo aperto come per invitare qualcosa di piccolo e alato a posarsi, e sorride quando non arriva niente.",
		"porge all'aria una mano distesa, immobile, come chi aspetta che una creatura timida si avvicini.",
		"tiene una mano aperta e ferma per un po', paziente come un ramo, poi la abbassa con una piccola alzata di spalle.",
	},
	["muse.w11.wonder.083"] = {
		"studia a lungo le linee del proprio palmo, come se potessero essere cambiate.",
		"gira la mano da una parte e dall'altra, leggendone le pieghe come se nel frattempo qualcuno ci avesse scritto sopra.",
	},
	["muse.w11.wonder.084"] = {
		"bussa due volte sul proprio zaino, rapido e furtivo, come si fa per scaramanzia.",
		"batte tre volte una nocca contro una fibbia, poi si guarda intorno sperando che nessuno abbia visto.",
		"incrocia due dita dietro la schiena, con molta discrezione, come se la fortuna stesse guardando.",
	},
	["muse.w11.wonder.085"] = {
		"alza gli occhi per un istante verso niente di preciso, con l'aria di chi fa una domanda.",
		"solleva lo sguardo per un attimo, come per controllare se lassù qualcuno stia prestando attenzione.",
	},
	["muse.w11.wonder.086"] = {
		"disegna nell'aria un piccolo cerchio con un dito, distrattamente, poi sembra accorgersene e si ferma.",
		"traccia nell'aria una forma qualunque con la punta del dito, e la lascia incompiuta.",
	},
	["muse.w11.wonder.087"] = {
		"si immobilizza, come se qualcuno avesse pronunciato il suo nome da molto lontano, poi scaccia la sensazione.",
		"si blocca di colpo e volta la testa verso un suono che non c'è più.",
		"resta immobile per mezzo istante, ascoltando il silenzio come se avesse appena detto qualcosa.",
	},
	["muse.w11.wonder.088"] = {
		"appoggia per un momento il palmo a terra, come per controllare che ci sia ancora.",
		"si accovaccia e preme una mano sul suolo, a capo chino, come se ascoltasse attraverso di esso.",
	},
	["muse.w11.wonder.089"] = {
		"chiude qualcosa di minuscolo nel cavo delle mani, lo osserva da vicino, poi le apre e lo lascia andare.",
		"toglie dalla strada una bestiolina che striscia e la posa altrove con una cura sorprendente.",
	},
	["muse.w11.wonder.090"] = {
		"conta piano fino a tre muovendo appena le labbra, e al tre si muove.",
		"fa un cenno secco a se {g:stesso|stessa}, il piccolo assenso privato di una decisione che non verrà ridiscussa.",
	},
	["muse.w11.wonder.091"] = {
		"aggrotta la fronte guardando la propria ombra, come se avesse appena fatto qualcosa che non doveva.",
		"lancia un'occhiata alla propria sagoma scura per terra, poi altrove, con l'aria di chi tiene d'occhio un compagno poco affidabile.",
	},
	["muse.w11.wonder.092"] = {
		"fa un piccolo inchino ironico a nessuno in particolare, come per ringraziare la fortuna dell'ultimo tratto.",
		"si tocca un cappello immaginario rivolto al mondo intero, per motivi che tiene per sé.",
	},
	["muse.w12.coin.013"] = {
		"si porta la borsa accanto all'orecchio e la scuote piano, in ascolto come un guaritore davanti a un petto debole.",
		"scuote appena la borsa vicino all'orecchio, e la risposta fioca non sembra {g:rassicurarlo|rassicurarla} granché.",
	},
	["muse.w12.coin.032"] = {
		"divide una manciata di monete in due mucchietti, ciò che va speso e ciò che si potrebbe risparmiare, e il secondo perde ogni discussione.",
		"separa le monete in un mucchio per i bisogni e uno per le speranze, poi fa scivolare in silenzio quasi tutte le speranze dall'altra parte.",
	},
	["muse.w12.coin.051"] = {
		"strofina una moneta annerita sulla manica finché non riaffiora un volto consumato, e lo studia come per ricordare dove l'ha già visto.",
		"lucida una moneta opaca sul polsino, socchiudendo gli occhi su ciò che un tempo vi era impresso.",
	},
	["muse.w12.coin.052"] = {
		"riallaccia i lacci della borsa con un doppio nodo, poi con un terzo, come se le monete dentro stessero tramando qualcosa.",
		"stringe il cordone della borsa più del necessario e lo ferma con un nodo testardo, per nulla {g:fiducioso|fiduciosa} nelle intenzioni del contenuto.",
	},
	["muse.w12.coin.053"] = {
		"tiene un piccolo oggetto in ciascuna mano e li soppesa l'uno contro l'altro, con la faccia seria di chi deve decidere quale vendere.",
		"rigira un ninnolo, poi un altro, chiaramente {g:intento|intenta} a calcolare quale dei due un mercante pagherebbe di più e quale dei due {g:gli|le} mancherebbe di meno.",
	},
	["muse.w12.coin.054"] = {
		"guarda uno stivale consumato, poi la borsa, poi ancora lo stivale, come se i due stessero trattando e nessuno volesse cedere.",
		"lancia un'occhiata a una cucitura aperta, poi alla borsa che porta alla cintura, e sembra fare da arbitro a una lite tra le due.",
	},
	["muse.w12.coin.055"] = {
		"liscia un pezzetto di carta spiegazzato con una cifra scritta sopra, la legge, e lo ripone con la faccia lunga.",
		"apre un bigliettino con una somma scarabocchiata, sospira davanti alla cifra e lo ripiega più piccolo, come se così potesse rimpicciolirla.",
	},
	["muse.w12.coin.056"] = {
		"rovescia una tasca, trova una moneta di rame solitaria impigliata nella cucitura e la saluta come una vecchia conoscenza.",
		"scova una moneta dispersa nell'angolo di una tasca e la guarda con sincero affetto, come se fosse rientrata da sola.",
	},
	["muse.w12.coin.057"] = {
		"chiude il pugno sulle ultime poche monete e lo tiene così per un momento, come si terrebbe un uccellino.",
		"ripiega le dita sulle poche monete rimaste e tiene ferma la mano per un po', con cura, come se potessero volare via.",
	},
	["muse.w12.coin.058"] = {
		"traccia in aria con un dito una rapida colonna di numeri, li somma e aggrotta la fronte davanti al totale sospeso lì.",
		"scrive una somma sul niente con la punta di un dito, fa il riporto e lancia un'occhiataccia al risultato invisibile.",
	},
	["muse.w12.coin.059"] = {
		"ripone la borsa con il gesto fermo e definitivo di chi ha appena detto di no a una tentazione.",
		"rimette la borsa alla cintura con un colpetto deciso: la faccenda di un piccolo lusso è chiaramente chiusa.",
	},
	["muse.w12.coin.060"] = {
		"fissa a lungo una sola moneta nel palmo, come se fosse la moneta a dover decidere qualcosa.",
		"guarda una moneta posata sulla mano aperta, immobile, come chi aspetta che sia lei a dare un parere.",
	},
	["muse.w12.coin.061"] = {
		"si guarda intorno muovendo le labbra, dando un prezzo a tutto ciò che vede per pura abitudine, e arriva a un totale che chiaramente non {g:gli|le} piace.",
		"fa scorrere uno sguardo da stimatore su tutto ciò che ha vicino, come fanno i mercanti, e la somma non sembra {g:impressionarlo|impressionarla}.",
	},
	["muse.w12.coin.062"] = {
		"sorride un istante al nulla, con l'aria di chi ricorda un affare andato benissimo.",
		"ridacchia tra sé, {g:contento|contenta} in silenzio, come chi ha spuntato un prezzo onesto e anche qualcosa in più.",
	},
	["muse.w12.craft.004"] = {
		"dispone qualche piccolo attrezzo in fila ordinata, li usa uno dopo l'altro e li rimette via nell'ordine in cui sono usciti.",
		"tira fuori un modesto corredo di cianfrusaglie utili, lo usa pezzo per pezzo e lo ripone esattamente com'era.",
	},
	["muse.w12.craft.010"] = {
		"allenta un nodo ostinato con la punta di un'unghia, paziente come chi non ha nessun altro posto dove andare.",
		"scioglie un nodo stretto troppo, filo dopo filo, senza perdere la pazienza nemmeno per un momento.",
	},
	["muse.w12.craft.015"] = {
		"prova a infilare un ago, sbaglia, strizza gli occhi, sbaglia ancora una volta e alla fine ci riesce con l'aria di chi l'aveva previsto fin dall'inizio.",
		"punta il filo verso la cruna dell'ago più volte, borbotta qualcosa di poco gentile e al tentativo seguente lo fa passare.",
	},
	["muse.w12.craft.024"] = {
		"strofina un po' di grasso su una fibbia dura finché non si muove senza un suono.",
		"lavora un pizzico di grasso in un fermaglio che cigola, aprendolo e chiudendolo finché non tace.",
	},
	["muse.w12.craft.032"] = {
		"dà uno strattone deciso a ogni cinghia, una dopo l'altra, come se facesse a ciascuna una domanda.",
		"fa scorrere una mano lungo la fila di fibbie, provandole con un breve strappo prima di passare oltre.",
	},
	["muse.w12.craft.040"] = {
		"solleva una cinghia appena riparata per esaminarla, la gira da una parte e dall'altra e approva con un piccolo cenno del capo.",
		"finisce una riparazione, le dà uno strattone deciso e sembra segretamente {g:soddisfatto|soddisfatta} quando regge.",
	},
	["muse.w12.craft.044"] = {
		"svuota una borsetta, guarda {g:accigliato|accigliata} un groviglio di spago, fil di ferro e filo, e passa un bel po' a districarlo.",
		"tira fuori da una tasca un groviglio disperato di cordino e si mette a scioglierlo con cupa determinazione.",
	},
	["muse.w12.craft.051"] = {
		"rigira tra le dita un piccolo attrezzo consumato, il pollice nell'incavo scavato da altri pollici tanto tempo fa.",
		"osserva la conca liscia sul manico di un vecchio attrezzo, e ci posa dentro il proprio pollice.",
	},
	["muse.w12.craft.058"] = {
		"stacca coi denti l'estremità del filo, la annoda e resta un momento a guardare il nulla.",
		"dà l'ultimo punto, spezza il filo coi denti e lascia riposare il lavoro sulle ginocchia.",
	},
	["muse.w12.craft.064"] = {
		"nota l'estremità sfilacciata di una cinghia e la stringe fra pollice e indice, come per prendere un appunto.",
		"si accorge di un bordo sfilacciato sul suo equipaggiamento, aggrotta la fronte e per ora lo nasconde alla vista.",
	},
	["muse.w12.craft.069"] = {
		"riallaccia un laccio allentato con dita svelte ed esperte, senza nemmeno abbassare lo sguardo.",
		"si china a sistemare un laccio che scivola ed è già in piedi prima che il nodo si sia assestato.",
	},
	["muse.w12.craft.075"] = {
		"rifà lo zaino con grande cura, fa un passo indietro e trova un piccolo oggetto ancora per terra.",
		"sistema l'ultima cosa nello zaino con una pacca soddisfatta, poi nota qualcos'altro che doveva entrare per primo.",
	},
	["muse.w12.craft.080"] = {
		"liscia una toppa con il palmo della mano, piano, come si calma un animale addormentato.",
		"preme una toppa nuova con il palmo e ce lo tiene un momento più del necessario.",
	},
	["muse.w12.craft.087"] = {
		"fulmina con lo sguardo una fibbia appena slacciata, come se avesse detto qualcosa di villano.",
		"abbassa gli occhi su una cinghia penzolante e le rivolge lo sguardo lungo e piatto di un sergente per niente colpito.",
	},
	["muse.w12.doubt.013"] = {
		"fa un passo, si ferma e guarda indietro come se qualcosa laggiù {g:gli|le} avesse fatto una domanda.",
		"accenna a tornare sui suoi passi, ci ripensa, e poi ripensa anche al ripensamento.",
	},
	["muse.w12.doubt.019"] = {
		"alza una mano come per fare un'obiezione a qualcosa, la tiene sospesa, poi la riabbassa piano.",
		"fa per dire qualcosa, la soppesa, e alla fine la ingoia.",
	},
	["muse.w12.doubt.027"] = {
		"si massaggia la nuca con l'aria imbarazzata di chi dà ragione a qualcuno che non c'è.",
		"fa una smorfia per qualche pensiero tutto suo, borbotta «giusto» a nessuno, e lascia perdere.",
	},
	["muse.w12.doubt.039"] = {
		"resta immobile a rigirarsi in testa qualcosa che chiaramente non si risolverà in fretta.",
		"fissa a lungo il terreno, {g:accigliato|accigliata}, come chi rilegge la propria sentenza.",
	},
	["muse.w12.doubt.046"] = {
		"fa qualche passo da una parte, si ferma e si volta con l'aria di chi ha appena perso una discussione con sé.",
		"si avvia in una direzione, esita, e cambia strada scuotendo appena la testa, con rassegnazione.",
	},
	["muse.w12.doubt.054"] = {
		"fa una risatina mesta, come chi si è appena {g:colto|colta} in una piccola bugia.",
		"scuote piano la testa davanti a una sua sciocchezza privata, metà per gioco e metà no.",
	},
	["muse.w12.doubt.063"] = {
		"si mordicchia l'interno della guancia, chiaramente {g:impegnato|impegnata} a sostenere due posizioni senza vincerne nessuna.",
		"gira le mani col palmo in su, poi in giù, come una bilancia che non trova l'equilibrio.",
	},
	["muse.w12.doubt.073"] = {
		"torna indietro di qualche passo per raddrizzare una cosetta lasciata storta, poi riprende con un passo più leggero.",
		"si ferma, ripercorre un passo o due per rimettere qualcosa al suo posto, e solo allora prosegue.",
	},
	["muse.w12.doubt.081"] = {
		"conta sulle dita, i pro su una mano e i contro sull'altra, e aggrotta la fronte davanti al risultato.",
		"alza una mano, poi l'altra, soppesando due cose che non ci sono, e sospira davanti al pareggio.",
	},
	["muse.w12.doubt.089"] = {
		"alza un dito per puntualizzare qualcosa, ci ripensa a metà e trasforma il gesto in una grattatina all'orecchio.",
		"si raddrizza per ribattere, poi si sgonfia e concede la vittoria con un'alzata di spalle a qualcuno che non c'è.",
	},
	["muse.w12.doubt.094"] = {
		"raccoglie un sassolino, lo soppesa nel palmo come se fosse una domanda, e lo rimette esattamente dov'era.",
		"rigira un sassolino tra le dita, come se una faccia dicesse sì e l'altra no, e se lo mette in tasca senza decidere.",
	},
	["muse.w12.doubt.095"] = {
		"trasale a un pensiero arrivato senza invito, lo lascia restare un attimo e poi lo congeda.",
		"tace con la pazienza scomoda di chi sta ascoltando la propria coscienza.",
	},
	["muse.w12.doubt.096"] = {
		"traccia una linea nella polvere con la punta dello stivale, la studia, e la scavalca con un'alzata di spalle.",
		"segna una riga per terra con uno stivale, la guarda a lungo e alla fine la oltrepassa.",
	},
	["muse.w12.doubt.097"] = {
		"apre i pugni serrati un dito dopo l'altro, come chi lascia andare qualcosa che non valeva la stretta.",
		"distende lentamente le mani, come chi molla una discussione che non ha vinto nessuno.",
	},
	["muse.w12.humor.092"] = {
		"inciampa nel nulla, si volta a esaminare il nulla, e riprende a camminare con grande dignità.",
		"incespica su un terreno perfettamente piano e riserva al punto incriminato una lunga occhiata d'accusa.",
	},
	["muse.w12.humor.093"] = {
		"scaccia una mosca, la manca, e trasforma il gesto in una stiracchiata, come se fosse quella l'intenzione.",
		"allontana con la mano un insetto ronzante, poi un altro, e alla fine gli cede il campo.",
	},
	["muse.w12.humor.094"] = {
		"stacca una spina dalla manica, la studia e la allontana con un colpetto, come un servitore congedato.",
		"toglie un riccio di bardana da una manica, se lo ritrova attaccato all'altra mano, e per un po' ci perde la partita.",
	},
	["muse.w12.humor.095"] = {
		"saggia il terreno davanti a sé con la punta del piede, come si fa con un ponte che ha già mentito una volta.",
		"appoggia con cautela uno stivale sul tratto successivo, come se potesse non esserci.",
	},
	["muse.w12.humor.096"] = {
		"fa un inchino solenne al suolo, poi ci si siede sopra con tutte le cerimonie.",
		"si siede con la lenta solennità di chi accetta un trono, anche se il trono è soltanto la nuda terra.",
	},
	["muse.w12.humor.097"] = {
		"prova un'espressione severa ed eroica, la tiene per un momento e la lascia crollare in un sorriso.",
		"si prova addosso un cipiglio nobile, decide che non è della sua misura e lo mette via.",
	},
	["muse.w12.humor.098"] = {
		"pesta qualcosa che fa ciaf, si blocca, e decide di non guardare giù.",
		"sente qualcosa cedere, molle, sotto il piede, e prosegue con gli occhi fissi davanti a sé.",
	},
	["muse.w12.humor.099"] = {
		"fa un saltello sopra il nulla, atterra e si guarda intorno per vedere se qualcuno se n'è accorto.",
		"accenna un saltello a metà passo, senza motivo, e tira dritto fingendo che non sia successo.",
	},
	["muse.w12.humor.100"] = {
		"fa il saluto militare a uno scarabeo di passaggio, con assoluta serietà.",
		"gira con cura intorno a una bestiolina che striscia, con la cortesia dovuta a un compagno di viaggio.",
	},
	["muse.w12.humor.101"] = {
		"annuncia il proprio arrivo con una piccola fanfara canticchiata per nessuno.",
		"canticchia tra sé una breve fanfara pomposa, poi si guarda intorno come in attesa di applausi.",
	},
	["muse.w12.humor.102"] = {
		"si appoggia con disinvoltura a qualcosa che si sposta, e si ricompone con tutta la dignità reperibile su due piedi.",
		"posa il gomito su quello che si rivela il vuoto, e trasforma il barcollamento in una passeggiata pensosa.",
	},
	["muse.w12.humor.103"] = {
		"fulmina con lo sguardo un sassolino davanti ai piedi, come se fosse stato messo lì apposta, poi lo scavalca con enorme dignità.",
		"osserva con profondo sospetto un piccolo ostacolo sul proprio cammino, poi lo aggira dalla parte più lunga.",
	},
	["muse.w12.humor.104"] = {
		"borbotta 'mai più' a nessuno, col tono di chi l'ha detto spesso.",
		"scuote piano la testa e mima le parole 'mai più', senza grande convinzione.",
	},
	["muse.w12.hunger.004"] = {
		"sbuccia una mela in un'unica lunga spirale, e quando arriva in fondo ha l'aria vagamente soddisfatta.",
		"fa girare piano una mela tra le dita, staccando la buccia in un solo nastro.",
		"mette una cura enorme nello sbucciare un frutto, come se tutta la giornata dipendesse da una buccia rimasta intera.",
	},
	["muse.w12.hunger.026"] = {
		"si toglie di dosso un po' di briciole, ne trova altre in una piega dei vestiti e ci rinuncia.",
		"scuote via le briciole da una manica, poi dall'altra, con l'aria di chi ha smesso di chiedersi come ci siano arrivate.",
	},
	["muse.w12.hunger.040"] = {
		"sparge qualche briciola per terra, un'offerta per qualunque piccola creatura possa volerla.",
		"lascia cadere le ultime briciole del pasto per le piccole bocche che forse stanno a guardare.",
	},
	["muse.w12.hunger.062"] = {
		"finisce di mangiare e si lecca le dita una per una, senza la minima vergogna.",
		"si pulisce le dita sulla manica dopo l'ultimo boccone, si guarda intorno e poi se le lecca lo stesso.",
	},
	["muse.w12.hunger.077"] = {
		"assaggia una bevanda bollente con la punta della lingua, fa una smorfia e la posa ad aspettare.",
		"beve un sorso di qualcosa di troppo caldo, lo mette da parte con l'aria di chi è stato tradito, e aspetta.",
	},
	["muse.w12.hunger.078"] = {
		"toglie il tappo all'otre, beve e lo richiude con cura, come se l'acqua fosse preziosa.",
		"beve un lungo sorso d'acqua, poi un secondo più piccolo, e mette via il resto per dopo.",
	},
	["muse.w12.hunger.079"] = {
		"scuote l'otre vicino all'orecchio, per sentire quanta acqua resta.",
		"inclina l'otre, ne valuta il peso e decide di aspettare ancora un po' prima di bere.",
	},
	["muse.w12.hunger.080"] = {
		"controlla quanto resta da mangiare, lo divide a mente in pasti e ne trova uno in meno del necessario.",
		"scarta l'ultimo pezzo di pane, lo guarda per un po' e lo incarta di nuovo, per un momento peggiore.",
	},
	["muse.w12.hunger.081"] = {
		"spezza in due un pezzo di formaggio e ne studia l'interno, come se potesse nascondere un segreto.",
		"taglia una scaglia di formaggio, la assaggia piano e annuisce, come se avesse risposto bene a una domanda.",
	},
	["muse.w12.hunger.082"] = {
		"mangia piano, gli occhi socchiusi, come se il cibo più semplice meritasse tutta la sua attenzione.",
		"mastica ogni boccone con calma, senza fretta, dedicando al pasto l'attenzione di un ospite a una buona tavola.",
	},
	["muse.w12.hunger.083"] = {
		"raccoglie con una crosta l'ultimo resto dalla scodella e lascia il legno lucido.",
		"passa una crosta di pane tutto intorno alla scodella finché non resta più niente da discutere.",
	},
	["muse.w12.hunger.084"] = {
		"si mette in bocca una bacca, fa una smorfia per l'asprezza e allunga la mano per prenderne un'altra.",
		"mangia una manciata di qualcosa di piccolo e aspro, facendo una smorfia a ogni boccone senza fermarsi mai.",
	},
	["muse.w12.hunger.085"] = {
		"annusa l'aria con speranza, come se da qualche parte lì vicino ci fosse una cena, e resta {g:deluso|delusa}.",
		"alza la testa e annusa, come fa chi ha fame e si convince di sentire odore di pane.",
	},
	["muse.w12.rest.010"] = {
		"soffoca uno sbadiglio dietro il pugno, poi un secondo, e al terzo rinuncia alla dignità.",
		"prova a nascondere uno sbadiglio, non ci riesce, e lascia uscire il successivo per intero.",
	},
	["muse.w12.rest.011"] = {
		"chiude e riapre gli occhi adagio, come chi sta perdendo in silenzio una discussione col sonno, e poi li spalanca a forza.",
		"lascia calare le palpebre, le ferma a metà e le rialza con uno sforzo ben visibile.",
		"tiene gli occhi aperti per pura testardaggine, anche se loro hanno chiaramente altri programmi.",
	},
	["muse.w12.rest.021"] = {
		"si siede a gambe incrociate, le mani abbandonate sulle ginocchia, e non fa assolutamente nulla, con grande cura.",
		"si mette a terra e ci resta senza fare niente, ma facendolo per bene.",
	},
	["muse.w12.rest.029"] = {
		"si appisola un attimo lì dove si trova, il mento che cala, poi si raddrizza di scatto e si guarda intorno come se niente fosse.",
		"cede al sonno per qualche istante, la testa che ciondola in avanti, e si risveglia di soprassalto con un'aria del tutto innocente.",
	},
	["muse.w12.rest.037"] = {
		"chiude gli occhi e ascolta quel che accade lontano, come se qualcuno lo stesse raccontando apposta per {g:lui|lei}.",
		"tiene gli occhi chiusi per un po' e ascolta soltanto, il viso che si distende mentre i rumori lontani trovano il loro posto.",
	},
	["muse.w12.rest.045"] = {
		"stira le braccia in alto finché qualcosa non scrocchia, poi le lascia ricadere con un grugnito soddisfatto.",
		"si allunga verso l'alto in uno stiramento lungo e senza vergogna, lo trattiene e poi molla tutto di colpo.",
		"si stiracchia finché ogni giuntura non ha detto la sua, e ne esce con l'aria di essere {g:cresciuto|cresciuta} di due dita.",
	},
	["muse.w12.rest.055"] = {
		"sposta il peso su una gamba sola e si sistema nella postura paziente e un po' storta di chi si aspetta un'attesa lunga.",
		"si appoggia alla prima cosa solida a portata e aspetta, braccia conserte, senza alcuna fretta.",
		"si appoggia a quel che capita, incrocia una caviglia sull'altra e dà tutta l'impressione di poter aspettare per giorni.",
	},
	["muse.w12.rest.063"] = {
		"si stende sulla schiena, le braccia spalancate, e resta lì come se il terreno avesse chiesto un po' di compagnia.",
		"si allunga a terra in tutta la sua lunghezza e resta immobile, gli occhi socchiusi, un ritratto di pigrizia voluta.",
	},
	["muse.w12.rest.069"] = {
		"dispone tre sassolini e ci gioca contro se {g:stesso|stessa} a un qualche gioco inventato, e a quanto pare sta perdendo.",
		"si inventa un piccolo gioco con quel che ha a portata di mano e ci gioca con assoluta serietà, finché non smette di divertirsi.",
	},
	["muse.w12.rest.075"] = {
		"appoggia i piedi sulla prima cosa che li regga e sospira come chi finalmente si sente capito.",
		"trova qualcosa su cui posare i piedi e ce li mette con una soddisfazione enorme.",
	},
	["muse.w12.rest.084"] = {
		"si appoggia all'indietro sulle mani e guarda il mondo sbrigare le sue faccende, senza la minima intenzione di unirsi.",
		"segue quel che si muove nei dintorni con l'interesse mite e senza fretta di chi non ha nessun posto dove andare.",
	},
	["muse.w12.rest.089"] = {
		"assume un atteggiamento di profondo ozio, poi si guarda attorno come a sfidare chiunque a obiettare.",
		"si mette {g:comodo|comoda} con l'aria di chi intende restarci, qualunque cosa abbia in serbo il mondo.",
	},
	["muse.w12.sayings.106"] = {
		"borbotta metà di un detto dei nani, qualcosa sulla pietra e la pazienza, ne perde la fine e alza le spalle.",
		"mormora qualche parola di un proverbio nanico, qualcosa sulla pietra e sull'attesa, e non sembra ricordare come finisce.",
	},
	["muse.w12.sayings.107"] = {
		"ripete piano un detto dei mercanti goblin, contando sulle dita come per controllare se i conti tornano.",
		"dice a mezza voce un proverbio goblin, qualcosa sul profitto e la pazienza, poi aggrotta la fronte come se facesse le somme.",
	},
	["muse.w12.sayings.108"] = {
		"annuisce piano tra sé, rigirando qualche detto tauren sulla terra, e pare trovarlo più pesante del previsto.",
		"resta in silenzio su un proverbio tauren mezzo dimenticato, muovendo le labbra sulle parole, e fa un piccolo cenno lento col capo.",
	},
	["muse.w12.sayings.109"] = {
		"sbuffa con un mezzo sorriso per un detto da marinai tornato chissà da dove, di quelli che fanno ridere solo dopo un lungo viaggio.",
		"ride una volta, piano, per qualche proverbio di bordo riaffiorato dal nulla, e non lo spiega a nessuno.",
	},
	["muse.w12.sayings.110"] = {
		"pronuncia senza voce un detto troll sulla pazienza, lentamente, come se la lentezza ne facesse parte.",
		"ripete un proverbio troll sull'attesa, molto adagio, come se a dirlo in fretta se ne guastasse il senso.",
	},
	["muse.w12.sayings.111"] = {
		"raddrizza le spalle al ricordo di qualche detto orchesco sull'onore, come se fosse rivolto proprio a {g:lui|lei}.",
		"si raddrizza per un proverbio degli orchi sull'onore tornato in mente all'improvviso, con l'aria di chi si sente sfidato.",
	},
	["muse.w12.sayings.112"] = {
		"ricorda qualche detto kaldorei su quanto a lungo si ricordi un bosco, e prosegue con un po' più di cautela.",
		"sembra rammentare un proverbio kaldorei sulla lunga memoria degli alberi, e va avanti con un tocco più gentile.",
	},
	["weather.clear.landmark.w38.top.001"] = {
		"abbraccia {landmark} con lo sguardo, da un capo all'altro: per una volta l'aria non nasconde niente.",
		"si ferma a guardare {landmark}: nell'aria limpida ogni contorno è netto, come tracciato a penna.",
	},
	["weather.clear.subzone_enter.w38.top.001"] = {
		"{subzone}. Con un'aria così limpida, se sbaglio strada non ho scuse.",
		"Ecco {subzone}. Il tempo sereno è sincero: insieme al resto mostra anche le crepe.",
	},
	["mood.coast.muse.w39.city.001"] = {
		"Il mare ripete la stessa cosa da prima che ci fosse qualcuno ad ascoltare. Ho conosciuto gente così, e non ho sposato nessuno di loro.",
		"Sulla costa ci vivrei, credo. Mi lamenterei del sale, e a chi viene in visita direi che non ci faccio caso.",
	},
	["mood.deep.subzone_enter.w39.city.001"] = {
		"{subzone}. Chi gli ha dato un nome era quaggiù, in fondo come noi, e si è preso lo stesso la briga.",
		"Me lo ripeto due volte, {subzone}, così lassù, quando lo racconterò, saprò almeno come chiamarlo.",
	},
	["mood.mountain.landmark.w39.city.001"] = {
		"arriva a {landmark} con passo lento e uguale, come ci si presenta a chi ha più anni di noi.",
		"si ferma poco prima di {landmark}, trova l'equilibrio, e soltanto allora alza gli occhi.",
	},
	["mood.mountain.muse.w39.city.001"] = {
		"Chi vive in montagna ti spiega la strada con sopra e sotto. Ho provato a spiegarmi così la vita, e non è più chiara.",
		"Quassù è difficile portare rancore. Pesa, e quasi tutti i miei li ha messi nel sacco qualcun altro.",
	},
	["mood.mountain.muse.w39.city.002"] = {
		"In montagna, se chiedi quanto manca, rispondono sempre che è lì dietro. Non è una bugia. È antipatia.",
		"Ho stabilito che questo è un tratto in piano. Non contraddirmi, ne ho bisogno.",
	},
	["mood.mountain.subzone_enter.w39.city.001"] = {
		"{subzone}. Un nome che qualcuno avrà gridato da un versante all'altro finché non è rimasto.",
		"E questo è {subzone}. Quassù non si spreca un nome per un posto dove non si sta in piedi. Un po' mi rassicura.",
	},
	["mood.plains.landmark.w39.city.001"] = {
		"{landmark}! Lo vedo da così tanto che ormai mi sembra di conoscerlo.",
		"In pianura un posto non ti sorprende: ti aspetta. Bene, {landmark}, eccomi qua.",
	},
	["mood.plains.muse.w39.city.001"] = {
		"In pianura una discussione la vedi arrivare un'ora prima. C'è tutto il tempo di perderla come si deve.",
		"Con tutto lo spazio che c'è, riesco comunque a incontrare l'unica persona a cui devo dei soldi.",
	},
	["mood.ruin.muse.w39.city.001"] = {
		"In una terra di rovine finisco sempre per trovare un angolo in ordine, e per chiedermi chi lo tiene così, e per chi.",
		"Di che cosa discutevano, l'ultima settimana? Spero di una sciocchezza. Una pentola prestata e mai resa.",
	},
	["time.night.muse.w39.city.001"] = {
		"Di notte parlo molto meglio. Vinco liti intere, con anni di ritardo, e non c'è nessuno a darmi ragione.",
		"Certe cose dette anni fa tornano di notte, educatissime, a chiedermi se le pensavo davvero.",
	},
	["weather.rain.muse.w39.city.001"] = {
		"La pioggia trova nel mantello proprio il buco che il sarto giurava non ci fosse. Assumerei la pioggia e licenzierei il sarto.",
		"C'è sempre una goccia che scende lungo il collo, con calma. Non la combatto più: abbiamo un accordo.",
	},
}, "base_exploration")
