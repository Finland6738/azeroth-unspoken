-- Base texts in Italian, ADR 0063: the lines of the orc only (a rule that asks exactly this race and no class). One
-- source per pack, context "race:orc": built at login only for a character of this race, let go otherwise (LANG-2). The
-- rules are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("race:orc", "itIT", "base_combat", [==[
	["battle.demon.03"] = {
		"Il tuo sangue ha avvelenato i miei padri. Il mio sangue ti seppellirà.",
		"Ci avete messo le catene una volta. Ora tocca a voi sentirne il peso.",
	},
	["battle.orc.01"] = {
		"Il sangue dei miei padri ruggisce! Lok'tar!",
		"Il tamburo di guerra mi batte nel petto! Lok'tar!",
	},
	["battle.orc.02"] = {
		"Non siamo più schiavi di nessuno. Combatto da {g:orco libero|orchessa libera}.",
		"Ho portato le catene, una volta. Ora porto l'ascia, e scelgo io dove cala.",
	},
	["threat.08"] = {
		"Gli orchi non minacciano. Promettono.",
		"Non alzo la voce. Alzo l'ascia.",
	},
	["victory.orc.01"] = {
		"Lok'tar! La vittoria ha il sapore del ferro.",
		"Ah! Questa la racconterò ai giovani del villaggio, intorno al fuoco.",
	},
	["lowhp.08"] = {
		"Un orco ferito è un orco arrabbiato. Fatevi avanti!",
		"Mi hai fatto male. Adesso sì che mi diverto!",
	},
	["race.orc.battle.001"] = {
		"Per l'Orda, e per ogni orco morto in una gabbia!",
		"Gli antenati del mio clan vogliono una storia. Diamogliela!",
		"Senti la forza di mani libere!",
	},
	["race.orc.battle.002"] = {
		"lancia un ruggito dal profondo del petto, di quelli con cui un tempo i vecchi clan aprivano la battaglia.",
		"scopre le zanne e si batte il pugno sul petto, una volta, due volte.",
	},
	["race.orc.lowhp.001"] = {
		"I miei antenati sanguinavano più di così prima di colazione. Non ho finito.",
		"Non ho lasciato i campi alle spalle per cadere davanti a te.",
	},
	["race.orc.victory.001"] = {
		"Hai combattuto bene. Ti ricorderò così.",
		"Un buon combattimento. Non c'è vergogna a perderne uno così.",
		"Abbastanza forte da farmi sudare. Anche questo è un modo di avere onore.",
	},
	["race.orc.victory.002"] = {
		"La rabbia mi sta lasciando, e io la lascio andare. I miei padri non riuscivano a deporla. Io sì.",
		"Torna la calma. È la parte che la vecchia Orda non ha mai imparato: come fermarsi.",
		"Respira. La furia ha servito, ora torna nella sua gabbia. La chiave ce l'ho io.",
	},
	["race.orc.victory.003"] = {
		"Ah! Quello era un riscaldamento. C'è un combattimento vero da qualche parte?",
		"Già finito? Stavo appena cominciando ad arrabbiarmi.",
	},
	["race.orc.battle.w09.001"] = {
		"Per Durotar, e per ogni orco che cammina libero!",
		"Un regalo da Durotar, caldo e pesante!",
		"Per Razor Hill e la terra rossa!",
	},
	["race.orc.battle.w09.002"] = {
		"Affrontami con onore, o non affrontarmi affatto.",
		"Resta e combatti sul serio. Ti renderò lo stesso onore.",
		"Combatti lealmente. Ti concedo questo e nient'altro.",
	},
	["race.orc.battle.w09.003"] = {
		"getta indietro la testa e lancia un urlo che si sentirebbe da un capo all'altro dei Barrens.",
		"punta le zanne in avanti e avanza lento e sicuro, come un lupo che stringe la preda.",
	},
	["race.orc.battle.w09.004"] = {
		"Prima la calma. Poi la forza. La rabbia può venire dopo, se serve, e solo se la chiamo io.",
		"Respira. Scegli il primo passo. Gli orchi che caricano alla cieca appartengono ai racconti degli anni bui.",
	},
	["race.orc.battle.w09.005"] = {
		"Ah, una lotta vera. Mi si stavano addormentando le braccia.",
		"Finalmente qualcosa che non è una cassa da trasportare.",
		"Ah, ecco l'esercizio della giornata.",
	},
	["race.orc.battle.w09.006"] = {
		"Avanti! A Orgrimmar amano le storie di lotta: guadagnati la tua parte!",
		"Fammi vedere cosa sai fare, e io ti farò vedere cosa sa fare un orco.",
	},
	["race.orc.battle.w09.007"] = {
		"Gli anziani dicono che il sangue del demone rendeva ogni battaglia una fame. Questa sembra lavoro. Meglio il lavoro.",
		"Nessun fuoco demoniaco dietro gli occhi, solo la mia rabbia, e so dove puntarla. La maledizione è spezzata; la scelta è mia.",
	},
	["race.orc.battle.w09.008"] = {
		"Demone! Hellscream ha saldato il nostro debito con la tua razza ad Ashenvale. Io sono qui per gli interessi!",
		"La tua razza ci ha nutriti di veleno chiamandolo forza. Eccoti la forza vera, scelta liberamente!",
	},
	["race.orc.battle.w09.009"] = {
		"E va bene. Sbrighiamoci prima che il cibo si freddi.",
		"Allora in fretta. Ho posti dove andare e tu sei in mezzo.",
		"Facciamo presto. Ho una strada lunga e la pazienza corta.",
	},
	["race.orc.battle.w09.010"] = {
		"grugnisce, pianta i piedi ben larghi e aspetta con pazienza pesante.",
		"abbassa la testa, zanne in avanti, e il corpo massiccio si fa immobile.",
		"sputa di lato, fa ruotare il collo robusto e si fa avanti.",
	},
	["race.orc.battle.w09.011"] = {
		"Antenati, guardate questa. Non vi farò vergognare.",
		"Spiriti della mia gente, vi darò qualcosa che valga la pena guardare.",
	},
	["race.orc.battle.w09.012"] = {
		"Gli orchi sono fatti per questo: il fare, non il pensare. Be', un pochino.",
		"C'è chi teme la battaglia. A me le spalle si rallegrano appena ne comincia una.",
	},
	["race.orc.battle.w09.013"] = {
		"Pelle verde, terra rossa, e nessuna paura. Fatti sotto!",
		"Hai cercato rissa con un orco. Che fegato. Mal speso, ma che fegato.",
		"Zanne in fuori, testa bassa. Arrivo!",
	},
	["race.orc.battle.w09.014"] = {
		"I Frostwolf combattono per la loro valle, i Warsong per il loro nome. Io combatto per ciò che ho alle spalle in questo momento.",
		"Ogni clan ha la sua ragione per combattere. La mia, oggi, è semplice: quello che ho alle spalle.",
	},
	["race.orc.battle.w09.015"] = {
		"Sembri un osso duro. Anch'io. Uno dei due sta mentendo.",
		"Ah! Un altro che pensa che gli orchi siano solo muscoli. Lo siamo. Che fortuna, eh.",
	},
	["race.orc.battle.w09.016"] = {
		"sorride attorno alle zanne, un sorriso brutto e sincero, e si fa sotto.",
		"lancia un grido breve e roco, di quelli a cui rispondono i lupi lontani.",
	},
	["race.orc.battle.w09.017"] = {
		"Combatto a mente lucida e cuore pulito. Vedrai che per te è peggio.",
		"Nessuna furia di demoni in me. Solo la mia, e basta e avanza.",
		"Occhi limpidi, mani ferme. Così combatte la libertà.",
	},
	["race.orc.battle.w09.018"] = {
		"Se questa è la battaglia che mi finisce, chi mi trova possa dire che l'ho affrontata.",
		"Nessun orco vive per sempre. I migliori si ricordano per come hanno affrontato giorni come questo.",
	},
	["race.orc.battle.w09.019"] = {
		"I guai non li cercavo. Ma non giro nemmeno al largo.",
		"Lo vuoi davvero? Bene. Gli orchi non hanno mai imparato a ritirarsi con garbo.",
	},
	["race.orc.battle.w09.020"] = {
		"Torna sotto terra! Gli orchi non si spaventano per quattro ossa.",
		"Marcisci e sferraglia pure. Ho visto di peggio in un nido di scorpidi.",
	},
	["race.orc.lowhp.w09.001"] = {
		"Quello per terra è il mio sangue. Vieni a vedere cosa fa un orco con quello che resta.",
		"Mi hai fatto sanguinare. Bene. Gli orchi combattono meglio quando hanno un debito da saldare.",
		"Ferita per ferita, allora. Me ne resta parecchio da scambiare.",
	},
	["race.orc.lowhp.w09.002"] = {
		"Respira e vai avanti. Il dolore è solo il corpo che parla, e io ho smesso di ascoltarlo.",
		"Fa male. Va bene. Se fa male, sono ancora qui a sentirlo.",
		"Ogni respiro adesso è una piccola battaglia. Ne ho vinte parecchie.",
	},
	["race.orc.lowhp.w09.003"] = {
		"barcolla, sputa rosso e pianta i piedi più larghi.",
		"vacilla, le zanne serrate, e nega alla terra la sua soddisfazione.",
		"cade su un ginocchio, poi si rimette su a forza con un ringhio.",
	},
	["race.orc.lowhp.w09.004"] = {
		"Tutto qui? Mi ha fatto più male un barile di grog di Razor Hill.",
		"Colpisci come una scottatura di Durotar: fastidiosa, e non basta.",
		"Il caldo di Durotar in piena estate fa più male di te.",
	},
	["race.orc.lowhp.w09.005"] = {
		"Se le canzoni dicono il vero, Hellscream è caduto in piedi. Io posso almeno restarci ancora un po'.",
		"Grom Hellscream ha pagato tutto per liberarci, dicono i guerrieri di Orgrimmar. Non sprecherò quella libertà con la faccia a terra.",
	},
	["race.orc.lowhp.w09.006"] = {
		"Lok'tar! Non ancora, non qui, non per mano tua!",
		"Non qui. Non per mano tua. Un orco sceglie dove cadere, e non è questo il posto!",
	},
	["race.orc.lowhp.w09.007"] = {
		"Tutto si fa sottile e lontano. Resta. Resta nella lotta, {g:orco|orchessa}.",
		"Orecchie che fischiano, gambe pesanti. Pianta i piedi. Gli orchi sono difficili da smuovere quando decidono di non muoversi.",
	},
	["race.orc.threat.w09.001"] = {
		"Vattene. Un orco avverte una volta sola, e solo perché lo chiede l'onore.",
		"Ecco il tuo unico avvertimento. L'onore mi obbliga a dartelo. Niente mi obbliga a dartene due.",
		"Girati e vattene. Questa cortesia te la concedo, e non un respiro di più.",
	},
	["race.orc.threat.w09.002"] = {
		"Le vedi queste zanne? Non servono a sorridere.",
		"Ti sto mostrando le zanne. Tra gli orchi, non è un sorriso.",
	},
	["race.orc.victory.w09.001"] = {
		"Va' dai tuoi antenati, se ne hai. Di' loro che ti ha mandato un orco, e lealmente.",
		"È stata una lotta leale, ed è finita. Riposa in pace.",
	},
	["race.orc.victory.w09.002"] = {
		"Finita. Controllo le mani, i piedi, le zanne. C'è tutto. Per chiunque, è una buona giornata.",
		"Conto veloce: braccia, gambe, zanne. Non manca niente. Vittoria doppia.",
	},
	["race.orc.victory.w09.003"] = {
		"Chi è il prossimo? In fila, con ordine, non faccio storie.",
		"C'è qualcun altro che aspetta? No? Peccato.",
		"Chi altro vuole un turno? Non fate i timidi.",
	},
	["race.orc.victory.w09.004"] = {
		"alza un pugno e lancia un grido breve e roco, il verso di un orco soddisfatto del lavoro della giornata.",
		"si asciuga la fronte col dorso del polso verde e sorride attorno alle zanne.",
	},
	["race.orc.victory.w09.005"] = {
		"Ha lottato per la sua vita, come avrei fatto io. Niente vanterie. Solo il silenzio dopo.",
		"Qualcosa è morto perché io potessi continuare a camminare. Gli orchi non fingono che non sia niente.",
	},
	["race.orc.victory.w09.006"] = {
		"Ah! Forza e onore, entrambi intatti!",
		"Vittoria, e neanche una goccia di vergogna!",
		"Vinta, e vinta pulita! Lok'tar!",
	},
	["race.orc.victory.w09.007"] = {
		"Mi è venuto un appetito. In questo mondo c'è un cinghiale che porta il mio nome.",
		"Combattere mette fame a un orco. Vincere, ancora di più.",
		"Una lotta prima di mangiare è il miglior condimento, dice la mia pancia.",
	},
	["race.orc.victory.w09.008"] = {
		"Antenati, questa era per voi.",
		"Spiriti, prendete nota. È stata fatta come si deve.",
	},
	["race.orc.victory.w09.009"] = {
		"Gli araldi di Orgrimmar dicono che il Capoguerra vuole un'Orda che combatte per proteggere, non per conquistare. Questa la posso sostenere.",
		"Non per conquistare, solo per la strada davanti. È l'Orda che chiede il Capoguerra, ed è quella in cui combatto.",
	},
	["race.orc.victory.w09.010"] = {
		"La prossima volta ti servirà un amico più grosso. Anzi, due.",
		"Dillo ai tuoi amici. Anzi no. Mi piacciono le sorprese.",
		"La prossima volta prenditela con qualcuno più piccolo. Ce n'è in abbondanza.",
	},
	["race.orc.victory.w09.011"] = {
		"sputa, si pulisce la bocca e si guarda intorno in cerca della prossima cosa, senza fretta.",
		"scuote le braccia per scacciare il formicolio e rivolge al nemico abbattuto un breve cenno di rispetto.",
	},
	["race.orc.victory.w09.012"] = {
		"Il sudore che brucia negli occhi, braccia pesanti come pietra. La paga onesta di un orco.",
		"Dolori dappertutto, ma il cuore batte. Sulla terra rossa lo chiamerebbero un buon giorno.",
		"Lividi, graffi, e la vittoria. Gli orchi sono fatti per giorni così.",
	},
	["race.orc.victory.w09.013"] = {
		"Torna nel Nether. Gli orchi hanno smesso di essere i tuoi cani.",
		"Un demone in meno. Hellscream ne avrebbe riso, dicono a Orgrimmar.",
	},
	["race.orc.victory.w09.014"] = {
		"Se qualcuno ha visto, voglio che si sappia che è sembrato facile. Altrimenti lo racconterò con generosità.",
		"Se nessuno ha visto, peccato. Più tardi la racconterò più grande: si può.",
	},
	["race.orc.victory.w09.015"] = {
		"Sistemato. Dov'è che stavo andando?",
		"Bene. Questa è chiusa. Avanti, si riparte.",
		"Bene. E adesso, dov'è finita la strada?",
	},
	["race.orc.victory.w09.016"] = {
		"Gli anziani di Orgrimmar dicono che la vecchia Orda vinceva le battaglie e perdeva sé stessa. Io ho vinto questa e ho tenuto stretto chi sono. È lo scambio migliore.",
		"Una vittoria che mi lascia uguale a prima. Gli anziani ammettono che l'Orda della loro giovinezza non sempre poteva dirlo.",
	},
	["race.orc.victory.w09.017"] = {
		"Così un orco sistema le cose: senza giri di parole, e per sempre.",
		"Semplice, e chiuso. Nessun altro modo merita questo nome.",
	},
]==])

