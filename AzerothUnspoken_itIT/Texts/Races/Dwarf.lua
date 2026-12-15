-- Base texts in Italian, ADR 0063: the lines of the dwarf only (a rule that asks exactly this race and no class). One
-- source per pack, context "race:dwarf": built at login only for a character of this race, let go otherwise (LANG-2).
-- The rules are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("race:dwarf", "itIT", "base_combat", [==[
	["battle.dwarf.01"] = {
		"Per i padri dei miei padri! La montagna non arretra, e io nemmeno.",
		"Un attimo che mi sistemo la barba. Ecco. Adesso sì.",
	},
	["battle.dwarf.02"] = {
		"Le montagne non arretrano, e nemmeno i loro figli!",
		"Pietra e martello! Vediamo chi si scheggia prima!",
	},
	["victory.dwarf.01"] = {
		"Ah! Bella scaldata. Ora qualcuno mi offra da bere.",
		"Bel lavoro. A Khaz Modan ne farebbero una canzone.",
	},
	["lowhp.12"] = {
		"Ho preso colpi peggiori alla forgia. Credo.",
		"Ahi. Va bene, questa l'ho sentita fin dentro la barba.",
	},
	["race.dwarf.battle.001"] = {
		"Khaz Modan! Vieni a tentare la sorte contro la pietra profonda!",
		"Forgiardente ti manda i suoi saluti. Tutti insieme!",
		"Ecco a te un nano! Occhio: colpiamo più in alto di quanto siamo alti.",
	},
	["race.dwarf.battle.002"] = {
		"Ogni pietra ha la sua venatura. Ogni bruto ha un lato debole. Trovalo.",
		"Cerca la crepa, come nella roccia. Colpisci lì, e il resto si spacca da sé.",
	},
	["race.dwarf.battle.003"] = {
		"allarga i piedi e si abbassa, {g:piantato|piantata} come una colonna delle antiche sale.",
		"china il capo e si mette in guardia, {g:saldo|salda} e inamovibile come una porta nanica.",
	},
	["race.dwarf.lowhp.001"] = {
		"Tieni duro. Le montagne si crepano e restano in piedi per mille anni.",
		"Anche un'incudine incrinata risuona. Continua a risuonare.",
		"Perdo come una botte sfondata. Tappala e vai avanti, {g:nano|nana}.",
	},
	["race.dwarf.threat.001"] = {
		"Vattene adesso. Mi dicono che sono difficile da spostare, e ancora più difficile da fermare.",
		"Avresti più fortuna a discutere con una montagna. Provaci, e vedrai.",
	},
	["race.dwarf.victory.001"] = {
		"Così si fa sotto la montagna, e anche sopra!",
		"Testardaggine e un braccio forte. Ai nani non hanno mai fatto difetto.",
		"Giù. A Forgiardente, adesso, un vecchio ha appena sorriso senza sapere perché.",
	},
	["race.dwarf.victory.002"] = {
		"Respira. Controlla l'equipaggiamento. Conta i lividi. La regola dei minatori dopo un crollo vale anche dopo uno scontro.",
		"Calma. Il cuore rallenta, le mani sono ancora salde. La pietra ti insegna a finire una cosa, e poi a riposare.",
		"Come trasportare minerale: il peso se ne va, e per un po' resta solo il dolore alle braccia.",
	},
	["race.dwarf.victory.003"] = {
		"Tutto qui? Ho avuto discussioni più dure con un carrello da miniera.",
		"Ah! L'ariete di mio cugino si batte di più, e prima di colazione.",
	},
	["race.dwarf.battle.w08.001"] = {
		"Ironforge resiste! Vieni ad ammaccarla, se ci riesci!",
		"Per le sale sotto la montagna! In guardia!",
		"Testardaggine di Dun Morogh, dritta verso di te!",
	},
	["race.dwarf.battle.w08.002"] = {
		"Bene, facciamola finita. Da qualche parte c'è una birra che si scalda col mio nome sopra.",
		"Svelti, eh. Un boccale perfettamente buono mi sta aspettando.",
		"Facciamo presto. La mescita non tiene un posto per sempre, nemmeno a un nano.",
	},
	["race.dwarf.battle.w08.003"] = {
		"Baricentro basso, piedi pesanti. Che scendano alla mia altezza e vediamo se gli piace.",
		"La gente bassa combatte da sotto il colpo. Stare giù, e non schiodarsi.",
	},
	["race.dwarf.battle.w08.004"] = {
		"pianta gli stivali, rotea una volta le spalle e affronta quel che arriva con la pazienza della roccia viva.",
		"si curva in avanti con le spalle e tutto il peso protesi, come un macigno che ha deciso di non spostarsi.",
	},
	["race.dwarf.battle.w08.005"] = {
		"Battersi con un nano? È un errore che si fa una volta sola.",
		"Hai sbagliato montagna da scalare, amico. Proprio sbagliato.",
		"Fra tutti quelli con cui attaccar briga, hai scelto chi ha la forma di un barile. Pessima scelta.",
	},
	["race.dwarf.battle.w08.006"] = {
		"Fiato profondo e basso, come insegnano le guardie di montagna. Il resto viene da sé.",
		"Le guardie di Dun Morogh dicono che uno scontro si vince prima nei piedi che altrove. I piedi, allora.",
	},
	["race.dwarf.battle.w08.007"] = {
		"Avanti, prova a colpire chi sta più in basso. Lo fanno tutti. Se ne pentono tutti.",
		"Mira in basso, se sei capace. Sono pochi quelli che lo sono.",
		"Bassi, noi nani? Certo. Leggeri? Prova a sollevarmi.",
	},
	["race.dwarf.battle.w08.008"] = {
		"Ho la tenuta della Stonewrought Dam! Vieni a spingere!",
		"La diga di Loch Modan trattiene un lago intero. Io posso trattenere te per un paio di minuti.",
	},
	["race.dwarf.battle.w08.009"] = {
		"Qualunque cosa tu sia, hai le maniere di un Dark Iron. Rimediamo subito.",
		"Maleducazione da Dark Iron e il doppio della bruttezza. Fatti sotto.",
	},
	["race.dwarf.battle.w08.010"] = {
		"dà uno strattone {g:alla barba|alle trecce} e si mette in guardia.",
		"sputa di lato, serra la mascella e ci si butta, come un nano nell'acqua fredda: in fretta, prima di ripensarci.",
	},
	["race.dwarf.battle.w08.011"] = {
		"Mi ha fatto peggio un dopo-sbornia della Thunderbrew. Fatti sotto!",
		"Avanti. Sono {g:sopravvissuto|sopravvissuta} alla cucina dei nani: tu non sei niente.",
	},
	["race.dwarf.battle.w08.012"] = {
		"La montagna c'era prima del primo colpo di ogni guerra e ci sarà dopo questo. Somigliale un poco.",
		"La pietra non ha fretta e non trasale. Nemmeno io, per il prossimo minuto.",
		"Lentezza della pietra: non pigrizia, solo certezza.",
	},
	["race.dwarf.battle.w08.013"] = {
		"Racconterai ai tuoi che hai incontrato un nano. Se avrai la fortuna di raccontarlo a qualcuno.",
		"È ora di scoprire di che pasta è fatta la gente della montagna!",
	},
	["race.dwarf.battle.w08.014"] = {
		"lancia una risata breve e profonda, di quelle che rimbombano sulle pareti delle caverne, e si fa avanti.",
		"sogghigna e va incontro allo scontro a testa bassa, con tutta la testardaggine che ha nelle spalle.",
	},
	["race.dwarf.battle.w08.015"] = {
		"E va bene. Cominciavo ad annoiarmi, e un nano annoiato finisce nei guai comunque.",
		"Bene. Le mani in ozio rendono un nano scontroso, e questo le terrà occupate.",
	},
	["race.dwarf.battle.w08.016"] = {
		"Magni custodisce il trono; noialtri custodiamo le strade. Ecco il mio tratto.",
		"Sotto la montagna c'è pace perché qualcuno se la guadagna altrove. Tocca a me.",
	},
	["race.dwarf.battle.w08.017"] = {
		"In salita o giù per un buco, un nano combatte sempre allo stesso modo: in avanti!",
		"Testa bassa, spalle strette, e attraverso! Così vanno i nani!",
	},
	["race.dwarf.battle.w08.018"] = {
		"Le mani dei nani sono fatte per i lavori pesanti. Questo è solo un lavoro pesante che risponde ai colpi.",
		"Come scavare una galleria: un passo, poi l'altro, e non pensare a quanta roccia resta.",
	},
	["race.dwarf.battle.w08.019"] = {
		"ringhia qualcosa nell'antica lingua dei nani che nessuno qui intorno vorrebbe sentirsi tradurre.",
		"borbotta un giuramento nanico a denti stretti, basso e cupo come una frana lontana sottoterra.",
	},
	["race.dwarf.battle.w08.020"] = {
		"Non muoverti, voglio vedere se l'Explorers' League ti ha nel suo catalogo.",
		"Faresti un bel pezzo da esposizione nella Hall of Explorers. Imbottito di paglia, s'intende.",
	},
	["race.dwarf.battle.w08.021"] = {
		"Ho la pazienza del granito e il caratteraccio di una forgia. Le conoscerai entrambe.",
		"Pazienza di granito, carattere da fornace. Scegli quale vuoi incontrare per prima.",
	},
	["race.dwarf.lowhp.w08.001"] = {
		"Le travi gemono, ma il tetto regge. Un minatore sa la differenza tra messo male e finito.",
		"Una galleria puntellata scricchiola a lungo prima di crollare. Ora scricchiola. Non è crollata.",
	},
	["race.dwarf.lowhp.w08.002"] = {
		"Tutto qui quello che sai fare? Sono ancora in piedi, ed è tutto il ragionamento di un nano!",
		"Sanguino, d'accordo, ma resto in piedi! La gente di Ironforge non si ribalta così facilmente!",
	},
	["race.dwarf.lowhp.w08.003"] = {
		"barcolla, si ferma su un tallone ostinato e resta in piedi per pura testardaggine nanica.",
		"arretra barcollando di mezzo passo, poi si pianta e non cede un solo pollice in più.",
	},
	["race.dwarf.lowhp.w08.004"] = {
		"Non qui, non così. La birra di Kharanos non si beve da sola.",
		"Non muoio prima di aver assaggiato la prossima cotta della Thunderbrew. Fuori discussione.",
		"Morire adesso vorrebbe dire perdermi il prossimo giro a Ironforge. Inaccettabile.",
	},
	["race.dwarf.lowhp.w08.005"] = {
		"Ahi! Questo ha passato la pietra e ha colpito {g:il nano|la nana} là sotto.",
		"Questo è passato oltre il granito. Adesso mi hai fatto arrabbiare.",
	},
	["race.dwarf.lowhp.w08.006"] = {
		"Se la montagna vuole riprendermi, così sia. Ma dovrà venirmi a prendere; da me non ci entro.",
		"Da pietra a pietra, dicono i vecchi minatori. Non ancora. Non stavolta.",
	},
	["race.dwarf.lowhp.w08.007"] = {
		"Dun Morogh ce l'ho dentro più a fondo di così! Riprova!",
		"Dovrai scavare parecchio più a fondo per trovare il fondo di un nano!",
	},
	["race.dwarf.lowhp.w08.008"] = {
		"sputa rosso e scopre i denti, con l'aria di chi ha la pazienza messa a dura prova.",
		"preme una mano tozza sulla ferita e ringhia, basso e lungo, come pietra che macina pietra.",
	},
	["race.dwarf.threat.w08.001"] = {
		"Vattene. Ho la miccia corta e la memoria lunga, e non ti piacerà nessuna delle due.",
		"Sparisci, prima che decida che staresti meglio come fermaporta a Ironforge.",
		"I nani non dimenticano niente e perdonano piano. Vattene adesso e facciamo finta di niente.",
	},
	["race.dwarf.threat.w08.002"] = {
		"Ho le gambe corte, il carattere storto e niente da bere da ore. Pensa bene a cosa succede adesso.",
		"Guardami: costruzione bassa, spessa, e fatta per continuare a picchiare. Ancora voglia?",
	},
	["race.dwarf.victory.w08.001"] = {
		"Finita. Lascia posare la polvere prima di fidarti di nuovo del terreno.",
		"Finito. Aspetta un respiro, come dopo una carica in miniera, e solo allora guardati intorno.",
	},
	["race.dwarf.victory.w08.002"] = {
		"Ah! Segnatela. Io tengo il conto, anche se nessun altro lo fa.",
		"Un'altra nel mio conto. La arrotonderò quando la racconto, si capisce.",
	},
	["race.dwarf.victory.w08.003"] = {
		"Ecco cosa succede a mettere alla prova la pietra dei nani!",
		"Dillo al resto dei tuoi: i nani sono in giro, e di cattivo umore.",
	},
	["race.dwarf.victory.w08.004"] = {
		"si asciuga la fronte col dorso dell'avambraccio ed emette un grugnito, che è tutto il suo giudizio sulla faccenda.",
		"gonfia le guance e soffia, controlla che tutto sia ancora al suo posto, e annuisce.",
	},
	["race.dwarf.victory.w08.005"] = {
		"Mi è venuta fame. Un nano combatte a pancia vuota una volta sola, e mai per scelta.",
		"Bene. Ora, dov'è la cosa più simile a un pasto qui vicino? Combattere mette fame alla gente bassa.",
	},
	["race.dwarf.victory.w08.006"] = {
		"Un altro che impara di cosa è fatta Ironforge.",
		"Questa è la risposta della montagna. È sempre la stessa.",
		"Dovevi prendertela con uno gnomo. I robusti siamo noi.",
	},
	["race.dwarf.victory.w08.007"] = {
		"A terra. Nessuna gioia, a dire il vero: solo la semplice soddisfazione di un lavoro che non andrà rifatto.",
		"Finita. Certi nani esultano. Altri controllano l'equipaggiamento e vanno avanti. Oggi sono del secondo tipo.",
	},
	["race.dwarf.victory.w08.008"] = {
		"Ah! Oppone più resistenza un barile chiuso a chiave.",
		"Tutto qui? Un giocattolo a molla di uno gnomo mi avrebbe dato più filo da torcere.",
	},
	["race.dwarf.victory.w08.009"] = {
		"si lascia andare a una risata tonante, di quelle che si sentirebbero da un capo all'altro delle forge di Ironforge.",
		"alza il pugno con un grido di gusto, di quelli che di solito si riservano a una botte appena spillata.",
	},
	["race.dwarf.victory.w08.010"] = {
		"Ogni scontro da cui esci in piedi è una lezione battuta a martello. Speriamo che questa abbia fatto presa.",
		"La forgia insegna col calore, la strada con scontri come questo. La lezione me la prendo.",
	},
	["race.dwarf.victory.w08.011"] = {
		"State tranquilli, chiunque stia guardando. Ci pensa {g:il nano|la nana}.",
		"Ecco. Non ditelo alle guardie di montagna che mi sono servite tutte e due le mani.",
	},
	["race.dwarf.victory.w08.012"] = {
		"Le nocche pulsano, la schiena protesta, e il terreno è ancora sotto i piedi. Un buon esito, per come vanno queste cose.",
		"Mi fa male ovunque a un nano possa far male, e sono più posti di quanto si pensi.",
	},
	["race.dwarf.victory.w08.013"] = {
		"Alzatene uno per Magni quando torno a casa! Questa gli sarebbe piaciuta.",
		"Ah! La barba di re Magni si rizzerebbe d'orgoglio, a vedere questa.",
	},
	["race.dwarf.victory.w08.014"] = {
		"Torna il silenzio. Nei luoghi profondi dopo è sempre così; il mondo di sopra ci mette un attimo a ricordarselo.",
		"Silenzio dopo lo scontro, come la quiete di una galleria quando muore l'ultima eco. Ci resto dentro un momento.",
	},
	["race.dwarf.victory.w08.015"] = {
		"Mah. Quasi non valeva la pena di scuotermi la polvere dagli stivali.",
		"Può bastare. Nemmeno un graffio da vantare al bancone.",
	},
	["race.dwarf.victory.w08.016"] = {
		"rimette in ordine con le dita grosse qualche {g:treccia della barba|treccia} scompigliata, come se l'ordine fosse l'ultimo passo di ogni scontro.",
		"si spazzola la polvere dalle maniche con colpi lenti e meticolosi, come un muratore che spolvera un blocco appena tagliato.",
	},
	["race.dwarf.victory.w08.017"] = {
		"Se mai l'Explorers' League dissotterrerà le ossa di questo scontro, scoprirà che a vincerlo {g:è stato un nano|è stata una nana}.",
		"Un rompicapo per gli studiosi dell'Explorers' League fra mille anni: chi ha vinto qui. {g:Un nano|Una nana}.",
	},
	["race.dwarf.victory.w08.018"] = {
		"A terra, e ci resta. Bene.",
		"Quello non si rialza più. Bene, si va avanti.",
		"Sistemato. Pietra sopra, come dicono i minatori, e avanti col prossimo.",
	},
	["race.dwarf.victory.w08.019"] = {
		"Quando torno a Ironforge non dirò niente di questa, e berrò il doppio. È così che un nano racconta una storia.",
		"Inutile vantarsi. A Ironforge me lo leggeranno in faccia, e da quanto in fretta svuoto il primo boccale.",
	},
]==])

