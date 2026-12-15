-- Base texts in Italian, ADR 0063: the lines of the human only (a rule that asks exactly this race and no class). One
-- source per pack, context "race:human": built at login only for a character of this race, let go otherwise (LANG-2).
-- The rules are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("race:human", "itIT", "base_combat", [==[
	["battle.human.01"] = {
		"Per ogni campo bruciato di Elwynn, per ogni casa senza ritorno!",
		"Per le fattorie, per i mulini, per chi stasera aspetta alla finestra!",
	},
	["victory.human.01"] = {
		"Un altro giorno in cui i nostri figli non dovranno combattere.",
		"Uno di meno sulle strade di casa. Stanotte qualcuno dormirà tranquillo.",
	},
	["race.human.battle.001"] = {
		"Per Roccavento e per l'Alleanza! Tenete la posizione!",
		"Per il Leone! Sbrighiamoci!",
		"Roccavento non scappa mai! Be', a volte marcia in fretta. Non oggi!",
	},
	["race.human.battle.002"] = {
		"Respira. Piedi larghi, occhi sulle mani. In Elwynn ogni ragazzo della milizia impara almeno questo.",
		"Il cuore batte come il martello di un fabbro. Bene: vuol dire che funziona ancora.",
		"Non è il primo scontro, non sarà l'ultimo. Supera solo questo.",
	},
	["race.human.battle.003"] = {
		"assume la posizione come una recluta della milizia che ha finalmente capito a cosa servivano le esercitazioni.",
		"serra la mascella con la calma testarda della gente dei campi, che i predoni li ha già visti.",
		"avanza senza fronzoli, alla maniera semplice di chi combatte perché qualcuno deve farlo.",
	},
	["race.human.lowhp.001"] = {
		"Non così. Non lontano da casa, senza nessuno che possa dire loro dove.",
		"Resisti. Ci sono ancora campi da percorrere e tavole a cui sedere. Resisti.",
	},
	["race.human.lowhp.002"] = {
		"Mi sono {g:fatto|fatta} più male cadendo da un carro di fieno! ...No, non è vero.",
		"Ancora in piedi! Qualcuno mi aiuti a restarci!",
	},
	["race.human.threat.001"] = {
		"Roccavento ha resistito a due guerre. Posso resistere anche a te.",
		"Al tuo posto me ne andrei. I contadini di Westfall non sono stati gli unici a imparare a reagire.",
	},
	["race.human.victory.001"] = {
		"Roccavento resiste, e io con lei!",
		"Uno in meno di cui il regno debba preoccuparsi.",
		"Per il Leone di Roccavento! Chi è il prossimo?",
	},
	["race.human.victory.002"] = {
		"Fortuna e un po' di addestramento. Soprattutto fortuna. Non ditelo a nessuno.",
		"Respiro ancora. A casa dicevano sempre che avrei combinato qualcosa; nessuno ha mai detto cosa.",
		"In vita. Può bastare. Il resto si sistemerà dopo.",
	},
	["race.human.victory.003"] = {
		"abbassa la guardia e lancia un'occhiata alla strada alle spalle, come per controllare che la via di casa sia ancora libera.",
		"espira e si ricompone, con il sollievo semplice di chi ha tenuto i guai lontano da una soglia.",
	},
	["race.human.battle.w08.001"] = {
		"Acciaio di Stormwind e testardaggine di Elwynn! Fatti sotto!",
		"Grinta di Elwynn! Vediamo quanto vali!",
	},
	["race.human.battle.w08.002"] = {
		"lancia un'occhiata alle proprie spalle, come la gente del regno ha imparato a fare dopo Lordaeron, poi affronta lo scontro.",
		"prende le misure all'avversario con uno sguardo rapido e guardingo, l'abitudine di un popolo che ha perso un regno e non intende perderne altri.",
	},
	["race.human.battle.w08.003"] = {
		"Naturale. L'unica volta che non cerco guai, sono i guai a cercare me. Molto umano da parte loro.",
		"Guai, di nuovo. Qualcuno nel regno deve tenere un elenco col mio nome in cima.",
	},
	["race.human.battle.w08.004"] = {
		"Per i campi di Elwynn e le campane di Stormwind!",
		"Per i campi arati e le campane che suonano! Avanti!",
		"Campane di Stormwind, questa è per voi!",
	},
	["race.human.battle.w08.005"] = {
		"Forza, allora! Noi umani non abbiamo tempo per avere paura!",
		"Vita breve, pazienza corta. Fatti sotto!",
		"Non viviamo abbastanza per tentennare. Arrivo!",
	},
	["race.human.battle.w08.006"] = {
		"Conta i respiri. Dentro per due, fuori per due, come insegnano alla milizia di Goldshire.",
		"Prima di tutto il respiro regolare. Ogni sergente della milizia di Elwynn dice così, e hanno ragione.",
	},
	["race.human.battle.w08.007"] = {
		"pianta i piedi come se il terreno sotto fosse un campo di Westfall da difendere.",
		"si piazza di traverso sul passaggio come un contadino fra il lupo e l'ovile.",
	},
	["race.human.battle.w08.008"] = {
		"Avevo altri programmi, sai. Programmi migliori. Con delle sedie.",
		"Ah, magnifico. E io che avevo quasi trovato un posto per sedermi.",
	},
	["race.human.battle.w08.009"] = {
		"Hai cercato briga con la gente più testarda a sud di Lordaeron!",
		"Umano sbagliato, momento sbagliato! A Stormwind ci crescono testardi come muli!",
	},
	["race.human.battle.w08.010"] = {
		"Mi tremano le mani. Va bene. I veterani della Seconda Guerra dicono che tremavano anche le loro, e hanno tenuto.",
		"Un tremito nelle dita. I vecchi soldati di Stormwind giurano che tutte le mani tremano prima del primo colpo. E allora tremino.",
	},
	["race.human.battle.w08.011"] = {
		"Lordaeron è caduta perché troppo pochi si sono alzati in piedi! Io mi alzo!",
		"Il nord è andato perduto perché mancava chi restasse saldo. Eccone uno!",
	},
	["race.human.battle.w08.012"] = {
		"si mette in guardia con il coraggio semplice e senza fronzoli di un popolo che ha rialzato la sua città dalle proprie ceneri.",
		"affronta la minaccia senza svolazzi, come gli umani hanno affrontato quasi tutto: con ostinazione, e a piedi.",
	},
	["race.human.battle.w08.013"] = {
		"Facciamo in fretta. Noi umani non viviamo abbastanza per le battaglie lente.",
		"Sbrighiamoci, che dici? Qualcuno qui ha una vita sola.",
	},
	["race.human.battle.w08.014"] = {
		"Stromgarde resiste ancora sugli altipiani contro tutto quel che arriva, dicono i soldati. Io posso resistere a questo.",
		"Se Stromgarde riesce a tenere chiuse le porte contro troll, ogre e peggio, io riesco a restare in piedi contro questo.",
	},
	["race.human.battle.w08.015"] = {
		"Via dalla strada! Queste strade le pagano le tasse del regno, e tu non sei nell'elenco!",
		"Togliti di mezzo! Su questa strada ci passa gente onesta!",
	},
	["race.human.battle.w08.016"] = {
		"prende fiato e si fa avanti, {g:pratico|pratica} davanti allo scontro come un contadino davanti a una volpe nel pollaio.",
		"affronta lo scontro con l'efficienza svelta e scontenta di chi deve sturare un canale intasato.",
	},
	["race.human.battle.w08.017"] = {
		"Luce misericordiosa, ci siamo!",
		"Che la Luce mi tenga tutto intero! Avanti!",
	},
	["race.human.battle.w08.018"] = {
		"Guarda i piedi, non gli occhi. Lo sa qualunque attaccabrighe del Trade District.",
		"Occhi sulle spalle: sono le spalle a muoversi per prime. Gli attaccabrighe delle taverne di Stormwind lo imparano prima dell'alfabeto.",
	},
	["race.human.battle.w08.019"] = {
		"Gli orchi hanno bruciato Stormwind, una volta. L'abbiamo ricostruita più alta. Fai pure del tuo peggio!",
		"Il genere umano è finito a terra altre volte, e si è sempre rialzato. Tocca a te impararlo!",
	},
	["race.human.battle.w08.020"] = {
		"Una vita breve, ed eccomi a spenderne un pezzo per questo. Be'. Che almeno valga.",
		"Un cuore umano ha solo un certo numero di battiti. Qualcuno anche per questo, allora.",
	},
	["race.human.battle.w08.021"] = {
		"sospira come un contadino di Westfall che trova di nuovo lo steccato a terra, e si mette all'opera.",
		"borbotta qualcosa di irripetibile sullo stato delle strade di questi tempi, e si volta ad affrontare il guaio.",
	},
	["race.human.battle.w08.022"] = {
		"Redridge ha tenuto, Westfall tiene, e terrò anch'io!",
		"Chiedi a Redridge come cedono terreno gli umani. Non lo cedono!",
	},
	["race.human.battle.w08.023"] = {
		"Chissà dove c'è gente che vive la sua vita senza pensare a scontri come questo. Bene. È proprio a questo che servono.",
		"Pane nel forno, bambini che litigano, qualche impiegato di Stormwind che sbadiglia. Tutto continua mentre faccio questo. Per questo lo faccio.",
	},
	["race.human.lowhp.w08.001"] = {
		"si asciuga il sangue dagli occhi con la manica e continua, troppo {g:umano|umana} per sapere quando smettere.",
		"sputa, si rimette in equilibrio e resta in piedi con nient'altro che ostinazione e il pensiero di casa.",
	},
	["race.human.lowhp.w08.002"] = {
		"Non ancora. Le campane non hanno suonato per me, e vorrei che continuasse così.",
		"No. Nessuno suonerà una campana a morto per me. Non qui, non così.",
	},
	["race.human.lowhp.w08.003"] = {
		"Ti informo che pago le tasse a Stormwind!",
		"Non si tratta così un suddito del regno!",
		"Qualcuno scriva al reggente di questa faccenda!",
	},
	["race.human.lowhp.w08.004"] = {
		"Respira. Il corpo umano è testardo, se glielo chiedi come si deve. Glielo sto chiedendo.",
		"Dentro e fuori. Questo corpo mi ha portato fin qui; può portarmi attraverso un altro brutto minuto.",
	},
	["race.human.lowhp.w08.005"] = {
		"barcolla, si riprende e continua, con la pazienza ostinata della gente dei campi alla fine di una cattiva stagione.",
		"vacilla, serra la mascella e si rifiuta di cadere, come un palo di steccato di Elwynn dopo una tempesta che si è portata via il fienile.",
	},
	["race.human.lowhp.w08.006"] = {
		"Luce santa, proprio adesso no!",
		"Luce, dammi un altro minuto! Uno solo!",
	},
	["race.human.lowhp.w08.007"] = {
		"Elwynn è verde e lontana. Vorrei rivederla. Quindi, in piedi.",
		"La locanda di Goldshire, i canali di Stormwind, le campane. Non ho finito con nessuno di loro. Tieni duro.",
	},
	["race.human.lowhp.w08.008"] = {
		"Sanguinante sì, {g:battuto|battuta} no. Chiedi a Redridge quanto siamo testardi.",
		"Sanguinare non vuol dire perdere! Noi umani siamo troppo cocciuti per capire la differenza!",
	},
	["race.human.lowhp.w08.009"] = {
		"Troppo breve. Una vita umana è troppo breve per finire in un fosso per questo. Muoviti.",
		"Settant'anni, se ti va bene, e non li cedo per questo. Alzati.",
	},
	["race.human.threat.w08.001"] = {
		"Vattene. Noi umani abbiamo vite brevi e pazienza ancora più breve.",
		"La mia vita è corta, e la mia pazienza di più. Sparisci.",
		"Noi umani non abbiamo anni da sprecare con gli sciocchi. Fuori dai piedi.",
	},
	["race.human.threat.w08.002"] = {
		"Gli orchi hanno raso al suolo Stormwind, e noi l'abbiamo rifatta. Credi di farmi paura?",
		"La nostra città è già stata cenere. Qualunque cosa tu sia, sei un fuoco più piccolo di quello.",
	},
	["race.human.victory.w08.001"] = {
		"Ah! Aspetta che lo sappiano a Goldshire.",
		"Questa finisce nella pila di storie del Lion's Pride.",
		"Qualcuno mi ricordi di raccontarla bene, senza le parti noiose.",
	},
	["race.human.victory.w08.002"] = {
		"Un altro scontro alle spalle. Una vita umana è una breve fila di questi, e io voglio arrivare in fondo alla fila.",
		"Finita. Abbiamo solo un certo numero di anni; preferirei non passare sottoterra quelli che mi restano.",
	},
	["race.human.victory.w08.003"] = {
		"si raddrizza piano, una mano premuta sulle reni, {g:stanco|stanca} come un bracciante alla fine del campo lungo.",
		"butta fuori il fiato e scuote le mani per scacciarne il bruciore, contento e sfinito senza nasconderlo.",
	},
	["race.human.victory.w08.004"] = {
		"Uno in più per il regno. Stormwind può dormire un po' più tranquilla.",
		"La strada del regno resta sgombra ancora per un po'.",
	},
	["race.human.victory.w08.005"] = {
		"Vinto. Se gli impiegati di Stormwind pagassero a nemico, io sarei {g:ricco|ricca} e loro rovinati.",
		"Ecco. Qualcuno dovrebbe pagare una taglia per questo. Quel qualcuno non paga mai.",
	},
	["race.human.victory.w08.006"] = {
		"Bene. Si torna a essere cittadini rispettosi della legge del regno.",
		"E con questo è finita. Dunque, dov'ero {g:rimasto|rimasta}?",
	},
	["race.human.victory.w08.007"] = {
		"Vincere sa di meno, da quando c'è stata Lordaeron. Un regno intero vinceva scontri come questo, e la pestilenza se li è presi lo stesso.",
		"Il nord ha vinto mille piccole battaglie e ha perso la guerra. Questa me la prendo, e cerco di non leggerci troppo.",
	},
	["race.human.victory.w08.008"] = {
		"resta un momento sul campo, con la sagoma ostinata di un popolo che è già stato battuto, ma mai per sempre.",
		"resta immobile mentre torna il silenzio, {g:dritto|dritta} come stanno gli umani dopo averla scampata: un po' tremante, per niente {g:piegato|piegata}.",
	},
	["race.human.victory.w08.009"] = {
		"Niente male per una creatura che ha appena settant'anni in corpo!",
		"Niente male, eh? E gli elfi dicono che abbiamo troppa fretta.",
	},
	["race.human.victory.w08.010"] = {
		"Grazie alla Luce, o alla fortuna, o all'istruttore. Uno dei tre se lo merita.",
		"Lassù qualcuno stava dalla mia parte. In Cattedrale direbbero la Luce; io dico solo grazie.",
	},
	["race.human.victory.w08.011"] = {
		"La prossima volta meno assalti e più cervello. Noi umani impariamo sbagliando prima: è tradizione.",
		"Poteva andare più pulita. Gli umani sono un popolo da secondo tentativo; la prossima la faccio meglio.",
	},
	["race.human.victory.w08.012"] = {
		"A terra, e ci resta! Così si fa nel regno!",
		"Ah! {g:Cresciuto|Cresciuta} a Elwynn, e {g:testardo|testarda} come si deve!",
	},
	["race.human.victory.w08.013"] = {
		"si guarda intorno per vedere se qualcun altro ha bisogno di una mano, un riflesso umano come respirare.",
		"controlla se qualcuno lì vicino si è fatto male, prima di pensare ai propri graffi.",
	},
	["race.human.victory.w08.014"] = {
		"I boschi di Elwynn sono lontani, ma ogni scontro come questo tiene aperta la strada per arrivarci.",
		"Un altro pezzetto di mondo è tornato quieto. Le mura di Stormwind sono solo l'inizio di ciò che va difeso.",
	},
	["race.human.victory.w08.015"] = {
		"Tutto libero! Be', questo pezzo è libero. Il resto del regno tocca a qualcun altro.",
		"Questo angolo è sistemato. Qualcuno avverta il resto del regno che sto arrivando.",
	},
	["race.human.victory.w08.016"] = {
		"Ho le braccia come se avessi trasportato pietre per le mura di Stormwind. Ne valeva la pena.",
		"Ogni muscolo mi fa male come dopo una settimana di fienagione. Prezzo modesto.",
	},
	["race.human.victory.w08.017"] = {
		"Guarda un po'. Nemmeno il reggente avrebbe saputo fare di meglio. Probabilmente non ci sarebbe riuscito affatto.",
		"Qualcuno avverta la corte. Anzi no: troverebbero il modo di tassarlo.",
	},
	["race.human.victory.w08.018"] = {
		"si porta due dita alla fronte, il gesto di ringraziamento rapido e quasi distratto che si usa nei villaggi di Elwynn.",
		"china il capo per un istante, nel modo breve in cui gli umani ringraziano dopo averla scampata.",
	},
	["race.human.victory.w08.019"] = {
		"Quelli che persero Stormwind contro gli orchi combatterono duro quanto me adesso. A volte vincere è solo fortuna con un cappotto migliore.",
		"Combattenti migliori di me sono caduti alle porte di Stormwind, un tempo. Non fingerò che sia stata tutta bravura.",
	},
	["race.human.victory.w08.020"] = {
		"È così che il regno tiene aperte le sue strade: un umano testardo dopo l'altro.",
		"Il regno si regge sulla gente che si rifiuta di cadere. Stavolta mi sono {g:rifiutato|rifiutata}.",
	},
]==])