NS:RegisterContextTexts("race:orc", "itIT", "base_spells", [==[
	["race.orc.attack.001"] = {
		"Le mani libere colpiscono più forte!",
		"Per i clan, e per i caduti!",
		"Questo è per i campi!",
	},
	["race.orc.buff.001"] = {
		"Tieni, un po' di testardaggine da orco. È il regalo migliore che ho.",
		"Ecco. Combatti come se i clan ti stessero guardando.",
	},
	["race.orc.heal.001"] = {
		"In piedi. Gli orchi sono usciti da cose peggiori.",
		"Stringi i denti e lascia che si richiuda. Una cicatrice è solo una storia con il coperchio.",
	},
	["race.orc.heal.w06.001"] = {
		"Annoda e rimettiti in marcia. I vecchi guerrieri dicono che una ferita per cui ti fermi è una ferita che vince.",
		"Benda, nodo, fatto. Gli orchi hanno sanguinato su terreni peggiori di questo.",
		"Stoffa, i denti per stringere il nodo, e di nuovo in piedi. Basta così.",
	},
	["race.orc.attack.w09.001"] = {
		"Terra rossa e pelle verde, tutto dietro questo colpo!",
		"Eccoti un po' di quella forza da orchi di cui hai sentito parlare!",
		"Colpire forte, colpire subito: così fanno gli orchi!",
	},
	["race.orc.attack.w09.002"] = {
		"scopre le zanne, e l'attacco parte con un grugnito che sale dal fondo della pancia.",
		"socchiude gli occhi, zanne in vista, e ci mette tutto quello che ha.",
		"ringhia, basso e breve, come un lupo di Durotar che avverte una volta prima di mordere.",
	},
	["race.orc.attack.w09.003"] = {
		"Forza senza furia. Gli anziani dicono che ce l'ha insegnato il Capoguerra, e colpisce lo stesso.",
		"Niente furia. Le mani ferme colpiscono più giuste di una testa in fiamme.",
	},
	["race.orc.attack.w09.004"] = {
		"Troppa lentezza. Gli orchi non aspettano il permesso.",
		"Tu ci stavi ancora pensando. Io no.",
		"Esita una volta davanti a un orco. Una sola.",
	},
	["race.orc.buff.w09.001"] = {
		"Tutto a posto. La forza non è cosa che un orco tenga per sé: serve a chi ne ha bisogno, e a volte quello sono io.",
		"Fatto. Qualunque cosa arrivi ora, troverà qualcosa di preparato.",
	},
	["race.orc.buff.w09.002"] = {
		"fa ruotare le spalle ed emette un grugnito basso, come un lupo che si assesta prima della caccia.",
		"si raddrizza, zanne serrate, e la prontezza della sua gente si legge tutta nella postura.",
		"pianta i piedi e lascia che la prontezza si posi, salda come roccia rossa.",
	},
	["race.orc.buff.w09.003"] = {
		"Ecco. Ora la strada può portare ciò che vuole.",
		"Bene. Qualunque cosa aspetti là fuori, avrà una brutta sorpresa.",
		"Preparativi fatti. Durotar te lo insegna: là fuori niente aspetta i tuoi comodi.",
	},
	["race.orc.buff.w09.004"] = {
		"Anche prepararsi è una forma di onore. Lo devi a chi conta su di te.",
		"Gli orchi di Thrall non si buttano nella mischia impreparati. Quello è finito con la vecchia Orda.",
	},
	["race.orc.heal.w09.001"] = {
		"Si sta chiudendo. Gli orchi guariscono come litigano: con testardaggine, e brontolando parecchio.",
		"Meglio. Il corpo sa il suo mestiere; si lamenta, come ogni orco, ma lo fa.",
		"Guarisco. Brontolando, certo, ma guarisco.",
	},
	["race.orc.heal.w09.002"] = {
		"Il dolore? Ne ho sentito parlare. Non mi fa effetto.",
		"Sistemata. Il dolore può aspettare fuori insieme agli altri piagnoni.",
		"Male? Un po'. Paura? Per niente.",
	},
	["race.orc.heal.w09.003"] = {
		"Denti serrati sul bruciore, e poi passa. Gli orchi non fanno cerimonie per guarire.",
		"Niente storie. Una ferita è un debito che il corpo salda; io resto lì mentre paga.",
	},
	["race.orc.heal.w09.004"] = {
		"flette una mano verde, guarda la pelle lacerata richiudersi e grugnisce come per una cosa dovuta.",
		"fa ruotare una spalla finché la rigidità non cede, poi le fa un cenno, come a un lupo testardo che alla fine ha obbedito.",
	},
	["race.orc.heal.w09.005"] = {
		"Le ferite si chiudono e c'è bisogno di me. Non c'è tempo per stare male con del lavoro ancora davanti.",
		"Guarisci in fretta. Quello che resta là fuori non aspetta mentre mi lecco le ferite.",
		"Basta così. Il resto della guarigione può avvenire camminando.",
	},
	["race.orc.heal.w09.006"] = {
		"Sarebbe venuta una bella cicatrice. Agli orchi piacciono le cicatrici. Peccato.",
		"Quasi una cicatrice da mostrare in giro. Quasi.",
	},
	["race.orc.heal.w09.007"] = {
		"Imprudenza mia. Ci ho infilato la testa senza pensarci. Il prossimo nemico avrà più rispetto e meno del mio sangue.",
		"Colpa mia. L'orgoglio ha colpito per primo e ha pensato dopo.",
	},
	["race.orc.heal.w09.008"] = {
		"Bene. In piedi, e con il doppio della testardaggine.",
		"Ecco. In piedi, e d'umore peggiore per chiunque venga dopo.",
		"Su di nuovo. Chi mi ha buttato giù avrebbe dovuto finire il lavoro.",
	},
	["race.orc.heal.w09.009"] = {
		"Pelle verde, dura come quella di un kodo. La ferita si sta già arrendendo.",
		"Gli orchi guariscono come la terra di Durotar: lentamente, duramente, e per sempre.",
	},
	["race.orc.heal.w09.010"] = {
		"Stringila tanto da far lacrimare gli occhi. Se non brucia, non è legata.",
		"Stoffa intorno, tirata forte. Pelle verde sotto lino bianco; il lino non resterà bianco a lungo.",
	},
	["race.orc.heal.w09.011"] = {
		"Una pietra verde per {g:un orco verde|un'orchessa verde}. Almeno siamo intonati.",
		"Fredda nel palmo, calda nella pancia. Strana pietruzza. Brava pietruzza.",
	},
	["race.orc.heal.w09.012"] = {
		"Piano, {target}. Gli spiriti della terra e dell'acqua ascoltano. Lasciali lavorare.",
		"Non muoverti. Gli elementi non mi devono niente, ma oggi sono generosi.",
		"Calma, {target}. La terra ha rimesso in sesto di peggio.",
	},
	["race.orc.heal.w09.013"] = {
		"Ecco, {target}. Cerca di sanguinare meno: non sono un pozzo senza fondo.",
		"Tutto chiuso. La prossima volta, abbassati.",
		"Fatto. Mi devi un boccale e una spiegazione.",
	},
	["race.orc.heal.w09.014"] = {
		"mormora parole basse agli spiriti, una mano verde tesa sopra chi è ferito.",
		"parla agli elementi con voce ruvida e sommessa, come un orco parla a un vecchio amico.",
	},
	["race.orc.heal.w09.015"] = {
		"Le vie degli sciamani erano quasi perdute, dicono gli anziani, finché il Capoguerra non ha richiamato gli spiriti. Ogni ferita che chiudo, gliela devo un po'.",
		"Rompere è facile. Gli orchi ci sono diventati bravissimi. Riparare è il mestiere più difficile, e il migliore.",
	},
	["race.orc.heal.w09.016"] = {
		"In campo, {target}. L'Orda non lascia i suoi nella polvere.",
		"In piedi. Gli orchi si caricano in spalla i feriti, ma preferirei che camminassi.",
		"Alzati, {target}. C'è onore nel rialzarsi.",
	},
	["race.orc.heal.w09.017"] = {
		"Spiriti, ho chiesto e avete risposto. Vi ringrazierò come si deve quando sarà finita.",
		"Gli elementi hanno dato senza chiedere. Un orco non dimentica un debito così.",
	},
	["race.orc.heal.w09.018"] = {
		"Un po' della mia forza, data in pasto al demone. Legato e nutrito, e serve: il contrario fu l'errore della vecchia Orda.",
		"Nutrirlo con le mie vene e tenere il guinzaglio corto. La vecchia Orda il guinzaglio lo lasciò ai demoni. Io no.",
	},
	["race.orc.rezother.w09.001"] = {
		"Non ancora. Gli antenati possono tenerti il posto caldo ancora un po'.",
		"La tua strada non è finita. Gli antenati dovranno avere pazienza.",
		"Resta ancora un po'. Da questa parte c'è ancora lavoro per te.",
	},
	["race.orc.rezother.w09.002"] = {
		"Ho chiamato, e qualcosa ha risposto da molto lontano. Gli spiriti sono gentili, dicono gli sciamani, quando la chiamata è sincera.",
		"Lontano dal baratro. Gli orchi hanno già perso abbastanza per mano della morte; questo non se lo prende.",
	},
	["race.orc.rezother.w09.003"] = {
		"si inginocchia, un pugno premuto a terra, e aspetta con cupa pazienza che la vita riprenda.",
		"china la testa e mormora qualcosa di basso e ruvido, una supplica agli spiriti che ascoltano.",
	},
	["race.orc.travel.w09.001"] = {
		"Una pietra del ritorno: l'unica magia di cui si fida ogni orco. Conosce una parola sola, e la parola è casa.",
		"Stringo la pietra e penso alla polvere rossa. È quanto di più simile un orco abbia a una preghiera che riceve sempre risposta.",
		"La pietra tira. Certi orchi brontolano che camminare tempra il carattere. Sulla strada di casa non brontola nessuno.",
	},
	["race.orc.buff.w38.top.001"] = {
		"I miei vecchi, prima di ogni marcia, li aizzavano alla furia. Io mi preparo in silenzio, per scelta mia. È una differenza pagata cara.",
		"A questo posso provvedere da me. Il resto dipende dagli altri, e l'ho accettato.",
	},
	["race.orc.buff.w38.top.002"] = {
		"Tieni, {target}. Se dopo questo finisci a terra, non sarà per mancanza di aiuto.",
		"È forza, e te la do senza debiti. Ti chiedo solo di non sprecarla.",
	},
]==])

NS:RegisterContextTexts("race:orc", "itIT", "base_life", [==[
	["death.orc.01"] = {
		"Antenati... preparate un posto al fuoco...",
		"Antenati... non arrivo a mani vuote...",
	},
	["rez.orc.01"] = {
		"Gli Antenati mi hanno rimandato indietro. Dicono che non ho finito.",
		"Gli Antenati non mi vogliono ancora. Peggio per i miei nemici.",
	},
	["lvl.12"] = {
		"Più forte! I miei nemici impareranno il mio nome nel modo peggiore.",
		"Più forte! Portatemi qualcuno da battere!",
	},
	["race.orc.levelup.w09.001"] = {
		"Più forte di ieri. Gli orchi non contano gli anni: contano quanto riescono a sollevare.",
		"In me c'è più di prima. Gli anziani misurano un orco dal peso che porta, e il mio è appena cresciuto.",
	},
]==])

