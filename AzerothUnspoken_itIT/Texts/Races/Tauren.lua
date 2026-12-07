-- Base texts in Italian, ADR 0063: the lines of the tauren only (a rule that asks exactly this race and no class). One
-- source per pack, context "race:tauren": built at login only for a character of this race, let go otherwise (LANG-2).
-- The rules are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("race:tauren", "itIT", "base_combat", [==[
	["battle.tauren.01"] = {
		"La Madre Terra mi tiene in piedi. Tu, invece, chi ti sorregge?",
		"Sento la terra sotto gli zoccoli. Lei regge, e io con lei.",
	},
	["victory.tauren.01"] = {
		"Torna alla Madre Terra. Lei non giudica nessuno.",
		"Riposa nell'erba alta. La Madre Terra ha posto per tutti.",
	},
	["lowhp.10"] = {
		"Madre Terra... non ancora. Lasciami finire il cammino.",
		"Sento l'erba che mi chiama giù. Aspetta, Madre. Aspetta ancora un poco.",
	},
	["race.tauren.battle.001"] = {
		"Avanti, allora. Ho la pazienza di una montagna, e smuovermi è due volte più difficile.",
		"Ti servirà di più per spostare un tauren. Chiedi ai centauri.",
		"Ho piantato gli zoccoli. Spingi, se credi di farcela.",
	},
	["race.tauren.battle.002"] = {
		"Madre Terra, rendi saldo il mio braccio. Antenati, tenete limpidi i miei occhi.",
		"Spiriti dei padri dei miei padri, state alle mie spalle adesso.",
		"Voi anziani della mia stirpe, contate i colpi insieme a me.",
	},
	["race.tauren.battle.003"] = {
		"abbassa le corna e raspa una volta il terreno, come un toro delle pianure sul punto di caricare.",
		"sbuffa, e basta quel suono a far sobbalzare la polvere attorno agli zoccoli.",
		"si erge in tutta la sua statura, cosa che richiede un po' di tempo, e lascia che il nemico ne guardi ogni palmo.",
	},
	["race.tauren.lowhp.001"] = {
		"Sanguino, sì. Cado, no. Non ancora.",
		"Nelle pianure, ferito vuol dire più lento. Non vuol dire finito.",
		"Ho preso cornate peggiori di questa. Eppure sono ancora in piedi.",
	},
	["race.tauren.threat.001"] = {
		"Mi arrabbio molto lentamente. Tu hai appena consumato tutta la mia pazienza.",
		"Vattene. Non lo ripeto, e non ce ne sarà bisogno.",
	},
	["race.tauren.victory.001"] = {
		"Fatto. Dammi un momento: i cuori grandi rallentano con calma.",
		"È finita. Un tauren si raffredda come un sasso al sole: piano piano.",
		"Ecco fatto. Lasciami riprendere fiato. C'è parecchio di me da riempire.",
	},
	["race.tauren.victory.002"] = {
		"Qualunque cosa fosse, ha lottato per vivere. Merita un attimo di silenzio prima che io riparta.",
		"Il cerchio gira: qualcosa finisce, la terra lo accoglie, qualcos'altro cresce. Io stavo solo dove il cerchio girava.",
		"Nessun orgoglio in questo, solo il lavoro. I miei anziani mi hanno insegnato a tenerli separati.",
	},
	["race.tauren.victory.003"] = {
		"Nelle pianure il vento soffia più forte di te. Avanti il prossimo!",
		"Ah! Un cucciolo di kodo mi ha spinto più forte.",
	},
	["race.tauren.battle.w08.001"] = {
		"Per Mulgore, e per ogni tauren che cammina lontano da lì!",
		"Per le pianure che mi hanno {g:cresciuto|cresciuta}, hai scelto la strada sbagliata!",
	},
	["race.tauren.battle.w08.002"] = {
		"La stazza non è tutto. Nel mio caso, però, è un buon inizio.",
		"{g:Grosso|Grossa}, sì. {g:Lento|Lenta}, no. Quasi tutti imparano la seconda cosa troppo tardi.",
		"Non farti ingannare dalla mole. Del resto, ci cascano tutti.",
	},
	["race.tauren.battle.w08.003"] = {
		"pesta una volta, forte, e il terreno risponde con un tonfo sordo che si sente fin sotto le suole di chi è vicino.",
		"lancia un ruggito cupo dal fondo del petto, una sfida vecchia quanto le pianure, e sposta tutto il peso in avanti.",
		"fa ruotare le spalle massicce e avanza col passo regolare, inarrestabile, di una mandria in fuga che ha deciso dove andare.",
	},
	["race.tauren.battle.w08.004"] = {
		"Respira come insegnano gli anziani di Mulgore: lento dentro dal naso, lento fuori. La lotta non arriva prima se hai fretta.",
		"Calma. Una mandria in corsa comincia da un solo zoccolo. Scegli dove posarlo.",
		"Prima la pazienza. Le pianure premiano chi aspetta la carica, non chi la comincia.",
	},
	["race.tauren.battle.w08.005"] = {
		"Madre Terra, chiunque cada qui, accoglilo con dolcezza. Preferirei non fossi io.",
		"Madre Terra, guarda. Mi piacerebbe darti qualcosa di cui andare fiera.",
		"Madre Terra, questo terreno è tuo. Che io non lo disonori.",
	},
	["race.tauren.battle.w08.006"] = {
		"Il mio popolo ha percorso Mulgore da un capo all'altro per generazioni. Io posso passare attraverso di te.",
		"I kodo non si fermano per le cose piccole. Nemmeno io.",
		"Fuori dalla mia strada. Un tauren in marcia è una valanga lenta.",
	},
	["race.tauren.battle.w08.007"] = {
		"Ah, compagnia. Cominciavano ad addormentarmisi gli zoccoli.",
		"Bene. I miei zoccoli scalpitavano.",
		"Stagione di caccia, allora. Solo che a scegliere sono io.",
	},
	["race.tauren.battle.w08.008"] = {
		"espira a lungo dalle narici dilatate, piano e a fondo, e si fa immobile prima del primo colpo.",
		"sbuffa un soffio breve, le orecchie appiattite, tutto il grande corpo raccolto come un toro davanti al cancello.",
		"abbassa la testa e soffia un lungo respiro verso terra, come un toro che decide come finirà la giornata.",
	},
	["race.tauren.battle.w08.009"] = {
		"Il mio popolo ha resistito ai centauri per generazioni. Io posso resistere a te per un minuto.",
		"Uomini-cinghiale, centauri, Grimtotem: ci hanno provato tutti. Aggiungiti alla lista.",
	},
	["race.tauren.battle.w08.010"] = {
		"Fare di me un muro. Tutto ciò che vuole passare deve prima attraversare un tauren.",
		"Tutto questo peso serve a qualcosa. Che serva a restare qui.",
		"Abbastanza {g:grosso|grossa} da bloccare una porta, abbastanza da bloccare anche questo. Piantarsi e tenere.",
	},
	["race.tauren.battle.w08.011"] = {
		"Senti? È il mio cuore che batte come un tamburo. Batte più forte del tuo.",
		"Il mio popolo ha i tamburi, per queste cose. Mi arrangerò col battito del cuore.",
	},
	["race.tauren.battle.w08.012"] = {
		"scuote la testa una volta, le corna che fendono l'aria, e tutta la pazienza delle pianure {g:gli|le} sparisce dagli occhi.",
		"prende fiato finché il petto non si tende come la pelle di un tamburo, poi lo libera in un ruggito che rotola lungo il terreno.",
	},
	["race.tauren.battle.w08.013"] = {
		"Se questa è la mia ultima caccia, la terra sa già dove trovarmi.",
		"Non ho paura dell'erba sopra di me. Solo che non la voglio ancora.",
		"Ogni caccia può essere l'ultima. Gli anziani dicono che per questo ci si entra a occhi aperti.",
	},
	["race.tauren.battle.w08.014"] = {
		"Un altro che pensa che un tauren sia un bersaglio lento. Lascio che si goda l'idea ancora un momento.",
		"Mirano sempre al centro. Con un tauren il centro è molto grande. Giusto, in effetti.",
	},
	["race.tauren.battle.w08.015"] = {
		"Thunder Bluff sta sulla roccia alta per un motivo. Anch'io.",
		"Non mi sposti. Vengo da una città costruita sulle rupi.",
		"Le rupi non si scansano. E nemmeno chi ci vive sopra.",
	},
	["race.tauren.battle.w08.016"] = {
		"Qui qualcosa morirà. La caccia insegna a ringraziarlo, chiunque di noi due sia.",
		"Qualunque cosa cada, dopo renderò grazie. È il patto che il mio popolo tiene con la caccia.",
	},
	["race.tauren.battle.w08.017"] = {
		"Mh. Non sei un plainstrider, ma andrai bene lo stesso.",
		"Non era quello che stavo cacciando, ma non sono {g:schizzinoso|schizzinosa}.",
	},
	["race.tauren.battle.w08.018"] = {
		"si pianta nel terreno come se ci mettesse radici, zoccoli larghi, testa bassa, in attesa.",
		"si abbassa un poco, il peso ripartito su entrambi gli zoccoli, {g:solido|solida} come una pietra eretta delle pianure.",
	},
	["race.tauren.lowhp.w08.001"] = {
		"Un tauren cade come un vecchio albero: piano, e non oggi.",
		"Ci vuole parecchio per abbattere qualcosa di questa stazza. Non ci sei ancora.",
		"{g:Ferito|Ferita}, sì. Ma c'è ancora tanto di me da attraversare.",
	},
	["race.tauren.lowhp.w08.002"] = {
		"Il terreno sembra così morbido, da qui. Non sdraiarti. Non azzardarti a sdraiarti.",
		"Le gambe chiedono di inginocchiarsi. Di' loro di no. Ci si inginocchia dopo, per ringraziare, non adesso.",
	},
	["race.tauren.lowhp.w08.003"] = {
		"Mi hai fatto arrabbiare e girare la testa insieme. Solo una delle due cose passerà.",
		"Va bene, sanguino. Hai fatto sanguinare un tauren, e di rado finisce bene per qualcuno.",
		"Questo è il momento in cui tutti si aspettano che un tauren crolli. Le aspettative non le ho mai sopportate.",
	},
	["race.tauren.lowhp.w08.004"] = {
		"ondeggia come un grande albero nel vento forte, poi pianta gli zoccoli e si rifiuta di cadere.",
		"respira a folate spezzate, il sangue che scurisce il pelo, ma la testa si rialza, corna comprese.",
		"barcolla di mezzo passo, ritrova il terreno con tutto il peso, e resta in piedi per pura testardaggine.",
	},
	["race.tauren.lowhp.w08.005"] = {
		"Madre Terra, non sono {g:pronto|pronta} a coricarmi in te. Aspettami ancora un po'.",
		"Madre di tutti noi, ti sento. Non adesso. Verrò da te un giorno sui miei zoccoli, non così.",
	},
	["race.tauren.lowhp.w08.006"] = {
		"Fai sanguinare un tauren e gli insegni solo a caricare più forte!",
		"Ecco il sangue. Adesso facciamo sul serio tutti e due.",
	},
	["race.tauren.lowhp.w08.007"] = {
		"Rallenta, dentro. Il panico è una mandria in fuga: travolge chi l'ha fatta partire.",
		"Le pianure insegnano almeno questo: quando sanguini, non correre alla cieca. Respira. Guarda. Scegli.",
	},
	["race.tauren.threat.w08.001"] = {
		"Le mandrie in fuga si dividono attorno a un tauren che resta fermo. E tu sei molto meno di una mandria.",
		"Vattene. Preferisco lasciarti all'erba piuttosto che metterti sotto.",
		"Allontanati. Un tauren avverte una volta sola; il secondo avvertimento lo danno gli zoccoli.",
	},
	["race.tauren.threat.w08.002"] = {
		"Alla fine la Madre Terra si riprende tutto. Non chiedermi di farle fretta.",
		"Girati e vattene, e oggi la terra non dovrà farti posto.",
	},
	["race.tauren.victory.w08.001"] = {
		"Grazie per la lotta. Il mio popolo chiude così una caccia, e non sarò io a perdere l'abitudine.",
		"Una parola di ringraziamento per ciò che è caduto. La caccia la chiede a ogni tauren, anche dopo una lotta che nessuno voleva.",
	},
	["race.tauren.victory.w08.002"] = {
		"resta un momento accanto a chi è caduto con una mano alzata, il palmo aperto, nel ringraziamento silenzioso delle pianure.",
		"china il capo su quell'immobilità per lo spazio di un respiro, poi si volta.",
	},
	["race.tauren.victory.w08.003"] = {
		"Ah. Hai combattuto come un uomo-cinghiale col dente avvelenato. Lo rispetto.",
		"Bella lotta. Mi ricorderò di te quando sarò {g:vecchio e noioso|vecchia e noiosa}.",
		"Fiato! Più fatica che rincorrere un kodo scappato.",
	},
	["race.tauren.victory.w08.004"] = {
		"Il cuore rallenta come rallenta una mandria: prima quelli in testa, poi gli altri. Dagli tempo.",
		"Il respiro mi torna a grandi sorsi lenti, come acqua che riempie l'impronta di uno zoccolo.",
		"Respiri lenti. Dentro dal naso, fuori come un kodo in cima alla salita della rupe.",
	},
	["race.tauren.victory.w08.005"] = {
		"Dillo agli altri che qui c'è un tauren. Che ci pensino due volte.",
		"Il prossimo farà bene a portarsi gli amici. Tanti amici.",
		"Giù, e resta giù. Le pianure crescono gente dura.",
	},
	["race.tauren.victory.w08.006"] = {
		"È finita. Nelle pianure non ci si vanta: si controlla il vento e si va avanti.",
		"Finita. Gli anziani direbbero: non restargli sopra troppo a lungo, o finisci per credere che il mondo giri grazie a te.",
	},
	["race.tauren.victory.w08.007"] = {
		"Ed ecco perché non si spaventa un tauren.",
		"Lezione per il prossimo: mai mettersi fra un tauren e la sua strada.",
		"Dovevi girarmi intorno. Quasi tutti lo fanno.",
	},
	["race.tauren.victory.w08.008"] = {
		"scuote la criniera e lascia che il calore della lotta {g:gli|le} evapori di dosso piano piano.",
		"pianta entrambi gli zoccoli e resta lì a respirare come un mantice, enorme e senza fretta.",
	},
	["race.tauren.victory.w08.009"] = {
		"Anche una morte necessaria pesa. Il mio popolo non finge il contrario, e io nemmeno.",
		"Ogni vita che la terra si riprende lascia un po' di peso su chi l'ha mandata là. Va bene. Il peso lo so portare.",
		"Finita. Ne porterò il peso per un po', come dicono gli anziani che un cacciatore deve fare, e poi lo poserò.",
	},
	["race.tauren.victory.w08.010"] = {
		"Cairne custodisce la pace del suo popolo. Qui ne ho custodita un po' anch'io.",
		"Un'altra storia per i narratori di Thunder Bluff, se la vogliono. Preferirei la raccontassero breve.",
	},
	["race.tauren.victory.w08.011"] = {
		"È andata bene. Sono {g:inciampato|inciampata} nei miei stessi zoccoli una volta sola, e nessuno ha visto.",
		"Niente male. Con un po' più di grazia mi scambierebbero per un elfo della notte. Un elfo della notte molto grosso.",
	},
	["race.tauren.victory.w08.012"] = {
		"Madre Terra, è finita. Volgi gli occhi altrove: qui non c'è più niente da vedere.",
		"È finita. Che An'she e Mu'sha guardino con benevolenza ciò che resta di questo posto.",
	},
	["race.tauren.victory.w08.013"] = {
		"Ogni lotta rende gli zoccoli un po' più sicuri. È così che un vitello impara il passo della mandria, dicono i mandriani.",
		"Una lotta in più, un po' di forza in più. Le pianure sono maestre pazienti, e non lasciano mai saltare una lezione.",
	},
	["race.tauren.victory.w08.014"] = {
		"Finita. La mandria non si ferma perché è caduto un lupo; nemmeno io.",
		"Bene. Si riprende a camminare. Un tauren è più contento con tante leghe sotto gli zoccoli.",
		"Sistemata. Allora, dove stavo andando? Ah, già. Avanti.",
	},
	["race.tauren.victory.w08.015"] = {
		"scuote un orecchio, come per scacciare una mosca, e si guarda intorno in cerca d'altro che abbia voglia di guai.",
		"inclina la testa verso il nemico caduto con blanda curiosità, come un kodo che guarda lo steccato appena attraversato.",
	},
	["race.tauren.victory.w08.016"] = {
		"Il vento passerà su questo punto come se niente fosse. Nelle pianure ho imparato a trovarlo consolante.",
		"Presto non ne resterà traccia. La terra dimentica le liti più in fretta di tutti noi. Il mio popolo lo chiama misericordia.",
	},
	["race.tauren.victory.w08.017"] = {
		"Zoccoli, corna e un brutto carattere. Li hai incontrati tutti e tre.",
		"Ecco cosa succede quando svegli il carattere di un tauren. Ci mette tanto a svegliarsi, e ancora di più a riaddormentarsi.",
	},
]==])