NS:RegisterContextTexts("race:dwarf", "itIT", "base_spells", [==[
	["race.dwarf.attack.001"] = {
		"Dalla montagna, con i miei omaggi!",
		"Lo senti? È Khaz Modan che bussa.",
		"Un po' di artigianato nanico, consegnato a domicilio!",
	},
	["race.dwarf.buff.001"] = {
		"Ecco, {target}. Questo ti metterà un po' di granito nella schiena.",
		"Ora reggerai meglio. La montagna ti presta un po' di sé.",
	},
	["race.dwarf.heal.001"] = {
		"Non muoverti, {target}. Rattoppare la gente è come aggiustare un mantice: mani ferme e niente storie.",
		"Ecco. Chiuso a tenuta come una buona botte. Vai pure.",
	},
	["race.dwarf.heal.w06.001"] = {
		"I vecchi minatori dicono che una ferita è come una vena nella roccia: può sembrare chiusa e nascondere ancora una crepa. Meglio controllare due volte.",
		"Giù nelle profondità si dice che non ci si fida di una cosa riparata finché non ha retto un peso. Giusto.",
	},
	["race.dwarf.heal.w06.002"] = {
		"Peggio della birra più scadente di Ironforge, e fa il doppio del bene.",
		"Giù in un sorso. Non regge il confronto con una birra scura come si deve, ma ferma il sangue.",
	},
	["race.dwarf.buff.w07.001"] = {
		"Si è assestato e ha fatto presa, come una buona malta. I vecchi costruttori di Ironforge non hanno mai avuto fretta con la presa.",
		"Ecco, ha fatto presa, come la malta fra due pietre buone. Adesso provino a smuovermi.",
	},
	["race.dwarf.heal.w07.001"] = {
		"Una scheggiatura, non una crepa. I vecchi scalpellini dicono che c'è un mondo di differenza.",
		"Una scheggia sul bordo, il cuore intatto. Qualsiasi muratore di Ironforge lo direbbe solido.",
	},
	["race.dwarf.attack.w08.001"] = {
		"Eccoti un pezzetto di Dun Morogh!",
		"Prendi questa, dritta da Ironforge!",
		"E un'altra, per fortuna e per Loch Modan!",
	},
	["race.dwarf.attack.w08.002"] = {
		"Colpisci, e rimetti a posto i piedi. Colpisci, e i piedi. Come il martello sull'incudine, sempre a tempo.",
		"Tieni il ritmo. Ogni fabbro lo sa: il lavoro sta nel ritmo, non nella forza.",
		"Vince il lavoro costante. Chiedilo a qualunque nano abbia mai scavato attraverso una montagna.",
	},
	["race.dwarf.attack.w08.003"] = {
		"Aspetta, ce n'è ancora, e un nano non resta mai a corto!",
		"Consegna nanica, senza spese! Occhio al gradino!",
		"Ecco il conto dei nani per il disturbo, da saldare subito!",
	},
	["race.dwarf.attack.w08.004"] = {
		"grugnisce per lo sforzo, con tutto il peso di un corpo tarchiato dietro.",
		"ci mette dentro tutto il suo peso tozzo, come un minatore che attacca una parete ostinata.",
	},
	["race.dwarf.buff.w08.001"] = {
		"Ci siamo. Come una forgia rimasta coperta per ore: dalle aria e ruggisce.",
		"Tutto a punto, come una carica infilata nella roccia prima che il caposquadra gridi.",
		"Preparativi fatti. La pietra è misurata; ora è solo questione di martello.",
	},
	["race.dwarf.buff.w08.002"] = {
		"Ecco. Abito da guai indossato, come si dice a Dun Morogh.",
		"Così va meglio. Un nano non dovrebbe uscire di casa mezzo pronto, e tanto meno dalla montagna.",
		"Tutto a posto. Che i guai bussino pure: dietro la porta troveranno un nano, e per i guai non è mai una buona notizia.",
	},
	["race.dwarf.buff.w08.003"] = {
		"Qualcosa ha fatto presa, salda come una chiave di volta. La strada che viene può fare del suo peggio.",
		"Tutto allacciato e pronto. Qualunque cosa ci sia là fuori, un nano la affronta preparato o non la affronta affatto.",
		"Si parte. Gambe corte, ma porteranno tutto quello che serve.",
	},
	["race.dwarf.buff.w08.004"] = {
		"Ecco, {target}. Adesso è più difficile buttarti giù che rovesciare un barile di Kharanos.",
		"Vai pure. Adesso incasserai uno spintone come lo incassa un masso di Dun Morogh: senza accorgertene.",
	},
	["race.dwarf.buff.w08.005"] = {
		"Mandare qualcuno in giro ben armato è una cortesia dei nani. Con la Luce dietro, tanto meglio.",
		"Nessuno si allontana da un nano senza i preparativi giusti, se il nano può evitarlo.",
	},
	["race.dwarf.heal.w08.001"] = {
		"Toppa messa. Non è bella, ma nemmeno un puntello di miniera lo è, e quelli reggono le montagne.",
		"Reggerà. Lavoro grezzo, ma anche un puntello è grezzo, eppure ti tiene il tetto lontano dalla testa.",
	},
	["race.dwarf.heal.w08.002"] = {
		"Meglio. Dunque, a che punto ero? Ah, già: alla testardaggine dei nani.",
		"Ecco qua. Si torna a fare resistenza come qualunque sasso di Dun Morogh.",
	},
	["race.dwarf.heal.w08.003"] = {
		"Avrei dovuto tenere la guardia alta. La pietra non perdona niente, e nemmeno un corpo trattato con leggerezza.",
		"La distrazione si paga, dicono i minatori di Dun Morogh, e io ho appena saldato il conto. A buon prezzo, per come vanno queste cose.",
	},
	["race.dwarf.heal.w08.004"] = {
		"flette la mano, saggiando la carne rimarginata come un fabbro saggia una saldatura raffreddata.",
		"ruota una spalla rigida, grugnisce a quello che sente, e sembra trovare la risposta accettabile.",
	},
	["race.dwarf.heal.w08.005"] = {
		"I nani sono fatti per durare, amano dire gli anziani di Ironforge. Ho intenzione di dargli ragione ancora per un bel pezzo.",
		"Fatto per durare, si dice del lavoro dei nani. Vale anche per i nani, se uno se ne prende cura.",
	},
	["race.dwarf.heal.w08.006"] = {
		"Tutto a posto. Be', quasi: diciamo roba usata con cura. La roba dei nani invecchia bene.",
		"La ferita è chiusa. Ancora qualche cicatrice e avrò l'aria di una vecchia guardia di montagna.",
	},
	["race.dwarf.heal.w08.007"] = {
		"Abbastanza per stare in piedi. A un nano non serve altro.",
		"Chiusa quanto basta per andare avanti. Quel che fa ancora male potrà lamentarsi con me più tardi, davanti a una birra.",
		"Reggerà. Il resto della riparazione può aspettare una panca e un boccale.",
	},
	["race.dwarf.heal.w08.008"] = {
		"Il dolore defluisce piano, come l'acqua che filtra fuori da una galleria allagata. Pazienza. Alla fine se ne va sempre.",
		"Adesso cala. Come una miniera dopo che le pompe hanno lavorato: ancora umida, ma ci si può rimettere al lavoro.",
	},
	["race.dwarf.heal.w08.009"] = {
		"Giù. Se un birraio di Kharanos facesse una cosa simile, lo caccerebbero dal villaggio prima di cena.",
		"Preparata da qualcuno che non ha mai visto un luppolo in vita sua. Però funziona.",
		"Bleah. Medicina, la chiamano. Dalle mie parti sarebbe un buon motivo per cominciare una faida.",
	},
	["race.dwarf.heal.w08.010"] = {
		"Fascia stretta, come si lega un manico incrinato: aderente, senza gioco, e per ora non ci si appoggia con tutto il peso.",
		"Lino e un nodo ben stretto. Non elegante come il lavoro di un guaritore, ma un nano riconosce un buon nodo quando lo vede.",
	},
	["race.dwarf.heal.w08.011"] = {
		"La pietra di uno stregone. Non posso dire che mi piaccia da dove viene, ma una pietra è una pietra, e questa coi nani è gentile.",
		"Una pietra che guarisce. Tutti i minatori di Dun Morogh vorrebbero sapere dove corre il filone.",
	},
	["race.dwarf.heal.w08.012"] = {
		"Mh. Chiusa. Il prossimo che ci prova la paga.",
		"Sigillata. Chi me l'ha fatta mi deve una birra e delle scuse, in quest'ordine.",
	},
	["race.dwarf.heal.w08.013"] = {
		"Un calore che si allarga nel petto, come entrare dal freddo nel bagliore del camino di una taverna di Kharanos.",
		"Ecco che torna il calore. Come rientrare dai valichi di Dun Morogh davanti a un fuoco e a un boccale pieno.",
	},
	["race.dwarf.heal.w08.014"] = {
		"Il dolore è il martello e il corpo è il ferro. Se ti lasci forgiare bene, ne esci più {g:duro|dura}.",
		"Ogni colpo preso e riparato rende il metallo un po' più tenace. Così credono i fabbri di Ironforge, e io non sono nella posizione di discutere.",
	},
	["race.dwarf.heal.w08.015"] = {
		"Smettila di agitarti, {target}. Gli arieti di Dun Morogh si lasciano curare meglio di te.",
		"Non muoverti, adesso. Sembra che nessuno ti abbia mai fatto rimettere in sesto da un nano.",
	},
	["race.dwarf.heal.w08.016"] = {
		"La Luce è solida come qualsiasi pietra, {target}. Appoggiati a lei.",
		"Ecco. Ora ti regge la Luce, e la Luce non si piega.",
	},
	["race.dwarf.heal.w08.017"] = {
		"Curare gli altri è come puntellare una galleria: non lo fai per un grazie, lo fai perché nessuno resti sepolto.",
		"Tieni in piedi la gente e il lavoro va avanti. Sottoterra vale la stessa regola che dappertutto.",
	},
	["race.dwarf.heal.w08.018"] = {
		"posa una mano larga sulla spalla di chi è ferito, salda come quella di un muratore che controlla una chiave di volta.",
		"squadra la ferita con disapprovazione da professionista, come se fosse stata costruita male, e si mette a sistemarla.",
	},
	["race.dwarf.heal.w08.019"] = {
		"Ecco fatto, {target}. La ferita è chiusa e c'è tempo per un altro giro. Il primo lo offri tu.",
		"In piedi. Ti ha rimesso in sesto {g:un nano|una nana}, quindi dopo da bere offri tu.",
	},
	["race.dwarf.heal.w08.020"] = {
		"I nani hanno abbracciato la Luce come abbracciamo tutto ciò che vale la pena tenere: piano, e poi per sempre. Ora non mi delude.",
		"La Luce ha un bagliore costante come le forge di Ironforge. Costante anche adesso.",
	},
	["race.dwarf.heal.w08.021"] = {
		"Resta dietro di me e resta in piedi, {target}. Ti tengo insieme io.",
		"Su, in piedi. Finché ci sono io a guardare non cade nessuno: per un nano è questione d'orgoglio.",
	},
	["race.dwarf.heal.w08.022"] = {
		"Guarire è un mestiere come un altro. Trova la crepa, puliscila, riempila, e non avere fretta.",
		"Tratta una ferita come una fusione difettosa: trova dove è debole, riparala come si deve, e non risparmiare.",
	},
	["race.dwarf.heal.w08.023"] = {
		"Luce, rendi le forze a chi ne ha bisogno. Se le è guadagnate.",
		"Per la Luce e per la testardaggine di un nano, ti rimetterai.",
	},
	["race.dwarf.heal.w08.024"] = {
		"Non muoverti. Ho la mano ferma di un minatore; è la pazienza che scarseggia.",
		"Fatto, {target}. Cerca di non averne di nuovo bisogno prima che io abbia bevuto qualcosa.",
	},
	["race.dwarf.heal.w08.025"] = {
		"borbotta una parola brusca alla Luce, come un nano parlerebbe a un vecchio amico in ritardo, e la ferita comincia a chiudersi.",
		"appoggia due dita tozze sulla ferita e aggrotta la fronte finché il bagliore non fa presa.",
	},
	["race.dwarf.heal.w08.026"] = {
		"È più facile curare qualcun altro che restare fermi mentre ti curano. I nani sono pessimi pazienti e guaritori decenti.",
		"Buffo: un nano si prende una martellata sul pollice senza fiatare, ma veder sanguinare qualcun altro è un'altra faccenda.",
		"Meglio vederli in piedi che piangerli. È tutto qui.",
	},
	["race.dwarf.rezother.w08.001"] = {
		"Torna su. La montagna può tenersi i suoi morti ancora un po'; qui c'è ancora bisogno di te.",
		"Su dal buio, come un minatore tirato fuori da un crollo. Respira. Sei fuori.",
		"Ecco. Qualunque cosa ci fosse laggiù, ti ha lasciato andare. Non voltarti a guardarla.",
	},
	["race.dwarf.rezother.w08.002"] = {
		"Su. La Luce non ha finito con te, e a dirla tutta nemmeno io.",
		"In piedi. I nani non lasciano nessuno sottoterra prima del tempo.",
		"Eccoti tra noi. Il prossimo giro lo offri tu, per il disturbo.",
	},
	["race.dwarf.travel.w08.001"] = {
		"Una pietra che sa sempre la strada del ritorno. Naturale che sia una pietra.",
		"I nani si fidano più della pietra che delle strade, ed eccone la prova nel palmo della mano.",
		"Giro la pietra e la strada si ripiega alle mie spalle. Chi l'ha inventata doveva essere mezzo nano.",
	},
]==])