NS:RegisterContextTexts("race:orc", "itIT", "base_exploration", [==[
	["muse.orc.01"] = {
		"I nostri padri hanno bevuto il sangue sbagliato. Noi dobbiamo meritare il nostro.",
		"Le nostre catene sono state spezzate. Tocca a noi non forgiarne di nuove.",
	},
	["race.orc.muse.001"] = {
		"Nei campi il peggio non erano mai le mura. Era quella lunga stanchezza grigia, e i giorni che nessuno si prendeva la briga di contare.",
		"Ricordo orchi nei campi che fissavano il vuoto per ore. Quando sento quell'immobilità che mi sale addosso, mi rimetto in movimento.",
		"I campi hanno insegnato a un popolo intero a stare seduto ad aspettare. Io ho già aspettato abbastanza per una vita.",
	},
	["race.orc.muse.002"] = {
		"Gli orchi anziani parlano ancora del giorno in cui gli spiriti tornarono a rispondere a uno sciamano. Alcuni piangono, nel raccontarlo.",
		"Un tempo abbiamo dimenticato gli elementi e abbiamo parlato ai demoni. Gli spiriti ci hanno accolto lo stesso. Cerco di meritarlo.",
		"Terra, fuoco, acqua, aria, e sopra tutto gli antenati. Semplice, dicono i vecchi sciamani. Siamo stati stolti ad aver bisogno di sentircelo dire due volte.",
	},
	["race.orc.muse.003"] = {
		"Gli umani credono che gli orchi sappiano solo grugnire. Sappiamo anche gridare, cantare e lamentarci del cibo.",
		"Zug zug. Sì, è una parola. No, non te la spiego.",
	},
	["race.orc.muse.004"] = {
		"C'è una fame nel nostro sangue che ci è stata messa, non che ci è nata. Certi giorni la sento muoversi. Non la nutro.",
		"Gli occhi dei nostri nonni bruciavano rossi per un dono che era un guinzaglio. I miei sono limpidi, e intendo tenerli così.",
	},
	["race.orc.muse.005"] = {
		"Thrall è cresciuto schiavo tra gli umani, eppure è tornato da noi come capo. Se ci è riuscito lui, posso diventare qualcuno anch'io.",
		"Il Capoguerra avrebbe potuto odiare tutti. Ha scelto di costruire. Ci penso quando mi sale la collera.",
		"Durotar porta il nome del padre di Thrall. Un figlio che dà a una terra il nome di un padre mai conosciuto: c'è dentro la storia di un intero popolo.",
	},
	["race.orc.muse.006"] = {
		"L'onore non si vince. Si mantiene, ogni giorno, come il filo di una lama.",
		"La forza la trova chiunque. L'onore va portato, e pesa di più quando nessuno guarda.",
		"Vinci sporco e avrai solo vinto. Vinci pulito e avrai qualcosa da raccontare ai tuoi figli.",
	},
	["race.orc.muse.007"] = {
		"fa ruotare le spalle e schiocca le nocche una a una, un vecchio rito prima di pensare a qualcosa di difficile.",
		"si accovaccia accanto alla pietra più vicina e passa il pollice nella polvere, come per controllare se è rossa.",
		"canticchia a mezza voce un'aria bassa dei clan, quasi senza accorgersene.",
	},
	["race.orc.muse.008"] = {
		"I vecchi dei clan avevano mani come cuoio e risate come frane. Chiedilo a qualunque orco: è la risata che resta.",
		"Gli anziani dicono che un orco è tre cose: un clan, una parola e un fuoco a cui tornare. I clan oggi sono dispersi. Le altre due sta a me tenerle.",
	},
	["race.orc.muse.009"] = {
		"Lok'tar ogar. Vittoria o morte. Quasi sempre mi accontenterei della vittoria e di un pasto caldo.",
		"Vittoria o morte, dice il vecchio grido. Preferisco la prima, ma dalla seconda non scapperò.",
	},
	["race.orc.muse.010"] = {
		"Delle terre verdi non mi fido. Troppo morbide. Una terra così facile da abitare ha sempre sopra il nome di qualcun altro.",
		"Mi fido dei paesi secchi. Sai dov'è l'acqua, perché te la sei dovuta guadagnare.",
	},
	["race.orc.muse.011"] = {
		"La pace va benissimo. Tengo solo l'arma affilata, nel caso la pace cambi idea.",
		"Tutti si aspettano che un orco sfondi la porta. A volte busso, solo per vedere le loro facce.",
		"La pazienza di un orco è una miccia corta. Corta, ma alla fine brucia fino in fondo.",
	},
	["race.orc.muse.012"] = {
		"Grom Hellscream bevve per primo il sangue del demone, e alla fine fu lui a uccidere il demone. La vergogna e la sua risposta, in un solo orco.",
		"La morte di Hellscream ci ha liberato dalla maledizione del sangue. Ogni respiro libero di un orco gli deve qualcosa, qualunque cosa abbia fatto prima.",
	},
	["race.orc.subzone_enter.001"] = {
		"{subzone}. Prima di ogni altra cosa guardo le alture e la via d'uscita. Questo almeno i campi me l'hanno insegnato.",
		"{subzone}. La prima cosa che un orco cerca: dov'è l'acqua, e chi la sorveglia.",
		"{subzone}. Ci entro come se ne possedessi una parte. Vecchia abitudine di un popolo che un tempo non possedeva niente.",
	},
	["race.orc.landmark.w02.01"] = {
		"{landmark}. Prima di riposare da qualsiasi parte, ne trovo il lato debole. Le vecchie lezioni restano.",
		"{landmark}. Guardo chi lo tiene e quanto bene. Un posto tenuto male è solo un posto che aspetta il prossimo padrone.",
	},
	["race.orc.subzone_enter.w02.01"] = {
		"entrando in {subzone} fa schioccare il collo, e lo sguardo passa da un riparo all'altro, come gli orchi imparano presto a fare.",
		"annusa l'aria di {subzone} e sputa di lato, come a dire che il posto può andare.",
	},
	["race.orc.landmark.w09.001"] = {
		"{landmark}. Gli altri popoli innalzano pietre per essere ricordati. Gli orchi preferiscono le storie. Le pietre sono più silenziose al riguardo.",
		"{landmark}. Un nome su una mappa. Un orco ricorda un posto per quello che ci è successo, e io non ho ancora deciso cosa sarà.",
		"{landmark}. Mi guardo intorno e in testa gli do un nome tutto mio. Gli orchi non sono mai stati bravi a tenersi i nomi degli altri.",
	},
	["race.orc.landmark.w09.002"] = {
		"si ferma a {landmark} e pianta i piedi larghi, squadrando il posto come un lupo squadra una tana sconosciuta.",
		"si arresta arrivando a {landmark}, abbraccia il luogo con una lenta occhiata e lascia andare un breve grugnito che forse è approvazione.",
		"fa una pausa a {landmark}, una mano appoggiata alla cintura, e soppesa il posto con lo sguardo franco della sua gente.",
	},
	["race.orc.muse.w09.001"] = {
		"Polvere rossa nelle cuciture di tutto ciò che possiedo. La lavo via e Durotar trova il modo di rientrare. Ho smesso di provarci.",
		"Per quanto lontano io vada, a fine giornata scuoto polvere rossa dagli stivali. Durotar non lascia andare i suoi.",
		"In qualche angolo dello zaino c'è sempre un pizzico di Durotar. Non ce l'ho mai messo io. Viene con me lo stesso.",
	},
	["race.orc.muse.w09.002"] = {
		"I vecchi ricordano i campi non tanto per le sbarre quanto per il torpore: clan interi che avevano scordato perché alzarsi. Io mi alzo spesso. Forse è per questo.",
		"Gli anziani parlano del torpore dei campi come di una malattia dello spirito. La guerra di Thrall l'ha guarita, dicono. Io credo che dorma soltanto, e che ogni orco la tenga addormentata a modo suo.",
		"Nei campi, dicono i vecchi, la catena peggiore era quella che nessuno vedeva. Io non sto mai con le mani in mano a lungo. È l'unica chiave che conosco.",
	},
	["race.orc.muse.w09.003"] = {
		"Quando un orco ride, la gente si guarda intorno cercando la rissa. È solo una risata. Di solito.",
		"Una risata d'orco svuota una taverna più in fretta di una rissa. Ci stiamo lavorando. Piano.",
	},
	["race.orc.muse.w09.004"] = {
		"Gli elementi non sono gentili, dicono gli sciamani: sono onesti. Il fuoco brucia chiunque lo tocchi. In un certo senso la trovo una cosa riposante.",
		"La terra regge, l'acqua scorre, il fuoco prende, l'aria porta: così li nomina un vecchio sciamano. Abbastanza semplice perché un orco lo ricordi, abbastanza duro per viverci.",
		"Agli spiriti non importa quanto sono forte. Guardano come sto in piedi. Mi ci è voluto un po' per capire la differenza.",
	},
	["race.orc.muse.w09.005"] = {
		"I Warsong tagliano ancora legname ad Ashenvale con le frecce degli elfi della notte che fischiano intorno. Il clan di Hellscream non ha mai imparato a fare le cose nel modo facile.",
		"Ad Ashenvale Hellscream ha messo fine alla maledizione, e alla propria vita insieme a lei. I Warsong sono ancora lì, ad abbattere alberi nel suo nome. In quel clan la testardaggine scorre come la linfa.",
		"Ogni tronco che esce da Ashenvale si paga due volte, dicono i Warsong: una in sudore, una in frecce. Loro pagano lo stesso.",
	},
	["race.orc.muse.w09.006"] = {
		"si asciuga il sudore dalla fronte con il dorso di un pugno verde, poi osserva il pugno come se avesse fatto qualcosa di furbo.",
		"passa lentamente il pollice sul filo di una zanna, come certuni si lisciano la barba quando pensano.",
		"pianta il peso su entrambi i piedi come un palo conficcato nel terreno, e si fa immobile per pensare.",
	},
	["race.orc.muse.w09.007"] = {
		"Un lupo ti dice chiaro e tondo cosa pensa di te. Per forza orchi e lupi vanno d'accordo: nessuno dei due ha pazienza per le allusioni.",
		"I Frostwolf cavalcavano lupi prima di qualunque altra cosa, dicono i vecchi. Un lupo è un amico che non finge mai. Me ne servirebbero di più.",
		"Dai a un lupo carne e rispetto, in quest'ordine, e ti seguirà ovunque. Certi orchi non sono poi tanto diversi.",
	},
	["race.orc.muse.w09.008"] = {
		"I troll Darkspear ridono di cose di cui io non riderei, e combattono al nostro fianco senza farselo chiedere due volte. Ho smesso di cercare di capire la prima parte.",
		"La gente di Vol'jin mantiene la parola e si tiene i suoi segreti. Alleati strani, i troll. Buoni alleati.",
		"Troll nella Valley of Trials, troll a Sen'jin, troll alle nostre spalle in ogni scontro. Senza quelle braccia lunghe e quelle risate l'Orda sarebbe una cosa più piccola.",
	},
	["race.orc.muse.w09.009"] = {
		"I tauren ci hanno aiutato quando avevano poche ragioni per farlo. Cairne Bloodhoof non dimentica un amico, e un orco non dovrebbe dimenticare un tauren.",
		"Un tauren ascolta fino in fondo prima di rispondere. Sto cercando di impararlo. Ci vuole tempo.",
		"Quando gli orchi arrivarono su Kalimdor, raccontano gli anziani, furono i tauren a mostrarci dov'era l'acqua. Un debito così non si estingue, e io non voglio che si estingua.",
	},
	["race.orc.muse.w09.010"] = {
		"I Reietti stanno nell'Orda perché Thrall l'ha permesso. Io do loro quello che dà il Capoguerra: un'occasione, e un occhio attento.",
		"Cose morte che parlano, commerciano e rispettano un patto. Non devo per forza farmele piacere. Devo solo guardare se lo rispettano.",
		"I Reietti sanno di tomba e delle boccette dei loro speziali. Preferisco stare sopravvento. Ma odiano il Flagello quanto chiunque altro, e questo conta.",
	},
	["race.orc.muse.w09.011"] = {
		"Quelli del Burning Blade hanno le nostre facce e sussurrano di nuovo la vecchia fame alle orecchie degli orchi. Un nemico fuori dalle mura lo capisco. Questo lo odio.",
		"Nelle grotte sotto la stessa Orgrimmar il Burning Blade si riuniva in segreto. I demoni hanno perso la presa su di noi. Non hanno smesso di allungare le mani.",
		"Ogni orco che entra nel Burning Blade è una porta aperta dall'interno. Io le porte le tengo d'occhio.",
	},
	["race.orc.muse.w09.012"] = {
		"Coda di scorpione arrostita. Sa di cuoio di stivale con un rancore. Ne prendo ancora.",
		"Cucina di Durotar: lo prendi, lo cuoci, ci litighi sopra. In quest'ordine.",
	},
	["race.orc.muse.w09.013"] = {
		"Thrall ci ha dato l'angolo più duro di Kalimdor, e secondo me ha scelto bene. Pochi desiderano una terra di roccia e spine, perciò pochi vengono a prendersela.",
		"Roccia, spine e terra rossa: Durotar non regala niente. Proprio per questo ogni orco che ci vive sa quanto vale una cosa.",
		"Gli altri popoli si stabiliscono dove si vive bene. Gli orchi si sono stabiliti dove si vive male e l'hanno fatta loro. C'è un orgoglio in questo che a un umano non saprei mai spiegare.",
	},
	["race.orc.muse.w09.014"] = {
		"Draenor è una parola che gli anziani pronunciano piano, come se potesse rompersi. Qualunque cosa abbiano visto laggiù, ce l'hanno ancora in faccia.",
		"Pianure verdi e fiumi larghi, dicono i vecchi, prima che il fel bruciasse il mondo da cui veniamo. Lo raccontano come si sfiora una vecchia cicatrice.",
		"Chiedi a un anziano di Draenor e aspetta. La risposta arriva lenta, e non parla mai della terra. Parla di chi ci stava sopra.",
	},
	["race.orc.muse.w09.015"] = {
		"Di' quello che pensi. Io farò lo stesso. Torneremo a casa prima tutti e due.",
		"Parla chiaro o taci. Gli orchi non hanno orecchio per gli indovinelli.",
		"Se servono tre frasi per dirlo, ne basta una.",
	},
	["race.orc.muse.w09.016"] = {
		"Gli antenati guardano, dicono gli sciamani. Io non li immagino severi. Li immagino curiosi, in attesa di vedere cosa fa un orco con una vita libera.",
		"Mi piacerebbe che gli antenati mi vedessero fare bene una cosa al giorno. Non grandi imprese. Cose fatte bene.",
		"Qualunque cosa pensino di noi, gli antenati hanno conosciuto la maledizione e sanno che è spezzata. Devono guardare questa generazione con una specie di meraviglia.",
	},
	["race.orc.muse.w09.017"] = {
		"Orgrimmar porta il nome di Doomhammer, e Thrall porta il suo martello. La nostra città e il nostro Capoguerra custodiscono entrambi la fiducia di un orco morto. Una base pesante su cui costruire, e solida.",
		"Ogni volta che dico Orgrimmar dico anche il nome di Doomhammer. Una città che ricorda i suoi morti a ogni saluto. Mi piace.",
		"Una città che porta il nome di un capo caduto, governata da colui di cui si fidava. Gli orchi costruiscono sulla memoria più che sulla pietra.",
	},
	["race.orc.muse.w09.018"] = {
		"Gli umani trasalgono quando sorrido. Dicono che con le zanne sembra una minaccia. Ho deciso di sorridere di più.",
		"Un orco che sorride rende nervosi gli umani. Non è un problema mio, ma è il mio divertimento.",
	},
	["race.orc.muse.w09.019"] = {
		"La forza è facile da mostrare e difficile da puntare. La prima parte la impara chiunque in fretta. La seconda richiede una vita.",
		"Un braccio forte è un dono del corpo. Sapere quando tenerlo fermo è un dono dello spirito, dicono gli sciamani. Su quello ci sto ancora lavorando.",
		"Colpire forte è la prima lezione della forza. L'ultima è scegliere cosa non colpire.",
	},
	["race.orc.muse.w09.020"] = {
		"Gli anziani raccontano la traversata: navi prese agli umani, un mare che nessuno conosceva e la parola di un profeta, che oltre quel mare una terra aspettava. Aspettava davvero. Era quasi tutta roccia, ma aspettava.",
		"Gli orchi non sono marinai. Eppure i vecchi hanno attraversato un mare intero per arrivare qui, perché Thrall l'aveva detto. Quando dubito del Capoguerra, me ne ricordo.",
		"Ogni orco su Kalimdor sta all'altro capo di un viaggio per mare. Alcuni ce l'hanno fatta, raccontano gli anziani; altri se li è tenuti il mare. Non se ne parla molto.",
	},
	["race.orc.muse.w09.021"] = {
		"batte con due dita un ritmo pesante e regolare, il polso dei tamburi di guerra di Orgrimmar, senza sembrare accorgersene.",
		"si batte piano il pugno chiuso sul petto, una volta, due, come a tenere il tempo di una marcia che sente solo {g:lui|lei}.",
	},
	["race.orc.muse.w09.022"] = {
		"Orchi, troll, tauren, Reietti: l'Orda è fatta di popoli che nessun altro voleva. Non è una debolezza. È la malta.",
		"Nessuno ha scelto l'Orda perché la vita era facile. L'abbiamo scelta perché l'alternativa era la solitudine. Ne viene fuori una compagnia fedele.",
		"L'Orda è una casa strana. Tutti hanno cicatrici, e nessuno è il primo a chiederne.",
	},
	["race.orc.muse.w09.023"] = {
		"Gli orchi sono rumorosi, lo dicono tutti. Nessuno ci vede nei momenti quieti, quando ce ne stiamo con i nostri pensieri come con un sasso in mano.",
		"C'è un silenzio che gli orchi tengono per sé. Quasi nessuno lo sente. È proprio questo lo scopo.",
		"Mi piace il chiasso dell'Orda. A volte mi piace di più questa quiete. Non che lo ammetterei ad alta voce.",
	},
	["race.orc.muse.w09.024"] = {
		"Gli umani hanno costruito i campi e l'hanno chiamata clemenza. I vecchi non l'hanno perdonato, e non sarò io a dire che dovrebbero.",
		"Qualcuno dice che l'Alleanza e l'Orda potrebbero fare la pace. Forse. Prima chiedilo ai vecchi che sono stati dietro le mura dei campi, e ascolta quanto ci mettono a rispondere.",
		"Non odio gli umani. Ricordo soltanto, per conto di chi non può dimenticare, che cosa hanno fatto di noi quando eravamo deboli.",
	},
	["race.orc.muse.w09.025"] = {
		"Ogni panca di una città goblin scricchiola quando ci si siede un orco. Io la prendo come un applauso.",
		"I goblin costruiscono tutto per clienti della loro taglia e fanno prezzi della taglia di un orco. Mi va bene solo metà della faccenda.",
	},
	["race.orc.muse.w09.026"] = {
		"Le Barrens: erba gialla, spine improvvise, e niente che fermi lo sguardo. Lì non mi sento mai {g:osservato|osservata}. Solo {g:piccolo|piccola}.",
		"Nelle Barrens la terra continua e basta, piatta e secca, finché l'occhio si arrende prima della strada. Un buon posto per svuotare la testa.",
		"Durotar è stretta e rossa. Le Barrens sono larghe, gialle e non finiscono mai. Passare dall'una alle altre è come fare un respiro profondo.",
	},
	["race.orc.muse.w09.027"] = {
		"Crossroads sta in mezzo alle Barrens come un pugno piantato su un tavolo. Chi la tiene, tiene le strade. La teniamo noi.",
		"Prima o poi ogni carovana delle Barrens passa da Crossroads. Un forte piccolo con un compito grande. Rispetto le cose così.",
	},
	["race.orc.muse.w09.028"] = {
		"Alcuni orchi evocano ancora i demoni, e l'Orda lo permette, con un occhio aperto. Dopo quello che il fel ci ha fatto, capisco sia la paura sia la voglia di domarlo.",
		"Gli stregoni camminano di nuovo per Orgrimmar. Quando passano, i vecchi tacciono. Un popolo che un tempo apparteneva ai demoni ora prova a possederli. Spero che funzioni.",
		"Un tempo il fel teneva ogni orco al guinzaglio. Adesso alcuni di noi tengono il guinzaglio al posto suo. Agli anziani non piace, e non hanno torto a sorvegliare.",
	},
	["race.orc.muse.w09.029"] = {
		"Affrontami a viso aperto e ti rispetterò, comunque vada. Pugnalami alle spalle e farò un'eccezione.",
		"Combatti onestamente e farò lo stesso. Mentimi, e conoscerai l'altra faccia di un orco.",
	},
	["race.orc.muse.w09.030"] = {
		"Razor Hill è tutta spuntoni, fumo e grida. Se qualcuno mi chiedesse di disegnare l'Orda, disegnerei quella.",
		"Nessuno ha costruito Razor Hill per bellezza. È una collina con mura, spuntoni e una fucina, e ogni orco che ci passa sta un po' più dritto.",
	},
	["race.orc.muse.w09.031"] = {
		"La chiamano Valley of Trials, come se una sola valle potesse contenerle tutte. Le prove vere vengono dopo. La valle insegna soltanto ad aspettarsele.",
		"Valley of Trials è un nome gentile per un posto duro, e quel posto duro è un inizio gentile per la vita di un orco.",
	},
	["race.orc.muse.w09.032"] = {
		"Gli orchi non temono tanto la morte quanto una morte inutile. Una morte che non compra niente è l'unica che rifiuterei.",
		"Quando toccherà a me, voglio che sia per qualcosa. I vecchi guerrieri dicono che è tutto quello che un orco può chiedere, e più di quanto ottengano quasi tutti.",
		"Morire non è la vergogna. Morire per niente, quella sì. È una delle poche cose su cui ogni orco che conosco è d'accordo.",
	},
	["race.orc.muse.w09.033"] = {
		"I cinghiali di Durotar sono magri, cattivi e offesi da tutto. Li rispetto. E me li mangio.",
		"Un cinghiale di Durotar carica prima e non pensa mai. Certi orchi sono uguali. Quegli orchi danno belle storie, e brevi.",
	},
	["race.orc.muse.w09.034"] = {
		"Rend Blackhand tiene i Blackrock nella loro montagna, ancora inchinati a qualunque padrone li voglia. Hanno la nostra pelle verde e i nomi dei nostri clan. È questo che rende tutto peggiore.",
		"I Blackrock di Rend hanno scelto la vecchia strada: padroni e catene, solo con un drago al posto di un demone. Ogni orco dell'Orda è una risposta a loro.",
		"Certi orchi non si sono mai lasciati alle spalle la vecchia Orda. I Blackrock di Rend stanno ancora nella loro montagna a servire un drago. Orchi liberi e orchi in catene, e loro hanno scelto le catene.",
	},
	["race.orc.muse.w09.035"] = {
		"Lontano, nel freddo dei monti di Alterac, i Frostwolf custodiscono la loro valle e i loro lupi. Thrall è nato da quel clan. Ogni orco ne va un po' fiero.",
		"I Frostwolf resistettero sulle montagne mentre il resto di noi era in catene, dicono i vecchi. Esuli che non avevano mai dimenticato cosa fosse un orco. Gli dobbiamo più di quanto diciamo.",
		"Di tutti i clan, i Frostwolf sono quelli che hanno custodito meglio le vecchie usanze, lassù sui monti di Alterac. Quando voglio sapere cosa dovrebbe essere un orco, penso a loro.",
	},
	["race.orc.muse.w09.036"] = {
		"I goblin vendono sia all'Orda sia all'Alleanza. Almeno sono onesti nell'essere disonesti.",
		"Un goblin ti vende una corda e poi vende l'altro capo al tuo nemico. Comunque, la corda di solito è buona.",
	},
	["race.orc.muse.w09.037"] = {
		"Il mio popolo è passato da schiavo dei demoni a prigioniero degli umani a costruttore di una città, nell'arco di una vita sola. Qualunque cosa venga dopo, non scommetterei contro di noi.",
		"Non molto tempo fa gli orchi non avevano una casa loro. Ora c'è Orgrimmar, c'è Razor Hill, c'è Crossroads. Chiedi a un orco se le cose possono cambiare. Le prove siamo noi.",
		"Dalle catene a una città nostra, più in fretta di quanto chiunque credesse possibile. Certi giorni guardo Orgrimmar e penso: questa l'abbiamo fatta noi.",
	},
	["race.orc.muse.w09.038"] = {
		"stringe a pugno una mano verde e la riapre, piano, come per controllare che risponda ancora.",
		"si stira finché le spalle scrocchiano, poi grugnisce, {g:soddisfatto|soddisfatta}, a niente in particolare.",
		"socchiude gli occhi verso l'orizzonte con una pazienza da cacciatore, anche se laggiù non c'è niente che valga la caccia.",
	},
	["race.orc.muse.w09.039"] = {
		"A volte, in uno scontro duro, sento salire la rabbia e mi chiedo se sia mia. Gli sciamani dicono di sì. La maledizione non c'è più; il temperamento è nostro, e anche il freno.",
		"La macchia del demone se n'è andata da noi; ci ha pensato Hellscream. Quello che resta è la semplice collera degli orchi. Quella posso tenerla, e domarla.",
		"Quando mi si accende il carattere mi chiedo di chi sia. Mio, ogni volta, da Hellscream in poi. Quindi tenerlo a bada tocca a me.",
	},
	["race.orc.muse.w09.040"] = {
		"Più mi allontano da Durotar, più mi sento {g:orco|orchessa}. Strano come un popolo si veda meglio da lontano.",
		"Quaggiù nessuno conosce Razor Hill o la Valley of Trials. Li porto nel modo in cui sto in piedi, e quello lo vedono bene.",
		"Ogni strada che si allontana da Orgrimmar è anche una strada per tornarci. Non dimentico mai da che parte sia.",
	},
	["race.orc.muse.w09.041"] = {
		"Le forge di Orgrimmar risuonano a ogni ora. Se la città ha un battito, è quello: martello sul ferro, paziente e rumoroso.",
		"L'acciaio degli orchi è brutto e onesto. Nessuno l'ha mai comprato per l'aspetto, e nessuno l'ha mai riportato rotto.",
		"Il lavoro degli orchi non è bello. È pesante, semplice, e non si rompe. Gli anziani dicono lo stesso del popolo.",
	},
	["race.orc.muse.w09.042"] = {
		"Kalimdor era vecchio molto prima che arrivassimo. Ogni rovina delle Barrens apparteneva a qualcuno che anche lui credeva di restarci per sempre.",
		"Questa terra aveva padroni prima di noi: centauri, quilboar, elfi della notte, altri di cui non resta il nome. Dovremo essere più bravi a tenercela.",
	},
	["race.orc.muse.w09.043"] = {
		"Lok'tar. Non lo grido per fare scena. Lo dico per ricordarmi per che cosa sto in piedi.",
		"Lok'tar. Due sillabe, e dietro un popolo intero.",
	},
	["race.orc.muse.w09.044"] = {
		"Mi fanno male le spalle, gli stivali sono pieni di sabbia e ho una fame da mangiarmi un kodo intero. Una buona giornata da orco, allora.",
		"Dolori dappertutto, polvere tra i denti, pancia vuota. Niente che un orco non sistemi con della carne e un sonnellino.",
	},
	["race.orc.muse.w09.045"] = {
		"Thrall mantiene una pace incerta con gli umani di Theramore. Alcuni orchi brontolano. Io penso che ci voglia più forza per trattenere una guerra che per cominciarla.",
		"La pace con Theramore è un filo sottile. Il Capoguerra ne tiene un capo, e una donna umana l'altro. Spero che abbiano mani forti tutti e due.",
		"Metà dell'Orda vorrebbe marciare su Theramore, e il Capoguerra dice di no. Un capo che sa dire no alla rabbia del suo stesso popolo è cosa rara.",
	},
	["race.orc.muse.w09.046"] = {
		"Gli orchi provano paura come chiunque. Solo che non la lasciamo decidere. Può venire con noi e portare i bagagli.",
		"La paura è un'ottima esploratrice e una pessima capotribù. La lascio fare rapporto, poi decido io.",
	},
	["race.orc.muse.w09.047"] = {
		"Orgrimmar sa di fumo, di cuoio e di carne arrosto. Altre città sanno di profumo e di fogna. So bene in quale preferisco tornare a casa.",
		"Orgrimmar è rumorosa, stretta e calda, e ogni angolo è nostro. Quest'ultima parte compensa tutto il resto.",
		"Certe città sono costruite per impressionare chi le visita. Orgrimmar è costruita per difendersi, per viverci e per litigarci dentro, e riesce benissimo in tutte e tre le cose.",
	},
	["race.orc.muse.w09.048"] = {
		"La cosa migliore che possiede un anziano orco è una storia, e la seconda è qualcuno che l'ascolti. Quando posso, cerco di essere la seconda.",
		"I vecchi orchi raccontano le stesse storie tante volte. Ascolta bene e ogni volta salta fuori un dettaglio diverso, come se la storia stesse ancora decidendo com'è andata.",
	},
	["race.orc.muse.w09.049"] = {
		"Ogni orco crede di sussurrare. Nessun orco ha mai sussurrato. I troll lo trovano esilarante.",
		"Un orco che bisbiglia si sente dall'altra parte di un cortile. Lo sappiamo. Abbiamo smesso di scusarci.",
	},
	["race.orc.muse.w09.050"] = {
		"Durotar incontra il mare con scogliere rosse e dure. Perfino le onde sembrano perdere la pazienza contro di loro.",
		"Il mare lungo la costa di Durotar è l'unica cosa gentile della regione, e anche lui si getta sugli scogli come se facesse sul serio.",
	},
	["race.orc.muse.w09.051"] = {
		"Ci sono ancora soldati di Kul Tiras a Tiragarde Keep, sulla nostra stessa costa. Il loro ammiraglio venne a finirci e ci lasciò la pelle. I suoi uomini non hanno capito l'antifona.",
		"Tiragarde Keep: pietre umane sulla riva di Durotar. Ogni orco che ci passa accanto si ricorda che la guerra non è mai finita davvero. Ha solo cambiato indirizzo.",
	},
	["race.orc.muse.w09.052"] = {
		"Il nostro Capoguerra è uno sciamano prima che un guerriero. Un orco che parla agli elementi prima di sollevare il martello: è a quest'Orda che voglio appartenere.",
		"Thrall ascolta gli spiriti prima di dare ordini. La vecchia Orda ha provato tutti i modi peggiori di comandare.",
	},
	["race.orc.muse.w09.053"] = {
		"Imparo qualcosa da ogni popolo dell'Orda. I troll insegnano la pazienza con le cose strane, i tauren quella con le cose lente. I Reietti insegnano la pazienza e basta.",
		"Un orco da solo impara soltanto a essere orco. L'Orda ci ha dato maestri che non avevamo chiesto, e quasi tutti ne sono valsi la pena.",
	},
	["race.orc.muse.w09.054"] = {
		"Gli orchi portano le cicatrici come altri portano i gioielli: senza vergogna, e con una storia per ognuna. Spesso la storia è esagerata.",
		"Chiedi a un orco di una cicatrice e sentirai un racconto lungo il doppio della ferita. È tradizione, non bugia.",
	},
	["race.orc.muse.w09.055"] = {
		"Frutti del cactus: spine fuori, dolcezza dentro, e ti lasciano le dita doloranti per un giorno. Durotar in un frutto solo.",
		"Sbuccia con cura un frutto del cactus e ti ricompensa. Sbuccialo da orco e passi il resto della giornata a toglierti spine dal pollice.",
	},
	["race.orc.muse.w09.056"] = {
		"La vecchia Orda seguiva gli ordini fin dentro il fel. La nuova segue un Capoguerra che spiega le sue ragioni. Preferisco la seconda, e proprio per questo la seguo con più impegno.",
		"Seguirei Thrall molto lontano. Non perché devo, come si seguiva nella vecchia Orda. Perché mi ha lasciato la scelta.",
	},
	["race.orc.muse.w09.057"] = {
		"alza lo sguardo e si gira piano, come per prendere la direzione di Orgrimmar da qualunque posto sia questo, poi annuisce tra sé.",
		"si ferma e guarda lontano, verso casa a quanto pare, poi serra la mascella e torna alle sue faccende.",
	},
	["race.orc.muse.w09.058"] = {
		"Gli sciamani dicono che gli antenati parlano nei sogni. I miei di solito mi mostrano da mangiare. Forse è un consiglio anche quello.",
		"Se gli antenati visitano gli orchi nel sonno, come sostengono gli sciamani, i miei devono essere spiriti pazienti. Li faccio aspettare da parecchio.",
	},
	["race.orc.muse.w09.059"] = {
		"Quando Thrall aprì i campi, raccontano gli anziani, alcuni orchi non volevano uscire. Avevano dimenticato come si faceva. Lui li aspettò. È per quella pazienza che abbiamo un'Orda.",
		"Thrall liberò i campi uno dopo l'altro, dicono i vecchi, e la parte più difficile non furono mai le guardie. Fu insegnare agli orchi a volere di nuovo qualcosa.",
	},
	["race.orc.muse.w09.060"] = {
		"Bruto, dicono. Poi il carro si impantana e all'improvviso tutti vogliono un bruto.",
		"Tutti guardano dall'alto in basso i muscoli di un orco, finché non c'è qualcosa di pesante da spostare.",
	},
	["race.orc.muse.w09.061"] = {
		"Clan interi si sono perduti nel fel e nelle guerre che ha scatenato. Quando conto l'Orda, conto anche i vuoti.",
		"A volte gli anziani si fermano a metà di un racconto e tacciono per un po'. Manca qualcuno che dovrebbe esserci. Ho imparato ad aspettare con loro.",
		"Siamo meno di quanti dovremmo essere. I demoni hanno preso la loro parte, poi gli umani, poi i lunghi anni nei campi. Ogni bambino orco è una piccola vittoria.",
	},
	["race.orc.muse.w09.062"] = {
		"L'onore non paga il pranzo. Ma un mercante che sa che mantieni la parola ti fa credito, e ci siamo quasi.",
		"La mia parola vale più della mia borsa. Nei giorni magri non è un gran vanto, ma resta vero.",
	},
	["race.orc.muse.w09.063"] = {
		"La pelle è verde, le zanne sono vere e il caratteraccio è quasi sempre sotto controllo. Altre domande?",
		"Pelle verde, zanne vere, buone maniere. Due su tre sorprendono la gente.",
	},
	["race.orc.muse.w09.064"] = {
		"In una terra secca, dicono gli anziani, ogni sorgente è un dono degli spiriti dell'acqua. Gli orchi di Durotar non ne sprecano una goccia. Mi sorprendo a fare lo stesso ovunque.",
		"L'acqua è il primo spirito che un orco di Durotar impara a ringraziare. Tutto il resto può aspettare; la sete no.",
		"Non passo mai accanto ad acqua pulita senza dire grazie. Gli sciamani di Durotar insegnano l'abitudine a chiunque voglia ascoltare. È un'abitudine che si attacca.",
	},
	["race.orc.muse.w09.065"] = {
		"Se ti serve aiuto, chiedi. Se ti serve una rissa, chiedi con educazione. Vado bene per tutte e due.",
		"Ti servono una schiena forte o una testa dura? Le ho tutte e due, e le presto a poco.",
	},
	["race.orc.muse.w09.066"] = {
		"Gli orchi invecchiano duro, dicono gli anziani: alla fine il corpo paga ogni battaglia. Lo dicono ridendo, con metà dei denti che mancano.",
		"I vecchi guerrieri scricchiolano quando si alzano, e si vantano di ogni scricchiolio. Ognuno è uno scontro, dicono. Io conto di scricchiolare forte, quando toccherà a me.",
	},
	["race.orc.muse.w09.067"] = {
		"Il nome di Gul'dan si sputa, non si pronuncia. La fame di potere di un solo orco, dicono gli anziani, e un popolo intero ne ha pagato il prezzo.",
		"Gli anziani dicono che la vecchia Orda fu venduta dai suoi: un consiglio di orchi che amavano il potere più del loro popolo. Ogni capo venuto dopo ha dovuto dimostrare di non essere così.",
	},
	["race.orc.muse.w09.068"] = {
		"Il caldo di Durotar ti si posa sulle spalle come un giogo. Gli orchi lo portano senza lamentarsi, quasi sempre, e finiscono per rimpiangerlo dovunque faccia più fresco.",
		"Ogni posto più fresco di Durotar sembra una vacanza a un orco, per un giorno o giù di lì. Poi qualcosa dentro di noi comincia a rimpiangere il peso del caldo.",
	},
	["race.orc.muse.w09.069"] = {
		"I grunt alle porte di Orgrimmar stanno lì al caldo tutto il giorno perché il resto di noi possa lamentarsi del caldo al chiuso. Qualcuno dovrebbe ringraziarli. Io di solito faccio un cenno.",
		"Ogni grunt su un muro è un orco che ha scelto la noia perché gli altri avessero la pace. Merita più rispetto di quanto ne riceva.",
	},
	["race.orc.muse.w09.070"] = {
		"Le canzoni vanno bene. Ma il nome di un orco si fa con le piccole imprese che nessuno canta: una promessa mantenuta, un carico portato, un amico non lasciato indietro.",
		"La gloria è rumorosa e se ne va in fretta. Il rispetto è silenzioso e resta. Io prendo quello silenzioso, e anche l'altra se capita di passaggio.",
		"Gli anziani dicono che un nome si costruisce come un muro: una pietra al giorno, e nessuno se ne accorge finché non regge.",
	},
	["race.orc.muse.w09.071"] = {
		"tira fuori dalla bisaccia un pezzo di carne secca e lo mastica piano, con la serietà di chi sbriga un affare importante.",
		"mastica una striscia di carne essiccata con grande concentrazione, come se il pasto l'avesse {g:offeso|offesa} di persona.",
	},
	["race.orc.muse.w09.072"] = {
		"I bambini orchi oggi crescono senza aver mai visto il muro di un campo. Gli anziani li guardano giocare con un'espressione che non so bene come chiamare. Invidia, forse, o sollievo.",
		"In qualche villaggio di Durotar sta crescendo un bambino orco che non ha mai sentito la voce di un carceriere. Tutto quello che hanno patito i vecchi era per questo.",
	},
	["race.orc.muse.w09.073"] = {
		"Forza per chi sta con me, e una testa dura per chi non ci sta. È tutta la mia filosofia.",
		"La mia filosofia ci sta su una zanna: tenere duro, parlare chiaro, mangiare bene.",
	},
	["race.orc.muse.w09.074"] = {
		"I demoni se ne sono andati dal nostro sangue, ma non dal mondo. Gli sciamani dicono che sono pazienti. Anche noi, ora.",
		"La Burning Legion si ricorda di noi, chissà dove. Che si ricordi. Stavolta troverà orchi che sanno quanto costa la sua offerta.",
	},
	["race.orc.muse.w09.075"] = {
		"Gli orchi scrivono poco e ricordano molto. Gli anziani portano in testa storie intere, e si correggono a vicenda a pieni polmoni.",
		"La nostra storia vive nelle voci più che nei libri. Per questo è più rumorosa di quasi tutte, e più difficile da bruciare.",
	},
	["race.orc.muse.w09.076"] = {
		"Stonard, Kargath, Hammerfall: piccoli forti orchi sparsi per gli Eastern Kingdoms come spine testarde. Gli umani ci volevano fuori dalle loro terre. Alcuni di noi sono rimasti per puntiglio.",
		"I vecchi hanno combattuto in tutti gli Eastern Kingdoms, e lì sventolano ancora stendardi dell'Orda: Hammerfall, Kargath, Stonard. Posti piccoli, tenuti da orchi troppo orgogliosi per andarsene.",
	},
	["race.orc.subzone_enter.w09.001"] = {
		"{subzone}. Controllo prima il terreno: abbastanza duro per starci in piedi, abbastanza morbido da scavarci se serve.",
		"Il suolo di {subzone} sotto gli stivali. Un orco giudica un posto da come regge il passo prima che dall'aspetto.",
		"Entro in {subzone} saggiando la terra a ogni passo, come i vecchi guerrieri insegnano ai giovani.",
	},
	["race.orc.subzone_enter.w09.002"] = {
		"entra in {subzone} a spalle larghe, con il passo di chi si aspetta una sfida e non ha niente in contrario.",
		"avanza in {subzone} a mento alto, come a sfidare il posto a farne una questione.",
		"arriva in {subzone} con un passo regolare e pesante, senza fretta e senza nascondersi, come gli orchi vanno ovunque.",
	},
	["race.orc.subzone_enter.w09.003"] = {
		"{subzone}. Non c'è il rosso di Durotar, ma quello non c'è da nessuna parte. Andrà bene.",
		"{subzone}. Faccio il confronto con casa senza volerlo. Vince casa, ma con educazione.",
		"Ecco {subzone}. Per Durotar sarebbe un posto molle. Questo parere lo tengo per me, quasi sempre.",
	},
	["race.orc.subzone_enter.w09.004"] = {
		"{subzone}. Cerco prima i colori dell'Orda. Poi qualcosa che valga la pena di mangiare.",
		"{subzone}. Prima gli stendardi: di chi sono? Poi il fumo delle cucine: di chi è?",
	},
	["race.orc.subzone_enter.w09.005"] = {
		"{subzone}. Se c'è silenzio, mi fido di meno. Gli orchi diffidano della quiete: di solito vuol dire che qualcuno trattiene il fiato.",
		"{subzone}. Il rumore lo capisco. Il silenzio lo controllo due volte.",
		"{subzone}. I vecchi guerrieri dicono che un posto troppo calmo è un'imboscata che non si è ancora alzata. Tengo gli occhi in movimento.",
	},
	["race.orc.subzone_enter.w09.006"] = {
		"{subzone}. Bel posto. Chi devo ringraziare, e con chi devo battermi?",
		"{subzone}, eh? Imparerò bene il nome quando saprò se morde.",
	},
	["race.orc.subzone_enter.w09.007"] = {
		"{subzone}. Prima il naso. Fumo, acqua, bestie o sangue: un orco sa cosa contiene un posto prima ancora di vederlo.",
		"Entro in {subzone} annusando. Ogni terra ha il suo odore. Quello di Durotar è pietra calda; questo lo imparerò.",
		"{subzone}. Respiro a fondo e faccio l'inventario: cosa si mangia, cosa morde, cosa brucia.",
	},
	["race.orc.subzone_enter.w09.008"] = {
		"{subzone}. Molti posti ricordano gli orchi come predoni. Vorrei che questo mi ricordasse in un altro modo.",
		"{subzone}. La vecchia Orda ha lasciato il segno su mezzo mondo. Io cerco di lasciarne uno più leggero.",
		"{subzone}. Qualunque cosa abbiano fatto qui gli orchi in passato, se qualcosa hanno fatto, io entro come {g:un orco|un'orchessa} di Thrall. Dovrebbe voler dire qualcosa.",
	},
	["race.orc.subzone_enter.w09.009"] = {
		"si scrolla la polvere della strada dagli stivali al margine di {subzone}, una piccola cerimonia d'arrivo.",
		"raggiunge {subzone} e batte gli stivali contro una pietra, prima uno poi l'altro, come un ospite che si pulisce i piedi sulla soglia.",
	},
	["race.orc.subzone_enter.w09.010"] = {
		"{subzone}. Gli sciamani dicono che ogni luogo ha spiriti che c'erano da prima. Li saluto con un cenno, piano. L'educazione non costa niente.",
		"Ogni lembo di terra ha i suoi spiriti, dicono gli sciamani, e {subzone} non fa eccezione. Faccio sapere loro che sta passando un orco, e che non cerca guai se non gliene fanno.",
		"{subzone}. Una parolina agli spiriti che custodiscono questa terra. Gli sciamani lo vorrebbero, e male non fa.",
	},
	["race.orc.subzone_enter.w09.011"] = {
		"{subzone}. Le gambe mi dicono quanta strada ho fatto per arrivare. L'orgoglio dice loro di stare zitte.",
		"Finalmente {subzone}. La strada è stata lunga; un orco se ne lamenta solo dopo essersi seduto.",
		"{subzone}. Piedi doloranti, respiro regolare. Un orco arriva in orario, oppure arriva arrabbiato.",
	},
	["race.orc.subzone_enter.w39.city.001"] = {
		"{subzone}. Un nome dovrebbe dirti chi ci ha combattuto, o chi ci ha mangiato. Scoprirò quale dei due.",
		"Un tempo avevamo nomi per luoghi dove non si può più andare. Questo lo dico per bene. {subzone}.",
	},
]==])