NS:RegisterContextTexts("race:tauren", "itIT", "base_spells", [==[
	["race.tauren.attack.001"] = {
		"Senti il peso delle pianure!",
		"Questo arriva da Mulgore!",
		"Giù, come l'erba sotto la mandria!",
	},
	["race.tauren.buff.001"] = {
		"Va', con la forza della Madre Terra sotto i piedi.",
		"Ecco. Adesso stai in piedi un po' più come una montagna.",
	},
	["race.tauren.heal.001"] = {
		"Respira. La terra guarisce piano, ma guarisce sempre.",
		"Piano. Lascia che la ferita si chiuda come l'erba si richiude su un sentiero.",
	},
	["race.tauren.heal.w06.001"] = {
		"Riposa un momento. La Madre Terra è paziente con chi è ferito, e io con lei.",
		"Appoggiati a me, se serve. Queste spalle sono fatte per portare pesi.",
		"Piano. Anche i kodo si fermano, dopo una lunga marcia.",
	},
	["race.tauren.buff.w07.001"] = {
		"Zoccoli ben piantati. Venga pure quel che deve venire.",
		"Ho i piedi piantati come i grandi totem di Thunder Bluff. Spingete pure.",
	},
	["race.tauren.heal.w07.001"] = {
		"Gli anziani di Mulgore dicono che una ferita è solo la terra che ti chiede di camminare più piano per un po'.",
		"A Mulgore gli anziani insegnano che il dolore è il modo in cui la Madre Terra frena un passo troppo frettoloso. Più piano, allora.",
	},
	["race.tauren.attack.w08.001"] = {
		"Eccoti un saluto da Mulgore!",
		"Riporta questo a chi ti ha mandato, coi complimenti di un tauren!",
		"Un altro, e più pesante!",
	},
	["race.tauren.attack.w08.002"] = {
		"mette tutto il suo considerevole peso dietro al colpo.",
		"si spinge avanti con uno sbuffo, e tutta la mole del tauren segue il colpo.",
		"colpisce con la calma certezza di un albero che cade.",
	},
	["race.tauren.attack.w08.003"] = {
		"Ancora. Paziente come la mandria, pesante come la mandria.",
		"Colpire, respirare, colpire. Come zoccoli sul terreno duro, regolari e senza fine.",
		"Un colpo, poi il successivo. Una mandria in corsa non è che tanti piccoli passi nella stessa direzione.",
	},
	["race.tauren.attack.w08.004"] = {
		"Lenti, i tauren? Riprova a dirlo.",
		"Sono {g:grosso|grossa}. Non vuol dire che sbaglio mira.",
	},
	["race.tauren.buff.w08.001"] = {
		"Qualcosa si assesta, profondo come radici. Bene. Adesso la strada.",
		"{g:Pronto|Pronta}. Le pianure mi hanno insegnato a prepararmi prima della mandria in fuga, non durante.",
		"Ci siamo. Un tauren si prepara come la mandria si prepara alla stagione secca: presto, e senza lamentarsi.",
	},
	["race.tauren.buff.w08.002"] = {
		"{g:Pronto|Pronta}. Qualunque cosa la strada mi lanci, dovrà lanciarla contro un tauren.",
		"Ecco. Tutta questa stazza, pronta in un colpo solo. È un bel po' di prontezza.",
	},
	["race.tauren.buff.w08.003"] = {
		"fa ruotare il collo finché non scrocchia, poi aspetta ancora un momento, lasciando che la prontezza {g:gli|le} scenda nelle ossa.",
		"batte una volta ogni zoccolo, prima il sinistro poi il destro, saggiando il terreno come si fa prima di una lunga camminata.",
	},
	["race.tauren.buff.w08.004"] = {
		"Va' con un po' di selvatico dentro, {target}. Ti custodirà.",
		"Ecco. Portalo con te: è un dono che la terra ti fa attraverso me.",
	},
	["race.tauren.buff.w08.005"] = {
		"Un'altra persona pronta per la strada. A un tauren piace una mandria ben preparata.",
		"Dovrebbe reggere per un po'. Come una buona pelle tesa su un palo di tenda: te ne dimentichi finché non si alza il vento.",
	},
	["race.tauren.heal.w08.001"] = {
		"Si rimargina. Il cuoio del mio popolo ricresce spesso: siamo fatti per le spine e le strade lunghe.",
		"La pelle dei tauren è spessa e le ossa ancora di più. Questo si salderà.",
		"Il corpo di un tauren è una cosa testarda. Guarisce per dispetto, credo.",
	},
	["race.tauren.heal.w08.002"] = {
		"Meglio. C'era parecchio tauren da rattoppare.",
		"Ecco. Per rimettere in sesto qualcosa della mia stazza ci vuole pazienza, e io ne sono {g:fatto|fatta}.",
		"Bene. Corpi grandi, riparazioni grandi: per fortuna il mio sta fermo mentre lo aggiusto.",
	},
	["race.tauren.heal.w08.003"] = {
		"Grazie, Madre Terra, per un corpo che guarisce. Cercherò di dargli meno motivi per farlo.",
		"La Madre Terra ci ha fatti per guarire. Le sono {g:grato|grata}, anche quando la faccio lavorare sodo.",
		"Madre Terra, hai dato al mio popolo un cuoio spesso per un motivo. Continuo a scoprire quale.",
	},
	["race.tauren.heal.w08.004"] = {
		"Che sbadataggine. Il plainstrider che finisce in un rovo impara; dovrei avere almeno il cervello di un plainstrider.",
		"Un cacciatore delle pianure riderebbe di questa ferita. Non della ferita: di come me la sono fatta.",
	},
	["race.tauren.heal.w08.005"] = {
		"Basta così. La mandria va avanti, e io con lei.",
		"Di nuovo sui miei zoccoli. C'è ancora terreno da coprire.",
		"Bene. Adesso il resto di me può raggiungere la parte che è ancora arrabbiata.",
	},
	["race.tauren.heal.w08.006"] = {
		"lascia andare un lungo respiro brontolante e fa ruotare le grandi spalle, per sentire se tutto gira ancora come deve.",
		"flette una mano enorme, poi l'altra, e approva con un grugnito sommesso.",
		"sposta il peso da uno zoccolo all'altro, piano, mentre il dolore defluisce dal grande corpo.",
	},
	["race.tauren.heal.w08.007"] = {
		"Tanta stoffa da farci una vela, solo per fasciare un braccio di tauren. I mercanti di stoffa ci devono adorare.",
		"Una benda fatta per un umano mi fa a malapena il giro del polso. Ne annodo due e la chiamo arte.",
	},
	["race.tauren.heal.w08.008"] = {
		"Per un tauren è a malapena un sorso. Dovrebbero venderle a secchi.",
		"Bottiglietta minuscola, tauren enorme. I conti non tornano, ma la pozione funziona.",
	},
	["race.tauren.heal.w08.009"] = {
		"Chiusa. Gli anziani dicono che ogni cicatrice è una storia che il corpo custodisce per te. Il mio comincia a diventare chiacchierone.",
		"Un altro segno da portare. In Mulgore i cacciatori più vecchi portano i loro senza farne un dramma; ci proverò anch'io.",
	},
	["race.tauren.heal.w08.010"] = {
		"Il dolore passa come un vento secco su Mulgore. Piega l'erba; le radici non le porta mai via.",
		"Passerà. Le pianure vedono cento venti caldi in un'estate e sotto restano verdi.",
	},
	["race.tauren.heal.w08.011"] = {
		"Non muoverti, {target}. La Madre Terra è lenta, ma non le sfugge niente.",
		"Piano. Lascia lavorare la terra: ripara le cose da molto prima di tutti noi.",
		"Ecco. Ti farà male come a un plainstrider che ha perso una corsa, ma camminerai.",
	},
	["race.tauren.heal.w08.012"] = {
		"Dammi il braccio. No, non ho intenzione di sederci sopra.",
		"Sei a posto. La prossima volta mettiti dietro di me: lì dietro c'è spazio in abbondanza.",
		"Tutto rattoppato. Cerca di farti colpire meno: non posso tirarlo fuori dal nulla all'infinito.",
	},
	["race.tauren.heal.w08.013"] = {
		"china la grande testa verso chi è ferito e mormora alla Madre Terra nella lingua bassa delle pianure.",
		"posa una mano enorme e attenta accanto alla ferita e canticchia nel profondo del petto, un suono come di zoccoli lontani.",
		"parla piano alla terra, poi a chi è ferito, con la stessa voce paziente.",
	},
	["race.tauren.heal.w08.014"] = {
		"In Mulgore si dice che un guaritore è solo qualcuno che smette di camminare per un altro. Io mi sono {g:fermato|fermata}.",
		"Curare qualcuno è come dividere l'acqua su una strada arida. Nessuno tiene il conto, e tutti se lo ricordano.",
	},
	["race.tauren.heal.w08.015"] = {
		"Di nuovo in forze. La mandria è più forte con te dentro.",
		"Forza, {target}. Nelle pianure nessuno resta indietro.",
		"Vai. La Madre Terra non ti ha rimesso in sesto perché te ne restassi lì a guardare.",
	},
	["race.tauren.heal.w08.016"] = {
		"Gli spiriti sono stati gentili, poco fa. Li ringrazierò quando ci sarà tempo, e il tempo non c'è mai.",
		"Un'altra ferita chiusa. La Madre Terra presta, non regala mai. Un giorno avrò un debito enorme.",
	},
	["race.tauren.rezother.w08.001"] = {
		"La Madre Terra ti restituisce, per questa volta. Alzati piano.",
		"Non ancora. La terra ha detto non ancora, e io sono d'accordo con lei.",
		"Respira. L'erba può aspettarti ancora un po'.",
	},
	["race.tauren.rezother.w08.002"] = {
		"Credo che lo spirito avesse già voltato il viso. Ho chiamato, e si è girato a guardare.",
		"Il mio popolo dice che i morti percorrono la lunga strada verso gli antenati. Questo spirito l'ho chiamato dai suoi primi passi.",
		"La vita è rientrata come acqua nella terra secca: piano, e poi tutta insieme. La Madre Terra l'ha permesso.",
	},
	["race.tauren.travel.w08.001"] = {
		"Il mio popolo ha camminato per generazioni per arrivare da qualche parte. Io chiudo la mano su una pietra e salto il cammino. Gli antenati avrebbero qualche domanda.",
		"Una strada intera ripiegata in un sassolino. Da qualche parte un anziano di Mulgore sta scuotendo la testa cornuta.",
		"La pietra si scalda, e una settimana di cammino semplicemente non succede. I tauren che attraversarono Kalimdor a piedi lo chiamerebbero imbrogliare, e avrebbero ragione.",
	},
]==])

NS:RegisterContextTexts("race:tauren", "itIT", "base_life", [==[
	["death.tauren.01"] = {
		"Madre Terra... ritorno a te...",
		"L'erba è morbida sotto di me. Madre Terra, è la tua mano?",
	},
	["rez.tauren.01"] = {
		"La Madre Terra mi ha restituito al cammino. Camminerò con più rispetto.",
		"La terra mi ha rimesso in piedi. Le devo un passo più leggero.",
	},
	["race.tauren.levelup.w08.001"] = {
		"Più forte. Come un vitello che cresce dentro la mandria: non lo vedi succedere, e poi un giorno tieni il passo di quelli in testa.",
		"Un po' più di me rispetto a ieri. Gli anziani dicono che un tauren non smette mai di crescere, rallenta soltanto. Oggi ci credo.",
	},
	["race.tauren.levelup.w08.002"] = {
		"Ancora più {g:grosso|grossa}, in qualche modo. Porte del mondo, vi chiedo scusa in anticipo.",
		"Di nuovo più forte. Qualcuno avverta i soffitti bassi.",
	},
]==])