NS:RegisterContextTexts("race:dwarf", "itIT", "base_life", [==[
	["death.dwarf.01"] = {
		"Qualcuno... finisca la mia birra...",
		"Portatemi... sotto la montagna... dai miei padri...",
	},
	["rez.dwarf.01"] = {
		"Gli antenati mi hanno rimandato indietro. Dicono che la forgia non è ancora spenta.",
		"Mi sento come il mattino dopo una rissa a Forgiardente. Almeno ho vinto?",
	},
	["race.dwarf.levelup.w08.001"] = {
		"Più {g:duro|dura}, come il ferro dopo un'altra tempra. La forgia non ha ancora finito con me.",
		"Un altro strato di pietra si è depositato. Anche una montagna cresce così: piano, e per sempre.",
	},
	["race.dwarf.levelup.w08.002"] = {
		"Più forte! Qualcuno avvisi i birrai: mi serviranno boccali più grandi.",
		"Un gradino più {g:robusto|robusta}. A Ironforge farebbero bene ad allargare le porte.",
	},
]==])

NS:RegisterContextTexts("race:dwarf", "itIT", "base_exploration", [==[
	["zone.snow.03"] = {
		"Ah, aria di casa! Il freddo tiene sveglio il sangue.",
		"Senti come scricchiola la neve sotto gli stivali? Musica, ecco cos'è.",
	},
	["muse.dwarf.01"] = {
		"Ogni pietra di Forgiardente ha un nome. Mio nonno li sapeva tutti.",
		"La pietra non mente mai. Se una vena si spezza, un motivo c'era.",
	},
	["race.dwarf.muse.001"] = {
		"Sotto Forgiardente, in questo preciso momento, la Grande Forgia sta ruggendo. Quasi ne sento il calore sulla nuca.",
		"Ovunque mi trovi, una parte di me sente ancora respirare la Grande Forgia, giù nel cuore della montagna.",
		"La Grande Forgia non si spegne mai. È un conforto saperlo, dovunque la strada mi abbia {g:portato|portata}.",
	},
	["race.dwarf.muse.002"] = {
		"Troppo cielo, lassù. Un bel soffitto di roccia non ha mai fatto male a nessuno.",
		"Il cielo aperto va bene per gli uccelli e per gli elfi. Io preferisco un tetto su cui poter bussare con le nocche.",
		"A Forgiardente nessuno ha mai dovuto alzare gli occhi per chiedersi che tempo avesse in mente il cielo.",
	},
	["race.dwarf.muse.003"] = {
		"La Lega degli Esploratori giura che il nostro principio è scolpito in qualche roccia dimenticata. Darei molto per leggerne la prima riga.",
		"Brann e i suoi scavatori cercano la storia di come sono nati i nani. Strano, essere un enigma per sé stessi.",
		"Chi ha plasmato i primi di noi ci ha messo pazienza. Si capisce dalla testardaggine che ci ha lasciato dentro.",
	},
	["race.dwarf.muse.004"] = {
		"Gli arieti. Bestie testarde, puzzolenti, scorbutiche. Mi mancano più di quanto ammetterei davanti a uno di loro.",
		"Una bestia che si arrampica su una parete e prova a morderti durante la salita: ecco una vera cavalcatura. Parlo degli arieti di Dun Morogh, si capisce.",
		"Si dica quel che si vuole degli arieti: nessuno di loro mi ha mai chiesto dove stessimo andando.",
	},
	["race.dwarf.muse.005"] = {
		"Barbabronzea, Granmartello, Ferroscuro: un solo popolo sotto una sola montagna, un tempo. Ogni nano si porta ancora dentro una scheggia di quella lite.",
		"Eravamo un'unica stirpe, prima che i martelli si voltassero gli uni contro gli altri. Certe crepe nessuna forgia le salda.",
		"Per gli eruditi la Guerra dei Tre Martelli è un capitolo. Per noi è una tavola di famiglia con sedie su cui non siede nessuno.",
	},
	["race.dwarf.muse.006"] = {
		"osserva le cuciture dei propri stivali con il cipiglio dell'artigiano, come a ogni nano insegnano a giudicare un lavoro.",
		"soppesa lo zaino con una mano, accigliandosi come un fabbro che valuta un lingotto.",
		"canticchia qualcosa di basso e stonato, il genere di motivo che si sente bene lungo un pozzo di miniera.",
	},
	["race.dwarf.muse.007"] = {
		"Re Magni siede sull'Alto Seggio come se il trono gli fosse stato scolpito attorno. Si dica quel che si vuole, con lui lì dentro la montagna sembra più salda.",
		"Magni Barbabronzea ride più forte di qualunque re di cui abbia sentito parlare, e beve come un minatore. Un re così lo si rispetta senza fingere.",
		"Un re che conosce il peso di un martello. Qualunque cosa dicano di Magni, nessuno gli dà del mollaccione.",
	},
	["race.dwarf.muse.008"] = {
		"Da quando Gnomeregan è caduta, Forgiardente fischia e sferraglia di marchingegni gnomeschi. Brontolo, ma ormai senza di loro mi sembrerebbe vuota.",
		"Tinker Town sferraglia senza sosta, di questi tempi. I nostri piccoli vicini hanno perso la loro casa: il minimo era prestargli un angolo della nostra.",
		"Gli gnomi hanno preso un angolo di Forgiardente e l'hanno riempito di fischi e scintille. Inquilini strani. Buoni, perlopiù.",
	},
	["race.dwarf.muse.009"] = {
		"Il rame sa di monete vecchie, lo stagno di poco o niente, il ferro di lavoro onesto. Qualunque nano te lo direbbe a occhi bendati.",
		"Mettimi in mano un pezzo di minerale al buio e ti dico cos'è. Non è un dono: è un'infanzia.",
		"I bambini nani imparano i nomi delle vene prima di quelli delle stelle. Mi pare l'ordine giusto.",
	},
	["race.dwarf.muse.010"] = {
		"Testardi? Io preferisco «fatti per durare». Come la montagna.",
		"Ci chiamano testardi. È che non vediamo il senso di cambiare idea quando avevamo ragione la prima volta.",
		"Piegarsi come una canna? No, grazie. Le canne non reggono i tetti.",
	},
	["race.dwarf.subzone_enter.001"] = {
		"{subzone}. Vediamo di che pasta è fatto il terreno, qui.",
		"{subzone}. Almeno si sta saldi sui piedi. Un nano certe cose le nota per prime.",
		"{subzone}. Scommetto che qua sotto c'è una vena di qualcosa che vale la pena.",
	},
	["race.dwarf.landmark.w02.01"] = {
		"{landmark}. Prima di tutto guardo su cosa poggia e di cosa è fatto. Il resto è decorazione.",
		"{landmark}. Qualcuno ha scelto questo terreno e ci si è insediato. Un nano lo rispetta prima di ogni altra cosa.",
	},
	["race.dwarf.subzone_enter.w02.01"] = {
		"batte un piede sul terreno di {subzone}, come chi bussa per sentire cosa c'è sotto.",
		"si accovaccia a sfregare tra pollice e indice un pizzico della terra di {subzone}, leggendola come un registro.",
	},
	["race.dwarf.landmark.w08.001"] = {
		"{landmark}. Qualcuno ha dato un nome a questo posto. Un nano l'avrebbe inciso sopra la porta, abbastanza a fondo da sopravvivere a chi l'ha scolpito.",
		"{landmark}. I nomi dipinti sulle assi sbiadiscono. Quelli incisi nella pietra restano. Chissà di che tipo è questo.",
		"{landmark}. Bene. Un posto con un nome di solito ha un tetto, e un tetto di solito ha una cantina.",
	},
	["race.dwarf.landmark.w08.002"] = {
		"si ferma davanti a {landmark} e ne studia ogni dettaglio come un nano studia il lavoro altrui: con calma, a fondo, tenendo per sé il giudizio.",
		"prende le misure di {landmark} con uno sguardo lungo e senza fretta, come se ne contasse ogni pietra.",
		"rivolge a {landmark} un cenno breve e rispettoso, il saluto che un nano riserva a ogni luogo che porta un nome.",
	},
	["race.dwarf.muse.w08.001"] = {
		"Ogni taverna fuori da Khaz Modan versa qualcosa che chiama birra. Io la bevo per cortesia e la giudico per abitudine.",
		"La birra fatta lontano dalla montagna sa d'acqua che non ha mai dovuto farsi strada attraverso la roccia. Educata, ma leggera.",
		"Devo ancora conoscere un birraio forestiero che abbia capito che la birra andrebbe un po' masticata.",
	},
	["race.dwarf.muse.w08.002"] = {
		"Non riesco a passare accanto a un muro senza controllare la malta. Mezzo mondo sta in piedi a forza di speranza e fango.",
		"Chi ha tirato su quasi tutti i muri di questo mondo non ha mai avuto un nano a guardargli le mani. Si vede dalle giunture.",
		"Uno stipite storto mi infastidisce più di un lupo affamato. Il lupo, almeno, fa sul serio.",
	},
	["race.dwarf.muse.w08.003"] = {
		"rimette in ordine una treccia allentata e la ferma con una torsione rapida ed esperta.",
		"passa il pollice lungo una treccia, trova un nodo allentato e lo rifà senza nemmeno guardare.",
		"disfa una treccia che si è allentata e la rintreccia, rapida e stretta, come i nani fanno da più tempo di quanto chiunque ricordi.",
	},
	["race.dwarf.muse.w08.004"] = {
		"Mettimi in una grotta con una lanterna e un po' di quiete, e sarò più {g:tranquillo|tranquilla} di qualunque re sul suo trono.",
		"Roccia sopra, roccia sotto, e il mio respiro che torna indietro dalle pareti. È quanto di più simile alla pace conosca un nano.",
		"Datemi un soffitto basso e muri spessi. Altri lo chiamerebbero angusto; un nano lo chiama un abbraccio.",
	},
	["race.dwarf.muse.w08.005"] = {
		"I Wildhammer si coprono di tatuaggi e dormono accanto ai grifoni ad Aerie Peak. Parenti, certo. Che abbiano giudizio è un altro discorso.",
		"Un Wildhammer ti dirà che la montagna è una gabbia. Un Bronzebeard ti dirà che il cielo è uno spiffero. Litighiamo su questo da secoli.",
		"I Wildhammer hanno lasciato le sale profonde per le rupi degli Hinterlands. Ogni volta che ne incontro uno non so se compatirlo o invidiarlo.",
	},
	["race.dwarf.muse.w08.006"] = {
		"Anche i Dark Iron sono nani. È questa la parte che va giù peggio. Stessa testardaggine, stessa abilità, puntate dalla parte sbagliata.",
		"Sotto Blackrock, nani del nostro stesso sangue tengono accese le forge per un signore del fuoco. Preferirei affrontare un drago: un drago, almeno, non è di famiglia.",
		"Prima o poi ogni bambino nano sente parlare dei Dark Iron, e chiede la stessa cosa: perché. Nessuno ha una buona risposta, solo risposte vecchie.",
	},
	["race.dwarf.muse.w08.007"] = {
		"Se uno gnomo mi dice che una cosa è perfettamente sicura, faccio due passi indietro. Se mi dice che è pericolosa, ne faccio dieci.",
		"Per quanto voglia bene agli gnomi, non mi metto mai sottovento ai loro banchi da lavoro. L'affetto ha dei limiti, e le sopracciglia ricrescono a fatica.",
		"Gli gnomi risolvono un problema aggiungendo un razzo. I nani lo risolvono aggiungendo un muro. Ognuno dei due dà dell'avventato all'altro.",
	},
	["race.dwarf.muse.w08.008"] = {
		"Gli umani costruiscono in fretta e muoiono giovani, eppure le loro città restano in piedi. Non ho mai capito del tutto il trucco.",
		"Un umano chiama vecchia una cosa che ha visto tre re. Un nano direbbe che si è appena fatta le ossa.",
		"Gli umani vanno sempre di corsa. Con vite così brevi non li biasimo, ma potrebbero almeno lasciar fare presa alla malta.",
	},
	["race.dwarf.muse.w08.009"] = {
		"Gli elfi della notte vivono sugli alberi e la chiamano architettura. Non ho detto niente. Quasi.",
		"Diecimila anni, dicono gli elfi, e nemmeno una cantina come si deve da mostrare.",
		"Un elfo ti dirà che gli alberi ricordano. Chiedigli se ricordano anche i taglialegna, e la conversazione finisce lì.",
	},
	["race.dwarf.muse.w08.010"] = {
		"I trogg risalgono dai luoghi profondi come il marcio da una trave guasta. Qualcuno deve continuare a ricacciarli giù, e di solito è un nano.",
		"Ogni nano impara ad ascoltare i graffi sotto il pavimento. I trogg non bussano mai prima di entrare.",
		"Sotto ogni miniera, con ogni probabilità, c'è un trogg che si chiede cosa ci sia sopra. Un nano tiene la lanterna accesa anche solo per questo.",
	},
	["race.dwarf.muse.w08.011"] = {
		"La Explorers' League parla di artefici, di titani che diedero forma al mondo. Può darsi. Io vorrei comunque vedere i segni degli attrezzi.",
		"Se la League ha ragione e mani più grandi ci hanno plasmati nella pietra, la testardaggine era nella ricetta. Nessuno può farcene una colpa.",
		"Titani, dicono gli eruditi. Sono {g:un nano|una nana}: ci crederò quando avrò tenuto la prova in mano e l'avrò pesata.",
	},
	["race.dwarf.muse.w08.012"] = {
		"Mostrami una montagna qualsiasi di questo mondo e ci troverò qualcosa che mi piace. Mostrami una palude e ne riparliamo.",
		"Le montagne sono oneste. Non fingono di essere altro che una gran quantità di roccia, e non si spostano per farti un favore.",
		"Le montagne non adulano nessuno. Scalane una e saprai esattamente quanto sono forti le tue gambe. Mi piace, in una cosa.",
	},
	["race.dwarf.muse.w08.013"] = {
		"L'aria cattiva in un pozzo ha un sapore: piatto, come una moneta lasciata nell'acqua. Ogni nano lo impara prima che serva.",
		"I minatori di lungo corso giudicano una galleria da come brucia la lanterna. Una fiamma che si piega è una galleria che ha qualcosa da dire.",
		"Prima lezione del minatore: mai fidarsi di una galleria silenziosa. Seconda: mai fidarsi nemmeno di una rumorosa.",
	},
	["race.dwarf.muse.w08.014"] = {
		"Il Thandol Span scavalca una gola così profonda che lasci cadere un sasso e fai in tempo a finire un boccale prima di sentirlo arrivare. L'hanno costruito i nani. Naturalmente.",
		"Chi attraversa il Thandol Span guarda giù una volta sola e poi tiene gli occhi sull'altra sponda. I nani che l'hanno costruito guardavano giù tutti i giorni.",
	},
	["race.dwarf.muse.w08.015"] = {
		"Gli anziani parlano di Grim Batol come si parla di un amico finito male: voce bassa, frasi brevi e un cambio di argomento.",
		"Grim Batol era una rocca dei nani, un tempo. I Wildhammer la lasciarono, raccontano le storie, perché qualcosa nella pietra si era guastato. Un nano non rinuncia alla pietra a cuor leggero.",
	},
	["race.dwarf.muse.w08.016"] = {
		"Lo Stonewrought Dam trattiene un lago intero, e regge da più tempo di quasi tutti i regni. Quando ho bisogno di fidarmi di qualcosa, penso a quella diga.",
		"Gli umani chiedono perché la diga di Loch Modan non crolli. Un nano chiede perché mai dovrebbe.",
		"L'acqua è paziente, ma la pietra lo è ancora di più. La diga ne è la prova, e ogni nano di Loch Modan lo sa.",
	},
	["race.dwarf.muse.w08.017"] = {
		"{g:Basso|Bassa}? Ho l'altezza giusta. Sono gli altri che hanno esagerato.",
		"La gente alta batte la testa contro ogni trave. A me non è mai successo, e non intendo cominciare.",
		"Accanto a uno gnomo sono {g:alto|alta}. Mi premuro di stare accanto agli gnomi.",
	},
	["race.dwarf.muse.w08.018"] = {
		"Noi nani sappiamo aspettare la fine di quasi tutto: un assedio, un inverno, un re cattivo. Siamo fatti come si fanno le cantine, per il lungo buio.",
		"La fretta è per chi crede che la montagna si sposterà, se non si sbriga. Non si sposterà. Prenditi il tempo di farlo bene.",
		"I nani non mettono fretta alla pietra. C'era prima e ci sarà dopo: si merita la cortesia.",
	},
	["race.dwarf.muse.w08.019"] = {
		"Perdonare, la mia gente ci riesce. Dimenticare è un altro mestiere, e a quello nessuno di noi è mai andato a bottega.",
		"Tengo una lista. Ogni nano ne tiene una. La mia è più corta di tante, il che è segno di buon carattere, oppure di poca memoria.",
		"Chiedi a un nano se un rancore sia un peso. Ti sentirai dire che è più un cimelio: pesante, e tenuto lucido.",
	},
	["race.dwarf.muse.w08.020"] = {
		"I minatori di Khaz Modan dicono che quando uno di noi muore lontano da casa, un amico dovrebbe riportare indietro una pietra al suo posto. Non ho mai chiesto chi controlli.",
		"Un nano che cade lontano dalla montagna dovrebbe avere una pietra riportata a casa al suo posto: così dicono i minatori di Khaz Modan. Io ne chiederei una pesante.",
	},
	["race.dwarf.muse.w08.021"] = {
		"Non tutti i nani si inginocchiano davanti alla Luce. Ma ogni nano sa cosa vuol dire badare a un fuoco che non deve spegnersi, e questo è già mezza fede.",
		"Alcuni della mia gente pregano, altri imprecano, e nei momenti stretti quasi tutti fanno le due cose nello stesso fiato.",
		"La mia gente si fida di ciò che può tenere in mano. La Luce è l'unica cosa di cui molti si fidano senza tenerla in mano, e guai a chi ci sorride sopra.",
	},
	["race.dwarf.muse.w08.022"] = {
		"Contrattare con i goblin è come scavare una vena che continua a spostarsi. Qualcosa porti a casa, ma mai quello che cercavi.",
		"Il sorriso di un goblin non costa niente. Tutto quello che viene dopo il sorriso costa il doppio.",
		"Goblin e nani amano entrambi un buon affare. La differenza è che un nano vuole che anche l'altra parte se ne vada contenta. Quasi sempre.",
	},
	["race.dwarf.muse.w08.023"] = {
		"I nani hanno inventato metà dei modi esistenti per fare un gran botto, e andiamo fieri di ognuno.",
		"La polvere nera: la cosa più bella che la mia gente abbia mai versato in un barile, birra a parte. Il fumo è un regalo in più.",
		"Chiedi a un nano quanta polvere usare e la risposta è sempre «un po' di più».",
	},
	["race.dwarf.muse.w08.024"] = {
		"resta immobile per un istante, la testa inclinata, come in ascolto dello scricchiolio di una trave nel profondo della terra.",
		"posa il palmo aperto sulla superficie solida più vicina e aspetta, come un minatore che sente la vibrazione di un piccone lontano.",
	},
	["race.dwarf.muse.w08.025"] = {
		"Kharanos e la Thunderbrew Distillery. Se un giorno sparisco, cercate lì prima di tutto, e portate un boccale.",
		"A Kharanos, in questo preciso momento, qualcuno sta spillando una botte nuova di Thunderbrew, e io non ci sono. Il mondo è ingiusto.",
		"La Thunderbrew di Kharanos, dicono i nani, è il secondo miglior motivo per tornare a casa. Sul primo nessuno è d'accordo.",
	},
	["race.dwarf.muse.w08.026"] = {
		"Dun Morogh ti insegna a portarti il freddo addosso come uno zaino: smetti di accorgertene, e te ne accorgi solo quando non c'è più.",
		"Chi è cresciuto a Dun Morogh conosce la differenza fra il freddo e il gelo che morde. Quasi tutto il resto del mondo si ferma al primo.",
		"La gente delle terre calde rabbrividisce al solo nome di Dun Morogh. Un nano sente soltanto «casa», e qualcosa di caldo nel petto.",
	},
	["race.dwarf.muse.w08.027"] = {
		"alza una mano vuota come per brindare a qualcuno che non c'è, poi la riabbassa con un grugnito.",
		"si pulisce la bocca con il dorso della mano per pura abitudine, anche se non ha bevuto niente.",
		"batte due dita sulla cintura, là dove potrebbe pendere un boccale, poi si ricorda che non c'è e sospira.",
	},
	["race.dwarf.muse.w08.028"] = {
		"Basta un suono regolare e le mani cominciano a tenere il tempo, come se un'incudine le aspettasse chissà dove. Passi, uno sgocciolio, un battito.",
		"In ogni nano c'è il ritmo della forgia, dicono i fabbri: colpo, respiro, colpo. Mi sorprendo a camminare seguendolo.",
	},
	["race.dwarf.muse.w08.029"] = {
		"Dai a un nano pane, formaggio e qualcosa di scuro per mandarlo giù, e avrai un amico finché il piatto non è vuoto. Poi ti servirà altro pane.",
		"Il cibo di viaggio è cibo. Solo a Khaz Modan ti resta attaccato alle costole e ci passa la stagione.",
		"Un nano giudica una locanda dal pane. Pane molle vuol dire fornaio frettoloso, e un fornaio frettoloso è un avvertimento.",
	},
	["race.dwarf.muse.w08.030"] = {
		"Vedo una crepa nella roccia e penso: ferro, forse, o stagno. La testa di un nano non smette mai del tutto di cercare filoni.",
		"Un luccichio nella roccia e mi prudono le dita. Rame, mica o una vena ricca: non lo sai finché non guardi meglio, e un nano guarda sempre meglio.",
	},
	["race.dwarf.muse.w08.031"] = {
		"Se resto {g:zitto|zitta} troppo a lungo, controllate che stia bene. I nani sono tante cose, ma di rado silenziosi.",
		"La mia gente parla a pieni polmoni perché ha imparato a farlo sopra il fragore di una forgia. È la nostra scusa, e ce la teniamo.",
		"Sussurrare è un'abilità di cui i nani hanno sentito parlare. Solo che non ne abbiamo mai visto l'utilità.",
	},
	["race.dwarf.muse.w08.032"] = {
		"I nani e l'acqua profonda vanno d'accordo come ci va la pietra: affondiamo, e non ci lamentiamo.",
		"Le barche. Un pavimento che si muove e un tetto fatto di cielo. Non riesco a immaginare casa peggiore.",
		"I nani hanno attraversato i mari quando hanno dovuto, raccontano gli anziani, e una volta a terra hanno baciato la pietra dell'altra sponda.",
	},
	["race.dwarf.muse.w08.033"] = {
		"Ironforge ha impegnato i suoi martelli con l'Alleanza quando sono arrivati gli orchi, e non li ha più ritirati. La parola di un nano pesa più dell'oro di molti re.",
		"Siamo stati al fianco degli umani nella Seconda Guerra perché gli orchi erano nelle nostre montagne. Restiamo perché una promessa non arrugginisce.",
	},
	["race.dwarf.muse.w08.034"] = {
		"Quando gli orchi tenevano Khaz Modan, raccontano gli anziani, sfruttavano le nostre miniere e bruciavano i nostri boschi per la loro guerra. Certi debiti la montagna non ha smesso di contarli.",
		"I veterani che combatterono l'Orda per tutta Khaz Modan ne parlano poco, e sempre a pugni chiusi.",
	},
	["race.dwarf.muse.w08.035"] = {
		"Ho le gambe corte e il mondo è largo. Si compensa: cammino semplicemente più a lungo degli altri.",
		"Ogni strada di questo mondo l'ha misurata qualcuno con le gambe più lunghe. Ho smesso di prenderla come un'offesa personale.",
		"La gente dalle gambe lunghe va a grandi passi; i nani arrancano. Chi arranca ci arriva comunque, e con più fiato da parte.",
	},
	["race.dwarf.muse.w08.036"] = {
		"Il fumo della legna sbagliata mi ricorda quanto sono {g:lontano|lontana} da un vero fuoco di carbone. Il pino sputa; il carbone canta.",
		"I fuochi di legna sono piacevoli, ma il calore non lo tengono. A un nano il carbone manca come ad altri manca una voce.",
	},
	["race.dwarf.muse.w08.037"] = {
		"Se vale la pena farla, vale la pena farla in modo che ti sopravviva. È tutta qui la saggezza dei nani; il resto sono chiacchiere da birra.",
		"Costruiscila una volta, costruiscila bene, e lascia che siano i nipoti a litigare su chi l'ha fatta.",
		"Tutto ciò che traballa l'ha fatto qualcuno che si è fermato troppo presto. Un nano salterebbe un pasto piuttosto che fermarsi troppo presto.",
	},
	["race.dwarf.muse.w08.038"] = {
		"Un letto è un letto, ma è su un giaciglio steso sulla pietra che un nano dorme davvero. Le cose morbide mettono in sospetto la mia schiena.",
		"I materassi di piume sono un'invenzione umana, e il segno di un popolo con troppo tempo e troppo poche rocce.",
	},
	["race.dwarf.muse.w08.039"] = {
		"I Wildhammer si legano a un grifone per tutta la vita, si racconta. Chiunque abbia visto un grifone rosicchiare una cinghia della sella sa quanta pazienza ci voglia.",
		"Un Wildhammer e un grifone: due creature che preferirebbero stare in cielo e litigare con te da lassù.",
	},
	["race.dwarf.muse.w08.040"] = {
		"annusa l'aria, accigliandosi, come se cercasse di distinguere il ferro dallo stagno solo dall'odore.",
		"raccoglie un sassolino, lo rigira e se lo infila in tasca con l'aria di chi ha visto promesse anche in cose peggiori.",
		"dà un calcio a un sasso smosso, guarda come rotola e prende mentalmente nota di com'è fatto il terreno.",
	},
	["race.dwarf.muse.w08.041"] = {
		"fa ruotare le spalle come un nano prima di sollevare qualcosa di pesante, anche se non c'è niente da sollevare.",
		"fa schioccare le nocche una per una, senza fretta, come un fabbro che conta i ribattini.",
	},
	["race.dwarf.muse.w08.042"] = {
		"dà un colpetto alla borsa alla cintura per sentire il tintinnio rassicurante delle monete, poi annuisce, {g:soddisfatto|soddisfatta} della musica.",
		"soppesa la borsa sul palmo e conta le monete che contiene solo dal peso, senza aprirla.",
	},
	["race.dwarf.muse.w08.043"] = {
		"Un boccale di birra scura non cura niente. Rende solo la cura meno urgente.",
		"Medicina nanica: riposo, carne rossa e una birra scura. Se non basta, una seconda birra scura.",
		"Ogni ferita sembra più piccola dopo una birra scura. La ferita non è d'accordo, ma è in minoranza.",
	},
	["race.dwarf.muse.w08.044"] = {
		"I nani custodiscono la loro storia come le loro sale: incisa a fondo, perché nessuno possa cancellarla. Anche le parti che vorremmo.",
		"Quasi ogni nano sa recitare le gesta di un trisavolo prima ancora dei nomi dei vicini. Questione di priorità.",
	},
	["race.dwarf.muse.w08.045"] = {
		"Dal modo in cui la gente tratta la pietra si capiscono molte cose. Chi la lavora con cura, di solito, tratta allo stesso modo gli amici.",
		"Il granito non perdona niente e ricorda ogni colpo. Ho conosciuto gente così. Brava gente, quasi sempre, purché non la colpisci mai.",
	},
	["race.dwarf.muse.w08.046"] = {
		"A Ironforge, a una lunga tavolata, c'è un posto che resta caldo per ogni nano in viaggio. È a questo che serve la montagna.",
		"Per quanto lontano io vada, il portone di Ironforge resta aperto per un nano. Saperlo rende la strada più leggera.",
		"Ovunque io finisca, c'è una montagna che mi conta tra i suoi. Non tutti i viaggiatori possono dirlo.",
	},
	["race.dwarf.muse.w08.047"] = {
		"Il legno. Tutto il mondo ama il legno. Brucia, marcisce, si deforma con l'umido. Dammi un architrave di granito e durerà dieci generazioni.",
		"Gli alberi vanno bene. Gli alberi sono belli. Ma nessuno ha mai cavato da un albero qualcosa che valga la pena di tenere.",
	},
	["race.dwarf.muse.w08.048"] = {
		"Un nano non scappa dai guai. Indietreggia piano, con passo dignitoso, mentre studia come colpirli.",
		"«Ritirata» è una parola che teniamo nel vocabolario per gli ospiti.",
		"I nani hanno un detto sulla fuga. È brevissimo, e nessuno lo metterebbe per iscritto.",
	},
	["race.dwarf.muse.w08.049"] = {
		"Il mondo oltre la montagna è più silenzioso di quanto un nano si aspetti. Niente martelli nei muri, niente voci che rimbombano lungo una sala. Ci vuole un po' ad abituarsi.",
		"Lontano dalle forge, il silenzio si fa così denso che ci si potrebbe appoggiare. Un nano ha bisogno di fischiettare ogni tanto, giusto per tenerlo a bada.",
	},
	["race.dwarf.muse.w08.050"] = {
		"L'oro è bello, ma è tenero. Un nano rispetta di più il ferro e ammira l'oro di nascosto, come un vizio.",
		"La gente crede che i nani amino l'oro. Noi amiamo quello che l'oro compra: buona birra, buon acciaio e un lungo silenzio dei creditori.",
	},
	["race.dwarf.muse.w08.051"] = {
		"A parità di peso, niente nell'Alleanza solleva più di un nano. Non un cavallo, non un carro, e di certo non un elfo.",
		"Dai a un nano un barile e una rampa di scale e vedrai due talenti insieme: trasportare, e lamentarsi per tutta la salita.",
	},
	["race.dwarf.muse.w08.052"] = {
		"La pietra porta il suono più lontano dell'aria. Appoggia l'orecchio alla roccia e il mondo ti dice cosa sta arrivando: passi, acqua, a volte di peggio.",
		"I minatori dicono che la roccia parla a chi ascolta abbastanza in basso. Io ho sentito solo scricchiolii, mai parole. Forse non ascolto abbastanza in basso.",
	},
	["race.dwarf.muse.w08.053"] = {
		"I nani ingrigiscono piano e se ne lamentano in fretta.",
		"Fra i nani una treccia grigia è una medaglia. Nessuno se la guadagna stando fermo.",
		"La mia gente conta l'età in capelli grigi e in belle storie. Il secondo conto vale di più.",
	},
	["race.dwarf.muse.w08.054"] = {
		"Ogni volta che passo accanto a una rovina mi chiedo se la Explorers' League ci sia già stata. Se no, mi viene quasi voglia di prendere appunti di persona.",
		"Un muro crollato, una pietra scolpita mezza sepolta nella terra: un nano non ci passa davanti senza una lunga occhiata. La League ci ha rovinati tutti, quanto a tirare dritto.",
	},
	["race.dwarf.muse.w08.055"] = {
		"Le macchine d'assedio della Seconda Guerra uscirono dalle forge dei nani con ingranaggi gnomeschi nella pancia. Nessuno dei due popoli ammette chi abbia fatto la parte difficile.",
		"Ferro nanico e ingegno gnomesco: insieme hanno costruito cose che hanno fatto pensare due volte l'Orda. Separati, litigano sui bulloni.",
	},
	["race.dwarf.muse.w08.056"] = {
		"I nani non piangono in pubblico. Vanno a colpire qualcosa di duro per un po', poi tornano e offrono il giro successivo.",
		"Fra la mia gente il lutto ha il suono di un martello che lavora fino a tardi. Nessuno chiede cosa si stia forgiando.",
	},
	["race.dwarf.muse.w08.057"] = {
		"Per quanto lontano vada, sotto ogni strada c'è roccia. Scava abbastanza a fondo, ovunque, e arrivi alla stessa pietra che regge Ironforge. È un conforto.",
		"Il mondo è solo una pelle sottile d'erba e terra sopra una gran quantità di roccia onesta. Un nano non dimentica mai cosa c'è sotto.",
	},
	["race.dwarf.muse.w08.058"] = {
		"Predoni Dark Iron tengono Dun Modr, all'estremo nord delle Wetlands, abbastanza vicino al Thandol Span da mettere in ansia ogni nano onesto.",
		"Dun Modr ora appartiene ai Dark Iron. Una rocca nanica, tenuta da nani, e comunque una perdita. È il nostro genere di enigma.",
	},
	["race.dwarf.muse.w08.059"] = {
		"Bah. Se non si aggiusta con un martello, non valeva la pena aggiustarlo.",
		"Hmpf. Il mondo girerebbe meglio se più cose fossero costruite dai nani e meno progetti li disegnassero gli elfi.",
		"Hmpf. Gli elfi lo chiamano pazienza quando aspettano un secolo. I nani lo chiamano un pomeriggio lento.",
	},
	["race.dwarf.muse.w08.060"] = {
		"Misura due volte, colpisci una. Funziona per la pietra, per il ferro e per gran parte dei guai che incontro.",
		"Ogni apprendista di Ironforge se lo sente dire per primo: guarda la venatura prima di colpire. Ho scoperto che vale anche per le persone.",
	},
	["race.dwarf.muse.w08.061"] = {
		"I montanari pattugliano i passi di Khaz Modan in ogni stagione che le montagne sappiano scagliargli contro. Alzo un boccale per loro ogni volta che me ne ricordo.",
		"I montanari di Ironforge tengono le strade sgombre da trogg e da peggio, così tutti noi possiamo lamentarci delle strade. Un lavoro ingrato. Qualcuno dovrebbe ringraziarli.",
	},
	["race.dwarf.muse.w08.062"] = {
		"Gli umani hanno imparato da noi a scavare e a bere. In una delle due cose sono più bravi che nell'altra.",
		"I muratori di Stormwind qualche trucco l'hanno imparato dai nani. Lo ammettono, dopo il terzo boccale.",
	},
	["race.dwarf.muse.w08.063"] = {
		"Un nano dice «niente male» e intende «magnifico». I forestieri non imparano mai il cambio.",
		"Se un nano dice che il tuo lavoro è «solido», incornicialo. Complimenti più grandi non ne facciamo.",
		"Le lodi di un nano arrivano a grugniti. Un grugnito è cortesia. Due sono un grande onore. Tre, e qualcuno ti offre da bere.",
	},
	["race.dwarf.muse.w08.064"] = {
		"Dun Algaz sorveglia la strada tra Loch Modan e le Wetlands. Ogni passo di Khaz Modan ha una porta, o le rovine di una. Da noi, di una porta aperta non ci si è mai fidati.",
		"Khaz Modan è una terra di porte: sui passi, sulle dighe, sulle miniere. A un nano piace sapere da che parte della porta stanno i guai.",
	},
	["race.dwarf.muse.w08.065"] = {
		"Le stelle. Graziose. I minatori di Dun Morogh dicono che ognuna è una lanterna che qualcuno ha dimenticato di spegnere.",
		"Un cielo intero di lucine, e nessuna che scaldi. Gli elfi se le tengano: io preferisco un braciere.",
	},
	["race.dwarf.muse.w08.066"] = {
		"Neve. Finalmente un tempo che sa quello che fa.",
		"Neve sotto i piedi e freddo nei polmoni. In qualunque angolo del mondo, la neve fa pensare a un nano che la valle accanto possa essere Dun Morogh.",
	},
	["race.dwarf.muse.w08.067"] = {
		"Pioggia. In una sala come si deve, l'acqua passa dal soffitto solo se qualcuno l'ha scavato male.",
		"Acqua che cade dal cielo, e nessun soffitto a fermarla. Il mondo di superficie non ha proprio pensato a tutto.",
	},
	["race.dwarf.muse.w08.068"] = {
		"Roccia sopra la testa, finalmente. Le spalle mi scendono di un dito, come agli altri quando vedono il cielo.",
		"Gallerie e pietra. Gli altri scrutano il buio; io leggo le pareti.",
	},
	["race.dwarf.muse.w08.069"] = {
		"Foresta tutt'intorno e nemmeno una pietra degna di questo nome. Mi sento come un pesce su un tavolo.",
		"Alberi, radici, altri alberi. Delizioso per gli elfi. Per un nano è come vivere dentro un'insalata enorme.",
	},
	["race.dwarf.muse.w08.070"] = {
		"Terreno ripido e roccia nuda. Ogni catena così è parente di Khaz Modan, e un nano saluta i parenti.",
		"Le gambe riconoscono una pendenza così prima di me. L'aria di montagna ha lo stesso sapore ovunque la respiri: di pietra e di casa.",
	},
	["race.dwarf.muse.w08.071"] = {
		"Sabbia. Pietra che si è arresa. Non riesco a rispettarla.",
		"Polvere, caldo e nemmeno una cantina fresca per leghe. Un nano nel deserto è un barile lasciato al sole.",
	},
	["race.dwarf.muse.w08.072"] = {
		"Fango fino alle ginocchia. Per un nano vuol dire fango fino alla cintura, e ringrazio in anticipo chi eviterà di farlo notare.",
		"Palude. Il terreno non regge un passo, figurarsi un muro. Non mi sono mai {g:fidato|fidata} di una terra che si muove quando ci stai sopra.",
	},
	["race.dwarf.muse.w08.073"] = {
		"Le rune dei nani sono tutte linee dritte, dicono gli scribi di Ironforge, perché erano pensate per essere incise, non dipinte. Persino le nostre lettere sono fatte per durare.",
		"La firma di un nano è un segno inciso in qualcosa di duro. L'inchiostro è per chi si aspetta di cambiare idea.",
	},
	["race.dwarf.muse.w08.074"] = {
		"Darnassus è a un lungo viaggio in nave e a una salita ancora più lunga da qualunque pietra onesta. Dicono che sia bellissima. Lo dicono anche delle nuvole.",
		"Gli elfi costruiscono la loro città su un albero, su un'isola ai margini del mondo. I nani la costruiscono dentro una montagna. Ognuno pensa che l'altro si stia nascondendo.",
	},
	["race.dwarf.muse.w08.075"] = {
		"Quando un nano si fa silenzioso davanti a un boccale, lascialo stare. Non tiene il broncio. Sta risolvendo qualcosa, piano, come noi lavoriamo la pietra.",
		"Certi pensieri vanno lavorati a freddo, colpo dopo colpo, senza un fuoco che li renda facili.",
	},
	["race.dwarf.muse.w08.076"] = {
		"I calzolai nani mettono la doppia suola a tutto. Altrove la chiamano pesantezza. Noi la chiamiamo lavoro finito.",
		"Un buon paio di stivali sopravvive a tre strade e a due litigi con il calzolaio. Qualunque nano te lo dirà.",
	},
	["race.dwarf.subzone_enter.w08.001"] = {
		"fa scorrere una mano sulla trave o sulla pietra più vicina ai margini di {subzone}, giudicando il lavoro solo al tatto.",
		"abbraccia {subzone} con uno sguardo e, prima di ogni altra cosa, guarda su cosa poggia.",
		"entra in {subzone} con l'occhio socchiuso dell'artigiano, come se stimasse l'intero posto a carrettate.",
	},
	["race.dwarf.subzone_enter.w08.002"] = {
		"{subzone}. Prima domanda: dove metterei una porta se dovessi tenere questo posto. Seconda: dov'è la birra.",
		"{subzone}. Pietra buona o cattiva, lo saprò entro una dozzina di passi.",
		"{subzone}. Se qualcuno qui fa la birra, lo troverò. Il naso di un nano per la birra è un'ottima guida.",
	},
	["race.dwarf.subzone_enter.w08.003"] = {
		"{subzone}. Mh. Visto di più solido. Visto di peggio.",
		"{subzone}. Può andare, purché non mi crolli niente in testa.",
		"{subzone}. Un paio di nani a raddrizzarlo non gli farebbero male.",
	},
	["race.dwarf.subzone_enter.w08.004"] = {
		"{subzone}. Sotto ogni nome sulla mappa c'è roccia a cui non è mai importato come la chiamassero.",
		"{subzone}. In superficie i nomi vanno e vengono. Giù nella pietra non è cambiato niente da un'era.",
		"{subzone}. Ogni luogo poggia su luoghi più antichi. Un nano ne sente il peso, di tutti quanti.",
	},
	["race.dwarf.subzone_enter.w08.005"] = {
		"si guarda intorno a lungo: lo sguardo va prima al terreno, poi a qualunque cosa possa fare da riparo, poi, con speranza, a qualunque cosa somigli a una taverna.",
		"valuta il posto nell'ordine dei nani: dove mettere i piedi, dove ripararsi, cosa bere.",
		"si ferma, pianta bene i talloni e ci si dondola sopra una volta, come per provare un'asse prima di fidarsene.",
	},
	["race.dwarf.subzone_enter.w08.006"] = {
		"{subzone}. Per abitudine controllo la pendenza del terreno. L'acqua scorre in discesa, e i guai pure.",
		"{subzone}. Da che parte cadrebbe un crollo, qui? Una domanda inutile quasi ovunque, e me la faccio lo stesso.",
		"{subzone}. Dov'è il terreno alto, dov'è quello asciutto. Poi posso cominciare a godermela.",
	},
	["race.dwarf.subzone_enter.w08.007"] = {
		"{subzone}. Un altro nome da raccontare, una volta a Ironforge.",
		"{subzone}. A Kharanos ci sarà di sicuro qualcuno che vorrà sentirne parlare.",
		"{subzone}. Vale una riga in una lettera a casa, se mai ne scriverò una.",
	},
	["race.dwarf.subzone_enter.w08.008"] = {
		"{subzone}. Se questa terra potesse parlare racconterebbe di alluvioni, terremoti e lente ere. La roccia è una pettegola scarsa, ma onesta.",
		"{subzone}. Gli strati sotto i miei stivali ci hanno messo più tempo a depositarsi di quanto sia durato qualunque regno.",
	},
	["race.dwarf.subzone_enter.w08.009"] = {
		"alza gli occhi verso qualunque cosa faccia da soffitto a {subzone}, e pare trovarla insufficiente.",
		"osserva {subzone} con un lento cenno del capo, quello che un muratore riserva a un lavoro appena accettabile.",
	},
	["race.dwarf.subzone_enter.w08.010"] = {
		"{subzone}. Qualcuno ci ha scavato, un tempo, o avrebbe dovuto.",
		"{subzone}. Terreno solido o no? I talloni di un nano vogliono sempre saperlo.",
		"{subzone}. Terreno discreto. Più discreto ancora se qualcuno ci posasse qualche lastra.",
	},
	["race.dwarf.subzone_enter.w08.011"] = {
		"{subzone}. Ha l'aria del posto dove un nano assennato scaverebbe un pozzo, una galleria e una birreria, in nessun ordine particolare.",
		"{subzone}. Qua sotto c'è una cantina che aspetta solo di essere scavata. Me lo sento.",
	},
	["race.dwarf.subzone_enter.w39.city.001"] = {
		"{subzone}. La mia gente avrebbe prima inciso il nome nella pietra, e poi discusso del posto.",
		"Un nome lo giudico da come starebbe su un architrave. {subzone}: ne ho visti scolpire di peggiori, e da mani migliori.",
	},
]==])