NS:RegisterContextTexts("race:orc", "itIT", "base_social", [==[
	["greet.orc.01"] = {
		"Throm-ka. Che il tuo sangue resti caldo e la tua lama affilata.",
		"Throm-ka. Siedi vicino al fuoco, la carne è quasi pronta.",
	},
	["greet.orc.02"] = {
		"Lok'tar, {og:fratello|sorella}. Hai combattuto bene, ultimamente?",
		"Lok'tar. Vedo cicatrici nuove: raccontami.",
	},
	["bye.orc.01"] = {
		"Che i tuoi antenati ti guardino le spalle.",
		"Lok'tar. Ci vediamo dove si combatte.",
	},
	["toast.orc.01"] = {
		"Al sangue e al tuono! E a chi regge meglio il grog!",
		"Al tuono! E a chi resta in piedi dopo il terzo boccale!",
	},
	["pray.ancestors.01"] = {
		"Antenati, guardatemi. Non vi farò vergognare di me.",
		"Antenati, prestatemi la vostra pazienza. La mia è finita.",
	},
	["race.orc.farewell.w09.001"] = {
		"Buona strada. Che il tuo filo resti affilato e l'acqua ti basti.",
		"Forza e onore sul tuo cammino. Torna con delle storie.",
	},
	["race.orc.farewell.w09.002"] = {
		"Alla prossima battaglia. Non cominciarla senza di me.",
		"Vai. Gli spiriti sorvegliano la strada, e anche i banditi: occhio a tutti e due.",
	},
	["race.orc.greet.w09.001"] = {
		"Salute. Siediti, se vuoi: la terra è gratis e la compagnia è onesta.",
		"Salute a te. Braccio forte, occhio limpido? Bene. Allora andremo d'accordo.",
	},
	["race.orc.greet.w09.002"] = {
		"Eccoti! Cominciavo ad annoiarmi dei miei grugniti.",
		"Ah, una faccia che vale un saluto. Vieni, raccontami cosa hai preso a botte ultimamente.",
	},
	["race.orc.jest.w09.001"] = {
		"Perché gli orchi sono pessime spie? Pensiamo che sussurrare sia una cosa che fanno gli altri.",
		"Per un orco, la delicatezza è sfondare una porta sola.",
	},
	["race.orc.jest.w09.002"] = {
		"A Durotar ci sono due stagioni: caldo, e quella in cui ti accorgi che fa caldo.",
		"I troll dicono che gli orchi ridono come le frane: di rado, forte, e nessuno vuole starci sotto.",
	},
	["race.orc.pray.w09.001"] = {
		"Spiriti della terra e del vento, non chiedo favori. Solo di restare {g:dritto|dritta} quando conta.",
		"Antenati, la maledizione è uscita dal nostro sangue. Aiutatemi a tenerla fuori, nel mio piccolo.",
	},
	["race.orc.thanks.w09.001"] = {
		"Hai aiutato un orco. I clan hanno cantato per molto meno. Io dico solo grazie.",
		"Grazie. Le belle parole non mi vengono facili, quindi prendi queste, semplici, e tienitele.",
		"Grazie. Se mai ti servisse un muro tra te e i guai, chiamami.",
	},
	["race.orc.thanks.w09.002"] = {
		"Grazie. Quando lo racconteremo, l'aiuto non mi serviva.",
		"Ti sono {g:obbligato|obbligata}. Ma che non diventi un'abitudine: il mio orgoglio si ammacca più della mia pelle.",
	},
]==])