NS:RegisterContextTexts("race:human", "itIT", "base_spells", [==[
	["race.human.attack.001"] = {
		"Per il regno, e per ogni strada che protegge!",
		"Ecco una lezione che insegnano a Roccavento!",
		"Assaggia la testardaggine del genere umano!",
	},
	["race.human.buff.001"] = {
		"Ecco, {target}. Un piccolo aiuto non ha mai fatto vergognare nessuno.",
		"Avanti, a testa alta. Ci si guarda le spalle a vicenda: è l'unico modo in cui siamo durati.",
	},
	["race.human.heal.001"] = {
		"Piano, {target}. Ho ricucito di peggio durante la mietitura, e se ne sono andati tutti sulle loro gambe.",
		"Ecco fatto, rattoppo concluso. Non costringermi a rifarlo.",
	},
	["race.human.heal.w06.001"] = {
		"Dalle mie parti si dice che una ferita di cui puoi ridere è già mezza guarita. Qualcuno cominci a ridere, allora.",
		"A Stormwind la gente ama dire che il dolore è solo il conto che il corpo presenta. Saldato, allora.",
	},
	["race.human.heal.w06.002"] = {
		"Coraggio in bottiglia, lo chiamano i vecchi soldati. Sa soprattutto di stagno.",
		"Tappata, sigillata, e cara quanto una settimana di pane. Almeno funziona.",
	},
	["race.human.heal.w07.001"] = {
		"I contadini di Elwynn dicono che lo steccato si ripara il giorno che si rompe, non il giorno che le mucche trovano il varco. Riparato, allora.",
		"Si ripara lo steccato prima che la mandria trovi il buco: lo sa ogni bracciante di Elwynn. Fatto.",
	},
	["race.human.attack.w08.001"] = {
		"Omaggio di Stormwind!",
		"Con i saluti del regno!",
		"Tanti cari saluti da Elwynn!",
	},
	["race.human.attack.w08.002"] = {
		"Questo è per Lordaeron!",
		"Per il nord, e per tutti quelli che ha perduto!",
	},
	["race.human.attack.w08.003"] = {
		"Niente svolazzi. Noi umani non abbiamo anni da sprecare in svolazzi.",
		"Semplice e svelto. Le finezze le lascio a chi vive mille anni.",
	},
	["race.human.attack.w08.004"] = {
		"incalza con l'economia sbrigativa di chi ha posti migliori dove stare.",
		"attacca senza cerimonie, tutta fretta umana e mira ostinata.",
	},
	["race.human.attack.w08.005"] = {
		"Per le fattorie vuote di Westfall!",
		"Questo è per ogni fienile bruciato a Redridge!",
	},
	["race.human.buff.w08.001"] = {
		"{g:Pronto|Pronta}, come un miliziano di Goldshire che si allaccia la cintura al primo rintocco della campana d'allarme.",
		"Fatto. La milizia di Elwynn è vestita e fuori dalla porta prima che smetta la campana d'allarme; io non sono da meno.",
	},
	["race.human.buff.w08.002"] = {
		"Bene. A posto. Quel che viene dopo sulla strada, venga pure.",
		"Sono {g:pronto|pronta}. Adesso la strada può fare del suo peggio.",
		"Preparativi fatti. Gli umani non aspettano che i guai bussino.",
	},
	["race.human.buff.w08.003"] = {
		"assesta le spalle come se qualcosa fosse appena andato al suo posto.",
		"prende un respiro lento e si raddrizza un poco, come chi ha controllato ogni fibbia due volte.",
	},
	["race.human.buff.w08.004"] = {
		"I sergenti istruttori di Stormwind dicono che un minuto di preparazione fa risparmiare un'ora a un guaritore. I guaritori sarebbero d'accordo.",
		"Un po' di prontezza adesso, meno bende dopo. Lo dice ogni sergente del regno, e per una volta hanno ragione.",
	},
	["race.human.buff.w08.005"] = {
		"Ecco, {target}. Questo ti accompagnerà per un bel tratto di strada.",
		"Va' pure. Adesso hai qualcosa in più per la strada.",
	},
	["race.human.buff.w08.006"] = {
		"Ogni mano resa un po' più forte è una possibilità in più che qualcuno torni a casa. Così è stata costruita l'Alleanza.",
		"Un po' di forza in più a chi sta dalla nostra parte. Si sono difesi regni con meno di questo.",
	},
	["race.human.heal.w08.001"] = {
		"{g:Rimesso|Rimessa} insieme, più o meno. Un umano non ha anni da passare a curarsi una ferita, quindi guarirà strada facendo.",
		"Chiusa quanto basta. Non c'è tempo per starsene sdraiati: abbiamo una corsa sola, e breve, e io la sto usando.",
	},
	["race.human.heal.w08.002"] = {
		"Basta così. La milizia di Goldshire direbbe che sono {g:pronto|pronta} per il servizio.",
		"Ecco. Qualunque sergente di Elwynn mi giudicherebbe abile alla marcia.",
	},
	["race.human.heal.w08.003"] = {
		"prova la ferita richiusa con un movimento prudente, come un contadino che saggia il manico dell'aratro appena aggiustato.",
		"si piega con cautela dove c'era la ferita, guardandola {g:accigliato|accigliata} come un carrettiere guarda una ruota appena riparata.",
	},
	["race.human.heal.w08.004"] = {
		"Le vite brevi guariscono in fretta, o non guariscono affatto. Questa sta guarendo.",
		"Gli umani guariscono in fretta perché devono. Nessuno ci ha dato il tempo di farlo con calma.",
	},
	["race.human.heal.w08.005"] = {
		"Meglio. Non ditelo ai guaritori della Cattedrale che ho fatto da me: vorranno il loro compenso lo stesso.",
		"{g:Rattoppato|Rattoppata}, e senza dare un soldo alla Cattedrale. Non spargete la voce.",
	},
	["race.human.heal.w08.006"] = {
		"I contadini di Westfall lavorano con di peggio addosso, durante il raccolto. In piedi, allora.",
		"A Westfall legherebbero uno straccio intorno a qualcosa di peggio e tornerebbero alla trebbiatura. Su.",
	},
	["race.human.heal.w08.007"] = {
		"Un graffio così, a Elwynn, ti vale una tazza calda accanto al focolare e una predica. Mi accontenterei della tazza.",
		"A casa, una ferita così ti vale uno sgabello accanto al fuoco e una sgridata. Prenderei lo sgabello e salterei la sgridata.",
	},
	["race.human.heal.w08.008"] = {
		"Chiusa. Torno al lavoro prima che i guai si accorgano che mi sono {g:fermato|fermata}.",
		"Terrà. Inutile dare al mondo il tempo di raggiungermi.",
	},
	["race.human.heal.w08.009"] = {
		"Lezione presa. La cicatrice me lo ricorderà, se dimentico.",
		"Gli umani imparano a forza di lividi. Questa adesso è scritta, sulla pelle.",
	},
	["race.human.heal.w08.010"] = {
		"butta fuori il fiato piano mentre il dolore molla la presa, e le spalle si abbassano finalmente.",
		"lascia che il male si ritiri con un respiro lungo e attento, e un po' di rigidità sparisce dal suo viso.",
	},
	["race.human.heal.w08.011"] = {
		"Gli elfi lascerebbero guarire una cosa così nel giro di un secolo. Io la vorrei a posto per cena.",
		"Un nano lo chiamerebbe un graffio, un elfo una lezione. Io lo chiamo sistemato, e in fretta.",
	},
	["race.human.heal.w08.012"] = {
		"I soldati tornati dal nord dicono che chi guariva più in fretta viveva più a lungo. Gli credo.",
		"I veterani degli ultimi giorni di Lordaeron dicono che o guarisci in piedi o non guarisci. In piedi, allora.",
	},
	["race.human.heal.w08.013"] = {
		"Ogni casetta di Elwynn tiene della tela pulita in una cassapanca per giorni come questo. Io la tengo nello zaino.",
		"Giri stretti, un nodo saldo. Metà delle nonne di Elwynn lo farebbero meglio, e me lo direbbero pure.",
	},
	["race.human.heal.w08.014"] = {
		"Sa di uno scherzo di qualche alchimista di Stormwind. Però funziona.",
		"Roba distillata nel Mage Quarter: puzza di cavolo, funziona a meraviglia.",
	},
	["race.human.heal.w08.015"] = {
		"La brava gente di Stormwind cambia marciapiede per non incrociare chi fabbrica queste pietre. E io eccomi qui, a ringraziarne una.",
		"La Cattedrale arriccia il naso davanti a quel che c'è dentro una pietra così. La mia ferita non sembra farci caso.",
	},
	["race.human.heal.w08.016"] = {
		"Non muoverti un attimo, {target}. La Luce non fa aspettare a lungo, e io nemmeno.",
		"Piano, adesso. Lascia lavorare la Luce: non ha fretta, e nemmeno io.",
	},
	["race.human.heal.w08.017"] = {
		"A Lordaeron sono finiti i guaritori prima che finissero i feriti. Non stavolta.",
		"Il nord ha perso prima i suoi guaritori, e poi tutti gli altri. Non lascerò che cominci qui.",
	},
	["race.human.heal.w08.018"] = {
		"posa il palmo sulla ferita, saldo come un contadino di Elwynn che calma un vitello spaventato.",
		"tiene una mano tranquilla su chi è ferito, come la gente di campagna calma un cavallo impigliato nel filo.",
	},
	["race.human.heal.w08.019"] = {
		"Su, {target}. Il regno non può fare a meno di te, e io non posso portarti in braccio.",
		"In piedi. Oggi nessuno riporta nessuno a Stormwind in spalla.",
	},
	["race.human.heal.w08.020"] = {
		"Chiunque sia, da qualunque posto venga, sta dalla nostra parte. Questa è l'Alleanza, in un piccolo gesto.",
		"Umani, nani, gnomi, elfi: la ferita è la stessa per tutti, e anche la cura.",
	},
	["race.human.heal.w08.021"] = {
		"Per la Luce, {target}, guarisci.",
		"Luce, ripara ciò che qui è stato spezzato.",
		"Che ogni ferita si chiuda, per grazia della Luce.",
	},
	["race.human.heal.w08.022"] = {
		"Mi stai sanguinando sugli stivali, {target}. Non ti muovere e lascia che ci metta fine.",
		"Smettila di gocciolarmi addosso e non muoverti. Ecco. Meglio così, per noi due.",
	},
	["race.human.heal.w08.023"] = {
		"Ognuno ha una vita sola, e breve. Non lascerò che {target} finisca qui quel che ne resta.",
		"Una vita a testa, e pure corta. Questa non finisce mentre ci sono io.",
	},
	["race.human.heal.w08.024"] = {
		"Ecco, {target}. Adesso mi devi una birra, e vengo a riscuoterla.",
		"Ecco fatto. Il prezzo è una birra alla prossima locanda, e io i debiti non li dimentico.",
	},
	["race.human.heal.w08.025"] = {
		"china il capo su chi è ferito, e un bagliore caldo, come le vetrate della Cattedrale, si posa sulla ferita.",
		"mormora poche parole alla vecchia maniera di Northshire, e la ferita sotto le sue mani comincia a chiudersi.",
	},
	["race.human.heal.w08.026"] = {
		"Torna dentro, {target}! A Stormwind non s'insegna a sedersi a metà!",
		"In piedi e addosso! Nessuno molla a metà, non finché ci sono io!",
	},
	["race.human.heal.w08.027"] = {
		"Tieni insieme le parti abbastanza a lungo e il corpo si ricorda come si fa. È la prima cosa che impara ogni novizio di Northshire.",
		"Prima si chiude la ferita peggiore, poi il resto. I guaritori della Cattedrale insegnano così, e di pratica ne hanno fatta.",
	},
	["race.human.rezother.w08.001"] = {
		"In piedi. La vita è troppo breve per passarla lì per terra.",
		"Su, torna. La vita è già abbastanza corta senza sprecarne un pezzo da morti.",
	},
	["race.human.rezother.w08.002"] = {
		"Le campane di Stormwind suonano per i morti. Non per questa persona. Non ancora.",
		"Nessuna campana a morto per questa persona. Non lo permetto.",
		"Una campana avrebbe suonato, chissà dove. Può restare muta: non abbiamo finito.",
	},
	["race.human.rezother.w08.003"] = {
		"si inginocchia e lavora senza fretta, come la gente di Elwynn cura un agnello appena nato che non si muove, finché il respiro non torna.",
		"resta {g:chino|china} su chi è caduto con la pazienza ostinata di un contadino, aspettando il primo respiro come il primo verde di primavera.",
	},
	["race.human.travel.w08.001"] = {
		"La pietra si scalda nella mano e la locanda comincia a tirare. Gli umani hanno sempre saputo la strada per l'osteria più vicina; ora ne abbiamo fatto un incanto.",
		"Ogni umano si porta in tasca un pezzetto di qualche locanda. Il mio mi chiama verso un letto e una scodella di qualcosa di caldo.",
		"La pietra del ritorno in mano. Un oste sta per vedere una faccia nota e allungare la mano verso il registro.",
	},
	["race.human.buff.w38.top.001"] = {
		"A posto. O almeno, più a posto di così nella mia famiglia non si è mai visto nessuno.",
		"La parte assennata è fatta. Adesso il resto del piano, che è ancora da decidere.",
	},
]==])

NS:RegisterContextTexts("race:human", "itIT", "base_life", [==[
	["death.human.01"] = {
		"Avrei voluto rivedere Elwynn... d'estate...",
		"Il mulino sul fiume... chissà se gira ancora...",
	},
	["race.human.levelup.w08.001"] = {
		"Più forte. Gli umani non hanno secoli per diventare quel che sono: devono farlo di corsa.",
		"Un passo più in là. Gli elfi crescono nel corso delle ere; un umano deve crescere fra uno scontro e l'altro.",
	},
	["race.human.levelup.w08.002"] = {
		"Un'altra tacca! Una vita umana è breve: tanto vale riempirla.",
		"Meglio di prima! Niente male per una creatura con settant'anni, più o meno.",
	},
]==])