NS:RegisterContextTexts("race:tauren", "itIT", "base_exploration", [==[
	["zone.plains.02"] = {
		"L'erba si piega e si rialza. Così ci ha insegnato la Madre Terra.",
		"Pestate leggeri. Sotto l'erba la Madre Terra riposa, e il suo sonno nutre tutti noi.",
	},
	["muse.tauren.01"] = {
		"Ogni zoccolo lascia un'impronta, e la pioggia la cancella. La terra resta.",
		"Prendi dalla terra quanto ti serve, e restituisci quanto puoi. Il resto viene da sé.",
	},
	["race.tauren.muse.001"] = {
		"Se chiudo gli occhi sento ancora l'erba di Mulgore che fruscia contro le zampe dei kodo. Certi suoni si portano dentro, come l'acqua in un otre.",
		"Ero ancora {g:un vitello|una vitella} quando vidi per la prima volta le pianure dall'alto delle rupi. Ho camminato tanto, da allora, e niente mi è sembrato altrettanto vasto.",
		"L'odore di una mandria: sterco caldo e salvia pestata. Un tempo non l'avrei chiamato un buon profumo. Adesso darei parecchio per sentirlo ancora.",
	},
	["race.tauren.muse.002"] = {
		"La gente più piccola mi chiede sempre se pesto forte. Solo sui loro piedi, e solo per sbaglio.",
		"Ogni sedia su cui mi siedo scricchiola un avvertimento. Io preferisco prenderlo per un saluto.",
	},
	["race.tauren.muse.003"] = {
		"An'she di giorno, Mu'sha di notte: i due occhi della Madre Terra, così mi hanno insegnato. Ovunque io vada, uno dei due è aperto.",
		"Il sole e la luna sono gli occhi della Madre Terra. Non ho mai camminato senza essere {g:guardato|guardata}, e per lo più è un conforto.",
		"Gli anziani dicono che il sole e la luna sono i suoi occhi. Allora non c'è strada tanto lontana dove lei non possa vedermi.",
	},
	["race.tauren.muse.004"] = {
		"Accanto al fuoco gli anziani intrecciano piume nelle criniere dei giovani e pronunciano il nome di ogni antenato. Metà dei nomi che mi sono stati affidati li ho dimenticati. Gli antenati, credo, sanno aspettare.",
		"Dentro di me le vecchie voci continuano a contare la mia stirpe, nome dopo nome. Se faccio abbastanza silenzio, quasi le sento al lavoro.",
	},
	["race.tauren.muse.005"] = {
		"Un cacciatore del mio popolo ringrazia la bestia prima del coltello, e poi di nuovo dopo. Non ho mai trovato un motivo per smettere.",
		"La caccia prende una vita, e a quella vita dobbiamo delle parole. Un uccello delle pianure, un kodo, un lupo della prateria: ognuno ha avuto il mio grazie.",
		"Uccidere netto, non sprecare nulla, ringraziare. Era tutta qui la lezione, e mi ci sono voluti anni per impararla.",
	},
	["race.tauren.muse.006"] = {
		"Il mio popolo misurava un viaggio in giorni di cammino e in sonni sotto il cielo aperto. Tutti gli altri, a quanto pare, lo misurano in lamentele.",
		"Un tauren non fugge mai da uno scontro. Se ne allontana camminando molto in fretta, che è tutta un'altra cosa.",
	},
	["race.tauren.muse.007"] = {
		"Ovunque mi porti la strada, una parte di me è ancora sulla mesa, a guardare l'erba che diventa d'argento quando il vento la rovescia.",
		"Sotto le rupi di Mulgore c'è un punto dove l'aria sa d'acqua e di pietra. Ci torno con la mente più spesso di quanto ammetta.",
	},
	["race.tauren.muse.008"] = {
		"posa per un attimo il largo palmo sulla terra, come per accertarsi che qualcuno, là sotto, ci sia ancora.",
		"china il grande capo e mormora qualche parola alla terra, come si saluta un anziano incontrato per strada.",
		"batte piano uno zoccolo, una volta sola, e attende un istante, come se aspettasse una risposta dal suolo.",
	},
	["race.tauren.muse.009"] = {
		"Quando i centauri ci tenevano stretti, furono gli orchi a schierarsi con noi. Un debito così non lo dimentico, e nemmeno Cairne.",
		"Cairne tese la mano a Thrall quando pochi l'avrebbero fatto. Più strade percorro, più saggezza vedo in quella mano.",
	},
	["race.tauren.muse.010"] = {
		"La pazienza viene dalle pianure. L'erba non ha fretta, e alla fine copre tutto.",
		"Il mio popolo ha imparato ad aspettare che passi la stagione secca. Quasi tutti i guai sono una stagione secca che grida più forte.",
		"I giovani vogliono sempre correre avanti. Il vecchio kodo in coda alla mandria arriva lo stesso.",
	},
	["race.tauren.muse.011"] = {
		"Quando tornerò alla terra, spero di tornarci {g:leggero|leggera}. Poco di dovuto, poco di preso, qualche buona orma lasciata alle spalle.",
		"Un giorno l'erba crescerà tra le mie ossa, ed è giusto così. Fino ad allora, ho intenzione di camminare.",
		"Il mio popolo non teme il ritorno alla terra. Chiediamo soltanto di arrivarci dopo aver vissuto come si deve.",
	},
	["race.tauren.muse.012"] = {
		"Le mie corna hanno abbattuto più lanterne che nemici. Ho smesso di scusarmi con i locandieri: ormai sospirano e basta.",
		"Chinarmi sotto gli architravi, badare alle corna sotto i rami bassi. Il mondo non è stato misurato su un tauren, ma io mi ci faccio stare.",
	},
	["race.tauren.subzone_enter.001"] = {
		"{subzone}. Leggo questo posto come il mio popolo legge ogni tratto di terra: prima l'acqua, poi il riparo, poi chi altro sta guardando.",
		"{subzone}. Alzo il muso nell'aria prima ancora che gli occhi abbiano finito di guardare. Vecchia abitudine delle pianure.",
		"{subzone}. Saggio il terreno con uno zoccolo, come se potesse dirmi il suo nome a modo suo.",
	},
	["race.tauren.landmark.w02.01"] = {
		"{landmark}. Entro piano, come si entra nell'accampamento di un'altra famiglia: occhi bassi, mani aperte.",
		"{landmark}. Ogni luogo con un nome ha un cuore. Lo cerco: un fuoco, un pozzo, un anziano che racconta storie.",
	},
	["race.tauren.subzone_enter.w02.01"] = {
		"si ferma ai margini di {subzone}, narici dilatate, lasciando che il vento dica ciò che sa prima di fare un altro passo.",
		"entrando in {subzone} posa ogni zoccolo con cura, come se al terreno si dovesse chiedere il permesso.",
	},
	["race.tauren.landmark.w08.001"] = {
		"{landmark}. Ogni nome su questa terra l'ha dato qualcuno, e quasi sempre era una testa più basso di me.",
		"{landmark}. Battezzato da gente più piccola, come quasi tutti i posti. La terra qui sotto, sospetto, tiene per sé un nome più antico.",
		"{landmark}. Il mio popolo avrebbe chiesto alla terra come voleva chiamarsi. Gli altri scelgono e basta, e la terra sopporta.",
	},
	["race.tauren.landmark.w08.002"] = {
		"si ferma al margine di {landmark} e lo osserva con calma, come il capo di una mandria esamina un pascolo prima di guidarci gli altri.",
		"rallenta arrivando a {landmark} e lo squadra con cura, valutando quanto spazio ci sia per qualcuno della sua stazza.",
		"entra a {landmark} con lo sguardo paziente e misurato della gente delle pianure, senza perdersi niente e senza correre da nessuna parte.",
	},
	["race.tauren.muse.w08.001"] = {
		"Ogni porta del mondo è una piccola lezione di umiltà. Mi inchino davanti a quasi tutte, e le altre le pago con un livido.",
		"Gli stipiti mi hanno insegnato più cortesia di qualsiasi anziano. Si impara presto a inchinarsi, quando altrimenti si offre di farlo l'architrave.",
	},
	["race.tauren.muse.w08.002"] = {
		"Le tazze degli altri spariscono nella mia mano. Ci bevo come si tiene un uovo d'uccello: due dita, e nessun pensiero brusco.",
		"Il boccale di un goblin, per un tauren, è un sorso. Io lo faccio durare tre, per educazione, e non inganno nessuno.",
		"Le tazzine. Cosine delicate con un manico in cui il mio dito non entra. Le tengo nel palmo come l'acqua che si porta a qualcuno.",
	},
	["race.tauren.muse.w08.003"] = {
		"Sì, è una coda. No, non vuole essere tenuta. Ha opinioni precise sulle mosche, e basta.",
		"La coda serve per le mosche, non per i commenti. Grazie.",
		"Ce l'ha ogni tauren. Scaccia le mosche e si fa gli affari suoi. Vi chiederei di fare altrettanto.",
	},
	["race.tauren.muse.w08.004"] = {
		"I nostri morti riposano alle Red Rocks, in alto e all'aperto, dove il vento può andare a trovarli. Altrove nessun cimitero mi è piaciuto nemmeno la metà.",
		"Gli altri popoli chiudono i loro morti dietro muri e cancelli. I nostri stanno alle Red Rocks, con il cielo per tetto. So bene quale sceglierei.",
		"Quando penso alle fini, penso alle Red Rocks: pietra nuda, aria aperta e l'erba di Mulgore che si stende laggiù. Un buon posto dove concludere.",
	},
	["race.tauren.muse.w08.005"] = {
		"Un kodo non dimentica niente di ciò che conta per un kodo: l'acqua, l'erba, la strada di casa. Come elenco per vivere, non è male.",
		"I kodo sono lenti, lo dicono tutti. Nessuno aggiunge che un kodo non si perde mai. Io lo scambio lo farei.",
		"Guarda un vecchio kodo attraversare le pianure e non vedrai un passo sprecato. Sa dov'è l'acqua. Quasi tutti noi tiriamo ancora a indovinare.",
	},
	["race.tauren.muse.w08.006"] = {
		"Gli anziani contano la nostra storia in strade: generazioni e generazioni di cammino, con i centauri alle calcagna. Ogni passo che faccio per motivi miei, a loro sarebbe sembrato un lusso.",
		"Il mio popolo ha vagato così a lungo che il vagare era diventato una specie di casa. Adesso ne abbiamo una vera, sulle rupi, e alcuni di noi non riescono ancora a restarci.",
	},
	["race.tauren.muse.w08.007"] = {
		"Uccelli delle pianure. Tutto zampe e opinioni. Se uno di loro non ti ha mai rincorso, Mulgore non l'hai vista davvero.",
		"Mai voltare le spalle a un uccello delle pianure. Non ti farà granché male, ma farà in modo che tu non lo dimentichi.",
		"Gli uccelli delle pianure corrono come se avessero le zampe in prestito, e fossero già in ritardo per restituirle.",
	},
	["race.tauren.muse.w08.008"] = {
		"Prima di mangiare, dedico una parola alla Madre Terra. Non lunga: ha un sacco di bocche da ascoltare.",
		"Un grazie alla Madre Terra prima del cibo. Lei ha fatto l'erba, l'erba ha fatto la bestia, la bestia ha fatto la cena. Mi pare giusto cominciare da lei.",
		"Il mio popolo non mangia in silenzio. Prima una parola breve per la Madre Terra, poi il pasto, poi le chiacchiere.",
	},
	["race.tauren.muse.w08.009"] = {
		"Nelle foreste fitte l'orizzonte mi manca come manca un amico. Gli alberi vanno bene. È che mi piace vedere ciò che arriva quando è ancora a un giorno di cammino.",
		"Tra alberi stretti gli occhi cercano lontananza e trovano corteccia. Chi viene dalle pianure non smette mai di cercare il bordo del mondo.",
	},
	["race.tauren.muse.w08.010"] = {
		"I paesi caldi sono duri per un corpo fatto per i venti delle pianure. Mi porto addosso una pelliccia intera e non posso togliermela.",
		"La pelliccia è una gran cosa finché il sole non ci si appoggia sopra. Allora un tauren impara ad amare l'ombra come altri amano l'oro.",
		"In ogni terra arida che attraverso invidio un po' le razze senza pelo. Solo un po', e solo finché il vento non si fa freddo.",
	},
	["race.tauren.muse.w08.011"] = {
		"Attraverso gli zoccoli sento arrivare un carro prima di udirlo. La terra parla di continuo. È che quasi tutti portano troppo cuoio ai piedi per sentirla.",
		"Gli zoccoli non servono solo a camminare. Basta restare immobili un po', e ti dicono chi altro si muove sulla terra.",
		"La terra porta le notizie più in fretta di qualsiasi messaggero. Qualcosa di pesante si muove a un miglio, e un tauren che sta in silenzio lo sente salire su per le ossa.",
	},
	["race.tauren.muse.w08.012"] = {
		"I goblin della Venture Company trivellano Mulgore come se la terra fosse una botte da spillare. Certe ferite la terra le perdona lentamente. Io ancora più lentamente.",
		"So cosa si lascia dietro la Venture Company: ceppi, scorie e buchi dove prima sgorgava l'acqua. Per queste cose ho una memoria lunga.",
		"Ogni trivella della Venture Company a Mulgore è un chiodo piantato in una cosa viva. Il mio popolo strappa i chiodi; i goblin ne piantano altri. È una lunga discussione.",
	},
	["race.tauren.muse.w08.013"] = {
		"I Darkspear ridono di cose che io piangerei, e piangono cose di cui io riderei. Andiamo più d'accordo di quanto sembri.",
		"I troll parlano svelti, si muovono sciolti e hanno sempre una battuta pronta. Accanto a loro mi sento una collina invitata a ballare.",
		"Un troll scherza sull'orlo di un precipizio; un tauren prima controlla l'orlo. Insieme, di solito, la discesa riesce, e la discussione continua.",
	},
	["race.tauren.muse.w08.014"] = {
		"Gli orchi portano la rabbia a fior di pelle, come una brace tenuta in mano. Il mio popolo la seppellisce in fondo e la lascia raffreddare. Insieme facciamo un discreto fuoco.",
		"Un orco decide in un respiro, un tauren in una stagione. Thrall sembra sapere quando chiedere all'uno e quando all'altro.",
		"Gli orchi bruciano in fretta, i tauren durano a lungo. Mettici sulla stessa strada e arriviamo tutti e due, solo non alla stessa ora.",
	},
	["race.tauren.muse.w08.015"] = {
		"I Reietti sanno di terra di tomba e di erbe amare, e il mio naso protesta ogni volta. I nostri anziani sperano che i morti possano guarire. Io cerco di sperarlo con loro, standomene un po' sopravvento.",
		"Si dice che siano state voci tauren a parlare per i Reietti davanti all'Orda, convinte che ciò che è rotto si possa aggiustare. Certi giorni, camminando accanto a uno di loro, ci credo anch'io.",
	},
	["race.tauren.muse.w08.016"] = {
		"Mi chiedono se un tauren è difficile da sfamare. Solo per chi sta ai fornelli.",
		"Sfamare un tauren è facile. Basta una seconda pentola, e una terza per dopo.",
		"Un tauren alla tua tavola è un onore. Un tauren nella tua dispensa è un assedio.",
	},
	["race.tauren.muse.w08.017"] = {
		"passa il pollice lungo un corno, in cerca di scheggiature, come altri controllano il filo di una lama.",
		"toglie una macchia di polvere da un corno con il palmo, senza fretta, come chi riordina un piccolo altare.",
		"volta la testa per far prendere la luce a un corno e studia un graffio recente con lieve disapprovazione.",
	},
	["race.tauren.muse.w08.018"] = {
		"I conciatori di Thunder Bluff dicono che un buon tamburo è la bestia che parla ancora all'accampamento che ha sfamato. Ci penso ogni volta che i tamburi attaccano.",
		"Una pelle tesa su un telaio, e l'animale che ha sfamato un accampamento ritrova la voce. Così i conciatori delle rupi spiegano i loro tamburi, e non l'ho mai sentito spiegare meglio.",
	},
	["race.tauren.muse.w08.019"] = {
		"Quando in campo aperto arriva una raffica dal nulla, gli anziani dicono che un antenato si è fermato a squadrarci. Io mi raddrizzo un poco, non si sa mai.",
		"Un vento improvviso sull'erba è un antenato che passa, o così raccontano gli anziani. Non ci ho mai giurato. Ma quando soffia, bado alle buone maniere.",
	},
	["race.tauren.muse.w08.020"] = {
		"Tutto ciò che vale una decisione vale una dormita sopra. Due, se ha le corna.",
		"Una scelta difficile merita due dormite. Se dopo ha ancora la stessa faccia, era quella giusta.",
		"Un tauren non decide mai a stomaco vuoto o dopo un sonno corto. Quasi tutti i rimpianti cominciano da lì.",
	},
	["race.tauren.muse.w08.021"] = {
		"Le Barrens sono Mulgore a cui hanno fatto bollire via la gentilezza. Stesso cielo, stesse distanze, ma l'erba ha smesso di discutere con il sole.",
		"Uscendo da Mulgore la terra cambia idea: oro dove c'era verde, polvere dove c'era acqua. Gli zoccoli sentono la differenza prima degli occhi.",
		"Mulgore è la Madre Terra che sorride. Le Barrens sono lo stesso volto, con gli occhi socchiusi contro il sole.",
	},
	["race.tauren.muse.w08.022"] = {
		"Gli ascensori di Thunder Bluff scricchiolano come ginocchia vecchie e hanno portato ogni tauren che conosco. Mi fido di loro più che di tanti ponti costruiti da mani più piccole.",
		"Salendo la rupe in ascensore si sente tutta la città appoggiarsi alle funi. Strano che sia proprio lo scricchiolio a farmi sentire a casa.",
		"La gente piccola guarda gli ascensori di Thunder Bluff come se stessero per precipitare. Potrebbero. Da che il mio popolo li usa, semplicemente non l'hanno mai fatto.",
	},
	["race.tauren.muse.w08.023"] = {
		"Cairne ha visto più inverni di quanti qualcuno si sia preso la briga di contare, e sta ancora più dritto dei totem. Quando la stanchezza mi prende ci penso, e mi raddrizzo anch'io.",
		"Cairne porta i suoi anni come un kodo porta il carico: senza lamentarsi, e senza fingere che non pesino.",
		"Vecchio come le rupi, dice qualcuno di Cairne, e altrettanto difficile da smuovere. Il mio popolo potrebbe fare di peggio che appoggiarsi a lui. Di peggio, molto tempo fa, l'abbiamo fatto.",
	},
	["race.tauren.muse.w08.024"] = {
		"Non tutti i tauren camminano con Cairne. I Grimtotem tengono per sé i propri consigli, e li tengono affilati. È dura sorvegliare l'orizzonte con un occhio e la propria gente con l'altro.",
		"Magatha Grimtotem siede sull'Elder Rise e sorride a Cairne. Ho visto sorrisi più caldi su un lupo della prateria chino su un vitello caduto.",
	},
	["race.tauren.muse.w08.025"] = {
		"Gli anziani non parlano dei centauri con rabbia. Ne parlano come si parla di una siccità: qualcosa che è venuto, ha preso, e tornerà se ce ne dimentichiamo.",
		"A Mulgore i guerrieri più vecchi parlano dei centauri a voce piana, senza maledizioni. Quella calma mi spaventa più di qualunque grido di guerra.",
	},
	["race.tauren.muse.w08.026"] = {
		"I quilboar si costruiscono la casa con le spine e sfidano il mondo a toccarli. Capisco l'impulso. Penso solo che un recinto di rovi tenga fuori anche gli amici.",
		"I quilboar si rintanano nei rovi e drizzano le setole davanti a chiunque passi. Il mio popolo ha scelto il contrario: un luogo alto e aperto, dove tutti possono vederci arrivare, e noi vedere loro.",
	},
	["race.tauren.muse.w08.027"] = {
		"Gli zoccoli sono fatti per l'erba. Su un pavimento di pietra ogni mio passo sembra una piccola parata in arrivo.",
		"I pavimenti di pietra trasformano il mio passo in un rullo di tamburo. Camminerei in punta di piedi, se gli zoccoli sapessero come si fa.",
	},
	["race.tauren.muse.w08.028"] = {
		"Per quasi tutti i viaggiatori l'erba è solo erba. A Mulgore anche i più giovani ti sanno dire quali fili vogliono i kodo, quali lasciano, e quali vogliono dire che l'acqua è vicina.",
		"Non riesco ad attraversare un prato senza leggerlo: brucato qui, intatto là, più verde nell'avvallamento dove ristagna l'acqua. È come leggere una lettera che nessun altro vede.",
		"Mostra un campo a un tauren e ci vedrà un registro dei conti: quante bestie potrebbe sfamare, per quanto tempo, e dove ha sete.",
	},
	["race.tauren.muse.w08.029"] = {
		"Le gambe di un tauren sono la strada più antica che ci sia. Kodo, viverne, zeppelin: tutto bene, ma il mio popolo ha attraversato Kalimdor a piedi, e una parte di me pensa ancora che sia il modo onesto.",
		"C'è un modo di conoscere una terra che solo il camminare dà. I miei zoccoli ce l'hanno. Una sella non ce l'avrà mai.",
	},
	["race.tauren.muse.w08.030"] = {
		"Uno zeppelin goblin è una meraviglia, costruita da qualcuno che non ha mai dovuto pensare alle corna. Passo ogni traversata {g:piegato|piegata} come un vecchio albero.",
		"Zeppelin: costruiti da goblin, misurati sui goblin, venduti a tutti. Ogni traversata la passo {g:ripiegato|ripiegata} come una tenda.",
	},
	["race.tauren.muse.w08.031"] = {
		"Sotto la Spirit Rise ci sono le Pools of Vision. Ho sentito dire che quell'acqua mostra ciò che è nascosto. Non ho mai avuto fretta di guardarci dentro.",
		"Si dice che l'acqua sotto la Spirit Rise mostri ciò che gli occhi non vedono. Certe cose, credo, è meglio lasciarle all'acqua.",
		"Alcuni dei miei scendono alle Pools of Vision in cerca di risposte. Ho sempre pensato che una domanda debba prima essere pronta per la sua risposta.",
	},
	["race.tauren.muse.w08.032"] = {
		"I tetti sono una gentilezza, ma dormo meglio dove, svegliandomi, vedo per prima cosa il cielo. Il mio popolo ci ha dormito sotto così a lungo che mi sembra ancora la coperta giusta.",
		"Dammi una pelle per terra e il cielo aperto sopra, e dormirò come un sasso. Sotto un tetto sogno il tetto.",
	},
	["race.tauren.muse.w08.033"] = {
		"Mai discutere con un kodo sulla strada da prendere. Vincerà lui, e se la prenderà comoda.",
		"Un kodo lo puoi portare quasi ovunque. Fargli fretta è tutta un'altra faccenda.",
		"Un kodo ha due andature: lenta, e più lenta per dispetto. Regolatevi.",
	},
	["race.tauren.muse.w08.034"] = {
		"Ogni giovane tauren passa da Camp Narache e dai suoi riti: forza, visione, saggezza. La forza è stata la più facile da capire. Sulle altre due sto ancora lavorando.",
		"Narache manda i suoi giovani a dimostrare la forza, poi la visione, poi la saggezza, in quest'ordine. A volte sospetto che l'ordine fosse uno scherzo degli anziani.",
	},
	["race.tauren.muse.w08.035"] = {
		"Mulgore non è mai silenziosa: ci pensa il vento. Nei posti immobili continuo ad alzare la testa, come se qualcuno avesse smesso di parlare a metà di una parola.",
		"Da dove vengo io il vento chiacchiera tutto il giorno sull'erba. Un luogo senza vento mi mette a disagio, come una stanza dove tutti si sono appena zittiti.",
	},
	["race.tauren.muse.w08.036"] = {
		"I piccoli goblin fissano le mie corna come se potessi prestargliele. Un giorno magari mi chinerò e lascerò che uno di loro le provi. Un giorno.",
		"La gente piccola alza gli occhi verso un tauren come verso una rupe: si muoverà? e da che parte?",
		"Quasi tutti parlano al mio petto. È lì che arrivano per primi i loro occhi, e salire il resto della strada sembra stancarli.",
	},
	["race.tauren.muse.w08.037"] = {
		"Ci sono terre dove la terra è malata, e tra queste Felwood e il nord appestato oltre il mare. Starci sopra è come tenere la mano di qualcuno che ha la febbre.",
		"Cammina su un terreno avvelenato e gli zoccoli lo sanno per primi: qualcosa di storto che sale su per le ossa. Preferirei non saperne più del necessario.",
	},
	["race.tauren.muse.w08.038"] = {
		"fa rotolare le grandi spalle e si stira finché le giunture non scricchiolano come rami secchi.",
		"sposta il peso da uno zoccolo all'altro, lento come un animale di mandria che si prepara a una lunga attesa.",
		"lascia ricadere la testa per un attimo, poi la rialza, come un kodo che si scrolla di dosso un miglio.",
	},
	["race.tauren.muse.w08.039"] = {
		"sbuffa a lungo dalle larghe narici, il verso che fa un kodo quando ha deciso di non lasciarsi impressionare.",
		"sbuffa piano, un brontolio basso che viene da qualche parte in fondo al petto, e torna ad aspettare.",
	},
	["race.tauren.muse.w08.040"] = {
		"Gli intagliatori delle rupi dicono che ogni grande totem custodisce una storia, un volto sopra l'altro. A volte mi chiedo quali volti ci saranno lassù fra cent'anni.",
		"Ogni volto su un totem è la storia di qualcuno, a dar retta agli intagliatori di Thunder Bluff. A me basterebbe un volto piccolo, in basso, a reggere tutti gli altri.",
	},
	["race.tauren.muse.w08.041"] = {
		"Il mio popolo è lento all'ira e ancora più lento a dimenticarne il motivo. Io ho tutte e due le abitudini, e solo una è una virtù.",
		"Un tauren lo puoi spingere molto lontano. È fermarsi, dopo, che ci richiede un po' di tempo.",
		"Noi non divampiamo. Ci scaldiamo, come una pietra al sole, e teniamo il calore molto dopo che il sole se n'è andato.",
	},
	["race.tauren.muse.w08.042"] = {
		"Gridare non smuove la terra. A malapena smuove me.",
		"Dillo più piano. I tauren sentono meglio quando le parole non hanno fretta.",
		"Non serve alzare la voce. Sono alto, mica lontano.",
	},
	["race.tauren.muse.w08.043"] = {
		"Freewind Post sta su un ago di roccia con nient'altro intorno che aria. Solo dei tauren potevano costruire un villaggio dove il vento deve arrampicarsi per fare visita.",
		"Una parte della mia gente vive a Freewind Post, lassù sugli aghi, tra ascensori e ponti di corda. Ci piacciono i luoghi alti. Sarà il desiderio di vedere i centauri da molto lontano.",
	},
	["race.tauren.muse.w08.044"] = {
		"Il pane speziato di Mulgore viaggia male e sa di casa lo stesso. Le briciole in fondo alla bisaccia le mangio per ultime, apposta.",
		"Nessun mercato vende qualcosa di meglio del pane speziato di Mulgore, caldo, con la crosta che ancora scricchiola. Forse lo penso solo io. Ma del mio palato mi fido.",
	},
	["race.tauren.muse.w08.045"] = {
		"Nelle pianure si impara ad accogliere l'acqua come un ospite d'onore. Perfino una pozza fangosa riceve una parola da me, prima che io beva.",
		"Ogni torrente che attraverso, lo ringrazio. Il mio popolo ha passato troppo tempo a cercare l'acqua per considerarla dovuta.",
		"Una sorgente è un dono che la Madre Terra lascia a chiunque passi. Non ci bevo mai senza dirlo ad alta voce.",
	},
	["race.tauren.muse.w08.046"] = {
		"Nell'Alleanza c'è chi chiama il mio popolo bestiame. Spero di incontrarne uno, prima o poi. Voglio vedere che faccia fa quando il bestiame risponde.",
		"Bestiame, ci chiamano certi soldati dell'Alleanza. Di solito il bestiame non ricorda il nome di chiunque l'abbia detto.",
	},
	["race.tauren.muse.w08.047"] = {
		"Metà dell'essere un tauren tra gli altri popoli sta nel ricordarsi quanto si è forti. Una pacca amichevole sulla schiena di un goblin non ha niente di amichevole, se te ne dimentichi.",
		"Dosare la forza è un lavoro che faccio tutto il giorno: una stretta di mano, una porta, una tazza. L'unica volta che me ne dimentico è quella in cui qualcuno si fa male.",
		"In un posto affollato la prima cosa che un tauren impara è la delicatezza. Il mondo è pieno di cose costruite per rompersi sotto di noi.",
	},
	["race.tauren.muse.w08.048"] = {
		"La Madre Terra non sta solo sotto Mulgore. Sta anche sotto questo terreno, ovunque io sia. È la prima cosa che mi ricordo, in un posto sconosciuto.",
		"Nessuna terra è straniera per la Madre Terra. Solo per me, e a questo si rimedia camminandoci sopra.",
		"Per quanto lontano io vada, da lei non scendo mai. La distanza è roba da mappe, non da Madre Terra.",
	},
	["race.tauren.muse.w08.049"] = {
		"In Desolace c'è un luogo dove i vecchi kodo vanno a morire, e le loro ossa formano colline. Il mio popolo non lo teme. È l'aspetto che ha una fine onesta, quando le fini sono tante.",
		"Il Kodo Graveyard di Desolace è fatto soprattutto di ossa e silenzio. Lo trovo meno triste di un campo di battaglia. I kodo, almeno, ci sono andati di loro volontà.",
	},
	["race.tauren.muse.w08.050"] = {
		"La mia criniera raccoglie ogni lappola e ogni seme da qui all'orizzonte. Da qualche parte dietro di me sto piantando un piccolo prato senza volerlo.",
		"A ogni sosta mi pettino via mezzo campo dalla pelliccia. Le pianure vanno ovunque con un tauren, che ci piaccia o no.",
	},
	["race.tauren.muse.w08.051"] = {
		"Gli orchi abbattono gli alberi di Ashenvale perché all'Orda serve legname, e gli elfi della notte fanno pagare loro ogni tronco. Capisco il bisogno. Ma sento anche gli alberi, e vorrei che le due cose si potessero conciliare.",
		"Tra le asce dei Warsong e le frecce delle Sentinelle, Ashenvale è un posto difficile per un tauren. Ai miei amici serve il legno. Alla foresta, credo, serve di più.",
	},
	["race.tauren.muse.w08.052"] = {
		"Due tauren possono dividere un fuoco per ore senza dirsi una parola, e separarsi più amici di prima.",
		"Tra la mia gente il silenzio non è una cosa vuota. Ci si può dire parecchio, là dentro, se l'altro ha la pazienza di ascoltare.",
	},
	["race.tauren.muse.w08.053"] = {
		"An'she guarda con insistenza le terre aride. Rispetto l'attenzione, ma cammino all'ombra di qualunque cosa sia più alta di me, che non è molto.",
		"Sotto lo sguardo di An'she, nei paesi secchi, cerco l'ombra di ogni roccia e mi ci porto dentro. Anche la devozione gradisce un po' d'ombra.",
	},
	["race.tauren.muse.w08.054"] = {
		"Le tende del mio popolo si ripiegano in un fagotto che un kodo può portare. Per generazioni è stata la forma delle nostre vite: tutto ciò che ami, pronto a partire al mattino.",
		"Guarda una tenda tauren e vedi tutta la lunga strada della mia gente: pelli e pali, leggera da smontare in un'ora, abbastanza forte da tenere a bada il vento.",
	},
	["race.tauren.muse.w08.055"] = {
		"Se serve sollevare qualcosa, chiedi a un tauren. Se serve sollevarla con delicatezza, chiedi per favore.",
		"Le cose pesanti sono la specialità dei tauren. Quelle fragili un po' meno. Date a me quelle pesanti.",
	},
	["race.tauren.muse.w08.056"] = {
		"A volte le pianure bruciano, e gli anziani non ci piangono sopra. Una stagione dopo l'erba torna più verde, come se il fuoco si fosse solo schiarito la voce.",
		"Dopo un incendio d'erba la terra sembra finita. Non lo è mai. Tengo da parte quell'immagine per i giorni in cui mi sento {g:finito|finita} anch'io.",
		"Terra nera dopo un incendio, e un mese più tardi le prime punte verdi che spuntano dalla cenere. Il mio popolo ha imparato la pazienza da spettacoli così.",
	},
	["race.tauren.muse.w08.057"] = {
		"Una barca è il posto peggiore del mondo per un tauren: niente da leggere attraverso gli zoccoli, e niente su cui stare che non si muova.",
		"Sul ponte di una nave i miei zoccoli continuano a chiedere alla terra dove sia finita. Il mare non risponde, e le assi scricchiolano soltanto.",
		"Le navi le ha costruite gente che pesa la metà di me. La passerella me lo ricorda ogni volta.",
	},
	["race.tauren.muse.w08.058"] = {
		"Bloodhoof Village non è granché: tende, fuochi, un pozzo, e le mandrie più in là. È esattamente quanto basta a un tauren, ed è esattamente il motivo per cui ci penso così spesso.",
		"Bloodhoof Village sa di fumo, di pelle conciata e di pane al forno. Se qualcuno mi chiede che odore abbia la casa, rispondo così.",
		"Bloodhoof Village non ha mura, solo fuochi e occhi attenti. Ovunque io vada, giudico un villaggio da quanto ha bisogno delle mura.",
	},
	["race.tauren.muse.w08.059"] = {
		"Quando un tauren decide di piantarsi da qualche parte, perfino il terreno sembra d'accordo. I nemici se ne accorgono, di solito troppo tardi.",
		"Siamo lenti a partire e difficilissimi da fermare. Quasi tutti i nostri nemici imparano solo la seconda metà.",
		"C'è un istante, prima che un tauren carichi, in cui la terra tace sotto gli zoccoli, come se trattenesse il fiato insieme a noi.",
	},
	["race.tauren.muse.w08.060"] = {
		"canticchia a bocca chiusa, basso nel petto, un motivo senza parole come quelli che usano i mandriani per tenere calmi i kodo nelle lunghe camminate.",
		"emette un ronzio profondo e lento, appena una canzone, più che altro il suono di una mandria che si quieta.",
	},
	["race.tauren.muse.w08.061"] = {
		"Le gallerie basse sono il castigo personale di un tauren. Le percorro {g:piegato|piegata} in due, con le corna che grattano, e prometto al cielo che lo rivedrò presto.",
		"Sottoterra è tutto troppo vicino: il soffitto, le pareti, l'aria. Il mio popolo non è fatto per le tane. Quelle le lasciamo ai quilboar.",
	},
	["race.tauren.muse.w08.062"] = {
		"Gli anziani di Mulgore rispondono a una domanda con una storia, e alla storia con un'altra domanda. Il trucco, credo, è che la risposta è proprio quella.",
		"Chiedi una cosa semplice a un anziano tauren e ti beccherai un lungo racconto su un kodo, un fiume e un cacciatore testardo. Lì dentro, se hai pazienza, c'è la tua risposta.",
	},
	["race.tauren.muse.w08.063"] = {
		"I nostri sciamani parlano agli spiriti della terra e del vento come si parla ai vicini da sopra lo steccato. Con o senza quel dono, io cerco di essere un buon vicino.",
		"Gli sciamani dicono che gli elementi non sono servi ma parenti, e parenti con un caratteraccio. Vivendo tra la mia gente, ci credo: ai parenti e al caratteraccio.",
		"I nostri sciamani ringraziano il vento dopo che ha risposto, come un cacciatore ringrazia la bestia. Le buone maniere valgono anche con gli spiriti.",
	},
	["race.tauren.muse.w08.064"] = {
		"Il mio popolo non scaccia mai un ospite dal fuoco, nemmeno uno che non ci va a genio. A quello diamo soltanto il posto nel fumo.",
		"Un accampamento tauren sfama chiunque arrivi affamato. Le domande aspettano la fine del pasto, e alcune non vengono fatte mai.",
	},
	["race.tauren.muse.w08.065"] = {
		"Essere grossi non vuol dire essere lenti. Vuol dire che quando arrivo, se ne accorgono tutti.",
		"Noi tauren non siamo lenti. Ci rifiutiamo di farci mettere fretta, che da fuori sembra la stessa cosa.",
	},
	["race.tauren.muse.w08.066"] = {
		"Dalle pianure, Thunder Bluff sembra un pugno di roccia alzato contro il cielo, con i fuochi sulle nocche. Non l'ho mai guardata dal basso senza rallentare il passo.",
		"Attraversando Mulgore verso le rupi, la città si alza un po' di più a ogni ora di cammino, come se si stesse mettendo in piedi per accoglierti.",
	},
	["race.tauren.muse.w08.067"] = {
		"Gli armaioli mi misurano la testa, poi le corna, poi sospirano. Ogni elmo del mondo l'ha disegnato qualcuno che non ha mai dovuto pensare alle corna.",
		"Mostra la testa di un tauren a un fabbro e guarda partire i conti. Le corna sono un problema a cui nessuna incudine era preparata.",
	},
	["race.tauren.muse.w08.068"] = {
		"C'è un odore che porterei con me in capo al mondo, se potessi: le pianure secche nell'istante in cui le tocca la pioggia. Tutto ciò che vi è mai cresciuto sembra respirare insieme.",
		"Quando le prime gocce colpiscono la polvere di Mulgore dopo la siccità, tutta la terra profuma come se si svegliasse. In nessuna città ho trovato niente di più bello.",
	},
	["race.tauren.muse.w08.069"] = {
		"Il mio popolo si muove come una mandria quando arriva il pericolo: i forti all'esterno, i giovani e i vecchi dentro. Lo faccio senza pensarci, anche tra estranei.",
		"Metti un tauren in una folla minacciata e guarda: scivoliamo verso il bordo, tra il guaio e i più piccoli. È più antico di qualunque giuramento.",
	},
	["race.tauren.muse.w08.070"] = {
		"I cani della prateria di Mulgore si alzano sulle zampe a guardare ogni viandante che passa, come piccole sentinelle. Io gli ho sempre fatto un cenno col capo. Non costa niente.",
		"Ogni buca delle pianure ha il suo cane della prateria, e ogni cane della prateria ha un'opinione su di te. Fa bene essere guardati da qualcosa che non può farti del male.",
	},
	["race.tauren.muse.w08.071"] = {
		"Che la terra sia salda sotto i piedi di tutti voi, e l'erba alta dove dormite.",
		"La Madre Terra tenga fermi sulla sua schiena i vostri passi, zoccoli o stivali che siano.",
	},
	["race.tauren.muse.w08.072"] = {
		"Alcuni dei più vecchi tra noi ricordano gli anni del vagare, prima che Mulgore fosse nostra. Quando ne parlano, anche il giovane guerriero più chiassoso si zittisce.",
		"Il lungo cammino non è una leggenda, per il mio popolo. A Bloodhoof ci sono nonne che sanno ancora dirti quanto pesavano i pali delle tende.",
	},
	["race.tauren.muse.w08.073"] = {
		"Se cadrò lontano da Mulgore, la terra mi prenderà lo stesso. È tutta una terra. Però vorrei che qualcuno ne portasse notizia a casa.",
		"Su qualunque terreno io finisca, la Madre Terra ci sarà sotto. Mi è sempre parsa una promessa migliore di qualsiasi tomba.",
	},
	["race.tauren.muse.w08.074"] = {
		"I Kolkar fanno ancora razzie per le Barrens come se le vecchie guerre non fossero mai finite. Per loro, forse, non lo sono. Nemmeno io ho fretta di dimenticare.",
		"I clan dei centauri vagano ancora: i Kolkar nelle Barrens, i Galak tra gli aghi, i Magram e i Gelkis in Desolace. Il mio popolo ha imparato quei nomi a caro prezzo.",
	},
	["race.tauren.muse.w08.075"] = {
		"Il grog degli orchi è roba forte, per un orco. Per un tauren è un inizio caldo. Gli orchi se la prendono sul personale.",
		"In un tauren c'è più spazio in cui una bevuta si perde. Gli orchi al tavolo accanto non lo perdonano mai del tutto.",
	},
	["race.tauren.muse.w08.076"] = {
		"Un temporale sull'erba aperta insegna in fretta una cosa: un tauren è la cosa più alta per un miglio intorno, e il cielo se n'è accorto.",
		"Nelle pianure, quando arriva il tuono, ai giovani si insegna a stare bassi e a restarci. Essere alti ha i suoi costi.",
		"Gli anziani hanno una regola breve per il tuono in pianura: stare più bassi dell'erba, se ci si riesce. A un tauren riesce di rado.",
	},
	["race.tauren.muse.w08.077"] = {
		"Orchi, troll, Reietti, tauren: una mandria strana, fra corna, zanne e ossa in vista. Eppure una mandria si muove unita o i predatori la sbranano, e ognuno di noi lo sa.",
		"L'Orda è una mandria mista. Non brucamo la stessa erba, ma sappiamo tutti da che parte arrivano i lupi.",
	},
	["race.tauren.muse.w08.078"] = {
		"si gratta piano alla base di un corno, come certa gente si liscia il mento quando un pensiero non vuole uscire.",
		"batte un grosso dito contro un corno, una volta, due, mentre un pensiero finisce di fare il suo giro.",
	},
	["race.tauren.muse.w08.079"] = {
		"Mi scappa di chiamare tutti «piccolo». Gli orchi se la prendono. I troll ci ridono sopra. I goblin, chissà perché, sono d'accordo.",
		"Per un tauren quasi tutti sono piccoli. Cerco di non dirlo ad alta voce. Non sempre ci riesco.",
	},
	["race.tauren.subzone_enter.w08.001"] = {
		"{subzone}. Un nome nuovo per la stessa terra. La Madre Terra non legge le mappe.",
		"{subzone}, dice la mappa. Il terreno sotto i miei zoccoli non ha mai chiesto di chiamarsi in nessun modo.",
		"{subzone}. I nomi cambiano ogni poche centinaia di passi; la terra sotto di loro è tutta d'un pezzo.",
	},
	["race.tauren.subzone_enter.w08.002"] = {
		"abbassa un poco le corna entrando in {subzone}, per abitudine, che ci sia o no qualcosa da urtare.",
		"entra in {subzone} con la testa leggermente inclinata, la prudenza abituale di chi è sempre più alto delle porte.",
		"entra in {subzone} con un occhio a ciò che ha davanti e l'altro a qualunque cosa penda abbastanza in basso da agganciare un corno.",
	},
	["race.tauren.subzone_enter.w08.003"] = {
		"{subzone}. Terreno più morbido o più duro? Me lo dicono gli zoccoli prima degli occhi.",
		"{subzone}. La terra cambia voce sotto i miei zoccoli. Un tauren sente un luogo prima di vederlo.",
		"{subzone}. Pietra, terra, assi o muschio: gli zoccoli prendono nota senza chiedermi niente.",
	},
	["race.tauren.subzone_enter.w08.004"] = {
		"{subzone}. Prima guardo in alto. Il cielo viene con me ovunque, e mi piace vedere come si posa su ogni posto.",
		"{subzone}. Più cielo o meno cielo rispetto a prima? Chiunque sia cresciuto a Mulgore lo controlla.",
		"{subzone}. Prima della terra, il cielo: quanto ce n'è mi dice quanto liberamente respirerò qui.",
	},
	["race.tauren.subzone_enter.w08.005"] = {
		"{subzone}. Un kodo pascolerebbe qui? È la prima domanda che il mio popolo fa a qualsiasi terreno, ed è ancora buona.",
		"{subzone}. Lo valuto come farebbe un mandriano: erba quanto basta, acqua quanto basta, spazio per far girare una mandria. Quasi tutti i posti cadono sull'ultima.",
		"{subzone}. Mandrie grasse o affamate? Gli occhi decidono quali crescerebbe questo posto prima che io abbia fatto dieci passi.",
	},
	["race.tauren.subzone_enter.w08.006"] = {
		"{subzone}. Attenti alla testa. Anzi, attenti alla mia.",
		"{subzone}. C'è posto per un tauren? Vedremo.",
		"{subzone}. Speriamo che sia spazioso.",
	},
	["race.tauren.subzone_enter.w08.007"] = {
		"{subzone}. Madre Terra, anche qui cammino su di te. Sopporta il mio peso ancora un poco.",
		"{subzone}. Poso gli zoccoli con garbo. Ovunque io vada, sono ospite sulla schiena della Madre Terra.",
		"{subzone}. Una parola al terreno prima di percorrerlo: perdona gli zoccoli, peso più di quasi tutti.",
	},
	["race.tauren.subzone_enter.w08.008"] = {
		"si ferma mentre {subzone} si apre intorno, le orecchie che si voltano verso ogni nuovo suono come quelle di un animale di mandria di guardia.",
		"entra in {subzone} con passo senza fretta, la testa larga che si volta piano da un lato all'altro.",
		"alza la testa entrando in {subzone} e resta un momento a osservare il posto con la lenta pazienza delle pianure.",
	},
	["race.tauren.subzone_enter.w08.009"] = {
		"{subzone}. Se qui c'è un ramo basso, una trave bassa o un soffitto basso, le mie corna lo troveranno. È un dono.",
		"{subzone}. Le mie corna faranno la mappa di questo posto molto prima di me, soprattutto andandoci a sbattere.",
	},
	["race.tauren.subzone_enter.w08.010"] = {
		"{subzone}. Ci sono mandrie qui, o ci sono mai state? Una terra ti dice parecchio con ciò che riesce a sfamare.",
		"{subzone}. Cerco escrementi, impronte di zoccoli, erba brucata: qualunque segno che qualcosa di grosso abbia vissuto bene qui.",
		"{subzone}. Una mandria non gli chiederebbe molto: un po' d'erba, un po' d'acqua, un po' di pace. Vediamo cosa offre.",
	},
	["race.tauren.subzone_enter.w08.011"] = {
		"{subzone}. Abbastanza largo da girarmi senza buttare giù niente? È tutta qui la mia misura di un posto.",
		"{subzone}. Conto quante cose potrei rompere qui girandomi troppo in fretta. Meno che nell'ultimo posto, spero.",
	},
]==])