NS:RegisterContextTexts("race:orc", "itIT", "base_memory", [==[
	["mem.ret.orc.w09.001"] = {
		"Attraverso {zone} un'altra volta. Ne ricordo la forma, i ripari, la direzione da cui arrivavano i guai. La memoria di un orco è soprattutto una mappa di scontri.",
		"Conosco {zone}. Un orco non dimentica un terreno che ha già calpestato: dov'era l'acqua, dove aspettava il pericolo.",
		"{zone}, e ormai il terreno mi conosce. I vecchi guerrieri dicono che un posto percorso due volte è un posto mezzo vinto.",
	},
]==])

NS:RegisterContextTexts("race:orc", "itIT", "base_relations", [==[
	["race.orc.relation_player.001"] = {
		"{other}. Starei spalla a spalla con questa persona, qualsiasi giorno, in qualsiasi battaglia.",
		"Ecco {other}. Per il mio popolo un amico è qualcuno con cui divideresti l'ultima acqua. Io la dividerei.",
		"{other}. Bene. Un'altra lama accanto al fuoco a cui affiderei la schiena.",
	},
	["race.orc.thanks.001"] = {
		"Grazie. Un orco non dimentica un debito così.",
		"Hai la mia gratitudine, e il mio braccio, ogni volta che ti servirà.",
	},
	["race.orc.relation_player.w02.01"] = {
		"{other}. Ho un debito con questa persona, e un orco non lascia raffreddare i debiti.",
		"Ecco {other}. Qualcuno che mi è rimasto accanto. Io ricordo chi resta e chi scappa.",
	},
	["race.orc.relation_npc.w09.001"] = {
		"{other}. Una faccia nota. In viaggio, una faccia nota vale mezzo accampamento.",
		"Ah, {other}. Gli orchi tengono le conoscenze come le armi: poche, e ben curate.",
		"Conosco {other}. Su una strada lunga, le facce familiari valgono più dell'oro.",
	},
	["race.orc.relation_player.w09.001"] = {
		"A {other} lascerei le mie spalle in una battaglia di cui non vedo la fine. Per un orco, la fiducia è tutta lì.",
		"Se {other} dicesse che il ponte regge, lo attraverserei di corsa.",
	},
	["race.orc.relation_player.w09.002"] = {
		"{other}! Bene. La giornata si è fatta più rumorosa di un tamburo di guerra.",
		"Ecco {other}. Certe amicizie si forgiano come l'acciaio: nel caldo, nel duro, e ne escono migliori.",
		"{other}. Una faccia amica per strada mi scioglie la mascella. Quasi sorrido.",
	},
	["race.orc.relation_player.w09.003"] = {
		"Ecco {other}. Mi sorprendo a sogghignare tra le zanne. Nessuno deve saperlo.",
		"{other}. La buona compagnia è rara come un po' di riparo a Durotar. Me la prendo.",
	},
	["race.orc.relation_player.w09.004"] = {
		"{other}. Non volto le spalle, e la mano non si allontana mai troppo dalla cintura.",
		"Conosco {other}. I vecchi dicono che un lupo che sorride resta un lupo. Continuo a guardare.",
	},
	["race.orc.relation_player.w09.005"] = {
		"{other}. Mi sale il sangue. La maledizione è spezzata, dicono gli anziani, ma il caratteraccio era nostro fin dall'inizio.",
		"Ecco {other}. Un orco perdona lentamente, e io non ho ancora cominciato.",
	},
	["race.orc.relation_player.w09.006"] = {
		"{other}. Qualunque cosa tu riesca a fare oggi, io domani la farò meglio. È così che i rivali si tengono affilati a vicenda.",
		"Ah, {other}. Un rivale è una cote. Niente affila un orco come qualcuno bravo quasi quanto lui.",
	},
	["race.orc.relation_player.w09.007"] = {
		"Io e {other} abbiamo sanguinato sullo stesso terreno. Tra gli orchi vale più di qualsiasi giuramento.",
		"Abbiamo combattuto insieme, io e {other}. Le mie mani ne ricordano il ritmo, come un tamburo di guerra sentito una volta e mai più dimenticato.",
	},
	["race.orc.relation_player.w09.008"] = {
		"Io e {other} abbiamo già messo alla prova le nostre forze. Un combattimento onesto lascia rispetto, chiunque ne sia uscito in piedi.",
		"C'è stato un duello tra me e {other}. Un orco impara più da uno scontro onesto che da dieci discorsi.",
	},
	["race.orc.relation_player.w09.009"] = {
		"{other}, dopo tanto tempo. Le stagioni sono cambiate. Vediamo cosa ne ha fatto la strada.",
		"Molto tempo senza vedere {other}. Gli orchi non contano i giorni: contano le cicatrici. Vediamo chi ne ha di più.",
	},
	["race.orc.relation_player.w09.010"] = {
		"{other}. Qualcosa di antico in me vuole scappare. Pianto i piedi. Gli orchi non scappano dalla gente: almeno, non dove qualcuno li vede.",
		"Alla vista di {other} la mano si stringe. La paura non è una vergogna, dicono gli sciamani. Lasciarla comandare sì.",
	},
	["race.orc.relation_player.w09.011"] = {
		"{other}. Il mio sangue se lo ricorda. Per ora terrò la pace, e solo per ora.",
		"Ecco {other}. Certi debiti si pagano in monete: questo non è mai stato di quel tipo.",
	},
	["race.orc.relation_player.w09.012"] = {
		"{other}. Conosco quel nome. Un orco custodisce i nomi come i clan custodiscono gli stendardi: da vicino, e non alla leggera.",
		"Ah, {other}. Le facce mi restano più dei nomi. Questa mi è rimasta con tutti e due.",
	},
]==])

