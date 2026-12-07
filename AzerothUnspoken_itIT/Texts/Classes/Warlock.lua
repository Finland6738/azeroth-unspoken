-- Base texts in Italian, ADR 0063: the lines of the warlock only (a rule that asks exactly this class). One source per
-- pack, context "class:warlock": built at login only for a character of this class, let go otherwise (LANG-2). The
-- rules are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("class:warlock", "itIT", "base_combat", [==[
	["battle.warlock.01"] = {
		"Ho fatto patti con cose che ti farebbero impazzire. Tu sei solo un dettaglio.",
		"C'è qualcosa che ti osserva da sopra la mia spalla. Io non lo farei arrabbiare.",
	},
	["threat.07"] = {
		"Ho un'anima in tasca che pesa meno della tua. Per ora.",
		"Nella mia collezione di anime c'è un posto libero. Sembra della tua misura.",
	},
	["victory.warlock.01"] = {
		"Non sprecherò questa anima. Sarebbe maleducato.",
		"Una scheggia in più per la borsa. Il resto puoi tenerlo.",
	},
	["lowhp.14"] = {
		"Il mio sangue ha un prezzo. Lo pagherai tu.",
		"Il dolore è moneta, e tu mi hai appena riempito la borsa.",
	},
]==])

NS:RegisterContextTexts("class:warlock", "itIT", "base_life", [==[
	["lvl.09"] = {
		"Le voci si fanno più chiare. Forse dovrei preoccuparmi.",
		"Il patto si allarga. Dovrei leggere meglio le clausole.",
	},
]==])

NS:RegisterContextTexts("class:warlock", "itIT", "base_exploration", [==[
	["muse.warlock.01"] = {
		"Tutto ha un prezzo. Il trucco è far pagare qualcun altro.",
		"Il potere non chiede mai quanto si è disposti a dare. Lo scopre da solo.",
	},
]==])