NS:RegisterContextTexts("race:tauren", "itIT", "base_social", [==[
	["greet.tauren.01"] = {
		"Che la Madre Terra ti guidi i passi.",
		"Il vento delle praterie ti ha portato fin qui. Sii {og:il benvenuto|la benvenuta}.",
	},
	["bye.tauren.01"] = {
		"Cammina con il vento, {og:amico|amica}.",
		"Che la pioggia trovi sempre la tua strada, e l'erba la tua mandria.",
	},
	["pray.earth.01"] = {
		"Madre Terra, insegnami la pazienza della pietra e la forza dell'acqua.",
		"Madre Terra, che i miei passi pesino poco su di te.",
	},
	["race.tauren.farewell.w08.001"] = {
		"Cammina in equilibrio, e lascia che sia la Madre Terra a darti il passo.",
		"Va' in pace. Che le mandrie siano grasse dovunque pieghi la tua strada.",
	},
	["race.tauren.farewell.w08.002"] = {
		"Alla prossima. Se ti servo, sarò la grossa sagoma all'orizzonte.",
		"Buona strada. Se ti perdi, cerca impronte di zoccoli grandi come piatti da portata.",
	},
	["race.tauren.greet.w08.001"] = {
		"Salve. Occhio alle corna: girano più in fretta di me.",
		"Salute a te, che sei in viaggio. L'erba è larga abbastanza per tutti e due.",
	},
	["race.tauren.greet.w08.002"] = {
		"Che An'she ti scaldi la strada, e Mu'sha vegli mentre dormi.",
		"Pace a te, nel nome della Madre Terra e dei suoi due occhi luminosi.",
		"Che la Madre Terra cammini con te, viandante, e tenga i tuoi zoccoli, o i tuoi stivali, su un terreno saldo.",
	},
	["race.tauren.greet.w08.003"] = {
		"Salve, laggiù! Senza offesa: da dove sto io, è tutto laggiù.",
		"Salve. Sì, le corna sono vere. No, non puoi appenderci il mantello.",
	},
	["race.tauren.jest.w08.001"] = {
		"Perché i tauren non giocano mai a nascondino? L'unico posto abbastanza grande per nasconderne uno è Mulgore, e tutti cercano lì per primo.",
		"Mi chiedono se le corna danno fastidio. Solo a porte, lanterne, rami bassi e alla pazienza di tutti.",
	},
	["race.tauren.jest.w08.002"] = {
		"Un tauren su una barchetta non è un passeggero. Un tauren su una barchetta è il carico.",
		"Muoversi di soppiatto non è un'arte da tauren. Il terreno fa la spia a ogni nostro passo.",
	},
	["race.tauren.pray.w08.001"] = {
		"Madre Terra, ti calpesto ogni giorno e ti ringrazio troppo di rado. Ascoltami adesso, e fa' che la strada sotto di me resti onesta.",
		"An'she, Mu'sha, occhi della Madre: guardatemi per quello che sono, e guidatemi dove c'è bisogno di me.",
	},
	["race.tauren.thanks.w08.001"] = {
		"Grazie. Il mio popolo dice che un dono fatto di cuore rende l'erba più verde dovunque passi chi l'ha dato.",
		"Hai la mia gratitudine. Me ne ricorderò quanto un tauren si ricorda di un buon abbeveratoio: per sempre.",
		"Grazie davvero. Una gentilezza che merita un cenno lungo e lento.",
	},
	["race.tauren.thanks.w08.002"] = {
		"Grazie. Ti abbraccerei, ma mi dicono che gli abbracci dei tauren vanno annunciati.",
		"Ti sono {g:obbligato|obbligata}. Se mai ti servisse qualcosa da portare, da sollevare o da schiacciare sedendoci sopra, chiedi di me.",
	},
	["race.tauren.toast.w08.001"] = {
		"Alla Madre Terra, che ci nutre, e a chi cucina, che fa la parte faticosa!",
		"Alle mandrie, alla caccia e alle mani che la cucinano! Che la Madre Terra ne prenda per prima la sua parte.",
	},
]==])