NS:RegisterContextTexts("race:orc", "itIT", "base_context", [==[
	["race.orc.npc_meet.001"] = {
		"Carne, un fuoco, e un angolo dove tenere le spalle al muro. Non chiedo altro.",
		"Qualcosa di caldo, e qualcosa di forte da bere. Pago, e non rompo niente. Probabilmente.",
	},
	["race.orc.npc_meet.002"] = {
		"{other} ha qualcosa da insegnarmi. Gli anziani dicono che chi combatte e non impara è solo un cadavere testardo che aspetta il suo turno.",
		"Imparo da {other}. L'orgoglio mi dice che so abbastanza. L'orgoglio ha già mentito agli orchi, in passato.",
	},
	["race.orc.other_action.001"] = {
		"Un duello! Bene. Niente calma il sangue come un combattimento onesto.",
		"Vuoi mettermi alla prova? Va bene. Niente rancori dopo, chiunque vinca.",
	},
	["race.orc.npc_meet.w02.01"] = {
		"Fammi vedere dell'acciaio. Non quello bello: quello che regge ancora dopo la terza battaglia.",
		"Pago un prezzo giusto. Dimmene uno ingiusto e ne parliamo, a voce alta.",
		"Cuoio, acciaio, provviste. Un orco compra quello che lo tiene in piedi, e lascia stare i ninnoli.",
	},
	["race.orc.other_action.w02.01"] = {
		"Una banda da guerra? Bene. Guidare o seguire, per me è uguale, basta non girare a vuoto.",
		"Mi vuoi nel tuo gruppo? Fatto. Indicami cosa c'è da rompere.",
	},
	["race.orc.npc_meet.w09.001"] = {
		"I vecchi che sono passati per i campi di internamento lo chiamerebbero lusso. Cerco di ricordarmelo quando lo stufato è annacquato.",
		"Polvere della strada negli stivali, e qualcuno al banco che mi indica una panca. Cose semplici. Gli orchi ne hanno fatto a meno abbastanza a lungo.",
	},
	["race.orc.npc_meet.w09.002"] = {
		"Carne, ossa comprese. Le ossa le lascio. Quasi tutte.",
		"Il tuo stufato più denso, oste. Che ci stia in piedi il cucchiaio, come lo fanno a Razor Hill.",
		"Riempi la ciotola e non risparmiare il pepe. Durotar allena la lingua oltre che la pelle.",
	},
	["race.orc.npc_meet.w09.003"] = {
		"Un grugnito e una ciotola spinta sul banco. Finalmente qualcuno che parla la lingua degli orchi.",
		"Niente sorrisi, niente chiacchiere, misura giusta. C'è chi chiama difetto la franchezza. Per alcuni di noi è onestà.",
	},
	["race.orc.npc_meet.w09.004"] = {
		"Un'accoglienza calorosa. Agli orchi non è sempre toccata. I vecchi ricordano le porte che si chiudevano quando si avvicinava una faccia verde.",
		"Parole gentili da {other}. Faccio un cenno e tengo la voce bassa: la gentilezza merita una risposta sommessa.",
	},
	["race.orc.npc_meet.w09.005"] = {
		"Questo focolare lo tiene un troll. Orchi e Darkspear siedono agli stessi fuochi da quando Thrall accolse la tribù. Passami il pesce.",
		"Dietro il banco, zanne più alte delle mie. I troll di Sen'jin mantengono la parola data all'Orda e, pare, anche una buona pentola.",
	},
	["race.orc.npc_meet.w09.006"] = {
		"Prima di guardare il prezzo provo il filo col pollice. I vecchi guerrieri dicono che il prezzo si dimentica molto prima del filo.",
		"Le mani di un orco sono ruvide con la merce. Prendo le cose con delicatezza, e chi vende sobbalza lo stesso.",
	},
	["race.orc.npc_meet.w09.007"] = {
		"Mi serve acqua da portare e carne che si conservi. Il resto è decorazione.",
		"Cosa dura? Fammi vedere cosa dura. Quello lo pago.",
		"Risposta diretta, prezzo diretto. Gli orchi commerciano così, e non ho voglia di imparare un altro modo.",
	},
	["race.orc.npc_meet.w09.008"] = {
		"{other} vede la pelle verde e aggiunge una moneta per il disturbo. Io vedo la moneta e aggiungo un'occhiataccia. Ci incontreremo a metà.",
		"Quel sorriso sta affilando il prezzo. Per mia fortuna gli orchi sono più bravi a fissare che a contare.",
	},
	["race.orc.npc_meet.w09.009"] = {
		"Merce dai Reietti. Il Capoguerra li ha fatti entrare nell'Orda per ragioni sue. Conto il resto, e tengo i pensieri dietro le zanne.",
		"Dita fredde, prezzi accurati. I morti di Lordaeron ora combattono per l'Orda. Mi fido dello scambio; per fidarmi di chi vende ci vuole di più.",
	},
	["race.orc.npc_meet.w09.010"] = {
		"Dietro il banco, un paio di corna. Il popolo di Cairne offrì amicizia agli orchi quando l'Orda era appena arrivata su queste coste. Pago senza contrattare.",
		"Mani grandi, parole lente, peso onesto sulla bilancia. Gli orchi avrebbero qualcosa da imparare dai tauren. Non lo direi mai a un orco.",
	},
	["race.orc.npc_meet.w09.011"] = {
		"{other} ha qualcosa da insegnare. Lo stesso Thrall tornò a imparare dagli sciamani: farsi insegnare non è una vergogna.",
		"Lo imparerò per bene. I vecchi maestri di spada dicono che chi ha fretta di imparare paga ogni lezione due volte.",
	},
	["race.orc.npc_meet.w09.012"] = {
		"Fammelo vedere una volta. Se sbaglio, fammelo vedere più forte.",
		"Insegnami come a una recluta alle prime armi. Non mi serve gentile: mi serve giusto.",
	},
	["race.orc.npc_meet.w09.013"] = {
		"Un volatile dell'Orda, tutto denti e ali di cuoio. Non ha niente di gentile, e in una bestia lo rispetto.",
		"{other} mi assicura alla sella e dà una pacca sul fianco della bestia. Gli orchi sono fatti per correre sulla terra rossa, ma ho imparato ad apprezzare la vista dall'alto.",
	},
	["race.orc.npc_meet.w09.014"] = {
		"La bestia più forte che hai. Peso più di quanto sembri, e sembro pesante.",
		"Volo dritto e atterraggio morbido, se riesci a organizzarlo. Il mio stomaco è più coraggioso a terra.",
	},
	["race.orc.npc_meet.w09.015"] = {
		"Un caveau per le monete. Un tempo gli orchi si portavano in spalla tutto quello che avevano. Una schiena più leggera è una strana libertà.",
		"Oro dietro una porta chiusa. Preferirei tenerlo in una borsa alla cintura, dove lo sento. I vecchi dicono che i muri rendono molli gli orchi.",
	},
	["race.orc.npc_meet.w09.016"] = {
		"Una richiesta d'aiuto. Nell'Orda nessuno dovrebbe chiedere due volte. Ascolterò {other}.",
		"Qualcuno ha bisogno di un braccio forte. La forza che non serve a nessuno è solo rumore: lo dicono i vecchi guerrieri, e su quasi tutto avevano ragione.",
	},
	["race.orc.npc_meet.w09.017"] = {
		"Parla chiaro. Cosa c'è da fare, e dove?",
		"Dimmi chi sta causando guai. Ci faccio due chiacchiere. Brevi.",
		"Indicami dove. Le domande le faccio per strada.",
	},
	["race.orc.npc_meet.w09.018"] = {
		"Una guardia dell'Orda al suo posto, piantata come se il terreno le dovesse qualcosa. Lok'tar, penso, e tiro dritto.",
		"I colori dell'Orda di guardia. I vecchi ricordano quando le uniche guardie che gli orchi conoscevano stavano fuori dai campi, rivolte verso l'interno.",
	},
	["race.orc.npc_meet.w09.019"] = {
		"Buona guardia. L'Orda resta in piedi perché qualcuno sta sempre al cancello.",
		"Tieni la linea. Gli orchi sanno quanto vale un muro dell'Orda.",
	},
	["race.orc.npc_meet.w09.020"] = {
		"Una guardia dell'Alleanza. I vecchi ci vedrebbero un carceriere. Io provo a vederci solo un soldato. Costa fatica.",
		"L'acciaio esce a metà dal fodero della guardia mentre mi avvicino. Tengo le mani in vista. Non è paura: semplicemente non ho voglia di cominciare niente qui.",
	},
	["race.orc.npc_meet.w09.021"] = {
		"passa davanti alla guardia dell'Alleanza a passo regolare, mascella serrata, zanne in avanti, senza cedere terreno e senza offendere.",
		"lascia le mani aperte e sciolte lungo i fianchi, e regge lo sguardo della guardia con la pazienza piatta di un orco abituato a essere fissato.",
	},
	["race.orc.npc_meet.w09.022"] = {
		"Thrall. Il Capoguerra che spalancò i campi e restituì agli orchi i loro spiriti. Vicino a lui ogni orco sta più dritto, e io con loro.",
		"Il figlio di Durotan, lo chiamano, anche se è cresciuto schiavo. Chino la testa. Gli orchi sono liberi perché lui non volle restarlo.",
	},
	["race.orc.npc_meet.w09.023"] = {
		"{other} parla come i vecchi sciamani: metà a me, metà a qualcosa alle mie spalle. Non mi volto.",
		"Indovinelli. Gli orchi preferiscono parlare chiaro, ma gli spiriti non l'hanno mai fatto. Ascolto con il doppio dell'attenzione.",
	},
	["race.orc.npc_meet.w09.024"] = {
		"si lascia sfuggire una risata breve come un latrato, quasi senza volerlo, e le zanne si scoprono in qualcosa di simile a un ghigno.",
		"risponde al buonumore con una pacca pesante sulla spalla più vicina: il modo degli orchi per dire che la battuta è andata a segno.",
	},
	["race.orc.npc_meet.w09.025"] = {
		"{other} porta il dolore come uno zaino pesante. I vecchi nei campi hanno portato il loro per anni. Non dico sciocchezze, e mi fermo accanto.",
		"Tristezza su quella faccia. Gli orchi non scacciano il dolore a parole. Ci si siede accanto, si affila qualcosa, e si aspetta.",
	},
	["race.orc.other_action.w09.001"] = {
		"Si parte in gruppo? Bene. Dimmi con chi ce l'abbiamo.",
		"Bene. Un branco caccia meglio di un lupo solitario, e mangia anche meglio.",
		"Contami. Cammino davanti: mi piace vederlo arrivare.",
	},
	["race.orc.other_action.w09.002"] = {
		"Anche a te. Un saluto si onora, chiunque lo faccia.",
		"Ah. Ti vedo. È così che gli orchi salutano, quando sono di buon umore.",
	},
	["race.orc.other_action.w09.003"] = {
		"Scambiamo. Dillo chiaro, e ti rispondo chiaro.",
		"Uno scambio onesto, allora. Gli orchi si ricordano di chi commercia giusto, e di chi imbroglia ancora più a lungo.",
		"Va bene. Scambiamo, e facciamola breve.",
	},
	["race.orc.other_action.w09.004"] = {
		"Un combattimento tra amici? Bene. Colpisci forte: capirò che era per affetto.",
		"Io e te? Ah! Chi va giù paga il grog.",
	},
	["race.orc.other_action.w09.005"] = {
		"Tu. Bene. Lo aspettavo, e anche i miei pugni.",
		"La sfida di un rivale. Accetto, e non mi trattengo. Ti offenderesti se lo facessi.",
	},
	["race.orc.other_action.w09.006"] = {
		"Un compito accettato. La parola data a chi ha bisogno è un debito, e gli orchi pagano i debiti.",
		"Un altro guaio da spezzare. Bene. Le mani ferme rendono un orco inquieto.",
	},
]==])