NS:RegisterContextTexts("race:human", "itIT", "base_exploration", [==[
	["muse.human.01"] = {
		"Ricostruiamo sempre. Muri, case, regni. Prima o poi impareremo a non distruggerli.",
		"Ogni villaggio ha il suo campanile e la sua vecchia che sa tutto di tutti. Mi mancano entrambi.",
	},
	["race.human.muse.001"] = {
		"Re Varian partì per un incontro di pace e sparì lungo la via. Ogni voce su di lui è un po' peggiore della precedente.",
		"Un regno con il trono vuoto e un giovane principe ad aspettare lì accanto. Chissà se Anduin dorme bene.",
		"Il re è vivo, chissà dove, oppure no. In ogni caso Roccavento ha imparato a trattenere il fiato.",
	},
	["race.human.muse.002"] = {
		"Grano nel vento, un carro sulla strada, un cane che abbaia al nulla. È tutta qui una buona vita, ed è più rara dell'oro.",
		"Non avrei mai pensato che mi sarebbe mancato l'odore di un fienile. D'altra parte, non pensavo nemmeno di finirne così lontano.",
		"In Elwynn c'è sempre qualcuno che ara. È un conforto sapere che i solchi continuano ad arrivare, che io ci sia o no.",
	},
	["race.human.muse.003"] = {
		"Lordaeron era il più luminoso dei regni umani. Ora i suoi campi fanno crescere soltanto morti che non riposano.",
		"I vecchi soldati parlano della capitale di Lordaeron come di una città di pietra bianca e di campane. Io non la vedrò mai come la videro loro.",
		"Il nord è caduto sotto la piaga più in fretta di quanto si credesse possibile per un regno. La gente abbassa ancora la voce quando dice «Lordaeron».",
	},
	["race.human.muse.004"] = {
		"Le mura di Roccavento le hanno alzate muratori onesti che non sono mai stati pagati. E ora guardate Westfall. Pagate chi costruisce: ecco tutta la mia politica.",
		"Hanno ricostruito Roccavento in pietra bianca e si sono scordati del conto. I Defias se lo ricordano per loro.",
		"Una città di belle mura e paghe mai versate. Si direbbe che i nobili non abbiano mai sentito parlare di interessi.",
	},
	["race.human.muse.005"] = {
		"La Luce stava in ogni villaggio che ho conosciuto: una cappella, una candela a una finestra, la voce stanca di un vecchio sacerdote. Qualunque cosa io creda ora, questo me lo porto dietro.",
		"Certi giorni non so bene in cosa credo. Poi penso al silenzio dentro l'abbazia di Northshire, e qualcosa in me si raddrizza.",
		"Noi umani accendiamo candele contro tutto: il lutto, il freddo, la paura, il buio. Non è molto. Non è mai stato niente.",
	},
	["race.human.muse.006"] = {
		"guarda l'orizzonte come fanno i contadini, leggendo nel cielo il lavoro di domani.",
		"socchiude gli occhi verso le nuvole per una vecchia abitudine di Elwynn: terrà o non terrà?",
		"si massaggia la nuca e fissa lontano, come chi calcola quanti solchi mancano prima di cena.",
	},
	["race.human.muse.007"] = {
		"Gli elfi hanno i secoli, i nani la loro montagna. Noi umani abbiamo una sessantina di anni buoni, e infatti andiamo di fretta.",
		"Vite corte, progetti grandi. Ecco gli umani.",
		"Abbiamo poco tempo, e allora costruiamo cose che ci sopravvivano. Mura, strade, storie per i bambini.",
	},
	["race.human.muse.008"] = {
		"Bolvar Fordragon tiene insieme il regno con tutte e due le mani e senza corona. Non gli invidio un'ora sola.",
		"Un reggente fa il lavoro di un re senza ricevere i ringraziamenti di un re. Lord Fordragon sembra più stanco ogni anno.",
		"Roccavento è governata da un'autorità presa in prestito e da molta speranza. Finora regge.",
	},
	["race.human.muse.009"] = {
		"Gli anziani ricordano l'Orda che bruciava Roccavento la prima volta. Io conosco solo i racconti, ma bastano a tenermi all'erta.",
		"Due volte sono arrivati gli orchi, due volte abbiamo ricostruito. La gente discute ancora su che cosa dovrebbe insegnarci.",
		"C'è chi chiama i campi di internamento una misericordia, chi un errore. Tutti concordano che non hanno risolto niente.",
	},
	["race.human.muse.010"] = {
		"Cosa darei per una scodella di stufato al Lion's Pride e una lunga serata di pettegolezzi scadenti.",
		"Tutto quello che so della gente l'ho imparato nella sala comune di una locanda di villaggio.",
		"A Goldshire, adesso, qualche oste starà raccontando la solita vecchia barzelletta. Riderei anch'io.",
	},
	["race.human.subzone_enter.001"] = {
		"{subzone}. Qualcuno ci ha vissuto, un tempo, o ci vivrà. Gli umani lasciano un segno ovunque si fermino abbastanza a lungo.",
		"{subzone}. Mi chiedo chi gli abbia dato questo nome, e se lo riconoscerebbe ancora.",
		"{subzone}. A Roccavento c'è una mappa con questo nome sopra, e uno scrivano che il posto non l'ha mai visto.",
	},
	["race.human.landmark.w02.01"] = {
		"{landmark}. Qualcuno ha dato un nome a questo posto e voleva che durasse. Gli umani lo fanno ovunque si fermino: è metà della nostra storia.",
		"{landmark}. Provo a immaginare chi è passato di qui per primo, e chi gli ha dato il nome. Un vizio della mia gente: voler sapere di chi è un posto.",
	},
	["race.human.subzone_enter.w02.01"] = {
		"rallenta mettendo piede in {subzone}, e cerca con lo sguardo un cartello, una fattoria, qualunque cosa dica che qui qualcuno intende restare.",
		"entra in {subzone} e raddrizza le spalle, come fa un viandante prima di bussare alla porta di uno sconosciuto.",
	},
	["race.human.landmark.w08.001"] = {
		"{landmark}. Prima domanda, come sempre: chi se ne prende cura? Un posto con un nome è un posto di cui qualcuno risponde.",
		"{landmark}. Mi sorprendo a controllare lo stato delle cose: steccati, sentieri, muri. Gli umani giudicano un posto da come è tenuto.",
		"{landmark}. Chiunque risponda di questo posto, mi piacerebbe conoscerlo. Chi bada a posti così sa di solito tutto quel che vale la pena sapere sulla strada.",
	},
	["race.human.landmark.w08.002"] = {
		"si ferma a {landmark} e guarda il posto con l'occhio pratico di un umano: chi l'ha costruito, quanto è costato, e chi paga adesso.",
		"squadra {landmark} come un umano squadra il granaio del vicino: con interesse, un po' d'invidia e una stima rapida della spesa.",
		"osserva a lungo {landmark}, come per sommare il lavoro e le monete che ci sono voluti per farlo, e le mani.",
	},
	["race.human.muse.w08.001"] = {
		"Lady Katrana Prestor ha l'orecchio di tutti i nobili di corte, e nessuno sa dire con precisione dove siano le terre della sua famiglia. A Stormwind questo vale come un piccolo mistero e una grande carriera.",
		"A corte dicono che Lady Prestor sia saggia oltre la sua età. Di una persona su cui tutta la corte è d'accordo, io non mi fido mai del tutto.",
		"Il reggente governa, Lady Prestor consiglia, i nobili annuiscono. Un contadino vorrebbe sapere chi tiene davvero l'aratro.",
	},
	["race.human.muse.w08.002"] = {
		"Stromgarde resiste ancora negli Arathi Highlands, con ogre e briganti accampati nelle sue stesse strade. Gli umani non sanno quando rinunciare a una città, e meno male.",
		"Mezza Stromgarde è macerie, l'altra metà la tengono soldati che si rifiutano di chiamarla perduta. È un'aritmetica molto umana.",
		"I soldati di Stromgarde pattugliano ancora mura che hanno più buchi che pietre. Chiamala follia, se vuoi; io lo chiamo mantenere una promessa ai morti.",
	},
	["race.human.muse.w08.003"] = {
		"Lady Proudmoore ha portato la sua gente oltre l'intero mare e ha costruito Theramore in una palude. Gli umani piantano una bandiera ovunque possa attraccare una barca.",
		"Theramore: una città umana dall'altra parte dell'oceano, in un acquitrino, a due passi dall'Orda. Eppure funziona. Jaina Proudmoore dev'essere molto testarda, o molto saggia.",
		"Quando il nord è caduto, c'è chi è fuggito a sud e chi a est. Jaina Proudmoore è andata a ovest, oltre un oceano, e si è portata dietro gente bastante per una città.",
	},
	["race.human.muse.w08.004"] = {
		"Gilneas ha alzato il suo grande muro e ci ha chiuso il portone in faccia. Qualunque cosa succeda là dietro, hanno deciso da tempo che non sono affari nostri.",
		"Oltre Silverpine c'è un intero regno umano chiuso dietro un muro, e da anni non ne esce una parola. Non so decidere se sia saggezza o paura.",
		"Gilneas non voleva saperne delle nostre guerre né dei nostri profughi, e ha costruito un muro. Gli umani sanno essere generosi con gli stranieri o chiudersi a riccio; Gilneas ha scelto la seconda.",
	},
	["race.human.muse.w08.005"] = {
		"Un tempo Westfall sfamava Stormwind: grano fino all'orizzonte, granai pieni per l'autunno. Ora i campi sono dei briganti, e i golem della mietitura lavorano per loro.",
		"Un campo lasciato senza aratro per una stagione è un peccato. Westfall è abbandonata da anni, e dalla strada si vedono le erbacce che vincono.",
		"I mulini di Westfall girano ancora, e nessuno macina niente. Nessun contadino riesce a guardarli senza fare una smorfia.",
	},
	["race.human.muse.w08.006"] = {
		"A Westfall i contadini hanno formato una milizia loro, quando la corona non è arrivata. Forconi e vecchie spade contro i Defias. Starei al loro fianco prima che con metà dei nobili.",
		"La People's Militia è la risposta di un contadino a un regno che ha smesso di ascoltare: se nessuno sorveglia i campi, li sorvegliamo noi.",
		"La Milizia si raduna a Sentinel Hill con le armi che è riuscita a racimolare. L'esercito più onesto del regno.",
	},
	["race.human.muse.w08.007"] = {
		"A Redridge pescano nel lago con un occhio all'acqua e uno alle colline. Ogni tanto dalle montagne scendono gli orchi, e Lakeshire ripara i tetti e aspetta.",
		"Lakeshire è un bel paese, con un lago, un ponte e un mucchio di guai nelle colline alle spalle. Quasi tutti i paesi umani sono così, se li guardi da vicino.",
		"Redridge ha la pietra rossa, un lago limpido e gli gnoll sulle colline. Un umano ci si stabilirebbe comunque: lo facciamo sempre.",
	},
	["race.human.muse.w08.008"] = {
		"Dicono che un tempo Duskwood si chiamasse Brightwood. Poi qualcosa l'ha oscurata, e ora Darkshire tiene una ronda di contadini con lanterne e vecchie spade.",
		"A Darkshire chiudono le porte presto e tengono le lanterne accese, e nessuno la chiama superstizione. Non ad alta voce.",
		"Una foresta umana diventata buia: ecco Duskwood. Di posti così non ne abbiamo molti, e di quelli che abbiamo non parliamo.",
	},
	["race.human.muse.w08.009"] = {
		"I canali di Stormwind portano di tutto: chiatte, lenze, pettegolezzi e qualunque cosa qualcuno abbia lasciato cadere da un ponte la settimana scorsa.",
		"Lungo i muri dei canali di Stormwind i bambini pescano con spilli piegati e una pazienza enorme. È la scena più piena di speranza della città.",
		"Una città di canali è una città di ponti, e su ogni ponte di Stormwind c'è qualcuno appoggiato al parapetto che guarda l'acqua e rimanda il lavoro.",
	},
	["race.human.muse.w08.010"] = {
		"Al Trade District un sorriso non costa niente e tutto il resto costa il doppio. Adoro quel posto.",
		"Mercanteggiare è un'arte umana. I nani trattano come se scavassero, gli gnomi come se facessero i conti. Noi trattiamo come a teatro, e ognuno ha la sua parte.",
		"Un mercante di Stormwind capisce quanto pagherai prima che tu abbia finito di salutare. Lo ammiro, da lontano, con la borsa chiusa.",
	},
	["race.human.muse.w08.011"] = {
		"Le campane della cattedrale di Stormwind battono le ore per mezza città. Lontano da lì il tempo lo misuro con la fame.",
		"Ogni paese umano scandisce la giornata con una campana. Lontano da una campana ci pensa il mio stomaco, ed è meno puntuale.",
	},
	["race.human.muse.w08.012"] = {
		"In Elwynn piantano peri che non daranno frutti prima di dieci anni. Un popolo che vive poco e semina per degli sconosciuti: credo sia la cosa migliore che abbiamo.",
		"Gli umani piantano alberi alla cui ombra non si siederanno mai. Gli elfi la chiamerebbero follia. Gli elfi hanno il tempo di aspettare i propri.",
		"Ogni frutteto di Elwynn è una lettera a gente non ancora nata. Gli umani ne scrivono parecchie.",
	},
	["race.human.muse.w08.013"] = {
		"Ogni bottegaio di Stormwind ti dà il resto con un «la Luce sia con te», che abbia messo piede o no nella cattedrale quest'anno. Più che una preghiera è un'abitudine, e le abitudini tengono insieme un popolo.",
		"«Che la Luce ti protegga.» Lo dicono i fornai, le guardie, i borseggiatori. Per gli umani la Luce è una parola per salutarsi, oltre che per le cose sante.",
		"Anche chi non prega mai, nel congedarsi, dice «la Luce ti protegga». Non costa niente, ed è più caldo di un semplice addio.",
	},
	["race.human.muse.w08.014"] = {
		"Non tutti gli umani si inginocchiano quando suonano le campane. Tanti di noi tengono la testa bassa, pagano quel che devono e si fidano delle proprie mani.",
		"I sacerdoti promettono che la Luce provvederà. Per quel che vedo, la Luce provvede meglio a chi si porta dietro anche una borsa.",
		"Certi umani trovano la Luce nella cattedrale, altri in una bottiglia, altri da nessuna parte. Stormwind fa posto a tutti e tre, più o meno.",
	},
	["race.human.muse.w08.015"] = {
		"Gli elfi della notte sono entrati nell'Alleanza da poco, e ci guardano come noi guardiamo una candela: graziosa, breve, un po' preoccupante da lasciare incustodita.",
		"Gli elfi della notte ricordano cose accadute prima che esistesse una sola città umana. È difficile vincere una discussione con chi c'era.",
		"Per un elfo della notte, l'amicizia di un umano dev'essere come un'estate: bellissima, e finita prima di aver disfatto i bagagli.",
	},
	["race.human.muse.w08.016"] = {
		"Gli gnomi hanno costruito un carro che corre sotto il mare da Stormwind a Ironforge. Ci salgo e penso intensamente a tutto tranne che all'acqua sopra la testa.",
		"Il Deeprun Tram è una meraviglia, lo dicono tutti. Le meraviglie se le gode meglio chi non sa quanto vanno a fondo.",
		"Sopra la galleria del tram nuotano i pesci. Preferisco non sapere di preciso a che altezza.",
	},
	["race.human.muse.w08.017"] = {
		"Ironforge è calda, rumorosa e sa di carbone. Ogni umano che ci va torna a casa con la tosse e qualche amico nano, e passa solo la tosse.",
		"Un nano brinda alla tua salute, poi alla sua, poi a quella del barile. Gli umani non sono fatti per una fedeltà del genere.",
		"Umani e nani hanno sanguinato fianco a fianco in più di una guerra. Per questo un nano versa ancora da bere a uno sconosciuto umano.",
	},
	["race.human.muse.w08.018"] = {
		"I veterani alzano ancora il boccale ad Anduin Lothar, il Leone di Azeroth. Quando la città bruciò guidò verso nord quel che restava di Stormwind, e non riuscì mai a riportarlo a casa.",
		"I vecchi soldati pronunciano il nome di Lothar come i sacerdoti una benedizione. Un uomo che ha salvato un regno lasciandolo.",
	},
	["race.human.muse.w08.019"] = {
		"Al nord la pestilenza arrivò col grano. È questo che un popolo di contadini non riesce a superare: il pane stesso gli si è rivoltato contro.",
		"Dicono che il grano di Stratholme portasse la pestilenza, sacco dopo sacco, in ogni cucina. Da quando l'ho sentito, guardo una pagnotta in un altro modo.",
		"Per un umano il pane è sacro nel senso più semplice: non lo sprechi, lo dividi. A Lordaeron la pestilenza ne fece un'arma, e quella ferita non si è chiusa.",
	},
	["race.human.muse.w08.020"] = {
		"Anche la Scarlet Crusade è fatta di umani: un lutto con una bandiera e nessuno rimasto a fermarlo. È questo che mi fa paura di loro.",
		"Hearthglen, Tyr's Hand, il monastero: tutto in mano a gente che ha perso ogni cosa con la pestilenza e ha deciso di bruciare il resto. Un poco li capisco, ed è la parte peggiore.",
		"Ogni umano che ha perso qualcuno per la pestilenza ha sentito per un attimo la tentazione scarlatta: bruciare tutto, non fidarsi di nessuno. Quasi tutti l'abbiamo rimessa giù.",
	},
	["race.human.muse.w08.021"] = {
		"Gran parte dei Reietti un tempo era gente di Lordaeron: fornai, guardie, contadini. Non so decidere se compatirli o temerli, così faccio un po' tutte e due le cose.",
		"A Undercity cammina qualcuno che un tempo teneva bottega a Lordaeron, e magari vendeva il pane a gente i cui nipoti oggi vivono a Stormwind.",
	},
	["race.human.muse.w08.022"] = {
		"Dammi pane, una fetta di formaggio e un boccale di qualcosa che costi poco, e ti seguo in qualunque segreta vuoi. Gli umani sono facili da rifornire.",
		"Gli elfi mangiano foglie, i nani gallette dure come la roccia, e gli umani quello che c'è nella pentola, e ne chiedono un altro piatto. Siamo semplici, e ci è andata bene così.",
		"Un umano può marciare tutto il giorno con un tozzo di pane e la promessa di una cena calda. Soprattutto con la promessa.",
	},
	["race.human.muse.w08.023"] = {
		"Lo stufato di Westfall: quello che ha dato il campo, quello che entra nella pentola, e un lungo bollore lento. Ogni cucina umana ha la sua versione, e ogni cuoco giura che la sua è quella giusta.",
		"Chiedi a dieci cuochi umani come si fa uno stufato come si deve, e avrai undici risposte e una scazzottata.",
	},
	["race.human.muse.w08.024"] = {
		"Stormwind ha costruito una prigione e i prigionieri se la sono presa. Scommetto che un impiegato sta ancora compilando il rapporto.",
		"Lo Stockade è così pieno di prigionieri in rivolta che le guardie chiedono agli avventurieri di passaggio di entrare a fare ordine. È Stormwind: perfino la galera è a corto di personale.",
		"Lo Stockade: la prova di Stormwind che i guai si possono chiudere a chiave, ma non in silenzio.",
	},
	["race.human.muse.w08.025"] = {
		"All'orfanotrofio di Stormwind i bambini non mancano mai. Due guerre e una pestilenza fanno questo a un regno, e la direttrice sembra non dormire mai.",
		"Ogni guerra lascia il suo conto, e a Stormwind buona parte lo pagano i bambini dell'orfanotrofio. Una moneta lasciata lì non basta. Ma non è nemmeno niente.",
	},
	["race.human.muse.w08.026"] = {
		"Gli umani non sono il popolo più forte dell'Alleanza, né il più antico, né il più ingegnoso. Siamo quelli che si presentano comunque.",
		"Chiedi in che cosa sono bravi gli umani e avrai un'alzata di spalle. Poi guardati intorno: metà delle strade che hai fatto per arrivare qui le abbiamo costruite noi.",
	},
	["race.human.muse.w08.027"] = {
		"Gli storici di Stormwind dicono che tutti i regni umani nacquero da uno solo: Arathor, fondato da Thoradin per tenere lontani i troll. Da allora non abbiamo fatto che spartirci l'eredità.",
		"Un tempo c'era un unico impero umano, Arathor, e sette regni ne sono cresciuti come rami da un solo tronco. Alcuni rami ormai sono secchi. Il tronco giace chissà dove sotto l'erba degli Arathi.",
	},
	["race.human.muse.w08.028"] = {
		"Gli alti elfi insegnarono la magia a cento umani, quando i troll minacciavano entrambi. Ogni mago di Stormwind discende, in un certo senso, da quell'unico patto.",
		"I nostri primi incantatori impararono da mani elfiche, in una guerra contro i troll. Gli umani ci presero la mano in fretta, dicono i racconti. Troppo in fretta, secondo alcuni elfi ancora oggi.",
	},
	["race.human.muse.w08.029"] = {
		"Dalaran ha aperto la sua cupola viola tra le colline di Alterac, e là sotto una città c'era davvero, riparata a metà. Quelli che conosco non dicono niente, e ci girano ancora intorno.",
		"Per anni Dalaran è sembrata una bolla di sapone grande come una città. Adesso è aperta. Se la cupola tenesse il pericolo fuori o dentro, nessuno di cui mi fidi sa dirlo.",
	},
	["race.human.muse.w08.030"] = {
		"A Kul Tiras pensano che chi non sa nuotare sia mezzo morto. Forse hanno ragione: il mondo è grande, e quasi tutto bagnato.",
		"I marinai di Menethil Harbor bevono come se il mare volesse rubar loro anche la sete.",
		"I marinai di Kul Tiras camminano sui moli di Menethil come se la terra ondeggiasse, e si lamentano che non lo fa.",
	},
	["race.human.muse.w08.031"] = {
		"Southshore e Tarren Mill stanno a poche colline di distanza: un villaggio umano vivo, e uno umano morto che porta i colori dei Reietti. La strada tra i due ha visto più sangue di quanto una strada dovrebbe.",
		"A Hillsbrad i vivi e i morti si contendono le stesse fattorie. Alle mele non importa chi le raccoglie.",
	},
	["race.human.muse.w08.032"] = {
		"Ogni bambino di Elwynn cresce sentendo parlare dei coboldi nelle miniere. Rubano candele. Nessuno sa perché, e nessuno ha il coraggio di chiederglielo.",
		"Coboldi: piccoli, puzzolenti e serissimi quando si parla di candele. La seccatura più vecchia di Elwynn, e ancora un mistero.",
	},
	["race.human.muse.w08.033"] = {
		"Gli umani ingrigiscono in fretta. Qualche anno duro sulla strada e lo specchio comincia a dire la verità. Ho deciso di non discuterci.",
		"Quando un elfo ha imparato il nome di una persona, quella persona ha già i capelli grigi. Siamo un popolo di corsa, e si vede prima di tutto in faccia.",
		"Gli elfi della notte non fanno rughe, e ai nani cresce solo la barba. Agli umani vengono i segni sul viso, uno per ogni brutto inverno.",
	},
	["race.human.muse.w08.034"] = {
		"Gli umani seppelliscono i morti vicino, dietro la cappella, sotto una pietra col nome. Vogliamo poterli andare a trovare. A Duskwood, a Raven Hill, sono i morti ad aver cominciato a far visita.",
		"Mettiamo i nostri morti in fila accanto alla cappella, perché i vivi possano trovarli. È un'usanza gentile. Duskwood l'ha resa molto meno gentile.",
	},
	["race.human.muse.w08.035"] = {
		"La Luce chiede pochissimo: gentilezza, coraggio, una mano dove serve. Gli umani continuano a non arrivarci e continuano a riprovarci. Per me è fede che basta.",
		"Non so se la Luce ascolti. So cosa fa la gente quando crede che lo faccia: apre le porte, divide il pane, fa la guardia per degli sconosciuti.",
	},
	["race.human.muse.w08.036"] = {
		"conta due volte le monete nella borsa, con la cura di un popolo che il proprio pane l'ha sempre pagato.",
		"soppesa la borsa in una mano e aggrotta la fronte, facendo una piccola somma umana di pasti, riparazioni e quel che avanza.",
		"conta qualcosa sulle dita, muovendo le labbra: debiti, distanze, giorni. Gli umani contano sempre.",
	},
	["race.human.muse.w08.037"] = {
		"canticchia sottovoce qualche battuta di una canzone da taverna, poi si interrompe, un po' {g:imbarazzato|imbarazzata}, e si guarda intorno per vedere chi ha sentito.",
		"fischietta l'attacco di una canzone che sembrano conoscere in tutte le sale comuni di villaggio, e perde il motivo a metà.",
	},
	["race.human.muse.w08.038"] = {
		"si spazzola la polvere dalle maniche e si raddrizza il colletto, come se da un momento all'altro potesse spuntare qualcuno di importante.",
		"si sistema i vestiti, per quell'abitudine tutta umana di essere presentabili per nessuno in particolare.",
	},
	["race.human.muse.w08.039"] = {
		"raddrizza le spalle e riparte col passo svelto di chi appartiene a un popolo che non ha mai abbastanza tempo.",
		"allunga il passo senza volerlo, come se la fretta di un popolo dalla vita breve {g:gli|le} scendesse nelle gambe.",
	},
	["race.human.muse.w08.040"] = {
		"si appoggia all'indietro e guarda il mondo passare, come un vecchio del villaggio sulla panca fuori dall'osteria, senza niente di urgente da fare.",
		"lascia scorrere per un momento il rumore del mondo, con la pazienza di chi siede sulla soglia di casa in paese dopo il raccolto.",
	},
	["race.human.muse.w08.041"] = {
		"si ferma a stringere una cinghia e a controllare due volte ogni fibbia, con lo scrupolo di un popolo che ha imparato a sue spese che le piccole cose cedono per prime.",
		"ripassa fibbie e lacci uno per uno, un'abitudine da soldato che metà degli umani sembra condividere.",
	},
	["race.human.muse.w08.042"] = {
		"guarda indietro da dove è {g:venuto|venuta}, poi avanti, e fa il piccolo sospiro di chi ha troppe commissioni e una vita sola, e breve.",
		"si stropiccia gli occhi e borbotta l'elenco delle cose ancora da fare, la più antica preghiera umana che esista.",
	},
	["race.human.muse.w08.043"] = {
		"Un umano si fida di un cavallo prima che di un grifone, e di un grifone prima che di una macchina gnomesca. Chiamatela saggezza da stalla.",
		"Dai a un umano un cavallo e una strada, e per la primavera sarà nel regno accanto. Dagli un mechanostrider e rivorrà il cavallo.",
	},
	["race.human.muse.w08.044"] = {
		"Gli umani scrivono tutto: debiti, trattati, ricette, rancori. Non viviamo abbastanza per ricordare, e allora lasciamo che sia l'inchiostro a farlo.",
		"Stormwind va avanti a carta. Nella fortezza c'è un registro per ogni sacco di grano da quando la città è stata ricostruita.",
	},
	["race.human.muse.w08.045"] = {
		"Un villaggio umano fa festa per qualsiasi cosa: un raccolto, un matrimonio, un vitello nato pezzato. Sappiamo quanto in fretta passano i giorni buoni.",
		"Gli umani non aspettano un motivo per festeggiare. Un granaio pieno, un tetto riparato, il bambino del vicino che muove i primi passi: e fuori le panche e il vino da poco.",
		"Sappiamo quanti pochi giorni buoni contiene una vita, e non ne lasciamo passare uno senza ballare.",
	},
	["race.human.muse.w08.046"] = {
		"In un paese umano le notizie corrono più di qualsiasi corriere, e arrivano migliorate.",
		"Racconta un segreto a un umano, e prima di cena tutta la strada ne avrà una versione migliore.",
		"In un villaggio umano ogni forestiero arriva due volte: una a piedi, e una, prima, nei pettegolezzi.",
	},
	["race.human.muse.w08.047"] = {
		"L'Alleanza è nata come un'idea umana: Terenas che chiama a raccolta i regni contro l'Orda. Ora Lordaeron non c'è più, e l'idea è ancora in piedi.",
		"I re la convocarono, nani ed elfi risposero, e l'Alleanza tenne. Ogni volta che si sfilaccia, qualcuno ricorda quanto è costato cucirla.",
	},
	["race.human.muse.w08.048"] = {
		"Abbiamo perso un regno per mano dei morti e smarrito un re, e a primavera c'è sempre chi mette i semi nella terra. Chiamatela testardaggine; io la chiamo umanità.",
		"La speranza, più che una virtù, è un'abitudine da contadini. Semini, aspetti, risemini dopo la grandinata.",
		"Gli umani hanno avuto ogni motivo per smettere di credere nel domani. Continuiamo comunque ad apparecchiargli la tavola.",
	},
	["race.human.muse.w08.049"] = {
		"Chiedi la strada a una guardia di Stormwind e avrai un saluto militare, un sorriso e le indicazioni per un posto lì vicino.",
		"La guardia cittadina di Stormwind morirebbe per te senza pensarci due volte. Dare indicazioni chiare è un altro discorso.",
		"Le guardie di Stormwind sono cortesi, ben armate e sempre un po' stanche. Come il regno, a pensarci.",
	},
	["race.human.muse.w08.050"] = {
		"Un elfo può permettersi di aspettare un secolo il momento giusto. Io preferisco una mossa sbagliata oggi a una perfetta quando sarò sotto terra.",
		"La pazienza va benissimo per chi vive mille anni. Noi altri dobbiamo avere coraggio con una scadenza.",
		"Una vita umana è troppo breve per i rancori lunghi e i musi lunghi. Quasi sempre.",
	},
	["race.human.muse.w08.051"] = {
		"A Stormwind il figlio di un nobile e la figlia di un muratore possono finire nello stesso reggimento. Al reggimento non importa; alla nobiltà sì.",
		"I titoli contano moltissimo nella fortezza e niente del tutto in un fosso con uno gnoll in arrivo. La trovo una cosa confortante.",
	},
	["race.human.muse.w08.052"] = {
		"Ogni strada umana sembra passare per una Goldshire: una locanda, una forgia, un pozzo, e gente che discute del prezzo di tutto.",
		"Un incrocio, per gli umani, non resta mai vuoto: ci piantiamo una locanda e una forgia accanto. Dacci un secolo, e ogni incrocio di Azeroth avrà la sua Goldshire.",
	},
	["race.human.muse.w08.053"] = {
		"Fu uno dei nostri, Medivh, ad aprire la via agli orchi. Ogni umano con un po' di potere dovrebbe ricordarselo.",
		"Il Guardiano di Tirisfal era uno di noi, e fu lui a far entrare l'Orda in questo mondo. Gli umani allungano la mano verso il potere più in fretta di ogni altro popolo, e a volte afferrano il lato sbagliato.",
	},
	["race.human.muse.w08.054"] = {
		"I bambini umani giocano ai soldati e ai cavalieri prima di saper scrivere l'una o l'altra parola.",
		"In ogni villaggio umano c'è un bambino con una spada di legno che difende una catasta da orchi immaginari.",
		"Scommetto che in questo momento, in qualche fattoria, un bambino sta nominando cavaliere una capra col manico di una scopa. Gli umani cominciano presto con le ambizioni.",
	},
	["race.human.muse.w08.055"] = {
		"Orchi nei campi, orchi negli eserciti, e ora orchi con una nazione tutta loro oltre il mare. Agli umani è toccato cambiare opinione su di loro ogni dieci anni.",
		"L'Orda di Thrall ha una terra sua oltre il mare, ormai. Stormwind non ha ancora deciso se sia una pace o una pausa, e io nemmeno.",
	},
	["race.human.muse.w08.056"] = {
		"Gli gnomi hanno perso Gnomeregan e si sono trasferiti dai nani senza una parola di lamento. Gli umani avrebbero scritto cento lettere al re.",
		"Gli gnomi hanno perso un'intera città e continuano ad armeggiare allegri a Ironforge. Gli umani, al posto loro, starebbero ancora facendo un'inchiesta.",
	},
	["race.human.muse.w08.057"] = {
		"Le querce e le betulle di Elwynn sono alberi gentili: abbastanza alti da fare ombra alla strada, non così fitti da fartela perdere.",
		"Quasi tutte le foreste di questo mondo vogliono qualcosa da te. Elwynn vuole solo che resti sul sentiero e saluti i boscaioli.",
		"Elwynn ha lupi, coboldi e qualche bandito, ed è comunque la foresta più gentile che io conosca. La dice lunga sul resto del mondo.",
	},
	["race.human.muse.w08.058"] = {
		"Gli umani, uno per uno, non sono mai stati i più forti. Spalla a spalla, uno scudo per ogni braccio, abbiamo fermato di peggio di qualsiasi cosa questa strada possa mandarci.",
		"Da solo, un umano è una piccola cosa con una vita breve. In fila con gli altri, a tenere la posizione, un umano è un muro.",
	},
	["race.human.muse.w08.059"] = {
		"Una taverna umana è un parlamento con la birra: ogni tavolo ha un piano per il regno, e non ce ne sono due d'accordo.",
		"Metti tre umani a un tavolo d'osteria e al secondo giro avrai quattro partiti politici.",
	},
	["race.human.muse.w08.060"] = {
		"Stormwind è casa: pietra bianca, tetti blu, l'odore del pane e dell'acqua dei canali. Ovunque io sia, è questo che significa la parola.",
		"Quando dico casa intendo tetti blu sopra muri bianchi e una folla che non tace mai del tutto. Stormwind, con tutti i suoi difetti.",
		"Stormwind: la porta, il ponte con i suoi grandi guardiani di pietra, e poi il rumore di una folla che non finisce mai. Casa, insomma.",
	},
	["race.human.muse.w08.061"] = {
		"In tutto il nord ci sono rovine umane: una cappella, una fattoria, un muro intorno al nulla. Abbiamo costruito molto per gente che non esiste più.",
		"Metà delle rovine degli Eastern Kingdoms erano umane, un tempo. Costruiamo in fretta, e il mondo ci smonta altrettanto in fretta.",
		"Gli umani costruiscono di fretta e il mondo li smonta con comodo. In mezzo, c'è sempre un muratore che ha da lavorare.",
	},
	["race.human.muse.w08.062"] = {
		"Gli umani vivono di stagioni: seminare, riparare, mietere, aspettare. Anche lontano da ogni campo, una parte di me sa che mese è da quello che starebbero facendo i contadini.",
		"In viaggio conto ancora l'anno coi lavori dei campi: adesso seminano, adesso aggiustano gli steccati, adesso pregano che il raccolto regga.",
	},
	["race.human.muse.w08.063"] = {
		"Ogni umano si crede a un'impresa di distanza da un titolo. È quello che fa alzare dal letto metà di noi.",
		"A Stormwind il figlio di un contadino può diventare cavaliere, con coraggio, fortuna e una gran pazienza per le scartoffie.",
	},
	["race.human.muse.w08.064"] = {
		"Tra le rovine della capitale di Lordaeron c'è la sala del trono dove re Terenas morì per mano di suo figlio. Gli umani non raccontano questa storia ai bambini.",
		"Un principe tornò a casa vittorioso, la città gli gettò fiori, e lui uccise il padre nella sala del trono. Ogni umano sa come finì Lordaeron, e a nessuno piace pronunciare il nome di quel principe.",
	},
	["race.human.muse.w08.065"] = {
		"Uther morì difendendo ciò che restava di Lordaeron dal suo stesso principe. Ogni umano conosce la storia, e nessuno la racconta mai allo stesso modo.",
		"La Silver Hand nacque a Lordaeron, l'orgoglio dei regni umani. I suoi cavalieri ora sono dispersi, e si portano dietro l'ordine come una brace in un vaso.",
	},
	["race.human.muse.w08.066"] = {
		"Ogni pescatore tra Westfall ed Elwynn ha una storia di murloc, e tutte finiscono con una rete persa.",
		"I murloc: le uniche creature di Azeroth capaci di far imprecare un pescatore umano in tre dialetti.",
		"Il verso di un murloc arriva lontano sull'acqua. Chiedi a chiunque di Westfall: te lo rifà, male.",
	},
	["race.human.muse.w08.067"] = {
		"Gli umani non stanno bene da soli. Anche in viaggio mi sorprendo a parlare col cielo, col sentiero, con l'albero più vicino.",
		"Siamo un popolo che si affolla: ci piace vedere il fumo di un vicino all'orizzonte. Troppo tempo senza, e comincio a raccontarmi la giornata a mezza voce.",
	},
	["race.human.muse.w08.068"] = {
		"Menethil Harbor è dove vanno gli umani quando vogliono lasciare il continente: un molo, una taverna e una rocca con i piedi nella palude.",
		"Ogni nave per l'ovest parte da Menethil, un porticciolo umido dove le assi sanno di catrame e ogni marinaio ha un'opinione sulla marea.",
	},
	["race.human.muse.w08.069"] = {
		"Stormwind tiene una cantina piena di spie, lo SI:7, e fa finta di niente. Ogni regno ha i suoi pugnali; il nostro ha solo maniere migliori.",
		"Per ogni paladino nelle parate di Stormwind c'è qualcuno con un cappotto scuro, a Old Town, che tiene la parata al sicuro. Agli umani piacciono gli eroi luminosi e i protettori silenziosi.",
	},
	["race.human.muse.w08.070"] = {
		"Sotto lo Slaughtered Lamb, nel Mage Quarter, c'è chi studia cose di cui la cattedrale preferirebbe non sentir parlare. Stormwind tiene aperte tutte e due le porte, e le sorveglia con attenzione.",
		"Una cattedrale da una parte della città e una cantina piena di cerchi d'evocazione dall'altra. Gli umani hanno sempre voluto ogni tipo di potere a portata di passeggiata.",
	},
	["race.human.muse.w08.071"] = {
		"Rame per il pane, argento per un letto, oro per una spada che valga qualcosa. Un umano impara tutta l'economia prima di imparare a leggere.",
		"Ogni umano ha in testa un listino approssimativo: pane, stivali, una stanza, un guaritore. Cambia in ogni città, ed è sempre un po' troppo alto.",
	},
	["race.human.muse.w08.072"] = {
		"Prima gli orchi, poi di nuovo gli orchi, poi la pestilenza e i morti. Tre guerre in una sola vita hanno insegnato agli umani a tenere le mura rattoppate e una sacca accanto alla porta.",
		"Chiedi a qualsiasi paese umano dove scapperebbero i bambini se le campane suonassero l'allarme. Lo sanno. Tre guerre ce l'hanno insegnato.",
	},
	["race.human.muse.w08.073"] = {
		"Una strada è una promessa tra due paesi. Gli umani fanno moltissime promesse.",
		"Dovunque si stabiliscano gli umani, entro un anno arriva una strada: prima un sentiero, poi una carrareccia, poi qualcuno che chiede il pedaggio.",
		"Gli umani misurano le distanze in locande più che in miglia: quante notti ci sono tra qui e là, e quanto è buono lo stufato a ogni tappa.",
	},
	["race.human.muse.w08.074"] = {
		"Gli umani sognano in piccolo: un tetto, un campo, un nome che duri una generazione o due dopo di loro. Non è chiedere molto. Il mondo continua a rifiutarlo lo stesso.",
		"Un tetto che non perde, un campo che rende, figli che sopravvivano alle guerre. È tutto qui il sogno umano, e continuiamo a doverlo difendere con le unghie.",
	},
	["race.human.muse.w08.075"] = {
		"Se la Luce voleva gli umani pazienti, avrebbe dovuto darci vite più lunghe.",
		"Vite brevi vogliono dire collere rapide e perdoni rapidi. Accetto il patto.",
	},
	["race.human.muse.w08.076"] = {
		"L'Argent Dawn tiene la Light's Hope Chapel nel mezzo delle Plaguelands. Umani, per lo più, che si rifiutano di lasciare il nord ai morti.",
		"Nelle Plaguelands l'Argent Dawn tiene accesa una cappella tra le rovine. È il meglio di noi: una luce lasciata accesa nel posto peggiore.",
	},
	["race.human.muse.w08.077"] = {
		"Stormwind tassa tutto ciò che riesce a contare. Mi stupisce solo che nessuno abbia ancora trovato il modo di tassare le avventure.",
		"Gli umani brontolano per le tasse come i nani per il freddo: di continuo, e con un certo affetto.",
	},
	["race.human.subzone_enter.w08.001"] = {
		"{subzone}. Prima di tutto giudico il terreno, la pendenza e dove scorre l'acqua. Un umano non può fare a meno di chiedersi cosa ci crescerebbe.",
		"{subzone}. Il contadino che ogni umano si porta dentro se lo sta già chiedendo: qui attecchirebbe il grano, o solo patate e pazienza?",
		"Osservo {subzone} come la mia gente osserva qualunque terra: cosa ci crescerebbe, e chi bisognerebbe pagare per averla?",
	},
	["race.human.subzone_enter.w08.002"] = {
		"{subzone}. Di chi sarà? C'è sempre qualcuno che possiede la terra, anche quando non ci vive nessuno.",
		"{subzone}. Chi la tiene, e a chi paga le tasse? Una domanda da umani, ma qualcuno le paga sempre.",
		"{subzone}. Scommetto che in qualche cassetto c'è un atto di proprietà per questo terreno.",
	},
	["race.human.subzone_enter.w08.003"] = {
		"{subzone}. Prima cosa: dov'è il tetto più vicino, e farebbero entrare uno sconosciuto?",
		"{subzone}. L'occhio mi va a qualsiasi cosa possa tenermi il cielo lontano dalla testa per un po'. Gli umani sono gente da riparo.",
		"{subzone}. Prima il riparo, poi le opinioni. È l'ordine umano delle cose.",
	},
	["race.human.subzone_enter.w08.004"] = {
		"{subzone}. Carino. Chissà quanto costa una stanza, e se una stanza c'è.",
		"{subzone}. Mi pare già di sentire qualcuno del posto spiegarmi che il pane qui costa di più per via della strada.",
		"{subzone}. Bello. Un umano vuole sempre sapere quanto costa il bello.",
	},
	["race.human.subzone_enter.w08.005"] = {
		"{subzone}. Cerco la strada per uscire prima ancora di aver finito di entrare. Agli umani piace sapere da che parte è casa.",
		"{subzone}. Dove portano le tracce? Segui i solchi delle ruote e trovi la gente: è la mappa umana più antica che ci sia.",
		"{subzone}. Una strada consumata dai carri vuol dire commercio; un sentiero consumato dai piedi vuol dire che qualcuno abita vicino. Li leggo tutti e due.",
	},
	["race.human.subzone_enter.w08.006"] = {
		"abbraccia {subzone} con lo sguardo rapido e pratico di chi stima una fattoria in un giorno di mercato.",
		"rallenta a {subzone} e tende l'orecchio, quasi aspettandosi una campana, un cane, una voce: i suoni che gli umani chiamano compagnia.",
		"socchiude gli occhi su {subzone}, come per calcolare quante famiglie potrebbe sfamare.",
	},
	["race.human.subzone_enter.w08.007"] = {
		"{subzone}. Ci si potrebbero crescere dei figli? Lo chiedo a ogni posto. Quasi tutti rispondono «non ancora».",
		"{subzone}. Misuro ogni posto con una domanda umana: ci potrebbe vivere una famiglia senza una spada accanto alla porta?",
		"{subzone}. Abbastanza sicuro per una fattoria? Per un mercato? Gli umani danno a ogni posto un voto su questa scala.",
	},
	["race.human.subzone_enter.w08.008"] = {
		"{subzone}. Se qui ci sono mai stati umani, ci sarà una cappella o un pozzo a dimostrarlo. Se no, scoprirò presto chi c'è stato.",
		"{subzone}. Cerco un segno umano: una pietra squadrata, un palo di steccato, un'edicola della Luce. A volte c'è. Spesso no, e anche questo mi dice qualcosa.",
		"{subzone}. Cerco i nostri segni come un viandante cerca una faccia nota tra la folla.",
	},
	["race.human.subzone_enter.w08.009"] = {
		"{subzone}! Qualcuno dovrebbe metterci una locanda. Prima o poi qualcuno lo fa sempre.",
		"{subzone}. Lasciatelo dieci anni agli umani, e qui ci sarà un mercato ogni primo del mese.",
		"{subzone}. Qualcuno mi trovi la taverna. Se non c'è, toccherà a qualcuno costruirla.",
	},
	["race.human.subzone_enter.w08.010"] = {
		"{subzone}. Qualcuno mi racconterà com'era prima delle guerre. In questo mondo c'è sempre un prima.",
		"{subzone}. Mi chiedo com'era quando qui non c'era niente da temere. Gli umani se lo chiedono dappertutto.",
		"{subzone}. Quasi ogni posto ha una storia che comincia con «prima della guerra». Sto in ascolto.",
	},
	["race.human.subzone_enter.w39.city.001"] = {
		"{subzone}. Noi umani diamo un nome a ogni posto in cui ci fermiamo due volte. Mi piacerebbe sapere chi si fermò qui per primo.",
		"Prima un nome sulla mappa, poi eccolo, e ci sono dentro anch'io. {subzone}. Aspetto sempre che qualcuno mi chieda che cosa voglio.",
	},
]==])