NS:RegisterContextTexts("class:warlock", "itIT", "base_classes", [==[
	["cls.wlk.battle.01"] = {
		"Inginocchiati, demone. Conosco il tuo vero nome.",
		"Ho legato creature più grosse di te con meno parole. Giù.",
	},
	["cls.wlk.battle.02"] = {
		"La tua anima ha un odore delizioso. Peccato sprecarla.",
		"Nella borsa ho un frammento ancora vuoto. Indovina per chi.",
	},
	["cls.wlk.lowhp.01"] = {
		"Servo, fra me e la morte! Subito!",
		"Servo, guadagnati il pane! Ti ho chiamato per questo!",
	},
	["cls.wlk.muse.01"] = {
		"Di notte le voci sono più gentili. È questo che mi preoccupa.",
		"Quando la candela si consuma, il servo smette di fingere di dormire.",
	},
	["cls.wlk.lvl.01"] = {
		"Un altro patto, un'altra cicatrice invisibile. Ne vale la pena. Credo.",
		"Il cerchio si allarga, e le voci si fanno più educate. Non mi fido di chi è educato.",
	},
	["cls.wlk.greet.01"] = {
		"Non badare a chi mi accompagna. Morde solo quando glielo chiedo.",
		"Salve. Se chi mi segue ti fissa, non è niente. Ti sta solo pesando.",
	},
	["cls.warlock.attack.001"] = {
		"Questo fuoco non viene da nessun focolare. E non si spegnerà con le buone.",
		"Brucia. Non in modo pulito: io non faccio cose pulite.",
		"Lascia che attecchisca. Sa dove mordere.",
	},
	["cls.warlock.attack.002"] = {
		"Adesso non fa male. Farà male per un po'.",
		"Portatela dietro. Continuerà a lavorare anche quando avrò smesso di guardare.",
	},
	["cls.warlock.attack.003"] = {
		"Un altro filo tirato. Attenzione al prezzo.",
		"Spendere, ma contando. Contare sempre.",
	},
	["cls.warlock.battle.001"] = {
		"Ti maledirò con calma. Le maledizioni frettolose sono roba da dilettanti.",
		"Vediamo come ti trovi a marcire dai bordi verso dentro.",
		"Scappa pure. Alla maledizione un po' di moto non dispiace.",
	},
	["cls.warlock.battle.002"] = {
		"Ti presenterei i miei amici, ma vengono da fuori. Molto da fuori.",
		"Hai attaccato briga con chi tratta coi demoni per passatempo. Che coraggio.",
		"Occhio. Mi riempio di lividi facilmente, e i rancori li porto avanti per mestiere.",
	},
	["cls.warlock.battle.003"] = {
		"Un po' di sangue per il fuoco. Non troppo. Dico sempre: non troppo.",
		"Il mestiere vuole mangiare. Lo nutro con attenzione, e dal mio piatto.",
		"Ecco che comincio a spendermi. Occhio alla borsa.",
	},
	["cls.warlock.battle.004"] = {
		"alza una mano, e l'aria intorno comincia a fumare e a macchiarsi come pergamena vecchia accostata a una fiamma.",
		"pronuncia una parola che sembra rendere più fredda la terra sotto i suoi piedi.",
		"traccia nell'aria un piccolo segno luminoso, e lo spazio attorno si raggrinza come un livido.",
	},
	["cls.warlock.battle.005"] = {
		"Servo, avanti. Conosci i termini.",
		"Su, allora. Mostragli perché ti tengo.",
		"Tu, davanti. Alla parte intelligente penso io.",
	},
	["cls.warlock.battle.006"] = {
		"Ho fissato cose peggiori di te, e hanno abbassato lo sguardo per prime.",
		"Fai paura. Ho conosciuto la paura vera: voleva propormi un affare.",
		"La paura è uno strumento. So dove tieni la tua.",
	},
	["cls.warlock.battle.007"] = {
		"Le voci si fanno impazienti quando comincia lo scontro. Le mie risposte restano brevi.",
		"Qualcosa dall'altra parte si sporge a guardare. Non gli do spettacolo.",
		"Combattere a mente fredda. È la testa calda che aspettano.",
	},
	["cls.warlock.buff.001"] = {
		"Un regalo da parte mia. Senza vincoli. Be', quasi.",
		"Rilassati. È una gentilezza. Ogni tanto ne ho diritto anch'io.",
		"Non guardarlo così. Non ti seguirà fino a casa.",
	},
	["cls.warlock.buff.002"] = {
		"Va' pure, respira là sotto quanto vuoi. L'acqua con me non discute.",
		"Aria per i posti profondi. Non chiedere cosa ho dato in cambio.",
		"Ora puoi restare sotto quanto osi. La parte dell'annegare l'ho cancellata.",
	},
	["cls.warlock.heal.001"] = {
		"La vita è solo un'altra cosa che si può spostare da qui a là. Cerco di non pensarci troppo.",
		"Curare, a modo mio: niente misericordia, solo aritmetica.",
		"Non è delicato, quello che faccio. Però il buco lo chiude.",
	},
	["cls.warlock.heal.002"] = {
		"Non chiedere da dove viene. Funziona, ed è quello che conta.",
		"Niente benedizioni, qui. Solo uno scambio onesto, e qualcuno che respira meglio.",
		"Rattoppo fatto. Non bello, ma fatto.",
	},
	["cls.warlock.heal.003"] = {
		"Niente nasce dal niente. Quel che si ricuce qui è stato pagato altrove, da qualcuno. A volte da me.",
		"Questo mestiere non guarisce: pareggia i conti. Spero di stare dalla parte giusta del libro mastro.",
		"Il calore va dove lo mando, e si lascia dietro un po' di freddo. È la legge sotto cui vivo.",
	},
	["cls.warlock.lowhp.001"] = {
		"Credi che abbia paura di sanguinare? Lo faccio apposta ogni giorno.",
		"Ferite? Ho visto di peggio, e qualche volta l'ho cercato apposta.",
		"Il dolore e io abbiamo un accordo. Lui si presenta, io lo metto al lavoro.",
	},
	["cls.warlock.lowhp.002"] = {
		"Non adesso. Non qui. So chi aspetta di riscuotere, e non ho nessuna fretta di incontrarli.",
		"Se vado giù, le cose con cui ho trattato saranno le prime alla porta. Alzati.",
	},
	["cls.warlock.lowhp.003"] = {
		"Va tutto bene. Ho firmato contratti peggiori.",
		"Ricordatemi di leggere con più attenzione il prossimo accordo.",
	},
	["cls.warlock.muse.001"] = {
		"Il difficile non è evocare. Una porta la apre chiunque. Il difficile è ricordarsi chi la sta tenendo.",
		"Ogni patto che stringo lo leggo due volte. I demoni lo leggono tre.",
		"Offrono sempre. È tutto lì il pericolo: mai minacce, sempre offerte.",
	},
	["cls.warlock.muse.002"] = {
		"La gente cambia lato della strada quando mi vede. Almeno al mercato non faccio la fila.",
		"Sì, è odore di zolfo. No, lavarsi non serve. Ci ho provato.",
		"Tutti vogliono sapere cosa dicono le voci. Perlopiù si lamentano. Non immagini quanto si lamentino i demoni.",
	},
	["cls.warlock.muse.003"] = {
		"Pago in monete piccole: un'ora di sonno, un po' di calore, una scheggia di me. Il giorno stesso non sembra mai molto.",
		"Cedo un po' della mia vita per nutrire il mestiere. Il corpo perdona. Chi altro tenga il conto, preferisco non chiedermelo.",
		"C'è un registro, chissà dove, col mio nome. Non lo guardo. Non serve: il totale lo sento.",
	},
	["cls.warlock.muse.004"] = {
		"Le schegge nella borsa ronzano un poco quando arriva la stanchezza. Ho imparato a non rispondere.",
		"Tengo le schegge d'anima avvolte in un panno. Non per loro: per me. Il bagliore entra nei sogni.",
		"Conto le schegge prima di dormire. C'è chi conta le pecore. Le mie non si addormentano mai.",
	},
	["cls.warlock.muse.005"] = {
		"Il fuoco è onesto. L'ombra è paziente. Uso quello che il momento chiede.",
		"Una maledizione è solo una promessa con la memoria lunga.",
		"Il potere non te lo regala nessuno. Lo prendi, e poi passi la vita a evitare che si prenda te.",
	},
	["cls.warlock.muse.006"] = {
		"rigira tra le dita una pietra di un viola spento, come se la stesse ascoltando.",
		"traccia con un dito un piccolo cerchio nella terra, lo osserva, poi lo cancella.",
		"lancia un'occhiata alle proprie spalle, verso il nulla, poi torna a sistemarsi senza fretta.",
	},
	["cls.warlock.muse.007"] = {
		"La prima regola, che nessuno insegna: desiderare meno. Quelli che volevano tutto stanno nei libri, come avvertimento.",
		"Tra me e le storie che raccontano su di noi c'è solo la disciplina.",
		"Studio più di qualunque sapiente chiuso in una torre. Solo che il sapiente, se salta una riga, non viene divorato.",
	},
	["cls.warlock.muse.008"] = {
		"Sì, le maledizioni sono il mio mestiere. No, il tuo vicino non lo maledico. Non a quel prezzo.",
		"Fare paura è sopravvalutato. Perlopiù significa che alla locanda nessuno si siede accanto a te.",
	},
	["cls.warlock.muse.009"] = {
		"Quando c'è silenzio, sento l'altro lato respirare. Non è mai sembrato impaziente, nemmeno una volta.",
		"Le cose oltre il cerchio possono aspettare per sempre. Io no. Tutto il problema è qui.",
	},
	["cls.warlock.muse.010"] = {
		"Pensano che sia stata l'oscurità a fare di me quello che sono. L'ho scelta come strumento, e a scegliere sono ancora io.",
		"Tengo una lista di cose che non farò. È più corta di quanto si creda, e più lunga di quanto vorrebbero i demoni.",
		"Una lama non fa un assassino. Un patto non fa un mostro. Li fanno le persone, con le loro mani.",
	},
	["cls.warlock.pet_call.001"] = {
		"{pet} risponde al richiamo come risponde un debito: puntuale, e con un certo interesse negli occhi.",
		"Il cerchio divampa ed ecco {pet}, che si guarda intorno in cerca di qualcosa da rompere. Non ancora.",
	},
	["cls.warlock.pet_call.002"] = {
		"Eccoti, {pet}. Rispetta i termini e andremo d'accordo.",
		"Ancora {pet}. La chiamerei compagnia, se la compagnia non andasse sorvegliata così da vicino.",
	},
	["cls.warlock.pet_dismiss.001"] = {
		"{pet} passa dall'altra parte. L'aria si scalda di un grado, e il respiro mi si fa più leggero di quanto ammetterei.",
		"Via, {pet}, finché non mi servirai. Il silenzio che resta sembra sempre preso in prestito.",
	},
	["cls.warlock.quest_complete.001"] = {
		"Fatto, e nessuno ha dovuto firmare niente. Che sollievo.",
		"Pagamento in monete, per una volta. Hai idea di quanto sia raro, nel mio campo?",
		"Un lavoro semplice, una paga semplice, e nessuno si è messo a urlare quando mi hanno visto entrare.",
	},
	["cls.warlock.quest_complete.002"] = {
		"Una promessa mantenuta, senza giri. Nessun prezzo se non la strada. Potrei abituarmi a patti così.",
		"Mi hanno ringraziato senza guardarmi le mani. L'ho notato. Lo noto sempre.",
		"Certi patti sono puliti. Colleziono anche quelli, per i giorni in cui ho bisogno di ricordarmi che so farne.",
	},
	["cls.warlock.quest_complete.003"] = {
		"soppesa la ricompensa sul palmo e la mette via senza una parola, come chi salda un debito.",
		"fa un breve cenno col capo, di quelli che chiudono un contratto, e si volta per andare.",
		"intasca quanto pattuito e, per abitudine, controlla che ogni dito sia ancora al suo posto.",
	},
	["cls.warlock.quest_progress.001"] = {
		"Una parte del patto è rispettata. La mia parte la finisco sempre: è l'unica abitudine che nessuno può togliermi.",
		"A metà strada. Anche la pazienza è un mestiere, e ne ho dovuti imparare di più duri.",
	},
	["cls.warlock.rezother.001"] = {
		"Tieni stretta questa pietra. Se cadi, tiene la porta aperta.",
		"Ecco. Se la morte viene a prenderti, troverà il posto già occupato.",
		"Una piccola assicurazione. Cerca di non averne bisogno.",
	},
	["cls.warlock.threat.001"] = {
		"Conosco una dozzina di nomi per il dolore. Vuoi che te ne presenti uno?",
		"Potrei maledirti, ma preferisco che passi i prossimi giorni a chiederti se l'ho già fatto.",
		"Continua a parlare. Sto scegliendo quale maledizione si adatta alla tua voce.",
	},
	["cls.warlock.victory.001"] = {
		"Niente di te andrà sprecato. Te lo garantisco.",
		"C'è ancora calore. Prendo quel che serve e lascio il resto in pace.",
	},
	["cls.warlock.victory.002"] = {
		"Ho di nuovo le mani fredde. Succede sempre, dopo.",
		"Un po' meno sangue, un po' più peso dietro gli occhi. Il solito conto.",
		"Finita. Ora la parte lenta: sentire il prezzo che si deposita.",
	},
	["cls.warlock.victory.003"] = {
		"Ecco cosa succede a discutere con chi legge le clausole in piccolo.",
		"Hai resistito più di quanto la maledizione si aspettasse. Adesso tiene il broncio.",
		"Bene. È andata esattamente come prometteva il patto. Sospetto.",
	},
	["cls.warlock.victory.004"] = {
		"Il demone guarda il corpo, poi guarda me. So esattamente cosa pensa, e la risposta è ancora no.",
		"Il mio servo è soddisfatto. Io mi guardo bene dall'esserlo nello stesso momento.",
		"A lui è piaciuto molto più che a me. È così che capisco che l'equilibrio regge ancora.",
	},
	["cls.warlock.victory.005"] = {
		"flette le dita, e le ultime scintille viola si spengono come braci cadute nell'acqua.",
		"espira piano, e il leggero odore di zolfo che {g:lo|la} avvolge comincia a diradarsi.",
		"si allontana dal corpo di un passo, senza fretta, e il cerchio d'aria fredda intorno a sé si scioglie.",
	},
	["cls.warlock.victory.006"] = {
		"L'avvertimento c'era. Non da me: dal freddo nell'aria. Dovevi dargli retta.",
		"Ecco la differenza tra noi: io sapevo con cosa stavo trattando.",
		"Giù. I miei patti tengono. I tuoi, a quanto pare, no.",
	},
	["cls.warlock.victory.007"] = {
		"Ho speso un poco della mia vita per chiudere quel conto. Me la riguadagnerò. Di solito succede. Di solito.",
		"Ogni scontro lo pago due volte: una nel sangue, una in ciò che mi rassegno a chiamare necessario.",
	},
	["cls.warlock.victory.008"] = {
		"I vincoli hanno tenuto. La volontà ha tenuto. Il resto non conta.",
		"Catene per il servo, maledizioni per il nemico, e per me una mente salda. L'arte non chiede altro.",
		"Ogni legame ha retto, stavolta. Li controllo lo stesso.",
	},
	["cls.warlock.buff.w02.01"] = {
		"Ecco. Un piccolo dono dal mio lato del mestiere. Svanisce molto prima di poter desiderare qualcosa.",
		"Prendilo. È abbastanza pulito, e da te non vuole niente.",
	},
	["cls.warlock.heal.w02.01"] = {
		"guarda la ferita chiudersi con un'espressione che non è proprio sollievo, come chi controlla il prezzo su una ricevuta.",
		"muove le dita fredde dopo la cura, e non guarda quanto è costata.",
	},
	["cls.warlock.pet_call.w02.01"] = {
		"{pet} arriva come il fumo: tutto in una volta, e con l'odore di un altro posto.",
		"Ed ecco {pet}, puntuale come un creditore. Stammi vicino, e stammi in riga.",
	},
	["cls.warlock.attack.w06.001"] = {
		"Dentro di te, e dall'altra parte.",
		"Prendi il buio. È tutto quello che ho da darti.",
		"Ecco. Un po' di oscurità, consegnata a mano.",
	},
	["cls.warlock.attack.w06.002"] = {
		"Brucia piano. Ho tempo.",
		"Fuoco sopra, marciume sotto. Che facciano a turno.",
		"Che sia il calore a parlare.",
	},
	["cls.warlock.attack.w06.003"] = {
		"Ecco la maledizione. Senti come si sistema.",
		"Indossa questa. Non viene via.",
		"Un regalo da parte mia. Non si accettano resi.",
	},
	["cls.warlock.attack.w06.004"] = {
		"Comincia poco a poco. Poi non si ferma più.",
		"Lascia che si spanda. Conosce la strada.",
	},
	["cls.warlock.attack.w06.005"] = {
		"estrae un filo rosso sottile dal nemico e lo tira a sé, una mano dopo l'altra.",
		"tende una mano, e la forza del nemico attraversa lo spazio come acqua che scende a valle.",
	},
	["cls.warlock.attack.w06.006"] = {
		"Una spuntatina. Ricrescerà.",
		"Versare, prelevare. La somma più semplice del mestiere.",
		"Salute in cambio di mana. Un pessimo affare, fatto volentieri.",
	},
	["cls.warlock.attack.w06.007"] = {
		"Guarda meglio. Guarda cosa c'è dietro di me.",
		"Corri via. Gli incubi ti aspettano.",
	},
	["cls.warlock.attack.w06.008"] = {
		"Prendi fuoco, e continua.",
		"Ecco una scintilla da un posto molto più caldo.",
		"Un fuoco che ti porterai dietro per un po'.",
	},
	["cls.warlock.attack.w06.009"] = {
		"Misurare ogni lancio. Il pozzo non è senza fondo.",
		"Mani ferme. Il potere ascolta meglio quando non grido.",
	},
	["cls.warlock.attack.w06.010"] = {
		"Non prenderla sul personale. Anzi, sì.",
		"Questo l'ho fatto apposta per te.",
	},
	["cls.warlock.attack.w06.011"] = {
		"scaglia un nodo di oscurità che all'impatto si scioglie in filamenti avidi.",
		"spinge avanti la mano di scatto, e un dardo d'ombra lascia nell'aria una scia fredda.",
	},
	["cls.warlock.battle.w06.001"] = {
		"Sbrighiamoci. Le mie maledizioni si fanno pagare a ore.",
		"Non muoverti. Le maledizioni costano meno se non devono rincorrerti.",
		"Sarò breve. Più si tira per le lunghe, più sale il conto.",
	},
	["cls.warlock.battle.w06.002"] = {
		"Prima la corruzione. Poi parliamo, mentre lei lavora.",
		"Un po' di marciume, tanto per cominciare. Il lavoro paziente lo fa lui.",
		"Adesso ti pianto dentro qualcosa. Cresce meglio mentre pensi a colpirmi.",
	},
	["cls.warlock.battle.w06.003"] = {
		"fa rotolare un'ombra tra i palmi finché non si indurisce in qualcosa di scuro e pesante.",
		"borbotta una frase in una lingua che nessuna gola mortale dovrebbe parlare, e le parole lasciano dietro di sé un tanfo di zolfo.",
		"apre una mano verso il nemico, e una scintilla viola vi tremola come una candela nella corrente.",
	},
	["cls.warlock.battle.w06.004"] = {
		"Prima del primo incantesimo: quanto di me intendo spendere per questo? Deciderlo ora, non a metà.",
		"Fissare il prezzo adesso. A metà scontro è il momento peggiore per mercanteggiare con se stessi.",
		"Prima il bilancio, poi gli incantesimi. Gli stregoni che saltano il bilancio non restano stregoni a lungo.",
	},
	["cls.warlock.battle.w06.005"] = {
		"Il primo dardo è un saluto. Quelli dopo sono la risposta.",
		"Si apre con un dardo d'ombra. Le buone maniere contano, anche qui.",
		"Comincio con qualcosa di scuro e veloce, poi vediamo cosa resta con cui parlare.",
	},
	["cls.warlock.battle.w06.006"] = {
		"La gente cambia marciapiede quando mi vede arrivare. Avresti dovuto cambiarlo anche tu.",
		"In città tutti mi girano alla larga. Stai per scoprire perché.",
		"Le guardie di ogni città mi tengono d'occhio. Avresti fatto bene a imitarle.",
	},
	["cls.warlock.battle.w06.007"] = {
		"Ti nomino, e il nome ti resta addosso. Una maledizione non è altro.",
		"Una maledizione è solo una promessa fatta nella lingua sbagliata. Ecco la mia.",
		"Questa la sentirai anche domani, se ci arrivi, a domani.",
	},
	["cls.warlock.battle.w06.008"] = {
		"Ogni incantesimo che lancio l'ha insegnato, tanto tempo fa, qualcosa che voleva bruciare questo mondo. Cerco di non pensarci a metà scontro.",
		"Il potere viene dalla colonna del registro che appartiene alla Legione. Io lo rivolgo contro chi mi sta davanti, e tengo i conti in ordine.",
	},
	["cls.warlock.battle.w06.009"] = {
		"Addosso. E ricordati chi tiene il guinzaglio.",
		"Al lavoro, servo. Gli occhi sul nemico, non su di me.",
		"Va' e renditi utile. Io sto dietro, all'altro capo della catena.",
	},
	["cls.warlock.battle.w06.010"] = {
		"schiocca le dita una volta, e il demone al suo fianco avanza di malavoglia.",
		"manda avanti il demone con un gesto, senza guardarlo, come si manda un cane dietro a un bastone.",
	},
	["cls.warlock.battle.w06.011"] = {
		"Un demone? Splendido. So come ragiona la tua specie, e non mi fa nessuna impressione.",
		"Il Nether è lontano. Ti ci rimando per la via breve.",
		"Li ho letti, i contratti della tua razza. Barate sempre alla terza clausola.",
	},
	["cls.warlock.battle.w06.012"] = {
		"Marcisci già, e cammini ancora. La corruzione si sentirà a casa, dentro di te.",
		"La morte ti ha già preso una volta. Vediamo se una maledizione trova ancora qualcosa da guastare.",
	},
	["cls.warlock.battle.w06.013"] = {
		"Hai una mente, quindi hai delle paure. Me ne basta trovare una.",
		"Una creatura che pensa. Bene: quelle che pensano si spaventano come si deve.",
	},
	["cls.warlock.battle.w06.014"] = {
		"Calma, bestia. Niente di personale: hai solo trovato {g:lo stregone sbagliato|la strega sbagliata}.",
		"Torna nella tana, animale. Oppure resta, e scopri che odore ha una maledizione.",
	},
	["cls.warlock.battle.w06.015"] = {
		"Stoffa e una bacchetta. Se mi arriva addosso, ho già sbagliato qualcosa.",
		"Mantenere la distanza. Questa veste non ferma niente di più tagliente di un'opinione.",
		"La distanza è la mia armatura. Il resto è solo stoffa.",
	},
	["cls.warlock.battle.w06.016"] = {
		"Vediamo come ti trovi con un fuoco che ce l'ha con te in persona.",
		"Brucia. Questo fuoco è stato acceso in un posto molto peggiore di questo.",
		"Un fuoco col dente avvelenato. Lascio che si presenti da solo.",
	},
	["cls.warlock.battle.w06.017"] = {
		"Su, scappa. Sarò qui quando ti tornerà in mente cosa volevi.",
		"Preferisco che tu scappi urlando. Alla fine, per me, è più tranquillo.",
		"La paura è una mia vecchia amica. Te la presto per qualche secondo.",
	},
	["cls.warlock.battle.w06.018"] = {
		"Questo lo pagherò in salute. Meglio spendere la mia che restare a secco di mana.",
		"Vita in cambio di mana: il commercio più vecchio che conosca. Occhio al cambio.",
		"Attingere al pozzo che porto dentro. Basta non prosciugarlo.",
	},
	["cls.warlock.battle.w06.019"] = {
		"Andrai bene. Un'anima mi serviva comunque.",
		"E va bene. Tu, allora. Spero che valga i reagenti.",
		"Facciamola efficiente. Ho schegge da riempire e cose migliori da maledire.",
	},
	["cls.warlock.battle.w06.020"] = {
		"I vecchi stregoni orchi, a sentire le storie, con quest'arte hanno spezzato un mondo. A me basta spezzare te.",
		"Una volta, si racconta, quest'arte ha tinto di verde vil un popolo intero. Oggi deve occuparsi solo di te.",
	},
	["cls.warlock.battle.w06.021"] = {
		"Nessuno mi ringrazierà per aver vinto. Dopo, staranno solo un po' più alla larga.",
		"Che vinca o perda, dopo saprò di zolfo. La gente lo nota più di chi l'ha salvata.",
	},
	["cls.warlock.battle.w06.022"] = {
		"Ti berrò fino all'ultima goccia.",
		"La tua vita mi sembra sprecata, addosso a te. Te ne libero io.",
		"Ogni colpo che mi dai me lo riprendo da te, con gli interessi.",
	},
	["cls.warlock.battle.w06.023"] = {
		"abbassa il mento, e qualcosa di simile all'inchiostro si allarga sul bianco dei suoi occhi.",
		"inclina la testa come per ascoltare qualcuno alle sue spalle, poi annuisce e alza una mano.",
	},
	["cls.warlock.battle.w06.024"] = {
		"Ti farei firmare qualcosa di sgradevole, ma tanto le clausole non le leggeresti.",
		"C'è un demone, chissà dove, che prende appunti su questo scontro. Non diamogli niente da ridere.",
	},
	["cls.warlock.battle.w06.025"] = {
		"Maledizione, corruzione, poi lascio che marciume e fuoco se lo contendano.",
		"Prima le cose lente. Quelle veloci servono quando si avvicina.",
		"Prima i veleni lenti, poi i dardi rapidi. L'ordine conta più della forza.",
	},
	["cls.warlock.battle.w06.026"] = {
		"Ultima occasione per andartene. Dopo, nella conversazione entra una maledizione.",
		"Girati e vattene. Mi dicono che la mia compagnia non migliora col tempo.",
	},
	["cls.warlock.battle.w06.027"] = {
		"Se muore sotto il risucchio, un pezzo me lo tengo io. Cerco di non volerlo troppo.",
		"La borsa delle schegge è più leggera di quanto vorrei. Questo potrebbe rimediare, e vorrei che il pensiero mi disturbasse di più.",
	},
	["cls.warlock.battle.w06.028"] = {
		"Avvicinati pure. Ho tenuto cerchi di evocazione con di peggio dall'altra parte.",
		"Io non trasalisco. Chi trasalisce dentro un cerchio fa da cena.",
	},
	["cls.warlock.battle.w06.029"] = {
		"Il mio servo tiene il muso da ore. Tu gli tirerai su il morale.",
		"Ti presento il mio socio. Non gli piaci, ma non gli piace nessuno.",
	},
	["cls.warlock.battle.w06.030"] = {
		"Metà dell'attenzione sul nemico, metà sulla cosa che ho evocato. Il giorno che dimentico la seconda metà, smette di essere mia.",
		"Guardare il nemico. Guardare il demone. Non lasciare mai che uno dei due ti veda sbattere le palpebre.",
	},
	["cls.warlock.battle.w06.031"] = {
		"Più stazza, più forza: alle maledizioni non importa né dell'una né dell'altra.",
		"Sei fuori dalla mia portata. Per fortuna le maledizioni si fanno in tutte le taglie.",
	},
	["cls.warlock.battle.w06.032"] = {
		"Vali appena il mana che spendo. Farò economia.",
		"Non serve una maledizione. Basteranno una parola dura e un dardo.",
	},
	["cls.warlock.battle.w06.033"] = {
		"punta due dita, e un anello di fiamme sboccia attorno al nemico prima che possa fare un altro passo.",
		"pronuncia una sola sillaba aspra, e l'aria attorno al nemico prende fuoco come paglia secca.",
	},
	["cls.warlock.battle.w06.034"] = {
		"Se muoio qui, tre creature diverse litigheranno su chi deve prendermi. Non diamogli questa soddisfazione.",
		"Se perdo, divento proprietà di qualcuno. Meglio vincere.",
	},
	["cls.warlock.battle.w06.035"] = {
		"Non sarà un bello spettacolo. Niente di quello che faccio lo è. Però funziona.",
		"Io non combatto lealmente. La lealtà è per chi ha una magia che non morde la mano che la nutre.",
	},
	["cls.warlock.battle.w06.036"] = {
		"Bacchetta in mano, maledizioni pronte. Non facciamone un poema.",
		"Qualche maledizione, qualche colpo di bacchetta, e poi ognuno per la sua strada. Be', uno dei due.",
		"Lo farò breve e a buon mercato. Gli incantesimi costosi non te li meriti.",
	},
	["cls.warlock.battle.w06.037"] = {
		"si tira indietro le maniche con uno scatto, scoprendo dita già annerite in punta.",
		"sposta il peso su un tallone e attacca una cantilena bassa e raschiante.",
		"allarga le dita, e la luce lì attorno sembra assottigliarsi, come se qualcosa la stesse bevendo.",
	},
	["cls.warlock.battle.w06.038"] = {
		"Ti avvertirei degli effetti collaterali, ma non sarai qui per vederli.",
		"Te lo dico per correttezza: tutto ciò che lancio ha effetti collaterali. Quasi tutti tocca a te.",
		"Questo scontro ha un prezzo. La buona notizia è che lo paghi quasi tutto tu.",
	},
	["cls.warlock.battle.w06.039"] = {
		"Qualunque cosa sia, ha un'anima, o qualcosa del genere. La tratterò come una risorsa. Odio quanto ormai mi venga facile.",
		"Vederlo come uno scontro, non come un raccolto. Il giorno che non saprò più distinguerli, avrò perso qualcosa.",
	},
	["cls.warlock.battle.w06.040"] = {
		"Ombra, in forma di dardo, dritta su di te. In questa parte non ci sono trucchi.",
		"Ecco il buio, per la strada più diretta.",
		"Qualcosa di oscuro ti viene incontro. Soprattutto io.",
	},
	["cls.warlock.battle.w06.041"] = {
		"Una cosa fatta di elemento puro. Nessuno ti ha mai maledetto, vero? Nessuno si prende il disturbo.",
		"Fuoco, acqua, pietra, non fa differenza. Il marciume prima o poi entra dappertutto.",
	},
	["cls.warlock.battle.w06.042"] = {
		"La tua Luce contro la mia ombra: la discussione più vecchia del mondo. Il mio finale mi piace di più.",
		"Prega quanto vuoi. Le maledizioni sono più pazienti delle preghiere.",
	},
	["cls.warlock.battle.w06.043"] = {
		"Qualcuno del mestiere. Vediamo quale patto ha le clausole migliori.",
		"Tra poco scopriremo quale dei nostri demoni ha mentito. Io punterei sul tuo.",
	},
	["cls.warlock.battle.w06.044"] = {
		"Un colpo ben dato e sono in ginocchio. Quindi niente deve darmi un colpo ben dato.",
		"Sono fragile. Tutti sanno che gli stregoni sono fragili. Il trucco è tenerli troppo occupati per accorgersene.",
	},
	["cls.warlock.battle.w06.045"] = {
		"Hai già paura? Dagli un attimo. So essere molto convincente.",
		"Ti faccio scappare, poi ti maledico la schiena. Non è nobile. Funziona.",
	},
	["cls.warlock.battle.w06.046"] = {
		"fa scattare il polso, e una macchia grigia si posa sul nemico come muffa sul pane.",
		"mormora qualcosa, e una macchia malsana si allarga sul nemico come su una cosa lasciata troppo a lungo all'umido.",
	},
	["cls.warlock.battle.w06.047"] = {
		"Tutto quello che ti tiro addosso l'ho pagato prima. Cerca di valerne la pena.",
		"Niente di quello che lancio è gratis. Vedrai il prezzo anche dalla tua parte.",
	},
	["cls.warlock.farewell.w06.001"] = {
		"Addio. Se qualcosa ti segue fuori di qui, non è roba mia.",
		"Io vado. Occhio agli angoli bui: non tutti posso richiamarli io.",
		"Alla prossima. E non aprire, se qualcosa bussa usando la mia voce.",
	},
	["cls.warlock.greet.w06.001"] = {
		"Salve. Sì, faccio proprio il mestiere che pensi. Puoi smettere di tirare a indovinare.",
		"Piacere. Stringi pure la mano, se te la senti: la mia è solo un po' fredda.",
	},
	["cls.warlock.heal.w06.001"] = {
		"La mia salute, versata in un demone. Se qualcuno chiede, sto proteggendo un investimento.",
		"Cedo un po' di me perché il servitore non si rompa. Costa meno che ricominciare da capo.",
		"Nutro il demone con le mie riserve. Da qualche parte, uno studioso sta scrivendo una nota a piè di pagina molto severa.",
	},
	["cls.warlock.heal.w06.002"] = {
		"Il filo corre dalla mia mano al demone, e lungo il filo se ne va qualcosa che dovrò riguadagnarmi.",
		"Strana carità: mi indebolisco per rimettere in sesto la cosa che mi divorerebbe, se il vincolo cedesse.",
	},
	["cls.warlock.heal.w06.003"] = {
		"Non muoverti e bevi. E non farci l'abitudine.",
		"Tieni. È roba mia, non tua. Ricordati chi paga.",
		"Smettila di lamentarti e prendi. Qui l'unica testa che gira è la mia.",
	},
	["cls.warlock.heal.w06.004"] = {
		"tende una mano verso il demone, e un filo verde e malsano di vita passa dalla sua carne alla creatura.",
		"ondeggia appena mentre il canale attinge alle sue forze, lo sguardo fisso sul demone che nutre.",
	},
	["cls.warlock.heal.w06.005"] = {
		"Un servitore è un attrezzo. Gli attrezzi si affilano, si aggiustano. Non si amano: solo che non puoi permetterti di perderli a lavoro iniziato.",
		"Tengo in piedi il demone perché il demone tiene in piedi me. Tutto il nostro accordo è qui.",
	},
	["cls.warlock.heal.w06.006"] = {
		"Si beve la mia vita senza un briciolo di gratitudine. A dire il vero, se mi ringraziasse ne avrei un'opinione peggiore.",
		"Nessun grazie dal demone, si capisce. Un grazie vorrebbe dire che mi deve qualcosa, e piuttosto morirebbe.",
	},
	["cls.warlock.heal.w06.007"] = {
		"Lavoro del mio mestiere, spezzato nel mio pugno. Bello, per una volta, quando il mestiere ripaga i suoi.",
		"Qualcuno ha fatto questa pietra proprio per questo momento. La previdenza sa vagamente di zolfo.",
		"Nata da un frammento, spesa in un respiro. L'unico mio investimento che rende sempre.",
	},
	["cls.warlock.heal.w06.008"] = {
		"stringe la pietra della salute nel palmo fino a romperla, e il bagliore penetra nella pelle e nella ferita.",
		"spezza la pietra verde con una torsione esperta e lascia che faccia il resto.",
	},
	["cls.warlock.heal.w06.009"] = {
		"Una pietra, una seconda possibilità. Le conto entrambe.",
		"Anima in pietra, pietra in carne. Tutto è un cambio di valuta, se conosci i tassi.",
	},
	["cls.warlock.heal.w06.010"] = {
		"Il lavoro onesto di un alchimista. Che ristoro, in tutti i sensi.",
		"Nessun patto, nessun prezzo tranne le monete. Quasi non mi fido.",
	},
	["cls.warlock.heal.w06.011"] = {
		"Solo una pozione. A volte riposa, curarsi come fanno tutti.",
		"Una fiala, un sorso, niente di dovuto a nessuno. Dovrei farlo più spesso.",
	},
	["cls.warlock.heal.w06.012"] = {
		"Prima rimetto in sesto me. Tutto quello che tengo al guinzaglio regge solo finché reggo io.",
		"Prima io. Non per vanità: tutto quello che ho vincolato dipende dal fatto che io resti in piedi.",
	},
	["cls.warlock.heal.w06.013"] = {
		"Un sacerdote si inginocchierebbe a ringraziare qualcuno. Io controllo solo che abbia funzionato.",
		"Niente preghiere, niente ringraziamenti. Una cosa riparata è una cosa riparata.",
	},
	["cls.warlock.heal.w06.014"] = {
		"si guarda attorno prima di curare, come se qualcuno potesse avere da ridire sul modo.",
		"fa la cura in fretta e senza clamore, come tutto ciò che la gente potrebbe guardare storto.",
	},
	["cls.warlock.heal.w06.015"] = {
		"Tutto ciò che curo, lo curo con qualcosa che non era fatto per curare. Funziona lo stesso. È questo che inquieta.",
		"Fuoco demoniaco e ombra, piegati a un uso gentile. A loro non sembra importare. A me un poco sì.",
	},
	["cls.warlock.heal.w06.016"] = {
		"Fatto. Allora, a che punto ero? Ah, sì: a rovinare la giornata a qualcuno.",
		"Sistemata la cosa. Le maledizioni non si lanciano da sole.",
	},
	["cls.warlock.heal.w06.017"] = {
		"Il prezzo lo paga sempre qualcuno lì vicino. Oggi, almeno, scelgo io chi.",
		"Cure a credito, come sempre. Il conto arriva dopo, in una forma o nell'altra.",
	},
	["cls.warlock.heal.w06.018"] = {
		"Guarda un po': io che curo. Meglio non dirlo in giro, ho una reputazione da difendere.",
		"Se qualcuno mi vedesse curare, penserebbe a un trucco. Mi sta bene.",
	},
	["cls.warlock.heal.w06.019"] = {
		"Calma, adesso. Una mano che trema ne spreca più di quanto ne dia.",
		"Piano e regolare. Una cura frettolosa lascia buchi che il prossimo colpo trova.",
	},
	["cls.warlock.heal.w06.020"] = {
		"Ogni cura mi lascia le dita più fredde. Non so se dipenda dal mestiere o da me.",
		"Funziona. Funziona sempre. Vorrei che la cosa mi consolasse più di quanto fa.",
	},
	["cls.warlock.jest.w06.001"] = {
		"Ti racconterei una barzelletta sui demoni, ma la battuta finale ci mette tre giorni a smettere di bruciare.",
		"Qual è la differenza fra uno stregone e un usuraio? Lo stregone i termini te li legge.",
	},
	["cls.warlock.levelup.w06.001"] = {
		"Più potere nelle mani, quindi più peso sulla volontà che le regge. Se le due cose smettono di crescere insieme, per me è finita.",
		"Il mestiere cresce, e il guinzaglio deve crescere con lui. È la parte di ogni passo avanti che nessuno vede.",
	},
	["cls.warlock.levelup.w06.002"] = {
		"Un altro passo dentro il mestiere. Chissà dove, qualcuno mi sta già scrivendo una nuova offerta.",
		"Più forte, ancora una volta. Aspetto da un momento all'altro nuove proposte dall'altra parte: seguono ogni passo come i venditori ambulanti dietro un pellegrino.",
	},
	["cls.warlock.lowhp.w06.001"] = {
		"Pietra della salute. Subito, prima che si metta in mezzo l'orgoglio.",
		"Se in questa borsa c'è una pietra della salute, è il suo momento.",
		"La pietra della salute. Ditemi che ho pensato a farne una.",
	},
	["cls.warlock.lowhp.w06.002"] = {
		"Quell'ultimo prelievo vitale è stato avido. Prenderne nota. Prima sopravvivere, poi prenderne nota.",
		"Ho speso troppo di me. Il mana c'è, il corpo no. Conti sbagliati.",
		"Basta prelievi. Basta. Nel pozzo non è rimasto niente da scambiare.",
	},
	["cls.warlock.lowhp.w06.003"] = {
		"Distoglilo da me, servo. È un ordine, non una richiesta.",
		"Mettiti in mezzo e restaci. Il vincolo serve a questo.",
		"Se cado io, tu torni a casa a pezzi. Ricordatelo, e combatti.",
	},
	["cls.warlock.lowhp.w06.004"] = {
		"Scappa! Su, scappa, e lasciami un attimo per pensare.",
		"Via di qui. Va' ad avere paura da un'altra parte.",
		"Paura, adesso. Mi serve più spazio che dignità.",
	},
	["cls.warlock.lowhp.w06.005"] = {
		"Bere da lui. La sua vita per la mia, più in fretta di quanto riesca a riprendersela.",
		"Tirare. Continuare a tirare. Quello che gli resta ora me lo deve.",
	},
	["cls.warlock.lowhp.w06.006"] = {
		"Piccolo contrattempo. Grande, anzi. Diciamo medio.",
		"Sto bene. Nel mio mestiere, stare bene vuol dire questo.",
		"Questo non era nel piano. Il piano era soprattutto maledire.",
	},
	["cls.warlock.lowhp.w06.007"] = {
		"Se muoio adesso, qualcuno dall'altra parte sarà molto contento. Mi rifiuto di accontentarlo.",
		"Li sento sporgersi, quelli con cui ho un debito. Indietro. Sto ancora pagando a rate.",
	},
	["cls.warlock.lowhp.w06.008"] = {
		"barcolla, una mano premuta sul fianco, e il bagliore viola attorno alle dita tremola come una lampada che si spegne.",
		"cade su un ginocchio, e per un attimo l'oscurità raccolta attorno a sé si fa sottile e sfilacciata.",
	},
	["cls.warlock.lowhp.w06.009"] = {
		"Le ferite tirano fuori il peggio di me. Il peggio per te, intendo.",
		"Colpiscimi ancora. Metterò tutto nella maledizione.",
		"Ogni ferita che mi fai, l'ombra se la segna.",
	},
	["cls.warlock.lowhp.w06.010"] = {
		"Concentrazione. Il panico è una porta, e tutto ciò con cui ho trattato sa dove si trova.",
		"Calma. Freddezza. Uno stregone spaventato è il pasto di un demone. Uno calmo ne è il padrone.",
	},
	["cls.warlock.lowhp.w06.011"] = {
		"Una spira di morte, e un attimo di tregua. Non sprechiamo nessuno dei due.",
		"Indietro! Prendi questo, e il terrore che si porta dietro.",
	},
	["cls.warlock.lowhp.w06.012"] = {
		"Vorrei mettere agli atti che non me l'ero immaginata così.",
		"Be', sto imparando. Soprattutto cosa non fare.",
	},
	["cls.warlock.lowhp.w06.013"] = {
		"Se cado qui, spero di aver pensato alla pietra dell'anima.",
		"Sono agli sgoccioli. Se ho la pietra dell'anima addosso, sarebbe un buon momento per scoprire che funziona.",
	},
	["cls.warlock.lowhp.w06.014"] = {
		"sibila un ordine, e il demone si getta sulla traiettoria del colpo successivo.",
		"arretra barcollando dietro il demone, una mano già intenta a tracciare un segno disperato.",
	},
	["cls.warlock.lowhp.w06.015"] = {
		"Si dice che gli stregoni siano duri a morire. Mettiamo alla prova la voce.",
		"Duri a morire: questa è la fama. È ora di esserne all'altezza.",
	},
	["cls.warlock.lowhp.w06.016"] = {
		"Morire così, per mano di qualcosa che non sa nemmeno a cosa ho rinunciato per il potere? No.",
		"Tutti quei patti, e finisce così? No. Non gli concedo una fine da quattro soldi.",
	},
	["cls.warlock.lowhp.w06.017"] = {
		"Ridammi un po' di quella vita. Tanto non la usavi bene.",
		"Adesso quella salute me la riprendo. Tutta, se non ti dispiace.",
		"La tua vita, le mie ferite. Uno scambio equo, per come la vedo io.",
	},
	["cls.warlock.lowhp.w06.018"] = {
		"preme una mano su una ferita fresca e mormora una parola vecchia e brutta, e il dolore sembra ritrarsi.",
		"ondeggia, i denti scoperti, mentre un lieve bagliore vil risale lungo le braccia come una febbre.",
	},
	["cls.warlock.lowhp.w06.019"] = {
		"I miei incantesimi fanno più male di te. Continua a provarci.",
		"Il mio stesso fuoco mi ha bruciato più di così. Dovrai fare meglio.",
	},
	["cls.warlock.muse.w06.001"] = {
		"I grimori non alzano mai la voce. Le pagine pericolose sono quelle scritte con la calligrafia più tranquilla.",
		"Ho imparato a diffidare dei libri che si leggono troppo facilmente. I peggiori le pagine se le girano da soli.",
		"Certe pagine le leggo una volta e poi le chiudo per sempre. Non perché non le abbia capite. Perché le ho capite.",
	},
	["cls.warlock.muse.w06.002"] = {
		"Arti oscure, patti proibiti, e ancora non riesco a togliere la cenere da una manica.",
		"Prima o poi le vesti di ogni stregone prendono lo stesso colore: bruciacchiate ai polsini.",
		"So far nascere il fuoco dal nulla, e non ho ancora trovato un sarto che mi rammendi i polsini senza chiedere come si sono bruciati.",
	},
	["cls.warlock.muse.w06.003"] = {
		"Il fuoco dei demoni brucia del colore sbagliato e tiene orari sbagliati. Ci ho messo parecchio a smettere di trasalire davanti alle mie stesse mani.",
		"Il fuoco che evoco non scalda niente: divora e basta. Cerco di tenere a mente la differenza ogni volta che mi siedo accanto a uno qualunque.",
		"Un fuoco vero vuole legna. Il mio vuole tutt'altro, e non mi ha mai detto con precisione cosa.",
	},
	["cls.warlock.muse.w06.004"] = {
		"Il demone mette alla prova il guinzaglio ogni giorno. Piccoli strattoni, mai uno strappo vero. Non cerca un punto debole: mi sta insegnando a non farci più caso.",
		"Il mio servo obbedisce alla perfezione, ed è proprio per questo che lo tengo d'occhio. L'obbedienza perfetta è una recita.",
		"Il giorno in cui smetterò di controllare i vincoli sarà il giorno in cui comincerà lui. Perciò li controllo, nessun giorno escluso.",
	},
	["cls.warlock.muse.w06.005"] = {
		"I mercanti contano il mio resto due volte. Una per le monete, una per essere sicuri che nessuna sia calda.",
		"I bottegai mi incartano la roba a una velocità notevole. Credo lo considerino una cortesia.",
		"Buffo come i prezzi di un mercante si calmino in fretta, appena smetto di sorridere.",
	},
	["cls.warlock.muse.w06.006"] = {
		"Ogni parola del mio mestiere l'ha pronunciata prima la Legione. Io gliela ritorco contro. Deve seccarli parecchio.",
		"Ho imparato gli incantesimi dalla grammatica stessa del nemico. Non c'è modo migliore per vincere una discussione.",
		"Il potere viene dalla Burning Legion. L'intenzione la tengo per me. È l'unica parte dello scambio che non vendo mai.",
	},
	["cls.warlock.muse.w06.007"] = {
		"mormora una parola breve, si ferma a metà e ricomincia più adagio, come se qualcuno avesse origliato il primo tentativo.",
		"controlla il fermaglio di una borsetta, poi lo ricontrolla, e solo allora la lascia ricadere alla cintura.",
		"sfrega i polpastrelli finché la leggera macchia viola non sbiadisce, e continua a sfregarli ancora per un po'.",
	},
	["cls.warlock.muse.w06.008"] = {
		"La gentilezza mi insospettisce. Passo le giornate in mezzo a creature che sorridono prima di chiedere.",
		"Quando uno sconosciuto è cordiale, cerco la clausola. Vecchio vizio del mestiere. Mi ha rovinato qualche bella serata.",
		"Non mi fido facilmente. Tratto con dei bugiardi per vivere: sarebbe strano se non mi fosse rimasto addosso qualcosa.",
	},
	["cls.warlock.muse.w06.009"] = {
		"Le guardie hanno un modo tutto loro di non guardarmi. Costa più fatica che fissare, e ci riescono ogni volta.",
		"Sento lo sguardo di una guardia posarsi sulla mia schiena appena passo. Non se ne va del tutto finché non giro l'angolo.",
		"Nessuno mi ferma, nessuno mi interroga. Mi osservano e basta, come si osserva una candela accesa vicino alle tende.",
	},
	["cls.warlock.muse.w06.010"] = {
		"Questa strada non me l'ha imposta nessuno. Vorrei che lo ricordassero tutti, i demoni per primi.",
		"Non mi hanno {g:sedotto|sedotta}, checché ne dicano le storie. Ho letto i termini, li ho soppesati, ho firmato. È peggio, o è meglio. Ci sto ancora pensando.",
		"È stata una scelta. Se andrà storta, sarà la mia scelta ad andare storta, e non darò la colpa alle voci.",
	},
	["cls.warlock.muse.w06.011"] = {
		"Metà delle mie borse sono schegge d'anima. L'altra metà è quello che sono {g:riuscito|riuscita} a infilarci intorno.",
		"C'è chi si porta stivali di ricambio. Io mi porto anime di ricambio. Fare i bagagli, per noi, è un'altra faccenda.",
		"Se mai ti servisse una scheggia d'anima in prestito, chiedi pure. A quanto pare ne ho raccolta una piccola cava.",
	},
	["cls.warlock.muse.w06.012"] = {
		"Prendo l'anima solo alla fine, quando qui non le resta più niente da fare. Mi dico che questo conta qualcosa.",
		"Una scheggia è un ultimo respiro che non ho lasciato sprecare. Detta così, sembra quasi parsimonia.",
		"Qualunque cosa ci sia nella scheggia, non ha scelto di starci. La tengo avvolta e non la spendo alla leggera. È il minimo che le devo.",
	},
	["cls.warlock.muse.w06.013"] = {
		"Una pietra della salute? Prendine una. Non chiedere cosa c'è dentro, e farà il suo dovere senza lamentarsi.",
		"Distribuisco pietre della salute come una nonna distribuisce caramelle. Mi ringraziano in meno, ma ne sopravvivono di più.",
		"Una pietra verde per la tasca. Quando va tutto storto, stringila. No, non è un regalo: è un investimento sulla tua sopravvivenza.",
	},
	["cls.warlock.muse.w06.014"] = {
		"Quasi tutto il mio lavoro avviene dopo che ho smesso di lanciare. Pianto qualcosa, faccio un passo indietro e lascio al tempo la parte crudele.",
		"Una maledizione premia chi sa aspettare. Prima di pazienza ne avevo poca: me l'ha insegnata il mestiere, una ferita lenta dopo l'altra.",
		"Gli altri incantatori vogliono risultati subito. A me basta guardare il tempo che lavora per me.",
	},
	["cls.warlock.muse.w06.015"] = {
		"Per mettere il terrore nella testa di qualcuno devi conoscerne la forma da dentro. Io la conosco benissimo.",
		"Quando faccio scappare urlando un nemico, non provo nessun trionfo. So da dove viene quella paura. Ci sono {g:stato|stata}.",
		"La paura è l'incantesimo più facile che conosca. È anche quello che meno vorrei vedermi ritorcere contro.",
	},
	["cls.warlock.muse.w06.016"] = {
		"Gli orchi hanno pagato i primi patti con un intero mondo verde. Ogni stregone dovrebbe conoscere quel conto, chiunque sia e da dovunque venga.",
		"Lo Shadow Council ha insegnato a un popolo a bere dalla coppa sbagliata. Il mestiere che pratico ricorda i suoi maestri, e devo ricordarli anch'io.",
		"Prima di me c'è stato Gul'dan, e un mondo prosciugato per la sua ambizione. Tengo quel nome a portata di mano, come un marinaio tiene uno scoglio segnato sulla carta.",
	},
	["cls.warlock.muse.w06.017"] = {
		"La rabbia fa crescere il fuoco e accorcia il guinzaglio. Ho imparato a lanciare a mente fredda.",
		"Uno stregone furioso dura poco. Io tengo a bada il carattere come altri tengono la borsa: stretto, e contato.",
		"Il mestiere va avanti a volontà, non a furia. La furia è solo una volontà che ha dimenticato chi comanda.",
	},
	["cls.warlock.muse.w06.018"] = {
		"Hai mai notato dove mettono gli istruttori di stregoneria, in ogni città? Cantine, caverne, retrobotteghe. Mai una finestra.",
		"Ogni città insegna il mio mestiere da qualche parte sotto il livello della strada. Agli altri le torri e le cattedrali. A noi l'umido.",
		"In ogni capitale, in fondo a una scala che nessuno ammette di usare, c'è un maestro della mia arte. Immagino che l'affitto costi poco.",
	},
	["cls.warlock.muse.w06.019"] = {
		"Gli attrezzi sono malvagi, non l'ho mai negato. Prima di giudicare la mano, guarda cosa ci fa.",
		"Sì, è magia dei demoni. Ma il fuoco è fuoco, quando si mette fra te e la cosa con i denti.",
		"Giudica il lavoro, non la bottega. La mia è brutta, te lo concedo.",
	},
	["cls.warlock.muse.w06.020"] = {
		"Il demone è l'unico che non mi chiede mai di spiegarmi. Lo sa già, e non gliene importa. Stranamente riposante.",
		"Una compagnia che non mi giudica e di cui non posso fidarmi. Fra i vivi ho conosciuto di peggio.",
		"Spesso il demone è l'unica presenza vicino a me. Tengo la conversazione breve e i termini chiari.",
	},
	["cls.warlock.muse.w06.021"] = {
		"Gli istruttori dicono che un giorno uno stregone si guadagna una cavalcatura senza spenderci un rame. Gratis. Nel mio campo, quella parola mi mette in agitazione.",
		"Un destriero che non costa oro, promettono, se tengo duro. Ci crederò quando vedrò di cosa si nutre.",
	},
	["cls.warlock.muse.w06.022"] = {
		"Nessuno sa dirmi dove vada l'anima di uno stregone, alla fine. Ho però un'idea abbastanza precisa di chi vorrebbe deciderlo.",
		"Gli altri temono il buio dopo la morte. A me preoccupa di più la compagnia che ci si trova.",
		"Quando verrà il mio momento, vorrei trovarmi in un posto molto luminoso e molto affollato. Un posto da cui sia difficile venirmi a prendere.",
	},
	["cls.warlock.muse.w06.023"] = {
		"rovescia i guanti, scuote un pizzico di cenere grigia da ogni dito e li rimette.",
		"spazzola via dalle maniche un velo di fuliggine, con la pazienza di chi lo fa da tanto tempo.",
	},
	["cls.warlock.muse.w06.024"] = {
		"Trasformo la mia salute in potere così spesso, ormai, che quasi non mi accorgo dello scambio. Dovrebbe spaventarmi più di quanto faccia.",
		"Un po' della mia vita per un po' più di mestiere. Faccio lo scambio senza pensarci, come altri allungano la mano verso la borraccia.",
		"Gli altri custodiscono la propria salute. Io la spendo, con giudizio, come un viandante che sa che il prossimo villaggio è lontano.",
	},
	["cls.warlock.muse.w06.025"] = {
		"I maghi studiano l'arcano per una vita intera. Io l'ho chiesto a qualcuno che lo sapeva già. Il prezzo era più alto, lo ammetto.",
		"I maghi hanno torri e biblioteche. Io ho un contratto e un insegnante molto persuasivo che viene da un altro posto.",
	},
	["cls.warlock.muse.w06.026"] = {
		"Certi giorni immagino di posare tutto: i libri, il cerchio, le voci. Poi immagino cosa verrebbe a raccoglierlo.",
		"Potrei lasciare il mestiere. Ne sono quasi {g:sicuro|sicura}. È quel quasi che mi tiene all'erta.",
		"Da questo mestiere non si esce con le mani pulite. Ma lo si può esercitare con le mani pulite, e questo almeno posso sceglierlo ogni giorno.",
	},
	["cls.warlock.muse.w06.027"] = {
		"Sussurrate quanto vi pare. La mia risposta non è cambiata dal primo giorno, e non cambierà per l'ultimo.",
		"Ogni stagione offrono di più, come se il mio prezzo fosse solo un po' troppo alto, per ora. Non è un prezzo. È un muro.",
	},
	["cls.warlock.muse.w06.028"] = {
		"Il demone ha un'opinione su tutto quello che faccio. La esprime fissandomi. Mi sono {g:abituato|abituata} a essere {g:giudicato|giudicata}.",
		"Se il mio servo imparasse a sospirare, credo che dovrei bandirlo per principio.",
		"Il mio demone mi guarda mangiare con aperto disprezzo. Ho deciso di prenderlo come un complimento alla cucina.",
	},
	["cls.warlock.muse.w06.029"] = {
		"Prosciugare la vita di un nemico non lascia sapore, né calore, niente da gustare. È una grazia. Se fosse piacevole, mi preoccuperei.",
		"Strappo la vita ai nemici e la sento sistemarsi dentro di me come un abito preso in prestito. Mi sta bene. Preferirei di no.",
	},
	["cls.warlock.muse.w06.030"] = {
		"I bambini mi fissano sempre. I più coraggiosi mi chiedono se so far uscire il fuoco dalle mani. Dico di no. Risparmia un mare di guai.",
		"Quando i bambini mi chiedono se tengo un mostro, dico la verità: non in tasca.",
	},
	["cls.warlock.muse.w06.031"] = {
		"Ho il sonno leggero. Non per paura: per educazione. È scortese farsi cogliere alla sprovvista dai propri ospiti.",
		"Nei miei sogni entrano ospiti che non ho mai invitato. Ho imparato a essere di pessima compagnia, e quasi tutti se ne vanno presto.",
		"Per quelli come me, riposare è un'abilità. Impari a chiudere gli occhi tenendo una porta sprangata.",
	},
	["cls.warlock.muse.w06.032"] = {
		"Potrei spingermi più in là. Ogni stregone può, un po' più in là ogni volta. L'arte sta nel fermarsi dove si era deciso.",
		"L'ambizione è la porta da cui entrano. La mia la tengo piccola e semplice, con una serratura.",
	},
	["cls.warlock.muse.w06.033"] = {
		"osserva il demone con la coda dell'occhio per un lungo istante, poi distoglie lo sguardo, come se fra loro non fosse passato niente.",
		"rivolge al demone una sola parola sommessa, e la creatura abbassa lo sguardo, lentamente, con evidente riluttanza.",
		"si volta, senza fretta, verso il demone ogni volta che quello scivola alle sue spalle.",
	},
	["cls.warlock.muse.w06.034"] = {
		"Se qualcuno si offre di insegnarti il mio mestiere, la prima volta di' di no. Se dopo un mese lo vuoi ancora, allora vieni a chiedermi perché.",
		"Mi chiedono come si comincia in questo mestiere. Dico di rileggere due volte ogni contratto che abbiano mai firmato. Quasi tutti tornano a casa.",
	},
	["cls.warlock.muse.w06.035"] = {
		"I devoti mi guardano come un conto che non torna. È giusto. Certi giorni non torna neanche a me.",
		"Il sorriso di un sacerdote si irrigidisce quando mi avvicino. Non gliene faccio una colpa. Vedono le scartoffie.",
	},
	["cls.warlock.muse.w06.036"] = {
		"Dall'altra parte i nomi hanno un peso. Il mio laggiù non lo do a nessuno, e qui faccio attenzione a quante volte lo pronuncio.",
		"Ogni demone con cui ho trattato voleva per prima cosa il mio nome. Così ho preso gusto a non farmi chiamare in nessun modo.",
	},
	["cls.warlock.muse.w06.037"] = {
		"Vedere attraverso l'occhio di un demone è utile e sgradevole. Tutto sembra qualcosa da mangiare.",
		"Quando mando fuori l'occhio, torno con il panorama e una vaga fame che non è mia. Ho imparato ad aspettare che passi.",
	},
	["cls.warlock.muse.w06.038"] = {
		"Vincolare un demone che non vuole esserlo è una gara di nervi. Il trucco è avere meno paura dell'altro, o almeno sembrarlo.",
		"Ogni demone che ho vincolato era convinto, fino all'ultimo, che avrei abbassato gli occhi prima io. È una convinzione utile. Gliela lascio.",
	},
	["cls.warlock.muse.w06.039"] = {
		"La gente crede che noi stregoni non ridiamo mai. Invece sì. Di solito poco prima che smetta qualcun altro.",
		"Il senso dell'umorismo ce l'ho. Solo che di solito arriva con un leggero odore di zolfo.",
	},
	["cls.warlock.muse.w06.040"] = {
		"La gente si siede di rado vicino a me. Quando qualcuno lo fa, senza trasalire, quella faccia me la ricordo a lungo.",
		"In questo mestiere ho trovato degli amici, pochi. Sono quelli che chiedono quanto costa e poi aspettano davvero la risposta.",
		"Ricevere fiducia da chi sa cosa faccio vale più di qualsiasi patto. Non capita spesso. La custodisco con cura.",
	},
	["cls.warlock.muse.w06.041"] = {
		"La prima cosa che ci insegnano è un dardo d'ombra. Non una protezione, non una cura. La dice lunga sul programma di studi.",
		"I maghi cominciano col fuoco, i sacerdoti con una preghiera. Noi con un'ombra tirata in faccia a qualcuno. Almeno è onesto.",
	},
	["cls.warlock.muse.w06.042"] = {
		"Alcuni miei incantesimi bruciano anche me. Li lancio lo stesso, e non fingo che questo dica qualcosa di buono sul mio conto.",
		"C'è un fuoco che so evocare a cui non importa chi di noi divori. Lo tengo per i momenti in cui non importa nemmeno a me.",
	},
	["cls.warlock.muse.w06.043"] = {
		"Il demone vuole una cosa sola da me, e non ha mai fretta. La sua pazienza è la cosa più spaventosa che possieda.",
		"Il mio servo non mi odia. L'odio sarebbe più facile da gestire. Aspetta e basta, come l'acqua aspetta una crepa.",
	},
	["cls.warlock.muse.w06.044"] = {
		"conta le schegge d'anima dentro un sacchetto di stoffa, una per una, e lo chiude con un doppio nodo.",
		"suddivide una manciata di schegge d'anima secondo un criterio che conosce solo {g:lui|lei}, e ne mette una in disparte.",
	},
	["cls.warlock.muse.w06.045"] = {
		"Ogni evocazione mi svuota per un'ora. Ho smesso di chiamarla stanchezza: somiglia di più a una porta lasciata socchiusa.",
		"Chiamare un servo mi toglie qualcosa che il sonno non mi rende del tutto. Solo che ancora non so cosa sia.",
	},
	["cls.warlock.muse.w06.046"] = {
		"Sparisce qualcosa, prende fuoco qualcosa, una mucca smette di dare latte. Chissà come, la colpa è sempre dello stregone.",
		"Sì, {g:lo stregone|la strega} sono io. No, quella cosa non l'ho fatta io, qualunque fosse. L'avrei fatta meglio.",
	},
	["cls.warlock.muse.w06.047"] = {
		"Ogni giorno commercio in anime: altrui, frammenti, avanzi. La mia resta fuori dal banco. È l'unica regola per cui morirei.",
		"Tutto ciò che possiedo è in vendita per il compratore giusto, tranne la cosa che vogliono di più. Che continuino a volerla.",
	},
	["cls.warlock.muse.w06.048"] = {
		"Gli animali non si fidano di me. I cani rizzano il pelo, gli uccelli tacciono. Ho smesso di prendermela. Quasi sempre.",
		"Le bestie fiutano la compagnia che frequento. Darei parecchio per un gatto che non inarcasse la schiena quando mi vede.",
	},
	["cls.warlock.muse.w06.049"] = {
		"Veste di stoffa, niente scudo, nessuna lama degna di questo nome. La gente pensa che io sia {g:indifeso|indifesa}. Lascio che lo pensi finché mi torna utile.",
		"Non porto armature. Porto conseguenze.",
	},
	["cls.warlock.muse.w06.050"] = {
		"Guarda chi pratica quest'arte: umani, gnomi, orchi, Reietti. Diversi come più non si potrebbe, e ognuno di noi ha voluto la stessa cosa pericolosa.",
		"Al mestiere non importa in che corpo si nasca, né se si nasca due volte. A tutti fa la stessa domanda.",
	},
	["cls.warlock.muse.w06.051"] = {
		"Lasciami un po' di spazio quando lavoro. Non per me. Alle cose piace allungarsi fuori dal cerchio, e non vanno tanto per il sottile su chi toccano.",
		"Mettiti dietro di me, non di fianco. Ciò che evoco non sempre distingue un amico da un pasto.",
	},
	["cls.warlock.muse.w06.052"] = {
		"Quello che promettono cambia man mano che cresco. Prima era la forza. Ultimamente è la pace, il silenzio: molto più pericoloso.",
		"Hanno smesso di offrirmi potere. Adesso mi offrono riposo. È così che capisco che sono stati attenti.",
	},
	["cls.warlock.muse.w06.053"] = {
		"si concede una pausa, il demone acquattato lì accanto, e nessuno dei due sembra intenzionato a rompere il silenzio.",
		"lascia che il demone si accucci vicino, come si farebbe con un cane dal carattere incerto, e torna ai propri pensieri.",
	},
	["cls.warlock.muse.w06.054"] = {
		"In certe città, si dice, gli stregoni vengono tollerati come un fabbro tollera una scottatura: una cosa che viene insieme a un lavoro utile.",
		"Ogni capitale ha bisogno di noi e nessuna vuole ammetterlo. Siamo il veleno nell'armadietto del guaritore: sotto chiave, con l'etichetta, e mai buttato via.",
	},
	["cls.warlock.muse.w06.055"] = {
		"È l'attenzione continua che mi logora. Non gli incantesimi, non gli scontri. Non potere mai, nemmeno una volta, smettere di sorvegliare.",
		"Gli altri possono permettersi di essere distratti, ogni tanto. Io ho dimenticato com'è, e non so nemmeno se mi manchi.",
	},
	["cls.warlock.muse.w06.056"] = {
		"Quando il fuoco che evoco si mette fra uno sconosciuto e una lama, mi sento quasi {g:pulito|pulita}. Quasi è tanto, nel mio mestiere.",
		"Ogni tanto il mestiere fa qualcosa di semplicemente buono. Mi aggrappo a quei giorni come altri si aggrappano a una preghiera.",
	},
	["cls.warlock.muse.w06.057"] = {
		"Se ha un nome? Sì. Se lo uso? Solo quando voglio la sua attenzione, il che succede meno spesso di quanto credi.",
		"No, non puoi accarezzarlo. In cambio puoi tenerti tutte le dita. Mi sembra uno scambio onesto.",
	},
	["cls.warlock.muse.w06.058"] = {
		"Fra questo mondo e gli altri c'è ciò che i vecchi testi chiamano Twisting Nether. L'ho sempre guardato solo di sbieco. Basta e avanza.",
		"Tutto ciò che evoco attraversa il Nether, e ognuno se ne porta dietro un poco. Lo sento dopo, ai margini dello sguardo.",
	},
	["cls.warlock.muse.w06.059"] = {
		"Ho giurato che non venderò mai l'anima di un altro per il mio tornaconto. I demoni trovano quella clausola esilarante. Io la trovo essenziale.",
		"I miei patti hanno una condizione che nessun altro si prende la briga di scrivere: nessun innocente paga i miei debiti.",
	},
	["cls.warlock.muse.w06.060"] = {
		"I cacciatori amano le loro bestie, e le bestie li ricambiano. Il mio compagno mi sopporta, per contratto. È un'altra specie di famiglia.",
		"La bestia di un cacciatore morirebbe per il suo padrone. Il mio servo starebbe a guardare con interesse. Sappiamo entrambi come stanno le cose.",
	},
	["cls.warlock.muse.w06.061"] = {
		"Se potessi dire una cosa sola a chi comincia adesso in quest'arte, sarebbe questa: sono i piccoli patti a sommarsi.",
		"I principianti hanno paura dei grandi patti. Dovrebbero temere quelli piccoli: nessuno li legge con attenzione.",
	},
	["cls.warlock.muse.w06.062"] = {
		"sorprende il demone ad allungarsi verso qualcosa che non dovrebbe toccare, e lo ferma con un dito alzato, senza dire una parola.",
		"schiocca la lingua una volta, e il demone, già a metà di qualche malefatta, ci rinuncia con aria imbronciata.",
	},
	["cls.warlock.muse.w06.063"] = {
		"La Legione ha ancora servitori in questo mondo: sette, satiri, sciocchi incappucciati. Qualcuno che parla la loro lingua deve rispondergli.",
		"Là fuori ci sono settari convinti di fare quello che faccio io. Non è così. Hanno dimenticato di chi è la mano che deve tenere la catena.",
	},
	["cls.warlock.muse.w06.064"] = {
		"No, il tuo focolare non lo accendo. E va bene, d'accordo. Ma non cucinarci sopra.",
		"Tutti vogliono uno stregone a portata di mano, finché non se ne ritrovano uno a tavola.",
	},
	["cls.warlock.muse.w06.065"] = {
		"Tengo una pietra dell'anima pronta per chi mi sta più vicino. È quanto di più simile a una parola gentile io sappia offrire.",
		"Una pietra che tiene aperta una porta oltre la morte, data a un amico prima di uno scontro. Strano regalo. L'unico che il mio mestiere sappia fare.",
	},
	["cls.warlock.muse.w06.066"] = {
		"Con due aiutanti e una scheggia posso trascinare un amico attraverso mezzo continente. Nessuno chiede mai cosa ci sia dall'altra parte di quella soglia.",
		"So accorciare la strada di chiunque fino a ridurla a niente. La gente mi ringrazia, e non si chiede mai da che parte sia passata.",
	},
	["cls.warlock.muse.w06.067"] = {
		"Pronuncio una parola su una cosa viva e quella comincia, in silenzio, a guastarsi. Non è strano che io sappia farlo. È strano quanto mi venga facile.",
		"Il marciume è il più umile dei miei incantesimi. Niente luce, niente rumore. Solo una parola, e il lento lavoro del disfare.",
	},
	["cls.warlock.muse.w06.068"] = {
		"Un guinzaglio ha due capi. Uno lo tengo io; dell'altro non ho mai avuto la piena certezza di chi lo tenga, oltre al demone.",
		"Il vincolo lega il demone a me, e me al demone. La gente vede solo la prima metà. La seconda, a volte, mi toglie il sonno.",
	},
	["cls.warlock.muse.w06.069"] = {
		"La protezione che porto è presa in prestito dall'altra parte: una pelle che non è mia, stesa sulla mia. Mi calza meglio di quanto vorrei.",
		"La mia difesa viene, più o meno, dalla pelle di un demone. Cerco di non pensare a chi l'ha cucita.",
		"Altri incantatori si coprono di gelo o di preghiere. La mia armatura ha un padrone, chissà dove, e spero che non la rivoglia mai indietro.",
	},
	["cls.warlock.muse.w06.070"] = {
		"Pronuncia «demonologia» in una sala piena e guardala svuotarsi. Di' «studio dei testi antichi» e ti invitano a cena. Stesso lavoro.",
		"Chiamami pure {g:studioso|studiosa} di lingue proibite, se {g:«stregone»|«strega»} ti resta in gola. Rispondo a tutti e due i nomi.",
		"I nomi contano. Uno stregone fa paura; un consulente per faccende difficili viene pagato in anticipo.",
	},
	["cls.warlock.muse.w06.071"] = {
		"Nessuno dimentica la prima volta che il cerchio risponde. Quel che ne esce ti guarda come se sapesse già come finisce la tua storia.",
		"La prima evocazione è quella da cui ti mettono in guardia, e l'avvertimento non basta mai. Il resto lo impari restando immobile mentre ti studia.",
		"Ricordo il silenzio che calò su tutto, la prima volta che qualcosa rispose alla mia chiamata. Il silenzio di chi si accorge di essere {g:notato|notata}.",
	},
	["cls.warlock.muse.w06.072"] = {
		"legge alla luce fioca e violacea raccolta nel palmo di una mano, girando le pagine con l'altra.",
		"tiene una fiammella malaticcia sopra un libro aperto, giusto il tempo di trovare la riga che cercava.",
		"muove le labbra in silenzio sulle parole di una pagina, un dito a tenere il segno, l'altra mano chiusa come attorno a qualcosa di rovente.",
	},
	["cls.warlock.muse.w06.073"] = {
		"Non sono i demoni a farmi paura. È quanto hanno cominciato a sembrarmi normali.",
		"Il giorno in cui il mestiere mi sembrerà normale sarò nei guai. Certi giorni succede già.",
		"Prima rabbrividivo quando il cerchio si apriva. Adesso controllo solo i bordi. Non so se sia maestria o marciume.",
	},
	["cls.warlock.muse.w06.074"] = {
		"Se mai la Legione tornerà in forze, troverà ad aspettarla gente come me, che conosce i suoi trucchi da dentro.",
		"Che venga pure, la Legione. Il suo stesso fuoco sarà la prima cosa che le verrà rilanciata contro.",
		"Ho studiato il nemico più a lungo della maggior parte dei soldati. Quando arriverà, saprò dov'è tenero.",
	},
	["cls.warlock.muse.w06.075"] = {
		"Ogni tanto mi metto alla prova: mi piace ancora una bella canzone, il pane fresco, una battuta stupida? Finora sì. Continuo a controllare.",
		"Coltivo i piccoli piaceri apposta. Un buon pasto, una camicia pulita, la risata di qualcuno. Sono ancore, e mi servono tutte.",
		"Il giorno in cui smetterò di godermi le cose comuni, qualcuno dovrebbe portarmi via i libri. Me lo sono detto più volte.",
	},
	["cls.warlock.muse.w06.076"] = {
		"Dopo aver contrattato con i demoni, mercanteggiare per un paio di stivali è un gioco da ragazzi.",
		"I mercanti credono di essere duri nelle trattative. Non si sono mai trovati davanti qualcuno capace di aspettare mille anni.",
		"Ho letto contratti scritti da creature più vecchie delle montagne. Il tuo listino non mi spaventa.",
	},
	["cls.warlock.pet_call.w06.001"] = {
		"{pet}: puntualità perfetta, broncio incluso. Certe cose, dall'altra parte, le insegnano bene.",
		"{pet} si presenta con la faccia di chi aveva altri programmi.",
	},
	["cls.warlock.pet_call.w06.002"] = {
		"Il vincolo si tende mentre {pet} attraversa. Lo sento ai polsi, come un guinzaglio avvolto due volte.",
		"{pet} è qui, e c'è anche il peso di trattenere il demone qui. Della seconda parte non mi scordo mai.",
	},
	["cls.warlock.pet_call.w06.003"] = {
		"Ogni volta che chiamo, una parte di me spera che non risponda niente. Risponde sempre qualcosa: {pet}.",
		"{pet} passa dal varco fra i mondi, e il varco se la prende comoda a richiudersi.",
	},
	["cls.warlock.pet_call.w06.004"] = {
		"{pet} mi guarda come se avessi interrotto qualcosa di importante. I demoni non hanno cose importanti: ho controllato.",
		"{pet} ispeziona il posto come un padrone di casa. Qui non ti appartiene niente, chiariamolo.",
	},
	["cls.warlock.pet_call.w06.005"] = {
		"Prima {pet}, poi le domande. Nel mio mestiere si evoca prima di averne bisogno.",
		"Un servitore evocato per tempo ne vale due evocati nel panico. {pet}, al tuo posto.",
	},
	["cls.warlock.pet_call.w06.006"] = {
		"Un patto nuovo ha ancora gli spigoli. {pet} continua a saggiarli, e io continuo a indicare dove sono.",
		"{pet} e io non abbiamo ancora deciso chi debba temere chi. Io un'idea ce l'ho.",
	},
	["cls.warlock.pet_call.w06.007"] = {
		"{pet} arriva e aspetta, e basta. Niente ghigno, niente prove. Non so se dovrebbe preoccuparmi.",
		"Insieme da più tempo di quanto duri la maggior parte dei patti. {pet} prende il suo posto come se l'avesse sempre avuto.",
	},
	["cls.warlock.pet_call.w06.008"] = {
		"C'è {pet}. Non la compagnia che sceglierebbe chiunque, ma tiene lontani i lupi.",
		"{pet} al mio fianco, e chiunque abbia un po' di giudizio tiene le distanze. Utile.",
	},
	["cls.warlock.pet_call.w06.009"] = {
		"Mestiere solitario, il mio. {pet} non lo cambia, ma riempie il silenzio di qualcosa.",
		"{pet} non è compagnia, non davvero. Però il silenzio cominciava a pesare.",
	},
	["cls.warlock.pet_call.w06.010"] = {
		"Odore di pietra bruciata, e {pet} sta là dove prima non c'era niente.",
		"Zolfo, un guizzo, {pet}. L'ordine non cambia mai.",
	},
	["cls.warlock.pet_call.w06.011"] = {
		"Pronuncio le parole e {pet} risponde. Altrove, qualcos'altro le ha sentite, e ha deciso di aspettare.",
		"{pet} attraverso il cerchio. Dopo conto sempre fino a tre, nel caso qualcosa l'abbia seguito.",
	},
	["cls.warlock.pet_call.w06.012"] = {
		"{pet} ha le sue idee su dove ci ho portati. Se le tiene per sé, ed è il massimo che posso chiedere.",
		"Ai miei ordini, {pet}. Non ai tuoi. Lo ripeteremo finché non entra in testa.",
	},
	["cls.warlock.pet_call.w06.013"] = {
		"{pet} prende il davanti, io prendo il prezzo. È così che ci dividiamo il lavoro.",
		"Lì, {pet}. Fra me e qualunque cosa arrivi.",
	},
	["cls.warlock.pet_call.w06.014"] = {
		"Certi giorni comando io il demone. Certi altri ho l'impressione del contrario. Oggi chiariamo subito chi comanda.",
		"{pet} risponde. Non per lealtà: per contratto. Non mi permetto mai di confondere le due cose.",
	},
	["cls.warlock.pet_call.w06.015"] = {
		"{pet}. Bene. Ne avevo abbastanza di fare tutto il lavoro.",
		"Finalmente {pet}. Il primo colpo lo prende qualcun altro.",
	},
	["cls.warlock.pet_call.w06.016"] = {
		"{pet} non aspetta più l'incantesimo intero. Mezze parole, ed è qui. Non so se mi piaccia.",
		"L'abbiamo fatto abbastanza volte che {pet} arriva già con lo sguardo dalla parte giusta.",
	},
	["cls.warlock.pet_call.w06.017"] = {
		"{pet} si materializza con l'entusiasmo di un gatto nella tinozza.",
		"Nessuno è contento di veder arrivare {pet}, men che meno chi arriva.",
	},
	["cls.warlock.pet_dismiss.w06.001"] = {
		"Torna di là, {pet}. E non distruggere tutto mentre sei dall'altra parte.",
		"Via, {pet}. Con i miei ringraziamenti, che fingerai di non volere.",
	},
	["cls.warlock.pet_dismiss.w06.002"] = {
		"Il vincolo si allenta. Muovo le mani: dopo mi fanno sempre un po' male.",
		"Senza {pet} sento di nuovo i miei pensieri, e vorrei non sentirli.",
	},
	["cls.warlock.pet_dismiss.w06.003"] = {
		"Riposare è una parola grossa per quel che fa {pet} di là. Rimettiti in forze, allora: servirai ancora.",
		"{pet} se ne va. Una cosa in meno da sorvegliare di sbieco.",
	},
	["cls.warlock.pet_dismiss.w06.004"] = {
		"{pet} scivola via, e le ombre in cui stava ci mettono un attimo a ricordarsi di essere solo ombre.",
		"Dove stava {pet}, l'aria sa ancora di qualcosa che non appartiene a questo mondo.",
	},
	["cls.warlock.pet_dismiss.w06.005"] = {
		"Di nuovo da {g:solo|sola}. C'è più silenzio, e il silenzio per me non è mai stato del tutto sicuro.",
		"{pet} se ne va, e resto con l'unica compagnia che non posso congedare: me.",
	},
	["cls.warlock.pet_dismiss.w06.006"] = {
		"Va', {pet}. Io chiamerò, tu verrai. Lo facciamo da abbastanza tempo da saltare le minacce.",
		"{pet} indugia un attimo prima di andarsene. La versione demoniaca di un saluto, immagino.",
	},
	["cls.warlock.pet_dismiss.w06.007"] = {
		"E {pet} non c'è più. Da qualche parte, un regno infernale sospira per il ritorno.",
		"A casa, {pet}. Va' a spaventare qualcuno della tua taglia.",
	},
	["cls.warlock.pet_grief.w06.001"] = {
		"Hanno ricacciato {pet} da dove veniva. Tornerà. Non per questo è niente.",
		"{pet} sparisce in uno sbuffo di fumo e di rancore. Bastano poche parole e tornerà; il sussulto che ho sentito, invece, resta a me.",
	},
	["cls.warlock.pet_grief.w06.002"] = {
		"Non credevo che mi sarebbe dispiaciuto. {pet} ha ceduto proteggendomi, e mi dispiace.",
		"Nelle vecchie storie i servitori muoiono per i padroni. Nessuno racconta cosa si prova dall'altra parte.",
		"Il debito con {pet} è saldato, e anche un debito mai voluto pesa, quando si paga.",
	},
	["cls.warlock.pray.w06.001"] = {
		"Se qualcosa di benevolo ascolta, e non bada a chi chiede: tieni salda la mia volontà, e mie le mie mani.",
		"A chiunque ascolti e non sia uno dei miei: fa' che il guinzaglio regga un altro giorno, e che a tenerlo sia la mia mano.",
	},
	["cls.warlock.quest_complete.w06.001"] = {
		"Finito. Forse vorrai lavarti le mani dopo aver stretto la mia. Lo fanno quasi tutti.",
		"Fatto. Puoi smettere di trattenere il fiato: me ne vado.",
		"Lavoro concluso, e non ho evocato niente davanti a te. Non c'è di che.",
	},
	["cls.warlock.quest_complete.w06.002"] = {
		"Monete oneste per un lavoro onesto. Nella borsa pesano in modo diverso da qualunque paga del mestiere.",
		"Una ricompensa che posso spendere senza chiedermi a chi altro sia appartenuta. Più rara di quanto dovrebbe.",
		"Metallo semplice, dato con semplicità. Niente ronza, niente sussurra. Quasi non mi fido.",
	},
	["cls.warlock.quest_complete.w06.003"] = {
		"accetta la ricompensa con un cenno secco, e si sta già voltando prima che qualcuno decida se ringraziar{g:lo|la} come si deve.",
		"conta il compenso una volta, in fretta, e lo infila in una borsa ben lontana da quella che non apre mai davanti agli altri.",
		"lascia affiorare un piccolo sorriso asciutto davanti alla ricompensa, come chi incassa una scommessa che nessun altro sapeva fatta.",
	},
	["cls.warlock.quest_complete.w06.004"] = {
		"Il lavoro onesto non impressiona il demone. Già questo basta a renderlo degno di essere fatto, ogni tanto.",
		"Il mio servo ha tenuto il broncio per tutta la commissione. Niente di bruciato, nessuno che urla. Per me è una bella giornata.",
		"Nessuna anima, nessun urlo, solo un lavoro fatto bene. In momenti come questi il demone mi trova di una noia mortale. Meglio così.",
	},
	["cls.warlock.quest_complete.w06.005"] = {
		"Sistemato. Se dovesse servirti di nuovo qualcosa del genere, sai chi lo farà senza fare domande.",
		"I nostri affari sono conclusi. Ricordati il nome, se ti serve un lavoro fatto senza storie.",
		"Ecco. Qualunque cosa si dica di quelli come me, la mia parola la mantengo alla lettera.",
	},
	["cls.warlock.quest_complete.w06.006"] = {
		"Certe persone che aiuto avrebbero preferito che lo facesse qualcun altro. L'aiuto conta lo stesso.",
		"È strano essere utile a gente che non mi farebbe mai entrare in casa. Ho fatto pace con l'idea di fare del bene dalla soglia.",
		"Un grazie detto a debita distanza resta un grazie. Ho imparato ad accettarli da qualunque lontananza.",
	},
	["cls.warlock.quest_complete.w06.007"] = {
		"Guarda un po': una ricompensa, e dentro nessuna anima. Avete un'economia così semplice, voialtri.",
		"Oro? Che pittoresco. Dove tratto di solito, mi avrebbero chiesto un ricordo o due.",
		"Le monete sono una valuta così riposante. Non chiedono mai di essere nutrite.",
	},
	["cls.warlock.quest_complete.w06.008"] = {
		"Qualunque altra cosa abbia barattato, la mia parola è ancora mia. Giornate come questa lo dimostrano.",
		"Promessa fatta, promessa mantenuta. I demoni detestano quando sono affidabile: manda all'aria i loro argomenti migliori.",
		"Avevo detto che l'avrei fatto, ed è fatto. Il mestiere è pieno di scappatoie: nella mia vita mi piace tenere qualche cosa che non ne abbia.",
	},
	["cls.warlock.quest_complete.w06.009"] = {
		"soffia via un granello di fuliggine dalla ricompensa prima di intascarla, per una specie di cortesia.",
		"si pulisce le dita prima di prendere il compenso, come per risparmiargli qualcosa.",
		"mette via la ricompensa con dita che, per una volta, non lasciano fuliggine, e ne sembra vagamente {g:compiaciuto|compiaciuta}.",
	},
	["cls.warlock.quest_complete.w06.010"] = {
		"Fatto. Il mestiere ha dato una mano, come sempre, ma il cammino e le domande erano tutti miei.",
		"Gli incantesimi hanno fatto la loro parte. La pazienza era mia, ed è la parte di cui vado più {g:fiero|fiera}.",
	},
	["cls.warlock.quest_complete.w06.011"] = {
		"Non preoccuparti. Non mi ha seguito niente. Ho controllato due volte.",
		"Tutto fatto. E prima che tu lo chieda: no, non è tornato niente con me. Non stavolta.",
		"Finito. Il cerchio è chiuso, il lavoro è fatto, e tutti hanno ancora la forma con cui avevano cominciato.",
	},
	["cls.warlock.quest_complete.w06.012"] = {
		"Le monete vanno bene. Quello che raccolgo davvero è la prossima persona che sentirà dire che di me ci si può fidare.",
		"Ogni lavoro portato a termine è una piccola pietra messa contro le storie su quelli come me. Sto costruendo un muro lungo.",
		"Lasciamoli parlare degli stregoni. Ma che aggiungano: il lavoro chiesto è stato finito, fino all'ultima parte.",
	},
	["cls.warlock.quest_complete.w06.013"] = {
		"intasca la ricompensa sotto lo sguardo avido del demone, e chiude la borsa con un colpetto, lentamente, apposta.",
		"mette via il compenso mentre il demone segue con gli occhi ogni moneta, e finge di non vederlo.",
	},
	["cls.warlock.quest_complete.w06.014"] = {
		"Una buona azione in più sulla bilancia. Non so chi la legga, ma vorrei che i numeri sembrassero migliori di prima.",
		"Questa la metto sull'altro piatto della bilancia. Pesa meno dei patti, ma non è poco.",
		"Ogni commissione come questa riporta qualcosa un po' indietro, dall'altra parte. Non molto. Prendo quel che viene.",
	},
	["cls.warlock.quest_complete.w06.015"] = {
		"Sollievo? Per il lavoro finito, o perché sto per andarmene? No, non rispondere.",
		"Vado. So che sollievo stai per provare: per educazione preferisco non guardarlo.",
		"Finito. Tolgo il disturbo da me: immagino sia la parte che ti godrai di più.",
	},
	["cls.warlock.quest_complete.w06.016"] = {
		"Continuo ad aspettare il costo nascosto. Col lavoro onesto, a quanto pare, non c'è. Mi ci vorrà un po' per abituarmi.",
		"Nessuna clausola, nessun tranello, nessun prezzo da scoprire più tardi. I lavori semplici sono una vacanza, per chi fa il mio mestiere.",
		"Tutto qui? Nessun secondo pagamento da saldare più avanti, in un'altra moneta? Il lavoro onesto è molto strano.",
	},
	["cls.warlock.quest_complete.w06.017"] = {
		"fa un piccolo segno su un ritaglio di pergamena, cancellando un debito fra tanti, poi lo ripiega.",
		"ripiega di una piega in più un elenco di obblighi, e lo rimette dentro la veste.",
	},
	["cls.warlock.quest_complete.w06.018"] = {
		"Fiducia o no, il lavoro si fa. Ho smesso di aspettare di piacere alla gente, prima di aiutarla.",
		"Che io piacessi non è mai stato parte dell'accordo. Portarlo a termine sì. Uno su due va benissimo.",
	},
	["cls.warlock.quest_complete.w06.019"] = {
		"Dall'altra parte, oggi, qualcosa è rimasto deluso da me. Bene.",
		"Una giornata utile, dall'inizio alla fine. Immagino le voci che tengono il muso, e me la godo più di quanto dovrei.",
		"Una giornata di buon lavoro, e basta. Le voci sono diventate silenziosissime, e lo prendo come un applauso.",
	},
	["cls.warlock.quest_complete.w06.020"] = {
		"Fatto e finito. La prossima volta mandami a chiamare prima: i problemi maturano in fretta.",
		"Non è più un problema tuo. Si paga lo stregone, si dimentica lo stregone. Il solito accordo.",
		"Sistemato. I dettagli ti rovinerebbero solo la cena.",
	},
	["cls.warlock.quest_complete.w06.021"] = {
		"Quel che frutta, lo spenderò in pane, guanti nuovi e niente, proprio niente, che brilli. Le cose comuni hanno il loro fascino.",
		"Quel che ne ricavo lo spenderò in qualcosa di noioso e utile. Mi tiene {g:legato|legata} al mondo di tutti i giorni.",
	},
	["cls.warlock.quest_complete.w06.022"] = {
		"Domani avranno già dimenticato la mia faccia, e il lavoro se lo ricorderanno a lungo. È il verso giusto.",
		"Che si ricordino del lavoro e non di chi l'ha fatto. Meno si ricorda la faccia di uno stregone, meglio vanno le cose.",
		"Un aiuto ricordato senza chi l'ha dato. È l'unica reputazione su cui quelli come me possono contare.",
	},
	["cls.warlock.quest_progress.w06.001"] = {
		"Un pezzo è fatto. Il resto arriverà come arrivano le maledizioni: piano, e poi tutto insieme.",
		"Una parte è fatta. Ho avuto pazienza con cose peggiori di una commissione.",
		"Qualcosa è sistemato. Non ho fretta: è con la fretta che si finisce nei capitoli di avvertimento dei libri.",
	},
	["cls.warlock.quest_progress.w06.002"] = {
		"Progressi. Ancora nessuno ha dovuto firmare niente, e lo trovo incoraggiante.",
		"Ci si avvicina, e non ha preso fuoco niente che non dovesse.",
		"A metà dell'opera, e finora tutti i coinvolti hanno ancora tutte le dita.",
	},
	["cls.warlock.quest_progress.w06.003"] = {
		"È tutto quello che avevano chiesto. Ora si va a riscuotere, nel modo onesto.",
		"Tutto fatto. Adesso la via del ritorno, e un pagamento che non chiede niente in cambio.",
		"Completo. Lo consegnerò come promesso, alla lettera. È l'unico modo che conosco di chiudere un accordo.",
	},
	["cls.warlock.reputation_change.w06.001"] = {
		"Adesso hanno di me un'opinione un po' migliore. Per chi fa il mio mestiere, è praticamente una statua in piazza.",
		"Mi accolgono un po' meglio di prima. Ci è voluto più lavoro del dovuto, e vale più di quanto sembri.",
		"Si sparge la voce che di me ci si può fidare. Cercherò di non farlo sapere alle voci.",
	},
	["cls.warlock.rez.w06.001"] = {
		"Rieccomi. Mentre ero via, qualcosa dall'altra parte ha allungato la mano verso di me, e ha trovato la porta chiusa. Bene.",
		"Morire è già brutto di suo. Morire da stregone vuol dire trovare una folla che ti aspetta all'arrivo. Non ho aspettato abbastanza da conoscerla.",
	},
	["cls.warlock.rezother.w06.001"] = {
		"Un'anima messa da parte in una pietra, per l'ora cattiva. L'assicurazione è la magia più onesta che conosco.",
		"La pietra custodisce una strada di ritorno dalla morte. Spero che resti lì a prendere polvere.",
	},
	["cls.warlock.thanks.w06.001"] = {
		"Grazie. Di gentilezza dalle mie parti ne arriva poca: me ne accorgo ogni volta.",
		"Ti ringrazio. Non sono in molti a farmi dei favori. Mi ricorderò che tu l'hai fatto.",
	},
	["cls.warlock.thanks.w06.002"] = {
		"Grazie. Nel mio mestiere, un favore senza condizioni è quasi un miracolo.",
		"Ti sono {g:obbligato|obbligata}. E non hai nemmeno chiesto niente in cambio. Sai davvero chi sono?",
	},
	["cls.warlock.threat.w06.001"] = {
		"Vattene ora, e non imparerò il tuo nome. Le maledizioni funzionano meglio coi nomi.",
		"Potrei renderti molto lunga la prossima settimana. Gira i tacchi.",
		"Un altro passo, e ti faccio una promessa che non ti piacerà.",
	},
	["cls.warlock.threat.w06.002"] = {
		"Il mio servo vorrebbe scambiare due parole con te. Ne conosce una sola.",
		"Devo togliere il guinzaglio al demone? Me lo chiede con tanta gentilezza.",
		"Vedi la cosa accanto a me? È quella educata.",
	},
	["cls.warlock.threat.w06.003"] = {
		"Io non minaccio. Prendo accordi, e poi li rispetto.",
		"Non è una minaccia. È un preventivo.",
		"Ti direi cosa succede dopo, ma mi dispiacerebbe rovinarti la sorpresa.",
	},
	["cls.warlock.threat.w06.004"] = {
		"lascia scivolare un ricciolo di fumo scuro tra le dita e lo osserva, senza dire nulla.",
		"inclina la testa, e per un istante i suoi occhi diventano completamente neri.",
	},
	["cls.warlock.threat.w06.005"] = {
		"La tua anima entrerebbe in una pietra grande quanto il mio pollice. Ho controllato.",
		"Nel mio mestiere le anime sono moneta. La tua è spicciolame.",
		"Occhio. Dei tipi come te io tengo dei pezzetti in una borsa.",
	},
	["cls.warlock.victory.w06.001"] = {
		"Adesso c'è da restituire quello che ho prelevato. Sedersi, mangiare, aspettare che tornino le forze.",
		"Per chiudere ho chiesto un prestito alla mia stessa salute. Ora il debito scade, e lo pago con calma, a sedere.",
		"Mana pieno, corpo vuoto. Il solito scambio. Ora un po' di riposo per pareggiare.",
	},
	["cls.warlock.victory.w06.002"] = {
		"Dovevi leggere l'avvertenza sull'etichetta. L'etichetta sono io.",
		"Mh. Maledizione, fuoco e prosciugamento: hai voluto provare proprio tutto.",
		"Ecco com'è un cattivo affare, visto da fuori.",
	},
	["cls.warlock.victory.w06.003"] = {
		"abbassa la mano, e gli ultimi fili d'ombra rientrano nella manica come acqua nella sabbia.",
		"si scuote un po' di cenere grigia dai vestiti, senza guardare da dove viene.",
		"resta accanto al nemico abbattuto un istante più del necessario, come se aspettasse che qualcosa ne esca.",
	},
	["cls.warlock.victory.w06.004"] = {
		"Controllare le schegge. Sempre, dopo. Lo stregone che resta senza lo scopre nel momento peggiore.",
		"Il rito del dopo: contare le schegge, pulire la bacchetta, fermare le mani.",
		"Ogni scontro finisce allo stesso modo: apro la borsa e conto. È la cosa più vicina a una preghiera che io abbia.",
	},
	["cls.warlock.victory.w06.005"] = {
		"Maledizione finita, e tu con lei. La prossima volta prenditela con un paladino: perdonano più facilmente.",
		"Quella maledizione portava il tuo nome dal primo sguardo che mi hai lanciato.",
		"Per quella maledizione non c'è rimedio. Per te non c'è mai stato.",
	},
	["cls.warlock.victory.w06.006"] = {
		"Le mie ferite si sono richiuse, quasi tutte a sue spese. Non sembra un furto. È questo che mi preoccupa.",
		"La sua vita adesso è mia, o almeno la parte che mi serviva. Il resto è andato dove vanno le vite.",
	},
	["cls.warlock.victory.w06.007"] = {
		"Bel lavoro, servo. Non montarti la testa: non ne hai molta.",
		"Al piede. Sì, ho visto. No, non puoi tenerti niente.",
		"Torna al mio fianco. E smettila di fare quella faccia soddisfatta: non ti dona.",
	},
	["cls.warlock.victory.w06.008"] = {
		"volta le spalle al cadavere e schiocca la lingua; il demone {g:lo|la} segue strisciando e borbottando.",
		"fa un cenno secco con due dita, e il demone smette di annusare i resti e torna indietro, imbronciato.",
	},
	["cls.warlock.victory.w06.009"] = {
		"Ora c'è silenzio. Non so mai se sia sollievo o solo le voci che riprendono fiato.",
		"Finita. L'aria torna a sapere d'aria. Io torno a sapere di zolfo.",
		"Il silenzio dopo uno scontro, per me, non è mai vuoto. Qualcosa resta sempre a guardare cosa farò.",
	},
	["cls.warlock.victory.w06.010"] = {
		"Fatto. Qualcuno se lo segni: le maledizioni funzionano.",
		"Ecco. Direi riposa in pace, ma conosco il mestiere troppo bene.",
		"Questione chiusa. Il conto lo mando a chi ti sta aspettando dall'altra parte.",
	},
	["cls.warlock.victory.w06.011"] = {
		"Mi è piaciuto. Un poco. Dovrei annotarmelo e riguardarlo più tardi.",
		"C'è stato un momento, alla fine, in cui il fuoco sembrava mio. Con momenti così ci vuole cautela.",
	},
	["cls.warlock.victory.w06.012"] = {
		"Avevi un nome. Quello non te lo tolgo. Solo tutto il resto.",
		"Nessun rancore. Al mio posto avresti fatto lo stesso, col patto giusto.",
		"In qualunque cosa credessi, non ha trattato duro quanto me.",
	},
	["cls.warlock.victory.w06.013"] = {
		"Torna nel Nether. Di' che ti ci ha rimandato un mortale, e guarda come smettono di ridere.",
		"Un demone in meno a piede libero. Uno in più che mi porta rancore dall'altra parte.",
		"Congedo definitivo. Ai miei servi non lo concedo mai.",
	},
	["cls.warlock.victory.w06.014"] = {
		"La seconda volta è quella buona, a quanto pare.",
		"Ecco. Chi ha mosso queste ossa può riprovarci; io aspetto.",
		"Riposa, e stavolta resta a riposo. La seconda volta non sarò così gentile.",
	},
	["cls.warlock.victory.w06.015"] = {
		"preme insieme i polpastrelli macchiati finché smettono di tremare.",
		"si sfrega i palmi, lentamente, come per togliersi qualcosa che non vuole venire via.",
	},
	["cls.warlock.victory.w06.016"] = {
		"Te l'avevo detto che la maledizione era contagiosa. Be', volevo dirtelo.",
		"Le mie condoglianze. A chi dovrà rimettere in ordine.",
		"Ed ecco, se qualcuno tiene il conto, perché non si minaccia uno stregone.",
	},
	["cls.warlock.victory.w06.017"] = {
		"Quel dardo è partito più rapido del solito. Il mestiere mi si sta posando nelle mani, nel bene o nel male.",
		"Ogni scontro mi insegna un po' di più su cosa vuole il potere. Le lezioni non mi piacciono, ma prendo appunti.",
		"Un altro scontro, un'altra pagina del registro. La calligrafia si fa più sicura ogni volta.",
	},
	["cls.warlock.victory.w06.018"] = {
		"È pagato. Il patto non chiede altro a questa creatura.",
		"Il conto è chiuso. Chi lo aspetta venga pure a riscuotere.",
	},
	["cls.warlock.victory.w06.019"] = {
		"Una vocina, dentro, chiede se era necessario. La lascio chiedere. Non rispondo.",
		"Mi costringo a guardare quello che ho fatto. Ogni volta. È l'unica regola che non ho mai piegato.",
	},
	["cls.warlock.victory.w06.020"] = {
		"Spegniti in silenzio. Non ho più niente da dirti.",
		"Il tuo fuoco si è spento, il mio no. Tutta qui la storia.",
		"Ti spegni come una candela. Il fumo me lo tengo io.",
	},
	["cls.warlock.victory.w06.021"] = {
		"Il suo ultimo passo è stato una fuga. La paura fa questo. Avrei preferito un'altra fine, ma ancora di più preferisco non finire io.",
		"Prima la paura, poi il colpo finale. Efficiente. Cerco di non soffermarmi sull'ordine delle cose.",
	},
	["cls.warlock.victory.w06.022"] = {
		"Il marciume ha finito quello che avevo cominciato. Io, più che altro, ho aspettato.",
		"Pazienza e un po' di corruzione. Non c'è scontro al mondo che non sappiano logorare.",
		"Non avevo bisogno di correre. Il marciume non ha mai fretta.",
	},
	["cls.warlock.victory.w06.023"] = {
		"Il demone vuole un complimento. Gli concedo un cenno. I demoni che ricevono complimenti poi chiedono la paga.",
		"Mi guarda aspettando una ricompensa. Non avrà niente. Premiare un demone è il modo in cui cominciano i guai.",
	},
	["cls.warlock.victory.w06.024"] = {
		"Non valeva quasi niente. Dovrei chiedere scusa alla maledizione per averla sprecata.",
		"Una cosa da poco. Quasi mi dispiace. Quasi.",
	},
	["cls.warlock.victory.w06.025"] = {
		"Più grande di me, eppure a terra. A questo serve un buon patto.",
		"Tu avevi la stazza e la forza. Io avevo condizioni migliori.",
		"Più stazza, più superficie da maledire.",
	},
	["cls.warlock.victory.w06.026"] = {
		"lascia che il buio si raccolga di nuovo nel palmo e chiude il pugno, come chi intasca una moneta.",
		"guarda un debole bagliore viola svanire dal corpo, e solo allora abbassa la guardia.",
	},
	["cls.warlock.victory.w06.027"] = {
		"Mi è costata più del dovuto. Con il prossimo sarò più prudente.",
		"Stanchezza. Quella che viene dallo spendere cose che non si possono ricomprare.",
		"Sedersi. Mangiare qualcosa. I demoni saranno ancora lì quando avrò meno vuoto dentro.",
	},
	["cls.warlock.victory.w06.028"] = {
		"Immagino che di questo si mormorerà. Sugli stregoni si mormora sempre.",
		"No, non chiedo scusa per l'odore. Il fuoco vil puzza così.",
	},
	["cls.warlock.victory.w06.029"] = {
		"Rilassati. Lascia che il potere torni dove abita. Vuole sempre restare un po' di più.",
		"Lasciarlo andare piano. Il potere trattenuto dopo lo scontro comincia a fare piani per conto suo.",
		"Riporlo. Fino all'ultima briciola. Niente esce dallo scontro ancora acceso nelle mie mani.",
	},
	["cls.warlock.victory.w06.030"] = {
		"A terra, e per sempre. Le mie maledizioni non fanno le cose a metà.",
		"Per te è finita. La mia fine è ancora lontana, se rispetto i miei patti.",
	},
	["cls.warlock.victory.w06.031"] = {
		"Ogni vittoria si paga in un posto che non vedo. Ho imparato a non chiedere dove.",
		"Vinto di nuovo. Il conto arriva dopo, e mai nella forma che mi aspetto.",
		"La vittoria è solo la parte del prezzo che ti fanno vedere.",
	},
	["cls.warlock.victory.w06.032"] = {
		"Lascia che le braci finiscano il lavoro.",
		"Cenere e un cattivo odore. Il fuoco vil non lascia mai molto altro.",
	},
	["cls.warlock.victory.w06.033"] = {
		"Vinta con la salute presa in prestito. Sono solvibile. Probabilmente.",
		"Pagato con la mia pelle, come al solito. Ne valeva la pena, come al solito. Più o meno.",
		"Mi ripagherò con un pasto e una sosta. Il creditore più economico che conosca.",
	},
	["cls.warlock.victory.w06.034"] = {
		"si china un attimo accanto ai resti, le dita sospese, poi si rialza e chiude una piccola borsa con uno strattone.",
		"rigira tra le dita un piccolo cristallo viola prima di riporlo.",
		"spegne tra due dita un ultimo ricciolo di fumo viola, come si fa con uno stoppino.",
	},
	["cls.warlock.victory.w06.035"] = {
		"Se qualcuno chiede: un inciampo. Dentro una maledizione. Più volte.",
		"Una cosa in meno che vuole la mia morte. La lista resta lunga, comunque.",
		"Causa del decesso: un disaccordo con uno stregone. Capita più spesso di quanto si creda.",
	},
	["cls.warlock.victory.w06.036"] = {
		"Nessuno verrà a vedere cos'è successo qui. Sentiranno lo zolfo e decideranno che preferiscono non saperlo.",
		"Se qualcuno trova il corpo, indovinerà chi è stato. Il lavoro di uno stregone ha una firma.",
	},
	["cls.warlock.victory.w06.037"] = {
		"Lascialo stare. Niente di quel cadavere ti appartiene.",
		"Via dai resti. Sei un servo, non uno spazzino.",
		"Giù le mani. Non ti ho evocato per spilluzzicare gli avanzi.",
	},
	["cls.warlock.victory.w06.038"] = {
		"Per un istante, mentre moriva, ho sentito qualcosa passarmi accanto. Uno spiffero. Mi dirò che era uno spiffero.",
		"Mentre cadeva, il freddo nell'aria si è fatto più fondo, solo per un istante. Qualcosa dall'altra parte se n'era accorto.",
	},
]==])
