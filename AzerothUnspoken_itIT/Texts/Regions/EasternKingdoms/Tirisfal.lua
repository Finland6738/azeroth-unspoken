-- Italian texts of the regional pack eastern_tirisfal (content wave W01). The rules are in AzerothUnspoken_EasternKingdoms/Tirisfal.lua.
local AU = AzerothUnspoken

AU:RegisterRegionalTexts("tirisfalglades", "itIT", "eastern_tirisfal", [==[
	["tir.battle.scarlet.01"] = {
		"Che stendardo pulito, crociato. Rimediamo subito.",
		"Volevi purificare le Radure col fuoco. Hai scelto il campo sbagliato.",
	},
	["tir.battle.zombie.01"] = {
		"affronta a viso aperto la cosa morta che barcolla; qualunque cosa fosse in vita, non ne resta nulla che possa rispondere.",
		"si para davanti al cadavere senza mente che emerge barcollando dal grigio, le mani ancora protese verso qualcosa perduto da tempo.",
	},
	["tir.journey.arrival.01"] = {
		"A terra, tra le rovine. Il pipistrello puzzava più dei canali, e non credevo fosse possibile.",
		"Terra ferma, lastricato spaccato compreso. Ho ancora le orecchie piene di battiti d'ali.",
	},
	["tir.journey.start.01"] = {
		"si leva dalle rovine su un grande pipistrello, e le Radure si aprono là sotto: campi grigi, la strada per Brill, la linea scura del bosco.",
		"si lascia portare da ali di cuoio sopra Tirisfal, con le fattorie morte stese in basso come una mappa che nessuno ha colorato.",
		"sale su ali di pipistrello nel cielo basso, mentre le torri crollate restano indietro e tutta quella terra grigioverde e malata ruota lenta là sotto.",
	},
	["tir.lm.brill.01"] = {
		"Brill. Una taverna, un cimitero e una forca, eppure in qualche modo sembra ancora un paese.",
		"Brill: case storte, una taverna affollata, e guardie che non chiedono mai a nessuno di fare piano.",
	},
	["tir.lm.deathknell.01"] = {
		"cammina tra le tombe aperte del camposanto, dove la terra è ancora smossa e la cappella ha le porte socchiuse.",
		"passa accanto alle fosse attorno alla cappella, scavate tutte dal basso anziché dall'alto.",
	},
	["tir.lowhp.01"] = {
		"Non qui. In questa terra ne giacciono già troppi, e a qualcuno non è stato nemmeno concesso di restarci.",
		"Se cado a Tirisfal, chissà cosa si rialza dopo. Tieni duro.",
	},
	["tir.muse.01"] = {
		"L'erba qui ha il colore della cenere vecchia. Non è stata la siccità: è la terra che ha smesso di voler vivere.",
		"Campi ingrigiti fin dalle radici. Qualcuno li ha arati, un tempo, aspettandosi un raccolto.",
		"I solchi sono ancora dove li ha lasciati l'aratro. È il verde che non è più spuntato.",
	},
	["tir.muse.02"] = {
		"Ricordo il peso di un cesto di mele su una strada come questa. Ricordo la stanchezza buona. Il corpo dimentica; io no.",
		"Le mie mani conoscevano il pane caldo, una volta. Ora conoscono il freddo di un'elsa, e non ho ancora deciso se mi dispiace.",
		"C'era una vita prima della tomba. Qui fuori me ne tornano dei pezzi, senza invito, come un cane che ricorda ancora la strada di casa.",
	},
	["tir.muse.03"] = {
		"osserva una nuvola di pipistrelli levarsi dal tetto di un fienile morto e sparpagliarsi sui campi grigi.",
		"alza lo sguardo mentre i pipistrelli sciamano fuori da un fienile cadente, volteggiando bassi sui solchi vuoti.",
	},
	["tir.muse.04"] = {
		"Persino le zucche, qui, hanno l'aria di essersi arrese.",
		"Bella terra da coltivare. I corvi sono d'accordo, e sono gli unici.",
	},
	["tir.muse.05"] = {
		"Stendardi rossi e bianchi sulle colline. La Crociata Scarlatta sorveglia la valle come se potesse ancora purificarla col fuoco.",
		"Lassù, su quelle torri, un crociato guarda quaggiù e vede soltanto qualcosa da epurare.",
	},
	["tir.muse.06"] = {
		"Questo era il Lordaeron, un regno dell'Alleanza. Ora ogni sagoma sulla strada può rispondere alla Dama Oscura, e nessuna mi scambierà per gente di casa.",
		"Fattorie umane, cappelle umane, tombe umane. Tutto in mano ai Reietti, ormai, e i miei colori qui sono quelli sbagliati.",
	},
	["tir.muse.07"] = {
		"Strani alleati, i Reietti. Non hanno bisogno del fuoco per scaldarsi, dormono a malapena, e mantengono la parola meglio di certi vivi che conosco.",
		"Il Capoguerra li ha chiamati alleati. E va bene: imparerò a leggere i loro silenzi, come si impara a conoscere un paese straniero.",
	},
	["tir.muse.08"] = {
		"Di notte Tirisfal tace del tutto, e quel silenzio ha gli spigoli. C'è sempre qualcosa che si muove appena oltre la luce della lanterna.",
		"La luna su queste radure è sottile, con un riflesso verdastro. Anche la notte, qui, sembra essersi ammalata.",
	},
	["tir.muse.09"] = {
		"Più su lungo la strada sorgeva la capitale di Lordaeron, la città più fiera del nord. Un principe vi tornò e uccise il padre sul trono, e il regno morì col suo re.",
		"Tutto questo era un solo regno, ricco di grano e di campane. È crollato da dentro, come marcisce il legno vecchio: te ne accorgi solo quando viene giù il tetto.",
	},
	["tir.muse.10"] = {
		"Qui non cresce niente che valga la pena di mangiare. Avanti.",
		"Campi marci, acqua marcia, sorte marcia. Non fermiamoci.",
	},
	["tir.npc.guard.01"] = {
		"Una sentinella dei Reietti, immobile come un paletto di staccionata, gli occhi sulla strada. Non si stanca mai, e qui fuori è un conforto.",
		"La sentinella mi rivolge uno sguardo lungo e vuoto, poi mi lascia passare. A Tirisfal vale come un'accoglienza calorosa.",
		"Maglia arrugginita, schiena dritta, un'arma che ha lavorato parecchio. Le sentinelle dei Reietti vegliano sulle Radure meglio di chiunque altro.",
	},
	["tir.npc.innkeeper.01"] = {
		"fa un cenno all'oste, che tiene acceso il focolare più per gli ospiti vivi che per la casa.",
		"riceve dall'oste una parola secca e cortese e la chiave di una stanza, come se i morti avessero sempre gestito locande.",
	},
	["tir.qp.01"] = {
		"Basta così. È ora di consegnare tutto, prima che le Radure si inventino nuovi guai.",
		"C'è tutto, allora. Col lavoro fatto, la strada del ritorno sembrerà più corta.",
	},
	["tir.quest.01"] = {
		"Fatto. Una cosa in meno che striscia per le Radure.",
		"Finito. Tirisfal non è più verde di prima, ma è un po' più quieta.",
		"Lavoro concluso. I campi morti si tengano i loro segreti; io mi tengo il compenso.",
	},
	["tir.quest.02"] = {
		"Un altro compito per i Reietti. Ci avevano lasciati come morti e come schiavi; rispondiamo costruendo qualcosa di nostro.",
		"Un'altra commissione sbrigata per la nostra gente. Ognuna è una pietra di una casa che il Flagello non voleva lasciarci avere.",
		"Fatto, e fatto per i Reietti. La libertà è soprattutto una fila di piccole faccende, sbrigate da chi ha scelto di farle.",
	},
	["tir.quest.03"] = {
		"intasca la ricompensa e osserva per un attimo i campi grigi prima di rimettersi in strada.",
		"accetta le monete con un breve cenno, mentre un pipistrello passa basso e sparisce nel grigio.",
	},
	["tir.sub.agamand.01"] = {
		"rallenta tra i mulini degli Agamand, dove le grandi pale girano per nessuno e i morti camminano ancora nel cortile.",
		"passa accanto ai mulini a vento cigolanti degli Agamand, mentre i morti della famiglia si trascinano tra gli edifici che un tempo possedevano.",
	},
	["tir.sub.bulwark.01"] = {
		"Il Baluardo. Oltre questo muro, le Terre Infette. Occhi aperti.",
		"È qui che i Reietti tengono la linea contro il Flagello. Attenzione, oltre il cancello.",
	},
	["tir.sub.lake.01"] = {
		"Acqua limpida, dopo tutto quel grigio. L'unica cosa di Tirisfal che non è andata a male.",
		"Il lago trattiene il cielo grigio come uno specchio. Per un istante le Radure sembrano quasi intere.",
	},
	["tir.victory.01"] = {
		"A terra, e immobile. Da queste parti i morti di rado restano giù, quindi mi godo la quiete finché dura.",
		"È finita. I campi grigi inghiottono il rumore come se nulla fosse successo, e forse per loro è così.",
	},
	["tir.victory.02"] = {
		"Uno in più per il concime delle Radure.",
		"Ecco. A Tirisfal quello non serviva comunque.",
	},
	["tir.wc.rain.01"] = {
		"alza il bavero mentre una pioggia sottile e fredda comincia a cadere sui campi morti, imperlando l'erba grigia che non ne beve una goccia.",
		"guarda la pioggia scendere su Tirisfal, acqua grigia su terra grigia, senza ammorbidire nulla.",
	},
	["tir.attack.w02.01"] = {
		"Giù, nel grigio, insieme a tutto il resto!",
		"Questa è per i campi morti!",
		"Senti? Qualcosa, in questi campi, ha ancora il polso.",
	},
	["tir.battle.w02.01"] = {
		"Un altro che non è rimasto sepolto. Diamogli una mano.",
		"Qualcuno ti ha disseppellito troppo presto. Ti rimetto a posto io.",
		"Già in piedi e in giro, eh? Per poco.",
	},
	["tir.battle.w02.02"] = {
		"Campi grigi, cielo grigio, e qualcosa che si muove nel mezzo. Occhi aperti.",
		"Qui fuori il pericolo non ringhia. Si avvicina piano mentre guardi altrove.",
	},
	["tir.battle.w02.03"] = {
		"si mette in guardia sulla terra molle e acida di Tirisfal, l'arma già alzata prima che l'avversario abbia finito di avvicinarsi.",
		"si volta ad affrontare l'assalto tra i solchi morti, gli stivali che affondano appena nella terra grigia.",
	},
	["tir.battle.w02.04"] = {
		"Tutto quello zelo, crociato, e nessuno ti ha chiesto di venire.",
		"Lordaeron non c'è più, crociato. Sventolarne i colori non la riporterà indietro.",
		"Rosso e bianco. Molto grazioso. Vediamo come reggono nel fango.",
	},
	["tir.lowhp.w02.01"] = {
		"Di tombe aperte, qui intorno, ce ne sono parecchie. Non ho intenzione di riempirne una.",
		"La terra di questo posto è già piena abbastanza. Resta in piedi.",
		"Cadere a Tirisfal è una pessima idea. Troppe cose, qui, aspettano compagnia.",
	},
	["tir.muse.w02.01"] = {
		"Le cappelle di queste colline hanno ancora le loro campane. Nessuna suona da anni, e il silenzio pesa di più per questo.",
		"Un campanile sopra gli alberi, con la corda marcita da tempo. Un tempo qualcuno la tirava per i matrimoni, immagino. Ora tiene all'asciutto le cornacchie.",
		"Qui fuori le campane pendono immobili, e il vento non basta a smuoverle. Nessun altro lo farà.",
	},
	["tir.muse.w02.02"] = {
		"Meli che ci provano ancora. Le mele sembrano buone. Io comunque non ne mangio.",
		"Il frutteto di qualcuno, inselvatichito. Ne coglierei una, ma a Tirisfal vorrei prima sapere cosa hanno bevuto le radici.",
	},
	["tir.muse.w02.03"] = {
		"guarda una cornacchia posarsi su uno steccato rotto, {g:squadrarlo|squadrarla} senza interesse e tornare alle sue faccende nel solco.",
		"passa accanto a un campo dove le cornacchie percorrono i filari in silenzio, come gente arrivata tardi a un funerale e rimasta comunque.",
		"si scosta per lasciar passare un ratto che attraversa la strada senza fretta, come se il terreno fosse suo per atto notarile.",
	},
	["tir.muse.w02.04"] = {
		"Gli speziali dei Reietti, a Brill, hanno sempre qualcosa di verde sul fuoco. Sono gentilissimi, quando si rifiutano di dirti cosa.",
		"Gli speziali sorridono come sorridono i Reietti, senza che il viso c'entri granché, e delle fiale non dicono niente.",
	},
	["tir.quest_complete.w02.01"] = {
		"Il grazie dei Reietti è secco come carta vecchia, e lungo esattamente quanto serve.",
		"Fatto. Nessuno qui alzerà un bicchiere per questo, e scopro che non mi dispiace.",
		"Finito. A Tirisfal un lavoro concluso è una piccola luce, e di piccole luci questo posto vive.",
	},
	["tir.quest_progress.w02.01"] = {
		"ripassa il compito a mente, una parte sistemata, e torna a immergersi nel grigio.",
		"si ferma al margine di un campo morto: un pezzo del lavoro alle spalle, il resto ancora là fuori tra i solchi.",
	},
	["tir.victory.w02.01"] = {
		"si scosta dal corpo e aspetta un istante, nel caso decidesse di rialzarsi.",
		"fissa la sagoma immobile nell'erba grigia per un lungo respiro, come a Tirisfal impara a fare chiunque.",
	},
	["tir.victory.w02.02"] = {
		"Chiusa. Pulire l'arma, controllare gli stivali, rimettersi in cammino. Tirisfal non premia chi indugia.",
		"Sistemato. Inutile guardare meglio cos'era. Avanti.",
		"Finita. Tirisfal resta grigia, ma adesso ha qualche dente in meno.",
	},
	["tir.victory.w02.03"] = {
		"Stavolta resta giù. Dico sul serio.",
		"E sono due volte che muori. Cerca di non arrivare a tre.",
		"Torna a dormire, vecchio mio. Nessuno verrà più a svegliarti.",
	},
	["tir.attack.w17.cry.001"] = {
		"Un regalo dalla terra di Lordaeron!",
		"Il fango di Lordaeron ha due parole per te!",
		"La polvere di Lordaeron morde!",
	},
	["tir.attack.w17.cry.002"] = {
		"Un campione per gli speziali di Brill, fresco!",
		"Campione fresco per la Royal Apothecary Society!",
	},
	["tir.attack.w17.cry.003"] = {
		"Dal Bulwark alla North Coast, Tirisfal risponde!",
		"Terra acida e tutto, Tirisfal restituisce il colpo!",
		"Da Tirisfal, risposta per le rime!",
	},
	["tir.attack.w17.cry.004"] = {
		"Adesso, finché la cappa nasconde la mossa.",
		"Lì, attraverso il grigio. Ora.",
	},
	["tir.attack.w17.cry.005"] = {
		"Una fossa di Tirisfal porta il tuo nome!",
		"Scegli una tomba, una qualsiasi: Tirisfal ne ha a centinaia!",
		"Stenditi dove Tirisfal possa tenerti!",
	},
	["tir.attack.w17.cry.006"] = {
		"Questo è per tutto ciò che la Piaga si è presa!",
		"Per il regno che è marcito sotto questo cielo!",
		"Per ogni fattoria vuota da qui al Bulwark!",
	},
	["tir.attack.w17.cry.007"] = {
		"Un po' di colore per Tirisfal!",
		"Diamo una ravvivata a Tirisfal!",
	},
	["tir.attack.w17.cry.008"] = {
		"Come le mura di Lordaeron che crollano!",
		"Giù, come le torri della vecchia capitale!",
	},
	["tir.attack.w17.cry.009"] = {
		"In fretta, prima che questo terreno malato ceda sotto i piedi.",
		"Vai, finché la terra morta regge.",
	},
	["tir.attack.w17.cry.010"] = {
		"Gli alberi morti di Tirisfal hanno più grinta di te!",
		"Marcisci tra le radici di Tirisfal!",
		"Avvizzisci, come ogni frutteto qui intorno!",
	},
	["tir.attack.w17.cry.011"] = {
		"Fresco di macina, dagli Agamand Mills!",
		"Macinato fine, come la farina degli Agamand!",
	},
	["tir.battle.w17.grave.001"] = {
		"Chi ti ha sepolto ha lavorato male. Finisco io il lavoro, e come si deve.",
		"Fuori dalla terra e dritto sulla mia strada. Pessimo percorso.",
		"Dovevi restartene sotto le zolle. Era più tranquillo per tutti e due.",
	},
	["tir.battle.w17.grave.002"] = {
		"Tombe su ogni altura di questa terra, e metà sono vuote. Combatti come se il suolo stesse ascoltando.",
		"Mezza Tirisfal è il camposanto di qualcuno. Occhio ai piedi.",
	},
	["tir.battle.w17.grave.003"] = {
		"raddrizza le spalle mentre la cosa morta avanza, con la terra grigia ancora incrostata nelle giunture.",
		"si gira verso la cosa risorta senza arretrare di un passo.",
		"si puntella coi talloni nella terra grigia, mentre la cosa morta si avvicina barcollando.",
	},
	["tir.battle.w17.grave.004"] = {
		"Questa terra ha inghiottito gente migliore di te. Vieni a vedere se ha ancora fame.",
		"Quel che cade su questo terreno ci resta. Vediamo chi dei due sarà.",
		"Vieni sul grigio, allora. A questo terreno uno in più non dispiace mai.",
	},
	["tir.battle.w17.grave.005"] = {
		"Qui si sono scavate più fosse di quante se ne siano riempite. Sistemiamo il conto?",
		"Stenditi in questa terra e nessuno ti distinguerà dagli altri.",
		"Il vecchio regno ha sempre avuto talento per i cimiteri. Non sprechiamone uno.",
	},
	["tir.battle.w17.grave.006"] = {
		"Qualcuno ha lavorato questa terra con quelle mani. Adesso sanno solo afferrare.",
		"Ai piedi ha gli stivali di un contadino. Chi li calzava se n'è andato da tempo; resta solo la presa che cerca.",
		"Non guardare i vestiti. I vestiti sono la parte peggiore.",
	},
	["tir.battle.w17.grave.007"] = {
		"Tutto ossa e niente educazione. I pezzi li metto in fila dopo.",
		"Sferragli come un carro pieno di stoviglie. Vediamo come vai in pezzi.",
		"Lì dentro non c'è niente da colpire, solo cardini. Per fortuna i cardini si rompono.",
	},
	["tir.battle.w17.grave.008"] = {
		"Attraverso l'erba morta, allora. Ti vengo incontro a metà strada.",
		"Attraversa il grigio, se hai il fegato. Non ne cedo un palmo.",
		"Questo pezzo di nulla color cenere, per adesso, è mio. Prenditelo, se ci riesci.",
	},
	["tir.battle.w17.grave.009"] = {
		"Terreno spugnoso, inacidito. Peso basso, niente affondi, lascia che venga.",
		"Il suolo di Tirisfal cede un poco a ogni passo. Si combatte coi fianchi, non con le punte dei piedi.",
		"La terra morta scivola. Passi corti.",
	},
	["tir.battle.w17.grave.010"] = {
		"alza la guardia, e gli steli grigi scricchiolano attorno agli stivali.",
		"sposta i piedi nell'erba fragile; per un istante, in tutta Tirisfal, non si muove nient'altro.",
	},
	["tir.battle.w17.grave.011"] = {
		"Da anni a Tirisfal nessuna campana suona per un funerale. Nessuna suonerà per te.",
		"Qui fuori nessuno rintocca più per chi cade. Tienilo a mente.",
		"Le cappelle del Lordaeron hanno scordato le campane a morto. Nessuno gliele ricorderà per te.",
	},
	["tir.battle.w17.rot.001"] = {
		"Saccheggi tombe per il Flagello, gnoll? I morti di qui hanno qualcosa da dire.",
		"Scavi dove non dovresti, Rot Hide. Vediamo se riesci a scavarti fuori da questa.",
		"Giù le zampe dalle tombe, cagnaccio. Sono già prenotate.",
	},
	["tir.battle.w17.rot.002"] = {
		"Piaga in ogni manciata di questa terra. Niente ferite di troppo.",
		"Qualunque colpo prenda in questo scontro, lo prendo su terra appestata. Meglio prenderne pochi.",
		"Terra malata, aria malata. Facciamo presto.",
	},
	["tir.battle.w17.rot.003"] = {
		"Prima o poi, a Tirisfal, marcisce tutto. Comincia tu.",
		"È bravissima a far marcire, questa terra. Diamole qualcosa su cui lavorare.",
	},
	["tir.battle.w17.rot.004"] = {
		"si prepara nella cappa malsana che grava sulla terra, ogni sagoma ai margini incerta.",
		"pianta i piedi mentre il velo grigioverde di Tirisfal confonde i contorni dell'aggressore.",
		"strizza gli occhi nella cappa malsana, e qualcosa {g:gli|le} piomba addosso.",
	},
	["tir.battle.w17.rot.005"] = {
		"Non muoverti. Agli speziali di Brill servono sempre campioni.",
		"Saresti un bell'esemplare per la Royal Apothecary Society. Vediamo di raccoglierti.",
		"Agli speziali farebbe comodo dare un'occhiata dentro di te. Permetti.",
	},
	["tir.battle.w17.rot.006"] = {
		"Le ferite, a Tirisfal, si infettano. Che sia una cosa pulita e rapida.",
		"In questa terra niente guarisce bene. Meglio non averne bisogno.",
	},
	["tir.battle.w17.rot.007"] = {
		"La Piaga si è presa un regno intero. Questo scontro non se lo prende.",
		"Qui è caduto un regno intero. Non ho intenzione di fargli compagnia.",
		"Il male del Lordaeron si è preso un regno. Tu non ti prendi niente.",
	},
	["tir.battle.w17.rot.008"] = {
		"prende posizione sulla terra inacidita di Lordaeron, senza fretta, come se il suolo {g:gli|le} dovesse almeno questo.",
		"accoglie l'assalto sulla terra contaminata dalla Piaga, senza cedere un passo.",
		"tiene la posizione sul suolo malato, senza fretta.",
	},
	["tir.battle.w17.rot.009"] = {
		"La Piaga mi ha fatto e la Dama Oscura mi ha liberato. Nessuna delle due mi ha consegnato a te.",
		"Contro la Piaga ho già perso una volta. Una seconda, e nello stesso paese, no.",
	},
	["tir.battle.w17.rot.010"] = {
		"Arrivi tardi. La Piaga è arrivata prima, e io sono solo la seconda cosa peggiore di questi campi.",
		"Prima la Piaga, poi il Flagello, adesso io. Tirisfal non ha mai fortuna.",
	},
	["tir.battle.w17.rot.011"] = {
		"Persino combattere, qui, è come disturbare la stanza di un malato. Finiamola.",
		"Tutta la terra giace malata sotto la sua cappa grigia. Uno scontro quasi non si nota.",
		"Combattere in una terra malata. Poco rumore, e poco tempo.",
	},
	["tir.battle.w17.scarlet.001"] = {
		"La torcia in una mano, la predica nell'altra. Quale lasci cadere per prima?",
		"Tutto quello che hai giurato di salvare è già cenere, crociato.",
		"Predichi a voce molto alta, per uno che sta per perdere, crociato.",
	},
	["tir.battle.w17.scarlet.002"] = {
		"Erano gente di Lordaeron, un tempo. Il lutto è inacidito dentro di loro e ha cominciato a chiamarsi giustizia.",
		"Sotto quello zelo c'era un contadino, o un fabbro, di questo regno. Lo zelo se n'è mangiato quasi tutto.",
		"Un tempo, gente di questo regno. Adesso, solo il suo fuoco.",
	},
	["tir.battle.w17.scarlet.003"] = {
		"Tienti le torce. Tirisfal ha bruciato abbastanza per la tua causa.",
		"La tua crociata combatte ancora una guerra che le è finita sopra la testa.",
		"Metti giù il fuoco, crociato. Qui non è rimasto niente che valga la pena di bruciare.",
	},
	["tir.battle.w17.scarlet.004"] = {
		"pianta i piedi davanti al crociato, il cui rosso e bianco è l'unico colore acceso per un miglio intorno.",
		"si gira verso il fanatico della Scarlet Crusade, che avanza gridando come se le grida bastassero a vincere.",
		"regge la carica del crociato, tunica bianca contro tutto quel grigio.",
	},
	["tir.battle.w17.scarlet.005"] = {
		"In fretta e in silenzio. A Tirisfal ogni scontro può attirare la Scarlet Crusade.",
		"Facciamola breve. Le pattuglie della Scarlet Crusade vanno dove sentono rumore.",
		"Sbrigati, prima che i crociati sentano.",
	},
	["tir.battle.w17.scarlet.006"] = {
		"Chiudiamola prima che qualche crociato fiuti il trambusto e arrivi con una torcia.",
		"In fretta, o ci toccherà pure una predica della Scarlet Crusade.",
	},
	["tir.battle.w17.scarlet.007"] = {
		"Un regno morto, e tutti qui dentro combattono ancora. Aggiungiamone uno.",
		"Questo era il cuore di Lordaeron. Ora è un posto dove ognuno combatte contro tutti, e io non faccio eccezione.",
		"Lordaeron è un cadavere, e chi ci è rimasto sopra se ne contende ancora le ossa. Io compreso.",
	},
	["tir.battle.w17.scarlet.008"] = {
		"La Scarlet Crusade da una parte, il Flagello dall'altra, e tu nel mezzo. Tirisfal è già affollata abbastanza.",
		"Tra crociati e Piaga, questa terra ha nemici d'avanzo. Uno in meno, allora.",
	},
	["tir.battle.w17.scarlet.009"] = {
		"Tutti vogliono un pezzo di Tirisfal. Mettiti in fila dietro i crociati.",
		"La Scarlet Crusade vuole questa terra bruciata, il Flagello la vuole morta. Fai la fila.",
		"C'è la coda, di nemici, a Tirisfal. Tu stai in fondo.",
	},
	["tir.battle.w17.scarlet.010"] = {
		"Il fuoco, la Piaga, e adesso tu. Queste radure hanno passato di peggio.",
		"Dopo il fuoco e la Piaga, tu non meriti neanche una riga.",
	},
	["tir.battle.w17.scarlet.011"] = {
		"Vedono una cosa da bruciare. Che guardino meglio.",
		"Per loro sono un cadavere che ha dimenticato di stare fermo. Bene. Questo cadavere si ricorda come si combatte.",
		"Epurazione, la chiamano. Che provino a epurare qualcosa che la morte l'ha già passata una volta.",
	},
	["tir.battle.w17.wild.001"] = {
		"Tutto ali e strilli. Scendi quaggiù a farlo, se hai coraggio.",
		"Vola dritto, per una volta. Ah, non ci riesci. Pazienza, vengo io.",
		"Sbatti le ali e squittisci quanto vuoi. Prima o poi devi posarti su di me.",
	},
	["tir.battle.w17.wild.002"] = {
		"Il cane di qualche fattoria, un tempo, o un suo discendente. La Piaga ha tenuto i denti e buttato via il resto.",
		"Che bestia sciagurata. Qualunque fedeltà avesse, è morta coi suoi padroni.",
	},
	["tir.battle.w17.wild.003"] = {
		"Che tu sia quel che sia, questa terra ti ha inacidito. Con l'acido me la cavo.",
		"Qui non cresce niente, tranne i guai. Vediamo che razza di guaio sei.",
	},
	["tir.battle.w17.wild.004"] = {
		"Otto zampe, otto occhi, zero giudizio. Torna nella tua tana.",
		"Hai tessuto le tue tele troppo vicino alla strada, ragno. Pessimo angolo.",
		"Troppe zampe e troppo poco cervello. Pareggiamo i conti.",
	},
	["tir.battle.w17.wild.005"] = {
		"Quel gorgoglio. A Tirisfal ogni lago sembra venire con un Vile Fin in omaggio.",
		"Murloc. Persino in un paese morto la riva trova il modo di fare baccano.",
	},
	["tir.battle.w17.wild.006"] = {
		"si mette alle spalle un tronco nero e spoglio e affronta ciò che arriva.",
		"scivola tra due alberi morti per coprirsi, gli occhi sull'aggressore.",
		"arretra contro un tronco color ardesia e attende l'urto.",
	},
	["tir.battle.w17.wild.007"] = {
		"I corvi stanno già guardando. Non regaliamogli un pasto.",
		"Persino i corvi si sono fermati a guardare. Diamo spettacolo.",
		"I corvi si sporgono dal ramo. Non deludiamoli.",
	},
	["tir.battle.w17.wild.008"] = {
		"Radici e macerie dappertutto. Prima l'appoggio, poi il nemico.",
		"Sassi smossi, radici morte, solchi di carri che hanno smesso di passare da anni. Prima i piedi, poi lo scontro.",
	},
	["tir.battle.w17.wild.009"] = {
		"Paese morto, guai vivacissimi. Fatti avanti.",
		"Fuori dalla sterpaglia morta e dritto verso di me? Audace. Poco saggio.",
	},
	["tir.battle.w17.wild.010"] = {
		"prende le misure dell'aggressore, sullo sfondo di alberi neri e spogli e di un cielo grigio e basso.",
		"valuta la minaccia, sullo sfondo muto dei boschi morti.",
	},
	["tir.battle.w17.wild.011"] = {
		"lancia un'occhiata ai corvi che guardano da un ramo morto, l'unico pubblico che Tirisfal offra mai, e si mette al lavoro.",
		"lascia ai corvi i posti in prima fila e si concentra sullo scontro.",
	},
	["tir.journey.w17.land.001"] = {
		"tocca terra sul suolo grigio e molle di Tirisfal, che cede un poco sotto i piedi, come un materasso che nessuno rivolta da anni.",
		"salta giù per l'ultimo tratto con un tonfo sordo, e la terra di Tirisfal prende l'impronta degli stivali senza un suono.",
		"si posa a terra, fa qualche passo e guarda i campi grigi tutt'intorno, come per controllare che nessuno si sia spostato.",
	},
	["tir.journey.w17.land.002"] = {
		"Di ritorno nel grigio. È l'unico paese che conosco a sembrare identico visto da sopra e da sotto.",
		"Coi piedi per terra, e Tirisfal è esattamente come l'avevo lasciata. Dubito che sappia essere altrimenti.",
	},
	["tir.journey.w17.land.003"] = {
		"atterra tra le pietre spezzate vicino alla vecchia capitale, dove una statua abbattuta giace a faccia in giù, come per la vergogna di alzare lo sguardo.",
		"scende accanto alle mura in rovina, e una lastra incrinata si muove sotto lo stivale con un rumore simile a una tosse secca.",
	},
	["tir.journey.w17.land.004"] = {
		"Giù. Il silenzio torna nell'istante in cui tocco terra, come se mi avesse aspettato proprio qui.",
		"Piedi a terra, e il silenzio di Tirisfal ritorna subito: l'unica cosa, qui, che non si allontana mai.",
	},
	["tir.journey.w17.land.005"] = {
		"Finalmente giù. Qualcuno mi indichi la strada più vicina che non sia fango.",
		"Terra. Bene. E adesso, quale di questi campi grigi porta da qualche parte?",
		"Piedi giù, ginocchia che protestano. Da qui, dov'è la strada?",
	},
	["tir.journey.w17.land.006"] = {
		"atterra sotto una pioggia sottile che gocciola da ogni ramo spoglio, e resta un attimo ad ascoltarla ticchettare sulle pietre.",
		"scende in una pioggia lenta e paziente, tra steli grigi e bagnati, e cerca la strada con lo sguardo oltre i campi.",
	},
	["tir.journey.w17.rise.001"] = {
		"si leva sopra Tirisfal, e da quassù i campi morti sembrano cuciti insieme, toppe grigie su una stoffa ancora più grigia.",
		"sale nel cielo basso mentre le fattorie là sotto si riducono a una trapunta di riquadri color cenere, con le siepi per cuciture.",
		"si stacca da terra, e tutto il paese diventa là sotto un mosaico di campi che nessuno semina da anni.",
	},
	["tir.journey.w17.rise.002"] = {
		"Da quassù la cappa che grava su Tirisfal ha un bordo. Non lo sapevo. Da qualche parte, oltre, l'erba è verde.",
		"Più in alto vedo dove la foschia malata si dirada ai confini. Tirisfal non è il mondo intero: lo sembra soltanto, laggiù.",
		"Dall'alto la foschia su Tirisfal sembra diversa: un coperchio, non un cielo. E per una volta ci sto sopra.",
	},
	["tir.journey.w17.rise.003"] = {
		"si allontana in volo sopra le rovine della capitale, con le torri spezzate che girano lente là sotto come le lancette di un orologio fermo.",
		"sale oltre i pinnacoli frantumati di Lordaeron, passando tanto rasente da distinguere le erbacce nelle crepe dei vecchi bastioni.",
		"si alza sopra la capitale in rovina e vede finalmente, distesa per intero, fin dove arrivavano un tempo le sue mura spezzate.",
	},
	["tir.journey.w17.rise.004"] = {
		"Su e via. Tirisfal vista dall'alto è più bella, ed è una cosa crudele da dire di un posto, ma è così.",
		"Lascio la terra alle spalle. Anche da quassù questo posto riesce a sembrare deluso da me.",
		"Da quassù Tirisfal sembra così tranquilla. Mente.",
	},
	["tir.journey.w17.rise.005"] = {
		"sale abbastanza in alto da distinguere gli stendardi Scarlet sulle colline lontane, minuscole macchie rosse in tutto quel grigio.",
		"prende quota finché le torri Scarlet compaiono lontane sulle loro colline, ognuna con un puntino rosso in cima.",
	},
	["tir.journey.w17.rise.006"] = {
		"Su attraverso la nebbia, e per un istante sotto non c'è più niente. Tirisfal smette semplicemente di esistere, e io resto {g:sospeso|sospesa} nella lana grigia.",
		"La terra si sfuma e poi sparisce nella nebbia. Da qualche parte là sotto c'è un paese intero, e lo prendo per buono.",
	},
	["tir.landmark.w17.mark.001"] = {
		"entra a Brill dalla via principale, oltre case storte dalle imposte rattoppate e soglie dove nessuno sta a oziare.",
		"entra tra le case di {landmark}, dove la strada è spazzata, le insegne sono ridipinte da poco e quasi tutti i volti che si girano sono morti da un pezzo.",
		"percorre tutta la via principale e fa un cenno a chi siede sui gradini del municipio, che ricambia con un'economia esatta e tutta burocratica.",
	},
	["tir.landmark.w17.mark.002"] = {
		"Brill tiene una taverna chiamata Gallows' End a portata di vista di una forca. Ai Reietti piacciono le battute semplici.",
		"La taverna qui vende più da bere che da mangiare, e ho il sospetto che la cucina preferisca così.",
	},
	["tir.landmark.w17.mark.003"] = {
		"Brill! Luci alle finestre, voci per strada. Quasi accogliente, se strizzi gli occhi.",
		"Ah, un paese con della gente dentro. E quasi tutta in piedi, per giunta.",
		"Brill, dunque. Qualcuno mi indichi la taverna prima che il cimitero si faccia strane idee.",
	},
	["tir.landmark.w17.mark.004"] = {
		"Il cimitero di {landmark} è tenuto meglio di quasi tutte le case. Qui nessuno dimentica da dove viene.",
		"Il paese tiene il suo cimitero vicino, non oltre l'ultimo steccato. Dice qualcosa su chi ci abita, adesso.",
	},
	["tir.landmark.w17.mark.005"] = {
		"osserva una figura appena risorta inciampare tra le tombe di Deathknell, provando ogni passo come se il terreno potesse rifiutarlo.",
		"passa accanto alla fila di tombe fresche di {landmark}, dove una guardia aspetta chi uscirà dalla prossima.",
		"si ferma al margine delle tombe di Deathknell mentre una guardia sorregge per il gomito qualcuno appena destato, senza sgarbo.",
	},
	["tir.landmark.w17.mark.006"] = {
		"Deathknell. Ognuna di queste tombe aperte mi sembra familiare, anche se non saprei dire quale fosse la mia, ammesso che ce ne fosse una.",
		"Terra fresca, una cappella, una guardia che aspetta accanto alle fosse. In un posto così, qualcuno come me si è rimesso in piedi e si è chiesto perché.",
	},
	["tir.landmark.w17.mark.007"] = {
		"Deathknell. Attenti alle buche: metà non hanno ancora finito di servire.",
		"Un cimitero con tutte le tombe vuote. Il segreto meglio custodito di Tirisfal, e non c'è un'anima a cui raccontarlo.",
		"Bel posticino. Vicini tranquilli, spazio in abbondanza, e le fosse già scavate.",
	},
	["tir.landmark.w17.mark.008"] = {
		"Qui i Reietti si svegliano padroni di sé, senza altra voce in testa che la propria. Terra cupa, e stranamente piena di speranza.",
		"{landmark}: un cimitero che fa da porta. Ne esce gente libera, che è più di quanto il Flagello abbia mai concesso.",
	},
	["tir.landmark.w17.mark.009"] = {
		"si ferma all'incrocio di Brill e legge i cartelli: la capitale in rovina, i mulini, il Bulwark, la costa, come se valesse ancora la pena visitarli tutti.",
		"si attarda dove la strada principale attraversa {landmark}, guardando i carri di casse e barili che cigolano verso la capitale in rovina.",
	},
	["tir.lowhp.w17.hold.001"] = {
		"Le ginocchia cedono. L'erba grigia, vista da quassù, sembra morbida. Non lo è.",
		"Non inginocchiarti. A Tirisfal chi si inginocchia lo scambiano per una lapide.",
		"Mi resta un ginocchio buono. Facciamolo valere.",
	},
	["tir.lowhp.w17.hold.002"] = {
		"Tirisfal può aspettarmi ancora un bel pezzo.",
		"Questa terra ha seppellito abbastanza. Il prossimo turno non è il mio.",
	},
	["tir.lowhp.w17.hold.003"] = {
		"Fischi nelle orecchie, mani che tremano. Una mano che trema regge comunque.",
		"È tutto ovattato, come se la cappa mi fosse entrata in testa. Passaci attraverso.",
	},
	["tir.lowhp.w17.hold.004"] = {
		"barcolla nell'erba grigia, ondeggia, e non va giù.",
		"arretra di un passo vacillando, polvere grigia sulle ginocchia, e si rialza con la mascella serrata.",
		"vacilla come uno stelo secco, si piega, e non si spezza.",
	},
	["tir.lowhp.w17.hold.005"] = {
		"Mi rifiuto di diventare concime per l'erba morta.",
		"Di sciocchi che nutrono questa terra ce n'è già abbastanza. Io non mi aggiungo.",
		"L'erba grigia non mi avrà. Non a buon mercato, almeno.",
	},
	["tir.lowhp.w17.hold.006"] = {
		"Questo corpo è già morto una volta e ha continuato a camminare. Qualche crepa in più non lo fermerà.",
		"Le ossa scricchiolano, le giunture stridono. Nella tomba ci sono già passato, ben prima di questo scontro: posso tenere duro ancora un po'.",
		"La tomba l'ho già vista. Qualche crepa in più non cambia niente.",
	},
	["tir.lowhp.w17.hold.007"] = {
		"Ha ucciso un regno, questa terra. Tu, al confronto, sei appena un graffio.",
		"Ben altro ha fatto crollare Lordaeron. E io non sono Lordaeron.",
	},
	["tir.lowhp.w17.hold.008"] = {
		"La vista si annebbia. Il grigio diventa più grigio. Scegli una sagoma e colpiscila.",
		"Ondeggia tutto. A Tirisfal è quasi il panorama di sempre. Concentrati.",
		"Grigio su grigio su grigio. Trova quello che si muove.",
	},
	["tir.lowhp.w17.hold.009"] = {
		"si accascia contro il vuoto, si regge su un ginocchio ostinato, e resta su.",
		"ondeggia sul posto, {g:malconcio|malconcia}, ma i piedi reggono.",
	},
	["tir.lowhp.w17.hold.010"] = {
		"Le guardie del Bulwark incassano di peggio ogni giorno. Posso incassare questo.",
		"Se regge il Bulwark, reggo anch'io.",
	},
	["tir.lowhp.w17.hold.011"] = {
		"Piano. Ragiona. A Tirisfal un passo nel panico non viene mai premiato.",
		"Calma. Il terreno è molle: qui inciampare vuol dire cadere.",
		"Piedi saldi. Il suolo di Tirisfal bara.",
	},
	["tir.lowhp.w17.hold.012"] = {
		"Da queste parti è pieno di cose che non restano giù. Aggiungi anche me.",
		"Qui le cose si rifiutano di restare a terra. Colgo il suggerimento.",
	},
	["tir.lowhp.w17.hold.013"] = {
		"Le giunture si bloccano. Muovile comunque, una per una, finché non obbediscono.",
		"Tutto rigido. Lavora con le spalle. Mani alte.",
		"Un paletto di staccionata, ecco cosa sono. E i paletti non cadono.",
	},
	["tir.lowhp.w17.hold.014"] = {
		"barcolla, si riprende e sputa terra grigia, ancora nello scontro.",
		"cade su un ginocchio nell'erba morta e si tira su a forza di pura testardaggine.",
		"vacilla, pianta una mano nell'erba morta e si rimette su.",
	},
	["tir.lowhp.w17.hold.015"] = {
		"Mi resta parecchia grinta. Tirisfal insegna a tutti la testardaggine.",
		"Ho la testa dura di un mulo di Tirisfal. Fatti sotto.",
	},
	["tir.lowhp.w17.hold.016"] = {
		"Ogni corpo che cade qui è un soldato regalato al Flagello. Su.",
		"Cadi qui e il Flagello si ritrova un soldato gratis. Non se ne parla.",
		"Niente soldati gratis per il Flagello. Non da me.",
	},
	["tir.lowhp.w17.hold.017"] = {
		"Non farai di me uno spaventapasseri per questi campi.",
		"Di spaventapasseri, questi campi morti ne hanno abbastanza. Cercane un altro.",
	},
	["tir.lowhp.w17.hold.018"] = {
		"Dovrai impegnarti di più. Tirisfal ci prova da anni.",
		"Più forte. Qui ci ha provato persino la terra stessa.",
	},
	["tir.muse.w17.fields.001"] = {
		"Gli steccati segnano ancora dove finiva un podere e cominciava l'altro. Non c'è più nessuno a litigare per il confine, e i pali lo tengono lo stesso.",
		"Pietre di confine tra campi morti. A qualcuno, un tempo, importava al palmo sapere quale solco fosse suo.",
		"Pali di recinto che fanno la guardia a confini che nessuno contesterà mai più.",
	},
	["tir.muse.w17.fields.002"] = {
		"si ferma accanto a un aratro rimasto piantato a metà solco, le stegole consumate da mani che non sono mai venute a finire il filare.",
		"scavalca un vomere arrugginito, mezzo sepolto nella terra grigia; il solco che stava tracciando corre ancora dritto verso il nulla.",
		"posa una mano sulla bure di un aratro abbandonato e trova il legno liscio e asciutto, lucidato da anni di lavoro interrotto di colpo.",
	},
	["tir.muse.w17.fields.003"] = {
		"La terra sa di cenere vecchia e di ferro. Non proprio di marcio: di qualcosa di più paziente del marcio.",
		"Prendi una manciata di questa terra e si sbriciola come pane bruciato. Niente, lì dentro, ha voglia di restare unito.",
		"Infili un dito nel terreno e viene fuori grigio fino in fondo. La pestilenza non si è fermata in superficie.",
	},
	["tir.muse.w17.fields.004"] = {
		"Gli spaventapasseri sono la cosa meglio tenuta di queste fattorie. Nessuno li ha avvisati che il lavoro è finito.",
		"Guarda quello spaventapasseri. Braccia aperte, a difendere il niente da nessuno. Ho conosciuto soldati meno zelanti.",
		"Ogni fattoria di Tirisfal ha perso il contadino e si è tenuta lo spaventapasseri. Qualcosa vorrà pur dire, sugli spaventapasseri.",
	},
	["tir.muse.w17.fields.005"] = {
		"Raccontano i deathguard che la pestilenza arrivò in queste fattorie dentro i sacchi di grano. Il pane la portò su ogni tavola, e da allora i campi hanno l'aria colpevole.",
		"Si è diffusa col grano: sacchi spediti dai granai, farina in ogni cucina. Difficile guardare un campo, qui, senza pensarci.",
		"Sotto tutto questo grigio c'era il grano che sfamava un regno, e poi il grano che lo ha finito.",
	},
	["tir.muse.w17.fields.006"] = {
		"si sporge sul bordo di un vecchio pozzo di fattoria e dal fondo sale soltanto un odore stantio e scuro; d'acqua, nemmeno a parlarne.",
		"lascia cadere un sasso in un pozzo asciutto accanto alla strada e aspetta a lungo il rumore, che quando arriva ha qualcosa di storto.",
	},
	["tir.muse.w17.fields.007"] = {
		"I mulini degli Agamand cigolano anche quando niente li spinge. Pietra su pietra, a macinare aria, come un vizio che gli edifici non riescono a perdere.",
		"Mulini senza grano, mugnai senza mente. Dagli Agamand il lavoro va avanti come un sogno che continua anche quando sai che è un sogno.",
		"Da lontano Agamand Mills sembra un posto operoso. Da vicino ti accorgi che lì nessuno pensa più a niente da un pezzo.",
	},
	["tir.muse.w17.fields.008"] = {
		"Tutti i fienili della valle pendono dallo stesso lato, come se si fossero stancati nello stesso momento.",
		"Fienili con la schiena spezzata, porte appese a un cardine solo. A Tirisfal è un pezzo che nessuno tira su un tetto.",
		"Quel fienile sta in piedi per puro dispetto. Lo rispetto.",
	},
	["tir.muse.w17.fields.009"] = {
		"Il cielo sopra Tirisfal ha il colore dell'acqua dei piatti e sta così basso che pare di toccarlo. Non è il tempo: è un coperchio.",
		"Quello che pesa su queste radure non si alza mai. La luce ci passa attraverso stanca, come una voce attraverso un muro.",
		"Un velo malato su ogni cosa, sempre. Dopo un po' non ci fai più caso, ed è proprio questo che mi preoccupa.",
	},
	["tir.muse.w17.fields.010"] = {
		"passa accanto a un'aia dove un'altalena di corda pende ancora da un ramo spoglio, il sedile lisciato da qualcuno che è cresciuto, o non ne ha avuto il tempo.",
		"nota un'altalena da bambini in un cortile vuoto, la corda ingrigita come tutto il resto, immobile del tutto.",
	},
	["tir.muse.w17.fields.011"] = {
		"Serve una falce? A Tirisfal ce ne sono cento abbandonate nell'erba. Poco usate. I proprietari non verranno a reclamarle.",
		"Con gli attrezzi lasciati in questi capanni si potrebbe equipaggiare un villaggio intero. Nessuno ti fermerebbe. È questo il lato triste.",
		"Rastrelli, zappe, una buona cote. Mezza fattoria di attrezzi accanto a uno steccato. Gratis, per chi non è schizzinoso.",
	},
	["tir.muse.w17.fields.012"] = {
		"Qualcosa qui cresce, dopotutto: funghi pallidi nei solchi, erbacce amare lungo i fossi. Un raccolto che può amare solo uno speziale.",
		"I campi non sono del tutto vuoti. Dove stava il grano spuntano cerchi di funghi, bianchi, grassi e molto soddisfatti di sé.",
		"Gli speziali raccolgono quei funghi pallidi a cestini interi. Almeno un raccolto, a Tirisfal, ha trovato i suoi compratori.",
	},
	["tir.muse.w17.fields.013"] = {
		"Un orto accanto a una casa colonica, le aiuole ancora bordate di pietre messe a mano. Chi l'ha fatto andava fiero di quelle linee dritte.",
		"File ordinate accanto alla porta di una casupola, erbe aromatiche diventate legnose e grigie. Qualcuno aveva pensato quest'orto per anni di cene.",
		"In questa fattoria qualcuno coltivava salvia e timo accanto alla porta, a portata di mano senza posare la pentola. Si vede ancora il sentiero consumato dai suoi passi.",
	},
	["tir.muse.w17.fields.014"] = {
		"cammina lungo un solco morto, e la terra cede a ogni passo con un sospiro morbido e secco.",
		"attraversa un campo vuoto per il lungo, seguendo i filari, quasi per rispetto verso chi li ha arati.",
		"smuove con il piede una zolla di terra grigia, che si sfalda in polvere prima di toccare il suolo.",
	},
	["tir.muse.w17.fields.015"] = {
		"Qui il grigio non è un colore solo. C'è il grigio della corteccia, della paglia dei tetti, dell'osso vecchio, e il grigio di un cielo che ha smesso di discutere.",
		"Qui fuori l'occhio comincia a smistare i grigi come un mercante smista le monete. Grigio cenere, grigio topo, grigio lapide. Un filo di verde sembra un errore.",
	},
	["tir.muse.w17.fields.016"] = {
		"Carretto rovesciato, ruote all'aria come uno scarafaggio morto. Qualcuno, una volta, aveva fretta.",
		"In quel fosso c'è un carro da fieno che aspetta un cavallo da molto, molto tempo.",
		"Metà dei carri di Tirisfal stanno nei fossi. Sono partiti tutti nello stesso momento, e nessuno teneva le redini.",
	},
	["tir.muse.w17.fields.017"] = {
		"Qualcuna di queste strade forse l'ho percorsa da {g:vivo|viva}. Non so quale. Ho deciso di non fare caso al non saperlo.",
		"Ogni Reietto, in questi campi, passa accanto a un passato. Forse anche il mio è qui fuori, da qualche parte. Lo lascio a distanza.",
		"Un cancello di fattoria, un viottolo, il muro di un frutteto. Ognuno potrebbe essere mio, di prima. Nessuno lo dice, e io non chiedo.",
	},
	["tir.muse.w17.fields.018"] = {
		"sosta al margine di un campo e piega le dita grigie e rigide, una alla volta, come i Reietti imparano a fare dopo una lunga camminata.",
		"fa girare piano un ginocchio riluttante finché qualcosa dentro non si assesta con uno scatto secco, poi prosegue tra i solchi morti senza voltarsi.",
	},
	["tir.muse.w17.fields.019"] = {
		"Di notte ogni lapide lungo la strada si merita una seconda occhiata, e qualcuna anche una terza. Non è proprio paura. Chiamiamola educazione locale.",
		"Di notte le rovine all'orizzonte scompaiono e gli alberi morti sembrano avvicinarsi alla strada. Non si è mosso niente, mi dico.",
	},
	["tir.muse.w17.fields.020"] = {
		"entra in un banco di nebbia che sa di terra umida e, sotto, di qualcosa di più dolce, e la strada davanti semplicemente smette di esistere.",
		"avanza piano nella nebbia, una mano tesa di lato, mentre le sagome di steccati e lapidi affiorano e scivolano via.",
	},
	["tir.muse.w17.fields.021"] = {
		"guarda Tirisfal da un piccolo rilievo: campi grigi, qualche albero nero, torri spezzate in lontananza, e su tutto quel velo malato, come polvere su un vecchio quadro.",
		"abbraccia con lo sguardo, da una collina, tutta la triste distesa di Tirisfal, ogni fattoria abbandonata nello stesso istante, come gli orologi di una casa fermi tutti alla stessa ora.",
	},
	["tir.muse.w17.folk.001"] = {
		"I deathguard percorrono il loro giro sempre allo stesso passo, mai più svelto, mai più lento. Se si annoiano non si vede. Non so nemmeno se possano.",
		"Un deathguard a un incrocio, l'alabarda piantata a terra, immobile. Le sentinelle vive spostano il peso da un piede all'altro. Questo non si è mosso da quando ho passato il dosso.",
		"Niente sbadigli, niente piedi battuti, niente occhiate in su per indovinare l'ora. Guardare un deathguard di guardia riposa, e un po' inquieta.",
	},
	["tir.muse.w17.folk.002"] = {
		"osserva uno speziale con un lungo grembiule di cuoio inginocchiarsi in un campo e raschiare terra grigia in un barattolo, etichettandolo con grande cura.",
		"passa accanto a uno speziale dei Reietti che sul ciglio della strada divide scarabei morti in scatoline, canticchiando qualcosa di stonato e soddisfatto.",
		"aggira la bisaccia di uno speziale lasciata aperta su una pietra, ogni fiala tappata, etichettata e allineata come un soldato in rango.",
	},
	["tir.muse.w17.folk.003"] = {
		"Gli speziali vogliono tutto in un barattolo: veleno, denti, terra, qualche occhio. Ho cominciato a tenerli d'occhio anch'io.",
		"Chiedi a uno speziale a cosa servono i barattoli e ricevi un sorriso e la parola 'ricerca'. Chiedi due volte e il sorriso si rimpicciolisce.",
	},
	["tir.muse.w17.folk.004"] = {
		"Ogni tanto qualcuno sale per la strada di Deathknell, rigido e guardingo, fissandosi le mani come se fossero di un altro.",
		"Chi è appena risorto si riconosce subito: si ferma a ogni staccionata e la fissa, cercando di ricordare a cosa servono gli steccati.",
		"Un risorto sulla strada, ancora con gli abiti della sepoltura, chiede a un deathguard la via per Brill con una voce che non usava da tempo.",
	},
	["tir.muse.w17.folk.005"] = {
		"La taverna di Brill è silenziosa come una taverna non è mai. Nessuno canta. Ogni tanto qualcuno ride, e sembra una porta che si apre su cardini arrugginiti.",
		"Tavoli, un focolare, un oste con lo strofinaccio: alla taverna di Brill non manca niente, tranne il chiasso. Lì dentro anche il silenzio ha le sue buone maniere.",
	},
	["tir.muse.w17.folk.006"] = {
		"Un orco sulla strada di Brill, che si guarda intorno come un ospite invitato a cena in un cimitero. E in effetti, è proprio così.",
		"Un tauren che attraversa Tirisfal si china sotto ogni ramo morto, educatissimo, come se gli alberi potessero offendersi.",
	},
	["tir.muse.w17.folk.007"] = {
		"Le voci dei Reietti hanno qualcosa di raschiato, come una pagina sfogliata troppe volte. Due di loro che parlano sembrano qualcuno che legge ad alta voce nella stanza accanto.",
		"I Reietti parlano meno dei vivi e intendono di più. Un'alzata di spalle di un deathguard vale un paragrafo intero.",
		"Ascolta due Reietti che contrattano e non senti alcun calore, solo parole asciuttissime posate una dopo l'altra come carte da gioco.",
	},
	["tir.muse.w17.folk.008"] = {
		"si appoggia a uno steccato dove alcuni cavalli scheletrici stanno in fila, i teschi nudi abbassati, pazienti come se aspettassero ancora la biada.",
		"guarda un cavallo scheletrico scuotere la testa ossuta facendo tintinnare i finimenti, testardo né più né meno di quelli vivi.",
	},
	["tir.muse.w17.folk.009"] = {
		"Qui fuori ogni deathguard parla della Dama Oscura come un tempo i contadini parlavano delle stagioni: qualcosa su cui fare i conti e con cui non si discute.",
		"Sylvanas ha restituito ai Reietti la loro volontà e l'ha chiesta subito indietro, in servizio. Quasi tutti sembrano trovarlo uno scambio onesto. Io non ho ancora deciso.",
		"La Dama Oscura governa da sotto le rovine, e la sua parola arriva fino all'ultimo palo di steccato di Tirisfal. Nessuno di quelli che incontro qui l'ha mai vista sorridere, e nessuno se lo aspetta.",
	},
	["tir.muse.w17.folk.010"] = {
		"Un deathguard mi ha detto che Brill non vede una vera sepoltura da anni. E non perché manchino i morti, sia chiaro.",
		"Dicono i deathguard che a Tirisfal, dalla pestilenza in poi, nessuno è stato sepolto come si deve. Non dura mai.",
	},
	["tir.muse.w17.folk.011"] = {
		"Brill tiene il cimitero più in ordine delle case: vialetti rastrellati, lapidi dritte. Un paese sa da dove viene la sua gente.",
		"Il cimitero dietro Brill riceve più cure di qualsiasi giardino di Tirisfal. È l'unico posto, da queste parti, ad avere ancora visitatori fissi.",
	},
	["tir.muse.w17.folk.012"] = {
		"guarda un deathguard sorreggere per il gomito uno sconosciuto appena risorto, metterlo rivolto verso la strada e lasciarlo andare senza una parola.",
		"vede due Reietti aiutare un terzo a scavalcare uno steccato caduto, piano, come si aiutano i vecchi soldati, senza storie.",
	},
	["tir.muse.w17.folk.013"] = {
		"I Reietti rammendano i vestiti con una cura enorme: punti fitti, toppe ai gomiti, bottoni ricuciti. Se il corpo è più difficile da aggiustare, almeno il cappotto deve tenere.",
		"Ogni cinghia oliata, ogni strappo rammendato: i Reietti tengono la loro roba con un'attenzione che si vede di rado. Qui niente si butta, se si può conservare.",
	},
	["tir.muse.w17.folk.014"] = {
		"La folla alla torre dello zeppelin è uno spettacolo: un goblin che grida le partenze, un orco aggrappato al parapetto, un Reietto che legge come se volare fosse la cosa più noiosa del mondo.",
		"Alla torre dello zeppelin i goblin parlano più svelti di chiunque a Tirisfal, e non ci vuole molto. Qui i morti se la prendono comoda.",
	},
	["tir.muse.w17.folk.015"] = {
		"Gente educata, i Reietti. Ti tengono la porta, misurano le parole e non ti chiedono mai come stai. Lo trovo riposante.",
		"Le migliori maniere di tutto il nord, i Reietti. Viene dal non avere più niente da dimostrare, immagino.",
	},
	["tir.muse.w17.folk.016"] = {
		"Non ci sono due Reietti che la portino allo stesso modo. Uno scherza su tutto; un altro, dicono i deathguard, non apre bocca da un mese. La morte ha preso a ciascuno qualcosa di diverso.",
		"Tra i Reietti c'è chi è affilato come un coltello e chi tace quasi sempre, a guardare il niente. Qualunque cosa si rialzi dalla tomba, non si rialza intera.",
		"Un Reietto canticchia al banco da lavoro; quello accanto fissa un muro per un'ora. Nessuno fa domande. Ognuno si è svegliato con quello che gli era rimasto.",
	},
	["tir.muse.w17.folk.017"] = {
		"I visitatori vivi continuano a chiedermi se qui fuori fa freddo. Sinceramente non saprei. Almeno di questo non mi tocca lamentarmi.",
		"I vivi, qui fuori, rabbrividiscono e battono i piedi. Li guardo con qualcosa di simile all'invidia, e qualcosa di simile alla pietà.",
	},
	["tir.muse.w17.folk.018"] = {
		"Malgrado tutto il suo grigiore, per l'Orda Tirisfal è terra amica. I deathguard fanno un cenno, la locanda ha una stanza, e chi veste di rosso e bianco non fa molta strada.",
		"I colori dell'Orda aprono a Tirisfal porte che a chiunque altro resterebbero chiuse. I Reietti scelgono con cura gli alleati, e poi sono leali.",
	},
	["tir.muse.w17.folk.019"] = {
		"fa un cenno a un deathguard sulla strada e riceve, dopo un lungo istante, il più piccolo dei cenni in risposta.",
		"scambia un'occhiata con un corriere dei Reietti di passaggio, che porta due dita all'elmo ammaccato e tira dritto.",
		"si scansa mentre sfila una pattuglia di deathguard: ognuno lancia un'occhiata sola, misura, e torna a guardare la strada come se avesse archiviato un giudizio.",
	},
	["tir.muse.w17.ruin.001"] = {
		"Sotto la terra la vecchia strada del re ha ancora il suo lastricato. Lordaeron costruiva strade fatte per durare, e infatti sono durate; è il resto che ha ceduto.",
		"Buona pietra sotto gli stivali, posata in squadra da muratori che si aspettavano carri e folla. Ora porta me, e ogni tanto qualcosa che si trascina.",
		"Queste strade erano fatte per il traffico di un regno: carri di grano, soldati, cortei di nozze. Sono troppo larghe per chi le percorre adesso.",
	},
	["tir.muse.w17.ruin.002"] = {
		"si ferma davanti a una pietra miliare lungo la strada: le distanze incise verso paesi che non rispondono più restano nitide sotto il lichene.",
		"toglie il muschio da un cippo stradale e legge un nome e un numero di miglia, entrambi veri, un tempo.",
	},
	["tir.muse.w17.ruin.003"] = {
		"Dai campi si distinguono ancora le torri spezzate della vecchia capitale. Anche in rovina sono la cosa più alta per miglia, e lo sanno.",
		"Le mura della capitale sono ancora in piedi, senza tetto, con un'intera città di morti là sotto. Come una corona lasciata su uno scaffale quando la testa non c'era più.",
		"Le torri di Lordaeron, spezzate ad altezze diverse, come candele spente con le dita a metà di un banchetto.",
	},
	["tir.muse.w17.ruin.004"] = {
		"Ogni borgo, qui, aveva alzato una cappella alla Luce. Le finestre ora sono buie, e certi Reietti rallentano ancora il passo quando ne incrociano una.",
		"Porte di cappelle spalancate su panche vuote. Qualunque risposta aspettasse lì dentro la gente di Lordaeron, la pestilenza è arrivata prima.",
		"Una cappella di campagna con la porta scardinata e un nido sul leggio. La Luce, se ci guarda dentro, trova ben poco da guardare.",
	},
	["tir.muse.w17.ruin.005"] = {
		"Cold Hearth Manor: il focolare freddo già nel nome. Chi l'ha battezzata aveva il dono della profezia.",
		"Una villa che porta nel nome un focolare spento. Certe famiglie i guai se li vanno a cercare.",
	},
	["tir.muse.w17.ruin.006"] = {
		"passa la mano lungo un cancello di ferro battuto arrugginito e spalancato; lo stemma di famiglia, lassù, è scheggiato fino a non potersi più leggere.",
		"oltrepassa il cancello di una bella casa andata in rovina, dove un cane di pietra sul pilastro fa ancora la guardia con mezza faccia.",
		"indugia in fondo al lungo viale di una villa, dove gli alberi ornamentali stanno morti in due file perfette, ancora al loro posto per un ospite.",
	},
	["tir.muse.w17.ruin.007"] = {
		"Quando arrivò la pestilenza, i vivi di Lordaeron fuggirono a sud con quello che riuscivano a portare. Chi non poteva correre è rimasto, e adesso gli atti di proprietà sono suoi.",
		"Il regno si svuotò in una stagione: carri su ogni strada verso sud, porte lasciate aperte alle spalle. I morti hanno ereditato tutto quello che nessuno riuscì a caricare.",
		"Quello che i profughi non riuscirono a portare è ancora qui: una culla in un solaio, una zangola accanto a una porta, un cappotto appeso a un piolo. I morti lo tengono tutto in custodia.",
	},
	["tir.muse.w17.ruin.008"] = {
		"Questo cartello indica ancora la strada per la capitale, sicurissimo di sé. Qualcuno dovrebbe dirglielo.",
		"Un cartello per Lordaeron. Dipinto di fresco, una volta. Punta verso un buco nel terreno con dentro una città.",
		"I cartelli di Tirisfal sono come i vecchi soldati: salutano ancora un re che non c'è più.",
	},
	["tir.muse.w17.ruin.009"] = {
		"Prima della pestilenza Brill era un paese di mercato pieno di vita. I Reietti hanno tenuto la locanda, la forgia e il cimitero così come li hanno trovati. Solo il cimitero ha cambiato significato.",
		"Le case di Brill hanno i tetti ripidi e le finestre strette del vecchio Lordaeron. Il paese non è cambiato; è cambiata la gente, e nemmeno del tutto.",
	},
	["tir.muse.w17.ruin.010"] = {
		"aggira un muro di cinta crollato, le cui pietre sono state portate via una alla volta, come se la terra si stesse riprendendo piano quello che aveva prestato.",
		"trova un architrave scolpito steso a faccia in su nell'erba; la casa che coronava non c'è più da tempo.",
		"indugia davanti al moncone di una colonna da giardino, la cima spezzata, un tralcio scolpito che si arrampica ancora sulla metà rimasta.",
	},
	["tir.muse.w17.ruin.011"] = {
		"Certi Reietti passano davanti a case che un tempo dovevano essere le loro. Non ne ho mai visto uno bussare.",
		"Tra i risorti di Tirisfal c'è una specie di cortesia: nessuno chiede di chi fosse questa fattoria. Troppe risposte sarebbero 'mia'.",
		"Un Reietto resta a lungo davanti al cancello di un podere, poi tira dritto senza entrare. Nessuno domanda niente. Da queste parti, non lo fa mai nessuno.",
	},
	["tir.muse.w17.ruin.012"] = {
		"Lordaeron aveva le strade migliori, il grano migliore e i cavalieri migliori del nord. Adesso ha le rovine migliori. Bisogna pur mantenere un livello.",
		"Dite quel che volete del vecchio Lordaeron: le sue rovine sono fatte per durare.",
	},
	["tir.muse.w17.ruin.013"] = {
		"Non molto tempo fa questo regno teneva gli orchi nei campi di internamento. Ora uno zeppelin dell'Orda atterra accanto alla sua capitale in rovina. La storia ha un umorismo storto.",
		"Il regno che dopo la Seconda Guerra chiuse gli orchi nei campi adesso è una rovina, e gli orchi ci passano sopra in zeppelin. Nessuno l'aveva previsto.",
		"Orchi che hanno passato anni dietro i recinti dei campi di Lordaeron ne percorrono adesso le rovine, da alleati dei suoi morti. Se c'è una lezione, qui nessuno ha fretta di dirla.",
	},
	["tir.muse.w17.ruin.014"] = {
		"passa davanti a una stazione di posta senza tetto lungo la strada; l'insegna pende ancora da una catena sola, il nome dipinto scrostato fino a sparire.",
		"alza gli occhi sull'insegna di una locanda di campagna, un'oca dipinta ridotta a una sagoma pallida, appesa storta sopra una soglia piena di erbacce.",
	},
	["tir.muse.w17.ruin.015"] = {
		"La sala del trono di Lordaeron ora è un corridoio. Corrieri e deathguard la attraversano dritti, là dove un tempo i re facevano attendere gli ambasciatori.",
		"La gente passa per la vecchia sala del trono scendendo verso Undercity, senza rallentare. Ci era voluto un regno per costruire quella sala, ed è bastata una giornata storta per farne un passaggio.",
		"In quella sala del trono in rovina un re è morto sul suo stesso pavimento, e adesso lì i corrieri discutono di tempi di consegna. I regni finiscono; le commissioni no.",
	},
	["tir.muse.w17.ruin.016"] = {
		"Pensate quel che volete dei Reietti: non sono stati loro a bruciare Lordaeron. Si sono solo svegliati in quello che ne restava.",
		"Questo regno non è stato conquistato. È stato avvelenato da dentro, e quelli che ha avvelenato sono gli stessi che ancora ci vivono. Per così dire.",
	},
	["tir.muse.w17.ruin.017"] = {
		"Quattro mura e un tetto, e per un po' Tirisfal è solo un rumore là fuori. Il vecchio Lordaeron costruiva le case per tenere fuori le cose. Quasi sempre funzionava.",
		"Al chiuso il velo malato non arriva. L'aria è ferma e polverosa, e il silenzio, per una volta, è di quello normale.",
		"Travi vecchie sopra la testa, pavimento di pietra sotto i piedi. I costruttori di Lordaeron non immaginavano chi si sarebbe riparato sotto il loro lavoro. Spero che non gli dispiaccia.",
	},
	["tir.muse.w17.ruin.018"] = {
		"A Tirisfal i Reietti si sono rialzati e hanno detto no. Non devo niente a questa terra, eppure la percorro con un certo rispetto.",
		"Il Flagello ci ha fatti; la Dama Oscura ci ha liberati; in queste radure abbiamo deciso cosa farne. Non è una bella terra. Ma è nostra.",
	},
	["tir.muse.w17.ruin.019"] = {
		"scavalca il braccio di un cavaliere di pietra rovesciato tra le erbacce, il guanto ancora stretto attorno a un'elsa spezzata da tempo.",
		"costeggia il basamento di una statua scomparsa, dove restano solo due stivali di pietra, piantati saldi, rivolti a est.",
		"toglie il lichene dal volto di un cavaliere di pietra in una nicchia lungo la strada e trova i lineamenti consumati, lisci come una moneta passata per troppe mani.",
	},
	["tir.muse.w17.scarlet.001"] = {
		"Qua e là nei campi ci sono cerchi neri nella terra, dove la Scarlet Crusade ha bruciato qualcosa che chiamava impuro. Dentro non cresce nemmeno l'erba grigia.",
		"I crociati lasciano bruciature come altri eserciti lasciano impronte. Un cerchio annerito, un mucchio di tizzoni, e quell'odore, per molto tempo dopo.",
	},
	["tir.muse.w17.scarlet.002"] = {
		"sale su un'altura per studiare da lontano il Crusader Outpost: tende rosse e bianche, pali appuntiti, figure in tabarro bianco che ne percorrono il bordo.",
		"si ripara dietro un muro crollato mentre una pattuglia della Scarlet Crusade passa sulla strada di sotto, i tabarri accesi come ferite fresche in mezzo a tutto quel grigio.",
		"conta da una distanza prudente i gagliardetti rossi sul Crusader Outpost, poi li conta una seconda volta, come se il numero potesse cambiare da un momento all'altro.",
	},
	["tir.muse.w17.scarlet.003"] = {
		"I crociati sono così sicuri. Ogni vivo che non è dei loro è un dubbio, ogni morto un nemico. Dev'essere riposante, non doversi mai chiedere niente.",
		"Della Scarlet Crusade non mi spaventa il fuoco. Mi spaventa quanto siano sicuri, tutti quanti, sempre.",
		"Il dubbio è l'unica cosa che la Crusade non può bruciare, e allora lo proibisce e basta. Ho visto con che forza stringono le torce.",
	},
	["tir.muse.w17.scarlet.004"] = {
		"Una crociata in rosso e bianco, e soltanto rosso e bianco. Uno penserebbe che possano permettersi un terzo colore.",
		"Quei crociati tengono i tabarri immacolati. Ci vorrà un sacco di bucato, con tutta quella rettitudine.",
	},
	["tir.muse.w17.scarlet.005"] = {
		"Nel nord-est di Tirisfal la Scarlet Crusade custodisce il suo monastero, dietro mura alte. I deathguard ne parlano come i marinai parlano di una scogliera.",
		"Lo Scarlet Monastery è la roccaforte della Crusade in queste terre. I deathguard dicono che le sue sale sono piene di fanatici che dormono con l'armatura addosso.",
		"Oltre gli avamposti della Scarlet Crusade, dicono i deathguard, il monastero tiene i cancelli chiusi e i fuochi accesi. Pochi di quelli che salgono a quei cancelli poi ne ridiscendono.",
	},
	["tir.muse.w17.scarlet.006"] = {
		"alza gli occhi verso lo Scarlet Watch Post sulla collina, dove una vedetta in tabarro rosso percorre la piattaforma senza mai staccare lo sguardo dalla strada.",
		"nota la rozza torre di legno della Crusade sul fianco della collina, la vedetta una piccola macchia rossa contro il cielo malato, gli occhi sulla strada.",
	},
	["tir.muse.w17.scarlet.007"] = {
		"Crociati e Reietti hanno perso lo stesso regno per la stessa pestilenza. Gli uni hanno deciso di bruciare tutto, gli altri hanno continuato a vivere tra le ceneri. Nessuno dei due perdona all'altro la scelta.",
		"Strano pensare che i crociati siano i sopravvissuti di Lordaeron. Hanno salvato la vita e perso tutto il resto, a cominciare dalla pietà.",
		"Due eredi per un solo regno morto: la Crusade con le sue torce, i Reietti con le loro tombe. Si contenderanno il testamento ancora a lungo.",
	},
	["tir.muse.w17.scarlet.008"] = {
		"La Crusade arruola ancora, proprio qui fuori. Tabarro gratis, torcia gratis, e qualcuno da odiare. Per certuni è un'offerta, immagino.",
		"Convertiti della Scarlet Crusade alla Solliden Farmstead, che si addestrano in un'aia morta. Qualcuno ha promesso loro la gloria. C'è sempre qualcuno che la promette.",
	},
	["tir.muse.w17.scarlet.009"] = {
		"A est, al Bulwark, i Reietti tengono un muro contro il Flagello che li ha creati. Ogni trave dice la stessa cosa: eravamo tuoi, una volta, e mai più.",
		"Oltre il Bulwark la terra è peggio di questa, il che è tutto dire. I deathguard su quel muro hanno visto ciò che a Tirisfal è stato risparmiato.",
		"Il Bulwark è la porta sul retro di Tirisfal, sbarrata e sorvegliata. Quello che ci gratta contro dal lato delle Plaguelands è proprio ciò a cui ogni Reietto di qui è sfuggito.",
	},
	["tir.muse.w17.scarlet.010"] = {
		"si scosta dalla strada per lasciar passare un carro di rifornimenti diretto al Bulwark, guidato da un Reietto con una balestra sulle ginocchia e nessuna voglia di chiacchierare.",
		"guarda una colonna di deathguard marciare verso est, verso il Bulwark, in buon ordine, il passo regolare, nessuno che parli.",
	},
	["tir.muse.w17.scarlet.011"] = {
		"Il Flagello ha ancora le mani dentro Tirisfal: negromanti nelle cantine, cultisti nelle vecchie cripte, almeno a sentire i deathguard. Il Re dei Lich ha perso la presa su queste terre, non l'interesse.",
		"La stretta del Re dei Lich su queste terre si è allentata, e i Reietti ne sono scivolati fuori. Lui non ha smesso di allungare la mano. Il Bulwark serve a questo.",
		"Qui i Reietti parlano del Flagello come un prigioniero liberato parla del carceriere: di rado, e con una mano sulla porta.",
	},
	["tir.muse.w17.scarlet.012"] = {
		"Crociati con le torce da una parte, il Flagello dall'altra, e Tirisfal in mezzo. Vicini incantevoli.",
		"La Crusade odia i morti, il Flagello odia i morti liberi, ed entrambi si accampano sulla soglia di Tirisfal. Ospiti del genere non li ha nessuno.",
	},
	["tir.muse.w17.scarlet.013"] = {
		"Dal Crusader Outpost sale un filo di fumo. Fuochi da cucina, mi dico. Quasi di sicuro solo fuochi da cucina.",
		"Sopra gli accampamenti della Scarlet Crusade c'è sempre una colonna sottile di fumo. Cerco di non chiedermi cosa ci sia dentro il fuoco.",
	},
	["tir.muse.w17.scarlet.014"] = {
		"trova un palo carbonizzato in mezzo a un campo, con una catena di ferro ancora avvolta alla base e la terra intorno calpestata da molti stivali.",
		"passa accanto a un palo bruciacchiato a un incrocio, con le catene che ne pendono e un gagliardetto della Scarlet Crusade inchiodato sopra, come una firma sul lavoro.",
	},
	["tir.muse.w17.scarlet.015"] = {
		"Da lontano un crociato è solo un tabarro. Da vicino è un bracciante di quel che resta del nord, a cui l'odio l'ha insegnato gente che aveva perso più di lui.",
		"Certi convertiti della Scarlet Crusade sembrano appena cresciuti. Qualcuno ha messo loro in mano una torcia prima che qualcun altro gli insegnasse a dubitare.",
	},
	["tir.muse.w17.scarlet.016"] = {
		"Quei deathguard al Bulwark sono tutto ciò che separa queste strade dalle Plaguelands. Vale la pena ricordarlo.",
		"Il Bulwark regge, e Tirisfal regge. Offrirei un giro a quei deathguard, se mai lasciassero il muro.",
	},
	["tir.muse.w17.scarlet.017"] = {
		"Thrall ha accolto i Reietti nell'Orda quando nessun altro li voleva. Qui fuori, dove bruciano i fuochi della Scarlet Crusade, si capisce bene perché non lo dimentichino.",
		"Il Capoguerra e la Dama Oscura hanno stretto un'alleanza di necessità. Camminando in questi campi, la necessità la capisco meglio dell'alleanza.",
	},
	["tir.muse.w17.scarlet.018"] = {
		"stacca da un rovo un brandello di stoffa rossa, l'angolo strappato di un tabarro della Scarlet Crusade, lo rigira una volta e lo lascia cadere nella polvere.",
		"trova nell'erba un opuscolo perso da un crociato, le pagine gonfie e grigie, le grandi lettere rosse in cima ancora leggibilissime.",
	},
	["tir.muse.w17.wild.001"] = {
		"guarda tre cornacchie litigare a gran voce per qualcosa in un solco, finché ne atterra una quarta in mezzo a loro e la questione è chiusa.",
		"ha per un tratto la compagnia di una cornacchia sola, che lungo lo steccato salta di palo in palo, a distanza educata e con l'occhio attento.",
	},
	["tir.muse.w17.wild.002"] = {
		"I segugi neri, qui fuori, non abbaiano. È la prima cosa da sapere su di loro, e di solito la prima che si impara troppo tardi.",
		"Qualcosa di magro e nero che scivola tra gli alberi morti, tenendo il passo. Uno dei segugi neri di Tirisfal, direi. Cacciano in silenzio, e sono pazienti.",
		"Due occhi chiari al limitare degli alberi, bassi, vicino al suolo. Poi più niente. Poi due occhi da un'altra parte.",
	},
	["tir.muse.w17.wild.003"] = {
		"Night Web's Hollow: ragni grossi come cani, in una miniera che non manca a nessuno. Faccio il giro lungo, grazie.",
		"Certe ragnatele di Tirisfal sono così spesse che ci potresti stendere il bucato. Non mi sono {g:fermato|fermata} a conoscere la tessitrice.",
	},
	["tir.muse.w17.wild.004"] = {
		"Murloc lungo le rive di Tirisfal. I Vile Fin, li chiamano i deathguard. Persino loro sembrano un po' più grigi dei murloc altrove.",
		"I Vile Fin gorgogliano tra loro lungo la riva come comari al pozzo. Mi piacerebbe sapere cosa dicono di tutti noi altri.",
		"Murloc sulla riva che gracidano sopra un mucchio di pesci come se fosse un tesoro. A Tirisfal, magari, lo è.",
	},
	["tir.muse.w17.wild.005"] = {
		"osserva un cadavere senza mente, con la casacca da contadino, percorrere avanti e indietro sempre lo stesso solco, come se ricordasse l'aratura ma non l'aratro.",
		"rallenta per guardare una cosa misera e stracciata ritta in mezzo a un campo, che ondeggia rivolta verso il nulla, in attesa di ordini che non arriveranno mai.",
		"gira al largo da una figura che si trascina e volta la testa a ogni rumore, piano, come una banderuola quasi bloccata dalla ruggine.",
	},
	["tir.muse.w17.wild.006"] = {
		"Sotto ogni ponte e ogni tetto sfondato di Tirisfal i pipistrelli stanno appesi in fila, ripiegati come cappotti agli attaccapanni. Entra di buon passo e l'intero guardaroba prende il volo.",
		"Pipistrelli sopra la testa, col loro volo a zigzag. Non vanno mai dritti. Forse è l'aria di qui; forse sono fatti così.",
	},
	["tir.muse.w17.wild.007"] = {
		"Gli zombi da queste parti sono lenti. Lenti, pazienti, e mai di fretta a smettere. È quest'ultima parte, il problema.",
		"Qualsiasi cosa che si trascini, a Tirisfal, la puoi seminare. Il trucco è ricordarsi che lei non si ferma quando ti fermi tu.",
	},
	["tir.muse.w17.wild.008"] = {
		"Gli scarabei se la passano bene a Tirisfal. Grassi, neri, lucenti, indaffarati in ogni tronco marcio. Qualcuno doveva ereditare il posto, e loro non hanno fatto gli schizzinosi.",
		"Le uniche creature di qui che sembrano davvero contente sono gli scarabei. Lavoro in abbondanza, nessuna concorrenza, nessuno che le disturbi.",
	},
	["tir.muse.w17.wild.009"] = {
		"costeggia il margine di Venomweb Vale, dove le ragnatele pendono a teli tra gli alberi morti, grigio su grigio, senza catturare altro che il velo malato del cielo.",
		"si apre un varco in una tenda di vecchie ragnatele al limitare del bosco e continua a camminare, togliendosi fili dalle maniche ancora a lungo.",
	},
	["tir.muse.w17.wild.010"] = {
		"Ossa che battono tra loro da qualche parte dietro le tombe: uno scheletro che fa due passi. Sembra un bussolotto di dadi agitato da qualcuno che si annoia a morte.",
		"Quel rumore secco in lontananza è uno scheletro che cammina. Quando conosci quel suono, lo senti ovunque dalle parti di Deathknell.",
	},
	["tir.muse.w17.wild.011"] = {
		"Gnoll Rot Hide. A Tirisfal persino gli spazzini si sono presi qualcosa di brutto. Io sto alla larga.",
		"Quegli gnoll Rot Hide hanno l'aria di aver perso una discussione con la pestilenza e di essersi tenuti il premio.",
	},
	["tir.muse.w17.wild.012"] = {
		"Una macchia di muschio su una lapide, l'unico verde vero per un miglio. Sta crescendo sopra il nome, piano, come se volesse tenerlo al caldo.",
		"Sui muri vecchi c'è il lichene, arancione e giallo pallido, e dopo tutto questo grigio sembra quasi una festa.",
		"Qualcosa di testardo fiorisce nella crepa di una macina: un fiorellino bianco, piccolo come un bottone. Non deve aver sentito parlare di Tirisfal.",
	},
	["tir.muse.w17.wild.013"] = {
		"si ferma sul bordo di Stillwater Pond, dove l'acqua è piatta come peltro e una pellicola di melma verde trema ogni volta che qualcosa si muove là sotto.",
		"si accovaccia accanto a uno stagno e vede qualcosa di lungo e pallido girarsi una volta sotto la superficie, e poi più nulla.",
	},
	["tir.muse.w17.wild.014"] = {
		"Sagome nei campi lontani che possono essere spaventapasseri o possono essere morti. A Tirisfal impari a fissare una sagoma finché non si decide.",
		"Qui fuori una figura immobile in un campo non è mai soltanto una figura. Impari a guardare due volte, e poi una terza.",
		"Uno spaventapasseri ha appena girato la testa. Oppure l'ho girata io. A Tirisfal conviene scoprire chi dei due.",
	},
	["tir.muse.w17.wild.015"] = {
		"Venomweb Vale: veleno e ragnatele già nel nome. Qui fuori, almeno, nessuno nasconde la merce.",
		"Una valle che si chiama Venomweb. A Tirisfal, se non altro, i nomi sono onesti.",
	},
	["tir.muse.w17.wild.016"] = {
		"A Tirisfal gli uccelli non cantano. Le cornacchie gracchiano, qualcosa squittisce tra le travi, ma niente canta. Mi ci è voluta un'ora per capire cosa mancasse.",
		"Il silenzio di qui non ha uccelli canori dentro. Una terra può fare a meno di tante cose, ma questa la senti nei denti.",
		"Continuo ad aspettarmi un'allodola o un tordo e mi arriva una cornacchia. Tirisfal manda l'unica voce che le è rimasta.",
	},
	["tir.muse.w17.wild.017"] = {
		"Ogni cadavere senza mente in questi campi è ciò che un Reietto sarebbe senza volontà. I deathguard li abbattono con uno sguardo che non riesco a decifrare. Non è odio. È qualcosa di più vicino al fare le pulizie.",
		"In fretta e senza discorsi: così i Reietti abbattono i morti senza mente. Credo che sia gentilezza, l'unica che resti loro.",
	},
	["tir.muse.w17.wild.018"] = {
		"si china su una fila di impronte nella terra grigia e molle, lunghe, a quattro dita, e lancia un'occhiata al limitare del bosco prima di proseguire.",
		"sente una cornacchia levarsi di colpo dagli alberi più avanti, in un fracasso d'ali, e aspetta un momento per vedere cosa l'ha spaventata.",
	},
	["tir.muse.w17.wry.001"] = {
		"Quasi ovunque il cimitero è dove la storia finisce. A Tirisfal è più che altro un atrio.",
		"Tirisfal: l'unica terra dove 'riposa in pace' suona come un consiglio.",
	},
	["tir.muse.w17.wry.002"] = {
		"I deathguard hanno una battuta: cosa distingue un Reietto da un crociato? Solo uno dei due sa di stare dalla parte dei morti. La raccontano senza sorridere, e questo aiuta.",
		"Sentita a un incrocio, un deathguard all'altro: 'Su con la vita. Il peggio è già successo.' L'altro non si è tirato su, ma ha annuito.",
	},
	["tir.muse.w17.wry.003"] = {
		"Fattorie da prendere in tutta Tirisfal. Vicini tranquilli, bella vista, e ogni tanto i vecchi proprietari ancora in casa.",
		"Di case vuote, a Tirisfal, ce ne sono tante. Il guaio è che non tutte sanno di esserlo.",
		"Terra a buon prezzo, bella vista, vicini molto silenziosi. Solo, bussate prima di sistemarvi.",
	},
	["tir.muse.w17.wry.004"] = {
		"Nessuno ha fretta, a Tirisfal. Quando la morte te la sei già lasciata alle spalle, immagino che ogni altra scadenza diventi trattabile.",
		"Guardare un Reietto che conta il resto è una lezione di pazienza. Ogni moneta, due volte. Con la morte alle spalle, niente davanti è urgente.",
		"Un mercante dei Reietti ha impiegato un minuto intero a scegliere una parola, ed era la parola giusta. La fretta è un vizio dei vivi.",
	},
	["tir.muse.w17.wry.005"] = {
		"Splendida terra per farsi seppellire. Pessima per restarci.",
		"Se proprio devi farti seppellire da qualche parte, Tirisfal è molto pittoresca. Solo, non contare di restare dove ti mettono.",
	},
	["tir.muse.w17.wry.006"] = {
		"Poco fuori Brill c'è una forca. Non riesco a immaginare a cosa serva. Per un Reietto, la corda è una minaccia ben misera.",
		"Una forca in un paese di morti. O è un ricordo, o qualcuno da queste parti ha un umorismo molto asciutto. Probabilmente tutte e due le cose.",
	},
	["tir.muse.w17.wry.007"] = {
		"La locanda di Brill tiene letti per chi dorme ancora. Mi dicono che li affittano anche i Reietti. Abitudine, forse. O solo un posto dove stare distesi che non sia una cassa.",
		"Ai Reietti il sonno serve poco, mi dicono, però una sedia accanto al focolare la vogliono lo stesso. Certe comodità sopravvivono alla loro ragione.",
	},
	["tir.muse.w17.wry.008"] = {
		"Regola di Tirisfal: se sembra morto, sta solo riposando. Se sembra vivo, controlla meglio.",
		"Da queste parti, 'morto' è una descrizione, non una conclusione.",
	},
	["tir.muse.w17.wry.009"] = {
		"Uno speziale mi ha assicurato che l'aria di Tirisfal è perfettamente salubre, 'per la maggior parte degli scopi'. Ho deciso di non chiedere quali.",
		"'Innocuo', dice lo speziale della roba verde, 'con moderazione'. Non ho mai visto uno speziale fare qualcosa con moderazione.",
	},
	["tir.muse.w17.wry.010"] = {
		"sposta un teschio dal sentiero con la punta dello stivale, poi, dopo un attimo, lo rimette dritto e lo gira verso il panorama.",
		"aggira con cautela una mano che spunta dal terreno, poi esita, e le rivolge un piccolo cenno educato passando.",
	},
	["tir.muse.w17.wry.011"] = {
		"Di avventurieri Tirisfal non ha bisogno. Le serve un giardiniere con una pazienza infinita e niente olfatto.",
		"A questa terra servirebbe un buon contadino. Anche morto andrebbe bene. Il tempo, a quanto pare, ce l'hanno.",
	},
	["tir.muse.w17.wry.012"] = {
		"I Reietti scherzano sulla morte come i marinai scherzano sul mare: spesso, a denti stretti, e mai con chi ride troppo forte.",
		"L'umorismo da forca è la lingua comune di Tirisfal. Ridi alla battuta giusta e un deathguard potrebbe perfino guardarti due volte.",
	},
	["tir.muse.w17.wry.013"] = {
		"Darei parecchio per qualcosa di blu. Un fiore, un'imposta, il cappello di uno sconosciuto. Tirisfal ha consumato tutti gli altri colori.",
		"Ho visto un fiore rosso là dietro e per poco non ho esultato. Poi ho capito che era un gagliardetto della Scarlet Crusade.",
	},
	["tir.muse.w17.wry.014"] = {
		"C'è qualcosa in queste radure che fa abbassare la voce a tutti, perfino a chi in vita sua non ha mai abbassato niente.",
		"A Tirisfal nessuno grida, se non sta combattendo. La terra sembra disapprovare, e i vicini pure.",
	},
	["tir.muse.w17.wry.015"] = {
		"Un deathguard mi ha augurato lunga vita. A Tirisfal, sinceramente, non so dire se sia gentilezza o una battuta.",
		"'Lunga vita', ha detto il deathguard mentre passavo. Da un Reietto è una cortesia, oppure la cosa più asciutta che abbia mai sentito.",
	},
	["tir.muse.w17.wry.016"] = {
		"si spazzola la polvere grigia da una manica, valuta il risultato e ci rinuncia. A Tirisfal prima o poi ogni cosa prende lo stesso colore.",
		"scuote il mantello e guarda una polvere grigia e sottile volarne via; a giudicare dal risultato, il mantello era grigio fin dall'inizio.",
	},
	["tir.muse.w17.wry.017"] = {
		"Le mie giunture hanno uno scricchiolio che nessun unguento fa tacere del tutto. Gli speziali lo chiamano usura. Io lo chiamo il prezzo dell'essermi {g:rialzato|rialzata}.",
		"Ginocchia rigide, mani rigide, e nemmeno una lamentela da quello che era il mio cuore. Ci sono patti peggiori.",
	},
	["tir.muse.w17.wry.018"] = {
		"I viaggiatori vivi attraversano Tirisfal tenendomi d'occhio, come si passa accanto a una fossa aperta. Non gliene faccio una colpa. Anch'io ero {g:vivo|viva}, e avrei fatto lo stesso.",
		"I vivi trasaliscono quando ci incontrano sulla strada. Pensavo che mi avrebbe fatto male. Viene fuori che ben poco fa ancora male, ed è proprio questo a fare più male.",
	},
	["tir.muse.w17.wry.019"] = {
		"La pioggia a Tirisfal non lava niente. Rende solo il grigio più lucido.",
		"Persino la pioggia, qui, sembra stanca. Cade come se lo facesse solo perché qualcuno deve pur farlo.",
	},
	["tir.npc_meet.w17.ask.001"] = {
		"Quello sguardo paziente e fermo. Qualcuno che aspettava un paio di mani disposte ad andare nei campi.",
		"Sta per arrivare una richiesta. Sarà cortese, precisa, e riguarderà qualcosa che nessun altro voleva toccare.",
	},
	["tir.npc_meet.w17.ask.002"] = {
		"Hai l'aria di chi ha un problema là fuori. Dimmi dove.",
		"Cos'è andato storto stavolta, là fuori? Ascolto.",
		"Se cammina, striscia o si intrufola per Tirisfal, probabilmente posso dare una mano.",
	},
	["tir.npc_meet.w17.ask.003"] = {
		"si arresta davanti a qualcuno chino su una mappa piena di bandierine, ognuna piantata dove qualcosa è andato storto.",
		"risponde al cenno di una figura che stringe un fascio di rapporti, tutti nella stessa grafia fitta e preoccupata.",
		"aspetta che un appunto venga finito e asciugato con cura, e solo allora si sente rivolgere la parola.",
	},
	["tir.npc_meet.w17.ask.004"] = {
		"Chi chiede aiuto da queste parti non sembra mai disperato. Sembra organizzato. In qualche modo è più inquietante.",
		"Niente suppliche, niente mani torte. Solo un resoconto chiaro di cosa va eliminato e dove. Quasi mi manca il melodramma.",
	},
	["tir.npc_meet.w17.guard.001"] = {
		"La guardia non sposta il peso e non gira la testa. Solo gli occhi mi seguono, e dubito che si lascino sfuggire qualcosa.",
		"Una sentinella che sembra che il posto di guardia le sia stato costruito intorno. Non vorrei essere chi prova a passare di nascosto.",
		"Maglia semplice, una lunga picca, e uno sguardo che è sopravvissuto a parecchi visitatori. Non lo metterò alla prova.",
	},
	["tir.npc_meet.w17.guard.002"] = {
		"Calma. Sto dalla tua parte del muro, qualunque cosa dica la mia faccia.",
		"Da me nessun guaio. Tieni lo sguardo duro per quello che esce dai campi.",
		"Tengo le mani in vista. È il saluto abituale, da queste parti?",
	},
	["tir.npc_meet.w17.guard.003"] = {
		"passa accanto a una guardia in maglia ammaccata, che tiene il posto con l'immobilità di chi ne ha tenuti di peggiori.",
		"fa un cenno alla guardia, la cui tunica è stata rammendata tante volte che i punti superano la stoffa.",
	},
	["tir.npc_meet.w17.guard.004"] = {
		"Le guardie di qui sorvegliano la strada e i campi, ma tengono mezzo occhio anche sui cimiteri. Vecchia abitudine, o buonsenso.",
		"Qualcuno deve stare al confine del paese morto e dire 'non oltre'. Questa guardia ha l'aria di averlo detto spesso.",
	},
	["tir.npc_meet.w17.inn.001"] = {
		"L'oste accoglie ogni ospite allo stesso modo: un'occhiata lunga, un cenno breve, e le regole della casa dette una volta sola.",
		"Questo oste ha i modi del maggiordomo di una casa migliore, rimasto in servizio molto dopo che la casa è crollata.",
		"Chi manda avanti questa locanda sa esattamente chi beve cosa, chi paga in ritardo e chi non torna più. Soprattutto gli ultimi.",
	},
	["tir.npc_meet.w17.inn.002"] = {
		"Un angolo tranquillo e qualcosa da bere, se avete qualcosa che non sia verde.",
		"Prendo una stanza, e niente domande. Si vede che questa casa è brava in tutte e due le cose.",
		"Di qualunque cosa versiate, mezza tazza. A Tirisfal ho imparato a essere prudente.",
	},
	["tir.npc_meet.w17.inn.003"] = {
		"ricambia il saluto dell'oste, una parola secca e un gesto verso le scale, e osserva le travi basse e le sedie rattoppate.",
		"viene {g:squadrato|squadrata} dall'oste dagli stivali al colletto, {g:giudicato|giudicata} accettabile e {g:invitato|invitata} a sedersi accanto al muro.",
	},
	["tir.npc_meet.w17.teach.001"] = {
		"Chi insegna qui spiega una volta, piano, e poi osserva. Non si sprecano parole con chi non ascolta.",
		"Chi insegna si muove come chi ha dovuto imparare ogni cosa due volte, senza lamentarsi della seconda.",
	},
	["tir.npc_meet.w17.teach.002"] = {
		"Sono qui per imparare, non per chiacchierare. Fammi vedere.",
		"Insegnami quello che tiene in piedi qualcuno, a Tirisfal. Mi eserciterò sulla fauna locale.",
		"Mostrami il trucco. Imparo più in fretta quando qualcuno mi guarda.",
	},
	["tir.npc_meet.w17.teach.003"] = {
		"ascolta le istruzioni asciutte di chi insegna, date con una voce che non si alza mai e non ne ha bisogno.",
		"si mette nel punto indicato e ripete il movimento finché un solo cenno del capo non dice che va bene così.",
		"accetta la correzione senza una parola, cambia posizione e riprova il movimento.",
	},
	["tir.npc_meet.w17.trade.001"] = {
		"La merce è disposta come per una veglia funebre: tutto in file ordinate, niente toccato, ogni cosa un po' impolverata.",
		"Qui chi vende non insiste. Aspetta e basta, e finisci per comprare qualcosa pur di riempire il silenzio.",
		"Tutto ciò che serve a un viandante e niente che qualcuno possa desiderare. L'idea di bottega che ha Tirisfal.",
	},
	["tir.npc_meet.w17.trade.002"] = {
		"Qualcosa per rattoppare gli stivali, e del filo che non marcisca entro la settimana prossima.",
		"Cosa vende di più da queste parti? Lascia stare, lo indovino. Olio per lanterne e corda.",
		"Corda, olio, un coltello decente per tagliare le ragnatele. La lista la saprai a memoria.",
	},
	["tir.npc_meet.w17.trade.003"] = {
		"passa in rassegna la merce, prende in mano un barattolo di qualcosa di torbido, ci ripensa e lo rimette giù con delicatezza.",
		"lascia che dall'altra parte del banco venga detto un prezzo, poi un secondo, e nota che il secondo è identico al primo.",
	},
	["tir.quest_complete.w17.folk.001"] = {
		"Chi ha chiesto questo aiuto non ne parlerà più. Qui la gratitudine è un cenno, e una memoria più lunga.",
		"Nessun grazie ad alta voce, ma la prossima volta riconosceranno la mia faccia. È così che qui si ricorda chi è rimasto al proprio fianco.",
		"Da queste parti un favore si ricorda più a lungo di una faccia. Meno male, visto come finiscono le facce a Tirisfal.",
	},
	["tir.quest_complete.w17.folk.002"] = {
		"riceve un cenno breve e formale, quello che una guardia rivolgerebbe a uno steccato finalmente aggiustato.",
		"viene {g:ringraziato|ringraziata} con voce secca e misurata, e chi parla si rivolge già alle sue carte prima di finire la frase.",
	},
	["tir.quest_complete.w17.folk.003"] = {
		"Se al paese serve altro, mandate a dire. Resto in giro da queste parti ancora un po'.",
		"Se dalla terra striscia fuori dell'altro, chiedete di me per nome.",
		"Bene che sia fatto. Tirisfal ha poche mani disposte a lavorare per lei.",
	},
	["tir.quest_complete.w17.folk.004"] = {
		"Racconti com'è andata e qui stanno attenti solo al dettaglio che potrebbe servire. Il resto della storia lo lasciano andare.",
		"Ho raccontato tutto. Si sono tenuti i due fatti che contavano e, con garbo, hanno lasciato perdere il resto.",
		"Il mio rapporto è stato ascoltato in silenzio e archiviato. Qualcuno lo rileggerà due volte, che è due volte più di quanto tocchi alla maggior parte dei rapporti.",
	},
	["tir.quest_complete.w17.folk.005"] = {
		"I Reietti lavorano come se ogni compito fosse una piccola prova che scelgono ancora cosa fare. Aiutarli in uno è un po' come farne da testimone.",
		"Per la gente di qui ogni lavoro concluso è una scelta fatta liberamente, dopo anni passati senza poterne fare. Vale più della paga.",
	},
	["tir.quest_complete.w17.folk.006"] = {
		"Non serve quell'aria funerea. È andata bene, giuro.",
		"Questa sarebbe la faccia contenta? Mi fido sulla parola.",
		"Quel cenno. Era un sorriso? Io lo conto come un sorriso.",
	},
	["tir.quest_complete.w17.folk.007"] = {
		"ascolta la notizia passare di bocca in bocca a voce bassa, da chi ha chiesto a chi sta sulla porta, e oltre.",
		"sente la voce fare il giro del cortile, piatta e senza fretta: una cosa sistemata a Tirisfal, e nessuno ne fa una festa.",
	},
	["tir.quest_complete.w17.folk.008"] = {
		"Qualcuno a Tirisfal riposerà meglio, per questo. Dormire forse no; i Reietti per lo più non dormono. Ma riposare sì.",
		"Il lavoro non cambierà il colore dei campi. Forse cambierà il modo in cui qualcuno siede accanto al fuoco, per un po'.",
		"Questo lavoro non farà rinverdire nemmeno un campo. Forse permetterà a qualcuno di smettere per un giorno o due di sorvegliare il limitare del bosco.",
	},
	["tir.quest_complete.w17.folk.009"] = {
		"La terra della Dama Oscura è un po' più sicura. Per me basta e avanza.",
		"La nostra libertà l'abbiamo già pagata una volta. Non mi pesa pagarne ancora un po'.",
		"Qualsiasi cosa, per chi ha scelto di restare libero. Chiamatemi pure.",
	},
	["tir.quest_complete.w17.folk.010"] = {
		"guarda il proprio nome finire su un registro già fitto di nomi, in lettere sottili e accurate.",
		"aspetta che l'impresa venga messa a verbale, mentre la penna gratta e gratta senza fretta.",
	},
	["tir.quest_complete.w17.folk.011"] = {
		"Nessuno chiede due volte, da queste parti. Se chiedono, quel guaio è già costato loro qualcosa.",
		"Hanno chiesto una volta, chiaramente, senza supplicare. L'orgoglio è una delle poche cose che i Reietti si sono riportati dalla tomba.",
	},
	["tir.quest_complete.w17.folk.012"] = {
		"C'è un tipo di fiducia, a Tirisfal, che non somiglia alla fiducia. Ti affidano il lavoro successivo, e basta.",
		"Nessuno mi ha fatto i complimenti. Mi hanno detto dov'era il prossimo guaio. Da queste parti è la stessa cosa.",
	},
	["tir.quest_complete.w17.pay.001"] = {
		"Le monete dei Reietti arrivano contate due volte e consegnate senza una parola. Mi piacciono gli affari che non hanno bisogno di chiacchiere.",
		"La paga torna fino all'ultimo rame. Da queste parti nessuno arrotonda per eccesso, e nemmeno per difetto.",
		"Soldi giusti, contati con giustizia. I morti tengono i conti meglio di parecchi mercanti vivi con cui ho avuto a che fare.",
	},
	["tir.quest_complete.w17.pay.002"] = {
		"Paga in tasca. La spenderò in un posto con un po' più di colore di questo.",
		"Va bene così. Le monete sono l'unica cosa di Tirisfal che non sia grigia.",
		"Ecco qua. Li spenderò in un posto dove i muri stanno ancora dritti.",
	},
	["tir.quest_complete.w17.pay.003"] = {
		"soppesa il borsellino in una mano, poi lo infila sotto una giacca già velata di polvere grigia.",
		"conta le monete una volta sola, piano, mentre dietro le case passa cigolando un carro carico di sacchi.",
		"chiude le dita sul compenso e lascia ricadere la mano, come se pesasse più di quanto dovrebbe pesare il rame.",
	},
	["tir.quest_complete.w17.pay.004"] = {
		"Alcune di queste monete portano il volto del vecchio re, consumato quasi liscio. I soldi di Lordaeron si spendono ancora, anche se Lordaeron non c'è più.",
		"Nella paga c'è dell'argento del vecchio Lordaeron, con la corona consumata da mani che ormai non contano più nulla.",
		"Una moneta della paga è vecchio conio di Lordaeron. Il regno è caduto; il suo argento ha semplicemente continuato a girare.",
	},
	["tir.quest_complete.w17.pay.005"] = {
		"Metà delle monete di Tirisfal finisce comunque agli speziali. Tanto vale che, per un po', a portarle in giro sia io.",
		"Questo borsellino passerà da me a un mercante, e poi sullo scaffale di uno speziale. Qui il denaro si muove anche quando tutto il resto sta fermo.",
	},
	["tir.quest_complete.w17.pay.006"] = {
		"Non serve contarli due volte. Ho visto con quanta cura questa terra tiene i suoi conti.",
		"Mettili nella mia mano, non sul tavolo. Qui le cose lasciate sui tavoli finiscono sotto la lente di qualcuno.",
		"Pari e chiuso. Chiamatemi se i campi sputano fuori qualcosa di peggio.",
	},
	["tir.quest_complete.w17.pay.007"] = {
		"Il compenso è poco. Quello che compra è un carro che raggiunge Brill senza finire trascinato in un fosso.",
		"Qualche moneta d'argento per me. Per becchini e carrettieri, una cosa in meno da cui guardarsi le spalle.",
		"Paga modesta, ma c'è un tratto di strada in più che si può percorrere tranquilli, e a Tirisfal ogni tratto conta.",
	},
	["tir.quest_complete.w17.pay.008"] = {
		"riceve il compenso da chi tiene i registri: la cifra viene annotata prima di passare di mano, e poi annotata un'altra volta.",
		"si vede pagare moneta per moneta, ogni pezzo spuntato su un registro, come se un giorno Tirisfal dovesse rivedere i conti.",
		"guarda le monete contate in due pile ordinate e spinte avanti con un dito solo, con precisione, come se potessero mordere.",
	},
	["tir.quest_complete.w17.pay.009"] = {
		"A Tirisfal non si seppellisce niente che possa ancora servire. Vale anche per le monete: erano di qualcuno prima della Piaga, e saranno di qualcuno dopo di me.",
		"Nella borsa di chi stava quest'argento, prima della Piaga? Non importa. Qui non finisce sottoterra niente che possa ancora lavorare.",
	},
	["tir.quest_complete.w17.pay.010"] = {
		"Pagato e concluso. Se c'è altro lavoro in giro per Tirisfal, sapete dove trovarmi.",
		"Faccenda chiusa. Questa terra di guai non resta mai senza, quindi non mettete via la borsa troppo a lungo.",
		"Sistemato. Tenetevi qualche moneta da parte: questa terra ha sempre una seconda commissione nascosta dietro la prima.",
	},
	["tir.quest_complete.w17.pay.011"] = {
		"Qui nessuno tratta sulla ricompensa. Ti guardano e basta, finché non ti sembra di aver preso troppo.",
		"Avevo pensato di chiedere di più. Poi chi pagava ha alzato gli occhi, e ho deciso che la cifra era generosa.",
	},
	["tir.quest_complete.w17.pay.012"] = {
		"mette via il compenso e torna nella nebbia, mentre le case alle sue spalle si riducono a sagome nel giro di una dozzina di passi.",
		"intasca le monete mentre la nebbia si richiude sull'erba morta, inghiottendo la strada pochi passi più avanti.",
	},
	["tir.quest_complete.w17.pay.013"] = {
		"Le monete servono anche ai morti: cuoio per gli stivali, filo per le cuciture, olio per i cardini delle ginocchia. Ci consumiamo come tutto il resto.",
		"La paga conta anche dopo la tomba. I punti saltano, gli stivali marciscono, e niente guarisce più da solo.",
	},
	["tir.quest_complete.w17.walk.001"] = {
		"Si riparte. Ogni strada di Tirisfal, prima o poi, passa accanto a un cimitero, e ho smesso di contarli.",
		"Fuori, lungo una strada lastricata per i re e ora custodita dalle erbacce.",
		"In cammino. La strada che porta via è fiancheggiata da steccati che non tengono dentro più niente.",
	},
	["tir.quest_complete.w17.walk.002"] = {
		"Da che parte è il prossimo lavoro? Lascia stare. A Tirisfal è sempre dalla parte più cupa.",
		"Io vado. Se qualcuno mi cerca, segua la scia delle cose che hanno smesso di contorcersi.",
	},
	["tir.quest_complete.w17.walk.003"] = {
		"si avvia lungo la strada tra gli alberi neri, i rami spogli che si incrociano in alto come le costole di qualcosa morto da tempo.",
		"si allontana lungo la vecchia strada del re, dove le pietre miliari contano ancora le leghe fino a una capitale che non c'è più.",
		"si incammina oltre un'edicola spogliata delle offerte, dove resta solo la nicchia di pietra a dire che un tempo qualcuno ci si fermava.",
	},
	["tir.quest_complete.w17.walk.004"] = {
		"Il ritorno sulla strada è silenzioso. Tirisfal non fa rumore: fa silenzi lunghi e lenti, con dentro ogni tanto uno scricchiolio.",
		"Torno all'aperto, e il silenzio mi si richiude intorno come se mi avesse tenuto il posto.",
	},
	["tir.quest_complete.w17.walk.005"] = {
		"A sinistra alla forca, a destra alla quercia morta. Metà delle indicazioni di Tirisfal cominciano così, e non sbagliano mai.",
		"Chiedi la strada a chiunque, da queste parti, e la risposta nomina una tomba, una forca o un fienile bruciato. I punti di riferimento sono quelli che sono.",
	},
	["tir.quest_complete.w17.walk.006"] = {
		"Vado. Il fango di qui si attacca come se avesse delle opinioni.",
		"Riparto. Dite alla strada di comportarsi bene: sono {g:stanco|stanca} di raschiarmela via dagli stivali.",
		"Proseguo. Tenete l'acqua sul fuoco per me, se qui qualcuno lo fa ancora.",
	},
	["tir.quest_complete.w17.walk.007"] = {
		"controlla le cinghie dello zaino, sceglie una direzione sulla strada sconnessa e la tiene senza voltarsi.",
		"si rimette lo zaino in spalla e si allontana oltre i paletti storti dello steccato, gli stivali che scricchiolano sugli steli secchi e grigi.",
	},
	["tir.quest_complete.w17.walk.008"] = {
		"Uscendo passo davanti a una fattoria con la porta ancora sul chiavistello. Chi l'ha chiusa contava di rientrare per cena.",
		"Ogni casa abbandonata su questa strada ha una porta che qualcuno ha chiuso con cura. Lo noto più di quanto vorrei.",
	},
	["tir.quest_complete.w17.walk.009"] = {
		"Qualche scorciatoia per tornare? No, non dirmelo. Passerà per una cripta.",
		"Se c'è una via più breve, scommetto che taglia per un cimitero. Qui succede sempre.",
		"Torno per la strada maestra. Le scorciatoie, da queste parti, hanno i denti.",
	},
	["tir.quest_complete.w17.walk.010"] = {
		"Torno sotto la pioggia. Non lava Tirisfal: fa solo luccicare il grigio.",
		"Pioggia sulla strada, fredda e paziente. I solchi si riempiono e nient'altro cambia.",
	},
	["tir.quest_complete.w17.walk.011"] = {
		"fa il giro largo attorno a un carro sprofondato, mezzo inghiottito dal ciglio, poi riprende la strada dall'altra parte.",
		"segue per un tratto un fosso d'acqua nera, le canne lungo l'argine morte e diritte come una fila di picche.",
	},
	["tir.quest_complete.w17.walk.012"] = {
		"se ne va per una carrareccia scavata a fondo da ruote che hanno smesso di girare quando è arrivata la Piaga, con i dossi fra i solchi duri come osso.",
		"prende il viottolo tra due siepi morte, i solchi induriti da carri che non passano più da tanto tempo.",
	},
	["tir.quest_progress.w17.done.001"] = {
		"C'è tutto. Torno da chi aspetta, e che siano loro a preoccuparsi del resto.",
		"Tutto quello che mi hanno chiesto. Adesso il ritorno, con un occhio alle siepi per tutta la strada.",
		"Qui fuori ho finito. Meglio girarsi prima che i campi trovino qualcos'altro da tirarmi addosso.",
	},
	["tir.quest_progress.w17.done.002"] = {
		"È tutto. Se c'è altro in questa terra da sistemare, che si metta in fila.",
		"Finito. Tirisfal tenga pure il muso.",
		"Fatto. Qualcuno dica ai corvi che possono smettere di guardare.",
	},
	["tir.quest_progress.w17.done.003"] = {
		"si raddrizza a lavoro concluso e punta dritto attraverso i campi morti, senza sprecare un passo.",
		"si volta verso la strada con tutto il necessario, e cammina come chi sa esattamente dov'è la prossima porta.",
	},
	["tir.quest_progress.w17.done.004"] = {
		"Lavoro finito. Qualunque cosa abbia disturbato può tornare a posarsi: questa terra ha molta pratica.",
		"Raccolto tutto. Il campo torna al suo silenzio, e qui il silenzio sa richiudersi molto bene sulle cose.",
	},
	["tir.quest_progress.w17.step.001"] = {
		"Un pezzo sistemato. Il resto è là fuori, da qualche parte tra le fattorie morte, e non verrà a cercarmi.",
		"È una parte. Tirisfal non concede niente tutto in una volta: ti fa scavare.",
		"Un tratto di strada è fatto. Tengo il conto a mente, e gli occhi sui fossi.",
	},
	["tir.quest_progress.w17.step.002"] = {
		"Progressi. Lenti, fangosi, e con un vago odore di muffa, ma progressi.",
		"Qualcosa si muove. Tirisfal riesce a far sembrare un po' umide persino le buone notizie.",
	},
	["tir.quest_progress.w17.step.003"] = {
		"piega le dita intorpidite, conta quanto è fatto e quanto resta, e si volta verso il prossimo gruppo di alberi neri.",
		"si ferma accanto a un carro rovesciato a fare il punto, poi riparte prima che il silenzio dei campi possa posarsi.",
		"si toglie da una manica una macchia di terra grigia, alza gli occhi al cielo per abitudine e riprende il lavoro.",
	},
	["tir.quest_progress.w17.step.004"] = {
		"È un inizio. Il resto non mi sfuggirà a lungo, non in un paese così spoglio.",
		"Un pezzo di strada è fatto. In campi così vuoti è difficile nascondere granché.",
	},
	["tir.quest_progress.w17.step.005"] = {
		"C'è ancora da fare, e il prossimo pezzo porta lontano dalla strada. A Tirisfal, più ti allontani dalla strada, più si fa silenzio, e non nel senso buono.",
		"Non è finita. Il resto sta fuori dai sentieri battuti, dove gli steccati si interrompono e comincia il silenzio.",
	},
	["tir.subzone_enter.w17.part.001"] = {
		"scende i gradini della cripta di famiglia, dove le nicchie di pietra sono vuote e la polvere è stata smossa dall'interno.",
		"entra nel freddo della cripta degli Agamand: ogni nicchia aperta, ogni nome sulla pietra ancora inciso con cura.",
	},
	["tir.subzone_enter.w17.part.002"] = {
		"Garren's Haunt. Qualcuno ha chiamato una fattoria come un fantasma, o un fantasma come una fattoria. In ogni caso, nessuno ha avuto da ridire.",
		"Una fattoria con un nome così, e la porta del fienile appesa a un cardine solo. Terrò d'occhio il soppalco.",
	},
	["tir.subzone_enter.w17.part.003"] = {
		"risale il viale invaso dalle erbacce di Cold Hearth Manor, coi comignoli ritti sopra una casa che non è calda da molto tempo.",
		"oltrepassa il cancello del maniero, col ferro battuto arrugginito e spalancato, e alza gli occhi su finestre che da tempo non aspettano più ospiti.",
	},
	["tir.subzone_enter.w17.part.004"] = {
		"Nightmare Vale. Chi le ha dato il nome non era tipo da rassicurare i vicini.",
		"Questa valle è all'altezza del suo nome come una cicatrice lo è della ferita: in silenzio, e sempre.",
	},
	["tir.subzone_enter.w17.part.005"] = {
		"Tuniche rosse su una fattoria morta. La Scarlet Crusade si accampa proprio ovunque.",
		"Solliden Farmstead, e gli Scarlet hanno i fuochi accesi nel cortile. Che sfacciataggine.",
	},
	["tir.subzone_enter.w17.part.006"] = {
		"entra nell'aia dei Balnir, dove un secchio pende sul pozzo da una corda diventata verde e rigida.",
		"attraversa il cortile della fattoria vuota, con le erbacce cresciute fra i raggi di una ruota di carro appoggiata al fienile.",
	},
	["tir.subzone_enter.w17.part.007"] = {
		"Stillwater Pond. La superficie non si muove, nemmeno ai bordi. Persino l'acqua sembra stare ferma apposta.",
		"Uno stagno così piatto da sembrare dipinto. Continuo ad aspettare che qualcosa rompa la superficie, e non succede niente.",
	},
	["tir.subzone_enter.w17.part.008"] = {
		"Night Web's Hollow. Ragnatele sull'ingresso, ragnatele su ogni roccia. Mi dicono che sia un indizio.",
		"Una tana piena di ragni. Splendido. Qualcuno tenga la lanterna; io tengo i nervi.",
	},
	["tir.subzone_enter.w17.part.009"] = {
		"rallenta dove gli alberi di Venomweb Vale sono avvolti di vecchia seta, rami interi impacchettati come qualcosa messo da parte per dopo.",
		"si fa strada tra i tronchi coperti di tele, i fili che prendono la luce e tremano per qualcosa che si muove più in alto.",
	},
	["tir.subzone_enter.w17.part.010"] = {
		"Il Crusader Outpost. Un accampamento di vivi che vedono in ogni ombra di questa terra qualcosa da dare alle fiamme.",
		"Stendardi scarlatti, un fuoco di guardia, una sentinella che sta già gridando. C'è chi non vede l'ora di cominciare una guerra.",
	},
	["tir.subzone_enter.w17.part.011"] = {
		"Una torre Scarlet sulla collina. Mi vedranno arrivare da lontano. Bene: che guardino pure.",
		"Ecco il posto di guardia. Scommetto che ogni crociato lassù sta contando i miei passi.",
	},
	["tir.subzone_enter.w17.part.012"] = {
		"Il Bulwark. Barricate, carri rovesciati su un fianco, ordini dati a voce bassa. Qui Tirisfal smette di fidarsi dell'est.",
		"Al Bulwark tutti guardano dalla stessa parte. Dopo un attimo, senza volerlo, lo faccio anch'io.",
		"Un muro di tronchi e vecchi carri sbarra la strada, e dietro le guardie sorvegliano il varco.",
	},
	["tir.subzone_enter.w17.part.013"] = {
		"cammina tra le mura spezzate della capitale di Lordaeron, dove il grande cortile è spaccato e le erbacce spuntano fra le lastre del selciato.",
		"passa sotto un arco crollato della vecchia capitale, con le corone scolpite ormai consumate in forme che ricordano appena ciò che erano.",
		"resta un istante nella corte in rovina del trono: il silenzio è così pieno che si sente lo strisciare di uno stivale sulla pietra.",
	},
	["tir.subzone_enter.w17.part.014"] = {
		"Ecco la North Coast. Mare grigio, ciottoli grigi, e la prima aria di Tirisfal che sappia di qualcosa che non sia terra vecchia.",
		"La terra finisce qui, in una risacca fredda. Oltre l'acqua c'è il resto del mondo, che si fa gli affari suoi.",
	},
	["tir.subzone_enter.w17.part.015"] = {
		"Agamand Mills. Una famiglia che possedeva tutto questo, e ora ci cammina sopra senza sapere di chi fosse. È una crudeltà tutta particolare.",
		"I mulini sono ancora in piedi e le macine ancora pronte. È cambiata solo la famiglia del mugnaio, e non in meglio.",
	},
	["tir.subzone_enter.w17.part.016"] = {
		"passa da un tratto di paese morto a un altro: cambiano gli steccati, l'erba grigia non cambia affatto.",
		"supera un cartello inclinato coi bracci marciti, di cui resta solo il palo, puntato dritto verso l'alto.",
		"scavalca un cippo di confine spezzato ed entra in un altro appezzamento di Tirisfal, uguale al precedente tranne che nei suoi silenzi.",
	},
	["tir.victory.w17.won.001"] = {
		"Torna il silenzio. L'erba grigia si rialza e Tirisfal riprende ad aspettare.",
		"Fatto. Tirisfal non ha nemmeno alzato lo sguardo.",
		"Finito. La cappa non si muove nemmeno.",
	},
	["tir.victory.w17.won.002"] = {
		"Sistemato. La terra di Lordaeron se ne occupi.",
		"Giù, nella terra di Lordaeron. Un posto lo trova sempre.",
		"Chiuso, e la polvere di Lordaeron ci si posa sopra.",
	},
	["tir.victory.w17.won.003"] = {
		"lascia ricadere le braccia, e il silenzio grigio di Tirisfal si richiude sul punto come acqua.",
		"rialza la testa mentre la cappa malsana sembra chinarsi, curiosa, e poi perdere interesse.",
		"abbassa la guardia e lascia tornare la quiete grigia.",
	},
	["tir.victory.w17.won.004"] = {
		"Una torcia in meno sulle colline. Ne manderanno un'altra, e un'altra, finché della Scarlet Crusade non resterà nessuno da mandare.",
		"Voleva salvare Lordaeron. Adesso giace nel suo fango.",
	},
	["tir.victory.w17.won.005"] = {
		"Alla tua predica mancava un bel finale, crociato.",
		"Racconta ai tuoi confratelli com'è andata, crociato. Ah, già.",
		"La tua crociata finisce in un fosso, crociato. Come quasi tutte.",
	},
	["tir.victory.w17.won.006"] = {
		"Erano venuti a bruciare i morti. I morti avevano altri programmi.",
		"Epurare i non morti, ripetevano. Ho avuto qualcosa da ridire.",
	},
	["tir.victory.w17.won.007"] = {
		"Che le torri di guardia della Scarlet Crusade lo vedano pure, se stanno guardando.",
		"Se qualche crociato ha visto la scena dalle colline, spero abbia preso appunti.",
		"Le voci corrono, su queste colline. Che la Scarlet Crusade le senta.",
	},
	["tir.victory.w17.won.008"] = {
		"Una piccola vittoria in un paese morto. Me la tengo: Tirisfal non ne regala molte.",
		"Di vittorie, da queste parti, se ne vedono poche. Questa me la tengo stretta.",
		"Piccola, ma mia. Da queste parti vale parecchio.",
	},
	["tir.victory.w17.won.009"] = {
		"Riposa. Se a qualcosa in questa terra è concesso, che sia a te.",
		"Giaci in pace. Tirisfal non l'ha concesso a molti.",
		"Dormi. Tirisfal ha custodito di peggio.",
	},
	["tir.victory.w17.won.010"] = {
		"spinge col piede un po' di terra grigia sui resti, quanto di più vicino a una sepoltura Tirisfal possa ancora offrire.",
		"indugia sulla cosa morta caduta, come se le dovesse una parola che nessuno ricorda più.",
		"sparge una manciata di terra grigia su ciò che resta.",
	},
	["tir.victory.w17.won.011"] = {
		"Aveva un nome, un tempo, e un campo da lavorare. Il Re dei Lich gli ha preso entrambi. Io ho solo preso quel che restava.",
		"Chiunque fosse quel contadino, se n'era andato da un pezzo. Io ho solo sbrigato le carte.",
		"Riposa, contadino. I solchi possono aspettare.",
	},
	["tir.victory.w17.won.012"] = {
		"Per quel che resta di Lordaeron, chiunque tenga ancora il conto.",
		"Questo è per il vecchio regno. Qualcuno dovrà pur tenerne il conto.",
		"Il conto di Lordaeron cresce di uno.",
	},
	["tir.victory.w17.won.013"] = {
		"Fatto. Niente applausi, solo i corvi che si sistemano sui rami.",
		"Fatto. Brill non ne saprà niente, e mi sta benissimo.",
	},
	["tir.victory.w17.won.014"] = {
		"rialza lentamente le spalle nel grigio, lo scontro finito e la terra che già lo dimentica.",
		"arretra nell'erba morta, faccenda chiusa; Tirisfal non se n'è accorta.",
	},
	["tir.victory.w17.won.015"] = {
		"Alla fine si prende tutto, Tirisfal. Questo gliel'ho consegnato in anticipo.",
		"Tirisfal fa collezione. Consegna effettuata.",
	},
	["tir.victory.w17.won.016"] = {
		"Questa terra mi ha già tenuto una volta, e poi mi ha lasciato andare. Quello non avrà la mia fortuna.",
		"A Tirisfal la morte non è riuscita a tenermi. Con quello forse andrà meglio.",
	},
	["tir.victory.w17.won.017"] = {
		"Prima Rot Hide, adesso solo marcio. Ci sta.",
		"Una tomba in meno da saccheggiare, a Tirisfal.",
	},
	["tir.victory.w17.won.018"] = {
		"La cappa si richiude sul posto come un coperchio. A Tirisfal il rumore non dura mai.",
		"Il silenzio torna in fretta, qui. Tirisfal il chiasso non l'ha mai amato.",
		"Silenzio, quello di Tirisfal, spesso come lana.",
	},
	["tir.victory.w17.won.019"] = {
		"Questo pezzo di Tirisfal è sgombro. Manca soltanto tutto il resto.",
		"Un angolo di Tirisfal ripulito. Gli altri aspettino il loro turno.",
	},
	["tir.victory.w17.won.020"] = {
		"ascolta l'ultimo gorgoglio spegnersi e si scrolla di dosso il fango della riva.",
		"lascia tornare la quiete sulla riva e si toglie dalla manica un po' di bava che sa di pesce.",
	},
	["tir.victory.w17.won.021"] = {
		"Il Lordaeron aveva cavalieri che avrebbero brindato per molto meno. Io mi limito a un cenno.",
		"Nel vecchio regno le campane avrebbero suonato per meno. Qui c'è solo il silenzio.",
		"Niente araldi, niente campane. Solo il grigio che prende nota.",
	},
	["tir.victory.w17.wry.001"] = {
		"La popolazione di Tirisfal è appena calata di uno. Difficile accorgersene, a dire il vero.",
		"Nessuno, a Tirisfal, ne sentirà la mancanza. Qui non manca niente a nessuno.",
	},
	["tir.victory.w17.wry.002"] = {
		"In qualche laboratorio uno speziale sente che un campione perfetto sta andando sprecato.",
		"La Royal Apothecary Society lo vorrebbe insaccato ed etichettato. Dovrà chiederlo con gentilezza.",
		"Uno speziale, chissà dove, ha appena sentito una fitta.",
	},
	["tir.victory.w17.wry.003"] = {
		"I corvi saranno entusiasti. Non ringraziatemi, uccellacci.",
		"Ecco qua, corvi. Pranzo offerto da chi passava di qui.",
		"Corvi di Tirisfal, la tavola è servita.",
	},
	["tir.victory.w17.wry.004"] = {
		"Solo a Tirisfal uno scontro riesce a ravvivare il paesaggio.",
		"A dirla tutta, quella zuffa è stata la cosa più colorata vista da queste parti in anni.",
	},
	["tir.victory.w17.wry.005"] = {
		"Resta lì. A Tirisfal tutto prova a rialzarsi; tu potresti fare eccezione.",
		"Sii la prima cosa di Tirisfal che resta dove la si mette.",
		"Non muoverti più. Da queste parti è un talento raro.",
	},
	["tir.victory.w17.wry.006"] = {
		"dà un colpetto col piede a ciò che resta, per pura usanza locale.",
		"concede una pausa educata prima di voltarsi. A Tirisfal un finale va sempre ricontrollato.",
	},
	["tir.victory.w17.wry.007"] = {
		"Giù al primo tentativo. Alcuni di noi non sono mai stati così ordinati.",
		"Tutto sbrigato in un colpo solo. Io, per morire, ho fatto il giro lungo.",
	},
	["tir.victory.w17.wry.008"] = {
		"Tirisfal: vieni per l'aria buona, resti per sempre.",
		"A Tirisfal quasi tutti i soggiorni diventano definitivi.",
	},
	["tir.victory.w17.wry.009"] = {
		"Qualcuno dovrà occuparsi della sepoltura. Non io. Tanto, a Tirisfal, la lista d'attesa è lunga.",
		"Inutile scavare una fossa. Da queste parti non tengono.",
		"Ci penserà il terreno. Ha fatto pratica.",
	},
	["tir.victory.w17.wry.010"] = {
		"Direi riposa in pace, ma ho visto come va a finire da queste parti.",
		"Pace all'anima tua. Insomma: la versione di Tirisfal.",
		"Pace, ammesso che Tirisfal ne abbia d'avanzo.",
	},
	["tir.victory.w17.wry.011"] = {
		"si raschia il fango grigio da un tacco e lo chiama fare ordine.",
		"si spolvera le maniche con grande dignità, come se Tirisfal avesse un codice d'abbigliamento.",
	},
	["tir.victory.w17.wry.012"] = {
		"Atterraggio riuscito, finalmente. Il cielo di Tirisfal è già più tranquillo.",
		"Basta sbattere d'ali. Un silenzio così, Tirisfal non lo regala spesso.",
	},
	["tir.victory.w17.wry.013"] = {
		"Un problema in meno per Tirisfal. Ne restano circa mille.",
		"Risolto uno dei guai di Tirisfal. Ne mancano solo novecento.",
	},
	["tir.victory.w17.wry.014"] = {
		"Sdraiati e smettila di far fare brutta figura agli altri morti.",
		"Persino per Tirisfal, era un modo sciatto di andarsene in giro.",
	},
	["tir.victory.w17.wry.015"] = {
		"Vinci uno scontro a Tirisfal e la terra si limita a tenere il broncio un po' di più.",
		"La cappa non si è sollevata. Del resto non me l'aspettavo.",
		"La terra continua a tenere il muso. Pazienza.",
	},
	["tir.victory.w17.wry.016"] = {
		"Che qualcuno lo racconti giù al Gallows' End. No? Pazienza.",
		"Questa vale almeno un giro al Gallows' End.",
	},
	["tir.victory.w17.wry.017"] = {
		"sfida l'orizzonte grigio con lo sguardo, come per dire a Tirisfal: provaci.",
		"si guarda attorno nei campi morti come aspettando un applauso, e riceve in cambio il silenzio di sempre.",
	},
	["tir.victory.w17.wry.018"] = {
		"È il guaio di Tirisfal: vinci, e sembra comunque che tu abbia perso.",
		"A Tirisfal la vittoria somiglia parecchio alla sconfitta, solo che sei tu ad andartene a piedi.",
		"Vinto. Non sembra, ma qui vincere ha quest'aria.",
	},
	["tir.victory.w17.wry.019"] = {
		"Persino le bestie di Tirisfal sono malaticce. È stato quasi un favore.",
		"Spelacchiata, acida e sistemata. Le bestie di Tirisfal non hanno mai avuto fortuna.",
		"Una bestiaccia pulciosa in meno per queste radure.",
	},
	["tir.weather_change.w17.sky.001"] = {
		"Comincia a piovere. A Tirisfal la pioggia, più che cadere, si sistema, come un inquilino che ha intenzione di restare.",
		"Pioggia, adesso, sottile e costante. I campi grigi si scuriscono di una tonalità, ed è l'unico cambiamento che ammettono.",
		"Ecco la pioggia. I solchi si riempiono, i sentieri si ammorbidiscono, e Tirisfal ha la stessa aria cupa di prima, solo più bagnata.",
	},
	["tir.weather_change.w17.sky.002"] = {
		"alza il viso mentre le prime gocce cominciano a picchiettare sui tetti sfondati lì vicino, forti come dita che tamburellano su un tavolo in mezzo a tutto quel silenzio.",
		"guarda la pioggia scurire le lapidi una dopo l'altra, i nomi incisi che risaltano più netti man mano che la pietra si bagna.",
		"continua a camminare mentre arriva la pioggia, e la strada grigia diventa fango grigio sotto i piedi.",
	},
	["tir.weather_change.w17.sky.003"] = {
		"La nebbia sale dai campi bassi e si mangia gli steccati un palo dopo l'altro. A Tirisfal persino il tempo preferisce strisciare.",
		"Nebbia. Adesso gli alberi morti sono solo dicerie, e ogni suono sembra arrivare da qualche parte alle mie spalle.",
		"Ecco la nebbia, bianca e lenta. È la prima cosa di Tirisfal che non sia grigia, e non migliora niente lo stesso.",
	},
	["tir.weather_change.w17.sky.004"] = {
		"Nebbia. Splendido. Adesso gli zombi possono anche fare la sorpresa.",
		"Ma certo, la nebbia. Tirisfal temeva di diventare troppo allegra.",
		"Nebbia, perché a questo posto mancava proprio un buon motivo per sobbalzare davanti ai pali degli steccati.",
	},
	["tir.weather_change.w17.sky.005"] = {
		"alza gli occhi mentre il tempo si rasserena, ma il cielo di Tirisfal si schiarisce solo fino al suo solito pallore malato, e più in là non va.",
		"guarda l'aria farsi limpida sui campi finché ogni ramo morto e ogni palo di steccato risaltano netti, come tracciati a inchiostro.",
		"si scrolla l'umido dal mantello mentre il cielo si schiarisce, per quanto si schiarisca mai un cielo da queste parti, fino a un grigio piatto e uniforme.",
	},
	["tir.weather_change.w17.sky.006"] = {
		"Si è schiarito. Adesso rivedo le torri della Scarlet Crusade sulle colline. Non posso dire che mi mancassero.",
		"Sereno, lo chiamano. A Tirisfal vuol dire che nel grigio vedi un po' più lontano. Non che ci sia molto di più da vedere, eh.",
	},
	["tir.journey.w25.claw.001"] = {
		"sente gli artigli posteriori del pipistrello staccarsi dal parapetto spezzato, uno dopo l'altro, e poi sotto non c'è che aria.",
		"avverte la bestia mollare il suo trespolo di pietra un artiglio per volta, un raschio secco che finisce in un tuffo ondeggiante e poi nella salita.",
		"osserva le zampe uncinate che stringevano la sporgenza ripiegarsi sotto il ventre del pipistrello, mentre si issa nella luce grigia.",
	},
	["tir.journey.w25.claw.002"] = {
		"nota i piccoli artigli uncinati alla piega di ogni ala che si flettono mentre il pipistrello sale, come se volesse ancora qualcosa a cui aggrapparsi.",
		"vede l'artiglio sul gomito dell'ala più vicina aprirsi e chiudersi a ogni colpo, a stringere l'aria come una mano che non trova il corrimano.",
		"tiene d'occhio i piccoli artigli sul bordo delle ali, che si contraggono a ogni battuta: l'unica parte della bestia che sembri nervosa.",
	},
	["tir.journey.w25.claw.003"] = {
		"tiene ben strette le redini mentre il pipistrello scarta a sinistra senza ragione apparente, poi a destra, poi dritto in su.",
		"si lascia sballottare per i primi colpi d'ala, mentre il pipistrello prova tre direzioni prima di sceglierne una, imbronciato.",
		"regge a uno scarto di lato che il pipistrello sembra trovare brillante, e un orecchio si piega all'indietro come in attesa di un complimento.",
	},
	["tir.journey.w25.claw.004"] = {
		"Le dita hanno trovato il pomo della sella e non vogliono lasciarlo. Non gliel'ho detto io. Hanno deciso da sole.",
		"Mi tengo con più che le mani. Ginocchia, talloni, pura ostinazione. Il pipistrello non sembra accorgersi di niente.",
		"Stringere il pomo, ginocchia dentro, e lasciare che pensi la bestia. È tutto quello che mi ha detto l'addestratore, e dovrà bastare.",
	},
	["tir.journey.w25.claw.005"] = {
		"Attento alle dita, addestratore. Ha più artigli che giudizio.",
		"E vai, allora. Artigli dentro, orecchie su, e cerca di non farmi cadere.",
		"Va bene, va bene, mi tengo. Puoi smettere di squittire.",
	},
	["tir.journey.w25.claw.006"] = {
		"si stacca da un trespolo segnato da innumerevoli graffi d'artiglio, solchi chiari incisi nella pietra antica dai pipistrelli partiti da quello stesso punto.",
		"si lascia dietro una sporgenza consumata in due punti, dove un pipistrello dopo l'altro ha stretto e mollato, stretto e mollato.",
	},
	["tir.journey.w25.claw.007"] = {
		"Quegli artigli sarà meglio che siano ripiegati. Alle mie ginocchia ci tengo.",
		"Ritira le zampe, bestia. Le fai penzolare come lenze da pesca.",
	},
	["tir.journey.w25.claw.008"] = {
		"scende con un raschio d'artigli sulla pietra, mentre il pipistrello afferra la prima sporgenza spezzata e si ferma dondolando; poi scivola giù dalla sella.",
		"sente le zampe posteriori della bestia agganciarsi a un blocco crollato con uno stridio secco, e il pipistrello si ferma tremando; smonta subito.",
		"tocca le pietre con un sobbalzo quando gli artigli del pipistrello mordono le lastre crepate, raspano e finalmente tengono.",
	},
	["tir.journey.w25.claw.009"] = {
		"trova tre graffi freschi nel cuoio della sella, dove l'artiglio dell'ala si è impigliato atterrando, e ci passa sopra un dito.",
		"nota un piccolo strappo nell'orlo del mantello, opera di un artiglio dell'ala durante la discesa, e ci sospira sopra.",
	},
	["tir.journey.w25.claw.010"] = {
		"si fa da parte mentre il pipistrello, libero dal carico, solleva una zampa e si gratta dietro un orecchio enorme con evidente sollievo.",
		"osserva il pipistrello infilare un artiglio dell'ala nel pelo del petto e strigliarsi di gran lena, come per togliersi di dosso il ricordo del passeggero.",
		"scende, e da quel momento per il pipistrello non esiste più: è troppo occupato a pulirsi gli artigli con i denti.",
	},
	["tir.journey.w25.claw.011"] = {
		"Da vicino, a terra, gli artigli sono più grandi di quanto pensassi. Uncinati, neri, e consumati in punta da tutta la pietra che hanno stretto.",
		"Non gli avevo mai guardato bene le zampe fino ad ora. Cinque uncini ciascuna, e una presa che ha rigato la lastra dove è sceso.",
		"Adesso che gli sto accanto vedo gli artigli con cui ha afferrato le pietre: uncini da macellaio, che il pipistrello flette pigro, come chi fa scrocchiare le nocche.",
	},
	["tir.journey.w25.claw.012"] = {
		"Piano con quelle zampe, che mi sollevi le lastre.",
		"Puoi mollare il sasso, adesso. Siamo fermi.",
		"Calma, calma. Sono a terra. Puoi rilassarti.",
	},
	["tir.journey.w25.claw.013"] = {
		"Non preoccupatevi per me, addestratore. Ho visto di peggio di un atterraggio storto. Dalla parte sbagliata della tomba, per giunta.",
		"Mani fredde, bestia fredda, pietre fredde. Andiamo d'accordo, noi tre.",
	},
	["tir.journey.w25.claw.014"] = {
		"Lo ammetto: nel momento in cui quegli artigli si sono chiusi sulle pietre, ho chiuso gli occhi. Non ditelo all'addestratore.",
		"C'è mezzo istante, all'arrivo, in cui il pipistrello allunga le zampe e non sai ancora se la pietra terrà. Quel mezzo istante non mi piace.",
	},
	["tir.journey.w25.departing.001"] = {
		"vede comparire i tetti di Brill accanto alla strada, piccoli e storti, con un filo di fumo che sale da un camino.",
		"distingue Brill mentre il pipistrello sale: un mucchietto di tetti spioventi accanto alla strada, e il fumo del camino della locanda piegato dal vento.",
	},
	["tir.journey.w25.departing.002"] = {
		"Il lago a sud è liscio come un vassoio di peltro. Sopra non si muove nulla, e pare che non si sia mai mosso nulla.",
		"A sud il lago ha il lucore spento di un vecchio cucchiaio. È l'unica cosa chiara in vista, e chiara proprio non è.",
	},
	["tir.journey.w25.departing.003"] = {
		"si volta col pipistrello verso est, dove basse colline scure reggono l'orizzonte e Tirisfal vi sfuma dentro senza confine.",
		"guarda a oriente mentre il pipistrello sale, verso le colline lontane dove la Scarlet Crusade fa la guardia, scure, piccole e pazienti.",
	},
	["tir.journey.w25.departing.004"] = {
		"Sulla strada laggiù striscia un carro, grande come uno scarafaggio e veloce più o meno uguale. Saluterei, se servisse.",
		"Un carretto sulla strada, grande come una briciola. In questo momento vado più veloce di chiunque a Tirisfal, e si vede.",
		"Guarda la strada da quassù. Tutte le buche che ho maledetto, in fila.",
	},
	["tir.journey.w25.departing.005"] = {
		"Guarda Brill. Potrei nasconderla dietro il pollice.",
		"Vista da quassù Brill non è più grande di un'unghia. Sembra scortese dirlo.",
	},
	["tir.journey.w25.departing.006"] = {
		"scorge un mulino a vento in mezzo ai campi, le pale ridotte al traliccio nudo, che ogni tanto fa ancora un giro per abitudine.",
		"guarda dall'alto un mulino le cui pale sono ormai solo ossa di legno, e lo vede compiere un mezzo giro lento al passaggio del pipistrello.",
	},
	["tir.journey.w25.departing.007"] = {
		"Tirisfal ha un colore a cui non ho mai trovato un nome. Non è grigio, non è verde. È il colore di una cosa lasciata fuori troppe stagioni.",
		"Ho provato a dare un nome al colore di Tirisfal visto dall'aria. Cenere con dentro il muschio, forse. O un mantello che nessuno lava dai tempi della piaga.",
	},
	["tir.journey.w25.departing.008"] = {
		"nota, mentre Tirisfal si allarga di sotto, che laggiù niente fa ombra: la luce grigia viene da ogni parte e da nessuna.",
		"vede la campagna illuminata piatta e uniforme dalla luce grigia, nessuna ombra sotto gli alberi, come se l'intera regione fosse dipinta su un muro.",
	},
	["tir.journey.w25.departing.009"] = {
		"Ogni fattoria che sorvolo ha la porta spalancata. Nessuno ha chiuso, andandosene. Nessuno era in condizione di farlo.",
		"Dall'aria si notano le porte. Ogni fattoria laggiù ha lasciato l'uscio socchiuso, come si fa quando si conta di tornare subito.",
	},
	["tir.journey.w25.departing.010"] = {
		"sorvola un cimitero in mezzo ai campi, le lapidi allineate in file ordinate, le uniche linee dritte rimaste a Tirisfal.",
		"abbraccia con lo sguardo un cimitero cintato, le pietre in file più ordinate di qualunque altra cosa in vista.",
	},
	["tir.journey.w25.departing.011"] = {
		"scorge una pattuglia della Deathguard sulla strada, qualche perlina scura che scorre su un filo grigio.",
		"vede una fila di Deathguard in marcia sulla strada, così minuscoli che sembrano fermi mentre è la strada a scorrere.",
	},
	["tir.journey.w25.departing.012"] = {
		"Mi viene sempre voglia di salutare quelli sulla strada. Non alzano mai gli occhi. A Tirisfal guardare in su non serve a molto.",
		"Ogni volta la tentazione di salutare qualcuno laggiù. Nessuno alza mai lo sguardo. A Tirisfal si guarda per terra, e non senza motivo.",
		"A volte saluto lo stesso. Tirisfal non ricambia.",
	},
	["tir.journey.w25.departing.013"] = {
		"sale abbastanza da vedere i boschi scuri di Tirisfal stringersi intorno ai campi, tronchi contorti chini l'uno sull'altro come vecchie comari.",
		"guadagna quota sopra il margine dei boschi contorti, le chiome spoglie annodate così fitte da sembrare un unico groviglio di corda scura.",
	},
	["tir.journey.w25.departing.014"] = {
		"Partire mi sembra sempre più leggero di quanto dovrebbe. Quassù niente mi chiede niente. Il vento non conta.",
		"Quello che ho lasciato a metà resta laggiù, per ora. Il pipistrello porta me e nient'altro.",
		"Per un po' nessuno può raggiungermi. Il pensiero mi sta comodo.",
	},
	["tir.journey.w25.departing.015"] = {
		"Tutto questo era un regno. Campi, mulini, una capitale, un re. Con un giro di testa si abbraccia tutto quello che è andato perduto.",
		"Il cuore del vecchio Lordaeron è sotto le ali, e posso abbracciarlo con un'occhiata. Un regno non dovrebbe stare in un'occhiata sola.",
	},
	["tir.journey.w25.departing.016"] = {
		"guarda Tirisfal e trova la foschia a fare il solito: le colline vicine e quelle lontane sembrano alla stessa identica distanza.",
		"spazia con lo sguardo mentre il pipistrello si stabilizza, e la foschia malata appiattisce ogni distanza: la fattoria più lontana non pare più distante della vicina.",
	},
	["tir.journey.w25.departing.017"] = {
		"Ciao, Tirisfal. Tienimi in caldo il grigio.",
		"Addio, campi morti. Non andrete da nessuna parte.",
		"Si parte. Grigio dietro, grigio davanti.",
	},
	["tir.journey.w25.departing.018"] = {
		"sorvola campi dove i vecchi solchi corrono ancora dritti sotto l'erba morta, arati per un raccolto che non è mai arrivato.",
		"vede dall'alto i solchi di una fattoria che nessuno ha mietuto, ancora appena visibili, come una scritta raschiata via da una pagina.",
	},
	["tir.journey.w25.departing.019"] = {
		"Tirisfal dall'alto: grigio, poi più grigio, poi un po' di marrone per variare. Qualcuno dovrebbe dipingerla. Qualcuno con un solo vasetto di colore.",
		"Si vedono tutti i colori di Tirisfal in un colpo solo, quassù. Tutti e due.",
	},
	["tir.journey.w25.departing.020"] = {
		"si sistema in sella quando la salita si spiana: le rovine alle spalle, Tirisfal davanti, e in mezzo solo il vento.",
		"allenta un poco la presa quando il pipistrello trova il volo piano, e lascia scorrere sotto le ali la campagna grigia.",
	},
	["tir.journey.w25.departing.021"] = {
		"Questi campi ora sono nostri, morti o no. I vivi non li volevano. Abbiamo preso quel che restava e ne abbiamo fatto un paese.",
		"Lo vedo tutto, quassù: le fattorie morte, i boschi scuri, i tetti testardi accanto alla via. Nostro, ogni metro grigio.",
	},
	["tir.journey.w25.departing.022"] = {
		"segue con gli occhi un ruscello che serpeggia verso il lago, un filo d'argento opaco in mezzo al grigio.",
		"segue dalla sella un torrente che scende a sud tra i campi, l'unica cosa laggiù che si muova con uno scopo.",
	},
	["tir.journey.w25.departing.023"] = {
		"Vento in faccia, rovine alle spalle. Mi basta.",
		"Aria. Tanta, e tutta in movimento. Bene.",
		"Aria aperta e niente muri. Così va meglio.",
	},
	["tir.journey.w25.departing.024"] = {
		"Il primo minuto in volo è l'unico momento in cui Tirisfal mi sorprende. Dopo, sono campi.",
		"Per un minuto o giù di lì, uscendo dalle rovine, la regione sembra una cosa nuova. Poi gli occhi se la ricordano.",
	},
	["tir.journey.w25.departing.025"] = {
		"insegue con lo sguardo la vecchia strada che si allontana dalle rovine, finché diventa un graffio e la foschia la cancella.",
		"gira la testa per seguire la strada fuori dalle rovine fin dove si riesce, finché la foschia non se la prende.",
	},
	["tir.journey.w25.departing.026"] = {
		"Un albero morto su una collina laggiù tiene i rami alzati come se qualcuno gli avesse fatto una domanda. Sembra che aspetti ancora la risposta.",
		"Su un'altura c'è un albero spoglio con le braccia alzate. Sono anni che si arrende a nessuno.",
	},
	["tir.journey.w25.departing.027"] = {
		"scorge laggiù uno spaventapasseri in un campo, ancora in servizio, a fare la guardia a niente contro nessuno.",
		"nota uno spaventapasseri lontano, braccia aperte, che tiene ancora lontani i corvi da un campo dove da anni non cresce niente.",
	},
	["tir.journey.w25.departing.028"] = {
		"Quassù non faccio commissioni per nessuno. Sono solo {g:un passeggero|una passeggera} su un pipistrello, e il pipistrello non fa domande.",
		"Per un po' nessuno può affidarmi un compito, un pacco o una lamentela. Basta questo a ripagare l'odore.",
	},
	["tir.journey.w25.departing.029"] = {
		"Ecco che se ne va la terra. Più tardi la rivoglio.",
		"Su. Via. Splendido. Nessuno parli dell'odore.",
	},
	["tir.journey.w25.departing.030"] = {
		"Ogni cimitero di Tirisfal è mezzo vuoto, e da quassù le fosse aperte sembrano buchi in un sorriso. Cerco di non pensare a chi ne è uscito.",
		"Dall'aria i cimiteri hanno vuoti nelle file. Non tutti i morti sono rimasti al loro posto. Qualcuno, immagino, cammina sulle strade là sotto.",
	},
	["tir.journey.w25.departing.031"] = {
		"guarda una fattoria scorrere sotto le ali, il tetto crollato al punto che dall'alto sembra una scatola aperta e vuota.",
		"vede passare sotto di sé un fienile senza tetto, le travi nude come le righe di un registro dove non è scritto niente.",
	},
	["tir.journey.w25.departing.032"] = {
		"Quassù il vento mi passa dritto attraverso. Tra le cuciture, tra i vuoti. Non mi dà fastidio. È l'unico freddo per cui sono {g:fatto|fatta}.",
		"Dita fredde sulle cinghie, vento freddo tra le mie cuciture. Da morti, volare è solo questione di tempo che fa.",
	},
	["tir.journey.w25.departing.033"] = {
		"La strada per Brill, a piedi, è un bel pezzo. Da quassù tutto il tragitto è largo quanto la mia mano.",
		"Brill se ne sta accanto alla strada come un gatto davanti a una porta: piccola, ingobbita, e per niente intenzionata a spostarsi.",
	},
	["tir.journey.w25.departing.034"] = {
		"compie un giro sopra le rovine mentre il pipistrello sceglie la rotta, e tutta Tirisfal ruota piano tutt'intorno, come una grande ruota grigia.",
		"gira una volta intorno alle rovine mentre il pipistrello trova la direzione, e campi, boschi e il riflesso lontano del lago sfilano via a turno.",
	},
	["tir.journey.w25.departing.035"] = {
		"Sulle pietre nessuno a cui dire addio. Nessuno se lo aspetta. È l'abitudine più gentile di Tirisfal.",
		"Nel cortile non c'era nessuno a salutarmi. Non c'è mai. Ho deciso che mi sta bene così.",
		"Le pietre non sentono la mancanza di chi parte. Lo trovo riposante.",
	},
	["tir.journey.w25.departing.036"] = {
		"Pioggia in salita. Al pipistrello non importa. A quanto ne so, al pipistrello non è mai importato niente.",
		"Si sale dentro la pioggia. Laggiù le rovine si bagnano anche senza di me. Se la caveranno.",
	},
	["tir.journey.w25.departing.037"] = {
		"Su, dentro la notte. Le rovine sotto sono solo forme più scure sullo scuro, e da qualche parte brilla un braciere solitario.",
		"Decollare di notte è come cadere all'insù. Niente terra, niente cielo, solo il pipistrello che lavora e il freddo.",
	},
	["tir.journey.w25.departing.038"] = {
		"lascia le rovine al crepuscolo, con le poche finestre di Brill già accese, piccole e gialle accanto alla strada che si scurisce.",
		"si allontana nel crepuscolo, la foschia sopra i campi che prende il colore di un livido e le prime lanterne accese nelle fattorie ancora abitate.",
	},
	["tir.journey.w25.departing.039"] = {
		"Aria limpida, per una volta. Vedo fino alle colline. Non farci l'abitudine, mi dico.",
		"Una giornata limpida su Tirisfal. Qualcuno se lo segni.",
	},
	["tir.journey.w25.downwing.001"] = {
		"fa un giro basso sopra le rovine, tanto da poter contare le tegole che mancano, prima che il pipistrello si lasci cadere nel cortile spezzato.",
		"scende a spirale stretta sulla vecchia capitale: le mura ruotano tutt'intorno finché gli artigli del pipistrello non trovano il lastricato.",
		"plana a larghe volute sulle mura in rovina, e a ogni giro il cortile si fa più vicino.",
	},
	["tir.journey.w25.downwing.002"] = {
		"atterra con uno stridio di artigli sulla pietra crepata, e uno sbuffo di polvere vecchia si alza attorno alle zampe del pipistrello, poi ricade.",
		"tocca terra di colpo tra i blocchi caduti, e la ghiaia schizza via dagli artigli in ogni direzione.",
		"si posa su una lastra che si inclina sotto il peso del pipistrello e ricade con un colpo sordo, forte nel silenzio delle rovine.",
	},
	["tir.journey.w25.downwing.003"] = {
		"Quell'atterraggio l'ha deciso il pipistrello, non io.",
		"Che resti agli atti: non ho urlato.",
		"A terra. Io e il pipistrello dovremo parlare di quell'ultima virata.",
	},
	["tir.journey.w25.downwing.004"] = {
		"Dalla sella il suolo sale sempre più in fretta di quanto pensi. Un attimo prima è una macchia grigia, quello dopo è una certa crepa in una certa lastra.",
		"Strano come l'ultimo tratto voli via. Le Tirisfal restano sospese laggiù come dipinte, e poi d'un tratto c'è una pietra proprio sotto gli artigli.",
		"L'altezza trasforma tutto in una mappa. L'atterraggio disfa il lavoro in fretta: la mappa diventa una strada, la strada una crepa, e la crepa è sotto il mio stivale.",
	},
	["tir.journey.w25.downwing.005"] = {
		"scende rasente al guscio dell'antica sala del trono, tanto vicino da vedere gli intagli del cornicione consumati fino a diventare grumi.",
		"arriva basso sopra la sala senza tetto dove un tempo sedeva un re, e atterra nel cortile che una volta riceveva i suoi ospiti.",
	},
	["tir.journey.w25.downwing.006"] = {
		"vede i boschi di Tirisfal salire incontro al pipistrello, neri e storti, ogni ramo piegato dalla stessa parte, come se la foresta intera avesse sussultato una volta e non si fosse più raddrizzata.",
		"sorvola basso i boschi contorti vicino alle rovine, le cime spoglie a portata di mano, finché le mura si aprono e il cortile {g:lo|la} accoglie.",
		"cala verso le rovine sopra un boschetto di alberi morti, i cui rami si tendono verso l'alto come se il pipistrello valesse la pena di acchiapparlo.",
	},
	["tir.journey.w25.downwing.007"] = {
		"scende mentre i tetti di Brill scivolano dietro una collina, e poi ci sono solo muro, pietra e lo strattone degli artigli.",
		"guarda il riflesso del lago sparire sotto la linea delle mura mentre il pipistrello cala, e la grande veduta si richiude come un libro.",
		"vede la strada per Brill affondare sotto il bordo delle mura mentre il pipistrello perde quota, una striscia pallida inghiottita dalla pietra.",
	},
	["tir.journey.w25.downwing.008"] = {
		"Non serve salutare: quell'atterraggio l'hanno visto tutti.",
		"Splendido. Ho sempre sognato di arrivare da qualche parte in uno sbuffo della mia stessa polvere.",
		"Ditemi che nessuno ha visto il momento in cui gli abbracciavo il collo.",
	},
	["tir.journey.w25.downwing.009"] = {
		"All'inizio le Tirisfal salgono piano, come un telo grigio sollevato da terra, poi d'un tratto sono erbacce, pietra e la linea storta di una strada.",
		"Prima le Tirisfal sono un colore, poi una trama, poi cose singole: il palo di una staccionata, uno stelo secco, uno scarabeo su una lastra.",
	},
	["tir.journey.w25.downwing.010"] = {
		"vede la capitale in rovina emergere dalla foschia, porta dopo porta, come se il pipistrello scendesse in una città che non ha ancora saputo di essere caduta.",
		"punta verso la vecchia capitale di Lordaeron che prende forma nel grigio: prima la rocca, poi le mura, poi le macerie che riempiono ogni strada.",
		"guarda la vecchia capitale ricomporsi dal grigio mentre il pipistrello perde quota: una torre, una cortina di mura, una porta, ognuna spezzata, ognuna più presente della precedente.",
	},
	["tir.journey.w25.downwing.011"] = {
		"tocca terra su un lastricato che le erbacce separano da anni, uno stelo pallido schiacciato dall'artiglio del pipistrello che subito si rialza.",
		"arriva a terra su lastre spaccate dai cardi, le sole cose nel cortile che sembrano crescere con convinzione.",
	},
	["tir.journey.w25.downwing.012"] = {
		"Durante la discesa il colpo delle ali rimbalzava sulle vecchie mura, e per un attimo è sembrato che atterrasse con noi uno sciame intero di pipistrelli.",
		"Le rovine hanno risposto a ogni colpo d'ala, mentre scendevamo. Adesso il pipistrello tace, e le mura non hanno più niente da ripetere.",
		"Ogni colpo d'ala mi tornava indietro due volte dai muri. A terra conto solo i miei passi, e quasi non fanno eco.",
	},
	["tir.journey.w25.downwing.013"] = {
		"sente il pipistrello irrigidire le ali e lasciarsi cadere per l'ultimo tratto come un sacco, e si ritrova a terra prima di averlo deciso.",
		"asseconda l'ultimo sobbalzo del pipistrello, un salto dell'altezza di un uomo sulle pietre, e la scossa sale dai talloni fino alla testa.",
	},
	["tir.journey.w25.downwing.014"] = {
		"Poco prima che le mura chiudessero la vista, ho visto le colline a est, dove la Scarlet Crusade tiene le sue torri. Giù nel cortile non lo diresti mai.",
		"L'ultima cosa che ho visto oltre le mura sono state le colline lontane a est. Poi le pietre mi si sono chiuse intorno, e le terre della Scarlet Crusade sono diventate un problema di qualcun altro.",
	},
	["tir.journey.w25.downwing.015"] = {
		"scende tra le rovine nel buio, con la lanterna dell'addestratore che oscilla ai margini del cortile, l'unica luce in vista.",
		"atterra tra le sagome scure delle rovine, in una notte così fitta che solo lo stridio degli artigli sulla pietra annuncia che il suolo è arrivato.",
	},
	["tir.journey.w25.downwing.016"] = {
		"Il pipistrello mi ha portato giù con l'alba, e per qualche minuto le torri spezzate hanno avuto i bordi rosa. Poi il grigio se le è riprese.",
		"L'alba sulle rovine: quel tanto di colore che basta a ricordarmi come sarebbe questo posto se qualcuno ci vivesse ancora.",
	},
	["tir.journey.w25.downwing.017"] = {
		"atterra mentre l'ultima luce scola via dalle rovine, e le mura passano dal grigio a un grigio più scuro, fino a diventare un'unica sagoma contro il tramonto.",
		"plana al crepuscolo tra pietre che perdono i contorni a una a una, e resta lì finché la lampada dell'addestratore non è la cosa più luminosa rimasta.",
	},
	["tir.journey.w25.downwing.018"] = {
		"cala attraverso la nebbia e incontra il cortile quasi di sorpresa: le pietre spuntano dal bianco un istante prima che gli artigli le tocchino.",
		"atterra alla cieca nella nebbia, e per un po' le rovine sono soltanto la pietra sotto i piedi e la voce dell'addestratore da qualche parte a sinistra.",
	},
	["tir.journey.w25.downwing.019"] = {
		"Sereno, per una volta. Da lassù si vede tutta Tirisfal, e nessuna parte ci guadagna.",
		"Aria limpida sulle Tirisfal. Più rara di un sorriso tra queste rovine.",
	},
	["tir.journey.w25.downwing.020"] = {
		"Giù, e nessuno ci ha tirato addosso. Tirisfal fa la gentile.",
		"Nessuno ad aspettare, niente in fiamme. Un buon atterraggio, per gli standard di Tirisfal.",
	},
	["tir.journey.w25.downwing.021"] = {
		"Gli artigli del pipistrello hanno lasciato quattro graffi chiari sulla lastra. Ce ne sono centinaia, qui, che si incrociano e si sovrappongono: ogni atterraggio che questo cortile abbia mai visto, scritto nella pietra.",
		"Continuo a trovare segni d'artigli nel lastricato, i vecchi sotto i nuovi. I pipistrelli scrivono la loro storia sopra quella del re.",
		"Ogni pipistrello che sia mai atterrato qui ha lasciato il segno nel lastricato. Cerco quello del mio e non lo distinguo dagli altri.",
	},
	["tir.journey.w25.downwing.022"] = {
		"Scendendo, ho trovato un unico comignolo che fumava tra i tetti di Brill e non l'ho perso di vista finché le mura non l'hanno nascosto.",
		"Qualcuno aveva acceso un fuoco sotto i tetti di Brill. Dal pipistrello era l'unica cosa che si muovesse in tutte le Tirisfal, un filo sottile che ho seguito fino a terra.",
	},
	["tir.journey.w25.handler.001"] = {
		"non si muove mentre l'addestratore dà uno strattone a ogni cinghia, batte due colpi sulla sella e si fa indietro per lasciar andare il pipistrello.",
		"riceve un ultimo sguardo dall'addestratore, un cenno secco da quel volto ricucito, prima che il pipistrello venga lasciato all'aria.",
		"percepisce la mano fredda dell'addestratore saggiare il sottopancia un'ultima volta; poi uno schiocco di lingua, e il pipistrello si slancia via dalle pietre.",
	},
	["tir.journey.w25.handler.002"] = {
		"L'addestratore ha sussurrato qualcosa all'orecchio del pipistrello prima di mollarlo. Non a me. Ho il sospetto che la bestia abbia avuto istruzioni migliori delle mie.",
		"Ha parlato alla bestia, non a me, piano e con affetto, come si manda un bambino a fare una commissione. Il pipistrello ha mosso un orecchio ed è partito.",
		"Qualunque cosa gli abbia detto l'addestratore all'ultimo, ha funzionato. Per una volta vola dritto.",
	},
	["tir.journey.w25.handler.003"] = {
		"sente l'imbracatura scricchiolare e assestarsi mentre il pipistrello trova il ritmo, le fibbie che battono piano sulle spalle pelose.",
		"regge allo scossone quando la sella scivola di un dito da un lato mentre la bestia vira, e le cinghie si tendono a trattenerla con un gemito di cuoio vecchio.",
		"sale con gli anelli dell'imbracatura che tintinnano a tempo con le ali, un suono piccolo e costante sotto il ritmo largo del cuoio.",
	},
	["tir.journey.w25.handler.004"] = {
		"L'addestratore ha controllato che le ali del pipistrello non avessero strappi prima di farmi salire. Non le mie cinghie: le ali. Direi che ha le priorità giuste.",
		"L'ho visto passare il pollice su ogni piega di quell'ala, piano, prima ancora di guardarmi. Per lui viene prima la bestia, e forse è il modo più sicuro.",
	},
	["tir.journey.w25.handler.005"] = {
		"Grazie. Dite al vostro pipistrello che peso poco.",
		"Grazie. Cercherò di non stringere le redini come un gatto che annega.",
		"Grazie davvero. E no, non gli darò calci.",
	},
	["tir.journey.w25.handler.006"] = {
		"Mi chiedo cosa facesse l'addestratore prima di morire. Teneva cavalli, forse, o cani da caccia. Le sue mani trovavano le fibbie del pipistrello senza guardare.",
		"Qualcuno gli avrà insegnato a curare le bestie, ben prima della piaga. L'abitudine gli è sopravvissuta.",
		"C'è una pazienza da stalliere nel modo in cui si muove. Qualunque cosa fosse tra i vivi, quella parte di lui è rimasta.",
	},
	["tir.journey.w25.handler.007"] = {
		"si volta una volta e vede l'addestratore ancora in piedi tra le pietre, il viso all'insù, a guardare il pipistrello e non chi lo cavalca.",
		"guarda giù e vede l'addestratore che già rimpicciolisce tra le pietre spezzate, una mano alzata, ma se il saluto sia per chi vola o per la bestia non si capisce.",
		"scorge la figura magra dell'addestratore allontanarsi di sotto, immobile, a seguire il pipistrello con gli occhi accesi finché le mura non lo nascondono.",
	},
	["tir.journey.w25.handler.008"] = {
		"coglie il fischio basso e roco dell'addestratore, e il pipistrello risponde con un fremito di tutti i muscoli e un balzo nell'aria.",
		"riceve il congedo con una sola parola dell'addestratore, troppo bassa e secca per capirla, e una pacca a mano aperta sul fianco del pipistrello.",
	},
	["tir.journey.w25.handler.009"] = {
		"Ho avuto l'impressione che l'addestratore affidi il pipistrello a me meno volentieri di quanto affidi me al pipistrello. Forse ha ragione.",
		"L'ultimo sguardo dell'addestratore era chiarissimo: trattalo bene. Non me. Lui.",
		"Ha controllato l'umore del pipistrello prima di controllare come stavo in sella. C'è una classifica, e io non sono in testa.",
	},
	["tir.journey.w25.handler.010"] = {
		"Il segreto, ha detto l'addestratore, è piegarsi con il pipistrello e mai contro. Così mi piego, e lui sembra approvare, o almeno smette di ondeggiare.",
		"Piegarsi in avanti, non opporsi. Facile a dirsi da terra. Quassù tutto il corpo vorrebbe tirarsi indietro e aggrapparsi.",
	},
	["tir.journey.w25.handler.011"] = {
		"smonta e trova l'addestratore già lì, le dita fredde chiuse sulla briglia, a mormorare al pipistrello con una voce bassa e raschiata.",
		"consegna le redini all'addestratore, che le prende senza una parola e si volta subito a esaminare il pipistrello dalle orecchie agli artigli.",
		"scende mentre l'addestratore afferra la briglia e appoggia per un attimo la fronte sul muso del pipistrello, un gesto finito quasi prima che lo si veda.",
	},
	["tir.journey.w25.handler.012"] = {
		"Controlla il pipistrello prima di chiedere di me. Prima le ali, poi le zampe, poi una mano sulla mascella. Non mi offendo. La fatica l'ha fatta lui.",
		"L'addestratore spiega un'ala per volta, piano, tenendola contro la luce grigia per cercare gli strappi. Ho visto riservare meno cure ai vivi.",
		"Chissà se i pipistrelli sanno quanto sono fortunati. L'addestratore li tratta meglio di come molti trattano gli amici.",
	},
	["tir.journey.w25.handler.013"] = {
		"guarda l'addestratore frugare in una borsa e sollevare qualcosa di piccolo che si dimena, che il pipistrello gli toglie dalle dita con sorprendente delicatezza.",
		"si scansa mentre l'addestratore lancia alla bestia una manciata di scarafaggi da un vasetto, e il pipistrello li prende tutti al volo prima che tocchino le pietre.",
		"vede l'addestratore porgere una striscia di qualcosa di essiccato sul palmo aperto, e il pipistrello prenderla con la grazia di un cavallo che accetta una mela.",
	},
	["tir.journey.w25.handler.014"] = {
		"si volta e vede il pipistrello già appeso a testa in giù sotto un arco crepato, avvolto nelle ali come una borsa chiusa, un orecchio che ancora si gira.",
		"si attarda mentre l'addestratore convince il pipistrello a salire sotto un architrave spezzato, dove si aggancia e penzola a testa in giù, contentissimo.",
	},
	["tir.journey.w25.handler.015"] = {
		"Il vostro pipistrello vola bene. Atterra come una sedia che cade, ma vola bene.",
		"Ecco la vostra bestia, addestratore. È messa meglio di me.",
		"Grazie. Dategli qualcosa di buono; se l'è guadagnato.",
	},
	["tir.journey.w25.handler.016"] = {
		"passa accanto all'angolo dell'addestratore tra le rovine, dove un vaso di grasso, una spazzola dura e un rotolo di cinghie di ricambio stanno in ordine su un capitello caduto.",
		"nota la piccola scorta dell'addestratore riparata contro un muro spezzato: barattoli di unguento, strisce di cuoio per i rammendi, un ago d'osso già infilato.",
		"passa davanti a una panca di pietra crepata che l'addestratore ha fatto sua, coperta di fibbie, stracci e un vasetto di qualcosa per il cuoio delle ali.",
	},
	["tir.journey.w25.handler.017"] = {
		"Ci parla. Non ordini: chiacchiere. Qualcosa sul tempo, qualcosa su di me, credo. Il pipistrello ascolta meglio di quanto farebbe quasi chiunque.",
		"Allontanandomi ho colto qualche parola. Diceva al pipistrello che era stato bravo. A me non lo dice nessuno da un pezzo.",
		"Mentre lavora, l'addestratore canticchia ai pipistrelli, un suono sottile e stonato tra i denti. Sembra che a loro piaccia.",
	},
	["tir.journey.w25.handler.018"] = {
		"si ferma un attimo a guardare l'addestratore che trova un taglietto sul bordo posteriore di un'ala, lo osserva accigliato e ci picchietta sopra un po' d'unguento da un barattolino.",
		"rimane lì vicino mentre l'addestratore tiene aperta l'ala del pipistrello contro la luce, segue con un dito ossuto un piccolo strappo e poi cerca ago e filo.",
	},
	["tir.journey.w25.handler.019"] = {
		"si fa da parte mentre l'addestratore slaccia il sottopancia con strattoni rapidi ed esperti, e la sella si stacca dal dorso del pipistrello con un rumore umido.",
		"guarda l'addestratore allentare le cinghie e sollevare la sella, poi passare una mano aperta sul pelo del pipistrello dove poggiava il cuoio.",
		"sente tintinnare le fibbie mentre l'addestratore toglie l'imbracatura al pipistrello e la appende, cinghia dopo cinghia, a un chiodo piantato in un vecchio pilastro.",
	},
	["tir.journey.w25.handler.020"] = {
		"Ha un nome? No? Forse è più saggio così.",
		"Morde? Ah. Meglio saperlo prima che dopo.",
		"Vi darei una mancia, ma credo preferireste che la dessi al pipistrello.",
	},
	["tir.journey.w25.handler.021"] = {
		"Tutto ciò di cui l'addestratore si prende cura qui è vivo e caldo, e lui non è né l'una cosa né l'altra. Non sembra trovarlo strano. Io un po' sì.",
		"Un morto che accudisce bestie vive tra le rovine di una capitale caduta. Detto così suona cupo. A guardarlo grattare il mento a un pipistrello, no.",
		"Con i pipistrelli è più delicato di chiunque abbia mai visto con un cavallo. Forse, quando hai perso quello che ha perso lui, ti tieni stretto quel che resta da curare.",
	},
	["tir.journey.w25.handler.022"] = {
		"L'addestratore non mi ha chiesto com'è andato il volo. L'ha chiesto al pipistrello, con le mani, e il pipistrello gliel'ha detto.",
		"Neanche una parola per me dall'addestratore, solo un'occhiata per vedere che non mi manchi niente, e poi tutta l'attenzione per la bestia. Giusto così.",
	},
	["tir.journey.w25.handler.023"] = {
		"scende dalla nebbia con il pipistrello che chiama per tutta la discesa, un suono acuto e sottile a cui l'addestratore risponde con un fischio da qualche punto tra le pietre.",
		"sbuca dalla nebbia su pietre che compaiono solo all'ultimo, il pipistrello che le trova a orecchio mentre gli occhi di chi lo cavalca non trovano niente.",
	},
	["tir.journey.w25.handler.024"] = {
		"sente l'addestratore salutare prima il pipistrello, con un canto basso che fa tremare le orecchie della bestia, e solo dopo arriva un cenno anche per chi è sceso.",
		"vede alzarsi la mano dell'addestratore, che però va dritta al muso del pipistrello e lo raccoglie come si raccoglie una lanterna.",
	},
	["tir.journey.w25.homestone.001"] = {
		"Da lassù la capitale ha ancora la sua forma: la cerchia delle mura, la porta, la salita verso la rocca. Diventa macerie solo quando atterri.",
		"Finché resti in alto, le mura della vecchia capitale tengono il disegno. Scendi, e si sbriciolano in mille pietre, ognuna per conto suo.",
		"In alto la capitale è una pianta disegnata sul terreno. In basso è un caos di pietre, e il pipistrello mi ha appena posato nel bel mezzo del caos.",
	},
	["tir.journey.w25.homestone.002"] = {
		"Un tempo la gente veniva in questo cortile col vestito buono, per vedere un re. Adesso arriva in pipistrello, con l'odore del pipistrello addosso, e ad aspettarla c'è solo l'addestratore.",
		"Sotto questi stivali c'è il selciato dove la folla si accalcava per i cortei reali. Adesso gli tocca la polvere dei viaggi e un pipistrello pieno di opinioni.",
		"Un tempo da queste mura pendevano stendardi per gli ospiti del re. Adesso ci pendono i pipistrelli, e accolgono chi arriva più o meno con lo stesso calore.",
	},
	["tir.journey.w25.homestone.003"] = {
		"atterra accanto a un piedistallo vuoto, dove sono rimasti soltanto due piedi di pietra consumati, e scendendo ci gira attorno con cura.",
		"si posa vicino a un basamento spoglio e, smontando, nota i due stivali scolpiti ancora in piedi lassù; il resto della figura è finito chissà dove.",
	},
	["tir.journey.w25.homestone.004"] = {
		"Ogni volta che atterro qui provo a indovinare quale di questi cumuli fosse una torre. Non lo so mai con certezza, e nessuno dei vivi saprebbe dirmelo.",
		"Quel mucchio di macerie contro il muro poteva essere una scala, un corpo di guardia, una stalla. Le rovine custodiscono i loro segreti dimenticandoli.",
	},
	["tir.journey.w25.homestone.005"] = {
		"Giù tra le mura spezzate. I vivi vedono una rovina; io vedo il tetto della nostra città, crepato ma ancora di guardia.",
		"Le nostre rovine, il nostro addestratore, il nostro grigio. Non è bello, ma qui nessuno mi chiede di nascondere quello che sono.",
	},
	["tir.journey.w25.homestone.006"] = {
		"atterra dentro le vecchie mura, dove i cardini di ferro di una porta pendono ancora dalla pietra, arrugginiti e chiusi sul nulla.",
		"si cala accanto a un portale senza battenti, due grossi cardini incrostati di ruggine, e ci passa attraverso per abitudine più che per bisogno.",
	},
	["tir.journey.w25.homestone.007"] = {
		"Qui è finito un regno, e il cortile non sembra diverso per questo. Le pietre non portano il lutto: restano dove sono cadute.",
		"È strano atterrare nel mezzo di una grande fine e trovarla così ordinaria: erbacce, lastricato spaccato, un addestratore che ha visto mille arrivi.",
		"Tutto il dolore che questo posto ha visto, e il cortile si limita a reggere il peso del pipistrello senza dire niente. Immagino che la pietra serva a questo.",
	},
	["tir.journey.w25.homestone.008"] = {
		"Per fortuna non ho un pranzo da perdere. I vantaggi di essere morti.",
		"Quella picchiata avrebbe fermato un cuore vivo. Che fortuna la mia.",
	},
	["tir.journey.w25.homestone.009"] = {
		"Re Terenas avrà guardato questo cortile mille volte. Dubito che si sia mai immaginato un pipistrello che ci atterra.",
		"Un tempo questo era il cuore di un regno. Adesso è il posto dove scendono i pipistrelli. La storia ha un senso dell'umorismo piuttosto rozzo.",
		"Un re teneva corte a pochi passi da dove sono ora i miei stivali. La corte non c'è più; gli appuntamenti li rispettano i pipistrelli.",
	},
	["tir.journey.w25.homestone.010"] = {
		"si allontana dal pipistrello attraverso una piazza dove il lastricato porta ancora i solchi delle carrozze reali, profondi e ormai diretti da nessuna parte.",
		"attraversa il cortile a piedi, oltre vecchi solchi di ruote scavati nella pietra da carri che venivano qui quando c'era una corte da raggiungere.",
	},
	["tir.journey.w25.homestone.011"] = {
		"La vecchia capitale di Lordaeron: ingresso grandioso, niente porte, niente tetto, nessun padrone di casa. Però il cortile è gratis.",
		"La sala d'arrivo più bella dei Regni Orientali, se non badi alle macerie, alle erbacce e al fatto che è morta da anni.",
		"Arrivi da questa parte: oltre le macerie, intorno alla buca, attenzione al pipistrello. La vecchia capitale non ha un portinaio.",
	},
	["tir.journey.w25.homestone.012"] = {
		"atterra al riparo di un arco spezzato la cui chiave di volta è scivolata di un palmo e resta lì sospesa, paziente, sopra la testa di chiunque passi.",
		"scende sotto un arco crepato, la chiave di volta fuori asse, e non si trattiene lì sotto.",
	},
	["tir.journey.w25.homestone.013"] = {
		"Mi dimentico sempre quanto è grande questo posto finché non ci sto in mezzo.",
		"Dalla sella sembra tutto più piccolo. Soprattutto le macerie.",
		"Questo cortile potrebbe contenere un esercito. Adesso contiene me e un pipistrello.",
	},
	["tir.journey.w25.homestone.014"] = {
		"Arthas è entrato da queste porte tra le acclamazioni, come un eroe. Io ho scavalcato le mura in groppa a un pipistrello. Preferisco il mio ingresso.",
		"Il principe tornò qui tra la folla in festa, e la folla scoprì che cosa era diventato. Posando i piedi su queste pietre, mi sembra quasi di sentire gli applausi che si spengono.",
	},
	["tir.journey.w25.homestone.015"] = {
		"Per i vivi è una rovina con un posatoio per pipistrelli. Per me è la soglia di casa, e so quali pietre traballano.",
		"Gli altri popoli atterrano qui e si guardano attorno cercando la strada. Io atterro e i piedi sanno già dove andare.",
	},
	["tir.journey.w25.homestone.016"] = {
		"atterra su pietre ancora annerite qua e là dagli incendi che arsero quando cadde la capitale, la fuliggine penetrata a fondo nella grana.",
		"mette piede su un lastricato bruciato ai bordi, una vecchia scottatura che la foschia non è mai riuscita a lavare via.",
	},
	["tir.journey.w25.homestone.017"] = {
		"Dopo un volo lungo le rovine sembrano diverse: non cupe, solo pazienti. Dopo ore in aria, qualunque cosa resti ferma sembra un regalo.",
		"Mi è passato sotto così tanto grigio, venendo qui, che il grigio del cortile sembra quasi amichevole.",
	},
	["tir.journey.w25.homestone.018"] = {
		"atterra tra le rovine e si allontana senza voltarsi, a suo agio tra le pietre morte come solo i morti sanno esserlo.",
		"scende e si muove tra le macerie con la calma di chi non ha più bisogno del permesso dei vivi per stare qui.",
	},
	["tir.journey.w25.homestone.019"] = {
		"I vivi scendono dal volo con le gambe rigide. Io con le cuciture rigide. Almeno le mie non si lamentano ad alta voce.",
		"Nella discesa mi si è allentata una cucitura. La sistemerò più tardi: l'ago dell'addestratore è per il cuoio, non per me.",
	},
	["tir.journey.w25.homestone.020"] = {
		"Occhio al tuo pipistrello, addestratore. Scendendo ha provato a rosicchiarmi un orecchio, e quell'orecchio mi serve. Sta su a fatica, ma mi serve.",
		"Pietre di casa. Qui anche la polvere mi riconosce.",
	},
	["tir.journey.w25.homestone.021"] = {
		"Sono io, o questo cortile è ogni volta più vuoto?",
		"Silenzio, quassù. Troppo per una capitale, ma giusto per un atterraggio.",
		"Ogni volta che atterro, questo posto sembra aver perso un'altra pietra.",
	},
	["tir.journey.w25.homestone.022"] = {
		"Guarda qui. Hanno costruito una capitale per l'eternità, e non è sopravvissuta al suo re.",
		"Doveva essere una gran città. Basta la porta per capirlo.",
	},
	["tir.journey.w25.homestone.023"] = {
		"Lordaeron è caduta in un colpo solo, dicono, ma le sue pietre se la prendono comoda. A ogni atterraggio, una scheggia in più, un blocco più smosso.",
		"Il regno è finito in una stagione. Le rovine hanno intenzione di metterci secoli.",
	},
	["tir.journey.w25.homestone.024"] = {
		"Nessuno spazza questo cortile dalla caduta, eppure a modo suo è in ordine: tutto ciò che era pesante giace già dove doveva cadere.",
		"Le macerie qui si sono assestate per sempre. Nemmeno un pipistrello che ci atterra in mezzo riesce a spostare un solo blocco.",
	},
	["tir.journey.w25.homestone.025"] = {
		"tocca terra e, per qualche antica cortesia, china il capo verso la sala vuota prima di voltarsi.",
		"si mette davanti alla vecchia rocca dopo l'atterraggio e attende un istante, come in attesa di un annuncio, poi ride piano di sé.",
	},
	["tir.journey.w25.leatherwing.001"] = {
		"sente le ali del pipistrello aprirsi di scatto ai due lati, con lo schiocco di una vela bagnata che si gonfia, e il cortile crepato sprofonda di sotto.",
		"subisce uno strattone verso l'alto mentre il pipistrello spiega le ali, ciascuna più larga di un banco del mercato, e artiglia l'aria finché non lo regge.",
		"si tiene stretto alla sella mentre le grandi ali si aprono con uno schiocco di cuoio, e il pipistrello si stacca dalle pietre con una spinta sgraziata.",
	},
	["tir.journey.w25.leatherwing.002"] = {
		"I primi tre colpi d'ala sono sempre i peggiori. Il pipistrello sbatte come se si fosse appena ricordato di saper volare e non ci credesse fino in fondo.",
		"Si sale a strattoni. Un pipistrello non prende quota: se la contratta con l'aria, colpo d'ala dopo colpo d'ala, testardo.",
		"Altro che planata elegante. Il pipistrello sbanda, perde un palmo, poi sbatte le ali come se il terreno l'avesse offeso.",
	},
	["tir.journey.w25.leatherwing.003"] = {
		"Piano. Sbatti come si deve, non come se scuotessi un tappeto.",
		"Su, su, grosso ombrello di cuoio.",
		"Calma, calma. Gli scossoni non erano compresi nel prezzo.",
	},
	["tir.journey.w25.leatherwing.004"] = {
		"si alza con la luce grigia che filtra dalle ali tese del pipistrello, ogni vena del cuoio sottile disegnata in scuro controluce.",
		"sale sotto ali così sottili che il cielo pallido vi traspare, una rete di vene scure aperta ai due lati come le crepe in un vetro vecchio.",
	},
	["tir.journey.w25.leatherwing.005"] = {
		"Continuo a pensarci: e se decidesse di riposarsi come fanno i pipistrelli, a testa in giù? Vorrei saperlo prima che ci provi.",
		"Nessuno mi ha mai spiegato cosa impedisca a un pipistrello di capovolgersi in volo per appendersi al nulla. La fiducia nell'addestratore, immagino.",
		"I pipistrelli dormono appesi per i piedi. Io ne sto cavalcando uno. Cerco di non pensare a cosa succede se gli viene sonno.",
	},
	["tir.journey.w25.leatherwing.006"] = {
		"Quello strillo era per me? Delizioso. Ho strillato anch'io, dentro.",
		"Se strilli così ogni volta che ci stacchiamo da terra, comincio a farlo anch'io.",
		"Sì, sì, ti ho sentito. Ti ha sentito tutta Tirisfal.",
	},
	["tir.journey.w25.leatherwing.007"] = {
		"si leva in alto sullo strillo sottile e acuto che il pipistrello lancia lasciando le pietre, alto abbastanza da far allegare i denti.",
		"sale al grido della bestia, un suono così aguzzo e così alto che pare nascere dentro il suo stesso cranio.",
	},
	["tir.journey.w25.leatherwing.008"] = {
		"L'odore sale con noi: muschio, pelo umido, qualcosa di acido che non nomino. Quassù il vento dovrebbe portarselo via. Non lo fa.",
		"Ogni colpo d'ala mi spinge addosso un'altra folata di pipistrello. Stantio, tiepido, inconfondibile.",
		"Speravo che l'aria fosse pulita, una volta staccati da terra. Il pipistrello si è portato dietro la sua.",
	},
	["tir.journey.w25.leatherwing.009"] = {
		"si solleva su un'apertura d'ali più larga dello spazio tra i pilastri crollati, mentre il cortile spezzato scivola via da sotto la sua ombra.",
		"sale sotto ali più ampie di due carri messi in fila, e ogni colpo verso il basso schiaccia le erbacce tra le lastre crepate.",
	},
	["tir.journey.w25.leatherwing.010"] = {
		"Sotto la sella il pipistrello è caldo, e il suo corpo lavora come un mantice a ogni colpo d'ala. Penso quel che penso, ma è vivo, e parecchio.",
		"Sento le costole della bestia muoversi contro le ginocchia, rapide e dure. Una macchina viva, pelosa e testarda, che ha deciso di portarmi.",
		"Attraverso il cuoio sento i muscoli delle spalle che si contraggono e si sciolgono, si contraggono e si sciolgono. Quassù è l'unico ritmo di cui mi fidi.",
	},
	["tir.journey.w25.leatherwing.011"] = {
		"segue le grandi orecchie del pipistrello che si girano in avanti, poi all'indietro, poi in avanti, come se ascoltasse tutta Tirisfal insieme.",
		"vola dietro alte orecchie nervate che si voltano di qua e di là mentre il pipistrello sale, a raccogliere suoni che nessun cavaliere sentirà mai.",
		"sale dietro due orecchie grandi come badili, che fremono per qualcosa di lontano e non dicono che cosa.",
	},
	["tir.journey.w25.leatherwing.012"] = {
		"Mentre vola fa dei piccoli schiocchi, uno dopo l'altro. L'addestratore dice che è così che vede. Preferirei che usasse gli occhi, a dirla tutta.",
		"Tic, tic, tic, da qualche punto della gola. A quanto pare si orienta con gli echi. Scelgo di crederci.",
	},
	["tir.journey.w25.leatherwing.013"] = {
		"Ali aperte, orecchie dritte, puzza addosso. Si parte.",
		"Che bella cosa, farsi portare via da un pipistrello gigante. Di proposito.",
		"Ricordatemi perché l'ho scelto. Ah, sì. Si fa prima che a piedi.",
	},
	["tir.journey.w25.leatherwing.014"] = {
		"vola con una mano affondata nel pelo ruvido del collo del pipistrello, corto e ispido, caldo e appena untuoso al tatto.",
		"sente il pelo della bestia incresparsi sotto il palmo mentre le ali lavorano, un feltro scuro che evidentemente non ha mai amato le spazzole.",
		"si sistema nell'incavo tra le spalle del pipistrello, dove il pelo è più folto e sa più di nido.",
	},
	["tir.journey.w25.leatherwing.015"] = {
		"Il suono è la cosa a cui non mi abituo: non un fruscio, uno schiaffo. Cuoio contro l'aria, una volta e poi un'altra, come panni bagnati sbattuti sul filo.",
		"Le cose con le piume volano sussurrando. Questa applaude. Ogni colpo d'ala, un battimano sordo e pesante proprio sotto le ginocchia.",
	},
	["tir.journey.w25.leatherwing.016"] = {
		"Il pipistrello non trasalisce alle mie mani fredde come farebbe un cavallo. I morti e le loro bestie si capiscono, o almeno non si lamentano.",
		"Un cavallo vivo si imbizzarrirebbe, con me in sella. Questo pipistrello mai. Forse, per una creatura del buio, chi cavalca freddo cavalca soltanto tranquillo.",
		"Ho le dita fredde come le pietre che lasciamo, e al pipistrello non importa niente. Una delle poche creature al mondo a cui non importa.",
	},
	["tir.journey.w25.leatherwing.017"] = {
		"si alza nel crepuscolo su un pipistrello che sembra svegliarsi del tutto solo adesso, i colpi d'ala più forti e sicuri mentre la luce scivola via da Tirisfal.",
		"sale nella luce che cala, e il pipistrello, bestia del crepuscolo, vola come se non avesse aspettato altro che questo momento.",
	},
	["tir.journey.w25.leatherwing.018"] = {
		"La pioggia si raccoglie in gocce sulle ali del pipistrello e cola dai bordi a fili. A lui non pare importare. A me importa per tutti e due.",
		"Sotto la pioggia il cuoio delle ali diventa scuro e lucido, e ogni colpo mi lancia uno schizzo sulle ginocchia. Che meraviglia.",
	},
	["tir.journey.w25.leatherwing.019"] = {
		"Dalla sella vedo il suo muso di profilo: il naso raggrinzito, i dentini, l'occhio come una perlina bagnata. Non è un muso fatto per ispirare fiducia.",
		"Qualcuno dovrebbe dire al pipistrello che il muso è la cosa meno rassicurante che ha. Ma lui non l'ha mai chiesto.",
		"Quel grugno grinzoso, quei denti ad ago. Con una faccia così anch'io volerei lontano dalla gente.",
	},
	["tir.journey.w25.leatherwing.020"] = {
		"Tra un colpo d'ala e l'altro c'è un avvallamento, una piccola caduta, e poi le ali ci riprendono. Su, giù, su. Sto imparando a lasciarmi andare.",
		"Un pipistrello vola a gradini: un colpo, un calo, un colpo. Le mie ginocchia l'hanno capito prima di me.",
		"Ogni colpo mi solleva, e ogni pausa tra un colpo e l'altro mi fa scendere di un palmo. Dopo un po' sembra quasi di essere cullati.",
	},
	["tir.journey.w25.leatherwing.021"] = {
		"Sai, per una cosa che puzza di cantina, voli proprio bene.",
		"Niente male, pipistrello. Niente male davvero. Continua così.",
		"Più in alto, per favore. Il panorama migliora quanto meno ti sento l'odore.",
	},
	["tir.journey.w25.leatherwing.022"] = {
		"Nella nebbia il pipistrello vola solo a schiocchi. Non vedo le sue orecchie, figurarsi il terreno. Spero che ascolti con attenzione.",
		"Nebbia tutt'intorno, e il pipistrello va avanti lo stesso, squittendo nel bianco. Uno di noi due sa dove siamo, e non sono io.",
	},
	["tir.journey.w25.leatherwing.023"] = {
		"si alza in un turbine di sabbia e foglie morte sollevato dai primi colpi d'ala, e sbatte le palpebre mentre il cortile resta indietro.",
		"si stacca dalle pietre in una folata fatta dal pipistrello: polvere, scaglie di muschio e uno scarabeo sbigottito volano via.",
		"esce dal polverone che le ali hanno sollevato dalle vecchie lastre, mentre il pipistrello starnutisce una volta, forte.",
	},
	["tir.journey.w25.leatherwing.024"] = {
		"I pipistrelli non atterrano. Smettono di volare vicino al suolo e lasciano che le pietre si arrangino.",
		"Un atterraggio, sì, come lo è un sacco lasciato cadere. Comunque eccomi qui, e il pipistrello ha l'aria soddisfatta.",
		"Certe bestie arrivano planando. Questa ha sbattuto, è caduta, ha sbattuto ancora, e ha preso terra con un'angolazione su cui sto ancora riflettendo.",
	},
	["tir.journey.w25.leatherwing.025"] = {
		"Grazie per non avermi fatto cadere. So che ci hai pensato.",
		"Bravo pipistrello. Quasi sempre. Di quell'ultima picchiata parliamo in privato.",
		"Ecco. Puoi smettere di strillare, siamo a terra.",
	},
	["tir.journey.w25.leatherwing.026"] = {
		"scivola giù mentre il pipistrello ripiega le ali a sezioni, come un mercante che chiude la bancarella, finché non resta che un mucchio di cuoio scuro sulle pietre.",
		"si allontana di un passo mentre le grandi ali si chiudono accartocciandosi, giuntura dopo giuntura, e il pipistrello si riduce a metà della sua mole in volo.",
		"assiste alle ali che si chiudono come un ventaglio, in pieghe stropicciate, le ultime ossa delle dita che si accostano contro i fianchi del pipistrello.",
	},
	["tir.journey.w25.leatherwing.027"] = {
		"Mi porterò dietro il pipistrello per un po': sui guanti, nel mantello, nelle cuciture di tutto. Non c'è modo di scrollarselo di dosso in fretta.",
		"Le maniche sanno di muschio e di nido. Ne annuso una, me ne pento, e decido di smettere di annusare le cose.",
		"Lassù il vento si teneva l'odore alle mie spalle. Quaggiù mi raggiunge tutto in un colpo.",
	},
	["tir.journey.w25.leatherwing.028"] = {
		"Ho ancora le orecchie che fischiano per lo strillo che ha lanciato atterrando. Un suono come un ago tirato attraverso l'aria.",
		"Il pipistrello ha strillato una volta durante la discesa, e giurerei che persino le pietre si sono contratte. Le mie orecchie di sicuro.",
		"Mi è rimasto in testa un sibilo sottile, dove il grido del pipistrello è passato. Svanisce piano, come un bicchiere colpito.",
	},
	["tir.journey.w25.leatherwing.029"] = {
		"Le gambe credono di stringere ancora un pipistrello. Fra qualche passo cambieranno idea.",
		"Ginocchia arcuate come le doghe di una botte. Diamogli un momento; si raddrizzeranno quando ne avranno voglia.",
		"Camminare è strano. Le cosce vorrebbero ancora stringere qualcosa, e la terra non offre niente da stringere.",
	},
	["tir.journey.w25.leatherwing.030"] = {
		"scende accanto ai fianchi in tumulto del pipistrello e sente il calore che sale dalla bestia, il pelo umido dove passava il sottopancia.",
		"smonta e resta accanto mentre i fianchi del pipistrello si alzano e si abbassano forte, la fatica del volo che ancora lo attraversa.",
		"lascia la sella al brivido del pipistrello, un'onda che gli corre dalle orecchie fino alle ali ripiegate mentre si assesta.",
	},
	["tir.journey.w25.leatherwing.031"] = {
		"I vivi scendono da un pipistrello tremando e verdi in faccia. Io smonto esattamente come ho montato. La morte ha qualche piccola grazia.",
		"Niente cuore che martella, niente nausea dopo la picchiata. Qualunque cosa abbia perso, ho perso anche queste, e su un pipistrello non è una gran perdita.",
		"Gli altri scendono da queste bestie barcollando. Io smonto e basta, con le giunture rigide come sempre, e il pipistrello non si gira neanche.",
	},
	["tir.journey.w25.leatherwing.032"] = {
		"La prossima volta, un po' meno picchiate. Le mie orecchie ringrazierebbero.",
		"Non sapevo che i pipistrelli volassero di traverso. Adesso lo so.",
	},
	["tir.journey.w25.leatherwing.033"] = {
		"Devo un grazie a quel pipistrello, e non ho idea di come dirlo in un modo che a un pipistrello importi.",
		"Gli ho dato una pacca, come si fa con un cavallo. Mi ha guardato come se avessi fatto una cosa molto strana. Forse è così.",
		"È brutto, puzza, strilla, e mi ha portato attraverso il cielo senza lamentarsi. Ho avuto compagni peggiori.",
	},
	["tir.journey.w25.leatherwing.034"] = {
		"scende a fatica dopo il lungo volo, e il pipistrello, rigido pure lui, allunga un'ala sulle pietre e la lascia lì per un po'.",
		"scivola giù dalla sella alla fine di un lungo volo e resta lì a massaggiarsi le cosce, mentre il pipistrello si scrolla dalle orecchie alle zampe.",
	},
	["tir.journey.w25.leatherwing.035"] = {
		"Un lungo volo in pipistrello è un lungo tempo passato ad ascoltare il cuoio che schiaffeggia l'aria. Il silenzio adesso è quasi assordante.",
		"Non finiva più. Le dita hanno preso la forma delle redini, e devo riaprirle una per una.",
	},
	["tir.journey.w25.leatherwing.036"] = {
		"La terra sembra stranamente piatta dopo un pipistrello. Niente cali, niente slanci, niente scossoni. Continuo ad aspettare il prossimo colpo d'ala.",
		"Il corpo sale e scende ancora con ali che si sono fermate. Sto immobile e aspetto che si calmi.",
	},
	["tir.journey.w25.leatherwing.037"] = {
		"scende sotto la pioggia accanto a un pipistrello che si scrolla come un cane appena tocca terra, e gli schizza addosso acqua dalla testa ai piedi.",
		"smonta da un pipistrello fradicio di pioggia, il pelo appiattito a ciuffi, e l'odore, da bagnato, è qualcosa di nuovo e terribile.",
	},
	["tir.journey.w25.leatherwing.038"] = {
		"Al pipistrello piace di più arrivare così, al buio, con le orecchie spalancate e gli schiocchi rapidi. Tra noi due, è lui quello fatto per la notte.",
		"Al buio il pipistrello è sceso più pulito di quanto l'abbia mai visto fare. Questo è il suo momento, non il mio.",
	},
	["tir.journey.w25.leatherwing.039"] = {
		"si allontana mentre il pipistrello spalanca le fauci in uno sbadiglio enorme, tutto gengive rosa e punte bianche, poi le chiude con uno schiocco e assume un'aria annoiata.",
		"si volta verso uno sbadiglio largo abbastanza da ingoiare un cappello, prima che il pipistrello appoggi il mento sulle pietre e chiuda gli occhi.",
	},
	["tir.journey.w25.leatherwing.040"] = {
		"riceve un'ultima annusata dal pipistrello, il naso grinzoso premuto un attimo contro la spalla, umido e freddo, sparito prima di poter reagire.",
		"si prende una spinta del muso del pipistrello allontanandosi, un colpetto ottuso che potrebbe essere un saluto o una richiesta di cibo.",
	},
	["tir.journey.w25.leatherwing.041"] = {
		"Gli occhi mi bruciano ancora per la sabbia che le ali hanno alzato scendendo. Bel benvenuto.",
		"Mi scuoterò polvere dal colletto per un bel po'. Atterrando, il pipistrello ha sollevato mezzo cortile.",
	},
	["tir.journey.w25.leatherwing.042"] = {
		"Se qualcuno chiede, volevo scendere così in fretta.",
		"Giù. Volentieri. Con affetto, ma volentieri.",
		"Io e quella bestia abbiamo un accordo. Lei vola, io mi tengo, e nessuno dei due parla dell'odore.",
	},
	["tir.journey.w25.leatherwing.043"] = {
		"Grazie del passaggio. Prima o poi me lo laverò di dosso.",
		"A terra, all'asciutto, con le orecchie che fischiano appena. Mi va bene così.",
	},
	["tir.journey.w25.leatherwing.044"] = {
		"Buffo: in aria odiavo ogni scossone, e adesso che sono a terra quasi mi manca il rumore di quelle ali.",
		"Già il pipistrello sembra più piccolo, tutto ripiegato sulle pietre. Difficile credere che quel mucchio di cuoio mi portasse per aria un attimo fa.",
	},
	["tir.journey.w25.ruinward.001"] = {
		"passa sopra il guscio senza tetto del vecchio palazzo, la grande sala ridotta a quattro mura e un pavimento di foglie ammucchiate.",
		"sale sopra il palazzo sventrato dei re, abbastanza vicino da contare le finestre vuote su un fianco.",
		"supera la linea spezzata del tetto, dove le travi sporgono ancora sul vuoto come le costole di un relitto.",
	},
	["tir.journey.w25.ruinward.002"] = {
		"Da quassù il cortile ha un disegno: anelli di lastre, una rosa di pietre più scure al centro. Qualcuno l'aveva scelto, un tempo.",
		"Solo dall'alto si vede che il selciato era posato a cerchi. Chi ha progettato il cortile voleva che lo si ammirasse dalle torri.",
	},
	["tir.journey.w25.ruinward.003"] = {
		"si leva sopra un corpo di guardia senza portone, coi cardini di ferro ancora piantati nella pietra ad aspettare battenti bruciati quando cadde la città.",
		"scavalca il vecchio arco della porta, da cui i cardini sporgono ancora senza reggere più niente.",
	},
	["tir.journey.w25.ruinward.004"] = {
		"Laggiù c'è una scala che sale per tre rampe e poi si ferma nel vuoto. Vista dal pipistrello sembra quasi fiera di sé.",
		"Da qui vedo una scala che sale, sale, e poi finisce di colpo. Il pipistrello fa quello che a lei non è riuscito.",
	},
	["tir.journey.w25.ruinward.005"] = {
		"sorvola le mura esterne, dove una sentinella della Deathguard sul cammino di ronda alza lo sguardo luminoso verso il pipistrello e poi torna alla strada.",
		"passa la cinta sopra un Deathguard di guardia, che alza gli occhi, decide che il pipistrello non è affar suo e si volta.",
	},
	["tir.journey.w25.ruinward.006"] = {
		"Le strade della città bassa ci sono ancora, se sai guardare: file di macerie, una soglia, la pietra di un focolare senza niente intorno.",
		"Dall'alto il vecchio borgo è solo contorni. Un quadrato di pietre dove c'era una casa. Dentro, un quadrato più piccolo: il focolare.",
	},
	["tir.journey.w25.ruinward.007"] = {
		"Un tempo laggiù ci vivevano dei re. Adesso ci vanno e vengono i pipistrelli.",
		"Una corte intera, e l'unico corteo che parte da qui ha le ali di cuoio.",
		"Quello era un palazzo. Adesso è un trespolo.",
	},
	["tir.journey.w25.ruinward.008"] = {
		"sale accanto a un campanile senza campana, la cella vuota aperta ai quattro lati al vento della salita.",
		"si arrampica nell'aria accanto a una cella campanaria svuotata, con la trave della campana ancora nera di fuliggine.",
	},
	["tir.journey.w25.ruinward.009"] = {
		"Da vicino le rovine sono macerie, ortiche e un certo odore. Da qui sembrano quasi la pianta di una città. La distanza è generosa coi muratori.",
		"A piedi sono un groviglio di pietre spezzate. Dieci colpi d'ala più su, sembrano il disegno accurato di una città.",
	},
	["tir.journey.w25.ruinward.010"] = {
		"guarda giù oltre la spalla del pipistrello: una porta ancora sbarrata da una trave caduta e carbonizzata, come se qualcuno avesse voluto chiudere fuori l'incendio.",
		"intravede, mentre il pipistrello vira, una trave annerita stesa di traverso su un uscio, e dietro la porta ormai ridotta in cenere.",
	},
	["tir.journey.w25.ruinward.011"] = {
		"Ogni colpo d'ala si porta via un pezzo di rovine: un muro, poi una torre, poi tutta la corona spezzata del colle, ripiegata nella foschia.",
		"Le rovine non spariscono: si rimpiccioliscono educatamente, muro dopo muro, finché il colle non le porta come un cappello sbriciolato.",
	},
	["tir.journey.w25.ruinward.012"] = {
		"sorvola una fontana asciutta nella vecchia piazza, la vasca piena di foglie e la bocca scolpita ancora spalancata.",
		"oltrepassa una fontana spezzata, i cui pesci di pietra boccheggiano verso una vasca che da anni contiene solo foglie morte.",
	},
	["tir.journey.w25.ruinward.013"] = {
		"Da quella porta laggiù saranno uscite colonne di stendardi, trombe e tutto il resto. Io ci passo sopra, su un pipistrello, con uno zaino che tintinna.",
		"I cortei dei re partivano da quella porta, immagino. Il mio è un pipistrello e una sacca di cianfrusaglie.",
	},
	["tir.journey.w25.ruinward.014"] = {
		"osserva l'edera sulle mura esterne passare da foglie a macchia scura a niente, mentre il pipistrello guadagna quota.",
		"vede le rovine perdere i dettagli man mano che il pipistrello sale: prima spariscono le crepe, poi l'edera, poi le finestre.",
	},
	["tir.journey.w25.ruinward.015"] = {
		"In quella piazza qualcuno teneva un mercato. Qualcuno ci gridava i prezzi da una parte all'altra. Al pipistrello non importa, e a quest'altezza nemmeno alla piazza.",
		"Laggiù nella piazza c'erano bancarelle, un tempo: dall'aria si vedono ancora i solchi dei carri. Il resto del chiasso se n'è andato con la gente.",
	},
	["tir.journey.w25.ruinward.016"] = {
		"vede tre torri in rovina mettersi in fila una dietro l'altra, come un'unica torre tagliata a fette.",
		"allinea, mentre il pipistrello vira, tre torri spezzate una dietro l'altra, finché non formano una sola torre tagliata ad altezze diverse.",
	},
	["tir.journey.w25.ruinward.017"] = {
		"Casa si allontana sotto le ali. Rovine sopra, la città sotto: non è un granché da vedere, ma non mi ha mai chiesto di essere {g:vivo|viva}.",
		"Le rovine si rimpiccioliscono alle spalle. Strano chiamare casa un palazzo spezzato con i morti che ci tengono bottega sotto. A me va bene così.",
	},
	["tir.journey.w25.ruinward.018"] = {
		"passa sopra quelli che erano i giardini del palazzo, le siepi potate cresciute in muri informi di rovi.",
		"vola sui giardini in rovina dei re, dove i vialetti si indovinano ancora sotto le erbacce come vecchie cicatrici.",
	},
	["tir.journey.w25.ruinward.019"] = {
		"Addio, rovine. Cercate di non crollare oltre mentre non ci sono.",
		"Non sbriciolatevi senza di me.",
		"Restate dove siete, vecchie pietre. Vi riesce bene.",
	},
	["tir.journey.w25.ruinward.020"] = {
		"Negli spiragli tra le pietre si vede un tenue bagliore verde che sale dal basso. Dall'aria sembra che il colle stia pensando.",
		"Dai pozzi tra le rovine filtra un filo di luce verde. Visto così dall'alto, il colle pare avere qualcosa che brucia dentro, in silenzio.",
	},
	["tir.journey.w25.ruinward.021"] = {
		"Chissà cosa vedevano i cortigiani da queste torri. Probabilmente gli stessi campi, più verdi, con qualcuno dentro.",
		"I re saranno saliti lassù a guardare tutto questo. Stesse colline, stesse strade. Tutt'altro colore.",
	},
	["tir.journey.w25.ruinward.022"] = {
		"abbassa lo sguardo su una colonna abbattuta di traverso sulla vecchia via delle processioni, spezzata in tre rocchi ordinati come una pila di monete caduta.",
		"sorvola una colonna caduta sul viale lastricato, divisa in rocchi rimasti in fila come se qualcuno pensasse di rimetterla su.",
	},
	["tir.journey.w25.ruinward.023"] = {
		"Tra le rovine ci sono scale che scendono nel buio, e da quassù si vede quante sono. Più di quante ne conti chi passa.",
		"Dall'alto le rovine sono piene di buchi che vanno giù: trombe di scale, pozzi, cantine sfondate. Il colle è più cavo di quanto dia a vedere.",
	},
	["tir.journey.w25.ruinward.024"] = {
		"Qualcuno ha costruito tutto quello perché durasse per sempre. C'è quasi riuscito.",
		"Quelle mura dovevano sopravvivere a tutti. Più o meno ci sono riuscite.",
		"Tutta quella pietra, e a resistere di più sono i pipistrelli.",
	},
	["tir.journey.w25.ruinward.025"] = {
		"si solleva sulle rovine dove uno stendardo lacero dei Reietti schiocca su un'asta spezzata, l'unica cosa nel cortile più svelta del pipistrello.",
		"passa accanto a uno stendardo sfilacciato dei Reietti inchiodato al muro, la stoffa rigida e macchiata che sbatte una volta al passaggio delle ali.",
	},
	["tir.journey.w25.ruinward.026"] = {
		"Le rovine sembrano più ordinate a ogni colpo d'ala. Datemi un altro minuto e sembreranno appena costruite.",
		"Più in alto spariscono prima le crepe, poi le macerie. Ancora un po' e la vecchia capitale sembra pronta per un'incoronazione.",
	},
	["tir.journey.w25.ruinward.027"] = {
		"sale accanto al moncone di una grande torre la cui metà superiore giace sparsa nel cortile, ogni blocco dove è caduto.",
		"supera una torre spezzata a metà, e sotto vede il resto steso a ventaglio largo sul selciato.",
	},
	["tir.journey.w25.ruinward.028"] = {
		"si leva sulle rovine mentre l'alba accende per prime le cime delle torri spezzate, dal grigio a un oro pallido e stanco.",
		"sale incontro all'alba, la prima luce sulle cime frastagliate delle torri mentre il cortile resta ancora in ombra.",
	},
	["tir.journey.w25.ruinward.029"] = {
		"A volte mi volto e giurerei che le rovine mi guardino andare via. Le rovine non guardano. Queste ci riescono lo stesso.",
		"Mi giro verso le rovine mentre il pipistrello vira, e le finestre vuote ricambiano lo sguardo. È solo luce grigia tra pietre rotte. Quasi sempre.",
	},
	["tir.journey.w25.settling.001"] = {
		"Le ali si chiudono e il silenzio entra così in fretta da sembrare un rumore. Sento la polvere che si posa.",
		"Quando le ali smettono, il silenzio non torna tutto insieme. Torna a pezzi: un sassolino che rotola, un cigolio di finimenti, poi più niente.",
		"Niente più ali. Le orecchie continuano a cercarle lo stesso, come la lingua cerca un dente che non c'è più.",
	},
	["tir.journey.w25.settling.002"] = {
		"scivola giù dalla sella e resta un momento con una mano sui finimenti, aspettando che le ginocchia si convincano che il volo è finito.",
		"libera gli stivali dalle staffe e smonta a fatica, aprendo e chiudendo dita che non ricordano più come si distendono.",
		"si cala dal pipistrello con più cura che grazia, e saggia il lastricato con uno stivale prima di affidargli anche l'altro.",
	},
	["tir.journey.w25.settling.003"] = {
		"Grazie, pipistrello. Davvero. Adesso molla il mantello.",
		"Su, vai pure. Qui qualcuno ti troverà un cavaliere migliore.",
		"Bel volo. Più o meno. La parte centrale, almeno.",
	},
	["tir.journey.w25.settling.004"] = {
		"Ho passato tutta la discesa a progettare uno smonto elegante. Le gambe avevano altri progetti.",
		"Nella mia testa scendevo come l'eroe di una ballata. In realtà è stata più che altro una scivolata.",
	},
	["tir.journey.w25.settling.005"] = {
		"trova l'addestratore dei pipistrelli già lì, prima ancora che gli artigli si siano posati: una mano secca afferra subito le redini.",
		"atterra e l'addestratore è già al margine delle macerie; prende la testa del pipistrello, gli mormora qualcosa a bassa voce, e la bestia si calma.",
		"ha appena lasciato la sella che l'addestratore è già lì, a controllare le fibbie dei finimenti con dita morte e svelte.",
	},
	["tir.journey.w25.settling.006"] = {
		"Quaggiù la luce grigia pesa in un altro modo. Lassù era qualcosa da attraversare; sulle pietre si siede sopra ogni cosa e non si muove.",
		"Dalla sella la foschia sembrava sottile. Adesso che ci sto dentro è il colore di tutto: muri, erbacce, perfino le mie maniche.",
	},
	["tir.journey.w25.settling.007"] = {
		"Attenti alle pietre smosse. Per poco quella non mi costava una caviglia.",
		"Occhio a dove mettete i piedi. Metà di questo cortile sta ancora decidendo se crollare.",
		"Attenzione alla lastra vicino alla porta. Traballa, e fa più rumore di quanto sembri.",
	},
	["tir.journey.w25.settling.008"] = {
		"si scansa giusto in tempo: il pipistrello si scrolla tutto, dalle orecchie agli artigli, e spruzza una polvere grigia fine su mezzo cortile.",
		"ha appena messo piede sul lastricato quando il pipistrello si scuote da capo a coda, e si prende in faccia tutto quello che la bestia teneva nel pelo.",
		"si sta allontanando quando il pipistrello starnutisce, un rumore umido e sorprendente, e l'addestratore non alza nemmeno gli occhi.",
	},
	["tir.journey.w25.settling.009"] = {
		"si toglie dal colletto qualche granello di polvere, scuote il mantello e solo allora si guarda attorno.",
		"passa i primi momenti a terra a spazzolarsi le maniche, come se alle rovine importasse.",
		"si passa una mano tra i capelli, li trova pieni di polvere e di nodi, e rinuncia a sistemarli per ora.",
	},
	["tir.journey.w25.settling.010"] = {
		"Dopo tutto quel fracasso d'ali, i miei passi sembrano quasi maleducati.",
		"Cammino piano e non so perché. Dopo il baccano del volo, le rovine sembrano chiederlo.",
		"Senza le ali, le rovine sono così immobili che sento scricchiolare gli stivali.",
	},
	["tir.journey.w25.settling.011"] = {
		"È tutto tuo. Attento all'ala sinistra: ha il broncio.",
		"Ecco qua, addestratore. Un pipistrello, appena usato.",
		"La tua bestia, tutta intera. Anch'io, più o meno.",
	},
	["tir.journey.w25.settling.012"] = {
		"guarda l'addestratore tastare le ossa dell'ala del pipistrello una giuntura dopo l'altra, prima di riportare la bestia al suo posatoio.",
		"consegna le redini e osserva l'addestratore esaminare il pipistrello come un bottaio esamina una botte riportata indietro: piano, senza una parola.",
	},
	["tir.journey.w25.settling.013"] = {
		"Si vede benissimo dove poggiavo in sella: è l'unico punto di me senza polvere.",
		"I capelli hanno preso la forma del volo. Mi servirà tutta la camminata per convincerli a tornare giù.",
		"Ho polvere nel colletto, polvere nei guanti, e chissà come anche nelle orecchie. Il volo la infila dappertutto.",
	},
	["tir.journey.w25.settling.014"] = {
		"si posa vicino al posatoio, dove gli altri pipistrelli pendono ripiegati in fila e girano le grandi orecchie, uno dopo l'altro, verso chi arriva.",
		"atterra sotto una fila di pipistrelli a riposo che frusciano e si sistemano sui trespoli, poi si calmano, come se avessero contato chi è tornato prima di riaddormentarsi.",
	},
	["tir.journey.w25.settling.015"] = {
		"Da che parte si esce da queste macerie? Da quaggiù ogni arco sembra uguale.",
		"In piedi. Adesso bisogna trovare un passaggio in mezzo a tutta questa muratura.",
	},
	["tir.journey.w25.settling.016"] = {
		"Le ginocchia credono che il volo non sia finito. Concedo loro un momento per accorgersene.",
		"Ogni giuntura che ho ha qualcosa da dire su quella sella, e me lo stanno dicendo tutte adesso.",
		"Ginocchia rigide, mani rigide, e le pietre non hanno alcuna fretta di migliorare le cose.",
	},
	["tir.journey.w25.settling.017"] = {
		"riceve dall'addestratore un cenno secco del capo e nient'altro, che tra queste rovine vale come un'accoglienza calorosa.",
		"ottiene dall'addestratore una sola parola di saluto, raschiata in gola, ed è tutta la cerimonia.",
	},
	["tir.journey.w25.settling.018"] = {
		"atterra sotto lo sguardo vuoto di una sentinella appostata su un muro spezzato, che osserva la discesa e poi torna a fissare il nulla.",
		"smonta in vista di una sentinella solitaria sulle macerie, che segue l'atterraggio senza battere ciglio e torna all'orizzonte grigio.",
	},
	["tir.journey.w25.settling.019"] = {
		"lascia i finimenti un dito dopo l'altro, e le cinghie di cuoio lasciano segni chiari sui palmi.",
		"stacca le mani dal pomo della sella e le scuote, la presa del volo ancora chiusa nelle nocche.",
	},
	["tir.journey.w25.settling.020"] = {
		"Qualcun altro ha sentito il terreno inclinarsi, o ero solo io?",
		"Datemi un attimo. Le gambe sono ancora in sella.",
		"È normale che il suolo sembri allo stesso tempo così lontano e così vicino?",
	},
	["tir.journey.w25.settling.021"] = {
		"Quaggiù l'aria sa di malta umida e di cenere vecchia. Lassù non sapeva di niente, il che era quasi peggio.",
		"La prima cosa che le rovine restituiscono è un odore: malta sbriciolata, muschio, e qualcosa bruciato in un anno dimenticato, ormai quasi dolce.",
		"Muschio e malta gelida. Non è un odore piacevole, ma è onesto, e vuol dire che ho smesso di muovermi.",
	},
	["tir.journey.w25.settling.022"] = {
		"L'addestratore non parla, il pipistrello non parla, i muri men che meno. È un buon posto per rimettere in fila i pensieri.",
		"Qui nessuno chiede com'è andato il volo. A Tirisfal, arrivare è una faccenda privata.",
		"Nessuno grida un benvenuto, nessuno chiede notizie. Le rovine mi lasciano arrivare in pace, e di questo le ringrazio.",
	},
	["tir.journey.w25.settling.023"] = {
		"esce dall'ombra del pipistrello nella luce grigia e piatta delle rovine, dove niente proietta granché ombra.",
		"scende in una luce grigia e uniforme che fa sembrare ogni pietra del cortile della stessa età.",
	},
	["tir.journey.w25.settling.024"] = {
		"L'addestratore sta già parlando al pipistrello, piano e con calma. Scommetterei che qui il pipistrello riceve più gentilezza della maggior parte dei viaggiatori.",
		"Mi hanno fatto scendere di sella con meno cerimonie di quelle con cui il pipistrello viene riportato al trespolo. Giusto così: a volare è stato lui.",
		"L'addestratore ha controllato gli artigli del pipistrello prima ancora di guardare me. Approvo. Il lavoro duro l'ha fatto il pipistrello.",
	},
	["tir.journey.w25.settling.025"] = {
		"si guarda gli stivali, grigi fino alla caviglia per la polvere del grande cortile di Lordaeron, e decide che vale come ricordo.",
		"batte i piedi sul lastricato per risvegliarli, e solleva piccoli sbuffi grigi che si allontanano e si posano sulle rovine da cui sono venuti.",
	},
	["tir.journey.w25.settling.026"] = {
		"guarda il pipistrello ripiegare le ali come uno scrivano piega una lettera, bordo contro bordo, prima di allontanarsi arrancando sulle nocche.",
		"si fa da parte mentre il pipistrello raccoglie le grandi ali contro il corpo, piega dopo piega, e si immobilizza.",
		"vede il pipistrello ripiegare le ali con uno scricchiolio di cuoio secco e lasciarsi cadere a quattro zampe, d'un tratto grande la metà e goffo il doppio.",
	},
	["tir.journey.w25.settling.027"] = {
		"Proprio dove volevo arrivare. Bravo pipistrello.",
		"A terra, e niente di rotto. Mi accontento.",
		"Giù dove volevo. Il merito è del pipistrello; la polvere è mia.",
	},
	["tir.journey.w25.settling.028"] = {
		"A metà discesa avevo deciso che non avrei mai più volato. Sulle pietre ho cambiato idea. È un ciclo che conosco bene.",
		"A ogni atterraggio giuro di farla finita coi pipistrelli. A ogni partenza mi dimentico di averlo giurato.",
		"In discesa: mai più. Sulle pietre: be', forse. Alla porta starò già pensando al prossimo volo.",
	},
	["tir.journey.w25.settling.029"] = {
		"alza gli occhi dal cortile verso il grigio lassù, cercando la linea della discesa, e trova solo foschia.",
		"piega la testa all'indietro, una volta a terra, come se la traiettoria della discesa fosse ancora disegnata nell'aria.",
	},
	["tir.journey.w25.settling.030"] = {
		"Giù sotto la pioggia. Le lastre sono viscide, il pipistrello tiene il muso, e a dirla tutta sto dalla sua parte.",
		"Pioggia sulle rovine, pioggia che scende sui vecchi muri in strisce nere. Il pipistrello si è scrollato e la maggior parte l'ho presa io.",
	},
	["tir.journey.w25.settling.031"] = {
		"Un volo lungo davvero. Le gambe hanno dimenticato di appartenermi e se ne stanno ricordando solo adesso.",
		"Dopo tanta strada in aria, l'immobilità finale sembra quasi sbagliata, come una canzone interrotta a metà strofa.",
	},
	["tir.journey.w25.settling.032"] = {
		"smonta dopo il lungo volo a tappe: una gamba, una pausa, l'altra gamba, e una mano sul fianco del pipistrello finché le pietre non smettono di ondeggiare.",
		"resta un po' nel cortile dopo il lungo viaggio, roteando le spalle finché non si ricordano come si sta dritti.",
	},
	["tir.journey.w25.settling.033"] = {
		"Volo lungo. Se mi cercate, resto qui immobile per un po'.",
		"Non finiva più. Qualcuno tenga fermo il pipistrello: voglio la certezza che non vada da nessuna parte.",
		"Le gambe credono che siamo ancora lassù. Dopo tutto quel volo, non posso dar loro torto.",
	},
	["tir.journey.w25.settling.034"] = {
		"Piano, piano. Ecco. Prima i piedi, come piace all'addestratore.",
		"A terra tra i re. Be', tra i loro mobili.",
	},
	["tir.journey.w25.settling.035"] = {
		"Grazie del passaggio, addestratore. Farò finta che mi sia piaciuto.",
		"Il tuo pipistrello ha trovato l'unica pietra piatta di tutta la rovina. Bestia sveglia.",
	},
	["tir.journey.w25.settling.036"] = {
		"Mi chiedo se l'addestratore ricordi questo cortile da prima. Molti Reietti devono averlo percorso da vivi. Non lo chiedo: appena arrivati sembra una domanda scortese.",
		"L'addestratore si muove tra le rovine senza guardare dove mette i piedi, come si cammina in una casa conosciuta da una vita. Forse per lui è proprio questo.",
	},
	["tir.journey.w25.settling.037"] = {
		"Il pipistrello mi sta già dimenticando. Uno scatto delle orecchie, uno sbadiglio pieno di denti, e sono solo un peso come tanti che ha portato.",
		"Credevo che lassù fosse nato qualcosa, tra me e il pipistrello. Mi ha sbadigliato in faccia e si è girato. Pazienza.",
		"Il pipistrello non si è nemmeno voltato quando l'addestratore l'ha portato via. Mi hanno congedato creature più nobili, ma non spesso.",
	},
	["tir.journey.w25.settling.038"] = {
		"Dopo le ali le orecchie mi fischiano un po', e il fischio ha lo stesso tono della luce grigia. Non so spiegarlo meglio.",
		"Il volo mi ha lasciato un ronzio nelle orecchie. Svanisce come la foschia al limite dello sguardo: mai del tutto.",
	},
	["tir.journey.w25.settling.039"] = {
		"è già a terra prima che la polvere abbia finito di alzarsi, e ne esce verso la porta spezzata con gli occhi socchiusi.",
		"esce dal mulinello di ghiaia sollevato dall'atterraggio e sbatte le palpebre finché il cortile non torna nitido.",
	},
	["tir.journey.w25.settling.040"] = {
		"atterra vicino agli attrezzi dell'addestratore: un rotolo di cinghie di ricambio, un secchio, uno sgabello lisciato dall'uso, tutto il mestiere del posatoio disposto su un gradino spezzato.",
		"smonta accanto a un mucchio di finimenti in attesa di riparazione e lo scavalca con riguardo, come si fa con gli attrezzi degli altri.",
	},
	["tir.journey.w25.settling.041"] = {
		"atterra tra le pietre e trova un ragno che ricostruisce la tela tra due blocchi caduti, per nulla turbato da pipistrelli o da chiunque altro.",
		"smonta accanto a due blocchi caduti e alla ragnatela tesa fra loro, che ha resistito alle ali meglio di quanto le rovine abbiano resistito alla guerra.",
	},
	["tir.journey.w25.upwing.001"] = {
		"sente il pipistrello raccogliersi sulle lastre, un fascio di muscoli sotto la sella, e un attimo dopo il cortile non c'è più.",
		"resta {g:aggrappato|aggrappata} mentre la bestia si acquatta, scatta, e lascia un mulinello di polvere dove posava gli artigli.",
		"viene {g:sbalzato|sbalzata} in alto quando il pipistrello spinge sulle pietre spaccate, e la ghiaia del cortile crepita dietro di lui.",
	},
	["tir.journey.w25.upwing.002"] = {
		"C'è sempre quel primo tuffo oltre il bordo, prima che le ali facciano presa. Lo so. Le mie mani non ci credono mai.",
		"Il pipistrello cade di un passo prima di salire. Io me ne scordo ogni volta, le dita mai.",
		"Prima il tuffo, poi la salita. Il pipistrello ci tiene all'ordine.",
	},
	["tir.journey.w25.upwing.003"] = {
		"Attento all'arco. Attento al... va bene, l'hai visto.",
		"Su, su, su. Bravo. E adesso resta lassù.",
		"Quello era un muro. Lo sai che era un muro, vero?",
	},
	["tir.journey.w25.upwing.004"] = {
		"stringe la sella con tutte e due le mani mentre il cortile si inclina e le lastre scivolano via di lato.",
		"si tiene alle cinghie mentre la prima virata del pipistrello fa ruotare il selciato rotto come un piatto caduto.",
	},
	["tir.journey.w25.upwing.005"] = {
		"La prima cosa che cambia è il suono. Tra i muri ogni colpo d'ala tornava indietro. Qui fuori nessuno risponde.",
		"Laggiù le pietre mi rimandavano ogni sbattere d'ali. Qualche spinta più in alto l'eco si arrende, e resta l'aria e basta.",
	},
	["tir.journey.w25.upwing.006"] = {
		"si lascia dietro uno sbuffo di polvere del cortile, che lo segue per qualche passo e poi ci ripensa.",
		"sale con un pennacchio di polvere alle spalle, che insegue il pipistrello per un tratto, perde interesse e ricade giù.",
	},
	["tir.journey.w25.upwing.007"] = {
		"Primo minuto in volo: il vento trova lo spiraglio del colletto, la fibbia allentata dello zaino, la cucitura del guanto mai rammendata.",
		"Il vento mi passa addosso come una guardia alla porta: colletto, polsini, ogni fibbia lasciata lenta. Non gli sfugge niente.",
		"Pochi colpi d'ala e l'aria fruga già nei vestiti in cerca di spiragli. Li scova tutti quanti.",
	},
	["tir.journey.w25.upwing.008"] = {
		"guarda l'ombra del pipistrello correre sul cortile crepato, scavalcare il bordo del muro e sparire tra le macerie oltre.",
		"vede la propria ombra, fusa con quella della bestia, attraversare il selciato rotto e precipitare giù dal ciglio delle rovine.",
	},
	["tir.journey.w25.upwing.009"] = {
		"Calma. Tu continua a volare, io non dico una parola. Patto giusto.",
		"Piano. Niente giri, niente picchiate, e da me non sentirai un lamento.",
		"Niente acrobazie, per favore. Ho visto com'è finita alle torri.",
	},
	["tir.journey.w25.upwing.010"] = {
		"si piega in avanti sul collo del pipistrello mentre la salita si fa ripida, per quel che serve.",
		"si rannicchia in sella durante la prima salita ripida, come se occupare meno spazio aiutasse le ali.",
	},
	["tir.journey.w25.upwing.011"] = {
		"Nello zaino si sposta tutto in un colpo. Da qualche parte una fiaschetta è finita capovolta. Scoprirò quale più tardi.",
		"Con la salita la sacca sulla schiena si riordina da sola. Sento tintinnare qualcosa che non dovrebbe tintinnare.",
	},
	["tir.journey.w25.upwing.012"] = {
		"sale con un lembo del mantello che schiocca alle spalle, come una bandiera che nessuno ha chiesto.",
		"si allontana dalle rovine mentre il mantello sbatte e schiocca, facendo segnali a nessuno in particolare.",
		"prende quota col mantello che garrisce dietro le spalle come una vela senza alcuna fretta.",
	},
	["tir.journey.w25.upwing.013"] = {
		"Un momento le pietre sono sotto di me, dure e fredde. Quello dopo sono qualcosa che guardo.",
		"È strano quanto in fretta la terra smetta di essere il posto dove sto e diventi un panorama.",
		"Una spinta d'ali, e il cortile passa da pavimento a quadro.",
	},
	["tir.journey.w25.upwing.014"] = {
		"fa rotolare una pietra smossa quando il pipistrello si dà la spinta, e la sente rimbalzare giù per una scala spezzata.",
		"si lascia alle spalle il ticchettio di un sassolino staccato dal decollo, che saltella ancora giù per i gradini in rovina.",
	},
	["tir.journey.w25.upwing.015"] = {
		"Cerca di non grattare niente di storico, mentre sali.",
		"Occhio alle torri. Non possono permettersi di perdere altri pezzi.",
	},
	["tir.journey.w25.upwing.016"] = {
		"Sulla salita le mani stringono da sole. Dico loro che va tutto bene. Stringono di più.",
		"Non ho deciso io di tenermi così forte. L'hanno deciso le dita, più o meno all'altezza del muro.",
	},
	["tir.journey.w25.upwing.017"] = {
		"sbuca dall'anello di mura spezzate nell'aria aperta, e a ogni battuta le ali del pipistrello schioccano come tela bagnata.",
		"si libera tutto d'un tratto delle rovine, le ali di cuoio tese di colpo e l'intera campagna spalancata di sotto.",
	},
	["tir.journey.w25.upwing.018"] = {
		"L'addestratore mi ha gridato qualcosa proprio mentre il pipistrello si staccava. Un consiglio, forse. Ora è laggiù, con tutto il resto.",
		"All'ultimo momento l'addestratore mi ha urlato dietro qualcosa. Troppo tardi per sentirlo. Spero non fosse importante.",
	},
	["tir.journey.w25.upwing.019"] = {
		"strizza gli occhi contro la corrente d'aria del primo minuto di volo, finché il pipistrello non trova il suo ritmo.",
		"sbatte le palpebre contro il vento della salita, e le rovine si sfocano finché le ali non prendono la cadenza.",
	},
	["tir.journey.w25.upwing.020"] = {
		"Conto i colpi d'ala finché la salita non si spiana. Di solito sono una decina. Stavolta dodici, e preferisco non prenderla sul personale.",
		"Una decina di battute d'ala, più o meno, dalle pietre al volo piano. Le conto ogni volta, come se fosse un mestiere.",
	},
	["tir.journey.w25.upwing.021"] = {
		"si tira su il colletto con una mano e tiene l'altra sulle cinghie, mentre il pipistrello si arrampica fuori dall'aria ferma del cortile.",
		"si stringe nel mantello contro la prima folata fredda sopra le mura, senza mai staccare una mano dalla cinghia.",
	},
	["tir.journey.w25.upwing.022"] = {
		"A ogni decollo la stessa promessa: stavolta sarò elegante. A ogni decollo il pipistrello sobbalza e sembro un sacco di rape.",
		"Avevo in mente una partenza dignitosa. Il pipistrello aveva altri programmi, soprattutto uno scossone.",
		"Continuo a ripromettermi un'uscita aggraziata. Il pipistrello continua a ripromettersi il contrario.",
	},
	["tir.journey.w25.upwing.023"] = {
		"Più su. Più su. Va bene. Basta così. Va... bene.",
		"Nessuno guardi giù. Io sto guardando giù.",
		"Su va bene. Su va benissimo. Basta che non traballi.",
	},
	["tir.journey.w25.upwing.024"] = {
		"sente gli ultimi rumori delle rovine scivolare via sotto le ali: un'imposta che sbatte, una voce al margine del cortile, poi niente.",
		"si lascia dietro, uno per uno, i piccoli rumori delle rovine: una porta che cigola, il borbottio dell'addestratore, lo stridere di uno stivale di sentinella.",
	},
	["tir.journey.w25.upwing.025"] = {
		"Sulla salita le orecchie mi fischiano un po'. Poi il fischio diventa vento, e il vento diventa volo.",
		"Sopra le mura l'aria si fa sottile e fredda, e mi ronza nelle orecchie. Meglio. Un ronzio è meglio che pensare.",
	},
	["tir.journey.w25.upwing.026"] = {
		"viene {g:portato|portata} oltre il ciglio delle rovine con una planata di traverso: il pipistrello saggia l'aria prima di decidersi a salire.",
		"avverte il pipistrello abbassare un'ala, allargarsi sopra le macerie e solo allora cominciare a salire sul serio.",
	},
	["tir.journey.w25.upwing.027"] = {
		"rivolge un cenno all'addestratore, già piccolo laggiù, che non lo ricambia.",
		"si volta verso l'addestratore che rimpicciolisce sulle lastre ed è già passato al pipistrello successivo, senza un saluto.",
	},
	["tir.journey.w25.upwing.028"] = {
		"si stacca dalle rovine sotto una pioggia sottile e costante, le gocce che colano a fili dalle ali del pipistrello mentre sale.",
		"sale nella pioggia, le lastre bagnate del cortile che luccicano spente sotto di sé e poi spariscono.",
	},
	["tir.journey.w25.upwing.029"] = {
		"si alza in una nebbia fitta, e dopo pochi colpi d'ala le torri in rovina diventano sagome morbide e poi niente.",
		"sale nella nebbia con soltanto le battute d'ala a dire dov'è l'alto, il cortile svanito un passo sotto gli artigli.",
	},
]==])