NS:RegisterContextTexts("race:human", "itIT", "base_social", [==[
	["greet.human.01"] = {
		"La Luce sia con te, {og:amico|amica}.",
		"Che la Luce ti tenga la mano ferma e la tavola piena.",
	},
	["race.human.farewell.w08.001"] = {
		"Abbi cura di te. Le vite sono già abbastanza brevi senza che la strada le accorci.",
		"Va' con prudenza, e torna. Ogni umano ha qualcuno che non è tornato: non diventare il mio.",
		"Alla prossima volta che le nostre strade si incrociano. Che arrivi prima di quanto questi tempi di solito concedano.",
	},
	["race.human.farewell.w08.002"] = {
		"Vai pure. Se passi dal Lion's Pride, di' che ho saldato il conto. Non ci crederanno, ma diglielo.",
		"Addio! Attenzione ai lupi nella foresta e ai nobili in città, in quest'ordine. O nell'altro.",
		"Alla prossima. Direi «la Luce ti protegga», ma mi sembri capace di cavartela anche senza.",
	},
	["race.human.greet.w08.001"] = {
		"Salve! Notizie dalla strada? Noi umani non possiamo fare a meno di chiederlo: ultimamente ne abbiamo avute fin troppe.",
		"Salve! Dove vai di bello? Ovunque sia, probabilmente lungo la strada ci ho perso qualcosa.",
	},
	["race.human.greet.w08.002"] = {
		"Pace a te. Vieni, siediti un poco: il mondo può fare a meno di noi per il tempo di una tazza.",
		"Salute a te. Chi è amico della strada è amico del mio fuoco.",
	},
	["race.human.jest.w08.001"] = {
		"Stormwind ha un reggente, una dama a corte, un re scomparso e un consiglio. Lì in mezzo, chissà dove, c'è qualcuno che decide.",
		"Chiedi a tre nobili di Stormwind chi comanda e avrai quattro risposte e un conto da pagare.",
	},
	["race.human.jest.w08.002"] = {
		"I contadini di Westfall giurano di avere il pane migliore del regno. Dicono lo stesso delle rape, quindi regolati.",
		"I nani vivono duecento anni, gli elfi diecimila, e noi umani i nostri li passiamo quasi tutti in fila a Stormwind.",
	},
	["race.human.pray.w08.001"] = {
		"Luce, mantieni verdi i campi e aperte le strade, e porta i dispersi di Lordaeron in un posto caldo.",
		"A chiunque ascolti la preghiera di un umano: non restiamo a lungo. Fa' che ciò che costruiamo duri un po' più di noi.",
		"Luce lassù, fa' che quest'anno le campane suonino per i matrimoni e non per gli allarmi.",
	},
	["race.human.thanks.w08.001"] = {
		"Grazie. È con gentilezze così che i villaggi superano gli inverni cattivi, e la gente gli anni cattivi.",
		"Grazie. Ti devo un pasto caldo alla prima locanda in cui capitiamo tutti e due.",
		"Grazie davvero. La mia gente non ha avuto molti decenni facili: ci ricordiamo di ogni mano tesa.",
	},
	["race.human.thanks.w08.002"] = {
		"Grazie! Se Stormwind un giorno salderà i suoi debiti, io salderò per {g:primo|prima} il mio con te.",
		"Ti sono {g:obbligato|obbligata}. Ti farei cavaliere, ma pare sia compito del re, e il re non c'è.",
	},
	["race.human.toast.w08.001"] = {
		"Alle vite brevi e alle amicizie lunghe! Noi umani dobbiamo bere più in fretta per farci stare tutto.",
		"Alzate i boccali: al ritorno del re, alla pazienza del reggente, e a chi paga questo giro!",
	},
]==])