NS:RegisterContextTexts("race:dwarf", "itIT", "base_social", [==[
	["greet.dwarf.01"] = {
		"Salute! Hai sete? Io sì. Io ho sempre sete.",
		"Ehilà! Vieni dalla montagna o ci vai? In tutti e due i casi, la strada è in salita.",
	},
	["bye.dwarf.01"] = {
		"Che la pietra ti regga i passi e la forgia ti tenga caldo il cuore!",
		"Torna presto! E la prossima volta porta tu da bere.",
	},
	["toast.dwarf.01"] = {
		"Per Forgiardente, per i padri dei nostri padri e per il secondo giro!",
		"Alla montagna che ci ha fatti, e al birraio che ci rimette in sesto ogni sera!",
	},
	["race.dwarf.farewell.w08.001"] = {
		"Va' in pace, e che ogni strada che prendi abbia roccia salda sotto il fango.",
		"Buon viaggio. Se passi da Ironforge, chiedi di me in una taverna qualsiasi: in una di esse sapranno dirti.",
	},
	["race.dwarf.farewell.w08.002"] = {
		"Vai, allora. E non farti ammazzare: non ho intenzione di bere alla tua memoria da {g:solo|sola}.",
		"Bene, io me ne vado. Occhio a dove metti i piedi, e alla borsa nelle città degli umani.",
	},
	["race.dwarf.greet.w08.001"] = {
		"Salute a te. Hai l'aria di chi ha bisogno di sedersi e bere qualcosa, e io sono {g:il nano giusto|la nana giusta} per tutte e due le cose.",
		"Salute! Fuori le mani, che le stringo. Sotto la montagna si saluta così.",
		"Salute, salute! Khaz Modan ti saluta, a voce alta, come sempre.",
	},
	["race.dwarf.greet.w08.002"] = {
		"Eccoti! Bene. Vieni qui accanto come se fossimo alla Grande Forgia, e raccontami le novità.",
		"Ah, una faccia amica! Fino a questo momento la mia giornata era grigia come un mucchio di scorie.",
		"Salute a te! Siediti, siediti. Si chiacchiera meglio con gli stivali fuori dalla strada.",
	},
	["race.dwarf.jest.w08.001"] = {
		"Un nano entra in una taverna. Poi esce, poi rientra: è così che controlliamo che la birra ci sia ancora.",
		"Qualcuno chiese a un nano quanto fosse profonda la miniera. «Fin dove finisce la birra», rispose, «e poi un po' più giù, per trovarne altra.»",
	},
	["race.dwarf.jest.w08.002"] = {
		"Gli gnomi costruiscono cose che esplodono. I nani costruiscono cose che non esplodono. Chissà perché, i noiosi siamo noi.",
		"Per un nano, uno spuntino leggero è qualunque cosa si possa sollevare con una mano sola.",
	},
	["race.dwarf.pray.w08.001"] = {
		"Che la Luce ci protegga, che la pietra regga sopra di noi, e che i luoghi profondi restino tranquilli ancora un po'.",
		"Alla terra che ci ha generati e alla Luce che ci trova anche laggiù: veglia sulle sale, e sulla gente che le abita.",
		"I vecchi minatori alzano il boccale alla roccia prima di un lungo scavo. Boccale non ne ho, quindi prendi le parole: reggi, e lasciaci passare.",
	},
	["race.dwarf.thanks.w08.001"] = {
		"Grazie. Dammi la mano: da dove vengo io un debito si sigilla con una stretta, e la mia è forte.",
		"Grazie davvero. È un favore che ripagherò in pietra, non in parole.",
		"Ti sono {g:grato|grata}. Non lo dico spesso, quindi ascoltalo bene.",
	},
	["race.dwarf.thanks.w08.002"] = {
		"Grazie. Ecco, l'ho detto. Non farmelo ripetere: fa male alla reputazione di un nano.",
		"Sì, grazie. Adesso facciamo tutti e due finta che ce l'avrei fatta da {g:solo|sola}.",
	},
]==])