NS:RegisterContextTexts("race:tauren", "itIT", "base_memory", [==[
	["mem.ret.tauren.w08.001"] = {
		"Di nuovo {zone}. Le mie vecchie tracce sono sparite da un pezzo, ma il terreno sembra ricordare il mio peso.",
		"Ho già camminato su questa terra. Un tauren non passa mai da nessuna parte alla leggera; forse per questo qui la terra sembra conoscere il mio passo.",
		"Terreno conosciuto. Gli zoccoli trovano la strada un poco prima dei pensieri, come un kodo che sa il sentiero per l'acqua.",
	},
]==])

NS:RegisterContextTexts("race:tauren", "itIT", "base_relations", [==[
	["race.tauren.relation_player.001"] = {
		"{other}. Certe persone sono come una buona pozza d'acqua: ti ricordi sempre dove si trovano.",
		"Ecco {other}. Dalle mie parti, a un amico così si mette una scodella accanto al fuoco prima ancora che chieda.",
		"{other}. Le spalle mi si sciolgono, come accanto a un focolare conosciuto.",
	},
	["race.tauren.thanks.001"] = {
		"Grazie. Il mio popolo direbbe che hai fatto un tratto di strada nelle mie orme.",
		"Hai la mia gratitudine, e anche la Madre Terra ha visto.",
	},
	["race.tauren.relation_player.w02.01"] = {
		"{other}! Per dividere un fuoco con una persona così farei tanta strada.",
		"Ecco {other}. Certi legami sono come i sentieri più antichi: scavati a fondo, e facili da seguire.",
	},
	["race.tauren.relation_npc.w08.001"] = {
		"Un volto che conosco. Lungo le strade del mio popolo, un volto noto in un accampamento voleva dire acqua vicina e terreno sicuro.",
		"{other}, ancora una volta. I tauren sono sempre tornati agli stessi abbeveratoi: a quanto pare faccio lo stesso con le persone.",
		"Conosco questa persona. Un tauren impara un volto lentamente, e poi lo tiene per sempre.",
	},
	["race.tauren.relation_player.w08.001"] = {
		"In una caccia lascerei a {other} il lato lontano della mandria, senza mai voltarmi a controllare.",
		"Se {other} dicesse che il terreno davanti è saldo, ci metterei sopra tutto il mio peso. E di peso ne ho parecchio.",
		"Certa gente la guardo con un occhio aperto. Con {other} li chiudo tutti e due, come un kodo che sonnecchia accanto alla mandria.",
	},
	["race.tauren.relation_player.w08.002"] = {
		"Il cuore mi si alza come il fumo da un buon fuoco: c'è {other}. La Madre Terra manda gli amici come manda la primavera, mai proprio nel giorno che ti aspetti.",
		"Gli amici sono l'unica mandria che si porta dietro chi vaga, e con {other} in vista la mia si è appena stretta un po' di più.",
		"Ah! Siediti accanto a me al prossimo fuoco, {other}: dal lato di un tauren, nel cerchio, c'è sempre posto.",
	},
	["race.tauren.relation_player.w08.003"] = {
		"Il mio popolo dice che un debito di gentilezza si porta come l'acqua attraverso una terra arida: con cura, e fino a casa. Il mio verso {other} lo tengo ancora tra le mani.",
		"Devo qualcosa a {other}, e tra i tauren un debito così non si ripaga in monete. Si ripaga con una lunga strada fatta insieme, quando verrà il momento.",
	},
	["race.tauren.relation_player.w08.004"] = {
		"Guarda chi c'è: {other}. Mi scappa uno sbuffo, che per un tauren è quasi una canzone.",
		"Vedere {other} mi fa muovere la coda, credo. Per fortuna nessuno sa più leggere le code dei tauren.",
	},
	["race.tauren.relation_player.w08.005"] = {
		"Un plainstrider non scappa da ogni ombra, ma non smette mai di guardare l'erba. Con {other} nei paraggi, neanch'io.",
		"Conosco {other}, e tengo il peso sugli zoccoli di dietro: abbastanza per restare, abbastanza per farmi da parte.",
	},
	["race.tauren.relation_player.w08.006"] = {
		"Nei tauren la collera si alza lentamente, avvertono gli anziani, e ancora più lentamente torna a sdraiarsi. Davanti a {other}, sento che la mia è ancora in piedi.",
		"Ecco {other}. Ricordo, come la terra ricorda un'impronta profonda molto dopo che la mandria è passata.",
	},
	["race.tauren.relation_player.w08.007"] = {
		"Due kodo sullo stesso crinale, {other} e io. Nessuno deve caricare: staremo solo un po' più dritti, tutti e due.",
		"Ah, {other}. A Mulgore i rivali corrono fino alla pietra lontana e ritorno, e chi perde cucina. Quella corsa mi piacerebbe ancora farla.",
	},
	["race.tauren.relation_player.w08.008"] = {
		"{other} e io abbiamo combattuto nella stessa mischia. Nelle pianure, chi caccia insieme divide la pelle e il racconto. Devo ancora la mia metà del racconto.",
		"Abbiamo combattuto nella stessa fila, {other} e io. I tamburini del mio popolo hanno un ritmo per questo: due cuori, una caccia.",
	},
	["race.tauren.relation_player.w08.009"] = {
		"{other} e io abbiamo già misurato le forze una volta. La spalla se lo ricorda ancora: i tauren fanno la lotta per gioco, e quella sembrava una lotta vera.",
		"Abbiamo fatto un duello, {other} e io. Tra la mia gente vale come una specie di stretta di mano, solo più rumorosa.",
	},
	["race.tauren.relation_player.w08.010"] = {
		"{other}, dopo tanto tempo. L'erba ricresce su ogni sentiero, ma un tauren sa dove cercare quello vecchio.",
		"Molto tempo dall'ultima volta che ho visto {other}. Nel frattempo le mandrie si sarebbero già spostate verso erba nuova.",
	},
	["race.tauren.relation_player.w08.011"] = {
		"Anche un tauren può sentirsi piccolo. Alla vista di {other} gli zoccoli vorrebbero arretrare; li tengo piantati e respiro piano, dal naso.",
		"Le orecchie mi si appiattiscono quando {other} si avvicina. Ho una bella stazza, e aiuta meno di quanto si creda.",
	},
	["race.tauren.relation_player.w08.012"] = {
		"Conosco quell'andatura: {other}. Le pianure insegnano a riconoscere una creatura dal passo, molto prima di vederne il muso.",
		"Quella sagoma è {other}, mi pare. Gli occhi dei tauren sono fatti per le distanze: i volti mi arrivano dopo i contorni.",
	},
]==])