NS:RegisterContextTexts("race:human", "itIT", "base_memory", [==[
	["mem.ret.human.w08.001"] = {
		"{zone}, ancora una volta. Mi sorprendo a notare cosa è cambiato: uno steccato riparato, un tetto crollato. Gli umani tengono il registro di un posto senza volerlo.",
		"Di ritorno a {zone}. L'occhio va dritto alle piccole cose: chi ha aggiustato cosa, cosa è crollato, chi c'è ancora. Un popolo dalla vita breve tiene i conti stretti.",
		"Conosco {zone}, e ora mi guardo intorno come in un villaggio lasciato tempo fa: lo stesso pozzo, le stesse facce? Gli umani vogliono sempre sapere chi è rimasto.",
	},
]==])

NS:RegisterContextTexts("race:human", "itIT", "base_relations", [==[
	["race.human.relation_player.001"] = {
		"{other}! Un volto amico, come una finestra accesa su una strada lunga.",
		"Ecco {other}. Certe persone fanno sembrare qualunque città un villaggio dove conosci tutti.",
		"{other}. Bene. La giornata è appena diventata un po' più simile a casa.",
	},
	["race.human.thanks.001"] = {
		"Grazie. Da dove vengo io, per una cosa così ti inviteremmo a cena.",
		"Grazie davvero. È una gentilezza che passerò a chi ne avrà bisogno dopo di me.",
	},
	["race.human.relation_player.w02.01"] = {
		"{other}. Sono ancora in debito, e intendo saldarlo come si deve, non con un cenno di passaggio.",
		"Ecco {other}. Certi debiti si portano volentieri, perché ricordano che qualcuno si è fermato per te.",
	},
	["race.human.relation_npc.w08.001"] = {
		"Una persona amica, qui. Gli umani hanno così pochi anni: quelli passati tra amici sono quelli che contano.",
		"Quel volto fa sembrare qualunque città un villaggio dove la campana suona anche per te.",
		"Una persona amica. La mia gente vive poco e ricorda a lungo la gentilezza. Questa me la ricorderò.",
	},
	["race.human.relation_player.w08.001"] = {
		"{other}. Nei villaggi, a una persona così si lasciava la porta accostata. Io lo farei ancora.",
		"Ecco {other}. Lascerei in quelle mani la borsa, lo zaino e la schiena, in quest'ordine di preoccupazione.",
		"{other}. Bene. Posso smettere di contare le uscite.",
	},
	["race.human.relation_player.w08.002"] = {
		"{other}! Se fossimo a Goldshire avrei già due boccali in mano. Consideriamoli versati.",
		"Ecco {other}. La vita è breve, dice la mia gente, e le persone buone si tengono vicine. Questa la tengo vicina.",
	},
	["race.human.relation_player.w08.003"] = {
		"{other}. I sacerdoti dicono che il perdono è una strada da percorrere un po' ogni giorno. Io sono appena fuori dal cancello.",
		"Ecco {other}. Gli umani non vivono abbastanza a lungo per covare un rancore come si deve. Io ci provo lo stesso.",
		"{other}. Il perdono può aspettare.",
	},
	["race.human.relation_player.w08.004"] = {
		"{other}. Affabile, il sorriso sempre pronto. Come metà dei Defias prima di tirare fuori le maschere.",
		"Ecco {other}. Stormwind ti insegna a tenere una mano sulla borsa e l'altra pronta a salutare. Sto facendo tutte e due le cose.",
		"{other}. Occhi aperti.",
	},
	["race.human.relation_player.w08.005"] = {
		"{other}. Non ho i secoli che un elfo dedicherebbe a una rivalità, quindi questa dovrò vincerla in fretta.",
		"Ecco {other}. Niente affila un umano come qualcuno un passo avanti. Non per molto, però.",
	},
	["race.human.relation_player.w08.006"] = {
		"{other}. Abbiamo combattuto nella stessa mischia, schiena contro schiena. I vecchi soldati di Lordaeron dicono che così si diventa parenti. Ci credo.",
		"Ecco {other}. Basta una battaglia insieme e un umano ti ricorda per tutta la vita. Non è una vita lunga, ma è una memoria salda.",
	},
	["race.human.relation_player.w08.007"] = {
		"{other}! Qualche settimana, vero? Per un umano è una stagione intera di notizie. Da dove cominciamo?",
		"Ecco {other}, dopo qualche settimana. Quanto basta per perdersi un matrimonio, un funerale e una guerra, di questi tempi.",
	},
	["race.human.relation_player.w08.008"] = {
		"{other}, dopo tanto tempo. Ogni volta che noi umani ci separiamo, mi chiedo un po' se sia l'ultima. Non stavolta. Bene.",
		"Ecco {other}. Più di un mese senza notizie. Abbastanza per cominciare a provare il peggio; sono {g:contento|contenta} di scordarmi la parte.",
	},
	["race.human.relation_player.w08.009"] = {
		"{other}. C'è già stato un duello tra noi. Io lo racconto ancora come un pareggio, e continuerò a raccontarlo così.",
		"Ecco {other}. Il duello fu leale, i lividi pure. Un umano si ricorda di chi combatte pulito.",
	},
	["race.human.relation_player.w08.010"] = {
		"{other}. La vita è troppo breve per odiare qualcuno, dice la mia gente. Ma non avevano conosciuto questa persona.",
		"Ecco {other}. Passerò in silenzio. Gli umani hanno versato abbastanza sangue per vecchie liti; non sarò {g:il primo|la prima} a versarne qui.",
		"{other}. Non oggi.",
	},
	["race.human.relation_player.w08.011"] = {
		"{other}, l'alleanza che ho scelto io. I regni fanno alleanze su una pergamena e le rompono sulla successiva. La nostra è tenuta meglio.",
		"Ecco {other}. Un'alleanza scelta da me. L'Alleanza potrebbe imparare qualcosa da come ci siamo stretti la mano.",
	},
]==])