NS:RegisterContextTexts("race:dwarf", "itIT", "base_memory", [==[
	["mem.ret.dwarf.w08.001"] = {
		"{zone}, ancora. Ormai ne conosco il terreno come si conosce una galleria percorsa al buio: da come risponde sotto i piedi.",
		"Torno su un terreno che ho già percorso. Un nano ricorda i posti da come reggono il passo, e questo il mio passo se lo ricorda.",
		"Conosco già {zone}. Le pietre non si sono spostate. Le pietre si spostano di rado: per questo mi fido di loro.",
	},
]==])

NS:RegisterContextTexts("race:dwarf", "itIT", "base_relations", [==[
	["race.dwarf.relation_player.001"] = {
		"{other}. Nella memoria di un nano un debito si incide come una runa nella pietra. Questo è ancora lì, netto come il primo giorno.",
		"Ecco {other}. Ho un debito, e un nano tiene quel genere di conti più a lungo di qualsiasi registro.",
		"{other}. Un debito non scordato. Nemmeno la montagna scorda i suoi.",
	},
	["race.dwarf.thanks.001"] = {
		"Grazie. Se un giorno passi da Forgiardente, il primo giro lo offro io.",
		"Ti sono {g:obbligato|obbligata}. I nani tengono conti lunghi, e il tuo nome è appena entrato nella colonna buona.",
	},
	["race.dwarf.relation_player.w02.01"] = {
		"{other}! A una persona così darei l'ultimo barile, e un nano non lo dice alla leggera.",
		"Ecco {other}. Certe amicizie sono come una buona muratura: la malta non si vede, e tengono.",
	},
	["race.dwarf.relation_npc.w08.001"] = {
		"Un mercante che conosco. Un nano ricorda i pesi onesti più a lungo dei nomi, e questi me li ricordo.",
		"Ah, chi si rivede. Tengo il conto di ogni mercante che mi abbia mai rubato sul peso. Questo nome non c'è.",
		"Un banco conosciuto. Bene. Morderò comunque le monete, ma solo per abitudine.",
	},
	["race.dwarf.relation_player.w08.001"] = {
		"{other}. Scenderei in un pozzo buio con questa persona a reggere la corda, senza alzare lo sguardo nemmeno una volta.",
		"Ecco {other}. Certa gente la saggi come la volta di una galleria, bussando a ogni passo. Con questa persona ho smesso di bussare da un pezzo.",
		"{other}. Solida come la roccia viva.",
	},
	["race.dwarf.relation_player.w08.002"] = {
		"{other}! Ecco qualcuno a cui lascerei scegliere il prossimo giro. Detto da {g:un nano|una nana}, è un gran complimento.",
		"Ah, {other}. Certa compagnia va giù come una buona birra scura: liscia, e te ne viene voglia di un'altra.",
		"{other}! Ecco, la giornata è aggiustata.",
	},
	["race.dwarf.relation_player.w08.003"] = {
		"{other}. I nani perdonano piano, se mai perdonano. Io sono ancora dalle parti del «se mai».",
		"Ecco {other}. Prima o poi anche la montagna si consuma, dicono. Il mio rancore è fatto di una pietra migliore.",
		"{other}. Mph.",
	},
	["race.dwarf.relation_player.w08.004"] = {
		"{other}. Sarò cortese, e terrò una mano sullo zaino come i minatori tengono un orecchio sulle travi.",
		"Ecco {other}. Un nano fiuta l'aria cattiva in una galleria. E qualcosa lo sto fiutando adesso.",
	},
	["race.dwarf.relation_player.w08.005"] = {
		"{other}. Qualunque cosa faccia questa persona, io la farò più pesante, più a lungo e lamentandomi di meno.",
		"Ecco {other}. Un rivale è una cote: duro con te, ma buono per il filo.",
		"{other}. Bene. Maniche su.",
	},
	["race.dwarf.relation_player.w08.006"] = {
		"{other}. Abbiamo tenuto la stessa fila con i guai che ci venivano addosso. Tra i nani, questo ti rende quasi parente.",
		"Ecco {other}, che ha combattuto al mio fianco. Dopo una cosa così, a un nano non serve una seconda presentazione.",
	},
	["race.dwarf.relation_player.w08.007"] = {
		"{other}! Ne è passato di tempo. Abbastanza per esaurire una vena e trovarne un'altra.",
		"Ecco {other}, dopo tanto tempo. I nani sono pazienti con le assenze. Quasi sempre.",
	},
	["race.dwarf.relation_player.w08.008"] = {
		"{other}! Sangue della montagna, e per giunta una persona amica. Ci servirà un tavolo: c'è da recuperare.",
		"Ecco {other}. Due nani che si incontrano lontano da Ironforge: è un ritorno a casa, qualunque sia la distanza.",
		"{other}. Stessa montagna, stessa testardaggine. Fa piacere.",
	},
	["race.dwarf.relation_player.w08.009"] = {
		"{other}. Abbiamo già fatto scambi. Mi ricordo il peso di ogni moneta, come qualunque nano.",
		"Ecco {other}. Commercio onesto, se ricordo bene. Da allora ho ricontrollato quei conti, e tornano ancora.",
	},
	["race.dwarf.relation_player.w08.010"] = {
		"{other}. Certe liti fanno presa come la malta. Questa ha fatto presa da un pezzo, e solo un martello la smuoverebbe.",
		"Ecco {other}. La Guerra dei Tre Martelli è finita, dicono i vecchi. Non tutte le faide ne hanno avuto notizia.",
		"{other}. Calma, adesso.",
	},
]==])