NS:RegisterContextTexts("race:tauren", "itIT", "base_context", [==[
	["race.tauren.npc_meet.001"] = {
		"{other} guarda lo stipite, poi le mie corna, poi di nuovo lo stipite. Uno sguardo che conosco bene.",
		"I letti delle locande sono sempre un po' corti. Dormirò {g:rannicchiato|rannicchiata} come un vitello. Mi è andata peggio.",
	},
	["race.tauren.npc_meet.002"] = {
		"Nelle pianure si commerciava a carichi di kodo. Cercherò di ragionare in piccolo.",
		"Fammi vedere la roba buona. Il mio popolo non ha mai mercanteggiato granché: semplicemente, se ne andava.",
	},
	["race.tauren.other_action.001"] = {
		"Un duello? Dalle mie parti si fa la lotta per divertimento. Occhio alle corna.",
		"E va bene. Se vinco, mi aiuti a trovare una porta da cui passare senza chinarmi.",
	},
	["race.tauren.npc_meet.w02.01"] = {
		"{other} ha un sapere da condividere. Gli anziani dicono che un tauren saggio tiene un orecchio per il vento e uno per il maestro.",
		"Un maestro. Chino la testa, un po' per rispetto e un po' perché le corna non tirino giù la lampada.",
		"Le lezioni sono come il pascolo: un po' ogni giorno, e la mandria cresce forte.",
	},
	["race.tauren.other_action.w02.01"] = {
		"risponde al saluto con un cenno lento e profondo, alla maniera della gente delle pianure.",
		"china la grande testa in un saluto gentile, le corna piegate di lato per non sembrare una minaccia.",
	},
	["race.tauren.npc_meet.w08.001"] = {
		"Un tetto, e qualcuno che lo custodisce. Un tempo il mio popolo caricava la casa sul dorso di un kodo a ogni stagione: una casa che resta ferma mi sembra ancora un ospite che non se ne va mai.",
		"Pareti che non si spostano. Tra i clan delle pianure, la casa andava dove andava la mandria. Proverò a dormire in una che ha smesso di camminare.",
		"Quattro mura e una porta. A Mulgore saprei da che parte arriva il vento; qui dentro dovrò fidarmi di chi tiene la locanda.",
	},
	["race.tauren.npc_meet.w08.002"] = {
		"Qualunque cosa ci sia nel pentolone, ne prendo una ciotola. Una ciotola grande: capirai perché quando mi siedo.",
		"Dammi da mangiare come a due viandanti. Prometto di pagare per uno e mezzo.",
	},
	["race.tauren.npc_meet.w08.003"] = {
		"Un oste di poche parole. Bene. Nelle pianure si dice che il kodo che muggisce meno è quello che tira più a lungo.",
		"Parole brevi e un cenno verso le scale. Un'accoglienza che un tauren capisce: non siamo mai stati tipi da lunghi discorsi sulla soglia.",
	},
	["race.tauren.npc_meet.w08.004"] = {
		"Grazie dell'accoglienza. Nelle pianure all'ospite si offre prima l'acqua: la prenderei volentieri anche qui.",
		"Una parola calda sulla soglia. Il mio popolo risponderebbe con un dono, ma io porto solo la polvere della strada.",
	},
	["race.tauren.npc_meet.w08.005"] = {
		"Una persona del mio popolo custodisce questo focolare. Ci scambiamo il cenno lungo e lento delle pianure, e qualcosa nelle mie spalle si scioglie.",
		"Un tauren dietro il banco, lontano dall'erba o vicino che sia, poco importa. Mangerò bene, e nessuno guarderà due volte le mie corna.",
	},
	["race.tauren.npc_meet.w08.006"] = {
		"Merce piccola su un banco piccolo. Le mie mani sono fatte per le pelli e i carichi pesanti: prendo ogni ninnolo come se fosse un uovo d'uccello.",
		"Tutto quello che c'è su questo banco mi sta nel palmo, tre pezzi alla volta. Conto le monete piano, per non spazzare la merce sul pavimento.",
		"Lo scaffale di un mercante è un posto pericoloso per un paio di corna. Tengo la testa ferma e indico con un dito, piano.",
	},
	["race.tauren.npc_meet.w08.007"] = {
		"Pelli, cuoio, un buon otre. Fammi vedere quello che serve a una lunga camminata, e lascia le cose luccicanti a gente più leggera.",
		"Mi serve quello che tiene un viandante sfamato e all'asciutto. Se è solo grazioso, può restare a te.",
		"Corda buona, filo robusto, sale per la carne. Le pianure hanno insegnato al mio popolo a comprare ciò che ripara e ciò che conserva.",
	},
	["race.tauren.npc_meet.w08.008"] = {
		"Quel sorriso misura la mia stazza e raddoppia il prezzo. Sorriderò anch'io, e lo dimezzerò.",
		"{other} mi guarda come un cacciatore guarda un kodo: un sacco di pelle da lavorare.",
	},
	["race.tauren.npc_meet.w08.009"] = {
		"Uno dei Reietti dietro il banco. Il mio popolo ha parlato in loro favore davanti all'Orda, sperando che si trovasse una cura. Guardando {other}, lo spero ancora.",
		"Un mercante dei Reietti. La Madre Terra non esclude nessuno dal suo cerchio, insegnano gli anziani. Facile a dirsi; più difficile dirlo a un volto come quello, e crederci.",
	},
	["race.tauren.npc_meet.w08.010"] = {
		"Gli anziani del mio popolo insegnano camminandoti accanto, non parlandoti addosso. Chiederò a {other} di mostrarmi prima e di spiegare poi.",
		"Certe conoscenze arrivano solo a chi sa stare fermo abbastanza a lungo. Io so restare immobile come una pietra eretta: chiedetelo a qualunque plainstrider mi sia passato accanto.",
	},
	["race.tauren.npc_meet.w08.011"] = {
		"Insegnami come insegneresti a chiunque. Lasciami solo un po' più di spazio intorno quando ci esercitiamo.",
		"Ho voglia di imparare. Se qualcosa si rompe mentre ci provo, non sarà apposta: noi tauren siamo semplicemente larghi.",
	},
	["race.tauren.npc_meet.w08.012"] = {
		"Una viverna, e chi ne conosce gli umori. I tauren non sono mai stati fatti per il cielo, ma il cielo non sembra badare al peso in più.",
		"{other} mi squadra, poi guarda la viverna, poi di nuovo me. La bestia sospira. Faccio finta di non sentire.",
		"La viverna sposta le ali quando mi avvicino, come se mi pesasse. Tra noi c'è un'intesa: a nessuno dei due piace il primo balzo.",
	},
	["race.tauren.npc_meet.w08.013"] = {
		"I miei zoccoli preferiscono l'erba, ma la strada è lunga. Dammi la bestia alata più forte che hai, e prima nutrila bene.",
		"Gli zoccoli sono fatti per la terra. Scegli la bestia più robusta che hai: dovrà portare la fiducia di un tauren intero.",
	},
	["race.tauren.npc_meet.w08.014"] = {
		"Un banchiere. I clan delle pianure tenevano la ricchezza su quattro zampe e la contavano all'abbeveratoio. Le monete in una cassa chiusa sono una mandria ben più strana.",
		"Un tempo il mio popolo misurava la ricchezza di una famiglia in kodo. Chissà quante monete fanno un buon kodo. Più di quante ne abbia io, probabilmente.",
	},
	["race.tauren.npc_meet.w08.015"] = {
		"Qualcuno con un problema, che alza lo sguardo verso di me. Essere grandi vuol dire che la gente ti porta le cose pesanti. E sia: sono {g:fatto|fatta} per portare.",
		"Nelle pianure, a uno straniero che chiedeva aiuto si dava l'acqua prima ancora di parlare. Sentiamo di cosa ha bisogno {other}.",
		"Un tauren non volta le spalle a chi chiede aiuto: si prende solo il tempo di capire. Avanti, {other}.",
	},
	["race.tauren.npc_meet.w08.016"] = {
		"Parla, e prenditi il tuo tempo. Un tauren ascolta fino in fondo prima di decidere qualcosa.",
		"Raccontami tutto. Il mio popolo segue un guaio come segue una pista: fino al posto dove la bestia si corica.",
	},
	["race.tauren.npc_meet.w08.017"] = {
		"Gli anziani raccontano di come le lame dell'Orda aiutarono a scacciare i centauri da Mulgore. Per questo saluto con un cenno ogni guardia dell'Orda, chiunque sia.",
		"I colori dell'Orda su un posto di guardia attento. Prima, il mio popolo percorreva le pianure senza mura. Ora le mura ci sono, ed è strano quanto facciano sentire al sicuro.",
		"Una guardia dell'Orda, con i colori accanto ai quali il mio popolo ha scelto di stare. Scelto: è la parola che usano sempre gli anziani.",
	},
	["race.tauren.npc_meet.w08.018"] = {
		"Una guardia dell'Alleanza, e io sono la cosa più grossa su questa strada. Nascondersi non è tra i doni del mio popolo. Passi lenti, allora, e mani aperte.",
		"La loro guardia cerca l'acciaio appena le mie corna entrano in vista. Non ne faccio una colpa: da lontano, un tauren è difficile da scambiare per un amico.",
	},
	["race.tauren.npc_meet.w08.019"] = {
		"tiene entrambe le mani aperte e basse, le corna inclinate di lato, mentre la guardia dell'Alleanza ne prende le misure.",
		"rallenta il passo, gli zoccoli che risuonano sulla strada, e alla guardia nemica non dà altro motivo di allarme che la propria stazza.",
	},
	["race.tauren.npc_meet.w08.020"] = {
		"Ogni parola di {other} ne nasconde un'altra ripiegata dentro. I veggenti del mio popolo parlano così. Ascolto il vento sotto le parole.",
		"Indovinelli. I veggenti di Mulgore rispondono allo stesso modo, con una domanda e un lungo sguardo. Pazienza, allora.",
	},
	["race.tauren.npc_meet.w08.021"] = {
		"risponde al benvenuto allegro con una risata profonda che sembra partire dagli zoccoli.",
		"sbuffa a lungo, con calore divertito: il modo delle pianure di ridere insieme agli altri.",
	},
	["race.tauren.npc_meet.w08.022"] = {
		"Un cuore pesante dietro quel volto. Il mio popolo siede accanto al dolore invece di parlargli sopra. Starò in silenzio un po', con {other}.",
		"C'è tristezza in questa persona. Gli anziani offrirebbero una pipa e del silenzio. Io ho solo il silenzio, ma è di quello buono.",
	},
	["race.tauren.npc_meet.w08.023"] = {
		"Cairne Bloodhoof. Ogni tauren conosce i racconti; nessuno ti prepara alla vastità del silenzio che gli sta intorno.",
		"L'Alto Capo. Il mio popolo ha percorso le pianure sotto la sua parola, e sotto la sua parola ha smesso di vagare. Abbasso le corna, piano.",
		"Davanti all'Alto Capo, anche un tauren si sente piccolo. Per una volta, è una bella sensazione.",
	},
	["race.tauren.other_action.w08.001"] = {
		"Una battuta di caccia? Bene. Indicami la pista e terrò il passo.",
		"Mi unisco a voi. Una mandria si muove più sicura unita, e così i viandanti.",
		"Contate anche su un tauren. Mangio tanto, ma porto di più.",
	},
	["race.tauren.other_action.w08.002"] = {
		"Anche a te, viandante. Che i tuoi otri restino pieni.",
		"Pace anche a te. Che la Madre Terra tenga d'occhio la tua strada.",
	},
	["race.tauren.other_action.w08.003"] = {
		"Uno scambio, allora. Nelle pianure lo si suggellava dividendo un boccone. Ti risparmio il pasto.",
		"Scambiamo onestamente. Di un tauren che imbroglia negli scambi si parla a ogni fuoco, da Mulgore fino al mare.",
	},
	["race.tauren.other_action.w08.004"] = {
		"Un incontro? Volentieri. Tieni i piedi ben piantati: spingo come un kodo appoggiato a uno steccato.",
		"Va bene. I vitelli del mio popolo lo imparano prima ancora di correre. Quando vuoi.",
		"Lottare con un tauren? Hai più coraggio di quanto sembri. Avanti, allora.",
	},
	["race.tauren.other_action.w08.005"] = {
		"Un incontro tra amici? Ah! Chi finisce nella polvere cucina il prossimo pasto.",
		"Io e te? Bene. Tu bada alle corna, io baderò al tuo orgoglio.",
	},
	["race.tauren.other_action.w08.006"] = {
		"Un compito affidato, e accettato. Il mio popolo dice che una promessa è un paletto piantato nel terreno: puoi andartene, ma resta dove l'hai lasciato.",
		"Un altro guaio sulle spalle. Va bene: sono spalle larghe, ed è a questo che servono.",
	},
]==])