NS:RegisterContextTexts("race:human", "itIT", "base_context", [==[
	["ctx.greet.human"] = {
		"Salute. Un volto di casa, così lontano da casa.",
		"Salute! Riconoscerei quell'accento anche nel mercato più rumoroso.",
	},
	["race.human.npc_meet.001"] = {
		"Una guardia in ordine. Mi rassicura ancora, dopo gli anni dei Defias sulle strade.",
		"Occhio vigile e posto ben tenuto. Chiunque paghi questa guardia, spero che la paghi puntuale.",
	},
	["race.human.npc_meet.002"] = {
		"Ecco chi tiene la locanda. Ogni villaggio umano che ho conosciuto si reggeva su una persona così e su una grossa pentola di qualcosa.",
		"Le locande sono il posto dove la mia gente governa davvero: davanti allo stufato, con la porta aperta.",
	},
	["race.human.other_action.001"] = {
		"Uno scambio onesto, allora. A casa mia la piazza del mercato decideva più del consiglio.",
		"Scambiamo, e che ognuno se ne vada pensando di averci guadagnato. Questo è un buon affare.",
	},
	["race.human.npc_meet.w02.01"] = {
		"Quello sguardo: qualcuno con un problema, che spera che io sia la soluzione. Gli umani hanno costruito interi regni su meno.",
		"Un'altra commissione in vista. Dalle mie parti la chiamerebbero buon vicinato, e si aspetterebbero una torta in cambio.",
		"Qualcuno ha bisogno di una mano. E sia. Non ho mai imparato a passare accanto a un guaio senza fermarmi.",
	},
	["race.human.other_action.w02.01"] = {
		"Un duello, eh? D'accordo. Chi perde paga il prossimo giro, e io ho già sete.",
		"Un duello? E sia. Armi in pugno, e vinca la mano migliore.",
	},
	["race.human.npc_meet.w08.001"] = {
		"Stufato, pane e un posto vicino al fuoco. Se il pane viene da un forno come si deve, a Goldshire metterò una buona parola per te.",
		"Qualunque cosa sia calda, e che sia tanta. E se in cucina si nasconde una torta, non lo dirò a nessuno.",
		"Una scodella di qualcosa, un tozzo di pane, un angolo dove sedermi. Proprio come in ogni locanda di paese dell'Elwynn, ed è un complimento.",
	},
	["race.human.npc_meet.w08.002"] = {
		"In ogni locanda in cui entro tendo l'orecchio alla campana di una piazza di paese. Non c'è mai, e ascolto lo stesso.",
		"Il focolare di altri, la zuppa di altri. Noi umani siamo bravi a trasformare gli sconosciuti in vicini di casa: è così che abbiamo resistito.",
	},
	["race.human.npc_meet.w08.003"] = {
		"Gente nanica dietro il banco. Chiedi qualcosa di più leggero di una scura e guarda come si alzano le sopracciglia.",
		"Locanda nanica, misure naniche. Un boccale di questa e tornerò a casa camminando su tutti e due i lati della strada.",
		"Quando la locanda la tengono i nani, la birra è onesta e i letti sono corti. Uno scambio equo.",
	},
	["race.human.npc_meet.w08.004"] = {
		"Noi umani contrattiamo anche nel sonno, sai. Parti dal prezzo vero e torneremo a casa prima tutti e due.",
		"In tutto il regno ogni giorno di mercato comincia con un grido e finisce con una stretta di mano. Saltiamo alla stretta di mano.",
	},
	["race.human.npc_meet.w08.005"] = {
		"Merci da ogni parte, e niente da Lordaeron. Nessuno commercia con un regno di morti.",
		"Sul banco di un mercante cerco sempre roba del nord. Stoffe di Lordaeron, acciaio di Stromgarde. Ogni anno ce n'è meno.",
	},
	["race.human.npc_meet.w08.006"] = {
		"Lavoro nanico? Allora sul prezzo non discuto. Piangerò in silenzio mentre pago.",
		"Se l'ha fatto un nano, mi sopravvivrà. Visto quanto durano gli umani, per loro è poca cosa e per me un prezzo salato.",
	},
	["race.human.npc_meet.w08.007"] = {
		"Si va a lezione. Noi umani non abbiamo secoli per imparare: dobbiamo farlo subito, e tenercelo stretto.",
		"Un'altra lezione. Il mio popolo non ha mai avuto la pazienza degli elfi né gli anni dei nani, solo testardaggine e vite brevi. Finora è bastato.",
		"Imparalo oggi, usalo domani. È il modo degli umani, e il mondo non ci ha lasciato molta scelta.",
	},
	["race.human.npc_meet.w08.008"] = {
		"Ordini abbaiati e niente lodi, come in ogni piazza d'armi di Stormwind. Ascolto.",
		"Avanti. I contadini di Westfall urlano di peggio ai loro muli, e i muli vengono su benissimo.",
	},
	["race.human.npc_meet.w08.009"] = {
		"La maggior parte degli umani mai vissuti non ha mai visto la propria terra dall'alto. A me bastano poche monete. Strani tempi.",
		"Campi, strade, tetti, tutto così piccolo da nasconderlo dietro un pollice. Da lassù il regno sembra una cosa che si potrebbe aggiustare.",
		"Un volo costa meno di una settimana a piedi e quella settimana te la restituisce. Per un umano è un affare che vale ogni moneta.",
	},
	["race.human.npc_meet.w08.010"] = {
		"Voi nani affidate la vita a questi grifoni. Io mi affiderò a voi, e terrò gli occhi chiusi.",
		"Gente dei grifoni, dalle parti di Ironforge? Allora dimmi la verità: alla bestia gli umani piacciono, o ci sopporta e basta?",
	},
	["race.human.npc_meet.w08.011"] = {
		"Si dice che gli scalpellini che ricostruirono Stormwind non abbiano mai visto la paga. Io conto il deposito due volte e tengo la ricevuta.",
		"Una banca. Chissà quale nobile sta prendendo in prestito sui miei risparmi. Così funzionano i regni, mi dicono.",
		"Monete nel forziere, monete nella borsa. Noi umani la fortuna la sparpagliamo: abbiamo imparato a non tenerla tutta in una città sola.",
	},
	["race.human.npc_meet.w08.012"] = {
		"Guai? Raccontami. C'è sempre una fattoria da sistemare prima del raccolto, e tanto vale che sia io a sistemarla.",
		"Noi umani non tiriamo dritto davanti a un vicino impantanato. Dimmi dov'è il fango.",
		"Di' pure cosa ti serve. Siamo gente dalla vita breve, noi umani: il tempo preferiamo spenderlo ad aiutare che a chiederci se farlo.",
	},
	["race.human.npc_meet.w08.013"] = {
		"Una faccia della nostra gente, con quella stanchezza che conosco da ogni villaggio con troppe poche braccia. Certo che ascolto.",
		"Un volto umano che chiede aiuto. Potrebbe essere un contadino qualunque, una vedova, un fattore di casa nostra. Per questo mi fermo sempre.",
	},
	["race.human.npc_meet.w08.014"] = {
		"Perfino gli elfi chiedono aiuto a noi umani. Hanno vissuto dieci delle mie vite e serve ancora qualcuno che vada a prendere le cose. Stranamente, mi consola.",
		"Gli elfi misurano i loro guai in secoli. I miei si misurano in settimane. Vediamo di che tipo è questo.",
	},
	["race.human.npc_meet.w08.015"] = {
		"Un muso lungo dietro il banco. Ogni paese umano ne ha uno, e ogni paese umano insorgerebbe se andasse in pensione.",
		"Una smorfia, un grugnito, una chiave fatta scivolare sul banco. Buffo come sappia di casa.",
	},
	["race.human.npc_meet.w08.016"] = {
		"Sembri tutte le fiere di Goldshire messe insieme. D'accordo, fammi vedere cos'hai.",
		"Tanta allegria di solito vuol dire un prezzo alto. Sono {g:umano|umana}: il trucco lo conosco. L'ho usato anch'io.",
	},
	["race.human.npc_meet.w08.017"] = {
		"Qualcuno di casa a insegnarmi. Bene. Insegnami come si fa a Stormwind: alla svelta, e con una predica alla fine.",
		"Chi insegna è della nostra gente. Allora capirai se ti dico che non ho gli anni per impararlo piano.",
	},
	["race.human.npc_meet.w08.018"] = {
		"si strofina le mani al focolare e chiede dello stufato, come se ogni locanda della strada fosse la cucina di una fattoria.",
		"posa qualche moneta sul banco e chiede prima le notizie e poi la stanza, come fanno i viaggiatori umani.",
	},
	["race.human.npc_meet.w08.019"] = {
		"Quanta cerimonia. Parla come un cortigiano alla tavola di Bolvar, e scommetto che il lavoro resta un sacco di pelli di lupo.",
		"Parole così misurate. A Stormwind si parla così solo quando si vuole qualcosa che non si può pagare.",
	},
	["race.human.npc_meet.w08.020"] = {
		"Nani a custodire i forzieri. Le mie monete non sono mai state così al sicuro, né giudicate con tanta severità.",
		"I banchieri nanici contano come scavano: fino all'ultima scaglia. Quasi mi sento {g:ricco|ricca}.",
	},
	["race.human.npc_meet.w08.021"] = {
		"Hai l'aria di chi tiene una linea senza nessuno accanto. Noi umani le linee le teniamo: è quello che facciamo. Lascia che ne prenda un pezzo.",
		"Il dovere pesa di più quando nessuno guarda. Conosco quel peso. Dimmi cosa c'è da fare.",
		"Stormwind, si dice, l'ha ricostruita gente che ha continuato a lavorare anche quando la paga era finita. Una commissione per qualcuno come te posso farla.",
	},
	["race.human.npc_meet.w08.022"] = {
		"La gentilezza in una locanda mi coglie sempre alla sprovvista. Gli umani hanno avuto qualche decennio duro: ci dimentichiamo che suono abbia.",
		"Una parola calda, data senza chiedere niente. I profughi di Lordaeron avrebbero pianto per molto meno. Quasi piango io.",
	},
	["race.human.npc_meet.w08.023"] = {
		"Metti tutto in un posto sicuro. Più sicuro di Westfall, almeno, il che di questi tempi non è chiedere molto.",
		"Abbine cura. Un umano mette da parte per una fattoria, un tetto e una vecchiaia tranquilla. Soprattutto per il tetto.",
	},
	["race.human.other_action.w08.001"] = {
		"Una compagnia? Ci sto. Noi umani abbiamo costruito un regno dicendo di sì agli sconosciuti per strada.",
		"Contami. Ho una vita sola: tanto vale spenderne un po' in buona compagnia.",
		"Volentieri. Un paio di mani in più non si rifiuta mai, e nemmeno l'occasione di esserlo.",
	},
	["race.human.other_action.w08.002"] = {
		"Un piccolo gesto da chi passa. Come un cenno attraverso la piazza in un giorno di mercato: non costa niente e mette a posto qualcosa.",
		"Qualcuno mi ha dedicato un gesto. Dopo anni di profughi e brutte notizie, la gente del regno ha imparato a tenersi care le piccole cortesie.",
		"Un saluto dal nulla. Noi umani ne abbiamo bisogno più di quanto lasciamo vedere.",
	},
	["race.human.other_action.w08.003"] = {
		"Un'altra promessa fatta. Una vita umana è fatta soprattutto di queste, mantenute o tradite. La mia vorrei mantenerla.",
		"Un altro incarico. Dietro c'è una fattoria, una famiglia, un villaggio spaventato. Di solito è così.",
		"Accettato. La mia gente non ha molto tempo: preferisco essere {g:ricordato|ricordata} per le commissioni finite che per quelle che volevo fare.",
	},
	["race.human.other_action.w08.004"] = {
		"Finalmente. Risolviamola come si deve, come si faceva nei vecchi tornei di Lordaeron.",
		"Accetto. Aspettavo questo momento da più tempo di quanto ti confesserei mai.",
		"Era ora. Nessun rancore, e nessuna pietà.",
	},
	["race.human.other_action.w08.005"] = {
		"Mi invita qualcuno della montagna? Allora ci sto, e dopo cercherò di stare al passo con le bevute. Cercherò.",
		"Volentieri. Con qualcuno della montagna davanti, saprò finalmente cosa vuol dire avere un muro che risponde.",
	},
]==])

