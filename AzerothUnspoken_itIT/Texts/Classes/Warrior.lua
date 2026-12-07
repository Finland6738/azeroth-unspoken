-- Base texts in Italian, ADR 0063: the lines of the warrior only (a rule that asks exactly this class). One source per
-- pack, context "class:warrior": built at login only for a character of this class, let go otherwise (LANG-2). The
-- rules are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("class:warrior", "itIT", "base_combat", [==[
	["battle.warrior.01"] = {
		"Acciaio e volontà. Non mi serve altro.",
		"Scudo su, testa giù. Il resto lo fa il braccio.",
	},
	["battle.warrior.02"] = {
		"Dietro di me! Che colpiscano me per primo!",
		"State indietro, li tengo io. È il mio mestiere.",
	},
	["lowhp.15"] = {
		"Il dolore mi tiene {g:sveglio|sveglia}. Grazie per il favore.",
		"Ho ancora fiato. E finché ho fiato, colpisco.",
	},
]==])

NS:RegisterContextTexts("class:warrior", "itIT", "base_social", [==[
	["jest.warrior.01"] = {
		"La mia strategia è semplice: colpisco finché non smette di muoversi.",
		"Tattica? Ho uno scudo. Quella è la tattica.",
	},
]==])

NS:RegisterContextTexts("class:warrior", "itIT", "base_classes", [==[
	["cls.war.battle.01"] = {
		"Ho fatto la pace con la morte molto tempo fa. Ora tocca a te.",
		"La paura l'ho lasciata sul mio primo campo di battaglia. Tu te la sei portata dietro, vedo.",
	},
	["cls.war.battle.02"] = {
		"Alzate gli scudi! Il muro siamo noi!",
		"Spalla contro spalla! Chi vuole passare, passa sopra di me!",
		{ "Stretti, gente. Nessuno resta scoperto.", depth = "natural" },
	},
	["cls.war.victory.01"] = {
		"Un'altra tacca sull'elsa. Comincio a finire lo spazio.",
		"Il braccio trema solo adesso, a cose fatte. Buon segno: ha avuto il buon senso di aspettare.",
	},
	["cls.war.lowhp.01"] = {
		"Ho ancora due mani e una lama. Basta e avanza.",
		"Mi hanno già {g:dato|data} per {g:finito|finita} altre volte. Sbagliavano anche allora.",
	},
	["cls.war.muse.01"] = {
		"Un'arma non chiede mai perché. È per questo che pesa così tanto.",
		"Affilo la lama ogni sera. È più facile che chiedermi a cosa serva.",
	},
	["cls.war.lvl.01"] = {
		"Le braccia più forti, la rabbia più calma. Ecco cosa insegna la guerra.",
		"Il colpo arriva un istante prima del pensiero, ormai. Non so se esserne {g:fiero|fiera}.",
		{ "Ogni cicatrice mi ha insegnato una parola nella lingua dell'acciaio. Oggi ne so pronunciare una in più.", depth = "elevated" },
	},
	["cls.warrior.attack.001"] = {
		"Eccone un altro. Non c'è bisogno di ringraziare.",
		"E ancora! Ne ho in abbondanza!",
		"Questo era in omaggio. Il prossimo si paga.",
	},
	["cls.warrior.attack.002"] = {
		"mette tutto il proprio peso dietro il colpo.",
		"ruota sui fianchi e affonda il colpo con un grugnito.",
	},
	["cls.warrior.attack.003"] = {
		"La rabbia messa da parte non serve a niente. Spendila, tutta.",
		"La furia è al colmo. Versala prima che trabocchi da sola.",
	},
	["cls.warrior.battle.001"] = {
		"Arrivo! Pianta bene i piedi, se credi che serva!",
		"Fuori dai piedi o sotto i miei stivali: scegli in fretta!",
		"Sto passando, e non giro intorno!",
	},
	["cls.warrior.battle.002"] = {
		"Ah. Finalmente qualcosa che so fare davvero.",
		"Bene. Cominciavo ad annoiarmi di camminare.",
		"Grazie. Il braccio cominciava a irrigidirsi.",
	},
	["cls.warrior.battle.003"] = {
		"Lascia che il primo colpo arrivi. La rabbia ha bisogno di qualcosa da cui partire.",
		"Incassa, senti il calore salire, restituiscilo doppio. Semplice aritmetica.",
		"Prima il dolore, poi la furia. Non ho mai visto l'ordine invertito.",
	},
	["cls.warrior.battle.004"] = {
		"allarga i piedi e lancia un ruggito che sale da qualche parte sotto le costole.",
		"abbassa la testa e accorcia la distanza di corsa, con l'armatura che sferraglia.",
		"fa ruotare il collo una volta, aggiusta la presa ed entra senza dire una parola.",
	},
	["cls.warrior.battle.005"] = {
		"Ehi! Da questa parte! Vieni a prendere me!",
		"Guarda me! Non loro! Me!",
		"Qui, brutto muso! Sono molto più interessante io!",
	},
	["cls.warrior.battle.006"] = {
		"Non ce l'ho con te. Sto solo dove vorresti passare tu.",
		"Tra noi non c'è niente di personale. Ma io non mi sposto, quindi qualcuno dovrà farlo.",
	},
	["cls.warrior.battle.007"] = {
		"Più forte di me, eh? Bene. I forti cadono con più fracasso.",
		"Più tosto di me. D'accordo: vuol dire solo più roba da colpire.",
	},
	["cls.warrior.buff.001"] = {
		"Un po' di forza in più nelle braccia. Non chiedo da dove venga: la uso e basta.",
		"Prima di uno scontro ogni vantaggio conta. L'orgoglio è un pessimo sostituto della preparazione.",
		"Un po' più {g:pronto|pronta}, un po' più {g:saldo|salda}. Un guerriero prudente non chiede altro.",
	},
	["cls.warrior.buff.002"] = {
		"Ecco fatto. Adesso venga pure a cercarmi qualunque cosa ci sia dopo.",
		"Bene. Mi sento due volte più difficile da buttare giù.",
		"Meglio. Adesso indicatemi qualcosa da colpire.",
	},
	["cls.warrior.heal.001"] = {
		"Sa di stivale. Ma funziona a meraviglia.",
		"Amara come una sconfitta. Che poi è il punto, immagino.",
		"Tutta d'un fiato. Non pensarci, ingoia e basta.",
	},
	["cls.warrior.heal.002"] = {
		"La carne si richiude. Il braccio però ricorda il colpo, ed è la parte utile.",
		"{g:Rimesso|Rimessa} in sesto quanto basta per stare in piedi. Il mestiere non chiede altro.",
		"Torna un po' di forza. Non la spreco nel sollievo: tra poco mi servirà.",
	},
	["cls.warrior.heal.003"] = {
		"trae un lungo respiro mentre il peggio del dolore si attenua, e raddrizza di nuovo le spalle.",
		"flette due volte il braccio ferito, per saggiarlo, e borbotta qualcosa che potrebbe essere approvazione.",
		"si raddrizza piano, e il colore {g:gli|le} torna in viso.",
	},
	["cls.warrior.lowhp.001"] = {
		"Tutto qui? Ho preso colpi peggiori da un architrave basso.",
		"Sanguino, sì. {g:Battuto|Battuta}, non ancora.",
		"In ginocchio non vuol dire a terra.",
	},
	["cls.warrior.lowhp.002"] = {
		"Non mi resta che la rabbia. Per fortuna è con quella che combatto.",
		"Più mi indebolisco, più brucia forte. Vediamo chi cede prima.",
	},
	["cls.warrior.lowhp.003"] = {
		"barcolla, si regge all'arma e resta in piedi per pura testardaggine.",
		"sputa, si pulisce la bocca col dorso della mano e torna in guardia.",
	},
	["cls.warrior.muse.001"] = {
		"Fibbie, cinghie, sempre nello stesso ordine. All'ultima la stanchezza se n'è andata altrove.",
		"L'armatura va su pezzo dopo pezzo, e più o meno all'altezza dei guanti divento qualcuno di utile.",
		"Ogni volta che mi bardo lo stesso peso mi si posa sulle spalle. Camminare senza mi sembrerebbe più strano.",
	},
	["cls.warrior.muse.002"] = {
		"La rabbia entra col primo colpo che incasso ed esce quando finisce lo scontro. Ho imparato a non darle una stanza tutta sua.",
		"Pensano che la collera sia ciò che sono. È solo combustibile: la brucio e vado avanti.",
		"Ogni colpo che prendo alimenta il fuoco. Strano mestiere, farsi pagare in dolore.",
	},
	["cls.warrior.muse.003"] = {
		"Una cote e uno straccio unto. Metà del mio mestiere è impedire alle cose di arrugginire.",
		"La gente immagina la gloria. Per lo più si tratta di ricucire cinghie e togliere ammaccature dall'elmo a martellate.",
		"Vuoi sapere il segreto del mestiere? Abbi cura della tua attrezzatura, e lei avrà cura di te.",
	},
	["cls.warrior.muse.004"] = {
		"Prima i piedi, poi il braccio. Il modo in cui stai piantato a terra decide lo scontro molto prima dell'arma.",
		"Tutto comincia dalla postura. Piàntati male e nemmeno l'acciaio migliore del mondo ti salverà.",
		"Chi ti insegna a stare in guardia ti insegna tutto. Il resto sono dettagli.",
	},
	["cls.warrior.muse.005"] = {
		"Stare davanti è la parte facile. Quella difficile è ricordare le volte in cui sono {g:arrivato|arrivata} un passo in ritardo.",
		"Puoi tenere una linea per un'ora e perdere qualcuno in un battito di ciglia. Uno scudo copre fin dove può.",
		"I colpi presi al posto degli altri non li conto nemmeno. Sono quelli che non ho saputo prendere a tenere il conto di me.",
	},
	["cls.warrior.muse.006"] = {
		"fa ruotare le spalle finché una giuntura non scrocchia, poi saggia il filo dell'arma con l'unghia del pollice.",
		"muove un braccio indolenzito in cerchi lenti, come si scalda un vecchio cardine prima di fidarsene.",
		"stringe una cinghia dell'armatura, aggrotta la fronte e la allenta di nuovo di un buco esatto.",
	},
	["cls.warrior.muse.007"] = {
		"In ogni carica c'è un istante in cui il terreno smette di contare. Credo di vivere per quell'istante, e non ne vado {g:fiero|fiera}.",
		"La corsa verso il nemico è la parte più bella. Dopo, è solo lavoro.",
		"Accorciare la distanza: tutta l'arte sta lì. Il resto è ciò che succede quando arrivi.",
	},
	["cls.warrior.muse.008"] = {
		"Qualcuno deve essere la prima cosa che il nemico colpisce. Mi sono {g:offerto|offerta} tanto tempo fa.",
		"Mettetemi dove è peggio. Non è coraggio, è solo il posto in cui servo di più.",
		"Non sono {g:coraggioso|coraggiosa}. Sono solo {g:fatto|fatta} per mettermi in mezzo.",
	},
	["cls.warrior.muse.009"] = {
		"Ogni livido ha una storia. Quasi tutte finiscono con «e poi mi sono {g:rialzato|rialzata}».",
		"Il mio corpo tiene un diario a lividi. Gialli quelli della settimana scorsa, viola gli ultimi arrivati.",
		"Non ricordo quale scontro mi abbia lasciato questo dolore alla spalla. I candidati sono troppi.",
	},
	["cls.warrior.muse.010"] = {
		"Prima dei regni c'era qualcuno alla porta con un'arma in mano. È a quel mestiere che appartengo: più vecchio di qualunque stendardo.",
		"Gli stendardi cambiano, le canzoni pure. Chi sta tra il pericolo e il focolare resta sempre lo stesso.",
		"Il primo guerriero non era un eroe. Era solo qualcuno che non scappò quando scapparono tutti gli altri.",
	},
	["cls.warrior.quest_complete.001"] = {
		"Fatto, come promesso. Io le cose non le lascio a metà.",
		"Ecco. Finito per bene, non è rimasto in piedi niente che non dovesse.",
		"Avevo detto che sarei {g:arrivato|arrivata} fino in fondo. Ci sono {g:arrivato|arrivata}.",
	},
	["cls.warrior.quest_complete.002"] = {
		"Cercavano un braccio forte e una testa dura. Per una volta rispondevo alla descrizione alla perfezione.",
		"Tanti incarichi affidati a un guerriero si riducono a «vai e colpisci quello». Non mi lamento.",
		"Qualcuno aveva un problema da sistemare, e io i problemi li sistemo. Mestiere semplice.",
	},
	["cls.warrior.quest_complete.003"] = {
		"annuisce una volta, la faccenda chiusa, e per abitudine controlla il filo dell'arma.",
		"stringe una fibbia e fa ruotare le spalle, come se il lavoro fosse finito solo a metà.",
		"lascia scendere le spalle di un dito, il massimo che si concede in fatto di festeggiamenti.",
	},
	["cls.warrior.quest_progress.001"] = {
		"Un pezzo è fatto. Il resto cadrà allo stesso modo: dritto attraverso.",
		"Ecco una parte. Continua a menare colpi.",
	},
	["cls.warrior.rezother.001"] = {
		"Su, piano. Per una volta lo scontro può aspettarti.",
		"Respira. Così. Chi cade sotto la mia guardia non resta a terra.",
		"In piedi. Ti ho tenuto il posto nella fila.",
	},
	["cls.warrior.threat.001"] = {
		"Girati e vattene. Io non faccio discorsi: faccio esempi.",
		"Vedi questo braccio? Non ha mai perso una discussione.",
		"Vattene ora, finché le gambe ti obbediscono ancora.",
	},
	["cls.warrior.threat.002"] = {
		"Sono {g:stanco|stanca}, {g:indolenzito|indolenzita} e di pessimo umore. Ti prego, dammi un motivo.",
		"Un'altra parola e questa smette di essere una conversazione educata.",
	},
	["cls.warrior.victory.001"] = {
		"Bene. Il prossimo? No, prima dammi un attimo.",
		"Fatto. Qualcuno mi ricordi perché mi piace tanto.",
		"E anche questa è andata. Dunque, dove stavo andando prima che cominciasse?",
	},
	["cls.warrior.victory.002"] = {
		"La rabbia defluisce e mi lascia ciò che nascondeva: ogni colpo che ho preso.",
		"Adesso si ritira, e il dolore arriva dietro, come la marea.",
		"Finché dura la furia non fa male niente. Il conto arriva sempre dopo.",
	},
	["cls.warrior.victory.003"] = {
		"abbassa l'arma piano, come se non si fidasse ancora del silenzio.",
		"pianta l'arma a terra e ci si appoggia per un lungo respiro.",
		"pulisce il filo con uno straccio, lo controlla, e lo ripassa ancora.",
	},
	["cls.warrior.victory.004"] = {
		"Nemmeno un passo indietro. Così si fa.",
		"Ho tenuto la posizione. E la posizione è ancora mia.",
		"Sono arrivati con forza. Io ho tenuto con più forza.",
	},
	["cls.warrior.victory.005"] = {
		"Io sono in piedi e il nemico no. Entrambe le cose sono vere, ma solo una mi lascia in pace.",
		"Un altro che non si rialzerà. Una volta ci pensavo di più. Non so se sia un progresso.",
	},
	["cls.warrior.victory.006"] = {
		"Fammi contare le ammaccature. Prima quelle dell'armatura, poi le mie.",
		"Neanche un graffio. Be', non molti. Meno di quanti ne meritasse quello scontro.",
	},
	["cls.warrior.victory.007"] = {
		"Bello scontro. Onesto, duro, finito. Ci sono modi peggiori di spendere le forze.",
		"Dopo uno scontro così qualcosa dentro di me canta, e ho smesso di dirgli di tacere.",
		"Duro e leale. Preferisco uno scontro così a un letto morbido, sempre.",
	},
	["cls.warrior.victory.008"] = {
		"Prima l'attrezzatura, poi le ferite, poi la strada. In quest'ordine.",
		"Prima il filo, poi le cinghie, e io in fondo alla lista. Vecchia abitudine.",
		"Pulisci l'arma prima di riporla. È la prima cosa che ti insegnano.",
	},
	["cls.warrior.buff.w02.01"] = {
		"fa ruotare le spalle una volta, come per sistemarci sopra un peso nuovo, e stringe meglio l'impugnatura.",
		"allarga la posizione di un palmo e saggia l'equilibrio dell'arma, più {g:pronto|pronta} di un attimo fa.",
	},
	["cls.warrior.heal.w02.01"] = {
		"Toppa messa. La cicatrice nuova si unirà alle altre: hanno parecchio da raccontarsi.",
		"Bene. Adesso posso andare a guadagnarmi la prossima.",
	},
	["cls.warrior.attack.w05.001"] = {
		"Ecco! Lo senti nelle ginocchia?",
		"Questo lo sentirai domani. Se ce l'hai, un domani.",
		"L'hai sentito fino ai piedi, vero?",
	},
	["cls.warrior.attack.w05.002"] = {
		"Occhio alla parte pesante. No, davvero, occhio.",
		"Quella, per la cronaca, è la parte pesante. L'hai trovata.",
	},
	["cls.warrior.attack.w05.003"] = {
		"ruota sul piede arretrato e fa girare l'arma in un arco corto e brutale.",
		"avanza di mezzo passo e colpisce da vicino, senza spazio per caricare.",
		"trasforma lo slancio dell'ultimo colpo direttamente nel successivo, senza mai fermarsi del tutto.",
	},
	["cls.warrior.attack.w05.004"] = {
		"Non ammirarlo. Rientra, guardia, il prossimo.",
		"Colpisci e torna in guardia. Chi resta a guardare il proprio colpo andare a segno viene colpito mentre guarda.",
		"A segno. Dimenticalo subito. Guardia.",
	},
	["cls.warrior.attack.w05.005"] = {
		"Senti? È il rumore di questa lotta che gira dalla mia parte!",
		"Abbastanza forte? Bene. L'hanno sentito tutti, anche tu.",
	},
	["cls.warrior.attack.w05.006"] = {
		"riempie i polmoni e lascia andare il grido, un suono con un filo tagliente come quello dell'arma.",
		"getta indietro la testa e grida, e l'urlo arriva più lontano di quanto sembri possibile.",
	},
	["cls.warrior.attack.w05.007"] = {
		"No, no. Me. Ce l'hai con me.",
		"Gli occhi qui. Qualunque cosa abbiano fatto loro, io ho fatto di peggio.",
	},
	["cls.warrior.attack.w05.008"] = {
		"Smettila di dimenarti e prenditelo!",
		"Non muoverti! Funziona meglio se non ti muovi!",
	},
	["cls.warrior.attack.w05.009"] = {
		"Ogni colpo che va a segno nutre il successivo. Non spezzare la catena.",
		"Colpisci, e il calore sale. Colpisci ancora, e sale di più. Non lasciarlo raffreddare.",
		"Ogni colpo attizza il fuoco. Non dargli il tempo di calmarsi.",
	},
	["cls.warrior.attack.w05.010"] = {
		"Questa è la mia risposta a quasi tutte le domande.",
		"Te lo spiegherei, ma così si fa prima.",
	},
	["cls.warrior.attack.w05.011"] = {
		"grugnisce per lo sforzo e mette il colpo successivo esattamente dove era arrivato l'ultimo.",
		"martella lo stesso punto più e più volte, come per scavare un solco nella guardia del nemico.",
	},
	["cls.warrior.battle.w05.001"] = {
		"Ogni fibbia è chiusa. Dovrai trovare un'altra via per entrare.",
		"Cinghie, lacci e fibbie: tutto a posto. Bussa quanto vuoi.",
		"Ho stretto ogni cinghia due volte. Avanti, cerca quella che mi è sfuggita.",
	},
	["cls.warrior.battle.w05.002"] = {
		"Niente trucchi da parte mia. Vedrai arrivare ogni colpo, e non ti servirà a niente.",
		"Io non fingo. Non ne ho bisogno. Lo vedrai arrivare e non lo fermerai lo stesso.",
		"Qui non c'è niente di nascosto. Dritto su di te, nel modo più semplice che conosco.",
	},
	["cls.warrior.battle.w05.003"] = {
		"I fianchi, non le mani. Quello che muove i fianchi è quello che sta per colpirmi.",
		"Bada alle spalle. Una spalla si abbassa un attimo prima di qualunque fendente.",
	},
	["cls.warrior.battle.w05.004"] = {
		"Ah, perfetto. Avevo appena finito di oliare tutto.",
		"Splendido. Cinghie nuove, filo pulito, e arrivi tu a rovinarmi entrambi.",
		"Naturale. Proprio il giorno che avevo lucidato ogni cosa.",
	},
	["cls.warrior.battle.w05.005"] = {
		"scarica il peso sui talloni, e l'armatura si assesta con un unico tintinnio sordo.",
		"si abbassa di un palmo, e ogni piastra e cinghia che porta addosso tace all'improvviso.",
	},
	["cls.warrior.battle.w05.006"] = {
		"stringe un guanto coi denti e riprende l'arma a piena presa.",
		"si sputa nel palmo, lo strofina sull'impugnatura e avanza.",
	},
	["cls.warrior.battle.w05.007"] = {
		"Qui la porta sono io. Le porte non si aprono perché lo chiedi.",
		"Considerami una porta. Pesante, sprangata e di pessimo umore.",
		"Vuoi passare? La porta sono io, e sono chiusa a chiave.",
	},
	["cls.warrior.battle.w05.008"] = {
		"Ho il sangue in subbuglio e non ho ancora menato un colpo. Dovrebbe preoccuparti.",
		"Mi sto già scaldando. Al terzo colpo rimpiangerai di non avermi {g:lasciato|lasciata} in pace.",
	},
	["cls.warrior.battle.w05.009"] = {
		"Freddo nella pancia prima del primo colpo. Non arriva mai vivo al secondo.",
		"Un brivido sotto le costole, ogni volta. Il primo colpo serio lo caccia sempre via.",
	},
	["cls.warrior.battle.w05.010"] = {
		"Porto mezza fucina sulla schiena. Il minimo che puoi fare è valerne il peso.",
		"Tutto questo ferro addosso, e mi tocchi tu? Vedi almeno di valere la fatica di portarlo.",
	},
	["cls.warrior.battle.w05.011"] = {
		"Buon terreno. Solido, piano, mio. A te resta quel che avanza.",
		"Questo terreno mi piace. Me lo tengo. Prova a prendertelo.",
		"Sotto i piedi tiene. È tutto quello che chiedo a un posto.",
	},
	["cls.warrior.battle.w05.012"] = {
		"Gomito dentro, mento giù, la guardia non si abbassa dopo il colpo. Gomito dentro. Mento giù.",
		"Tutto quello che ha detto l'istruttore, in una volta, nell'ordine sbagliato. Tieni su la guardia, e basta.",
		"Piedi larghi. No, di più. La voce dell'istruttore mi rimbomba in testa più forte della lotta.",
	},
	["cls.warrior.battle.w05.013"] = {
		"Queste braccia l'hanno fatto mille volte. Non serve che sia io a spiegargli come.",
		"Il mio corpo conosce questa lotta meglio di me. Io cerco solo di stargli dietro.",
	},
	["cls.warrior.battle.w05.014"] = {
		"Lasciate che guardino me. Voi pensate alla parte dolorosa.",
		"Tengo io i loro occhi. Voi colpite dove non guardano.",
		"Tutti gli sguardi su di me, ci penso io. Gli altri, che ogni colpo conti.",
	},
	["cls.warrior.battle.w05.015"] = {
		"Restate dietro di me, a un passo. Se riuscite a vederli in faccia, siete troppo avanti.",
		"Nessuno oltrepassa la mia spalla. Dietro c'è riparo; davanti, diventate un problema mio.",
	},
	["cls.warrior.battle.w05.016"] = {
		"Ti hanno già ucciso una volta. Io sono qui solo per renderlo definitivo.",
		"Sottoterra e di nuovo in piedi. C'è chi proprio non sa quando smettere.",
	},
	["cls.warrior.battle.w05.017"] = {
		"Denti contro ferro. So bene quale cede per primo.",
		"Mordi pure l'armatura, se vuoi. Sa d'olio e di sudore vecchio.",
	},
	["cls.warrior.battle.w05.018"] = {
		"Qualcuno ti ha messo quell'arma in mano e ti ha insegnato a usarla. Ti ha insegnato anche a non perderla?",
		"Si vede che ti hanno addestrato. Anche me. Solo che il mio addestramento era più cattivo.",
	},
	["cls.warrior.battle.w05.019"] = {
		"Là dentro non c'è niente che sanguini o si stanchi. Allora continuo a colpire finché là dentro non resta niente.",
		"Non sussulta e non si stanca. Nemmeno io, se posso evitarlo.",
	},
	["cls.warrior.battle.w05.020"] = {
		"Piastre e ribattini, come me. Vediamo di chi saltano per primi.",
		"Ferro contro ferro. Almeno capirai cosa ti sto facendo.",
	},
	["cls.warrior.battle.w05.021"] = {
		"Un colpo così grosso lascia un buco altrettanto grosso. Io starò lì dentro.",
		"Braccia enormi, ritorno lento. Io abito nello spazio tra un tuo colpo e l'altro.",
	},
	["cls.warrior.battle.w05.022"] = {
		"Le scaglie sono un'armatura, e di armature me ne intendo più di chiunque.",
		"Anche tu porti la corazza addosso, eh. Cerchiamone le giunture.",
	},
	["cls.warrior.battle.w05.023"] = {
		"Qualunque fuoco ti abbia fatto, il ferro semplice lo taglia ancora.",
		"Non conosco il tuo nome né il tuo padrone. Mi basta sapere dove colpire.",
	},
	["cls.warrior.battle.w05.024"] = {
		"Allora, siamo onesti: sarà una faccenda rumorosa.",
		"Meglio avvisarti: lavoro in modo tutt'altro che silenzioso.",
		"Preparati. Non al colpo: al baccano.",
	},
	["cls.warrior.battle.w05.025"] = {
		"Ecco. Il rumore dentro tace e tutto diventa semplice. Mi era mancato.",
		"È l'unico posto in cui non c'è niente da spiegare. Avvicinati e lavora.",
	},
	["cls.warrior.battle.w05.026"] = {
		"Presa salda e testa sgombra. È così che dev'essere.",
		"Tutto il peso dietro e niente fronzoli. Arriva.",
		"Mano stretta, mente lucida, niente di elaborato. Cominciamo.",
	},
	["cls.warrior.battle.w05.027"] = {
		"volge verso il nemico la spalla corazzata, come fa chi si aspetta un colpo e ha smesso di farci caso.",
		"inclina il corpo perché la parte più spessa dell'armatura sia rivolta al nemico, poi fa il primo passo.",
	},
	["cls.warrior.battle.w05.028"] = {
		"batte due volte l'arma contro la propria armatura, un rintocco secco come chi bussa a una porta.",
		"sbatte l'arma contro l'armatura, una volta, forte, e accenna un sorriso a quel suono.",
	},
	["cls.warrior.battle.w05.029"] = {
		"Mi avevano detto che questo mestiere tempra il carattere. Andiamo a temprarne un po'.",
		"Qualcuno mi aveva giurato che il mestiere era soprattutto marciare. Mentiva.",
	},
	["cls.warrior.battle.w05.030"] = {
		"Qualunque cosa tu sia, non era nei tuoi piani. Nemmeno nei miei.",
		"Nessuno di noi due ha scelto questa strada. Uno solo arriverà in fondo.",
	},
	["cls.warrior.battle.w05.031"] = {
		"Dammi qualcosa da ricordare. Sono {g:stanco|stanca} di lotte che finiscono prima di cominciare.",
		"Spero che tu sappia il fatto tuo. Quelli facili non mi insegnano niente.",
	},
	["cls.warrior.battle.w05.032"] = {
		"Fuori portata sono solo qualcuno in armatura. A portata, sono tutto il problema. Entra a portata.",
		"Lo spazio tra noi non è di nessuno. Prendilo prima che lo faccia l'altro.",
	},
	["cls.warrior.battle.w05.033"] = {
		"Se siete in tanti, stringetevi pure. Ho imparato cosa fare con la ressa.",
		"Altri là dietro? Fatevi sotto tutti. Giro su me stesso più in fretta di quanto sembri.",
	},
	["cls.warrior.battle.w05.034"] = {
		"Prima logoralo. Il colpo di grazia funziona solo quando l'altro non ne può più.",
		"Pazienza. Togligli le forze, poi chiudila con un solo colpo quando vacilla.",
	},
	["cls.warrior.battle.w05.035"] = {
		"Ho fatto parecchia pratica. Stai per scoprire quanta.",
		"Tante strade alle spalle, e parecchie sono finite con una lotta come questa.",
	},
	["cls.warrior.battle.w05.036"] = {
		"Questo non è uno qualunque. Guardia alta, piedi onesti, niente sbruffonate.",
		"Ecco un avversario come si deve. Qui nessuno si distrae, io per {g:primo|prima}.",
	},
	["cls.warrior.battle.w05.037"] = {
		"Te la stai prendendo con qualcuno troppo grosso per te, e io peso parecchio. Ultima occasione per scappare.",
		"Girati e vattene. Non sarà una lotta alla pari, e non sarò io a farne le spese.",
	},
	["cls.warrior.battle.w05.038"] = {
		"{target}. Non muoverti e sarà più rapido per entrambi.",
		"{target}, eh? Cercherò di ricordarmelo, per quando lo racconterò.",
	},
	["cls.warrior.battle.w05.039"] = {
		"Ah, ecco il lavoro. Cominciavo a pensare di averla affilata per niente.",
		"Bene. Mi seccherebbe che tutto quell'allenamento andasse sprecato.",
	},
	["cls.warrior.battle.w05.040"] = {
		"scopre i denti in qualcosa che non è proprio un sorriso e passa l'arma nella mano più forte.",
		"sorride, un sorriso breve e duro, e si mette in guardia come davanti a un vecchio rivale.",
	},
	["cls.warrior.battle.w05.041"] = {
		"Piedi pesanti, mani leggere. L'armatura si porta da sola, se la lascio fare.",
		"Il peso va nelle gambe, non nelle spalle. Le spalle servono a menare colpi.",
	},
	["cls.warrior.battle.w05.042"] = {
		"Uno di noi deve cedere terreno. Io, a cedere, non ho mai imparato.",
		"Qualcuno dovrà fare un passo indietro. Posso già dirti che non sarò io.",
		"Il terreno qualcuno dovrà pur cederlo. Cercalo altrove.",
	},
	["cls.warrior.battle.w05.043"] = {
		"Sbrighiamoci. Comunque vada, dopo l'equipaggiamento va oliato.",
		"Alla svelta, se non ti spiace. Comunque vada, dopo avrò cinghie da ricucire.",
	},
	["cls.warrior.battle.w05.044"] = {
		"Parla pure quanto vuoi. Io rispondo con questa.",
		"Qualunque cosa tu stia urlando, non la capisco. Io parlo questa lingua qui.",
	},
	["cls.warrior.battle.w05.045"] = {
		"controlla la posizione dei piedi, ne arretra uno di un soffio, e solo allora alza l'arma.",
		"assesta la posizione con la cura di chi getta le fondamenta di una casa.",
	},
	["cls.warrior.battle.w05.046"] = {
		"Ricordate tutti il piano? Bene. Entro io davanti, e il piano è quello.",
		"Il piano è questo: le prendo io, voi no. Domande? Non c'è tempo.",
	},
	["cls.warrior.battle.w05.047"] = {
		"Spalle sciolte, presa salda, pazienza corta. Si comincia.",
		"Braccio sciolto, presa stretta, miccia corta. Hai scelto il momento sbagliato.",
	},
	["cls.warrior.battle.w05.048"] = {
		"Ogni esercizio nel cortile era per questo momento. Non sprecarne nemmeno uno.",
		"Tutte quelle ore a menar colpi contro un palo. Il palo non rispondeva. Questo sì.",
	},
	["cls.warrior.battle.w05.049"] = {
		"Ci metto un po' a partire, e di più a fermarmi. Vedrai.",
		"Difficile da smuovere, ancora più difficile da deviare. Stai per scoprire entrambe le cose.",
	},
	["cls.warrior.battle.w05.050"] = {
		"Un istruttore, se mi vedesse impugnare così, farebbe una smorfia. Ormai è tardi.",
		"Il mio istruttore avrebbe da ridire su questo appoggio. Per fortuna non è qui.",
	},
	["cls.warrior.battle.w05.051"] = {
		"Tieni pure la posizione, se vuoi. Tra poco te la porto via.",
		"Mettiti bene in guardia. Non servirà, ma almeno farai bella figura.",
	},
	["cls.warrior.battle.w05.052"] = {
		"Questo è il lavoro. Niente discorsi. Facciamolo come si deve.",
		"Lavoro semplice, allora. Lo farò come mi hanno insegnato: per bene.",
	},
	["cls.warrior.battle.w05.053"] = {
		"lancia un grido di guerra breve come un latrato, più segnale che minaccia, e gli va dietro.",
		"grida una volta, una sola sillaba secca, ed è già in movimento prima che il suono si spenga.",
	},
	["cls.warrior.battle.w05.054"] = {
		"Il calore parte dalle mani e sale. Quando arriverà alla testa avrò smesso di pensare. Bene.",
		"Caldo nelle dita, poi nelle braccia. Tra poco in me non resterà spazio per i dubbi.",
	},
	["cls.warrior.battle.w05.055"] = {
		"Questo sì che è lavoro onesto. Niente registri, niente chiacchiere, solo io e te.",
		"Questa parte mi piace. Tutto è semplice: tu, io, e chi resta in piedi alla fine.",
	},
	["cls.warrior.buff.w05.001"] = {
		"Qualcosa di caldo scende lungo le braccia e si posa nelle mani. Lo restituirò con gli interessi.",
		"Un calore nuovo sotto la pelle. So benissimo dove spenderlo.",
		"Il calore sale dal petto alle spalle. Le braccia sapranno che farne.",
	},
	["cls.warrior.buff.w05.002"] = {
		"Oh. Formicola. Un bel formicolio.",
		"Questo ha una bella spinta. Mi piace.",
		"Ah, che bella sensazione. Chi vuole metterla alla prova?",
	},
	["cls.warrior.buff.w05.003"] = {
		"inspira a fondo e sembra crescere di una taglia, come uno stendardo quando lo prende il vento.",
		"alza il mento, una saldezza nuova nella linea della mascella.",
	},
	["cls.warrior.buff.w05.004"] = {
		"Non so quanto dura. Faccio conto che duri poco, e mi sbrigo.",
		"La forza che arriva così facile se ne va altrettanto facile. Va usata, non ammirata.",
	},
	["cls.warrior.buff.w05.005"] = {
		"Adesso sì che è uno scontro equo. Per me.",
		"Ecco fatto. Adesso sono guai tuoi.",
		"Questo cambia le cose. Non per te.",
	},
	["cls.warrior.buff.w05.006"] = {
		"L'armatura sembra più leggera, anche se so che non lo è. Con la sensazione non discuto.",
		"Stesso metallo, stesse cinghie. Solo che adesso mi sta meglio addosso, come se avesse deciso che siamo dalla stessa parte.",
	},
	["cls.warrior.buff.w05.007"] = {
		"scopre i denti in qualcosa che non è proprio un sorriso, mentre la forza nuova fa presa.",
		"stringe l'arma fino a sbiancarsi le nocche, impaziente di spendere la forza fresca.",
	},
	["cls.warrior.buff.w05.008"] = {
		"Fa bene. Non aspettarti che lo ripeta.",
		"Va bene. Sì. Utile. Andiamo avanti.",
		"Niente male. Proprio niente male. Bene, basta così.",
	},
	["cls.warrior.buff.w05.009"] = {
		"I maestri lo ripetevano sempre: ogni vantaggio che ti offrono prendilo, e ringrazialo solo dopo.",
		"Il vecchio esercizio: sentila, fidati, dimenticala. Il corpo se la ricorda da solo.",
	},
	["cls.warrior.buff.w05.010"] = {
		"Bene. Vediamo a cosa serve.",
		"Bene. Non sprechiamolo qui impalati.",
		"Può bastare. Andiamo a usarlo.",
	},
	["cls.warrior.buff.w05.011"] = {
		"Svanirà, come tutto ciò che arriva di fretta. Meglio essere più {g:rapido|rapida} di lei.",
		"Per un po' sono più di quello che sono. Poi tornerò me {g:stesso|stessa}, e dovrà bastare.",
	},
	["cls.warrior.buff.w05.012"] = {
		"fa un saltello sulle punte, per saggiare la molla nuova nelle gambe.",
		"fa compiere all'arma un arco pigro nell'aria, solo per sentire quanto è diventata più facile.",
		"si alza sulle punte e torna giù, sogghignando per la poca fatica che ci vuole.",
	},
	["cls.warrior.buff.w05.013"] = {
		"Ho ritrovato il fiato. Tutti dietro di me.",
		"Gambe fresche, braccia fresche. Io sto davanti, voi badate ai lati.",
	},
	["cls.warrior.buff.w05.014"] = {
		"La rabbia si sveglia prima, adesso. Bene: stava tenendo il broncio.",
		"Ecco la scintilla nel sangue. La rabbia ha di che accendersi.",
		"Il sangue scorre più caldo. La rabbia adesso ha dove andare.",
	},
	["cls.warrior.buff.w05.015"] = {
		"Se durasse, non mi toglierei mai l'armatura.",
		"Posso tenerlo? No? Valeva la pena chiedere.",
		"Potrei abituarmici. Ed è proprio per questo che non lo farò.",
	},
	["cls.warrior.buff.w05.016"] = {
		"fa scrocchiare il collo da un lato, poi dall'altro, ogni giuntura di colpo sicura del proprio compito.",
		"fa un respiro lento, poi un altro, e lascia che la forza nuova scenda fino alle gambe.",
	},
	["cls.warrior.buff.w05.017"] = {
		"Una spinta così accorcia la strada. Non la rende corta: più corta.",
		"Da sola è poca cosa. In una lunga marcia è la differenza tra camminare e trascinarsi.",
		"Una piccola spinta. Di quelle che trasformano un «quasi» in un «basta».",
	},
	["cls.warrior.buff.w05.018"] = {
		"Oh, così va meglio. Non muoverti, ho qualcosa per te.",
		"Ah! Lo senti? No, tu no. Io sì.",
	},
	["cls.warrior.buff.w05.019"] = {
		"I muscoli che un attimo fa si lamentavano adesso stanno zitti e attenti.",
		"La presa si stringe senza che glielo chieda. Le mani lo sanno sempre per prime.",
		"Tutto si tende e si affila, come una cinghia stretta di un buco.",
	},
	["cls.warrior.buff.w05.020"] = {
		"Bene. Qualunque cosa arrivi, deve passare prima da me.",
		"{g:Pronto|Pronta}. I piedi ben piantati e le braccia disposte.",
	},
	["cls.warrior.buff.w05.021"] = {
		"grugnisce in segno d'approvazione, come si fa davanti a uno stivale ben fatto.",
		"fa un breve cenno soddisfatto, come se un attrezzo fosse stato affilato a dovere.",
		"flette i polsi, {g:soddisfatto|soddisfatta}, come chi prova un guanto che finalmente calza.",
	},
	["cls.warrior.buff.w05.022"] = {
		"Sangue in movimento e testa lucida. Coppia rara: ne approfitto.",
		"Caldo nelle braccia, freddo nella testa. Proprio come lo volevano i maestri.",
	},
	["cls.warrior.farewell.w05.001"] = {
		"Io vado. Tieni alta la guardia.",
		"Addio. Se si arriva alle mani, mettiti dietro qualcuno in armatura.",
		"Parto. Guarda bene dove cammini.",
	},
	["cls.warrior.greet.w05.001"] = {
		"Salute. Occhio ai gomiti: quest'armatura occupa spazio.",
		"Salve. Non badare alle ammaccature: me le sono guadagnate.",
	},
	["cls.warrior.greet.w05.002"] = {
		"Ciao. Se ti serve un braccio forte, sai dov'è.",
		"Buongiorno a te. L'arma è abbassata, per ora.",
	},
	["cls.warrior.heal.w05.001"] = {
		"Il dolore passa da acuto a sordo. Quello sordo lo posso portare per ore.",
		"Il peggio si ritira. Resta un male con cui si può ancora camminare.",
		"La fitta diventa un dolore qualunque. Con quelli qualunque so lavorare.",
	},
	["cls.warrior.heal.w05.002"] = {
		"Come {g:nuovo|nuova}. Be', come la settimana scorsa.",
		"Non proprio {g:nuovo|nuova}, ma si usa ancora. Come il resto della mia attrezzatura.",
		"Torno utile. È l'unico voto che mi interessa.",
	},
	["cls.warrior.heal.w05.003"] = {
		"apre e chiude le dita sull'impugnatura finché non rispondono di nuovo come si deve.",
		"sposta il peso da un piede all'altro, saggiando, e non trova niente che ceda.",
		"fa compiere un giro intero alla spalla rigida, poi un altro, e annuisce al risultato.",
	},
	["cls.warrior.heal.w05.004"] = {
		"Di nuovo in sesto. Il corpo continua a perdonarmi. Prima o poi smetterà, e non avrò di che lamentarmi.",
		"Ogni volta che si richiude penso: il corpo è un creditore paziente. Non infinito.",
	},
	["cls.warrior.heal.w05.005"] = {
		"Così va meglio. Allora, dov'eravamo?",
		"Rifornimento fatto. Forza: secondo round.",
	},
	["cls.warrior.heal.w05.006"] = {
		"Ora che lo scontro è finito, ogni livido vuole dire la sua. Questo ne zittisce quasi tutti.",
		"Il male arriva dopo, sempre. Ed è dopo che si guarisce, se lo lascio fare.",
		"Lo scontro si è preso il suo. Questo ne restituisce un po'.",
	},
	["cls.warrior.heal.w05.007"] = {
		"Ah. Mi tornano a rispondere le dita dei piedi.",
		"Splendido. Riesco ad alzare il braccio sopra la spalla. Piccole gioie.",
		"Respiro di nuovo col naso. Una vita da gran signori.",
	},
	["cls.warrior.heal.w05.008"] = {
		"Sotto l'armatura qualcosa si ricuce. L'armatura ha retto i colpi: ora tocca a me raggiungerla.",
		"Il metallo ha tenuto, la carne no. Adesso la carne recupera.",
	},
	["cls.warrior.heal.w05.009"] = {
		"fa ruotare il collo finché qualcosa scrocchia, e ha molto meno l'aria di chi va portato via in barella.",
		"soffia fuori l'aria fra i denti mentre il dolore allenta la presa.",
		"espira piano, e la smorfia sul viso si scioglie in qualcosa di più simile a un cipiglio.",
	},
	["cls.warrior.heal.w05.010"] = {
		"Accetto volentieri. Cominciavo ad affezionarmi a quella zoppia, ma accetto.",
		"Va bene, va bene. Smetto di appoggiarmi a tutto quello che trovo.",
	},
	["cls.warrior.heal.w05.011"] = {
		"Il fiato torna giù in fondo al petto. Avevo scordato che abitasse lì.",
		"Le costole smettono di protestare a ogni respiro. Bene: l'aria mi serve per menare colpi.",
		"Ogni respiro adesso arriva fino in fondo, senza intoppi.",
	},
	["cls.warrior.heal.w05.012"] = {
		"Bene. Le braccia funzionano, le gambe pure. Il resto sono dettagli.",
		"Braccia, gambe, occhi. Tutti presenti. Andiamo avanti.",
		"Ginocchia salde, mani ferme, occhi a fuoco. Si può tornare a lavorare.",
	},
	["cls.warrior.heal.w05.013"] = {
		"Un po' più lontano dal bordo. Un momento fa lo vedevo bene. Avrei preferito di no.",
		"C'è mancato più di quanto mi piaccia ammettere. Il calore che torna ha il sapore di una grazia.",
	},
	["cls.warrior.heal.w05.014"] = {
		"Basta rattoppi. La strada non si fa da sola.",
		"Va bene così. Andiamo, prima che mi irrigidisca.",
	},
	["cls.warrior.heal.w05.015"] = {
		"si raddrizza sotto la forza nuova e torna avanti, come se gli ultimi colpi fossero stati un problema di qualcun altro.",
		"scaccia la nebbia dagli occhi con un battito di palpebre e torna a fronteggiare lo scontro.",
	},
	["cls.warrior.heal.w05.016"] = {
		"I maestri lo dicono: capisci cosa ti dice ogni ferita, poi lasciala andare. Questa diceva: spostati prima.",
		"Ogni ferita è una lezione con la risposta già scritta. Questa dice: guarda il lato sinistro.",
	},
	["cls.warrior.heal.w05.017"] = {
		"Odora di fosso e va giù come ghiaia. Alla salute lo stesso.",
		"Ogni fiala di questa roba è peggio della precedente. Vuol dire che funziona.",
		"Chi le distilla odia chi le beve. Ci sta.",
	},
	["cls.warrior.heal.w05.018"] = {
		"Il cuore passa dal galoppo al passo di marcia. È l'andatura con cui combatto meglio.",
		"Il battito smette di martellarmi nelle orecchie. Torno a sentire quello che ho intorno, e a pensare.",
	},
	["cls.warrior.heal.w05.019"] = {
		"Ti tocca ricominciare da capo. Peccato, tutta quella fatica.",
		"Tutto quel lavoro, cancellato. Impegnati di più.",
		"Di nuovo al punto di partenza. Te ne servirà molto di più.",
	},
	["cls.warrior.heal.w05.020"] = {
		"allenta una cinghia, controlla l'ammaccatura sotto, e la richiude con un grugnito soddisfatto.",
		"passa una mano sui lividi peggiori sotto l'armatura e li trova già meno vivi.",
	},
	["cls.warrior.heal.w05.021"] = {
		"Strano come il mondo sembri più gentile appena si smette di sanguinare.",
		"Buffo. Attorno non è cambiato niente, ma tutto sembra più ragionevole senza un buco addosso.",
		"L'aria ha un altro sapore con le ferite chiuse. Non l'avrei mai detto.",
	},
	["cls.warrior.heal.w05.022"] = {
		"Bene. Torno davanti: tutti dietro di me.",
		"Ecco, sono di nuovo in forma. Guardate me, non loro.",
	},
	["cls.warrior.heal.w05.023"] = {
		"Il corpo è l'unico attrezzo che nessun fabbro può sostituirmi. Ogni tanto vale la pena curarlo.",
		"Una lama si riforgia, uno scudo si ricompra. Questo corpo è l'unico pezzo dell'equipaggiamento che ho una volta sola.",
		"L'armaiolo aggiusta il metallo. Per la carne bisogna aspettare, come tutti.",
	},
	["cls.warrior.heal.w05.024"] = {
		"Non dite a nessuno quanto c'è mancato. Ho la fama di chi non si ammacca facilmente.",
		"Facciamo finta che non sia mai successo.",
		"Se qualcuno chiede, non sono mai {g:stato|stata} in difficoltà.",
	},
	["cls.warrior.heal.w05.025"] = {
		"solleva l'arma un po' più in alto di prima, senza più il tremito nel braccio.",
		"torna a reggere il peso dell'arma senza una smorfia.",
		"si appoggia l'arma alla spalla, poi la abbassa in guardia, ferma ormai.",
	},
	["cls.warrior.heal.w05.026"] = {
		"Se ne va il fischio nelle orecchie. Non mi mancherà.",
		"La testa si schiarisce, il mondo smette di pendere. Piccole grazie, e oggi una grande.",
		"La nebbia si alza dagli occhi. Bene: mi piace vedere cosa sta per colpirmi.",
	},
	["cls.warrior.heal.w05.027"] = {
		"Un po' di fiato, un po' di rattoppo, e si riparte.",
		"Questo regge. Torniamo al lavoro.",
		"Bene. Basta stare con le mani in mano.",
	},
	["cls.warrior.heal.w05.028"] = {
		"Di nuovo abbastanza {g:intero|intera}. A volte mi chiedo quanto di me vorrà indietro il prossimo scontro.",
		"Guariscono sempre, queste ferite. È la stanchezza sotto che resta.",
	},
	["cls.warrior.heal.w05.029"] = {
		"Aria nei polmoni, peso sui piedi. Bene.",
		"{g:Saldo|Salda}. Allora, di nuovo in prima fila.",
		"Piedi ben piantati, mani ferme. Avanti.",
	},
	["cls.warrior.heal.w05.030"] = {
		"Questa lascerà il segno. Ne imparerò la forma come le altre, come la lingua impara un dente che manca.",
		"Chiusa, ma tirerà per un po'. Un promemoria sulla pelle, più economico di tante lezioni.",
		"La pelle tira sul punto nuovo. Immagino che farà male quando cambia il tempo.",
	},
	["cls.warrior.heal.w05.031"] = {
		"si dà due colpetti sul petto, come chi controlla la borsa dopo una calca, e il conto pare tornare.",
		"controlla le braccia, le gambe, e annuisce fra sé: tutto al suo posto.",
	},
	["cls.warrior.levelup.w05.001"] = {
		"Il corpo ha imparato qualcosa che la testa non ha ancora capito. Di solito va in quest'ordine.",
		"Un gradino più su. Immagino che il maestro avrà qualcosa di nuovo da farmi entrare in testa a forza.",
	},
	["cls.warrior.levelup.w05.002"] = {
		"Sto migliorando. Non ditelo al nemico.",
		"Più difficile da colpire, più difficile da fermare. Ci sto arrivando.",
	},
	["cls.warrior.levelup.w05.003"] = {
		"fa ruotare le spalle e prova un colpo a vuoto che è, senza dubbio, un po' più pulito dell'ultimo.",
		"resta un momento con l'arma tenuta orizzontale, sentendo la nuova fermezza fino al gomito.",
	},
	["cls.warrior.lowhp.w05.001"] = {
		"Ho ancora troppe cose da fare per cadere qui.",
		"Ti servirà ben altro. La testardaggine è tutto il mio mestiere.",
		"Vicino. Non abbastanza.",
	},
	["cls.warrior.lowhp.w05.002"] = {
		"Allora è questo il bordo. Strano quanta calma ci sia, qui.",
		"Il mondo si stringe al prossimo colpo. Tutto il resto è diventato molto silenzioso.",
		"Tutto rallenta. Bene: adesso lo vedo arrivare.",
	},
	["cls.warrior.lowhp.w05.003"] = {
		"oscilla come un albero nella burrasca, ma le radici tengono.",
		"si passa un avambraccio sugli occhi per schiarirli e ritrova l'appoggio dei piedi.",
	},
	["cls.warrior.lowhp.w05.004"] = {
		"Ahi. D'accordo. Ricevuto.",
		"Questo lo sentirò domani. Sempre che.",
		"Mh. Questo andrà fatto vedere a qualcuno.",
	},
	["cls.warrior.lowhp.w05.005"] = {
		"Ogni colpo che prendo è combustibile. In questo momento ne ho in abbondanza.",
		"Questo scontro mi ha dato parecchio materiale. È ora di restituirlo.",
		"Dentro il dolore, fuori la rabbia. Scambio semplice.",
	},
	["cls.warrior.lowhp.w05.006"] = {
		"Avvicinati. Il braccio funziona ancora, ed è molto arrabbiato.",
		"Tutto il tuo meglio è questo? Io intanto continuo a colpire.",
	},
	["cls.warrior.lowhp.w05.007"] = {
		"Adesso l'armatura lavora più di me. Teniamo duro, tutti e due.",
		"Ogni cinghia pesa di più. La porterò lo stesso: lei ha portato me.",
		"Ogni pezzo dell'armatura pesa come piombo. Portalo. Portalo e basta.",
	},
	["cls.warrior.lowhp.w05.008"] = {
		"ruggisce a denti stretti, e sembra che sia il suono da solo a {g:tenerlo|tenerla} in piedi.",
		"lancia un ringhio roco e si ributta nella mischia come se le ferite fossero di un altro.",
	},
	["cls.warrior.lowhp.w05.009"] = {
		"Sono {g:messo|messa} male! Non sparpagliatevi, li tengo ancora.",
		"Sono {g:conciato|conciata} male. Restate dietro di me lo stesso.",
	},
	["cls.warrior.lowhp.w05.010"] = {
		"Se finisce qui, che mi trovino almeno con la faccia rivolta dalla parte giusta.",
		"Se cado, voglio cadere in avanti. È l'ultima cosa che posso scegliere.",
	},
	["cls.warrior.lowhp.w05.011"] = {
		"Ho avuto giornate migliori. Anche peggiori, ma adesso non me le ricordo.",
		"Ah, bene. La parte interessante.",
		"Va tutto bene. È una quantità di sangue normalissima.",
	},
	["cls.warrior.lowhp.w05.012"] = {
		"Mani, non azzardatevi ad aprirvi. Non ancora.",
		"La presa. Basta tenere la presa. Il resto viene dietro.",
		"Dita, restate chiuse. È tutto quello che vi chiedo.",
	},
	["cls.warrior.lowhp.w05.013"] = {
		"sanguina da più punti di quanti ne sappia contare, e continua a battersi come se contare non fosse affar suo.",
		"si scuote il sangue dagli occhi e ritrova il nemico d'istinto.",
		"continua a battersi con la guardia a pezzi e il viso duro come la pietra.",
	},
	["cls.warrior.lowhp.w05.014"] = {
		"Respira. Colpisci. Respira. Colpisci.",
		"Ancora uno. E poi un altro ancora.",
	},
	["cls.warrior.lowhp.w05.015"] = {
		"Ecco a cosa servivano tutti quegli esercizi: a combattere quando ogni parte di me vuole fermarsi.",
		"È esattamente a questo che servivano gli esercizi. Le braccia ricordano, anche quando la testa si annebbia.",
	},
	["cls.warrior.lowhp.w05.016"] = {
		"Andate! Tengo qui finché posso.",
		"Se si mette male, allontanatevi. Il tempo ve lo compro io.",
	},
	["cls.warrior.lowhp.w05.017"] = {
		"si getta incontro al colpo successivo invece di schivarlo, come se rifiutasse di cedere anche un solo palmo.",
		"trae un respiro spezzato e chissà come trova la forza per un altro colpo, e poi un altro ancora.",
	},
	["cls.warrior.lowhp.w05.018"] = {
		"La morte ha aspettato fin qui. Può aspettare che io finisca.",
		"La morte aspetti il suo turno. Ho da fare.",
	},
	["cls.warrior.muse.w05.001"] = {
		"Mangio per due e le prendo per quattro. Eppure, chissà come, i conti tornano a mio favore.",
		"Nessuno ti dice quanta fame metta questo mestiere. Metà delle monete se ne va in pane, l'altra metà in riparazioni.",
		"Razioni per uno, appetito per tre. I cuochi di ogni locanda imparano presto la mia faccia.",
	},
	["cls.warrior.muse.w05.002"] = {
		"I palmi hanno preso la forma dell'impugnatura. Anche quando tengo una tazza, le dita si chiudono come se qualcuno potesse strapparmela.",
		"I calli stanno proprio dove poggia il manico. Il lavoro mi ha riscritto le mani, e loro non chiedono di tornare indietro.",
	},
	["cls.warrior.muse.w05.003"] = {
		"Il mio maestro non ha mai detto «bene». Solo «ancora». Certi giorni me lo sento ripetere tra un colpo e l'altro.",
		"Ancora. Ancora. Ancora. Tutto l'insegnamento dei maestri stava lì, e alla fine è bastato.",
		"La parola preferita del maestro era «ancora», e per mesi l'ho odiata. Adesso sono io a ripetermela.",
	},
	["cls.warrior.muse.w05.004"] = {
		"Tra uno scontro e l'altro la furia scola via, e quel che resta è più lento, più silenzioso, e non sempre sa che fare delle mani.",
		"Senza la rabbia sono una cosa più pesante e più spenta. Sto ancora imparando a voler bene anche a quella.",
	},
	["cls.warrior.muse.w05.005"] = {
		"C'è chi si porta dietro libri di incantesimi. Io un pezzo di ferro affilato e un caratteraccio, e dormo benissimo.",
		"Niente pergamene, niente formule, niente reagenti. Solo una cosa pesante e la voglia di menarla. Si viaggia leggeri.",
	},
	["cls.warrior.muse.w05.006"] = {
		"Uno scudo è una porta che ti porti dietro. Niente passa senza bussare prima, e chi apre lo decido io.",
		"Pensa a uno scudo come a una porta con qualcuno dietro. Alle porte si bussa. Servono a questo.",
		"Con lo scudo alzato sono una casa con la porta sbarrata. Che bussino pure tutto il giorno.",
	},
	["cls.warrior.muse.w05.007"] = {
		"Ascia, spada, mazza, le armi in asta: fanno tutte lo stesso discorso, solo con accenti diversi.",
		"Alla fine ogni arma della rastrelliera dice la stessa cosa: un peso, mosso in fretta, nella direzione giusta.",
	},
	["cls.warrior.muse.w05.008"] = {
		"Un giorno le mie ginocchia si riuniranno in assemblea e voteranno contro tutto questo. Ma non oggi.",
		"Le articolazioni già brontolano per il lavoro. Ho detto loro che andranno in pensione quando ci andrò io.",
	},
	["cls.warrior.muse.w05.009"] = {
		"La paura non se n'è mai andata. Ho solo imparato a camminarle davanti, dove non può vedermi in faccia.",
		"La paura viene ancora con me su ogni strada. Ho solo smesso di lasciarle scegliere la direzione.",
		"Io e la paura abbiamo un accordo: può gridare quanto vuole, ma l'arma la tengo io.",
	},
	["cls.warrior.muse.w05.010"] = {
		"La gente ringrazia il guaritore. Il muro non lo ringrazia nessuno. Il muro capisce: è un muro.",
		"Dopo una giornata dura il guaritore si prende la gratitudine e il guerriero i lividi. Giusto così. Più o meno.",
	},
	["cls.warrior.muse.w05.011"] = {
		"Si inspira dal naso in guardia, si espira tra i denti sul colpo. Il primo esercizio che ho imparato, e l'ultimo che dimenticherei.",
		"Respira insieme al colpo, non contro. Un consiglio semplice che ci sono voluti cento lividi per far entrare in testa.",
		"Ogni colpo ha il suo respiro. Perdi il respiro e il colpo dopo esce fiacco.",
	},
	["cls.warrior.muse.w05.012"] = {
		"Ovunque cammini, controllo il terreno senza volerlo. Sassi smossi, radici bagnate, un pendio dove sarebbe brutto dover tenere la posizione.",
		"Ormai non riesco a guardare un pezzo di terra senza chiedermi dove pianterei i piedi se qualcosa mi venisse addosso.",
	},
	["cls.warrior.muse.w05.013"] = {
		"Dormire con la cotta addosso: ti svegli {g:rigido|rigida}, {g:infreddolito|infreddolita} e di cattivo umore. Ma ti svegli.",
		"Non esiste un modo comodo di sdraiarsi in armatura. Ho smesso di cercarlo e ho cominciato a ringraziare per qualunque sonno.",
	},
	["cls.warrior.muse.w05.014"] = {
		"Nel mio mestiere non ci sono trucchi. Mi vedi arrivare, sai benissimo cosa succederà, e funziona lo stesso.",
		"Il mio lavoro non nasconde niente. Arrivo e colpisco. Saperlo in anticipo aiuta meno di quanto pensi.",
		"Niente di astuto. In piedi, un passo avanti, colpire forte, ripetere. La gente astuta continua a perderci contro.",
	},
	["cls.warrior.muse.w05.015"] = {
		"Un grido di battaglia mi costa solo fiato, e ogni braccio lì vicino colpisce un po' più forte. Il regalo più economico che faccio.",
		"Riempio i polmoni e lascio andare, e chi mi sta intorno si raddrizza. Strano che una voce possa fare da armatura.",
		"A quanto pare, gridare è metà del mestiere. Nessuno me l'aveva detto quando ho preso in mano un'arma per la prima volta.",
	},
	["cls.warrior.muse.w05.016"] = {
		"Colpisci il terreno abbastanza forte e tutti quelli intorno rallentano per pensarci su. Questo, più o meno, è il colpo di tuono.",
		"Il maestro lo chiamava colpo di tuono. In realtà è solo picchiare così forte che l'aria si fa densa e il nemico perde il ritmo.",
	},
	["cls.warrior.muse.w05.017"] = {
		"Mirare alle gambe non è elegante. Ma nemmeno un nemico che scappa a chiamare tre amici.",
		"Un colpo basso alla gamba per rallentarli. Niente di nobile. Però detesto inseguire qualcuno due volte.",
	},
	["cls.warrior.muse.w05.018"] = {
		"Quando un nemico è allo stremo, lo finisco con un colpo solo. C'è chi lo chiama brutale. Io lo chiamo non tirarla per le lunghe.",
		"Il colpo di grazia è l'ultimo che i maestri insegnano, e quello di cui parlano meno. Credo di capire perché.",
	},
	["cls.warrior.muse.w05.019"] = {
		"Coprire la distanza è facile. Fermarsi proprio dove volevo: quello mi è costato qualche tentativo imbarazzante.",
		"La prima volta che ho caricato sono {g:andato|andata} lungo e ho dovuto girarmi. Nessuno ha visto. Sono quasi {g:sicuro|sicura} che nessuno abbia visto.",
	},
	["cls.warrior.muse.w05.020"] = {
		"Smontare l'armatura di qualcuno colpo dopo colpo, una piastra debole dopo l'altra. Niente gloria. Molta efficacia.",
		"Ogni difesa ha una giuntura. Colpisci lo stesso punto abbastanza volte e impara l'umiltà.",
	},
	["cls.warrior.muse.w05.021"] = {
		"In posizione difensiva il mondo si riduce alla guardia e al colpo successivo. È la cosa più simile alla calma che conosca.",
		"Peso indietro, guardia alta, tutto trattenuto. Strano quanta pace ci sia nel rifiutarsi semplicemente di cadere.",
		"Scudo avanti, mento basso, ginocchia piegate. Piantato così, potrei tenere un passo stretto per una settimana.",
	},
	["cls.warrior.muse.w05.022"] = {
		"Nella postura del berserker prendo di più e restituisco di più. Un patto onesto, anche se non sicuro.",
		"Quella postura mi toglie la prudenza di dosso come un mantello. La assumo solo quando so cosa sto barattando.",
	},
	["cls.warrior.muse.w05.023"] = {
		"Giro su {g:me stesso|me stessa} con l'arma tesa, e tutto ciò che è a portata si pente di trovarsi lì. Gli amici imparano a lasciarmi spazio.",
		"Un cerchio intero di lama, e io nel mezzo. Dopo mi gira la testa, e nessuno lì vicino si lamenta. Nessuno può.",
	},
	["cls.warrior.muse.w05.024"] = {
		"Dietro lo scudo, piantato come un portone: per qualche respiro niente al mondo può smuovermi. Di solito qualche respiro basta.",
		"C'è un modo di puntellare lo scudo che trasforma un corpo in un muro, finché dura il fiato. Lo tengo per i momenti peggiori.",
	},
	["cls.warrior.muse.w05.025"] = {
		"Mi faccio male da {g:solo|sola} per arrabbiarmi prima. Detto ad alta voce sembra una follia. Fatto bene, salva delle vite.",
		"C'è chi conta fino a dieci per calmarsi. Io faccio il contrario, e mi costa un po' di sangue.",
	},
	["cls.warrior.muse.w05.026"] = {
		"La mia dote più utile è un'occhiata molto maleducata. Funziona perfino su cose che gli occhi non li hanno.",
		"Riesco a far arrabbiare con me quasi qualunque cosa con uno sguardo. Il maestro lo chiamava talento. Chi mi conosce lo chiama vizio.",
	},
	["cls.warrior.muse.w05.027"] = {
		"Certe cose non le combatti. Ci urli contro finché non si ricordano di avere un impegno altrove.",
		"Non tutti i nemici vanno battuti. Ad alcuni basta un ruggito abbastanza forte da farli scappare.",
	},
	["cls.warrior.muse.w05.028"] = {
		"Abbasso ancora la guardia dopo ogni colpo. Il maestro dice che il vizio morirà il giorno in cui mi costerà abbastanza.",
		"Dopo ogni colpo il braccio mi scende troppo, ogni volta. Lo so. Saperlo, per ora, non è servito.",
		"Quando entro troppo in fretta i piedi mi si incrociano ancora. Il maestro si limita a indicarli, in silenzio, ogni volta.",
	},
	["cls.warrior.muse.w05.029"] = {
		"Pesa ancora tutto troppo: la cotta, l'arma, le lunghe giornate di strada. I maestri giurano che diventa più leggero. Sospetto che sia tu a crescere.",
		"Per ora l'equipaggiamento vince quasi tutte le discussioni con le mie spalle. Un giorno gliene vincerò una io.",
	},
	["cls.warrior.muse.w05.030"] = {
		"Ai maestri resta ben poco da mostrarmi. Il resto lo insegnano solo gli scontri, e si fanno pagare di più.",
		"Le lezioni del cortile d'addestramento sono finite da un pezzo. Ora la lezione è ogni scontro duro, e la retta si paga in sangue.",
	},
	["cls.warrior.muse.w05.031"] = {
		"Armatura a piastre. Sferraglio come una cucina che rotola giù per le scale, e non mi sono mai {g:sentito|sentita} così al sicuro.",
		"L'armatura a piastre è rumorosa, calda e pesante, e se me lo chiedesse la sposerei.",
		"La maglia era un cappotto. Le piastre sono una casa con cui vado in giro.",
	},
	["cls.warrior.muse.w05.032"] = {
		"Il corpo si lamenta per la prima ora di marcia, poi smette. Ha capito che non lo ascolto.",
		"Prima protestano le gambe, poi la schiena, poi più niente. Su ogni strada lunga, a un certo punto, il corpo smette di presentare reclami.",
	},
	["cls.warrior.muse.w05.033"] = {
		"Il dolore è un messaggero. Lo ascolto fino in fondo, annuisco, e lo rimando da dove è venuto.",
		"Il dolore lo tratto come un araldo alla porta: lo lascio parlare, lo ringrazio, e la porta resta chiusa.",
		"Il dolore dice sempre le stesse tre cose: qui, adesso, attenzione. L'ho sentito. Può andare.",
	},
	["cls.warrior.muse.w05.034"] = {
		"Chi resta a combattere me lo ricordo. Chi scappa, prima di sera l'ho già dimenticato.",
		"Tengo a mente i volti di chi ha tenuto la posizione. Gli altri si confondono in un'unica, lunga ritirata.",
	},
	["cls.warrior.muse.w05.035"] = {
		"Sapere esattamente quanto forte colpire vuol dire anche sapere come non farlo. È la seconda metà quella di cui vado più {g:fiero|fiera}.",
		"Qualunque sciocco sa colpire con tutta la forza. L'abilità sta nei colpi che trattieni, e nel perché.",
	},
	["cls.warrior.muse.w05.036"] = {
		"C'è chi combatte da una distanza di sicurezza. Io preferisco stare abbastanza vicino da sentire cosa pensa l'altro. Di solito pensa «oh no».",
		"Da vicino è onesto. Vedi gli occhi, vedi il dubbio, e vedi il momento in cui ha la meglio.",
	},
	["cls.warrior.muse.w05.037"] = {
		"Ripiegare non è una vergogna. Ripiegare senza sapere dove, sì.",
		"Una ritirata con un piano è solo un modo più lungo di avanzare. Scappare senza piano è il modo in cui si spezzano le file.",
	},
	["cls.warrior.muse.w05.038"] = {
		"C'è una stanchezza che viene solo da una giornata passata a colpire cose. Pulita, onesta, e dorme come un sasso.",
		"Una giornata di colpi menati lascia una stanchezza tutta sua: niente più pensieri, solo braccia pesanti e una testa tranquilla.",
	},
	["cls.warrior.muse.w05.039"] = {
		"Ogni tanto mi accorgo di avere ancora la mascella serrata un'ora dopo lo scontro. La sciolgo di proposito, come si posa un carico.",
		"A volte la rabbia resta dopo lo scontro, come il fumo in una stanza. Apro una finestra nella testa e aspetto.",
	},
	["cls.warrior.muse.w05.040"] = {
		"La forza non è crudeltà. Certi giorni devo dirmelo ad alta voce, solo per sentirlo con la mia voce.",
		"Quello che ho è forza. Che diventi crudeltà dipende da me, ogni santo giorno.",
	},
	["cls.warrior.muse.w05.041"] = {
		"srotola il cuoio consumato dall'impugnatura dell'arma e ne avvolge una striscia nuova, stretta e regolare, giro dopo giro.",
		"tormenta una legatura sfilacciata sull'impugnatura dell'arma, poi la stringe di nuovo coi denti.",
		"massaggia un po' d'olio nel cuoio della cintura e delle cinghie, piano, come si striglierebbe un cavallo.",
	},
	["cls.warrior.muse.w05.042"] = {
		"sposta il peso da un piede all'altro, saggiando il terreno come per uno scontro che non è ancora arrivato.",
		"si dondola una volta sui talloni e si assesta, ginocchia morbide, {g:pronto|pronta} a niente di preciso.",
	},
	["cls.warrior.muse.w05.043"] = {
		"apre e chiude piano le mani, un dito alla volta, contando i vecchi dolori come monete.",
		"piega le dita finché le nocche non schioccano, una dopo l'altra, e sembra {g:soddisfatto|soddisfatta} del conto.",
	},
	["cls.warrior.muse.w05.044"] = {
		"esegue una guardia lenta nell'aria vuota, ogni movimento calmo e preciso, come se un maestro stesse guardando.",
		"accenna qualche colpo d'esercizio a mezza velocità, le labbra che si muovono appena, contando i tempi di una vecchia sequenza.",
		"accenna una parata nell'aria a mano vuota, poi un'altra, più svelta, poi lascia ricadere il braccio con un piccolo cenno del capo.",
	},
	["cls.warrior.muse.w05.045"] = {
		"guarda avanti e misura la distanza in passi, per pura abitudine, anche se nessuno gliel'ha mai chiesto.",
		"squadra con un'occhiata lo spazio intorno, come certa gente conta le uscite di una stanza.",
	},
	["cls.warrior.muse.w05.046"] = {
		"si accovaccia un momento, gli avambracci sulle ginocchia, e lascia che il peso dell'equipaggiamento si appoggi a terra.",
		"si siede sui talloni e resta lì per un po', l'armatura che scricchiola piano a ogni respiro.",
	},
	["cls.warrior.muse.w05.047"] = {
		"trova una fibbia storta sull'armatura e la raddrizza con dita pazienti, borbottandole contro.",
		"gratta con l'unghia una crosta di sporco vecchio da una giuntura dell'armatura, poi esamina il risultato con profondo sospetto.",
	},
	["cls.warrior.muse.w05.048"] = {
		"Non sono {g:arrabbiato|arrabbiata}. È solo la mia faccia.",
		"No, non c'è niente che non va. Ho sempre questa faccia. Si risparmia tempo quando poi qualcosa va storto davvero.",
		"Calma. Quando sono {g:arrabbiato|arrabbiata} sul serio, te ne accorgi. Le cose cadono.",
	},
	["cls.warrior.muse.w05.049"] = {
		"Se c'è qualcosa da sollevare, da portare o da buttare giù, chiamate me.",
		"Cose pesanti spostate, cose testarde convinte, cose pericolose abbattute. Basta chiedere. Non faccio pagare molto.",
		"Porte che non si aprono, casse che non si spostano, banditi che non se ne vanno. Con tutti e tre me la cavo bene.",
	},
	["cls.warrior.muse.w05.050"] = {
		"Mai fidarsi di uno scontro che comincia troppo facile. La parte difficile è solo in ritardo.",
		"Quando il primo colpo va a segno troppo facilmente, guardati intorno. Sta arrivando qualcos'altro.",
	},
	["cls.warrior.muse.w05.051"] = {
		"Olio, sudore, cuoio vecchio e ferro. L'odore di questo mestiere non va mai via del tutto, e ho smesso di volerlo.",
		"Per quanto mi lavi, resta sempre una traccia d'olio da cote e di cuoio scurito dal sudore. Il profumo del mestiere.",
	},
	["cls.warrior.muse.w05.052"] = {
		"A volte mi chiedo se saprei vivere senza uno scontro a cui prepararmi. Poi smetto di chiedermelo, perché sto di nuovo pulendo l'arma.",
		"Se un giorno le battaglie finissero, cosa farei con queste mani? Me lo chiedo di rado, e non rispondo mai.",
	},
	["cls.warrior.muse.w05.053"] = {
		"Uno scontro andato male insegna più di dieci andati bene. Vorrei solo che le lezioni costassero meno.",
		"Le vittorie pulite non mi insegnano niente. Sono quelle brutte, quelle al limite, che poi smonto pezzo per pezzo.",
	},
	["cls.warrior.muse.w05.054"] = {
		"C'è una gioia in questo per cui non chiederò scusa: un colpo pulito, una linea tenuta, una bella sudata onesta.",
		"Lascio ai poeti i pensieri cupi. Un colpo che va a segno come si deve fa star bene, e non mi vergogno a dirlo.",
		"Certi giorni il lavoro è semplicemente bello: duro, pulito, fatto bene. Quelli me li godo.",
	},
	["cls.warrior.muse.w05.055"] = {
		"Contadini, carrettieri, pescatori: non hanno bisogno di eroi. Hanno bisogno di qualcuno al bordo del campo quando i guai escono dal bosco.",
		"Le persone che più vorrei proteggere non sapranno mai il mio nome. Mi va bene così. I nomi sono per le canzoni; io sono per i recinti.",
	},
	["cls.warrior.muse.w05.056"] = {
		"Non colpisco alle spalle. Non per virtù: faccio semplicemente troppo rumore.",
		"Muovermi di soppiatto non è mai stato possibile. Mi sentono arrivare da tre colline di distanza, tanto vale arrivare come si deve.",
		"Furtività? Con tutto questo ferro addosso? Mi sentirebbero prima ancora che decida di muovermi.",
	},
	["cls.warrior.muse.w05.057"] = {
		"Le parole non sono mai state il mio forte. Una guardia alzata dice quasi tutto quello che intendo.",
		"Coi discorsi me la cavo male. Meglio stare dove ho detto che sarei {g:stato|stata} e lasciare che parli quello.",
	},
	["cls.warrior.muse.w05.058"] = {
		"Le canzoni ricordano chi ha dato l'ultimo colpo. Chi ha tenuto per un'ora riceve un cenno del capo, quando va bene. Mi prendo il cenno.",
		"I bardi non canteranno mai di chi resta fermo sotto un colpo dopo l'altro. Meglio così. Sarebbe una canzone noiosissima.",
	},
	["cls.warrior.muse.w05.059"] = {
		"Acqua, pane, un po' di sonno e una cote. Dammi questo e vado ovunque tu indichi.",
		"Mi serve poco: qualcosa da mangiare, un posto dove sdraiarmi, qualcosa da colpire. Due su tre fanno una giornata decente.",
		"Viaggia leggero, dicono. Io lo faccio. È l'armatura che non ci riesce.",
	},
	["cls.warrior.muse.w05.060"] = {
		"Non vince chi colpisce più forte. Vince chi è ancora lì quando all'altro sono finite le idee.",
		"Non decide il braccio più forte. Decide chi resta in piedi per ultimo.",
		"Chi picchia forte vince gli scambi. Chi dura vince gli scontri.",
	},
	["cls.warrior.muse.w05.061"] = {
		"Al cuore di uno scontro c'è una quiete di cui nessuno ti parla. La vado a cercare ogni volta, e certi giorni la trovo.",
		"In mezzo al frastuono peggiore, a volte c'è un posto quieto dove ogni colpo è ovvio. È lì che vorrei abitare.",
	},
	["cls.warrior.muse.w05.062"] = {
		"Un'arma nuova sembra sbagliata per una settimana. Poi è la vecchia a sembrarlo.",
		"Ogni arma nuova comincia come un'estranea nella mano. Bastano pochi scontri, ed è la vecchia a sembrare forestiera.",
		"Ho smesso di dare un nome alle armi. Cambiano troppo spesso, e io mi affeziono.",
	},
	["cls.warrior.muse.w05.063"] = {
		"Nessuno ti avverte di quanta parte di questo mestiere consista nel pagare un fabbro perché disfi il giorno prima.",
		"Il fabbro mi vede arrivare e sorride. Con le sole ammaccature gli ho pagato mezza forgia.",
	},
	["cls.warrior.muse.w05.064"] = {
		"Un taglio sul palmo mi ricorda ogni presa per una settimana intera. Le ferite piccole sono le migliori maestre di pazienza.",
		"Una nocca spaccata non ferma niente. Si limita a commentare tutto quello che stringo, per giorni.",
	},
	["cls.warrior.muse.w05.065"] = {
		"Se cado, intendo cadere in avanti. Il terreno guadagnato resta guadagnato, anche alla fine.",
		"Quando toccherà a me, che mi trovino {g:rivolto|rivolta} dalla parte giusta. Su questo, è l'unico desiderio che abbia mai espresso.",
	},
	["cls.warrior.muse.w05.066"] = {
		"Prima regola: non lasciare l'arma. Seconda regola: se la lasci, tira pugni. Una terza regola non c'è: a quel punto la questione è chiusa.",
		"Perdi l'arma, non perdere lo scontro. I pugni sono state le prime armi, e non hanno mai bisogno di essere affilati.",
	},
	["cls.warrior.muse.w05.067"] = {
		"Ogni mago che incontro mi chiede perché non imparo almeno un incantesimo. Io gli chiedo perché non impara a incassare un pugno.",
		"Mi dicono di studiare. Io dico loro di provare a rialzarsi dopo un bel manrovescio. Nessuno convince nessuno.",
	},
	["cls.warrior.muse.w05.068"] = {
		"In qualunque folla riconosco gli altri combattenti dall'andatura: spalle squadrate, peso basso, occhi sulla via d'uscita.",
		"Chi ha tenuto una linea lo riconosci da come si ferma su una soglia. Mai proprio nel mezzo.",
	},
	["cls.warrior.muse.w05.069"] = {
		"La cotta fredda sulla pelle quando la giornata non è ancora cominciata davvero: il momento meno eroico che ci sia, e arriva ogni giorno.",
		"Nessuno canta di quando ti infili un'armatura rimasta fredda per ore. Dovrebbero. Ci vuole vero coraggio.",
	},
	["cls.warrior.muse.w05.070"] = {
		"Mettiti pure dietro di me quando vuoi. È il posto più sicuro nel giro di un miglio, e il panorama è quasi tutto la mia schiena.",
		"Se le cose si mettono male, dietro di me. Niente ringraziamenti. Solo, non allontanarti.",
		"Resta vicino. Da vicino posso farci qualcosa.",
	},
	["cls.warrior.muse.w05.071"] = {
		"Chiunque combatta abbastanza a lungo perde qualcuno al suo fianco. Cerco di non pensare a chi toccherà. Quasi sempre non ci riesco.",
		"La linea tiene solo se ogni posto è occupato. Penso al giorno in cui uno di quei posti resterà vuoto, e poi smetto di pensarci.",
	},
	["cls.warrior.muse.w05.072"] = {
		"resta immobile a lungo, l'arma abbassata, come una sentinella che ha dimenticato a cosa servisse il turno di guardia.",
		"resta perfettamente {g:fermo|ferma}, l'arma a riposo, come stanno i vecchi soldati quando non c'è ancora niente contro cui stare.",
	},
	["cls.warrior.muse.w05.073"] = {
		"canticchia sottovoce un ritmo di marcia, battendolo con un dito sull'armatura.",
		"batte un breve tempo di marcia sul proprio pettorale, poi ha l'aria vagamente imbarazzata.",
	},
	["cls.warrior.muse.w05.074"] = {
		"Non ho giurato niente a nessuno di importante. Solo a me: finché sto in piedi, chi è dietro di me non si fa male.",
		"Il mio unico voto è breve: finché resto in piedi, chi sta dietro di me resta intero.",
	},
	["cls.warrior.muse.w05.075"] = {
		"Il sudore si asciuga, i lividi sbiadiscono, il filo si smussa e si riaffila. Mi piace una vita che si aggiusta.",
		"In questo mestiere tutto si consuma e si ripara: le lame, le cinghie, io. C'è conforto in questo.",
	},
	["cls.warrior.muse.w05.076"] = {
		"La testardaggine la chiamano coraggio quando funziona e stupidità quando no. Io cerco di farla funzionare.",
		"Metà del coraggio è semplicemente non sapere quando smettere. L'altra metà è saperlo, e restare lo stesso.",
	},
	["cls.warrior.muse.w05.077"] = {
		"Datemi qualcosa da fare. Stare con le mani in mano mi fa prudere le spalle.",
		"Aspettare non fa per me. Le braccia continuano a chiedermi qual è il piano.",
	},
	["cls.warrior.muse.w05.078"] = {
		"La mia rabbia è un cane da caccia che ho addestrato a venire quando chiamo e a sdraiarsi quando lo dico. Quasi sempre obbedisce.",
		"La furia non è selvaggia. Ho passato tanto tempo a insegnarle le buone maniere, e ne ha imparate quasi tutte.",
		"Tra uno scontro e l'altro la rabbia non la sciolgo dal guinzaglio. Conosce il suo momento e lo aspetta.",
	},
	["cls.warrior.muse.w05.079"] = {
		"Non ho scelto questo mestiere per le comodità. È lui che ha scelto me per la testa dura, e ha scelto bene.",
		"Certi mestieri vogliono una mente svelta. Il mio voleva una testa dura e una lunga pazienza, e io ne avevo d'avanzo.",
	},
	["cls.warrior.muse.w05.080"] = {
		"Parare, poi rispondere. Il momento migliore per colpire è subito dopo che non sono riusciti a farmi male.",
		"C'è un mezzo battito dolcissimo dopo che un colpo scivola via dalla mia guardia. È lì che rispondo più forte.",
	},
	["cls.warrior.muse.w05.081"] = {
		"Quando un nemico schiva, non impreco. Mi prendo il varco che lascia e ci passo dritto in mezzo.",
		"Una schivata è la promessa di essere sbilanciati un attimo dopo. Io quelle promesse le riscuoto.",
	},
	["cls.warrior.muse.w05.082"] = {
		"Ogni tanto, molto di rado, butto via tutta la prudenza in un colpo solo. Niente fa più male dopo, e niente colpisce più forte durante.",
		"Pura incoscienza, tenuta per qualche respiro: colpisco come un albero che crolla e incasso come una finestra aperta.",
	},
	["cls.warrior.muse.w05.083"] = {
		"Lungo la strada, a un certo punto, l'arma ha smesso di essere qualcosa che porto ed è diventata qualcosa che sono.",
		"Non c'è stato un giorno preciso in cui sono {g:diventato un guerriero|diventata una guerriera}. Solo una lenta catasta di giorni, finché non me ne sono {g:accorto|accorta}.",
	},
	["cls.warrior.muse.w05.084"] = {
		"Togliere l'arma a un nemico è la cosa più educata che io sappia fare in uno scontro.",
		"Un nemico disarmato deve ripensarci. Quasi sempre quello che pensa non gli piace.",
	},
	["cls.warrior.muse.w05.085"] = {
		"Il bordo di uno scudo in faccia interrompe quasi tutto. Incantesimi, discorsi, cattive idee.",
		"Qualcuno comincia a salmodiare, io porto avanti il bordo dello scudo. Fine della conversazione.",
	},
	["cls.warrior.pray.w05.001"] = {
		"Chiunque vegli su chi combatte: rendi saldo il mio braccio e tieni in piedi chi mi sta alle spalle.",
		"Se qualcosa ascolta, non chiedo di essere {g:risparmiato|risparmiata}. Solo di cadere per {g:ultimo|ultima}, quando gli altri sono al sicuro.",
	},
	["cls.warrior.quest_complete.w05.001"] = {
		"Un lavoro finito è un peso posato. Ce n'è sempre un altro, ma questo non l'ho più sulle spalle.",
		"Una cosa in meno da dovere al mondo. Lo zaino si fa più leggero.",
		"Posato, allora. Il prossimo carico aspetta che mi raddrizzi la schiena.",
	},
	["cls.warrior.quest_complete.w05.002"] = {
		"Fatto e sistemato. Il prossimo?",
		"Consideralo risolto. C'è altro da fare?",
		"Ecco, a posto. Se hai dell'altro, sono qui.",
	},
	["cls.warrior.quest_complete.w05.003"] = {
		"accetta quel che viene offerto con un breve grugnito e un cenno, lo sguardo già all'uscita.",
		"prende la ricompensa senza cerimonie, come un soldato prende il rancio.",
		"intasca quel che riceve senza contarlo, che è un orgoglio anche quello.",
	},
	["cls.warrior.quest_complete.w05.004"] = {
		"Nessuno scrive mai canzoni sul viaggio di ritorno. Peccato: è quasi tutto il mestiere.",
		"Il lavoro vero dura poco. Il resto è camminare, aspettare e farsi ringraziare con un certo imbarazzo.",
	},
	["cls.warrior.quest_complete.w05.005"] = {
		"Se c'è altro da sollevare, portare o colpire, sai dove trovarmi.",
		"Il lavoro pesante è la mia specialità. Anche quello leggero: non ho pretese.",
		"Serve una porta tenuta, una cassa spostata, una seccatura tolta di mezzo? Stesse condizioni di oggi.",
	},
	["cls.warrior.quest_complete.w05.006"] = {
		"Ogni compito portato a termine rende più facile cominciare il prossimo. Credo servissero a questo, gli esercizi.",
		"I maestri mi facevano ripetere lo stesso colpo cento volte. Insegnavano la pazienza per giornate come questa.",
	},
	["cls.warrior.quest_complete.w05.007"] = {
		"sposta il peso dell'armatura e lascia andare un respiro trattenuto dall'inizio del lavoro.",
		"si spazzola via dall'armatura la polvere della commissione con il palmo della mano.",
	},
	["cls.warrior.quest_complete.w05.008"] = {
		"La mia parola vale. Dillo a chiunque chieda.",
		"Quando prendo un incarico, lo porto a termine. Tutta la mia fama sta lì.",
		"Puoi contare sul metallo e sulla mia parola. Hanno tenuto tutti e due.",
	},
	["cls.warrior.quest_complete.w05.009"] = {
		"Qualunque cosa ne venga, una parte finirà all'armaiolo. Finisce sempre così.",
		"Metà di ogni ricompensa se ne va a riparare quello che il lavoro ha rotto. Il metallo costa.",
		"Un po' va alla cote, un po' al pane. Il resto sparisce, come sempre.",
	},
	["cls.warrior.quest_complete.w05.010"] = {
		"Felice di aiutare. Cerca di non avere bisogno di me troppo presto.",
		"Fatto. Se il problema torna, torno anch'io.",
	},
	["cls.warrior.quest_complete.w05.011"] = {
		"Mi ringraziano e tornano alle loro vite. Io torno alla strada. Un accordo onesto, quasi sempre.",
		"Una stretta di mano, due parole, e sono già voltati verso il prossimo pensiero. Anch'io.",
	},
	["cls.warrior.quest_complete.w05.012"] = {
		"si raddrizza un poco ora che la faccenda è chiusa, come una sentinella a fine turno.",
		"raddrizza le spalle a cosa fatta, come chi fa rapporto al proprio comandante.",
		"si erge in tutta la sua statura, la chiusura del conto scritta chiara sul viso.",
	},
	["cls.warrior.quest_complete.w05.013"] = {
		"Bel lavoro, modestamente. E lo dico io.",
		"Niente male. Mi riassumerei.",
		"Lavoro pulito. Quasi mi impressiono da {g:solo|sola}.",
	},
	["cls.warrior.quest_complete.w05.014"] = {
		"Le gambe sanno benissimo quanta strada mi è costato. L'orgoglio se ne infischia.",
		"Piedi doloranti, cuore leggero. Ho fatto scambi peggiori.",
		"Gli stivali mi hanno portato fino in fondo. La ricompensa la meriterebbero più loro.",
	},
	["cls.warrior.quest_complete.w05.015"] = {
		"Certi lavori finiscono con un grazie, altri col silenzio. In ogni caso pulisco l'arma e vado avanti.",
		"Alla fine non so sempre chi ho aiutato. So che la mia parte l'ho fatta.",
	},
	["cls.warrior.quest_complete.w05.016"] = {
		"Un altro fatto. Continuate a mandarmene: non mi stanco facilmente.",
		"Tutto qui? Mi ero {g:scaldato|scaldata} per qualcosa di più duro.",
		"Fatto e finito. Serve a qualcun altro un braccio forte?",
	},
	["cls.warrior.quest_complete.w05.017"] = {
		"si concede un piccolo sorriso storto, poi si guarda intorno in fretta, caso mai qualcuno l'avesse notato.",
		"fa scrocchiare le nocche una a una: il rumore di un lavoro finito bene.",
		"si stira finché l'armatura scricchiola, poi si lascia sfuggire un sospiro contento.",
	},
	["cls.warrior.quest_complete.w05.018"] = {
		"Ogni incarico insegna qualcosa alle braccia e qualcos'altro alla testa. Oggi ha imparato di più la testa.",
		"Non tutti i compiti richiedono la lama. Sto imparando a distinguere quali sì.",
	},
	["cls.warrior.quest_complete.w05.019"] = {
		"Fatto. Risparmiami le cerimonie.",
		"Ecco qua. I ringraziamenti tienili per chi ne ha bisogno.",
		"Finito. Non facciamone un dramma.",
	},
	["cls.warrior.quest_complete.w05.020"] = {
		"Qualcosa, in qualche angolo del mondo, va un po' meglio di prima. Basta per dormirci sopra.",
		"Il mondo intero con un'arma non lo aggiusto. Il pezzo che ho davanti, invece, sì.",
	},
	["cls.warrior.quest_complete.w05.021"] = {
		"Dillo in giro: gente affidabile, solida e abbastanza educata.",
		"Se scrivi referenze, il mio nome scrivilo giusto.",
	},
	["cls.warrior.quest_complete.w05.022"] = {
		"si asciuga i palmi sulle cosce e per una volta lascia le mani penzolare libere.",
		"posa una mano sull'impugnatura dell'arma, a riposo per lo spazio di un respiro.",
	},
	["cls.warrior.quest_complete.w05.023"] = {
		"Finito. Le facce me le ricorderò più a lungo della ricompensa.",
		"La ricompensa la spenderò. Lo sguardo di chi mi ha visto tornare, quello me lo tengo.",
	},
	["cls.warrior.quest_complete.w05.024"] = {
		"Fatto e saldato. Le due parole più belle che conosca.",
		"Saldato. Mi piace come suona.",
		"Fatto. La parola più dolce in qualunque lingua.",
	},
	["cls.warrior.quest_complete.w05.025"] = {
		"fa un breve cenno da soldato, di quelli che vogliono dire conti pari.",
		"si volta col passo senza fretta di chi non ha più debiti in sospeso.",
	},
	["cls.warrior.quest_progress.w05.001"] = {
		"Una parte di strada è fatta. Stesso passo, stessa presa.",
		"Non è finita, ma è più vicina. Più vicino è una direzione che mi piace.",
		"Una parte fatta. Il resto non si sistema da solo.",
	},
	["cls.warrior.quest_progress.w05.002"] = {
		"C'è tutto. È ora di fare rapporto.",
		"Tutto quello che chiedevano. Andiamo a riscuotere.",
		"Questo chiude la faccenda. Torniamo da chi aspetta.",
	},
	["cls.warrior.quest_progress.w05.003"] = {
		"fa un conto a mente, lo trova ancora corto, e torna al lavoro senza lamentarsi.",
		"conta sulle dita, aggrotta la fronte davanti al numero e si prepara al resto.",
	},
	["cls.warrior.quest_progress.w05.004"] = {
		"Era l'ultimo pezzo. La strada del ritorno sembra sempre più corta, anche se non lo è mai.",
		"Qui ho finito. Il ritorno è l'unico tratto che non mi pesa.",
	},
	["cls.warrior.reputation_change.w05.001"] = {
		"Adesso mi guardano in un altro modo. Meno come un braccio a pagamento, più come qualcuno su cui contare.",
		"Un po' più {g:benvenuto|benvenuta} di prima. Il lavoro ha parlato per me, come fa di solito.",
		"Se continui a farti vedere, la voce gira. Stavolta è una bella voce.",
	},
	["cls.warrior.rez.w05.001"] = {
		"Al ritorno l'armatura pesa più che all'andata. O forse sono io ad aver lasciato qualcosa per strada.",
		"In piedi. L'equipaggiamento c'è tutto, solo un po' più malconcio. Anche la morte si fa pagare, a quanto pare.",
	},
	["cls.warrior.rezother.w05.001"] = {
		"Eccoti. Mentre non c'eri non è successo niente di bello.",
		"Di nuovo qui. Da laggiù il panorama non doveva essere granché.",
		"Ah, sei di nuovo con noi. Bene: in prima fila cominciavo a sentirmi {g:solo|sola}.",
	},
	["cls.warrior.rezother.w05.002"] = {
		"Prendi fiato e stammi vicino. Non succederà due volte.",
		"Stammi dietro finché le gambe non tornano. Al resto penso io.",
		"Piano. Orientati. Finché ci sono io, non ti arriva niente.",
	},
	["cls.warrior.rezother.w05.003"] = {
		"Avrei dovuto esserci io fra quel colpo e chi è caduto. La prossima volta starò più vicino.",
		"Quel colpo è arrivato mentre ero lì a due passi. Per un po' non me lo perdonerò.",
	},
	["cls.warrior.rezother.w05.004"] = {
		"tende la mano a chi si è appena rialzato e l'aiuta a tirarsi su senza una parola.",
		"si piazza accanto a chi è appena tornato, l'arma pronta, finché quel viso non riprende colore.",
	},
	["cls.warrior.rezother.w05.005"] = {
		"La prossima volta quel colpo lascialo a me. Io {g:brutto|brutta} lo sono già.",
		"Cerca di restare in piedi un po' di più. I miei nervi non sono di ferro.",
		"Che bello riaverti qui. Ora smettila di farlo.",
	},
	["cls.warrior.thanks.w05.001"] = {
		"Grazie. Una volta o l'altra mi metterò davanti a te e saremo pari.",
		"Ti sono {g:obbligato|obbligata}. Al prossimo scontro il primo colpo lo prendo io per te.",
	},
	["cls.warrior.thanks.w05.002"] = {
		"Grazie. Non farne un'abitudine, o divento {g:tenero|tenera}.",
		"Grazie. Ai maestri non dire niente.",
	},
	["cls.warrior.threat.w05.001"] = {
		"Porto addosso abbastanza ferro da affondare una barca. Davvero credi di attraversarlo prima che io attraversi te?",
		"Dovresti tagliare tutto questo ferro per arrivare a me. A me basta arrivare a te una volta.",
	},
	["cls.warrior.threat.w05.002"] = {
		"È stata una lunga giornata a prendere colpi. Per una volta mi piacerebbe darli io.",
		"Prendere colpi è il mio mestiere. Restituirli è il mio piacere. Scegli quale vuoi vedere.",
		"Incassare è il lavoro. Restituire è la parte che mi diverte. Non farmi divertire.",
	},
	["cls.warrior.threat.w05.003"] = {
		"Non mi serve essere {g:arrabbiato|arrabbiata} per farlo. Ma non farmi arrabbiare lo stesso.",
		"Sono {g:calmo|calma}. In questo momento è la cosa più pericolosa di me.",
	},
	["cls.warrior.threat.w05.004"] = {
		"Guarda la mia posizione. Ora chiediti se hai mai smosso qualcuno che stava così.",
		"Vedi come sto in piedi? Chi sta così non si fa spostare. Sposta gli altri.",
		"Peso basso, piedi saldi. Faresti prima a spostare un pilastro del cancello.",
	},
	["cls.warrior.threat.w05.005"] = {
		"La mia cote si annoia da una settimana. Non darle un motivo per tirarsi su.",
		"Tutto quello che porto è appena affilato e oggi non l'ho ancora usato. Non farti avanti.",
	},
	["cls.warrior.threat.w05.006"] = {
		"Ultimo avvertimento, e io con gli avvertimenti non sono {g:bravo|brava}. Sono molto meglio nell'altra cosa.",
		"Le parole non sono il mio mestiere. Sto per passare a quello che lo è.",
	},
	["cls.warrior.victory.w05.001"] = {
		"La rabbia lascia andare la mascella per ultima. Succede sempre.",
		"Tutto il resto si scioglie prima. I denti se la prendono comoda.",
		"Braccia giù, spalle giù, e la mascella è ancora serrata come una tagliola. Le passerà.",
	},
	["cls.warrior.victory.w05.002"] = {
		"stacca le dita dall'impugnatura una alla volta, come se appartenessero a qualcun altro.",
		"apre e chiude la mano rattrappita finché le dita non si decidono a muoversi di nuovo.",
	},
	["cls.warrior.victory.w05.003"] = {
		"Vorrei scambiare due parole con chi ha progettato queste fibbie. Anzi, parecchie.",
		"Se un'altra fibbia si allenta a metà colpo, la prossima volta combatto in un sacco.",
		"Tutte le mie cinghie hanno scelto proprio quel momento per scivolare. Dovremo fare un discorsetto.",
	},
	["cls.warrior.victory.w05.004"] = {
		"Strano. L'armatura non pesa nulla finché serve, e il doppio non appena smette di servire.",
		"Nella lotta il ferro non lo sento mai. Dopo, si fa ricordare grammo per grammo.",
	},
	["cls.warrior.victory.w05.005"] = {
		"risistema le spalle sotto l'armatura, come si aggiusta un carico ben noto prima di rimettersi in strada.",
		"tira su l'armatura sulle spalle, ritrova l'equilibrio di sempre, e si regge meglio.",
	},
	["cls.warrior.victory.w05.006"] = {
		"Non è passato niente. È l'unica cosa di cui mi vanterò.",
		"Qualunque cosa volesse, attraverso me non l'ha avuta. Bene.",
		"Voleva passarmi oltre. Non ci è riuscito. Il rapporto finisce qui.",
	},
	["cls.warrior.victory.w05.007"] = {
		"Il cortile mi ha insegnato le mosse. Lotte come questa mi insegnano quali contano.",
		"Pali e spade da allenamento arrivano fin lì. Quella era la lezione vera, e stavolta l'ho superata.",
	},
	["cls.warrior.victory.w05.008"] = {
		"Fuori dalla posizione. Le ginocchia hanno delle opinioni in merito, e tutte ad alta voce.",
		"Guardia giù. Le ginocchia stanno presentando le loro lamentele.",
	},
	["cls.warrior.victory.w05.009"] = {
		"trova una cinghia che si è allentata nella lotta e la affibbia un buco più stretta di prima.",
		"rimette a posto con uno strattone una fibbia scivolata, e la tira forte per assicurarsi che resti.",
	},
	["cls.warrior.victory.w05.010"] = {
		"Sistemato. Lo prendo così com'è, come s'è combattuto: senza giri.",
		"Fatto a viso aperto, niente trucchi da nessuna parte. Ci dormirò sopra benissimo.",
	},
	["cls.warrior.victory.w05.011"] = {
		"L'ha fatto il mio braccio. Gliel'ho insegnato io, non posso certo dargli la colpa.",
		"Tutte quelle ore a insegnare al corpo a fare questo, e lo fa così bene. Non sempre mi piace quanto bene.",
	},
	["cls.warrior.victory.w05.012"] = {
		"Ecco a cosa servivano tutti gli esercizi. Ognuno, fino all'ultimo.",
		"Eccolo. Ogni mattina dolorante nel cortile, ripagata in una sola lotta.",
		"Ha! Il palo d'allenamento non mi ha mai dato una sensazione così.",
	},
	["cls.warrior.victory.w05.013"] = {
		"abbassa lo sguardo su un graffio nuovo nell'armatura e grugnisce, come chi annota un debito da riscuotere.",
		"passa il pollice su un segno fresco dell'armatura, e la sua faccia dice che non verrà dimenticato.",
	},
	["cls.warrior.victory.w05.014"] = {
		"E nemmeno una delle cinghie buone rotta. Oggi è festa.",
		"È ancora tutto attaccato. Armatura, dita, buonumore. Il buonumore un po' meno.",
	},
	["cls.warrior.victory.w05.015"] = {
		"Ogni colpo sull'armatura mi ronza ancora nelle ossa. Svanisce più piano di quanto sia durata la lotta.",
		"I colpi che ho parato mi vibrano ancora su per il braccio. Di questa parte non ti avverte nessuno.",
	},
	["cls.warrior.victory.w05.016"] = {
		"solleva l'arma e ne traguarda la lunghezza, accigliandosi per qualcosa che vede solo {g:lui|lei}.",
		"scruta l'arma per il lungo con un occhio chiuso, poi grugnisce {g:soddisfatto|soddisfatta}.",
	},
	["cls.warrior.victory.w05.017"] = {
		"Qualcuno ha preso un colpo che spettava a me? Guarda bene prima di chiamarla vittoria.",
		"Il compito era prendermi io i colpi. Guarda chi altro si è fatto male: quello è il mio vero punteggio.",
	},
	["cls.warrior.victory.w05.018"] = {
		"Tutti ancora in piedi? Bene. Allora, chi ha una mano libera per questa fibbia?",
		"Ben tenuto, tutti quanti. Vi stringerei la mano, ma la mia non si apre ancora.",
	},
	["cls.warrior.victory.w05.019"] = {
		"Bene. La prossima volta datemi un attimo in più per attirare la loro attenzione prima di cominciare.",
		"Buon lavoro. Solo una cosa: lasciate il primo colpo a me. Così i loro occhi restano dove devono.",
	},
	["cls.warrior.victory.w05.020"] = {
		"Fanno due volte che muori. Speriamo che la seconda tenga.",
		"Chiunque ti abbia rialzato può venire a rifarlo. Io resto qui.",
	},
	["cls.warrior.victory.w05.021"] = {
		"Aveva solo denti e fame. Io ferro e addestramento. A pensarci, non era una gran gara.",
		"Zanne da una parte, armatura dall'altra. Non ha mai avuto una vera possibilità, e non ne vado {g:fiero|fiera}.",
	},
	["cls.warrior.victory.w05.022"] = {
		"Aveva addestramento, un'arma, e si trovava dalla parte sbagliata. Avrei voluto sapere dove aveva imparato quella parata.",
		"Buon gioco di gambe, per un po'. Qualche sergente, chissà dove, ne sarebbe andato fiero.",
	},
	["cls.warrior.victory.w05.023"] = {
		"Torna a essere quello che era prima che qualcosa lo facesse arrabbiare. Conosco la sensazione.",
		"Di nuovo solo materia. Pietra, acqua, quel che era. Difficile vantarsi di aver battuto una pozzanghera.",
	},
	["cls.warrior.victory.w05.024"] = {
		"Rottame. A qualcuno serviranno gli ingranaggi; a me basta riavere l'udito.",
		"Ecco l'ultima delle sue molle. Qualcuno porti una scopa, o un meccanico.",
	},
	["cls.warrior.victory.w05.025"] = {
		"Tornato da dove veniva, o da nessuna parte. Mi vanno bene entrambe.",
		"Qualunque abisso l'abbia sputato fuori, può riprenderselo. Dei pezzi non so che farmene.",
	},
	["cls.warrior.victory.w05.026"] = {
		"Vinto. Non chiedermi un inchino: non so se riuscirei a tirarmi su.",
		"Mi prendo la vittoria e una lunga seduta, nell'ordine che sceglieranno le gambe.",
	},
	["cls.warrior.victory.w05.027"] = {
		"Neanche un segno addosso. Il lavoro l'ha fatto l'armatura; il merito me lo prendo io.",
		"Pulito. Il ferro si è preso tutto quello che avevi e ne chiedeva ancora.",
	},
	["cls.warrior.victory.w05.028"] = {
		"Ce l'ho fatta! Cioè, ovvio che ce l'ho fatta. Era del tutto previsto.",
		"Ha! Proprio come me l'hanno fatto entrare in testa al cortile. Be', quasi.",
	},
	["cls.warrior.victory.w05.029"] = {
		"Un tempo mi avrebbe chiesto tutto quello che avevo. Ora solo quasi tutto. Il progresso lento è pur sempre progresso.",
		"Le lotte non diventano più facili. Sono io che divento più difficile da abbattere.",
	},
	["cls.warrior.victory.w05.030"] = {
		"Qualunque cosa fosse, ci vorrà qualche punto. A me, intendo, non a quello.",
		"Domani qualcuno avrà un braccio dolorante, e non è chi sta lì per terra.",
		"La mia spalla mi scriverà lettere di protesta per giorni.",
	},
	["cls.warrior.victory.w05.031"] = {
		"La furia non vuole andarsene. La faccio girare un po' in tondo, come un cavallo dopo una corsa dura.",
		"È ancora lassù, il calore, che cerca qualcos'altro da colpire. Piano. Piano. Non è rimasto niente.",
	},
	["cls.warrior.victory.w05.032"] = {
		"fa un passo indietro deliberato, poi un altro, prima di lasciar scendere la guardia dell'ultimo dito.",
		"tiene l'arma alzata per un conto fino a tre dopo la fine, per un'abitudine piantata troppo a fondo per perderla.",
	},
	["cls.warrior.victory.w05.033"] = {
		"Lavoro duro, fatto come si deve. Non mi serve altra gloria.",
		"Niente di elegante, ma solido. Come un buon muro.",
		"Una lotta costruita per durare. Niente di ricercato, niente di sprecato.",
	},
	["cls.warrior.victory.w05.034"] = {
		"A un certo punto ho fatto un verso che preferirei nessuno avesse sentito. Scelgo di credere che nessuno l'abbia sentito.",
		"Sono quasi {g:sicuro|sicura} di aver urlato qualcosa a metà lotta. E quasi {g:sicuro|sicura} che non fossero parole.",
	},
	["cls.warrior.victory.w05.035"] = {
		"si accovaccia per un momento sui talloni, l'arma di traverso sulle ginocchia, e lascia che il cuore rallenti.",
		"si siede proprio lì dove la lotta è finita, l'arma in grembo, e lascia al cuore il tempo di rallentare.",
	},
	["cls.warrior.victory.w05.036"] = {
		"E l'armatura vince ancora. Imbattuta, quell'armatura.",
		"Ricordami di ringraziare il fabbro. Chiunque sia, oggi se l'è meritato.",
		"Offrirei da bere all'armatura, se solo sapesse tenere un boccale.",
	},
	["cls.warrior.victory.w05.037"] = {
		"Piedi piantati, colpo, e non fermarsi. La lezione più semplice del mondo, e funziona sempre.",
		"Ha! Dritto attraverso. L'unica strada che conosco.",
	},
	["cls.warrior.victory.w05.038"] = {
		"alza l'arma in un breve saluto rigido verso chi è caduto, poi si volta senza cerimonie.",
		"si porta l'arma alla fronte, una piccola cortesia da soldato, e la riabbassa.",
	},
	["cls.warrior.victory.w05.039"] = {
		"Paura all'inizio, calma alla fine. Mi accontento di questa proporzione.",
		"Comincia sempre con lo stomaco annodato e finisce con le mani ferme. Alla prima metà ho smesso di badare.",
	},
	["cls.warrior.victory.w05.040"] = {
		"Bene. Adesso la parte noiosa: olio, straccio, e niente smorfie dove qualcuno può vedermi.",
		"Adesso la parte silenziosa: scoprire cosa fa male senza darlo a vedere.",
	},
	["cls.warrior.victory.w05.041"] = {
		"A questo serve l'armatura, e a questo servo io. Abbiamo fatto il nostro lavoro, lei e io.",
		"Il ferro ha tenuto, e io pure. Nessuno dei due è fatto per fare altrimenti.",
	},
	["cls.warrior.victory.w05.042"] = {
		"Adesso i piccoli dolori escono allo scoperto per farsi contare. Un polso, uno stinco, qualcosa nella schiena. Va bene. Va bene.",
		"I piccoli acciacchi aspettano educatamente la fine, poi parlano tutti insieme.",
		"Niente di rotto. Parecchie cose con un reclamo da presentare.",
	},
	["cls.warrior.victory.w05.043"] = {
		"controlla la fasciatura dell'impugnatura, la trova scivolosa e la asciuga contro la coscia.",
		"riavvolge il legaccio allentato dell'impugnatura, stretto e ordinato, prima di qualsiasi altra cosa.",
	},
	["cls.warrior.victory.w05.044"] = {
		"Non la mia forma migliore. Conta lo stesso.",
		"Brutto da vedere, ma conta. Nessuno paga di più per lo stile.",
		"Se qualcuno teneva il punteggio dell'eleganza, ho perso. Per fortuna nessuno lo teneva.",
	},
	["cls.warrior.victory.w05.045"] = {
		"Per un momento non ero altro che il colpo successivo. Potrei abituarmici. Probabilmente l'ho già fatto.",
		"Niente passato, niente piani, solo il prossimo colpo. È il momento in cui mi sento più {g:pulito|pulita}.",
	},
	["cls.warrior.victory.w05.046"] = {
		"Be', mi ha sciolto i muscoli. Mi sento quasi agile.",
		"Bell'esercizio. Meglio di un'ora contro il palo.",
		"Mi ero {g:scaldato|scaldata} per bene. Peccato che sia finita.",
	},
	["cls.warrior.battle.w28.closing.001"] = {
		"Il primo secondo decide chi insegue e chi è inseguito. Sii tu a inseguire.",
		"Chi si muove per primo detta il ritmo. Dettalo tu.",
	},
	["cls.warrior.battle.w28.closing.002"] = {
		"copre la distanza in una sola linea dritta e arriva come un'incudine lasciata cadere.",
		"brucia la distanza in uno scatto e la ferma contro il nemico.",
	},
	["cls.warrior.battle.w28.closing.003"] = {
		"La corsa si ripaga da sola: arrivo con un po' di furia già in mano.",
		"Entra di slancio, e la rabbia viene con te. Non sprecare l'arrivo.",
	},
	["cls.warrior.battle.w28.closing.004"] = {
		"Spostati! Arrivo di corsa!",
		"Attenzione! Frenare non è il mio forte!",
	},
	["cls.warrior.battle.w28.closing.005"] = {
		"ringhia qualcosa di basso e brutto verso il nemico, e il nemico sembra rimpicciolire un poco.",
		"emette un ringhio cupo e acido, e il nemico risponde più fiacco.",
	},
	["cls.warrior.battle.w28.closing.006"] = {
		"Lasciatemelo per tre secondi, prima che qualcuno si unisca.",
		"Tre conti a me. Poi è di tutti.",
	},
	["cls.warrior.battle.w28.closing.007"] = {
		"Qualunque cosa punti al guaritore, è roba mia.",
		"Chi corre verso il guaritore mi trova a metà strada.",
	},
	["cls.warrior.battle.w28.closing.008"] = {
		"Guardate cosa colpisco per primo. È quello che finiamo.",
		"Seguite il mio primo colpo. Dove arriva, tutti addosso.",
	},
	["cls.warrior.battle.w28.closing.009"] = {
		"si porta davanti agli altri perché il nemico veda per prima la sua faccia.",
		"passa in testa, perché il primo volto che il nemico incontra sia il suo.",
	},
	["cls.warrior.battle.w28.closing.010"] = {
		"individua la minaccia più vicina agli altri e le taglia la strada prima che abbia scelto qualcuno.",
		"si mette davanti a ciò che punta verso gli altri, prima che possa scegliere.",
	},
	["cls.warrior.battle.w28.closing.011"] = {
		"Fermi tutti. Lasciate che venga da me, e poi che se ne penta.",
		"Restate dove siete. Viene da me; lo farò pentire.",
	},
	["cls.warrior.battle.w28.closing.012"] = {
		"Non il più grosso. Il più vicino. Ogni passo risparmiato è un colpo in più.",
		"Prima ciò che è vicino. La distanza si paga in colpi.",
	},
	["cls.warrior.battle.w28.closing.013"] = {
		"Se sono più d'uno, scegline uno. Il resto è rumore finché quello non cade.",
		"Un bersaglio solo. Gli altri aspettino il turno, e intanto strillino.",
	},
	["cls.warrior.battle.w28.closing.014"] = {
		"Tu che dai gli ordini. Prima tu.",
		"Chi strilla di più. Sì, chi indica. Comincio da lì.",
	},
	["cls.warrior.battle.w28.closing.015"] = {
		"Qualunque cosa stia borbottando, non la finirà se arrivo prima io.",
		"Mani che si muovono, labbra che si muovono. Arriva prima che si fermino.",
	},
	["cls.warrior.battle.w28.closing.016"] = {
		"Se tira da lontano, mi vuole lontano. Quindi: vicino.",
		"Se combatte da lontano, accorcia. Se combatte da vicino, ancora di più.",
	},
	["cls.warrior.battle.w28.closing.017"] = {
		"copre gli ultimi metri in tre lunghe falcate, e la terza diventa il colpo.",
		"fa tre passi dentro, e l'ultimo è già il colpo.",
	},
	["cls.warrior.battle.w28.closing.018"] = {
		"non dice una parola nell'avvicinarsi, e parecchie all'arrivo.",
		"viene avanti senza una parola e arriva urlando.",
	},
	["cls.warrior.battle.w28.closing.019"] = {
		"dà un'occhiata al nemico, una al terreno in mezzo, e a nient'altro.",
		"guarda il nemico, poi il terreno tra loro, e non vede altro.",
	},
	["cls.warrior.battle.w28.closing.020"] = {
		"Il terreno in mezzo è l'unica mappa che conta, ora. Leggila in fretta.",
		"Avvallamento, pendenza, sasso smosso. Leggi il terreno in un colpo d'occhio e vai.",
	},
	["cls.warrior.battle.w28.closing.021"] = {
		"scalcia via qualcosa da sotto il piede avanzato senza abbassare lo sguardo.",
		"sgombra il terreno con uno strusciare di stivale, senza staccare gli occhi dal nemico.",
	},
	["cls.warrior.battle.w28.closing.022"] = {
		"Nessun avvertimento, nessuna parola gentile. La parola gentile è questa.",
		"Considerala l'unica cortesia che avrai.",
	},
	["cls.warrior.battle.w28.closing.023"] = {
		"Che tu sia in guardia o no. Ho smesso di chiederlo da un pezzo.",
		"In guardia? Non importa. Eccolo che arriva.",
	},
	["cls.warrior.battle.w28.closing.024"] = {
		"Niente discorsi. Li ho lasciati tutti all'ultima locanda.",
		"Un discorso? Spiacente, ho portato solo l'arma.",
	},
	["cls.warrior.battle.w28.closing.025"] = {
		"La quiete prima del contatto si accorcia ogni volta. O sono io che mi muovo prima. Fa lo stesso.",
		"Sempre meno pausa prima di colpire. Non so quando sia successo.",
	},
	["cls.warrior.battle.w28.closing.026"] = {
		"Due si incontrano, e uno fa un passo avanti. Le lotte cominciavano così da prima che qualcuno le contasse.",
		"Uno avanza, l'altro resta. È sempre cominciata così.",
	},
	["cls.warrior.battle.w28.closing.027"] = {
		"punta l'arma verso il nemico per un istante immobile, la sfida più antica che ci sia, poi avanza.",
		"punta l'arma contro il nemico, la tiene lì un attimo, poi viene avanti.",
	},
	["cls.warrior.battle.w28.closing.028"] = {
		"Ti avverto lealmente: sto arrivando, e non mi fermo.",
		"Avvertimento dato. Non avrai altre cerimonie.",
	},
	["cls.warrior.battle.w28.closing.029"] = {
		"Adesso. Proprio adesso. Non un attimo dopo.",
		"In questo istante. Non nel prossimo.",
	},
	["cls.warrior.battle.w28.closing.030"] = {
		"entra col primo colpo già mezzo partito, come se l'abbrivio fosse cominciato qualche passo prima.",
		"prepara il colpo a due passi di distanza, perché cada proprio all'arrivo.",
	},
	["cls.warrior.battle.w28.closing.031"] = {
		"Furia a zero, nemico al pieno delle forze. I numeri peggiori dello scontro, e sono i primi.",
		"All'inizio lui ha tutto e io niente da bruciare. Cambia le cose, in fretta.",
	},
	["cls.warrior.battle.w28.closing.032"] = {
		"Oh, hai scelto me. Che coraggio. Sbagliato, ma che coraggio.",
		"Fra tutte le cose con cui attaccar briga. Scelta audace.",
	},
	["cls.warrior.battle.w28.closing.033"] = {
		"Girati di qua! Il tuo scontro sono io.",
		"Occhi avanti. Quel che ti sta succedendo sono io.",
	},
	["cls.warrior.battle.w28.closing.034"] = {
		"pianta il piede avanzato con un colpo che è metà equilibrio e metà annuncio.",
		"batte il piede davanti una volta, con decisione, come un sigillo su una lettera.",
	},
	["cls.warrior.battle.w28.closing.035"] = {
		"Ginocchia morbide. Con le gambe rigide, la prima botta ti stende.",
		"Piegati un poco. Un ginocchio bloccato è un regalo per chi lo colpisce.",
	},
	["cls.warrior.battle.w28.closing.036"] = {
		"fa ruotare l'arma una volta tra le mani per trovarne il punto d'equilibrio, senza guardare.",
		"gira l'arma di un quarto nella presa finché si assesta, occhi sul nemico.",
	},
	["cls.warrior.battle.w28.closing.037"] = {
		"Oh, bene. Compagnia.",
		"Visite. Che piacere. Ti accompagno all'uscita.",
	},
	["cls.warrior.battle.w28.closing.038"] = {
		"non indirizza l'apertura al nemico ma alla sua guardia, per vedere come reagisce.",
		"punta il primo colpo alla difesa del nemico più che al nemico, per saggiarla.",
	},
	["cls.warrior.battle.w28.closing.039"] = {
		"A distanza di stretta di mano. Peggio per te.",
		"A un braccio di distanza. La mia preferita.",
	},
	["cls.warrior.battle.w28.closing.040"] = {
		"Due passi. Tutto il resto può aspettare due passi.",
		"Tutta la giornata si riduce ai prossimi due passi.",
	},
	["cls.warrior.battle.w28.closing.041"] = {
		"Da lontano forse sei troppo per me. Da vicino è un'altra conversazione.",
		"Sei più forte di me. Allora non ti lascerò spazio per dimostrarlo.",
	},
	["cls.warrior.battle.w28.closing.042"] = {
		"Piano. Basta un colpo leggero, se è pulito.",
		"Qui non serve un colpo grosso. Ne basta uno pulito.",
	},
	["cls.warrior.battle.w28.closing.043"] = {
		"Non è uno da assalire di corsa. Entra camminando, come chi intende restare.",
		"A questo ci si avvicina piano. Passi misurati, guardia alta per tutto il tragitto.",
	},
	["cls.warrior.battle.w28.closing.044"] = {
		"Arriverà basso e veloce. Incontralo in basso.",
		"Bassi e svelti, quelli così. Scendi con la guardia per accoglierli.",
	},
	["cls.warrior.battle.w28.closing.045"] = {
		"Giunture rigide da entrambe le parti, allora. Vince chi si scioglie prima.",
		"Hai aspettato a lungo. Non ti farò aspettare oltre.",
	},
	["cls.warrior.battle.w28.closing.046"] = {
		"Non importa cosa lo faccia muovere: si comincia dagli ingranaggi.",
		"Ci sono ingranaggi, lì dentro. Trova la parte rumorosa e colpiscila.",
	},
	["cls.warrior.battle.w28.closing.047"] = {
		"accorcia la presa sull'arma di un palmo, per il lavoro ravvicinato.",
		"sposta un poco le mani in alto sull'arma, cedendo portata in cambio di controllo.",
	},
	["cls.warrior.battle.w28.closing.048"] = {
		"lascia l'arma penzolare per un passo, poi due, e la alza solo all'ultimo.",
		"tiene l'arma bassa e svogliata fino all'ultimo passo. Poi, niente affatto svogliata.",
	},
	["cls.warrior.battle.w28.closing.049"] = {
		"avanza al passo, poi di corsa, poi diventa qualcosa di molto più difficile da fermare.",
		"cammina, poi trotta, poi diventa un problema.",
	},
	["cls.warrior.battle.w28.closing.050"] = {
		"prende l'avvicinamento un po' di sbieco, così il nemico deve girarsi per affrontarlo.",
		"arriva fuori linea, e il nemico deve voltarsi e rimettersi in posizione.",
	},
	["cls.warrior.battle.w28.closing.051"] = {
		"Tutto ha un lato preferito. Scopri quale, e arriva dall'altro.",
		"Guarda quale fianco protegge. Presentati da quello scoperto.",
	},
	["cls.warrior.battle.w28.closing.052"] = {
		"Gli ultimi tre passi sono quelli in cui il nemico colpisce gratis. Falli corti.",
		"Quasi tutto il pericolo sta negli ultimi passi. Attraversali piccoli e veloci.",
	},
	["cls.warrior.battle.w28.closing.053"] = {
		"Occhio a quel che hai davanti: tra un attimo ci sono io.",
		"Libera lo spazio davanti a te. Tra poco lo occupo io.",
	},
	["cls.warrior.battle.w28.closing.054"] = {
		"Testa bassa, occhi alti. Mai il contrario.",
		"Mento giù, sguardo su, e sempre dritto.",
	},
	["cls.warrior.battle.w28.closing.055"] = {
		"abbassa il mento dietro il collo dell'armatura e avanza lasciando sporgere solo gli occhi.",
		"affonda il mento nel colletto dell'armatura e avanza, gli occhi sul bordo.",
	},
	["cls.warrior.battle.w28.closing.056"] = {
		"passa l'arma dalla presa da trasporto a quella da combattimento con un solo giro di polso, come un carrettiere sistema il carico.",
		"gira il polso una volta, e l'arma da bagaglio diventa minaccia.",
	},
	["cls.warrior.battle.w28.closing.057"] = {
		"Scegli con gli occhi, poi dimenticali. I piedi sanno già dove andare.",
		"Guarda una volta. Poi lascia che siano le gambe a trovare la strada.",
	},
	["cls.warrior.battle.w28.closing.058"] = {
		"Resta dove sei. Vengo io: risparmia le gambe.",
		"Non disturbarti. Il cammino lo faccio io.",
	},
	["cls.warrior.battle.w28.closing.059"] = {
		"cala il colpo d'apertura dall'alto, con tutta la lunghezza del braccio dietro.",
		"apre con un fendente lungo dall'alto, mettendoci ogni grammo di forza.",
	},
	["cls.warrior.battle.w28.closing.060"] = {
		"non apre col filo ma con un colpetto secco del calcio dell'arma, e solo dopo colpisce sul serio.",
		"comincia con una spinta sgarbata del fondo dell'arma, poi il colpo vero.",
	},
	["cls.warrior.battle.w28.closing.061"] = {
		"Dal primo contatto capisco tutto: quanto pesa, quanto è svelto, quanto gli dà fastidio essere colpito.",
		"Uno scambio e ne conosco peso e velocità. Il resto sono conti.",
	},
	["cls.warrior.battle.w28.closing.062"] = {
		"Ecco la mia mossa d'apertura. Ne conosco una sola.",
		"Tutta la mia apertura, eccola. Non è sottile.",
	},
	["cls.warrior.battle.w28.foe.001"] = {
		"A te non importano gradi né bandiere. Adesso nemmeno a me.",
		"Niente di personale, lo so. Hai fame, o ti ho invaso il territorio.",
		"Gradi, monete, giuramenti: per te non valgono niente. Giusto.",
	},
	["cls.warrior.battle.w28.foe.002"] = {
		"Un animale non bluffa. Ogni balzo è quello vero.",
		"Guarda dove sposta il peso. Lo scatto parte sempre da lì.",
		"Non nasconde niente. Quando arriva, arriva tutto intero.",
	},
	["cls.warrior.battle.w28.foe.003"] = {
		"abbassa l'arma di un palmo, all'altezza degli occhi dell'animale, e aspetta che scatti.",
		"si porta all'altezza degli occhi della bestia e le lascia il momento.",
	},
	["cls.warrior.battle.w28.foe.004"] = {
		"Sciò. No? Va bene. Te l'avevo chiesto.",
		"Ultima occasione per andartene. Non lo farai, vero? Non lo fanno mai.",
		"Su, vattene. No? Allora non dire che non te l'ho proposto.",
	},
	["cls.warrior.battle.w28.foe.005"] = {
		"Difende solo la terra che conosce. Lo straniero qui sono io, e comunque non me ne vado.",
		"L'intruso sono io. Non cambia niente del prossimo minuto.",
	},
	["cls.warrior.battle.w28.foe.006"] = {
		"Mollala e scappa. Conto fino a zero.",
		"Posala e vattene. No? Sarebbe stata una sorpresa.",
		"Mettila a terra e sparisci. Non guardo. Faccio finta di non guardare.",
	},
	["cls.warrior.battle.w28.foe.007"] = {
		"Mi guarda i piedi, non l'arma. Qualcuno gli ha insegnato bene.",
		"Legge la mia postura come io leggo la sua. Vince chi legge più in fretta.",
	},
	["cls.warrior.battle.w28.foe.008"] = {
		"tiene d'occhio la mano libera del nemico, non l'arma.",
		"sorveglia la mano vuota dell'avversario, come chi aspetta un coltello nascosto.",
		"bada poco all'arma e studia l'altra mano, quella che sta zitta.",
	},
	["cls.warrior.battle.w28.foe.009"] = {
		"Chiama pure gli amici. Mi risparmi di andarli a cercare.",
		"Grida aiuto, dai. Aspetto. Anzi, no.",
		"Fischia pure ai tuoi. Per una folla il tempo lo trovo.",
	},
	["cls.warrior.battle.w28.foe.010"] = {
		"Due braccia, due gambe, una faccia. Mi somigliano sempre più di quanto vorrei.",
		"Una faccia, una voce, paura negli occhi. Con chi mi somiglia è più dura cominciare.",
	},
	["cls.warrior.battle.w28.foe.011"] = {
		"Arrenditi adesso e ti tieni i denti. Dopo l'offerta peggiora.",
		"Puoi ancora arrenderti. Tra un attimo non varrà più.",
	},
	["cls.warrior.battle.w28.foe.012"] = {
		"Gli occhi morti non tradiscono niente. Guarda le giunture.",
		"Non ha paura. La paura tradisce un nemico, e questo non tradisce nulla.",
	},
	["cls.warrior.battle.w28.foe.013"] = {
		"arriccia il naso all'odore di tomba e ci entra lo stesso.",
		"avanza nel tanfo stantio di terra vecchia senza rallentare.",
		"si lascia investire dal puzzo di sepolcro e non gli concede un passo.",
	},
	["cls.warrior.battle.w28.foe.014"] = {
		"Sdraiati. Hai già fatto pratica.",
		"Torna sottoterra. La strada la conosci.",
		"Stavolta resta giù. Sforzati un po'.",
	},
	["cls.warrior.battle.w28.foe.015"] = {
		"Niente dolore a rallentarlo. Allora lo smonto.",
		"Il dolore non lo ferma, perché non lo sente. Lo fermerà solo romperlo.",
		"Fargli male non serve. Va disfatto, un pezzo dopo l'altro, finché non resta in piedi niente.",
	},
	["cls.warrior.battle.w28.foe.016"] = {
		"Torna nel tuo abisso. Ti accompagno io alla porta.",
		"Da qualunque buco tu venga, ci torni a pezzi.",
		"Fuori dal buio da cui vieni, e dritto di nuovo dentro.",
	},
	["cls.warrior.battle.w28.foe.017"] = {
		"Vuole la mia paura: è quello il pasto. Non gliela servo.",
		"Non ascoltarlo. Qualunque cosa dica, vuole entrarti in testa prima.",
		"Si nutre di paura. Allora fallo digiunare.",
	},
	["cls.warrior.battle.w28.foe.018"] = {
		"sputa di lato, come per togliersi un sapore che il demone ha lasciato nell'aria.",
		"serra la mascella contro il puzzo di zolfo e avanza.",
	},
	["cls.warrior.battle.w28.foe.019"] = {
		"Non faccio patti. Non ho niente che tu possa comprare.",
		"Offrimi quel che vuoi. Ho una sola risposta, e pesa.",
		"Tieniti le promesse. Ne ho sentite di migliori da un mercante.",
	},
	["cls.warrior.battle.w28.foe.020"] = {
		"Torna a essere sassi. O una pozzanghera. Non sottilizzo.",
		"Torna a quello che eri: pietra, onda, fiamma. Scegli tu.",
		"Ti rimetto per terra, dov'è il tuo posto. A pezzetti.",
	},
	["cls.warrior.battle.w28.foe.021"] = {
		"socchiude gli occhi davanti a quella forma che cambia e sceglie un centro.",
		"cerca nella massa in movimento qualcosa che somigli a un centro, poi lo sceglie.",
	},
	["cls.warrior.battle.w28.foe.022"] = {
		"Niente occhi da leggere, niente piedi da guardare. Dovrò impararlo col filo.",
		"Niente mi dice dove andrà. Allora lo scopro nel modo più duro.",
		"Non ha una faccia che lo tradisca. Colpiscilo e guarda cosa fa.",
	},
	["cls.warrior.battle.w28.foe.023"] = {
		"Qualunque sia la tua materia, si spacca.",
		"Fuoco, pietra o acqua: colpita forte, ogni cosa si sparpaglia.",
	},
	["cls.warrior.battle.w28.foe.024"] = {
		"Le sue ginocchia sono all'altezza dei miei occhi. Bene: si comincia da lì.",
		"Tutto quello che conta è fuori portata. Le gambe no.",
		"Non guardare in alto. È da lassù che arrivano i guai. Lavora in basso.",
	},
	["cls.warrior.battle.w28.foe.025"] = {
		"Quaggiù! No, più in basso. Continua a cercare.",
		"Lo so, sono poca roba. Le cose piccole finiscono tra i piedi, e mordono.",
		"Occhio ai piedi. Sono quella cosa che continui a scavalcare.",
	},
	["cls.warrior.battle.w28.foe.026"] = {
		"alza la testa per misurarne tutta l'altezza, poi riporta lo sguardo alle caviglie e lo tiene lì.",
		"guarda in alto una volta, fino in cima, poi punta la caviglia più vicina.",
	},
	["cls.warrior.battle.w28.foe.027"] = {
		"Guardami pure dall'alto. Sono io che salgo.",
		"Creatura superba. Anche la superbia ha un punto molle.",
		"Disprezzami pure. Il disprezzo non ha mai deviato un filo.",
	},
	["cls.warrior.battle.w28.foe.028"] = {
		"Guarda la testa. Quando si ritrae, mettiti di fianco, mai davanti.",
		"Le fauci dicono tutto. Stai fuori dalla linea della bocca.",
		"Mai dove punta la bocca. Di fianco, sempre di fianco.",
	},
	["cls.warrior.battle.w28.foe.029"] = {
		"ascolta per un istante il cigolio degli ingranaggi, come per contare il ritmo dei colpi.",
		"piega la testa verso il clangore, prendendo il tempo alla macchina.",
	},
	["cls.warrior.battle.w28.foe.030"] = {
		"Qualcuno ti ha costruito. Il reclamo lo porto io.",
		"Chi ti ha montato ha saltato la parte sulla paura. Peccato: serve.",
		"Costruito, non nato. Tu almeno hai qualcuno a cui dare la colpa.",
	},
	["cls.warrior.battle.w28.foe.031"] = {
		"Stesso colpo, stesso tempo. Trova il buco nel giro.",
		"Si ripete. Le macchine si ripetono sempre. Impara lo schema ed entra nel varco.",
		"Conta i suoi tempi. Nel vuoto, entra.",
	},
	["cls.warrior.battle.w28.foe.032"] = {
		"Qualunque cosa sia, ha già deciso. Anch'io.",
		"Non c'è tempo di chiedersi cosa sia. È qui: basta questo.",
	},
	["cls.warrior.battle.w28.foe.033"] = {
		"Allora tu e io. So già su chi punto.",
		"Tu o io. Ho una preferenza.",
		"Solo noi due. Buona compagnia, per poco.",
	},
	["cls.warrior.battle.w28.foe.034"] = {
		"studia il nemico per la durata di un passo, poi smette di studiarlo.",
		"prende le misure all'avversario con un'unica occhiata, da cima a fondo.",
		"fa scorrere lo sguardo sul nemico, dalla testa a terra, e ha finito di guardare.",
	},
	["cls.warrior.battle.w28.foe.035"] = {
		"Ogni nemico si regge su una sola forza. Trovala. Portagliela via.",
		"Ogni avversario ha una cosa di cui va fiero. Scoprila e toglila di mezzo.",
	},
	["cls.warrior.battle.w28.foe.036"] = {
		"Non mi serve sapere cosa sei. Solo dove sei.",
		"Cosa sei non m'importa. Il problema è dove sei.",
		"Nome, razza, motivi: tienteli. Basta che non ti muovi.",
	},
	["cls.warrior.battle.w28.foe.037"] = {
		"È stato il nemico a cercarmi. In qualche modo è più facile.",
		"L'ha scelto l'altro. A me tocca solo chiudere la faccenda.",
	},
	["cls.warrior.battle.w28.foe.038"] = {
		"tace e si fa immobile, ogni senso puntato sul nemico.",
		"ammutolisce, e tutta la sua attenzione si stringe sulla cosa che ha davanti.",
	},
	["cls.warrior.battle.w28.foe.039"] = {
		"Un piacere. Breve.",
		"Ciao. Addio. Saltiamo la parte in mezzo.",
		"Un vero piacere. Non affezionarti.",
	},
	["cls.warrior.battle.w28.foe.040"] = {
		"Niente odio. L'odio mira male.",
		"Non mi serve odiare questo nemico. L'odio colpisce largo e lascia la porta aperta.",
	},
	["cls.warrior.battle.w28.foe.041"] = {
		"Fammi vedere prima la tua mossa migliore. È questione di educazione.",
		"Avanti, il tuo trucco migliore. Te ne concedo uno.",
		"Comincia tu, allora. Voglio vedere a cosa rispondo.",
	},
	["cls.warrior.battle.w28.foe.042"] = {
		"fa al nemico un cenno secco del capo e alza l'arma.",
		"si piazza di fronte al nemico e gli rivolge un cenno breve e civile, come a uno sconosciuto su un ponte stretto.",
	},
	["cls.warrior.battle.w28.foe.043"] = {
		"si sposta di lato, tenendo la portata del nemico sul lato corazzato.",
		"gira di mezzo passo a sinistra, per mettere il lato forte del nemico dove fa meno danno.",
	},
	["cls.warrior.battle.w28.foe.044"] = {
		"Scegliti un posto. Ti ci metto io.",
		"Scegli dove preferisci cadere. Ti ci porto di persona.",
		"Dovunque tu finisca, l'ho scelto prima io.",
	},
	["cls.warrior.battle.w28.foe.045"] = {
		"Sei un guaio, eh? Ne ho portato uno anch'io.",
		"Guai in arrivo. Bene: pure io.",
		"Altri guai. Meno male che ne ho una scorta.",
	},
	["cls.warrior.battle.w28.foe.046"] = {
		"squadra il nemico come un falegname una trave: dov'è la venatura, dov'è il nodo.",
		"osserva il nemico come legna da spaccare, in cerca della venatura.",
	},
	["cls.warrior.battle.w28.foe.047"] = {
		"Tutto ciò che combatte vuole qualcosa. Questo vuole passare attraverso me.",
		"Vuole qualcosa: cibo, terreno, la mia pelle. Io lo voglio fuori dai piedi.",
	},
	["cls.warrior.battle.w28.foe.048"] = {
		"Mi spiace che tocchi a te. Doveva toccare a qualcuno.",
		"Niente contro di te. Era il tuo turno, tutto qui.",
		"Di tutto quello che potevo incontrare, proprio te. Sfortuna per uno dei due.",
	},
	["cls.warrior.battle.w28.foe.049"] = {
		"nota come si muove il nemico, il peso, l'inclinazione, e adatta la presa di conseguenza.",
		"risponde all'inclinazione del nemico con una propria.",
	},
	["cls.warrior.battle.w28.foe.050"] = {
		"Tutto ha un lato cieco. Trova quello di questo.",
		"Di qualunque specie sia, ha un davanti e un dietro. A me interessa il dietro.",
	},
	["cls.warrior.battle.w28.foe.051"] = {
		"Niente chiacchiere, quindi. A me sta bene.",
		"Risolviamola da creature ragionevoli. Cioè male.",
		"Niente trattative, dunque. Peccato. Tanto parlo malissimo.",
	},
	["cls.warrior.battle.w28.foe.052"] = {
		"Denti, artigli, ferro, fuoco: porta quello con cui combatti.",
		"Vieni con tutto. Non tenere niente per dopo.",
	},
	["cls.warrior.battle.w28.foe.053"] = {
		"individua subito il lato debole del nemico e ci scivola incontro.",
		"scivola verso il lato che il nemico sembra proteggere meno.",
		"trova il fianco che il nemico copre peggio e ci si sposta, senza fretta.",
	},
	["cls.warrior.battle.w28.foe.054"] = {
		"Non sa niente di me. Sfruttalo subito.",
		"Qualunque cosa sia, non mi ha mai visto combattere. È il mio unico vantaggio, e svanisce presto.",
	},
	["cls.warrior.battle.w28.foe.055"] = {
		"Niente di personale. Be', adesso un pochino sì.",
		"Un attimo fa non avevo niente contro di te.",
	},
	["cls.warrior.battle.w28.foe.056"] = {
		"guarda il nemico con la pazienza piatta di chi fa la fila dal fabbro.",
		"considera il nemico senza fretta, come la prossima faccenda di una lunga lista.",
	},
	["cls.warrior.battle.w28.foe.057"] = {
		"Non guardarlo tutto. Guarda la parte che ti colpirà.",
		"Lascia stare la stazza. Guarda la parte che si muove per prima.",
	},
	["cls.warrior.battle.w28.foe.058"] = {
		"Tu hai fretta. Io no. Indovina chi detta il ritmo.",
		"Piano. Ci arrivi. Io da qui non mi muovo.",
	},
	["cls.warrior.battle.w28.foe.059"] = {
		"tiene la linea dell'arma sul nemico, da qualunque parte si giri.",
		"segue il nemico con la testa dell'arma, senza mai lasciarla uscire di linea.",
	},
	["cls.warrior.battle.w28.foe.060"] = {
		"Brutto. A dire il vero, nemmeno io sono al mio meglio.",
		"Non un bello spettacolo. D'altra parte, nessuno vorrebbe farmi un ritratto.",
	},
	["cls.warrior.battle.w28.foe.061"] = {
		"{target}. Detto ad alta voce non fa così paura.",
		"{target}: ecco con chi ho a che fare.",
	},
	["cls.warrior.battle.w28.foe.062"] = {
		"{target}. Sapere come si chiama non lo rende più piccolo.",
		"{target}: un nome, non un motivo per avere paura.",
	},
	["cls.warrior.battle.w28.hold.001"] = {
		"Questo pezzo di terra è già preso.",
		"Io sto qui. Tutto il mio ragionamento è questo.",
		"Il posto è occupato. Cercatene un altro.",
	},
	["cls.warrior.battle.w28.hold.002"] = {
		"Il peso sulle piante dei piedi, non sui talloni. I talloni servono ad andarsene.",
		"Via dai talloni. Nessuno ha mai tenuto niente stando sui talloni.",
	},
	["cls.warrior.battle.w28.hold.003"] = {
		"allarga di mezzo passo il piede arretrato e smette del tutto di muoversi.",
		"si fa immobile dalle ginocchia in giù, come se il terreno avesse afferrato i suoi stivali.",
	},
	["cls.warrior.battle.w28.hold.004"] = {
		"Tenetemi tra voi e quello. È l'unica regola.",
		"Una regola sola: io sto in mezzo. Sistematevi intorno a questo.",
	},
	["cls.warrior.battle.w28.hold.005"] = {
		"Non inseguire. Lascia che venga alla guardia: è lì che sono più forte.",
		"Inseguire è il modo in cui le file si aprono. Resta. Fallo venire qui.",
		"Fermi lì, piedi. Che sia lui a venire in visita.",
	},
	["cls.warrior.battle.w28.hold.006"] = {
		"fa un passo di lato per chiudere il varco tra sé e il compagno più vicino, la guardia alta.",
		"si porta proprio davanti agli altri prima che arrivi il primo colpo.",
	},
	["cls.warrior.battle.w28.hold.007"] = {
		"Io non mi muovo. Questi stivali li ho pagati cari.",
		"Spostarmi? Ci hanno provato in tanti. Gli stivali sono ancora lì.",
		"Questi stivali restano qui. Il resto di me è d'accordo.",
	},
	["cls.warrior.battle.w28.hold.008"] = {
		"Tutto quello che mi supera finisce su qualcuno più fragile. Quindi non passa niente.",
		"Dietro di me nessuno viene toccato. L'ho detto; adesso lo mantengo.",
	},
	["cls.warrior.battle.w28.hold.009"] = {
		"porta l'arma in guardia alta e la tiene lì, paziente come un cippo di confine.",
		"alza la guardia e si limita ad aspettare, la cosa più immobile in vista.",
	},
	["cls.warrior.battle.w28.hold.010"] = {
		"Restate al mio riparo. È l'armatura più economica che ci sia.",
		"Lavorate coperti dalla mia schiena. Se ne uscite, siete per conto vostro.",
	},
	["cls.warrior.battle.w28.hold.011"] = {
		"Qualunque cosa costi, la pago io prima di tutti. È il mestiere.",
		"Se qualcosa deve rompersi, che si rompa su di me e non alle mie spalle.",
	},
	["cls.warrior.battle.w28.hold.012"] = {
		"tiene i gomiti stretti e la guardia chiusa, rifiutando ogni apertura che il nemico propone.",
		"ignora una finta senza battere ciglio, la guardia immobile.",
	},
	["cls.warrior.battle.w28.hold.013"] = {
		"Aggirami, se trovi da che parte.",
		"C'è una strada più lunga. Passa anche quella da me.",
		"Ogni strada che passa di qui passa per questo punto. Il punto sono io.",
	},
	["cls.warrior.battle.w28.hold.014"] = {
		"Badate ai fianchi; il fronte è mio.",
		"Voi guardate i lati. Il fronte è occupato: da me.",
	},
	["cls.warrior.battle.w28.hold.015"] = {
		"si piazza nel punto più stretto tra il nemico e gli altri.",
		"si mette di sbieco verso il nemico, così che chiunque cerchi gli altri debba prima superare la sua guardia.",
	},
	["cls.warrior.battle.w28.hold.016"] = {
		"La voglia di fare un passo indietro arriva sempre. Notala. Non fare quel passo.",
		"I piedi vogliono arretrare. Che vogliano pure.",
	},
	["cls.warrior.battle.w28.hold.017"] = {
		"Io resto qui. Fai con calma. Anzi, no.",
		"Vieni quando vuoi. Io non me ne vado.",
	},
	["cls.warrior.battle.w28.hold.018"] = {
		"sfiora il terreno una volta col filo dell'arma prima di alzarla, come per tracciare un confine.",
		"traccia una breve riga per terra con la punta dell'arma e ci si mette sopra.",
	},
	["cls.warrior.battle.w28.hold.019"] = {
		"Voi pensate alle cose furbe. Io penso a stare in piedi.",
		"A voi il lavoro di fino. A me il turno da palo.",
	},
	["cls.warrior.battle.w28.hold.020"] = {
		"Mani tranquille. Piedi tranquilli. Che il rumore lo faccia l'altro.",
		"Anche la calma è una guardia. Tienila alta.",
	},
	["cls.warrior.battle.w28.hold.021"] = {
		"si sposta di mezzo passo per coprire il fianco scoperto di un compagno, senza staccare gli occhi dal nemico.",
		"rientra in linea accanto agli altri, la guardia accostata alla loro.",
	},
	["cls.warrior.battle.w28.hold.022"] = {
		"Non mi serve vincere. Mi serve non muovermi. Sono due cose diverse.",
		"Vincere è facoltativo. Restare qui no.",
		"Il mio compito non è vincere. È esserci ancora quando finisce.",
	},
	["cls.warrior.battle.w28.hold.023"] = {
		"Colpisce più forte. Allora io tengo più a lungo. È l'unico conto che so fare.",
		"Più forte, sì. La forza finisce. La cocciutaggine no.",
	},
	["cls.warrior.battle.w28.hold.024"] = {
		"Piano e con attenzione. Questo gli errori li fa pagare. Non farne.",
		"Uno grosso. Niente eroismi. Solo il lavoro, fatto bene.",
	},
	["cls.warrior.battle.w28.hold.025"] = {
		"Chi sa curare, resti indietro. Lo tengo occupato io.",
		"Chi ricuce le ferite stia dietro e non dia nell'occhio. L'attrazione principale sono io.",
	},
	["cls.warrior.battle.w28.hold.026"] = {
		"{target}. Dovrai passare attraverso, e attraverso ci sono io.",
		"Senti, {target}: qui ti fermi.",
	},
	["cls.warrior.battle.w28.hold.027"] = {
		"Conta i colpi che finiscono sulla guardia, non su di me. È quello il punteggio vero.",
		"Ogni colpo che si mangia la guardia è uno in meno per me. Continua a nutrirla.",
	},
	["cls.warrior.battle.w28.hold.028"] = {
		"incassa di striscio sulla guardia e non cede terreno, nemmeno di un passettino.",
		"assorbe il primo colpo senza spostarsi, mascella serrata, i piedi esattamente dov'erano.",
	},
	["cls.warrior.battle.w28.hold.029"] = {
		"Dicono che sia difficile spostarmi. Mettiamo alla prova la voce.",
		"Mi danno per inamovibile. Mi spiacerebbe deludere qualcuno.",
	},
	["cls.warrior.battle.w28.hold.030"] = {
		"Se vuole loro, dovrà volere me di più. Fai in modo che mi voglia.",
		"Sii la cosa più rumorosa, più vicina e più irritante che ci sia.",
	},
	["cls.warrior.battle.w28.hold.031"] = {
		"si abbassa in una posizione difensiva, l'arma tenuta corta, e invita il nemico a provarci.",
		"passa a una postura guardinga, peso indietro, ogni linea del corpo che dice no.",
	},
	["cls.warrior.battle.w28.hold.032"] = {
		"Io tengo. Tu ti spezzi. Funziona così.",
		"Resisto io. Dovrà cedere qualcos'altro.",
		"Qui qualcosa deve cedere. Io no.",
	},
	["cls.warrior.battle.w28.hold.033"] = {
		"Tenere fa più male che colpire. È sempre stato così. Tieni lo stesso.",
		"Il braccio che para paga per quello che colpisce. Paga.",
		"Incassare è il lavoro. Restituire è la paga.",
	},
	["cls.warrior.battle.w28.hold.034"] = {
		"lancia un breve avvertimento alle proprie spalle e si mette in mezzo per prendere il colpo destinato a un altro.",
		"capisce dove punta il nemico e ci arriva prima, la guardia alta.",
	},
	["cls.warrior.battle.w28.hold.035"] = {
		"Qui c'è una linea. Io non la passo, e nemmeno tu.",
		"C'è una linea, qui. Ci sto sopra io.",
	},
	["cls.warrior.battle.w28.hold.036"] = {
		"Guardia stretta, movimenti piccoli. Guai grossi per chi ci prova.",
		"Più la guardia è stretta, meno c'è da colpire.",
	},
	["cls.warrior.battle.w28.hold.037"] = {
		"lascia che sia il nemico a venire sull'arma, invece di andarlo a cercare.",
		"aspetta col filo teso in avanti, costringendo il nemico a coprire l'ultimo tratto.",
	},
	["cls.warrior.battle.w28.hold.038"] = {
		"Tenete la linea con me. Nessuno arretra per conto suo.",
		"Spalla a spalla. Se cede uno, paghiamo tutti.",
	},
	["cls.warrior.battle.w28.hold.039"] = {
		"Non c'è niente di eroico nello stare fermi sotto i colpi. Qualcuno deve farlo.",
		"È la parte pesante e noiosa del mestiere. Mi riesce bene. Vorrei che mi piacesse di più.",
	},
	["cls.warrior.battle.w28.hold.040"] = {
		"si scrolla di dosso il primo colpo con un grugnito di blanda protesta e non si sposta.",
		"incassa il primo colpo come un'osservazione che non condivide, e resta dov'è.",
	},
	["cls.warrior.battle.w28.hold.041"] = {
		"Ballare con me è una pena. Non mi muovo.",
		"Il gioco di gambe non ti servirà. Io non ballo.",
		"Saltella quanto vuoi. Quando atterri, sono qui.",
	},
	["cls.warrior.battle.w28.hold.042"] = {
		"La lunga pratica mi ha insegnato quanto peso regge questa guardia. Non un grammo di più.",
		"So al grammo cosa sopporta questa guardia. Non chiederle oltre.",
	},
	["cls.warrior.battle.w28.hold.043"] = {
		"tace dietro la guardia, tutta la persona raccolta nell'attesa.",
		"si raccoglie dietro l'arma finché di sé non resta quasi niente da colpire.",
	},
	["cls.warrior.battle.w28.hold.044"] = {
		"Chi mi passa davanti si becca una ramanzina dopo.",
		"State dietro, o mi fermo a sgridarvi a metà scontro. Non lo vuole nessuno.",
	},
	["cls.warrior.battle.w28.hold.045"] = {
		"Tieni il centro. Il resto sono solo bordi.",
		"Tieniti il mezzo. Chi ha il mezzo ha lo scontro.",
	},
	["cls.warrior.battle.w28.hold.046"] = {
		"lancia un'occhiata indietro, vede dove sono tutti, e non si volta più.",
		"controlla le posizioni del gruppo con un solo giro di testa e si sistema di conseguenza.",
	},
	["cls.warrior.battle.w28.hold.047"] = {
		"Qualunque cosa tu cerchi, io ci sto davanti.",
		"Vuoi passare? Il pedaggio sono io, e costo caro.",
	},
	["cls.warrior.battle.w28.hold.048"] = {
		"Che si consumi sulla guardia. Chi è stanco diventa onesto.",
		"Ogni colpo sprecato sulla guardia è uno in meno dopo.",
	},
	["cls.warrior.battle.w28.hold.049"] = {
		"si sistema dietro la guardia con l'aria di chi è pronto a restare un bel po'.",
		"si accomoda dietro l'arma, come se lo scontro fosse una lunga fila d'attesa.",
	},
	["cls.warrior.battle.w28.hold.050"] = {
		"Calma, tutti. Nessuno scappa, nessuno si butta.",
		"Piano. Restate al vostro posto. Che venga lui da noi.",
	},
	["cls.warrior.battle.w28.hold.051"] = {
		"Tieni la guardia. Tienila e basta. Il resto lo imparo dopo.",
		"Non scappare, non bloccarti. Per ora la lezione è tutta qui.",
	},
	["cls.warrior.battle.w28.hold.052"] = {
		"Spingi quanto vuoi. Sono quasi tutto ferro e ripicca.",
		"Spingi pure. Qua dentro c'è solo ferro e cocciutaggine.",
	},
	["cls.warrior.battle.w28.hold.053"] = {
		"squadra le spalle e abbassa il mento, in assetto per uno scambio lungo.",
		"nasconde il mento dietro la guardia, spalle dritte, in attesa che qualcuno ci si appoggi contro.",
	},
	["cls.warrior.battle.w28.hold.054"] = {
		"Piedi fermi, guardia, attesa. La pazienza costa meno del sangue.",
		"Aspettare non costa niente. Avere fretta costa denti.",
	},
	["cls.warrior.battle.w28.hold.055"] = {
		"Stringetevi! Dai varchi passa il dolore.",
		"Più vicini. Ogni varco è un invito.",
	},
	["cls.warrior.battle.w28.hold.056"] = {
		"tiene ferma la guardia anche quando il primo colpo scuote le braccia fino alle spalle.",
		"lascia che l'urto risalga le braccia e scenda nel terreno, e resta in piedi.",
	},
	["cls.warrior.battle.w28.hold.057"] = {
		"I piedi sono la radice, le braccia solo rami. Cura la radice.",
		"Gambe salde, braccia sciolte. Si tiene dal basso in su.",
	},
	["cls.warrior.battle.w28.odds.001"] = {
		"Supponi che sia più forte. Se sbagli, non hai perso niente.",
		"Più bravo di me o meno? Lo dirà il primo scambio. Fino ad allora, supponi di sì.",
	},
	["cls.warrior.battle.w28.odds.002"] = {
		"Qualcuno sta per avere una sorpresa. Spero sia tu.",
		"Uno dei due sta per stupirsi. La mia moneta è su di te.",
	},
	["cls.warrior.battle.w28.odds.003"] = {
		"pesa il nemico a occhio e tiene il verdetto per sé.",
		"soppesa il nemico con un'occhiata, come un mugnaio un sacco, senza tradire nulla.",
	},
	["cls.warrior.battle.w28.odds.004"] = {
		"Saprò quanto vale dopo il primo scambio. Prima no.",
		"Grande o piccolo, non conta finché non mi colpisce una volta. Poi saprò.",
	},
	["cls.warrior.battle.w28.odds.005"] = {
		"Veloce o forte. Quasi tutto è l'una cosa, non entrambe. Scopri quale.",
		"Prima domanda: rapido o pesante? Il resto viene dopo.",
		"Velocità o peso? Tra un attimo lo mostrerà. Preparati a tutte e due.",
	},
	["cls.warrior.battle.w28.odds.006"] = {
		"Alla pari, direi. Mi è sempre piaciuto alla pari.",
		"Partita pari, a occhio. Le preferisco così.",
	},
	["cls.warrior.battle.w28.odds.007"] = {
		"Le probabilità sono roba da giocatori. Io ho solo il prossimo colpo.",
		"Lascia perdere i calcoli. Quelli li fa chi guarda da dietro la staccionata.",
	},
	["cls.warrior.battle.w28.odds.008"] = {
		"accenna mezzo passo, solo per vedere come risponde il nemico.",
		"mette alla prova il nemico con mezzo passo avanti e guarda cosa ne fa.",
		"regala al nemico una piccola finta partenza e ne studia la risposta.",
	},
	["cls.warrior.battle.w28.odds.009"] = {
		"Sconosciuti, da tutte e due le parti. Si parte pari.",
		"Non conosco ancora i suoi trucchi. Lui non conosce i miei. È giusto così.",
	},
	["cls.warrior.battle.w28.odds.010"] = {
		"Hai l'aria tosta. Le arie, con me, hanno già mentito.",
		"Sembri un osso duro. Le apparenze mi hanno già preso in giro.",
	},
	["cls.warrior.battle.w28.odds.011"] = {
		"Leggilo, non temerlo. La paura tira a indovinare; leggere sa.",
		"La paura indovina e basta. È leggere il nemico che mi dice qualcosa.",
	},
	["cls.warrior.battle.w28.odds.012"] = {
		"accoglie la prima mossa del nemico con un piccolo cenno, come se fosse andata come previsto.",
		"osserva la prima mossa del nemico e annuisce appena, come a una conferma.",
	},
	["cls.warrior.battle.w28.odds.013"] = {
		"Se sembra innocuo, guardalo due volte.",
		"Quelli che sembrano innocui sono quelli che sorveglio di più.",
	},
	["cls.warrior.battle.w28.odds.014"] = {
		"Non so quanto vali. Tra un attimo lo saprò.",
		"Quanto vali? Scopriamolo nel modo più rapido.",
		"Sei forte? Tra poco avrò la risposta.",
	},
	["cls.warrior.battle.w28.odds.015"] = {
		"confronta la portata del nemico con la propria e si sposta di un quarto di passo per rimediare.",
		"misura la portata del nemico sulla propria e si aggiusta.",
	},
	["cls.warrior.battle.w28.odds.016"] = {
		"Io scommetterei su di me. Ma sono di parte.",
		"Puntate pure. Io ho messo tutto su di me.",
		"Se qualcuno scommette, i miei soldi vanno a quello in armatura.",
	},
	["cls.warrior.battle.w28.odds.017"] = {
		"Non può usare quello che non arriva a toccare.",
		"Qualunque sia la sua forza, deve arrivare a me per usarla. Rendiglielo difficile.",
	},
	["cls.warrior.battle.w28.odds.018"] = {
		"fa il conto della minaccia in un'occhiata, arti e armi, e sembra archiviare il totale.",
		"conta in un solo sguardo tutto ciò con cui il nemico può fare male.",
	},
	["cls.warrior.battle.w28.odds.019"] = {
		"Comunque vada, non sarà noioso.",
		"Vinca chi vinca, nessuno si annoierà.",
	},
	["cls.warrior.battle.w28.odds.020"] = {
		"Troppa fiducia o troppi pensieri? Quasi ogni nemico pende da una parte.",
		"Chi è forte si fida della forza e smette di pensare. Chi è debole pensa troppo. Questo cos'è?",
	},
	["cls.warrior.battle.w28.odds.021"] = {
		"Prendimi pure le misure. Io le tue le ho già prese.",
		"Finito di misurarmi? Io con te ho chiuso da un pezzo.",
	},
	["cls.warrior.battle.w28.odds.022"] = {
		"legge il nemico dal basso: piedi, poi peso, poi il resto.",
		"guarda l'appoggio del nemico più che la faccia, per giudicare quanto bene sta in piedi.",
	},
	["cls.warrior.battle.w28.odds.023"] = {
		"È più forte di me. Quindi niente scambi alla pari: fallo mancare.",
		"Mi supera, d'accordo. L'astuzia batte la forza più spesso di quanto dicano le canzoni.",
		"Mi supera in tutto. Allora non stare dove vuole che io stia.",
	},
	["cls.warrior.battle.w28.odds.024"] = {
		"Sopra il mio livello? Mi è sempre piaciuto arrampicarmi.",
		"Troppo per me, dici? Non ho mai saputo contare.",
		"Più in alto di me? Allora allungo il braccio.",
	},
	["cls.warrior.battle.w28.odds.025"] = {
		"chiude la guardia e smette di sprecare movimenti.",
		"stringe la guardia di una tacca, come chi ha davanti qualcosa che lo fa chiaramente da più tempo.",
	},
	["cls.warrior.battle.w28.odds.026"] = {
		"Le gambe vogliono andarsene. Le mani non le lasciano.",
		"Tutto in me dice di andarmene. La parte che tiene l'arma non è d'accordo.",
		"Scappa, dice il corpo. Resta, dice la presa. Di solito vince la presa.",
	},
	["cls.warrior.battle.w28.odds.027"] = {
		"Ne vinceresti nove su dieci. Vediamo la decima.",
		"Sei meglio di me, si vede. Io resto lo stesso.",
	},
	["cls.warrior.battle.w28.odds.028"] = {
		"Mi supera. Allora occhi aperti: questa è la lezione che costa.",
		"Un nemico così insegna più in un minuto che un mese di esercizi.",
	},
	["cls.warrior.battle.w28.odds.029"] = {
		"Scappa. Non ti inseguo.",
		"Vattene, su. Con te non ho niente da dimostrare.",
		"Girati e vai. Nessuno la chiamerà vigliaccheria. Io no di certo.",
	},
	["cls.warrior.battle.w28.odds.030"] = {
		"Più debole di me. È proprio allora che mi distraggo. Stavolta no.",
		"Un nemico piccolo non rende al sicuro un guerriero distratto.",
	},
	["cls.warrior.battle.w28.odds.031"] = {
		"abbassa un poco l'arma, quasi a scusarsi, ma mantiene la guardia.",
		"avanza senza fretta, come se questa lotta chiedesse ben poco.",
	},
	["cls.warrior.battle.w28.odds.032"] = {
		"Coraggio ne hai. Giudizio, meno.",
		"Fra tutti, proprio me hai scelto? Che fegato.",
	},
	["cls.warrior.battle.w28.odds.033"] = {
		"Non c'è partita. La cosa più gentile è fare presto.",
		"Non ha mai avuto speranze. Almeno farò in fretta.",
		"Non può vincere. Allora non farla durare.",
	},
	["cls.warrior.battle.w28.odds.034"] = {
		"Non dovresti prendertela con qualcuno della tua taglia?",
		"Ci andrò piano. Più piano. Un po'.",
	},
	["cls.warrior.battle.w28.odds.035"] = {
		"Questo non è come gli altri. Tutto quello che so, tutto, adesso.",
		"Niente pigrizia, niente sprechi. Qui ogni mossa conta.",
		"Uno vero. Dimentica le abitudini comode: qui ti fanno ammazzare.",
	},
	["cls.warrior.battle.w28.odds.036"] = {
		"guarda a lungo questo nemico e smette di sorridere.",
		"prende le misure al nemico e, per una volta, non ha fretta.",
	},
	["cls.warrior.battle.w28.odds.037"] = {
		"Ah. Sei tu il motivo per cui gli altri erano nervosi.",
		"Ecco chi tiene in riga tutti gli altri.",
	},
	["cls.warrior.battle.w28.odds.038"] = {
		"È il tipo che chiude le carriere. Allora conviene essere bravi.",
		"Un nemico che ha ucciso guerrieri migliori di me, probabilmente. Combatti di conseguenza.",
	},
	["cls.warrior.battle.w28.odds.039"] = {
		"D'accordo. Adesso ti do tutto quello che ho.",
		"Ecco, ora sì che ascolto.",
	},
	["cls.warrior.battle.w28.onset.001"] = {
		"Dentro, ancora niente. La furia parte da zero ogni volta, e aspetta di essere pagata.",
		"Vuoto. Il primo scambio deve comprare tutto il resto.",
	},
	["cls.warrior.battle.w28.onset.002"] = {
		"Forgia spenta. Prima bisogna battere qualcosa, poi si comincia a lavorare.",
		"Niente calore, per ora. Un buon colpo e le braci si svegliano.",
	},
	["cls.warrior.battle.w28.onset.003"] = {
		"grida prima ancora di muovere un passo, e il suono arriva al nemico con un passo d'anticipo.",
		"lascia partire il grido per primo e gli corre dietro, come per raggiungerlo.",
	},
	["cls.warrior.battle.w28.onset.004"] = {
		"Il grido non è per il nemico. È per le mie braccia: l'attesa è finita.",
		"Prima il grido. Le braccia lo sentono prima di chiunque altro.",
	},
	["cls.warrior.battle.w28.onset.005"] = {
		"Quel ruggito era per voi. Colpite più forte!",
		"Quel grido è vostro, di tutti. Mettetelo nelle braccia!",
		"Ascoltatemi e picchiate più duro. Un grido serve solo a questo!",
	},
	["cls.warrior.battle.w28.onset.006"] = {
		"Non serve che il primo colpo sia bello. Serve che parta.",
		"Lascia stare l'apertura pulita. Pensa a essere tu ad aprire.",
	},
	["cls.warrior.battle.w28.onset.007"] = {
		"ha già l'arma alzata prima che il suo viso se ne accorga.",
		"alza l'arma e si gira, e solo dopo l'espressione del viso cambia.",
	},
	["cls.warrior.battle.w28.onset.008"] = {
		"La commissione, il ginocchio dolente, il conto del fabbro: spariti in un lampo.",
		"Un attimo fa pensavo a un conto da pagare. Che fretta ha avuto di sparire.",
	},
	["cls.warrior.battle.w28.onset.009"] = {
		"Primo passo corto. Quelli lunghi sono per chi ama cadere.",
		"Passo iniziale piccolo. Quelli grandi servono per scappare.",
		"Passo breve, in avanti. Uno lungo regala al nemico il mio equilibrio.",
	},
	["cls.warrior.battle.w28.onset.010"] = {
		"solleva il tallone arretrato di un dito da terra e porta il peso sull'avampiede.",
		"si alza appena sulle punte, i talloni che sfiorano il suolo.",
	},
	["cls.warrior.battle.w28.onset.011"] = {
		"stringe i denti contro una fitta improvvisa, e la furia sale prima che sia andato a segno un solo colpo.",
		"si irrigidisce per uno strappo interno, e la rabbia arriva subito.",
	},
	["cls.warrior.battle.w28.onset.012"] = {
		"Solo il primo colpo si può progettare. Dopo si improvvisa e basta.",
		"Un colpo studiato, poi tanta improvvisazione. Così sono andati tutti.",
	},
	["cls.warrior.battle.w28.onset.013"] = {
		"Bene, mi hai notato. Era la parte difficile.",
		"Ah, mi hai visto. Splendido. Così risparmio di sbracciarmi.",
	},
	["cls.warrior.battle.w28.onset.014"] = {
		"Quello sguardo che mi fai? Tienitelo stretto. Sta per cambiare.",
		"Conserva quella faccia. Vorrai ricordarti com'era prima.",
	},
	["cls.warrior.battle.w28.onset.015"] = {
		"Tieni il pensiero in sospeso. Qualunque fosse.",
		"Scusa, avevi da fare? Adesso no.",
	},
	["cls.warrior.battle.w28.onset.016"] = {
		"Mi dispiace che tocchi a te. Ma toccherà a te lo stesso.",
		"Niente di personale. Ti è solo toccato stare davanti.",
	},
	["cls.warrior.battle.w28.onset.017"] = {
		"Quel che stava facendo un attimo fa è finito. L'ho interrotto io, prima di tutto.",
		"Un attimo fa aveva le sue faccende. Adesso ha a che fare con me.",
	},
	["cls.warrior.battle.w28.onset.018"] = {
		"C'è un istante, prima del primo colpo, in cui potrei ancora andarmene. Me ne accorgo solo quando è passato.",
		"La strada indietro si chiude col primo colpo. Non la vedo mai chiudersi.",
	},
	["cls.warrior.battle.w28.onset.019"] = {
		"è già in movimento quando il nemico si volta: il primo passo arriva prima dell'ultimo pensiero.",
		"parte in avanti mentre il nemico si sta ancora girando.",
	},
	["cls.warrior.battle.w28.onset.020"] = {
		"Niente furia per i primi colpi. Solo il braccio addestrato, che fa da solo quel che ha imparato.",
		"La rabbia è in ritardo, come sempre. Toccherà all'esercizio coprirla.",
	},
	["cls.warrior.battle.w28.onset.021"] = {
		"Vuota, la furia. Bene: si comincia da capo, senza debiti.",
		"Niente portato da prima. Quel che brucerà qui, l'ha acceso questo scontro.",
	},
	["cls.warrior.battle.w28.onset.022"] = {
		"incassa il primo colpo sulla guardia, e qualcosa nella sua postura si indurisce di colpo.",
		"assorbe la prima botta, e la piega della mascella cambia.",
	},
	["cls.warrior.battle.w28.onset.023"] = {
		"Permesso. Stai proprio in mezzo alla mia commissione.",
		"Scusa tanto. Ti trovi tra me e dove stavo andando.",
	},
	["cls.warrior.battle.w28.onset.024"] = {
		"Non fare quella faccia sorpresa. Ti sto venendo incontro da un pezzo.",
		"Sorpresa? Non è che mi stessi nascondendo.",
	},
	["cls.warrior.battle.w28.onset.025"] = {
		"Saltiamo la parte degli sguardi? Non ci so fare.",
		"Basta occhiatacce. Le gare di sguardi le perdo tutte.",
	},
	["cls.warrior.battle.w28.onset.026"] = {
		"Colpiscilo mentre sta ancora decidendo cosa sono.",
		"Arriva prima che si sia fatto un'idea di me.",
	},
	["cls.warrior.battle.w28.onset.027"] = {
		"Finché non arriva il primo colpo, sono solo due creature che si mancano di rispetto.",
		"Prima del contatto è solo postura. Postura maleducata, ma postura.",
	},
	["cls.warrior.battle.w28.onset.028"] = {
		"Voltati e guardami. Preferisco incontrarti faccia a faccia.",
		"Guardami, allora. Io ti do la mia faccia, tu dammi la tua.",
	},
	["cls.warrior.battle.w28.onset.029"] = {
		"Piede dietro, piede avanti, impugnatura. Se cambio ordine, c'è qualcosa che non va.",
		"Tallone, punta, mani. L'ordine non cambia mai, e mi rimette a posto.",
	},
	["cls.warrior.battle.w28.onset.030"] = {
		"Scegli un punto. Non tutto il nemico: un punto. Poi colpisci quello.",
		"Non guardarlo tutto intero. Trova un posto, e portaci il filo.",
	},
	["cls.warrior.battle.w28.onset.031"] = {
		"Va a segno il primo colpo, e qualcosa in me che sonnecchiava si tira su.",
		"Contatto. Dentro di me, qualcuno che dormiva apre un occhio.",
	},
	["cls.warrior.battle.w28.onset.032"] = {
		"Togliamoci il primo dal pensiero. Dopo vengono meglio.",
		"Il primo è sempre il più goffo. Eccolo.",
	},
	["cls.warrior.battle.w28.onset.033"] = {
		"La paura ha diritto a un secondo. Sempre. Poi il lavoro si prende il resto.",
		"Un guizzo di spavento, proprio all'inizio. Gli concedo il suo momento.",
	},
	["cls.warrior.battle.w28.onset.034"] = {
		"Segnati questo momento. È l'ultimo che hai tutto per te.",
		"Ricordi il silenzio di un attimo fa? Era l'ultimo.",
	},
	["cls.warrior.battle.w28.onset.035"] = {
		"ha l'aria quasi soddisfatta di chi riceve finalmente un compito dopo una lunga, noiosa attesa.",
		"si illumina in viso, come certa gente alla vista di un pasto.",
	},
	["cls.warrior.battle.w28.onset.036"] = {
		"Tra il vederlo e il raggiungerlo, la stanchezza se ne va.",
		"Gli acciacchi tacciono appena parto. Torneranno dopo.",
	},
	["cls.warrior.battle.w28.onset.037"] = {
		"In guardia!",
		"A noi due, allora! Difenditi!",
	},
	["cls.warrior.battle.w28.onset.038"] = {
		"china appena il capo verso il nemico, una cortesia più antica di entrambi, e poi attacca.",
		"concede al nemico un cenno minimo del capo prima di colpire.",
	},
	["cls.warrior.battle.w28.onset.039"] = {
		"Ah. Allora sei tu il motivo degli stivali pesanti.",
		"Ecco perché ho fatto la fatica di mettermi addosso tutto questo.",
	},
	["cls.warrior.battle.w28.onset.040"] = {
		"allarga la posizione un po' più del solito, come chi si regge sul ponte di una nave che rolla.",
		"allarga la posizione di mezzo stivale, come se il terreno tramasse qualcosa.",
	},
	["cls.warrior.battle.w28.onset.041"] = {
		"Non scappare. Inseguire mi riesce peggio che combattere, e mi fa arrabbiare.",
		"Ti prego, non farmi correre. Resta lì e facciamola finita.",
	},
	["cls.warrior.battle.w28.onset.042"] = {
		"Ogni scontro comincia uguale: io che decido un'altra volta che ne vale la pena.",
		"Il primo passo avanti è un piccolo voto. Continuo a votare allo stesso modo.",
	},
	["cls.warrior.battle.w28.onset.043"] = {
		"esita per meno di un istante, quanto basta a vedere nel nemico qualcosa con le sue ragioni, e poi entra.",
		"vede nel nemico, per un attimo, qualcosa con ragioni sue. Poi un bersaglio.",
	},
	["cls.warrior.battle.w28.onset.044"] = {
		"Tieni duro e fammi vedere di che pasta sei!",
		"Fammi vedere cosa sai fare, prima che te lo mostri io.",
	},
	["cls.warrior.battle.w28.onset.045"] = {
		"si piega nel primo passo come per mettere in moto un carro pesante.",
		"si spinge sul piede arretrato come per smuovere qualcosa di incastrato.",
	},
	["cls.warrior.battle.w28.onset.046"] = {
		"Cerchi proprio me? Che fortuna, la tua.",
		"Io? Hai scelto me? Qualcuno doveva avvisarti.",
	},
	["cls.warrior.battle.w28.onset.047"] = {
		"passa dall'immobilità al colpo senza nulla in mezzo che l'occhio possa cogliere.",
		"ha già colpito prima che la posizione abbia finito di essere una posizione.",
	},
	["cls.warrior.battle.w28.onset.048"] = {
		"La paura dice aspetta. Il mestiere dice vai. Vai.",
		"Aspetta, dice una vocina. Troppo tardi, risponde il resto di me.",
	},
	["cls.warrior.battle.w28.onset.049"] = {
		"Gli altri contano sul fatto che il primo colpo sia mio. Fallo rumoroso.",
		"In gruppo il primo colpo spetta a me. Così sanno dove guardare.",
	},
	["cls.warrior.battle.w28.onset.050"] = {
		"lancia un urlo, e tutti quelli a portata d'orecchio stringono un po' di più la presa.",
		"lancia un grido, e da qualche parte alle sue spalle un'arma si alza di più.",
	},
	["cls.warrior.battle.w28.onset.051"] = {
		"sbatte le palpebre una volta, lentamente, e le riapre sullo scontro.",
		"chiude gli occhi per un solo istante e li riapre in guardia.",
	},
	["cls.warrior.battle.w28.onset.052"] = {
		"Ah! Ecco! Adesso le braccia sono sveglie!",
		"Su, braccia! C'è lavoro!",
	},
	["cls.warrior.battle.w28.onset.053"] = {
		"scrolla le spalle, mette da parte qualunque pensiero avesse, e prende in mano lo scontro.",
		"si toglie di dosso la commissione come uno zaino e si volta verso il nemico.",
	},
	["cls.warrior.battle.w28.onset.054"] = {
		"lascia nascere nel petto un suono basso che, mentre la distanza si accorcia, sale fino a diventare un urlo.",
		"comincia a ringhiare a dieci passi e all'ultimo sta urlando.",
	},
	["cls.warrior.battle.w28.onset.055"] = {
		"lascia andare il fiato trattenuto ed è già in movimento prima che sia finito.",
		"espira una volta sola, con forza, e parte.",
	},
	["cls.warrior.battle.w28.onset.056"] = {
		"Il cuore batte un colpo solo, come un pugno sul tavolo, poi si mette al lavoro.",
		"Un colpo forte nel petto, poi il battito trova il passo di marcia.",
	},
	["cls.warrior.battle.w28.onset.057"] = {
		"Il braccio non si fida ancora del primo colpo. Colpisci lo stesso, e che impari.",
		"Ogni primo colpo sembra ancora un tentativo. Tenta forte.",
	},
	["cls.warrior.battle.w28.onset.058"] = {
		"Un tempo qui ci sarebbe stata un'esitazione. Strada facendo, l'allenamento me l'ha tolta.",
		"L'esitazione abitava proprio qui. Non ricordo quando se n'è andata.",
	},
	["cls.warrior.battle.w28.press.001"] = {
		"Il primo scambio va osservato, non vinto. Imparane il ritmo, poi spezzalo.",
		"I primi colpi sono domande. Falle con cura. Ascolta le risposte.",
		"Che mi mostri come combatte. Lo farà una volta sola.",
	},
	["cls.warrior.battle.w28.press.002"] = {
		"Vediamo cosa fai quando qualcuno non arretra.",
		"Quasi tutto smette di spingere quando viene spinto indietro. Vediamo se sei quasi tutto.",
		"Spingimi. Dai. Spingere indietro è il mio mestiere.",
	},
	["cls.warrior.battle.w28.press.003"] = {
		"avanza a ogni colpo, mai indietro, senza lasciare al nemico lo spazio per assestarsi.",
		"continua a guadagnare terreno durante lo scambio, un passo corto per ogni colpo.",
	},
	["cls.warrior.battle.w28.press.004"] = {
		"Il lato sinistro è più debole. L'ho visto. E tu sai che l'ho visto.",
		"Ti tieni sulla sinistra. Peccato. Adesso anch'io.",
	},
	["cls.warrior.battle.w28.press.005"] = {
		"Dentro non c'è ancora niente. Scambi piccoli, guadagnati la rabbia, poi spendila.",
		"Si parte a secco, come sempre. Qualche colpo onesto, e poi si lavora.",
	},
	["cls.warrior.battle.w28.press.006"] = {
		"gira di un solo passo di lato, guardando dove il nemico mette il peso più che cosa brandisce.",
		"prende le misure del nemico con un'unica lunga occhiata, dal basso verso l'alto.",
	},
	["cls.warrior.battle.w28.press.007"] = {
		"Indietro. Indietro. Continua a indietreggiare. Ti dirò io quando fermarti.",
		"Ogni passo che mi cedi me lo tengo. Cedimene un altro.",
		"Così, cedi. Mi prendo tutto quello che hai.",
	},
	["cls.warrior.battle.w28.press.008"] = {
		"Tre cose: dov'è forte, dov'è lento, di cosa ha paura. Trovane due e comincia.",
		"Forte dove? Lento dove? Due risposte bastano per cominciare.",
	},
	["cls.warrior.battle.w28.press.009"] = {
		"respinge il nemico di un passo con una spinta secca, poi lo incalza.",
		"spinge avanti la guardia, con la spalla dietro, e si prende il mezzo passo che si apre.",
	},
	["cls.warrior.battle.w28.press.010"] = {
		"Saltiamo la parte in cui mi metti alla prova? L'esame l'ho già superato.",
		"Inutile tastare il terreno. Ti risparmio la fatica: testa dura, e peso parecchio.",
	},
	["cls.warrior.battle.w28.press.011"] = {
		"Non dargli un attimo per pensare. Anche la pressione è un'arma.",
		"Restagli addosso. La pressione fa metà del taglio.",
	},
	["cls.warrior.battle.w28.press.012"] = {
		"inclina la testa verso il nemico come un fabbro che soppesa un lavoro mal fatto.",
		"squadra il nemico una volta, per niente {g:colpito|colpita}, e sceglie un punto.",
	},
	["cls.warrior.battle.w28.press.013"] = {
		"Colpi corti. Rientro. Colpi corti. Quello grosso arriva quando te lo sei guadagnato.",
		"Colpi piccoli e svelti finché non sbanda. Poi quello pesante.",
	},
	["cls.warrior.battle.w28.press.014"] = {
		"Resta in piedi. Voglio che tu regga fino alla fine.",
		"Non cadere subito. Ho appena cominciato con te.",
		"Stai su. Cadere così presto sarebbe scortese.",
	},
	["cls.warrior.battle.w28.press.015"] = {
		"si porta a ridosso del nemico, sotto i suoi colpi migliori, e lavora da lì.",
		"stringe il nemico finché nessuno dei due ha spazio per colpire bene, ed è proprio ciò che cerca.",
	},
	["cls.warrior.battle.w28.press.016"] = {
		"Qualunque cosa sappia fare meglio, non lasciargliela fare. Toglila di mezzo per prima.",
		"Trova la sua mossa preferita e mettiti dove non può farla.",
	},
	["cls.warrior.battle.w28.press.017"] = {
		"Quando comincio, non mi fermo a vedere come va.",
		"Continuo a venire avanti. Il metodo è tutto qui.",
		"Non rallento per ammirare niente. Te meno che mai.",
	},
	["cls.warrior.battle.w28.press.018"] = {
		"prende un ritmo costante di colpo e rientro, senza fretta, come chi spacca legna.",
		"si mette al lavoro: colpo, rientro, colpo, senza un movimento sprecato.",
		"lavora il nemico con la pazienza ottusa di uno scalpellino che squadra la pietra.",
	},
	["cls.warrior.battle.w28.press.019"] = {
		"Batti ciglio prima tu. Io non lo batto.",
		"Prova pure a farmi sussultare. Ho preso colpi da gente migliore.",
		"Fissami quanto vuoi. Ho una faccia che non si muove.",
	},
	["cls.warrior.battle.w28.press.020"] = {
		"Pressione, non panico. Ogni passo avanti dev'essere un passo che saprei tenere.",
		"Avanza solo su un terreno che valga la pena tenere.",
	},
	["cls.warrior.battle.w28.press.021"] = {
		"resta addosso al nemico più forte, senza lasciargli lo spazio che gli serve.",
		"si tiene così a ridosso che il nemico più forte non riesce a mettere tutto il peso in un colpo.",
	},
	["cls.warrior.battle.w28.press.022"] = {
		"Non ci vorrà molto, e non lo tirerò in lungo.",
		"Svelto e pulito. Non c'è motivo di farla lunga.",
	},
	["cls.warrior.battle.w28.press.023"] = {
		"Con questo non si fa colpo su colpo. Prendine un po', restituiscine un po' di più.",
		"Sarà lunga. Dosati. Il braccio deve arrivare fino in fondo.",
	},
	["cls.warrior.battle.w28.press.024"] = {
		"fissa {target} con uno sguardo fermo e comincia ad avanzare.",
		"si mette in guardia: {target} è lì, e un'occhiata basta a misurarne la portata.",
	},
	["cls.warrior.battle.w28.press.025"] = {
		"{target}, vediamo di che pasta sei. Con calma, pezzo per pezzo.",
		"Fammi vedere cosa sai fare, {target}. Poi tocca a me.",
	},
	["cls.warrior.battle.w28.press.026"] = {
		"Risparmiati pure, se vuoi. Io no.",
		"Il ritmo lo decido io. Prova a starmi dietro.",
		"Il mio ritmo, il mio scontro. Tu sei solo di passaggio.",
	},
	["cls.warrior.battle.w28.press.027"] = {
		"Piano: colpirlo finché non smette. Piano di riserva: uguale, più forte.",
		"Due piani. Finiscono entrambi con lui a terra.",
	},
	["cls.warrior.battle.w28.press.028"] = {
		"risponde a ogni colpo con uno suo, mezzo tempo dopo e un po' più pesante.",
		"restituisce ogni colpo prima che il nemico abbia finito di riprendersi.",
	},
	["cls.warrior.battle.w28.press.029"] = {
		"Lo faccio girare io. Quando gli vedete la schiena, tocca a voi.",
		"Aspettate che lo giri. Poi è tutto vostro, da dietro.",
	},
	["cls.warrior.battle.w28.press.030"] = {
		"Non colpire quello che ti mostra. Colpisci quello che nasconde.",
		"Quello che copre è quello per cui teme. Colpisci lì.",
	},
	["cls.warrior.battle.w28.press.031"] = {
		"sbilancia il nemico con una spinta di piatto, quasi con maleducazione, e si fa sotto.",
		"rifila al nemico uno spintone breve e scortese, e poi ci aggiunge l'acciaio.",
	},
	["cls.warrior.battle.w28.press.032"] = {
		"Nessuna pausa. Il prossimo ti arriva mentre ti fa ancora male il precedente.",
		"Fermati a pensare, e io starò ancora colpendo.",
		"Niente tregue. Non avrai dove riposare.",
	},
	["cls.warrior.battle.w28.press.033"] = {
		"Come si muove quando è ferito? Scoprilo presto. Sfruttalo tardi.",
		"Guarda cosa cambia la prima ferita. È la mappa per il resto.",
	},
	["cls.warrior.battle.w28.press.034"] = {
		"si concede un solo istante immobile per leggere il nemico, poi si muove con la decisione già presa.",
		"si ferma per un'occhiata, non di più, e parte senza ripensamenti.",
	},
	["cls.warrior.battle.w28.press.035"] = {
		"Io continuo a colpire, tu continui a pensare. Vediamo cosa funziona meglio.",
		"Tu pensa, io colpisco. Una delle due è più rapida.",
	},
	["cls.warrior.battle.w28.press.036"] = {
		"Spingilo contro qualcosa. Chi ha un ostacolo alle spalle ha meno risposte.",
		"Spingilo finché non finisce lo spazio. Poi finiranno le idee.",
	},
	["cls.warrior.battle.w28.press.037"] = {
		"fa girare la guardia in piccoli cerchi, mai ferma abbastanza da farsi leggere.",
		"sposta l'arma tra guardia alta e bassa, senza offrire al nemico niente di fisso da colpire.",
	},
	["cls.warrior.battle.w28.press.038"] = {
		"In avanti: l'unica direzione che conosco davvero.",
		"Conosco una sola strada, e tu ci stai in mezzo.",
	},
	["cls.warrior.battle.w28.press.039"] = {
		"Colpisci la parte con cui colpisce. Rallenti la mano, rallenti lo scontro.",
		"Vai su qualunque cosa usi per farmi male. Prima togligli il pungiglione.",
	},
	["cls.warrior.battle.w28.press.040"] = {
		"guida il nemico con brevi spinte, finché non dà la schiena agli altri.",
		"fa ruotare il nemico passo dopo passo finché non si trova dove gli altri possono raggiungerlo.",
	},
	["cls.warrior.battle.w28.press.041"] = {
		"Quanto riesci a reggere questo ritmo? Scopriamolo insieme.",
		"Una domanda: per quanto tieni questo passo? Io ho tempo.",
	},
	["cls.warrior.battle.w28.press.042"] = {
		"Impegnati nel passo, non nel colpo. Un colpo si può ritirare.",
		"Mai mettere in un colpo più di quanto puoi tirarne fuori.",
	},
	["cls.warrior.battle.w28.press.043"] = {
		"guarda la mano armata del nemico, non la faccia, e si muove per soffocarla.",
		"blocca l'arma del nemico contro la propria guardia e ci si appoggia sopra.",
	},
	["cls.warrior.battle.w28.press.044"] = {
		"Arretra quanto ti pare. Io cammino più svelto di quanto indietreggi tu.",
		"Ti ritiri? Ho tutta la pazienza di chi cammina.",
	},
	["cls.warrior.battle.w28.press.045"] = {
		"Il primo colpo sulla guardia, il secondo sulla risposta. Al terzo, comincia a spingere.",
		"Parare, rispondere, spingere. Ordine semplice, difficile da rispettare.",
	},
	["cls.warrior.battle.w28.press.046"] = {
		"tiene i colpi fitti e regolari, senza mai lasciare al nemico un varco.",
		"lavora il nemico come un nodo ostinato, colpo dopo colpo.",
	},
	["cls.warrior.battle.w28.press.047"] = {
		"Colpiscimi. Dai. Mi fa solo lavorare meglio.",
		"Ogni colpo che metti a segno è un motivo in più. Continua a darmene.",
	},
	["cls.warrior.battle.w28.press.048"] = {
		"Regola uno: non fermarti. La regola due non c'è.",
		"Non fermarti. Tutto il resto è chiacchiera.",
	},
	["cls.warrior.battle.w28.press.049"] = {
		"si muove con l'economia della lunga pratica: nessun passo sprecato.",
		"combatte con la pazienza di chi ha già sfinito avversari più duri, senza concedere niente.",
	},
	["cls.warrior.battle.w28.press.050"] = {
		"Ho tenuto posizioni in posti più brutti di questo. Terrò anche questa.",
		"Ci sono {g:stato|stata} in posti peggiori. Non mi sono {g:mosso|mossa} neanche lì.",
	},
	["cls.warrior.battle.w28.press.051"] = {
		"Più spingo in fretta, meno qualcuno dovrà soffrire. Spingi.",
		"Chiudila presto. Gli scontri lenti sono più crudeli per tutti.",
	},
	["cls.warrior.battle.w28.press.052"] = {
		"Troppo lento per scappare e troppo testardo per smettere: così sarai alla fine.",
		"Ti stancherai prima tu. Solo che ancora non lo sai.",
	},
	["cls.warrior.battle.w28.press.053"] = {
		"finge un colpo alto e, quando la guardia del nemico si alza, entra basso e duro.",
		"tira su la guardia del nemico con un colpo finto e ci passa sotto.",
	},
	["cls.warrior.battle.w28.press.054"] = {
		"Trova il ritmo, poi sfasalo di mezzo tempo. Costringilo a indovinare.",
		"Tienilo nel dubbio. Un nemico che tira a indovinare arriva sempre tardi.",
	},
	["cls.warrior.battle.w28.press.055"] = {
		"Non sono qui per scambiare. Sono qui per prendere.",
		"Qui non si scambia niente. Si riscuote.",
	},
	["cls.warrior.battle.w28.press.056"] = {
		"avanza a passi piccoli e senza gloria, come chi spinge un carretto in salita.",
		"macina terreno un palmo dopo l'altro, senza fretta e senza fermarsi.",
	},
	["cls.warrior.muse.w28.armor.001"] = {
		"La maglia pende dalle spalle finché non la stringi in vita. Allaccia la cintura e metà del peso scende sui fianchi, dove deve stare.",
		"Nessuno ti dice che la cintura fa parte dell'armatura. Senza, la cotta ti tira le spalle tutto il giorno.",
		"Tra una marcia lunga e una corta, spesso, c'è solo una cintura stretta di un buco sopra la maglia.",
	},
	["cls.warrior.muse.w28.armor.002"] = {
		"trova un anello rotto nella maglia sul fianco e lo richiude stringendolo tra due unghie, senza troppe speranze.",
		"armeggia con un anello spaccato della cotta, lo torce fino a chiuderlo, poi lo prova con uno strattone e lo riapre per sbaglio.",
	},
	["cls.warrior.muse.w28.armor.003"] = {
		"La ruggine è l'unico nemico che vince senza combattere. Lascia la cotta umida per un giorno e ha già piantato le bandiere.",
		"Ogni nemico che ho incontrato doveva almeno colpirmi. Alla ruggine basta un po' di pigrizia da parte mia.",
	},
	["cls.warrior.muse.w28.armor.004"] = {
		"Il ferro si prende gli elogi, ma la giubba imbottita sotto fa metà del lavoro. Un colpo fermato dalla maglia deve ancora essere ingoiato dall'imbottitura.",
		"La maglia ferma il filo. L'imbottitura sotto trasforma lo schianto in qualcosa con cui si cammina ancora. Su quella non risparmio mai.",
	},
	["cls.warrior.muse.w28.armor.005"] = {
		"solleva la cotta di maglia per le spalle e la scuote come un tappeto, e ne cade una manciata di terriccio e fango secco.",
		"dà una bella scrollata alla maglia, e dagli anelli escono polvere e qualcosa che un tempo forse era una foglia.",
	},
	["cls.warrior.muse.w28.armor.006"] = {
		"Un'armatura buona sta zitta nei punti giusti. Un tintinnio a ogni passo vuol dire che qualcosa pende dove non dovrebbe.",
		"Mentre cammino ascolto l'armatura. Un rumore nuovo è una cinghia allentata, ed è sempre quella che non arrivo a toccare.",
	},
	["cls.warrior.muse.w28.armor.007"] = {
		"C'è sempre una fibbia proprio in mezzo alle scapole. Ho imparato ad allacciarla a tentoni, aiutandomi con uno stipite.",
		"Ogni armaiolo al mondo mette una fibbia proprio dove nessun braccio arriva. Segreto di corporazione, ci scommetto.",
	},
	["cls.warrior.muse.w28.armor.008"] = {
		"Senza armatura mi manca un pezzo, come un carro che ha perso il carico per strada.",
		"Fuori dalla cotta continuo a cercare bordi che non ci sono. Il corpo mi sembra sottile, e rumorosissimo.",
	},
	["cls.warrior.muse.w28.armor.009"] = {
		"In piano la maglia non pesa niente; sulle scale pesa tutto. Ogni gradino è una piccola discussione con gli anelli.",
		"In piano l'armatura me la scordo. In salita conta i suoi anelli a voce alta.",
		"In discesa la cotta spinge, in salita tira. L'unico tratto onesto è quello in piano.",
	},
	["cls.warrior.muse.w28.armor.010"] = {
		"dispone i pezzi dell'armatura in fila, nell'ordine in cui vanno indossati, e comincia dai piedi.",
		"posa ogni pezzo della bardatura al suo posto prima di vestirsi, come certi apparecchiano la tavola.",
	},
	["cls.warrior.muse.w28.armor.011"] = {
		"Il fabbro gira il pezzo, fischia tra i denti e mi chiede cosa ho combinato. Più che altro, stare in mezzo.",
		"Ogni fabbro chiede la stessa cosa, sollevando il pezzo ammaccato davanti alla forgia: cosa l'ha colpito? Non ho mai una risposta breve.",
	},
	["cls.warrior.muse.w28.armor.012"] = {
		"Cadere con la maglia addosso è un'arte a sé. Rannicchiati, rotola, lascia che sia la cotta a prendersi il terreno. Se butti avanti una mano, paga il polso.",
		"L'armatura cambia il modo di cadere. Non ti ripari con le mani: atterri come un sacco di attrezzi, e fai in modo che il sacco rotoli.",
		"Vai giù col ferro addosso e le braccia tese, e qualcosa si spezza. Vai giù rannicchiandoti, e ad atterrare ci pensa l'armatura.",
	},
	["cls.warrior.muse.w28.armor.013"] = {
		"C'è un'ammaccatura sopra le costole che a volte tocco senza volerlo. Senza il ferro sarebbe stata un buco di tutt'altro genere.",
		"Certe ammaccature le tolgo a martellate. Una la tengo, quella sulle costole, per ricordarmi quanto era sottile il margine.",
	},
	["cls.warrior.muse.w28.armor.014"] = {
		"infila un bastoncino sottile dietro la cotta per arrivare a un prurito, con la concentrazione cupa di chi disinnesca una trappola.",
		"si torce e si sforza per arrivare da qualche parte sotto l'armatura, poi si arrende e si strofina la schiena contro un palo.",
		"fa scivolare due dita sotto il bordo della maglia, sul collo, scopre che il prurito si è spostato e fulmina il vuoto con lo sguardo.",
	},
	["cls.warrior.muse.w28.armor.015"] = {
		"L'elmo trasforma il mondo in una feritoia. Ho imparato a girare tutta la testa, dove una volta avrei girato solo gli occhi.",
		"Dentro un elmo guardare di lato costa un collo intero di fatica. Impari a guardare meno e ad ascoltare di più.",
	},
	["cls.warrior.muse.w28.armor.016"] = {
		"L'armatura presa a un bandito non calza mai. Era fatta per qualcuno più basso e meno bravo nel mestiere.",
		"Mai fidarsi di una cotta saccheggiata. Se valesse qualcosa, il suo ultimo padrone la porterebbe ancora.",
		"Tolta a un caduto, una cotta di maglia è soprattutto l'elenco dei punti in cui il padrone ha sbagliato.",
	},
	["cls.warrior.muse.w28.armor.017"] = {
		"resta immobile, e l'armatura continua ad assestarsi addosso, anello contro anello, come il sartiame di una barca all'ormeggio.",
		"non si muove, mentre la maglia trova il suo riposo con piccoli scatti, come le travi vecchie che scricchiolano quando il caldo cala.",
	},
	["cls.warrior.muse.w28.armor.018"] = {
		"L'armatura si compra per come calza, mai per come luccica. Il luccichio dura fino al primo scontro; una brutta misura fino all'ultimo.",
		"Il pezzo bello e il pezzo giusto non coincidono quasi mai. Impararlo mi è costato.",
	},
	["cls.warrior.muse.w28.armor.019"] = {
		"piega una per una le dita di un guanto d'arme, lavorando le piccole giunture finché non smettono di impuntarsi.",
		"muove avanti e indietro le lamine sulle nocche di un guanto d'arme, convincendo ogni cerniera a sciogliersi.",
	},
	["cls.warrior.muse.w28.armor.020"] = {
		"Chi abbraccia un guerriero in tenuta completa lo fa una volta sola. Gli anelli prendono i capelli, le fibbie tutto il resto.",
		"Un abbraccio affettuoso con la maglia addosso è una piccola ferita per entrambi. Ho imparato a offrire un cenno del capo.",
	},
	["cls.warrior.muse.w28.armor.021"] = {
		"si toglie l'elmo e si strofina il solco lasciato dal bordo sulla fronte.",
		"posa l'elmo capovolto, come una scodella, e si massaggia la fronte segnata.",
	},
	["cls.warrior.muse.w28.armor.022"] = {
		"I fabbri puliscono la maglia facendola rotolare in un barile di sabbia. In viaggio un sacco, un po' di terriccio e tanta pazienza fanno quasi lo stesso.",
		"Nessun fabbro in vista? Un sacco, qualche manciata di sabbia e cento scrollate. Gli anelli tornano quasi lucidi.",
	},
	["cls.warrior.muse.w28.armor.023"] = {
		"Entrare in una fucina è come andare dal guaritore. L'odore del ferro caldo vuol dire che qualcosa di mio sta per essere rimesso a posto.",
		"Mi piace aspettare alla forgia mentre il fabbro lavora. Pochi posti al mondo parlano così chiaramente di riparare.",
		"Scintille, lo sfrigolio della tempra, un martello che trova l'ammaccatura. Potrei stare in una fucina per ore e chiamarlo riposo.",
	},
	["cls.warrior.muse.w28.armor.024"] = {
		"Le ammaccature toglile, fabbro. Le storie lasciale: ne ho a bizzeffe.",
		"Raddrizzala, non lucidarla. Mi piace un'armatura che si vede che è andata a lavorare.",
	},
	["cls.warrior.muse.w28.armor.025"] = {
		"Conosco i punti scoperti della mia armatura meglio di qualunque nemico: sotto il braccio, dietro il ginocchio, la gola quando il mento si alza.",
		"Ogni bardatura ha qualche buco onesto. I miei sono l'ascella e il retro del ginocchio, e combatto come se lo sapessero tutti.",
	},
	["cls.warrior.muse.w28.armor.026"] = {
		"preme forte il pollice contro l'interno di un bracciale ammaccato finché il metallo non torna in fuori con un piccolo tic.",
		"puntella sul ginocchio un pezzo d'armatura ammaccato e spinge dall'interno finché la bozza non cede con uno scatto.",
		"socchiude gli occhi dentro un bracciale accartocciato, trova l'angolo giusto e convince l'ammaccatura a uscire col palmo della mano.",
	},
	["cls.warrior.muse.w28.armor.027"] = {
		"L'armatura non vince niente. Compra tempo, colpo dopo colpo, ed è il tempo che serve a tutto il resto del lavoro.",
		"La maglia non ha mai chiuso uno scontro. Mi ci tiene dentro abbastanza perché l'arma finisca la frase.",
	},
	["cls.warrior.muse.w28.armor.028"] = {
		"pulisce l'interno dell'elmo con uno straccio, lo annusa e lo posa un po' più in là.",
		"capovolge l'elmo, scruta l'imbottitura interna e decide che certe cose è meglio non guardarle.",
	},
	["cls.warrior.muse.w28.armor.029"] = {
		"Una buona armatura non mi rende {g:coraggioso|coraggiosa}. Rende il mio coraggio più economico, che è quasi la stessa cosa.",
		"Col ferro addosso, attraversare la stessa paura costa meno.",
		"Gli anelli non mi impediscono di avere paura. Accorciano soltanto la strada tra la paura e l'andare lo stesso.",
	},
	["cls.warrior.muse.w28.armor.030"] = {
		"L'armatura si lava prima di me. È lei che deve essere pronta.",
		"Prima l'equipaggiamento, poi la faccia, sempre. Una faccia sporca non ha mai lasciato passare una lama.",
	},
	["cls.warrior.muse.w28.armor.031"] = {
		"fa scorrere piano il palmo lungo il davanti della cotta, sentendo ogni anello sotto la pelle come una fila di dentini.",
		"segue con un dito una fila di anelli riparati, più nuovi e lucidi degli altri, e si ferma dove finisce la toppa.",
	},
	["cls.warrior.muse.w28.armor.032"] = {
		"Ogni strato che aggiungo è un baratto con i miei piedi. Più ferro, gambe più lente; meno anelli, ferite più svelte.",
		"L'armatura è un patto fatto con le gambe. Ogni pezzo in più è un passo perso da qualche parte, più avanti sulla strada.",
	},
	["cls.warrior.muse.w28.armor.033"] = {
		"Abbastanza stretta da restare al suo posto, abbastanza lenta da muovercisi dentro. È tutto quello che una cinghia deve sapere.",
		"Una cinghia ha solo due compiti: non scivolare e non strozzare. Quasi tutte ne fanno uno.",
	},
	["cls.warrior.muse.w28.armor.034"] = {
		"Indossata, la maglia pesa. Portata in fagotto, è impossibile. Ha senso solo addosso a qualcuno.",
		"Sulle spalle l'armatura pesa la metà che tra le braccia. Non portarla mai: indossala.",
	},
	["cls.warrior.muse.w28.armor.035"] = {
		"si toglie il cappuccio di maglia dalla testa e lo lascia ricadere sul collo, dove tintinna appena contro il colletto.",
		"si abbassa sulle spalle il camaglio e si passa le mani tra i capelli schiacciati.",
	},
	["cls.warrior.muse.w28.armor.036"] = {
		"Se un giorno cadrò per sempre, qualcuno mi sfilerà la cotta e la venderà. Spero almeno che sappia contrattare.",
		"L'armatura sopravvive a chi ci sta dentro più spesso del contrario. La mia un giorno andrà a uno sconosciuto, ammaccature comprese.",
	},
	["cls.warrior.muse.w28.armor.037"] = {
		"La prima vera cotta di maglia tutta mia. Ha le maniche troppo lunghe, s'impiglia dappertutto, e la adoro.",
		"Finalmente una maglia mia. Strascica, tintinna, pizzica, e ogni pochi passi controllo che sia ancora addosso.",
		"Questa cotta di anelli era fatta per qualcuno più largo di spalle. Ci crescerò dentro, o sarà lei a crescermi addosso.",
	},
	["cls.warrior.muse.w28.armor.038"] = {
		"Mi muovo ancora come se l'armatura non ci fosse, e lei me lo ricorda a ogni angolo. Gli istruttori dicono che il corpo impara la sua nuova larghezza.",
		"Io e l'armatura non abbiamo ancora trovato un accordo su quanto spazio occupo. Gli stipiti continuano a decidere al posto nostro.",
	},
	["cls.warrior.muse.w28.armor.039"] = {
		"Le cinghie di cuoio muoiono per prime. Gli anelli durano molto di più; è la cucitura a decidere quando una bardatura va in pensione.",
		"Il ferro dura. È il cuoio che lo tiene insieme a cedere, sempre nella fibbia peggiore.",
		"Gli stessi anelli potrei portarli a lungo. Le cinghie invece le cambio molto più spesso, che gli piaccia o no.",
	},
	["cls.warrior.muse.w28.armor.040"] = {
		"apre un buco nuovo in una cinghia con la punta di un coltello, accigliandosi, e ci prova la fibbia.",
		"taglia un pezzo di cuoio nuovo, lo fa passare nella fibbia e lo tende contro il ginocchio per allungarlo.",
	},
	["cls.warrior.muse.w28.armor.041"] = {
		"Una cotta di maglia sono qualche migliaio di piccole promesse, ogni anello che tiene per mano altri quattro. Cerco di esserne all'altezza.",
		"Ogni anello della maglia è legato ai vicini. Se uno si rompe, gli altri serrano le file. C'è una lezione lì dentro che quasi imparo, ogni volta.",
	},
	["cls.warrior.muse.w28.armor.042"] = {
		"L'armatura è un peso che smetti di sentire e cominci a essere. Quando la tolgo, mi sembra di essere una pietra tolta da un'altra pietra.",
		"A metà marcia la maglia non è più un carico: è semplicemente quanto peso. Toglierla è uno strano modo di rimpicciolire.",
	},
	["cls.warrior.muse.w28.armor.043"] = {
		"saltella due volte sul posto per assestare la maglia, poi una terza solo per sentirla.",
		"molleggia sulle punte finché la cotta non smette di scivolare, poi le dà una pacca di approvazione.",
	},
	["cls.warrior.muse.w28.armor.044"] = {
		"I guanti d'arme rendono goffe le dita di chiunque. Ho imparato a fare un nodo, aprire una borsa e raccogliere una moneta attraverso il ferro.",
		"Attraverso un guanto d'arme il mondo non ha più cose piccole. Monete, lacci, una crosta di pane: tutto diventa un rompicapo.",
	},
	["cls.warrior.muse.w28.armor.045"] = {
		"Certi scontri li ricordo solo perché se li ricorda l'armatura: un graffio sullo schiniere, un anello che manca al polsino, una fibbia piegata dalla parte sbagliata.",
		"L'armatura tiene un diario migliore del mio. Ogni segno è una pagina, e metà ormai non so più leggerla.",
	},
	["cls.warrior.muse.w28.armor.046"] = {
		"controlla le cinghie dell'armatura una per una con uno strattone svelto, come una sentinella che prova ogni porta durante il giro.",
		"ripassa ogni fibbia con due dita, in fretta e alla cieca, come chi conta monete col solo tatto.",
	},
	["cls.warrior.muse.w28.armor.047"] = {
		"Le piastre calzano come un secondo scheletro sopra il primo. Ci sono volute settimane perché i due si mettessero d'accordo su dove stessero le ginocchia.",
		"Con l'armatura a piastre le giunture devono coincidere con le mie, o ogni passo diventa una lite. Per questo un buon armaiolo prende le misure due volte.",
	},
	["cls.warrior.muse.w28.armor.048"] = {
		"con una piuma posa una goccia d'olio su ogni cerniera delle piastre: gomito, ginocchio, gomito, ginocchio, in ordine rigoroso.",
		"muove avanti e indietro la cubitiera delle piastre, in ascolto dello stridio, poi allunga la mano verso l'olio.",
	},
	["cls.warrior.muse.w28.armor.049"] = {
		"Infilarsi le piastre senza aiuto richiede quanto un pasto e il doppio della pazienza. Ho smesso di fingere che un giorno ci metterò poco.",
		"L'armatura a piastre va su in un ordine preciso, e saltare un passaggio vuol dire ricominciare dagli schinieri. Chiedimi come lo so.",
	},
	["cls.warrior.muse.w28.armor.050"] = {
		"Con le piastre addosso, i fili taglienti smettono di preoccuparmi. Ora guardo le cose pesanti e smussate: non hanno bisogno di passare, solo di arrivare.",
		"Le piastre trasformano quasi ogni taglio in rumore. Quello che mi spaventa ancora è il peso. A un maglio non importa cosa indosso.",
		"Quando metto le piastre, la paura cambia forma. Meno coltello, più martello.",
	},
	["cls.warrior.muse.w28.armor.051"] = {
		"si cala su una panca con l'armatura a piastre addosso, e la panca ha qualcosa da ridire.",
		"si siede con le piastre addosso, con la cura lenta di chi fa entrare in rimessa un carro carico, e il sedile scricchiola in segno di protesta.",
	},
	["cls.warrior.muse.w28.armor.052"] = {
		"Pesano più della maglia, le piastre, eppure mi stancano meno. Il peso sta dappertutto invece di pendere dalle spalle.",
		"Strano, ma le piastre sono più clementi con la schiena di quanto sia mai stata la maglia. Il carico si distribuisce su tutto il corpo.",
	},
	["cls.warrior.muse.w28.armor.053"] = {
		"La vecchia cotta di maglia se n'è andata per una manciata di monete quando sono arrivate le piastre. Mi manca ancora il silenzio con cui mi lasciava sedere.",
		"Ho venduto la maglia quando sono {g:passato|passata} alle piastre. Certi giorni mi manca poter arrivare a grattarmi la schiena.",
	},
	["cls.warrior.muse.w28.armor.054"] = {
		"Con le piastre addosso ogni passo viene annunciato. Ho rinunciato a fare sorprese a chiunque.",
		"Nessuno è mai stato colto alla sprovvista da un guerriero in armatura a piastre. Avvisato sì, e con largo anticipo.",
	},
	["cls.warrior.muse.w28.armor.055"] = {
		"lucida uno spallaccio con uno straccio finché non ci vede riflessa una faccia allungata e poco lusinghiera, e allora smette.",
		"toglie una macchia dalla curva dello spallaccio e ci coglie il proprio riflesso deformato, per nulla {g:colpito|colpita}.",
	},
	["cls.warrior.muse.w28.armor.056"] = {
		"Dentro le piastre, la mia voce mi rimbalza addosso dall'interno dell'elmo. È la stanza più privata che possiedo.",
		"Con la visiera abbassata, il mondo è una fessura di luce e un'eco cava delle mie parole. Una piccola stanza d'acciaio per una persona sola.",
	},
	["cls.warrior.muse.w28.dread.001"] = {
		"Le dita me lo dicono per prime. Un piccolo tremito sull'impugnatura, molto prima che la testa ammetta qualcosa.",
		"Le mani lo sanno sempre prima di me. Diventano irrequiete sull'impugnatura, ed è così che scopro di avere paura.",
	},
	["cls.warrior.muse.w28.dread.002"] = {
		"Come metro la paura vale poco, ma è quello che ho in tasca. Si è sbagliata sulle cose grandi e ha avuto ragione su quelle piccole.",
		"Leggevo la paura come un avvertimento. Adesso la leggo come una voce di corridoio: vale la pena annotarla, quasi mai tornare indietro per lei.",
	},
	["cls.warrior.muse.w28.dread.003"] = {
		"piega le dita contro un tremito leggero e aspetta, senza farne un dramma, che passi.",
		"preme una mano aperta contro la coscia finché non smette di tremare, poi la lascia andare come se niente fosse.",
		"tende una mano, il palmo verso il basso, e la osserva finché non resta perfettamente immobile.",
	},
	["cls.warrior.muse.w28.dread.004"] = {
		"Lo scontro in sé lo reggo. È il tratto prima, senza niente da colpire, che mi rode.",
		"Meglio il colpo che l'attesa del colpo. L'attesa ha più denti.",
	},
	["cls.warrior.muse.w28.dread.005"] = {
		"Con la morte ho più o meno fatto pace. Quello che mi spaventa ancora è essere il varco da cui il colpo arriva a qualcun altro.",
		"La mia morte non mi spaventa granché. Mi spaventa essere il punto debole da cui passa il male.",
	},
	["cls.warrior.muse.w28.dread.006"] = {
		"Paura? Certo che ho paura. Solo che sono più {g:bravo|brava} della media a restare {g:fermo|ferma} mentre ce l'ho.",
		"Tutti hanno paura. Io ho paura con gli stivali più pesanti.",
		"Paura? Sempre. Solo che non le ho mai lasciato portare niente di pesante.",
	},
	["cls.warrior.muse.w28.dread.007"] = {
		"Non sono mai quelli grossi a spaventarmi. È il rumore di qualcosa che gira dove non riesco a voltarmi in tempo.",
		"Un nemico davanti lo capisco. Sono i passi che non riesco a collocare a farmi irrigidire le spalle.",
	},
	["cls.warrior.muse.w28.dread.008"] = {
		"Più resisto in questo mestiere, più so cosa può andare storto. Il sapere è una cattiva compagnia prima di uno scontro.",
		"Quando tutto era nuovo non avevo abbastanza paura. Adesso ne so troppo per essere {g:impavido|impavida}, e appena abbastanza per andare avanti.",
	},
	["cls.warrior.muse.w28.dread.009"] = {
		"Tutti gli altri sembrano sapere dove mettersi. Io continuo a sperare che nessuno noti le mie ginocchia.",
		"Tengo l'arma come mi hanno mostrato e spero che non si accorga di quanta paura ho.",
	},
	["cls.warrior.muse.w28.dread.010"] = {
		"tamburella due dita sull'impugnatura con un conteggio lento e regolare, come a dare il passo a qualcosa dentro di sé.",
		"conta a mezza voce, basso e regolare, fino a un numero che conosce solo {g:lui|lei}, poi si ferma.",
	},
	["cls.warrior.muse.w28.dread.011"] = {
		"Quando la paura sale, nomino quello che vedo: l'impugnatura, i miei piedi, il terreno. Parole piccole, pesanti. La tengono giù.",
		"Il mio rimedio contro il tremore è noioso apposta: contare le fibbie, saggiare il filo, controllare l'appoggio. Le cose noiose non vanno nel panico.",
		"Alla paura non piacciono le faccende. Dalle una cinghia da ricucire e perde metà della voce.",
	},
	["cls.warrior.muse.w28.dread.012"] = {
		"Stranamente la paura arriva in ritardo. Durante lo scontro non ha dove mettersi; dopo mi trova {g:seduto|seduta} e ne approfitta.",
		"Le mani non tremano quando conta. Tremano un'ora dopo, alle prese con qualcosa di semplice come una fibbia.",
	},
	["cls.warrior.muse.w28.dread.013"] = {
		"Se aspetto di non avere paura, aspetterò per sempre. Quindi: adesso.",
		"Non se ne va mai per prima, la paura. Devo solo partire prima di lei.",
	},
	["cls.warrior.muse.w28.dread.014"] = {
		"Quello che mi spaventa di più non è niente là fuori. È quanto facilmente potrei smettere di badare a dove finiscono i miei colpi.",
		"Ho meno paura di qualunque nemico che della parte di me a cui tutto questo piace un po' troppo.",
	},
	["cls.warrior.muse.w28.dread.015"] = {
		"Ho imparato a fare paura. Un ruggito, un passo, lo sguardo giusto, e si disperdono. Funziona troppo bene per andarne {g:fiero|fiera}.",
		"C'è un grido che manda i nemici a correre in ogni direzione. Lo uso, e ogni volta ricordo cosa si prova dall'altra parte.",
	},
	["cls.warrior.muse.w28.dread.016"] = {
		"C'è una furia che so richiamare e che mi brucia via la paura di dosso. Le sono {g:grato|grata}, e ho un po' paura di quanto funzioni bene.",
		"Quando il terrore mi afferra, posso scatenargli contro la mia collera e guardarlo dissolversi. Non ha mai fallito una volta. Questo mi turba più della paura.",
	},
	["cls.warrior.muse.w28.dread.017"] = {
		"Denti, artigli, fuoco: va bene. L'acqua profonda con la cotta addosso è l'unica cosa per cui farei un'ora di giro pur di evitarla.",
		"Dimmi che bestia è e la affronto. Mettimi in mezzo dell'acqua profonda e faccio il giro lungo, sempre.",
	},
	["cls.warrior.muse.w28.dread.018"] = {
		"A volte ho coraggio solo perché qualcuno guarda. Ho deciso che vale lo stesso.",
		"Metà del mio coraggio viene dal non voler essere {g:visto|vista} senza. La vanità ha salvato più vite di quanto si ammetta.",
	},
	["cls.warrior.muse.w28.dread.019"] = {
		"allaccia una cinghia, la slaccia e la riallaccia esattamente nello stesso buco.",
		"saggia il filo, lo saggia una seconda volta, e alla fine posa l'arma come se fosse stata lei a fare la domanda.",
	},
	["cls.warrior.muse.w28.dread.020"] = {
		"Davanti alla paura cadono le spacconate di chiunque. Nell'istante prima di uno scontro scopro in cosa credo davvero.",
		"Subito prima che cominci, cade ogni finzione. Quel che resta è la versione più vera di me che io incontri mai.",
	},
	["cls.warrior.muse.w28.dread.021"] = {
		"Piano. Piano. Tu sei più salda di me, quindi guida tu.",
		"Calma, adesso. Qualcuno deve esserlo, e tu non hai nervi da perdere.",
	},
	["cls.warrior.muse.w28.dread.022"] = {
		"C'è sempre qualcuno più veloce. Il giorno che me lo dimentico è il giorno che lo incontro.",
		"Esiste un combattente migliore di me, chissà dove. Non ci rimugino: mi alleno come se l'incontro fosse vicino.",
		"Esistono combattenti migliori. Non è una preoccupazione: è un motivo per alzarsi e allenarsi.",
	},
	["cls.warrior.muse.w28.dread.023"] = {
		"Quello che temo non è morire. È restare a terra da qualche parte, senza riuscire ad alzarmi, ad ascoltare lo scontro che continua senza di me.",
		"Non è il colpo che uccide a farmi paura. È quello che mi lascia giù, cosciente e inutile, mentre tutto va avanti.",
	},
	["cls.warrior.muse.w28.dread.024"] = {
		"Il coraggio è solo paura con i piedi rivolti dalla parte giusta.",
		"Il coraggio? È la paura a cui hanno dato qualcosa di utile da fare.",
		"Nessun coraggioso si è mai sentito tale. È andato e basta.",
	},
	["cls.warrior.muse.w28.dread.025"] = {
		"chiude gli occhi per un momento, li riapre e avanza di un passo, come rispondendo a una domanda.",
		"resta immobile, poi annuisce una volta a nessuno, il piccolo cenno privato che si fa prima di qualcosa di sgradevole.",
	},
	["cls.warrior.muse.w28.dread.026"] = {
		"Sempre prima lo stivale sinistro. Non credo che serva. Solo che non voglio scoprirlo.",
		"Prima dei guai ho un piccolo rito: stringere per primo il guanto sinistro. Una sciocchezza, ovvio. Non lo salterei mai.",
	},
	["cls.warrior.muse.w28.dread.027"] = {
		"Se chi sta davanti trema, tremano tutti quelli dietro. Così la mia paura la tengo dentro, dove non può contagiare nessuno.",
		"La paura corre lungo una fila più in fretta di qualunque ordine. Davanti bisogna tenerla dentro, o dietro non la terrà nessuno.",
	},
	["cls.warrior.muse.w28.dread.028"] = {
		"Combattere è il coraggio facile. Quello difficile è entrare in un cunicolo buio senza sapere cosa ci vive in fondo.",
		"Dammi un nemico che posso vedere. È la porta senza luce, la curva del passaggio, a chiedere fegato vero.",
	},
	["cls.warrior.muse.w28.dread.029"] = {
		"Paura o buonsenso? Da dentro hanno la stessa faccia.",
		"Viltà e saggezza, nella mia testa, hanno la stessa voce. Scelgo quella che mi lascerebbe ancora guardare la gente negli occhi.",
	},
	["cls.warrior.muse.w28.dread.030"] = {
		"Certi scontri si perdono prima di cominciare, e l'unico coraggio rimasto è ammetterlo e andarsene.",
		"Capire quando uno scontro non si può vincere è un coraggio a parte. Tanti sciocchi coraggiosi non l'hanno mai trovato.",
	},
	["cls.warrior.muse.w28.dread.031"] = {
		"lancia un'occhiata alle spalle, una sola e breve, poi punta lo sguardo avanti e ce lo tiene.",
		"si guarda alle spalle, come farebbe chiunque, e poi smette di guardare, apposta.",
	},
	["cls.warrior.muse.w28.dread.032"] = {
		"Le cose che all'inizio mi terrorizzavano, ora riesco a malapena a immaginarle. La paura tiene male i registri.",
		"Quasi tutto ciò che un tempo mi spaventava si è ridotto a una forma vaga. La paura grida forte e ricorda male.",
	},
	["cls.warrior.muse.w28.dread.033"] = {
		"Piedi giù. Mani chiuse. Occhi su. Non serve altro.",
		"Piedi, presa, sguardo. Uno dopo l'altro. Bene così.",
	},
	["cls.warrior.muse.w28.dread.034"] = {
		"Quando la paura alza la voce penso a chi ci sarebbe dietro di me. Non mi rende più {g:coraggioso|coraggiosa}. Rende solo molto più difficile scappare.",
		"Tengo qualche motivo a portata di mano per quando i nervi si assottigliano. Niente di grandioso. Per lo più sono facce.",
	},
	["cls.warrior.muse.w28.dread.035"] = {
		"Gli istruttori dicono che in ogni combattente la paura è la cosa più vecchia e il coraggio la più giovane. Quello giovane va nutrito ogni giorno.",
		"La paura c'era prima, molto prima di qualsiasi addestramento. Il coraggio è arrivato dopo, e va nutrito come tutto ciò che è giovane.",
	},
	["cls.warrior.muse.w28.dread.036"] = {
		"Non sono {g:impavido|impavida}. Ho solo una pessima memoria per com'è andata l'ultima volta.",
		"La gente mi crede {g:impavido|impavida}. La verità è che mi dimentico di avere paura finché non è troppo tardi per preoccuparsene.",
	},
	["cls.warrior.muse.w28.dread.037"] = {
		"Durante uno scontro la paura mi trova di rado. Aspetta momenti come questo, quando ho le mani vuote.",
		"È nei tratti tranquilli che il dubbio si infila. Dammi qualcosa da fare e dovrà aspettare fuori.",
	},
	["cls.warrior.muse.w28.dread.038"] = {
		"pianta i piedi, alza il mento di un niente e fissa il vuoto come se stesse sostenendo lo sguardo di qualcosa.",
		"alza il mento e lo tiene lì, con ostinazione, contro nessun avversario visibile.",
	},
	["cls.warrior.muse.w28.dread.039"] = {
		"Quando si presentano insieme la paura e la rabbia, lascio le redini alla rabbia. È la compagna peggiore e la guida migliore.",
		"La paura gela; la rabbia muove. Quando non riesco a liberarmi di nessuna delle due, scelgo quella che ha le gambe.",
	},
	["cls.warrior.muse.w28.dread.040"] = {
		"Ciao, paura. Siediti in fondo e stai zitta.",
		"Eccoti, vecchia paura. Trovati un posto. Il timone non lo tieni tu.",
		"Ah, sei tu. Stai lontana dalle mie mani e nessuno litiga.",
	},
	["cls.warrior.muse.w28.dread.041"] = {
		"Il giorno che smetterò del tutto di avere paura, qualcuno dovrebbe togliermi l'arma.",
		"Un combattente senza più paura è solo un pericolo con un'impugnatura. Spero di non arrivarci mai.",
	},
	["cls.warrior.muse.w28.dread.042"] = {
		"Quando vedo qualcuno di giovane tremare prima di uno scontro, non gli dico che passa. Gli dico che serve. Questa è vera.",
		"Dire a una recluta spaventata di non avere paura non serve a niente. Dirle cosa fare con le mani funziona meglio.",
	},
	["cls.warrior.muse.w28.dread.043"] = {
		"sussulta appena a un rumore improvviso, gli lancia un'occhiataccia e finge in modo molto convincente che non sia successo niente.",
		"trasale a un suono da poco, la mano già a metà strada verso l'arma, poi la riabbassa con un grugnito imbarazzato.",
	},
	["cls.warrior.muse.w28.dread.044"] = {
		"Tornare indietro serve solo a rimandare. Incontrerei la stessa paura più tardi, più {g:stanco|stanca} e con la vergogna addosso. Meglio attraversarla subito.",
		"Qualunque cosa da cui scappo mi aspetta. Costa meno pagare la paura per intero la prima volta.",
	},
	["cls.warrior.muse.w28.dread.045"] = {
		"fa qualche passo, si ferma, torna indietro e rifà gli stessi passi, come una sentinella senza posto di guardia.",
		"cammina avanti e indietro lungo una linea corta e stretta, scavando nel terreno un solco d'impazienza.",
	},
	["cls.warrior.muse.w28.dread.046"] = {
		"ride una volta, piano, per qualche pensiero, e la risata non arriva del tutto agli occhi.",
		"fa una battuta asciutta a nessuno, aspetta come se dovesse arrivare una risposta, e poi lascia l'ultima parola al silenzio.",
	},
	["cls.warrior.muse.w28.dread.047"] = {
		"si preme le nocche contro la fronte e resta così un momento, come a raccogliere qualcosa.",
		"si copre gli occhi con una mano per il tempo di un conto lento, poi l'abbassa, il viso di nuovo composto.",
	},
	["cls.warrior.muse.w28.dread.048"] = {
		"regge lo sguardo contro niente di preciso finché non diventa una sfida, e la perde.",
		"fissa un punto lontano con un'occhiata dura, poi distoglie lo sguardo per {g:primo|prima} e sembra {g:seccato|seccata} per questo.",
	},
	["cls.warrior.muse.w28.dread.049"] = {
		"Ho abbastanza coraggio per quasi tutto e abbastanza giudizio per il resto.",
		"Per le cose grandi c'è il coraggio. Per tutto il resto, il giudizio. Cerco di portarmeli dietro entrambi.",
	},
	["cls.warrior.muse.w28.drill.001"] = {
		"segna quattro punti per terra con la punta dello stivale e passa da un angolo all'altro senza mai abbassare lo sguardo.",
		"traccia col tallone un piccolo quadrato e ne percorre gli angoli uno dopo l'altro, lo sguardo sempre dritto davanti a sé.",
		"percorre un quadrato invisibile, avanti, di lato, indietro, di lato, e lo riprende nel verso opposto senza fermarsi.",
	},
	["cls.warrior.muse.w28.drill.002"] = {
		"I fantocci d'allenamento: i maestri più pazienti che ci siano. Però, che gioco di gambe.",
		"Nessun compagno d'allenamento mi ha mai perdonato come un fantoccio di paglia. E nessuno si è mai mosso così poco.",
	},
	["cls.warrior.muse.w28.drill.003"] = {
		"Un fantoccio resta dove l'hai lasciato. La prima cosa che fa qualcosa di vivo è un passo di lato, e mezzo addestramento mi vola via dalla testa.",
		"Tanta fatica su un bersaglio che non si sposta mai. Poi una cosa viva sposta il peso, e devo ritrovare l'esercizio partendo da zero.",
		"I pali non si scansano. In questo solo fatto c'è tutta la distanza tra il cortile e la strada.",
	},
	["cls.warrior.muse.w28.drill.004"] = {
		"Gli istruttori danno armi d'allenamento più pesanti di quelle vere. Un mese di crudeltà, poi l'arma vera sembra quasi darti una mano.",
		"Ci si esercita con quella di legno appesantita, si combatte con quella vera. Il trucco è vecchio come il mondo, e su di me funziona.",
	},
	["cls.warrior.muse.w28.drill.005"] = {
		"Cinquanta fendenti dal lato forte, cinquanta dal lato debole. Il debole perde ancora, ma ogni settimana un po' meno.",
		"La mia destra e la mia sinistra sono due allievi diversi. Una impara in fretta e si impigrisce; l'altra è lenta e non scorda niente.",
		"Alla mano debole tocca l'ora in più. Protesta per tutto il tempo, e per tutto il tempo migliora.",
	},
	["cls.warrior.muse.w28.drill.006"] = {
		"si siede per terra con tutto l'equipaggiamento addosso, poi si rialza senza aiutarsi con le mani, piano, e lo rifà una seconda volta più in fretta.",
		"scende su un ginocchio, si rialza, scende sull'altro, si rialza, come chi provi a essere buttato giù e a non restarci.",
	},
	["cls.warrior.muse.w28.drill.007"] = {
		"Piede sinistro. Piede sinistro. L'altro sinistro.",
		"Piedi, vi supplico. Una volta sola, fate quello che vi hanno insegnato.",
		"Di chi sono questi piedi? Alla lezione di sicuro non c'erano.",
	},
	["cls.warrior.muse.w28.drill.008"] = {
		"Gli esercizi svuotano la testa meglio della birra. Stessi gesti, stessa cadenza, e per un po' non c'è niente da decidere.",
		"Quando i pensieri si fanno rumorosi ripasso l'esercizio più vecchio che conosco. Alla fine la mente tace e parlano solo le braccia.",
	},
	["cls.warrior.muse.w28.drill.009"] = {
		"Un gesto non è imparato quando viene bene. È imparato quando annoia, quando lo fai pensando a tutt'altro.",
		"Lo scopo di un esercizio è rendere un gesto noioso. Noioso vuol dire che ci sarà ancora quando intorno c'è solo confusione.",
		"La noia è il segnale. Il giorno in cui una tecnica mi annoia, posso finalmente fidarmene.",
	},
	["cls.warrior.muse.w28.drill.010"] = {
		"In cortile ci si ferma quando il braccio cede. Là fuori il braccio cede e si va avanti lo stesso, ed è l'unica cosa che nessun cortile sa insegnare.",
		"L'allenamento ha una fine: qualcuno dice basta. Una lotta il basta non te lo dice mai.",
	},
	["cls.warrior.muse.w28.drill.011"] = {
		"Un compagno d'allenamento trattiene il colpo un dito prima che arrivi. Nient'altro trattiene niente, e quel dito è tutto.",
		"Armi spuntate e compagni che vanno piano. Un modo gentile di imparare; le lotte vere, dopo, gentili non lo sono mai.",
		"Il combattimento d'allenamento è una conversazione in cui tutti e due accettano di mentire un po'. Il nemico non ha accettato niente.",
	},
	["cls.warrior.muse.w28.drill.012"] = {
		"tiene l'arma tesa davanti a sé, a braccio dritto, e la lascia lì, immobile, molto dopo che quasi ogni braccio avrebbe cominciato a tremare.",
		"solleva l'arma in orizzontale e la tiene così, fissandone l'estremità in attesa del primo segno di cedimento.",
	},
	["cls.warrior.muse.w28.drill.013"] = {
		"L'esercizio più duro non è mai stato di forza. Era tenere gli occhi aperti quando qualcosa mi arrivava in faccia.",
		"Sussultare costa un batter d'occhio. Gli istruttori passano settimane a sfiorarti il naso finché smetti di pagarlo.",
		"Occhi aperti sul colpo. Facile a dirsi. Ci ho messo più a impararlo che a sollevare qualunque peso.",
	},
	["cls.warrior.muse.w28.drill.014"] = {
		"si esercita a indietreggiare, passi corti e attenti, il peso tenuto avanti, con la stessa serietà con cui altri provano un attacco.",
		"arretra di tre passi misurati, senza mai trascinare un tallone, poi avanza degli stessi tre, come se le due direzioni contassero allo stesso modo.",
	},
	["cls.warrior.muse.w28.drill.015"] = {
		"si gira di scatto sulla pianta di un piede per affrontare il nulla alle sue spalle, poi torna com'era, come per controllare che il mondo sia rimasto al suo posto.",
		"compie mezzo giro, la guardia che sale insieme al movimento, poi mezzo giro indietro, con l'armatura che quasi non fa rumore.",
		"si volta di colpo verso uno spazio vuoto, constata che è ancora vuoto e torna indietro con un'aria vagamente delusa.",
	},
	["cls.warrior.muse.w28.drill.016"] = {
		"Gli esercizi hanno un ritmo, e i ritmi si leggono. A un certo punto ho imparato a rompere apposta la mia cadenza.",
		"Uno, due, tre, sempre, e qualunque cosa abbia un po' di cervello impara ad aspettare il tre. Così adesso, a volte, il tre non arriva.",
	},
	["cls.warrior.muse.w28.drill.017"] = {
		"Nessuno controlla se tra un istruttore e l'altro continuo con gli esercizi. È proprio per questo che conta.",
		"Nessun istruttore a guardare, nessuno da impressionare. L'esercizio si fa lo stesso, o comincio a peggiorare senza accorgermene.",
		"Saltare l'allenamento non fa mai male sul momento. Il conto arriva un mese dopo, nel bel mezzo di qualcosa.",
	},
	["cls.warrior.muse.w28.drill.018"] = {
		"Ripetiamo. Più piano, e come si deve.",
		"Piano. Se è sbagliato piano, è sbagliato anche veloce.",
		"A metà velocità. Poi si vedrà.",
	},
	["cls.warrior.muse.w28.drill.019"] = {
		"porta l'arma in guardia, la abbassa e la riporta su, fermandola ogni volta esattamente alla stessa altezza.",
		"alza la guardia e la abbassa, la alza e la abbassa, con la pazienza di chi leviga il legno.",
	},
	["cls.warrior.muse.w28.drill.020"] = {
		"Perché c'è sempre qualcuno che dipinge una faccia sul fantoccio? E perché ha sempre l'aria delusa da me?",
		"Ogni fantoccio di paglia ha lo stesso cipiglio dipinto. Comincio a prenderla sul personale.",
	},
	["cls.warrior.muse.w28.drill.021"] = {
		"Un palo d'allenamento colpito abbastanza a lungo comincia a pendere verso il lato preferito da chi lo colpisce. Guarda i pali di un cortile e sai cosa dimentica la sua gente.",
		"I pali di qualsiasi cortile d'addestramento pendono tutti dalla stessa parte. Non è il terreno: è il braccio forte di tutti.",
		"Un cortile d'addestramento lo leggo dai pali: ammaccati in alto, ammaccati in basso, storti a sinistra. Ognuno è una confessione.",
	},
	["cls.warrior.muse.w28.drill.022"] = {
		"ripete un passo in avanti finché non fa più alcun rumore, poi annuisce e lo rifà qualche altra volta, per scrupolo.",
		"lavora su un solo movimento, più e più volte, ascoltando l'armatura, e corregge finché nemmeno una fibbia tintinna.",
	},
	["cls.warrior.muse.w28.drill.023"] = {
		"esegue un fendente così lentamente che quasi non si muove, gli occhi fissi sul proprio gomito dall'inizio alla fine.",
		"fa passare un colpo nell'aria a passo di lumaca e lo ferma a metà, accigliandosi per l'angolo del polso.",
		"attraversa un solo colpo con una lentezza da lumaca, fermandosi a ogni punto come chi legge una pagina difficile.",
	},
	["cls.warrior.muse.w28.drill.024"] = {
		"Una riga dietro i talloni, e l'istruttore che ti sfida a superarla. Nei giorni brutti quella riga la sento ancora, ovunque mi trovi.",
		"Un segno per terra dietro gli stivali, e una voce che dice: non un passo oltre. Il segno è sparito da tempo, e io lo rispetto lo stesso.",
	},
	["cls.warrior.muse.w28.drill.025"] = {
		"Quasi tutti gli esercizi vogliono spazio. Quelli utili funzionano anche in un corridoio: archi corti, gomiti dentro, niente che richieda di caricare.",
		"Mi esercito in piccolo, apposta. Non tutte le lotte ti lasciano lo spazio per caricare il colpo.",
		"Esercizi grandi per il cortile, piccoli per tutto il resto. E quasi tutte le lotte succedono nel resto.",
	},
	["cls.warrior.muse.w28.drill.026"] = {
		"fende l'aria vuota con tutta la forza, apposta, si lascia trascinare fuori equilibrio dal peso e studia con cura che effetto fa.",
		"tira di proposito un colpo troppo lungo, ci inciampa dietro di mezzo passo e annuisce come chi vede confermato un sospetto.",
	},
	["cls.warrior.muse.w28.drill.027"] = {
		"sta in piedi su una gamba sola con tutto l'equipaggiamento, l'altro ginocchio sollevato, e resta lì a ondeggiare con un'aria fissa e testarda.",
		"mette alla prova l'equilibrio sollevando da terra uno stivale, poi l'altro, con l'armatura che si assesta a ogni tentativo.",
		"resta in equilibrio su una gamba finché l'armatura lo concede, cioè poco, e prova con l'altra per correttezza.",
	},
	["cls.warrior.muse.w28.drill.028"] = {
		"passa un bel po' di tempo, senza fretta, a sciogliere un'articolazione dopo l'altra prima di tentare un solo movimento vero.",
		"passa in rassegna polsi, gomiti, spalle, fianchi e ginocchia, piano e in ordine, come se svegliasse ciascuno per nome, prima di mettersi in guardia.",
	},
	["cls.warrior.muse.w28.drill.029"] = {
		"In una brutta giornata l'esercizio resta l'esercizio. Piedi, guardia, fendente. Almeno quella parte del giorno mi obbedisce.",
		"Certi giorni non va bene niente tranne l'allenamento. Allora mi prendo l'allenamento, e me lo faccio bastare.",
		"Quando tutto il resto è un disastro, l'esercizio più vecchio sa ancora la strada. Lo seguo, e mi riporta a me.",
	},
	["cls.warrior.muse.w28.drill.030"] = {
		"Allenarsi è perdere contro {g:me stesso|me stessa}, piano piano, finché smetto.",
		"Ogni esercizio è una lotta contro di me. Per lo più vinco io.",
	},
	["cls.warrior.muse.w28.drill.031"] = {
		"sceglie il punto dal fondo peggiore a portata di passo e ci esegue sopra un breve esercizio di gambe, di proposito.",
		"sale sul tratto più irregolare lì vicino e ci prova la guardia, come se il terreno piano fosse un lusso a cui non conviene abituarsi.",
	},
	["cls.warrior.muse.w28.drill.032"] = {
		"Ogni cortile d'addestramento è piano e spazzato. Io non ho mai combattuto su niente di piano e spazzato.",
		"Il cortile ti insegna i passi su un terreno liscio. Nessuno porta fango, radici o scale a lezione.",
		"Liscio, in piano, rastrellato: il cortile. Dimmi una lotta che gli somigliasse.",
	},
	["cls.warrior.muse.w28.drill.033"] = {
		"Durante l'esercizio c'è una voce che tiene il tempo. In una lotta quella voce sparisce, e scopro se il tempo l'ho mai imparato davvero.",
		"Gli esercizi arrivano con una cadenza. Le lotte arrivano col frastuono. Impara la cadenza al punto da portartela dentro.",
	},
	["cls.warrior.muse.w28.drill.034"] = {
		"borbotta qualcosa sul polso, lo ruota di un niente e riprova lo stesso piccolo movimento.",
		"dice «gomito» a mezza voce, a nessuno, e lo stringe al fianco.",
		"rimprovera sottovoce la propria presa, rimette a posto un dito dopo l'altro e prova il colpo una seconda volta.",
	},
	["cls.warrior.muse.w28.drill.035"] = {
		"Peso sul piede avanti. Bene. E adesso non pensarci.",
		"Mento giù, ginocchia morbide. Meglio. Molto meglio.",
		"Passo più corto. Ecco. Quello tienilo.",
	},
	["cls.warrior.muse.w28.drill.036"] = {
		"Disciplina è una parola noiosa per una cosa noiosa: fare l'esercizio nei giorni in cui sembra inutile. E sono quasi tutti.",
		"Per i giorni buoni la disciplina non serve. Serve per quelli in cui l'esercizio sembra non portare da nessuna parte.",
	},
	["cls.warrior.muse.w28.drill.037"] = {
		"prova piccoli colpi secchi col fondo dell'arma, quel genere di colpo di cui nessuno si vanta mai.",
		"ripassa qualche colpo rapido con l'estremità dell'impugnatura, da vicino, di quelli pensati per un nemico fin troppo addosso.",
	},
	["cls.warrior.muse.w28.drill.038"] = {
		"Un difetto al giorno. Lo scelgo, lavoro solo su quello e lascio gli altri peccati per dopo.",
		"Correggere tutto insieme non corregge niente. Questa settimana tocca alla mano sinistra; il resto aspetti in fila.",
		"I difetti, se li lascio fare, si mettono educatamente in coda. Uno davanti, gli altri dietro a fare il broncio.",
	},
	["cls.warrior.muse.w28.drill.039"] = {
		"prova un breve passo strisciato in avanti, i piedi che non si staccano mai del tutto da terra, poi lo stesso passo indietro.",
		"scivola avanti di un passo senza sollevare gli stivali, poi indietro, poi avanti, con un movimento piccolo ed essenziale.",
	},
	["cls.warrior.muse.w28.drill.040"] = {
		"chiude gli occhi, trova la guardia solo a sensazione, poi li riapre per controllare. Quasi giusta: li richiude per un altro tentativo.",
		"resta a occhi chiusi e sistema la posizione a sensazione, spostando un tallone, una spalla, l'angolo dell'arma, finché qualcosa sembra andare a posto.",
	},
	["cls.warrior.muse.w28.drill.041"] = {
		"Novantotto. Novantanove. Ho perso il conto. Si ricomincia.",
		"Quanti erano? Lascia stare. Altri.",
		"Fanno quaranta. O cinquanta. Diciamo quaranta, per sicurezza.",
	},
	["cls.warrior.muse.w28.drill.042"] = {
		"La vera prova di un esercizio è la terza ora, quando le braccia hanno smesso di voler impressionare qualcuno.",
		"Chiunque si esercita bene finché è fresco. Quello che il cortile cerca davvero è la forma che resiste alla stanchezza.",
	},
	["cls.warrior.muse.w28.dwarf.001"] = {
		"I Mountaineers presidiano i passi di Khaz Modan con un fucile su una spalla e un'ascia sull'altra. Ogni guerriero nanico viene misurato su di loro, che gli piaccia o no.",
		"Chiedi a un nano com'è fatto un vero combattente e ti descriverà un Mountaineer: basso, squadrato, paziente, e mai visto scappare.",
		"I Mountaineers non si vantano. Si presentano dove c'è da fare e non si spostano. È questa l'asticella che ha messo la mia gente.",
	},
	["cls.warrior.muse.w28.dwarf.002"] = {
		"Bronzebeard, Wildhammer, Dark Iron: tre clan e un'antica guerra per un trono. Chi tra i nani impugna un'arma eredita anche un pezzo di quel litigio.",
		"La Guerra dei Tre Martelli è finita tanto tempo fa e non si è mai fermata davvero. I guerrieri nanici si addestrano ancora con un occhio rivolto alle profondità dove sono scesi i Dark Iron.",
	},
	["cls.warrior.muse.w28.dwarf.003"] = {
		"Battersi con un Dark Iron è come battersi con un cugino cresciuto nella stessa sala d'armi. Stessa guardia bassa, stessa spalla sinistra che cala prima del colpo. Odio conoscerla così bene.",
		"I Dark Iron colpiscono come nani, perché lo sono. Non c'è sorpresa, solo una familiarità lunga e amara.",
		"Un Dark Iron combatte a partire dalle mie stesse radici. È questo che rende tutto brutto: non c'è uno straniero da odiare, solo parenti finiti male.",
	},
	["cls.warrior.muse.w28.dwarf.004"] = {
		"batte su un'ammaccatura dell'armatura con una nocca e ne ascolta la nota come farebbe un fabbro, poi annuisce appena: il ferro è ancora sano.",
		"bussa due volte su un pezzo ammaccato dell'armatura, la testa inclinata, giudicandone il suono con l'orecchio di un nano per il metallo.",
	},
	["cls.warrior.muse.w28.dwarf.005"] = {
		"Scavare e combattere, alla fine, sono lo stesso mestiere. Trovi la crepa, colpisci dritto, poi aspetti che tutto ceda. I minatori di Ironforge sarebbero d'accordo.",
		"La pietra insegna la pazienza a chiunque la scavi. Un filone non lo vinci con un colpo solo, e un nemico nemmeno.",
	},
	["cls.warrior.muse.w28.dwarf.006"] = {
		"Baricentro basso e pietra che dura: come le sale di Ironforge.",
		"Vicino a terra è dove si lavora sul serio. Chiedilo a un minatore.",
		"Chi è alto cade da più in alto. Un nano, al massimo, si assesta.",
	},
	["cls.warrior.muse.w28.dwarf.007"] = {
		"Un nano non compra un'arma. Commissiona una discussione con un fabbro: due ore sul bilanciamento, una sul manico e dieci minuti sul prezzo.",
		"I fabbri nanici vendono armi a chiunque, ma litigano solo con un altro nano. È dalle liti che escono quelle buone.",
	},
	["cls.warrior.muse.w28.dwarf.008"] = {
		"La birra dopo la battaglia, mai prima. Lo dice ogni sergente nanico, e poi quelli della Thunderbrew discutono sull'ordine.",
		"Per un nano, alla fine di ogni giornata dura c'è un boccale che aspetta. Non come premio: come il modo giusto di posare la giornata.",
	},
	["cls.warrior.muse.w28.dwarf.009"] = {
		"Magni Bronzebeard è un re che saprebbe ancora tenere la linea accanto alla sua guardia. Mi riuscirebbe difficile battermi per un sovrano che non ne fosse capace.",
		"Il nostro re ride forte e combatte bene, dicono le vecchie guardie di Ironforge. Un guerriero nanico vuole proprio questo, sul trono.",
	},
	["cls.warrior.muse.w28.dwarf.010"] = {
		"Si vive abbastanza, da nani, per consumare tre paia di ginocchia. Il trucco di questo mestiere è far arrivare il primo paio oltre il primo secolo.",
		"Una vita lunga è un regalo a metà, nel mio mestiere. Più anni per imparare, e più anni per sentire ogni lezione nelle giunture.",
	},
	["cls.warrior.muse.w28.dwarf.011"] = {
		"L'Explorers' League giura che la mia gente fu plasmata nella pietra da mani di titani. Se è vero, spiegherebbe perché incassare un colpo mi viene più naturale che schivarlo.",
		"A Uldaman, dicono, si nascondono le risposte sull'origine dei nani. Pietra, con ogni probabilità. Spiegherebbe la testardaggine.",
	},
	["cls.warrior.muse.w28.dwarf.012"] = {
		"si siede sulla prima cosa che trova e passa la cote lungo il filo con colpi lunghi e senza fretta, mai veloci e mai interrotti, come lavorano i fabbri nanici.",
		"lavora il filo con la pietra e una pazienza da nano, ogni passata lunga quanto la precedente, come se all'acciaio si chiedesse invece di ordinare.",
	},
	["cls.warrior.muse.w28.dwarf.013"] = {
		"I Wildhammer lasciarono Grim Batol e non ci tornarono più. I nani anziani dicono che certa terra è maledetta. Un guerriero ne impara la versione piccola: certa terra non vale la pena di tenerla.",
		"Grim Batol era una fortezza, un tempo, e ormai nessun nano ci mette piede. La mia gente sa meglio di molti che una sala si può perdere per sempre.",
	},
	["cls.warrior.muse.w28.dwarf.014"] = {
		"I Wildhammer combattono in groppa ai grifoni e scagliano i martelli. Un Bronzebeard tiene gli stivali sulla pietra e il martello in pugno. Nessuno dei due ammetterà mai che l'altro abbia ragione.",
		"Scagli il martello e il martello l'hai buttato via, direbbe un Bronzebeard. Un Wildhammer risponderebbe che l'hai solo prestato al cranio dell'altro.",
	},
	["cls.warrior.muse.w28.dwarf.015"] = {
		"I trogg sono risaliti dalla pietra profonda e hanno strappato agli gnomi un'intera città. I nani li combattono senza gusto e senza pietà, con un occhio sempre alla galleria alle spalle.",
		"Con un trogg non si parla. La mia gente l'ha imparato nelle gallerie molto prima che Gnomeregan cadesse.",
	},
	["cls.warrior.muse.w28.dwarf.016"] = {
		"Quasi tutti i nani si fidano di un fucile per aprire il discorso e di qualcosa di pesante per chiuderlo. L'ordine mi piace. È educato.",
		"Un colpo di fucile per salutare, un martello per congedarsi. Non l'hanno inventato i Mountaineers, ma l'hanno portato alla perfezione.",
	},
	["cls.warrior.muse.w28.dwarf.017"] = {
		"batte a terra uno stivale alla volta, assestando il peso come un minatore che saggia se il pavimento di una galleria regge.",
		"pianta i piedi larghi e bassi, quella base nanica così ampia che sembra servire un carro per smuoverla.",
		"passa da uno stivale all'altro finché l'appoggio non sembra giusto, senza alcuna fretta, come un muratore che posa una pietra d'angolo.",
	},
	["cls.warrior.muse.w28.dwarf.018"] = {
		"Nella Seconda Guerra l'Orda invase Khaz Modan e ne scavò il ferro per le proprie forge. Ironforge resistette. Ogni nano ricorda quali miniere furono prese, e quel ricordo ha ancora il filo.",
		"Gli orchi, raccontano le cronache, scavarono le nostre montagne per la loro guerra. Ironforge non cadde mai. È il terreno su cui cresce ogni guerriero nanico.",
	},
	["cls.warrior.muse.w28.dwarf.019"] = {
		"Noi nani entriamo più bassi e più raccolti di quanto chiunque si aspetti. Quelli alti continuano a colpire dove pensano che dovrebbe stare la mia testa.",
		"Ogni avversario più alto di me ha lo stesso punto cieco, e ha più o meno la mia taglia.",
	},
	["cls.warrior.muse.w28.dwarf.020"] = {
		"Se è pietra, mi ci appoggio. Se è altro, prima faccio due chiacchiere col muratore.",
		"Pietra sotto gli stivali, ferro sulle spalle, un boccale più avanti, chissà dove. Un nano non chiede altro.",
	},
	["cls.warrior.muse.w28.dwarf.021"] = {
		"tiene l'arma all'altezza degli occhi e traguarda lungo il manico in cerca di storture, un occhio chiuso, come un artigiano nanico controlla un manico nuovo.",
		"gira piano l'arma, strizzando gli occhi lungo tutta la sua lunghezza alla ricerca di una curva che nessun altro vedrebbe mai.",
	},
	["cls.warrior.muse.w28.dwarf.022"] = {
		"alza l'arma di un dito in un breve saluto a nessuno, del genere che si scambiano le guardie naniche al cambio di turno, e la riabbassa senza commenti.",
		"rivolge all'aria vuota un secco cenno nanico, mento giù e poi su, come per salutare un compagno che non c'è.",
	},
	["cls.warrior.muse.w28.dwarf.023"] = {
		"Khaz Modan l'hanno scavata, bruciata e invasa, e la montagna non si è mossa di un dito. Nemmeno io lo farò.",
		"Le montagne non battono in ritirata. Ci sono {g:cresciuto|cresciuta} in mezzo e ho preso il vizio.",
	},
	["cls.warrior.muse.w28.dwarf.024"] = {
		"Uno gnomo ci metterebbe una molla. Un umano ci appenderebbe una nappa. Un nano la fa solo più pesante.",
		"Le armi leggere sono per chi ha fretta di andare da qualche parte. Io sono un nano. Ci sono già.",
	},
	["cls.warrior.muse.w28.forsaken.001"] = {
		"Molti Reietti che portano l'acciaio lo portavano già per Lordaeron. Le esercitazioni sono riaffiorate prima dei nomi.",
		"Qualunque cosa facesse questo corpo prima, le sue mani sanno ancora tenere una guardia. I Reietti conservano ciò che la tomba ha dimenticato di prendersi.",
		"Il regno che ha addestrato queste braccia non c'è più. Le braccia sì, e hanno trovato nuovi ordini da seguire: i propri.",
	},
	["cls.warrior.muse.w28.forsaken.002"] = {
		"La paura prova ad afferrarmi e non trova niente a cui aggrapparsi. Il Re dei Lich ha tenuto questa mente, un tempo. Niente di più piccolo ci riuscirà.",
		"Terrore, malie, sonno: scivolano via da una volontà che si è liberata dal Re dei Lich. Combatto con quella libertà come con un'altra arma.",
		"Un tempo il Re dei Lich in persona ha provato a possedere questa mente. Dopo di lui, niente là fuori ha il talento di spaventarla.",
	},
	["cls.warrior.muse.w28.forsaken.003"] = {
		"I combattenti vivi cedono dopo un'ora. Io no, non in quel modo. Quello che si consuma in me è più lento, e non ricresce.",
		"Non mi stanco come i vivi. Mi logoro, come il cuoio. Il riposo non serve a niente; un cucitore serve un poco.",
	},
	["cls.warrior.muse.w28.forsaken.004"] = {
		"tira una fila di punti lungo l'avambraccio, saggiando ogni nodo come una cinghia prima della marcia.",
		"sfila un filo allentato da una cucitura della propria pelle, aggrotta la fronte e lo annoda con dita esperte.",
	},
	["cls.warrior.muse.w28.forsaken.005"] = {
		"La Dama Oscura ci ha restituito la volontà. Il minimo che possa fare un Reietto che combatte è usarla per stare davanti alla sua gente.",
		"Sylvanas ha spezzato la presa del Re dei Lich e in cambio ha chiesto lealtà. Io la do con l'arma, che è l'unico modo che conosco.",
	},
	["cls.warrior.muse.w28.forsaken.006"] = {
		"La Scarlet Crusade ci chiama abomini e brucia tutto ciò che cattura. Io offro loro l'occasione di dirmelo in faccia. Pochi finiscono la frase.",
		"La Scarlet Crusade tiene un rogo pronto per ogni Reietto. Ho deciso che il mio dovranno venire ad accenderlo di persona.",
		"Ogni crociato che incontro crede che il fuoco salverà il mondo da me. L'arma la pensa diversamente, e la discussione dura poco.",
	},
	["cls.warrior.muse.w28.forsaken.007"] = {
		"Dolore? Me lo ricordo, il dolore. Questo è più che altro una voce che gira sul suo conto.",
		"Tagliami pure, se vuoi. Dopo la tomba, questa è appena una notizia.",
	},
	["cls.warrior.muse.w28.forsaken.008"] = {
		"Un corpo vivo si ripara da solo. Il mio va riparato, con l'ago o con una pozione, e tiene il registro di ogni rattoppo.",
		"Le ferite su di me non si chiudono più come una volta. Restano aperte, educatamente, finché qualcuno non le ricuce.",
	},
	["cls.warrior.muse.w28.forsaken.009"] = {
		"piega una mano dove le ossa si vedono, osservando le giunture lavorare come i pezzi di un attrezzo ben tenuto.",
		"fa ruotare una spalla dove l'osso è scoperto, e qualcosa dentro torna al suo posto con un piccolo suono secco.",
	},
	["cls.warrior.muse.w28.forsaken.010"] = {
		"Arthas ha regalato questo regno al Flagello, e io facevo parte del regalo. Ora combatto perché per lui si riveli un pessimo affare.",
		"Il principe che ha messo fine a Lordaeron siede lontano a nord, si dice, su un trono di ghiaccio. Ogni creatura del Flagello che abbatto è un messaggio che voglio gli arrivi.",
	},
	["cls.warrior.muse.w28.forsaken.011"] = {
		"Niente da sfamare, niente da far sanguinare, niente da seppellire due volte. Con me l'Orda ha fatto un affare.",
		"Non va {g:nutrito|nutrita}, non va {g:messo|messa} a letto, non resta a terra. Chiedete a qualunque intendente: sono un sogno.",
	},
	["cls.warrior.muse.w28.forsaken.012"] = {
		"La Deathguard tiene le Glades con soldati morti che hanno scelto di continuare a fare i soldati. Quando prendo l'arma, sono dei loro nello spirito, se non in un posto di guardia.",
		"Ogni posto di guardia della Deathguard a Tirisfal è un soldato morto che dice no al Flagello, ogni giorno daccapo. Mi piace appartenere a quel rifiuto.",
	},
	["cls.warrior.muse.w28.forsaken.013"] = {
		"muove la mascella finché non torna a posto, una correzione piccola e consueta, come raddrizzare un elmo.",
		"posa una mano sulle costole e batte una volta, due, ascoltando il suono cavo, poi lascia stare.",
	},
	["cls.warrior.muse.w28.forsaken.014"] = {
		"Il dolore mi arriva sordo e in ritardo, come le notizie di un paese lontano. Vuol dire che combatto più a lungo, e che devo abbassare lo sguardo per capire quanto è grave.",
		"I vivi capiscono di essere feriti da come si sentono. Io controllo guardando. Un Reietto che combatte impara a passarsi in rassegna il corpo come si consulta una mappa.",
		"Le ferite non mi gridano più contro come una volta. Borbottano. Ho imparato a stare attento al borbottio.",
	},
	["cls.warrior.muse.w28.forsaken.015"] = {
		"La libera volontà è una bella cosa da avere. Ancora meglio: sa tenere un'arma in pugno.",
		"Ora questo braccio non lo comanda nessuno tranne me. Ci è voluta la morte per capire quanto vale.",
	},
	["cls.warrior.muse.w28.forsaken.016"] = {
		"Gli orchi combattono al mio fianco e non mi guardano negli occhi. Va bene così. Non sono {g:entrato|entrata} nell'Orda per piacere, solo per essere utile.",
		"La gente di Thrall ci tollera. La tolleranza è una protezione sottile, ma sono {g:bravo|brava} a stare dietro alle cose sottili e a farle reggere.",
	},
	["cls.warrior.muse.w28.forsaken.017"] = {
		"resta in piedi senza spostarsi minimamente, in quell'immobilità perfetta e indifferente che ai vivi non riesce mai del tutto.",
		"aspetta senza un minimo movimento, senza spostare il peso, {g:fermo|ferma} come un palo che qualcuno ha dimenticato di togliere.",
	},
	["cls.warrior.muse.w28.forsaken.018"] = {
		"Morire non mi fa più paura: l'ho già fatto. Mi fa paura tornare a essere un burattino, ed è contro questo che combatto.",
		"La morte la conosco. È la voce fredda nella testa che non voglio più sentire. Meglio essere {g:fatto|fatta} a pezzi che risentirla.",
	},
	["cls.warrior.muse.w28.forsaken.019"] = {
		"L'acciaio arrugginisce, il cuoio marcisce, e io pure. Tra noi tre, la manutenzione è un mestiere a tempo pieno.",
		"Ungo l'arma e mi tratto la pelle più o meno con lo stesso unguento. Nessuno dei due si lamenta.",
	},
	["cls.warrior.muse.w28.forsaken.020"] = {
		"alza la testa, e il debole bagliore dei suoi occhi si posa su niente di preciso per un lungo, paziente momento.",
		"socchiude gli occhi luminosi come per prendere la mira lungo l'arma, anche se l'arma è a riposo.",
	},
	["cls.warrior.muse.w28.forsaken.021"] = {
		"Non ricordo la faccia che avevo. Ricordo la posizione di guardia. Strano, quali cose sopravvivono.",
		"Il nome, la casa, i volti: quasi tutto sparito. Il modo di piantare i piedi contro un assalto: conservato alla perfezione.",
	},
	["cls.warrior.muse.w28.forsaken.022"] = {
		"{g:Morto|Morta}. Non {g:finito|finita}.",
		"{g:Messo|Messa} sottoterra una volta. Mi sono {g:rialzato|rialzata}. Continuerò a farlo.",
	},
	["cls.warrior.muse.w28.forsaken.023"] = {
		"stacca dalle nocche una scaglia di qualcosa di secco, la osserva senza grande interesse e la getta via con un colpetto.",
		"piega la testa con un'angolazione che nessun collo vivo permetterebbe, considerando l'arma, poi la raddrizza con un lieve scricchiolio.",
	},
	["cls.warrior.muse.w28.front.001"] = {
		"Stare davanti non è coraggio. È un lavoro con una descrizione brevissima: entrare per primi, non spostarsi.",
		"Passare per primi da ogni porta è un lavoro, non un titolo. La paga non è migliore, e i lividi sono un extra.",
		"La prima fila è il posto più semplice che esista. Niente da decidere, solo da tenere.",
	},
	["cls.warrior.muse.w28.front.002"] = {
		"Se vado giù io, almeno tutti gli altri sono avvisati.",
		"Sono l'avvertimento. Quello rumoroso, corazzato e piuttosto costoso.",
		"Quando le cose si mettono male, il primo segnale lo do io. Un segnale molto robusto.",
	},
	["cls.warrior.muse.w28.front.003"] = {
		"Dalla prima fila la vista non cambia mai: quello che arriva, e niente in mezzo.",
		"Davanti a me non c'è nessuno. È tutto il lavoro, ed è tutta la paura.",
		"In testa non c'è nessuno da guardare per imparare. Scopri le cose prima di tutti, e le scopri per tutti.",
	},
	["cls.warrior.muse.w28.front.004"] = {
		"scivola, senza sembrare accorgersene, verso il margine più avanzato del punto in cui si trova.",
		"si mette mezzo passo avanti rispetto a niente in particolare, per un'abitudine più vecchia di qualunque motivo.",
	},
	["cls.warrior.muse.w28.front.005"] = {
		"La gente mi si mette dietro senza pensarci. Ho finito per considerarlo il complimento più alto che questo mestiere possa fare.",
		"Nessuno chiede di stare dietro di me. Lo fanno e basta, appena qualcosa ringhia. A me non dispiace mai.",
		"Quando qualcuno scivola alle mie spalle senza dire niente, capisco che sto facendo bene il mio lavoro.",
	},
	["cls.warrior.muse.w28.front.006"] = {
		"Con la morte ho fatto pace. È morire in modo stupido che mi preoccupa ancora: una cinghia allentata, un sasso viscido, uno starnuto.",
		"Quando arriverà, spero che sia rapida e che mi colga nel mezzo di qualcosa di utile. Morire in fila dal fabbro sarebbe un insulto.",
		"La morte mi passa accanto abbastanza spesso da farmi un cenno. Prima o poi si fermerà a parlare.",
	},
	["cls.warrior.muse.w28.front.007"] = {
		"La prima fila ha i suoi vantaggi. Non ti perdi mai l'inizio di niente.",
		"Il posto migliore della sala. Pessimo per la salute.",
		"In testa alla fila per tutto: gloria, denti, ogni cosa.",
	},
	["cls.warrior.muse.w28.front.008"] = {
		"La paura non se ne va quando sei tu a stare davanti. Solo che non ha dove nascondersi, e allora ti si mette accanto e guarda anche lei.",
		"Stare in prima fila non lascia molto spazio alla paura. C'è sempre qualcosa da fare con le mani.",
		"Là davanti la paura guarda quello che guardo io. Non piace a lei, non piace a me, e nessuno se ne va.",
	},
	["cls.warrior.muse.w28.front.009"] = {
		"lancia un'occhiata alle spalle, una sola, senza contare niente, poi torna a guardare avanti.",
		"si guarda alle spalle per abitudine, come per vedere chi potrebbe aver bisogno di copertura, e trova solo la strada già fatta.",
	},
	["cls.warrior.muse.w28.front.010"] = {
		"Prendere i colpi è il lavoro. Prenderli bene è il mestiere.",
		"Qualunque sciocco sa incassare un colpo. Il mestiere è prenderlo dove fa meno danno, e poi prendere anche il successivo.",
		"Il mio salario è fatto di colpi presi. Ci sono lavori peggiori, anche se al momento non me ne viene in mente nessuno.",
	},
	["cls.warrior.muse.w28.front.011"] = {
		"Eroismi? No. Arredamento. Un mobile molto robusto che, guarda caso, restituisce i colpi.",
		"Diciamo che sono un armadio con delle opinioni.",
		"Più che un'eroica figura, sono una credenza pesante che qualcuno ha piazzato sulla soglia.",
	},
	["cls.warrior.muse.w28.front.012"] = {
		"C'è un attimo, ogni volta che apro la strada, in cui ci sono soltanto io. Dura meno di un'occhiata, ed è il posto più solitario che conosca.",
		"Andare avanti significa arrivare da soli, ogni volta. L'aiuto è sempre un passo indietro, e un passo può essere lunghissimo.",
	},
	["cls.warrior.muse.w28.front.013"] = {
		"A chi sta davanti toccano i lividi; a chi sta dietro tocca raccontarli dopo, con dovizia di particolari.",
		"La prima fila: il posto dove la prima idea che viene a chiunque la si prova su di me.",
		"A tante cose è toccato mordere me prima di chiunque altro. Nessuna ne è rimasta soddisfatta quanto sperava.",
	},
	["cls.warrior.muse.w28.front.014"] = {
		"si mette davanti a uno spazio vuoto, come se qualcuno potesse arrivare e avere bisogno che fosse occupato.",
		"spinge le spalle in avanti, non per scioglierle ma per ricordare loro a cosa servono.",
		"solleva appena il mento, come fa chi è abituato a essere la prima cosa che gli altri vedono.",
	},
	["cls.warrior.muse.w28.front.015"] = {
		"Non sto davanti perché valgo più degli altri. Ci sto perché a me pesa meno.",
		"Altri hanno mani più svelte e menti più acute. Io ho la pelle dura e la testa ancora di più, e in prima fila è questo che conta.",
	},
	["cls.warrior.muse.w28.front.016"] = {
		"Se cado, qualcuno venda l'armatura. Mi deve parecchio.",
		"Quando toccherà a me, seppellitemi senza l'equipaggiamento. L'ho già pagato due volte.",
		"Se vado giù, non sprecate l'armatura in una fossa. Ha davanti più lavoro di me.",
	},
	["cls.warrior.muse.w28.front.017"] = {
		"Quando qualcosa va storto, gli sguardi cercano chi porta più ferro addosso. Ho smesso di fingere di non accorgermene.",
		"La gente guarda prima l'armatura. Non la faccia dentro: l'armatura. Io cerco di meritarmelo lo stesso.",
		"C'è uno sguardo che gli sconosciuti mi lanciano quando comincia il trambusto: metà speranza, metà 'be', allora, vai'.",
	},
	["cls.warrior.muse.w28.front.018"] = {
		"fa mezzo passo di lato, come per lasciare riparo a qualcuno alle spalle, poi si accorge che non c'è nessuno e torna al suo posto.",
		"allunga distrattamente un braccio per fermare qualcuno che vuole passare avanti, trova solo aria e lo riabbassa senza commenti.",
	},
	["cls.warrior.muse.w28.front.019"] = {
		"Le probabilità di chi sta davanti non sono buone. Ho fatto i conti una volta e ho deciso di non rifarli più.",
		"Chi apre la strada viene colpito per primo. Lo sapevo fin dall'inizio, il che è saggezza oppure il suo contrario.",
	},
	["cls.warrior.muse.w28.front.020"] = {
		"Ultime parole? Ci penserò quando avranno smesso di colpirmi.",
		"Se mai incideranno qualcosa per me, che sia breve: 'stava qui'.",
		"Un epitaffio corto, per favore. Qualcosa come: 'si è {g:messo|messa} in mezzo, apposta'.",
	},
	["cls.warrior.muse.w28.front.021"] = {
		"In prima fila so prima di tutti quanto è brutta la situazione. Un privilegio terribile, e non ci rinuncerei.",
		"Chi sta davanti legge i guai prima di chiunque. Quasi sempre preferirei essere analfabeta.",
	},
	["cls.warrior.muse.w28.front.022"] = {
		"Chi cammina davanti passa la vita a guardare quel che arriva, mai chi lo segue. Mi chiedo che aspetto abbia la mia schiena, vista da dietro.",
		"Conosco la faccia dei guai meglio delle facce che ho alle spalle. È il mestiere, ed è più solitario di quanto sembri.",
	},
	["cls.warrior.muse.w28.front.023"] = {
		"Ovunque siano i guai, quello è il mio lato della stanza.",
		"Si entra per primi, si esce per ultimi. Non è un motto. È un'abitudine.",
	},
	["cls.warrior.muse.w28.front.024"] = {
		"Ho smesso di pensarmi come qualcuno che combatte. Per lo più sono un luogo: il luogo dove i guai si fermano.",
		"Più che un'arma, sono un punto del terreno che non si oltrepassa.",
	},
	["cls.warrior.muse.w28.front.025"] = {
		"sorride a niente, il sorriso breve e acido di chi si è appena immaginato il proprio funerale e l'ha trovato poco frequentato.",
		"ridacchia piano per qualche battuta privata, di quelle cupe che fanno ridere solo chi sta in prima fila.",
	},
	["cls.warrior.muse.w28.front.026"] = {
		"I lividi sono ricevute. A quanto pare mi hanno saldato fino all'ultimo, e anche di più.",
		"Ogni livido è un colpo arrivato a me invece che a qualcuno più fragile. Li tengo come un registro in mio credito.",
	},
	["cls.warrior.muse.w28.front.027"] = {
		"Apro io la strada perché il piano, qualunque sia, abbia almeno un inizio.",
		"Qualcuno deve trasformare un 'forse' in un 'adesso'. In prima fila, tocca a me.",
	},
	["cls.warrior.muse.w28.front.028"] = {
		"In prima fila non si campa a lungo. Per fortuna non dura a lungo nemmeno la mia attenzione.",
		"Stare davanti è una carriera breve. Ho deciso di farla durare a lungo, per puro dispetto.",
	},
	["cls.warrior.muse.w28.front.029"] = {
		"orienta le spalle verso il lato più aperto, quello da cui più facilmente arriverebbero guai, e le tiene lì.",
		"si sistema in modo che niente possa arrivare alle spalle, e solo allora lascia scendere un poco le spalle.",
	},
	["cls.warrior.muse.w28.front.030"] = {
		"Se muoio in prima fila, almeno nessuno dovrà cercarmi lontano.",
		"Il lato buono di cadere per primi è che il corpo si trova facilmente.",
	},
	["cls.warrior.muse.w28.front.031"] = {
		"Non ho paura dei colpi. Ho paura del varco accanto a me, quello che non riesco a coprire.",
		"Quel che mi toglie il sonno non è il colpo che prenderò. È quello che mi scivolerà accanto.",
	},
	["cls.warrior.muse.w28.front.032"] = {
		"Ti serve del coraggio? Prendilo in prestito: mettiti dietro di me. Servo a questo.",
		"Il coraggio è soprattutto questione di dove ti metti. Dietro di me, viene facile.",
	},
	["cls.warrior.muse.w28.front.033"] = {
		"Mi chiedono se fa paura stare davanti. Sì. Ma è anche l'unico posto dove la vista non è la schiena di qualcun altro.",
		"Almeno in prima fila nessuno ti pesta i talloni.",
	},
	["cls.warrior.muse.w28.front.034"] = {
		"si dà due colpetti sul petto corazzato, come per rassicurarlo che presto toccherà di nuovo a lui stare in prima fila.",
		"picchietta con una nocca uno spallaccio ammaccato; l'ammaccatura, come sempre, è sul davanti.",
	},
	["cls.warrior.muse.w28.fury.001"] = {
		"Ogni scontro comincia a vuoto. Per i primi colpi ho solo buone intenzioni, e niente a sostenerle.",
		"All'inizio non ho niente da spendere. I primi scambi li regge la testardaggine, finché il calore non prende.",
		"In partenza non c'è mai calore. Entro {g:spento|spenta} e prendo in prestito la scintilla dalle prime botte.",
	},
	["cls.warrior.muse.w28.fury.002"] = {
		"La furia non si conserva. È pane fresco, non galletta: buona finché è calda, sparita allo scontro dopo.",
		"Non posso metterne da parte nemmeno un poco. Il calore che uno scontro mi dà, se lo riprende quando finisce.",
		"Quello che lo scontro presta, se lo riprende alla fine. Me ne vado sempre con le tasche vuote.",
	},
	["cls.warrior.muse.w28.fury.003"] = {
		"Gli insulti non la nutrono. Le parole rimbalzano. Solo un colpo, dato o preso, mette qualcosa nella pentola.",
		"Mi si può urlare contro quanto si vuole: non sale niente. La furia dà retta ai pugni e al filo dell'arma, mai alle chiacchiere.",
		"Gli sfottò con me sono sprecati. Il mio caratteraccio si nutre di botte, non di nomignoli.",
	},
	["cls.warrior.muse.w28.fury.004"] = {
		"resta immobile dopo lo scontro, le mani premute sulle ginocchia, finché non smettono di volersi chiudere.",
		"tiene i palmi ben piatti sulle cosce per un po', come a trattenere qualcosa che potrebbe ancora rialzarsi.",
	},
	["cls.warrior.muse.w28.fury.005"] = {
		"Un attimo. La parte arrabbiata di me non ha ancora saputo che è finita.",
		"Un momento solo. Un pezzo di me è rimasto nello scontro e non vuole credermi.",
		"Aspetta. Il mio malumore corre ancora e non si è accorto che la strada è finita.",
	},
	["cls.warrior.muse.w28.fury.006"] = {
		"Non prenderla sul personale, quel tono. È un avanzo di prima.",
		"Scusa. M'è uscita più forte del dovuto. Ho ancora lo scontro nella voce.",
	},
	["cls.warrior.muse.w28.fury.007"] = {
		"La furia non sceglie mai il bersaglio. Lo scelgo io. È tutta qui la disciplina, ed è la parte che si impara per ultima.",
		"Lei porta la forza, io la mira. Quando si scambiano i ruoli, si fa male chi non doveva.",
		"Le lascio spingere. Non le lascio mai il timone.",
	},
	["cls.warrior.muse.w28.fury.008"] = {
		"Sale a pianerottoli, come una scala. Fastidio, poi calore, poi il rosso, e in cima uno strano posto pulito dove tutto è semplice.",
		"Ne conosco ogni gradino: la puntura, il tepore, il velo rosso, e sopra ancora una lucidità gelida di cui non mi fido del tutto.",
		"Quattro pioli: seccatura, vampa, rosso, e lassù una quiete che mi mette un po' paura.",
	},
	["cls.warrior.muse.w28.fury.009"] = {
		"A volte, quando la furia defluisce, al suo posto entra qualcosa di più triste. Non so mai cosa sia. Aspetto che passi.",
		"Il calore se ne va e, ogni tanto, gli tiene dietro una malinconia senza nome. Non resta a lungo. Non ne ha bisogno.",
	},
	["cls.warrior.muse.w28.fury.010"] = {
		"Un dito del piede contro uno spigolo, a riposo: un lampo del vecchio calore, e nessun posto dove metterlo. Finisco per chiedere scusa al dito.",
		"Se in un momento tranquillo sbatto la testa contro una trave, la furia si sveglia di soprassalto, si guarda attorno, non trova niente e se ne va a brontolare.",
		"Niente sveglia il malumore come un dolorino stupido senza un nemico a cui darne la colpa.",
	},
	["cls.warrior.muse.w28.fury.011"] = {
		"Con la furia tutto diventa forte e tagliente. Dopo, il mondo sembra stinto, come una tunica lasciata troppo a lungo a mollo.",
		"Nel pieno, ogni colore grida. Quando cala, le cose si fanno sbiadite e morbide, e le guardo socchiudendo gli occhi come se fossero cambiate.",
		"Tutto, nella furia, ha tinte accese. Quando se ne va, si porta via anche i colori.",
	},
	["cls.warrior.muse.w28.fury.012"] = {
		"ride, una risata breve e troppo forte, per nessun motivo preciso, poi sembra quasi {g:sorpreso|sorpresa} di sé.",
		"si lascia scappare una risata secca, senza alcuna battuta dietro: l'ultimo calore che trova una via d'uscita.",
		"ridacchia senza motivo, un suono ruvido, e scuote la testa da sé.",
	},
	["cls.warrior.muse.w28.fury.013"] = {
		"Da dentro, la rabbia e la forza si somigliano. Solo una delle due serve a qualcosa il giorno dopo.",
		"Viste da dentro, collera e forza portano lo stesso mantello. Prima di muovermi controllo chi c'è sotto.",
		"La rabbia mi lusinga. Mi sussurra che ho forza, e a volte ho solo voce.",
	},
	["cls.warrior.muse.w28.fury.014"] = {
		"Mai farmi domande subito dopo. Aspetta che mi sia {g:seduto|seduta} con un po' di pane.",
		"Le domande dopo. Dammi una sedia e un tozzo di pane, e torno a essere una persona educata.",
	},
	["cls.warrior.muse.w28.fury.015"] = {
		"La furia non ha memoria. Dopo, non so rimettere in fila i colpi: c'è stato il calore, e poi questo.",
		"Chiedimi più tardi com'è andato lo scontro e alzerò le spalle. Finché brucia, non si prende nota di niente.",
	},
	["cls.warrior.muse.w28.fury.016"] = {
		"Sale esattamente quanto le botte che prendo, né più né meno. Più giusta di quasi tutti i rancori.",
		"Ha una sua onestà. Misura quello che lo scontro mi ha dato, lo restituisce per intero, poi dimentica.",
		"Non fa mai la cresta. Un colpo preso, un colpo di calore in cambio.",
	},
	["cls.warrior.muse.w28.fury.017"] = {
		"Ho smesso di provare a evocarla coi ricordi. Starmene in silenzio a ripensare a vecchi scontri: niente. Risponde solo alla cosa vera.",
		"Per un ricordo la furia non si scomoda. Ci ho provato, una volta, per curiosità. Nessuna risposta.",
	},
	["cls.warrior.muse.w28.fury.018"] = {
		"apre un pugno e osserva le quattro piccole mezzelune che le unghie hanno lasciato sul palmo.",
		"apre una mano rimasta chiusa troppo a lungo e ci trova i segni delle proprie unghie.",
	},
	["cls.warrior.muse.w28.fury.019"] = {
		"per un po', dopo lo scontro, parla a voce bassissima, come a restituire il baccano di prima.",
		"abbassa la voce quasi a niente, posando ogni parola come si posa qualcosa che scotta.",
		"si fa mite, con una voce sommessa per ogni parola, come se gli urli di prima avessero consumato tutte quelle forti.",
	},
	["cls.warrior.muse.w28.fury.020"] = {
		"Stanchezza e malumore abitano dietro la stessa porta. Quando le piccole cose cominciano a farmi arrabbiare, è il corpo che chiede tregua.",
		"Se un nodo in un laccio mi fa venir voglia di picchiare qualcosa, non sono {g:arrabbiato|arrabbiata}. Sono {g:sfinito|sfinita}.",
	},
	["cls.warrior.muse.w28.fury.021"] = {
		"Ce l'ho, un caratteraccio. Solo che rispetta l'orario di lavoro.",
		"Sì, ho un brutto carattere. Attacca col primo colpo e stacca con l'ultimo.",
		"Carattere? A volontà. Solo che lo tengo per il lavoro.",
	},
	["cls.warrior.muse.w28.fury.022"] = {
		"Dopo uno scontro duro divento stranamente cortese. Per favore, grazie, prego. La furia, andandosene, si porta via tutta la villania.",
		"Quando il calore se n'è andato mi scopro a tenere aperte le porte e a chiedere scusa, come se la rabbia avesse consumato ogni spigolo che ho.",
		"Gli spigoli se ne vanno col calore. Quel che resta dice per favore.",
	},
	["cls.warrior.muse.w28.fury.023"] = {
		"Quando brucia, divento {g:distratto|distratta} con la mia stessa pelle. I tagli li trovo dopo, uno a uno, come monete in una giacca vecchia.",
		"Finché brucia non sento niente. Dopo mi passo in rassegna come un registro e ci trovo voci che non ricordo di aver scritto.",
	},
	["cls.warrior.muse.w28.fury.024"] = {
		"calcia con forza un sassolino, poi lo guarda rotolare via con uno strano miscuglio di soddisfazione e vergogna.",
		"tira un calcio a vuoto, a niente di preciso, e pare più {g:calmo|calma} per averci provato.",
	},
	["cls.warrior.muse.w28.fury.025"] = {
		"Senza uno scontro che la nutra, la furia è un fuoco in una stufa chiusa: tutto calore, nessuna utilità, e odore di bruciato.",
		"La rabbia senza niente da colpire inacidisce. Meglio smaltirla camminando che starci a bollire dentro.",
		"Una collera senza bersaglio è una pentola che bolle col coperchio sopra.",
	},
	["cls.warrior.muse.w28.fury.026"] = {
		"Diffido dei guerrieri sempre calmi e di quelli sempre furiosi. I buoni sono entrambe le cose, nell'ordine giusto.",
		"Calma prima, furia nel mezzo, calma di nuovo dopo. Sbagli l'ordine e il mestiere ti divora.",
	},
	["cls.warrior.muse.w28.fury.027"] = {
		"Andarmene da una lite mi costa più che entrare in uno scontro. Nessuno ti dà lividi per questo, ma è il lavoro più duro.",
		"Ingoiare una parola tagliente è un esercizio anche quello. Ci riesco peggio che in qualunque altro.",
	},
	["cls.warrior.muse.w28.fury.028"] = {
		"Fatti un po' più in là. Non mordo, sto solo ancora vibrando.",
		"Lasciami un po' di spazio. Il calore non si è ancora posato.",
	},
	["cls.warrior.muse.w28.fury.029"] = {
		"Un mercante mi frega una moneta e la furia non c'è: c'è solo fastidio. È più debole della rabbia, e dura molto di più.",
		"La collera dello scontro se ne va in pochi minuti. Un imbroglio al banco mi resta addosso per tutta la strada.",
		"Rapida e pulita, la furia. La meschinità è lenta, e ha una resistenza invidiabile.",
	},
	["cls.warrior.muse.w28.fury.030"] = {
		"resta in disparte per un po' prima di rivolgere la parola a chiunque, lasciando raffreddare a distanza ciò che resta dello scontro.",
		"se ne sta per conto suo un momento, braccia conserte, aspettando che il malumore {g:gli|le} scenda dalle spalle.",
	},
	["cls.warrior.muse.w28.fury.031"] = {
		"Al culmine smetto di sentire le parole. Potrebbero chiamarmi per nome e non me ne accorgerei. È questa la parte che mi spaventa.",
		"Quando brucia al massimo, i discorsi diventano rumore. Mi sono {g:ripromesso|ripromessa} di tenere un orecchio aperto, e non sempre ci riesco.",
	},
	["cls.warrior.muse.w28.fury.032"] = {
		"All'inizio di uno scontro è come spingere un carretto in salita. Più o meno dopo il terzo colpo il pendio si rovescia, ed è lui a spingere me.",
		"I primi momenti sono tutta fatica e nessuno slancio. Poi il calore attacca, e corro in discesa insieme a lui.",
		"Arriva tardi a ogni scontro, la furia, ma non se ne va mai prima della fine.",
	},
	["cls.warrior.muse.w28.fury.033"] = {
		"Ci stiamo raffreddando, io e te. Non guardarmi così.",
		"Ecco. Abbiamo finito di urlare, io e te.",
	},
	["cls.warrior.muse.w28.fury.034"] = {
		"La rabbia peggiore non mi viene mai durante uno scontro. Mi viene un'ora dopo, contro di me, a rimuginare su un errore. Quella non serve a niente e non finisce mai.",
		"Contro un nemico, la furia brucia pulita. Contro i miei errori cova per giorni, e mi insegna meno di quanto vorrei.",
	},
	["cls.warrior.muse.w28.fury.035"] = {
		"si strofina forte il viso con entrambe le mani, come per togliersi un'espressione che non serve più.",
		"si passa i palmi sul volto dall'alto in basso, e lo sguardo truce di prima sembra venire via insieme ai palmi.",
	},
	["cls.warrior.muse.w28.fury.036"] = {
		"Non è mia. Arriva con lo scontro come un bracciante a giornata, lavora sodo e se ne va con la paga.",
		"È ospite, non inquilina. Si presenta al primo colpo, sparisce all'ultimo e non saluta mai.",
		"Manodopera a giornata, la furia. Gran lavoratrice, pessima compagnia, non si ferma mai a cena.",
	},
	["cls.warrior.muse.w28.fury.037"] = {
		"Una volta mi hanno chiesto se mi piace essere {g:arrabbiato|arrabbiata}. Mi piace quando smette.",
		"Se mi piace la furia? Mi piace di più il silenzio che le viene dietro.",
	},
	["cls.warrior.muse.w28.fury.038"] = {
		"Uno scontro netto non lascia rancore. Sono quelli tirati per le lunghe, il nemico che continuava a sfuggire, a lasciarmi dentro una scheggia di malumore per ore.",
		"Quelli brevi li scordo subito. Quelli che scappano, si rifanno sotto, scappano di nuovo: mi lasciano l'amaro in bocca per tutta la strada.",
	},
	["cls.warrior.muse.w28.fury.039"] = {
		"Agli inizi la furia mi spaventava. Ora è una vecchia collega: conosco i suoi umori meglio dei miei.",
		"C'è stato un tempo in cui mi faceva paura, per come prendeva il sopravvento. Adesso conosco le sue abitudini, e lei le mie.",
	},
	["cls.warrior.muse.w28.fury.040"] = {
		"batte un piede, si ferma, ricomincia: il calore avanzato dallo scontro cerca di uscire dal tallone.",
		"per un po' non riesce a stare {g:fermo|ferma}: si sposta, cammina avanti e indietro, prende le cose e le rimette giù.",
		"tamburella le dita su un ginocchio, svelte e irregolari, finché il ritmo non rallenta da solo.",
	},
	["cls.warrior.muse.w28.fury.041"] = {
		"Nella furia mi sento più {g:alto|alta} di quel che sono. È una bugia, ma utile, finché ricordo che è una bugia.",
		"Nel calore sono il doppio di me. Dopo torno alla misura normale, ed è quella che deve rimettersi in cammino.",
	},
	["cls.warrior.muse.w28.fury.042"] = {
		"Resta un sapore, dopo la rabbia, come una moneta di rame tenuta sulla lingua. Svanisce più piano del calore.",
		"Dopo, in bocca resta un sapore piatto di metallo, di moneta vecchia, che nemmeno l'acqua riesce a sciacquare via del tutto.",
		"Il calore se ne va. Quel gusto di moneta sulla lingua resta ancora un po'.",
	},
	["cls.warrior.muse.w28.gnome.001"] = {
		"Una corazza a piastre tagliata per uno gnomo costa quanto una per un tauren. Il fabbro mi spiega dei ribattini in più e delle giunture delicate. Io gli spiego che ci andrò nelle stesse battaglie.",
		"Una corazza piccola è sempre una corazza. Ogni fabbro di Ironforge mi fa pagare il prezzo pieno e poi mi misura due volte, come se nel frattempo potessi essere {g:cresciuto|cresciuta}.",
	},
	["cls.warrior.muse.w28.gnome.002"] = {
		"Essere piccoli vuol dire che quasi ogni nemico colpisce verso il basso. Un guerriero gnomo impara ad amare lo spazio sotto un colpo: ce n'è sempre più di quanto credano.",
		"Quasi tutti i combattenti hanno imparato a colpire qualcuno della loro taglia. A uno gnomo resta un sacco di spazio per lavorare.",
	},
	["cls.warrior.muse.w28.gnome.003"] = {
		"tira fuori da un borsello della cintura un cacciavite minuscolo e regola una fibbia di un soffio, la prova, poi la riporta indietro di mezzo soffio.",
		"pesca da una tasca una piccola chiave gnomesca e stringe un raccordo dell'armatura che solo uno gnomo saprebbe che esiste.",
		"strizza gli occhi su una cerniera dell'armatura, borbotta un numero e le dà un quarto di giro con un attrezzo così piccolo da perdersi nel palmo.",
	},
	["cls.warrior.muse.w28.gnome.004"] = {
		"Combatto per una città coi trogg nei corridoi e il veleno nell'aria. Certi giorni questo rende l'arma più pesante. Certi altri è l'unica cosa che la fa leggera.",
		"Gnomeregan è ancora laggiù, piena di trogg e d'aria guasta. Ogni guerriero gnomo si porta quell'indirizzo da qualche parte sotto le costole.",
	},
	["cls.warrior.muse.w28.gnome.005"] = {
		"Il veleno che ha cacciato la mia gente fu liberato apposta, per fermare i trogg. Uccise quasi tanti gnomi quanti ne salvò. Un guerriero ne trae una lezione: il colpo audace e quello giusto non sempre coincidono.",
		"Gnomeregan è stata persa per un piano disperato, non per pigrizia. Ci ripenso ogni volta, prima di giocarmi tutto in un colpo solo.",
	},
	["cls.warrior.muse.w28.gnome.006"] = {
		"Chi scende a Gnomeregan sa che quello che sta in fondo era uno gnomo, un tempo, e uno di cui ci si fidava. Il tradimento ha una faccia della mia altezza.",
		"Thermaplugg ha venduto la sua stessa città, dicono i sopravvissuti. Per combattere i trogg non mi serve odiarli. L'odio lo tengo da parte per lui.",
	},
	["cls.warrior.muse.w28.gnome.007"] = {
		"L'altezza è un numero. La portata è un numero. La testardaggine sulla bilancia non ci sta.",
		"Misurami come ti pare. Finirai il righello prima che io finisca il fegato.",
		"Piccolo è una taglia, non una sentenza.",
	},
	["cls.warrior.muse.w28.gnome.008"] = {
		"Le reclute gnome di Ironforge si addestrano accanto ai nani, e i nani continuano a gridargli di abbassarsi. Più in basso non si può. Abbiamo controllato.",
		"Gli istruttori nanici dicono a tutti di accucciarsi. Dirlo a uno gnomo è solo una battuta nanica che va avanti da troppo tempo.",
	},
	["cls.warrior.muse.w28.gnome.009"] = {
		"tiene l'arma in equilibrio su un dito per trovarne il baricentro, segna il punto con un mozzicone di gesso e sembra molto {g:soddisfatto|soddisfatta} del numero.",
		"appoggia l'arma su una nocca, la spinge finché non resta orizzontale e scarabocchia qualcosa sul dorso di una mano.",
	},
	["cls.warrior.muse.w28.gnome.010"] = {
		"Continuo a migliorare l'arma nella mia testa: un contrappeso qui, una molla nel manico là. Non ne ho mai costruito niente. È il progettare che mi tiene ferme le mani.",
		"Ogni guerriero gnomo che ho conosciuto ha un'arma migliore disegnata su un pezzo di carta, da qualche parte. Quella vera è solo la bozza che funziona.",
	},
	["cls.warrior.muse.w28.gnome.011"] = {
		"Gli gnomi pensano in fretta. In battaglia può essere un guaio: quando un colpo va a segno ne ho già progettati tre migliori.",
		"Con la testa corro più che con le braccia. Il segreto del mestiere, per uno gnomo, è insegnare alla testa ad aspettare il resto di me.",
	},
	["cls.warrior.muse.w28.gnome.012"] = {
		"Mira più in basso. Mirano tutti troppo in alto.",
		"Quaggiù. No, più giù. Ecco, così.",
		"Troppo su. Cominciano tutti, ma proprio tutti, troppo su.",
	},
	["cls.warrior.muse.w28.gnome.013"] = {
		"I trogg non pensano: sciamano, e continuano ad arrivare quando qualunque essere sensato si sarebbe fermato da un pezzo. Gli gnomi che hanno tenuto i corridoi contro di loro parlano ancora di quel rumore.",
		"Combattere i trogg è come svuotare una barca che fa acqua. Non vinci: tieni solo basso il livello.",
	},
	["cls.warrior.muse.w28.gnome.014"] = {
		"La mia gente vive su pavimenti prestati, a Ironforge. Un guerriero di un popolo in esilio combatte un po' come un ospite: con forza, ma attento a non rompere niente del padrone di casa.",
		"I nani ci hanno dato Tinker Town senza chiedere mai niente in cambio. Sospetto sia per questo che tanti gnomi prendono un'arma. Certi debiti si ripagano solo stando in prima fila.",
	},
	["cls.warrior.muse.w28.gnome.015"] = {
		"sale sulla prima cosa rialzata che trova per guardarsi meglio intorno, poi salta giù senza il minimo imbarazzo.",
		"si alza in punta di piedi con tutta quell'armatura per vedere oltre qualcosa, ricade con un clangore e fa finta che fosse uno stiramento.",
	},
	["cls.warrior.muse.w28.gnome.016"] = {
		"Un elmo come si deve, per uno gnomo, ha posto per gli occhiali. I fabbri nanici la chiamano vanità. Io lo chiamo vedere cosa sta per colpirmi.",
		"Chiedi a un guerriero gnomo di scegliere tra un elmo più spesso e una visuale più ampia, e vedrai vincere la visuale ogni volta.",
	},
	["cls.warrior.muse.w28.gnome.017"] = {
		"Tutto ciò che è grosso ha le ginocchia, e le ginocchia sono esattamente alla mia altezza. Il mondo è più giusto di quanto sembri.",
		"Ogre, orsi, umani di cattivo umore: tutti si reggono su giunture che stanno proprio in fondo alla mia portata.",
	},
	["cls.warrior.muse.w28.gnome.018"] = {
		"Sì, è pesante. Sì, sono {g:piccolo|piccola}. No, non mi serve aiuto per portarla.",
		"Prima che tu me lo chieda: la porto io, e no, non ti spiegherò come.",
	},
	["cls.warrior.muse.w28.gnome.019"] = {
		"Alcuni degli gnomi rimasti indietro vagano ancora per le sale, trasformati dal veleno. A un guerriero gnomo può toccare di trovarsi davanti, con l'arma alzata, un volto di casa.",
		"Gli irradiati di Gnomeregan erano vicini di casa, un tempo. Preferirei affrontare cento trogg piuttosto che uno di loro.",
	},
	["cls.warrior.muse.w28.gnome.020"] = {
		"L'Alto Inventore Mekkatorque parla di riprendersi Gnomeregan. Io tengo affilati i miei fili come certi mettono monete in un barattolo: in vista del giorno.",
		"Un giorno arriverà la chiamata per marciare su Gnomeregan. Vorrei essere tra gli gnomi pronti, non tra quelli che stanno ancora leggendo il manuale.",
	},
	["cls.warrior.muse.w28.gnome.021"] = {
		"prova un fendente completo, barcolla di mezzo passo sull'accompagnamento e annota qualcosa sulla leva in un taccuino da tasca.",
		"colpisce una volta, perde l'equilibrio, si riprende e scarabocchia su un pezzo di carta una correzione alla propria tecnica.",
	},
	["cls.warrior.muse.w28.gnome.022"] = {
		"tira fuori un oliatore minuscolo dal beccuccio lungo e mette una goccia esatta in ogni giuntura dell'armatura, contandole a mezza voce.",
		"fa penetrare una goccia d'olio nella giuntura di un gomito, lo piega, ascolta, e ne aggiunge una seconda con l'aria di chi accorda uno strumento.",
	},
	["cls.warrior.muse.w28.gnome.023"] = {
		"spiega uno schema sgualcito preso da un borsello, lo guarda per un po' e lo ripiega lungo le stesse vecchie pieghe.",
		"tira fuori un foglio consumato pieno di disegni gnomeschi, lo stende su un ginocchio e lo rimette via senza aver cambiato un solo tratto.",
	},
	["cls.warrior.muse.w28.gnome.024"] = {
		"Nessuno si aspetta che sia lo gnomo a stare davanti. Ed è proprio per questo che funziona: il nemico spreca il primo colpo a stupirsi.",
		"La gente vede uno gnomo in armatura e mi guarda oltre, in cerca del vero guerriero. Quando mi trova, ho già cominciato.",
	},
	["cls.warrior.muse.w28.guard.001"] = {
		"Quando hai la difesa al braccio, conta tutto il gomito. Se lo blocchi male, ogni colpo finisce nella spalla.",
		"Nessuno ti dice che il braccio che para vive nel gomito. Tienilo molle e la spalla paga ogni urto.",
		"Gomito piegato, mai teso. Un braccio dritto dietro la targa è una leva, e a tirarla è il nemico.",
	},
	["cls.warrior.muse.w28.guard.002"] = {
		"infila l'avambraccio nelle cinghie, chiude il pugno sulla maniglia di legno e dà due strattoni per vedere cosa cede.",
		"fa passare il braccio tra le cinghie della tavola di legno e ferro e la ruota di un quarto, in ascolto del cuoio che scricchiola.",
	},
	["cls.warrior.muse.w28.guard.003"] = {
		"Chi porta legno e ferro al braccio impara presto a leggerne il bordo. Ogni scheggiatura è un colpo finito lontano dalla mia faccia.",
		"Il bordo di una targa raccoglie morsi come un tavolo d'osteria raccoglie tacche di coltello. Ognuno è qualcosa che alla mia faccia non è arrivato.",
	},
	["cls.warrior.muse.w28.guard.004"] = {
		"Allacciarsi una difesa al braccio è una promessa a chi mi sta dietro: colpite questa, non loro.",
		"Quando prendo legno e ferro al braccio, mi iscrivo per essere la cosa che viene colpita. Firmo ogni volta.",
		"Una targa al braccio dice una cosa sola a chi guarda, più forte di qualunque vanteria: mira qui.",
	},
	["cls.warrior.muse.w28.guard.005"] = {
		"La forza di un colpo fermato deve pur finire da qualche parte. Quasi sempre finisce nei denti.",
		"Un colpo parato non sparisce. Risale il braccio, si ferma nella clavicola e ci resta per ore.",
		"Ogni botta sulla difesa viene passata di mano: polso, gomito, spalla, mascella. È la mascella a ritirare il pacco.",
	},
	["cls.warrior.muse.w28.guard.006"] = {
		"estrae una scheggia dalla faccia di legno della targa e la butta via senza guardare.",
		"passa il pollice sulla superficie segnata della difesa, fermandosi sulla tacca più profonda come per chiederle qualcosa.",
	},
	["cls.warrior.muse.w28.guard.007"] = {
		"Una difesa copre bene un corpo solo e male due. Quel conto l'ho dovuto fare di fretta più spesso di quanto vorrei.",
		"Un braccio che para, un corpo. Allargalo su due e a ciascuno tocca mezzo muro.",
	},
	["cls.warrior.muse.w28.guard.008"] = {
		"Legno al centro, ferro sul bordo, cuoio dietro, e una testa dura a reggerlo. Tutto qui.",
		"Legno, ferro, cuoio e un braccio testardo. La ricetta nessuno l'ha mai migliorata.",
	},
	["cls.warrior.muse.w28.guard.009"] = {
		"Sopra il bordo, mai di lato. Nell'attimo in cui sbircio oltre il margine, qualcosa trova il varco.",
		"Occhi appena sopra il bordo, mento nascosto dietro. Gli istruttori lo ripetono cento volte; il primo graffio sulla guancia lo dice meglio.",
	},
	["cls.warrior.muse.w28.guard.010"] = {
		"In spalla, la difesa s'impiglia in ogni stipite e in ogni trave bassa. Si comporta bene solo quando sta davanti.",
		"In marcia mi sbatte sulle gambe e s'incastra in ogni architrave. Fa la brava solo quando lavora.",
	},
	["cls.warrior.muse.w28.guard.011"] = {
		"siede con la difesa appoggiata a un ginocchio, una mano posata sul bordo come si tiene la mano su un cane che dorme.",
		"appoggia allo stinco la tavola di legno e ferro e tiene due dita agganciate al bordo, anche a riposo.",
		"si sistema accanto alla targa posata a terra, abbastanza vicino da poterla sollevare con un solo gesto di lato.",
	},
	["cls.warrior.muse.w28.guard.012"] = {
		"Certi giorni porto la difesa, certi giorni la lascio e prendo l'arma più pesante. Nessuna delle due scelte è più coraggiosa: costano cose diverse.",
		"Difesa sì o difesa no: in fondo è una domanda su chi paga. Io adesso, o io più tardi.",
	},
	["cls.warrior.muse.w28.guard.013"] = {
		"Una difesa tenuta piatta si prende tutto il colpo. Inclinala di poco e metà finisce per terra, scivolando via.",
		"La forza tiene su il braccio. È l'angolo a fare il lavoro: lascia che il colpo slitti via invece di fermarlo di netto.",
		"Mai incontrare un colpo di petto. Ruota appena la faccia della targa, e il filo non trova niente da mordere.",
	},
	["cls.warrior.muse.w28.guard.014"] = {
		"Non appoggiarti lì sopra. Quel legno ha avuto una settimana dura, proprio come me.",
		"Attento a quella targa, per favore. Di botte questa settimana ne ha prese abbastanza.",
	},
	["cls.warrior.muse.w28.guard.015"] = {
		"Da dietro una difesa ogni colpo suona uguale: un tonfo di legno, piatto, come se dall'altra parte qualcuno stesse tirando su una casa.",
		"Dietro le assi, uno scontro sembra una bottega di falegname. Colpo, colpo, una scheggia, un'imprecazione che non è mia.",
	},
	["cls.warrior.muse.w28.guard.016"] = {
		"guarda lungo il bordo della targa come un falegname che giudica un'asse, e aggrotta la fronte davanti alla curvatura.",
		"tiene la difesa a braccio teso, la inclina verso la luce e sospira per una nuova imbarcatura nelle assi.",
	},
	["cls.warrior.muse.w28.guard.017"] = {
		"Con la difesa alzata creo dietro di me un piccolo angolo di quiete. Qualcuno finisce sempre per starci dentro.",
		"Un braccio che para, alzato, fa un piccolo spazio dove non cade niente. Non resta mai vuoto a lungo.",
	},
	["cls.warrior.muse.w28.guard.018"] = {
		"Un braccio per l'arma, uno per la difesa, e a forza di farlo non si somigliano più. Il mio corpo è sbilenco, ma in modo utile.",
		"Il braccio che regge la targa è diventato più grosso dell'altro. I sarti lo trovano spassoso.",
	},
	["cls.warrior.muse.w28.guard.019"] = {
		"Quando ho una difesa al braccio, è per chiunque ci stia dietro, non solo per me.",
		"Una targa è troppo grande per una persona sola. Per questo, quando la porto, mi metto davanti agli altri.",
	},
	["cls.warrior.muse.w28.guard.020"] = {
		"Sciogli le cinghie dopo una giornata lunga e il braccio si solleva da solo, come se avesse dimenticato quanto è leggero.",
		"Togli la difesa e il braccio continua a reggerla per un po', un poco sollevato, a guardia del niente.",
		"Tolta la targa, il braccio vuoto mi resta sospeso davanti come un cane che non vuole credere che la passeggiata sia finita.",
	},
	["cls.warrior.muse.w28.guard.021"] = {
		"batte una volta sull'umbone di ferro al centro della difesa, e quel suono sordo sembra bastare a rassicurare.",
		"colpisce con l'unghia l'umbone della targa e annuisce al suono, come un bottaio che saggia una botte.",
	},
	["cls.warrior.muse.w28.guard.022"] = {
		"Portando la difesa al braccio occupo più spazio, e ogni arciere nei paraggi lo prende come un invito.",
		"Dietro una targa sono un bersaglio più grosso, e chiunque abbia un arco se la prende sul personale.",
	},
	["cls.warrior.muse.w28.guard.023"] = {
		"Quasi tutti gli scontri li dimentico entro la settimana. Il legno al braccio no: li tiene tutti, incisi, dove chiunque può leggerli.",
		"Quello che ho dimenticato, la faccia di una difesa l'ha conservato: un elenco di colpi scritto in schegge.",
		"Per gli scontri ho poca memoria. Le assi di una targa li ricordano uno per uno, e mai a mio vantaggio.",
	},
	["cls.warrior.muse.w28.guard.024"] = {
		"Una buona difesa è anche vassoio, sgabello, tagliere e, nelle giornate storte, slitta.",
		"Vassoio, sgabello, tagliere. La targa si guadagna da vivere anche quando lo scontro è finito.",
	},
	["cls.warrior.muse.w28.guard.025"] = {
		"La maniglia della difesa si tiene a pugno chiuso, mai con le dita. Le dita sono proprio quello che il filo di un colpo va cercando.",
		"Chiudi tutto il pugno sull'impugnatura interna. Un dito lasciato fuori dal cuoio è un dito prestato al nemico.",
	},
	["cls.warrior.muse.w28.guard.026"] = {
		"rimette a posto un chiodo allentato sul bordo della targa battendolo col pomo dell'arma: tre colpetti attenti.",
		"ribatte un rivetto che si sollevava sul bordo della difesa, usando il pomo dell'arma come martello.",
		"rovescia la tavola di legno e ferro sulle ginocchia e pianta a fondo un chiodo che stava cedendo, poi lo saggia col pollice.",
	},
	["cls.warrior.muse.w28.guard.027"] = {
		"Il braccio dell'arma è per le mie questioni. Il braccio che para è di chiunque ne abbia bisogno.",
		"Una mano la uso per me. L'altra, quella dietro la difesa, la presto.",
	},
	["cls.warrior.muse.w28.guard.028"] = {
		"Ogni mercante batte le nocche sulla targa per dimostrare che è sana. Vorrei vederlo provare con un'ascia.",
		"Il venditore ci bussa sopra e dice: senti. Io ascolto un'altra cosa: il rumore che farà quando si spacca.",
	},
	["cls.warrior.muse.w28.guard.029"] = {
		"Dietro una difesa mi è concesso di rimpicciolire per un momento. Nessuno lo vede, e il momento passa.",
		"C'è una paura a cui la targa serve bene: ti lascia rannicchiare senza cedere un palmo.",
	},
	["cls.warrior.muse.w28.guard.030"] = {
		"si gira la difesa sulla schiena e scuote il braccio libero, dita aperte, come per scrollarne via l'acqua.",
		"si issa la targa sulla schiena tirandola per la cinghia e lascia il braccio vuoto penzolare e dondolare, come una fune quando le hanno tolto il secchio.",
	},
	["cls.warrior.muse.w28.guard.031"] = {
		"All'inizio dietro la difesa sobbalzavo. Ora guardo il colpo arrivare fino in fondo, perché so dove si fermerà.",
		"Imparare a tenere gli occhi aperti dietro una targa mi ha preso più tempo che imparare a sollevarla.",
		"Il braccio che para ha imparato in fretta il suo mestiere. Le palpebre ci hanno messo molto di più a smettere di chiudersi a ogni botta.",
	},
	["cls.warrior.muse.w28.guard.032"] = {
		"Gli istruttori amano dire che la difesa è venuta prima delle mura: un muro da portarsi dove c'erano guai.",
		"Il detto di ogni cortile d'addestramento: il muro aspetta i guai, la targa gli va incontro.",
	},
	["cls.warrior.muse.w28.guard.033"] = {
		"Le cinghie della difesa lasciano il loro segno: una fascia sull'avambraccio, liscia come un braccialetto, che non va mai via del tutto.",
		"Porta la targa abbastanza a lungo e la cinghia ti disegna sull'avambraccio un anello che nessun lavaggio toglie.",
	},
	["cls.warrior.muse.w28.guard.034"] = {
		"posa il mento sul bordo di una difesa piantata in verticale e per un po' non guarda niente di preciso.",
		"pianta in piedi la tavola di legno e ferro e incrocia le braccia sul bordo, il mento sul dorso delle mani.",
		"mette la targa ritta sul bordo e ci si appoggia come un contadino al cancello, senza nessuna fretta.",
	},
	["cls.warrior.muse.w28.guard.035"] = {
		"Il colpo va incontrato, non aspettato. Una difesa spinta avanti di un palmo incassa la metà di una che aspetta.",
		"Chi aspetta dietro la targa si fa piegare il braccio. Fai un passo dentro il colpo e arriva prima di avere tutto il suo peso.",
	},
	["cls.warrior.muse.w28.guard.036"] = {
		"Prima o poi ogni difesa si spacca. Il trucco è avere già in mano la prossima quando succede.",
		"Il legno cede. Non è un tradimento, è solo usura. Cerco di mandare in pensione la targa prima che sia lei a mandarci me.",
		"Nessuna difesa dura per sempre. Quelle che si crepano in cortile sono fortunate; le altre si crepano dove conta.",
	},
	["cls.warrior.muse.w28.honor.001"] = {
		"L'onore, quasi sempre, è roba piccola. Pagare al fabbro quel che gli devo. Non rubare l'uccisione facile dalla lotta di un altro.",
		"Quasi nessuno lo vede: un debito saldato puntuale, un nemico lasciato a chi lo stava già combattendo. L'onore è fatto soprattutto di questo.",
	},
	["cls.warrior.muse.w28.honor.002"] = {
		"Uccidere diventa più facile. Continuo ad aspettare di sentirmi peggio per questo, ed è l'attesa l'unica cosa che fa male.",
		"I primi mi sono rimasti addosso a lungo. Adesso se ne vanno appena il filo è pulito, e non so più di quale me fidarmi.",
		"Una volta ogni uccisione mi costava qualcosa. Il prezzo continua a scendere, e non riesco a decidere se sia un affare.",
	},
	["cls.warrior.muse.w28.honor.003"] = {
		"si guarda le mani a lungo, girandole, come per controllare di chi siano.",
		"studia il dorso di un guanto, poi il palmo, con l'attenzione silenziosa di chi rilegge una lettera due volte.",
	},
	["cls.warrior.muse.w28.honor.004"] = {
		"Mi dicono che sono una persona d'onore. Per lo più sono solo troppo {g:lento|lenta} per svignarmela senza pagare.",
		"La mia fama d'onore si regge soprattutto su una cosa: mento malissimo. La faccia mi tradisce sempre.",
	},
	["cls.warrior.muse.w28.honor.005"] = {
		"Quando un nemico lascia cadere l'arma e indietreggia, lo lascio andare. Uno scontro può chiudersi anche senza essere portato a termine.",
		"Certi nemici si arrendono a metà. Ho imparato a lasciarli fare. Inseguire chi ha smesso di combattere è un altro mestiere.",
		"La pietà mi costa un po' di rischio e mi compra un po' di pace in testa. Finora il patto regge.",
	},
	["cls.warrior.muse.w28.honor.006"] = {
		"Gli sconosciuti hanno cominciato a farsi da parte quando passo. Mi piace pensare che sia rispetto. Forse sono solo le ammaccature.",
		"Ormai la gente mi fa spazio. Rispetto, o le ammaccature sull'armatura? Non ho mai chiesto quale delle due.",
	},
	["cls.warrior.muse.w28.honor.007"] = {
		"Non combatto perché mi diverte. Combatto perché, quando non lo faccio, di solito ci rimette qualcuno più piccolo.",
		"Chiedimi perché lo faccio e ti darò ogni volta una risposta diversa. Quella vera è semplice: qualcuno più debole stava sulla strada di qualcosa di peggio.",
	},
	["cls.warrior.muse.w28.honor.008"] = {
		"Monete, orgoglio, un motivo per alzarmi. Potrei vestirlo di parole più nobili, ma lo saprei.",
		"In parte è la paga e in parte è l'orgoglio. Il resto lo sto ancora scoprendo.",
	},
	["cls.warrior.muse.w28.honor.009"] = {
		"Prima le promesse piccole. Chi rompe quelle non ha diritto di giurarne di grandi.",
		"La mia parola è corta e la mantengo. Le promesse lunghe sono per chi ha ginocchia migliori.",
	},
	["cls.warrior.muse.w28.honor.010"] = {
		"Il coraggio è un prestito. Ogni volta che lo spendo qualcuno passa a riscuotere: un ginocchio che non si piega più bene, un sussulto che prima non c'era.",
		"Nessuno ti dice che il coraggio manda il conto. Arriva dopo, a piccole rate, e non smette mai di arrivare.",
	},
	["cls.warrior.muse.w28.honor.011"] = {
		"si ferma accanto a niente di preciso e china il capo un istante, come passando davanti a una tomba che vede solo {g:lui|lei}.",
		"abbassa il capo per un momento, le labbra che formano poche parole destinate a nessuno dei vivi.",
	},
	["cls.warrior.muse.w28.honor.012"] = {
		"Quando la gente decide che sei {g:coraggioso|coraggiosa}, smette di chiederti se ti va di andare per {g:primo|prima}.",
		"Il guaio di avere fama di coraggio: ogni porta con dietro qualcosa di brutto, qualcuno me la tiene aperta.",
		"Fatti la fama di chi ha fegato e nessuno ti chiederà più di aspettare in fondo. Il fondo mi manca.",
	},
	["cls.warrior.muse.w28.honor.013"] = {
		"Era un nemico o solo qualcosa di spaventato che mi è venuto contro? Non lo saprò mai, e al filo non importa.",
		"Alcune delle bestie che ho abbattuto difendevano soltanto una tana. Cerco di ricordarmelo prima di concedermi di sentirmi {g:fiero|fiera}.",
	},
	["cls.warrior.muse.w28.honor.014"] = {
		"Stare davanti vuol dire che non c'è nessuno a dirmi che va tutto bene. Me lo dico da {g:solo|sola}, anche ad alta voce se serve.",
		"In prima fila si sta da soli, ma si vede meglio. Ho fatto pace con tutte e due le cose.",
	},
	["cls.warrior.muse.w28.honor.015"] = {
		"Gli istruttori insegnano i colpi bassi insieme a quelli puliti. La scelta la lasciano a me, ed è la lezione più dura.",
		"Ogni trucco sporco funziona. Non è mai stata quella la domanda. La domanda è cosa diventerei dopo.",
	},
	["cls.warrior.muse.w28.honor.016"] = {
		"si raddrizza un poco, come se qualcuno d'importante stesse guardando, anche se non guarda nessuno.",
		"squadra le spalle per abitudine, come si fa sotto lo sguardo di un sergente severo.",
		"si spolvera una manica e si mette in una specie di attenti, davanti a nessuno.",
	},
	["cls.warrior.muse.w28.honor.017"] = {
		"La parte dell'uccidere di cui nessuno parla è il silenzio subito dopo. Tutto ciò che gridava, semplicemente, smette.",
		"Quello che mi resta non è il colpo. È quanto diventa tutto immobile, quando è fatta.",
	},
	["cls.warrior.muse.w28.honor.018"] = {
		"Gli scontri leali sono una bella idea. Devo ancora incontrare un lupo che ne abbia sentito parlare.",
		"Io combatto lealmente. L'altra parte il messaggio non lo riceve quasi mai, e ho smesso di mandarlo.",
		"Il gioco leale è un'usanza bellissima. Banditi e cinghiali non l'hanno mai sottoscritta.",
	},
	["cls.warrior.muse.w28.honor.019"] = {
		"La forza lasciata a far niente inacidisce. Preferisco spendere la mia per qualcosa che ne aveva bisogno.",
		"Qualunque cosa debbano fare queste braccia, non è penzolare lungo i fianchi. Meglio spenderle dove qualcun altro non può.",
	},
	["cls.warrior.muse.w28.honor.020"] = {
		"Un incontro d'allenamento in cui non si rischia niente ha comunque delle regole. Se le rompo lì, quando conta non resta niente a fermarmi.",
		"Mi alleno come combatterei sul serio: con le regole che vorrei rispettate. È in allenamento che nascono le abitudini.",
	},
	["cls.warrior.muse.w28.honor.021"] = {
		"abbassa l'arma di un palmo, poi ancora un poco, come in ascolto di un motivo per tenerla alzata.",
		"lascia l'arma pendere lungo il fianco e resta lì con l'aria di chi soppesa una scelta già fatta.",
	},
	["cls.warrior.muse.w28.honor.022"] = {
		"Le storie sui combattenti crescono a ogni racconto: il doppio dei nemici, metà delle ferite. Se mai ne crescerà una intorno a me, la lascerò fare. Sarà la versione migliore.",
		"I racconti raddoppiano i nemici e dimezzano le ferite. A me sta bene. Nessuno vuole sentir parlare di quanto si zoppicava.",
	},
	["cls.warrior.muse.w28.honor.023"] = {
		"Ogni scontro mi lima via un pezzetto. Spero che quel che resta, alla fine, sia ancora qualcuno che mi sarebbe piaciuto.",
		"Il mestiere mi carteggia, uno scontro dopo l'altro. Ogni tanto controllo che la forma sotto sia ancora la mia.",
	},
	["cls.warrior.muse.w28.honor.024"] = {
		"Spesso il lavoro è solo sfoltire: tante pelli, tanti artigli, paga alla consegna. L'onore non c'entra, e mi guardo bene dal fingere il contrario.",
		"Non ogni uccisione è una battaglia. Tante sono solo un lavoro con un numero attaccato, e cerco almeno di farle in modo onesto: rapide e pulite.",
	},
	["cls.warrior.muse.w28.honor.025"] = {
		"Quando uno scontro va male, lo racconto com'è andato. Ogni storia arrotondata è una bugia a cui qualcun altro potrebbe affidare la vita.",
		"Non lucido uno scontro andato male mentre lo racconto. Qualcuno potrebbe preparare il prossimo sulla mia parola.",
	},
	["cls.warrior.muse.w28.honor.026"] = {
		"Ogni nemico che risparmio potrebbe tornare con degli amici. Conosco l'aritmetica. Continuo a sbagliarla apposta.",
		"Lasciarne andare uno è una scommessa, e la posta è la mia pelle. Certe scommesse vale la pena perderle.",
		"Risparmiare un nemico non è mai sicuro. È solo il genere di rischio con cui riesco a convivere.",
	},
	["cls.warrior.muse.w28.honor.027"] = {
		"Guarda quelli brizzolati in qualunque caserma: non si vantano mai. Credevo fosse modestia. Adesso credo che siano stanchi del rumore.",
		"I veterani veri non si vantano. Qualunque cosa abbiano fatto, non hanno più bisogno che si sappia.",
	},
	["cls.warrior.muse.w28.honor.028"] = {
		"Voler essere {g:ricordato|ricordata} è un ottimo modo per morire presto. Il desiderio lo tengo, ma alla catena corta.",
		"Un nome in una canzone vale ben poco per chi ci sta sepolto sotto.",
	},
	["cls.warrior.muse.w28.honor.029"] = {
		"Frugo nelle tasche dei caduti come chiunque in questo mestiere. Solo che prima borbotto una scusa. Abitudine.",
		"Le monete prese a un morto si spendono lo stesso. Chiedo scusa comunque, e una volta su due lo penso davvero.",
	},
	["cls.warrior.muse.w28.honor.030"] = {
		"Chi mi sta di fronte ha probabilmente ragioni buone quanto le mie. Posso crederlo e non cedere comunque di un palmo.",
		"Non ho bisogno che i miei nemici siano malvagi. Basta che stiano sulla strada di qualcosa che ho promesso di difendere.",
	},
	["cls.warrior.muse.w28.honor.031"] = {
		"resta {g:fermo|ferma} un momento più del necessario, come in attesa del congedo di qualcuno che non c'è.",
		"mantiene un'immobilità da soldato per un conto fino a dieci, poi la rompe con una piccola alzata di spalle, come ricordandosi che non c'è nessuno a cui fare rapporto.",
	},
	["cls.warrior.muse.w28.honor.032"] = {
		"I ringraziamenti mi mettono più in imbarazzo delle ferite. Una ferita, almeno, sa cosa dire.",
		"Quando qualcuno mi ringrazia non so mai dove mettere le mani. Coi lividi è più semplice: so dove vanno.",
	},
	["cls.warrior.muse.w28.honor.033"] = {
		"L'onore è la cosa più pesante che porto, e l'unico pezzo che non venderei mai al fabbro.",
		"Ho venduto vecchio equipaggiamento, ho barattato buoni stivali. La parola l'ho tenuta. Nessuno offre monete per quella, ed è ciò che mi mancherebbe di più.",
	},
	["cls.warrior.muse.w28.honor.034"] = {
		"L'onore dice resta. Il buonsenso dice che quella cosa è tre volte me. Quasi sempre li lascio litigare mentre decidono i piedi.",
		"Orgoglio e buonsenso raramente sono d'accordo su quando andarsene. Ho imparato a dar ragione a quello che zoppica meno.",
	},
	["cls.warrior.muse.w28.honor.035"] = {
		"Parte di ciò che abbatto un tempo camminava come una persona. Cerco di colpire come se lo fosse ancora: in modo pulito, senza disprezzo.",
		"Quando i morti mi vengono addosso, ricordo che avevano un nome. Il colpo non rallenta. Cambia solo quello che penso mentre lo porto.",
	},
	["cls.warrior.muse.w28.honor.036"] = {
		"Non per la gloria. Per chi non può farlo da sé.",
		"La gloria si arrangi. Io sono qui per chi non poteva venire.",
		"Le canzoni le insegua qualcun altro. Io sono qui perché altri non debbano esserci.",
	},
	["cls.warrior.muse.w28.honor.037"] = {
		"Una fama di coraggio si costruisce in cento scontri e si spende con un solo passo indietro sbagliato.",
		"La gente ricorda l'unica volta che hai esitato molto più a lungo delle dozzine in cui non l'hai fatto. Ingiusto. Ma vero.",
	},
	["cls.warrior.muse.w28.honor.038"] = {
		"Nessuno nasce con l'onore. È un'abitudine, che si tiene o si lascia, una piccola scelta dopo l'altra.",
		"L'onore non è una cosa che ho. È una cosa che continuo a fare, o smetto di fare, ogni volta che è scomoda.",
	},
	["cls.warrior.muse.w28.honor.039"] = {
		"intravede il proprio riflesso in un pezzo d'armatura lucidato e si sistema l'espressione in qualcosa di più eroico, poi ci rinuncia.",
		"prova un'aria severa e nobile, la tiene per un momento, poi la lascia scivolare nella solita faccia di sempre.",
	},
	["cls.warrior.muse.w28.honor.040"] = {
		"Ogni tanto mi chiedo se chi mi manda sappia cosa mi sta chiedendo. Vado comunque. Il dubbio non mi esonera dal lavoro.",
		"Non sempre credo nella causa. Credo nel portare a termine quello che ho accettato, e deve bastare.",
	},
	["cls.warrior.muse.w28.honor.041"] = {
		"mette da parte qualche moneta in un borsellino a sé, con cura, come se appartenesse a qualcun altro.",
		"conta due volte una piccola somma e la lega a parte: un debito, a giudicare dall'aria, tenuto lontano dal resto.",
		"separa una moneta dalle altre e la rigira qualche volta tra le dita prima di riporla in un posto più sicuro.",
	},
	["cls.warrior.muse.w28.honor.042"] = {
		"strofina una macchia scura sul guanto che da tempo non vuole più andare via.",
		"nota una vecchia macchia sul polsino, la sfrega col pollice e ci rinuncia con un piccolo cenno cupo.",
	},
	["cls.warrior.muse.w28.honor.043"] = {
		"posa l'arma di piatto sui palmi e si china appena su di essa, una piccola cortesia privata senza pubblico.",
		"si porta il piatto dell'arma al petto, per un istante, come si suggella una promessa.",
	},
	["cls.warrior.muse.w28.honor.044"] = {
		"guarda a lungo l'arma che ha in mano, come a soppesarla contro qualcosa che non è acciaio.",
		"fa ruotare lentamente l'arma, senza guardare il filo ma qualcosa di più difficile da vedere.",
	},
	["cls.warrior.muse.w28.honor.045"] = {
		"Paga quel che devi, finisci quel che cominci, lascia stare chi è a terra. Il mio codice è tutto qui.",
		"Le mie regole stanno sull'unghia di un pollice: debiti pagati, lavori finiti, e chi si arrende libero di andarsene.",
	},
	["cls.warrior.muse.w28.honor.046"] = {
		"Se qualcuno lo chiede, ho dato spettacolo. Se qualcuno c'era, me la sono cavata.",
		"Chiedilo a me, ti dirò che è andata bene. Chiedilo a chi ha visto, e preparati.",
		"Lo racconterò con modestia. E lo racconterò spesso.",
	},
	["cls.warrior.muse.w28.human.001"] = {
		"Un nano ha due secoli per perfezionare una guardia. A un umano le ginocchia ne concedono trenta buoni, se va bene. Così impariamo in fretta: male all'inizio, poi un po' meno male.",
		"Agli umani non è dato molto tempo per diventare maestri di qualcosa. Forse per questo gli istruttori di Stormwind urlano: non c'è tempo per ripeterlo due volte.",
		"Le vite brevi fanno allievi svelti. Un guerriero umano deve farsi valere entro i trent'anni, o mai più.",
	},
	["cls.warrior.muse.w28.human.002"] = {
		"si mette a riposo come fanno le guardie di Stormwind al loro posto: piedi larghi quanto le spalle, entrambe le mani sull'arma, lo sguardo su niente in particolare.",
		"assume la postura squadrata e semplice di una sentinella di Stormwind, il peso ben distribuito, le mani incrociate sull'impugnatura, come se il cambio dovesse arrivare da un momento all'altro.",
		"pianta entrambi i piedi e lascia ricadere le spalle nella postura paziente di una guardia cittadina, quella che regge un turno intero senza spostarsi.",
	},
	["cls.warrior.muse.w28.human.003"] = {
		"Fu Lothar, raccontano le cronache, a guidare la gente fuori da Stormwind in fiamme durante la Prima Guerra. Il regno lo ricorda per chi mise in salvo, non per chi abbatté. Se mai qualcuno si ricorderà di me, vorrei che fosse così.",
		"Il Leone di Azeroth compare in ogni canzone d'osteria degli umani, e nessuna conta i nemici che ha ucciso. Contano i profughi. Questo dice tutto su cosa la mia gente pensi che serva un guerriero.",
	},
	["cls.warrior.muse.w28.human.004"] = {
		"I vecchi soldati chiamano ancora 'fante' qualunque guerriero, una parola rimasta dalla Seconda Guerra. Vuol dire uno che va alla battaglia a piedi e lì rimane. Ho sentito di peggio.",
		"Fanti: così l'Alleanza di Lordaeron chiamava quelli come me, raccontano i veterani nelle taverne. Niente cavallo, niente stendardo tuo. Solo i tuoi piedi e chi ti marcia accanto.",
	},
	["cls.warrior.muse.w28.human.005"] = {
		"Spalla a spalla, il passo sul tamburo. Gli umani hanno vinto guerre a forza di annoiarsi tutti insieme.",
		"Nessuna tecnica segreta, mi spiace. Noi umani ci esercitiamo finché diventiamo noiosi, e poi un altro po'.",
		"Il grande segreto marziale di Stormwind? Esercizio, e tanta gente. Mi spiace deluderti.",
	},
	["cls.warrior.muse.w28.human.006"] = {
		"Alcuni dei combattenti più duri del regno non hanno mai visto un vero istruttore: contadini del Westfall in maglie prese in prestito, che si sono fatti una milizia quando la corona non ha mandato nessuno.",
		"Quando il mio equipaggiamento mi pare scadente, penso alla Milizia del Westfall che si addestra con forconi ed elmi arrugginiti. E tiene la posizione lo stesso.",
	},
	["cls.warrior.muse.w28.human.007"] = {
		"La Luce la lascio ai sacerdoti della mia gente. Quando ne parlano chino il capo, come fanno gli umani, e poi vado a controllare le cinghie. Tutte e due le cose somigliano un po' a una preghiera.",
		"Le campane della cattedrale suonano per la Luce, e io le ascolto come ogni umano di Stormwind. Ma la devozione di un guerriero è più spoglia: un filo oliato, una fibbia aggiustata, una promessa mantenuta.",
	},
	["cls.warrior.muse.w28.human.008"] = {
		"Dopo la Seconda Guerra il regno rinchiuse gli orchi sconfitti nei campi, raccontano le cronache. Quegli stessi orchi adesso hanno una città e un Capoguerra. Cerco di ricordarmelo, prima di dire che una lotta è chiusa.",
		"Erano gli umani, una volta, a sorvegliare i campi di internamento. I prigionieri ne sono usciti e hanno fondato una nazione. Una lezione per chiunque, nel mio mestiere, creda che un nemico battuto resti battuto.",
	},
	["cls.warrior.muse.w28.human.009"] = {
		"Alcuni dei morti che marciano con l'Orda, un tempo, si addestravano sugli stessi manuali dei fanti di Stormwind. Se mai uno di loro si metterà in guardia davanti a me, mi chiedo di chi riconoscerò la postura.",
		"I soldati di Lordaeron imparavano la guardia come gli umani di ogni luogo. Ora alcuni di loro sono Reietti. È dura trovarsi di fronte un corpo a cui hanno insegnato quello che hanno insegnato a me.",
	},
	["cls.warrior.muse.w28.human.010"] = {
		"controlla i ribattini lungo un braccio dell'armatura, contandoli in un borbottio basso con la cadenza secca di un sergente istruttore di Stormwind.",
		"passa in rassegna le fibbie una per una mormorando 'uno, due, a posto', un ritmo da piazza d'armi più umano di qualunque altra cosa in quel momento.",
		"tira ogni cinghia a turno, da sinistra a destra, dall'alto in basso, nell'ordine esatto che abbaierebbe un sergente di Stormwind, e aggrotta la fronte davanti a una che ha ceduto.",
	},
	["cls.warrior.muse.w28.human.011"] = {
		"Bolvar Fordragon custodisce la città per un re scomparso e non prende mai il trono per sé. È il guerriero che vorrei essere: quello che tiene il posto senza reclamarlo.",
		"Ogni giorno Bolvar Fordragon sta accanto a un trono vuoto, e lo lascia vuoto. La mia gente ha conosciuto signori avidi. Uno leale, in armatura, merita che lo si noti.",
	},
	["cls.warrior.muse.w28.human.012"] = {
		"Gli umani non hanno riti di clan, né antenati che sussurrano, né diecimila anni di memoria. Abbiamo l'addestramento, la testardaggine e l'un l'altro. Ci è bastato per tre guerre.",
		"Altri popoli combattono con qualcosa di antico alle spalle. Il mio combatte con un manuale, un sergente e l'abitudine di ricostruire. Comincio a pensare che non sia un'eredità da poco.",
		"Come si sta in guardia, a un umano non l'ha mai insegnato un anziano. L'ha fatto un sergente, l'ha messo per iscritto, e quello dopo l'ha ricopiato. La nostra tradizione è tutta qui, e funziona.",
	},
	["cls.warrior.muse.w28.human.013"] = {
		"Acciaio semplice e schiena dritta. La mia gente non ha mai avuto molto di più, e di solito è bastato.",
		"Schiena dritta e acciaio comune. È questo che un umano porta in battaglia.",
		"Acciaio umano, rammendi umani, e sto in piedi. Non fare quella faccia.",
	},
	["cls.warrior.muse.w28.human.014"] = {
		"Stormwind costruisce un muro, lo perde, lo rialza più alto. Vengo da una muratura molto testarda.",
		"Bruciatelo pure, e noi lo rimetteremo in piedi in pietra bianca. È così che la mia gente risponde quasi a tutto.",
	},
	["cls.warrior.muse.w28.human.015"] = {
		"I banditi del Westfall erano scalpellini, un tempo, che la corona non ha mai pagato. Le guardie dicono che menano il randello come un mazzuolo, di spalla. Conviene saperlo prima di incontrarne uno.",
		"I Defias hanno imparato il mestiere sulle impalcature, non in un cortile d'armi. Ogni loro colpo è un colpo da muratore: pesante, dritto verso il basso, lento a tornare.",
	},
	["cls.warrior.muse.w28.human.016"] = {
		"La Northshire Abbey addestra sacerdoti e guerrieri nello stesso cortile. Gli uni imparano a curare, gli altri a procurargli qualcosa da curare.",
		"A Northshire i guerrieri si esercitano a portata d'orecchio delle preghiere dell'abbazia. Gli umani imparano presto che acciaio e fede possono dividere un cortile e lasciarsi in pace a vicenda.",
	},
	["cls.warrior.muse.w28.human.017"] = {
		"strofina col pollice il leone inciso su una fibbia, lucidandolo senza farci caso, come certi toccano una moneta di casa.",
		"si sofferma su un leone impresso in una delle cinghie, l'antico segno di Stormwind, poi tira la cinghia e lo copre.",
	},
	["cls.warrior.muse.w28.human.018"] = {
		"Ormai la strada è stata abbastanza lunga da farmi capire i vecchi soldati nelle taverne di Stormwind. Brindano ai nomi, mai alle vittorie. Le vittorie non sono mai state la parte che resta.",
		"Un tempo mi chiedevo perché i reduci delle guerre del regno alzassero il bicchiere ai morti e non alle battaglie. Ho camminato abbastanza da smettere di chiedermelo.",
	},
	["cls.warrior.muse.w28.human.019"] = {
		"Quando l'Alleanza fu forgiata, i nani portarono i fucili e gli elfi gli archi. Gli umani portarono più piedi di tutti, e l'abitudine di marciarci sopra. Qualcuno doveva pur farlo.",
		"Ogni popolo dell'Alleanza ha il suo dono. Il nostro, credo, è presentarsi in gran numero e rifiutarsi di tornare a casa.",
	},
	["cls.warrior.muse.w28.human.020"] = {
		"Intorno a Lakeshire la gente ha gli orchi Blackrock sulle colline da più tempo di quanto vorrebbe. Le guardie si addestrano con quello che il paese sul lago può permettersi. Gli umani fanno soldati con quello che trovano in giro.",
		"Lakeshire monta la guardia con troppo pochi uomini e acciaio prestato, dicono i viaggiatori, e i Blackrock non l'hanno ancora presa. È il modo umano di fare la guerra: non bastare mai, e non andarsene mai.",
	},
	["cls.warrior.muse.w28.human.021"] = {
		"ripete nell'aria una breve sequenza: passo, affondo, rientro, passo. Niente di elaborato, il genere di cosa che qualunque milizia dei regni umani imparerebbe in una sola lezione.",
		"esegue a metà velocità un semplice esercizio da fante, gli stessi quattro movimenti ripetuti più volte, squadrati e affidabili come un muretto di campagna.",
	},
	["cls.warrior.muse.w28.human.022"] = {
		"si strofina i palmi sulle ginocchia prima di riprendere l'arma, come fa un bracciante prima di un lungo turno di lavoro con la falce.",
		"solleva l'arma a due mani con un piccolo grugnito, con la calma di un aratore che raccoglie un attrezzo, senza alcuna cerimonia.",
	},
	["cls.warrior.muse.w28.human.023"] = {
		"Per il regno, allora. Per quello che ne resta, ovunque sia finito.",
		"Stormwind manda fuori i suoi guerrieri con un leone sul petto e nessuna promessa di ritorno. Il leone me lo prendo.",
	},
	["cls.warrior.muse.w28.kaldorei.001"] = {
		"Le Sentinelle vegliano sulle foreste della mia gente da diecimila anni. Qualunque kaldorei prenda un'arma entra in un turno di guardia molto lungo.",
		"Diecimila anni di Sentinelle, e nessuna è mai stata davvero sollevata dall'incarico. Stranamente, la cosa mi conforta.",
	},
	["cls.warrior.muse.w28.kaldorei.002"] = {
		"Da Hyjal la mia gente può invecchiare. Ogni ferita, adesso, conta un po' di più di quanto contasse un tempo per gli anziani. Saperlo mi fa combattere con più attenzione.",
		"A Hyjal fu sacrificato l'Albero del Mondo, e con lui gli anni senza fine. Un guerriero kaldorei deve imparare quello che gli altri popoli hanno sempre saputo: il corpo tiene il conto.",
	},
	["cls.warrior.muse.w28.kaldorei.003"] = {
		"Gli anziani dicono che la foresta vince ogni battaglia aspettando. Provo a combattere così. Le mie mani sono più giovani del detto.",
		"Pazienza kaldorei, la chiamano gli anziani: lasciare che il nemico consumi le forze contro la corteccia. La mia si assottiglia prima della loro, ma regge.",
	},
	["cls.warrior.muse.w28.kaldorei.004"] = {
		"resta immobile così a lungo che l'equipaggiamento smette di fare qualsiasi rumore, quel genere di immobilità che una Sentinella mantiene al suo posto.",
		"si ferma alla maniera dei kaldorei: non a riposo, esattamente, solo senza più muoversi, come se l'attesa fosse una cosa da fare bene.",
		"si fa immobile tutto d'un tratto, il peso in equilibrio, gli occhi socchiusi, come una sentinella kaldorei che tiene il posto senza dare l'impressione di esserci.",
	},
	["cls.warrior.muse.w28.kaldorei.005"] = {
		"Nella Guerra degli Antichi la mia gente combatté la Legione Infuocata con la stregoneria dei suoi nobili alle spalle, e poi vi rinunciò. Rimasero l'acciaio e la volontà. Bastarono per ricominciare.",
		"Dopo la distruzione del Pozzo deponemmo la magia, raccontano gli anziani. Ai kaldorei rimase l'arma in pugno. Io la tengo come un'eredità.",
	},
	["cls.warrior.muse.w28.kaldorei.006"] = {
		"In battaglia non chiedo niente a Elune. Le sacerdotesse dicono che lei guarda comunque. Mi è sempre sembrato abbastanza.",
		"La preghiera di un guerriero a Elune è breve: fa' che io sia dove servo. Al resto posso pensare da me.",
	},
	["cls.warrior.muse.w28.kaldorei.007"] = {
		"Asce orchesche nell'Ashenvale, e gli alberi antichi che cadono per sfamare i loro campi di taglialegna. Quando mi esercito, sono quei ceppi che vedo.",
		"I Warsong sono entrati nell'Ashenvale come se gli alberi fossero solo legname. Ogni guerriero kaldorei che conosco tiene affilato quel dolore.",
	},
	["cls.warrior.muse.w28.kaldorei.008"] = {
		"Gli orchi uccisero Cenarius, e gli orchi combatterono accanto alla mia gente a Hyjal. Un guerriero deve scegliere quale ricordo portarsi in battaglia. Io li porto tutti e due, e pesano.",
		"Alcuni kaldorei non perdoneranno mai la morte di Cenarius. Altri ricordano gli orchi che tennero la linea a Hyjal. Io non ho ancora deciso da che parte stare.",
	},
	["cls.warrior.muse.w28.kaldorei.009"] = {
		"Diecimila anni di memoria, e ancora nessuno ha trovato un modo migliore di tenere una linea che starci dentro.",
		"La mia gente ricorda tutto dalla Guerra degli Antichi. E quello che ricordiamo, per lo più, è: tieni duro.",
	},
	["cls.warrior.muse.w28.kaldorei.010"] = {
		"Le Sentinelle combattono in silenzio; il primo suono che fanno è il colpo stesso, dicono gli anziani. Il grido di un guerriero, in bocca a un kaldorei, sembra ancora preso in prestito.",
		"Tra la mia gente il silenzio, in battaglia, è un pregio. Il mio mestiere vuole un ruggito. Ho imparato a concederglielo, ma non mi sembra mai del tutto mio.",
	},
	["cls.warrior.muse.w28.kaldorei.011"] = {
		"esegue una lenta sequenza d'esercizio senza un solo tintinnio, come se ogni giuntura dell'armatura fosse fasciata di stoffa, con il passo felpato di un felino a caccia.",
		"attraversa una guardia e una rotazione così in silenzio che l'unico suono è il filo dell'arma che fende l'aria.",
	},
	["cls.warrior.muse.w28.kaldorei.012"] = {
		"Le Sentinelle lanciano le loro lame ricurve; io porto quello che porta un guerriero. Eppure la curva di quel volo ritorna nel mio modo di colpire, come se me l'avesse insegnata prima la foresta.",
		"Le armi kaldorei sono fatte per curvare, dicono i fabbri di Darnassus: lame piegate come una falce, lame da lancio che girano come foglie che cadono. Qualunque cosa impugni, la faccio girare ad arco.",
	},
	["cls.warrior.muse.w28.kaldorei.013"] = {
		"I druidi dormono per anni nel Sogno di Smeraldo e si risvegliano in un mondo cambiato. A un guerriero non è concessa una pazienza simile: qualunque cosa arrivi, arriva adesso.",
		"Malfurion cammina nel Sogno, dicono i druidi, e da moltissimo tempo. Qualcuno deve restare sveglio e armato. Tocca a quelli come me.",
	},
	["cls.warrior.muse.w28.kaldorei.014"] = {
		"Teldrassil fu fatto crescere senza la benedizione dei draghi, sussurra qualcuno a Darnassus. Non è affar mio, è roba da druidi. Io monto la guardia comunque.",
		"Si mormora del nuovo Albero del Mondo: piantato in fretta, e senza consenso. Un guerriero sta fuori dalle liti dei druidi, e intanto fa la guardia.",
	},
	["cls.warrior.muse.w28.kaldorei.015"] = {
		"sfiora con due dita il piatto dell'arma e poi la fronte, un gesto piccolo e preciso che sembra molto più antico dell'arma stessa.",
		"posa per un attimo il palmo sull'arma, il capo chino, con un garbo tutto kaldorei che non chiede niente e non promette niente ad alta voce.",
	},
	["cls.warrior.muse.w28.kaldorei.016"] = {
		"I satiri erano nobili della mia gente, un tempo, prima di consegnarsi alla Legione. Combatterli è brutto in un modo in cui nessuna bestia lo è mai.",
		"Un satiro era un kaldorei, tanto tempo fa. Se dovrò abbatterne uno, non lascerò che questo mi rallenti il braccio. Lascerò che renda il colpo più pulito.",
	},
	["cls.warrior.muse.w28.kaldorei.017"] = {
		"Gli anziani che stavano presso il Pozzo dell'Eternità ricordano cosa costò l'orgoglio alla mia gente. A un guerriero kaldorei si insegna a temere l'arroganza prima di qualunque nemico.",
		"Per vanità, un tempo, i kaldorei hanno perso un continente. In ogni battaglia mi sorveglio, in cerca del primo segno di quella.",
	},
	["cls.warrior.muse.w28.kaldorei.018"] = {
		"Anche la pazienza è un'arma. Solo che ci vuole di più a menarla.",
		"Posso aspettare più di te. La mia gente si è allenata parecchio.",
	},
	["cls.warrior.muse.w28.kaldorei.019"] = {
		"I furbolg erano amici della mia gente, un tempo. Ora molti di loro delirano nei boschi avvelenati del Felwood. Se con loro si arriva alle armi, non ne traggo alcun piacere.",
		"Un furbolg corrotto resta comunque il vecchio alleato di qualcuno. I guerrieri kaldorei non cantano quelle battaglie.",
	},
	["cls.warrior.muse.w28.kaldorei.020"] = {
		"Shandris Feathermoon tiene una roccaforte nel Feralas con Sentinelle che non si piegano. Quando le braccia si stancano, prendo in prestito un po' della loro ostinazione.",
		"Laggiù nel Feralas le Sentinelle di Feathermoon tengono il loro posto lontano da qualunque aiuto. Un guerriero kaldorei misura su di loro la propria resistenza.",
	},
	["cls.warrior.muse.w28.kaldorei.021"] = {
		"sposta il peso dal tallone alla punta senza un suono, anche con l'equipaggiamento pesante, con la cura felpata che i kaldorei sembrano portare ovunque.",
		"fa qualche passo lento avanti e indietro, posando ogni piede come se il terreno dormisse e non valesse la pena svegliarlo.",
	},
	["cls.warrior.muse.w28.kaldorei.022"] = {
		"inclina un lungo orecchio verso un piccolo rumore, resta così per un istante, poi lascia che l'arma torni a posarsi.",
		"si immobilizza con entrambe le lunghe orecchie rivolte all'indietro, ascoltando oltre l'equipaggiamento qualcosa che solo un kaldorei si prenderebbe la briga di sentire.",
	},
	["cls.warrior.muse.w28.kaldorei.023"] = {
		"Per le foreste, e per chi dorme sotto di esse.",
		"Darnassus cura i suoi giardini. Io curo il filo. Stesso lavoro, attrezzi diversi.",
	},
	["cls.warrior.muse.w28.kaldorei.024"] = {
		"Fretta? La mia gente ha imparato la parola da poco.",
		"Giovane, per essere un kaldorei. Il che vuol dire che ho comunque più anni di quasi tutto ciò che mi toccherà combattere.",
	},
	["cls.warrior.muse.w28.kaldorei.025"] = {
		"La Warrior's Terrace di Darnassus dev'essere il campo d'addestramento più quieto che esista. Acciaio contro acciaio, e tra un colpo e l'altro, foglie.",
		"Darnassus addestra i suoi guerrieri su una terrazza tra gli alberi, e perfino gli esercizi lì hanno qualcosa di sommesso. Nei cortili d'armi di altri popoli lo scambierebbero per un santuario.",
	},
	["cls.warrior.muse.w28.lesson.001"] = {
		"Ogni visita dall'istruttore rivolta il mestiere da cima a fondo. Entro sapendo combattere in un modo ed esco sapendone due, tutti e due male.",
		"Ogni lezione nuova disfa un po' la precedente. Per ora il mio modo di combattere è un mucchio di cose imparate a metà che si reggono a vicenda.",
		"A questo punto le lezioni arrivano così in fretta che le vecchie non si sono ancora assestate quando le nuove gli cadono sopra.",
	},
	["cls.warrior.muse.w28.lesson.002"] = {
		"Guardare le reclute ai pali è come sentirmi leggere ad alta voce i vecchi errori. Il gomito che cade. Il passo troppo lungo. La faccia fiera dopo un colpo fortunato.",
		"Le reclute fanno tutte gli stessi tre errori. Lo so perché ci ho messo anni a smettere di farne due.",
	},
	["cls.warrior.muse.w28.lesson.003"] = {
		"Ogni guerriero che incrocio in un cortile d'addestramento è una lezione gratis. Guardo i piedi, rubo quello che funziona e lascio il resto.",
		"Ho imparato più da sconosciuti ai pali d'allenamento di quanto ammetterei mai davanti a un istruttore.",
		"In un cortile a nessuno dispiace essere guardato. Per fortuna, perché io non riesco a smettere.",
	},
	["cls.warrior.muse.w28.lesson.004"] = {
		"Tra un istruttore e l'altro, il mio maestro è l'ultima lotta. La ripercorro in testa, piano, e cerco il momento che ho sprecato.",
		"Senza un istruttore vicino, mi arrangio con la memoria: una lotta riavvolta passo dopo passo, finché salta fuori il punto goffo.",
	},
	["cls.warrior.muse.w28.lesson.005"] = {
		"Un istruttore ti mostra un gesto una volta sola, a piena velocità, poi incrocia le braccia. Il resto della lezione sono io che sbaglio sotto i suoi occhi.",
		"Lo fanno vedere una volta, perfetto, come se niente fosse. Poi passo un'ora a scoprire quanto era.",
		"La dimostrazione dura un attimo. La lezione è tutto quello che viene dopo, mentre loro guardano e parlano poco.",
	},
	["cls.warrior.muse.w28.lesson.006"] = {
		"Gli istruttori parlano per correzioni. «Più basso.» «Più corto.» «No.» Lezioni intere con quelle tre parole.",
		"Tutto il vocabolario di un istruttore: più basso, più corto, sbagliato. Di solito in quest'ordine.",
	},
	["cls.warrior.muse.w28.lesson.007"] = {
		"Ogni lezione nuova costa monete. Ho rinunciato a un letto decente per pagare un istruttore, e alla lotta successiva non me ne sono mai {g:pentito|pentita}.",
		"Ogni grado si paga, con gli istruttori. Brontolo per il prezzo e pago, perché l'alternativa è imparare dal nemico, gratis.",
		"Le monete date a un istruttore sono le uniche che mi tornano indietro a ogni lotta.",
	},
	["cls.warrior.muse.w28.lesson.008"] = {
		"L'istruttore dice che è lo stesso colpo che conosco già, solo con più forza dentro. Mi sembra uno sconosciuto con addosso il mantello di un vecchio amico.",
		"Un grado nuovo di una tecnica vecchia: stessa forma, più peso. Il braccio deve impararla tutta da capo, come se la forma fosse nuova.",
	},
	["cls.warrior.muse.w28.lesson.009"] = {
		"In ogni città gli istruttori insegnano lo stesso fendente, e ognuno giura che il suo è l'originale. Non possono avere tutti ragione. Possono essere tutti utili.",
		"In ogni posto tengono la guardia un dito più alta o più bassa, e ciascuno dice che gli altri sbagliano.",
	},
	["cls.warrior.muse.w28.lesson.010"] = {
		"Un istruttore non mi chiede mai cosa ho combinato. Gli basta uno sguardo a come sto in piedi, e sa già tutto.",
		"Mi leggono i piedi prima della faccia. Qualunque vizio abbia preso ultimamente, la posizione ha già fatto la spia.",
		"A un istruttore potrei mentire sulla mia strada. Le mie ginocchia no.",
	},
	["cls.warrior.muse.w28.lesson.011"] = {
		"A un istruttore bastano due dita per correggere: un tocco sul gomito, una spinta sul fianco. Sento ancora dove sono arrivati quei tocchi.",
		"Un buon istruttore parla poco. Una nocca contro il polso dice più di un discorso, e il polso se lo ricorda.",
		"Certe correzioni non hanno mai avuto bisogno di parole. Una spintarella sulla spalla, e da allora la spalla sta al suo posto.",
	},
	["cls.warrior.muse.w28.lesson.012"] = {
		"La lezione peggiore è quella che comincia con «dimentica quello che facevi». Disimparare costa il doppio: una volta per smettere, una per ricominciare.",
		"Certe lezioni non sono gesti nuovi. Sono vecchie abitudini scardinate, dito per dito.",
	},
	["cls.warrior.muse.w28.lesson.013"] = {
		"Le cattive abitudini sono quelle che una volta hanno funzionato. Nessun istruttore ha pazienza per i «però ha funzionato».",
		"Ho preso una guardia pigra in giro per il mondo perché una volta mi ha salvato. Da allora cerca di farmi ammazzare.",
		"Ogni trucco sciatto che mi porto dietro ha alle spalle una fuga fortunata. La fortuna è una pessima istruttrice.",
	},
	["cls.warrior.muse.w28.lesson.014"] = {
		"Un istruttore ti insegna il gesto. Il momento giusto per usarlo non te lo insegna nessuno. Quello arriva dopo, e arriva caro.",
		"Il cortile ti consegna il come. Il quando lo trovi da te, di solito con un attimo di ritardo.",
	},
	["cls.warrior.muse.w28.lesson.015"] = {
		"Ho pagato quella tecnica, l'ho provata per giorni, e nelle prime tre lotte mi sono {g:dimenticato|dimenticata} che esistesse. Alla quarta è uscita da sola.",
		"Ogni gesto nuovo passa un po' di tempo nascosto. È lì dentro da qualche parte; solo che non risponde quando lo chiami, finché non è pronto.",
	},
	["cls.warrior.muse.w28.lesson.016"] = {
		"C'è un momento in cui il corpo diventa troppo grande per le sue lezioni, come uno stivale che stringe. È allora che so che è ora di cercare un istruttore.",
		"Quando i vecchi gesti cominciano a starmi stretti, vado a cercare un istruttore. Sembra sempre che mi stesse aspettando.",
	},
	["cls.warrior.muse.w28.lesson.017"] = {
		"Certe lezioni un istruttore non le dà in cortile. Ti manda fuori con un compito e ti dice che la posizione avrà senso quando avrai finito.",
		"Non tutte le tecniche si insegnano con un'arma di legno. Alcune l'istruttore te le manda a guadagnare fuori, e te le spiega solo dopo.",
	},
	["cls.warrior.muse.w28.lesson.018"] = {
		"Il colpo largo gli istruttori lo insegnano su due pali messi uno accanto all'altro: colpiscili tutti e due. I primi tentativi, di solito, non ne prendono nessuno.",
		"Un colpo che passa da un nemico a quello accanto si prova su due pali insieme. Dal secondo giorno sono i pali a soffrire.",
		"Due pali, un solo colpo, e un istruttore che non apre bocca finché non risuonano entrambi.",
	},
	["cls.warrior.muse.w28.lesson.019"] = {
		"Uno dei colpi più pesanti vuole che io stia {g:fermo|ferma} per lui, un momento intero, in mezzo a tutto. La lezione riguardava soprattutto i nervi saldi.",
		"C'è un colpo lento e schiacciante che arriva solo se prima smetto di muovermi. Fidarmi di quell'immobilità ha richiesto più tempo che imparare il colpo.",
	},
	["cls.warrior.muse.w28.lesson.020"] = {
		"Più avanti le lezioni si fanno piccole e cattive: un colpo secco con l'impugnatura per spezzare la cantilena di qualcuno. Niente di grandioso, solo utile.",
		"Le lezioni di poi sono brevi. Un colpo col pomo, proprio mentre una voce comincia a salire. Imparato in un'ora, usato ogni settimana.",
	},
	["cls.warrior.muse.w28.lesson.021"] = {
		"Non tutti i gridi che insegnano gli istruttori servono a incitare. Uno è un urlo rivolto all'animo del nemico, per togliere slancio alle sue braccia.",
		"Nell'elenco dell'istruttore c'è un ruggito che a me non fa niente. È per l'altra parte, e le porta via un po' di coraggio.",
	},
	["cls.warrior.muse.w28.lesson.022"] = {
		"Le prime lezioni costano poco e arrivano in fretta. Gli istruttori dicono che poi cambia, e da come sorridono ci credo.",
		"Per ora c'è qualcosa di nuovo da imparare quasi a ogni passo. Mi dicono che poi rallenta. Non ho nessuna fretta che succeda.",
	},
	["cls.warrior.muse.w28.lesson.023"] = {
		"Quasi tutto quello che so l'ho imparato in un cortile. Quasi tutto quello che uso l'ho capito da me, strada facendo, tra un istruttore e l'altro.",
		"L'ossatura la danno gli istruttori. Il resto del mestiere ho dovuto costruirci sopra da me, asse dopo asse.",
	},
	["cls.warrior.muse.w28.lesson.024"] = {
		"Ogni istruttore che incontro dice che quello prima mi ha insegnato male. A questo punto devo sbagliare in modi affascinanti.",
		"Istruttore nuovo, discorso vecchio: chi ti ha insegnato a stare così? Un istruttore, rispondo. Non si stupiscono mai.",
		"Su una cosa sola gli istruttori vanno d'accordo: chi mi ha insegnato prima di loro era un incapace.",
	},
	["cls.warrior.muse.w28.lesson.025"] = {
		"I soldi meglio spesi della mia vita: una lezione su come cadere per bene.",
		"Ho pagato un istruttore perché mi buttasse giù finché non atterravo come si deve. Valeva ogni moneta.",
		"Imparare a cadere mi è costato una borsa e una settimana di lividi. È la cosa più conveniente che possiedo.",
	},
	["cls.warrior.muse.w28.lesson.026"] = {
		"So spiegare ogni parte di una buona guardia. Spiegarla non ha mai fermato un colpo.",
		"Conoscere una lezione e possederla sono cose diverse. Una abita nella testa, l'altra nelle ginocchia.",
		"Una lezione che so ripetere a memoria è mia solo a metà. L'altra metà è ancora là fuori, in attesa di servire.",
	},
	["cls.warrior.muse.w28.lesson.027"] = {
		"Prova a spiegare un gesto a qualcuno e scopri dove non l'hai mai capito davvero. Mi è capitato di inciampare così nelle mie stesse lezioni.",
		"Ogni volta che qualcuno mi chiede come funziona un fendente, a metà spiegazione mi accorgo che lo faccio per pura abitudine.",
	},
	["cls.warrior.muse.w28.lesson.028"] = {
		"Metà di ogni lezione è indicare e grugnire. Funziona in tutte le lingue che conosco.",
		"Insegnano tutti allo stesso modo, gli istruttori di ogni popolo: una parola che non conosco, poi una spinta nel punto giusto. La spinta traduce.",
	},
	["cls.warrior.muse.w28.lesson.029"] = {
		"Gli istruttori dicono: piano finché è giusto, giusto finché è veloce. Ho passato parecchio tempo {g:bloccato|bloccata} nella parte lenta, e gliene sono ancora riconoscente.",
		"La velocità viene per ultima, insistono gli istruttori. Ogni volta che ho provato a farla arrivare prima, si è portata dietro un livido.",
	},
	["cls.warrior.muse.w28.lesson.030"] = {
		"ripassa nell'aria un movimento appena imparato, una volta, due, poi si ferma con l'aria un po' offesa di chi non trova collaborazione nel proprio corpo.",
		"prova la tecnica più recente a metà forza, si ferma e ricomincia dai piedi.",
		"tenta qualcosa di chiaramente fresco di lezione, lo azzecca a metà e ripete la metà riuscita come per corrompere il resto.",
	},
	["cls.warrior.muse.w28.lesson.031"] = {
		"si mette in una guardia così perfetta da manuale che sembra presa in prestito, poi la scioglie in qualcosa di più comodo e più suo.",
		"assume la guardia esattamente come la mostrano gli istruttori, la tiene per un momento, poi la lascia assestarsi in una forma propria.",
	},
	["cls.warrior.muse.w28.lesson.032"] = {
		"conta qualcosa sulle dita muovendo appena le labbra, come per elencare ogni tecnica imparata finora e controllare che non ne manchi nessuna.",
		"ripassa in ordine un elenco di colpi, un piccolo gesto della mano per ciascuno, come un mercante che controlla la merce.",
	},
	["cls.warrior.muse.w28.lesson.033"] = {
		"accenna una piroetta vistosa con l'arma, la riprende male e torna alla guardia semplice con un grugnito d'assenso.",
		"comincia un gesto d'effetto, ci ripensa a metà e lo conclude con il movimento semplice e squadrato che insegnano gli istruttori.",
		"fa roteare l'arma una volta, per poco non la lascia cadere e si sistema in una guardia noiosa e assennata, come se niente fosse.",
	},
	["cls.warrior.muse.w28.lesson.034"] = {
		"Certi istruttori spiegano. Altri ti mettono a terra e aspettano di vedere se ci arrivi da {g:solo|sola}. Ho imparato più in fretta dai secondi, e li ho amati di meno.",
		"Le lezioni che mi hanno {g:lasciato|lasciata} a terra a pancia all'aria sono quelle che non mi sono mai servite due volte.",
	},
	["cls.warrior.muse.w28.lesson.035"] = {
		"Agli istruttori piace parlare mentre tieni la guardia. La lezione non sta in quello che dicono.",
		"Le lezioni più lunghe erano quelle in cui io tenevo la posizione e l'istruttore continuava a parlare. Non ho sentito una parola. Lo scopo era quello.",
		"Tienila, dice l'istruttore, e attacca a raccontare. Il racconto non è mai la lezione; la lezione è tenere.",
	},
	["cls.warrior.muse.w28.lesson.036"] = {
		"Il mio piede arretrato non lo vedo. Gli istruttori servono a questo: un secondo paio d'occhi senza nessun motivo per essere gentile.",
		"Da {g:solo|sola} ripeto i miei errori con la stessa cura dei miei punti di forza. Solo l'occhio di un istruttore li distingue.",
	},
	["cls.warrior.muse.w28.lesson.037"] = {
		"Gesto nuovo, piedi vecchi. Verrà.",
		"Imparato. Adesso devo solo smettere di fare quella faccia mentre lo eseguo.",
		"Pagato, provato, quasi mio. Quasi.",
	},
	["cls.warrior.muse.w28.lesson.038"] = {
		"C'è una tecnica che ho pagato, provato e riprovato, e che ancora non mi viene pulita. Me la tengo lo stesso, come un sassolino nello stivale a cui mi sono {g:affezionato|affezionata}.",
		"Ogni guerriero ha una lezione che non ha mai attecchito del tutto. La mia sta in fondo al mestiere e aspetta che io ci riprovi.",
	},
	["cls.warrior.muse.w28.lesson.039"] = {
		"Per quanta strada abbia fatto, in un cortile d'addestramento entro ancora e mi metto lì come un allievo. L'abitudine non costa niente e mi tiene {g:onesto|onesta}.",
		"Ormai faccio paura a quasi tutti, eppure a un istruttore basta alzare un sopracciglio per farmi sentire una recluta.",
	},
	["cls.warrior.muse.w28.lesson.040"] = {
		"Metà delle lezioni riguarda il non fare: non inseguire, non allungarsi troppo, non guardare la ferita. L'altra metà riguarda il colpire.",
		"Su cosa lasciare fuori, gli istruttori spendono più parole che su cosa metterci dentro.",
		"Quasi tutto quello che mi hanno insegnato è un elenco di rifiuti. Non affondare. Non inseguire. Non stare a guardare il colpo.",
	},
	["cls.warrior.muse.w28.lesson.041"] = {
		"Certi consigli del cortile per mesi non avevano senso. Poi, a metà di un fendente, è scattato qualcosa, e avrei voluto andare a chiedere scusa.",
		"Ho annuito a un sacco di lezioni che non capivo. Mi hanno {g:aspettato|aspettata}, pazienti, e si sono fatte vive proprio quando servivano.",
	},
	["cls.warrior.muse.w28.lesson.042"] = {
		"si ferma a metà passo e si acciglia guardando i propri piedi, come se avessero detto qualcosa di villano, poi ricomincia la sequenza da capo.",
		"interrompe un esercizio, studia la posizione di uno stivale, lo sposta di un pollice e approva il risultato con un cenno.",
	},
	["cls.warrior.muse.w28.lesson.043"] = {
		"Ogni grado aggiunge un attrezzo alla cintura. La lezione difficile, adesso, non è come usarli. È quale, e in fretta.",
		"Più gli istruttori mi danno, più cose devo scegliere in un solo istante. Nessuno insegna a scegliere.",
	},
	["cls.warrior.muse.w28.lesson.044"] = {
		"Io e te lo proviamo finché non viene giusto. Io scommetto su di te.",
		"Dall'inizio, io e te. Tu vai benissimo; sono i miei piedi.",
	},
	["cls.warrior.muse.w28.mend.001"] = {
		"Fasciare è un mestiere come un altro. Stoffa larga un palmo, un giro e un incrocio, ben stretta ma mai al punto da addormentare le dita.",
		"Una buona benda si avvolge a otto, aderente sulla ferita e morbida ai bordi. Gli istruttori di primo soccorso la insegnano come un nodo.",
		"Si fascia dall'estremità verso il corpo, ogni giro copre metà del precedente, e il capo si infila dove non può impigliarsi. Regole noiose, ma funzionano.",
	},
	["cls.warrior.muse.w28.mend.002"] = {
		"Tra una benda e l'altra il corpo pretende un minuto buono. Non accetta discussioni, e credimi, ci ho provato.",
		"Due bende troppo ravvicinate e la seconda non serve a niente. Come se la carne avesse una regola: una, e poi si aspetta.",
	},
	["cls.warrior.muse.w28.mend.003"] = {
		"Lino, lana, un po' di seta quando va bene: metà delle mie bende erano la camicia di qualcuno, prima che mi attaccasse briga.",
		"Fascio le mie ferite con la stoffa che indossavano i miei nemici. C'è una certa giustizia, se non molta pulizia.",
		"Ogni benda che porto era addosso a qualcuno che ha cercato di fermarmi. Non si butta niente.",
	},
	["cls.warrior.muse.w28.mend.004"] = {
		"Una benda funziona solo nella calma. Basta un colpo e la stoffa si allenta, e devo ricominciare a fasciare da capo.",
		"Per curarsi serve immobilità. Appena qualcosa mi viene addosso, la benda torna a essere uno straccio.",
	},
	["cls.warrior.muse.w28.mend.005"] = {
		"Le pozioni curative sanno di moneta di rame lasciata nell'aceto. Le mando giù come incasso un colpo: in fretta, e senza guardare.",
		"Quelle rosse agiscono in fretta e sanno di ruggine e di rimpianto. Nessuno le beve per piacere, e gli alchimisti lo sanno bene.",
		"Ogni pozione che ho bevuto sembrava offesa di essere bevuta. Ricambio l'offesa e la butto giù lo stesso.",
	},
	["cls.warrior.muse.w28.mend.006"] = {
		"Una pozione fa effetto una volta, poi il corpo non ne accetta un'altra per un bel po'. Perciò quella che bevo dev'essere quella giusta.",
		"Tra una pozione e l'altra c'è una lunga attesa, e non c'è modo di accorciarla. Ho imparato a bere tardi piuttosto che presto.",
	},
	["cls.warrior.muse.w28.mend.007"] = {
		"toglie il tappo a una fialetta coi denti, fa una smorfia prima di bere e un'altra subito dopo.",
		"guarda una fiala con aperta diffidenza, la vuota in un sorso solo e rabbrividisce dalle spalle in giù.",
	},
	["cls.warrior.muse.w28.mend.008"] = {
		"si siede pesantemente, scarta qualcosa da mangiare e lascia che i dolori si calmino un poco a ogni boccone.",
		"si accomoda dove capita con un tozzo di pane e mastica piano, mentre la rigidità si scioglie man mano che il cibo va giù.",
	},
	["cls.warrior.muse.w28.mend.009"] = {
		"Cibo e una lunga sosta: la medicina più lenta che ci sia, e quella di cui mi fido di più.",
		"Le pozioni sono rapide e care. Pane e riposo sono lenti ed economici, e non mi hanno mai tradito.",
		"Niente rimette in sesto come sedersi con qualcosa da mangiare e nessun posto dove andare.",
	},
	["cls.warrior.muse.w28.mend.010"] = {
		"Il taglio lo sistemano le pozioni. Solo il riposo arriva alla stanchezza più profonda, quella che vive nelle giunture e non si lascia comprare.",
		"Certi dolori non rispondono a niente che stia in una boccetta. Aspettano un lungo riposo, e niente di meno.",
	},
	["cls.warrior.muse.w28.mend.011"] = {
		"Non muoverti, mi dicono. Tutto il mio addestramento serviva a fare il contrario.",
		"Stare immobile è l'unica cosa che nessun istruttore mi ha mai insegnato. E fasciarsi non chiede altro.",
	},
	["cls.warrior.muse.w28.mend.012"] = {
		"tiene tra i denti un capo di una striscia di lino e con l'altra mano si avvolge il resto intorno all'avambraccio.",
		"chiude una fasciatura con i denti e una mano sola, poi dà uno strattone al nodo per vedere se tiene.",
	},
	["cls.warrior.muse.w28.mend.013"] = {
		"Il primo soccorso è la cosa più utile che abbia mai imparato, e non ha niente a che vedere col menare colpi.",
		"Di tutto quello che ho imparato strada facendo, forse sono le bende ad aver fatto di più per me. E senza un solo colpo di mezzo.",
	},
	["cls.warrior.muse.w28.mend.014"] = {
		"Gli istruttori di primo soccorso parlano delle bende come i fabbri dei ribattini. Stessa cura, stesso disprezzo per il lavoro fatto male.",
		"Chi insegna il primo soccorso ha la pazienza di un fabbro e il carattere di un sergente istruttore. Li rispetto entrambi.",
	},
	["cls.warrior.muse.w28.mend.015"] = {
		"Una pozione costa monete, una benda costa stoffa, il riposo costa tempo. Mi manca sempre esattamente una delle tre cose.",
		"Curarsi ha tre prezzi: monete per la fiala, stoffa per la fascia, ore per il riposo. Scegli quello che quel giorno puoi permetterti.",
	},
	["cls.warrior.muse.w28.mend.016"] = {
		"Una benda si lega con convinzione. Se è lenta, è solo una sciarpa per la ferita.",
		"Stringila. Di più. Una benda allentata si limita a decorare il problema.",
		"Aderente, non soffocante. Se le dita si addormentano, rifalla da capo.",
	},
	["cls.warrior.muse.w28.mend.017"] = {
		"Il nodo che faccio in fretta su una ferita è sempre la cosa più difficile da sciogliere dopo. Certi giorni, più della ferita stessa.",
		"Nodi da campo: facili da fare, una tortura da disfare dopo, con le dita rigide.",
	},
	["cls.warrior.muse.w28.mend.018"] = {
		"avvolge una striscia di stoffa pulita intorno all'avambraccio, ne infila il capo sotto e la prova chiudendo il pugno.",
		"rifà una vecchia fasciatura un po' più stretta, spianando ogni giro col palmo della mano.",
	},
	["cls.warrior.muse.w28.mend.019"] = {
		"solleva un angolo di una vecchia benda, studia quello che c'è sotto e la ripreme giù per un altro giorno.",
		"alza il bordo di una medicazione, guarda, fa una smorfia leggera e decide che può restare com'è.",
	},
	["cls.warrior.muse.w28.mend.020"] = {
		"Il prurito di una ferita che si chiude è la sensazione fastidiosa più bella che ci sia. Vuol dire che il corpo fa la sua parte.",
		"Quando un taglio comincia a prudere, lo lascio stare e sorrido. Il prurito è la carne che si rimbocca le maniche.",
	},
	["cls.warrior.muse.w28.mend.021"] = {
		"Una costola incrinata ti insegna a girare tutto il corpo invece di torcerti. Ti insegna anche che ridere è un lusso.",
		"Le costole guariscono piano e le risate le rimettono indietro. Fino a nuovo ordine, evito tutto ciò che fa ridere.",
	},
	["cls.warrior.muse.w28.mend.022"] = {
		"Sto benissimo. Tutte queste bende sono solo decorative.",
		"Non badare alle fasciature. Sto provando uno stile nuovo.",
		"Tutto questo lino? Moda. Quest'anno va fortissimo.",
	},
	["cls.warrior.muse.w28.mend.023"] = {
		"Passami l'unguento. No, l'altro. Quello che brucia è quello che funziona.",
		"Non quel vasetto, quello verde. Se non brucia, non sta facendo niente.",
	},
	["cls.warrior.muse.w28.mend.024"] = {
		"La medicina migliore è non farsi colpire. La seconda è una benda. L'orgoglio arriva terzo, molto staccato, e funziona meno di tutte.",
		"Schivare il colpo vale più di qualunque cura. Poi viene il lino. Stringere i denti e fingere è l'ultima, anche se è la prima che mi viene in mente.",
	},
	["cls.warrior.muse.w28.mend.025"] = {
		"Ormai potrei fasciarmi un avambraccio a occhi chiusi. Certi giorni ci vado vicino.",
		"Le mani conoscono i giri di una fasciatura così bene che partono prima che io lo decida.",
	},
	["cls.warrior.muse.w28.mend.026"] = {
		"Una pozione bevuta in piena forma è come versare monete nella polvere. Aspetto che possa davvero comprare qualcosa.",
		"Mai bere una pozione per nervosismo. Si beve quando il prossimo colpo sarebbe quello decisivo.",
	},
	["cls.warrior.muse.w28.mend.027"] = {
		"Rialzarsi dopo una sosta è la parte peggiore. Durante la pausa si è irrigidito tutto, come colla lasciata ad asciugare.",
		"Basta stare un po' a sedere e il corpo si blocca in quella forma. I primi passi dopo sono una discussione con ogni giuntura.",
	},
	["cls.warrior.muse.w28.mend.028"] = {
		"Una ferita che ignoro torna a farsi sentire più forte. Una ferita che curo tace. Continuo a dimenticare quale delle due dà meno fastidio.",
		"Trascura un taglio e ti tiene il muso per una settimana. Puliscilo e fascialo e si scorda di te. La scelta dovrebbe essere facile.",
		"Curala adesso o curala più tardi, quando griderà. La ferita il suo momento se lo prende comunque.",
	},
	["cls.warrior.muse.w28.mend.029"] = {
		"Se qualcuno chiede, ho sbattuto contro qualcosa. Più volte. Con grande forza.",
		"Se lo chiedono: una caduta. Ripetuta. Sopra l'ascia di qualcuno.",
	},
	["cls.warrior.muse.w28.mend.030"] = {
		"Il corpo si ripara secondo un ordine tutto suo. La cosa più profonda guarisce per ultima, anche se è stata la prima a fare male.",
		"Prima si chiude la pelle, poi il muscolo sotto, e il dolore sul fondo se ne va per ultimo. Inutile chiedergli di sbrigarsi.",
	},
	["cls.warrior.muse.w28.mend.031"] = {
		"Nel curarsi non c'è gloria, ed è per questo che mi piace. Nessuno resta a guardare chi si cambia una benda.",
		"Nessuno canta l'ora dopo: lo straccio, il catino, il nodo fatto piano. È la parte del mestiere che preferisco, e la più silenziosa.",
	},
	["cls.warrior.muse.w28.mend.032"] = {
		"Le ferite su di me si chiudono più in fretta che sulla maggior parte della gente. Gli altri fissano un taglio già mezzo sparito mentre ancora cercano una benda.",
		"La carne dei troll guarisce svelta: è una delle poche cose che gli altri ci invidiano. Cerco di non fare l'aria compiaciuta, e quasi sempre fallisco.",
	},
	["cls.warrior.muse.w28.mend.033"] = {
		"Non so chiudere una ferita con una parola. La chiudo con il lino e la pazienza, e resta chiusa lo stesso.",
		"C'è chi si cura con un mormorio e un bagliore. Io mi rimetto in sesto con la stoffa, un coltello affilato per i capi e una lunga sosta.",
	},
	["cls.warrior.muse.w28.mend.034"] = {
		"Più o meno una volta al giorno invidio chi guarisce con una parola. Di solito mentre armeggio con un nodo usando una mano sola.",
		"Gli incantatori chiudono i loro tagli con un gesto. Io chiudo i miei con le dita e una striscia di lana, brontolando tutto il tempo.",
	},
	["cls.warrior.muse.w28.mend.035"] = {
		"solleva una fiala vuota all'altezza degli occhi, considera l'ultima goccia rossa sul fondo e mette comunque il vetro in tasca.",
		"scuote vicino all'orecchio una boccetta vuota, come se dentro potesse nascondersene dell'altra.",
	},
	["cls.warrior.muse.w28.mend.036"] = {
		"Una zoppia nascosta con cura resta una zoppia. Alla gamba non importa chi guarda, così ho smesso di recitare per chiunque.",
		"Un tempo camminavo su una gamba ferita come se niente fosse. Ora la lascio zoppicare. Fingere costa più della ferita.",
	},
	["cls.warrior.muse.w28.mend.037"] = {
		"Mentre mi ricucio un braccio scopro di avere opinioni molto precise sul filo.",
		"Niente mi fa rispettare un sarto come ricucirmi la pelle da me. Punti piccoli. Regolari. Un'imprecazione tra l'uno e l'altro.",
	},
	["cls.warrior.muse.w28.mend.038"] = {
		"Una caviglia storta si fascia sopra lo stivale, non sotto. Se lo togli, magari non riesci più a infilarlo.",
		"Se ti storci una caviglia per strada, lo stivale non si tocca. Avvolgi la stoffa sopra il cuoio e cammina. Slaccialo, e non lo rimetti più.",
	},
	["cls.warrior.muse.w28.mend.039"] = {
		"Passamela. La bottiglia, non il boccale. È per il taglio, e no, non la divido con nessuno.",
		"Quella roba forte? Versane un goccio qui. Brucia più della ferita e funziona meglio di qualunque speranza.",
	},
	["cls.warrior.muse.w28.mend.040"] = {
		"Il corpo ha imparato a lavorare attorno ai vecchi danni, come un albero che cresce intorno a un chiodo. Non dritto, ma solido.",
		"Ogni cosa guarita male in me è finita dentro il mio modo di muovermi. Un estraneo lo chiamerebbe stile.",
	},
	["cls.warrior.muse.w28.mend.041"] = {
		"Una brutta ferita ti lascia la paura delle cose sbagliate. Non del filo che l'ha aperta: dei tre giorni di cure che seguono.",
		"Dopo un taglio profondo non temo il taglio. Temo la settimana lenta, a risparmiare un fianco e a cambiare la medicazione ogni giorno.",
	},
	["cls.warrior.muse.w28.mend.042"] = {
		"Riposare è un'abilità, e non è il mio forte. Dopo dieci minuti sto già controllando cinghie che non ne hanno bisogno.",
		"Mi siedo per rimettermi in sesto e dopo pochi istanti le mani cercano già qualcosa da aggiustare. Il riposo va allenato come una guardia.",
		"Il riposo è una lotta che continuo a perdere. Mi siedo, mi fascio, e mi rialzo prima di aver finito.",
	},
	["cls.warrior.muse.w28.mend.043"] = {
		"si cala nel primo posto dove sedersi, giuntura dopo giuntura, come chi ripiega una mappa indurita.",
		"si siede con gran cura, come chi posa una cassa piena di qualcosa che potrebbe rompersi.",
	},
	["cls.warrior.muse.w28.mend.044"] = {
		"Fasciarsi da soli un taglio sulla schiena è il lavoro più umiliante di questo mestiere. Certe ferite sembrano messe apposta da chi sapeva che nessuno mi avrebbe aiutato.",
		"Tra le scapole c'è un punto che nessun braccio raggiunge. I nemici lo trovano sempre; le mie mani mai.",
	},
	["cls.warrior.muse.w28.mend.045"] = {
		"Rimettersi in cammino a metà della guarigione è il modo in cui una ferita piccola diventa lunga. Aspetto che il dolore smetta di discutere, poi riparto.",
		"La pazienza dopo una lotta fa parte della lotta. Se riparti troppo presto, la prossima comincia con te già un passo indietro.",
	},
	["cls.warrior.muse.w28.mend.046"] = {
		"Dammi un momento. Non è niente di grave, sto solo facendo la cosa sensata.",
		"Un minuto. Sedersi non vuol dire arrendersi: è il modo di rialzarsi come si deve dopo.",
	},
	["cls.warrior.muse.w28.mend.047"] = {
		"controlla una per una le bende, ne stringe una, ne rifà un'altra e lascia stare la terza con aria guardinga.",
		"conta le medicazioni su braccia e gambe con piccoli cenni del capo, come un furiere che fa l'inventario delle casse.",
	},
	["cls.warrior.muse.w28.mend.048"] = {
		"Il mio corpo guarisce a pane e testardaggine. Della seconda ho scorte abbondanti.",
		"Metà della guarigione è mangiare. L'altra metà è rifiutarsi di farne un dramma.",
	},
	["cls.warrior.muse.w28.mend.049"] = {
		"Questo corpo non si rimargina più da solo. Curarlo vuol dire filo, una mano ferma e uno speziale che non batte ciglio.",
		"I vivi aspettano che una ferita si chiuda. Io le porto un ago. Entrambi la chiamiamo guarigione, ma solo uno dei due inganna qualcuno.",
	},
	["cls.warrior.muse.w28.mend.050"] = {
		"dà un colpetto a una borsa per assicurarsi che le bende ci siano ancora, poi un altro, tanto per scrupolo.",
		"fruga nello zaino, conta le bende rimaste e aggrotta la fronte davanti al totale.",
	},
	["cls.warrior.muse.w28.mend.051"] = {
		"Le ore tranquille se ne vanno a tagliare stoffa in strisce e ad arrotolarle strette. Lavoro noioso. Mi ha salvato più spesso di qualunque guardia.",
		"Arrotolare bende è il dovere di cui nessuno parla. Taglia, piega, arrotola, impila. Un mucchietto contro una brutta giornata.",
	},
	["cls.warrior.muse.w28.mend.052"] = {
		"Un taglio che continua a sanguinare vuole prima pressione, poi stoffa, e sopra entrambe una testa calma.",
		"Prima premi, poi fascia, e non farti mai prendere dal panico. Con un taglio che sanguina conta più l'ordine della stoffa.",
	},
	["cls.warrior.muse.w28.mend.053"] = {
		"Guarire è lento, ma va sempre in una sola direzione. Non posso dire lo stesso di nient'altro in questo mestiere.",
		"Le lotte vanno avanti e indietro. La guarigione va solo avanti, un poco ogni ora, se la lascio fare.",
	},
	["cls.warrior.muse.w28.mend.054"] = {
		"Benda, pane e una lunga sosta. Il guaritore più economico che conosca, e non mi fa mai la predica.",
		"Nessun guaritore in giro? Pazienza. Il lino e il pane non fanno ramanzine.",
	},
	["cls.warrior.muse.w28.orc.001"] = {
		"I campi di internamento hanno tolto la voglia di combattere a un popolo intero. Ogni volta che sollevo l'arma, me ne riprendo un pezzetto.",
		"Dietro le mura dei campi, gli orchi avevano dimenticato come si sta dritti. Io l'ho imparato, e non ho intenzione di disimpararlo.",
		"C'erano orchi rimasti seduti nei campi finché il fuoco non si era spento dentro di loro. Porto l'arma anche per loro.",
	},
	["cls.warrior.muse.w28.orc.002"] = {
		"La furia che sento in battaglia è mia. Grom Hellscream l'ha pagata con la vita, quando ha spezzato la presa del demone sul nostro sangue.",
		"Prima che Grom morisse, la collera degli orchi apparteneva a un demone. Ora risponde soltanto a me, e cerco di esserne {g:degno|degna}.",
		"L'ultimo scontro di Grom ha ricomprato l'ira di ogni orco vivente. Io la mia la spendo con attenzione: è costata cara.",
	},
	["cls.warrior.muse.w28.orc.003"] = {
		"Lok'tar ogar. Vittoria o morte. Aiuta dirlo, prima di decidere quale delle due.",
		"Vittoria o morte, Lok'tar ogar. Parole vecchie che in bocca calzano ancora come fatte su misura.",
	},
	["cls.warrior.muse.w28.orc.004"] = {
		"sta come stanno i grunt di guardia: piedi piantati, peso ben diviso, come se quel pezzo di terra {g:gli|le} fosse stato affidato.",
		"assume la posizione che si insegna per prima a ogni grunt, squadrata e pesante, e la mantiene per pura abitudine.",
	},
	["cls.warrior.muse.w28.orc.005"] = {
		"L'onore di un grunt è una cosa semplice: stare dove ti hanno detto, fare quello che hai promesso, e non far vergognare il tuo Capoguerra.",
		"Thrall chiede poco a un grunt, dicono. Restare saldi, colpire giusto, risparmiare chi non vuole combattere. Questo posso portarlo.",
		"L'onore degli orchi non fa rumore. È esserci, tenere, e non raccontare bugie su com'è andata.",
	},
	["cls.warrior.muse.w28.orc.006"] = {
		"Dicono che il Capoguerra abbia imparato a combattere nell'arena di un umano, per i soldi degli altri. Ogni orco che ora impugna un'arma da libero deve qualcosa a quell'arena.",
		"Thrall imparò a combattere da schiavo, davanti a una folla. Quello che ne ha fatto è il motivo per cui io non combatto per nessuna folla.",
		"Il più grande guerriero orco della sua epoca è stato addestrato dai suoi carcerieri. Ha preso le loro lezioni e le ha rivolte contro le loro stesse mura.",
	},
	["cls.warrior.muse.w28.orc.007"] = {
		"batte il tallone due volte, si ferma, poi altre due: l'attacco di un vecchio richiamo di tamburo dei clan, che vive nei piedi più che nelle mani.",
		"annuisce seguendo un tamburo che nessun altro sente, quello lento con cui i clan uscivano in marcia.",
	},
	["cls.warrior.muse.w28.orc.008"] = {
		"Durotar porta il nome di un capo morto per suo figlio. Una terra dura, con una ragione tenera dietro al nome. Gli orchi si battono bene per entrambe.",
		"Terra rossa, poca acqua, un nome che ricorda Durotan. C'è chi dice che il Capoguerra l'abbia scelta apposta: lì niente lascia che un combattente si rammollisca.",
	},
	["cls.warrior.muse.w28.orc.009"] = {
		"Gli umani si aspettano ancora che un orco arrivi di corsa urlando. Io preferisco avvicinarmi piano e guardarli cambiare idea.",
		"Si aspettano un ululato e una corsa a perdifiato. Io do loro un passo lento e uno sguardo fermo. Li spaventa di più.",
		"Gli hanno insegnato a temere un orco che urla. Con uno silenzioso non sanno cosa fare.",
	},
	["cls.warrior.muse.w28.orc.010"] = {
		"Gli sciamani parlano di nuovo con gli elementi. Io parlo con l'acciaio. Per rimettersi in piedi, i clan avevano bisogno di entrambi.",
		"Quando i clan sono tornati liberi, certi orchi hanno ritrovato la strada degli spiriti. Io quella del campo d'addestramento. All'Orda servivano tutte e due.",
	},
	["cls.warrior.muse.w28.orc.011"] = {
		"si passa il pollice lungo una zanna, piano, come chi saggia il filo di un attrezzo.",
		"si guarda le mani verdi e nodose come attrezzi presi in prestito da qualcuno di più robusto.",
	},
	["cls.warrior.muse.w28.orc.012"] = {
		"A volte la furia sale troppo in fretta, e mi chiedo se fosse così quando avevamo il sangue del demone nelle vene. Poi abbasso l'arma, perché posso.",
		"La prova di un orco libero: la rabbia fino agli occhi, e la mano che obbedisce ancora. La esercito più di qualunque colpo.",
	},
	["cls.warrior.muse.w28.orc.013"] = {
		"Orchi e asce. Lo danno tutti per scontato. Lascio che lo pensino, e porto quello che serve al lavoro che ho davanti.",
		"Tutti si aspettano che un orco porti un'ascia. Io porto quello che fa il lavoro, e lascio che si stupiscano.",
		"Da me ci si aspetta un'ascia. Le aspettative sono un pessimo motivo per portarsi dietro qualcosa.",
	},
	["cls.warrior.muse.w28.orc.014"] = {
		"Non tutti gli orchi sono liberi. Nel Blackrock Mountain c'è chi serve ancora la vecchia crudeltà. Preferirei combattere chiunque altro, e combatterei loro per primi.",
		"C'è chi non ha mai lasciato la vecchia Orda. Tengono il Blackrock Mountain sotto lo stendardo di un Blackhand. Affrontarli sarà il lavoro più duro che farò.",
		"Ci sono orchi che servono ancora la vecchia oscurità, nel profondo del Blackrock Mountain. Se mai li affronterò, avrò davanti l'orco che mi rifiuto di essere.",
	},
	["cls.warrior.muse.w28.orc.015"] = {
		"borbotta qualcosa in orchesco all'arma, a bassa voce, come si farebbe con una cavalcatura che ha portato a lungo.",
		"pronuncia sottovoce una sola parola ruvida in orchesco, e posa l'arma accanto a sé come un compagno.",
	},
	["cls.warrior.muse.w28.orc.016"] = {
		"Troll e tauren hanno creduto alla nostra parola quando nessun altro l'avrebbe fatto. Alzare l'arma accanto a loro è il modo più semplice che conosco per mantenerla.",
		"Cairne ha dato al Capoguerra la sua amicizia, i Darkspear le loro lance. Un orco che combatte lo ripaga ogni volta che alza l'arma.",
		"Orco, troll, tauren, fianco a fianco. Nessuno pensava che potesse funzionare, e funziona. Vorrei che continuasse così.",
	},
	["cls.warrior.muse.w28.orc.017"] = {
		"Peone o grunt, alla fine il lavoro è lo stesso: portare la cosa pesante, metterla dove serve, e non brontolare dove il capo può sentire.",
		"Un grunt è un peone a cui hanno messo in mano qualcosa di affilato. Lo dico con rispetto per tutti e due.",
	},
	["cls.warrior.muse.w28.orc.018"] = {
		"Un orco che muore combattendo viene ricordato nei canti. Uno che muore in un campo viene solo contato. So bene quale vorrei essere.",
		"I clan non hanno mai temuto la morte con un'arma in pugno. Sono le morti lente, dietro le mura, di cui ancora non parlano.",
	},
	["cls.warrior.muse.w28.orc.019"] = {
		"Gli umani ricordano ancora la vecchia Orda che bruciava le loro case. Non posso discutere con quel ricordo. Posso solo fare in modo che non mi vedano mai fare lo stesso.",
		"La vecchia Orda si è guadagnata fino all'ultima goccia la paura negli occhi degli umani. Quella nuova deve guadagnarsi qualcos'altro, e si comincia da come uso quest'arma.",
	},
	["cls.warrior.muse.w28.orc.020"] = {
		"La nostra pelle porta ancora il verde della vecchia corruzione. La maledizione se n'è andata; il colore è rimasto, come una cicatrice che un popolo intero si porta addosso.",
		"Il marchio del demone è sparito dal sangue ma non dalla pelle. Ho deciso di portare questo verde come un promemoria, non come una vergogna.",
	},
	["cls.warrior.muse.w28.orc.021"] = {
		"Ora i giovani orchi crescono senza altro padrone che la loro volontà. Quando combatto, mi piace pensare di aiutare a lasciare le cose così.",
		"Da qualche parte un giovane orco impara a tenere un'arma senza la catena di nessuno al polso. Ogni livido che raccolgo è una moneta per questo.",
	},
	["cls.warrior.muse.w28.orc.022"] = {
		"si stringe un polso con l'altra mano e lo torce piano, finché i tendini spessi non risaltano sotto la pelle verde.",
		"volta la testa verso un suono lontano e resta immobile, una zanna appena scoperta, poi riabbassa il labbro quando non succede niente.",
	},
	["cls.warrior.muse.w28.road.001"] = {
		"Conto le monete come altri contano le pecore: prima il conto delle riparazioni, poi quel che avanza, poi di nuovo il conto, caso mai fosse cresciuto.",
		"Tutte le borse che ho avuto avevano lo stesso buco, e il buco aveva la forma di un fabbro.",
		"Le monete entrano a manciate e se ne vanno ammaccatura dopo ammaccatura.",
	},
	["cls.warrior.muse.w28.road.002"] = {
		"si versa qualche moneta nel palmo, guarda le ammaccature dell'armatura e rimette lentamente le monete dov'erano.",
		"soppesa la borsa in una mano e un bracciale malconcio nell'altra, come se potessero mettersi d'accordo fra loro.",
		"fa tintinnare la borsa una volta, ascolta quanto poco ha da dire e la rimette via senza commenti.",
	},
	["cls.warrior.muse.w28.road.003"] = {
		"Le riparazioni hanno un ordine preciso: prima ciò che tiene attaccata la testa, poi ciò che fa funzionare le braccia e, se avanza qualcosa, la vanità.",
		"L'elmo prima degli stivali, gli stivali prima delle rifiniture. Nessuno ha mai perso uno scontro per una fibbia poco lucida.",
		"Quando la borsa piange, le rifiniture aspettano. Le parti che fermano un colpo, mai.",
	},
	["cls.warrior.muse.w28.road.004"] = {
		"Prendere un colpo è gratis. È togliere l'ammaccatura che ti spenna.",
		"Lo scontro non costa niente. È la riparazione, dopo, che ti mangia una settimana di cene.",
		"La cosa più economica di questo mestiere è il pericolo. Tutto il resto si paga.",
	},
	["cls.warrior.muse.w28.road.005"] = {
		"Ormai controllo ogni fibbia senza guardare. Le dita scorrono lungo le cinghie come su un elenco imparato a memoria.",
		"Spalla, gomito, polso, cintura, ginocchio, caviglia. Le mani fanno il giro da sole, mentre la testa pensa ad altro.",
	},
	["cls.warrior.muse.w28.road.006"] = {
		"passa il pollice su ogni ribattino di un guanto d'arme, si ferma su uno che si è allentato e lo preme con aria torva.",
		"rigira uno stivale per studiarne la suola, tasta un punto consumato e fa una smorfia che sa di spesa.",
		"solleva un pezzo dell'equipaggiamento dopo l'altro, lo scuote appena e ascolta se qualcosa tintinna dove non dovrebbe.",
	},
	["cls.warrior.muse.w28.road.007"] = {
		"Il cibo è solo un altro pezzo dell'equipaggiamento. Lo prepari, lo porti, e se lo dimentichi lo paghi nel momento peggiore.",
		"Non mangio per piacere. Mangio come un fabbro nutre la forgia: con costanza, e più di quanto sembri ragionevole.",
		"Pane, formaggio, quel che c'è nella sacca. Ho smesso di chiedermi cos'è e ho cominciato a chiedermi quanto ce n'è.",
	},
	["cls.warrior.muse.w28.road.008"] = {
		"mangia in piedi, senza fretta, senza mai allontanare troppo la mano dall'arma.",
		"strappa un pezzo di pane, lo mastica con grande serietà e tiene un occhio puntato su niente in particolare.",
		"finisce l'ultima crosta, si scuote le briciole dall'armatura e fruga nella sacca, caso mai ce ne fosse comparsa dell'altra.",
	},
	["cls.warrior.muse.w28.road.009"] = {
		"Si mangia quando c'è da mangiare, si riposa quando c'è silenzio. Chi combatte e aspetta la tavola apparecchiata mangia molto di rado.",
		"Mai rinunciare a un pasto. Il prossimo potrebbe stare a tre scontri di distanza.",
		"Un pasto saltato è un debito, e il corpo lo riscuote sempre nel bel mezzo di qualcosa d'importante.",
	},
	["cls.warrior.muse.w28.road.010"] = {
		"Dormo come un cane da guardia: un orecchio dritto, e il resto che fa solo finta.",
		"C'è una parte di me che non si sdraia mai del tutto. Resta seduta sulla soglia del sonno, e ascolta.",
		"Uno scricchiolio, un passo strascicato, un silenzio che cambia, e la mano è già sull'impugnatura prima che io sappia perché.",
	},
	["cls.warrior.muse.w28.road.011"] = {
		"si mette a riposare con l'arma a portata di mano, poi la avvicina ancora di un palmo.",
		"si stende con gli stivali ancora allacciati, come chi ha imparato che a rimetterli ci vuole troppo.",
		"si riposa appoggiandosi su un gomito invece di sdraiarsi, come fa chi si aspetta di doversi rialzare in fretta.",
	},
	["cls.warrior.muse.w28.road.012"] = {
		"Gran parte di questo mestiere è attesa, e nessuno ti addestra a quella. Non esiste un fantoccio per imparare a stare lì ad aspettare.",
		"Anche l'attesa è un esercizio. Postura comoda, mani morbide, e la mente che non se ne va in giro senza il corpo.",
		"L'attesa mi logora più di qualunque scontro. Almeno uno scontro ti dice quando è finito.",
	},
	["cls.warrior.muse.w28.road.013"] = {
		"batte due dita sull'impugnatura dell'arma, piano e regolare, come a scandire un'attesa che non accenna a finire.",
		"non si appoggia a niente, non aspetta niente, e in qualche modo fa sembrare entrambe le cose un dovere.",
		"conta i ribattini di un bracciale, perde il conto e ricomincia senza mostrare il minimo fastidio.",
	},
	["cls.warrior.muse.w28.road.014"] = {
		"Stare immobile per un'ora non è un problema. Il difficile è non colpire niente nel frattempo.",
		"La pazienza è facile. È solo uno scontro a cui non si presenta nessuno.",
		"L'attesa è l'unico nemico che non si stanca mai di me.",
	},
	["cls.warrior.muse.w28.road.015"] = {
		"Sveglia, stiracchiarsi, controllare l'equipaggiamento, mangiare, camminare. La routine non è emozionante. Ed è proprio questo il bello.",
		"Nei periodi brutti sono le piccole abitudini a tenermi insieme: la stessa cinghia per prima, lo stesso nodo, lo stesso ordine.",
		"Mi fido più delle abitudini che del coraggio. Il coraggio va e viene. Le abitudini le ritrovo ogni volta che le cerco.",
	},
	["cls.warrior.muse.w28.road.016"] = {
		"compie il piccolo rito della sosta: l'arma controllata, le cinghie allentate, i guanti tolti e posati uno accanto all'altro.",
		"dispone i pezzi dell'equipaggiamento nello stesso ordine di sempre, in una fila così precisa da poter superare un'ispezione.",
	},
	["cls.warrior.muse.w28.road.017"] = {
		"Togliersi l'armatura è la parte migliore di qualunque giornata. Non lo direi a nessuno, e non ne porterei mai di meno.",
		"Quando si slaccia l'ultima cinghia, il corpo si ricorda di avere una forma tutta sua.",
		"Slacciata ogni fibbia, il corpo pare più alto e fin troppo leggero, come se bastasse una spinta per portarlo via.",
	},
	["cls.warrior.muse.w28.road.018"] = {
		"Le piastre costano molto più della maglia da aggiustare, e si ammaccano in punti più fantasiosi.",
		"A ogni fabbro s'illumina la faccia quando vede un'armatura a piastre. A me no.",
	},
	["cls.warrior.muse.w28.road.019"] = {
		"So ricucire una cinghia, ribattere una fibbia e raddrizzare una piccola ammaccatura su un sasso piatto. Per il resto serve qualcuno con un'incudine vera.",
		"Metà delle riparazioni le faccio da me, male. L'altra metà la pago, con gratitudine.",
		"Un ago, un ribattino e un sasso piatto bastano per quasi tutti i danni. Per gli altri ci vogliono una forgia e un compenso.",
	},
	["cls.warrior.muse.w28.road.020"] = {
		"ricuce uno strappo in una cinghia di cuoio con punti grossi e storti, e ammira il risultato più di quanto meriti.",
		"stacca coi denti un pezzo di filo, strizza gli occhi sulla cruna di un ago e per due volte perde contro di lui una breve, silenziosa battaglia.",
	},
	["cls.warrior.muse.w28.road.021"] = {
		"Gli stivali contano più dell'acciaio. Un guerriero con i piedi distrutti è solo una cosa pesante ferma nel posto sbagliato.",
		"Bada ai piedi. Tutto il resto di ciò che possiedo ci viaggia sopra.",
		"Ho visto più marce finire per una vescica che per mano di qualunque nemico.",
	},
	["cls.warrior.muse.w28.road.022"] = {
		"Ogni miglio con la maglia addosso ne vale due, da qualche parte dentro le ginocchia.",
		"L'armatura allunga ogni distanza. Ho smesso di discuterne con la mappa.",
		"Le distanze le misurano per chi cammina vestito di stoffa. Per chi porta ferro, aggiungi la metà.",
	},
	["cls.warrior.muse.w28.road.023"] = {
		"La gente mi paga per stare tra lei e i guai. Poi guarda il conto come se le avessi venduto anche i guai.",
		"Il mio compenso è onesto. Solo che comprende le ammaccature.",
		"Monete per il lavoro, monete per le riparazioni, un po' per mangiare. Ecco tutta l'economia di questo mestiere.",
	},
	["cls.warrior.muse.w28.road.024"] = {
		"Borsa leggera e sacca pesante. Certi giorni farei volentieri a cambio dei pesi.",
		"C'è uno strano conforto nell'essere poveri in un mestiere così: niente nella borsa da perdere, e tutto quello che vale legato addosso.",
	},
	["cls.warrior.muse.w28.road.025"] = {
		"stringe le cinghie della sacca, sistema il peso in alto tra le scapole e fa due passi di prova.",
		"rifà la sacca con cupa attenzione: le cose pesanti in basso, il cibo in cima, le bende dove una mano le trova alla cieca.",
	},
	["cls.warrior.muse.w28.road.026"] = {
		"Riempi l'otre a ogni occasione. Uno vuoto non pesa mai di meno: pesa di più sui pensieri.",
		"Ho imparato a controllare l'otre come controllo le cinghie: per abitudine, e prima che serva.",
	},
	["cls.warrior.muse.w28.road.027"] = {
		"Tutto ciò che possiedo lo posso portare. Quasi tutto, ce l'ho addosso.",
		"Il patrimonio di un guerriero sta tutto su un corpo e sul carico di un mulo. Il mio ci sta anche senza mulo.",
	},
	["cls.warrior.muse.w28.road.028"] = {
		"si toglie uno stivale, ne fa uscire un sassolino minuscolo e lo fissa torvo, come se gliel'avessero mandato apposta.",
		"capovolge uno stivale e batte sul tacco finché un granello ostinato non cade, poi lo rimette con l'aria di chi ha chiuso una faida.",
	},
	["cls.warrior.muse.w28.road.029"] = {
		"La ruggine è il nemico che non attacca mai. Aspetta in ogni giuntura finché non mi distraggo.",
		"Ogni scontro che vinco, lo vince un po' anche la ruggine. Solo che me ne accorgo dopo.",
		"Ho perso più equipaggiamento per l'umidità e l'incuria che per mano di qualsiasi avversario.",
	},
	["cls.warrior.muse.w28.road.030"] = {
		"Ogni mercante mi guarda e vede un'ammaccatura che non è ancora arrivata.",
		"I mercanti mi squadrano come io squadro un nemico: dov'è il punto debole, e quanto cederà?",
	},
	["cls.warrior.muse.w28.road.031"] = {
		"Ho imparato a trattare con i fabbri come combatto: con pazienza, e senza nessuna fretta di cedere terreno.",
		"Ogni moneta che non spendo in comodità la spendo per non andare in pezzi. Non è parsimonia. È contabilità.",
	},
	["cls.warrior.muse.w28.road.032"] = {
		"tiene tra le mani un boccale, più per avere qualcosa da stringere che per quel che contiene.",
		"beve un lungo sorso da una borraccia, si pulisce la bocca col guanto d'arme e se ne pente subito.",
	},
	["cls.warrior.muse.w28.road.033"] = {
		"Ogni letto è un buon letto. Ho dormito su cose peggiori della paglia, e alcune si muovevano.",
		"Un tetto, un muro alle spalle e nessuno che pretenda niente da me finché non mi sveglio. In questo mestiere, è lusso.",
	},
	["cls.warrior.muse.w28.road.034"] = {
		"Tengo un elenco in testa: cosa è consumato, cosa è allentato, cosa cederà per primo. Non è mai vuoto. Non deve esserlo.",
		"C'è sempre un'altra cosa da sistemare. Il giorno che l'elenco finisce, saprò di aver smesso di guardare come si deve.",
	},
	["cls.warrior.muse.w28.road.035"] = {
		"Il cibo è l'unica cosa di questo mestiere di cui non mi lamento mai. Ho sempre la bocca troppo piena.",
		"C'è chi si porta dietro un portafortuna. Io mi porto una seconda pagnotta.",
	},
	["cls.warrior.muse.w28.road.036"] = {
		"Ho imparato a riposare in piedi. Non dormire: spegnere metà di me mentre l'altra metà fa la guardia.",
		"Un riposo breve, occhi chiusi e orecchie aperte. Vale più di uno lungo senza niente di guardia.",
	},
	["cls.warrior.muse.w28.road.037"] = {
		"lascia che gli occhi si chiudano per un momento, e la mano sull'arma non si allenta affatto.",
		"sonnecchia con la schiena dritta e la testa china in avanti, e in qualche modo riesce comunque a sembrare di guardia.",
	},
	["cls.warrior.muse.w28.road.038"] = {
		"La mia idea di vacanza è un giorno in cui non c'è niente da riparare. Ne ho avuti due.",
		"Un giorno senza scontri, senza riparazioni e senza marce? Con ogni probabilità lo passerei a controllare le cinghie.",
	},
	["cls.warrior.muse.w28.road.039"] = {
		"Ogni cosa nella sacca si è guadagnata il suo posto. Il giorno che smette di guadagnarselo, finisce su un sasso per chi la vuole.",
		"Faccio la sacca come combatto: niente di superfluo, niente che non sappia giustificare.",
		"Una cinghia di scorta, un ago, stracci, cibo. Il resto lo indosso.",
	},
	["cls.warrior.muse.w28.road.040"] = {
		"prima di rimettersi in cammino dà uno strattone secco a ogni fibbia, come chi bussa alle porte per sapere quali sono chiuse.",
		"batte due volte ogni piede dentro gli stivali, sistema l'armatura con una scrollata di spalle e con un grugnito decide che può andare.",
	},
	["cls.warrior.muse.w28.road.041"] = {
		"Calze asciutte. C'è chi darebbe un'arma buona per un paio di calze asciutte, e lo capisco benissimo.",
		"Sono le piccole comodità a contare: uno straccio pulito, un paio di calze asciutte, una cinghia che non pizzica.",
	},
	["cls.warrior.muse.w28.road.042"] = {
		"Il fabbro piangerà, quando morirò. Perde un cliente fisso.",
		"Il mio fabbro mi piangerebbe. Non a lungo, e soprattutto per gli incassi.",
	},
	["cls.warrior.muse.w28.road.043"] = {
		"Due armi vogliono dire due fili da curare, due impugnature da rifasciare e il doppio da pagare. Questa parte non la dice nessuno.",
		"Un'arma per mano raddoppia la manutenzione e dimezza la pazienza.",
	},
	["cls.warrior.muse.w28.road.044"] = {
		"Prima le cinghie, poi il filo, poi il cibo. Una volta ho fatto il contrario. Le cinghie mi hanno tenuto il muso.",
		"Prima l'equipaggiamento, poi le comodità. Le comodità protestano di più, ma l'equipaggiamento porta rancore.",
	},
	["cls.warrior.muse.w28.road.045"] = {
		"C'è una pace nel rammendare che gli scontri non danno mai. Ago, filo, la trazione lenta, e niente da decidere.",
		"La manutenzione è la cosa più simile alla quiete che conosca. Le mani occupate, e la testa libera di vagare, per una volta.",
	},
	["cls.warrior.muse.w28.road.046"] = {
		"impila qualche moneta in una torretta, la rovescia con un dito e la ricostruisce, a quanto pare sperando in un totale diverso.",
		"divide una manciata di monete in due mucchi, il più grosso chiaramente destinato a un fabbro, e scosta l'altro con un grugnito.",
	},
	["cls.warrior.muse.w28.road.047"] = {
		"Riposare non è pigrizia. Un braccio stanco lascia cadere la guardia, e una guardia che cade fa male a qualcuno.",
		"Riposo per lo stesso motivo per cui affilo: perché saltarlo costa di più dopo.",
	},
	["cls.warrior.muse.w28.road.048"] = {
		"Se l'attesa fosse uno scontro, finora avrei vinto ogni ripresa. Con una noia mortale, ma imbattibile.",
		"Correre per poi aspettare: l'esercizio più vecchio del mestiere, e quello in cui nessuno diventa mai bravo.",
		"Preferisco affrontarne tre, di qualunque cosa, piuttosto che aspettarne una.",
	},
	["cls.warrior.muse.w28.road.049"] = {
		"Il primo conto del fabbro è stato una sorpresa. Nessuno, in addestramento, aveva detto che l'armatura ti presenta il conto dopo ogni scontro.",
		"Sto ancora imparando quali ammaccature richiedono un fabbro e quali basta ignorare. Per ora le ho pagate tutte e due.",
	},
	["cls.warrior.muse.w28.road.050"] = {
		"Ormai indovino il prezzo di un fabbro dal rumore che fa un'ammaccatura quando arriva.",
		"Ho pagato abbastanza riparazioni da conoscere i trucchi dei fabbri. Loro conoscono i miei. È una guerra cordiale.",
	},
	["cls.warrior.muse.w28.road.051"] = {
		"finisce l'ultimo punto, solleva la cinghia all'altezza degli occhi e la tira con forza, come per sfidarla a cedere.",
		"chiude l'ultimo nodo, ne morde il capo libero e mette da parte il pezzo rammendato con un cenno di approvazione riluttante.",
	},
	["cls.warrior.muse.w28.road.052"] = {
		"Gli scontri sono la parte rumorosa. Il resto è una lunga camminata silenziosa con i piedi pesanti, ed è quasi tutto lì.",
		"A sommare le ore, questo mestiere consiste soprattutto nel camminare con stivali pesanti pensando al prossimo pasto.",
	},
	["cls.warrior.muse.w28.road.053"] = {
		"L'equipaggiamento appena riparato ha qualcosa di speciale: stretto, silenzioso, pronto. Come una promessa fatta al prossimo scontro.",
		"Niente sbatacchia, niente pizzica, niente si apre. In giorni così potrei camminare per sempre.",
	},
	["cls.warrior.muse.w28.scar.001"] = {
		"Le cicatrici che porto stanno dove l'armatura non arriva: sotto il braccio, dietro il ginocchio, lungo il collo. Una mappa di ogni varco che ho lasciato aperto.",
		"Leggi le mie cicatrici e conoscerai i punti deboli dell'armatura. Nemmeno una si trova dove il ferro era spesso.",
		"Dove finisce il ferro comincia una cicatrice. Potrei disegnare la sagoma dell'armatura guardando solo la mia pelle.",
	},
	["cls.warrior.muse.w28.scar.002"] = {
		"Nessuno si guadagna una cicatrice con un colpo fermato. Ogni segno che porto è una guardia alzata un attimo in ritardo.",
		"I colpi bloccati bene non hanno lasciato traccia. Le cicatrici sono l'elenco di quelli andati storti.",
		"Un colpo bloccato bene non costa niente. Quelli bloccati con lentezza li porto ancora addosso.",
	},
	["cls.warrior.muse.w28.scar.003"] = {
		"passa il pollice su una vecchia cicatrice al polso, distrattamente, come certi girano un anello.",
		"segue con la punta di un dito la linea chiara di un taglio rimarginato, con la testa altrove.",
		"strofina una cicatrice sul dorso della mano, come se con un po' di pazienza potesse venire via.",
	},
	["cls.warrior.muse.w28.scar.004"] = {
		"Questa? Un cinghiale. Non ridere. Era un cinghiale enorme, e la mia fiducia in me era alle stelle.",
		"Ogni mia cicatrice ha una versione gloriosa e una vera. In quella vera, di solito, c'è di mezzo un cinghiale.",
	},
	["cls.warrior.muse.w28.scar.005"] = {
		"Le cicatrici peggiori non vengono mai dalle grandi battaglie. Vengono da una cinghia scivolata, un gradino bagnato, un attimo di distrazione con la cote.",
		"Buffo: il segno più profondo che porto viene da una cosa che non vale la pena raccontare. Una fibbia allentata e un passo sbagliato.",
		"La cicatrice che mostro meno volentieri viene da uno steccato scavalcato. Nessun nemico: solo un chiodo e la mia fretta.",
	},
	["cls.warrior.muse.w28.scar.006"] = {
		"Il tessuto cicatrizzato non si allunga. La spalla sinistra si ferma un palmo prima di una volta, e il colpo parte un palmo dopo.",
		"Quando allungo troppo il braccio, una cicatrice tira sulla spalla. Ho adattato il colpo, come si pialla una porta che s'incastra.",
	},
	["cls.warrior.muse.w28.scar.007"] = {
		"Il corpo sussulta prima che la testa capisca perché. Qualcosa si muove svelto vicino alla vecchia ferita, e la spalla è già alzata.",
		"Io ho dimenticato quale lotta fosse. La spalla no: si solleva da sola ogni volta che qualcosa arriva rapido da quel lato.",
		"Sbiadiscono, le cicatrici. Il sussulto che le accompagnava resta vivo come nel momento in cui me le sono fatte.",
	},
	["cls.warrior.muse.w28.scar.008"] = {
		"fa ruotare il polso rigido finché non scatta, lo stesso scatto da quando si è saldato un po' storto.",
		"raddrizza un dito storto, lo lascia andare e lo guarda tornare alla sua vecchia piega.",
	},
	["cls.warrior.muse.w28.scar.009"] = {
		"Chiedimi di una cicatrice e ti racconterò una bugia. La verità è sempre più imbarazzante.",
		"Di quella non chiedere. La storia è breve e io non ci faccio bella figura.",
		"Di ogni cicatrice esistono due storie: quella che racconto e quella che è successa. La seconda non la sentirai.",
	},
	["cls.warrior.muse.w28.scar.010"] = {
		"Nessuna cicatrice degna di essere mostrata, per adesso. Una parte di me ne vorrebbe una. Quella parte è stupida, e cerco di non darle retta.",
		"Finora solo qualche graffio, niente che si noti. Mi sorprendo a sperarne uno più vistoso, e non c'è speranza più sciocca.",
	},
	["cls.warrior.muse.w28.scar.011"] = {
		"Della prima vera ferita mi ha colpito soprattutto quanto sembrasse ordinaria. L'ho fissata molto più a lungo di quanto l'abbia curata.",
		"Una prima ferita vera è strana da guardare. Pareva di qualcun altro, e solo dopo un po' ho pensato alle bende.",
	},
	["cls.warrior.muse.w28.scar.012"] = {
		"Ho smesso di contare le cicatrici da un pezzo. Ora conto i tratti di pelle che ne sono privi, e ogni anno sono meno.",
		"C'era un tempo in cui sapevo dare un nome a ogni segno che porto. Ora sono troppi, e cominciano a confondersi in un'unica lunga storia.",
	},
	["cls.warrior.muse.w28.scar.013"] = {
		"Una cicatrice è la prova che la cura ha funzionato. Strano esserne più fieri che della ferita.",
		"Ogni cicatrice è una ferita che si è chiusa. Preferisco vantarmi di questa metà della storia.",
		"La ferita è opera della lotta. La cicatrice è opera mia: la prova che l'ho portata a termine.",
	},
	["cls.warrior.muse.w28.scar.014"] = {
		"Certe cicatrici le restituirei. Non per il dolore. Per tutto il resto che succedeva il giorno in cui me le sono fatte.",
		"Alcuni di questi segni li renderei volentieri, e il male non c'entra. È quello che si portano dietro nella memoria.",
	},
	["cls.warrior.muse.w28.scar.015"] = {
		"confronta due cicatrici sugli avambracci con aria accigliata, come se una delle due si fosse data troppe arie.",
		"tende le braccia una accanto all'altra e ne studia i vecchi segni come un mercante che confronta due pezze di stoffa.",
		"gira l'avambraccio di qua e di là, esaminando una vecchia cicatrice con l'occhio critico di chi giudica le cuciture altrui.",
	},
	["cls.warrior.muse.w28.scar.016"] = {
		"Tutti hanno una cicatrice da raccontare. Le mie finiscono sempre allo stesso modo: avevo distolto lo sguardo per un attimo.",
		"Le mie cicatrici hanno tutte la stessa morale: è sempre il secondo nemico quello che non vedi. E continuo a reimpararlo a mie spese.",
	},
	["cls.warrior.muse.w28.scar.017"] = {
		"Quella non toccarla. Non fa male. Solo che non mi piace che la si tocchi.",
		"Lascia stare quella cicatrice, per favore. Nessun motivo. È mia e basta.",
		"Quella è privata. Chiedimi delle altre.",
	},
	["cls.warrior.muse.w28.scar.018"] = {
		"Le vecchie cicatrici prudono quando non c'è proprio niente che non va. Come se si annoiassero e volessero farsi ricordare.",
		"Una vecchia cicatrice comincia a prudere senza motivo, nel bel mezzo di altro. Credo che tenga il broncio perché l'avevo dimenticata.",
	},
	["cls.warrior.muse.w28.scar.019"] = {
		"I veterani giurano che le cicatrici dolgono prima di un temporale. Le mie dolgono prima delle scale: meno utile, ma molto più affidabile.",
		"C'è chi dice che le vecchie ferite sentono il tempo che cambia. Le mie annunciano una cosa sola: troppo tempo a sedere.",
	},
	["cls.warrior.muse.w28.scar.020"] = {
		"Non tutti i segni che porto vengono da una lotta. Alcuni sono solo i punti dove le cinghie strofinano ogni giorno: le cicatrici lente di chi porta il ferro.",
		"Metà dei miei segni è opera dell'armatura: pelle consumata sotto una cinghia, indurita dove la maglia sfrega. Cicatrici del portare, non del combattere.",
		"Le cinghie lasciano i loro segni, quelli su cui nessuno fa domande: una fascia indurita sulla spalla, una linea chiara sul fianco.",
	},
	["cls.warrior.muse.w28.scar.021"] = {
		"Su ogni gradino il ginocchio malandato va per secondo. Quello buono apre la strada, l'altro segue, e chi guarda non se ne accorgerebbe mai.",
		"Salgo i gradini partendo sempre con la stessa gamba. Una vecchia ferita mi ha insegnato l'ordine e non me l'ha più fatto scordare.",
		"In discesa mi piego un poco a sinistra. Non è zoppia. È un vecchio patto con un ginocchio.",
	},
	["cls.warrior.muse.w28.scar.022"] = {
		"La gente crede che le cicatrici rendano duri. Più che altro rendono prudenti, e la prudenza tiene in vita più a lungo della durezza.",
		"Le cicatrici non induriscono tanto la pelle quanto le abitudini. Ognuna ha spostato la guardia di un dito in un punto migliore.",
		"Ogni cicatrice è una correzione. Il mestiere la scrive dove gli esercizi non hanno attecchito.",
	},
	["cls.warrior.muse.w28.scar.023"] = {
		"Le ammaccature si tolgono a martellate, pagando. Le cicatrici restano gratis. Il corpo fa affari peggiori, ma tiene i conti meglio.",
		"Il fabbro mi toglie le ammaccature, a pagamento. Il corpo tiene le sue gratis, e la ricevuta non la perde mai.",
		"Il lavoro del fabbro nasconde il danno. Quello del corpo lo mette in mostra, cucitura compresa.",
	},
	["cls.warrior.muse.w28.scar.024"] = {
		"I tagli peggiori sono quelli che scopro dopo, slacciando un guanto o sfilando uno stivale. Senza il minimo ricordo di come me li sono fatti.",
		"Strano come una lotta nasconda i propri danni. Solo quando tolgo l'equipaggiamento scopro quanto mi è costata.",
		"È dopo che il corpo presenta il conto, voce per voce: uno squarcio qui, un'escoriazione là, qualcosa che non riesco nemmeno a trovare.",
	},
	["cls.warrior.muse.w28.scar.025"] = {
		"trova una macchia scura dentro un guanto, gira la mano e va a cercarne l'origine.",
		"si sfila un guanto, osserva con la fronte aggrottata un taglio che non ricorda di essersi fatto, e muove piano le dita lì intorno.",
	},
	["cls.warrior.muse.w28.scar.026"] = {
		"Quelle andate vicine insegnano di più. Un dito più in là, e non ci sarebbe nessuno qui a pensarci.",
		"Certi segni sono arrivati così vicini ai punti che contano che non ci scherzo sopra. Quelli me li tengo per me.",
	},
	["cls.warrior.muse.w28.scar.027"] = {
		"Su quanto siano state vicine certe lotte, mi racconto delle storie. Il corpo mai: le ha annotate tutte, di suo pugno.",
		"La memoria smussa gli spigoli di una brutta lotta. La cicatrice li tiene taglienti.",
		"Il mio racconto di una lotta migliora a ogni ripetizione. Quello della cicatrice non cambia una parola.",
	},
	["cls.warrior.muse.w28.scar.028"] = {
		"Sì, è una cicatrice. No, non è interessante. Sì, era un coboldo.",
		"È una cicatrice, non una medaglia. E se proprio vuoi saperlo, c'entrava un coboldo.",
		"Cicatrice. Vecchia. Coboldo. Non avrai altro.",
	},
	["cls.warrior.muse.w28.scar.029"] = {
		"Le mie cicatrici si sono fermate il giorno in cui sono {g:morto|morta}. Quello che è capitato a questo corpo da allora è lavoro di ago e filo.",
		"I vivi si fanno le cicatrici. Io mi faccio i punti, e i punti non sbiadiscono mai in qualcosa d'altro.",
	},
	["cls.warrior.muse.w28.scar.030"] = {
		"Una ferita fa domande: quanto è profonda, quanto ci vorrà, quanto è grave. Una cicatrice ha già finito di rispondere.",
		"Le ferite fresche brontolano. Le cicatrici vecchie si limitano a riferire i fatti.",
	},
	["cls.warrior.muse.w28.scar.031"] = {
		"tira su una manica e guarda per un momento un vecchio taglio rimarginato, come per controllare che sia ancora lì.",
		"lancia un'occhiata al segno sbiadito lungo l'avambraccio, poi riabbassa la manica a coprirlo.",
	},
	["cls.warrior.muse.w28.scar.032"] = {
		"Il braccio della guardia colleziona le cicatrici. L'altro può tenersi la sua bellezza.",
		"Un avambraccio è un rattoppo, l'altro quasi intatto. Si capisce subito quale lato metto davanti ai guai.",
		"Indovina quale braccio alzo per primo. Te lo diranno le cicatrici prima di me.",
	},
	["cls.warrior.muse.w28.scar.033"] = {
		"Ormai ho tante cicatrici che una nuova quasi non la guardo. Dovrebbe preoccuparmi più di quanto faccia.",
		"Un tempo un segno fresco mi occupava i pensieri per giorni. Ora gli do un'occhiata, lo fascio e scordo quando è arrivato.",
	},
	["cls.warrior.muse.w28.scar.034"] = {
		"Certe ferite le ricordo meno per ciò che le ha causate che per chi c'era a fasciarle.",
		"Il taglio l'ho scordato da tempo. Le mani che ci hanno legato sopra la benda no.",
	},
	["cls.warrior.muse.w28.scar.035"] = {
		"Quella tira ancora quando allungo il braccio. Dalle un momento, la smetterà di fare i capricci.",
		"Aspetta. Vecchia ferita. Vuole essere interpellata prima che sollevi qualcosa.",
	},
	["cls.warrior.muse.w28.scar.036"] = {
		"allunga piano una gamba rigida, per vedere fin dove arriva prima che la vecchia ferita protesti.",
		"piega un ginocchio, poi l'altro, ascoltandoli come un fabbro ascolta il suono del metallo.",
	},
	["cls.warrior.muse.w28.scar.037"] = {
		"Una cicatrice nuova resta rosa e delicata per settimane, poi sbianca e smette di fare notizia. Con questa sono più o meno a metà.",
		"La pelle che guarisce passa dal rosso al pallido coi suoi tempi. Non c'è modo di affrettarla, per quanto la guardi storto.",
	},
	["cls.warrior.muse.w28.stance.001"] = {
		"La postura da battaglia è quella da cui partono tutti, e c'è chi non sente mai il bisogno di lasciarla. Ginocchia morbide, peso in avanti, pronti ad andare da una parte o dall'altra.",
		"È la prima postura che si impara, e quella in cui scivolo senza pensarci: un po' in avanti, le spalle raccolte, come se la prossima cosa da affrontare fosse già lì.",
		"La postura da battaglia: quella semplice, la prima, quella a cui il corpo torna quando smette di pensare.",
	},
	["cls.warrior.muse.w28.stance.002"] = {
		"allarga i piedi alla larghezza delle spalle senza che nessuno glielo chieda, quello davanti un po' girato in dentro, come si insegna fin dal primo giorno.",
		"resta in piedi, per semplice abitudine, con un piede mezzo passo avanti all'altro e il peso diviso tra i due, come se uno scontro potesse presentarsi da un momento all'altro.",
	},
	["cls.warrior.muse.w28.stance.003"] = {
		"Se stai in piedi male, combatti male. La lezione è tutta qui.",
		"Piedi buoni, scontro buono. Piedi storti, scontro breve.",
		"Il terreno è gratis. Usalo come si deve.",
	},
	["cls.warrior.muse.w28.stance.004"] = {
		"Mai bloccare le ginocchia. Una gamba tesa è una colonna, e le colonne crollano di schianto.",
		"Ginocchia morbide. Gli istruttori lo ripetono fino alla noia, poi un giorno una gamba rigida cede sotto un colpo e la noia passa di colpo.",
		"Ginocchia un po' piegate, sempre. Una gamba rigida è la prima parte di me a tradirmi.",
	},
	["cls.warrior.muse.w28.stance.005"] = {
		"In pendenza tengo avanti il piede a valle e ci carico il peso. In salita, il contrario. Il terreno ha sempre diritto di parola.",
		"Assi bagnate, ghiaia smossa, una scala: ogni superficie chiede una postura un po' diversa, e lo scontro non aspetta che io ci arrivi.",
	},
	["cls.warrior.muse.w28.stance.006"] = {
		"si alza sugli avampiedi, torna sui talloni, poi si rialza, cercando il punto in cui il peso vuole stare.",
		"sposta gli stivali di un dito, poi di un altro, finché la postura smette di sembrare presa in prestito.",
	},
	["cls.warrior.muse.w28.stance.007"] = {
		"Anche con le mani piene di pacchi o una tazza, mi sorprendo a stare in piedi come se la prossima cosa a entrare dalla porta volesse attaccare briga.",
		"Perfino al banco, in attesa di pagare, i piedi mi si sistemano come per uno scontro. Ho smesso di correggerli.",
	},
	["cls.warrior.muse.w28.stance.008"] = {
		"Una postura è una decisione presa prima che succeda qualunque cosa. Sceglila bene e metà dello scontro ha già la sua risposta.",
		"Ogni postura è una scommessa su quello che arriverà. I combattenti bravi scommettono presto e cambiano idea in fretta.",
		"Prima dello scontro c'è la postura, e prima della postura c'è un'ipotesi. Che sia quella giusta.",
	},
	["cls.warrior.muse.w28.stance.009"] = {
		"Non è che mi sto afflosciando. È una postura. Roba da esperti.",
		"Si chiama posizione di guardia. Che somigli all'appoggiarsi ai muri è puro caso.",
		"Non sto oziando. È prontezza a riposo. Tutt'altra cosa.",
	},
	["cls.warrior.muse.w28.stance.010"] = {
		"Nella posizione difensiva ogni colpo che do esce più leggero. Ci ho fatto pace: lì il compito non è vincere in fretta, è essere l'ultima cosa ancora in mezzo.",
		"Con la guardia chiusa della posizione difensiva colpisco come chi si trattiene. È esattamente ciò che sto facendo, ed è per questo che funziona.",
	},
	["cls.warrior.muse.w28.stance.011"] = {
		"riporta il peso sul piede arretrato e stringe i gomiti al corpo, la forma chiusa e paziente della posizione difensiva, poi la scioglie con un'alzata di spalle.",
		"prova un paio di volte il passaggio da una postura all'altra, aperta e protesa, poi bassa e raccolta, finché il cambio non richiede più alcun pensiero.",
	},
	["cls.warrior.muse.w28.stance.012"] = {
		"Qualcosa nella posizione difensiva convince ogni nemico a portata che il problema sono io. Bene. Era proprio questa l'idea.",
		"La postura bassa non serve solo a proteggermi. Mi rende la cosa più rumorosa dello scontro senza che io dica una parola.",
	},
	["cls.warrior.muse.w28.stance.013"] = {
		"Cambiare postura a metà scontro mi costa quasi tutta la rabbia accumulata. Così scelgo prima del primo colpo, e cambio solo quando vale la pena ricominciare da capo.",
		"Ogni cambio di postura butta via il calore che ho raccolto. Ottimo motivo per pensare prima e muoversi dopo.",
		"Cambio postura e la furia mi scola giù fino agli stivali. Ho imparato a pagare quel prezzo una volta per scontro, al massimo.",
	},
	["cls.warrior.muse.w28.stance.014"] = {
		"Certe cose che so fare funzionano solo da una postura. È come tenere gli attrezzi in stanze diverse: devo ricordarmi quale porta aprire prima.",
		"Gli istruttori insegnano ogni tecnica con la sua postura attaccata. Provala da quella sbagliata e il corpo si rifiuta e basta.",
	},
	["cls.warrior.muse.w28.stance.015"] = {
		"Nella posizione berserker vedo ogni varco, e ne sono uno anch'io. È una postura per quando lo scontro deve finire in fretta, in un modo o nell'altro.",
		"L'accovacciata del berserker lascia cadere metà della guardia e ci guadagna il doppio del morso. La prendo solo quando conta più la rapidità della pelle.",
	},
	["cls.warrior.muse.w28.stance.016"] = {
		"si abbassa in un'accovacciata protesa, il peso sulle punte, la guardia bassa e sciolta, e la tiene per un momento: la forma affamata della posizione berserker.",
		"scende per un breve conto nella posizione berserker, poi si raddrizza con un'aria che dice che non è una forma da portare a lungo.",
	},
	["cls.warrior.muse.w28.stance.017"] = {
		"La posizione berserker ha una regola sola: troppo vicino non esiste.",
		"Mi chiedono a cosa serva quella postura curva. Soprattutto a chiudere le cose prima che chiudano me.",
	},
	["cls.warrior.muse.w28.stance.018"] = {
		"Tre posture, tre caratteri: una equilibrata, una paziente, una che ha fretta. Capire quale mi serve è quasi tutto ciò che nessun istruttore sa insegnare.",
		"Aperta, chiusa, affamata. Tre modi di stare in piedi, e il difficile non è mai stato impararli: è scegliere nel mezzo istante prima del primo colpo.",
	},
	["cls.warrior.muse.w28.stance.019"] = {
		"Per ora conosco una sola postura. Gli istruttori dicono che le altre arriveranno col tempo. Intanto non c'è niente da scegliere, il che è quasi riposante.",
		"Chi ha più esperienza parla del cambio di postura come di una sciocchezza. Io ne ho una, e sto ancora imparando a starci dentro come si deve.",
	},
	["cls.warrior.muse.w28.stance.020"] = {
		"Una guardia alta stanca le spalle e protegge la testa. Una guardia bassa fa riposare le braccia e invita il primo colpo. Non esiste una scelta gratis.",
		"Ogni guardia scambia un varco con un altro. Scegli quello che preferisci difendere.",
		"Guardia alta per quelli grossi, bassa per quelli svelti. Niente copre tutti e due.",
	},
	["cls.warrior.muse.w28.stance.021"] = {
		"ruota sul piede avanzato, un quarto di giro e ritorno, poi mezzo giro, tenendo i fianchi in piano per tutto il tempo.",
		"gira piano su un tallone e poi sull'altro, controllando che il peso non esca mai dallo spazio fra un piede e l'altro.",
	},
	["cls.warrior.muse.w28.stance.022"] = {
		"Se finisco a terra, la postura era sbagliata prima ancora che il colpo arrivasse. Il pavimento è un critico molto onesto.",
		"Ogni caduta che ho fatto è cominciata dai piedi. Il colpo ha solo finito la frase.",
		"Quando la incontro, la terra mi spiega cos'ho sbagliato. Sgarbata, ma precisa.",
	},
	["cls.warrior.muse.w28.stance.023"] = {
		"Più larghi. No, non così: non sei un tavolo.",
		"Postura troppo stretta e ti ribalti. Troppo larga e non ti muovi più. Nel mezzo ci abita un guerriero.",
		"I piedi sotto le spalle. Non sotto i fianchi, non sotto una panca. Le spalle.",
	},
	["cls.warrior.muse.w28.stance.024"] = {
		"Gambe lunghe o corte, l'idea di postura non cambia: tenere il peso dove il corpo riesce ancora a riprenderlo.",
		"Alti o tarchiati, tutti i guerrieri imparano la stessa lezione ad altezze diverse: il baricentro deve restare sopra i piedi.",
	},
	["cls.warrior.muse.w28.stance.025"] = {
		"si sorprende {g:appoggiato|appoggiata} su un fianco e si corregge subito, il peso di nuovo tra i due piedi, come se qualcuno avesse tossito un avvertimento.",
		"sta in piedi col peso diviso in parti uguali, senza mai riposare davvero su una gamba, come chi ha già imparato a sue spese cosa costa appoggiarsi.",
	},
	["cls.warrior.muse.w28.stance.026"] = {
		"Qualunque cosa abbia in mano, prima viene la postura e l'arma ci si adatta. Se cambio arma, la prima cosa che cambio sono i piedi.",
		"Un'asta lunga vuole i piedi più distanti; un'arma corta li vuole più vicini e più svelti. Ho imparato ad ascoltare l'acciaio attraverso gli stivali.",
		"Arma nuova, piedi nuovi. Sul modo in cui sto in piedi, l'ultima parola ce l'ha sempre l'acciaio.",
	},
	["cls.warrior.muse.w28.stance.027"] = {
		"prende posizione, aggrotta la fronte e sposta il piede arretrato di un palmo verso l'esterno, come chi raddrizza un quadro storto.",
		"si mette in guardia, la tiene per un lento conto fino a dieci, e ne esce con l'aria vagamente soddisfatta.",
	},
	["cls.warrior.muse.w28.stance.028"] = {
		"In un passaggio stretto la postura deve ripiegarsi piccola: piedi in fila, spalla avanti, niente che sporga dove un muro possa agganciarlo.",
		"Gli spazi angusti insegnano un altro modo di stare in piedi. Di sbieco, gomiti dentro, l'arma impugnata corta.",
	},
	["cls.warrior.muse.w28.stance.029"] = {
		"Mi hanno detto che sto in piedi come se mi aspettassi che il pavimento attacchi briga. Potrebbe. I pavimenti mi hanno già {g:sorpreso|sorpresa}.",
		"Una volta mi hanno chiesto se mi rilasso mai. Questo è il mio modo di rilassarmi. Dovresti vedere l'altra postura.",
		"Sembro {g:teso|tesa} perché lo sono. È una tensione professionale. Molto distensiva, in fondo.",
	},
	["cls.warrior.muse.w28.stance.030"] = {
		"Leggo le posture come i contabili leggono i registri. Quello lì sta sui talloni: qualunque cosa succeda, andrà indietro per primo.",
		"Un'occhiata ai piedi di qualcuno mi dice più della sua faccia. Peso sulle punte, peso sui talloni: mezza storia in ogni caso.",
		"Tutti hanno una postura, anche chi non ha mai tenuto un'arma. Quasi tutti pendono verso l'uscita.",
	},
	["cls.warrior.muse.w28.stance.031"] = {
		"fa girare piano i fianchi, poi scende in una postura ampia e profonda e ne risale, tre volte, senza fretta.",
		"scende in una postura larga e bassa finché le cosce non protestano, la mantiene, e risale senza aiutarsi con le mani.",
	},
	["cls.warrior.muse.w28.stance.032"] = {
		"Una buona postura costa poco da mantenere. Con le ossa allineate bene, il peso scende a terra e i muscoli possono riposare.",
		"Una postura sbagliata fa bruciare le gambe in un minuto. Una giusta la terrei per tutta una lunga attesa, che poi è quasi tutto il lavoro di guardia.",
		"Se le ossa sono in fila, il corpo si regge da solo. Se non lo sono, combatte contro sé stesso prima che chiunque altro ne abbia l'occasione.",
	},
	["cls.warrior.muse.w28.stance.033"] = {
		"Stai in piedi come si deve e l'arma fa metà del lavoro. Stai male e non ne fa nessuno.",
		"Una buona postura è un'armatura che non costa niente. Nessuno ci crede finché non finisce a terra.",
		"Piedi a posto, poi l'acciaio. Mai al contrario.",
	},
	["cls.warrior.muse.w28.stance.034"] = {
		"segna un punto con il tacco dello stivale, ci appoggia contro il piede avanzato e misura con un'occhiata la distanza da quello arretrato.",
		"sistema i piedi, li guarda con occhio critico e allarga un poco quello dietro, come un muratore che spinge una pietra in linea.",
	},
	["cls.warrior.muse.w28.steel.001"] = {
		"Un'arma lunga mi compra un passo di distanza. Un passo è tanto: è la differenza tra vedere un colpo e ritrovarselo addosso.",
		"La portata è la protezione più economica che ci sia. Ogni dito d'asta è un dito che l'altro deve attraversare.",
		"La portata è tempo. Ogni palmo in più mi regala un altro istante per decidere.",
	},
	["cls.warrior.muse.w28.steel.002"] = {
		"Il guaio della portata è lo spazio che c'è dentro. Quando qualcosa supera la testa di un'arma lunga, tutta quell'asta diventa solo un bastone tra i piedi.",
		"Le armi corte hanno un segreto: da vicino non gliene importa niente di quanto sia lunga la tua.",
	},
	["cls.warrior.muse.w28.steel.003"] = {
		"posa l'arma in bilico su due dita, la fa scorrere finché non resta in piano, e segna il punto col pollice.",
		"appoggia l'arma su un dito teso e aggrotta la fronte quando pende verso la testa, come se avesse detto una scortesia.",
	},
	["cls.warrior.muse.w28.steel.004"] = {
		"Un'arma pesante in punta colpisce come un'incudine che cade e torna indietro come un mulo offeso. Leggera verso la mano, è svelta e perdona.",
		"Dove un'arma tiene il suo peso decide come si muove. Il peso in avanti vuole slancio; il peso vicino all'impugnatura vuole polsi.",
		"Trova dove abita il peso e conosci l'arma. Tutto il resto è il fabbro che si mette in mostra.",
	},
	["cls.warrior.muse.w28.steel.005"] = {
		"Un'arma a due mani chiede tutto insieme. Entrambe le mani, i fianchi, la schiena. In cambio chiude le discussioni con una frase sola.",
		"Con una grossa arma a due mani non esistono mezze misure. Quando il colpo parte arriverà fino in fondo, e conviene essere pronti a dove cadrà.",
		"Con un'arma a due mani non resta una mano libera per nient'altro. Né per una difesa, né per i dubbi.",
	},
	["cls.warrior.muse.w28.steel.006"] = {
		"Una mano sull'arma e una targa sull'altro braccio, quando la porto: più lenti a uccidere, più svelti a restare vivi. Certi giorni è lo scambio migliore.",
		"Un'arma a una mano e qualcosa con cui parare. Nessuno ci scrive canzoni, ma il lavoro si fa e chi lo fa arriva intero alla fine.",
		"Arma in una mano, riparo sull'altro braccio: è la scelta di chi vuole arrivare in fondo, non arrivare prima.",
	},
	["cls.warrior.muse.w28.steel.007"] = {
		"Due armi sono tutto un altro discorso: niente guardia dietro cui ripararsi, solo una seconda risposta sempre in arrivo prima che la prima sia finita.",
		"Con un'arma per mano, quella debole non sta mai del tutto al passo. Gli istruttori dicono che non ci starà mai. Va comunque a segno abbastanza spesso da contare.",
	},
	["cls.warrior.muse.w28.steel.008"] = {
		"fa ruotare piano un'arma per mano, una un tempo dietro l'altra, cercando di insegnare alla mano più lenta a smettere di chiedere scusa.",
		"incrocia due armi davanti a sé, le scioglie, e ripete finché la mano più debole non smette di esitare.",
	},
	["cls.warrior.muse.w28.steel.009"] = {
		"Perché due armi? Perché con una sola mi avanzava sempre una mano.",
		"Due armi in mano vuol dire pulirne due. Questa parte non te la dice nessuno.",
	},
	["cls.warrior.muse.w28.steel.010"] = {
		"Se prendo in mano un tipo d'arma che non ho mai usato, sbaglio come chi comincia, qualunque altra cosa sappia. Le mani devono impararla colpo dopo colpo.",
		"L'abilità con un'arma non passa a un'altra. Ogni tipo nuovo va guadagnato da capo, su chiunque sia tanto sciocco da piazzarsi davanti.",
		"Qualunque cosa sappia fare con un tipo d'arma, con uno nuovo riparto quasi da zero. Le mani sono orgogliose e lente ad ammetterlo.",
	},
	["cls.warrior.muse.w28.steel.011"] = {
		"rigira tra le mani un'arma che non conosce, prova l'impugnatura in tre punti diversi e non si decide per nessuno.",
		"soppesa l'arma nuova, fa una smorfia per quanto la sente estranea, e comincia il lento lavoro di renderla qualcosa di normale.",
	},
	["cls.warrior.muse.w28.steel.012"] = {
		"Ogni colpo a vuoto con un'arma nuova è una rata della retta. Ultimamente ne sto pagando parecchie.",
		"Io e l'arma nuova ci stiamo ancora presentando. Continua a mancare il bersaglio, e a quanto pare anch'io.",
		"Mancato un'altra volta. Colpa dell'arma nuova, mi dico. L'arma nuova tace, il che è sospetto.",
	},
	["cls.warrior.muse.w28.steel.013"] = {
		"Un maestro d'armi può mostrarmi in un minuto come si tiene qualcosa di nuovo, a pagamento. I cento scontri che servono per tenerla bene non li vende nessuno.",
		"Pagare per imparare un'arma nuova compra solo il diritto di usarla male. Diventarci bravi resta lavoro mio.",
	},
	["cls.warrior.muse.w28.steel.014"] = {
		"Stesso angolo a ogni passata, da tutti e due i lati, senza fretta. Un'affilatura frettolosa fa più danni di uno scontro duro.",
		"Affilare è soprattutto pazienza: un angolo, tenuto fermo, qualche decina di volte. Se hai fretta, il filo diventa ondulato come una costa.",
		"Passate lente sulla cote, lo stesso numero da ogni lato. È con la fretta che muoiono i fili buoni.",
	},
	["cls.warrior.muse.w28.steel.015"] = {
		"fa scorrere piano un ritaglio di stoffa lungo il filo, si ferma dove s'impiglia, e segna ogni intoppo con un cenno del capo.",
		"ascolta il filo mentre lo passa sulla cote, correggendo l'angolo ogni volta che il suono si fa ruvido.",
	},
	["cls.warrior.muse.w28.steel.016"] = {
		"Una tacca nuova sul filo: ho colpito qualcosa di più duro del previsto. Una fibbia, un sasso, l'elmo di qualcuno. Più tardi sarà mezz'ora di cote.",
		"Le tacche non si aggiustano da sole. Ognuna che lascio diventa un punto in cui il filo strappa invece di tagliare.",
		"Ogni tacca che trovo la tolgo prima di riposare. Lasciane una e lo scontro dopo diventano due.",
	},
	["cls.warrior.muse.w28.steel.017"] = {
		"Una mazza non ha filo di cui preoccuparsi, e questo inganna chi pensa che non abbia bisogno di cure. Poi la testa si allenta sull'asta nel momento peggiore.",
		"Anche le armi da botta vogliono attenzione: i cunei ribattuti, l'asta controllata in cerca di crepe, la ruggine lontana dalle alette.",
	},
	["cls.warrior.muse.w28.steel.018"] = {
		"batte due volte la testa dell'arma per terra e ascolta, come un bottaio ascolta una botte.",
		"fa girare piano l'arma, premendo il pollice lungo l'asta, alla ricerca della crepa sottile che arriva sempre prima di una rottura.",
	},
	["cls.warrior.muse.w28.steel.019"] = {
		"Lascia l'acciaio bagnato una volta sola e ti serba rancore per un mese.",
		"La ruggine è paziente. Io devo esserlo di più.",
		"Una macchiolina di ruggine è poca cosa, finché non lo è più.",
	},
	["cls.warrior.muse.w28.steel.020"] = {
		"Metà delle armi che ho portato le ho tolte a qualcuno che non ne aveva più bisogno. Pulisco via i segni delle vecchie mani e cerco di non farmi domande.",
		"Un'arma raccolta da un nemico caduto porta con sé le abitudini di un altro: un punto consumato qui, una tacca là. Ci vuole un po' per farla mia.",
	},
	["cls.warrior.muse.w28.steel.021"] = {
		"Certe armi arrivano con nomi altisonanti. Colpiscono esattamente quanto quelle anonime dello stesso peso.",
		"Il mercante l'ha chiamata con un nome lungo e nobile. Io la chiamo quella pesante, e risponde altrettanto bene.",
		"Ha un nome di tre parole e una storia che nessuno può verificare. Ha anche un buon filo, che è la parte per cui ho pagato.",
	},
	["cls.warrior.muse.w28.steel.022"] = {
		"Troppo corta, troppo leggera, troppo carina. Quella. Quella brutta in fondo.",
		"Non mostrarmi quelle lucidate. Fammi vedere quella che ti hanno riportato perché era troppo pesante.",
		"Non quella, è tutta manico. Nemmeno quella, è tutta lustro. Dammi quella semplice, con i graffi.",
	},
	["cls.warrior.muse.w28.steel.023"] = {
		"Un'arma lenta e pesante colpisce di rado, e ogni colpo lo pensa davvero. Una svelta e leggera parla di continuo. Ho finito per preferire quelle che scelgono le parole.",
		"Le armi veloci mordicchiano. Quelle lente azzannano. Alla fine i conti tornano più vicini di quanto si creda; la sensazione no.",
		"Un'arma lenta insegna la pazienza: ogni colpo conta, quindi ogni colpo va scelto.",
	},
	["cls.warrior.muse.w28.steel.024"] = {
		"soppesa l'arma in una mano, poi nell'altra, come se stesse pesando una decisione più che un pezzo d'acciaio.",
		"tiene l'arma a braccio teso finché la spalla non comincia a tremare, poi la abbassa e annuisce: pesante quanto basta, non di più.",
	},
	["cls.warrior.muse.w28.steel.025"] = {
		"Quello che porto per tirare o lanciare non serve a combattere. Serve a bussare con educazione, così lo scontro viene da me e non il contrario.",
		"L'arma da tiro, qualunque sia, è un invito. Un colpo per dire «da questa parte», e il lavoro vero arriva sulle sue gambe.",
	},
	["cls.warrior.muse.w28.steel.026"] = {
		"Con le armi da lancio ho una mira pessima. Per fortuna basta che sia offensiva.",
		"Non lancio le cose per far male. Le lancio per attaccare discorso.",
		"Se il lancio va a segno, è un regalo. Se lo manco, vengono comunque a lamentarsi.",
	},
	["cls.warrior.muse.w28.steel.027"] = {
		"L'acciaio buono suona quando lo colpisci; quello scadente fa un tonfo. Prima di fidarmi di un'arma, la ascolto.",
		"Batti un'arma con una nocca e ascolta. Una nota pulita vuol dire una forgiatura pulita. Una sorda vuol dire una crepa che ancora non vedo.",
		"Una forgiatura difettosa la sento prima di vederla: un suono piatto quando la batti, come una campana incrinata.",
	},
	["cls.warrior.muse.w28.steel.028"] = {
		"Un guerriero col bastone si attira strane occhiate. Ma è un'asta lunga e pesante, e le aste lunghe e pesanti chiudevano le discussioni prima che qualcuno forgiasse un filo.",
		"Un'arma in asta sembra una staccionata che mi porto dietro. Nessuno si avvicina senza aver deciso prima di volerlo davvero.",
	},
	["cls.warrior.muse.w28.steel.029"] = {
		"si mette l'arma a tracolla sulla schiena, la sistema due volte finché l'asta non smette di battere contro la scapola, e fa qualche passo per provarla.",
		"sposta l'arma dalla schiena al fianco e poi di nuovo sulla schiena, come se il posto giusto per portarla fosse una domanda con una risposta diversa ogni ora.",
	},
	["cls.warrior.muse.w28.steel.030"] = {
		"Conta quanto in fretta l'arma arriva in mano. Al fianco è rapida e scomoda nelle lunghe camminate; sulla schiena è comoda e un attimo più lenta. Ogni modo di portarla è una scommessa.",
		"L'arma più bella del mondo non serve a niente se è legata dove non arrivo in tempo.",
	},
	["cls.warrior.muse.w28.steel.031"] = {
		"Un'ascia morde a fondo e a volte vorrebbe restare dov'è. Il trucco è la piccola torsione all'uscita, che nessuno sa spiegare a parole.",
		"Le asce sono sincere su ciò che vogliono: entrare, e poi, con un po' di persuasione, uscire.",
	},
	["cls.warrior.muse.w28.steel.032"] = {
		"Contro qualcosa in armatura pesante, il filo scivola e una testa pesante no. Le ammaccature viaggiano verso l'interno.",
		"Il filo discute con l'armatura. Mazze e martelli la ignorano e parlano direttamente con chi c'è dentro.",
	},
	["cls.warrior.muse.w28.steel.033"] = {
		"Eccoti. Il peso di sempre. Bene.",
		"Calma, adesso. Io e te abbiamo del lavoro in arrivo.",
	},
	["cls.warrior.muse.w28.steel.034"] = {
		"Quando sono da {g:solo|sola}, la grossa arma a due mani ha senso: chiudere in fretta e lasciare al nemico meno tempo per farmi male. Con qualcuno da proteggere, una targa al braccio comincia a sembrare più saggia.",
		"L'arma che scelgo dipende da chi ho alle spalle. Nessuno: qualcosa di pesante. Qualcuno: qualcosa dietro cui possa ripararsi.",
	},
	["cls.warrior.muse.w28.steel.035"] = {
		"stende un velo sottile d'olio sull'acciaio con due dita, poi lo toglie quasi tutto, che a quanto pare è proprio lo scopo.",
		"lucida con uno straccio una macchia opaca sull'acciaio finché non è uguale al resto, poi, stranamente {g:contento|contenta}, lucida anche il resto.",
	},
	["cls.warrior.muse.w28.steel.036"] = {
		"Un filo affilato troppo fino si scheggia alla prima fibbia che incontra. Per questo lavoro lo voglio abbastanza tagliente, e robusto prima ancora che tagliente.",
		"Il filo di rasoio è roba da barbieri. Un filo da battaglia vuole un po' più di sostanza dietro.",
		"Affilato va bene. Affilato e fragile è una bugia raccontata da un bel filo.",
	},
	["cls.warrior.muse.w28.steel.037"] = {
		"Il mercante giurava che questa mi avrebbe cambiato la vita. Di sicuro mi ha cambiato la borsa.",
		"L'acciaio migliore aiuta. Aiuta molto meno dell'esercizio, e costa molto di più.",
		"Un'arma migliore alza il soffitto. È l'esercizio che mi ci porta vicino.",
	},
	["cls.warrior.muse.w28.steel.038"] = {
		"Vendere un'arma vecchia per qualche moneta mi sembra sempre sbagliato. Mi ha tenuto in vita per un bel pezzo, e adesso è spicciolame sul banco.",
		"Ogni arma che supero finisce da un mercante o su una rastrelliera da qualche parte. Un po' come lasciare un amico a un incrocio.",
	},
	["cls.warrior.muse.w28.steel.039"] = {
		"Attraverso una buona asta sento cosa ho colpito: la cedevolezza del cuoio, il contraccolpo dell'osso, l'arresto secco della pietra. L'arma fa rapporto.",
		"L'acciaio racconta tutto alle mani. Dove ha morso, dove è scivolato, se colpire di nuovo nello stesso punto.",
	},
	["cls.warrior.muse.w28.steel.040"] = {
		"posa l'arma a portata di mano, con l'impugnatura rivolta verso di sé, e solo allora lascia scendere le spalle.",
		"appoggia l'arma alla prima cosa solida che trova, si allontana, poi torna indietro a girarne l'impugnatura verso di sé.",
	},
	["cls.warrior.muse.w28.steel.041"] = {
		"Gli istruttori dicono di tenere l'arma come un uccellino vivo: abbastanza stretta perché non voli via, abbastanza morbida da non soffocarlo. Si stringe solo quando il colpo arriva.",
		"Una presa a nocche bianche stanca l'avambraccio in pochi minuti e rallenta ogni rotazione. Dita morbide, salde alla fine del colpo. Ci ho messo un'eternità a crederci.",
		"Mani morbide, mani svelte. La stretta arriva per ultima, proprio al momento dell'impatto.",
	},
	["cls.warrior.muse.w28.steel.042"] = {
		"Ti è venuto un gioco nell'innesto. Ne parliamo dopo, con un martello.",
		"Non guardarmi così. La ruggine è stata un'idea tua.",
	},
	["cls.warrior.muse.w28.steel.043"] = {
		"Certe armi riesco a sollevarle ma non ancora a usarle. La differenza sta in qualche centinaio di colpi onesti, e non ci sono scorciatoie.",
		"Sollevare un'arma e combatterci sono due imprese diverse. La seconda arriva dopo, e senza far rumore.",
	},
	["cls.warrior.muse.w28.steel.044"] = {
		"L'arma non serve solo a colpire. Metà del suo lavoro è deviare ciò che arriva: l'asta di traverso sull'avambraccio, il piatto del filo, la guardia che intercetta un fendente.",
		"Ci si dimentica che anche l'arma difende. Una buona arma sta tra me e il male tanto spesso quanto si allunga verso l'altro.",
	},
	["cls.warrior.muse.w28.steel.045"] = {
		"infila la punta di un coltellino nella giuntura tra la testa e l'asta, cavando fuori sporcizia che lì non ha alcun diritto di stare.",
		"pulisce l'acciaio con lunghe passate dall'impugnatura alla punta, mai al contrario, come se ci fosse una regola precisa.",
	},
	["cls.warrior.muse.w28.steel.046"] = {
		"Non amo l'arma. La rispetto, come si rispetta l'orlo di un dirupo: fa esattamente quello che è, e mai nient'altro.",
		"All'acciaio non importa chi lo impugna. Per questo deve impugnarlo qualcuno a cui importa.",
	},
	["cls.warrior.muse.w28.steel.047"] = {
		"Cosa sia un'arma a due mani dipende da chi la impugna. Quello che un guerriero mena come un bastone da passeggio, un altro deve sostenerlo con tutto il corpo.",
		"La taglia cambia tutto di un'arma tranne il filo. Al filo non importa chi è alto.",
	},
	["cls.warrior.muse.w28.steel.048"] = {
		"Pulita, asciutta, oliata, nel fodero. Ogni volta, senza eccezioni.",
		"Pulirla, asciugarla, oliarla. Poi, e solo poi, ci si può sedere.",
	},
	["cls.warrior.muse.w28.steel.049"] = {
		"Un fodero umido arrugginisce dall'interno anche un filo pulito. Preferisco portare l'arma nuda piuttosto che infilarla nel cuoio bagnato.",
		"Il fodero riceve meno cure dell'acciaio, e non dovrebbe. La polvere nell'imboccatura graffia il filo ogni volta che estraggo.",
	},
	["cls.warrior.muse.w28.steel.050"] = {
		"Ogni arma è la scelta sbagliata contro qualcosa. Il trucco è portare quella che sbaglia meno spesso.",
		"L'arma perfetta non esiste: esiste quella che delude meno spesso nei posti dove vado io.",
		"Non porto l'arma migliore. Porto quella che mi tradisce più di rado.",
	},
	["cls.warrior.muse.w28.steel.051"] = {
		"Le incisioni aggiungono peso e nient'altro. Lasciala liscia.",
		"Se ha le gemme sul pomo, è roba da appendere al muro. A me ne serve una a cui aggrapparmi.",
	},
	["cls.warrior.muse.w28.steel.052"] = {
		"Troppo vicino per caricare il colpo, restano il pomo, l'asta, il bordo della guardia. Ogni parte di un'arma è un'arma, quando la distanza si accorcia.",
		"Un'arma non ha una sola parte che lavora. Quando la testa non ha spazio, il calcio dell'asta si ricorda a cosa serve.",
	},
	["cls.warrior.muse.w28.steel.053"] = {
		"Certi guerrieri continuano a portare un'arma molto dopo che ne sono arrivate di migliori, per ragioni che non spiegano mai. Li capisco più di quanto ammetta.",
		"In ogni locanda c'è qualcuno con un'arma vecchia e superata da cui non vuole separarsi. Nessuno chiede. Tutti sanno.",
	},
	["cls.warrior.muse.w28.tauren.001"] = {
		"Un tauren non ha bisogno di affrettarsi. Quando qualcosa di quella stazza finalmente si muove, è già troppo tardi per trovarsi in mezzo.",
		"I guerrieri insegnano la pazienza prima della forza. La forza ce l'abbiamo dalla nascita; la pazienza è ciò che le impedisce di rompere tutto.",
		"La fretta è roba da creature piccole. Un tauren arriva quando arriva, e poi resta.",
	},
	["cls.warrior.muse.w28.tauren.002"] = {
		"La Madre Terra ha dato la vita a tutto ciò che combatto. Non dimentico mai di ringraziarla per quello che mi tocca togliere.",
		"Ogni creatura che abbatto è appartenuta prima alla Madre Terra. Lo dico sottovoce, ogni volta, anche quando era qualcosa che mi voleva {g:morto|morta}.",
		"Sono gli sciamani a parlare alla Madre Terra per la tribù. Io cerco solo di essere qualcuno di cui lei non debba vergognarsi.",
	},
	["cls.warrior.muse.w28.tauren.003"] = {
		"Per generazioni i centauri hanno cacciato i tauren da una pianura arida all'altra. Ogni tauren che combatte si porta dentro quella fuga, e non vuole più fuggire.",
		"I centauri tenevano le tribù in movimento, senza mai lasciarle fermarsi. Ora c'è Mulgore, e il primo dovere di chi combatte è che nessuno ci scacci da lì.",
	},
	["cls.warrior.muse.w28.tauren.004"] = {
		"Dicono che Cairne Bloodhoof sia stato un grande guerriero molto prima di diventare capo. Si porta ancora come chi preferirebbe non combattere, e potrebbe.",
		"Il Gran Capo Cairne ha dato alle tribù una casa e un alleato nel Capoguerra. Io combatto perché la sua parola non si riveli mai avventata.",
		"Cairne ha combattuto i centauri per gran parte di una vita lunghissima, e parla ancora di pace per prima cosa. È così che vorrei diventare.",
	},
	["cls.warrior.muse.w28.tauren.005"] = {
		"abbassa le corna per abitudine, anche se sopra non pende niente, e si raddrizza con un leggero sbuffo.",
		"sposta il suo grande peso da uno zoccolo all'altro, lentamente, e il terreno sembra prenderne nota.",
	},
	["cls.warrior.muse.w28.tauren.006"] = {
		"Un guerriero tauren è prima di tutto un cacciatore. Si impara a rispettare ciò che si ha davanti prima di imparare a colpirlo.",
		"La caccia ha insegnato alle tribù tutto ciò che serve a chi combatte: pazienza, rispetto, e sapere quando fermarsi.",
		"Le tribù insegnano che il cacciatore ringrazia la bestia prima di scuoiarla. Chi combatte impara la stessa cortesia verso tutto ciò che vale la pena affrontare.",
	},
	["cls.warrior.muse.w28.tauren.007"] = {
		"Sì, sono {g:grosso|grossa}. No, non posso nascondermi dietro niente. È per questo che mi mettono davanti.",
		"Mi chiedono sempre se sia difficile essere così grandi. Solo sulle porte.",
	},
	["cls.warrior.muse.w28.tauren.008"] = {
		"I Grimtotem vogliono i tauren lontani dall'Orda, e alcuni si prenderebbero Thunder Bluff pur di ottenerlo. Chi combatte per le tribù, vicino a loro, dorme con un occhio aperto.",
		"I Grimtotem di Magatha sorridono a Thunder Bluff e affilano le armi altrove. Un tauren in armi impara a tenere d'occhio i sorrisi.",
	},
	["cls.warrior.muse.w28.tauren.009"] = {
		"si inginocchia un momento e posa una larga mano aperta a terra, come in ascolto, poi si rialza senza dire nulla.",
		"appoggia entrambe le mani sull'asta dell'arma, la testa china tra le corna, {g:quieto|quieta} come una pietra eretta.",
	},
	["cls.warrior.muse.w28.tauren.010"] = {
		"Quando un tauren batte lo zoccolo, la terra risponde. I giovani guerrieri imparano a mettere il peso di tutto il corpo in un solo zoccolo, e chi è vicino barcolla.",
		"Gli anziani insegnano un colpo di zoccolo che fa sobbalzare la terra. Io lo tengo per quando arrivano in troppi insieme.",
	},
	["cls.warrior.muse.w28.tauren.011"] = {
		"I tauren si stancano piano. Non è tanto forza, quanto testardaggine distribuita su un corpo molto grande.",
		"I tauren portano più degli altri e se ne lamentano meno. Gli anziani la chiamano resistenza. Io la chiamo essere troppo {g:orgoglioso|orgogliosa} per sedersi per {g:primo|prima}.",
		"Le altre razze si stancano. I tauren diventano solo più pesanti, e vanno avanti.",
	},
	["cls.warrior.muse.w28.tauren.012"] = {
		"Madre Terra, rendimi paziente. La forza ce l'ho già.",
		"Madre Terra, zoccoli saldi e un'ira lenta. Al resto ci penso io.",
	},
	["cls.warrior.muse.w28.tauren.013"] = {
		"Ogni tribù tauren tiene un elenco di nomi perduti per mano dei centauri. Non intendo aggiungere il mio: intendo chiudere l'elenco.",
		"I Kolkar fanno ancora razzie ai margini dei Barrens, si dice. Intanto un giovane guerriero impara a tener loro testa, come le tribù hanno sempre fatto.",
	},
	["cls.warrior.muse.w28.tauren.014"] = {
		"si strofina la base di un corno col palmo della mano, come si allevia un vecchio dolore.",
		"abbassa un poco la testa, corna in avanti, con un movimento lento a metà tra un inchino e un avvertimento.",
	},
	["cls.warrior.muse.w28.tauren.015"] = {
		"Thunder Bluff sorge su altipiani che nessun esercito scalerebbe facilmente. Eppure le tribù tengono guerrieri agli ascensori. I posti sicuri restano tali perché qualcuno li sorveglia.",
		"Mulgore è verde e tranquilla perché i guerrieri tauren la tengono così. L'erba non lo sa. Non ha bisogno di saperlo.",
		"Dalla cima di Thunder Bluff le tribù vedono arrivare i guai da molto lontano. Il compito di chi combatte è farsi trovare già lì ad aspettarli.",
	},
	["cls.warrior.muse.w28.tauren.016"] = {
		"Gli orchi hanno aiutato le tribù a raggiungere Mulgore quando i centauri incalzavano di più. Un tauren ripaga un aiuto così per tutta la vita.",
		"Quando la gente di Thrall si schierò con Cairne contro i centauri, le tribù ottennero più della terra. Ottennero una ragione per portare le armi lontano da casa.",
	},
	["cls.warrior.muse.w28.tauren.017"] = {
		"Le corna non sono per bellezza. Chiedilo a qualunque cosa mi sia stata troppo vicina, davanti.",
		"Nessun tauren resta mai del tutto senza armi. Ci sono sempre le corna.",
	},
	["cls.warrior.muse.w28.tauren.018"] = {
		"Quando un tauren cade, il corpo torna alla Madre Terra. Questo non mi fa paura. Mi fa paura cadere prima di aver finito il lavoro.",
		"Prima o poi la terra mi riprenderà; gli sciamani dicono che si riprende ogni cosa con dolcezza. Vorrei restituirle un corpo consumato, non uno giovane.",
	},
	["cls.warrior.muse.w28.tauren.019"] = {
		"raschia piano il terreno con uno zoccolo, avanti e indietro, come chi spiana un posto dove stare.",
		"pianta larghi entrambi gli zoccoli e resta così, immobile, paziente come un altopiano.",
	},
	["cls.warrior.muse.w28.tauren.020"] = {
		"Gli anziani dicono che nelle vecchie migrazioni i più forti camminavano in coda, perché nessuno dei più lenti restasse indietro. Io mi guardo ancora alle spalle prima di ogni altra cosa.",
		"Tra le tribù, una giornata si misura da chi è stato tenuto al sicuro, non da ciò che si è ucciso. Su questo, si dice, i guerrieri di una volta non transigevano.",
	},
	["cls.warrior.muse.w28.tauren.021"] = {
		"La gente fissa sempre prima la stazza. Quando gli occhi arrivano all'arma, fissare è l'ultimo dei loro problemi.",
		"La gente piccola mi guarda dal basso sempre con la stessa faccia. Poi nota l'arma, e la faccia cambia.",
	},
	["cls.warrior.muse.w28.tauren.022"] = {
		"Un tempo le tribù camminavano accanto ai kodo per vite intere. Un tauren impara da loro come fa una cosa pesante ad andare avanti.",
		"Guarda un kodo maschio farsi strada in una mandria: niente fretta, niente dubbi, nessuna sosta. Gli anziani dicono che un tauren in armi dovrebbe muoversi allo stesso modo.",
	},
	["cls.warrior.muse.w28.tauren.023"] = {
		"cala a terra la sua grande mole con la cura lenta di qualcosa di molto pesante, e l'equipaggiamento si assesta con un lungo cigolio.",
		"sbuffa piano dalle larghe narici e scuote una volta la criniera, come un kodo che si scrolla di dosso le mosche.",
	},
	["cls.warrior.muse.w28.troll.001"] = {
		"I Darkspear erano stati cacciati, braccati di isola in isola, quasi finiti. Thrall ci ha tirati fuori da lì. Un troll non dimentica un debito così.",
		"Sen'jin è morto perché la tribù potesse arrivare a Durotar. Ogni Darkspear che combatte per l'Orda tiene viva la sua ultima speranza.",
		"Quando gli orchi sbarcarono, eravamo pochi e braccati. Pochi lo siamo ancora. Ma non più braccati, e per questo vale la pena combattere.",
	},
	["cls.warrior.muse.w28.troll.002"] = {
		"I berserker Darkspear combattono con una gioia che le altre razze trovano inquietante. Sto ancora imparando quanta lasciarne uscire.",
		"Quando lo scontro si scalda, in un troll sale una risata. I berserker della tribù la lasciano andare. Io ci tengo sopra una mano.",
		"La risata del berserker spaventa i nemici più di qualunque arma. Ha anche sepolto parecchi troll che non riuscivano più a smettere di ridere.",
	},
	["cls.warrior.muse.w28.troll.003"] = {
		"distende un lungo braccio in tutta la sua lunghezza e ruota piano il polso, come per controllare fin dove arriva la portata.",
		"siede {g:curvo|curva}, i lunghi avambracci sulle ginocchia, le zanne che catturano un po' della luce che c'è.",
	},
	["cls.warrior.muse.w28.troll.004"] = {
		"La carne di un troll si richiude più in fretta di quasi ogni altra. Gli anziani la chiamano un dono. Io la tratto come un prestito, e cerco di non chiederlo troppo spesso.",
		"Un taglio che terrebbe un umano a letto per una settimana, io ci cammino sopra in un giorno. Non vuol dire che mi piaccia farmi tagliare.",
	},
	["cls.warrior.muse.w28.troll.005"] = {
		"Zanne e un bel sorriso. Metà della discussione è chiusa prima che l'arma si alzi.",
		"Il trucco, con le zanne, è sorridere ben largo. Quasi tutto decide di trovarsi altrove.",
	},
	["cls.warrior.muse.w28.troll.006"] = {
		"Gli anziani dicono che i loa rispettano il troll che prima di uno scontro non chiede niente, e dopo chiede solo per i morti. Io cerco di essere quel troll.",
		"I loa guardano chi combatte, dicono gli anziani. Io non mi esibisco per loro. Cerco solo di non annoiarli.",
		"Qualunque loa stia guardando, che veda un troll che non scappa. È l'unica offerta che so fare.",
	},
	["cls.warrior.muse.w28.troll.007"] = {
		"I cacciatori d'ombre trattano con spiriti e malocchi. Lo lascio a loro. La mia parte del lavoro della tribù è più semplice: stare davanti e colpire.",
		"Il vudù è affare degli stregoni. L'affare di chi combatte è quello che esce dal fumo quando loro hanno finito.",
	},
	["cls.warrior.muse.w28.troll.008"] = {
		"Un tempo i troll governavano imperi, dicono gli anziani, con città di pietra nella giungla. Ora i Darkspear hanno qualche capanna e un patto con l'Orda. Io preferisco il patto.",
		"I grandi imperi dei troll sono caduti tanto tempo fa. Quel che resta del loro orgoglio, in noi, io lo metto nell'arma invece che nelle vecchie pietre.",
	},
	["cls.warrior.muse.w28.troll.009"] = {
		"Anche i Bloodscalp e gli Skullsplitter sono troll. Quando li combatto, combatto ciò che i Darkspear sarebbero potuti diventare.",
		"Non tutti i troll hanno preso la mano che il Capoguerra tendeva. Alcuni prendono ancora scalpi per dèi assetati di sangue. Affrontarli è come guardarsi in uno specchio incrinato.",
		"Stesse zanne, stessa portata, altri dèi. È tutto quel che mi separa dai troll che combatto, e non è poco.",
	},
	["cls.warrior.muse.w28.troll.010"] = {
		"Braccia così lunghe, e la gente si ferma ancora appena dentro la portata. Ho smesso di avvisarli.",
		"Tutti sbagliano a calcolare fin dove arriva un troll. Potrei dirglielo. Ma dove sarebbe il divertimento?",
	},
	["cls.warrior.muse.w28.troll.011"] = {
		"Vol'jin guida i Darkspear con la testa fredda e la memoria lunga. Io cerco di combattere allo stesso modo: con calma, senza mai dimenticare una faccia.",
		"Vol'jin non ha mai voluto che i troll fossero le bestie da guerra di qualcuno. Quando combatto, combatto da troll che l'ha scelto.",
		"Vol'jin ascolta prima di parlare, e colpisce dopo l'una e l'altra cosa. Non è un cattivo ordine nemmeno per chi combatte.",
	},
	["cls.warrior.muse.w28.troll.012"] = {
		"si accovaccia, immobile, il peso sulle punte dei piedi, come un troll in agguato, e si rialza solo quando il momento è passato.",
		"si cala in un accovacciamento profondo e sciolto che poche altre razze sembrano trovare comodo, e ci resta senza la minima fatica.",
	},
	["cls.warrior.muse.w28.troll.013"] = {
		"La tribù vive oltre l'acqua, a Sen'jin, con gli occhi fissi sulle Echo Isles. Un giorno le isole saranno di nuovo nostre, e pulite. Fino ad allora, mi alleno.",
		"Da Sen'jin le Echo Isles sembrano così vicine da arrivarci a guado. Per ora qualcosa di oscuro le tiene. Chi combatte per la tribù non lo dimentica.",
	},
	["cls.warrior.muse.w28.troll.014"] = {
		"La pelle dei troll si richiude in fretta. I rancori dei troll no.",
		"Un troll perdona una ferita in un giorno e un'offesa mai. Un accordo ragionevole.",
	},
	["cls.warrior.muse.w28.troll.015"] = {
		"fa ruotare piano il lungo collo, le zanne che disegnano un mezzo cerchio, finché qualcosa lungo la schiena non si assesta.",
		"allarga le lunghe dita di una mano, aperte come una rete da pesca, e le richiude.",
	},
	["cls.warrior.muse.w28.troll.016"] = {
		"I Darkspear sono così pochi che ognuno di noi che cade lascia un vuoto che la tribù sente. Per questo combatto con attenzione, non per paura.",
		"Una tribù grande può permettersi di perdere guerrieri. La nostra no. Così i rischi li prendo come si spendono le ultime monete della borsa: con giudizio.",
		"Ogni guerriero Darkspear è una zanna che alla tribù non ricresce. Ci penso prima di ogni idea sconsiderata.",
	},
	["cls.warrior.muse.w28.troll.017"] = {
		"La strega del mare cacciò la tribù dalle sue isole con naga, murloc e cose peggiori, raccontano gli anziani. Da allora, niente sulla terraferma è sembrato altrettanto spaventoso.",
		"Un troll cresciuto coi racconti sulla strega del mare non si spaventa facilmente all'asciutto. Gli orrori veri stanno nell'acqua.",
	},
	["cls.warrior.muse.w28.troll.018"] = {
		"I Darkspear non si inginocchiano. Né ai padroni, né agli dèi del sangue, né a niente che tenga in mano una frusta.",
		"Nessun troll della mia tribù piega il ginocchio davanti a un dio del sangue. Stiamo in piedi, e combattiamo chi ci ordina di inginocchiarci.",
	},
	["cls.warrior.muse.w28.troll.019"] = {
		"per una volta si raddrizza in tutta la statura, sciogliendo la solita curva dei troll, e sembra {g:sorpreso|sorpresa} dalla vista.",
		"esce piano dalla curva, una vertebra dopo l'altra, e guarda ogni cosa dall'alto di una statura che pochi raggiungono.",
	},
	["cls.warrior.muse.w28.troll.020"] = {
		"La tribù dice che lo spirito di un guerriero cammina fino al loa dei morti. Spero che il mio ci arrivi con una bella storia e tutte e due le zanne.",
		"Quando un Darkspear cade, raccontano gli anziani, la tribù lo accompagna col canto. A me ne basterebbe uno breve. Per quelli lunghi non ho mai avuto pazienza.",
	},
	["cls.warrior.muse.w28.troll.021"] = {
		"Guarire in fretta ha il suo lato negativo. Quando ho trovato le bende, non c'è più niente da fasciare.",
		"Le ferite dei troll si chiudono così in fretta che dopo nessuno crede al racconto. Nessun segno, nessuna prova.",
	},
	["cls.warrior.muse.w28.troll.022"] = {
		"molleggia leggero sulle punte dei piedi, le lunghe braccia sciolte e penzoloni, come se uno scontro fosse una danza che qualcuno ha dimenticato di cominciare.",
		"canticchia tra i denti un motivo basso e ondeggiante e lo segue battendo un grosso piede a due dita, senza fretta.",
	},
	["cls.warrior.muse.w28.troll.023"] = {
		"ripiega il lungo corpo finché il mento quasi non poggia sulle ginocchia, e guarda il mondo da lì, gli occhi socchiusi.",
		"annusa l'aria a brevi colpi decisi, la testa inclinata, come un cacciatore della tribù che legge ciò che ha intorno.",
	},
	["cls.warrior.muse.w28.weary.001"] = {
		"si siede in tre tappe prudenti, e l'armatura protesta a ognuna.",
		"si mette a sedere come si scarica un carro: piano, un pezzo alla volta, con qualche brontolio.",
		"si siede per terra con il rumore di un sacco di attrezzi appoggiato al suolo.",
	},
	["cls.warrior.muse.w28.weary.002"] = {
		"Mettersi giù è facile. È rialzarsi che va negoziato, giuntura per giuntura, e le anche trattano duro.",
		"Sedersi in armatura è una decisione. Rialzarsi è un trattato di pace.",
		"Giù: una mossa. Di nuovo in piedi: una breve campagna militare.",
	},
	["cls.warrior.muse.w28.weary.003"] = {
		"si sfila uno stivale, muove le dita dei piedi e chiude gli occhi, {g:sollevato|sollevata}.",
		"si toglie gli stivali uno alla volta e appoggia entrambi i piedi a terra con un suono lungo e basso.",
	},
	["cls.warrior.muse.w28.weary.004"] = {
		"Il dolore non arriva mai lo stesso giorno. È educato: aspetta che abbia un momento libero.",
		"L'indolenzimento sta alla larga finché ho da fare. È quando mi fermo che viene a sedersi accanto a me.",
		"Il male sa aspettare. Mi lascia finire, poi chiede di parlarmi.",
	},
	["cls.warrior.muse.w28.weary.005"] = {
		"Il giorno dopo uno scontro lungo si presentano a rapporto muscoli che non sapevo di avere. Uno sul fianco sinistro, sotto le costole, ha parecchio da dire.",
		"Ogni scontro duro mi presenta un dolore nuovo in un punto strano: sotto la scapola, dietro un ginocchio, nell'arco di un piede.",
		"Ogni scontro lungo mi insegna un pezzo nuovo della mia anatomia, quasi sempre a forza di lamentele.",
	},
	["cls.warrior.muse.w28.weary.006"] = {
		"si mette le mani sui fianchi e si piega all'indietro finché qualcosa in fondo alla schiena risponde con uno scatto.",
		"punta un pugno alla base della spina dorsale e si inarca, piano, finché lì dentro qualcosa cede.",
		"si inarca all'indietro sui pugni, a occhi chiusi, finché la schiena non accetta di raddrizzarsi.",
	},
	["cls.warrior.muse.w28.weary.007"] = {
		"C'è da mangiare? Da qualche parte c'è sempre. Indicami dove.",
		"Qualunque cosa ci sia in pentola, per me doppia porzione.",
	},
	["cls.warrior.muse.w28.weary.008"] = {
		"mangia con calma e metodo, senza badare minimamente alle briciole di pane che si accumulano sull'armatura.",
		"dà fondo a un tozzo di pane come fosse un compito assegnato da un istruttore: senza fretta, senza fermarsi.",
	},
	["cls.warrior.muse.w28.weary.009"] = {
		"Il cibo da stanchi è il migliore. Lo stufato più semplice, dopo uno scontro lungo, sa di banchetto.",
		"{g:Sfinito|Sfinita}, ho mangiato cose che da {g:riposato|riposata} avrei rifiutato, e ho pure ringraziato chi le aveva cucinate.",
	},
	["cls.warrior.muse.w28.weary.010"] = {
		"si appisola un istante dov'è {g:seduto|seduta}, il mento che cala, poi si raddrizza di scatto con la mano già tesa verso l'arma.",
		"sonnecchia stando {g:seduto|seduta} e si sveglia a un rumore minimo, la mano a metà strada verso l'impugnatura prima ancora di aprire gli occhi.",
	},
	["cls.warrior.muse.w28.weary.011"] = {
		"In questo mestiere il sonno arriva a pezzi. Ho imparato a prendermi quello che c'è senza chiedere il resto.",
		"Dormo come una sentinella: a tratti, con un orecchio sempre mezzo sveglio.",
	},
	["cls.warrior.muse.w28.weary.012"] = {
		"Mi fa male tutto, ma con grande ordine. Da sinistra a destra, dall'alto in basso.",
		"Mi duole tutto, in rigoroso ordine alfabetico.",
		"I dolori ci sono tutti, ma fanno a turno, il che è gentile da parte loro.",
	},
	["cls.warrior.muse.w28.weary.013"] = {
		"Non è lo scontro a stancarmi. È la strada per arrivarci e quella per andarmene, e l'attesa nel mezzo.",
		"Dieci minuti di colpi, due ore di marcia per arrivarci. Indovina quale delle due si ricordano le gambe.",
		"Non sono mai le botte. È trascinare tutto questo ferro fino al posto dove le botte si danno.",
	},
	["cls.warrior.muse.w28.weary.014"] = {
		"La stanchezza mente. Dice sbrigati, chiudila in fretta, la prossima andrà meglio. È lì che arrivano gli errori.",
		"La versione sfinita di me vuole che tutto finisca in fretta. Ho imparato a non darle retta.",
		"Quando sono allo stremo, la testa comincia a propormi scorciatoie. Sono tutte trappole.",
	},
	["cls.warrior.muse.w28.weary.015"] = {
		"Sento esattamente quanto ho perso dall'inizio: la guardia torna su con un attimo di ritardo, i piedi un passo dietro al pensiero.",
		"Verso la fine di una lunga giornata il corpo risponde come un messaggero che si è fermato a bere lungo la strada.",
	},
	["cls.warrior.muse.w28.weary.016"] = {
		"Sedersi è una trappola. Se resto giù troppo, la rigidità fa presa come malta. Meglio camminare un poco prima, anche se ogni parte di me reclama il suolo.",
		"Se mi fermo di colpo, le giunture si bloccano. Continuo a muovermi per un po', piano, posando il corpo come un carico calato a terra.",
	},
	["cls.warrior.muse.w28.weary.017"] = {
		"I primi passi dopo una sosta sono i peggiori. Ginocchia come cancelli che nessuno apre da una stagione.",
		"Rimettersi in moto: dieci passi di scricchiolii, poi il corpo si ricorda a cosa serve.",
		"In piedi, e tutto cigola. I primi cento passi sono un pedaggio che il corpo riscuote.",
	},
	["cls.warrior.muse.w28.weary.018"] = {
		"ruota una caviglia, poi l'altra, lentamente, ascoltandole entrambe con la fronte aggrottata.",
		"fa girare ciascun piede in un cerchio prudente, come si prova una ruota prima di un lungo viaggio.",
	},
	["cls.warrior.muse.w28.weary.019"] = {
		"si massaggia i segni rossi che le cinghie dell'armatura hanno lasciato sui polsi, poi quelli sulle spalle.",
		"allenta una cinghia dell'armatura per la prima volta da ore e si lascia sfuggire un piccolo gemito privato per il segno che ha lasciato.",
	},
	["cls.warrior.muse.w28.weary.020"] = {
		"Cinque minuti. Poi torno a combattere. Adesso sono un mobile.",
		"Lasciami qui un momento. Ormai faccio parte del paesaggio.",
	},
	["cls.warrior.muse.w28.weary.021"] = {
		"si stende sulla schiena a braccia larghe e per un lungo momento non si muove affatto.",
		"si sdraia in tutta la sua lunghezza per terra, armatura compresa, e fissa il vuoto sopra di sé.",
		"si allunga per terra e, per una volta, lascia che il suolo regga tutto il peso.",
	},
	["cls.warrior.muse.w28.weary.022"] = {
		"si appoggia alla prima cosa solida a portata e lascia che gli occhi si socchiudano.",
		"trova qualcosa di robusto su cui puntellare una spalla e ci si abbandona contro, con gli occhi pesanti.",
	},
	["cls.warrior.muse.w28.weary.023"] = {
		"affonda un pollice in un nodo del polpaccio, con una smorfia, e insiste finché non si scioglie.",
		"impasta con tutte e due le mani un polpaccio contratto, la mascella serrata, come se {g:gli|le} dovesse dei soldi.",
		"lavora un nodo ostinato in una gamba col palmo della mano, con lentezza e senza pietà.",
	},
	["cls.warrior.muse.w28.weary.024"] = {
		"I dolori hanno un orario. Prima le mani, poi la schiena bassa, e per ultimi quelli vecchi, che avevo dimenticato di avere.",
		"Il dolore ha un suo cerimoniale: bruciano prima i tagli freschi, poi si svegliano i lividi, e quelli antichi arrivano per ultimi, come parenti lontani.",
	},
	["cls.warrior.muse.w28.weary.025"] = {
		"Da {g:stanco|stanca}, la furia arriva più lenta. C'è meno, dentro di me, da accendere.",
		"Nei giorni di stanchezza il calore ci mette di più a prendere, come la legna umida.",
	},
	["cls.warrior.muse.w28.weary.026"] = {
		"Le mani che tremano dopo uno scontro non tremano mai sull'arma. Se lo tengono per il bicchiere, dove lo vedono tutti.",
		"Le mani restano salde nel peggio, poi tremano sollevando una tazza d'acqua. Hanno il senso dell'umorismo.",
		"Mano salda sull'arma, mano tremula sul cucchiaio: il corpo ha priorità strane.",
	},
	["cls.warrior.muse.w28.weary.027"] = {
		"Dopo uno scontro rumoroso le orecchie mi fischiano per un po', una nota sottile e acuta che svanisce come quella di una campana.",
		"Dopo i cozzi peggiori ho un sibilo nelle orecchie. Aspetto che passi: alla fine se ne va sempre.",
	},
	["cls.warrior.muse.w28.weary.028"] = {
		"La stanchezza in me ha un suono: l'armatura smette di tintinnare e comincia a sferragliare.",
		"Lo sento quando sono {g:sfinito|sfinita}: il passo da marcia diventa strascicato.",
	},
	["cls.warrior.muse.w28.weary.029"] = {
		"Prima l'acqua, poi il cibo, poi sedersi, poi tutto il resto. Sbaglio l'ordine e per un'ora non servo a niente.",
		"L'ordine conta: bere, mangiare, sedersi. Se comincio dal sedermi, per le altre due non mi rialzo più.",
	},
	["cls.warrior.muse.w28.weary.030"] = {
		"Il mio corpo non è ancora al passo col mestiere. Mi fanno male cose che, a sentire gli istruttori, prima o poi smetteranno.",
		"Tutto fa ancora male come stivali nuovi che stringono. Mi promettono che col tempo si allarga.",
	},
	["cls.warrior.muse.w28.weary.031"] = {
		"Dopo tanti scontri il corpo non si stanca di meno. Si lamenta con una voce sopra cui ho imparato a parlare.",
		"Esperienza, la chiamano. Vuol dire che so esattamente quali dolori mentono.",
	},
	["cls.warrior.muse.w28.weary.032"] = {
		"Non è pigrizia. È risparmio. C'è una differenza, e mi manca l'energia per spiegarla.",
		"Non sto oziando. Mi preparo. Solo che, da fuori, somiglia molto allo stare sdraiati.",
	},
	["cls.warrior.muse.w28.weary.033"] = {
		"Anche riposare è un'abilità. I bravi combattenti sanno riposare ovunque, in fretta, come altri bevono un sorso d'acqua.",
		"Sto imparando a riposare come ho imparato a stare in guardia: apposta, in fretta, senza storie.",
		"Riposare in fretta, riposare ovunque. Un esercizio che nessuno insegna e che serve a tutti.",
	},
	["cls.warrior.muse.w28.weary.034"] = {
		"allunga le braccia sopra la testa finché le giunture scoppiettano come legnetti, poi le lascia ricadere.",
		"si stira verso l'alto, dita intrecciate, e tiene la posizione finché tutto il corpo non emette uno scricchiolio lungo e riconoscente.",
	},
	["cls.warrior.muse.w28.weary.035"] = {
		"Esiste una stanchezza oltre la stanchezza, in cui le braccia sembrano prese in prestito. Ormai la conosco abbastanza da fermarmi prima.",
		"Oltre un certo punto le membra sembrano di un estraneo che mi sta facendo un favore. È lì che bisogna sedersi.",
	},
	["cls.warrior.muse.w28.weary.036"] = {
		"Le gambe pesanti alla fine di una lunga strada sono una forma di onestà. Mi dicono esattamente quanto ho camminato.",
		"Solo le gambe tengono il conto preciso della strada. Nell'ultimo tratto lo recitano ad alta voce.",
	},
	["cls.warrior.muse.w28.weary.037"] = {
		"Quando sono così {g:stanco|stanca} faccio gli errori piccoli: una cinghia lasciata lenta, un passo misurato male. Di rado sono i grandi scontri ad ammazzare un guerriero. Sono quelli piccoli, affrontati da stanchi.",
		"La fatica non si annuncia. Si nasconde negli sbagli minuti: il piede sbagliato, la guardia un dito più bassa. È così che cadono quelli sfiniti.",
	},
	["cls.warrior.muse.w28.weary.038"] = {
		"sbadiglia così forte che la mascella scrocchia, e si guarda attorno come a sfidare chiunque a commentare.",
		"prova a soffocare uno sbadiglio, fallisce del tutto e ci si arrende di buon grado.",
	},
	["cls.warrior.muse.w28.weary.039"] = {
		"Con tutti questi dolori divento più paziente con le scale, con le porte, con chiunque sia lento. Il dolore insegna una certa comprensione.",
		"Quando ho male così, smetto di mettere fretta agli altri. Ognuno porta qualcosa; io il mio, adesso, lo sento.",
	},
	["cls.warrior.muse.w28.weary.040"] = {
		"Se qualcuno mi cerca, sono qui, a rimettermi insieme con molta calma.",
		"Non fateci caso, ai rumori. Sono io che mi sto dispiegando.",
	},
	["cls.warrior.muse.w28.weary.041"] = {
		"Pancia piena e un momento di quiete mi sconfiggono più in fretta di qualunque nemico. Mi sono {g:addormentato|addormentata} a metà frase.",
		"Dammi da mangiare e fammi sedere, e sono {g:battuto|battuta}. Nessun nemico c'è mai riuscito con tanta pulizia.",
	},
	["cls.warrior.muse.w28.weary.042"] = {
		"Certi scontri arrivano quando sono già {g:svuotato|svuotata}. Sono quelli che mi mostrano cosa resta in fondo al barile.",
		"Da {g:fresco|fresca} chiunque combatte bene. Da {g:stanco|stanca} scopro di che pasta sono {g:fatto|fatta}.",
	},
	["cls.warrior.muse.w28.weary.043"] = {
		"beve a lungo dell'acqua e resta un po' così, la tazza vuota tra le mani.",
		"svuota un otre d'acqua a lunghe sorsate e poi resta a fissarlo senza dire niente.",
	},
	["cls.warrior.muse.w28.weary.044"] = {
		"Il corpo lento ha una sua saggezza. Non mi lascia correre dove basta camminare.",
		"Da {g:stanco|stanca} non spreco niente: né un passo in più, né un fronzolo. Certi giorni combatto meglio proprio quando non mi resta niente da sfoggiare.",
	},
	["cls.warrior.battle.w31.cry.001"] = {
		"Raaagh! Scusa. Esce da solo, che io lo voglia o no.",
		"Hraaah! Perdona il chiasso. È compreso nel servizio.",
	},
	["cls.warrior.battle.w31.cry.002"] = {
		"Niente parole, scusa. Ci mettono troppo, e tanto non ascolti.",
		"Hraaah! È tutto quello che avrai. Le parole sono per dopo, davanti a un boccale.",
	},
	["cls.warrior.battle.w31.cry.003"] = {
		"lancia un grido che si incrina a metà, e avanza lo stesso, come se la crepa ne facesse parte.",
		"urla, la voce si spezza a metà, e i piedi non se ne curano.",
	},
	["cls.warrior.battle.w31.cry.004"] = {
		"C'è chi grida come se cantasse. Io sembro una porta presa a calci. Pazienza.",
		"Certi guerrieri urlano come in un coro. Io sembro un armadio che rotola giù per le scale.",
	},
	["cls.warrior.battle.w31.cry.005"] = {
		"Haaa! Questo non l'ho mai provato. Si sente, vero?",
		"Yaaargh! Non il migliore. Mi scaldo strada facendo.",
	},
	["cls.warrior.battle.w31.cry.006"] = {
		"I maestri dicono che il grido serve alla pancia, non al nemico: stringe tutto ciò che deve reggere.",
		"Grida dalla pancia, insegnano nei cortili. Ti chiude il busto come una fibbia.",
	},
	["cls.warrior.battle.w31.cry.007"] = {
		"fa coincidere il grido con il primo colpo, e il nemico non capisce quale dei due l'abbia preso.",
		"urla e colpisce nello stesso istante: un unico suono.",
	},
	["cls.warrior.battle.w31.cry.008"] = {
		"Hah! Sotto!",
		"Hrrah! Sotto, allora! Sotto!",
		"Hop! Si entra!",
	},
	["cls.warrior.battle.w31.cry.009"] = {
		"I soldati di lungo corso dicono che gli eserciti gridano perché i paurosi possano nascondersi nel rumore. Funziona anche con un esercito di uno.",
		"Nel grido si possono riporre i nervi. C'è posto per una persona.",
	},
	["cls.warrior.battle.w31.cry.010"] = {
		"ruggisce, e lì vicino qualcosa di piccolo decide di trovarsi altrove.",
		"manda un urlo che fa scappare ogni piccola creatura a portata d'orecchio.",
	},
	["cls.warrior.battle.w31.cry.011"] = {
		"È l'unica cosa gratis del mestiere, il grido. Riparazioni, maestri, coti: la voce non costa niente.",
		"In questo lavoro tutto si paga, tranne l'urlo. Quindi urlo come si deve.",
	},
	["cls.warrior.battle.w31.cry.012"] = {
		"Basso, dal petto. Un grido acuto sa di paura, e il nemico la sente, la differenza.",
		"Tienilo basso. Gli urli acuti sembrano richieste d'aiuto.",
	},
	["cls.warrior.battle.w31.cry.013"] = {
		"Raaah! La voce me la farà pagare, dopo.",
		"Hrraaagh! Addio voce, per il resto della strada.",
		"Yaaah! Dopo questo, raucedine assicurata.",
	},
	["cls.warrior.battle.w31.cry.014"] = {
		"comincia una parola e la lascia sfaldarsi in un ruggito mentre esce.",
		"inizia a gridare qualcosa e a metà la parola diventa solo rumore.",
	},
	["cls.warrior.battle.w31.cry.015"] = {
		"Mai lo stesso grido due volte. Quel che esce è il suono che ha lo scontro, visto da dentro.",
		"Non è mai lo stesso suono. Lo sceglie lo scontro, non io.",
	},
	["cls.warrior.battle.w31.cry.016"] = {
		"Hyaaah! Resta lì e prenditela!",
		"Hraah! Non muoverti e incassa!",
		"Yaah! Non ti muovere, ci sono quasi!",
	},
	["cls.warrior.battle.w31.cry.017"] = {
		"lancia quel genere di grido senza parole che ogni combattente sembra conoscere senza che nessuno gliel'abbia insegnato.",
		"alza il grido senza parole che ogni guerriero, in ogni lingua, conosce.",
	},
	["cls.warrior.battle.w31.cry.018"] = {
		"Gridare non porta furia: la portano solo i colpi. Il grido è per tutto il resto di me.",
		"L'urlo non riempie la furia. Finisce nelle braccia.",
	},
	["cls.warrior.battle.w31.cry.019"] = {
		"Il primo briciolo di furia che entra esce subito, in forma di grido. Ne vale la pena.",
		"Prima furia guadagnata, prima furia spesa: tutta in voce.",
	},
	["cls.warrior.battle.w31.cry.020"] = {
		"spende la prima rabbia in un grido di battaglia, e le braccia sembrano farsi pesanti nel modo giusto.",
		"lancia il grido di battaglia, e le spalle si raddrizzano come se a ogni colpo in arrivo fosse stato aggiunto peso.",
		"urla, e il grido si posa nelle braccia come ferro.",
	},
	["cls.warrior.battle.w31.cry.021"] = {
		"Ecco il grido. Ora le braccia mi devono qualcosa.",
		"Gridato. Adesso vediamo le braccia saldare il conto.",
	},
	["cls.warrior.battle.w31.cry.022"] = {
		"La forza del grido dura un po', non per sempre. Grida presto, che vada allo scontro e non all'attesa.",
		"Grida all'inizio. Gridato tardi, metà del suo effetto va sprecata.",
	},
	["cls.warrior.battle.w31.cry.023"] = {
		"Stringetevi, tutti! Il grido arriva solo fin lì!",
		"Venite vicino, dove mi sentite! Laggiù non vi serve a niente!",
	},
	["cls.warrior.battle.w31.cry.024"] = {
		"grida, e qualcuno alle sue spalle sussulta e perde il filo di quel che stava mormorando.",
		"lancia il grido di battaglia, e almeno uno dei compagni fa un salto.",
	},
	["cls.warrior.battle.w31.cry.025"] = {
		"Il grido mette forza nelle braccia. Se c'è un mago là dietro, ci guadagna solo un mal di testa.",
		"Dà muscoli a chiunque lo senta. A chi lavora di formule resta il rumore.",
	},
	["cls.warrior.battle.w31.cry.026"] = {
		"Scusate per le orecchie. Alle braccia fa bene, giuro.",
		"Tappatevi pure le orecchie. Le braccia mi ringrazieranno.",
	},
	["cls.warrior.battle.w31.cry.027"] = {
		"dà un urlo breve e piatto, come un mandriano che chiama la mandria.",
		"grida una volta, senza calore, semplice come un traghettatore che chiama la prossima traversata.",
	},
	["cls.warrior.battle.w31.cry.028"] = {
		"Non decido più di gridare. La bocca si apre quando partono i piedi.",
		"A un certo punto il grido ha smesso di essere una scelta. Arriva col primo passo.",
	},
	["cls.warrior.battle.w31.cry.029"] = {
		"Ehi! Tu! Sì, proprio tu! Hrraaah!",
		"Ehi! Hrraah! Ecco, adesso mi guardi.",
	},
	["cls.warrior.battle.w31.cry.030"] = {
		"caccia un urlo che sorprende perfino chi l'ha lanciato, e approfitta della sorpresa.",
		"grida più forte del previsto, pare compiacersene, e si mette al lavoro.",
	},
	["cls.warrior.battle.w31.cry.031"] = {
		"Per un secondo sono solo rumore e niente buone maniere. Il mestiere lo concede, una volta a scontro.",
		"Solo mentre grido posso essere un animale. Poi si torna al mestiere.",
	},
	["cls.warrior.battle.w31.cry.032"] = {
		"Hraah! Tocca a te! Grida anche tu, se hai voce!",
		"Questo è il mio! Sentiamo il tuo!",
	},
	["cls.warrior.battle.w31.cry.033"] = {
		"Gli allievi copiano il grido del maestro. Chi non ci riesce finisce con uno tutto suo. Da qui, questo.",
		"Quello del maestro non mi è mai riuscito. Così mi tengo questo.",
	},
	["cls.warrior.battle.w31.cry.034"] = {
		"porta il grido fino in fondo, dall'inizio alla fine, come se anche questo nemico meritasse di sentirlo fatto bene.",
		"grida tutto intero, senza tagliare niente.",
	},
	["cls.warrior.battle.w31.cry.035"] = {
		"Haaa! Più grosso di me, d'accordo. Più rumoroso, mai!",
		"Hrraah! Tu hai l'altezza. Io ho la voce.",
	},
	["cls.warrior.battle.w31.cry.036"] = {
		"Le bestie capiscono un urlo meglio di qualsiasi parola. È l'unica lingua che ho in comune con loro.",
		"Urla a un animale e capisce benissimo cosa intendi.",
	},
	["cls.warrior.battle.w31.cry.037"] = {
		"spinge fuori il grido a denti stretti, più ringhio che urlo.",
		"urla a mascella socchiusa, un suono di sega che morde legno umido.",
	},
	["cls.warrior.battle.w31.cry.038"] = {
		"Sotto un elmo, il mio stesso grido sembra un orso in una botte.",
		"Dentro un elmo, un grido di guerra assorda soprattutto chi l'ha lanciato.",
	},
	["cls.warrior.battle.w31.cry.039"] = {
		"risponde a qualunque suono faccia il nemico con uno più forte, come se lo scontro fosse prima una gara di rumore.",
		"sovrasta il nemico con la voce prima di provarci col ferro.",
	},
	["cls.warrior.battle.w31.cry.040"] = {
		"Quell'urlo ha detto a chiunque nei paraggi dov'è lo scontro. Amici o nemici, adesso lo sanno.",
		"Chi è a portata d'orecchio sa dove sono. Non c'è rimedio.",
	},
	["cls.warrior.battle.w31.cry.041"] = {
		"lancia un solo grido netto, battuto una volta come una campana, e lo lascia sospeso prima di entrare.",
		"grida una volta, limpido come una campana, ed entra sotto la sua eco.",
	},
	["cls.warrior.battle.w31.cry.042"] = {
		"Ai maestri piace dire che gli eserciti gridavano molto prima che qualcuno potesse permettersi un tamburo. Certe abitudini costano meno.",
		"Non c'è tamburo più antico della voce, o così dicono nei cortili.",
	},
	["cls.warrior.battle.w31.cry.043"] = {
		"Entrare in silenzio? Io no. Mi sembrerebbe di aver scordato gli stivali.",
		"C'è chi comincia zitto. Io mi sentirei mezzo nudo. Hraaah!",
	},
	["cls.warrior.battle.w31.cry.044"] = {
		"grida, e a metà il grido diventa una risata, che in qualche modo è peggio da sentire.",
		"urla, ride in coda all'urlo, e avanza.",
	},
	["cls.warrior.battle.w31.cry.045"] = {
		"Il grido mette un punto dopo la quiete. Quel che c'era prima è una frase chiusa.",
		"Un grido, e il silenzio è finito. Punteggiatura, niente di più.",
	},
	["cls.warrior.battle.w31.cry.046"] = {
		"Rrraaah! Questo lo sentirai nei sogni!",
		"Haaah! Ricordati questo rumore. Arriva insieme al filo.",
		"Yaaargh! Tienilo a mente, questo suono. L'acciaio lo segue.",
	},
	["cls.warrior.battle.w31.cry.047"] = {
		"Niente motti da parte mia. Solo questo: hrraaah!",
		"I motti stanno sugli stendardi. Tieni, eccoti un rumore!",
	},
	["cls.warrior.battle.w31.cry.048"] = {
		"Hrraah! Op! Op!",
		"Haa-yah! Arrivo, arrivo!",
	},
	["cls.warrior.battle.w31.grip.001"] = {
		"Un attimo fa l'impugnatura era cuoio e basta. Adesso è parte della mano.",
		"Al primo contatto l'asta smette di essere una cosa che porto.",
	},
	["cls.warrior.battle.w31.grip.002"] = {
		"lascia che il primo urto risalga dall'impugnatura fino al gomito, e stringe la mano.",
		"assorbe nel polso lo scossone del primo contatto e chiude il pugno un po' più forte.",
		"incassa il primo urto nel polso e serra la presa.",
	},
	["cls.warrior.battle.w31.grip.003"] = {
		"Più pesante di quanto fosse in marcia. Strano come cambi il peso quando ha un compito.",
		"Portata, l'arma è un fardello. Alzata, è un equilibrio. Stesso ferro.",
	},
	["cls.warrior.battle.w31.grip.004"] = {
		"Svegliati, ferro. C'è compagnia.",
		"Ah, ti sei svegliata, testarda. Lo sapevo che ti saresti decisa.",
	},
	["cls.warrior.battle.w31.grip.005"] = {
		"lascia che il peso dell'arma si posi nell'avambraccio prima del primo colpo, come a farle una domanda.",
		"soppesa l'arma una volta sola, un sollevamento breve, e la risposta sembra bastare.",
		"lascia scendere il peso nell'avambraccio, poi solleva.",
	},
	["cls.warrior.battle.w31.grip.006"] = {
		"Il pollice lungo l'impugnatura, non intorno. Piccole cose, primo secondo, ogni volta.",
		"Pollice disteso sull'impugnatura. Un vezzo che non so spiegare né perdere.",
	},
	["cls.warrior.battle.w31.grip.007"] = {
		"Il primo urto risale l'asta fino ai denti. È la campana: si comincia.",
		"Contatto. La vibrazione arriva dritta ai denti, e mi sveglio del tutto.",
	},
	["cls.warrior.battle.w31.grip.008"] = {
		"apre le dita sull'impugnatura e le richiude una per una, partendo dal mignolo.",
		"richiude la mano sull'impugnatura dito per dito, dal più piccolo in su.",
	},
	["cls.warrior.battle.w31.grip.009"] = {
		"Buffo. In marcia l'arma non è mai così leggera.",
		"L'arma pesa già di meno. Devi essere fonte d'ispirazione.",
	},
	["cls.warrior.battle.w31.grip.010"] = {
		"Ogni arma pende un poco da una parte. Sappi da quale, prima che il colpo arrivi.",
		"Nessun'arma è perfettamente dritta. Senti da che parte pende, e correggi.",
	},
	["cls.warrior.battle.w31.grip.011"] = {
		"sente il cuoio dell'impugnatura scivolare di un niente sotto la mano e lo blocca col pollice.",
		"si accorge che il cuoio della presa si è allentato e lo ferma col pollice.",
	},
	["cls.warrior.battle.w31.grip.012"] = {
		"L'impugnatura si sveglia prima di me. È sempre stata la più zelante delle due.",
		"Le mani sono già nella lotta. La testa si sta ancora allacciando gli stivali.",
	},
	["cls.warrior.battle.w31.grip.013"] = {
		"Senti? Questo è il suo peso. Ogni oncia è per te.",
		"Tutto questo ferro, e ogni libbra porta il tuo nome.",
	},
	["cls.warrior.battle.w31.grip.014"] = {
		"Il primo incontro fra ferro e ferro dice all'avambraccio più di quanto abbiano detto gli occhi. Ascoltalo.",
		"Ferro contro ferro, e l'urto ne dichiara il peso. Ora il braccio sa.",
	},
	["cls.warrior.battle.w31.grip.015"] = {
		"per poco non lascia cadere l'arma nella fretta, la riacciuffa per l'asta e fa finta che fosse voluto.",
		"sbaglia la presa per un istante, si riprende e guarda storto chiunque.",
	},
	["cls.warrior.battle.w31.grip.016"] = {
		"Dita morbide, palmo fermo. Una presa strozzata trema; una presa tenuta, no.",
		"Tienila come un uccellino: abbastanza da non lasciarla, non tanto da schiacciarla.",
	},
	["cls.warrior.battle.w31.grip.017"] = {
		"Attento, ho appena sistemato la presa. Non costringermi a rifarla.",
		"Mi ci è voluto un po' per sistemare questa presa. Abbi la cortesia di meritartela.",
	},
	["cls.warrior.battle.w31.grip.018"] = {
		"Ogni volta che mi siedo, qualcosa decide che è il momento buono. Ogni volta.",
		"Mi siedo, e il mondo mi manda un nemico. Preciso come un orologio.",
	},
	["cls.warrior.battle.w31.grip.019"] = {
		"Ho già tanta strada nelle gambe. Dovranno trovare ancora qualche metro, e uno scontro.",
		"La marcia ce l'ho ancora nelle gambe. Bene: verrà anche lei.",
	},
	["cls.warrior.battle.w31.grip.020"] = {
		"si toglie lo zaino da una spalla con un solo gesto e lo lascia cadere dove capita.",
		"lascia scivolare lo zaino a terra alle spalle, senza voltarsi.",
	},
	["cls.warrior.battle.w31.grip.021"] = {
		"Tutta questa strada, e l'accoglienza sei tu? Pessima ospitalità.",
		"Tanta strada per questo benvenuto. Me lo segno.",
	},
	["cls.warrior.battle.w31.grip.022"] = {
		"Le gambe stanche combattono bene uguale. Almeno, è quello che racconto loro.",
		"I piedi progettavano una sosta. Dovranno progettare uno scontro.",
	},
	["cls.warrior.battle.w31.grip.023"] = {
		"passa dall'andatura stanca alla guardia in un passo solo, e la stanchezza resta indietro come un mantello caduto.",
		"trasforma la fatica della marcia in una guardia, tra un passo e l'altro.",
	},
	["cls.warrior.battle.w31.grip.024"] = {
		"Un tratto tranquillo, e poi questo. La quiete è sempre finita così.",
		"Per un po' c'è stata pace. La pace è lo spazio fra uno scontro e l'altro.",
	},
	["cls.warrior.battle.w31.grip.025"] = {
		"si volta verso il nemico con l'aria rassegnata di chi viene richiamato al lavoro nel giorno libero.",
		"affronta lo scontro come un impiegato stanco affronta l'ennesimo registro.",
	},
	["cls.warrior.battle.w31.grip.026"] = {
		"Gli stivali sono ancora sporchi dell'ultimo. Questo aggiungerà il suo.",
		"La terra dell'ultimo scontro è ancora sugli stivali. Aggiungiamoci quella di questo.",
	},
	["cls.warrior.battle.w31.grip.027"] = {
		"si porta l'impugnatura alla fronte per lo spazio di un istante, prima del primo colpo.",
		"si sfiora le labbra col dorso della mano armata, svelto come un'abitudine, poi colpisce.",
		"si porta l'impugnatura alla fronte, in fretta, poi colpisce.",
	},
	["cls.warrior.battle.w31.grip.028"] = {
		"Le nocche contro la coscia, due volte. Non serve a niente. Lo faccio lo stesso.",
		"Due colpetti sulla coscia, sempre gli stessi due. Nessuno deve sapere perché.",
	},
	["cls.warrior.battle.w31.grip.029"] = {
		"borbotta le solite tre parole, troppo piano perché qualcuno le capisca.",
		"sussurra una parola privata all'arma, come fanno certi guerrieri, e la solleva.",
	},
	["cls.warrior.battle.w31.grip.030"] = {
		"Prima il piede sinistro. Sempre il sinistro. Superstizione, e me la tengo.",
		"Si parte col sinistro. Non c'è un motivo. Un guerriero ha diritto a una regola sciocca.",
	},
	["cls.warrior.battle.w31.grip.031"] = {
		"batte una nocca sull'armatura, all'altezza del cuore: un piccolo gesto che certi guerrieri hanno in comune.",
		"bussa una volta con la nocca sull'armatura del petto, un colpetto privato, per fortuna.",
		"tocca l'armatura sul cuore, una volta sola.",
	},
	["cls.warrior.battle.w31.grip.032"] = {
		"Contare fino a uno. Tutto il rito è questo. Uno, e via.",
		"Certi guerrieri contano fino a tre. Io fino a uno. Si risparmia tempo.",
	},
	["cls.warrior.battle.w31.grip.033"] = {
		"tira su la cintura di una tacca col pollice, il solito piccolo gesto, ed entra nella lotta.",
		"dà uno strattone alla cintura col pollice prima di avanzare, come sempre.",
	},
	["cls.warrior.battle.w31.grip.034"] = {
		"Aspetta, prima faccio una cosa mia. Ecco. Fatto. Adesso si combatte.",
		"Un attimo: gesto portafortuna. Finito. Ora tocca a te pentirti.",
	},
	["cls.warrior.battle.w31.grip.035"] = {
		"Si racconta che i combattenti di un tempo dedicassero il primo istante ai loro morti. Io lo dedico ai piedi.",
		"Dicono i soldati che il primo istante spetta ai caduti. Il mio spetta all'impugnatura.",
		"C'è chi dà il primo istante ai morti. Io lo do ai piedi.",
	},
	["cls.warrior.battle.w31.grip.036"] = {
		"Ho bucato le suole per arrivare fin qui. Vedi di valerne la pena.",
		"Lunga camminata, per incontrarti. Non sprecarla.",
	},
	["cls.warrior.battle.w31.grip.037"] = {
		"Senti? L'asta ha scricchiolato. Ha voglia.",
		"Il cuoio scricchiola quando ha fretta. Ascolta.",
	},
	["cls.warrior.battle.w31.grip.038"] = {
		"chiude la mano sull'impugnatura più forte di quanto un'arma richieda, come per trattenere anche i nervi.",
		"stringe più del necessario, le nocche in rilievo.",
	},
	["cls.warrior.battle.w31.nerve.001"] = {
		"La paura arriva puntuale, come un esattore. Firmo la ricevuta e mi metto al lavoro.",
		"Puntuale, la paura. Presa nota. Ora muoviti.",
	},
	["cls.warrior.battle.w31.nerve.002"] = {
		"Sì, ho paura. E sto arrivando lo stesso. Le due cose non si sono mai escluse.",
		"Paura? Certo. Fermarmi? No.",
	},
	["cls.warrior.battle.w31.nerve.003"] = {
		"Il coraggio non è un sentimento. È un'abitudine dei piedi, e i miei ce l'hanno.",
		"I piedi vanno avanti perché l'hanno sempre fatto. Il coraggio è quasi tutto lì: ripetizione.",
		"Il coraggio sta nei piedi allenati.",
	},
	["cls.warrior.battle.w31.nerve.004"] = {
		"apre e chiude le dita della mano libera, come per scrollarsi di dosso qualcosa, e avanza.",
		"scuote una volta la mano libera, come per togliersi l'acqua, e attacca.",
	},
	["cls.warrior.battle.w31.nerve.005"] = {
		"Se un giorno smetterò di avere paura all'inizio, vorrà dire che qualcosa in me si è rotto.",
		"Lo spavento è un attrezzo. Chi lo perde cammina dritto contro ogni punta.",
	},
	["cls.warrior.battle.w31.nerve.006"] = {
		"Mi tremano le ginocchia, ma tremano verso di te.",
		"Tremo, sì. Nella tua direzione.",
		"Guarda come battono le ginocchia. E guarda come continuano ad avanzare.",
	},
	["cls.warrior.battle.w31.nerve.007"] = {
		"Ogni volta una vocina mi indica la via d'uscita. Ogni volta le rispondo male.",
		"La vocina che vuole andarsene ha diritto di parola. Mai di voto.",
	},
	["cls.warrior.battle.w31.nerve.008"] = {
		"lascia che la paura {g:gli|le} si veda in faccia per un passo solo, poi stringe la mascella.",
		"porta la paura allo scoperto per un passo, poi la ripone come un mantello piegato nello zaino.",
		"mostra la paura per un passo, poi la nasconde.",
	},
	["cls.warrior.battle.w31.nerve.009"] = {
		"Dicono che con la pratica la paura passi. Sto aspettando.",
		"Mi avevano promesso che con l'esercizio lo spavento sarebbe sparito. Bugiardi. E io sono qui lo stesso.",
	},
	["cls.warrior.battle.w31.nerve.010"] = {
		"Nessuno, nel mezzo, si sente coraggioso. Il coraggio è come appare da una distanza sicura.",
		"Coraggio è una parola per chi guarda. Da qui dentro è solo lavoro di piedi.",
	},
	["cls.warrior.battle.w31.nerve.011"] = {
		"Calma. Calma. Questo lo dicevo a me, non a te.",
		"Piano. Parlo da solo, non farci caso.",
	},
	["cls.warrior.battle.w31.nerve.012"] = {
		"si borbotta qualcosa di rassicurante e attacca prima di poterci ripensare.",
		"si dice ad alta voce che andrà tutto bene, e non aspetta risposta.",
		"si dà una calmata in quattro parole e attacca.",
	},
	["cls.warrior.battle.w31.nerve.013"] = {
		"Mani incerte, pensieri rumorosi, piedi sicuri. Uno su tre basta per cominciare.",
		"Mani che tremano, testa piena di chiasso, piedi fermi. Comincio dai piedi.",
	},
	["cls.warrior.battle.w31.nerve.014"] = {
		"Paura di te? Un po'. Paura di scappare? Quella sì, tanta.",
		"Mi fai meno paura tu del pensiero di voltarti le spalle.",
	},
	["cls.warrior.battle.w31.nerve.015"] = {
		"Paura e abitudine fanno a gara per arrivare ai piedi. Allena l'abitudine e vince lei.",
		"L'abitudine arriva alle gambe prima della paura. Per questo va tenuta allenata.",
	},
	["cls.warrior.battle.w31.nerve.016"] = {
		"avanza con la dignità rigida e attenta di chi nasconde un tremito.",
		"viene avanti a schiena dritta, come chi non vuole far vedere che trema.",
	},
	["cls.warrior.battle.w31.nerve.017"] = {
		"Oh, non mi piaci per niente. Arrivo.",
		"Tutto in me dice di no. E tutto in me è stato messo in minoranza.",
	},
	["cls.warrior.battle.w31.nerve.018"] = {
		"Forse è troppo per me. La paura fa bene a dirlo. Ci vado comunque.",
		"Questo potrebbe farmi fuori. Meglio saperlo: sapere tiene la guardia onesta.",
	},
	["cls.warrior.battle.w31.nerve.019"] = {
		"Ogni scontro comincia con una piccola bugia: sto bene. Al secondo colpo è vera.",
		"Mi dico che non ho paura. Dopo qualche colpo non serve più ripeterlo.",
	},
	["cls.warrior.battle.w31.nerve.020"] = {
		"si fa di una calma strana e piatta, quella che a volte copre la paura come un coperchio.",
		"si chiude in un silenzio strano, un coperchio di calma premuto su quello che c'è sotto.",
		"si copre di una calma piatta, un coperchio sulla paura.",
	},
	["cls.warrior.battle.w31.nerve.021"] = {
		"Ottimo. I miei nervi avevano bisogno di moto.",
		"Ah. Proprio quello che chiedevano i miei nervi.",
	},
	["cls.warrior.battle.w31.nerve.022"] = {
		"I miei nervi sono interi. Vediamo i tuoi.",
		"Mani ferme, testa ferma. E le tue, come reggono?",
	},
	["cls.warrior.battle.w31.nerve.023"] = {
		"preme forte la lingua contro i denti, un piccolo trucco strano per tenere a bada i nervi, e si fa sotto.",
		"serra la mascella sul vuoto e lascia che sia quella a tenere fermi i nervi.",
	},
	["cls.warrior.battle.w31.nerve.024"] = {
		"Dai un nome alla paura, in fretta e in silenzio. Con un nome addosso, si mette seduta.",
		"Dai un nome allo spavento e smette di gridare. Il mio si chiama Seccatura.",
	},
	["cls.warrior.battle.w31.nerve.025"] = {
		"Se mi tremano le mani, non badateci. Tremano sempre prima di lavorare.",
		"Nessuno parli del tremito. Smette al primo contatto.",
	},
	["cls.warrior.battle.w31.nerve.026"] = {
		"Avere paura in compagnia è un'altra faccenda. Più leggera. La paura degli altri regge la mia.",
		"Anche gli altri sono tesi. Strano quanto aiuti.",
	},
	["cls.warrior.battle.w31.nerve.027"] = {
		"Chi ha paura mi stia vicino. Ce l'ho anch'io, e resto comunque davanti.",
		"Paura? Allora siete in buona compagnia. Seguite chi ha paura e sta davanti.",
	},
	["cls.warrior.battle.w31.nerve.028"] = {
		"Non c'è niente lì dentro che possa temermi a sua volta. È questo che mi turba.",
		"Non lo si può spaventare. Chissà perché, questo spaventa me.",
	},
	["cls.warrior.battle.w31.nerve.029"] = {
		"Sì, mi fai paura. La stazza fa questo effetto. Chinati, e ti faccio vedere cos'altro sono.",
		"Mi spaventi. Complimenti. Ora inginocchiati, non ci arrivo.",
	},
	["cls.warrior.battle.w31.nerve.030"] = {
		"Tu non hai nervi da perdere. Io ne ho in abbondanza. Vediamo quali contano.",
		"In te niente paura, solo ingranaggi. La mia, almeno, mi rende svelti i piedi.",
	},
	["cls.warrior.battle.w31.nerve.031"] = {
		"Alla prima mossa la schiena protesta, come fa da anni. Al terzo colpo starà zitta.",
		"Anni di mestiere, e la schiena presenta ancora per prima il suo reclamo.",
	},
	["cls.warrior.battle.w31.nerve.032"] = {
		"si mette in moto scricchiolando, una giuntura dopo l'altra, poi tutte insieme.",
		"parte con una smorfia piccola e privata, sparita già al secondo passo.",
	},
	["cls.warrior.battle.w31.nerve.033"] = {
		"Un attimo, le mie ginocchia sono più vecchie di te. Ecco. Fatto.",
		"Aspetta che le giunture si mettano d'accordo. Bene. Si comincia.",
	},
	["cls.warrior.battle.w31.nerve.034"] = {
		"Muscoli freddi. Il primo scambio fa da riscaldamento, che mi piaccia o no.",
		"Niente ancora di sciolto. Al nemico tocca guardarmi mentre mi scaldo.",
	},
	["cls.warrior.battle.w31.nerve.035"] = {
		"si rialza dalla guardia bassa con meno scatto di un tempo, e il primo colpo arriva duro come allora.",
		"si alza con meno fretta di anni fa, e non colpisce più piano.",
	},
	["cls.warrior.battle.w31.nerve.036"] = {
		"C'è una vecchia ferita che si sveglia prima di me, a ogni scontro. Il diritto di parola se l'è guadagnato.",
		"La vecchia cicatrice parla per prima. La lascio finire, poi decido io.",
	},
	["cls.warrior.battle.w31.nerve.037"] = {
		"Aspetta, ho il collo bloccato. No, non aspettare. Va bene.",
		"Ahi. Il collo. Lascia stare, vieni qua.",
	},
	["cls.warrior.battle.w31.nerve.038"] = {
		"parte con un piccolo intoppo nel passo, un resto di rigidità, e al terzo passo è sparito.",
		"zoppica per un passo, poi se ne dimentica.",
	},
	["cls.warrior.battle.w31.nerve.039"] = {
		"Da giovane sarei già a metà strada. Adesso ci arrivo con un piano.",
		"Parto con meno scatto di una volta. In compenso mi sorprendono meno. Scambio onesto.",
	},
	["cls.warrior.battle.w31.nerve.040"] = {
		"Queste ossa hanno visto scontri peggiori di te. E si presentano ancora.",
		"Ossa vecchie, vecchie abitudini. Funzionano ancora tutte e due.",
	},
	["cls.warrior.battle.w31.nerve.041"] = {
		"Tanti anni di mestiere e all'inizio mi si gelano ancora le mani. Non dirlo a nessuno.",
		"Lunga carriera, mani fredde a ogni inizio. Certe cose non vanno in pensione.",
	},
	["cls.warrior.battle.w31.nerve.042"] = {
		"Quanti primi secondi alle spalle. Nessuno è diventato più facile. Tutti sono stati superati.",
		"Ho perso il conto degli inizi. Il sussulto resta; ho smesso di obbedirgli.",
	},
	["cls.warrior.battle.w31.nerve.043"] = {
		"Stai in guardia come chi conosce il mestiere. Ti renderò onore non risparmiandomi.",
		"Bella guardia. Ti sei guadagnato il meglio di me, e lo avrai.",
	},
	["cls.warrior.battle.w31.nerve.044"] = {
		"In questo c'è una specie di parentela. Due creature che si sono rifiutate di cedere.",
		"Io e questo nemico: nessuno dei due ha avuto il buonsenso di andarsene.",
	},
	["cls.warrior.battle.w31.nerve.045"] = {
		"Finalmente qualcuno che vale la fatica. Lo dico con rispetto.",
		"Tu sì che sei un avversario vero. È un onore. Ora difenditi.",
	},
	["cls.warrior.battle.w31.nerve.046"] = {
		"si porta due dita alla fronte, un saluto da soldato rivolto solo al nemico, e avanza.",
		"accenna un saluto rapido al nemico, mezzo per scherno e mezzo sul serio.",
	},
	["cls.warrior.battle.w31.nerve.047"] = {
		"Lui ha più denti, io più pazienza. Accetto la scommessa.",
		"I denti ce li ha lui, la pazienza io. Vediamo quale conta di più.",
	},
	["cls.warrior.battle.w31.nerve.048"] = {
		"Bella presa. Chi ti ha addestrato? Lascia stare, me lo dici dopo.",
		"Buon gioco di gambe. Peccato che ti stia per servire tutto.",
	},
	["cls.warrior.battle.w31.nerve.049"] = {
		"Anche questo l'ha addestrato qualcuno, duro quanto si addestra ogni guerriero. Rispettalo, poi battilo.",
		"Stesso cortile, altro istruttore, a quanto pare. Rispetto, e poi si passa.",
	},
	["cls.warrior.battle.w31.nerve.050"] = {
		"Hai vinto più scontri di me, scommetto. Questo comincia alla pari.",
		"Avrai un passato migliore del mio. Ma il passato non combatte.",
	},
	["cls.warrior.battle.w31.nerve.051"] = {
		"regge lo sguardo del nemico, come fanno due rivali da un capo all'altro di una sala affollata.",
		"ricambia l'occhiata del nemico senza battere ciglio, né più né meno.",
	},
	["cls.warrior.battle.w31.nerve.052"] = {
		"Nemmeno lui ha chiesto di incontrarmi. È l'unica cosa su cui siamo d'accordo.",
		"Nessuno dei due voleva questo incontro. Strano posto per trovarsi d'accordo.",
	},
	["cls.warrior.battle.w31.nerve.053"] = {
		"Combatti bene e mi ricorderò di te. È l'unico premio che ho da offrire.",
		"Fa' che sia un bello scontro. Quelli belli me li tengo.",
	},
	["cls.warrior.battle.w31.nerve.054"] = {
		"Piccolo, e viene avanti lo stesso. Lo rispetto, e la chiudo comunque.",
		"Non è alla mia altezza, e lo sa. È venuto avanti lo stesso. Onore al merito.",
	},
	["cls.warrior.battle.w31.nerve.055"] = {
		"Sembri entusiasta quanto me. Cominciamo?",
		"Nessuno dei due voleva questo. Prima tu. No, prima io.",
	},
	["cls.warrior.battle.w31.nerve.056"] = {
		"risponde al ringhio della bestia con un verso basso, un predatore che ne affronta un altro.",
		"ringhia a sua volta, e per un attimo nessuno dei due sa più chi ha cominciato.",
	},
	["cls.warrior.battle.w31.nerve.057"] = {
		"Splendido, a dirla tutta. Lo ammirerò come si deve quando sarà a terra.",
		"Bella creatura. Terribile, ma bella. Rispettala, poi al lavoro.",
	},
	["cls.warrior.battle.w31.nerve.058"] = {
		"pronuncia ad alta voce un nome, {target}, una volta sola, come si fa con un rivale da ricordare.",
		"ripete piano: {target}. Come per conservarlo, dopo.",
	},
	["cls.warrior.battle.w31.nerve.059"] = {
		"Se va male, qualcuno avvisi l'armaiolo di non aspettarmi più.",
		"Se finisce male, l'armaiolo perde un cliente fisso. Pensa all'armaiolo.",
	},
	["cls.warrior.battle.w31.nerve.060"] = {
		"Nel peggiore dei casi, dopo mi riposerò moltissimo.",
		"Se si spegne tutto, almeno smettono i dolori. Piccole consolazioni.",
	},
	["cls.warrior.battle.w31.nerve.061"] = {
		"Cerca di non uccidermi. Ho dei progetti. Vaghi, ma ce li ho.",
		"Ti prego, non uccidermi. Devo dei soldi a qualcuno. Sarebbe imbarazzante.",
	},
	["cls.warrior.battle.w31.nerve.062"] = {
		"Se cado qui, almeno sarò nel verso giusto.",
		"Se devo cadere, che sia in avanti. Risparmia a qualcuno la fatica di girarmi.",
	},
	["cls.warrior.battle.w31.nerve.063"] = {
		"fa il sorriso storto di chi si è appena ricordato quanto farà male.",
		"ride una volta, breve e senza allegria, di qualcosa che nessun altro vede, e si getta avanti.",
	},
	["cls.warrior.battle.w31.nerve.064"] = {
		"Se cado, non disturbarti a rialzarmi. Già così sono difficile da gestire.",
		"Comunque vada, nelle tue file non entro. Odio marciare al passo.",
	},
	["cls.warrior.battle.w31.nerve.065"] = {
		"A ogni scontro la stessa promessa: se sopravvivo, cambio mestiere. A ogni scontro, una bugia.",
		"Se ne esco, faccio il fornaio. Lo dico spesso. Di pane, per ora, niente.",
	},
	["cls.warrior.battle.w31.nerve.066"] = {
		"Se cado, voialtri dividetevi gli stivali con giudizio. Sono buoni stivali.",
		"Se vado giù, nessuno tocchi i miei stivali. Lo saprò.",
	},
	["cls.warrior.battle.w31.nerve.067"] = {
		"mormora una battuta storta a nessuno, di quelle che servono a tenere il buio a distanza.",
		"si racconta una battuta in mezzo al chiasso e ci sorride sopra, con aria cupa.",
	},
	["cls.warrior.battle.w31.nerve.068"] = {
		"Comunque vada, sbrighiamoci. Odio i lunghi addii.",
		"Uno di noi due sta per passare un pessimo momento. Preferirei fossi tu.",
	},
	["cls.warrior.battle.w31.nerve.069"] = {
		"Non badare alla faccia che faccio. È la mia faccia da coraggio.",
		"Questa smorfia? È il mio coraggio. Non è bello da vedere.",
	},
	["cls.warrior.battle.w31.nerve.070"] = {
		"Ho sentito parlare di quelli come te. Vediamo se le storie ti rendevano giustizia.",
		"Si raccontano storie su quelli come te. Vediamo quali sono vere.",
	},
	["cls.warrior.battle.w31.nerve.071"] = {
		"fa un passo indietro senza volerlo, se ne accorge, e ne fa due avanti per annullarlo.",
		"cede mezzo passo prima di potersi fermare, poi se lo riprende con gli interessi.",
	},
	["cls.warrior.battle.w31.nerve.072"] = {
		"fa girare una caviglia in un piccolo cerchio per svegliarla, poi la pianta a terra e parte.",
		"sgranchisce una caviglia rigida, una, due volte, e decide di fidarsi.",
	},
	["cls.warrior.battle.w31.rank.001"] = {
		"Posizione da battaglia. I maestri la nominano come si dice 'stare in piedi': la forma che il corpo tiene quando non gli si chiede altro.",
		"La posizione da battaglia, quella semplice. Tutto il resto parte da qui.",
	},
	["cls.warrior.battle.w31.rank.002"] = {
		"si mette in posizione da battaglia come un fabbro si sistema all'incudine: nessun pensiero, solo la forma.",
		"scende in posizione da battaglia, peso avanti, come chi si siede.",
	},
	["cls.warrior.battle.w31.rank.003"] = {
		"Cambia posizione adesso, finché la furia è vuota. Cambiarla dopo butta via tutto quello che ho accumulato.",
		"Scegli la posizione prima del primo colpo. Dopo, cambiarla costa furia.",
	},
	["cls.warrior.battle.w31.rank.004"] = {
		"Posizione difensiva. Parole da maestro per dire 'ho intenzione di prenderne parecchie'.",
		"Posizione difensiva: il modo educato di dire fatti sotto e dai il peggio.",
	},
	["cls.warrior.battle.w31.rank.005"] = {
		"ruota i fianchi di un quarto rispetto al nemico e ripara dietro la guardia tutto ciò che conta: la posizione difensiva, da manuale.",
		"prende la posizione difensiva, da manuale, senza lasciare niente scoperto.",
	},
	["cls.warrior.battle.w31.rank.006"] = {
		"Posizione berserker. La guardia si abbassa e il mestiere lo ammette apertamente: qui si tratta di colpire per primi.",
		"Posizione berserker: ne prendo di più, ne do di più. Patto onesto.",
	},
	["cls.warrior.battle.w31.rank.007"] = {
		"lascia aprirsi la guardia nella posizione berserker, invitando i colpi come un mercante invita i clienti.",
		"si apre in posizione berserker, guardia bassa, tutto filo e niente muro.",
	},
	["cls.warrior.battle.w31.rank.008"] = {
		"Posizione berserker. Sì, vuol dire proprio quello che sembra.",
		"La guardia è bassa apposta. Non farti illusioni.",
	},
	["cls.warrior.battle.w31.rank.009"] = {
		"Una posizione non è un umore. È un attrezzo preso dalla borsa prima del lavoro, come il fabbro che sceglie le tenaglie.",
		"Le posizioni sono attrezzi, non umori. Scegli quella giusta per il lavoro.",
	},
	["cls.warrior.battle.w31.rank.010"] = {
		"Uno, e due, e guardia. Il conteggio del cortile scorre sotto ogni scontro come un tamburo che sento solo io.",
		"Il conteggio degli esercizi parte da solo: uno, e due, guardia.",
	},
	["cls.warrior.battle.w31.rank.011"] = {
		"piazza i piedi come su segni di gesso che solo i suoi occhi vedono, le vecchie righe di un cortile d'addestramento.",
		"posa i piedi su segni invisibili, alla distanza esatta degli esercizi.",
	},
	["cls.warrior.battle.w31.rank.012"] = {
		"L'addestramento è un prestito che mi sono fatto in cortile. Qui me lo restituisco.",
		"Il cortile era il risparmio. Questo è lo spendere.",
	},
	["cls.warrior.battle.w31.rank.013"] = {
		"Quando l'arma è nuova, l'addestramento non lo sa ancora. Le mani tirano per il peso della vecchia finché il primo colpo non le corregge.",
		"Un esercizio mente sul peso di un'arma nuova. Il primo colpo lo corregge.",
	},
	["cls.warrior.battle.w31.rank.014"] = {
		"Gomito! Gomito. Sì. Grazie.",
		"I piedi! No, l'altro... ecco. Bene.",
	},
	["cls.warrior.battle.w31.rank.015"] = {
		"apre con il primo fendente che ogni maestro insegna, così pulito che lo si potrebbe dipingere su un muro per gli allievi.",
		"tira l'apertura che ogni cortile insegna per prima, semplice ed esatta.",
	},
	["cls.warrior.battle.w31.rank.016"] = {
		"I maestri dicono che questo si decide settimane prima, in cortile. Vediamo cosa ho deciso.",
		"Si è deciso tutto agli esercizi. Adesso lo scopriamo, tu e io.",
	},
	["cls.warrior.battle.w31.rank.017"] = {
		"Misura. Linea. Legamento. Il mestiere ha una parola per ogni dito di questo, e nessuna per la paura.",
		"Distanza, angolo, contatto. L'apertura sta tutta in tre parole del mestiere.",
	},
	["cls.warrior.battle.w31.rank.018"] = {
		"Tu hai l'allungo. Io ho la linea. Vediamo cosa conta.",
		"La misura è tua, la linea è mia. Risolviamola.",
	},
	["cls.warrior.battle.w31.rank.019"] = {
		"vede la guardia del nemico alzarsi come gliel'ha insegnato qualche cortile, e annuisce, da artigiano ad artigiano.",
		"riconosce nel nemico piedi addestrati e li rispetta, da artigiano.",
	},
	["cls.warrior.battle.w31.rank.020"] = {
		"Bella guardia. Qualche cortile ha fatto un buon lavoro con te.",
		"Bei piedi. Il tuo maestro si è guadagnato la paga.",
	},
	["cls.warrior.battle.w31.rank.021"] = {
		"Ogni mestiere ha il suo primo gesto. Il fornaio impasta, lo scalpellino batte. Ecco il mio.",
		"Il conciatore comincia col coltello, il cuoco col fuoco. Io con questo passo.",
	},
	["cls.warrior.battle.w31.rank.022"] = {
		"I maghi hanno una parola, i cacciatori una corda. A me tocca avvicinarmi e fare il maleducato. Salve.",
		"Gli altri cominciano da lontano. Io con una stretta di mano. Molto forte.",
	},
	["cls.warrior.battle.w31.rank.023"] = {
		"fa ruotare le spalle come un falegname prima di piallare, e comincia.",
		"va verso il nemico come un copritetti sale la scala: niente cerimonie, c'è un lavoro da fare.",
	},
	["cls.warrior.battle.w31.rank.024"] = {
		"Niente di grandioso. È un mestiere, e lo faccio come tale.",
		"Nessuna gloria. Solo il lavoro, fatto bene.",
	},
	["cls.warrior.battle.w31.rank.025"] = {
		"Al lavoro, allora.",
		"Fuori gli attrezzi, si comincia.",
		"Rimbocchiamoci le maniche.",
	},
	["cls.warrior.battle.w31.rank.026"] = {
		"Un ronzio che comincia alle mie spalle: se è un mago al lavoro, dagli un posto dove far cadere il fuoco.",
		"Chi mormora dietro di me vuole il nemico fermo. Tienilo fermo.",
	},
	["cls.warrior.battle.w31.rank.027"] = {
		"Chi l'ha attirato, ben fatto. Da qui ci penso io.",
		"Bel richiamo. Ora è mio.",
		"Ottimo richiamo! Il resto lascialo a me!",
	},
	["cls.warrior.battle.w31.rank.028"] = {
		"va incontro a metà strada al nemico attirato, così chi l'ha richiamato non deve vederlo da vicino.",
		"si mette sulla linea del richiamo e prende il nemico prima che arrivi.",
	},
	["cls.warrior.battle.w31.rank.029"] = {
		"I passi tra il nemico e chi cura: è quello il numero che guardo. Fallo crescere.",
		"La distanza di chi cura dallo scontro è il mio punteggio. Alzalo.",
	},
	["cls.warrior.battle.w31.rank.030"] = {
		"Chi lancia fuoco là dietro, dammi due colpi prima, o te lo ritrovi addosso!",
		"Voi del fuoco, aspettate un attimo! Che prima faccia conoscenza con me!",
	},
	["cls.warrior.battle.w31.rank.031"] = {
		"ascolta gli altri mettersi al lavoro alle sue spalle, poi si piazza davanti a qualunque cosa stiano mirando.",
		"aspetta i primi rumori degli altri al lavoro, poi entra davanti a loro.",
	},
	["cls.warrior.battle.w31.rank.032"] = {
		"Ognuno al suo mestiere! Chi cura indietro, chi taglia con me!",
		"Ciascuno al suo lavoro! Cure in fondo, botte davanti!",
	},
	["cls.warrior.battle.w31.rank.033"] = {
		"L'apertura di un gruppo è come un mulino: la mia parte è la macina che porta il peso. Il resto gira intorno.",
		"Ognuno ha una parte nel primo secondo. La mia è quella pesante.",
	},
	["cls.warrior.battle.w31.rank.034"] = {
		"Se qualcuno si è portato un animale, arriverà per primo. Lascialo fare. Io arrivo più pesante.",
		"L'animale del cacciatore, se c'è, vince sempre la corsa. Io vinco l'arrivo.",
	},
	["cls.warrior.battle.w31.rank.035"] = {
		"Se tra noi c'è un ladro, è già in qualche posto furbo. Tutti gli altri, con me!",
		"Chi si nasconde per colpire alle spalle: ti preparo una schiena da mirare!",
	},
	["cls.warrior.battle.w31.rank.036"] = {
		"Una corda tesa, un mormorio, stivali che si spostano dietro di me. Ogni mestiere di un gruppo fa il suo primo rumore. Il mio è quello forte.",
		"Ogni mestiere ha il suo suono d'apertura. Il mio copre gli altri.",
	},
	["cls.warrior.battle.w31.rank.037"] = {
		"Le abitudini sono esercizi che nessuno voleva insegnare. Anche quelle cattive si presentano nel primo secondo.",
		"Il primo secondo mostra tutto ciò che ho provato, anche gli errori.",
	},
	["cls.warrior.battle.w31.rank.038"] = {
		"esegue l'apertura con la noiosa esattezza di chi potrebbe insegnarla a occhi chiusi.",
		"apre con la noia di un maestro: ogni gesto giusto, nessuno affrettato.",
	},
	["cls.warrior.battle.w31.rank.039"] = {
		"Da manuale. Pagina uno.",
		"Pagina uno degli esercizi. Eccola che arriva.",
	},
	["cls.warrior.battle.w31.rank.040"] = {
		"Ho pagato bene queste lezioni. Stai per vedere dove sono finiti i soldi.",
		"Ogni moneta data a un maestro sta per arrivarti addosso. Tutta insieme.",
	},
	["cls.warrior.battle.w31.rank.041"] = {
		"Guardia dell'aratro. Nome da contadino, e il campo sei tu.",
		"Guardia del bue, la chiamano certi maestri. Ti ha mai preso a cornate un bue?",
	},
	["cls.warrior.battle.w31.rank.042"] = {
		"Questa parte la insegnano il primo giorno. Io stavo ascoltando, per mia fortuna.",
		"L'apertura è la prima cosa che insegnano. Resta la cosa migliore che so.",
	},
	["cls.warrior.battle.w31.rank.043"] = {
		"ha guardia, piedi e presa al loro posto prima che il nemico finisca di girarsi, come un banco preparato prima del lavoro.",
		"ha ogni parte pronta insieme, come gli attrezzi buoni su un banco.",
	},
	["cls.warrior.battle.w31.rank.044"] = {
		"Allievo o maestro, in questo mestiere tutti cominciano con lo stesso passo. Solo la velocità li distingue.",
		"Il passo d'apertura è di tutto il mestiere. Il seguito è di ciascuno.",
	},
	["cls.warrior.battle.w31.rank.045"] = {
		"Questo l'ho imparato in un cortile. Tu lo impari qui.",
		"Qualcuno me l'ha fatto entrare in testa a forza di esercizi. Ora la lezione è tua.",
	},
	["cls.warrior.battle.w31.rank.046"] = {
		"muove le labbra su un conteggio muto mentre partono i primi colpi, come chi segue una ricetta.",
		"conta senza voce durante i primi colpi.",
	},
	["cls.warrior.battle.w31.rank.047"] = {
		"Il pensiero arriva tardi al primo secondo. L'addestramento è sempre puntuale.",
		"Nel primo secondo si presenta solo ciò che è allenato. Il pensiero arriva dopo, in ritardo come al solito.",
	},
	["cls.warrior.battle.w31.rank.048"] = {
		"Le regole del cortile vietavano i calci. Questo non è il cortile.",
		"In cortile c'erano delle regole. Peccato per te, qui il cortile non c'è.",
	},
	["cls.warrior.battle.w31.rank.049"] = {
		"entra seguendo il triangolo tracciato su tanti pavimenti d'addestramento: avanti, di lato, dentro.",
		"fa il passo a triangolo degli esercizi e arriva di sbieco.",
	},
	["cls.warrior.battle.w31.rank.050"] = {
		"Guardia, passo, colpo. Guarda bene, va veloce.",
		"Tre parole del mestiere, in arrivo nell'ordine giusto.",
		"Op! Guardia! Dentro!",
	},
	["cls.warrior.battle.w31.rank.051"] = {
		"I maestri insegnano i piedi prima di consegnare l'acciaio. I piedi vanno ancora per primi.",
		"Prima i piedi, poi l'arma. Il cortile aveva ragione.",
	},
	["cls.warrior.battle.w31.rank.052"] = {
		"è in posizione da battaglia prima che chiunque possa pronunciarne il nome, ed è proprio lo scopo degli esercizi.",
		"prende la posizione da battaglia così in fretta che pare provata. Lo è.",
	},
	["cls.warrior.battle.w31.rank.053"] = {
		"La posizione difensiva non serve a stare al sicuro. Serve a meritare lo sguardo, perché nessuno guardi altrove.",
		"Questa posizione fa sì che voglia me. È tutto lì.",
	},
	["cls.warrior.battle.w31.rank.054"] = {
		"Un attimo, cambio il modo di stare in piedi. Ecco, fatto.",
		"Aspetta, posizione sbagliata. Ecco. Ora si può cominciare.",
	},
	["cls.warrior.battle.w31.rank.055"] = {
		"cambia posizione due volte avvicinandosi, provandole sul nemico come chiavi in una serratura.",
		"cambia posizione a metà passo, con la calma di chi cambia presa.",
	},
	["cls.warrior.battle.w31.rank.056"] = {
		"Capisci il mio mestiere da come sto in piedi? Bene. Risparmio le spiegazioni.",
		"Basta un'occhiata alla posizione per sapere cosa faccio. Niente presentazioni.",
	},
	["cls.warrior.battle.w31.rank.057"] = {
		"Niente di elaborato in arrivo. Roba da cortile, d'ordinanza.",
		"Esercizio standard, questo. Ti becchi la versione regolamentare.",
	},
	["cls.warrior.battle.w31.rank.058"] = {
		"Qualcuno ha insegnato ai miei maestri, e qualcuno a loro. Questa posizione è più vecchia di chiunque l'abbia tenuta.",
		"Una lunga fila di maestri sta dentro questa sola posizione.",
	},
	["cls.warrior.battle.w31.rank.059"] = {
		"Fabbri e calzolai aggiustano le cose picchiandole. Anch'io.",
		"Certi mestieri riparano a martellate. Il mio è uno di quelli. Non ti muovere.",
	},
	["cls.warrior.battle.w31.rank.060"] = {
		"Piedi? Presenti. Presa? Presente. Fegato? Quasi presente.",
		"Appello: piedi, mani, carattere. Tutti presenti.",
	},
	["cls.warrior.battle.w31.rank.061"] = {
		"ruota sulla linea del nemico in punta al piede avanzato, una girata provata finché non ha più bisogno di pensiero.",
		"si gira verso il nemico con una sola rotazione provata, senza passetti.",
	},
	["cls.warrior.battle.w31.rank.062"] = {
		"Guarda bene. Il mestiere sta in piedi così.",
		"Guarda la posizione. È tutta la presentazione.",
	},
	["cls.warrior.battle.w31.rank.063"] = {
		"Dall'inizio, come in cortile. Uno!",
		"Come in cortile, allora. Primo tempo!",
	},
	["cls.warrior.buff.w31.bellow.001"] = {
		"Stringetevi! Prendetevene un po' anche voi!",
		"A chiunque mi abbia sentito: è vostro. Spendetelo bene.",
		"Avvicinatevi e ascoltate! Bene. Adesso siete tutti un po' più cattivi.",
	},
	["cls.warrior.buff.w31.bellow.002"] = {
		"urla, e chi è più vicino prima sussulta e poi, controvoglia, si raddrizza.",
		"ruggisce in mezzo al gruppo, così forte che qualcuno si copre un orecchio.",
	},
	["cls.warrior.buff.w31.bellow.003"] = {
		"Sì, anche voi lì in fondo. Arriva fin lì.",
		"Ne tocca anche a chi si nasconde dietro di me. È un grido generoso.",
	},
	["cls.warrior.buff.w31.bellow.004"] = {
		"Il grido arriva solo a chi è abbastanza vicino da sentirlo. Un buon motivo per starmi accanto.",
		"La portata di un grido: più o meno quella di un insulto. Li voglio tutti lì dentro.",
	},
	["cls.warrior.buff.w31.bellow.005"] = {
		"Il grido ce l'avete tutti addosso. Non lasciatelo svanire stando qui fermi.",
		"Pagato. Usiamolo prima che finisca.",
	},
	["cls.warrior.buff.w31.bellow.006"] = {
		"urla, e qualcuno del gruppo borbotta che era lì a un passo.",
		"si lascia sfuggire un ruggito accanto agli altri e si guadagna un'occhiata stanca da chi era più vicino.",
		"grida, e qualcuno del gruppo si allontana di mezzo passo, con intenzione.",
	},
	["cls.warrior.buff.w31.bellow.007"] = {
		"Non so curare nessuno. So farli colpire più forte per un paio di minuti. È quello che ho da dare.",
		"C'è chi dà guarigione, chi dà fuoco. Io do rumore, e il rumore li rende più forti. Scambio onesto.",
		"Il mio unico dono al gruppo, e mi esce sotto forma di urlo. Mi somiglia.",
	},
	["cls.warrior.buff.w31.bellow.008"] = {
		"Con me! Sentito? Sono le vostre braccia che si fanno più forti!",
		"Ascoltate! Questo è il rumore del prossimo scontro che gira dalla nostra parte.",
	},
	["cls.warrior.buff.w31.bellow.009"] = {
		"si guarda intorno per contare le teste, poi grida, assicurandosi che ognuno sia dentro il suono.",
		"aspetta che i ritardatari si avvicinino prima di urlare, perché nessuno resti a mani vuote.",
	},
	["cls.warrior.buff.w31.bellow.010"] = {
		"Fanno tutti una smorfia. Poi, prima del prossimo attacco, qualcuno chiede sempre se ho già gridato.",
		"Nessuno ringrazia il grido. Ma se me lo dimentico, se ne accorgono tutti.",
	},
	["cls.warrior.buff.w31.shout.001"] = {
		"Aaah! ...Braccia, quello era per voi. Svegliatevi.",
		"Ah! Su, tutte e due!",
	},
	["cls.warrior.buff.w31.shout.002"] = {
		"lancia un urlo verso nessuno in particolare, poi aspetta un attimo, come se si aspettasse una risposta che non arriva.",
		"ruggisce all'aria vuota e piega la testa da un lato, quasi in ascolto di una replica.",
		"ruggisce una volta, poi resta con la testa inclinata, come chi ha bussato e aspetta sulla soglia.",
	},
	["cls.warrior.buff.w31.shout.003"] = {
		"Nessuno da incitare, a parte me. Ha funzionato, fin troppo bene a dirla tutta.",
		"Un grido di raccolta senza nessuno da raccogliere. Vale lo stesso: le braccia l'hanno preso sul serio.",
		"Un solo ascoltatore, e sono io. Ottimo pubblico: non fischia mai.",
	},
	["cls.warrior.buff.w31.shout.004"] = {
		"Quello lo paga la gola. Un raschio là in fondo, come un sassolino nello stivale.",
		"Ho gridato troppo forte. Adesso la voce sembra di qualcun altro, più vecchio e più bisbetico.",
		"Quello ha raschiato all'uscita. Per un po' avrò la voce di un cardine arrugginito.",
	},
	["cls.warrior.buff.w31.shout.005"] = {
		"Gli ultimi avanzi di collera, prima che si raffreddino. Non si butta niente.",
		"Mi è rimasta un po' di rabbia. Meglio gridarla che tenerla a mugugnare.",
		"C'è ancora un po' di furia che sbatacchia qua dentro. Fuori.",
	},
	["cls.warrior.buff.w31.shout.006"] = {
		"si volta dallo scontro ormai chiuso e grida un'ultima volta, spendendo la collera che resta prima che si disperda.",
		"lancia un grido secco sul silenzio, come per strizzare fuori la rabbia che rimane.",
	},
	["cls.warrior.buff.w31.shout.007"] = {
		"Non ho deciso io di gridare. Ha deciso il grido, come il piede che trova un gradino salito cento volte.",
		"Abitudine. La bocca si apre e il rumore esce prima che il pensiero si sia infilato gli stivali.",
		"Scontro finito, bocca aperta, grido fuori. L'ordine non cambia mai.",
	},
	["cls.warrior.buff.w31.shout.008"] = {
		"Prima il grido, poi si va a cercare qualcosa su cui spenderlo.",
		"Fatto. Adesso mi serve solo qualcuno che se lo meriti.",
	},
	["cls.warrior.buff.w31.shout.009"] = {
		"grida, poi si schiarisce la gola con una certa dignità, come se il primo rumore fosse stato di qualcun altro.",
		"ruggisce, poi muove la mascella da una parte all'altra, come per controllare che sia ancora al suo posto.",
	},
	["cls.warrior.buff.w31.shout.010"] = {
		"Non è molto, quello che presta un grido. Un dito di forza in più dietro ogni colpo. Gli scontri si decidono per un dito.",
		"Presta poco. Un filo di spinta in più nelle spalle. E a poco si riduce quasi ogni scontro.",
		"Un regalo piccolo. Ma ho visto scontri decisi da molto meno.",
	},
	["cls.warrior.buff.w31.shout.011"] = {
		"Su! Su, e duro! Che il prossimo venga a sentirmi!",
		"Hrah! Spalle, sveglia! Pugni, chiudetevi!",
		"Rrraaah! Braccia pronte, gambe pronte, e la bocca ha già fatto la sua parte!",
	},
	["cls.warrior.buff.w31.shout.012"] = {
		"pianta i piedi e libera un ruggito che parte basso nel petto ed esce tra i denti stretti.",
		"spinge la testa in avanti e urla, i tendini del collo tesi come corde.",
		"ruggisce di pancia, i pugni che tremano, il suono tirato su da molto più in basso della gola.",
	},
	["cls.warrior.buff.w31.shout.013"] = {
		"Di tutto quello che mi porto dietro, la voce è l'unico pezzo che nessuno mi ha mai fatto pagare per ripararlo.",
		"Nessun fabbro aggiusta una gola rauca. Per fortuna si aggiusta da sola, e gratis.",
	},
	["cls.warrior.buff.w31.shout.014"] = {
		"Se qualcuno l'ha sentito, era per fare colpo. Se no, era allenamento.",
		"C'è qualcuno in ascolto? No? Allora era una prova.",
		"La faccia che ho appena fatto? Nessuno l'ha vista. D'accordo?",
	},
	["cls.warrior.buff.w31.shout.015"] = {
		"grida con i pugni lungo i fianchi e il mento basso, come chi spalanca una porta con la sola voce.",
		"piega appena le ginocchia e urla verso l'alto, come chi solleva un sacco su un carro.",
	},
	["cls.warrior.buff.w31.shout.016"] = {
		"La forza del grido resta nelle braccia un paio di minuti, poi scivola via come un mantello prestato.",
		"Un paio di minuti: questo è il prestito. Niente interessi, niente proroghe.",
		"Non durerà. Non dura mai abbastanza da affezionarcisi.",
	},
	["cls.warrior.buff.w31.shout.017"] = {
		"Niente, niente. Non ce l'avevo con nessuno. Con le braccia, semmai.",
		"Non badateci. Sto solo facendo la voce grossa con i miei muscoli.",
		"Quel rumore? Ero io. Fate pure.",
	},
	["cls.warrior.buff.w31.shout.018"] = {
		"lancia un grido di guerra troppo grande per il momento, poi si dà da fare con una cinghia come se niente fosse.",
		"urla, e nel silenzio che segue sembra un po' {g:sorpreso|sorpresa} dal proprio volume.",
	},
	["cls.warrior.buff.w31.shout.019"] = {
		"Grido qui, e la distanza la copro dopo. La forza viaggia con me fino in fondo.",
		"Grido prima di andare, così le braccia arrivano già sveglie.",
	},
	["cls.warrior.buff.w31.shout.020"] = {
		"Lo sappia chiunque sia a portata d'orecchio: sono {g:pronto|pronta}, e non lo nascondo.",
		"Chiunque ci sia là fuori, quello era il tuo avvertimento.",
		"Avviso onesto, a chi ascolta: sto arrivando.",
	},
	["cls.warrior.buff.w31.shout.021"] = {
		"I maestri insegnano il grido presto. Nessuno insegna quando smettere: chiedetelo a chi ha diviso la tavola con un guerriero.",
		"Il grido si impara alla prima lezione. Tenerlo lontano dalla buona compagnia richiede molto di più.",
	},
	["cls.warrior.buff.w31.shout.022"] = {
		"finisce il grido e resta immobile un istante, lasciando che il suono si assesti nelle spalle come uno zaino ben stretto.",
		"lascia spegnere l'ultimo strascico del grido e assume una postura più squadrata, come se il rumore avesse lasciato qualcosa nelle ossa.",
	},
	["cls.warrior.buff.w31.shout.023"] = {
		"Abbastanza forte? Le braccia dicono di sì. La gola presenta un reclamo.",
		"Era forte abbastanza? A me è sembrato di sì. Le orecchie confermano.",
		"Troppo forte? Non esiste. Chiedete alle mie braccia.",
	},
	["cls.warrior.buff.w31.shout.024"] = {
		"A volte il grido è la prima cosa che dico ad alta voce da parecchio tempo. Strano modo di salutare il mondo.",
		"Lunghi tratti senza nessuno con cui parlare, e poi questo. La mia voce, a tutto volume, che non dice niente.",
	},
	["cls.warrior.buff.w31.shout.025"] = {
		"si massaggia la gola con due dita dopo il grido, come si fa con una nocca indolenzita.",
		"deglutisce un paio di volte dopo il ruggito, per controllare se la voce è sopravvissuta.",
	},
	["cls.warrior.buff.w31.shout.026"] = {
		"Anni di grida hanno consumato la voce fino a farla bassa e ghiaiosa. Il suo lavoro lo fa ancora.",
		"Una volta il grido si incrinava. Troppi scontri da allora: adesso non si incrina più, raschia.",
	},
	["cls.warrior.buff.w31.shout.027"] = {
		"Fare più rumore di quello che arriva dopo: ecco quasi tutto il piano.",
		"Fare più chiasso dei guai. Prima regola dei maestri, e la più semplice.",
	},
	["cls.warrior.buff.w31.shout.028"] = {
		"grida, e il silenzio che torna dopo sembra sedersi un po' più vicino di prima.",
		"lascia andare il grido e lo ascolta assottigliarsi, finché non ne resta altro che un paio di braccia più forti.",
	},
	["cls.warrior.heal.w31.draught.001"] = {
		"Scende densa e si posa in basso, e per un attimo tutto il corpo resta in attesa di vedere cosa farà.",
		"Un sorso lento, pesante. Poi quella pausa strana, breve, prima che il male cominci a cedere.",
	},
	["cls.warrior.heal.w31.draught.002"] = {
		"allenta il tappo col pollice guantato, il che richiede più del dovuto, e beve.",
		"lotta col tappo minuscolo con dita rese goffe dal guanto, la spunta, e manda giù tutto.",
		"si sfila un guanto coi denti per arrivare al tappo, beve, e lo rinfila.",
	},
	["cls.warrior.heal.w31.draught.003"] = {
		"Morire costa più all'incudine di quanto questa costi al banco. Ho fatto i conti, a modo mio.",
		"L'armaiolo si fa pagare ogni volta che cado. L'alchimista ogni volta che non cado. Il secondo conto è più leggero.",
		"Ogni caduta si mangia un pezzo di vita all'armatura. Ogni boccetta un pezzo di borsa. La borsa si riprende prima.",
	},
	["cls.warrior.heal.w31.draught.004"] = {
		"Qualcuno che non incontrerò mai ha pestato le radici e sorvegliato il pentolino. La mia vita è appena passata per le sue mani.",
		"Il lavoro attento di uno sconosciuto, chiuso nel vetro. Me ne fido come di un fabbro mai visto: dal risultato.",
	},
	["cls.warrior.heal.w31.draught.005"] = {
		"Sa di interno d'elmo. Me ne intendo.",
		"Come leccare l'imbottitura di un elmo dopo una lunga marcia. Va bene. Va bene così.",
		"Qualunque cosa ci sia dentro, ha già conosciuto l'interno di un elmo.",
	},
	["cls.warrior.heal.w31.draught.006"] = {
		"Non adesso. Aspetta. Ecco: il nemico prepara il colpo grosso. Bevo mentre è occupato.",
		"Si sceglie il momento in cui il nemico arretra per colpire forte. È quello che lascia spazio per un sorso.",
		"Aspetto il colpo largo, quello per cui il nemico ha bisogno di un istante per raccogliersi. Quell'istante è mio.",
	},
	["cls.warrior.heal.w31.draught.007"] = {
		"cede mezzo passo di terreno, quanto basta, e vuota la fiala prima di riprenderselo.",
		"alza la fiala con la mano libera e lascia la mano dell'arma esattamente dov'era.",
	},
	["cls.warrior.heal.w31.draught.008"] = {
		"Non vince niente. Compra il tempo per vincere, ed è tutto quello che chiedo al vetro.",
		"Nessuna pozione ha mai chiuso uno scontro. Ne sposta solo la fine più in là, dove posso arrivarci prima io.",
		"Il vetro non combatte. Mi tiene solo nello scontro abbastanza da chiuderlo.",
	},
	["cls.warrior.heal.w31.draught.009"] = {
		"A chi l'ha mescolata: grazie. La prossima volta, un filo di miele.",
		"Complimenti all'alchimista. E anche le mie lamentele.",
		"Grazie a chi l'ha distillata. Peccato non abbia mai dovuto assaggiarla.",
	},
	["cls.warrior.heal.w31.draught.010"] = {
		"solleva la boccetta e ne scruta il colore con gli occhi stretti, come se potesse aver cambiato idea, poi beve.",
		"dà alla fiala una breve scossa, guarda il rosso posarsi, e solo allora toglie il tappo.",
	},
	["cls.warrior.heal.w31.draught.011"] = {
		"La carne morta la assorbe come il cuoio secco assorbe l'olio: piano, e senza dire grazie.",
		"Niente calore, si capisce. Solo qualcosa che si stringe, qua e là, come punti allentati che qualcuno torna a tirare.",
		"Si raccoglie in un punto a cui non so più dare un nome, e i guasti si richiudono attorno.",
	},
	["cls.warrior.heal.w31.draught.012"] = {
		"Prima caldo nella pancia, poi giù per le braccia, poi fino alle dita, come una casa accesa stanza per stanza.",
		"Il calore trova il livido peggiore prima di qualsiasi altra cosa. Roba furba, o fortunata.",
	},
	["cls.warrior.heal.w31.draught.013"] = {
		"È l'armatura più economica che mi porto dietro, e sta in una borsa alla cintura.",
		"Vetro e rosso. Costa meno di una corazza nuova, e si indossa più in fretta.",
		"L'unica cosa nella mia attrezzatura che ripara me, invece del contrario.",
	},
	["cls.warrior.heal.w31.draught.014"] = {
		"Potrei sedermi, mangiare e aspettare. Pago l'alchimista proprio per non dovermi sedere.",
		"Il cibo lo farebbe gratis, col tempo. E il tempo è proprio quello che non voglio spendere qui.",
	},
	["cls.warrior.heal.w31.draught.015"] = {
		"beve in tre sorsi prudenti, come si beve qualcosa di troppo caldo, anche se non lo è.",
		"prende la pozione a piccoli sorsi diffidenti, come un soldato a cui uno sconosciuto porge una tazza.",
	},
	["cls.warrior.heal.w31.draught.016"] = {
		"Questa era la mia, per un po'. Il corpo ne accetta solo una certa dose, poi smette di dare retta.",
		"Bevuta. E ora parte il conto: un'altra troppo presto e farebbe solo rimescolare lo stomaco.",
	},
	["cls.warrior.heal.w31.draught.017"] = {
		"Tieni a mente quello che stavi facendo. Sto bevendo.",
		"Un momento. Un po' di educazione.",
		"Aspetta il tuo turno. Sono {g:occupato|occupata}.",
	},
	["cls.warrior.heal.w31.draught.018"] = {
		"Al banco sembrava un furto. A metà di uno scontro, sembrava un affare.",
		"Ho brontolato per il prezzo quando l'ho comprata. Buffo come il brontolio sia sparito.",
		"Cara sullo scaffale, economica nel momento giusto. Strano come vanno queste cose.",
	},
	["cls.warrior.heal.w31.draught.019"] = {
		"beve mentre i colpi continuano ad arrivare, e ognuno non fa che alimentare la furia che {g:gli|le} brucia dentro.",
		"manda giù a denti stretti mentre il nemico continua a colpire, più {g:furioso|furiosa} a ogni colpo incassato.",
	},
	["cls.warrior.heal.w31.draught.020"] = {
		"Ognuna viaggia avvolta in uno straccio, perché non si incrini contro l'armatura. Con il vetro sono più {g:delicato|delicata} che con qualsiasi altra cosa che possiedo.",
		"Le sento tintinnare nello zaino quando cammino. Adesso, un tintinnio in meno.",
	},
	["cls.warrior.heal.w31.draught.021"] = {
		"Il blu per chi lancia fuoco. Il rosso per chi le prende. Indovina io cosa sono.",
		"Ai maghi le boccette blu. Al mio mestiere quelle rosse, con i lividi in omaggio.",
	},
	["cls.warrior.heal.w31.draught.022"] = {
		"C'è uno scontro che avrei perso senza una di queste. Non saprò mai quale, ed è questa la cosa strana.",
		"Ogni boccetta svuotata è una caduta che non è avvenuta. Quelle non si possono contare, nessuno può.",
	},
	["cls.warrior.heal.w31.draught.023"] = {
		"beve, e per un istante tutta la faccia {g:gli|le} si accartoccia, prima di ricordarsi di restare severa.",
		"vuota la fiala e ha un unico brivido dalla testa ai talloni, poi fa finta che non sia successo.",
	},
	["cls.warrior.heal.w31.draught.024"] = {
		"I maestri d'armi dicono di bere a metà, non sull'orlo. Non sono loro a prendere i colpi, ma non hanno torto.",
		"Bevi finché hai ancora le mani per farlo, dicono gli istruttori. Le mie mani sono d'accordo.",
		"Meglio presto che tardi, dicono i sergenti delle esercitazioni. Tardi non ha un secondo tentativo.",
	},
	["cls.warrior.heal.w31.draught.025"] = {
		"Datemi un attimo, sto bevendo. Teneteli occupati.",
		"Pozione. Un momento, nient'altro. Tenetemeli lontani.",
		"Se qualcuno sta curando, tenga le cure per gli altri. Ho la mia boccetta.",
	},
	["cls.warrior.heal.w31.draught.026"] = {
		"Un aiuto che mi sono {g:portato|portata} dietro, tappato e in attesa. Il migliore, quando non c'è nessuno vicino.",
		"Abbastanza spesso l'unico guaritore nei paraggi è quello nella borsa alla cintura. E non discute mai.",
	},
	["cls.warrior.heal.w31.draught.027"] = {
		"si siede sulla prima cosa capace di reggerne il peso e beve piano, lo scontro ormai alle spalle.",
		"beve a scontro finito, senza fretta, rigirandosi fra le dita la fiala vuota.",
	},
	["cls.warrior.heal.w31.draught.028"] = {
		"C'è un'etichetta. È sbavata. Ho bevuto di peggio fidandomi di meno.",
		"Il sigillo è intatto e il colore è giusto. È tutto il controllo che uno scontro concede.",
		"Il tappo ha l'odore giusto. La mia alchimia finisce più o meno qui.",
	},
	["cls.warrior.heal.w31.draught.029"] = {
		"Mi serviva più di quanto mi va di ammettere. Quindi non lo ammetto.",
		"Non guardarmi così. Tutti ne bevono una, prima o poi.",
		"Sì, ne ho bevuta una. E l'argomento finisce qui.",
	},
	["cls.warrior.heal.w31.draught.030"] = {
		"Negli anni ne ho bevute abbastanza da riconoscere le partite buone alla prima goccia. Questa è così così.",
		"Anni di boccette rosse. La mia lingua giudica un alchimista più in fretta di qualunque gilda.",
	},
	["cls.warrior.heal.w31.draught.031"] = {
		"beve in fretta e torna avanti prima che il sapore faccia in tempo ad arrivare.",
		"butta giù la pozione con un solo gesto e accorcia la distanza prima che il nemico finisca di colpire.",
	},
	["cls.warrior.heal.w31.draught.032"] = {
		"Il tremito nella mano libera si ferma per primo. Lo noto sempre prima che il dolore se ne vada.",
		"Prima la mano smette di tremare. Poi il ginocchio. Il dolore è sempre l'ultimo ad andarsene.",
	},
	["cls.warrior.heal.w31.draught.033"] = {
		"A chi pagherà la prossima. Io, probabilmente.",
		"Un brindisi all'affitto dell'alchimista.",
	},
	["cls.warrior.heal.w31.draught.034"] = {
		"Adesso posso permettermi un altro errore. Non due.",
		"Mi compra lo spazio per un colpo storto. Cercherò di non usarlo.",
		"Un errore di margine, comprato e bevuto. Meglio non sprecarlo.",
	},
	["cls.warrior.heal.w31.flask.001"] = {
		"rompe la cera sul collo con l'unghia del pollice e beve, scrollandosi dalle dita le briciole del sigillo.",
		"gratta via il sigillo di cera contro il bordo di una fibbia e beve.",
	},
	["cls.warrior.heal.w31.flask.002"] = {
		"Giù, e adesso viene il peggio: l'attimo prima che faccia effetto, quando il colpo successivo può ancora arrivare prima.",
		"Bevuta. Ora è una gara fra la pozione e il nemico, e io non ho voce in capitolo.",
	},
	["cls.warrior.heal.w31.flask.003"] = {
		"Questa non è una ritirata. È una pausa col tappo.",
		"Non sto cedendo terreno. Do solo qualcosa da fare alla gola.",
		"Chiamala una breve sosta, col vetro dentro.",
	},
	["cls.warrior.heal.w31.flask.004"] = {
		"Prima le riparazioni, poi le pozioni, poi il cibo. In quest'ordine, ogni volta che passo da un mercante. Ecco perché.",
		"Non lascio mai un paese senza qualcuna in tasca. Momenti come questo sono tutta la ragione.",
	},
	["cls.warrior.heal.w31.flask.005"] = {
		"guarda per un momento il vetro vuoto, come per pesare quanto valesse davvero.",
		"fissa un istante la fiala vuota, con un filo di rosso ancora attaccato al fondo, e la ripone senza una parola.",
	},
	["cls.warrior.heal.w31.flask.006"] = {
		"Distillata per i vivi, dai vivi. Il mio corpo la accetta lo stesso, come un ospite che mangia quel che gli mettono davanti.",
		"Gli speziali di Undercity storcerebbero il naso. Non sono loro ad avere un buco fra le costole.",
	},
	["cls.warrior.heal.w31.flask.007"] = {
		"Non sa di niente. Niente sa più di niente. Mi risparmio le lamentele.",
		"Ci si versa dentro e si vede cosa regge. Come sempre.",
	},
	["cls.warrior.heal.w31.flask.008"] = {
		"Ogni taglio che avevo smesso di sentire comincia a prudere mentre si chiude. Adesso so dov'erano tutti.",
		"Trova ferite che avevo scordato. Un graffio al polso, un livido sullo stinco. Un inventario completo.",
		"Le ferite piccole si fanno sentire mentre si chiudono, una per una, come un appello che non ricordavo di aver chiesto.",
	},
	["cls.warrior.heal.w31.flask.009"] = {
		"porta la mano alla cintura senza guardare, trova la fiala al primo colpo, e beve.",
		"tira fuori la pozione e la stappa con un solo gesto esperto, la mano che conosce la strada da sé.",
	},
	["cls.warrior.heal.w31.flask.010"] = {
		"Come svegliarsi nel mezzo dello scontro con gambe nuove e lo stesso nemico. Lo scambio mi sta bene.",
		"È mezzo ricominciare. Il nemico si ricorda ancora quello che mi ha fatto; il mio corpo comincia a scordarselo.",
	},
	["cls.warrior.heal.w31.flask.011"] = {
		"Sì, sto bevendo. No, non ti servirà.",
		"Mi hai guardato bere, vero? Avresti fatto meglio a usare il tempo.",
	},
	["cls.warrior.heal.w31.flask.012"] = {
		"L'errore che mi è costato questo resta un errore. La pozione mi evita solo di pagarlo per intero.",
		"Un passo falso, uno squarcio, una boccetta. La boccetta non cancella il passo falso: quello me lo tengo.",
	},
	["cls.warrior.heal.w31.flask.013"] = {
		"si tappa il naso con due dita come un bambino davanti alla medicina e manda giù.",
		"beve, poi passa un momento a girare la lingua contro i denti, come per far sparire le prove.",
		"strizza gli occhi contro il sapore prima ancora che arrivi.",
	},
	["cls.warrior.heal.w31.flask.014"] = {
		"Il loro mestiere è pazienza sopra un pentolino. Il mio è l'opposto. Meno male che i due mestieri si incontrano da qualche parte, fosse pure in una boccetta.",
		"C'è chi passa una giornata intera su un calderone perché io possa passare un attimo senza morire. Mi pare una giusta divisione del lavoro.",
	},
	["cls.warrior.heal.w31.flask.015"] = {
		"Vale ogni moneta. Non dirlo al mercante.",
		"Troppo cara, e la vale tutta. Tutte e due le cose.",
		"Monete buone, spese bene. Abbastanza raro da dirlo ad alta voce.",
	},
	["cls.warrior.heal.w31.flask.016"] = {
		"si prende di proposito il colpo successivo sull'armatura, in cambio dell'attimo che serve per bere.",
		"offre una spalla al colpo del nemico invece di scansarsi, e beve al riparo di quella.",
	},
	["cls.warrior.heal.w31.flask.017"] = {
		"Con la pozione in azione non resta che stare fermi e sentire le piccole riparazioni, una dopo l'altra.",
		"Un momento immobile, per una volta. Sento il rattoppo in corso, come qualcuno che riordina la stanza in cui mi trovo.",
	},
	["cls.warrior.heal.w31.flask.018"] = {
		"Chi le sigilla, queste cose? È più facile aprire uno scontro che questo tappo.",
		"Ho superato di peggio di un tappo. Per un pelo.",
	},
	["cls.warrior.heal.w31.flask.019"] = {
		"Metà è servita a riparare cose che si sarebbero riparate da sole. L'altra metà ha ripagato il prezzo due volte.",
		"Troppo presto, forse. Meglio una pozione sprecata per un graffio che un graffio che cresce mentre aspetto.",
	},
	["cls.warrior.heal.w31.flask.020"] = {
		"batte una volta la fiala contro l'armatura, piccola abitudine di un brindisi senza compagnia, prima di bere.",
		"solleva la fiala di un dito verso niente di preciso, cortesia da soldato, poi la vuota.",
	},
	["cls.warrior.heal.w31.flask.021"] = {
		"Funziona più piano di un tempo. O sono le ferite a essere più profonde. Dopo tanti anni, difficile dire quale delle due.",
		"Lo stesso rosso, lo stesso prezzo, e un corpo più vecchio che lo accoglie. La boccetta non è cambiata: io sì.",
	},
	["cls.warrior.heal.w31.flask.022"] = {
		"Il male è sistemato. Non sprechiamo quello che è costato.",
		"Rattoppo fatto e pagato. Si prosegue.",
	},
	["cls.warrior.heal.w31.flask.023"] = {
		"Ogni volta, al primo sorso, un piccolo dubbio: e se questa partita fosse sbagliata? Non lo è mai stata. Il dubbio arriva lo stesso.",
		"Bevo e aspetto di scoprire se uno sconosciuto è stato attento. Finora lo è sempre stato.",
	},
	["cls.warrior.heal.w31.flask.024"] = {
		"preme il palmo sulla ferita peggiore e lo tiene lì, sentendola richiudersi sotto la mano.",
		"tiene due dita sul taglio al fianco mentre la pozione agisce, come chi controlla una cucitura.",
	},
	["cls.warrior.heal.w31.flask.025"] = {
		"Bevi, piantati, rispondi.",
		"Manda giù, piedi saldi, e avanti.",
	},
	["cls.warrior.heal.w31.flask.026"] = {
		"Lo stomaco ha le sue opinioni in merito. Le ferite le hanno più rumorose. Vincono le ferite.",
		"La pancia protesta per un momento. Lo fa sempre. Poi si rimette al lavoro come il resto di me.",
		"Le mie interiora votano ogni volta su questa roba. Il voto è sempre risicato.",
	},
	["cls.warrior.heal.w31.flask.027"] = {
		"si appoggia all'arma mentre la pozione scende, e poi, all'improvviso, non ne ha più bisogno.",
		"beve puntellandosi sull'arma, e un attimo dopo se ne stacca come se fosse stata solo un'abitudine.",
	},
	["cls.warrior.heal.w31.flask.028"] = {
		"Il mercante sorrideva quando ne ho comprata un'intera fila. I mercanti sanno chi si farà male.",
		"Chi vende questa roba legge un guerriero a colpo d'occhio: le ammaccature, l'andatura, la cintura vuota.",
	},
	["cls.warrior.heal.w31.flask.029"] = {
		"Tu hai fatto la tua parte. Adesso tocca a me.",
		"Bel lavoro, boccetta. Il resto è mio.",
	},
	["cls.warrior.heal.w31.flask.030"] = {
		"Non c'è tempo per sentirne il sapore. Mi raggiungerà la lingua a scontro finito.",
		"Scoprirò dopo che sapore aveva. Adesso è solo una cosa bagnata che dà fastidio.",
	},
	["cls.warrior.heal.w31.flask.031"] = {
		"lascia ciondolare le braccia mentre la pozione agisce, l'arma appoggiata a una gamba, e aspetta.",
		"resta immobile dopo aver bevuto, il capo chino, a concedere al rattoppo la quiete che sembra chiedere.",
	},
	["cls.warrior.heal.w31.flask.032"] = {
		"Ripara la carne e lascia la furia esattamente dov'era. Bene: quella mi serve.",
		"La furia non beve. Aspetta, calda e paziente, che il corpo la raggiunga.",
	},
	["cls.warrior.heal.w31.flask.033"] = {
		"Tre sorsi. Tanto costa una vita, a quanto pare, al banco giusto.",
		"Nemmeno un bicchiere, e richiude uno squarcio. Certi pasti hanno fatto meno.",
	},
	["cls.warrior.heal.w31.flask.034"] = {
		"Un sottile strato di vetro e la ricetta di uno sconosciuto. In certi scontri non c'è altro fra me e la terra.",
		"Strano dovere l'ora che viene a qualcosa che sta in un pugno.",
		"Gran parte del restare vivi è piccola, fragile, e tappata.",
	},
	["cls.warrior.heal.w31.flask.035"] = {
		"beve a occhi chiusi, come se la pozione funzionasse meglio senza testimoni.",
		"chiude gli occhi per tutto il sorso e li riapre con l'aria un po' meno braccata.",
	},
	["cls.warrior.heal.w31.flask.036"] = {
		"Gli alchimisti non vedono mai il momento in cui il loro lavoro conta. Peccato. Questo ne renderebbe fiero uno.",
		"Se chi l'ha distillata vedesse dove è finita, credo che alzerebbe i prezzi.",
	},
	["cls.warrior.heal.w31.flask.037"] = {
		"Bleah. Ne valeva la pena. Credo.",
		"Schifosa. Efficace. Schifosa.",
	},
	["cls.warrior.heal.w31.flask.038"] = {
		"Una borsa di vetro rosso al fianco. Se qualcuno mi chiedesse che mestiere faccio, risponderebbe già a metà.",
		"C'è chi si porta dietro libri, chi erbe. Quelli come me portano pozioni e le cicatrici che le hanno rese necessarie.",
	},
	["cls.warrior.heal.w31.flask.039"] = {
		"Il sapore sarà ancora sulla lingua al prossimo scontro. Un promemoria, che mi piaccia o no.",
		"Rimane. Molto dopo che la ferita si è chiusa, la bocca sta ancora discutendo col sapore.",
	},
	["cls.warrior.heal.w31.flask.040"] = {
		"solleva la fiala come si solleva una coppa a un banchetto, con gravità, e la vuota fino all'ultima goccia.",
		"svuota la fiala in un solo lungo sorso, il mento alto, con una solennità che il sapore non merita.",
	},
	["cls.warrior.heal.w31.knot.001"] = {
		"chiude la benda con il nodo sull'esterno del braccio, lontano da dove l'impugnatura lo sfregherebbe.",
		"mette il nodo sul dorso dell'avambraccio, fuori dalla presa, e lo schiaccia col pollice.",
		"gira il braccio per fare il nodo sul lato esterno, dove né cinghie né impugnatura lo troveranno.",
	},
	["cls.warrior.heal.w31.knot.002"] = {
		"Va messo dove niente lo strofina, il nodo: non sotto una cinghia, non dove poggia l'impugnatura. Gli istruttori lo dicono come una pignoleria. Non lo è.",
		"Metti il nodo dove te ne dimenticherai. Un nodo che senti è un nodo che prima o poi si scioglie.",
	},
	["cls.warrior.heal.w31.knot.003"] = {
		"fa il nodo, lo esamina, lo disfa, e lo rifà più piatto, con il cipiglio di chi ci tiene fin troppo.",
		"lega, aggrotta la fronte, slega, lega ancora, e solo allora approva con un cenno un nodo che nessuno vedrà mai.",
	},
	["cls.warrior.heal.w31.knot.004"] = {
		"Via il guanto per il nodo. Le dita escono rigide e goffe, poi d'un tratto si ricordano di essere dita.",
		"Mani nude per l'ultimo giro. Le dita intorpidite inciampano due volte, poi trovano il nodo come se non l'avessero mai perso.",
	},
	["cls.warrior.heal.w31.knot.005"] = {
		"strappa per il lungo il capo della striscia, ne fa due code, le gira in versi opposti e le annoda fra loro.",
		"divide a metà l'ultimo palmo di stoffa e annoda le due parti attorno all'arto.",
	},
	["cls.warrior.heal.w31.knot.006"] = {
		"Dividi il capo, incrocia, annoda. Niente spilla, niente fermaglio, niente da far cadere e poi cercare.",
		"Quello a due code è il nodo che gli istruttori di primo soccorso insegnano per primo, e l'ultimo che si dimentica. Basta la stoffa stessa.",
	},
	["cls.warrior.heal.w31.knot.007"] = {
		"ha appena messo i primi giri di stoffa quando arriva un colpo, e la striscia mezza legata si stacca sventolando dal braccio.",
		"un colpo tronca la fasciatura a metà, e la benda resta appesa, inutile, mentre si rialza ad affrontarlo.",
	},
	["cls.warrior.heal.w31.knot.008"] = {
		"Due giri di stoffa e un pugno nelle costole. Va bene. Il nodo può aspettare un nemico più tranquillo.",
		"Fasciarsi con qualcosa che prova ancora a colpirmi era ambizioso. Preso nota. La stoffa dopo.",
	},
	["cls.warrior.heal.w31.knot.009"] = {
		"ruggisce finché il nemico si rannicchia, inebetito dalla paura, poi cade su un ginocchio e si mette la benda prima che si riprenda.",
		"urla finché l'avversario non si rattrappisce, e spende i secondi rubati in una fasciatura rapida e stretta.",
	},
	["cls.warrior.heal.w31.knot.010"] = {
		"Trema pure un po'. Ho una benda da legare.",
		"Resta lì a tremare. Ci metto poco.",
	},
	["cls.warrior.heal.w31.knot.011"] = {
		"Il nodo è il mio modo di misurare il tremito dopo uno scontro. Al primo colpo, tutto tranquillo. Al terzo tentativo, meglio restare a terra ancora un po'.",
		"Se il nodo chiede più tentativi, le mani dicono quello che la faccia tace.",
	},
	["cls.warrior.heal.w31.knot.012"] = {
		"È dritta? Non rispondere. Tiene. Per me è dritta.",
		"Storta, sì. Ma regge, e regge pure chi la porta.",
		"Nodo brutto. Nodo onesto.",
	},
	["cls.warrior.heal.w31.knot.013"] = {
		"Il nodo finisce sempre proprio sopra il livido. La stoffa ha fiuto.",
		"Dovunque lo leghi, il nodo trova il punto più dolente e ci si accomoda, soddisfatto.",
		"Atterra sul punto dolente ogni singola volta. Ho smesso di prenderla sul personale.",
	},
	["cls.warrior.heal.w31.knot.014"] = {
		"Una mano annoda, l'altra regge il capo. Quando sono ferite tutte e due, entra in gioco il ginocchio, e il nodo diventa fantasioso.",
		"Annodare col braccio ferito è una lezione di umiltà. La mano buona lavora, quella malconcia prova a rendersi utile.",
	},
	["cls.warrior.heal.w31.knot.015"] = {
		"piega il gomito sotto la fasciatura nuova, cerca l'unico giro che pizzica e lo allenta con un dito.",
		"piega e distende qualche volta la giuntura fasciata, poi infila un dito sotto un giro che morde troppo.",
	},
	["cls.warrior.heal.w31.knot.016"] = {
		"I nodi delle bende sono l'unica cosa che lego con cura. Chiedete ai lacci dei miei stivali.",
		"Il più bel nodo che farò per un pezzo. Gli stivali sono gelosi.",
		"Guarda che nodo. Un istruttore di primo soccorso piangerebbe. Di gioia, credo.",
	},
	["cls.warrior.heal.w31.knot.017"] = {
		"C'è una piccola soddisfazione tutta mia in un buon nodo. Sotto l'armatura nessuno lo vedrà. Io so che c'è.",
		"Un buon nodo è un orgoglio segreto. Finisce sotto l'armatura e nessuno lo loda mai.",
	},
	["cls.warrior.heal.w31.knot.018"] = {
		"annoda la benda, poi si accorge delle dita appiccicose e se le pulisce, con una certa dignità, sull'interno di uno stivale.",
		"chiude il nodo e cerca dove pulirsi le dita, e dopo qualche riflessione sceglie uno stivale.",
	},
	["cls.warrior.heal.w31.knot.019"] = {
		"La carne morta non si gonfia. Posso stringere la benda quanto voglio e sotto niente protesta. Una delle poche grazie della tomba.",
		"Nessun gonfiore da prevedere, nessun formicolio alle dita ad avvisarmi. Su un braccio di Reietto la benda è stretta quanto decido io.",
	},
	["cls.warrior.heal.w31.knot.020"] = {
		"avvolge la benda sopra una vecchia fila di punti con grande cura, come temendo di tirare via un filo.",
		"fascia la ferita accanto a una cucitura di filo nero, tenendo la stoffa lontana dai punti.",
	},
	["cls.warrior.heal.w31.knot.021"] = {
		"Non fa male. È una questione di principio. Quello che si scioglie, si lega.",
		"Il dolore non c'entra. Quello che penzola va legato, punto.",
	},
	["cls.warrior.heal.w31.knot.022"] = {
		"Gli speziali ci legano addosso i loro nodi, cosette ordinate. I miei sono nodi da campo. La carne non nota la differenza, e io nemmeno.",
		"Lino sopra i punti, punti sopra la carne fredda: tre strati di rammendo, e solo quello in cima è mio.",
	},
	["cls.warrior.heal.w31.knot.023"] = {
		"Le mani dei tauren sono fatte per un manico, non per un nodo. Gli istruttori di primo soccorso di Thunder Bluff dicono che non esistono mani sbagliate, e hanno una grande pazienza.",
		"Un nodo è un lavoro minuto per dita di tauren. Ma un lavoro minuto fatto piano è comunque fatto.",
	},
	["cls.warrior.heal.w31.knot.024"] = {
		"Ogni benda è una macchina con un solo pezzo mobile: il nodo. Va trattata come tale: tensione uniforme, niente gioco, collaudo prima dell'uso.",
		"Avvolgere, tendere, bloccare. Ogni buon congegno gnomesco funziona così, e questo in più guarisce.",
	},
	["cls.warrior.heal.w31.knot.025"] = {
		"Lana, dicono i guaritori nanici, mai lino: la lana tiene caldo il taglio, e il caldo risana. A Ironforge del lino non si sono mai fidati del tutto.",
		"I nani si fasciano con la lana e ci giurano sopra. I guaritori di Ironforge dicono che il lino è per chi non conta di farsi male una seconda volta.",
	},
	["cls.warrior.heal.w31.knot.026"] = {
		"chiude il nodo senza dare l'idea di pensarci: le dita lavorano mentre lo sguardo è altrove.",
		"lega senza abbassare gli occhi, le mani che vanno da sole, come succede quando un gesto è stato ripetuto abbastanza.",
	},
	["cls.warrior.heal.w31.knot.027"] = {
		"resta a terra finché la benda non ha dato tutto, e un attimo di più, quasi per cortesia verso la stoffa.",
		"aspetta la fine della fasciatura e indugia un poco oltre, prima di alzarsi.",
	},
	["cls.warrior.heal.w31.knot.028"] = {
		"Certi tagli una benda li chiude. Altri li nasconde soltanto fino al prossimo guaritore. So di che tipo è questo, e lo lego allo stesso modo.",
		"Il lino chiude un taglio. Con uno profondo non può discutere. Lo lego con cura lo stesso, per rispetto.",
	},
	["cls.warrior.heal.w31.knot.029"] = {
		"Legata. Bene. In piedi.",
		"Nodo fatto. Mi alzo.",
		"Questa resta al suo posto. Si va.",
	},
	["cls.warrior.heal.w31.knot.030"] = {
		"dà al nodo finito uno strattone secco, poi un altro, come se gli dovesse dei soldi.",
		"tira il nodo due volte, con sospetto, come si saggia la stretta di mano di uno sconosciuto.",
		"saggia il nodo con uno strattone così secco da strapparsi una smorfia, e annuisce come se la smorfia fosse la prova.",
	},
	["cls.warrior.heal.w31.knot.031"] = {
		"Stringere il nodo è il momento in cui decido che lo scontro è finito davvero. Prima resto in ascolto dei passi.",
		"Non credo che uno scontro sia finito finché il nodo non è legato. Poi ci credono anche le spalle.",
	},
	["cls.warrior.heal.w31.knot.032"] = {
		"Ecco. La cosa più ordinata che ho addosso, e tiene insieme il resto.",
		"Bel nodo pulito. L'unica cosa pulita di me, al momento.",
	},
	["cls.warrior.heal.w31.knot.033"] = {
		"lavora il nodo con dita tozze ed esperte: niente di elegante, tutto sicuro.",
		"chiude la fasciatura con gesti brevi e squadrati, mani da artigiano su un lavoro piccolo.",
	},
	["cls.warrior.heal.w31.knot.034"] = {
		"Strano mestiere, il mio: metà è imparare ad aprire gli altri, l'altra metà imparare a richiudermi.",
		"Mi hanno insegnato a fare ferite e a fasciarle. La seconda lezione è stata più breve, e più utile.",
	},
	["cls.warrior.heal.w31.knot.035"] = {
		"scioglie una vecchia benda irrigidita, la lascia cadere e ne lega una nuova al suo posto, senza storie.",
		"taglia via una fasciatura sporca, la lascia cadere e rifascia il punto con stoffa pulita.",
	},
	["cls.warrior.heal.w31.knot.036"] = {
		"Un capo sciolto che penzola dalla benda: temo che mi ricorderanno così. Infilalo dentro. Un po' di dignità.",
		"Infila il capo. Chi si trascina dietro un filo di lino come lo spago di un aquilone non ispira nessuno.",
	},
	["cls.warrior.heal.w31.knot.037"] = {
		"tiene fermo il capo della benda col mento, con un gomito e con molta forza di volontà, mentre l'altra mano annoda.",
		"blocca il capo libero col gomito, annoda con una mano sola e si lascia sfuggire un versetto di trionfo appena poco dignitoso.",
	},
	["cls.warrior.heal.w31.knot.038"] = {
		"Destra sopra sinistra, poi sinistra sopra destra. Gli istruttori lo ripetono finché suona come una cadenza di marcia, e tiene altrettanto bene.",
		"Incrocia da una parte, poi dall'altra, o il nodo scivola. Gli istruttori hanno cento regole: questa non la infrango mai.",
	},
	["cls.warrior.heal.w31.linen.001"] = {
		"All'istruttore di primo soccorso non importava niente dei miei scontri. Guardava le mani e diceva: più stretto, più in basso.",
		"Chi insegna il primo soccorso non chiede chi hai battuto. Chiede se la fascia parte da sotto il taglio.",
	},
	["cls.warrior.heal.w31.linen.002"] = {
		"si sistema con le spalle contro qualcosa di solido prima del primo giro di stoffa, e tiene d'occhio il lato scoperto.",
		"sceglie un punto con un muro alle spalle, si siede, e solo allora srotola la benda.",
		"sceglie dove sedersi con la stessa cura con cui sceglie dove piantarsi in uno scontro, poi comincia a fasciare.",
	},
	["cls.warrior.heal.w31.linen.003"] = {
		"A cuccia. Resta lì. Così si fa.",
		"Giù. Resta giù. Niente premio per chi si agita.",
		"Nessuno si alzi. Soprattutto io.",
	},
	["cls.warrior.heal.w31.linen.004"] = {
		"Per qualche secondo l'arma resta accanto a me, intatta, e le mani hanno un lavoro più gentile. Sembra di prendere in prestito la vita di qualcun altro.",
		"Le mani che stringevano l'impugnatura ora avvolgono stoffa. Sono le stesse mani. Sembrano quasi sollevate.",
	},
	["cls.warrior.heal.w31.linen.005"] = {
		"La lana pizzica, il lino scivola. Da qualche parte esiste la stoffa perfetta per le bende, e qualcuno ci va a ballare.",
		"Il lino scivola, la lana gratta. Alla comodità ho rinunciato: mi basta che si chiuda.",
		"Il lino per i tagli piccoli, la lana per quelli brutti, e contro il grattare della lana non c'è rimedio che tenga.",
	},
	["cls.warrior.heal.w31.linen.006"] = {
		"La guarigione arriva a pezzetti, mentre la stoffa lavora. Se ti alzi in anticipo, gli ultimi pezzi vanno persi.",
		"Paga a rate, una benda: un poco ogni secondo. Alzati prima della fine e il resto rimane nella stoffa.",
		"Se ho fretta alla fine, la fine la perdo. L'ultima parte una benda la dà solo a chi la aspetta.",
	},
	["cls.warrior.heal.w31.linen.007"] = {
		"si mette in ginocchio su una gamba per fasciarsi lo stinco, e appoggia il rotolo sull'altro ginocchio.",
		"si abbassa su un ginocchio, posa il rotolo di stoffa sull'altro e si fascia la gamba con giri rapidi e piatti.",
	},
	["cls.warrior.heal.w31.linen.008"] = {
		"È la ferita a decidere come mi siedo. Un braccio mi lascia in ginocchio. Una coscia mi mette per terra come un bambino alla fiera.",
		"Dov'è il taglio, lì si decide la posa. Avambraccio: con dignità. Polpaccio: per terra nella polvere, stivali in avanti.",
	},
	["cls.warrior.heal.w31.linen.009"] = {
		"Chiedimelo fra qualche secondo. Adesso sono un mobile.",
		"Non parlatemi. Sono una fasciatura con delle gambe.",
		"Un momento. Sto facendo la cosa sensata, e richiede concentrazione.",
	},
	["cls.warrior.heal.w31.linen.010"] = {
		"Nel primo soccorso non ci sono racconti di guerra. Gli istruttori spiegano dove passano i vasi grossi e quando un taglio è troppo profondo. Niente di più utile, per chi combatte.",
		"Nessuno racconta gesta eroiche sul primo soccorso. Le lezioni parlano di pressione, di stoffa pulita, dei punti in cui un taglio diventa serio.",
	},
	["cls.warrior.heal.w31.linen.011"] = {
		"per la durata di una fasciatura ha un'aria quasi serena: a terra, la testa china, le mani occupate con della semplice stoffa.",
		"tace mentre la benda lavora, a capo chino, come chi rammenda una manica accanto al fuoco.",
	},
	["cls.warrior.heal.w31.linen.012"] = {
		"Prima si puliscono i bordi, poi la stoffa. È l'ordine degli istruttori, e le mani lo rispettano anche quando il taglio reclama la benda subito.",
		"Pulisci, guarda, poi copri. Se copri subito, non saprai mai cosa c'è sotto.",
		"Via lo sporco, e solo dopo la stoffa. Se fasci lo sporco dentro, dicono gli istruttori, lì resta, e torna con gli amici.",
	},
	["cls.warrior.heal.w31.linen.013"] = {
		"Copritemi qualche secondo. Mi sto fasciando.",
		"Guardatemi il fianco un momento. Sto mettendo la benda.",
		"Nessuno tiri dentro altro: ho la benda in mano.",
	},
	["cls.warrior.heal.w31.linen.014"] = {
		"Chi cura ha di meglio su cui spendersi che un taglio che so fasciare da me. Il lino costa poco. La sua attenzione no.",
		"Il tempo di chi guarisce va alle ferite che ne hanno bisogno. A questa bastano stoffa e un attimo a terra, e me la cavo da me.",
	},
	["cls.warrior.heal.w31.linen.015"] = {
		"si gira a metà dagli altri per fasciare il taglio, come se medicarsi in compagnia fosse un po' sconveniente.",
		"si apparta un poco dal gruppo per bendarsi, e con un cenno allontana chiunque si avvicini.",
	},
	["cls.warrior.heal.w31.linen.016"] = {
		"La seta sta più piatta della lana e non fa grinze sul gomito. Strano, le cose su cui ho cominciato ad avere un'opinione.",
		"Con la seta la benda segue la giuntura invece di contrastarla. Non pensavo che mi importasse. Mi importa.",
	},
	["cls.warrior.heal.w31.linen.017"] = {
		"Un sarto farebbe una smorfia a vedere la seta tagliata a strisce per questo. Ma il buco nel braccio non ce l'ha il sarto.",
		"Seta su un taglio. Da qualche parte un mercante di stoffe sente un brivido e non sa perché.",
	},
	["cls.warrior.heal.w31.linen.018"] = {
		"Seta. Che eleganza. Questo taglio sta facendo carriera.",
		"Guarda qua: seta. La ferita più elegante che abbia mai avuto.",
	},
	["cls.warrior.heal.w31.linen.019"] = {
		"posa sul taglio un tampone di tessuto magico piegato due volte, e ci avvolge sopra il resto con l'economia che viene solo da una lunga abitudine.",
		"piega un quadrato di tessuto magico, lo tiene fermo col pollice e lo fissa senza sprecare un solo giro.",
	},
	["cls.warrior.heal.w31.linen.020"] = {
		"Il tessuto magico si piega più piccolo della lana e tiene meglio il nodo. È tutta la magia che gli chiedo.",
		"Non c'è niente di arcano in una benda di tessuto magico, checché ne dica il nome. È stoffa che mantiene la forma.",
	},
	["cls.warrior.heal.w31.linen.021"] = {
		"Le mie bende hanno salito i gradi della stoffa insieme a me, dal lino fino a questa. I tagli, purtroppo, hanno tenuto il passo.",
		"Con gli anni la stoffa nel mio zaino si è fatta più fine. Le ferite che copre sono peggiorate allo stesso ritmo.",
	},
	["cls.warrior.heal.w31.linen.022"] = {
		"Tessuto runico, tagliato a strisce. Ogni sarto che conosco mi farebbe impiccare.",
		"Tessuto runico su un graffio. Non ditelo ai sarti.",
	},
	["cls.warrior.heal.w31.linen.023"] = {
		"Tessuto runico: spesso e morbido come nient'altro di mio. Strano lusso, mettere la stoffa più fine che abbia mai toccato sulla parte più brutta di me.",
		"La stoffa migliore che porto finisce sulle ferite, non addosso. È l'idea di eleganza di chi combatte.",
	},
	["cls.warrior.heal.w31.linen.024"] = {
		"fascia la ferita col tessuto runico: la trama pesante basta in pochi giri larghi, dove col lino ne servirebbero una dozzina.",
		"avvolge sulla ferita il tessuto runico in tre giri larghi e infila il capo sotto, senza nodo.",
	},
	["cls.warrior.heal.w31.linen.025"] = {
		"Sedersi allo scoperto per fasciare un taglio, da lontano, sembra debolezza. Da vicino è solo contabilità ben tenuta.",
		"Da lontano pare una resa. È solo un momento per far quadrare i conti.",
	},
	["cls.warrior.heal.w31.linen.026"] = {
		"Questi secondi di immobilità sono quanto di più vicino alla quiete abbia nella giornata. Li ha comprati una ferita. Me li prendo lo stesso.",
		"Strano che i momenti più quieti che mi capitano arrivino avvolti attorno a un taglio.",
	},
	["cls.warrior.heal.w31.linen.027"] = {
		"misura la benda lungo la coscia, ripiega quel che non servirà, e comincia dal lato lontano del taglio.",
		"srotola un tratto di stoffa, lo misura a occhio sulla ferita e lo strappa un palmo più lungo, come consigliano gli istruttori.",
	},
	["cls.warrior.heal.w31.linen.028"] = {
		"Quello che una benda restituisce è un filo d'acqua. La voglia di rialzarmi è una piena. Solo uno dei due sta dalla mia parte.",
		"Ogni parte di me vuole alzarsi. La stoffa vuole qualche secondo. Vince la stoffa, perché ha ragione.",
		"Le ginocchia vogliono tirarsi su. La stoffa vuole ancora un po'. Do ragione alla stoffa, controvoglia.",
	},
	["cls.warrior.heal.w31.linen.029"] = {
		"siede per terra con la benda a metà e fissa torvo il nulla, come a sfidare il mondo a interrompere.",
		"lancia occhiate truci da sopra la fasciatura a metà, avviso chiaro a chiunque di non cominciare niente.",
	},
	["cls.warrior.heal.w31.linen.030"] = {
		"Un sarto ha fatto la stoffa, io ho fatto la benda, la benda mi rimette in piedi. Una catena corta di mestieri, e onesta in ogni anello.",
		"Qualcuno l'ha tessuta, io l'ho tagliata e piegata, e adesso mi tiene insieme. Mi piace quante poche mani ci siano di mezzo.",
	},
	["cls.warrior.heal.w31.linen.031"] = {
		"Una benda, un attimo a terra, e si riparte.",
		"Stoffa addosso, secondi contati, in piedi. Questa è la regola.",
	},
	["cls.warrior.heal.w31.linen.032"] = {
		"Una benda è una confessione scritta in stoffa: mi hanno colpito abbastanza forte da fermarmi. Alla stoffa posso confessarlo.",
		"La fasciatura non la vede nessuno, a parte me. È l'unico posto dove posso dire: questa ha fatto male.",
	},
	["cls.warrior.heal.w31.linen.033"] = {
		"allenta una fibbia per far passare la benda sotto l'armatura, poi deve lottare per richiuderla sopra la stoffa in più.",
		"infila la fasciatura sotto una cinghia dell'armatura, e la cinghia, richiusa, chiede un buco più in là di prima.",
	},
	["cls.warrior.heal.w31.linen.034"] = {
		"La benda va sotto l'armatura, mai sopra. Sopra è una fascia da parata, e nessuno è mai guarito con una fascia da parata.",
		"La stoffa a contatto con la pelle, l'armatura sopra. Al contrario fa solo scena.",
	},
	["cls.warrior.heal.w31.linen.035"] = {
		"Con la stoffa le dita sono più svelte di un tempo. Hanno imparato mentre il resto di me era occupato con l'arma.",
		"Strada facendo le mani sono diventate brave in questo, senza dirmi niente.",
	},
	["cls.warrior.heal.w31.linen.036"] = {
		"Nessuno scriverà una ballata su questa parte. Meglio così: le rime con 'benda' sarebbero tremende.",
		"Gli eroi delle canzoni non si siedono mai a fasciarsi. Devono fare carriere molto brevi.",
	},
	["cls.warrior.heal.w31.linen.037"] = {
		"strappa il lino dal rotolo con un suono breve e lacerante, che nel silenzio sembra fortissimo.",
		"stacca una striscia dal rotolo, e per un attimo lo strappo della stoffa è la cosa più rumorosa che ci sia.",
	},
	["cls.warrior.heal.w31.linen.038"] = {
		"La stoffa preme, il dolore risponde, poi a ogni giro si fa più quieto. Una discussione che vinco sempre, piano piano.",
		"Ogni giro di lino convince il male a calmarsi un po' di più. E lui non risponde mai così forte.",
	},
	["cls.warrior.heal.w31.linen.039"] = {
		"Lino. Economico, brutto, e mai una volta che abbia deluso.",
		"Il buon vecchio lino. Non piace a nessuno, salva tutti.",
		"Stoffa semplice, nodo semplice, fortuna semplice. Le prendo tutte e tre.",
	},
	["cls.warrior.heal.w31.linen.040"] = {
		"Dopo il lino viene la lana, nel primo soccorso come in sartoria: giri più spessi, meno numerosi, e un'attesa più lunga per una guarigione più grande.",
		"Gli istruttori ti passano dal lino alla lana quando le mani smettono di sprecare stoffa. La lana perdona meno e restituisce di più.",
	},
	["cls.warrior.lowhp.w31.brink.001"] = {
		"Costole a sinistra: protestano. Braccio destro: risponde. Gambe: presenti. Avanti così.",
		"Conta veloce. Braccia a posto, gambe a posto, il resto protesterà dopo.",
		"Inventario: due braccia che rispondono, due gambe che reggono. Basta per combattere.",
	},
	["cls.warrior.lowhp.w31.brink.002"] = {
		"Si è strappato qualcosa. Non l'armatura. Mh.",
		"Quella era una costola. Mi mancherà, dopo.",
		"Questo l'ho sentito scricchiolare. Immagino anche tu.",
	},
	["cls.warrior.lowhp.w31.brink.003"] = {
		"saggia il peso sulla gamba ferita, sente che regge e pianta lì il piede.",
		"sposta la guardia dal lato ferito senza cedere un solo passo.",
	},
	["cls.warrior.lowhp.w31.brink.004"] = {
		"La fiala rossa è alla cintura, dove la mano sa trovarla. Fra poco.",
		"Una pozione di cura farebbe comodo, adesso. Prima mi serve un varco abbastanza lungo per berla.",
		"La pozione c'è. Quello che manca è un momento per allungare la mano.",
	},
	["cls.warrior.lowhp.w31.brink.005"] = {
		"Una benda chiede immobilità, e questo qui non me ne concede. Dopo, allora.",
		"Ho bende pulite nello zaino. Inutili finché qualcosa continua a colpirmi.",
	},
	["cls.warrior.lowhp.w31.brink.006"] = {
		"incassa il colpo su uno spallaccio che si piega, si ammacca e non cede.",
		"si gira perché il colpo seguente cada sull'armatura e non su ciò che le resta da proteggere.",
		"lascia che uno spallaccio ammaccato prenda il colpo per cui è stato forgiato.",
	},
	["cls.warrior.lowhp.w31.brink.007"] = {
		"Il braccio è intorpidito. Ma è ancora mio. Basta così.",
		"Non sento la mano sinistra. Tiene lo stesso, brava.",
	},
	["cls.warrior.lowhp.w31.brink.008"] = {
		"Niente sangue da perdere, solo punti da strappare. Li conterò dopo.",
		"I morti non svengono. Cado solo se cedono le giunture, e le giunture tengono.",
	},
	["cls.warrior.lowhp.w31.brink.009"] = {
		"perde un lembo di pelle morta sotto il colpo e non lo degna di uno sguardo.",
		"sente aprirsi una cucitura nella propria carne e continua a battersi attraverso lo squarcio.",
		"lascia un brandello di sé sull'arma nemica e si fa avanti lo stesso.",
	},
	["cls.warrior.lowhp.w31.brink.010"] = {
		"Si è staccato qualcosa. Lo raccolgo dopo.",
		"Colpisci ancora lì e mi stacchi il braccio intero. Non farti venire idee.",
	},
	["cls.warrior.lowhp.w31.brink.011"] = {
		"Le dita dei piedi dentro gli stivali: le sento. Allora posso ancora reggermi.",
		"I piedi sono ancora miei. Tutto quello che c'è sopra si può trattare.",
		"Talloni giù, peso in avanti. I piedi sanno il loro lavoro anche se il resto lo scorda.",
	},
	["cls.warrior.lowhp.w31.brink.012"] = {
		"piega le dita della mano libera una per una, come per ricontarle.",
		"fa ruotare piano una spalla rigida fra un colpo e l'altro; la spalla obbedisce, controvoglia.",
	},
	["cls.warrior.lowhp.w31.brink.013"] = {
		"Il dolore fa rapporto da tre punti insieme. Ricevuto. Aspettate il vostro turno.",
		"Mi arrivano notizie da ogni parte nello stesso istante. Tutte annotate. Ora zitti.",
		"Anca, polso, fianco. Tre messaggeri, un solo messaggio. L'ho letto.",
	},
	["cls.warrior.lowhp.w31.brink.014"] = {
		"Ahi. Quel colpo aveva il mio nome sopra. Scritto male, per fortuna.",
		"Ahi. Sì. Ahi. Continuiamo, va'.",
		"Uff. Questo me lo ritroverò addosso per una settimana.",
	},
	["cls.warrior.lowhp.w31.brink.015"] = {
		"strizza l'occhio pesto e tiene il nemico dal lato buono.",
		"gira appena la testa, così a guardare è l'occhio che funziona ancora.",
	},
	["cls.warrior.lowhp.w31.brink.016"] = {
		"Una fibbia è volata via. La cinghia penzola. Il pezzo però resta su. Va bene così.",
		"L'imbottitura è schiacciata dal lato ferito. Sta ancora fra me e il prossimo colpo.",
		"A quel pezzo resta una sola cinghia. Basta a tenerlo dove serve.",
	},
	["cls.warrior.lowhp.w31.brink.017"] = {
		"Le gambe vogliono parlarmi. Dopo, gambe.",
		"Gambe, vi sento. Non adesso.",
	},
	["cls.warrior.lowhp.w31.brink.018"] = {
		"Bere in mezzo allo scontro vuol dire togliere una mano dall'arma. Scegli tu il momento, o lo sceglie lui.",
		"La fiaschetta c'è, se si arriva a tanto. Non si è arrivati lì. Per poco.",
		"Una pozione costa un istante che non ho. Quando il nemico arretra, quello è l'istante.",
	},
	["cls.warrior.lowhp.w31.brink.019"] = {
		"sente la corazza suonare piatta sotto il colpo, e ci resta dentro.",
		"sente saltare un rivetto; il resto della corazza serra i ranghi attorno al vuoto.",
		"continua a battersi nella corazza storta da un lato, mentre l'acciaio fa l'ultimo lavoro onesto.",
	},
	["cls.warrior.lowhp.w31.brink.020"] = {
		"Mi sono {g:morso|morsa} la lingua. Fra tutto, è quella che brucia.",
		"Mi sono {g:morso|morsa} la lingua. Il resto, chissà perché, fa meno male.",
	},
	["cls.warrior.lowhp.w31.brink.021"] = {
		"Sdraiarsi sarebbe più facile. Il più facile non è in vendita.",
		"Il terreno è lì, paziente. Anch'io lo sono, ma in piedi.",
		"Laggiù c'è il riposo. Quassù c'è lo scontro. Servo quassù.",
	},
	["cls.warrior.lowhp.w31.brink.022"] = {
		"sente un dente che si muove e serra la mascella sopra.",
		"muove la mascella una volta, come per controllare che si apra ancora, e la richiude con forza.",
	},
	["cls.warrior.lowhp.w31.brink.023"] = {
		"Il lato sinistro si irrigidisce. Combatti col destro, allora. Piccole correzioni.",
		"Metà di me rallenta. L'altra metà dovrà essere svelta per due.",
		"Appoggiati al lato buono. Ogni corpo ne ha uno, anche questo, anche adesso.",
	},
	["cls.warrior.lowhp.w31.brink.024"] = {
		"Ferito, sì. Finito, no. Sono parole diverse.",
		"Una ferita non è la fine. Impara la differenza.",
	},
	["cls.warrior.lowhp.w31.brink.025"] = {
		"sbatte le palpebre su un velo rosso e ritrova il nemico dove l'aveva lasciato.",
		"lascia colare il sangue dal mento e non alza una mano per fermarlo.",
	},
	["cls.warrior.lowhp.w31.brink.026"] = {
		"Dopo sarò un unico grande livido. La parola importante è dopo.",
		"La rigidità di domani è già prenotata. Ho tutta l'intenzione di esserci.",
	},
	["cls.warrior.lowhp.w31.brink.027"] = {
		"Attento all'armatura. Sto ancora pagando l'ultima riparazione.",
		"Piano! Quel pezzo vale più di te.",
		"Lo sai quanto chiede un fabbro per quell'ammaccatura?",
	},
	["cls.warrior.lowhp.w31.brink.028"] = {
		"blocca il braccio ferito contro il fianco e combatte con una mano sola, senza storie.",
		"tiene stretto il braccio offeso e regge tutta l'arma con quello buono.",
	},
	["cls.warrior.lowhp.w31.brink.029"] = {
		"I contorni si fanno molli. Non gli occhi: i pensieri. Allora tienila semplice.",
		"I pensieri arrivano lenti e pesanti. Pazienza. Per combattere ne bastano pochi.",
		"Ho la testa piena di lana. Per fortuna alle mani non è mai servita.",
	},
	["cls.warrior.lowhp.w31.brink.030"] = {
		"Riesco ancora a sollevarla. È l'unica domanda che conta.",
		"Pesa. La sollevo lo stesso.",
	},
	["cls.warrior.lowhp.w31.brink.031"] = {
		"si muove più piano, ora, ma ogni gesto arriva dove voleva.",
		"mette meno forza in ogni passo, e non ne spreca nemmeno un po'.",
	},
	["cls.warrior.lowhp.w31.brink.032"] = {
		"Questo corpo ha smesso da tempo di soffrire come i vivi. Adesso mi dice solo cosa si è rotto.",
		"Il dolore è il lamento dei vivi. Il mio è un elenco. Corto, per ora.",
	},
	["cls.warrior.lowhp.w31.brink.033"] = {
		"L'impugnatura scivola e si allenta. Rimettila a posto: pollice sopra, palmo piatto, chiudi.",
		"La mano scivola sul manico. Accorcia di un dito e fermala.",
	},
	["cls.warrior.lowhp.w31.brink.034"] = {
		"Mi hai aperto un po'. Non aspettarti ringraziamenti.",
		"Bel lavoro. Pessime maniere.",
	},
	["cls.warrior.lowhp.w31.brink.035"] = {
		"continua a battersi con un bracciale spaccato a metà, i pezzi ancora attaccati a una cinghia.",
		"lascia cadere un guanto allentato e stringe l'impugnatura a mano nuda.",
	},
	["cls.warrior.lowhp.w31.brink.036"] = {
		"Se arretro per bere, lui avanza. La pozione aspetta i suoi passi, non i miei.",
		"Non ancora la fiaschetta. Quella è per quando non resta altro. Qualcos'altro resta.",
	},
	["cls.warrior.lowhp.w31.brink.037"] = {
		"Stare in piedi è il mio mestiere. Lo sto facendo.",
		"Resto su. Tutto il piano è questo, e mi piace.",
	},
	["cls.warrior.lowhp.w31.brink.038"] = {
		"ondeggia, si corregge, ondeggia meno e torna in guardia.",
		"scivola di mezzo passo di lato, se ne accorge e rientra.",
	},
	["cls.warrior.lowhp.w31.brink.039"] = {
		"Ogni parte di me ha la sua opinione sul fermarsi. Nessuna ha diritto di voto.",
		"Ginocchia, schiena, spalle: un intero consiglio di lamentele. Seduta tolta.",
	},
	["cls.warrior.lowhp.w31.brink.040"] = {
		"Perdo un po'. Non farci caso. Io non ce lo faccio.",
		"Questo andrà ricucito. Ricordamelo, se me ne scordo.",
	},
	["cls.warrior.lowhp.w31.brink.041"] = {
		"si muove come insegnano le vecchie ferite: niente di largo, sprecato o bello.",
		"combatte con l'economia di un corpo che è già stato ferito così tante altre volte.",
	},
	["cls.warrior.lowhp.w31.brink.042"] = {
		"Le vecchie ferite si svegliano per spiare le nuove. Tornate a dormire.",
		"Ogni cicatrice che ho ha scelto questo momento per farsi sentire. Anni di cicatrici. Che baccano.",
	},
	["cls.warrior.lowhp.w31.brink.043"] = {
		"Risponde ancora, questo corpo. Chiedigli qualcosa di più difficile.",
		"Si muove ancora tutto quello che mi serve. Il resto è decorazione.",
	},
	["cls.warrior.lowhp.w31.brink.044"] = {
		"porta l'altra mano sull'impugnatura: una sola non la tiene più dritta.",
		"alza la mano libera a sostenere il peso dell'arma, e la punta smette di tremare.",
	},
	["cls.warrior.lowhp.w31.brink.045"] = {
		"Il peggio l'ha preso l'armatura. Dopo ringrazierò il fabbro, come si deve.",
		"Quello sarebbe passato attraverso la pelle. Ha trovato il metallo, invece. Buon metallo.",
	},
	["cls.warrior.lowhp.w31.brink.046"] = {
		"Mi hanno {g:ricucito|ricucita} mani migliori delle tue. Alla lettera.",
		"I guaritori hanno un nome per questo genere di disastro. Poco educato.",
	},
	["cls.warrior.lowhp.w31.brink.047"] = {
		"si abbassa, una cosa più piccola e più dura da finire.",
		"si accuccia con l'arma di traverso, un muro che ha deciso di restare su.",
	},
	["cls.warrior.lowhp.w31.brink.048"] = {
		"Ci siamo vicini. Da vicino si può ancora combattere.",
		"Ecco quanto si arriva vicino. Vicino non vuol dire arrivato.",
	},
	["cls.warrior.lowhp.w31.brink.049"] = {
		"sente il calore abbandonare le mani e stringe più forte per compensare.",
		"impallidisce sotto la sporcizia, e la guardia non scende di un dito.",
	},
	["cls.warrior.lowhp.w31.brink.050"] = {
		"Tre incrinate, una piegata, il resto funziona. Basta.",
		"Braccio bene, gamba bene, fianco malissimo. Due su tre.",
		"A occhio funziona più roba di quanta no. Si continua.",
	},
	["cls.warrior.lowhp.w31.brink.051"] = {
		"Dammi un momento libero e ti mostro a cosa serve una pozione.",
		"Fai un passo indietro, per favore? Avrei sete.",
		"Ho una fiaschetta con dentro la tua sconfitta. Mi serve solo un attimo.",
	},
	["cls.warrior.lowhp.w31.brink.052"] = {
		"Tieni, armatura. Ancora un po'.",
		"Fibbie, tenete. Guadagnatevi la paga.",
		"Chiunque abbia ribattuto questi rivetti, ti devo da bere.",
	},
	["cls.warrior.lowhp.w31.brink.053"] = {
		"No. Io resto su.",
		"Spiacente, cadere adesso non mi va.",
		"Mi siedo dopo. Non prima.",
	},
	["cls.warrior.lowhp.w31.brink.054"] = {
		"Taglia pure. Qui dentro non c'è niente che sanguini.",
		"Sono {g:morto|morta} da più tempo di quanto tu ci stia provando. Insisti pure.",
		"Cedono i punti di sutura. Il rancore no.",
	},
	["cls.warrior.lowhp.w31.brink.055"] = {
		"Le gambe funzionano ancora. Brutta notizia per te.",
		"Le mani si chiudono ancora tutte e due. Dovresti preoccupartene.",
		"Riesco ancora ad alzarla e a fartela cadere addosso. E lo farò.",
	},
	["cls.warrior.lowhp.w31.brink.056"] = {
		"Perdo sangue. E la pazienza ancora più in fretta.",
		"Da dove viene quello, di sangue ce n'è ancora. Più o meno.",
		"Ti sto sanguinando sui piedi. Scusa. No, non è vero.",
	},
	["cls.warrior.lowhp.w31.brink.057"] = {
		"Qui nessuno ha tempo di fasciare niente. Prima si combatte.",
		"Questa la fascio per bene dopo. Prima tu.",
		"Le bende dopo. Adesso tu.",
	},
	["cls.warrior.lowhp.w31.brink.058"] = {
		"Le mie giunture hanno visto troppi scontri per arrendersi su questo.",
		"Ossa vecchie, armatura vecchia, carattere vecchio. Reggono tutti e tre.",
		"Ogni dolore che ho è più vecchio di te. Non si spaventano.",
	},
	["cls.warrior.lowhp.w31.edge.001"] = {
		"Eccola, la paura. Fredda nello stomaco, come previsto. Va bene: può stare a guardare.",
		"È arrivata la paura. La conosco di vista ormai: per lei niente sedia.",
		"Ho paura. Meglio dirlo. Le cose con un nome si rimpiccioliscono.",
	},
	["cls.warrior.lowhp.w31.edge.002"] = {
		"Una voce dice arretra, trova spazio. L'altra dice resta a portata. Tutte e due mi vogliono {g:vivo|viva}.",
		"Scappa, dice una parte. Resta, dice l'altra. Nessuna delle due mente.",
		"Due voci: vai, resta. Tutte e due dalla mia parte.",
	},
	["cls.warrior.lowhp.w31.edge.003"] = {
		"L'onore non pesa niente. Meno male: adesso non riesco a portare molto altro.",
		"Di quel che mi resta, l'onore è la cosa più leggera. Me la tengo.",
		"L'onore è leggero. Riesco ancora a sollevarlo.",
	},
	["cls.warrior.lowhp.w31.edge.004"] = {
		"Niente trucchi da parte mia, nemmeno adesso. Avrai uno scontro leale fino in fondo.",
		"Potrei giocare sporco. Non lo farò. È l'ultima cosa pulita che possiedo.",
	},
	["cls.warrior.lowhp.w31.edge.005"] = {
		"regge lo sguardo del nemico a un braccio di distanza, come se fissarlo facesse parte dello scontro.",
		"tiene gli occhi in quelli del nemico, così vicini ora che non vede altro.",
	},
	["cls.warrior.lowhp.w31.edge.006"] = {
		"Così da vicino ha solo occhi di bestia. Affamati, non crudeli. Chissà perché, è peggio.",
		"Da vicino è solo una cosa affamata. Niente cattiveria. Difficile odiarla, facile temerla.",
		"Occhi di bestia, da vicino. Dentro c'è solo fame.",
	},
	["cls.warrior.lowhp.w31.edge.007"] = {
		"Tu dietro gli occhi non hai niente. Io ho tutto da perdere. Indovina chi si batte di più.",
		"Niente dietro quegli occhi. Parecchio dietro i miei.",
		"Tu non hai niente da perdere. È il tuo punto debole, cadavere.",
	},
	["cls.warrior.lowhp.w31.edge.008"] = {
		"Così da vicino vedo che anche l'altro ha paura. Questo pareggia i conti.",
		"Anche in quella faccia c'è spavento. Due persone impaurite con un'arma in mano. La mia deve tremare meno.",
	},
	["cls.warrior.lowhp.w31.edge.009"] = {
		"La paura rende svelti gli occhi. Che si limiti a questo.",
		"Lo spavento affila la vista. Mi tengo la vista, il resto glielo rendo.",
		"Che la paura cerchi i varchi, non le uscite.",
	},
	["cls.warrior.lowhp.w31.edge.010"] = {
		"serra la mascella fino a farla scattare e continua a muovere i piedi a passi piccoli e attenti.",
		"in viso non mostra paura. Le mani ne lasciano trapelare un poco, poi si calmano.",
	},
	["cls.warrior.lowhp.w31.edge.011"] = {
		"Una parte di me cerca l'uscita. Il resto è impegnato con te.",
		"Mezza testa vorrebbe andarsene. L'altra metà è quella che regge l'arma.",
		"Andarmene mi tenta. Tu sei più a portata.",
	},
	["cls.warrior.lowhp.w31.edge.012"] = {
		"Arretrare non è una vergogna. Arretrare alla cieca sì. Prima guarda, poi scegli.",
		"Se me ne vado, lo faccio apposta. Se resto, pure. Il panico non vota.",
	},
	["cls.warrior.lowhp.w31.edge.013"] = {
		"lancia un'occhiata verso il terreno libero, poi di nuovo al nemico, e l'attimo della scelta passa in silenzio.",
		"pesa con un'occhiata il terreno libero alle spalle, e con un'altra il nemico davanti.",
		"guarda una volta verso il terreno libero, poi torna al nemico.",
	},
	["cls.warrior.lowhp.w31.edge.014"] = {
		"Che mi guardino o no, combatti come davanti a tutti. L'onore è solo questo.",
		"Che qualcuno veda o no come va a finire, fallo per bene. È a questo che serve farlo per bene.",
	},
	["cls.warrior.lowhp.w31.edge.015"] = {
		"Combatti bene. Lo dico adesso, nel caso non ci sia un dopo.",
		"Bel lavoro. A ciascuno il suo merito, anche se è la mia pelle a pagarlo.",
	},
	["cls.warrior.lowhp.w31.edge.016"] = {
		"Abbastanza vicino da vedere dove la guardia è sottile. È l'unica faccia che conta.",
		"Così da vicino il nemico non è più una sagoma. È un insieme di varchi. Trovane uno.",
		"Da vicino un nemico è fatto di varchi. Trova il più largo.",
	},
	["cls.warrior.lowhp.w31.edge.017"] = {
		"Sei più forte. D'accordo. Forte non vuol dire che hai chiuso con me.",
		"Braccia più grosse delle mie. Non vuol dire che sarai tu ad andartene.",
		"La forza non è tutto lo scontro. Chiedimelo dopo.",
	},
	["cls.warrior.lowhp.w31.edge.018"] = {
		"Sono inferiore. Un fatto, niente di più. Chi è inferiore campa d'astuzia e di rapidità: tocca essere l'una e l'altra.",
		"È più forte di me e lo sa. Saperlo lo rende sbadato. Aspetta lo sbaglio.",
		"Meno forza, più testa: sono questi i patti.",
	},
	["cls.warrior.lowhp.w31.edge.019"] = {
		"osserva le spalle del nemico più forte, non la sua arma, e si sposta un istante prima di ogni colpo.",
		"legge nelle spalle dell'avversario più grosso ogni colpo in arrivo, come un marinaio legge il cielo.",
		"legge ogni colpo del nemico più forte nelle sue spalle.",
	},
	["cls.warrior.lowhp.w31.edge.020"] = {
		"Ovvio che è quello grosso. È sempre quello grosso, quando sono {g:stanco|stanca}.",
		"Chiunque me l'abbia mandato contro mi deve delle scuse.",
		"Perché non tocca mai a quelli piccoli?",
	},
	["cls.warrior.lowhp.w31.edge.021"] = {
		"Questo non è un nemico qualunque. Le mani l'hanno capito prima della testa. Ascolta le mani.",
		"Una cosa così forte sbaglia di rado. Basta che sbagli una volta. Basta che io la veda.",
		"Nemico raro, questo. Sbaglierà una volta. Fatti trovare.",
	},
	["cls.warrior.lowhp.w31.edge.022"] = {
		"si fa sotto contro la forza terribile del nemico, dove i suoi colpi hanno meno spazio per caricarsi.",
		"incassa sulla guardia un colpo del grande nemico, lo sente fino ai denti, e non lascia l'arma.",
		"si incolla al grande nemico, dove i suoi colpi pieni non arrivano.",
	},
	["cls.warrior.lowhp.w31.edge.023"] = {
		"Più forte di me, certo. Più furbo? Adesso si vede.",
		"Tu picchi più forte. Io dovrò picchiare meglio.",
	},
	["cls.warrior.lowhp.w31.edge.024"] = {
		"Mi surclassa, e una parte di me vuole scappare. Non ha torto. Solo che non comanda lei.",
		"La parte di me che vorrebbe scappare ha le sue ragioni. Però l'arma non la tiene lei.",
		"Scappare è un'opzione. Non è quella che regge l'arma.",
	},
	["cls.warrior.lowhp.w31.edge.025"] = {
		"combatte l'avversario più forte come chi ripara una falla: con pazienza, una piccola toppa dopo l'altra.",
		"non offre al nemico più forte bersagli grossi: gesti piccoli, varchi minimi.",
	},
	["cls.warrior.lowhp.w31.edge.026"] = {
		"Più pesante, più lungo, più forte di me. Eppure la partita è aperta.",
		"Hai tutti i vantaggi tranne uno: io non so quando fermarmi.",
		"Ogni vantaggio è tuo. Tranne la testardaggine.",
	},
	["cls.warrior.lowhp.w31.edge.027"] = {
		"Vuole che abbia paura. Dicono che di queste cose si nutra. E allora fa' la fame, demonio.",
		"Sogghigna della mia paura. Che sogghigni: non avrà una briciola di più.",
	},
	["cls.warrior.lowhp.w31.edge.028"] = {
		"Tutti questi anni e la paura si presenta ancora a ogni brutto scontro. Mai stata utile, mai mancata una volta.",
		"Anni di mestiere, e la paura si fa ancora viva. Non ci bado più. Quasi.",
	},
	["cls.warrior.lowhp.w31.edge.029"] = {
		"Questo angolo l'ho già visto. Ne sono anche {g:uscito|uscita}. Ricordati come.",
		"Posto noto, questo. L'ultima volta la via d'uscita è stata non farsi prendere dal panico. Rifallo.",
	},
	["cls.warrior.lowhp.w31.edge.030"] = {
		"Ho paura, e intanto colpisco. A quanto pare si possono fare tutte e due le cose.",
		"Paura e lotta insieme. Come per chiunque sia uscito vivo da uno scontro così.",
		"Paura, sì. Colpi, pure.",
	},
	["cls.warrior.lowhp.w31.edge.031"] = {
		"Non pensare al dopo. Il dopo è una stanza in cui non posso ancora entrare.",
		"I progetti aspettino fuori dalla porta. Qui dentro entra solo lo scontro.",
	},
	["cls.warrior.lowhp.w31.edge.032"] = {
		"borbotta qualcosa a bassa voce, con calma, come si parla a un animale nervoso.",
		"parla tra sé a parole corte e piatte, per convincere il panico a scendere.",
	},
	["cls.warrior.lowhp.w31.edge.033"] = {
		"Resta. Non per coraggio. Perché voltarsi è più lento che combattere.",
		"Scappare funziona solo se sei più veloce. Adesso non lo sono. La scelta si fa da sola.",
		"Voltarsi è più lento di così. Resta.",
	},
	["cls.warrior.lowhp.w31.edge.034"] = {
		"Non c'è vergogna nel restare in vita. Se c'è una via d'uscita, anche quella è una specie di vittoria.",
		"Cavarsela interi conta. Chiedilo a chi non ce l'ha fatta.",
	},
	["cls.warrior.lowhp.w31.edge.035"] = {
		"Nessuno ha mai detto che l'onore sia vincere. Per fortuna, adesso.",
		"L'onore non ha mai riguardato come va a finire. Riguarda come lo faccio. Male, ma dritto.",
	},
	["cls.warrior.lowhp.w31.edge.036"] = {
		"continua a combattere pulito anche adesso, niente colpi bassi, niente terra negli occhi, come se qualcuno tenesse il conto.",
		"continua a battersi a viso aperto, senza i trucchi da quattro soldi di chi è alle strette.",
		"combatte pulito, anche qui.",
	},
	["cls.warrior.lowhp.w31.edge.037"] = {
		"Da qui sei più brutto. Non è un insulto, è un resoconto.",
		"Da vicino non migliori. Ci avevo sperato.",
		"La vicinanza non ti fa un favore, eh?",
	},
	["cls.warrior.lowhp.w31.edge.038"] = {
		"Anche lui è stanco. Si vede da come si piazza. Le cose stanche sbagliano.",
		"Guardalo. Anche lui soffre. Vince chi se ne dimentica per ultimo.",
	},
	["cls.warrior.lowhp.w31.edge.039"] = {
		"Non scappo. Ci penso. Non scappo.",
		"Potrei andarmene. Potrei. Non lo faccio.",
		"I piedi dicono via. Le mani dicono no.",
	},
	["cls.warrior.lowhp.w31.edge.040"] = {
		"ormai sente ogni suono che fa il nemico, e a ciascuno risponde con uno dei suoi.",
		"combatte così addosso al nemico che non resta spazio per altro che un lavoro stretto e sporco.",
		"risponde suono per suono al nemico, a un palmo di distanza.",
	},
	["cls.warrior.lowhp.w31.edge.041"] = {
		"Non odiarlo. L'odio allarga il colpo. Rispondigli e basta.",
		"La rabbia va bene. L'odio pesa troppo per menarlo. Lascialo a terra.",
	},
	["cls.warrior.lowhp.w31.edge.042"] = {
		"Strano. Ho meno paura di cadere che di cadere per una stupidaggine. Prudenza, allora, non coraggio.",
		"Non mi spaventa la caduta. Mi spaventa lo sbaglio stupido che viene prima. Occhio a quello.",
		"Temi lo sbaglio stupido, non la caduta.",
	},
	["cls.warrior.lowhp.w31.edge.043"] = {
		"Su come finisce ho voce in capitolo. Piccola, ma forte.",
		"Non è finita finché non ho detto la mia.",
		"L'ultima parola è mia. La sto ancora scrivendo.",
	},
	["cls.warrior.lowhp.w31.edge.044"] = {
		"squadra il nemico da capo a piedi, con freddezza, come se ne prendesse le misure per la prima volta.",
		"prende di nuovo le misure del nemico, più adagio, come si saggia un ponte prima di fidarsi.",
		"prende di nuovo le misure del nemico, con calma, da vicino.",
	},
	["cls.warrior.lowhp.w31.edge.045"] = {
		"Se questo è l'ultimo scontro, vorrei che fosse stato un bello scontro. Finora lo è.",
		"Se dovesse finire qui, che finisca su un buon combattimento. Questo lo è.",
	},
	["cls.warrior.lowhp.w31.edge.046"] = {
		"Pensa. Un corpo ferito questa non la vince, quindi tocca alla testa.",
		"I muscoli si stanno esaurendo. Il cervello no. Usa quel che resta.",
	},
	["cls.warrior.lowhp.w31.edge.047"] = {
		"sussulta una volta a una finta, si accorge del sussulto e lo trasforma in un passo di lato.",
		"trasale per la finta del nemico, poi fa sembrare lo scatto voluto.",
	},
	["cls.warrior.lowhp.w31.edge.048"] = {
		"scruta da vicinissimo il volto del nemico, come se lì ci fosse una risposta.",
		"fronteggia il nemico occhi negli occhi, così da presso che lo scontro è quasi una conversazione.",
	},
	["cls.warrior.lowhp.w31.ember.001"] = {
		"Ogni colpo che mi rifila passa dritto in quello che gli restituisco.",
		"Mi ha pagato per tutto lo scontro, ferita dopo ferita. È ora di spendere.",
		"Colpiscimi ancora. Ogni volta che lo fai, la risposta pesa di più.",
	},
	["cls.warrior.lowhp.w31.ember.002"] = {
		"esce dal colpo più in fretta di come ci era entrato: il male diventa rapidità.",
		"risponde alla ferita con una spinta che ha dietro tutta la rabbia dello scontro.",
	},
	["cls.warrior.lowhp.w31.ember.003"] = {
		"Grazie. Mi stavo raffreddando.",
		"Oh, adesso l'hai fatta grossa. Adesso sono {g:arrabbiato|arrabbiata} davvero.",
		"Continua a colpire. Non fai che nutrirla.",
	},
	["cls.warrior.lowhp.w31.ember.004"] = {
		"La rabbia è l'unica parte di me che si rafforza. Appoggiati a lei.",
		"Tutto il resto cala. La furia sale. Segui quella che sale.",
	},
	["cls.warrior.lowhp.w31.ember.005"] = {
		"emette un suono, metà dolore e metà minaccia per il nemico.",
		"mostra i denti alla ferita come a un secondo nemico, e il minore dei due.",
	},
	["cls.warrior.lowhp.w31.ember.006"] = {
		"Ogni colpo che metti a segno, alzo la voce. Pensaci.",
		"Colpiscimi. Ti prego. Aiuta.",
	},
	["cls.warrior.lowhp.w31.ember.007"] = {
		"Brace riattizzate fino al bianco. Non lasciarle lì. Usa il calore prima che passi.",
		"È al massimo adesso, con il minimo di me per portarla. Versala in fretta.",
	},
	["cls.warrior.lowhp.w31.ember.008"] = {
		"colpisce più forte adesso che all'inizio, come se le ferite fossero arrivate con gli interessi.",
		"risponde con un peso che lo scontro un momento fa non aveva.",
	},
	["cls.warrior.lowhp.w31.ember.009"] = {
		"Hai svegliato la furia. Peggio per te.",
		"Troppo tardi per fermarsi. Mi hai {g:caricato|caricata} fino in fondo.",
	},
	["cls.warrior.lowhp.w31.ember.010"] = {
		"Una furia così alta vuole allargarsi. Tienila stretta: un bersaglio, una linea.",
		"Tanta rabbia che le mani tremano. Puntala tu, o si punta da sola.",
		"Testa calda, mani fredde. Il calore va nel colpo, non nei piedi.",
	},
	["cls.warrior.lowhp.w31.ember.011"] = {
		"si scrolla di dosso il colpo come un cane si scrolla l'acqua.",
		"incassa, ondeggia e si rialza con qualcosa di nuovo e pericoloso sul viso.",
	},
	["cls.warrior.lowhp.w31.ember.012"] = {
		"Splendido. Adesso ho parecchio con cui lavorare.",
		"Generoso da parte tua. Te lo restituisco tutto.",
		"Tieniti il resto. Il grosso te lo rendo.",
	},
	["cls.warrior.lowhp.w31.ember.013"] = {
		"Strano mestiere. Peggio va, meglio sono {g:armato|armata}.",
		"Nessun altro mestiere funziona così: è il perdere che paga la rimonta.",
	},
	["cls.warrior.lowhp.w31.ember.014"] = {
		"si lascia sfuggire una breve risata secca davanti alla ferita e passa alla risposta.",
		"ride una volta, un suono brutto, e torna subito all'attacco.",
	},
	["cls.warrior.lowhp.w31.ember.015"] = {
		"Non cado. Non se ne discute.",
		"Non vado giù. Non è una cosa che si mette ai voti.",
	},
	["cls.warrior.lowhp.w31.ember.016"] = {
		"Il dolore dice basta. La rabbia dice no, più forte, e ha l'arma in mano.",
		"Il male e la furia litigano. Lascia vincere la furia adesso, e il male più tardi.",
	},
	["cls.warrior.lowhp.w31.ember.017"] = {
		"combatte con una luce terribile, ora, come un fuoco poco prima che crolli l'ultimo ciocco.",
		"arde più che mai proprio sull'orlo, e ogni gesto ne è affilato.",
	},
	["cls.warrior.lowhp.w31.ember.018"] = {
		"Ah. Ora la faccenda si fa seria.",
		"Ecco qua. Adesso sto {g:attento|attenta}.",
	},
	["cls.warrior.lowhp.w31.ember.019"] = {
		"Niente paroloni. Prossimo colpo, guardia su, piedi sotto di me. Poi quello dopo.",
		"Non resta niente di furbo. Solo il colpo, la guardia, i piedi. Falli bene.",
	},
	["cls.warrior.lowhp.w31.ember.020"] = {
		"rifiuta il terreno senza dire niente, semplicemente restando dov'è.",
		"non cade, e non ne fa nemmeno un discorso.",
	},
	["cls.warrior.lowhp.w31.ember.021"] = {
		"Dovevi chiudere subito. Adesso mi hai fatto arrabbiare.",
		"Mezzo lavoro. L'altra metà la rimpiangerai.",
	},
	["cls.warrior.lowhp.w31.ember.022"] = {
		"Anni così: punto più basso, furia più alta. Mi fido dello scambio.",
		"Conosco questa sensazione da molti scontri. Il corpo si svuota e la rabbia riempie lo spazio.",
	},
	["cls.warrior.lowhp.w31.ember.023"] = {
		"accoglie il colpo seguente con un umore rosso che riempie tutta la guardia.",
		"passa dalla guardia alla ferocia in un passo, e la rabbia finalmente pesa più del dolore.",
	},
	["cls.warrior.lowhp.w31.ember.024"] = {
		"{target}, mi hai {g:conciato|conciata} per le feste. Lascia che ricambi.",
		"Due volte mi hai {g:ferito|ferita}. Contale; io lo faccio.",
	},
	["cls.warrior.lowhp.w31.ember.025"] = {
		"{target} crede che io sia quasi {g:finito|finita}. Bene. Lascia che lo creda.",
		"Crede che il peggio sia passato. Non è così, e sta per scoprirlo.",
	},
	["cls.warrior.lowhp.w31.ember.026"] = {
		"serra la mascella, non dice nulla, e continua a fare il lavoro.",
		"cala in un silenzio fermo e saldo, che in qualche modo è peggio.",
	},
	["cls.warrior.lowhp.w31.ember.027"] = {
		"Giù non ci vado. Su è faticoso. Su, allora.",
		"Cadrò quando lo decido io. Non l'ho deciso.",
	},
	["cls.warrior.lowhp.w31.ember.028"] = {
		"Una voce sommessa dice sdraiati. Non è vile, è stanca. Non la ascolto.",
		"Sotto il frastuono c'è una voce gentile che mi chiede di riposare. Le risponderò dopo.",
	},
	["cls.warrior.lowhp.w31.ember.029"] = {
		"accoglie il nuovo balzo della bestia con un ruggito selvaggio quanto il suo.",
		"ringhia di rimando all'animale, e per un istante i due hanno la stessa voce.",
	},
	["cls.warrior.lowhp.w31.ember.030"] = {
		"Combatti sporco. Bene. Anch'io, quando sono {g:arrabbiato|arrabbiata} così.",
		"Sorridi finché puoi. Mi hai fatto infuriare.",
	},
	["cls.warrior.lowhp.w31.ember.031"] = {
		"Una cosa del genere non si fa arrabbiare. Pazienza: sono {g:arrabbiato|arrabbiata} per due.",
		"Quella cosa non sente niente. Io sento tutto. Il vantaggio è mio, non suo.",
	},
	["cls.warrior.lowhp.w31.ember.032"] = {
		"Tu hai già finito di vivere, io ci vado solo vicino. Mi piacciono le mie probabilità.",
		"Ossa contro furia. So su cosa scommetterei.",
	},
	["cls.warrior.lowhp.w31.ember.033"] = {
		"sorride con le labbra spaccate e si fa sotto, proprio dove il nemico meno vorrebbe.",
		"accorcia la distanza invece di allungarla, con le ferite aperte e un ghigno.",
	},
	["cls.warrior.lowhp.w31.ember.034"] = {
		"Più forte proprio adesso, naturale. Il mio corpo ha un pessimo tempismo.",
		"Buffo. Sono al massimo della rabbia proprio quando faccio più fatica a stare su. E va bene: rabbia sia.",
	},
	["cls.warrior.lowhp.w31.ember.035"] = {
		"Grosso, eh. Non cambia niente. Io resto.",
		"Picchi come un muro che crolla. E io sono ancora qui a lamentarmene.",
	},
	["cls.warrior.lowhp.w31.ember.036"] = {
		"non cede al nemico più forte nemmeno un palmo, e la rabbia riempie ogni vuoto lasciato dalla forza.",
		"affronta il nemico più forte con la furia, là dove la forza è finita.",
	},
	["cls.warrior.lowhp.w31.ember.037"] = {
		"Ecco. Adesso mi sono {g:scaldato|scaldata}.",
		"Adesso hai acceso il fuoco. Lo senti da lì?",
		"Ogni taglio che mi dai lo tengo da parte. Te li restituisco tutti.",
	},
	["cls.warrior.lowhp.w31.ember.038"] = {
		"Ngh. Bene. Questo mi ha {g:svegliato|svegliata}.",
		"Ah! Continua così. Quasi quasi ti ringrazio.",
		"Ecco il colpo giusto. Quello che mi rende {g:pericoloso|pericolosa}.",
	},
	["cls.warrior.lowhp.w31.ember.039"] = {
		"Vorrei presentare un reclamo. Alla tua faccia.",
		"Qualcuno lo scriva: sono {g:seccato|seccata}.",
		"Se l'avessi saputo, avrei messo l'altra armatura. Non ho un'altra armatura.",
	},
	["cls.warrior.lowhp.w31.marrow.001"] = {
		"Se crollo, che qualcuno metta per iscritto che stavo vincendo.",
		"Se vado giù, la versione ufficiale è che sono {g:inciampato|inciampata}.",
		"Testimoni, se ce ne sono: ero in vantaggio.",
	},
	["cls.warrior.lowhp.w31.marrow.002"] = {
		"Questa è la parte in cui dovrei sembrare {g:eroico|eroica}. Dammi un attimo.",
		"Resistenza eroica in arrivo. Un po' traballante, ma in arrivo.",
	},
	["cls.warrior.lowhp.w31.marrow.003"] = {
		"Buffo: meno resta di me, più tutto è chiaro. Peccato che in salute non mi succeda mai.",
		"In salute non ragiono mai così bene. Una lezione che non mi piace.",
	},
	["cls.warrior.lowhp.w31.marrow.004"] = {
		"Avevo dei programmi per dopo. Piccoli. Non rovinarmeli.",
		"Senti, mi aspetta un pasto, prima o poi. Non tiriamola per le lunghe.",
	},
	["cls.warrior.lowhp.w31.marrow.005"] = {
		"Male che vada, non dovrò sentire cosa ne pensa un istruttore di questo scontro. Magra consolazione.",
		"Se non altro, nessuno mi chiederà mai di spiegare questo gioco di piedi.",
	},
	["cls.warrior.lowhp.w31.marrow.006"] = {
		"sorride a nulla di preciso, come si sorride a una battuta durante un funerale, e continua il suo lavoro.",
		"porta in faccia un sorriso storto e senza allegria, quello di chi sente una battuta pessima nel momento peggiore.",
		"sorride storto davanti a tutto il pasticcio.",
	},
	["cls.warrior.lowhp.w31.marrow.007"] = {
		"Lo martellano in testa a tutti, nei cortili d'addestramento: quando perdi, accorcia tutto. Colpi più corti, passi più corti.",
		"Ogni istruttore dice la stessa cosa: le braccia stanche aprono troppo. Tienile strette. Piccole.",
		"Stai perdendo? Accorcia tutto. Prima regola d'addestramento.",
	},
	["cls.warrior.lowhp.w31.marrow.008"] = {
		"Gli istruttori dicono che il dolore grida e mente con la stessa voce. Ascoltalo. Non credergli.",
		"Il dolore fa rumore, dicono gli istruttori, e rumore non vuol dire ragione.",
	},
	["cls.warrior.lowhp.w31.marrow.009"] = {
		"Piedi sotto le spalle. Piedi sotto le spalle. Qualunque istruttore lo starebbe urlando.",
		"Guardia alta, mento basso. Le prime parole di ogni istruttore, e le ultime a scordarsi.",
		"Mento basso. Guardia alta. Piedi larghi. Come in cortile.",
	},
	["cls.warrior.lowhp.w31.marrow.010"] = {
		"si abbassa nella guardia semplice che ogni istruttore insegna il primo giorno, come se le basi fossero un riparo.",
		"ripiega sul gioco di piedi più semplice che esista, quello insegnato a chiunque abbia mai preso in mano un'arma.",
		"torna alle basi, semplici come una prima lezione.",
	},
	["cls.warrior.lowhp.w31.marrow.011"] = {
		"Chi dura, a sentire gli istruttori, è chi si è spaventato spesso e ne è uscito. Metà è fatta.",
		"Spaventarsi spesso e uscirne spesso: è questo il trucco, giurano. Sono a metà.",
	},
	["cls.warrior.lowhp.w31.marrow.012"] = {
		"Chi è ferito, insegnano, vuole chiudere in fretta e finisce per chiudere male. Pazienza, allora.",
		"Chi è ferito ha fretta, lo sanno tutti gli istruttori. Ed è con la fretta che si peggiora. Rallenta.",
		"La fretta fa più male. Lo sa ogni istruttore. Piano.",
	},
	["cls.warrior.lowhp.w31.marrow.013"] = {
		"conta a mezza voce il ritmo del nemico, uno-due, uno-due, come un allievo in un cortile d'addestramento.",
		"si muove su un ritmo che sente solo {g:lui|lei}, il semplice conteggio del cortile d'addestramento.",
		"tiene il tempo sotto il frastuono: uno-due, uno-due.",
	},
	["cls.warrior.lowhp.w31.marrow.014"] = {
		"Di' a chi mi troverà che avevo un piano. Non ce l'avevo. Diglielo lo stesso.",
		"Avevo un piano. È andato un po' di traverso.",
	},
	["cls.warrior.lowhp.w31.marrow.015"] = {
		"Di questo passo mi servirà una faccia nuova. Questa ne ha passate troppe.",
		"Promemoria: pessima idea. Da archiviare sotto 'ovvio'.",
	},
	["cls.warrior.lowhp.w31.marrow.016"] = {
		"Stai fermo mentre mi viene in mente qualcosa di furbo.",
		"Un attimo. Sono {g:sicuro|sicura} di aver avuto un'idea migliore di questa.",
		"Dammi un momento. Sto per avere un'idea geniale.",
	},
	["cls.warrior.lowhp.w31.marrow.017"] = {
		"sbuffa, come se tutto il pasticcio fosse una barzelletta brutta raccontata a un tavolo d'osteria.",
		"scuote la testa davanti alla sfacciataggine della situazione e torna al lavoro.",
	},
	["cls.warrior.lowhp.w31.marrow.018"] = {
		"Bene. Adesso mi interessi.",
		"Mi volevi {g:serio|seria}? Eccoti servito.",
	},
	["cls.warrior.lowhp.w31.marrow.019"] = {
		"Piano, piano. Qui la testa non la perde nessuno, a cominciare da me.",
		"Calma. Calma, ho detto. Era per me.",
		"Niente panico. Soprattutto chi è armato.",
	},
	["cls.warrior.lowhp.w31.marrow.020"] = {
		"Chi cura: adesso sarebbe perfetto!",
		"Se qualcuno sa curare, sono io a cadere a pezzi!",
	},
	["cls.warrior.lowhp.w31.marrow.021"] = {
		"Sto cedendo! Se si gira verso di voi, prima correte e poi date la colpa a me!",
		"Attenti, non lo tengo ancora per molto!",
	},
	["cls.warrior.lowhp.w31.marrow.022"] = {
		"Finitelo adesso, tutti! Tutto quello che avete, addosso a lui!",
		"Colpite forte, tutti, finché è impegnato con me!",
	},
	["cls.warrior.lowhp.w31.marrow.023"] = {
		"Se crollo, chi sta dietro di me si prende tutto il peso. È questa la ragione per restare in piedi. Non l'orgoglio.",
		"Se cado qui, va dritto su chi mi sta alle spalle. Quindi: non cadere.",
	},
	["cls.warrior.lowhp.w31.marrow.024"] = {
		"Non guardate me, guardate lui! Sto bene. Più o meno.",
		"Guardate il nemico, non me! Tengo botta.",
		"Smettetela di preoccuparvi per me e colpitelo!",
	},
	["cls.warrior.lowhp.w31.marrow.025"] = {
		"Non vi racconto storie: è brutta. Un aiuto non guasterebbe.",
		"Rapporto sincero: sono quasi al limite. Qualcuno ha una mano libera?",
	},
	["cls.warrior.lowhp.w31.marrow.026"] = {
		"lancia un avvertimento da sopra la spalla senza staccare gli occhi dal nemico.",
		"chiama gli altri con una voce arrochita: parole corte, nessuna sprecata.",
	},
	["cls.warrior.lowhp.w31.marrow.027"] = {
		"L'orgoglio dice di non chiedere aiuto. L'orgoglio è uno stupido. Chiedi.",
		"Chiedere aiuto non è debolezza. Andare giù in silenzio per non chiederlo: quella sì che è stupidità.",
	},
	["cls.warrior.lowhp.w31.marrow.028"] = {
		"Quando dico via, voi andate! Non discutete, non adesso!",
		"Al mio segnale, indietro! Tutti, al mio segnale!",
	},
	["cls.warrior.lowhp.w31.marrow.029"] = {
		"Se state curando, fatelo da là dietro! Non avvicinatevi!",
		"Chi mi rimette in sesto, stia a distanza! Mena colpi larghi!",
	},
	["cls.warrior.lowhp.w31.marrow.030"] = {
		"Non devono sentirla nella mia voce. Gli altri combattono meglio se chi sta davanti sembra calmo.",
		"Tieni la voce ferma. Prendono il coraggio da chi sta in prima fila.",
	},
	["cls.warrior.lowhp.w31.marrow.031"] = {
		"Qualcuno si prenderà una bella ramanzina, dopo. Forse io.",
		"Di questo attacco ne riparliamo dopo. A voce alta.",
	},
	["cls.warrior.lowhp.w31.marrow.032"] = {
		"si sposta per tenere il nemico girato lontano dagli altri, anche se vuol dire un altro colpo addosso.",
		"si mette di traverso sulla strada del nemico, perché resti su di sé e non sugli altri.",
		"attira su di sé il nemico e lo tiene lontano dagli altri.",
	},
	["cls.warrior.lowhp.w31.marrow.033"] = {
		"Qualcun altro faccia un turno a prenderle! Io ho già dato!",
		"Questo lo divido volentieri! Qualcuno?",
	},
	["cls.warrior.lowhp.w31.marrow.034"] = {
		"Fidati di loro. Da laggiù vedono cose che da qui dentro non vedo.",
		"Qualunque cosa stiano facendo alle mie spalle, lascia che la facciano. Il mio compito è essere in piedi quando arriva.",
	},
	["cls.warrior.lowhp.w31.marrow.035"] = {
		"Guai grossi e poca salute! Un piano, qualcuno?",
		"Idee? È il momento delle idee!",
	},
	["cls.warrior.lowhp.w31.marrow.036"] = {
		"Non aspettate me, finite il vostro e venite a darmi una mano!",
		"Sistemate il vostro e poi il mio! Sono agli sgoccioli!",
	},
	["cls.warrior.lowhp.w31.marrow.037"] = {
		"concede un'occhiata al resto della mischia, conta chi è ancora in piedi e torna al proprio nemico.",
		"controlla gli altri con uno sguardo rapido, come se il loro equilibrio contasse più del proprio.",
		"guarda gli altri per un istante, poi torna al suo.",
	},
	["cls.warrior.lowhp.w31.marrow.038"] = {
		"Sei tu il motivo per cui si raccomanda di portarsi dietro gli amici.",
		"Ho sentito parlare di cose come te. I racconti erano gentili.",
	},
	["cls.warrior.lowhp.w31.marrow.039"] = {
		"È il genere di nemico da cui mettono in guardia gli istruttori. L'avvertimento non diceva cosa fare una volta dentro.",
		"Per i nemici così c'è sempre un avvertimento. Su cosa fare quando ci sei dentro, tutti zitti.",
		"Di questi avvisavano, sì. Peccato si fermassero lì.",
	},
	["cls.warrior.lowhp.w31.marrow.040"] = {
		"continua a girare attorno al grande nemico in un cerchio stretto, mai dove se lo aspetta.",
		"gira attorno al temibile avversario e non gli concede mai un bersaglio fermo.",
	},
	["cls.warrior.lowhp.w31.marrow.041"] = {
		"Del tipo pericoloso, eh? Preso nota. Non ho finito.",
		"D'accordo, sei quello tosto. Capito.",
	},
	["cls.warrior.lowhp.w31.marrow.042"] = {
		"Mi hai quasi {g:preso|presa}, {target}. Quasi è una parola grossa.",
		"Quasi. E quasi è parecchio lontano da fatto.",
	},
	["cls.warrior.lowhp.w31.marrow.043"] = {
		"{target}. Mi ricorderò questo nome, comunque vada.",
		"Imparane il nome e le abitudini. Qualunque cosa succeda, mi serviranno tutti e due.",
	},
	["cls.warrior.lowhp.w31.marrow.044"] = {
		"È così che vince {target}? Non sotto i miei occhi.",
		"Così vinci, tu? Non finché guardo.",
	},
	["cls.warrior.lowhp.w31.marrow.045"] = {
		"mormora una battuta secca rivolta a nessuno, e la battuta sembra servire.",
		"dice qualcosa di ironico sotto il frastuono, troppo piano perché qualcuno senta, e si rimette in guardia.",
	},
	["cls.warrior.quest_complete.w31.bounty.001"] = {
		"Tre sul tavolo e una è una veste? Allora erano due fin dall'inizio. Senza offesa.",
		"Quello che è cucito per un mago lo lascio a chi saprà usarlo, se per te è uguale.",
		"Non badare se salto quella ricamata. Con l'armatura non starebbe bene.",
	},
	["cls.warrior.quest_complete.w31.bounty.002"] = {
		"Quando c'è un anello fra le ricompense, prendo l'anello. Non si ammacca, non va riparato, e il fabbro non ci vede un soldo.",
		"Potendo scegliere, sempre un anello. Gli anelli non si rompono mai: una piccola rivincita sull'incudine.",
		"Gli anelli non chiedono niente al fabbro. Basta questo a farne la ricompensa migliore.",
	},
	["cls.warrior.quest_complete.w31.bounty.003"] = {
		"A volte l'unica ricompensa offerta è fatta per un mago. Allora vale esattamente quanto la paga un mercante, non di più.",
		"Quando l'unica ricompensa vibra di una magia che non userò mai, la prendo lo stesso. Qualche mercante l'adorerà a metà prezzo.",
	},
	["cls.warrior.quest_complete.w31.bounty.004"] = {
		"Generoso da parte tua. Non offenderti se vendo quello che è pensato per un mago.",
		"Ti ringrazio. Se qualcosa qui è fatto per un mago, ci arriverà passando per una bottega.",
	},
	["cls.warrior.quest_complete.w31.bounty.005"] = {
		"esamina ciò che viene offerto come un fabbro esamina l'acciaio nuovo: prima il peso, la lucentezza mai.",
		"studia la ricompensa a occhi socchiusi, giudicandola solo da cosa riuscirebbe a fermare.",
		"rigira una volta la ricompensa, saggiandola col pollice per l'unica qualità che conti: se reggerebbe.",
	},
	["cls.warrior.quest_complete.w31.bounty.006"] = {
		"I maestri dicono che a un guerriero serve l'arma lenta e pesante, non quella rapida e graziosa. Ogni volta che scelgo una ricompensa li sento.",
		"Fra un'arma lenta e una veloce, prendo la lenta. I maestri giurano che un colpo ampio nutre meglio la furia, e finora hanno avuto ragione.",
	},
	["cls.warrior.quest_complete.w31.bounty.007"] = {
		"Cuoio o maglia di ferro? La maglia, sempre. Più pesante, più rumorosa, e fatta per me.",
		"Il cuoio tienilo per chi conta di non essere colpito. Io conto sul contrario.",
		"La maglia, se c'è. Il cuoio è per chi conta di schivare.",
	},
	["cls.warrior.quest_complete.w31.bounty.008"] = {
		"Se là dietro c'è qualcosa di più pesante, prendo quello. Non cerco la comodità.",
		"Quello più pesante. La roba leggera con me non dura mai.",
	},
	["cls.warrior.quest_complete.w31.bounty.009"] = {
		"tiene in equilibrio su due dita l'arma ricevuta, trova il punto dove vuole pendere e annuisce a ciò che scopre.",
		"fa compiere all'arma avuta in premio un giro corto e lento nell'aria, per sentire dove sta il peso, poi annuisce alla risposta.",
	},
	["cls.warrior.quest_complete.w31.bounty.010"] = {
		"Quando posso scegliere, quella che luccica mi tenta per un momento. Poi prendo quella con le cinghie più spesse.",
		"La lucentezza è roba da piazza d'armi. Fra le ricompense guardo le cinghie, le cuciture e il peso, in quest'ordine.",
	},
	["cls.warrior.quest_complete.w31.bounty.011"] = {
		"A volte il premio è peggio di quello che indosso già. Allora è solo denaro con una forma strana.",
		"Non tutte le ricompense sono un miglioramento. Metà sono soltanto merce che finirà sul banco di un mercante.",
		"Se è peggio di ciò che porto, vale comunque qualcosa. Il banco di un mercante non distingue fra orgoglio e rame.",
	},
	["cls.warrior.quest_complete.w31.bounty.012"] = {
		"Generoso. Quel che posso indossare lo indosso subito; quel che non posso, lo userò bene.",
		"Grazie. Quello che mi va bene lo metto prima di uscire. Mi risparmio di portarlo.",
	},
	["cls.warrior.quest_complete.w31.bounty.013"] = {
		"Comunque sia tagliata, una ricompensa sembra sempre andare bene. Chissà dove c'è un fabbricante di fibbie che merita una statua.",
		"Non chiedo mai come faccia la roba data in premio ad adattarsi a qualunque corporatura. Buone cinghie, suppongo, e niente domande.",
	},
	["cls.warrior.quest_complete.w31.bounty.014"] = {
		"indossa subito il pezzo d'armatura appena ricevuto, flettendo e ruotando la spalla per capire come si muove.",
		"allaccia lì su due piedi una parte della ricompensa, saggiando ogni fibbia con uno strattone prima di fidarsene.",
	},
	["cls.warrior.quest_complete.w31.bounty.015"] = {
		"Quando il pezzo nuovo va su, il vecchio finisce a un mercante che non saprà mai cosa ha fermato.",
		"Cambiare una protezione consumata mi sembra sempre un po' ingrato. Quel pezzo ha preso colpi destinati a me, e adesso è solo merce.",
	},
	["cls.warrior.quest_complete.w31.bounty.016"] = {
		"Se posso scegliere, dammi il pezzo che ferma un colpo. Il bello può aspettare.",
		"Posso scegliere? Quello che regge meglio una botta. Te lo dico chiaro: è il mio unico metro.",
	},
	["cls.warrior.quest_complete.w31.bounty.017"] = {
		"Tutto ciò che promette di rendermi più {g:saggio|saggia} lo vendo. Tutto ciò che promette di tenermi in piedi lo indosso.",
		"Forza e un corpo più resistente: quelli li indosso. Una promessa di intuito la vendo a chi ne ha più bisogno.",
	},
	["cls.warrior.quest_complete.w31.bounty.018"] = {
		"Un'arma con cui non mi sono mai {g:allenato|allenata} è mezza ricompensa. L'altra metà è la tariffa di un maestro d'armi e un bel po' di colpi a vuoto.",
		"Se il premio è un tipo d'arma che le mie mani non conoscono, non è ancora un premio. Sono compiti a casa.",
	},
	["cls.warrior.quest_complete.w31.bounty.019"] = {
		"Grazie di cuore. Quello che non posso indossare lo trasformerò in qualcosa da mangiare.",
		"Mille grazie. Quello che non va bene al braccio andrà bene allo stomaco, passato per un mercante.",
	},
	["cls.warrior.quest_complete.w31.bounty.020"] = {
		"Tutto ciò che penzola va sotto il colletto. I nemici adorano le maniglie.",
		"I pendenti vanno sotto la gorgiera. Non mi faccio sbilanciare dalla mia stessa ricompensa.",
	},
	["cls.warrior.quest_complete.w31.bounty.021"] = {
		"fa scendere un anello ricevuto in premio oltre una nocca segnata e ci rimette sopra il guanto, che lo nasconde.",
		"infila un anello su un dito calloso, aggrotta la fronte a vederlo lì e lo nasconde sotto il guanto.",
	},
	["cls.warrior.quest_complete.w31.bounty.022"] = {
		"Un mantello è la più inutile delle armature e la più utile delle coperte. Non lo rifiuto mai.",
		"In battaglia un mantello non ferma quasi niente; sul terreno duro, accanto a un fuoco piccolo, quasi tutto.",
	},
	["cls.warrior.quest_complete.w31.bounty.023"] = {
		"Soldi o equipaggiamento, non ho preferenze. L'acciaio, comunque, si porta meglio della gratitudine.",
		"Prendo quel che offri. Qualcosa che tenga il filo mi farebbe piacere, ma non pretendo.",
	},
	["cls.warrior.quest_complete.w31.bounty.024"] = {
		"Scelgo le ricompense pensando allo scontro peggiore che riesco a immaginare, non all'ultimo che ho fatto. L'ultimo è già pagato.",
		"Il trucco, quando si sceglie una ricompensa, è pensare allo scontro che ancora non c'è stato. È quello che la metterà alla prova.",
	},
	["cls.warrior.quest_complete.w31.bounty.025"] = {
		"Su alcune di queste ricompense c'è un riflesso leggero, come se un mago ci avesse sussurrato sopra. Non mi fido, ma la indosso.",
		"La roba data così spesso ha qualcosa di lavorato dentro. Non chiedo cosa. Noto solo che colpisco più forte.",
	},
	["cls.warrior.quest_complete.w31.bounty.026"] = {
		"indugia un attimo di troppo sulla ricompensa non scelta, poi se ne allontana con uno sforzo evidente.",
		"lancia un ultimo sguardo dispiaciuto alle altre ricompense offerte, prima di lasciarle tornare da dove sono venute.",
	},
	["cls.warrior.quest_complete.w31.bounty.027"] = {
		"Quasi tutto quello che prendo lo consumerò o lo sostituirò. L'equipaggiamento è solo il noleggio dei prossimi scontri.",
		"Poco di ciò che ricevo in premio mi resta a lungo. Il mestiere consuma l'equipaggiamento più in fretta di quanto un fabbro riesca a venderlo.",
	},
	["cls.warrior.quest_complete.w31.bounty.028"] = {
		"Qualcosa per la testa sarebbe stato gradito, ma io non mi lamento. Quasi.",
		"Sei gentile. Speravo in un elmo, ma la mia zucca è abbastanza dura da aspettare.",
	},
	["cls.warrior.quest_complete.w31.bounty.029"] = {
		"nota un vecchio rammendo su un pezzo ricevuto in premio, le cuciture accurate di qualcun altro, e ci passa sopra il pollice prima di indossarlo.",
		"trova nella fodera della ricompensa le toppe di un'altra mano e le studia un momento, come se leggesse una breve lettera.",
	},
	["cls.warrior.quest_complete.w31.bounty.030"] = {
		"Da quando ho imparato a combattere con un'arma per mano, una ricompensa a una mano non è mai un ricambio. È una compagna.",
		"Un'arma leggera fra le ricompense una volta era una curiosità. Adesso anche l'altra mano vuole essere armata.",
	},
	["cls.warrior.quest_complete.w31.bounty.031"] = {
		"posa l'arma nuova accanto alla vecchia e le confronta a lungo, lunghezza contro lunghezza, filo scheggiato contro filo intatto.",
		"tiene la vecchia e la nuova arma una per mano, le soppesa, e non sembra {g:sicuro|sicura} di quale mettere via.",
	},
	["cls.warrior.quest_complete.w31.bounty.032"] = {
		"mette via la paga e dà una pacca all'arma al fianco, come a scusarsi di non averla ancora sostituita.",
		"intasca la ricompensa e stringe con affetto l'impugnatura consumata dell'arma, come se avesse temuto di essere rimpiazzata.",
	},
	["cls.warrior.quest_complete.w31.bounty.033"] = {
		"Ogni tanto una ricompensa è semplicemente cibo. Sono le uniche su cui non devo mai riflettere.",
		"Certi lavori pagano in pane e formaggio, e sono quelli che preferisco. Niente mercanti, niente fabbri: dritto al punto.",
	},
	["cls.warrior.quest_complete.w31.bounty.034"] = {
		"La ricompensa più brutta spesso è la più robusta. Un bel lavoro di solito vuol dire che qualcuno ha finito l'acciaio e ha rimediato con la lucidatura.",
		"Ho imparato a fidarmi dell'equipaggiamento semplice. Ribattini che si vedono, cinghie che si riparano, niente che luccichi per nascondere un metallo sottile.",
	},
	["cls.warrior.quest_complete.w31.bounty.035"] = {
		"Le ricompense in maglia di ferro adesso vanno dritte al mercante. Piastre o niente, e la borsa piange in tutti e due i casi.",
		"Da quando porto le piastre, metà di quello che mi offrono è un passo indietro. Lo prendo lo stesso e lo vendo a chi ha ancora la maglia.",
	},
	["cls.warrior.quest_complete.w31.bounty.036"] = {
		"Ho smesso di emozionarmi per le ricompense. Le buone sono rare, le cattive si vendono, e il fabbro prende la sua parte da entrambe.",
		"Dopo abbastanza incarichi consegnati, le ricompense smettono di essere regali e diventano magazzino. Mi mancano i regali.",
	},
	["cls.warrior.quest_complete.w31.bounty.037"] = {
		"Questo si prenderà qualche colpo che sarebbe toccato a me. Grazie, e lo dico sul serio.",
		"Tutto ciò che si mette fra me e un colpo è un regalo, qualunque cosa ti sia costato.",
	},
	["cls.warrior.quest_complete.w31.bounty.038"] = {
		"Detto fra noi, il lavoro valeva meno di questo. La mia armatura non è d'accordo, quindi taccio.",
		"È troppo, direi. I miei guanti la pensano diversamente, e il lavoro l'hanno fatto più loro.",
	},
	["cls.warrior.quest_complete.w31.bounty.039"] = {
		"Due mani su un'arma grande, o una mano e qualcosa dietro cui ripararsi. Ogni scelta di ricompensa riapre quella vecchia discussione.",
		"Arma grande o una protezione sul braccio: ne discutono i maestri, e ne discuto anch'io, ogni volta che una ricompensa mi lascia scegliere.",
	},
	["cls.warrior.quest_complete.w31.bounty.040"] = {
		"piega più volte fra le mani uno stivale appena ricevuto, ammorbidendo il cuoio prima che tocchi una strada.",
		"scioglie la rigidità delle nocche di un guanto nuovo, dito per dito, prima di infilarlo.",
	},
	["cls.warrior.quest_complete.w31.bounty.041"] = {
		"Dammi un momento. Scegliere l'equipaggiamento è l'unica cosa che faccio con calma.",
		"Aspetta, fammi guardare. È a forza di fretta che un guerriero si ritrova con la veste.",
	},
	["cls.warrior.quest_complete.w31.bounty.042"] = {
		"Il premio migliore è quello a cui non penso mai durante uno scontro. L'equipaggiamento che si nota è quello che sta cedendo.",
		"Il buon equipaggiamento sparisce addosso. Quello cattivo passa ogni scontro a ricordarmi che c'è.",
	},
	["cls.warrior.quest_complete.w31.dwarf.001"] = {
		"Finito secondo il metro dei nani: durerà più di noi due.",
		"Sistemato per sempre, come i nani sistemano le cose. Per questo non avrai bisogno di richiamarmi.",
		"Io il lavoro a metà non lo faccio. Ironforge lo verrebbe a sapere, e non me lo toglierei più di dosso.",
	},
	["cls.warrior.quest_complete.w31.dwarf.002"] = {
		"Nelle taverne di Kharanos un lavoro finito si guadagna un boccale e un brontolio su come andava fatto. Li prendo entrambi. Il brontolio è la parte nanica della lode.",
		"I nani non lodano un lavoro, ne discutono davanti a una birra. Se nessuno discute, non valeva la pena. Spero che su questo qualcuno discuta.",
	},
	["cls.warrior.quest_complete.w31.dwarf.003"] = {
		"batte due volte il palmo aperto sull'asta dell'arma, come chi firma un pezzo finito alla forgia.",
		"pianta gli stivali ben larghi e lascia uscire un grugnito profondo e soddisfatto che sembra salire dal pavimento.",
		"incrocia le braccia sul pettorale e annuisce piano, come un muratore davanti a un muro che non avrà bisogno di una seconda occhiata.",
	},
	["cls.warrior.quest_complete.w31.dwarf.004"] = {
		"L'Explorers' League dissotterra cose che il mio popolo ha fatto secoli fa e le legge come lettere. Chissà cosa direbbero di questa, ritrovata fra mille anni. «Fatta bene», spero.",
		"Vecchi lavori nanici saltano fuori dalle rovine di tutto Khaz Modan, ancora saldi. Il mio è più piccolo, ma vorrei che prendesse la stessa abitudine.",
	},
	["cls.warrior.quest_complete.w31.dwarf.005"] = {
		"Stringiamoci la mano, allora: tra la mia gente si chiude così. Un bicchiere lo suggellerebbe meglio, ma non insisto.",
		"Qua la mano. A un nano piace un affare chiuso con una stretta che si sente.",
		"Una stretta di mano, allora. I nani si fidano più di una presa che di una firma.",
	},
	["cls.warrior.quest_complete.w31.dwarf.006"] = {
		"I sacerdoti del Mystic Ward lo chiamerebbero un piccolo atto onesto nella Luce. Lascio che lo facciano. Io direi solo che è fatto bene.",
		"I nani sono arrivati alla Luce dopo gli umani, dicono i sacerdoti, e l'hanno tenuta come teniamo ogni cosa: saldamente. La parola la tengo allo stesso modo.",
	},
	["cls.warrior.quest_complete.w31.dwarf.007"] = {
		"Ci ho messo più del dovuto. Ogni nano lo dice di ogni lavoro, quindi non prenderla male.",
		"C'è una locanda qui vicino? Il lavoro di un nano finisce al bancone, come una strada finisce a una porta.",
		"Solo un po' oltre il tempo promesso. Da dove vengo io, si chiama essere in anticipo.",
	},
	["cls.warrior.quest_complete.w31.dwarf.008"] = {
		"batte la punta di ogni stivale contro la cosa dura più vicina per togliere la ghiaia, uno-due, uno-due, con lo scrupolo di un minatore.",
		"tasta ogni borsa e ogni cinghia in un ordine fisso, dall'alto in basso, e solo allora ha l'aria contenta.",
	},
	["cls.warrior.quest_complete.w31.dwarf.009"] = {
		"Un nano si ricorda un debito per duecento anni, sia quando deve sia quando gli è dovuto. Questo è pari, quindi posso scordarmelo in anticipo.",
		"Il mio popolo tiene conti nella testa che sopravvivono ai re. Fa piacere chiuderne uno pulito e liberare un po' di spazio.",
		"Pari, dunque. A Ironforge direbbero che il registro torna e il rancore può dormire.",
	},
	["cls.warrior.quest_complete.w31.dwarf.010"] = {
		"Per Ironforge e per il nome dei Bronzebeard. Non che me l'abbiano chiesto, ma mi piace dirlo.",
		"Questo è per Khaz Modan. Incidilo nella pietra, se hai uno scalpello.",
	},
	["cls.warrior.quest_complete.w31.errand.001"] = {
		"Strada facendo, ogni commissione mette i denti. Anche quelle che cominciano con un cesto.",
		"Ti chiedono di portare un pacco, e a metà strada è già una rissa. Con le commissioni va quasi sempre così.",
	},
	["cls.warrior.quest_complete.w31.errand.002"] = {
		"Quando un incarico non chiede nemmeno un colpo, le braccia si sentono derubate e le ginocchia ringraziano.",
		"Certi compiti non chiedono mai di sguainare l'acciaio. La mano torna lo stesso all'impugnatura, come la lingua sul dente che manca.",
		"Un lavoro senza scontro lascia i pugni perplessi. Continuano ad aspettare il loro turno.",
	},
	["cls.warrior.quest_complete.w31.errand.003"] = {
		"La prossima volta di' subito che servono muscoli. Avrei sciolto le spalle prima.",
		"Bastava scrivere «cercasi persona grossa» e ci si risparmiava la spiegazione lunga.",
		"Chi assolda un guerriero si ritrova un guerriero. Dalla mia parte dell'accordo, nessuna sorpresa.",
	},
	["cls.warrior.quest_complete.w31.errand.004"] = {
		"piega una mano che in questo lavoro ha parlato più della bocca, poi la toglie alla vista.",
		"si strofina col pollice le nocche sbucciate dell'altra mano, come a saldare un conto a parte.",
	},
	["cls.warrior.quest_complete.w31.errand.005"] = {
		"Libera il passaggio, scorta il carro, ritrova ciò che è sparito. Chiamalo come vuoi: finisce con me in mezzo a qualcosa di arrabbiato.",
		"Nove incarichi su dieci, comunque li si metta, si riducono a stare fra un guaio e chi ce l'ha.",
		"Le parole cambiano da una richiesta all'altra. La parte in mezzo, quella in cui mi piazzo davanti al guaio, quasi mai.",
	},
	["cls.warrior.quest_complete.w31.errand.006"] = {
		"Chi mi ha mandato vede il lavoro finito. Io ho visto cosa è rimasto a terra dietro di me, e qualcuno dovrà girarci intorno.",
		"Qui sembra tutto in ordine. Là fuori proprio no, e il disordine l'ho fatto quasi tutto io.",
	},
	["cls.warrior.quest_complete.w31.errand.007"] = {
		"sta già leggendo la faccia di chiunque abbia accanto, caso mai nasconda un secondo problema.",
		"ascolta con garbo i ringraziamenti, mentre un occhio scivola già verso la prossima faccia preoccupata.",
		"ha l'aria di chi conta quante persone in pena ci sono a portata di voce.",
	},
	["cls.warrior.quest_complete.w31.errand.008"] = {
		"Questa è chiusa. Qualunque sia il prossimo pensiero, dimmelo finché ho ancora gli stivali allacciati.",
		"Finito. Se hai un'altra cosa in testa, adesso costa meno che dopo.",
		"Sistemato. Hai un'altra preoccupazione? Fuori, prima che mi slacci qualcosa.",
	},
	["cls.warrior.quest_complete.w31.errand.009"] = {
		"Non c'è vergogna nel fare da galoppino. I maestri non hanno mai detto di quali muscoli un guerriero debba andare fiero.",
		"Portare qualcosa per tanta strada a uno sconosciuto è lavoro onesto. La schiena vorrebbe solo che fosse messo agli atti.",
	},
	["cls.warrior.quest_complete.w31.errand.010"] = {
		"riallaccia uno stivale mentre la faccenda si chiude, come se la prossima strada fosse già sotto i piedi.",
		"si tira lo zaino più su sulle spalle e strizza gli occhi verso dovunque aspetti la prossima commissione.",
	},
	["cls.warrior.quest_complete.w31.errand.011"] = {
		"C'è un registro, chissà dove, che mi elenca alla voce «attrezzi pesanti». Mi va bene, purché l'attrezzo mangi.",
		"Mi assoldano per le braccia, non per la conversazione. Mi sta bene: le braccia sono compagnia migliore.",
		"Per le mie opinioni non mi ha mai assoldato nessuno. Le braccia, invece, vanno a ruba.",
	},
	["cls.warrior.quest_complete.w31.errand.012"] = {
		"Da come me l'avevi chiesto, mi aspettavo una guerra. Era una faccenda con un brutto carattere.",
		"Mi aspettavo di peggio, a sentirti. Non che mi lamenti, eh.",
	},
	["cls.warrior.quest_complete.w31.errand.013"] = {
		"abbassa lo sguardo sugli stivali, su ciò che si sono portati dietro dal lavoro, e li gratta in silenzio sul primo spigolo.",
		"si toglie da una manica qualcosa di non identificabile e lo fa volare via prima che qualcuno chieda.",
		"si accorge di una macchia del lavoro ancora sul polso e la strofina, senza grande successo.",
	},
	["cls.warrior.quest_complete.w31.errand.014"] = {
		"Le commissioni sono il modo in cui un guerriero impara il paese: ogni steccato, ogni guado, ogni scorciatoia che non lo era.",
		"Fai abbastanza commissioni e il territorio lo impari dalle sue scorciatoie sbagliate.",
	},
	["cls.warrior.quest_complete.w31.errand.015"] = {
		"Una richiesta per la prossima volta: dimmi subito cosa si può rompere.",
		"È andata bene. Però un elenco di cose da non sfasciare avrebbe aiutato.",
	},
	["cls.warrior.quest_complete.w31.errand.016"] = {
		"Mi hanno insegnato a stare in prima fila, e metà delle volte il lavoro è guardare sotto i cespugli. Va bene così: qualcuno deve pur farlo.",
		"Gli esercizi non prevedevano la ricerca di cose perdute. Peccato: capita molto più spesso di una carica.",
	},
	["cls.warrior.quest_complete.w31.errand.017"] = {
		"aspetta di essere {g:congedato|congedata}, come impara a fare l'acciaio a nolo, senza agitarsi.",
		"resta a riposo finché la faccenda non è chiusa davvero, con una pazienza da {g:mercenario|mercenaria} indossata come un secondo mantello.",
	},
	["cls.warrior.quest_complete.w31.errand.018"] = {
		"Nessuno chiede chi mette in ordine dopo che il problema è risolto. Di solito nessuno. Di solito ci pensa il tempo.",
		"L'incarico diceva di occuparsene. Non dice mai cosa fare di quel che resta dopo.",
		"Ogni richiesta finisce con la consegna. Nessuna parla mai di chi sgombera.",
	},
	["cls.warrior.quest_complete.w31.errand.019"] = {
		"È finita. Per un po' non manderei laggiù nessuno di stomaco delicato.",
		"Tutto sistemato, ma aspetterei qualche giorno prima di andare ad ammirare il posto.",
	},
	["cls.warrior.quest_complete.w31.errand.020"] = {
		"Ogni incarico finito lascia un filo penzolante, e c'è sempre uno sconosciuto che sembra tenerne l'altro capo.",
		"Gli incarichi vengono a catena. Chiudi un anello e senti già lo strattone del successivo.",
		"In questo mestiere niente finisce pulito. Ogni incarico, andandosene, mi passa il lembo di un altro.",
	},
	["cls.warrior.quest_complete.w31.errand.021"] = {
		"dà un colpetto all'arma: se per ringraziarla o per scusarsi, difficile dirlo.",
		"posa un attimo il palmo sull'arma, come la mano sulla testa di un cane dopo una lunga camminata.",
	},
	["cls.warrior.quest_complete.w31.errand.022"] = {
		"I problemi sono quasi sempre più grossi nel racconto che là fuori. Qualcuno deve andare a controllare: tocca a me.",
		"La paura fa sembrare alto ogni problema. La mia parte del lavoro è andarci vicino e prenderne le misure.",
	},
	["cls.warrior.quest_complete.w31.errand.023"] = {
		"Braccia a noleggio, e le braccia hanno consegnato. È stato un piacere.",
		"Volevi che se ne occupasse qualcuno che non batte ciglio. Fatto.",
		"Schiena forte, pazienza corta, lavoro finito. L'offerta è tutta qui.",
	},
	["cls.warrior.quest_complete.w31.errand.024"] = {
		"Quando il lavoro è portare qualcosa, il problema non è mai il peso. È arrivare senza romperlo.",
		"Trasportare è facile. Trasportare senza ammaccare niente richiede una delicatezza che nessun esercizio insegna.",
	},
	["cls.warrior.quest_complete.w31.errand.025"] = {
		"sbriga la piccola faccenda della consegna con dita fatte più per un'asta, e se la cava lo stesso.",
		"si impappina un attimo con le piccole cortesie di chi chiude un affare: la mano è più ferma su un'impugnatura che in una stretta.",
		"sbriga l'ultima parte, quella di fino, con tutta la cura che delle mani grosse consentono, cioè poca.",
	},
	["cls.warrior.quest_complete.w31.errand.026"] = {
		"Tieni a mente la mia descrizione. I problemi come il tuo di solito hanno dei cugini.",
		"Non scordarti il mio nome. I guai di quel tipo di rado viaggiano da soli.",
		"Ricordati dove trovarmi. Quello che ti dava fastidio, di solito, ha dei parenti.",
	},
	["cls.warrior.quest_complete.w31.errand.027"] = {
		"Quando chi chiede dice «facci due chiacchiere», sa benissimo che suono ha la parola di un guerriero.",
		"Chi chiede con garbo dice «convincili». Intende quello che intendono tutti quando si rivolgono a qualcuno in armatura.",
	},
	["cls.warrior.quest_complete.w31.errand.028"] = {
		"guarda a lungo da dove è {g:venuto|venuta}, verso ciò che il lavoro si è lasciato dietro, prima di voltarsi ai ringraziamenti.",
		"indugia sul pensiero di quel che è rimasto là fuori, poi si lascia riportare qui dalla voce di chi ringrazia.",
	},
	["cls.warrior.quest_complete.w31.errand.029"] = {
		"Assoldano le braccia e non chiedono mai come stanno. Le mie vorrebbero sporgere reclamo.",
		"Chi ha chiesto il lavoro vuole sapere com'è andata. Alle spalle non lo chiede nessuno.",
	},
	["cls.warrior.quest_complete.w31.errand.030"] = {
		"Avevi detto che sarebbe stato semplice. Lo è stato, fino al momento in cui ha smesso di esserlo.",
		"Un lavoro semplice, dicevi. Aveva le sue idee in proposito.",
		"Semplice, mi avevi detto. Al lavoro, però, nessuno l'aveva detto.",
	},
	["cls.warrior.quest_complete.w31.errand.031"] = {
		"Lo spazio fra un incarico e il successivo è l'unico momento in cui non sono il braccio di nessuno. È breve, e me ne accorgo.",
		"Per qualche passo dopo una consegna non appartengo al problema di nessuno. Quei passi li faccio piano.",
	},
	["cls.warrior.quest_complete.w31.errand.032"] = {
		"lancia un'occhiata avanti con l'espressione di chi scorre un elenco invisibile agli altri.",
		"pare già altrove, gli occhi alla cosa successiva, mentre i ringraziamenti gli cadono alle spalle.",
	},
	["cls.warrior.quest_complete.w31.errand.033"] = {
		"Quando si tratta di andare a prendere qualcosa, la cosa voluta è sempre più piccola del fastidio di procurarla.",
		"Le commissioni di recupero sono una lezione di proporzioni: una cosa minuscola, tanta strada, e in mezzo tutta la stazza di un guerriero.",
	},
	["cls.warrior.quest_complete.w31.errand.034"] = {
		"È finita. Da quelle parti, per un po', occhio a dove si mettono i piedi: non ho lavorato di fino.",
		"Finito, ma senza eleganza. Chi passa di là guardi bene dove mette i piedi.",
	},
	["cls.warrior.quest_complete.w31.errand.035"] = {
		"Quello che un posto teme lo capisci da cosa paga un guerriero per fare.",
		"Ogni incarico è una piccola mappa delle paure di qualcuno. L'ho appena percorsa da un capo all'altro.",
		"Chiedi per cosa la gente paga un guerriero e saprai cosa le toglie il sonno.",
	},
	["cls.warrior.quest_complete.w31.errand.036"] = {
		"sta lì come un muro a nolo a cui hanno appena detto che può sedersi.",
		"si scioglie di un grado appena: la postura di chi presta i muscoli e ha finito il turno.",
	},
	["cls.warrior.quest_complete.w31.errand.037"] = {
		"Un incarico finito vuol dire che tre persone hanno saputo che c'è un guerriero in giro. Mi preparo.",
		"La voce gira più in fretta di quanto cammini io. Il prossimo che chiede starà già provando il discorso.",
	},
	["cls.warrior.quest_complete.w31.errand.038"] = {
		"Se mai ci sarà ancora qualcosa da portare, lo farò. Solo, per strada mi lamenterò un po' di più.",
		"Trasporto volentieri per te un'altra volta. I brontolii sono compresi.",
	},
	["cls.warrior.quest_complete.w31.errand.039"] = {
		"L'incarico chiedeva una fine, e le fini sono il mio mestiere. Mi piacerebbe comunque sapere se c'era un modo più gentile.",
		"Il guerriero è la risposta a cui si ricorre quando quelle più gentili finiscono. A volte mi chiedo quanto le abbiano cercate.",
	},
	["cls.warrior.quest_complete.w31.errand.040"] = {
		"Per la cronaca, i muscoli hanno anche una testa. Ha contato ogni passo.",
		"Muscoli a nolo, certo, ma muscoli con la memoria. Mi ricorderò chi mi manda dove.",
	},
	["cls.warrior.quest_complete.w31.errand.041"] = {
		"Qui vicino c'è qualcun altro che sta raccogliendo il coraggio per chiedermi qualcosa. Quasi lo sento.",
		"C'è sempre qualcuno che gira ai margini di una consegna, in attesa del suo turno per avere un problema.",
	},
	["cls.warrior.quest_complete.w31.errand.042"] = {
		"Ti serviva qualcuno che andasse dove tu non vai. È il mestiere, ed è fatto.",
		"C'è chi va perché altri non debbano andarci. Stavolta è toccato a me, e volentieri.",
	},
	["cls.warrior.quest_complete.w31.errand.043"] = {
		"«Un piccolo favore», lo chiamano sempre. Devo ancora incontrare un piccolo favore che non venga con una lunga camminata.",
		"I piccoli favori sono i più pesanti. Quelli grossi, almeno, avvisano.",
	},
	["cls.warrior.quest_complete.w31.errand.044"] = {
		"conta qualcosa sulle dita, borbotta, e abbassa un dito per sempre.",
		"batte il pollice su una nocca: un conto privato dei lavori fatti, che non mostra a nessuno.",
	},
	["cls.warrior.quest_complete.w31.errand.045"] = {
		"Chi assolda i muscoli, a lavoro finito, sta sempre un passo più in là. Non me la prendo. Non troppo.",
		"Alla gente il guerriero piace di più quando guarda dall'altra parte.",
	},
	["cls.warrior.quest_complete.w31.errand.046"] = {
		"Prima che vada: c'è un secondo lavoro nascosto dietro questo? Di solito c'è.",
		"Aspetto un attimo, nel caso la vera richiesta arrivi adesso.",
	},
	["cls.warrior.quest_complete.w31.errand.047"] = {
		"Tanti incarichi arrivano con un numero attaccato. Mai «un po'». Un numero, e sempre uno in più di quanto vorrei.",
		"Chi assegna questi compiti adora i conti. Ultimamente ho contato cose che non sapevo andassero contate.",
	},
	["cls.warrior.quest_complete.w31.errand.048"] = {
		"inarca la schiena finché qualcosa lì dentro non fa un piccolo schiocco di assenso.",
		"si torce in vita finché la schiena non si assesta, come un mulo finalmente liberato dal basto.",
	},
	["cls.warrior.quest_complete.w31.errand.049"] = {
		"C'è una sua onestà nell'essere {g:assoldato|assoldata} per la forza. Nessuno finge di volere il mio parere su qualcosa.",
		"I muscoli sono la cosa più onesta che ho da offrire. Fanno esattamente quello che promettono.",
	},
	["cls.warrior.quest_complete.w31.errand.050"] = {
		"Se vai a vedere, portati uno stomaco forte.",
		"Puoi andare a controllare, ma a stomaco vuoto, se fossi in te.",
	},
	["cls.warrior.quest_complete.w31.errand.051"] = {
		"Anni di incarichi così, e ancora non capisco da come me li chiedono quali finiranno male.",
		"Lunghi anni di lavoro a nolo mi hanno insegnato una cosa: per le richieste educate bisogna portarsi più roba.",
		"Ormai sono così tanti lavori che si confondono. Chi li chiedeva no: tutti mi guardavano con la stessa speranza.",
	},
	["cls.warrior.quest_complete.w31.errand.052"] = {
		"Qualunque cosa ci fosse da fare là fuori, l'ha fatta qualcuno a cui non dispiace sporcarsi.",
		"La prossima volta che un lavoro ha un centro sporco, sai di chi sono le mani da mandare.",
	},
	["cls.warrior.quest_complete.w31.forsaken.001"] = {
		"Sotto il Re dei Lich portavo a termine ogni compito che mi davano, perché non c'era scelta. Questo l'ho finito perché l'avevo detto io. Stesse mani. Padrone diverso.",
		"Un tempo i compiti venivano eseguiti attraverso di me. Ora li eseguo io. Una differenza così piccola da vedere, e così grande da sentire.",
		"Il Flagello non ringraziava nessuno. Nemmeno io, allora. Essere ringraziati adesso è una cosa strana in cui stare.",
	},
	["cls.warrior.quest_complete.w31.forsaken.002"] = {
		"Per la Dama Oscura, allora. Non ne saprà mai niente, ed è giusto così.",
		"Segnalo come concluso a nome di Sylvanas. Lei non ha bisogno di saperlo; io sì.",
		"Una vittoria per Sylvanas, nel suo piccolo. È nel piccolo che vincono i morti.",
	},
	["cls.warrior.quest_complete.w31.forsaken.003"] = {
		"alza le spalle, e qualcosa in una spalla torna al suo posto con un piccolo scatto secco.",
		"china la testa, e il collo risponde con un attimo di ritardo e un lieve cigolio.",
		"intreccia le mani davanti alla cintura, di una pazienza perfetta, come chi aspetta che venga letta una somma.",
	},
	["cls.warrior.quest_complete.w31.forsaken.004"] = {
		"Finito. Ti direi che mi dolgono le ossa, ma a dire il vero dolgono dalla tomba in poi.",
		"Sì, sono {g:morto|morta}. Il lavoro però è vivo e vegeto. Dagli un'occhiata.",
	},
	["cls.warrior.quest_complete.w31.forsaken.005"] = {
		"Le guardie di Undercity brontolano che la città non si fida di niente che non sia scritto due volte. Io ho mantenuto la parola senza una goccia d'inchiostro. Che conti per qualcosa.",
		"La promessa di un Reietto vale ben poco per i vivi, lo so. Proprio per questo mantengo la mia con tanta cura.",
	},
	["cls.warrior.quest_complete.w31.forsaken.006"] = {
		"Ogni volta che un vivo mi affida un compito c'è dentro una cosa strana: fiducia, data a un cadavere. Non la spreco.",
		"A volte i vivi si fidano di una cosa morta per finire il loro lavoro. Lordaeron non aveva mai visto niente del genere, e non vorrei che diventasse un errore.",
	},
	["cls.warrior.quest_complete.w31.forsaken.007"] = {
		"L'Orda ha dato un posto ai Reietti quando nessun altro lo faceva. Io pago l'affitto così.",
		"Di' al resto dell'Orda che i morti fanno la loro parte.",
		"Mettilo a credito dell'Orda. I Reietti tengono i conti, e non ci scordiamo una riga.",
	},
	["cls.warrior.quest_complete.w31.forsaken.008"] = {
		"si allontana con un'andatura che non cambia mai, il passo di un corpo che non ha più niente da stancare.",
		"assesta l'armatura sopra un incavo dove un tempo c'era carne, e tira le cinghie ben strette contro l'osso.",
	},
	["cls.warrior.quest_complete.w31.forsaken.009"] = {
		"I morti hanno tempo, se non altro. Non ho avuto fretta. I vivi scambiano la cura per lentezza: lasciamoli fare.",
		"Non c'è più fretta in me. L'ho finito al passo giusto per una cosa del genere, e niente in me si è lamentato.",
	},
	["cls.warrior.quest_complete.w31.forsaken.010"] = {
		"Il tuo guaio è sepolto. Di sepolture me ne intendo un poco.",
		"Sepolto, per così dire. Io lo saprei.",
		"È finita. Ringraziami oppure no: non ho nessun posto dove dover andare.",
	},
	["cls.warrior.quest_complete.w31.gnome.001"] = {
		"Compito completato, nessuna esplosione. Per uno gnomo è un punteggio perfetto.",
		"Finito, e niente ha preso fuoco. Il mio popolo lo chiamerebbe elegante.",
		"Zero detonazioni dall'inizio alla fine. Scrivilo: da qualche parte è un record.",
	},
	["cls.warrior.quest_complete.w31.gnome.002"] = {
		"Fatica stimata contro fatica reale: sbagliata di un bel margine, come sempre. Gli gnomi non smettono mai di stimare, e il mondo non smette mai di correggerci.",
		"L'avevo pianificato in passaggi ordinati. I passaggi sono venuti in un altro ordine, con qualche aggiunta. Uno gnomo impara ad amare la revisione più del progetto.",
	},
	["cls.warrior.quest_complete.w31.gnome.003"] = {
		"spunta qualcosa sulle dita una per una, muovendo le labbra per ogni voce, poi chiude la mano sull'ultima come chi archivia una pratica.",
		"saltella una volta sulle punte e batte le mani, un solo applauso rapido, poi si ricorda di fare la faccia seria.",
		"strizza gli occhi verso chi è più vicino, fa un rapido calcolo dietro lo sguardo e annuisce al risultato.",
	},
	["cls.warrior.quest_complete.w31.gnome.004"] = {
		"Tinker Town non smette mai di ronzare, con tutti quegli gnomi che si costruiscono la strada di casa. La mia parte non è una macchina: è un mucchio di piccoli lavori, ognuno finito. Stesso motore, ingranaggio diverso.",
		"Ogni gnomo di Ironforge lavora alla strada di casa, dicono gli inventori, anche chi non lo sa. La mia officina è semplicemente la strada.",
	},
	["cls.warrior.quest_complete.w31.gnome.005"] = {
		"Tutto a posto! Commenti sul procedimento? Agli gnomi piacciono i commenti. Quasi sempre.",
		"Finito. Se hai osservazioni, le prendo. Gli gnomi collezionano appunti come i nani collezionano rancori.",
		"Tutto finito. L'ho anche cronometrato, ma il numero non lo vuoi sapere. Nemmeno io.",
	},
	["cls.warrior.quest_complete.w31.gnome.006"] = {
		"Quasi tutti gli gnomi risolvono un problema costruendo qualcosa. Io questo l'ho risolto colpendolo e rifiutandomi di andarmene. Gli inventori lo chiamerebbero rozzo. Ha funzionato al primo colpo.",
		"Uno gnomo guerriero è una macchina strana: tutta l'astuzia del mio popolo puntata lungo una strada cortissima e molto contundente. Questa ha funzionato al primo tentativo.",
	},
	["cls.warrior.quest_complete.w31.gnome.007"] = {
		"A Mekkatorque piacciono i rapporti con le cifre. Il mio: un compito, uno gnomo, zero scuse.",
		"Di' a Mekkatorque, se mai lo incontri, che uno gnomo ce l'ha fatta senza un solo congegno.",
	},
	["cls.warrior.quest_complete.w31.gnome.008"] = {
		"si spolvera le piccole mani con uno sfregamento rapido ed efficiente, come chi ha appena finito di saldare.",
		"risistema le cinghie dell'equipaggiamento in un ordine nuovo, appena migliore, e approva visibilmente il miglioramento.",
		"toglie una macchia da un guanto con la manica, lo solleva all'altezza degli occhi e lo lucida un altro po'.",
	},
	["cls.warrior.quest_complete.w31.gnome.009"] = {
		"I nani hanno aperto Ironforge al mio popolo quando Gnomeregan è caduta. Non posso ripagarli da soli, così ripago chiunque mi chieda aiuto. Questa è un'altra rata.",
		"Di questi tempi gli gnomi vivono di una gentilezza nanica. Il minimo che uno gnomo armato possa fare è ricambiare, a voce alta e con buona mira.",
	},
	["cls.warrior.quest_complete.w31.gnome.010"] = {
		"Gnomo piccolo, compito grosso, risultato pulito. È la proporzione che conta.",
		"In proporzione, è il lavoro più duro che qualcuno abbia mai fatto per te.",
		"A parità di peso, aiuto migliore non lo troverai.",
	},
	["cls.warrior.quest_complete.w31.human.001"] = {
		"Compito eseguito, perso solo un po' di cuoio. Ecco il rapporto.",
		"Il rapporto è semplice: è finita, sono {g:intero|intera}, e l'equipaggiamento sopravviverà.",
		"Rientro a rapporto, come i sergenti di Stormwind lo martellano in testa a ogni recluta: compito eseguito, nessuna perdita degna di nota.",
	},
	["cls.warrior.quest_complete.w31.human.002"] = {
		"Stormwind ha un ragazzo sul trono e un reggente al suo fianco, mentre il re è scomparso. Chi serve quel regno impara a finire il lavoro chiunque stia guardando dall'alto.",
		"Nessuno sa dove sia finito re Varian. Il regno va avanti con un bambino incoronato e Bolvar accanto a lui. Vado avanti anch'io, un compito finito dopo l'altro.",
	},
	["cls.warrior.quest_complete.w31.human.003"] = {
		"unisce i talloni senza pensarci, un riflesso da piazza d'armi, poi li lascia riaprire piano.",
		"ruota il collo, fa scrocchiare una nocca e cerca con lo sguardo la panca più vicina, in quest'ordine.",
		"infila i pollici nella cintura e dondola sui talloni, con l'aria di un soldato qualunque libero dal servizio in una taverna di Goldshire.",
	},
	["cls.warrior.quest_complete.w31.human.004"] = {
		"I sacerdoti del mio popolo direbbero che è stata la Luce a guidarmi. Io direi i piedi, ma davanti a un altare non discuto.",
		"Gli umani ringraziano la Luce per ciò che va bene. Io aggiungo una parola per un buon paio di stivali, sottovoce, nel caso la Luce non si occupi di calzature.",
		"Il merito va alla Luce, com'è giusto tra la mia gente. Le vesciche me le tengo io: quelle sono mie.",
	},
	["cls.warrior.quest_complete.w31.human.005"] = {
		"Consideralo sistemato. I sergenti dicono che un lavoro non è chiuso finché qualcuno non lo dice ad alta voce. Lo sto dicendo.",
		"Per Stormwind, e per chi resta col lavoro in mano. È chiusa.",
	},
	["cls.warrior.quest_complete.w31.human.006"] = {
		"A Stormwind una cosa così richiederebbe un impiegato, un sigillo e tre firme. Un cenno fa lo stesso lavoro, e non sbava.",
		"Stormwind chiude i suoi affari con inchiostro e ceralacca. Un guerriero li chiude con un cenno. Il nostro è più rapido e nessuno perde le carte.",
	},
	["cls.warrior.quest_complete.w31.human.007"] = {
		"Un nano direbbe che ci ho messo troppo, un elfo che ho avuto fretta. Gli umani stanno nel mezzo. È finita.",
		"Troppo in fretta per i gusti di un elfo, troppo piano per quelli di uno gnomo. Noi umani finiamo al passo umano.",
		"Gli umani finiscono le cose a metà strada tra la pazienza di un elfo e la testardaggine di un nano. Pare che funzioni.",
	},
	["cls.warrior.quest_complete.w31.human.008"] = {
		"slaccia un bracciale, ne scuote fuori qualcosa e lo riallaccia con dita rapide ed esperte.",
		"si scuote la strada dagli stivali, prima uno poi l'altro, come un soldato che rientra da una lunga ronda.",
		"posa l'arma il tempo di ridare sensibilità a una mano, poi la riprende come se non l'avesse mai lasciata.",
	},
	["cls.warrior.quest_complete.w31.human.009"] = {
		"Al Lion's Pride lo racconterebbero due volte, la seconda con un drago dentro. Io lo lascio della sua misura vera.",
		"Le taverne degli umani hanno una regola: ogni impresa cresce un po' a ogni racconto. Questa parte piccola, così ha spazio.",
	},
	["cls.warrior.quest_complete.w31.human.010"] = {
		"Sul mio onore, è finita. E gli umani prendono quella frase più sul serio di quanto lascino vedere.",
		"Hai la mia parola. Gli umani ci giurano sopra più che su qualsiasi cosa porti una corona.",
	},
	["cls.warrior.quest_complete.w31.kaldorei.001"] = {
		"Ishnu-alah. Che la fortuna ti accompagni come ha accompagnato me.",
		"Ande'thoras-ethil: che i tuoi affanni diminuiscano. Ho appena cominciato a dargli una mano.",
		"Una buona parola per salutarsi, dunque: ishnu-alah. La penso fino in fondo.",
	},
	["cls.warrior.quest_complete.w31.kaldorei.002"] = {
		"Gli anziani di Darnassus pesano un'azione per ciò che ha risparmiato, non per ciò che ha rotto. Misurata così, questa ne esce bene.",
		"Giudica un compito da ciò che ha lasciato in piedi, dicono gli anziani. Questo, quasi sempre, ha lasciato le cose in piedi. Posso conviverci.",
		"Darnassus conta ciò che un combattente risparmia con la stessa cura di ciò che colpisce, dicono gli anziani. Ho risparmiato quel che potevo.",
	},
	["cls.warrior.quest_complete.w31.kaldorei.003"] = {
		"posa il palmo sul cuore e china il capo, una cortesia lenta e formale con dentro qualcosa del tempio.",
		"abbassa gli occhi un istante, e quando li rialza il tenue argento che hanno sembra più quieto.",
		"allenta la presa sull'arma un dito dopo l'altro, senza fretta, come chi libera un uccello.",
	},
	["cls.warrior.quest_complete.w31.kaldorei.004"] = {
		"Se Elune guarda come dicono le sacerdotesse, in questo lavoro ha visto più camminare che combattere. Spero che la dea abbia pazienza per chi cammina.",
		"Elune tiene d'occhio anche le cose piccole, insegnano le sacerdotesse del tempio. Questa era piccola. Mi piace pensare che le sia caduta comunque sotto lo sguardo.",
		"Il tempio insegna che a Elune i miei ringraziamenti non servono. Gliene do un po' lo stesso: fa bene a me.",
	},
	["cls.warrior.quest_complete.w31.kaldorei.005"] = {
		"Niente di rotto che non andasse rotto. Il mio popolo preferisce chiudere un compito con garbo.",
		"Concluso con cura, alla maniera dei kaldorei: il lavoro compiuto e il posto lasciato intero.",
	},
	["cls.warrior.quest_complete.w31.kaldorei.006"] = {
		"Shan'do, dice il mio popolo per un maestro onorato sopra ogni altro. Gli istruttori del Warrior's Terrace non chiedono mai quel titolo: preferiscono vedere il lavoro finito.",
		"Un kaldorei onora un maestro portando a termine ciò a cui l'insegnamento serviva. Ogni compito chiuso è un piccolo inchino a chi ha addestrato queste braccia.",
	},
	["cls.warrior.quest_complete.w31.kaldorei.007"] = {
		"Elune-adore. Che il suo sguardo su di te sia gentile come lo è stato su di me.",
		"Come diciamo a Darnassus: Elune-adore. Il lavoro è finito; la benedizione è gratis.",
	},
	["cls.warrior.quest_complete.w31.kaldorei.008"] = {
		"prende un lungo respiro e lo lascia andare così piano che sembra durare un poco, come se il compito {g:lo|la} lasciasse per gradi.",
		"sistema l'arma sulla schiena con un solo movimento fluido e un lieve fruscio di cuoio.",
	},
	["cls.warrior.quest_complete.w31.kaldorei.009"] = {
		"Malfurion dorme nel Sogno, e i kaldorei aspettano che si svegli. L'attesa pesa meno con qualcosa di finito alle spalle. Ora ce n'è una in più.",
		"Il mio popolo aspetta che un arcidruido si risvegli. Le lunghe attese chiedono piccole cose finite su cui poggiare i piedi. Eccone una.",
		"Mentre l'arcidruido dorme, noi altri badiamo al mondo desto. Io ne ho custodito un piccolo angolo.",
	},
	["cls.warrior.quest_complete.w31.kaldorei.010"] = {
		"Con la mia statura ho visto tutto il lavoro fin dall'inizio. Purtroppo vederlo non l'ha reso più corto.",
		"Da quassù il compito sembrava piccolo. Gli elfi giudicano male le cose piccole: guardiamo tutto dall'alto in basso.",
	},
	["cls.warrior.quest_complete.w31.oath.001"] = {
		"Una promessa è solo un rumore finché il lavoro non la raggiunge. Raggiunta.",
		"Le parole costano poco finché non tocca accompagnarle fino in fondo. Questa l'ho accompagnata.",
		"Ti avevo dato una frase. Adesso sotto c'è anche il fatto.",
	},
	["cls.warrior.quest_complete.w31.oath.002"] = {
		"I ringraziamenti mi cadono addosso come un regalo per cui non ho niente da dare in cambio. Non so mai dove mettere le mani.",
		"La gratitudine è più difficile da incassare di un colpo. Per un colpo, almeno, so come piantare i piedi.",
		"Meglio un colpo che un grazie sentito. Al colpo, almeno, so come prepararmi.",
	},
	["cls.warrior.quest_complete.w31.oath.003"] = {
		"Basta, ti prego. Ancora un grazie e dovrò cercarmi un posto dove nascondermi.",
		"Di gratitudine ne ho avuta abbastanza. Ci inciamperò fino all'uscita.",
	},
	["cls.warrior.quest_complete.w31.oath.004"] = {
		"riceve i ringraziamenti come incasserebbe un colpo: piedi piantati, occhi bassi, in attesa che passi.",
		"studia con grande interesse un punto per terra finché la gratitudine non si esaurisce.",
		"si gratta la nuca, con l'aria di chi è più avvezzo alle urla che ai grazie.",
	},
	["cls.warrior.quest_complete.w31.oath.005"] = {
		"Ho fatto ciò che mi era stato chiesto. Se andasse chiesto, è una domanda che mi porterò dietro per un po'.",
		"Il lavoro è finito. Che fosse quello giusto, ne sono meno {g:sicuro|sicura}, e quel tipo di dubbio non lo paga nessuno.",
	},
	["cls.warrior.quest_complete.w31.oath.006"] = {
		"A chi presta le braccia di rado si danno le ragioni, solo le indicazioni. Lo scopo di questo lavoro lo prendo sulla fiducia.",
		"A chi porta l'arma nessuno deve il perché. Quasi tutti se lo tengono, e io li lascio fare.",
		"Indicazioni, sì. Ragioni, di rado. Funziona così per chi tiene l'acciaio.",
	},
	["cls.warrior.quest_complete.w31.oath.007"] = {
		"Ho dato la mia parola e l'ho mantenuta. Mettila fra le cose su cui puoi appoggiarti.",
		"Avevi la mia parola. Adesso ne hai anche la prova.",
	},
	["cls.warrior.quest_complete.w31.oath.008"] = {
		"Per me un lavoretto. Per chi me l'ha chiesto, magari la cosa peggiore della settimana. Vale la pena ricordarlo.",
		"Quello che per me è un'ora di fastidio può essere tutto il guaio di qualcun altro. Cerco di ricordare da che parte sto.",
		"«Piccolo» è una parola per chi fa il lavoro, mai per chi ne aveva bisogno.",
	},
	["cls.warrior.quest_complete.w31.oath.009"] = {
		"abbassa il mento una volta, piano, come chi depenna una riga da un elenco che tiene dentro di sé.",
		"china il capo con una gravità che l'occasione quasi non richiede, come se avesse sciolto un voto.",
	},
	["cls.warrior.quest_complete.w31.oath.010"] = {
		"Spero fosse importante quanto diceva la tua faccia.",
		"Quando me l'hai chiesto, la tua faccia diceva che era vitale. Continuo a fidarmi della tua faccia.",
	},
	["cls.warrior.quest_complete.w31.oath.011"] = {
		"Mantenere la parola mi è costato più che darla. È il cambio di sempre, e continuo a pagarlo.",
		"Le promesse si fanno alla leggera e si consegnano col peso addosso. Le spalle sanno quale parte ho appena finito.",
	},
	["cls.warrior.quest_complete.w31.oath.012"] = {
		"scaccia i ringraziamenti con un largo gesto della mano, il che spinge solo chi ringrazia a insistere.",
		"allontana il grazie con un gesto, come si scaccia un moscerino, ma con più garbo.",
	},
	["cls.warrior.quest_complete.w31.oath.013"] = {
		"Se il lavoro aveva un'altra sponda, anche lì qualcuno aveva le sue ragioni. Nessuno mi paga per sentirle.",
		"Ciascun lavoro ha un'altra sponda, e qualcuno fermo lì con le sue ragioni.",
	},
	["cls.warrior.quest_complete.w31.oath.014"] = {
		"Detto e fatto. Niente lasciato in sospeso.",
		"Come d'accordo. Alla lettera.",
		"Un patto è un patto. Il mio l'ho rispettato.",
	},
	["cls.warrior.quest_complete.w31.oath.015"] = {
		"Entro la fine del mese non se ne ricorderà nessuno. Forse chi me l'ha chiesto. È il numero giusto di persone.",
		"Non ne nascerà nessuna canzone. Una persona ha un pensiero in meno, che è una cosa più piccola e migliore.",
	},
	["cls.warrior.quest_complete.w31.oath.016"] = {
		"tende la mano per suggellare la cosa e, se la stringono, stringe un filo troppo forte, per l'abitudine di tenere cose che si ribellano.",
		"stringe per un attimo appena la mano che gli viene offerta, misurando una presa allenata sulle aste.",
	},
	["cls.warrior.quest_complete.w31.oath.017"] = {
		"La ricompensa finisce nello zaino. La parola mantenuta va più in fondo, dove stanno le poche cose di cui sono {g:sicuro|sicura}.",
		"Quel che mi spetta sta in un borsello. Quel che mi dà mantenere la parola non sta da nessuna parte, e non serve che ci stia.",
	},
	["cls.warrior.quest_complete.w31.oath.018"] = {
		"È fatto, come volevi. Spero che volerlo fosse saggio.",
		"Finito. Se sia stata una gentilezza, lo dirà il tempo.",
		"Ecco quel che chiedevi. Speriamo tutti e due che fosse la cosa giusta da chiedere.",
	},
	["cls.warrior.quest_complete.w31.oath.019"] = {
		"Ringraziamenti da alluvione scampata. Io avevo fatto di meno: una pozzanghera, forse.",
		"Ringraziamenti in eccesso, come al solito. Me ne vergognerò per almeno un miglio.",
	},
	["cls.warrior.quest_complete.w31.oath.020"] = {
		"si ferma, come a misurare il lavoro finito contro la fatica che è costato, e pare arrivare a metà strada.",
		"rigira la faccenda conclusa nella testa, in modo visibile, come un sassolino trovato nello stivale.",
	},
	["cls.warrior.quest_complete.w31.oath.021"] = {
		"Se mai servisse farlo una seconda volta, chiedi. Stessa parola, mantenuta allo stesso modo.",
		"Chiamami un'altra volta. La promessa viene con le braccia, senza sovrapprezzo.",
	},
	["cls.warrior.quest_complete.w31.oath.022"] = {
		"Nessuno l'avrebbe saputo se mi fossi {g:fermato|fermata} a metà. È proprio per questo che non l'ho fatto.",
		"La parte migliore di una parola mantenuta è che nessuno mi guardava mentre la mantenevo.",
	},
	["cls.warrior.quest_complete.w31.oath.023"] = {
		"C'è chi chiede aiuto e chi vuole un'arma che non deve riportarsi a casa. Non so mai bene quale delle due io sia appena {g:stato|stata}.",
		"Un aiuto o un'arma presa in prestito? Con quasi tutti, direi entrambi, e mi dà meno fastidio di quanto dovrebbe.",
	},
	["cls.warrior.quest_complete.w31.oath.024"] = {
		"accoglie una parola gentile di ringraziamento e non ha la minima idea di cosa farne, si vede.",
		"si irrigidisce un poco sotto la gratitudine, una fortezza senza porte per i complimenti.",
	},
	["cls.warrior.quest_complete.w31.oath.025"] = {
		"Il mestiere non è solo combattere bene. È scegliere di chi fare tuoi i problemi. Questa volta credo di aver scelto bene.",
		"La vera scelta di un guerriero viene prima di ogni scontro: di chi prendersi i guai. Questo me lo prenderei due volte.",
	},
	["cls.warrior.quest_complete.w31.oath.026"] = {
		"Racconta che un guerriero ha dato la sua parola e l'ha portata fino in fondo, attraverso tutto quel che si è messo in mezzo.",
		"Qualunque cosa si sia messa fra la mia parola e il mantenerla, ha perso.",
	},
	["cls.warrior.quest_complete.w31.oath.027"] = {
		"I tuoi ringraziamenti sono... ricevuti. Con piacere. In questa parte non sono {g:bravo|brava}.",
		"Grazie per il grazie. Ecco, più garbo di così non ne ho.",
	},
	["cls.warrior.quest_complete.w31.oath.028"] = {
		"esita sulla consegna per il tempo di un pensiero trattenuto, poi la lascia andare.",
		"per un momento sembra sul punto di chiedere qualcosa sul lavoro, poi ci ripensa.",
	},
	["cls.warrior.quest_complete.w31.oath.029"] = {
		"Strano come un solo grazie possa rifare di un acciaio a nolo una persona, per un momento.",
		"Quando mi ringraziano sono qualcuno. Quando mi assoldano sono qualcosa. Vanno bene entrambe; la prima calza meglio.",
	},
	["cls.warrior.quest_complete.w31.oath.030"] = {
		"Valeva la pena farlo. Non tutti gli incarichi la valgono, quindi lo dico quando capita.",
		"Questo valeva il mio tempo. Non lo dico a tutti.",
		"Certi lavori sono solo lavoro. Questo aveva un senso, e voglio che tu sappia che l'ho notato.",
	},
	["cls.warrior.quest_complete.w31.oath.031"] = {
		"La parola data a uno sconosciuto è la più pulita. Niente mi lega a lui se non la parola stessa.",
		"Mantenere una promessa con qualcuno che forse non rivedrò mai: è lì che si vede se era davvero una promessa.",
	},
	["cls.warrior.quest_complete.w31.oath.032"] = {
		"solleva appena il mento, con la dignità semplice di chi ha fatto esattamente ciò che aveva detto.",
		"resta un attimo in silenzio, a piedi ben piantati, e lascia che la parola mantenuta parli da sé.",
	},
	["cls.warrior.quest_complete.w31.oath.033"] = {
		"Non saprò mai se la storia che mi hanno raccontato fosse intera. La mia parte l'ho fatta con onestà: almeno quella è mia.",
		"Le mezze verità accompagnano quasi ogni richiesta. La mia metà, almeno, era vera.",
	},
	["cls.warrior.quest_complete.w31.oath.034"] = {
		"No, grazie a te. Un lavoro che vale la pena è una piccola gentilezza anche per chi lo fa.",
		"Non ringraziarmi troppo. Avevo bisogno di dare qualcosa da fare a queste mani.",
	},
	["cls.warrior.quest_complete.w31.oath.035"] = {
		"Ogni incarico ha un momento in cui mollare sembra ragionevole. La parola data è ciò che lo fa sembrare meno.",
		"A metà di quasi ogni lavoro, arrendersi comincia ad avere senso. È lì che una promessa si guadagna il pane.",
	},
	["cls.warrior.quest_complete.w31.oath.036"] = {
		"sembra riporre il momento da qualche parte dietro gli occhi, come certi si mettono in tasca un sasso liscio.",
		"resta in silenzio un po' più di quanto la faccenda richieda, come se ne stesse ancora sommando il valore.",
	},
	["cls.warrior.quest_complete.w31.oath.037"] = {
		"accetta i ringraziamenti con la disinvoltura di una lunga pratica, che non è la stessa cosa che sentircisi a proprio agio.",
		"ha sentito così spesso ringraziamenti come questi che la faccia fa da sé la cosa giusta.",
	},
	["cls.warrior.quest_complete.w31.orc.001"] = {
		"I grunt dicono che una promessa deve tornare a casa con chi l'ha fatta. Questa è tornata.",
		"La mia parola è uscita con me ed è rientrata con me. L'onore di un orco non chiede altro.",
		"Promesso, portato, reso. Un orco tiene i conti corti.",
	},
	["cls.warrior.quest_complete.w31.orc.002"] = {
		"Gli orchi portano i debiti allo scoperto, come cicatrici. Questo è saldato, e sento tacere il punto dove pesava.",
		"A un orco dovere qualcosa sta stretto. Essere in credito, peggio. Qui non resta né l'uno né l'altro: la chiusura più pulita che esista.",
	},
	["cls.warrior.quest_complete.w31.orc.003"] = {
		"si batte una volta il pugno sul petto, il saluto dei grunt, e lascia ricadere il braccio.",
		"porta il pugno chiuso al cuore, all'usanza degli orchi, e ce lo tiene un istante più di quanto la cortesia richieda.",
		"si colpisce il petto col taglio del pugno, un colpo breve e sonoro, come un grunt che chiude un rapporto.",
	},
	["cls.warrior.quest_complete.w31.orc.004"] = {
		"Zug zug, come dicono i peon. Lavoro finito: nessuna vergogna a usare la loro parola.",
		"A Orgrimmar anche i peon conoscono la risposta giusta: zug zug. Finito, dunque.",
		"Niente discorsi. Zug zug, e me ne vado.",
	},
	["cls.warrior.quest_complete.w31.orc.005"] = {
		"Doomhammer lasciò a Thrall la sua armatura, il suo martello e il lavoro da finire. Gli orchi ne hanno tratto una lezione: un compito passato a te va saldato per intero.",
		"Il Capoguerra ha portato a termine ciò che Doomhammer aveva cominciato. Al confronto, finire la commissione di un altro è poca cosa. L'abitudine è la stessa.",
	},
	["cls.warrior.quest_complete.w31.orc.006"] = {
		"Se qualcuno dubita che sia stato fatto a dovere, mandalo da me. Gli orchi i dubbi li chiariscono faccia a faccia.",
		"Dubbi sul lavoro? Che vengano a dirmelo. Un orco preferisce le lamentele consegnate di persona.",
		"Se a qualcuno il lavoro sembra storto, trovarmi è facile. Gli orchi non si nascondono dalle lamentele.",
	},
	["cls.warrior.quest_complete.w31.orc.007"] = {
		"Gli sciamani dicono che gli antenati guardano ogni orco al lavoro. Spero siano rimasti anche per le parti noiose: ce ne sono state parecchie.",
		"Se gli antenati osservano, come raccontano gli sciamani, mi hanno visto sudare su una cosa piccola. Bene. Devono sapere che io non scelgo.",
		"Un lavoro onesto è un'offerta agli spiriti, dicono gli sciamani. La mia è una schiena indolenzita e un compito finito: dovranno prenderla così com'è.",
	},
	["cls.warrior.quest_complete.w31.orc.008"] = {
		"pianta a terra il calcio dell'arma e ci si appoggia, il mento alto, come un grunt che aspetta il congedo.",
		"aspetta, il peso ben piantato sui due piedi, finché è chiaro che non c'è altro da fare, e solo allora si volta, come un grunt che ha sentito il rompete le righe.",
		"sputa di lato, si pulisce la bocca col dorso del guanto e annuisce una volta: è fatta.",
	},
	["cls.warrior.quest_complete.w31.orc.009"] = {
		"L'Orda può depennarla dalla sua lista.",
		"Segnalo pure a favore dell'Orda. Anche i segni piccoli, sommati, contano.",
	},
	["cls.warrior.quest_complete.w31.orc.010"] = {
		"Gli anziani dicono che un orco senza un compito inacidisce, come latte lasciato fuori. Prenderò il prossimo prima di cagliare.",
		"Gli orchi oziosi attaccano briga, dicono gli anziani. Meglio avere del lavoro tra le mani. Questo è finito: presto ne vorrò dell'altro.",
	},
	["cls.warrior.quest_complete.w31.purse.001"] = {
		"Ogni ammaccatura presa per questo lavoro ha un prezzo, e il fabbro lo conosce fino all'ultimo spicciolo. Meglio di me.",
		"Il fabbro leggerà questo lavoro sulla mia armatura come un conto: ogni graffio una voce, ogni ammaccatura un totale.",
		"Ogni graffio su quest'armatura è una moneta già spesa. La ricompensa lo rende solo ufficiale.",
	},
	["cls.warrior.quest_complete.w31.purse.002"] = {
		"Se fossi {g:caduto|caduta} là fuori, l'armatura sarebbe tornata peggio e il fabbro mi avrebbe fatto pagare anche quello.",
		"Cadere costa più all'incudine che sul campo. Meglio aver chiuso questo lavoro in piedi, se non altro per la borsa.",
	},
	["cls.warrior.quest_complete.w31.purse.003"] = {
		"Gentile da parte tua. Ti ringrazia anche il mio armaiolo, anche se non vi conoscerete mai.",
		"Grazie davvero. Un'incudine, chissà dove, ha appena sentito il suo nome.",
		"Lo apprezzo. Metà è già promessa a un martello.",
	},
	["cls.warrior.quest_complete.w31.purse.004"] = {
		"soppesa la borsa in una mano e lancia un'occhiata agli schinieri graffiati: è chiaro che sta facendo un conto che non torna.",
		"guarda la ricompensa, poi il cuoio spaccato al gomito, poi di nuovo la ricompensa, e il calcolo si legge tutto sul viso.",
		"mette via la paga, poi passa il pollice su un bracciale ammaccato, come per stimarne il prezzo.",
	},
	["cls.warrior.quest_complete.w31.purse.005"] = {
		"Un'armatura consumata fino in fondo non ferma più niente. Quindi prima tappa l'incudine, e la ricompensa va dove stanno le ammaccature.",
		"C'è un punto in cui una corazza è solo un peso con le cinghie. La mia ci è vicina. Questa paga serve a tirarla indietro.",
		"Un'armatura consumata è una bugia raccontata al prossimo nemico. Con soldi come questi smetto di mentire.",
	},
	["cls.warrior.quest_complete.w31.purse.006"] = {
		"Grazie. E adesso, dov'è l'incudine più vicina con qualcuno dietro?",
		"Lo apprezzo. Indicami chi ripara armature da queste parti, e gliene giro quasi tutta.",
		"Benissimo. Chi è la persona più vicina con un martello e un prezzo onesto?",
	},
	["cls.warrior.quest_complete.w31.purse.007"] = {
		"Una veste di stoffa si ripara con due soldi. La maglia di ferro costa parecchio. Nessuno mi aveva detto che il mestiere ha una tassa sulle botte prese.",
		"I maghi che ho conosciuto all'incudine spendono spiccioli. Certo, pagano in altro modo quando qualcosa li raggiunge.",
	},
	["cls.warrior.quest_complete.w31.purse.008"] = {
		"Il maestro non insegna per un grazie. Qualunque cosa valga questa paga, una parte è già una lezione che non ho ancora imparato.",
		"Monete dentro, una mossa nuova fuori. Dal maestro d'armi è l'unico banco dove non tratto mai sul prezzo.",
		"Una parte di questo è già del maestro. Pagare per farsi sgridare da un esperto resta l'affare migliore che ci sia.",
	},
	["cls.warrior.quest_complete.w31.purse.009"] = {
		"Arrivi giusto. C'è un maestro d'armi che ne vorrà quasi tutta, e una lezione per cui sono in ritardo.",
		"Giusto in tempo. Le lezioni si pagano, e ne ho una che mi aspetta.",
		"Perfetto. Un maestro d'armi, chissà dove, è appena diventato un po' più ricco e non lo sa.",
	},
	["cls.warrior.quest_complete.w31.purse.010"] = {
		"divide la ricompensa fra due borsellini senza esitare, uno chiaramente messo da parte per la tariffa di un maestro d'armi.",
		"fa scivolare una parte della paga in una tasca interna prima che il resto venga tentato: la quota del maestro.",
		"tiene una moneta stretta nel pugno un attimo più delle altre: la prima del prezzo di una lezione.",
	},
	["cls.warrior.quest_complete.w31.purse.011"] = {
		"Più alta la lezione, più alta la tariffa. I maestri stimano un guerriero come i fabbri l'acciaio: da quanto ha retto.",
		"Ogni volta che torno, le lezioni costano di più. Immagino sia il modo dei maestri per dire che valgo ancora la fatica.",
	},
	["cls.warrior.quest_complete.w31.purse.012"] = {
		"I maghi spendono metà della paga in acqua. Io? Pane. La furia è gratis.",
		"Fra uno scontro e l'altro devo ricomprare solo una pagnotta e un po' di formaggio. Mestiere economico, il mio.",
		"Una grazia dell'essere guerriero: niente conto per l'acqua. Un po' di cibo e sono {g:pronto|pronta}.",
	},
	["cls.warrior.quest_complete.w31.purse.013"] = {
		"Splendido. Questo è un pasto caldo con un boccale, e forse la panca più vicina al fuoco.",
		"Grazie. Questa diventa un pasto caldo appena trovo chi cucina.",
		"Meraviglioso. So già che odore ha: stufato.",
	},
	["cls.warrior.quest_complete.w31.purse.014"] = {
		"mette via la ricompensa e alza un poco la testa, come se cercasse già nell'aria l'odore di un fuoco da cucina.",
		"intasca la paga e si dà una pacca sullo stomaco: una dichiarazione chiara di dove andrà la prima parte.",
	},
	["cls.warrior.quest_complete.w31.purse.015"] = {
		"Un boccale solo, pagato con un lavoro che sento ancora nelle spalle. Sarà più buono di quelli offerti.",
		"La birra comprata con una ricompensa ha un sapore tutto suo. Più che altro sa di birra, ma mi piace raccontarmi il contrario.",
	},
	["cls.warrior.quest_complete.w31.purse.016"] = {
		"Cibo, riparazioni, lezioni, in quest'ordine. Quello che avanza può andare in vanità.",
		"Prima lo stomaco, poi l'armatura, poi il maestro. Quello che sopravvive a tutti e tre può comprare qualche sciocchezza.",
		"La mia lista di cose per cui servono i soldi va dalla pancia all'incudine. Lista corta.",
	},
	["cls.warrior.quest_complete.w31.purse.017"] = {
		"Ho imparato a dare un prezzo alle cose in base a cosa fanno quando arriva un colpo. Con questo metro, quasi tutto ciò che vendono i mercanti non pesa niente.",
		"Un buon paio di stivali vale tre anelli con le pietre. Gli anelli non marciano.",
		"Una cosa vale quel che ferma. Ai mercanti non piace mai sentirselo dire.",
	},
	["cls.warrior.quest_complete.w31.purse.018"] = {
		"La paga è paga. Io non fingo di averlo fatto per niente, e tu non fingere che sia più di quel che è.",
		"Paga onesta per un lavoro onesto. Nessuno dei due ha bisogno di farci sopra un discorso.",
		"Pari, allora. Soldi in cambio di lavoro, e nessuno deve un discorso.",
	},
	["cls.warrior.quest_complete.w31.purse.019"] = {
		"Non tratto sul prezzo con chi mi ha appena {g:pagato|pagata}. Cattiva educazione, e porta pure male.",
		"Quello che pensi che valga. Su un lavoro già fatto non mercanteggio.",
		"Niente trattative su un lavoro finito. È così che il mestiere si tiene il buon nome.",
	},
	["cls.warrior.quest_complete.w31.purse.020"] = {
		"appende la borsa dal lato opposto alla mano dell'arma, dove un'estrazione rapida non la prenderà mai.",
		"sposta il borsellino sul fianco libero della cintura, lontano dall'arma, come insegna il mestiere.",
		"infila la borsa dietro il fianco, l'unico punto che un colpo pieno non raggiunge mai.",
	},
	["cls.warrior.quest_complete.w31.purse.021"] = {
		"Una parte va in munizioni, per attirare i nemici. Un sasso lanciato sembra coraggioso per circa un secondo.",
		"Prima tappa, le munizioni. Cominciare uno scontro senza niente da tirare è una storia che non voglio sentir raccontare.",
	},
	["cls.warrior.quest_complete.w31.purse.022"] = {
		"mette da parte con una certa cura una quota della paga: quella che diventerà una pozione curativa o due.",
		"guarda il passante vuoto della cintura dove di solito pende una pozione, e sembra misurare la ricompensa su quel vuoto.",
	},
	["cls.warrior.quest_complete.w31.purse.023"] = {
		"Grazie mille. Io e la mia borsa eravamo in rapporti tesi, ultimamente. Questo aiuterà.",
		"La mia borsa teneva il broncio da un pezzo. L'hai appena rallegrata.",
	},
	["cls.warrior.quest_complete.w31.purse.024"] = {
		"Fra questo e la cianfrusaglia che mi sbatacchia nello zaino, col mercante faremo una chiacchierata molto calorosa.",
		"Oltre alla ricompensa, uno zaino di avanzi che solo un mercante potrebbe amare. Certe volte sono più ambulante che guerriero.",
		"Metà di quello che riporto vale una moneta o due per chi ha un bancone. Il mestiere si mantiene da solo, un poco.",
	},
	["cls.warrior.quest_complete.w31.purse.025"] = {
		"accetta la paga e controlla subito le cuciture del borsellino, che hanno già ceduto in momenti peggiori.",
		"saggia con due dita la cucitura della borsa prima di affidarle il nuovo peso.",
	},
	["cls.warrior.quest_complete.w31.purse.026"] = {
		"guarda lo zaino gonfio, poi la ricompensa, e sembra decidere che prima di tutto serve una sacca più grande.",
		"cerca di far entrare la ricompensa in uno zaino già pieno fino alle fibbie, e rinuncia con un grugnito che suona come una lista della spesa.",
	},
	["cls.warrior.quest_complete.w31.purse.027"] = {
		"Soldi e ringraziamenti insieme? Così mi vizi.",
		"{g:Pagato|Pagata} e {g:ringraziato|ringraziata} in un colpo solo. Meglio che me ne vada prima di abituarmici.",
		"Pagamento e complimenti? Attenzione, o mi vedrai tornare presto.",
	},
	["cls.warrior.quest_complete.w31.purse.028"] = {
		"esita davanti alla paga, vedendo chiaramente quanto poco avesse da dare chi la offre, poi la prende con tutte e due le mani.",
		"prende con cura la modesta ricompensa, come si prende qualcosa che a chi la dà è costato più di quanto costerebbe a un mercante.",
	},
	["cls.warrior.quest_complete.w31.purse.029"] = {
		"L'armatura a piastre è splendida da indossare e rovinosa da riparare. Ogni ricompensa, d'ora in poi, è mezza riparazione.",
		"Dal giorno in cui ho indossato le piastre, la mia borsa perde tutte le discussioni con l'incudine.",
	},
	["cls.warrior.quest_complete.w31.purse.030"] = {
		"Finisce nei risparmi. Una cavalcatura mia è ancora lontana, e si avvicina a forza di ricompense come questa.",
		"Questo va per le lezioni di equitazione. I miei piedi la pensione se la sono guadagnata più di me.",
	},
	["cls.warrior.quest_complete.w31.purse.031"] = {
		"fa cadere la paga nel borsellino e tende l'orecchio al tintinnio, come se bastasse il suono a dire la somma.",
		"lascia cadere la ricompensa nella borsa e la giudica dal rumore che fa atterrando.",
	},
	["cls.warrior.quest_complete.w31.purse.032"] = {
		"Parole gentili. Anche le monete lo sono, e sono le uniche che i miei guanti capiscono.",
		"Grazie per tutte e due le cose. Le parole me le ricordo; la paga va al fabbro.",
	},
	["cls.warrior.quest_complete.w31.purse.033"] = {
		"Il conto lo faccio sempre al ritorno: quanto ha reso, meno quanto è costato all'armatura. Questo chiude in attivo. Di poco.",
		"La paga meno le ammaccature. Secondo i miei calcoli questo lavoro mi lascia un po' più {g:ricco|ricca}, cosa che gli ultimi non hanno fatto.",
		"Ogni lavoro ha due prezzi: quanto paga e quanto rovina l'equipaggiamento. Festeggio solo quando vince il primo.",
	},
	["cls.warrior.quest_complete.w31.purse.034"] = {
		"Una moneta per usare la mola di una forgia. La cura più economica che il filo riceverà mai, e la migliore.",
		"Una parte compra un giro alla ruota di un fabbro. Il filo si merita un'affilatura vera, non un ritocco a bordo strada.",
	},
	["cls.warrior.quest_complete.w31.purse.035"] = {
		"prende la paga con una piccola smorfia, non scontenta: lo sguardo di chi la sta già dividendo in porzioni.",
		"accetta la ricompensa e resta in silenzio un momento, a spartirla chiaramente fra fabbro, cuoco e maestro.",
	},
	["cls.warrior.quest_complete.w31.purse.036"] = {
		"Avrei potuto chiedere di più. Certi lavori si prendono a qualunque prezzo, perché lasciarli lì costerebbe a qualcun altro.",
		"Non molto, per quel che è stato. Certi lavori hanno il prezzo di quel che ha chi chiede, non di quel che valgono.",
	},
	["cls.warrior.quest_complete.w31.purse.037"] = {
		"È maleducato chiedere dov'è il fabbro più economico? Lo chiedo lo stesso.",
		"Un'ultima cosa: chi ripara le armature al prezzo più basso, da queste parti? Lo chiedo per la mia borsa.",
	},
	["cls.warrior.quest_complete.w31.purse.038"] = {
		"{g:Ricco|Ricca} per il tempo esatto che serve ad arrivare a un'incudine. Non mi è mai durata di più.",
		"Per una breve passeggiata sono una persona benestante. Poi incontro il fabbro.",
	},
	["cls.warrior.quest_complete.w31.purse.039"] = {
		"tocca una cinghia sfilacciata sulla spalla, poi il nuovo peso nella borsa, e annuisce come se i due si fossero messi d'accordo.",
		"guarda un ribattino saltato sullo spallaccio e dà un colpetto alla borsa: il problema è già pagato.",
	},
	["cls.warrior.quest_complete.w31.purse.040"] = {
		"C'è un maestro d'armi che per una tariffa insegna a usare un'arma nuova. Questa forse copre la lezione, se mangio poco.",
		"Metto da parte per imparare un'arma nuova. I maestri si fanno pagare, e fanno bene: mezza lezione è una cosa pericolosa.",
	},
	["cls.warrior.quest_complete.w31.purse.041"] = {
		"Prima di qualunque equipaggiamento, qualcosa di caldo nello stomaco. Combattere a pancia vuota è un errore che faccio solo una volta alla settimana.",
		"La ricompensa può aspettare. Ho una fame tale che me la mangerei.",
	},
	["cls.warrior.quest_complete.w31.purse.042"] = {
		"I mercanti comprano a poco e vendono a caro prezzo, e ho smesso di farci caso. Un commercio onesto me lo aspetto solo dall'acciaio.",
		"Qualunque prezzo mi diano per questo sarà un insulto. Mi prendo l'insulto: il pane lo compra lo stesso.",
	},
	["cls.warrior.quest_complete.w31.purse.043"] = {
		"Pago il fabbro prima del locandiere. Un letto morbido non serve a niente se l'armatura cede al prossimo scontro.",
		"Prima il fabbro, poi il letto. Dormire in un fosso si può; combattere con la corazza rotta no.",
	},
	["cls.warrior.quest_complete.w31.purse.044"] = {
		"Le monete sono benvenute. Ma se avanza una scodella calda, non direi di no nemmeno a quella.",
		"Ti ringrazio. Non avresti anche un pezzo di qualcosa da mangiare? Combattere mette appetito.",
	},
	["cls.warrior.quest_complete.w31.purse.045"] = {
		"mormora fra sé una breve lista mentre la paga passa di mano: una cinghia, un ribattino, una pagnotta, una lezione.",
		"conta sulle dita guantate non le monete ma i bisogni: gli stivali, la cintura, il maestro, un pasto.",
	},
	["cls.warrior.quest_complete.w31.purse.046"] = {
		"Certe paghe le restituirei, se potessi far andare diversamente lo scontro. Questa no. Bene.",
		"Ci sono soldi che pesano e soldi leggeri. Questi sono leggeri, e ne sono {g:contento|contenta}.",
	},
	["cls.warrior.quest_complete.w31.tauren.001"] = {
		"Gli anziani dicono che un'impresa resta della tribù finché non la si racconta ad alta voce al fuoco. Questa la lascio alla tribù: non vale un racconto.",
		"I tauren narrano le proprie gesta al fuoco, dicono gli anziani, perché la tribù le pesi. Questa farebbe appena muovere la bilancia. La lascerò non detta.",
	},
	["cls.warrior.quest_complete.w31.tauren.002"] = {
		"Che la Madre Terra ti renda liscio il cammino. Il mio era accidentato, ma mi ha portato fin qui.",
		"Cammina con leggerezza. La Madre Terra bada a come posiamo i piedi, dicono nelle pianure.",
		"Che la Madre Terra veda andar bene il tuo lavoro, come ha visto il mio.",
	},
	["cls.warrior.quest_complete.w31.tauren.003"] = {
		"china la grande testa finché le corna si abbassano, una cortesia lenta che richiede un momento per compiersi.",
		"sistema una treccia della criniera con due dita grosse, come chi rimette in ordine dopo il lavoro.",
		"butta fuori un lungo soffio dalle narici larghe, un suono a metà tra un sospiro e una risata.",
	},
	["cls.warrior.quest_complete.w31.tauren.004"] = {
		"Un cacciatore tauren non lascia marcire niente della preda: pelle, ossa e carne finiscono tutte da qualche parte. Cerco di chiudere un compito allo stesso modo, senza lasciare niente in giro.",
		"Usa la preda intera, insegnano i cacciatori di Mulgore. Allora usa il lavoro intero: finito fino all'ultimo pezzo, niente sprecato per terra.",
	},
	["cls.warrior.quest_complete.w31.tauren.005"] = {
		"Thunder Bluff insegna che la forza è fatta per essere prestata. Considera la mia prestata.",
		"Sulle alture dicono che una schiena forte appartiene un po' a chi ne ha bisogno. A te serviva.",
	},
	["cls.warrior.quest_complete.w31.tauren.006"] = {
		"I guerrieri di Hunter Rise dicono che un lavoro finisce quando gli attrezzi sono tornati al loro posto, non prima. Prima sistemo i miei, poi sarà finito.",
		"Non è finito finché l'arma non è riposta, dicono i guerrieri di Hunter Rise. Ecco. Adesso sì.",
	},
	["cls.warrior.quest_complete.w31.tauren.007"] = {
		"Tu hai tenuto la tua parte e io la mia. Gli anziani di Mulgore lo chiamerebbero uno scambio pulito.",
		"Entrambe le parti mantenute. Nelle pianure è così che un patto si guadagna il nome.",
		"Giusto da entrambi i lati. Un tauren non chiede di più a nessun accordo.",
	},
	["cls.warrior.quest_complete.w31.tauren.008"] = {
		"appoggia l'arma di traverso sulle spalle larghe, i polsi agganciati sopra, e resta così per un po', senza fretta.",
		"appoggia l'arma contro la gamba e batte una volta le grandi mani, con un rumore di ceppo che si spacca.",
		"fa girare piano una spalla rigida, e la grossa articolazione macina appena come una mola.",
	},
	["cls.warrior.quest_complete.w31.tauren.009"] = {
		"Madre Terra, era una cosa piccola, ma fatta sotto i tuoi occhi. Spero che sia questa la parte che conti.",
		"La Madre Terra vede il lavoro piccolo chiaro quanto quello grande, insegnano gli anziani. Vorrei fosse vero: quasi tutto il mio è piccolo.",
		"Se la Madre Terra pesa le azioni, questa è un sassolino. Però una pianura è fatta di sassolini, dicono gli anziani.",
	},
	["cls.warrior.quest_complete.w31.tauren.010"] = {
		"Se qualcuno chiede chi è stato, di' un tauren. Al mio popolo basta così.",
		"Non serve ricordare il mio nome. Ricorda le tribù: sono loro che mi hanno insegnato a finire le cose.",
	},
	["cls.warrior.quest_complete.w31.troll.001"] = {
		"Buon mojo su questo lavoro. Chiedi ai loa, se non mi credi.",
		"I loa guardavano, credo. A loro piacciono i lavori fatti senza scorciatoie.",
		"Lavoro pulito. Gli spiriti non avranno niente di cui ridere.",
	},
	["cls.warrior.quest_complete.w31.troll.002"] = {
		"Gli stregoni dicono che quando un lavoro va bene un troll deve qualcosa ai loa. Ho mezza crosta di pane e un bel ghigno. Avranno il ghigno.",
		"Qualcosa per i loa, allora, come raccontano gli stregoni. Gli concedo un momento di silenzio. Mi costa più di una moneta.",
	},
	["cls.warrior.quest_complete.w31.troll.003"] = {
		"sorride tanto largo da scoprire entrambe le zanne, e lascia che sia il sorriso a ringraziare.",
		"ride una volta, basso e compiaciuto, un suono che parte dal fondo del lungo corpo.",
		"tamburella due dita contro una zanna, un picchiettio secco, e sembra apprezzare il motivo.",
	},
	["cls.warrior.quest_complete.w31.troll.004"] = {
		"Sen'jin vide in sogno uno straniero dalla pelle verde, dicono gli anziani, e la tribù seguì quel sogno fin dentro l'Orda. Ogni commissione che chiudo è una piccola prova che aveva visto giusto.",
		"La tribù è arrivata fin qui sulla visione di un vecchio stregone. Lavori come questo servono a noi altri per fare la nostra parte.",
	},
	["cls.warrior.quest_complete.w31.troll.005"] = {
		"Fatto alla maniera dei Darkspear: niente storie, niente trucchi, e un sorriso alla fine.",
		"Questo è un lavoro da Darkspear. Rapido, silenzioso, e nessuno ha dovuto chiederlo due volte.",
	},
	["cls.warrior.quest_complete.w31.troll.006"] = {
		"Zalazane siede sulle Echo Isles con la sua stregoneria e i suoi burattini. Un compito portato a termine qui fuori è una cosa in più su cui non metterà mai le mani.",
		"Sulle Echo Isles lo stregone pazzo conta i suoi schiavi. Io conto i lavori finiti. Il mio conto mi piace di più.",
		"I burattini di Zalazane non finiscono niente: si trascinano e basta. Un troll libero porta a termine il lavoro e se ne va ridendo. È questa la differenza che mi tengo.",
	},
	["cls.warrior.quest_complete.w31.troll.007"] = {
		"Tieniti i ringraziamenti. Un troll si ricorda chi ha trattato onestamente, e tu l'hai fatto. Vale di più.",
		"Niente grazie. Mi ricorderò che con me hai giocato pulito. I troll tengono quel genere di elenco.",
	},
	["cls.warrior.quest_complete.w31.troll.008"] = {
		"fa fare all'arma mezzo giro in una mano lunga, la riprende senza guardare e la rimette al suo posto.",
		"si gratta dietro un lungo orecchio con l'asta dell'arma, gli occhi socchiusi, con un'aria di pura contentezza.",
		"lascia penzolare l'arma da un braccio lungo, quasi fino a terra, e la dondola piano come una lenza.",
	},
	["cls.warrior.quest_complete.w31.troll.009"] = {
		"Un troll che non sa ridere a lavoro finito, dicono gli anziani, lo sta ancora facendo nella testa. Allora rido un po', e lo metto via.",
		"Ridi quando hai finito, dicono gli anziani, o il lavoro ti segue fino a casa. Gli concedo una risata breve, quanto basta.",
		"I troll ridono a fine lavoro, dicono i vecchi di Sen'jin, così il lavoro capisce che è finito. La mia è stata una risata sommessa. Basterà.",
	},
	["cls.warrior.quest_complete.w31.troll.010"] = {
		"I Darkspear si pagano il posto nell'Orda. Ecco un po' della mia quota.",
		"Il popolo di Vol'jin si guadagna il suo posto. Mettilo nel conto.",
	},
	["cls.warrior.victory.w31.company.001"] = {
		"Chi mi lanciava roba accanto all'orecchio: bella mira. Tienila esattamente così.",
		"Bel lavoro, là dietro. La prossima volta, un palmo più lontano dalla mia testa.",
		"Bella mira, là dietro. Tienila lontana dalle mie orecchie.",
	},
	["cls.warrior.victory.w31.company.002"] = {
		"Chi ci curava non ha detto una parola da quando è finita. Così capisco che era dura.",
		"Guarda chi ci teneva in piedi, non il nemico. La verità di uno scontro sta sulla sua faccia.",
		"Chi cura tace. Mi dice più di qualunque ferita.",
	},
	["cls.warrior.victory.w31.company.003"] = {
		"Oh, rieccoti. Gentile da parte tua presentarti per l'ultimo pezzo.",
		"E dal nulla, chi stava nell'ombra. Si vedeva bene, da lì?",
		"In ritardo, ma presente. Lo conto.",
	},
	["cls.warrior.victory.w31.company.004"] = {
		"Eravamo un muro pieno di buchi, e nessuno li ha lasciati vedere. Una linea non è altro.",
		"Nessuno sicuro di nessuno, eppure ha tenuto. Le linee sono strane, così.",
		"Una linea è solo gente che decide di non arretrare.",
	},
	["cls.warrior.victory.w31.company.005"] = {
		"resta in piedi mentre gli altri si siedono a bere, la faccia verso il punto da cui verrebbero i guai.",
		"si mette tra chi riposa e il terreno aperto, l'arma bassa.",
	},
	["cls.warrior.victory.w31.company.006"] = {
		"La mia furia si svuota in un attimo e torna alla prossima lotta. Chi sta dietro deve sedersi per la sua. Strano mestiere, il mio.",
		"Io ho già finito. Chi sta dietro deve prima sedersi a lungo.",
	},
	["cls.warrior.victory.w31.company.007"] = {
		"Bene. Tutti voi. Lo penso davvero, e non lo ripeterò.",
		"Fatto bene, ciascuno di voi. Ricordatevi che l'ho detto: capita di rado.",
		"Buon lavoro, tutta la compagnia. Davvero.",
	},
	["cls.warrior.victory.w31.company.008"] = {
		"La prossima volta che qualcuno attacca prima del mio segnale, se lo regge da sé.",
		"Chi è partito in anticipo: entusiasmo encomiabile. Aspettami lo stesso.",
	},
	["cls.warrior.victory.w31.company.009"] = {
		"tende la mano a chi è finito a terra, e tira forte.",
		"aiuta a rialzarsi chi era caduto, poi fa finta di niente.",
		"tira su un compagno per il polso e lo tiene fermo un attimo.",
	},
	["cls.warrior.victory.w31.company.010"] = {
		"Qualunque cosa sia arrivata alle retrovie, è passata attraverso di me. Non so leggere altrimenti uno scontro in gruppo.",
		"Se qualcosa ha toccato chi cura, è passata prima da me. Il mio conto è quello.",
	},
	["cls.warrior.victory.w31.company.011"] = {
		"Se quella bestia è di uno di voi, ditele da parte mia: ha combattuto bene.",
		"Se qualcuno si è portato dietro un animale, ha tenuto meglio di certa gente con cui ho fatto gruppo.",
	},
	["cls.warrior.victory.w31.company.012"] = {
		"alza il pugno verso il fondo del gruppo: un grazie muto e semplice.",
		"rivolge alle retrovie un cenno lento, quello che la prima fila riserva a chi lavora senza farsi vedere.",
		"solleva l'arma verso le retrovie, un grazie breve.",
	},
	["cls.warrior.victory.w31.company.013"] = {
		"Combatti bene. Non montarti la testa: io combatto meglio.",
		"Niente male, per chi mi stava accanto. Al prossimo, cerca di starmi dietro.",
		"Bel combattere. Il mio era meglio, ma bello.",
	},
	["cls.warrior.victory.w31.company.014"] = {
		"Il fianco è rimasto libero e non ho guardato chi lo teneva. Lo chiederò.",
		"C'era un'arma che lavorava accanto alla mia spalla, e me ne sono {g:fidato|fidata} senza guardare. Strano regalo.",
	},
	["cls.warrior.victory.w31.company.015"] = {
		"Sedetevi, bevete, fate quel che fate. Io resto qui con l'aria minacciosa.",
		"Su, riposate. Qualcuno deve restare in piedi con l'aria feroce, e io ho la faccia giusta.",
		"Fate con comodo. Qui sono {g:l'unico|l'unica} a non aver bisogno di sedersi.",
	},
	["cls.warrior.victory.w31.company.016"] = {
		"Se tra noi c'è un mago: la prossima volta avvisami della pecora. Stavo per colpirla due volte.",
		"Chi ha trasformato quello in pecora: sembrava così innocuo che quasi gli chiedevo scusa.",
		"Se c'è un mago: occhio alla pecora. Per poco non la colpivo.",
	},
	["cls.warrior.victory.w31.company.017"] = {
		"In gruppo sono la porta, non il chiavistello. A chiudere ci pensa qualcun altro. Mi sta bene.",
		"Il mio lavoro era prendere colpi e restare interessante. Il resto spettava agli altri, ed è giusto così.",
		"Io sono la porta. Il chiavistello lo mette un altro. Giusto così.",
	},
	["cls.warrior.victory.w31.company.018"] = {
		"Voi dietro, siete interi? Parlate. Non limitatevi a fare un cenno.",
		"Voi in fondo: tutto a posto? A parole, per favore, non col pollice.",
		"Retrovie, rapporto. Feriti?",
	},
	["cls.warrior.victory.w31.company.019"] = {
		"torna in coda al gruppo, e solo lì lascia ciondolare l'arma.",
		"va a mettersi tra quelli che stavano dietro, come se la prima fila fosse un posto da lasciare apposta.",
	},
	["cls.warrior.victory.w31.company.020"] = {
		"La prima fila è un lavoro solitario in mezzo alla folla. Chi ti salva non lo vedi mai.",
		"Là davanti non ne vedo nessuno. Solo dopo posso guardare con chi ho combattuto.",
		"Davanti non vedo mai chi mi salva. Adesso guardo.",
	},
	["cls.warrior.victory.w31.company.021"] = {
		"La prossima volta che qualcosa prende fuoco per terra, spostatevi. Tutti, nessuno escluso, nemmeno io.",
		"Una regola per la prossima: se il pavimento si illumina, levatevi.",
	},
	["cls.warrior.victory.w31.company.022"] = {
		"Se c'è un altro guerriero nel gruppo, contavo anche i suoi colpi. Non ne vado {g:fiero|fiera}.",
		"Due a combattere davanti, e una piccola parte di me ha tenuto il conto fino alla fine.",
		"Se c'era un altro combattente, una parte meschina di me contava.",
	},
	["cls.warrior.victory.w31.company.023"] = {
		"Il ringraziamento di un guerriero, per tutti voi: anche la prossima volta entro {g:primo|prima} io.",
		"Il mio grazie, per quel che vale: il prossimo colpisce me prima di voi.",
	},
	["cls.warrior.victory.w31.company.024"] = {
		"batte il piatto dell'arma contro quella di un compagno: un breve tintinnio di grazie tra combattenti.",
		"accosta l'acciaio a quello di un compagno e passa oltre senza dire nulla.",
	},
	["cls.warrior.victory.w31.company.025"] = {
		"Che parlino di chi curava, di chi bruciava e di chi ha colpito per ultimo. Il lavoro davanti non è fatto per i racconti.",
		"Nessuno racconta di chi è rimasto fermo a prendersi i colpi. Bene. Meno da dimostrare.",
		"I racconti vanno alle retrovie. Alla prima fila, i lividi.",
	},
	["cls.warrior.victory.w31.company.026"] = {
		"Chi è messo peggio? Non io. L'ho chiesto per {g:primo|prima}.",
		"Allora, le ferite. Mostratemi le vostre e io farò finta di non averne.",
		"Ferite, tutti. Le mie non contano.",
	},
	["cls.warrior.victory.w31.company.027"] = {
		"indica con l'arma la manica strappata di un compagno finché non abbassa lo sguardo e trova il taglio.",
		"dà un colpetto al gomito di un compagno e accenna al sangue che non aveva ancora visto.",
		"tocca il braccio di un compagno e gli indica il taglio che non ha visto.",
	},
	["cls.warrior.victory.w31.company.028"] = {
		"tiene l'arma alzata finché ogni compagno non si è mosso, almeno un poco.",
		"non abbassa la guardia finché ognuno degli altri non ha dato un segno: una spalla, una mano, qualcosa.",
	},
	["cls.warrior.victory.w31.company.029"] = {
		"Nella maggior parte dei gruppi l'ultimo colpo va a qualcun altro e le ammaccature a me. Ho fatto pace con la spartizione.",
		"L'ultima parola in uno scontro la dice sempre qualcun altro. A me i lividi che l'hanno pagata.",
		"L'ultimo colpo è loro, le ammaccature mie. L'ho scelto io.",
	},
	["cls.warrior.victory.w31.company.030"] = {
		"A chi ci teneva in piedi: scusa se sono {g:partito|partita} in avanti. Prometterei di non farlo più, ma rideresti.",
		"Scusa per la corsa, a chi cura. Giurerei che non ricapiterà, ma mi conosci.",
		"Scusate la corsa in avanti. Prometterei di non rifarla, ma ridereste.",
	},
	["cls.warrior.victory.w31.company.031"] = {
		"Ogni pezzo ha tenuto. È tutto quello che un piano chiede.",
		"Ognuno di voi era dove serviva. Il segreto è tutto lì, e nessuno ci crede.",
		"Ogni parte ha fatto il suo. Il trucco è questo.",
	},
	["cls.warrior.victory.w31.company.032"] = {
		"finge di non vedere le mani tremanti di un compagno, e si piazza in modo da coprirle alla vista.",
		"si mette davanti a un compagno che ha bisogno di un attimo, abbastanza largo da nasconderlo.",
		"si piazza in modo da nascondere le mani tremanti di un compagno.",
	},
	["cls.warrior.victory.w31.company.033"] = {
		"Ben combattuto. Ecco, l'ho detto. Non facciamone un'abitudine.",
		"E va bene, buon lavoro. Non guardatemi così: mi è scappato.",
	},
	["cls.warrior.victory.w31.company.034"] = {
		"Qualcuno mi ha detto «ben tenuto» e non sapevo che faccia fare.",
		"Una lode dal gruppo. Ho annuito come un palo. A quanto pare devo esercitarmi anche in questo.",
	},
	["cls.warrior.victory.w31.company.035"] = {
		"La prossima volta non svegliate quelli che dormono di lato. Di braccia ne ho due sole.",
		"Il prossimo, un invito alla volta per favore. Non posso ospitare tutta la folla.",
	},
	["cls.warrior.victory.w31.company.036"] = {
		"Alcuni sono quasi sconosciuti, eppure mi sarei {g:messo|messa} davanti a qualunque colpo diretto a loro. Strani, i gruppi.",
		"Metà di voi la conosco appena. Mi metterei davanti a tutti lo stesso.",
	},
	["cls.warrior.victory.w31.company.037"] = {
		"scambia un'occhiata stanca con un altro combattente del gruppo, quella di due che hanno fatto lo stesso brutto lavoro.",
		"scambia un cenno con chi altro combatteva da vicino, breve come una ricevuta.",
	},
	["cls.warrior.victory.w31.company.038"] = {
		"Se qualcuno dava ordini, non ho sentito una parola. Sembra che abbia funzionato lo stesso.",
		"A chi gridava le indicazioni: non ne ho capita una e me la sono cavata. Continua comunque.",
		"Ordini? Non ne ho sentito uno. Eppure ha funzionato.",
	},
	["cls.warrior.victory.w31.company.039"] = {
		"Quando quelli dietro si siedono, io mi raddrizzo un poco. È l'accordo. Mi piace.",
		"Loro si siedono, io resto in piedi. Nessuno l'ha mai deciso ad alta voce.",
	},
	["cls.warrior.victory.w31.company.040"] = {
		"Bene davanti. Bene dietro. Bene tutto quello che c'era in mezzo.",
		"Davanti, dietro e in mezzo, tutto solido. Ben fatto.",
		"Nessun punto debole. Bellissimo.",
	},
	["cls.warrior.victory.w31.company.041"] = {
		"fa rotolare le spalle e torna in testa al gruppo, come se l'ordine di marcia non si fosse mai rotto.",
		"riprende il suo posto davanti senza che nessuno lo chieda.",
	},
	["cls.warrior.victory.w31.company.042"] = {
		"In quello scontro erano tutti più svegli di me. Io ero solo più difficile da spostare. A volte è quella la parte furba.",
		"Il lavoro di testa è successo alle mie spalle. Il mio era fare il mobile che nessuno riesce a spostare.",
		"Gli svegli erano loro. Io ero solo chi non si spostava.",
	},
	["cls.warrior.victory.w31.company.043"] = {
		"Tu conta i tuoi, io conto i miei. Chi perde porta l'attrezzatura di scorta.",
		"I conti, prego. Chi resta indietro offre il primo giro.",
	},
	["cls.warrior.victory.w31.company.044"] = {
		"Ogni occhiata verso chi sta dietro mi costa qualcosa davanti. La pagherei di nuovo.",
		"Continuavo a guardarmi alle spalle. Brutto vizio, in uno scontro. Il migliore che ho, in gruppo.",
		"Guardare indietro mi costa qualcosa davanti. Ne vale la pena.",
	},
	["cls.warrior.victory.w31.company.045"] = {
		"posa a terra la punta dell'arma e aspetta lì finché tutto il gruppo non si è raccolto vicino.",
		"appoggia l'arma con la punta in giù e aspetta che gli altri si avvicinino.",
	},
	["cls.warrior.victory.w31.company.046"] = {
		"Restate dietro di me. In generale, intendo, non solo negli scontri.",
		"Stesso accordo la prossima volta: io davanti, voi vivi.",
	},
	["cls.warrior.victory.w31.company.047"] = {
		"La furia se n'è già andata e gli altri parlano ancora di corsa. Sono sempre {g:il primo|la prima} a tacere.",
		"Loro ronzano. Io sono {g:vuoto|vuota}. La furia se ne va prima di ciò che tiene su loro.",
		"Sono ancora tutti su di giri. La mia furia se n'è andata per prima.",
	},
	["cls.warrior.victory.w31.company.048"] = {
		"A chi ci rattoppava: bevi, siediti, lamentati di me. Te le sei guadagnate tutte e tre.",
		"Tu che curi, siediti. Io faccio la guardia alle tue lamentele.",
	},
	["cls.warrior.victory.w31.company.049"] = {
		"rimette a posto senza chiedere la cinghia scivolata di un compagno, come si sistema il colletto a un amico.",
		"raddrizza di passaggio la fibbia storta di un compagno, senza dire niente.",
	},
	["cls.warrior.victory.w31.company.050"] = {
		"Se qualcuno di noi è a terra, la vittoria può aspettare. Tutto può aspettare.",
		"Prima di chiamarla vittoria li voglio tutti in piedi. Fino ad allora è solo finita.",
	},
	["cls.warrior.victory.w31.company.051"] = {
		"Mi sono {g:preso|presa} quasi tutti i colpi e nessun merito. Come d'accordo. Splendido accordo.",
		"Non ringraziatemi tutti insieme. Anzi, sì. Un po' di chiasso mi farebbe bene.",
	},
	["cls.warrior.victory.w31.company.052"] = {
		"Con qualcuno alle spalle sono più {g:coraggioso|coraggiosa} di quanto avrei diritto. Da {g:solo|sola} avrei fatto due passi indietro.",
		"Il coraggio viene più facile se c'è gente da difendere. Non mi vergogno di dirlo, nella mia testa.",
		"Con qualcuno alle spalle trovo più coraggio. Non lo dirò mai ad alta voce.",
	},
	["cls.warrior.victory.w31.company.053"] = {
		"sorride al compagno più vicino, il sorriso largo e un po' sciocco di chi l'ha appena fatta franca.",
		"incrocia lo sguardo di un compagno e ride una volta, breve e {g:sorpreso|sorpresa}.",
		"sorride al compagno più vicino come chi l'ha fatta franca.",
	},
	["cls.warrior.victory.w31.company.054"] = {
		"Ecco com'è una linea quando nessuno la spezza. Ricordatevi la sensazione.",
		"Nessuno ha ceduto. Tenetevelo stretto: capita meno di quanto si creda.",
		"Nessuno si è spezzato. Tenetevelo.",
	},
	["cls.warrior.victory.w31.company.055"] = {
		"In gruppo non ho mai paura per me. Solo per quelli dietro che non vedo. E non passa quando è finita.",
		"La paura in uno scontro di gruppo non è mia. È delle retrovie, e la porto io per loro.",
		"In gruppo la mia paura è per chi sta dietro. Mai per me.",
	},
	["cls.warrior.victory.w31.company.056"] = {
		"Prima che qualcuno cominci a frugare: io voglio la roba noiosa. Cinghie, fibbie. Per quelle nessuno litiga con me.",
		"Dividetevelo come volete. A me lasciate tutto quello che si allaccia.",
	},
	["cls.warrior.victory.w31.company.057"] = {
		"volta le spalle al gruppo e guarda verso l'esterno, come se lo scontro si fosse solo spostato altrove.",
		"continua a sorvegliare la direzione da cui sono venuti i nemici, mentre gli altri si ritrovano.",
		"si volta verso l'esterno, le spalle al gruppo, ancora di guardia.",
	},
	["cls.warrior.victory.w31.company.058"] = {
		"Qualcuno mi ha tolto dalla schiena qualcosa che non ho mai visto arrivare. Gli offrirò da bere senza dirgli perché.",
		"Un debito senza nome verso qualcuno che non ho visto. Il migliore. Lo pagherò al prossimo scontro.",
		"Mi ha coperto le spalle qualcuno. Ripagherò senza chiedere chi.",
	},
	["cls.warrior.victory.w31.company.059"] = {
		"Ben piantati, tutti. Con voi combatterei ancora.",
		"Con questa compagnia andrei incontro anche a peggio. Volentieri.",
		"Bella compagnia, questa. Non ditelo in giro.",
	},
	["cls.warrior.victory.w31.company.060"] = {
		"Chi lancia magie vorrà parlarne. Io voglio sedermi su qualcosa che non sia un nemico.",
		"Tutti confrontano le impressioni. Le mie dicono: ahi, e poi ancora ahi.",
	},
	["cls.warrior.victory.w31.company.061"] = {
		"si china verso chi cura e dice qualcosa troppo a bassa voce per sentirlo. Qualunque cosa sia, strappa un sorriso stanco.",
		"si accovaccia accanto a chi ha tenuto in piedi il gruppo e aspetta, in silenzio, che sia pronto.",
		"dice qualcosa a bassa voce a chi cura, e ne ottiene un sorriso stanco.",
	},
	["cls.warrior.victory.w31.company.062"] = {
		"Qualcuno mi spieghi cos'hanno fatto quelli svegli là dietro. Da davanti sembrava una rissa da taverna con le luci.",
		"Da dov'ero io, le retrovie erano lampi e rumore. C'era un piano?",
	},
	["cls.warrior.victory.w31.company.063"] = {
		"Un gruppo lo capisco dal primo scontro. Questo pende a sinistra e si fida troppo in fretta. Ci posso lavorare.",
		"Ora so come si muovono. La prossima volta starò mezzo passo più vicino a chi parla poco.",
		"Basta uno scontro e so da che parte pende questo gruppo. Utile.",
	},
	["cls.warrior.victory.w31.company.064"] = {
		"Ah! L'avete sentito? È un gruppo che sa il fatto suo.",
		"Così, tutti quanti, è come deve suonare.",
		"Sentite questo silenzio? È opera nostra.",
	},
	["cls.warrior.victory.w31.company.065"] = {
		"lancia un'occhiata al compagno che ha cominciato in anticipo, e la tiene un po' troppo a lungo.",
		"fissa a lungo, senza espressione, chi ha attirato il nemico, poi sospira e lascia perdere.",
		"riserva a chi ha cominciato prima un lungo sguardo piatto.",
	},
	["cls.warrior.victory.w31.company.066"] = {
		"Chi è rimasto in silenzio là dietro ha fatto più di tutti. Non lo dirà mai. Lo dirò io al suo posto, più tardi, a qualcuno.",
		"Chi parla meno ha fatto di più. L'ho visto succedere in ogni gruppo davanti al quale mi sono {g:messo|messa}.",
		"Chi tace fa sempre di più. Questo gruppo non fa eccezione.",
	},
	["cls.warrior.victory.w31.company.067"] = {
		"Nessuno si appoggi a me per un attimo. Sto reggendo più di quanto sembri.",
		"Fatemi spazio. Se qualcuno mi dà una pacca sulla spalla mi affloscio come una tenda.",
	},
	["cls.warrior.victory.w31.company.068"] = {
		"dà a un compagno una manata sulla schiena, così forte da far tintinnare l'armatura: tra combattenti vuol dire ben fatto.",
		"batte una volta, forte, sullo spallaccio del combattente più vicino.",
	},
	["cls.warrior.victory.w31.company.069"] = {
		"Nessuno è morto, nessuno mi ha dato la colpa, e qualcuno ha detto il mio nome con un tono gentile. Il gruppo migliore che abbia avuto.",
		"Nessuno che mi urla dietro, a cose fatte. In certi gruppi vale come affetto.",
	},
	["cls.warrior.victory.w31.company.070"] = {
		"Riposatevi. Quando siete pronti, vado avanti io. Io lo sono già.",
		"Ditemi quando. Sarò davanti prima che vi siate alzati.",
		"Sedetevi. Quando vi alzate, apro io la strada.",
	},
	["cls.warrior.victory.w31.fallen.001"] = {
		"posa per un momento la mano sul fianco immobile, poi si rialza.",
		"si accovaccia accanto all'animale caduto e gli tiene una mano sul fianco finché l'ultimo fremito non si spegne.",
	},
	["cls.warrior.victory.w31.fallen.002"] = {
		"Ho messo piede nel suo territorio. Ha fatto quel che avrebbe fatto chiunque.",
		"Non mi stava cacciando. Io ero semplicemente dove viveva, e me l'ha detto nell'unico modo che conosceva.",
		"Una questione di confini, niente di più. Ha tracciato una linea e io l'ho passata: aveva ragione lui su dove corresse, e l'ha pagata.",
	},
	["cls.warrior.victory.w31.fallen.003"] = {
		"Ha l'equipaggiamento rattoppato qua e là. Qualcuno, un tempo, ci ha messo cura.",
		"Cinghie riparate, un nodo fatto due volte per scaramanzia. Aveva le sue abitudini, come me. Aveva.",
	},
	["cls.warrior.victory.w31.fallen.004"] = {
		"scorre l'equipaggiamento del caduto con un cipiglio da artigiano.",
		"esamina l'equipaggiamento del nemico caduto come farebbe un fabbro, valutando il lavoro.",
		"passa in rassegna quel che il nemico caduto portava, fibbia per fibbia, come chi legge una lettera in una grafia che conosce appena.",
	},
	["cls.warrior.victory.w31.fallen.005"] = {
		"Sotto il marcio c'è ancora una sagoma di persona. Cerco di non cercarla.",
		"Un tempo era il vicino di qualcuno, prima che qualcosa lo rialzasse. Il marcio ne lascia quanto basta per indovinarlo.",
	},
	["cls.warrior.victory.w31.fallen.006"] = {
		"Stavolta stenditi per davvero.",
		"Stai giù. Nessuno ti tirerà più su, non finché sono nei paraggi.",
		"Torna giù. Resta lì, e lascia che la terra ti tenga.",
	},
	["cls.warrior.victory.w31.fallen.007"] = {
		"sparpaglia i resti con lo stivale, perché niente possa raccoglierli.",
		"si gratta dai guanti una polvere grigia e appiccicosa, quella che lasciano soltanto i morti di lunga data.",
	},
	["cls.warrior.victory.w31.fallen.008"] = {
		"Dov'è caduto resta un fetore acido. Un demone non lascia altro.",
		"L'aria ha ancora un sapore sbagliato, lì dove è crollato. Mi metto da un'altra parte.",
	},
	["cls.warrior.victory.w31.fallen.009"] = {
		"tocca col piede i resti dell'elementale, quasi aspettando che si rialzi.",
		"guarda gli ultimi resti dell'elementale quietarsi del tutto, e aspetta ancora un poco per essere {g:certo|certa} che faccia sul serio.",
	},
	["cls.warrior.victory.w31.fallen.010"] = {
		"misura il gigante caduto con un lungo sguardo, da capo a fondo.",
		"percorre una volta tutta la lunghezza del gigante caduto, piano, come si misura a passi un campo da comprare.",
	},
	["cls.warrior.victory.w31.fallen.011"] = {
		"si mette in tasca una scaglia caduta, senza averlo proprio deciso.",
		"si stacca dall'armatura una scaglia e se la rigira tra le dita, come se potesse dire qualcosa.",
	},
	["cls.warrior.victory.w31.fallen.012"] = {
		"ascolta l'ultimo ticchettio della macchina finché non smette.",
		"aspetta accanto alla macchina rotta mentre qualcosa dentro ronza, rallenta e alla fine si arrende.",
	},
	["cls.warrior.victory.w31.fallen.013"] = {
		"resta a lungo sopra il campione caduto, senza sorridere.",
		"guarda a lungo il grande nemico, come per fissarsene in mente la misura prima che si rimpicciolisca nei racconti.",
	},
	["cls.warrior.victory.w31.fallen.014"] = {
		"fissa il nemico caduto come un conto che non torna.",
		"guarda il nemico a terra, poi le proprie mani, poi ancora il nemico, come se nessuno dei due spiegasse l'altro.",
	},
	["cls.warrior.victory.w31.fallen.015"] = {
		"Vinto, e mi è costato quasi tutto. Quasi.",
		"Si è portato via quasi tutto di me. Il resto me lo tengo, grazie.",
		"Il prezzo era alto. Almeno l'ho pagato in piedi.",
	},
	["cls.warrior.victory.w31.fallen.016"] = {
		"Mi avevi quasi. Non dirlo a nessuno.",
		"Ci è mancato poco. Meno di quanto ammetterei a chiunque me lo chiedesse.",
		"Più vicino di quanto mi piaccia. Bravo tu. Male io.",
	},
	["cls.warrior.victory.w31.fallen.017"] = {
		"resta in piedi sopra il nemico caduto, per puro rifiuto di cadere.",
		"guarda il nemico a terra e poi le proprie ferite, come chi confronta due versioni della stessa storia.",
	},
	["cls.warrior.victory.w31.fallen.018"] = {
		"si volta verso {target} e ne fissa la forma nella memoria.",
		"guarda per l'ultima volta {target}, come si legge un nome su una pietra prima di proseguire.",
	},
	["cls.warrior.victory.w31.fallen.019"] = {
		"Forse qualcuno si chiederà che fine ha fatto {target}.",
		"Qualcuno, chissà dove, sentirà la mancanza di {target}. Spero che non scopra mai con chi prendersela.",
	},
	["cls.warrior.victory.w31.fallen.020"] = {
		"Adesso sembra più piccolo. Succede sempre, quando più niente li tiene in piedi.",
		"Steso lì, è solo una forma per terra. Un attimo fa era il mondo intero.",
	},
	["cls.warrior.victory.w31.fallen.021"] = {
		"Dove stava andando prima di incontrarmi? Ormai non lo saprà mai nessuno, io meno di tutti.",
		"Avrà avuto un posto dove andare. Tutti ce l'hanno. Non ci è arrivato.",
	},
	["cls.warrior.victory.w31.fallen.022"] = {
		"guarda per un po' ciò che giace lì, senza alcuna espressione.",
		"resta a guardare il nemico caduto, il viso chiuso, come in attesa di provare qualcosa che non arriva.",
		"lascia che il silenzio si posi su ciò che giace lì, prima di fare un solo movimento.",
	},
	["cls.warrior.victory.w31.fallen.023"] = {
		"Un attimo fa era vivo e furioso. Adesso è solo d'intralcio.",
		"Poco fa era la cosa più importante della mia vita. Adesso lo scavalco.",
	},
	["cls.warrior.victory.w31.fallen.024"] = {
		"Chissà che aspetto avevo, ai suoi occhi. Qualcosa di terribile, spero.",
		"Da dove stava, dovevo sembrare un muro di ferro e di rumore. Bene. L'idea è quella.",
	},
	["cls.warrior.victory.w31.fallen.025"] = {
		"Giaci tranquillo. La contesa è chiusa.",
		"Niente più liti tra me e te. Resta lì in pace.",
		"Sta' fermo, adesso. Non hai più niente da dimostrarmi.",
	},
	["cls.warrior.victory.w31.fallen.026"] = {
		"punzecchia il nemico caduto con la punta dell'arma, due volte, per scrupolo.",
		"spinge il nemico caduto con lo stivale e cerca il più piccolo movimento prima di voltargli le spalle.",
	},
	["cls.warrior.victory.w31.fallen.027"] = {
		"Un giorno qualcosa mi guarderà dall'alto così. Spero che si fermi un momento.",
		"Verrà il giorno in cui a terra ci sarò io, e in piedi qualche estraneo. Che taccia quanto taccio io adesso.",
	},
	["cls.warrior.victory.w31.fallen.028"] = {
		"mormora qualcosa sopra il nemico caduto, troppo piano perché altri sentano.",
		"dice poche parole sommesse su ciò che giace lì: quelle, qualunque siano, che un guerriero tiene da parte per questo.",
	},
	["cls.warrior.victory.w31.fallen.029"] = {
		"Per tutta la lotta faceva un verso basso. Lo noto solo ora che ha smesso.",
		"Strano, cosa senti dopo. L'ultimo verso del nemico continua a risuonare quando lui ha già smesso.",
	},
	["cls.warrior.victory.w31.fallen.030"] = {
		"si china a guardare da vicino il caduto, ora che non c'è rischio.",
		"si inginocchia accanto al nemico caduto e lo studia finalmente con calma, senza la fretta della lotta.",
	},
	["cls.warrior.victory.w31.fallen.031"] = {
		"Faceva ciò per cui era fatto. Anch'io. È questa la parte triste.",
		"Era nato per combattere; a me l'hanno insegnato. Nessuno dei due ha deciso dove avrebbe portato.",
	},
	["cls.warrior.victory.w31.fallen.032"] = {
		"controlla con un lento giro che il caduto fosse solo.",
		"scruta il terreno attorno al nemico caduto in cerca di altri come lui, l'arma bassa ma pronta.",
	},
	["cls.warrior.victory.w31.fallen.033"] = {
		"Qualunque cosa ti prenda adesso, spero che sia gentile.",
		"Va' dove vanno quelli come te. Io non ti seguirò tanto presto.",
	},
	["cls.warrior.victory.w31.fallen.034"] = {
		"Mi dispiace che sia finita così. Di solito finisce così.",
		"Ti avrei lasciato in pace, se tu avessi fatto lo stesso. Ormai è tardi per entrambi.",
		"Questa non l'ho mai voluta. Non che adesso importi.",
	},
	["cls.warrior.victory.w31.fallen.035"] = {
		"Lui non sapeva il mio nome, io non sapevo il suo. Scambio equo.",
		"Due estranei, una lotta, nessuna presentazione. Quasi tutte vanno così.",
	},
	["cls.warrior.victory.w31.fallen.036"] = {
		"ricompone alla meglio il nemico caduto, con gesti sbrigativi, poi si rialza.",
		"si prende un momento per sistemare il nemico caduto in una posa meno storta: una decenza ruvida, fatta in fretta e senza storie.",
	},
	["cls.warrior.victory.w31.fallen.037"] = {
		"Una cosa che ha lottato così non dovrebbe restare così immobile.",
		"È all'immobilità che non riesco ad abituarmi. Tutta quella furia, e poi una cosa che non si muove.",
	},
	["cls.warrior.victory.w31.fallen.038"] = {
		"Qualcuno lo troverà, più tardi. Spero non chi gli voleva bene.",
		"Chiunque lo trovi dopo, un mangiacarogne o uno dei suoi, preferisco non esserci a vederlo.",
	},
	["cls.warrior.victory.w31.fallen.039"] = {
		"rivolge qualche parola secca al caduto, come per chiudere una discussione.",
		"borbotta qualcosa di poco gentile al nemico caduto, poi qualcosa di più gentile, poi alza le spalle e lo lascia lì.",
	},
	["cls.warrior.victory.w31.fallen.040"] = {
		"Lottava come chi ha un motivo. Darei molto per sapere quale.",
		"C'era uno scopo nel suo modo di battersi, più della fame o degli ordini. Quel motivo se l'è portato giù con sé.",
	},
	["cls.warrior.victory.w31.fallen.041"] = {
		"Piano. È finita. Dove sei andato non fa male niente.",
		"Zitto, ora. Il dolore che avevi resta qui con me.",
		"Ssst. È tutto finito. Non c'è più niente da combattere.",
	},
	["cls.warrior.victory.w31.fallen.042"] = {
		"posa uno stivale sul nemico caduto, poi ci ripensa.",
		"pianta un piede sul nemico caduto come un cacciatore in un vecchio dipinto, resta così un momento, poi scende con l'aria vagamente imbarazzata.",
	},
	["cls.warrior.victory.w31.fallen.043"] = {
		"Lo dimenticherò entro la prossima lotta. Forse meritava di meglio.",
		"Fra qualche giorno sarà uno dei tanti, confuso con gli altri. Un po' mi dispiace.",
	},
	["cls.warrior.victory.w31.fallen.044"] = {
		"lascia cadere un pizzico di polvere sul nemico caduto: una sepoltura in piccolo.",
		"raccoglie un po' di terriccio e lo sparge su ciò che giace lì, la sepoltura più piccola che si possa dare.",
	},
	["cls.warrior.victory.w31.fallen.045"] = {
		"Qualcuno dovrebbe mettere in ordine qui. Non io, sia chiaro.",
		"Le pulizie le lascio a chi è pagato per farle.",
		"Il disordine resta a te. Io sono solo di passaggio.",
	},
	["cls.warrior.victory.w31.fallen.046"] = {
		"Lascia così poco: un segno per terra, un dolore al braccio, una storia che nessuno ha chiesto.",
		"A cose fatte, un nemico è ben poco. Un graffio, un dolore, un racconto.",
	},
	["cls.warrior.victory.w31.fallen.047"] = {
		"abbraccia il caduto con un lento sguardo, come per annotarlo in un registro.",
		"osserva il nemico caduto come un contabile legge una colonna, poi annuisce una volta e va oltre.",
	},
	["cls.warrior.victory.w31.fallen.048"] = {
		"Va' pure. Non devi più combattere.",
		"Più niente da difendere, più niente da cacciare. Va' tranquillo.",
	},
	["cls.warrior.victory.w31.kit.001"] = {
		"fa scorrere il pollice lungo il filo, non di traverso, e si ferma su una tacca che prima non c'era.",
		"trova a tatto una tacca nuova e ci preme dentro l'unghia del pollice.",
	},
	["cls.warrior.victory.w31.kit.002"] = {
		"Una tacca abbastanza profonda da far presa sull'unghia. La cote la toglie; più fonda di così è lavoro da fabbro.",
		"Fa presa sull'unghia. Lavoro da cote, non da fabbro. Bene.",
	},
	["cls.warrior.victory.w31.kit.003"] = {
		"gira lentamente l'arma, chinandosi sul manico in cerca della crepa sottile che teme sempre.",
		"bussa due volte sul manico con una nocca e ascolta, come un bottaio ascolta una botte.",
		"flette appena il manico sul ginocchio, in cerca di un cedimento che non va.",
	},
	["cls.warrior.victory.w31.kit.004"] = {
		"La testa dell'arma non balla. Bene. Qualcosa è andato per il verso giusto.",
		"Nessun gioco nella testa dell'arma. Chiunque l'abbia montata, gli devo una parola gentile.",
	},
	["cls.warrior.victory.w31.kit.005"] = {
		"tiene l'arma in equilibrio su due dita all'altezza della guardia, per sentire se la lotta ne ha spostato il peso.",
		"posa l'arma sul palmo aperto e aspetta di vedere dove si assesta.",
	},
	["cls.warrior.victory.w31.kit.006"] = {
		"In mano sta storta. Non di molto. Abbastanza da mancare di altrettanto la prossima volta, se la lascio così.",
		"L'equilibrio si è spostato di un dito. Lo sento anche se non lo vedo.",
		"Nell'arma si è spostato qualcosa. La mano lo sa prima dell'occhio.",
	},
	["cls.warrior.victory.w31.kit.007"] = {
		"dà al pomolo un quarto di giro deciso, per vedere se si è allentato nella lotta.",
		"muove la guardia tra pollice e indice, e grugnisce quando non si sposta.",
	},
	["cls.warrior.victory.w31.kit.008"] = {
		"La cinghia si è tagliata di netto. Un nodo la terrà finché un conciatore non la vedrà e riderà di me.",
		"Cinghia spezzata. La lego. Verrà brutta, e terrà: lo stile del guerriero in tutto e per tutto.",
		"Strappata. Annodata. Brutta. Basta per camminarci.",
	},
	["cls.warrior.victory.w31.kit.009"] = {
		"pesca un pezzo di cordino da una borsa e lega la cinghia strappata alla fibbia, stringendo il nodo coi denti.",
		"lega una cinghia recisa con un cordino: nodo rapido, brutto, collaudato.",
	},
	["cls.warrior.victory.w31.kit.010"] = {
		"Manca un rivetto sullo spallaccio. Gli altri lo reggeranno, ma brontoleranno.",
		"Ho perso un rivetto là dietro. Non lo troverò, e passerò lo stesso un minuto a cercarlo.",
	},
	["cls.warrior.victory.w31.kit.011"] = {
		"si accovaccia a raccogliere un piccolo rivetto lucente dalla polvere, lo studia e se lo intasca come una moneta.",
		"tasta il terreno della lotta, in cerca di qualcosa di piccolo caduto.",
	},
	["cls.warrior.victory.w31.kit.012"] = {
		"C'è un'ammaccatura nel pettorale che preme su una costola. Andrà raddrizzata a martellate, e un pochino anch'io.",
		"Un'ammaccatura nel pettorale mi punge ogni volta che mi giro.",
	},
	["cls.warrior.victory.w31.kit.013"] = {
		"Il fabbro fischierà, a vedere questa. Quel fischio lungo e lento che vuol dire monete.",
		"Chissà dove, un fabbro si è appena sentito un po' più ricco e non sa perché.",
	},
	["cls.warrior.victory.w31.kit.014"] = {
		"rimette dritto il colletto dell'armatura, che la lotta aveva fatto girare.",
		"si scrolla e si torce finché l'armatura non torna a stare in squadra sul corpo.",
	},
	["cls.warrior.victory.w31.kit.015"] = {
		"L'imbottitura è fradicia. Puzzerò di questa lotta fino al prossimo bucato.",
		"La trapuntatura sotto il ferro è bagnata da parte a parte, e resterà così finché non potrò togliermela.",
	},
	["cls.warrior.victory.w31.kit.016"] = {
		"Rotto il laccio dello stivale. Ma certo: il pezzo che costava meno.",
		"Laccio dello stivale spezzato. Ogni lotta riscuote una tassa, e questa ha scelto la cosa più economica che ho.",
	},
	["cls.warrior.victory.w31.kit.017"] = {
		"s'inginocchia a riannodare un laccio rotto, e lascia lo stivale allacciato un occhiello più corto.",
		"riannoda il laccio rotto con un nodo tozzo e batte il piede per provarlo.",
	},
	["cls.warrior.victory.w31.kit.018"] = {
		"La borsa alla cintura si è aperta. Metà delle mie cosette sono rimaste nella lotta, e intendo ritrovarle tutte.",
		"La borsa alla cintura si è svuotata da sola, nel frattempo. Generosa.",
	},
	["cls.warrior.victory.w31.kit.019"] = {
		"fa il giro del posto raccogliendo le cosette cadute: un ardiglione, una moneta, un pezzetto di cote.",
		"raccoglie le cianfrusaglie cadute nella lotta e le conta dentro una borsa.",
	},
	["cls.warrior.victory.w31.kit.020"] = {
		"Un colpetto contro una pietra e si ascolta. Nota pulita, arma sana. Nota sorda, lunga chiacchierata col fabbro.",
		"Battuta piano, suona ancora giusta. È il suono che volevo sentire.",
	},
	["cls.warrior.victory.w31.kit.021"] = {
		"Hai tenuto, e senza una crepa. Bel lavoro, vecchio ferro.",
		"Ancora interi, tutti e due. Questa sì che è una società.",
		"Né una crepa né un gioco. Alla prossima sosta ti curo come si deve.",
	},
	["cls.warrior.victory.w31.kit.022"] = {
		"L'arma pesa quanto pesava all'inizio. Il braccio non è d'accordo, ma il braccio mente.",
		"Un manico non ingrassa in una lotta. Eppure questo pare più pesante.",
	},
	["cls.warrior.victory.w31.kit.023"] = {
		"studia una serie di graffi paralleli tracciati sull'armatura, e da quelli conta gli artigli.",
		"ripercorre col dito i segni degli artigli sull'armatura, solco per solco.",
	},
	["cls.warrior.victory.w31.kit.024"] = {
		"Bruciacchiata, inzuppata o presa a sassate, secondo i casi. La mia armatura ha una vita più piena di tanti.",
		"Quella cosa ha segnato l'armatura. Lo strofino via e non lo dico a nessuno.",
	},
	["cls.warrior.victory.w31.kit.025"] = {
		"raschia dall'armatura qualcosa di grigio e appiccicoso col dorso di un coltello, il viso serrato contro l'odore.",
		"si toglie dai guanti la polvere di tomba, con un disgusto lento e accurato.",
	},
	["cls.warrior.victory.w31.kit.026"] = {
		"Mi ha sanguinato olio su tutti gli stivali. Le macchine sono maleducate anche da sconfitte.",
		"Grasso d'ingranaggi su tutto quello che ho. Luccicherò per giorni.",
	},
	["cls.warrior.victory.w31.kit.027"] = {
		"Si è aperta una cucitura sotto il braccio. Non è colpa dell'armatura: le ho chiesto di allungarsi più di quanto l'avessero cucita.",
		"Cucitura aperta sotto l'ascella. Ho allungato troppo, e l'armatura l'ha detto.",
	},
	["cls.warrior.victory.w31.kit.028"] = {
		"Un dito del guanto si è piegato dalla parte sbagliata, e non so se il dito dentro sia d'accordo.",
		"Il pollice del guanto è squarciato. Il mio pollice sta bene. Lo scambio mi va.",
	},
	["cls.warrior.victory.w31.kit.029"] = {
		"allenta un bracciale per guardare la pelle sotto, poi lo riallaccia senza commenti.",
		"solleva il bordo di un parabraccio, sbircia sotto e lo riallaccia.",
	},
	["cls.warrior.victory.w31.kit.030"] = {
		"Odoro come una forgia finita in una rissa. Non è lontano dal vero.",
		"Cuoio, olio, ferro e lotta. Come profumo, nessuno lo comprerebbe.",
	},
	["cls.warrior.victory.w31.kit.031"] = {
		"controlla che l'arma scorra libera nel passante, poi riprende il cammino.",
		"prosegue con una mano posata sull'arma al fianco, come un viandante tiene la mano sulla borsa.",
	},
	["cls.warrior.victory.w31.kit.032"] = {
		"Filo sano, cinghie strette, stivali allacciati. L'equipaggiamento è pronto. Io lo raggiungo.",
		"L'attrezzatura è pronta a partire. Chi la indossa la seguirà tra poco.",
		"Affibbiato, annodato, allacciato. Adesso tocca alle gambe.",
	},
	["cls.warrior.victory.w31.kit.033"] = {
		"Graffi nuovi sul manico. Ancora qualche lotta e non saprò più quale li ha fatti.",
		"Segni freschi nel legno. L'arma tiene un diario; io non so leggerlo.",
	},
	["cls.warrior.victory.w31.kit.034"] = {
		"si toglie una scheggia dal palmo e un'altra dall'impugnatura, senza sapere quale delle due sia più fastidiosa.",
		"toglie una scheggia dall'impugnatura con due unghie e la butta via.",
	},
	["cls.warrior.victory.w31.kit.035"] = {
		"dà alla tacca peggiore sette passate lente di cote, non una di più.",
		"ritocca una tacca con qualche passata di cote, rimandando il lavoro vero a quando avrà un fuoco e un posto a sedere.",
	},
	["cls.warrior.victory.w31.kit.036"] = {
		"si sfila un guanto, ne scuote fuori il terriccio e ci rinfila le dita con la cura di chi infila un ago.",
		"capovolge un guanto, lo batte contro un ginocchio e se lo rimette.",
	},
	["cls.warrior.victory.w31.kit.037"] = {
		"Il ferro ha tenuto, il cuoio ha tenuto, i nodi hanno tenuto. Non ho nulla da rimproverare a nessuno di loro.",
		"Ogni fibbia ha fatto il suo dovere. Di nessuno si può dire di meglio.",
	},
	["cls.warrior.victory.w31.kit.038"] = {
		"piega ogni giunto delle piastre del braccio fino in fondo, in ascolto dello stridio che vuol dire una lamina storta.",
		"flette il gomito corazzato finché le piastre non scorrono di nuovo lisce.",
	},
	["cls.warrior.victory.w31.kit.039"] = {
		"Le piastre mi hanno pizzicato la pelle all'interno del gomito a ogni colpo. Ne avrò una bella fila di segni.",
		"Le piastre mordono il gomito a ogni lotta. Prezzo piccolo, ma sempre un prezzo.",
	},
	["cls.warrior.victory.w31.kit.040"] = {
		"Qualcosa sferraglia quando mi muovo. O è l'armatura o sono io, e preferirei che fosse l'armatura.",
		"Un tintinnio nuovo nell'equipaggiamento. Lo stanerò alla prossima sosta.",
	},
	["cls.warrior.victory.w31.kit.041"] = {
		"prova a riappendere l'arma al suo passante, trova il cuoio strappato, e per ora la porta in mano.",
		"scopre strappato il passante dell'arma, e si rassegna a tenerla in pugno.",
	},
	["cls.warrior.victory.w31.kit.042"] = {
		"Quel che è bagnato sull'armatura, se lo lascio lì, alla prossima sosta è ruggine.",
		"La ruggine non ha mai fretta. Aspetta solo che io me ne scordi.",
	},
	["cls.warrior.victory.w31.kit.043"] = {
		"Avevo lasciato quella cinghia un buco troppo larga quando ho indossato l'armatura. La lotta se n'è accorta prima di me.",
		"Cinghia lenta. Colpa mia: ho fatto in fretta a vestirmi.",
	},
	["cls.warrior.victory.w31.kit.044"] = {
		"appoggia l'arma alla prima cosa solida a portata, poi, con cautela, ci si appoggia anche {g:lui|lei}.",
		"posa l'arma con più cura di quanta ne metta nel sedersi.",
	},
	["cls.warrior.victory.w31.kit.045"] = {
		"Probabilmente l'arma mi sopravvivrà. Un giorno un'altra mano troverà queste tacche e si farà delle domande.",
		"Il ferro dura più delle braccia. Lo tengo solo in prestito.",
	},
	["cls.warrior.victory.w31.kit.046"] = {
		"La suola dello stivale ha cominciato a parlare. Sbatacchia a ogni passo, come se volesse raccontare la lotta a tutti.",
		"La suola si sta staccando. Andrò per la strada sbattendo come un'anatra.",
	},
	["cls.warrior.victory.w31.kit.047"] = {
		"Quello che uso per attirare i nemici, arco, fucile o ascia da lancio, è uscito dalla lotta senza crepe.",
		"L'arma da tiro è ancora intera. Bene. Mi servirà per cominciare la prossima.",
	},
	["cls.warrior.victory.w31.kit.048"] = {
		"Con un'arma per mano, dopo c'è il doppio da riparare. Questa parte non la dice nessuno.",
		"Due armi, due serie di tacche. Che pretese, tutte e due.",
	},
	["cls.warrior.victory.w31.kit.049"] = {
		"Ferma, fibbia. Ferma. Ecco.",
		"Adesso comincia la lotta vera: io contro questa fibbia.",
	},
	["cls.warrior.victory.w31.kit.050"] = {
		"Fammi cercare le crepe, prima di fidarmi di te per la prossima.",
		"Aspetta. Prima ti controllo, poi mi muovo.",
	},
	["cls.warrior.victory.w31.kit.051"] = {
		"Riparazioni. La parola che ogni guerriero impara prima di \"vittoria\".",
		"Ecco che se ne va la borsa, un'ammaccatura dopo l'altra.",
	},
	["cls.warrior.victory.w31.kit.052"] = {
		"Mh. Questa ammaccatura è nuova. E quella. Quell'altra dico che c'era già.",
		"Ammaccature fresche. Gli darò un nome più tardi, quando avrò pazienza.",
	},
	["cls.warrior.victory.w31.kit.053"] = {
		"Chi ha fatto questa impugnatura conosceva il mestiere. Non è scivolata una volta.",
		"Buona impugnatura. In mano non si è mai mossa. Penserò bene di chi l'ha fatta.",
	},
	["cls.warrior.victory.w31.kit.054"] = {
		"Metà della roba è storta e l'altra metà manca. Una vittoria come si deve, allora.",
		"Tutto quello che indosso ha bisogno di un punto, di una cinghia o di un fabbro.",
	},
	["cls.warrior.victory.w31.quarry.001"] = {
		"Senza rancore. Tu mi avresti mangiato, dopotutto.",
		"Mi dispiace, davvero. Però a mordere hai cominciato tu.",
		"Mi avresti fatto a pezzi per cena. Siamo pari, allora: stai buono.",
	},
	["cls.warrior.victory.w31.quarry.002"] = {
		"Tienila, la tua arma. L'hai usata abbastanza bene da meritartela.",
		"Il tuo acciaio non lo prendo. È tuo: te lo sei guadagnato combattendo.",
	},
	["cls.warrior.victory.w31.quarry.003"] = {
		"Chi ti ha addestrato ti deve un rimborso.",
		"Qualcuno ti ha insegnato a tenere quell'arma, e dovrebbe vergognarsene.",
		"Tenevi quell'arma come se ti dovesse dei soldi. Male, intendo.",
	},
	["cls.warrior.victory.w31.quarry.004"] = {
		"Hai fatto tanta strada per perdere. Vattene da dove vieni, se ci riesci.",
		"Tutta quella minaccia, e ti spegni come sego da quattro soldi.",
		"Chi ti ha evocato ha sprecato la fatica.",
	},
	["cls.warrior.victory.w31.quarry.005"] = {
		"sputa sul punto dove il demone è caduto, e si volta.",
		"pesta col tallone il punto in cui il demone è crollato, come per soffocare le ultime braci di un fuoco.",
	},
	["cls.warrior.victory.w31.quarry.006"] = {
		"Niente faccia da leggere, niente occhi. L'ho combattuto a orecchio.",
		"Non ho mai capito dove stesse guardando. Difficile rispettare un nemico senza un davanti, ma ci riesco.",
	},
	["cls.warrior.victory.w31.quarry.007"] = {
		"Non mi inchino a un mucchio. Nemmeno a uno che si è battuto bene.",
		"Ridiventa parte del mondo, allora. E restaci.",
		"Calmati. Quel che ti ha smosso ha perso interesse.",
	},
	["cls.warrior.victory.w31.quarry.008"] = {
		"Tutta la lotta a guardare in su. Ora mi fa male il collo, più di tutto.",
		"Ha combattuto da qualche parte sopra la mia testa. Ora è ai miei piedi, e occupa ancora tutta la vista.",
	},
	["cls.warrior.victory.w31.quarry.009"] = {
		"Giù come una quercia. Anzi, una quercia sarebbe caduta prima.",
		"Ci hai messo un bel po' a cadere, eh? Potevo sedermi ad aspettare.",
		"Per raccontare questa come si deve mi servirà una scala.",
	},
	["cls.warrior.victory.w31.quarry.010"] = {
		"Anche un drago piccolo lotta come se gli fosse dovuto il mondo.",
		"Grande o piccolo che fosse, mi guardava dall'alto in basso. Almeno su questo si sbagliava.",
	},
	["cls.warrior.victory.w31.quarry.011"] = {
		"Un drago, ed è a terra. Questa non c'è bisogno di abbellirla.",
		"Scaglie e livore fino all'ultimo. Questa storia non ha bisogno di fronzoli.",
		"Sangue di drago o no, se n'è andato come tutto il resto.",
	},
	["cls.warrior.victory.w31.quarry.012"] = {
		"Niente da odiare. Solo il lavoro storto di qualche meccanico.",
		"Con lui non ce l'ho. Ce l'ho con chi l'ha caricato e l'ha lasciato andare.",
	},
	["cls.warrior.victory.w31.quarry.013"] = {
		"Rispetto per chi l'ha costruito. Per l'aggeggio, nessuno.",
		"Bel lavoro, davvero. Peccato che fosse puntato contro di me.",
		"A qualcuno mancherà, questo marchingegno. A me no.",
	},
	["cls.warrior.victory.w31.quarry.014"] = {
		"Quello aveva una fama. La sentivo in ogni colpo.",
		"Certi nemici sono solo nemici. Quello era un muro da smontare pietra su pietra.",
	},
	["cls.warrior.victory.w31.quarry.015"] = {
		"Grosso, cattivo e a terra. Qualcuno se lo segni.",
		"Era quello di cui tutti mettono in guardia. Bene. Adesso potranno avvertire di qualcos'altro.",
		"Vorranno le prove. Che vengano a guardare.",
	},
	["cls.warrior.victory.w31.quarry.016"] = {
		"Di quello avevo paura. Questa parte la tengo per me.",
		"Nessuno deve sapere quanto è sembrato vicino. È a terra. Che la storia sia questa.",
		"Ora le mani sono ferme. All'inizio no, e la cosa resta tra me e loro.",
	},
	["cls.warrior.victory.w31.quarry.017"] = {
		"A chi l'ha tirato su così grosso, avrei un paio di cose da dire.",
		"Grosso come un torrione. Ed è caduto come un torrione: piano, e poi tutto insieme.",
	},
	["cls.warrior.victory.w31.quarry.018"] = {
		"Era più bravo di me. Io ho resistito di più. Non sono la stessa cosa.",
		"Più forte, più veloce, più sicuro. E adesso è a terra, perché niente di tutto questo equivale alla testardaggine.",
	},
	["cls.warrior.victory.w31.quarry.019"] = {
		"Eri di un'altra categoria. Peccato che non sia bastato.",
		"A rigor di logica doveva finire al contrario. Per mia fortuna, la logica non combatte.",
		"Più addestrato, meglio armato, e battuto. Giornata strana, per te.",
	},
	["cls.warrior.victory.w31.quarry.020"] = {
		"Fuori dalla mia portata, e l'ho sfiancato. Tienilo a mente. Servirà.",
		"Colpiva più forte di quanto sia giusto. Ricorderò come ho retto sotto quei colpi, non quanto facevano male.",
	},
	["cls.warrior.victory.w31.quarry.021"] = {
		"Più in alto di me, eh? Non da lì sotto.",
		"Mi superavi in tutto tranne che in una cosa. Ed era quella che contava.",
		"Guarda un po' chi alza gli occhi, adesso.",
	},
	["cls.warrior.victory.w31.quarry.022"] = {
		"Ha quasi vinto. Per questo lo stimerò di più.",
		"Un nemico che quasi ti finisce merita di essere ricordato. Questo lo ricorderò.",
	},
	["cls.warrior.victory.w31.quarry.023"] = {
		"Me ne hai tolto abbastanza da riempire un fosso. Non è bastato.",
		"Mi hai consumato fino all'ultimo, eppure quello steso lì sei tu.",
	},
	["cls.warrior.victory.w31.quarry.024"] = {
		"{target}. Questo nome lo ricorderò.",
		"Riposa in pace, {target}. Mi hai dato uno scontro come si deve.",
		"Il nome {target} me lo porterò dietro per un po'. Te lo sei meritato.",
	},
	["cls.warrior.victory.w31.quarry.025"] = {
		"{target}. Almeno, lo era.",
		"Quindi quello era {target}. Più grosso di nome che di fatto.",
	},
	["cls.warrior.victory.w31.quarry.026"] = {
		"E questo sarebbe {target}? Che delusione.",
		"Mi aspettavo di più, da uno chiamato {target}.",
	},
	["cls.warrior.victory.w31.quarry.027"] = {
		"Ogni palmo me l'ha fatto guadagnare. Non fingerò il contrario, nemmeno in silenzio.",
		"Quello si è meritato lo scontro che ha avuto. Non tutti se lo meritano.",
		"Duro fino in fondo. Ne penserò bene, ed è più di quanto conceda alla maggior parte.",
	},
	["cls.warrior.victory.w31.quarry.028"] = {
		"Hai combattuto bene. Qualcuno dovrebbe dirlo, e tocca a me.",
		"Ben combattuto, qualunque cosa fossi. E lo dico sul serio.",
		"Combattuto duramente. Riposa sapendolo.",
	},
	["cls.warrior.victory.w31.quarry.029"] = {
		"rivolge al nemico caduto un breve cenno, come tra pari.",
		"resta dove il nemico è caduto, la punta dell'arma rivolta a terra, e gli concede un cenno breve e fermo.",
		"volge a terra la punta dell'arma davanti al nemico caduto: una piccola cortesia riservata a chi ha lottato sul serio.",
	},
	["cls.warrior.victory.w31.quarry.030"] = {
		"L'hai cominciata tu. Potevi almeno finirla come si deve.",
		"Hai scelto la lite, hai perso la lite. Storia breve, raccontata male.",
	},
	["cls.warrior.victory.w31.quarry.031"] = {
		"Colpi bassi e un trucco sporco. Non ti hanno salvato, vero?",
		"Sempre a puntare alle ginocchia. Combattere pulito ti avrebbe servito meglio.",
		"Sporco fino alla fine. E non ti è servito a niente.",
	},
	["cls.warrior.victory.w31.quarry.032"] = {
		"Non aveva più motivi per lottare, e lottava. Conosco quel tipo.",
		"Oltre ogni buon senso, ha continuato a venirmi addosso. Mi piace pensare che farei lo stesso.",
		"Niente più giudizio, solo testardaggine. Mentirei se dicessi che non l'ho ammirato.",
	},
	["cls.warrior.victory.w31.quarry.033"] = {
		"Andato, in un modo o nell'altro. Comunque sia, non è più un problema mio.",
		"Morto o scappato, non è più affare mio. Non vado per il sottile.",
		"Caduto, scappato o finito da qualcun altro. La lotta è chiusa, ed è quel che m'importa.",
	},
	["cls.warrior.victory.w31.quarry.034"] = {
		"Verso la fine ha esitato, una volta sola. La lotta è stata tutta lì.",
		"L'altro lo capisce sempre un attimo prima di te. L'ho visto capirlo.",
	},
	["cls.warrior.victory.w31.quarry.035"] = {
		"Valeva ogni livido. Non lo dico spesso.",
		"Questa sì che era una lotta. Da me non sentirai lamentele.",
		"Un buon nemico. Non ne troverò molti così.",
	},
	["cls.warrior.victory.w31.quarry.036"] = {
		"Non valevi la fatica. Te l'ho dedicata comunque. Abitudine.",
		"Trucchi da poco e una fine da poco. Li hai scelti tu, tutti e due.",
	},
	["cls.warrior.victory.w31.quarry.037"] = {
		"passa oltre il nemico caduto senza abbassare lo sguardo.",
		"lancia al nemico caduto un'occhiata, poi un'alzata di spalle, e torna alle sue faccende.",
	},
	["cls.warrior.victory.w31.quarry.038"] = {
		"Ha trovato ogni falla nella mia guardia. Le chiuderò, grazie a lui.",
		"Ogni apertura che lasciavo, l'ha tentata. Un buon maestro, a modo suo, e non lo saprà mai.",
	},
	["cls.warrior.victory.w31.quarry.039"] = {
		"Senza offesa. Be', un po' di offesa sì.",
		"Niente di personale. D'accordo, verso la fine un pochino sì.",
	},
	["cls.warrior.victory.w31.quarry.040"] = {
		"Saldato. Mi dovevi qualcosa per il disturbo.",
		"Consideriamolo chiuso. Il guaio l'hai portato tu, io te l'ho restituito.",
		"Debito estinto. Gli interessi tienili pure.",
	},
	["cls.warrior.victory.w31.quarry.041"] = {
		"Andrai bene per un racconto. Breve, ma onesto.",
		"Questa la racconterò dritta. Hai combattuto troppo bene per aver bisogno di bugie.",
		"Una bella storia da raccontare. Ci lascerò fuori le vanterie.",
	},
	["cls.warrior.victory.w31.quarry.042"] = {
		"Mi ha preso per la parte facile della giornata. Si sbagliava.",
		"Mi ha squadrato e ha pensato di farcela. Anch'io, al suo posto, ci avrei creduto.",
	},
	["cls.warrior.victory.w31.quarry.043"] = {
		"Un consiglio per la prossima vita: prenditela con qualcuno più piccolo.",
		"Se ti capita un'altra occasione, comincia con qualcuno più tenero di me.",
		"La prossima volta guarda bene, prima di attaccare briga.",
	},
	["cls.warrior.victory.w31.quarry.044"] = {
		"Uno in più sulla lista di quelli che volevano spezzarmi.",
		"Voleva spezzarmi. Anche tutti gli altri su quella lista, e la lista continua ad allungarsi.",
	},
	["cls.warrior.victory.w31.quarry.045"] = {
		"aggira il caduto come una cassa lasciata davanti a una porta.",
		"gira al largo dal nemico caduto senza degnarlo di un'occhiata, come si passa accanto ai bagagli di uno sconosciuto.",
	},
	["cls.warrior.victory.w31.quarry.046"] = {
		"Niente trucchi, niente fughe. È venuto dritto, e per questo mi piaceva.",
		"Non ha mai provato a svignarsela. Qualunque altra cosa fosse, codardo non era.",
	},
	["cls.warrior.victory.w31.quarry.047"] = {
		"sbuffa verso il nemico caduto, breve e sprezzante.",
		"rivolge al nemico caduto uno sguardo lungo e piatto, quello che si riserva a chi bara alle carte.",
	},
	["cls.warrior.victory.w31.quarry.048"] = {
		"A metà ho capito il suo ritmo. Da lì è stata questione di pazienza.",
		"Ogni nemico ha un suo tempo. Questo era rapido, poi lento, poi rapido. L'ho preso su un lento.",
	},
	["cls.warrior.victory.w31.quarry.049"] = {
		"Per favore, resta giù. Non ho voglia di ridiscuterne.",
		"Non alzarti. Lo dico con gentilezza; lo dico con fermezza.",
		"Giù, e resta giù. Per ora te lo chiedo con le buone.",
	},
	["cls.warrior.victory.w31.quarry.050"] = {
		"Scontro leale. Grazie almeno di questo.",
		"Mi hai affrontato a viso aperto. Non tutti lo fanno. Ti ringrazio, stranamente.",
		"Pulito e duro. Lo preferisco a una vittoria a buon mercato.",
	},
	["cls.warrior.victory.w31.quarry.051"] = {
		"Meglio battere uno duro che tre molli. Questo era duro.",
		"Datemi un nemico che fa resistenza. Questo l'ha fatta fino in fondo, e mi ha fatto bene.",
		"I nemici molli non insegnano niente. Quello era una lezione intera.",
	},
	["cls.warrior.victory.w31.quarry.052"] = {
		"Tutto quel baccano, e per cosa?",
		"Quanti strilli. Potevi mettere quella voce nella lotta.",
	},
	["cls.warrior.victory.w31.quarry.053"] = {
		"si batte una volta il pugno sul petto, di fronte al nemico caduto.",
		"si pone davanti al nemico caduto e si colpisce il petto una volta col pugno chiuso: un riconoscimento da combattente, niente di più.",
	},
	["cls.warrior.victory.w31.quarry.054"] = {
		"Qualcuno segni questo punto. Qui è caduto un vero combattente.",
		"Ricordate questo posto. Non per me: per ciò che ho dovuto battere per starci in piedi.",
		"Che si sappia: quello ha lottato da campione.",
	},
	["cls.warrior.victory.w31.quarry.055"] = {
		"Un rancore in meno a piede libero.",
		"Un pericolo in meno per il prossimo viandante che passa di qui.",
	},
	["cls.warrior.victory.w31.quarry.056"] = {
		"Colpivi come se ci credessi. Questo te lo riconosco.",
		"Onore al merito: picchiavi come se ti pagassero.",
		"Avevi la mano pesante. Il braccio mi parlerà di te per un po'.",
	},
	["cls.warrior.victory.w31.quarry.057"] = {
		"Chiunque l'abbia cominciata, io l'ho finita. È l'ordine che preferisco.",
		"Chi l'abbia cominciata conta poco, ormai. A chiuderla ci ho pensato io.",
	},
	["cls.warrior.victory.w31.quarry.058"] = {
		"Mia o no, la conto.",
		"Non so di chi fosse il colpo che l'ha chiuso. Io lo segno sul mio conto.",
		"Di chi era l'ultimo colpo? Non importa. È finita.",
	},
	["cls.warrior.victory.w31.quarry.059"] = {
		"Lottava sporco, e io più sporco ancora. Nessuno la metterà per iscritto.",
		"Nessuna grazia, da nessuna parte. Solo due testardi, e uno dei due è steso.",
	},
	["cls.warrior.victory.w31.quarry.060"] = {
		"Un segno per ricordarlo me l'ha lasciato. Giusto. Io gliene ho lasciati molti altri.",
		"Mi hai dato una cicatrice per il disturbo. Io ti ho dato il resto del contratto.",
		"Una cicatrice per ricordarti. Non che te l'avessi chiesta.",
	},
	["cls.warrior.victory.w31.quarry.061"] = {
		"Di' ai tuoi superiori di mandare qualcuno di meglio.",
		"Se quello era il tuo meglio, compiango il tuo peggio.",
		"Va' a dire a chi ti ha fatto di impegnarsi di più.",
	},
	["cls.warrior.victory.w31.rival.001"] = {
		"Altrove un altro guerriero ha appena vinto uno scontro così, più in fretta. Spero che gli faccia più male.",
		"Qualche guerriero là fuori l'ha fatto più pulito. Pazienza. Che zoppichi lui, per questo.",
		"Qualcuno, chissà dove, è stato più veloce. Che si tenga i dolori.",
	},
	["cls.warrior.victory.w31.rival.002"] = {
		"Questo mestiere non conosce applausi. Il massimo è il cenno di un altro guerriero, e qui non c'è nessuno a farlo.",
		"Niente ovazioni, nel mestiere delle armi. Solo un cenno da chi combatte. Qui nessuno, quindi ne faccio a meno.",
		"Niente applausi in questo mestiere. Solo un cenno, e qui non c'è nessuno.",
	},
	["cls.warrior.victory.w31.rival.003"] = {
		"Non c'è nessun altro a dirlo, quindi: lavoro discreto. Non ottimo. Discreto.",
		"Voto onesto, per quello. Sono {g:un giudice severo|una giudice severa}, e non ce ne sono altri.",
	},
	["cls.warrior.victory.w31.rival.004"] = {
		"I migliori combattenti che ho visto l'avrebbero fatto con metà dei passi. Ho smesso di invidiarli e ho cominciato a copiarli.",
		"Qualcuno più bravo avrebbe fatto meno passi. Glieli ruberò.",
	},
	["cls.warrior.victory.w31.rival.005"] = {
		"Combattere senza nessuno alle spalle da difendere è più semplice. Anche più noioso, ma non lo direi a un guaritore.",
		"Da {g:solo|sola} c'è solo me da tenere in vita. Conti più facili, e più freddi.",
		"Nessuno da difendere tranne me. Più semplice. Più solitario.",
	},
	["cls.warrior.victory.w31.rival.006"] = {
		"Un mago l'avrebbe chiusa da venti passi. A me sono serviti tutti, ma da vicino.",
		"Da lontano è lavoro da mago. Da vicino, è il mio. So quale preferirei raccontare in taverna.",
		"Un mago lo fa da lontano. Io da vicino. Ognuno il suo mestiere.",
	},
	["cls.warrior.victory.w31.rival.007"] = {
		"Un ladro sarebbe già sparito, un cacciatore a grattare le orecchie alla sua bestia. Io resto qui con l'acciaio in mano, come fanno sempre i guerrieri.",
		"Gli altri mestieri, dopo, hanno qualcosa da fare. Il mio ha lo stare lì.",
	},
	["cls.warrior.victory.w31.rival.008"] = {
		"Tengo in testa un rivale senza volto, un po' più bravo di me. Stavolta il rivale ha perso un passo.",
		"Il guerriero che inseguo non esiste. Eppure l'ho appena avvicinato.",
	},
	["cls.warrior.victory.w31.rival.009"] = {
		"Qualunque guerriero avesse guardato avrebbe da ridire. E io avrei da ridire su di lui.",
		"Se un altro combattente avesse visto, avrebbe storto il naso per i piedi. E io per i suoi.",
		"Qualunque guerriero troverebbe da ridire. Io di più sul suo.",
	},
	["cls.warrior.victory.w31.rival.010"] = {
		"si porta due dita alla fronte verso nessuno in particolare, un'abitudine da combattenti che resta anche da soli.",
		"fa un piccolo cenno allo spazio vuoto intorno, come se lì ci fosse un compagno d'allenamento a dichiarare il punto.",
		"saluta con due dita lo spazio vuoto intorno, per abitudine.",
	},
	["cls.warrior.victory.w31.rival.011"] = {
		"La gente dei campi d'allenamento le darebbe un voto basso. Danno voti bassi a tutto. È così che riconosci i guerrieri.",
		"Qualunque cortile pieno di guerrieri la giudicherebbe duramente. È l'unico modo che conoscono di giudicare.",
		"I guerrieri giudicano duro. A questa darei una sufficienza stentata.",
	},
	["cls.warrior.victory.w31.rival.012"] = {
		"Nessuno a cui passare il merito, quindi me lo tengo. Per questa volta.",
		"Tutto il merito, e nessuno con cui dividerlo. Me la caverò.",
	},
	["cls.warrior.victory.w31.rival.013"] = {
		"Ogni guerriero impara la stessa manciata di mosse. Di proprio c'è solo l'ordine in cui ciascuno le mette. Il mio ha retto.",
		"Le stesse lezioni di ogni combattente, nel mio ordine. Ha funzionato.",
	},
	["cls.warrior.victory.w31.rival.014"] = {
		"Qualunque mercenario dica che l'avrebbe fatto meglio. Che venga a farmelo vedere.",
		"Qualcuno dirà che avrebbe fatto di meglio. Portatelo qui.",
	},
	["cls.warrior.victory.w31.rival.015"] = {
		"si volta a metà come per scambiare un'occhiata con un compagno, poi ricorda che non c'è nessuno, e alza le spalle.",
		"guarda di lato cercando la reazione di un compagno e trova solo aria vuota.",
	},
	["cls.warrior.victory.w31.rival.016"] = {
		"Il mestiere non ha gradi che contino. Solo chi è in piedi alla fine, e cosa ha imparato per arrivarci.",
		"I titoli sono per altri mestieri. Il nostro chiede solo chi si è rialzato.",
	},
	["cls.warrior.victory.w31.rival.017"] = {
		"Nel caso qualcuno tenga il conto tra i guerrieri, segnatemene un'altra.",
		"Segnatela sulla lavagna dei guerrieri, ovunque sia. Un'altra per me.",
	},
	["cls.warrior.victory.w31.rival.018"] = {
		"Chissà dove, un paladino racconta a tutti che il suo scontro era benedetto. Il mio era solo chiassoso.",
		"Altri combattenti chiamano giuste le loro vittorie. Io chiamo la mia finita, e dolorante.",
		"Un paladino la direbbe benedetta. Io la dico rumorosa.",
	},
	["cls.warrior.victory.w31.rival.019"] = {
		"I cacciatori, dopo, hanno una bestia con cui parlare. Io ho l'arma, e non risponde mai.",
		"Nessun compagno a cui voltarsi. L'arma, almeno, sa ascoltare.",
	},
	["cls.warrior.victory.w31.rival.020"] = {
		"Qualunque combattente degno del nome la chiamerebbe una vittoria leale. È l'unico tribunale a cui rispondo.",
		"Leale, a misura di guerriero. Nessun'altra misura mi interessa.",
	},
	["cls.warrior.victory.w31.rival.021"] = {
		"Combatto meglio da {g:solo|sola} o in compagnia? Dipende a chi lo chiedo, e lo chiedo sempre e solo a me.",
		"Meglio da {g:solo|sola}? Meglio con altri? Sosterrò entrambe le cose, discutendo con me, per tutta la strada.",
		"Meglio da soli o in compagnia? Ne discuto con me, e perdo sempre.",
	},
	["cls.warrior.victory.w31.rival.022"] = {
		"si raddrizza come se un rivale stesse guardando da qualche parte, e apre le spalle per lui.",
		"alza il mento davanti a un pubblico di nessuno, per orgoglio di mestiere.",
		"si erge per un rivale che non c'è.",
	},
	["cls.warrior.victory.w31.rival.023"] = {
		"Ogni guerriero che ho visto cadere era più bravo di qualcuno ancora in piedi. Il mestiere non è giusto, solo onesto.",
		"Combattenti migliori di me hanno perso contro meno. Non lo dimentico, nemmeno quando vinco.",
		"Gente più brava di me ha perso contro meno. Non lo scordo.",
	},
	["cls.warrior.victory.w31.rival.024"] = {
		"Raccontatelo agli altri guerrieri, eh? Ah. Non c'è nessuno. Lasciamo stare.",
		"Qualcuno spargerà la voce. Chiunque. No? Lo farò io, a gran voce, più tardi.",
	},
	["cls.warrior.victory.w31.rival.025"] = {
		"Lok'tar ogar. La prima parola si è avverata. La seconda può aspettare.",
		"Lok'tar. Vittoria, dunque. L'altra metà del grido mi resta in gola, per ora.",
	},
	["cls.warrior.victory.w31.rival.026"] = {
		"si batte due volte il pugno sul petto, come i grunt di Orgrimmar salutano uno scontro vinto.",
		"si colpisce due volte il petto col pugno: saluto da grunt.",
	},
	["cls.warrior.victory.w31.rival.027"] = {
		"I loa guardano, amico. Spero che lo spettacolo gli sia piaciuto.",
		"Chissà dove un loa se la ride. Bene. A loro piace quando è un macello.",
	},
	["cls.warrior.victory.w31.rival.028"] = {
		"Cairne chiede ai suoi guerrieri l'onore prima della vittoria. Credo di avergli portato entrambe, più o meno.",
		"Prima l'onore, poi la vittoria: l'ordine di Cairne. L'ho rispettato.",
	},
	["cls.warrior.victory.w31.rival.029"] = {
		"Vittoria per Sylvanas. E un poco, pochissimo, per me.",
		"Per la Dama Oscura. Quel che avanza me lo tengo.",
	},
	["cls.warrior.victory.w31.rival.030"] = {
		"batte due volte l'arma contro il guanto, come nelle caserme di Stormwind si segna uno scontro chiuso.",
		"batte due volte acciaio su acciaio, un'abitudine da fante delle caserme.",
	},
	["cls.warrior.victory.w31.rival.031"] = {
		"Questa è da raccontare ai tavoli di Ironforge. Mi toccherà pagare il giro per farlo.",
		"Una storia per la taverna, questa. La birra la paga qualcun altro.",
	},
	["cls.warrior.victory.w31.rival.032"] = {
		"I meccanici gnomi dicono che ogni successo è solo un fallimento a cui è finito il tempo. Mi prendo la chiusura anticipata.",
		"I meccanici di Ironforge vorrebbero un resoconto completo. In breve: ha funzionato, niente è esploso, quasi.",
		"I meccanici vorrebbero un resoconto. In breve: ha funzionato.",
	},
	["cls.warrior.victory.w31.rival.033"] = {
		"Elune-adore. Piano, come le Sentinelle chiudono un turno di guardia.",
		"Ishnu-alah. Di nuovo pace, finché dura.",
	},
	["cls.warrior.victory.w31.spent.001"] = {
		"Il tremito aspetta che provi a fare qualcosa di piccolo, tipo togliere un tappo. Allora le mani si ricordano tutto.",
		"Per combattere andavano bene. Sono i lavoretti di dopo che il tremore rovina.",
		"Ferme per tutta la lotta, e adesso non riesco a infilare una cinghia nel suo passante.",
	},
	["cls.warrior.victory.w31.spent.002"] = {
		"lascia il laccio a metà e aspetta che le mani smettano di tremare.",
		"sbaglia due volte un nodo semplice, poi tiene le mani tese e aperte, in attesa che il tremito passi.",
	},
	["cls.warrior.victory.w31.spent.003"] = {
		"Ah. Senti che voce tremolante. Adesso, mica durante. Adesso.",
		"Un muscolo del polpaccio ha cominciato a saltare. Per tutta la lotta è stato zitto zitto.",
	},
	["cls.warrior.victory.w31.spent.004"] = {
		"Il corpo sapeva quanto ci era andato vicino prima di me. Il tremito è questo: la notizia che arriva in ritardo.",
		"Le mani scoprono solo adesso quanto ci sono andate vicino.",
		"Il tremore è il corpo che legge il rapporto che io ho saltato.",
	},
	["cls.warrior.victory.w31.spent.005"] = {
		"si raddrizza a poco a poco dalla posizione larga, con le gambe restie a credere di potersi richiudere.",
		"riavvicina i piedi, e ci mette più del dovuto.",
	},
	["cls.warrior.victory.w31.spent.006"] = {
		"Qualcosa mi ha preso di lato alla testa. Adesso tutto quello che sento ha dietro un campanellino.",
		"Le orecchie fischiano. Saprò quanto era forte la botta quando smetteranno.",
	},
	["cls.warrior.victory.w31.spent.007"] = {
		"Orecchie, tornate qui. È finita: potete smettere di starla a sentire.",
		"Nell'orecchio sinistro c'è un ronzio che prima non c'era. Lo chiamerò ricordino.",
		"Parla più forte, mondo. Un orecchio è ancora là, nella lotta.",
	},
	["cls.warrior.victory.w31.spent.008"] = {
		"Prima il fischio, poi i miei stivali, poi i piccoli rumori di dovunque mi trovi. Il mondo che torna nell'ordine giusto.",
		"Il suono torna a pezzi. Prima gli stivali. Il resto quando vuole.",
	},
	["cls.warrior.victory.w31.spent.009"] = {
		"sbatte forte le palpebre, due volte, per togliersi qualcosa da un occhio, e solo allora si guarda intorno davvero.",
		"si toglie un granello dall'angolo dell'occhio con il dorso del polso.",
	},
	["cls.warrior.victory.w31.spent.010"] = {
		"Mi è scappato un morso alla guancia, là in mezzo. Fra tutte le ferite, proprio questa.",
		"Morso alla lingua, e me lo sono dato io. Il nemico non arrivava così vicino.",
	},
	["cls.warrior.victory.w31.spent.011"] = {
		"Caviglie, ginocchia, fianchi, schiena, collo. Risalgo la lista come un furiere, e rispondono tutti presente.",
		"Appello, dai piedi in su. Nessun assente. Qualche ritardatario.",
	},
	["cls.warrior.victory.w31.spent.012"] = {
		"piega la testa da un lato finché nel collo qualcosa non fa uno scatto sordo, poi dall'altro.",
		"ruota piano il collo, in ascolto dell'unica giuntura che protesta sempre.",
		"allunga il collo a destra e a sinistra, per vedere fin dove arriva.",
	},
	["cls.warrior.victory.w31.spent.013"] = {
		"Adesso ogni vecchia ferita ha qualcosa da dire, dopo una lotta. Quella sul fianco è sempre la più chiacchierona.",
		"Anni di mestiere, e le vecchie cicatrici contano le nuove.",
	},
	["cls.warrior.victory.w31.spent.014"] = {
		"Un tempo dopo una lotta saltavo su. Adesso mi dispiego a rate, come un tavolino da campo.",
		"Combattere va bene. È raddrizzarmi, dopo, che negli anni s'è fatto difficile.",
		"In piedi, in tre movimenti. Una volta ne bastava uno.",
	},
	["cls.warrior.victory.w31.spent.015"] = {
		"Nella lotta ho l'età che serve alla lotta. Dopo, la mia età vera mi raggiunge e mi si siede accanto.",
		"La lotta non ha età. Il minuto dopo, sì.",
	},
	["cls.warrior.victory.w31.spent.016"] = {
		"si preme un pugno sulle reni e ci si appoggia contro, come fanno i vecchi soldati.",
		"affonda due nocche alla base della schiena, paziente con un vecchio dolore.",
	},
	["cls.warrior.victory.w31.spent.017"] = {
		"Un taglio fresco sull'avambraccio. Tra un mese sarà una riga pallida, e non ricorderò quale lotta me l'ha dato.",
		"Questo lascerà il segno. Si capisce da come brucia.",
	},
	["cls.warrior.victory.w31.spent.018"] = {
		"Una nuova per la collezione. Non il mio lavoro migliore, ma promette bene.",
		"Un taglio sulle nocche. Quelli non fanno mai una figura eroica, comunque li racconti.",
		"Ecco una cicatrice in arrivo. Bruttina. Me la tengo.",
	},
	["cls.warrior.victory.w31.spent.019"] = {
		"Strano come le vecchie cicatrici prudano dopo una lotta dura, come se volessero sapere com'è andata.",
		"Dopo, ogni cicatrice che ho si sveglia e prude. Gelosia, forse.",
	},
	["cls.warrior.victory.w31.spent.020"] = {
		"abbassa lo sguardo su una mano ancora piegata sulla forma dell'impugnatura, anche se l'impugnatura non c'è più.",
		"flette una mano che resta mezza chiusa, sagomata su un manico che non c'è.",
	},
	["cls.warrior.victory.w31.spent.021"] = {
		"La fasciatura mi si è stampata nel palmo, un reticolo preciso. La mano ha letto l'impugnatura per tutta la lotta.",
		"Nel palmo c'è il disegno dell'impugnatura. Sparirà presto.",
	},
	["cls.warrior.victory.w31.spent.022"] = {
		"Pelle scorticata, proprio dove il pollice incontra l'impugnatura. Non è opera del nemico. È opera mia.",
		"Pollice scorticato. La ferita più fedele che ci sia: viene solo dal mio lavoro.",
	},
	["cls.warrior.victory.w31.spent.023"] = {
		"scuote una mano in cui le due dita più piccole si sono intorpidite, e le guarda storto finché non tornano a formicolare.",
		"si pizzica il polpastrello intorpidito, in attesa che torni a sentire.",
	},
	["cls.warrior.victory.w31.spent.024"] = {
		"Gola come cuoio vecchio. Prima l'acqua; tutto il resto può fare la fila.",
		"Darei tutta la vittoria per un sorso d'acqua, adesso.",
		"Sete. L'ultimo scherzo della lotta, e il più meschino.",
	},
	["cls.warrior.victory.w31.spent.025"] = {
		"Combattere mi mette sempre fame. Bisognerebbe rimediare, e so anche come.",
		"Lo stomaco chiede dov'è il cibo. È stato coraggioso, poco fa: pensa di essersi guadagnato un pasto.",
	},
	["cls.warrior.victory.w31.spent.026"] = {
		"Ho la gola a pezzi. Devo aver ruggito per tutto il tempo senza mai sentirmi.",
		"Voce rauca. Non ricordo di aver urlato, ma la gola sì.",
	},
	["cls.warrior.victory.w31.spent.027"] = {
		"si schiarisce la gola, prova una parola, e si accontenta di un grugnito.",
		"tossisce una volta nel pugno, come per scoprire se la voce funziona ancora.",
	},
	["cls.warrior.victory.w31.spent.028"] = {
		"Quel taglio non l'ho sentito arrivare. Chissà cos'altro non ho sentito.",
		"Uno squarcio che non avevo notato. La lotta mi nasconde le cose, e le trovo dopo, come sassolini nello stivale.",
	},
	["cls.warrior.victory.w31.spent.029"] = {
		"si tocca l'attaccatura dei capelli, si guarda i polpastrelli, e se li pulisce sulla manica senza dire nulla.",
		"si passa una mano sulla testa e controlla il palmo: niente. Basta così.",
	},
	["cls.warrior.victory.w31.spent.030"] = {
		"Le braccia rispondono. Le gambe pure. La testa è dritta, più o meno. Basta per camminare.",
		"Tutto si piega dove deve e da nessun'altra parte. Mi va bene.",
	},
	["cls.warrior.victory.w31.spent.031"] = {
		"Restare fermi è l'errore. Se glielo permetto, la rigidità fa presa come la malta.",
		"Continua a muoverti. Fermati adesso e ogni giuntura si incolla.",
		"Smaltiscila camminando finché è ancora morbida. Tra un po' sarà pietra.",
	},
	["cls.warrior.victory.w31.spent.032"] = {
		"si rimette in cammino con i primi passi rigidi, e ritrova il ritmo della strada più o meno al decimo.",
		"riprende a camminare zoppicando un poco, e a forza di passi la zoppia se ne va.",
	},
	["cls.warrior.victory.w31.spent.033"] = {
		"Le gambe hanno lottato, ora devono anche camminare. Trovano che sia troppo.",
		"I piedi hanno fatto tutta la lotta e faranno tutto il cammino. Qualcuno dovrebbe dividere il lavoro con più giustizia.",
	},
	["cls.warrior.victory.w31.spent.034"] = {
		"Su. Cammina. Ti lamenterai dopo, con una sedia sotto.",
		"Piedi, siete stati magnifici. Adesso portatemi da qualche parte con un tetto.",
	},
	["cls.warrior.victory.w31.spent.035"] = {
		"preme le nocche spaccate di una mano contro il palmo dell'altra, come per tenerle chiuse.",
		"esamina una fila di nocche sbucciate e le piega, un dito rigido dopo l'altro.",
	},
	["cls.warrior.victory.w31.spent.036"] = {
		"Adesso la spalla scatta quando la alzo. Prima della lotta no. Preso nota.",
		"Qualcosa nella spalla scricchiola quando la sollevo. Scricchioli pure: intanto si solleva.",
	},
	["cls.warrior.victory.w31.spent.037"] = {
		"Il gomito si è piegato in un modo in cui i gomiti non si piegano. Ora è a posto, ma non ci parlo.",
		"Per un momento il gomito è andato dalla parte sbagliata. Almeno ha ritrovato la strada.",
		"Io e quel gomito dobbiamo chiarire dove deve stare.",
	},
	["cls.warrior.victory.w31.spent.038"] = {
		"Questo corpo è l'unico equipaggiamento che nessun fabbro può sostituirmi. Dovrei ricordarmelo più spesso.",
		"L'armatura si ricompra. I gomiti no.",
	},
	["cls.warrior.victory.w31.spent.039"] = {
		"osserva un avambraccio dove un livido sta già scurendo, come chi ci legge i prossimi giorni.",
		"tasta un livido gonfio sull'avambraccio e annuisce, come se se lo aspettasse.",
	},
	["cls.warrior.victory.w31.spent.040"] = {
		"Se mi siedo adesso, rialzarmi diventa una seconda lotta. Meglio appoggiarsi a qualcosa.",
		"Sedersi è una tentazione. È il rialzarsi, poi, che non mi convince.",
	},
	["cls.warrior.victory.w31.spent.041"] = {
		"Sentito? Era la schiena che si rimetteva in ordine.",
		"Ah, eccola. La spina dorsale è di nuovo in fila.",
		"Uno scrocchio, due scrocchi. La schiena riapre bottega.",
	},
	["cls.warrior.victory.w31.spent.042"] = {
		"si impone una postura dritta, spalle indietro, come se fosse l'ultimo esercizio della lotta.",
		"raddrizza le spalle, un'abitudine da soldato tenuta per nessuno.",
	},
	["cls.warrior.victory.w31.spent.043"] = {
		"In piedi, ed è il massimo che posso dire di questo corpo, adesso. Ci vorranno giorni prima che mi perdoni.",
		"Ogni dolore parla con la sua voce. Quasi un coro.",
		"Tanti dolori tutti insieme che nessuno riesce a farsi sentire.",
	},
	["cls.warrior.victory.w31.spent.044"] = {
		"scende su un ginocchio, non per salutare: semplicemente l'altro ginocchio aveva deciso per tutti e due.",
		"si cala su un ginocchio con gran cura, come si posa una cosa incrinata.",
	},
	["cls.warrior.victory.w31.spent.045"] = {
		"Un momento. Certe parti di me stanno ancora ricevendo la notizia.",
		"Vinto. Più tardi ricordami quali di questi buchi sono nuovi.",
	},
	["cls.warrior.victory.w31.spent.046"] = {
		"Tutti lodano la mano che regge l'arma. L'altra ha fatto metà del lavoro e non riceve un grazie.",
		"Anche la mano libera fa male quanto l'altra. Il merito non lo riceve mai.",
	},
	["cls.warrior.victory.w31.spent.047"] = {
		"I muscoli continuano a combattere un po' dopo che mi fermo: piccoli sussulti sotto la pelle. Colpi fantasma.",
		"Sotto la pelle qualcosa sussulta ancora, per finire una mossa già fatta.",
	},
	["cls.warrior.victory.w31.spent.048"] = {
		"Là dentro qualcuno mi ha pestato un piede. Forse io.",
		"Laggiù c'è un piede che vuole parlarmi. Lo ascolterò quando avrò tolto lo stivale.",
	},
	["cls.warrior.victory.w31.spent.049"] = {
		"Le piastre pesano sulle spalle e sui fianchi. Dopo una lotta saprei dirti dove si è appoggiato ogni chilo.",
		"Due solchi sulle clavicole, dalle piastre. Dureranno più della lotta.",
	},
	["cls.warrior.victory.w31.spent.050"] = {
		"Le spalle sono andate bene. Le braccia pure. Schiena, adesso puoi smettere di tenere il muso.",
		"Diamo merito a chi spetta: quella lotta l'hanno portata le gambe.",
	},
	["cls.warrior.victory.w31.spent.051"] = {
		"Provo a chiudere il pugno e ne ottengo due terzi. Il resto tornerà coi suoi tempi.",
		"Mezzo pugno. È tutto quello che la mano mi concede, per ora.",
		"Le dita si chiudono, piano, e si fermano prima del palmo.",
	},
	["cls.warrior.victory.w31.spent.052"] = {
		"Ci metto più di una volta a scendere da una lotta. Le braccia restano pronte molto dopo che la testa l'ha capito.",
		"Le braccia restano in guardia ben dopo la testa. Con gli anni, sempre peggio.",
	},
	["cls.warrior.victory.w31.spent.053"] = {
		"Le ossa giovani se ne fanno un baffo. Le mie hanno cominciato a collezionare ricordi.",
		"Ogni anno il corpo si prende la lotta un po' più sul personale.",
	},
	["cls.warrior.victory.w31.spent.054"] = {
		"si cala sulla cosa più vicina con la cura di chi sa esattamente quale giuntura protesterà.",
		"si siede in due tempi prudenti, il secondo più lento del primo.",
	},
	["cls.warrior.victory.w31.spent.055"] = {
		"Infilo le mani sotto le ascelle finché non si calmano. Nessuno ha bisogno di vederle ballare.",
		"Mani sotto le ascelle. Che tremino in privato.",
	},
	["cls.warrior.victory.w31.spent.056"] = {
		"si regge con una mano alla prima cosa solida mentre un tremito sottile scende lungo le gambe e se ne va dai talloni.",
		"resta immobile mentre un tremito percorre le gambe e se ne va.",
	},
	["cls.warrior.victory.w31.spent.057"] = {
		"E adesso, naturalmente, un prurito proprio in mezzo alle scapole, sotto tutto quanto. Nessun nemico al mondo è peggio.",
		"Un prurito sotto l'armatura, fuori portata. Si rivela il vero nemico.",
		"Sopravvivere alla lotta, e farsi battere da un prurito.",
	},
	["cls.warrior.victory.w31.spent.058"] = {
		"Ho tutto storto addosso: armatura, cintura, naso. Raddrizzo quel che posso.",
		"La cintura è girata al contrario e non ho idea di come. Le lotte sono un mistero.",
	},
	["cls.warrior.victory.w31.spent.059"] = {
		"Silenzio. Il cuoio che cigola, e un dolore sordo che tiene il tempo.",
		"Non si sente niente, solo le mie cinghie che scricchiolano. Per quelli come me, la pace ha questo suono.",
	},
	["cls.warrior.victory.w31.spent.060"] = {
		"Ahi. Ecco. L'ho detto, ora è detto, e nessuno ne parli più.",
		"Ahi. Una volta sola, per la cronaca. Ora torno a fare impressione.",
	},
	["cls.warrior.victory.w31.spent.061"] = {
		"Lividi sì, ossa rotte no. Nel mio mestiere è una paga onesta.",
		"Ammaccature, graffi, e il resto tutto al suo posto. Firmo.",
	},
	["cls.warrior.victory.w31.spent.062"] = {
		"Fammi dare un'occhiata. Mh. Ho visto di peggio allo specchio.",
		"Un'occhiata veloce. Non manca niente che io noti.",
	},
	["cls.warrior.victory.w31.spent.063"] = {
		"Il naso è dove l'avevo lasciato? Mi sembra un po' più a sinistra.",
		"Qualcosa mi ha preso sul naso. C'è ancora. Polemico, ma c'è.",
	},
	["cls.warrior.victory.w31.spent.064"] = {
		"Questa la sentirò per giorni. Bene. Da qualche parte deve restare scritta.",
		"Il corpo tiene l'archivio. Me ne parlerà per un po'.",
	},
	["cls.warrior.victory.w31.spent.065"] = {
		"Si irrigidisce tutto. Chiamate un fabbro: ho bisogno d'olio.",
		"Io scricchiolo, l'armatura scricchiola. Una bella coppia.",
	},
	["cls.warrior.victory.w31.spent.066"] = {
		"Piano, adesso. Braccia giù. Lascia che il corpo capisca che è finita.",
		"Giù, spalle. Adesso potete scendere.",
	},
	["cls.warrior.victory.w31.verdict.001"] = {
		"Strano. Il punto dove è successo mi spaventa più adesso di quando ci stavo sopra.",
		"La paura aspetta che io abbia tempo per lei. A modo suo, è educata.",
	},
	["cls.warrior.victory.w31.verdict.002"] = {
		"Nel mezzo non è coraggioso nessuno. Nel mezzo si ha da fare. Coraggio è una parola per dopo.",
		"Coraggio? Avevo da fare. La parola la scelgano gli altri, poi.",
	},
	["cls.warrior.victory.w31.verdict.003"] = {
		"Il coraggio è un'abitudine come un'altra. Lo fai abbastanza spesso e smette di chiedere il permesso.",
		"Non ho mai deciso di restare. Restare è solo ciò che fanno i piedi.",
	},
	["cls.warrior.victory.w31.verdict.004"] = {
		"Ho avuto paura esattamente finché le mani non avevano niente da fare. Poi hanno avuto qualcosa.",
		"Nei vuoti ci abita la paura. Riempili di lavoro e non sa dove mettersi.",
	},
	["cls.warrior.victory.w31.verdict.005"] = {
		"lancia un'occhiata alle spalle, verso il nulla, come chi controlla una porta già sprangata.",
		"si guarda alle spalle, non trova nessuno, e controlla di nuovo per scrupolo.",
	},
	["cls.warrior.victory.w31.verdict.006"] = {
		"La testa ripassa il momento brutto, piano, come se la prima volta le fosse sfuggito qualcosa.",
		"C'è sempre un secondo che continuerò a rivedere. Stavolta è quello in cui ho quasi perso l'appoggio.",
		"La mente torna e ritorna sul pezzo peggiore. Lasciala fare: impara così.",
	},
	["cls.warrior.victory.w31.verdict.007"] = {
		"Paura? Certo. Paura, e però qui. È questo il mestiere.",
		"Ho avuto paura tutto il tempo. L'ho fatto comunque. Il coraggio non è mai stato altro.",
	},
	["cls.warrior.victory.w31.verdict.008"] = {
		"La paura è tornata dove aspetta tra uno scontro e l'altro. Ormai ne conosco l'indirizzo.",
		"Eccola che se ne va, la paura, fino alla prossima volta che servirà. Fedele.",
	},
	["cls.warrior.victory.w31.verdict.009"] = {
		"Il momento peggiore non è stato il colpo più duro. È stato quel mezzo secondo in cui non sapevo dov'era.",
		"Mi ha spaventato perderlo di vista, non la sua forza. Da archiviare.",
	},
	["cls.warrior.victory.w31.verdict.010"] = {
		"Non vinco perché non ho paura. Vinco perché ho fatto tanta pratica ad avere paura restando in piedi.",
		"Paura e gambe salde. Con abbastanza pratica, smettono di litigare.",
	},
	["cls.warrior.victory.w31.verdict.011"] = {
		"Il cuore sta ancora correndo uno scontro finito. Lascia che completi il giro.",
		"Il cuore non ha ancora saputo che è finita. Gli arriverà la notizia.",
	},
	["cls.warrior.victory.w31.verdict.012"] = {
		"Piano. È finita. Non c'è più niente a cui stare pronti.",
		"Riposo. Non arriva altro. Credo.",
	},
	["cls.warrior.victory.w31.verdict.013"] = {
		"Calma. È finita, posso smettere di avere coraggio.",
		"Finita. Posso mettere giù la faccia coraggiosa per un po'.",
	},
	["cls.warrior.victory.w31.verdict.014"] = {
		"Se ne ho avuto paura? Sì. Sarebbe da sciocchi non averne.",
		"Paura? Sì. Solo uno sciocco non ne avrebbe avuta, e gli sciocchi non durano.",
	},
	["cls.warrior.victory.w31.verdict.015"] = {
		"Ho finito di avere paura. Per il momento.",
		"La paura ha avuto il suo turno. Adesso tocca a me, e io mi siedo.",
	},
	["cls.warrior.victory.w31.verdict.016"] = {
		"Voleva continuare a vivere quanto me. Il desiderio è toccato a uno solo dei due.",
		"Volevamo entrambi la stessa cosa. Lo scontro ha deciso chi poteva tenersela.",
	},
	["cls.warrior.victory.w31.verdict.017"] = {
		"È lavoro. Me lo ripeto, e quasi sempre è perfino vero.",
		"Un lavoro. A dirlo chiaro pesa meno. Quasi sempre.",
	},
	["cls.warrior.victory.w31.verdict.018"] = {
		"Il piacere sta nel farlo bene, non nella fine. Le due cose le tengo separate apposta, e mi costa fatica.",
		"Il mestiere posso anche amarlo. Il resto, lo porto e basta.",
	},
	["cls.warrior.victory.w31.verdict.019"] = {
		"Il mestiere mi chiede di finire ciò che comincio. Non mi ha mai chiesto di non sentire niente.",
		"Chiudi il lavoro, dice il mestiere. Non ha detto di chiudere anche il resto.",
	},
	["cls.warrior.victory.w31.verdict.020"] = {
		"resta sopra la fine di tutto un momento più del necessario, poi si volta verso la cosa successiva.",
		"indugia un istante oltre la fine, senza dire niente, prima di riprendere.",
	},
	["cls.warrior.victory.w31.verdict.021"] = {
		"Non tengo il conto. Il conto lo trasforma in un gioco, e non lo è.",
		"C'è chi conta. Io no. I numeri lo rendono troppo leggero.",
	},
	["cls.warrior.victory.w31.verdict.022"] = {
		"Qualcuno doveva farlo. Meglio uno a cui importa.",
		"Andava fatto. Meglio da chi lo sente ancora.",
	},
	["cls.warrior.victory.w31.verdict.023"] = {
		"Ormai sono tante le fini passate per le mie mani. Non ne so il numero e ho deciso di non impararlo.",
		"Ormai ho smesso di chiedermi se diventa più leggero. Pesava di più la domanda.",
	},
	["cls.warrior.victory.w31.verdict.024"] = {
		"Aveva mani e voce, e da qualche parte una ragione. È questa la parte che mi porto via.",
		"Una persona, con le sue ragioni. Non farò finta di no.",
	},
	["cls.warrior.victory.w31.verdict.025"] = {
		"Faceva solo quello che fa la sua specie. Anch'io.",
		"Lui seguiva la sua natura, io il mio mestiere. Nessun malvagio, in questo.",
	},
	["cls.warrior.victory.w31.verdict.026"] = {
		"Mettere fine a qualcosa che era già finito. Il mestiere ha angoli strani.",
		"Difficile dire cosa gli ho tolto. Non una vita, esattamente.",
	},
	["cls.warrior.victory.w31.verdict.027"] = {
		"per un po' non dice niente, la mascella che lavora, come chi mastica qualcosa che non va giù.",
		"tace un momento, e qualunque cosa attraversi quello sguardo resta lì.",
	},
	["cls.warrior.victory.w31.verdict.028"] = {
		"mormora qualche parola troppo bassa per arrivare lontano, di quelle che un soldato dice senza aspettarsi risposta.",
		"dice qualcosa di breve e sommesso, per nessuno di quelli rimasti in piedi.",
	},
	["cls.warrior.victory.w31.verdict.029"] = {
		"Né orgoglio né rimorso. Solo fatto.",
		"Né gioia né pentimento. Finito, e basta.",
		"Nessun canto, nessun rimpianto. Solo la cosa successiva.",
	},
	["cls.warrior.victory.w31.verdict.030"] = {
		"Ci penserò dopo. Non adesso. Dopo.",
		"Mettilo via. Lo guarderai quando ci sarà tempo.",
	},
	["cls.warrior.victory.w31.verdict.031"] = {
		"Soddisfazione? Un po'. Un po' è la misura giusta.",
		"Mi concedo un po' di soddisfazione. Un ditale. Di più traboccherebbe.",
	},
	["cls.warrior.victory.w31.verdict.032"] = {
		"si concede un solo cenno breve del capo, e non un secondo.",
		"fa un unico, piccolo cenno, come chi approva un lavoro ben fatto, e si ferma lì.",
	},
	["cls.warrior.victory.w31.verdict.033"] = {
		"L'orgoglio va bene in moneta spicciola. Spendilo in grande, e il prossimo scontro si riprende il resto.",
		"Orgoglio? Chiedimelo dopo il prossimo. Hanno il vizio di correggere i conti.",
	},
	["cls.warrior.victory.w31.verdict.034"] = {
		"Se nessuno l'ha visto, meglio. L'orgoglio cresce più in fretta col pubblico.",
		"Meglio senza spettatori. Senza testimoni una vittoria resta della taglia giusta.",
	},
	["cls.warrior.victory.w31.verdict.035"] = {
		"Il buon lavoro si fa, non si indossa.",
		"Fatto bene. Basta così. Non serve appendermelo al collo.",
	},
	["cls.warrior.victory.w31.verdict.036"] = {
		"Niente regalato. È l'unico tipo di vittoria di cui mi fido.",
		"Guadagnata fino all'ultimo pezzo. Quelle a buon mercato insegnano solo la distrazione.",
	},
	["cls.warrior.victory.w31.verdict.037"] = {
		"si concede l'ombra di un sorriso, poi lo ripone come una cosa presa in prestito.",
		"sorride, per un attimo, e sembra ripensarci.",
	},
	["cls.warrior.victory.w31.verdict.038"] = {
		"Meglio fortuna che bravura. Per questa ci sono volute tutte e due.",
		"Un po' di abilità, un po' di fortuna. Non litigherò sulle quote.",
	},
	["cls.warrior.victory.w31.verdict.039"] = {
		"Nella mia testa un istruttore annuisce. Non sorride: gli istruttori non sorridono. Annuisce.",
		"Sento in testa il silenzio di un istruttore. Da loro, il silenzio è una lode.",
	},
	["cls.warrior.victory.w31.verdict.040"] = {
		"Le voci degli istruttori arrivano nel silenzio, mai durante. Furbi: durante non ascolterei.",
		"La predica parte a cose finite. Gli istruttori in testa sanno quando parlare.",
	},
	["cls.warrior.victory.w31.verdict.041"] = {
		"Tutti gli istruttori fanno la stessa faccia quando fai la cosa giusta: come se se lo aspettassero, e anche qualcosa di più.",
		"Fai la cosa giusta e un istruttore sembra deluso: una cosa in meno da urlare.",
	},
	["cls.warrior.victory.w31.verdict.042"] = {
		"Guardia bassa, passi corti, chiudere il movimento. Avevano ragione, gli istruttori. Odiosamente ragione.",
		"Avevano ragione gli istruttori. Detesto quando hanno ragione.",
	},
	["cls.warrior.victory.w31.verdict.043"] = {
		"alza gli occhi al cielo per qualcosa che sente solo {g:lui|lei}, forse la voce ricordata di un istruttore.",
		"borbotta 'sì, sì, lo so' a nessuno in particolare.",
	},
	["cls.warrior.victory.w31.verdict.044"] = {
		"si mormora una breve correzione, di quelle che gli istruttori abbaiano in cortile.",
		"corregge la presa con uno strappo impaziente, come chi è stato ripreso.",
	},
	["cls.warrior.victory.w31.verdict.045"] = {
		"Non ho deciso io di scansarmi. L'hanno deciso i piedi, come facevano in cortile fino ad annoiarsi.",
		"Il passo prima del pensiero. L'esercizio è il corpo che risponde per primo.",
	},
	["cls.warrior.victory.w31.verdict.046"] = {
		"Quella torsione del polso: non l'ho imparata io. L'ha imparata il polso.",
		"Metà di quello che ho appena fatto non saprei spiegarla a nessuno. È proprio lo scopo dell'esercizio.",
	},
	["cls.warrior.victory.w31.verdict.047"] = {
		"ripete nell'aria vuota un piccolo movimento del polso, piano, come chi confronta una lezione con quanto appena successo.",
		"ripercorre nell'aria l'ultimo scambio a mano vuota, a metà velocità.",
	},
	["cls.warrior.victory.w31.verdict.048"] = {
		"La guardia è tornata su prima che ci pensassi. L'unica amica che non ha bisogno di promemoria.",
		"Guardia di nuovo su senza che lo chiedessi. L'esercizio è un servo fedele.",
	},
	["cls.warrior.victory.w31.verdict.049"] = {
		"torna in guardia senza accorgersene, poi deve ricordarsi di abbassarla.",
		"si rimette in guardia per pura abitudine, se ne accorge, e scioglie la posizione scuotendo la testa.",
	},
	["cls.warrior.victory.w31.verdict.050"] = {
		"Ho abbassato la guardia dopo il terzo scambio. L'ho visto, l'ho passata liscia. Due volte non succede.",
		"Guardia pigra, là in mezzo. Annotato. Se non la correggo, la pagherò.",
	},
	["cls.warrior.victory.w31.verdict.051"] = {
		"Gli ho lasciato dettare il ritmo troppo a lungo. La prossima volta il ritmo è mio dal primo istante.",
		"Ritmo suo, io dietro, e ho vinto. Così sopravvivono le cattive abitudini.",
	},
	["cls.warrior.victory.w31.verdict.052"] = {
		"aggrotta la fronte guardandosi i piedi, li sposta di mezzo passo e annuisce, come chi corregge un verbale.",
		"guarda dove aveva piantato i piedi e ne sposta uno, con aria assorta.",
	},
	["cls.warrior.victory.w31.verdict.053"] = {
		"La vittoria va nello zaino. L'errore va dove lo guarderò davvero.",
		"La vittoria me la tengo per la strada, l'errore per il cortile.",
	},
	["cls.warrior.victory.w31.verdict.054"] = {
		"Troppo largo sul secondo passo. L'ho sentito mentre lo facevo.",
		"Una volta ho allungato troppo. Mi è andata bene. La fortuna non è una tecnica.",
	},
	["cls.warrior.victory.w31.verdict.055"] = {
		"conta qualcosa sulle dita, muovendo le labbra, come chi fa il conto degli errori dopo un esercizio.",
		"borbotta tra sé un breve elenco, piegando un dito per ogni voce.",
	},
	["cls.warrior.victory.w31.verdict.056"] = {
		"Più calma, la prossima volta. Velocità e sciatteria: mi è servita solo la prima.",
		"Troppa fretta. Ho vinto comunque. La prossima, più calma.",
	},
	["cls.warrior.victory.w31.verdict.057"] = {
		"Ogni scontro mi mostra una piccola cosa. Stavolta: guardo cosa mi agita davanti, non dove va il suo peso.",
		"Lezione del momento: guarda il peso, non l'arma.",
	},
	["cls.warrior.victory.w31.verdict.058"] = {
		"Vinto. Adesso la domanda onesta: ho vinto io, o ha perso lui? Solo una delle due insegna qualcosa.",
		"L'ho vinta io, o l'ha persa lui? Vale la pena di saperlo.",
	},
	["cls.warrior.victory.w31.verdict.059"] = {
		"Ho imparato qualcosa. Non so ancora cosa. Verrà a galla.",
		"C'era una lezione, lì dentro. La troverò con calma.",
	},
	["cls.warrior.victory.w31.verdict.060"] = {
		"Buona lezione. Maestro severo.",
		"Maestro duro, quello. Ho prestato attenzione.",
	},
	["cls.warrior.victory.w31.verdict.061"] = {
		"si batte due dita sulla tempia, come chi archivia qualcosa.",
		"si porta una nocca alla fronte, il gesto di chi prende un appunto.",
	},
	["cls.warrior.victory.w31.verdict.062"] = {
		"fa una smorfia, non di dolore ma per qualcosa ricordato dal mezzo dello scontro.",
		"trasale per un ricordo di pochi secondi fa.",
	},
	["cls.warrior.victory.w31.verdict.063"] = {
		"scuote le braccia e subito si mette a studiare il terreno dove hanno lavorato i piedi.",
		"ripassa il punto dove lo scontro è girato, a occhi bassi, come una pagina.",
	},
	["cls.warrior.victory.w31.verdict.064"] = {
		"scuote piano la testa verso il nulla, come si fa dopo averla scampata per un soffio in strada.",
		"scuote appena la testa, con un mezzo sorriso, come a una battuta su di sé.",
	},
	["cls.warrior.victory.w31.verdict.065"] = {
		"emette un suono lungo e basso che non è proprio una parola né proprio una risata.",
		"fa una breve risata secca, per niente, poi tace.",
	},
	["cls.warrior.victory.w31.verdict.066"] = {
		"Per un attimo, dopo, il silenzio fa rumore. Poi è solo silenzio.",
		"Per qualche secondo il silenzio rimbomba. Poi si posa e torna normale.",
	},
	["cls.warrior.victory.w31.verdict.067"] = {
		"ascolta il silenzio improvviso come si ascolta un passo sulle scale.",
		"piega la testa verso il silenzio, come se qualcuno avesse appena fatto una domanda.",
	},
	["cls.warrior.victory.w31.verdict.068"] = {
		"Tutto quel fracasso, e adesso solo un tintinnio leggero, come una campana lasciata a finire da sola.",
		"Il silenzio torna a pezzi. Prima il ronzio, poi niente.",
	},
	["cls.warrior.victory.w31.verdict.069"] = {
		"lascia che il silenzio si posi intorno senza muoversi, come per non disturbarlo.",
		"aspetta, immobile, che gli ultimi rumori si spengano intorno.",
	},
	["cls.warrior.victory.w31.verdict.070"] = {
		"Uno strano silenzio ordinato, a cose finite. Il mondo va avanti, per niente turbato.",
		"Finita. E tutto il resto va avanti, come se niente fosse successo.",
	},
	["cls.warrior.victory.w31.verdict.071"] = {
		"resta immobile, come per accertarsi che il silenzio faccia sul serio.",
		"non si muove per un altro momento, lasciando al silenzio il tempo di dimostrarsi vero.",
	},
	["cls.warrior.victory.w31.verdict.072"] = {
		"rimane un momento a occhi chiusi, come in ascolto di una voce che non c'è.",
		"chiude gli occhi per un breve momento, e li riapre già rivolti avanti.",
	},
	["cls.warrior.victory.w31.verdict.073"] = {
		"non dice niente, il che, da un guerriero dopo uno scontro, è già un giudizio.",
		"tiene per sé qualunque cosa ne pensi.",
	},
	["cls.warrior.victory.w31.verdict.074"] = {
		"Di certi scontri parlerò. Questo lo tengo esattamente come l'ho visto.",
		"Non è da raccontare. Questo resta mio.",
	},
	["cls.warrior.victory.w31.verdict.075"] = {
		"È finita, e la segno solo con un momento di immobilità. È tutta la cerimonia di un guerriero.",
		"Il mio unico rito per uno scontro vinto: restare immobile finché decido io.",
	},
	["cls.warrior.victory.w31.verdict.076"] = {
		"Sto già facendo i conti di quanto mi resta per il prossimo. Non molto. Non niente.",
		"Cosa resta nelle braccia? Abbastanza per un altro. Penso.",
	},
	["cls.warrior.victory.w31.verdict.077"] = {
		"guarda già oltre la fine dello scontro, verso quello che aspetta più avanti.",
		"distoglie lo sguardo dallo scontro e lo punta avanti, prima ancora che la polvere si posi.",
	},
	["cls.warrior.victory.w31.verdict.078"] = {
		"Questo è finito. Il prossimo è là fuori, chissà dove, ad affilare qualcosa.",
		"Più avanti il prossimo già aspetta. Non mi dispiace. Mi dispiacerebbe di più se non ci fosse.",
	},
	["cls.warrior.victory.w31.verdict.079"] = {
		"Ogni scontro vinto è una prova generale per quello in cui mi servirà davvero.",
		"Allenamento per quello grosso, quando verrà.",
	},
	["cls.warrior.victory.w31.verdict.080"] = {
		"Bene. Adesso pensa al prossimo, finché le braccia si ricordano di questo.",
		"Tieni questo caldo nelle mani. Il prossimo lo vorrà.",
	},
	["cls.warrior.victory.w31.verdict.081"] = {
		"guarda avanti prima di guardare in basso, nell'ordine di chi si aspetta dell'altro.",
		"controlla cosa arriva prima di controllare cosa fa male.",
	},
	["cls.warrior.victory.w31.verdict.082"] = {
		"Al lavoro. Il resto non si fa da solo.",
		"Questa parte è fatta. Del lavoro ne resta parecchio.",
	},
	["cls.warrior.victory.w31.verdict.083"] = {
		"Finito, e finito bene. Non c'è altro da aggiungere.",
		"Combattuto come si deve, chiuso come si deve. Detto tutto.",
	},
	["cls.warrior.victory.w31.verdict.084"] = {
		"Chiuso bene. Niente fili sciolti per chi verrà dopo.",
		"Finito come si deve. Nessuno dovrà tornare a completarlo.",
	},
	["cls.warrior.victory.w31.verdict.085"] = {
		"Lo rifarei allo stesso modo. È l'unico giudizio che conta.",
		"Stesse scelte, se ricapitasse. Così so che era giusto.",
	},
	["cls.warrior.victory.w31.verdict.086"] = {
		"A misurarlo onestamente, era più di me. Capirò come più tardi. Per ora lascio solo che sia vero.",
		"Più grosso di me, quello. Come sia andata, lo capirò dopo.",
	},
	["cls.warrior.victory.w31.verdict.087"] = {
		"Più forte di me. Va bene. La forza è solo una delle cose che uno scontro pesa.",
		"Aveva più forza. Io più testardaggine. A quanto pare anche quella è moneta.",
	},
	["cls.warrior.victory.w31.verdict.088"] = {
		"Più forte non vuol dire vincente. Bene averne conferma.",
		"Promemoria: la forza perde con la pazienza più spesso di quanto ammetta.",
	},
	["cls.warrior.victory.w31.verdict.089"] = {
		"Ho visto cadere tanti combattenti migliori di me. L'abilità non è tutto. Cerco di non pensare a cosa sia il resto.",
		"Sono caduti guerrieri migliori di me. Conta anche la fortuna.",
	},
	["cls.warrior.victory.w31.verdict.090"] = {
		"guarda il posto dove c'è stato lo scontro, poi le proprie mani, come chi confronta due resoconti.",
		"osserva per un momento la mano libera con qualcosa di simile al sospetto.",
	},
	["cls.warrior.victory.w31.verdict.091"] = {
		"tiene l'arma bassa e gli occhi in movimento, come se lo scontro fosse solo uscito un momento.",
		"abbassa l'arma, ma non l'attenzione.",
	},
	["cls.warrior.victory.w31.verdict.092"] = {
		"traccia una breve riga sul terreno col tacco, poi la cancella.",
		"segna il terreno una volta col tacco, e con la stessa rapidità cancella il segno.",
	},
	["cls.warrior.victory.w31.verdict.093"] = {
		"articola senza voce una parola sola, forse un'imprecazione contro {g:se stesso|se stessa}, poi lascia perdere.",
		"si rivolge una parola secca, da istruttore.",
	},
	["cls.warrior.victory.w31.verdict.094"] = {
		"muove le spalle e strizza gli occhi in avanti, già misurando la distanza da ciò che verrà.",
		"scruta in avanti, come se i guai si potessero vedere arrivare da lontano.",
	},
	["cls.warrior.victory.w31.wry.001"] = {
		"Niente male. Non ripeterlo: mi monterei la testa.",
		"Decente. È il complimento più alto che conosca, e stavolta lo faccio a me.",
		"Passabile. Nessuno mi dica il contrario, e nessuno mi dica di meglio.",
	},
	["cls.warrior.victory.w31.wry.002"] = {
		"Una vocina vorrebbe una canzone su questa. Le ho spiegato che nessuno reggerebbe il ritornello.",
		"Niente ballate per questa. Troppo corta, e l'eroe continuava a inciampare.",
		"C'è un bardo, chissà dove, che non sta scrivendo di questo. Giusto.",
	},
	["cls.warrior.victory.w31.wry.003"] = {
		"Gli applausi possono precedermi. Li raggiungerò.",
		"Niente applausi? Va bene. Mi applaudirò dopo, in silenzio.",
	},
	["cls.warrior.victory.w31.wry.004"] = {
		"Se continuo a vincere così diventerò insopportabile. Qualcuno mi fermi.",
		"Attenzione. Altre due così e comincio a credere alla mia leggenda.",
	},
	["cls.warrior.victory.w31.wry.005"] = {
		"Le lezioni si pagano all'istruttore. La correzione dei compiti, allo scontro.",
		"Il cortile ti fa pagare in anticipo. Lo scontro manda le sue note dopo, in lividi.",
	},
	["cls.warrior.victory.w31.wry.006"] = {
		"Sì, sì. Piedi sotto le spalle. Ti ho sentito le prime cento volte.",
		"Lo so, lo so. Gomito dentro. L'ho tenuto dentro, no? Quasi sempre.",
	},
	["cls.warrior.victory.w31.wry.007"] = {
		"Dicono, gli istruttori, che li sentirai finché combatti. Non hanno detto quanto suonerebbero compiaciuti.",
		"L'istruttore che ho in testa non ha mai preso un colpo per me. Eppure parla.",
	},
	["cls.warrior.victory.w31.wry.008"] = {
		"Se un istruttore ha visto qualcosa, io non c'ero.",
		"Che gli istruttori non sappiano com'è andata. Negherebbero di avermi mai insegnato qualcosa.",
	},
	["cls.warrior.victory.w31.wry.009"] = {
		"Noiosi, gli esercizi. Noiosi fino al momento in cui smettono di esserlo.",
		"La ripetizione: una noia, fino all'istante in cui ti salva il collo.",
	},
	["cls.warrior.victory.w31.wry.010"] = {
		"Quel varco che gli ho lasciato: mi piacerebbe dire che era una finta. Non era una finta.",
		"Una finta astuta, quel buco nella guardia. O così dirò a chi chiede.",
	},
	["cls.warrior.victory.w31.wry.011"] = {
		"Appunto per dopo: non rifare quella cosa che ho fatto a metà.",
		"Qualunque cosa abbia fatto a metà, non facciamola mai più.",
	},
	["cls.warrior.victory.w31.wry.012"] = {
		"Ricordami di non farlo mai più. Poi ricordamelo quando lo rifarò comunque.",
		"Ho deciso che era una buona idea. A posteriori.",
	},
	["cls.warrior.victory.w31.wry.013"] = {
		"Conta come allenamento. Allenamento costoso.",
		"Lezione comprata. L'avrei voluta più economica.",
	},
	["cls.warrior.victory.w31.wry.014"] = {
		"In vita. Era tutto il piano, ed è andato a meraviglia.",
		"Piano: non morire. Risultato: obiettivo centrato. Impeccabile.",
	},
	["cls.warrior.victory.w31.wry.015"] = {
		"Le mie ultime parole stavano per essere 'ah, no, quello no'. Dovrei prepararne di migliori.",
		"Per poco mi servivano delle ultime parole. Devo trovarne qualcuna decente.",
	},
	["cls.warrior.victory.w31.wry.016"] = {
		"Per poco un becchino non ci guadagnava una giornata di lavoro. Non stavolta, amico.",
		"Mi spiace, becchino. Rimetti a posto la pala.",
	},
	["cls.warrior.victory.w31.wry.017"] = {
		"La morte è passata, mi ha guardato bene, e ha deciso che non era il momento. Schizzinosa, la morte.",
		"La morte mi ha letto le fibbie da vicino. Poi si è annoiata. Maleducata.",
	},
	["cls.warrior.victory.w31.wry.018"] = {
		"Se fosse andata al contrario, che rabbia mi sarebbe venuta.",
		"Per poco. Se l'avessi persa, che seccatura. Per un attimo.",
	},
	["cls.warrior.victory.w31.wry.019"] = {
		"Un giorno ne perderò uno, e qualcuno dovrà raccontarlo in taverna. Spero che lo faccia sembrare meglio di com'era.",
		"Chi racconterà il mio ultimo scontro farà bene a migliorarlo.",
	},
	["cls.warrior.victory.w31.wry.020"] = {
		"Una morte l'ho già fatta. Non mi è piaciuta. Niente bis.",
		"La morte la conosco già. Sopravvalutata. Passo, grazie.",
	},
	["cls.warrior.victory.w31.wry.021"] = {
		"Dovranno impegnarsi di più per uccidere chi è già morto.",
		"I morti non muoiono facilmente la seconda volta. Magra consolazione, ma è mia.",
	},
	["cls.warrior.victory.w31.wry.022"] = {
		"Un giorno morirò in uno scontro. Ma non in uno organizzato così male.",
		"Quando toccherà a me, sarà per mano di qualcosa con più educazione.",
	},
	["cls.warrior.victory.w31.wry.023"] = {
		"Le volte che l'ho scampata per un pelo: ho smesso di contarle. Contarle mi metterebbe ansia.",
		"Una in più sulla lista delle scampate, quella che mi rifiuto di tenere.",
	},
	["cls.warrior.victory.w31.wry.024"] = {
		"Sulla mia lapide scrivete {g:testardo|testarda}, quando sarà il momento. In grande.",
		"Quando sarà il mio turno, sulla lapide scrivete che ci hanno messo un bel po'.",
	},
	["cls.warrior.victory.w31.wry.025"] = {
		"In vita, e prendo appunti per restarci.",
		"Tra i vivi. Diciamolo: un'abitudine da conservare.",
	},
	["cls.warrior.victory.w31.wry.026"] = {
		"Una parte della mia testa ha passato tutto lo scontro a comporre un reclamo contro gli stivali. Priorità.",
		"A metà scontro pensavo a un pasto caldo. La testa vaga nei momenti più strani.",
	},
	["cls.warrior.victory.w31.wry.027"] = {
		"Per la cronaca: era tutto voluto.",
		"Tutto secondo i piani. Quali piani, lo decido dopo.",
	},
	["cls.warrior.victory.w31.wry.028"] = {
		"Qualcuno scriva cosa ho appena fatto. Vorrei saperlo anch'io.",
		"Com'è successo? Domanda sincera.",
	},
	["cls.warrior.victory.w31.wry.029"] = {
		"Dicono che ai guerrieri non serva pensare. Vorrei averlo per iscritto.",
		"In uno scontro pensare è sopravvalutato. Dopo, è obbligatorio.",
	},
	["cls.warrior.victory.w31.wry.030"] = {
		"Vorrei ringraziare le gambe per essere rimaste sotto di me. E la testa, per essersi tenuta quasi sempre in disparte.",
		"Merito a chi spetta: ai piedi. La testa non ha contribuito per niente.",
	},
	["cls.warrior.victory.w31.wry.031"] = {
		"Senti? Niente. Il suono migliore di tutto lo scontro.",
		"Ascolta. Silenzio. La parte che preferisco.",
	},
	["cls.warrior.victory.w31.wry.032"] = {
		"Chi viene dopo... no. Prima mi siedo. I guai possono fare la fila.",
		"Dov'è il... no. Alt. Due minuti. Poi cerco guai.",
	},
	["cls.warrior.victory.w31.wry.033"] = {
		"Per chi mi troverà, un giorno: sono {g:caduto|caduta} discutendo.",
		"Quando finirà, non sarà in silenzio. Avviso onesto.",
	},
]==])