NS:RegisterContextTexts("race:tauren", "itIT", "base_world", [==[
	["race.tauren.journey.001"] = {
		"Un tauren in cielo. I miei nonni riderebbero, e poi si aggrapperebbero alla sella con tutte e due le mani, come sto facendo io.",
		"Gli zoccoli sono fatti per la terra. Quassù li tengo ben fermi e cerco di non pensare a quanto sia lontana l'erba.",
		"La bestia sotto di me brontola. Ho il sospetto che stia calcolando il mio peso, e che il risultato non le piaccia.",
	},
	["race.tauren.quest_complete.001"] = {
		"Fatto, come avevo detto. Per il mio popolo una promessa è come l'impronta di uno zoccolo nell'argilla: indurisce e resta.",
		"Parola mantenuta. Un anziano annuirebbe senza dire niente, che per un anziano è moltissimo.",
		"Finito, e finito come si deve. Gli anziani direbbero che non c'è altro modo di finire una cosa.",
	},
	["race.tauren.quest_complete.002"] = {
		"Ecco qua. La prossima volta chiedimi qualcosa di pesante: sono {g:fatto|fatta} apposta.",
		"Tutto fatto. Se c'è qualcosa da portare, da spingere o da schiacciare sedendoci sopra, sai dove trovarmi.",
		"Finito. Tutto qui? Avrò chinato la testa sì e no una volta.",
	},
	["race.tauren.quest_complete.003"] = {
		"si tocca il petto con la mano aperta, come per rimettere qualcosa al suo posto.",
		"china le corna in un cenno lento e soddisfatto.",
		"lascia andare la faccenda con la calma di chi è abituato a stagioni lunghe e a strade ancora più lunghe.",
	},
	["race.tauren.quest_progress.001"] = {
		"Ecco tutto. Ora la lunga camminata di ritorno, che è la parte che piace alle mie gambe.",
		"Tutto ciò che era stato chiesto è fatto. Un tauren torna come torna una mandria: senza fretta, ma sicuro della strada.",
	},
	["race.tauren.journey.w02.01"] = {
		"Zoccoli sulla terra, finalmente. La Madre Terra mi regge meglio di qualsiasi ala.",
		"Il cielo è stato gentile, ma la terra è casa. La sento sotto gli zoccoli prima ancora di vederla.",
	},
	["race.tauren.journey.w08.001"] = {
		"Da quassù le mandrie sembrerebbero semi sparsi. Le cerco lo stesso, per pura abitudine.",
		"La terra si allontana e la scruto in cerca di mandrie, come il mio popolo ha sempre fatto. Da quest'altezza un kodo sarebbe una briciola.",
		"Sotto di me il mondo diventa una pelle stesa ad asciugare, con i fiumi per cuciture. Ci cerco le mandrie lo stesso.",
	},
	["race.tauren.journey.w08.002"] = {
		"si sistema in sella con cura, le corna basse contro il vento, mentre le ali prendono l'aria.",
		"si sporge sul collo della viverna mentre il suolo si allontana, le corna basse e la criniera al vento.",
		"stringe le redini mentre la viverna si dà la spinta, il grande corpo curvo in avanti per farsi, per un attimo, un po' più piccolo.",
	},
	["race.tauren.journey.w08.003"] = {
		"Ogni colpo d'ala mette più aria tra me e la Madre Terra. Lei è paziente. Mi riavrà presto.",
		"Su, nel vento. La terra non lascia andare facilmente un tauren, e nemmeno io la lascio andare del tutto.",
		"Staccarsi dalla terra è la cosa più strana che un tauren possa fare. Tengo una mano sulla sella e un pensiero sul suolo là sotto.",
	},
	["race.tauren.journey.w08.004"] = {
		"Calma, bestia mia. Lo so che peso. Consideralo un allenamento.",
		"Piano, piano. Sì, tutto quanto. Vola lenta, e all'arrivo potrai lamentarti.",
	},
	["race.tauren.journey.w08.005"] = {
		"Il vento mi prende le corna come un paio di vele. Abbasso la testa e cerco di avere una forma più piccola di quella che ho.",
		"Quassù l'aria mi tira le corna e la criniera come se volesse tenersele. Tengo la testa bassa e la lascio provare.",
	},
	["race.tauren.journey.w08.006"] = {
		"Terra. Batto uno zoccolo, per essere {g:sicuro|sicura} che sia quella vera e non altro cielo che finge.",
		"Giù. Le ginocchia riprendono la terra come vecchi amici che si ritrovano. La prossima volta, magari, vado a piedi.",
		"Le ali si chiudono e la terra torna sotto di me, solida e indifferente. La bacerei, se le corna lo permettessero.",
	},
	["race.tauren.journey.w08.007"] = {
		"scivola giù dalla viverna e resta un attimo a zoccoli ben piantati, come se il terreno potesse provare a inclinarsi.",
		"scende di sella, batte uno zoccolo per svegliare le gambe e dà alla bestia una pacca riconoscente sul collo.",
	},
	["race.tauren.journey.w08.008"] = {
		"Un lungo tratto nell'aria. Il mio popolo copriva distanze così in una stagione di cammino; io l'ho fatto tra due pensieri, e non so se esserne {g:grato|grata}.",
		"Tanta terra mi è passata sotto, e nemmeno un filo d'erba toccato. Un viaggio senza il camminare è come un pasto senza la fame.",
		"Tanto tempo sopra il mondo, e adesso torna tutto sotto gli zoccoli in un colpo solo. Le gambe hanno bisogno di un momento per credere di nuovo alla distanza.",
	},
	["race.tauren.journey.w08.009"] = {
		"La viverna si scrolla, contenta di essersi liberata di me. Io provo più o meno lo stesso per il cielo.",
		"Ci lasciamo in buoni rapporti, la viverna e io. Siamo sollevati tutti e due, e tutti e due abbastanza educati da non dirlo.",
		"La bestia non si volta nemmeno andando via. Ha portato un tauren: si è guadagnata il riposo.",
	},
	["race.tauren.quest_complete.w08.001"] = {
		"Fatto. Un compito finito è un tratto di strada percorso fino in fondo; gli anziani dicono che la si ringrazia prima di lasciarla.",
		"Ecco. Gli anziani del mio popolo dicono che ogni strada percorsa fino in fondo merita un ringraziamento. Grazie, strada.",
		"Finito. Prima di prendere il sentiero successivo, un tauren dovrebbe ringraziare quello appena percorso. Quindi grazie, e avanti.",
	},
	["race.tauren.quest_complete.w08.002"] = {
		"Ecco a te. Occhio alle corna quando ti sporgi a prenderlo: tutti si dimenticano delle corna.",
		"È tuo. Fa' piano a sporgerti oltre di me: c'è parecchio tauren da scavalcare.",
		"Eccolo. Farei un inchino, ma con corna di questa misura servono spazio e un preavviso.",
	},
	["race.tauren.quest_complete.w08.003"] = {
		"si china e posa un attimo il palmo largo sul terreno, un ringraziamento silenzioso alla Madre Terra per un compito portato a termine.",
		"si piega a sfiorare il suolo con due dita, poi la fronte, senza fretta, come per saldare un piccolo debito con la terra.",
		"preme una mano aperta a terra e ve la tiene un battito più a lungo di quanto un estraneo riterrebbe necessario.",
	},
	["race.tauren.quest_complete.w08.004"] = {
		"Come semi d'erba gettati al vento: tu li getti, e il resto lo decidono le pianure. A loro la parola, dunque.",
		"Lavoro consegnato. Se darà frutto è affare di un'altra stagione: le pianure mi hanno insegnato a lasciar fare alle stagioni.",
	},
	["race.tauren.quest_complete.w08.005"] = {
		"Che la tua acqua resti dolce e le tue mandrie numerose. In Mulgore ci si saluta così.",
		"Cammina col vento alle spalle. È ciò che il mio popolo augura a chiunque abbia aiutato.",
		"Che la Madre Terra tenga saldo il terreno sotto i tuoi passi. Buon lavoro, e fatto volentieri.",
	},
	["race.tauren.quest_complete.w08.006"] = {
		"Quasi tutti ringraziano un tauren come ringrazierebbero una rupe: testa all'indietro, e da una distanza prudente.",
		"Altra gratitudine dal basso. Ho imparato a chinarmi un po', così la gente non si storce il collo per essere gentile.",
		"Un altro grazie detto col collo piegato all'indietro. Un giorno qualcuno ringrazierà un tauren senza fare prima un passo indietro.",
	},
	["race.tauren.quest_complete.w08.007"] = {
		"Gli anziani raccontano dei lunghi anni di vagabondaggio, quando niente restava in piedi a lungo. Forse per questo una cosa finita piace tanto a un tauren.",
		"Per secoli, dicono i narratori, il lavoro del mio popolo veniva caricato sui kodo ogni pochi giorni e portato via. Un lavoro che resta dove lo lasci sembra quasi un lusso.",
		"Per un nomade niente è mai finito: il campo è sempre in cammino. Da quando la rupe è diventata casa, dicono i narratori, il mio popolo ha imparato il sapore delle cose concluse. Mi piace.",
	},
	["race.tauren.quest_complete.w08.008"] = {
		"È fatto, e fatto con tutte e due le mani. Un tauren non fa niente a metà.",
		"Finito come si deve, senza scorciatoie. Il mio popolo non è mai stato bravo con gli sforzi piccoli.",
		"Portato a termine da cima a fondo. Noi tauren siamo troppo grossi per le mezze misure.",
	},
	["race.tauren.quest_complete.w08.009"] = {
		"Se qualcosa è morto per questo compito, spero di essermi {g:fermato|fermata} a ringraziarlo. Un cacciatore del mio popolo me lo chiederebbe prima ancora della ricompensa.",
		"Prima delle monete, la vecchia domanda delle pianure: ho reso grazie per ciò che ho preso? Credo di sì. Spero di sì.",
	},
	["race.tauren.quest_complete.w08.010"] = {
		"Fatto. Se c'è una ricompensa, che sia cibo. Sfamare un tauren è un'impresa a parte.",
		"Le monete vanno bene. Il pane andrebbe meglio. A un tauren viene fame anche solo ad attraversare una stanza.",
		"Finito. Per caso hai qualcosa da mangiare? Lo chiedo per conto di uno stomaco molto grande.",
	},
	["race.tauren.quest_complete.w08.011"] = {
		"deve chinarsi parecchio per prendere la ricompensa, e si raddrizza con la prudenza di chi conosce bene le travi basse.",
		"si piega quasi in due per accettare la ricompensa, poi si rispiega in tutta la sua altezza, un'articolazione dopo l'altra.",
		"prende la ricompensa fra due dita enormi, con la delicatezza di un kodo che scavalca un nido.",
	},
	["race.tauren.quest_complete.w08.012"] = {
		"An'she vede le imprese del giorno e Mu'sha quelle del buio, così insegnano gli anziani. In un caso o nell'altro, questa è stata vista.",
		"Qualunque dei due occhi della Madre Terra fosse aperto, ha visto questo lavoro finito. Per un tauren basta come testimone.",
		"Niente folla, niente araldi. La Madre Terra ha due occhi, il sole e la luna, e uno dei due vede sempre il lavoro.",
	},
	["race.tauren.quest_complete.w08.013"] = {
		"Un'altra piccola rata di un vecchio debito. Gli orchi sono stati al fianco del mio popolo contro i centauri, dicono gli anziani, e un tauren ricorda chi gli è stato accanto.",
		"Cairne insegna che l'aiuto dell'Orda nelle guerre contro i centauri è un debito che vale la pena pagare piano e volentieri. Ogni compito finito ne paga un po'.",
	},
	["race.tauren.quest_complete.w08.014"] = {
		"Fatto. Lasciami stare qui un momento, che il cuore rallenti al passo di un kodo.",
		"Finito. Prendo un respiro grande quanto un tauren prima di prendermi un'altra commissione.",
		"Concluso e consegnato. Adesso resto un po' immobile, come un kodo dopo aver guadato un fiume.",
	},
	["race.tauren.quest_complete.w08.015"] = {
		"Se mai sali sulla rupe, trova un fuoco e siediti. In Mulgore si dice che l'ospite si sfama prima di fargli una sola domanda.",
		"Se mai la strada ti porta in Mulgore, cerca un qualsiasi fuoco tauren. L'usanza vuole prima il cibo, poi le domande.",
		"Passa da Bloodhoof Village, un giorno. Dicono che ci sia sempre una pentola sul fuoco, e nessuno ti chiederà il motivo della visita prima che tu abbia mangiato.",
	},
	["race.tauren.quest_complete.w08.016"] = {
		"Niente paroloni. Le lodi stanno addosso a un tauren più o meno come una sella a un toro selvatico.",
		"Ringraziami di meno, per favore. Le lodi mi fanno fremere le orecchie, e poi tutti fissano le orecchie.",
	},
	["race.tauren.quest_complete.w08.017"] = {
		"L'erba non chiede di essere ringraziata perché cresce. Cerco di finire il mio lavoro allo stesso modo, e di solito non ci riesco: mi piace essere {g:ringraziato|ringraziata}.",
		"Nelle pianure niente annuncia di aver finito. L'erba cresce e basta, il fiume arriva e basta. Potrei imparare, e magari domani lo farò.",
	},
	["race.tauren.quest_complete.w08.018"] = {
		"emette un brontolio basso di approvazione, così profondo che lo si sente più nel petto che nelle orecchie.",
		"fa un solo cenno del capo, senza fretta, di quelli che sembrano salire fin dagli zoccoli.",
		"si sfiora un corno con due dita, un piccolo gesto tutto suo, e si volta con aria soddisfatta.",
	},
	["race.tauren.quest_complete.w08.019"] = {
		"Di' pure che è stato un tauren. Non per me: perché il prossimo tauren che passa di qui sia accolto bene.",
		"Se qualcuno chiede chi ha aiutato, ricorda le corna. Il nome del mio popolo è fatto di imprese come questa.",
	},
	["race.tauren.quest_complete.w08.020"] = {
		"Lassù sulla rupe c'è un fuoco che arde senza di me. Un giorno gli racconterò anche questa.",
		"La prossima volta che prenderò l'ascensore per le alture, questa sarà una storia in più da raccontare attorno al fuoco.",
	},
	["race.tauren.quest_complete.w08.021"] = {
		"Madre Terra, era una cosa piccola, ed è stata fatta bene. Spero che ti piacciano le cose piccole fatte bene: ne ho parecchie.",
		"La offro alla Madre Terra, come un cacciatore restituisce una parte della preda. Piccola, ma offerta.",
	},
	["race.tauren.quest_complete.w08.022"] = {
		"Fatto, e senza calpestare niente che non andasse calpestato. Per un tauren è un lavoro di fino.",
		"Finito, e ho pestato solo ciò che se lo meritava. Dalle mie parti questa si chiama grazia.",
		"Tutto fatto. Neanche uno steccato abbattuto. Scrivetelo da qualche parte.",
	},
	["race.tauren.quest_complete.w08.023"] = {
		"Un cucciolo di kodo impara a camminare in una mattina e a portare carichi in un anno. Io sto a metà strada, e questo mi ha aiutato.",
		"Ogni compito finito è un po' di peso in più che so portare. Così si addestrano i kodo, dicono i mandriani: una pietra in più ogni stagione.",
		"La forza cresce come cresce una mandria: piano, e poi tutta insieme in una primavera. Oggi è stato un giorno lento, e conta lo stesso.",
	},
	["race.tauren.quest_complete.w08.024"] = {
		"Che ciò che si è rotto qui ricresca come l'erba dopo un incendio. Nelle pianure succede sempre.",
		"Ecco. Dagli una stagione: le pianure mi hanno insegnato che quasi tutte le ferite della terra si chiudono, se le si lascia in pace.",
	},
	["race.tauren.quest_progress.w08.001"] = {
		"Tutto fatto. Adesso la camminata, al passo del kodo: senza fretta, senza fermarsi.",
		"Questo è tutto. Un tauren porta le notizie come le pianure portano il vento: con costanza, fino in fondo.",
		"Fatto tutto quel che era stato chiesto. Ora si puntano le corna verso chi aspetta.",
	},
	["race.tauren.quest_progress.w08.002"] = {
		"Una parte è fatta. Il resto è là fuori; le pianure mi hanno insegnato che una mandria si raduna una bestia smarrita dopo l'altra.",
		"Una parte. Un cacciatore del mio popolo direbbe che adesso la pista è calda. Continua a seguirla.",
		"Un pezzo di strada. Pazienza: nemmeno un kodo attraversa Mulgore in un passo solo.",
	},
	["race.tauren.quest_progress.w08.003"] = {
		"spunta una parte del compito su un dito largo e si guarda intorno in cerca del resto.",
		"grugnisce: mezzo lavoro fatto, e nessuna fretta di ammettere che è solo mezzo.",
		"muove un orecchio, confronta ciò che è fatto con ciò che resta, e riparte con un passo regolare e instancabile.",
	},
	["race.tauren.reputation_change.w08.001"] = {
		"Un po' più di fiducia, guadagnata alla maniera dei tauren: piano, come crescono le corna a un vitello.",
		"Qualcuno ha un'opinione migliore di me, adesso. Il mio popolo dice che un buon nome è come un pozzo profondo: lo si scava piano, e non si secca mai.",
		"La benevolenza cresce come l'erba di Mulgore dopo gli incendi: in silenzio, e poi ovunque.",
	},
	["race.tauren.rest_enter.w08.001"] = {
		"Finalmente riposo. Il mio popolo ha imparato a riposare dovunque si fermasse la mandria, e io non ne ho mai perso l'abitudine.",
		"Un posto dove fermarsi. Un tauren dorme quasi ovunque; è svegliarsi con un corno impigliato da qualche parte che farei volentieri a meno.",
		"È ora di posare il carico. Da qualche parte dentro di me un vecchio mandriano conta i capi, li trova tutti, e mi lascia dormire.",
	},
	["race.tauren.rest_enter.w08.002"] = {
		"Un tetto, un fuoco e un letto che finisce alle mie ginocchia. Prenderò il pavimento e un mucchio di pelli, come al solito, e mi troverò meglio.",
		"Le locande sono fatte per chi dorme più corto. Stendo una coperta accanto al focolare e dico al locandiere che è un'usanza tauren. Adesso lo è.",
	},
	["race.tauren.rest_enter.w08.003"] = {
		"toglie finalmente il peso dagli zoccoli, e tutta la grande mole sembra abbassarsi di un palmo.",
		"si siede piano, come fanno le cose grandi, e lascia andare un lungo respiro che sembra salire dal suolo.",
	},
]==])