NS:RegisterContextTexts("race:human", "itIT", "base_world", [==[
	["race.human.journey.001"] = {
		"Piedi a terra. Gli umani sono fatti per camminare: adesso ne sono {g:convinto|convinta}.",
		"Giù, finalmente. Il cielo lo lascio agli uccelli e alla gente più coraggiosa.",
		"Terra solida. La bacerei, se nessuno guardasse.",
	},
	["race.human.quest_complete.001"] = {
		"Un lavoro fatto e una promessa mantenuta. Nei villaggi è così che ci si guadagna un nome.",
		"Parola data, parola mantenuta. Da dove vengo io, vale più di qualunque ricompensa.",
		"Fatto. Là fuori qualcuno può smettere di preoccuparsi di almeno una cosa.",
	},
	["race.human.quest_complete.002"] = {
		"Fatto, e senza compilare un solo modulo in triplice copia. Gli scrivani di Roccavento sverrebbero.",
		"Finito! Se solo il tesoro di Roccavento pagasse con questa puntualità.",
		"Ecco qua. Se qualcuno lo vuole per iscritto, conosco uno scrivano che lo perderà.",
	},
	["race.human.quest_complete.003"] = {
		"si raddrizza e lascia andare un lungo respiro, le spalle che si sciolgono come quelle di un bracciante a fine raccolto.",
		"si asciuga le mani sui vestiti, un gesto semplice di una terra di lavoro semplice.",
		"si concede un piccolo sorriso stanco, quello che si tiene per i lavori che nessun altro voleva.",
	},
	["race.human.quest_progress.001"] = {
		"È tutto. Adesso la strada a ritroso, e due parole con chi me l'ha chiesto.",
		"Fatto, o quasi. Meglio andare a dirlo prima che qualcosa si disfi.",
	},
	["race.human.journey.w02.01"] = {
		"Su, e via. La terra là sotto diventa una mappa, e continuo a cercare le stradine che portano a casa.",
		"La terra si allontana, e con lei ogni piccola preoccupazione. Mi aspetteranno all'atterraggio, ma per ora sono molto più in basso.",
	},
	["race.human.journey.w08.001"] = {
		"Si sale. La mia gente ha imparato ad arare, a costruire, a navigare. Nessuno ci ha mai insegnato a stare tranquilli in groppa a un animale che vola.",
		"Via da terra. Gli umani ci hanno messo secoli a imparare a stare a cavallo, e pochi istanti su questa sella mi riportano alle prime armi.",
		"Su. Stringo le cinghie come un aratore stringe le stegole in un terreno sassoso, e cerco di non guardare i campi che rimpiccioliscono.",
	},
	["race.human.journey.w08.002"] = {
		"Da quassù i campi non hanno steccati. Ogni lite per una pietra di confine sembra piccolissima vista dalla sella.",
		"La terra si allontana e si porta via i confini delle proprietà. Quassù un umano potrebbe farsi venire pensieri filosofici, se il vuoto sotto non distraesse tanto.",
	},
	["race.human.journey.w08.003"] = {
		"Si parte! Un giorno di cammino risparmiato per una manciata d'argento. Il miglior affare che una vita breve possa comprare.",
		"Su e via. Qualunque cosa sia costato, costa meno degli stivali che avrei consumato.",
	},
	["race.human.journey.w08.004"] = {
		"si sistema in sella con entrambe le mani ben salde sulle cinghie, e con il sorriso cortese e fisso di chi preferirebbe stare a cavallo.",
		"stringe le cinghie mentre la terra si allontana, e guarda con grande decisione l'orizzonte invece dei propri piedi.",
		"si curva contro la corrente d'aria, le nocche pallide sulle cinghie, e finge di ammirare il panorama.",
	},
	["race.human.journey.w08.005"] = {
		"Da quassù i villaggi sembrano giocattoli lasciati in giro: qualche tetto, un pozzo, un sentiero. Ognuno è il mondo intero di qualcuno.",
		"Sotto scorrono le fattorie, una dopo l'altra. Non riesco a non indovinare: terra buona, terra magra, una casa che se la cava, una che no.",
		"Laggiù probabilmente qualcuno mi sta guardando col naso all'insù e si chiede quanto costi un volo. Tieniti l'argento, amico: i piedi costano meno.",
	},
	["race.human.journey.w08.006"] = {
		"Giù, e ancora in un pezzo solo. Qualcuno mi indichi la locanda più vicina: le mie gambe hanno delle opinioni.",
		"Atterraggio fatto. Prima un bicchiere, poi una panca, poi penserò al coraggio.",
		"Terra. Allora, dove si trova un piatto caldo da queste parti, per un viandante stanco?",
	},
	["race.human.journey.w08.007"] = {
		"scivola giù dalla sella e batte entrambi i piedi a terra, come i marinai salutano il molo.",
		"scende con le gambe rigide, si massaggia le reni e dà alla bestia una pacca riconoscente, come si ringrazia un buon cavallo dopo una lunga strada.",
	},
	["race.human.journey.w08.008"] = {
		"Giù. Un giorno di strada fatto in un'ora. Gli umani non hanno mai abbastanza tempo; per una volta ne ho rubato un po'.",
		"Il volo è finito, e il tempo risparmiato posso spenderlo come voglio. Cercherò di spenderlo meglio del solito.",
	},
	["race.human.journey.w08.009"] = {
		"La terra. Meravigliosa, noiosa, immobile terra. Prometto di smettere di lamentarmi del fango. Almeno per un giorno.",
		"Una terra che non ondeggia. Gli umani non la apprezzano finché non ci hanno passato un'ora senza.",
	},
	["race.human.journey.w08.010"] = {
		"Giù. Chi per primo ha messo una sella su una bestia alata era molto coraggioso, o molto umano: impaziente, cioè.",
		"Solo un popolo dalla vita breve poteva salire su un animale volante per risparmiare mezza giornata. Ed eccomi qui a dimostrarlo.",
	},
	["race.human.quest_complete.w08.001"] = {
		"Una giornata di lavoro, come la chiamerebbero i contadini di Elwynn, e nessuno ringrazia l'aratro. Pazienza: il grazie me lo darà la cena.",
		"Lavoro finito, come finisce in qualunque aia di Elwynn: niente canzoni, niente discorsi, solo pane guadagnato.",
		"Lavoro semplice, fatto senza storie. A Elwynn vale una pagnotta e un cenno del capo, e sono due cose che contano.",
	},
	["race.human.quest_complete.w08.002"] = {
		"Qualcuno suoni una campana. No? Pazienza, canticchio io.",
		"A Goldshire suonerebbero la campana per molto meno. Su, qualcuno suoni qualcosa.",
		"Niente campane? A noi umani piace sentirne una, a lavoro finito. Vorrà dire che fischietto.",
	},
	["race.human.quest_complete.w08.003"] = {
		"fa ruotare le spalle come uno scalpellino che ha appena posato l'ultimo blocco di un lungo muro.",
		"si massaggia la nuca e annuisce, con la soddisfazione semplice di un volto umano qualunque.",
	},
	["race.human.quest_complete.w08.004"] = {
		"Noi non abbiamo i secoli degli elfi. Per questo una cosa finita adesso vale di più. È l'aritmetica dell'essere umani.",
		"Gli elfi possono rimandare un compito di cent'anni. Un umano lo porta a termine, perché il poi potrebbe non arrivare.",
	},
	["race.human.quest_complete.w08.005"] = {
		"Un'altra storia per il Lion's Pride. Alla terza volta che la racconto sarò {g:alto|alta} il doppio.",
		"Fatto! Al Lion's Pride qualcuno vorrà sentirla, e io vorrò un posto accanto al fuoco per raccontarla.",
	},
	["race.human.quest_complete.w08.006"] = {
		"Stormwind è stata rasa al suolo una volta, e rifatta. Ogni lavoro come questo rimette un'altra pietra al suo posto.",
		"Gli orchi avevano lasciato Stormwind in rovina, e noi l'abbiamo rialzata. È quel che ci riesce meglio, e questo era lo stesso mestiere.",
		"Grazie a questo, una porta resterà senza sbarre un po' più a lungo. Ricostruire è il mestiere che ogni umano conosce.",
	},
	["race.human.quest_complete.w08.007"] = {
		"Per il regno, allora. Il reggente non ne saprà mai niente, e il regno ci guadagna lo stesso.",
		"Bolvar Fordragon non ne sentirà parlare. Eppure il regno, per questo, sta un po' meglio.",
	},
	["race.human.quest_complete.w08.008"] = {
		"Fatto, e ben prima di cena. Noi umani abbiamo sempre fretta; ogni tanto ripaga.",
		"Lavoro svelto. Un nano ci avrebbe messo una settimana e poi ci avrebbe inciso sopra una targa. Noi tiriamo dritto.",
	},
	["race.human.quest_complete.w08.009"] = {
		"A Elwynn la gente ringrazia la Luce per un granaio pieno. Chiunque meriti il grazie per questo, ha il mio.",
		"I contadini di Elwynn rendono grazie alla Luce a ogni raccolto. Anch'io ne mando su uno piccolo, a chiunque stia ascoltando.",
	},
	["race.human.quest_complete.w08.010"] = {
		"Ditegli che è sistemato. E ditegli che l'ha fatto {g:un umano|un'umana}, se qualcuno tiene il conto.",
		"È tutto a posto. Se qualcuno tiene il conteggio per popolo, segnate un punto agli umani.",
	},
	["race.human.quest_complete.w08.011"] = {
		"Un tempo Lordaeron era piena di gente che faceva lavori come questo. Poi è arrivata la pestilenza. Qualcuno di noi continua a farli, un po' anche per loro.",
		"Lassù a Lordaeron c'era gente che l'avrebbe sbrigato prima di colazione. Ora li ha il Flagello. Qualcuno deve pur continuare il lavoro.",
		"Ogni compito portato a termine è uno che i morti di Lordaeron non possono finire. Cerco di farli bene, come se mi guardassero.",
	},
	["race.human.quest_complete.w08.012"] = {
		"archivia la faccenda con un cenno svelto, come un impiegato di Stormwind che chiude un registro.",
		"si spolvera le mani, {g:ordinato|ordinata} nel chiudere una faccenda come un mercante del Trade District che abbassa la saracinesca.",
	},
	["race.human.quest_complete.w08.013"] = {
		"A Northshire dicono a ogni recluta di finire quel che ha cominciato. Fra tutte le loro lezioni, è quella che nessuno dimentica.",
		"Finisci quel che cominci: all'abbazia di Northshire lo ripetono a ogni nuovo arrivato. Questa volta approverebbero.",
	},
	["race.human.quest_complete.w08.014"] = {
		"Sistemato, e onestamente da entrambe le parti. Gli scalpellini di Westfall direbbero che è più raro dell'oro.",
		"Un patto rispettato da tutti quanti. Chiedete agli scalpellini che hanno ricostruito Stormwind quanto spesso succede.",
	},
	["race.human.quest_complete.w08.015"] = {
		"C'è una lampada accesa in una fattoria, chissà dove, che forse sarebbe rimasta spenta. Mi piace pensarlo, almeno.",
		"Un bollitore sul focolare, della gente a tavola, un po' più al sicuro di prima. È questa l'immagine che mi tengo.",
		"C'è un focolare, chissà dove, con qualcuno seduto accanto un po' più sereno adesso. A noi umani serve poco più di questo.",
	},
	["race.human.quest_complete.w08.016"] = {
		"Prendi nota, Stormwind. Un nome in più su cui il regno può contare.",
		"Che gli araldi aggiungano una riga al lungo elenco del regno. La mia.",
	},
	["race.human.quest_complete.w08.017"] = {
		"Mi fanno male i piedi, mi fa male la schiena, il lavoro è fatto. Il corpo umano è fatto per una vita breve e dura, e ci tiene a ricordarmelo.",
		"Finito, e ogni giuntura presenta il suo reclamo. Non siamo di pietra come i nani, purtroppo.",
	},
	["race.human.quest_complete.w08.018"] = {
		"si ferma un istante, come se si figurasse la fattoria o la gente per cui è stato fatto, poi lascia andare il pensiero.",
		"si volta verso la strada percorsa, con lo sguardo quieto di chi conta quante persone riposeranno più tranquille.",
	},
	["race.human.quest_complete.w08.019"] = {
		"Fatto. Il primo giro lo offro io, basta che nessuno ordini la roba dei nani.",
		"Finito! Offro da bere. Un giro a misura d'umano, sia chiaro.",
		"Tutto sistemato. Da bere offro io, nei limiti del ragionevole, e il ragionevole è poco.",
	},
	["race.human.quest_complete.w08.020"] = {
		"Le guerre hanno insegnato al genere umano a riparare quel che si può e a resistere su quel che non si può. Questo era riparare.",
		"Chi ha ricostruito dopo la Prima Guerra l'ha fatto così: con piccoli lavori come questo, uno dopo l'altro, finché non c'è stata di nuovo una città.",
	},
	["race.human.quest_complete.w08.021"] = {
		"Fatto. A corte nessuno ne saprà mai niente, e a me va benissimo.",
		"Ecco. Non è il genere di impresa di cui si parla alla corte di Stormwind, e meglio così.",
	},
	["race.human.quest_complete.w08.022"] = {
		"Redridge, Westfall, Duskwood: ovunque la stessa storia, gente che ha bisogno d'aiuto e braccia sempre troppo poche. Stavolta le mie sono bastate.",
		"Il regno ha pochi soldati e molti guai. Un guaio in meno, allora.",
		"Troppe poche guardie, troppe strade. Ogni umano che finisce un lavoro così è una guardia in più, in un certo senso.",
	},
	["race.human.quest_complete.w08.023"] = {
		"accenna qualche nota di una canzone da taverna di Elwynn, stonando, e sembra non importargli di chi ascolta.",
		"fischietta qualcosa ricordato a metà da una mescita di Goldshire, stonato e del tutto soddisfatto.",
	},
	["race.human.quest_complete.w08.024"] = {
		"Una vita umana è abbastanza breve perché nessuno ricordi le piccole imprese. Questo non le rende piccole per chi ne ha avuto bisogno.",
		"Fra cinquant'anni nessuno se ne ricorderà. Ma chi ne ha avuto bisogno avrà avuto cinquant'anni migliori. Mi pare uno scambio onesto.",
	},
	["race.human.quest_complete.w08.025"] = {
		"Avanti il prossimo! Il regno non resta mai senza faccende.",
		"Bene, uno è andato. Noi umani abbiamo tanto regno e poco tempo: che altro c'è?",
	},
	["race.human.quest_complete.w08.026"] = {
		"Stromgarde resiste sugli altipiani, Theramore oltre il mare, Stormwind dietro le sue mura. Sparsi come siamo, le cose le portiamo a termine.",
		"I regni degli uomini ormai sono sparpagliati: Stromgarde, Theramore, Stormwind, e il nord perduto. Sparpagliati o no, questa è fatta.",
	},
	["race.human.quest_complete.w08.027"] = {
		"Lavoro fatto. La parola di un umano vale qualcosa, e io intendo farla valere.",
		"Avevo detto che l'avrei fatto, e l'ho fatto. È tutta la reputazione che serve a un umano.",
	},
	["race.human.quest_complete.w08.028"] = {
		"ripiega la faccenda come una lettera che finalmente si può spedire, e cerca già la prossima.",
		"annuisce una volta, con il cenno soddisfatto di un contadino davanti a un solco dritto.",
		"strizza gli occhi verso l'orizzonte come i contadini scrutano il cielo, già a soppesare il prossimo lavoro.",
	},
	["race.human.quest_progress.w08.001"] = {
		"A metà. I contadini di Elwynn dicono che la seconda metà del campo è sempre la più lunga.",
		"Una parte è fatta. Qualunque aratore ti dirà che il fondo del solco è la parte dura.",
	},
	["race.human.quest_progress.w08.002"] = {
		"È tutto. Si torna da chi aspetta: agli umani non piace aspettare, a me {g:compreso|compresa}.",
		"Tutto quanto, fatto. Non facciamo aspettare nessuno: la vita è troppo breve per questo.",
		"Qui ho finito. È ora di andare a dare una buona notizia a qualcuno.",
	},
	["race.human.quest_progress.w08.003"] = {
		"Un pezzo dopo l'altro, come hanno ricostruito Stormwind. Un'altra pietra posata.",
		"Un pezzo al suo posto. La città è risorta pietra su pietra, e così questa faccenda.",
		"Non è finita, ma è più avanti. Gli umani hanno costruito un'intera capitale a forza di 'più avanti'.",
	},
	["race.human.quest_progress.w08.004"] = {
		"spunta l'ultima voce con un grugnito soddisfatto, come un carrettiere che conta l'ultimo sacco sul carro.",
		"porta a termine l'ultima parte della commissione e si volta per tornare indietro, {g:svelto|svelta} come un corriere di Stormwind.",
	},
	["race.human.reputation_change.w08.001"] = {
		"Gli umani tengono il conto di tutto, benevolenza compresa. La mia è appena salita di una riga.",
		"Un po' più di fiducia nel registro. A Stormwind un buon nome si spende quasi come l'oro.",
		"L'opinione che qualcuno ha di me è appena migliorata. Al Trade District lo chiamerebbero capitale.",
	},
	["race.human.rest_enter.w08.001"] = {
		"Riposo. Un posto con le guardie e il pane, dove il pericolo peggiore è il conto. Gli umani hanno costruito intere città per momenti così.",
		"Un posto dove per un'ora o due nessuno ha bisogno che io sia {g:coraggioso|coraggiosa}. Gli umani hanno inventato i paesi esattamente per questo.",
		"Mura sicure e una pancia piena a portata di mano. A un umano non serve molto di più per dire che un posto è buono.",
	},
	["race.human.rest_enter.w08.002"] = {
		"Una panca, un fuoco e l'odore della cucina di qualcun altro. La cosa più bella mai costruita dagli umani è una sala comune.",
		"Finalmente dentro. Appendere il mantello, trovare uno sgabello vicino al fuoco e lasciarsi scorrere addosso i pettegolezzi della sala.",
	},
	["race.human.rest_enter.w08.003"] = {
		"allenta una fibbia o due e lascia cadere le spalle, col sollievo semplice di un umano che ha trovato mura e vicini.",
		"rallenta, finalmente, e lascia che il rumore tranquillo degli affari altrui {g:gli|le} si posi intorno.",
		"fa ruotare le spalle e sbuffa, come un bracciante quando l'ultimo carro è al coperto.",
	},
]==])