NS:RegisterContextTexts("race:dwarf", "itIT", "base_context", [==[
	["race.dwarf.npc_meet.001"] = {
		"La prima cosa che guardo in una locanda è la porta della cantina. Con una buona cantina, il resto si perdona da sé.",
		"Una locanda vale quanto i suoi barili. Vediamo che cosa tiene giù in cantina chi sta al banco.",
	},
	["race.dwarf.npc_meet.002"] = {
		"Prima la fattura, poi i prezzi. Un nano non compra mai al contrario.",
		"Diamo un'occhiata alla merce. I prezzi sono chiacchiere; il buon lavoro non ne ha bisogno.",
	},
	["race.dwarf.other_action.001"] = {
		"Un gruppo? Ci sto. Ogni spedizione ha bisogno di qualcuno che distingua la roccia dalla robaccia.",
		"Sì, vengo anch'io. Un nano nel gruppo è come una buona lampada in miniera.",
	},
	["race.dwarf.npc_meet.w02.01"] = {
		"Un banchiere. La mia gente si fida di due cose: le cripte di pietra e i propri conti. Vediamo come conta questo qui.",
		"Oro custodito nel caveau di un altro. Ogni nano conosce quel prurito: vorresti scendere a controllarlo di persona.",
		"Un caveau e qualcuno che lo custodisce. Bene. Conterò comunque tutto due volte, come si deve per un nano.",
	},
	["race.dwarf.other_action.w02.01"] = {
		"Un duello? Volentieri. Picchia pure quanto vuoi: alla pietra serve un po' per accorgersene.",
		"Un incontro per sport? Ci sto. Solo, dopo non andare a piangere dall'oste.",
	},
	["race.dwarf.npc_meet.w08.001"] = {
		"Quello che c'è alla spina, ma niente roba annacquata. Me ne accorgo, sai. Un nano se ne accorge sempre.",
		"Versami la più scura che hai. Se vedo il fondo del boccale, non è birra: è una diceria.",
		"Qualcosa di scuro e corposo, nel boccale più grande dello scaffale. L'acqua della strada era leggera come un pettegolezzo.",
	},
	["race.dwarf.npc_meet.w08.002"] = {
		"Travi basse, muri spessi, un fuoco che qualcuno ha alimentato tutto il giorno. Certe locande sono quasi una grotta, e per me è un complimento.",
		"Una panca accanto al focolare e la schiena contro una buona pietra. Lontano da Ironforge, più vicino a casa di così non si arriva.",
		"Caldo, raccolto, un po' fumoso. Mettici una forgia in un angolo e non me ne andrei più.",
	},
	["race.dwarf.npc_meet.w08.003"] = {
		"Tre parole e un boccale posato di botto. Chi sta al banco qui, a Kharanos sarebbe di casa.",
		"Niente sorrisi, niente chiacchiere, misura onesta. Metà degli osti sotto la montagna parlano proprio così, e mi piacciono tutti.",
	},
	["race.dwarf.npc_meet.w08.004"] = {
		"Gente nostra dietro il banco! Allora non devo spiegare che cosa intendo per una schiuma come si deve.",
		"Qualcuno della mia gente a mandare avanti la casa. Bene. Versa come verseresti a casa, e io pagherò come si paga a casa.",
		"Ah, gente della montagna dietro il banco. Non è che lì dietro si nasconde un barile di Dun Morogh, per caso?",
	},
	["race.dwarf.npc_meet.w08.005"] = {
		"Prima lo picchietto, poi lo soppeso, poi ascolto. Solo dopo chiedo il prezzo.",
		"Ribattini, cuciture, la tempra del metallo. Il mercante può parlare tutto il giorno; è la merce che deve parlare a me.",
		"Fammelo girare tra le mani. La mia gente riconosce una saldatura fatta male dal suono che fa quando ci bussi sopra.",
	},
	["race.dwarf.npc_meet.w08.006"] = {
		"Tra gli umani sarà anche un prezzo giusto. Tra i nani è appena l'inizio della trattativa.",
		"Ti do la metà, più una storia sulle miniere. Credimi, la storia vale l'altra metà.",
	},
	["race.dwarf.npc_meet.w08.007"] = {
		"Una bottega gnomesca. Da quando Gnomeregan è caduta, vendono come costruiscono: in fretta, con ingegno, e con un filo di entusiasmo di troppo.",
		"Merce gnomesca. Ormai mezza Ironforge va avanti grazie ai loro marchingegni, e l'altra metà finge di no.",
		"Gli gnomi hanno perso la loro città ma non il loro ingegno. Qualcosa comprerò, non fosse che per tenere in piedi una buona bottega.",
	},
	["race.dwarf.npc_meet.w08.008"] = {
		"Si va a lezione. I vecchi scalpellini dicono che un mestiere si impara come si taglia la pietra: piano, seguendo la vena, mai contro.",
		"Lezioni. Un nano impara con testardaggine, cioè una volta sola, e per sempre.",
		"Insegnami bene e non ci sarà bisogno di ripetermelo. Lenti a imparare, più lenti ancora a dimenticare: così è la mia gente.",
	},
	["race.dwarf.npc_meet.w08.009"] = {
		"Abbaia pure. I nani parlano sopra le incudini tutto il giorno: un maestro che urla mi sembra solo casa.",
		"Poche parole, molto martello. Sotto la montagna si insegna così, e mi va benissimo.",
	},
	["race.dwarf.npc_meet.w08.010"] = {
		"Lassù, con niente sotto gli stivali se non il vento. Un nano sta sotto la montagna, non sopra. Però si fa prima.",
		"Volare. Io e il mio stomaco abbiamo un patto: lui sta zitto fino all'atterraggio, e io dopo gli offro qualcosa di sostanzioso.",
		"I Wildhammer il cielo lo trattano come una sala di casa loro. Noialtri ci aggrappiamo alla sella e contiamo le cime.",
	},
	["race.dwarf.npc_meet.w08.011"] = {
		"Un grifone, e gente della montagna a badarci. Bene. Di' alla bestia che peso più di quanto sembri, e che la mia testardaggine pesa il doppio.",
		"Gente della montagna al posatoio. Scegli per me un grifone con la schiena forte e la memoria corta.",
	},
	["race.dwarf.npc_meet.w08.012"] = {
		"Vorrei vedere la serratura. Non aprirla, bada, solo guardarla. A un nano piace sapere chi ha fatto il lavoro in ferro.",
		"Tienimi la roba all'asciutto, e il minerale separato dall'oro. Quei due non vanno d'accordo.",
	},
	["race.dwarf.npc_meet.w08.013"] = {
		"Parla chiaro e ti risponderò chiaro. La parola di un nano è corta, ma regge il peso.",
		"Avanti, sputa il rospo. Se servono braccia forti e una testa dura, hai trovato la gente giusta.",
		"Guai, eh? Mettili sul tavolo. Li esamineremo come un minatore esamina una crepa.",
	},
	["race.dwarf.npc_meet.w08.014"] = {
		"Gente nostra che chiede aiuto. A questo non si dice di no. Non se vuoi bere a Ironforge a testa alta.",
		"Quando un nano chiede una mano, è perché le sue due sono già piene. Ascolto.",
	},
	["race.dwarf.npc_meet.w08.015"] = {
		"Gli umani e i loro guai, sempre di corsa. Sarà quel che succede a un popolo con settant'anni scarsi a disposizione.",
		"Gli umani chiedono aiuto come se il mondo dovesse finire prima di cena. A dire il vero, ogni tanto c'è andato vicino.",
	},
	["race.dwarf.npc_meet.w08.016"] = {
		"Che allegria! Attenzione, il buonumore è contagioso, e io contratto meglio quando sono di cattivo umore.",
		"Sorridi pure. Un nano sa sorridere e contare nello stesso momento: ci alleniamo ai matrimoni.",
	},
	["race.dwarf.npc_meet.w08.017"] = {
		"Una locanda elfica. Le stanze saranno ariose e la birra sarà... be'. Restiamo educati sulla birra.",
		"Ospitalità degli elfi della notte: voci sommesse, finestre aperte, e nemmeno un barile decente in vista. Me la caverò.",
		"Gli elfi sono ospiti gentili. Vorrei solo che imparassero a fare un soffitto da cui un nano non veda il cielo.",
	},
	["race.dwarf.npc_meet.w08.018"] = {
		"ride insieme a {other} e cala un pugno largo sul banco, abbastanza forte da far tintinnare i boccali.",
		"risponde al sorriso dietro il banco con una risata nanica profonda, che riempie la sala fino alle travi.",
	},
	["race.dwarf.npc_meet.w08.019"] = {
		"Qui si ama il denaro quasi quanto lo ama un nano. Quasi. Vediamo chi cede per primo.",
		"Un mercante con gli occhi da avaro. Sotto la montagna lo chiameremmo un commercio rispettabile.",
		"Prezzi affilati e un sorriso ancora più affilato. Mi sta bene: so fissare una moneta a occhi stretti quanto qualsiasi goblin.",
	},
	["race.dwarf.npc_meet.w08.020"] = {
		"Non c'è bisogno di tutti questi inchini. Sono {g:un nano|una nana}, non {g:un duca|una duchessa}. Dimmi cosa non va.",
		"Belle parole. Preferirei una mappa semplice e una risposta semplice, se per te è lo stesso.",
	},
	["race.dwarf.npc_meet.w08.021"] = {
		"Gente della montagna alla cassaforte. Bene. L'oro dorme meglio se lo custodisce qualcuno che capisce la pietra.",
		"Uno dei nostri a custodire i forzieri. Un pensiero in meno per cui restare {g:sveglio|sveglia}.",
	},
	["race.dwarf.npc_meet.w08.022"] = {
		"Chi insegna viene dalla montagna. Mostrami come si fa a Ironforge, e non ti farò fare brutta figura.",
		"Insegnami come si insegna a casa: duro, semplice, e due volte se sono {g:duro|dura} di comprendonio.",
	},
	["race.dwarf.other_action.w08.001"] = {
		"Uno scambio, eh? Fammelo vedere alla luce buona. Il minerale non lo compro sulla parola.",
		"Sì, trattiamo. Peso onesto da tutte e due le parti, e niente musi dopo.",
		"Uno scambio? Volentieri. Bada però che un nano pesa le monete prima con gli occhi e poi con la bilancia.",
	},
	["race.dwarf.other_action.w08.002"] = {
		"Preso in carico, dunque. Quando un nano si carica un peso, mollarlo a metà strada è una vergogna da cui non ci si riprende.",
		"Un altro lavoro. Bene. Sotto la montagna le mani in mano non sono mai state ben viste.",
		"D'accordo, ora è affar mio. Lo seguirò come una vena di ferro: fino in fondo, o finché la roccia non dice altrimenti.",
	},
	["race.dwarf.other_action.w08.003"] = {
		"risponde al gesto alzando un boccale immaginario, e lo vuota fino in fondo con grande cerimonia.",
		"ricambia il gesto con un cenno largo e un pollice alzato capace di spaccare una noce.",
		"alza in risposta una mano larga, col palmo in fuori, come un minatore che segnala via libera lungo la galleria.",
	},
	["race.dwarf.other_action.w08.004"] = {
		"Uno scontro tra amici! Colpisci forte, lo prenderò come un complimento. I nani si ammaccano, non si crepano.",
		"Ah! Andata. E quando sarà finita, racconterò a tutta la taverna che c'è mancato poco.",
		"Tra amici ci si allena meglio. Occhio alle ginocchia: sono {g:basso|bassa} per un motivo.",
	},
	["race.dwarf.other_action.w08.005"] = {
		"Gli gnomi chiamano, i nani rispondono. Com'è giusto. Tu pensi, io mi metto davanti.",
		"Sì, vengo. Gnomi e nani: stessa montagna, stesso tram. Fai strada.",
	},
]==])