NS:RegisterContextTexts("race:tauren", "itIT", "base_dialogues", [==[
	["race.tauren.npcd_flightmaster_bye.w08.001"] = {
		"Ecco fatto. La bestia ha brontolato per il peso, ma ti porterà: ha portato di peggio.",
		"Tieniti forte e non badare ai lamenti. Sotto un tauren sbuffa sempre, poi vola dritta e sicura.",
	},
	["race.tauren.npcd_flightmaster_open.w08.001"] = {
		"Zoccoli nelle cinghie, corna basse, e piegati con la bestia. È tutto quello che serve sapere a un tauren.",
		"Sali su, piano. Tieni le corna basse al decollo: le ali non amano compagnia.",
	},
	["race.tauren.npcd_flightmaster_route.w08.001"] = {
		"Lungo e tranquillo. Di solito i tauren non dicono niente per tutto il viaggio, e scendono con l'aria di chi s'è riposato.",
		"Silenzioso, per lo più. Voi tauren guardate la terra scorrere senza una parola, e scendete più calmi di quando siete saliti.",
	},
	["race.tauren.npcd_guard_bye.w08.001"] = {
		"Cammina in pace. Se sulla tua strada ci sono guai, mi fanno pena loro.",
		"Chi cerca rissa con un tauren per strada si merita quello che trova. Buon viaggio.",
	},
	["race.tauren.npcd_guard_danger.w08.001"] = {
		"Niente di piccolo darà fastidio a chi ha la tua stazza. Le cose grosse ti noteranno per prime: tieni gli occhi alti.",
		"Le bestiole ti lasceranno passare. Quelle che non si spostano sono quelle di cui preoccuparsi: tienile d'occhio.",
	},
	["race.tauren.npcd_guard_directions.w08.001"] = {
		"Il tuo popolo ha attraversato le pianure senza strade. Leggi queste vie allo stesso modo: il terreno è consumato dove passa la gente.",
		"Seguine le tracce come faresti con una mandria. Dove la terra è battuta, la gente cammina; dove è più dura, la gente si raduna.",
		"Cerca il fumo e ascolta le voci, come quando si cerca un accampamento. Meglio indicarti questo che darti svolte che dimenticheresti.",
	},
	["race.tauren.npcd_guard_open.w08.001"] = {
		"Pace a te. Non capita spesso di dover alzare gli occhi per guardare chi interrogo.",
		"Ah, un tauren. Siete i più facili da vedere e i meno faticosi da sorvegliare. Che c'è?",
		"Salute. Con i tauren raramente devo alzare la voce. Parla, ti ascolto.",
	},
	["race.tauren.npcd_innkeeper_bye.w08.001"] = {
		"Torna quando vuoi. La panca grande ti aspetterà: tanto nessun altro ci sta.",
		"Va' piano, e torna. Pochi ospiti lasciano una stanza tranquilla come la lascia un tauren.",
		"Abbassa la testa uscendo: occhio alle corna sulla porta, e alla strada dopo.",
	},
	["race.tauren.npcd_innkeeper_news.w08.001"] = {
		"Quelli delle carovane dicono che i centauri razziano ancora le pianure. So che il tuo popolo combatte quella guerra da tanto tempo.",
		"Voci dalla strada: i centauri non hanno ancora imparato a lasciare in pace i tauren. Certe cose non cambiano, eh?",
		"Ogni mandriano che passa ha una storia di razzie dei centauri. Immagino che la tua gente le abbia sentite tutte, e qualcuna l'abbia vissuta.",
	},
	["race.tauren.npcd_innkeeper_open.w08.001"] = {
		"Entra, entra. In fondo c'è una panca fatta per la tua stazza: la tengo libera per i tauren.",
		"Accomodati. Prendi la panca grande vicino al muro: è l'unica di cui mi fiderei sotto un tauren.",
	},
	["race.tauren.npcd_innkeeper_open.w08.002"] = {
		"Un tauren alla mia porta. Tutta la sala si calma un po' quando entra qualcuno della tua gente. Siediti, e dimmi cosa ti serve.",
		"Vieni a sederti. La gente abbassa la voce quando entra un tauren; non ho mai capito perché, ma mi fa comodo.",
	},
	["race.tauren.npcd_innkeeper_rest.w08.001"] = {
		"Ti accosto due pagliericci: per un tauren uno non è mai bastato.",
		"Nella stanza grande c'è una stuoia per terra, larga quanto vuoi, e nessun letto che ti si spezzi sotto.",
	},
	["race.tauren.npcd_innkeeper_sit.w08.001"] = {
		"Siediti quanto vuoi. I tauren non hanno mai fretta, e la sala ci guadagna.",
		"Bene, sistemati. Quando un tauren si siede, gli altri ospiti si ricordano che non c'è fretta.",
	},
	["race.tauren.npcd_innkeeper_thanks.w08.001"] = {
		"Un grazie da un tauren, con quella voce. Sembra una benedizione anche quando non lo è.",
		"Il tuo grazie esce così profondo e lento che mi viene quasi voglia di inchinarmi. Su, non è niente.",
	},
	["race.tauren.npcd_merchant_bye.w08.001"] = {
		"Usalo finché non si rompe: i tauren non sprecano niente, e a me piace vendere a chi non spreca.",
		"Arrivederci. So che lo consumerai fino all'ultimo filo prima di pensare a comprarne un altro.",
		"Un tauren compra una volta e tiene la roba per anni: male per gli affari, bene per la merce. Arrivederci.",
	},
	["race.tauren.npcd_merchant_news.w08.001"] = {
		"Tutti vogliono cuoio di kodo, e nessuno ha il coraggio di chiedere a un tauren dove trovarlo. Buffo, no?",
		"Il prezzo delle pelli? In salita, come sempre. Metà dei clienti cerca cuoio di kodo, e ammutoliscono tutti appena entra un tauren.",
	},
	["race.tauren.npcd_merchant_open.w08.001"] = {
		"I tauren commerciano come cacciano: con pazienza, prendendo solo quel che serve. Lo rispetto. Guarda pure.",
		"Prenditi il tuo tempo. Ho già venduto ai tauren: guardate una cosa a lungo, poi la comprate una volta sola, e bene.",
	},
	["race.tauren.npcd_merchant_open.w08.002"] = {
		"Occhio agli scaffali quando ti giri! L'ultimo tauren entrato qui s'è dovuto pagare tutto quello che le corna avevano buttato giù.",
		"Attenzione con le corna vicino alle lanterne appese! Chi rompe paga, e a prezzo pieno.",
	},
	["race.tauren.npcd_merchant_thanks.w08.001"] = {
		"Che la Madre Terra sorrida anche a te, come direbbe la tua gente. L'ho detto bene?",
		"Grazie a te. Ti risponderei alla maniera dei tauren, se la sapessi; la Madre Terra protegga la tua strada, può andare?",
	},
	["race.tauren.npcd_merchant_wares.w08.001"] = {
		"Borse buone con cinghie larghe, corde che tengono, otri grandi abbastanza per la tua stazza. Guarda pure.",
		"Zaini robusti, corde lunghe, un otre che non si svuota prima di te. Roba fatta per la strada di un tauren, per lo più.",
	},
	["race.tauren.npcd_trainer_open.w08.001"] = {
		"Di forza ne hai in abbondanza. Io ti insegnerò dove metterla.",
		"Un tauren. Il peso c'è già; il mio lavoro è dargli una direzione. Cominciamo.",
	},
]==])
