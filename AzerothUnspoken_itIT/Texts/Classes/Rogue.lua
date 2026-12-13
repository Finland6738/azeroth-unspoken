-- Base texts in Italian, ADR 0063: the lines of the rogue only (a rule that asks exactly this class). One source per
-- pack, context "class:rogue": built at login only for a character of this class, let go otherwise (LANG-2). The rules
-- are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("class:rogue", "itIT", "base_combat", [==[
	["battle.rogue.01"] = {
		"Non guardare me. Guarda dietro di te. Ah, troppo tardi.",
		"Scusa, ti è caduto qualcosa. Ah no, era la guardia.",
	},
	["battle.rogue.02"] = {
		"Le ombre sono mie amiche. A te, invece, non hanno mai voluto bene.",
		"Non mi hai sentito arrivare. Non mi sentirai andare via.",
	},
]==])

NS:RegisterContextTexts("class:rogue", "itIT", "base_spells", [==[
	["atk.phys.03"] = {
		"Mi era scivolata la mano. Tra le tue costole.",
		"Ops. Credevo fosse la tasca.",
	},
]==])

NS:RegisterContextTexts("class:rogue", "itIT", "base_social", [==[
	["jest.rogue.01"] = {
		"Quella borsa? Era già aperta quando l'ho trovata. Nella tua tasca.",
		"Io non rubo. Riorganizzo la proprietà altrui.",
	},
]==])

NS:RegisterContextTexts("class:rogue", "itIT", "base_classes", [==[
	["cls.rog.battle.01"] = {
		"Non è niente di personale. Di solito.",
		"Qualcuno mi ha pagato per questo. Tu no, purtroppo per te.",
	},
	["cls.rog.battle.02"] = {
		"Bel borsello. Peccato che tu non ne avrai più bisogno.",
		"Begli stivali. Li tengo d'occhio da un pezzo.",
	},
	["cls.rog.victory.01"] = {
		"Pulito, silenzioso, e nessuno ha visto niente. Come piace a me.",
		"Lavoro finito, niente da raccontare. È così che si fa bene questo mestiere.",
	},
	["cls.rog.lowhp.01"] = {
		"Momento perfetto per sparire. Se solo riuscissi a stare in piedi.",
		"Ricordami di non farlo mai più. Anzi, ricordamelo da lontano.",
	},
	["cls.rog.muse.01"] = {
		"Tutti hanno un segreto. Io vendo i loro.",
		"Le chiavi passano di mano più in fretta delle monete. Io so sempre in quale.",
	},
	["cls.rog.greet.01"] = {
		"Non mi hai visto arrivare? Bene. È il mio lavoro.",
		"Ciao. No, non ti seguivo. Andavo nella tua stessa direzione, tutto qui.",
	},
	["cls.rogue.attack.001"] = {
		"Qui, e lì, e di nuovo lì.",
		"Sinistra. No, destra. No, tutte e due.",
		"Tardi. Riprova. Ancora tardi.",
	},
	["cls.rogue.attack.002"] = {
		"scatta dentro, colpisce, ed è già fuori prima che il colpo sembri avvenuto.",
		"trova il varco nella guardia e ci fa scivolare l'acciaio.",
	},
	["cls.rogue.battle.001"] = {
		"Ah. Mi hai {g:notato|notata}. Capita di rado, e un po' mi offende.",
		"Mi hai {g:visto|vista} arrivare? Pazienza. Non vedrai comunque dove vado dopo.",
		"Non sbattere le palpebre. Anzi, sbattile pure: non cambia niente.",
	},
	["cls.rogue.battle.002"] = {
		"Prima i tagli piccoli. Lasciali accumulare, poi incassali tutti insieme.",
		"Prepara, prepara, prepara. Il colpo finale vale quanto ciò che viene prima.",
		"Pazienza anche dentro lo scontro: costruisci, costruisci, poi chiudi.",
	},
	["cls.rogue.battle.003"] = {
		"d'un tratto è molto più {g:vicino|vicina} di un attimo fa.",
		"si abbassa, il peso sulle punte dei piedi, le lame pronte.",
		"scivola di lato, fuori dalla traiettoria, come se gliel'avessero chiesto per favore.",
	},
	["cls.rogue.battle.004"] = {
		"Hai scelto la persona sbagliata da mettere all'angolo.",
		"Cattiva idea, venirmi addosso di fronte. È l'unica direzione di cui non ho bisogno.",
		"Errore. Sono molto più {g:pericoloso|pericolosa} quando non posso sgusciare via.",
	},
	["cls.rogue.battle.005"] = {
		"Il piano uno era non farmi vedere. Questo è il piano due, e mi piace molto meno.",
		"Addio al passaggio inosservato. Va bene, alla maniera rumorosa.",
		"Speravo di evitarlo. La speranza è una bella cosa; l'acciaio è più affidabile.",
	},
	["cls.rogue.battle.006"] = {
		"Farò presto. È l'unica gentilezza che porto con me.",
		"Non muoverti e sarà breve. Agitati, e sarà breve lo stesso.",
	},
	["cls.rogue.battle.007"] = {
		"Fallo guardare te. Io passo dietro.",
		"Tu tieni il davanti. Io trovo il lato scoperto.",
	},
	["cls.rogue.buff.001"] = {
		"Un piccolo vantaggio prima di cominciare. Un piccolo vantaggio non lo rifiuto mai.",
		"Più {g:pronto|pronta} di prima. Nel mio mestiere, un capello di differenza è tutto.",
		"{g:Preparato|Preparata}. Lo scontro non è ancora cominciato, e già lo sto vincendo un po'.",
	},
	["cls.rogue.buff.002"] = {
		"Adesso sono {g:pronto|pronta}. Lo ero anche prima, s'intende. Adesso di più.",
		"Ecco. Più svelti i piedi, più affilate le lame, e il fascino è quello di sempre.",
		"Un altro asso nella manica. Le maniche cominciano a essere affollate.",
	},
	["cls.rogue.heal.001"] = {
		"Salute. Alla mia, soprattutto.",
		"Bleah. Chi l'ha preparata odia i suoi clienti.",
		"Giù tutto d'un fiato, e di nuovo al lavoro di lama.",
	},
	["cls.rogue.heal.002"] = {
		"Un po' di vita torna nelle gambe. Sono quelle che mi servono di più: tutto il resto le segue.",
		"Meglio. Non bene, ma meglio, e meglio basta per muoversi.",
		"Il dolore fa un passo indietro. Io prendo quel passo e ci corro sopra.",
	},
	["cls.rogue.heal.003"] = {
		"si preme una mano sul fianco e lascia uscire un respiro lento e storto mentre il dolore si allenta.",
		"fa ruotare i polsi, per saggiarli, e sembra abbastanza {g:soddisfatto|soddisfatta}.",
		"sbatte le palpebre un paio di volte, e lo sguardo braccato si stempera di una sfumatura.",
	},
	["cls.rogue.levelup.001"] = {
		"Mani più svelte, passi più leggeri. Il mondo è appena diventato un po' più facile da attraversare di nascosto.",
		"Le mani si muovono prima che glielo dica, e i piedi si posano più piano. Le crepe del mondo sono più larghe di prima.",
	},
	["cls.rogue.lowhp.001"] = {
		"Sta andando male. Vorrei sporgere reclamo.",
		"Promemoria: il piano aveva un buco. Più o meno dove sto sanguinando.",
		"Ahi. Ecco. Va bene. Ci ripenso.",
	},
	["cls.rogue.lowhp.002"] = {
		"Pensa. Dov'è l'uscita? C'è sempre un'uscita.",
		"Smetti di sanguinare e comincia a pensare. Una via di fuga, un diversivo, qualunque cosa.",
		"Non qui. Mi rifiuto di finire in un posto così qualunque.",
	},
	["cls.rogue.lowhp.003"] = {
		"vacilla, e per un attimo i movimenti rapidi e sicuri si fanno scomposti.",
		"arretra di un passo, il respiro corto, gli occhi che cercano qualunque cosa somigli a una via d'uscita.",
		"preme l'avambraccio su un taglio fresco e continua a muoversi, perché fermarsi sarebbe peggio.",
	},
	["cls.rogue.muse.001"] = {
		"Una serratura è solo una piccola discussione. Ascoltala abbastanza a lungo e finisce per darti ragione.",
		"Perni, molle, uno scatto che senti più nelle dita che nelle orecchie. Lo trovo rilassante, il che forse dice qualcosa di me.",
		"Dammi una serratura testarda e un angolo tranquillo, e sto meglio che a qualunque banchetto.",
	},
	["cls.rogue.muse.002"] = {
		"La gente pensa che il mestiere sia il coltello. È l'attesa. La lama è solo l'ultimo respiro di una lunga immobilità.",
		"So restare {g:fermo|ferma} più a lungo di quanto la maggior parte della gente sappia stare zitta. Tutto il segreto è lì.",
		"La pazienza è la cosa più affilata che porto con me. L'acciaio finisce solo ciò che lei comincia.",
	},
	["cls.rogue.muse.003"] = {
		"Non tutti quelli che camminano in silenzio stanno tramando qualcosa. Solo quasi tutti.",
		"Le mie bevute le pago. Eppure quando me ne vado la gente conta i cucchiai.",
		"Stivali morbidi e vestiti scuri, e d'un tratto tutti si tastano le tasche. Ingiusto. Quasi sempre.",
	},
	["cls.rogue.muse.004"] = {
		"Guarda le mani, non la faccia. Alla faccia hanno insegnato a mentire; le mani non l'hanno mai imparato bene.",
		"Dove uno tiene il borsello, su che piede si appoggia, chi guarda prima di rispondere. Si impara molto stando zitti.",
		"Tutti hanno un segnale che li tradisce. Trovarlo è metà del mestiere, e la metà meno cara.",
	},
	["cls.rogue.muse.005"] = {
		"Preparo i miei veleni con la cura di un cuoco per la salsa. Mi turba meno di quanto forse dovrebbe.",
		"Una goccia sul filo, stesa sottile. Un lavoro poco gentile, fatto con mano ferma.",
		"Le fiale tintinnano nella sacca come campanelli. Ognuna è uno scontro che non dovrò finire per le lunghe.",
	},
	["cls.rogue.muse.006"] = {
		"controlla al tatto ogni lama alla cintura, senza mai abbassare lo sguardo.",
		"passa senza un rumore da un tratto in penombra all'altro, per pura abitudine.",
		"fa camminare una moneta sulle nocche avanti e indietro, senza mai lasciarla ferma.",
	},
	["cls.rogue.muse.007"] = {
		"La velocità arriva a scatti. La spendi, riprendi fiato, la rispendi. Tutta la mia vita va con quel ritmo.",
		"Non sono forte. Sono {g:rapido|rapida} esattamente quanto serve, e poi sono da un'altra parte.",
		"Brevi e taglienti, è il mio stile. Gli scontri lunghi sono per chi ha l'armatura più spessa.",
	},
	["cls.rogue.muse.008"] = {
		"Nessuno saluta chi non ha mai visto arrivare. È il prezzo di essere {g:bravo|brava} in questo.",
		"Mi sono {g:reso|resa} facile da dimenticare. Ogni tanto mi chiedo se non abbia esagerato.",
		"Passare inosservati è un'abilità. Non mancare a nessuno è il conto che arriva insieme.",
	},
	["cls.rogue.muse.009"] = {
		"Conosci sempre due vie d'uscita da una stanza. E non dire mai a nessuno quali.",
		"Suole morbide, cardini oliati e mai la porta più ovvia. Tre regole. La quarta la tengo per me.",
		"Se non vedi l'uscita, sei già {g:rimasto|rimasta} troppo.",
	},
	["cls.rogue.muse.010"] = {
		"Ogni città ha due mappe: quella che conoscono le guardie e quella che percorro io. Raramente coincidono.",
		"C'è un secondo mondo piegato dentro il primo: grondaie, tetti, il rovescio delle cose. Lì mi sono sempre {g:sentito|sentita} più a casa.",
		"Le grandi sale hanno i passaggi della servitù. Ho imparato che il mondo intero è costruito allo stesso modo.",
	},
	["cls.rogue.quest_complete.001"] = {
		"Fatto, e fatto in silenzio. La paga la prendo allo stesso modo.",
		"Finito. Niente chiasso, e solo i testimoni che volevo io.",
		"Ecco. Troverai tutto sistemato. Come, non lo scoprirai.",
	},
	["cls.rogue.quest_complete.002"] = {
		"Strano, sentirsi ringraziare per qualcosa. Il mio lavoro migliore di solito passa inosservato apposta.",
		"Un incarico portato a termine alla luce del sole, per una volta. Sembra quasi indecente.",
		"Qualcuno si ricorderà la mia faccia, per questo. Non so cosa pensarne.",
	},
	["cls.rogue.quest_complete.003"] = {
		"china appena il capo, già mezzo {g:voltato|voltata} per andarsene.",
		"si concede un piccolo sorriso privato, svanito quasi prima di arrivare.",
		"fa sparire la ricompensa con un guizzo delle dita, come se non fosse mai esistita.",
	},
	["cls.rogue.quest_progress.001"] = {
		"Un pezzo al suo posto. Nessuno se n'è ancora accorto, ed è proprio così che mi piace che vada un piano.",
		"Una parte è fatta, e nessuno ne sa niente. Avanti.",
	},
	["cls.rogue.rezother.001"] = {
		"Su. Senza far rumore, se ci riesci. Abbiamo già attirato abbastanza attenzione.",
		"Di nuovo tra noi? Bene. Non farci l'abitudine.",
		"Piano. Apri gli occhi, fai un cenno, e di cosa è andato storto parliamo dopo.",
	},
	["cls.rogue.threat.001"] = {
		"So dove dormi. Non ancora, ma lo scoprirò.",
		"Avanti. Voltami le spalle. Mi farebbe piacere.",
		"Vattene pure, e a ogni angolo buio che passi, chiediti.",
	},
	["cls.rogue.threat.002"] = {
		"Sono più veloce di te, e ho già scelto tre punti per il coltello. Ancora voglia?",
		"Attenzione. Sono la cosa più amichevole di questa conversazione, e sono {g:armato|armata}.",
	},
	["cls.rogue.victory.001"] = {
		"Non ho nemmeno sudato. Be', appena un po'.",
		"Lavoro rapido. Nessuno deve sapere quanto è stato vicino l'ultimo pezzo.",
		"Ecco perché a me non si voltano le spalle. E nemmeno la faccia, a dirla tutta.",
	},
	["cls.rogue.victory.002"] = {
		"pulisce la lama sulla manica e la fa sparire da qualche parte addosso.",
		"fa un passo indietro e si guarda intorno, come se il vero pericolo fosse chi potrebbe aver visto.",
		"ripulisce la lama con un unico scatto esperto del polso.",
	},
	["cls.rogue.victory.003"] = {
		"Il cuore torna al passo di marcia. Conto i battiti finché non ci arriva.",
		"Respira piano e a fondo. Lascia che la parte veloce di me torni a dormire.",
	},
	["cls.rogue.victory.004"] = {
		"Bene. Vediamo se ne valeva la pena.",
		"Finito. Adesso la parte che nessuno canta: controllare cosa è rimasto.",
		"Fammi vedere cosa ti portavi dietro. Curiosità professionale.",
	},
	["cls.rogue.victory.005"] = {
		"Veloce è misericordioso. Me lo ripeto, e quasi sempre regge.",
		"Non è durata a lungo. Tengo il lavoro breve, per il bene di entrambi.",
		"Nessuna fine trascinata. Se c'è una cosa in cui sono {g:bravo|brava}, che sia questa.",
	},
	["cls.rogue.victory.006"] = {
		"Hai guardato dalla parte sbagliata tutto il tempo.",
		"Non hai nemmeno visto da dove arrivava. È proprio questo il punto.",
	},
	["cls.rogue.victory.007"] = {
		"Le gambe dicono che basta così. L'orgoglio dice che è stato magnifico. Vincono le gambe.",
		"Tutto quello che avevo, speso in pochi battiti. È il patto, ed è onesto.",
		"Stanchezza come solo uno scontro rapido sa lasciarla: tutta insieme, ovunque.",
	},
	["cls.rogue.victory.008"] = {
		"Neanche un graffio. Colpivano dov'ero, mai dove sono.",
		"Tutta quella fatica, e ha preso solo aria.",
		"Se continui a muoverti, non ti colpisce niente. Di solito.",
	},
	["cls.rogue.buff.w02.01"] = {
		"Passo più leggero, dita più svelte. Non ringrazierò ad alta voce: nel mio mestiere non si usa.",
		"Un vantaggio in più, dato in silenzio e preso in silenzio. Il mio genere di regalo preferito.",
	},
	["cls.rogue.heal.w02.01"] = {
		"Sono ancora in un pezzo solo, più o meno. Nessuno mi ha visto fare smorfie, ed è quel che conta.",
		"Meglio. Vediamo di non farci l'abitudine.",
	},
	["cls.rogue.battle.w05.001"] = {
		"Una per mano, e tutte e due portano il tuo nome.",
		"Mano sinistra, mano destra. Passerai il tempo a chiederti quale.",
		"Due mani, due fili, e non sto a guardare quale arriva prima.",
	},
	["cls.rogue.battle.w05.002"] = {
		"Tieni quel pensiero. Tra un attimo sono al tuo gomito.",
		"Resta lì dove sei. Vengo io da te.",
		"Non serve che ti avvicini. Quello è compito mio.",
	},
	["cls.rogue.battle.w05.003"] = {
		"Trova il lato che preferisce e vivi sull'altro.",
		"Da che parte si volta per prima? Lì, di sicuro, io non ci sarò.",
	},
	["cls.rogue.battle.w05.004"] = {
		"fa girare l'impugnatura tra le dita una volta, come un giocatore che pareggia il mazzo.",
		"aggiusta la presa senza guardare, come se la mano sapesse la strada da sola.",
	},
	["cls.rogue.battle.w05.005"] = {
		"Lo scontro leale si paga a parte. E io oggi risparmio.",
		"Combatterei pulito, ma nessuno mi paga abbastanza per farlo.",
		"Le regole valgono nei duelli. Questo non lo è.",
	},
	["cls.rogue.battle.w05.006"] = {
		"Tu colpisci, io sono altrove. Tutta la lezione è qui, ed è gratis.",
		"Mena pure quanto vuoi. Io ho un appuntamento col tuo lato cieco.",
		"Mira con cura. Non servirà, ma è educato.",
	},
	["cls.rogue.battle.w05.007"] = {
		"Passi piccoli. Quelli lunghi sono promesse che i piedi non mantengono.",
		"Leggerezza. Sono i piedi pesanti che fanno prendere quelli come me.",
	},
	["cls.rogue.battle.w05.008"] = {
		"E va bene. Rapido e brutto, allora.",
		"Niente tempo per le finezze. Andrà bene anche il brutto.",
		"Oggi niente stile. Solo risultati.",
	},
	["cls.rogue.battle.w05.009"] = {
		"Tutto quello che ho pagato all'istruttore, tutto insieme, nei prossimi dieci battiti.",
		"Tutte quelle monete lasciate all'istruttore. Vediamo cosa mi hanno comprato.",
	},
	["cls.rogue.battle.w05.010"] = {
		"smette di fissare la minaccia evidente e comincia a guardare tutto il resto.",
		"legge il peso del nemico, non il suo volto, e aspetta che si sbilanci.",
	},
	["cls.rogue.battle.w05.011"] = {
		"Balliamo. Tu conduci, io baro.",
		"Prego. Tu fai il primo passo, io mi prendo le libertà.",
		"Mi concedi questo scontro? Prometto di pestarti i piedi.",
	},
	["cls.rogue.battle.w05.012"] = {
		"Più vicino. Do il meglio di me da vicino.",
		"Avvicinati per bene. La distanza non mi ha mai fatto favori.",
		"A un braccio di distanza è troppo lontano. Rimediamo.",
	},
	["cls.rogue.battle.w05.013"] = {
		"Nessuno lo scriverà da nessuna parte. Meglio così, lo preferisco.",
		"Non finirà nei racconti di nessuna locanda. Tanto meglio.",
	},
	["cls.rogue.battle.w05.014"] = {
		"Più forte di me? Allora dovrò stare ovunque tu non sia.",
		"Tu picchi più duro. Io farò in modo che tu non colpisca niente.",
	},
	["cls.rogue.battle.w05.015"] = {
		"Davvero? Ho avuto discussioni più dure con un cassetto chiuso a chiave.",
		"Fila via. No? Va bene, sarà una cosa breve.",
	},
	["cls.rogue.battle.w05.016"] = {
		"inclina la testa come chi valuta il prezzo di un mantello su una bancarella.",
		"squadra il nemico con l'interesse schietto di un perito.",
	},
	["cls.rogue.battle.w05.017"] = {
		"Il cuore dice scappa, le mani dicono resta. Le mani ragionano meglio.",
		"Un pezzo di me è già a metà strada verso l'uscita. Il resto ha da fare.",
	},
	["cls.rogue.battle.w05.018"] = {
		"Avanti. Sarò la cosa più difficile che tu abbia mai cercato di colpire.",
		"Prova a mettermene a segno uno. Su. Io intanto aspetto da un'altra parte.",
		"Hanno provato a prendermi in tanti, e più bravi di te. Ci stanno ancora provando.",
	},
	["cls.rogue.battle.w05.019"] = {
		"Ovunque tu tenga i reni, li troverò.",
		"Non so dove tieni i reni. Controllerò dappertutto.",
	},
	["cls.rogue.battle.w05.020"] = {
		"Una via d'uscita c'è sempre. È sapere questo che mi permette di restare.",
		"L'uscita ce l'ho in tasca. Buffo come renda più facile restare.",
	},
	["cls.rogue.battle.w05.021"] = {
		"comincia a contare sottovoce: uno, due, tre, e cosa succede al cinque non è affar del nemico.",
		"muove le labbra contando a ogni taglio, e tiene l'ultimo numero per la fine.",
	},
	["cls.rogue.battle.w05.022"] = {
		"Tutto istinto e nessun trucco. Almeno uno di noi due.",
		"Tu combatti con quello che hai di nascita. Io con quello che ho imparato.",
	},
	["cls.rogue.battle.w05.023"] = {
		"Una morte non ti è bastata, e sei ancora qui a dare fastidio. Ammiro la costanza.",
		"Fuori dalla tomba solo per incontrare me? Sono {g:lusingato|lusingata}, davvero.",
	},
	["cls.rogue.battle.w05.024"] = {
		"Dov'è la schiena di una cosa che è tutta davanti? Scelgo un lato e lo chiamo così.",
		"Niente schiena, niente fianchi, niente tasche. Mi tocca improvvisare.",
	},
	["cls.rogue.battle.w05.025"] = {
		"Ogni macchina ha uno sportello che si allenta. Fammi trovare il tuo.",
		"Ingranaggi e rivetti. Lì dentro c'è una giuntura più debole delle altre.",
	},
	["cls.rogue.battle.w05.026"] = {
		"Due braccia, due gambe, una schiena. Conosco bene questa forma.",
		"Ah, qualcuno con la spina dorsale. So esattamente dov'è.",
	},
	["cls.rogue.battle.w05.027"] = {
		"Odore di zolfo e di pessime decisioni. Soprattutto le tue.",
		"Un demone, e io ho solo quello che tengo in mano. Mi pare equo.",
	},
	["cls.rogue.battle.w05.028"] = {
		"dà una lunga occhiata al nemico e, in silenzio, studia l'uscita oltre all'attacco.",
		"misura il nemico, poi il terreno intorno, poi la via d'uscita più vicina, in quest'ordine.",
	},
	["cls.rogue.battle.w05.029"] = {
		"Non aspettatemi. Tanto non mi vedrete arrivare.",
		"Andate avanti. Ci sarò, solo che non vi accorgerete di quando.",
	},
	["cls.rogue.battle.w05.030"] = {
		"Che vadano avanti i rumorosi. Arrivo io mentre è occupato a odiare loro.",
		"La sua attenzione la prende qualcun altro. A me tocca tutto quello che dimentica.",
	},
	["cls.rogue.battle.w05.031"] = {
		"Se viene da me, vuol dire che ho picchiato troppo. Qualcuno sia più fastidioso di me, per favore.",
		"Se si gira verso di me, la colpa è mia. Qualcuno gli dia un motivo per guardare altrove.",
	},
	["cls.rogue.battle.w05.032"] = {
		"Silenzio, adesso. Va meglio senza discorsi.",
		"Niente discorsi. Facciamolo e basta.",
		"Risparmia il fiato. Tra poco ti servirà.",
	},
	["cls.rogue.battle.w05.033"] = {
		"Armatura di cuoio. Ottima per correre, meno per questo.",
		"La mia armatura è fatta per lo più di ottimismo e pelle cucita.",
	},
	["cls.rogue.battle.w05.034"] = {
		"allenta una cinghia al polso e ne stringe un'altra: piccole manie che rendono ferme le mani.",
		"dà uno strattone a ogni fibbia, sempre nello stesso ordine, e le mani smettono di tremare.",
	},
	["cls.rogue.battle.w05.035"] = {
		"Dimmi dove fa male. Anzi, lascia stare, lo scopro da me.",
		"Indicami il tuo punto debole. No? Allora vado a cercarlo.",
		"Tutti hanno un varco da qualche parte. Andiamo a cercare il tuo.",
	},
	["cls.rogue.battle.w05.036"] = {
		"Non inseguire. Lascia che venga lui sulla lama.",
		"Niente affondi. Il varco arriva a chi sa aspettarlo.",
	},
	["cls.rogue.battle.w05.037"] = {
		"Sono a corto di pazienza e pieno di trucchi. Scegli tu cosa preferisci incontrare.",
		"Poca pazienza, tanti trucchi sporchi. Li conoscerai entrambi.",
	},
	["cls.rogue.battle.w05.038"] = {
		"Oh, che bello. Tutta quella prudenza cominciava a pesarmi.",
		"Finalmente. Stare attenti tutto il giorno sfinisce.",
	},
	["cls.rogue.battle.w05.039"] = {
		"In ogni scontro scommetto la vita sull'essere più svelto. Un giorno la perderò, quella scommessa.",
		"La velocità è tutto quello che ho. Che basti anche stavolta.",
	},
	["cls.rogue.battle.w05.040"] = {
		"sorride, e per chi riceve quel sorriso non è mai buon segno.",
		"fa un breve ghigno, come davanti a una serratura che sa già come aprire.",
		"si illumina in volto, ed è la cosa peggiore che possa capitare al nemico.",
	},
	["cls.rogue.battle.w05.041"] = {
		"Per ogni passo che fai verso di me, io ne faccio uno di lato. Stammi dietro.",
		"Seguimi, se ci riesci. Quasi nessuno ci riesce.",
	},
	["cls.rogue.battle.w05.042"] = {
		"Prima o poi mi colpirai. Vediamo quanto ci mette il tuo prima o poi.",
		"Prima o poi ne metterai a segno uno. Io scommetto sul poi.",
	},
	["cls.rogue.battle.w05.043"] = {
		"Conta i colpi. Ogni cosa ha un ritmo, e il varco sta tra un battito e l'altro.",
		"Due colpi, un respiro, due colpi. Ecco. Quel respiro è mio.",
		"Tra un attacco e l'altro fa una pausa. Tutto la fa. Quella pausa è la mia porta.",
	},
	["cls.rogue.battle.w05.044"] = {
		"Non muoverti. Sto lavorando.",
		"Calma. È un lavoro di precisione.",
	},
	["cls.rogue.battle.w05.045"] = {
		"Cose affilate, mani svelte, pessime maniere. Piacere di conoscerti.",
		"Presentazioni: queste sono le mie lame, e sono molto maleducate.",
		"Ciao. Addio. Dirli tutti e due subito fa risparmiare tempo.",
	},
	["cls.rogue.battle.w05.046"] = {
		"gira a sinistra, poi torna a destra, senza mai fermarsi dove un colpo potrebbe arrivare.",
		"continua a scivolare fuori dalla linea d'attacco, e il nemico deve voltarsi ancora e ancora per non perderne le tracce.",
	},
	["cls.rogue.battle.w05.047"] = {
		"Oh, il tipo eroico. Cercherò di non rovinarti troppo la storia.",
		"Bella postura, mento alto. Si vede che non hai mai incontrato qualcuno come me.",
	},
	["cls.rogue.battle.w05.048"] = {
		"Spazi stretti, muri da ogni parte. Per me, una meraviglia.",
		"Angoli e corridoi. Questo è il mio genere di stanza.",
	},
	["cls.rogue.battle.w05.049"] = {
		"Teniamolo tra noi.",
		"Resta un nostro piccolo segreto, d'accordo?",
		"Non serve gridare. Nessun altro è invitato.",
	},
	["cls.rogue.battle.w05.050"] = {
		"Quel guizzo. Sta difendendo il lato sbagliato.",
		"Si copre in alto. Allora il basso è mio.",
	},
	["cls.rogue.buff.w05.001"] = {
		"Un formicolio sotto la pelle, come un respiro trattenuto che non si lascia andare. Di queste cose non mi fiderò mai del tutto, ma le prendo in prestito.",
		"Qualcosa mi ronza lungo le braccia per un attimo, poi si assesta. Non lo capisco. Non mi serve capirlo.",
	},
	["cls.rogue.buff.w05.002"] = {
		"Mi sento a meraviglia. Qualcuno metta al sicuro gli oggetti di valore.",
		"Oh, che bello. Adesso sono {g:pericoloso|pericolosa} e di buon umore. Combinazione rara.",
		"Una sensazione di solidità. Insolita, per me. Cercherò di non approfittarne in modo sconsiderato.",
	},
	["cls.rogue.buff.w05.003"] = {
		"flette le dita mentre l'effetto prende piede, come per provare un paio di guanti nuovi.",
		"sposta il peso da un piede all'altro, misurando la differenza con interesse professionale.",
		"fa scrocchiare le nocche una alla volta, come per svegliarle al cambiamento.",
	},
	["cls.rogue.buff.w05.004"] = {
		"Non durerà. Niente di ciò che è preso in prestito dura. Meglio spenderlo prima che svanisca.",
		"Un prestito, non un regalo. Lo faccio fruttare finché è ancora sul conto.",
		"Tempo in prestito, vigore in prestito. Prendere in prestito non mi è mai dispiaciuto.",
	},
	["cls.rogue.buff.w05.005"] = {
		"Bene. Mi terrà in piedi nel peggio.",
		"Bene così. {g:Pronto|Pronta} per quel che c'è dietro il prossimo angolo.",
		"Ecco. Nervi a posto. Avanti.",
	},
	["cls.rogue.buff.w05.006"] = {
		"Lo sento posarsi nelle giunture come olio caldo in un cardine. Tutto si muove come deve.",
		"Penetra come il calore nel cuoio freddo, e ogni cosa si piega come dovrebbe.",
	},
	["cls.rogue.buff.w05.007"] = {
		"si guarda le mani per un attimo, come se sospettasse che gliele abbiano sostituite con un paio migliore.",
		"prende un respiro lento e sembra crescere di un dito.",
	},
	["cls.rogue.buff.w05.008"] = {
		"Il cuore batte più regolare. Per me la regolarità vale più della forza.",
		"Più {g:saldo|salda} dentro. Un battito calmo è metà di ogni buon colpo.",
		"Polso più lento, mano più sicura. Non chiederei altro a nessun dono.",
	},
	["cls.rogue.buff.w05.009"] = {
		"Ah. Adesso i coltelli sembrano più leggeri. O mi si sono rinforzate le braccia. Una delle due.",
		"Che bello. E finirò per sprecarlo in qualche meschinità, me lo sento.",
	},
	["cls.rogue.buff.w05.010"] = {
		"Meglio, per un po'. Vorrei che il mondo avesse qualcosa del genere anche per quello che fa male dentro.",
		"Un sostegno, per ora. Le parti di me che fanno male davvero questo genere d'aiuto non lo accettano.",
	},
	["cls.rogue.buff.w05.011"] = {
		"Questa sì che è una bella sensazione. Andiamo a rovinare la giornata a qualcuno.",
		"Mi ha messo le molle nei piedi. Chiunque sia il prossimo, quasi mi fa pena.",
		"Ah. Mi sento in grado di scalare le mura di una città a mani nude. Non lo farò. Ma potrei.",
	},
	["cls.rogue.buff.w05.012"] = {
		"inspira piano mentre l'effetto attecchisce, poi lascia uscire il fiato senza un suono.",
		"resta immobile per un battito, come se ascoltasse qualcosa che accade sotto la pelle.",
		"socchiude gli occhi finché il cambiamento non si è assestato, poi torna alle sue faccende.",
	},
	["cls.rogue.buff.w05.013"] = {
		"Accetto qualunque aiuto che non arrivi con un discorso allegato.",
		"Un aiuto senza ramanzina in allegato. Abbastanza raro da gustarselo.",
	},
	["cls.rogue.buff.w05.014"] = {
		"Gli occhi mi sembrano più acuti, o così credo. In questo mestiere, credersi più svegli è già metà dell'esserlo.",
		"Tutto sembra un filo più nitido. Sarà l'effetto. Sarà l'umore. Li sfrutto tutti e due.",
	},
	["cls.rogue.buff.w05.015"] = {
		"Ottimo. Adesso, se qualcosa va storto, è di sicuro colpa di qualcun altro.",
		"Rinforzi addosso, preparativi fatti, e il piano resta comunque evitare di combattere davvero. Il meglio dei due mondi.",
	},
	["cls.rogue.buff.w05.016"] = {
		"prova di nuovo l'estrazione di ogni lama, come se il cambiamento potesse raggiungere anche loro.",
		"stringe una fibbia mentre l'effetto si assesta: un momento di calma non va mai sprecato.",
	},
	["cls.rogue.buff.w05.017"] = {
		"Adesso vengano pure. Continuerò a preferire che non mi vedano mai, ma vengano pure.",
		"Che arrivino pure i guai. Non che li cerchi, sia chiaro: li aspetto e basta.",
	},
	["cls.rogue.buff.w05.018"] = {
		"Un tepore piacevole nelle membra, come un focolare acceso dopo una lunga strada.",
		"Qualcosa di buono si deposita nelle ossa. Non chiederò cosa: me lo godo e basta.",
	},
	["cls.rogue.buff.w05.019"] = {
		"Ogni briciola aiuta. Ci sono scontri persi per una differenza più piccola di questa.",
		"Sono le piccole cose a vincere gli scontri. Questa è una piccola cosa. Approvo.",
	},
	["cls.rogue.buff.w05.020"] = {
		"si raddrizza, e qualcosa nel portamento passa dalla cautela a una calma pericolosa.",
		"solleva appena il mento, con l'aria di chi ha appena ricevuto carte migliori.",
	},
	["cls.rogue.buff.w05.021"] = {
		"Forza che non mi sono {g:guadagnato|guadagnata}. La userò comunque: gli scrupoli pesano, in viaggio.",
		"Non è merito mio, questo vigore in più. Lo spenderò senza sensi di colpa. Quasi senza.",
	},
	["cls.rogue.buff.w05.022"] = {
		"Se mi metto a brillare, ditemelo. Brillare fa malissimo agli affari.",
		"Si vede? Spero che non si veda. Nessuno si fida di un ladro che luccica.",
	},
	["cls.rogue.heal.w05.001"] = {
		"La morsa nel petto si allenta una tacca alla volta. La lascio fare, senza dire niente.",
		"Respiro meglio, adesso. Non mi ero {g:accorto|accorta} di quanto tenessi corto il fiato.",
		"L'aria arriva di nuovo fino in fondo. Strano come ci si dimentichi di sentirne la mancanza.",
	},
	["cls.rogue.heal.w05.002"] = {
		"Rimesso in sesto. Non nuovo, intendiamoci: usato, ma tenuto con cura.",
		"Ecco fatto. Di nuovo in grado di farmi sottovalutare.",
		"Ricucito tutto. Che resti agli atti: nemmeno un lamento.",
	},
	["cls.rogue.heal.w05.003"] = {
		"flette le dita una per una, come se le richiamasse in servizio contandole.",
		"scioglie le spalle con una rotazione lenta, e la rigidità abbandona la sua postura.",
		"muove la mascella da un lato all'altro, poi la serra: la faccenda del dolore è chiusa.",
	},
	["cls.rogue.heal.w05.004"] = {
		"Di nuovo {g:rattoppato|rattoppata}. Il corpo tiene il conto di queste cose, anche quando io non lo faccio.",
		"Ogni rammendo lascia una cucitura appena visibile. Ormai sono più cuciture che stoffa.",
	},
	["cls.rogue.heal.w05.005"] = {
		"Così va meglio. Allora, dove eravamo rimasti?",
		"Bene. Secondo round, e stavolta niente riguardi.",
		"Rattoppo fatto, e si riparte. Quel che viene dopo, che ne valga la pena.",
	},
	["cls.rogue.heal.w05.006"] = {
		"Qualche respiro in più, comprato. Spendili bene: un secondo lotto a buon prezzo non ci sarà.",
		"Questo mi compra tempo, non la vittoria. Non confondere le due cose.",
		"Bene. Ogni battito che recupero è un'occasione in più per chiudere la faccenda come si deve.",
	},
	["cls.rogue.heal.w05.007"] = {
		"si raddrizza in mezzo allo scontro, il colore che torna in viso, e rientra senza una parola.",
		"ritrova fiato, e il passo successivo è decisamente più svelto dell'ultimo.",
	},
	["cls.rogue.heal.w05.008"] = {
		"Adesso è tutto calmo, e mi rimetto in sesto. Buon momento per controllare l'equipaggiamento e contare cosa manca.",
		"Niente che m'insegua, e il dolore che sbiadisce. Mi prendo questo momento e ci resto un po'.",
		"Nessuna fretta, adesso, e il male che cala. È l'ora della parte noiosa: rimettere in ordine e ripartire.",
	},
	["cls.rogue.heal.w05.009"] = {
		"Sa di stivale passato per una palude. Però funziona.",
		"Vorrei scambiare due parole con chi ha deciso che le pozioni devono sapere di castigo.",
		"Stappata, ingoiata, rimpianta. In quest'ordine.",
	},
	["cls.rogue.heal.w05.010"] = {
		"La fiala vuota torna nella sacca. Il vetro vale qualcosa, e io non lascio tracce.",
		"Le fiale vuote me le tengo. Una bottiglia abbandonata dice a chiunque guardi che qui qualcuno era ferito.",
	},
	["cls.rogue.heal.w05.011"] = {
		"Quello che si era strappato si sta ricucendo, un prurito caldo da un capo all'altro. Affascinante, e un po' disgustoso.",
		"Il male si richiude come un borsello quando tiri i lacci. Lo ammirerei di più se non fosse il mio.",
	},
	["cls.rogue.heal.w05.012"] = {
		"Meglio. Niente storie. Muoviamoci.",
		"Tutto a posto. Sto bene. Nessuno faccia drammi.",
		"Tiene. Risparmiamoci i discorsi.",
	},
	["cls.rogue.heal.w05.013"] = {
		"Ancora un po' di vita in prestito. Cerco di non chiedermi a che scopo: la risposta cambia troppo spesso.",
		"Mi rimetto in sesto per poter tornare a rifare tutto. C'è una barzelletta, in questo, e il protagonista sono io.",
	},
	["cls.rogue.heal.w05.014"] = {
		"prova qualche passo sul posto, con un nuovo molleggio, e sembra in silenzio {g:soddisfatto|soddisfatta}.",
		"fa ruotare il collo finché qualcosa scrocchia, poi annuisce come se avesse chiuso un affare.",
	},
	["cls.rogue.heal.w05.015"] = {
		"Le mani di nuovo ferme. Conta più di tutto il resto: con le mani che tremano, quelli come me si fanno prendere.",
		"Il tremito è sparito dalle dita. Il resto può guarire con comodo.",
		"Dita di nuovo sciolte e sicure. Chi fa il mio mestiere con le mani intorpidite è solo qualcuno vestito di scuro.",
	},
	["cls.rogue.heal.w05.016"] = {
		"Ah, così sì. Acqua in bocca con chi mi crede invincibile.",
		"Molto meglio. La mia fama di chi non si fa mai male resta intatta, purché nessuno parli.",
	},
	["cls.rogue.heal.w05.017"] = {
		"Il dolore parla. Adesso che è ridotto a un borbottio, capisco cosa diceva: sul fianco sinistro ho abbassato la guardia.",
		"Col dolore attutito posso ripensarci con calma. Troppa lentezza nella girata. Preso nota.",
	},
	["cls.rogue.heal.w05.018"] = {
		"chiude gli occhi per la durata di un lungo respiro, e li riapre più attenti.",
		"torna a poggiare il peso su entrambi i piedi, dimenticata la cautela con cui risparmiava un fianco.",
	},
	["cls.rogue.heal.w05.019"] = {
		"Mi sento quasi di nuovo una persona civile.",
		"Guarda un po'. Il colore torna sulle guance, i coltelli tornano in mano.",
		"Meglio. Per un paio di minuti potrei perfino essere di compagnia.",
	},
	["cls.rogue.heal.w05.020"] = {
		"Quanto basta. Ed è l'unica misura di cui mi fido davvero.",
		"Non al meglio, ma abbastanza per finire quel che ho cominciato.",
	},
	["cls.rogue.heal.w05.021"] = {
		"Il mio corpo mi ha perdonato. È più generoso della maggior parte della gente che conosco.",
		"Il dolore se n'è andato, la dignità è ancora in attesa.",
		"I dolori fanno i bagagli e se ne vanno. Zoppica solo l'orgoglio.",
	},
	["cls.rogue.heal.w05.022"] = {
		"approfitta della tregua per risistemare una lama nel fodero, gli occhi già sulla prossima faccenda.",
		"si spazzola la polvere da una manica con dita svelte, il dolore a quanto pare già archiviato.",
	},
	["cls.rogue.heal.w05.023"] = {
		"Un minuto. Poi si riparte, più in silenzio stavolta.",
		"Sistemato. La prossima volta il terreno lo scelgo io.",
	},
	["cls.rogue.heal.w05.024"] = {
		"Il cuore correva verso una porta che non ho intenzione di varcare, per ora. Adesso rallenta.",
		"Il limite era più vicino di quanto la mia faccia abbia lasciato vedere. Il cuore lo sa: si sta calmando solo adesso.",
	},
	["cls.rogue.heal.w05.025"] = {
		"Un calore che si allarga dal centro, come il primo sorso di qualcosa di forte, senza il mal di testa del giorno dopo.",
		"Un bel tepore che sale da dentro. Magari tutto ciò che fa bene fosse così piacevole.",
	},
	["cls.rogue.heal.w05.026"] = {
		"Un sorso e torno in gioco. Ti servirà un piano migliore.",
		"Barare? Si chiama prevedere. Informati.",
	},
	["cls.rogue.heal.w05.027"] = {
		"Quando mi rimetto in sesto mi volto sempre un po'. Le ferite dicono alla gente dove sei debole.",
		"Guarire è una faccenda privata. Un dolore mostrato è un dolore che qualcuno si ricorda.",
	},
	["cls.rogue.heal.w05.028"] = {
		"fa un piccolo cenno soddisfatto a nessuno in particolare, come chi approva un lavoro ben fatto su di sé.",
		"si dà due colpetti sul petto, come si ringrazia un cavallo affidabile.",
	},
	["cls.rogue.heal.w05.029"] = {
		"Mi faccio ancora male più spesso di quanto vorrei. I più svelti imparano a sanguinare meno; io sto ancora imparando.",
		"Ogni graffio insegna la stessa lezione, e piano piano comincio ad ascoltarla: andarsene prima del colpo, non dopo.",
	},
	["cls.rogue.heal.w05.030"] = {
		"Tutto questo tempo nel mestiere, e il guarire mi sorprende ancora. Il corpo vuole andare avanti con più ostinazione di me.",
		"Tante ferite e tante guarigioni che ormai conosco l'ordine in cui le cose tornano: il fiato, poi le mani, poi il coraggio.",
	},
	["cls.rogue.heal.w05.031"] = {
		"Ti toccherà rifare tutto da capo. Spero che tu abbia fiato.",
		"Tutto annullato, fino all'ultimo graffio. Ricomincia.",
	},
	["cls.rogue.heal.w05.032"] = {
		"Forse lascerà un segno. Non mi dispiacciono i segni: sono l'unico registro che tengo.",
		"Un'altra linea sottile per la collezione. Non le conto: mi assicuro solo che ci sia posto.",
	},
	["cls.rogue.heal.w05.033"] = {
		"si siede sui talloni per un momento, in ascolto dei dintorni mentre il dolore defluisce.",
		"resta immobile mentre il dolore svanisce: si muovono solo gli occhi, il resto del corpo finge di non esserci.",
	},
	["cls.rogue.heal.w05.034"] = {
		"Mh. Questo ha smussato il peggio.",
		"Basta così. Il dolore è una condizione di lavoro, non una scusa.",
	},
	["cls.rogue.heal.w05.035"] = {
		"Amaro, poi caldo, poi più niente. Mi piacerebbe sapere cosa c'è dentro, e sospetto che sia meglio di no.",
		"Erbe, qualcosa di minerale e un retrogusto che preferisco non nominare. Gli alchimisti tengono i segreti meglio di me.",
	},
	["cls.rogue.muse.w05.001"] = {
		"Prima gli stivali. Una suola morbida, consumata sulla forma del mio piede, lavora più di qualunque lama io possieda.",
		"Un mantello lo rattoppo senza nemmeno guardare, ma per domare un paio di stivali nuovi ci vuole una settimana. Fino ad allora cammino come un carretto.",
		"Le spade si prendono le canzoni, gli stivali si prendono il lavoro. So bene quali salverei per primi da un incendio.",
	},
	["cls.rogue.muse.w05.002"] = {
		"Prima il bordo esterno del piede, poi ci fai rotolare sopra il peso. Migliaia di passi imparati così, e adesso non so più camminare normalmente nemmeno se ci provo.",
		"Il tallone a terra è roba per chi non ha niente da nascondere. Io appoggio il taglio del piede senza pensarci, anche quando attraverso una stanza vuota.",
	},
	["cls.rogue.muse.w05.003"] = {
		"Le mie monete viaggiano avvolte in un ritaglio di stoffa. Un borsello che tintinna è un borsello che fa la spia.",
		"So fino all'ultimo rame quanto porto addosso, e non per avidità. Le monete sciolte sbatacchiano, e sbatacchiare è una forma di pettegolezzo.",
		"Ogni fibbia imbottita, ogni fermaglio legato stretto. Il metallo che porto addosso non ha il permesso di parlare, se non glielo do io.",
	},
	["cls.rogue.muse.w05.004"] = {
		"Tutti pensano che il mestiere vesta di nero. Il nero risalta su quasi tutto. Grigio, marrone, il colore del fango vecchio: è quello che passa inosservato.",
		"Il nero pieno è per chi vuole sembrare pericoloso. Io preferisco somigliare a un muro, a un ceppo, a un mucchio di sacchi.",
	},
	["cls.rogue.muse.w05.005"] = {
		"Il cuoio secco scricchiola. Il mio lo ungo come altri strigliano un cavallo: spesso, con calma, e con un po' d'affetto.",
		"Uno scricchiolio alla spalla, così lieve che nessun altro lo sentirebbe. Più tardi il cuoio avrà il suo olio, e io la mia pace.",
	},
	["cls.rogue.muse.w05.006"] = {
		"Ho lavorato sodo su una faccia che nessuno ricorda: gradevole, comune, vagamente annoiata. È il miglior travestimento che ho, e non mi è costato niente.",
		"Niente cicatrici in vista, niente colori accesi, niente da descrivere dopo. Se un testimone dice 'qualcuno, mi pare', ho lavorato bene.",
		"Il trucco non è nascondersi. È essere talmente ordinari che lo sguardo ti scivola addosso come l'acqua sulla tela cerata.",
	},
	["cls.rogue.muse.w05.007"] = {
		"Una lanterna è una cosa onesta. Ti dice esattamente dove non metterti.",
		"Ogni luce fa una promessa su dove cadrà il buio. Su quelle promesse ci ho costruito una vita intera.",
		"Dove finisce la luce della lanterna c'è una linea tracciata apposta per me. Non la oltrepasso mai per caso.",
	},
	["cls.rogue.muse.w05.008"] = {
		"La folla è il miglior riparo che esista. Muoviti alla sua velocità, guarda dove guarda lei, e sei solo un'altra foglia sul fiume.",
		"La gente crede che per nascondersi servano angoli bui. Dammi piuttosto un mercato affollato: cento facce, e nessuna che guarda la mia.",
	},
	["cls.rogue.muse.w05.009"] = {
		"Conosco una dozzina di modi per uscire da una stanza senza che nessuno se ne accorga. A restarci, invece, non ho mai imparato davvero.",
		"Sgattaiolare via è facile, potrei farlo nel sonno. Restare, sedermi, lasciare che qualcuno mi guardi per un po': quella sì che è una serratura difficile.",
		"In qualunque stanza trovo l'uscita prima ancora di trovare una sedia. Dovrebbe preoccuparmi più di quanto mi preoccupi.",
	},
	["cls.rogue.muse.w05.010"] = {
		"La rabbia fa rumore. La mia la lascio sulla porta come gli stivali infangati, e la riprendo all'uscita se ne ho ancora voglia.",
		"Testa calda, passo pesante. Più sono {g:arrabbiato|arrabbiata}, più mi costringo a muovermi piano e in silenzio.",
	},
	["cls.rogue.muse.w05.011"] = {
		"La paura non se ne va mai davvero. Le ho solo insegnato a sussurrare, e a sussurrare cose utili.",
		"Un po' di timore tiene leggeri i passi. Il giorno che smetto di avere paura divento {g:distratto|distratta}, e chi si distrae dura poco.",
		"Paura? Sempre, un po'. È il filo teso sotto ogni passo silenzioso, e se si spezzasse mi mancherebbe.",
	},
	["cls.rogue.muse.w05.012"] = {
		"Dicono che un colpo alle spalle sia disonorevole. Anche perdere lo è, e dura molto più a lungo.",
		"Gli scontri leali sono per chi può permettersi di perderli. Io prendo l'angolazione che mi capita e i bei discorsi li lascio agli altri.",
	},
	["cls.rogue.muse.w05.013"] = {
		"La gente pensa che muoversi di soppiatto sia da vigliacchi. Provino loro a stare a due passi da qualcosa che li ucciderebbe, senza respirare e senza scappare.",
		"C'è un coraggio che nessuno mette in musica: restare immobili mentre il pericolo ti passa accanto, tanto vicino da poterlo toccare.",
	},
	["cls.rogue.muse.w05.014"] = {
		"Essere {g:sottovalutato|sottovalutata} è un regalo. Lo scarto con calma, e non dico mai grazie.",
		"Che mi credano pure {g:innocuo|innocua}, {g:noioso|noiosa}, nemmeno da tenere d'occhio. Li correggerò più avanti, e in fretta.",
		"Nessuno ha paura di chi se ne sta zitto in fondo. È il mio posto preferito.",
	},
	["cls.rogue.muse.w05.015"] = {
		"Fortuna? La fortuna è solo preparazione che nessuno ha visto.",
		"Mi chiamano {g:fortunato|fortunata}. Io lo chiamo controllare due volte le assi del pavimento.",
	},
	["cls.rogue.muse.w05.016"] = {
		"Mai correre quando basta camminare. Correre è una confessione.",
		"Rallenta. Nessuno guarda due volte chi ha l'aria annoiata.",
	},
	["cls.rogue.muse.w05.017"] = {
		"Non sto sgattaiolando. Sto camminando con riguardo.",
		"Non è strisciare. È buona educazione, con le suole morbide.",
		"Di soppiatto? Ma no. Faccio solo pochissimo chiasso quando arrivo.",
	},
	["cls.rogue.muse.w05.018"] = {
		"La gente rumorosa ti racconta tutto di sé. Quella silenziosa ti avverte soltanto di fare attenzione.",
		"Tieni d'occhio chi non parla. Chi chiacchiera è occupato; chi tace sta contando.",
	},
	["cls.rogue.muse.w05.019"] = {
		"Prima di cena posso essere tre persone diverse. Il difficile è ricordarsi quale delle tre ha dei debiti.",
		"Un'altra andatura, un'altra voce, un altro modo di reggere la tazza, ed eccomi diventare qualcun altro. Di solito qualcuno più educato.",
	},
	["cls.rogue.muse.w05.020"] = {
		"Calma. Se volessi il tuo borsello, ti staresti già chiedendo dove l'hai lasciato.",
		"Smettila di stringerti le tasche. Così mi fai solo vedere quale conta.",
	},
	["cls.rogue.muse.w05.021"] = {
		"Oggi avrei potuto essere più crudele, e non l'ho fatto. Tengo il conto, in silenzio, di quelle volte. È l'unico conto di cui vado {g:fiero|fiera}.",
		"La via rapida è quella gentile, quasi sempre. Quando ce n'è una che non chiede nessuna lama, mi piace prenderla, e non lo racconto a nessuno.",
	},
	["cls.rogue.muse.w05.022"] = {
		"Piedi silenziosi e mani svelte: questo è il mestiere. Cosa ci faccio è affar mio, e certi giorni è perfino onesto.",
		"Un buon fabbro di serrature e un buon scassinatore hanno imparato esattamente le stesse lezioni. La differenza sta soprattutto in chi paga, e quando.",
	},
	["cls.rogue.muse.w05.023"] = {
		"Saper cadere è metà del mestiere. Ti sciogli, rotoli, e non litighi mai col terreno: vince sempre lui.",
		"Mento dentro, offri la spalla, continua a rotolare. Una buona caduta costa un livido. Una caduta rigida costa una settimana.",
	},
	["cls.rogue.muse.w05.024"] = {
		"Il buio è sopravvalutato. Una strada affollata, tutta commissioni e gomitate, nasconde più gente di qualunque vicolo.",
		"Tutti tengono d'occhio gli angoli bui. Nessuno guarda chi passa in piena vista con una cassa in spalla.",
	},
	["cls.rogue.muse.w05.025"] = {
		"Le guardie sono facili: credono ai loro occhi. Il problema sono le bestie. Un lupo crede al suo naso, e contro un naso non ho difese.",
		"Prima di tutto guardo da che parte va l'aria. Gli occhi si possono ingannare. I nasi portano rancore.",
		"Con l'aria in faccia sono un fantasma. Con l'aria alle spalle, ogni cane nel raggio di un miglio sa cos'ho mangiato a cena.",
	},
	["cls.rogue.muse.w05.026"] = {
		"La prima cosa che imparo in qualunque casa è quale asse del pavimento canta. Tutto il resto può aspettare.",
		"Le scale scricchiolano al centro e tacciono ai bordi. Non me l'ha insegnato nessuno: ho solo ascoltato un'infinità di scale.",
	},
	["cls.rogue.muse.w05.027"] = {
		"Gli altri vedono un muro. Io vedo un tubo di scolo, due pietre smosse e un davanzale. Una scala, in fondo, solo messa male.",
		"I muri non esistono. Esistono solo scale che non mi sono ancora state presentate.",
		"Un cancello chiuso a chiave è solo un invito a guardare più da vicino i cardini.",
	},
	["cls.rogue.muse.w05.028"] = {
		"Non riesco a smettere di notare. Un bottone che manca, fango fresco su uno stivale, un anello al dito sbagliato. Certi giorni darei molto per guardare una cosa e non vederci niente.",
		"I miei occhi non riposano. Contano uscite, tasche, occhiate. Anche quando li supplico di darmi un po' di pace, continuano a tenere il conto.",
	},
	["cls.rogue.muse.w05.029"] = {
		"Un sassolino nello stivale. Adesso. Fra tutti i momenti che poteva scegliere.",
		"Qualcosa mi sta risalendo la manica, e io non posso muovermi. Questo mestiere ha i suoi giorni gloriosi, e oggi non è uno di quelli.",
	},
	["cls.rogue.muse.w05.030"] = {
		"Non è invisibilità. Chiunque mi guardasse dritto, abbastanza da vicino, mi vedrebbe. Tutta l'arte sta nel non dargliene motivo.",
		"Essere nascosti vuol dire solo non essere notati. Avvicinati troppo, muoviti troppo in fretta, e il trucco si sfalda come carta bagnata.",
	},
	["cls.rogue.muse.w05.031"] = {
		"La lentezza è il prezzo per non essere visti. Mi muovo come miele freddo, e il resto del mondo non mi aspetta.",
		"Ogni muscolo teso a metà, ogni passo una piccola decisione. Un'ora così mi stanca più di una corsa da un capo all'altro di una valle.",
		"Nascosti vuol dire lenti, e lenti vuol dire indolenziti. Nessuno racconta quanto bruci, dopo un po', camminare {g:chinato|chinata} e con prudenza.",
	},
	["cls.rogue.muse.w05.032"] = {
		"Da qui vedo tutti e nessuno vede me. Sembra potere. Il più delle volte somiglia a stare fuori da una finestra.",
		"La gente è diversa quando si crede sola. Più tenera, più sciocca, più triste. Mi sento sempre un po' {g:ladro|ladra} anche di questo.",
	},
	["cls.rogue.muse.w05.033"] = {
		"Ogni passo scelto a mano. Non la ghiaia, non l'asse smossa, non il rametto. Qualcosa di morbido, qualcosa di solido, poi il successivo.",
		"Punta, prova, peso. Punta, prova, peso. Contare tiene onesti i piedi.",
	},
	["cls.rogue.muse.w05.034"] = {
		"Un attimo prima che qualcuno sappia che sono qui, il mondo intero sembra trattenersi insieme a me. Per quell'attimo darei molto.",
		"Senza essere {g:visto|vista}, sono una domanda che nessuno ha ancora pensato di fare. Mi piace essere quella domanda.",
		"Nessuno sa che sono qui. Per un po', tutto quello che succederà dopo spetta a me deciderlo.",
	},
	["cls.rogue.muse.w05.035"] = {
		"si immobilizza del tutto, in ascolto, e riprende a muoversi solo quando è {g:certo|certa} che niente stia ascoltando a sua volta.",
		"si appiattisce contro il riparo più vicino e aspetta senza muovere un muscolo, paziente come un sasso.",
	},
	["cls.rogue.muse.w05.036"] = {
		"si muove lungo i margini delle cose, {g:inosservato|inosservata}, e il mondo continua a badare ai fatti suoi come se non fosse passato nessuno.",
		"avanza basso e senza fretta, un'increspatura silenziosa all'angolo dell'occhio di nessuno.",
	},
	["cls.rogue.muse.w05.037"] = {
		"saggia il terreno davanti con la punta dello stivale prima di affidargli il proprio peso.",
		"si ferma a metà passo, il piede sollevato, in ascolto, poi lo appoggia in un punto appena diverso.",
	},
	["cls.rogue.muse.w05.038"] = {
		"abbraccia i dintorni con un'unica occhiata senza fretta: il riparo più vicino, la via d'uscita più vicina, il paio d'occhi più vicino.",
		"si guarda intorno con un'aria svagata che non si lascia sfuggire assolutamente niente.",
	},
	["cls.rogue.muse.w05.039"] = {
		"stringe una cinghia che non era allentata, poi la ricontrolla, per scrupolo.",
		"sposta il fodero sul fianco della larghezza di un dito, e finalmente ha l'aria {g:soddisfatto|soddisfatta}.",
	},
	["cls.rogue.muse.w05.040"] = {
		"resta così a lungo senza muoversi che chiunque passasse dovrebbe guardare due volte per accertarsi che lì ci sia qualcuno.",
		"si cala in un'immobilità così completa da sembrare non tanto un'attesa quanto un appartenere al luogo.",
		"si confonde con l'ambiente al punto che una falena potrebbe posarsi sulla sua manica senza scomporsi.",
	},
	["cls.rogue.muse.w05.041"] = {
		"tiene un coltellino in equilibrio sulla punta di un dito per un lungo istante, poi lo rinfodera senza il minimo fruscio d'acciaio.",
		"fa girare un coltello attorno a un dito, lo riprende per l'impugnatura e lo ripone come se niente fosse.",
	},
	["cls.rogue.muse.w05.042"] = {
		"si tasta una tasca, poi un'altra, poi una terza, e pare rassicurarsi per quello che ci trova ancora.",
		"conta qualcosa al tatto dentro un sacchetto, le labbra che si muovono senza suono, e a quanto pare il totale torna.",
	},
	["cls.rogue.muse.w05.043"] = {
		"Mi fido senza riserve di tre cose: un cardine ben oliato, una serratura fatta bene e le mie due mani. Con le persone ci metto di più.",
		"Cardini, serrature e coltelli non mi hanno mai mentito. Le persone hanno precedenti peggiori, e io sono una di loro.",
	},
	["cls.rogue.muse.w05.044"] = {
		"Ogni serratura è la piccola speranza di qualcuno di tenere al sicuro qualcosa. Anche quando ne apro una, cerco di ricordarmelo.",
		"Dietro ogni serratura c'era una persona in pensiero. Mi piace credere di sentire quella pena da quanto l'ha voluta dura.",
	},
	["cls.rogue.muse.w05.045"] = {
		"Gente mai vista mi consegna le sue scatole chiuse a chiave e si fida che gliele restituisca. Aperte, per giunta. È stranamente commovente.",
		"Si sparge la voce che so aprire le cose. D'un tratto tutti hanno una scatoletta col coperchio bloccato e una faccia piena di speranza.",
	},
	["cls.rogue.muse.w05.046"] = {
		"Attrezzi da scasso, li chiamano. Io preferisco 'kit di persuasione'.",
		"Li vendono come arnesi da ladro. Che maleducazione. Io li uso soprattutto su forzieri di cui nessuno trova più la chiave.",
	},
	["cls.rogue.muse.w05.047"] = {
		"Le cose che la gente si porta dietro. Un cucchiaio storto, mezzo biscotto, un bottone spaiato. Ogni tasca è un piccolo museo malinconico.",
		"Ho smesso di aspettarmi tesori dalle tasche. Pelucchi, un rame, un dente avvolto in uno straccio. Qualcuno voleva bene a quel dente.",
	},
	["cls.rogue.muse.w05.048"] = {
		"Per sfilare qualcosa da una tasca smetti per un attimo di essere una persona. Diventi uno spiffero, uno sfioramento di stoffa, una cosa per cui nessuno si volta.",
		"La mano entra mentre l'altro espira. Mai mentre inspira: quando si prende fiato, si nota tutto.",
	},
	["cls.rogue.muse.w05.049"] = {
		"Un colpetto dietro l'orecchio e un bel sonnellino. È la cosa più gentile che faccio, e nessuno mi ringrazia mai.",
		"Tramortire qualcuno è una gentilezza sottovalutata. Nessuno si fa male, e qualcuno si gode un riposo di cui aveva gran bisogno.",
	},
	["cls.rogue.muse.w05.050"] = {
		"Schivare a quel modo non è magia. È il corpo che si rifiuta, in gran fretta, di stare dove sta per abbattersi il guaio.",
		"Se serve, per un po' riesco a rendermi impossibile da toccare. Poi l'effetto svanisce, e conviene che io sia altrove.",
	},
	["cls.rogue.muse.w05.051"] = {
		"Lo scatto è l'unico momento in cui mi concedo di essere {g:rumoroso|rumorosa} e {g:sgraziato|sgraziata}. Gomiti, polvere, nessuna dignità. Funziona.",
		"Tutto questo esercizio per muovermi in silenzio, e a volte la risposta è correre come una lepre spaventata.",
	},
	["cls.rogue.muse.w05.052"] = {
		"Sparire costa un pizzico di polvere lampo e un po' d'orgoglio. La polvere la compro a sacchetti. All'orgoglio ho imparato a rinunciare.",
		"Uno sbuffo di polvere e non ci sono più, in pieno scontro, come se il pavimento mi avesse {g:inghiottito|inghiottita}. Non ho mai smesso di trovarlo un po' buffo.",
	},
	["cls.rogue.muse.w05.053"] = {
		"Polvere accecante, piegata nella carta, tenuta all'asciutto. La controllo più spesso del borsello.",
		"Un pizzico negli occhi mi compra lo spazio che mi serve. Crudele, forse, ma più gentile di quasi tutte le alternative.",
	},
	["cls.rogue.muse.w05.054"] = {
		"Quasi tutti i problemi sono solo teste girate dalla parte sbagliata. Un sassolino lanciato nel punto giusto le fa voltare, e il problema se ne va a controllare.",
		"Un rumorino laggiù, e tutti gli occhi vanno laggiù. La gente obbedisce a un tonfo con una docilità meravigliosa.",
	},
	["cls.rogue.muse.w05.055"] = {
		"Chi lancia incantesimi mi detesta. Sarà che non ama essere interrotto a metà parola da uno stivale.",
		"Niente zittisce un incantesimo come un calcio ben assestato. Maleducato, lo so. Efficace, so anche questo.",
	},
	["cls.rogue.muse.w05.056"] = {
		"Dopo le fiale mi lavo le mani due volte, e poi una terza per scaramanzia. Il mestiere perdona tanti errori, ma non quello.",
		"Tappi ben premuti, fiale avvolte negli stracci, mai nella stessa tasca del cibo. Il veleno è un mestiere di piccole abitudini prudenti.",
	},
	["cls.rogue.muse.w05.057"] = {
		"Un pugnale ti chiede di avvicinarti e di fare sul serio. Una spada ti concede un po' di distanza. In ogni caso il lavoro è lo stesso: trovare lo spiraglio.",
		"Lama corta o lunga, non è mai davvero questione di filo. È questione di dove va, di quando, e se l'hanno vista partire.",
	},
	["cls.rogue.muse.w05.058"] = {
		"Affilo le lame poco e spesso, come altri canticchiano. Tiene occupate le mani e quieta la testa.",
		"Qualche passata sulla cote ogni volta che mi siedo. Non perché ne abbia bisogno la lama. Perché ne ho bisogno io.",
		"Il sibilo della cote lungo il filo è l'unica ninna nanna di cui mi fido.",
	},
	["cls.rogue.muse.w05.059"] = {
		"Sento un nome una volta e mi resta, insieme alla voce che l'ha pronunciato e a dove guardava, in quel momento, chi parlava.",
		"Nomi, facce, l'ordine in cui la gente entra in una stanza. La mia memoria trattiene tutto, che io glielo chieda o no.",
	},
	["cls.rogue.muse.w05.060"] = {
		"Non ci crederesti, quante cose vanno zittite quando ti nascondi: ginocchia che schioccano, una cintura che scricchiola, una risata che vuole uscire nel momento peggiore.",
		"La cosa più rumorosa di me non sono mai i piedi. È la tosse che tengo da parte, o la battuta che mi è appena venuta in mente.",
	},
	["cls.rogue.muse.w05.061"] = {
		"Sono una compagnia splendida. Chiedetelo a chiunque si sia accorto che c'ero.",
		"Dicono che sia un piacere avermi intorno. Quei pochi che saprebbero dire dove stavo.",
	},
	["cls.rogue.muse.w05.062"] = {
		"Prendere le cose è facile. Rimetterle a posto senza che nessuno se ne accorga: quello sì che è un numero da esibire, e non posso esibirlo a nessuno.",
		"A volte restituisco quel che ho sfilato, giusto per tenere oneste le mani. Nemmeno di questo si accorge mai nessuno.",
	},
	["cls.rogue.muse.w05.063"] = {
		"Il silenzio non è vuoto. Ha una venatura, come il legno, e se ti muovi seguendola nessuno ti sente.",
		"Esistono cento tipi di silenzio. Il trucco è intonarsi a quello in cui ti trovi.",
		"Il rumore è una stoffa piena di buchi. Passa attraverso i buchi e nessuno sente niente.",
	},
	["cls.rogue.muse.w05.064"] = {
		"In questo mestiere non c'è un'ultima lezione. Ogni serratura, ogni guardia, ogni folla mi insegna qualcosa, di solito dopo avermi messo in imbarazzo.",
		"Il giorno che mi crederò abbastanza {g:bravo|brava} sarà il giorno che qualcuno mi acchiappa. Così continuo a credere di non esserlo.",
	},
	["cls.rogue.muse.w05.065"] = {
		"Prima di qualunque lavoro delicato mi sgranchisco le dita, una per una, come un musicista prima di suonare. Mani rigide sono mani rumorose.",
		"Le mie mani sono la cosa più preziosa che ho. Unghie corte, nocche sciolte, e mai, per nessuna ragione, un pugno contro un muro.",
	},
	["cls.rogue.muse.w05.066"] = {
		"Un pezzo di cordino sottile, un po' di cera, un ritaglio di stoffa scura, qualche rame per il pane o per la fortuna. Lo zaino è piccolo, ma ogni suo angolo ha una ragione.",
		"Viaggiare abbastanza leggeri da arrampicarsi, abbastanza carichi da cavarsela. Riordino lo zaino più spesso di quanto la gente riordini le proprie idee.",
	},
	["cls.rogue.muse.w05.067"] = {
		"Una buona giornata, secondo il mio metro: nessuno mi ha guardato due volte, e io ho guardato tutto.",
		"Piaceri semplici. Una porta che si apre senza un suono. Una folla che si scosta senza accorgersene. Uno sgabello in un angolo, con la vista sull'ingresso.",
	},
	["cls.rogue.muse.w05.068"] = {
		"Nessuno ti avverte di quanto sia noioso questo mestiere. Per ogni attimo di sangue freddo ci sono ore passate {g:accucciato|accucciata} a pensare al pranzo.",
		"Le canzoni non parlano dell'attesa. E nemmeno del crampo al polpaccio, che è quasi tutto quello che mi resta in mente.",
	},
	["cls.rogue.muse.w05.069"] = {
		"Certe cose che ho fatto preferirei non spiegarle. Altre sono state gentili, e nemmeno quelle le ha viste nessuno. Spero che pesino più o meno uguale.",
		"Le mie buone azioni sono silenziose quanto quelle cattive. Se qualcuno, chissà dove, tiene i conti, spero che abbia la vista acuta.",
	},
	["cls.rogue.muse.w05.070"] = {
		"Sì, porto dei coltelli. Più d'uno. No, non puoi vederli. È proprio questo il senso di portarli così.",
		"Tutti vogliono sapere quante lame ho addosso. La risposta onesta è: una in più di quelle che hai trovato.",
	},
	["cls.rogue.muse.w05.071"] = {
		"Parla meno, ascolta di più, vattene prima di quanto chiunque si aspetti. Tutto il metodo è qui.",
		"Non spiegare, non vantarti, non indugiare. Quel che avanza è fortuna.",
	},
	["cls.rogue.muse.w05.072"] = {
		"Ovunque io sia, una parte di me sta già scegliendo dove nascondermi se servisse. Non credo che si spenga mai.",
		"Ho il sonno leggero e dormo con la faccia verso la porta. Il riposo, per me, è una cosa da fare con un orecchio aperto.",
	},
	["cls.rogue.muse.w05.073"] = {
		"Ho passato così tanto tempo a guardare vivere gli altri che a volte dimentico di avere il permesso di farlo anch'io.",
		"Ogni vita che osservo da un angolo sembra un po' più calda di come la mia si sente da dentro. Probabilmente è solo questione di prospettiva.",
		"Conosco le abitudini di cento sconosciuti e il nome di pochissimi amici. Bel baratto, davvero.",
	},
	["cls.rogue.muse.w05.074"] = {
		"Non sono gentile. Sono {g:silenzioso|silenziosa}. La gente confonde le due cose una volta sola.",
		"Parlare piano non vuol dire essere {g:tenero|tenera}. Chiedetelo a chi ha voluto verificare la differenza.",
	},
	["cls.rogue.muse.w05.075"] = {
		"Le mani ferme si allenano, non nascono così. Le mie un tempo tremavano. Adesso tremano solo dopo, dove nessuno guarda.",
		"Il segreto coi nervi è lasciarli parlare più tardi. Durante, sono di pietra. Dopo, ho il diritto di sedermi.",
	},
	["cls.rogue.muse.w05.076"] = {
		"fa ruotare le spalle e piega le dita una alla volta, come chi si prepara ad aprire qualcosa di molto delicato.",
		"non fa schioccare le nocche, non si schiarisce la voce, eppure in qualche modo dà l'impressione di prepararsi.",
	},
	["cls.rogue.muse.w05.077"] = {
		"Mi chiamano {g:ladro|ladra}, come se fosse una vita spericolata. Quasi tutte le mie giornate le passo a essere {g:prudentissimo|prudentissima}.",
		"Non c'è niente di brigantesco nel contare le assi del pavimento. Semmai sono la persona più ordinata che conosca.",
	},
	["cls.rogue.muse.w05.078"] = {
		"Un'armatura di piastre completa fa il rumore di una cucina che rotola giù per le scale. Ogni volta che la sento faccio una smorfia per chi ci sta dentro.",
		"Chi lancia incantesimi ronza, i guerrieri sferragliano. Io sono quella presenza che nessuno sente, e mi va benissimo così.",
	},
	["cls.rogue.muse.w05.079"] = {
		"Se faccio bene questo lavoro, nessuno racconterà mai una storia su di me. Certi giorni è una consolazione, certi altri no.",
		"Il lavoro migliore non lascia racconti. Ho fatto pace con l'essere una nota a margine che nessuno ha scritto.",
		"Le canzoni si scrivono su chi si è fatto vedere. Io ho scelto l'altro genere di vita, e quasi sempre lo sceglierei di nuovo.",
	},
	["cls.rogue.muse.w05.080"] = {
		"Mani rapide, decisioni lente. Se le inverti, non avrai l'occasione di rimetterle a posto.",
		"Affretta la lama, mai la scelta. È nella scelta che quasi tutti sbagliamo.",
	},
	["cls.rogue.muse.w05.081"] = {
		"Ogni tanto pesto un po' i piedi apposta, solo per sentirmi arrivare come una persona qualunque.",
		"Di quando in quando è riposante fischiettare, strascicare gli stivali e far sapere a tutto il mondo che sto arrivando.",
	},
	["cls.rogue.muse.w05.082"] = {
		"Da qui potrei legare insieme i lacci degli stivali di qualcuno, e non se ne accorgerebbe mai. Non lo farò. Probabilmente.",
		"Nessuno mi vede, e ho tutto questo tempo a disposizione. È difficilissimo non combinare qualche sciocchezza.",
		"Nessuno mi nota, e mi prudono le mani dalla voglia di spostare qualcosa. Un cappello, magari. Una sedia, qualche dito più a sinistra.",
	},
	["cls.rogue.muse.w05.083"] = {
		"Al riparo dagli sguardi. Ora le domande, in ordine: cosa guarda, cosa ascolta, e cosa c'è fra me e dove sto andando.",
		"Non essere {g:visto|vista} è solo l'inizio. Poi viene il percorso, poi il momento giusto, poi la pazienza di aspettare che combacino.",
	},
	["cls.rogue.muse.w05.084"] = {
		"La fiducia è l'unica cosa che non riesco a sfilare a nessuno. Quando me la danno spontaneamente, la porto come vetro sottile.",
		"Potrei prendere quasi tutto a quasi chiunque. Non la fiducia. Quella va data, ed è per questo che la custodisco con tanta cura.",
	},
	["cls.rogue.muse.w05.085"] = {
		"aggira un punto che avrebbe scricchiolato, senza aver mai abbassato lo sguardo per trovarlo.",
		"ferma con due dita una fibbia allentata prima che tintinni, senza rompere il passo.",
	},
	["cls.rogue.muse.w05.086"] = {
		"Conta le persone in una stanza prima di contare qualunque altra cosa.",
		"Prima gli occhi, poi le porte, poi gli oggetti di valore. Sbaglia l'ordine una volta e non ci sarà una seconda lezione.",
	},
	["cls.rogue.quest_complete.w05.001"] = {
		"Un piacere fare affari. Soprattutto la parte degli affari.",
		"Fatto. Se dovesse sparire qualcosa, io qui non ci sono mai {g:stato|stata}.",
		"Ecco, tutto sistemato. Inutile che ti controlli le tasche: oggi sono in servizio.",
	},
	["cls.rogue.quest_complete.w05.002"] = {
		"In quella commissione ho imparato più di quanto mi fosse richiesto. Succede sempre. Me lo metto da parte, come uno scoiattolo con le noci.",
		"Il lavoro è fatto, ma la parte utile è quello che ho notato per strada. Quella non finisce mai nel rapporto.",
	},
	["cls.rogue.quest_complete.w05.003"] = {
		"accetta ciò che viene offerto senza guardarlo, come si ricambia il cenno di un vecchio conoscente.",
		"soppesa per un attimo sul palmo quanto ha ricevuto, come se il vero valore si leggesse dal peso.",
		"lancia un'occhiata alle spalle prima di prendere ciò che viene porto, per pura abitudine.",
	},
	["cls.rogue.quest_complete.w05.004"] = {
		"Un'altra cancellata dalla lista. Potrei abituarmi a rendermi utile.",
		"Fatto, e nessuno si è preso una coltellata senza meritarla. Be'. Probabilmente.",
		"Finito. Farei un inchino, ma gli inchini attirano l'attenzione.",
	},
	["cls.rogue.quest_complete.w05.005"] = {
		"Nel mio mestiere, di solito, l'unica ricompensa è non farsi prendere. Questo è un piacevole cambiamento.",
		"Una ricompensa per un lavoro onesto. Cercherò di non montarmi la testa.",
		"Lavoro onesto, paga onesta. Mi sento vagamente male.",
	},
	["cls.rogue.quest_complete.w05.006"] = {
		"Lavoro finito, e la strada aspetta. Nessuno mi chiede mai dove vado dopo, e mi va bene così.",
		"Il grazie dura un attimo. La strada che viene dopo dura molto di più, e la strada mi piace di più.",
	},
	["cls.rogue.quest_complete.w05.007"] = {
		"La prossima volta, qualcosa di difficile. Con le commissioni sono {g:sprecato|sprecata}.",
		"Tutto qui? Mi ero {g:preparato|preparata} a qualcosa di più duro.",
		"Facile. Sospettosamente facile. All'uscita mi guarderò le spalle.",
	},
	["cls.rogue.quest_complete.w05.008"] = {
		"Ogni incarico così è allenamento. Muoversi senza farsi notare, scegliere il momento, andarsene senza lasciare tracce. L'incarico in sé conta poco.",
		"Qualunque cosa credano di aver pagato, io ci ho guadagnato una prova generale. Pazienza, tempismo, un'uscita discreta.",
	},
	["cls.rogue.quest_complete.w05.009"] = {
		"trattiene un ghigno e riesce, a malapena, a sembrare {g:modesto|modesta}.",
		"si dipinge in faccia un'aria di umile cortesia che non ingannerebbe proprio nessuno.",
	},
	["cls.rogue.quest_complete.w05.010"] = {
		"Avevo detto che l'avrei fatto. Fatto.",
		"Ci avevo messo la parola. Adesso è mantenuta.",
		"Promesso, consegnato. Non c'è altro da dire.",
	},
	["cls.rogue.quest_complete.w05.011"] = {
		"Ho fatto quel che mi è stato chiesto. Se fosse giusto è una domanda che metto nella sacca insieme alle altre, e me la porto dietro.",
		"Fatto. Non chiedo da che parte stia un lavoro; spero soltanto, ogni tanto, che fosse quella giusta.",
	},
	["cls.rogue.quest_complete.w05.012"] = {
		"Uno scambio onesto. Abbastanza raro nel mio giro da gustarmelo.",
		"Patti chiari. Mi ricorderò chi paga puntuale.",
	},
	["cls.rogue.quest_complete.w05.013"] = {
		"È andata bene. Continuo ad aspettare la fregatura, e per una volta non c'è.",
		"Una cosa fatta bene, dall'inizio alla fine. Me la godo finché non va storta la prossima.",
	},
	["cls.rogue.quest_complete.w05.014"] = {
		"fa scorrere lo sguardo sui dintorni, una volta sola e senza fretta, prima di tornare alla faccenda.",
		"controlla, per lunga abitudine, chi potrebbe star guardando lo scambio.",
	},
	["cls.rogue.quest_complete.w05.015"] = {
		"Firmato, sigillato, finito. Be', non firmato: il mio nome sulle cose non lo lascio.",
		"Fatto. Se qualcuno chiede chi se n'è occupato, di' che è stato uno sconosciuto alto. O basso. Resta sul vago.",
	},
	["cls.rogue.quest_complete.w05.016"] = {
		"Certi lavori chiedono una serratura da forzare, altri una lunga camminata. Preferisco i primi, ma li prendo entrambi.",
		"Grimaldelli o gambe, il lavoro si fa comunque. So solo quale dei due piace di più alle mie dita.",
	},
	["cls.rogue.quest_complete.w05.017"] = {
		"E questa è fatta. La prossima.",
		"Sistemato. Che altro c'è?",
		"Finito. Non facciamone una cerimonia.",
	},
	["cls.rogue.quest_complete.w05.018"] = {
		"Mi misuro da quanto poco rumore ha fatto il lavoro. Questo ne ha fatto pochissimo.",
		"Un buon lavoro è uno su cui poi nessuno deve raccontare storie. Credo che questo lo fosse.",
	},
	["cls.rogue.quest_complete.w05.019"] = {
		"si tasta le tasche con un po' di teatro, come a dimostrare che tutto quel che c'è dentro ci è arrivato onestamente.",
		"mostra i palmi vuoti con un gesto plateale, una piccola recita d'innocenza che nessuno ha chiesto.",
	},
	["cls.rogue.quest_complete.w05.020"] = {
		"Un altro piccolo guaio del mondo messo in ordine, come si raddrizza un quadro storto passando.",
		"Il mondo è una stanza in disordine. Ho rimesso al suo posto un'altra cosa.",
	},
	["cls.rogue.quest_complete.w05.021"] = {
		"Ben fatto, tutti quanti. Farò finta di aver fatto io la parte difficile.",
		"Buon lavoro a tutti. Io per lo più stavo dove non potevate vedermi, e vale lo stesso.",
	},
	["cls.rogue.quest_complete.w05.022"] = {
		"Ditelo ai bardi. Anzi, no. Dite che è stato qualcun altro.",
		"Se qualcuno ci scrive una canzone, lasciate fuori il mio nome. Metteteci qualcuno con un mantello più bello.",
	},
	["cls.rogue.quest_complete.w05.023"] = {
		"Quasi tutto, in un lavoro, è aspettare e camminare. La parte che varrebbe la pena di raccontare dura pochi battiti, e io non la racconto mai.",
		"Ore di pazienza, un attimo di lavoro, e poi questo: un cenno e qualcosa per il disturbo. È un ritmo onesto.",
	},
	["cls.rogue.quest_complete.w05.024"] = {
		"dondola una volta sui talloni, con una soddisfazione che cerca di non far vedere.",
		"sbuffa piano dal naso: è quanto di più vicino a una risata l'occasione consenta.",
	},
	["cls.rogue.quest_complete.w05.025"] = {
		"Serve qualcos'altro fatto con discrezione? Non cercarmi. Spunterò io.",
		"Se salta fuori altro lavoro, lascia detto dove vuoi. Prima o poi vengo a sapere quasi tutto.",
	},
	["cls.rogue.quest_complete.w05.026"] = {
		"Lavoretti, paghe piccole, piccole lezioni. Ogni maestro del mestiere ha cominciato con commissioni come questa, mi ripeto.",
		"Niente di glorioso. Ma ogni commissione insegna ai piedi una strada e agli occhi una faccia. Alla fine si somma.",
	},
	["cls.rogue.quest_complete.w05.027"] = {
		"Ormai ne ho portati a termine moltissimi. Il mondo ha ancora più guai di quanta pazienza io abbia, ma siamo vicini.",
		"A questo punto potrei chiudere quasi ogni lavoro a occhi socchiusi. Non lo faccio: è con la troppa sicurezza che quelli come me finiscono in un fosso.",
	},
	["cls.rogue.quest_complete.w05.028"] = {
		"Che generosità. L'avrei fatto anche per meno. Non dirlo a nessuno.",
		"Hai pagato un po' troppo. Io non lo dico, se non lo dici tu.",
	},
	["cls.rogue.victory.w05.001"] = {
		"rinfodera l'arma senza guardare, come altri si infilano in tasca una chiave.",
		"ripone le armi con un solo gesto che sembra provato davanti a uno specchio.",
	},
	["cls.rogue.victory.w05.002"] = {
		"E nessuno ha nemmeno dovuto sapere come mi chiamo.",
		"Niente male. Mi lascerei la mancia, se avessi monete da buttare.",
		"Splendido. Canticchierò per il resto della strada.",
	},
	["cls.rogue.victory.w05.003"] = {
		"Ho annunciato il colpo finale con troppo anticipo. La prossima volta, nascondilo meglio.",
		"Il colpo finale l'ha visto arrivare. Per fortuna non ha potuto farci niente.",
	},
	["cls.rogue.victory.w05.004"] = {
		"Questa era la versione breve. Quella lunga non ti sarebbe piaciuta.",
		"Potevo farla durare di più. Non c'è di che.",
		"Se vuoi la rivincita, non sono facile da trovare.",
	},
	["cls.rogue.victory.w05.005"] = {
		"Nessuno da ringraziare, nessuno da incolpare. Solo io, e la polvere che si posa.",
		"Di nuovo {g:solo|sola}, che è come combatto meglio e come mi piace di meno.",
	},
	["cls.rogue.victory.w05.006"] = {
		"controlla una per una le proprie tasche, come se a derubare fosse stato lo scontro.",
		"si tasta cintura e borse, contando, per essere {g:sicuro|sicura} che nulla sia sparito nella mischia.",
		"passa il pollice su ogni fibbia e cinghia, piccolo rito per accertarsi che lo scontro non si sia preso niente.",
	},
	["cls.rogue.victory.w05.007"] = {
		"E per il prossimo numero: me ne vado.",
		"Grazie, grazie. Niente applausi, sono al lavoro.",
		"E la folla va in delirio. Be', la folla che sono io.",
	},
	["cls.rogue.victory.w05.008"] = {
		"La presa mi si è irrigidita come un filo di ferro. Apri, chiudi. Apri. Ecco.",
		"Le dita mi fanno male a forza di stringere. Entro domani mi perdoneranno.",
	},
	["cls.rogue.victory.w05.009"] = {
		"Con più velocità, più forza e moltissima più fortuna, mi avresti {g:preso|presa}.",
		"C'è mancato poco. Anzi no. Non c'è mancato per niente.",
		"Bello sforzo. Avversario sbagliato.",
	},
	["cls.rogue.victory.w05.010"] = {
		"resta {g:accovacciato|accovacciata} un istante più del necessario, a capo chino, prima di rialzarsi.",
		"indugia un respiro sul nemico caduto, poi si volta senza una parola.",
	},
	["cls.rogue.victory.w05.011"] = {
		"Ecco la sensazione. Quel mezzo battito in cui capisce, ed è già finita.",
		"Adoro l'istante in cui se ne rende conto. Arriva sempre un istante troppo tardi.",
	},
	["cls.rogue.victory.w05.012"] = {
		"Ordinato. Odio lasciare in disordine.",
		"Pulito. Nessuno saprà mai quanto ci è mancato poco. Tranne me.",
		"Nemmeno un movimento sprecato. Be', forse uno.",
	},
	["cls.rogue.victory.w05.013"] = {
		"Cinque passi di preparazione e uno per chiudere. Oggi i conti sono tornati.",
		"Accumulato, speso tutto, e la somma è tornata giusta.",
	},
	["cls.rogue.victory.w05.014"] = {
		"fa ruotare i polsi da un lato e dall'altro, finché non smettono di formicolare.",
		"scuote le mani come per scrollarsi via dell'acqua.",
	},
	["cls.rogue.victory.w05.015"] = {
		"Tu hai esitato. Io no.",
		"Un battito sprecato da parte tua. Non è servito altro.",
		"Mi hai concesso un dito. A me basta sempre il dito.",
	},
	["cls.rogue.victory.w05.016"] = {
		"Sono {g:bravo|brava} in questo. Certi giorni è un conforto, altri un peso.",
		"Un talento come il mio è una strana cosa di cui andare fieri. Io lo sono lo stesso.",
	},
	["cls.rogue.victory.w05.017"] = {
		"Qualcuno ha visto? No? Tipico. Il mio lavoro migliore, sempre senza testimoni.",
		"Il mio momento migliore, e nemmeno un'anima a guardare. È la storia del mio mestiere.",
	},
	["cls.rogue.victory.w05.018"] = {
		"Bel lavoro là davanti. Il merito per le retrovie me lo prendo io.",
		"Qualcuno ha preso le botte, io ho preso i varchi. Divisione onesta, direi.",
	},
	["cls.rogue.victory.w05.019"] = {
		"Nessuno mi ha {g:notato|notata}, là in mezzo. In gruppo, è un complimento.",
		"Non ho mai avuto addosso la sua attenzione. Chi stava davanti si è guadagnato la cena.",
	},
	["cls.rogue.victory.w05.020"] = {
		"E nemmeno una tasca. Sinceramente, a che scopo?",
		"Uno scontro intero e nemmeno una moneta da mostrare. Le bestie.",
	},
	["cls.rogue.victory.w05.021"] = {
		"Aveva un volto, e una ragione, e ora soltanto uno di noi due ha l'uno e l'altra.",
		"Forse qualcuno aspetta che torni a casa. Cerco di non pensarci.",
	},
	["cls.rogue.victory.w05.022"] = {
		"Stavolta resta giù. La seconda morte dovrebbe essere quella definitiva.",
		"Torna sotto terra, e cerca di restarci.",
		"Una volta è una tragedia. Due è solo sbadataggine.",
	},
	["cls.rogue.victory.w05.023"] = {
		"Basta togliere un perno e si ferma tutto. Adoro le macchine.",
		"Ecco. Adesso è solo ferraglia, e la ferraglia non porta rancore.",
	},
	["cls.rogue.victory.w05.024"] = {
		"Come si finisce una cosa senza gola, senza cuore, senza schiena? A quanto pare, così.",
		"Non so bene cosa ho colpito. Qualcosa lì dentro si è arreso.",
	},
	["cls.rogue.victory.w05.025"] = {
		"Quello non aveva nessun motivo di perdere contro di me. Eppure.",
		"Questa me la racconterò per settimane. Sottovoce, da me a me.",
		"Sulla carta, quello lo perdevo. Non mi sono mai {g:fidato|fidata} della carta.",
	},
	["cls.rogue.victory.w05.026"] = {
		"Troppo vicino. Tutto il mio mestiere è non farsi colpire, e io ne ho prese parecchie.",
		"Altro che difficile da colpire. Questa la sentirò per un pezzo.",
	},
	["cls.rogue.victory.w05.027"] = {
		"è già a tre passi di distanza prima che il nemico abbia finito di cadere.",
		"volta le spalle allo scontro mentre il nemico ancora cade, con la certezza di come finisce.",
	},
	["cls.rogue.victory.w05.028"] = {
		"Fatto. Allora, dove stavo andando?",
		"Bene. Torniamo a quello che facevo prima di te.",
	},
	["cls.rogue.victory.w05.029"] = {
		"Da qualche parte, un istruttore la chiamerebbe sciatteria. Quell'istruttore non è qui.",
		"Non è una mossa da mostrare a un maestro. Però ha funzionato, e i maestri qui non ci sono.",
	},
	["cls.rogue.victory.w05.030"] = {
		"si allontana di un passo dal nemico caduto, come se non c'entrasse per niente.",
		"scavalca il nemico caduto con la cortese attenzione di chi esce da una sala affollata.",
	},
	["cls.rogue.victory.w05.031"] = {
		"Ecco il guaio dello scontro leale. Tu ci hai provato.",
		"Hai rispettato le regole. Scelta coraggiosa.",
		"Lealtà fino in fondo. Quasi la ammiro.",
	},
	["cls.rogue.victory.w05.032"] = {
		"Ascolta. Non arriva niente. Va bene, adesso posso respirare.",
		"Prima ascolto, poi respiro. Al contrario, c'è chi ci lascia la pelle.",
	},
	["cls.rogue.victory.w05.033"] = {
		"Un altro cliente soddisfatto. Be', un altro cliente.",
		"Niente rimborsi, mi spiace.",
		"Grazie per la preferenza.",
	},
	["cls.rogue.victory.w05.034"] = {
		"si sistema colletto e polsini, come chi sta per tornare in società.",
		"si spazzola via una macchia di terra dalla manica, vagamente {g:offeso|offesa}.",
	},
	["cls.rogue.victory.w05.035"] = {
		"Ce l'ho fatta in tempo. Oggi la velocità è bastata.",
		"Ogni scontro è una gara di velocità. E a me piace vincerle.",
		"Ho battuto sul tempo lui e anche il dubbio. Bene.",
	},
	["cls.rogue.victory.w05.036"] = {
		"Peccato che non avesse un forziere. I miei grimaldelli si annoiano.",
		"Niente di chiuso a chiave, da nessuna parte. Le mie dita si sentono tradite.",
	},
	["cls.rogue.victory.w05.037"] = {
		"Avrei dovuto controllare quelle tasche prima di salutare.",
		"Ho scordato di alleggerire quelle tasche prima. Sciatto, e costoso.",
	},
	["cls.rogue.victory.w05.038"] = {
		"Dovevi lasciarmi passare. Era più facile per tutti e due.",
		"Ti avevo offerto una giornata tranquilla. Be', avevo intenzione di farlo.",
	},
	["cls.rogue.victory.w05.039"] = {
		"Respiro, sono quasi {g:intero|intera}, e non devo niente a nessuno. Direi una giornata onesta.",
		"Più o meno tutto d'un pezzo, e senza debiti con nessuno. Un buon conto.",
	},
	["cls.rogue.victory.w05.040"] = {
		"Non disturbarti, conosco l'uscita.",
		"Non alzarti. La strada la trovo da me.",
		"Non serve accompagnarmi alla porta.",
	},
	["cls.rogue.victory.w05.041"] = {
		"Il silenzio dopo è l'unica parte di tutto questo che sento mia.",
		"È dopo che mi sento più {g:solo|sola}, e ho imparato a farmelo piacere.",
		"Dopo uno scontro tutti parlano. Io preferisco ascoltare il niente.",
	},
	["cls.rogue.victory.w05.042"] = {
		"conta sulle dita i trucchi che restano, poi annuisce: bastano per il prossimo.",
		"fa un rapido inventario di borse, lame e fiato, e li trova tutti e tre accettabili.",
	},
	["cls.rogue.victory.w05.043"] = {
		"La prossima volta porta degli amici. Perderai lo stesso, ma in compagnia.",
		"La prossima volta portati rinforzi. Non cambierà molto, ma starai meglio.",
	},
	["cls.rogue.attack.w08.001"] = {
		"Dietro di te. Sempre dietro di te.",
		"Avresti dovuto guardarti le spalle. Tutti dovrebbero.",
		"Alle spalle. Molto maleducato, lo so.",
	},
	["cls.rogue.attack.w08.002"] = {
		"E una. Si sommano.",
		"Un altro graffio. Sono un tipo paziente.",
		"Un taglietto. Poi un altro. Vedrai dove si va a finire.",
	},
	["cls.rogue.attack.w08.003"] = {
		"Tutti quei taglietti erano risparmi. Ecco il conto.",
		"Messo da parte, ora speso. Tutto in una volta.",
		"Ogni varco che ho trovato, riscosso tutto insieme.",
	},
	["cls.rogue.attack.w08.004"] = {
		"Non ci vedi? È proprio quello lo scopo.",
		"Ti lacrimano gli occhi? Prenditi un momento. Lo userò io.",
	},
	["cls.rogue.attack.w08.005"] = {
		"Zitto. Quella non la voleva sentire nessuno.",
		"Niente discorsi. Non oggi.",
		"Qualunque cosa stessi per dire, tienitela.",
	},
	["cls.rogue.attack.w08.006"] = {
		"Proprio lì, sotto le costole. Le gambe ti seguiranno a breve.",
		"Resta lì un momento. Non ci metterò molto.",
	},
	["cls.rogue.attack.w08.007"] = {
		"Prima i piedi. La lama va solo dove i piedi sono già arrivati.",
		"Tagli piccoli, tanti. La pazienza è la cosa più affilata che porto con me.",
		"Guarda la spalla, non l'arma. La spalla parla sempre per prima.",
	},
	["cls.rogue.attack.w08.008"] = {
		"Brucia, eh? Era proprio quello il punto.",
		"Questa l'hai sentita, vedo. Splendido.",
		"Scusa, era un pezzo importante? Con te è difficile capirlo.",
	},
	["cls.rogue.attack.w08.009"] = {
		"scivola di mezzo passo di lato, e l'acciaio entra dove prima c'era la guardia.",
		"trasforma un inciampo in un affondo, la lama che balena bassa e sparisce di nuovo.",
		"finta in alto con una mano e colpisce in basso con l'altra, troppo veloce da seguire.",
	},
	["cls.rogue.attack.w08.010"] = {
		"Più veloce, adesso. Il ritmo è mio.",
		"Mani più svelte. Adesso la danza la conduco io.",
	},
	["cls.rogue.farewell.w08.001"] = {
		"Io vado. Non mi vedrai andare via, quindi diciamocelo adesso.",
		"Addio. Se qualcuno chiede, non mi hai mai visto.",
		"Arrivederci. Tieni stretta la borsa: non per colpa mia, s'intende.",
	},
	["cls.rogue.greet.w08.001"] = {
		"Salve. Tranquillità, le tue tasche sono al sicuro. Con me, almeno.",
		"Salute. Non badare a me: sono solo di passaggio, in silenzio come sempre.",
	},
	["cls.rogue.levelup.w08.001"] = {
		"Un po' più {g:svelto|svelta} di ieri. La sveltezza è l'unico tipo di forte che m'interessa.",
		"Mani più ferme, passo più leggero. Da qualche parte una serratura è appena diventata più facile, e non lo sa ancora.",
		"Meglio. Non più rumoroso, non più grosso. Più abile a non stare dove arriva il colpo.",
	},
	["cls.rogue.levelup.w08.002"] = {
		"Ogni giorno più {g:bravo|brava}. Chiudete a chiave le porte.",
		"Lama più affilata, passo più leggero, mani più agili. Ditelo alle guardie. Anzi, no.",
		"Sto venendo su bene. Qualche forziere dovrebbe cominciare a preoccuparsi.",
	},
	["cls.rogue.lowhp.w08.001"] = {
		"Qui qualcuno sta barando, e per una volta non sono io.",
		"Scorretto. Quella dovrebbe essere la mia parte dell'accordo.",
		"Odio gli scontri leali. Questo lo sta diventando, e lo odio ancora di più.",
	},
	["cls.rogue.lowhp.w08.002"] = {
		"Uscite: nessuna. Lame: una. Respiri rimasti: quelli non contarli.",
		"Fai il punto. Un coltello, nessuna porta, e un corpo che ha quasi smesso di discutere.",
		"Inventario: una lama, un muro alle spalle, e poco altro. Fattelo bastare.",
	},
	["cls.rogue.lowhp.w08.003"] = {
		"si abbassa e gira appena fuori portata, comprando un battito alla volta.",
		"si raccoglie in silenzio, come un animale messo all'angolo un attimo prima di mordere.",
		"sputa di lato e cambia presa, gli occhi ridotti a due fessure fredde.",
	},
	["cls.rogue.lowhp.w08.004"] = {
		"Mi hai ferito. Adesso hai tutta la mia attenzione.",
		"Il primo sangue è stato tuo. L'ultimo sarà mio.",
		"Bel colpo. Goditelo: era l'unico che avevi.",
	},
	["cls.rogue.lowhp.w08.005"] = {
		"Scappare o chiuderla. Decidi adesso, prima che decidano le gambe al posto mio.",
		"Un battito per scegliere: colpire o fuggire. Scegli bene, scegli in fretta.",
		"Troppo lenti i piedi per scappare, troppe ferite per danzare. Allora chiudila in fretta.",
	},
	["cls.rogue.lowhp.w08.006"] = {
		"Se cado qui, sarà in silenzio. È così che ho fatto tutto il resto.",
		"Nessuno mi sentirà cadere. Ho passato anni a impararlo, e adesso è la parte che mi piace meno.",
		"Una fine silenziosa, se arriva. Adatta, immagino. Il pubblico non mi è mai piaciuto.",
	},
	["cls.rogue.lowhp.w08.007"] = {
		"Possiamo parlarne? Spartirci il bottino, magari? No? Valeva la pena chiedere.",
		"È il momento sbagliato per offrirti una parte?",
		"Sono disponibile a trattare. Molto disponibile. Sto perfino sanguinando.",
	},
	["cls.rogue.lowhp.w08.008"] = {
		"Respira tra i denti. Tieni bassa la lama. Non farglielo vedere.",
		"Il dolore dopo. Adesso guarda le mani, non la faccia.",
		"Sanguinare è solo una clessidra. Batti la clessidra sul tempo.",
	},
	["cls.rogue.lowhp.w08.009"] = {
		"barcolla, si aggrappa al nulla e in qualche modo trasforma l'inciampo in una finta.",
		"sbanda di lato, e nemmeno {g:lui|lei} saprebbe dire quanto ci sia di recitato.",
	},
	["cls.rogue.lowhp.w08.010"] = {
		"Bene. Basta fare i gentili.",
		"Basta. Adesso mi sono {g:arrabbiato|arrabbiata} sul serio.",
		"Questo è il mio sangue sui miei stivali buoni. Me li pagherai, tutti e due.",
	},
	["cls.rogue.lowhp.w08.011"] = {
		"La presa si fa scivolosa. Asciugala, stringi, continua a stringere.",
		"Le dita si intorpidiscono. Di tutto quello che potrei perdere, non quelle.",
		"L'elsa continua a scivolare. Con due mani, se serve. Non lasciarla cadere.",
	},
	["cls.rogue.lowhp.w08.012"] = {
		"Ho valutato male questo scontro. Se sopravvivo, ci studierò sopra. Se no, ci studierà qualcun altro.",
		"Lezione presa: mai accettare uno scontro solo perché la borsa sembrava grassa.",
		"Avidità, ecco quanto costi. Dopo io e te facciamo due chiacchiere.",
	},
	["cls.rogue.lowhp.w08.013"] = {
		"Vieni a finirla, allora. Più vicino. Ancora un po'.",
		"Vuoi quel che resta di me? Fatti avanti e prenditelo. Occhio al coltello.",
		"Per il resto dovrai sudare. Non mi vendo a buon mercato.",
	},
	["cls.rogue.lowhp.w08.014"] = {
		"lascia calare di un soffio la guardia, come allo stremo, e aspetta che il nemico ci creda.",
		"tiene la lama piatta lungo l'avambraccio, ondeggiando, paziente come una tagliola pronta a scattare.",
	},
	["cls.rogue.lowhp.w08.015"] = {
		"Chi mi depreda si prende la mia borsa. Solo sul mio cadavere... ah. Già. Allora resta in piedi.",
		"Non lascerò che uno sconosciuto mi frughi nelle tasche. Alzati. Resta su.",
		"Dopo qualcuno mi frugherebbe le tasche. Solo l'offesa mi tiene in piedi.",
	},
	["cls.rogue.pray.w08.001"] = {
		"Se lassù qualcosa ascolta quelli come me: pavimenti silenziosi, serrature lente, e un'altra mattina.",
		"Chiunque vegli su chi lavora senza farsi vedere: tienimi leggero il passo e lunga la fortuna, e non chiederò altro. Per oggi.",
	},
	["cls.rogue.quest_progress.w08.001"] = {
		"A buon punto. Un lavoro è come una serratura: i primi perni sono facili, l'ultimo decide tutto.",
		"Una parte è fatta. Ogni lavoro ha una metà facile che ti mente sulla fine.",
		"Ci sto arrivando. Gli sbadati si fanno prendere nell'ultimo tratto, mai nel primo.",
	},
	["cls.rogue.quest_progress.w08.002"] = {
		"C'è tutto. Ora facciamoci pagare prima che qualcuno cambi idea.",
		"Fatto. Andiamo a riscuotere, e contiamo due volte.",
		"Tutto quanto. È ora di andare a sembrare una persona affidabile davanti a qualcuno.",
	},
	["cls.rogue.quest_progress.w08.003"] = {
		"fa un conto sottovoce, le labbra che si muovono appena, e scivola avanti.",
		"si ferma in un angolo d'ombra a fare il conto di ciò che resta, poi riparte senza un rumore.",
		"conta qualcosa sulle dita, nasconde di nuovo la mano e prosegue.",
	},
	["cls.rogue.reputation_change.w08.001"] = {
		"Adesso si fidano di me un po' di più. Nel mio mestiere è un onore o un'occasione. Scelgo l'onore. Per lo più.",
		"Un'accoglienza più calda di prima. Buffo quanto diventi facile il lavoro onesto quando la gente smette di contare le posate.",
		"Adesso mi si aprono più porte, e non ho dovuto scassinarne nemmeno una.",
	},
	["cls.rogue.rez.w08.001"] = {
		"Rieccomi. La morte era l'unica porta che non sapevo scassinare, e si è aperta lo stesso, dall'altra parte.",
		"Di nuovo {g:vivo|viva}. Nemmeno la morte è riuscita a tenermi: prima o poi sguscio via da tutto.",
	},
	["cls.rogue.thanks.w08.001"] = {
		"Grazie. Te ne devo una, e pago sempre. Prima o poi.",
		"Ti sono {g:obbligato|obbligata}. Non preoccuparti, non tengo il conto. Anzi sì, lo tengo.",
	},
	["cls.rogue.thanks.w08.002"] = {
		"Grazie. Un aiuto senza prezzo: mi ci vorrà un po' per capire che effetto fa.",
		"Ti ringrazio. Continuo a cercare il trucco, e non c'è. Strano.",
	},
	["cls.rogue.threat.w08.001"] = {
		"Non mi sentirai arrivare. Mi sentirai e basta.",
		"La prossima volta che qualcosa scricchiola alle tue spalle, non sarà il pavimento.",
		"Abituati a guardarti alle spalle. Non servirà, ma almeno ti farà passare il tempo.",
	},
	["cls.rogue.threat.w08.002"] = {
		"Continua a parlare. Intanto imparo dove sei molle.",
		"Ho un coltello per ogni cattiva idea che stai per avere.",
		"Avanti, fai la tua mossa. Io ne ho già fatte tre.",
	},
	["cls.rogue.threat.w08.003"] = {
		"Niente di personale. Non lo è mai. È questo che dovrebbe preoccuparti.",
		"Non ti odio. Non mi serve. Pensaci.",
	},
	["cls.rogue.threat.w08.004"] = {
		"Vattene finché le gambe ti danno ancora retta.",
		"Tocca di nuovo la mia roba e poi contati le dita.",
		"Vattene adesso. Non lo ripeterò: farò direttamente l'altra cosa.",
	},
	["cls.rogue.threat.w08.005"] = {
		"Ricambierei il sorriso, ma poi ti chiederesti perché sto sorridendo.",
		"Rilassati. Se ti volessi far fuori, ti staresti chiedendo perché senti freddo alla schiena.",
	},
	["cls.rogue.battle.w29.angle.001"] = {
		"Se si è voltato per primo, pazienza. Il davanti è dove comincio, non dove resto.",
		"Mi trovo di fronte? Allora il davanti è solo il punto di partenza.",
	},
	["cls.rogue.battle.w29.angle.002"] = {
		"L'angolo giusto non te lo regala nessuno. Ci arrivi a piedi, un passo laterale dopo l'altro.",
		"Un buon angolo non lo consegna nessuno. Lo vanno a prendere i piedi.",
	},
	["cls.rogue.battle.w29.angle.003"] = {
		"gira intorno al nemico con un mezzo cerchio senza fretta, come chi passeggia attorno a una statua che non ha ancora deciso di comprare.",
		"compie un lento mezzo giro attorno al nemico, cercando il lato che gli piace di meno.",
		"percorre un ampio arco attorno al nemico, scegliendo un lato da tenersi.",
	},
	["cls.rogue.battle.w29.angle.004"] = {
		"Mettiti dove deve girare tutto il corpo per vederti. Girarsi gli costa un attimo, e l'attimo è mio.",
		"Un po' di lato. Dove i suoi occhi devono faticare di più.",
	},
	["cls.rogue.battle.w29.angle.005"] = {
		"Girati. No? Allora giro io.",
		"Stai guardando dalla parte sbagliata. Niente paura, rimedio io.",
		"Continua a guardare dov'ero. È molto lusinghiero.",
	},
	["cls.rogue.battle.w29.angle.006"] = {
		"Se l'apertura è andata a vuoto, archiviala tra le lezioni e continua a muoverti.",
		"Apertura mancata? Non c'è tempo per tenere il broncio.",
	},
	["cls.rogue.battle.w29.angle.007"] = {
		"scivola a sinistra di una spalla, e d'un tratto tutta la guardia del nemico punta al vuoto.",
		"si sposta di mezzo passo, quanto basta perché la posizione del nemico miri all'aria.",
		"esce di un solo passo dalla linea, e la linea prosegue senza di {g:lui|lei}.",
	},
	["cls.rogue.battle.w29.angle.008"] = {
		"Davanti è il posto peggiore della sala. Cambio posto.",
		"Chi sa fare questo mestiere non resta davanti a lungo.",
	},
	["cls.rogue.battle.w29.angle.009"] = {
		"Ogni nemico ha un lato che non può coprire senza voltarsi. Trovalo prima che se ne accorga.",
		"C'è sempre un fianco che non copre senza girarsi. Arrivaci prima tu.",
	},
	["cls.rogue.battle.w29.angle.010"] = {
		"Se mi hai {g:notato|notata}, complimenti. Non ti aiuterà a trovarmi una seconda volta.",
		"Occhio buono, se mi ha {g:colto|colta}. Rimettiamolo alla prova.",
	},
	["cls.rogue.battle.w29.angle.011"] = {
		"gli gira intorno finché il nemico non si ritrova a inseguire la propria spalla in un lento cerchio.",
		"fa girare il nemico a piccoli tratti, e la sua guardia resta indietro.",
	},
	["cls.rogue.battle.w29.angle.012"] = {
		"Hai una schiena come tutti. Solo che a me interessa più che agli altri.",
		"Bella schiena. Vorrei vederla più da vicino.",
	},
	["cls.rogue.battle.w29.angle.013"] = {
		"Quattro zampe, quando sono quattro, girano più lente di due. Il fianco resta scoperto un attimo più di quanto creda.",
		"Gira come un carro. Arriva sul fianco prima che finisca.",
	},
	["cls.rogue.battle.w29.angle.014"] = {
		"Sotto il ginocchio è l'unico angolo che un gigante concede. Va bene. Le ginocchia mi piacciono.",
		"Lassù c'è la testa. Quaggiù le caviglie. Scelta facile.",
	},
	["cls.rogue.battle.w29.angle.015"] = {
		"Guarda dove si raccoglie prima di scagliarsi. Mettiti in qualunque altro punto.",
		"Si gonfia prima di colpire. L'angolo giusto è dove non si gonfia.",
	},
	["cls.rogue.battle.w29.angle.016"] = {
		"Non davanti, mai davanti. E attenzione alla coda, passando.",
		"Denti da una parte, coda dall'altra. Allora i fianchi.",
	},
	["cls.rogue.battle.w29.angle.017"] = {
		"gira comunque intorno alla cosa morta, anche se ormai non le importa più da che parte guarda.",
		"per abitudine punta al fianco del cadavere: i morti si girano rigidi come camminano.",
		"aggira il morto che cammina come si aggira una trave caduta.",
	},
	["cls.rogue.battle.w29.angle.018"] = {
		"Ai demoni piace tenere d'occhio tutto insieme. Costringilo a scegliere cosa guardare.",
		"Vuole coprire ogni lato. Dagli due punti da guardare e prenditi il terzo.",
	},
	["cls.rogue.battle.w29.angle.019"] = {
		"Quando sceglie uno di voi da odiare, fate un cenno. Io sarò dove non guarda.",
		"Chiunque insegua, fatelo girare piano. Lo aspetto a metà del giro.",
	},
	["cls.rogue.battle.w29.angle.020"] = {
		"Se si avventa sul gruppo frontalmente, va bene: anche quello che arriva dritto ha un lato opposto.",
		"Quello che carica un gruppo intero poi fatica a girarsi.",
	},
	["cls.rogue.battle.w29.angle.021"] = {
		"Lascia che metta tutto nel primo fendente. Un colpo grande lascia una porta grande.",
		"I primi colpi grossi aprono varchi grossi. Aspettane uno.",
	},
	["cls.rogue.battle.w29.angle.022"] = {
		"Se questo è il tuo modo di cogliermi sul fatto, complimenti. È anche il modo in cui ti fai prendere.",
		"Chi ha trovato chi? Ormai non conta.",
	},
	["cls.rogue.battle.w29.angle.023"] = {
		"abbassa una spalla e scivola fuori dalla linea del nemico, lasciando che qualunque primo assalto vada a vuoto.",
		"si scansa da qualunque cosa il nemico avesse in mente di fare per prima.",
		"cede terreno di lato, mai all'indietro, e il primo sforzo del nemico finisce nell'aria.",
	},
	["cls.rogue.battle.w29.angle.024"] = {
		"L'angolo migliore è quello che ha appena smesso di guardare.",
		"Dove la sua attenzione se n'è appena andata, lì vado io.",
	},
	["cls.rogue.battle.w29.angle.025"] = {
		"Voltami le spalle, su. Solo per un attimo.",
		"Fammi vedere la schiena. Ho qualcosa di appuntito che vuole parlarti.",
	},
	["cls.rogue.battle.w29.angle.026"] = {
		"Se mi ha {g:visto|vista} prima del previsto, i prossimi istanti servono a salvare la pelle, non a vincere.",
		"La sorpresa è saltata? Prima sopravvivi all'inizio. Vincere viene dopo.",
	},
	["cls.rogue.battle.w29.angle.027"] = {
		"devia l'avvicinamento di qualche grado, puntando non al nemico ma allo spazio appena accanto.",
		"mira accanto al nemico invece che al nemico, e arriva di sbieco.",
	},
	["cls.rogue.battle.w29.angle.028"] = {
		"Guardami in faccia finché vuoi. Io non resto dove guardi.",
		"Mettiti in guardia, se ti consola. Io lì non ci sarò.",
	},
	["cls.rogue.battle.w29.angle.029"] = {
		"Se la via furba è chiusa, resta sempre quella testarda.",
		"Niente più via furba? Andrà bene quella testarda.",
	},
	["cls.rogue.battle.w29.angle.030"] = {
		"Il colpo che lo inchioda sul posto, se riesco a metterlo a segno, vale più di qualunque taglio.",
		"Stordito e inchiodato batte ferito e furioso. Se posso, scelgo il primo.",
	},
	["cls.rogue.battle.w29.angle.031"] = {
		"Un angolo non è un luogo, è un momento. Si sposta ogni volta che si sposta il nemico.",
		"L'angolo buono vaga. Seguilo con i piedi.",
	},
	["cls.rogue.battle.w29.angle.032"] = {
		"Non badare a me. Sto solo girando verso il tuo lato migliore. Cioè, il mio.",
		"Un momento, cerco un posto migliore. Da qui la vista è pessima.",
	},
	["cls.rogue.battle.w29.angle.033"] = {
		"osserva dove si impiglia l'attenzione del nemico, poi gli gira intorno dalla parte opposta.",
		"nota dove il nemico continua a lanciare occhiate e traccia un percorso dal lato che non guarda.",
		"legge dove il nemico si aspetta guai e va nell'altro posto.",
	},
	["cls.rogue.battle.w29.angle.034"] = {
		"Quasi non vale un avvicinamento prudente. L'abitudine dice di farlo lo stesso: le abitudini costano meno delle lezioni.",
		"Un nemico troppo facile per tutti questi giri. I piedi non vedono la differenza.",
	},
	["cls.rogue.battle.w29.angle.035"] = {
		"Con questo, l'angolo è tutto ciò che ho. Se lo perdo, perdo anche il resto.",
		"La forza non ce l'ho. Un angolo lo posso trovare. Trovalo.",
	},
	["cls.rogue.battle.w29.angle.036"] = {
		"Di fronte, se proprio insisti. Lo correggo mentre ti giro intorno.",
		"Di petto? Che cosa antiquata.",
	},
	["cls.rogue.battle.w29.angle.037"] = {
		"Se proprio deve vedermi, che mi veda. Quello che vede è il punto da cui me ne vado.",
		"Farsi vedere va bene. Restare dove ti hanno visto è l'errore.",
	},
	["cls.rogue.battle.w29.angle.038"] = {
		"taglia la traiettoria del nemico di sbieco, così che il suo primo passo avanti cada accanto e non addosso.",
		"entra di lato, e il primo passo del nemico diventa un passo verso il nulla.",
	},
	["cls.rogue.battle.w29.angle.039"] = {
		"Metà del mestiere sta nel rifiutarsi di stare dove le cose puntano.",
		"Gran parte di questo lavoro consiste nel non trovarsi davanti alle cose.",
	},
	["cls.rogue.battle.w29.angle.040"] = {
		"{target}, guardi dalla parte sbagliata. Permetti?",
		"Di qua, {target}. No, l'altro di qua.",
	},
	["cls.rogue.battle.w29.angle.041"] = {
		"Guardami quanto vuoi, {target}. Guarderai il posto dove stavo.",
		"Occhi avanti, {target}. Io passo di lato.",
	},
	["cls.rogue.battle.w29.angle.042"] = {
		"scivola a sinistra con l'aria di chi ha appena notato qualcosa di interessante per terra.",
		"si sposta di lato con un'aria quasi annoiata, ed è proprio allora che l'angolo si apre.",
		"esce dalla linea del nemico con un'aria di totale innocenza.",
	},
	["cls.rogue.battle.w29.angle.043"] = {
		"Un nemico che mi guarda in faccia ha a disposizione tutti i suoi attrezzi. Togline uno spostandoti.",
		"Di fronte usa tutto quello che ha. Di lato, forse la metà.",
	},
	["cls.rogue.battle.w29.angle.044"] = {
		"Non ti sto girando intorno. Ti sto ammirando da più direzioni.",
		"Non muoverti, sto cercando il tuo lato migliore. Forse non ce l'hai.",
	},
	["cls.rogue.battle.w29.angle.045"] = {
		"Un respiro trattenuto, un respiro lasciato andare, e il primo passo di lato esce insieme a lui.",
		"Espira mentre ti muovi. L'angolo è più facile a polmoni vuoti.",
	},
	["cls.rogue.battle.w29.angle.046"] = {
		"lascia andare un respiro lento, e quando finisce è già un passo di lato.",
		"espira una volta dal naso, e quel soffio {g:lo|la} porta fuori dalla linea del nemico.",
	},
	["cls.rogue.battle.w29.angle.047"] = {
		"Le cose che si lanciano non riescono a fermarsi per girarsi. Fatti da parte e lascia lavorare lo slancio.",
		"Una carica promette di andare dritto. Fatti trovare altrove quando mantiene.",
	},
	["cls.rogue.battle.w29.angle.048"] = {
		"Gli istruttori continuano a dire di girare sul fianco. Facile, quando la cosa non sta menando colpi verso di te.",
		"Prendilo di fianco, dicono. Il fianco continua a spostarsi.",
	},
	["cls.rogue.battle.w29.angle.049"] = {
		"trova l'angolo quasi senza guardare, come una mano esercitata da tempo trova la tasca di un cappotto.",
		"scivola sul fianco del nemico con la disinvoltura di una lunga pratica.",
	},
	["cls.rogue.battle.w29.angle.050"] = {
		"Occhio ai fianchi. A tutti e due. Non posso stare su entrambi, ma non saprai su quale.",
		"Copriti a sinistra. O a destra. Indovina.",
	},
	["cls.rogue.battle.w29.angle.051"] = {
		"Arrivare dall'altra parte di qualcosa è un viaggio di circa quattro passi, e ognuno ha da ridire.",
		"Quattro passi fino al suo lato lontano. Ognuno è una piccola lotta a sé.",
	},
	["cls.rogue.battle.w29.angle.052"] = {
		"aggira il nemico con la stessa cortesia con cui si aggira una pozzanghera, e più o meno con lo stesso rispetto.",
		"gira attorno al nemico come si gira attorno a una sedia lasciata sulla soglia.",
		"scansa il nemico come un ingombro su una scala affollata.",
	},
	["cls.rogue.battle.w29.angle.053"] = {
		"Quando gira la testa verso qualunque altra cosa, non è un varco. È un invito.",
		"Una testa girata è un invito firmato.",
	},
	["cls.rogue.battle.w29.angle.054"] = {
		"La gente protegge il lato dove tiene l'arma. Giragli intorno dall'altra parte.",
		"Qualunque mano usi per combattere, la spalla opposta è quella lenta.",
	},
	["cls.rogue.battle.w29.angle.055"] = {
		"gira intorno alla macchina cercando il lato che il costruttore ha dimenticato di rifinire.",
		"fa il giro dell'aggeggio come un ispettore, a caccia del lato lasciato a metà.",
	},
	["cls.rogue.battle.w29.angle.056"] = {
		"Se l'apertura doveva restare un segreto, ormai non lo è più. Da qui in poi, sincerità rapida e maleducata.",
		"Il segreto è svelato, se mai lo è stato. Allora, in fretta e senza garbo.",
	},
	["cls.rogue.battle.w29.angle.057"] = {
		"Quello davanti si prende il primo colpo. Il mio compito è farlo pentire di non tenere d'occhio me.",
		"Mentre se la vede con chi sta davanti, il giro lungo è aperto per me.",
	},
	["cls.rogue.battle.w29.angle.058"] = {
		"Di questa cosa esiste una versione elegante e una brutta. Scoprirai tu quale ti tocca.",
		"Elegante o brutta, una delle due ti tocca.",
	},
	["cls.rogue.battle.w29.angle.059"] = {
		"colpisce e si sposta in un solo gesto, già a caccia dell'angolo successivo.",
		"non resta mai dove l'ha {g:lasciato|lasciata} il primo colpo.",
	},
	["cls.rogue.battle.w29.angle.060"] = {
		"Ginocchia piegate, peso in avanti, e il primo passo laterale già scelto. Il resto segue le ginocchia.",
		"Ginocchia piegate vanno di lato prima di quelle tese. Tienile piegate.",
	},
	["cls.rogue.battle.w29.angle.061"] = {
		"Stai fermo mentre ti giro intorno. È scortese voltarsi mentre qualcuno cammina.",
		"Non girarti, ho quasi finito il giro.",
		"Non sbirciare da sopra la spalla. Rovini la sorpresa.",
	},
	["cls.rogue.battle.w29.angle.062"] = {
		"Da che parte ti girerai? Fai pure con calma. È sbagliata comunque.",
		"Sinistra o destra? Scegline una. Io sarò sull'altra.",
	},
	["cls.rogue.battle.w29.angle.063"] = {
		"Mettiti pure ben piantato davanti a me. Io in linea retta non ci vengo.",
		"Le linee dritte sono per chi vuole farsi colpire.",
		"Non vengo mai dritto contro le cose. Non è nella mia natura.",
	},
	["cls.rogue.battle.w29.angle.064"] = {
		"Che tu mi veda o no, il risultato è lo stesso.",
		"Che mi avessi notato o no, arrivavo comunque.",
	},
	["cls.rogue.battle.w29.angle.065"] = {
		"Continua a girarti. Ti verrà il capogiro prima di prendermi.",
		"Gira quanto vuoi. Io cammino più svelto di quanto tu ti volti.",
	},
	["cls.rogue.battle.w29.angle.066"] = {
		"Permesso. Passo solo dall'altra parte.",
		"Scusa. Devo passare. Verso il tuo fianco.",
	},
	["cls.rogue.battle.w29.angle.067"] = {
		"Dovunque tu guardi, è il posto sbagliato. Non è una minaccia, è un'abitudine.",
		"Guarda dove vuoi. Io per principio sarò altrove.",
	},
	["cls.rogue.battle.w29.feint.001"] = {
		"Ginocchia morbide, peso avanti, piedi mai incrociati. Si comincia.",
		"Mai incrociare i piedi. Piedi incrociati sono una porta aperta a una spinta.",
		"Ginocchia sciolte, passi corti, talloni che sfiorano appena terra. Il corpo ricorda, se lo lascio fare.",
	},
	["cls.rogue.battle.w29.feint.002"] = {
		"entra nella portata del nemico, dove i colpi lunghi non hanno spazio.",
		"supera il limite della portata nemica e si sistema a una distanza troppo corta per un colpo pulito.",
		"chiude l'ultima falcata di sbieco, finendo dentro l'arco di ogni colpo pesante.",
	},
	["cls.rogue.battle.w29.feint.003"] = {
		"Indietreggia quanto vuoi. Vengo con te.",
		"Tu fai un passo indietro, io lo faccio con te. Quasi romantico.",
		"La distanza? Mai sentita nominare. Sono io a pestarti i piedi.",
	},
	["cls.rogue.battle.w29.feint.004"] = {
		"Si gira? Mi giro anch'io. Resto sulla spalla oltre la quale non vede.",
		"Ogni volta che ruota, io ruoto di più. Che si rincorra la coda.",
		"Fallo girare. Chi gira sempre non è mai davvero pronto.",
	},
	["cls.rogue.battle.w29.feint.005"] = {
		"accenna un colpo, lo abbandona a metà, e lascia che il nemico si difenda dal nulla.",
		"vende un affondo con le sole spalle, poi fa tutt'altro.",
		"finge un impegno così convincente che il nemico si prepara a un colpo che non parte mai.",
	},
	["cls.rogue.battle.w29.feint.006"] = {
		"La mia spalla mente. I piedi dicono il vero. Indovina cosa guardi tu.",
		"Guardami negli occhi, se ti aiuta. Anche loro sono complici.",
		"Quella mossa appena accennata? Una diceria. Non credere a tutto ciò che vedi.",
	},
	["cls.rogue.battle.w29.feint.007"] = {
		"Gli occhi qui. Anzi no, chiudili un attimo.",
		"Un colpetto in faccia, e perdi un momento. Io i momenti li colleziono.",
		"Prima la faccia. Non si colpisce quello che non si vede, e a me serve un attimo.",
	},
	["cls.rogue.battle.w29.feint.008"] = {
		"Un colpo agli occhi, un giro attorno, e si riparte dal lato migliore.",
		"Togliergli la vista per un attimo, poi usare l'attimo per cambiare lato. Mai restare dove mi ha visto l'ultima volta.",
		"Un colpo secco alla faccia compra una pausa. La pausa serve a girargli intorno, non a gongolare.",
	},
	["cls.rogue.battle.w29.feint.009"] = {
		"Formule? Non finché il mio stivale ha qualcosa da dire.",
		"Comincia quella cantilena e te la chiudo io. Con poca grazia.",
		"Qualunque parola tu stia radunando, il mio piede arriva prima.",
	},
	["cls.rogue.battle.w29.feint.010"] = {
		"Se le mani cominciano a intrecciare, parte lo stivale.",
		"Chi recita formule avvisa prima: una mano alzata, una parola trattenuta. È lì che interrompo, e forte.",
		"Tieni il colpo rapido per la cantilena. Speso altrove, sparisce proprio quando serve.",
	},
	["cls.rogue.battle.w29.feint.011"] = {
		"Tallone sul collo del piede. Scusa. Anzi, no.",
		"Il mio ginocchio ha delle opinioni sulla tua coscia. Lascia che le esprima.",
		"Gomiti, ginocchia, qualche tallone sulle dita. Combatto come una locanda affollata.",
	},
	["cls.rogue.battle.w29.feint.012"] = {
		"L'onore è un bel mantello. Il mio l'ho lasciato dove non posso inciamparci.",
		"Esiste un regolamento per queste cose. L'ho usato per pareggiare un tavolo zoppo.",
		"Qualcuno chiamerebbe disonesto quello che sto per fare. È libero di venire a combattere al posto mio.",
	},
	["cls.rogue.battle.w29.feint.013"] = {
		"Leale? Guardami. Ti sembra che io cerchi la lealtà?",
		"Ti servirebbe un arbitro. Non c'è. Ci sono io.",
		"Grida pure al fallo. Dai. Non viene nessuno.",
	},
	["cls.rogue.battle.w29.feint.014"] = {
		"lancia qualcosa di piccolo in faccia al nemico ed entra sul sussulto.",
		"tira un sassolino, un bottone, quel che capita, ed entra approfittando del sussulto.",
		"scaglia un'inezia presa da una tasca verso gli occhi del nemico, ed è già in movimento prima che arrivi.",
	},
	["cls.rogue.battle.w29.feint.015"] = {
		"Peso sui talloni: vuole andarsene. Peso sulle punte: sta arrivando.",
		"Un piede scivola indietro: si prepara. Un piede si alza: arriva. E io sono già altrove.",
		"Prima si sposta la terra sotto di lui, poi tutto il resto. Io guardo la terra.",
	},
	["cls.rogue.battle.w29.feint.016"] = {
		"ruota su un tallone ed è d'un tratto al fianco del nemico.",
		"gira sulla punta di un piede, un quarto di cerchio piccolo e pulito, e riemerge accanto al nemico.",
		"fa mezzo giro attorno al nemico in due passi brevi, come se il terreno si fosse inclinato per aiutare.",
	},
	["cls.rogue.battle.w29.feint.017"] = {
		"Hai un bel ritmo. Sto per rovinartelo.",
		"Uno, due, uno, due. Bel tempo. Ecco un tre.",
		"Che bel ritmo regolare. Sarò io ad andare fuori tempo.",
	},
	["cls.rogue.battle.w29.feint.018"] = {
		"Mai due volte lo stesso passo. Piedi prevedibili sono piedi lenti.",
		"Svelto, svelto, lento, poi svelto quando si aspetta lento. Che non trovi mai il conto.",
		"Se impara il mio ritmo, ho già perso un po'. Cambialo prima che lo impari.",
	},
	["cls.rogue.battle.w29.feint.019"] = {
		"abbassa la guardia con aria sgomenta, poi la rialza con un ghigno.",
		"finge, malissimo e di proposito, di aver perso di vista il nemico.",
		"guarda oltre la spalla del nemico con un allarme improvviso, come se arrivasse qualcosa, e colpisce mentre quello si volta.",
	},
	["cls.rogue.battle.w29.feint.020"] = {
		"Mano vuota. Guardala. No, l'altra.",
		"Questa mano è vuota. Chiedi a quell'altra cosa tiene.",
		"Niente in questa manica. L'altra è tutta un'altra storia.",
	},
	["cls.rogue.battle.w29.feint.021"] = {
		"Da vicino sono più al sicuro e ho più paura. Tutte e due le cose insieme.",
		"Entrare sotto la guardia sembra sbagliato ogni volta. È così che so che è giusto.",
		"Ogni nervo dice di arretrare. Il mestiere dice di entrare. Finora il mestiere ha avuto ragione.",
	},
	["cls.rogue.battle.w29.feint.022"] = {
		"si attacca al nemico come una lappola a un mantello.",
		"resta addosso al nemico da qualunque parte si torca, una seccatura a un braccio di distanza o meno.",
		"segue ogni scarto del nemico come se vi fosse {g:legato|legata} da una corda corta e invisibile.",
	},
	["cls.rogue.battle.w29.feint.023"] = {
		"Non combatto pulito. Combatto fino in fondo.",
		"Lavoro ordinato e lavoro pulito non sono la stessa cosa. Io faccio quello ordinato.",
		"Conosco solo colpi bassi. E funzionano benissimo, laggiù.",
	},
	["cls.rogue.battle.w29.feint.024"] = {
		"Gli istruttori lo ripetono: non piantare i piedi. Va bene. Niente radici.",
		"Gli istruttori dicono che a combattere sono i piedi; le mani si limitano a firmare.",
		"La prima lezione di ogni istruttore è sempre quella, e non riguarda l'acciaio. Riguarda dove stare.",
	},
	["cls.rogue.battle.w29.feint.025"] = {
		"Ho una dozzina di trucchi. Ne vedrai quasi tutti.",
		"Scegli un trucco, uno qualsiasi. Troppo tardi, ho scelto io.",
		"Trucco con le carte, con le monete, con i piedi. Soprattutto l'ultimo, temo.",
	},
	["cls.rogue.battle.w29.feint.026"] = {
		"Un pizzico di polvere per i tuoi occhi. Su, stropicciali.",
		"Ecco, un po' di polvere. Ti servirà un minuto, e a me serve quel minuto.",
		"La polvere negli occhi è un trucchetto meschino. Ed è proprio il mio genere.",
	},
	["cls.rogue.battle.w29.feint.027"] = {
		"I piedi. Ricorda i piedi. Tutto il resto lo sto ancora imparando.",
		"Continuo a dimenticare di muovermi quando l'acciaio è fuori. Muoviti. Prima muoviti, poi pensa.",
		"Quante cose da ricordare: l'angolo, i varchi, il finale. Comincia dai piedi, il resto forse seguirà.",
	},
	["cls.rogue.battle.w29.feint.028"] = {
		"si muove con l'economia di una lunga pratica, senza sprecare un passo.",
		"scivola in una guardia consumata dagli anni, senza alcuna fretta.",
		"si porta in posizione con la noiosa disinvoltura di chi l'ha fatto mille volte.",
	},
	["cls.rogue.battle.w29.feint.029"] = {
		"La gente sussulta per la faccia. Fingi lì, colpisci dovunque altro.",
		"Una presa alla cintura, uno strattone alla manica. La gente odia essere maneggiata più che tagliata.",
		"Pesta un piede, tira una cinghia, urta un gomito. La gente va in pezzi per piccole scortesie.",
	},
	["cls.rogue.battle.w29.feint.030"] = {
		"Attento alla tua portata. Sto per finirci dentro.",
		"La tua portata finisce più o meno lì. La mia comincia subito dopo.",
		"Tutta quella portata. Peccato che io starò dove non serve a niente.",
	},
	["cls.rogue.battle.w29.feint.031"] = {
		"L'ultimo passo dentro è quello caro. Dopo, tutto costa meno.",
		"Avvicinarsi costa più di tutto. Restare vicino costa solo attenzione.",
		"Attraversare la distanza è tutto il prezzo. Una volta dentro, basta non uscire.",
	},
	["cls.rogue.battle.w29.feint.032"] = {
		"accenna al nemico un piccolo inchino beffardo, ed è già in movimento prima di finirlo.",
		"abbozza un inchino da corte, del tutto falso, ed entra di lato.",
		"china il capo come davanti a chi l'ha invitato a ballare, poi punta dritto al fianco del nemico.",
	},
	["cls.rogue.battle.w29.feint.033"] = {
		"si abbassa sotto la guardia del nemico e riemerge dentro di essa.",
		"si piega sotto il primo colpo e si rialza a un braccio dal nemico, senza fretta.",
		"scivola sotto la linea d'attacco in un lampo, e d'improvviso è impossibile da tenere a distanza.",
	},
	["cls.rogue.battle.w29.feint.034"] = {
		"Guarda i piedi. Non i miei, i tuoi. Stanno per confondersi.",
		"I miei piedi hanno impegni. Parecchi, a dire il vero. Stai al passo.",
		"Ti direi dove metterò il prossimo passo, ma non l'ho ancora deciso nemmeno io.",
	},
	["cls.rogue.battle.w29.feint.035"] = {
		"pianta un piede, alza l'altro, e non resta immobile a lungo.",
		"sposta il peso da un piede all'altro con un ritmo inquieto e costante, mai del tutto fermo.",
		"molleggia leggero sul posto, un po' a sinistra, un po' a destra: impossibile da inchiodare.",
	},
	["cls.rogue.battle.w29.feint.036"] = {
		"resta di lato rispetto alle fauci, mai proprio dove arrivano i denti.",
		"gira largo attorno ad artigli e denti, verso il fianco dove la bestia deve torcersi per seguire.",
		"si tiene appena fuori dalla linea della carica, lasciando che lo slancio dell'animale lo porti oltre.",
	},
	["cls.rogue.battle.w29.feint.037"] = {
		"La vicinanza è la mia armatura. Da qui niente di grosso può caricare il colpo.",
		"Dentro la sua portata non c'è spazio per un colpo pieno. È l'unica armatura che valga.",
		"Più accorcio la distanza, più corti devono essere i suoi colpi. Con quelli corti ci convivo.",
	},
	["cls.rogue.battle.w29.feint.038"] = {
		"Un passo incrociato e tutta questa furbizia finisce. Occhio ai piedi.",
		"I trucchi funzionano solo finché i piedi sono onesti. Uno scivolone, e resto solo un bersaglio morbido.",
		"Tutto il mestiere poggia sul non inciampare. Buffo, quanto è piccola la cosa che lo regge.",
	},
	["cls.rogue.battle.w29.feint.039"] = {
		"Tu tiri a indovinare. Io scelgo. In uno scontro intero, scegliere vince.",
		"Ogni tua mossa è un'ipotesi. Ogni mia mossa l'ho scelta prima.",
		"Indovina bene. Io intanto sarò dove non hai indovinato.",
	},
	["cls.rogue.battle.w29.feint.040"] = {
		"I guerrieri tengono la posizione. Io preferisco quella degli altri.",
		"Stare punta contro punta è nobile. Stare di fianco alle punte è più furbo.",
		"C'è chi si pianta come un albero. Io preferisco fare lo scoiattolo che gli gira attorno al tronco.",
	},
	["cls.rogue.battle.w29.feint.041"] = {
		"cambia mano a metà gesto, e il colpo arriva dal lato sbagliato.",
		"passa l'impugnatura da una mano all'altra e ritorno, solo per guardare gli occhi del nemico seguirla.",
		"sposta l'arma nell'altra mano senza preavviso, poi piazza una gomitata col braccio che nessuno guardava più.",
	},
	["cls.rogue.battle.w29.feint.042"] = {
		"Prima controlla l'appoggio. Metà dei miei trucchi muore su un terreno cattivo.",
		"Attenzione all'appoggio: una radice, un sasso smosso, un tratto scivoloso. Anche il terreno combatte.",
		"Prima del primo taglio, un'occhiata in basso. Quello che c'è sotto i piedi ha già scelto da che parte stare.",
	},
	["cls.rogue.battle.w29.feint.043"] = {
		"Quello che segue è barare. Annotalo per qualcuno a cui importa.",
		"Barare? Io? Di continuo. È l'unico motivo per cui valgo qualcosa.",
		"Se fosse una gara, mi avrebbero già {g:squalificato|squalificata}. Per fortuna non lo è.",
	},
	["cls.rogue.battle.w29.feint.044"] = {
		"Ogni falsa partenza a me costa quasi niente, a lui una guardia. Buon affare.",
		"Fallo difendere dalla cosa sbagliata. Difendersi tiene occupati, e chi è occupato lascia porte aperte.",
		"Mostragli una minaccia a cui deve rispondere. Poi colpisci dove la risposta ha lasciato un buco.",
	},
	["cls.rogue.battle.w29.feint.045"] = {
		"Il primo passo decide il resto. Il mio l'ho pensato da un pezzo.",
		"Chi si muove per primo sceglie la musica. Mi piacerebbe sceglierla io.",
		"Contano i primi passi. Dopo, è soprattutto il nemico che rincorre.",
	},
	["cls.rogue.battle.w29.feint.046"] = {
		"Afferro tutto quello che lasci libero: capelli, colletto, cinghia.",
		"Colletto largo? Capelli lunghi? Cinghia penzolante? Per me sono tutte maniglie.",
		"Tutto ciò che ti penzola addosso per me è una maniglia. La prossima volta, mettilo a posto.",
	},
	["cls.rogue.battle.w29.feint.047"] = {
		"segue ogni passo indietro del nemico, senza mai cedere la distanza.",
		"tiene la distanza esattamente dove la vuole, passo dopo passo, mentre il nemico cerca di allargarla.",
		"incalza ogni volta che il nemico cede terreno, a una distanza tale da condividerne l'ombra.",
	},
	["cls.rogue.battle.w29.feint.048"] = {
		"Arriverò a distanza di sussurro. Ma non sussurrerò.",
		"Tra poco starò così addosso che dovrai scusarti tu, se mi pesti.",
		"Abituati alla mia compagnia. Per tutto lo scontro, me ne starò lì a un palmo da te.",
	},
	["cls.rogue.battle.w29.feint.049"] = {
		"Nessuno dà medaglie per questo modo di combattere. Meglio. Le medaglie tintinnano.",
		"Non esistono canzoni su gomitate e piedi pestati. Non me ne serve nessuna.",
		"Trucchetti brutti, uno dopo l'altro. Nessuno applaude. Tutti ci cascano.",
	},
	["cls.rogue.battle.w29.feint.050"] = {
		"Tieni un trucco in tasca. Prima o poi lo scontro te lo chiede.",
		"Mai spendere tutti i trucchi nei primi istanti. C'è sempre qualcosa a cui rispondere dopo.",
		"Apri con le mosse semplici. Quelle furbe servono quando comincia a capirmi.",
	},
	["cls.rogue.battle.w29.feint.051"] = {
		"Sono un bersaglio mobile. Molto mobile, poco bersaglio.",
		"Mirami pure, se devi. Io sarò il pezzetto accanto a dove hai mirato.",
		"Dovunque tu stia per colpire, io ho appena traslocato. Scusa il disturbo.",
	},
	["cls.rogue.battle.w29.flurry.001"] = {
		"Tre tacche, quattro, cinque. Il colpo finale è già scritto lì.",
		"Ogni taglietto va nel piatto. Alla fine lo rovescio tutto quanto.",
		"Prima i piccoli danni, infilati uno a uno come perline. Poi stringo il filo.",
	},
	["cls.rogue.battle.w29.flurry.002"] = {
		"Lascia stare i colpetti. Preoccupati di dove vanno a parare.",
		"Graffio, graffio, graffio. Tu li conti male. Io li conto benissimo.",
		"Ogni tacca è una moneta nel barattolo. Indovina cosa compro quando è pieno.",
	},
	["cls.rogue.battle.w29.flurry.003"] = {
		"piazza un colpo rapido, poi un altro, e ognuno prepara il successivo.",
		"lavora il nemico con colpi brevi e semplici, posati uno sull'altro come mattoni.",
		"colpisce poco e spesso, come se contasse verso un numero che conosce solo {g:lui|lei}.",
	},
	["cls.rogue.battle.w29.flurry.004"] = {
		"Tieni il colpo finale. Prima un altro varco, poi tutto insieme.",
		"Il colpo finale è una porta che cede solo quando c'è abbastanza peso contro. Accumula.",
		"Speso troppo presto è uno schiaffo. Aspetta un altro taglio ed è una chiusura.",
	},
	["cls.rogue.battle.w29.flurry.005"] = {
		"Quella era la premessa. Questa è la sentenza.",
		"Tutti quei colpetti erano la domanda. Ecco la mia risposta.",
		"Finora hai letto le clausole in piccolo. Ora arriva il titolo.",
	},
	["cls.rogue.battle.w29.flurry.006"] = {
		"Uno scatto, poi l'attesa. La prontezza torna, se non la supplico.",
		"Brucio la velocità in un colpo solo, poi tengo ferme le mani finché si ricarica.",
		"La sveltezza finisce prima di tutto il resto. Per questo non la spreco in fronzoli.",
	},
	["cls.rogue.battle.w29.flurry.007"] = {
		"arretra di mezzo passo e aspetta, le mani svelte ferme per un istante.",
		"scivola fuori portata tra una raffica e l'altra, in attesa che la velocità torni nelle gambe.",
		"si ferma al limite della portata nemica, raccogliendo il prossimo scatto come una moneta in pugno.",
	},
	["cls.rogue.battle.w29.flurry.008"] = {
		"Un attimo. Mi ricarico. Nel frattempo, sbaglia pure mira.",
		"Concedimi una pausa tra le parti veloci. La prossima parte veloce non ti piacerà.",
		"Quella era la parte rapida. Adesso c'è quella in cui schivo finché la rapidità non torna.",
	},
	["cls.rogue.battle.w29.flurry.009"] = {
		"Picchia più forte. Ma si gira più piano. Io vivo in quella differenza.",
		"Più pesante di me in tutto, tranne una cosa. Quella cosa è la velocità, e ne ho portata tanta.",
		"Che si porti dietro tutto quel peso. Io porto quasi niente, ed è tutto il mio piano.",
	},
	["cls.rogue.battle.w29.flurry.010"] = {
		"Bella armatura. Dev'essere scomodo girarsi, là dentro.",
		"Tutto quel ferro, e prima devi comunque prendermi.",
		"Hai portato un muro. Io cuoio morbido e un altro posto dove stare.",
	},
	["cls.rogue.battle.w29.flurry.011"] = {
		"si muove tra cuoio leggero e angoli rapidi, senza zavorra ai piedi.",
		"entra nello scontro leggero: cuoio morbido, giunture sciolte, niente che sferragli.",
		"non porta ferro degno di questo nome, e si muove come chi non ne ha mai sentito la mancanza.",
	},
	["cls.rogue.battle.w29.flurry.012"] = {
		"Se il colpo finale fallisce, ho speso tutto. Quindi non fallisce.",
		"Il colpo grosso mi svuota. Se lo manco, resto solo una persona troppo vicina.",
		"Tutto sull'ultimo colpo. Dietro non c'è nessuna riserva a cui attingere.",
	},
	["cls.rogue.battle.w29.flurry.013"] = {
		"Più velocità di te, non più forza. La velocità basta.",
		"Non ti batterò in resistenza. Ti batterò sul tempo, e quello viene prima.",
		"La forza è una storia lunga. La velocità una corta, e io la racconto bene.",
	},
	["cls.rogue.battle.w29.flurry.014"] = {
		"Un nodo, due nodi, tre. Poi tiro, e la rete si chiude tutta.",
		"Ogni varco è un nodo sulla corda. Il colpo finale è lo strattone.",
		"Lego, lego, lego. Poi tiro. Il nemico non vede mai i nodi, solo lo strattone.",
	},
	["cls.rogue.battle.w29.flurry.015"] = {
		"scatena una raffica, poi fa un passo indietro come chi aspetta il resto.",
		"spende una raffica improvvisa di colpi e poi, con tutta calma, si limita a togliersi di mezzo.",
		"passa in un attimo dal turbine alla passeggiata: la velocità spesa, non ancora tornata.",
	},
	["cls.rogue.battle.w29.flurry.016"] = {
		"Ecco la battuta finale. Tutto il resto era preparazione.",
		"Ogni barzelletta ha bisogno di una premessa. Tu stai ridendo della premessa.",
		"Ti è sfuggito il crescendo. Peccato: il finale rende di più se lo vedi arrivare.",
	},
	["cls.rogue.battle.w29.flurry.017"] = {
		"Niente svolazzi. Ogni gesto rapido si ripaga, o non lo faccio.",
		"Il gioco di gambe elegante costa quanto quello utile. Compra solo quello utile.",
		"Di prontezza ne ho tanta e non una goccia di più. Niente va sprecato per fare scena.",
	},
	["cls.rogue.battle.w29.flurry.018"] = {
		"raccoglie ogni piccolo vantaggio in un unico colpo improvviso.",
		"smette di scalfire e, d'un tratto, mette tutto in un colpo solo.",
		"chiude la serie di tagli pazienti e ci scaglia dietro tutto il loro peso in un colpo.",
	},
	["cls.rogue.battle.w29.flurry.019"] = {
		"Prima alzo il ritmo. Poi tutto quello che segue arriva più in fretta.",
		"Prima sveltisco le mani, come un tamburino che accelera il tempo. Il resto va dietro a quel ritmo.",
		"Spendo un piccolo finale sulla velocità stessa. Da lì in poi lo scontro corre più veloce per me.",
	},
	["cls.rogue.battle.w29.flurry.020"] = {
		"La sinistra non è per bellezza. Guarda lei, e ti prende la destra.",
		"Una mano per distrarre, una per lavorare. Nessuna delle due è quella educata.",
		"Tieni d'occhio la mano davanti. L'altra ti ringrazia.",
	},
	["cls.rogue.battle.w29.flurry.021"] = {
		"Per un po' non arriva niente a segno. Spendi bene quel po'.",
		"Per un breve tratto posso rendermi imprendibile. Non a lungo. Abbastanza, se uso la testa.",
		"Un breve tratto in cui nessuno mi tocca. Usalo per migliorare la posizione, non per vantarti.",
	},
	["cls.rogue.battle.w29.flurry.022"] = {
		"copre la distanza con uno scatto improvviso e per niente elegante.",
		"attraversa lo spazio che resta con una corsa che nessuno chiamerebbe dignitosa, e arriva.",
		"parte a rotta di collo per qualche falcata, e d'un tratto è lì, al fianco del nemico.",
	},
	["cls.rogue.battle.w29.flurry.023"] = {
		"È occupato con chi gli sta davanti. Io resto sul suo fianco.",
		"Il rumore se lo prenda la prima fila. Il mio compito è stargli al fianco e tagliare in silenzio.",
		"Vicino al fianco, fuori dal suo sguardo, a costruire varchi mentre litiga con chi sta davanti.",
	},
	["cls.rogue.battle.w29.flurry.024"] = {
		"Tieni tu la sua attenzione. Ai dettagli penso io.",
		"Tienilo girato verso di te. Io sarò il piccolo problema ostinato al suo fianco.",
		"Tu fai il muro. Io sarò lo spiffero che passa dalle crepe.",
	},
	["cls.rogue.battle.w29.flurry.025"] = {
		"Non serviranno molti passi. Li farò comunque come si deve.",
		"Meno portata e meno velocità di me. Terrò comunque i piedi in ordine: le abitudini contano.",
		"Facile, forse. Ma i miei piedi non si impigriscono per nessuno.",
	},
	["cls.rogue.battle.w29.flurry.026"] = {
		"spende i varchi in un colpo basso e duro che inchioda il nemico sul posto.",
		"trasforma i varchi accumulati in un unico colpo che scuote, e il nemico rimane lì, senza più equilibrio.",
		"scambia il vantaggio raccolto con un colpo che blocca il nemico dov'è, per un attimo senza difese.",
	},
	["cls.rogue.battle.w29.flurry.027"] = {
		"Prima allento la copertura. Poi ogni taglio va più a fondo.",
		"Spendo qualche varco per allentare ciò dietro cui si ripara. Il resto dello scontro costa meno.",
		"Qualunque cosa lo protegga, pelle, piastre o guscio, ne sollevo un angolo prima di tutto.",
	},
	["cls.rogue.battle.w29.flurry.028"] = {
		"Vado a scatti. Resta per il prossimo.",
		"Mi accendo e mi spengo in fretta. Goditi la pausa finché dura.",
		"Veloce, poi meno veloce, poi un fulmine. Capirai lo schema troppo tardi.",
	},
	["cls.rogue.battle.w29.flurry.029"] = {
		"L'attesa tra uno scatto e l'altro non è debolezza. È la pausa nella musica.",
		"La gente vede la raffica e non nota la pausa. È nella pausa che decido.",
		"Colpisci, svuotati, riempiti. Ho smesso di temere il vuoto: è lì che penso.",
	},
	["cls.rogue.battle.w29.flurry.030"] = {
		"Basta riscaldamento. Ecco la cosa vera.",
		"Quelli erano gli spiccioli. Adesso l'oro.",
		"Finora ho bussato alla porta. Adesso la scardino.",
	},
	["cls.rogue.battle.w29.flurry.031"] = {
		"Ogni varco che costruisco è di questo nemico. Sprecato, se ne va con lui.",
		"Il lavoro preparatorio non si porta altrove. Quello che costruisco qui, lo spendo qui.",
		"Costruito su questo nemico, speso su questo nemico. Niente di ciò che accumulo viene via con me.",
	},
	["cls.rogue.battle.w29.flurry.032"] = {
		"Che sia grosso e lento. Grosso e lento è la mia taglia preferita.",
		"Qualcosa di pesante, spero. Le cose pesanti ci mettono un po' a girarsi, io no.",
		"Se è del tipo goffo, bene. Goffo è un altro modo di dire porta aperta.",
	},
	["cls.rogue.battle.w29.flurry.033"] = {
		"Tu hai più stazza. Io sto in più posti. Vediamo cosa conta.",
		"Un buon colpo tuo basterebbe. Quindi prima dovrai trovarmi.",
		"Braccia forti. Piedi lenti, spero. Mettiamo alla prova la speranza.",
	},
	["cls.rogue.battle.w29.flurry.034"] = {
		"Niente piastre addosso. Ma neanche niente che mi rallenti.",
		"Indosso quanto basta per essere presentabile, e non un punto che pesi.",
		"Cuoio leggero, piedi leggeri, dita leggere. Conseguenze pesanti.",
	},
	["cls.rogue.battle.w29.flurry.035"] = {
		"arriva con una raffica improvvisa di colpi brevi e veloci.",
		"esplode in movimento: tre tagli rapidi, finiti prima che il nemico pianti i piedi.",
		"scatta avanti tutto d'un pezzo, e la prima raffica arriva prima che il nemico si sia messo in guardia.",
	},
	["cls.rogue.battle.w29.flurry.036"] = {
		"diventa un turbine di colpi brevi, mai dove era l'ultimo.",
		"colpisce veloce e basso, ogni volta da un punto nuovo, come se fosse in più d'uno.",
		"colpisce, si sposta, colpisce, si sposta: un piccolo vortice stretto attorno al nemico.",
	},
	["cls.rogue.battle.w29.flurry.037"] = {
		"Metà della mia prontezza va nel trovare un posto migliore, non nel colpire.",
		"La cosa più veloce che faccio non è il taglio. È il passo che lo precede.",
		"Uno scatto di lato, poi colpisci da lì. La velocità spesa per la posizione non è mai sprecata.",
	},
	["cls.rogue.battle.w29.flurry.038"] = {
		"tocca appena il nemico, quasi per gioco, come per segnare un punto.",
		"piazza un tocco leggero, all'apparenza distratto, e il nemico non capisce a cosa servisse.",
		"tocca il nemico una, due, tre volte, piccoli colpetti come un sarto che segna la stoffa prima del taglio.",
	},
	["cls.rogue.battle.w29.flurry.039"] = {
		"Ho messo da parte qualcosa per te. Mi pare il momento.",
		"Mi hai dato dei varchi. Io li colleziono. Ecco la collezione intera.",
		"Pazienza, pazienza, pazienza. E adesso, niente affatto.",
	},
	["cls.rogue.battle.w29.flurry.040"] = {
		"non offre niente da colpire al nemico più forte, da un fianco all'altro.",
		"tratta la forza del nemico come una porta pesante che si apre: facile sgusciarle accanto mentre si muove.",
		"si muove attorno al nemico più forte come un passero attorno a un bue, sempre vicino e mai preso.",
	},
	["cls.rogue.battle.w29.flurry.041"] = {
		"gira dal lato opposto del nemico mentre questo si sfoga contro la prima fila.",
		"fa un giro largo mentre il nemico è occupato con altri, e si sistema al suo fianco per il lavoro paziente.",
		"tiene qualcun altro tra sé e lo sguardo del nemico, e lavora sul fianco.",
	},
	["cls.rogue.battle.w29.flurry.042"] = {
		"Finale piccolo ora, o grosso fra tre tagli? Leggi il nemico e scegli.",
		"Spendere presto per una chiusura modesta, o rischiare per quella grande. Dipende da cosa fa adesso.",
	},
	["cls.rogue.battle.w29.mark.001"] = {
		"Mi legge l'odore, non la faccia. I miei trucchi sono fatti per gli occhi.",
		"A un naso non importa come tengo le spalle. Allora a mentire saranno i piedi.",
	},
	["cls.rogue.battle.w29.mark.002"] = {
		"Buono, eh. Non ho niente che valga la pena mangiare. O almeno, non lo cedo.",
		"Sciò. Qui c'è poca carne e moltissimo gioco sporco.",
	},
	["cls.rogue.battle.w29.mark.003"] = {
		"guarda le orecchie dell'animale, non i denti: girano per prime.",
		"tiene d'occhio le orecchie della bestia, che tradiscono il balzo un attimo prima.",
		"legge le orecchie della creatura, non i denti.",
	},
	["cls.rogue.battle.w29.mark.004"] = {
		"Su quattro zampe gira più lento di me. Resta alla sua spalla.",
		"Non sa voltarsi come me. La sua spalla è il posto più sicuro a portata di mano.",
		"Restagli di fianco. Girarsi è l'unica cosa che fa male.",
	},
	["cls.rogue.battle.w29.mark.005"] = {
		"Niente di personale. Sei solo tra me e dove devo andare.",
		"Lo so, c'eri prima tu. Il giro largo non lo faccio lo stesso.",
	},
	["cls.rogue.battle.w29.mark.006"] = {
		"Nei suoi occhi nessun rancore. Solo fame, o paura, o tutte e due. Quasi preferirei il rancore.",
		"Non ce l'ha con me. Chissà perché, così è peggio.",
	},
	["cls.rogue.battle.w29.mark.007"] = {
		"si abbassa all'altezza dell'animale, occhi negli occhi, come per dissuaderlo.",
		"scende al livello della bestia, l'acciaio disteso lungo l'avambraccio.",
	},
	["cls.rogue.battle.w29.mark.008"] = {
		"Neanche una tasca. Lo faccio solo per tenermi in esercizio.",
		"Nemmeno una moneta addosso, e cerchi guai lo stesso. Pessimo affare, amico.",
		"Niente tasche. Questa è beneficenza.",
	},
	["cls.rogue.battle.w29.mark.009"] = {
		"Denti davanti, artigli davanti. Tutto quello che ha punta da una parte sola.",
		"Tutte le sue armi guardano avanti. Io sarò l'unica cosa che non lo fa.",
	},
	["cls.rogue.battle.w29.mark.010"] = {
		"Lo tieni come se qualcuno ti avesse spiegato come. Io ho imparato da gente che non spiegava.",
		"Chi ti ha insegnato quella guardia? Fatti ridare i soldi.",
	},
	["cls.rogue.battle.w29.mark.011"] = {
		"lancia un'occhiata alla cintura dell'avversario e conta le borse, per pura abitudine.",
		"nota d'istinto quale lato della cintura nemica pesa di più.",
	},
	["cls.rogue.battle.w29.mark.012"] = {
		"Mi guarda negli occhi. Bene: gli occhi sono l'unica parte di me che mente.",
		"Che mi legga pure la faccia. Ci ho messo sopra la cosa sbagliata apposta.",
	},
	["cls.rogue.battle.w29.mark.013"] = {
		"Su, minacciami. Avrò finito prima della parte migliore.",
		"Comincia pure il discorso. Ti interrompo io.",
		"Grida, se ti aiuta. Non ti aiuterà.",
	},
	["cls.rogue.battle.w29.mark.014"] = {
		"Sotto quel mantello c'è tutto ciò che conta. E un mantello non è un'armatura.",
		"Tanta stoffa e tante fibbie, e le parti importanti stanno sempre lì dove stanno.",
	},
	["cls.rogue.battle.w29.mark.015"] = {
		"misura con un'occhiata l'allungo dell'avversario contro il proprio.",
		"confronta le braccia dell'avversario con le proprie e scivola mezzo passo dentro la differenza.",
	},
	["cls.rogue.battle.w29.mark.016"] = {
		"Stessa altezza, stesse due mani. Peccato che se ne vada uno solo.",
		"Fatti uguali, tu e io. Cambiano solo le abitudini.",
	},
	["cls.rogue.battle.w29.mark.017"] = {
		"Una persona pensa, e chi pensa esita. Quell'esitazione vale più di qualsiasi filo.",
		"Ha una testa. Le teste si fermano a chiedersi le cose. Io no.",
	},
	["cls.rogue.battle.w29.mark.018"] = {
		"Tieni le mani dove posso vederle. Ah, vecchia battuta. Le mie stanno altrove.",
		"Mani in vista, prego. Le mie no, naturalmente.",
	},
	["cls.rogue.battle.w29.mark.019"] = {
		"Togliti quell'espressione dalla faccia. Ah, è proprio la tua faccia.",
		"Non guardarmi così. Ah, è la tua faccia di tutti i giorni.",
	},
	["cls.rogue.battle.w29.mark.020"] = {
		"Non sussulterà. Pazienza: il sussulto era solo una cortesia.",
		"Lì dentro non c'è più niente da spaventare. Meglio, spaventare fa perdere tempo.",
	},
	["cls.rogue.battle.w29.mark.021"] = {
		"Torna a letto. Chi ti ha sepolto ha lavorato male.",
		"Fuori dalla fossa, eh? Ti rimbocco le coperte io.",
		"Già in giro? Non durerà.",
	},
	["cls.rogue.battle.w29.mark.022"] = {
		"sceglie un punto dove la stoffa marcita si apre, e non lo molla più con lo sguardo.",
		"studia le cuciture allentate addosso al morto e ne sceglie una.",
	},
	["cls.rogue.battle.w29.mark.023"] = {
		"Ciò che lo tiene insieme non è carne. Trovalo, taglialo.",
		"Qualcosa tiene in fila queste ossa. Miro ai fili.",
		"Taglia ciò che lo regge, non ciò di cui è fatto.",
	},
	["cls.rogue.battle.w29.mark.024"] = {
		"Niente borsa, niente tasche, niente maniere. Sei un pessimo bersaglio.",
		"Neanche un soldo addosso. Che spreco di cadavere.",
	},
	["cls.rogue.battle.w29.mark.025"] = {
		"I morti non si stancano. Allora dovrò essere io a non sbagliare.",
		"Non rallenterà più tardi. Quindi il meglio va fatto subito.",
		"Questo non si stanca. Spendi bene, spendi presto.",
	},
	["cls.rogue.battle.w29.mark.026"] = {
		"si tiene fuori portata delle mani adunche, che si serrano su tutto ciò che sfiorano.",
		"resta appena oltre le dita che artigliano l'aria.",
	},
	["cls.rogue.battle.w29.mark.027"] = {
		"Vuoi un patto? Io tratto solo in monete, e tu non ne hai.",
		"Tieniti le tue offerte. Ho visto firmare contratti peggiori in osteria.",
	},
	["cls.rogue.battle.w29.mark.028"] = {
		"Si crede la cosa più furba qui intorno. È il mio tipo preferito.",
		"Una superbia così antica lascia porte spalancate.",
	},
	["cls.rogue.battle.w29.mark.029"] = {
		"stringe gli occhi nel puzzo di zolfo e trova il varco sotto il braccio del demone.",
		"attraversa il fetore di zolfo senza rallentare, lo sguardo sul peso del demone.",
	},
	["cls.rogue.battle.w29.mark.030"] = {
		"Corna, artigli, coda. Sei tutto maniglie.",
		"Quanti appigli. Che generosità.",
	},
	["cls.rogue.battle.w29.mark.031"] = {
		"Sa cosa voglio prima ancora che lo voglia. Allora smetto di volere e mi muovo.",
		"Non pensare avanti: si nutre dei piani. Prima muoviti, poi pensa.",
	},
	["cls.rogue.battle.w29.mark.032"] = {
		"Niente reni, niente ginocchia, niente nervi. Sarà un minuto lungo.",
		"Lì dentro niente fa male nei soliti punti. Ne troverò di insoliti.",
	},
	["cls.rogue.battle.w29.mark.033"] = {
		"Aspetta. Nessuno mi aveva detto di portare una pala.",
		"Qualcuno doveva avvisarmi che servivano secchio e scopa.",
		"Devo combatterti o raccoglierti con la paletta?",
	},
	["cls.rogue.battle.w29.mark.034"] = {
		"osserva dove la cosa si raccoglie prima di ogni affondo, e segna quel punto.",
		"individua la parte più densa della creatura e decide che quello è il centro.",
	},
	["cls.rogue.battle.w29.mark.035"] = {
		"Non ha una faccia con cui guardarmi. Allora conta meno il dove, più il quando.",
		"Niente occhi da ingannare. Solo il tempo giusto, allora.",
	},
	["cls.rogue.battle.w29.mark.036"] = {
		"Non ho idea di quale sia il tuo davanti. Credo che non lo sappia neanche tu.",
		"Davanti, dietro? Con te si tira a indovinare.",
	},
	["cls.rogue.battle.w29.mark.037"] = {
		"Grosso, lento, e fiero di entrambe le cose. Ci posso lavorare.",
		"Tutta quell'altezza e nemmeno un'occhiata alle tue caviglie.",
	},
	["cls.rogue.battle.w29.mark.038"] = {
		"Stai tra i suoi piedi: non può pestare quello che ha sotto.",
		"Con questo, vicino è più sicuro di lontano. Lontano è dove cadono i pugni.",
	},
	["cls.rogue.battle.w29.mark.039"] = {
		"individua l'incavo dietro il ginocchio del gigante, molto in alto, e ci si avvia.",
		"guarda il tendine sopra il tallone del gigante come un taglialegna guarda una tacca.",
		"risale con lo sguardo la gamba del gigante, poi sceglie il tallone.",
	},
	["cls.rogue.battle.w29.mark.040"] = {
		"Più sono grossi, più c'è da colpire.",
		"C'è tanto di te da prendere di mira. Cercherò di non sprecarne niente.",
		"Quanta roba. Da dove comincio?",
	},
	["cls.rogue.battle.w29.mark.041"] = {
		"Le scaglie si sovrappongono come tegole. E le tegole hanno un verso.",
		"Ogni scaglia va in un senso. Si va contro.",
	},
	["cls.rogue.battle.w29.mark.042"] = {
		"Tieniti il tesoro. Voglio solo un dente da mostrare in giro.",
		"No, il tuo tesoro non mi interessa. Quasi.",
		"Calma. Il tuo oro è al sicuro. Più o meno.",
	},
	["cls.rogue.battle.w29.mark.043"] = {
		"si tiene sul fianco del drago, a pari distanza dalle fauci e dalla coda.",
		"scivola lungo il fianco della creatura, dove né la testa né la coda arrivano comode.",
	},
	["cls.rogue.battle.w29.mark.044"] = {
		"Chi ti ha caricato? Digli che gli mando il conto delle riparazioni.",
		"Bei rivetti. Ne prendo qualcuno.",
	},
	["cls.rogue.battle.w29.mark.045"] = {
		"Ascolta il clic prima che si muova. Un clic c'è sempre.",
		"Qualcosa lì dentro s'inceppa prima di ogni affondo. Aspetta l'inceppo.",
	},
	["cls.rogue.battle.w29.mark.046"] = {
		"fa scorrere lo sguardo sulle lamiere, in cerca del pannello avvitato da una mano stanca.",
		"studia le giunture della macchina come se stimasse una cassaforte.",
	},
	["cls.rogue.battle.w29.mark.047"] = {
		"Niente tasche, ma scommetto che le tue budella di ferro valgono qualcosa.",
		"Stai lì. Sto calcolando quali pezzi si vendono.",
		"Resta in posa. Sto stimando gli ingranaggi.",
	},
	["cls.rogue.battle.w29.nerve.001"] = {
		"La testa fredda serve. Metto la paura su una mensola e la riprendo dopo, quando c'è tempo.",
		"Sulla mensola, la paura. La spolvero dopo.",
	},
	["cls.rogue.battle.w29.nerve.002"] = {
		"Ho paura, sì. Anche le mani spaventate sono mani. Usale.",
		"Che guardi pure, la paura, purché tenga le dita lontane dal lavoro.",
	},
	["cls.rogue.battle.w29.nerve.003"] = {
		"svuota il viso di ogni espressione in un attimo, e non lascia niente da leggere.",
		"si fa d'un tratto inespressivo in volto, ogni pensiero ripiegato dove il nemico non arriva.",
	},
	["cls.rogue.battle.w29.nerve.004"] = {
		"Ho scelto da dove uscire prima ancora di scegliere dove mettermi. Ora quella parte di me può tacere.",
		"Via d'uscita scelta. Il resto della testa è libero.",
	},
	["cls.rogue.battle.w29.nerve.005"] = {
		"Avevo altri programmi per quest'ora. Quasi tutti con una sedia.",
		"C'era una sedia che mi aspettava. Peccato.",
	},
	["cls.rogue.battle.w29.nerve.006"] = {
		"In qualche taverna servono stufato a gente che ha fatto scelte migliori.",
		"Qualcuno, adesso, mangia stufato caldo. A me tocca questo.",
	},
	["cls.rogue.battle.w29.nerve.007"] = {
		"piega le dita di una mano, piano, come per controllare che rispondano.",
		"apre e chiude il pugno una volta, e il piccolo tremito sparisce.",
	},
	["cls.rogue.battle.w29.nerve.008"] = {
		"Pensieri lenti, mani svelte. Mai il contrario.",
		"Pensa piano. Lascia che a correre siano le mani.",
	},
	["cls.rogue.battle.w29.nerve.009"] = {
		"Farmi beccare da una cosa così. Al mio orgoglio serviranno dei punti.",
		"Mi ha scoperto proprio quello. Ci rimuginerò sopra per una settimana.",
	},
	["cls.rogue.battle.w29.nerve.010"] = {
		"Chi porta più ferro addosso se lo prenda. Io starò dove non guarda.",
		"Davanti l'armatura più pesante. Io prendo l'angolo.",
	},
	["cls.rogue.battle.w29.nerve.011"] = {
		"Non toccarlo ancora. Lascia che si fissi su chi lo tiene, poi vai.",
		"Aspetta che si incolli a chi sta davanti. Allora, e solo allora.",
	},
	["cls.rogue.battle.w29.nerve.012"] = {
		"resta indietro un momento, lasciando che il nemico scelga prima qualcun altro da odiare.",
		"aspetta mezzo passo indietro, finché il nemico non sceglie chi colpire.",
	},
	["cls.rogue.battle.w29.nerve.013"] = {
		"Se è proprio questo lo scontro che mi finisce, che almeno sia interessante.",
		"Se questo scontro chiude la partita, che almeno non annoi.",
	},
	["cls.rogue.battle.w29.nerve.014"] = {
		"Eccola, la stanzetta fredda nella testa dove niente urla. Restaci.",
		"Dentro la stanza fredda. Lì niente alza la voce.",
	},
	["cls.rogue.battle.w29.nerve.015"] = {
		"lascia lo sguardo morbido e largo, per abbracciare tutto lo scontro e non un punto solo.",
		"allarga lo sguardo fino a tenere i margini dello scontro oltre al centro.",
	},
	["cls.rogue.battle.w29.nerve.016"] = {
		"Fallo bene, anche se nessuno guarda. Soprattutto allora.",
		"Lavoro pulito, pubblico o no. È l'unico orgoglio che valga la pena tenersi.",
	},
	["cls.rogue.battle.w29.nerve.017"] = {
		"alza gli occhi al cielo davanti al nemico, come chi aveva tutt'altri programmi.",
		"ha per un attimo l'aria seccata di chi è stato tirato su da una poltrona comoda.",
	},
	["cls.rogue.battle.w29.nerve.018"] = {
		"Le ginocchia vorrebbero discuterne. Potranno sporgere reclamo più tardi.",
		"Ginocchia, non adesso. Protestate dopo.",
	},
	["cls.rogue.battle.w29.nerve.019"] = {
		"Cosa vuole: vincere, o essere lasciato in pace? La risposta cambia tutto.",
		"Rabbia o paura? Si combattono in modo diverso, e voglio sapere quale.",
	},
	["cls.rogue.battle.w29.nerve.020"] = {
		"posa due dita sull'impugnatura per un attimo, come certuni toccano ferro.",
		"tocca l'impugnatura una volta, per scaramanzia, anche se negherebbe di crederci.",
	},
	["cls.rogue.battle.w29.nerve.021"] = {
		"Combatti come se non dovesse arrivare nessuno. Chi arriva, è un regalo.",
		"Non contare su nessuno. Chi si presenta è un di più.",
	},
	["cls.rogue.battle.w29.nerve.022"] = {
		"scivola lungo il margine della mischia, tenendo sempre un alleato fra sé e l'attenzione del nemico.",
		"si sposta sul fianco, con un alleato più corazzato tra sé e il nemico.",
	},
	["cls.rogue.battle.w29.nerve.023"] = {
		"La voglia di scappare è un cane al guinzaglio corto. Lascialo tirare. Non mollarlo.",
		"La fuga sta al guinzaglio. Può tirare quanto vuole.",
	},
	["cls.rogue.battle.w29.nerve.024"] = {
		"borbotta tra sé qualcosa che potrebbe essere una battuta, e ne trae una certa saldezza.",
		"mormora una frase asciutta a nessuno, e le spalle si abbassano un poco.",
	},
	["cls.rogue.battle.w29.nerve.025"] = {
		"Potevo girarci intorno. Si può sempre girare intorno. Troppo tardi per pensarci.",
		"C'era una strada più larga. Troppo tardi per rimpiangerla.",
	},
	["cls.rogue.battle.w29.nerve.026"] = {
		"Il primo secondo è il più rumoroso. Superalo, e il resto si calma.",
		"La parte peggiore è il primo istante. Poi è solo lavoro.",
	},
	["cls.rogue.battle.w29.nerve.027"] = {
		"serra la mascella e smette di chiedersi se restare. La scelta è fatta.",
		"decide, e si vede, e non torna più sulla decisione.",
	},
	["cls.rogue.battle.w29.nerve.028"] = {
		"Diamo un nome alla paura. Ecco: non voglio essere colpito. Annotato. Avanti il prossimo.",
		"Quello che temo ha un nome, ed è un nome piccolo. Vai.",
	},
	["cls.rogue.battle.w29.nerve.029"] = {
		"Tienimelo fermo. Solo un momento. È tutto quello che ti chiedo.",
		"Tienilo girato verso di te. Al resto penso io.",
	},
	["cls.rogue.battle.w29.nerve.030"] = {
		"Se si gira verso di me, smetto di colpire e divento noioso. I noiosi campano di più.",
		"Mi sta guardando. Rallenta. Sii scialbo per un attimo.",
	},
	["cls.rogue.battle.w29.nerve.031"] = {
		"Butta fuori la paura col fiato e tieni il resto. Trucco da poco, funziona.",
		"Lascia uscire la paura col prossimo respiro. Tieni il filo.",
	},
	["cls.rogue.battle.w29.nerve.032"] = {
		"Una vocina in fondo alla testa dice di andarsene. La ringrazio e resto.",
		"La vocina dice vattene. Grazie, vocina. No.",
	},
	["cls.rogue.battle.w29.nerve.033"] = {
		"La calma non è la paura sparita. È la paura che si mette a sedere.",
		"La paura non se n'è andata. Si è solo seduta.",
	},
	["cls.rogue.battle.w29.nerve.034"] = {
		"L'orgoglio dice resta e fagli vedere. Il buon senso, per una volta, è d'accordo. Succede di rado.",
		"Orgoglio e buon senso d'accordo, per una volta. Resta.",
	},
	["cls.rogue.battle.w29.nerve.035"] = {
		"Volevo essere altrove. Desiderio annotato, desiderio respinto. Al lavoro.",
		"Altrove sarebbe bello. Altrove non assume.",
	},
	["cls.rogue.battle.w29.nerve.036"] = {
		"Qui nessuno mi paga per avere fegato. Questo lo faccio a prezzo di costo.",
		"Coraggio non retribuito. Il genere che mi piace meno.",
	},
	["cls.rogue.battle.w29.nerve.037"] = {
		"Il segreto per sembrare calmi è essere troppo occupati per qualunque altra cosa.",
		"Troppo da fare per farsi prendere dal panico. La calma è tutta qui.",
	},
	["cls.rogue.battle.w29.nerve.038"] = {
		"Se ne esco {g:intero|intera}, mi compro il pane buono. Quello che costa.",
		"Prima esci da qui, poi il pane buono. Questo è il patto.",
	},
	["cls.rogue.battle.w29.nerve.039"] = {
		"Il dubbio arriva all'inizio e se ne va al primo colpo ben assestato. Tieni duro fino ad allora.",
		"Il dubbio non sopravvive al primo colpo pulito. Arrivaci.",
	},
	["cls.rogue.battle.w29.nerve.040"] = {
		"Le mani lo sanno fare. Lasciale guidare, e smetti di interromperle.",
		"Prima le mani, poi i pensieri. Non metterti in mezzo.",
	},
	["cls.rogue.battle.w29.nerve.041"] = {
		"Quel formicolio gelido dietro il collo. Vecchia conoscenza. Vuol dire stare attenti.",
		"Mi pizzica la nuca. Bene. Ascoltala.",
	},
	["cls.rogue.battle.w29.nerve.042"] = {
		"Niente pensieri sul dopo. Il dopo non esiste ancora.",
		"Il dopo è una diceria. Conta solo questo.",
	},
	["cls.rogue.battle.w29.nerve.043"] = {
		"Almeno la paura è onesta. Mi sta dicendo che questo conta.",
		"La paura si presenta solo per le cose che contano. Quindi questa conta.",
	},
	["cls.rogue.battle.w29.nerve.044"] = {
		"Non sperare. Sperare è distogliere lo sguardo. Guarda.",
		"Spera dopo. Adesso guarda.",
	},
	["cls.rogue.battle.w29.nerve.045"] = {
		"Non devo vincere. Devo non perdere, che è un mestiere più discreto.",
		"Basta non perdere. Vincere è un extra.",
	},
	["cls.rogue.battle.w29.nerve.046"] = {
		"Ogni scontro comincia con una piccola bugia: andrà bene. Poi vado e la rendo vera.",
		"Dillo, che andrà bene. Poi fallo succedere.",
	},
	["cls.rogue.battle.w29.nerve.047"] = {
		"Se va storta, ho troppo orgoglio per urlare. È già qualcosa.",
		"Qualunque cosa succeda, niente urla. L'orgoglio a qualcosa serve.",
	},
	["cls.rogue.battle.w29.nerve.048"] = {
		"Farsi vedere per primi brucia. Bene. Che bruci fino in fondo.",
		"Mi ha visto per primo. Brucia. Usa il bruciore.",
	},
	["cls.rogue.battle.w29.nerve.049"] = {
		"Vorrei essere qualcuno di molto piccolo e molto lontano. E invece sono questo.",
		"Lontano da qui, qualcuno piccolo e al sicuro. Non io.",
	},
	["cls.rogue.battle.w29.nerve.050"] = {
		"stringe le spalle, si fa più {g:piccolo|piccola}, e aspetta di vedere cosa ne farà il nemico.",
		"si rimpicciolisce un poco e aspetta di vedere come reagirà il nemico.",
	},
	["cls.rogue.battle.w29.nerve.051"] = {
		"ride, una risata breve e fuori tempo, per qualcosa che nessun altro vede.",
		"si lascia sfuggire una risatina strana, troppo presto e senza motivo.",
	},
	["cls.rogue.battle.w29.nerve.052"] = {
		"ammutolisce in un modo che non ha niente di pacifico.",
		"tace, ed è un silenzio che non riposa affatto.",
	},
	["cls.rogue.battle.w29.nerve.053"] = {
		"alza il mento di un soffio: orgoglio, chiaramente, e una buona dose di testardaggine.",
		"solleva appena il mento, tutto orgoglio e cocciutaggine.",
	},
	["cls.rogue.battle.w29.nerve.054"] = {
		"borbotta una lamentela contro la fortuna in generale, senza grandi speranze che ascolti.",
		"brontola qualcosa di acido alla sorte, che come al solito non ascolta.",
	},
	["cls.rogue.battle.w29.nerve.055"] = {
		"fa un verso breve e piatto, il verso di chi corregge un piano sul momento.",
		"emette un mugugno piatto, come chi cancella una riga e ne scrive un'altra.",
	},
	["cls.rogue.battle.w29.nerve.056"] = {
		"sembra, per un solo istante senza difese, qualcuno che vorrebbe essere ovunque tranne qui.",
		"mostra, per un attimo, la faccia di chi vorrebbe trovarsi altrove.",
	},
	["cls.rogue.battle.w29.nerve.057"] = {
		"Dimmi quando ti si è attaccato. Prima non lo tocco.",
		"Grida quando è tuo. Fino ad allora, sono un mobile.",
		"Avvisami quando si è fissato su di te. Non un attimo prima.",
	},
	["cls.rogue.battle.w29.nerve.058"] = {
		"Chi cura, qui, guarda prima la prima fila. Giusto. Allora io bado alla mia pelle.",
		"Nessuno rattoppa me per primo. Quindi non devo farmi rattoppare.",
	},
	["cls.rogue.battle.w29.nerve.059"] = {
		"tiene il conto preciso di chi il nemico sta guardando, e non è mai su quella lista.",
		"segue l'attenzione del nemico mentre si sposta, e sta sempre dove non c'è.",
	},
	["cls.rogue.battle.w29.nerve.060"] = {
		"In compagnia, la cosa coraggiosa è la cosa paziente. Aspetta.",
		"Con gli amici davanti, il coraggio è saper aspettare.",
	},
	["cls.rogue.battle.w29.nerve.061"] = {
		"Tutta questa gente fra me e lui. Potrei quasi rilassarmi. Quasi.",
		"Parecchia armatura tra me e quel coso. Quasi una comodità.",
	},
	["cls.rogue.battle.w29.nerve.062"] = {
		"lascia che sia la prima fila a prendersi l'assalto, e misura il varco che si apre dall'altra parte del nemico.",
		"lascia ad altri la carica e cerca con gli occhi lo spazio che lascia.",
	},
	["cls.rogue.battle.w29.nerve.063"] = {
		"Questo pesa più di me. Allora non scambio colpi. Scambio attimi.",
		"Troppo forte da affrontare di petto. Affrontalo di sbieco.",
	},
	["cls.rogue.battle.w29.nerve.064"] = {
		"misura la mole di quella cosa, si irrigidisce un istante, e non arretra di un passo.",
		"squadra il nemico due volte, non gli piace nessuna delle due risposte, e resta.",
	},
	["cls.rogue.battle.w29.nerve.065"] = {
		"È più debole e non lo sa. Allora fai in fretta. La fretta è gentile.",
		"Piccolo e testardo. Farò presto.",
	},
	["cls.rogue.battle.w29.nerve.066"] = {
		"diventa d'un tratto di una prudenza estrema, ogni svolazzo abbandonato, ogni gesto piccolo.",
		"smette di mettersi in mostra. Qui serve la versione semplice e attenta.",
	},
	["cls.rogue.battle.w29.nerve.067"] = {
		"{target}. Il nome me lo ricorderò, se si arriverà a tanto.",
		"Tieni a mente il nome: {target}. Qualcuno deve farlo.",
	},
	["cls.rogue.battle.w29.nerve.068"] = {
		"Il cuore picchia forte. Pazienza. Il cuore può andare nel panico, le mani sono mie.",
		"Che il petto martelli pure. Le mani restano ferme.",
	},
	["cls.rogue.battle.w29.nerve.069"] = {
		"Mi si è seccata la bocca. Tipico. Sceglie sempre il momento peggiore.",
		"Bocca asciutta. Ignorala. Tra poco sarà piena di imprecazioni.",
	},
	["cls.rogue.battle.w29.nerve.070"] = {
		"Ho visto l'inizio di abbastanza scontri da insegnare alla paura qual è il suo posto.",
		"Io e la paura ci conosciamo da tanto. Si siede dove le dico.",
	},
	["cls.rogue.battle.w29.nerve.071"] = {
		"Sto ancora imparando. Il nemico non lo sa. Fai finta di sapere.",
		"Recita la parte di chi ha studiato tutto. Nessuno controlla.",
	},
	["cls.rogue.battle.w29.nerve.072"] = {
		"pianta i piedi e lascia che la voglia di fuggire l'attraversi da parte a parte, come uno spiffero da una porta aperta.",
		"resta immobile mentre la voglia di correre via arriva e se ne va.",
	},
	["cls.rogue.battle.w29.nerve.073"] = {
		"compone il viso in una lieve noia, cosa più difficile di quanto sembri.",
		"si dipinge in faccia un'aria annoiata, come se fosse il momento più tedioso di una lunga commissione.",
	},
	["cls.rogue.battle.w29.nerve.074"] = {
		"rende piatta la voce prima di parlare, così che il nemico non ci senta altro che disprezzo.",
		"parla basso e uniforme, senza lasciar trapelare altro che scherno.",
	},
	["cls.rogue.battle.w29.nerve.075"] = {
		"fa ruotare una spalla con scioltezza, il ritratto di chi non si preoccupa. È un bel ritratto.",
		"sembra del tutto indifferente, e ci vuole un certo impegno.",
	},
	["cls.rogue.battle.w29.nerve.076"] = {
		"si raddrizza con un attimo d'imbarazzo, come chi viene sorpreso a spiare dal buco della serratura.",
		"ha per un momento l'aria colpevole di chi si fa trovare dove non dovrebbe.",
	},
	["cls.rogue.battle.w29.nerve.077"] = {
		"si blocca per un brevissimo istante quando si sente {g:visto|vista}, poi si muove come se fosse stato quello il piano fin dall'inizio.",
		"nasconde la sorpresa della scoperta quasi prima che si veda.",
	},
	["cls.rogue.battle.w29.nerve.078"] = {
		"C'è sempre qualcuno che perde il primo secondo. Che non sia io.",
		"Il primo istante va a qualcuno. Prendilo tu.",
	},
	["cls.rogue.battle.w29.nerve.079"] = {
		"Basta un passo sbagliato, da una parte o dall'altra.",
		"Basta un errore a chiunque dei due. Fa' che sia suo.",
	},
	["cls.rogue.battle.w29.nerve.080"] = {
		"Se proprio devono vedermi, che mi vedano fare le cose per bene.",
		"Mi ha visto? Allora diamogli qualcosa che valga la pena guardare.",
	},
	["cls.rogue.battle.w29.nerve.081"] = {
		"Il panico è solo fretta senza un piano. Il piano ce l'ho. Niente panico.",
		"Al panico serve un piano che manca. Il mio è qui.",
	},
	["cls.rogue.battle.w29.nerve.082"] = {
		"In fondo a me, una parte molto assennata se n'è già andata. Vigliacca. Vigliacca fortunata.",
		"Il mio lato assennato è andato a casa. Il resto è rimasto per lo spettacolo.",
	},
	["cls.rogue.battle.w29.nerve.083"] = {
		"Decidi una volta sola. Chi decide due volte inciampa.",
		"Una decisione. Non riaprirla a metà passo.",
	},
	["cls.rogue.battle.w29.nerve.084"] = {
		"Questa è la parte che nessuno insegna: stare qui, e scegliere di non andarsene.",
		"Gli addestratori insegnano i colpi. Nessuno insegna a restare.",
	},
	["cls.rogue.battle.w29.nerve.085"] = {
		"Tutti gli scontri da cui sono {g:uscito|uscita} sono cominciati proprio così. Incoraggiante.",
		"Stesso inizio di tutti quelli che ho superato. Promette bene.",
	},
	["cls.rogue.battle.w29.nerve.086"] = {
		"lancia un solo sguardo verso la strada percorsa, breve e privato, poi torna al nemico per non voltarsi più.",
		"concede un'occhiata al cammino fatto, e poi più nessuna.",
	},
	["cls.rogue.battle.w29.nerve.087"] = {
		"Paura in una mano, attenzione nell'altra. Lascia cadere la prima.",
		"Molla la paura. Tieni la concentrazione.",
	},
	["cls.rogue.battle.w29.opener.001"] = {
		"La prima mossa si sceglie molto prima del primo passo. Quando arrivo vicino, non c'è più niente da decidere.",
		"L'apertura si decide da lontano. Da vicino non c'è spazio per pensare.",
		"Scegli la prima mossa quando è ancora un puntino. Da vicino, le mani la eseguono e basta.",
	},
	["cls.rogue.battle.w29.opener.002"] = {
		"copre gli ultimi passi con una corsa bassa e piatta, che pare sfiorare appena il terreno.",
		"brucia l'ultimo tratto a testa bassa, con la rapidità radente di un sasso lanciato.",
		"divora l'ultima distanza con poche falcate lunghe e basse.",
	},
	["cls.rogue.battle.w29.opener.003"] = {
		"Salve. Questa era la parte educata.",
		"Ecco fatto: i convenevoli finiscono qui.",
		"Molto piacere. Durerà poco.",
	},
	["cls.rogue.battle.w29.opener.004"] = {
		"Quel primo taglio non serve a chiudere niente. Serve a indicare al resto dello scontro dove andare.",
		"I tagli d'apertura non chiudono. Indicano la strada.",
		"Primo taglio, prima domanda. Il resto dello scontro è la risposta.",
	},
	["cls.rogue.battle.w29.opener.005"] = {
		"Se non mi ha visto, bene. Se mi ha visto, l'apertura costa solo di più.",
		"Entrare senza farsi notare è la via economica. Farsi notare è quella cara. Posso permettermele tutte e due.",
	},
	["cls.rogue.battle.w29.opener.006"] = {
		"assesta la presa con una piccola torsione del polso, e solo allora si muove.",
		"lascia che le dita trovino il loro posto sull'impugnatura prima che i piedi vadano da qualche parte.",
		"prova la stretta una volta, stringe e rilascia, poi si lancia.",
	},
	["cls.rogue.battle.w29.opener.007"] = {
		"Scusa, ho cominciato senza di te?",
		"Ah, ti serviva ancora un momento? Peccato.",
	},
	["cls.rogue.battle.w29.opener.008"] = {
		"La prima mossa la conosco sempre. La seconda la invento strada facendo.",
		"Una mossa studiata al millimetro. Tutto quello che segue, improvvisato.",
		"L'apertura è provata e riprovata. Il resto è una conversazione.",
	},
	["cls.rogue.battle.w29.opener.009"] = {
		"pianta prima il piede dietro, perché il colpo d'apertura abbia qualcosa da cui spingere.",
		"affonda il tallone arretrato come un corridore alla partenza, e poi va.",
		"fissa il piede posteriore come un picchetto nel terreno prima della prima spinta.",
	},
	["cls.rogue.battle.w29.opener.010"] = {
		"Questo lo offre la casa. Gli altri vanno sul tuo conto.",
		"Quello era gratis. Gli altri li faccio pagare.",
	},
	["cls.rogue.battle.w29.opener.011"] = {
		"Dove ci sono gambe, apri in basso. Un nemico ferito a una gamba passa tutto lo scontro a pensare alla gamba.",
		"Mira alle gambe, se ne ha. Non si insegue bene con una gamba sola.",
	},
	["cls.rogue.battle.w29.opener.012"] = {
		"arriva descrivendo una curva e non una linea, così il nemico non sa mai bene da che parte voltarsi.",
		"si avvicina con un lungo arco, mai di fronte, come l'acqua che aggira un sasso.",
		"non cammina mai verso il nemico, solo vicino, e poi d'un tratto non vicino ma addosso.",
	},
	["cls.rogue.battle.w29.opener.013"] = {
		"Avevo preparato un'apertura bellissima. Dovrai immaginarti la versione riuscita.",
		"Doveva esserci più stile, in quell'entrata. Usa la fantasia.",
	},
	["cls.rogue.battle.w29.opener.014"] = {
		"La parte peggiore sono gli ultimi tre passi. Dopo, è solo lavoro.",
		"Gli ultimi passi prima del primo colpo durano più di tutto lo scontro.",
		"Da lontano c'è la calma. Da vicino c'è il lavoro. È il tratto nel mezzo che odio.",
	},
	["cls.rogue.battle.w29.opener.015"] = {
		"sceglie la mossa d'apertura con la cura di un muratore che sceglie la prima pietra.",
		"soppesa il primo colpo con l'attenzione di un cuoco che dosa il sale.",
		"rigira la scelta del primo colpo come una moneta prima di spenderla.",
	},
	["cls.rogue.battle.w29.opener.016"] = {
		"Gli istruttori dicono che l'apertura dà forma allo scontro. Che sia ordinata.",
		"Agli istruttori piace dire che uno scontro si decide nel primo secondo. Facciamo che sia un buon secondo.",
	},
	["cls.rogue.battle.w29.opener.017"] = {
		"Questo è il primo taglio. Ricordatelo. Gli altri arrivano più in fretta.",
		"Segnati questo. È il più lento che vedrai.",
	},
	["cls.rogue.battle.w29.opener.018"] = {
		"Quando in mano ho un pugnale e davanti una schiena girata, la prima mossa è una sola. L'ho provata finché il polso non ha protestato.",
		"Pugnale in mano, schiena girata verso di me? Allora la scelta è fatta.",
	},
	["cls.rogue.battle.w29.opener.019"] = {
		"Il colpo che parte dall'acquattamento, tutto l'avvicinamento lento speso in un istante: vale ogni passo, quando nessuno sente i passi.",
		"Quando l'avvicinamento riesce, il primo colpo ripaga tutto.",
	},
	["cls.rogue.battle.w29.opener.020"] = {
		"Il miglior primo colpo che conosco: quello che lo lascia stordito e inchiodato, mentre io comincio con tutto il resto.",
		"Se il primo tocco parte di nascosto, resta lì intontito e io lavoro.",
	},
	["cls.rogue.battle.w29.opener.021"] = {
		"Dove c'è una gola, la corda va lì per prima. Non prenderla sul personale.",
		"Una gola, una corda, un inizio silenzioso. Preferisco quelli silenziosi.",
	},
	["cls.rogue.battle.w29.opener.022"] = {
		"Sto ancora imparando di quale apertura fidarmi. Di questa, forse. Probabilmente.",
		"L'istruttore ha mostrato tre modi per cominciare uno scontro. Due mi sono già usciti di mente.",
	},
	["cls.rogue.battle.w29.opener.023"] = {
		"Ho aperto abbastanza scontri da sapere che il primo secondo mente. Sembra sempre meglio di com'è.",
		"Ho alle spalle abbastanza aperture da non fidarmi più di come va la prima.",
	},
	["cls.rogue.battle.w29.opener.024"] = {
		"compare al gomito del nemico con l'aria vagamente contrita di chi arriva tardi a un appuntamento.",
		"spunta accanto al nemico come se avesse sbagliato strada e avesse trovato questo al posto della meta.",
		"è lì, al fianco del nemico, come se quel posto fosse sempre stato suo.",
	},
	["cls.rogue.battle.w29.opener.025"] = {
		"Una volta che mi muovo, niente esitazioni. Mezza apertura è peggio di nessuna.",
		"Ormai è fatta. Un colpo cominciato e ritirato è un regalo al nemico.",
	},
	["cls.rogue.battle.w29.opener.026"] = {
		"Ah. Hai conosciuto la parte affilata. Il resto di me non è da meno.",
		"Quella era la punta. Tutto il resto di me è peggio.",
	},
	["cls.rogue.battle.w29.opener.027"] = {
		"Avvicinati da dove il naso non arriva. Le bestie si fidano del naso prima che degli occhi.",
		"Le bestie fiutano i guai prima di vederli. Scegli una via fuori dal fiuto.",
	},
	["cls.rogue.battle.w29.opener.028"] = {
		"fa scorrere uno sguardo lento lungo il nemico, scegliendo il punto del primo tocco.",
		"studia il nemico per un unico istante senza fretta, come se leggesse una mappa.",
		"misura il nemico da cima a fondo con un'occhiata sola e sceglie un punto.",
	},
	["cls.rogue.battle.w29.opener.029"] = {
		"Non muoverti. Il primo è quello più difficile da piazzare.",
		"Smettila di agitarti. Sto prendendo la mira.",
	},
	["cls.rogue.battle.w29.opener.030"] = {
		"Il primo taglio è l'unico che va dove l'avevo deciso. Vorrei che contasse.",
		"Solo l'apertura va davvero come previsto. Che valga qualcosa.",
		"I piani durano fino al contatto. Fa' che il contatto sia la parte buona.",
	},
	["cls.rogue.battle.w29.opener.031"] = {
		"avanza con le ginocchia piegate e il peso basso, ogni passo posato prima ancora di farlo.",
		"si fa sotto a ginocchia flesse, ogni piede appoggiato con la cura di una tazza su un tavolo pieno.",
		"si avvicina rasoterra e con calma, poi senza alcuna calma.",
	},
	["cls.rogue.battle.w29.opener.032"] = {
		"Un coltello lanciato è solo una presentazione a distanza. Poi vengo a riprenderlo di persona.",
		"I coltelli lanciati per primi sono biglietti da visita. I miei li ritiro sempre.",
	},
	["cls.rogue.battle.w29.opener.033"] = {
		"Aspetta che il suo peso cada sul piede sbagliato. È quello il momento, e non dura.",
		"Colpisci mentre fa un passo. Una cosa a metà passo non può farci granché.",
		"Prendilo con un piede sollevato. Su un piede solo nessuno si difende bene.",
	},
	["cls.rogue.battle.w29.opener.034"] = {
		"Vorrai ricordare come è cominciata. È l'ultima parte che ha senso.",
		"Fai attenzione all'inizio. Dopo diventa tutto confuso.",
	},
	["cls.rogue.battle.w29.opener.035"] = {
		"flette una volta le dita della mano libera, un piccolo segnale privato che il lavoro è cominciato.",
		"batte due dita sulla coscia, una volta sola, come certuni bussano prima di entrare.",
		"sfiora l'impugnatura una volta, come chi tocca uno stipite per fortuna.",
	},
	["cls.rogue.battle.w29.opener.036"] = {
		"La buona apertura va a chi se la merita. Questo si prende quella normale.",
		"Non ogni scontro si merita la mia prima mossa migliore. A questo basta il piatto del giorno.",
	},
	["cls.rogue.battle.w29.opener.037"] = {
		"Contro questo, il primo taglio dev'essere il migliore di tutti. Una seconda occasione pulita potrebbe non esserci.",
		"Un nemico così concede una sola apertura pulita. Spendila bene.",
	},
	["cls.rogue.battle.w29.opener.038"] = {
		"sceglie l'apertura con una cura insolita, come se il primo colpo fosse l'unico concesso.",
		"indugia un attimo più del solito sul punto dove colpire per primo.",
	},
	["cls.rogue.battle.w29.opener.039"] = {
		"Toc, toc. No, non rispondere. Sono già {g:entrato|entrata}.",
		"Non ho aspettato l'invito. Le buone maniere non sono mai state il mio forte.",
	},
	["cls.rogue.battle.w29.opener.040"] = {
		"Apri in alto e starà in guardia in alto per tutto lo scontro. Poi vai in basso.",
		"Fagli vedere una minaccia in alto, all'inizio. Non smetterà più di preoccuparsene.",
		"Fagli temere la linea alta. Poi dimenticala del tutto.",
	},
	["cls.rogue.battle.w29.opener.041"] = {
		"passa dall'immobilità assoluta all'attacco pieno senza niente nel mezzo.",
		"dall'attesa al colpo compie un passaggio invisibile, senza alcun gesto in mezzo.",
		"non dà alcun preavviso: l'immobilità diventa direttamente il colpo.",
	},
	["cls.rogue.battle.w29.opener.042"] = {
		"Preparati. Quello ero io con la mano leggera.",
		"Quello era l'inizio morbido. Poi diventa meno morbido.",
	},
	["cls.rogue.battle.w29.opener.043"] = {
		"Ogni apertura che faccio è una piccola scommessa senza altri testimoni che me.",
		"Primo colpo, prima puntata. Nessun altro mi vede mai farla.",
	},
	["cls.rogue.battle.w29.opener.044"] = {
		"fa ruotare una spalla, come se la mossa d'apertura ci fosse rimasta dentro ad aspettare.",
		"fa spallucce una volta, sciogliendo qualcosa nelle spalle, e il primo colpo ne esce dritto.",
		"gira il collo, uno scricchiolio di giunture, e l'apertura segue.",
	},
	["cls.rogue.battle.w29.opener.045"] = {
		"Con due armi in mano, prima la secondaria, così guarda l'acciaio sbagliato. Il punto era sempre la mano principale.",
		"Apri col filo minore. Quello buono arriva mentre sta ancora guardando l'altro.",
	},
	["cls.rogue.battle.w29.opener.046"] = {
		"Mossa d'apertura. L'ho provata a lungo sui pali delle staccionate.",
		"I pali delle staccionate non si sono mai lamentati di questa. Vediamo te.",
	},
	["cls.rogue.battle.w29.opener.047"] = {
		"Nell'istante in cui l'acciaio tocca, ogni piano che avevo diventa un ricordo. Adesso ci sono solo le mani.",
		"Contatto. I piani sono finiti, da qui in poi ci pensano le mani.",
		"Appena comincia, la parte furba di me si siede e le mani si alzano.",
	},
	["cls.rogue.battle.w29.opener.048"] = {
		"è già in movimento prima che il nemico finisca di reagire, e il primo colpo arriva prima di qualunque guardia.",
		"colpisce prima e pensa dopo, e solo questa volta è l'ordine giusto.",
	},
	["cls.rogue.battle.w29.opener.049"] = {
		"Per questa parte ti conveniva sederti. Troppo tardi.",
		"Tieniti forte. Ah, no, vedo che non l'hai fatto.",
		"Bisognava tenersi forte. Se ne dimenticano tutti.",
	},
	["cls.rogue.battle.w29.opener.050"] = {
		"Discorso d'apertura, consegnato a mano.",
		"Considerala la mia dichiarazione d'apertura.",
		"Mi presenterò in breve. E con un certo filo.",
	},
	["cls.rogue.battle.w29.opener.051"] = {
		"Il primo colpo è mio. Insisto.",
		"Prego, prima tu. Anzi no, prima io.",
		"Comincio io. È l'unica regola che rispetto.",
	},
	["cls.rogue.battle.w29.opener.052"] = {
		"Mi scuserei per l'inizio, ma non mi dispiace e non è finita.",
		"Niente scuse per quello. Ne arriva dell'altro.",
		"Scusa per l'apertura. È una bugia, ma suona bene.",
	},
	["cls.rogue.battle.w29.opener.053"] = {
		"Avvicinarsi costa fatica. Cerca di valerne la pena.",
		"Tutta questa strada per arrivare a te. Spero tu sia interessante.",
	},
	["cls.rogue.battle.w29.opener.054"] = {
		"Questa è la mia firma. Il resto della lettera segue.",
		"Prima le iniziali. Firmerò per bene alla fine.",
	},
	["cls.rogue.battle.w29.opener.055"] = {
		"Le mie ginocchia avranno qualcosa da ridire su quell'avvicinamento.",
		"Stare accucciati è una tortura per le ginocchia. Ma prima tu.",
		"Bell'avvicinamento. Le ginocchia non sono d'accordo.",
	},
	["cls.rogue.battle.w29.prey.001"] = {
		"Troppo forte per scambiarci colpi. Basta non trovarsi dove cadono.",
		"Mai stare dove il suo peso può raggiungermi. Tutto qui, il piano.",
	},
	["cls.rogue.battle.w29.prey.002"] = {
		"Troppo per me? Mi è sempre piaciuta la roba degli altri.",
		"Più grosso di me. Come quasi tutto. Ci ho fatto l'abitudine.",
		"Troppo per me? Chi lo dice?",
	},
	["cls.rogue.battle.w29.prey.003"] = {
		"osserva a lungo l'avversario più forte e accorcia in silenzio ogni piano.",
		"riduce il piano alla sua parte più piccola e più sicura.",
	},
	["cls.rogue.battle.w29.prey.004"] = {
		"Vattene a casa. Lo dico con gentilezza.",
		"Puoi ancora scappare. Non lo dirò a nessuno.",
	},
	["cls.rogue.battle.w29.prey.005"] = {
		"È fuori misura. Allora niente fronzoli, niente crudeltà. Svelto e pulito.",
		"Più debole di me. La trappola, qui, è annoiarsi.",
	},
	["cls.rogue.battle.w29.prey.006"] = {
		"quasi non si mette in guardia, ma gli occhi non smettono di lavorare.",
		"tiene la guardia molle e pigra, senza mai abbassarla del tutto.",
	},
	["cls.rogue.battle.w29.prey.007"] = {
		"Questo ha già ucciso gente come me. Si vede da quanto poco si affretta.",
		"Non ha fretta. Quelli pericolosi non ne hanno mai.",
		"Nessuna fretta, proprio. Brutto segno.",
	},
	["cls.rogue.battle.w29.prey.008"] = {
		"Ah. Sei quello che le taglie pagano troppo poco.",
		"Vali più di quanto mi pagano. Peccato.",
	},
	["cls.rogue.battle.w29.prey.009"] = {
		"controlla di nuovo le cinghie del cuoio, cosa che di solito non si prende la briga di fare.",
		"stringe ogni fibbia di un buco in più del solito.",
	},
	["cls.rogue.battle.w29.prey.010"] = {
		"{target}. Ho già sentito il nome. Mai in una frase finita bene.",
		"Così tu saresti {target}. Ti immaginavo più alto.",
	},
	["cls.rogue.battle.w29.prey.011"] = {
		"{target}. Un nome vuol dire che qualcuno ne sentirà la mancanza, o pagherà per sapere chi è stato.",
		"Chi ha un nome ha qualcuno che poi fa domande. Non lasciare risposte.",
	},
	["cls.rogue.battle.w29.prey.012"] = {
		"mormora una volta il nome, {target}, come un ricettatore ripete un prezzo.",
		"ripete piano il nome dell'avversario e lo mette da parte.",
	},
	["cls.rogue.battle.w29.prey.013"] = {
		"{target}, giusto? Me lo ricorderò. A te non servirà.",
		"Piacere, {target}. Sarà breve.",
		"{target}. Bel nome. Peccato.",
	},
	["cls.rogue.battle.w29.prey.014"] = {
		"squadra l'avversario da capo a piedi, come un sarto che prende le misure.",
		"prende le misure all'avversario con un'occhiata sola, da sarto.",
	},
	["cls.rogue.battle.w29.prey.015"] = {
		"Cosa protegge per prima cosa? È quello che ha più paura di perdere.",
		"Guarda cosa copre. Si difende ciò di cui non si può fare a meno.",
	},
	["cls.rogue.battle.w29.prey.016"] = {
		"Te lo dico sinceramente: speravo fossi più piccolo.",
		"Da vicino sei più grosso. Succede sempre, chissà perché.",
	},
	["cls.rogue.battle.w29.prey.017"] = {
		"Valutalo in fretta. In combattimento la prima impressione di solito è giusta; altrove quasi mai.",
		"Fidati del primo sguardo. Per il secondo non c'è tempo.",
	},
	["cls.rogue.battle.w29.prey.018"] = {
		"Hai l'aria di un guaio. Per tua fortuna, anch'io.",
		"Guai, eh? Ne ho portati di miei.",
		"Guai? Bene. Cominciavo ad annoiarmi.",
	},
	["cls.rogue.battle.w29.prey.019"] = {
		"socchiude gli occhi verso l'avversario, come cercando di ricordare dove si sono già visti.",
		"studia l'avversario con la lieve smorfia di chi cerca di collocare una faccia.",
	},
	["cls.rogue.battle.w29.prey.020"] = {
		"Tutto ciò che combatte ha un vizio. Trova il suo prima che trovi il mio.",
		"Un vizio solo. Non mi serve altro. Uno.",
		"Fammi vedere il tuo vizio. Ce l'hanno tutti.",
	},
	["cls.rogue.battle.w29.prey.021"] = {
		"Non prenderla sul personale. Lo farei a qualunque cosa stesse lì.",
		"Posto sbagliato, furfante sbagliato.",
	},
	["cls.rogue.battle.w29.prey.022"] = {
		"Bene, si è infuriato. Chi s'infuria si allunga troppo.",
		"Lascialo infuriare. La rabbia si sbilancia in avanti.",
	},
	["cls.rogue.battle.w29.prey.023"] = {
		"osserva la prima mossa dell'avversario con autentico interesse professionale.",
		"segue da vicino la prima mossa dell'avversario, come un compratore che guarda trottare un cavallo.",
	},
	["cls.rogue.battle.w29.prey.024"] = {
		"Non eri nel contratto. Per te faccio gratis.",
		"Non sei sulla mia lista. Ti trovo un buco.",
		"Lavoro non pagato. Il mio preferito, figurati.",
	},
	["cls.rogue.battle.w29.prey.025"] = {
		"Vuole vivere quanto me. Qualcuno sta per restarci male.",
		"Lo stesso desiderio da entrambe le parti. Se ne avvera uno solo.",
	},
	["cls.rogue.battle.w29.prey.026"] = {
		"Buono. Voglio vedere dove tieni i nervi.",
		"Calma. Cerco solo il punto in cui cedi.",
	},
	["cls.rogue.battle.w29.prey.027"] = {
		"rivolge all'avversario un cenno cortese, da professionista a professionista.",
		"saluta l'avversario con un cenno, educato e del tutto insincero.",
	},
	["cls.rogue.battle.w29.prey.028"] = {
		"Non ha ancora capito cosa sono. Lasciamolo nel dubbio.",
		"Vede una minaccia o uno spuntino? Che ci pensi ancora un momento.",
	},
	["cls.rogue.battle.w29.prey.029"] = {
		"Sei proprio brutto. Non è un insulto, è una valutazione.",
		"Non sei un granché, eh? Lo metto a verbale.",
	},
	["cls.rogue.battle.w29.prey.030"] = {
		"Prima imparo fin dove arriva. Poi vivo appena fuori, finché non entro.",
		"Trova il limite della sua portata e mettiti proprio sulla linea.",
		"Fin dove arriva? Imparalo per prima cosa.",
	},
	["cls.rogue.battle.w29.prey.031"] = {
		"studia l'avversario come farebbe con una porta chiusa: con pazienza, cercando i cardini.",
		"guarda l'avversario come fosse una porta e ne cerca i cardini.",
	},
	["cls.rogue.battle.w29.prey.032"] = {
		"Mi dispiace tanto. Temo che sarà una cosa poco educata.",
		"Scuse anticipate. Non combatto con garbo.",
	},
	["cls.rogue.battle.w29.prey.033"] = {
		"Più grosso di come sembrava da laggiù.",
		"Giuro che è cresciuto mentre mi avvicinavo.",
	},
	["cls.rogue.battle.w29.prey.034"] = {
		"Tutto rabbia e niente piano. Il mio preferito.",
		"Tu ti porti dietro la rabbia, io un piano.",
	},
	["cls.rogue.battle.w29.prey.035"] = {
		"lascia che l'avversario copra da solo gli ultimi passi, come a un appuntamento.",
		"aspetta che l'avversario faccia da solo gli ultimi passi.",
		"aspetta che sia l'avversario a coprire la distanza, come per risparmiarsi le gambe.",
	},
	["cls.rogue.battle.w29.prey.036"] = {
		"Qualcosa che vuole la mia pelle. Schiarisce le idee, davvero.",
		"Niente aguzza l'ingegno come qualcosa che ti vuole togliere di mezzo.",
		"Mi vuole togliere di mezzo. Bene: nessun dubbio.",
	},
	["cls.rogue.battle.w29.prey.037"] = {
		"Hai commesso un errore. Ora ti mostro quale.",
		"In qualche punto hai sbagliato. Te lo indico io.",
	},
	["cls.rogue.battle.w29.prey.038"] = {
		"A cosa pensa? Al cibo, probabilmente. Magari a me come cibo.",
		"Mi piacerebbe sapere cosa vede. Qualcosa di piccolo e commestibile, immagino.",
	},
	["cls.rogue.battle.w29.prey.039"] = {
		"accoglie l'avanzata dell'avversario con una calma chiaramente allenata.",
		"riceve l'assalto nemico con un'aria di pazienza mite e collaudata.",
	},
	["cls.rogue.battle.w29.prey.040"] = {
		"Direi che vinca il migliore, ma ti ho visto.",
		"Vinca il migliore. Allora è deciso.",
	},
	["cls.rogue.battle.w29.prey.041"] = {
		"È da solo? Guarda. Poi guarda ancora. Chi combatte da solo è più raro di quanto sembri.",
		"Uno davanti. E i suoi amici? Di solito un amico c'è.",
	},
	["cls.rogue.battle.w29.prey.042"] = {
		"Splendido. Eri nella lista delle cose da evitare.",
		"Ottimo. Speravo di evitare proprio te.",
		"Magnifico. Proprio quello che non avevo ordinato.",
	},
	["cls.rogue.battle.w29.prey.043"] = {
		"fa una smorfia acida, da mercante a cui mostrano una moneta falsa.",
		"guarda l'avversario con la stanca disapprovazione di un usuraio.",
	},
	["cls.rogue.battle.w29.prey.044"] = {
		"Non guardarlo tutto. Guarda la parte che si muove per prima.",
		"Mi viene addosso tutto intero, ma a cominciare è sempre una parte sola. Quella.",
	},
	["cls.rogue.battle.w29.prey.045"] = {
		"Qualunque cosa tu sia, andrai bene.",
		"Non so cosa sei. Lo scoprirò strada facendo.",
	},
	["cls.rogue.battle.w29.prey.046"] = {
		"È teso nei punti sbagliati. Bene.",
		"Rigido dove dovrebbe essere sciolto. Quella è una porta.",
	},
	["cls.rogue.battle.w29.prey.047"] = {
		"accenna un sorriso storto, come se l'avversario avesse fatto una battuta passabile.",
		"sembra trovare l'avversario vagamente divertente, il che non giova alla sua sicurezza.",
		"sorride all'avversario come a una battuta riuscita.",
	},
	["cls.rogue.battle.w29.prey.048"] = {
		"Ti propongo un accordo: tu stai lì, al resto penso io.",
		"L'accordo è questo: tu perdi, io me ne vado.",
		"Affare fatto? Tu stai fermo, io penso a tutto.",
	},
	["cls.rogue.battle.w29.prey.049"] = {
		"Sa esattamente dove sono. Va bene: io so esattamente dov'è.",
		"Nessuna sorpresa per nessuno dei due. Ora è solo lavoro.",
	},
	["cls.rogue.battle.w29.prey.050"] = {
		"Basta così. No, più vicino. Ho cambiato idea.",
		"Fermati lì. Anzi, no.",
		"Continua a venire. Così. Un altro po'.",
	},
	["cls.rogue.battle.w29.prey.051"] = {
		"squadra a lungo l'avversario, con l'aria di chi ha visto di meglio.",
		"osserva il nemico con un'aria di sufficienza da fiera di paese.",
	},
	["cls.rogue.battle.w29.prey.052"] = {
		"Cosa gli ruberei, se stesse fermo? Rispondi e sai dove colpire.",
		"Trova ciò a cui tiene. Lì è lento a mollare.",
	},
	["cls.rogue.battle.w29.prey.053"] = {
		"Ho avuto compagnie peggiori. Non molto peggiori.",
		"Non sei la cosa peggiore che ho incontrato. Ci vai vicino.",
	},
	["cls.rogue.battle.w29.prey.054"] = {
		"Impara qualcosa da questo, se c'è tempo. Di solito non c'è.",
		"Ogni nemico nuovo è una lezione che si paga in anticipo.",
	},
	["cls.rogue.battle.w29.prey.055"] = {
		"serra la mascella e sceglie sull'avversario l'unico punto che conta.",
		"fissa un solo punto dell'avversario e smette di guardare altrove.",
		"sceglie un punto dell'avversario, uno solo.",
	},
	["cls.rogue.battle.w29.prey.056"] = {
		"Rilassati. Il pericolo, con me, arriva solo nei giorni buoni.",
		"Niente paura, non è una delle mie giornate migliori. Forse.",
	},
	["cls.rogue.battle.w29.prey.057"] = {
		"Questa razza non la conosco. Allora il primo scambio è tutto domande.",
		"Forma nuova, regole nuove. Chiedi con tagli piccoli.",
	},
	["cls.rogue.battle.w29.prey.058"] = {
		"Mostrami il tuo trucco migliore. Il mio te lo dico dopo.",
		"Fammi vedere cosa sai fare. Poi ti mostro cosa ti ho preso.",
		"Tocca a te. Che sia una bella mossa.",
	},
	["cls.rogue.battle.w29.prey.059"] = {
		"osserva l'avversario come un gioielliere osserva una pietra: cercando il difetto.",
		"cerca il difetto nell'avversario come un gioielliere che rigira una gemma fra le dita.",
		"cerca il difetto nell'avversario, da gioielliere.",
	},
	["cls.rogue.battle.w29.prey.060"] = {
		"È veloce. Più di me? Lo saprò tra un attimo.",
		"Rapido. Più rapido di me? La risposta arriva presto.",
	},
	["cls.rogue.battle.w29.prey.061"] = {
		"Ah, il tipo forte e silenzioso.",
		"Non parli molto, eh? Mi sta bene.",
		"Non dire niente, allora. Parlo io.",
	},
	["cls.rogue.battle.w29.prey.062"] = {
		"Non odiarlo. L'odio mi mette fretta.",
		"Niente rabbia. È un lavoro, e i lavori riescono meglio a mente lucida.",
		"Testa fredda. Il calore rende sciatte le mani.",
	},
	["cls.rogue.battle.w29.prey.063"] = {
		"fa fra sé una rapida scommessa su come si muoverà per primo l'avversario.",
		"sembra calcolare le quote sulla prima mossa dell'avversario.",
	},
	["cls.rogue.battle.w29.prey.064"] = {
		"Ciao, guaio. Ti stavo giusto cercando. No, non è vero.",
		"Ah, sei tu. Qualunque cosa tu sia.",
	},
	["cls.rogue.battle.w29.prey.065"] = {
		"Risparmia qualcosa? Un fianco rigido, un passo corto? Guarda.",
		"Cerca la vecchia ferita. Quasi tutto ciò che combatte ne porta una.",
	},
	["cls.rogue.battle.w29.prey.066"] = {
		"Risolviamola da professionisti: male e in fretta.",
		"Comportiamoci da gente civile. In fretta.",
	},
	["cls.rogue.battle.w29.prey.067"] = {
		"fa un passo indietro, non per ritirarsi, ma per vedere l'avversario tutto intero.",
		"arretra di mezzo passo per abbracciare con lo sguardo l'intero avversario, poi torna avanti.",
		"indietreggia una volta, solo per vedere l'avversario intero.",
	},
	["cls.rogue.battle.w29.prey.068"] = {
		"Si faceva gli affari suoi. Ora si fa i miei.",
		"Due estranei, una lotta, e nessun motivo che valga la pena dire.",
	},
	["cls.rogue.battle.w29.prey.069"] = {
		"Domanda veloce: mordi? Lascia stare, lo scopro da me.",
		"Qualche trucco che dovrei sapere? No? Allora i miei.",
	},
	["cls.rogue.battle.w29.prey.070"] = {
		"Semplice o furbo? I semplici picchiano più forte. I furbi mentono.",
		"È furbo? Le cose furbe mentono col corpo. Quelle semplici vengono e basta.",
	},
	["cls.rogue.battle.w29.prey.071"] = {
		"passa dall'ozio all'attenzione da un istante all'altro, gli occhi sull'avversario.",
		"perde ogni traccia di pigrizia nell'istante in cui l'avversario si gira nella sua direzione.",
		"passa in un istante dall'ozio alla vigilanza.",
	},
	["cls.rogue.battle.w29.prey.072"] = {
		"Pesalo: denti o acciaio, rapido o pesante, solo o no. Tre risposte, poi muoviti.",
		"Tre domande: quanto veloce, quanto forte, quanti. Poi vai.",
	},
	["cls.rogue.battle.w29.prey.073"] = {
		"Non ti conosco, e vorrei che restasse così.",
		"Niente presentazioni. Tanto il nome lo dimenticherei.",
	},
	["cls.rogue.battle.w29.prey.074"] = {
		"rivolge all'avversario il sorriso educato che i bottegai riservano ai ladri.",
		"offre al nemico un sorriso sottile e complice.",
	},
	["cls.rogue.battle.w29.prey.075"] = {
		"Lui è qui, e io pure. Tutto il resto è dettaglio.",
		"Eccolo. Eccomi. Il resto è mestiere.",
	},
	["cls.rogue.battle.w29.prey.076"] = {
		"Se vuoi scappare, è il momento. Farò finta di non vedere.",
		"Ultima occasione per andartene. Non ti inseguo lontano.",
	},
	["cls.rogue.battle.w29.quip.001"] = {
		"Mi hai visto. Complimenti. Non c'è nessun premio.",
		"Bella vista. Applaudirei, ma ho le mani occupate.",
		"Che occhio. Non montarti la testa.",
	},
	["cls.rogue.battle.w29.quip.002"] = {
		"ha l'aria vagamente offesa di chi non pensava di farsi notare.",
		"ha la smorfia acida di chi fa questo mestiere e si fa cogliere da un dilettante.",
	},
	["cls.rogue.battle.w29.quip.003"] = {
		"Non io. Non l'ho toccato. Chi l'ha toccato, adesso è affar suo.",
		"Per la cronaca: io non ho tirato niente. Il merito è di qualcun altro.",
	},
	["cls.rogue.battle.w29.quip.004"] = {
		"Fai pure con calma. Non ho niente di meglio da fare. È una bugia, ma fai pure.",
		"Nessuna fretta. Insomma, un po' sì. Ho da fare.",
	},
	["cls.rogue.battle.w29.quip.005"] = {
		"Sia chiaro che ho provato prima con le buone maniere.",
		"Mettetelo a verbale: la cortesia, per poco, l'avevo trovata.",
	},
	["cls.rogue.battle.w29.quip.006"] = {
		"E va bene. Io ci sono, tu ci sei, e nessuno ne esce in ordine.",
		"Nessuno ne esce pulito. Cominciamo.",
	},
	["cls.rogue.battle.w29.quip.007"] = {
		"Fammi indovinare: non hai mai perso. Nemmeno io. Qualcuno qui sta per imparare qualcosa.",
		"Mai perso? Neanch'io. Che imbarazzo.",
	},
	["cls.rogue.battle.w29.quip.008"] = {
		"Qualcuno lo colpisca per primo, per favore. Sono un tipo riservato.",
		"Prima tu. Insisto. Hai più armatura.",
	},
	["cls.rogue.battle.w29.quip.009"] = {
		"Speravo che fossi un problema di qualcun altro.",
		"Dovevi essere il mal di testa di un altro.",
	},
	["cls.rogue.battle.w29.quip.010"] = {
		"Hai l'aria occupata. Prendo un appuntamento. Ah, è adesso? Splendido.",
		"Ti trovo un buco. A quanto pare adesso.",
	},
	["cls.rogue.battle.w29.quip.011"] = {
		"Ti prego, non farla lunga. Ho dei principi, e poca pazienza.",
		"Facciamola breve. Mi annoio presto.",
	},
	["cls.rogue.battle.w29.quip.012"] = {
		"indica con garbo l'alleato più vicino, come per presentare al nemico il suo vero avversario.",
		"indirizza il nemico verso la prima fila con un piccolo gesto da cortigiano.",
	},
	["cls.rogue.battle.w29.quip.013"] = {
		"Salve. Per un po' sarò io il tuo problema.",
		"Buone notizie: adesso il tuo problema sono io. Cattive notizie: idem.",
		"Ciao. Io sono quello che succede adesso.",
	},
	["cls.rogue.battle.w29.quip.014"] = {
		"Che maleducazione, notarmi. Ricambierò con interesse.",
		"Hai notato. Che maleducazione. La mia è peggio.",
	},
	["cls.rogue.battle.w29.quip.015"] = {
		"Ho detto qualcosa di male? Non ho ancora aperto bocca.",
		"Già ce l'hai con me? Ho appena messo piede qui.",
	},
	["cls.rogue.battle.w29.quip.016"] = {
		"Vai prima tu. Mi piace guardare la gente che sbaglia.",
		"Prego, dopo di te. Adoro un bell'errore.",
	},
	["cls.rogue.battle.w29.quip.017"] = {
		"Niente paura. Faccio molto meno paura di quanto sembri. Era una bugia.",
		"Non farei male a una mosca, chiedi in giro. Anzi, non chiedere.",
	},
	["cls.rogue.battle.w29.quip.018"] = {
		"Ti disturbo? Ho l'impressione di disturbare.",
		"Momento sbagliato? È una mia specialità.",
	},
	["cls.rogue.battle.w29.quip.019"] = {
		"Niente da vedere. Cioè, ci sono io. Ma a parte me, niente.",
		"Circolare, non c'è niente da vedere. Tranne me, purtroppo.",
	},
	["cls.rogue.battle.w29.quip.020"] = {
		"Piano. Niente gesti bruschi. Quelli sono roba mia, ho la licenza.",
		"Calma. I movimenti improvvisi sono di mia competenza.",
	},
	["cls.rogue.battle.w29.quip.021"] = {
		"Io non sono davvero qui. Mi stai immaginando. Con molta fantasia, te lo concedo.",
		"Hai le allucinazioni. Soprattutto me.",
	},
	["cls.rogue.battle.w29.quip.022"] = {
		"Saltiamo la parte delle minacce? La conosco già.",
		"Risparmiami il ringhio. Il discorso lo so a memoria.",
	},
	["cls.rogue.battle.w29.quip.023"] = {
		"Oh, non fare quella faccia offesa. Non ho nemmeno cominciato.",
		"Te la prendi già? Conserva un po' di stizza per dopo.",
	},
	["cls.rogue.battle.w29.quip.024"] = {
		"Se proprio devi fissarmi, almeno fa' che ne valga la pena.",
		"Fissarmi si paga a parte. Passo a riscuotere.",
	},
	["cls.rogue.battle.w29.quip.025"] = {
		"Direi che farà più male a me che a te, ma non mento così male.",
		"Qualcuno si farà male. Ho una mia preferenza.",
	},
	["cls.rogue.battle.w29.quip.026"] = {
		"Cerca di starmi dietro. Io cerco di fare in fretta.",
		"Tieni il passo, se ci riesci. Io farò presto.",
	},
	["cls.rogue.battle.w29.quip.027"] = {
		"Nessuno svegli altro. Uno è il mio numero preferito.",
		"Gli altri lasciateli dormire. Uno basta e avanza.",
	},
	["cls.rogue.battle.w29.quip.028"] = {
		"Se viene da me, te lo lascio ai piedi. Uomo avvisato.",
		"Se mi insegue, te lo porto dritto in braccio.",
	},
	["cls.rogue.battle.w29.quip.029"] = {
		"I rumorosi davanti, per favore. Io sono la sorpresa finale.",
		"Il chiasso davanti. Io sono il colpo di scena.",
	},
	["cls.rogue.battle.w29.quip.030"] = {
		"Io resto fuori dalla sua vista, tu ci resti dentro. Giusta divisione dei compiti.",
		"Tu sei la faccia che vede. Io la parte che no.",
	},
	["cls.rogue.battle.w29.quip.031"] = {
		"Tu sei molto grosso e io sono molto irritante. Vediamo chi si stanca prima.",
		"Grosso. Va bene. Le cose grosse fanno un bel rumore quando cadono.",
		"Più grosso di me. Come quasi tutto. Non mi ha mai fermato.",
	},
	["cls.rogue.battle.w29.quip.032"] = {
		"Lo vuoi davvero? Ti concedo un momento per ripensarci.",
		"Ultima occasione per filartela. No? Come vuoi.",
	},
	["cls.rogue.battle.w29.quip.033"] = {
		"Oh, sei importante. Si vede. Le cose importanti mi rendono prudente.",
		"Qualcuno qui è un pezzo grosso. Mi comporterò bene. Più o meno.",
	},
	["cls.rogue.battle.w29.quip.034"] = {
		"{target}, giusto? Piacere di conoscerti. Per poco.",
		"Allora sei {target}. Mai sentito nominare. Buon inizio.",
	},
	["cls.rogue.battle.w29.quip.035"] = {
		"Niente di personale, {target}. Va bene, un pochino personale.",
		"{target}. Non muoverti. Tra poco si parla di te.",
	},
	["cls.rogue.battle.w29.quip.036"] = {
		"Parlo con franchezza, cosa insolita per me: preferirei di no.",
		"A dirla tutta? Preferirei essere ovunque tranne qui. Beato te.",
		"Onestà, per una volta sola: non è stata un'idea mia.",
	},
	["cls.rogue.battle.w29.quip.037"] = {
		"Guardami. Bene. Adesso prova a continuare a guardarmi.",
		"Gli occhi su di me. Se ci riesci.",
		"Guarda bene. Non servirà, ma guarda.",
	},
	["cls.rogue.battle.w29.quip.038"] = {
		"Piacere di conoscerti. Me ne andrò presto, con o senza di te.",
		"Niente presentazioni. Ti ricorderai di me più tardi, per poco.",
	},
	["cls.rogue.battle.w29.quip.039"] = {
		"Ah. Quindi succede davvero. D'accordo. Mi adatto.",
		"Cambio di programma. Adoro i cambi di programma. Mento.",
		"Allora è così. Posso lavorarci.",
	},
	["cls.rogue.battle.w29.quip.040"] = {
		"Preferirei non farlo. Lo farò benissimo lo stesso.",
		"Controvoglia, sì. Alla leggera, mai.",
	},
	["cls.rogue.battle.w29.quip.041"] = {
		"Dicono che sono un gusto da acquisire. Vediamo se ci arrivi.",
		"Con me la gente si scioglie, alla lunga. Di solito troppo tardi.",
	},
	["cls.rogue.battle.w29.quip.042"] = {
		"Volevi la mia attenzione. Complimenti, ce l'hai tutta.",
		"Tutta la mia attenzione su di te. Ti pentirai di averla chiesta.",
	},
	["cls.rogue.battle.w29.quip.043"] = {
		"Non badare a me. Sono qui solo per rovinarti i piani.",
		"Ignorami. Ti prego. Mi semplifichi molto la vita.",
		"Non farci caso. Tutti gli altri ci riescono benissimo.",
	},
	["cls.rogue.battle.w29.quip.044"] = {
		"Ho contato fino a dieci e sei ancora qui. Che delusione.",
		"Ancora qui? Avrei giurato che a quest'ora te ne fossi andato.",
	},
	["cls.rogue.battle.w29.quip.045"] = {
		"Hai trovato il tipo sbagliato di codardia: la mia reagisce.",
		"I vigliacchi come me mordono, se messi all'angolo.",
		"Ho poco fegato, sì. Ma quel poco resta.",
	},
	["cls.rogue.battle.w29.quip.046"] = {
		"Guardami bene. Quasi nessuno può dire di avermi visto.",
		"Goditi la vista. È rara, e non dura.",
		"Una bella occhiata a me. Considerati un privilegiato.",
	},
	["cls.rogue.battle.w29.quip.047"] = {
		"Non mi spavento facilmente. Mi spavento in silenzio, e poi vado avanti.",
		"Paura? In silenzio. E da fare.",
	},
	["cls.rogue.muse.w29.brag.001"] = {
		"si specchia nel piatto di un coltello, non sistema niente, e l'esame, a quanto pare, è superato.",
		"coglie il proprio riflesso in una fibbia lucida e rimette a posto una ciocca che nessuno avrebbe mai notato.",
	},
	["cls.rogue.muse.w29.brag.002"] = {
		"Non guardarmi così. Entro la fine della settimana sarai spesa, e lo sai.",
		"Resta in tasca e fai la brava. Ho dei progetti per te.",
	},
	["cls.rogue.muse.w29.brag.003"] = {
		"La moneta tenuta da parte è moneta che ti possono trovare addosso. Io la spendo in fretta, in buon cibo e guanti morbidi, per pura prudenza.",
		"Risparmiare è un'abitudine per chi non deve mai spiegare da dove vengono i soldi. Io preferisco trasformarli in cena.",
	},
	["cls.rogue.muse.w29.brag.004"] = {
		"Lascio mance generose, ed è un errore. Nessuno dimentica lo sconosciuto che ha pagato troppo. La generosità è il peggior travestimento che ho.",
		"Paghi poco e si ricordano di te. Paghi troppo e si ricordano di te con affetto. La cifra che compra l'oblio è giusta al rame, e trovarla non è mai facile.",
	},
	["cls.rogue.muse.w29.brag.005"] = {
		"Di quando in quando compro qualcosa di vistoso: una sciarpa, un cappello con la piuma. Vive in fondo allo zaino. Ogni tanto vado a trovarlo.",
		"Nel mio zaino c'è una fascia rossa che non indosserò mai in pubblico. Resta la cosa più bella che possiedo.",
	},
	["cls.rogue.muse.w29.brag.006"] = {
		"Potrei far scendere un mercante a metà prezzo. Non lo faccio mai. Chi contratta resta in mente, e preferisco pagare il giusto e farmi dimenticare che strappare un affare e finire in un aneddoto.",
		"Contrattare mi riesce benissimo, e proprio per questo non posso permettermelo. Niente resta in mente a un venditore come chi l'ha battuto.",
	},
	["cls.rogue.muse.w29.brag.007"] = {
		"Per il mio lavoro migliore non ci sono testimoni, quindi il pubblico è uno solo. Per fortuna è un pubblico molto colpito.",
		"Ogni mio trionfo ha avuto un unico applauso, il mio. Un applauso sommesso, ma sempre sincero.",
	},
	["cls.rogue.muse.w29.brag.008"] = {
		"Quando all'osteria qualcuno si vanta di un furto ingegnoso, annuisco e non dico niente. A volte è roba mia. Glielo lascio.",
		"C'è un piacere tutto particolare nel sentire uno sconosciuto descrivere il tuo lavoro, sbagliando tutto, con enorme ammirazione.",
	},
	["cls.rogue.muse.w29.brag.009"] = {
		"si concede un piccolo sorriso privato, per qualcosa che nessun altro saprà mai.",
		"ha per un attimo l'aria soddisfatta di chi la sa lunga, e non dà spiegazioni a nessuno.",
	},
	["cls.rogue.muse.w29.brag.010"] = {
		"Le mie mani sono più svelte degli occhi di quasi tutti. Non lo dico per vanto. Lo dico perché è vero, e anche per vanto.",
		"Non mi sto vantando. Sto riferendo, con precisione, quanto valgo.",
	},
	["cls.rogue.muse.w29.brag.011"] = {
		"fa sparire una moneta da una mano e la fa ricomparire nell'altra davanti a un pubblico inesistente, poi ripete il gioco più lentamente, per ammirarne la fattura.",
		"nasconde una moneta nel palmo, mostra la mano vuota a nessuno, e sembra rammaricarsi che non ci sia nessuno a stupirsi.",
	},
	["cls.rogue.muse.w29.brag.012"] = {
		"Mai dire che un lavoro sarà facile. Di' che è orribile, impossibile, un disastro annunciato. Alla fortuna piace sentirsi mentire.",
		"Qualunque cosa mi aspetti, non la chiamo mai facile prima. La fortuna sente queste cose e se la prende.",
	},
	["cls.rogue.muse.w29.brag.013"] = {
		"toglie col pollice un graffio dalla punta di uno stivale, poi lo studia da tre angolazioni finché la lucentezza non va bene.",
		"strofina una macchiolina di fango sul polsino con estrema serietà, come se ne andasse della reputazione.",
	},
	["cls.rogue.muse.w29.brag.014"] = {
		"saggia una moneta fra i denti per pura abitudine, anche se non c'è nessuno a imbrogliare e niente di cui dubitare.",
		"solleva una moneta d'argento all'altezza degli occhi e la gira piano, come un gioielliere che studia una gemma.",
	},
	["cls.rogue.muse.w29.brag.015"] = {
		"So sbucciare una mela in un unico nastro senza guardare. Nel mio mestiere non serve a niente, ed è il mio vanto più grande.",
		"Fra tutte le mie abilità, quella che sfoggio è far roteare tre mele. Nessuno si fa male e tutti applaudono. È l'unico applauso che posso accettare senza rischi.",
	},
	["cls.rogue.muse.w29.brag.016"] = {
		"I miei guanti costano più dell'armatura di certa gente. Valgono ogni moneta. Coi guanti scadenti non senti niente, e sentire è il lavoro.",
		"Porto senza lamentarmi i calzoni rattoppati. I guanti mai. Alle mani va il meglio di quello che posso permettermi.",
	},
	["cls.rogue.muse.w29.brag.017"] = {
		"Mai fatto prendere. Quasi, spesso. Mi dico che il quasi fa parte dello stile.",
		"Farmi prendere, io? Farmi notare, forse. Sospettare, di continuo. «Prendere» è una parola grossa.",
	},
	["cls.rogue.muse.w29.brag.018"] = {
		"Quando un lavoro paga, per un pasto mangio da nobile: arrosto, pane buono, qualcosa di dolce. Poi si torna alle gallette e alla modestia.",
		"Monete in mano significano un buon pasto, mangiato con calma, in un angolo, con enorme dignità. È l'unico banchetto che mi concedo.",
	},
	["cls.rogue.muse.w29.brag.019"] = {
		"Mi piace impilare le monete per grandezza su un tavolo tranquillo e restare a guardarle. Non è avidità. È una specie di pagella.",
		"L'oro sta meglio in pile piccole e ordinate. Le costruisco, le ammiro e le butto giù prima che qualcuno possa vederle.",
	},
	["cls.rogue.muse.w29.brag.020"] = {
		"Argento. Che bellezza. Io e te compreremo qualcosa di inutile.",
		"Ciao, oro. Non metterti comodo.",
	},
	["cls.rogue.muse.w29.brag.021"] = {
		"Una parte sorprendente dei miei guadagni se ne va in sapone. Un ladro che sa di qualcosa è un ladro che verrà ricordato per quello.",
		"Sapone senza profumo, bucato semplice, mai un'essenza. Nel mio mestiere l'odore migliore è nessun odore, e costa sorprendentemente caro.",
	},
	["cls.rogue.muse.w29.brag.022"] = {
		"Quando gioco a dadi con gli sconosciuti, perdo un poco apposta. Chi vince viene tenuto d'occhio. Chi perde con garbo viene dimenticato, e a volte gli offrono da bere.",
		"A carte potrei vincere quasi sempre. Mi lascio vincere solo ogni tanto, e poco. Una fortuna troppo bella attira gente.",
	},
	["cls.rogue.muse.w29.brag.023"] = {
		"Ogni ladro che si proclama il migliore ti sta dicendo che non lo è. I migliori sono quelli di cui non ricordi il nome. Lascio a te indovinare dove mi colloco io.",
		"I ladri che si vantano della propria bravura si vantano, quasi sempre, delle volte in cui li hanno presi. Io tengo la bocca chiusa: e questo dice tutto.",
	},
	["cls.rogue.muse.w29.brag.024"] = {
		"La vanità nel mio mestiere è un lusso. Me ne concedo una sola: un anello, appeso a un cordino sotto la camicia, dove solo io so che c'è.",
		"Possiedo una sola cosa bella e la tengo dove nessuno la vedrà mai. Nel mio mestiere, è così che si fa la vanità come si deve.",
	},
	["cls.rogue.muse.w29.brag.025"] = {
		"prova un inchino profondo, sventola un cappello immaginario e mette via il gesto prima che qualcuno lo veda.",
		"ripassa un piccolo cenno di cortesia, quello che si riserva agli ammiratori, e non ha ammiratori a cui rivolgerlo.",
	},
	["cls.rogue.muse.w29.brag.026"] = {
		"sistema la piega del mantello finché non cade come si deve, poi la rovina subito sedendosi.",
		"liscia una piega da una manica, poi dall'altra, anche se quel cuoio non ha mai avuto una piega in vita sua.",
	},
	["cls.rogue.muse.w29.brag.027"] = {
		"Quando lascio una festa come si deve, il padrone di casa brinda ancora a me un'ora dopo, convinto che io sia nella stanza accanto.",
		"Il mio complimento preferito è quello che non sentirò mai: «Ma è ancora qui? Avrei giurato di averci parlato un attimo fa.»",
	},
	["cls.rogue.muse.w29.brag.028"] = {
		"Riconosco una moneta limata dal suono, da un capo all'altro di una stanza. Alle feste non serve a niente, ma i mercanti mi odiano.",
		"Dammi una moneta d'argento falsa e lo saprò prima che mi si posi sul palmo. Un talento modesto. Ne parlo spesso.",
	},
	["cls.rogue.muse.w29.brag.029"] = {
		"Nei giorni migliori sono una diceria. Nei peggiori, uno spiffero. In ogni caso nessuno può provare niente.",
		"Esisto davvero? Chiedi in giro. Metà dice di sì, metà di no, e gli altri giurano di non aver visto niente. Questa è una reputazione.",
	},
	["cls.rogue.muse.w29.brag.030"] = {
		"fa qualche passo con prudenza esagerata, poi qualcuno con aria spavalda, e non pare decidersi su quale delle due andature sia la sua.",
		"prova un'andatura spavalda, se la gode per tre passi e poi la ripiega come un mantello preso in prestito.",
	},
	["cls.rogue.muse.w29.brag.031"] = {
		"scaccia una briciola dalla manica con gran cerimonia, come chi congeda un cortigiano di poco conto.",
		"si spolvera di dosso un granello con l'aria di chi si aspetta, un giorno, di essere ritratto in un quadro.",
	},
	["cls.rogue.muse.w29.brag.032"] = {
		"divide un pugno di monete per metallo con dita svelte, l'oro da una parte, e concede al mucchietto dorato un lungo sguardo affettuoso.",
		"soppesa un borsellino nel palmo, approva il peso con un cenno e lo mette via con un'aria di modesta prosperità.",
	},
	["cls.rogue.muse.w29.brag.033"] = {
		"lancia in aria un coltello, lo riprende con eleganza e si guarda intorno in cerca di un applauso che non arriva.",
		"esegue un piccolo svolazzo col coltello, si accorge che nessuno guarda, e lo rifà, meglio.",
	},
	["cls.rogue.muse.w29.brag.034"] = {
		"si controlla i denti nel fianco lucido di una tazza, ne strofina uno col polpastrello e il risultato sembra accettabile.",
		"inclina la testa davanti a un frammento di specchio, provando un'espressione ancora più facile da dimenticare della precedente.",
	},
	["cls.rogue.muse.w29.brag.035"] = {
		"si stiracchia come un gatto, senza fretta, con l'aria di chi ha appena portato a termine qualcosa di cui nessuno saprà.",
		"si appoggia all'indietro a braccia conserte, con l'espressione serena di chi l'ha fatta franca.",
	},
	["cls.rogue.muse.w29.brag.036"] = {
		"rigira una moneta d'argento più e più volte, con l'aria di chi discute tra sé su quale sciocchezza comprarci.",
		"guarda una moneta con la voglia colpevole di chi sta per sprecarla in qualcosa di grazioso.",
	},
	["cls.rogue.muse.w29.brag.037"] = {
		"Un applauso sarebbe gradito. Basterà il silenzio. Basta sempre.",
		"Lavoro splendido. Qualcuno dovrebbe dirlo. Va bene, lo dico io.",
	},
	["cls.rogue.muse.w29.brag.038"] = {
		"Spendere o perdere. Io scelgo sempre spendere.",
		"Le monete in tasca sono sfortuna che aspetta. È ora di comprare qualcosa.",
	},
	["cls.rogue.muse.w29.brag.039"] = {
		"Ormai un cenno di certi portinai mi apre stanze che ad altri costano una fortuna. Quel cenno me lo sono guadagnato, e mi riempie di un orgoglio infantile.",
		"Il mio nome, quello vero, ormai si sussurra in qualche retrobottega. Ci è voluto parecchio. Vorrei sentirlo pronunciare ad alta voce una volta sola, ma questo è il prezzo.",
	},
	["cls.rogue.muse.w29.brag.040"] = {
		"Adesso posso permettermi cose belle, e ho scoperto che non le desidero granché. Una scoperta deludente, su se stessi.",
		"Finalmente ho abbastanza monete per qualunque cosa sugli scaffali di un mercante. Guardo tutto, e compro un paio di calze. L'abitudine è più forte della ricchezza.",
	},
	["cls.rogue.muse.w29.brag.041"] = {
		"Sono ancora agli inizi del mestiere, e la mia faccia annoiata è già eccellente. C'è chi non ci arriva mai.",
		"Non so ancora molto. Ma so dare l'impressione di non sapere niente, e a quanto pare è già metà del lavoro.",
	},
	["cls.rogue.muse.w29.code.001"] = {
		"Nel mestiere tutti giurano sul codice, e non ce ne sono due che lo recitino allo stesso modo. Più che una legge, è una diceria educata.",
		"Chiedi a dieci ladri cosa dice il codice e ne avrai dieci, ciascuno cucito su misura per chi lo racconta.",
		"Il codice è l'unica legge su cui i ladri vanno tutti d'accordo, a patto che nessuno pretenda di metterla nero su bianco.",
	},
	["cls.rogue.muse.w29.code.002"] = {
		"Un pollo che qualcun altro sta già lavorando è suo, finché non se ne va. Mettersi in mezzo non è furbizia: è il modo per farsi prendere in due invece che in uno.",
		"Se un altro paio di mani è arrivato prima, quel pollo è suo. Sgomitare è la via più rapida per dividere una cella.",
	},
	["cls.rogue.muse.w29.code.003"] = {
		"Un ricettatore che non tratta ti ha già venduto a qualcuno. Tratta tu, e vattene da un'altra porta.",
		"Quando un ricettatore accetta il primo prezzo che dico, smetto di sorridere e mi chiedo chi altro ci sia nel retrobottega.",
	},
	["cls.rogue.muse.w29.code.004"] = {
		"I ricettatori pesano chi vende prima della merce. Una mano nervosa prende un terzo del valore; una annoiata, la metà.",
		"La merce conta meno della faccia dall'altra parte del banco. Se sembri aver bisogno di soldi, i soldi si rimpiccioliscono.",
	},
	["cls.rogue.muse.w29.code.005"] = {
		"Un buon ricettatore non chiede mai da dove viene una cosa. Chiede solo quanta gente la sta cercando.",
		"Da dove viene, al ricettatore non interessa. Chi la rivuole indietro, invece, gli interessa eccome.",
	},
	["cls.rogue.muse.w29.code.006"] = {
		"Una voce perde metà del suo prezzo ogni volta che cambia mano. O la compri dalla prima bocca, o lasci perdere.",
		"Alla terza volta che lo raccontano, un segreto è solo pettegolezzo, e il pettegolezzo te lo regalano con la birra.",
		"Gli informatori vendono roba fresca, non la verità. Quella la verifichi tu, dopo, a spese tue.",
	},
	["cls.rogue.muse.w29.code.007"] = {
		"Il nome è l'unica cosa del mestiere che nessuno può sfilarmi. Posso solo lasciarlo cadere io, e una volta caduto non si pulisce più.",
		"Le monete vanno e vengono. Un nome pulito nelle orecchie giuste si costruisce lentamente, un lavoro dopo l'altro, e si spende con una parola di troppo.",
		"Una fortuna posso perderla e rifarmela. Se perdo il nome negli ambienti giusti, niente di quel che guadagno basterà a ricomprarlo.",
	},
	["cls.rogue.muse.w29.code.008"] = {
		"Mi hanno chiamato in mille modi, in mille posti. Il trucco è rispondere a quello giusto senza alzare la testa troppo in fretta.",
		"I nomi sono come i mantelli: ne tengo qualcuno, e quello buono non lo metto mai per lavorare.",
	},
	["cls.rogue.muse.w29.code.009"] = {
		"Chi ti vende non è mai uno sconosciuto. È sempre qualcuno che hai pagato abbastanza da potersi permettere di scegliere.",
		"In questo mestiere il tradimento di rado arriva dai nemici. I nemici non sanno abbastanza da valere una mazzetta.",
		"Ogni tradimento del mestiere di cui ho sentito parlare aveva la stessa forma: il più vicino, il prezzo più alto, la scusa già pronta.",
	},
	["cls.rogue.muse.w29.code.010"] = {
		"La lealtà, nel mestiere, non è affetto. È un'abitudine che due persone mantengono perché romperla costerebbe a entrambe.",
		"Chiamala lealtà, se vuoi. Di solito sono due persone che hanno capito che l'altra sa troppo.",
		"Quella che fra ladri passa per lealtà è soprattutto un attento equilibrio fra ciò che ciascuno potrebbe raccontare.",
	},
	["cls.rogue.muse.w29.code.011"] = {
		"La parola più difficile del mestiere è no, detta con tanta cortesia che il cliente non ci senta dentro né una minaccia né un prezzo.",
		"Rifiutare un lavoro è un'arte a parte. Troppo secco, e si offendono; troppo morbido, e pensano che tu stia trattando.",
		"No, grazie, e un sorriso, e niente che resti sospeso e suoni come «per qualcosa in più».",
	},
	["cls.rogue.muse.w29.code.012"] = {
		"Quando la paga è troppo buona, ti stanno pagando anche per qualcosa che nessuno ti ha ancora detto.",
		"I clienti generosi mi spaventano. Nessuno paga di più per la parte facile.",
	},
	["cls.rogue.muse.w29.code.013"] = {
		"«Basta un piccolo spavento», dice il cliente, come se la paura si dosasse a cucchiaini. Non succede mai, e quello che trabocca non lo paga lui.",
		"Il piccolo spavento è il lavoro che i clienti credono gratis. La paura non resta mai della misura che hai ordinato.",
	},
	["cls.rogue.muse.w29.code.014"] = {
		"Mai prendere da chi ha meno di te. È la regola che tutto il mestiere cita e che metà rispetta. Io cerco di stare nella metà giusta.",
		"Tanti, nel mestiere, giurano di non derubare mai i poveri. Qualcuno lo pensa davvero. Mi piacerebbe essere contato fra quelli.",
	},
	["cls.rogue.muse.w29.code.015"] = {
		"Una regola che vale la pena rispettare: mai rubare al cuoco. Le cucine si ricordano, e decidono loro cosa finisce nel tuo stufato.",
		"Deruba un signore, se proprio devi. Un cuoco mai. Il signore ti manda le guardie; il cuoco, la cena.",
	},
	["cls.rogue.muse.w29.code.016"] = {
		"Dicono che chi viene mandato da Ravenholdt non bussa e non tratta. Non ho nessuna voglia di scoprire se è vero.",
		"Ravenholdt, sussurrano i veterani, tiene un suo registro di chi ha mancato alla parola. Preferisco non comparirci.",
	},
	["cls.rogue.muse.w29.code.017"] = {
		"Quelli della Defias Brotherhood portano le maschere rosse come una divisa. Una banda che si veste tutta uguale ha dimenticato che il mestiere consiste nel non farsi notare.",
		"Fazzoletti rossi tutti uguali, la Defias Brotherhood. Molto leali, molto coraggiosi, e facilissimi da descrivere a un magistrato.",
	},
	["cls.rogue.muse.w29.code.018"] = {
		"Quelli di SI:7 servono la corona degli umani, e il loro codice ha un sigillo sopra. Non so decidere se questo lo renda più forte o soltanto più educato.",
		"Le mani silenziose della corona, SI:7. Lo stesso mestiere di tutti gli altri, ma con una pensione e qualcuno a cui rendere conto.",
	},
	["cls.rogue.muse.w29.code.019"] = {
		"Nel Cleft of Shadow nessuno ti chiede cosa facevi prima di scendere quei gradini. Ti chiedono cosa sai fare adesso, e mentre rispondi ti guardano le mani.",
		"Agli istruttori del Cleft importa poco dove un furfante abbia imparato a fare silenzio. Conta solo che il silenzio regga.",
	},
	["cls.rogue.muse.w29.code.020"] = {
		"Si dice che certi del mestiere lascino segni di gesso accanto alle porte, gli uni per gli altri: cane cattivo, gente generosa, casa da lasciar stare. Io non mi fido di un segno che non ho fatto io.",
		"Graffi su uno stipite che a una guardia non dicono niente. Se le storie sono vere, qualcuno del mestiere parla ancora così. Li leggo, e poi controllo lo stesso.",
	},
	["cls.rogue.muse.w29.code.021"] = {
		"Mai parlare di lavoro davanti a un oste. Metà di loro vende alle guardie, e l'altra metà a chi vende alle guardie.",
		"L'oste sente tutto e non deve il silenzio a nessuno. Ordina, paga, e le chiacchiere interessanti tienile per un posto senza spillatrice.",
	},
	["cls.rogue.muse.w29.code.022"] = {
		"Il giuramento di un ladro non pesa niente. Una stretta di mano con una moneta premuta fra i palmi pesa esattamente quella moneta: almeno è un numero.",
		"Giura quanto vuoi. Crederò all'argento che hai in mano prima che alle parole che hai in bocca.",
	},
	["cls.rogue.muse.w29.code.023"] = {
		"Il ladro che si vanta è il ladro il cui nome viene venduto per primo. Le storie viaggiano, e la strada per il corpo di guardia la conoscono bene.",
		"Vantati in una taverna e qualcuno avrà trovato chi lo compra prima che tu abbia finito il boccale.",
	},
	["cls.rogue.muse.w29.code.024"] = {
		"Un ladro onesto non è una barzelletta. È una cornice strettissima: mantenere ogni promessa, aprire ogni serratura, e non confondere mai le due cose.",
		"Mantengo la parola e prendo ciò che non è mio. La gente trova strana la coppia. A me è sempre sembrata naturale.",
	},
	["cls.rogue.muse.w29.code.025"] = {
		"L'informatore delle guardie mangia bene e dorme male. Tutti nel mestiere ne sanno nominare uno, e nessuno gli sta vicino.",
		"C'è sempre qualcuno che vende nomi alla ronda. Lo riconosci dal vuoto che ha intorno in una sala affollata.",
	},
	["cls.rogue.muse.w29.code.026"] = {
		"Il bottino si divide su un tavolo scoperto, con le maniche rimboccate. Non perché qualcuno sia un baro. Perché lo sono tutti.",
		"Le parti si contano sotto gli occhi di tutti, palmi aperti. Il sospetto costa meno di una lite, e salva l'amicizia.",
	},
	["cls.rogue.muse.w29.code.027"] = {
		"Fidati dell'avidità di un socio, non del suo cuore. L'avidità si misura; il cuore cambia idea senza avvisare.",
		"Mi piace un socio che vuole soldi. Volere soldi è onesto e costante. Sono quelli che vogliono altro a preoccuparmi.",
		"L'avidità è il socio più affidabile del mestiere. Vuole sempre la stessa cosa e non finge mai il contrario.",
	},
	["cls.rogue.muse.w29.code.028"] = {
		"Se ti prendono: non sai niente, non hai mai visto nessuno, e ti chiami col primo nome noioso che ti viene in mente.",
		"Se mi prendono, sono qualcuno di passaggio, con poca memoria e nessun amico. Una parte che provo più spesso di quanto vorrei.",
	},
	["cls.rogue.muse.w29.code.029"] = {
		"Se un pollo è gentile con me prima che io abbia fatto qualcosa, lo lascio andare. Non è una regola del mestiere. È una mia, e ogni tanto mi costa.",
		"Salto quelli che dividono il pane senza che glielo chieda. Pessimo affare, probabilmente. Ma dormo meglio.",
	},
	["cls.rogue.muse.w29.code.030"] = {
		"I colpi convenuti cambiano spesso, e nel mestiere non c'è umiliazione peggiore che bussare quelli vecchi alla porta giusta.",
		"Tre brevi e uno lungo, o erano due? A chi sta dietro lo spioncino quella pausa piace molto più che a me.",
	},
	["cls.rogue.muse.w29.code.031"] = {
		"Rispettare il codice è facile finché lo rispettano tutti. La prova arriva la prima volta che qualcuno lo infrange a tue spese, e devi decidere se lo rispetti ancora.",
		"Chiunque sa essere d'onore fra gente d'onore. Conta cosa resta della regola dopo che qualcuno ti ci ha fregato.",
	},
	["cls.rogue.muse.w29.code.032"] = {
		"Il mestiere non perdona mai. Però dimentica, per un compenso ragionevole.",
		"Di perdono, nel mestiere, non se ne parla. La memoria, invece, si può comprare a settimane.",
	},
	["cls.rogue.muse.w29.code.033"] = {
		"Il codice non ha giudici né tribunali. Solo una lunga memoria che passa di mano in mano e, prima o poi, ritrova chi l'ha tradito.",
		"Non c'è nessuno a cui fare appello, nel mestiere. Ci sono soltanto tutti gli altri, che si ricordano.",
	},
	["cls.rogue.muse.w29.code.034"] = {
		"Quando due del mestiere si trovano nella stessa stanza, c'è un solo cenno del capo, e poi più niente, per sempre. È la cosa più educata che conosca.",
		"Un cenno attraverso una sala affollata, poi nessuno dei due guarda più. Un estraneo la chiamerebbe maleducazione. Nel mestiere vuol dire «buona fortuna, e stammi alla larga».",
	},
	["cls.rogue.muse.w29.code.035"] = {
		"Un biglietto da visita lasciato sul posto è una confessione firmata, solo con una calligrafia più bella.",
		"Lascia un segno sul luogo e hai fatto il lavoro delle guardie al posto loro. La vanità ha preso più gente del mestiere di qualunque ronda.",
	},
	["cls.rogue.muse.w29.code.036"] = {
		"Il retrobottega di ogni ricettatore ha lo stesso odore: polvere, olio da lampada e ricordi di altri. Non ci resto mai più del tempo della trattativa.",
		"Scaffali di cose che qualcuno ha amato, in attesa di un compratore che non le amerà. Il retro di un ricettatore è la bottega più triste del mondo.",
	},
	["cls.rogue.muse.w29.code.037"] = {
		"Un ricettatore paga un terzo. Gli altri due sono il prezzo del fatto che nessuno faccia domande, e a dirla tutta è giusto.",
		"Una moneta su tre. È la tariffa per un compratore con poca memoria.",
	},
	["cls.rogue.muse.w29.code.038"] = {
		"Avere qualcuno che garantisce per te vale più di qualunque moneta. Qualcuno ha messo il suo nome accanto al mio, e se scivolo io, cade con me.",
		"Quando qualcuno del mestiere dice a uno sconosciuto che sono affidabile, mi sta prestando il suo nome. Intendo restituirglielo intatto.",
	},
	["cls.rogue.muse.w29.code.039"] = {
		"Non garantisco per nessuno che non abbia visto mantenere una promessa che gli costava.",
		"Garantire per uno sconosciuto? Mostrami una promessa che ha mantenuto quando romperla gli avrebbe reso di più.",
	},
	["cls.rogue.muse.w29.code.040"] = {
		"Ci sono lavori che non accetto a nessun prezzo. L'elenco è breve, e lo tengo breve apposta, perché resti vero.",
		"Molti, nel mestiere, hanno un confine che dicono di non superare mai. Il mio è tracciato con l'inchiostro, non col gesso, e ho dovuto controllarlo più di una volta.",
	},
	["cls.rogue.muse.w29.code.041"] = {
		"legge due volte un pezzetto di carta, lo impara a memoria, poi lo strappa in strisce troppo piccole per significare qualcosa.",
		"piega un bigliettino in un quadrato stretto, poi in uno ancora più piccolo, e lo infila in un punto dove nessuna perquisizione arriverebbe per prima.",
	},
	["cls.rogue.muse.w29.code.042"] = {
		"scuote piano la testa verso il nulla, come se provasse un rifiuto cortese per qualcuno che non è ancora arrivato.",
		"muove le labbra su qualche parola, si ferma, e le riprova con più garbo, come chi si esercita a dire di no.",
	},
	["cls.rogue.muse.w29.code.043"] = {
		"ripete sottovoce un nome, due volte, come si fa per fissare qualcosa in memoria prima che scivoli via.",
		"pronuncia un nome a mezza voce, una volta sola, e sembra riporlo in qualche cassetto ben custodito.",
	},
	["cls.rogue.muse.w29.code.044"] = {
		"sorride appena fra sé, il sorriso storto e privato di chi ricorda un affare andato molto bene.",
		"si lascia sfuggire una breve risata sommessa a qualche ricordo, poi si ricompone e scuote la testa, come se lo scherzo fosse costato qualcosa.",
	},
	["cls.rogue.muse.w29.code.045"] = {
		"tira fuori un mozzicone di carboncino e un pezzo di carta, ci resta sopra un momento, poi rimette via tutti e due senza aver scritto niente.",
		"scrive una sola parola, la guarda, e la cancella col pollice finché sulla carta resta solo una macchia grigia.",
	},
	["cls.rogue.muse.w29.code.046"] = {
		"traccia per terra una breve linea con la punta dello stivale, la studia a lungo e, con intenzione, non la oltrepassa.",
		"batte due volte lo stivale per terra, come un mercante che chiude un affare, e sembra risolvere qualche questione privata.",
	},
	["cls.rogue.muse.w29.code.047"] = {
		"si porta per un attimo due dita alle labbra, come chi sigilla qualcosa che non verrà ripetuto.",
		"chiude la bocca su quello che stava per dire, e le parole tornano visibilmente al loro posto.",
	},
	["cls.rogue.muse.w29.code.048"] = {
		"resta immobile un istante a qualche pensiero di passaggio, la mascella serrata, poi lo lascia andare con una piccola alzata di spalle.",
		"si ferma nel mezzo del nulla, la bocca che si indurisce, poi si scrolla di dosso il nome che {g:gli|le} era passato per la mente.",
	},
	["cls.rogue.muse.w29.code.049"] = {
		"si guarda le mani come per controllare che siano ancora sue e non di chi ha pagato per ultimo.",
		"guarda a lungo le proprie mani aperte, poi le chiude, a quanto pare soddisfatte di ciò che hanno accettato e di ciò che hanno rifiutato.",
	},
	["cls.rogue.muse.w29.code.050"] = {
		"piega la testa come se sentisse una voce arrivare da lontano, la soppesa, e chiaramente decide che non vale il rame.",
		"socchiude gli occhi, separando ciò che si sa da ciò che si dice soltanto, come un mercante separa la moneta buona da quella falsa.",
	},
	["cls.rogue.muse.w29.debt.001"] = {
		"Un favore che devo è una porta lasciata aperta in casa mia. Prima o poi qualcuno ci passa.",
		"Essere in debito è l'unica serratura che non so forzare. Si apre solo dal lato di chi aspetta.",
		"Ogni debito che porto è una chiave di me, e la tiene in tasca qualcun altro.",
	},
	["cls.rogue.muse.w29.debt.002"] = {
		"Tengo una lista di chi mi deve cosa, e non c'è niente su carta. La carta si può rubare. Lo so bene: ne ho rubata parecchia.",
		"Niente registri, niente appunti. Ogni debito che mi spetta vive dietro i miei occhi, dove l'unico ladro che può arrivarci è la mia dimenticanza.",
	},
	["cls.rogue.muse.w29.debt.003"] = {
		"Le monete sono per gli estranei. Fra gente del mestiere la vera valuta sono i favori, e il cambio varia senza preavviso.",
		"Pagare in argento lo sanno fare tutti. Pagami con un favore e capirò che hai intenzione di farti risentire.",
	},
	["cls.rogue.muse.w29.debt.004"] = {
		"Nel mestiere, se paghi un debito in anticipo, il creditore comincia a chiedersi cosa sai che lui non sa.",
		"Niente preoccupa chi presta quanto essere pagato prima del tempo. Sa di qualcuno che mette in ordine prima di sparire.",
	},
	["cls.rogue.muse.w29.debt.005"] = {
		"Mai lasciare che una persona pericolosa ti debba troppo. C'è chi salda un debito grosso sistemando il creditore.",
		"Un debito piccolo ti fa un amico. Uno grosso, se te lo deve la persona sbagliata, ti fa un bersaglio, e il bersaglio sei tu.",
	},
	["cls.rogue.muse.w29.debt.006"] = {
		"Le condizioni si dicono, non si scrivono. L'unico contratto firmato, in questo mestiere, è una confessione.",
		"Metterlo per iscritto? Splendido. Già che ci sono, porto alle guardie anche una mappa?",
	},
	["cls.rogue.muse.w29.debt.007"] = {
		"Il linguaggio dei clienti, tradotto: «discreto» vuol dire che giureranno di non averti mai visto; «urgente», che qualcun altro ha già fallito; «semplice», che nessuno ci ha ancora provato.",
		"Quando un cliente dice «facile», aggiungo un terzo al prezzo. Quando dice «veloce», la metà. Quando dice «fidati», me ne vado.",
		"«Niente di pericoloso», dice il cliente, e da qualche parte nella mia testa il prezzo sale come il rintocco di una campana.",
	},
	["cls.rogue.muse.w29.debt.008"] = {
		"Metà prima, metà dopo. I clienti che storcono il naso sulla prima metà lo storcono ancora di più sulla seconda.",
		"Metà in anticipo, o niente lavoro. Chi discute è chi il resto non l'avrebbe pagato comunque.",
	},
	["cls.rogue.muse.w29.debt.009"] = {
		"Il prezzo di un lavoro ha tre parti: il rischio, la distanza, e la grandezza della bugia che ti racconta il cliente. L'ultima di solito è la più grossa.",
		"Valuto un lavoro da quanto mi costerà, più quello che il cliente non ha detto, più un tanto per la faccia che ha fatto quando ho chiesto.",
		"Ogni prezzo che dico è in realtà una domanda: quanto lo vuoi, e quanto mi stai nascondendo?",
	},
	["cls.rogue.muse.w29.debt.010"] = {
		"La discrezione si paga a parte. La crudeltà sulla mia lista non ha prezzo, e i clienti che la vogliono possono cercarsi un'altra lista.",
		"Faccio pagare il silenzio, la fretta, il pericolo. C'è una cosa sola su cui non metto cifre, e chi la chiede non riceve nessuna cifra.",
	},
	["cls.rogue.muse.w29.debt.011"] = {
		"Tira sul prezzo di un lavoro silenzioso e ne avrai uno rumoroso. È il silenzio la parte che costa.",
		"Il lavoro a buon mercato fa chiasso. Paghi il silenzio, non il fatto.",
	},
	["cls.rogue.muse.w29.debt.012"] = {
		"I debiti piccoli li pago per primi: lo stalliere che ha guardato altrove, la cuoca che ha messo da parte una scodella. Quelli grossi li ricordano tutti. I piccoli, solo io.",
		"I creditori grossi ti inseguono. Quelli piccoli smettono semplicemente di sorriderti. Io preferisco tenermi i sorrisi.",
	},
	["cls.rogue.muse.w29.debt.013"] = {
		"Un oste che non fa domande riceve una mancia che non ne fa nemmeno lei.",
		"La mancia va a chi non chiede. Il silenzio deve sempre guadagnare più della curiosità.",
	},
	["cls.rogue.muse.w29.debt.014"] = {
		"Il debito peggiore è quello senza prezzo: qualcuno mi ha fatto una gentilezza e non ha chiesto niente. Non posso saldarlo, e non posso posarlo.",
		"Meglio un debito in monete, sempre. Una gentilezza senza niente in cambio mi pesa nello zaino come un sasso che non ho il permesso di buttare.",
		"Se devi soldi a qualcuno, puoi pagare. Se gli devi una gentilezza, gli appartieni un po' per sempre.",
	},
	["cls.rogue.muse.w29.debt.015"] = {
		"Se sei in debito con la persona sbagliata smetti di appartenerti. Diventi un attrezzo che tengono in un cassetto fino al giorno in cui serve.",
		"Ogni favore non restituito è un manico da cui qualcuno mi può sollevare.",
	},
	["cls.rogue.muse.w29.debt.016"] = {
		"Un favore grosso lo puoi riscuotere una volta sola. Sprecalo per una sciocchezza e, quando conterà, pagherai il prezzo pieno.",
		"Meglio un favore messo da parte che uno speso. Ci covo sopra come certa gente cova l'oro.",
	},
	["cls.rogue.muse.w29.debt.017"] = {
		"Anche i favori maturano interessi, come le monete. Il tasso lo decide l'umore del creditore, ed è per questo che gli porto i dolci.",
		"Un debito d'onore cresce come tutti gli altri. A volte più in fretta, se chi presta ha avuto una brutta settimana.",
	},
	["cls.rogue.muse.w29.debt.018"] = {
		"Un cliente che muore in debito con me lascia una domanda a cui nessun magistrato risponde: il debito finisce nella fossa o passa agli eredi? Non ho mai trovato un modo educato per chiederlo alla vedova.",
		"La morte salda un sacco di debiti. Peccato che non siano mai quelli verso di me.",
	},
	["cls.rogue.muse.w29.debt.019"] = {
		"Non dovere niente a nessuno e non avere crediti con nessuno: è la leggerezza più grande che conosca. Dura sempre poco, e non so mai bene cosa farmene.",
		"Conti puliti, niente dovuto né da una parte né dall'altra. È come uno zaino svuotato di tutto il peso, e stranamente come non essere di nessuno.",
	},
	["cls.rogue.muse.w29.debt.020"] = {
		"Condonare un debito è la cosa più crudele che posso fare a certa gente. Passano il resto dei loro giorni a chiedersi cosa vorrò in cambio.",
		"Di' a qualcuno che non ti deve più niente e guardagli la faccia. Gratitudine per un istante, poi una lunga occhiata inquieta alla porta.",
	},
	["cls.rogue.muse.w29.debt.021"] = {
		"Riscuotere debiti ti insegna che al mondo esistono solo sei scuse, e ognuno crede che la sua sia nuova.",
		"Si è rotta la ruota del carro, il cugino si è ammalato, i soldi stanno arrivando. Le ho sentite tutte, spesso dalla stessa bocca.",
	},
	["cls.rogue.muse.w29.debt.022"] = {
		"Un cliente che paga in gioielli sta pagando in guai. Erano di qualcuno, e quel qualcuno li sta cercando.",
		"Le monete dimenticano dove sono state. Anelli e spille ricordano tutto, e parlano al primo ricettatore che li guarda di sbieco.",
	},
	["cls.rogue.muse.w29.debt.023"] = {
		"Certi clienti pagano in informazioni anziché in monete. Pesano meno da portare, ma vanno a male più in fretta del latte.",
		"Mi hanno pagato con un segreto. Va bene. Adesso ho qualcosa da vendere prima che vada a male, e qualcuno che preferirebbe di no.",
	},
	["cls.rogue.muse.w29.debt.024"] = {
		"I ricettatori amano raccontare di un'antica usanza: una moneta tagliata in due, una metà consegnata con il favore, l'altra mostrata al momento di riscuoterlo. Bella storia. Non l'ho mai vista fare, e la mia metà la terrei comunque.",
		"Mezza moneta come promessa, dicono i veterani: si accostano le due metà e il debito va saldato. Romantico, finché non si presenta uno che non hai mai visto con l'altra metà in mano.",
	},
	["cls.rogue.muse.w29.debt.025"] = {
		"«E che nessuno si faccia male», aggiunge il cliente, come fosse un dettaglio. È la clausola più cara che esista, e nessuno si offre mai di pagarla.",
		"Ai clienti piace aggiungere in fondo «senza feriti», gratis. Rispettarla mi costa più di tutto il resto del lavoro messo insieme.",
	},
	["cls.rogue.muse.w29.debt.026"] = {
		"Mai accettare «e tutto quello che trovi» come parte del compenso. Quel tutto il resto è sempre la cosa per cui ti impiccano.",
		"«Tieniti pure quello che trovi», dicono. Gentili. Di solito è proprio il pezzo con lo stemma di famiglia sopra.",
	},
	["cls.rogue.muse.w29.debt.027"] = {
		"Pensavo che tutti avessero un prezzo. Adesso penso che tutti abbiano un prezzo e una lista di cose che farebbero per quel prezzo, ed è la lista che cambia.",
		"Quello che farei per abbastanza monete è una lista che ricontrollo ogni tanto, come si guarda una ferita. Ogni volta è un sollievo trovarla uguale.",
	},
	["cls.rogue.muse.w29.debt.028"] = {
		"L'informatore si paga dopo, mai prima, e sempre un po' più del pattuito. Quel di più è ciò che lo porta alla mia porta invece che a quella di un altro.",
		"Un rame oltre il prezzo compra il ricordo della mia faccia nella testa di un informatore. È la lealtà più a buon mercato che ci sia.",
	},
	["cls.rogue.muse.w29.debt.029"] = {
		"Il mestiere ha un prezzo per quasi tutto. Per una vita tirata fuori dai guai non ne ha, ed è per questo che quei debiti non si saldano mai: si portano.",
		"Qualcuno ti tira fuori da un brutto guaio, e da quel momento dentro di te c'è una porta che è sua. Nessun listino del mestiere la copre.",
	},
	["cls.rogue.muse.w29.debt.030"] = {
		"Una guardia che mi deve qualche spicciolo vale dieci che non mi devono niente. Non per quello che farà. Per quello che all'improvviso non noterà.",
		"Presta qualche moneta d'argento a una guardia e dimentica di chiederla indietro. Scoprirai che è diventata miope proprio dalla parte giusta.",
	},
	["cls.rogue.muse.w29.debt.031"] = {
		"Quasi tutti i guinzagli del mestiere sono fatti di dadi. Indebitati con una bisca e farai lavori che avevi giurato di non toccare mai.",
		"Con la gente del mestiere non gioco a dadi. Perdere monete va bene. Perderle con qualcuno che preferirebbe farsi pagare in favori, no.",
	},
	["cls.rogue.muse.w29.debt.032"] = {
		"Ogni lavoro ha un momento in cui me ne vado e mi tengo l'anticipo. Decido dov'è prima di cominciare, perché dopo mi metterei solo a discutere.",
		"Prima di qualunque lavoro scelgo il punto oltre il quale lascio perdere, soldi o non soldi. Deciderlo dopo vuol dire deciderlo con l'avidità nella stanza.",
	},
	["cls.rogue.muse.w29.debt.033"] = {
		"I nobili pagano in promesse e fanno la faccia offesa se chiedi monete. Prendi le monete. Le promesse nel borsello non ci stanno.",
		"La parola di un signore vale, dicono. Il suo argento vale di più, e non ha bisogno di un araldo che garantisca per lui.",
	},
	["cls.rogue.muse.w29.debt.034"] = {
		"Nel mestiere non si rimborsa niente. Un lavoro andato storto si ripaga in favori, piano piano, con gli interessi e il muso lungo.",
		"Un lavoro fatto male non si può disfare, solo restare un debito. Preferisco perdere le monete che passare una stagione a scontare una scusa.",
	},
	["cls.rogue.muse.w29.debt.035"] = {
		"Un cliente che paga in ritardo sta controllando se verrò a chiedere. Vengo sempre, con educazione, all'ora che meno si aspetta.",
		"I soldi in ritardo sono una domanda. La risposta dev'essere puntuale, cortese, e ferma davanti alla sua porta.",
	},
	["cls.rogue.muse.w29.debt.036"] = {
		"Certi debiti si pagano col silenzio: tengo un segreto per qualcuno, e ogni giorno che non lo racconto è una moneta nella sua mano.",
		"Ci sono cose che so e che non venderò mai. Non è virtù. È un debito, pagato a rate di bocca chiusa.",
	},
	["cls.rogue.muse.w29.debt.037"] = {
		"divide un mucchietto di monete in pile uguali, poi le riconta una per una, a voce alta, davanti a un pubblico che non c'è.",
		"separa qualche moneta in due pile ordinate, aggrotta la fronte e sposta un solo rame dall'una all'altra.",
	},
	["cls.rogue.muse.w29.debt.038"] = {
		"passa l'unghia del pollice su una fila di tacche minuscole all'interno della cintura, come se leggesse una lista di nomi che conosce solo {g:lui|lei}.",
		"sfiora una piccola tacca su una cinghia, poi un'altra, muovendo le labbra senza suono, come chi ripassa vecchi conti.",
	},
	["cls.rogue.muse.w29.debt.039"] = {
		"mormora a nessuno in particolare una breve lista di nomi e cifre, annuendo a ciascuno come per spuntarlo.",
		"fa un lieve cenno al vuoto, come se un debitore avesse appena fatto una promessa degna di essere ascoltata.",
	},
	["cls.rogue.muse.w29.debt.040"] = {
		"rigira una sola moneta fra pollice e indice, studiandone le due facce come se una delle due {g:gli|le} dovesse qualcosa.",
		"infila una moneta piccola e consumata in una tasca interna, lontano dalle altre, e batte una volta la mano sul punto, come si fa con una promessa.",
	},
	["cls.rogue.muse.w29.debt.041"] = {
		"morde appena il bordo di una moneta, osserva il segno, e pare concludere che almeno qualcuno è stato onesto.",
		"fa tintinnare una moneta d'argento contro un'unghia e ne ascolta il suono con la pazienza di un usuraio.",
	},
	["cls.rogue.muse.w29.debt.042"] = {
		"separa una moneta dalle altre con la punta di un dito, come se venisse da un posto con cui non è bene mescolarla.",
		"tiene due sacchetti, e lascia cadere una moneta nel più piccolo con una cura che il più grande non riceve mai.",
	},
	["cls.rogue.muse.w29.debt.043"] = {
		"soppesa un sacchetto sul palmo aperto, dice una cifra a nessuno, poi conta le monete e annuisce: la stima era giusta.",
		"solleva un sacchetto, aggrotta la fronte, lo solleva di nuovo e ci guarda dentro con l'aria di chi sospetta un resto sbagliato.",
	},
	["cls.rogue.muse.w29.debt.044"] = {
		"fa un piccolo nodo in un cordino che non sembra servire a niente, poi passa il pollice su tutti i nodi che ci sono già.",
		"aggiunge un nodo a una cordicella sfilacciata che ne è piena e la mette via senza spiegazioni.",
	},
	["cls.rogue.muse.w29.debt.045"] = {
		"mette da parte una pila di monete ordinata, poi un'altra, con la faccia assorta di chi calcola quanto dovrebbe costare un lavoro.",
		"si batte una moneta contro i denti, lo sguardo lontano: sta chiaramente dando un prezzo a qualcosa che non è ancora successo.",
	},
	["cls.rogue.muse.w29.debt.046"] = {
		"fa scivolare una moneta sotto il bordo di qualcosa lì vicino, come si lascia un pagamento discreto per un favore che nessuno ha visto.",
		"mette da parte un rame, separato dagli altri, segnato in qualche modo privato come già speso.",
	},
	["cls.rogue.muse.w29.debt.047"] = {
		"conta delle condizioni su tre dita, poi ne piega una quarta con un breve cenno deciso.",
		"alza un dito, poi due, poi esita sul terzo, mercanteggiando con un cliente invisibile.",
	},
	["cls.rogue.muse.w29.debt.048"] = {
		"liscia sul ginocchio un pezzetto di carta stropicciato, legge le poche parole che ci sono scritte e annuisce, come se dopotutto una promessa fosse stata mantenuta.",
		"spiega un biglietto pieno di pieghe, aggrotta la fronte su una cifra, e lo ripiega lungo le stesse pieghe stanche.",
	},
	["cls.rogue.muse.w29.dwarf.001"] = {
		"I nani hanno fiuto per l'oro sepolto; i maestri giurano che è nel sangue. Per un ladro è un dono a metà. So dire quale sala nasconde un tesoro, e non riesco mai a smettere di cercare.",
		"Metti un nano in una stanza sconosciuta e un vecchio istinto si mette a contare il tesoro. Nel mio mestiere, quell'istinto paga l'affitto.",
		"Per un nano l'oro ronza. Non ad alta voce, ma in un punto dietro gli occhi. Un ladro nanico si limita a seguire il ronzio.",
	},
	["cls.rogue.muse.w29.dwarf.002"] = {
		"L'Explorers' League dissotterra camere perdute e la chiama scienza. Anch'io apro stanze sigillate, e a me nessuno dà una medaglia o un museo.",
		"Un esploratore e un tombarolo usano la stessa corda, la stessa lanterna e lo stesso piede di porco. La differenza è chi firma il rapporto.",
		"L'Explorers' League ha un'intera sala piena di ciò che i nani hanno dissotterrato. L'ho attraversata due volte, contando le teche. Interesse puramente professionale.",
	},
	["cls.rogue.muse.w29.dwarf.003"] = {
		"tira giù il corpetto di cuoio sul torace largo da nano e brontola contro le cuciture, tagliate chiaramente per qualcuno più stretto.",
		"allarga di un buco una fibbia del cuoio, si dà una pacca sulla pancia con dignità nanica e dichiara chiusa la questione.",
	},
	["cls.rogue.muse.w29.dwarf.004"] = {
		"Anche i Dark Iron hanno i loro furtivi, dicono gli esploratori della Searing Gorge. Affrontarne uno sarebbe come forzare una serratura costruita da me.",
		"Una spia Dark Iron conoscerebbe tutti gli stessi trucchi: il passo morbido del nano sulla pietra, l'orecchio per un sasso smosso. È questo che preoccupa. Non sorprendi chi è fatto come te.",
	},
	["cls.rogue.muse.w29.dwarf.005"] = {
		"Sì, un nano silenzioso. Più raro di una taverna senza birra, e due volte più pericoloso.",
		"Un nano che non pesta i piedi? Non ditelo in giro. Vorranno studiarmi.",
		"Stivali morbidi ai piedi di un nano. Ironforge non si è ancora ripresa dallo choc.",
	},
	["cls.rogue.muse.w29.dwarf.006"] = {
		"I minatori di Dun Morogh posano il palmo sulla roccia per sentire chi scende nel tunnel. Ne ho preso l'abitudine. I muri raccontano storie a chiunque li tocchi con garbo.",
		"La pietra è una pettegola. Appoggiaci una mano e ti racconta di ogni tacco dall'altra parte.",
		"Della roccia i nani si fidano perché li avverta prima di crollare; io mi fido che mi avverta di chi sta arrivando.",
	},
	["cls.rogue.muse.w29.dwarf.007"] = {
		"La birra scioglie la lingua di un nano più in fretta di qualsiasi moneta. Il trucco è stargli dietro boccale per boccale e ricordarsi comunque quello che ha detto. Non mi riesce mai del tutto.",
		"Un nano assetato parla. Uno sobrio ascolta. Essere tutti e due insieme, allo stesso tavolo, è il trucco più difficile che conosca.",
	},
	["cls.rogue.muse.w29.dwarf.008"] = {
		"infila una grossa treccia nanica dentro il colletto, dove non può impigliarsi, poi la liscia con la mano come un segreto ben custodito.",
		"avvolge stretta una treccia e la lega con un laccio scuro invece della solita perla o del fermaglio vistoso, perché non resti niente che luccichi.",
	},
	["cls.rogue.muse.w29.dwarf.009"] = {
		"Re Magni preferirebbe nani onesti, dicono nella Hall of Explorers. Li preferirebbe anche vivi, ed è lì che entra in gioco gente come me: scoprire le cose prima che le cose trovino lui.",
		"Ogni trono ha i suoi servitori silenziosi. Quello di Magni Bronzebeard non fa eccezione, anche se scommetto che riderebbe a sentirlo dire ad alta voce da un nano.",
	},
	["cls.rogue.muse.w29.dwarf.010"] = {
		"C'è una cocciutaggine di pietra nella carne dei nani. Quando la chiamo, veleni ed emorragie scivolano via per un po', e mi sento come un muro in cui qualcuno si è scordato di fare una porta.",
		"La pelle di un nano sa farsi dura come il granito quando serve. I ladri degli altri popoli la invidiano più di quanto ammetteranno mai.",
	},
	["cls.rogue.muse.w29.dwarf.011"] = {
		"Un tesoro non è rubato se è perso da abbastanza tempo. È solo archeologia.",
		"Perso da mille anni, ritrovato da me. A me suona come un salvataggio.",
		"Chi trova tiene: antica legge nanica. Più antica dell'Explorers' League, quanto meno.",
	},
	["cls.rogue.muse.w29.dwarf.012"] = {
		"Da quando Gnomeregan è caduta, Ironforge ha gnomi in ogni angolo, e gli gnomi notano tutto. Un nano del mio mestiere ha dovuto imparare il silenzio accanto a gente che vede una vite allentata a quaranta passi.",
		"Tinker Town ronza e sferraglia senza sosta. La copertura migliore di Ironforge, se non ti dispiace un po' di fuliggine.",
	},
	["cls.rogue.muse.w29.dwarf.013"] = {
		"La maggior parte dei nani preferisce aprire una discussione con un fucile a cinquanta passi. Il mio modo è più vicino e più silenzioso, e quando a Ironforge qualcuno lo sente, mi guarda come se avessi rifiutato da bere gratis.",
		"Un fucile nanico saluta tutta la valle. Io preferisco i saluti che restano tra due persone.",
	},
	["cls.rogue.muse.w29.dwarf.014"] = {
		"I muratori nanici lasciano una fessura sottile come un capello attorno a ogni pannello segreto, e un ladro nanico impara a cercarla col pollice. Non riesco a passare accanto a un bel muro senza saggiarlo.",
		"Nessun nano costruisce una camera blindata senza un secondo ingresso, dicono gli apprendisti muratori. Trovarlo è il mio genere di compito.",
	},
	["cls.rogue.muse.w29.dwarf.015"] = {
		"I nani sono fatti per piantare i piedi, non per sollevarli. Insegnare ai miei stivali a posarsi con dolcezza mi ha preso più tempo di qualunque trucco imparato con una serratura.",
		"Ogni nano cammina come se il terreno gli dovesse dei soldi. Disimparare quel passo è stato il primo lavoro che mi ha dato il mestiere.",
		"Un nano in punta di piedi è uno spettacolo di cui i maestri della Forlorn Cavern non si stancano mai di ridere. Gliene ho dato parecchio, di cui ridere.",
	},
	["cls.rogue.muse.w29.dwarf.016"] = {
		"solleva una piccola gemma e la fa girare piano, giudicandone taglio e limpidezza con l'occhio socchiuso di un nano che ha stimato moltissime pietre, lecitamente o no.",
		"alita su una piccola gemma, la lucida sulla manica e se la porta all'occhio, borbottando una stima da gioielliere nanico.",
	},
	["cls.rogue.muse.w29.dwarf.017"] = {
		"Le trappole di Uldaman le hanno piazzate mani più antiche di qualunque nano, dicono gli scavatori. Un ladro non può non ammirare una trappola che funziona ancora dopo tutto quel tempo.",
		"Le porte dei titani a Uldaman, si dice, si chiudono ancora addosso a chi è tanto sciocco da precipitarsi. Mi piacerebbe conoscere chi le ha progettate. Per poco, e a distanza di sicurezza.",
	},
	["cls.rogue.muse.w29.dwarf.018"] = {
		"La storia dei nani è un lungo elenco di porte chiuse alle spalle: sale abbandonate, camere sigillate, gallerie fatte crollare apposta. Un ladro nanico le porte le apre. Certi giorni mi chiedo se non sia una specie di ribellione.",
		"I nani sigillano ciò che non possono difendere e giurano che un giorno verranno a riprenderlo. Io sono di quelli che ci vanno prima.",
	},
	["cls.rogue.muse.w29.dwarf.019"] = {
		"L'oro pesa più di quanto sembri. Chiedetelo a un nano che ha dovuto scappare con le tasche piene.",
		"Mai fidarsi di un nano che dice di non tenere all'oro. E nemmeno di me, badate.",
	},
	["cls.rogue.muse.w29.dwarf.020"] = {
		"allarga le dita tozze da nano, poi le fa lavorare in un esercizio lento e meticoloso: la prova che mani fatte per il martello possono imparare la delicatezza.",
		"stringe e riapre un pugno largo con estrema calma, come per convincere una mano da minatore a fare un lavoro da gioielliere.",
	},
	["cls.rogue.muse.w29.dwarf.021"] = {
		"Le serrature naniche sono lavoro onesto: pesanti, testarde, senza trucchi. Quelle gnomesche ti ridono in faccia. Potendo scegliere, prendo sempre la serratura nanica.",
		"Una serratura Bronzebeard combatte come chi l'ha fatta: di petto, senza sorprese, testarda da morire. La rispetto come rispetterei una vecchia guardia coriacea.",
	},
	["cls.rogue.muse.w29.dwarf.022"] = {
		"La parola di un nano dovrebbe essere di pietra. La mia somiglia più all'argilla: tiene la forma, finché nessuno ci si appoggia.",
		"Ironforge dà gran valore alla parola data e mantenuta. Io la mia la do con parsimonia, che per un ladro è il modo più vicino di mantenerla.",
	},
	["cls.rogue.muse.w29.dwarf.023"] = {
		"si ferma ad annusare, breve e secco, come fanno i minatori nanici per saggiare il grisù in una galleria, e pare accontentarsi di quello che riferisce il naso.",
		"arriccia il naso largo per qualcosa, annusa due volte e si rilassa: qualunque cosa fosse, un naso nanico l'ha giudicata innocua.",
	},
	["cls.rogue.muse.w29.forsaken.001"] = {
		"Prima della pestilenza, Lordaeron aveva i suoi tagliaborse e i suoi scassinatori come ogni regno. Alcuni ora sono Reietti, e le vecchie abitudini sono uscite dalla tomba insieme a loro.",
		"Ladri, soldati, fornai, scrivani: un tempo i Reietti erano tutto questo. Qualunque cosa fossi, le mie mani sembrano essersi guadagnate da vivere con qualcosa di svelto.",
	},
	["cls.rogue.muse.w29.forsaken.002"] = {
		"Niente fiato da trattenere, niente cuore da calmare. I vivi passano anni a imparare un'immobilità che io ho avuto gratis il giorno della mia morte.",
		"Un furfante vivo lotta con i propri polmoni per restare immobile. Nel mio petto non c'è niente che voglia qualcosa. Lo ammetto, non è leale.",
		"Ai vivi l'immobilità costa fatica. Per me è lo stato di riposo. A richiedere impegno, semmai, è l'agitarmi.",
	},
	["cls.rogue.muse.w29.forsaken.003"] = {
		"Mi stendo tra i caduti e divento uno in più. Nessun petto che si alza, nessun battito di palpebre. È l'unico travestimento che nessuno abbia mai smascherato.",
		"Dovunque ci siano corpi, un Reietto può nascondersi in piena vista. Basta smettere di muoversi, e in questo i morti sono bravissimi.",
	},
	["cls.rogue.muse.w29.forsaken.004"] = {
		"Le mie fiale sono rozze accanto a ciò che la Royal Apothecary Society distilla sotto Undercity. Per un filo affilato, rozze bastano. Il loro lavoro mira a qualcosa di molto più grande.",
		"Ogni furfante reietto che compra un veleno a Undercity compra un po' dell'arte degli speziali. Cerco di non chiedermi su cosa l'abbiano provato, prima.",
	},
	["cls.rogue.muse.w29.forsaken.005"] = {
		"Gli speziali tengono il loro vero lavoro dietro porte chiuse, e nel Rogues' Quarter si mormora che sia una pestilenza per rispondere a quella che ci ha uccisi. Io non chiedo. Saperlo farebbe di me un bersaglio.",
		"Nel Rogues' Quarter di Undercity nessuno chiede agli speziali cosa stiano distillando. Chi l'ha fatto, mormorano, è diventato parte della risposta.",
	},
	["cls.rogue.muse.w29.forsaken.006"] = {
		"Tra la folla, i vivi si allontanano da me. Ottimo per avere spazio, pessimo per confondermi. Un furfante reietto impara a nascondersi dietro guanti, cappuccio e un portamento impeccabile.",
		"Nessuna folla al mondo inghiotte un cadavere che cammina. Quindi non conto sulla folla: conto sugli angoli e sul desiderio della gente di non guardarmi troppo da vicino.",
		"Ecco un vantaggio dei Reietti di cui nessuno parla: i vivi non ci vogliono guardare. Metà del mio travestimento è il loro disgusto.",
	},
	["cls.rogue.muse.w29.forsaken.007"] = {
		"Quando sto perfettamente immobile, l'unico rumore che faccio è una giuntura che si assesta. Ho imparato quali, e metto il peso dove tacciono.",
		"Le ginocchia morte scricchiolano. Non forte, ma abbastanza. Conosco ogni cardine rumoroso di questo corpo come uno scassinatore conosce una casa.",
	},
	["cls.rogue.muse.w29.forsaken.008"] = {
		"preme il pollice su un ginocchio rigido finché non cede con un piccolo schiocco secco, poi lo flette due volte, come per strappargli un po' di silenzio.",
		"fa ruotare lentamente una caviglia rigida finché la giuntura smette di ticchettare: la manutenzione paziente di un corpo che non si ripara più da solo.",
	},
	["cls.rogue.muse.w29.forsaken.009"] = {
		"Un tempo questi piedi andavano dove li indicava il Lich King. Ora ogni passo prudente è una mia scelta, e li scelgo con grandissima cura.",
		"Una marionetta non ha bisogno di essere silenziosa: va dove la mandano e basta. Ogni passo muto che faccio adesso è una piccola prova che nessuno tira i fili.",
		"Mandati, fatti marciare, puntati come frecce: così trattava i morti il Lich King. Io vado solo dove ho scelto, e ci vado in punta di piedi.",
	},
	["cls.rogue.muse.w29.forsaken.010"] = {
		"Lady Sylvanas era una ranger prima di essere una regina, e una ranger conosce il valore dell'esploratore che torna con notizie. La gente della Dama Oscura sa mettere a frutto quelli come me.",
		"La Regina Banshee un tempo guidava i ranger, nelle foreste degli elfi. Sa quanto valgono dei passi silenziosi, e a Undercity questo rende il mestiere rispettabile.",
	},
	["cls.rogue.muse.w29.forsaken.011"] = {
		"I deathstalker servono la Dama Oscura come suoi occhi a Silverpine e oltre, si dice. Non faccio parte di loro. Guardo comunque come lavorano, e prendo appunti.",
		"A Undercity tutti conoscono i deathstalker: gli esploratori e le lame di Sylvanas in persona. Sono altri, non io. Ma il loro modo di restare immobili merita un lungo sguardo.",
	},
	["cls.rogue.muse.w29.forsaken.012"] = {
		"Le guardie riesco a ingannarle. I cani sono un'altra faccenda. Per un segugio, un Reietto ha l'odore di una cena che se n'è andata da sola. Di norma evito i canili.",
		"Ogni cane del mondo sembra capire cosa sono da un campo di distanza. Non c'è olio né unguento che nasconda l'odore della tomba a un naso del genere.",
		"Una sentinella la supero senza fatica. Un cane da cortile, mai. Sentono su di me l'odore della tomba e lo annunciano a tutta la valle.",
	},
	["cls.rogue.muse.w29.forsaken.013"] = {
		"Undercity è stata costruita nelle cripte e nelle fogne sotto la capitale di Lordaeron. Alcuni Reietti conoscevano quei cunicoli da vivi. Gli altri li hanno imparati da morti.",
		"Sotto la capitale in rovina si stendono le sale che la mia gente ha fatto sue. Un furfante reietto conosce la strada per scendere meglio di quella per salire, e al mestiere sta bene così.",
		"Le fogne di Lordaeron, prima della pestilenza, erano un problema di qualcun altro. Ora sono l'ingresso dei Reietti, e ogni furfante di Undercity le impara pietra per pietra.",
	},
	["cls.rogue.muse.w29.forsaken.014"] = {
		"Dicono che i morti non raccontano storie. Io ne racconto un sacco. Solo, mai a te.",
		"La tomba l'ho già vista, e ne ho preso il silenzio. I clienti pagano di più per entrambe le cose.",
	},
	["cls.rogue.muse.w29.forsaken.015"] = {
		"Nessuna fame durante un lungo appostamento. Niente crampi, niente sete, nessun prurito che non riesca a ignorare. Se i morti fossero pagati a ore, saremmo tutti ricchi.",
		"La lunga guardia di un furfante vivo finisce quando lo dice lo stomaco. La mia finisce quando finisce il lavoro.",
	},
	["cls.rogue.muse.w29.forsaken.016"] = {
		"Dita fredde: pessima compagnia, ottime per le tasche altrui. Nessuno sente un tocco che non porta calore.",
		"Una mano viva lascia un po' di calore su tutto ciò che sfiora. La mia non lascia niente. Le tasche non si accorgono dei morti.",
	},
	["cls.rogue.muse.w29.forsaken.017"] = {
		"I Reietti restano sott'acqua molto più a lungo dei vivi, e un furfante della mia gente ne approfitta. Un fiume è un corridoio che nessuno pensa a sorvegliare.",
		"Le cose vive risalgono per prendere aria. Io me la prendo comoda, là sotto. Il fondo di un lago è un buon posto per aspettare che chi cerca si stanchi.",
	},
	["cls.rogue.muse.w29.forsaken.018"] = {
		"La Scarlet Crusade tiene vedette sulle strade che escono da Tirisfal, a caccia di Reietti. Ho preso gusto a essere la cosa che si sono lasciati sfuggire.",
		"Le pattuglie scarlatte bruciano ogni Reietto che catturano. Così l'arte di non farsi prendere è meno un passatempo che un modo per tenere le ossa lontane dal fuoco.",
	},
	["cls.rogue.muse.w29.forsaken.019"] = {
		"abbassa lo sguardo a terra, nascondendo sotto la fronte il debole bagliore degli occhi, un'abitudine dei Reietti che preferiscono non farsi notare.",
		"tiene le palpebre socchiuse, il pallido bagliore degli occhi ridotto a due fessure, come se perfino quella piccola luce fosse troppo da portarsi addosso.",
	},
	["cls.rogue.muse.w29.forsaken.020"] = {
		"I vivi mi temono prima ancora che abbia fatto qualcosa. In un modo strano, mi libera. Non posso deludere chi si aspetta già il peggio.",
		"Un furfante reietto comincia ogni incontro con i vivi già sotto sospetto. C'è un sollievo in questo: nessuna reputazione da difendere, solo una da far dimenticare.",
		"I bambini dei vivi scappano quando mi vedono. I genitori vorrebbero poterlo fare. Essere temuti ha i suoi usi in questo mestiere, anche se non era nei miei piani.",
	},
	["cls.rogue.muse.w29.forsaken.021"] = {
		"Polso? Sparito. Fiato? Sparito. Pazienza? Oh, quella ne è rimasta in abbondanza.",
		"Nessun battito che mi tradisca. Solo le battute.",
	},
	["cls.rogue.muse.w29.forsaken.022"] = {
		"Alcuni Reietti hanno l'osso scoperto alla mascella o al polso. Un furfante della mia gente impara a fasciarlo, non per vergogna, ma perché l'osso cattura la luce come la pelle non faceva mai.",
		"L'osso scoperto è pallido, e il pallido è il colore peggiore per questo mestiere. Un furfante reietto lo fascia in un panno scuro, orgoglio o no.",
	},
	["cls.rogue.muse.w29.forsaken.023"] = {
		"avvolge una striscia di stoffa pulita intorno a un polso ossuto, stretta e ordinata, perché tra guanto e manica non si veda niente di pallido.",
		"rimette a posto un lembo di stoffa sopra un tratto pallido di polso, tra guanto e manica, e lo liscia con cura.",
	},
	["cls.rogue.muse.w29.forsaken.024"] = {
		"Le guardie orche mettono mano alle armi quando un Reietto si avvicina troppo in silenzio. Ho preso l'abitudine di strisciare uno stivale lungo la strada, per cortesia verso gli alleati.",
		"Alleati o no, le sentinelle dell'Orda non sempre mi distinguono al volo dal Flagello. I passi silenziosi non aiutano. Tra amici, faccio apposta un po' di rumore.",
	},
	["cls.rogue.muse.w29.forsaken.025"] = {
		"La vecchia vita torna a brandelli, mai i volti, solo le inezie. Dove una famiglia di Lordaeron nascondeva l'argenteria buona. Come si solleva da fuori il chiavistello di un'imposta.",
		"I nomi di prima sono spariti. Ricordo invece che a Lordaeron la gente teneva i risparmi sotto il terzo gradino. La morte ha uno strano senso delle priorità.",
	},
	["cls.rogue.muse.w29.forsaken.026"] = {
		"Ogni pattuglia del Flagello nelle Plaguelands cammina come camminavo io: senza pensiero, senza cura, senza un solo passo silenzioso. Le trovo facili da evitare e difficili da perdonare.",
		"I morti senza mente non hanno mai imparato a essere prudenti. Non ne avevano motivo: niente di loro è mai stato loro da perdere. La prudenza è il mio modo di ricordarmi che la libertà è mia.",
	},
	["cls.rogue.muse.w29.forsaken.027"] = {
		"resta senza battere ciglio per un tempo imbarazzante, poi sbatte le palpebre due volte, apposta, come ricordandosi che i vivi se lo aspettano.",
		"fissa il vuoto senza un battito di ciglia, poi ne aggiunge uno lento, come un ripensamento, per cortesia verso un eventuale osservatore vivo.",
	},
	["cls.rogue.muse.w29.forsaken.028"] = {
		"Un Reietto con il filo avvelenato conferma ogni paura che i vivi hanno di noi. Ungo l'acciaio comunque. La loro paura non è mai stata un problema mio da risolvere.",
		"Morte e veleno: per i vivi è un servizio coordinato. Preferirei che lo chiamassero lavoro accurato, ma ho smesso di aspettarlo.",
	},
	["cls.rogue.muse.w29.forsaken.029"] = {
		"Il silenzio della tomba? Lo batto. Quando c'ero dentro io, la tomba sbatacchiava.",
		"Giunture rigide, mani ferme. La morte si è presa le une e ha risparmiato le altre.",
	},
	["cls.rogue.muse.w29.forsaken.030"] = {
		"Accanto alla Regina Banshee, nel Royal Quarter, sta un demone. Tutti lo vedono; nessuno si fida. Credo che ogni furfante reietto tenga un occhio distratto su quel signore del terrore, non si sa mai.",
		"Il signore del terrore che serve Sylvanas lo fa per paura, dicono. Qualunque furfante di Undercity sa quanto dura la lealtà della paura, e lo sorveglia di conseguenza.",
	},
	["cls.rogue.muse.w29.forsaken.031"] = {
		"si appoggia alla prima cosa che trova e lascia che il tempo si accumuli, senza turbarsi, con la pazienza senza sforzo di un corpo che non ha più niente con cui spazientirsi.",
		"scivola in un'immobilità senza fatica, la carne morta che non chiede nulla, come se aspettare fosse ormai lo scopo per cui è fatta.",
	},
	["cls.rogue.muse.w29.gaze.001"] = {
		"Le spalle dicono la verità molto prima della bocca. Una bugia, di solito, sta seduta troppo dritta.",
		"Sulle spalle non si mente. Sorridere si può sempre, ma chi racconta frottole sta impalato come davanti al sarto.",
	},
	["cls.rogue.muse.w29.gaze.002"] = {
		"Le storie vere hanno dei buchi: la gente scorda i pezzi noiosi. Quando ogni minuto torna, qualcuno ha fatto le prove.",
		"I ricordi sinceri escono storti, a salti. Quelli lisci e completi li hanno confezionati apposta per me.",
	},
	["cls.rogue.muse.w29.gaze.003"] = {
		"Chi comincia con «sinceramente» mi ha appena indicato la parte da non credere.",
		"«Ti dirò la verità», fanno. Benissimo: adesso so da dove parte la bugia.",
	},
	["cls.rogue.muse.w29.gaze.004"] = {
		"Quando qualcuno mi ripete la domanda, conto fino a tre fra me. È il tempo che si sta comprando.",
		"Una domanda rimandata indietro è un piccolo prestito di tempo. Glielo concedo, e guardo come lo spendono.",
	},
	["cls.rogue.muse.w29.gaze.005"] = {
		"Chi mente spesso mi guarda dritto negli occhi. Sono gli onesti a distogliere lo sguardo, imbarazzati dalla domanda.",
		"Si crede che il bugiardo non regga lo sguardo. Quello esperto lo regge benissimo. A torcersi le mani sono i sinceri.",
	},
	["cls.rogue.muse.w29.gaze.006"] = {
		"Le stanze conservano le liti anche quando la gente se ne va. Basta guardare come sono rimaste le sedie.",
		"Una tazza a metà, uno sgabello spinto indietro, una porta socchiusa. Una stanza mi racconta com'è andata prima che qualcuno apra bocca.",
	},
	["cls.rogue.muse.w29.gaze.007"] = {
		"Il tavolo più rumoroso non è mai quello pericoloso. Il pericolo ordina acqua e paga con le monete contate.",
		"Il chiasso è solo chiasso. Io tengo d'occhio chi beve a piccoli sorsi, non lascia mancia e non chiede mai il resto.",
	},
	["cls.rogue.muse.w29.gaze.008"] = {
		"Bambini e cani mi leggono dentro al primo sguardo. Ho smesso di prendermela.",
		"Ogni mio travestimento va in pezzi davanti a un bambino piccolo, che fissa, indica e ha perfettamente ragione.",
		"Gli adulti credono alle mie facce. I bambini mi squadrano come se avessi in testa un cappello orribile.",
	},
	["cls.rogue.muse.w29.gaze.009"] = {
		"Una lettera sigillata lasciata su un tavolo è la cosa più difficile del mondo da non leggere. Qualche volta ce l'ho fatta.",
		"I sigilli di ceralacca sono una specie di sfida. Quasi sempre tiro dritto, ed è tirare dritto la parte faticosa.",
	},
	["cls.rogue.muse.w29.gaze.010"] = {
		"La curiosità mi ha cacciato in più guai dell'avidità. L'avidità, almeno, sa quando è stata pagata.",
		"L'avidità si ferma a tasche piene. La curiosità non ha tasche, ed è per questo che non mi lascia mai dormire.",
	},
	["cls.rogue.muse.w29.gaze.011"] = {
		"La bugia migliore che conosco è la verità, detta al momento sbagliato alla persona sbagliata, senza battere ciglio.",
		"Non serve inventare niente. Scegli la cosa vera giusta, dilla dove inganna, e lascia che chi ascolta faccia il resto.",
	},
	["cls.rogue.muse.w29.gaze.012"] = {
		"Ogni bugia va accudita. Se ne racconti troppe passi le giornate a sfamarle, come una stalla piena di cavalli.",
		"Le bugie sono bestiame. Una si tiene senza fatica; una dozzina va strigliata, e morde se ne scordi il nome.",
	},
	["cls.rogue.muse.w29.gaze.013"] = {
		"Mi fido della gente a piccole dosi, come monete che posso permettermi di perdere.",
		"La fiducia la do come si dà il resto: contata, poca per volta, e mai le monete grosse per prime.",
	},
	["cls.rogue.muse.w29.gaze.014"] = {
		"I pochi di cui mi fido sono quelli che hanno avuto l'occasione di tradirmi e non si sono nemmeno presi il disturbo.",
		"Non mi fido delle promesse. Mi fido di chi poteva vendermi e ha scoperto di avere di meglio da fare.",
	},
	["cls.rogue.muse.w29.gaze.015"] = {
		"Quando si fidano di me mi viene l'ansia. Qualcuno resterà deluso, e vorrei sapere prima chi.",
		"Se qualcuno mi dà fiducia senza che la chieda, comincio a cercare il trucco. Di solito il trucco sono io.",
	},
	["cls.rogue.muse.w29.gaze.016"] = {
		"Ogni tanto mi colgo in fallo: un pollice che tamburella, un sorriso che arriva troppo presto. Fa bene all'umiltà.",
		"Studio i piccoli segnali di tutti, e brucia accorgermi dei miei. Quando bluffo mi gratto l'orecchio. Spero di averla smessa.",
	},
	["cls.rogue.muse.w29.gaze.017"] = {
		"L'adulazione è la bugia più facile da riconoscere. È solo difficilissimo smettere di godersela.",
		"Lo so benissimo quando mi lusingano. Tu continua pure.",
	},
	["cls.rogue.muse.w29.gaze.018"] = {
		"La gente di rado mente sulle cose grandi. Mente su quanto ha bevuto, su quanto ha pagato e sulla paura che ha avuto.",
		"Il vero ritratto lo fanno le bugie piccole. Chiedi a qualcuno quanto gli è costata una cosa e guarda la cifra calare.",
	},
	["cls.rogue.muse.w29.gaze.019"] = {
		"Le persone buone sono le più difficili da leggere. Sotto non c'è niente da trovare, e io continuo a scavare.",
		"Frugo nella gente onesta in cerca del trucco come cercherei un doppio fondo in un baule. Mi vergogno un po' quando non c'è.",
	},
	["cls.rogue.muse.w29.gaze.020"] = {
		"Tutti vogliono che qualcuno li noti. Dài questo a una persona, anche per finta, e ti racconterà quasi tutto.",
		"La chiave più rapida per uno sconosciuto è l'attenzione. È una cosa crudele da sapere, e la uso più di quanto vorrei.",
	},
	["cls.rogue.muse.w29.gaze.021"] = {
		"Paura e avidità sono le cose più facili da leggere su una faccia. L'amore è più difficile. L'ho scambiato per entrambe.",
		"Riconosco chi ha paura a venti passi, e chi è avido a quaranta. L'affetto, invece, lo sbaglio ancora.",
	},
	["cls.rogue.muse.w29.gaze.022"] = {
		"Il primo che ride a una battuta vuole qualcosa da chi l'ha raccontata.",
		"Anche alle risate si fa la fila. Chi sgomita per passare davanti sta cercando un favore.",
	},
	["cls.rogue.muse.w29.gaze.023"] = {
		"La verità è un attrezzo come un altro. La uso con parsimonia, così funziona ancora quando mi serve davvero.",
		"Tengo la verità per quando conta. A sprecarla per ogni sciocchezza si smussa, come un filo usato per tagliare lo spago.",
	},
	["cls.rogue.muse.w29.gaze.024"] = {
		"A volte la verità è il travestimento migliore. Nessuno ci crede.",
		"Di' chiaro e tondo cosa stai facendo. Rideranno, e poi smetteranno di guardarti.",
	},
	["cls.rogue.muse.w29.gaze.025"] = {
		"Mentimi pure, se devi. Ma fallo bene: mi offenderei per una bugia scadente.",
		"Dài, racconta frottole. Però impegnati un po'.",
	},
	["cls.rogue.muse.w29.gaze.026"] = {
		"Non mi fido di chi si fida di me troppo in fretta.",
		"Mi credi già? Allora qualcuno qui non stava attento.",
	},
	["cls.rogue.muse.w29.gaze.027"] = {
		"Mentono tutti. La parte interessante è su cosa.",
		"Certo che menti. Voglio solo sapere a quale pezzo ci tieni.",
	},
	["cls.rogue.muse.w29.gaze.028"] = {
		"Quando qualcosa è nascosto, voglio sapere perché. Il perché, di solito, vale più della cosa.",
		"Trovare ciò che è stato messo via lo sa fare chiunque. Capire chi l'ha nascosto, e di cosa aveva paura: quello è il premio.",
	},
	["cls.rogue.muse.w29.gaze.029"] = {
		"Preferisco una bugia ben fatta a una verità detta male. Una buona bugia, almeno, rispetta il mio tempo.",
		"Una verità maldestra ti fa perdere un pomeriggio. Una bugia pulita arriva al punto, e la si può sbrogliare dopo.",
	},
	["cls.rogue.muse.w29.gaze.030"] = {
		"Più imparo a leggere la gente, più fatico a detestarla. Quasi tutte le bugie sono piccole e spaventate.",
		"Sotto quasi ogni bugia c'è qualcuno che ha paura e cerca di tenersi stretta una cosa piccola e cara.",
	},
	["cls.rogue.muse.w29.gaze.031"] = {
		"rigira un anello consumato fra due dita, leggendone l'usura come altri leggerebbero una lettera.",
		"osserva a lungo un piccolo ninnolo, come se potesse confessare qualcosa su chi l'ha posseduto.",
	},
	["cls.rogue.muse.w29.gaze.032"] = {
		"ripassa a mente qualche vecchia conversazione, le labbra che si muovono appena nei punti in cui l'altro aveva esitato.",
		"rivive in silenzio un dialogo ricordato, scandendo senza voce una parola qua e là: i punti dove qualcuno ha taciuto troppo.",
	},
	["cls.rogue.muse.w29.gaze.033"] = {
		"piega la testa davanti a qualche dubbio privato, con l'aria di chi rilegge un contratto fin troppo generoso.",
		"aggrotta appena la fronte a un pensiero, la faccia di chi si è appena accorto che un'offerta era un po' troppo gentile.",
	},
	["cls.rogue.muse.w29.gaze.034"] = {
		"sorride appena, a nessuno, il sorriso privato di chi ha appena capito chi mentiva, e perché.",
		"lascia passare sul viso un piccolo sorriso d'intesa, come se un enigma su qualcun altro si fosse finalmente risolto.",
	},
	["cls.rogue.muse.w29.gaze.035"] = {
		"traccia col polpastrello una pianta invisibile sul ginocchio, poi annuisce una volta, con l'aria di chi ha trovato quel che cercava.",
		"disegna qualcosa sul palmo con la punta di un dito, una porta qui, un angolo là, e poi lo cancella.",
	},
	["cls.rogue.muse.w29.gaze.036"] = {
		"appoggia il mento sul pugno, con l'aria di chi sta decidendo se un amico sia davvero un amico.",
		"resta immobile, il mento sulla mano, a soppesare una promessa che qualcuno ha fatto un filo troppo in fretta.",
	},
	["cls.rogue.muse.w29.gaze.037"] = {
		"fissa un punto lontano a occhi socchiusi, rimettendo in ordine un volto ricordato finché la bugia non torna.",
		"strizza gli occhi nel vuoto, chiaramente a rigirarsi un viso nella memoria, in cerca dell'istante in cui l'espressione è scivolata.",
	},
	["cls.rogue.muse.w29.gaze.038"] = {
		"si guarda le mani come se fossero di un estraneo, uno di cui non ha ancora deciso se fidarsi.",
		"considera per un momento le proprie dita con aria guardinga, come si squadra una nuova conoscenza.",
	},
	["cls.rogue.muse.w29.gaze.039"] = {
		"La gente risponde alla domanda che avrebbe voluto sentirsi fare. Fra quella e la mia c'è lo spazio dove sta il bello.",
		"Chiedi qualunque cosa e ascolta la sterzata. Quello che aggirano è proprio ciò che vale la pena sapere.",
	},
	["cls.rogue.muse.w29.gaze.040"] = {
		"Le parole più pericolose in qualunque lingua sono «Sarà niente». Ci campo, sul fatto che gli altri le dicano.",
		"Da qualche parte, in questo momento, una guardia si sta dicendo che era solo il gatto. Benedetta ingenuità.",
	},
	["cls.rogue.muse.w29.gnome.001"] = {
		"Chi è alto guarda sopra uno gnomo come guarda sopra uno sgabello. Sono {g:rimasto|rimasta} in piena vista davanti a stanze intere senza che nessuno mi registrasse come qualcosa di più di un mobile.",
		"Essere piccoli non è nascondersi. È solo vivere sotto la linea a cui la gente si prende la briga di guardare.",
		"A un bancone affollato uno gnomo vede soprattutto cinture e borselli, e sente ogni parola detta lassù sopra di loro.",
	},
	["cls.rogue.muse.w29.gnome.002"] = {
		"I grimaldelli comuni sono uncinetti grossolani. I miei li ho limati secondo le tolleranze di Gnomeregan e ci ho aggiunto una levetta minuscola che nessun altro capirebbe. Gli ingegneri non sanno trattenersi.",
		"Qualsiasi serratura è solo un meccanismo che non ha ancora conosciuto uno gnomo.",
	},
	["cls.rogue.muse.w29.gnome.003"] = {
		"I sopravvissuti di Gnomeregan disegnano ancora i suoi corridoi a memoria sui tovaglioli delle taverne. Uno gnomo del mio mestiere studia quei disegni come un gatto affamato studia la dispensa: un giorno la via d'ingresso conterà.",
		"Il portone di Gnomeregan ora è dei troggs. Ogni ladro gnomo che conosco ha un'opinione sui condotti di ventilazione.",
	},
	["cls.rogue.muse.w29.gnome.004"] = {
		"Nessuno sospetta dello gnomo. È tutto il piano, dall'inizio alla fine.",
		"Ai piccoli non si dà mai la colpa. Comodissimo, quando il colpevole è proprio il più basso della stanza.",
	},
	["cls.rogue.muse.w29.gnome.005"] = {
		"regola una vite minuscola di un qualche aggeggio fatto in casa con la punta di un coltello, se lo porta all'occhio e fa un breve cenno di approvazione.",
		"smonta un piccolo ninnolo a molla, ne allinea i pezzi in bella fila e lo rimonta con un pezzo avanzato, che finisce in tasca senza commenti.",
	},
	["cls.rogue.muse.w29.gnome.006"] = {
		"Gli gnomi sono difficili da trattenere. Corde, reti, mani che afferrano: c'è qualcosa nel modo in cui è fatto uno gnomo che gli permette di divincolarsi. I maestri la chiamano arte della fuga. Io la chiamo non valere la fatica di essere legati.",
		"Lega uno gnomo e quasi sempre avrai fatto solo un nodo. Sono {g:sgusciato|sgusciata} da legacci che terrebbero fermo un ogre adulto; più che talento, è che c'è ben poco da afferrare.",
	},
	["cls.rogue.muse.w29.gnome.007"] = {
		"Mekkatorque ha avvelenato l'aria della sua stessa città per cacciare i troggs, seguendo il consiglio peggiore mai ascoltato. Un ladro di piani disperati se ne intende. I miei prevedono sempre una via d'uscita; il suo se l'era scordata.",
		"Mai seguire il consiglio di chi ci guadagna. Gnomeregan l'ha insegnato a ogni gnomo a un prezzo terribile; il mestiere lo insegna più a buon mercato.",
	},
	["cls.rogue.muse.w29.gnome.008"] = {
		"Gli gnomi costruiscono macchine che fischiano, sferragliano e ogni tanto esplodono. Uno gnomo che ama il silenzio si becca occhiate stranissime a qualunque tavolo di Tinker Town.",
		"Proponi un ingranaggio più silenzioso a un ingegnere di Tinker Town e guardagli la faccia. Per loro il rumore è la prova che la cosa funziona.",
	},
	["cls.rogue.muse.w29.gnome.009"] = {
		"abbassa una piccola lente d'ingrandimento su un occhio, cerca una scheggia sulla punta di un dito e la rialza con uno scatto preciso.",
		"lucida su un polsino una lente grande quanto un monocolo e la rimette in una tasca cucita, a quanto pare, apposta per lei.",
	},
	["cls.rogue.muse.w29.gnome.010"] = {
		"Una trappola è solo una macchina di cattivo carattere. Gli gnomi parlano a tutte le macchine; io con quelle scontrose uso solo un tono più gentile.",
		"Molle, scatti, un filo in tensione: i meccanismi non mi hanno mai mentito. Con la gente alta non posso dire lo stesso.",
		"Ogni trappola l'ha costruita qualcuno che ne andava fiero. Mi piace pensare che lo gnomo che la smaschera faccia un complimento a chi l'ha fatta.",
	},
	["cls.rogue.muse.w29.gnome.011"] = {
		"Mani piccole, tasche piccole, ambizioni enormi.",
		"In me è tutto compatto. Tranne i piani.",
	},
	["cls.rogue.muse.w29.gnome.012"] = {
		"Tanti gnomi onesti, a Ironforge, si sentono ospiti che devono comportarsi bene. Uno gnomo del mio mestiere lo sente due volte: uno sbaglio, e lo pagano tutti i profughi, in sospetto nanico.",
		"Un ospite non prende niente dalla tavola di chi lo accoglie. È la regola che rispetto a Ironforge, e la rispetto più di ogni altra.",
	},
	["cls.rogue.muse.w29.gnome.013"] = {
		"I troggs non sono furbi, ma sono tanti, e non dormono mai tutti insieme. Chi progetta una passeggiata silenziosa dentro Gnomeregan deve fare i conti con una folla che non se ne va mai.",
		"Passare di soppiatto accanto a un trogg è facile. Passare accanto ai quaranta successivi è aritmetica, e gli gnomi adorano l'aritmetica.",
		"I troggs scavano, i troggs si moltiplicano, i troggs restano. Ogni piano per Gnomeregan che dimentica la terza parte è solo un bel disegno.",
	},
	["cls.rogue.muse.w29.gnome.014"] = {
		"misura un breve tratto di terreno a passi accostati, tallone contro punta, poi mette via la cifra con l'aria di uno gnomo che archivia tutto.",
		"socchiude gli occhi sullo spazio fra due oggetti, ne stima l'ampiezza ad alta voce in unità gnomesche e ha l'aria compiaciuta di chi sa che uno gnomo ci passa.",
	},
	["cls.rogue.muse.w29.gnome.015"] = {
		"La maggior parte degli gnomi risolve i problemi con una macchina. Uno gnomo ladro è quello che succede quando la macchina sarebbe stata troppo rumorosa.",
		"Ogni gnomo inventa qualcosa. Io ho inventato un modo di stare dove nessuno guarda, e ne vado più {g:fiero|fiera} che di qualsiasi aggeggio.",
		"Il metodo gnomesco ha due rami: costruire il congegno, o diventarlo. Io ho preso il secondo.",
	},
	["cls.rogue.muse.w29.gnome.016"] = {
		"Un mechanostrider si annuncia da lontanissimo. Ogni ladro gnomo che conosco ha disegnato un progetto per silenziarlo. Nessuno funziona, per ora.",
		"Clank, frr, clank. Ingegneria splendida. Inutile per chi spera di arrivare senza farsi annunciare.",
	},
	["cls.rogue.muse.w29.gnome.017"] = {
		"Passare inosservati ha un prezzo. La gente alta parla sopra la testa di uno gnomo, in tutti i sensi. Così ho imparato moltissimo, e ho anche ascoltato un mucchio di insulti.",
		"La gente dice cose incredibili davanti a uno gnomo, come se statura e udito andassero di pari passo.",
	},
	["cls.rogue.muse.w29.gnome.018"] = {
		"srotola un astuccio di cuoio morbido pieno di attrezzi minuscoli, ognuno nel suo taschino, li conta due volte con la punta di un dito e lo riarrotola con evidente affetto.",
		"saggia contro il pollice la molla di un minuscolo attrezzo fatto in casa, aggrotta la fronte, la piega di un capello e riprova finché non risponde come si deve.",
	},
	["cls.rogue.muse.w29.gnome.019"] = {
		"Gli gnomi imparano l'ingegneria più in fretta di chiunque, e gli ingegneri fanno cose che fanno bum. Da ladro, quel dono lo spendo soprattutto in cose che fanno clic.",
		"Metà delle mie tasche contiene attrezzi del mestiere, l'altra metà attrezzi a cui nessuno ha ancora dato un nome. Mi hanno salvato tutte e due.",
	},
	["cls.rogue.muse.w29.gnome.020"] = {
		"Occhio al buco. Io ci passo. Tu no.",
		"Ogni condotto è una porta, se hai la taglia giusta.",
	},
	["cls.rogue.muse.w29.gnome.021"] = {
		"Quasi tutti i ladri sognano di entrare di nascosto in qualche posto sontuoso. Un ladro gnomo sogna di entrare di nascosto a casa sua.",
		"Ogni serratura di Gnomeregan l'hanno fatta gnomi per gnomi. Un giorno, forse, un ladro gnomo sarà la chiave migliore che resta a quella città.",
		"Tengo a mente un elenco delle porte di Gnomeregan, quelle che descrivono i sopravvissuti. È l'unica mappa di casa che ho.",
	},
	["cls.rogue.muse.w29.gnome.022"] = {
		"sfila una mano da un guanto allacciato senza slacciarlo, poi la rimette dentro, come per esercitarsi in vista di un paio di manette.",
		"ripiega stretta una manina, il pollice infilato sotto, e la studia con occhio professionale, misurandola contro un ceppo immaginario.",
	},
	["cls.rogue.muse.w29.gnome.023"] = {
		"Taglia giusta per entrare, testa giusta per uscire. La seconda conta di più.",
		"Gli ingegneri di Gnomeregan misurano due volte. I ladri gnomi misurano la porta.",
	},
	["cls.rogue.muse.w29.human.001"] = {
		"Stormwind l'hanno ricostruita scalpellini mai pagati. Metà del mestiere dei Defias è nata da quel conto rimasto aperto, e ogni ladro umano prima o poi ne sente la storia.",
		"I Defias erano costruttori prima di diventare ladri. Un regno che si scorda di pagare i suoi muratori finisce per ritrovarseli davanti, mascherati, sulla strada per Westfall.",
	},
	["cls.rogue.muse.w29.human.002"] = {
		"Un fazzoletto rosso sul viso, e ogni contadino di Westfall mi prende per un Defias. Ho rinunciato del tutto al rosso. Un colore intero, perso per il mestiere.",
		"Metti una sciarpa rossa a Elwynn e le guardie portano subito la mano all'elsa. I Defias hanno rovinato un colore perfetto per ogni onesto borseggiatore del regno.",
	},
	["cls.rogue.muse.w29.human.003"] = {
		"Gli umani si accorgono di chi cerca di non farsi notare. I maestri la chiamano una dote della razza. Io la chiamo il motivo per cui mi alleno il doppio in mezzo ai miei simili.",
		"L'occhio umano s'impiglia in tutto ciò che è fuori posto. Utile quando sono io a guardare; umiliante quando è un altro umano a guardare me.",
		"Gli umani sono fatti per notare chi stona in una folla, dicono i maestri di Old Town. Un ladro umano passa la vita a cercare di essere quello che sfugge persino agli altri umani.",
	},
	["cls.rogue.muse.w29.human.004"] = {
		"soppesa una moneta d'argento di Stormwind sulla punta di un dito, ne morde appena il bordo e la intasca con l'aria di chi ha già conosciuto monete tosate.",
		"lancia in aria una moneta d'argento, la riprende di piatto sul dorso della mano e ne percorre il bordo con l'unghia, cercando la limatura lasciata da un tosatore.",
	},
	["cls.rogue.muse.w29.human.005"] = {
		"Gli orchi bruciarono Stormwind nella Prima Guerra. La città risorta l'ha costruita gente che ricordava quali porte avevano tenuto. Un ladro legge quel ricordo in ogni chiavistello pesante.",
		"Le porte di Stormwind sono più robuste del necessario. Una città saccheggiata una volta non si fida mai più del tutto di un cardine, e non posso darle torto.",
	},
	["cls.rogue.muse.w29.human.006"] = {
		"SI:7 serve la corona, e si dice che non dimentichi mai una faccia. Ottimo per il regno; una seccatura per qualunque umano del mio mestiere che preferirebbe essere dimenticato.",
		"In Old Town, racconta la gente, SI:7 tiene un elenco. Mi piace pensare di non esserci. Mi piacerebbe ancora di più esserne {g:sicuro|sicura}.",
	},
	["cls.rogue.muse.w29.human.007"] = {
		"Stormwind paga le sue guardie puntuali. Più di quanto abbia mai fatto con i suoi muratori.",
		"Paghe oneste fanno guardie oneste. Stormwind l'ha imparato a caro prezzo.",
		"Paga il muratore e ti tieni il regno. Qualcuno dovrebbe scolpirlo sopra il portone.",
	},
	["cls.rogue.muse.w29.human.008"] = {
		"Gli umani raccontano tutto davanti a un boccale in una taverna affollata: debiti, liti, chi ha lasciato la città e perché. A un ladro umano non serve rubare segreti. Basta sedersi vicino al focolare e restare sobri.",
		"Dai a un umano tre bicchieri e un orecchio comprensivo, e il resto viene da sé. Ho imparato più ai tavoli delle osterie che da qualsiasi buco della serratura.",
		"Il pettegolezzo umano corre più di qualunque corriere. Io mi limito a mettermi dove passa.",
	},
	["cls.rogue.muse.w29.human.009"] = {
		"Si dice che alcuni Reietti fossero ladri umani di Lordaeron. Stessi trucchi, stessi piccoli segnali nelle mani. Incontrarne uno sarebbe come vedere le mie abitudini andarsene in giro senza di me.",
		"Anche Lordaeron aveva i suoi tagliaborse, prima della pestilenza. Alcuni lavorano ancora, raccontano, sotto un'altra bandiera e senza più niente da perdere.",
	},
	["cls.rogue.muse.w29.human.010"] = {
		"s'ingobbisce un poco, allenta il colletto e lascia cadere le spalle: in un attimo è il ritratto di un bracciante di Elwynn stanco, mandato a fare una commissione.",
		"si strofina un po' di polvere su un polsino e assume il passo lento e annoiato di un carrettiere alla fine di un lungo turno.",
	},
	["cls.rogue.muse.w29.human.011"] = {
		"Ogni tanto accendo ancora una candela nella Cattedrale. Non per fortuna. Un ladro umano fa cose che alla Luce potrebbero non piacere, e preferisco che senta prima la mia versione.",
		"I sacerdoti dicono che la Luce vede tutto. Quasi sempre è un buon motivo per stare attenti. Certe volte è un conforto: qualcuno ha visto anche le parti buone.",
	},
	["cls.rogue.muse.w29.human.012"] = {
		"Il maestro dei ladri di Northshire se ne sta nelle stalle dietro l'abbazia. I monaci fingono di non saperlo. Molto umano.",
		"Il mestiere lo insegnano in una stalla dietro un'abbazia piena di monaci. Agli umani i contrasti non sono mai dispiaciuti.",
		"Monaci sul davanti, tagliaborse sul retro. Ecco a voi Northshire.",
	},
	["cls.rogue.muse.w29.human.013"] = {
		"Il Syndicate è fatto di nobili di Alterac che si sono messi a rubare quando gli hanno tolto il regno. Agli umani piace disprezzarli. Li disprezzerei di più se fossero meno bravi.",
		"Perenolde tradì l'Alleanza nella Seconda Guerra, e ora i suoi eredi guidano il Syndicate. Il tradimento, pare, è l'unica eredità che un nobile umano non sperpera mai.",
	},
	["cls.rogue.muse.w29.human.014"] = {
		"prova un accento di Stormwind, poi uno di Lakeshire, poi la cadenza strascicata di Westfall, borbottando la stessa breve frase finché non sembra di qualcun altro.",
		"borbotta un saluto con la parlata larga di Redridge, aggrotta la fronte e riprova con le vocali secche di un impiegato di Stormwind.",
	},
	["cls.rogue.muse.w29.human.015"] = {
		"Un umano vuole sempre qualcosa. Terre, titoli, un posto migliore a tavola. Il desiderio è la maniglia da cui afferro la gente; cerco solo di ricordarmi che ne ho una anch'io.",
		"Ogni umano ha un prezzo, amano dire i ricettatori di Stormwind. Hanno ragione a metà. Certi umani hanno invece un rancore, e un rancore costa meno.",
	},
	["cls.rogue.muse.w29.human.016"] = {
		"Il re è sparito andando a trattare la pace, e la corte di Stormwind va avanti come se un trono si scaldasse da solo. Un ladro umano non può fare a meno di contare chi ci guadagna da una sedia vuota.",
		"Un trono vuoto è un indovinello del genere che piace al mio mestiere. Qualcuno ci ha guadagnato, quando il re è scomparso. A Stormwind molti del mio stampo se lo chiedono, sottovoce.",
	},
	["cls.rogue.muse.w29.human.017"] = {
		"Lo Stockade è pieno di Defias. Vicini deliziosi, mi dicono. Non ho intenzione di verificare.",
		"Allo Stockade c'è la lista d'attesa, ormai. Il mio nome non ce lo metto.",
		"In ogni cella dello Stockade c'è un Defias. Non è una prigione, è una rimpatriata.",
	},
	["cls.rogue.muse.w29.human.018"] = {
		"A una guardia di Stormwind insegnano a cercare guai all'altezza della testa. Gli umani costruiscono in alto e guardano dritto, e intorno alle ginocchia succede un mucchio di cose che nessuno in tabarro vede mai.",
		"Le guardie della città si addestrano in coppia e spettegolano in coppia. Due guardie che chiacchierano valgono una guardia che guarda, e un umano che conosce Stormwind impara ad aspettare le chiacchiere.",
	},
	["cls.rogue.muse.w29.human.019"] = {
		"Old Town alleva due tipi di ladri umani: quelli che SI:7 assume e quelli a cui SI:7 dà la caccia. Spesso la stessa faccia, a qualche anno di distanza.",
		"Tra le spie della corona e i Defias, a un ladro umano chiedono spesso da che parte sta. La risposta che lascia aperte più porte, ho scoperto, è un sorriso e nessuna risposta.",
	},
	["cls.rogue.muse.w29.human.020"] = {
		"fa un cenno cortese al nulla, quella gentilezza liscia ed esercitata con cui un umano scivola oltre le domande prima che qualcuno pensi di farle.",
		"prova un sorriso caldo e aperto, quello che i mercanti di Stormwind offrono da dietro il banco, e lo lascia spegnere appena non serve più.",
	},
	["cls.rogue.muse.w29.human.021"] = {
		"Tre guerre in una sola vita, dicono i veterani, hanno insegnato a ogni casa umana a sprangare le imposte e a tenere un coltello a portata di mano. Metà della prudenza di un ladro è semplice memoria umana.",
		"La prudenza umana l'hanno pagata le guerre: porte sprangate, argento sepolto, una pietra smossa sopra un nascondiglio in ogni cantina. Il mio mestiere, semplicemente, non ha mai smesso di farci caso.",
		"Una casa umana ha sempre un nascondiglio sotto il pavimento e un altro che il padrone ha dimenticato. Il mio mestiere vive del secondo.",
	},
	["cls.rogue.muse.w29.human.022"] = {
		"Ogni bambino di Stormwind viene messo in guardia dai borseggiatori. Qualcuno, invece, prende appunti.",
		"Le madri di Stormwind mettono in guardia i figli da gente come me. Giusto. Lo farei anch'io.",
	},
	["cls.rogue.muse.w29.human.023"] = {
		"si tocca la fronte e il petto con il rapido segno della Luce che mezza Stormwind fa senza pensarci, e sembra vagamente {g:sorpreso|sorpresa} di averlo fatto.",
		"mormora a mezza voce qualche parola semplice alla Luce, di quelle brevi che gli umani imparano da bambini, poi scaccia il pensiero con un piccolo scatto della testa.",
	},
	["cls.rogue.muse.w29.hush.001"] = {
		"Non bisbigliare. Il bisbiglio sibila, e il sibilo arriva lontano. Parla basso e sordo, piuttosto.",
		"Basso, non piano. Un borbottio muore dopo un passo; un sussurro attraversa la stanza.",
	},
	["cls.rogue.muse.w29.hush.002"] = {
		"Mai portarsi una mela sul lavoro. Pane sì, formaggio sì. Una mela è una confessione che scrocchia.",
		"Pane morbido e formaggio discreto. Tutto quel che scricchiola sotto i denti resta a casa.",
		"Le cose croccanti sono per le scampagnate. Sul lavoro mangio come un topo in dispensa: piano, e niente che faccia crac.",
	},
	["cls.rogue.muse.w29.hush.003"] = {
		"Il rumore più forte in qualunque nascondiglio è la mia stessa deglutizione. Nessun altro la sente. Io non ci credo mai fino in fondo.",
		"Resta immobile abbastanza a lungo e cominci a sentirti: lo schiocco della lingua, la gola che lavora. Sembra tutto assordante, e non lo è niente.",
	},
	["cls.rogue.muse.w29.hush.004"] = {
		"posa quello che ha in mano prima sulla punta di due dita, poi le sfila da sotto, e l'oggetto si appoggia senza un suono.",
		"appoggia le cose come altri adagiano un neonato addormentato: piano, con un piccolo indugio immobile alla fine.",
	},
	["cls.rogue.muse.w29.hush.005"] = {
		"La lana sussurra. Il lino fruscia. La tela cerata crepita come un fuoco che attecchisce. Ogni manica che porto l'ho scelta a orecchio.",
		"Anche la stoffa ha una voce. La lana borbotta appena, il lino raschia, la tela incerata non sta zitta un momento. Io mi vesto ascoltando.",
		"Prima di fidarmi di una camicia nuova, ci agito le braccia dentro e ascolto. Quasi tutte vengono bocciate.",
	},
	["cls.rogue.muse.w29.hush.006"] = {
		"I grilli sono le sentinelle migliori. Quando ammutoliscono intorno a me, stanno dicendo a tutti dove mi trovo.",
		"Le bestiole nell'erba tacciono al mio passaggio, e il silenzio si allarga in cerchio con me nel mezzo. Ho imparato a muovermi più piano della loro paura.",
	},
	["cls.rogue.muse.w29.hush.007"] = {
		"Fai il passo quando la ruota del carro sbatte, quando cade il martello del fabbro, quando al tavolo accanto qualcuno ride. Il rumore preso in prestito è il migliore.",
		"Ogni cosa rumorosa nei paraggi è un mantello che posso indossare per un istante. Un'imposta sbattuta, un secchio caduto: mi muovo dentro il rumore e mi fermo quando si ferma lui.",
	},
	["cls.rogue.muse.w29.hush.008"] = {
		"Tutto quell'esercizio per passare inosservati, e adesso non riesco a farmi versare da bere.",
		"Il guaio di essere bravi in questo: anche gli osti sono persone, e nemmeno loro mi notano.",
	},
	["cls.rogue.muse.w29.hush.009"] = {
		"si schiarisce la voce prima di parlare: una piccola cortesia verso chi, altrimenti, salterebbe fuori dagli stivali.",
		"batte piano le nocche su qualcosa prima di farsi sentire, per riguardo verso chi non sapeva che fosse lì.",
	},
	["cls.rogue.muse.w29.hush.010"] = {
		"Chi passa del tempo con me continua a dirmi che dovrei portare un campanello. Lo dice ridendo. Non sempre fino in fondo.",
		"«Fai un po' di rumore quando entri», mi dicono. È uno scherzo, e non lo è. A nessuno piace trovarsi accanto qualcuno che un attimo prima non c'era.",
	},
	["cls.rogue.muse.w29.hush.011"] = {
		"«Chi va là?» Due parole, e tutto dipende da cosa faccio dopo, cioè niente. Nemmeno un fremito. Quasi tutti si convincono da soli prima di contare fino a dieci.",
		"Qualcuno chiede all'aria vuota chi c'è. L'aria e io tacciamo insieme, e dopo un po' decide che era il gatto.",
	},
	["cls.rogue.muse.w29.hush.012"] = {
		"Non trattenere il fiato. Respira piano e corto. Un respiro trattenuto prima o poi esce tutto di colpo.",
		"Trattenere il fiato è roba da dilettanti. Prima o poi ti scappa fuori come un tappo.",
	},
	["cls.rogue.muse.w29.hush.013"] = {
		"So zittire una fibbia, una manica, un passo. Lo stomaco non risponde a nessuno, e sceglie sempre il momento più silenzioso per lamentarsi.",
		"Mangia prima del lavoro delicato. La pancia vuota è l'unica spia che non si lascia comprare.",
	},
	["cls.rogue.muse.w29.hush.014"] = {
		"affronta ogni tratto di ghiaia a piedi piatti e lenti, così che i sassi si assestino sotto di {g:lui|lei} invece di sparpagliarsi.",
		"si fa strada tra i sassi smossi come se ognuno avesse qualcosa da dire e non dovesse averne l'occasione.",
	},
	["cls.rogue.muse.w29.hush.015"] = {
		"Il muschio è un amico. La sabbia è onesta. Le foglie secche sono pettegole, e la ghiaia è un banditore. Imparo il terreno prima ancora delle guardie.",
		"Ogni terreno ha il suo carattere. La terra battuta mantiene i segreti, le foglie morte spifferano tutto, e la paglia vecchia fruscia come chi si gira nel letto.",
		"Il legno bagnato è più silenzioso di quello secco, quello marcio ancora di più, e i rametti verdi si piegano dove quelli morti si spezzano.",
	},
	["cls.rogue.muse.w29.hush.016"] = {
		"C'è sempre un prurito. Il naso, un orecchio, la nuca. Il mestiere non è ignorarlo. Il mestiere è lasciare che diventi la cosa più forte del mondo e restare comunque immobili.",
		"Il prurito arriva puntuale nel momento in cui devo restare immobile, come se aspettasse solo quello. Lo lascio strillare. Si annoia prima lui.",
	},
	["cls.rogue.muse.w29.hush.017"] = {
		"Un dito premuto forte sotto il naso. Ferma lo starnuto nove volte su dieci. La decima, scappa.",
		"Gli starnuti si possono fermare, quasi sempre. Premi qui, sotto il naso. Le altre volte chiedi scusa e vattene in fretta.",
		"Stringi il naso, spingi forte la lingua in su, pensa a qualcosa di noioso. Gli starnuti odiano la noia.",
	},
	["cls.rogue.muse.w29.hush.018"] = {
		"Ho imparato a ridere con le spalle e basta. È uno strano modo di godersi una battuta, ed è l'unico che mi è rimasto.",
		"Succede qualcosa di buffo e il mio corpo ride senza suono, scosso come un cane che si scrolla l'acqua. Abitudine. Non so se saprei ancora ridere forte, volendo.",
	},
	["cls.rogue.muse.w29.hush.019"] = {
		"apre un pezzo di carta e lo ripiega lungo le stesse pieghe, piano, finché non smette del tutto di fare rumore.",
		"lavora un biglietto piegato tra pollice e indice, come si ammorbidiscono guanti nuovi, finché la carta non scricchiola più.",
	},
	["cls.rogue.muse.w29.hush.020"] = {
		"Mi è scappato un motivetto e l'ho troncato a metà nota, come dopo uno schiaffo. Non c'era niente da cui nascondersi. All'abitudine non importa.",
		"Mi sono uscite tre note di una canzone, e tutto il corpo si è irrigidito per l'allarme. Ci ho messo un momento a ricordare che nessuno mi stava dando la caccia.",
	},
	["cls.rogue.muse.w29.hush.021"] = {
		"Il rumore di una stanza ha un livello, come l'acqua in una botte. Quando cala tutto insieme, qualcuno ha notato qualcosa. Faccio in modo che non si tratti mai di me.",
		"Ascolta la stanza più di qualunque singola voce. Quando tutto il brusio si abbassa, gli sguardi si stanno voltando, e io voglio sapere verso cosa.",
	},
	["cls.rogue.muse.w29.hush.022"] = {
		"Sst. Non tu. Gli stivali.",
		"Zitto, tu. Sì, proprio tu, stivale sinistro. Ti ho sentito.",
		"Zitta, cintura. Ti avevo avvisata.",
	},
	["cls.rogue.muse.w29.hush.023"] = {
		"lega la punta libera di una cinghia e mette via un laccio penzolante, sistemando tutto ciò che nell'equipaggiamento potrebbe battere contro qualcos'altro.",
		"passa in rassegna l'equipaggiamento in cerca di qualunque cosa penzoli, una nappa, una striscia di cuoio, un laccio sciolto, e la mette fuori portata delle fibbie.",
	},
	["cls.rogue.muse.w29.hush.024"] = {
		"chiude gli occhi per un momento, per ascoltare meglio, e sembra contare uno per uno i suoni che ha intorno.",
		"piega appena la testa, in ascolto, e divide i rumori vicini tra innocui e no.",
	},
	["cls.rogue.muse.w29.hush.025"] = {
		"La cosa migliore che faccio non fa rumore. Non ho nessuno a cui raccontarla, e anche se l'avessi, cosa direi? «Ascolta: niente.»",
		"I miei momenti migliori sono silenzi. Prova tu a vantarti di un silenzio.",
	},
	["cls.rogue.muse.w29.hush.026"] = {
		"Cammina dietro qualcuno e fai il passo quando lo fa lui. Due passi che cadono insieme suonano come uno solo, e quello è suo.",
		"Appoggia i piedi a tempo con chi ti precede e i tuoi passi si nascondono nei suoi. Ci vuole pratica per entrare nel ritmo di un altro senza entrare nel suo sguardo.",
	},
	["cls.rogue.muse.w29.hush.027"] = {
		"Sì, mastico a bocca chiusa. E mastico anche in modo che nessuno dall'altra parte del tavolo mi senta. Buone maniere, spinte un po' oltre.",
		"Ho maniere impeccabili a tavola. Nessuno mi ha mai sentito mangiare. A qualcuno la cosa mette i brividi.",
	},
	["cls.rogue.muse.w29.hush.028"] = {
		"L'orecchio distingue male l'alto dal basso. Un rumore da una trave lassù, ai più, sembra venire da qualche punto davanti. Quell'errore è un nascondiglio.",
		"A orecchio la gente distingue la destra dalla sinistra, più o meno. L'alto dal basso, quasi per niente. Un suono che viene dall'alto lo si dà sempre al pavimento.",
	},
	["cls.rogue.muse.w29.hush.029"] = {
		"dà una scrollata leggera alla sacca e ascolta, poi infila uno straccio tra due oggetti che hanno tintinnato.",
		"fa un piccolo saltello sul posto, uno solo, ascoltando ogni pezzo dell'equipaggiamento, e poi zittisce quello che ha risposto.",
	},
	["cls.rogue.muse.w29.hush.030"] = {
		"Un cane che abbaia da qualche parte è solo un cane che abbaia. Un cane che abbaia a me è una campana suonata sopra la mia testa. Il trucco è capire quale dei due, prima del padrone.",
		"Ai cani non importa quanto mi muovo piano. Sentono quello che c'è sotto. Quando uno attacca, non ci discuto. Me ne vado.",
	},
	["cls.rogue.muse.w29.hush.031"] = {
		"Un otre mezzo pieno sciaborda come un ubriaco in una botte. Pieno o vuoto, mai a metà.",
		"O lo bevi tutto o non lo tocchi. Un otre con un fondo d'acqua gorgoglia a ogni passo.",
	},
	["cls.rogue.muse.w29.hush.032"] = {
		"aspetta che uno scricchiolio lontano finisca prima di fare il passo successivo, con la cortesia di chi lascia finire una frase.",
		"si ferma ogni volta che qualcosa intorno fa rumore, e riparte solo quando il rumore è passato, come un ospite che aspetta il suo turno.",
	},
	["cls.rogue.muse.w29.hush.033"] = {
		"Anche a una tavola amica finisco sul bordo della conversazione, dove nessuno sguardo deve posarsi su di me. Non lo decido mai. Lo decidono i piedi.",
		"Certe abitudini non si prendono mai un giorno libero. A una festa, davanti a un fuoco, a un matrimonio, scivolo dove l'attenzione non c'è.",
	},
	["cls.rogue.muse.w29.hush.034"] = {
		"Qualcuno pronuncia il mio nome dall'altra parte della stanza e io sussulto, come se mi avessero colto in fallo. Volevano solo il sale.",
		"Sentirmi chiamare per nome mi fa ancora sobbalzare un po'. Sembra di essere colti sul fatto, anche quando è solo qualcuno che chiede se il posto è libero.",
	},
	["cls.rogue.muse.w29.hush.035"] = {
		"Prima ascolta. Poi ascolta quello che si è zittito.",
		"Senti il rumore, e poi senti il buco dove prima c'era un rumore.",
		"Il silenzio è il messaggio. Leggilo.",
	},
	["cls.rogue.muse.w29.hush.036"] = {
		"si cala su qualunque sedile capiti prendendo il peso prima sui palmi, così che il legno non abbia motivo di lamentarsi.",
		"si siede alla maniera lenta, prima le mani, come se il sedile fosse un vecchio conoscente da non spaventare.",
	},
	["cls.rogue.muse.w29.hush.037"] = {
		"fa uscire una lama di un dito dal fodero e la rimette dentro, il pollice sull'imboccatura per zittire l'acciaio.",
		"passa un po' di cera nella gola di un fodero e prova l'estrazione due volte, ascoltando bene, finché la lama non esce silenziosa come un pensiero.",
	},
	["cls.rogue.muse.w29.hush.038"] = {
		"Ho passato tanto tempo a imparare a non fare rumore che a volte mi chiedo a cosa serva la mia voce.",
		"Passano giorni in cui le uniche parole che dico sono per un mercante. Il silenzio che ho tanto allenato adesso si allena su di me.",
	},
	["cls.rogue.muse.w29.hush.039"] = {
		"Entrare in un nascondiglio è facile. Uscirne dopo un'ora, con tutto rigido e il pavimento diventato granuloso sotto di me, è lì che si fa quasi tutto il rumore.",
		"Andarsene fa più rumore che arrivare. Gambe stanche, guardia abbassata, voglia di aver finito. Mi impongo di uscire con la stessa cura dell'arrivo.",
	},
	["cls.rogue.muse.w29.hush.040"] = {
		"passa il pollice lungo la cucitura di uno stivale, trova un lembo di suola che si stacca e lo guarda storto, come se avesse detto qualcosa di villano.",
		"piega avanti e indietro uno stivale, in ascolto del lieve schiocco di una suola che si scolla, e lo mette da parte da riparare.",
	},
	["cls.rogue.muse.w29.hush.041"] = {
		"sente salire un pizzicore in gola e lo inghiotte due volte, con pazienza, finché quello non si arrende e se ne va.",
		"piega un colpo di tosse nell'incavo del gomito, lasciandolo uscire a pezzetti troppo piccoli per arrivare lontano.",
	},
	["cls.rogue.muse.w29.hush.042"] = {
		"Tutto fa rumore. L'arte sta nello scegliere quale rumore, quando, e a chi darne la colpa.",
		"Il silenzio è impossibile. Scegliere il rumore giusto, no.",
	},
	["cls.rogue.muse.w29.hush.043"] = {
		"C'è stato un tempo in cui ogni scricchiolio mi pietrificava. Adesso sento un'asse decidere di scricchiolare un attimo prima che lo faccia, e ne scendo in tempo.",
		"A questo punto non ascolto tanto i rumori quanto la forma del silenzio che hanno intorno. Non saprei spiegarlo a chi è più nuovo del mestiere. A stento lo spiego a me.",
	},
	["cls.rogue.muse.w29.hush.044"] = {
		"Sto ancora imparando a tenere i gomiti stretti. Ogni spigolo che passo lo prendo con qualcosa: una manica, un fodero, il mio goffo orgoglio.",
		"Gli istruttori la fanno sembrare una cosa facile. Poi ci provo io, e l'equipaggiamento sferraglia, i piedi tonfano, e da qualche parte un gatto si offende.",
	},
	["cls.rogue.muse.w29.kaldorei.001"] = {
		"Ogni kaldorei sa farsi immobile e semplicemente dissolversi, un dono più antico di qualunque lezione. Il mestiere del ladro mi insegna solo a continuare a camminare mentre lo faccio.",
		"Gli altri ladri hanno dovuto imparare a sparire. Alla mia gente è toccato solo imparare a muoversi dopo.",
		"Shadowmeld chiede immobilità; il mestiere chiede un'immobilità che cammina. Tra le due, non ho quasi scuse per farmi vedere.",
	},
	["cls.rogue.muse.w29.kaldorei.002"] = {
		"Le Sentinelle mandano avanti esploratrici che non sguainano il ferro se non è necessario. Un ladro kaldorei è fatto della stessa stoffa, ammettono gli anziani, anche se lo dicono con un sospiro.",
		"Le esploratrici delle Sentinelle e i ladri kaldorei imparano le stesse lezioni: dove mettere il piede, quanto aspettare. La differenza è a chi rispondono.",
	},
	["cls.rogue.muse.w29.kaldorei.003"] = {
		"Gli anziani kaldorei ricordano la Guerra degli Antichi come il raccolto della stagione scorsa. I rancori conservati per diecimila anni sono un filone ricco per chi, nel mio mestiere, sa a chi chiedere.",
		"In un popolo che non dimentica niente, l'abilità migliore di un ladro è essere l'unico dettaglio che nessuno si è preso la briga di ricordare.",
	},
	["cls.rogue.muse.w29.kaldorei.004"] = {
		"Dopo Hyjal i kaldorei invecchiano come tutti. La prudenza di un ladro, un tempo, si misurava in secoli. Ora ogni rischio si conta in anni comuni, e io li conto.",
		"La pazienza è facile quando l'attesa non ha fine. La mia gente ha perso quella facilità sul Monte Hyjal, e un ladro kaldorei la rimpiange in ogni lunga posta a un bersaglio.",
		"Gli anziani parlano ancora di secoli come gli altri parlano di stagioni. Dopo Hyjal ho dovuto imparare a parlare di anni.",
	},
	["cls.rogue.muse.w29.kaldorei.005"] = {
		"piega un lungo orecchio all'indietro contro i capelli e lo tiene lì un momento, perché la punta non s'impigli in niente: un'abitudine che può servire solo a un kaldorei.",
		"lascia abbassare e rilassare le punte di entrambe le lunghe orecchie, il che, per un kaldorei, è quanto di più simile a un sospiro.",
	},
	["cls.rogue.muse.w29.kaldorei.006"] = {
		"Elune osserva senza giudicare, insegnano le sacerdotesse. Spero sia vero. Un kaldorei del mio mestiere le dà moltissimo da osservare.",
		"Non chiedo alla dea di benedire il mio lavoro. Le chiedo solo di guardare con benevolenza chi resta in piedi quando è finito.",
		"La luce di Elune cade sugli onesti e sui furbi allo stesso modo. È la parte dell'insegnamento che preferisco.",
	},
	["cls.rogue.muse.w29.kaldorei.007"] = {
		"Le corti degli Highborne di Azshara vivevano di sussurri, veleni e bugie sorridenti, dicono le cronache. Quando gli anziani guardano storto un ladro kaldorei, sospetto che sia quel ricordo che guardano storto.",
		"Il mio mestiere ha una cattiva genealogia tra i kaldorei. Diecimila anni fa serviva una regina che ha annegato il mondo. È un'ombra lunga sotto cui lavorare.",
	},
	["cls.rogue.muse.w29.kaldorei.008"] = {
		"Pazienza? Sono kaldorei. L'attesa, da noi, è un mestiere di famiglia.",
		"Sbrigati pure, se vuoi. I kaldorei non si sbrigano.",
	},
	["cls.rogue.muse.w29.kaldorei.009"] = {
		"Un corpo kaldorei si scansa dal pericolo un attimo prima degli altri; i maestri dicono che è nella razza. Non discuto. Cerco solo di non contarci troppo.",
		"C'è una prontezza innata nella mia gente, un sussulto che arriva un attimo prima. Mi ha {g:salvato|salvata} più di una volta, e non ha mai chiesto un grazie.",
	},
	["cls.rogue.muse.w29.kaldorei.010"] = {
		"traccia nell'aria una piccola mezzaluna con la punta di un dito, rapida e privata, un gesto che un estraneo scambierebbe per quello di scacciare una mosca.",
		"mormora qualche parola in darnassiano, troppo piano perché arrivi lontano, e le spalle si sciolgono un poco.",
	},
	["cls.rogue.muse.w29.kaldorei.011"] = {
		"Darnassus è giovane, per i tempi dei kaldorei, e non ha ancora imparato dove tenere i suoi segreti. Per uno del mio mestiere, una città nuova è come un giardino appena rastrellato: si vede ogni impronta.",
		"Una città fatta crescere invece che costruita non ha cantine, né fogne, né scale di servizio dimenticate. Darnassus è un posto difficile per un ladro, e lo dico con rispetto.",
		"Darnassus ha il sonno leggero e ricorda tutto. Due qualità che preferisco trovare in un alleato piuttosto che in un bersaglio.",
	},
	["cls.rogue.muse.w29.kaldorei.012"] = {
		"Le Watchers hanno custodito i prigionieri kaldorei nei Barrow Deeps per millenni, raccontano le storie. Un ladro kaldorei sente quei racconti e impara cosa fanno cacciatrici pazienti e silenziose a chi scappa.",
		"La mia gente aveva un tempo un ordine il cui intero mestiere era dare la caccia a chi fugge. Ci penso ogni volta che sono {g:tentato|tentata} di credere che nessuno mi stia cercando.",
	},
	["cls.rogue.muse.w29.kaldorei.013"] = {
		"Nascondersi è più difficile quando si supera in altezza quasi ogni porta. I ladri gnomi non sanno quanto sono fortunati.",
		"Le gambe lunghe sono meravigliose per andarsene. Un po' meno per accucciarsi dietro un barile.",
		"Essere alti in questo mestiere è come essere rumorosi in biblioteca. Si può, ma tutti notano lo sforzo.",
	},
	["cls.rogue.muse.w29.kaldorei.014"] = {
		"ripiega le lunghe membra kaldorei in un accovacciarsi lento e snodato, come un airone che si posa, e resta così senza un tremito.",
		"si abbassa sui talloni, gomiti sulle ginocchia, l'alta figura kaldorei ripiegata chissà come fino a farsi abbastanza piccola da passare inosservata.",
	},
	["cls.rogue.muse.w29.kaldorei.015"] = {
		"I taglialegna orchi di Ashenvale non sentono un kaldorei finché non è troppo tardi, dicono le Sentinelle. Io preferirei che non sentissero proprio niente e trovassero le loro asce misteriosamente smussate.",
		"Il sabotaggio è la cosa più gentile che so fare per una foresta. Un'ascia col ferro allentato, una sega sparita. Niente sangue, e gli alberi restano in piedi.",
	},
	["cls.rogue.muse.w29.kaldorei.016"] = {
		"Per la mia gente il silenzio non è un'abilità. È buona educazione.",
		"Tra i kaldorei pestare i piedi è da cafoni. Mi hanno solo insegnato come si sta al mondo.",
	},
	["cls.rogue.muse.w29.kaldorei.017"] = {
		"Ogni kaldorei porta con sé la lezione del Pozzo dell'Eternità: il potere desiderato troppo ti annega. I miei desideri li tengo piccoli, e facili da portare.",
		"Gli Highborne vollero tutto e il mare se lo prese. Un ladro che prende solo quello che sta in una tasca è, a modo suo, il kaldorei più umile che ci sia.",
	},
	["cls.rogue.muse.w29.kaldorei.018"] = {
		"passa il pollice sulle cuciture di un paio di morbidi stivali darnassiani, approva il lavoro con un cenno e stringe bene i lacci.",
		"flette un piede dentro un morbido stivale darnassiano, saggiando la cedevolezza della suola come farebbe un'esploratrice delle Sentinelle prima di un lungo pattugliamento.",
	},
	["cls.rogue.muse.w29.kaldorei.019"] = {
		"Agli umani il mio silenzio sembra sospetto. Tra i kaldorei è del tutto normale. Strana cosa, sembrare un furfante soprattutto per le buone maniere.",
		"A Darnassus un kaldorei silenzioso è solo una persona ben educata; a Stormwind lo stesso silenzio mi porta dietro le guardie.",
	},
	["cls.rogue.muse.w29.kaldorei.020"] = {
		"L'erboristeria kaldorei conosce cento piante gentili e qualcuna crudele. I miei veleni vengono dal secondo elenco, e tengo a mente il primo come una specie di scusa.",
		"Ogni veleno che preparo è nato come una pianta che qualche druido saprebbe chiamare per nome. Cerco di non pensare a cosa mi direbbero al riguardo.",
	},
	["cls.rogue.muse.w29.kaldorei.021"] = {
		"Tyrande guida sia le Sentinelle sia il tempio. Un ladro kaldorei vive in una terra governata da una sacerdotessa generale: conviene esserle utile, e non intralciarla mai.",
		"Le Sentinelle hanno memoria lunga e occhi acuti. Se voglio continuare a lavorare tra la mia gente, faccio in modo che niente di quello che faccio arrivi alle orecchie di Tyrande.",
	},
	["cls.rogue.muse.w29.kaldorei.022"] = {
		"tira fuori dalla tasca una piccola foglia, pressata e secca da tempo, ne osserva un momento le venature e la rimette via con cura.",
		"liscia tra due dita una foglia pressata, un ricordo di Teldrassil a quanto pare, e la rinfila in una tasca.",
	},
	["cls.rogue.muse.w29.kaldorei.023"] = {
		"lascia vibrare in gola una sola nota bassa e senza parole, l'inizio di una melodia darnassiana, e la spegne prima che possa diventare una canzone.",
		"accenna due note di un'aria kaldorei, così piano che appena increspano il silenzio, e lascia il resto non cantato.",
	},
	["cls.rogue.muse.w29.knack.001"] = {
		"Chi scala vuole i calli, chi ruba vuole polpastrelli morbidi. Io i palmi li tengo duri e le punte le limo, e tutti e due i mestieri brontolano con me.",
		"Un polpastrello ruvido non sente un bordo sottile. Così i calli, ogni tanto, se ne vanno contro una pietra liscia, e le mani restano mezze da scalatore e mezze da ladro.",
	},
	["cls.rogue.muse.w29.knack.002"] = {
		"estrae una scheggia dalla punta di un dito con l'estremità di un coltello, paziente, la lingua stretta tra i denti.",
		"aggrotta la fronte davanti a una scheggia piantata sotto un'unghia e la convince a uscire con la punta di un coltellino, poco per volta.",
	},
	["cls.rogue.muse.w29.knack.003"] = {
		"Fasciarsi con una mano sola, l'altro capo stretto tra i denti, è un'abilità che nessun istruttore insegna e che chiunque faccia questo mestiere impara, prima o poi.",
		"Una mano, i denti e una striscia di lino. Non è elegante, ma il nodo tiene, e nessuno ha dovuto guardarmi.",
		"Nessuno fa una fasciatura ordinata sul proprio braccio buono. Coi nodi bitorzoluti ho fatto pace.",
	},
	["cls.rogue.muse.w29.knack.004"] = {
		"Arrotolo le bende ben strette e le lego ciascuna con un filo, così ne posso sfilare una senza disfare tutto il resto.",
		"Bende sistemate nell'ordine in cui serviranno: le strisce piccole sopra, quelle lunghe sotto, per i giorni a cui preferisco non pensare.",
	},
	["cls.rogue.muse.w29.knack.005"] = {
		"strappa una camicia consunta in strisce ordinate, le arrotola strette una per una e le mette via per il prossimo brutto momento.",
		"taglia il lino in strisce con gesti attenti e regolari, contandole man mano che si accumulano.",
	},
	["cls.rogue.muse.w29.knack.006"] = {
		"Una pozione serve solo se l'una o l'altra mano ci arriva senza guardare. Le mie stanno sul davanti della cintura, tappate due volte.",
		"Il posto peggiore per una pozione è il fondo dello zaino. L'hanno imparato le mie ginocchia, a terra a frugare mentre le cose andavano male.",
	},
	["cls.rogue.muse.w29.knack.007"] = {
		"Una benda chiede immobilità e un po' di tempo. Una pozione chiede solo monete. Preferisco la benda, e tengo la pozione per quando la benda sarebbe uno scherzo.",
		"Il lino costa poco ed è lento. Le pozioni sono rapide e care. Tutta la mia vita è scegliere tra economico e rapido.",
	},
	["cls.rogue.muse.w29.knack.008"] = {
		"Tieni, tu. È tutto quello che chiedo a un nodo.",
		"Stretto abbastanza. Non discutere.",
		"Ecco. E adesso resta dove sei, nodo.",
	},
	["cls.rogue.muse.w29.knack.009"] = {
		"Il buon cuoio si adatta come una seconda pelle. Quello nuovo è uno sconosciuto educato: ci vogliono un po' di arrampicate prima che smetta di opporsi alle spalle.",
		"Un farsetto si doma prima ai gomiti e alle spalle. Fino ad allora ogni allungo sembra una richiesta di permesso.",
	},
	["cls.rogue.muse.w29.knack.010"] = {
		"La maglia di ferro fermerebbe qualche taglio in più. Ma tintinnerebbe come un sacco di cucchiai a ogni accosciata e mi inchioderebbe a terra come un mantello bagnato.",
		"Il cuoio ogni tanto lascia passare un colpo. In cambio mi lascia piegare in due, arrampicarmi, rotolare e andarmene. Non ho mai rimpianto lo scambio.",
		"La maglia è una giubba fatta di campanellini. Il cuoio, con tutti i suoi difetti, non ha mai suonato nemmeno una volta.",
	},
	["cls.rogue.muse.w29.knack.011"] = {
		"cuce una toppa nuova sul ginocchio consumato delle gambiere, tirando l'ago con lo strattone di chi lavora il cuoio.",
		"passa il pollice su un ginocchio diventato sottile e lucido a forza di inginocchiarsi, e scuote la testa con affetto.",
	},
	["cls.rogue.muse.w29.knack.012"] = {
		"I miei guanti sono così sottili da sentire la zigrinatura di una moneta. Più spessi mi salverebbero le nocche e toglierebbero alle dita il loro buon senso.",
		"I guanti sono un compromesso tra la mano che scala e la mano che sente. I miei pendono verso il sentire, e le nocche pagano.",
	},
	["cls.rogue.muse.w29.knack.013"] = {
		"Qualche giuntura scrocchia sempre: un pollice, un polso, la mascella. Quella di turno la piego piano quando intorno tutto è fermo.",
		"C'è sempre un cardine in me che avrebbe bisogno d'olio. Non posso oliarlo, così lo muovo con cautela e fingo che sia di qualcun altro.",
	},
	["cls.rogue.muse.w29.knack.014"] = {
		"Fasciata, sgridata, rimessa al lavoro. È tutto quello che una storta ottiene da me.",
		"Le storte non hanno riposo. Hanno una cinghia di cuoio e una parola severa.",
	},
	["cls.rogue.muse.w29.knack.015"] = {
		"Le vecchie ferite adesso hanno le loro opinioni. Una protesta quando l'accosciata dura troppo, un'altra quando allungo il braccio verso l'alto. Ormai le riconosco per nome, come i clienti fissi di una taverna.",
		"Ogni vecchio dolore ha il suo momento per lamentarsi. Non ci discuto più; mi organizzo intorno a loro.",
	},
	["cls.rogue.muse.w29.knack.016"] = {
		"I polpastrelli leggono più degli occhi: la venatura del legno, la trama di una stoffa, il punto in cui una cucitura è più debole delle altre.",
		"Gli occhi si lasciano ingannare dalla vernice. Le dita distinguono il ruvido dal liscio, l'umido dall'asciutto, il vero dal quasi.",
	},
	["cls.rogue.muse.w29.knack.017"] = {
		"fa un nodo a un pezzo di corda usando una mano sola, lo scioglie e lo rifà, più in fretta.",
		"si esercita con i nodi usando solo la sinistra, aggrotta la fronte quando uno viene storto, e ricomincia.",
	},
	["cls.rogue.muse.w29.knack.018"] = {
		"Faccio sbrigare le faccende alla mano meno brava: fibbie, lacci, l'acciarino. Me ne vuole per questo, e ogni volta diventa un po' più furba.",
		"Una mano che sa fare solo metà del lavoro è mezza mano. Così quella debole si esercita, controvoglia, finché diventa soltanto l'altra.",
	},
	["cls.rogue.muse.w29.knack.019"] = {
		"Metà di questo mestiere si fa in ginocchio, e alle ginocchia nessuno ha chiesto il parere. Le imbottisco di cuoio e chiedo loro scusa, dentro di me.",
		"Inginocchiarsi sulla pietra è una tassa lenta. Le ginocchia la pagano senza una parola, e si ricordano ogni moneta.",
		"Se le ginocchia potessero parlare, chiederebbero un altro mestiere. Per fortuna si limitano a scricchiolare.",
	},
	["cls.rogue.muse.w29.knack.020"] = {
		"L'accosciata è gentile con chi si nasconde e crudele con la parte bassa della schiena. Quando finalmente mi raddrizzo, da laggiù arriva un messaggio breve e scortese.",
		"Stare accucciati è un prestito acceso sulla parte bassa della schiena. La schiena riscuote sempre, di solito proprio quando provo a darmi un contegno.",
	},
	["cls.rogue.muse.w29.knack.021"] = {
		"massaggia il palmo di una mano col pollice dell'altra, lavorando piano verso ogni polpastrello.",
		"affonda il pollice alla base della mano e scioglie la rigidità con piccoli cerchi.",
	},
	["cls.rogue.muse.w29.knack.022"] = {
		"Le escoriazioni sono gli spiccioli del mestiere. Un gomito sbucciato, una nocca scorticata: ho smesso di contarle come ho smesso di contare le monete di rame.",
		"Non passa giorno senza un graffio da qualche parte. Il corpo è diventato una mappa di ogni muro ruvido e di ogni asse sconnessa.",
		"Una nocca sbucciata, uno stinco grattato, un taglietto sul pollice. Nessuno merita una benda, e tutti bruciano.",
	},
	["cls.rogue.muse.w29.knack.023"] = {
		"I lividi passano per i loro colori come la frutta su uno scaffale: viola, poi verde, poi un giallo malaticcio, poi niente. Le mie tibie tengono un calendario migliore del mio.",
		"I lividi fioriscono sugli stinchi e se ne vanno quando pare a loro. Ho smesso di chiedermi da dove venga ciascuno; la risposta è sempre qualcosa di duro.",
	},
	["cls.rogue.muse.w29.knack.024"] = {
		"si fascia il polso con una striscia di cuoio morbido, avvolgendola in una spirale stretta ed esperta.",
		"avvolge una cinghia attorno a un polso per sostegno, e prova la tenuta piegando la mano avanti e indietro.",
	},
	["cls.rogue.muse.w29.knack.025"] = {
		"Dopo una lunga immobilità il corpo si rifà a scatti: un polpaccio che salta, una palpebra che sfarfalla, un dito che tamburella per conto suo.",
		"Dopo abbastanza tempo da fermi, il corpo comincia una piccola ribellione. Lo lascio sussultare un istante, poi lo richiamo all'ordine.",
	},
	["cls.rogue.muse.w29.knack.026"] = {
		"Dopo una lunga sospensione da una cornice, le dita restano piegate, come se si tenessero ancora. Devo aprirle con l'altra mano e ricordare loro che adesso c'è il pavimento.",
		"Le dita che hanno tenuto troppo a lungo una cornice si scordano come si molla. Le apro come cardini duri e spiego loro che l'arrampicata è finita.",
	},
	["cls.rogue.muse.w29.knack.027"] = {
		"Gli attrezzi si oliano, le cinghie si rammendano. Il corpo vorrebbe le stesse cure, ne riceve meno, e tiene la contabilità con precisione.",
		"Di tutti gli attrezzi che porto, il corpo è l'unico che non posso ricomprare al mercato. Così lo allungo, lo fascio, lo faccio riposare, e mette il broncio lo stesso.",
	},
	["cls.rogue.muse.w29.knack.028"] = {
		"Anni di questa vita, e le mani sono rimaste svelte mentre il resto si faceva delle opinioni. Mi sta bene. Sono le mani a portare a casa la paga.",
		"Dopo tutto questo tempo le dita sono veloci come sempre. Sono le spalle a volermi parlare prima di ogni arrampicata.",
	},
	["cls.rogue.muse.w29.knack.029"] = {
		"Solo un graffio. Soprattutto al cuoio.",
		"Appena un taglietto. Il peggio se l'è preso il farsetto.",
	},
	["cls.rogue.muse.w29.knack.030"] = {
		"Ricucio una cucitura aperta del farsetto con punti più ordinati di quelli che un guaritore metterebbe a me. Il cuoio, almeno, sta fermo.",
		"Ago, filo cerato, uno strappo lungo la cucitura della spalla. Rammendare il cuoio riposa. Rammendare la pelle è lo stesso lavoro, solo più rumoroso.",
	},
	["cls.rogue.muse.w29.knack.031"] = {
		"gira una mano per esaminare un graffio fresco sulle nocche, decide che non è niente e se ne dimentica.",
		"osserva un taglio superficiale sull'avambraccio con la calma di chi legge una ricevuta, poi riabbassa la manica.",
	},
	["cls.rogue.muse.w29.knack.032"] = {
		"La stoffa è più silenziosa. Il cuoio perdona un graffio. Vorrei un farsetto che fosse tutte e due le cose e non pesasse niente, e come me chiunque faccia questo mestiere.",
		"C'è chi porta stoffa perché fruscia meno, chi cuoio per i gomiti. Io porto quello che mi lascia piegare in due e restare comunque presentabile.",
	},
	["cls.rogue.muse.w29.knack.033"] = {
		"I miei bracciali di cuoio sono graffiati secondo un disegno che so leggere solo io: ogni muro contro cui ho fatto leva, ogni cornice da cui ho penzolato, ogni pavimento su cui ho strisciato.",
		"Bracciali graffiati, ginocchia consunte, gomiti lucidi. Il cuoio tiene un diario, e non mente mai sulle strade che ho fatto.",
	},
	["cls.rogue.muse.w29.knack.034"] = {
		"allunga goffamente una mano oltre la spalla per massaggiare un nodo testardo, non ci riesce, e si accontenta di ruotare il braccio in lenti cerchi.",
		"affonda le nocche di una mano nel muscolo rigido alla base del collo, con una smorfia, finché non cede.",
	},
	["cls.rogue.muse.w29.knack.035"] = {
		"So infilare un ago al tatto, a occhi chiusi. Nessuno me l'ha mai chiesto, ma impedisce alle dita di impigrirsi.",
		"Piccole abilità inutili: infilare un ago alla cieca, raccogliere un granello di sale, tenere uno spillo in equilibrio su un'unghia. Le dita hanno bisogno di giochi, o si intorpidiscono.",
	},
	["cls.rogue.muse.w29.knack.036"] = {
		"I graffi sono gratis, i tagli costano lino, il resto costa argento. Cerco di farmi male a buon mercato.",
		"Ogni ferita ha il suo prezzo. Io compro nel reparto economico.",
		"Lino per le piccole. Argento per le altre. Meglio restare sulle piccole.",
	},
	["cls.rogue.muse.w29.knack.037"] = {
		"si torce da un lato e dall'altro per provare come si muove il farsetto, e allenta di un buco un laccio sul costato.",
		"solleva entrambe le braccia sopra la testa, poi le incrocia, ascoltando il cuoio che si assesta sulle spalle.",
	},
	["cls.rogue.muse.w29.knack.038"] = {
		"La rigidità è il modo in cui il corpo mi chiede dove credo di andare. Rispondo piano, una giuntura dopo l'altra, finché non mi lascia passare.",
		"Le articolazioni rigide non rifiutano: mercanteggiano. Un po' di sfregamento, un po' di pazienza, e cedono, brontolando.",
	},
	["cls.rogue.muse.w29.knack.039"] = {
		"Dita gelate, dita goffe. Tra un lavoro e l'altro le tengo sotto le ascelle, come un avaro tiene strette le sue monete.",
		"Le dita intorpidite non sentono niente. Prima di qualsiasi cosa delicata le sfrego tra loro finché non tornano a pizzicare.",
	},
	["cls.rogue.muse.w29.knack.040"] = {
		"Calma, dita. Non c'è niente da dimostrare.",
		"Fate le brave, mani. Non adesso.",
	},
	["cls.rogue.muse.w29.knack.041"] = {
		"C'è chi giura sugli elisir che rendono le mani più svelte. Per un po' le dita sembrano di un altro, e non è quello che voglio dalle dita.",
		"Un elisir per le mani agili funziona, più o meno. Ma mi lascia la sensazione di averle prese in prestito da uno sconosciuto, e io preferisco le mie.",
	},
	["cls.rogue.muse.w29.knack.042"] = {
		"chiude con un nodo la benda attorno all'avambraccio, stringe il pugno, lo riapre e annuisce: stretta, ma non troppo.",
		"finisce di fasciare un taglio sul palmo e lo prova sull'elsa alla cintura, chiudendo e aprendo la mano due volte.",
	},
	["cls.rogue.muse.w29.knack.043"] = {
		"Piegati dentro una cassa abbastanza a lungo, si scopre esattamente quante giunture si possiedono. Più del necessario, e tutte parlano.",
		"Gli spazi stretti sono un censimento del corpo. Ogni giuntura viene contata, e ognuna presenta un reclamo.",
	},
	["cls.rogue.muse.w29.knack.044"] = {
		"Tutte e dieci le dita. Buon inizio.",
		"Dieci dita, due ginocchia, nessuna lamentela. Be', poche.",
	},
	["cls.rogue.muse.w29.knack.045"] = {
		"Tengo un barattolino di grasso per le nocche screpolate. La pelle spaccata s'impiglia nella stoffa, e una mano che s'impiglia è una mano che si fa notare.",
		"Le mani secche e screpolate raschiano contro i tessuti. Un dito di sego spalmato bene, e scivolano sulla lana come se non ci fossero mai state.",
	},
	["cls.rogue.muse.w29.knack.046"] = {
		"Una vescica sul tallone cambia il modo in cui cammino, e il modo in cui cammino è metà di quello che sono, in questo mestiere. Così le vesciche si bucano, si fasciano e si prendono sul serio.",
		"Le vesciche sono piccole, e riscrivono ogni passo. Le tratto come una voce di guardie in arrivo: presto, e come si deve.",
	},
	["cls.rogue.muse.w29.limber.001"] = {
		"Alzarsi da terra senza un rumore è più difficile di qualsiasi arrampicata. Ginocchia, anche, una mano piatta a terra, e nessuna giuntura ha il permesso di scricchiolare.",
		"Accovacciarsi lo sanno fare tutti. Rialzarsi in silenzio, con ogni articolazione che vorrebbe dire la sua, è lì che serve l'esercizio.",
		"Per inginocchiarsi basta un attimo. Per rialzarsi senza un grugnito né uno scricchiolio ci vuole un mucchio di esercizio, e ci sto ancora lavorando.",
	},
	["cls.rogue.muse.w29.limber.002"] = {
		"scende in un'accosciata bassa e risale senza aiutarsi con le mani, adagio, come per controllare che le ginocchia siano ancora d'accordo.",
		"si lascia cadere sui talloni e torna su, tre volte, ogni volta più lentamente, senza mai poggiare le mani.",
	},
	["cls.rogue.muse.w29.limber.003"] = {
		"Si atterra sull'avampiede e si lasciano piegare le ginocchia come un cardine. Il terreno deve accorgersi di me solo quando sono già altrove.",
		"Un salto sono due problemi: lo slancio e l'atterraggio. Lo slancio è facile. È all'atterraggio che le ginocchia si guadagnano la paga.",
		"Ginocchia morbide, avampiede, e lasciare che l'atterraggio risalga per le gambe come un'alzata di spalle.",
	},
	["cls.rogue.muse.w29.limber.004"] = {
		"La prontezza si esaurisce in poche mosse e torna piano mentre resto lì con l'aria di chi non ha fretta. Ho imparato a far sembrare l'attesa una scelta.",
		"Tre mosse svelte e le gambe sono vuote. Qualche conto dopo sono di nuovo piene. Il trucco è non far vedere mai il buco in mezzo.",
		"La velocità non è un pozzo, è una tazza. La vuoti in fretta, aspetti che si riempia, e intanto hai l'aria annoiata.",
	},
	["cls.rogue.muse.w29.limber.005"] = {
		"Nemmeno uno scricchiolio, ginocchia. Dico sul serio.",
		"Reggete, caviglie. Solo per un'altra arrampicata.",
		"Piano, schiena. Piano.",
	},
	["cls.rogue.muse.w29.limber.006"] = {
		"Salendo, le mani trovano tutto. Scendendo, tocca ai piedi cercare alla cieca, e i piedi sono pessimi a indovinare.",
		"In ogni arrampicata la salita è la metà facile. In discesa tasto gli appigli con la punta del piede e mi fido della calce di uno sconosciuto.",
	},
	["cls.rogue.muse.w29.limber.007"] = {
		"allaccia uno stivale restando in piedi sull'altro, senza fretta, e non vacilla nemmeno una volta.",
		"si regge su una gamba sola per stringere la fibbia di uno stivale, il ginocchio sollevato fermo come una mensola.",
	},
	["cls.rogue.muse.w29.limber.008"] = {
		"Se passa la testa, il resto si può convincere. Le spalle si mettono di sbieco, i fianchi seguono, e l'orgoglio aspetta fuori.",
		"Le fessure strette sono una questione di ordine: la testa, una spalla, poi l'altra, poi un gran dimenarsi che nessuno dovrebbe mai vedere.",
	},
	["cls.rogue.muse.w29.limber.009"] = {
		"Correre lo sanno fare tutti. Fermarsi di colpo su un fondo che scivola, senza strisciare, è quello che le gambe devono imparare.",
		"La velocità costa poco. Quello che costa è fermarsi in un passo, senza che niente scivoli e niente strusci.",
		"Più è veloce la corsa, più costa la frenata. Metà del mio esercizio la spendo sull'ultimo passo.",
	},
	["cls.rogue.muse.w29.limber.010"] = {
		"gira sull'avampiede per un mezzo cerchio pieno e termina il giro senza strusciare la suola.",
		"ruota sul posto con tanta pulizia che la polvere sotto lo stivale quasi non si sposta.",
	},
	["cls.rogue.muse.w29.limber.011"] = {
		"Le gambe non si fidano ancora di me. A ogni salto aspettano mezzo istante per capire se faccio sul serio.",
		"Il corpo non ha ancora raggiunto il mestiere. Io so dove mettere i piedi; i piedi ci stanno ancora pensando.",
	},
	["cls.rogue.muse.w29.limber.012"] = {
		"Migliaia di accosciate, e le ginocchia hanno un parere su ciascuna. Si piegano ancora. Si lamentano solo con più dettagli.",
		"Le ginocchia ricordano ogni tetto e ogni fosso. Il lavoro lo fanno ancora; tengono solo un elenco più lungo di rimostranze.",
	},
	["cls.rogue.muse.w29.limber.013"] = {
		"So fare la ruota. In tutto il mestiere non mi è servita mai, nemmeno una volta.",
		"Sì, so camminare sulle mani. No, non è mai servito a niente.",
	},
	["cls.rogue.muse.w29.limber.014"] = {
		"Dammi uno steccato e lo percorro in cima invece del sentiero accanto. Non per farmi vedere. L'equilibrio, se non lo nutri, va a male.",
		"Una trave stretta chiama i miei piedi come la porta di una cucina chiama un randagio. Ci cammino sopra ogni volta, perché l'equilibrio arrugginisce.",
	},
	["cls.rogue.muse.w29.limber.015"] = {
		"srotola la schiena una vertebra dopo l'altra, come chi impila monete, finché la schiena è del tutto diritta.",
		"si raddrizza piano da una posizione curva, vertebra dopo vertebra, e la testa arriva per ultima.",
	},
	["cls.rogue.muse.w29.limber.016"] = {
		"Restare appesi per le dita è una faccenda di conti. Dieci dita oneste comprano un po' di tempo. Nove ne comprano meno. Con otto, farei bene ad aver già trovato l'appiglio successivo.",
		"Polpastrelli su una sporgenza: do loro un numero e lo rispetto. Quando il numero finisce, farei meglio a trovarmi dove c'è un pavimento.",
		"A una cornice non importa quanto coraggio ho. Le importa quanto durano le mie dita, e quel numero farei bene a saperlo prima di appendermi.",
	},
	["cls.rogue.muse.w29.limber.017"] = {
		"In discesa le gambe cercano di correre avanti senza di me. Passi corti, ginocchia morbide, e mai fidarsi delle promesse della ghiaia.",
		"Correndo giù per un pendio, il corpo vuole cadere e chiamarla velocità. Tengo i passi piccoli e le ginocchia sciolte, e lo lascio credere di comandare.",
	},
	["cls.rogue.muse.w29.limber.018"] = {
		"si appoggia al sostegno più vicino con l'aria di chi ha tutto il tempo del mondo, il peso su un tallone, l'altro piede già pronto.",
		"poggia una spalla contro un palo, un ritratto dell'ozio, ma le ginocchia non sono mai del tutto tese.",
	},
	["cls.rogue.muse.w29.limber.019"] = {
		"Tutto ciò che è silenzioso comincia dai fianchi. Fianchi rigidi vogliono dire passi corti, e i passi corti fanno rumore. Così i fianchi li allungo ogni volta che posso.",
		"La gente pensa che siano i piedi. Sono le anche. Anche sciolte, passi lunghi e morbidi; anche rigide, e cammino come una sedia trascinata.",
	},
	["cls.rogue.muse.w29.limber.020"] = {
		"I piedi conoscono passi che la testa ha scordato di aver imparato. Strada facendo, il corpo ha cominciato a prendere appunti per conto suo.",
		"Metà di quello che so fare non lo so spiegare. Il corpo ha imparato e la lezione se l'è tenuta per sé.",
	},
	["cls.rogue.muse.w29.limber.021"] = {
		"prova un salto da fermo, atterra morbidamente, e lo ripete altre due volte senza alcun motivo visibile.",
		"saltella leggero da un piede all'altro, poi scatta in alto da fermo e ricade senza strusciare.",
	},
	["cls.rogue.muse.w29.limber.022"] = {
		"Una corda è una scala a pioli che vuole girare. La blocchi tra i piedi, lasci sollevare le gambe, e le braccia le tieni per l'ultimo tratto.",
		"Sulla corda le braccia cedono molto prima delle gambe. Chi sale di spalle lo scopre a metà strada.",
	},
	["cls.rogue.muse.w29.limber.023"] = {
		"Prima ci si allunga. Poi si rimpiange meno.",
		"Un attimo per sciogliersi risparmia una settimana a zoppicare.",
	},
	["cls.rogue.muse.w29.limber.024"] = {
		"I gomiti sono la cosa più goffa che possiedo. Trovano ogni stipite, ogni mensola, ogni vaso su ogni mensola.",
		"Gomiti stretti al corpo. Metà del baccano di questo mestiere viene da gomiti che vanno a spasso per conto loro.",
	},
	["cls.rogue.muse.w29.limber.025"] = {
		"disegna lenti cerchi con una caviglia, poi con l'altra, come se scrivesse lettere con la punta del piede.",
		"si siede e fa ruotare piano ogni caviglia, aggrottando appena la fronte per quella che scricchiola.",
	},
	["cls.rogue.muse.w29.limber.026"] = {
		"Prima di ogni salto nel vuoto lo misuro in altezze mie. Una è niente. Due, e le ginocchia chiedono di parlarmi. Tre, e mi cerco un'altra via per scendere.",
		"Ogni salto verso il basso si paga in ginocchia. Ho imparato a leggere il prezzo prima di saltare, non dopo, quando arriva il conto.",
		"Saltare giù è gratis. L'atterraggio si paga in ginocchia, e le ginocchia non fanno credito.",
	},
	["cls.rogue.muse.w29.limber.027"] = {
		"Dopo uno scatto violento i polmoni lavorano come il mantice di una forgia, e mi costringo a respirare dal naso perché nessuno senta che sto pagando il conto.",
		"Le gambe si ricaricano prima dei polmoni. Resto immobile, bocca chiusa, e lascio tornare il fiato senza dirlo a nessuno.",
	},
	["cls.rogue.muse.w29.limber.028"] = {
		"Nessuno mi paga per stare in forma. Ma un ginocchio che cede su una cornice costa più di qualsiasi istruttore, così faccio gli esercizi noiosi e brontolo.",
		"Stare in forma, in questo mestiere, è soprattutto noia: le stesse piegate sulle gambe, gli stessi allungamenti lenti, lo stesso restare appesi a una trave finché le dita protestano.",
	},
	["cls.rogue.muse.w29.limber.029"] = {
		"si abbassa a terra per una breve serie di piegamenti sulle punte delle dita, poi si rialza con l'aria di chi era altrove.",
		"esegue qualche piegamento lento sui polpastrelli aperti, senza fretta, e si rialza spolverandosi i palmi.",
	},
	["cls.rogue.muse.w29.limber.030"] = {
		"Un corpo piccolo si nasconde meglio; uno lungo arriva più lontano. Qualunque forma mi sia toccata, il mestiere trova il modo di usarla e il modo di lamentarsene.",
		"Ogni corporatura ha le sue fessure dove infilarsi e le sue cornici fuori portata. Ho smesso di desiderare un'altra forma e ho imparato quella che ho.",
	},
	["cls.rogue.muse.w29.limber.031"] = {
		"So attraversare una stanza camminando all'indietro senza guardare. Strana cosa di cui vantarsi, e me ne vanto moltissimo.",
		"Indietreggiare senza un'occhiata alle spalle richiede pratica: il tallone tasta, le dita decidono, gli occhi restano dove servono.",
	},
	["cls.rogue.muse.w29.limber.032"] = {
		"C'è un momento, subito dopo uno scatto, in cui le gambe sono vuote e tutto dipende dal fatto che nessuno se ne accorga. Ho preso a volergli bene come si vuol bene a un dente cariato.",
		"La prontezza torna sempre. Mai quando la voglio, sempre qualche conto dopo, come un amico inaffidabile ma onesto.",
	},
	["cls.rogue.muse.w29.limber.033"] = {
		"Su, e con garbo.",
		"Piedi, non tradite. Mani, non mollate.",
	},
	["cls.rogue.muse.w29.limber.034"] = {
		"si strofina un pizzico di polvere tra i palmi per abitudine, come fa chi si arrampica, poi sembra accorgersi che non c'è niente da scalare.",
		"si asciuga i palmi sui calzoni, vizio da scalatore, anche se in quel momento non c'è proprio niente da scalare.",
	},
	["cls.rogue.muse.w29.limber.035"] = {
		"Strisciare è un'arte che nessuno ammira. Pancia bassa, gomiti che remano, e intanto si spera che non entri nessuno.",
		"Sotto un carro, sotto un tavolo, sotto uno steccato: il corpo impara a farsi piatto come una lettera infilata sotto la porta.",
	},
	["cls.rogue.muse.w29.limber.036"] = {
		"Quando corro davvero, a rotta di collo, dura poco e consuma tutto. Dopo, le gambe sembrano prese in prestito, e chi le ha prestate le rivuole.",
		"Uno scatto vero, di quelli che sbavano il mondo ai bordi, è un prestito breve. Le gambe lo restituiscono piano, con gli interessi.",
	},
	["cls.rogue.muse.w29.limber.037"] = {
		"È negli avambracci che finisce un'arrampicata. Le dita andrebbero avanti per sempre; è la carne dietro di loro a cedere per prima.",
		"Ho gli avambracci sempre un po' più tesi di quanto vorrei. Reggono tutto il resto: me su una cornice, me sotto un architrave, me su una corda.",
	},
	["cls.rogue.muse.w29.limber.038"] = {
		"si siede a gambe incrociate, la schiena dritta, e resta così, imperturbabile, ben oltre il punto in cui la maggior parte delle ginocchia avrebbe sporto reclamo.",
		"siede sui talloni come chi aspetta per mestiere, e pare a proprio agio quanto chiunque su un cuscino.",
	},
	["cls.rogue.muse.w29.limber.039"] = {
		"Scatto, scatto, scatto, poi una piccola pausa in cui fingo di studiarmi le unghie. La gente pensa che la pausa sia stile. Sono le gambe che si riempiono.",
		"Tre mosse veloci e una lenta: quella lenta non è eleganza, checché se ne pensi. È il conto che si rimpingua.",
	},
	["cls.rogue.muse.w29.limber.040"] = {
		"Si decide durante la rincorsa. Mai sull'orlo.",
		"Il dubbio va prima del salto. Sull'orlo serve solo a farti inciampare.",
	},
	["cls.rogue.muse.w29.limber.041"] = {
		"resta a lungo sulle punte, i talloni sollevati e il corpo senza il minimo ondeggiamento, poi ridiscende senza un suono.",
		"si solleva in punta di piedi e resta lì, in perfetto equilibrio, come se ascoltasse qualcosa con i piedi.",
	},
	["cls.rogue.muse.w29.limber.042"] = {
		"Le dita dei piedi fanno metà del lavoro e non ricevono un grazie. Fanno presa, tastano, sentono il pavimento attraverso il cuoio. Ogni tanto le muovo, giusto per far sapere che le ho notate.",
		"Suole sottili, così le dita dei piedi possono leggere il terreno. Sono l'unica parte di me che legge, durante il lavoro.",
	},
	["cls.rogue.muse.w29.limber.043"] = {
		"Nuoto come un sacco di attrezzi. Nessuno ha bisogno di vederlo.",
		"Nell'acqua tutta la mia prontezza va a fondo. Non guardate, per favore.",
	},
	["cls.rogue.muse.w29.limber.044"] = {
		"Mi siedo sul bordo di ogni sedia, i piedi raccolti sotto. Da una vera stravaccata ci vogliono due mosse per uscire, e io ne voglio spendere una sola.",
		"Le poltrone profonde sono trappole imbottite. Mi appollaio col peso in avanti, così alzarsi è un solo movimento e non una trattativa.",
	},
	["cls.rogue.muse.w29.limber.045"] = {
		"Sapere esattamente fin dove arriva il mio braccio vale più di un braccio più lungo. Lo misuro contro mensole e architravi senza volerlo.",
		"La mia portata è un numero che tengo nelle dita. Ogni mensola, ogni trave, ogni chiavistello alto viene misurato con quello, per abitudine.",
	},
	["cls.rogue.muse.w29.limber.046"] = {
		"Dalle finestre si passa coi piedi avanti o con la testa avanti, mai di pancia. Di pancia è così che si resta incastrati a metà, scalciando nel vuoto.",
		"Una finestra è una porta con delle ambizioni. Ci si passa di fianco, una gamba, il corpo, l'altra gamba, e le mani libere per il davanzale.",
	},
	["cls.rogue.muse.w29.limber.047"] = {
		"si piega in avanti fino a toccarsi le punte dei piedi, resta così, e risale piano con appena una smorfia.",
		"si piega in due, i palmi piatti accanto agli stivali, e resta così per un conto lento prima di srotolarsi.",
	},
	["cls.rogue.muse.w29.limber.048"] = {
		"Attenzione alla spalla. Fa tutto il lavoro di appendersi e niente di quello di guarire.",
		"Le spalle. Trattale bene: mi reggono quando nient'altro lo fa.",
	},
	["cls.rogue.muse.w29.limber.049"] = {
		"acchiappa una mosca al volo, considera per un attimo il pugno chiuso e la lascia andare.",
		"chiude la mano su una mosca di passaggio senza dare l'impressione di guardare, poi la riapre e guarda la mosca allontanarsi, un po' offesa.",
	},
	["cls.rogue.muse.w29.limber.050"] = {
		"lascia rotolare un sassolino dal dorso della mano e lo riprende prima che tocchi terra.",
		"lancia in alto un sassolino, lo lascia cadere oltre il fianco e lo coglie al volo all'ultimo istante, due volte.",
	},
	["cls.rogue.muse.w29.limber.051"] = {
		"Afferrare una cornice è la parte facile. Poi viene la trazione: dita, polsi, gomiti, il petto oltre il bordo, e mai uno scalcio, perché scalciare striscia.",
		"Le mani mi portano fino al bordo; la pancia mi porta oltre. Nessuno ti avverte che arrampicarsi è soprattutto una faccenda di addominali.",
	},
	["cls.rogue.muse.w29.mask.001"] = {
		"Il segreto di un travestimento è un dettaglio vistoso. Dagli una zoppia o un cappello piumato, e ricorderanno quello invece di me.",
		"I testimoni descrivono la cosa più strana che hanno visto. Allora gliene regalo una, e la abbandono all'angolo successivo.",
	},
	["cls.rogue.muse.w29.mask.002"] = {
		"Il difficile, quando si fa finta di essere un altro, sono le piccole scelte. Riderebbe a una battuta brutta? Con che piede salirebbe un gradino?",
		"Cambiarsi d'abito lo sanno fare tutti. Il guaio è sapere se quell'altra persona direbbe grazie, o chiederebbe scusa, o nessuna delle due.",
	},
	["cls.rogue.muse.w29.mask.003"] = {
		"A volte porto una faccia così a lungo che mi scordo di toglierla. Poi qualcuno pronuncia il mio vero nome e trasalisco.",
		"Dopo tanto tempo passato a essere qualcun altro, il mio nome vero suona come uno sconosciuto che chiama dall'altra parte della strada.",
	},
	["cls.rogue.muse.w29.mask.004"] = {
		"Ho perso il conto di quale versione di me sia quella vera. Ho il sospetto che sia quella che se ne preoccupa.",
		"Tante facce, e una sola resta sveglia a chiedersi quale sia. Probabilmente sono io.",
	},
	["cls.rogue.muse.w29.mask.005"] = {
		"Una maschera calza un po' peggio a ogni giorno che passa. È fatta per un pomeriggio, non per una stagione.",
		"Le facce finte sfregano. Tienine una oltre il dovuto e comincia a stringere in punti che non sapevi di avere.",
	},
	["cls.rogue.muse.w29.mask.006"] = {
		"Un nome falso è facile da dare e difficile da portare. Il trucco è sceglierne uno a cui mi volterei davvero.",
		"Scegli un nome finto che cominci come il tuo. Quando stai per dire quello sbagliato, la bocca è già a metà strada giusta.",
	},
	["cls.rogue.muse.w29.mask.007"] = {
		"Un travestimento è fatto soprattutto di sicurezza. Entra come se ti avessero mandato a chiamare, e tutti daranno per scontato che sia così.",
		"Datti l'aria di chi è atteso. La gente si inventerà da sola il motivo per cui sei lì, e lo difenderà al posto tuo.",
	},
	["cls.rogue.muse.w29.mask.008"] = {
		"Fare la faccia di chi si è perso è il trucco più vecchio che conosca. Mi fa entrare, mi tira fuori dai guai e ogni tanto mi fa saltare la fila.",
		"Una fronte aggrottata e una svolta sbagliata aprono più porte di qualsiasi chiave. Nessuno sospetta di chi chiede palesemente la strada.",
	},
	["cls.rogue.muse.w29.mask.009"] = {
		"La mia coscienza non mi ferma mai. Mi segue dopo, facendo domande.",
		"Una coscienza ce l'ho. Sul momento non fa granché: aspetta che mi sieda, e poi si schiarisce la voce.",
	},
	["cls.rogue.muse.w29.mask.010"] = {
		"Il peggio di vivere di bugie è che la gentilezza comincia a sembrare un altro trucco. Anche la mia.",
		"Ho recitato l'affetto così tante volte che quando lo provo davvero gli cerco le cuciture, come a un costume qualsiasi.",
	},
	["cls.rogue.muse.w29.mask.011"] = {
		"Ho più coraggio quando nessuno sa come mi chiamo. L'anonimato presta un coraggio che non si è mai pagato.",
		"Con un nome falso oso più di quanto avrei diritto. Col mio nome vero non ne avrei tentato nemmeno la metà.",
	},
	["cls.rogue.muse.w29.mask.012"] = {
		"I nervi danno il peggio prima, mai durante. Se potessi cominciare ogni lavoro a metà, non avrei paura di niente.",
		"A spaventare è l'attesa. Quando le mani hanno da fare, la paura non trova dove sedersi.",
	},
	["cls.rogue.muse.w29.mask.013"] = {
		"Anche andarsene richiede fegato. Portare a termine un piano sbagliato lo sa fare chiunque. Per fermarsi serve spina dorsale.",
		"C'è un coraggio che nessuno ammira: tornare indietro quando le cose si mettono male, con tutti che ti guardano rinunciare.",
	},
	["cls.rogue.muse.w29.mask.014"] = {
		"Parlo fra me e me più di quanto ammetterei. Qualcuno dovrà pur sentire le parti geniali.",
		"Il mio pubblico migliore sono io, che borbotto. Esigente, ma giusto.",
	},
	["cls.rogue.muse.w29.mask.015"] = {
		"La solitudine mi si addice. È l'unica compagnia che non mi chiede mai da dove arrivo.",
		"Stare da soli riposa. Nessuno pretende il resoconto del mio pomeriggio.",
	},
	["cls.rogue.muse.w29.mask.016"] = {
		"C'è chi si sente solo in mezzo agli altri. Io il contrario: la solitudine mi prende quando qualcuno mi guarda dritto e aspetta la verità.",
		"La compagnia la reggo. Quello che mi svuota è lo sguardo fermo e paziente di chi vorrebbe davvero conoscermi.",
	},
	["cls.rogue.muse.w29.mask.017"] = {
		"Mi vesto in modo dimesso per chiunque, ma i miei guanti sono ottimi. Nessuno guarda i guanti. Lo so io, e mi basta.",
		"Una piccola vanità: guanti di pregio sotto una manica qualunque. Nessuno li ha mai notati, ed è metà del piacere.",
	},
	["cls.rogue.muse.w29.mask.018"] = {
		"Mi piace l'astuzia più della ricchezza. È una preferenza che costa cara.",
		"Fammi scegliere fra una borsa piena e una soluzione elegante, e sbaglierò ogni volta, col sorriso.",
	},
	["cls.rogue.muse.w29.mask.019"] = {
		"Nessuno loderà mai il mio lavoro migliore. Così lo lodo da me, sottovoce, con una generosità sfacciata.",
		"I miei momenti migliori ricevono una sola recensione, sempre entusiasta. La scrivo io.",
	},
	["cls.rogue.muse.w29.mask.020"] = {
		"Quello che voglio è semplice: una porta con una serratura che posso aprire solo io, e una sedia dall'altra parte.",
		"Un giorno, una stanzetta con un solo ingresso, una sola chiave e nessun segreto altrui dentro. Tutto qui.",
	},
	["cls.rogue.muse.w29.mask.021"] = {
		"Un giorno vorrei che una persona sola mi conoscesse. Non la fama: qualcuno che mi conosca fino in fondo.",
		"Una folla che sappia il mio nome non mi serve. Mi basterebbe qualcuno che sappia tutto il resto.",
	},
	["cls.rogue.muse.w29.mask.022"] = {
		"Voglio vedere tutto ciò che c'è da vedere, e farmi vedere quasi da niente.",
		"Tutto: ogni strada, ogni stanza, guardata da vicino e lasciata esattamente com'era. È questa la mia ambizione.",
	},
	["cls.rogue.muse.w29.mask.023"] = {
		"Non cerco l'oro, né la fama, né la vendetta. Mi piace il lavoro e basta. È questa la verità imbarazzante.",
		"La gente si aspetta un motivo grandioso. Non c'è. Mi diverte, e preferirei che non si sapesse.",
	},
	["cls.rogue.muse.w29.mask.024"] = {
		"La libertà, per me, è uno zaino che sollevo con una mano e nessuno che saprebbe dove cercarmi.",
		"Possedere poco, dovere ancora meno, non dire a nessuno che strada prendo. Per quel che capisco, essere liberi è questo.",
	},
	["cls.rogue.muse.w29.mask.025"] = {
		"Mento a tutti tranne che a me {g:stesso|stessa}. È la regola. Certi giorni è l'unica che riesco a rispettare.",
		"Le bugie che racconto a me {g:stesso|stessa} sono le più pericolose. Sono le uniche che nessun altro controlla.",
	},
	["cls.rogue.muse.w29.mask.026"] = {
		"I testimoni ricordano l'altezza, ma l'altezza è soprattutto portamento. Perdo una spanna solo facendo la faccia delusa.",
		"Spalle cascanti, un ginocchio appena piegato, e lo sconosciuto alto descritto da tutti non è mai esistito.",
	},
	["cls.rogue.muse.w29.mask.027"] = {
		"L'età è il travestimento più facile. Incurvati un po', rallenta, e i giovani smettono del tutto di vederti.",
		"Aggiungi una schiena curva e un passo incerto, e la gente ti gira intorno con garbo senza degnarti di un'occhiata.",
	},
	["cls.rogue.muse.w29.mask.028"] = {
		"Nessuno guarda due volte chi sta chiedendo scusa. Io tengo pronta una bella scusa, come altri un coltello di riserva.",
		"Uno scusi, un inchino, un passo indietro. L'attrezzo migliore che porto, e nessuno me lo cerca mai addosso.",
	},
	["cls.rogue.muse.w29.mask.029"] = {
		"Sorridi alla guardia. Non troppo. Un sorriso largo è una domanda; un cenno del capo è una risposta.",
		"A una sentinella un cenno, mai un ghigno. I ghigni fanno chiedere cosa ci sia da ridere.",
	},
	["cls.rogue.muse.w29.mask.030"] = {
		"Ho una faccia per i mercanti, una per le guardie e una per gli sconosciuti per strada. Quella per me la sto ancora mettendo a punto.",
		"Ho un intero guardaroba di espressioni per gli altri. Quando non c'è nessuno non so mai quale indossare.",
	},
	["cls.rogue.muse.w29.mask.031"] = {
		"La cortesia è la maschera migliore che esista. Di' per favore e grazie, e la gente si scorda di chiedersi chi sei.",
		"Le buone maniere sono un cappuccio che nessuno nota. Tieni una porta, bada ai gomiti, e diventi soltanto «quello educato».",
	},
	["cls.rogue.muse.w29.mask.032"] = {
		"La compassione è un ottimo travestimento. Un'aria un po' trasandata e un po' abbattuta, e la gente distoglie lo sguardo per educazione.",
		"Niente fa voltare gli occhi come una lieve miseria. Funziona così bene che ogni volta mi sento in colpa.",
	},
	["cls.rogue.muse.w29.mask.033"] = {
		"Ci sono cose che non farei per nessun prezzo. La lista è breve, e non la leggo mai ad alta voce, caso mai qualcuno faccia un'offerta.",
		"Dei limiti li ho. Li tengo per me, soprattutto perché nessuno provi a comprarli.",
	},
	["cls.rogue.muse.w29.mask.034"] = {
		"Il senso di colpa è solo curiosità per la versione dell'altro, arrivata in ritardo.",
		"Il rimorso è un messaggero lento. Si presenta molto dopo, portando il punto di vista di chi stava dall'altra parte.",
	},
	["cls.rogue.muse.w29.mask.035"] = {
		"Il rimpianto frequenta strane compagnie. Non arriva mai per le cose grandi: arriva per una parola, per uno sguardo sorpreso.",
		"Quello che mi tormenta dopo non è mai ciò che mi aspetterei. Un'alzata di spalle, un grazie che non meritavo: sono le inezie a restare.",
	},
	["cls.rogue.muse.w29.mask.036"] = {
		"Non mi spaventa farmi prendere. Mi spaventa farmi prendere da qualcuno che sembra deluso, invece che arrabbiato.",
		"La rabbia la schivo. Lo sguardo sommesso e deluso di chi si aspettava di meglio è la cosa a cui non so rispondere.",
	},
	["cls.rogue.muse.w29.mask.037"] = {
		"La mia paura più strana è la più banale: entrare un giorno in una stanza senza niente da nascondere, e non sapere dove mettere le mani.",
		"Ho paura di pochissime cose. Le domande sincere, fatte con gentilezza, sono una di quelle.",
	},
	["cls.rogue.muse.w29.mask.038"] = {
		"Una maschera è solo una faccia più educata.",
		"Maschere? Le portano tutti. La mia è solo fatta meglio.",
	},
	["cls.rogue.muse.w29.mask.039"] = {
		"Sono esattamente chi dico di essere. Questa settimana, almeno.",
		"Certo che mi chiamo così. Per il momento.",
	},
	["cls.rogue.muse.w29.mask.040"] = {
		"La coscienza? Ce l'ho. È piccola, ma morde.",
		"Sì, da qualche parte qui dentro c'è una coscienza. Minuscola. Denti aguzzi.",
	},
	["cls.rogue.muse.w29.mask.041"] = {
		"Ti direi il mio vero nome, ma non te lo sei guadagnato. A dire il vero, nemmeno io.",
		"Il mio nome vero? Non è in vendita. Certi giorni nemmeno per me.",
	},
	["cls.rogue.muse.w29.mask.042"] = {
		"La curiosità è un vizio. Io il mio lo coltivo con grande cura.",
		"Dicono che la curiosità metta nei guai. La mia ha ottimo gusto in fatto di guai.",
	},
	["cls.rogue.muse.w29.mask.043"] = {
		"Chiedimi quello che vuoi. Qualcosa risponderò.",
		"Avanti, interrogami. Una risposta l'avrai. Magari non alla tua domanda.",
	},
	["cls.rogue.muse.w29.mask.044"] = {
		"borbotta un nome, poi un altro, come per capire quale dei due suoni più credibile.",
		"prova sottovoce qualche nome e li scarta uno a uno, come cappotti che non stanno bene.",
	},
	["cls.rogue.muse.w29.mask.045"] = {
		"passa in rapida successione da un ghigno a un cipiglio a un'aria vagamente confusa, come un musicista che fa le scale.",
		"si esercita in un'espressione di candida sorpresa, di quelle che basterebbero a qualunque guardia, e ne sembra {g:soddisfatto|soddisfatta}.",
	},
	["cls.rogue.muse.w29.mask.046"] = {
		"cambia postura per piccoli gradi, schiena dritta, poi spalle umili, poi nulla di particolare, come se si provasse addosso degli sconosciuti.",
		"prova una schiena curva, poi un'andatura spavalda, e infine si ferma a metà, come chi sceglie chi essere la prossima volta.",
	},
	["cls.rogue.muse.w29.mask.047"] = {
		"guarda il proprio riflesso in una fibbia lucida e si concede un piccolo cenno di vanità.",
		"intravede la propria faccia in un pezzo di metallo lucido, si sistema una ciocca e distoglie lo sguardo un po' troppo in fretta.",
	},
	["cls.rogue.muse.w29.mask.048"] = {
		"tormenta un filo sciolto del guanto, aggrotta la fronte, poi decide che il guanto è troppo bello per rovinarlo e lo lascia stare.",
		"liscia una piega della manica con una cura sorprendente, per chi si veste apposta per non farsi notare.",
	},
	["cls.rogue.muse.w29.mask.049"] = {
		"si ferma un attimo, la testa appena inclinata, come chi controlla se la coscienza abbia qualcosa da aggiungere.",
		"s'interrompe a metà di un pensiero con una lieve smorfia, come se una vocina interiore si fosse schiarita la gola.",
	},
	["cls.rogue.muse.w29.mask.050"] = {
		"lancia una moneta per decidere qualcosa, la riprende e se la intasca senza guardare, come se la risposta la sapesse già.",
		"lancia una moneta, la sbatte sul dorso della mano e non solleva la mano per vedere.",
	},
	["cls.rogue.muse.w29.mask.051"] = {
		"ripete a mezza voce una breve storia, cambiando ogni volta un piccolo dettaglio finché non suona giusta.",
		"mormora sempre le stesse poche frasi, ritoccando una parola qui, una pausa là, a lucidare un alibi.",
	},
	["cls.rogue.muse.w29.mask.052"] = {
		"lascia cadere le spalle e spegne lo sguardo, e in un attimo diventa qualcuno che non merita una seconda occhiata.",
		"cancella di colpo ogni interesse dal viso, come gesso da una lavagna, e resta uno sconosciuto perfettamente insignificante.",
	},
	["cls.rogue.muse.w29.mask.053"] = {
		"ride una volta, piano, di qualche battuta privata, e chiaramente non ha intenzione di condividerla.",
		"ridacchia fra sé di qualcosa che nessun altro vedrebbe, poi si ricompone come se l'avessero {g:colto|colta} in flagrante.",
	},
	["cls.rogue.muse.w29.mask.054"] = {
		"dice qualche parola con un accento preso in prestito, storce il naso al risultato e le riprova un tono più basso.",
		"ripete un semplice saluto con tre accenti diversi, a quanto pare scontento di tutti.",
	},
	["cls.rogue.muse.w29.mask.055"] = {
		"conta qualcosa sulle dita, con l'aria di chi deve tenere in piedi più storie contemporaneamente.",
		"enumera qualcosa sulle dita, perde il filo e ricomincia dal pollice, {g:accigliato|accigliata}: nomi, forse, o versioni dei fatti.",
	},
	["cls.rogue.muse.w29.mask.056"] = {
		"canticchia qualche nota allegra, si ferma di colpo e si guarda intorno come se l'avessero {g:sorpreso|sorpresa} a essere qualcun altro.",
		"comincia a fischiettare, ci ripensa, e torna alla faccia di chi non ha mai fischiettato in vita sua.",
	},
	["cls.rogue.muse.w29.mask.057"] = {
		"si liscia i capelli con un gesto rapido, poi li arruffa di nuovo apposta: l'ordine, a quanto pare, si ricorda.",
		"si sistema il colletto, ci pensa su e lo rimette storto, come se l'ordine fosse un rischio da evitare.",
	},
	["cls.rogue.muse.w29.mask.058"] = {
		"fa rotolare un sassolino fra due dita, piano, finché qualunque cosa {g:lo|la} tormentasse sembra tacere.",
		"rigira un sassolino liscio nel palmo, un piccolo rito privato per tenere a bada i nervi.",
	},
	["cls.rogue.muse.w29.mask.059"] = {
		"si passa entrambe le mani sul viso, lentamente, come chi si toglie una maschera portata troppo a lungo.",
		"si preme per un attimo i palmi sugli occhi, e li abbassa con una faccia più semplice e più stanca.",
	},
	["cls.rogue.muse.w29.mask.060"] = {
		"prova sottovoce un «grazie» caldo e dimenticabile, il tono del buon cliente che nessuno ricorderà.",
		"mormora qualche convenevole a nessuno, saggiandone la giusta dose di banalità.",
	},
	["cls.rogue.muse.w29.mask.061"] = {
		"Ogni faccia nuova che imparo a portare mi insegna qualcosa di chi la porta davvero. Questa parte non me l'aspettavo.",
		"Fai finta di essere un facchino stanco abbastanza a lungo e cominci a capire i facchini stanchi. È uno strano modo di diventare più buoni.",
	},
	["cls.rogue.muse.w29.mask.062"] = {
		"Sto ancora imparando quali facce indossare e quando. Di solito metto quella sbagliata, poi chiedo scusa con quella giusta.",
		"Per ora i miei travestimenti ingannano un mulo e un oste molto stanco. È un inizio.",
	},
	["cls.rogue.muse.w29.mask.063"] = {
		"Il segreto del fegato è decidere prima. Così, quando arriva il momento, non resta niente su cui discutere.",
		"Prendo la decisione presto, a mente calma, e alla versione spaventata di me non lascio diritto di voto.",
	},
	["cls.rogue.muse.w29.orc.001"] = {
		"Per generazioni, un orco che colpiva di nascosto veniva nominato come si nomina un ladro a un banchetto. Ho scelto il mestiere lo stesso, e quel vecchio cipiglio me lo porto dietro.",
		"I clan di un tempo affrontavano il nemico a viso aperto, urlando. Una lama nascosta non meritava canti, e certi anziani guardano ancora la mia come se puzzasse.",
		"La mia gente amava la carica e la sfida dichiarata. Chi sceglie la via nascosta si porta dietro un po' della loro disapprovazione, e io le ho fatto posto nello zaino.",
	},
	["cls.rogue.muse.w29.orc.002"] = {
		"Attorno ai fuochi gli anziani discutono ancora se il lavoro dell'esploratore sia onorevole. Lo discutono a gran voce, ed è così che so sempre dove sono seduti.",
		"La via nascosta è una via d'onore? Gli anziani orchi ne discutono da sempre, ma non hanno mai smesso di chiedere a un esploratore cosa c'è più avanti.",
		"Metà dei clan pensa che la lama dell'esploratore sia vigliacca, l'altra metà che sia furba. Tutti quanti, però, vogliono per primi le sue notizie.",
	},
	["cls.rogue.muse.w29.orc.003"] = {
		"Chi è uscito dai campi di internamento racconta che la prima lezione, là dentro, era passare inosservati agli occhi delle guardie. Thrall ha liberato gli orchi da quelle mura. La lezione è rimasta, e qualcuno di noi ne ha fatto un mestiere.",
		"Nei campi, dicono i sopravvissuti, l'orco di cui le guardie si dimenticavano era quello che mangiava. Thrall ha abbattuto quelle mura; l'arte di farsi dimenticare è sopravvissuta.",
	},
	["cls.rogue.muse.w29.orc.004"] = {
		"Orgrimmar tiene i suoi guerrieri nella Valley of Honor e i suoi furfanti giù nel Cleft of Shadow. Nessuno ha avuto bisogno di mettere quell'opinione per iscritto: l'hanno costruita.",
		"All'onore spetta una valle a cielo aperto. A quelli come me, una spaccatura nella roccia. I costruttori di Orgrimmar sono stati chiari.",
		"I guerrieri si addestrano in alto, dove tutti li vedono. I furfanti nel Cleft, dove nessuno è costretto a guardarli. Orgrimmar è sincera sui propri gusti.",
	},
	["cls.rogue.muse.w29.orc.005"] = {
		"chiude in avanti le spalle larghe e abbassa la testa, costringendo una corporatura d'orco a occupare meno mondo possibile.",
		"raccoglie le pesanti spalle d'orco verso il basso: un corpo grande che si esercita, come spesso fa, a sembrarne uno più piccolo.",
	},
	["cls.rogue.muse.w29.orc.006"] = {
		"Nessun orco sarà mai piccolo. Quindi non provo a esserlo: provo a restare immobile. Un macigno che nessuno guarda due volte vale quanto un sassolino.",
		"Le spalle grosse non si ripiegano. Posso però smettere di muoverle, e un orco immobile si rivela soltanto un altro bozzo del paesaggio.",
	},
	["cls.rogue.muse.w29.orc.007"] = {
		"Ogni orco cresce imparando a lasciar uscire il grido di guerra. Tenerlo dietro i denti, dove sbatte e vuole uscire, è la disciplina più dura di questo mestiere per chi è della mia gente.",
		"Il grido sta nella gola di un orco fin dal primo scontro. Un furfante dell'Orda impara a ingoiarlo e a conservarlo per dopo, quando può servire a qualcosa.",
		"Sotto le costole aspetta sempre un grido di guerra. Quasi ogni giorno lo tengo giù come un coperchio su una pentola.",
	},
	["cls.rogue.muse.w29.orc.008"] = {
		"Cuoio, non maglia. Sì, ho sentito i fanti ridere. Ridono più forte di come camminano, e camminano fortissimo.",
		"Pelle da codardi, la chiamano i fanti. Va bene. I codardi li sentono arrivare da tre colline di distanza.",
	},
	["cls.rogue.muse.w29.orc.009"] = {
		"Un lupo avanza basso e muto a lungo, prima di ululare. La mia gente ha sempre amato l'ululato. Io ho preso l'altra metà della lezione.",
		"Da prima ancora di avere un'Orda, gli orchi cavalcano i lupi. Guardane uno a caccia e c'è tutto il mestiere: ventre a terra, orecchie in avanti, e l'ululato tenuto per dopo.",
		"I lupi hanno insegnato agli orchi a cavalcare. Avrebbero potuto insegnarci anche a cacciare in silenzio, se qualcuno avesse voluto ascoltare oltre l'ululato.",
	},
	["cls.rogue.muse.w29.orc.010"] = {
		"L'Orda di Thrall è giovane e circondata. Ha bisogno di esploratori, messaggeri e mani silenziose quanto di asce. È lì che mi guadagno il mio posto.",
		"Un'Orda giovane, con nemici su ogni confine, non può vincere tutto caricando. Qualcuno deve guardare per primo. Il Capoguerra lo sa, anche se i vecchi guerrieri brontolano.",
	},
	["cls.rogue.muse.w29.orc.011"] = {
		"La parola «ombra» non piace agli orchi più anziani. L'ultima volta che il nostro popolo si fidò di qualcosa chiamato Shadow Council, finì venduto ai demoni.",
		"Parla di ombre a un orco che ricorda la vecchia Orda e guarda il suo viso chiudersi. Gli stregoni dello Shadow Council hanno sporcato quella parola molto prima che la usasse un furfante.",
	},
	["cls.rogue.muse.w29.orc.012"] = {
		"L'onore, come lo intendo io, sta nella parola data e in chi risparmio. Il punto in cui cade la lama non è mai stato parte del patto.",
		"Nell'onore degli orchi c'è posto anche per me, a leggerlo bene. Lealtà verso i tuoi, pietà per chi è indifeso, debiti pagati. Da nessuna parte c'è scritto «di fronte».",
		"Il mio filo non ha regole sugli angoli. La mia parola sì, e tra gli orchi è quella la parte che conta.",
	},
	["cls.rogue.muse.w29.orc.013"] = {
		"Nessuno abbassa la voce vicino a un peone che trascina tronchi. Prima fai amicizia coi peoni, coi capi dopo.",
		"I peoni sono gli orchi meglio informati che esistano. Ovunque, ignorati, e sentono ogni parola. Li ammiro, da collega.",
	},
	["cls.rogue.muse.w29.orc.014"] = {
		"batte via un po' di polvere rossa dalle cuciture degli stivali: la polvere di Durotar, che dall'equipaggiamento di un orco non se ne va mai del tutto.",
		"strofina una macchia di terra rossa di Durotar penetrata a fondo nel cuoio, all'altezza di un ginocchio, e ci rinuncia con un grugnito.",
	},
	["cls.rogue.muse.w29.orc.015"] = {
		"Forte non vuol dire per forza rumoroso. Ci ho messo un po' a convincere i miei stessi piedi.",
		"Pelle verde e passo leggero. Ridi pure: prima che tu finisca, qui non ci sarà più nessuno.",
	},
	["cls.rogue.muse.w29.orc.016"] = {
		"La vecchia Orda aveva le sue spie, raccontano le storie, e una di loro era mezz'orca e nessuno si fidava di lei. Ci penso, a volte, quando i guerrieri mi guardano di traverso.",
		"Si racconta di una spia mezz'orca ai tempi della prima guerra, usata da tutti e amata da nessuno. La storia è vecchia. Gli sguardi di traverso che descrive, no.",
	},
	["cls.rogue.muse.w29.orc.017"] = {
		"Le dita di un orco sono fatte per il manico di un'ascia, non per un grimaldello. Insegnare alle mie a sentire un perno che cede è stato lento, e ogni forziere ostinato che apro è ancora una piccola soddisfazione.",
		"In mano a un orco, un grimaldello sembra uno stuzzicadenti. Alla serratura non importa quanto è grande la mano, solo quanto è paziente.",
	},
	["cls.rogue.muse.w29.orc.018"] = {
		"posa le pesanti mani verdi sulle ginocchia e le lascia lì, perfettamente immobili, come se l'immobilità fosse un muscolo da allenare.",
		"appoggia entrambe le grandi mani sulle cosce e le tiene ferme per un lungo conteggio: una forza irrequieta a cui si insegna ad aspettare.",
	},
	["cls.rogue.muse.w29.orc.019"] = {
		"Thrall è cresciuto tra gli umani e ha imparato il loro modo di leggere un campo di battaglia prima di sceglierne uno. Il Capoguerra sa quanto vale sapere le cose in anticipo. Per questo ascolta gli esploratori.",
		"Dicono che Thrall abbia studiato le tattiche umane da schiavo e non le abbia mai dimenticate. Un capo che ha imparato a sue spese quanto valgono le informazioni rispetta il mio mestiere più dei vecchi capiclan.",
	},
	["cls.rogue.muse.w29.orc.020"] = {
		"Zanne nascoste, bocca chiusa, sguardo basso. Il mio travestimento migliore. Convincente, no?",
		"Nascondere un orco? Facile. Trovi qualcosa di più grosso e ci stai dietro.",
	},
	["cls.rogue.muse.w29.orc.021"] = {
		"Il mio popolo ha passato anni sotto gli occhi dei carcerieri. Ora sono io a sorvegliare per l'Orda, da posti dove nessun carceriere ha mai pensato di guardare. Mi piace come gira la ruota.",
		"Un tempo erano gli orchi a essere sorvegliati, contati come bestiame dietro le mura. Essere chi sorveglia sembra un debito saldato con la moneta giusta.",
	},
	["cls.rogue.muse.w29.orc.022"] = {
		"Lo stomaco di un orco è rumoroso. Prima di un lungo appostamento mangio sempre, perché un brontolio di pancia arriva più lontano di qualunque passo.",
		"Prima di ogni lavoro delicato mastico una striscia di carne secca. La pancia vuota di un orco si lamenta come un lupo di cattivo umore, e di quella compagnia faccio volentieri a meno.",
	},
	["cls.rogue.muse.w29.orc.023"] = {
		"prova per qualche passo un'andatura leggera e morbida, poi si sorprende a pestare i piedi per pura abitudine d'orco e ricomincia da capo.",
		"accenna qualche passo felpato, sente tornare nel ritmo il tonfo pesante di un tallone d'orco e riprende da principio con un sospiro.",
	},
	["cls.rogue.muse.w29.orc.024"] = {
		"Erano coraggiosi, rumorosi e in torto, gli orchi che servirono i demoni. Il coraggio non disse loro nulla. Un solo esploratore silenzioso che avesse guardato dietro la tenda avrebbe forse salvato un mondo.",
		"Nella vecchia Orda nessuno si chiese che cosa stessero davvero facendo gli stregoni. Non c'era nessuno il cui lavoro fosse guardare. Ci penso più spesso di quanto gli anziani vorrebbero.",
	},
	["cls.rogue.muse.w29.orc.025"] = {
		"Orecchie fini, pelle verde, niente discorsi. Ai banchetti sono una pessima compagnia; in avanscoperta, la migliore.",
		"Chiedimi di ululare a un banchetto e ti deluderò. Chiedimi cosa c'è oltre la prossima cresta e saprò risponderti.",
	},
	["cls.rogue.muse.w29.orc.026"] = {
		"La rabbia degli orchi è un fuoco che vuole aria. Chi della mia gente sceglie questo mestiere impara a coprirla come la brace: bassa, nascosta, ancora abbastanza calda da servire.",
		"La collera che ogni orco conosce non se ne va solo perché ho scelto un mestiere silenzioso. La piego piccola e la tengo vicina, dove scalda le mani senza illuminare la stanza.",
	},
	["cls.rogue.muse.w29.orc.027"] = {
		"osserva il terreno davanti a sé con gli occhi socchiusi, come fanno i battitori orchi, cercando prima di tutto lo stelo piegato e il sasso girato.",
		"china la testa e studia il tratto di terra più vicino con la pazienza di un battitore orco, il modo orchesco di chiedere al suolo chi è passato.",
	},
	["cls.rogue.muse.w29.orc.028"] = {
		"Un fante che cade in prima linea si guadagna una canzone. Un esploratore che non torna si guadagna un'alzata di spalle. Lo sapevo quando ho scelto, e ho scelto lo stesso.",
		"A Orgrimmar si canta di chi muore in prima linea. Gli esploratori, semplicemente, smettono di farsi vedere. È il prezzo di questo mestiere tra la mia gente, e la prima rata l'ho già pagata in orgoglio.",
		"I guerrieri muoiono con fragore e vengono ricordati. Gli esploratori muoiono lontano e restano un'ipotesi. L'ho scelto a occhi aperti.",
	},
	["cls.rogue.muse.w29.orc.029"] = {
		"I furfanti troll ridono di come si muovono gli orchi. Giusto. Accanto a un troll sembro un carro pieno di incudini.",
		"I Darkspear del Cleft si muovono come acqua versata da una brocca. Io mi muovo come la brocca. Abbiamo deciso di studiarci a vicenda.",
	},
	["cls.rogue.muse.w29.orc.030"] = {
		"Tra gli orchi si baratta più di quanto si compri. Anche il rapporto di un esploratore è una moneta, e tra la mia gente vale di più quando è breve.",
		"Dillo breve, dillo vero, poi taci. I capi orchi vogliono un rapporto come vogliono un'ascia: semplice e affilato.",
	},
	["cls.rogue.muse.w29.orc.031"] = {
		"si siede con le spalle contro qualcosa di solido e ascolta, le orecchie tese, con l'immobilità di chi ha deciso, per una volta, di non riempire il silenzio.",
		"si accomoda senza una parola, una grande sagoma verde che tace e ascolta verso l'esterno invece di parlare.",
	},
	["cls.rogue.muse.w29.purse.001"] = {
		"Le monete scendono. In qualunque borsa si raccolgono nell'angolo in basso, ed è lì che le dita vanno per prime.",
		"Le monete si posano sempre in basso, nell'angolo più vicino a terra. Le dita imparano ad andare dritte lì e da nessun'altra parte.",
	},
	["cls.rogue.muse.w29.purse.002"] = {
		"Ogni lupo che ho avvicinato di soppiatto mi ha dato la stessa risposta: niente tasche. Creature deludenti.",
		"Prima o poi chiunque faccia questo mestiere prova a derubare un orso. L'orso non ha tasche. In compenso, ha delle opinioni.",
	},
	["cls.rogue.muse.w29.purse.003"] = {
		"strofina lentamente il pollice contro due polpastrelli, come chi saggia la finezza di una farina.",
		"sfiora col palmo il davanti di una giubba, più e più volte, esercitando un tocco troppo lieve per smuovere una ragnatela.",
	},
	["cls.rogue.muse.w29.purse.004"] = {
		"Monete sì. Lettere mai. Anelli solo se il pollo ne porta più di uno.",
		"Regole per le tasche: prendere le monete, lasciare i ricordi, e mai l'ultimo spicciolo di chi ha soltanto spiccioli.",
		"Prendo quello che si spende. Quello che qualcuno ha tenuto per affetto, una ciocca di capelli, un fiore secco, un cavallino di legno, resta dov'era.",
	},
	["cls.rogue.muse.w29.purse.005"] = {
		"Ogni tanto una tasca restituisce una cassettina ammaccata, chiusa a chiave, arrugginita, che tintinna. Anche i ladri hanno cose da nascondere ai ladri.",
		"Alleggerisci una tasca e salta fuori una piccola cassetta ammaccata, ben chiusa. Quindi anche il derubato nascondeva qualcosa a quelli come me. Giusto.",
	},
	["cls.rogue.muse.w29.purse.006"] = {
		"Tasche poco profonde, risvolti larghi, una borsa appesa a un solo laccio. La gente si veste come se volesse farsi derubare.",
		"I sarti sono i miei soci silenziosi. Ogni tasca poco profonda è un piccolo regalo.",
	},
	["cls.rogue.muse.w29.purse.007"] = {
		"Se una mano viene mai colta in una tasca, farà bene a trasformarsi in fretta in una stretta di mano.",
		"Farsi sorprendere a metà del lavoro richiede una mossa sopra tutte: sorridere, e lasciare che la mano diventi una pacca amichevole sul braccio.",
	},
	["cls.rogue.muse.w29.purse.008"] = {
		"si svuota sul palmo un mucchietto di cianfrusaglie, un mozzicone di cera, un dado solo, un fischietto di latta, e le esamina una a una con grande serietà prima di tenersi il dado.",
		"fruga in una manciata di cianfrusaglie sottratte, mette da parte una biglia incrinata e sembra stranamente affezionarcisi.",
	},
	["cls.rogue.muse.w29.purse.009"] = {
		"Quasi tutte le borse pendono da un nodo che il padrone ha stretto una volta e non ha più guardato. Quel nodo è tutta la serratura.",
		"Il laccio di una borsa è una serratura che nessuno considera tale. Un nodo fatto alla buona, ed è come lasciare la porta socchiusa.",
	},
	["cls.rogue.muse.w29.purse.010"] = {
		"La moneta non pesa niente. Quello che ho preso insieme a lei pesa un po' di più, e me lo porto dietro più a lungo.",
		"Alleggerire una tasca è un lavoro leggero. Leggera è la moneta. Il resto è un piccolo disagio gelido che ho deciso di tenermi, per non diventare mai {g:sbadato|sbadata}.",
	},
	["cls.rogue.muse.w29.purse.011"] = {
		"La tasca migliore è quella di chi sta spiegando qualcosa. Nessuno sorveglia la tasca mentre ha ragione.",
		"Chi discute è spalancato. L'orgoglio occupa tutto lo spazio dove prima stava la prudenza.",
	},
	["cls.rogue.muse.w29.purse.012"] = {
		"Quello che si cava dalle tasche è poco. Qualche spicciolo, una crosta di pane, un anello da quattro soldi. Il lavoro onesto rende di più, ed è la cosa più imbarazzante che io sappia.",
		"Svuota tasca dopo tasca e guadagnerai comunque meno di una taglia decente. Questo, all'inizio, non te lo dice nessuno.",
	},
	["cls.rogue.muse.w29.purse.013"] = {
		"Frugare i caduti è come vuotare tasche senza l'abilità. Lo faccio lo stesso, lo fanno tutti. Ma non lo conto come mestiere.",
		"Frugare tra le cose di un nemico caduto non richiede nessun talento. Sfilare una borsa a uno vivo: quello è il mestiere.",
	},
	["cls.rogue.muse.w29.purse.014"] = {
		"La maggior parte di quello che sfilo non mi serve. Lo prendo per dimostrare che le mani si ricordano ancora. Non è un buon motivo, e lo so.",
		"Metà di quello che sottraggo non lo voglio nemmeno. È il fare che è difficile lasciare, non l'avere.",
	},
	["cls.rogue.muse.w29.purse.015"] = {
		"si esercita sul proprio zaino, infilando una mano sotto la patta e ritirandola così piano che la fibbia non si muove nemmeno.",
		"sfila una moneta dalla propria borsa senza guardare, la rimette, la sfila di nuovo, come altri tamburellerebbero con le dita.",
	},
	["cls.rogue.muse.w29.purse.016"] = {
		"La moneta sfilata da una tasca conserva ancora il tepore di qualcuno. La spendo in fretta, prima che si raffreddi e cominci a sembrarmi mia.",
		"Uno spicciolo appena uscito dalla tasca di uno sconosciuto ne conserva per un attimo il tepore. È quanto di più vicino a una stretta di mano mi capiti.",
	},
	["cls.rogue.muse.w29.purse.017"] = {
		"Mai da chi sta davanti a una tomba. Mai da chi conta gli spiccioli due volte. Certe tasche sono sacre, qualunque cosa ne pensino i maestri.",
		"C'è un elenco di persone che non derubo. È più lungo di quello delle persone che derubo, e mi dicono che non fa bene agli affari.",
	},
	["cls.rogue.muse.w29.purse.018"] = {
		"Tagliare il laccio di una borsa è roba grossolana. Scioglierlo è arte. Ma niente batte il malcapitato che la posa per indicare qualcosa.",
		"Il coltello è per i dilettanti e il nodo per gli artisti, ma le borse migliori sono quelle posate su un banco per un momento.",
	},
	["cls.rogue.muse.w29.purse.019"] = {
		"Tante tasche custodiscono una lettera mai spedita. Piegata, ripiegata, morbida come stoffa nelle pieghe. Quelle le rimetto a posto.",
		"Una lettera mai spedita, consumata a forza di tirarla fuori e rileggerla. Credo che mezzo mondo ne porti una addosso, e io non ne ho mai tenuta una.",
	},
	["cls.rogue.muse.w29.purse.020"] = {
		"Quasi tutti portano addosso un portafortuna. Una zampa di coniglio, un chiodo storto, un sassolino di casa. Non ne ho mai preso uno. La fortuna rubata è la peggiore da portarsi dietro.",
		"I portafortuna restano nelle loro tasche. Qualunque fortuna esista al mondo, preferisco non farla arrabbiare con me.",
	},
	["cls.rogue.muse.w29.purse.021"] = {
		"Conta le chiavi alla cintura di qualcuno e sai che lavoro fa. Tante piccole: un dispensiere. Tre pesanti: un carceriere. Una sola appesa a un cordino sotto la camicia: qualcosa di personale.",
		"Al collo, su un cordino, una chiave sola dice più di un intero mazzo tintinnante al fianco. Il mazzo custodisce una dispensa. Il cordino custodisce un segreto.",
	},
	["cls.rogue.muse.w29.purse.022"] = {
		"Le guardie hanno sempre i dadi in tasca. Truccati, una volta su due. Anche la legge bara un po', quando si annoia.",
		"Guarda nelle tasche di una guardia qualsiasi e troverai dei dadi. Sono le uniche persone che conosco che giocano d'azzardo in servizio e lo chiamano vigilanza.",
	},
	["cls.rogue.muse.w29.purse.023"] = {
		"I mercanti girano con due borse: una magra da mostrare e una grassa in un posto scomodo. Il posto scomodo è sempre lo stesso.",
		"Un mercante che paga da una borsa magra ne ha una grassa legata dove nessuna persona per bene guarderebbe. Per fortuna nessuno mi ha mai chiesto di essere una persona per bene.",
	},
	["cls.rogue.muse.w29.purse.024"] = {
		"Più il viandante è povero, più roba si porta addosso. Una vita intera in due tasche: ecco qualcuno da lasciare in pace.",
		"I ricchi portano poco con sé: le loro cose stanno in casa. Sono quelli con tutto cucito dentro la giubba ad avere di più da perdere.",
	},
	["cls.rogue.muse.w29.purse.025"] = {
		"Le tasche degli studiosi sono inchiostro e briciole. Quelle dei minatori, una polvere di roccia che non va più via. I soldati portano una cote e qualcosa di casa.",
		"Nella tasca del grembiule di un cuoco ci sono sale e un coltellino. In quella di un contadino, semi: sempre qualche seme, non si sa mai.",
		"I cacciatori portano carne secca e una corda d'arco di ricambio. Gli scrivani, ceralacca e tre tipi di pennino.",
	},
	["cls.rogue.muse.w29.purse.026"] = {
		"si tasta le tasche nell'ordine in cui le proverebbe un ladro, e sposta le monete nell'ultima.",
		"saggia le proprie tasche con un tocco leggero da ladro, poi sposta qualche moneta in una cucitura più sicura, per nulla {g:convinto|convinta} del risultato.",
	},
	["cls.rogue.muse.w29.purse.027"] = {
		"Una tasca non è che una serratura che si è scordata di chiudersi.",
		"Le tasche. Sacchetti pieni di fiducia.",
	},
	["cls.rogue.muse.w29.purse.028"] = {
		"Una borsa aperta lasciata su un tavolo mi fa prudere le dita come una ferita che si rimargina. Mi siedo sulle mani, ed è più difficile di qualsiasi serratura.",
		"Le monete incustodite sono una prova, e io detesto le prove che mi impongo da me.",
	},
	["cls.rogue.muse.w29.purse.029"] = {
		"intreccia le dita e le tiene ferme, come chi tiene al guinzaglio corto un cane irrequieto.",
		"giunge le mani con decisione, come se avessero idee proprie da tenere d'occhio.",
	},
	["cls.rogue.muse.w29.purse.030"] = {
		"Le commissioni normali sono difficili. Compro il pane come chiunque, e una parte di me ha già capito dove il fornaio tiene l'incasso.",
		"Dal fornaio pago, sorrido, conto il resto. E per tutto il tempo una parte di me registra che il cassetto dell'incasso si inceppa.",
	},
	["cls.rogue.muse.w29.purse.031"] = {
		"La tasca che conta non è mai quella ovvia. Cuciture interne, un falso orlo, il risvolto di uno stivale. La gente si crede furba, e lo è tutta negli stessi posti.",
		"Anche le tasche nascoste hanno una forma. Una cucitura troppo spessa, un orlo che cade storto. La stoffa chiacchiera, se sai ascoltarla.",
	},
	["cls.rogue.muse.w29.purse.032"] = {
		"cuce una tasca stretta nella fodera di una manica, con punti piccoli, regolari, del tutto anonimi.",
		"spezza un filo coi denti e liscia una tasca interna appena cucita, perché nemmeno un ladro la trovi. Soprattutto un ladro.",
	},
	["cls.rogue.muse.w29.purse.033"] = {
		"Il giorno in cui qualcuno mi sfila la borsa andrò su tutte le furie per un attimo, poi gli offrirò da bere e gli chiederò come ha fatto.",
		"Se mai qualcuno riuscirà a svuotarmi una tasca, mi arrabbierò per poco. Poi vorrò delle lezioni.",
	},
	["cls.rogue.muse.w29.purse.034"] = {
		"fa passare una moneta da una manica all'altra e ritorno, con tale scioltezza che le mani non sembrano mai incontrarsi.",
		"fa sparire una moneta nel palmo, mostra la mano vuota e la ritira fuori dall'altra manica, per un pubblico di nessuno.",
	},
	["cls.rogue.muse.w29.purse.035"] = {
		"allenta il laccio della propria borsa, lo rifà con un nodo difficile da sciogliere e dà uno strattone per esserne {g:sicuro|sicura}.",
		"riannoda due volte i lacci di una borsa da cintura, il secondo nodo più strano del primo, e pare compiacersi di quanto sia scomodo.",
	},
	["cls.rogue.muse.w29.purse.036"] = {
		"Dita leggere, coscienza pesante. Sulla seconda ci sto lavorando.",
		"Mani svelte, rimorsi lenti. Ma i rimorsi arrivano sempre.",
	},
	["cls.rogue.muse.w29.troll.001"] = {
		"Mezza giornata tra i rami per un solo buon momento: così aspettano i cacciatori della giungla della mia gente. Il mestiere che gli altri chiamano nuovo è la cosa più antica che un troll conosca.",
		"Molto prima che qualcuno lo chiamasse mestiere da furfante, i troll stavano distesi sui rami sopra i sentieri della giungla, ad aspettare. Solo che non gli abbiamo mai dato un nome elegante.",
	},
	["cls.rogue.muse.w29.troll.002"] = {
		"I Darkspear furono cacciati da un'isola all'altra prima che il Capoguerra ci trovasse. Una piccola tribù in fuga impara presto a colpire una volta e a essere altrove prima che arrivi la risposta.",
		"Inseguita sul mare, in minoranza su ogni costa: la storia della mia tribù è il mestiere che pratico. Colpire, dileguarsi, sopravvivere per colpire un'altra volta.",
		"Isola dopo isola, costa dopo costa, sempre dalla parte più debole. Per i Darkspear sopravvivere non ha mai voluto dire resistere: voleva dire non trovarsi dove cadeva il colpo.",
	},
	["cls.rogue.muse.w29.troll.003"] = {
		"Un cacciatore di teste della tribù può restare al limite di una radura per ore senza un fremito, dicono gli anziani. La caccia alle teste non è la mia via. La pazienza, però, gliel'ho presa in prestito.",
		"Dei cacciatori di teste Darkspear tutti lodano il lancio. Pochi notano quanto aspettano prima di lanciare. È quella la parte che studio.",
	},
	["cls.rogue.muse.w29.troll.004"] = {
		"I troll lanciano bene. Lance, asce, coltelli, insulti. I coltelli sono gli unici che gli addestratori mi lasciano provare di proposito.",
		"Il braccio di un troll è fatto per lanciare, dicono i cacciatori, e non ho motivo di contraddirli. Un coltello che lascia la mia mano resta la cosa più naturale che faccio.",
		"Dai a un troll qualunque cosa con una punta e un po' di peso, e troverà un bersaglio. Io preferisco quelli che non vedono mai la mano muoversi.",
	},
	["cls.rogue.muse.w29.troll.005"] = {
		"Ai loa piace il cacciatore astuto più di quello chiassoso, dicono gli stregoni della tribù. Non chiedo loro granché. Cerco solo di fare il genere di lavoro che guarderebbero sogghignando.",
		"Alcuni loa sono imbroglioni anche loro, raccontano le vecchie storie. Se guardano il mio lavoro, spero che almeno uno se la rida.",
	},
	["cls.rogue.muse.w29.troll.006"] = {
		"Stipiti, rami bassi, travi di taverna. La mia gente cresce alta, e i furfanti alti passano metà della vita piegati in due. Si scopre che è un'ottima postura per il mestiere.",
		"Nessuno si aspetta che qualcuno della mia statura sia proprio quello che non ha notato. La mole di un troll è un travestimento che funziona al contrario.",
	},
	["cls.rogue.muse.w29.troll.007"] = {
		"Cappuccio contro zanne. Zanne contro cappuccio. Tutti i giorni, la stessa lite.",
		"Chi disegna i cappucci non ha mai conosciuto un troll.",
	},
	["cls.rogue.muse.w29.troll.008"] = {
		"Vol'jin è un cacciatore d'ombre, e si fida di chi si muove in silenzio. Quando la tribù ha bisogno di occhi da qualche parte, sono quelli come me a partire.",
		"Il nostro capo cammina con gli spiriti e vede più di quanto dica. Un furfante Darkspear serve Vol'jin nello stesso modo: vedere molto, dire poco.",
	},
	["cls.rogue.muse.w29.troll.009"] = {
		"Guarda un raptor che bracca. Testa dritta, coda ferma, ogni passo calcolato. I troll li cavalcano da tanto tempo; qualcuno di noi ha anche imparato a camminare come loro.",
		"Un raptor a caccia tiene la testa perfettamente immobile mentre il corpo si muove sotto. Ci ho messo parecchio a imitarlo, e ci sono quasi.",
		"I raptor non caricano fino agli ultimi passi. Prima è tutto uno scivolare lento, a testa ferma. È la migliore lezione di avvicinamento che conosca.",
	},
	["cls.rogue.muse.w29.troll.010"] = {
		"I troll della foresta dell'antico impero Amani combatterono gli elfi dalle cime degli alberi per secoli, raccontano le storie. La mia tribù non è Amani, ma ogni troll ritrova quel genere di guerra nei racconti dei vecchi.",
		"Nei racconti più antichi, i cacciatori troll colpivano gli elfi dai rami e sparivano prima che le frecce rispondessero. Gli imperi sono caduti. Il trucco dei rami no.",
	},
	["cls.rogue.muse.w29.troll.011"] = {
		"Calma, mon. Un troll che ti sorride è solo un troll che ti sorride. Quasi sempre.",
		"Non badare a me, mon. Solo qualcuno di alto con le dita lunghe che si riposa un po'.",
	},
	["cls.rogue.muse.w29.troll.012"] = {
		"Le lunghe braccia di un troll arrivano a una borsa alla cintura da un passo più lontano di quanto chiunque si aspetti. Le tasche non sanno quanto arriva lontano un Darkspear.",
		"Un troll sfila un borsello da un passo e mezzo di distanza. La gente sorveglia lo spazio che crede vicino. Il nostro è più largo.",
	},
	["cls.rogue.muse.w29.troll.013"] = {
		"I vecchi dardi della tribù erano intinti nei veleni della giungla molto prima che un mercante vendesse una fiala. Quando un troll sceglie questo mestiere, le mani ricordano qualcosa che la testa non ha mai imparato.",
		"Cerbottane e dardi intinti sono un'antica arte troll, dicono gli stregoni della tribù. I veleni nella borsa di un furfante sono solo il ramo più giovane di un albero molto vecchio.",
		"I troll intingevano dardi quando gli altri popoli affilavano ancora bastoni, si vantano gli stregoni della tribù. Una fiala nella borsa di un furfante è, in un certo senso, l'eredità di tutto un popolo.",
	},
	["cls.rogue.muse.w29.troll.014"] = {
		"Gli anziani Darkspear dicono che il veleno va trattato con rispetto, mani pulite e nessuno a guardare. Ogni volta che tiro fuori una fiala rispetto tutte e tre le regole.",
		"Tra i troll il veleno non è un imbroglio. È uno strumento da cacciatore, antico quanto la lancia. Ungo un filo con la stessa calma che la mia gente mette in un dardo.",
	},
	["cls.rogue.muse.w29.troll.015"] = {
		"allunga lentamente un lungo braccio, come per misurare la distanza da qualcosa di invisibile, poi lo ritira con una soddisfazione silenziosa.",
		"tende il braccio fino in fondo, quanto può tenderlo un troll, e sfiora l'aria con un dito, come a segnare dove si troverebbe la cintura di uno sconosciuto distratto.",
	},
	["cls.rogue.muse.w29.troll.016"] = {
		"Le Echo Isles sono appena al largo, abbastanza vicine da vederle da Sen'jin, e per ora irraggiungibili. Tengo da parte un piccolo piano per loro, come si tiene un coltello per un'occasione speciale.",
		"Casa è un anello di isole che la tribù ha dovuto lasciare. Finché non torneremo, il mestiere è un modo per restare all'erta e avere qualcosa da fare.",
	},
	["cls.rogue.muse.w29.troll.017"] = {
		"Tra i troll, un bel trucco vale le stesse risate di una bella caccia. Gli orchi aggrottano la fronte davanti al mio mestiere. La mia gente mi chiede solo come ho fatto.",
		"Gli orchi si tormentano chiedendosi se la via nascosta sia onorevole. Ai troll interessa solo se ha funzionato, e se c'era da ridere.",
		"Chiedi a un orco del mio mestiere e ti farà un discorso sull'onore. Chiedilo a un troll e avrai un sogghigno e una storia su un sandalo sparito.",
	},
	["cls.rogue.muse.w29.troll.018"] = {
		"si abbassa sui talloni, le lunghe braccia sciolte, e si fa così immobile che solo il lento volgersi del viso tra le zanne rivela che osserva qualcosa.",
		"si appoggia sui talloni con un'agevole pazienza da troll, le mani a penzoloni tra le ginocchia, e il volto che segue lentamente qualcosa di indefinito.",
	},
	["cls.rogue.muse.w29.troll.019"] = {
		"A Stranglethorn, raccontano, i sacerdoti Gurubashi cercano di risvegliare Hakkar. Se ci riescono, servirà ogni troll capace di muoversi senza farsi vedere, e io voglio esserci.",
		"Un dio del sangue che si agita sotto Zul'Gurub è un problema dei troll prima che di chiunque altro. Fra tutte le mani silenziose della tribù, vorrei che le mie fossero tra le più ferme.",
	},
	["cls.rogue.muse.w29.troll.020"] = {
		"Pazienza da felino, braccia da troll, e le buone maniere di nessuno dei due.",
		"I cacciatori della tribù lo dicono sempre: chi aspetta, mangia.",
	},
	["cls.rogue.muse.w29.troll.021"] = {
		"Le ferite dei troll si chiudono in fretta, e questo rende imprudenti alcuni della mia gente. Un buon furfante della tribù si scansa lo stesso, come se la sua carne guarisse lenta come quella di chiunque.",
		"Guarire in fretta è un dono e una trappola. I Darkspear che ci fanno troppo affidamento smettono di togliersi di mezzo, e un giorno la ferita è più grande del dono.",
	},
	["cls.rogue.muse.w29.troll.022"] = {
		"I cacciatori d'ombre della tribù camminano tra i vivi e gli spiriti. Il mio lavoro è più semplice del loro. Eppure sono gli unici che non mi chiedono mai perché l'ho scelto.",
		"Non ho spiriti che mi sussurrano, la via dei cacciatori d'ombre non è la mia. Ma quando uno di loro mi guarda, lo fa con il cenno di chi sa quanto costa la pazienza.",
	},
	["cls.rogue.muse.w29.troll.023"] = {
		"fa scorrere distrattamente il pollice lungo una zanna, cercando scheggiature con la stessa cura che riserva a un filo affilato.",
		"batte un'unghia contro una zanna e ascolta il debole schiocco, come se fosse una serratura pronta a rispondere.",
	},
	["cls.rogue.muse.w29.troll.024"] = {
		"Ai Darkspear gli orchi hanno dato una casa in Durotar, e la tribù ripaga con le lance. Un furfante troll ripaga con ciò che le lance non sanno fare: sapere dove dorme il nemico.",
		"L'Orda ha accolto una tribù che non aveva più un posto dove andare. Io pago la mia parte di quel debito in informazioni, che all'Orda mancano sempre.",
		"Durotar ha dato alla mia tribù una costa su cui fermarsi. Io do all'Orda un paio d'occhi nei posti dove i suoi stendardi non possono arrivare.",
	},
	["cls.rogue.muse.w29.troll.025"] = {
		"La mia gente perdona quasi tutto a un bel trucco. Un trucco che fa ammazzare uno della tribù, mai. È su quel confine che cammino.",
		"Tra i troll l'astuzia si ammira; l'astuzia alle spalle di un altro troll si ricorda a lungo. Sto attento a non finire dalla parte sbagliata.",
	},
	["cls.rogue.muse.w29.troll.026"] = {
		"I murloc hanno cacciato la mia tribù da più di una spiaggia, ammettono gli anziani quando credono che nessuno ascolti. Ho imparato a rispettare qualunque cosa riesca a prendere di sorpresa un troll.",
		"Se vuoi imparare l'imboscata, studia i murloc. Nessuno ama ammetterlo, ma hanno colto i Darkspear alla sprovvista più volte di quante la tribù voglia contare.",
	},
	["cls.rogue.muse.w29.troll.027"] = {
		"So tacere in zandali e in orchesco. Il comune, invece, faccio finta di non capirlo.",
		"Il silenzio è uguale in ogni lingua. Perfino in zandali, che di suo è una lingua chiassosa.",
	},
	["cls.rogue.muse.w29.troll.028"] = {
		"La giungla insegna che il cacciatore sull'albero è a sua volta cacciato da qualcosa su un albero più alto. Un furfante troll non dimentica mai di guardare in alto.",
		"A Sen'jin i cacciatori dicono che la prima regola di un'imboscata è guardare sopra di te, nel caso qualcuno abbia avuto la stessa idea. Io guardo, ogni volta.",
		"Nella giungla ogni ramo può nascondere un altro cacciatore paziente. Per questo i troll guardano prima in alto e poi in basso.",
	},
	["cls.rogue.muse.w29.troll.029"] = {
		"soppesa un piccolo coltello sul palmo aperto, lo inclina verso la punta delle dita e annuisce, come i cacciatori Darkspear valutano una lancia prima di un tiro lungo.",
		"bilancia un piccolo coltello su due lunghe dita, gli occhi socchiusi, giudicandone il lancio come i cacciatori della tribù giudicano una lancia.",
	},
	["cls.rogue.muse.w29.troll.030"] = {
		"si lascia sfuggire una bassa risatina da troll per qualche pensiero privato, poi la soffoca dietro una mano lunga con un'occhiata colpevole intorno.",
		"ridacchia piano per qualcosa che nessun altro vede, un suono profondo e rotondo da troll, che tiene a freno quasi subito.",
	},
	["cls.rogue.muse.w29.troll.031"] = {
		"Molti Darkspear rivolgono una parola ai loa prima di una caccia. Io la dico prima di un lavoro delicato. Non è una richiesta, solo un modo per far sapere loro dove guardare.",
		"Ogni tanto borbotto una parola ai loa, prima della parte difficile. Non chiedo aiuto. Li invito soltanto a guardare.",
	},
	["cls.rogue.muse.w29.tumbler.001"] = {
		"I grimaldelli tornano nel rotolo sempre nello stesso ordine: uncino, rastrello, quello sottile, quello piegato. Allungo la mano senza guardare e trovo quello giusto.",
		"Tengo i ferri in un ordine fisso, così la mano che fruga nel rotolo non deve mai pensarci.",
		"Prima l'uncino, poi il rastrello, poi quello sottile. Un rotolo in ordine è un rotolo veloce.",
	},
	["cls.rogue.muse.w29.tumbler.002"] = {
		"srotola una striscia di cuoio su un ginocchio, conta con la punta di un dito i ferri che contiene e la riavvolge, {g:soddisfatto|soddisfatta}.",
		"dispone in fila una serie di ferri sottili, li sfiora uno a uno col pollice e li ripone nello stesso identico ordine.",
	},
	["cls.rogue.muse.w29.tumbler.003"] = {
		"Ormai i fabbri vendono chiavi universali, d'argento, d'oro e di metalli più rari. Un mestiere intero battuto sul prezzo da un pezzo di metallo e un martello.",
		"In qualche fucina c'è un fabbro che batte una chiave capace di aprire quello che apro io. Cerco di non prenderla sul personale.",
	},
	["cls.rogue.muse.w29.tumbler.004"] = {
		"Gli ingegneri aprono i forzieri con una carica esplosiva e la chiamano arte. Chiedete al contenuto cosa ne pensa.",
		"Far saltare il coperchio non è aprire una serratura. È solo un modo molto rumoroso di arrendersi.",
	},
	["cls.rogue.muse.w29.tumbler.005"] = {
		"Tutto sta nella tensione. Troppa e non si muove niente, troppo poca e ricade tutto. A pensarci, quasi tutto nella vita funziona così.",
		"Una pressione lieve sulla leva, più lieve di quanto sembri ragionevole. Le serrature puniscono la mano pesante, proprio come le persone.",
	},
	["cls.rogue.muse.w29.tumbler.006"] = {
		"solleva all'altezza dell'occhio un grimaldello piegato, lo guarda storto e lo raddrizza con pazienza tra due unghie.",
		"lima una sbavatura sulla punta di un ferro con colpi lenti e pazienti, saggiandola sul pollice dopo ognuno.",
	},
	["cls.rogue.muse.w29.tumbler.007"] = {
		"Il rumore peggiore del mestiere è un ferro che si spezza dentro una serratura. Metà è ancora lì dentro, e la serratura lo sa.",
		"Spezzi un grimaldello nella toppa e hai regalato un ricordino alla serratura, e a te un'ora buona di pesca per recuperarlo.",
	},
	["cls.rogue.muse.w29.tumbler.008"] = {
		"Gli scrigni promettono tanto. Un tintinnio pesante, un coperchio decorato, e dentro: quattro monete d'argento e un anello che nessuno vuole.",
		"Ogni scrigno tintinna come un tesoro. Quasi tutti mentono.",
		"Più lo scrigno è bello, più triste è il rame che contiene. Ho smesso di lasciarmi incantare dalle incisioni.",
	},
	["cls.rogue.muse.w29.tumbler.009"] = {
		"Aprirlo per te? Certo. Prima dimmi cosa c'è dentro, così so che è davvero tuo.",
		"Te lo apro volentieri. Dimmi solo cosa speri di trovarci, per mio divertimento.",
	},
	["cls.rogue.muse.w29.tumbler.010"] = {
		"I maestri tengono serrature d'esercizio, graffiate e sbiadite intorno alla toppa da tutte le mani maldestre a cui hanno insegnato.",
		"In qualche sala d'addestramento c'è una serratura d'esercizio che porta ancora i miei graffi, insieme a quelli di tutti gli altri.",
	},
	["cls.rogue.muse.w29.tumbler.011"] = {
		"Le serrature dei nani sono pesanti e oneste: ti combattono a viso aperto. Quelle degli gnomi sono piene di molle che sembrano ridere di te.",
		"Ogni popolo costruisce le serrature come costruisce tutto il resto. I nani le fanno testarde, gli gnomi furbe, i goblin economiche, con la chiave venduta a parte.",
	},
	["cls.rogue.muse.w29.tumbler.012"] = {
		"percorre con la punta di un dito il bordo del coperchio prima di toccare la serratura, cercando un filo, un ago, qualunque cosa non dovrebbe esserci.",
		"sbircia di sbieco dentro una toppa, come si guarderebbe in fondo a un pozzo, prima di avvicinarci qualsiasi attrezzo.",
	},
	["cls.rogue.muse.w29.tumbler.013"] = {
		"Un ago nascosto in una toppa è l'idea più meschina che sia mai venuta in mente a qualcuno. Qualcuno si è seduto a tavolino e ha deciso di fare male a chi sarebbe venuto dopo.",
		"I forzieri con l'ago nella serratura mi offendono più di quelli con le guardie. La guardia, almeno, deve restare sveglia.",
	},
	["cls.rogue.muse.w29.tumbler.014"] = {
		"Non fare così. Ho conosciuto le tue cugine, e alla fine hanno ceduto tutte.",
		"Non sei furba quanto chi ti ha costruita. Nessuna di voi lo è mai.",
	},
	["cls.rogue.muse.w29.tumbler.015"] = {
		"I grimaldelli arrugginiscono prima dei coltelli, perché sono più sottili. Una goccia d'olio, uno straccio asciutto, e mai lasciarli in una tasca umida.",
		"L'acciaio sottile non perdona niente. Un puntino di ruggine su un ferro e striscia come uno stivale nel fango.",
	},
	["cls.rogue.muse.w29.tumbler.016"] = {
		"Un forziere ricco con una serratura da poco è una confessione: a qualcuno importava come appariva, non come teneva.",
		"Quercia intagliata, angoli d'ottone e una serratura di latta che un bambino aprirebbe a forza di insistere. Il padrone ha comprato l'aria della sicurezza, e ha avuto esattamente quella.",
	},
	["cls.rogue.muse.w29.tumbler.017"] = {
		"appoggia l'orecchio a un coperchio, lo picchietta una volta con una nocca e ascolta come risponde.",
		"bussa due volte sul fianco di una cassetta e ascolta il vuoto all'interno, come se potesse confessare cosa contiene.",
	},
	["cls.rogue.muse.w29.tumbler.018"] = {
		"Non tutte le serrature tengono fuori i ladri. Alcune tengono dentro qualcosa. Ho imparato a chiedermi quale delle due, prima di cominciare.",
		"Certi forzieri sono chiusi per il bene del mondo, non del padrone. Quelli li studio due volte, e a volte li lascio stare.",
	},
	["cls.rogue.muse.w29.tumbler.019"] = {
		"Quando una serratura cede non è che si apra: smette di rifiutare. La leva gira di un capello, e il resto è cortesia.",
		"Il cedimento, quando arriva, è minuscolo: un ammorbidirsi sotto la leva, come una presa che decide di mollare.",
	},
	["cls.rogue.muse.w29.tumbler.020"] = {
		"Non sto forzando niente. Sto chiedendo alla serratura un secondo parere.",
		"Scassinare? Ma no. Aiuto solo questo coperchio a ricordarsi come si apre.",
	},
	["cls.rogue.muse.w29.tumbler.021"] = {
		"Le cassette militari nelle vecchie rovine sono le peggiori da aprire. Una camicia di ricambio, un pettine, una lettera piegata stretta. Chi le possedeva non tornerà a prendere niente.",
		"I bauli ammaccati lasciati nei posti deserti custodiscono le cose più piccole: un pettine, un calzino, un animaletto intagliato. Li apro, e poi lascio passare un momento.",
	},
	["cls.rogue.muse.w29.tumbler.022"] = {
		"posa una cassetta ostinata, la fulmina con lo sguardo e la riprende in mano, a quanto pare incapace di lasciare a metà la contesa.",
		"rigira e rigira una piccola cassetta chiusa, come un indovinello che l'abbia {g:offeso|offesa} di persona.",
	},
	["cls.rogue.muse.w29.tumbler.023"] = {
		"Ogni cassetta che apro insegna alle dita qualcosa che poi non si prendono la briga di dirmi. Mi accorgo solo, più avanti, che una serratura difficile ha smesso di esserlo.",
		"L'abilità cresce nelle dita, non nella testa. Un giorno una serratura che mi aveva battuto si arrende e basta, e non saprei dire cosa sia cambiato.",
	},
	["cls.rogue.muse.w29.tumbler.024"] = {
		"Arnesi da scasso venduti apertamente al banco, con tanto di ricevuta se la chiedi. Il mondo è più strano di qualsiasi gilda.",
		"Ho comprato i miei ferri da un mercante rispettabilissimo che mi ha augurato buon viaggio. Nemmeno una domanda.",
	},
	["cls.rogue.muse.w29.tumbler.025"] = {
		"Piano. Piano. Eccoti qua.",
		"Zitta, adesso. Quasi. Quasi. Ecco.",
		"Con calma, con calma. Brava.",
	},
	["cls.rogue.muse.w29.tumbler.026"] = {
		"Ogni tanto incontro una serratura fatta così bene che aprirla sembra una scortesia. Lo faccio lo stesso, ma mi tolgo un cappello immaginario davanti a chi l'ha costruita.",
		"Una serratura davvero bella meriterebbe un pubblico. Invece ha soltanto me, che ammiro il lavoro mentre lo disfo.",
	},
	["cls.rogue.muse.w29.tumbler.027"] = {
		"richiude a chiave una cassetta ormai vuota, con cura, per un senso dell'ordine che nessuno {g:gli|le} riconoscerà mai.",
		"chiude un coperchio vuoto e rimette la serratura com'era, come se la cassetta avesse diritto alla sua dignità.",
	},
	["cls.rogue.muse.w29.tumbler.028"] = {
		"Metà dei briganti sulle strade si porta dietro una cassetta chiusa e nessuno ne ha la chiave. C'è un fabbro di serrature, chissà dove, che se la passa benissimo.",
		"Un bandito che si trascina una cassetta che non sa aprire, e la difende con la vita. C'è una specie di fede triste, in questo.",
	},
	["cls.rogue.muse.w29.tumbler.029"] = {
		"Con certe serrature perdo. Le metto giù, mi allontano e torno con le dita più fresche. Non è una sconfitta, se la serratura è ancora lì la volta dopo.",
		"Perdere contro una serratura è permesso. Forzarla no. La forza è quello che si usa quando si è smesso di ascoltare.",
	},
	["cls.rogue.muse.w29.tumbler.030"] = {
		"si infila dietro l'orecchio un pezzetto di fil di ferro rigido, come uno scrivano fa con la penna, giusto per sicurezza.",
		"tiene un ricambio di fil di ferro piegato infilato in una cucitura della manica, e con un pizzico controlla che ci sia ancora.",
	},
	["cls.rogue.muse.w29.tumbler.031"] = {
		"I forzieri con la trappola mi hanno insegnato più umiltà di qualunque maestro. La insegnano in fretta, e sulle dita.",
		"Niente rende umili come un forziere che morde. Una puntura sul pollice, l'orgoglio ammaccato e una lezione che non servirà ripetere.",
	},
	["cls.rogue.muse.w29.tumbler.032"] = {
		"Tre serrature su una cassetta così piccola. Qualcuno non si fidava proprio di qualcun altro.",
		"Due serrature e una cinghia? Allora nascondi qualcosa di bello.",
	},
	["cls.rogue.muse.w29.tumbler.033"] = {
		"Fatto. Non dire alla cassetta quanto ci ho messo.",
		"Aperta. Non parliamo di quanto ci è voluto.",
		"Ecco. Nessuno deve sapere dei primi tre tentativi.",
	},
	["cls.rogue.muse.w29.tumbler.034"] = {
		"Cassetta tra le ginocchia, gomiti sulle cosce, testa piegata verso l'orecchio buono. Ogni serratura che ho aperto l'ho aperta in quella stessa posa sgraziata.",
		"C'è una postura apposta: ginocchia su, cassetta in basso, spalle curve. Da lontano sembra dolore. È solo concentrazione.",
	},
	["cls.rogue.muse.w29.tumbler.035"] = {
		"Le vecchie fortezze sono piene di porte la cui chiave è morta con qualcuno. Per quelle porte, sono la cosa più vicina a un erede.",
		"Certe porte delle vecchie rocche aspettano la loro chiave da molto tempo. Dovranno accontentarsi di me.",
	},
	["cls.rogue.muse.w29.tumbler.036"] = {
		"fa un piccolo cenno del capo a una serratura che ha finalmente ceduto, come a un avversario che si è battuto bene.",
		"saluta con un breve inchino del capo un coperchio che si è infine arreso, come si rende omaggio a un degno rivale.",
	},
	["cls.rogue.muse.w29.tumbler.037"] = {
		"La cassetta più furba che riesca a immaginare non ha nessuna toppa. Di sicuro qualche gnomo l'ha già costruita, ed è contentissimo.",
		"Vivo nel timore discreto dello gnomo che un giorno costruirà una cassetta senza alcuna toppa.",
	},
	["cls.rogue.muse.w29.tumbler.038"] = {
		"Prima di toccare una serratura guardo sotto il sasso piatto più vicino. Funziona più spesso di quanto sarebbe dignitoso ammettere.",
		"Per ogni serratura che ha bisogno dei miei ferri ce n'è un'altra con la chiave sotto lo zerbino. Controllo prima lo zerbino. L'orgoglio è per chi ha tempo da perdere.",
	},
	["cls.rogue.muse.w29.tumbler.039"] = {
		"So indovinare cosa c'è in uno scrigno dal peso, con uno scarto di poche monete d'argento. È un talento inutile, e me ne vanto parecchio.",
		"Soppesarlo sul palmo, scuoterlo, ascoltare. Monete, un anello, un sassolino avvolto in un panno: di solito ci azzecco, e di solito sono monete.",
	},
	["cls.rogue.muse.w29.tumbler.040"] = {
		"Le serrature vecchie non sono furbe, sono rigide. Una goccia d'olio, un po' di tempo perché penetri, poi una mano gentile. Come svegliare un vecchio cane.",
		"Le serrature arrugginite non chiedono abilità. Chiedono pazienza e olio, e qualche parola gentile, come un vecchio mulo.",
	},
	["cls.rogue.muse.w29.tumbler.041"] = {
		"Ogni serratura davanti a cui passo: potrei. Non lo faccio. Ma potrei.",
		"Potrei aprire metà delle porte che incontro. Non lo farò. Però è bello saperlo.",
	},
	["cls.rogue.muse.w29.tumbler.042"] = {
		"Guanti e serrature non vanno d'accordo. A ogni paio che possiedo ho tagliato la punta delle dita, e così sembrano più poveri di me.",
		"I guanti senza dita non sono una moda. Sono il patto tra un cuoio che protegge e una serratura che vuole essere sentita.",
	},
	["cls.rogue.muse.w29.tumbler.043"] = {
		"Niente brucia come aprire un forziere e trovare intorno alla toppa i graffi di un altro ladro, e dentro niente. Qualcuno più maldestro è arrivato prima.",
		"Su una serratura che mi interessava, i segni dei ferri di qualcun altro. Segni sgraziati, frettolosi. Eppure chi li ha lasciati è arrivato prima.",
	},
	["cls.rogue.muse.w29.tumbler.044"] = {
		"Una chiave conosce una serratura sola. Un grimaldello deve fare amicizia con tutte quelle che incontra. So bene quale dei due preferirei essere.",
		"Le chiavi sono fedeli a una porta sola. I grimaldelli sono dei farfalloni. Scopro di preferire i farfalloni.",
	},
	["cls.rogue.muse.w29.tumbler.045"] = {
		"infila un ferro nella toppa con la cura di chi cerca di infilare un ago su un carro in movimento.",
		"lavora una piccola serratura con movimenti del polso così minimi che quasi non si vedono, le labbra strette dall'attenzione.",
	},
	["cls.rogue.muse.w29.tumbler.046"] = {
		"Il mondo è disseminato di forzieri che non sono di nessuno: sotto una rupe, accanto a un fuoco spento, mezzo affondati nella riva di un fiume. Ho smesso di chiedermi di chi siano e tengo i ferri a portata di mano.",
		"Chi lascia un forziere chiuso a chiave sul ciglio di una strada e se ne va? Qualcuno, di continuo. Ho smesso di chiedermelo.",
	},
	["cls.rogue.muse.w29.tumbler.047"] = {
		"Un salvadanaio di latta, un bambino che ha perso la chiave e un ferro che sa esattamente cosa fare. Certi lavori li farei gratis, e infatti li faccio.",
		"Di tutto quello che queste mani aprono, la cosa migliore è la scatola di latta di un bambino la cui chiave è finita in un pozzo.",
	},
	["cls.rogue.muse.w29.tumbler.048"] = {
		"Il brutto sogno di ogni scassinatore: in ginocchio davanti a una toppa, a un passo dalla riuscita, e la porta si apre dall'interno.",
		"Resta in ginocchio davanti a una porta abbastanza a lungo e prima o poi qualcuno la aprirà dall'altra parte. Tieni pronta una storia. Meglio, due.",
	},
	["cls.rogue.muse.w29.tumbler.049"] = {
		"I graffi intorno a una toppa mi dicono come vive il padrone. Pochi e ordinati: una persona sobria. Una raggiera fitta: qualcuno che rientra barcollando.",
		"Una toppa lucida dice che la cassetta si apre spesso. Una opaca, incrostata, dice che quello che c'è dentro è stato dimenticato, o lo si evita.",
	},
	["cls.rogue.muse.w29.tumbler.050"] = {
		"Una casa si legge dai cardini. Se cigolano, il padrone vuole sentire la porta. Se sono oliati fino al silenzio, non vuole che la senta nessuno. Il secondo caso è più interessante.",
		"Un cardine che cigola è un guardiano che costa poco. Qualcuno ha scelto di non oliarlo, e io mi chiedo sempre perché.",
	},
	["cls.rogue.muse.w29.tumbler.051"] = {
		"osserva i cardini di una porta con più interesse della serratura, e sembra imparare qualcosa dal lato su cui sono montati.",
		"guarda da che parte si apre una porta prima ancora di guardarne la maniglia, e mette da parte la risposta senza dire niente.",
	},
	["cls.rogue.muse.w29.tumbler.052"] = {
		"Chiudi una porta a chiave e hai appeso un'insegna: qui dentro c'è qualcosa che vale.",
		"Niente fa pubblicità come un lucchetto.",
	},
	["cls.rogue.muse.w29.tumbler.053"] = {
		"Una semplice sbarra di legno di traverso alla porta batte qualsiasi serratura che conosca. Niente toppa, niente molle, niente con cui parlare. Solo un'asse a cui non importa niente.",
		"La serratura migliore del mondo è una trave calata dietro una porta. Non ha un meccanismo da ingannare né un'opinione da far cambiare.",
	},
	["cls.rogue.muse.w29.tumbler.054"] = {
		"trova in fondo a una tasca una vecchia chiave che non apre più niente, e la tiene lo stesso.",
		"rigira tra pollice e indice una vecchia chiave, di qualche porta che non esiste più, e la rimette in tasca.",
	},
	["cls.rogue.muse.w29.tumbler.055"] = {
		"Le porte mi si aprono dappertutto, in un modo o nell'altro. Nessuna è la mia.",
		"So superare quasi ogni porta del mondo. Su nessuna c'è il mio nome.",
	},
	["cls.rogue.muse.w29.tumbler.056"] = {
		"Prima di dire che una porta è chiusa a chiave, spingila. Tirala. Sollevala un poco. Quasi tutte le porte stanno solo facendo il broncio.",
		"Metà delle porte 'chiuse a chiave' che incontro sono solo gonfie nel telaio. Basta una spallata e una scusa.",
	},
	["cls.rogue.muse.w29.tumbler.057"] = {
		"La chiave è sotto il vaso. O sotto la pietra smossa accanto al gradino. O appesa a un gancio dietro l'imposta. In ogni angolo del mondo la gente nasconde le chiavi negli stessi cinque posti.",
		"Nessuno ha mai nascosto una chiave in un posto furbo. L'ha nascosta in un posto che crede furbo, ed è sempre lo stesso.",
	},
	["cls.rogue.muse.w29.tumbler.058"] = {
		"Basta premere una chiave nella cera morbida per il tempo di uno starnuto, e possiedi una copia della porta di qualcuno.",
		"Una chiave prestata per un momento è una chiave regalata per sempre, se c'è un grumo di cera morbida a portata di mano. Non ho mai capito perché la gente presti le chiavi.",
	},
	["cls.rogue.muse.w29.tumbler.059"] = {
		"Le chiavi stanno addosso, non appese a un chiodo vicino alla porta. Consiglio gratuito.",
		"Tieni le chiavi su di te. Su di te, non vicino a te.",
		"Una chiave appesa a un chiodo è una chiave prestata al mondo intero.",
	},
	["cls.rogue.muse.w29.tumbler.060"] = {
		"I diari hanno le serrature più fragili di tutte. Non ne ho mai aperto uno. Certe cose sono chiuse a chiave soprattutto per dire: per favore, no.",
		"La serratura di un diario è una richiesta educata fatta in ottone. La rispetto, e chi conosce il mio mestiere se ne stupisce.",
	},
	["cls.rogue.muse.w29.tumbler.061"] = {
		"pulisce una toppa dalla sporcizia con un fuscello attorcigliato, prima di tentare qualcosa di più raffinato.",
		"infila una scheggia di legno in una toppa per liberarla, poi esamina quello che ne esce come un guaritore che osserva una lingua.",
	},
	["cls.rogue.muse.w29.tumbler.062"] = {
		"passa in rassegna un anello di chiavi spaiate di provenienza ignota, alzandole una a una come se potessero dire di quale porta sentono la mancanza.",
		"fa tintinnare un mazzo di chiavi orfane e spaiate, lo mette da parte e lo riprende, senza decidersi a buttarne nemmeno una.",
	},
	["cls.rogue.muse.w29.tumbler.063"] = {
		"solleva un coperchio dello spessore di un'unghia e lo tiene così, in attesa, prima di aprirlo del tutto.",
		"alza piano un coperchio dal lato, tenendo la mano ben lontana dal davanti, come fa chiunque sia già stato punto una volta.",
	},
	["cls.rogue.muse.w29.tumbler.064"] = {
		"Ciao, serratura. Mi concedi questo ballo?",
		"Adesso siamo solo noi due, serratura. Fai la brava.",
	},
	["cls.rogue.muse.w29.unseen.001"] = {
		"La prima occhiata non è niente: scivola su tutto. È la seconda quella che guarda davvero. Non dare a nessuno un motivo per una seconda.",
		"Gli occhi sfiorano. Si fermano solo quando qualcosa s'impiglia. Tutto il mio lavoro sta nel non avere spigoli a cui uno sguardo possa agganciarsi.",
		"Un'occhiata è fortuna. Due sono una domanda. Tre, un problema.",
	},
	["cls.rogue.muse.w29.unseen.002"] = {
		"Non fissare mai la persona che stai evitando. Uno sguardo si sente, come uno spiffero sulla nuca. Guardale gli stivali, la spalla, qualunque altra cosa.",
		"Chi viene guardato se ne accorge. Non so come, ma se ne accorge. Così chi devo evitare lo osservo con la coda dell'occhio, e mai a lungo.",
	},
	["cls.rogue.muse.w29.unseen.003"] = {
		"Con le guardie me la cavo. Il problema sono i bambini. Nessuno gli ha ancora insegnato cosa ignorare.",
		"Ingannare una guardia, d'accordo. Ma un bambinetto? Vede tutto, e poi indica col dito.",
		"Cani, bambini e ubriachi fradici. Non gli sfugge niente, e nessuno gli crede.",
	},
	["cls.rogue.muse.w29.unseen.004"] = {
		"I gatti mi osservano come un professionista ne osserva un altro. Un gatto non l'ho mai ingannato, e ho smesso di prenderla sul personale.",
		"Un gatto sa sempre esattamente dove mi trovo, e non lo dice mai. Il miglior collega che avrò mai, e il meno utile.",
	},
	["cls.rogue.muse.w29.unseen.005"] = {
		"Non è mai il corpo a farsi vedere per primo. È il luccichio: una fibbia, un anello, il lucido di un occhio, un sorriso. I sorrisi li tengo per dopo.",
		"Tutto ciò che luccica fa la spia. Il metallo, il vetro, i denti. Ho imparato a sorridere a labbra chiuse.",
	},
	["cls.rogue.muse.w29.unseen.006"] = {
		"Di tutto quello che ho addosso, è il viso a prendere più luce. Il mento si abbassa, il cappuccio avanza, e le mani restano infilate dove nessuno le nota.",
		"La pelle è più chiara della stoffa, di qualunque colore sia. Un mento basso e un paio di guanti fanno per me più di qualsiasi mantello scuro.",
	},
	["cls.rogue.muse.w29.unseen.007"] = {
		"La gente non vede una persona. Vede la sagoma di una persona: una testa su due spalle. Spezza la sagoma e vedrà un mucchio di qualcosa.",
		"Gli occhi cercano una testa sulle spalle. Dagli invece un profilo bitorzoluto, e passano oltre.",
	},
	["cls.rogue.muse.w29.unseen.008"] = {
		"Mai fermarsi dove si diventa una sagoma contro qualcosa di più chiaro. Un crinale con il cielo aperto dietro, una porta illuminata, un muro pallido. È così che le persone diventano bersagli.",
		"Contro uno sfondo luminoso chiunque diventa una figurina ritagliata, netta come la carta. Io mi tengo sempre alle spalle qualcosa di più scuro e più fitto.",
	},
	["cls.rogue.muse.w29.unseen.009"] = {
		"ha l'abitudine di rallentare accanto a ogni candela, perché la fiammella non si pieghi a segnalarne il passaggio.",
		"passa accanto alle fiamme libere con un'andatura pigra, mai abbastanza svelta da farne inchinare una.",
	},
	["cls.rogue.muse.w29.unseen.010"] = {
		"Quello che l'angolo dell'occhio coglie è il movimento. Le forme le perdona. Così, al margine dello sguardo di chiunque, smetto di essere una cosa che si muove.",
		"Nessuno ha mai notato una cosa ferma con la coda dell'occhio. È il guizzo che vedono. I miei guizzi li tengo per quando si sono voltati.",
	},
	["cls.rogue.muse.w29.unseen.011"] = {
		"Quando una testa si gira, gli occhi restano ciechi per tutto il movimento. È il varco più breve che esista, e ho imparato ad attraversarlo.",
		"Guarda una guardia che volge lo sguardo da sinistra a destra. Mentre la testa ruota, gli occhi vedono solo una macchia confusa. In quella macchia io vivo per mezzo istante.",
	},
	["cls.rogue.muse.w29.unseen.012"] = {
		"Nessuno guarda in alto. Mai. Che non cambino.",
		"Si guarda avanti, a volte in basso, quasi mai in su. Il soffitto è la stanza più riservata di ogni casa.",
		"Travi, cornicioni, la cima di un armadio. Tutti vuoti, a sentire chiunque abbia controllato.",
	},
	["cls.rogue.muse.w29.unseen.013"] = {
		"Un cespuglio ti nasconde agli occhi. Un muro ti nasconde da tutto. Sappi dietro quale dei due ti trovi.",
		"Nascondersi e ripararsi non sono la stessa cosa. Una tenda fa l'una. La pietra fa tutte e due.",
	},
	["cls.rogue.muse.w29.unseen.014"] = {
		"gira verso l'interno una fibbia lucida della cintura, come altri girerebbero uno specchio contro il muro.",
		"spegne con un velo di fuliggine un fermaglio troppo lucido dell'equipaggiamento, poi lo tiene a distanza per vedere se ammicca ancora.",
	},
	["cls.rogue.muse.w29.unseen.015"] = {
		"Il vetro è una spia che lavora per tutte e due le parti. Una finestra mi mostra la stanza, e mostra me alla stanza. Non mi metto mai dove un vetro può vedermi.",
		"Le cose lucide ricambiano lo sguardo. Una finestra, un catino d'acqua ferma, un elmo lustrato su una mensola: ognuno è un occhietto che mi sono {g:scordato|scordata} di contare.",
	},
	["cls.rogue.muse.w29.unseen.016"] = {
		"Mai mettersi addosso niente che profumi. La gente dimentica le facce, ma i profumi se li ricorda.",
		"Il sapone ai fiori è per chi vuole farsi trovare.",
	},
	["cls.rogue.muse.w29.unseen.017"] = {
		"si volta a guardare il terreno alle sue spalle, leggendo le proprie tracce come farebbe un estraneo, e ne sembra appena {g:scontento|scontenta}.",
		"si guarda alle spalle, sulla strada appena fatta, in cerca di segni come altri cercherebbero una moneta caduta.",
	},
	["cls.rogue.muse.w29.unseen.018"] = {
		"Nessuno va dritto verso ciò che vuole raggiungere senza farsi vedere. Io ci arrivo come scende una foglia: di sbieco, senza fretta, in apparenza {g:diretto|diretta} altrove.",
		"Avvicinati come chi va da un'altra parte. Una traiettoria che passa di lato non attira lo sguardo. Una puntata dritta addosso, sempre.",
	},
	["cls.rogue.muse.w29.unseen.019"] = {
		"Il dolore più strano del mestiere: qualcuno che conosco mi passa accanto, così vicino da potermi toccare, e non mi vede. È un successo. Non sembra un successo.",
		"Quando una persona che conosco mi sfiora a un braccio di distanza senza accorgersi di me, dovrei esserne {g:contento|contenta}. Invece vorrei dire il suo nome, solo per esistere un attimo.",
	},
	["cls.rogue.muse.w29.unseen.020"] = {
		"Ti beccano dove non dovresti essere? Fai la faccia smarrita e chiedi dov'è la latrina. Funziona molto più spesso di quanto dovrebbe.",
		"Se qualcuno ti trova dove non dovresti stare, non irrigidirti. Fai l'aria imbarazzata e chiedi dov'è l'uscita. La gente adora dare indicazioni.",
	},
	["cls.rogue.muse.w29.unseen.021"] = {
		"Il momento peggiore non è quando ti vedono. È l'istante dopo, quando gli sguardi si sono incrociati e nessuno ha ancora deciso cosa significhi.",
		"Gli sguardi si incontrano, e per un attimo tutto resta in bilico. Un sorriso, un cenno, un'aria annoiata, e spesso pende dalla mia parte. Se scappi, mai.",
	},
	["cls.rogue.muse.w29.unseen.022"] = {
		"Mentre aspetto porto avanti un'intera conversazione nella testa. Qualcuno deve pur parlarmi, e di solito nessun altro sa che sono lì.",
		"Le attese lunghe mi rendono loquace dentro. Discuto con me, mi racconto barzellette, e non ne rido nemmeno una ad alta voce.",
	},
	["cls.rogue.muse.w29.unseen.023"] = {
		"esce da una lunga immobilità un pezzo alla volta, una caviglia, un fianco, una mano rigida, svegliando ognuno senza un rumore.",
		"scioglie la rigidità delle membra pezzo per pezzo dopo una sosta troppo lunga, piano come chi esce in punta di piedi da una stanza di bambini.",
	},
	["cls.rogue.muse.w29.unseen.024"] = {
		"fissa lo sguardo su un punto lontano e lascia che tutto il resto si fermi intorno a quello, come l'acqua che si posa in una ciotola.",
		"sceglie un punto distante da guardare e diventa così immobile che sembrano svegli soltanto gli occhi.",
	},
	["cls.rogue.muse.w29.unseen.025"] = {
		"Quando aspetto, conto le cose: le pietre di un muro, i chiodi di una porta, quante volte una guardia annoiata si gratta un orecchio. Il primato per gli orecchi è quattordici.",
		"Nelle attese lunghe la mente vaga. Va bene, lasciala fare. La regola è che vaghi solo lei.",
	},
	["cls.rogue.muse.w29.unseen.026"] = {
		"Se mi vedi, niente paura: non sto lavorando.",
		"Mi vedi? Allora sono in giorno di riposo.",
		"Mi noti? Vuol dire che non è lavoro.",
	},
	["cls.rogue.muse.w29.unseen.027"] = {
		"La luce ha dei bordi, e i bordi non sono mai netti. C'è una fascia morbida dove sfuma, larga una mano o un passo, e lì preferisco stare, più che da una parte o dall'altra.",
		"Né nella luce né nel buio: nella sbavatura in mezzo. Un occhio abituato all'una non capisce granché dell'altro.",
	},
	["cls.rogue.muse.w29.unseen.028"] = {
		"scivola, senza dare l'impressione di scegliere, verso l'unico punto nei paraggi su cui lo sguardo di nessuno continua a passare.",
		"finisce, come per caso, nell'unico posto lì vicino dove nessuno sguardo arriva del tutto.",
	},
	["cls.rogue.muse.w29.unseen.029"] = {
		"Entro in una stanza e nessuno alza gli occhi. Una volta era un'abilità. Adesso non so se riuscirei a farli voltare nemmeno volendo.",
		"Certi giorni mi piacerebbe che qualcuno mi notasse per caso, come succede alla gente normale. Il caso, da me, l'ho tolto a forza di esercizio.",
	},
	["cls.rogue.muse.w29.unseen.030"] = {
		"La pazienza ha una postura. Peso distribuito, mani morbide, mascella sciolta. Se la mascella è serrata, l'attesa è già persa.",
		"Capisco come va un'attesa dalla mascella. Sciolta, e potrei restare per ore. Serrata, e sto per fare una sciocchezza.",
	},
	["cls.rogue.muse.w29.unseen.031"] = {
		"Nascondersi non dipende dal buco in cui stai. Dipende da quale motivo qualcuno avrebbe di guardarci.",
		"Un nascondiglio vale quanto le ragioni per non frugarci.",
	},
	["cls.rogue.muse.w29.unseen.032"] = {
		"A volte uno sguardo si posa esattamente dove sono io, e resta, e resta. Poi se ne va. Non mi abituerò mai a quanto dura.",
		"C'è un tipo di occhiata che ti si posa addosso senza saperlo. Resta lì, perplessa, poi scivola via. Ogni volta invecchio un po'.",
	},
	["cls.rogue.muse.w29.unseen.033"] = {
		"abbassa appena il mento ogni volta che qualcuno guarda dalla sua parte, un piccolo riflesso più vecchio di qualunque decisione.",
		"abbassa gli occhi per un istante ogni volta che un altro paio di occhi si volta verso di {g:lui|lei}, come per rispedire lo sguardo al mittente.",
	},
	["cls.rogue.muse.w29.unseen.034"] = {
		"Quando mi avvicino piano, mi muovo solo mentre l'altro è occupato: un sorso, uno sbadiglio, una parola con qualcuno. Appena resta in ozio, ci resto anch'io.",
		"Ognuno ha piccoli momenti di distrazione: si gratta, si stiracchia, si guarda le mani. Io viaggio in quei momenti, e tra l'uno e l'altro non mi muovo.",
	},
	["cls.rogue.muse.w29.unseen.035"] = {
		"attraversa il terreno con la quiete automatica di una lunga pratica, come altri sbattono le palpebre senza accorgersene.",
		"ha smesso da tempo di pensare a dove mette i piedi: scelgono da soli la via silenziosa, come l'acqua sceglie la discesa.",
	},
	["cls.rogue.muse.w29.unseen.036"] = {
		"tiene chiuso un occhio a lungo prima di entrare in un posto più buio, e lo risparmia come altri risparmiano l'ultima moneta.",
		"tiene un occhio chiuso per un po' ogni volta che passa dal chiaro alla penombra, e lo apre su un mondo che l'altro occhio sta ancora strizzando per vedere.",
	},
	["cls.rogue.muse.w29.unseen.037"] = {
		"Mai fissare un fuoco se poi ti servono gli occhi. Li consuma, e ci mettono un bel po' a tornare come prima.",
		"Chi si siede davanti alle fiamme poi non vede niente oltre il bagliore. Io do le spalle al fuoco, e vedo tutto quello che sfugge a chi lo guarda.",
	},
	["cls.rogue.muse.w29.unseen.038"] = {
		"ha un modo di stare in piedi per cui qualcosa, qualunque cosa, si trova sempre tra {g:lui|lei} e gli occhi più indaffarati nei paraggi.",
		"tiene per abitudine un piccolo ostacolo tra sé e ogni linea di vista aperta, come altri tengono la giacca abbottonata.",
	},
	["cls.rogue.muse.w29.unseen.039"] = {
		"Non farsi vedere non vuol dire nascondersi. Vuol dire essere noiosi esattamente al momento giusto.",
		"Metà del non farsi vedere sta nell'essere insignificanti apposta, e puntuali.",
	},
	["cls.rogue.muse.w29.unseen.040"] = {
		"Dopo un lungo periodo senza che nessuno mi noti, mi sorprendo a cercare il mio riflesso dappertutto: una pozzanghera, una lama, una finestra. Giusto per controllare.",
		"Un giorno intero di sguardi che mi scivolano addosso, e poi uno specchio in una locanda. Mi fermo sempre a guardare. Ciao. Eccoti.",
	},
	["cls.rogue.muse.w29.unseen.041"] = {
		"La gente non vede quello che c'è. Vede quello che dovrebbe esserci, e il resto lo completa a memoria. Io cerco di sembrare una cosa che dovrebbe esserci.",
		"L'occhio si aspetta. Vede un angolo e si ricorda di un angolo. Finché somiglio abbastanza a quello che si aspetta, non controlla mai.",
	},
	["cls.rogue.muse.w29.unseen.042"] = {
		"si siede con il viso appena girato da un'altra parte, come fa chi si fa gli affari suoi, e nel giro di poco nessuno ci pensa più.",
		"assume la postura di chi non ha niente di interessante da dire, e subito non interessa più a nessuno.",
	},
	["cls.rogue.muse.w29.unseen.043"] = {
		"Tutti i bambini giocano a nascondino. Quasi tutti smettono. Io, a un certo punto, mi sono solo {g:dimenticato|dimenticata} di uscire.",
		"Nascondino è l'unico gioco da bambini che da grande diventa un mestiere. Solo che nessuno conta più fino a dieci per me.",
	},
	["cls.rogue.muse.w29.unseen.044"] = {
		"Un avvicinamento lento è fatto soprattutto di soste. Dieci parti di immobilità per una di movimento. Sbagli la proporzione e ti vengono incontro a metà strada.",
		"Arrivare vicino a qualcuno senza farsi vedere è meno un camminare che un aspettare, con qualche interruzione.",
	},
	["cls.rogue.muse.w29.unseen.045"] = {
		"Essere {g:scoperto|scoperta} è come mettere il piede su un gradino che non c'è. Uno scossone, un vuoto gelido, e poi tutte le scelte insieme.",
		"Quando mi vedono, c'è uno strattone che mi passa dritto per le ginocchia, come se il terreno si fosse mosso.",
	},
	["cls.rogue.muse.w29.unseen.046"] = {
		"Gli istruttori dicono che l'occhio va a ciò che si muove, l'orecchio a ciò che cambia. Non muoverti, non cambiare. Facile a dirsi.",
		"Ciò che si muove si vede, ciò che cambia si sente. Così dicono gli istruttori, e poi ti guardano fallire su tutti e due i fronti.",
	},
	["cls.rogue.muse.w29.unseen.047"] = {
		"A qualsiasi spettacolo, un giocoliere, una rissa, un bardo, finisco per guardare il pubblico. L'unica faccia non rivolta all'esibizione è quella che mi preoccupa.",
		"Tutti guardano chi si esibisce. Io guardo chi non lo fa. Abitudine, e mi rende pessima compagnia a uno spettacolo.",
	},
	["cls.rogue.muse.w29.unseen.048"] = {
		"tira giù la manica su un polso chiaro senza pensarci, come altri si lisciano i capelli.",
		"si sistema un polsino sul dorso della mano, un gesto distratto, perché nessun lembo di pelle attiri lo sguardo.",
	},
	["cls.rogue.muse.w29.unseen.049"] = {
		"lascia il corpo morbido invece di tenerlo rigido, come un mantello appeso a un chiodo, e si vede che potrebbe restare così a lungo.",
		"si assesta in un'immobilità rilassata e comoda: niente di serrato, niente che tremi.",
	},
	["cls.rogue.muse.w29.unseen.050"] = {
		"Il segreto dell'attesa è smettere di aspettare ed esserci e basta.",
		"Non aspettare. Resta soltanto in un posto, a lungo.",
	},
	["cls.rogue.muse.w29.unseen.051"] = {
		"Gran parte della mia vita è successa dove nessuno guardava. Certi giorni mi chiedo se sia successa davvero.",
		"Nessun testimone: la prima regola del mestiere e, a quanto pare, un modo solitario di passare la vita.",
	},
	["cls.rogue.muse.w29.unseen.052"] = {
		"tiene d'occhio la propria ombra come un complice distratto, senza mai lasciarla sbucare per prima da un angolo.",
		"lancia ogni tanto un'occhiata alla propria ombra, come a una socia che ha il vizio di farsi vedere per prima.",
	},
	["cls.rogue.muse.w29.unseen.053"] = {
		"La polvere sospesa in un raggio di luce mostra ogni movimento dell'aria. Attraversalo e tutto il raggio si agita come una bandiera. Io ci giro intorno.",
		"Un raggio di luce pieno di pulviscolo è un filo teso fatto di niente. Disturbalo e balla per chiunque stia guardando.",
	},
	["cls.rogue.muse.w29.unseen.054"] = {
		"Quando qualcuno per poco non mi vede, il cuore batte così forte che mi pare debba tradirmi. Non è mai successo. Il cuore è un vigliacco, non un traditore.",
		"Uno scampato pericolo, e il cuore comincia a martellare contro le costole come un ospite chiuso fuori. Lo sento soltanto io.",
	},
	["cls.rogue.muse.w29.venom.001"] = {
		"Chi mi vende i reagenti non chiede mai a cosa servono, e io non chiedo chi altro li compra. Un'amicizia fatta di due domande mai poste.",
		"Al banco dei reagenti nessuno dei due fa la domanda ovvia. È il commercio più onesto che conosca.",
		"Io e chi mi vende i reagenti non abbiamo mai parlato di cosa ci faccio. Si parla di prezzi, e di nient'altro.",
	},
	["cls.rogue.muse.w29.venom.002"] = {
		"stappa una fiala tenendola a distanza di braccio, si sventola l'odore verso il naso una volta sola e la richiude con una smorfia.",
		"inclina una fiala controluce e ne giudica il colore come un gioielliere davanti a una pietra sospetta.",
	},
	["cls.rogue.muse.w29.venom.003"] = {
		"L'acciaio lascia una ferita che si vede. Il veleno ne lascia una che continua a lavorare quando ho già voltato le spalle. Non ho mai deciso cosa provo al riguardo.",
		"Un taglio finisce quando la lama esce. Quello che ci spalmo sopra, invece, va avanti. A questo cerco di non pensare.",
		"Certi tagli si chiudono e si dimenticano. Quelli che preparo prima continuano a parlare molto dopo lo scontro. Io li sento comunque.",
	},
	["cls.rogue.muse.w29.venom.004"] = {
		"Non leccarti le dita. Regola numero uno, e anche dalla due alla cinque.",
		"Le dita lontane dalla bocca. Lo dico ad alta voce, perché il giorno che me ne scordo sarà un giorno breve.",
		"Guanti addosso, bocca chiusa, mani lontane dalla faccia. Ecco tutta la lezione.",
	},
	["cls.rogue.muse.w29.venom.005"] = {
		"Ricoprire un filo richiede tre passate lente, e durante quelle tre passate non posso fare altro. Il posto dove sedermi lo scelgo con molta cura.",
		"Ci vuole qualche istante per preparare bene una lama. Qualche istante con entrambe le mani occupate e niente da impugnare. Prima scelgo il posto.",
		"L'acciaio lo preparo con le spalle contro qualcosa di solido. Mani occupate, occhi liberi: è l'unico modo sicuro.",
	},
	["cls.rogue.muse.w29.venom.006"] = {
		"pulisce il collo di una fiala con uno straccio, poi lo ripiega verso l'interno perché la parte macchiata non tocchi nulla.",
		"ripiega due volte su se stesso uno straccio macchiato prima di metterlo via, con il lato sporco ben sepolto.",
	},
	["cls.rogue.muse.w29.venom.007"] = {
		"I maestri dicono che la lezione migliore sui veleni sia assaggiare, poco e al sicuro, il proprio lavoro. Ho deciso di fidarmi sulla parola.",
		"C'è chi giura che bisogna conoscere il sapore di ciò che si prepara. Io preferisco conoscerlo per sentito dire.",
	},
	["cls.rogue.muse.w29.venom.008"] = {
		"Quello che appesantisce le gambe è il veleno che mi pesa di più. Qualcosa prova a fuggire, le gambe non ubbidiscono, e mi guarda come se avessi barato. Ed è così.",
		"Fra tutte le fiale, quella che rallenta i passi è la meno amata. Nessuno ha l'aria più tradita di chi non riesce a scappare.",
	},
	["cls.rogue.muse.w29.venom.009"] = {
		"Sì, l'odore è voluto. No, non va via lavando.",
		"Quell'odore? Rischi del mestiere. Se ti dà fastidio, la panca è lunga.",
	},
	["cls.rogue.muse.w29.venom.010"] = {
		"Tengo l'antidoto sempre nella stessa tasca, dalla parte della mano che mi resterebbe se l'altra si intorpidisse.",
		"L'antidoto sta a sinistra, sempre. Se la destra mi tradisce, la sinistra saprà comunque dove andare.",
	},
	["cls.rogue.muse.w29.venom.011"] = {
		"dispone tre fiale in fila, le gira perché le etichette guardino tutte dalla stessa parte, e solo allora si mette al lavoro.",
		"allinea le fiale prima di cominciare, con le etichette tutte in fuori, con l'ordine di uno scrivano davanti ai calamai.",
	},
	["cls.rogue.muse.w29.venom.012"] = {
		"Il veleno non è più crudele di una lama. È solo più lento, e la lentezza ti lascia il tempo di guardare cos'hai fatto.",
		"Dicono che il veleno sia l'arma dei vigliacchi. Può darsi. È guardare, dopo, che richiede fegato.",
		"Adagio, il veleno fa quello che l'acciaio fa di colpo. La differenza è che io resto a guardare.",
	},
	["cls.rogue.muse.w29.venom.013"] = {
		"Etichette. Metto l'etichetta a tutto. L'unica fiala senza nome della mia vita mi ha regalato qualche giorno molto istruttivo.",
		"Ogni fiala ha la sua etichetta, anche quelle su cui non ho dubbi. Soprattutto quelle.",
	},
	["cls.rogue.muse.w29.venom.014"] = {
		"rinfodera una lama trattata tenendola ben lontana dalla propria gamba, adagio, come chi porta una tazza colma.",
		"ripone una lama unta di veleno con una cura esagerata, lontana dalla coscia fino all'ultimo dito.",
		"porta la lama appena unta con la punta in basso, lontana dal corpo, finché non è al sicuro nel fodero.",
	},
	["cls.rogue.muse.w29.venom.015"] = {
		"Bottiglietta, io e te abbiamo un patto. Tu resti tappata, io mi tengo tutte le dita.",
		"Resta tappata. Non ti ho mai chiesto altro.",
	},
	["cls.rogue.muse.w29.venom.016"] = {
		"I reagenti sono roba banale: polvere, un po' di pasta, vetro vuoto. Nessuno li guarderebbe due volte in una sacca. È metà del loro valore.",
		"Polvere in un cartoccio, un vasetto di qualcosa di grigio, qualche fiala vuota. I miei acquisti più pericolosi sembrano gli avanzi di un calderaio.",
	},
	["cls.rogue.muse.w29.venom.017"] = {
		"La polvere la doso con la punta di un coltello, mai con un cucchiaio che un giorno potrei usare per mangiare. Il coltello lo sopporta. La cena no.",
		"Nel mio corredo c'è un cucchiaio che non ha mai visto il cibo e non lo vedrà mai. Ha un solo compito, ed è un compito sgradevole.",
		"Niente di ciò che tocca i reagenti tocca mai una tazza. I due corredi viaggiano ai lati opposti della sacca.",
	},
	["cls.rogue.muse.w29.venom.018"] = {
		"controlla col pollice il tappo di ogni fiala, spingendolo giù un po' più del necessario.",
		"passa il pollice su una fila di tappi e preme quelli che sporgono.",
	},
	["cls.rogue.muse.w29.venom.019"] = {
		"Il rumore peggiore che conosca è uno schiocco attutito dentro la mia sacca. Tutto si ferma finché non scopro quale bottiglia fosse.",
		"Un piccolo scricchiolio nella sacca, e resto immobile. Poi la ricerca lenta, prudente, tasca dopo tasca.",
	},
	["cls.rogue.muse.w29.venom.020"] = {
		"Un filo avvelenato non resta tale per sempre. Dopo un po', o dopo abbastanza tagli, torna semplice acciaio, e lo so solo io.",
		"Ogni dose si consuma sul metallo: tanti tagli, tanto tempo, poi la lama torna pulita. Tengo il conto senza volerlo.",
		"L'acciaio beve un po' di veleno a ogni taglio. Prima o poi torna sobrio, e devo ricordarmi di accorgermene.",
	},
	["cls.rogue.muse.w29.venom.021"] = {
		"Puzza come il malumore di una palude. Così sai che è pronto.",
		"Verdognolo, denso e francamente maleducato. Perfetto.",
	},
	["cls.rogue.muse.w29.venom.022"] = {
		"Non avveleno cibo, pozzi o coppe. Solo l'acciaio, in uno scontro che ho scelto io. È l'unica linea fra me e qualcosa che non voglio diventare.",
		"Su una lama, in combattimento, sì. In una coppa o in un pozzo, mai. Certe linee le traccio da me, e le traccio profonde.",
		"La mia regola su dove va il veleno è corta: sul mio acciaio, e da nessun'altra parte.",
	},
	["cls.rogue.muse.w29.venom.023"] = {
		"infila una fiala nella punta di uno stivale di ricambio dentro la sacca, dove una caduta troverebbe cuoio e non vetro.",
		"dà una leggera scossa alla sacca e ascolta se il vetro tintinna, prima di rimettersela in spalla.",
	},
	["cls.rogue.muse.w29.venom.024"] = {
		"C'è un odore che arriva appena prima che un composto vada storto: più acuto, quasi dolce. Ho imparato a posare la ciotola appena lo sento.",
		"Dolce vuol dire sbagliato. Quando l'intruglio comincia a odorare di dolce, lo poso e faccio un passo indietro.",
	},
	["cls.rogue.muse.w29.venom.025"] = {
		"Certi nemici il veleno se lo scrollano di dosso come acqua. Molto umiliante, e molto costoso.",
		"Non tutto ciò che cammina ha sangue in cui il veleno possa viaggiare. L'ho imparato a caro prezzo.",
	},
	["cls.rogue.muse.w29.venom.026"] = {
		"Quando porto due lame, ognuna ha il suo veleno. Gli abbinamenti sono roba da matrimoni.",
		"Due fili, due veleni diversi, quando le lame sono due. La varietà rende il lavoro meno noioso.",
	},
	["cls.rogue.muse.w29.venom.027"] = {
		"si ferma a metà del lavoro per esaminare una piccola macchia verdastra sul polsino, e decide, con aria grave, che c'era già prima.",
		"nota una macchiolina fresca su una manica e la tampona con l'angolo di uno straccio, con grande cura, senza strofinare.",
	},
	["cls.rogue.muse.w29.venom.028"] = {
		"Guanti per mescolare, mani nude per combattere. Il passaggio dagli uni alle altre è un piccolo rito che non salto mai.",
		"I guanti per i composti hanno una borsa tutta loro e non toccano mai nient'altro di mio.",
	},
	["cls.rogue.muse.w29.venom.029"] = {
		"Tutti i venditori di reagenti che ho conosciuto hanno la stessa faccia: mite, ordinata, un po' annoiata. Sospetto sia la faccia più prudente per quel mestiere.",
		"Chi vende reagenti non sembra mai curioso. Nel loro mestiere la curiosità accorcia le carriere.",
	},
	["cls.rogue.muse.w29.venom.030"] = {
		"Questa è per le gambe. Quella per tutto il resto. Non confonderle. E non berne nessuna.",
		"Il verde rallenta, l'altro morde subito. So qual è quale. Quasi sempre.",
	},
	["cls.rogue.muse.w29.venom.031"] = {
		"I vecchi del mestiere raccontano di una dose distratta che costò a qualcuno una lunga settimana di tremori. Ogni volta che stappo una fiala penso alla settimana di quello sconosciuto.",
		"Ogni maestro ha una storia su una dose presa alla leggera. Nessuna finisce bene, e sono tutte brevi.",
	},
	["cls.rogue.muse.w29.venom.032"] = {
		"versa un pizzico di polvere su un quadratino di carta, lo osserva con gli occhi socchiusi e ne fa ricadere qualche granello nel vasetto.",
		"fa scendere la polvere da un cartoccio con la punta di un coltello, un granello prudente dopo l'altro.",
	},
	["cls.rogue.muse.w29.venom.033"] = {
		"Un filo avvelenato vuole un fodero che non si pulisca mai con lo stesso straccio di altre cose. Possiedo un numero ridicolo di stracci.",
		"Stracci per il veleno, stracci per l'acciaio, stracci per la faccia. Separati come due gatti che non si sopportano.",
	},
	["cls.rogue.muse.w29.venom.034"] = {
		"Fra i veleni, quello rapido è il più gentile, se mai ce n'è uno. Chiude la faccenda invece di trascinarla.",
		"Se devo, preferisco quello rapido. Un dolore breve è una grazia, perfino quando viene da me.",
		"Delle due fiale che porto, preferisco quella che fa in fretta. Pietà, di un certo tipo. Del mio tipo.",
	},
	["cls.rogue.muse.w29.venom.035"] = {
		"inclina avanti e indietro una fiala nuova, osserva con quanta lentezza il contenuto segue il vetro e annuisce, come se avesse ricevuto una risposta.",
		"fa ruotare piano una fiala e guarda il liquido denso scivolare lungo le pareti, giudicandolo a occhio.",
	},
	["cls.rogue.muse.w29.venom.036"] = {
		"Il vetro pulito conta. Un granello di roba vecchia in una fiala nuova e l'intera dose diventa una pozzanghera carissima.",
		"Ogni fiala vuota la sciacquo tre volte prima di riusarla. Il risparmio è una virtù. Le sorprese no.",
	},
	["cls.rogue.muse.w29.venom.037"] = {
		"Il veleno non è una scorciatoia. Sono compiti a casa.",
		"Tutti credono che il veleno sia la via pigra. Non hanno mai passato un'ora a macinare polvere.",
		"Leggere, dosare, ripulire. Lavoro da scrivano, con conseguenze peggiori.",
	},
	["cls.rogue.muse.w29.venom.038"] = {
		"Ogni volta che preparo la lama immagino lo scivolone: il pollice, il filo, il taglietto. Immaginarlo è il modo per evitarlo.",
		"Un graffio da una lama pulita non è niente. Da questa è una settimana bruttissima. I pollici li tengo ben indietro.",
	},
	["cls.rogue.muse.w29.venom.039"] = {
		"Nessuno vuole sedermi accanto mentre preparo i miei intrugli. Giusto. Non lo vorrei neanch'io.",
		"Preparare veleni è un lavoro solitario. La gente si allontana dall'odore, e da quello che significa.",
		"Preparo i veleni in disparte, per scelta e per cortesia. Nessuno dovrebbe sentire quest'odore a cena.",
	},
	["cls.rogue.muse.w29.venom.040"] = {
		"rigira fra le dita un vecchio tappo macchiato, poi lo lascia cadere in una borsa riservata alle cose da non usare mai due volte.",
		"ripone un tappo incrinato in una borsa a parte invece di gettarlo per terra, dove qualche animale potrebbe trovarlo.",
	},
	["cls.rogue.muse.w29.venom.041"] = {
		"I maestri dicono che il primo veleno che s'impara è quello che rallenta le gambe. Non per uccidere: per far andare lo scontro dove vuoi tu.",
		"Il primo veleno che si impara, dicono i maestri, serve a controllare, non a uccidere. L'ho trovato vero, e un po' deludente.",
	},
	["cls.rogue.muse.w29.venom.042"] = {
		"C'è un mercante che mi crede un giardiniere molto zelante. Lascio che continui a crederlo.",
		"Compro erbacce a mazzi e non pianto mai niente. Chi me le vende ha smesso di chiedermi del giardino.",
		"Chi mi vende i reagenti crede che io abbia un terribile problema di topi. Non l'ho mai smentito.",
	},
	["cls.rogue.muse.w29.venom.043"] = {
		"posa una lama trattata su un panno anziché per terra, col filo rivolto altrove, come se potesse mordere qualcuno per sbaglio.",
		"adagia l'acciaio unto su un panno piegato, col filo verso l'esterno, e non lo perde d'occhio finché non è nel fodero.",
	},
	["cls.rogue.muse.w29.venom.044"] = {
		"Piano. Versare adagio. Niente eroismi.",
		"Mano ferma. Ecco. Qui nessuno deve fare l'eroe.",
	},
	["cls.rogue.muse.w29.venom.045"] = {
		"Compra tempo, il veleno. E il tempo è la prima cosa che manca a chi porta solo cuoio addosso.",
		"Con il cuoio addosso, ogni scontro che accorcio è uno scontro da cui esco sulle mie gambe. Una fiala è solo uno scontro più corto, in bottiglia.",
		"Il cuoio devia un colpo, non lo ferma. Il veleno vuol dire meno colpi da deviare.",
	},
	["cls.rogue.muse.w29.whet.001"] = {
		"L'acciaio racconta come è stato trattato. Il mio dovrebbe dire: spesso, con delicatezza, e mai di fretta.",
		"Ogni filo è il diario di come è stato curato. Vorrei che il mio fosse il più noioso possibile.",
		"Buon acciaio e cattiva cura fanno una cattiva lama. Acciaio scadente e buona cura possono sorprenderti.",
	},
	["cls.rogue.muse.w29.whet.002"] = {
		"passa leggermente l'unghia del pollice di traverso sul filo, cercando quel lieve attrito che dice che morde ancora bene.",
		"prova il filo sull'unghia del pollice, aggrotta la fronte e cerca la cote.",
		"appoggia leggera l'unghia del pollice sul filo, la fa scorrere e ascolta il minuscolo graffio come se fosse una voce.",
	},
	["cls.rogue.muse.w29.whet.003"] = {
		"La cote vuole prima l'acqua. Avere fretta in questo passaggio è il modo migliore per ritrovarsi con una lama rigata e l'umore rovinato.",
		"Bagna la pietra, aspetta, poi comincia. Anche l'attesa fa parte del filo, ma nessuno ci crede.",
		"Una cote asciutta è una cote di cattivo umore. Dalle acqua e un momento, e sarà gentile con l'acciaio.",
	},
	["cls.rogue.muse.w29.whet.004"] = {
		"Non tutto quello che potrei portare ha un filo. Una mazza vuole una pietra da zavorra al posto della cote, e molto meno romanticismo.",
		"Quando l'arma che ho in mano è smussata per natura, curarla vuol dire peso ed equilibrio, non filo. Meno poesia, stessa pazienza.",
	},
	["cls.rogue.muse.w29.whet.005"] = {
		"appoggia il piatto della lama sul palmo aperto e chiude gli occhi, soppesandola come un mercante soppesa il grano.",
		"soppesa una lama nel palmo, poi la sposta di un pollice lungo l'impugnatura e la soppesa da capo.",
	},
	["cls.rogue.muse.w29.whet.006"] = {
		"Una lama sbilanciata ti fa faticare per ogni taglio. Non te ne accorgi finché non ne impugni una che non lo è, e da lì non te lo scordi più.",
		"L'equilibrio è quello che nessuno vede e tutti sentono. Soprattutto nel polso, e molto più tardi.",
		"Troppo pesante in punta e la mano si stanca. Troppo leggera e il taglio non va da nessuna parte. Nel mezzo c'è una lama di cui fidarsi.",
	},
	["cls.rogue.muse.w29.whet.007"] = {
		"Tieni onesto il filo e lui terrà onesto te. È questo l'accordo.",
		"Il filo spuntato ti mente proprio quando conta. Alla mia non lascio l'occasione.",
	},
	["cls.rogue.muse.w29.whet.008"] = {
		"Affilare non è limare a forza. Premi troppo e consumi solo l'acciaio, ogni volta un po' più sottile, finché non resta niente di cui andare fieri.",
		"Pressione leggera, stesso angolo, molte passate. Le mani pesanti divorano una lama.",
	},
	["cls.rogue.muse.w29.whet.009"] = {
		"conta le passate muovendo appena le labbra: tante da un lato, esattamente altrettante dall'altro.",
		"affila con un conto regolare, cambiando lato sempre allo stesso numero, come chi tiene il passo di una danza.",
	},
	["cls.rogue.muse.w29.whet.010"] = {
		"Olio sull'acciaio, non troppo. Una macchia di ruggine nasce più piccola di una pulce e finisce in una lama di cui non ti puoi fidare.",
		"La ruggine è paziente. Io devo esserlo più di lei, che è una strana gara a cui dedicare la vita.",
		"Un velo d'olio, steso finché quasi non si vede. Di più raccoglie solo sporcizia.",
	},
	["cls.rogue.muse.w29.whet.011"] = {
		"fa scorrere uno straccio unto lungo tutta la lama in un'unica passata lenta, poi la solleva per vedere la luce correre sul piatto.",
		"passa sulla lama un ritaglio di lana unta e ne esamina la lucentezza con l'occhio severo di un cuoco che assaggia la zuppa.",
		"unge la lama con due dita in passate lunghe e uniformi, poi ne toglie quasi tutto.",
	},
	["cls.rogue.muse.w29.whet.012"] = {
		"Spendo più monete in olio e coti che in birra. Gli osti piangerebbero a saperlo.",
		"Il mio unico lusso è una buona cote. Tutto il resto che possiedo è rammendato due volte.",
	},
	["cls.rogue.muse.w29.whet.013"] = {
		"I coltelli da lancio sono un'altra bestia. Peso in avanti, niente impugnature eleganti, niente che si impigli uscendo da una manica.",
		"Una lama da lancio non deve essere bella. Deve essere bilanciata, semplice, e facile da perdere senza rimpianti.",
	},
	["cls.rogue.muse.w29.whet.014"] = {
		"fa fare un giro a un coltello da lancio, lo riprende per la lama fra due dita e aggrotta la fronte per una piccola sbavatura vicino alla punta.",
		"allinea una fila di coltelli da lancio e prova ogni punta sull'unghia, mettendone da parte uno con aria contrariata.",
	},
	["cls.rogue.muse.w29.whet.015"] = {
		"Un coltello lanciato è un coltello che forse non rivedrò più. Ci penso prima di lasciarlo andare.",
		"Ogni lancio è un piccolo addio. Dopo raccolgo quel che riesco, e me ne manca sempre uno.",
		"Conto i coltelli lanciati come altri contano i bambini a una fiera. Ne manca sempre uno, e c'è sempre un attimo di panico.",
	},
	["cls.rogue.muse.w29.whet.016"] = {
		"Nello stivale, la lama deve stare piatta contro il polpaccio, altrimenti ogni passo la annuncia.",
		"Il coltello nello stivale è una promessa che mi faccio, più che un'arma. Così piatto che dimentico di averlo, finché non mi serve.",
		"Manica, stivale, cintura, il fondo della schiena. Il resto dell'elenco non lo dico a nessuno.",
	},
	["cls.rogue.muse.w29.whet.017"] = {
		"infila una lama sottile nella manica, flette il polso due volte per assestarla e sembra dimenticarsene all'istante.",
		"sistema un coltello stretto lungo l'interno dell'avambraccio e ci tira sopra il polsino con due dita.",
	},
	["cls.rogue.muse.w29.whet.018"] = {
		"Un fodero va messo dove la mano cade da sola quando riposa. Così, quando la allunghi, sembra un gesto qualsiasi.",
		"Porto l'impugnatura dove alla mano piace già starsene appesa. Nessuno si irrigidisce davanti a una mano che fa quel che fanno tutte le mani.",
	},
	["cls.rogue.muse.w29.whet.019"] = {
		"Ciao, tu. Togliamoti di dosso l'ultimo scontro.",
		"Non muoverti. Non farà male a nessuno dei due.",
	},
	["cls.rogue.muse.w29.whet.020"] = {
		"Pulire una lama dopo uno scontro è il momento in cui tutto diventa vero. La cote e lo straccio mi chiedono cosa ho fatto, e io rispondo sinceramente.",
		"Lo straccio torna via scuro, e per un attimo lo guardo più a lungo del necessario.",
	},
	["cls.rogue.muse.w29.whet.021"] = {
		"fa scorrere una scheggia di legno lungo la scanalatura accanto alla guardia, stanando lo sporco sfuggito allo straccio.",
		"fruga con la punta di un rametto la giuntura fra lama e impugnatura, con la pazienza di chi scuce un orlo.",
	},
	["cls.rogue.muse.w29.whet.022"] = {
		"Il rivestimento dell'impugnatura conta quanto il filo. Una mano che scivola è peggio di una lama spuntata.",
		"Rifascio l'impugnatura quando il cuoio diventa lucido. Lucido vuol dire scivoloso, e scivoloso vuol dire sorprese.",
		"Il cuoio bagnato si ritira asciugando. Lo avvolgo umido e lascio che stringa da solo l'impugnatura.",
	},
	["cls.rogue.muse.w29.whet.023"] = {
		"avvolge una striscia di cuoio nuova attorno all'impugnatura, stretta e sovrapposta, e ne tiene fermo il capo col pollice finché la colla non fa presa.",
		"srotola una fascia logora dall'impugnatura, la studia, e comincia ad avvolgerne una nuova con giri piccoli e precisi.",
	},
	["cls.rogue.muse.w29.whet.024"] = {
		"I fabbri vendono le coti per grana, dalla grossa alla fine. Ne ho diverse, e torno sempre alla più economica, come a una vecchia scarpa.",
		"Una pietra fine per rifinire, una grossa per i danni. La grossa lavora molto più di quanto vorrei.",
	},
	["cls.rogue.muse.w29.whet.025"] = {
		"Le tacche mi preoccupano più delle ferite. Una ferita si rimargina. Una tacca nel filo aspetta il momento peggiore per impigliarsi.",
		"C'è una tacca vicino alla punta che non riesco a togliere del tutto. So esattamente dov'è, come si sa di un dente che balla.",
	},
	["cls.rogue.muse.w29.whet.026"] = {
		"tiene la lama di taglio all'altezza degli occhi e la traguarda adagio, cercando la minima curvatura.",
		"socchiude un occhio lungo la lama come un falegname che controlla se un'asse è storta.",
	},
	["cls.rogue.muse.w29.whet.027"] = {
		"Una lama che sussurra quando esce ha un fodero troppo largo. Una che s'inceppa ne ha uno troppo stretto. Io voglio quella che non dice niente.",
		"Fuori senza raschiare, dentro senza sbatacchiare. È tutto ciò che chiedo a un fodero, ed è più di quanto molti sappiano dare.",
		"Un buon fodero tiene l'acciaio come una buona mano tiene una tazza: con fermezza, e pronto a lasciarla.",
	},
	["cls.rogue.muse.w29.whet.028"] = {
		"strofina col polpastrello un po' di cera sulla bocca del fodero, poi estrae e rinfodera la lama tre volte per provarlo.",
		"rade un ricciolo di legno dall'interno del fodero con la punta di un coltello, provando l'incastro dopo ogni passata.",
	},
	["cls.rogue.muse.w29.whet.029"] = {
		"La gente ammira una lama scintillante. La mia è opaca sul piatto e lucida solo sul filo. I riflessi fanno la spia.",
		"La lucidatura a specchio è roba da cerimonie. Il piatto della mia lama è opaco apposta, perché non mandi lampi nel momento sbagliato.",
	},
	["cls.rogue.muse.w29.whet.030"] = {
		"L'acciaio sopravvive alla mano che lo cura, se la mano è attenta. Un giorno qualcun altro affilerà questa lama. Spero che sia gentile con lei.",
		"Un giorno questo filo sarà la faccenda di qualcun altro. Vorrei passarlo in condizioni migliori di come mi è arrivato.",
	},
	["cls.rogue.muse.w29.whet.031"] = {
		"Ecco. Abbastanza affilata da tagliare una diceria a metà.",
		"Bene. Adesso fai paura un'altra volta.",
	},
	["cls.rogue.muse.w29.whet.032"] = {
		"L'angolo è tutto. Cambialo a metà e hai affilato due lame diverse, male tutte e due.",
		"Scegli un angolo e restagli fedele. Un polso che vaga lascia un filo che vaga.",
		"Tieni l'angolo come terresti un segreto: sempre uguale, sotto qualunque pressione.",
	},
	["cls.rogue.muse.w29.whet.033"] = {
		"passa la lama sul cuoio della cintura qualche volta, avanti e indietro, rifinendo il filo come farebbe un barbiere.",
		"rifinisce il filo sul risvolto interno di uno stivale con colpi rapidi e leggeri, poi lo pulisce sulla manica.",
	},
	["cls.rogue.muse.w29.whet.034"] = {
		"Due lame vogliono il doppio della cura, e la seconda ne riceve sempre un po' meno. Cerco di cambiare quella da cui comincio.",
		"La lama della mano debole è la sorella trascurata. Ho cominciato ad affilarla per prima, per senso di colpa.",
	},
	["cls.rogue.muse.w29.whet.035"] = {
		"Mai nascondere un coltello dove devi chinarti per prenderlo. Chinarsi è una frase che tutti sanno leggere.",
		"Un coltello nascosto che non raggiungo stando a sedere è solo un segreto pesante.",
		"Se per trovarla devo frugarmi addosso, non è nascosta: è persa.",
	},
	["cls.rogue.muse.w29.whet.036"] = {
		"fa qualche passo, si ferma, aggiusta una cinghia nascosta all'altezza delle reni e riprende, con aria soddisfatta.",
		"si tira avanti il mantello per coprire l'elsa che porta sulla schiena, e controlla la piega sopra una spalla.",
	},
	["cls.rogue.muse.w29.whet.037"] = {
		"L'acciaio bagnato non entra mai nel fodero. Piuttosto faccio un miglio con la lama nuda e gocciolante che ritrovarla poi piena di lentiggini arancioni.",
		"Prima asciugarla, sempre. Un fodero l'umido se lo tiene come un rancore.",
	},
	["cls.rogue.muse.w29.whet.038"] = {
		"Ruggine. Su di te. Dopo tutto quello che ho fatto per te.",
		"Guardati, tutta macchie come una mela vecchia. Una vergogna.",
	},
	["cls.rogue.muse.w29.whet.039"] = {
		"Affilare è il momento in cui mi fermo più volentieri. È la pietra a dettare il ritmo, e per una volta lascio decidere qualcun altro.",
		"Il ritmo della cote è l'unico che non devo sorvegliare. Tutto il resto lo sto contando.",
		"Pietra, acciaio, il piccolo rumore regolare dei due insieme. Per un po' non devo rispondere di nient'altro.",
	},
	["cls.rogue.muse.w29.whet.040"] = {
		"prova il filo appena affilato su un pelo di lana sfilacciato, e annuisce quando si spezza senza bisogno di tirare.",
		"si rade qualche pelo sul dorso dell'avambraccio col filo appena fatto, esamina la chiazza e ha l'aria di chi è contento del lavoro.",
	},
	["cls.rogue.muse.w29.whet.041"] = {
		"Mi chiedono perché affili una lama che non ho ancora usato. Perché il giorno in cui serve è un pessimo giorno per cominciare.",
		"Si affila prima, non dopo. Dopo è troppo tardi, e le mani sono meno ferme.",
	},
	["cls.rogue.muse.w29.whet.042"] = {
		"I coltelli da lancio viaggiano a tre a tre. Uno per mancare, uno per farli sussultare, uno che volevo davvero.",
		"I coltelli da lancio costano poco per un motivo: si perdono. I miei sono semplici, e mi ci affeziono lo stesso.",
	},
	["cls.rogue.muse.w29.whet.043"] = {
		"stacca con l'unghia una crosticina di fango secco dalla guardia e ne scuote via la polvere.",
		"lucida distrattamente il pomolo sulla manica, lo sguardo perso su niente di preciso.",
	},
	["cls.rogue.muse.w29.whet.044"] = {
		"L'acciaio scadente si riconosce alla cote: si sbriciola invece di affilarsi. Ho imparato a comprare dai fabbri lenti.",
		"Un fabbro svelto fa una lama graziosa. Uno lento fa un filo che regge. Alla cote si distinguono subito.",
	},
	["cls.rogue.muse.w29.whet.045"] = {
		"Resta affilata. Qualcuno qui deve pur esserlo.",
		"Io e te, lama. Tu tieni il filo, io tengo la testa.",
	},
	["cls.rogue.muse.w29.wry.001"] = {
		"Qualunque guardia saluta il guerriero in corazza e poi fissa me a lungo. L'acciaio riceve un cenno, il cuoio una domanda.",
		"Le guardie scavalcano con lo sguardo l'armatura pesante e si fermano su di me. Il cuoio morbido, chissà perché, ricorda loro il dovere.",
	},
	["cls.rogue.muse.w29.wry.002"] = {
		"prova un sorriso degno di fiducia, lo tiene un istante e poi ci rinuncia come a una causa persa.",
		"si esercita in un'espressione onesta davanti a nessuno, e l'espressione non persuade nemmeno chi la indossa.",
	},
	["cls.rogue.muse.w29.wry.003"] = {
		"Stare accanto a un mago è come stare accanto a un falò che ha delle opinioni. Si sta al caldo, e tutti gli occhi ti trovano.",
		"Ai maghi piace accendersi una fiammella sul palmo. Anche a me piacciono i maghi: da lontano, ben fuori dal chiarore.",
	},
	["cls.rogue.muse.w29.wry.004"] = {
		"I paladini dicono la verità senza nemmeno controllare prima se convenga. Li guardo come si guarda un giocoliere di coltelli: con ammirazione, e un passo indietro.",
		"Fai una domanda a un paladino e ti dà la risposta, tutta intera, gratis. Io con una vita così non durerei un giorno.",
	},
	["cls.rogue.muse.w29.wry.005"] = {
		"Uno sciamano chiede aiuto alla terra e la terra risponde. Io chiedo a un cassetto incastrato di aprirsi piano e quello strilla. Ognuno ha il suo dono.",
		"Gli sciamani portano totem che vibrano di spiriti. Io porto uno spillo storto e una faccia speranzosa. Gli spiriti non mi hanno mai cercato.",
	},
	["cls.rogue.muse.w29.wry.006"] = {
		"Il compagno animale di un cacciatore mi scova in qualunque folla e mi si siede accanto tutto soddisfatto. Il cacciatore non chiede mai scusa.",
		"Fra tutti gli occhi di una folla, i primi a individuarmi sono quelli della bestia di un cacciatore. Scodinzola, fa le fusa o ringhia, e tutti si voltano a vedere perché.",
	},
	["cls.rogue.muse.w29.wry.007"] = {
		"Basta passare un'ora accanto a uno stregone col suo demone al seguito e di colpo la persona affidabile sono io. Potrei quasi abituarmici.",
		"Gli stregoni sono l'unica compagnia accanto a cui sembro la scelta onesta. La gente si scosta dal demone e viene dritta da me, e non ho cuore di disilluderla.",
	},
	["cls.rogue.muse.w29.wry.008"] = {
		"Se un giorno mi impiccano, spero almeno in una corda come si deve. Mi seccherebbe finire su una cosa sfilacciata.",
		"Ogni ladro tiene una battuta pronta per il patibolo. La mia la sto ancora lucidando. Ci tengo che faccia ridere.",
	},
	["cls.rogue.muse.w29.wry.009"] = {
		"Ho già scelto le mie ultime parole: «Non ero io.» Brevi, familiari, e forse perfino vere.",
		"Qualunque cosa mi faccia fuori, so già cosa dirò: «A mia discolpa, era già aperto.»",
	},
	["cls.rogue.muse.w29.wry.010"] = {
		"strofina tra pollice e indice un rame consumato, l'unica moneta che non spende mai, e lo rimette nella stessa identica tasca.",
		"sfiora il rame portafortuna cucito in un polsino: un piccolo rito così rapido che potrebbe passare per una grattata.",
	},
	["cls.rogue.muse.w29.wry.011"] = {
		"Mai fischiettare durante un lavoro, dicono i vecchi del mestiere. Non so perché. Non ho mai fischiettato e non mi hanno mai preso: chi sono io per discutere?",
		"Chi fischietta mentre lavora si tira dietro le guardie, giurano i più vecchi del mestiere. Nessuno l'ha mai verificato, e nessuno ci tiene.",
	},
	["cls.rogue.muse.w29.wry.012"] = {
		"Prima lo stivale sinistro, sempre. Non credo che conti. Solo che non conosco nessuno che abbia cominciato dal destro e sia ancora qui a raccontarlo.",
		"Allaccio il sinistro prima del destro. Pura superstizione. Smetterei, se trovassi una ragione più forte dell'abitudine.",
	},
	["cls.rogue.muse.w29.wry.013"] = {
		"Vesti abbastanza dimesso da sparire tra la gente e prima o poi qualcuno ti mette in mano un rame per pietà. Li tengo: rifiutarli sembrerebbe scortese.",
		"Il mio travestimento migliore, a quanto pare, è «anima in disgrazia». Certi sconosciuti di buon cuore mi offrono una scodella di zuppa. Non ho il coraggio di dire che ho appena mangiato.",
	},
	["cls.rogue.muse.w29.wry.014"] = {
		"Tutta la mia cura, e un gatto riesce ancora a fissarmi finché non mi sento in dovere di andarmene.",
		"I gatti vedono tutto e non lo dicono a nessuno. Fra tutte le creature, sono le uniche che mi fanno sentire un dilettante.",
	},
	["cls.rogue.muse.w29.wry.015"] = {
		"Ho letto ogni avviso di taglia su ogni bacheca che ho incontrato. In nessuno ci sono io. Mi dico che è bravura. Una piccola parte di me si offende.",
		"Nessuno si è mai preso la briga di disegnare la mia faccia su un manifesto. Per il mestiere, splendido. Per l'amor proprio, un po' meno.",
	},
	["cls.rogue.muse.w29.wry.016"] = {
		"Compravo il pane. Tutto qui. I miei piedi camminano così, punto.",
		"Pane. Cercavo del pane. Devono proprio guardarmi tutti così?",
	},
	["cls.rogue.muse.w29.wry.017"] = {
		"Gli osti mi danno un'occhiata e mi assegnano il tavolo vicino alla porta. L'avrei scelto comunque, ma brucia un po' essere letti così in fretta.",
		"Ogni oste mi fa sedere dove può tenermi d'occhio. Buffo: è lo stesso posto che avrei scelto io per tenere d'occhio lui.",
	},
	["cls.rogue.muse.w29.wry.018"] = {
		"inciampa in qualcosa di assolutamente banale e si ricompone con la dignità sbrigativa di chi l'aveva fatto apposta.",
		"inciampa nel nulla, si raddrizza all'istante e si guarda intorno per capire se il mondo se n'è accorto.",
	},
	["cls.rogue.muse.w29.wry.019"] = {
		"So aprire quasi tutto senza un suono. Mi è anche capitato, più di una volta, di spingere con forza una porta che andava tirata. Tutte e due le cose sono vere. Se ne racconta una sola.",
		"Con tutta la mia attenzione, le porte che mi sconfiggono non sono mai quelle chiuse a chiave. Sono quelle che si aprono dall'altra parte.",
	},
	["cls.rogue.muse.w29.wry.020"] = {
		"Niente rovina un'uscita discreta come una moneta che scivola dalla manica e rotola tintinnando lontanissimo. Tutti si voltano. Io accenno un inchino.",
		"Una moneta caduta è la cosa più rumorosa del mondo. Quando è mia, la raccolgo con calma, come se volessi proprio esaminare il pavimento.",
	},
	["cls.rogue.muse.w29.wry.021"] = {
		"Che nome ho dato l'ultima volta? Era buono. Convincente. Sparito del tutto.",
		"Un nome l'ho detto di sicuro. Un bel nome, facile da dimenticare. Infatti l'ho dimenticato anch'io.",
	},
	["cls.rogue.muse.w29.wry.022"] = {
		"Sparisce qualcosa e tutte le teste si girano verso chi veste di cuoio morbido. Di solito sono l'unica persona presente che di sicuro non l'ha presa.",
		"Basta perdere un anello vicino a me e il primo sospetto sono io. È un complimento, in un certo senso, e un'offesa per chi l'ha davvero in tasca.",
	},
	["cls.rogue.muse.w29.wry.023"] = {
		"Devo ai guerrieri più di quanto sappiano. Ogni volta che uno di loro urla e carica, una dozzina d'occhi va da quella parte, e nessuno dalla mia.",
		"Viva i guerrieri e i loro strilli. Niente mi regala un minuto tranquillo come qualcun altro che fa baccano con piena convinzione.",
	},
	["cls.rogue.muse.w29.wry.024"] = {
		"I sacerdoti mi guardano con una tristezza dolce e paziente, come se avessero già cominciato a pregare per me. Non l'ho mai chiesto. Ho il sospetto che funzioni.",
		"Quando un sacerdote mi augura la pace, il suo tono somiglia meno a una benedizione e più a un'allusione.",
	},
	["cls.rogue.muse.w29.wry.025"] = {
		"I druidi diventano felini e se ne vanno in giro senza un rumore. Io ci ho messo un'eternità a imparare quello che a loro viene cambiando forma. Ingiusto è dire poco.",
		"Un druido in forma di felino si muove più piano di me, e nemmeno ci prova. Ho deciso di non pensarci.",
	},
	["cls.rogue.muse.w29.wry.026"] = {
		"Due ladri nello stesso posto passano tutto il tempo a fingere educatamente di non vedersi, e ognuno sa benissimo dove l'altro tiene i coltelli.",
		"Saluta un altro del mestiere e non ricevi niente. Ignoralo, e ti regala un sorrisetto d'approvazione.",
	},
	["cls.rogue.muse.w29.wry.027"] = {
		"Nessuno in questo mestiere parla di invecchiare. Non è modestia. È che l'argomento salta fuori così di rado.",
		"I ladri si ritirano in campagna, dice la gente. Di solito sotto.",
	},
	["cls.rogue.muse.w29.wry.028"] = {
		"A volte una guardia incrocia il mio sguardo, mi fa l'occhiolino e tira dritto. Non saprò mai cosa sapeva. Mi rovina la settimana.",
		"Niente mi turba come una guardia che sorride. Il cipiglio lo capisco. Un sorriso vuol dire che sa qualcosa, o crede di saperlo.",
	},
	["cls.rogue.muse.w29.wry.029"] = {
		"Le guardie adulte mi guardano attraverso. Un bambino di sei anni mi vede subito e mi indica. Non ho mai trovato una tecnica che funzioni coi bambini.",
		"I bambini non si lasciano ingannare da niente. Mi vedono, mi indicano e lo annunciano a chiunque possa sentire, con enorme soddisfazione.",
	},
	["cls.rogue.muse.w29.wry.030"] = {
		"Quando qualcuno mi fa i complimenti per gli stivali, do per scontato che mi stia prendendo le misure per una descrizione. Ringrazio lo stesso. L'educazione non costa nulla.",
		"Se uno sconosciuto mi dice che ho gli occhi buoni, passo il resto della giornata a chiedermi dove ho sbagliato.",
	},
	["cls.rogue.muse.w29.wry.031"] = {
		"La prima moneta di ogni lavoro va al primo mendicante che incontro. Non è bontà. Certi del mestiere giurano che la fortuna se ne accorge, e non ho voglia di scoprire il contrario.",
		"Una moneta di ogni lavoro va a chi ne ha più bisogno. Chiamatela carità. Io la chiamo dare alla fortuna la sua parte.",
	},
	["cls.rogue.muse.w29.wry.032"] = {
		"I mercanti mi fissano le mani per tutto il tempo che guardo la merce. Ho cominciato a guardarla molto lentamente, così fanno un po' di esercizio.",
		"Un mercante che mi vede arrivare sposta le cosette di valore in fondo al banco. Ammiro l'istinto. Farei lo stesso.",
	},
	["cls.rogue.muse.w29.wry.033"] = {
		"Faccia innocente. Innocente. No, così è peggio.",
		"Sopracciglia rilassate. Bocca morbida. Ecco: nessun pericolo. Quasi.",
	},
	["cls.rogue.muse.w29.wry.034"] = {
		"Se qualcuno chiede, ero qui tutto il tempo. Ed è vero. È proprio questo che lo rende sospetto.",
		"Per la cronaca, non ho fatto niente. Mi piacerebbe vederlo scritto da qualche parte, per una volta.",
	},
	["cls.rogue.muse.w29.wry.035"] = {
		"Si dice che lo SI:7 tenga un fascicolo su chiunque valga la pena di sorvegliare. Certi giorni ne ho la certezza, di esserci dentro. Altri mi offendo all'idea di non esserci.",
		"Corre voce che lo SI:7 conosca il nome di ogni ladro del regno. Mi piacerebbe sapere quale hanno scritto per me.",
	},
	["cls.rogue.muse.w29.wry.036"] = {
		"Si dice che chi viene mandato da Ravenholdt non bussi mai. Io busso a tutto, così almeno nessuno mi scambierà per uno dei loro.",
		"Quelli di Ravenholdt, raccontano, non si vedono mai arrivare. Io ogni tanto mi faccio vedere arrivare apposta, per evitare equivoci.",
	},
	["cls.rogue.muse.w29.wry.037"] = {
		"A Orgrimmar la gente gira alla larga dal Cleft of Shadow, e chi ne esce si becca una lunga occhiata. Ho imparato a godermela, quell'occhiata.",
		"Accenna a qualche affare nel Cleft of Shadow e guarda le sopracciglia di un soldato salire. Anche i più duri, dopo, tengono una mano sulla borsa.",
	},
	["cls.rogue.muse.w29.wry.038"] = {
		"fruga in ogni tasca cercando una moneta che giurerebbe di avere, trova un bottone, e lo rimette via con dignità.",
		"rovescia una tasca con speranza, ci trova solo pelucchi e la rimette a posto come se fosse tutto previsto.",
	},
	["cls.rogue.muse.w29.wry.039"] = {
		"C'è chi nel mestiere si porta dietro una zampa di coniglio. Io porto lacci di ricambio. L'unica fortuna di cui mi fido è quella con cui ci si allacciano gli stivali.",
		"Amuleti, gettoni, nodi portafortuna: li ho visti tutti alle cinture di chi fa il mio mestiere. L'amuleto più affidabile che conosca è una tasca senza buchi.",
	},
	["cls.rogue.muse.w29.wry.040"] = {
		"Se mai mi prendono, ho intenzione di comportarmi con tale cortesia che si sentiranno in colpa.",
		"Se dovesse finire in una cella, almeno nessuno lì dentro avrà mai avuto maniere migliori delle mie. Il carceriere sentirà la mia mancanza.",
	},
	["cls.rogue.muse.w29.wry.041"] = {
		"I maghi attraversano un portale e sono in una capitale in un istante. Io cammino. A ogni miglio mi dico che forma il carattere.",
		"L'invidia non mi appartiene. Quasi. Poi un mago si fa comparire la cena dal nulla e mi ricordo quanto costa una pagnotta.",
	},
	["cls.rogue.muse.w29.wry.042"] = {
		"I guaritori tengono un po' di pazienza in più per me. Chi fa il mio mestiere tende ad aver bisogno di rattoppi in posti strani, e a spiegarli male.",
		"Chiedi a un guaritore dove si fanno male quelli come me e sospirerà. Dita, caviglie e orgoglio, più o meno in quest'ordine.",
	},
	["cls.rogue.muse.w29.wry.043"] = {
		"Per una persona che studia ogni via d'uscita, mi perdo con una facilità sorprendente su una strada aperta.",
		"Una porta nascosta la trovo in un minuto. Un cartello stradale, in un'ora. Il mestiere affina certi sensi e lascia marcire gli altri.",
	},
	["cls.rogue.muse.w29.wry.044"] = {
		"Cammina in silenzio abbastanza a lungo e diventi un pericolo per la gente comune. Faccio cadere vassoi interi a cuochi adulti solo salutandoli.",
		"Metà delle persone che saluto fa un salto. Ho cominciato a schiarirmi la voce con educazione prima di parlare. Serve a poco.",
	},
	["cls.rogue.muse.w29.wry.045"] = {
		"canticchia qualche nota, si sorprende a farlo e smette con aria colpevole.",
		"comincia a fischiettare, ci ripensa e trasforma il fischio in un colpetto di tosse molto dignitoso.",
	},
	["cls.rogue.muse.w29.wry.046"] = {
		"Nessuno in questo mestiere chiede un'indennità di rischio. Il lavoro intero è rischio. La paga è solo una diceria.",
		"Rischioso? Certo. Se non lo fosse, lo farebbe qualcuno di onesto a metà prezzo.",
	},
	["cls.rogue.muse.w29.wry.047"] = {
		"Ogni tanto penso a un lavoro onesto. Poi penso agli orari, al padrone, alla divisa di lana che pizzica, e mi passa.",
		"Avrei potuto fare il fornaio. In piedi prima degli uccelli, farina nelle orecchie, e la paga in rame. No, grazie.",
	},
	["cls.rogue.muse.w29.wry.048"] = {
		"si guarda alle spalle per abitudine mentre fa qualcosa di assolutamente innocente, poi ride piano di sé.",
		"assume un'aria colpevole senza alcun motivo, se ne accorge e prova a sembrare innocente, il che è persino peggio.",
	},
	["cls.rogue.muse.w29.wry.049"] = {
		"posa una moneta sempre a faccia in su, mai al rovescio, come se contasse qualcosa.",
		"lancia una moneta per decidere una sciocchezza, la risposta non va bene, e la rilancia finché la moneta non si mette d'accordo.",
	},
	["cls.rogue.muse.w29.wry.050"] = {
		"In ogni paese i cani mi abbaiano dietro. Non per ostilità: più che altro un commento professionale.",
		"Nessun cane si è mai fidato di me, e nessun cane ha mai sbagliato. Li rispetto per questo, dall'altro lato della strada.",
	},
	["cls.rogue.muse.w29.wry.051"] = {
		"La morte e le tasse. Una la schivo da sempre. Datemi tempo per l'altra.",
		"Tasse? Mai pagata una. Con la morte ci sto lavorando.",
	},
	["cls.rogue.muse.w29.wry.052"] = {
		"Che splendida giornata: nessuno mi ha degnato di uno sguardo.",
		"Nessuno si è accorto di me. Potrei piangere d'orgoglio.",
	},
	["cls.rogue.muse.w29.wry.053"] = {
		"Basta restare immobili in una casa elegante, con addosso qualcosa di semplice, e qualcuno ti mette in mano un vassoio. Ho portato più vassoi di quanti voglia ammettere.",
		"Il travestimento più semplice del mondo è un grembiule da servitore. Il guaio è che poi la gente si aspetta che servi davvero.",
	},
	["cls.rogue.muse.w29.wry.054"] = {
		"Ogni mia cicatrice ha una storia buffa e una vera. Racconto quella buffa. Quella vera di solito riguarda uno steccato che non avevo visto.",
		"Chiedimi di una cicatrice e mi invento lì per lì qualcosa di eroico. Chiedimelo due volte e avrai un eroe diverso. La verità c'entra con un gradino.",
	},
	["cls.rogue.muse.w29.wry.055"] = {
		"Quando qualcuno mi chiede che lavoro faccio, rispondo «un po' di tutto». È la bugia più sincera che conosca. Soprattutto il «tutto».",
		"«E tu di che ti occupi?» «Oh, di questo e di quello.» Soprattutto di quello. Del quello non chiedete mai.",
	},
	["cls.rogue.muse.w29.wry.056"] = {
		"bussa due volte sul legno più vicino dopo aver detto qualcosa di speranzoso, poi una terza, per scrupolo.",
		"si lascia sfuggire un commento ottimista, fa una smorfia per averlo detto ad alta voce e tocca piano del legno per annullarlo.",
	},
	["cls.rogue.muse.w29.wry.057"] = {
		"ripassa tra sé una spiegazione perfettamente innocente per qualcosa di cui nessuno ha chiesto.",
		"sembra preparare un alibi, in silenzio e nei minimi dettagli, senza un motivo che chiunque saprebbe indicare.",
	},
	["cls.rogue.muse.w29.wry.058"] = {
		"indietreggia contro qualcosa che sferraglia, si blocca, e poi finge con enorme convinzione che sia stato qualcun altro.",
		"fa cadere un oggettino, lo riprende a un dito da terra e si lascia sfuggire un minuscolo verso compiaciuto.",
	},
	["cls.rogue.muse.w29.wry.059"] = {
		"legge un immaginario avviso di taglia sospeso nell'aria, aggrotta la fronte per la scarsa somiglianza e corregge il naso con un dito.",
		"finge di tenere un avviso di taglia accanto al proprio viso, giudica la somiglianza scarsa e lascia cadere lo scherzo.",
	},
	["cls.rogue.muse.w29.wry.060"] = {
		"Io, {g:un ladro|una ladra}? Mi ferisci. Hai ragione, ma mi ferisci.",
		"Io avrei un'aria losca? Solo in parte, te lo assicuro.",
	},
	["cls.rogue.muse.w29.wry.061"] = {
		"Moneta fortunata, lacci fortunati, stivale sinistro fortunato. Bene. Niente può andare storto.",
		"Tocchiamo ferro. Un'altra volta. Ecco. Adesso vediamo se il mondo ci prova.",
	},
	["cls.rogue.muse.w29.wry.062"] = {
		"Nessuno ha visto. Bene. Andiamo avanti.",
		"Non è mai successo. D'accordo? D'accordo.",
	},
	["cls.rogue.muse.w29.wry.063"] = {
		"Gli addestratori hanno un sorriso tutto loro per i principianti che provano a camminare piano. Ultimamente l'ho visto spesso.",
		"I miei addestratori continuano a dirmi che migliorerò. Lo dicono con grande gentilezza, ed è così che capisco quanto ho ancora da fare.",
	},
	["cls.rogue.attack.w34.jab.001"] = {
		"Tocca a te. Vedi di sorprendermi.",
		"A te la mossa, e che sia bella.",
		"Prego. Io la mia l'ho fatta.",
	},
	["cls.rogue.attack.w34.jab.002"] = {
		"Se batti le ciglia, poi te la devo spiegare.",
		"Questa era la versione svelta. A richiesta c'è quella lenta.",
		"Svelta, eh? Ci vuole di più a raccontarla.",
	},
	["cls.rogue.attack.w34.jab.003"] = {
		"Sbaglia mira, fammi la cortesia.",
		"Un po' più in là, se puoi. Grazie in anticipo.",
	},
	["cls.rogue.attack.w34.jab.004"] = {
		"Con te ho già finito la pazienza.",
		"Con tutto quello che potrei guardare, mi tocchi tu.",
		"Ma sei sempre lì davanti?",
	},
	["cls.rogue.attack.w34.jab.005"] = {
		"Tutta qui, la tua velocità?",
		"Non è che di te esiste una versione più svelta?",
	},
	["cls.rogue.attack.w34.jab.006"] = {
		"Hai un lato debole. Non ti dico quale.",
		"So da che parte cedi. Me lo tengo per me.",
	},
	["cls.rogue.attack.w34.jab.007"] = {
		"Prima la fretta, poi l'errore. Io sono qui per l'errore.",
		"Sbrigati a sbagliare.",
	},
	["cls.rogue.attack.w34.jab.008"] = {
		"Smetto quando smetti tu.",
		"Molla prima tu, poi ci penso.",
		"Fermarmi? Comincia tu.",
	},
	["cls.rogue.attack.w34.jab.009"] = {
		"Piccolo cambio di programma. Il tuo.",
		"Il tuo piano è stato corretto. No, nessuno ti ha chiesto niente.",
	},
	["cls.rogue.attack.w34.jab.010"] = {
		"Ce l'hai con me? Mettiti in fila.",
		"Arrabbiati pure. Prima di te ce n'è parecchi.",
	},
	["cls.rogue.attack.w34.jab.011"] = {
		"Continua così, mi aiuti tantissimo.",
		"Rifalla uguale. L'avevo quasi imparata a memoria.",
		"Due volte la stessa cosa? Tu mi vizi.",
	},
	["cls.rogue.attack.w34.jab.012"] = {
		"Meglio a te che a me.",
		"Qui qualcuno sta perdendo. Ho controllato: non sono io.",
		"Non farei cambio con te nemmeno per un sacco d'oro.",
	},
	["cls.rogue.attack.w34.jab.013"] = {
		"Vieni un po' più vicino, che risparmio le gambe.",
		"Ti avvicini tu? Tutto questo camminare...",
	},
	["cls.rogue.attack.w34.jab.014"] = {
		"Più in là, grazie. Mi stai addosso.",
		"Lo spazio per un gomito, chiedo troppo?",
		"Devi proprio starmi sui piedi?",
	},
	["cls.rogue.attack.w34.jab.015"] = {
		"Dove vuoi, ma non gli stivali: ne ho un paio solo.",
		"Graffia me, passi. Gli stivali no.",
	},
	["cls.rogue.attack.w34.jab.016"] = {
		"Se vuoi andare nel panico, fai pure.",
		"Riesce meglio, se ti agiti.",
		"Un po' di panico da parte tua mi farebbe comodo.",
	},
	["cls.rogue.attack.w34.jab.017"] = {
		"Sei tu che rallenti o sono io che miglioro?",
		"Stanchezza? Se ti consola, la fingo anch'io.",
	},
	["cls.rogue.attack.w34.jab.018"] = {
		"Molla adesso. Ho uno stivale da aggiustare, e mi fai perdere tempo.",
		"Lascia perdere. Non c'è niente di cui arrossire.",
	},
	["cls.rogue.attack.w34.jab.019"] = {
		"Credimi, anch'io vorrei essere altrove.",
		"Neanche tu piaci a me.",
		"Tu non ti diverti, io nemmeno. Eppure.",
	},
	["cls.rogue.attack.w34.jab.020"] = {
		"Sdraiati. Al terreno non dispiace.",
		"Per terra si sta comodissimi, mi dicono.",
		"Siediti pure. Più giù. Ancora più giù.",
	},
	["cls.rogue.attack.w34.jab.021"] = {
		"Ti avviserei, ma poi lo sapresti.",
		"Te la spiegherei, ma poi va a finire che la schivi.",
	},
	["cls.rogue.attack.w34.jab.022"] = {
		"Odiami di meno e guardami di più.",
		"Meno rabbia, più attenzione. Il consiglio è gratis.",
	},
	["cls.rogue.attack.w34.jab.023"] = {
		"Questo è per lo spavento!",
		"Mi hai fatto saltare. Io odio saltare.",
		"Mi hai messo paura, e adesso sono di malumore.",
	},
	["cls.rogue.attack.w34.jab.024"] = {
		"Dimmi tu quando.",
		"Quando ne hai a sufficienza, fammi un cenno.",
		"Se vuoi che finisca, basta cadere.",
	},
	["cls.rogue.attack.w34.jab.025"] = {
		"La prossima la odierai.",
		"Adesso viene la parte brutta.",
		"Se questa non ti è piaciuta, ho cattive notizie.",
	},
	["cls.rogue.attack.w34.jab.026"] = {
		"E va bene. Facciamola faticosa.",
		"Come vuoi tu. La strada lunga.",
	},
	["cls.rogue.attack.w34.jab.027"] = {
		"Occhi su di me. O quello che hai al loro posto.",
		"Guarda bene, qualunque cosa usi per guardare.",
	},
	["cls.rogue.attack.w34.jab.028"] = {
		"Che testardaggine.",
		"Ma di che cosa ti hanno fatto, di dispetto?",
		"Non vieni giù facilmente, l'ho notato.",
	},
	["cls.rogue.attack.w34.jab.029"] = {
		"mostra i denti. Potrebbe essere un sorriso.",
		"conserva per tutto il tempo un sorrisetto che non aiuta nessuno.",
	},
	["cls.rogue.attack.w34.jab.030"] = {
		"fa spallucce al nemico e un passo di lato.",
		"scrolla le spalle, figurarsi, e continua a muoversi.",
	},
	["cls.rogue.attack.w34.jab.031"] = {
		"schiocca la lingua verso il nemico, come si sgrida un mulo.",
		"sbuffa in faccia al nemico, come davanti a una battuta fiacca.",
	},
	["cls.rogue.attack.w34.jab.032"] = {
		"Sinistro, questo colpo? È solo sbrigativo.",
		"Lo chiamano sinistro. Io avrei detto pratico.",
	},
	["cls.rogue.attack.w34.jab.033"] = {
		"Posso metterla qui, questa?",
		"Largo, che si passa.",
		"Questa te la lascio... mah, da qualche parte addosso.",
	},
	["cls.rogue.attack.w34.jab.034"] = {
		"È da un po' che volevo dartelo.",
		"Ecco a cosa serviva tutto il resto.",
		"Ci ho messo un bel po' per arrivare a questo.",
	},
	["cls.rogue.attack.w34.jab.035"] = {
		"Stavolta le spallucce non bastano!",
		"Su, sdrammatizza questo.",
		"Adesso ridi, se ti riesce.",
	},
	["cls.rogue.attack.w34.jab.036"] = {
		"Hai lasciato la schiena incustodita.",
		"Una schiena così, e nessuno che ci bada?",
	},
	["cls.rogue.attack.w34.jab.037"] = {
		"Ehi. Da questa parte.",
		"Non voltarti. Ecco, lo sapevo.",
		"No, dall'altro lato. Eccomi.",
	},
	["cls.rogue.attack.w34.jab.038"] = {
		"Questo giro lo salti.",
		"Riposati un pochino. Insisto.",
		"Mi sa che ti serve una pausa. A me di sicuro.",
	},
	["cls.rogue.attack.w34.jab.039"] = {
		"Colpisci pure. Qui è quasi tutta aria.",
		"Prova, prova. Io sarò appena accanto.",
		"Mira a me: è il modo migliore per non prendermi.",
	},
	["cls.rogue.attack.w34.jab.040"] = {
		"Da qui in poi si va di fretta.",
		"Finora era una passeggiata.",
		"Tieniti forte: ora accelero.",
	},
	["cls.rogue.attack.w34.jab.041"] = {
		"Prima lo stivale, poi le domande.",
		"Gli stivali servono anche a questo.",
		"Con gli omaggi del mio stivale sinistro.",
	},
	["cls.rogue.attack.w34.jab.042"] = {
		"Niente di tutto questo, grazie.",
		"Eh no. Proprio no.",
		"Qualunque cosa avessi in mente: no.",
	},
	["cls.rogue.attack.w34.jab.043"] = {
		"Vediamo da che parte ti smonti.",
		"Tutta quella corazza. Da qualche parte si aprirà.",
	},
	["cls.rogue.attack.w34.jab.044"] = {
		"Chi, io? Quasi non ci sono.",
		"Non badare a me. Va' a infastidire qualcosa di più grosso.",
		"Sono poca cosa, davvero. Lasciami perdere.",
	},
	["cls.rogue.attack.w34.jab.045"] = {
		"Ottimo momento per non fare nulla.",
		"E ora niente. Proprio niente, per favore.",
	},
	["cls.rogue.attack.w34.jab.046"] = {
		"Attenzione alla polvere!",
		"La polvere costa poco. È vederci che costa caro.",
	},
	["cls.rogue.attack.w34.move.001"] = {
		"Invento sul momento. Si nota?",
		"Non so neanch'io cosa faccio dopo. Preoccupante, vero?",
		"Inutile studiarmi: sto improvvisando.",
	},
	["cls.rogue.attack.w34.move.002"] = {
		"Nella mia testa era più elegante.",
		"Brutta a vedersi, lo so. Non me ne vanto.",
		"Non imitarla: mi è venuta storta.",
	},
	["cls.rogue.attack.w34.move.003"] = {
		"Accidenti, volevo fare l'altra.",
		"Trucco sbagliato. Fa niente, ormai è andata.",
		"Ah, questa mossa. A me serviva sua cugina.",
	},
	["cls.rogue.attack.w34.move.004"] = {
		"Hai lasciato un buco. Mi ci trasferisco.",
		"È libero lì? Adesso sì.",
		"Un po' di spazio per me? Che gentilezza.",
	},
	["cls.rogue.attack.w34.move.005"] = {
		"Se è andata a segno, era voluta. Se no, prendevo la rincorsa.",
		"A segno o a vuoto, la difendo.",
	},
	["cls.rogue.attack.w34.move.006"] = {
		"Mai vista, questa? Sei in buona compagnia.",
		"Ti giunge nuova? Tienila, io ne ho altre.",
	},
	["cls.rogue.attack.w34.move.007"] = {
		"Lì dentro c'era un trucco. Cercalo.",
		"Un pezzo era finto. Non ricordo quale.",
		"Ti è sfuggita la parte astuta. Capita a molti.",
	},
	["cls.rogue.attack.w34.move.008"] = {
		"Ah! Che spettacolo, visto da lì!",
		"Ah! Avrei pagato per vederla dalla tua parte.",
	},
	["cls.rogue.attack.w34.move.009"] = {
		"Quello è il mio posto. Spostati.",
		"Stai proprio dove vorrei stare io.",
		"Fatti più in là!",
	},
	["cls.rogue.attack.w34.move.010"] = {
		"Acqua. Acqua. Fuochino... no, acqua.",
		"Acqua! Acqua gelata! Questo gioco non fa per te.",
	},
	["cls.rogue.attack.w34.move.011"] = {
		"Alto, basso, in mezzo. Ne puoi coprire due.",
		"Sopra hai coperto, sotto anche. E in mezzo?",
	},
	["cls.rogue.attack.w34.move.012"] = {
		"Ahi. No, ho fatto da me. Continua pure.",
		"Il mio stesso piede. Non una parola.",
	},
	["cls.rogue.attack.w34.move.013"] = {
		"Spero che qualcuno guardi: due volte non mi riesce.",
		"Qualcuno ha visto? Non era niente male.",
	},
	["cls.rogue.attack.w34.move.014"] = {
		"Mezzo passo. Tra la furbizia e il disastro c'è sempre e solo mezzo passo.",
		"Mezzo passo di troppo. Accorcia il prossimo.",
	},
	["cls.rogue.attack.w34.move.015"] = {
		"Cos'hanno appena fatto i miei piedi? Da ricordare. E da rifare apposta.",
		"Non sapevo di saperla fare, questa.",
	},
	["cls.rogue.attack.w34.move.016"] = {
		"Si muove, si assesta, si muove. Vai mentre si assesta.",
		"Si sta assestando. Ora, e senza garbo.",
		"Lascia che si metta comodo. Poi rovinagli tutto.",
	},
	["cls.rogue.attack.w34.move.017"] = {
		"Troppo lontano per colpire, troppo vicino per pensare. Scegli.",
		"Più sotto o più in là. Basta che non sia qui.",
	},
	["cls.rogue.attack.w34.move.018"] = {
		"È servito a qualcosa? Non guardare. Muoviti.",
		"Riuscita, non riuscita... lo scoprirò strada facendo.",
		"Ammirala dopo, se c'è qualcosa da ammirare.",
	},
	["cls.rogue.attack.w34.move.019"] = {
		"Ancora una e finisco nei guai. Ancora una.",
		"L'ultima e mi sposto. L'avevo detto anche prima.",
	},
	["cls.rogue.attack.w34.move.020"] = {
		"Funziona una volta sola. Era questa.",
		"Bruciato il trucco migliore. Che resta nel sacco?",
		"Questo è consumato. Inventa qualcosa.",
	},
	["cls.rogue.attack.w34.move.021"] = {
		"Il pensiero è arrivato dopo il gomito.",
		"Prima il gesto, poi l'idea. Che strano ordine.",
	},
	["cls.rogue.attack.w34.move.022"] = {
		"Al suo posto mi colpirei proprio adesso. Quindi, altrove.",
		"Io dove mi colpirei? Lì. Allora via da lì.",
	},
	["cls.rogue.attack.w34.move.023"] = {
		"Guarda tutto quello che gli mostro. Meglio mostrargli qualcosa di noioso.",
		"Che segua pure la parte di me che si agita.",
		"Agita qualcosa. Ci casca volentieri.",
	},
	["cls.rogue.attack.w34.move.024"] = {
		"Lasciagli qualcosa da inseguire. Chi insegue smette di pensare.",
		"Che desideri pure un pezzo di me. Una manica, diciamo. Solo la manica.",
	},
	["cls.rogue.attack.w34.move.025"] = {
		"Contare male apposta. Uno, due, cinque.",
		"Dopo il due si aspetta il tre. Salta il tre.",
	},
	["cls.rogue.attack.w34.move.026"] = {
		"Che pessima idea. La sto già facendo.",
		"Idea orrenda. Tardi, ci sono in mezzo.",
		"Chi l'ha pensata, questa? Ah. Io.",
	},
	["cls.rogue.attack.w34.move.027"] = {
		"Che silenzio, in testa. C'è solo il passo dopo.",
		"Qui dentro niente parole. Solo distanze.",
	},
	["cls.rogue.attack.w34.move.028"] = {
		"Mi sto divertendo? Meglio non rispondere.",
		"Non dovrebbe piacermi così tanto.",
		"Una parte di me se la spassa. Quale, però?",
	},
	["cls.rogue.attack.w34.move.029"] = {
		"Qualcosa si è allentato. Fibbia, cinghia, nervi? Dopo.",
		"Una cinghia che cede. Proprio adesso, si capisce.",
	},
	["cls.rogue.attack.w34.move.030"] = {
		"Questa è costata poco. La prossima si farà pagare.",
		"Tieni un po' di gambe per la fine.",
	},
	["cls.rogue.attack.w34.move.031"] = {
		"cambia passo a metà, come un carro che trova il tratto buono della strada.",
		"spezza apposta il proprio ritmo e ne comincia un altro.",
		"rallenta senza un motivo che il nemico possa indovinare, e poi non rallenta più.",
	},
	["cls.rogue.attack.w34.move.032"] = {
		"cede due passi e se ne riprende tre.",
		"presta al nemico un po' di terreno e lo riscuote con gli interessi.",
		"baratta un po' di terreno con un posto migliore dove stare.",
	},
	["cls.rogue.attack.w34.move.033"] = {
		"non è più dov'era.",
		"lascia al nemico un pezzo di terreno vuoto con cui vedersela.",
	},
	["cls.rogue.attack.w34.move.034"] = {
		"si muove in piccolo: un gomito, un fianco, mezzo tallone.",
		"sembra muoversi appena, eppure la distanza è un'altra.",
	},
	["cls.rogue.attack.w34.move.035"] = {
		"borbotta qualcosa di sgarbato nel bel mezzo della mossa.",
		"si lascia scappare una parolaccia a metà gesto.",
		"brontola contro il nemico, contro il terreno, contro tutto.",
	},
	["cls.rogue.attack.w34.move.036"] = {
		"traballa, si riprende e sfida il mondo a farne parola.",
		"agita un braccio per non cadere, e sembra quasi una cosa voluta.",
		"slitta un poco e finge che l'idea fosse quella.",
	},
	["cls.rogue.attack.w34.move.037"] = {
		"tiene i gomiti stretti, come in una bottega piena di stoviglie.",
		"si mette di profilo e diventa un pessimo bersaglio.",
		"si fa sottile, chissà come, tutto fianco e niente petto.",
	},
	["cls.rogue.attack.w34.move.038"] = {
		"si abbassa, gira e si rialza, tutto d'un pezzo.",
		"va giù e torna su nel punto meno gradito al nemico.",
		"si piega, ruota, si distende.",
	},
	["cls.rogue.attack.w34.move.039"] = {
		"per un attimo è tutto un lavoro di piedi: striscio, striscio, giro.",
		"lascia parlare gli stivali: parole corte, dette in fretta.",
	},
	["cls.rogue.attack.w34.move.040"] = {
		"esita, apposta o quasi.",
		"lascia una pausa dove nessuna persona assennata la lascerebbe.",
		"si ferma un istante: o è un'esca o sono i nervi.",
	},
	["cls.rogue.attack.w34.move.041"] = {
		"fa una gran scena a sinistra e sbriga le sue faccende a destra.",
		"indica una direzione col mento e prende l'altra.",
	},
	["cls.rogue.attack.w34.move.042"] = {
		"di colpo ha una gran fretta, e di colpo non ne ha più.",
		"scatta, si blocca, scatta.",
	},
	["cls.rogue.attack.w34.move.043"] = {
		"aggrotta la fronte, come chi infila un ago su un carro in corsa.",
		"ha il cipiglio di chi fa un lavoro minuto in cattiva compagnia.",
	},
	["cls.rogue.attack.w34.move.044"] = {
		"Questa era semplice. Quelle eleganti, se duri.",
		"Roba alla buona. L'eleganza viene dopo.",
	},
	["cls.rogue.attack.w34.move.045"] = {
		"Dritto dentro, dritto fuori, senza fermarsi a chiacchierare.",
		"Dentro, fuori, via. Niente ringraziamenti.",
		"Braccio corto, visita breve.",
	},
	["cls.rogue.attack.w34.move.046"] = {
		"Il colpo semplice. Il pane quotidiano del mestiere.",
		"Bello? No. Affidabile.",
	},
	["cls.rogue.attack.w34.move.047"] = {
		"mette un colpo corto e sgraziato dove se ne aspettava uno lungo.",
		"colpisce corto, col braccio già sulla via di casa.",
	},
	["cls.rogue.attack.w34.move.048"] = {
		"Tutto su questo. Niente da parte.",
		"Tutto adesso, prima che vada a male.",
	},
	["cls.rogue.attack.w34.move.049"] = {
		"smette di andare per il sottile.",
		"raccoglie tutto e lo spende in un solo colpo, basso e deciso.",
		"mette tutto il proprio peso dietro un'unica idea cattiva.",
	},
	["cls.rogue.attack.w34.move.050"] = {
		"Se non basta, mi tocca ricominciare da capo.",
		"Fa' che basti. La dispensa è vuota.",
	},
	["cls.rogue.attack.w34.move.051"] = {
		"Una schiena non mi guarda storto. Le preferisco.",
		"Tra una spalla e l'altra, senza gingillarsi.",
		"La schiena è il lato più silenzioso di chiunque.",
	},
	["cls.rogue.attack.w34.move.052"] = {
		"trova una schiena voltata e non spreca l'invito.",
		"entra nello spazio che il nemico ha smesso di sorvegliare e colpisce alla schiena.",
	},
	["cls.rogue.attack.w34.move.053"] = {
		"Se ha funzionato, mani a posto. Niente colpetti.",
		"Adesso non toccare. Non. Toccare.",
	},
	["cls.rogue.attack.w34.move.054"] = {
		"tira una stoccatina perfida che nessun maestro ammetterebbe di insegnare.",
		"punzecchia in fretta e con cattiveria, senza alcuna pretesa di stile.",
	},
	["cls.rogue.attack.w34.move.055"] = {
		"Non parare, non discutere. Non esserci e basta.",
		"In casa non c'è nessuno. Nessuno. Nessuno.",
	},
	["cls.rogue.attack.w34.move.056"] = {
		"si piega come una canna, da ogni parte tranne quella del colpo.",
		"ondeggia, si china, si scansa, e rifiuta ogni offerta.",
		"diventa un problema da trovare, pur restando in piena vista.",
	},
	["cls.rogue.attack.w34.move.057"] = {
		"Stammi dietro!",
		"Prendimi, se ci tieni!",
		"Gambe, adesso tocca a voi!",
	},
	["cls.rogue.attack.w34.move.058"] = {
		"Prima correre, poi decidere dove.",
		"Verso o via? Hanno scelto le gambe. Brave.",
	},
	["cls.rogue.attack.w34.move.059"] = {
		"parte di volata, gomiti e ginocchia dappertutto, dignità nessuna.",
		"si lancia a tutta corsa, con gli stivali che martellano.",
		"prima è lì, poi è lontano, e in mezzo non c'è stato niente.",
	},
	["cls.rogue.attack.w34.move.060"] = {
		"Non contarli. Falli arrivare e basta.",
		"Niente vuoti, adesso. Uno nell'altro, nell'altro, nell'altro.",
	},
	["cls.rogue.attack.w34.move.061"] = {
		"Un calcio. Addio alle belle arti.",
		"Tanta finezza, e alla fine uno stivale.",
	},
	["cls.rogue.attack.w34.move.062"] = {
		"Prima il guscio. Il resto aspetta.",
		"Fare leva, non picchiare. Come con le ostriche.",
		"Allentare adesso, ringraziarmi tra un minuto.",
	},
	["cls.rogue.attack.w34.move.063"] = {
		"mena un colpo che non doveva arrivare da nessuna parte.",
		"colpisce il nulla, e lo fa in modo assai credibile.",
	},
	["cls.rogue.attack.w34.move.064"] = {
		"Questo è di quelli lenti. Si avvia, e poi si bada ad altro.",
		"Dagli tempo. Il tempo gli piace.",
		"Per ora niente da vedere. Va lasciato sobbollire.",
	},
	["cls.rogue.buff.w34.ready.001"] = {
		"I guai comincino pure quando vogliono. Per una volta non sono io a farmi aspettare.",
		"Comincino pure. Sono in anticipo.",
	},
	["cls.rogue.buff.w34.ready.002"] = {
		"A posto. Che comincino gli errori, e che siano soprattutto degli altri.",
		"Tutto in ordine. Chi sbaglia per primo?",
		"I preparativi li ho fatti. Non serviranno, ma fanno una gran figura.",
	},
	["cls.rogue.buff.w34.ready.003"] = {
		"si alza, si risiede per un ultimo dettaglio, poi si alza sul serio.",
		"fa per andarsene, torna indietro a sistemare un'ultima cosa, e stavolta va.",
	},
	["cls.rogue.buff.w34.ready.004"] = {
		"La parte noiosa è fatta come si deve, così quella movimentata durerà poco. È l'unica ragione per cui la sopporto.",
		"Un po' di noia adesso, meno fatica poi. Ci sto.",
		"Meglio annoiarsi qui che pentirsi là.",
	},
	["cls.rogue.buff.w34.ready.005"] = {
		"Delle quaranta cose che possono andare storte, questa ne toglie una. Trentanove suona già più amichevole.",
		"Un pensiero in meno. Aveva parecchi amici.",
	},
	["cls.rogue.buff.w34.ready.006"] = {
		"Un minuto speso adesso. So quanto costa, lo stesso minuto, a comprarlo tardi.",
		"Il minuto va speso ora, finché costa poco.",
		"Lentezza? Macché. Sto pagando in anticipo.",
	},
	["cls.rogue.buff.w34.ready.007"] = {
		"I contrabbandieri hanno un detto: prepara con calma, così potrai partire di corsa.",
		"Calma nel fare i bagagli, fretta nel partire: parola di contrabbandieri.",
	},
	["cls.rogue.buff.w34.ready.008"] = {
		"fa un saltello sul posto, sente tintinnare qualcosa, trova il colpevole e risalta, stavolta nel silenzio più totale.",
		"saltella, ascolta, guarda male una fibbia e la mette a tacere.",
		"scuote una gamba, poi l'altra. Non tintinna niente.",
	},
	["cls.rogue.buff.w34.ready.009"] = {
		"Mi sono {g:preparato|preparata} ai guai che mi aspetto. Quelli di altro genere dovranno prendermi così come sono.",
		"Per quello che so immaginare, basta. Il resto lo invento sul momento.",
	},
	["cls.rogue.buff.w34.ready.010"] = {
		"Alla peggio ho perso un po' di tempo. Alla meglio, pure.",
		"Con un po' di fortuna, sarà stata tutta fatica sprecata.",
		"Speriamo che tanto scrupolo non serva a niente.",
	},
	["cls.rogue.buff.w34.ready.011"] = {
		"Quando ho paura, metto in ordine. E guarda che ordine, qui.",
		"È tutto in fila per bene. Devo avere una gran fifa.",
		"C'è chi cammina avanti e indietro. Io sistemo le cose.",
	},
	["cls.rogue.buff.w34.ready.012"] = {
		"I compiti li ho fatti. Dubito parecchio che li abbia fatti anche quello che mi aspetta là fuori.",
		"Io ho studiato. Vediamo se hanno studiato anche i guai.",
	},
	["cls.rogue.buff.w34.ready.013"] = {
		"lavora senza fretta e senza smancerie, come un fornaio prima di accendere i forni.",
		"procede con garbo, ogni gesto che comincia dove finisce il precedente.",
		"fa tutto a tatto, guardando altrove.",
	},
	["cls.rogue.buff.w34.ready.014"] = {
		"Sempre nello stesso ordine. Nei giorni storti la testa se ne va a spasso, e l'ordine lavora da solo.",
		"Prima questo, poi quello. Mai quello e poi questo.",
	},
	["cls.rogue.buff.w34.ready.015"] = {
		"E se non succede nulla, nessuno avrà mai oziato con altrettanta preparazione.",
		"Tanta cura, e magari finisce tutto in una scampagnata.",
		"Tanti preparativi per una passeggiata tranquilla? A me va benissimo.",
	},
	["cls.rogue.buff.w34.ready.016"] = {
		"Niente fretta. In fretta lavoro male.",
		"O si fa presto, o si fa in modo che io serva a qualcosa.",
		"È pronto quando lo dico io.",
	},
	["cls.rogue.buff.w34.ready.017"] = {
		"È uno strano modo di volersi bene, tutto questo controllare e provvedere. Ma è pur sempre bene, e non me ne avanza.",
		"È così che mi prendo cura di me. Può bastare.",
		"C'è chi si concede un bagno caldo. Io mi concedo precauzioni.",
	},
	["cls.rogue.buff.w34.ready.018"] = {
		"Le sorprese sono come la minestra: voglio sapere chi le ha cucinate, e preferisco averle cucinate io.",
		"Adoro le sorprese, purché le faccia io.",
	},
	["cls.rogue.buff.w34.ready.019"] = {
		"dà al lavoro un'ultima occhiata, di quelle che un compratore diffidente riserva a un cavallo a buon prezzo.",
		"esamina il risultato, non trova difetti e ci resta quasi male.",
		"scruta il risultato a occhi stretti. Promosso, per un pelo.",
	},
	["cls.rogue.buff.w34.ready.020"] = {
		"Tra poco mi sarò molto riconoscente, oppure avrò troppo da fare per dirmelo.",
		"Prego, non c'è di che. Sì, dico a me.",
	},
	["cls.rogue.buff.w34.ready.021"] = {
		"Mi sento a posto in tutto e per tutto, e la cosa mi preoccupa. Cos'ho dimenticato?",
		"Troppa sicurezza. Ripassiamo da capo.",
		"Manca qualcosa. O forse essere a posto fa questo effetto.",
	},
	["cls.rogue.buff.w34.ready.022"] = {
		"La mia parte è sistemata. Il resto dipende da chi sarà così sciocco da presentarsi.",
		"La tavola è apparecchiata. Vediamo chi si siede.",
		"Da parte mia è tutto in ordine. Venga pure il disordine.",
	},
	["cls.rogue.buff.w34.ready.023"] = {
		"Per una volta potrei farne a meno. Ho il sospetto che parecchie storie tristi comincino proprio così.",
		"Stanchezza o no, questo si fa.",
	},
	["cls.rogue.buff.w34.ready.024"] = {
		"Che nessuno starnutisca.",
		"Se a qualcuno scappa uno starnuto, abbia la cortesia di portarlo altrove.",
		"Niente rumori improvvisi, per favore. Questo è veleno.",
	},
	["cls.rogue.buff.w34.ready.025"] = {
		"Appena ho le mani occupate col veleno, comincia a prudermi il naso. Sempre. E sempre resta a prudere.",
		"Mi prude il naso. Ti pareva. Che pruda.",
	},
	["cls.rogue.buff.w34.ready.026"] = {
		"lavora a braccia tese, i gomiti larghi, con il riguardo che si deve a un cane addormentato.",
		"tiene il busto ben indietro e lascia avvicinare soltanto la punta delle dita.",
		"maneggia il veleno adagio, come si farebbe con una vespa.",
	},
	["cls.rogue.buff.w34.ready.027"] = {
		"Una goccia in meno ed è brodo. Una in più, e diventa un problema mio prima che di chiunque altro.",
		"Troppo lungo è brodo. Troppo forte è un funerale.",
	},
	["cls.rogue.buff.w34.ready.028"] = {
		"Mai fidarsi dell'odore di un veleno. I peggiori sono di un'educazione squisita.",
		"Sembra innocuo, all'odore? È la sua parte migliore.",
	},
	["cls.rogue.buff.w34.ready.029"] = {
		"Con questa roba uso le buone maniere. Da che parte stare, a lei non è mai importato.",
		"Il veleno non ha amici. Cerco di ricordarmi che vale anche per me.",
		"Con garbo, adesso. Morde chi ha più vicino.",
	},
	["cls.rogue.buff.w34.ready.030"] = {
		"sposta una crosta di pane lontano dal veleno, valuta la distanza, e la sposta del doppio.",
		"guarda il pane rimasto accanto al veleno e, a malincuore, ci rinuncia.",
	},
	["cls.rogue.buff.w34.ready.031"] = {
		"Anni di veleni, e il succo è uno solo: ricordarsi dove si è posato il tappo.",
		"Dopo anni di veleni, il tappo continuo a perderlo.",
		"Maneggio veleni da anni. Il mio solo segreto è la noia.",
	},
	["cls.rogue.buff.w34.ready.032"] = {
		"La pietra fa sst, sst, sst lungo il filo. Credo che dica a me.",
		"Sst, fa la pietra. E io sto in silenzio.",
	},
	["cls.rogue.buff.w34.ready.033"] = {
		"Quando smette di lagnarsi, è affilata. Magari funzionasse anche con la gente.",
		"Lei stride, io insisto. Dopo mi ringrazierà.",
		"Affilata quanto basta per chiudere una discussione.",
	},
	["cls.rogue.buff.w34.ready.034"] = {
		"passa un filo scucito sul taglio appena rifatto e lo guarda diventare due.",
		"prova il taglio su un filo che pende. Vince il taglio.",
		"taglia un filo in due, così, per vedere.",
	},
	["cls.rogue.buff.w34.ready.035"] = {
		"Una tacca, e non ho idea di dove l'abbia presa. La spiano, e non se ne parli più.",
		"E questa tacca da dove salta fuori? Lascia stare.",
		"Una tacca in meno. La prossima è già in viaggio.",
	},
	["cls.rogue.buff.w34.ready.036"] = {
		"Se il filo è smussato ti tocca spingere, e chi spinge smette di ragionare.",
		"L'acciaio che non taglia è una fatica. Io le fatiche le evito.",
	},
	["cls.rogue.buff.w34.ready.037"] = {
		"appoggia la pietra, trova l'angolo, e per un po' smette di rispondere alle domande.",
		"si china sulla pietra, e non sente altro che quel raschiare.",
		"saggia il filo, storce la bocca e torna alla pietra.",
	},
	["cls.rogue.buff.w34.ready.038"] = {
		"Il filo dev'essere migliore della mia mira. La mia mira va a giornate.",
		"Un buon filo, se la mira è scarsa, aiuta.",
	},
	["cls.rogue.buff.w34.ready.039"] = {
		"All'arma ho badato io. Adesso tocca a lei badare a me.",
		"Io ho fatto la mia parte. Ora l'arma faccia la sua.",
	},
	["cls.rogue.buff.w34.ready.040"] = {
		"Eccoti servita, arma mia. Adesso non hai più scuse. E purtroppo nemmeno io.",
		"Sei uno splendore. Vedi di esserne all'altezza.",
		"Chi è l'arma più brava? Sei tu.",
	},
	["cls.rogue.buff.w34.ready.041"] = {
		"prova due passaggi lenti con l'arma. L'aria perde entrambe le volte.",
		"fa un paio di prove con l'arma e sconfigge, con garbo, nessuno.",
	},
	["cls.rogue.buff.w34.ready.042"] = {
		"Un'arma non prova niente, dicono i fabbri. E allora perché la mia tiene il broncio, se la trascuro?",
		"Se la trascuro mette il muso. Perciò non la trascuro.",
		"Servita e riverita. Basta bronci, adesso.",
	},
	["cls.rogue.buff.w34.ready.043"] = {
		"No, non si può tenere in mano. Poi ne vorreste una anche voi.",
		"Guardare si può. Con gli occhi, però.",
		"Si ammira da lì. Da lì si vede benissimo.",
	},
	["cls.rogue.buff.w34.ready.044"] = {
		"soppesa l'arma, sposta la presa di un niente e la soppesa da capo, come al mercato si sceglie un melone.",
		"tiene l'arma in equilibrio sul palmo, finché non trova pace.",
	},
	["cls.rogue.buff.w34.ready.045"] = {
		"Il pollice mi cade sempre nello stesso punto dell'impugnatura. È quanto di più simile a una firma io abbia.",
		"Il pollice va lì. Quel posto è suo.",
		"Stessa presa, stesso pollice, stesso punto.",
	},
	["cls.rogue.heal.w34.gulp.001"] = {
		"Quel sorso vale forse più dei miei stivali.",
		"Monete, ma liquide. Andate.",
		"Vizio costoso, sopravvivere.",
	},
	["cls.rogue.heal.w34.gulp.002"] = {
		"Ho ancora il tappo tra i denti. Ecco perché parlavo a mugugni.",
		"Prima sputa il tappo. Poi fai paura.",
		"Tappo tra i denti e faccia truce: un vero spettacolo.",
	},
	["cls.rogue.heal.w34.gulp.003"] = {
		"sposta il retrogusto da una guancia all'altra, non gli trova posto, e deglutisce due volte.",
		"fa la smorfia di un bambino davanti allo sciroppo, poi la nasconde.",
	},
	["cls.rogue.heal.w34.gulp.004"] = {
		"Il trucco è non annusarla prima.",
		"Prima si manda giù, poi ci si pensa. Con queste, mai il contrario.",
	},
	["cls.rogue.heal.w34.gulp.005"] = {
		"Le tengo accanto ai veleni. Chi ha messo in ordine quella sacca? Ah. Io.",
		"Era la boccetta giusta. Ho controllato dopo aver bevuto, cioè tardi.",
		"Le labbra le sento. Dunque non era un veleno.",
	},
	["cls.rogue.heal.w34.gulp.006"] = {
		"È scesa. Adesso il momento imbarazzante: lei e le mie budella fanno conoscenza.",
		"Mandata giù. Tra un attimo fa effetto. Tra un attimo.",
	},
	["cls.rogue.heal.w34.gulp.007"] = {
		"Ma andava agitata, prima?",
		"Tardi per leggere l'etichetta.",
		"Agitare bene, o non agitare mai? Una delle due era importante.",
	},
	["cls.rogue.heal.w34.gulp.008"] = {
		"capovolge la boccetta vuota e batte sul fondo finché l'ultima goccia si arrende.",
		"insegue l'ultima goccia sull'orlo con la punta del dito, messa da parte ogni eleganza.",
		"scrolla giù un'ultima goccia.",
	},
	["cls.rogue.heal.w34.gulp.009"] = {
		"Un momento. Rinfresco.",
		"Breve pausa per il rinfresco. Già finita.",
		"Scusa l'attesa, stavo bevendo.",
	},
	["cls.rogue.heal.w34.gulp.010"] = {
		"Un po' mi è colata sul mento. Mai avuto un mento così in salute.",
		"Troppa fretta nel bere. Il colletto mi seppellirà.",
	},
	["cls.rogue.heal.w34.gulp.011"] = {
		"Miele. Un cucchiaio di miele. È chiedere tanto?",
		"Tutto quello studio, e non un alchimista che tenga del miele in casa?",
		"Sanno far richiudere la carne, ma addolcire un sorso no: troppo difficile.",
	},
	["cls.rogue.heal.w34.gulp.012"] = {
		"Quella la tenevo da parte. Per cosa, poi? Per questo, a quanto pare.",
		"Sempre a conservare la boccetta buona per il peggio. Ecco, il peggio è arrivato.",
	},
	["cls.rogue.heal.w34.gulp.013"] = {
		"Potevo venderla. Avrei più monete e meno salute per spenderle.",
		"Venduta valeva qualche moneta. Bevuta, vale me.",
	},
	["cls.rogue.heal.w34.gulp.014"] = {
		"annusa la boccetta solo adesso che è vuota, quando non serve più a nessuno.",
		"sbircia nella boccetta vuota come dal buco di una serratura, e non ci trova spiegazioni.",
	},
	["cls.rogue.heal.w34.gulp.015"] = {
		"Mi devi una pozione.",
		"Quella boccetta la tenevo da parte, e me l'hai fatta aprire. Che modi.",
		"E ti faccio pagare pure il tappo.",
	},
	["cls.rogue.heal.w34.gulp.016"] = {
		"Svelta a scendere, lenta verso il ginocchio. Al ginocchio arriva tutto tardi.",
		"Per andare alla spalla fa il giro largo, e si ferma pure a chiacchierare.",
	},
	["cls.rogue.heal.w34.gulp.017"] = {
		"Chiedo scusa. Ha parlato la pozione.",
		"Quel rumore? La pozione che si accomoda.",
	},
	["cls.rogue.heal.w34.gulp.018"] = {
		"Ai matrimoni servono di peggio.",
		"Chiamatela vino e fatela pagare doppia.",
	},
	["cls.rogue.heal.w34.gulp.019"] = {
		"Una mela in regalo la interrogherei per un'ora. Una pozione la butto giù e zitti. Mah.",
		"Di ogni cosa chiedo da dove viene. Di questa no. Questa la bevo.",
		"Tanta diffidenza verso tutti, e poi mando giù qualunque cosa abbia un tappo.",
	},
	["cls.rogue.heal.w34.gulp.020"] = {
		"Chi le riempie si ferma sempre un sorso prima.",
		"Tutto qui? Un ditale tiene di più.",
	},
	["cls.rogue.heal.w34.gulp.021"] = {
		"lascia cadere la boccetta vuota, ed è già a due passi da lì prima che smetta di rotolare.",
		"beve di fianco al pericolo, e non lo perde di vista nemmeno per un sorso.",
		"sputa il tappo e torna nella mischia.",
	},
	["cls.rogue.heal.w34.gulp.022"] = {
		"Guarda cosa mi tocca bere per colpa tua.",
		"La smorfia era per la pozione. La prossima è per te.",
		"In questo scontro, la cosa peggiore resta la pozione.",
	},
	["cls.rogue.heal.w34.gulp.023"] = {
		"Combatti come se fosse stata l'ultima. Può anche darsi che lo sia.",
		"Bevuta, sparita. Il prossimo colpo tocca schivarlo gratis.",
	},
	["cls.rogue.heal.w34.gulp.024"] = {
		"Nessuno mi metteva fretta, e l'ho tracannata lo stesso, come minestra rubata.",
		"Per una volta potevo sorseggiarla. Pessima idea, sorseggiarla.",
	},
	["cls.rogue.heal.w34.gulp.025"] = {
		"È menta? Vi prego, ditemi che è menta.",
		"Sentori di menta, muschio e scelte sbagliate.",
		"Qualcuno ha fatto bollire una siepe.",
	},
	["cls.rogue.heal.w34.gulp.026"] = {
		"Di solito non ho questa faccia. È il retrogusto.",
		"Un attimo, la mia faccia non ha ancora finito di deglutire.",
	},
	["cls.rogue.heal.w34.gulp.027"] = {
		"Orlo scheggiato. A momenti me ne serviva un'altra per il labbro.",
		"Un taglietto al labbro: la boccetta morde.",
	},
	["cls.rogue.heal.w34.gulp.028"] = {
		"resta immobile a guance piene, poi deglutisce e la spunta.",
		"pesta un piede a terra, due volte, finché il sapore non è passato.",
	},
	["cls.rogue.heal.w34.gulp.029"] = {
		"Dopo averne bevute tante dovrei conoscere le annate buone. Non ce ne sono.",
		"Riconosco gli alchimisti dal retrogusto. Ecco cosa mi tocca sapere.",
		"Anni di pratica, e la lingua protesta ogni volta.",
	},
	["cls.rogue.heal.w34.gulp.030"] = {
		"Mi spuntano le piume? No? Allora era quella giusta.",
		"Se comincio a gracidare, trovatemi uno stagno come si deve.",
		"Quante gambe ho? Due. Allora tutto bene.",
	},
	["cls.rogue.heal.w34.gulp.031"] = {
		"Meglio dipendere da una boccetta che da una persona: non viene a riscuotere.",
		"Un tappo non fa domande. Viva i tappi.",
	},
	["cls.rogue.heal.w34.gulp.032"] = {
		"Il giorno che comincia a piacermi il sapore, dovrò cambiare vita.",
		"Questo sapore lo conosco un po' troppo bene.",
		"Amara. Giusto così: non deve diventare un vizio.",
	},
	["cls.rogue.heal.w34.gulp.033"] = {
		"I contrabbandieri dicono che, se è buona, è solo sciroppo.",
		"Cattiva, quindi autentica: parola di contrabbandiere.",
	},
	["cls.rogue.heal.w34.gulp.034"] = {
		"si pulisce la bocca col pollice, poi studia il pollice, senza troppa fiducia.",
		"tiene la boccetta vuota a distanza, come si tiene un pesce di età incerta.",
		"guarda il tappo con sospetto.",
	},
	["cls.rogue.heal.w34.mend.001"] = {
		"Più in fretta, se non è un disturbo.",
		"Con comodo, eh. Tanto fa male solo a me.",
		"Si può accelerare? Avrei da fare.",
	},
	["cls.rogue.heal.w34.mend.002"] = {
		"Prima la faccia, poi le parti importanti.",
		"Si cominci dal mio profilo migliore. No, quell'altro.",
		"Occhio al naso.",
	},
	["cls.rogue.heal.w34.mend.003"] = {
		"Se proprio deve restare una cicatrice, che mi doni. Sul mento, magari.",
		"Che lasci un segno con una bella storia. Alla storia penso io.",
		"Una cicatrice? E sia. Ma che si veda.",
	},
	["cls.rogue.heal.w34.mend.004"] = {
		"Un errore solo, pagato due volte.",
		"Prima pago col dolore, poi col rimedio. Dovrei sbagliare meno. O spendere meno.",
	},
	["cls.rogue.heal.w34.mend.005"] = {
		"Zoppicare cominciava a donarmi. Uffa.",
		"Zoppico meglio di quanto molti camminino, ma così è più comodo.",
		"Addio, scusa per restare a sedere.",
	},
	["cls.rogue.heal.w34.mend.006"] = {
		"tocca col dito il punto che duole, fa una smorfia, e lo ritocca per sicurezza.",
		"preme lungo la parte offesa, palmo a palmo, come un ladro che cerca l'asse che scricchiola.",
		"prova la gamba malconcia. La gamba malconcia ha da ridire.",
	},
	["cls.rogue.heal.w34.mend.007"] = {
		"Il dolore c'è, ma si è messo a sedere.",
		"Adesso fa male con più educazione.",
		"Duole, sì, ma ha smesso di fare discorsi.",
	},
	["cls.rogue.heal.w34.mend.008"] = {
		"Dovevi sbrigarti.",
		"Tu indugi, io mi riprendo.",
		"Chi se la prende comoda non finisce il lavoro. Guardami.",
	},
	["cls.rogue.heal.w34.mend.009"] = {
		"Ti stava andando bene? Mi dispiace tanto.",
		"Stavo valutando di perdere. Ho cambiato idea.",
		"Di me ce n'è più di quanto ti avevano detto.",
	},
	["cls.rogue.heal.w34.mend.010"] = {
		"Funziona. Prendi tempo. Fai scena.",
		"Ancora un po' fuori portata, e con la faccia di chi l'ha deciso.",
		"Riprendersi in piena lotta è come scrivere una lettera al galoppo.",
	},
	["cls.rogue.heal.w34.mend.011"] = {
		"cede mezzo passo, e se ne riprende uno intero.",
		"tiene alta la guardia e basso il mento, mentre il dolore si decide a sloggiare.",
	},
	["cls.rogue.heal.w34.mend.012"] = {
		"Brucia meno, e mi torna l'audacia. È per l'audacia che brucia.",
		"Appena mi sento meglio faccio sciocchezze. Occhio.",
	},
	["cls.rogue.heal.w34.mend.013"] = {
		"Tra poco torno a essere insopportabile. Godetevi la quiete.",
		"Mi torna il malumore. Dev'essere buon segno.",
		"Buone notizie per me. Un po' meno per i vicini.",
	},
	["cls.rogue.heal.w34.mend.014"] = {
		"Niente applausi, che mi vengono i lividi.",
		"Tenetevi la compassione: all'osteria non la prendono.",
	},
	["cls.rogue.heal.w34.mend.015"] = {
		"Sto bene, ho detto. Qualche dubbio è venuto anche a me.",
		"Dico sempre che sto bene. Questa è la mia faccia quando mento e miglioro.",
	},
	["cls.rogue.heal.w34.mend.016"] = {
		"Spalla: meglio. Costole: imbronciate. Ginocchio: nessun commento.",
		"Prima le costole, poi il ginocchio. Il gomito aspetti: lui sa perché.",
	},
	["cls.rogue.heal.w34.mend.017"] = {
		"Rimedia al male. All'istante prima del male non rimedia niente.",
		"Pagherei, e bene, per riavere il passo prima dell'errore.",
	},
	["cls.rogue.heal.w34.mend.018"] = {
		"Ahi. Ahi. Meglio. Ahi.",
		"Brucia e fa bene, come i buoni consigli.",
		"Un rimedio col suo caratterino. Lo rispetto.",
	},
	["cls.rogue.heal.w34.mend.019"] = {
		"schiude un pugno, scopre che l'altro è ancora stretto, e lascia andare anche quello.",
		"smette di reggere un braccio come un vassoio di uova.",
	},
	["cls.rogue.heal.w34.mend.020"] = {
		"Un becchino, chissà dove, ha appena rimesso via la pala.",
		"Falso allarme, becchino.",
		"Il becchino può tenersi la caparra.",
	},
	["cls.rogue.heal.w34.mend.021"] = {
		"Prude giusto dove non arrivo. Anche la guarigione ha il gusto dello scherzo.",
		"Dicono che se prude sta facendo effetto. Allora si sta ammazzando di lavoro.",
	},
	["cls.rogue.heal.w34.mend.022"] = {
		"Guardate altrove, per favore. Non sono in condizioni.",
		"Niente ritratti per i prossimi minuti.",
		"Chi volesse ammirarmi ripassi tra poco.",
	},
	["cls.rogue.heal.w34.mend.023"] = {
		"Ai miei malanni ci penso io. È un favore che nessuno potrà rinfacciarmi.",
		"Mi curo da me. Del resto mi ero {g:conciato|conciata} così da me.",
	},
	["cls.rogue.heal.w34.mend.024"] = {
		"Ho detto che starò bene. Non ho detto quando.",
		"Sto bene. Tra poco. Diciamo così.",
	},
	["cls.rogue.heal.w34.mend.025"] = {
		"borbotta al punto dolente qualcosa di breve e irripetibile, e pare che giovi.",
		"brontola contro il dolore come contro un inquilino in ritardo con l'affitto.",
	},
	["cls.rogue.heal.w34.mend.026"] = {
		"Brutte notizie per te: funziona.",
		"Io miglioro. E tu?",
		"Guardami bene: peggio di così non mi vedrai.",
	},
	["cls.rogue.heal.w34.mend.027"] = {
		"E va bene, ossa: voi state insieme, e io smetto di sbattervi contro le cose.",
		"Tregua, ginocchia. Vi trovo un cuscino.",
	},
	["cls.rogue.heal.w34.mend.028"] = {
		"I pensieri tornano in fila. Gli ultimi erano tutti la stessa parola.",
		"In testa ho di nuovo frasi intere. Segno che giova.",
		"Riesco a pensare oltre il dolore. Primo pensiero: ahi.",
	},
	["cls.rogue.heal.w34.mend.029"] = {
		"si raddrizza: prima sembrava un uncino, adesso somiglia a una persona.",
		"ritrova la schiena dritta un grado per volta, e saggia ciascuno prima di fidarsi del seguente.",
	},
	["cls.rogue.heal.w34.mend.030"] = {
		"Ah, il gomito. Mi chiedevo dove fosse.",
		"Bene, il ginocchio si piega. E in una sola direzione.",
		"Chiamo, e rispondono tutti i pezzi. Di malavoglia, ma rispondono.",
	},
	["cls.rogue.heal.w34.mend.031"] = {
		"Se brucia guarisce, dicono i marinai. Devono avere una salute di ferro.",
		"Pizzica? Buon segno, a sentire i marinai.",
	},
	["cls.rogue.heal.w34.mend.032"] = {
		"Il resto guarirà da solo, o si staccherà.",
		"Quel che avanza può dolere a tempo perso.",
		"Per le parti urgenti basta.",
	},
	["cls.rogue.heal.w34.mend.033"] = {
		"si raddrizza il colletto, come se la ferita fosse quella.",
		"si tasta la mascella, da una parte e dall'altra, e pare approvare quel che resta.",
	},
	["cls.rogue.heal.w34.mend.034"] = {
		"Non era un gemito. Era strategia.",
		"Se poco fa ho fatto un verso, era voluto.",
		"Io non ho squittito. Qualcosa ha squittito.",
	},
	["cls.rogue.heal.w34.patch.001"] = {
		"Ahi. Ecco, l'ho detto.",
		"Faceva male. Era un po' che volevo dirlo.",
	},
	["cls.rogue.heal.w34.patch.002"] = {
		"Ora sento il sassolino nello stivale. Vuol dire che tutto il resto si sta calmando.",
		"Tornano i fastidi piccoli. Ottimo segno.",
	},
	["cls.rogue.heal.w34.patch.003"] = {
		"La prossima volta, a sinistra. L'altra sinistra.",
		"Me l'ero detto, di fare attenzione. Non mi do mai retta.",
		"Mi sta bene. Tutte e due le volte.",
	},
	["cls.rogue.heal.w34.patch.004"] = {
		"Il corpo sa come si fa. A me tocca solo non immischiarmi, e nemmeno quello mi riesce.",
		"Guarisce anche se non guardo. Io guardo.",
	},
	["cls.rogue.heal.w34.patch.005"] = {
		"preme il punto dolente per sapere se fa ancora male. Fa male.",
		"si tasta una costola e pare accontentarsi.",
	},
	["cls.rogue.heal.w34.patch.006"] = {
		"Grazie, gambe. Ve lo dico troppo poco.",
		"Bravi, gomiti. Mai un complimento, eppure siete sempre qui.",
	},
	["cls.rogue.heal.w34.patch.007"] = {
		"Il dolore se ne va come certi ospiti: si alza, saluta, e sulla porta attacca con un'altra storia.",
		"Se ne va, dice. Lo diceva anche prima.",
	},
	["cls.rogue.heal.w34.patch.008"] = {
		"Ginocchio, costola, spalla. Chi è il prossimo?",
		"Zitto, ginocchio. Hai già parlato abbastanza.",
		"Appello. L'alluce è presente. La spalla si scusa.",
	},
	["cls.rogue.heal.w34.patch.009"] = {
		"Sta passando davvero, o ci ho fatto l'abitudine? Fa lo stesso. Mi vanno bene tutte e due.",
		"È finito, o si sta solo riposando?",
	},
	["cls.rogue.heal.w34.patch.010"] = {
		"Cadere a pezzi? Rimandato.",
		"Ti conviene ripartire dall'inizio. Io l'ho fatto.",
		"Guarisco più in fretta di quanto imparo. Peggio per te.",
	},
	["cls.rogue.heal.w34.patch.011"] = {
		"Lo scontro non si è ancora accorto che sto meglio di prima. Non sarò io a farglielo notare.",
		"C'è un po' più di me su cui contare. Usiamolo.",
	},
	["cls.rogue.heal.w34.patch.012"] = {
		"Adesso non serve fare la faccia coraggiosa. Ahia.",
		"Finalmente posso zoppicare in pace.",
		"C'è abbastanza calma per ammetterlo: non è stato piacevole.",
	},
	["cls.rogue.heal.w34.patch.013"] = {
		"si controlla a tentoni da cima a fondo, come una casa dopo una burrasca.",
		"appoggia piano un piede, poi gli affida un po' di peso in più.",
		"prova un piccolo cenno del capo. Il collo lo concede.",
	},
	["cls.rogue.heal.w34.patch.014"] = {
		"Chi ha progettato le ginocchia aveva fretta di passare alle mani.",
		"Perché un mignolo fa più male di una costola? Chi le decide, certe cose?",
	},
	["cls.rogue.heal.w34.patch.015"] = {
		"Le costole fanno meno chiasso. Riesco a pensare.",
		"Adesso è solo un brontolio. Con i brontolii ci lavoro.",
	},
	["cls.rogue.heal.w34.patch.016"] = {
		"Sotto sotto, qualcosa si sta rimettendo a posto senza che glielo chieda. Quasi mi commuovo.",
		"Fa un po' meno male di un attimo fa. Ho fatto progetti con meno.",
	},
	["cls.rogue.heal.w34.patch.017"] = {
		"Fate con comodo, costole. Tanto non vado da nessuna parte. Di corsa, almeno, no.",
		"Piano, piano. Nessuno tiene il tempo.",
	},
	["cls.rogue.heal.w34.patch.018"] = {
		"Il mio corpo è un mulo. S'impunta, mette il muso, e poi mi porta lo stesso.",
		"Che testardo, questo corpo. Chissà da chi ha preso.",
		"Bravo mulo. Lento, ma mio.",
	},
	["cls.rogue.heal.w34.patch.019"] = {
		"Cosa avevo detto, a proposito di mettersi in mostra?",
		"Sì, sì. Testa fredda e piedi svelti. Lo so.",
		"Gran bel piano. Di chi era? Ah, già.",
	},
	["cls.rogue.heal.w34.patch.020"] = {
		"dice una sola parola al proprio ginocchio, e non è gentile.",
		"rimprovera un gomito sottovoce, e la predica è lunga.",
	},
	["cls.rogue.heal.w34.patch.021"] = {
		"Dormirei una settimana. Mi accontento di appoggiarmi a qualcosa.",
		"Cala il dolore e scopro quanto sonno ho. Esce un creditore e fa entrare quello dopo.",
	},
	["cls.rogue.heal.w34.patch.022"] = {
		"Ho fame. Non ci sono dubbi: mi sto riprendendo.",
		"Lo stomaco ricomincia a dare ordini. Benissimo.",
	},
	["cls.rogue.heal.w34.patch.023"] = {
		"Dopo tanti anni, dal posto del livido capisco lo sbaglio. Questo si chiama impazienza.",
		"Anni di lividi, e do ancora la colpa al pavimento.",
	},
	["cls.rogue.heal.w34.patch.024"] = {
		"Anni di mestiere, e il conto lo presentano le ginocchia.",
		"Le mie giunture hanno più anni di me.",
	},
	["cls.rogue.heal.w34.patch.025"] = {
		"In ordine? No. In piedi? Quasi.",
		"Non si è staccato niente. Ho controllato.",
		"Mi piego, scricchiolo, proseguo.",
	},
	["cls.rogue.heal.w34.patch.026"] = {
		"Pelle, ossa, un po' di testardaggine. Materiali poveri, e guarda quanto sopportano.",
		"A tenermi in piedi sono le cose semplici. Quelle grandiose arrivano sempre tardi.",
		"Ossa, vi pago troppo poco.",
	},
	["cls.rogue.heal.w34.patch.027"] = {
		"si gratta dove prude, smette, guarda altrove e ci torna con un dito.",
		"si dà uno schiaffetto sulla mano che stava tornando sul punto dolente.",
	},
	["cls.rogue.heal.w34.patch.028"] = {
		"Una pentola, un traghetto, un livido: a fissarli, nessuno dei tre si sbriga.",
		"Aspettare so aspettare. Purché non debba aspettare me.",
	},
	["cls.rogue.heal.w34.patch.029"] = {
		"Fate pure. Sono quasi come prima.",
		"Meno a pezzi di un attimo fa. Spiacente di deludere.",
	},
	["cls.rogue.heal.w34.patch.030"] = {
		"passa dalla gamba malconcia a quella peggiore e poi, nel pieno dello scontro, le pianta tutte e due.",
		"smette di proteggersi il fianco e torna a badare allo scontro.",
	},
	["cls.rogue.heal.w34.patch.031"] = {
		"Un po' di paura l'ho avuta. Riesco a guardarla, ora che il dolore non le sta davanti.",
		"Mi ha fatto paura. Lo dico solo qui dentro.",
	},
	["cls.rogue.heal.w34.patch.032"] = {
		"Prude. Se prude, va avanti.",
		"Brucia, prude, funziona. Di solito nell'ordine.",
	},
	["cls.rogue.heal.w34.patch.033"] = {
		"Questo corpo lo tratto male, lo butto contro le cose, e lui mi resta fedele. Io mi lascerei.",
		"Io, per la mia schiena, cosa faccio? Eppure è qui che regge.",
	},
	["cls.rogue.heal.w34.patch.034"] = {
		"Braccio sinistro, braccio destro. Avete fatto pace?",
		"Col braccio abbiamo ripreso a parlarci.",
		"Ah, eccovi qua, dita.",
	},
	["cls.rogue.heal.w34.patch.035"] = {
		"aggrotta la fronte, quasi sentisse la mancanza del dolore.",
		"si raddrizza a tappe, con prudenza.",
		"squadra un ginocchio con profonda diffidenza.",
	},
	["cls.rogue.heal.w34.wrap.001"] = {
		"Mmf. Ho la benda tra i denti. Un momento.",
		"Non posso parlare: ho la bocca impegnata.",
	},
	["cls.rogue.heal.w34.wrap.002"] = {
		"Ogni rotolo di bende ha un capo. Trovarlo è già mezza cura.",
		"Da che parte comincia, questo coso?",
		"Il filo tirato sul cappotto di un estraneo lo vedo subito. Il capo della mia benda, mai.",
	},
	["cls.rogue.heal.w34.wrap.003"] = {
		"si lascia sfuggire il rotolo, lo guarda svolgersi per conto suo e lo ritira su dal capo con grande dignità.",
		"per poco non perde la benda, la riacchiappa e ricomincia.",
		"insegue il capo sfuggito del rotolo.",
	},
	["cls.rogue.heal.w34.wrap.004"] = {
		"La stoffa non chiede mai com'è successo. Per questo le voglio bene.",
		"Niente domande, niente prediche. Solo una benda.",
		"La stoffa: sempre discreta.",
	},
	["cls.rogue.heal.w34.wrap.005"] = {
		"La fascio come se fosse il braccio di un'altra persona. Una con cui avrei un po' di riguardo.",
		"Con delicatezza. Con chiunque altro mi verrebbe naturale.",
	},
	["cls.rogue.heal.w34.wrap.006"] = {
		"Sta' ferma, gamba. Dico a te.",
		"La gamba resta qui finché non ho finito. Il resto di me vada pure a spasso.",
		"Smettila di tremare. Lo faccio per te.",
	},
	["cls.rogue.heal.w34.wrap.007"] = {
		"Se mi muovo troppo presto butto via la benda e il tempo. Quindi non mi muovo. Che supplizio.",
		"Anche aspettare è un lavoro. Il peggio pagato di tutti.",
		"Non mi muovo. Non mi muovo. Non mi muovo.",
	},
	["cls.rogue.heal.w34.wrap.008"] = {
		"Un braccio fa il malato, l'altro il guaritore. Non si sono mai sopportati.",
		"La mia sinistra ci tiene a far sapere che questo non è compito suo.",
		"Fasciarsi con una mano sola. Bella trovata.",
	},
	["cls.rogue.heal.w34.wrap.009"] = {
		"fa il primo giro, aggrotta la fronte, lo disfa e riparte un dito più in alto.",
		"posa il primo giro con calma, e il secondo con più calma del primo.",
		"ferma il capo della benda col pollice e comincia a girare.",
	},
	["cls.rogue.heal.w34.wrap.010"] = {
		"Non aspettatemi, eh. Dico sul serio.",
		"Mi sto fasciando. Va' a infastidire un albero.",
		"Il posto peggiore per farlo. Ma un'occasione migliore non mi capita.",
	},
	["cls.rogue.heal.w34.wrap.011"] = {
		"Fasciarsi in mezzo a uno scontro è scommettere che per un po' nessuno guardi da questa parte.",
		"Un giro, un'occhiata. Un giro, un'occhiata.",
	},
	["cls.rogue.heal.w34.wrap.012"] = {
		"Bandiera bianca? No, è una benda. Capita di confondersi.",
		"Da lontano sembrerà che mi stia arrendendo.",
	},
	["cls.rogue.heal.w34.wrap.013"] = {
		"Una benda dà nell'occhio. Nel mio mestiere è una seconda ferita.",
		"Con questa addosso sembrerò una persona interessante. E io che fatico tanto per non esserlo.",
	},
	["cls.rogue.heal.w34.wrap.014"] = {
		"Scusa, spalla. Colpa mia. Adesso ci penso io.",
		"Povero ginocchio. A te nessuno ha chiesto un parere, vero?",
		"A questo braccio devo delle scuse. E una benda.",
	},
	["cls.rogue.heal.w34.wrap.015"] = {
		"Troppo stretta. Troppo larga. Troppo stretta. Magnifico.",
		"Salda, ho detto. Mica da strozzare.",
	},
	["cls.rogue.heal.w34.wrap.016"] = {
		"conta i giri a mezza voce, salta il quattro e torna indietro a prenderlo.",
		"borbotta un numero a ogni giro di benda, mai quello giusto.",
		"al terzo giro ha già perso il conto.",
	},
	["cls.rogue.heal.w34.wrap.017"] = {
		"Al primo giro impreco. Al secondo contratto. Dal terzo in poi, di solito, mi si può rivolgere la parola.",
		"Il primo giro è sempre il più sgarbato.",
	},
	["cls.rogue.heal.w34.wrap.018"] = {
		"Se ho fretta, mi tocca rifarlo da capo.",
		"Con calma. La mia sciocchezza l'ho già fatta.",
	},
	["cls.rogue.heal.w34.wrap.019"] = {
		"Tutte e due le mani occupate, e mi ricordo proprio ora cosa c'è nell'altra tasca.",
		"Una terza mano: non chiederei altro. Anche piccola, giusto per tenere il capo.",
		"Per questo, due mani sono una di meno.",
	},
	["cls.rogue.heal.w34.wrap.020"] = {
		"Nessuna fretta. La benda lavora, io aspetto.",
		"Per un momento non mi aspettano da nessuna parte. Tanto meglio: ho da fasciarmi.",
	},
	["cls.rogue.heal.w34.wrap.021"] = {
		"Strana gentilezza, quella che mi faccio da me, con le mie mani, sul mio fianco dolente.",
		"Che buffo. È l'unico momento in cui mi tratto con tanta cura.",
		"Da quanto non facevo qualcosa così piano?",
	},
	["cls.rogue.heal.w34.wrap.022"] = {
		"È il lato pulito, questo? Facciamo finta di sì.",
		"Chi l'ha arrotolata aveva pazienza. Quindi non io.",
		"Sa di sacca. Tutto quello che ho sa di sacca.",
	},
	["cls.rogue.heal.w34.wrap.023"] = {
		"fascia a tentoni, guardando ovunque tranne che la ferita.",
		"tiene il rotolo basso e vicino, con giri così corti che il gomito si muove appena.",
		"continua a girare la benda senza un suono.",
	},
	["cls.rogue.heal.w34.wrap.024"] = {
		"Qualche giro. Non chiedo altro a questo scontro: qualche giro di benda in santa pace.",
		"Mani, andate avanti da sole. Io tengo d'occhio lo scontro.",
		"Mani svelte, adesso. Svelte, non sciatte.",
	},
	["cls.rogue.heal.w34.wrap.025"] = {
		"Ti dispiace? Mi sto vestendo.",
		"Continua così e mi servirà una benda più lunga.",
		"Colpiscimi ancora e questa la metto sul tuo conto.",
	},
	["cls.rogue.heal.w34.wrap.026"] = {
		"Si fascia verso il cuore, dicono i guaritori. Cosa debba fare intanto l'altro braccio, non lo dicono.",
		"Prima sotto il punto che duole, poi su. Le mani lo sanno. È la testa che si mette in mezzo.",
		"Com'era, sopra o sotto il gomito?",
	},
	["cls.rogue.heal.w34.wrap.027"] = {
		"Con questa stoffa si può fare un cappio, uno stoppino, un colino. E invece le è toccato il mio braccio.",
		"Stoffa qualunque. In questo momento, la cosa migliore che ho.",
		"Benedetto chi ha pensato di vendere gli stracci a rotoli.",
	},
	["cls.rogue.heal.w34.wrap.028"] = {
		"comincia a fasciarsi senza staccare un attimo gli occhi dallo scontro.",
		"tira la benda a strattoni brevi e rabbiosi, con una gran voglia di tornare nella mischia.",
		"si abbassa di più e continua a fasciare.",
	},
	["cls.rogue.heal.w34.wrap.029"] = {
		"So stare mezza giornata a sorvegliare una porta, e non reggo il tempo di una fasciatura.",
		"Pazienza per gli affari di chiunque, tranne i miei.",
	},
	["cls.rogue.heal.w34.wrap.030"] = {
		"Non toccarla. Mi conosco: la toccherò.",
		"Va sotto la benda, così non ci metto le dita.",
	},
	["cls.rogue.heal.w34.wrap.031"] = {
		"I venditori ambulanti dicono che le bende si comprano sempre il giorno dopo. Io, per una volta, ce l'avevo.",
		"Nel metterla in sacca ho brontolato per lo spazio che prendeva. Ritiro il brontolio.",
		"Brontolavo per il peso. Adesso ringrazio.",
	},
	["cls.rogue.heal.w34.wrap.032"] = {
		"spiana una piega della stoffa col pollice, prima che il giro seguente la copra.",
		"stringe il rotolo tra le ginocchia e a ogni giro ne lascia uscire un palmo.",
		"blocca un capo della benda sotto un dito e ci gira intorno.",
	},
	["cls.rogue.heal.w34.wrap.033"] = {
		"Adesso mi fascio. A lamentarmi penso dopo.",
		"Qualche giro di benda, e poi chiedetemi come sto.",
		"Per i combattimenti tutti ammirati. Per una fasciatura, mai un applauso.",
	},
	["cls.rogue.lowhp.w34.edge.001"] = {
		"In quale orecchio ronza? In tutti e due. Magnifico. Almeno vanno d'accordo.",
		"Una nota lunga e sottile nelle orecchie, e nessuno che la suoni.",
		"Zitte, orecchie.",
	},
	["cls.rogue.lowhp.w34.edge.002"] = {
		"Il mignolo del piede sinistro sta benissimo. Partiamo da lì.",
		"C'è un dito del piede che non fa male. È già qualcosa.",
		"Trovato un punto che non duole. Dietro il gomito. Minuscolo.",
	},
	["cls.rogue.lowhp.w34.edge.003"] = {
		"Ogni cosa è doppia. Non fidarti di nessuna delle due.",
		"I contorni si sono scollati dalle cose. Sbatti gli occhi. Più forte.",
		"Era così sfocato anche prima?",
	},
	["cls.rogue.lowhp.w34.edge.004"] = {
		"Perché tremo? Non ho dato quest'ordine.",
		"Il tremito è partito dalle mani. Per salire oltre dovrebbe chiedere permesso.",
		"Smettetela, polsi.",
	},
	["cls.rogue.lowhp.w34.edge.005"] = {
		"Lì ha smesso di far male. Preferivo prima.",
		"Non sento più niente fino al gomito. È un silenzio di quelli brutti.",
		"Un pizzico. Niente. Mah.",
	},
	["cls.rogue.lowhp.w34.edge.006"] = {
		"Il cuore fa tanto di quel chiasso che dovrebbe pagarmi l'affitto.",
		"Zitto, cuore. Ti sente mezzo mondo.",
		"Corre solo il cuore. Le gambe stanno a sentire.",
	},
	["cls.rogue.lowhp.w34.edge.007"] = {
		"Il su è da quella parte. Quasi di sicuro.",
		"L'equilibrio sta dietro le orecchie, dicono i guaritori. Il mio è rotolato fuori.",
		"Da che parte era il su?",
	},
	["cls.rogue.lowhp.w34.edge.008"] = {
		"Molla la mascella. Non sta reggendo nulla.",
		"Perché tutta la fatica la fanno i denti?",
		"Allenta i denti. Non sono loro a tenermi su.",
	},
	["cls.rogue.lowhp.w34.edge.009"] = {
		"Rame sulla lingua. Il rame non mi piace neanche in moneta.",
		"Ho in bocca un sapore di chiave vecchia.",
	},
	["cls.rogue.lowhp.w34.edge.010"] = {
		"Che strano. Si è fatto tutto nitido, e lontanissimo.",
		"I suoni mi arrivano come da dietro una porta chiusa.",
		"Tutto è così lento. O sono io.",
	},
	["cls.rogue.lowhp.w34.edge.011"] = {
		"Ahi. No, dall'altra parte. Ahi.",
		"Com'è la parola che cercavo? Ahi. Eccola.",
	},
	["cls.rogue.lowhp.w34.edge.012"] = {
		"Che nessuno mi faccia ridere.",
		"Niente battute, per favore. Le costole non se le possono permettere.",
	},
	["cls.rogue.lowhp.w34.edge.013"] = {
		"Quanto è brutta, a vederla? Anzi, silenzio.",
		"Se ho la faccia che mi sento, coprite gli specchi.",
	},
	["cls.rogue.lowhp.w34.edge.014"] = {
		"Quel gracchiare ero io. La sorpresa è generale.",
		"Era la mia voce? Rivorrei quella di prima.",
		"Ehm. No. Gracchio lo stesso.",
	},
	["cls.rogue.lowhp.w34.edge.015"] = {
		"Mi fa male tutto, tranne le opinioni.",
		"Il gomito sta bene! Un applauso al gomito.",
	},
	["cls.rogue.lowhp.w34.edge.016"] = {
		"Così non va. Non va per niente.",
		"Brutta, questa. Parecchio brutta. Giù le mani.",
		"Uh. No. Questa non si tocca.",
	},
	["cls.rogue.lowhp.w34.edge.017"] = {
		"strizza gli occhi come per rimetterli a posto.",
		"guarda a occhi stretti prima vicino, poi lontano, e non pare fidarsi di ciò che vede.",
		"si strofina un occhio. Non serve.",
	},
	["cls.rogue.lowhp.w34.edge.018"] = {
		"si preme un gomito sul fianco e ce lo lascia.",
		"si piega un poco intorno a una costola, come carta intorno a un sasso.",
	},
	["cls.rogue.lowhp.w34.edge.019"] = {
		"trema dalle ginocchia in su, con grande dignità.",
		"trema un po' per volta, a pezzi separati.",
		"guarda male una mano che trema. Quella continua.",
	},
	["cls.rogue.lowhp.w34.edge.020"] = {
		"muove la mascella a destra e a sinistra. Scricchiola.",
		"si tasta un dente con la lingua e aggrotta la fronte.",
	},
	["cls.rogue.lowhp.w34.edge.021"] = {
		"si dà un colpetto all'orecchio col palmo, come se dentro ci fosse acqua.",
		"si copre un orecchio, poi l'altro, per sentire se cambia qualcosa.",
	},
	["cls.rogue.lowhp.w34.edge.022"] = {
		"cerca qualcosa di fermo a cui reggersi e trova solo la propria cintura.",
		"infila il pollice nella cintura, e il braccio resta appeso lì come un cappotto vuoto.",
	},
	["cls.rogue.lowhp.w34.edge.023"] = {
		"scopre i denti, ma ce l'ha con l'anca.",
		"sibila una parola breve, di quelle che nei libri non si trovano.",
	},
	["cls.rogue.lowhp.w34.edge.024"] = {
		"resta così immobile che perfino il dolore sembra in ascolto.",
		"si ferma a metà di un gesto: l'altra metà si è persa.",
	},
	["cls.rogue.lowhp.w34.edge.025"] = {
		"A sinistra si muove qualcosa. O si muove la sinistra.",
		"L'occhio sinistro non manda più notizie. I guai, tienili a destra.",
		"A sinistra è tutto vuoto. Girati.",
	},
	["cls.rogue.lowhp.w34.edge.026"] = {
		"Orecchie andate. Occhi a metà. Usa la metà.",
		"Questo ronzio copre tutti i rumori che mi servono. Guarda, allora. Guarda bene.",
	},
	["cls.rogue.lowhp.w34.edge.027"] = {
		"Sono due, o è uno solo più il mio occhio guasto?",
		"Si sta sdoppiando. Scegli la metà che si muove per prima.",
	},
	["cls.rogue.lowhp.w34.edge.028"] = {
		"Dentro dal naso. La bocca sta imprecando.",
		"Respira, testa dura. È gratis.",
		"Prima l'aria. Poi i piedi. Poi tutto il resto che possiedo.",
	},
	["cls.rogue.lowhp.w34.edge.029"] = {
		"Sudore negli occhi. Con tutto quello che poteva battermi.",
		"Mi sta accecando la mia stessa fronte.",
	},
	["cls.rogue.lowhp.w34.edge.030"] = {
		"Non guardare la ferita. Tanto non scappa.",
		"Occhi alti. Qualunque cosa ci sia laggiù, a fissarla non rimpicciolisce.",
	},
	["cls.rogue.lowhp.w34.edge.031"] = {
		"Vedi come trema la mano? Adesso guarda dove punta.",
		"Trema, sì. Ma sempre verso di te.",
	},
	["cls.rogue.lowhp.w34.edge.032"] = {
		"Più forte! Ho le orecchie piene d'api.",
		"Il chiasso fammelo dall'altra parte. Quest'orecchio è andato.",
	},
	["cls.rogue.lowhp.w34.edge.033"] = {
		"Non ti montare la testa. Io ondeggio sempre.",
		"Chi è che ondeggia? Prova a non muoverti, e vedrai.",
	},
	["cls.rogue.lowhp.w34.edge.034"] = {
		"Quel lato no! Dove ti pare, ma quel lato no!",
		"E va bene, quel lato è tuo. Questo me lo tengo.",
	},
	["cls.rogue.lowhp.w34.edge.035"] = {
		"Sentito lo scrocchio? Roba mia. Peggio per te lo stesso.",
		"Ngh. Ero io? Ero io.",
	},
	["cls.rogue.lowhp.w34.edge.036"] = {
		"Mi resta un occhio buono, e ce l'ha con te.",
		"Di te vedo solo una macchia. Brutta, per giunta.",
		"Per una cosa così vicina un occhio basta.",
	},
	["cls.rogue.lowhp.w34.edge.037"] = {
		"scuote la testa per schiarirsela, e si vede che è peggio.",
		"porge l'orecchio buono allo scontro.",
	},
	["cls.rogue.lowhp.w34.edge.038"] = {
		"stringe gli occhi finché il nemico non smette di essere due.",
		"continua a sbattere gli occhi, come se il nemico non volesse restare intero.",
	},
	["cls.rogue.lowhp.w34.edge.039"] = {
		"combatte piegandosi da una parte, come una porta su un cardine solo.",
		"si curva attorno al dolore e non smette di muoversi.",
	},
	["cls.rogue.lowhp.w34.edge.040"] = {
		"si morde l'interno della guancia, per tenere il dolore in un posto solo.",
		"stringe fra i denti il capo di una cinghia e non perde di vista il nemico.",
	},
	["cls.rogue.lowhp.w34.edge.041"] = {
		"si scansa con un soffio di ritardo, e la volta dopo con due.",
		"si muove tardi, poi troppo presto, in cerca di un ritmo perduto.",
	},
	["cls.rogue.lowhp.w34.edge.042"] = {
		"manda giù aria come se stessero per metterci una tassa.",
		"ansima forte, e addio a ogni abitudine al silenzio.",
	},
	["cls.rogue.lowhp.w34.edge.043"] = {
		"punta contro il nemico tutto il corpo, per storto che sia.",
		"sta {g:storto|storta}, eppure trova una linea dritta verso il nemico.",
		"ondeggia, mira, ondeggia.",
	},
	["cls.rogue.lowhp.w34.gamble.001"] = {
		"Lascia o raddoppia. A lasciare non ho mai imparato.",
		"Stessa posta, probabilità peggiori. Ci sto.",
		"Alza pure la posta. Tanto.",
	},
	["cls.rogue.lowhp.w34.gamble.002"] = {
		"Di me resta meno di un terzo. Speriamo sia il terzo buono.",
		"Meno di un terzo, a occhio. Da spendere con avarizia.",
		"Nella borsa c'è rimasto poco di me. Basta con le spesucce.",
	},
	["cls.rogue.lowhp.w34.gamble.003"] = {
		"Ti avverto: il meglio l'ho messo da parte. Devo solo ricordarmi dove.",
		"Il trucco migliore viene adesso. Comincia a preoccuparti.",
		"Mi resta un trucco solo. Temilo.",
	},
	["cls.rogue.lowhp.w34.gamble.004"] = {
		"Scommetterei su di me, adesso? Una cifra piccola. Presa in prestito.",
		"Se qualcuno ha puntato su di me, la quota non voglio saperla.",
		"Su di me pagano bene. Quasi quasi...",
	},
	["cls.rogue.lowhp.w34.gamble.005"] = {
		"C'è posto per un'ultima idea sballata. Tanto vale che sia grossa.",
		"Se la prossima mossa è un errore, che sia almeno un errore imprevisto.",
		"Mi resta una pessima idea. Usala.",
	},
	["cls.rogue.lowhp.w34.gamble.006"] = {
		"Cosa mi resta? Due gambe, diciamo. Una testa. Un pessimo carattere. Si parte da lì.",
		"Patrimonio: una certa ostinazione e quasi tutti i denti.",
	},
	["cls.rogue.lowhp.w34.gamble.007"] = {
		"si raddrizza come se il dolore fosse una diceria, e sfida il nemico a verificare.",
		"mette su la faccia di chi ha un piano, un po' di traverso.",
	},
	["cls.rogue.lowhp.w34.gamble.008"] = {
		"borbotta un conto, storce il naso al risultato e ricomincia con cifre più clementi.",
		"fa una somma a mezza voce. Non torna.",
		"conta ad alta voce, poi litiga con il totale.",
	},
	["cls.rogue.lowhp.w34.gamble.009"] = {
		"Ancora un colpo buono lo reggo. Temo che me ne offrano due.",
		"Posso permettermi ancora uno sbaglio, purché costi poco.",
		"Mi è rimasto un errore. Che sia economico.",
	},
	["cls.rogue.lowhp.w34.gamble.010"] = {
		"Ho scommesso un argento con me che resto in piedi. Pagare mi secca, quindi mi tocca vincere.",
		"Un argento che non crollo.",
	},
	["cls.rogue.lowhp.w34.gamble.011"] = {
		"Quanto mi manca per cadere? Ti piacerebbe saperlo.",
		"Indovina quanto mi resta. Sbagliato.",
		"Quanto sto male lo so io. Tu tiri a indovinare.",
	},
	["cls.rogue.lowhp.w34.gamble.012"] = {
		"A vedermi così vorrà fare presto, e il lavoro fatto in fretta è pieno di buchi.",
		"Ho un'aria da sconfitta. Ottima esca.",
	},
	["cls.rogue.lowhp.w34.gamble.013"] = {
		"Che cosa è peggio, questo o starmene qui a covarlo? Covarlo.",
		"Anche non fare niente è una scelta. La più cara.",
		"Stare a guardare: ecco il vero lusso.",
	},
	["cls.rogue.lowhp.w34.gamble.014"] = {
		"L'aritmetica dice di sdraiarsi. In aritmetica sono un disastro.",
		"Ho rifatto i conti. Che s'impicchino, i conti.",
	},
	["cls.rogue.lowhp.w34.gamble.015"] = {
		"Da qui in poi per te va solo peggio. L'ho appena deciso.",
		"Brutte notizie per te: mi è venuta voglia di vincere.",
		"Ho deciso di vincere. Porta pazienza.",
	},
	["cls.rogue.lowhp.w34.gamble.016"] = {
		"Chi gioca giura che contare mentre si perde porta male. Io sto contando.",
		"Quando gira male, chi gioca si alza dal tavolo. Io non trovo il bordo del tavolo.",
	},
	["cls.rogue.lowhp.w34.gamble.017"] = {
		"sceglie una direzione, senza un motivo che si possa dire, e se la tiene.",
		"decide in fretta, come fa chi ha una scelta sola.",
		"prende una decisione e non la rilegge.",
	},
	["cls.rogue.lowhp.w34.gamble.018"] = {
		"Vattene adesso e nessuno saprà mai come andava a finire. Nemmeno io.",
		"Ultima offerta: te ne vai, e io nemmeno infierisco.",
	},
	["cls.rogue.lowhp.w34.gamble.019"] = {
		"Fin qui mi ha portato la fortuna, in braccio. Adesso riposa le braccia.",
		"Fortuna, se tenevi qualcosa in serbo per dopo, il dopo è questo.",
		"Cara fortuna, due parole a quattr'occhi.",
	},
	["cls.rogue.lowhp.w34.gamble.020"] = {
		"Ancora un po' di male in cambio di un varco pulito. È caro? Paga.",
		"Una spalla in cambio di un varco. Affare fatto.",
		"Compra quel varco. Il prezzo lo guardi poi.",
	},
	["cls.rogue.lowhp.w34.gamble.021"] = {
		"guarda il prossimo scambio di colpi come l'ultimo piolo di una scala marcia.",
		"confronta quel che resta dello scontro con quel che resta di sé, e nessuno dei due fa bella figura.",
	},
	["cls.rogue.lowhp.w34.gamble.022"] = {
		"E così è questo il caso peggiore. Me lo figuravo più alto.",
		"Il caso peggiore? Ci sto dentro. È quasi riposante.",
		"Poteva andare peggio. No, non poteva.",
	},
	["cls.rogue.lowhp.w34.gamble.023"] = {
		"Lascia stare il gesto coraggioso e la trovata geniale. Cerca la cosa piccola che funziona.",
		"Una cosa piccola e utile. Poi si cerca la seconda.",
		"Qualcosa di piccolo, di utile. Su.",
	},
	["cls.rogue.lowhp.w34.gamble.024"] = {
		"Tutto secondo i piani. Sono piani pessimi.",
		"Sei esattamente dove ti volevo. Non ridere.",
	},
	["cls.rogue.lowhp.w34.gamble.025"] = {
		"Scappare è una scommessa sulle mie gambe, e le mie gambe le conosco.",
		"Per scoprire se corro più forte dovrei spendere tutto quello che mi resta.",
		"Scappare? Con queste gambe?",
	},
	["cls.rogue.lowhp.w34.gamble.026"] = {
		"Che cosa si aspetta, adesso? Che barcolli. Dagli qualcosa di più sgarbato.",
		"Ha previsto che io cada. E poi?",
	},
	["cls.rogue.lowhp.w34.gamble.027"] = {
		"C'è chi vende un'ora di scorta? Pago anche troppo.",
		"Darei oro buono per una sedia.",
		"Una sedia. A qualunque prezzo.",
	},
	["cls.rogue.lowhp.w34.gamble.028"] = {
		"si dà due colpetti sul petto, come un mercante che garantisce per merce dubbia.",
		"si tasta un braccio come si tasta la frutta al mercato, e non pare in vena di comprare.",
	},
	["cls.rogue.lowhp.w34.gamble.029"] = {
		"Vorrei due parole con chi ha avuto l'idea. Ah. Era mia.",
		"Chi è che comanda, qui dentro? Ah, io. Si spiega tutto.",
	},
	["cls.rogue.lowhp.w34.gamble.030"] = {
		"C'è una versione del prossimo minuto che finisce con me in piedi. Parti da quella e torna indietro.",
		"Come può finire con me in piedi? Comincia da lì.",
	},
	["cls.rogue.lowhp.w34.gamble.031"] = {
		"Secondo me non ne puoi più neanche tu. Smentiscimi.",
		"Fa male anche a te. Oppure lo nascondi benissimo.",
		"Hai l'aria stanca. Dammi ragione.",
	},
	["cls.rogue.lowhp.w34.gamble.032"] = {
		"Lascia perdere l'eleganza. Sgambetti, spinte, morsi se proprio serve.",
		"Brutto va benissimo. Il brutto fa presto.",
		"Fai qualcosa di brutto.",
	},
	["cls.rogue.lowhp.w34.gamble.033"] = {
		"È giusto che tu lo sappia: non so perdere.",
		"Perdere mi riesce malissimo. Dicono sia uno spettacolo.",
	},
	["cls.rogue.lowhp.w34.gamble.034"] = {
		"guarda quanto manca a un posto più sicuro e si mette a contrattare sulla distanza.",
		"tira sulla distanza, mezzo passo dopo mezzo passo.",
		"tratta con le proprie gambe, e si accontenta.",
	},
	["cls.rogue.lowhp.w34.gamble.035"] = {
		"Non festeggiare prima del tempo. Porta male, e io mi preoccupo per te.",
		"Festeggi già? Che coraggio.",
	},
	["cls.rogue.lowhp.w34.gamble.036"] = {
		"Un pezzo solo, più o meno. Sui particolari non sto a discutere.",
		"In quanti pezzi? Uno. Uno e mezzo.",
	},
	["cls.rogue.lowhp.w34.gamble.037"] = {
		"Tra un mese sarà una storia da ridere. Basta arrivarci, al mese.",
		"Un giorno ci riderò sopra. Che si sbrighi, quel giorno.",
		"Dopo farà ridere. Prima arriva al dopo.",
	},
	["cls.rogue.lowhp.w34.limp.001"] = {
		"L'avessi comprato al mercato, questo corpo, starei già tornando alla bancarella.",
		"Questo corpo meritava di meglio. Pazienza, gli è toccata la mia testa.",
		"Povera carcassa, affittata così male.",
	},
	["cls.rogue.lowhp.w34.limp.002"] = {
		"Il ginocchio sinistro ha dato le dimissioni. Il destro ci sta pensando.",
		"Un ginocchio si piega a comando. L'altro quando gli pare.",
		"Quel ginocchio racconta bugie.",
	},
	["cls.rogue.lowhp.w34.limp.003"] = {
		"Caviglia. Poi ginocchio. Poi anca. In quest'ordine, per cortesia.",
		"Tacco, punta. Tacco, punta. Ci riescono i bambini.",
		"Prima il tallone. Il resto di me segue, se acconsente.",
	},
	["cls.rogue.lowhp.w34.limp.004"] = {
		"Qualcosa nel fianco scatta quando mi giro. Allora non mi giro.",
		"Girati con le anche. Le costole non ricevono visite.",
		"Clic. Era una costola silenziosa, quella.",
	},
	["cls.rogue.lowhp.w34.limp.005"] = {
		"I miei piedi sono lontanissimi. Chi li ha messi laggiù?",
		"Come hanno fatto i miei stivali ad andare così lontano?",
		"Sono miei, quei piedi?",
	},
	["cls.rogue.lowhp.w34.limp.006"] = {
		"Pollice e due dita. Ci sono arnesi con meno pezzi.",
		"Il pollice funziona. Intorno a un pollice si organizza tutto.",
		"Tre dita buone. Usane tre.",
	},
	["cls.rogue.lowhp.w34.limp.007"] = {
		"Movimenti piccoli. Piccoli e a buon mercato.",
		"Fai solo quello che non costa. Il resto tienilo per qualcosa che valga.",
		"Muoviti come se ogni palmo si pagasse.",
	},
	["cls.rogue.lowhp.w34.limp.008"] = {
		"Gambe, ditemi il prezzo.",
		"Un bagno caldo, gambe. Anche due. Basta che andiate.",
		"Piedi, vi ungo gli stivali. Vi porto a camminare sul muschio. Quello che volete.",
	},
	["cls.rogue.lowhp.w34.limp.009"] = {
		"Sì, anca, me l'avevi accennato.",
		"Questo corpo mi aveva avvertito. E adesso si dà un sacco di arie.",
		"L'anca ha provato a dirmelo. Le anche sbagliano di rado.",
	},
	["cls.rogue.lowhp.w34.limp.010"] = {
		"Zoppico di proposito.",
		"D'ora in poi cammino così. Fa molto signorile.",
		"È un modo di camminare. Raro. Doloroso.",
	},
	["cls.rogue.lowhp.w34.limp.011"] = {
		"Buona, gamba. Buona. Buona...",
		"Gamba. Gamba! Oh, grazie.",
	},
	["cls.rogue.lowhp.w34.limp.012"] = {
		"In piedi ci so stare. Pendere, però, mi riesce meglio.",
		"Sto scegliendo una posizione più bassa. Con calma.",
		"Dritto è una parola così severa.",
	},
	["cls.rogue.lowhp.w34.limp.013"] = {
		"Piano. Ho dentro dei pezzi sciolti.",
		"Occhio, che faccio un rumore di ferraglia.",
		"Se mi si stacca un pezzo, resta roba mia.",
	},
	["cls.rogue.lowhp.w34.limp.014"] = {
		"appoggia il peso sulla gamba malconcia, fa una smorfia e se lo riprende.",
		"prova un piede, poi passa in fretta all'altro.",
	},
	["cls.rogue.lowhp.w34.limp.015"] = {
		"fa un pugno, piano, per vedere se si chiude.",
		"prova le dita contro il pollice: due rispondono, due arrivano in ritardo.",
		"chiude una mano che preferirebbe restare aperta.",
	},
	["cls.rogue.lowhp.w34.limp.016"] = {
		"si gira con tutto il corpo: il collo da solo non ci arriva.",
		"tratta il proprio collo come una brocca incrinata.",
	},
	["cls.rogue.lowhp.w34.limp.017"] = {
		"zoppica: lungo, corto. Lungo, corto.",
		"cammina come un tavolo con una gamba più corta.",
	},
	["cls.rogue.lowhp.w34.limp.018"] = {
		"si irrigidisce, giuntura dopo giuntura, come cuoio lasciato troppo vicino al fuoco.",
		"si muove come se qualcuno avesse rimontato le giunture nell'ordine sbagliato.",
		"scricchiola. E si sente.",
	},
	["cls.rogue.lowhp.w34.limp.019"] = {
		"borbotta qualcosa al proprio ginocchio. Sembra un tentativo di corruzione.",
		"dice due parole a una caviglia, in confidenza.",
	},
	["cls.rogue.lowhp.w34.limp.020"] = {
		"pende più di quanto un corpo dovrebbe, poi torna su un palmo dopo l'altro.",
		"s'inclina, si ferma, ci pensa, si raddrizza.",
		"pende come un quadro appeso male.",
	},
	["cls.rogue.lowhp.w34.limp.021"] = {
		"si fa {g:piccolo|piccola}: gomiti stretti, mento basso, passi corti.",
		"si muove il meno possibile, ed è già troppo.",
	},
	["cls.rogue.lowhp.w34.limp.022"] = {
		"Tremate più tardi, ginocchia. Vi lascio un'ora intera.",
		"Dopo, ginocchia. Dopo.",
		"Ginocchia, i reclami in fondo alla fila. Li leggo tutti.",
	},
	["cls.rogue.lowhp.w34.limp.023"] = {
		"La presa, dita. Solo la presa.",
		"Tre dita tengono. Le altre due sono venute a fare compagnia.",
		"Stringi, mano. Non ti chiederò altro.",
	},
	["cls.rogue.lowhp.w34.limp.024"] = {
		"Ho detto al braccio di muoversi. Si è mosso. Con comodo.",
		"Il braccio arriva dopo il pensiero. E allora pensa prima.",
	},
	["cls.rogue.lowhp.w34.limp.025"] = {
		"La gamba non spinge. Però gira. E allora gira.",
		"Su quella gamba niente salti indietro. Di lato.",
		"Passi corti. Quelli lunghi sono per chi sta meglio.",
	},
	["cls.rogue.lowhp.w34.limp.026"] = {
		"La guardia è bassa. È il mio braccio, quello? Alzalo.",
		"Quella cosa che affonda a destra è il mio braccio. Ripescalo.",
		"Braccio. Su. No, su.",
	},
	["cls.rogue.lowhp.w34.limp.027"] = {
		"La spalla dice di no. Gomito, promozione.",
		"Si fa tutto di polso. La spalla ha chiuso bottega.",
		"La spalla è fuori uso. Lavora più in basso.",
	},
	["cls.rogue.lowhp.w34.limp.028"] = {
		"Mi resta un lato buono. In vetrina, quello.",
		"Una metà di me è ancora svelta. Che incontri quella.",
		"Davanti la metà che funziona.",
	},
	["cls.rogue.lowhp.w34.limp.029"] = {
		"Chi ha detto a quel piede di andare lì? Bravo piede.",
		"I piedi hanno cominciato a decidere senza di me.",
	},
	["cls.rogue.lowhp.w34.limp.030"] = {
		"Anni a insegnare il silenzio a questo corpo. E senti come cigola.",
		"Quanti anni di lavoro, in queste gambe. E guardale adesso.",
	},
	["cls.rogue.lowhp.w34.limp.031"] = {
		"Se la mano si apre, chiudila con l'altra.",
		"Le dita cedono. Stringi finché non mi odiano.",
		"Non mollare la presa. Non mollarla. No.",
	},
	["cls.rogue.lowhp.w34.limp.032"] = {
		"In quella caviglia restano due mosse buone. Spendile bene.",
		"Mezzo peso su una gamba che ne regge un terzo. Allora in fretta.",
	},
	["cls.rogue.lowhp.w34.limp.033"] = {
		"Ti dispiace? Quella gamba mi serve.",
		"Quel ginocchio lo stavo usando.",
	},
	["cls.rogue.lowhp.w34.limp.034"] = {
		"Zoppico. Ma nota bene: zoppico verso di te.",
		"Per arrivare fin lì una gamba basta.",
		"So anche saltellare, sai?",
	},
	["cls.rogue.lowhp.w34.limp.035"] = {
		"Tenete, dita! Guanti nuovi per tutte, se tenete!",
		"Braccio, su! Su, pezzo di legno che non sei altro!",
		"Gambe! A me!",
	},
	["cls.rogue.lowhp.w34.limp.036"] = {
		"Un momento, aspetto la gamba.",
		"Aspetta lì. Il resto di me sta arrivando.",
		"La gamba è in ritardo. Come sempre.",
	},
	["cls.rogue.lowhp.w34.limp.037"] = {
		"Traballo, ma mordo.",
		"Il barcollamento è vero. Anche quello che viene dopo.",
		"Le gambe tremano, sì. Le intenzioni no.",
	},
	["cls.rogue.lowhp.w34.limp.038"] = {
		"Più su di così il braccio non va. Per fortuna mi stai davanti.",
		"In alto non ci arrivo. Per te basta in basso.",
	},
	["cls.rogue.lowhp.w34.limp.039"] = {
		"cambia piede e mette quello malconcio dietro a quello buono.",
		"tiene indietro la gamba offesa, come un dettaglio che è meglio tacere.",
	},
	["cls.rogue.lowhp.w34.limp.040"] = {
		"cede terreno a passi corti e storti, mai due uguali.",
		"fa un passo indietro, e il ginocchio ne aggiunge uno di suo.",
	},
	["cls.rogue.lowhp.w34.limp.041"] = {
		"sposta la presa più giù, poi più giù, in cerca di un punto che non scivoli.",
		"regge con due dita e un pessimo carattere.",
	},
	["cls.rogue.lowhp.w34.limp.042"] = {
		"lascia penzolare un braccio e combatte girandoci intorno.",
		"tiene il braccio inutile fuori dalla faccenda e va avanti con quel che resta.",
		"continua a battersi, meno un braccio.",
	},
	["cls.rogue.lowhp.w34.limp.043"] = {
		"sbaglia un passo, lo recupera e fulmina il piede con lo sguardo.",
		"mette un piede male, poi bene, in un unico sbandamento.",
	},
	["cls.rogue.lowhp.w34.limp.044"] = {
		"va un po' largo: la spalla non mantiene più le promesse.",
		"alza un braccio che si ferma a metà, e si arrangia con la metà.",
	},
	["cls.rogue.lowhp.w34.limp.045"] = {
		"va giù su un ginocchio, e si rialza prima che quello ci prenda gusto.",
		"finisce su un ginocchio e si rialza insultando il ginocchio.",
		"s'inginocchia, per poco e per sbaglio.",
	},
	["cls.rogue.lowhp.w34.limp.046"] = {
		"si dà una manata sulla coscia, forte, come a un mulo.",
		"batte il pugno su una gamba pigra. La gamba capisce.",
	},
	["cls.rogue.lowhp.w34.limp.047"] = {
		"ondeggia come chi ha bevuto molto e ha molta fretta.",
		"sbanda, ma sempre dalla parte che conviene.",
		"va a sinistra. L'idea era la destra.",
	},
	["cls.rogue.lowhp.w34.nerve.001"] = {
		"La parte educata di me l'hai finita.",
		"Quella era la mia buona educazione. Non ne avevo altra.",
	},
	["cls.rogue.lowhp.w34.nerve.002"] = {
		"Questo rantolo è tuo o è mio?",
		"Qualcuno qui fa un rumore orribile. Ti prego, dimmi che sei tu.",
	},
	["cls.rogue.lowhp.w34.nerve.003"] = {
		"Bel momento per chiedersi se ho lasciato una candela accesa.",
		"L'ultima locanda l'ho pagata? Proprio adesso, doveva venirmi in mente.",
		"Ma quella candela l'ho spenta?",
	},
	["cls.rogue.lowhp.w34.nerve.004"] = {
		"Ho una canzone piantata in testa, e non è nemmeno bella.",
		"Se il mio ultimo pensiero è quella canzonetta, mi arrabbio sul serio.",
		"Una canzone in testa. Adesso, poi.",
	},
	["cls.rogue.lowhp.w34.nerve.005"] = {
		"Curioso. O rallenta tutto, o mi sto semplificando io.",
		"I pensieri superflui se ne sono andati tutti. Buon viaggio.",
		"In testa s'è fatta chiarezza. Approfittane.",
	},
	["cls.rogue.lowhp.w34.nerve.006"] = {
		"No. Questo era quello cortese. Adesso l'altro: no!",
		"La risposta è no. Qual era la domanda?",
		"Neanche a parlarne, no.",
	},
	["cls.rogue.lowhp.w34.nerve.007"] = {
		"Mi rifiuto. Per principio. Quale, lo stabilisco dopo.",
		"Per me niente, grazie.",
	},
	["cls.rogue.lowhp.w34.nerve.008"] = {
		"Ero di buon umore. Ci tengo che tu sappia che cosa hai rovinato.",
		"E pensare che canticchiavo.",
	},
	["cls.rogue.lowhp.w34.nerve.009"] = {
		"Metà di me ha paura. L'altra metà è furibonda, e comanda lei.",
		"Arrabbiati pure. La rabbia tiene più compagnia della paura.",
	},
	["cls.rogue.lowhp.w34.nerve.010"] = {
		"dice una cosa breve e irripetibile, scandendo bene.",
		"insulta il nemico senza alzare la voce.",
	},
	["cls.rogue.lowhp.w34.nerve.011"] = {
		"impreca piano, a lungo, senza usare due volte la stessa parola.",
		"fa al dolore una proposta molto sconveniente.",
		"impreca con ordine, voce per voce.",
	},
	["cls.rogue.lowhp.w34.nerve.012"] = {
		"Ahi. È il mio parere, ben ponderato.",
		"Ho una sola osservazione. Ahi.",
		"Ahi, e lo confermo.",
	},
	["cls.rogue.lowhp.w34.nerve.013"] = {
		"Mi stai rovinando l'ottima opinione che avevo di me.",
		"Mi davo un voto più alto.",
	},
	["cls.rogue.lowhp.w34.nerve.014"] = {
		"Farmi trovare così? In questo stato? Che vergogna. Su.",
		"Così non mi deve trovare nessuno.",
	},
	["cls.rogue.lowhp.w34.nerve.015"] = {
		"Trattala come una commissione. Quanto chiederei per risolverla?",
		"Fingi che stia capitando ad altri. Ecco. Che consiglio daresti?",
	},
	["cls.rogue.lowhp.w34.nerve.016"] = {
		"La paura straparla. Lasciala dire: prima o poi ne azzecca una utile.",
		"Che cosa sta indicando, la paura? Allora guarda lì.",
		"Parla più piano, paura. Ti ascolto.",
	},
	["cls.rogue.lowhp.w34.nerve.017"] = {
		"Non mettermi fretta. Sto scegliendo le ultime parole, e non sono queste.",
		"Ultime parole? Ho un elenco. È lungo.",
	},
	["cls.rogue.lowhp.w34.nerve.018"] = {
		"Sulla lapide niente battute, per favore. Le ho già usate tutte.",
		"Per la lapide: due dita di statura in più, grazie.",
	},
	["cls.rogue.lowhp.w34.nerve.019"] = {
		"Primo, non mollare. Secondo, scoprire se c'è un secondo.",
		"In elenco c'è una voce sola: restare.",
		"Ordine delle cose: resistere, poi tutto il resto.",
	},
	["cls.rogue.lowhp.w34.nerve.020"] = {
		"Spero che almeno tu ti stia divertendo. Con me è sprecato.",
		"Ti diverte? A me pare orrendo.",
		"Ti diverti? Fortuna tua.",
	},
	["cls.rogue.lowhp.w34.nerve.021"] = {
		"attacca una battuta, ne perde il finale, e continua a battersi di malumore.",
		"ha una fitta a metà di un insulto, e l'insulto lo finisce.",
	},
	["cls.rogue.lowhp.w34.nerve.022"] = {
		"comincia a dire che va tutto bene, sente come suona, e lascia la frase a metà.",
		"dichiara che non è niente, con una voce che racconta altro.",
	},
	["cls.rogue.lowhp.w34.nerve.023"] = {
		"Sto bene. Suonava convincente?",
		"Benissimo. No, è una bugia. Ho conosciuto momenti migliori.",
		"Sto a meraviglia. Più o meno. Meno.",
	},
	["cls.rogue.lowhp.w34.nerve.024"] = {
		"Dovrai trovare argomenti migliori.",
		"Resto della mia idea.",
	},
	["cls.rogue.lowhp.w34.nerve.025"] = {
		"Il panico vuole le redini. La strada, però, non l'ha mai saputa.",
		"Dai le redini al panico e quello punta dritto al fosso.",
		"Al panico niente redini.",
	},
	["cls.rogue.lowhp.w34.nerve.026"] = {
		"Ti dispiace? Starei cercando di vincere.",
		"Un po' di rispetto. Sto recitando la parte di chi perde, e mi viene benissimo.",
	},
	["cls.rogue.lowhp.w34.nerve.027"] = {
		"Metà della testa lavora sodo. L'altra metà pensa al formaggio.",
		"Perché il formaggio? Perché adesso?",
		"Pensa. No, non al formaggio.",
	},
	["cls.rogue.lowhp.w34.nerve.028"] = {
		"Dopo tanti anni, i passaggi stretti sono stretti uguale.",
		"Anni passati a cavarmela per un pelo, e mai una volta che mi annoiassi.",
	},
	["cls.rogue.lowhp.w34.nerve.029"] = {
		"Mi hanno quasi fatto fuori fior di esperti. Tu prometti bene.",
		"In tanti anni, fin qui ci sono arrivati in parecchi. Chiedi a loro del seguito.",
		"In tanti anni, sei quasi la disgrazia che preferisco.",
	},
	["cls.rogue.lowhp.w34.nerve.030"] = {
		"Niente commenti, grazie. Lo so, che figura ci faccio.",
		"Chi tiene il punteggio lo tenga in silenzio.",
	},
	["cls.rogue.lowhp.w34.nerve.031"] = {
		"si immobilizza, come per non spaventare un'idea che sta arrivando.",
		"fissa un punto qualunque, e si vede che là dietro si lavora.",
		"resta immobile un momento, finché i pensieri non si rimettono in pari.",
	},
	["cls.rogue.lowhp.w34.nerve.032"] = {
		"Avvisami quando ti stanchi. Io farò finta di niente.",
		"È finita? No? Mi dispiace. Per te, dico.",
	},
	["cls.rogue.lowhp.w34.nerve.033"] = {
		"Solo parole corte. Muovi. Reggi. Pensa. Quelle lunghe perdono acqua.",
		"Niente discorsi, nemmeno qui dentro.",
		"Pensieri corti. Quelli riesco a portarli.",
	},
	["cls.rogue.lowhp.w34.nerve.034"] = {
		"Ogni cosa al mondo ne ha una che non sopporta. Scopri quale, e diventala.",
		"Cosa gli dà più fastidio? Fallo due volte.",
		"Dai fastidio. Il talento non mi manca.",
	},
	["cls.rogue.lowhp.w34.nerve.035"] = {
		"Un aiuto sarebbe gradito. In mancanza, il silenzio.",
		"Se qualcuno aveva in mente un gesto eroico, non faccia complimenti.",
	},
	["cls.rogue.lowhp.w34.nerve.036"] = {
		"Ci sono cose che so soltanto io. Che sbadataggine, non averle mai scritte.",
		"Se ne andrebbero con me dei segreti niente male. Che spreco.",
		"Poveri segreti miei, come farebbero?",
	},
	["cls.rogue.lowhp.w34.nerve.037"] = {
		"Il cuore corre come un ladro per le scale. Corra pure. Io resto.",
		"Che baccano, questo cuore. Chiudigli la porta e ragiona.",
		"Zitto, cuore. Sto lavorando.",
	},
	["cls.rogue.lowhp.w34.nerve.038"] = {
		"accenna un inchino al nemico, e a metà strada se ne pente.",
		"mostra i denti al nemico, a titolo di cortesia.",
	},
	["cls.rogue.lowhp.w34.nerve.039"] = {
		"Due respiri. Datemene due, e torno insopportabile come sempre.",
		"Prima respirare, poi lamentarsi. Anzi no: insieme.",
	},
	["cls.rogue.lowhp.w34.nerve.040"] = {
		"recita a voce ferma quella che pare una lista della spesa.",
		"nomina ad alta voce tre cose qualunque, e alla terza la voce smette di tremare.",
	},
	["cls.rogue.lowhp.w34.nerve.041"] = {
		"È deciso: non mi piaci.",
		"Ho provato a volerti bene. Non ha attecchito.",
		"Su di te avevo dei dubbi. Passati.",
	},
	["cls.rogue.lowhp.w34.nerve.042"] = {
		"Non stare a fissare il dolore. Vive di attenzioni.",
		"Il dolore cerca un pubblico. Spettacolo annullato.",
	},
	["cls.rogue.lowhp.w34.nerve.043"] = {
		"Su, spaventami. Ho giusto un momento libero.",
		"Avrei anche paura, ma mi manca il tempo.",
		"Il terrore? Mettilo lì, in fila.",
	},
	["cls.rogue.lowhp.w34.nerve.044"] = {
		"Ci sarà pure qualcuno a cui farei un piacere, se mollassi. Ecco: no.",
		"Resisti, non foss'altro che per dispetto.",
		"Il dispetto è un'ottima stampella. Appoggiati.",
	},
	["cls.rogue.lowhp.w34.nerve.045"] = {
		"C'è un ritmo, in quello che fa. Per sentirlo ho dovuto farmi male.",
		"Adesso vedo come si muove. Lezione salata.",
		"Ah, è così che si muove.",
	},
	["cls.rogue.lowhp.w34.nerve.046"] = {
		"alza un dito educato, chiedendo allo scontro una pausa che non avrà.",
		"chiede un attimo di pausa, non lo ottiene, e fa la faccia offesa.",
	},
	["cls.rogue.lowhp.w34.nerve.047"] = {
		"studia il nemico come un compratore che sospetta un difetto nella merce.",
		"squadra il nemico da capo, con calma, in cerca dell'errore.",
	},
	["cls.rogue.lowhp.w34.nerve.048"] = {
		"sorride di una cosa che non fa ridere per niente.",
		"ridacchia, se ne pente, e poi ridacchia anche di quello.",
	},
	["cls.rogue.lowhp.w34.nerve.049"] = {
		"fa un gestaccio al nemico con l'unico dito che non fa male.",
		"spiega al nemico, tutto a gesti, dove può andarsene.",
		"gesticola qualcosa di scortese, con sentimento.",
	},
	["cls.rogue.lowhp.w34.nerve.050"] = {
		"Che mi serva di lezione. Non servirà, ma si dice così.",
		"Lezione ricevuta. La sto già scordando.",
	},
	["cls.rogue.lowhp.w34.nerve.051"] = {
		"Splendido. Con una settimana di prove, peggio non mi riusciva.",
		"Ah, magnifico.",
		"Complimenti a me. Davvero.",
	},
	["cls.rogue.lowhp.w34.nerve.052"] = {
		"Sarebbe infantile sdraiarsi e strillare? Lo chiedo sul serio.",
		"Metterei il broncio, se ne avessi la forza.",
	},
	["cls.rogue.lowhp.w34.nerve.053"] = {
		"Tu hai detto la tua. Adesso senti la mia.",
		"Adesso dissento io.",
	},
	["cls.rogue.quest_complete.w34.handover.001"] = {
		"tiene la punta di uno stivale rivolta altrove per tutta la consegna.",
		"è qui dalla cintola in su. Dalla cintola in giù si è già {g:messo|messa} in cammino da un pezzo.",
	},
	["cls.rogue.quest_complete.w34.handover.002"] = {
		"tiene tutte e due le mani bene in vista, e si vede che deve pensarci.",
		"lascia i palmi aperti lungo i fianchi: una cortesia che sembra studiata, e lo è.",
		"mette in mostra una mano e poi, dopo averci riflettuto un momento, anche l'altra.",
	},
	["cls.rogue.quest_complete.w34.handover.003"] = {
		"si ferma a un braccio di distanza, e il resto lo fa sporgendosi.",
		"sbriga la faccenda mantenendo un certo spazio, quanto basta per cambiare idea.",
	},
	["cls.rogue.quest_complete.w34.handover.004"] = {
		"raddrizza la schiena per l'occasione, poi restituisce piano piano i centimetri guadagnati.",
		"sta su come un fuso finché la faccenda è aperta; chiusa quella, si affloscia.",
		"mantiene un contegno rispettabile fino in fondo, e in fondo il contegno finisce di colpo.",
	},
	["cls.rogue.quest_complete.w34.handover.005"] = {
		"fa il resoconto per filo e per segno, ma un punto lo scavalca come si fa con una pozzanghera.",
		"arriva a un certo particolare, dà un colpetto di tosse educato e ricompare dall'altra parte.",
	},
	["cls.rogue.quest_complete.w34.handover.006"] = {
		"attacca con la spiegazione lunga, sente come suona e la ripiega in una parola sola.",
		"riduce tutta la vicenda a cinque parole, le soppesa e ne toglie due.",
		"prova a fior di labbra una bella frase lunga, poi si accontenta di una molto più corta.",
	},
	["cls.rogue.quest_complete.w34.handover.007"] = {
		"si mette un po' di lato rispetto a dove starebbe chiunque altro per consegnare un lavoro.",
		"sceglie l'unico punto che non intralcia e non dà nell'occhio, e da lì sistema la faccenda.",
	},
	["cls.rogue.quest_complete.w34.handover.008"] = {
		"aspetta la fine delle formalità con la pazienza di un paracarro.",
		"si sorbisce la parte ufficiale in piedi, senza dare a vedere dove sia andata a spasso la mente.",
		"sopporta la cerimonia, per quel poco che è, e a protestare sono solo le dita dei piedi.",
	},
	["cls.rogue.quest_complete.w34.handover.009"] = {
		"a cose fatte si ritrova una mano ancora tesa, e la impiega per grattarsi un gomito.",
		"scopre che un braccio è rimasto a mezz'aria dopo la consegna, e lo ritira con una certa dignità.",
	},
	["cls.rogue.quest_complete.w34.handover.010"] = {
		"resta immobile finché non è tutto concluso, tranne un ginocchio.",
		"tamburella svelto su una coscia, in aperto disaccordo con l'espressione pacifica di sopra.",
		"sposta il peso da un piede all'altro, tanto piano che sembra quasi immobilità.",
	},
	["cls.rogue.quest_complete.w34.handover.011"] = {
		"a faccenda chiusa fa due passi indietro, fin dove la scena sta tutta in un'occhiata.",
		"appena la cosa è conclusa si scosta un poco, come un cuoco da una padella che schizza.",
	},
	["cls.rogue.quest_complete.w34.handover.012"] = {
		"un attimo prima di consegnare si blocca, quasi che lì sotto potesse esserci una botola.",
		"si accosta all'ultima formalità come a un cane che probabilmente è buono.",
		"allunga una mano verso l'ultima formalità, e la ritira assai più in fretta.",
	},
	["cls.rogue.quest_complete.w34.handover.013"] = {
		"si stacca dall'incarico per gradi: prima la presa, poi la mascella, e le spalle per ultime.",
		"si allenta dall'alto in basso mentre la cosa si chiude; i pugni sono gli ultimi a saperlo.",
	},
	["cls.rogue.quest_complete.w34.handover.014"] = {
		"mentre la faccenda si chiude canticchia due note, se ne accorge, e la terza se la rimangia.",
		"a quanto pare stava canticchiando. Il motivetto muore appena arriva alle orecchie di chi lo canta.",
		"batte mezza canzoncina sulla cintura e la lascia lì, incompiuta e piuttosto allegra.",
	},
	["cls.rogue.quest_complete.w34.handover.015"] = {
		"si è chiaramente {g:preparato|preparata} una risposta per ogni obiezione, e adesso ne ha d'avanzo.",
		"si prepara a discutere, arriva in fondo alla faccenda e deve rimettere via tutta la discussione.",
	},
	["cls.rogue.quest_complete.w34.handover.016"] = {
		"risponde del lavoro a mento alto, come uno scolaro che la lezione la sa e si aspetta di non essere creduto.",
		"sta al fianco di ciò che ha fatto, mento in fuori, in attesa del primo dubbio.",
		"si pianta a gambe larghe dietro al lavoro finito, con l'aspetto di chi accetta contestazioni.",
	},
	["cls.rogue.quest_complete.w34.handover.017"] = {
		"mette in fila i fatti, uno per uno, ben distanziati, e sulle distanze non fa commenti.",
		"espone i fatti nudi e crudi; quelli meno nudi li affida a una breve pausa.",
	},
	["cls.rogue.quest_complete.w34.handover.018"] = {
		"si congeda con tutto il corpo assai prima che la faccenda sia finita davvero.",
		"a ogni formalità si allontana di un dito. Le formalità sono parecchie.",
		"si defila con tanta buona grazia, un pochino per volta, che andarsene non pare nemmeno un movimento.",
	},
	["cls.rogue.quest_complete.w34.handover.019"] = {
		"trattiene l'incarico finito un momento più del necessario, e poi lo lascia andare.",
		"a cose fatte si guarda i palmi, quasi dovessero essere occupati a fare qualcosa.",
	},
	["cls.rogue.quest_complete.w34.handover.020"] = {
		"scorre con gli occhi un elenco invisibile, si ferma verso il fondo e quella voce la lascia stare.",
		"aggrotta la fronte su un punto del proprio resoconto, e gli dà ragione.",
		"fa una pausa proprio dove ci starebbe una domanda, le lascia il posto e, se il posto resta vuoto, prosegue.",
	},
	["cls.rogue.quest_complete.w34.handover.021"] = {
		"Il resoconto che faccio: finito. Quello che potrei fare: un'ora buona, gesti compresi.",
		"Una parola basta. Le altre quattrocento me le tengo.",
	},
	["cls.rogue.quest_complete.w34.handover.022"] = {
		"Ho pronte due versioni, vere tutte e due. Una l'ho pettinata.",
		"E se qualcuno volesse i particolari, quali gli do? Quelli veri, o quelli veri e in ordine?",
		"È tutto vero. Qualcosa però l'ho messo in fondo, dove ci si arriva male.",
	},
	["cls.rogue.quest_complete.w34.handover.023"] = {
		"Ma la gente perbene, le mani, dove le tiene? Io ho già provato quattro posti.",
		"Braccia conserte, aria colpevole. Braccia sciolte, aria di guai. Ci sarà pure una terza maniera.",
		"Le mani. Sono due. Mai così tante come quando devo consegnare qualcosa.",
	},
	["cls.rogue.quest_complete.w34.handover.024"] = {
		"Una cosa l'ho saltata. La risposta ce l'ho pronta, per ogni evenienza. La risposta è 'ah, quello'.",
		"In ogni consegna c'è una domanda che preferirei non sentire. So benissimo dove abita.",
		"Della parte di mezzo non chiede mai nessuno. Per favore, che nessuno chieda della parte di mezzo.",
	},
	["cls.rogue.quest_complete.w34.handover.025"] = {
		"Un particolare l'ho tenuto per me. Non fa male a nessuno. Mi piace che avanzi qualcosa, tutto qui.",
		"Un pezzettino di questa storia resta mio. Non vale un soldo di rame, e non lo venderei.",
	},
	["cls.rogue.quest_complete.w34.handover.026"] = {
		"Schiena dritta, voce annoiata, fermarsi prima della seconda frase. Ed ecco un resoconto.",
		"Cosa serviva, cosa ho fatto, punto. È il punto che richiede esercizio.",
		"Va detto senza enfasi, e una volta sola. Le cose ripetute cominciano a puzzare.",
	},
	["cls.rogue.quest_complete.w34.handover.027"] = {
		"Dal resoconto ho tolto le imprecazioni e i brontolii. È venuto cortissimo.",
		"Una ripulita, prima di consegnare. I fatti restano. Gli aggettivi erano quasi tutti miei, e poco fini.",
	},
	["cls.rogue.quest_complete.w34.handover.028"] = {
		"Ho dimenticato di dire qualcosa, e non parlo di quello che ho taciuto apposta.",
		"Cos'è che volevo aggiungere? Mi tornerà in mente lontano da qui, enorme e lampante.",
	},
	["cls.rogue.quest_complete.w34.handover.029"] = {
		"Per la durata di una consegna chiunque può guardarmi, ed è cosa normale. La gente come fa a sopportarlo?",
		"Passare, so come si fa. Questo pezzo qui, in cui ci si ferma e si è qualcuno, lo improvviso.",
		"Ad arrivare me la cavo. Ad andarmene pure. È lo star lì impalati nel mezzo che mi smaschera.",
	},
	["cls.rogue.quest_complete.w34.handover.030"] = {
		"È finita. C'è una versione più lunga, e resta con me.",
		"Questa era la versione breve. Dicono che sia il mio lato migliore.",
	},
	["cls.rogue.quest_complete.w34.handover.031"] = {
		"Sistemato. Potrei spiegare come, ma si rovinerebbe l'effetto.",
		"Il risultato parla da solo. Il metodo è un po' timido.",
		"Com'è andata? È andata. Io la lascerei in pace, povera.",
	},
	["cls.rogue.quest_complete.w34.handover.032"] = {
		"Domande? Nessuna? Magnifico. Avevo preparato certe risposte deludenti.",
		"Questo sarebbe il momento delle domande. Ed eccolo passato. Che spreco.",
	},
	["cls.rogue.quest_complete.w34.handover.033"] = {
		"A verbale: tutto liscio. Col verbale ho un'intesa.",
		"Si scriva 'senza incidenti'. Bella espressione. Ci sta dentro un sacco di roba.",
		"Fatto a dovere, questo si può scrivere. Il resto va a margine. Un margine stretto.",
	},
	["cls.rogue.quest_complete.w34.handover.034"] = {
		"Si controlli pure il lavoro. Con me lo farei anch'io.",
		"Guardare bene è lecito, con tutta calma. Non mi offendo per così poco.",
		"I dubbi sono i benvenuti. Ne tengo qualcuno in casa pure io.",
	},
	["cls.rogue.quest_complete.w34.handover.035"] = {
		"Questa storia era più lunga. L'ho messa a dieta.",
		"Se nel mio resoconto c'è un buco, è per far passare l'aria.",
	},
	["cls.rogue.quest_complete.w34.handover.036"] = {
		"Non ho altro da aggiungere. Davvero. Quando dico sul serio, il suono è questo.",
		"Quel che manca era noioso. Oppure non lo era, e allora è meglio che manchi.",
	},
	["cls.rogue.quest_complete.w34.handover.037"] = {
		"Finito. Il discorso era questo.",
		"Fatto, consegnato, e le parole le ho finite. All'inizio erano tre.",
	},
	["cls.rogue.quest_complete.w34.handover.038"] = {
		"Della parte difficile faccio grazia a tutti. La parte difficile, perlopiù, ero io.",
		"Qualche lamentela c'è stata. Tutte mie. Sono state respinte.",
	},
	["cls.rogue.quest_complete.w34.handover.039"] = {
		"Come richiesto, né più né meno. Se sembra di più, è un effetto della luce.",
		"Il lavoro è consegnato. Quel che ne penso può aspettare fuori.",
	},
	["cls.rogue.quest_complete.w34.handover.040"] = {
		"È fatto, e ne rispondo. Solo che preferirei non risponderne qui, e per le lunghe.",
		"Ne rispondo io. In breve.",
	},
	["cls.rogue.quest_complete.w34.mask.001"] = {
		"si compone in volto qualcosa di affidabile, cominciando dalla fronte.",
		"va in cerca di un'espressione onesta e torna con una copia discreta.",
	},
	["cls.rogue.quest_complete.w34.mask.002"] = {
		"porta le buone maniere come stivali in prestito: a modo, e badando a dove mette i piedi.",
		"si comporta con grande educazione. A giudicare dal collo, è un lavoro di muscoli.",
		"arriva in fondo ai convenevoli senza farne cadere uno, come un giocoliere all'ultimo giorno di fiera.",
	},
	["cls.rogue.quest_complete.w34.mask.003"] = {
		"si preme una nocca sulle labbra, da dove per un pelo non è scappata una battuta infelice.",
		"manda giù una battuta, e si vede. Le battute, a volte, hanno le lische.",
	},
	["cls.rogue.quest_complete.w34.mask.004"] = {
		"mostra un viso placido, mentre giù alla cintura un pollice se la prende senza pietà con un filo scucito.",
		"dal colletto in su è tutta compostezza. Più in basso, le dita tengono consiglio.",
		"stuzzica un polsino per tutto il tempo, con un'espressione che non ne sa niente.",
	},
	["cls.rogue.quest_complete.w34.mask.005"] = {
		"fa un po' di broncio per principio, casomai la cosa venisse scambiata per un piacere.",
		"mette su un muso lungo, come se aver fatto bene fosse un torto, e tenerlo su costa fatica.",
	},
	["cls.rogue.quest_complete.w34.mask.006"] = {
		"sopporta l'idea di farsi guardare come un cavallo sopporta la coperta.",
		"si tiene {g:pronto|pronta} a farsi squadrare, e lungo la mascella qualcosa guizza.",
		"offre al mondo il profilo meno interessante, e lì lo lascia.",
	},
	["cls.rogue.quest_complete.w34.mask.007"] = {
		"assume lo sguardo spento e perbene di chi porta pacchi e pensa alla minestra.",
		"diventa, con notevole bravura, una persona senza un pensiero in testa.",
	},
	["cls.rogue.quest_complete.w34.mask.008"] = {
		"si irrigidisce come un ritratto finché la cosa non è chiusa, poi riprende possesso del collo.",
		"tiene la stessa espressione dal principio alla fine, e dopo deve massaggiarsi le guance.",
		"posa da persona rispettabile un po' troppo a lungo, come davanti a un pittore lento.",
	},
	["cls.rogue.quest_complete.w34.mask.009"] = {
		"comincia un inchino, a metà strada smette di crederci e ne fa un'ispezione agli stivali.",
		"tenta un gesto da corte con un braccio. Il risultato somiglia di più a scacciare una vespa.",
	},
	["cls.rogue.quest_complete.w34.mask.010"] = {
		"si raddrizza il colletto con due dita: rispettabilità, per il tempo che serve.",
		"strofina una macchia che non ne vuol sapere, poi sposta un braccio quanto basta a coprirla.",
		"per la consegna si dà una sistemata, limitatamente al davanti.",
	},
	["cls.rogue.quest_complete.w34.mask.011"] = {
		"ha un'espressione fiera, senza nasconderla, per quanto dura una scintilla.",
		"si lascia passare sul volto qualcosa di simile all'orgoglio, e lo accompagna all'uscita.",
	},
	["cls.rogue.quest_complete.w34.mask.012"] = {
		"cerca di sembrare una persona annoiata, ma gli occhi non collaborano.",
		"riesce a mostrare indifferenza dappertutto, meno che nelle sopracciglia.",
		"atteggia il viso alla noia, ma un angolo della bocca continua a scollarsi.",
	},
	["cls.rogue.quest_complete.w34.mask.013"] = {
		"ha la compostezza dell'ospite che ha rotto qualcosa e sta scegliendo il momento per dirlo.",
		"si piazza con gran cura davanti a un bel niente, quasi ci fosse qualcosa da coprire.",
	},
	["cls.rogue.quest_complete.w34.mask.014"] = {
		"fa un gesto di cortesia, esatto al millimetro, di quelli che s'imparano osservando chi ci crede.",
		"esegue ogni cortesia al suo posto, con un po' troppa precisione perché sia abitudine.",
		"fa la cosa educata con mezzo istante di ritardo, il tempo di andarla a cercare da qualche parte lì dentro.",
	},
	["cls.rogue.quest_complete.w34.mask.015"] = {
		"ride piano di un certo punto della faccenda, e quel punto se lo tiene.",
		"in tutto questo c'è qualcosa che {g:lo|la} diverte. Che cosa, il viso non intende rivelarlo.",
	},
	["cls.rogue.quest_complete.w34.mask.016"] = {
		"congiunge le mani davanti a sé: una posa da corista, e pare presa in prestito senza chiedere.",
		"prova a tenere le braccia conserte, poi dietro, poi penzoloni. In nessun modo sembrano innocenti.",
		"intreccia le mani dietro la schiena come un magistrato a passeggio, e per un passo lo è.",
	},
	["cls.rogue.quest_complete.w34.mask.017"] = {
		"addolcisce lo sguardo di proposito, a poco a poco, come si scherma una lanterna.",
		"guarda le cose un po' meno da vicino di quanto facesse un momento fa, per cortesia.",
	},
	["cls.rogue.quest_complete.w34.mask.018"] = {
		"mostra il lato innocuo: spalle basse, gomiti molli, una gobbetta che prima non c'era.",
		"finché tutto non è sistemato, occupa meno spazio di quanto gliene serva.",
		"incurva la schiena, rallenta i gesti, e diventa la persona più noiosa che si possa immaginare.",
	},
	["cls.rogue.quest_complete.w34.mask.019"] = {
		"fa spallucce con modestia, a mo' di riparo, nel caso ci siano complimenti in giro.",
		"guarda avanti con un certo sospetto, come chi ha fiutato una lode e preferirebbe di no.",
	},
	["cls.rogue.quest_complete.w34.mask.020"] = {
		"a faccenda chiusa lascia scivolar via il viso delle buone maniere. Quello sotto ha l'aria stanca, più che altro.",
		"lascia cadere l'espressione amabile e, per un momento, non ne raccoglie nessun'altra.",
		"ripone i modi da visita, e un'aria molto più schietta esce a sgranchirsi le gambe.",
	},
	["cls.rogue.quest_complete.w34.mask.021"] = {
		"Ricevere fiducia, e poi restituirla intera. È un peso curioso: non c'è cinghia che gli vada bene.",
		"Chi affida un lavoro a chi non conosce scommette su una faccia. Stavolta era la mia. Continuo a pensarci.",
	},
	["cls.rogue.quest_complete.w34.mask.022"] = {
		"La maggior parte di me è già andata via. Il resto si trattiene per educazione.",
		"È qui che posso andarmene? Mi sembrerebbe. Concedo ancora un momento di creanza.",
	},
	["cls.rogue.quest_complete.w34.mask.023"] = {
		"Troppa sicurezza. Nessun innocente parla così. La prossima volta ci metto un balbettio.",
		"Dovevo esitare, in qualche punto. La verità fa più figura se zoppica un poco.",
	},
	["cls.rogue.quest_complete.w34.mask.024"] = {
		"'Prego' e 'a disposizione': spiccioli. Li accettano dappertutto, e nessuno li morde per provarli.",
		"La cortesia è il miglior soprabito che conosca: va bene a chiunque, e di ciò che copre non si indovina la forma.",
		"Se lo dici con garbo, la gente smette di badare a che cosa hai detto. Torna utile.",
	},
	["cls.rogue.quest_complete.w34.mask.025"] = {
		"Ho l'aria colpevole? Mi viene sempre, quando ho fatto esattamente quello che avevo detto.",
		"È vero dalla prima all'ultima parola, e mi esce lo stesso col tono di una scusa.",
	},
	["cls.rogue.quest_complete.w34.mask.026"] = {
		"Davanti al sospetto so come mettermi. Con la fiducia non trovo mai la distanza giusta.",
		"Finché si dubita di me, sto benissimo. Se mi credono, comincio ad agitarmi.",
		"Perché è più facile farsi sorvegliare che farsi credere? Vorrei sapere a chi chiederlo.",
	},
	["cls.rogue.quest_complete.w34.mask.027"] = {
		"C'è una parte di me che vuole sentirsi dire 'bel lavoro'. Le farò un discorsetto.",
		"Aspettare complimenti, io? Sto solo qui.",
		"I complimenti mi mettono solo in imbarazzo. Non che all'imbarazzo io abbia mai detto di no.",
	},
	["cls.rogue.quest_complete.w34.mask.028"] = {
		"Voce ferma, mento fermo. A tradirmi è stato il piede sinistro.",
		"Avevo tutto sotto controllo fino alle ginocchia. Sul resto devo lavorarci.",
	},
	["cls.rogue.quest_complete.w34.mask.029"] = {
		"Un viso che non lascia trapelare nulla non offre nemmeno nulla a cui affezionarsi. A volte ci penso.",
		"A far credere che va tutto bene ho preso tanta mano che dimentico di controllare se è vero.",
		"Se mettessi giù per un attimo le buone maniere, qualcuno saprebbe chi c'è qui? Io lo saprei?",
	},
	["cls.rogue.quest_complete.w34.mask.030"] = {
		"Speriamo non si veda che mi è piaciuto.",
		"Pensieri tetri, ci vogliono pensieri tetri. Chi si diverte così tanto non lo ingaggia nessuno.",
		"Farlo mi è piaciuto. Lo ammetto con me, e con nessun altro.",
	},
	["cls.rogue.quest_complete.w34.mask.031"] = {
		"È consegnato. Posso smettere di recitare la calma, e magari provare ad averla.",
		"La mascella è ancora serrata sull'ultima parola gentile. È finita, mascella. Molla.",
	},
	["cls.rogue.quest_complete.w34.mask.032"] = {
		"Questa è la mia faccia solenne. Di cerimonia non ho portato altro.",
		"Qui ci vorrebbe una tromba. La tromba non la faccio.",
		"Avevo in programma una pausa dignitosa. Era questa.",
	},
	["cls.rogue.quest_complete.w34.mask.033"] = {
		"Finito, e con le buone maniere addosso. Mi stanno strette.",
		"È da quando ho messo piede qui che mi comporto bene. Posso sedermi, adesso?",
	},
	["cls.rogue.quest_complete.w34.mask.034"] = {
		"Questa sarebbe la mia modestia. Meglio di così non viene.",
		"Una cosa da nulla. Si dice così, no? È stata una gran cosa.",
	},
	["cls.rogue.quest_complete.w34.mask.035"] = {
		"Una faccia onesta ce l'ho. Dev'essere nell'altra borsa.",
		"Sì, quando dico la verità ho questa faccia. Lo so. Me l'hanno già fatto notare.",
		"Sono gli occhi, vero? Non fateci caso. È tutto in perfetta regola.",
	},
	["cls.rogue.quest_complete.w34.mask.036"] = {
		"Sarei già altrove, ma ad andarsene subito si dà nell'occhio.",
		"Dopo, quanto si resta? C'è una regola? Io direi più o meno così.",
		"Sembro di fretta? Non lo sono. È che sto in piedi così.",
	},
	["cls.rogue.quest_complete.w34.mask.037"] = {
		"Mi è stata data fiducia, ed è fatta. La cosa mi fa piacere. E un po' mi sorprende.",
		"La gente si fida di me. Vorrei sempre metterla in guardia, e poi va tutto bene.",
		"Chi lascia un lavoro a gente come me ha coraggio, o non ha scelta. In tutti e due i casi, grazie.",
	},
	["cls.rogue.quest_complete.w34.mask.038"] = {
		"Un po' di tatto lo tengo da parte per le consegne. Era tutto lì.",
		"È bastata, come cortesia? Posso rifarla, con più svolazzi.",
		"Mi ero {g:preparato|preparata} un finale garbato. Mi è sfuggito. Immaginiamocelo.",
	},
	["cls.rogue.quest_complete.w34.mask.039"] = {
		"L'espressione non inganni. Sotto sotto, sono al settimo cielo.",
		"Pare che io sembri di malumore. È gioia. Mi esce di traverso.",
		"Quel fremito era un sorriso. Uno più grande non conviene aspettarlo.",
	},
	["cls.rogue.quest_complete.w34.mask.040"] = {
		"Ho tenuto quella posa per tutto il tempo? Pazienza. È consegnato.",
		"Se ho un fare losco, la colpa è delle spalle. Il resto di me è irreprensibile.",
		"Bisogna guardare la gente negli occhi, mi dicono. Ci sto arrivando per gradi.",
	},
	["cls.rogue.quest_complete.w34.next.001"] = {
		"E adesso? Bella domanda. È l'unica che mi venga a trovare senza volere qualcosa.",
		"Niente da fare. Vediamo quanto resisto. Uno, due...",
		"E ora un pezzo di tempo senza padrone. Durerà poco.",
	},
	["cls.rogue.quest_complete.w34.next.002"] = {
		"Che si fa, adesso? Qualcosa con meno pareri dentro, spero.",
		"Il prossimo lo scelgo io. Ho un debole per le cattive idee, e va tenuto in esercizio.",
		"Qualcuno ha qualcosa di strano da propormi? Di cose sensate ho fatto il pieno.",
	},
	["cls.rogue.quest_complete.w34.next.003"] = {
		"si gira da una parte, poi dall'altra, e si gode il fatto che nessuno abbia detto quale.",
		"si avvia, si ferma e riparte in un'altra direzione, a quanto pare per il puro gusto di farlo.",
		"guarda a destra, guarda a sinistra e lascia decidere agli stivali.",
	},
	["cls.rogue.quest_complete.w34.next.004"] = {
		"{g:Libero|Libera}. È come appoggiare il piede dove doveva esserci l'ultimo gradino.",
		"Appena non mi aspetta nessuno da nessuna parte, mi metto a cercare una parte.",
		"Tutta questa libertà, e nessuno che abbia lasciato le istruzioni.",
	},
	["cls.rogue.quest_complete.w34.next.005"] = {
		"Da fare: sistemare la cinghia, sedersi, stare alla larga dai guai. Di solito me ne riescono due.",
		"Programma. Uno: niente. Due: un altro po' di uno. Tre: quello che bussa mentre sto al due.",
		"Prima mi siedo. Poi mi chiedo di chi sia il posto. E così ho già da fare.",
	},
	["cls.rogue.quest_complete.w34.next.006"] = {
		"Datemi un'ora di pace e la smonto per vedere com'è fatta.",
		"La tranquillità mi dona. Giusto il tempo di dirlo.",
		"Dicono che l'ozio sia un'arte. Non so neanche disegnare.",
	},
	["cls.rogue.quest_complete.w34.next.007"] = {
		"prende un sasso liscio da una sacca, lo gira una volta e lo rimette dentro dall'altro verso.",
		"sposta un sassolino liscio dalla tasca sinistra alla destra, quella dei lavori finiti.",
	},
	["cls.rogue.quest_complete.w34.next.008"] = {
		"I contrabbandieri dicono che un lavoro riuscito si tira dietro la sfortuna, perciò ne sbagliano subito uno minuscolo. Rovescerò qualcosa.",
		"Rimedio da contrabbandieri per un lavoro andato bene: un disastro piccolissimo, subito, prima che la sorte ne scelga uno grande.",
	},
	["cls.rogue.quest_complete.w34.next.009"] = {
		"E adesso veniamo all'altra faccenda. Quella di cui nessuno mi ha chiesto niente.",
		"Nessuno mi ha detto di lasciar perdere il resto. Ho controllato.",
		"Il lavoro è finito. Le mie domande non erano comprese nel patto, quindi restano quanto vogliono.",
	},
	["cls.rogue.quest_complete.w34.next.010"] = {
		"Prima o poi mi chiederanno cosa farei se nessuno avesse bisogno di niente. Dovrei prepararmi una risposta. Con una barca dentro.",
		"E se al mondo nessuno avesse più bisogno di niente? Mi agiterei. Poi scaverei una buca, così qualcuno la vorrebbe riempita.",
	},
	["cls.rogue.quest_complete.w34.next.011"] = {
		"resta immobile un momento, come una scala da cui è appena sceso l'ultimo.",
		"perde di colpo ogni interesse per la faccenda, come un bambino davanti a una scatola vuota.",
		"ha già la testa altrove. Il resto deve ancora partire.",
	},
	["cls.rogue.quest_complete.w34.next.012"] = {
		"Potrei fermarmi un po'. Lo dico come certa gente dice che potrebbe imparare il liuto.",
		"Riposare sarebbe saggio. Come quasi tutto quello che non faccio.",
		"Dentro di me abita una creatura pigra, piena di ottime idee. Una volta o l'altra la lascio parlare.",
	},
	["cls.rogue.quest_complete.w34.next.013"] = {
		"Volevo riposarmi. Poi mi sono {g:ricordato|ricordata} come sono {g:fatto|fatta}.",
		"Riposo? Ci ho provato. Alle dita sono venute delle idee.",
		"Mi riposo appena capita qualcosa di noioso.",
	},
	["cls.rogue.quest_complete.w34.next.014"] = {
		"Le cose che finisco vanno avanti senza di me. Ogni tanto me le immagino cresciute, a cacciarsi nei guai.",
		"Come andrà a finire, nessuno è tenuto a dirmelo. Me lo chiederò lo stesso, nei momenti più strani, pensando ad altro.",
		"Spero che finisca bene, questa storia di cui ho visto solo l'inizio.",
	},
	["cls.rogue.quest_complete.w34.next.015"] = {
		"Allora vado. No, non di là. Di là so già come finisce.",
		"Da che parte? Da quella che conosco meno.",
		"Vado dove il buon senso non andrebbe. Ci si sbaglia spesso, ma non ci si annoia mai.",
	},
	["cls.rogue.quest_complete.w34.next.016"] = {
		"azzarda un saltello, dopo aver controllato con cura chi ci sia nei paraggi.",
		"si dà una pacca sulla spalla, così svelta che potrebbe sembrare un gesto per togliere la polvere.",
	},
	["cls.rogue.quest_complete.w34.next.017"] = {
		"Un piccolo premio dopo ogni lavoro, questa è la regola. Stavolta sarà non rispondere a nessuno per un po'.",
		"La mia usanza: una sciocchezza per ogni cosa sensata. Così la bilancia non si monta la testa.",
		"Dopo un lavoro che voleva qualcun altro, faccio una cosa che voglio soltanto io. Non serve che sia grande.",
	},
	["cls.rogue.quest_complete.w34.next.018"] = {
		"Il prossimo lavoro è già là fuori, e fa camminare qualcuno avanti e indietro.",
		"Forse in questo momento qualcuno prova la frase con cui chiedermi un favore. Spero che ci lasci dentro la parte imbarazzante.",
	},
	["cls.rogue.quest_complete.w34.next.019"] = {
		"Ci sono altre preoccupazioni in giro? Sono di umore generoso, e non dura.",
		"La mia gentilezza resta aperta ancora un po'. Poi torno a essere una persona difficile.",
		"Mi resta in corpo un favore. Chi fa prima?",
	},
	["cls.rogue.quest_complete.w34.next.020"] = {
		"Stavo quasi per affezionarmi. È ora di muoversi.",
		"A star troppo vicino a una buona azione, quella comincia a presentarti gente.",
		"Altri due lavori così e mi ritrovo con una buona fama, un soprannome e il tavolo fisso.",
	},
	["cls.rogue.quest_complete.w34.next.021"] = {
		"resta senza niente da fare per tre passi scarsi, poi qualcosa attira la sua attenzione.",
		"ha appena finito, e già studia la prima cosa chiusa che trova con lo sguardo.",
	},
	["cls.rogue.quest_complete.w34.next.022"] = {
		"Qualunque cosa sia, la risposta è no. Di che si tratta?",
		"Sto solo ascoltando. Ascoltare non vuol dire accettare. Questa l'ho già detta, vero?",
		"Sono a riposo. I guai li sento benissimo anche da qui.",
	},
	["cls.rogue.quest_complete.w34.next.023"] = {
		"La prossima volta faccio due domande prima di dire di sì. Una, almeno. Male che vada, farò una faccia pensosa.",
		"La prossima volta ascolto fino alla fine. È alla fine che nascondono la parte in salita.",
		"In futuro dirò che devo pensarci su. Non sarà vero, ma è questione di dignità.",
	},
	["cls.rogue.quest_complete.w34.next.024"] = {
		"Prima o poi farò qualcosa per me. È che non si presenta mai come urgente.",
		"Gli affari miei possono aspettare. Ormai ci hanno fatto il callo.",
		"Io? Nella mia lista sto in fondo, accanto alla macchia d'inchiostro.",
	},
	["cls.rogue.quest_complete.w34.next.025"] = {
		"apre un foglietto, cancella qualcosa con vero piacere e lo ripiega più piccolo di prima.",
		"tira una riga su una parola in un foglietto sgualcito, poi guarda quella sotto con meno entusiasmo.",
		"consulta un appunto piegato in quattro, cancella una voce e ne aggiunge due.",
	},
	["cls.rogue.quest_complete.w34.next.026"] = {
		"Vorrei sapere cosa c'è laggiù. Non so cosa c'è laggiù. Il piano è tutto qui.",
		"Una meta non mi è mai servita. Mi basta una direzione con qualcosa di strano in fondo.",
	},
	["cls.rogue.quest_complete.w34.next.027"] = {
		"allenta una cinghia di un buco, e con questo la bottega è chiusa.",
		"prende una posa più sciolta, da bottegaio che ha finalmente messo le imposte.",
	},
	["cls.rogue.quest_complete.w34.next.028"] = {
		"si ritrova con le mani vuote e le guarda come due ospiti arrivati in anticipo.",
		"si rimbocca una manica, non trova più niente per cui valga la pena e la srotola.",
	},
	["cls.rogue.quest_complete.w34.next.029"] = {
		"batte due volte un tacco contro l'altro. Può essere una superstizione. Può essere un sassolino.",
		"fa un giro completo su un tallone, svelto, e il lavoro resta fuori dal cerchio.",
	},
	["cls.rogue.quest_complete.w34.next.030"] = {
		"Chiedete a un umano cosa viene dopo: avrete un piano, una preghiera e una scusa. Io ne ho due su tre.",
		"Gli umani hanno sempre qualcosa da ricostruire. Io vado in giro a trovare i mattoni che ballano.",
	},
	["cls.rogue.quest_complete.w34.next.031"] = {
		"Mostrate a un nano una galleria finita, e si parlerà già della prossima. Io non faccio eccezione.",
		"Un nano tra un lavoro e l'altro è solo un minatore in cerca di una parete da infastidire.",
	},
	["cls.rogue.quest_complete.w34.next.032"] = {
		"è la quiete in persona, se non fosse per le lunghe orecchie: una si è già voltata verso quello che verrà.",
		"lascia che le lunghe orecchie si abbassino a poco a poco, man mano che la faccenda si posa.",
	},
	["cls.rogue.quest_complete.w34.next.033"] = {
		"Da un orco ci si aspetta che finisca le cose con un gran baccano. Io le finisco. Dovrà bastare.",
		"Per questo niente ruggito. Sono {g:un orco|un'orchessa}, non un corno da segnale.",
	},
	["cls.rogue.quest_complete.w34.next.034"] = {
		"I troll raccontano di uno spirito che ti siede sulla spalla e chiede cosa c'è laggiù. Il mio sta già indicando.",
		"C'è un detto dei troll: a ogni cosa finita resta fuori la coda. Vorrei vedere a cosa è attaccata, questa.",
	},
	["cls.rogue.quest_complete.w34.next.035"] = {
		"Il mio lungo riposo l'ho già fatto. Non mi è piaciuto. Che altro c'è da fare?",
		"A morire si libera un sacco di tempo. Accetto suggerimenti.",
		"Io e la tomba avevamo progetti diversi.",
	},
	["cls.rogue.quest_complete.w34.price.001"] = {
		"Un lavoro costa quello che avresti fatto al suo posto. Io mi sarei {g:seduto|seduta}, e a una bella seduta do un gran valore.",
		"A cosa ho rinunciato per questo? A un po' d'ozio in ottimo stato, quasi mai usato.",
		"Con la stessa fatica avrei potuto non fare un bel niente, e farlo a regola d'arte.",
	},
	["cls.rogue.quest_complete.w34.price.002"] = {
		"Qualunque cosa valesse, da me ha avuto la cifra intera.",
		"Con la paga o senza, il lavoro lo faccio come si deve. Cambia solo quanto sospiro.",
		"Se c'è un compenso, bene. Se non c'è, andava scritto in caratteri più grandi.",
	},
	["cls.rogue.quest_complete.w34.price.003"] = {
		"fa un conto a occhi socchiusi, si acciglia davanti al risultato, e lo rifà da capo a proprio vantaggio.",
		"mormora una cifra, la dimezza, fa una smorfia di dolore, e ne rimette su un terzo.",
		"muove le labbra su qualche calcolo privato e arriva, a giudicare dalle sopracciglia, a una delusione.",
	},
	["cls.rogue.quest_complete.w34.price.004"] = {
		"I sensali dicono giusto il prezzo che lascia tutti un po' scontenti. Io posso rispondere per una parte sola: un po' scontenta.",
		"È stato uno scambio equo? Mi servirebbero una bilancia, un testimone onesto, e il coraggio di guardare l'ago.",
	},
	["cls.rogue.quest_complete.w34.price.005"] = {
		"Spese sostenute: pazienza, più che altro. Dicono che ricresca.",
		"Consumati in questo lavoro: un buon umore, due idee e quasi tutto un piano sensato.",
		"In dettaglio: fatica, fatica, varie, fatica.",
	},
	["cls.rogue.quest_complete.w34.price.006"] = {
		"Chi lavora gratis fa nascere sospetti. Verrebbero anche a me.",
		"Gratis non esiste. Qualcuno paga sempre, e se tocca a me gradirei un preavviso.",
		"Il lavoro non pagato ha un pregio: sul conto non si lamenta nessuno.",
	},
	["cls.rogue.quest_complete.w34.price.007"] = {
		"Le mie tariffe sono trattabili, ma solo in salita.",
		"Con chi è gentile chiedo meno. Con chi dice «urgente» mi rifaccio.",
		"Un prezzo fisso non ce l'ho. Ho lo sguardo fisso, e in genere basta a regolarsi.",
	},
	["cls.rogue.quest_complete.w34.price.008"] = {
		"guarda il lavoro finito strizzando gli occhi, come se da qualche parte ci fosse il prezzo, scritto col gesso e piccolissimo.",
		"arretra di mezzo passo, come si fa al mercato prima di sparare un'offerta offensiva.",
	},
	["cls.rogue.quest_complete.w34.price.009"] = {
		"Qualcuno ci teneva abbastanza da chiederlo. Chiedere costa caro. Io me lo scordo, perché lo faccio così di rado.",
		"La cifra vera sarebbe quanto vale per chi ne aveva bisogno, ed è l'unico numero che non mi faranno mai vedere.",
	},
	["cls.rogue.quest_complete.w34.price.010"] = {
		"Dovevo chiedere di più. Lo penso dopo ogni lavoro, e qualcosa vorrà dire: sui lavori, o su di me.",
		"Avrei sparato una cifra più alta, se a qualcuno fosse interessato il mio parere.",
	},
	["cls.rogue.quest_complete.w34.price.011"] = {
		"Il guaio di un lavoro ben fatto è che se ne ricordano, con affetto, quando ne spunta uno peggiore.",
		"Se lo fai male si arrabbiano, se lo fai bene ne hanno subito un altro. La dose giusta di bravura non l'ho ancora trovata.",
		"Essere affidabili è una rovina. La voce corre.",
	},
	["cls.rogue.quest_complete.w34.price.012"] = {
		"A contare la fatica è caro, a contare il risultato è un affare. Io voto per la fatica.",
		"C'è quanto mi è costato e quanto sembra che mi sia costato. Per la paga, mi baserei sul secondo.",
		"Se ne faccia una stima onesta. Poi si aggiunga che le mie opinioni me le sono tenute.",
	},
	["cls.rogue.quest_complete.w34.price.013"] = {
		"Il vero costo di un lavoro si presenta dopo, come un ospite coi bagagli, proprio quando mi siedo.",
		"Il peso di un lavoro, finché dura, non lo sento. Aspetta che l'abbia posato, e allora viene a fare le presentazioni.",
	},
	["cls.rogue.quest_complete.w34.price.014"] = {
		"si passa una mano sul mento come un mercante davanti a un tappeto sospetto, e decide una cifra che nessuno aveva chiesto.",
		"batte due colpi sulla prima cosa solida che trova, come un banditore d'asta con un solo offerente e poca pazienza.",
	},
	["cls.rogue.quest_complete.w34.price.015"] = {
		"Chi dice «per favore» ha diritto a uno sconto. Non lo reclama quasi mai nessuno.",
		"Con i complimenti il mio prezzo scende. Con quelli sinceri scende anche di più.",
	},
	["cls.rogue.quest_complete.w34.price.016"] = {
		"Metto un prezzo al lavoro perché nessuno lo scambi per dedizione. Poi ci metto la dedizione, e rovino tutto.",
		"Per una semplice faccenda di soldi, ci ho messo una cura sospetta. Devo tenermi d'occhio.",
		"Dico che lo faccio per i soldi. È una bella frase: evita che qualcuno guardi più a fondo, me {g:compreso|compresa}.",
	},
	["cls.rogue.quest_complete.w34.price.017"] = {
		"La gratitudine è una moneta bellissima. Provateci voi, a comprarci una candela.",
		"Anche le belle parole sono gradite. Pesano poco, e nessuno mi chiede dove le ho prese.",
		"Un grazie in tasca non tintinna.",
	},
	["cls.rogue.quest_complete.w34.price.018"] = {
		"Gli usurai dicono che un favore lasciato lì matura interessi. Non dicono mai a vantaggio di chi.",
		"Un favore da riscuotere mi fa camminare a testa alta, uno da rendere mi fa voltare a ogni passo. Per un po', né l'uno né l'altro.",
	},
	["cls.rogue.quest_complete.w34.price.019"] = {
		"Ho provato a contrattare con me. Osso duro: non ho mollato neanche un soldo.",
		"Mi sono {g:chiesto|chiesta} un aumento, e mi sono {g:risposto|risposta} di ripassare.",
		"Detto tra me e me, me lo sono fatto a prezzo di costo.",
	},
	["cls.rogue.quest_complete.w34.price.020"] = {
		"tende i due palmi come i piatti di una bilancia, ne lascia scendere uno, e alza le spalle davanti al risultato.",
		"pesa il lavoro su una bilancia che non c'è, aggiunge un nonnulla al piatto più leggero, e la lascia così.",
	},
	["cls.rogue.quest_complete.w34.price.021"] = {
		"Fare una cosa si paga una volta. Lasciarla a metà si paga come l'affitto: torna sempre a bussare.",
		"Se l'avessi lasciata perdere, ci avrei rimuginato. Alla fine costava meno farla.",
	},
	["cls.rogue.quest_complete.w34.price.022"] = {
		"Ne valeva la pena? Chiedetemelo quando mi sarò {g:seduto|seduta}.",
		"Se ne è valsa la pena lo saprò dire quando avrò dimenticato la parte di mezzo.",
		"Ne valeva la pena. Forse. Sentiamo che ne dicono le ginocchia.",
	},
	["cls.rogue.quest_complete.w34.price.023"] = {
		"Pagherei per sapere se è servito a qualcosa. Non molto: una moneta di rame, e prima vorrei vedere la risposta.",
		"A che serviva, poi? È una domanda che non metto mai in conto, e infatti nessuno la salda.",
		"Dietro questo lavoro c'è un perché. Darei metà di quel che vale, per dargli un'occhiata.",
	},
	["cls.rogue.quest_complete.w34.price.024"] = {
		"Ogni lavoro ripaga in qualche modo. Mal che vada, questo ha il merito di essere finito.",
		"La parte migliore del salario è l'istante in cui smette di essere un problema mio. Dura poco, però è puntualissima.",
	},
	["cls.rogue.quest_complete.w34.price.025"] = {
		"Sono un affare, io.",
		"Qualcuno ci ha guadagnato, e ho il brutto presentimento di non essere io.",
		"A questo prezzo sono {g:regalato|regalata}. Che non si sappia in giro.",
	},
	["cls.rogue.quest_complete.w34.price.026"] = {
		"ha la faccia tirata del mercante a cui è appena venuta in mente, troppo tardi, una cifra più alta.",
		"fa una smorfia davanti a un totale tutto suo, poi si raddrizza e lo porta con dignità.",
	},
	["cls.rogue.quest_complete.w34.price.027"] = {
		"comincia a dire un prezzo, si ferma, e ne comincia uno più alto.",
		"prova un'espressione modesta, di quelle che fanno salire la tariffa, e la tiene quel tanto che basta perché si noti.",
	},
	["cls.rogue.quest_complete.w34.price.028"] = {
		"I lavori piccoli li curo come quelli grandi. Finirò sul lastrico.",
		"Lavori scadenti non ne faccio. Ne faccio di buoni a poco prezzo, che è peggio.",
	},
	["cls.rogue.quest_complete.w34.price.029"] = {
		"Un giorno vorrei essere io a chiedere. Indico una cosa, dico una somma, e vado a sedermi al fresco.",
		"Chissà quanto darei a qualcuno per fare i lavori al posto mio. Meno di quanto accetterei io, temo: ecco come si diventa padroni.",
		"Se mai ingaggerò qualcuno, gli dirò tutto. Ma proprio tutto. Scapperà prima che io arrivi al compenso.",
	},
	["cls.rogue.quest_complete.w34.price.030"] = {
		"si guarda intorno in cerca di uno scrivano, un timbro, una ricevuta, una prova qualsiasi che il lavoro lasci traccia sulla carta.",
		"si inumidisce il pollice e sfoglia un libro dei conti che non c'è, fino a una pagina che sembra di suo gradimento.",
	},
	["cls.rogue.quest_complete.w34.price.031"] = {
		"Sulla carta ci ho rimesso. Per fortuna di carta non ne tengo.",
		"Guadagno è una parola grossa. Diciamo che l'argomento continua a interessarmi.",
	},
	["cls.rogue.quest_complete.w34.price.032"] = {
		"si esamina la suola di uno stivale, poi dell'altro, e borbotta qualcosa sulle spese.",
		"tasta un punto consumato dell'equipaggiamento con la faccia di chi aggiunge una voce al conto.",
	},
	["cls.rogue.quest_complete.w34.price.033"] = {
		"Il lavoro consuma come i piedi consumano un gradino: nel mezzo, dove non guarda nessuno finché non è incavato.",
		"Ogni lavoro mi porta via un truciolo, troppo sottile per accorgersene. Vorrei vederne il mucchio, un giorno. O forse no.",
	},
	["cls.rogue.quest_complete.w34.price.034"] = {
		"Che lo faccia bene o male, chiedo lo stesso. È un sistema pessimo.",
		"A farlo per bene ci si mette di più. È un errore in cui continuo a ricadere.",
		"La cura non la metto in conto. È lì che sbaglio.",
	},
	["cls.rogue.quest_complete.w34.price.035"] = {
		"Se non valeva niente, allora ho appena fatto un sacco di niente, e con grande cura.",
		"Magari vale una fortuna, magari vale un bottone. Per un bel bottone avrei fatto lo stesso.",
	},
	["cls.rogue.quest_complete.w34.price.036"] = {
		"Accetto mance, consigli e scuse, in quest'ordine.",
		"Pagare il giusto è tradizione. Pagare di più è signorilità.",
	},
	["cls.rogue.quest_complete.w34.price.037"] = {
		"rigira una mano, prima il palmo e poi il dorso, come se il costo del lavoro fosse scritto da una delle due parti.",
		"resta immobile un istante, con l'aria di richiudere un cassetto pieno di conti da pagare.",
	},
	["cls.rogue.quest_complete.w34.price.038"] = {
		"Una lode oltre alla paga la prendo volentieri. Una lode al posto della paga, e mi devo sedere.",
		"Dicono che un lavoro ben fatto sia già una ricompensa. Lo dice sempre chi tiene la borsa.",
	},
	["cls.rogue.quest_complete.w34.price.039"] = {
		"Chi decide quanto vale una commissione non ne ha mai fatta una. Comincerei col dargliene una piccola, in salita.",
		"Deve esserci una tabella, chissà dove: tanto per una lettera, tanto per un ratto, tanto per tacere dell'una e dell'altro.",
	},
	["cls.rogue.quest_complete.w34.reason.001"] = {
		"Le richieste troppo ben scritte mi insospettiscono. Con un errore d'ortografia, invece, il mio sì è già a metà strada.",
		"Mi fido di chi chiede male. Vuol dire che non ha fatto le prove.",
		"Una richiesta senza una parola fuori posto è alla terza stesura. Io vorrei leggere le prime due.",
	},
	["cls.rogue.quest_complete.w34.reason.002"] = {
		"Perché ho accettato, in ordine: abitudine, curiosità, niente di meglio da fare. A raccontarla, partirò dalla seconda.",
		"Avevo tre ragioni per dire di sì. La migliore l'ho trovata dopo.",
		"La ragione che avevo e quella che ho dato non si sono mai incontrate, e dire che sarebbero andate d'accordo.",
	},
	["cls.rogue.quest_complete.w34.reason.003"] = {
		"Ho detto di sì prima di sentire la fine. È un difetto, e me lo tengo.",
		"Ogni tanto il mio sì parte da solo. A me non resta che corrergli dietro e fare il lavoro.",
		"'Sì' è una parola minuscola, per i guai in cui mi caccia.",
	},
	["cls.rogue.quest_complete.w34.reason.004"] = {
		"Rendersi utili è un prurito bizzarro: lo gratti, e si sposta.",
		"Utile. Continuo a provarmi questa parola, e ogni volta mi va quasi bene.",
		"Che a servire a qualcosa ci si prenda gusto, nessuno te lo dice prima.",
	},
	["cls.rogue.quest_complete.w34.reason.005"] = {
		"C'era una domanda da fare prima di cominciare. So anche quale: quella che ho visto e aggirato.",
		"A cosa servisse, non l'ho chiesto. E mi sono {g:accorto|accorta} che non lo chiedevo, il che è peggio.",
	},
	["cls.rogue.quest_complete.w34.reason.006"] = {
		"si avvia, si ferma e dà un'ultima occhiata alla faccenda chiusa, come si controlla che una candela sia spenta.",
		"guarda se in tutta la storia sia rimasta una brace accesa. Fredda, a quanto pare.",
	},
	["cls.rogue.quest_complete.w34.reason.007"] = {
		"tace, alle prese con qualche piccola domanda rimasta in giro, come la lingua che torna sempre sul dente scheggiato.",
		"aggrotta la fronte guardando il vuoto: un conto, in questa faccenda, non torna.",
	},
	["cls.rogue.quest_complete.w34.reason.008"] = {
		"È finita, e di cosa si trattasse davvero non lo so. Mi roderà.",
		"Rinuncerei a una fetta del guadagno, se c'è, per sentire il resto della storia.",
		"Tutto sistemato, tranne la parte che vorrei sapere.",
	},
	["cls.rogue.quest_complete.w34.reason.009"] = {
		"Ogni incarico ti mostra l'angolo di una cosa più grande, e poi qualcuno tira la tenda.",
		"A me è toccato il capitolo di mezzo. Il primo chi ce l'ha? E l'ultimo, chi lo sta scrivendo?",
		"Quello che so di questa storia sta su un'unghia. Per quello che sospetto ci vorrebbe una parete.",
	},
	["cls.rogue.quest_complete.w34.reason.010"] = {
		"Non cercateci motivi nobili. Mi annoiavo, e questa era la cosa più vicina che non fosse un muro.",
		"Perché l'ho fatto? L'alternativa era guardarmi gli stivali.",
		"I miei motivi? Piccoli, annoiati e non proprio lindi.",
	},
	["cls.rogue.quest_complete.w34.reason.011"] = {
		"Dopo ogni lavoro passo a vedere come sta la coscienza. È lì seduta, a braccia conserte, ma per ora tace.",
		"La coscienza non ha obiezioni. Ha un'osservazione, e se la tiene per dopo.",
		"Nessuna lamentela dalla coscienza, finora. Di solito aspetta che mi metta {g:comodo|comoda}.",
	},
	["cls.rogue.quest_complete.w34.reason.012"] = {
		"Se salta fuori che ho aiutato la parte sbagliata, vorrei saperlo presto, e da qualcuno che non ci provi gusto.",
		"Metti che io sia {g:stato|stata} un ottimo attrezzo per una pessima idea. Vorrei saperlo. Credo che vorrei saperlo.",
		"Mi peserebbe scoprire di aver fatto la parte intelligente di una cosa crudele.",
	},
	["cls.rogue.quest_complete.w34.reason.013"] = {
		"Questa mi è andata giù liscia. Stupisce anche me.",
		"Mi è piaciuto farlo. Ecco, l'ho detto.",
		"Per ora nessun rimpianto. Ripasso più tardi, magari sono solo in ritardo.",
	},
	["cls.rogue.quest_complete.w34.reason.014"] = {
		"Forse adesso qualcuno si preoccupa un po' meno. Non lo vedrò mai, e scopro che mi sarebbe piaciuto.",
		"Magari a qualcuno importava davvero. Mi sorprendo a sperarlo, e controllo che non si sia visto.",
		"Chissà, forse due spalle si sono appena abbassate di un dito. Mi piace pensare che ne avessero bisogno.",
	},
	["cls.rogue.quest_complete.w34.reason.015"] = {
		"batte due dita sulla cintura, un colpo per l'inizio e uno per la fine.",
		"preme il pollice sulla fibbia della cintura: un piccolo punto fermo che nessun altro saprebbe leggere.",
	},
	["cls.rogue.quest_complete.w34.reason.016"] = {
		"Un nodo al cordino anche per questo. Il cordino parla soltanto con me.",
		"Per ogni lavoro chiuso faccio un nodo, e non spiego mai cosa siano, quei nodi. Almeno un segreto innocuo ci vuole.",
	},
	["cls.rogue.quest_complete.w34.reason.017"] = {
		"Un momento solo. Ripeto il nome del lavoro una volta, tra me, e poi può andarsene.",
		"Aspettate. Prima di brontolare per il prossimo lavoro, saluto questo.",
		"Silenzio. Mi sto godendo la parola 'finito'.",
	},
	["cls.rogue.quest_complete.w34.reason.018"] = {
		"Potevo dire di no. A lavoro finito, quel no mi piace tirarlo fuori e guardarlo.",
		"In un sì, la parte migliore è il no che avrei potuto dire.",
		"Non mi ha {g:obbligato|obbligata} nessuno. È una frase corta, e la difenderei parola per parola.",
	},
	["cls.rogue.quest_complete.w34.reason.019"] = {
		"Dopo tanti anni non mi chiedo più se sono una brava persona. Mi chiedo se tratto la gente con riguardo: si controlla meglio.",
		"Con tutti gli anni di incarichi altrui che ho addosso, il mondo potrei disegnarlo dalle sue preoccupazioni. Una mappa affollata.",
	},
	["cls.rogue.quest_complete.w34.reason.020"] = {
		"Un pezzetto di quel lavoro l'ho fatto in modo splendido. Quale, non lo saprà nessuno. Quasi mi dispiace.",
		"Novanta parti di fatica e una di cui mi vanterei, se vantarsi non nuocesse alla salute.",
		"C'è un passaggio che rifarei daccapo, piano, solo per guardarmi.",
	},
	["cls.rogue.quest_complete.w34.reason.021"] = {
		"Chiedetemelo con garbo e lo faccio. Chiedetemelo con aria di mistero e lo faccio di corsa.",
		"Con un 'sarà una sciocchezza' mi si ingaggia sempre.",
		"Ditemi di non ficcarci il naso. Poi fatevi da parte.",
	},
	["cls.rogue.quest_complete.w34.reason.022"] = {
		"Mi sono {g:detto|detta} che lo facevo per la paga. Come pubblico, non sono molto esigente.",
		"Per la cronaca, l'ho fatto per guadagno. Tutto il resto non lo metto per iscritto.",
	},
	["cls.rogue.quest_complete.w34.reason.023"] = {
		"ha un'espressione soddisfatta, se ne accorge e la ripone come una cosa presa in prestito.",
		"si lascia scappare una risata breve e allegra, e cerca intorno chi è stato.",
		"fa tre passi quasi saltellando, e al quarto si è già {g:ricomposto|ricomposta}.",
	},
	["cls.rogue.quest_complete.w34.reason.024"] = {
		"Qualcuno doveva pur farlo. Lo so, lo so: con questa frase mi si frega sempre.",
		"Avranno guardato tutti da un'altra parte, immagino. Io ci ho messo troppo.",
	},
	["cls.rogue.quest_complete.w34.reason.025"] = {
		"Una soddisfazione piccola e tonda, come un bottone. Di quale cappotto, non saprei.",
		"A quanto pare sono {g:contento|contenta}. La cosa è entrata senza bussare, e non so dove farla sedere.",
		"Sarebbe questa, la contentezza? La facevo più pesante. Rischio di farla cadere.",
	},
	["cls.rogue.quest_complete.w34.reason.026"] = {
		"L'ho fatto bene. Se abbia fatto bene è la domanda più lunga, e ha gambe migliori delle mie.",
		"Fatto bene e fatto a ragione non sono nemmeno cugini. Si conoscono appena di vista.",
		"Il lavoro regge. Su chi l'ha fatto sto ancora indagando.",
	},
	["cls.rogue.quest_complete.w34.reason.027"] = {
		"Se era una buona azione, poteva anche presentarsi.",
		"Segnatela come gentilezza, se c'è posto sulla pagina. Io passavo soltanto.",
		"Una buona azione? Attenti alle maniche. Quelle macchiano.",
	},
	["cls.rogue.quest_complete.w34.reason.028"] = {
		"Perché proprio io? Me lo domando ogni volta e non lo chiedo mai: metti che fossi soltanto a portata di mano.",
		"Qualcosa in me deve ispirare fiducia. Bisognerà che me ne occupi.",
	},
	["cls.rogue.quest_complete.w34.reason.029"] = {
		"si strofina il palmo col pollice, anche se non c'è niente da mandare via.",
		"sposta il peso da un piede all'altro, e intanto dà ascolto a due pareri contrari.",
		"mastica un pensiero per un po' e, a giudicare dalla faccia, dev'essere tutto nervi.",
	},
	["cls.rogue.quest_complete.w34.reason.030"] = {
		"Dell'incarico m'importava poco. M'importava del nodo che aveva dentro.",
		"Non mi acchiappa mai il lavoro, mi acchiappa il dettaglio strano. Una parola di troppo, e addio programmi.",
		"C'era un particolare che strideva. Mi basta quello: uno solo, e ho già accettato.",
	},
	["cls.rogue.quest_complete.w34.reason.031"] = {
		"Ordini non ne prendo. Prendo suggerimenti, con calma e dietro compenso.",
		"Non mi ha {g:mandato|mandata} nessuno. Me l'hanno chiesto e ho accettato: in mezzo ci passa una vita intera.",
	},
	["cls.rogue.quest_complete.w34.reason.032"] = {
		"Il lavoro teneva zitto qualcosa, nella mia testa. Adesso è finito, e sento che avvicina la sedia.",
		"Finché c'è un incarico, sono soltanto l'incarico. Poi finisce, e mi ritrovo tra le mani me, con qualche piega.",
	},
	["cls.rogue.quest_complete.w34.reason.033"] = {
		"E se fossi una persona perbene? Si spiegherebbero i miei guadagni.",
		"Certi lavori mi lasciano addosso più affetto per il mondo di quanto ne avessi. È scomodo da portare in giro.",
		"C'è il rischio che stia diventando una persona su cui contare. La cosa va sorvegliata.",
	},
	["cls.rogue.quest_complete.w34.reason.034"] = {
		"ripete fra sé una parola della faccenda, muovendo appena le labbra, e non sembra crederci.",
		"ripassa a mezza voce un dettaglio del lavoro, due volte, calcando ogni volta una parola diversa.",
	},
	["cls.rogue.quest_complete.w34.reason.035"] = {
		"si raddrizza un poco, se ne accorge e torna a ingobbirsi come al solito.",
		"per un momento ha un'aria quasi rispettabile, poi si riprende.",
		"porta la soddisfazione per qualche passo come una giacca nuova, e intanto controlla come cade.",
	},
	["cls.rogue.quest_complete.w34.reason.036"] = {
		"squadra la faccenda finita come una campana che abbia suonato appena stonata.",
		"guarda tutta la storia di traverso, come si guarda un cavallo venduto a troppo poco.",
	},
	["cls.rogue.quest_complete.w34.reason.037"] = {
		"Agli umani il tempo manca sempre: chiedono in fretta e accettano in fretta. Io ho appena dimostrato la seconda parte.",
		"La vita di un umano è così corta che ogni commissione pare urgente. Ho detto di sì prima di fare il conto.",
	},
	["cls.rogue.quest_complete.w34.reason.038"] = {
		"I nani scavano per vedere cosa c'è sotto. Io pure, solo che scavo negli affari altrui.",
		"Un nano non sa lasciare chiusa una cosa chiusa. C'è chi ce l'ha con la pietra. Io ce l'ho con le storie.",
	},
	["cls.rogue.quest_complete.w34.reason.039"] = {
		"Un tempo i kaldorei avevano tempo senza fine. Adesso ogni piccola cosa che accetto ne costa un pezzo vero. E accetto lo stesso.",
		"Da quando l'Albero del Mondo ha ceduto il suo dono, ogni commissione si paga in tempo che conta. Questa non la rimpiango.",
	},
	["cls.rogue.quest_complete.w34.reason.040"] = {
		"Perché? Per vedere se si poteva. A uno gnomo non serve altro, e quasi tutti i crateri sono nati così.",
		"C'è chi chiede perché. Uno gnomo chiede perché no, e poi prende appunti su quel che succede.",
	},
	["cls.rogue.quest_complete.w34.reason.041"] = {
		"Gli gnomi hanno perso una città per un consiglio di cui si fidavano. Perciò finisco il lavoro, e poi penso a chi l'ha voluto.",
		"Prima che Gnomeregan cadesse, qualcuno si sarà tenuto una domanda scomoda. Io le mie le faccio, anche a lavoro chiuso.",
	},
	["cls.rogue.quest_complete.w34.reason.042"] = {
		"Un tempo gli orchi facevano quello che gli si ordinava, e si è visto cosa gli si ordinava. Io voglio sapere chi chiede.",
		"Di orchi che obbediscono senza una domanda il mondo ne ha visti abbastanza. Io la mia la faccio tardi, ma la faccio.",
	},
	["cls.rogue.quest_complete.w34.reason.043"] = {
		"si accovaccia sui talloni, le lunghe braccia sulle ginocchia, e da laggiù ripensa a tutta la faccenda.",
		"si gratta piano alla radice di una zanna, dove il lavoro sembra aver lasciato una briciola di pensiero.",
	},
	["cls.rogue.quest_complete.w34.reason.044"] = {
		"La piaga mi aveva tolto il no. Me lo sono ripreso, e ogni tanto dico di sì lo stesso, per sentire che suono fa.",
		"Il sì di un Reietto è sempre una scelta. Ricordo bene com'era avere a disposizione quella parola soltanto.",
	},
	["cls.rogue.quest_complete.w34.terms.001"] = {
		"Quello che era chiesto è fatto. Quello che era sottinteso si paga a parte.",
		"Mi sono {g:spinto|spinta} fin dove arrivavano le parole. Oltre, la faccenda si fa cara.",
		"Tutta la richiesta, e neanche una briciola in più. Le briciole hanno un conto loro.",
	},
	["cls.rogue.quest_complete.w34.terms.002"] = {
		"La mia prova del nove: se l'avesse fatto un estraneo, lo pagherei? A malincuore, sì.",
		"C'è il quasi, c'è il più o meno, e c'è il finito. Davanti ai primi due ho tirato dritto senza salutare.",
		"Finito vuol dire che potrebbero chiedermi di qualunque dettaglio e non dovrei cambiare discorso.",
	},
	["cls.rogue.quest_complete.w34.terms.003"] = {
		"ripassa la richiesta muovendo appena le labbra, si ferma su una parola, poi la lascia correre.",
		"ripete tra i denti quello che era stato chiesto, parola per parola, come chi controlla una corda in cerca di fili rotti.",
		"borbotta i termini dell'accordo, tutti, compresi quelli messi lì nella speranza che sfuggissero.",
	},
	["cls.rogue.quest_complete.w34.terms.004"] = {
		"Fatto come richiesto. Se era sbagliata la richiesta, quello è un altro lavoro.",
		"Ho seguito la richiesta alla lettera. Gli errori, se ce ne sono, c'erano già prima.",
		"Esattamente quello che era stato ordinato. Del gusto risponde chi ha ordinato.",
	},
	["cls.rogue.quest_complete.w34.terms.005"] = {
		"«Al momento giusto si capirà da sé.» Non conosco clausola più pericolosa.",
		"Gli accordi vaghi si pagano due volte: prima a tirare a indovinare, poi a rifare tutto nell'altro modo.",
		"Più è corta la richiesta, più ha spigoli, e io li trovo tutti con lo stinco.",
	},
	["cls.rogue.quest_complete.w34.terms.006"] = {
		"Le obiezioni si accettano fino alla fine di questa frase.",
		"Ogni reclamo verrà preso in esame. L'esame lo garantisco, il resto meno.",
		"È garantito: l'ultima volta che ho guardato, era tutto a posto.",
	},
	["cls.rogue.quest_complete.w34.terms.007"] = {
		"La prossima volta, prima di dire sì, chiedo a che serve. Mi pare di essermelo ripromesso anche prima di questa.",
		"Regola nuova: prima si pensa, poi si accetta. Ottima regola. Solo che arriva sempre a cose fatte.",
	},
	["cls.rogue.quest_complete.w34.terms.008"] = {
		"A metà dell'opera mi sono {g:promesso|promessa} un riposo, purché arrivassi in fondo. Adesso passo a riscuotere.",
		"Lavorare per me è un disastro: il riposo che mi prometto comincia sempre dopo il prossimo incarico.",
		"Metà di me ha lavorato, l'altra metà sorvegliava. E naturalmente vogliono essere pagate tutte e due.",
	},
	["cls.rogue.quest_complete.w34.terms.009"] = {
		"Avevo accettato di farlo. Di farlo con garbo, mai.",
		"L'eleganza non faceva parte dell'accordo. Ho controllato.",
	},
	["cls.rogue.quest_complete.w34.terms.010"] = {
		"traccia nell'aria una riga breve con un dito, a cancellare qualcosa che sa leggere soltanto {g:lui|lei}.",
		"preme forte il pollice contro l'altro palmo, come si preme un sigillo nella ceralacca calda.",
	},
	["cls.rogue.quest_complete.w34.terms.011"] = {
		"Di tutte le condizioni di un lavoro, l'unica che mi lega davvero è il momento in cui decido di presentarmi.",
		"Nessun inchiostro al mondo mi avrebbe {g:obbligato|obbligata}. È bastato dire «va bene». Due parolette, e guarda quanta fatica.",
		"Da quello che sta sulla carta so quasi sempre sgusciare via. È quello che ho detto a voce che tiene.",
	},
	["cls.rogue.quest_complete.w34.terms.012"] = {
		"Un patto è un patto, anche se è un pessimo affare. A rispettare quelli buoni son capaci tutti.",
		"Gli accordi li mantengo: così non devo ricordarmi quali ho tradito.",
		"Stretto e mantenuto. A un accordo non servono ricami.",
	},
	["cls.rogue.quest_complete.w34.terms.013"] = {
		"Cerco per prime le righe scritte in piccolo. È lì che chi chiede nasconde la parte imbarazzante.",
		"Ogni accordo va letto dal fondo: la verità pesa, e finisce sempre giù.",
	},
	["cls.rogue.quest_complete.w34.terms.014"] = {
		"Le domande non erano comprese, perciò le mie me le tengo. Sta diventando una bella collezione.",
		"Di domande ne avrei parecchie. Ho anche il buonsenso di non farle.",
	},
	["cls.rogue.quest_complete.w34.terms.015"] = {
		"Un favore è un debito con la cifra lasciata in bianco. Potendo scegliere, la cifra preferisco vederla.",
		"Forse qualcuno adesso è in debito con me. Forse non se n'è accorto nessuno. Mi andrebbe bene in tutti e due i casi.",
		"Se ne resta in giro un favore, che sia piccolo. Quelli grossi hanno sempre qualcuno attaccato all'altro capo.",
	},
	["cls.rogue.quest_complete.w34.terms.016"] = {
		"Per la parte mia siamo pari. Dell'altra non rispondo.",
		"Da me non c'è più niente in sospeso.",
		"La mia metà è chiusa, spazzata e sotto chiave. L'altra metà si arrangi.",
	},
	["cls.rogue.quest_complete.w34.terms.017"] = {
		"sfrega il pollice sull'indice, il gesto del mercato per dire soldi, sorprende la mano sul fatto e la rimette a posto.",
		"si liscia i vestiti sul davanti, con molta serietà, come un mercante che sta per parlare di cifre.",
		"si sporge come per aggiungere una condizione, valuta il momento, e si raddrizza senza averla aggiunta.",
	},
	["cls.rogue.quest_complete.w34.terms.018"] = {
		"I lavori si gonfiano strada facendo. Accetti di portare un bicchier d'acqua e alla fine c'è di mezzo un fiume.",
		"Il lavoro che ho accettato e quello che ho fatto sono cugini, a dir tanto. Si somigliano un po' nel mento.",
	},
	["cls.rogue.quest_complete.w34.terms.019"] = {
		"Ci vorrebbe una tassa sulla parola «solo». Solo un salto, solo un'occhiata, solo un attimo.",
		"A chi chiama un lavoro «una sciocchezza», la sciocchezza gliela farei portare in spalla.",
		"«Favorino veloce»: due parole, due bugie.",
	},
	["cls.rogue.quest_complete.w34.terms.020"] = {
		"Finché dura un lavoro, una parte di me è in prestito. Fa piacere riaverla, appena un po' ammaccata.",
		"Quando mi ingaggiano custodisco la preoccupazione di un estraneo, come un pacco da non scuotere. Ora l'ho posato, e le braccia si annoiano.",
	},
	["cls.rogue.quest_complete.w34.terms.021"] = {
		"Ho cercato qualcuno che costasse meno di me, per passargli il lavoro. Non c'era. Ci sto ancora pensando.",
		"Avrei mandato chi mi fa da aiutante, ma sono sempre io, e avevo da fare.",
		"La prossima volta ingaggio qualche fesso che lo faccia per me. Finirà che sono io, e alla stessa paga.",
	},
	["cls.rogue.quest_complete.w34.terms.022"] = {
		"Chi chiede può anche non piacermi. Basta che non cambi richiesta a metà strada.",
		"Per un lavoro pongo una sola condizione: che alla fine sia lo stesso dell'inizio.",
		"Ditemi cosa, ditemi dove, e risparmiatemi quanto sarà semplice. È così che mi si ingaggia.",
	},
	["cls.rogue.quest_complete.w34.terms.023"] = {
		"Si metta agli atti: secondo i termini accettati, da chi li aveva accettati.",
		"Chi tiene l'elenco può tirare una riga su questa voce. Bella calcata, per cortesia.",
		"Da archiviare tra le promesse mantenute.",
	},
	["cls.rogue.quest_complete.w34.terms.024"] = {
		"riesamina la faccenda a labbra strette, come un cliente difficile davanti a un banco dove la merce, per caso, è la sua.",
		"strizza gli occhi su un dettaglio del lavoro, lo trova in regola, e pare quasi {g:deluso|delusa} di non potersene lamentare.",
	},
	["cls.rogue.quest_complete.w34.terms.025"] = {
		"Appena entro in un accordo cerco da dove uscirne. Abitudine. Qui di vie ce n'erano due, e non ne ho presa nessuna.",
		"C'era una scappatoia, in questo accordo. L'ho ammirata un po', come si ammira un bel panorama, e mi sono {g:rimesso|rimessa} al lavoro.",
	},
	["cls.rogue.quest_complete.w34.terms.026"] = {
		"Un contratto serio dice con chi prendersela. Di contratti seri, finora, non me ne hanno offerti.",
		"A ogni lavoro andrebbe allegato l'elenco di ciò che si sono scordati di dire. Verrebbe più lungo del lavoro.",
		"Ecco una clausola che vorrei leggere, prima o poi: «la parte noiosa si fa da sé».",
	},
	["cls.rogue.quest_complete.w34.terms.027"] = {
		"Questo è quanto avevo promesso. Quel che so fare è un elenco più lungo, e ha un altro listino.",
		"Questo era il servizio ordinario. Ne esiste uno migliore, e costa un sorriso in più.",
		"La fatica pattuita è stata spesa tutta. Un'oncia di più, e sarebbe vanità.",
	},
	["cls.rogue.quest_complete.w34.terms.028"] = {
		"firma l'aria con un piccolo svolazzo, ci mette un puntino, e si tira indietro a studiare la calligrafia.",
		"srotola una pergamena immaginaria, ne cerca l'ultima riga, ed emette un grugnito breve e molto ufficiale.",
	},
	["cls.rogue.quest_complete.w34.terms.029"] = {
		"Tra i sensali porta male lodare un affare prima che asciughi l'inchiostro. Io inchiostro addosso non ne ho: mi arrischio a lodarlo un po'.",
		"Gli scrivani credono che un accordo senza macchie finisca male. Il mio era quasi tutto macchia, perciò avevo buone speranze.",
	},
	["cls.rogue.quest_complete.w34.terms.030"] = {
		"Chiesto, accettato, fatto. La fatica sta tutta nell'ultima parola.",
		"Prima era una richiesta, adesso è acqua passata. Quel che c'è in mezzo è affar mio.",
	},
	["cls.rogue.quest_complete.w34.terms.031"] = {
		"Anche chi ha chiesto ha corso un rischio: poteva capitargli qualcuno dall'aria affidabile.",
		"Ogni tanto mi domando se mi studiano con la cura con cui studio io loro. Spero di no, o addio ingaggi.",
		"Affidare un lavoro al primo che capita è un azzardo. Stavolta è capitato a me, ed è andata.",
	},
	["cls.rogue.quest_complete.w34.terms.032"] = {
		"Mezzo lavoro è mezza fatica e il doppio delle spiegazioni.",
		"L'ultimo pezzetto potevo anche lasciarlo lì. Poi mi sono {g:immaginato|immaginata} la discussione.",
	},
	["cls.rogue.quest_complete.w34.terms.033"] = {
		"Potevo dire di no. È una parola corta, e non costa nulla.",
		"Un giorno o l'altro provo a rifiutare. Così, per sentire che effetto mi fa in bocca.",
		"No, grazie. Visto? So dirlo. Solo con un po' di ritardo.",
	},
	["cls.rogue.quest_complete.w34.terms.034"] = {
		"Se c'era una scadenza, scelgo di credere che questo sia prima.",
		"Ci vuole il tempo che ci vuole, e guarda caso ci è voluto proprio quello.",
		"Io la chiamo puntualità. C'è chi la pensa diversamente, ma di solito arriva dopo.",
	},
	["cls.rogue.quest_complete.w34.terms.035"] = {
		"recita a mezza voce le condizioni del lavoro e segna l'ultima con un colpetto di tacco.",
		"fa un piccolo nodo a un laccio, lo tira, e lo scioglie: una promessa, stretta e poi lasciata andare.",
	},
	["cls.rogue.quest_complete.w34.terms.036"] = {
		"Un accordo sono due parti che sperano, ciascuna, che l'altra abbia letto male. Io ho letto bene. Credo.",
		"Quel che si è detto lo sanno tutti. Quel che si è capito è un altro paese, con strade tutte sue.",
	},
	["cls.rogue.quest_complete.w34.terms.037"] = {
		"Se vale come favore, vorrei che ce ne si ricordasse. Se vale come lavoro, lo si dimentichi pure, ma a tariffa piena.",
		"Lavoro o favore? Chiedo perché uno dei due tornerò a nominarlo nel momento meno comodo.",
		"Lo chiamerei favore, ma poi mi toccherebbe essere gentile.",
	},
	["cls.rogue.quest_complete.w34.terms.038"] = {
		"Centinaia di lavori, e le parole trovano sempre un modo nuovo di tacere la sola cosa che conta.",
		"Dopo tanti lavori una clausola mancante la sento arrivare, come il cuoco sente la pentola che sta per traboccare.",
	},
	["cls.rogue.quest_complete.w34.terms.039"] = {
		"Prima che qualcuno dica «e già che ci sei»: quello sarebbe un altro lavoro.",
		"Gli extra si possono fare. Si possono anche rimpiangere. Conviene chiedere prima quanto costano.",
		"Questa pratica è chiusa. Si bussi alla prossima.",
	},
	["cls.rogue.quest_complete.w34.terms.040"] = {
		"Non ho messo piede fuori dai bordi del lavoro. Un passo in là e una commissione diventa una causa, con lo stendardo e le levatacce.",
		"Che me ne importasse non era nei patti. Eppure un po' me ne è importato: è entrato dagli angoli, come l'umidità.",
	},
	["cls.rogue.quest_complete.w34.terms.041"] = {
		"mette su la faccia grave di un notaio, non legge un bel niente ad alta voce, e toglie la faccia.",
		"alza un dito per obiettare, non trova obiezioni pronte, e con quel dito si gratta un orecchio.",
		"articola in silenzio un'ultima condizione, quando ormai è tardi per aggiungerne.",
	},
	["cls.rogue.quest_progress.w34.half.001"] = {
		"La parte che mi piaceva è già finita. Figuriamoci. Adesso tocca al resto.",
		"Un pezzo è fatto. Ovviamente era quello bello.",
	},
	["cls.rogue.quest_progress.w34.half.002"] = {
		"Questo pezzo è sistemato. Gli applausi dopo, che c'è dell'altro.",
		"Una cosa è finita, e quelle che restano mi fissano.",
		"Una parte è a posto. Manca quella che avrei rimandato volentieri.",
	},
	["cls.rogue.quest_progress.w34.half.003"] = {
		"con un dito tira una riga su qualcosa di invisibile, poi contempla tutto l'invisibile che rimane.",
		"ripiega una preoccupazione, la mette via e spiega la seguente.",
	},
	["cls.rogue.quest_progress.w34.half.004"] = {
		"È tutto. L'ho ripassato due volte in cerca della fregatura. Vuoi vedere che la fregatura sono io?",
		"Resta solo da dirlo a chi l'ha chiesto.",
		"Il lavoro intero, da cima a fondo. Che strano, non avere più un filo da tirare.",
	},
	["cls.rogue.quest_progress.w34.half.005"] = {
		"Completo, alla lettera. Se volevano più di quanto hanno detto, dovevano dire di più.",
		"L'elenco è esaurito. Un secondo elenco non lo vado a cercare.",
	},
	["cls.rogue.quest_progress.w34.half.006"] = {
		"si ferma a metà di un passo, ripercorre il lavoro da cima a fondo, lo trova finito e cambia direzione.",
		"cerca con gli occhi la prossima cosa da fare, e fatica a credere che non ci sia.",
		"chiude l'ultima faccenda e si avvia a darne notizia.",
	},
	["cls.rogue.threat.w34.hint.001"] = {
		"Sarebbe una seccatura. Più che altro per te.",
		"Prevedo qualche dispiacere. Quasi tutto dalla tua parte.",
	},
	["cls.rogue.threat.w34.hint.002"] = {
		"sgombra col piede un po' di spazio davanti a sé, come si fa con un tavolo.",
		"si fa un po' di posto col piede. Per ogni evenienza.",
	},
	["cls.rogue.threat.w34.hint.003"] = {
		"Noto le piccole cose. La gamba su cui pesi, per dirne una.",
		"Sposti il peso prima di muoverti. Grazie dell'informazione.",
		"Ti appoggi di più su una gamba. Non ti dico quale.",
	},
	["cls.rogue.threat.w34.hint.004"] = {
		"Anche la zanzara credeva di vincere. Una zanzara felicissima, per un po'.",
		"Hai mai visto una zanzara scegliere il braccio sbagliato?",
	},
	["cls.rogue.threat.w34.hint.005"] = {
		"sorride con la metà del viso che non comanda.",
		"sorride, ma gli occhi si rifiutano di partecipare.",
	},
	["cls.rogue.threat.w34.hint.006"] = {
		"Una vespa non pesa quasi niente, eppure svuota una stanza.",
		"Nessuno accarezza una vespa. Chiediti perché.",
		"Hai presente le vespe? Stesse regole.",
	},
	["cls.rogue.threat.w34.hint.007"] = {
		"Preferisci i gigli o qualcosa di più semplice? Così, per sapere.",
		"Che fiori ti piacciono? Chiedo e basta.",
	},
	["cls.rogue.threat.w34.hint.008"] = {
		"dice una parola sola, a voce bassissima, e lascia che arrivi da sé.",
		"parla così piano che ascoltare diventa una questione di prudenza.",
		"mormora una parola. Ne vale dieci.",
	},
	["cls.rogue.threat.w34.hint.009"] = {
		"Stai rimestando una pentola che non hai annusato.",
		"Piano con quel mestolo. La pentola è mia, e scotta.",
		"Mescola meno.",
	},
	["cls.rogue.threat.w34.hint.010"] = {
		"Dicono i ladri che il cane zitto è quello da sfamare. Hai qualcosa con te?",
		"Il cane che non abbaia vorrebbe dirti due parole.",
	},
	["cls.rogue.threat.w34.hint.011"] = {
		"prende le misure con gli occhi, senza fretta, come un sarto con brutte notizie.",
		"misura con lo sguardo e, a quanto pare, arrotonda per difetto.",
	},
	["cls.rogue.threat.w34.hint.012"] = {
		"Cammini sul ghiaccio sottile, e la sega ce l'ho io.",
		"Il ghiaccio sotto di te è sottile. L'ho misurato.",
		"Senti scricchiolare? È la tua parte di ghiaccio.",
	},
	["cls.rogue.threat.w34.hint.013"] = {
		"Gli incidenti sono timidi: aspettano sempre che io me ne vada.",
		"Che mondo maldestro. Le cose cadono, la gente inciampa. Io starei in guardia.",
	},
	["cls.rogue.threat.w34.hint.014"] = {
		"scuote la testa, con garbo, come si rifiuta il bis a tavola.",
		"alza un dito. Come saluto lascia a desiderare.",
		"alza un dito solo. Uno basta e avanza.",
	},
	["cls.rogue.threat.w34.hint.015"] = {
		"Io amo i finali, tu le chiacchiere. Vedi il problema?",
		"A te piace cominciare. A me riesce meglio il resto.",
		"Mi occupo di finali.",
	},
	["cls.rogue.threat.w34.hint.016"] = {
		"Piega bene quel coraggio e mettilo al sicuro. Ti servirà intero.",
		"Risparmialo, quel coraggio. Con me è sprecato.",
	},
	["cls.rogue.threat.w34.hint.017"] = {
		"fa mezzo passo di lato, e la via comoda non c'è più.",
		"si sposta di lato, quel tanto che basta per essere d'intralcio.",
	},
	["cls.rogue.threat.w34.hint.018"] = {
		"Ti vengono facilmente i lividi? Pura curiosità.",
		"Come te la cavi con le scale? In discesa, dico.",
		"Una domanda al volo: tu galleggi?",
	},
	["cls.rogue.threat.w34.hint.019"] = {
		"Ti conterei i denti, ma il numero potrebbe cambiare.",
		"Sorridi adesso, finché ci sono tutti.",
		"Bei denti. Tienili.",
	},
	["cls.rogue.threat.w34.hint.020"] = {
		"aspetta. È un'attesa insolitamente ricca di dettagli.",
		"continua a guardare con cortesia, anche quando la cortesia se n'è andata.",
		"non dice niente, e lo dice con cura.",
	},
	["cls.rogue.threat.w34.hint.021"] = {
		"I falegnami adorano chi fa come te. Ordini sicuri.",
		"Non dare lavoro al falegname.",
		"C'è un becchino che si è appena seduto. Non farlo alzare.",
	},
	["cls.rogue.threat.w34.hint.022"] = {
		"Io so sparire. Tu, purtroppo, dovresti farti portare via.",
		"Delle due persone qui presenti, solo io so sparire. Ingiusto, lo so.",
	},
	["cls.rogue.threat.w34.hint.023"] = {
		"indica un punto lontano, con premura, come si fa con chi ha perso la strada.",
		"indica la via d'uscita con tutta la grazia di chi riceve ospiti.",
	},
	["cls.rogue.threat.w34.hint.024"] = {
		"Per quelli come te ho un cassetto. Si inceppa, ma alla fine si chiude.",
		"Nel cassetto c'è ancora posto. Non farmelo aprire.",
	},
	["cls.rogue.threat.w34.hint.025"] = {
		"Il mio lato peggiore è spazioso, e tu sei già sulla soglia.",
		"Il mio lato peggiore non concede repliche.",
		"Sei a un passo dal mio lato peggiore. Occhio al gradino.",
	},
	["cls.rogue.threat.w34.hint.026"] = {
		"Direi che è un malinteso. Mentirei, ma a fin di bene.",
		"Fai che sia un malinteso. Da quelli si guarisce.",
	},
	["cls.rogue.threat.w34.hint.027"] = {
		"si toglie un granello di polvere dalla spalla e lo manda avanti come avvertimento.",
		"scaccia un granello di polvere con un colpetto. Un colpetto eloquente.",
		"si spolvera una spalla senza distogliere lo sguardo.",
	},
	["cls.rogue.threat.w34.hint.028"] = {
		"Che bella lite potrebbe venirne fuori! Comincio io?",
		"Oh, magnifico. Temevo che fossero tutti ragionevoli.",
		"Guai? Per me? Ma non dovevi.",
	},
	["cls.rogue.threat.w34.warn.001"] = {
		"C'è un modo economico di uscirne. Tra poco rincara.",
		"Andartene non ti costa niente. L'offerta scade presto.",
		"Vai. È ancora gratis.",
	},
	["cls.rogue.threat.w34.warn.002"] = {
		"La mia pazienza è arrivata allo stoppino, e tu continui a soffiarci sopra.",
		"Era una candela corta, la mia pazienza. Adesso è fumo.",
	},
	["cls.rogue.threat.w34.warn.003"] = {
		"Per favore. Te ne spetta uno solo.",
		"Ho detto per favore. Parole più morbide non ne ho.",
		"Un per favore a testa. Il tuo era quello.",
	},
	["cls.rogue.threat.w34.warn.004"] = {
		"Qualunque cosa sia, no. Se me lo chiedi due volte, rispondo col gomito.",
		"È un no. So dirlo anche senza parole.",
	},
	["cls.rogue.threat.w34.warn.005"] = {
		"Così vicino basta. Più in qua si complica tutto.",
		"Resta laggiù. Da lontano ci guadagni.",
		"Ti vedo benissimo da qui. Che resti così.",
	},
	["cls.rogue.threat.w34.warn.006"] = {
		"Qualcuno se ne pentirà, e io ho già preso altri impegni.",
		"Qualcuno se ne pentirà. Ho controllato: non tocca a me.",
	},
	["cls.rogue.threat.w34.warn.007"] = {
		"Comincia adesso con le scuse. Ci sarà da lavorarci.",
		"Io comincerei col chiedere scusa, poi si vede.",
		"Scusa è una parola corta. Provala.",
	},
	["cls.rogue.threat.w34.warn.008"] = {
		"Ti avverto per pigrizia, mica per bontà.",
		"Avvertirti mi costa meno fatica. Fammi questo favore.",
	},
	["cls.rogue.threat.w34.warn.009"] = {
		"Non farlo. Te lo chiedo con garbo, e mi manca l'esercizio.",
		"No. Posa quell'idea.",
		"Pessima idea. Lasciala lì dov'è.",
	},
	["cls.rogue.threat.w34.warn.010"] = {
		"Vattene adesso e racconterò a tutti che stavi vincendo tu.",
		"Se te ne vai, nella storia hai vinto tu.",
	},
	["cls.rogue.threat.w34.warn.011"] = {
		"Quando avrai deciso, io avrò finito.",
		"Tu ci stai pensando. Io ho smesso da un pezzo.",
		"Deciditi. Io l'ho già fatto.",
	},
	["cls.rogue.threat.w34.warn.012"] = {
		"Ora guardo altrove un momento. Quando torno a guardare, sii un problema più piccolo.",
		"Sto per chiudere gli occhi, con calma. Approfittane.",
	},
	["cls.rogue.threat.w34.warn.013"] = {
		"Mi stavo annoiando così bene. Non rovinare tutto.",
		"Ho una gran noia addosso. Non ti conviene fare da rimedio.",
		"Ti prego, non diventare interessante.",
	},
	["cls.rogue.threat.w34.warn.014"] = {
		"Dimentico facilmente i nomi. Non darmi motivo d'imparare il tuo.",
		"A chi non conosco, con me, va sempre bene. Resta tra quelli.",
	},
	["cls.rogue.threat.w34.warn.015"] = {
		"Ho guai piccoli e guai grossi. Ti sto offrendo quelli piccoli.",
		"Questo è il guaio piccolo. Prendi questo.",
		"Di me esiste una versione peggiore. Non chiamarla.",
	},
	["cls.rogue.threat.w34.warn.016"] = {
		"Non mi sposto, non pago, e non aspettarti che lo dica con grazia.",
		"Non mi sposto. Non pago. Non mi scuso.",
	},
	["cls.rogue.threat.w34.warn.017"] = {
		"Non sai che cosa so fare. Tienitela stretta, questa ignoranza.",
		"Non mi conosci sul serio. Meglio per te.",
		"Con me accontentati della curiosità. È la risposta che fa male.",
	},
	["cls.rogue.threat.w34.warn.018"] = {
		"Non ne ho nessuna voglia. Mi verrà benissimo lo stesso.",
		"Mi dispiacerebbe dal principio alla fine. Rallentare, però, no.",
	},
	["cls.rogue.threat.w34.warn.019"] = {
		"Era coraggio, o non hai sentito?",
		"O hai coraggio, o hai smesso di ascoltare. Alla seconda cosa si rimedia.",
		"Se è un problema d'orecchio, ripeto. Altrimenti no.",
	},
	["cls.rogue.threat.w34.warn.020"] = {
		"Ecco che cosa puoi ancora fare: sederti, andare a casa, cambiare discorso.",
		"Siediti, vattene o parla d'altro. Tre scelte ottime.",
	},
	["cls.rogue.threat.w34.warn.021"] = {
		"Se la mia educazione ti è parsa un permesso, guarda meglio.",
		"Cortesia sì, confidenza no.",
		"La cortesia è il coperchio. Lascialo dov'è.",
	},
	["cls.rogue.threat.w34.warn.022"] = {
		"Vieni più vicino, e porta tutte le scuse che hai.",
		"Avvicinati, allora. Ho finito i motivi per sconsigliartelo.",
	},
	["cls.rogue.threat.w34.warn.023"] = {
		"Vattene. Dopo vorrei poter pensare bene di te, e anche di me.",
		"Lasciami essere gentile. Mi serve una mano, però.",
		"Aiutami a non farlo.",
	},
	["cls.rogue.threat.w34.warn.024"] = {
		"Conosco undici veleni, e di rapidi ce n'è uno solo.",
		"Chiedimi dei veleni. Ti rispondo con calma.",
	},
	["cls.rogue.threat.w34.warn.025"] = {
		"Stai calpestando il mio buonumore. Spostati.",
		"Sotto il tuo piede c'è il mio buonumore.",
		"Alza il piede, con delicatezza. Di buonumore avevo solo quello.",
	},
	["cls.rogue.threat.w34.warn.026"] = {
		"In tanti anni, la gente rumorosa l'ho incontrata sempre una volta sola.",
		"Gente rumorosa? Ne ho vista tanta. Mai due volte la stessa.",
	},
	["cls.rogue.threat.w34.warn.027"] = {
		"Forse fingo. Verificarlo, però, costa caro.",
		"Magari è tutta scena. Vuoi essere tu a controllare?",
		"Di' che sto fingendo. Forza, ad alta voce.",
	},
	["cls.rogue.threat.w34.warn.028"] = {
		"Se hai addosso qualcosa di fragile, è il momento di posarlo.",
		"Posa a terra tutto ciò a cui tieni.",
		"Hai con te qualcosa di fragile? Che sfortuna.",
	},
	["cls.rogue.threat.w34.warn.029"] = {
		"Tieni le mani dove possano annoiarmi.",
		"Mani ferme, per cortesia. Qui le irrequiete sono le mie.",
		"Fammi vedere due mani oziose.",
	},
	["cls.rogue.threat.w34.warn.030"] = {
		"Ho un umore pessimo, e tu sei la cosa più vicina.",
		"Brutto momento per starmi accanto.",
	},
	["cls.rogue.threat.w34.warn.031"] = {
		"Un passo indietro. Con dolcezza.",
		"Alla larga da me. E fai il giro lungo.",
		"Circolare. Lo indico una volta sola.",
	},
	["cls.rogue.victory.w34.after.001"] = {
		"distende un braccio poco per volta; il gomito è l'ultimo a saperlo.",
		"raddrizza un braccio a rate.",
		"convince un gomito bloccato ad aprirsi.",
	},
	["cls.rogue.victory.w34.after.002"] = {
		"Un momento solo. Rimetto in ordine le ossa, dalla più lunga alla più corta.",
		"Piano. Ci sono le ossa da riordinare.",
	},
	["cls.rogue.victory.w34.after.003"] = {
		"piega appena le ginocchia, due volte, come si prova una sedia prestata.",
		"collauda un ginocchio, poi l'altro. Reggono, con qualche commento.",
		"mette alla prova un ginocchio sospetto.",
	},
	["cls.rogue.victory.w34.after.004"] = {
		"passa la lingua su una fila di denti e poi sull'altra, e il totale è soddisfacente.",
		"schiude i denti, che a quanto pare stringeva da un pezzo.",
		"si spinge piano la mascella di lato con il palmo.",
	},
	["cls.rogue.victory.w34.after.005"] = {
		"Le ginocchia si sono piegate a comando. A raddrizzarsi ci hanno messo del loro.",
		"Le ginocchia ci sono entrambe. Il sinistro tiene il broncio.",
		"Il ginocchio destro vuole parlarmi. Si metta in fila.",
	},
	["cls.rogue.victory.w34.after.006"] = {
		"arriccia e distende le dita dei piedi; il cuoio degli stivali scricchiola insieme a loro.",
		"muove le dita di un piede, aspetta, poi passa all'altro.",
	},
	["cls.rogue.victory.w34.after.007"] = {
		"Grazie, gomito. Lo so, non era nei patti.",
		"Bravo gomito. Il migliore che ho.",
		"Ha fatto quasi tutto il gomito. La sorpresa è anche mia.",
	},
	["cls.rogue.victory.w34.after.008"] = {
		"stacca le dita dall'impugnatura, cominciando dal mignolo.",
		"lascia l'impugnatura un dito per volta; il pollice resiste più degli altri.",
		"persuade l'ultimo dito a mollare la presa.",
	},
	["cls.rogue.victory.w34.after.009"] = {
		"si prende per la collottola, come si solleva un cucciolo, e stringe.",
		"preme due dita alla base del cranio e resta così, a occhi chiusi.",
	},
	["cls.rogue.victory.w34.after.010"] = {
		"Strano, la mano vuole tenere duro più a lungo di me.",
		"La mano non lo sa. Glielo dirò con tatto.",
		"Molla, mano. Dopo te la ridò.",
	},
	["cls.rogue.victory.w34.after.011"] = {
		"fa per sedersi, a metà strada cambia idea e si stiracchia.",
		"arriva a metà di una seduta e la trasforma in una riverenza.",
	},
	["cls.rogue.victory.w34.after.012"] = {
		"scende dalle punte dei piedi, prima un tallone, poi il compagno.",
		"poggia finalmente a terra i talloni.",
		"è ancora in punta di piedi. Smette.",
	},
	["cls.rogue.victory.w34.after.013"] = {
		"preme il palmo su un orecchio, lo toglie, ascolta, e prova dall'altra parte.",
		"si tira un lobo finché il mondo non suona uguale da tutte e due le parti.",
		"si bussa due volte alla tempia, con garbo.",
	},
	["cls.rogue.victory.w34.after.014"] = {
		"si ritrova le spalle all'altezza delle orecchie e le tira giù come panni stesi.",
		"abbassa le spalle di una tacca, poi di un'altra, poi dell'ultima.",
	},
	["cls.rogue.victory.w34.after.015"] = {
		"si gratta il naso a lungo: si vede che aspettava il suo turno.",
		"si dedica, finalmente, a un prurito sul naso.",
	},
	["cls.rogue.victory.w34.after.016"] = {
		"Ahia. Tutto a posto. Ahia, però.",
		"Fa male solo nei punti in cui ci sono io.",
	},
	["cls.rogue.victory.w34.after.017"] = {
		"posa un palmo a terra, come per chiederle di stare ferma.",
		"si accuccia e si regge su tre dita finché non smette di ondeggiare.",
	},
	["cls.rogue.victory.w34.after.018"] = {
		"C'è un punto sotto la scapola dove non arrivo. Prude quello, si capisce.",
		"Prude proprio dove non arriva nessuna delle mie braccia.",
		"Non arrivo a grattarmi. Figuriamoci.",
	},
	["cls.rogue.victory.w34.after.019"] = {
		"fa quattro passi, scopre al terzo di zoppicare e cura meglio il quarto.",
		"ritocca l'andatura finché non si nota quasi più che zoppica.",
	},
	["cls.rogue.victory.w34.after.020"] = {
		"Ma ne avevo così tante, di costole? Si stanno presentando una per una.",
		"Quante costole. Le conto a orecchio.",
	},
	["cls.rogue.victory.w34.after.021"] = {
		"si inarca con i pugni sulle reni e rivolge verso l'alto un breve gemito.",
		"si piega all'indietro finché qualcosa non schiocca.",
	},
	["cls.rogue.victory.w34.after.022"] = {
		"Quando l'ho storto, quel dito? Di solito non fa così.",
		"Quel dito indica un posto nuovo.",
	},
	["cls.rogue.victory.w34.after.023"] = {
		"strizza gli occhi più volte, come chi per un po' se n'era scordato.",
		"chiude forte gli occhi, li riapre e controlla che sia tutto dov'era.",
		"si toglie un granello da un occhio e lo esamina con l'altro.",
	},
	["cls.rogue.victory.w34.after.024"] = {
		"fa dondolare una gamba avanti e indietro, come un cancello dal cardine duro.",
		"si piega di lato, la mano lungo la gamba, finché l'anca non smette di protestare.",
	},
	["cls.rogue.victory.w34.after.025"] = {
		"succhia una nocca sbucciata, fa una smorfia e sputa.",
		"assaggia una nocca graffiata e se ne pente.",
	},
	["cls.rogue.victory.w34.after.026"] = {
		"La schiena ha appena fatto un rumore che conoscevo solo dalle porte.",
		"Era una porta? No, ero io.",
	},
	["cls.rogue.victory.w34.after.027"] = {
		"osserva un pollice che si muove per conto suo, poi ci posa sopra l'altra mano.",
		"si siede su una mano irrequieta finché non si comporta bene.",
	},
	["cls.rogue.victory.w34.after.028"] = {
		"Prima le cose piccole. Se comincio da quelle, la grande aspetta fuori.",
		"Allaccia una fibbia, poi la seguente. A pensare si comincia dopo l'ultima.",
		"Un'ultima fibbia, e poi ci penso.",
	},
	["cls.rogue.victory.w34.after.029"] = {
		"si regge su un tallone, punta in su, e tratta con un crampo al polpaccio.",
		"impasta un polpaccio con i pollici finché il nodo non cede.",
		"aspetta che passi un crampo, con un piede per aria.",
	},
	["cls.rogue.victory.w34.after.030"] = {
		"stende le braccia e le confronta, casomai una si fosse allungata.",
		"allinea i polsi per vedere se le braccia sono ancora pari.",
	},
	["cls.rogue.victory.w34.after.031"] = {
		"Sono in piedi, sono in piedi. Il mio in piedi è questo.",
		"Più dritto di così, per ora, non mi riesce.",
	},
	["cls.rogue.victory.w34.after.032"] = {
		"Ho la bocca secca come corda vecchia. Dove ho messo l'acqua?",
		"Prima l'acqua, poi le opinioni.",
	},
	["cls.rogue.victory.w34.after.033"] = {
		"gratta via una macchia scura dall'avambraccio e sotto ci trova un livido.",
		"strofina un segno sul braccio: è un livido, e resta.",
		"cerca di pulire via un livido.",
	},
	["cls.rogue.victory.w34.after.034"] = {
		"Mi tengo il braccio sinistro stretto al fianco senza saperlo. Voglio sapere perché?",
		"Perché porto quel braccio come un uovo?",
	},
	["cls.rogue.victory.w34.after.035"] = {
		"Mi si è addormentato un piede. In mezzo a tutto quel chiasso! Lo invidio.",
		"Un piede che dorme. Che faccia tosta.",
	},
	["cls.rogue.victory.w34.after.036"] = {
		"Dopo abbastanza anni, si controlla prima la schiena e poi l'arma.",
		"Con gli anni, la schiena è salita in cima all'elenco.",
	},
	["cls.rogue.victory.w34.after.037"] = {
		"Dita gelate, faccia che scotta. Lo scontro ha rimesso tutto nel posto sbagliato.",
		"Mani fredde, orecchie bollenti. Mi hanno {g:distribuito|distribuita} male.",
	},
	["cls.rogue.victory.w34.after.038"] = {
		"Bisognerebbe sciogliere i muscoli prima dello scontro. Ma chi te lo lascia, il tempo?",
		"Dovrei proprio sgranchirmi prima, non dopo.",
	},
	["cls.rogue.victory.w34.after.039"] = {
		"Adesso i polpastrelli sentono tutto: la grana del cuoio, l'ammaccatura di una fibbia. Durerà poco.",
		"Per un minuto, dopo, le mie dita sanno leggere.",
	},
	["cls.rogue.victory.w34.after.040"] = {
		"La presa c'è, il braccio pure. È la spalla che cerca un altro padrone.",
		"Cedo una spalla a poco prezzo. Usata, ma poco.",
		"Io e questa spalla non ci parliamo più.",
	},
	["cls.rogue.victory.w34.after.041"] = {
		"Con che piede comincio? Domanda sciocca. Un attimo fa non lo era.",
		"Piede sinistro. No, l'altro sinistro.",
	},
	["cls.rogue.victory.w34.alibi.001"] = {
		"Ero a comprare cipolle. Alle cipolle credono tutti.",
		"Cipolle. Ero {g:uscito|uscita} per le cipolle.",
		"Un sacco intero di cipolle. Di quelle rosse.",
	},
	["cls.rogue.victory.w34.alibi.002"] = {
		"A un alibi serve un particolare noioso, uno solo: un mal di denti, un bottone perso.",
		"Mettici un bottone perso. Al bottone la gente smette di ascoltare.",
		"Un particolare noioso. Due sono troppi.",
	},
	["cls.rogue.victory.w34.alibi.003"] = {
		"prova un'espressione di lieve sorpresa, la corregge, e si tiene la seconda.",
		"si prova addosso un cipiglio perplesso, lo trova largo di una taglia, e lo stringe un po'.",
	},
	["cls.rogue.victory.w34.alibi.004"] = {
		"È stato un tale alto, uno sconosciuto. Zoppicava. È andato di là.",
		"Uno mai visto, direi. Alto. Zoppo. Con un cappello a forma di budino.",
		"Prendetevela con quello alto che zoppica.",
	},
	["cls.rogue.victory.w34.alibi.005"] = {
		"Chi ha fatto cosa? E dove? Bisogna sempre chiedere dove. Chi è colpevole se lo scorda.",
		"Quando me lo racconteranno, chiederò dov'è successo. È lì che ci si tradisce.",
		"'Ma pensa. E dove?' Ecco, così.",
	},
	["cls.rogue.victory.w34.alibi.006"] = {
		"Era già così.",
		"L'ho visto già in questo stato, e ne sono {g:sconvolto|sconvolta}.",
		"Che vergogna. Chi farebbe una cosa simile?",
	},
	["cls.rogue.victory.w34.alibi.007"] = {
		"Scusate il ritardo. Un contrattempo.",
		"Mi ha trattenuto una cosa. Ha smesso.",
		"Un piccolo intoppo lungo la via. Il resoconto è tutto qui.",
	},
	["cls.rogue.victory.w34.alibi.008"] = {
		"zoppica per quattro passi ben studiati, giudica l'interpretazione, e riprende a camminare normalmente.",
		"s'inventa una zoppia, non ricorda più da che gamba, e ci rinuncia.",
	},
	["cls.rogue.victory.w34.alibi.009"] = {
		"Se rispondi subito, pare imparata a memoria. Se aspetti, pare inventata. Due battiti di ciglia, poi parla.",
		"Due battiti di ciglia prima di rispondere. Mai tre.",
		"Né subito né tardi. Prima le ciglia.",
	},
	["cls.rogue.victory.w34.alibi.010"] = {
		"Se ho visto qualcosa? Un airone magnifico. Dove? In alto.",
		"Ho visto un airone, capitano. Una meraviglia. Mi chieda dell'airone.",
		"Enorme. Azzurro. Non vedevo altro.",
	},
	["cls.rogue.victory.w34.alibi.011"] = {
		"Il testimone che temo è quello onesto e mezzo cieco. Giurerebbe su tutto ciò che ha quasi visto.",
		"Onesto e miope: non c'è testimone peggiore.",
	},
	["cls.rogue.victory.w34.alibi.012"] = {
		"C'è un testimone che non riesco a rigirarmi, e con quello mi tocca viverci.",
		"Potrei imbrogliare un tribunale intero. Poi resterei io.",
	},
	["cls.rogue.victory.w34.alibi.013"] = {
		"Se qualcuno ha visto, vorrei ragionare insieme su che cosa crede di aver visto.",
		"Se c'era chi guardava: come va la memoria? Male, spero.",
		"C'è pubblico? Offro da bere.",
	},
	["cls.rogue.victory.w34.alibi.014"] = {
		"In due guardano lo stesso scontro e a casa ne portano tre. Per un mestiere come il mio è un conforto.",
		"Che mi descrivano in cinque. Mi piacerebbero cinque risposte.",
	},
	["cls.rogue.victory.w34.alibi.015"] = {
		"Legittima difesa. A grandi linee.",
		"Mi stavo difendendo. Con vigore. In direzione sua.",
		"Chiamatela legittima difesa, e non chiedetemi un disegno.",
	},
	["cls.rogue.victory.w34.alibi.016"] = {
		"Chi ha cominciato? Si dice 'tutti e due insieme'. Con un pareggio non litiga nessuno.",
		"Chi ha iniziato? Difficile dirlo. E continuerò a dirlo.",
	},
	["cls.rogue.victory.w34.alibi.017"] = {
		"mormora la parola 'niente' in tre toni diversi, e sceglie il più piatto.",
		"ripete sottovoce 'chi, io?' finché non smette di sembrare una domanda.",
	},
	["cls.rogue.victory.w34.alibi.018"] = {
		"Io ero in casa. Chiedete alla teiera.",
		"Io? A letto col raffreddore.",
		"Sono a letto col raffreddore dall'ultima volta che me l'hanno chiesto.",
	},
	["cls.rogue.victory.w34.alibi.019"] = {
		"I colpevoli sono così premurosi. Tengono la porta, danno indicazioni. Meglio un po' di malagrazia, come tutti.",
		"Non essere troppo gentile. Chi è innocente ha fretta.",
		"Gli innocenti brontolano. E io brontolo.",
	},
	["cls.rogue.victory.w34.alibi.020"] = {
		"E la serratura, mi diranno? Quale serratura? Io conosco le porte: o sono aperte, o sono di altri.",
		"I grimaldelli? Per i denti.",
	},
	["cls.rogue.victory.w34.alibi.021"] = {
		"Diranno che è stato il veleno. Dicono sempre il veleno. Era quasi tutto gioco di gambe.",
		"No, il veleno non c'entra. La gente non ha fantasia.",
	},
	["cls.rogue.victory.w34.alibi.022"] = {
		"Sparire da uno scontro è questione di mano. Sparire dalle chiacchiere che seguono, quello sì è difficile.",
		"Io so sparire. Il mio nome, purtroppo, no.",
	},
	["cls.rogue.victory.w34.alibi.023"] = {
		"sbadiglia, di proposito e con grande impegno, come chi non ha combinato proprio niente.",
		"si compone una faccia annoiata, la lucida per bene, e si allontana con quella addosso.",
		"cerca intorno qualcosa che {g:lo|la} annoi.",
	},
	["cls.rogue.victory.w34.alibi.024"] = {
		"Appendila a qualcosa di vero: gli stivali, l'ora, la strada dissestata. Poi piega soltanto il centro.",
		"L'inizio e la fine, veri. Si piega il mezzo.",
	},
	["cls.rogue.victory.w34.alibi.025"] = {
		"I ricettatori dicono che un alibi fatto bene dev'essere tanto noioso da farsi interrompere.",
		"Tra contrabbandieri si dice che a impiccarti è la seconda domanda.",
	},
	["cls.rogue.victory.w34.alibi.026"] = {
		"Una zuffa? Un diverbio? Un contrattempo. Ecco, 'contrattempo' non morde.",
		"Ci vuole una parola piccola. 'Zuffa' è già troppo grande.",
		"'Liquidato.' No. 'Sistemato.' Più morbido.",
	},
	["cls.rogue.victory.w34.alibi.027"] = {
		"Sono {g:inciampato|inciampata}. È inciampato. Si è inciampato parecchio.",
		"Un incidente. Più d'uno, ravvicinati.",
		"Un terribile incidente, e io alla maggior parte non c'ero.",
	},
	["cls.rogue.victory.w34.alibi.028"] = {
		"osserva il nemico caduto con la cortese preoccupazione di una persona di passaggio.",
		"si ferma a una distanza che potrebbe essere quella di chiunque.",
		"assume la posa di chi ha perso la strada.",
	},
	["cls.rogue.victory.w34.alibi.029"] = {
		"Mi stanca avere sempre qualcosa di pronto da dire. Una volta, vorrei che me lo chiedessero, e rispondere e basta.",
		"Sempre una risposta pronta. Alla lunga logora.",
		"E se lo dicessi e basta?",
	},
	["cls.rogue.victory.w34.alibi.030"] = {
		"Vuole il mio nome per il verbale? Quale verbale?",
		"Scriva 'gente di passaggio'. Può bastare.",
		"Niente nomi, per favore. Poi la gente ci prende gusto.",
	},
	["cls.rogue.victory.w34.alibi.031"] = {
		"Per mentire ci vuole memoria, e la mia è mediocre. Quindi bugie corte, poche, e quasi vere.",
		"Bugie piccole. Poi devo ricordarmele tutte.",
	},
	["cls.rogue.victory.w34.alibi.032"] = {
		"L'ho fatto per dovere. Come suona? Caro?",
		"Potrei dire che era per il bene di tutti. Qualcuno riderebbe?",
	},
	["cls.rogue.victory.w34.alibi.033"] = {
		"fissa il nemico caduto muovendo appena le labbra, finché l'ordine dei fatti non è stabilito.",
		"ripassa tutto in silenzio, dal principio alla fine, poi dalla fine al principio.",
	},
	["cls.rogue.victory.w34.alibi.034"] = {
		"I testimoni sono come lo stufato di taverna: costano poco, e meglio non guardarci dentro.",
		"Con un bicchiere compri un testimone. Con due, la verità. Fermarsi al primo.",
	},
	["cls.rogue.victory.w34.alibi.035"] = {
		"E se a chiedermelo è una persona cara? Per quel caso non ho pronto niente.",
		"Con gli estranei è semplice. È la domanda di un amico che non so schivare.",
		"Purché a chiederlo non sia un amico.",
	},
	["cls.rogue.victory.w34.alibi.036"] = {
		"Non ammetto niente. Ne vado piuttosto {g:fiero|fiera}, ma non ammetto niente.",
		"Nessun commento. Però, il finale!",
		"Nego tutto, soprattutto le parti riuscite.",
	},
	["cls.rogue.victory.w34.alibi.037"] = {
		"allenta un laccio e lo lascia penzolare: a ogni scusa serve un oggetto di scena.",
		"si sgualcisce ad arte un colletto rimasto in perfetto ordine.",
	},
	["cls.rogue.victory.w34.alibi.038"] = {
		"Se qualcuno ha visto come ho vinto, avrei preferito che vedesse un delitto.",
		"Brutta roba. Che il testimone sia cieco, o gentile.",
		"Vi prego, che non l'abbia visto nessuno.",
	},
	["cls.rogue.victory.w34.alibi.039"] = {
		"saluta cordialmente i dintorni, nel caso qualcuno stia prendendo appunti.",
		"si porta un dito alle labbra, a beneficio del nemico caduto.",
	},
	["cls.rogue.victory.w34.angle.001"] = {
		"Due varchi buoni, e io lì a guardarli come al banco del pesce.",
		"Quanto ci ho messo a scegliere? Pareva giorno di mercato.",
		"Scegline uno. Uno qualsiasi. Tutto qui.",
	},
	["cls.rogue.victory.w34.angle.002"] = {
		"Per il prossimo: meno idee, e prima.",
		"Guardare di più, cominciare piano, parlare meno. Qualcuno me lo rinfacci.",
	},
	["cls.rogue.victory.w34.angle.003"] = {
		"A chi viene dopo tocca la versione migliorata.",
		"Le parti buone le tengo per il prossimo.",
		"Il prossimo dura meno. Ci penso io.",
	},
	["cls.rogue.victory.w34.angle.004"] = {
		"batte con due dita il ritmo dello scontro e si acciglia su una delle pause.",
		"batte la punta del piede finché non ritrova il tempo, poi ci mette sopra il tacco.",
	},
	["cls.rogue.victory.w34.angle.005"] = {
		"Lavoro preciso. La precisione non la guardo a lungo.",
		"C'è una precisione, in questo, che mi guardo bene dal godermi.",
		"Combaciava tutto. È questo che mi disturba.",
	},
	["cls.rogue.victory.w34.angle.006"] = {
		"Sembrava fatto apposta? Doveva sembrare fatto apposta.",
		"Pagherei per averlo visto da laggiù.",
	},
	["cls.rogue.victory.w34.angle.007"] = {
		"Alla paura basta dare un compito piccolo, e lo fa bene.",
		"Avevo paura, e lavoravo meglio per questo. La paura è meticolosa.",
		"La paura era di guardia. Attentissima.",
	},
	["cls.rogue.victory.w34.angle.008"] = {
		"Troppo sotto per pensare, troppo lontano per chiudere.",
		"C'è una distanza in cui nessuno può fare niente. Ormai la conosco bene.",
	},
	["cls.rogue.victory.w34.angle.009"] = {
		"mostra all'aria vuota uno spazio fra due dita: tanto così, non di più.",
		"misura fra due dita quanto poco ci è mancato, guarda meglio e dimezza.",
	},
	["cls.rogue.victory.w34.angle.010"] = {
		"L'eleganza si paga a parte.",
		"Tanto impegno, pochissima eleganza. Il tempo era quello.",
		"Brutto? Solo dove si vedeva.",
	},
	["cls.rogue.victory.w34.angle.011"] = {
		"Mi sbilancio in avanti troppo presto. Ecco che cosa c'è da correggere.",
		"Che ho imparato? Che pendo in avanti. E va bene: pendo.",
	},
	["cls.rogue.victory.w34.angle.012"] = {
		"Tutto ha un'abitudine. La sua ci ho messo troppo a trovarla.",
		"A scoprirgli il vizio ci ho messo una vita. A usarlo, un attimo.",
		"Un vizio solo. È bastato quello.",
	},
	["cls.rogue.victory.w34.angle.013"] = {
		"Il veleno è pazienza preparata in anticipo. Me ne servirebbe di più, di tutti e due.",
		"Al veleno l'attesa, a me le schivate. Mi pare giusto.",
	},
	["cls.rogue.victory.w34.angle.014"] = {
		"Si resta più volentieri, sapendo di poter sparire.",
		"Sparire serve soprattutto come pensiero, tenuto in fondo alla testa.",
	},
	["cls.rogue.victory.w34.angle.015"] = {
		"Dopo anni di mestiere, almeno gli errori non si ripetono.",
		"Anni di pratica, e ho scoperto un modo inedito di sbagliare.",
	},
	["cls.rogue.victory.w34.angle.016"] = {
		"Dopo anni di esperienza posso dirlo con certezza: dipende.",
		"Anni che lo faccio. Uno penserebbe che io abbia un metodo.",
	},
	["cls.rogue.victory.w34.angle.017"] = {
		"graffia un segnetto dentro una cinghia, e ne fa un punto di domanda.",
		"incide con l'unghia un segno dentro una cinghia, dove altri terrebbero un amuleto.",
	},
	["cls.rogue.victory.w34.angle.018"] = {
		"Saprei rifarlo? Che nessuno me lo chieda.",
		"Non potrei insegnarlo a nessuno. A lezione, in prima fila, ci andrei io.",
	},
	["cls.rogue.victory.w34.angle.019"] = {
		"Volevo spendere poco e ho speso tutto. Mercati e scontri, stessa storia.",
		"Alla faccia del risparmio.",
	},
	["cls.rogue.victory.w34.angle.020"] = {
		"Di grandi colpi, nemmeno uno. Un mucchio di piccoli.",
		"Sono state le piccole cose: dove stavo, quando non mi muovevo, che cosa gli lasciavo credere.",
		"Una vittoria fatta di briciole.",
	},
	["cls.rogue.victory.w34.angle.021"] = {
		"Sembrare lenti è un'arte. Esserlo non costa niente.",
		"Gli ho fatto credere che andavo piano. Per un tratto non fingevo.",
	},
	["cls.rogue.victory.w34.angle.022"] = {
		"discute a mezza voce, sostiene entrambe le parti, e perde.",
		"mormora un'obiezione, poi una risposta, poi un'obiezione migliore.",
	},
	["cls.rogue.victory.w34.angle.023"] = {
		"Respirare mentre si lavora. Quanto sarà difficile da ricordare?",
		"Ho trattenuto il fiato nel momento sbagliato. Respirare: aggiungere all'elenco.",
	},
	["cls.rogue.victory.w34.angle.024"] = {
		"Il cuore voleva andare per primo. L'ho lasciato gridare e ho tenuto il mio passo.",
		"Il cuore è corso avanti, come al solito. Meno male che non l'ho seguito.",
	},
	["cls.rogue.victory.w34.angle.025"] = {
		"Tutto questo sudore per un lavoro che davo per asciutto.",
		"Sudo come un cuoco, e il piatto è bruciato lo stesso.",
	},
	["cls.rogue.victory.w34.angle.026"] = {
		"Come con lo stufato: alzavo sempre il coperchio.",
		"Continuavo a guardare se era cotto. Per forza ci ha messo tanto.",
		"La prossima volta, coperchio chiuso.",
	},
	["cls.rogue.victory.w34.angle.027"] = {
		"Il mio tempismo è stato perfetto. Una volta.",
		"Idea giusta, momento sbagliato. Poi momento giusto, e niente idee.",
	},
	["cls.rogue.victory.w34.angle.028"] = {
		"Un buon momento per andarsene c'è stato. L'ho notato, con educazione.",
		"A un certo punto conveniva andare, e io niente, lì. Su questo dovrei indagare.",
		"Perché non ho tagliato la corda? Orgoglio?",
	},
	["cls.rogue.victory.w34.angle.029"] = {
		"fa per compiacersi, ma un pensiero si mette in mezzo.",
		"ha un'aria soddisfatta, finché non torna a galla un dettaglio.",
	},
	["cls.rogue.victory.w34.angle.030"] = {
		"Lascialo grezzo. Gli scontri perfetti, a ripensarci, qualcuno li ha lucidati.",
		"Non lustrarlo. Ricordati anche le schegge.",
	},
	["cls.rogue.victory.w34.angle.031"] = {
		"Di varchi ne ho concessi con generosità. Nella mia guardia, dico.",
		"Gli ho dato un'occasione di troppo. Conti tenuti male.",
	},
	["cls.rogue.victory.w34.angle.032"] = {
		"si toglie un cappello invisibile davanti alla cieca fortuna.",
		"accenna un inchino alla cieca fortuna, che non pare in ascolto.",
	},
	["cls.rogue.victory.w34.angle.033"] = {
		"Il segreto? Un trucco buono e tanto camminare.",
		"È quasi tutto camminare, questo mestiere. Non mi crede mai nessuno.",
	},
	["cls.rogue.victory.w34.angle.034"] = {
		"Un trucco mi è rimasto in tasca. Prudenza, o dimenticanza?",
		"Qualcosa l'ho tenuto da parte. Bene. O è uno spreco. Non so decidermi.",
	},
	["cls.rogue.victory.w34.angle.035"] = {
		"aggiusta una guardia che nessuno sta mettendo alla prova.",
		"tiene la mano ad altezza di guardia, la alza di un dito, e guarda storto quel dito.",
	},
	["cls.rogue.victory.w34.angle.036"] = {
		"guarda per un po' il punto in cui avrebbe fatto meglio a mettersi.",
		"gira piano su un tacco, per vedere che cosa c'era di aperto da quella parte.",
	},
	["cls.rogue.victory.w34.angle.037"] = {
		"riavvolge un filo invisibile, dalla fine dello scontro all'inizio, e si accanisce su un nodo.",
		"stuzzica con le dita un nodo nell'aria, più o meno a metà.",
	},
	["cls.rogue.victory.w34.angle.038"] = {
		"dice: troppo presto. Poi, pensandoci meglio: troppo tardi.",
		"mormora: adesso. Aspetta. Mormora: no, adesso.",
	},
	["cls.rogue.victory.w34.angle.039"] = {
		"rivolge a un gomito uno sguardo di rimprovero.",
		"squadra un gomito come si squadra un impiegato che ha perso le carte.",
	},
	["cls.rogue.victory.w34.angle.040"] = {
		"guarda un piede, poi l'altro, come un giudice con due pessimi testimoni.",
		"interroga i propri piedi sull'accaduto. Le versioni non concordano.",
	},
	["cls.rogue.victory.w34.angle.041"] = {
		"ripercorre tutto a occhi chiusi, e fa una smorfia in un punto solo.",
		"chiude gli occhi, rivede qualcosa, e sposta una spalla di conseguenza.",
	},
	["cls.rogue.victory.w34.angle.042"] = {
		"comincia a spiegarlo a nessuno, a gesti, e si impantana a metà.",
		"racconta tutto con le mani, a nessuno, fino al punto in cui non si capisce più.",
	},
	["cls.rogue.victory.w34.craft.001"] = {
		"Mezzo passo. Tutto lo scontro si è giocato su mezzo passo.",
		"Tanto baccano per mezzo passo di distanza, e per chi doveva tenerselo.",
		"Tutto questo, per mezzo passo.",
	},
	["cls.rogue.victory.w34.craft.002"] = {
		"Ha funzionato l'idea stupida. Che non si sappia in giro.",
		"Tre idee brillanti, e il lavoro l'ha fatto quella scema.",
		"Incredibile. Proprio quella scema.",
	},
	["cls.rogue.victory.w34.craft.003"] = {
		"Mi è appena venuta un'idea molto migliore. Grazie, testa. Puntualissima.",
		"È arrivata la mossa giusta. In ritardo, e tutta contenta di sé.",
		"E dov'era, quest'idea, quando serviva?",
	},
	["cls.rogue.victory.w34.craft.004"] = {
		"Di scontri così, su dieci ne vinco sette. Questo era uno dei sette.",
		"Meglio non ripeterlo. Tre su dieci li perderei.",
		"Sette su dieci. Le altre tre, no grazie.",
	},
	["cls.rogue.victory.w34.craft.005"] = {
		"Mi aspettavo due tipi di guai. Questo era il terzo.",
		"Ottime previsioni, dalla prima all'ultima. Per un altro scontro.",
		"Avevo previsto tutt'altro.",
	},
	["cls.rogue.victory.w34.craft.006"] = {
		"Lo scarto di lato lo tengo. Lo svolazzo no. Col piede sinistro devo parlare.",
		"Scarto, sì. Svolazzo, no. Piede sinistro: dopo facciamo i conti.",
		"Più scarti, meno teatro.",
	},
	["cls.rogue.victory.w34.craft.007"] = {
		"La mia mossa migliore è stata non fare niente, al momento giusto.",
		"Ha fatto più la pausa di me.",
		"Ho aspettato. Il lavoro era quello.",
	},
	["cls.rogue.victory.w34.craft.008"] = {
		"La fretta costa cara. Ne ho comprata un po' lo stesso.",
		"Una volta sola ho avuto fretta, e l'ho pagata quanto tre attese.",
	},
	["cls.rogue.victory.w34.craft.009"] = {
		"dispone tre bottoni sul palmo e sposta il più piccolo un poco a sinistra.",
		"fa scorrere un bottone sul palmo, poi lo riporta indietro.",
		"ricostruisce lo scontro sul palmo con qualche bottone, ci riflette e ne toglie uno.",
	},
	["cls.rogue.victory.w34.craft.010"] = {
		"Un po' era fortuna. Quale parte, non lo dico.",
		"Per questa sono in debito con la fortuna. Poca roba, non esageriamo.",
		"La fortuna vuole la sua parte? La chieda.",
	},
	["cls.rogue.victory.w34.craft.011"] = {
		"E se andava a sinistra? Sinceramente?",
		"Metti che fosse andato a sinistra. Per la sinistra non avevo niente di niente.",
		"La sinistra. Non mi è mai passata per la testa.",
	},
	["cls.rogue.victory.w34.craft.012"] = {
		"Avvio lento, centro confuso, finale decente. Ho sentito canzoni peggiori.",
		"In mezzo si affloscia. Io il mezzo lo taglierei.",
		"Bel motivo, attaccato male.",
	},
	["cls.rogue.victory.w34.craft.013"] = {
		"misura una distanza tacco contro punta, si ferma a uno stivale dalla fine e guarda il vuoto.",
		"misura qualcosa a lunghezze di stivale e gliene manca una.",
		"conta una distanza in stivali, e aggrotta la fronte.",
	},
	["cls.rogue.victory.w34.craft.014"] = {
		"Il lavoro l'hanno fatto quattro mosse. Il resto era decorazione.",
		"Togli tutto quello che non serviva, e resta uno scontro piccolo così.",
		"Quante mosse. Ma per chi erano, tutte quante?",
	},
	["cls.rogue.victory.w34.craft.015"] = {
		"Ho perso un attimo ad ammirare la mia mossa. Nel mezzo. Con tutto ancora in corso.",
		"Regola nuova: si ammira solo a cose finite.",
		"Gli applausi, dopo.",
	},
	["cls.rogue.victory.w34.craft.016"] = {
		"Quel trucco va messo a riposo. Comincia a sentire l'età.",
		"Quella mossa torna nel cassetto per un pezzo.",
		"Trucco in pensione. Con tutti gli onori.",
	},
	["cls.rogue.victory.w34.craft.017"] = {
		"Lo davo per lento. Ma chi me l'ha detto?",
		"Lento, pensavo. Mi servirà una parola migliore per quello che era.",
		"Lento! E l'ho pure detto due volte.",
	},
	["cls.rogue.victory.w34.craft.018"] = {
		"Scattare sanno tutti. Il mestiere è sapere quando.",
		"La velocità è fatta per andarsene. Io continuo a spenderla per restare.",
		"Correre è facile. Il difficile è quando.",
	},
	["cls.rogue.victory.w34.craft.019"] = {
		"schiocca le dita, come per una risposta che ormai non aspetta più nessuno.",
		"schiocca le dita: trovato. Troppo tardi.",
	},
	["cls.rogue.victory.w34.craft.020"] = {
		"Prima il poco, poi il molto: l'idea era questa. È uscito il molto, poi gli avanzi.",
		"Volevo tenere il meglio per la fine. L'ho speso a metà.",
		"Pezzi giusti, ordine sbagliato.",
	},
	["cls.rogue.victory.w34.craft.021"] = {
		"Caro, per quello che era.",
		"Quanto mi è costato? Più di quel che valeva, meno di quel che poteva.",
		"Ho fatto affari peggiori. Non tanti.",
	},
	["cls.rogue.victory.w34.craft.022"] = {
		"A saperlo prima, il prezzo, avrei mercanteggiato.",
		"Se me lo dicevano prima quanto costava, facevo il giro largo.",
		"Del prezzo nessuno aveva fatto parola.",
	},
	["cls.rogue.victory.w34.craft.023"] = {
		"Misura due volte, dicono i falegnami. Io ho misurato strada facendo.",
		"Ho misurato una volta sola e poi giù di pialla. Un falegname piangerebbe.",
		"Prima ho tagliato. Poi ho misurato.",
	},
	["cls.rogue.victory.w34.craft.024"] = {
		"schiva un colpo che non arriva più, stavolta un po' più in basso.",
		"prova un piccolo scarto di lato, adesso che non ne dipende più niente.",
		"schiva il nulla, e piuttosto bene.",
	},
	["cls.rogue.victory.w34.craft.025"] = {
		"Sotto, via, sotto. A un certo punto ho perso il conto e tenuto il ritmo.",
		"Dentro, fuori, dentro. Poi ho smesso di contare, ed è andata meglio.",
		"Il ritmo c'era. L'ho sentito quando ho smesso di cercarlo.",
	},
	["cls.rogue.victory.w34.craft.026"] = {
		"Un piano c'era. L'ho salutato con la mano passandogli accanto.",
		"A metà ho cambiato piano. Quello vecchio se l'è legata al dito.",
		"La seconda parte? Lasciamo perdere.",
	},
	["cls.rogue.victory.w34.craft.027"] = {
		"Ho guardato la cosa sbagliata, e per troppo tempo.",
		"Badavo a quello che si muoveva di più. Il guaio stava in quello che si muoveva appena.",
		"Badavo al rumore. Il guaio era zitto.",
	},
	["cls.rogue.victory.w34.craft.028"] = {
		"L'astuzia è finita. Passiamo alle cose semplici.",
		"Ci è andata tutta la furbizia che avevo in magazzino. Per un po', solo risposte spicce.",
		"Furbizia esaurita. Resta la testa dura.",
	},
	["cls.rogue.victory.w34.craft.029"] = {
		"borbotta un numero, ci pensa su e lo abbassa di due.",
		"dà un voto allo scontro, a mezza voce, poi tira sul prezzo e guadagna un punto.",
		"assegna un voto, poi se ne riprende metà.",
	},
	["cls.rogue.victory.w34.craft.030"] = {
		"Con i passi che ho sprecato attraversavo una provincia.",
		"Troppi passi. Gli stivali vogliono una spiegazione.",
	},
	["cls.rogue.victory.w34.craft.031"] = {
		"La parte difficile l'ha fatta l'abitudine. Io ho messo la firma.",
		"Nel momento peggiore ci ha pensato l'abitudine. Io ero altrove, a prendermi paura.",
	},
	["cls.rogue.victory.w34.craft.032"] = {
		"Bella posizione. Vorrei tanto sapere come l'ho trovata.",
		"Il punto giusto l'ho trovato esaurendo quelli sbagliati.",
		"Un po' di là, un po' di qua. Qua andava bene.",
	},
	["cls.rogue.victory.w34.craft.033"] = {
		"Tutto ha un lato scomodo. Il trucco è prenderci casa.",
		"Si trova il lato scomodo, e poi si dà fastidio.",
		"Mettersi dove si è più d'intralcio.",
	},
	["cls.rogue.victory.w34.craft.034"] = {
		"disegna nell'aria con un dito un giro largo, poi quello corto che sarebbe bastato.",
		"traccia un cerchio nell'aria, uno più piccolo dentro, e picchietta sul piccolo.",
	},
	["cls.rogue.victory.w34.craft.035"] = {
		"È passato un momento buono. Mi piacerebbe dire che lo aspettavo.",
		"Era tutto appeso a un momento, e per poco non l'ho speso a sbattere le palpebre.",
		"E se me lo lasciavo scappare?",
	},
	["cls.rogue.victory.w34.craft.036"] = {
		"Una cosa da correggere. Va bene, quattro. Comincio da una.",
		"L'elenco degli errori è breve. Scritto fitto, ma breve.",
	},
	["cls.rogue.victory.w34.craft.037"] = {
		"Metà era finzione. Quale metà ha retto, preferisco non saperlo.",
		"La finta sicurezza mi ha comprato un attimo, e l'attimo ha pagato il resto.",
		"Che sicurezza. Quasi ci cascavo pure io.",
	},
	["cls.rogue.victory.w34.craft.038"] = {
		"Due volte è già un'abitudine, e le abitudini si leggono.",
		"Stesso trucco, due volte. Alla seconda lo sentivo farsi liso.",
		"A un trucco non può capitare niente di peggio che riuscire sempre.",
	},
	["cls.rogue.victory.w34.craft.039"] = {
		"corregge l'appoggio di un piede, quando ormai non serve più a nulla.",
		"ripete un passo, sposta il piede in fuori di un palmo e lo lascia lì per un po'.",
	},
	["cls.rogue.victory.w34.craft.040"] = {
		"Gli scassinatori hanno un detto: il lavoro liscio manda il conto più tardi.",
		"Se non è andato storto niente, dicono i ladri, ripassa tutto e trova che cosa.",
	},
	["cls.rogue.victory.w34.craft.041"] = {
		"Avevo messo in conto la metà del tempo.",
		"Chi ha deciso che doveva durare tanto? A me non l'hanno chiesto.",
	},
	["cls.rogue.victory.w34.exit.001"] = {
		"arretra sui propri passi, posando ogni piede dove è già stato.",
		"torna da dove è {g:venuto|venuta}, col tallone in avanti.",
	},
	["cls.rogue.victory.w34.exit.002"] = {
		"Da qui si va via in tre modi: quello ovvio, quello scomodo e quello stupido. Quello stupido non lo sorveglia mai nessuno.",
		"Allora l'uscita più stupida. È sempre libera.",
	},
	["cls.rogue.victory.w34.exit.003"] = {
		"Cammina come chi è uscito a comprare il pane: senza fretta, e un po' di malavoglia.",
		"Passo da commissione, faccia da commissione.",
		"A chi si annoia nessuno chiede nulla. Allora noia, fino in fondo alla strada.",
	},
	["cls.rogue.victory.w34.exit.004"] = {
		"Tu resta pure. Vado io.",
		"Uno dei due se ne va, e a quanto pare sono io.",
		"Non scomodarti per i saluti.",
	},
	["cls.rogue.victory.w34.exit.005"] = {
		"C'è altra gente incuriosita dal baccano? Ultima chiamata.",
		"Sì, ero io. No, non c'è niente da vedere.",
	},
	["cls.rogue.victory.w34.exit.006"] = {
		"L'uscita più rapida è la prima che controllerebbero. Io partirei da lì, e sono {g:pigro|pigra}.",
		"La scorciatoia no. Alla scorciatoia ci pensano tutti.",
	},
	["cls.rogue.victory.w34.exit.007"] = {
		"A volte il modo migliore di andarsene è restare, e diventare parte dell'arredo.",
		"Se corri, qualcosa ti insegue. Se ti siedi, sei un mobile.",
		"Aspetta. Fai il palo. Nessuno interroga un palo.",
	},
	["cls.rogue.victory.w34.exit.008"] = {
		"Muoviti sui rumori altrui: un colpo di tosse, uno scricchiolio, un secchio che cade.",
		"Aspetta un rumore qualunque, e vattene insieme a lui.",
	},
	["cls.rogue.victory.w34.exit.009"] = {
		"A trenta passi da qui sono un passante. A cento, non so nemmeno di cosa si parli.",
		"Trenta passi e divento chiunque.",
		"La distanza è il travestimento che costa meno.",
	},
	["cls.rogue.victory.w34.exit.010"] = {
		"È ora di essere altrove.",
		"Mi sono appena {g:ricordato|ricordata} di un impegno. Lontano.",
		"Bel posto. Me ne vado.",
	},
	["cls.rogue.victory.w34.exit.011"] = {
		"Se vado troppo presto li incrocio che arrivano. Se vado tardi, mi trovano qui.",
		"O subito, o tra un bel po'. È a metà strada che ti beccano.",
		"Vado adesso? Conto fino a trenta. Poi vado.",
	},
	["cls.rogue.victory.w34.exit.012"] = {
		"parte da una parte, si ferma, ed esce dall'altra.",
		"fa quattro passi decisi, aggrotta la fronte, e ne fa quattro meno decisi all'indietro.",
	},
	["cls.rogue.victory.w34.exit.013"] = {
		"La via di fuga che avevo scelto è dall'altra parte di tutto questo. Ovviamente.",
		"Avevo una ritirata perfetta. Ci è caduto sopra qualcosa.",
	},
	["cls.rogue.victory.w34.exit.014"] = {
		"Il primo passo per andarsene è quello da fare con cura. Dopo, sono già via.",
		"Un passo fatto bene, e questa storia rimane al luogo. Io no.",
	},
	["cls.rogue.victory.w34.exit.015"] = {
		"Piano. Nessuno insegue chi passeggia.",
		"Mai correre. Se corri, poi devi spiegare.",
		"Con calma. Sto solo facendo due passi.",
	},
	["cls.rogue.victory.w34.exit.016"] = {
		"Potrei fare uno scatto. E tutti, per un miglio, a chiedersi da cosa scappo.",
		"Filare via adesso sarebbe una confessione con le gambe.",
		"Gambe veloci, aspettate. Prima tocca a quelle lente.",
	},
	["cls.rogue.victory.w34.exit.017"] = {
		"Potrei sparire. Camminare costa meno.",
		"Sparire serve quando c'è chi guarda. Per tutto il resto ci sono i piedi.",
	},
	["cls.rogue.victory.w34.exit.018"] = {
		"Anni passati ad andarmene in fretta. Il mondo lo conosco soprattutto dal retro.",
		"Ormai saprei disegnare una mappa fatta solo di uscite.",
	},
	["cls.rogue.victory.w34.exit.019"] = {
		"Basta rimirare. Via.",
		"Piedi. Tutti e due. Muoversi.",
		"A restare qui non diventa più bello.",
	},
	["cls.rogue.victory.w34.exit.020"] = {
		"Dicono i contrabbandieri che il vero carico sono gli ultimi cento passi. È lì che lo perdono.",
		"Della camminata dopo non canta nessuno. Eppure è lì che i piani vanno in malora.",
		"Lo scontro era metà dell'opera. Adesso tocca alla metà che mi riesce peggio.",
	},
	["cls.rogue.victory.w34.exit.021"] = {
		"Mai tornare a controllare. Metà di chi viene preso era tornato per un guanto.",
		"Ho perso qualcosa? Mi pare sempre di aver perso qualcosa. Cammina.",
		"Non si torna indietro a prenderlo. Qualunque cosa sia.",
	},
	["cls.rogue.victory.w34.exit.022"] = {
		"Un momento di pazienza. Se il baccano è arrivato lontano, si vedrà.",
		"Prima torna il silenzio. Poi mi muovo io.",
		"Aspetta. Solo questo: aspetta.",
	},
	["cls.rogue.victory.w34.exit.023"] = {
		"fa i primi passi sul bordo esterno dei piedi, poi li lascia andare come vogliono.",
		"se ne va con l'andatura di chi non ha impegni.",
		"si sposta di lato, un poco a ogni passo, finché quel punto non è semplicemente altrove.",
	},
	["cls.rogue.victory.w34.exit.024"] = {
		"si allontana con un'innocenza tale da allarmare qualsiasi guardia.",
		"prova un'andatura disinvolta. Ci mette troppe ginocchia.",
	},
	["cls.rogue.victory.w34.exit.025"] = {
		"Meglio ricordarselo, questo posto. Se non altro per girarci al largo.",
		"Un punto in più sulla mappa dove passerò a testa bassa.",
	},
	["cls.rogue.victory.w34.exit.026"] = {
		"Di qua. No. Di là.",
		"Destra o sinistra? A sinistra ci sono guai. A destra, spiegazioni.",
		"Va bene qualsiasi direzione. Quella no.",
	},
	["cls.rogue.victory.w34.exit.027"] = {
		"Grazie dell'ospitalità. Scusate per quell'angolo.",
		"Resterei a dare una mano a riordinare, ma no.",
	},
	["cls.rogue.victory.w34.exit.028"] = {
		"Sguardo alto, mani basse, e si cammina.",
		"Dritto fuori, a passo regolare. A chi si incontra, un buongiorno.",
		"Si esce dal davanti. Dal davanti non se lo aspetta nessuno.",
	},
	["cls.rogue.victory.w34.exit.029"] = {
		"Con un chiasso simile, una persona sana di mente sarebbe già lontana. Ottima osservazione.",
		"Perché sono ancora qui? Bella domanda. Saluti.",
		"Me ne vado. Fatto. Quasi.",
	},
	["cls.rogue.victory.w34.exit.030"] = {
		"si ferma al margine di tutto e si volta, come chi teme di aver lasciato il fuoco acceso.",
		"si gira a guardare una volta. Poi un'altra ancora, più breve.",
	},
	["cls.rogue.victory.w34.exit.031"] = {
		"cammina all'indietro per un tratto, per vedere che nulla {g:lo|la} segua.",
		"se ne va al passo, e ogni pochi metri quel passo è un po' più svelto.",
		"fa un breve tratto e si ferma di colpo, caso mai dietro ci fosse un passo di troppo.",
	},
	["cls.rogue.victory.w34.exit.032"] = {
		"gira al largo dal nemico caduto, posando i piedi come un ospite su un pavimento appena lavato.",
		"ci gira intorno, senza scavalcare.",
		"passa accanto al nemico caduto in punta di piedi, senza alcun motivo pratico.",
	},
	["cls.rogue.victory.w34.exit.033"] = {
		"indica da una parte, poi dall'altra, e alla fine dà retta al pollice.",
		"si lecca un dito, lo alza in aria, e parte senza badare al responso.",
	},
	["cls.rogue.victory.w34.fallen.001"] = {
		"Chissà che cosa aveva in mente per dopo. Una cosa da poco, forse: quasi tutti i progetti lo sono.",
		"Aveva in mente un dopo. Anch'io.",
		"Che cosa avresti fatto, dopo?",
	},
	["cls.rogue.victory.w34.fallen.002"] = {
		"Se aveva un nome, non l'ho sentito. Strano, sapere come si batte e non come si chiama.",
		"Il nome, se c'era, se lo tenga.",
		"Mi resta un modo di muoversi. Il nome, no.",
	},
	["cls.rogue.victory.w34.fallen.003"] = {
		"Ha fatto due volte lo stesso errore. La prima l'ho lasciata passare per educazione.",
		"Due volte lo stesso errore. A me serviva la seconda.",
	},
	["cls.rogue.victory.w34.fallen.004"] = {
		"Cerco un motivo per trovare antipatico il mio nemico. Mi farebbe comodo. Finora, nessuno.",
		"Con un po' d'odio sarebbe più semplice. Non ho avuto il tempo.",
		"Che comodità sarebbe stata, odiare.",
	},
	["cls.rogue.victory.w34.fallen.005"] = {
		"Ho pronta una battuta magnifica, e chi doveva offendersi non può più.",
		"L'insulto perfetto mi viene adesso. In ritardo, come sempre.",
		"Una spiritosaggine? No. Lascia stare.",
	},
	["cls.rogue.victory.w34.fallen.006"] = {
		"Non ci si conosceva, eppure per un po' niente al mondo contava più della sua prossima mossa.",
		"Ci ho messo più attenzione di quanta ne metta con chi mi è caro.",
		"Pochi amici hanno avuto tanto da me.",
	},
	["cls.rogue.victory.w34.fallen.007"] = {
		"Due desideri uguali, e uno solo esaudito. Non è successo altro.",
		"Voleva quello che volevo io. Che imbarazzo.",
		"Vincere lo volevano tutte e due le parti. A qualcuno toccava restarci male.",
	},
	["cls.rogue.victory.w34.fallen.008"] = {
		"Se adesso potesse lamentarsi di me, su quasi tutto avrebbe ragione.",
		"Pensi pure di me tutto il male che vuole. Metà sarà vero.",
		"Mi pare di sentirne le lamentele. Giuste, peraltro.",
	},
	["cls.rogue.victory.w34.fallen.009"] = {
		"Una cosa così ci mette parecchio a farsi. Per disfarla mi è bastato il tempo di allacciare uno stivale.",
		"Lunga a farsi, breve a disfarsi. Come quasi tutto.",
	},
	["cls.rogue.victory.w34.fallen.010"] = {
		"Coraggio, o incapacità di fermarsi? Da dove stavo io, parevano la stessa cosa.",
		"Era coraggio? Poteva essere abitudine.",
		"Diciamo coraggio. Ormai non mi costa nulla.",
	},
	["cls.rogue.victory.w34.fallen.011"] = {
		"Mi accorgo che sto per chiedere scusa. A chi, di preciso? E di aver vinto?",
		"Ho le scuse sulla punta della lingua. Che ci restino.",
		"Niente scuse. Confonderebbero solo le cose.",
	},
	["cls.rogue.victory.w34.fallen.012"] = {
		"Meritava un avversario più solenne: un campione, un assedio, un paio di strofe. Ha avuto me.",
		"Tra tutte le fini possibili, io. Che sfortuna.",
		"Mi spiace non essere un drago.",
	},
	["cls.rogue.victory.w34.fallen.013"] = {
		"Di quella cosa so questo: svelta a buttarsi, lenta a riprendersi, finita.",
		"Avevo appena imparato come si muoveva. Studio sprecato.",
	},
	["cls.rogue.victory.w34.fallen.014"] = {
		"Provo a restare in collera. È come tenere il broncio a una sedia.",
		"La mia rabbia voleva litigare e ha trovato chiuso.",
		"E adesso con chi me la prendo?",
	},
	["cls.rogue.victory.w34.fallen.015"] = {
		"Un momento fa era la cosa più pericolosa che conoscessi. Adesso è un aneddoto.",
		"Da minaccia a nota a margine, in un attimo.",
		"Come invecchia in fretta, la paura.",
	},
	["cls.rogue.victory.w34.fallen.016"] = {
		"Qualcuno si accorgerà che manca. Un rivale, magari: i rivali se ne accorgono per primi.",
		"A chi mancherà? Forse a chi ne scappava, per abitudine.",
		"Qualcuno tirerà un sospiro di sollievo. C'è sempre qualcuno.",
	},
	["cls.rogue.victory.w34.fallen.017"] = {
		"Difendeva qualcosa, o era solo malumore? Non lo saprò, e mi infastidisce come un sassolino nello stivale.",
		"Mi sarebbe piaciuto sapere qual era il problema.",
		"Di che si trattava? Chiedere a chi ha perso. Ah.",
	},
	["cls.rogue.victory.w34.fallen.018"] = {
		"Non mi sto vantando. Sto solo nei paraggi, con una certa soddisfazione.",
		"Una parata, allora. Piccolissima, tutta dentro la testa.",
		"Gongolare è brutto. Farò in fretta.",
	},
	["cls.rogue.victory.w34.fallen.019"] = {
		"Tutta quella forza, e niente di meglio su cui spenderla che me.",
		"Tanta energia per un'idea così scadente.",
		"Forza, tanta. E poi?",
	},
	["cls.rogue.victory.w34.fallen.020"] = {
		"Al suo posto avrei smesso molto prima. Non so se mi fa onore.",
		"Io me la sarei filata da un pezzo. A ciascuno i suoi vizi.",
		"Al suo posto? Via di corsa, e da un pezzo.",
	},
	["cls.rogue.victory.w34.fallen.021"] = {
		"Nel bel mezzo, per un istante, quasi mi piaceva. Meglio non guardarci troppo dentro.",
		"Da più lontano ci avrei fatto amicizia.",
		"Simpatia? Non cominciamo.",
	},
	["cls.rogue.victory.w34.fallen.022"] = {
		"Un epitaffio, se serve: non aveva capito l'aria che tirava.",
		"Sulla lapide: andava avanti, più che altro.",
		"Sulla lapide: aveva le sue ragioni, e se le è tenute.",
	},
	["cls.rogue.victory.w34.fallen.023"] = {
		"Era peggio di me? Vorrei che rispondesse qualcuno di neutrale.",
		"Chi aveva ragione? Io ho guardato solo da che parte stavo.",
		"Se l'era cercata? E chi lo chiede?",
	},
	["cls.rogue.victory.w34.fallen.024"] = {
		"Troppo orgoglio per andarsene, a occhio e croce. Conosco il malanno: ne ho un principio anch'io.",
		"Orgoglio, direi. È contagioso.",
	},
	["cls.rogue.victory.w34.fallen.025"] = {
		"Se ha fortuna, non dovrà morire mai più. Del mio secondo giro nessuno mi aveva chiesto niente.",
		"Resta così, se te lo permettono. È una condizione sottovalutata.",
	},
	["cls.rogue.victory.w34.fallen.026"] = {
		"Causa del guasto: io. Lo vorrei segnato sul disegno, con una freccia.",
		"Causa del guasto: statura sottovalutata.",
		"Difetto di progetto: nessuna difesa contro gli gnomi.",
	},
	["cls.rogue.victory.w34.fallen.027"] = {
		"Centinaia di nemici, e ricordo soltanto i più irritanti. Questo me lo ricorderò.",
		"Dopo tanti anni restano in mente solo le seccature. Questa resterà.",
	},
	["cls.rogue.victory.w34.fallen.028"] = {
		"Avevi un pessimo piano e l'hai seguito fino in fondo. Rispetto la seconda parte.",
		"Pessima idea, portata avanti benissimo.",
		"Qual era il piano, di preciso?",
	},
	["cls.rogue.victory.w34.fallen.029"] = {
		"Ti direi che è stata una cosa rapida, ma c'eri anche tu.",
		"Rapida? No. Ma questo lo sai da te.",
	},
	["cls.rogue.victory.w34.fallen.030"] = {
		"Avevo giurato di non gongolare. Ah! Addio giuramento.",
		"Ah! Chiedo scusa, mi è scappato.",
		"Una risata sola, piccola. Ah.",
	},
	["cls.rogue.victory.w34.fallen.031"] = {
		"Ti è piaciuto almeno un pezzetto?",
		"Per un momento potevi vincere tu. Quel momento tienitelo.",
	},
	["cls.rogue.victory.w34.fallen.032"] = {
		"Tanta fretta. Per arrivare dove?",
		"Tutta quella furia, ed ecco dove portava.",
		"Che premura c'era?",
	},
	["cls.rogue.victory.w34.fallen.033"] = {
		"Ho anche pensato di perdere, per cortesia. Un pensiero di passaggio.",
		"Ti avrei fatto vincere, ma l'educazione ha un limite.",
	},
	["cls.rogue.victory.w34.fallen.034"] = {
		"Qui finisce qualunque cosa fosse.",
		"Qui finisce un gran brutto carattere.",
		"Epitaffio: ci ha provato.",
	},
	["cls.rogue.victory.w34.fallen.035"] = {
		"La forza, tua. La furia, tua. Il finale, mio.",
		"Di questo scontro prenditi quasi tutto. Il finale lo tengo io.",
	},
	["cls.rogue.victory.w34.fallen.036"] = {
		"Mi ha dato più guai un laccio di stivale. È una bugia, ma non puoi dimostrarlo.",
		"Nessuna fatica. Mento, e per puro dispetto.",
	},
	["cls.rogue.victory.w34.fallen.037"] = {
		"Avevi coraggio. Volevo che fosse detto ad alta voce, almeno una volta.",
		"Una sciocchezza, sì. Ma con che coraggio.",
		"Coraggio ne avevi. Lo direi a chiunque.",
	},
	["cls.rogue.victory.w34.fallen.038"] = {
		"Mi hai rovinato un ottimo umore. Resta giù e pensaci.",
		"Giù. E non sperare che ti perdoni.",
		"Ero di buonumore, prima di te.",
	},
	["cls.rogue.victory.w34.fallen.039"] = {
		"Hai retto fino in fondo. Tra gli orchi è già un elogio funebre.",
		"Complimento orchesco, per intero: che fatica, con te.",
		"Gli orchi ricordano le teste dure. Ti ricorderò.",
	},
	["cls.rogue.victory.w34.fallen.040"] = {
		"si accovaccia accanto al nemico caduto, come si fa al capezzale di un malato.",
		"si china vicino a chi ha perso, e ci resta un po'.",
	},
	["cls.rogue.victory.w34.fallen.041"] = {
		"allunga una mano come per svegliare il nemico caduto, e si ferma a un dito di distanza.",
		"tiene il palmo sospeso sul nemico caduto, senza toccarlo.",
	},
	["cls.rogue.victory.w34.fallen.042"] = {
		"concede un applauso a chi ha perso: tre battiti, appena udibili.",
		"batte le mani due volte, piano, per l'altra parte.",
	},
	["cls.rogue.victory.w34.fallen.043"] = {
		"borbotta un elogio funebre, breve e poco lusinghiero.",
		"pronuncia un elogio funebre di una parola sola, e non è gentile.",
		"riassume chi ha perso con uno schiocco di lingua.",
	},
	["cls.rogue.victory.w34.fallen.044"] = {
		"fa una boccaccia al nemico caduto, poi la ritira in tutta fretta.",
		"fa la linguaccia a chi ha perso, per un attimo appena.",
	},
	["cls.rogue.victory.w34.fallen.045"] = {
		"aspetta accanto al nemico caduto, finché l'attesa comincia a somigliare a una compagnia.",
		"fa compagnia per un poco a chi ha perso, senza una parola.",
	},
	["cls.rogue.victory.w34.fallen.046"] = {
		"si tiene a un braccio dal nemico caduto. Poi a due.",
		"osserva di sbieco il nemico caduto, ben fuori dalla sua portata.",
		"mantiene da chi ha perso una distanza cortese.",
	},
	["cls.rogue.victory.w34.fallen.047"] = {
		"prova un'espressione solenne per il nemico caduto. Non è della sua misura.",
		"tenta la solennità. Per poco non regge.",
	},
	["cls.rogue.victory.w34.fallen.048"] = {
		"agita un dito verso il nemico caduto: lezione giusta, un po' in ritardo.",
		"sgrida chi ha perso, a dito alzato.",
	},
	["cls.rogue.victory.w34.fallen.049"] = {
		"sputa, ma ben di lato, e senza troppa convinzione.",
		"si volta altrove per sputare, e forse è una cortesia.",
	},
	["cls.rogue.victory.w34.fallen.050"] = {
		"ripete a mezz'aria, piano, l'ultima mossa del nemico, cercando di capire a che servisse.",
		"rifà con una mano l'ultima mossa del nemico, e aggrotta la fronte.",
	},
	["cls.rogue.victory.w34.kit.001"] = {
		"si sfila un guanto e rigira la mano, palmo, dorso, palmo, come un pesce al mercato.",
		"esamina il contenuto di un guanto.",
	},
	["cls.rogue.victory.w34.kit.002"] = {
		"si ritrova il cappuccio girato sotto un orecchio e lo rimette per il verso giusto.",
		"trova il cappuccio appallottolato sotto il mento.",
		"raddrizza a tentoni un cappuccio storto.",
	},
	["cls.rogue.victory.w34.kit.003"] = {
		"Tutto quello che possiedo sta su con lo spago, e lo spago se la cava benissimo.",
		"Spago. Mai in viaggio senza spago.",
		"Bravo spago. Spago fedele.",
	},
	["cls.rogue.victory.w34.kit.004"] = {
		"richiude una borsa rimasta spalancata come una bocca sorpresa.",
		"chiude con due dita una borsa rimasta aperta.",
	},
	["cls.rogue.victory.w34.kit.005"] = {
		"Cos'è stato quello schiocco, nel mezzo? Un osso no. Una cinghia, allora. Quale?",
		"Qualcosa ha ceduto. Ti prego, che sia cuoio.",
	},
	["cls.rogue.victory.w34.kit.006"] = {
		"Un attimo. Lo stivale cerca di andarsene senza di me.",
		"Un momento. Guai con lo stivale.",
		"Questo stivale combatteva per l'altra parte.",
	},
	["cls.rogue.victory.w34.kit.007"] = {
		"tira giù una manica salita fino al gomito, poi il polsino, poi l'altra manica per compagnia.",
		"distende con cura un polsino spiegazzato.",
	},
	["cls.rogue.victory.w34.kit.008"] = {
		"rimette al suo posto una cintura che ha fatto mezzo giro dei fianchi.",
		"riporta la fibbia della cintura dal fianco al davanti.",
		"richiama all'ordine una cintura vagabonda.",
	},
	["cls.rogue.victory.w34.kit.009"] = {
		"Qualcuno ha visto un guanto? Uguale a questo, ma al contrario.",
		"Un guanto. All'arrivo erano due.",
		"Guanto! Vieni, guanto! Niente, non risponde mai.",
	},
	["cls.rogue.victory.w34.kit.010"] = {
		"infila un laccio ribelle nello stivale con la punta di un dito, con la fretta di chi nasconde un biglietto.",
		"rimbocca un laccio sfuggito, nodo compreso.",
		"ricaccia giù un laccio penzolante, dove non farà inciampare nessuno.",
	},
	["cls.rogue.victory.w34.kit.011"] = {
		"posa un ginocchio a terra e raccoglie quel che è caduto: un tappo, un pezzo di gesso, un bottone spaiato.",
		"raccatta un bottone, lo confronta con i propri e lo tiene lo stesso.",
		"raccoglie tre cosette cadute e ne mette via quattro.",
	},
	["cls.rogue.victory.w34.kit.012"] = {
		"si toglie dalla spalla una scheggia di chissà cosa, la valuta e la lancia via.",
		"si trova un pezzetto di scontro attaccato alla manica e lo stacca a braccio teso.",
		"si toglie dalla manica un avanzo di scontro.",
	},
	["cls.rogue.victory.w34.kit.013"] = {
		"ripone l'arma, sbaglia di un dito, e la ripone come si deve.",
		"sistema l'arma al secondo tentativo e si raddrizza un poco.",
		"manca il passante della cintura. Poi lo trova.",
	},
	["cls.rogue.victory.w34.kit.014"] = {
		"stappa la borraccia, si sciacqua una mano e la richiude senza bere.",
		"si fa scorrere un po' d'acqua sulle nocche, non di più.",
		"spende due gocce d'acqua per un pollice sporco.",
	},
	["cls.rogue.victory.w34.kit.015"] = {
		"Avevo legato tutto quanto, tranne l'unica cosa che mi serviva.",
		"Tutto ben legato, meno quello che contava.",
	},
	["cls.rogue.victory.w34.kit.016"] = {
		"Se n'è andato il bottone di riserva. E lo stavo già usando.",
		"Un bottone in meno. Ci tenevo.",
		"Perso un bottone, vinto lo scontro. Brucia di più il bottone.",
	},
	["cls.rogue.victory.w34.kit.017"] = {
		"cerca sotto l'ascella una cinghia sfilata, a tentoni e con parecchie smorfie.",
		"pesca sotto un braccio una cinghia dispersa e la tira a riva.",
	},
	["cls.rogue.victory.w34.kit.018"] = {
		"Questa borsa era chiusa. L'ho chiusa io. Borsa, spiegati.",
		"Quella borsa l'ho chiusa di persona. Lei nega.",
	},
	["cls.rogue.victory.w34.kit.019"] = {
		"riannoda il cordino di una borsa con una mano sola, e male: l'altra non vuole lasciare l'arma.",
		"annoda un cordino con una mano sola e lo sfida ad allentarsi.",
		"stringe un nodo con il pollice e i denti.",
	},
	["cls.rogue.victory.w34.kit.020"] = {
		"si sfila uno stivale, fa cadere un sassolino e lo guarda malissimo.",
		"svuota lo stivale di un sasso minuscolo e molto ostinato.",
		"saltella su un piede a caccia di un sassolino nell'altro stivale.",
	},
	["cls.rogue.victory.w34.kit.021"] = {
		"Ho cercato nella borsa sbagliata, prima. Quella che conta va messa dove la mano la cerca.",
		"La mano è andata a sinistra, la borsa era a destra. Una delle due si sposta.",
		"Borsa sbagliata. Due volte. Scambiale.",
	},
	["cls.rogue.victory.w34.kit.022"] = {
		"infila un dito intero in un buco nuovo della manica e lo fa ballare.",
		"segue con l'unghia uno strappo nella stoffa, fin dove finisce.",
		"prende le misure a un buco nuovo nella manica.",
	},
	["cls.rogue.victory.w34.kit.023"] = {
		"sposta un pacchetto da sinistra a destra, gli dà un colpetto e lo rimette a sinistra.",
		"scambia di posto due borse, guarda il risultato e le scambia indietro.",
		"riordina la cintura e torna al punto di partenza.",
	},
	["cls.rogue.victory.w34.kit.024"] = {
		"riavvolge sull'impugnatura un capo di corda allentato e ci tiene sopra il pollice finché non sta giù.",
		"rifà tre giri stretti di corda sull'impugnatura.",
		"ripreme al suo posto un lembo di cuoio che si stacca dall'impugnatura.",
	},
	["cls.rogue.victory.w34.kit.025"] = {
		"intreccia le dita guantate e spinge finché il cuoio non si assesta.",
		"si tira i guanti per l'orlo: sinistro, destro, sinistro.",
		"fa aderire un guanto fra le dita, piega per piega.",
	},
	["cls.rogue.victory.w34.kit.026"] = {
		"Buoni stivali, questi. Andavano dove dovevo andare io, un po' prima di me.",
		"Stivali giudiziosi: si sono mossi per primi.",
		"Spendete per gli stivali. Risparmiate sul cappello.",
	},
	["cls.rogue.victory.w34.kit.027"] = {
		"scuote ogni borsa vicino all'orecchio, finché non trova quella che tintinna.",
		"infila uno straccio nella borsa che non voleva saperne di tacere.",
		"scuote una borsa, ascolta, e la guarda con severità.",
	},
	["cls.rogue.victory.w34.kit.028"] = {
		"si rimbocca la camicia con la mano piatta, per tutto il giro della cintura.",
		"ricaccia la camicia nella cintura in quattro colpi svelti.",
	},
	["cls.rogue.victory.w34.kit.029"] = {
		"Questi guanti ormai sono più rammendo che guanto, eppure rinuncerei prima agli stivali.",
		"Più rammendi che guanti. Ma restano.",
	},
	["cls.rogue.victory.w34.kit.030"] = {
		"srotola una striscia di tela, tocca a uno a uno gli arnesi che contiene e la riavvolge stretta.",
		"apre un rotolo di tela, trova pieno ogni passante e lo richiude.",
		"passa in rassegna con la punta di un dito una fila di piccoli arnesi.",
	},
	["cls.rogue.victory.w34.kit.031"] = {
		"pulisce l'impugnatura con uno straccio, lo straccio sui calzoni e i calzoni con lo straccio.",
		"strofina l'impugnatura, poi cerca qualcosa su cui strofinare lo straccio.",
		"trova l'ultimo angolo pulito di uno straccio e lo consuma.",
	},
	["cls.rogue.victory.w34.kit.032"] = {
		"Ago, refe, pazienza. Ne ho due su tre.",
		"Ago storto. Ecco spiegati i rammendi.",
		"Questo strappo vuole l'ago. E anche il suo vicino.",
	},
	["cls.rogue.victory.w34.kit.033"] = {
		"tira su il cappuccio, scopre un orecchio rimasto fuori e ricomincia.",
		"sposta il cappuccio avanti, indietro, poi avanti di un dito.",
	},
	["cls.rogue.victory.w34.kit.034"] = {
		"Lacci, cintura, guanti, la borsa buona, la borsa brutta. E quella cosa nella fodera. Presenti.",
		"C'è tutto, lanugine compresa.",
	},
	["cls.rogue.victory.w34.kit.035"] = {
		"trova in una borsa un pezzo di pane schiacciato e prova a ridargli forma.",
		"scarta un tozzo di pane spiaccicato, lo rimodella e lo riavvolge con dignità.",
		"solleva una fetta di pane ridotta a una tegola.",
	},
	["cls.rogue.victory.w34.kit.036"] = {
		"si aggiusta lo zaino in spalla, sente scivolare il contenuto e lo riaggiusta dall'altra parte.",
		"dà colpetti allo zaino finché quello che c'è dentro non smette di scivolare.",
		"raddrizza uno zaino storto con un colpo d'anca.",
	},
	["cls.rogue.victory.w34.kit.037"] = {
		"Gocciola qualcosa. La borraccia. Meno male, solo la borraccia.",
		"Quella macchia bagnata è la borraccia. Ho controllato.",
		"Gocciola? È la borraccia. Spero sia la borraccia.",
	},
	["cls.rogue.victory.w34.kit.038"] = {
		"Gli stivali stringono. Mai durante, sempre dopo, quando hanno la mia attenzione.",
		"I miei stivali si lamentano solo se hanno un pubblico.",
	},
	["cls.rogue.victory.w34.kit.039"] = {
		"Se qualcosa rotola, è mio. Tondo, d'ottone, caro ricordo.",
		"È rotolato via qualcosa di mio. Occhio ai piedi.",
		"Nessuno si muova. Mi è caduta una cosa.",
	},
	["cls.rogue.victory.w34.kit.040"] = {
		"Una fibbia dopo l'altra. Senza fretta: è la parte che mi riesce meglio.",
		"Prima le fibbie. Il mondo aspetti.",
	},
	["cls.rogue.victory.w34.kit.041"] = {
		"I tagliaborse dicono che un laccio sciolto nello scontro va rifatto con la mano sbagliata. Lo rifaccio male, per prudenza.",
		"Nodo con la mano sbagliata, porta bene. Lo giurano i tagliaborse.",
	},
	["cls.rogue.victory.w34.parting.001"] = {
		"Tra una settimana non me ne ricorderò. È questa, credo, la vera scortesia.",
		"Per quanto me ne ricorderò? Meno del dovuto.",
		"Ricordatela, questa. Almeno provaci.",
	},
	["cls.rogue.victory.w34.parting.002"] = {
		"Se dovevo qualcosa, ho pagato. Se qualcosa era dovuto a me, lascio perdere.",
		"Pari. Non starò a discutere sugli spiccioli.",
		"Un debito chiuso. Di chi, non saprei.",
	},
	["cls.rogue.victory.w34.parting.003"] = {
		"Tra contrabbandieri si usa fare un complimento a chi perde, se no ti viene dietro. Allora: splendida testardaggine.",
		"Un complimento, all'uso dei contrabbandieri: bel fegato.",
	},
	["cls.rogue.victory.w34.parting.004"] = {
		"Una parte di me sorveglia ancora ogni sua mossa. Bisognerà avvisarla.",
		"Un angolo della testa fa ancora la guardia. Può smontare.",
		"Posso smettere di indovinarne le mosse. Tra un attimo.",
	},
	["cls.rogue.victory.w34.parting.005"] = {
		"Un litigio in meno al mondo. Il mondo non ci farà caso: ne sforna a carrettate.",
		"Al mondo manca un litigio. Ha le scorte.",
	},
	["cls.rogue.victory.w34.parting.006"] = {
		"Che si dice in questi casi? Addio suona falso, e alla malora suona come me.",
		"Addio è troppo solenne, tanti saluti troppo sincero.",
		"Un saluto semplice, e via.",
	},
	["cls.rogue.victory.w34.parting.007"] = {
		"Ci penserò per dieci passi. Dopo, ho altro a cui pensare.",
		"Dieci passi di pensieri. Mi pare generoso.",
		"Cambia argomento. Su, uno qualunque.",
	},
	["cls.rogue.victory.w34.parting.008"] = {
		"Se c'è un posto per le cose così, spero sia spazioso e ben lontano da me.",
		"Ovunque finiscano cose del genere, che ci sia spazio.",
		"Che capiti in un posto noioso e tranquillo.",
	},
	["cls.rogue.victory.w34.parting.009"] = {
		"La luce di Elune tocca anche chi perde. Il meno che possa fare è scansarmi.",
		"Elune bada anche a chi perde. La lascio fare.",
	},
	["cls.rogue.victory.w34.parting.010"] = {
		"In qualunque villaggio umano suonerebbero un rintocco, anche per chi non conoscono. Io offro un colpo di tosse.",
		"Niente campana. Lascio un silenzio al posto del rintocco.",
	},
	["cls.rogue.victory.w34.parting.011"] = {
		"Un discorso? No, sarebbe infierire.",
		"Ne hai già passate abbastanza. Il discorso te lo risparmio.",
		"Discorso annullato.",
	},
	["cls.rogue.victory.w34.parting.012"] = {
		"Se stai fingendo, complimenti. Continua così.",
		"È tutta scena? Allora recita fino in fondo.",
		"Molto convincente. Resta così.",
	},
	["cls.rogue.victory.w34.parting.013"] = {
		"Qualunque fosse la questione, l'ultima parola è tua. Aspetto.",
		"Ti lascio l'ultima parola. Prego. No?",
	},
	["cls.rogue.victory.w34.parting.014"] = {
		"Non mi dispiace e non mi rallegra. Fanne quello che vuoi.",
		"Né pentimento né festa. La verità te la devo.",
	},
	["cls.rogue.victory.w34.parting.015"] = {
		"Piano. Il peggio è passato.",
		"È finita. Puoi smettere di provarci.",
		"Lascia andare, adesso. È tutto qui.",
	},
	["cls.rogue.victory.w34.parting.016"] = {
		"Tra te e me i conti sono chiusi. Non mandare nessuno a discuterne.",
		"Conti chiusi. Niente cugini, per favore.",
	},
	["cls.rogue.victory.w34.parting.017"] = {
		"Buon viaggio, dovunque vadano i guai come te.",
		"Buon viaggio. Sempre dritto, immagino.",
		"Vai piano, di là.",
	},
	["cls.rogue.victory.w34.parting.018"] = {
		"Ti proporrei una stretta di mano, ma il momento mi pare passato.",
		"Tardi per fare amicizia, suppongo.",
	},
	["cls.rogue.victory.w34.parting.019"] = {
		"Se di là incontri qualcuno che ce l'ha con me, metti una buona parola.",
		"Se di là ti chiedono di me, resta sul vago.",
	},
	["cls.rogue.victory.w34.parting.020"] = {
		"Quello che eri, lo eri per intero. Riesce a pochi.",
		"In te non c'era niente a metà. Addio.",
	},
	["cls.rogue.victory.w34.parting.021"] = {
		"Io ho ancora da camminare. Tu, temo, sei a destinazione.",
		"La tua strada è finita. La mia, ahimè, no.",
		"Beata sorte, la tua. Basta camminare.",
	},
	["cls.rogue.victory.w34.parting.022"] = {
		"Un boccale alla tua, se mi ricordo. E dei boccali mi ricordo.",
		"La prima birra è per te. La bevo io, s'intende.",
	},
	["cls.rogue.victory.w34.parting.023"] = {
		"Senza rancore. Se i loa chiedono, dirò che avevi la testa dura.",
		"Di' ai loa che eri una bella rogna.",
	},
	["cls.rogue.victory.w34.parting.024"] = {
		"prepara un addio, lo accorcia, lo accorcia di più, e alla fine resta un grugnito.",
		"fa stare un addio intero in un grugnito.",
		"saluta brontolando.",
	},
	["cls.rogue.victory.w34.parting.025"] = {
		"se ne va, torna per un'ultima occhiata, e stavolta se ne va davvero.",
		"fa qualche passo, si ferma, e torna dal nemico caduto a riprendere qualcosa che poi non riprende.",
	},
	["cls.rogue.victory.w34.parting.026"] = {
		"rivolge al nemico caduto l'inchino più piccolo che si possa ancora chiamare così.",
		"si inchina a chi ha perso. Un dito, a dir tanto.",
	},
	["cls.rogue.victory.w34.parting.027"] = {
		"disegna nell'aria, sopra il nemico caduto, una porticina, e la chiude.",
		"fa il gesto di chiudere una porta, piano, per non svegliare niente.",
	},
	["cls.rogue.victory.w34.parting.028"] = {
		"mormora al nemico caduto qualcosa che potrebbe essere un grazie, o un conto da saldare.",
		"dice grazie, a voce bassissima, a chi non può più sentire.",
	},
	["cls.rogue.victory.w34.parting.029"] = {
		"distoglie lo sguardo per {g:primo|prima}, e pare meravigliarsi che si possa.",
		"è {g:il primo|la prima} a guardare altrove.",
	},
	["cls.rogue.victory.w34.parting.030"] = {
		"si porta due dita alla fronte, verso il nemico caduto: un saluto, o forse un prurito.",
		"saluta chi ha perso, o si gratta la fronte.",
	},
	["cls.rogue.victory.w34.parting.031"] = {
		"fa i primi passi all'indietro, e solo dopo si fida a voltarsi.",
		"indietreggia, si ferma, e solo allora si gira.",
	},
	["cls.rogue.victory.w34.parting.032"] = {
		"gira al largo dal nemico caduto, come da una vernice fresca.",
		"fa spazio a chi ha perso, come a qualcuno che dorme su una panca.",
	},
	["cls.rogue.victory.w34.tale.001"] = {
		"Roba di un attimo, dirò. È stato un attimo bello lungo.",
		"'Un colpo solo', racconterò. Uno, e poi qualche altro.",
		"In un batter d'occhio. Un occhio lento.",
	},
	["cls.rogue.victory.w34.tale.002"] = {
		"mostra con le mani quant'era grosso, riflette, e le allontana ancora un poco.",
		"disegna nell'aria la stazza dell'avversario, con una certa generosità.",
	},
	["cls.rogue.victory.w34.tale.003"] = {
		"I nomi che tutti conoscono sono quelli di chi si è fatto prendere. I bravi sono un vuoto nella conversazione.",
		"Le canaglie famose sono quasi sempre quelle acciuffate.",
		"Dei prudenti non canta nessuno.",
	},
	["cls.rogue.victory.w34.tale.004"] = {
		"Qualcuno se ne prenderà il merito. Prego. Insieme, si prende anche i nemici.",
		"Vuoi il merito? Tieni. I rancori sono compresi.",
		"Cedo merito, quasi nuovo, a chi ne abbia cura.",
	},
	["cls.rogue.victory.w34.tale.005"] = {
		"Per una volta vorrei il merito senza le domande che si porta dietro.",
		"Voglio che si sappia. Solo non chi, né dove, né come.",
		"Lodatemi pure. In forma anonima.",
	},
	["cls.rogue.victory.w34.tale.006"] = {
		"Io? Per lo più stavo lì, e ho avuto fortuna.",
		"Ma figuriamoci, io non ho fatto quasi nulla. A cadere ha pensato lui.",
		"Fortuna. Solo fortuna. Scrivetelo.",
	},
	["cls.rogue.victory.w34.tale.007"] = {
		"Pensino pure che sia fortuna. Nessuno si prepara con cura contro chi ha solo fortuna.",
		"La modestia mi costa un po' d'orgoglio e mi risparmia parecchi rivali.",
		"Mi sottovalutano. Che riposo.",
	},
	["cls.rogue.victory.w34.tale.008"] = {
		"accenna un inchino modesto e, a metà strada, finge di cercare qualcosa per terra.",
		"respinge con un gesto cortese un complimento che non è arrivato.",
	},
	["cls.rogue.victory.w34.tale.009"] = {
		"Quando arriverà in taverna, questa avrà sei nemici, e uno sputerà fuoco.",
		"Altri tre racconti e gli spuntano le ali.",
		"Era enorme, diranno. E con le corna.",
	},
	["cls.rogue.victory.w34.tale.010"] = {
		"Non era paura. Era attenzione, per un po', moltissima.",
		"Non era uno strillo. Era tattica, detta forte.",
		"Non mi sono {g:agitato|agitata}. Avevo fretta in più direzioni.",
	},
	["cls.rogue.victory.w34.tale.011"] = {
		"Avevo tutto sotto controllo fin dall'inizio. Quasi dall'inizio. Da un certo punto in mezzo.",
		"Era tutto previsto. Altri due racconti e ci credo anch'io.",
		"L'ho fatto apposta, naturalmente.",
	},
	["cls.rogue.victory.w34.tale.012"] = {
		"Alla fine ci voleva una battuta memorabile. Nel racconto, ci sarà.",
		"Battute brillanti: nessuna. La aggiungo poi.",
		"Qui ci va qualcosa di spiritoso.",
	},
	["cls.rogue.victory.w34.tale.013"] = {
		"Valeva la pena sentire anche la sua campana. Chi cade ha sempre visto un altro scontro.",
		"A me resta la parola. Mi sembra una vincita enorme.",
	},
	["cls.rogue.victory.w34.tale.014"] = {
		"A un certo punto ho detto 'scusa'. Nel racconto non ci sarà.",
		"Lo 'scusa' si taglia. Però l'ho detto.",
	},
	["cls.rogue.victory.w34.tale.015"] = {
		"canticchia due battute di un motivo eroico e lo tronca prima del ritornello.",
		"attacca una marcia trionfale, se ne accorge, e la trasforma in un colpo di tosse.",
	},
	["cls.rogue.victory.w34.tale.016"] = {
		"Niente ballate, per favore. Non c'è rima per quello che ho fatto.",
		"Se ci scappa una canzone, cambiate protagonista.",
		"Risparmiatemi il liuto.",
	},
	["cls.rogue.victory.w34.tale.017"] = {
		"Basta che ti chiamino eroe una volta, e da lì in poi te lo chiedono gratis.",
		"Agli eroi si dice grazie. Alle canaglie si dà una paga. So dove stare.",
		"Eroe? E quanto ci si rimette?",
	},
	["cls.rogue.victory.w34.tale.018"] = {
		"Un briciolo di timore che mi preceda risparmierebbe fatica a tutti.",
		"Una diceria è un cane da guardia che costa poco: gli dai da mangiare una volta e abbaia per un pezzo.",
		"Il prossimo scontro lo vincano i pettegolezzi.",
	},
	["cls.rogue.victory.w34.tale.019"] = {
		"Fatti temere, consigliano. Poi entri, le voci si spengono, e ti siedi per conto tuo.",
		"Il timore ti libera subito un tavolo. Con tutte le sedie.",
	},
	["cls.rogue.victory.w34.tale.020"] = {
		"Se proprio devo finire su un avviso, spero che sbaglino il nome.",
		"'Ricercare', va bene. 'Pessimo carattere', quello lo contesto.",
		"La mia descrizione la diano pure. Non ha niente di speciale.",
	},
	["cls.rogue.victory.w34.tale.021"] = {
		"Il mezzo l'ho già perso. Ho un inizio, una fine, e un buco in cui posso mettere quello che voglio.",
		"Dopo il secondo passo, cos'ho fatto? Sul serio?",
		"E poi? No, davvero: e poi?",
	},
	["cls.rogue.victory.w34.tale.022"] = {
		"A forza di raccontarla, una cosa, ti resta in mente solo il racconto. Questa è meglio non dirla.",
		"Questa non la racconto. Vorrei che restasse vera.",
	},
	["cls.rogue.victory.w34.tale.023"] = {
		"In tanti anni ne ho raccontate così tante che qualcuna, forse, è capitata a un altro.",
		"Anni di racconti. Quali saranno successi?",
	},
	["cls.rogue.victory.w34.tale.024"] = {
		"rifà lo scontro con due dita sull'avambraccio, saltando il punto in cui un dito è inciampato.",
		"fa duellare due dita su una manica, poi le separa.",
	},
	["cls.rogue.victory.w34.tale.025"] = {
		"La morale? Attenti a dove vi mettete.",
		"Ai piccoli direi: i giochi si prestano. Non c'entra niente, ma è più carino.",
	},
	["cls.rogue.victory.w34.tale.026"] = {
		"Per chi beve: un duello. Per l'esattore: una perdita. Per me: la verità, a lume basso.",
		"Una versione per l'osteria, una per la legge. Occhio a non scambiarle.",
	},
	["cls.rogue.victory.w34.tale.027"] = {
		"Chiedetemelo più tardi. Per allora avrò qualcosa di meglio.",
		"Non è pronta da raccontare. Manca il sale.",
		"Pazienza. Sta ancora migliorando.",
	},
	["cls.rogue.victory.w34.tale.028"] = {
		"pronuncia a mezza voce una frase solenne, fa una smorfia, e la accorcia della metà.",
		"prova una posa fiera, giusto il tempo di sentirsi {g:ridicolo|ridicola}.",
		"prova un mento da eroe, e se ne pente.",
	},
	["cls.rogue.victory.w34.tale.029"] = {
		"Che resti agli atti: è opera mia. Non ci sono atti? Tanto di guadagnato.",
		"Sono {g:stato|stata} io! Anzi, come non detto.",
		"Roba mia. Tutta farina del mio sacco. Parlate piano.",
	},
	["cls.rogue.victory.w34.tale.030"] = {
		"Se qualcuno ha dato una mano, il merito è tutto suo. Mettetelo per iscritto.",
		"Avanzano dei complimenti? A chi ha aiutato.",
	},
	["cls.rogue.victory.w34.tale.031"] = {
		"Sfoltisci. Via le imprecazioni. Via lo scivolone. Che resta? Una bugia ben fatta, di quattro parole.",
		"Taglia, taglia, taglia. Quattro parole, tutte pulite.",
	},
	["cls.rogue.victory.w34.tale.032"] = {
		"Vi spiegherei come ho fatto, ma mi servono un disegno e una scusa migliore.",
		"Come? Non chiedetelo a me. Avevo da fare.",
	},
	["cls.rogue.victory.w34.tale.033"] = {
		"Com'è andata, da me non lo saprà nessuno. È l'unica sepoltura che posso offrire: una bocca chiusa.",
		"Di com'è finita non dirò niente. Glielo devo.",
	},
	["cls.rogue.victory.w34.tale.034"] = {
		"Si dica pure che ho vinto. Purché non sia io a dirlo.",
		"La faccenda è chiusa. I particolari vanno a riposo.",
		"Versione ufficiale: è finita.",
	},
	["cls.rogue.victory.w34.tale.035"] = {
		"La versione vera la affiderei a una persona sola. Sto ancora decidendo quale.",
		"Quella vera va a un paio d'orecchie soltanto. O a nessuno.",
	},
	["cls.rogue.victory.w34.tale.036"] = {
		"spiega sottovoce tutta la faccenda ai propri stivali, che la prendono bene.",
		"confida qualcosa alla punta di uno stivale, poi stringe forte i lacci.",
	},
	["cls.rogue.victory.w34.tale.037"] = {
		"Che si sappia in giro, e che si chiedano quanto mi sono {g:trattenuto|trattenuta}.",
		"Spargete la voce, su. La calma che ne viene mi farà comodo.",
		"Raccontatela a gran voce, e peggio di com'è andata.",
	},
	["cls.rogue.victory.w34.tale.038"] = {
		"Né un nome, né un segno, né un vanto. L'opera c'è lo stesso, e so di chi è.",
		"Senza firma. Ma mia.",
	},
	["cls.rogue.victory.w34.tale.039"] = {
		"Quanti erano? Dite 'parecchi'. Sono sempre parecchi.",
		"'Parecchi.' Che bella parola. Nessuno va mai a contare.",
	},
	["cls.rogue.victory.w34.tale.040"] = {
		"comincia a raccontarla dal principio, aggrotta la fronte, e riparte da molto più avanti.",
		"arriva fino a 'immaginatevi la scena' e, con saggezza, si ferma lì.",
		"attacca con un 'dunque', e lì lo lascia.",
	},
	["cls.rogue.victory.w34.tale.041"] = {
		"La racconterò come una lezione. Dentro una lezione ci nascondi qualsiasi pasticcio.",
		"Un pasticcio, raccontato con calma, passa per un metodo.",
		"Era bravura? Nel racconto, sì.",
	},
	["cls.rogue.victory.w34.tale.042"] = {
		"firma nell'aria con uno svolazzo, poi cancella tutto con cura.",
		"comincia a incidere una tacca sull'impugnatura, e la lascia a metà.",
	},
	["cls.rogue.victory.w34.tale.043"] = {
		"In una lettera scriverei: 'Qualche noia, ormai passata'. Poi chiederei delle galline.",
		"Carissimi, io sto bene. La controparte meno.",
	},
	["cls.rogue.victory.w34.trace.001"] = {
		"A cosa penserebbe un estraneo, vedendo tutto questo? Ai soldi. Si pensa sempre ai soldi.",
		"Chi trova questo dirà che c'era di mezzo un debito.",
	},
	["cls.rogue.victory.w34.trace.002"] = {
		"Tra un cucchiaio che cade e un'incudine che cade, direi un armadio.",
		"Quanto rumore ho fatto? Più di uno starnuto, meno di un matrimonio.",
	},
	["cls.rogue.victory.w34.trace.003"] = {
		"Doveva essere una cosa più discreta.",
		"Nella mia testa faceva molto meno chiasso.",
		"Un capolavoro di delicatezza. L'avranno sentito solo nel regno accanto.",
	},
	["cls.rogue.victory.w34.trace.004"] = {
		"resta immobile finché i piccoli rumori non tornano, uno dopo l'altro.",
		"non muove un muscolo e ascolta tutto ciò che lo scontro aveva coperto.",
	},
	["cls.rogue.victory.w34.trace.005"] = {
		"Potrei farlo sembrare un incidente. Già, ma che razza di incidente?",
		"Un incidente, diranno. Lungo, ostinato e in più atti.",
		"Una brutta caduta? Così brutta non esiste.",
	},
	["cls.rogue.victory.w34.trace.006"] = {
		"Attenzione a dove mettete i piedi, se c'è qualcuno.",
		"A chi troverà tutto questo: chiedo scusa per le condizioni.",
	},
	["cls.rogue.victory.w34.trace.007"] = {
		"raccoglie un pezzetto di qualcosa, lo studia e lo rimette esattamente com'era.",
		"rivolta una scheggia con la punta del piede, poi la rigira con cura dal verso giusto.",
	},
	["cls.rogue.victory.w34.trace.008"] = {
		"Chi ha sentito, adesso sta decidendo. Le persone di buon senso hanno già cambiato direzione.",
		"Mi preoccupano i curiosi. I prudenti, a quel baccano, se ne sono andati.",
	},
	["cls.rogue.victory.w34.trace.009"] = {
		"Ho gridato? Ho il brutto sospetto di aver gridato.",
		"A un certo punto qualcuno ha urlato, e la rosa dei sospetti è piuttosto ristretta.",
	},
	["cls.rogue.victory.w34.trace.010"] = {
		"Dai segni si direbbe che ho esitato. Lì, prima di girare. Io non me ne ricordo.",
		"Leggere i propri segni è come rileggere le proprie lettere: un po' ci si vergogna.",
	},
	["cls.rogue.victory.w34.trace.011"] = {
		"Segni in tondo, due giri completi. Un segugio penserebbe a due ubriachi e una botte.",
		"A giudicare dai segni, di me ce n'erano almeno cinque.",
	},
	["cls.rogue.victory.w34.trace.012"] = {
		"A mettere troppo in ordine, è l'ordine che fa la spia. Un po' di disordine ci vuole.",
		"Un posto senza un segno mette la pulce nell'orecchio a chiunque.",
		"Qualcosa lascialo storto. Lo storto sembra vero.",
	},
	["cls.rogue.victory.w34.trace.013"] = {
		"cancella un segno col tallone, controlla il risultato, e adesso i segni sono due.",
		"strofina un segno finché non sembra lasciato da qualcuno molto più grosso.",
	},
	["cls.rogue.victory.w34.trace.014"] = {
		"si china e guarda per terra di taglio, come farebbe un segugio.",
		"si accovaccia e legge i segni da sinistra a destra, come una pagina.",
	},
	["cls.rogue.victory.w34.trace.015"] = {
		"Cosa c'era di rotto prima che arrivassi io? Dovevo guardarci prima.",
		"Metà di questo disastro forse non è roba mia.",
		"Quello era già storto?",
	},
	["cls.rogue.victory.w34.trace.016"] = {
		"L'occhio lo inganno, l'orecchio anche. Un segugio sospirerebbe e punterebbe dritto su di me.",
		"Il guaio sono i nasi. In punta di piedi, un naso non lo freghi.",
	},
	["cls.rogue.victory.w34.trace.017"] = {
		"C'è il silenzio vuoto, e c'è quello che ti ascolta a sua volta.",
		"Ha taciuto tutto insieme a me. Non mi piace.",
		"Che silenzio è, questo? Quello vuoto o l'altro?",
	},
	["cls.rogue.victory.w34.trace.018"] = {
		"Era un mobile. Per chi avesse sentito: un mobile.",
		"È caduta una credenza. Grossa. Parecchie volte.",
	},
	["cls.rogue.victory.w34.trace.019"] = {
		"osserva con grande interesse tutto ciò che c'è intorno al nemico caduto, tranne il nemico.",
		"guarda la scena da un lato, poi dall'altro, come un quadro appeso un po' storto.",
	},
	["cls.rogue.victory.w34.trace.020"] = {
		"Zitti. Ero io?",
		"Un momento. Ascolta. No, è sparito.",
		"E questo cos'era? Ditemi che era l'eco.",
	},
	["cls.rogue.victory.w34.trace.021"] = {
		"È l'eco, di sicuro. Di solito l'eco non ha i piedi.",
		"L'eco ritorna. Non si avvicina.",
	},
	["cls.rogue.victory.w34.trace.022"] = {
		"Se al venti non è arrivato nessuno, non arriva nessuno. Ventuno. Ventidue, per educazione.",
		"Diciotto. Diciannove. Nessuno. Che maleducati.",
	},
	["cls.rogue.victory.w34.trace.023"] = {
		"Segni così piccoli per una cosa così grande. Bastano pochi passanti e non ci saranno più.",
		"Due graffi per terra. Una fine non lascia altro.",
	},
	["cls.rogue.victory.w34.trace.024"] = {
		"Spero che lo trovi qualcuno che ha visto di peggio.",
		"Che non ci passi per primo un bambino. Meglio una persona burbera, di stomaco forte.",
		"Chiunque passi di qui, speriamo che non si impressioni facilmente.",
	},
	["cls.rogue.victory.w34.trace.025"] = {
		"Lasciamo tutto così. Che lo leggano.",
		"Che lo trovino, e si domandino quanti ero.",
		"Non tocco niente. Questo vale come avviso.",
	},
	["cls.rogue.victory.w34.trace.026"] = {
		"A metà della faccenda è rotolato via qualcosa. L'ho sentito fermarsi. Dove?",
		"Cos'era che rotolava? Ci penserò per una settimana.",
		"È rotolato qualcosa. Spero non di mio.",
	},
	["cls.rogue.victory.w34.trace.027"] = {
		"Cos'ho rovesciato? No, non voglio saperlo.",
		"Se quello era prezioso, era già così.",
	},
	["cls.rogue.victory.w34.trace.028"] = {
		"si blocca con un piede a mezz'aria, ascolta, e solo allora lo posa.",
		"alza un dito per chiedere silenzio, non si sa bene a chi.",
		"si ferma a metà passo e ascolta.",
	},
	["cls.rogue.victory.w34.trace.029"] = {
		"Difficile sentire se arrivano guai, con questo fiatone.",
		"Zitti, polmoni. Sto cercando di ascoltare.",
		"Se smettessi di sbuffare, forse verrei a sapere qualcosa.",
	},
	["cls.rogue.victory.w34.trace.030"] = {
		"Passi. No, è il mio cuore che fa scena.",
		"C'è qualcuno che corre? Ah. È il mio polso.",
	},
	["cls.rogue.victory.w34.trace.031"] = {
		"compie un lento giro su di sé, poi un altro nel verso opposto.",
		"controlla prima i margini, e il centro per ultimo.",
	},
	["cls.rogue.victory.w34.trace.032"] = {
		"Le guardie guardano sempre al centro. Dunque i bordi. Tieniti sui bordi.",
		"La gente fissa ciò che è caduto, quasi mai chi si allontana.",
	},
	["cls.rogue.victory.w34.trace.033"] = {
		"Ho girato a sinistra. Giro sempre a sinistra. Un giorno qualcuno se lo segnerà.",
		"Le mie abitudini sono sparse dappertutto.",
		"La solita giravolta. Comincio a essere leggibile.",
	},
	["cls.rogue.victory.w34.trace.034"] = {
		"Dignitoso, quell'urlo. Molto dignitoso.",
		"Se avete sentito uno strillo, non ero io.",
	},
	["cls.rogue.victory.w34.trace.035"] = {
		"raddrizza una sola cosetta in mezzo a tutto quel disastro, e la rimira.",
		"rimette in piedi una cosa caduta. Quella ricade.",
	},
	["cls.rogue.victory.w34.trace.036"] = {
		"Se c'è chi ascolta, la smetta.",
		"Chi sta lì rannicchiato ci resti pure. Conviene a tutti.",
		"Ti sento, sai, mentre non fai rumore.",
	},
	["cls.rogue.victory.w34.trace.037"] = {
		"Troppa stanchezza per coprire qualcosa. Resti com'è caduto.",
		"Dovrei sistemare un po'. La schiena vota contro.",
		"Mettere in ordine? Con queste ginocchia?",
	},
	["cls.rogue.victory.w34.trace.038"] = {
		"Se mi pagassero per scoprire chi è stato, comincerei da me. Chiedendo un anticipo.",
		"Sospettati: uno. Purtroppo.",
	},
	["cls.rogue.victory.w34.trace.039"] = {
		"È caduto qualcosa. Fine del rapporto.",
		"La spiegazione pigra: un piede in fallo. Evviva i pigri.",
		"Cause naturali. Io sono piuttosto naturale.",
	},
	["cls.rogue.victory.w34.trace.040"] = {
		"Il posto se ne dimenticherà prima di me.",
		"Tra una settimana solo io saprò dove guardare.",
	},
	["cls.rogue.victory.w34.trace.041"] = {
		"Altro che tracce, questo è un cartello.",
		"Segni chiarissimi. Solo che indicano tutti me.",
	},
	["cls.rogue.victory.w34.trace.042"] = {
		"Abbassa la voce. Sì, dico a me.",
		"Sst. Adesso faccio piano.",
		"D'ora in poi, solo sussurri.",
	},
	["cls.rogue.victory.w34.trace.043"] = {
		"Nessun passo? Neanche uno? Meraviglia.",
		"Tre, due, uno... e nessuno. Quasi mi offendo.",
		"Tutto quel fracasso, e neppure una lamentela.",
	},
	["cls.rogue.victory.w34.trace.044"] = {
		"Gli osti dicono che porta male trovare per primi una cosa del genere. A quanto pare tocca a me.",
		"Chi trova, spiega: così dicono gli osti. Arrivederci.",
	},
	["cls.rogue.victory.w34.trace.045"] = {
		"Ti coprirei, se avessi qualcosa che mi avanza.",
		"Almeno questo lo raddrizzo. Sembrava scomodo.",
	},
	["cls.rogue.victory.w34.trace.046"] = {
		"Ma chi si muove così? Guarda che segni. Le papere, si muovono così.",
		"Piedi sciatti. Due segni dove ne bastava uno.",
		"I miei piedi hanno una pessima calligrafia.",
	},
	["cls.rogue.victory.w34.trace.047"] = {
		"si porta una mano a un orecchio, poi all'altro, e pare riceverne due risposte diverse.",
		"ascolta con attenzione a sinistra, poi con più attenzione a destra.",
	},
	["cls.rogue.victory.w34.trace.048"] = {
		"accosta il piede a un segno per confrontarli, poi lo ritira in tutta fretta.",
		"trova una strisciata, la misura a occhio, e sposta il piede corrispondente dietro l'altro.",
		"si piazza proprio sul segno più evidente.",
	},
	["cls.rogue.victory.w34.trace.049"] = {
		"raccoglie qualche pezzetto sparso, non trova dove metterli, e li sparpaglia da capo, con più ordine.",
		"trasforma il disordine in un disordine un po' diverso.",
	},
	["cls.rogue.victory.w34.trace.050"] = {
		"abbassa l'aria con le mani, come se il rumore si potesse mettere a cuccia.",
		"fa un piccolo gesto per chiedere silenzio. Un po' tardi.",
		"fa una smorfia, in ritardo, per tutto quel chiasso.",
	},
	["cls.rogue.victory.w34.trace.051"] = {
		"passa da un segno all'altro muovendo le labbra, come per imparare il posto a memoria.",
		"va da un segno all'altro nell'ordine in cui sono nati, e si ferma sull'ultimo.",
		"rifà tutto il percorso, piano, stavolta senza nessuno dentro.",
	},
]==])