NS:RegisterContextTexts("race:dwarf", "itIT", "base_world", [==[
	["race.dwarf.journey.001"] = {
		"I Granmartello sono nati per questo. Io sono {g:nato|nata} per avere un pavimento sotto gli stivali.",
		"Tieniti stretto, {g:nano|nana}. La terra è ancora laggiù: solo, non ha fretta di riprenderti.",
		"Pietra sotto, vento tutt'intorno, e in mezzo niente se non cinghie e speranza.",
	},
	["race.dwarf.quest_complete.001"] = {
		"Finito. Forse non bello, ma solido. Un nano preferisce sempre il solido.",
		"Lavoro concluso. Ci metterei sopra il mio marchio, se ne avessi uno.",
		"Ogni incarico è un pezzo di lavoro. Questo reggerà.",
	},
	["race.dwarf.quest_complete.002"] = {
		"Fatto! Se mai la Lega degli Esploratori chiedesse, questa la voglio messa per iscritto come si deve.",
		"Un'altra storia per il focolare di casa. Crescerà un poco ogni volta che la racconto.",
		"Finito. Qualcuno chiami un cronista: la mia memoria migliora a ogni racconto.",
	},
	["race.dwarf.quest_complete.003"] = {
		"si spolvera le mani con due colpi decisi, come un minatore a fine turno.",
		"fa un cenno breve e soddisfatto e mette via la faccenda, come un fabbro che appende un attrezzo finito.",
		"rotea le spalle come chi ha appena posato una gerla piena di pietre.",
	},
	["race.dwarf.quest_progress.001"] = {
		"Un altro carrello di minerale su per il pozzo. Laggiù ce n'è ancora parecchio, beninteso.",
		"Si avanza, pietra dopo pietra. Nemmeno le sale di Forgiardente sono state scavate in un pomeriggio.",
	},
	["race.dwarf.journey.w02.01"] = {
		"Giù, e la terra resta dov'è. È tutta qui la mia opinione sul volare.",
		"Di nuovo terra solida. Il volo è roba da uccelli e da sciocchi, e oggi sono {g:stato|stata} entrambe le cose.",
	},
	["race.dwarf.journey.w08.001"] = {
		"La terra lascia andare i miei stivali. Fra un nano e la terra c'è un patto, e questo lo rompe.",
		"Su. Ogni istinto che ho grida che la roccia deve stare proprio sotto di me, non tanto più in basso.",
		"Ancora una volta senza terra sotto. Conto le cinghie, poi le riconto, poi fingo di non contarle.",
	},
	["race.dwarf.journey.w08.002"] = {
		"stringe la sella con entrambe le mani e tiene gli occhi fissi davanti a sé, la mascella serrata come un portone chiuso.",
		"si sistema in sella con la cupa pazienza di un nano che ha deciso di non guardare giù.",
		"si tiene forte mentre la terra si allontana, borbottando qualcosa che potrebbe essere una preghiera o un elenco di lamentele.",
	},
	["race.dwarf.journey.w08.003"] = {
		"Calma, bestia. Nessuno dei due vuole scoprire quanto pesa un nano da quassù.",
		"Si parte. Se scendo prima del tempo, dite che è stata colpa del volo, non mia.",
		"Vola dritto, e all'osteria dirò solo cose belle di te.",
	},
	["race.dwarf.journey.w08.004"] = {
		"Da quassù la terra sembra intatta, ogni collina intera e mai scavata. Un nano non può fare a meno di contare cosa c'è sotto.",
		"Il mondo visto dall'alto è tutto superficie e niente profondità. Io la so più lunga: so cosa tengono le colline là sotto.",
	},
	["race.dwarf.journey.w08.005"] = {
		"Chi per primo ha legato un nano a una bestia volante doveva aver perso una scommessa. Vorrei scambiarci due parole.",
		"Lascio volare la bestia. Il mio compito è tenermi forte e pensare alle cantine.",
	},
	["race.dwarf.journey.w08.006"] = {
		"Di nuovo terra sotto gli stivali. Le ginocchia stanno dicendo al resto di me che non lo rifaremo mai più. Mentono, ma è un pensiero gentile.",
		"Giù. La terra si riprende il mio peso senza una parola, come se non l'avessi mai lasciata.",
		"Su terreno solido. Ogni osso di un nano tira un sospiro nello stesso istante, quando torna la terra.",
	},
	["race.dwarf.journey.w08.007"] = {
		"scivola giù dalla sella e batte forte i piedi, due volte, come per assicurarsi che il terreno non si sia ammorbidito nel frattempo.",
		"scende, fa ruotare le spalle e dà una pacca alla cosa solida più vicina, con un sollievo che non nasconde.",
		"tocca terra, controlla ogni fibbia e ogni cinghia con il sospetto dell'artigiano, e solo allora molla la presa.",
	},
	["race.dwarf.journey.w08.008"] = {
		"Grazie, bestia. Voli bene, e spero di non rivederti mai più, fino alla prossima volta.",
		"Giù. Qualcuno mi trovi uno sgabello e un boccale, in quest'ordine o nell'altro.",
		"Finalmente giù. La prossima volta prendo la strada lunga, vesciche comprese.",
	},
	["race.dwarf.journey.w08.009"] = {
		"I Wildhammer la chiamerebbero un piacevole saltello. I Wildhammer hanno qualcosa di allentato fra le orecchie.",
		"I Wildhammer vivono così ogni giorno, aria nelle trecce e niente sotto i piedi. Parenti o no, non li capisco.",
	},
	["race.dwarf.quest_complete.w08.001"] = {
		"Fatto, e fatto come si deve. Segnate un giro sul mio conto alla Thunderbrew: la sete me la sono guadagnata.",
		"Ecco il tuo lavoro, finito. Adesso indicami il barile più vicino, prima che la gola mi diventi ghiaia.",
		"Finito. La mia sete ha aspettato buona buona per tutto il tempo, e adesso vuole la sua paga anche lei.",
	},
	["race.dwarf.quest_complete.w08.002"] = {
		"I muratori di Ironforge danno un colpetto alla pietra prima di posarla, per sentire se suona giusta. Questa l'ho battuta. Suonava.",
		"A Ironforge nessuno posa un blocco prima di averci bussato sopra e aver ascoltato. Ho bussato, ho ascoltato, ed è al suo posto.",
	},
	["race.dwarf.quest_complete.w08.003"] = {
		"fa un cenno deciso e si batte il pugno sul petto, come chi bussa su un muro solido per sentire che regge.",
		"infila i pollici nella cintura e dondola sui talloni, con l'aria di un birraio che assaggia una cotta venuta bene.",
	},
	["race.dwarf.quest_complete.w08.004"] = {
		"Tutto finito, e senza che esplodesse un solo aggeggio gnomesco. Qualcuno si segni la data.",
		"Finito, e niente ha preso fuoco. Un ingegnere gnomo la chiamerebbe una giornata deludente.",
	},
	["race.dwarf.quest_complete.w08.005"] = {
		"Ironforge ha aperto le porte a un popolo intero quando Gnomeregan è andata perduta. In confronto un incarico così è niente, ma l'abitudine è la stessa.",
		"Quando gli gnomi hanno perso la loro città, Ironforge ha fatto posto a tutti. Dare una mano col guaio di qualcuno è la stessa cosa, solo più piccola.",
	},
	["race.dwarf.quest_complete.w08.006"] = {
		"Un'altra pietra nel muro del nome dei nani! Piccola, d'accordo, ma regge!",
		"Che si racconti in giro: {g:un nano|una nana} l'ha portato a termine, fino all'ultimo chiodo!",
		"Khaz Modan alleva gente che le cose le finisce. Eccone la prova, firmata e sigillata!",
	},
	["race.dwarf.quest_complete.w08.007"] = {
		"Fatto, e le gambe mi riferiscono ogni collina, una per una. I nani sono fatti per le gallerie, non per tutto questo saliscendi.",
		"Finito. Gambe corte e strade lunghe: chiunque abbia dato forma ai nani non aveva previsto tanto camminare.",
	},
	["race.dwarf.quest_complete.w08.008"] = {
		"Non ringraziarmi, pagami. Poi ringrazia pure, se ti va ancora.",
		"Prima le monete, poi le belle parole, e la birra per ultima. È l'ordine giusto.",
		"Il discorso tienilo per la taverna. Ascolto meglio con un boccale in pugno.",
	},
	["race.dwarf.quest_complete.w08.009"] = {
		"I cronisti di Ironforge raccontano che un tempo tre clan dilaniarono la montagna per un trono. {g:Un nano|Una nana} che finisce un lavoro onesto per altra gente è una storia migliore.",
		"La Guerra dei Tre Martelli, la chiamano le cronache: nani contro nani per decidere chi dovesse regnare. Preferirei essere {g:ricordato|ricordata} per lavori come questo.",
	},
	["race.dwarf.quest_complete.w08.010"] = {
		"dà una pacca al borsello alla cintura dove ora sta la ricompensa, come un minatore che batte la mano su un carrello pieno di minerale buono.",
		"soppesa la ricompensa in una mano larga, emette un grugnito che potrebbe essere approvazione, e la mette via.",
		"ripone la ricompensa con la cura di un gioielliere che impacchetta pietre grezze.",
	},
	["race.dwarf.quest_complete.w08.011"] = {
		"Finito! Qualcuno a Kharanos mi deve una scura, solo che ancora non lo sa.",
		"Tutto fatto. I birrai di Dun Morogh non c'entrano niente, ma i miei soldi se li prenderanno comunque loro.",
	},
	["race.dwarf.quest_complete.w08.012"] = {
		"Minerale grezzo dentro, ferro buono fuori. Un incarico è come una fusione: quasi tutto è calore e pazienza, il resto è sapere quando smettere.",
		"Come una colata alla forgia: per un bel pezzo sembrava solo scoria, e poi è venuta fuori pulita.",
		"Il buon lavoro è come il buon minerale: non lo riconosci finché non è passato dal fuoco. Questo ne è uscito.",
	},
	["race.dwarf.quest_complete.w08.013"] = {
		"Felice di dare una mano. Se mai passi da Ironforge, chiedi di un nano con la polvere sugli stivali. Così restringi il campo a tutti quanti.",
		"Un piacere darti una mano. Cercami a Ironforge, prima o poi, e ti mostro dove si nasconde la birra buona.",
	},
	["race.dwarf.quest_complete.w08.014"] = {
		"Ovunque si faccia il lavoro, conta per la montagna. È quello che mi ripeto, almeno.",
		"Vicina o lontana che sia Ironforge, qualcuno sotto tutta quella pietra annuirebbe davanti a questo. Mi basta.",
		"La montagna non lo vede, ma approverebbe. È così che misuro le cose.",
	},
	["race.dwarf.quest_complete.w08.015"] = {
		"Finito. Ci è voluto più del dovuto, ma meno di quanto ci avrebbe messo un elfo.",
		"Sistemato. Un umano ci vorrebbe una canzone sopra. Uno gnomo, un diagramma. A me basta la cena.",
	},
	["race.dwarf.quest_complete.w08.016"] = {
		"Una promessa mantenuta è una pietra che non si sposta. Mettine insieme abbastanza e hai qualcosa a cui la gente può appoggiarsi.",
		"Parola data, parola mantenuta. Per la gente semplice di Dun Morogh, è tutta qui la legge dei nani.",
		"Avevo detto che l'avrei fatto, ed è fatto. La pietra non mercanteggia, e nemmeno dovrebbe farlo la parola di un nano.",
	},
	["race.dwarf.quest_complete.w08.017"] = {
		"lascia andare un lungo respiro dal naso, di quelli che un nano tiene da parte per la fine di una lunga fatica.",
		"si stira finché la schiena non dà uno schiocco sonoro, e la cosa sembra dare una gran soddisfazione.",
		"pianta i pugni sui fianchi e squadra la faccenda conclusa come un caposquadra a fine turno.",
	},
	["race.dwarf.quest_complete.w08.018"] = {
		"Sistemato. Se si allenta di nuovo, mandate a chiamare un nano.",
		"Questo regge. L'ho fatto alla maniera di Ironforge: semplice, pesante, e fatto per durare.",
	},
	["race.dwarf.quest_complete.w08.019"] = {
		"L'Explorers' League scava mezzo mondo per chiedersi da dove vengono i nani. Io una risposta non ce l'ho, ma so cosa fanno i nani: finiscono il lavoro.",
		"Forse i Titani ci hanno plasmati nella pietra, come sospetta l'Explorers' League. Se è così, l'hanno fatto perché portassimo a termine le cose.",
	},
	["race.dwarf.quest_complete.w08.020"] = {
		"Un piacere lavorare con te. Se ti serve ancora un paio di mani testarde, sai che tipo cercare.",
		"È stato un piacere. La prossima volta che hai un problema troppo pesante da spostare, cerca qualcuno basso e irragionevole.",
		"Bene che sia sistemato. Se il guaio torna a farsi vivo, sai dove trovare un nano: di solito vicino alla birra.",
	},
	["race.dwarf.quest_complete.w08.021"] = {
		"Finalmente fatto. La pietra è onesta: ti dice chiaro dove si spaccherà. Certe commissioni avrebbero da imparare.",
		"Finito. Sottoterra è tutto più semplice; in mezzo agli altri anche una commissione ha curve e gallerie laterali.",
	},
	["race.dwarf.quest_complete.w08.022"] = {
		"Se re Magni chiede di me, ditegli che mi tengo {g:occupato|occupata} e che il nome lo tengo pulito.",
		"Un'altra buona parola per Ironforge. Magni non lo saprà mai, ma è guadagnata lo stesso.",
	},
	["race.dwarf.quest_complete.w08.023"] = {
		"I nani hanno gettato il Thandol Span su una gola in cui la maggior parte della gente non osa nemmeno guardare. In confronto questo era un ponticello, ma l'ho attraversato.",
		"Chi ha innalzato il Thandol Span non si è fermato a metà perché il salto era profondo. Nemmeno io.",
	},
	["race.dwarf.quest_complete.w08.024"] = {
		"Fatto! Nemmeno un ariete di Dun Morogh ci sarebbe passato attraverso più in fretta, a testate.",
		"Finito, e quasi senza abbassare la testa. Gli arieti di Dun Morogh sarebbero fieri.",
	},
	["race.dwarf.quest_complete.w08.025"] = {
		"I Wildhammer l'avrebbero fatto in groppa a un grifone, e dopo ci avrebbero cantato sopra. La gente di Ironforge cammina, brontola, e arriva lo stesso.",
		"Un Wildhammer sarebbe arrivato in volo, avrebbe finito con un urlo e sarebbe ripartito. Ironforge le cose le fa a piedi, e per bene.",
	},
	["race.dwarf.quest_complete.w08.026"] = {
		"Per il martello e l'incudine, è fatta.",
		"Battuto, sagomato e temprato. Avanti il prossimo!",
		"Forgiato e rifinito. Qual è il prossimo pezzo sul banco?",
	},
	["race.dwarf.quest_complete.w08.027"] = {
		"socchiude un occhio e squadra il lavoro finito come un muratore che traguarda un muro in cerca della minima pendenza, e pare non trovarne.",
		"fa una breve risata dal naso e si scuote la polvere {g:dalla barba|dalle trecce}.",
	},
	["race.dwarf.quest_progress.w08.001"] = {
		"Una parte è fatta. Il resto è ancora sepolto da qualche parte, e i nani sanno scavare.",
		"A metà del filone. Avanti a picconare.",
		"Si va avanti. Non abbastanza per fermarsi a bere, ma abbastanza per pensarci.",
	},
	["race.dwarf.quest_progress.w08.002"] = {
		"Ecco tutto! Si torna indietro, e qualcuno farebbe bene a mettere su il bollitore. O a spillare il barile.",
		"Tutto quanto, raccolto e contato due volte. È ora di riscuotere.",
		"Qui ho finito. Ora la strada del ritorno, che per le gambe corte è sempre più lunga.",
	},
	["race.dwarf.quest_progress.w08.003"] = {
		"si ferma a contare sulle dita grosse quel che è fatto e quel che no, e grugnisce davanti al secondo numero.",
		"guarda il lavoro che resta come un minatore squadra la roccia ancora da sgomberare, poi rotea le spalle.",
		"borbotta un conto a mezza voce, nel modo asciutto di un nano che fa l'inventario.",
	},
	["race.dwarf.reputation_change.w08.001"] = {
		"Mi stimano un po' di più, adesso. Un buon nome è come una buona muratura: lento da tirare su, e ancora più lento a crollare, se è costruito bene.",
		"Un po' più di fiducia guadagnata. I nani si tengono un rancore per secoli; mi piace pensare che tengano un'amicizia altrettanto a lungo.",
		"Il mio nome suona meglio alle loro orecchie, adesso. A Ironforge direbbero che il metallo è stato saggiato e suona sano.",
	},
	["race.dwarf.rest_enter.w08.001"] = {
		"Un posto per riposare. Prima scopro chi versa da bere, poi se versa onestamente.",
		"Finalmente riposo. Gli stivali possono uscire, e le opinioni pure.",
		"Un posto dove sedersi e niente da combattere. Un nano chiede poco: una panca, un boccale, un muro alle spalle.",
	},
	["race.dwarf.rest_enter.w08.002"] = {
		"appoggia la schiena a un muro solido, lo saggia con una spalla, e solo allora si concede di sedersi.",
		"si lascia cadere su una panca vicino al focolare, batte una volta sul tavolo per buona fortuna, e lascia andare la strada.",
		"slaccia lo zaino, lo posa dove un piede può raggiungerlo, e si sistema con un lungo sospiro roco.",
	},
	["race.dwarf.rest_enter.w08.003"] = {
		"Mura sicure e il chiasso degli altri. Un nano riposa meglio con un po' di baccano intorno, come una forgia che lavora oltre il muro.",
		"Finalmente un posto dove posare le ossa. I nani hanno dormito sulla nuda roccia chiamandola comoda: questo andrà benissimo.",
	},
]==])