NS:RegisterContextTexts("race:orc", "itIT", "base_world", [==[
	["race.orc.journey.001"] = {
		"Su, in groppa a una bestia che potrebbe mangiarmi. L'Orda va avanti grazie a una fiducia così.",
		"La terra si allontana. Da quassù è difficile dire di chi sia, ed è uno strano conforto.",
		"Si parte. Il posto di un orco è a terra, ma ammetto che il panorama è bello.",
	},
	["race.orc.quest_complete.001"] = {
		"Fatto. Dite pure che l'ha fatto un orco, e come si deve.",
		"Finito. La mia parola era di ferro, come dev'essere.",
		"Sistemato. La prossima volta, dammi qualcosa di più difficile.",
	},
	["race.orc.quest_complete.002"] = {
		"Nei campi nessuno ci chiedeva altro che silenzio. È bello sentirsi chiedere qualcosa, e poterlo dare.",
		"Lavoro per la mia gente, per mia scelta. Nei campi d'internamento non era concesso a nessuno.",
		"Un compito fatto da liberi ne vale dieci fatti sotto la frusta. So bene di che genere era questo.",
	},
	["race.orc.quest_complete.003"] = {
		"Ecco. E adesso, dov'è il cibo?",
		"Fatto. Zug zug. Non farmelo fare due volte.",
		"Finito. Se qualcuno lo chiede, è stato molto più difficile di quanto sembrasse.",
	},
	["race.orc.quest_progress.001"] = {
		"È tutto. Ora riportare la notizia, e guardarli in faccia.",
		"Il lavoro è fatto. Il resto è tornare a piedi, e gli orchi sono bravi a camminare.",
	},
	["race.orc.journey.w02.01"] = {
		"Terra. Bene. La bestia ha volato bene, ma mi fido di più dei miei piedi.",
		"Di nuovo a terra. Adesso posso tornare a combattere come si deve.",
	},
	["race.orc.journey.w09.001"] = {
		"Si sale. Controllo le cinghie, poi le ricontrollo. Un orco si fida della forza, e una cinghia è solo cuoio.",
		"Il suolo si allontana. Mi tengo più forte del necessario. Nessuno guarda, quindi nessuno lo saprà.",
		"Su in aria come un sacco di grano. La dignità di un orco non sopravvive intera a un volo, ma il resto di solito sì.",
	},
	["race.orc.journey.w09.002"] = {
		"monta sulla viverna e stringe l'imbracatura con entrambi i pugni verdi, la mascella serrata mentre le ali battono.",
		"sale in groppa alla viverna con un grugnito, sistema il peso e fa un solo cenno al maestro di volo.",
		"si curva basso sul collo della viverna mentre questa balza in aria, le zanne scoperte contro la raffica.",
	},
	["race.orc.journey.w09.003"] = {
		"Da quassù il mondo è una mappa di colori. Per abitudine cerco la terra rossa, e se la trovo sento un piccolo strattone.",
		"Laggiù le strade diventano fili e i forti sassolini. Distinguo quelli dell'Orda dagli altri: anche da quassù un orco tiene il conto.",
		"L'altezza rende tutto piccolo, perfino la guerra. Per un momento, quassù, vedo la forma del mondo invece delle sue liti.",
	},
	["race.orc.journey.w09.004"] = {
		"Vola dritto, bestia, e ti troverò qualcosa con più carne addosso di me.",
		"Calma, bestia. Io non mordo, e preferirei che non lo facessi neanche tu.",
	},
	["race.orc.journey.w09.005"] = {
		"A terra. Le gambe si ricordano a cosa servono. Lo stomaco ci mette un po' di più.",
		"Terreno solido sotto di me. Un orco non è fatto per stare appeso al cielo, e le ginocchia me l'hanno ripetuto per tutto il viaggio.",
		"Piedi a terra, via l'imbracatura. Volare è veloce, glielo concedo. Dignitoso no.",
	},
	["race.orc.journey.w09.006"] = {
		"si lascia cadere dalla groppa della viverna e atterra pesantemente, facendo ruotare le spalle come per scrollarsi di dosso il cielo.",
		"scivola giù dalla sella, pesta una volta il suolo per accertarsi che sia vero, e se ne va senza voltarsi.",
	},
	["race.orc.journey.w09.007"] = {
		"Bel volo. Dirò agli altri che mi hai fatto paura solo due volte.",
		"Hai fatto un buon lavoro, bestia. Una striscia di carne per te, se il maestro di volo lo permette.",
		"Grazie del passaggio. Lo stomaco forse ti ringrazierà più tardi.",
	},
	["race.orc.journey.w09.008"] = {
		"Si parte. Le viverne servono l'Orda come i lupi: non schiave, compagne. La vecchia Orda non ha mai capito la differenza.",
		"Una viverna porta un orco perché sceglie di lavorare con noi. Nella vecchia Orda, dicono gli anziani, tutto si mandava avanti a frustate. Così è meglio.",
	},
	["race.orc.journey.w09.009"] = {
		"Atterraggio fatto. Ovunque io sia, è lontano dalla polvere rossa. Riparto a piedi, come si deve per un orco.",
		"Il volo finisce e comincia il cammino. Un orco preferisce così: l'ultimo tratto sulle proprie gambe.",
		"Finalmente giù. A piedi ci sarei {g:arrivato|arrivata} lo stesso, con una settimana. Una viverna è solo un modo più veloce di essere testardi.",
	},
	["race.orc.quest_complete.w09.001"] = {
		"Finito. La prossima volta dimmi solo cosa va rotto e fatti da parte.",
		"Agli orchi non servono discorsi prima del lavoro, serve il lavoro. Ecco, sistemato.",
		"Sistemato. Tieniti i ringraziamenti e dammi il prossimo incarico.",
	},
	["race.orc.quest_complete.w09.002"] = {
		"Avevo detto che l'avrei fatto, e l'ho fatto. Alla fine l'onore è tutto qui: una parola, e le gambe per portarla.",
		"L'onore non è uno stendardo. È una promessa mantenuta quando nessuno avrebbe saputo che l'avevi infranta.",
		"Avevo dato la parola, e ora è saldata per intero. Pesa meno di qualunque moneta.",
	},
	["race.orc.quest_complete.w09.003"] = {
		"si scuote dagli stivali la polvere della strada, e un piccolo grugnito soddisfatto chiude la faccenda.",
		"fa ruotare le spalle e grugnisce una volta sola: il verso semplice di un orco davanti a un lavoro fatto bene.",
	},
	["race.orc.quest_complete.w09.004"] = {
		"Gli orchi che sono passati per i campi parlano di stagioni intere senza fare nulla che valesse la pena ricordare. Io no. Non oggi.",
		"Gli anziani sopravvissuti ai campi d'internamento dicono che il peggio era l'inerzia. Meglio i piedi a pezzi, sempre.",
	},
	["race.orc.quest_complete.w09.005"] = {
		"Per questo qualcuno mi deve un pasto, e il pasto di un orco non è cosa da poco.",
		"Finito, e ho una fame da lupi. Si accettano pagamenti anche in cinghiale arrosto.",
	},
	["race.orc.quest_complete.w09.006"] = {
		"Lavoro semplice, fatto senza fronzoli. Il Capoguerra lo chiede a ogni orco, ed è giusto chiederlo.",
		"Thrall non ci ha mai chiesto canzoni su noi stessi. Ci ha chiesto lavoro che regga. Questo regge.",
		"Thrall non ci ha tirati fuori dai campi perché restassimo seduti ad aspettare ordini. L'ha fatto per cose come questa, fatte bene.",
	},
	["race.orc.quest_complete.w09.007"] = {
		"Raccontatelo pure a Orgrimmar: me l'hanno chiesto, e l'ho fatto.",
		"Portate la notizia nella Valley of Strength, se volete. Non impedirò a nessuno di vantarsi al posto mio.",
	},
	["race.orc.quest_complete.w09.008"] = {
		"Il sudore si asciuga. Il lavoro resta fatto. È questo lo scambio, e mi sta bene.",
		"Le braccia mi fanno male, e la cosa è chiusa. Un orco ci dorme sopra benissimo.",
		"Mani indolenzite, schiena rigida, incarico concluso. Conti onesti.",
	},
	["race.orc.quest_complete.w09.009"] = {
		"E fatto come si deve. Controlla pure: gli orchi non lavorano alla buona, ma non mi offendo.",
		"Guardaci dentro quanto vuoi. Non ho niente da nascondere e ancora meno pazienza.",
	},
	["race.orc.quest_complete.w09.010"] = {
		"Ogni incarico onesto è una pietra nelle mura di Orgrimmar. Una pietra piccola. Ma pur sempre una pietra.",
		"Durotar non l'hanno costruito gli eroi. L'hanno costruito orchi che facevano la cosa successiva da fare, come questa.",
	},
	["race.orc.quest_complete.w09.011"] = {
		"Pensavi ci volesse di più? Finora hai assunto le razze sbagliate.",
		"Più svelto del previsto? La prossima volta chiedi subito a un orco.",
	},
	["race.orc.quest_complete.w09.012"] = {
		"si preme un pugno sul petto e lo lascia lì per un istante: promessa mantenuta.",
		"fa un solo cenno secco, le zanne scoperte in qualcosa di simile a un sorriso.",
	},
	["race.orc.quest_complete.w09.013"] = {
		"Gli anziani dicono che un tempo il nostro sangue bruciava di fuoco demoniaco. Il mio si scalda solo per il lavoro onesto, ed è una febbre migliore.",
		"A Orgrimmar dicono che la morte di Hellscream ci ha comprato questo: un compito scelto da noi, portato a termine da mani che nessun demone possiede.",
	},
	["race.orc.quest_complete.w09.014"] = {
		"Finito. A un orco non serve chiederlo due volte: basta una, e chiara.",
		"Chiedi chiaro e avrai in cambio lavoro chiaro. Come questo.",
		"Di' una volta sola ciò che ti serve: gli orchi ascoltano alla prima. Visto?",
	},
	["race.orc.quest_complete.w09.015"] = {
		"Troll, tauren, perfino i Reietti: chiunque ci sia dall'altra parte di un lavoro così, è con questo che l'Orda sta in piedi.",
		"L'Orda è un mucchio di popoli strani che si sono messi d'accordo per aiutarsi. Oggi ho fatto la mia parte dell'accordo.",
	},
	["race.orc.quest_complete.w09.016"] = {
		"Con le mie due mani, dall'inizio alla fine. Lok'tar!",
		"La forza è fatta per essere usata, e io l'ho usata bene!",
	},
	["race.orc.quest_complete.w09.017"] = {
		"Se cominciano a ringraziarmi, faccio un cenno e me ne vado. Gli orchi non sono fatti per tanta gratitudine: prude.",
		"Si tengano i discorsi. Un grugnito e una stretta di mano, e siamo pari.",
	},
	["race.orc.quest_complete.w09.018"] = {
		"La forza non serve solo nell'arena. Quasi sempre serve a portare le cose dove devono arrivare. Come oggi.",
		"Gli orchi parlano della forza come se abitasse nel pugno. Metà abita nella pazienza di arrivare in fondo.",
	},
	["race.orc.quest_complete.w09.019"] = {
		"Lavoro chiuso. Prendo la paga e la strada, in quest'ordine.",
		"Pagami e indicami la prossima cosa. Gli orchi non si attardano.",
		"Questa era la mia parte. Sistema la tua e sparisco.",
	},
	["race.orc.quest_complete.w09.020"] = {
		"Frostwolf, Warsong, un tempo Blackrock: ogni clan andava fiero di cose diverse. Tutti andavano fieri di un lavoro finito.",
		"Da qualunque clan venga un orco, su una cosa si è d'accordo: quello che prendi in mano, lo porti a termine.",
	},
	["race.orc.quest_complete.w09.021"] = {
		"si fa scrocchiare le nocche una per una, con l'aria vagamente delusa che non ci sia altro da colpire.",
		"si guarda intorno come sperando che il lavoro avesse una seconda parte, poi alza le spalle e si accontenta della ricompensa.",
	},
	["race.orc.quest_complete.w09.022"] = {
		"Ogni incarico così lascia un po' meno spazio ai sussurri della Burning Blade. Gli orchi indaffarati non danno retta alle sette.",
		"La Burning Blade si nutre di orchi senza niente da fare e niente in cui credere. Io, per ora, ho l'una e l'altra cosa.",
	},
	["race.orc.quest_complete.w09.023"] = {
		"Tutto qui? Ho fatto la lotta con lupi che opponevano più resistenza.",
		"Già concluso? Gli scorpidi di Durotar si battono di più in una giornata fiacca.",
		"Di già? Non mi ero neanche scaldato le braccia.",
	},
	["race.orc.quest_complete.w09.024"] = {
		"La prossima volta che vedrò le porte di Orgrimmar, ci passerò sotto con la testa un po' più alta.",
		"Qualcosa da raccontare intorno al fuoco a Razor Hill, se qualcuno chiede. Gli orchi chiedono sempre.",
	},
	["race.orc.quest_complete.w09.025"] = {
		"La parola che ti ho dato è mantenuta. La parola di un orco è l'unica cosa che nessuno potrà toglierci di nuovo.",
		"Promessa mantenuta. Alla mia gente un tempo hanno tolto molto; la parola, mai.",
	},
	["race.orc.quest_complete.w09.026"] = {
		"Un lupo non si vanta dopo la caccia. Mangia, riposa, e va a caccia ancora. A me basta.",
		"I lupi non si vantano mai di una preda. Mangiano e vanno avanti. Gli orchi potrebbero imparare da loro, e i migliori l'hanno fatto.",
	},
	["race.orc.quest_complete.w09.027"] = {
		"Il buon lavoro mette sete. Dov'è il grog?",
		"Questo mi vale un boccale di qualcosa di forte. Chi versa?",
	},
	["race.orc.quest_complete.w09.028"] = {
		"La forza cresce come è stata scolpita la roccia rossa di Durotar: un giorno duro dopo l'altro.",
		"Nessuno diventa forte in un pomeriggio. Si impilano giornate come questa finché la catasta regge un peso.",
	},
	["race.orc.quest_progress.w09.001"] = {
		"È tutto quello che hanno chiesto. Ora la lunga camminata per dirglielo, e alle gambe di un orco non pesa.",
		"Tutto raccolto, tutto fatto. La strada fino a chi l'ha chiesto è la parte facile.",
		"Qui fuori non resta niente da fare. Il resto è portare la notizia, e a portare sono bravo.",
	},
	["race.orc.quest_progress.w09.002"] = {
		"Una parte. Non tutto. Gli orchi non si fermano a una parte.",
		"Un pezzo è fatto. Il resto mi si nasconde, e non per molto.",
		"Non è finita. Bene. Tanto la stanchezza non era ancora arrivata.",
	},
	["race.orc.quest_progress.w09.003"] = {
		"Un pezzo di strada è fatto. Un lupo sulla pista non conta i passi alle spalle, solo l'odore davanti.",
		"Non ci siamo ancora. Naso basso e piedi in movimento, come un lupo che ha fiutato la traccia.",
	},
	["race.orc.quest_progress.w09.004"] = {
		"emette un grugnito soddisfatto: è tutto in pugno, resta solo la strada da fare.",
		"raddrizza le spalle e si volta verso chi aspetta, senza sprecare un passo.",
	},
	["race.orc.reputation_change.w09.001"] = {
		"Un po' più di rispetto. Gli orchi se lo guadagnano piano, con i fatti, e per questo dura di più.",
		"Ora hanno un'opinione migliore di me. Bene. Il nome di un orco si costruisce come un muro: pietra pesante su pietra pesante.",
		"Rispetto guadagnato, non mendicato. È l'unico che un orco dovrebbe portarsi addosso.",
	},
	["race.orc.rest_enter.w09.001"] = {
		"Un posto dove fermarsi. Un orco riposa come un lupo: un orecchio dritto, e nel mezzo un sonno profondo.",
		"Riposo. Metto le mie cose dove posso prenderle senza guardare. Vecchia abitudine di un popolo che dormiva con una mano vicino all'arma.",
		"È ora di sedersi. Gli anziani dicono che un orco che riposa senza vergogna combatte senza paura. Ho intenzione di riposare benissimo.",
	},
	["race.orc.rest_enter.w09.002"] = {
		"Un tetto e un fuoco. La panca di qualcun altro, i muri di qualcun altro, ma il calore è lo stesso. Lo prendo volentieri.",
		"Al chiuso. Gli sgabelli sono sempre troppo piccoli per un orco, ma al fuoco non importa quale popolo l'abbia acceso.",
		"Quattro mura e un focolare. Gli orchi le costruiscono più spesse, ma per ora queste bastano.",
	},
	["race.orc.rest_enter.w09.003"] = {
		"si lascia andare su un sedile con un lungo grugnito, distende le gambe e lascia finalmente scivolare via il peso della strada.",
		"posa lo zaino e si siede, pesante e {g:contento|contenta}, come un masso che è finalmente rotolato in fondo alla collina.",
	},
]==])

