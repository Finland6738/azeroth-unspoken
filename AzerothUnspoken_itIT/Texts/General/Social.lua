-- Testi di base in italiano: saluti, brindisi, scherzi e preghiere. Ogni id ha una o più varianti, tutte con lo stesso significato e registro.
-- Le regole stanno in Data/RegistrySocial.lua.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:AddTexts("itIT", {
	["greet.01"] = {
		"{og:Ben trovato|Ben trovata}, viandante. Che la tua strada sia stata meno dura della mia.",
		"Salute, viandante. Siediti, se la strada ti ha stancato quanto ha stancato me.",
	},
	["greet.02"] = {
		"Oh, un volto amico. O almeno un volto che non mi sta attaccando.",
		"Ciao. Non mi hai ancora attaccato: siamo già a buon punto.",
	},
	["greet.03"] = {
		"{target}! Il fuoco è più caldo quando ci sono vecchi amici intorno.",
		"Eccoti! Adesso sì che il fuoco scalda.",
	},
	["greet.04"] = {
		"Salute a te, {target}. Che le stelle ti siano propizie.",
		"Ti saluto, e saluto la strada che ti ha portato fin qui.",
	},
	["greet.05"] = {
		"Buona sera, se ancora ne esistono di buone.",
		"Sera. Anche tu non riesci a dormire?",
	},
	["greet.06"] = {
		"Buongiorno. Siamo ancora vivi: è un buon inizio.",
		"Già in piedi? Allora siamo in due a non avere giudizio.",
	},
	["greet.07"] = {
		"Ehi. Tutto a posto?",
		"Salute. Di passaggio?",
	},
	["greet.08"] = {
		"Che bello vederti! Vieni, raccontami tutto.",
		"Eccoti, finalmente. Mi mancava una faccia gentile.",
	},
	["greet.e.01"] = {
		"alza una mano in segno di saluto, senza fretta.",
		"porta due dita alla fronte in un saluto breve.",
	},
	["greet.e.02"] = {
		"si porta una mano al petto e china il capo, come si usa tra viandanti.",
		"accenna un inchino; il mantello sfiora la polvere della strada.",
	},
	["bye.01"] = {
		"Che le stelle vigilino sul tuo cammino, finché le nostre strade non si incroceranno di nuovo.",
		"Che il cammino ti sia lieve, e l'acqua mai lontana.",
	},
	["bye.02"] = {
		"Addio. O arrivederci. Con i tempi che corrono, è difficile sapere quale.",
		"Ci vediamo. Spero. Sì... ci vediamo.",
	},
	["bye.03"] = {
		"Vado. Se non torno entro tre giorni, aspettate ancora un po'.",
		"Me ne vado prima che qualcuno mi chieda di consegnare un pacco.",
	},
	["bye.04"] = {
		"Ci rivedremo. In una locanda o su un campo di battaglia: io scommetto sulla locanda.",
		"Alla prossima. Tieni l'arma pulita e le spalle coperte.",
	},
	["bye.05"] = {
		"Va' in pace, {target}. E se non trovi pace, trova almeno un buon fuoco.",
		"Va' piano, e torna. Il resto si aggiusta.",
	},
	["bye.06"] = {
		"Vado.",
		"Bene. Ci si vede.",
	},
	["bye.07"] = {
		"Abbi cura di te, intesi? Mi serve qualcuno con cui brindare.",
		"Mi mancherai. Non dirlo a nessuno.",
	},
	["bye.e.01"] = {
		"fa un cenno con il capo e si avvia, senza voltarsi.",
		"alza la mano in un breve saluto, poi si stringe nel mantello e riprende la strada.",
	},
	["bye.e.02"] = {
		"si volta un'ultima volta prima della curva del sentiero, e solleva la mano.",
		"si allontana piano; per un tratto si sente ancora il passo sulla ghiaia, poi più niente.",
	},
	["toast.01"] = {
		"Ai vivi, alla loro salute. Ai caduti, alla loro memoria.",
		"Un sorso per chi è qui. Uno per chi non c'è più.",
	},
	["toast.02"] = {
		"Alla prossima battaglia! Che sia lontana, e che la vinciamo comunque!",
		"Alla vittoria di domani! E a quella di ieri, che ci paga il giro!",
	},
	["toast.03"] = {
		"Al nostro oste, che ci serve birra annacquata con tanta dignità!",
		"All'oste! Che il suo stufato sia più tenero del suo conto.",
	},
	["toast.04"] = {
		"Alle strade che ci hanno portati qui, e a quelle che ci porteranno via.",
		"A chi ha percorso queste strade prima di noi, e a chi le percorrerà dopo.",
	},
	["toast.05"] = {
		"A noi, che siamo ancora vivi contro ogni buon senso!",
		"A noi! Nessuno ci ha ancora fermati, e non per mancanza di tentativi.",
	},
	["toast.06"] = {
		"A questa compagnia! Che le canzoni non dimentichino nessuno di noi!",
		"Alla compagnia! Chi cade lo rialziamo, chi beve troppo lo portiamo a letto!",
	},
	["thanks.01"] = {
		"Ti devo un debito. Non lo dimenticherò.",
		"Questo non lo scordo. Quando avrai bisogno, chiamami.",
	},
	["thanks.02"] = {
		"Grazie. Ti offrirei da bere, ma ho speso tutto in bende.",
		"Grazie davvero. Ti pagherei, ma ho le tasche più vuote dello stomaco.",
	},
	["thanks.03"] = {
		"{target}, quando le canzoni parleranno di oggi, il tuo nome verrà prima del mio.",
		"Se mai qualcuno racconterà questa giornata, che cominci da te.",
	},
	["thanks.04"] = {
		"Grazie. Non sono {g:abituato|abituata} a che qualcuno torni indietro per me.",
		"Grazie. Pensavo che nessuno si sarebbe fermato.",
	},
	["thanks.05"] = {
		"Grazie. Te ne devo una.",
		"Bene. Grazie.",
	},
	["jest.01"] = {
		"Ho un piano. È un pessimo piano, ma è l'unico che abbiamo.",
		"Ho un piano. Ne ho anche un secondo, ed è peggio del primo.",
	},
	["jest.02"] = {
		"Gli eroi non hanno paura. Io sono qui solo per le ricompense.",
		"Coraggio? No, no. Io sono qui per il bottino e per lo stufato.",
	},
	["jest.03"] = {
		"Dieci orsi mi hanno chiesto la stessa cosa: perché proprio dieci pelli?",
		"Il contadino voleva otto zampe di ragno. Non sette, non nove: otto.",
	},
	["jest.04"] = {
		"Ho salvato il regno tre volte questa settimana. Il regno non mi ha mai scritto.",
		"Ho abbattuto un drago, a sentire me. A sentire il bardo, era una lucertola.",
	},
	["jest.05"] = {
		"Qualcuno sa perché ogni contadino di Azeroth ha perso qualcosa nel bosco?",
		"Ogni villaggio ha un pozzo, un oste e qualcuno che ha perso una pecora.",
	},
	["jest.06"] = {
		"La prossima volta che qualcuno mi dice 'è solo una piccola commissione', scappo.",
		"«Una cosa veloce», dicevano. Tre giorni, due paludi e un orso dopo...",
	},
	["pray.light.01"] = {
		"Luce, non ti chiedo di togliermi il peso. Ti chiedo spalle per portarlo.",
		"Luce, tienimi ferma la mano quando trema.",
	},
	["pray.light.02"] = {
		"Luce, accogli quelli che ho perduto. Io li porterò con me finché potrò.",
		"Luce, tienili al caldo, quelli che non ho saputo proteggere.",
	},
	["pray.gen.01"] = {
		"A chiunque ascolti: proteggi chi ho lasciato a casa.",
		"Non so a chi sto parlando. Ma se c'è qualcuno, tienili al sicuro.",
	},
	["pray.gen.02"] = {
		"Non ho mai smesso di credere, nemmeno nelle notti peggiori. Non smetterò stanotte.",
		"La mia fede è una lanterna piccola. Basta per vedere il prossimo passo.",
	},
	["pray.gen.03"] = {
		"Prego senza sapere se qualcuno ascolta. Forse pregare è proprio questo.",
		"Una volta le parole venivano da sole. Adesso le cerco, e non sempre le trovo.",
	},
	["pray.gen.04"] = {
		"Se lassù c'è qualcuno, gradirei un po' meno pioggia e un po' più oro.",
		"Ecco la mia preghiera: che il prossimo forziere non sia vuoto.",
	},
	["pray.gen.05"] = {
		"Io non prego. Affilo la lama, che è più utile.",
		"Preghiere? Preferisco contare sulle mie mani e su un buon paio di stivali.",
	},
	["pray.e.01"] = {
		"china il capo e resta in silenzio per qualche respiro.",
		"intreccia le dita e muove appena le labbra, senza un suono.",
	},
	["faction.alliance.farewell.w10.001"] = {
		"Buona strada. Qualunque bandiera tu incontri, spero sia la nostra.",
		"Addio, e quando puoi tieni le spalle contro un muro dell'Alleanza.",
		"Al prossimo accampamento. L'Alleanza è grande, ma le sue strade continuano a incrociarsi.",
	},
	["faction.alliance.greet.w10.001"] = {
		"Salute a te! Che notizie dal tuo angolo di Alleanza?",
		"Ehilà! Qualunque capitale tu chiami casa, qui sei tra amici.",
	},
	["faction.alliance.greet.w10.002"] = {
		"Salute a te. Un'unica bandiera su tutti e due, qualunque sia la strada.",
		"Per la Luce, per la luna o per la montagna, scegli tu: salute a te.",
	},
	["faction.alliance.jest.w10.001"] = {
		"Quanti capi dell'Alleanza servono per accendere una lanterna? Quattro: uno la comanda, uno la forgia, uno la benedice e uno gnomo la fa esplodere.",
		"L'Alleanza ha un nano per la forza, un elfo per la pazienza, uno gnomo per l'ingegno e un umano per le scartoffie. Indovina chi arriva sempre in ritardo.",
	},
	["faction.alliance.pray.w10.001"] = {
		"Luce, Elune, artefici della pietra, chiunque vegli sull'Alleanza: tenete aperte le nostre strade e chiusi i nostri cancelli davanti ai morti.",
		"A chi veglia su tutti noi, con qualunque nome: fa' che i popoli dell'Alleanza durino più delle loro liti.",
	},
	["faction.alliance.thanks.w10.001"] = {
		"Grazie! Mettilo sul conto dell'Alleanza: è lunghissimo, ma onesto.",
		"Grazie. Tra alleati non è mai un debito, solo un turno. Il prossimo tocca a me.",
	},
	["faction.alliance.thanks.w10.002"] = {
		"Ti ringrazio. È l'Alleanza al suo meglio: un aiuto dato prima che qualcuno chiedesse da quale popolo vieni.",
		"Grazie. La gentilezza di un alleato arriva sempre un po' più morbida di quella di uno sconosciuto.",
	},
	["faction.horde.farewell.w10.001"] = {
		"Buon cammino. Che le strade dell'Orda ti siano gentili, e i suoi nemici lenti.",
		"Forza e onore, finché le nostre strade non si incroceranno di nuovo.",
		"Buon viaggio. Riporta indietro tutta la pelle: all'Orda servono tutte le braccia.",
	},
	["faction.horde.greet.w10.001"] = {
		"Throm-ka. Forza a te, e una strada facile.",
		"Salute. Notizie dall'altro capo dell'Orda?",
	},
	["faction.horde.greet.w10.002"] = {
		"Che piacere vedere una faccia amica dell'Orda. Vieni, fermati un po'.",
		"Eccoti. L'Orda è vasta, e fa sempre piacere quando ci fa capitare nello stesso posto.",
	},
	["faction.horde.jest.w10.001"] = {
		"Quanti soldati dell'Orda servono per piantare una tenda? Un orco che batte la mazza, un tauren che tiene il palo, un troll che ride, e un Reietto che fa notare che è al rovescio.",
		"Perché l'Orda non perde mai al tiro alla fune? I tauren tirano, gli orchi urlano, i troll barano, e i Reietti semplicemente non mollano mai.",
	},
	["faction.horde.pray.w10.001"] = {
		"Spiriti, Madre Terra, loa, o chiunque ascolti: vegliate sugli accampamenti sparsi dell'Orda, e riportate a casa la sua gente.",
		"A chiunque vegli sull'Orda, in qualunque lingua preferisca: tienici interi ancora un po'.",
	},
	["faction.horde.thanks.w10.001"] = {
		"Grazie. Nell'Orda l'aiuto è un debito, e i miei li pago.",
		"Grazie. Te lo restituirò alla maniera dell'Orda: quando ti servirà, senza che tu debba chiederlo.",
	},
	["faction.horde.thanks.w10.002"] = {
		"Grazie. Canterei le tue lodi, ma l'Orda fa già abbastanza rumore.",
		"Ti devo un favore. Non dirlo a nessuno: ho una fama da {g:brontolone|brontolona} da difendere.",
	},
	["time.day.farewell.w10.001"] = {
		"Va' in pace, e sfrutta bene la luce finché dura.",
		"Arrivederci. In una giornata così c'è tanta strada da fare: non sprecarla con me.",
	},
	["time.day.greet.w10.001"] = {
		"Buongiorno! E per ora, almeno, il giorno è buono davvero.",
		"Salve! Bell'ora per incontrarsi per strada, con tutta questa luce per guardarsi in faccia.",
	},
	["time.day.thanks.w10.001"] = {
		"Grazie. Mi hai fatto risparmiare un'ora buona di luce, e quelle non crescono sugli alberi.",
		"Ti ringrazio. Il lavoro della giornata adesso pesa meno, e la giornata è già lunga di suo.",
	},
	["time.night.thanks.w10.001"] = {
		"Grazie. La gentilezza al buio vale doppio: è più difficile da trovare.",
		"Ti ringrazio. A quest'ora avevo smesso di aspettarmi qualsiasi aiuto.",
	},
	["farewell.w15.light.001"] = {
		"Vai pure. Cerca di non cacciarti in guai di cui dovrei sentir parlare.",
		"Ciao! Non fare niente che non farei io. Il che ti lascia parecchio margine.",
	},
	["farewell.w15.light.002"] = {
		"Ci si vede! Cerca di non perdere pezzi per strada.",
		"A presto. Tieni tutti i pezzi al loro posto.",
	},
	["farewell.w15.light.003"] = {
		"Vai, vai. Farò finta che non mi dispiaccia vederti partire.",
		"Su, sparisci. Me la caverò. Credo. Quasi di sicuro.",
	},
	["farewell.w15.light.004"] = {
		"saluta con la mano, con molto più entusiasmo di quanto l'occasione richieda.",
		"fa un saluto allegro, un tantino esagerato.",
	},
	["farewell.w15.light.005"] = {
		"Ciao, per ora. È stato bello, questo. Qualunque cosa fosse.",
		"Arrivederci, allora. Mi è piaciuto più di quanto pensassi.",
		"Arrivederci, e grazie della compagnia.",
	},
	["farewell.w15.road.001"] = {
		"Buon cammino, e che ogni strada sia gentile con i tuoi piedi.",
		"Che le miglia ti siano lievi, ovunque tu vada.",
		"Stammi bene, e che ogni svolta ti tratti con giustizia.",
	},
	["farewell.w15.road.002"] = {
		"Abbi cura di te, là fuori. Dico sul serio.",
		"Bada a te. Il mondo è sbadato; tu non esserlo.",
	},
	["farewell.w15.road.003"] = {
		"Va', allora. Tieni la testa sveglia e lo zaino leggero.",
		"Bada alla strada, e che la strada badi a te.",
		"Vai, dunque. Dovunque porti il cammino, tieni gli occhi aperti.",
	},
	["farewell.w15.road.004"] = {
		"si porta due dita alla fronte in un saluto di commiato, poi si volta.",
		"saluta con un breve gesto da sopra la spalla, già in cammino.",
	},
	["farewell.w15.road.005"] = {
		"Un congedo è solo lo spazio tra due incontri. Stammi bene.",
		"Ogni addio lascia una porta aperta. Bada di ritrovarla.",
	},
	["farewell.w15.road.006"] = {
		"Stammi bene, {target}. Guarda dove cammini.",
		"Occhio a dove vai, e non farti masticare da niente.",
	},
	["thanks.w15.plain.001"] = {
		"Lo apprezzo.",
		"Lo apprezzo molto. Davvero.",
	},
	["thanks.w15.plain.002"] = {
		"Grazie. È una gentilezza.",
		"Gentile da parte tua, davvero.",
		"Grazie. Un gesto garbato.",
	},
	["thanks.w15.plain.003"] = {
		"Grazie. Però non abituarti a sentirmelo dire.",
		"Grazie. E adesso non parliamone mai più.",
	},
	["thanks.w15.plain.004"] = {
		"Lasciami almeno stringerti la mano. Te lo sei meritato.",
		"Dammi la mano. Questo merita un grazie fatto bene.",
	},
	["thanks.w15.plain.005"] = {
		"Ti sono {g:obbligato|obbligata}.",
		"Te ne sono {g:obbligato|obbligata}. Non lo scordo.",
	},
	["thanks.w15.plain.006"] = {
		"Grazie. Ti darei una mancia, ma ho visto la mia borsa ed è imbarazzante.",
		"Grazie mille. La mia borsa vorrebbe aggiungere qualcosa, ma è timida.",
	},
	["thanks.w15.plain.007"] = {
		"Un bel gesto. Non lo dico tanto per dire.",
		"È stato un gesto onesto. Non fingerò il contrario.",
	},
	["thanks.w15.plain.008"] = {
		"Sei un tesoro. Grazie!",
		"Sei una meraviglia, lo sai? Grazie!",
	},
	["thanks.w15.plain.009"] = {
		"Ti ringrazio, e volentieri.",
		"Accetta il mio grazie, detto senza fronzoli.",
	},
	["thanks.w15.plain.010"] = {
		"Grazie. Ne avevo un bisogno che non ammetterei mai.",
		"Mi è servito. Niente discorsi, ma mi è servito.",
	},
	["thanks.w15.plain.011"] = {
		"ringrazia con un cenno veloce e un sorriso storto.",
		"annuisce, riconoscente, con un mezzo sorriso sghembo.",
	},
	["thanks.w15.plain.012"] = {
		"Grazie, {target}. Davvero.",
		"Grazie mille. Sei una brava persona.",
	},
	["thanks.w15.warm.001"] = {
		"Avevi tutte le ragioni per passare oltre. Grazie di non averlo fatto.",
		"Potevi tirare dritto. Mi fa piacere che tu non l'abbia fatto.",
	},
	["thanks.w15.warm.002"] = {
		"Ha contato più di quanto immagini. Grazie.",
		"Non hai idea di quanto mi abbia aiutato. Davvero.",
		"È stato importante. Più di quanto riesca a dire.",
	},
	["thanks.w15.warm.003"] = {
		"Di quello che diventerò, un pezzetto sarà merito tuo.",
		"Se mai combinerò qualcosa di buono, ricordati che ci hai messo mano anche tu.",
	},
	["thanks.w15.warm.004"] = {
		"Considerami in debito. Intendo saldarlo per bene.",
		"Il mio grazie, dato di cuore, e un debito che intendo onorare.",
	},
	["thanks.w15.warm.005"] = {
		"Una gentilezza così rende il mondo un po' più sopportabile.",
		"Sono le piccole gentilezze come questa a tenerti in piedi. Grazie.",
	},
	["thanks.w15.warm.006"] = {
		"posa una mano sul cuore e china il capo in segno di gratitudine.",
		"si porta una mano al petto e abbassa la testa, {g:grato|grata}.",
	},
	["thanks.w15.warm.007"] = {
		"Grazie. Così mi rendi difficile restare {g:cinico|cinica}.",
		"Occhio, o mi rovini la pessima opinione che ho della gente. Grazie.",
	},
	["thanks.w15.warm.008"] = {
		"Certi debiti pesano. Questo lo porto volentieri.",
		"Questo debito lo porto con piacere. Non pesa niente.",
	},
	["thanks.w15.warm.009"] = {
		"Grazie! Se mai capiti in una taverna mentre ci sono anch'io, il primo boccale è mio.",
		"Grazie! Ti devo da bere, e i miei debiti li pago.",
	},
	["thanks.w15.warm.010"] = {
		"Grazie, sul serio. Cercherò di valere la fatica che hai fatto.",
		"Farò del mio meglio per meritarlo. Grazie.",
	},
	["thanks.w15.warm.011"] = {
		"si piega in un inchino lento e profondo, come per saldare un debito.",
		"s'inchina a fondo, e resta giù un istante più di quanto chieda l'educazione.",
	},
	["thanks.w15.warm.012"] = {
		"{target}, grazie. Il nome me lo tengo stretto, e quello che significa.",
		"Mi ricorderò a chi devo essere {g:grato|grata}.",
	},
	["jest.w16.wit.001"] = {
		"Un mercante ti compra una pentola crepata per un rame e te ne vende una intera per un argento. Non è commercio, è aritmetica col rancore.",
		"I mercanti sono una meraviglia. Ti levano di mano tutte le cianfrusaglie, poi ti fanno pagare una fortuna per cianfrusaglie appena diverse.",
	},
	["jest.w16.wit.002"] = {
		"Ogni mappa che compro ha ragione su tutto, tranne che sul pezzo dove mi trovo io.",
		"I cartografi disegnano una figurina dove si sono annoiati. Di quei posti ne ho trovati tanti. La figurina, mai.",
	},
	["jest.w16.wit.003"] = {
		"Gli orsi non hanno mai la cosa giusta. Ne affronti uno per un'ora e addosso aveva solo un sassolino e un pessimo carattere.",
		"Perché quello che mi serve è sempre nel terzo orso? Mai nel primo. Il primo orso è solo allenamento.",
		"Un orso non ha mai avuto quello che cercavo. Comincio a pensare che lo nascondano apposta.",
	},
	["jest.w16.wit.004"] = {
		"Lo stufato di un oste non finisce mai. Cambia nome ogni due o tre giorni, tutto qui.",
		"Nessuno ha mai visto il fondo della pentola di stufato di un oste. Gli studiosi ci hanno provato.",
	},
	["jest.w16.wit.005"] = {
		"«Impossibile non vederlo», dicevano. Io ci sono {g:riuscito|riuscita} due volte.",
		"Le indicazioni che mi hanno dato: oltre il sasso grosso, poi a sinistra all'altro sasso grosso. Utilissime.",
		"Nessuno dà indicazioni in passi. È sempre «proprio lì», e «lì» è mezza giornata di cammino.",
	},
	["jest.w16.wit.006"] = {
		"Ho le borse piene di cose che un giorno torneranno utili. Finora nessuna, ma so aspettare.",
		"Mi porto dietro una piuma, tre sassolini e una chiave che non apre niente. Un giorno tutto questo avrà un senso.",
	},
	["jest.w16.wit.007"] = {
		"Niente là fuori colpisce duro come il conto delle riparazioni.",
		"Il mondo selvaggio ha i denti. Il conto del fabbro per le riparazioni ne ha di più.",
	},
	["jest.w16.wit.008"] = {
		"La gente mi chiama {g:eroe|eroina} solo quando c'è qualcosa di pesante da portare lontano.",
		"Strano come «eroe» finisca sempre per voler dire «chi ha la schiena buona e niente di meglio da fare».",
	},
	["jest.w16.wit.009"] = {
		"Il pane da viaggio sazia parecchio. Soprattutto di rimpianti.",
		"Le razioni da viaggio: il cibo che fa sembrare buono qualunque altro cibo, compreso il digiuno.",
	},
	["jest.w16.wit.010"] = {
		"«Aspetta qui», mi hanno detto. È passato un bel po'. Ormai mi sono {g:affezionato|affezionata} a questo posto.",
		"Mi hanno chiesto di aspettare proprio qui. L'ho fatto. Adesso io e questo posto ci diamo del tu.",
	},
	["jest.w16.wit.011"] = {
		"Una cosa così grossa, e tutto quello che aveva addosso era un rame e un dente rotto. Dove va a finire tutto?",
		"Grande come un carro, e in tasca un rame solo. Qualcuno deve derubarle prima che arrivi io.",
		"Il mondo selvaggio è il datore di lavoro più tirchio che ci sia. Paga quasi tutto in denti.",
	},
	["jest.w16.wit.012"] = {
		"Ho tenuto testa a guai di ogni genere. Quello che per poco non mi ha fatto fuori è stato un gradino che non avevo visto.",
		"Nemici feroci, posti bui, tutto molto drammatico. Poi arriva uno scalino traballante e si impegna più di tutti.",
	},
	["pray.w16.word.001"] = {
		"Niente da chiedere, stavolta. Solo un grazie, per le piccole misericordie che per poco non ho ignorato.",
		"A qualunque cosa ascolti: grazie per le cose andate bene, quelle che non mi è mai venuto in mente di contare.",
		"Non ho un nome da darti, e forse non ne hai uno. Grazie lo stesso, per ciò che è stato risparmiato.",
	},
	["pray.w16.word.002"] = {
		"Tu che ascolti, con qualunque nome: fa' che io sia utile, e che sappia quando fermarmi.",
		"Ascoltami, chiunque tu sia: una testa salda, e la grazia di sbagliare senza essere crudele.",
	},
	["toast.w16.cup.001"] = {
		"Agli sconosciuti che indicano la strada giusta e non chiedono niente in cambio!",
		"Un brindisi agli sconosciuti gentili: indicazioni giuste, nessuna domanda, e spariti prima che qualcuno possa ringraziarli!",
	},
}, "base_social")