NS:RegisterContextTexts("race:dwarf", "itIT", "base_dialogues", [==[
	["race.dwarf.npcd_flightmaster_bye.w08.001"] = {
		"Su e via, allora. Tornerai con i piedi sulla terra prima di accorgertene: lo so che ci conti.",
		"Tieniti forte e pensa alla pietra. Presto ne avrai di nuovo sotto i piedi.",
	},
	["race.dwarf.npcd_flightmaster_open.w08.001"] = {
		"Monta su. I Wildhammer volano per piacere, così mi dicono; gli altri nani che conosco volano per lo più a occhi chiusi.",
		"Su, in sella. Ho portato in volo un sacco di nani, e ognuno ha baciato la terra all'arrivo. Fai pure anche tu.",
	},
	["race.dwarf.npcd_flightmaster_route.w08.001"] = {
		"Abbastanza lungo da farti rimpiangere la terra, troppo breve per fartene venire paura. Tieni il peso basso in sella: hai il fisico giusto.",
		"Ventoso, alto, e finito prima di quanto ti piacerebbe ammettere. I nani stanno bene in sella; è guardare giù che non sopportano.",
	},
	["race.dwarf.npcd_guard_bye.w08.001"] = {
		"Mi raccomando: se in taverna nasce una discussione, per una volta lascia che la finisca qualcun altro.",
		"Là fuori sta' alla larga dalle liti da taverna: un nano che ne vince una paga comunque le panche.",
	},
	["race.dwarf.npcd_guard_danger.w08.001"] = {
		"Voi nani entrate nelle grotte che noi altri giriamo alla larga. Là fuori, in certe grotte c'è roba che esce a cercarti. Tienilo a mente.",
		"Un nano vuole sempre vedere cosa c'è sotto la collina. D'accordo, ma porta una luce e qualcuno con te, e torna su.",
	},
	["race.dwarf.npcd_guard_directions.w08.001"] = {
		"Tu troveresti l'uscita da una miniera con la lanterna spenta. Conta le svolte allo stesso modo e te la caverai.",
		"Fa' come i nani sottoterra: una mano sulla parete e ogni svolta a memoria. Le strade sono solo gallerie senza soffitto.",
		"Mi dicono che i nani non si perdono mai: fanno solo il giro lungo apposta. Fallo anche tu, e chiedi strada facendo.",
	},
	["race.dwarf.npcd_guard_open.w08.001"] = {
		"{g:Un nano|Una nana}. Bene. Voi non cominciate mai la rissa, anche se ve ne ho viste finire parecchie.",
		"Piedi saldi e lenti a sguainare: della tua gente non ho da lamentarmi. Che ti serve?",
		"Ah, gente di montagna. Parla pure: gli affari dei nani li ascolto più volentieri di tanti altri.",
	},
	["race.dwarf.npcd_innkeeper_bye.w08.001"] = {
		"Bada a te. Se per strada finisce la birra, sai dove stanno i barili.",
		"Torna con una storia che valga un giro: i nani ne hanno sempre una.",
		"Torna con calma: la panca si terrà l'ammaccatura che le hai lasciato.",
	},
	["race.dwarf.npcd_innkeeper_news.w08.001"] = {
		"Da chi scava arriva voce che la Explorers' League ha squadre in ogni angolo del mondo. Per la tua gente non c'è mai una settimana noiosa.",
		"I viaggiatori continuano a chiedere della Explorers' League: pare che non ci sia buca al mondo senza un nano sul fondo.",
		"Ai miei tavoli si torna a parlare della Explorers' League, che dissotterra rovine che nessun altro toccherebbe. A voi nani piace proprio una domanda sotto un sasso.",
	},
	["race.dwarf.npcd_innkeeper_open.w08.001"] = {
		"Prima la birra, immagino, e le domande dopo. Voi nani non sbagliate mai l'ordine.",
		"Siedi, siedi. Ti spillo la scura prima che tu la chieda: far chiedere un nano vuol dire farlo aspettare.",
	},
	["race.dwarf.npcd_innkeeper_open.w08.002"] = {
		"Occhio allo sgabello: l'ultimo che ho prestato a un nano mi è tornato con le gambe un dito più corte. Che ti porto?",
		"Entra e scrollati di dosso la strada. I nani se ne portano sempre dietro mezza, attaccata agli stivali.",
	},
	["race.dwarf.npcd_innkeeper_rest.w08.001"] = {
		"In fondo c'è una stanza col soffitto basso e i muri spessi. I nani ci dormono benissimo; gli altri la chiamano ripostiglio.",
		"Prendi la stanzetta col muro di pietra. Tiene il caldo e non scricchiola, e alla tua gente piace un muro che sta fermo.",
	},
	["race.dwarf.npcd_innkeeper_sit.w08.001"] = {
		"Bene, siediti. {g:Un nano|Una nana} che si riposa è una cosa che calma tutta la sala.",
		"Ecco, così va meglio. Niente zittisce una sala come qualcuno della tua gente che ha deciso di piantarsi lì.",
	},
	["race.dwarf.npcd_innkeeper_thanks.w08.001"] = {
		"Un grazie da {g:un nano|una nana}. Me lo incido sul muro: non capita spesso.",
		"Ah! Un nano non ringrazia alla leggera. Lo prendo e lo tengo vicino alla cassa.",
	},
	["race.dwarf.npcd_merchant_bye.w08.001"] = {
		"Buoni affari. La moneta dei nani suona sempre giusta sul banco.",
		"Arrivederci. Se quella fibbia cede, riportala e mi mangio il grembiule; ma non cederà, e lo sai.",
		"Attenzione al gradino. E se qualcuno chiede, di' che {g:un nano|una nana} non ha trovato niente da brontolare: vale più di un'insegna.",
	},
	["race.dwarf.npcd_merchant_news.w08.001"] = {
		"Il minerale è rincarato, a sentire i carrettieri. Tu lo saprai meglio di me: metà esce comunque dalle miniere dei nani.",
		"I prezzi del metallo salgono, mi dicono. Chiedi il perché a un nano e ti becchi un'ora di pozzi e gallerie, quindi non lo chiedo.",
	},
	["race.dwarf.npcd_merchant_open.w08.001"] = {
		"{g:Un nano|Una nana} al mio banco. Bene: guarderai le cuciture prima del prezzo, e a me un compratore così piace.",
		"Avanti, battilo, soppesalo, strizzaci gli occhi sopra. Lo so che un nano non compra niente prima di aver provato a romperlo.",
	},
	["race.dwarf.npcd_merchant_open.w08.002"] = {
		"Ah, stivali robusti e occhio fino! Entra: su questi scaffali non c'è niente che mi vergogni di mostrare {g:a un nano|a una nana}.",
		"Avanti, avanti. Quelli della montagna pagano il giusto e trattano duro, e a me va benissimo così.",
	},
	["race.dwarf.npcd_merchant_thanks.w08.001"] = {
		"Gentile da parte tua. Il grazie di un nano di solito arriva con una lamentela attaccata: oggi mi è andata bene.",
		"Senza brontolare? Allora quel grazie me lo prendo volentieri, e lo racconto in giro.",
	},
	["race.dwarf.npcd_merchant_wares.w08.001"] = {
		"Cuoio buono, acciaio onesto e borracce che non perdono. Niente che faccia storcere il naso a un nano, te lo prometto.",
		"Qui è tutto fatto per durare, che è l'unica cosa che un nano chiede. Il resto è solo colore.",
	},
	["race.dwarf.npcd_trainer_open.w08.001"] = {
		"Gente di montagna, eh? Bene: la testardaggine impara meglio dell'ingegno.",
		"Quando un nano comincia una cosa, non la molla più. Tienitelo stretto e andremo d'accordo.",
	},
]==])
