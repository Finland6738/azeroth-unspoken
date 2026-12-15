-- Italian texts of the regional pack kalimdor_zephras (SKY-1). The rules are in AzerothUnspoken_Kalimdor/Zephras.lua.
local AU = AzerothUnspoken

AU:RegisterRegionalTexts("zephrasisle", "itIT", "kalimdor_zephras", [==[
	["zep.muse.sky1.001"] = {
		"si ferma ben prima del punto in cui finisce l'erba e comincia il cielo, e si sporge a guardare lo stesso.",
		"volta il viso al vento per un momento, e aspetta di sapere se ha qualcosa da dire.",
	},
	["zep.muse.sky1.002"] = {
		"Qui stanno tutti comodi nel vento. Io mi tengo stretti la cintura, la borsa e quasi tutta la dignità.",
		"Meglio non chiedere che cosa tiene su l'isola. Se lo sapessero, avrebbero l'aria meno preoccupata.",
	},
	["zep.muse.sky1.003"] = {
		"Una volta sulle altre isole c'erano luci. Le cerco ancora, come si guarda la finestra di un vicino.",
		"I piloni stanno cedendo. Nessuno lo dice ad alta voce. Ci passiamo davanti solo un po' più piano.",
	},
	["zep.subzone_enter.sky1.001"] = {
		"{landmark}. Ecco cosa costruisce un popolo quando ha diecimila anni e nessun vicino.",
		"{landmark}. Persino le strade, qui, sembrano lasciare spazio al vento.",
	},
	["zep.zone.sky1.001"] = {
		"{zone}. Un'isola a cui manca soltanto il mare. Sotto c'è solo cielo.",
		"Dunque questa è {zone}. Cammino piano, e non saprei dire perché.",
	},
	["zep.zone.sky1.002"] = {
		"{zone}. Questi sentieri li farei a occhi chiusi. Vicino al bordo li tengo aperti.",
		"Casa. Il vento ha la stessa voce su ogni sentiero, e la riconoscerei ovunque.",
	},
	["zep.attack.w38.clash.001"] = {
		"Via dal prato!",
		"Fuori dall'orto!",
		"Fuori, e chiudi il cancello!",
	},
	["zep.attack.w38.clash.002"] = {
		"Sta' al passo!",
		"A te. Alla svelta!",
		"Più in fretta! Mi aspettano!",
	},
	["zep.attack.w38.clash.003"] = {
		"Per i vicini!",
		"Per ogni porta della mia via!",
		"Questo lo manda mia nonna!",
	},
	["zep.attack.w38.clash.004"] = {
		"Questa raccontala nelle cucine!",
		"E adesso spettegolino pure!",
	},
	["zep.attack.w38.clash.005"] = {
		"Lontano dalle porte!",
		"Da questa parte. Io!",
		"Di qua. Loro lasciali in pace!",
	},
	["zep.attack.w38.clash.006"] = {
		"Scusate il rumore, gente!",
		"Quasi finito! Tornate pure a fare la calza!",
	},
	["zep.attack.w38.clash.007"] = {
		"In basso. Poi di scatto.",
		"Tieni il ritmo. Tieni il posto.",
		"Lavoro pulito. Niente fretta.",
	},
	["zep.attack.w38.clash.008"] = {
		"Per chi vivrà qui dopo.",
		"Con calma. Ho casa sotto i piedi.",
	},
	["zep.attack.w38.clash.009"] = {
		"si muove per {g:primo|prima}, e di poco.",
		"non cede un palmo.",
		"fa una mossa sola, breve e secca, e ripianta i piedi.",
	},
	["zep.attack.w38.clash.010"] = {
		"chiede scusa all'isola in generale, e insiste.",
		"sibila una parola non adatta ai bambini.",
		"ci dà dentro come chi è in ritardo per la cena.",
	},
	["zep.attack.w38.clash.011"] = {
		"borbotta in darnassiano, tenendo il tempo.",
		"conta in darnassiano, a mezza voce, e si muove sull'ultimo numero.",
	},
	["zep.battle.w38.clash.001"] = {
		"Prima che bolla l'acqua lo sapranno in ogni cucina. Vedi di fare bella figura.",
		"L'isola è piccola. Le voci corrono.",
		"Qualunque cosa tu faccia adesso, lo verranno a sapere almeno tre zie.",
	},
	["zep.battle.w38.clash.002"] = {
		"Un'isola è piccola, per perderci uno scontro. Poi in quel punto ci passerebbero davanti tutti.",
		"Se perdo, il guaio resta davanti alla porta di qualcuno.",
	},
	["zep.battle.w38.clash.003"] = {
		"Su quest'isola ci sono delle aiuole. Stanne fuori.",
		"Calpesta un solo germoglio e smetto di essere cortese.",
		"Finisci a terra dove ti pare, ma non sulle verdure.",
	},
	["zep.battle.w38.clash.004"] = {
		"sposta il peso dal tallone alla punta, per sentire su che cosa poggia.",
		"calca forte uno stivale, aspetta, e solo allora si fida a posare l'altro.",
		"allarga le gambe di mezzo passo.",
	},
	["zep.battle.w38.clash.005"] = {
		"Lontano dalle case. Io e te, da questa parte, e nessun altro.",
		"Lascia in pace le porte di quest'isola. Te la vedi con me.",
	},
	["zep.battle.w38.clash.006"] = {
		"Qualcuno dovrebbe portarmi via a braccia, e con gli stivali addosso peso parecchio.",
		"Chi mi trovasse dovrebbe cercare aiuto per i piedi. Meglio risparmiargli la fatica.",
		"Peso troppo per diventare la commissione di qualcuno.",
	},
	["zep.battle.w38.clash.007"] = {
		"Mi aspettano altrove. Vediamo di sbrigarci.",
		"Avevo detto: «Faccio in un attimo». Per colpa tua diventa una bugia.",
		"Hai tempo finché non faccio tardi. Manca poco.",
	},
	["zep.battle.w38.clash.008"] = {
		"Ho promesso a qualcuno che avrei fatto attenzione. Ecco: da vicino, l'attenzione è questa.",
		"Ho dato la mia parola: {g:tutto intero|tutta intera}. Pensiamo a quello.",
	},
	["zep.battle.w38.clash.009"] = {
		"Piano! Qui c'è gente che lavora.",
		"Bisogna per forza fare baccano? C'è chi prova a pensare.",
		"Abbassa la voce e alza la guardia.",
	},
	["zep.battle.w38.clash.010"] = {
		"Proprio la giornata sbagliata: avevo i nervi già allacciandomi gli stivali.",
		"Brutta giornata per battersi. Brutta settimana, a dirla tutta.",
	},
	["zep.battle.w38.clash.011"] = {
		"Quello che butti giù, poi lo rimetti in piedi.",
		"Tocca il bucato di qualcuno e lo rilavi tutto a mano.",
		"Gli steccati restano su. Tu no.",
	},
	["zep.battle.w38.clash.012"] = {
		"Prima guardare. Da che parte pende? Che cosa protegge?",
		"Tre cose da sapere prima di muovermi: a che distanza sta, quanto corre, quanto ci tiene.",
		"Osserva. Qualcosa si tradisce sempre subito.",
	},
	["zep.battle.w38.clash.013"] = {
		"tocca cintura, fibbia e borsa, una dopo l'altra, ed è {g:pronto|pronta}.",
		"infila una cinghia che penzola, tira l'altra, e solo allora alza gli occhi per battersi.",
	},
	["zep.battle.w38.clash.014"] = {
		"Prima i piedi. Poi le mani. Poi, se avanza tempo, i rimorsi.",
		"Nell'ordine: non morire, non rompere niente, capire che cosa voleva.",
		"Piantarsi bene. Colpire bene. Spiegare dopo.",
	},
	["zep.battle.w38.clash.015"] = {
		"Ho paura. Ecco, l'ho ammesso, e i piedi sono rimasti dov'erano.",
		"Mi tremano le mani. Possono tremare e lavorare lo stesso.",
		"Paura, sì. Si continua.",
	},
	["zep.battle.w38.clash.016"] = {
		"Dietro di me c'è la gente che mi ha insegnato a leggere. Tu ti fermi qui.",
		"I miei vicini hanno già abbastanza pensieri. Più in là non vai.",
	},
	["zep.battle.w38.clash.017"] = {
		"Dopo di noi l'isola tocca ai bambini. Vorrei che la trovassero con le porte ancora sui cardini.",
		"Un giorno di questo posto avrà cura chi adesso gioca. Che lo riceva intero.",
		"Per i piccoli. Dopo tocca a loro.",
	},
	["zep.battle.w38.clash.018"] = {
		"Abbiamo ciotole più vecchie di tutte le tue cattive idee. Occhio a dove meni.",
		"Se si crepa una sola brocca antica, tocca a me spiegarlo agli anziani. Non conviene a nessuno.",
	},
	["zep.battle.w38.clash.019"] = {
		"Io qui ci sono {g:nato|nata}. Pensaci, prima della prossima mossa.",
		"Questa è casa mia. Tu non c'entri niente.",
		"Casa mia, gente mia. Gira al largo.",
	},
	["zep.battle.w38.clash.020"] = {
		"si mette fra il pericolo e la casa di qualcun altro, e lì rimane.",
		"punta i piedi su un'isola che non è la sua, e si prepara a difenderla lo stesso.",
	},
	["zep.battle.w38.clash.021"] = {
		"Sono ospite, qui. Speravo di fare un'altra impressione.",
		"Ero qui in visita, e guarda un po'.",
	},
	["zep.battle.w38.clash.022"] = {
		"L'isola non è mia. Di qualcuno è, e tanto mi basta.",
		"Mi lasciano camminare sui loro sentieri. Questo è il pedaggio, ed è onesto.",
		"Casa d'altri. Battersi come fosse la propria.",
	},
	["zep.battle.w38.clash.023"] = {
		"si sposta di lato, due passi attenti, e sceglie che cosa tenersi alle spalle.",
		"gira di un quarto, così il guaio deve guardare dall'altra parte.",
		"volta la schiena soltanto a ciò di cui si fida.",
	},
	["zep.battle.w38.clash.024"] = {
		"Da che parte si cade? Prima questo. Poi ci si batte.",
		"Su un'isola così, conviene sapere subito da che parte non indietreggiare.",
	},
	["zep.battle.w38.clash.025"] = {
		"Da quest'isola è un bel salto. Non ci tengo a misurarlo.",
		"Niente passi indietro! Su un'isola è una brutta abitudine.",
		"Indietro. Un altro po'. Un altro po'...",
	},
	["zep.battle.w38.clash.026"] = {
		"Ho litigato più a lungo con una porta incastrata.",
		"Tu ti stancherai. Io, al massimo, mi innervosisco.",
		"No. E poi no.",
	},
	["zep.battle.w38.clash.027"] = {
		"Da certi posti mi hanno già fatto sloggiare, e li ricordo tutti. Questo non entra nell'elenco.",
		"Essere forti può aspettare. Adesso serve restare.",
	},
	["zep.battle.w38.clash.028"] = {
		"borbotta qualcosa sul momento scelto, e si prepara a battersi.",
		"ha la faccia di chi riceve visite con la pentola sul fuoco.",
		"ingoia il resto di una frase, e si volta verso lo scontro.",
	},
	["zep.battle.w38.clash.029"] = {
		"Puoi ancora andartene. Non ti seguo, e non lo racconto.",
		"Su quest'isola c'è posto anche per chi rinuncia adesso.",
	},
	["zep.battle.w38.clash.030"] = {
		"Se mia cugina viene a sapere che ho esitato, me lo rinfaccia a ogni pranzo finché campo.",
		"Schiena dritta. Magari guarda qualcuno che mi ha {g:visto|vista} col moccio al naso.",
		"Per favore, non ditelo ai vicini.",
	},
	["zep.battle.w38.clash.031"] = {
		"mormora il nome di un sentiero dell'infanzia, e non arretra.",
		"sta come si sta sulla soglia di casa propria: senza fretta, e senza farsi da parte.",
	},
	["zep.battle.w38.clash.032"] = {
		"Quello che si custodisce qui aspetta chi verrà. Non sarai tu a rovinarlo.",
		"Tante mani attente hanno avuto cura di quest'isola. Adesso tocca alle mie.",
		"La tengo in custodia per un po', e basta. Come motivo è più che sufficiente.",
	},
	["zep.battle.w38.clash.033"] = {
		"Qui la gente semina, e conta di raccogliere. Fare presto, e via dai solchi.",
		"Qualcuno, sull'isola, sta strappando erbacce e non sa niente. Che continui così.",
	},
	["zep.battle.w38.clash.034"] = {
		"Ehi! Guarda me!",
		"Sto qui in mezzo. Apposta.",
		"A te bado io. Gli altri lasciali perdere.",
	},
	["zep.battle.w38.clash.035"] = {
		"Per favore, niente sassi smossi. Ho un talento per trovarli.",
		"Un po' di terreno in piano, per cortesia, e che ci stia sopra io.",
	},
	["zep.battle.w38.clash.036"] = {
		"tace, e continua a tacere.",
		"lascia perdere i pensieri di prima, e guarda.",
		"pianta un piede, poi l'altro, senza mettere fretta a nessuno dei due.",
	},
	["zep.battle.w38.clash.037"] = {
		"Il prossimo skycutter ti prende a bordo, se lo chiedi per favore.",
		"Da quest'isola partono delle navi. Sali su una.",
	},
	["zep.battle.w38.clash.038"] = {
		"Sull'isola ci sono guasti che non so riparare. Questo, almeno, ce l'ho a portata di mano.",
		"I piloni non li so aggiustare. Questo, forse.",
	},
	["zep.battle.w38.clash.039"] = {
		"Prima pulisciti i piedi.",
		"Hai almeno bussato?",
		"Non serve niente, grazie. Circolare.",
	},
	["zep.battle.w38.clash.040"] = {
		"cerca con gli occhi qualcosa di fragile, e sposta la lite un po' più a sinistra.",
		"invita l'avversario, con molto garbo, a stare lontano dalla roba degli altri.",
	},
	["zep.battle.w38.clash.041"] = {
		"Su quest'isola {g:sono caduto|sono caduta} da ogni muretto. Sorprendermi non è facile.",
		"Mia zia batte i tappeti più forte di così. Spero.",
		"Le stesse ginocchia che mi sbucciavo su questi sentieri. Reggete, voi due.",
	},
	["zep.battle.w38.clash.042"] = {
		"La scopa di mia nonna avrebbe già chiuso la faccenda.",
		"Va' a dare fastidio dove non ho cugini.",
		"Ti conviene sparire prima che escano i vicini.",
	},
	["zep.battle.w38.clash.043"] = {
		"Come comincia uno scontro non lo vede nessuno. Vedono chi resta a spiegarlo.",
		"In fretta, con pulizia, senza lasciare niente che un bambino possa trovare.",
	},
	["zep.battle.w38.clash.044"] = {
		"Non ti odio. È solo che non posso lasciarti passare.",
		"Qualunque cosa cerchi, qui non c'è. Credimi, per favore.",
	},
	["zep.battle.w38.clash.045"] = {
		"si rimbocca le maniche, tutte e due, alla stessa piega.",
		"batte due volte il piede, per scrollarne la terra o per farsi capire.",
		"batte le mani e si mette all'opera.",
	},
	["zep.battle.w38.clash.046"] = {
		"dice qualcosa di breve in darnassiano, e non serve tradurlo.",
		"lancia un avviso in darnassiano, per chiunque sia vicino, e si mette in guardia.",
	},
	["zep.battle.w38.clash.047"] = {
		"si appoggia appena alla brezza, e aspetta che si muova l'altra parte.",
		"cerca, oltre la brezza, il rumore di altri passi.",
	},
	["zep.battle.w38.high.001"] = {
		"Consideralo una correzione!",
		"Mi oppongo!",
		"Diecimila anni, e nessuno ti ha mai messo a catalogo. Capisco il motivo.",
	},
	["zep.battle.w38.high.002"] = {
		"Calma. È una divisione, mica una poesia.",
		"So che cosa si custodisce su quest'isola, e quanto non si potrebbe riscrivere. Resisti.",
		"Qui mi hanno insegnato il posto di ogni cosa. Per questa non c'è posto.",
	},
	["zep.battle.w38.high.003"] = {
		"lascia un calcolo a metà e si muove.",
		"raddrizza le spalle come un magister che sta per ascoltare una pessima scusa.",
	},
	["zep.battle.w38.wind.001"] = {
		"La pazienza dei Windshaper l'ho finita!",
		"A Zephras ognuno aspetta il suo turno. Adesso tocca a te!",
		"Ho uno zio nell'High Order. Ho visto liti peggiori!",
	},
	["zep.battle.w38.wind.002"] = {
		"Gli spiriti ci hanno salvati una volta. Adesso sta a noi.",
		"Nessuna voce a guidarmi. La mia isola la conosco anche senza.",
		"Se invece gli spiriti stanno ascoltando, che sentano questo.",
	},
	["zep.battle.w38.wind.003"] = {
		"si toglie di dosso la pazienza dei Windshaper come un mantello pesante.",
		"invoca per abitudine gli spiriti muti, e non sta ad aspettare la risposta.",
	},
	["zep.landmark.w38.spot.001"] = {
		"A Valanaar due ordini si dividono le strade, e anche le panchine. Chi siede dove lo si impara sedendosi e guardando le facce.",
		"{landmark}. Gli scalini sono consumati nel mezzo. Con due ordini che li usano, mi aspettavo un solco per parte.",
		"I due ordini, a Valanaar, discutono di un mucchio di cose, e poi fanno la fila per lo stesso pane.",
	},
	["zep.landmark.w38.spot.002"] = {
		"{landmark}! Schiena dritta: qualcuno che conosce la mia famiglia qui c'è di sicuro.",
		"A Valanaar non mettetemi fretta. Ho quattro persone da evitare, e fanno la spesa tutte insieme.",
		"Ah, Valanaar. Una volta ci venni per degli aghi, e tornai a casa due giorni dopo con una sedia.",
	},
	["zep.landmark.w38.spot.003"] = {
		"Mezza {landmark} mi ha già guardato, e tutti hanno avuto il garbo di guardare prima qualcos'altro.",
		"Il consiglio sta a Valanaar, e ci sta anche chiunque abbia un parere sul consiglio. In questo somiglia a tutte le città che conosco.",
	},
	["zep.landmark.w38.spot.004"] = {
		"entra a Falaath Village con il passo di chi non ha niente da vendere, e gli sguardi si regolano di conseguenza.",
		"arriva a {landmark}, alza una mano verso il primo viso che si volta, e poi verso il secondo, per non fare torti.",
		"supera le prime porte di Falaath Village con le mani bene in vista e la voce bassa.",
	},
	["zep.landmark.w38.spot.005"] = {
		"Buon lavoro a Shen'dar Village! Sono di passaggio, non posate niente per me.",
		"A {landmark} avete smesso tutti di parlare, o sbaglio? Continuate, vi prego. Sembrava interessante.",
	},
	["zep.landmark.w38.spot.006"] = {
		"Thendal Village. Chi rammenda, chi porta un carico, un nome chiamato da una porta all'altra. Andrebbe avanti anche senza di me, e ne sono {g:contento|contenta}.",
		"{landmark}. Su un'isola che sotto non ha niente, qualcuno ha montato delle porte, e ci ha spazzato davanti. Conosco poche cose più coraggiose.",
	},
	["zep.landmark.w38.spot.007"] = {
		"A {landmark} chi sta di guardia non si volta quando arriva qualcuno. Una volta la credevo superbia. Adesso credo che abbiano paura di distogliere gli occhi.",
		"East Pylon Watchtower. {g:Da bambino|Da bambina}, qui, mi dicevano di parlare piano. Nessuno spiegava il perché, e il fatto che nessuno lo spiegasse l'avevo notato.",
	},
	["zep.landmark.w38.spot.008"] = {
		"Qualcuno porta da mangiare a chi è di guardia? Da quel pilone non staccano mai gli occhi.",
		"West Pylon Watchtower. Esiste un modo garbato di chiedere a chi ci lavora come sta andando?",
		"Non voglio distrarvi dal pilone. Basta che mi diciate da che parte si va, anche senza voltarvi.",
	},
	["zep.landmark.w38.spot.009"] = {
		"Ruins of Ban'aethal. Ho chiesto chi ci vivesse, e con molta gentilezza mi hanno parlato d'altro.",
		"{landmark}. Non so come si chiamasse quando aveva ancora i tetti. Le soglie, dove le riconosco, le aggiro.",
		"Tutto quello che so di {landmark} sta nel nome. E allora il nome lo dico per bene, fino in fondo.",
	},
	["zep.landmark.w38.spot.010"] = {
		"cammina tra le pietre con le braccia lungo i fianchi, senza toccare niente.",
		"si ferma davanti a quella che forse era una porta, a {landmark}, e aspetta un momento prima di passare.",
	},
	["zep.lowhp.w38.won.001"] = {
		"Mia zia si infurierà. Poi i cugini. Poi quello a cui devo un martello.",
		"Troppa gente se la prenderebbe con me!",
		"Lo sai a quanti vicini dovrei dare spiegazioni?",
	},
	["zep.lowhp.w38.won.002"] = {
		"Pensa a quanti se la prenderebbero. È una lista più lunga del previsto. Bene.",
		"C'è qualcuno a cui devo dei soldi. Mi vorrebbe in piedi.",
	},
	["zep.lowhp.w38.won.003"] = {
		"posa un ginocchio a terra e se lo riprende.",
		"va giù su un ginocchio, scopre che lì non serve, e si rialza a tappe.",
		"si piega, e a metà smette.",
	},
	["zep.lowhp.w38.won.004"] = {
		"Gambe, statemi a sentire. Altri due minuti, poi tutto quello che volete.",
		"Chi di voi funziona? Braccio sinistro? Bene. Comandi tu.",
		"I reclami dopo. Tutti. Uno alla volta.",
	},
	["zep.lowhp.w38.won.005"] = {
		"Il mio nome non lo leggeranno alla porta del consiglio. Non per questo.",
		"Leggerebbero il mio nome piano piano, e ne sbaglierebbero un suono. No.",
	},
	["zep.lowhp.w38.won.006"] = {
		"Non posso. Mi aspettano!",
		"Non ho tempo di sdraiarmi!",
		"C'è una settimana di lavoro che mi aspetta. Sdraiati tu!",
	},
	["zep.lowhp.w38.won.007"] = {
		"Ho lasciato aperto il calamaio. Non può essere l'ultima cosa che ho fatto.",
		"C'è una lettera che non ho mai finito. Si ferma a una virgola. No. Non a una virgola.",
	},
	["zep.lowhp.w38.won.008"] = {
		"Non in questo punto! Non mi piace nemmeno, questo punto.",
		"Dove crollare lo decido io. E non è qui.",
	},
	["zep.lowhp.w38.won.009"] = {
		"Non a casa. Non dove poi la gente dovrebbe passarci davanti ogni giorno.",
		"È su quest'isola che ho imparato a stare in piedi. Fallo una volta in più.",
		"Non qui, dove mi conoscono per nome.",
	},
	["zep.lowhp.w38.won.010"] = {
		"Ho paura. Ecco, l'ho detto. Adesso muoviti.",
		"È paura, quella semplice. Occupa spazio e non dà consigli.",
	},
	["zep.lowhp.w38.won.011"] = {
		"Ho paura, e resto.",
		"Sì, ho paura! Che cosa ti aspettavi?",
	},
	["zep.lowhp.w38.won.012"] = {
		"Restare o andarsene. Decidi adesso, e decidi con i piedi.",
		"C'è una via d'uscita? Prima guarda. L'orgoglio dopo.",
		"Se me ne vado, lo faccio senza voltare le spalle. Se resto, resto sul serio.",
	},
	["zep.lowhp.w38.won.013"] = {
		"Che testa! Che testa! Dovevo ricordarmi una cosa sola.",
		"Lo sapevo! Lo sapevo, e l'ho fatto lo stesso!",
		"Quella è colpa mia. Il merito non è tuo.",
	},
	["zep.lowhp.w38.won.014"] = {
		"vacilla, pianta i piedi, e resta dove ha deciso di stare.",
		"è {g:ferito|ferita}, e non poco, e non si scansa.",
	},
	["zep.lowhp.w38.won.015"] = {
		"impreca in darnassiano, a denti stretti.",
		"borbotta in darnassiano. Sembra l'elenco di quelli a cui chiedere scusa.",
	},
	["zep.lowhp.w38.won.016"] = {
		"si stringe un gomito alle costole e continua.",
		"strizza gli occhi due volte, finché di ogni cosa non ne resta una sola.",
		"guarda a sinistra, guarda a destra, misura il terreno.",
	},
	["zep.lowhp.w38.won.017"] = {
		"Questa è casa mia! Non la lascio certo per te!",
		"Zephras mi ha fatto la testa dura!",
		"I miei cugini picchiavano più forte!",
	},
	["zep.lowhp.w38.won.018"] = {
		"Tutta questa strada in skycutter per finire così? No!",
		"Sono qui in visita! Non ho intenzione di restarci!",
	},
	["zep.lowhp.w38.won.019"] = {
		"Se c'è qualcuno in giro, il momento è questo!",
		"Chi sta arrivando si sbrighi. Sta arrivando qualcuno?",
		"Un po' d'aiuto. Va bene anche molto!",
	},
	["zep.muse.w38.folk.001"] = {
		"Il soprannome sbagliato mi segue da tanto di quel tempo che ormai rispondo. Se gridassero il mio nome vero, mi guarderei intorno per vedere chi è.",
		"Il soprannome me lo diedero in tenera età, per una faccenda di abbeveratoi. Da allora ho combinato anche altro. Nessuno si è informato.",
		"Mezzo villaggio mi saluta con il soprannome di mio cugino. Lui è contentissimo: era l'unico modo per liberarsene.",
	},
	["zep.muse.w38.folk.002"] = {
		"Si può usare anche il mio nome vero, eh. Non è un segreto: è solo un po' trascurato.",
		"Sì, ero io. Sì, la storia dell'abbeveratoio. No, ho smesso.",
	},
	["zep.muse.w38.folk.003"] = {
		"Una vicina mi ha riconosciuto dal passo, di spalle, con le mani nel bucato. Non credevo che il rumore dei miei piedi potesse commuovermi.",
		"Qui mi guardano e vedono un naso che hanno già visto su altre tre facce. È riposante, farsi riconoscere prima di aver fatto qualcosa.",
	},
	["zep.muse.w38.folk.004"] = {
		"Ai vicini devo una scala. L'ho chiesta in prestito, l'ho rotta, l'ho aggiustata, e adesso è troppo bella per restituirla senza dare spiegazioni.",
		"Con la famiglia accanto ci scambiamo favori da così tanto che nessuno sa più chi è in credito. Temo loro. Temo anche che lo sappiano.",
		"La sega presa in prestito è rimasta appesa fra le nostre finché il manico ha preso la nostra vernice. A renderla ora, ringrazierebbero del regalo.",
	},
	["zep.muse.w38.folk.005"] = {
		"Se è per la scala, della scala posso spiegare tutto.",
		"Di' ai vicini che la riporto. In quanti pezzi, magari, non dirglielo.",
	},
	["zep.muse.w38.folk.006"] = {
		"Il letto di quando ero {g:piccolo|piccola} ormai mi arriva agli stinchi. Provo lo stesso a starci, piegandomi, e un attimo prima di dormire quasi ci riesco.",
		"Nel mio vecchio letto c'è una tacca, in basso, fatta da chi ci dormiva prima di me. I piedi ormai la passano di un bel po'. Col tallone la cerco lo stesso.",
	},
	["zep.muse.w38.folk.007"] = {
		"La torta di cipolle di mia zia ha un segreto: la brucia, tutte le sante volte, e mentre mastichi ti guarda dritto negli occhi.",
		"La focaccia non la sa fare nessuno. In famiglia ogni cuoco lo dice degli altri, e poi la loro se la mangia in piedi, quando la cucina è vuota.",
		"Ho chiesto la ricetta: farina quanto basta. Ho chiesto quanto basta. Me ne sarei {g:accorto|accorta}, mi hanno detto, col tono di chi non ci conta.",
	},
	["zep.muse.w38.folk.008"] = {
		"C'è qualcuno? E il lavoro? E vai in giro così? Mia nonna fa tre domande e non aspetta nemmeno una risposta.",
		"Mio zio voleva sapere che cosa faccio, di preciso. Gliel'ho spiegato per bene. Ai vicini ha detto che sto cercando la mia strada.",
		"Sul matrimonio ho una risposta pronta. È lunga, a metà c'è una lite per un confine, e quando finisce nessuno ricorda più la domanda.",
	},
	["zep.muse.w38.folk.009"] = {
		"No, zia, nessuno per ora. Sì, ho guardato bene. No, non lo sto nascondendo a te.",
		"Mi sposerò quando troverò qualcuno che regga una cena intera con i miei. Ci vuole pazienza: non è una richiesta da poco.",
	},
	["zep.muse.w38.folk.010"] = {
		"I miei non parlano con i loro. Ho chiesto perché a tre parenti e ho avuto tre motivi, di cui uno era un cardine.",
		"Ho ereditato un rancore e una tovaglia. La tovaglia, almeno, si usa.",
		"Con quella famiglia non ci parliamo. Bravissime persone. Che resti fra noi, per carità.",
	},
	["zep.muse.w38.folk.011"] = {
		"Qualcuno dovrà pur attraversare la strada e salutare per primo. Credo che tocchi a me. Ci penso da molto più tempo di quanto ne serva per attraversarla.",
		"L'uomo a cui dovrei tenere il muso una volta mi riportò a casa in braccio, con la caviglia storta, parlando di rape per non farmi piangere. In famiglia non l'ho mai detto.",
	},
	["zep.muse.w38.folk.012"] = {
		"In casa nostra c'è una porta che cigola da quando esisto. Ognuno ha imparato a sollevarla nel modo giusto. Una goccia d'olio e salta tutto l'equilibrio.",
		"Le faccende che mi toccano nessuno le nomina. Me le fanno trovare dove ci inciampo. Ho sentito minacce meno esplicite.",
		"Una volta ho evitato la catasta della legna per un'intera stagione. Lei ha aspettato. La legna è paziente, e ha studiato da mia zia.",
	},
	["zep.muse.w38.folk.013"] = {
		"Potrei anche abbattere un drago: racconterebbero comunque di quando ho mangiato una candela.",
		"Da queste parti sono {g:il nipote|la nipote} di quella col cancello rumoroso. È un titolo. Terre, nessuna.",
		"Puoi avere tutto il coraggio che vuoi. Mia zia ti mette in mano uno strofinaccio e ti dice che lo tieni male.",
	},
	["zep.muse.w38.folk.014"] = {
		"Ci sono due modi per dire che uno di famiglia è partito: a testa alta, o frugando in un cassetto. I miei li usano entrambi, secondo chi ascolta.",
		"Quando la voglia di partire mi riempie d'orgoglio, me ne vergogno. Quando me ne vergogno, mi arrabbio. Fare i bagagli, al confronto, è uno scherzo.",
	},
	["zep.muse.w38.folk.015"] = {
		"In famiglia mia nessuno dice resta. Dicono prendi le calze buone. Il resto devi capirlo da te.",
		"Un mio zio ha fatto i bagagli tre volte per andare a vedere il mondo di sotto, e tre volte li ha disfatti. Dice che alla borsa ha fatto bene.",
		"Chissà che cosa si dice di chi parte, una volta chiusa la porta. Spero qualche cattiveria, e che poi qualcuno apparecchi per sbaglio anche per lui.",
	},
	["zep.muse.w38.folk.016"] = {
		"Se dovessimo andarcene con quel che sta in due mani, prenderei il tagliere del pane. Non vale niente. Ci hanno tagliato tutti quelli a cui voglio bene.",
		"L'elenco l'ho fatto, a mente: che cosa porterei via per prima cosa. Arrivo in fondo alle persone, e poi non mi viene in mente nessun oggetto.",
		"La mia vicina diceva che avrebbe salvato il quaderno di chi le deve dei soldi. Poi è rimasta zitta un po', e ha detto di no, che quello lo lasciava.",
	},
	["zep.muse.w38.folk.017"] = {
		"Per un po' ho avuto in custodia una piccola lampada di bronzo, una delle cose antiche. Ne conoscevo il peso e l'ammaccatura. Poi l'ho passata, e le mani mi avanzavano.",
		"Finito il mio turno con la lampada, ho spiegato a chi veniva dopo tutti i suoi difetti: dove perde, da che parte pende. Poche volte ho parlato con tanta tenerezza.",
		"Chi tiene adesso la lampada la lucida con troppa forza. Ai miei tempi lo dicevano di me, e la lampada è sopravvissuta.",
	},
	["zep.muse.w38.folk.018"] = {
		"chiude le mani a coppa intorno al nulla, con la cura di chi per un po' ha custodito una cosa non sua.",
		"si pulisce le dita sulla manica prima di toccarsi la fibbia: un'abitudine presa con metalli più antichi e più preziosi.",
	},
	["zep.muse.w38.folk.019"] = {
		"La mia scrittura pende. Il maestro diceva che le lettere sembravano sul punto di lasciare la pagina senza permesso. Per un anno l'ho preso per un elogio.",
		"Ho imparato a leggere su un banco che pizzicava. Da allora, davanti a una bella frase, cambio posizione.",
		"Le mie maiuscole sono sempre state il mio vanto. Il resto della parola si arrangia con l'inchiostro che avanza.",
	},
	["zep.muse.w38.folk.020"] = {
		"si traccia sul palmo una grande lettera piena di riccioli, la guarda male e la rifà a schiena dritta, come a scuola il giorno dell'ispezione.",
		"firma il nulla con un dito, aggiungendo molti più svolazzi di quanti il nome ne richieda.",
	},
	["zep.muse.w38.folk.021"] = {
		"Le canzoni le fanno per chi parte. Chi resta si alza, spazza il gradino, dà da mangiare a tutti e sa benissimo che cosa può succedere. Quella canzone vorrei sentirla.",
		"Il mio vicino pianta alberelli, con i piloni in quello stato. Dice che per un'ombra decente ci vorranno trent'anni. Non mi viene in mente niente di più coraggioso.",
		"Ha più coraggio chi va a cercare aiuto o chi intanto tiene calda la casa? Ho difeso l'una e l'altra parte, e ho perso tutte e due le volte.",
	},
	["zep.muse.w38.folk.022"] = {
		"La gente ha cominciato a finire le cose: coperte, staccionate, vecchie scuse. Il perché nessuno l'ha detto. Io non l'ho chiesto, e ho risposto a tutte le lettere arretrate.",
		"Mia zia non compra più i sacchi grandi di farina. Pesano troppo, dice. Li ha sollevati per tutta la vita.",
		"I bambini hanno inventato il gioco dei piloni. Uno sta dritto dritto, gli altri gli si aggrappano. È un bel gioco. Io non resto mai a vedere come finisce.",
	},
	["zep.muse.w38.folk.023"] = {
		"Ai piloni qualcuno ci penserà. Il capanno, però, io lo finirei lo stesso.",
		"Continuate a fare progetti per i prossimi dieci anni. Fateli a voce alta, dove i piccoli possano sentirli.",
	},
	["zep.muse.w38.folk.024"] = {
		"Mi cedono il passo con tanta cortesia che ormai chiedo permesso anche agli stipiti.",
		"In ogni casa mi danno la sedia buona. Pagherei per sapere che cos'ha che non va.",
		"Questi elfi abbassano la voce quando passo, per educazione. Quasi quasi preferirei un pettegolezzo a tutto volume.",
	},
	["zep.muse.w38.folk.025"] = {
		"Ma sì, guardatemi pure con calma. Io con voi non faccio altro.",
		"Sì, vengo da sotto. Sì, è tutto così. Certi posti anche peggio.",
	},
	["zep.muse.w38.folk.026"] = {
		"Mi accorgo che appoggio i piedi piano, come quando si va a trovare qualcuno e in casa c'è un malato.",
		"Tutti mi garantiscono che l'isola è sicurissima, e tutti con le stesse parole. Mi fiderei di più se almeno due non fossero d'accordo.",
		"Per posare la borsa ho scelto un punto bene all'interno. Come se la borsa c'entrasse. Come se qui l'interno volesse dire qualcosa.",
	},
	["zep.muse.w38.folk.027"] = {
		"Di questo posto scriverei a qualcuno, se decidessi a chi. Ho già la prima riga. È bella, ed è sprecata.",
		"Che effetto, vedere un posto simile e doverselo tenere da parte finché non c'è qualcuno a cui raccontarlo.",
		"Un posto così chiede di essere raccontato. Ripasso i nomi che conosco, e accanto a ognuno c'è un motivo per non scrivere.",
	},
	["zep.muse.w38.folk.028"] = {
		"Con quello che vogliono qui per una pagnotta, una volta ci compravo il forno.",
		"Ho detto che era caro. Si sono dispiaciuti moltissimo per me. Di un rame non sono scesi.",
	},
	["zep.muse.w38.folk.029"] = {
		"si massaggia un ginocchio, poi l'altro: ha conosciuto le scale degli elfi e sta preparando un reclamo.",
		"si guarda i polpacci con sincera solidarietà, borbottando quanti gradini gli elfi considerino ragionevoli.",
	},
	["zep.muse.w38.folk.030"] = {
		"soppesa la borsa dei soldi con una mano, poi con l'altra, caso mai la seconda fosse di manica più larga.",
		"divide qualche moneta fra due tasche, così che né un ladro né un bottegaio possa mai prendersi tutto.",
		"lucida una moneta sulla manica, ammira il risultato, e a quel punto di spenderla non se ne parla più.",
	},
	["zep.muse.w38.folk.031"] = {
		"Sto mettendo da parte. Per cosa non l'ho deciso, ma come risposta chiude ogni discussione.",
		"Una volta ho prestato tre monete d'argento. Mai avuta tanto a cuore la salute di qualcuno.",
	},
	["zep.muse.w38.folk.032"] = {
		"preme il pollice sulla punta di uno stivale: a vederla da fuori, è una trattativa.",
		"riallaccia uno stivale, confronta i due nodi e scioglie l'altro, perché vadano d'accordo.",
	},
	["zep.muse.w38.folk.033"] = {
		"Il calzolaio disse che questi stivali mi avrebbero accompagnato fino alla fine. Da allora mi chiedo di quale fine parlasse.",
		"Ho comprato degli stivali mezza misura più piccoli perché il colore era quello giusto. Sul colore ho avuto modo di riflettere a lungo.",
		"Il tacco sinistro si consuma prima del destro. Si vede che pendo da una parte, e che nessuno ha avuto il coraggio di dirmelo.",
	},
	["zep.muse.w38.folk.034"] = {
		"A che ora parte lo skycutter? Mi piace chiederlo in giro. Esce ogni volta una risposta nuova.",
		"Se un giorno lo skycutter parte senza di me, ho già pronta la faccia da persona che l'ha presa bene.",
		"Per lo skycutter si arriva o troppo presto o troppo tardi. Per lamentarsi, comunque, il tempo c'è.",
	},
	["zep.muse.w38.folk.035"] = {
		"Chi aspetta uno skycutter sta sempre nella stessa posa, un piede contro il bagaglio. Basterebbe quello per affezionarsi al mondo intero.",
		"Mentre si aspetta uno skycutter non si è nessuno: di qua si è già salutato, di là non ci conoscono. Scopro che non mi dispiace.",
	},
	["zep.muse.w38.folk.036"] = {
		"si traccia una riga sul palmo con un dito, ci aggiunge una curva, poi chiude la mano su tutto il piano.",
		"borbotta un elenco, arriva al terzo punto e torna indietro a litigare con il primo.",
	},
	["zep.muse.w38.folk.037"] = {
		"Ho fatto una promessa come si passa il sale. Da allora pesa di più. Con quelle buone succede, immagino.",
		"Certe promesse hanno una scadenza. Le altre si siedono in un angolo e guardano come vivi.",
		"Ho fatto attenzione a non dire mai la parola promessa. Ho detto solo: ci penso io. Mi hanno creduto, e a quel punto era fatta.",
	},
	["zep.muse.w38.folk.038"] = {
		"Ho detto che lo faccio e lo faccio. Brontolando, magari: sul brontolare non ho preso impegni.",
		"Ho dato la mia parola. Era piccola, ma in quel momento avevo solo quella.",
	},
	["zep.muse.w38.folk.039"] = {
		"si porta una mano alle reni e si raddrizza a rate, senza fretta.",
		"piega un ginocchio, presta attenzione a quel che ha da dire, e lo distende con un certo rispetto.",
		"preme due dita sul collo, trova il punto che fa male e si ferma lì un poco, in buoni rapporti.",
	},
	["zep.muse.w38.folk.040"] = {
		"Io e la mia schiena abbiamo un accordo. Lei si lamenta, io sollevo i pesi.",
		"Questa spalla mi ripete cose che so già, e sceglie sempre il momento peggiore.",
	},
	["zep.muse.w38.folk.041"] = {
		"Devo una lettera. Doveva essere breve, con un po' di ritardo. Adesso deve essere lunga, per scusare il ritardo, e così ritarda.",
		"Avessi scritto quando dovevo, non avrei avuto niente da dire. Adesso c'è troppo, ed è la quantità che mi fa vergognare.",
		"C'è una persona che alza gli occhi ogni volta che arriva la posta, e finge di guardare altro. Basterebbero tre righe. Lo so benissimo.",
	},
	["zep.muse.w38.folk.042"] = {
		"muove le labbra sull'inizio di una lettera, storce la bocca e ne prova un altro, che è chiaramente lo stesso vestito meglio.",
		"sgranchisce la mano con cui scrive, la studia, poi la mette in tasca, dove nessuno potrà chiederle niente.",
	},
	["zep.muse.w38.folk.043"] = {
		"si liscia un sopracciglio con un dito, poi anche l'altro, perché non si offenda.",
		"si cerca il viso nel metallo di una fibbia e lo gira appena, finché il profilo migliore non ha giustizia.",
		"si sistema il colletto due volte: una per comodità, una per chi eventualmente guardasse.",
	},
	["zep.muse.w38.folk.044"] = {
		"Una volta mi hanno detto che ho un bel profilo. Da allora passo davanti alla gente di lato.",
		"Vanità, la mia? So soltanto qual è il lato buono, tutto qui.",
	},
	["zep.muse.w38.folk.045"] = {
		"tamburella quattro dita sulla coscia, poi lo rifà al contrario, e sembra preferire la prima versione.",
		"si controlla le unghie a una a una, col rigore di un doganiere in un turno dove non passa nessuno.",
	},
	["zep.muse.w38.folk.046"] = {
		"Chiedetemi qualcosa. Chiedetemi come si fa la corda. Sulla corda ho molto da dire.",
		"Ci vorrebbe un piccolo disastro, adesso. Senza feriti. Un carretto di meloni senza freno, per dire.",
		"Che pace, che silenzio. Li ho già finiti tutti e due.",
	},
	["zep.muse.w38.folk.047"] = {
		"Per quel discorso ci vorrebbe meno tempo che ad allacciarsi uno stivale. Ci giro intorno da giorni interi.",
		"So la prima frase e so l'ultima. A farmi paura è il mezzo, quando tocca all'altra persona parlare.",
	},
	["zep.muse.w38.folk.048"] = {
		"raddrizza le spalle per qualcosa di difficile, e il primo coraggio lo spende su una manica storta.",
		"dice una frase pianissimo, scuote la testa, e la riprova mettendo subito la parola difficile.",
		"si posa una mano aperta sul petto e ce la lascia, come si tiene ferma una mensola dopo averci messo un peso.",
	},
	["zep.muse.w38.folk.049"] = {
		"Che cosa si porta in regalo da un'isola nel cielo? Deve stare in tasca e non sembrare una vanteria.",
		"Un regalo dev'essere inutile e incartato benissimo. Sull'inutile sono già a buon punto.",
		"Cerco un regalo per una persona che dice di non volere niente. Ed è pure sincera. Una tragedia.",
	},
	["zep.muse.w38.folk.050"] = {
		"misura fra le mani qualcosa di piccolo, forse un regalo, poi lo fa un po' più grande.",
		"tasta la stoffa della propria manica e la valuta, ma sembra pensare alle spalle di qualcun altro.",
	},
	["zep.muse.w38.folk.051"] = {
		"Come ci si abitua in fretta a tutto. La prima ora si sta a bocca aperta, alla seconda si cerca dove sedersi.",
		"Lascia chiunque in compagnia di una meraviglia, e dopo un po' ti chiederà dove si compra il sapone. A me questo dà più speranza che tristezza.",
		"Una meraviglia dura fino alla prima vescica. Poi diventa un posto, con della gente dentro, e mi pare di volergli più bene.",
	},
	["zep.muse.w38.high.001"] = {
		"Ho chiesto a un anziano dell'ordine quanto reggeranno i piloni. Si è lisciato le maniche e mi ha detto quanto era ben rilegata l'ultima relazione.",
		"Una cifra, per i piloni, esiste. Ho visto gente uscire dalla stanza pur di non dirla.",
		"Da piccoli ci dicevano che ai piloni badavano persone molto in gamba. Adesso quelle persone le conosco. Hanno l'aria stanca.",
	},
	["zep.muse.w38.high.002"] = {
		"Si è riunita la commissione per le sale. Le serve una sala più grande.",
		"Quattro riunioni per concordare una frase, e la frase era: la questione è allo studio.",
	},
	["zep.muse.w38.high.003"] = {
		"recita a mezza voce una colonna di cifre, sbaglia alla nona, come sempre, e riparte dalla quinta.",
		"raddrizza la schiena senza un motivo visibile, come uno studente che ha sentito il passo dell'esaminatore.",
		"prova una firma sulla manica, con l'unghia, ci aggiunge uno svolazzo e si pente dello svolazzo.",
	},
	["zep.muse.w38.high.004"] = {
		"I giovani vogliono andare a vedere il mondo di sotto. I vecchi vogliono che prima mettano per iscritto quel che sanno. Non so dare torto a nessuno dei due.",
		"A mia cugina nessuno proibì di partire. Le chiesero solo di finire il catalogo. È lavoro da un anno. Lo finì in nove giorni.",
		"Tre amici miei sono partiti con poco bagaglio, e prima hanno consegnato gli appunti, con le pagine numerate. Nel nostro ordine ci si saluta così.",
	},
	["zep.muse.w38.high.005"] = {
		"In famiglia mia si pesa la farina, poi il sacco, poi la parola di chi l'ha portato.",
		"Mio zio misurava la tavola prima di ogni pasto. Era sempre uguale. Lui ne traeva un gran conforto.",
		"Le cene di famiglia avevano un ordine del giorno. La lite era al terzo punto, e sforava sempre.",
	},
	["zep.muse.w38.high.006"] = {
		"Un vicino Windshaper prese in prestito la nostra riga buona. Tornò oliata, riparata e segnata con misure che non usa nessuno. Adesso è una riga migliore. Non ne parliamo.",
		"Devo ancora restituire una piccola livella d'ottone a chi tiene gli strumenti dell'ordine. Io so dov'è. Lui sa che lo so. Ci salutiamo con molto calore.",
	},
	["zep.muse.w38.high.007"] = {
		"Per una stagione intera ho portato casse all'archivio dell'ordine. Una non pesava niente, ed era quella che mi dicevano di reggere con due mani.",
		"Il momento più bello, tra i copisti, era quando finivano tutti la pagina insieme. Nessuno parlava. Quasi si sentiva asciugare l'inchiostro.",
		"Polvere, olio di lampada, inchiostro fresco. Ovunque io senta quell'odore mi volto, e aspetto che qualcuno mi rimproveri il ritardo.",
	},
	["zep.muse.w38.high.008"] = {
		"I Windshaper hanno pianto il silenzio ad alta voce. Noi abbiamo scritto una relazione lunghissima. Credo che volessimo dire la stessa cosa.",
		"Dei Windshaper nessuno sa lamentarsi meglio di me. Ma per unirsi al coro bisogna essere di famiglia.",
		"Mia cugina è passata ai Windshaper. Viene ancora a cena, e la sedia buona la teniamo sempre per lei.",
	},
	["zep.muse.w38.high.009"] = {
		"tace nel bel mezzo di un calcolo e lo lascia lì, a un passo dal risultato.",
		"comincia a dire un numero ad alta voce, poi si guarda gli stivali, e il numero se lo tiene per sé.",
	},
	["zep.muse.w38.high.010"] = {
		"Un vecchio magister ha attraversato la strada apposta per correggermi una parola detta di sfuggita. Non parlavo nemmeno con lui.",
		"Il peggio, quando ti correggono nell'High Order, è che lo fanno con gentilezza. Ti portano un esempio. A volte due.",
	},
	["zep.muse.w38.high.011"] = {
		"L'Alleanza ci ha mandato un modulo da compilare. L'abbiamo restituito con le correzioni.",
		"Un nano è venuto a vedere le nostre fondamenta. Ha battuto su una pietra, ha aspettato, ha chiesto una sedia. Finalmente uno studioso!",
		"L'Alleanza voleva un elenco di quel che può offrire il nostro ordine. La prima bozza aveva l'indice analitico.",
	},
	["zep.muse.w38.high.012"] = {
		"Diecimila anni di registri, e il mio contributo è una data corretta in un elenco di raccolti. Ne andavo così {g:fiero|fiera} che l'ho detto ai vicini.",
		"La pagina più vecchia che mi abbiano mostrato è un elenco di nomi, con un segno accanto a ciascuno. Qualcuno aveva contato le persone, e poi le aveva ricontate.",
		"Una volta ho copiato un registro di pagnotte bruciate, tre pagine. Nessuno seppe dirmi a che servisse. Era successo, e l'ordine l'aveva conservato.",
	},
	["zep.muse.w38.high.013"] = {
		"I magister mi diedero il premio per la bella grafia. Quando ti danno quello, hai già capito com'è andato il resto.",
		"I magister mi restituirono il tema con una sola parola in fondo: perché? Non ho mai capito a quale punto si riferissero.",
	},
	["zep.muse.w38.high.014"] = {
		"discute sottovoce con un Windshaper assente, perde un punto e chiede che la domanda venga riformulata.",
		"sorride di una vecchia barzelletta sulle linee di faglia, di quelle che vanno spiegate e che, spiegate, peggiorano.",
	},
	["zep.muse.w38.look.001"] = {
		"si gratta via dal tacco la terra dei sentieri con il fianco dell'altro stivale, poi riappoggia il piede con più educazione.",
		"preme la suola, la ruota appena, e guarda che impronta lascerebbe.",
	},
	["zep.muse.w38.look.002"] = {
		"Mio zio riparava i sentieri. A me toccava pestare le pietre nuove, su e giù, finché non ballavano più.",
		"Una pietra smossa si gira e si pesta bene. Sono {g:cresciuto|cresciuta} così, e senza aspettare che qualcuno dicesse grazie.",
		"Se c'è fango, porta una pietra. Se c'è la pietra, portane una più piatta. Di sentieri non so altro.",
	},
	["zep.muse.w38.look.003"] = {
		"Ho chiesto «pesa?» a un uomo con un sacco. Ha detto «pesa». Ormai è un'amicizia.",
		"Ho tenuto il cancello a una donna con una sedia in spalla. Dietro veniva un uomo con il cuscino, sfinito.",
		"Un bambino con uno sgabello in braccio mi ha detto che ero d'intralcio. Ho chiesto scusa a tutti e due.",
	},
	["zep.muse.w38.look.004"] = {
		"saluta alzando il mento, come si fa a braccia cariche, anche se ha tutte e due le mani libere.",
		"stringe i gomiti ai fianchi per abitudine, come quando passa qualcuno con una scala.",
	},
	["zep.muse.w38.look.005"] = {
		"controlla le cinghie dello zaino, e poi le ricontrolla, come qui si fa con i tetti.",
		"annoda un laccio lento, non si fida, e ci fa sopra un secondo nodo per tenere compagnia al primo.",
		"tira una per una tutte le cinghie che ha addosso, e sembra quasi {g:deluso|delusa} che tengano.",
	},
	["zep.muse.w38.look.006"] = {
		"Sui tetti ci sono pietre, e ognuna l'ha portata su qualcuno a braccia. Uno che una volta non riusciva a dormire, tendeva l'orecchio, e alla fine si è alzato ad aggiungerne una.",
		"Chi vive sotto un tetto legato con le corde avrà pensato, almeno una volta, che il tetto poteva andarsene. Poi si è messo a pelare le rape. Sono le rape che ammiro.",
		"Su un tetto, in mezzo alle pietre, ci sono un'incudine troppo crepata per lavorarci e il piede di una statua. Si usa il peso che si ha.",
	},
	["zep.muse.w38.look.007"] = {
		"Mia nonna lodava i fagioli e insultava i cavoli. Venivano meglio i cavoli. Preferisco non pensarci.",
		"Mai fare i complimenti all'orto di un vicino, se hai fretta. Ti presenta le cipolle una a una.",
	},
	["zep.muse.w38.look.008"] = {
		"Qui la terra buona non la si va a prendere nella valle accanto. Qualcuno un'aiuola di lattughe l'ha messa insieme a cestini, e da allora continua a nutrirla.",
		"Un uomo spazzava la terra finita sulla strada e la rimetteva nell'orto. Tutta, fino all'ultima briciola, con uno scopino.",
		"Una donna ha scosso i guanti sopra l'orto, non sul sentiero. Ci ho messo un po' a capire. Poi ho guardato la terra sui miei stivali e mi è parso di averla rubata.",
	},
	["zep.muse.w38.look.009"] = {
		"Ho visto un cancello fatto di tre legni diversi, due tipi di cardini e un pezzo di sedia. Chiude alla perfezione. L'ho aperto e chiuso due volte, per sicurezza.",
		"A forza di riparazioni, quand'è che un cancello smette di essere quello di prima? L'ho chiesto al padrone. Ha detto: quando non chiude più.",
		"Gradini vecchi, consumati nel mezzo. Qualcuno ha girato le pietre per usarle dall'altra parte, e ormai è consumata anche quella.",
	},
	["zep.muse.w38.look.010"] = {
		"sfila dalla manica un filo che pendeva, lo valuta, e lo arrotola per conservarlo.",
		"gira la cintura per vedere come se la passa la fibbia, e con una manata le concede un'altra stagione.",
	},
	["zep.muse.w38.look.011"] = {
		"Il carro di mio zio l'hanno riparato così tante volte che di originale resta solo il cigolio.",
		"Da noi le reti non si buttano. Si rammendano finché sono tutte nodi, e a quel punto si chiamano sacchi.",
	},
	["zep.muse.w38.look.012"] = {
		"Mi è scivolato un chiodo per strada e si sono fermate quattro persone.",
		"Sei chiodi, per favore, ho detto. E il fabbro, con molto garbo, mi ha chiesto per farci cosa.",
		"Qui il sale sta in una scatolina con un gran bel coperchio. Al secondo granello ho detto «basta», e il cuoco ha lodato la mia educazione.",
	},
	["zep.muse.w38.look.013"] = {
		"Ho imparato a scrivere su una pagina raschiata chissà quante volte. A inclinarla si vedevano ancora le lettere storte di chi l'aveva avuta prima.",
		"Ho una scrittura minuscola. Mi dicono che è elegante e io non smentisco, ma è economia: una pagina sola, fronte e retro, e i margini lasciati liberi per la risposta.",
		"Una volta ho tenuto una lettera solo per il retro bianco, e poi non ho mai avuto il coraggio di scriverci. Era buona carta. Era anche una buona lettera.",
	},
	["zep.muse.w38.look.014"] = {
		"scioglie con pazienza un nodo stretto dei lacci invece di tagliarlo, e poi liscia il cordino con le dita.",
		"trova qualcosa di minuscolo in fondo a una tasca, lo esamina da ogni lato, e lo rimette dov'era: può sempre servire.",
		"osserva un polsino consumato e lo ripiega verso l'interno, così d'ora in poi lavora la parte buona.",
	},
	["zep.muse.w38.look.015"] = {
		"Ti servono assi? Scopri chi sta smontando un capanno, e sii gentilissimo con lui per un mese.",
		"Quando viene giù un albero, il villaggio sa già cosa diventerà. Il ramo migliore è promesso a tre persone.",
		"Mezza asse è un regalo. Un'asse intera è una dichiarazione.",
	},
	["zep.muse.w38.look.016"] = {
		"Ho guardato un uomo riparare un tetto, molto lontano. Il colpo mi arrivava quando il martello era già in alto: era sempre in ritardo di un chiodo su sé stesso.",
		"Si sentiva un martello: tre colpi e una pausa, tre colpi e una pausa. Ci si potrebbe regolare la giornata, e ho il sospetto che più d'uno lo faccia.",
		"È suonata una campana e mi sono {g:accorto|accorta} che contavo. Contava anche la donna accanto a me. Ci sono venuti due numeri diversi, e l'abbiamo lasciata lì.",
	},
	["zep.muse.w38.look.017"] = {
		"Attenzione a quel che si borbotta su quest'isola. Ho detto una cosa su un cappello, e tre porte più in là un cappello si è voltato.",
		"Hanno gridato un nome da due campi di distanza e ha risposto l'uomo sbagliato. Hanno chiacchierato benissimo lo stesso.",
		"Bussare? Basta dire una cattiveria sulla cucina, da qualsiasi distanza, e la porta si apre.",
	},
	["zep.muse.w38.look.018"] = {
		"comincia una frase ad alta voce, sente fin dove arriva, e la finisce sussurrando.",
		"si schiarisce la gola e poi resta in ascolto, per scoprire dove andrà a finire il suono.",
		"attacca a brontolare, si ricorda quanto lontano viaggiano qui le voci, e conclude con un complimento.",
	},
	["zep.muse.w38.look.019"] = {
		"batte due dita sulla coscia, tre colpi e una pausa, a tempo con un martello vero o soltanto ricordato.",
		"si spolvera le maniche a colpi regolari, ne sbaglia uno, e ricomincia il conto da capo.",
	},
	["zep.muse.w38.look.020"] = {
		"Quattro mollette a camicia, undici a coperta. La donna che stendeva contava ad alta voce, e secondo me il nove l'ha saltato apposta, per vedere se ascoltavo.",
		"Un calzino su un filo del bucato, con due mollette tutte per sé. Dietro c'è una storia, e temo che l'altro calzino non torni nel finale.",
		"Ho visto un uomo ritirare il bucato di corsa, ridendo, con una camicia bagnata avvolta sulla faccia. Mi ha salutato con grande affetto, e con il nome di un altro.",
	},
	["zep.muse.w38.look.021"] = {
		"Mia zia cuciva il nome di famiglia in ogni camicia. L'orgoglio non c'entrava: voleva riavere le camicie.",
		"Se ti arriva un lenzuolo sul tetto, lo pieghi, lo riporti, e della macchia non fai parola.",
	},
	["zep.muse.w38.look.022"] = {
		"C'è una casa davanti alla quale rallento sempre, quando cucinano. Li conosco appena. Mettono troppo timo, proprio come faceva mia nonna, e non gliel'ho mai detto.",
		"Il pane con cui sono {g:cresciuto|cresciuta}, dalla finestra di gente che non conosco, con l'angolo bruciato e tutto. Non ho bussato. Che cosa avrei detto?",
	},
	["zep.muse.w38.look.023"] = {
		"In basso, nel muretto di un orto, c'è una pietra scolpita messa a rovescio: mezzo fiore, e una mano che non regge niente. Al muratore serviva un lato piatto, e lei l'aveva.",
		"Una riga di lettere incise corre lungo un muro e si interrompe a metà parola, dove qualcuno ha voluto una finestra. Spero che la vista valga la parola.",
		"Un architrave che era l'orgoglio di qualcuno adesso fa da gradino. Liscio a forza di piedi, utile a tutti, spazzato due volte al giorno. Si può invecchiare peggio.",
	},
	["zep.muse.w38.look.024"] = {
		"La scultura che preferisco, sull'isola, è una faccia murata di traverso. Senza naso. Sembra che origli.",
		"Ho provato a leggere una pietra incisa dentro un muro. L'avevano messa a testa in giù. Alla fine quasi lo ero anch'io.",
	},
	["zep.muse.w38.look.025"] = {
		"traccia una figura con un dito, la interrompe a metà, e la riprende dall'altro capo.",
		"si toglie la polvere di pietra dalle pieghe del palmo, senza fretta, con un certo rispetto.",
	},
	["zep.muse.w38.look.026"] = {
		"Bambini, lontano, che giocavano a qualcosa di severissimo. Uno è rimasto tutto il tempo su una gamba sola. Non ho mai saputo se stesse vincendo o se fosse in castigo.",
		"Da lontano il gioco non si sente, si sentono solo le liti sul regolamento. Quelle arrivano parola per parola.",
		"Una bambina stava sdraiata a pancia in su e gli altri la scavalcavano contando. Che cos'era? Un ponte? Un gigante? Di sicuro prendeva la parte molto sul serio.",
	},
	["zep.muse.w38.look.027"] = {
		"I bambini fanno ancora il gioco che facevo io, con una regola cambiata. Ero già {g:pronto|pronta} a spiegare come si fa davvero. Poi ho ascoltato la loro. È migliore.",
		"I piccoli hanno dato un nome nuovo al nostro nascondiglio. Non ho detto che ne aveva già uno. Adesso tocca a loro tenerlo segreto.",
	},
	["zep.muse.w38.look.028"] = {
		"Due vicini, uno per ordine, si sono urlati addosso finché non sono arrivate le prugne. La staccionata è ancora storta. Le prugne, finite.",
		"Che il palo sia storto, i due ordini lo ammettono. Litigano su chi se n'è accorto per primo.",
		"Volevano che decidessi io da che parte della staccionata sta il susino. Ho detto che ero in ritardo. Per cosa? Per qualunque cosa.",
	},
	["zep.muse.w38.look.029"] = {
		"Il mio vicino e quello di fronte sono di ordini diversi, e su un palo della staccionata non si sono mai intesi. Quando uno si ammalò, l'altro zappò tutti e due gli orti. Male, e zitto.",
		"Un litigio si misura da chi si alza per primo dalla panca. Quei due andavano avanti già quando io giocavo per strada, e in piedi non ho mai visto né l'uno né l'altro.",
	},
	["zep.muse.w38.look.030"] = {
		"Quelli del posto passeggiano. I forestieri camminano come se avessero appena dato la vernice per terra. Ormai i miei compagni di sventura li riconosco da lontano.",
		"Ho incrociato un altro forestiero. Si camminava rasente al muro, lui e io, e abbiamo raddrizzato la schiena nello stesso istante. Nessuno ha detto niente.",
		"Qui hanno un modo di stare in piedi, con il peso sulla gamba dietro, che sto cercando di copiare. Un bambino mi ha visto provare ed è corso a chiamare un amico.",
	},
	["zep.muse.w38.look.031"] = {
		"Nessuno mi ha detto che qui cammino in modo strano. Noto soltanto che mi lasciano sempre il centro del sentiero.",
		"Sì, sono in visita. Si capisce dagli stivali, dall'accento o da come abbraccio i muri?",
	},
	["zep.muse.w38.look.032"] = {
		"Un vecchio elfo mi ha chiesto chi altro c'era a bordo. Un mercante, ho detto, un soldato, uno con una cassa. Mi ha ringraziato per ciascuno, e si capiva che sperava in un altro elenco.",
		"Questi elfi guardano un forestiero due volte. Una per vedere chi è, e una, più in fretta, per vedere chi non è.",
	},
	["zep.muse.w38.look.033"] = {
		"posa i piedi larghi e piatti, come un ospite che attraversa un pavimento appena lavato.",
		"si aggrappa con due mani alla propria cintura, in mancanza di una ringhiera.",
	},
	["zep.muse.w38.look.034"] = {
		"Arriva uno skycutter, e di colpo la strada per l'attracco ha un gran bisogno di essere spazzata. Ho contato cinque scope e quasi niente polvere.",
		"Quando si aspetta uno skycutter, c'è un vecchio che si ricorda sempre di una commissione da quelle parti. Passa, guarda tutte le facce, e torna indietro senza aver comprato niente.",
		"Dallo skycutter scende un passeggero, e in quaranta notano il cappello. Quando arriva al villaggio, quel cappello ha già dei debiti e un fidanzamento rotto.",
	},
	["zep.muse.w38.look.035"] = {
		"Non aspettavo mica lo skycutter. Me ne stavo lì, ed è arrivato.",
		"Tre pacchi, due forestieri e una gabbietta, con l'ultimo skycutter. Lo so solo perché passavo di lì. Due volte.",
	},
	["zep.muse.w38.look.036"] = {
		"si schiaccia i capelli con il palmo, e subito dopo trova interessantissimi i propri stivali.",
		"si aggiusta il colletto e si fa un po' più {g:alto|alta}, per nessuno in particolare.",
	},
	["zep.muse.w38.look.037"] = {
		"Mia zia dice «quando avranno sistemato i piloni» come altri dicono «quando sarò ricca». Nessuno le domanda chi dovrebbe sistemarli.",
		"C'è una parola che usiamo per non dire che cedono. Diciamo che un pilone è stanco. Lo dico anch'io. Se uno di noi smettesse, gli altri dovrebbero accorgersene.",
	},
	["zep.muse.w38.look.038"] = {
		"Chiedi dei piloni e ti parlano del raccolto, del ginocchio di qualcuno, del prezzo della corda. Tutto vero, e tutto detto un po' troppo in fretta.",
		"Due donne arrivavano chiacchierando. Davanti a un pilone hanno taciuto, l'hanno superato, e hanno ripreso la frase dalla parola esatta in cui l'avevano posata.",
		"Una bambina ha chiesto quanto dura un pilone. Le hanno risposto quattro adulti in coro, e la risposta era: mangia la pera.",
	},
	["zep.muse.w38.look.039"] = {
		"comincia una frase sui piloni, e la finisce parlando d'altro.",
		"pronuncia la parola pilone un po' più piano delle altre, e passa in fretta alla successiva.",
	},
	["zep.muse.w38.look.040"] = {
		"C'è un cartello con un braccio che non indica nessun sentiero, e il nome si è consumato. Ogni volta che riverniciano il palo, riverniciano anche quello.",
		"Qui i cartelli danno un nome, una freccia e, sotto la freccia, in un'altra grafia, un consiglio. «Occhio al terzo gradino.» Ci ho fatto caso. Grazie, chiunque tu sia.",
	},
	["zep.muse.w38.look.041"] = {
		"Il cartello è sbagliato, e lo sappiamo tutti. Se adesso lo correggono, mezzo villaggio si perde.",
		"A sinistra al cartello, poi a sinistra dove una volta c'era l'altro cartello. Se incontri mio zio, torna indietro.",
	},
	["zep.muse.w38.look.042"] = {
		"Apparecchiamo per uno in più, se mai arrivasse qualcuno dalle altre isole. Ai bambini non lo si spiega. Un giorno smettono di chiedere e vanno a prendere il piatto.",
		"C'è una casa che teniamo spazzata per quelli delle altre isole. Una volta ho lavato io i vetri. Li ho lavati bene, come quando qualcuno dovrà guardarci attraverso.",
		"In fondo alla panca lunga lasciamo un posto. Una volta, all'età dei giochi, mi ci sono {g:seduto|seduta}. Nessuno mi sgridò: si strinsero tutti, finché il vuoto tornò dov'era.",
	},
	["zep.muse.w38.look.043"] = {
		"C'era una sedia libera e ho allungato la mano. Un'altra mano si è posata sullo schienale, con gentilezza. «Magari arrivano», ha detto lei, e mi ha trovato un altro posto.",
		"Un gancio senza niente appeso, e undici mantelli ammucchiati sugli altri tre. Non ho chiesto. Il mio l'ho messo sul mucchio.",
		"Hanno tagliato la pagnotta e ne hanno lasciata una fetta sotto un panno. Per chi è? C'è stato un piccolo silenzio. Per chi è in ritardo, ha detto qualcuno.",
	},
	["zep.muse.w38.look.044"] = {
		"Quando si smette di parlare si sente l'isola scricchiolare, pianissimo, come una sedia quando qualcuno si appoggia indietro a pensare.",
		"Nessun fiume in lontananza, nessun carro su qualche strada maestra. Restano corde, stoffa, rami, e un chiavistello da sistemare. Al chiavistello, dopo un po', ci si affeziona.",
		"Qui il silenzio si scopre a strati. Via le voci, via i martelli, via i miei stivali. Sotto c'è la brezza, che fruga tra le cose della gente come una zia ordinata.",
	},
	["zep.muse.w38.look.045"] = {
		"smette del tutto di muoversi, per scoprire quanto di quel rumore era suo.",
		"ferma con il pollice una fibbia che ticchettava contro la cinghia, e ascolta quel che rimane.",
		"tace con due dita alzate, e le riabbassa solo quando il suono, qualunque cosa fosse, è finito.",
	},
	["zep.muse.w38.look.046"] = {
		"Mi è scappato un bottone. È rotolato con comodo, ed è sparito di sotto. Nessuno l'ha cercato. Mi hanno chiesto di che colore era, e se ne sono dispiaciuti.",
		"Qui tutti hanno qualcosa che un giorno è finito di sotto: un cappello, una vanga, uno scialle buono. Ne parlano con affetto, come di un parente che viaggia.",
		"Se rotola, lascialo andare, dicono. Quello che l'ha detto a me mi ha poi descritto la tazza che ha lasciato andare: lo smalto, il manico, la scheggiatura. Credo che non abbia finito.",
	},
	["zep.muse.w38.look.047"] = {
		"Quest'isola mi ha portato via due cappelli buoni, e io continuo a trattarla con cortesia. Questa è educazione.",
		"Se il ditale è rotolato da quella parte, non cercarlo più. Ormai è un regalo, per qualcuno che non conosceremo mai.",
	},
	["zep.muse.w38.look.048"] = {
		"si tasta le tasche in ordine, una dopo l'altra, e chiude l'ultima premendoci sopra la mano aperta.",
		"tira un bottone per capire quanto filo gli resta, poi lo riallaccia con più riguardo del solito.",
	},
	["zep.muse.w38.look.049"] = {
		"Davanti a una bottega guardavo un uomo piallare un'asse, e lui mi ha dato da reggere l'altro capo. Ci ho passato un bel pezzo.",
		"Mi hanno detto due volte che facevo ombra. Sempre con gentilezza, e sempre lo stesso vasaio.",
		"Le botteghe hanno tutte la porta aperta, e così mi hanno chiesto un parere su un cardine, un vaso e il cognato di qualcuno.",
	},
	["zep.muse.w38.look.050"] = {
		"I più vecchi si siedono dove si vede la strada. Quando spunti dalla curva hanno già pronti il cuscino, lo scialle e un'opinione.",
		"Una vecchia mi ha salutato per nome. Io il nome non gliel'avevo mai detto. Le ero solo {g:passato|passata} davanti una volta, in compagnia di uno che parla.",
		"Tre vecchi, una sola vista sulla strada, e posti a sedere rigorosamente assegnati. Ho chiesto come se ne ottiene uno. Pazienza, hanno detto, e un funerale.",
	},
	["zep.muse.w38.look.051"] = {
		"Il vecchio che guarda la strada fa a tutti la stessa domanda: ripassi di qui, al ritorno? Io dico sempre di sì, e poi mi tocca.",
		"Una delle sedie che guardano la strada adesso è vuota. Nessuno l'ha spostata. La gente ci rallenta ancora davanti, e aspetta che le si chieda dove va.",
	},
	["zep.muse.w38.wind.001"] = {
		"Prima di un rito ti avvertono di tante cose, ma mai di quanto si gelino i piedi. Ho passato intere invocazioni a pensare alle calze.",
		"All'ultimo rito il mio compito era reggere la ciotola. Del rito so dire ben poco. Della ciotola, tutto.",
		"Una volta, a un rito, ho perso un sandalo e non ho osato dirlo. Camminavo piano, tutto di sbieco, e in due l'hanno presa per devozione.",
	},
	["zep.muse.w38.wind.002"] = {
		"Ai piccoli insegniamo ancora a star seduti e ascoltare. Una mi ha chiesto a che serve. Le ho detto che gliel'avrei spiegato appena l'avessi saputo, e le è parso giusto.",
		"I più piccoli, qui, imparano ad ascoltare una voce che ha taciuto prima che sapessero parlare. Sono più bravi di noi: non possono fare confronti.",
		"Una volta ho badato ai piccoli durante l'ascolto. Schiena dritta, bocca chiusa, si aspetta. Che cosa? ha chiesto uno, e io di colpo avevo uno stivale da allacciare.",
	},
	["zep.muse.w38.wind.003"] = {
		"Certi giorni penso che gli spiriti siano soltanto stanchi. Una volta ci hanno portati tutti. Sarei a pezzi anch'io.",
		"Non si lascia il capezzale di un malato perché ha smesso di parlare. Si accosta la sedia. Agli spiriti, ormai, penso così.",
		"Ai riti non ci vado più per avere una risposta. Ci vado perché, se gli spiriti si svegliano, la prima cosa che trovano non sia un posto vuoto.",
	},
	["zep.muse.w38.wind.004"] = {
		"Per il silenzio ognuno ha il suo colpevole: l'High Order, i giovani, i piloni, la poca educazione ai riti. Uno che sospetti di sé devo ancora incontrarlo.",
		"Quando gli spiriti tacquero, noi Windshaper cercammo di chi fosse la colpa. Con molto garbo, casa per casa. Ricordo ancora quali porte guardai per prime.",
	},
	["zep.muse.w38.wind.005"] = {
		"Mio zio dell'High Order ha le prove che lo steccato è suo: quattro pagine e un disegno. Anch'io ho le prove che è nostro: me lo ricordo benissimo.",
		"Lo steccato pende. Mio zio dice che hanno spinto i Windshaper, io che hanno tirato quelli dell'High Order. Ci abbiamo fatto sopra parecchie belle cene.",
		"Di qua i Windshaper, di là l'High Order, e sotto lo steccato le stesse erbacce. A mio zio non lo dico: si metterebbe a prendere appunti.",
	},
	["zep.muse.w38.wind.006"] = {
		"Se porti il pane in ritardo a un rito, gli spiriti ti perdonano molto prima dei Windshaper.",
		"Dopo un rito lungo, di cantare non voglio più sentir parlare. Alla prima infornata eccomi lì che faccio la voce bassa sull'impasto, e ci metto pure il sentimento.",
	},
	["zep.muse.w38.wind.007"] = {
		"Un orco in visita ci ha chiesto dove teniamo i tamburi, noi Windshaper. Non ne avevamo. Gli abbiamo fatto una gran pena.",
		"Un tauren si è seduto con i nostri anziani, e fino a cena nessuno ha aperto bocca. Un successone, mi dicono.",
		"C'era un troll che insegnava a uno dei nostri anziani una barzelletta sui morti. Li ho lasciati fare.",
	},
	["zep.muse.w38.wind.008"] = {
		"Al rito non dormivo. Ascoltavo a occhi chiusi. A russare era la fila accanto.",
		"Al rito uno di noi si è appisolato, e uno di noi l'ha raccontato a tutta Zephras. Grazie tante, cugino.",
	},
	["zep.muse.w38.wind.009"] = {
		"Il nome di mia nonna comincia con un respiro. Se lo salti, lei non si volta.",
		"Certi vecchi nomi dei Windshaper non si possono gridare. Cominciano con un respiro, e allora tocca avvicinarsi alla persona.",
		"Per i miei anziani un nome come si deve comincia con un respiro. Si vede che non hanno mai chiamato a cena sei bambini.",
	},
	["zep.muse.w38.wind.010"] = {
		"Perché facciamo ancora i riti? Perché l'avevamo promesso. Ho cercato una ragione migliore, e vince sempre questa.",
		"Che i nostri riti siano mai serviti a qualcosa non posso provarlo. Tu porta lo stesso la ciotola, per piacere, e occhio alla sbeccatura.",
	},
	["zep.muse.w38.wind.011"] = {
		"assume la posa d'ascolto dei Windshaper, tutta dignità, e la rovina grattandosi una caviglia.",
		"ripassa un elenco sottovoce: il pane, le coperte, la ciotola grande, e qualcuno che svegli gli anziani se il rito va per le lunghe.",
		"prova a ridere come si ride nell'Orda, a pieni polmoni, e deve ricominciare due volte.",
	},
	["zep.muse.w38.wind.012"] = {
		"osserva un breve silenzio per un morto del suo ordine, a mani giunte, e ne esce adagio, sciogliendo per prime le dita.",
		"saluta piano gli spiriti che tacciono, come si saluta ancora una casa quando la famiglia è via.",
	},
	["zep.muse.w38.wind.013"] = {
		"litiga a bassa voce con uno zio dell'High Order che non c'è, gli lascia il tempo di ribattere, e la risposta {g:lo|la} indispettisce parecchio.",
		"borbotta di cugini, di scatole d'appunti e di un certo steccato, e dopo sembra di umore assai migliore.",
		"fa un'imitazione niente male di un cugino dell'High Order che spiega una cosa semplice, con tutti i sospiri al posto giusto.",
	},
	["zep.muse.w38.wind.014"] = {
		"canta la voce bassa di un canto dei Windshaper, che senza le altre è quasi tutta una sola, lunga parola, e ci mette l'anima.",
		"batte sulla cintura il tempo di un canto rituale, lentissimo, e rispetta una pausa così lunga che poteva essere la fine.",
	},
	["zep.npc_meet.w38.high.001"] = {
		"Mi servirebbe la ricevuta. Con la data, per favore. Scusa, nel mio ordine si cresce così.",
		"Questo è il prezzo, o è il prezzo per l'High Order?",
		"Mia zia conservava ogni conto che le avessero mai dato. Io chiedo solo questo.",
	},
	["zep.npc_meet.w38.high.002"] = {
		"Con chi tiene una locanda si confidano tutti e due gli ordini, e nessuno prende appunti. Qui ci dev'essere più verità che in tutto il nostro archivio.",
		"Le nostre relazioni non dicono mai chi è in pena per i piloni. Chi tiene una locanda lo capisce da quel che resta nei piatti.",
	},
	["zep.npc_meet.w38.high.003"] = {
		"Prima di cominciare: i magister dicevano che imparo piano, ma a fondo. Si noteranno tutte e due le cose.",
		"Correggimi pure senza riguardi. In famiglia mia lo facevano a colazione.",
	},
	["zep.npc_meet.w38.spot.001"] = {
		"So già quale porta si incastra e quale ospite russa. Ai nomi, con chi tiene la locanda, dobbiamo ancora arrivare.",
		"Prima del prezzo mi hanno detto chi altro alloggia, cosa mangia e quanto deve. Davanti a chi tiene questa locanda, peserò le parole.",
		"Chi tiene la locanda parla e intanto strofina, sempre lo stesso punto, finché dura il racconto. È un punto pulitissimo.",
	},
	["zep.npc_meet.w38.spot.002"] = {
		"Quale posto è libero, e quale lo sembra soltanto?",
		"Mi basta un angolo, purché resti mio finché non me ne vado.",
		"{other}, quali sono le regole della casa? Quelle vere, non quelle che si dicono agli ospiti.",
	},
	["zep.npc_meet.w38.spot.003"] = {
		"A cena pronta, mandavano sempre me a cercare mio zio alla locanda. Guardo ancora se c'è il suo cappello, prima di salutare chi serve.",
		"Mio zio faceva durare un boccale finché non mettevano le panche sui tavoli. Entro, guardo subito in fondo, e ogni tanto lo trovo davvero.",
	},
	["zep.npc_meet.w38.spot.004"] = {
		"detta il proprio nome lettera per lettera, poi da capo, e alla fine si tiene l'errore.",
		"si pulisce gli stivali due volte davanti a chi tiene la locanda, che non aveva chiesto nemmeno la prima.",
	},
	["zep.npc_meet.w38.spot.005"] = {
		"Poca merce, e tutta a portata di braccio. La mia borsa avrebbe parecchio da imparare, da una bottega così.",
		"Ogni oggetto ha il suo spazio intorno, come un invitato di riguardo. Quasi mi vergogno a chiedere che cosa costa poco.",
		"Tre di questo, due di quello, e qualcuno ha spolverato anche dietro. Di chi spolvera dietro io mi fido.",
	},
	["zep.npc_meet.w38.spot.006"] = {
		"Il prezzo è onesto, è la mia borsa che è maleducata. Li facciamo incontrare a metà strada?",
		"Non dico che sia caro. Faccio solo una faccia pensosa, e vediamo chi parla per primo.",
		"{other}, a un cugino quanto chiederesti? Uno di quelli simpatici.",
	},
	["zep.npc_meet.w38.spot.007"] = {
		"Devo dell'olio per lampade a una bottega e del filo a un'altra. Questa non dovrebbe essere né l'una né l'altra, ma chi vende mi lascia nel dubbio.",
		"Su quest'isola c'è una lavagnetta con il mio nome e una cifra accanto. Compro una cosetta, caso mai fosse appesa qui.",
	},
	["zep.npc_meet.w38.spot.008"] = {
		"chiede il prezzo di tre cose che non vuole, prima di arrivare, con grande leggerezza, alla quarta.",
		"solleva un oggetto per vedere com'è fatto, si accorge che il mercante guarda, e lo regge con più rispetto.",
		"legge il prezzo, gira l'oggetto, e si sofferma a lungo ad ammirare il lato dove il prezzo non c'è.",
	},
	["zep.npc_meet.w38.spot.009"] = {
		"Ha la stanchezza di chi ha ripetuto una cosa vera a quaranta allievi. Vorrei essere tra quelli che l'hanno sentita.",
		"Per insegnarlo, bisogna aver fatto prima tutti gli errori che sto per fare io. È un pensiero che riposa.",
	},
	["zep.npc_meet.w38.spot.010"] = {
		"Una volta al passo tuo, per favore, e una al mio.",
		"Mostrami il punto che sbagliano tutti. Vorrei almeno sbagliarlo bene.",
		"Se mi perdo te ne accorgi: comincio ad annuire.",
	},
	["zep.npc_meet.w38.spot.011"] = {
		"A leggere mi ha insegnato l'uomo che aggiustava le pentole, tra una pentola e l'altra. Da allora chiunque insegni mi sembra troppo elegante.",
		"Mia zia mi ha insegnato i nodi, le somme e il silenzio, in quest'ordine. Il terzo non ha mai attecchito: spero che qui si cominci da altro.",
	},
	["zep.npc_meet.w38.spot.012"] = {
		"ripete sottovoce le ultime parole della lezione, ne scambia due, e ricomincia dalla prima.",
		"si mette nella stessa posa di chi insegna, un po' troppo uguale, e viene {g:scoperto|scoperta}.",
	},
	["zep.npc_meet.w38.spot.013"] = {
		"{other} parla con calma, e intanto una mano stringe forte l'altro polso. Io ascolto la mano.",
		"Ogni parola mi arriva già pesata. Qualunque sia la faccenda, qualcuno se l'è portata dentro più a lungo di quanto ammetta.",
	},
	["zep.npc_meet.w38.spot.014"] = {
		"Me l'hai spiegato due volte, e mi sono piaciute tutt'e due. Quale delle due è vera?",
		"A sinistra dopo che cosa? Quel pezzo ridimmelo piano, stavo andando così bene.",
		"Bastano parole semplici. Ho buoni stivali e poca memoria per i complimenti.",
	},
	["zep.npc_meet.w38.spot.015"] = {
		"Qui le indicazioni sono la porta che una volta era rossa e la casa dove hanno litigato. A chi viene da fuori restano le parole, e basta.",
		"Due passanti si sono fermati a sentire che cosa mi dicono, senza fingere altro. Ho deciso che su quest'isola è buona educazione.",
	},
	["zep.npc_meet.w38.spot.016"] = {
		"Se si tratta di mio cugino, per lui ho già chiesto scusa. Due volte a voce e una per iscritto.",
		"In famiglia mia prima si dice di sì e poi ci si lamenta. Possiamo passare subito al poi.",
		"Questa è la commissione, o quella che viene prima della commissione? Ci sono {g:nato|nata}, qui: la differenza la conosco.",
	},
	["zep.npc_meet.w38.wind.001"] = {
		"Avresti delle calze pesanti? I nostri riti sono lunghi, e le pietre non hanno pietà.",
		"Hai qualcosa che faccia rumore? Viene un orco in visita dai miei anziani, e tamburi non ne abbiamo.",
		"A me il prezzo da Windshaper, grazie. L'altro lo pagano i miei cugini dell'High Order.",
	},
	["zep.npc_meet.w38.wind.002"] = {
		"I due ordini bevono sotto lo stesso tetto e si lamentano l'uno dell'altro con la stessa persona. {other} deve sapere tutto.",
		"Ascoltare la gente tutto il giorno, e che nessuno ci trovi mai niente di saggio. A noi Windshaper, con lo stesso mestiere, è andata meglio.",
	},
	["zep.npc_meet.w38.wind.003"] = {
		"Dopo tanto ascoltare senza risposta, mi fa bene che qualcuno, semplicemente, mi rivolga la parola.",
		"Il mio ordine aspetta da anni una voce che dica che cosa serve. La gente lo diceva già, e per poco non me ne accorgevo.",
	},
	["zep.quest_complete.w38.high.001"] = {
		"Su quest'isola una cosa è a posto. L'ordine ha un elenco più lungo di quelle che non lo sono, e l'ho letto. Però una c'è.",
		"Riparare un pilone non è cosa per me. Questo invece sì: è fatto, e fatto bene.",
		"Noi siamo bravissimi a descrivere quel che andrebbe fatto. Avevo dimenticato che effetto fa averlo fatto.",
	},
	["zep.quest_complete.w38.high.002"] = {
		"Finito! Presto, prima che lo sappia una commissione.",
		"Fatto, seguendo le istruzioni alla lettera. Le istruzioni, però, erano scritte male.",
		"È fatta. Se un Windshaper sostiene che si sarebbe fatta da sola, per favore, un sorriso e zitti.",
	},
	["zep.quest_complete.w38.high.003"] = {
		"ripercorre i passaggi dal primo all'ultimo, come davanti a un esaminatore, e si concede una modesta sufficienza.",
		"cerca un errore nel lavoro finito, ne trova uno piccolo e si rallegra all'istante.",
	},
	["zep.quest_complete.w38.high.004"] = {
		"Il mio primo maestro, nell'ordine, dava i voti anche alle commissioni: un punto per farle, uno per farle bene, uno per non parlarne. Il terzo lo perdo sempre.",
		"I magister lo archivierebbero tra i doveri minori. È il cassetto più pieno che hanno, e nessuno ci ha mai scritto un trattato.",
	},
	["zep.quest_complete.w38.wind.001"] = {
		"Finito, e senza consumare un solo pezzo di carta. Ai miei cugini dell'High Order lo farò sapere con calma, tra una portata e l'altra.",
		"Quelli dell'High Order l'avrebbero archiviato sotto qualche lettera. Io conto di ricordarmelo fino a cena, e basta così.",
		"Tutti e due gli ordini diranno che l'idea era loro. Noi Windshaper lasceremo finire gli altri, e poi diremo che era nostra.",
	},
	["zep.quest_complete.w38.wind.002"] = {
		"Fatto. Se poi qualcuno vuole anche un segno degli spiriti, lì c'è da aspettare di più.",
		"Ecco qua. Un nostro anziano, intanto, si sarebbe appena schiarito la voce.",
		"Finito! Noi Windshaper siamo pazienti, che è altra cosa dall'essere lenti. Fatelo sapere ai miei cugini.",
	},
	["zep.quest_complete.w38.wind.003"] = {
		"Gli spiriti tacciono e il lavoro si fa lo stesso. Ne provo orgoglio, per tutti noi, e anche un po' di tristezza, e le due cose stanno vicine.",
		"Un tempo si poteva sperare che una voce dicesse: ben fatto. Ora noi Windshaper ce lo diciamo a vicenda, con un po' d'impaccio. Stiamo migliorando.",
	},
	["zep.quest_complete.w38.wind.004"] = {
		"riferisce in un mormorio, in darnassiano, che il lavoro è fatto, a beneficio dello spirito che ancora ne tenesse il conto.",
		"si stira la schiena e, con la cortesia dei Windshaper, concede al silenzio il tempo di fare obiezioni.",
	},
	["zep.quest_complete.w38.work.001"] = {
		"Il tempo di sistemarmi la cintura, e due strade più in là qualcuno starà già spiegando come avrei dovuto fare.",
		"La voce farà il giro dell'isola prima di me. Mi basta che non storpi il nome.",
		"Su un'isola il lavoro finito è di dominio pubblico. Un'ora, e cominciano ad arrivare le correzioni.",
	},
	["zep.quest_complete.w38.work.002"] = {
		"Finito. Sì, è vero. Sì, proprio io. No, non mi ha aiutato nessuno, e che lo sappia anche mia zia.",
		"Prima di cena ne gireranno tre versioni. La mia è quella corta: è fatta.",
	},
	["zep.quest_complete.w38.work.003"] = {
		"Un cardine, un messaggio, un sacco portato dalla parte giusta. Togli quelli, e vedi quanto dura un paese.",
		"Le grandi imprese si raccontano. Quelle piccole tengono su i tetti.",
		"Valga quel che valga, era una di quelle piccole cose grazie a cui un villaggio resta un villaggio.",
	},
	["zep.quest_complete.w38.work.004"] = {
		"Fatto. Le lamentele sono gradite, purché arrivino a me prima che a tutta la strada.",
		"Chi ci trova un difetto me lo porti pure, con garbo e con un'idea migliore.",
		"Sistemato. Meglio farsi richiamare una volta che sentirsi nominare per una stagione intera.",
	},
	["zep.quest_complete.w38.work.005"] = {
		"si pulisce i palmi sui fianchi e resta lì un po', senza più niente in mano.",
		"gira i polsi finché qualcosa non scrocca, e fa una faccia sollevata.",
	},
	["zep.quest_complete.w38.work.006"] = {
		"Ero {g:il bambino|la bambina} che mandavano fuori mentre i grandi lavoravano. Adesso la porta me la lasciano aperta.",
		"A casa non serviva che fossi un genio. Servivano due mani che si presentassero, e quelle le avevo.",
		"C'è gente, qui, che mi ha insegnato ad allacciarmi gli stivali. Per me conta che adesso possa chiedermi qualcosa.",
	},
	["zep.quest_complete.w38.work.007"] = {
		"Nessuna delle cose che riparavo da {g:bambino|bambina} era mia, e mi sgridavano lo stesso. A quanto pare la lezione era quella.",
		"Le cose antiche le teniamo in comune, e quindi è di tutti anche la polvere da togliere. Lavori come questo sono la polvere.",
		"Ciò che è di tutti finisce trascurato da tutti, avvertiva mia nonna. Perciò lei faceva la sua parte e metà di quella dei vicini.",
	},
	["zep.quest_complete.w38.work.008"] = {
		"Bene. E adesso cosa c'è? È in salita?",
		"E una è fatta. Ce n'è una seconda, o mi posso sedere?",
		"Qui ho finito. Presto, qualcos'altro, prima che mi accorga della stanchezza.",
	},
	["zep.quest_complete.w38.work.009"] = {
		"La lista aveva sette voci. Adesso sono sei, e due le ho messe soltanto per avere qualcosa di facile da cancellare.",
		"Una voce in meno nella lista. Quel vuoto me lo guardo sempre un po', prima di riempirlo.",
	},
	["zep.quest_complete.w38.work.010"] = {
		"Se c'è una paga, spero siano monete. L'ultima volta che un paese mi ha saldato in mercanzia, ho girato una settimana con una sedia.",
		"Monete, cavoli o una parola gentile: non si sa mai cosa tocca, così ho imparato a portarmi una borsa.",
		"Può darsi che ci sia una ricompensa. Lo sostiene la parte di me che fa i conti, e non sarebbe la prima volta che sbaglia.",
	},
	["zep.quest_complete.w38.work.011"] = {
		"Fatto, e fatto bene. Non mi andrebbe di ritrovarmi davanti un mio pasticcio a ogni angolo.",
		"Finito come si deve. Su un'isola un lavoro fatto male non sa dove andare, e torna da te.",
	},
	["zep.quest_complete.w38.work.012"] = {
		"L'ultima parte era dritta? Mi pare di sì. Ci giurerei quasi, di averla controllata.",
		"Continuo a tornarci sopra, come fa la lingua con un dente scheggiato. Andava bene. Probabilmente andava bene.",
		"Ormai non è più in mano mia, e solo adesso mi viene in mente il modo migliore di farlo.",
	},
	["zep.quest_complete.w38.work.013"] = {
		"si stira le pieghe delle maniche col palmo, e con la sinistra si arrende.",
		"si tira su la cintura, ci trova un filo di paglia e lo manda via con un dito.",
		"si pianta le mani sulle reni e si stira finché la schiena non protesta a voce alta.",
	},
	["zep.quest_complete.w38.work.014"] = {
		"Per farsi un nome, qui, basta una finestra rotta. Per farsene uno migliore ci vuole una quarantina di lavori così. Io tengo il conto.",
		"Si ricordano quello che hai combinato a nove anni meglio di quello che hai appena fatto. Sto lavorando sulla media.",
	},
	["zep.quest_complete.w38.work.015"] = {
		"Fatto. Niente favori da segnare: questa è casa.",
		"Finito. Diciamo che era un debito: {g:sono cresciuto|sono cresciuta} con le gentilezze degli altri.",
	},
	["zep.quest_complete.w38.work.016"] = {
		"Su un'isola le facce sono quelle, e le rivedi. Sarà per questo che ho curato anche l'ultimo pezzetto.",
		"Magari fra un anno incrocio chi me l'ha chiesto, e non ne parliamo neanche. Vorrei comunque che avesse tenuto.",
		"In una grande città, se lavori male, cambi strada. Qui le strade sono quelle che sono.",
	},
	["zep.quest_complete.w38.work.017"] = {
		"I forestieri li tengono d'occhio. Ai forestieri che si danno da fare danno altro da fare. Credo che mi abbiano appena {g:promosso|promossa}.",
		"Le usanze si possono chiedere, oppure si accetta un lavoro e le si impara dalle smorfie altrui. Io ho scelto le smorfie.",
	},
	["zep.quest_complete.w38.work.018"] = {
		"Ecco fatto. Niente male, per chi viene da fuori e confonde ancora una porta con l'altra.",
		"Finito. Dalle mie parti adesso si urla. Qui che si fa?",
		"Tutto fatto. Mi si trova dove vanno i forestieri quando smettono di servire.",
	},
	["zep.quest_complete.w38.work.019"] = {
		"Ogni lavoro che finisco qui è anche una ragione in meno per restare. È un conto che cerco di non fare troppo spesso.",
		"Me ne sono {g:accorto|accorta}: per la mia gente lavoro più sodo proprio quando penso di partire.",
		"Si parte meglio senza lasciarsi niente a metà. Sarà quello che sto facendo. E loro, mi sa, l'hanno capito.",
	},
	["zep.quest_complete.w38.work.020"] = {
		"dice piano una parola in darnassiano, di quelle che si usano per chiudere un cancello.",
		"chiude la faccenda mormorando in darnassiano, troppo in fretta perché sia per qualcuno.",
	},
	["zep.quest_complete.w38.work.021"] = {
		"Fatto. Era più piccolo di quel che sembrava, una volta finito di discutere.",
		"E questa è chiusa. Quasi mi dispiace: mi ci stavo affezionando, a lamentarmene.",
	},
	["zep.quest_complete.w38.work.022"] = {
		"C'è un momento in cui una cosa va al suo posto e smette di pretendere. Per quel momento lavorerei una stagione intera.",
		"Niente di storto, niente che avanzi. È una cosa che potrei guardare come altri guardano i quadri.",
	},
	["zep.quest_complete.w38.work.023"] = {
		"Su quest'isola le liti si mettono giù, ma la legna bisogna portarla lo stesso. A un posto così il lavoro fa bene.",
		"Santuario è una bella parola. Però va anche spazzato, sfamato e riparato, e lì posso rendermi utile.",
		"Qui la prima domanda non è da che parte stai. È se hai un momento, e io ce l'avevo.",
	},
	["zep.quest_complete.w38.work.024"] = {
		"Fatto. Adesso posso entrare in casa senza che mi mettano in mano qualcosa da sbucciare?",
		"Ecco, finito. E per risparmiare a tutti le domande: sì, ho mangiato, e no, non ho nessuno per la testa.",
		"La mia buona azione l'ho fatta. Chi ha detto a mio zio che batto la fiacca gli riferisca anche questa.",
	},
	["zep.quest_complete.w38.work.025"] = {
		"La cosa grande non sappiamo ripararla. Così ripariamo tutte le piccole, con gran cura, e non ne parliamo.",
		"Un lavoretto fatto bene, su un'isola a cui ne serve uno grande. E quelli grandi chi li fa? Una volta credevo fossero gli adulti.",
	},
	["zep.quest_complete.w38.work.026"] = {
		"tira una riga in aria con un dito, come a cancellare qualcosa, e infila la mano nella cintura.",
		"si ripassa tutta la faccenda muovendo appena le labbra, e a quanto pare non ci trova buchi.",
		"si tasta tutte le tasche che ha, in cerca di qualcosa che andava consegnato.",
	},
	["zep.quest_complete.w38.work.027"] = {
		"È fatto. Che regga anche quando non ci sarò io a controllarlo.",
		"Finito. Che sia utile, e che il mio nome si stacchi pure quando vuole.",
	},
	["zep.quest_complete.w38.work.028"] = {
		"In un posto così i favori girano in tondo. Io ho messo il mio; fra un mesetto mi torna indietro sotto forma di sottaceti.",
		"Qualcuno ha chiesto e io ho fatto. Poi qualcuno farà una cosa per me, e non si saprà più dire da dove si è cominciato.",
		"I favori non li presto. Li appoggio a terra e guardo da che parte rotolano.",
	},
	["zep.quest_complete.w38.work.029"] = {
		"Se il pezzo di ricambio più vicino sta a un viaggio di skycutter, il lavoro lo fai bene subito. Oppure lo fai due volte e non ne parli.",
		"Quello che si rompe su un'isola aspetta una nave. Si impara a stare attenti anche all'ultimo giro di vite.",
	},
	["zep.quest_complete.w38.work.030"] = {
		"La mia parte è fatta. Dopo di me a chi tocca?",
		"Il mio turno è finito. Sotto con le prossime mani.",
		"Adesso se la veda chi viene dopo. Farò di tutto per non stare lì a controllare.",
	},
	["zep.quest_complete.w38.work.031"] = {
		"I polsi me lo raccontano nei particolari. Li lascio dire: il lavoro l'hanno fatto loro.",
		"Il peso arriva soltanto adesso che è finita. Educato, per un peso, ad aspettare.",
		"Io mi sono {g:fermato|fermata}, ma alle mani non l'ha detto nessuno: stringono qualcosa che non c'è più.",
	},
	["zep.quest_complete.w38.work.032"] = {
		"Tutto qui? Davvero? Avevo fatto spazio per il doppio.",
		"Era questo? E io che ci stavo male da quando ho detto di sì.",
	},
	["zep.quest_complete.w38.work.033"] = {
		"Finito. Lo firmerei, ma con la mia calligrafia ci perderebbe.",
		"Si sappia che la parte precisa è opera mia.",
		"Ecco. Il pezzo storto gli dà carattere, e sul pezzo storto non aggiungo altro.",
	},
	["zep.quest_complete.w38.work.034"] = {
		"si trattiene un po' più di quanto serva, con lo sguardo su niente in particolare.",
		"lascia scendere le spalle, poco per volta, fin dove stanno di solito.",
	},
	["zep.quest_complete.w38.work.035"] = {
		"si raddrizza tutto d'un colpo, come si fa quando potrebbe esserci in giro un vecchio maestro.",
		"se la racconta sottovoce in due versioni: una per i vicini, una per le zie.",
		"si avvia, torna a controllare qualcosa che va benissimo così, e si avvia sul serio.",
	},
	["zep.quest_progress.w38.work.001"] = {
		"Un pezzo è andato. Gli altri se ne stanno zitti, e non mi fido.",
		"Una parte c'è. Niente applausi, manca il resto.",
		"Qualcosa è fatto, ed era il qualcosa facile.",
	},
	["zep.quest_progress.w38.work.002"] = {
		"Mi conoscono da sempre come chi comincia le cose. Per una volta mi si veda almeno nel mezzo.",
		"Mia zia aveva un armadio di scialli lasciati a metà, e un detto in proposito che non finiva mai. Io in quell'armadio non ci voglio stare.",
	},
	["zep.quest_progress.w38.work.003"] = {
		"borbotta quel che resta da fare, prima in un ordine e poi in un altro, e pare preferire il secondo.",
		"stringe una cinghia che era già stretta e si volta verso quello che manca.",
	},
	["zep.quest_progress.w38.work.004"] = {
		"La metà di un lavoro è la parte solitaria. All'inizio c'è gente, alla fine pure.",
		"Questa parte è fatta, e a guardarmi non si direbbe. Il resto rimane in conto.",
		"Sono al punto in cui potrei fare male il resto, e si vedrebbe solo più avanti. Quindi: con calma.",
	},
	["zep.quest_progress.w38.work.005"] = {
		"Se il resto è così, vorrei parlare con chi mi ha detto che era una cosa svelta.",
		"Questa è andata bene. Fin troppo bene. Che cos'ha che non va, la prossima?",
	},
	["zep.quest_progress.w38.work.006"] = {
		"Una parte è fatta. Qui conosco ogni sentiero, e per il resto faccio lo stesso il giro lungo. Si vede che il posto mi piace.",
		"Un pezzo è finito. I vicini mi chiederanno come va, e per una volta potrò dire che va.",
		"Quel pezzo è a posto. Il resto non si fa da solo, come ama dire mio zio dalla sua sedia.",
	},
	["zep.quest_progress.w38.work.007"] = {
		"Tutto fatto. Adesso c'è la strada del ritorno, e il piccolo dubbio di aver capito una cosa per un'altra.",
		"Resta solo da riferire. Mi sono {g:preparato|preparata} la versione modesta, e non mi piace.",
		"C'è tutto. Vado a dirlo, prima che mi venga voglia di migliorarlo.",
	},
	["zep.quest_progress.w38.work.008"] = {
		"Non manca niente. Meglio che lo dica io, prima che ci pensino i vicini.",
		"Tutto finito. Se mi sbrigo, arrivo {g:primo|prima} io con la notizia. Se.",
	},
	["zep.quest_progress.w38.work.009"] = {
		"raddrizza la schiena e riprende la via da cui è {g:venuto|venuta}, col passo di chi ha una risposta.",
		"si allenta il colletto, abbraccia tutta la faccenda con uno sguardo e si rimette in cammino.",
	},
	["zep.quest_progress.w38.work.010"] = {
		"Ora c'è tutto. Le buone notizie non si fanno aspettare.",
		"Finito, fino all'ultima parte. Chi me l'ha chiesto ha aspettato abbastanza.",
		"Questa era l'ultima. La notizia la riporto indietro con delicatezza.",
	},
	["zep.subzone_enter.w38.spot.001"] = {
		"Due vicine di mia nonna non si sono mai messe d'accordo su dove cominci {subzone}. Ho appena passato il confine dell'una e dell'altra.",
		"{subzone}. Due famiglie dicono che è roba loro, e mi hanno {g:sgridato|sgridata} tutt'e due.",
		"{g:Da piccolo|Da piccola} sentivo litigare di là dal muro, e c'entrava sempre {subzone}. Con tutta questa pace, chi lo direbbe.",
	},
	["zep.subzone_enter.w38.spot.002"] = {
		"{subzone}. È un nome che ho imparato a dire prima del mio, e che cosa significhi non lo so neanche adesso.",
		"Da {subzone} mi chiamavano per cena con il nome intero, dalla prima all'ultima sillaba. Una parte di me si chiede tuttora che cosa avesse combinato.",
	},
	["zep.subzone_enter.w38.spot.003"] = {
		"{subzone}. I nomi sono come gli scalini: a forza di passarci sopra, nel mezzo si fanno lisci.",
		"Chi ha dato il nome a {subzone} aveva un motivo, e l'ha detto a qualcuno, che l'ha raccontato un po' più corto. Adesso resta il nome.",
		"{subzone}. In quanti l'avranno detto senza mai ascoltarlo? Lo ripeto piano, una volta sola. È una parola più bella di quanto pensassi.",
	},
	["zep.subzone_enter.w38.spot.004"] = {
		"prova a mezza voce il nome del posto, prima calcando l'inizio e poi la fine, e si tiene il secondo.",
		"entra in {subzone} borbottando una frase, la lascia a metà, e la finisce più piano.",
		"fa quattro passi dentro {subzone}, ne rifà uno all'indietro, e guarda tutto da lì.",
	},
	["zep.subzone_enter.w38.spot.005"] = {
		"{subzone}, dunque. Chissà perché, me l'aspettavo più a sinistra.",
		"Allora la svolta era giusta. Vorrei che qualcuno lo mettesse per iscritto.",
		"{subzone}! L'avevo detto, che era da questa parte. A bassa voce, ma l'avevo detto.",
	},
	["zep.subzone_enter.w38.spot.006"] = {
		"Su quest'isola ho visto scrivere {subzone} in due modi, e tutt'e due le grafie erano sicurissime di sé.",
		"Ci sarà pure un modo giusto di pronunciare {subzone}. Finché non lo sento da qualcuno, mi mangio le sillabe in mezzo.",
	},
	["zep.subzone_enter.w38.spot.007"] = {
		"Certi posti vogliono la voce bassa, altri gli stivali puliti. Su {subzone} nessuno mi ha detto niente, e io faccio tutt'e due le cose.",
		"{subzone}. Una dozzina di passi, e già mi muovo come nella cucina di qualcun altro.",
		"Che cosa ci si aspetta da chi entra in {subzone}? Lo farei volentieri, se solo l'avessero scritto all'ingresso.",
	},
	["zep.subzone_enter.w38.spot.008"] = {
		"Un mio cugino scappò a {subzone} per via di una brocca rotta. Tornò prima che qualcuno si accorgesse della brocca.",
		"{subzone}! Qui devo delle scuse a qualcuno, e non ricordo più a chi.",
		"Una volta dissi a un forestiero che {subzone} è difficile da trovare. A mia discolpa, in quel momento mi ero {g:perso|persa} anch'io.",
	},
	["zep.subzone_enter.w38.spot.009"] = {
		"Qualcuno arrivò a {subzone} quando un nome ancora non c'era, si fermò e posò quello che portava. Tutto il resto è venuto da lì.",
		"A {subzone} c'è chi è entrato di corsa, e chi con una brutta notizia da dare. Rallento un poco, per riguardo ai secondi.",
	},
	["zep.subzone_enter.w38.spot.010"] = {
		"Chiedo scusa, è ancora {subzone}, o sono già {g:uscito|uscita} dall'altra parte?",
		"Di preciso, dov'è che comincia? Mi piacerebbe sapere se sono {g:arrivato|arrivata}.",
	},
	["zep.subzone_enter.w38.spot.011"] = {
		"entra in {subzone} con una mano stretta alla cintura, e qualche passo più in là la lascia andare.",
		"cerca un punto dove non dare fastidio a nessuno, ne prova due, e torna al primo.",
		"arriva a {subzone} e scorre tutto da sinistra a destra, come una lettera scritta in bella grafia.",
	},
	["zep.subzone_enter.w38.spot.012"] = {
		"Mi portarono a {subzone} {g:da piccolo|da piccola}, e mi dissero di tenerlo a mente. Ricordo le parole, e la mano sulla spalla. Il resto l'ho dovuto imparare da capo.",
		"Nell'infanzia il mio permesso arrivava fino a {subzone}. Mi fermavo qui, con la certezza che le cose importanti cominciassero un passo più in là.",
	},
	["zep.subzone_enter.w38.spot.013"] = {
		"Avevo tre cose da sbrigare, e {subzone} non era tra quelle. Eppure eccomi qui, a interessarmi.",
		"Sono solo di passaggio. È così che sono {g:finito|finita} in quasi tutti i posti che valevano la strada.",
		"{subzone}. Non mi manda nessuno e nessuno mi aspetta. Potrei farci l'abitudine.",
	},
	["zep.subzone_enter.w38.spot.014"] = {
		"Mia nonna non entrava a {subzone} senza una parola di riguardo. Dunque: vengo da ospite.",
		"{subzone}, lascerò ogni cosa al suo posto. Anche un po' più in ordine, se lo chiede mia nonna.",
	},
	["zep.subzone_enter.w38.spot.015"] = {
		"si ferma dopo qualche passo dentro {subzone}, con le mani vuote e nessuna fretta di riempirle.",
		"entra piano e si tiene da un lato, come si fa dove altri hanno un lavoro da finire.",
	},
	["zep.subzone_enter.w38.spot.016"] = {
		"{subzone}. Quello che stavo per dire può aspettare che io abbia dato un'occhiata.",
		"Qui, dunque, la gente ci viene apposta. Vorrei sapere per cosa.",
	},
	["zep.victory.w38.high.001"] = {
		"Nel registro dell'ordine occuperà mezza riga. A chi la copierà vorrei far sapere che avevo paura.",
		"La chiamerei pace, ma mi hanno insegnato la precisione. C'è silenzio. Scriverò silenzio.",
		"È finita, e il primo pensiero è andato ai piloni. Alle mie mani ho pensato dopo. Appartenere all'ordine, immagino, è questo.",
	},
	["zep.victory.w38.high.002"] = {
		"Risultato: inequivocabile.",
		"E gli esaminatori dicevano che la prova pratica non l'avrei mai superata.",
		"L'ordine lo vorrà per iscritto, con uno schizzo. E io non so disegnare.",
	},
	["zep.victory.w38.high.003"] = {
		"si rassetta i vestiti, cucitura dopo cucitura, e solo quando anche l'ultima è dritta rilassa le spalle.",
		"ripassa lo scontro in un mormorio, come uno scolaro che ricontrolla un conto, e a un certo passaggio fa una smorfia.",
	},
	["zep.victory.w38.wind.001"] = {
		"Finita! E poi dicono che noi Windshaper siamo quelli tranquilli.",
		"Dite ai nostri anziani che prima ho ascoltato. Per poco, ma ho ascoltato.",
		"I miei cugini dell'High Order lo vorranno per iscritto. Liberi di volerlo.",
	},
	["zep.victory.w38.wind.002"] = {
		"Adesso c'è silenzio. Un Windshaper ne impara di molte specie, e questo è quello in cui si deve una parola a qualcuno.",
		"Va' in pace, qualunque cosa fossi. I miei anziani lo dicono per tutto ciò che muore a Zephras. Di averlo detto, mai un rimpianto.",
		"Era giusto? Una volta la domanda la facevamo agli spiriti. Ora la faccio a me, e a rispondere ci metto parecchio.",
	},
	["zep.victory.w38.wind.003"] = {
		"dice sottovoce il commiato imparato nel suo ordine, senza saltare una parola.",
		"resta in ascolto per un po', per abitudine da Windshaper, poi lascia perdere e torna a sentirci come tutti.",
	},
	["zep.victory.w38.won.001"] = {
		"Chiunque si occupi di questo pezzo di terra, gli devo un'ora di lavoro.",
		"Guarda che disastro. Qualcuno ha un rastrello? Dico sul serio.",
		"Quello che ho buttato all'aria lo rimetto a posto. Basta che mi si dica dov'era.",
	},
	["zep.victory.w38.won.002"] = {
		"passa il fianco dello stivale sul terreno segnato, a spianare il peggio.",
		"si mette a cancellare la strisciata più lunga, tacco e punta, tacco e punta, con molta cura.",
	},
	["zep.victory.w38.won.003"] = {
		"Il guaio di battersi a casa propria è che si sa di chi è il lavoro che si è calpestato.",
		"Ho fatto un macello su un terreno che qualche vicino tiene in ordine. Preferirei un secondo scontro a quella conversazione.",
		"Su quest'isola ho imparato a camminare. E guarda adesso i miei stivali come ne hanno ridotto un pezzo.",
	},
	["zep.victory.w38.won.004"] = {
		"Prima i miei passi, poi il fruscio della stoffa, poi qualcosa di lontano che potrebbe essere un martello. I rumori di sempre tornano senza fretta.",
		"C'era tutto questo silenzio, prima. Non ci avevo fatto caso.",
		"Ho le orecchie ancora piene. I rumori piccoli devono mettersi in fila dietro quelli grossi, e aspettare.",
	},
	["zep.victory.w38.won.005"] = {
		"resta in ascolto finché anche l'ultimo rumore non se n'è andato, e solo allora si muove.",
		"non fa un gesto. Tornano i suoni di ogni giorno, i più piccoli per primi.",
	},
	["zep.victory.w38.won.006"] = {
		"Eccolo, il tremore. Arriva sempre in ritardo, come l'ospite che aspetta che il lavoro sia finito.",
		"Le ginocchia hanno fatto il loro dovere fino a un momento fa. Adesso vogliono parlarne.",
		"Un minuto. Le mani sono sempre le ultime a saperlo.",
	},
	["zep.victory.w38.won.007"] = {
		"preme i palmi sulle cosce, finché il tremito non trova dove andare.",
		"prova a chiudere una fibbia, la manca due volte, e aspetta che le dita si calmino prima di riprovare.",
	},
	["zep.victory.w38.won.008"] = {
		"Passo prima dal pozzo. In questo stato non mi presento a nessuno.",
		"Un pozzo, per favore. Poi le chiacchiere.",
	},
	["zep.victory.w38.won.009"] = {
		"Mia madre diceva sempre che uno scontro non si porta a tavola: si lascia al pozzo, con l'acqua sporca.",
		"Farò il giro lungo, dalla parte del pozzo. Per ora è meglio che non mi si veda in faccia.",
		"Prima mi lavo, poi vado a casa. Vorrei passare la porta senza niente addosso da spiegare.",
	},
	["zep.victory.w38.won.010"] = {
		"Non una parola con mia zia. Tanto lo saprà lo stesso, ma non una parola.",
		"Quando la storia arriverà a Valanaar, sarà uno scontro molto più bello. Chi sono io per fermarla?",
		"Dirò che ho fatto tardi per aiutare un vicino. Quale vicino? Un momento, ci sto pensando.",
	},
	["zep.victory.w38.won.011"] = {
		"Quanto ne racconto? La versione breve è vera. Quella lunga lo è di più, e non fa bene a nessuno.",
		"Una parte la racconterò, una parte la scriverò in una lettera, e una la tengo dov'è.",
	},
	["zep.victory.w38.won.012"] = {
		"Com'è andata? Bene. Fammi un'altra domanda.",
		"Quando lo racconti in giro, il verso che ho fatto lascialo fuori.",
	},
	["zep.victory.w38.won.013"] = {
		"si tasta le tasche una per una, si ferma alla terza, e ci torna sopra con un'espressione preoccupata.",
		"rovescia una tasca, ne esamina il contenuto e lo rimette dentro in un altro ordine.",
		"controlla prima la borsa, poi le costole.",
	},
	["zep.victory.w38.won.014"] = {
		"Ho ancora addosso tutto quello che possiedo. Ho controllato due volte: si fa presto.",
		"Un buco in tasca! Da quando? E che cosa avrò seminato per strada?",
		"Ne esco con un bottone in più. Di chi sarà?",
	},
	["zep.victory.w38.won.015"] = {
		"Nessuno dovrebbe doverci passare sopra. Sgombro io.",
		"Da una parte, e con garbo. È il minimo.",
	},
	["zep.victory.w38.won.016"] = {
		"E questa è fatta. Che cosa veniva dopo? Qualcosa con una corda, mi pare.",
		"Una faccenda in meno. Avrei preferito i piatti.",
		"Finito. Visto da fuori sembrava un lavoro più corto.",
	},
	["zep.victory.w38.won.017"] = {
		"Toccava farlo, come si sistema uno scolo o un cardine. Non fingerò che mi sia piaciuto, né che mi sia pesato quanto dovrebbe.",
		"Niente tamburi, niente discorsi. Era un lavoro, è finito, e vorrei che restasse finito.",
	},
	["zep.victory.w38.won.018"] = {
		"Dunque, che stavo facendo? Qualcosa stavo facendo di sicuro.",
		"Dove l'ho appoggiato? Prima di tutto questo ce l'avevo in mano.",
		"Ero a metà di un pensiero bellissimo. Qualcuno l'ha visto?",
	},
	["zep.victory.w38.won.019"] = {
		"Ho promesso a un vicino di aggiustargli un chiavistello, e guarda che maniche. Dirò che era un chiavistello difficile.",
		"Ho ancora una scala da restituire, con due settimane di ritardo. Adesso, se non altro, ho una scusa decente.",
	},
	["zep.victory.w38.won.020"] = {
		"Qualunque cosa fossi, ci hai messo tutto quello che avevi.",
		"Non ho mai saputo che cosa volessi. Credo che avrei ascoltato.",
		"Riposa. Non c'è più niente da discutere.",
	},
	["zep.victory.w38.won.021"] = {
		"fa un passo indietro da chi è a terra, come ci si scosta da una porta quando deve passare qualcun altro.",
		"china il capo su quel che resta della contesa, e dice qualcosa a voce troppo bassa.",
		"aspetta. Non c'è niente da aspettare, e aspetta lo stesso, le braccia lungo i fianchi.",
	},
	["zep.victory.w38.won.022"] = {
		"Forse aveva un posto dove andare, qualcosa che faceva ogni giorno. Non saprò mai che cosa ho interrotto.",
		"Saprei descrivere come si muoveva, fino all'ultima finta. Su che cosa fosse, non saprei dire una sola cosa vera.",
	},
	["zep.victory.w38.won.023"] = {
		"Berrei un pozzo intero, e poi mi ci sdraierei accanto, senza che nessuno mi rivolgesse la parola.",
		"Dormire. Imposte chiuse, coperta fin sulle orecchie, e chi bussa impari la pazienza.",
	},
	["zep.victory.w38.won.024"] = {
		"Si può parlare tutti un po' più piano? Anch'io, dico.",
		"Niente domande, per un po'. Quando il po' è finito, avviso io.",
	},
	["zep.victory.w38.won.025"] = {
		"Fortuna. Tanta, e di quella buona, sia chiaro.",
		"Di tutto questo, metà l'ho fatta apposta. Circa.",
		"Non chiedermi di rifarlo lentamente. Speravo che qualcuno avesse capito come ho fatto.",
	},
	["zep.victory.w38.won.026"] = {
		"Togli un solo passo fortunato, e questa storia la racconterei diversa. O la racconterebbe qualcun altro.",
		"Ho scartato a sinistra. Perché proprio a sinistra? È la cosa che mi disturba più di tutte.",
		"Una buona parte l'ha fatta la fortuna. Conviene trattarla bene: non è tenuta a ripassare.",
	},
	["zep.victory.w38.won.027"] = {
		"trova uno strappo in una manica, ci infila un dito e lo fa ballare.",
		"si raddrizza tutto addosso: il colletto, la cintura, le falde.",
		"si spolvera i vestiti con grande energia, e si trasferisce quasi tutta la polvere nei capelli.",
	},
	["zep.victory.w38.won.028"] = {
		"Era la camicia buona. Lo dico di tutte, ma questa lo era davvero.",
		"Dietro com'è? Dimmi la verità.",
		"Ago, filo e una persona paziente. In quest'ordine.",
	},
	["zep.victory.w38.won.029"] = {
		"Mio zio giurava che questa stoffa mi avrebbe {g:seppellito|seppellita}. Per ora sono in vantaggio io.",
		"Guarderanno il colletto prima ancora della faccia. Li conosco. Farei lo stesso.",
	},
	["zep.victory.w38.won.030"] = {
		"L'isola è grande quanto prima. Mi aspetto sempre che uno scontro le lasci un segno, e lei tira dritto.",
		"Mi sono {g:battuto|battuta} sulla terra che mi ha visto crescere, e lei non ha preso le parti di nessuno. Un po' ci speravo.",
		"Tanto chiasso, e la mia casa non è più grande né più piccola. Stessi sentieri, stesse porte. Bene.",
	},
	["zep.victory.w38.won.031"] = {
		"Non ha traballato. Con tutto quel pestare i piedi, l'isola non ha nemmeno traballato. Ci facevo caso.",
		"Un pensiero su tre l'ho speso a non indietreggiare troppo. Per gli elfi di qui, i visitatori devono essere una fatica.",
		"Su un'isola così, quanto forte si possono battere i piedi? Qualcuno l'ha mai chiesto?",
	},
	["zep.victory.w38.won.032"] = {
		"Chiedo scusa all'isola. Qui sono ospite, e ho fatto chiasso.",
		"Devo avvisare qualcuno? Dalle mie parti si avvisa l'oste, e finisce sul conto.",
	},
	["zep.victory.w38.won.033"] = {
		"Ah! È andata come dicevo io. Segnatelo, non capita spesso.",
		"Mi concedo la contentezza finché non ho finito di allacciarmi lo stivale.",
		"Orgoglio sì, ma in silenzio. Si sente quanto silenzio?",
	},
	["zep.victory.w38.won.034"] = {
		"si concede un sorriso piccolo, rivolto a terra, e lo mette via.",
		"si allontana un po' più {g:dritto|dritta} del solito, e rovina tutto inciampando nel nulla.",
	},
	["zep.victory.w38.won.035"] = {
		"Su quest'isola una porta si aprirà e si chiuderà come al solito, e chi la apre non ci penserà nemmeno. A me sta bene.",
		"Nessuno ne farà una canzone. La via è un po' più sicura, e la gente ci passerà con il pane sotto il braccio.",
	},
	["zep.victory.w38.won.036"] = {
		"Mia nonna direbbe che tenevo i piedi troppo vicini. E avrebbe ragione.",
		"Gomiti stretti, mento basso, e non fare quella faccia. Sì, nonna.",
		"Nonna, se te lo raccontano: la schiena era dritta. Quasi sempre.",
	},
	["zep.victory.w38.won.037"] = {
		"La donna che mi ha insegnato a stare in guardia mi faceva reggere una scopa dritta mentre parlava. La credevo cattiveria. Vorrei ringraziarla.",
		"Le caviglie si sono ricordate la vecchia lezione prima di me. Qualcuno ha speso ore e ore di pazienza su queste caviglie.",
	},
	["zep.victory.w38.won.038"] = {
		"guarda dalla parte di casa, e si sistema il colletto prima che qualcuno, là, possa vederlo.",
		"mormora qualche parola in darnassiano, con la voce di quando si chiude una casa.",
	},
	["zep.victory.w38.won.039"] = {
		"Se il consiglio vuole un resoconto: è durato poco, e ho usato le buone maniere.",
		"Chiamate un anziano. Anzi no: lo vorrà per iscritto.",
		"E prima che qualcuno cominci: sì, ho gridato. Capita, di gridare.",
	},
	["zep.victory.w38.won.040"] = {
		"ripercorre due volte lo stesso tratto, in cerca di qualcosa che si è staccato dalla cintura.",
		"si siede lì dov'è, gli stivali dritti davanti a sé, e ne studia le punte.",
		"si tira giù le maniche, e a quanto pare finisce lì.",
	},
	["zep.weather_change.w38.work.001"] = {
		"si interrompe a metà di una parola, ascolta, e la finisce più piano.",
		"alza il mento, come in questo momento starà facendo mezza isola.",
		"si porta una mano al colletto, senza decidere se alzarlo o abbassarlo.",
	},
	["zep.weather_change.w38.work.002"] = {
		"Il tempo è girato, e chissà dove c'è un uomo che fa il giro delle sue imposte per vedere se lavorano.",
		"È cambiato. Si guardano le corde, si provano le porte, e chi ha lasciato i panni stesi ci sta pensando adesso.",
		"Là fuori è girato qualcosa. Controllerei le corde, se ne avessi. Controllo i lacci.",
	},
	["zep.weather_change.w38.work.003"] = {
		"Ecco che gira. Mia nonna l'avrà già detto, due volte, a gente che non ascoltava.",
		"È girato! E stavolta quale dei miei zii ci ha preso?",
	},
	["zep.weather_change.w38.work.004"] = {
		"Una volta i nostri anziani sapevano dirti perché cambiava: qualcuno lo diceva a loro. Adesso alzano gli occhi come tutti.",
		"Il tempo è girato senza dire niente a nessuno. È a quel niente che non riesco ad abituarmi.",
	},
	["zep.weather_change.w38.work.005"] = {
		"È cambiato il tempo. Indovino: lo sapevano tutti.",
		"È girato. Gradirei un parere in proposito, ma uno solo.",
		"Ecco, è cambiato. Cambieranno anche i miei piani, appena ne faccio.",
	},
	["zep.weather_change.w38.work.006"] = {
		"Un'isola non può farsi da parte. Il tempo che arriva arriva qui, e la gente continua a riporre gli attrezzi.",
		"Qui non c'è una terra più grande dietro cui ripararsi. Quando il cielo cambia, cambia per tutti i tetti insieme.",
		"Fuori si è spostato qualcosa, e per un momento anche le chiacchiere aspettano di capire che cosa.",
	},
	["zep.weather_change.w38.work.007"] = {
		"guarda in alto, poi intorno, in cerca di un elfo dalla cui faccia si capisca qualcosa.",
		"allarga un po' i piedi, più di quanto un cambio di tempo richiederebbe altrove.",
	},
]==])