NS:RegisterContextTexts("race:human", "itIT", "base_dialogues", [==[
	["race.human.npcd_flightmaster_bye.w08.001"] = {
		"Goditi il volo. Ti risparmia giorni di cammino, e gli umani non hanno mai giorni da buttare.",
		"Stringi la sella. Gli umani hanno sempre l'aria di chi conta le ore che ha appena risparmiato.",
	},
	["race.human.npcd_flightmaster_open.w08.001"] = {
		"Di fretta, immagino? Ogni umano che sale fin qui lo è. Monta: la bestia è più veloce di qualunque cavallo.",
		"Un posto dove andare, e presto, scommetto. Voi umani ce l'avete sempre. Su, in sella.",
	},
	["race.human.npcd_flightmaster_route.w08.001"] = {
		"Veloce, ventoso, e finito prima che tu abbia smesso di preoccupartene. Quasi tutti gli umani chiacchierano per tutto il viaggio; alla bestia non importa.",
		"Rapido, anche se un po' rumoroso. Gli umani di solito parlano dal decollo all'atterraggio: parla pure, lassù non ti sente nessuno.",
	},
	["race.human.npcd_guard_bye.w08.001"] = {
		"Vai pure. E dormi un po', da qualche parte: voi umani vi consumate.",
		"Buona strada. Riposati quando puoi: voi umani aspettate sempre di crollare.",
	},
	["race.human.npcd_guard_danger.w08.001"] = {
		"Il pericolo che vedo di più con la tua gente è la fretta. Rallenta, prima che sia la strada a fermarti per sempre.",
		"Gli umani si fanno male là fuori soprattutto per la fretta. Prenditi un'ora in più: costa meno di una tomba.",
	},
	["race.human.npcd_guard_directions.w08.001"] = {
		"Fa' come in qualunque paese umano: trova il tetto più alto e la porta più affollata, e il resto si sistema in mezzo.",
		"Cerca quel che sta più in alto e quel che profuma di pane fresco. La tua gente costruisce attorno a entrambi, e anche quasi tutti gli altri.",
		"Segna il tetto più alto che vedi, poi segui il naso fino alla cucina più vicina. Ogni strada mai tracciata dalla tua gente corre tra quei due punti.",
	},
	["race.human.npcd_guard_open.w08.001"] = {
		"Avanti, dimmi. Gli umani non fanno perdere tempo a una guardia con i convenevoli, e la cosa mi fa piacere.",
		"Parla chiaro, come fanno gli umani. Ho un turno lungo e poca pazienza, e mi sembri il tipo che capisce.",
		"Prego. Mi piace avere a che fare con gli umani: dritti al punto, e poi via.",
	},
	["race.human.npcd_innkeeper_bye.w08.001"] = {
		"Su, allora. E non spendere tutti i tuoi anni per strada: la tua gente non ne ha molti da buttare.",
		"Torna finché c'è tempo per sedersi: gli umani pensano sempre che ce ne sarà dell'altro più avanti.",
		"Vai, allora. Ma fermati ogni tanto: una vita umana passa in fretta, e la strada non ringrazia nessuno.",
	},
	["race.human.npcd_innkeeper_news.w08.001"] = {
		"Del re ancora nessuna notizia, a sentire i viaggiatori. Il reggente gli tiene caldo il trono, e ai miei tavoli si discute su chi comandi davvero.",
		"Si parla delle solite cose: il re è ancora disperso, e metà della tua gente si fida della corte mentre l'altra metà non si fida di nessuno.",
		"Chiunque passi ha un'opinione sul trono vuoto di Stormwind. Chiederei la tua, ma ne ho sentite abbastanza da riempirci un barile.",
	},
	["race.human.npcd_innkeeper_open.w08.001"] = {
		"Entra e siediti prima di crollare. Voi umani avete sempre l'aria di chi ha tre commissioni da fare e mezza giornata per farle.",
		"Siediti, mangia, poi riparti di corsa. Conosco la tua gente: non vi fermate mai a lungo, quindi facciamolo valere.",
	},
	["race.human.npcd_innkeeper_open.w08.002"] = {
		"{g:Un umano|Un'umana}. Pane e stufato, scommetto, e qualcosa da bere che non ti stenda.",
		"Fammi indovinare: qualcosa di caldo, una crosta di pane e un boccale di quella semplice. Voi umani non chiedete mai niente di più strano.",
	},
	["race.human.npcd_innkeeper_rest.w08.001"] = {
		"Un letto vero, lenzuola pulite, una porta col chiavistello. Dormi quanto ti serve, per una volta: gli umani si alzano sempre troppo presto.",
		"Prendi la stanza di sopra e non svegliarti alla prima campana. La tua gente non riposa mai quanto le servirebbe.",
	},
	["race.human.npcd_innkeeper_sit.w08.001"] = {
		"Siediti, ma siediti davvero, non stare in punta di sedia come se stessi per andartene. Gli umani lo fanno sempre.",
		"Bene. Appoggiati allo schienale, allunga le gambe. Voi umani vi sedete come se la sedia potessero richiamarla da un momento all'altro.",
	},
	["race.human.npcd_innkeeper_thanks.w08.001"] = {
		"Prego. Voi umani ringraziate tutti per tutto; ormai ci ho preso gusto.",
		"Non serve, ma lo accetto. La tua gente dice grazie come gli altri respirano.",
	},
	["race.human.npcd_merchant_bye.w08.001"] = {
		"Buoni affari. Parlane in giro: la tua gente chiacchiera più di chiunque conosca, ed è l'insegna migliore che potrei appendere.",
		"Arrivederci. Se qualcuno ti chiede dove l'hai presa, fai il mio nome a voce alta: gli umani spargono le voci più in fretta di un banditore.",
		"{g:Un umano contento|Un'umana contenta} lo racconta a dieci persone prima di cena, e io ci conto. Arrivederci!",
	},
	["race.human.npcd_merchant_news.w08.001"] = {
		"I carrettieri dicono che le strade di Westfall non sono mai state così piene di briganti. Brutte notizie per la tua gente, e per chi le vende qualcosa.",
		"La merce delle campagne umane è rincarata di nuovo: ladri mascherati sulle strade di Westfall, mi dicono. Nessuno ne è contento.",
	},
	["race.human.npcd_merchant_open.w08.001"] = {
		"Cerchi un affare, immagino. La tua gente sente l'odore di uno sconto attraverso un muro di pietra.",
		"Ah, {g:un umano|un'umana}: vorrai trattare. Avanti, ma ti avverto, con i tuoi ho fatto parecchia pratica.",
	},
	["race.human.npcd_merchant_open.w08.002"] = {
		"Hai fretta, eh? Come quasi tutti gli umani. Dimmi cosa ti serve e te lo incarto prima che cambi idea.",
		"Vai di corsa, si vede. Gli umani ci vanno sempre. Dimmi cosa vuoi e non ti trattengo.",
	},
	["race.human.npcd_merchant_thanks.w08.001"] = {
		"Grazie a te. Gli umani sono buoni clienti: decidono in fretta e tornano ancora più in fretta.",
		"E grazie a te. Il tuo popolo compra svelto, paga il giusto e ritorna: non potrei chiedere di meglio.",
	},
	["race.human.npcd_merchant_wares.w08.001"] = {
		"Un po' di tutto, che è quel che vuole la tua gente: qualcosa per la strada, qualcosa per la pentola, qualcosa per dopo.",
		"Corda, pane, filo, un coltello decente. Gli umani comprano un po' di tutto e mai proprio quel che cercavano entrando.",
	},
	["race.human.npcd_trainer_open.w08.001"] = {
		"Gli umani imparano in fretta; il difficile è non dimenticare. Facciamo in modo che questa resti.",
		"Imparerai presto, gli umani imparano sempre presto. Il mio compito è fare in modo che tu non lo perda altrettanto presto.",
	},
]==])