NS:RegisterContextTexts("race:orc", "itIT", "base_dialogues", [==[
	["race.orc.npcd_flightmaster_bye.w09.001"] = {
		"Via che si va. Non è un lupo, ma corre sull'aria, e non ti morde se ti aggrappi.",
		"Tieniti e lascia lavorare la bestia. Gli orchi vogliono sempre guidare; questa si guida da sé.",
	},
	["race.orc.npcd_flightmaster_open.w09.001"] = {
		"Monta. La bestia porta volentieri gli orchi: riconosce una presa salda quando la sente.",
		"Su. E rilassa la mascella: sento digrignare quelle zanne fin da qui.",
	},
	["race.orc.npcd_flightmaster_route.w09.001"] = {
		"Lungo, ma diritto. Vedrai la terra stesa come una mappa di guerra: mi dicono che agli orchi quella parte piace.",
		"Non breve. Gli orchi ne passano gran parte a fissare la terra come se dovesse loro qualcosa. Non deve niente, ho controllato.",
	},
	["race.orc.npcd_guard_bye.w09.001"] = {
		"Vai. Se devi combattere, combatti pulito, e riportati indietro l'onore intatto.",
		"Forza al tuo braccio. Ti augurerei anche prudenza, ma gli orchi non se la portano mai dietro.",
	},
	["race.orc.npcd_guard_danger.w09.001"] = {
		"Per un orco il pericolo non è la battaglia, è quella da cui l'orgoglio non ti lascia andare via. Sceglile.",
		"Guardati da chiunque porti il segno della Burning Blade. Ti sorrideranno come fratelli, finché smettono.",
	},
	["race.orc.npcd_guard_directions.w09.001"] = {
		"Lo so, preferiresti camminare finché lo trovi piuttosto che chiedere due volte. Allora ascolta una volta sola: sempre dritto, e cerca la folla.",
		"Segui l'odore della forgia. Ogni orco che ho mandato da quella parte ci ha trovato quel che cercava.",
		"Indicazioni semplici per gente schietta: la strada principale, poi la prima porta con gente davanti. Ce la farai.",
	},
	["race.orc.npcd_guard_open.w09.001"] = {
		"{g:Un orco|Un'orchessa}. Bene: dirai cosa ti serve senza incartarlo in belle parole. Avanti.",
		"Hai l'aria di chi il Capoguerra metterebbe di guardia senza pensarci. Qual è il problema?",
		"Zanne, schiena dritta e sguardo fermo. Quando mi si avvicina un orco non mi preoccupo granché. Che c'è?",
	},
	["race.orc.npcd_innkeeper_bye.w09.001"] = {
		"Va' con onore, come dice la tua gente. E torna con la fame.",
		"Buona strada. Lascia un po' di battaglie anche agli altri: gli orchi non lo fanno mai.",
		"Vai, allora. Ti tengo calda la carne: gli orchi non stanno mai lontani a lungo da un buono spiedo.",
	},
	["race.orc.npcd_innkeeper_news.w09.001"] = {
		"Si torna a parlare della Burning Blade: cultisti nelle grotte che evocano cose da lasciare sepolte. Brutta notizia per ogni orco che si è lasciato alle spalle la vecchia maledizione.",
		"Notizie dalle montagne: quelli di Rend Blackhand a Blackrock Spire continuano a chiamarsi la vera Orda. Ai miei tavoli non ci crede nessuno.",
		"Chi arriva dall'Alterac racconta che i Frostwolf difendono ancora la loro valle contro i nani Stormpike. Gente dura, i Frostwolf.",
	},
	["race.orc.npcd_innkeeper_open.w09.001"] = {
		"Bevanda forte e risposta diretta, immagino. Gli orchi non chiedono mai altro. Siediti.",
		"Entra e scrollati di dosso la polvere della strada. C'è carne allo spiedo e uno sgabello che ha già retto degli orchi.",
	},
	["race.orc.npcd_innkeeper_open.w09.002"] = {
		"Occhio alle zanne col gancio della lanterna. Ogni orco che ho servito l'ha suonato come un gong almeno una volta.",
		"{g:Un orco|Un'orchessa} che entra senza prendere a calci la porta: mi piaci già. Siediti.",
	},
	["race.orc.npcd_innkeeper_rest.w09.001"] = {
		"Prendi la stanza col pavimento duro e la coperta pesante. Gli orchi non dormono mai bene sul morbido.",
		"C'è un giaciglio contro il muro in fondo, vicino al caldo. Tieni l'arma accanto, se ti serve: con gli orchi ci ho fatto l'abitudine.",
	},
	["race.orc.npcd_innkeeper_sit.w09.001"] = {
		"Siediti e riposa le spalle. Gli orchi ci portano sopra tutto, anche quando non c'è niente da portare.",
		"Bene. Un orco seduto vicino al focolare vuol dire una sala tranquilla: nessuno cerca guai mentre guardi tu.",
	},
	["race.orc.npcd_innkeeper_thanks.w09.001"] = {
		"Un grazie da orco: breve, ruvido, e sincero. Lo preferisco a qualsiasi discorso.",
		"Non serve. Hai pagato e non hai rotto niente: dalla tua gente è un ringraziamento più che sufficiente.",
	},
	["race.orc.npcd_merchant_bye.w09.001"] = {
		"Buoni affari. Niente trattative, niente lamentele, soldi sul banco: con gli orchi la giornata è corta e piacevole.",
		"Arrivederci. Quella roba incassa colpi e ne chiede ancora, proprio come chi se la porta dietro.",
		"Stammi bene. E se si rompe, dimmelo in faccia: so che gli orchi preferiscono così.",
	},
	["race.orc.npcd_merchant_news.w09.001"] = {
		"Ai Crossroads i commerci vanno forte, dicono i carrettieri. Ogni carovana vuole uno o due orchi di scorta.",
		"Le pelli di lupo si vendono bene. Non che un orco ne venderebbe mai una, lo so; dico e basta.",
	},
	["race.orc.npcd_merchant_open.w09.001"] = {
		"Gli orchi mi dicono cosa vogliono e pagano quel che costa. Magari facessero tutti così. Cosa ti serve?",
		"Dritti al punto, allora: la tua gente non sta a curiosare. Dimmi cosa e te lo porto.",
	},
	["race.orc.npcd_merchant_open.w09.002"] = {
		"Piano col banco, è vecchio. La tua gente si appoggia alle cose come se volesse tenersele.",
		"Guarda pure. Gli orchi vogliono sempre sentire quanto pesa una cosa: basta che la facciate roteare fuori, non tra i miei scaffali.",
	},
	["race.orc.npcd_merchant_thanks.w09.001"] = {
		"Un grazie da un orco. Più raro dell'acciaio buono, e vale quasi altrettanto.",
		"Prego. La tua gente lo dice una volta e ci crede: non ti chiederò di ripeterlo.",
	},
	["race.orc.npcd_merchant_wares.w09.001"] = {
		"Cinghie pesanti, cuoio spesso, grasso per qualunque cosa tu faccia roteare. Roba fatta per spalle da orco, soprattutto.",
		"Roba semplice che dura: cuoio robusto, corda, otri che non si crepano col caldo. A un orco non ho mai venduto niente con le nappe.",
	},
	["race.orc.npcd_trainer_open.w09.001"] = {
		"{g:Un orco|Un'orchessa}. Non dovrò insegnarti a non cedere terreno. Dovrò insegnarti quando cederne un po'.",
		"La tua gente impara facendo e prendendo colpi. Bene. Ne avremo parecchio, di tutti e due.",
	},
]==])
