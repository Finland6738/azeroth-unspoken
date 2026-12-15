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
		"Guarda chi pratica quest'arte: umani, gnomi, orchi, troll, Reietti. Diversi come più non si potrebbe, e ognuno di noi ha voluto la stessa cosa pericolosa.",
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
	["cls.warlock.battle.w35.address.001"] = {
		"Prego, dopo di te. Insisto.",
		"Comincia pure. Interrompere è da maleducati.",
		"Prima tu. Ti ascolto fino in fondo, poi obietto.",
	},
	["cls.warlock.battle.w35.address.002"] = {
		"Ho dato del lei a cose ben peggiori di te.",
		"Faccio l'inchino a chiunque. Accorcia le trattative.",
		"Scusa la cortesia. È un vizio di chi frequenta brutte compagnie.",
	},
	["cls.warlock.battle.w35.address.003"] = {
		"Qualunque cosa tu sia, accomodati. Ma non troppo.",
		"Fai come se fossi a casa tua. Per poco.",
	},
	["cls.warlock.battle.w35.address.004"] = {
		"Se disturbo, dimmelo.",
		"È un buon momento? Fra poco sarà peggiore.",
		"Spero di non disturbare. Cioè, spero di sì.",
	},
	["cls.warlock.battle.w35.address.005"] = {
		"Ti conviene ripassare il passato remoto.",
		"Tu sei. Tu fosti. Vedi che la grammatica è facile?",
		"Terza persona, imperfetto. Mi porto avanti.",
	},
	["cls.warlock.battle.w35.address.006"] = {
		"A rigor di termini, questo è un disaccordo.",
		"Il termine giusto è baruffa. Per un duello ci vogliono piedi migliori.",
	},
	["cls.warlock.battle.w35.address.007"] = {
		"Per quello che sei esistono undici parole. Nessuna gentile.",
		"So offenderti in quattro lingue morte. Scegli tu.",
	},
	["cls.warlock.battle.w35.address.008"] = {
		"Nei libri non ci sei. Un attimo, ti dedico una riga.",
		"Di te ho letto. L'autore è stato generoso.",
		"Ah, ecco cosa voleva essere quell'illustrazione.",
	},
	["cls.warlock.battle.w35.address.009"] = {
		"Il tuo ragionamento ha un buco. Permetti.",
		"C'è un difetto nella tua posizione: ci sei tu.",
		"Mi oppongo. Punto per punto.",
	},
	["cls.warlock.battle.w35.address.010"] = {
		"Chiedo scusa adesso. Dopo avrò da fare.",
		"Scusa in anticipo. Così ci togliamo il pensiero.",
	},
	["cls.warlock.battle.w35.address.011"] = {
		"Scusa il linguaggio. Una forma cortese non esiste.",
		"Quello che sto per dire non ha una traduzione gentile.",
		"Perdona l'accento. Viene da un pessimo quartiere.",
	},
	["cls.warlock.battle.w35.address.012"] = {
		"Me ne pento già. Lo faccio lo stesso.",
		"Mi dispiacerà. Non subito, però.",
		"Non perdonarmi. Mi toccherebbe ringraziarti.",
	},
	["cls.warlock.battle.w35.address.013"] = {
		"Se senti freddo, sono io. Scusa.",
		"Può darsi che ti venga un brivido. È il mestiere, non la compagnia.",
	},
	["cls.warlock.battle.w35.address.014"] = {
		"Ero a metà di un pensiero. Di quelli buoni.",
		"Addio alla mia frase. Avevo già trovato il verbo.",
		"Mi devi la fine di un pensiero.",
	},
	["cls.warlock.battle.w35.address.015"] = {
		"Non si può rimandare? No. Mai una volta.",
		"Uno scontro non capita mai durante i capitoli noiosi.",
	},
	["cls.warlock.battle.w35.address.016"] = {
		"Avevo una lista. Tu non c'eri.",
		"Non ti aspettavo. Vedrò di infilarti fra due impegni.",
		"Senza appuntamento? Tipico.",
	},
	["cls.warlock.battle.w35.address.017"] = {
		"L'ora di pace l'avevo promessa a me. E le promesse io le mantengo.",
		"Avevo dato la mia parola: niente guai. Bella fine ha fatto.",
	},
	["cls.warlock.battle.w35.address.018"] = {
		"Come va? Fra un momento, male.",
		"Piacere. Non durerà.",
		"Mi occupo di stregoneria. Piacere. Il resto lo saltiamo.",
	},
	["cls.warlock.battle.w35.address.019"] = {
		"Ti presento la mano sinistra. La destra è timida.",
		"Questa mano fa l'offerta. Quest'altra la ritira.",
	},
	["cls.warlock.battle.w35.address.020"] = {
		"E tu saresti? No, lascia stare, poi mi tocca scriverlo.",
		"Come ti devo chiamare? Per quel poco, s'intende.",
	},
	["cls.warlock.battle.w35.address.021"] = {
		"Sono quello che succede a chi non finisce la minestra.",
		"La gente del mio mestiere serve a mandare a letto i bambini.",
	},
	["cls.warlock.battle.w35.address.022"] = {
		"Farò le cose per bene.",
		"Niente di elaborato. Solo la fine.",
		"Intendo arrivare in fondo, riga per riga.",
	},
	["cls.warlock.battle.w35.address.023"] = {
		"Quello che dico adesso, lo penso.",
		"Peso le parole per mestiere. Le prossime sono tue.",
		"Certe cose le dico una volta sola.",
	},
	["cls.warlock.battle.w35.address.024"] = {
		"Qualunque cosa ti tenga in piedi, posso fare in modo che finisca.",
		"Tutto ha un nodo. Il tuo lo trovo.",
	},
	["cls.warlock.battle.w35.address.025"] = {
		"Questa è la voce gentile. Ne ho soltanto un'altra.",
		"Resta, e comincio a fare sul serio.",
		"Questa era la versione garbata.",
	},
	["cls.warlock.battle.w35.address.026"] = {
		"Stregoneria, porzione intera. Mezze non ne servo.",
		"Ti tocca la dose piena. Io non annacquo.",
	},
	["cls.warlock.battle.w35.address.027"] = {
		"Fretta, no. Le parole dette di fretta diventano altre parole.",
		"Non farmi correre. Una parola sbagliata è peggio per tutti.",
		"Pazienza. Sto attento anche per te, in un certo senso.",
	},
	["cls.warlock.battle.w35.address.028"] = {
		"Preoccupati quando divento cortese.",
		"Se comincio a dire per favore, scappa.",
		"Per ora sono scortese. È il segno buono.",
	},
	["cls.warlock.battle.w35.address.029"] = {
		"Non ripetere niente di quello che dico. Davvero. Niente.",
		"Se senti una parola che non conosci, lasciala dov'è.",
	},
	["cls.warlock.battle.w35.address.030"] = {
		"Ci hai pensato bene? Non lo fa mai nessuno.",
		"E se invece lasciassi perdere?",
	},
	["cls.warlock.battle.w35.address.031"] = {
		"Che cosa ti hanno promesso?",
		"Chi ti manda? E te l'ha messo per iscritto?",
		"Lo fai per qualcuno, o tanto per esercizio?",
	},
	["cls.warlock.battle.w35.address.032"] = {
		"Di solito funziona, questa cosa?",
		"E in genere come va a finire?",
		"È tutto qui, il piano? Lo chiedo per motivi di studio.",
	},
	["cls.warlock.battle.w35.address.033"] = {
		"Non puoi avermi. C'è la fila.",
		"Mettiti in coda. È più lunga di quanto credi.",
	},
	["cls.warlock.battle.w35.address.034"] = {
		"Se cado, non toccare niente. Lo dico per te.",
		"Se ci resto, allontanati. Ho lasciato dei lavori a metà.",
	},
	["cls.warlock.battle.w35.address.035"] = {
		"Se mi ammazzi, erediti i miei debiti. Tutti.",
		"Vuoi il mio posto? Prima informati su cosa comprende.",
	},
	["cls.warlock.battle.w35.address.036"] = {
		"Non posso morire qui. Ho delle scadenze.",
		"Morire è fuori discussione. Ho già altri impegni.",
		"Niente funerale. Il discorso non l'ho approvato.",
	},
	["cls.warlock.battle.w35.address.037"] = {
		"Indietro. Di più. Lì.",
		"Resta dove posso ritrovarti.",
		"A cuccia. Be', valeva la pena provare.",
	},
	["cls.warlock.battle.w35.address.038"] = {
		"Silenzio. Sto coniugando.",
		"Ascolta. Ma da più lontano, per cortesia.",
		"Sst. Qui c'è un congiuntivo.",
	},
	["cls.warlock.battle.w35.address.039"] = {
		"Molla quell'idea.",
		"Mettilo giù. Qualunque cosa sia, mettilo giù.",
	},
	["cls.warlock.battle.w35.address.040"] = {
		"Sei un bel lavoro. Qualcuno ci ha messo impegno.",
		"Bella sagoma. Sprecata, per l'uso che ne fai.",
	},
	["cls.warlock.battle.w35.address.041"] = {
		"Mi piaci. Nemmeno una lusinga.",
		"Niente complimenti, niente promesse. Che sollievo, trattare con te.",
		"Finalmente qualcuno che non mi vuole vendere nulla.",
	},
	["cls.warlock.battle.w35.address.042"] = {
		"Bel portamento. Di solito, quando parlo, si ingobbiscono tutti.",
		"Occupi lo spazio che è una meraviglia.",
	},
	["cls.warlock.battle.w35.address.043"] = {
		"Continuare a parlare. Chi parla sembra sapere cosa fa.",
		"Finché parlo, pare che io abbia un piano.",
		"Dire qualcosa di lungo. Mi serve il tempo.",
	},
	["cls.warlock.battle.w35.address.044"] = {
		"Mi capisce? Il mestiere non l'ha mai preteso da nessuno.",
		"Magari non risponde. Sarebbe una vacanza.",
	},
	["cls.warlock.battle.w35.address.045"] = {
		"Prima la minaccia, poi i particolari. Quali particolari?",
		"Bella frase d'apertura. E dopo?",
	},
	["cls.warlock.battle.w35.address.046"] = {
		"Che lingua era, quella? Non quella che volevo.",
		"Lingua sbagliata. Pazienza, il tono si capisce.",
		"Una minaccia al dativo. Complimenti a me.",
	},
	["cls.warlock.battle.w35.address.047"] = {
		"La voce ha più coraggio di me. Che vada avanti lei.",
		"La voce è ferma. Chi la sta reggendo?",
	},
	["cls.warlock.battle.w35.address.048"] = {
		"Precisione. Gli insulti sono per chi ha poco vocabolario.",
		"Un insulto sfuma. Il termine giusto resta.",
	},
	["cls.warlock.battle.w35.address.049"] = {
		"Faccio dello spirito. Vuol dire che ho i nervi tesi.",
		"Se scherzo così presto, c'è da preoccuparsi.",
		"Quella battuta è uscita in fretta. Troppo in fretta.",
	},
	["cls.warlock.battle.w35.address.050"] = {
		"La battuta migliore alla fine. Vorrei esserci, per dirla.",
		"Ho pronta un'ottima ultima parola. Nessuna fretta di usarla.",
	},
	["cls.warlock.battle.w35.address.051"] = {
		"si schiarisce la voce come un cancelliere prima di leggere un nome.",
		"alza la voce quanto basta, come chi legge un avviso in piazza.",
	},
	["cls.warlock.battle.w35.address.052"] = {
		"dice qualcosa così piano che può essere solo una minaccia.",
		"invece di alzare la voce, la abbassa.",
		"a ogni parola parla più piano.",
	},
	["cls.warlock.battle.w35.address.053"] = {
		"accenna un inchino corretto, e ne esce con le mani già pronte.",
		"si inchina quanto vuole la buona creanza, non un dito di più.",
	},
	["cls.warlock.battle.w35.address.054"] = {
		"si rivolge al nemico con tre titoli, nessuno lusinghiero.",
		"chiama il nemico con un nome lungo, quasi tutto consonanti.",
	},
	["cls.warlock.battle.w35.address.055"] = {
		"comincia una frase, ne corregge una parola, e solo allora prosegue.",
		"si ferma, cambia una parola e ridice tutto da capo.",
	},
	["cls.warlock.battle.w35.address.056"] = {
		"guarda il nemico come una pagina che nasconde un errore.",
		"legge il nemico dall'alto in basso, poi dal basso in alto.",
	},
	["cls.warlock.battle.w35.address.057"] = {
		"fa una domanda al nemico e lascia un garbato silenzio per la risposta.",
		"pone una domanda al nemico, aspetta, poi fa spallucce.",
	},
	["cls.warlock.battle.w35.address.058"] = {
		"posa le parole una per una, come bicchieri sottili.",
		"parla adagio, con un vuoto intorno a ogni parola.",
	},
	["cls.warlock.battle.w35.address.059"] = {
		"fa una smorfia alla propria minaccia e ne prova una migliore.",
		"comincia una minaccia, la trova contorta, la semplifica.",
	},
	["cls.warlock.battle.w35.address.060"] = {
		"si sistema i polsini prima di parlare, come fanno i testimoni.",
		"si liscia la stoffa addosso, poi dice qualcosa di tremendo.",
		"prima di tutto si mette in ordine le maniche, come per un'udienza.",
	},
	["cls.warlock.battle.w35.address.061"] = {
		"fa una risata breve e secca, come una chiave in un cassetto.",
		"ride una volta sola, senza suono.",
	},
	["cls.warlock.battle.w35.address.062"] = {
		"ha lo sguardo paziente di un precettore davanti all'inchiostro rovesciato.",
		"ha un'aria più delusa che furiosa, ed è peggio.",
	},
	["cls.warlock.battle.w35.address.063"] = {
		"diventa di colpo molto cortese.",
		"giunge le mani e parla con la dolcezza di chi viene a riscuotere l'affitto.",
		"dice per favore. Non suona come una richiesta.",
	},
	["cls.warlock.battle.w35.near.001"] = {
		"Da che parte pendi? Le cose storte le leggo bene.",
		"Tutto pende, prima o poi. Scoprirò da che parte pendi tu.",
		"Pendi pure. Io prendo appunti.",
	},
	["cls.warlock.battle.w35.near.002"] = {
		"Su cosa si appoggia? Trovalo, poi chiedi a quel punto uno sforzo eccessivo.",
		"Ogni cosa poggia su un'altra. Cerca l'altra.",
		"Che cosa lo regge? Comincia da lì.",
	},
	["cls.warlock.battle.w35.near.003"] = {
		"studia il nemico dal basso in alto, come una pila di libri in cerca di quello che balla.",
		"squadra il nemico come una sedia da cui è già caduto qualcuno.",
	},
	["cls.warlock.battle.w35.near.004"] = {
		"Se dovessi tradurre quella posa, comincerei dal verbo.",
		"Dov'è il verbo? Cerca cosa sta per fare: il resto sono aggettivi.",
		"Trova il verbo.",
	},
	["cls.warlock.battle.w35.near.005"] = {
		"Qualunque cosa tu faccia, falla piano: sto leggendo.",
		"Muoviti come ti pare. Resti leggibile.",
		"Leggo in fretta. Prova a sorprendermi.",
	},
	["cls.warlock.battle.w35.near.006"] = {
		"Chi si annoia prima? Io rileggo gli indici per diletto. Parto in vantaggio.",
		"A pazienza non si batte chi corregge bozze per gusto.",
		"Io stanco anche i muri.",
	},
	["cls.warlock.battle.w35.near.007"] = {
		"Fai con comodo. Al tuo posto lo farei.",
		"Da parte mia non c'è fretta. Dalla tua?",
		"Indugia, te ne prego.",
	},
	["cls.warlock.battle.w35.near.008"] = {
		"C'è chi si consuma tutto nel primo slancio. Sarà uno di quelli?",
		"Lepre o mulo? Speriamo lepre.",
	},
	["cls.warlock.battle.w35.near.009"] = {
		"aspetta di vedere se il nemico regge un silenzio.",
		"lascia al nemico un vuoto da riempire, e guarda quanta fretta ci mette.",
		"aspetta, con educazione, che qualcuno {g:lo|la} prenda sottogamba.",
	},
	["cls.warlock.battle.w35.near.010"] = {
		"Aspetta, o esita soltanto? Visti da qui si somigliano, ma finiscono in modi diversi.",
		"Attesa o intoppo? Scoprilo.",
	},
	["cls.warlock.battle.w35.near.011"] = {
		"Se è un bluff, è fatto bene. Tienilo su un altro po'.",
		"Bluffi? Anch'io. Perde chi ride per primo.",
		"Bluffa più forte: sento poco.",
	},
	["cls.warlock.battle.w35.near.012"] = {
		"Quelli sinceri fanno baccano. Mi preoccuperei delle buone maniere.",
		"Se diventa cortese, raddoppia la distanza.",
		"Villano va bene. Il villano dice quel che pensa.",
	},
	["cls.warlock.battle.w35.near.013"] = {
		"Metà di questa scena è finta. La mia metà, dico. Dell'altra non so nulla.",
		"Uno dei due finge. Posso garantire soltanto per me.",
	},
	["cls.warlock.battle.w35.near.014"] = {
		"riesce a sembrare più grande, soprattutto a forza di maniche.",
		"si allarga dentro la stoffa finché sembra essercene molta di più.",
	},
	["cls.warlock.battle.w35.near.015"] = {
		"Tutto qui, o è la versione educata?",
		"Fammi vedere il resto. C'è sempre un resto.",
		"Non può essere tutto.",
	},
	["cls.warlock.battle.w35.near.016"] = {
		"C'è una riga per terra. Non si vede. Rispettala lo stesso.",
		"Resta dove sei. Ti dona.",
		"Riga immaginaria, severissima. Occhio a non passarla.",
	},
	["cls.warlock.battle.w35.near.017"] = {
		"La regola per le visite è un braccio e mezzo. Mi chiedo chi glielo dirà.",
		"Un braccio e mezzo. Sotto quella misura è un agguato.",
	},
	["cls.warlock.battle.w35.near.018"] = {
		"Non scomodarti. So rovinarti i programmi a qualsiasi distanza.",
		"Resta pure lì. Le visite mi stancano.",
		"Per me non disturbarti.",
	},
	["cls.warlock.battle.w35.near.019"] = {
		"tende il palmo aperto, come si chiede a uno sconosciuto di aspettare sulla soglia.",
		"segna con lo sguardo quanto spazio intende tenere per sé.",
	},
	["cls.warlock.battle.w35.near.020"] = {
		"Se ti avvicini, mi tocca imparare le tue abitudini.",
		"Da vicino ci stanno gli amici e i sarti.",
		"Nemmeno un dito. Misuro in dita.",
	},
	["cls.warlock.battle.w35.near.021"] = {
		"Se mi acchiappa, tutte le mie belle parole diventano squittii.",
		"Con uno addosso la mia grammatica va a pezzi.",
	},
	["cls.warlock.battle.w35.near.022"] = {
		"E se di distanza non ce n'è? Allora una cosa breve. Tienine pronta una.",
		"A distanza corta, parole corte.",
		"Da vicino, niente subordinate.",
	},
	["cls.warlock.battle.w35.near.023"] = {
		"cede un po' di spazio come si cede una buona poltrona: piano e con rancore.",
		"arretra di mezzo passo, e ogni dito di terreno pare un'offesa.",
	},
	["cls.warlock.battle.w35.near.024"] = {
		"Indosso poco più di una tenda. Un po' di buon senso.",
		"Questa è stoffa. Gioca pulito.",
	},
	["cls.warlock.battle.w35.near.025"] = {
		"La mia armatura: due strati di stoffa e un'espressione severa.",
		"Tra te e me c'è giusto un pomeriggio di ago e filo.",
	},
	["cls.warlock.battle.w35.near.026"] = {
		"Colpisci dove ti pare, tranne sulle cuciture.",
		"Le cuciture no. Tutto, ma le cuciture no.",
	},
	["cls.warlock.battle.w35.near.027"] = {
		"Che cosa vuole? Ogni trattativa comincia da lì, anche la più villana.",
		"Qualcosa vorrà. Adesso indovina, dopo chiedi.",
		"Prima le voglie, poi i denti.",
	},
	["cls.warlock.battle.w35.near.028"] = {
		"Dimmi che cosa vuoi in una frase, così rifiuto come si deve.",
		"Esprimi un desiderio. Ho voglia di dire di no.",
		"Respinto. Adesso dimmi di che si trattava.",
	},
	["cls.warlock.battle.w35.near.029"] = {
		"Su commissione, per sbaglio o per dispetto? Cambia cosa devo aspettarmi.",
		"L'avrà mandato qualcuno? Con quel qualcuno farei due chiacchiere.",
	},
	["cls.warlock.battle.w35.near.030"] = {
		"segue il filo dell'attenzione nemica e, senza rumore, si toglie dall'altro capo.",
		"cerca che cosa voglia il nemico, si guarda intorno e trova soltanto {g:se stesso|se stessa}.",
	},
	["cls.warlock.battle.w35.near.031"] = {
		"Tra te e me non c'è niente di tracciato. Il gesso mi manca.",
		"Le cose spaventose le preferisco dentro un cerchio.",
		"Di solito prima si fa un cerchio.",
	},
	["cls.warlock.battle.w35.near.032"] = {
		"Non così vicino. Il fuoco lavora a giornata e non sta attento.",
		"Fatti più in là: la manodopera è maldestra.",
	},
	["cls.warlock.battle.w35.near.033"] = {
		"conta i passi fino al nemico, non gradisce il totale e li riconta.",
		"misura la distanza a occhio, poi aggiunge un passo per la malafede.",
	},
	["cls.warlock.battle.w35.nerve.001"] = {
		"Tremo, sì. Ma senti che dizione.",
		"Non badare al tremito. Bada alle vocali.",
	},
	["cls.warlock.battle.w35.nerve.002"] = {
		"Eccola, la paura. Puntuale come un creditore.",
		"Il giorno che non si presentasse, andrei a controllare se sono ancora io.",
		"Lo spavento è arrivato. Mi preoccuperei se mandasse qualcun altro.",
	},
	["cls.warlock.battle.w35.nerve.003"] = {
		"Mi fai paura. Me ne fa anche la grammatica con cui lavoro.",
		"Temo te e i verbi irregolari. Coi verbi me la cavo.",
	},
	["cls.warlock.battle.w35.nerve.004"] = {
		"infila le mani nelle maniche finché non smettono di tremare, poi le tira fuori una per volta.",
		"ha un brivido solo, dalle spalle ai talloni, e la faccenda è chiusa.",
	},
	["cls.warlock.battle.w35.nerve.005"] = {
		"Una parte di me è andata a sbirciare il finale, e non le è piaciuto.",
		"Giù le mani dall'ultima pagina.",
	},
	["cls.warlock.battle.w35.nerve.006"] = {
		"Scapperei. Poi mi pesterei l'orlo.",
		"Hai mai provato a darti alla fuga con tutta questa stoffa addosso?",
	},
	["cls.warlock.battle.w35.nerve.007"] = {
		"Paure, in ordine. Prima, il dolore. Seconda, una vocale sbagliata davanti a estranei.",
		"Prendere un colpo, poi farmi sentire a balbettare. In quest'ordine. Per un pelo.",
	},
	["cls.warlock.battle.w35.nerve.008"] = {
		"Un cerchio attorno alla paura, senza fessure. E adesso il nemico.",
		"Il cerchio va tracciato attorno allo spavento, non attorno a me. Da lì può guardare.",
		"La paura dentro la riga. Io fuori.",
	},
	["cls.warlock.battle.w35.nerve.009"] = {
		"L'ho misurata. La paura mi arriva alle caviglie.",
		"Spavento fino alla caviglia. Si riesce a guadare.",
	},
	["cls.warlock.battle.w35.nerve.010"] = {
		"si afferra un polso e aspetta che la mano torni alla ragione.",
		"tiene ferma una mano con l'altra, come un foglio in mezzo a una corrente d'aria.",
	},
	["cls.warlock.battle.w35.nerve.011"] = {
		"Strano, sapere come si fabbrica lo spavento e averne comunque.",
		"Conoscere la ricetta non mi risparmia il sapore.",
		"So far scappare chiunque. E della paura mia chi si occupa?",
	},
	["cls.warlock.battle.w35.nerve.012"] = {
		"La pazienza non l'ho persa. So benissimo dove l'ho messa.",
		"La mia collera? Archiviata. Alla voce: tu.",
	},
	["cls.warlock.battle.w35.nerve.013"] = {
		"La rabbia si mangia le parole. A me servono intere.",
		"Mai lanciare con la furia addosso: l'ultima sillaba va persa.",
		"Più basso. Più lento. La collera impasta le consonanti.",
	},
	["cls.warlock.battle.w35.nerve.014"] = {
		"parla più piano di prima, e molto più chiaro.",
		"abbassa la voce un poco per volta, finché anche le maniche smettono di muoversi.",
	},
	["cls.warlock.battle.w35.nerve.015"] = {
		"Tu infuriati. Io conto.",
		"Da' pure in escandescenze. Qualcuno dovrà pur fare le somme.",
	},
	["cls.warlock.battle.w35.nerve.016"] = {
		"Mi arrabbierei, ma poi mi viene una grafia orrenda.",
		"Niente furia, grazie. Dopo ho degli appunti da prendere.",
	},
	["cls.warlock.battle.w35.nerve.017"] = {
		"saluta il nemico con una cortesia così fredda che ci si potrebbe conservare il pesce.",
		"diventa di colpo molto cortese, e non per questo più cordiale.",
	},
	["cls.warlock.battle.w35.nerve.018"] = {
		"stringe le labbra in una riga dritta come un margine tirato col righello.",
		"ripiega qualcosa dietro il viso, con cura, come una lettera da non spedire.",
	},
	["cls.warlock.battle.w35.nerve.019"] = {
		"Schiena dritta. Qui le cose si fanno a regola d'arte.",
		"Stai per avere la peggio per mano di chi controlla anche gli accenti.",
		"C'è un modo giusto di perdere contro di me. Su col mento.",
	},
	["cls.warlock.battle.w35.nerve.020"] = {
		"Niente lavori tirati via. Me ne accorgerei io.",
		"Ogni accento al suo posto, anche per questo.",
		"Farlo bene, farlo bello. Qui non lo noterebbe nessuno. Tranne me.",
	},
	["cls.warlock.battle.w35.nerve.021"] = {
		"si liscia le vesti con le due mani, quasi che il nemico fosse lì per un'ispezione.",
		"raddrizza un polsino, questione di un filo. Adesso si può cominciare.",
	},
	["cls.warlock.battle.w35.nerve.022"] = {
		"Posso farlo in due lingue morte. A te la scelta.",
		"Preferenze in fatto di grammatica?",
	},
	["cls.warlock.battle.w35.nerve.023"] = {
		"Ho una pessima fama da mantenere. Dammi una mano.",
		"Su gente come me hanno messo in guardia tutti. Mi spiacerebbe deludere.",
		"Da me ci si aspetta il peggio. Porta pazienza.",
	},
	["cls.warlock.battle.w35.nerve.024"] = {
		"alza il mento come se fosse in posa per un ritratto.",
		"lascia che le pieghe della stoffa si posino, come un sipario prima della recita.",
	},
	["cls.warlock.battle.w35.nerve.025"] = {
		"Preferirei ricopiare un indice. Sul serio.",
		"Chissà dove c'è un catalogo tutto in disordine. Vorrei essere lì, davvero.",
	},
	["cls.warlock.battle.w35.nerve.026"] = {
		"Se lo faccio, lo guardo.",
		"So cosa stanno per fare queste mani. Preferirei non vedere. Guarderò.",
		"Niente occhi bassi. È la pigione di questo mestiere.",
	},
	["cls.warlock.battle.w35.nerve.027"] = {
		"Per battersi servono due firme. Tu non mettere la tua.",
		"Rifiuta. Per favore. Uno dei due dovrebbe pur farlo.",
		"Tu di' di no, io rispondo pazienza, e finisce lì.",
	},
	["cls.warlock.battle.w35.nerve.028"] = {
		"alza una mano, la abbassa, e la rialza con meno entusiasmo.",
		"si guarda il palmo come se quello si fosse offerto senza chiedere il permesso.",
	},
	["cls.warlock.battle.w35.nerve.029"] = {
		"Mi trovi al lavoro. Era meglio a pranzo.",
		"È un brutto mestiere, e tu capiti in un giorno feriale.",
	},
	["cls.warlock.battle.w35.nerve.030"] = {
		"Parole brevi. Quelle lunghe fanno male più a lungo.",
		"Se ha paura, fare in fretta. Se non ne ha, ancora più in fretta.",
	},
	["cls.warlock.battle.w35.nerve.031"] = {
		"Va' a dare fastidio a qualcun altro. Io non dico niente.",
		"Ti aspetta qualcuno? Allora va'. Io non ho visto nulla.",
		"Vattene, e mi scorderò di averne avuto l'occasione.",
	},
	["cls.warlock.battle.w35.nerve.032"] = {
		"Mi dispiace già, e non ho nemmeno cominciato.",
		"Dentro ho qualche sciocco che vuole chiedere scusa prima. Lo sciocco può restare.",
		"Da me il rimorso arriva prima del fatto. Ordine sbagliato, ma è il mio.",
	},
	["cls.warlock.battle.w35.nerve.033"] = {
		"nasconde dietro la manica alzata uno sguardo più tenero.",
		"rivolge al nemico un'occhiata non del tutto ostile, poi la mette via.",
	},
	["cls.warlock.battle.w35.nerve.034"] = {
		"Pagina di sinistra, in basso, vicino alla macchia.",
		"La macchia la vedo benissimo. La riga lì accanto, un po' meno.",
		"È la pagina con la cera colata sopra. Terza riga. O quinta.",
	},
	["cls.warlock.battle.w35.nerve.035"] = {
		"Su quelli come te c'è un capitolo. L'ho saltato.",
		"Nel libro c'eri. Ricordo di aver pensato: figuriamoci se capita.",
		"Avevo messo il segno alla pagina su di te. Poi il segnalibro mi è servito.",
	},
	["cls.warlock.battle.w35.nerve.036"] = {
		"chiude gli occhi, volta una pagina che non c'è e trova il punto.",
		"legge l'aria vuota da sinistra a destra, poi va a capo.",
	},
	["cls.warlock.battle.w35.nerve.037"] = {
		"Il libro dice di restare calmi. Il libro non è qui.",
		"Mantenere la calma, dice il quarto capitolo. Il quinto ha un buco di bruciatura.",
		"Facile stare calmi, per un libro. È rilegato.",
	},
	["cls.warlock.battle.w35.nerve.038"] = {
		"si tocca un polsino, poi l'altro, in un ordine che deve avere la sua importanza.",
		"annoda un filo lento al polsino, gli dà uno strattone, ed è tutto a posto.",
	},
	["cls.warlock.battle.w35.nerve.039"] = {
		"Prima il mio nome, in silenzio. Così so chi sta parlando.",
		"Dirmi il mio nome una volta, dentro. Poi le altre parole.",
		"Prima di una parola loro, una delle mie.",
	},
	["cls.warlock.battle.w35.nerve.040"] = {
		"Prima la manica sinistra. È una superstizione, e non ha mai perso.",
		"Si comincia sempre dal polsino sinistro. Non fare domande.",
	},
	["cls.warlock.battle.w35.nerve.041"] = {
		"si spolvera i palmi, come si fa prima di prendere il gesso.",
		"si soffia via dai polpastrelli una polvere che forse non c'è, e pare che così vadano bene.",
	},
	["cls.warlock.battle.w35.nerve.042"] = {
		"Volerlo di meno. La metà di così. Bene.",
		"Chiedere quanto basta, poi smettere di chiedere.",
		"Lo voglio un po' troppo bello, un po' troppo e basta. Sfrondare.",
	},
	["cls.warlock.battle.w35.nerve.043"] = {
		"Potrei chiuderla in grande stile. Mi accontento del discreto.",
		"Niente di grandioso. Abbastanza è una misura precisa.",
	},
	["cls.warlock.battle.w35.nerve.044"] = {
		"Di più, dice il mestiere. Lo dice di qualunque cosa.",
		"Da dove viene questo ce n'è ancora tanto. È proprio quello il guaio.",
		"Mi porge sempre un cucchiaio più grande di quello che ho chiesto.",
	},
	["cls.warlock.battle.w35.nerve.045"] = {
		"si allunga più del necessario, se ne accorge, e ritira la mano di un dito.",
		"richiude a metà la mano aperta, come chi lascia qualcosa nel piatto per educazione.",
	},
	["cls.warlock.battle.w35.nerve.046"] = {
		"Non tentarmi. Te lo chiedo con garbo.",
		"Sarebbe così facile, adesso, fare una cosa orribile.",
		"Sto cercando di moderarmi. Non rendermela difficile, per cortesia.",
	},
	["cls.warlock.battle.w35.nerve.047"] = {
		"Ah, sei tu. Temevo fosse uno dei miei errori.",
		"Soltanto un nemico? Meno male. Mi aspettavo qualcosa che avevo chiamato per sbaglio.",
	},
	["cls.warlock.battle.w35.nerve.048"] = {
		"Finalmente. Ho finito di immaginarmelo.",
		"I miei scontri peggiori sono quelli che devono ancora cominciare.",
		"Oh, ecco qualcosa a cui posso rispondere per le rime.",
	},
	["cls.warlock.battle.w35.nerve.049"] = {
		"allenta la mascella, adesso che c'è modo di adoperarla.",
		"lascia scendere le spalle, come se un inquilino difficile avesse appena traslocato.",
	},
	["cls.warlock.battle.w35.nerve.050"] = {
		"Bene. Avevo finito le cose di cui aver paura.",
		"Con te me la posso vedere. È la quiete che non sopporto.",
	},
	["cls.warlock.battle.w35.nerve.051"] = {
		"Niente clausole, niente convenevoli. Che riposo.",
		"Uno scontro è tutto verbi principali. Una delizia.",
		"Una volta tanto nessuno vuole che firmi qualcosa.",
	},
	["cls.warlock.battle.w35.nerve.052"] = {
		"quasi sorride, come si fa quando la brutta notizia è almeno breve.",
		"si rasserena un poco, e non può essere un buon segno.",
	},
	["cls.warlock.battle.w35.nerve.053"] = {
		"Ero quasi di buonumore. Poi, tu.",
		"Avevo tanta voglia di perdonare. Guarda com'è ridotta.",
	},
	["cls.warlock.battle.w35.nerve.054"] = {
		"Perché io? Ho la faccia di chi non ha da fare?",
		"Devo avere un'aria disponibile. Il broncio va messo su con più anticipo.",
	},
	["cls.warlock.battle.w35.nerve.055"] = {
		"guarda il nemico come un copista guarda una macchia d'inchiostro.",
		"si massaggia la radice del naso, piano, con due dita macchiate.",
	},
	["cls.warlock.battle.w35.nerve.056"] = {
		"E sia. Un'interruzione, una sola: tu.",
		"Va bene. Va bene! Ma il segno nel libro lo lascio.",
	},
	["cls.warlock.battle.w35.nerve.057"] = {
		"chiude un libro invisibile con le due mani, e non con delicatezza.",
		"tiene il segno su una pagina che nessun altro vede, e solo allora alza gli occhi.",
	},
	["cls.warlock.battle.w35.nerve.058"] = {
		"Mai mettere fretta a chi sta pronunciando.",
		"Non interrompermi a metà frase. Fa male a chiunque sia nei paraggi.",
	},
	["cls.warlock.battle.w35.nerve.059"] = {
		"Vocale lunga. Con quella breve vuol dire cavolo.",
		"È lunga, la vocale? È lunga. Ti prego, fa' che sia lunga.",
	},
	["cls.warlock.battle.w35.nerve.060"] = {
		"Se balbetto, giù la testa. Vale per tutti.",
		"Se inciampo su una parola, al posto tuo mi butterei a terra.",
	},
	["cls.warlock.battle.w35.nerve.061"] = {
		"Non pensare alla erre.",
		"La erre sta in fondo alla gola. Farla rotolare, non ammirarla.",
		"Ecco, alla erre ci ho pensato.",
	},
	["cls.warlock.battle.w35.nerve.062"] = {
		"forma una parola senza voce, due volte, prima di affidarla all'aria.",
		"apre la bocca su una vocale vuota, come un cantante prima di un attacco difficile.",
	},
	["cls.warlock.battle.w35.nerve.063"] = {
		"Lo dico una volta sola. Detto due volte, cambia significato.",
		"Silenzio, per favore. Questa parola deve uscire tutta intera.",
	},
	["cls.warlock.battle.w35.nerve.064"] = {
		"Scandire. Le maledizioni non perdonano chi si mangia le lettere.",
		"Una maledizione con un errore dentro va a cercarsi qualcuno. Pronunciare ogni lettera.",
	},
	["cls.warlock.battle.w35.nerve.065"] = {
		"Se un'idea suona dolce, non era mia.",
		"Niente idee meravigliose proprio adesso. Vedere prima chi le manda.",
		"Solo pensieri semplici. Quelli belli arrivano da un'altra parte.",
	},
	["cls.warlock.battle.w35.nerve.066"] = {
		"Comportati bene. No, non tu. Io.",
		"Calma. Parlo con me. Tu fa' come ti pare.",
		"A cuccia. Dicevo ai miei nervi.",
	},
	["cls.warlock.battle.w35.nerve.067"] = {
		"Basta prove. Si comincia.",
		"Quello che apro, lo chiudo. Ricordarselo a metà strada.",
		"Iniziare, finire, e alla fine spazzare.",
	},
	["cls.warlock.battle.w35.nerve.068"] = {
		"dà un'occhiataccia alla propria mano, e la mano si comporta bene.",
		"si dà un ordine breve, a fior di labbra, e stavolta lo esegue.",
	},
	["cls.warlock.battle.w35.nerve.069"] = {
		"Oh. Qui dentro ci sono soltanto io. Quanto posto.",
		"Una volta tanto, in testa c'è una voce sola. La mia, credo.",
		"Quanto spazio, qui dentro, all'improvviso. Guai ad arredarlo.",
	},
	["cls.warlock.battle.w35.nerve.070"] = {
		"si fa immobile di colpo, come l'inchiostro che si posa nel calamaio.",
		"ritrova la calma a partire dalle mani, poi su, fino alla fronte.",
	},
	["cls.warlock.battle.w35.nerve.071"] = {
		"Un attimo fa avevo i nervi a pezzi. Arrivi tardi.",
		"Eccola, la calma. Era sotto tutto il resto.",
		"Con la paura ho finito. Da dove vuoi cominciare?",
	},
	["cls.warlock.battle.w35.nerve.072"] = {
		"Conosco un rito per far venire la gente. Per farmi portare via, nessuno.",
		"Con due aiutanti tiro fuori chiunque da ovunque. Tranne me, da qui.",
	},
	["cls.warlock.battle.w35.nerve.073"] = {
		"I demoni mi obbediscono. I nervi, mai una volta.",
		"Ho messo in ginocchio creature con le corna. Le ginocchia mie, invece, trattano a oltranza.",
	},
	["cls.warlock.battle.w35.nerve.074"] = {
		"resta immobile, pollice escluso.",
		"batte un piede, se ne accorge, e glielo proibisce.",
		"tormenta un polsino finché il polsino non si arrende.",
	},
	["cls.warlock.battle.w35.nerve.075"] = {
		"mette in una sola occhiata il fastidio di una settimana.",
		"si rimbocca una manica, come per infilare il braccio in una grondaia.",
		"guarda il nemico, poi il vuoto, poi, con rassegnazione, il nemico.",
	},
	["cls.warlock.battle.w35.odd.001"] = {
		"Prima che cominci: tutto bene? No, niente, come non detto.",
		"Come va? Scusa, abitudine. Continua pure.",
	},
	["cls.warlock.battle.w35.odd.002"] = {
		"Bottoni! Dovevo comprare i bottoni.",
		"Sei bottoni e del filo nero. Adesso no, testa.",
		"Filo nero, ago sottile, sei bottoni. Ma tu guarda quando mi viene in mente.",
	},
	["cls.warlock.battle.w35.odd.003"] = {
		"Aceto! Ecco cosa toglie il gesso dalla stoffa.",
		"Macchie di gesso: aceto, poi acqua fredda. Grazie, testa. Dopo.",
	},
	["cls.warlock.battle.w35.odd.004"] = {
		"I fagioli li sali prima o dopo? Non lo sai? Pazienza.",
		"Una domanda, intanto. Nei fagioli il sale va subito o alla fine?",
	},
	["cls.warlock.battle.w35.odd.005"] = {
		"Cosa tiene le tarme lontane dalla lana? Alla svelta, per favore.",
		"Un rimedio per le tarme non ce l'avresti? Be', chiedere non costa.",
		"Contro le tarme: cedro o lavanda? Fa' con calma. Anzi, no.",
	},
	["cls.warlock.battle.w35.odd.006"] = {
		"Un tappo! Sotto la gamba del tavolo che balla ci va un tappo.",
		"Altro che carta piegata, sotto la gamba corta. Un sughero. E ci arrivo adesso.",
	},
	["cls.warlock.battle.w35.odd.007"] = {
		"Ah! Il traghettatore era la capra. Adesso l'ho capita.",
		"Un attimo. Ho appena capito una barzelletta.",
		"Ecco perché la vedova rideva! Scusa. Una storiella. Di' pure.",
	},
	["cls.warlock.battle.w35.odd.008"] = {
		"borbotta tre parole spaventose e una che somiglia parecchio a rape.",
		"muove le labbra su qualcosa che può essere un incantesimo o la lista della spesa.",
	},
	["cls.warlock.battle.w35.odd.009"] = {
		"Le pere. Nessuno ne ha mai colta una nel giorno giusto.",
		"La pera è un sasso, un sasso, un sasso, poi è poltiglia. Perché ci penso adesso?",
	},
	["cls.warlock.battle.w35.odd.010"] = {
		"si blocca, e si vede benissimo che gli è tornata in mente una commissione.",
		"si tasta una tasca, non ci trova conforto, e per un attimo ha lo sguardo perso.",
	},
	["cls.warlock.battle.w35.odd.011"] = {
		"E di là, chi spazza?",
		"Ma i demoni ce l'hanno, una scopa?",
		"Con tutta la cenere che c'è nel Nether, nei testi mai una paletta.",
	},
	["cls.warlock.battle.w35.odd.012"] = {
		"Prima una parola gentile. Prato. E adesso le altre.",
		"Comincio sempre con qualcosa di buono. Burro. Ecco fatto.",
		"Prato. Quella era per me. Il resto è per te.",
	},
	["cls.warlock.battle.w35.odd.013"] = {
		"Qui immagina una risata sinistra. La mia si è rotta.",
		"Ho fatto le prove di una risata sinistra. Te la risparmio.",
	},
	["cls.warlock.battle.w35.odd.014"] = {
		"Arti proibite, e ho saltato un'asola.",
		"In teoria faccio spavento. In pratica ho messo questa roba al contrario.",
	},
	["cls.warlock.battle.w35.odd.015"] = {
		"Tanto studio, e il primo pensiero è stato una parolaccia.",
		"Prima di tutto, una parolaccia. Almeno in una lingua morta.",
	},
	["cls.warlock.battle.w35.odd.016"] = {
		"si mette in una posa funesta, la tiene, e intanto disincrocia i piedi alla chetichella.",
		"alza le braccia come una figura da incisione proibita, poi le abbassa fin dove fa meno male.",
		"si solleva in punta di piedi per incutere timore. Ridiscende.",
	},
	["cls.warlock.battle.w35.odd.017"] = {
		"Per iscritto faccio molta più paura.",
		"Dovresti leggermi. Sulla carta sono un flagello.",
		"Sarebbe bastata una mia lettera.",
	},
	["cls.warlock.battle.w35.odd.018"] = {
		"Vietato morire. Gli appunti non sono presentabili.",
		"Se perdo, qualcuno leggerà le mie brutte copie. Già solo l'ortografia...",
		"Mi rifiuto di passare alla storia per gli scarabocchi a margine.",
	},
	["cls.warlock.battle.w35.offer.001"] = {
		"L'offerta scade quando finisco di parlare.",
		"Hai tempo finché dura questa parola. È una parola lunga.",
		"Vattene prima del punto.",
	},
	["cls.warlock.battle.w35.offer.002"] = {
		"Un'uscita, gratis. Chiude fra poco.",
		"Una via d'uscita c'è. Io però ho il vizio di chiudere tutto.",
	},
	["cls.warlock.battle.w35.offer.003"] = {
		"Vattene adesso e non mi devi niente. Non lo dico mai.",
		"Se te ne vai, tutto condonato. Da me è una parola rara.",
		"Ti faccio grazia. Ma in fretta, prima che mi senta parlare.",
	},
	["cls.warlock.battle.w35.offer.004"] = {
		"Lo chiedo tre volte. Con questa sono due.",
		"Terza richiesta: vattene.",
		"Una volta è cortesia, due è usanza, la terza vincola. Vattene.",
	},
	["cls.warlock.battle.w35.offer.005"] = {
		"Posso offrirti uno scontro breve, o uno brevissimo.",
		"Scegli: in fretta, o molto in fretta.",
		"Metà subito, metà mai. Di meglio non posso fare.",
	},
	["cls.warlock.battle.w35.offer.006"] = {
		"Mi basterebbe una scusa. Va bene anche un ringhio.",
		"Chiedi scusa, in una lingua qualsiasi. Poi la traduco con calma.",
	},
	["cls.warlock.battle.w35.offer.007"] = {
		"Chi tace acconsente. Nel mio mestiere, alla lettera.",
		"Di' qualcosa. Il silenzio, per me, vale una firma.",
		"Niente da dire? Segno un sì.",
	},
	["cls.warlock.battle.w35.offer.008"] = {
		"Due monete di rame su di me.",
		"Punterei su di te, se le quote non fossero così crudeli.",
		"Una moneta che te ne penti prima tu.",
	},
	["cls.warlock.battle.w35.offer.009"] = {
		"Scommetto che non indovini quale mano.",
		"Destra o sinistra? Chi sbaglia non paga supplementi.",
	},
	["cls.warlock.battle.w35.offer.010"] = {
		"Se vinci, raccontala pure come vuoi.",
		"Battimi, e l'ultima parola è tua. La tenevo da parte.",
	},
	["cls.warlock.battle.w35.offer.011"] = {
		"No. In tutte le lingue che so.",
		"Qualunque cosa tu voglia: no.",
		"Rifiuto. È la prima parola che il mestiere insegna.",
	},
	["cls.warlock.battle.w35.offer.012"] = {
		"In ginocchio no. Si rovina la stoffa.",
		"L'inchino lo decido io. Le ginocchia non sono in trattativa.",
	},
	["cls.warlock.battle.w35.offer.013"] = {
		"Tengo il conto. E arrotondo per eccesso.",
		"Gli importi me li ricordo. Fino all'ultimo rame.",
		"Un disturbo, con riporto. Sto sommando.",
	},
	["cls.warlock.battle.w35.offer.014"] = {
		"Il mana non me lo regala nessuno. Perché dovrei regalarlo io?",
		"Mi costi fatica. La rivoglio.",
	},
	["cls.warlock.battle.w35.offer.015"] = {
		"Si paga alla consegna. E la consegna è in arrivo.",
		"Prima consegno. Poi si salda.",
	},
	["cls.warlock.battle.w35.offer.016"] = {
		"Niente sconti. Non mi sembri clientela fissa.",
		"Qualcosa ti toglierei, ma una prossima volta non c'è.",
	},
	["cls.warlock.battle.w35.offer.017"] = {
		"Vuoi la verità? Io scapperei. So come lavoro.",
		"Al posto tuo, sarei già altrove.",
		"Un consiglio, e per una volta è gratis: vattene.",
	},
	["cls.warlock.battle.w35.offer.018"] = {
		"La prima offerta non si accetta mai. E quella era la prima.",
		"Chiedi sempre cosa succede se dici di sì. Ti servirà un'altra volta.",
	},
	["cls.warlock.battle.w35.offer.019"] = {
		"Niente per favore. Un per favore è uno spiraglio.",
		"Nessuna promessa. Neanche per scherzo.",
		"Non dire nulla che poi tocchi mantenere.",
	},
	["cls.warlock.battle.w35.offer.020"] = {
		"Un avvertimento. Quello lo devo a chiunque.",
		"Dirlo chiaro, una volta. Almeno sarà stato detto.",
		"Offrirgli la porta. E offrirla sul serio.",
	},
	["cls.warlock.battle.w35.offer.021"] = {
		"E se accetta? Per il sì non ho niente di pronto.",
		"Un piano per il no ce l'ho. Per il sì, mai avuto.",
	},
	["cls.warlock.battle.w35.offer.022"] = {
		"Preferirei discutere. È discutendo che vinco.",
		"Parole: a tirare altro non ho mai imparato.",
		"E convincerlo a parole? Ho discusso con di peggio.",
	},
	["cls.warlock.battle.w35.offer.023"] = {
		"alza una mano, come si ferma una visita davanti alla stanza di un malato.",
		"mostra il palmo al nemico: un momento, prego.",
	},
	["cls.warlock.battle.w35.offer.024"] = {
		"sorride solo con la bocca, come si sorride a una prima offerta.",
		"tira fuori un sorriso sottile, da trattativa.",
		"sorride. Non è un invito.",
	},
	["cls.warlock.battle.w35.offer.025"] = {
		"indica il nemico, poi un punto lontano, con una certa speranza.",
		"con due dita propone al nemico di andare altrove.",
		"fa un piccolo gesto, come per mandar via le galline.",
	},
	["cls.warlock.battle.w35.offer.026"] = {
		"dice addio al nemico, con un certo anticipo.",
		"augura buon viaggio al nemico, con un tono che lo esclude.",
	},
	["cls.warlock.battle.w35.offer.027"] = {
		"dice una cifra al nemico, ci riflette, la raddoppia.",
		"annuncia al nemico una somma, a voce alta, e non tratta.",
	},
	["cls.warlock.battle.w35.order.001"] = {
		"Prima la parola lunga, poi le corte. Se vuoi interrompere, aspetta la virgola.",
		"Comincia la parola lunga: è quella che ha più strada da fare.",
		"Parola lunga, parola corta, passo.",
	},
	["cls.warlock.battle.w35.order.002"] = {
		"Quale per prima? Quella che rimpiangerei di aver lasciato in fondo.",
		"Cominciare da quello che dimenticherei.",
	},
	["cls.warlock.battle.w35.order.003"] = {
		"Sei al secondo punto dell'elenco. Al primo c'è ritrovare l'elenco.",
		"Punto uno: tu. Punto due: tu, ma peggio.",
		"Tutto questo ha un ordine. E in mezzo ci sei tu.",
	},
	["cls.warlock.battle.w35.order.004"] = {
		"mette in fila cose che non si vedono: questa qui, quella là, il resto dietro.",
		"sposta di un posto qualcosa che non si vede.",
	},
	["cls.warlock.battle.w35.order.005"] = {
		"Protezione, passo, fuoco. In quest'ordine, o è solo baccano.",
		"Prima mi copro, poi faccio {g:il furbo|la furba}.",
		"La mia pelle prima di tutto. Ne ho una sola.",
	},
	["cls.warlock.battle.w35.order.006"] = {
		"Prima la maledizione, finché riesco a dirla con garbo.",
		"Prima maledico. Si legge meglio.",
	},
	["cls.warlock.battle.w35.order.007"] = {
		"In questa lingua il verbo sta in fondo. Resistere fino al verbo.",
		"Arrivare al verbo. Prima, è tutto rumore.",
		"Soggetto, oggetto, guai.",
	},
	["cls.warlock.battle.w35.order.008"] = {
		"lascia andare tre scintille da poco e ne tiene una più grossa nell'altra mano.",
		"sbriga per prime le cose piccole, come chi sgombra un banco.",
	},
	["cls.warlock.battle.w35.order.009"] = {
		"Comincio con una cosa lenta. Fai come se non fossi a casa tua.",
		"La parte lenta ha bisogno di me una volta sola. Poi le basti tu.",
		"Questa va per le lunghe. Spero che tu abbia da fare.",
	},
	["cls.warlock.battle.w35.order.010"] = {
		"Prima si mette su il brodo, poi si taglia il resto. Cucina peggiore, stessa regola.",
		"Sobbollire adesso, friggere dopo.",
	},
	["cls.warlock.battle.w35.order.011"] = {
		"Se mi metti fretta lavoro svelto, se mi lasci in pace lavoro piano. Scegli tu.",
		"So fare piano e so fare all'improvviso. Come preferisci che ti dia fastidio?",
		"Piano o all'improvviso? Tutti e due. Va bene.",
	},
	["cls.warlock.battle.w35.order.012"] = {
		"attacca qualcosa di lungo e sommesso, con la pazienza che ci vuole per infilare un ago minuscolo.",
		"comincia adagio, come chi ha molte candele da accendere.",
	},
	["cls.warlock.battle.w35.order.013"] = {
		"Il fuoco lavora a giornata. Chiamarlo solo quando c'è da fare.",
		"Al fuoco istruzioni brevi, e per tempo.",
		"Il fuoco lavora e non pensa. A pensare ci sto io.",
	},
	["cls.warlock.battle.w35.order.014"] = {
		"Il trucco svelto lo tengo per le emergenze. Vedi di non diventarlo.",
		"Quello svelto? Non te lo sei meritato.",
	},
	["cls.warlock.battle.w35.order.015"] = {
		"Basta la fiamma più piccola. Poi, semmai, quella dopo.",
		"Prima la chiave da poco. Di serrature pigre ce n'è tante.",
		"Cominciare dal piccolo. Le porte grandi si chiudono male.",
	},
	["cls.warlock.battle.w35.order.016"] = {
		"Di te posso permettermi un minuto, più o meno.",
		"Un minuto. In candele non vali di più.",
		"Hai già sforato la spesa.",
	},
	["cls.warlock.battle.w35.order.017"] = {
		"Vita in mana solo a pozzo asciutto. Asciutto, e non dico basso.",
		"Dalla mia salute niente prestiti, finché si può. Io presto malvolentieri.",
		"La salute lasciamola fuori. Per adesso.",
	},
	["cls.warlock.battle.w35.order.018"] = {
		"Versione semplice, per cominciare. Quella elegante si mangia il mana come un ospite.",
		"A te la versione semplice. L'altra è su richiesta.",
		"Niente fronzoli. I fronzoli costano.",
	},
	["cls.warlock.battle.w35.order.019"] = {
		"soppesa una mano vuota contro l'altra e si affida alla più leggera.",
		"comincia un gesto solenne, pare ricordarsi quanto costa, e ne fa uno piccolo.",
	},
	["cls.warlock.battle.w35.order.020"] = {
		"spegne tra due dita una fiammella: non serve, non si spreca.",
		"lascia spegnere una scintilla nel palmo, {g:contento|contenta} del risparmio.",
	},
	["cls.warlock.battle.w35.order.021"] = {
		"Spendere all'inizio, risparmiare in mezzo, tenersi in tasca la fine.",
		"Se basta metà, mandare metà.",
		"Qual è il minimo per cavarsela? Ecco, un filo di più.",
	},
	["cls.warlock.battle.w35.order.022"] = {
		"Se mi interrompi ricomincio. Da capo. E più forte.",
		"Durante la seconda parte, niente colpi di tosse.",
		"Le domande alla fine.",
	},
	["cls.warlock.battle.w35.order.023"] = {
		"Mettiamo che mi interrompa: qualcosa di più corto. E se interrompe anche quello? Gambe.",
		"Se un lavoro si spezza, non aggiustarlo. Cominciarne uno più piccolo.",
		"Si è rotto? Lasciare lì i cocci.",
	},
	["cls.warlock.battle.w35.order.024"] = {
		"si ferma a metà parola, tiene il segno con un dito, e riprende.",
		"perde una sillaba, fa spallucce, e copre il buco con una più forte.",
	},
	["cls.warlock.battle.w35.order.025"] = {
		"Mai colpirmi a metà parola. Quella, poi, da qualche parte deve andare.",
		"Non urtarmi il gomito. Questa parte schizza dappertutto.",
	},
	["cls.warlock.battle.w35.order.026"] = {
		"parla sopra il rumore, come un impiegato vicino all'ora di chiusura.",
		"chiede silenzio, non lo ottiene, comincia.",
	},
	["cls.warlock.battle.w35.order.027"] = {
		"Lasciare uno spazio nella frase per quello che andrà storto.",
		"Le interruzioni verranno. Aggiungere un posto a tavola.",
	},
	["cls.warlock.battle.w35.order.028"] = {
		"C'è una cosa che non userò. Chiedimela più tardi.",
		"Ho un'ultima risorsa. Non sopporta che la si chiami presto.",
		"Qualcosa resta sullo scaffale. Ringrazia.",
	},
	["cls.warlock.battle.w35.order.029"] = {
		"Un cassetto resta chiuso, per quanto sbatta.",
		"Mai svuotare la dispensa nel primo minuto.",
		"Tenere da parte qualcosa. Va bene tutto.",
	},
	["cls.warlock.battle.w35.order.030"] = {
		"chiude una mano sul nulla e la tiene chiusa: lavora solo con l'altra.",
		"comincia con due dita. Le altre aspettano.",
	},
	["cls.warlock.battle.w35.order.031"] = {
		"Il risucchio serve quando a corto ci sono io.",
		"Il risucchio per ultimo. Aprire così è ingordigia.",
	},
	["cls.warlock.battle.w35.order.032"] = {
		"Il peggio non te lo mostro: poi tocca a me rimettere in ordine.",
		"A te la versione per gli ospiti.",
		"Il resto rimane sotto chiave. A vederlo, mi daresti ragione.",
	},
	["cls.warlock.battle.w35.order.033"] = {
		"Quale incantesimo mi tira di più? Quello aspetta.",
		"Quello che voglio di più resta dov'è.",
	},
	["cls.warlock.battle.w35.order.034"] = {
		"Adesso la parola lunga, o mai più. A metà non trova posto.",
		"Per quella lunga servono quattro passi di pace. Ci sono?",
		"C'è tempo per quella lunga?",
	},
	["cls.warlock.battle.w35.order.035"] = {
		"Quello che mi serve ha nove sillabe. Goditi le prime otto.",
		"Nove sillabe. Ti seccherà solo l'ultima.",
	},
	["cls.warlock.battle.w35.order.036"] = {
		"allunga la prima sillaba, valuta, e sbriga le altre.",
		"tiene un gesto due passi oltre il comodo, poi lo chiude di scatto.",
	},
	["cls.warlock.battle.w35.order.037"] = {
		"Potresti aspettare, diciamo, mezza frase?",
		"Solo fino al punto, se non è troppo disturbo.",
		"Mezza frase. Non chiedo altro.",
	},
	["cls.warlock.battle.w35.order.038"] = {
		"prova tutto il gesto in piccolo, dentro la manica, prima di farlo in grande.",
		"fa una prova a vuoto, poi fa sul serio.",
	},
	["cls.warlock.battle.w35.order.039"] = {
		"aspetta, con le mani pronte e nessuna delle due che si muove.",
		"lascia passare il primo istante e si prende il secondo.",
		"aspetta. Poi non più.",
	},
	["cls.warlock.battle.w35.order.040"] = {
		"Lascia perdere quello che stavo per fare. Tanto non dovevi saperlo.",
		"Piano nuovo. Come il vecchio, ma più sgarbato.",
	},
	["cls.warlock.battle.w35.order.041"] = {
		"lascia un gesto a metà e ne prende uno più aspro.",
		"cancella tutto con un gesto e ricomincia.",
	},
	["cls.warlock.battle.w35.order.042"] = {
		"sfoglia in anticipo un piano che non esiste, e salta un capitolo.",
		"esita tra due gesti e ne fa un terzo.",
		"cambia idea, e le sopracciglia lo sanno per prime.",
	},
	["cls.warlock.battle.w35.order.043"] = {
		"Mi riservo il diritto di fare modifiche.",
		"Prima modifica: tutto quello che avevo deciso fin qui era una bozza.",
		"Quella era soltanto la bozza.",
	},
	["cls.warlock.battle.w35.order.044"] = {
		"Un piano è come un demone educato: dice di sì a tutto e non intende mantenere niente.",
		"Questo piano ha detto di sì troppo in fretta.",
	},
	["cls.warlock.battle.w35.order.045"] = {
		"con la bocca dice una cosa, con la mano libera ne fa un'altra, e le due non si disturbano.",
		"muove le mani a velocità diverse, come due impiegati che non si parlano.",
	},
	["cls.warlock.battle.w35.order.046"] = {
		"La sinistra mantiene la promessa vecchia, la destra fa quella nuova. Non confonderle.",
		"Due lavori aperti. Non sbavarne nessuno.",
	},
	["cls.warlock.battle.w35.order.047"] = {
		"So camminare e rovinarti l'umore nello stesso momento. Guarda.",
		"Cammino, parlo, do fuoco alle cose. Quale vuoi che smetta?",
	},
	["cls.warlock.battle.w35.order.048"] = {
		"Mentre una cosa lavora, fare l'altra. Mai fermarsi ad ammirare.",
		"Una mano ferma? Darle un compito.",
		"Niente ammirazione. Il prossimo.",
	},
	["cls.warlock.battle.w35.order.049"] = {
		"Un occhio a te, l'altro alla grammatica.",
		"Scusa l'aria assente: mi occupo di te e di una traduzione.",
	},
	["cls.warlock.battle.w35.order.050"] = {
		"tiene una nota bassa mentre le mani badano ad altro.",
		"batte il tempo col piede e pretende che le mani gli stiano dietro.",
	},
	["cls.warlock.battle.w35.order.051"] = {
		"Scegliere dove fermarsi prima di partire. Se no, non mi fermo più.",
		"Dove finisce, questa cosa? Tirare la riga adesso, e restarci dietro.",
		"Il basta ha una misura. Fissarla adesso.",
	},
	["cls.warlock.battle.w35.order.052"] = {
		"Di' basta e mi fermo. Dico davvero: è nei termini.",
		"Puoi finirla tu. Non serve aver studiato.",
	},
	["cls.warlock.battle.w35.order.053"] = {
		"Il mestiere dirà: un'altra. La risposta è no. Provarla adesso.",
		"Dopo l'ultima, nessun'altra. Nemmeno piccola.",
	},
	["cls.warlock.battle.w35.order.054"] = {
		"si dice qualcosa di breve, prima di cominciare, col tono di chi mette un limite.",
		"preme i palmi sul nulla, come per fissare l'altezza di un coperchio.",
	},
	["cls.warlock.battle.w35.order.055"] = {
		"Io smetto quando smetti tu. L'accordo è tutto qui.",
		"Smetti prima tu. Io copio.",
	},
	["cls.warlock.battle.w35.order.056"] = {
		"Maniche, posizione, dita e... sì, va bene, arrivo.",
		"Cerchio, candele, gesso... niente di tutto questo. Bene.",
		"Punto uno. Oh, lasciamo stare.",
	},
	["cls.warlock.battle.w35.order.057"] = {
		"Mani pulite, orlo libero, parola pronta, parola... quale parola?",
		"È tutto pronto, tranne la cosa in sé.",
	},
	["cls.warlock.battle.w35.order.058"] = {
		"mormora un elenco, arriva al terzo punto e salta all'ultimo.",
		"spunta due voci da un elenco invisibile e congeda le altre con un gesto.",
	},
	["cls.warlock.battle.w35.order.059"] = {
		"Sette cose da controllare prima di ogni lavoro. Me ne toccano due.",
		"Due controlli invece di sette. Sceglierli bene.",
		"Sì, ma quali due?",
	},
	["cls.warlock.battle.w35.order.060"] = {
		"Avevo un elenco di controlli. Ci stai sopra, più o meno.",
		"Dov'ero? Al quattro. No, al tre. Il fuoco.",
	},
	["cls.warlock.battle.w35.order.061"] = {
		"Il piano: vinco io. I dettagli sono ancora in copiatura.",
		"Primo, sopravvivere. Secondo, fingere stupore.",
		"Il mio piano sei tu che caschi.",
	},
	["cls.warlock.battle.w35.order.062"] = {
		"La mia strategia sta su un'unghia. Per metà dice: correre.",
		"Ho mezza strategia. La metà senza i verbi.",
	},
	["cls.warlock.battle.w35.order.063"] = {
		"Prima do fuoco a qualcosa. Poi cerco un motivo.",
		"La risposta è il fuoco. C'è un'appendice: altro fuoco.",
		"Prima il fuoco, poi il cervello. Di solito è il contrario.",
	},
	["cls.warlock.battle.w35.order.064"] = {
		"Nella versione che ho provato io, a questo punto chiedi scusa.",
		"Qui ti arrendi. C'è scritto.",
	},
	["cls.warlock.battle.w35.order.065"] = {
		"spiega il piano alla propria mano sinistra, che non pare convinta.",
		"approva un piano che nessun altro ha sentito, e a un certo punto fa una smorfia.",
	},
	["cls.warlock.battle.w35.order.066"] = {
		"Tre piani: uno buono, uno svelto, uno che richiede una capra.",
		"Il piano prevede una capra. Farò senza.",
		"Niente capra. Secondo piano.",
	},
	["cls.warlock.battle.w35.snag.001"] = {
		"Mi ha fatto più sgambetti il mio orlo di qualunque nemico.",
		"L'orlo sta dalla sua parte. Lo sospettavo.",
		"Due nemici: quello, e il mio orlo.",
	},
	["cls.warlock.battle.w35.snag.002"] = {
		"arretra, si ritrova l'orlo sotto il piede e resta lì, come per scelta.",
		"libera l'orlo calpestato con uno strattone e una faccia molto calma.",
	},
	["cls.warlock.battle.w35.snag.003"] = {
		"È stato l'orlo. Tu non c'entri.",
		"Non vantarti: ha fatto tutto l'orlo.",
		"Un punto all'orlo. A te, zero.",
	},
	["cls.warlock.battle.w35.snag.004"] = {
		"Chi ha cucito questa roba pensava che camminassi solo in avanti.",
		"Un taglio da scrittoio. E io che vado all'indietro.",
	},
	["cls.warlock.battle.w35.snag.005"] = {
		"raccoglie la stoffa al ginocchio, come chi salta un fosso coi panni della festa.",
		"tira su l'orlo di due dita, e di colpo fa sul serio.",
	},
	["cls.warlock.battle.w35.snag.006"] = {
		"Quella vocale era lunga, e andava breve. Che cosa ho appena chiesto?",
		"Vocale sbagliata. L'avrà sentita qualcuno?",
		"Breve, era breve! E adesso si aspetta.",
	},
	["cls.warlock.battle.w35.snag.007"] = {
		"Non badare all'ultima parola: c'entra una capra.",
		"Mi è uscita una ricetta. Un momento.",
		"Quella sillaba non l'hai sentita.",
	},
	["cls.warlock.battle.w35.snag.008"] = {
		"inciampa su una sillaba e guarda storto il punto dov'era.",
		"ripete la stessa parola tre volte, ogni volta con un'antipatia diversa.",
		"tronca una parola sbagliata prima che faccia danni.",
	},
	["cls.warlock.battle.w35.snag.009"] = {
		"In questa lingua non chiacchiera nessuno, e a me tocca farlo con quello davanti.",
		"Una lingua morta, e sceglie proprio adesso per fare i capricci.",
		"A chi servono sei consonanti di fila?",
	},
	["cls.warlock.battle.w35.snag.010"] = {
		"Quando non mi mettono fretta lo pronuncio meglio.",
		"Di solito ho un accento migliore.",
		"Prova a dirlo tu.",
	},
	["cls.warlock.battle.w35.snag.011"] = {
		"si rimbocca una manica, e quella riscende. Succede due volte.",
		"perde una mano dentro la manica e manda l'altra a cercarla.",
	},
	["cls.warlock.battle.w35.snag.012"] = {
		"Un attimo. La mano dev'essere qui dentro.",
		"La manica si è mangiata la mano. Porta pazienza.",
	},
	["cls.warlock.battle.w35.snag.013"] = {
		"Le maniche larghe stanno bene nei ritratti. Nessuno va alla carica di un ritratto.",
		"Chi ha deciso che alla magia serve tanta manica?",
		"Troppa manica. Decisamente troppa.",
	},
	["cls.warlock.battle.w35.snag.014"] = {
		"trova un filo che pende dal polsino e, contro ogni logica, si occupa prima di quello.",
		"stacca un filo pendente, cerca una tasca dove metterlo, e rinuncia.",
	},
	["cls.warlock.battle.w35.snag.015"] = {
		"Non passare di lì: era la polvere buona.",
		"Lascia stare quella roba caduta. È mia, e non fa bene.",
	},
	["cls.warlock.battle.w35.snag.016"] = {
		"È volato via un pizzico di qualcosa. A che serviva? Non adesso, spero.",
		"È caduto qualcosa. Fa' che sia pepe.",
	},
	["cls.warlock.battle.w35.snag.017"] = {
		"fa cadere una cosa piccola, la segue con gli occhi e la dà per persa.",
		"tasta una tasca, poi quella accanto, poi la prima, con interesse crescente.",
		"blocca col ginocchio un sacchetto che cade e, per il momento, lo lascia lì.",
	},
	["cls.warlock.battle.w35.snag.018"] = {
		"Tasca sbagliata: è spago. Perché ho tanto spago?",
		"Spago, cera, dell'altro spago. Niente che morda.",
	},
	["cls.warlock.battle.w35.snag.019"] = {
		"Se laggiù trovi un mozzicone di gesso, è mio.",
		"Attenzione al gesso. Lo rivoglio intero.",
		"Gesso a terra. Si prosegue.",
	},
	["cls.warlock.battle.w35.snag.020"] = {
		"ricaccia indietro il cappuccio, sceso sugli occhi nel momento peggiore.",
		"scosta dal viso una piega di stoffa che continua a tornare in visita.",
		"sbircia da sotto il cappuccio con parecchia dignità.",
	},
	["cls.warlock.battle.w35.snag.021"] = {
		"Il cappuccio serve a creare mistero. Funziona: non vedo niente.",
		"Vedo mezzo nemico. L'altra metà la do per buona.",
	},
	["cls.warlock.battle.w35.snag.022"] = {
		"Aspetta, non ti vedo. Di' qualcosa.",
		"Ma dove ti nascondi? Ah. Il cappuccio.",
	},
	["cls.warlock.battle.w35.snag.023"] = {
		"Cappuccio su, faccio la mia figura. Cappuccio giù, vedo il nemico. Scegli.",
		"Giù il cappuccio. Il mistero può aspettare.",
	},
	["cls.warlock.battle.w35.snag.024"] = {
		"Anulare, attento. Per il segno dovete esserci tutti e cinque.",
		"Quattro dita obbediscono. Il quinto ci sta riflettendo.",
		"Piegati, tu. Piegati.",
	},
	["cls.warlock.battle.w35.snag.025"] = {
		"scuote una mano rattrappita, come per scrollarne via l'acqua.",
		"raddrizza un dito testardo con l'aiuto dell'altra mano.",
		"fa scrocchiare una nocca e la guarda male, come se avesse parlato fuori turno.",
	},
	["cls.warlock.battle.w35.snag.026"] = {
		"Troppe copiature: la mano si è chiusa su una penna che non c'è.",
		"Il crampo dello scrivano. Bel modo di cominciare.",
	},
	["cls.warlock.battle.w35.snag.027"] = {
		"Scusa il gesto: è un crampo.",
		"Quel segno era un crampo. Il prossimo è voluto.",
	},
	["cls.warlock.battle.w35.snag.028"] = {
		"Dov'ero? Dopo la seconda svolta, prima del pezzo che morde.",
		"Ho perso la riga. Torna all'ultima parola di cui ti fidi.",
		"Terza riga. O era la quarta?",
	},
	["cls.warlock.battle.w35.snag.029"] = {
		"Mi hai fatto perdere il segno, ed è un guaio anche per te.",
		"Silenzio, prego. Ero a metà di una frase.",
		"Ecco, mi tocca ricominciare.",
	},
	["cls.warlock.battle.w35.snag.030"] = {
		"ripassa le parole a fior di labbra, le perde e torna a prenderle.",
		"si ferma a metà frase e fissa il vuoto, a caccia del resto.",
		"riprende la formula da capo, più in fretta e con un certo risentimento.",
	},
	["cls.warlock.battle.w35.snag.031"] = {
		"Una frase a metà è la più pericolosa. Finiscila, qualunque cosa dica.",
		"Una di queste non si lascia mai in sospeso. Mai.",
		"Arriva al punto fermo. In fretta.",
	},
	["cls.warlock.battle.w35.snag.032"] = {
		"La fortuna non regala niente: in un cassetto resta sempre la ricevuta.",
		"Se la fortuna aiuta, dopo guarda cosa c'era attaccato.",
	},
	["cls.warlock.battle.w35.snag.033"] = {
		"La fortuna non la uso. So chi la presta.",
		"Niente fortuna, grazie. A quel tasso, mai.",
		"Tieniti la tua fortuna. La mia ha clausole.",
	},
	["cls.warlock.battle.w35.snag.034"] = {
		"Fa' che inciampi spesso. Non chiedo grandi cose. Solo che inciampi.",
		"Lentezza, per favore. O goffaggine. Mi accontento.",
	},
	["cls.warlock.battle.w35.snag.035"] = {
		"incrocia due dita, ricorda cos'altro vuol dire quel segno e le scioglie in fretta.",
		"accenna uno scongiuro, a metà lo riconosce per tutt'altro e ritira la mano.",
	},
	["cls.warlock.battle.w35.snag.036"] = {
		"Ti augurerei buona fortuna, ma c'è il rischio che qualcosa mi esaudisca.",
		"Niente auguri. Non si sa mai chi sta a sentire.",
	},
	["cls.warlock.battle.w35.snag.037"] = {
		"Il piano aveva quattro parti. Tengo l'ultima, quella in cui vinco.",
		"Il piano è saltato. Salva il finale.",
		"Salta all'ultima pagina. Quella mi piace.",
	},
	["cls.warlock.battle.w35.snag.038"] = {
		"Sto improvvisando. Fossi in te mi preoccuperei.",
		"Il prossimo pezzo non sta in nessun libro.",
		"Tieni quella posa. È per una ricerca.",
	},
	["cls.warlock.battle.w35.snag.039"] = {
		"È improvvisando che le cantine perdono il soffitto. In piccolo, allora.",
		"Improvvisa, ma in piccolo. I guai piccoli si spazzano.",
	},
	["cls.warlock.battle.w35.snag.040"] = {
		"comincia un gesto, lo trasforma in un secondo e chiude con un terzo che nessuno aveva ordinato.",
		"unisce due mezzi segni diversi e aspetta il risultato con una certa curiosità.",
	},
	["cls.warlock.battle.w35.snag.041"] = {
		"Che farebbe qualcuno di più furbo? Non sarebbe qui. Bell'aiuto.",
		"E i libri che consigliano? Di non farlo. Consigliano sempre quello.",
	},
	["cls.warlock.battle.w35.snag.042"] = {
		"Sai che in quest'ordine non l'ho mai provato?",
		"Vediamo che succede a dirlo a rovescio.",
		"Magari funziona. Resta lì un momento.",
	},
	["cls.warlock.battle.w35.snag.043"] = {
		"Posso anche picchiarti e basta.",
		"Se mancano le parole ho un braccio. Non un granché, come braccio.",
		"Fine della grammatica. Giù la testa.",
	},
	["cls.warlock.battle.w35.snag.044"] = {
		"Che cos'ho in mano? Qualcosa di solido. Bene: da adesso è un'arma.",
		"La parte pesante verso fuori. Il resto è teoria.",
		"È duro? Allora mena.",
	},
	["cls.warlock.battle.w35.snag.045"] = {
		"cambia presa: da quella per le lezioni a quella per battere i tappeti.",
		"soppesa ciò che ha in mano con interesse puramente accademico.",
	},
	["cls.warlock.battle.w35.snag.046"] = {
		"Menar colpi non è da me. Perdere nemmeno. Mena.",
		"Dar botte è poco elegante. Però si fa presto.",
	},
	["cls.warlock.battle.w35.snag.047"] = {
		"Tu non hai visto niente. Preferirei restasse così.",
		"Quell'inciampo era rituale.",
		"Antico passo d'apertura. Lo conoscono in pochi.",
	},
	["cls.warlock.battle.w35.snag.048"] = {
		"Avevo pronta una frase crudele. Sparita. C'entrava una donnola.",
		"Niente minacce. La voce mi esce un tono troppo alta.",
	},
	["cls.warlock.battle.w35.snag.049"] = {
		"si raddrizza, allarga le spalle e, nel farlo, perde un bottone.",
		"recupera il contegno un pezzo per volta, cominciando dal colletto.",
	},
	["cls.warlock.battle.w35.snag.050"] = {
		"Con quelli come me si spaventano i bambini. Degli inciampi non parla nessuno.",
		"Le storie di paura tacciono sempre gli inciampi.",
	},
	["cls.warlock.battle.w35.snag.051"] = {
		"Volevo un'aria solenne e terribile. Me l'hanno rovinata.",
		"Dammi un attimo per l'aria sinistra.",
		"Avevo in mente un ingresso migliore.",
	},
	["cls.warlock.battle.w35.snag.052"] = {
		"guarda il laccio che striscia e, invece di annodarlo, lo infila nello stivale.",
		"pesta due volte un laccio sciolto, per insegnargli l'educazione.",
	},
	["cls.warlock.battle.w35.snag.053"] = {
		"spegne con due dita una scintilla rimasta sul proprio colletto.",
		"prende a manate un focherello che sulla spalla non era previsto.",
	},
	["cls.warlock.battle.w35.snag.054"] = {
		"starnutisce a metà di una parola di potere, e aspetta di scoprire l'effetto.",
		"ha un singhiozzo su una sillaba proibita, e controlla di avere ancora tutti e due i piedi.",
	},
	["cls.warlock.battle.w35.snag.055"] = {
		"assume una posa solenne, e a metà vacilla.",
		"punta il dito sul nemico, si accorge che è la mano sbagliata e cambia mano.",
	},
	["cls.warlock.battle.w35.snag.056"] = {
		"si impiglia il polsino nella cintura, e vince prima quella battaglia.",
		"scioglie con una mano sola i lacci annodati in vita, senza abbassare gli occhi.",
	},
	["cls.warlock.battle.w35.snag.057"] = {
		"Un prurito tra le scapole, dove nessun incantesimo arriva.",
		"Che prurito. Esisterà una formula, e di certo ci sarà sotto qualcosa.",
	},
	["cls.warlock.battle.w35.space.001"] = {
		"Resta più o meno lì. Discuto meglio da un capo all'altro della stanza.",
		"Dieci passi è cordialità. Nove è già una lite.",
		"Più in là. No, molto più in là.",
	},
	["cls.warlock.battle.w35.space.002"] = {
		"Cosa riesco a fare prima che la distanza si chiuda? Due cose. Una, a essere onesti.",
		"La distanza è tempo. Il resto me lo invento.",
	},
	["cls.warlock.battle.w35.space.003"] = {
		"arretra a passi corti e uguali, come chi srotola un filo.",
		"cammina all'indietro con la calma di chi misura della stoffa.",
	},
	["cls.warlock.battle.w35.space.004"] = {
		"Se ti avvicini troppo, ti spavento fino alla distanza giusta.",
		"Ancora un passo e comincio a fare paura.",
	},
	["cls.warlock.battle.w35.space.005"] = {
		"La stoffa vuole spazio come il pesce vuole acqua. Trovarne.",
		"Cercasi un po' di vuoto, proprio qui davanti.",
		"Spazio. Fare spazio.",
	},
	["cls.warlock.battle.w35.space.006"] = {
		"Un braccio tutt'intorno a me è proprietà privata. Sai leggere?",
		"Da questa parte della manica non ci sta nessuno.",
		"Occhio alla riga. Sì, quella che non vedi.",
	},
	["cls.warlock.battle.w35.space.007"] = {
		"tende un palmo aperto e si tiene stretto lo spazio che c'è dietro.",
		"ci mette in mezzo una manica intera.",
	},
	["cls.warlock.battle.w35.space.008"] = {
		"arretra finché non c'è posto per tutte e due le maniche, e solo allora comincia.",
		"indietreggia di sbieco, l'orlo in una mano e le labbra già al lavoro.",
		"fa spazio, poi rumore.",
	},
	["cls.warlock.battle.w35.space.009"] = {
		"Mettersi dove uno sbaglio abbia posto per cadere.",
		"Dove andrà a finire il peggio? Ecco, lì no.",
		"Di fianco, mai sotto.",
	},
	["cls.warlock.battle.w35.space.010"] = {
		"gira una volta sul posto, tacco e punta, e chiude un cerchio che nessun altro vede.",
		"cammina come intorno alla vernice fresca.",
	},
	["cls.warlock.battle.w35.space.011"] = {
		"Mi metto qui. Se qui va male, mi metto là.",
		"No, questo punto. Quell'altro era troppo accogliente.",
		"Qui. No. Qui.",
	},
	["cls.warlock.battle.w35.space.012"] = {
		"Per il cerchio non c'è tempo. Stare come se ci fosse.",
		"Senza cerchio, ogni lato è il davanti.",
		"Niente gesso. Allora piedi.",
	},
	["cls.warlock.battle.w35.space.013"] = {
		"misura due passi di lato, con grande serietà, e lì resta.",
		"prova un punto, poi quello accanto, come un ospite che sceglie la sedia.",
	},
	["cls.warlock.battle.w35.space.014"] = {
		"A te il posto da eroe. Io prendo quello ragionevole.",
		"Per me la parte noiosa, grazie.",
	},
	["cls.warlock.battle.w35.space.015"] = {
		"Prima l'uscita, poi l'entrata. Un contratto serio le ha tutte e due.",
		"Dov'è la clausola che mi lascia andare via?",
	},
	["cls.warlock.battle.w35.space.016"] = {
		"Quando mi annoio me ne vado a metà. Non offenderti.",
		"Può darsi che esca un attimo. Lascerei qualcosa sul fuoco.",
		"Se mi allontano, continua pure senza di me.",
	},
	["cls.warlock.battle.w35.space.017"] = {
		"cerca una via d'uscita prima di guardare il nemico, come chi legge per prima l'ultima pagina.",
		"sceglie da che parte andarsene, la segna col tallone, e torna al lavoro.",
	},
	["cls.warlock.battle.w35.space.018"] = {
		"Se si mette male, faccio scappare l'altro. Se non scappa, scappo io.",
		"Qualcuno correrà. Preferibilmente non io.",
	},
	["cls.warlock.battle.w35.space.019"] = {
		"Alla ritirata ci vuole un segnale. Il terzo intoppo, per dire. Poi via, senza discutere.",
		"Tre intoppi e me ne vado. Impegno preso.",
		"Al terzo, fuori.",
	},
	["cls.warlock.battle.w35.space.020"] = {
		"Se comincio con gli inchini, è andato tutto storto e me ne sto andando.",
		"Se esagero con la cortesia, sto uscendo.",
	},
	["cls.warlock.battle.w35.space.021"] = {
		"E ai bordi? Quello che sta in mezzo è lì apposta per farsi guardare.",
		"Controllare i margini. La verità sta sempre nei margini.",
		"Prima gli angoli. Poi tu.",
	},
	["cls.warlock.battle.w35.space.022"] = {
		"Sei tutto qui? Lo chiedo sempre.",
		"Nessun altro? Mi piacciono i conti completi.",
		"C'è qualcun altro, da dove vieni? Parla.",
	},
	["cls.warlock.battle.w35.space.023"] = {
		"fa correre lo sguardo lungo i bordi, come si cerca un buco in una riga di gesso.",
		"guarda a sinistra, guarda a destra, e il nemico se lo tiene per ultimo.",
	},
	["cls.warlock.battle.w35.space.024"] = {
		"Ogni due parole, alzare gli occhi. Chi legge a testa bassa finisce male.",
		"Via gli occhi dalle parole. Non scappano.",
	},
	["cls.warlock.battle.w35.space.025"] = {
		"Guardo oltre te. Non prendertela, è la procedura.",
		"Non guardo soltanto te. Deformazione del mestiere.",
	},
	["cls.warlock.battle.w35.spark.001"] = {
		"fa una smorfia per un sapore che nessuno {g:gli|le} ha offerto.",
		"si passa la lingua sui denti e storce la bocca: ferro.",
		"sputa di lato, e lo sputo sfrigola.",
	},
	["cls.warlock.battle.w35.spark.002"] = {
		"Sa di chiave di casa. È il sapore giusto.",
		"Come leccare un cardine. Fin qui tutto bene.",
		"Prima la cenere, poi il ferro. Se arriva prima il ferro, fermarsi.",
	},
	["cls.warlock.battle.w35.spark.003"] = {
		"Ha un sapore orrendo, e lo faccio per te.",
		"Ogni volta questo gusto di cucchiaio bruciato. E mai un grazie.",
	},
	["cls.warlock.battle.w35.spark.004"] = {
		"si pulisce la bocca, e la mano resta sporca di fuliggine.",
		"parla, e con l'ultima parola esce un filo di fumo.",
	},
	["cls.warlock.battle.w35.spark.005"] = {
		"parla, e ogni suono lì attorno si affloscia come un tamburo bagnato.",
		"dice una parola, e l'eco arriva per prima.",
		"alza una mano, e il rumore si fa ovattato.",
	},
	["cls.warlock.battle.w35.spark.006"] = {
		"L'eco è tornata prima che finissi. Ha fretta.",
		"La mia ultima parola l'ho sentita prima di dirla. Dirla lo stesso.",
		"Un'eco in anticipo. Non risponderle.",
	},
	["cls.warlock.battle.w35.spark.007"] = {
		"Senti come suona tutto piatto? È opera mia.",
		"Fai rumore, su. Senti com'è piccolo, quando esce?",
	},
	["cls.warlock.battle.w35.spark.008"] = {
		"borbotta, e la sua stessa voce {g:lo|la} precede di mezza parola.",
		"schiocca due dita, e non si sente niente.",
		"parla senza suono, poi il suono arriva tutto insieme.",
	},
	["cls.warlock.battle.w35.spark.009"] = {
		"Mi si sono tappate le orecchie. Sta premendo sull'aria.",
		"Orecchie che dolgono. Deglutire, e non perdere il conto.",
	},
	["cls.warlock.battle.w35.spark.010"] = {
		"batte le mani, e lo schiocco arriva in ritardo.",
		"batte un tacco, e il tonfo viene da un'altra parte.",
	},
	["cls.warlock.battle.w35.spark.011"] = {
		"sta in mezzo a un leggero tintinnio di fibbie e bottoni, tutti suoi.",
		"tende una mano, e le cose piccole lì vicino si agitano.",
		"ferma col pollice una fibbia che balla.",
	},
	["cls.warlock.battle.w35.spark.012"] = {
		"I bottoni vogliono andarsene. Quasi pronto.",
		"È saltato un bottone. Ci penso dopo.",
	},
	["cls.warlock.battle.w35.spark.013"] = {
		"Se ti ballano le fibbie, è colpa mia.",
		"Tieniti strette le cose piccole.",
	},
	["cls.warlock.battle.w35.spark.014"] = {
		"unisce due dita e le separa, e resta l'odore di una candela appena spenta.",
		"si lascia dietro un odore di stoppino spento.",
		"si annusa le mani, e le allontana un poco.",
	},
	["cls.warlock.battle.w35.spark.015"] = {
		"Candela spenta. Eccolo. L'odore arriva sempre prima, mai dopo.",
		"Cera calda e pietra bagnata. In casa c'è qualcuno.",
	},
	["cls.warlock.battle.w35.spark.016"] = {
		"Senti quest'odore di candela spenta? È la parte educata.",
		"Quest'odore? È quello che sto per fare.",
	},
	["cls.warlock.battle.w35.spark.017"] = {
		"solleva una mano vuota come si solleva un'incudine.",
		"mette la spalla sotto qualcosa che non si vede, e spinge.",
		"abbassa le braccia un dito per volta, sotto un carico tutto suo.",
	},
	["cls.warlock.battle.w35.spark.018"] = {
		"Pesa più dell'altra volta. O sono io che peso meno.",
		"Si solleva con le parole, non con la schiena.",
		"Pesa quanto un gatto bagnato, ed è altrettanto felice di stare in braccio.",
	},
	["cls.warlock.battle.w35.spark.019"] = {
		"Comincia a pesare. Dovrò posarla addosso a qualcuno.",
		"Tieni, reggimi questa.",
		"Pesa. Dove te la metto?",
	},
	["cls.warlock.battle.w35.spark.020"] = {
		"punta i tacchi e si tira indietro, contro una forza che nessun altro sente.",
		"tiene in equilibrio qualcosa tra i palmi, con la cura dovuta a una pentola colma.",
	},
	["cls.warlock.battle.w35.spark.021"] = {
		"Non farla cadere. Non farla cadere. Lanciarla non conta.",
		"Due mani. Per questa, sempre due mani.",
	},
	["cls.warlock.battle.w35.spark.022"] = {
		"Se ne va il caldo dai piedi. Pagano sempre per primi.",
		"Vuole calore. Prenda i piedi, tanto non li sto usando.",
	},
	["cls.warlock.battle.w35.spark.023"] = {
		"Quella parola mi è costata la fine di un pensiero. Che cosa stavo per...",
		"Manca già qualcosa. Un colore, direi.",
		"Avevo in mente un motivetto. Sparito. Ecco che cosa si è presa.",
	},
	["cls.warlock.battle.w35.spark.024"] = {
		"ondeggia appena, come chi si è alzato troppo in fretta, e prosegue.",
		"per la durata di una parola dimostra molta più età.",
		"si preme la fronte, e finisce la frase lo stesso.",
	},
	["cls.warlock.battle.w35.spark.025"] = {
		"Un cucchiaio della mia vita, per addensare. Raso, non colmo.",
		"Il brodo è lungo. Ci metto un po' di me.",
	},
	["cls.warlock.battle.w35.spark.026"] = {
		"Mi toglie più di quanto credi. Non farmela sprecare.",
		"Dopo avrò un'ora di stanchezza addosso. Consideralo un omaggio.",
		"A me costa. Vediamo di sbrigarci.",
	},
	["cls.warlock.battle.w35.spark.027"] = {
		"blocca le ginocchia che tremano, e la parola dopo la dice più forte.",
		"perde la voce su una frase breve, come altri su un'arringa.",
	},
	["cls.warlock.battle.w35.spark.028"] = {
		"Tira da dietro le costole. Concedere un po' di gioco, mai la corda intera.",
		"Uno strappo dietro le costole. Ecco il conto.",
	},
	["cls.warlock.battle.w35.spark.029"] = {
		"si ferma a metà parola: qualcosa ha afferrato l'altro capo.",
		"aspetta con la mano tesa, e poi, si vede, non aspetta più.",
		"fa un sorriso sottile: l'aria ha appena detto di sì.",
	},
	["cls.warlock.battle.w35.spark.030"] = {
		"Ecco. Ha fatto presa.",
		"Come un pesce alla lenza, solo che la lenza sono io.",
		"Una pausa. Una pausa più lunga. E sì, ascolta.",
	},
	["cls.warlock.battle.w35.spark.031"] = {
		"Ha risposto. Era l'ultimo momento tranquillo che ti toccava.",
		"Ah, ha sentito. E tu?",
	},
	["cls.warlock.battle.w35.spark.032"] = {
		"Dirla e aspettare. Quasi tutto il lavoro è aspettare.",
		"Niente. Niente. Niente. Eccola.",
	},
	["cls.warlock.battle.w35.spark.033"] = {
		"ha un sussulto, come per una mano sulla spalla, e parla più in fretta.",
		"cerca a tentoni nell'aria vuota, finché le dita non si chiudono su qualcosa.",
	},
	["cls.warlock.battle.w35.spark.034"] = {
		"si stacca dal braccio una manica appiccicata, che crepita.",
		"accosta l'indice al pollice, e un piccolo schiocco {g:lo|la} fa sobbalzare.",
		"crepita piano, all'altezza dei polsini.",
	},
	["cls.warlock.battle.w35.spark.035"] = {
		"Ogni filo che ho addosso si è messo dritto.",
		"Un pizzicore alla nuca. Mandarlo in discesa.",
	},
	["cls.warlock.battle.w35.spark.036"] = {
		"In questo momento non ti darei la mano.",
		"Toccami e prendi la scossa. Dico proprio la scossa.",
	},
	["cls.warlock.battle.w35.spark.037"] = {
		"si fa saltare una scintilla da una nocca, e ne cerca una più grossa.",
		"si pettina il crepitio giù per le maniche, con le dita aperte, fino alle mani.",
	},
	["cls.warlock.battle.w35.spark.038"] = {
		"tiene i palmi discosti, e quello che c'è dietro si vede storto.",
		"tira una riga nell'aria, e ai due lati il mondo non combacia più.",
		"si sfoca un po', come dietro un vetro vecchio.",
	},
	["cls.warlock.battle.w35.spark.039"] = {
		"Ti vedo a onde. Lascia stare, dipende da me.",
		"Mi vedi di traverso? Aspetta un momento.",
	},
	["cls.warlock.battle.w35.spark.040"] = {
		"immerge due dita nell'aria come nell'acqua, e le dita sembrano spezzate.",
		"dove passa la sua mano, per un attimo resta una sbavatura di colore.",
	},
	["cls.warlock.battle.w35.spark.041"] = {
		"mette un piede dietro l'altro, come chi sa che la porta si aprirà di colpo.",
		"si china sulle proprie mani come chi cucina in un pentolino.",
		"piega le ginocchia, in attesa del contraccolpo.",
	},
	["cls.warlock.battle.w35.spark.042"] = {
		"Rincula come un mulo. Il piede dietro, il piede dietro.",
		"Gomito morbido. Quello rigido se ne pente dopo.",
	},
	["cls.warlock.battle.w35.spark.043"] = {
		"Io mi sposterei. Questa scalcia da tutt'e due le parti.",
		"Attenzione. Mi dicono che dal davanti faccia rumore.",
	},
	["cls.warlock.battle.w35.spark.044"] = {
		"si lascia sfuggire una cosa fatta a metà, la riprende per la coda e ricomincia.",
		"dà una scrollata alla mano, come a una penna che non scrive.",
	},
	["cls.warlock.battle.w35.spark.045"] = {
		"Ha fatto cilecca. Pazienza. Stessa parola, più schiena.",
		"Mezza scintilla. E l'altra metà?",
		"Fa i capricci nei polpastrelli. Convincerla con le buone.",
	},
	["cls.warlock.battle.w35.spark.046"] = {
		"Un momento. È timida.",
		"Arriva. Ha fatto tanta strada.",
		"Quasi. Tu non muoverti.",
	},
	["cls.warlock.battle.w35.spark.047"] = {
		"Lenta a svegliarsi, svelta a mordere. Occhio.",
		"Vuole uscire per la via più breve. La via più breve è la mia manica. No.",
	},
	["cls.warlock.battle.w35.spark.048"] = {
		"stringe il pugno sempre di più, finché qualcosa non trapela tra le dita.",
		"si spinge quella cosa lungo il braccio, sgridandola a bassa voce.",
		"strizza l'aria come uno straccio.",
	},
	["cls.warlock.battle.w35.work.001"] = {
		"pronuncia una parola adagio, e quella punta i piedi fino all'ultimo.",
		"mastica una sillaba finché non si stacca, poi la sputa.",
		"inciampa su un suono duro, torna indietro e lo riprende di rincorsa.",
	},
	["cls.warlock.battle.w35.work.002"] = {
		"Tre consonanti di fila. Chi ha inventato questa lingua non aveva labbra.",
		"In mezzo c'è un suono che nessuna bocca digerisce. Spingere e passare oltre.",
		"Questa vocale morde.",
	},
	["cls.warlock.battle.w35.work.003"] = {
		"Aspetta. Questa parola avrà pure un manico.",
		"La parola è lunga, e scalcia.",
	},
	["cls.warlock.battle.w35.work.004"] = {
		"storce la mascella attorno a una parola fatta per un'altra bocca.",
		"borbotta qualcosa che è tutto spigoli, e poi deve deglutire.",
	},
	["cls.warlock.battle.w35.work.005"] = {
		"Niente fretta sull'ultima sillaba: è quella che regge le altre.",
		"Chiudere breve e piatto. A strascicarla si affloscia tutto.",
	},
	["cls.warlock.battle.w35.work.006"] = {
		"ripete la stessa parola breve tre volte, sempre più bassa, finché non fa presa.",
		"la dice una volta per la lingua, una per i denti, e la terza sul serio.",
		"lima una parola finché non entra.",
	},
	["cls.warlock.battle.w35.work.007"] = {
		"scuote forte una mano, come si fa con un piede addormentato.",
		"si strofina due polpastrelli e, a giudicare dalla faccia, ne sente uno solo.",
		"raddrizza a forza un pollice irrigidito.",
	},
	["cls.warlock.battle.w35.work.008"] = {
		"Ecco che se ne vanno i polpastrelli. Bene: vuol dire che arriva.",
		"Dita morte fino alla seconda nocca. Puntuale.",
		"Non sento più i pollici. Ottimo.",
	},
	["cls.warlock.battle.w35.work.009"] = {
		"Mi si è addormentata la mano sinistra. Prendila sul personale.",
		"Formicolio fino al gomito. Tutto per te.",
	},
	["cls.warlock.battle.w35.work.010"] = {
		"ripiega tre dita e ne lascia fuori due, e le due cominciano a tremare.",
		"si tiene ferma una mano con l'altra, finché il tremito non prende il tempo.",
		"aggancia il nulla con due dita e tira.",
	},
	["cls.warlock.battle.w35.work.011"] = {
		"tende qualcosa tra le mani, anche se in mezzo non si vede niente.",
		"si avvolge il vuoto attorno a una mano, e il vuoto tira.",
	},
	["cls.warlock.battle.w35.work.012"] = {
		"mormora, e la polvere attorno ai suoi piedi sale alle caviglie e lì resta.",
		"smuove un po' di polvere che si dimentica di ricadere.",
		"parla sottovoce, e la polvere lì vicino si dispone in anelli.",
	},
	["cls.warlock.battle.w35.work.013"] = {
		"La polvere mi si arrampica sulla manica. Allora funziona.",
		"Polvere che sale invece di scendere. È il segno giusto.",
		"La cenere sale. Bene.",
	},
	["cls.warlock.battle.w35.work.014"] = {
		"Vedi la polvere? Ha più giudizio di te: se ne va.",
		"Quando la polvere galleggia, al tuo posto sarei altrove.",
	},
	["cls.warlock.battle.w35.work.015"] = {
		"apre una mano, e ne esce della cenere che va verso l'alto.",
		"scrolla una manica, e la cenere che cade se la prende comoda.",
	},
	["cls.warlock.battle.w35.work.016"] = {
		"non si muove, ma le maniche ondeggiano per conto loro.",
		"raccoglie qualcosa tra le mani, e ogni lembo di stoffa si tende da quella parte.",
		"lascia sventolare i polsini, e nessuna mano li muove.",
	},
	["cls.warlock.battle.w35.work.017"] = {
		"Mi si solleva l'orlo. È solo il lavoro.",
		"La stoffa lo sente sempre prima di me.",
		"Prima le maniche, poi la pelle, poi le ossa. E allora via.",
	},
	["cls.warlock.battle.w35.work.018"] = {
		"blocca col gomito una manica che si gonfia, e continua a borbottare.",
		"si ricaccia giù il bavero, che ha preso a sollevarsi.",
		"rimanda l'orlo al suo posto con un colpetto.",
	},
	["cls.warlock.battle.w35.work.019"] = {
		"Le maniche? Non sono io a muoverle.",
		"Non badare alle maniche. Si emozionano.",
	},
	["cls.warlock.battle.w35.work.020"] = {
		"stringe i denti su un ronzio che viene da più in basso.",
		"si preme una nocca sulla mascella, dove qualcosa ha preso a vibrare.",
		"tiene una nota bassa a labbra chiuse, e la nota prosegue un po' da sola.",
	},
	["cls.warlock.battle.w35.work.021"] = {
		"Ce l'ho nei denti in fondo. Manca poco.",
		"Quel ronzio nei molari è la mia campanella d'inizio.",
		"Mi suonano i denti. Bene.",
	},
	["cls.warlock.battle.w35.work.022"] = {
		"Lo senti, il ronzio? No? Tra poco si alza.",
		"Questo rumore sono i miei denti. Aspetta e vedrai.",
		"Questa ronza.",
	},
	["cls.warlock.battle.w35.work.023"] = {
		"si posa due dita sullo sterno, cerca il tremito e lo trova.",
		"pianta bene i piedi e lascia che il ronzio salga: tallone, fianco, mano.",
	},
	["cls.warlock.battle.w35.work.024"] = {
		"Ronza più acuto del solito. Abbassare il tono, abbassarlo.",
		"Stonato di un capello. Andrà bene lo stesso.",
	},
	["cls.warlock.battle.w35.work.025"] = {
		"fa conca con le mani, e il freddo vi si raccoglie come acqua.",
		"rivolge i palmi in giù, e ne cade un freddo che quasi pesa.",
		"apre e chiude una mano intirizzita.",
	},
	["cls.warlock.battle.w35.work.026"] = {
		"Freddo in mezzo al palmo, largo come una moneta. Aspetto che diventi un piatto.",
		"Un punto freddo in ogni palmo. Farli combaciare.",
	},
	["cls.warlock.battle.w35.work.027"] = {
		"Ti converrebbe un mantello.",
		"Senti che freddo? E mi sto solo schiarendo la voce.",
		"Prima fa più freddo. Poi peggiora.",
	},
	["cls.warlock.battle.w35.work.028"] = {
		"si infila una mano sotto l'ascella per scaldarla, e borbotta a denti stretti.",
		"si scrolla la brina dalle unghie.",
	},
	["cls.warlock.battle.w35.work.029"] = {
		"Il freddo entra dalle dita e chiede il gomito. Oltre il gomito non si va.",
		"Fino al gomito, freddo, e basta. Regola della casa.",
		"Più freddo di così e mi serve la sciarpa.",
	},
	["cls.warlock.battle.w35.work.030"] = {
		"scosta una mano ormai troppo calda per tenerla accanto alla manica.",
		"manda calore come una stufa chiusa: si sente e non si vede.",
		"tende una mano vuota, e sopra il palmo l'aria trema.",
	},
	["cls.warlock.battle.w35.work.031"] = {
		"Calore senza niente che brucia. Questa parte non mi piacerà mai.",
		"Scotta e non fa luce. Inutile cercarla, la luce.",
		"Di chi è questo caldo? Niente domande. Mirare.",
	},
	["cls.warlock.battle.w35.work.032"] = {
		"Indietro: scotta più di quanto sembri. Lo so che non sembra niente.",
		"Non si vede. I baffi lo capirebbero, se hai i baffi.",
	},
	["cls.warlock.battle.w35.work.033"] = {
		"si tocca il palmo con un pollice umido, e si sente sfrigolare.",
		"fa saltare da una mano all'altra qualcosa che non si vede e che scotta.",
	},
	["cls.warlock.battle.w35.work.034"] = {
		"si traccia in fretta un segno sul palmo con l'unghia, e ci chiude sopra la mano.",
		"batte piano due nocche una contro l'altra, e aspetta risposta.",
	},
	["cls.warlock.battle.w35.work.035"] = {
		"fa un passo a fatica, dentro un'aria che si è addensata.",
		"si appoggia al nulla, e il nulla cede di un dito.",
		"muove le mani adagio, come sott'acqua.",
	},
	["cls.warlock.battle.w35.work.036"] = {
		"fa girare le mani una sull'altra, caricando qualcosa che scatta.",
		"gira la mano a fatica, come una chiave in una toppa arrugginita.",
	},
	["cls.warlock.battle.w35.work.037"] = {
		"si strofina le mani, e raspano come due lastre d'ardesia.",
		"si scrocchia le nocche di una mano, e qualcosa scrocchia di rimando.",
	},
	["cls.warlock.battle.w35.work.038"] = {
		"recita in fretta e senza espressione, come altri leggono una bolla di carico.",
		"salmodia su due note, nessuna delle due bella.",
		"conta alla rovescia in una lingua dove l'uno non c'è.",
	},
	["cls.warlock.battle.w35.work.039"] = {
		"tace tra una parola e l'altra, e ascolta quanto ne resta.",
		"appoggia la fronte al dorso di una mano, un istante, poi quella mano la alza.",
	},
	["cls.warlock.battle.w35.work.040"] = {
		"guarda malissimo un dito che ha cominciato a fumare prima del suo turno.",
		"spegne tra due dita una fiammella arrivata in anticipo.",
	},
	["cls.warlock.battle.w35.work.041"] = {
		"allarga le mani a fatica, come se gliele avessero incollate.",
		"separa le mani con un grugnito, neanche aprisse un cassetto gonfio d'umidità.",
	},
	["cls.warlock.battle.w35.work.042"] = {
		"fischia tra i denti una nota sottile, e il metallo lì vicino le risponde.",
		"batte un ritmo con le dita, e l'aria lo riprende.",
	},
	["cls.warlock.muse.w35.cellar.001"] = {
		"comincia una frase nella lingua della Legion, si acciglia per quanto viene liscia, e la finisce con parole di tutti i giorni.",
		"muove le labbra su una sola parola della Legion, senza voce, poi se le pulisce con il polsino.",
	},
	["cls.warlock.muse.w35.cellar.002"] = {
		"Ai tempi di Blackhand l'Orda aveva un capoguerra a cui obbedivano tutti e un consiglio di cui nessuno sapeva nulla. Indovina chi dei due decideva.",
		"Il metodo dello Shadow Council: mettere davanti uno che fa rumore, e accomodarsi dietro.",
		"Lascia perdere il seggio grande. Dietro, chi c'è?",
	},
	["cls.warlock.muse.w35.cellar.003"] = {
		"Una stretta di mano speciale, il cappuccio, e nessuno che tenga i conti delle spese? Non toglierti il cappotto.",
		"Il primo segreto di un consiglio segreto è che esiste. Il secondo è quanto litigano tra loro.",
		"Mai iscriversi a niente dove si entra col cappuccio.",
	},
	["cls.warlock.muse.w35.cellar.004"] = {
		"Una guerra piantata a metà, un'isola tirata su dal fondo del mare, una tomba forzata: e Gul'dan ne ricavò soltanto una visita brevissima.",
		"Gul'dan sollevò una tomba dal fondo dell'oceano per prendersi quello che c'era dentro. Quello che c'era dentro non era stato avvisato che comandava lui.",
		"Se il mare si teneva quella tomba, un motivo c'era.",
	},
	["cls.warlock.muse.w35.cellar.005"] = {
		"In ogni storia di ambizione salta fuori la parola 'solo'. Solo un altro sigillo. Solo per vedere.",
		"Gli ambiziosi non scrivono mai 'volevo tutto'. Scrivono 'mi serviva ancora un po' di tempo'.",
		"Nelle memorie di chi è finito in rovina, i guai cominciano sempre con un paragrafo ragionevolissimo.",
	},
	["cls.warlock.muse.w35.cellar.006"] = {
		"Cerchi chi insegna questo mestiere? Prova la scala che spazzano solo fino a metà.",
		"Chi insegna queste cose non ti chiede perché sei lì. Ti chiede chi ti ha visto.",
		"Lezioni proibite: la parola d'ordine è 'scusate'.",
	},
	["cls.warlock.muse.w35.cellar.007"] = {
		"A Goldshire, raccontano, il mestiere si insegna sotto la locanda. Di sopra ballano sui tavoli, di sotto qualcuno spiega come non farsi mangiare.",
		"Una scuola sotto una mescita: ogni boccale rovesciato finisce sulla lezione.",
	},
	["cls.warlock.muse.w35.cellar.008"] = {
		"raddrizza la schiena di colpo, come uno scolaro che ha sentito le pantofole del maestro sulle scale della cantina.",
		"si spolvera dal gomito un'umidità che non c'è, vizio di chi ha studiato sotto il livello della strada.",
	},
	["cls.warlock.muse.w35.cellar.009"] = {
		"I bravi maestri ti mostrano prima la macchia sul pavimento, e poi la parola.",
		"Un maestro che dice di non aver mai perso un allievo non ne ha avuti, o non sa far di conto.",
		"Chiedi a chi insegna quanti allievi aveva. Poi chiedi quanti ne ha.",
	},
	["cls.warlock.muse.w35.cellar.010"] = {
		"Dalle parti di Ratchet, si dice, c'è chi insegna il mestiere ad allievi di tutte e due le fazioni. I goblin li spennano tutti allo stesso modo. Una pace più vicina di così non la conosco.",
		"Stendardo rosso o stendardo blu, aspettano lo stesso maestro sulle colline vicino a Ratchet. Chissà di che parlano. Del viaggio, immagino.",
	},
	["cls.warlock.muse.w35.cellar.011"] = {
		"Gli studiosi lo chiamano un luogo, il Nether, e poi gli servono quaranta pagine per spiegare che non ha un sopra, né un sotto, né un dove.",
		"Quant'è largo il Nether? Ogni autore dà una cifra, e ciascuno con la sua misura. Uno conta in giorni. Uno in rimpianti.",
		"Il Nether non ha né sopra né sotto. Poveri cartografi.",
	},
	["cls.warlock.muse.w35.cellar.012"] = {
		"Un posto dove non esiste la parola 'pavimento' non mi scalda il cuore. Nel Nether non esiste.",
		"Il Nether sta tra un mondo e l'altro come l'umido sta tra le pietre.",
		"Il Nether? Pieno di spifferi.",
	},
	["cls.warlock.muse.w35.cellar.013"] = {
		"tiene i palmi a poca distanza e studia lo spazio in mezzo, come fanno gli studiosi quando devono spiegare il Nether e le parole non bastano più.",
		"comincia una frase su quello che sta tra i mondi, prova due finali, e la lascia lì a concludersi da sola.",
	},
	["cls.warlock.muse.w35.cellar.014"] = {
		"'Non proseguire oltre.' Sottolineato da quattro mani, con quattro inchiostri, e la pagina dopo è la più consumata del libro.",
		"I vecchi avvertimenti hanno un difetto: chi li ha scritti se l'era cavata. Quelli che potevano raccontare il peggio non si sono mai seduti a farlo.",
		"Un avvertimento ricopiato cinque volte comincia a sembrare un invito.",
	},
	["cls.warlock.muse.w35.cellar.015"] = {
		"ricopia tre parole di un vecchio avvertimento su un pezzetto di carta, lo piega piccolissimo e lo infila dove andrebbe una moneta.",
		"recita un vecchio avvertimento fino in fondo, poi torna indietro a prendere l'unica parola detta troppo in fretta.",
	},
	["cls.warlock.muse.w35.cellar.016"] = {
		"Se la pagina dice 'in nessun caso', vuol dire che il caso c'è già stato.",
		"Ogni 'mai' di un grimorio è costato un pavimento.",
		"'Innocuo' lo voglio davanti a testimoni.",
	},
	["cls.warlock.muse.w35.cellar.017"] = {
		"pronuncia un avvertimento tremendo, con la solennità dei vecchi grimori. Riguarda i topi.",
		"borbotta un divieto antichissimo con grande compostezza, si perde al settimo 'né', e lascia che se la sbrighino gli antichi.",
	},
	["cls.warlock.muse.w35.cellar.018"] = {
		"Una ballata di guerra ringrazia gli arcieri, i sacerdoti e tutti e due i cavalli del generale. Su quel campo c'era anche uno stregone. Ho controllato il ruolino.",
		"Al cavallo tocca una strofa. A chi teneva il fianco sinistro con la veste bruciacchiata, un colpo di tosse del cantore.",
	},
	["cls.warlock.muse.w35.cellar.019"] = {
		"Con 'stregone' fanno rima 'imbroglione' e 'minestrone'. Capisci che un poema così non decolla.",
		"Se non cantano di me, almeno non mi cantano stonando.",
		"I bardi saltano una strofa. So sempre quale.",
	},
	["cls.warlock.muse.w35.cellar.020"] = {
		"Mi basterebbe mezzo verso, verso la fine: 'e altri'. Dentro 'e altri' si starebbe comodissimi.",
		"Una canzone mi metterebbe in imbarazzo. Ma una data giusta, in una nota giusta: per quella mi vestirei bene.",
	},
	["cls.warlock.muse.w35.cellar.021"] = {
		"batte una marcia sulla manica e lascia vuoto ogni volta lo stesso colpo, quello dove starebbe un nome.",
		"mormora una ballata di guerra fino all'elenco degli eroi, aspetta educatamente che sia finito, e riprende il motivo più in là.",
	},
	["cls.warlock.muse.w35.cellar.022"] = {
		"Thrall lascia stare gli stregoni a Orgrimmar. Sa anche in quale caverna, di preciso. Due cose sagge, per me.",
		"Il Capoguerra è cresciuto in catene. Le riconosce da lontano, comprese quelle che uso io.",
		"Mi preoccuperebbe di più un Capoguerra che si scorda degli stregoni.",
	},
	["cls.warlock.muse.w35.cellar.023"] = {
		"Giù nella Cleft of Shadow nessuno mi chiede di che clan so recitare le imprese. Mi chiedono se so fermarmi.",
		"Orgrimmar adora i suoi tamburi. Nella Cleft of Shadow si abbassa la voce, e un orco sente finalmente quello che gli stregoni non dicono.",
		"Polvere, fumo, pazienza: la Cleft of Shadow.",
	},
	["cls.warlock.muse.w35.cellar.024"] = {
		"Le altre città nascondono il mestiere in cantina. Undercity non può: è tutta cantina.",
		"A Undercity la stregoneria è un lavoro come un altro. Mi mancano quasi i pettegolezzi.",
		"Undercity non fissa nessuno. Ha già i suoi specchi.",
	},
	["cls.warlock.muse.w35.cellar.025"] = {
		"Stormwind cadde davanti a un esercito pieno di stregoni, fu rifatta pietra su pietra, e al mestiere trovò una stanza sotto lo Slaughtered Lamb. Gli umani perdonano piano e affittano in fretta.",
		"Sotto lo Slaughtered Lamb insegnano quello che un tempo aiutò a bruciare le strade di sopra. Le scale sono ripide. Forse è un commento.",
	},
	["cls.warlock.muse.w35.cellar.026"] = {
		"I sacerdoti di Stormwind sanno dov'è lo Slaughtered Lamb, e al Lamb sanno a che ora si svuota la cattedrale. Tutti hanno cura di preferire un'altra strada.",
		"Due scuole nella stessa città: una sotto la guglia, una sotto le botti di birra. In mezzo, dei ponti niente male.",
		"Le campane della cattedrale si sentono anche nella cantina del Lamb.",
	},
	["cls.warlock.muse.w35.cellar.027"] = {
		"Dico in giro che studio nel Mage Quarter di Stormwind. È vero: lo Slaughtered Lamb sta lì.",
		"Di' a un veterano di Stormwind che pratichi la stregoneria. Poi digli, alla svelta, da che parte stai.",
		"Razza umana, sì. Stregoneria, sì. No, resta pure a sedere.",
	},
	["cls.warlock.muse.w35.cellar.028"] = {
		"Gli gnomi non si danno alle arti proibite. Fanno esperimenti. La differenza sta negli appunti.",
		"Esperimento quarantuno: stesso cerchio, cappello più piccolo.",
		"Ipotesi: morde. Confermata.",
	},
	["cls.warlock.muse.w35.cellar.029"] = {
		"Ironforge ha dato agli stregoni la Forlorn Cavern. Uno gnomo li avrebbe messi più vicini alle pompe dell'acqua.",
		"La Forlorn Cavern: bell'eco, brutta fama, e nessuno ti chiede in prestito gli attrezzi.",
		"A Ironforge 'fuori mano' è un indirizzo. Chiedilo agli stregoni.",
	},
	["cls.warlock.muse.w35.cellar.030"] = {
		"misura un mozzicone di gesso contro il mignolo, annota la cifra sul polsino e ci aggiunge un punto esclamativo.",
		"borbotta nella lingua degli gnomi una colonna di cifre, arriva a quella delle 'perdite accettabili', e ricomincia la colonna da capo.",
	},
	["cls.warlock.muse.w35.cellar.031"] = {
		"si porta il pugno al petto nel saluto dell'Orda, poi controlla se la mano era pulita.",
		"prova il grido di guerra dell'Orda a voce bassissima, come si prova una chiave nella serratura di un altro.",
	},
	["cls.warlock.muse.w35.cellar.032"] = {
		"Non dirlo ai paladini. Ah, lo sanno. Allora non ricordarlo ai paladini.",
		"Sì, servo l'Alleanza. Sta scritto nel ruolino, alla voce 'altro'.",
		"Per l'Alleanza. Ma sottovoce.",
	},
	["cls.warlock.muse.w35.chalk.001"] = {
		"Di gesso ne esistono tre tipi: quello che si spezza, quello che stride e quello che in bottega è appena finito.",
		"Un gesso buono lascia una riga. Uno scadente, un'opinione.",
		"Il gesso tenero bara, quello duro tiene il muso.",
	},
	["cls.warlock.muse.w35.chalk.002"] = {
		"Il gesso va comprato dai sarti, mai dagli scrivani. Un sarto ha il terrore della riga storta.",
		"Gesso da sarto: costa il doppio, ma in curva non ti abbandona.",
		"Per il gesso, chiedi a un sarto.",
	},
	["cls.warlock.muse.w35.chalk.003"] = {
		"prova un mozzicone di gesso sull'unghia del pollice, studia il segno e lo rimette via, retrocesso a riserva.",
		"spezza in due un gessetto e infila le metà in tasche diverse, come due fratelli che litigano.",
	},
	["cls.warlock.muse.w35.chalk.004"] = {
		"rovescia la fodera di una tasca, e una nuvoletta bianca se ne va di gran fretta.",
		"si lascia una fila di ditate bianche sulla manica e le guarda male, quasi fossero di un estraneo.",
	},
	["cls.warlock.muse.w35.chalk.005"] = {
		"Per un cerchio servono un piolo, uno spago e nessuna opinione. Sono le opinioni a farlo diventare un uovo.",
		"A occhio, ogni cerchio è un uovo. Orgoglioso, magari, ma un uovo.",
		"Piolo, spago, gesso. Il gesso mai per primo.",
	},
	["cls.warlock.muse.w35.chalk.006"] = {
		"Lo spago bagnato si allunga. Una pagina intera di calcoli accurati, sconfitta da qualche goccia d'acqua.",
		"Lo spago per misurare va passato nella cera. Asciutto dà una misura, umido ne dà un'altra, e tutte e due giurano di essere quella giusta.",
	},
	["cls.warlock.muse.w35.chalk.007"] = {
		"'Largo nove piedi', dice il libro. I piedi di chi? Di uno gnomo? L'autore tace.",
		"Se un manuale misura in spanne, informati su che mani aveva chi l'ha scritto.",
		"Un pollice, d'accordo. Ma il pollice di chi?",
	},
	["cls.warlock.muse.w35.chalk.008"] = {
		"allarga pollice e mignolo più che può, riporta la spanna sull'avambraccio e borbotta un numero.",
		"tiene due dita a un capello di distanza, strizza un occhio nella fessura e le accosta di un altro mezzo capello.",
	},
	["cls.warlock.muse.w35.chalk.009"] = {
		"Per prima cosa poso una biglia. Se rotola, mi cerco un altro pavimento.",
		"Manca la biglia? Un pisello secco rotola con la stessa onestà.",
		"Fidarsi della biglia, non del padrone di casa.",
	},
	["cls.warlock.muse.w35.chalk.010"] = {
		"Sulle assi non si disegna. Metà del lavoro finisce sotto il pavimento, a fare chissà cosa.",
		"Una riga che passa sopra una fessura sono due righe che non si conoscono.",
	},
	["cls.warlock.muse.w35.chalk.011"] = {
		"La mia classifica dei pavimenti: ardesia, terra battuta, lastre di pietra, assi. Il tappeto lo considero un rifiuto personale.",
		"L'ardesia una riga la accoglie volentieri. Il marmo lucido se ne offende.",
		"Datemi dell'ardesia e non darò fastidio a nessuno.",
	},
	["cls.warlock.muse.w35.chalk.012"] = {
		"si posa un pisello secco sul palmo aperto e aspetta di vedere da che parte ha intenzione di rotolare.",
		"chiude un occhio e controlla che la fila delle nocche non penda da nessuna parte.",
	},
	["cls.warlock.muse.w35.chalk.013"] = {
		"Sette candele restano alla stessa altezza più o meno quanto sette cugini restano educati.",
		"Le candele vanno comprate tutte insieme. Spaiate, bruciano come un consiglio di famiglia: ognuna per conto suo.",
		"Sette candele, sette caratteri.",
	},
	["cls.warlock.muse.w35.chalk.014"] = {
		"Cera d'api. Il sego schizza, fa fumo e al momento solenne chiama fuori i topi.",
		"Candele di sego? Solo se vuoi invitare tutti i ratti del quartiere.",
	},
	["cls.warlock.muse.w35.chalk.015"] = {
		"Mi piacciono le candele con tre tacche sul fianco: comincia, sbrigati, basta.",
		"Una candela con le tacche è l'unico aiutante che mi dice di smettere senza scusarsi.",
	},
	["cls.warlock.muse.w35.chalk.016"] = {
		"stacca dal polsino una goccia di cera vecchia, ne fa una pallina e se la mette in tasca, ché la cera è sempre cera.",
		"gratta con l'unghia una macchia di cera, perde la partita e ci ripiega sopra la stoffa.",
	},
	["cls.warlock.muse.w35.chalk.017"] = {
		"allunga la mano verso un punto qualunque facendo il giro largo, quasi ci fosse di mezzo una candela accesa.",
		"si tiene indietro le maniche, al sicuro da tutte le candele passate e future.",
		"si rimbocca una manica. Poi, per equità, anche l'altra.",
	},
	["cls.warlock.muse.w35.chalk.018"] = {
		"Uno spiffero sotto la porta sposta il fumo, piega le fiamme e sparge il sale, tutto senza alzare mai la voce.",
		"Metà della sicurezza, nel mio mestiere, è un tappeto arrotolato contro la fessura.",
	},
	["cls.warlock.muse.w35.chalk.019"] = {
		"Gli spifferi sono peggio dei sacerdoti. Un sacerdote bussa.",
		"Quello che esce da un cerchio mi fa paura, sì. Ma quello che passa sotto una porta, di più.",
		"Le porte. Sono sempre le porte.",
	},
	["cls.warlock.muse.w35.chalk.020"] = {
		"si inumidisce un dito e lo tiene alto, poi molto più basso, dove lavorano gli spifferi.",
		"ripara col palmo una fiamma che non c'è, spostando la mano un poco di qua, un poco di là.",
	},
	["cls.warlock.muse.w35.chalk.021"] = {
		"Il rito dura un quarto d'ora, lavare il pavimento due ore. Questo, nelle ballate, non c'è.",
		"Aceto per il gesso, acqua bollente per la cera, sabbia per quel che resta.",
		"Sullo strofinaccio nessuno ha mai scritto un grimorio.",
	},
	["cls.warlock.muse.w35.chalk.022"] = {
		"Chi ha finito per ultimo spazza. Non mi interessa che cosa ha evocato.",
		"Evoca pure quello che ti pare, basta che poi rimetti a posto il secchio.",
	},
	["cls.warlock.muse.w35.chalk.023"] = {
		"Si cancella tutto. Il peggio che possa restare su un pavimento è un cerchio quasi intero.",
		"Un cerchio intero è un muro, un pavimento pulito è un pavimento. Mezzo cerchio è una domanda, e magari a qualcuno viene voglia di rispondere.",
	},
	["cls.warlock.muse.w35.chalk.024"] = {
		"si scopre del gesso nelle pieghe di una nocca, strofina col polsino umido e ne scopre dell'altro.",
		"prende a manate uno sbaffo bianco sulla manica e, con un certo impegno, ne ottiene due.",
		"passa in rassegna dieci unghie e ne condanna tre.",
	},
	["cls.warlock.muse.w35.chalk.025"] = {
		"Un rito fallito, dove si butta? Ci ho pensato più a lungo che al rito.",
		"Il difficile sono gli avanzi. Non voglio sulla coscienza un mucchio di letame con gli sbalzi d'umore.",
	},
	["cls.warlock.muse.w35.chalk.026"] = {
		"'Un ultimo ritocco', mi dico. Ecco, quella è la frase a cui bisogna fermarsi.",
		"Quando la riga è buona, si leva la mano. A furia di ritocchi una curva non è mai migliorata.",
		"Anche 'basta' è una misura.",
	},
	["cls.warlock.muse.w35.chalk.027"] = {
		"Mani stanche, righe stanche. Meglio in ritardo che di sbieco.",
		"Quando comincio a compiacermi, smetto. Come campanello funziona benissimo.",
	},
	["cls.warlock.muse.w35.chalk.028"] = {
		"C'è un modo giusto di fermarsi a metà, e conviene impararlo prima di quello per finire.",
		"Un rito interrotto non è una vergogna. Lo chiudi come si deve, spazzi, e vai ad arrabbiarti altrove.",
	},
	["cls.warlock.muse.w35.chalk.029"] = {
		"si ferma a metà di un gesto, lo tiene lì incompiuto, poi lo riabbassa con cura, come una tazza piena.",
		"alza la mano per un ultimo tocco a chissà cosa, la guarda storto e la richiama indietro.",
	},
	["cls.warlock.muse.w35.chalk.030"] = {
		"Niente spago? Un laccio. Niente piolo? Una forchetta. Niente pavimento? Pazienza.",
		"Una forchetta piantata al centro fa il suo dovere, purché poi ci si ricordi di toglierla prima di cena.",
	},
	["cls.warlock.muse.w35.chalk.031"] = {
		"Lo strumento migliore del mio mestiere, per versare, è il mestolo. Non ditelo alla minestra.",
		"Ogni cucina è mezza officina.",
	},
	["cls.warlock.muse.w35.chalk.032"] = {
		"sfila un filo dall'orlo, lo misura sul palmo e lo arrotola: può sempre servire.",
		"mette alla prova un laccio, due strattoni secchi, con la serietà di un artigiano.",
	},
	["cls.warlock.muse.w35.chalk.033"] = {
		"Al posto del gesso va bene anche la farina. Dopo però hai un cerchio e tutti i passeri del circondario.",
		"Il carbone al posto del gesso? Funziona. Funziona anche sui gomiti, sul naso, sulla fronte.",
		"Mai la farina. I passeri hanno buona memoria.",
	},
	["cls.warlock.muse.w35.chalk.034"] = {
		"prima di girarsi raccoglie l'orlo in una mano, come si fa vicino alla vernice fresca.",
		"sgranchisce dieci dita prudenti, una per una.",
	},
	["cls.warlock.muse.w35.cinder.001"] = {
		"si infila i polpastrelli sotto il braccio opposto: prima la mano che lancia, poi l'altra, giusto per farle compagnia.",
		"chiude la mano fredda dentro l'altra, come una lettera nella busta, e ce la lascia.",
		"si scalda una mano con l'altra, a turno.",
	},
	["cls.warlock.muse.w35.cinder.002"] = {
		"si appoggia il dorso della mano sulla guancia e trasale al proprio tocco.",
		"si tocca il collo con due dita, sobbalza, e rivolge alle dita uno sguardo di rimprovero.",
		"prova una mano gelida sull'altra, e a quanto pare ci rimettono tutte e due.",
	},
	["cls.warlock.muse.w35.cinder.003"] = {
		"scuote appena una mano, come fa il cuoco che ha toccato un coperchio. Di coperchi non ce n'è.",
		"sventola tre dita su cui non si vede niente, e continua a sventolarle.",
		"scaccia il calore da un polpastrello.",
	},
	["cls.warlock.muse.w35.cinder.004"] = {
		"stringe tra i palmi un polsino sgualcito. Quando li riapre la piega è sparita, meglio che col ferro.",
		"passa il palmo rovente su una manica stropicciata e la lascia liscia come un lenzuolo della festa.",
		"si stira il colletto con il palmo della mano.",
	},
	["cls.warlock.muse.w35.cinder.005"] = {
		"si passa la lingua sui denti, ci trova qualcosa e, per educazione, manda giù.",
		"schiocca le labbra due volte, la fronte aggrottata, come un cuoco che non riconosce la spezia.",
		"fa la faccia di chi ha appena leccato una moneta.",
	},
	["cls.warlock.muse.w35.cinder.006"] = {
		"si infila i pollici nella cintura e ne sfila subito uno: il cuoio comincia a sapere di abbrustolito.",
		"alza il palmo dalla coscia, vede un'impronta leggera stampata nella stoffa e la strofina via.",
	},
	["cls.warlock.muse.w35.cinder.007"] = {
		"muove le dita dentro gli stivali e aspetta che quelle fredde rispondano. L'ultima se la prende comoda.",
		"agita i piedi negli stivali, come chi bussa a una porta e poi sta a sentire.",
		"sveglia dieci dita dei piedi facendo l'appello.",
	},
	["cls.warlock.muse.w35.cinder.008"] = {
		"raddrizza la schiena un poco per volta, come un libro rimasto troppo a lungo sullo scaffale.",
		"si distende, collo per primo, scrocchiando fino in fondo.",
	},
	["cls.warlock.muse.w35.cinder.009"] = {
		"sorprende le proprie spalle a curvarsi su una pagina che non c'è, e le rimette al loro posto.",
		"si accorge che il mento è sceso all'altezza di lettura, senza niente da leggere, e lo tira su.",
	},
	["cls.warlock.muse.w35.cinder.010"] = {
		"gira piano la testa a sinistra, incontra lo scrocchio, e torna indietro passando dalla parte lunga.",
		"preme due dita sul lato rigido del collo e ce le tiene, come un sigillo sulla ceralacca.",
		"fa scrocchiare un collo rigido come una rilegatura nuova.",
	},
	["cls.warlock.muse.w35.cinder.011"] = {
		"si posa il palmo, di un freddo innaturale, sul collo indolenzito, e lo lascia lì. Per una volta quel freddo si guadagna il pane.",
		"si preme le nocche ghiacciate sulla fronte, a occhi socchiusi, come una pezza appena bagnata nel pozzo.",
	},
	["cls.warlock.muse.w35.cinder.012"] = {
		"si massaggia sulle nocche un ultimo velo di unguento, giuntura per giuntura, e poi annusa il risultato con diffidenza.",
		"si sfrega i palmi unti, cerca qualcosa su cui asciugarli, e trova soltanto i propri vestiti.",
	},
	["cls.warlock.muse.w35.cinder.013"] = {
		"srotola un polsino, trova la piega piena di cenere, e lo riarrotola tale e quale.",
		"scrive una lettera col dito nella polvere della manica, e la cancella prima che si possa leggere.",
		"batte un polsino, e ne fuma vecchia cenere.",
	},
	["cls.warlock.muse.w35.cinder.014"] = {
		"batte la polvere da una manica, e annusa la nuvola per capire di chi sia.",
		"schiaffeggia una scintilla sulla manica. È un pezzetto di filo giallo.",
	},
	["cls.warlock.muse.w35.cinder.015"] = {
		"tende una mano aperta e osserva il mignolo che trema, finché il mignolo non si arrende.",
		"apre la mano che lancia, aspetta che il tremito si posi, e solo allora la usa per grattarsi un orecchio.",
		"chiude un tremito nel pugno.",
	},
	["cls.warlock.muse.w35.cinder.016"] = {
		"fa ripassare alla sinistra una serie di figure con le dita, si incaglia alla quarta, e riparte dalla prima.",
		"piega all'indietro un dito dopo l'altro, con la cautela di un violinista che accorda.",
		"intreccia le dita, le rovescia in fuori, e accoglie con favore una serie di piccoli scrocchi.",
	},
	["cls.warlock.muse.w35.cinder.017"] = {
		"si massaggia l'attaccatura della mandibola con due dita e prova una vocale, senza voce.",
		"muove la mascella di qua e di là, come dopo un pasto di consonanti dure.",
		"mastica una vocale e la manda giù.",
	},
	["cls.warlock.muse.w35.cinder.018"] = {
		"La sinistra è più fredda della destra. È quella con cui mi allungo verso certe cose. Ogni tanto le unisco, per sentire se vanno ancora d'accordo.",
		"Per i saluti uso la mano meno fredda.",
	},
	["cls.warlock.muse.w35.cinder.019"] = {
		"Il freddo si ferma alla seconda nocca. Lo misuro ogni volta. Per ora resta dalla sua parte.",
		"Freddo fino alla seconda nocca, come al solito. Se mai arriva al palmo, comincerò a preoccuparmi sul serio.",
		"Ma il calore dove va a finire, mi chiedo? Qualcuno avrà due mani splendide.",
	},
	["cls.warlock.muse.w35.cinder.020"] = {
		"Mani fredde, sì. E i piedi non li conosci.",
		"Alle feste mi fanno tenere il burro.",
	},
	["cls.warlock.muse.w35.cinder.021"] = {
		"Ho un punto caldo in mezzo alle scapole, grande più o meno come una mano. Piacevole, eh. Vorrei solo sapere di chi.",
		"Una chiazza calda sulla schiena: un palmo e cinque dita. L'avrei preferita tonda e basta.",
	},
	["cls.warlock.muse.w35.cinder.022"] = {
		"Il mio bucato si asciuga in metà tempo. Nessuno fa domande. Però stendono tutti un po' più vicino.",
		"Asciugo i panni standoci vicino.",
	},
	["cls.warlock.muse.w35.cinder.023"] = {
		"Ogni lavoro lascia un sapore. Il fuoco sa di latte bruciato. Le cose fredde sanno di cucchiaio.",
		"Prima il rame, poi qualcosa di simile allo zucchero bruciato. Se mai lo zucchero arriva per primo, smetto.",
	},
	["cls.warlock.muse.w35.cinder.024"] = {
		"Ho rimandato in cucina uno stufato ottimo perché sapeva di chiodi. Ero io.",
		"Miele, cipolla, pane fresco, e sotto sotto un filo di ferro. Coi cuochi non me la prendo più.",
		"Tutto mi sa un po' di cucchiaio. Ho provato a cambiare cucchiaio.",
	},
	["cls.warlock.muse.w35.cinder.025"] = {
		"Dopo le parole difficili, mastica un chiodo di garofano. L'accento non te lo corregge, la bocca sì.",
		"Un chiodo di garofano, per la bocca. Certe parole vanno a male.",
	},
	["cls.warlock.muse.w35.cinder.026"] = {
		"Un buco nuovo nella cintura, verso la fibbia. Il mestiere non manda mai il conto: mi stringe di una tacca.",
		"Ho spostato la fibbia di due buchi e a tavola non ho cambiato niente. Questo va negli appunti.",
	},
	["cls.warlock.muse.w35.cinder.027"] = {
		"I libri danno forma a chi li legge. I miei mi hanno dato quella di un uncino.",
		"Di questa schiena non ho da incolpare nessuno. L'ho fatta io, una pagina dopo l'altra, coi miei due gomiti.",
		"Schiena dritta. Nessuno ha mai imparato una lingua morta dal mento.",
	},
	["cls.warlock.muse.w35.cinder.028"] = {
		"Non è minaccia, è mal di schiena.",
		"In origine ero più {g:dritto|dritta}. La differenza se la sono tenuta i libri.",
		"Pensano che io incomba. Cerco solo una posizione che non faccia male.",
	},
	["cls.warlock.muse.w35.cinder.029"] = {
		"Grasso d'oca, rosmarino, un pizzico di sale. È per le nocche. Sì, lo so cosa sembra.",
		"Se provi il mio unguento, poi non leccarti le dita. Profuma di arrosto, ma non lo è.",
	},
	["cls.warlock.muse.w35.cinder.030"] = {
		"Giova a pelle, zoccoli e finimenti, dice l'etichetta. A me interessa quello che non dice.",
		"Tutti gli unguenti fanno effetto in tre giorni. Io chiedo sempre del quarto.",
		"Applicare due volte al giorno, c'è scritto. A partire da quando? Chi fa unguenti non sa stendere una clausola.",
	},
	["cls.warlock.muse.w35.cinder.031"] = {
		"Conosco quattro stanchezze: le gambe, gli occhi, i nervi, e quella che sembra un cassetto svuotato e richiuso per bene.",
		"Le gambe stanno bene. Gli occhi pure. È da più in fondo che manca qualcosa, e il coperchio l'hanno rimesso con cura.",
	},
	["cls.warlock.muse.w35.cinder.032"] = {
		"Vita in cambio di mana. Dopo, le mani mi sembrano i guanti di qualcun altro.",
		"Quando cedo forza mia per avere mana, poi lascio passare un minuto, finché le mani non si ricordano di chi sono.",
	},
	["cls.warlock.muse.w35.cinder.033"] = {
		"La protezione magica prude dove finiscono le maniche. Proprio sul confine, come due vicini che litigano per una siepe.",
		"Una seconda pelle potrebbero almeno farla della mia misura. Quella protezione tira sotto le ascelle.",
	},
	["cls.warlock.muse.w35.cinder.034"] = {
		"Da quelle parole la voce mi torna un po' più bassa di com'era partita. Parlo da me finché non mi calza.",
		"Dopo una lunga recitazione la voce mi resta in cantina. Finché non risale non dico niente di gentile: sembrerebbe una minaccia.",
	},
	["cls.warlock.muse.w35.cinder.035"] = {
		"Un fischio nell'orecchio sinistro, sottile come un filo di ferro. Smette se dico grazie. Non indago.",
		"Dopo le parole più lunghe mi fischia un orecchio. Una nota pulita, perfino bella. A volte mi ci accordo.",
	},
	["cls.warlock.muse.w35.cinder.036"] = {
		"Lavo tutto con la lavanda. Adesso so di lavanda, e di qualcosa che ha mangiato lavanda.",
		"Tre risciacqui e un limone. Le maniche sanno di limone e, con molta pazienza, dietro al limone, sanno di sé.",
		"Sciacquo le maniche finché non smettono di discutere.",
	},
	["cls.warlock.muse.w35.clause.001"] = {
		"Mettiamolo per iscritto. Non è sfiducia: è che tra un mese tu ricorderai sei e io nove.",
		"Due persone oneste e nemmeno un foglio: le liti peggiori cominciano così.",
		"La memoria di chi deve arrotonda per difetto.",
	},
	["cls.warlock.muse.w35.clause.002"] = {
		"Mi dispiace se ti sei offeso. Guardalo, quel se: un rospo nell'insalata.",
		"Togli quel se. Adesso ridillo.",
	},
	["cls.warlock.muse.w35.clause.003"] = {
		"Colleziono i tipi di sì. C'è quello che vuol dire no, quello che vuol dire vattene e quello di chi non ascoltava. Quello vero, di solito, è un grugnito.",
		"Il sì svelto è buona educazione. Il sì che arriva dopo un silenzio è una risposta.",
		"Sì, sì: cioè no, due volte.",
	},
	["cls.warlock.muse.w35.clause.004"] = {
		"Conviene chiederlo: è un sì, oppure è solo gentilezza?",
		"Figurati non vuol dire sì. Figurati è un cuscino messo sopra la domanda.",
	},
	["cls.warlock.muse.w35.clause.005"] = {
		"Chi evoca pretende un sì detto a voce alta, da una persona sveglia che ha capito la domanda. Si sono combinati matrimoni con molto meno.",
		"Nessun cerchio prende per buona un'alzata di spalle. Ha più scrupoli di tante comari che combinano nozze.",
	},
	["cls.warlock.muse.w35.clause.006"] = {
		"C'è chi dice di sì prima ancora che la domanda sia finita. E ci sono creature che ci campano.",
		"Mi faresti un favore? La risposta giusta è: quale?",
	},
	["cls.warlock.muse.w35.clause.007"] = {
		"prova la parola no in tre toni: cortese, molto cortese, e uno che fermerebbe un carro.",
		"dice un bel no, secco, a nessuno in particolare, e ha subito un aspetto migliore.",
	},
	["cls.warlock.muse.w35.clause.008"] = {
		"Cose che ho rifiutato, in ordine sparso: un cavallo con dei precedenti, un terzo di mulino, la giovinezza eterna, il bis di zuppa. Della zuppa mi pento.",
		"I miei rifiuti migliori sono ancora nuovi.",
	},
	["cls.warlock.muse.w35.clause.009"] = {
		"No, grazie. E se l'offerta migliora: no, grazie.",
		"Mi piacerebbe tanto: non è un sì.",
		"No. Ci metto anche la data?",
	},
	["cls.warlock.muse.w35.clause.010"] = {
		"Chiedimelo come si deve, e come si deve ti dirò di no.",
		"Non posso vuol dire non voglio, e non voglio vuol dire: prova con una persona più gentile.",
	},
	["cls.warlock.muse.w35.clause.011"] = {
		"Due testimoni sono meglio di uno, a meno che prima non abbiano pranzato insieme.",
		"Chiedi a tre persone che cosa era stato promesso: torni a casa con tre promesse, e nessuna è la tua.",
		"Datemi un testimone annoiato. Ha visto tutto.",
	},
	["cls.warlock.muse.w35.clause.012"] = {
		"Prometti davanti a una persona a cui stai antipatico. Quello sì che è un testimone.",
		"Mai prendere un amico come testimone: lui si ricorda quello che volevi dire.",
	},
	["cls.warlock.muse.w35.clause.013"] = {
		"stringe la mano all'aria, con decisione, come a chiudere un affare, e bada a mollare la presa un attimo prima dell'altro.",
		"tiene un palmo aperto un po' più alto dell'altro, pesa il niente contro il niente, e corregge per onestà.",
	},
	["cls.warlock.muse.w35.clause.014"] = {
		"Non disturbarti, dicono. E adesso mi tocca indovinare quanto disturbo gradirebbero.",
		"Quando la padrona di casa dice che non c'è fretta, i cappotti sono già pronti.",
		"Con comodo, quando vuoi tu. Ho visto corde d'arco meno tese.",
	},
	["cls.warlock.muse.w35.clause.015"] = {
		"Quando le maniere si fanno squisite, chiedo di ripetere con malagrazia. Così capisco.",
		"Chiamatemi tesoro due volte, e io chiedo quanto costa.",
	},
	["cls.warlock.muse.w35.clause.016"] = {
		"I demoni non sono mai sgarbati, prima della firma. I padroni di casa nemmeno, a quanto vedo.",
		"C'è una cortesia che si scalda man mano che ti avvicini alla penna. A volte ha le corna, a volte vende cavalli.",
	},
	["cls.warlock.muse.w35.clause.017"] = {
		"Mai è una parola lunga, per chi ha la faccia rossa.",
		"A stomaco vuoto non si giura niente.",
	},
	["cls.warlock.muse.w35.clause.018"] = {
		"La rabbia firma qualunque cosa. Non cerca nemmeno un piano d'appoggio.",
		"Un mai gridato vale una settimana, a dir tanto.",
		"Finché ho la mascella serrata non accetto niente. Prima allento la mascella, poi rileggo la pagina, poi si parla d'inchiostro.",
	},
	["cls.warlock.muse.w35.clause.019"] = {
		"Firmo in piccolo, attaccando il nome all'ultima riga, così sotto non viene ad abitarci niente.",
		"La mia firma finisce come un coperchio sbattuto.",
	},
	["cls.warlock.muse.w35.clause.020"] = {
		"firma l'aria con due tratti svelti, la guarda male, e ci tira sopra una riga.",
		"si esercita a firmare sul palmo della mano, finché il nome non sembra più di nessuno.",
		"soffia piano su un inchiostro che non c'è, per puro scrupolo.",
	},
	["cls.warlock.muse.w35.clause.021"] = {
		"Non sai leggere? Fattelo leggere due volte, e bada a dove corrono.",
		"Una croce è una firma come si deve. Tra chi firma con la croce ci sono meno bugiardi.",
	},
	["cls.warlock.muse.w35.clause.022"] = {
		"C'è sempre una riga lasciata in bianco, per dopo. Dopo, a riempirla, è la mano di un altro.",
		"Le righe in bianco le sbarro. Tutte.",
	},
	["cls.warlock.muse.w35.clause.023"] = {
		"Un contadino vuole una settimana per pensare a un affitto, e neanche un istante per giocarsi la vacca su una rana.",
		"Sputo nel palmo, stretta di mano, una vacca contro una rana. Niente sigilli, niente scrivano, e nessuno contesta mai. Dovrei studiare le rane.",
	},
	["cls.warlock.muse.w35.clause.024"] = {
		"Scommetto una moneta di rame, mai di più. Non punto niente che potrebbe sentire la mia mancanza.",
		"Una moneta di rame a chi sa ripetere parola per parola la sua ultima promessa.",
	},
	["cls.warlock.muse.w35.clause.025"] = {
		"lancia in aria una moneta immaginaria, la schiaccia sul dorso della mano, e pretende la rivincita.",
		"propone a nessuno in particolare una scommessa molto onesta, ci riflette, e rifiuta.",
	},
	["cls.warlock.muse.w35.clause.026"] = {
		"Prometti a una bambina un cavallo di legno, e sei davanti al giudice più severo che ci sia. Le buone intenzioni non contano: lei ascoltava.",
		"I bambini tengono gli archivi migliori. Niente carta, niente inchiostro, e dopo un mese ti citano parola per parola, rifacendoti la voce.",
	},
	["cls.warlock.muse.w35.clause.027"] = {
		"Di' presto a un bambino, e hai il tempo di un biscotto.",
		"Mai promettere un cucciolo per far finire una lite. La lite passa, il cucciolo resta.",
		"Per un bambino, forse è un sì col cappello.",
	},
	["cls.warlock.muse.w35.clause.028"] = {
		"Sputare, saltare su un piede, giurare sullo scarabeo. Come rito regge: è breve, tutti sanno le parole, e la penitenza è chiara.",
		"Ho trovato formule vincolanti in libri vecchissimi. Nessuna stringe come quella che due bambini giurano su uno scarabeo.",
	},
	["cls.warlock.muse.w35.clause.029"] = {
		"Vietato portare capre al piano di sopra, diceva un cartello. Dietro ogni regola strana c'è un episodio che mi spiace di aver perso.",
		"Vietato sputare. Quindi qualcuno sputava, e tanto da meritarsi la vernice.",
		"I divieti sono impronte. Segui a ritroso il più strano, e in fondo trovi un uomo ben preciso.",
	},
	["cls.warlock.muse.w35.clause.030"] = {
		"Vietato ai cani, scrivono. Su tutto il resto, tacciono.",
		"Non toccare. Non toccare cosa? Chi dipinge cartelli non finisce mai il pensiero.",
	},
	["cls.warlock.muse.w35.clause.031"] = {
		"ripassa poche righe su un foglietto spiegazzato e si blocca a una virgola, come davanti a un torto personale.",
		"sposta una virgola con la punta dell'unghia, rilegge il foglietto da capo, e la rimette dov'era.",
	},
	["cls.warlock.muse.w35.clause.032"] = {
		"Presto. A breve. A tempo debito. Mi mettono in mano una manciata di fumo e vogliono la firma per ricevuta.",
		"Uno di questi giorni: quale, di preciso?",
		"Come d'accordo, scrivono. D'accordo quando? Chi? Due parole, e quante porte aperte.",
	},
	["cls.warlock.muse.w35.clause.033"] = {
		"Non ditemi presto. Datemi un numero su cui possa arrabbiarmi.",
		"Praticamente fatto vuol dire che non è fatto.",
	},
	["cls.warlock.muse.w35.clause.034"] = {
		"La parola ragionevole andrebbe tenuta alla catena. Falla entrare in un accordo e si mangia i mobili.",
		"E così via: una casa senza tetto.",
	},
	["cls.warlock.muse.w35.clause.035"] = {
		"La torta era tremenda. Ho detto che una così non l'avevo mai mangiata. Il cuoco era felice, e ogni parola reggerebbe davanti a un magistrato.",
		"A cena le persone precise sono una calamità. Come sto, mi chiedono, e io comincio dalle scarpe.",
		"Bei bottoni, ho detto. E intendevo i bottoni.",
	},
	["cls.warlock.muse.w35.clause.036"] = {
		"Di certi stufati dico che sono memorabili. Confermo la parola.",
		"Bugie non ne dico. Al massimo smetto di parlare un po' prima.",
	},
	["cls.warlock.muse.w35.clause.037"] = {
		"si stringe la destra con la sinistra, come due parti che non si fidano del tutto l'una dell'altra.",
		"aggancia un mignolo all'altro, dà uno strattone, e a quanto pare la cosa è giurata.",
		"si guarda le mani intrecciate, e cerca di capire quale delle due ha promesso.",
	},
	["cls.warlock.muse.w35.clause.038"] = {
		"comincia una promessa, sente dove va a parare, e la finisce come domanda.",
		"sta per dire sempre, assaggia la parola, e ripiega su di solito.",
	},
	["cls.warlock.muse.w35.clause.039"] = {
		"Dura per sempre, dice chi vende. Conosco creature che lo prenderebbero in parola.",
		"Come nuovo si dice soltanto della roba vecchia.",
	},
	["cls.warlock.muse.w35.clause.040"] = {
		"Leggilo ad alta voce. Se a metà ti vergogni, cambia la metà.",
		"Se per firmare ti serve un secondo bicchiere, non firmare.",
		"Quello che mi leggono troppo in fretta, me lo faccio rileggere adagio.",
	},
	["cls.warlock.muse.w35.clause.041"] = {
		"Prova a spiegare a un demone perché hai aspettato mezza giornata un amico che se n'era scordato. Ti chiede solo chi ha vinto.",
		"Una promessa da cui non guadagna nessuno: i demoni cercheranno il trucco fino alla fine del mondo. Avevo detto: ci sarò. Il trucco è questo.",
	},
	["cls.warlock.muse.w35.clause.042"] = {
		"prova un sorriso cortese, ci trova dentro una condizione, e lo ritira.",
		"indossa un sorriso gentile e se lo toglie a rate.",
		"sorride con garbo a nessuno, e aspetta il conto.",
	},
	["cls.warlock.muse.w35.clause.043"] = {
		"alza la mano per giurare, si accorge che è quella sbagliata, e ricomincia.",
		"borbotta un giuramento con la cura di un fabbro che fa serrature: prova ogni parola due volte, prima di farla scattare.",
		"alza due dita per giurare, poi ne abbassa uno. Mezzo giuramento.",
	},
	["cls.warlock.muse.w35.clause.044"] = {
		"aggiunge una riga a un elenco cortissimo, poi ne cancella due.",
		"scrive una sola parola su un pezzetto di carta: no. La sottolinea. La sottolinea meglio.",
		"mette un punto fermo a qualcosa, calcando.",
	},
	["cls.warlock.muse.w35.cuff.001"] = {
		"stacca la manica dal braccio. Quella torna subito ad appiccicarsi, crepitando.",
		"sfiora un polsino con l'altro e ci rimedia una scossa piccola piccola.",
		"si scolla la stoffa dal ginocchio, e quella cede con una fila di scoppiettii secchi.",
	},
	["cls.warlock.muse.w35.cuff.002"] = {
		"fa per toccare la fibbia della cintura, si ferma e ci appoggia prima una nocca. La scossa se la prende la nocca.",
		"alla fibbia concede prima una nocca. I polpastrelli, semmai, dopo.",
		"si ritrae da una fibbia prima che morda.",
	},
	["cls.warlock.muse.w35.cuff.003"] = {
		"scaccia un bioccolo di lana da una manica. Quello fa il giro e si posa sull'altra.",
		"leva la lanugine da una manica che scoppietta, e quella resta attaccata alle dita e non vuole saperne di cadere.",
		"perde una breve guerra contro un pelucco.",
	},
	["cls.warlock.muse.w35.cuff.004"] = {
		"si controlla l'orlo tutt'intorno, palmo a palmo, in cerca di una strisciata di gesso.",
		"guarda l'orlo davanti e dietro, poi lo batte, e ne esce uno sbuffo chiaro di gesso.",
		"spolvera il gesso dall'orlo, poi dalla mano.",
	},
	["cls.warlock.muse.w35.cuff.005"] = {
		"raccoglie la veste contro le gambe prima di voltarsi, come fa chi una volta ha spazzato via il proprio gesso.",
		"solleva l'orlo di due dita: poche per il fango, giuste giuste per una riga di gesso.",
	},
	["cls.warlock.muse.w35.cuff.006"] = {
		"rovescia una tasca: un grumo di fuliggine, uno spillo storto, un mozzicone di candela. Rimette tutto dentro, nello stesso ordine.",
		"si vuota una tasca nel palmo, quasi solo briciole di cera, e con grande attenzione ce le riversa.",
		"trova in tasca il bottone di uno sconosciuto.",
	},
	["cls.warlock.muse.w35.cuff.007"] = {
		"infila in tasca la mano, poi anche mezzo avambraccio, e guarda la tasca con un certo stupore.",
		"tasta il fondo di una tasca, incontra qualcosa, e ritira la mano piuttosto adagio.",
		"trova una tasca più calda di quanto una tasca abbia diritto di essere, e passa all'altra.",
	},
	["cls.warlock.muse.w35.cuff.008"] = {
		"confronta i pollici: uno pulito, uno color prugna vecchia. Sopra ci mette quello pulito.",
		"intreccia le mani in modo che le dita macchiate restino sotto.",
		"nasconde il pollice macchiato nel pugno pulito.",
	},
	["cls.warlock.muse.w35.cuff.009"] = {
		"passa in rassegna le macchie sulle dita: fuliggine, inchiostro, fuliggine, e una che guarda molto più a lungo.",
		"strofina una nocca annerita, con il solo risultato di spostare il nero un po' più in là.",
	},
	["cls.warlock.muse.w35.cuff.010"] = {
		"fa scorrere il pollice all'interno della cintura finché non ritrova la fibbia. Chiusa, tutta quanta.",
		"segue con un dito il giro della cintura, per intero, in cerca di interruzioni.",
		"controlla che la cintura faccia il cerchio completo, con uno scrupolo che alle cinture tocca di rado.",
	},
	["cls.warlock.muse.w35.cuff.011"] = {
		"si liscia il petto, si aggiusta il colletto, e per un attimo somiglia al ritratto di qualcuno pagato meglio.",
		"si risvolta i polsini della stessa identica misura, destro e sinistro, e poi li accosta per verificare.",
	},
	["cls.warlock.muse.w35.cuff.012"] = {
		"sistema la manica in modo che il rammendo resti all'interno, muove il braccio, e deve ricominciare da capo.",
		"tiene il gomito premuto su una toppa.",
	},
	["cls.warlock.muse.w35.cuff.013"] = {
		"si guarda le unghie a braccio teso: cinque presentabili, cinque prove a carico.",
		"si leva una mezzaluna di fuliggine da sotto un'unghia, servendosi dello spigolo di un'altra.",
		"si morde un'unghia, sente l'inchiostro, e smette.",
	},
	["cls.warlock.muse.w35.cuff.014"] = {
		"pareggia un'unghia scheggiata sul lato ruvido della fibbia, poi la prova sulla manica per sentire se tira i fili.",
		"si lima l'unghia del pollice sulla fibbia, a colpetti brevi, finché non si impiglia più da nessuna parte.",
	},
	["cls.warlock.muse.w35.cuff.015"] = {
		"prende un filo che pende, riflette su cosa potrebbe tenere insieme, e lo lascia stare.",
		"segue con dito sospettoso un filo lento lungo la cucitura e lo rimbocca nel punto da cui era uscito.",
		"annoda un filo ribelle al suo bottone. Di lì non si muove più.",
	},
	["cls.warlock.muse.w35.cuff.016"] = {
		"si cerca con le dita, sotto il colletto, l'ago che tiene appuntato lì, come altri cercano un portafortuna.",
		"controlla che l'ago sotto il colletto abbia ancora il suo filo, e avvolto nel verso giusto.",
	},
	["cls.warlock.muse.w35.cuff.017"] = {
		"si tira su il colletto, si sorprende ad avere un aspetto sinistro, e lo riabbassa.",
		"prova il colletto alto, poi basso, poi alto da una parte sola, il che non giova a nessuno.",
	},
	["cls.warlock.muse.w35.cuff.018"] = {
		"stacca dalla manica una goccia di cera secca. Viene via intera, come un piccolo sigillo.",
		"raschia la cera da un polsino con l'unghia e si mette in tasca la scaglietta. Non si butta niente.",
	},
	["cls.warlock.muse.w35.cuff.019"] = {
		"si appoggia la mano sull'avambraccio, dal pollice al mignolo, e prende a memoria una misura.",
		"misura la manica a spanne, due volte, e ottiene due risultati diversi.",
	},
	["cls.warlock.muse.w35.cuff.020"] = {
		"si rimbocca le maniche fino al gomito, come la gente prudente vicino a una fiamma, non ne vede nessuna, e le tira giù.",
		"si tasta spalle, maniche e orlo, come chi si cerca addosso le scintille.",
	},
	["cls.warlock.muse.w35.cuff.021"] = {
		"L'orlo va a tre dita da terra. A due, cancelli il tuo stesso cerchio. A quattro, ti si vedono le calze.",
		"I miei orli li decide il gesso. Chi trascina la stoffa su una riga chiusa l'ha già aperta, con tanto garbo, a chiunque.",
	},
	["cls.warlock.muse.w35.cuff.022"] = {
		"Un orlo si legge come gli anelli di un tronco. Fango, cera, cenere, fango. La riga chiara è stata una buona settimana.",
		"Lo strascico è per chi il gesso lo fa tracciare a un altro.",
	},
	["cls.warlock.muse.w35.cuff.023"] = {
		"Cuci due piombini nell'orlo. La stoffa che cade dritta non va mai a trovare le candele.",
		"Piombo nell'orlo. Così sta dove lo metti.",
	},
	["cls.warlock.muse.w35.cuff.024"] = {
		"Contenuto della tasca sinistra, a memoria: spago, un bottone, altro spago, una chiave che non apre niente, una cosa che una volta era pane.",
		"Spago non ne ho mai comprato. E allora tutto questo da dove arriva?",
		"Le tasche si riempiono da sole. Io mi limito a sorvegliare.",
	},
	["cls.warlock.muse.w35.cuff.025"] = {
		"Rammendo prima le tasche e poi i gomiti. Da un gomito, al massimo, entra il freddo.",
		"Un buco in tasca è un'uscita.",
	},
	["cls.warlock.muse.w35.cuff.026"] = {
		"In quella tasca la mano non ce la mettere. No, non morde niente. È che appiccica.",
		"Due mozziconi di candela e una caramella al miele, nella stessa tasca. Adesso sono una cosa sola.",
	},
	["cls.warlock.muse.w35.cuff.027"] = {
		"Ci sarà pure un'inclinazione del cappuccio che dice: ho solo freddo. Io non l'ho mai trovata.",
		"I cappelli a punta sono dei maghi, i teschi degli sciocchi. A me restano i cappucci, e col cappuccio hanno tutti l'aria colpevole.",
		"Cappuccio su, minaccia. Giù, torcicollo.",
	},
	["cls.warlock.muse.w35.cuff.028"] = {
		"La tesa raccoglie la cera, il cappuccio le dicerie. Regolati, quando scegli il cappello.",
		"Se proprio vuoi il cappuccio, lascia scoperta la bocca. A una bocca che si vede la gente perdona molto.",
	},
	["cls.warlock.muse.w35.cuff.029"] = {
		"Coi guanti ho la zeppola. Le consonanti le fanno le dita.",
		"Metà del mio vocabolario sta nelle nocche.",
	},
	["cls.warlock.muse.w35.cuff.030"] = {
		"I guanti non sono per eleganza. Sono perché tu prenda il bicchiere, quando te lo porgo.",
		"I guanti li metterei a cena, mai sul lavoro. È a cena che la gente fissa le mani.",
	},
	["cls.warlock.muse.w35.cuff.031"] = {
		"Ma la cenere come ci entra, in uno stivale allacciato?",
		"Cera di candela nello stivale sinistro. Di candele a quell'altezza non ho memoria.",
	},
	["cls.warlock.muse.w35.cuff.032"] = {
		"Suole di feltro, se lavori col gesso. I chiodi scrivono lettere per conto loro.",
		"Suole morbide. I chiodi sanno scrivere.",
	},
	["cls.warlock.muse.w35.cuff.033"] = {
		"Dallo specchio me ne vado sempre per {g:primo|prima}.",
		"Agli specchi mi avvicino di lato. È buona educazione dare al riflesso il tempo di prepararsi.",
		"Colletto, denti, e poi quello che ho alle spalle. Allo specchio guardo in quest'ordine, per orgoglio.",
	},
	["cls.warlock.muse.w35.cuff.034"] = {
		"Ho un riflesso del tutto normale. Ne avrei preferito uno più generoso.",
		"La gente si aspetta che il mio specchio sia vuoto. Magari. Ci sono io, col colletto storto.",
	},
	["cls.warlock.muse.w35.cuff.035"] = {
		"Mi diano pure della canaglia, mi diano del pericolo pubblico. Ma guai a chi dice che vesto male.",
		"Che abbiano paura di me, lo sopporto. Che ce l'abbiano mentre porto una giacca tagliata male, molto meno.",
	},
	["cls.warlock.muse.w35.cuff.036"] = {
		"Il viola nasconde la fuliggine. Tutto qui il mistero.",
		"Il nero fa vedere tutto: cera, cenere, farina, il gatto di qualcuno. Chi ha vestito di nero gli stregoni non faceva il bucato.",
	},
	["cls.warlock.muse.w35.cuff.037"] = {
		"Unghie corte. Chi dipinge gli stregoni con gli artigli non ha mai dovuto girare una pagina sottile.",
		"Le unghie lunghe fanno scena. Poi si impigliano nella carta, nella lana, e nell'unico gesto che non deve impigliarsi.",
	},
	["cls.warlock.muse.w35.cuff.038"] = {
		"I punti mi vengono storti. I nodi tengono.",
		"Cucio male e annodo benissimo. Nessun sarto indovinerebbe il perché, e io lascio che se lo chieda.",
	},
	["cls.warlock.muse.w35.cuff.039"] = {
		"Non toccare la manica. E va bene, toccala. Te l'avevo detto.",
		"Se scoppietto, è la lana. Perlopiù.",
	},
	["cls.warlock.muse.w35.cuff.040"] = {
		"Una pietra della salute tiene calda la tasca, più o meno come una patata al forno. Non sederti su nessuna delle due.",
		"Basta sedersi una volta su una pietra della salute, e poi le tasche si scelgono con più attenzione.",
	},
	["cls.warlock.muse.w35.cuff.041"] = {
		"Chi fa piovere fuoco dovrebbe possedere un cappello.",
		"Far piovere fuoco, che meraviglia. Nessuno dice mai come ti riduce le spalle della giacca.",
	},
	["cls.warlock.muse.w35.cuff.042"] = {
		"La veste la appendo girata verso il muro. È solo stoffa. Stoffa con una forma dentro cui sono {g:stato|stata} in piedi per ore.",
		"La veste la piego. Appesa, aspetta.",
	},
	["cls.warlock.muse.w35.debt.001"] = {
		"Ho fatto del bene a una persona e non gliel'ho detto. Sta lì come una moneta sotto il pavimento: non serve a nessuno, e io ci penso di continuo.",
		"I favori più belli sono quelli senza firma, mi dicono. E allora perché vorrei tanto una ricevuta?",
		"Nessuno sa che c'è la mia mano. L'ho verificato due volte, e un po' ci resto male.",
	},
	["cls.warlock.muse.w35.debt.002"] = {
		"Se offro aiuto, sul sorriso non garantisco.",
		"Porto volentieri i pesi degli altri. Le lamentele sono comprese, senza supplemento.",
	},
	["cls.warlock.muse.w35.debt.003"] = {
		"prova una richiesta a bassa voce, la accorcia di metà, e a quanto pare la trova ancora troppo grande.",
		"borbotta tre versioni della stessa domanda cortese, una più corta dell'altra, finché rimane soltanto per favore.",
	},
	["cls.warlock.muse.w35.debt.004"] = {
		"Il mio cappotto lo presto a chiunque. Basta che non mi si giuri di riportarlo.",
		"Soldi non ne presto. O regalo, o dico di no.",
	},
	["cls.warlock.muse.w35.debt.005"] = {
		"Nessuno ride alle mie battute quanto uno che mi deve cinque monete d'argento.",
		"E come sta, quello delle mie cinque monete d'argento? Benissimo, pare. Ha gli stivali nuovi.",
	},
	["cls.warlock.muse.w35.debt.006"] = {
		"Il conto alla locanda è l'unico debito che cresce mentre ridi.",
		"Ammiro gli osti che segnano i conti col gesso. Basta una manica umida, e quaranta persone sono libere.",
		"Quaranta nomi su una lavagna, e tra loro e la libertà un gomito maldestro.",
	},
	["cls.warlock.muse.w35.debt.007"] = {
		"Segna sul mio conto: che modo garbato per dire che non ho un soldo.",
		"Io pago a bicchiere. Niente sorprese.",
	},
	["cls.warlock.muse.w35.debt.008"] = {
		"Un buon mi dispiace finisce lì. Io ho sempre pronta una seconda parte, e quella rovina la prima.",
		"Ho sbagliato io: tre parole. Un rito è più facile.",
	},
	["cls.warlock.muse.w35.debt.009"] = {
		"si accanisce su un pezzetto di carta con un mozzicone di carboncino: cancella una giustificazione dopo l'altra, finché rimane solo scusa.",
		"piega in quattro, poi in otto, delle scuse scritte a metà, quasi che così pesassero meno.",
	},
	["cls.warlock.muse.w35.debt.010"] = {
		"Devo delle scuse a una persona, e ci si è posata sopra tanta polvere che dovrei cominciare scusandomi per la polvere.",
		"Quand'è che diventa troppo tardi per chiedere scusa? Continuo a domandarmelo, e intanto si fa più tardi.",
		"Le scuse in ritardo portino almeno una torta.",
	},
	["cls.warlock.muse.w35.debt.011"] = {
		"Nessuno mi ha sentito promettere. Lo so, lo so: ho sentito io.",
		"Una promessa senza testimoni pesa quanto le altre. Ho cercato a lungo una bilancia che dicesse il contrario.",
	},
	["cls.warlock.muse.w35.debt.012"] = {
		"Una vicina regala all'altra un vaso di prugne. Il vaso torna indietro pieno di marmellata. Le nipoti vanno avanti tuttora, e nessuna osa smettere.",
		"Ci sono case che si rimandano la stessa teglia da una generazione. Prova a chiedere chi è in vantaggio: sbiancano.",
		"Il piatto reso vuoto è scortesia. Reso pieno, non ne esci più.",
	},
	["cls.warlock.muse.w35.debt.013"] = {
		"Se proprio devi farmi un regalo, che sia roba da mangiare. Almeno non resta lì su una mensola a fissarmi.",
		"I regali più grossi di una cipolla mi preoccupano.",
	},
	["cls.warlock.muse.w35.debt.014"] = {
		"I libri che ho prestato non sono persi. Vivono in casa d'altri e hanno smesso di chiedere di me.",
		"Un libro in prestito da un anno ormai risponde a un altro nome.",
	},
	["cls.warlock.muse.w35.debt.015"] = {
		"Dopo due anni nella rimessa di un altro, una scala è di famiglia. Non richiederla indietro: chiedi come sta.",
		"Una buona pentola non si presta. Si saluta.",
	},
	["cls.warlock.muse.w35.debt.016"] = {
		"si tasta una tasca, poi l'altra, e a poco a poco sembra ricordare di averlo prestato.",
		"si fruga in ogni piega dei vestiti, e intanto cresce il sospetto verso una persona assente.",
	},
	["cls.warlock.muse.w35.debt.017"] = {
		"Condonare i soldi è un attimo. Poi restano da perdonare le scuse, e lì ci vuole di più.",
		"Ci ho messo una pietra sopra? Mezza. L'altra metà di me ricorda la cifra fino all'ultima moneta di rame.",
		"Ho condonato a una persona una sommetta. Che statura mi sentivo, e che imbarazzo subito dopo.",
	},
	["cls.warlock.muse.w35.debt.018"] = {
		"Quando condono un debito, dimentico la cifra. Se non ci riesco, dimentico di chi era.",
		"È già saldato, dico, e li mando a casa. Da chi, non è affar loro.",
	},
	["cls.warlock.muse.w35.debt.019"] = {
		"strappa un foglietto in tanti quadratini uguali, e a guardare le spalle, se n'è andato un peso della stessa misura.",
		"cancella col pollice una cifra segnata a gesso sul polsino, e la sbavatura vale come saldo.",
	},
	["cls.warlock.muse.w35.debt.020"] = {
		"Sei amici, un conto solo. Quello che ha bevuto acqua si è fatto molto silenzioso.",
		"Arriva il conto, e tutti scoprono di avere stivali interessantissimi.",
		"Vuoi conoscere la gente? Gli assedi vanno per le lunghe. Mettine sei davanti a un conto da pagare.",
	},
	["cls.warlock.muse.w35.debt.021"] = {
		"Se prendo la zuppa, pago la zuppa. Dell'oca altrui non intendo parlare.",
		"In parti uguali, dice quello che ha mangiato l'oca.",
	},
	["cls.warlock.muse.w35.debt.022"] = {
		"Quando dico grazie, è tutto lì: non c'è una seconda pagina.",
		"Non dirlo nemmeno, rispondo. In senso letterale.",
		"Ripagatemi con un grazie. Una capra non saprei dove metterla.",
	},
	["cls.warlock.muse.w35.debt.023"] = {
		"Ho rifatto i conti tre volte, e avanza una moneta di rame. Se mancasse, pazienza. Ma questa è di qualcuno.",
		"Una moneta di troppo. Dovrebbe farmi piacere, e invece mi sta in testa come un estraneo sulle scale.",
	},
	["cls.warlock.muse.w35.debt.024"] = {
		"scrive col gesso una piccola somma sulla manica, la ricontrolla a rovescio, e se ne fida ancora meno.",
		"fa una lunga somma muovendo appena le labbra, e arriva in fondo con la faccia di una persona derubata di una sola moneta.",
	},
	["cls.warlock.muse.w35.debt.025"] = {
		"Anche le coppie tengono i conti: chi è andato a prendere l'acqua, chi ha chiesto scusa per ultimo. Quelle felici sono solo negate per l'aritmetica.",
		"Due buoni amici si credono in debito tutti e due.",
	},
	["cls.warlock.muse.w35.debt.026"] = {
		"Le promesse che faccio a me sono scritte male. Niente data, niente testimoni, e chi riscuote è la stessa persona che paga.",
		"Avevo giurato di scrivere più lettere. Giurato a chi? A me. E io mi perdono sempre.",
	},
	["cls.warlock.muse.w35.debt.027"] = {
		"Leggi qualche testamento e sui cucchiai non ridi più. Due sorelle possono tacere mezza vita per un cucchiaio.",
		"Per la fattoria non litiga nessuno: quella è scritta. Si litiga per il paiolo, che era stato promesso a tutti.",
	},
	["cls.warlock.muse.w35.debt.028"] = {
		"Chi ti ha fatto il prestito muore, eredi non ce ne sono, e il debito è ancora lì. Io pianterei un albero, credo. Una cosa lenta da restituire.",
		"Chi si paga, quando non c'è più nessuno da pagare? Nessuno non può essere. Mi rifiuto di crederlo.",
	},
	["cls.warlock.muse.w35.debt.029"] = {
		"C'è chi mi deve una gentilezza, e scopro che non la rivoglio. Mi piace saperla in giro, come una finestra accesa.",
		"Avere un credito è uno strano conforto. C'è un estraneo che spera di non rivedermi mai, e quindi mi pensa più di chi mi vuol bene.",
	},
	["cls.warlock.muse.w35.debt.030"] = {
		"Ho rifatto un bel pezzo di strada per restituire un ago. Un ago. Alla donna ho detto che passavo di lì.",
		"A lei quell'ago non sarebbe mancato mai. A me sì, ed è ridicolo: mica era mio.",
	},
	["cls.warlock.muse.w35.debt.031"] = {
		"Chi vuole una maledizione la chiede come un prestito: di corsa, e senza pensare a come si restituisce.",
		"Maledicilo, dice il tale. Volentieri: scrivi il suo nome, il tuo e il motivo. Si fermano sempre al motivo.",
		"Tutti vorrebbero maledire il vicino, e nessuno vuole firmare la ricevuta.",
	},
	["cls.warlock.muse.w35.debt.032"] = {
		"Dai a qualcuno una pietra dell'anima e si irrigidisce, cercando di capire a che cosa lo obbliga. A rialzarsi. Il debito è tutto lì.",
		"Quanto ti devo per la pietra dell'anima, mi chiedono. Sprecala, rispondo. Non averne mai bisogno. Invecchia.",
	},
	["cls.warlock.muse.w35.debt.033"] = {
		"Per far arrivare un amico da lontano servono due aiutanti, e tutti e due dicono che non è niente. Erano quattro mani. I nomi me li segno.",
		"Chi esce dal portale si prende i saluti. Io cerco di ringraziare i due che lo tenevano aperto.",
	},
	["cls.warlock.muse.w35.debt.034"] = {
		"si lega un filo al dito per ricordare un debito, e poco dopo è il filo che guarda male.",
		"studia il filo che ha legato al dito, senza la minima idea del perché.",
		"si attorciglia un filo sul pollice. Il debito è tornato in mente, a giudicare dalla fronte; la cifra no.",
	},
	["cls.warlock.muse.w35.debt.035"] = {
		"divide qualcosa per tre, in silenzio, e il resto sembra un'offesa personale.",
		"affetta un conto invisibile in parti uguali, col taglio della mano, e guarda storto l'ultima.",
		"divide per sei, e fa una smorfia.",
	},
	["cls.warlock.muse.w35.debt.036"] = {
		"scaccia qualcosa con due dita: un rancore, a giudicare dalla misura, o un prestito molto piccolo.",
		"apre il pugno sopra il niente, un dito dopo l'altro, e lo lascia aperto.",
		"lascia correre. Ci riesce al terzo tentativo.",
	},
	["cls.warlock.muse.w35.doubt.001"] = {
		"scrive una parola breve all'interno del polsino, la rilegge e ci tira sopra la manica.",
		"fa un nodo al fazzoletto, come chi vuole ricordarsi una cosa, e lo stringe come chi vuole tenerla dentro.",
	},
	["cls.warlock.muse.w35.doubt.002"] = {
		"Le mie lettere più furiose sono di tre pagine, sottolineate, e non partono mai. Ci pulisco il pennino. Lui non saprà mai che figura fa a pagina due.",
		"Scriverla, sottolinearla, bruciarla. Con una candela normale, per cortesia.",
	},
	["cls.warlock.muse.w35.doubt.003"] = {
		"Un mago accende tutte le candele di una tavola, e la gente applaude. Saprei farlo anch'io. Si metterebbero a contare le uscite.",
		"Ai maghi invidio il pane. Non per il sapore. Per come la gente porge il piatto.",
		"A me il piatto non lo porge nessuno.",
	},
	["cls.warlock.muse.w35.doubt.004"] = {
		"Invidio gli smemorati. In un pomeriggio perdono un cappello, una chiave e un rancore, e tornano indietro solo per il cappello.",
		"C'è chi lascia una frase a metà e se ne va a spasso. Io lo guardo come si guardano gli acrobati.",
	},
	["cls.warlock.muse.w35.doubt.005"] = {
		"Uno sciamano chiede con garbo, e l'acqua risponde con garbo. Pensa un po'.",
		"I druidi si sdraiano sotto un cespuglio e si rialzano più saggi. Io leggo una settimana e mi viene il torcicollo.",
	},
	["cls.warlock.muse.w35.doubt.006"] = {
		"applaude pianissimo, due dita contro il palmo, e smette un attimo prima che qualcuno possa crederci.",
		"dice che bello, ma che bello, a nessuno, con la voce di chi morde un limone.",
	},
	["cls.warlock.muse.w35.doubt.007"] = {
		"Nei giorni in cui mi sento un genio, ridisegno a memoria il cerchio peggiore che abbia mai fatto, con tanto di buco. Toglie il lucido che è un piacere.",
		"In un mio vecchio cerchio c'è un vuoto largo un pollice. Torno a trovarlo ogni volta che comincio a dare consigli.",
	},
	["cls.warlock.muse.w35.doubt.008"] = {
		"spiega un foglio, ne legge una riga e lo ripiega con ogni riguardo, come un conto arrivato troppo presto.",
		"tiene il mozzicone di gesso come certa gente tiene il cucchiaio della medicina.",
	},
	["cls.warlock.muse.w35.doubt.009"] = {
		"Lo faccio. Che l'avrei fatto col sorriso, non l'ho mai detto.",
		"E va bene. Però si sappia che ho brontolato.",
		"Devo proprio? Sì. L'ho detto io.",
	},
	["cls.warlock.muse.w35.doubt.010"] = {
		"Datemi qualcosa da evocare, e trovo cento faccende utilissime. I miei stivali non sono mai così puliti come quando c'è un cerchio che aspetta.",
		"Se ho tutti i bottoni cuciti per bene, c'è un nome che dovevo chiamare due giorni fa.",
		"Stivali puliti. Che cosa sto rimandando?",
	},
	["cls.warlock.muse.w35.doubt.011"] = {
		"comincia una parola lunga, la abbandona alla seconda sillaba e lucida un bottone che brillava già.",
		"si sistema una manica, poi l'altra, poi la prima, come un invitato che non ha fretta di bussare.",
	},
	["cls.warlock.muse.w35.doubt.012"] = {
		"C'è una pagina a cui non metto mai il segno. Una parte di me spera di non trovarla.",
		"Quella pagina il pollice la salta da solo. È un pollice sveglio, e vorrei sapere da che parte sta.",
	},
	["cls.warlock.muse.w35.doubt.013"] = {
		"Ancora un capitolo. Tre parole, e nessuno da oltre il cerchio ha mai dovuto suggerirmele.",
		"Ancora una pagina, ancora una candela, ancora un tentativo. Finisce con la cera su tutt'e due le maniche e la stessa domanda dell'inizio.",
	},
	["cls.warlock.muse.w35.doubt.014"] = {
		"Quante schegge bastano? Una per il bisogno, una per i guai. Dalla terza in poi le sto solo ammirando.",
		"Una borsa piena dovrebbe chiudere il discorso. Poi guardo due che litigano e mi sorprendo a pensare: una ci starebbe.",
	},
	["cls.warlock.muse.w35.doubt.015"] = {
		"L'ultimo. L'ultimo davvero. Quello di prima era una prova.",
		"Ne faccio uno e ho finito. Scrivilo, e più tardi fammelo leggere.",
		"Uno solo. Tu non hai sentito.",
	},
	["cls.warlock.muse.w35.doubt.016"] = {
		"rimette il tappo a una boccetta, poi lo preme una seconda volta, con tutto il pollice.",
		"infila un cartoccio in una tasca, lo tira fuori, lo soppesa sul palmo e lo trasferisce in una tasca più profonda.",
	},
	["cls.warlock.muse.w35.doubt.017"] = {
		"Il rimpianto arriva con le misure precise: una porta a sei passi, una frase di quattro parole, e io che sto in silenzio.",
		"Non sono mai le grandi faccende. È una faccia sulla soglia che aspetta una parola, e io tutto il tempo alle prese con un bottone.",
	},
	["cls.warlock.muse.w35.doubt.018"] = {
		"Avere ragione, ad alta voce, davanti ai figli di un uomo. Conosco parecchi modi per disfare una cosa, e per quella nessuno.",
		"Ragione su tutta la linea, e pagherei per aver avuto torto, e a voce più bassa.",
	},
	["cls.warlock.muse.w35.doubt.019"] = {
		"C'è una scusa che mi è quasi venuta bene. Solo che dentro ci si infila sempre un 'però'.",
		"Mi dispiace. No, non con te. La sto provando, per vedere come mi sta.",
		"È così corto, 'scusa'. Com'è che pesa tanto?",
	},
	["cls.warlock.muse.w35.doubt.020"] = {
		"mormora le due parti di una vecchia conversazione, e sulla propria ci mette più tempo.",
		"si ferma a metà di un polsino da allacciare, come se qualcuno avesse appena pronunciato un nome.",
	},
	["cls.warlock.muse.w35.doubt.021"] = {
		"Il mestiere sa far arrivare una cosa dall'altro capo del Nether, e non sa far tornare indietro una frase. Ho guardato alla effe, poi a tutte le altre lettere.",
		"Se potessi richiamare qualcosa, da qualunque distanza, sarebbero più o meno nove parole.",
	},
	["cls.warlock.muse.w35.doubt.022"] = {
		"A leggere come furono aperte le porte peggiori, di ambizione non parla quasi nessuno. Scrivono che era un pomeriggio lungo, noioso, e che il libro era lì.",
		"Qualcuno si è rovinato per la gloria. La folla dietro non aveva niente da fare fino a cena.",
	},
	["cls.warlock.muse.w35.doubt.023"] = {
		"Mi chiedo solo che cosa succederebbe se. Lo conosco, quel 'se'. Porta il berretto da studioso e nasconde il gesso dietro la schiena. Gli metto in mano una scopa.",
		"Che cosa succederebbe se? Prima spazza per terra, poi ne parliamo.",
	},
	["cls.warlock.muse.w35.doubt.024"] = {
		"I complimenti mi passano attraverso come una moneta in una tasca bucata. La sento cadere, e poi per un'ora guardo per terra.",
		"Mi arriva un 'ben fatto', e io lo giro per vedere cosa c'è scritto dietro.",
	},
	["cls.warlock.muse.w35.doubt.025"] = {
		"Molto gentile. Adesso la seconda metà della frase, per favore.",
		"Ripetilo più piano, e spiegami a cosa serve.",
		"Grazie. Che cosa vuoi?",
	},
	["cls.warlock.muse.w35.doubt.026"] = {
		"Se mi danno del genio controllo la borsa. Se qualcuno mi dice che ho pazienza, gli porto il baule fino alla provincia accanto.",
		"Quando mi dicono che faccio paura, alzo le spalle. Quando mi dicono che ci so fare coi bambini, non ho difese.",
		"Pazienza, hanno detto. Io. È la fine.",
	},
	["cls.warlock.muse.w35.doubt.027"] = {
		"riceve un complimento immaginario, lo scaccia con la mano, e guarda di sottecchi dov'è caduto.",
		"si passa una mano sulla nuca, nel punto in cui a quanto pare atterrano i complimenti.",
	},
	["cls.warlock.muse.w35.doubt.028"] = {
		"Tre buone ragioni che arrivano insieme, tutte vestite bene. Quella onesta viene da sola, e un po' in ritardo.",
		"So perorare benissimo, e come giudice mi lascio incantare. Perciò, quando l'arringa è bella, la risposta è no.",
		"Troppo ben argomentato. No.",
	},
	["cls.warlock.muse.w35.doubt.029"] = {
		"Tengo un elenco delle volte che era soltanto per questa volta. Sono a pagina due.",
		"Il 'solo per stavolta', da me, ha una mensola tutta sua. E la mensola comincia a piegarsi.",
	},
	["cls.warlock.muse.w35.doubt.030"] = {
		"Non discutere con me. Lo sto già facendo io, e sono in vantaggio.",
		"Ho sentito le due campane. Le suono io tutt'e due, e a nessuna presterei un rame.",
		"Mi sono {g:convinto|convinta}. Brutto segno.",
	},
	["cls.warlock.muse.w35.doubt.031"] = {
		"Me ne accorgo dalle parole. Una sbirciata diventa ricerca, un rancore diventa principio. Quando il mio vocabolario si mette il cappotto buono, gli chiedo dove va.",
		"Appena una cosa la chiamo 'ricerca', dovrei mettermi le mani in tasca.",
	},
	["cls.warlock.muse.w35.doubt.032"] = {
		"discute una causa borbottando, la perde, e a quanto pare pretende l'appello.",
		"soppesa qualcosa di invisibile nei due palmi, li trova pari, e da una parte preme appena col pollice.",
	},
	["cls.warlock.muse.w35.excuse.001"] = {
		"Una risposta deve uscire un po' impacciata. Quella liscia suona già detta, e infatti lo è.",
		"Le buone scuse hanno un buco, lasciato apposta. Trovato quello, la gente smette di scavare.",
		"Un dettaglio inutile ci vuole sempre: un cugino, un mulo, una rapa andata a male. La verità è disordinata.",
	},
	["cls.warlock.muse.w35.excuse.002"] = {
		"ripassa a labbra mute un discorsetto, storce il naso alla seconda frase e riattacca con una faccia più scialba.",
		"si fa una domanda a mezza voce, e si risponde con una voce appena diversa.",
	},
	["cls.warlock.muse.w35.excuse.003"] = {
		"Che faccio? Viaggio, leggo, pago puntuale. Quale delle tre ti preoccupa?",
		"Il mio lavoro? Perlopiù aspetto che qualcosa finisca di bruciare. Diciamo cucina. Diciamolo.",
		"Tengo una corrispondenza. Con chi sta molto lontano.",
	},
	["cls.warlock.muse.w35.excuse.004"] = {
		"dice 'è solo inchiostro' a voce alta, a una domanda che nessuno ha fatto, e ha l'aria seccata di averlo detto.",
		"borbotta una scusa, poi la mette via per dopo.",
	},
	["cls.warlock.muse.w35.excuse.005"] = {
		"Tu chiedi, io chiedo a te. Va avanti così, e finirai per raccontarmi delle tue ginocchia.",
		"Quasi tutti parlano più volentieri di quanto ascoltino. Non conosco serratura migliore, ed è gratis.",
	},
	["cls.warlock.muse.w35.excuse.006"] = {
		"Le guardie chiedono dove vai. Gli osti, quanto resti. Soltanto le vecchie chiedono cos'hai lì sulla mano.",
		"Con una guardia sospettosa me la cavo. Una vedova gentile che non ha niente da fare è un altro paio di maniche.",
		"Il pericolo vero è chi vuole soltanto essere gentile.",
	},
	["cls.warlock.muse.w35.excuse.007"] = {
		"Inchiostro. Mallo di noce. Barbabietola. Dipende da chi chiede e dalla stagione.",
		"È barbabietola. È sempre stata barbabietola.",
		"Di' more nel mese sbagliato, e hai chiuso.",
	},
	["cls.warlock.muse.w35.excuse.008"] = {
		"Una bruciatura è un incidente col bollitore. Tre in fila, ben allineate, vogliono un bollitore migliore, o una storia migliore.",
		"Di un buco si può incolpare una scintilla del camino. Sette buchi in cerchio, a distanza regolare, richiedono più talento.",
	},
	["cls.warlock.muse.w35.excuse.009"] = {
		"ripiega una manica, guarda la macchia che così salta fuori, e la rimette giù com'era.",
		"copre una macchiolina con una piega più grande.",
	},
	["cls.warlock.muse.w35.excuse.010"] = {
		"Gesso sulle ginocchia? Sarto. Gesso sui gomiti? Maestro di scuola. Gesso in fronte? Lì, arrangiati.",
		"Ho sentito far passare la polvere di gesso per farina. Funziona finché qualcuno non vuole una pagnotta.",
	},
	["cls.warlock.muse.w35.excuse.011"] = {
		"Dai la colpa agli stivali. Gli stivali non li controlla nessuno.",
		"Formaggio, olio di lampada, cane bagnato: un puzzo onesto copre benissimo quello che onesto non è.",
		"Pesce. Di' che era pesce, con la faccia afflitta.",
	},
	["cls.warlock.muse.w35.excuse.012"] = {
		"Le lavandaie sanno tutto. Se un giorno daranno la caccia a quelli come me, conviene assoldare prima loro, poi le guardie.",
		"A chi ti lava le camicie non si può mentire.",
		"La guardia ti esamina i documenti. La lavandaia ti esamina le maniche, ed è lei che deve preoccuparti.",
	},
	["cls.warlock.muse.w35.excuse.013"] = {
		"Scrivi 'brucia dopo aver letto', e la lettera finirà in un cassetto, legata con un nastro, e poi in mano a una sorella.",
		"Le lettere sicure parlano di quanto costa la lana.",
	},
	["cls.warlock.muse.w35.excuse.014"] = {
		"stende un pezzetto di carta, cancella una parola con molto scrupolo, poi anche le due accanto, per farle compagnia.",
		"strappa un foglietto in due, poi in quattro, e spartisce i pezzi tra due tasche diverse.",
	},
	["cls.warlock.muse.w35.excuse.015"] = {
		"Come si firma una lettera piena di cose taciute? 'Qui tutto bene.' Occupa così poco posto.",
		"Nelle lettere di chi si nasconde si parla sempre del mangiare. Tre righe di minestra al posto della verità.",
	},
	["cls.warlock.muse.w35.excuse.016"] = {
		"Non metterlo per iscritto. E non mettere per iscritto che non l'hai messo per iscritto.",
		"Un codice segreto? Con la mia calligrafia è compreso nel servizio.",
		"La carta parla con chiunque.",
	},
	["cls.warlock.muse.w35.excuse.017"] = {
		"Nelle lettere prudenti un demone diventa 'l'inquilino'. 'L'inquilino fa rumore.' C'è chi ci legge la lagna di un affittacamere. Chi deve capire fa le valigie.",
		"Scrivere 'l'olio per le lampade è arrivato guasto' e intendere tutt'altro. Ammiro chi regge così per pagine intere.",
	},
	["cls.warlock.muse.w35.excuse.018"] = {
		"apre un biglietto pieno di pieghe, lo scorre una volta, e lo richiude più piccolo di prima.",
		"passa l'unghia del pollice sotto il bordo di un foglio piegato, per capire se l'ha già aperto qualcuno.",
	},
	["cls.warlock.muse.w35.excuse.019"] = {
		"Allestimento di cerimonie. Sull'insegna scriverei così.",
		"'Trattative all'estero.' Visto? Non sviene nessuno.",
		"L'ho sentita chiamare 'ospitalità insolita'. Mi piace parecchio.",
	},
	["cls.warlock.muse.w35.excuse.020"] = {
		"Nei salotti buoni lo chiamano 'quel genere di studi', con una piccola pausa prima di 'genere'. Fa tutto la pausa.",
		"Senti come lo dice la gente perbene: 'il tuo... settore'. In quel silenzio ci si potrebbero piantare i cavoli.",
	},
	["cls.warlock.muse.w35.excuse.021"] = {
		"Chiamalo studio, chiamalo mestiere, chiamalo brutto vizio. Tanto arriva lo stesso.",
		"Occultista? Più lettere, stesso odore.",
	},
	["cls.warlock.muse.w35.excuse.022"] = {
		"Ho raccolto undici modi per non dire stregone. Il peggiore è 'persona dotata'.",
		"'Sente le cose lontane', direbbe la zia di qualcuno. E il mestiere sembra un dente che fa male.",
	},
	["cls.warlock.muse.w35.excuse.023"] = {
		"prova una parola a voce alta, poi una più morbida, poi una più morbida ancora, e fa una smorfia a tutte e tre.",
		"pronuncia con cura la parola 'studi', come chi si infila il cappotto di qualcuno più magro.",
	},
	["cls.warlock.muse.w35.excuse.024"] = {
		"Ad arrivarci vicino non è mai la guardia. È il bambino che chiede perché il cerchio ha le scritte.",
		"Si racconta di una capra che mangiò gli appunti di uno stregone in pieno matrimonio. A sospettare qualcosa fu soltanto la capra.",
	},
	["cls.warlock.muse.w35.excuse.025"] = {
		"'Cos'è che brucia?' Ho quattro risposte pronte prima che tu finisca di annusare.",
		"Rumori strani? I tubi. Dove non ci sono tubi, i topi. Dove non ci sono topi, sono io.",
	},
	["cls.warlock.muse.w35.excuse.026"] = {
		"si blocca con una mano in tasca, aspetta, poi la tira fuori vuota e innocentissima.",
		"fa sparire qualcosa di piatto, e di colpo trova interessantissime le proprie unghie.",
		"nasconde una mano dietro la schiena.",
	},
	["cls.warlock.muse.w35.excuse.027"] = {
		"tiene su una faccia innocentissima anche quando non serve più, e solo dopo la lascia cadere.",
		"allenta appena la mascella, come chi si toglie una faccia presa in prestito.",
	},
	["cls.warlock.muse.w35.excuse.028"] = {
		"Gli sbagli grossi ti tradiscono di rado. Ti tradisce una parola nella lingua sbagliata, quando batti l'alluce.",
		"Datti una martellata sul pollice e senti in che lingua imprechi. Mi prenderanno così.",
		"Mi esercito a imprecare con parole normali. È una misura di sicurezza.",
	},
	["cls.warlock.muse.w35.excuse.029"] = {
		"Uno trova un cerchio di cera sulle assi e conclude che era un secchio. A chi conclude che era un secchio voglio un gran bene.",
		"Falli sentire furbi, e la bugia se la raccontano da soli.",
	},
	["cls.warlock.muse.w35.excuse.030"] = {
		"'E il lavoro, come va?' Tranquillo, grazie. Tranquillo.",
		"'Molto da fare?' Mah, le solite consegne. Chi arriva, chi riparte.",
	},
	["cls.warlock.muse.w35.excuse.031"] = {
		"A tavola si lamentano tutti del lavoro: il mugnaio, il bottaio, il contabile. Io ho la lamentela migliore, e mastico.",
		"Vorrei tanto brontolare del mestiere come fanno tutti. 'Mi si è spenta la candela di sinistra, ma ti rendi conto?'",
	},
	["cls.warlock.muse.w35.excuse.032"] = {
		"Il mio mestiere in tre parole: puntualità, pazienza, educazione.",
		"Orari lunghi, clienti strani, mance zero. Un cuoco ti direbbe lo stesso.",
		"Lavoro noioso, davvero. Sotto il tappeto non guardare.",
	},
	["cls.warlock.muse.w35.excuse.033"] = {
		"Chi ti chiede com'è andata vuole una frase sola. Due, se è caduto qualcosa da un carro. Coi carri ormai me la cavo bene.",
		"Nelle chiacchiere basta dare una cosa vera, piccolissima. 'Mi si è bruciato un dito.' Sono contenti, e non hai mentito.",
	},
	["cls.warlock.muse.w35.excuse.034"] = {
		"mette su un'espressione mite e interessata, quella che si usa per gli orti altrui.",
		"prova una risatina di circostanza, due volte, e la seconda pare già più credibile.",
	},
	["cls.warlock.muse.w35.excuse.035"] = {
		"Una bugia è un tetto di paglia: metterlo su costa poco, poi si passa la vita sulla scala.",
		"Zoppica per finta una volta, e ti tocca zoppicare per sempre.",
	},
	["cls.warlock.muse.w35.excuse.036"] = {
		"Al mugnaio quale zio risulta? Quello con la gotta, o quello per mare?",
		"Uno zio inventato va fatto morire presto, altrimenti continuano a chiederti come sta.",
		"Ho sentito di uno stregone che si inventò sei fratelli, e poi gli toccò ricordare sei compleanni.",
	},
	["cls.warlock.muse.w35.excuse.037"] = {
		"Mentire di rado, mentire in piccolo, e segnarsi quale.",
		"Cerco di non dire bugie. C'è troppo da spolverare.",
	},
	["cls.warlock.muse.w35.excuse.038"] = {
		"borbotta un elenco di piccole cose, un nome, una via, il mestiere di un cugino, e ne corregge una.",
		"si avvolge un filo attorno a un dito, quasi a tenere ferma una storia, e ne nasconde il capo.",
	},
	["cls.warlock.muse.w35.excuse.039"] = {
		"Più del mestiere stanca l'altra persona, quella finta, da vestire e nutrire perché la vera possa lavorare.",
		"Dentro ogni stregone nascosto vive un impiegato noioso e perbene, che non esiste. Spero che sia felice. Spero che abbia trovato qualcuno.",
	},
	["cls.warlock.muse.w35.fiend.001"] = {
		"Di' a un demone che lo trovi sciupato e per una settimana non si fa vivo. Digli che un suo collega è in gran forma, e sparisce per un mese.",
		"Vanitosi, i demoni, dal primo all'ultimo. I più brutti, poi, non ne parliamo.",
	},
	["cls.warlock.muse.w35.fiend.002"] = {
		"Nessun demone è mai stato contento del proprio ritratto in un libro. Le corna sono corte, la posa è volgare, e la colpa è del copista.",
		"Insulta pure un demone, se proprio devi. Ma non disegnarlo male.",
		"Nei libri disegnano i demoni sempre a bocca spalancata. Pare che loro se ne lagnino parecchio, a bocca spalancata.",
	},
	["cls.warlock.muse.w35.fiend.003"] = {
		"Due demoni che non si sono mai visti stabiliscono chi deve inchinarsi prima ancora di aprire bocca. Ci ho letto sopra capitoli interi, e non saprei spiegare come fanno.",
		"Piuttosto che stare da solo in un prato, un demone si mette nono in una fila.",
		"Titolo lungo, demone corto. È quasi una regola.",
	},
	["cls.warlock.muse.w35.fiend.004"] = {
		"Nella lingua dei demoni «per favore» non c'è. C'è «subito», in undici modi, e uno è ritenuto affettuoso.",
		"Cerca «scusa» in una grammatica dei demoni. La voce più vicina significa «visto».",
		"«Grazie», per un demone, è un termine tecnico.",
	},
	["cls.warlock.muse.w35.fiend.005"] = {
		"Il «presto» di un demone ha già seppellito qualche regno.",
		"Chiedi quando sarà pronto e un demone risponde «a breve». Chiedi quanto è breve, e ti nomina una montagna che prima era un lago.",
		"«Un attimo», dice il demone, e intanto una ghianda fa progetti.",
	},
	["cls.warlock.muse.w35.fiend.006"] = {
		"Se i demoni raccontano barzellette? Certo. Finiscono tutte con una firma.",
		"So una barzelletta da demoni. Entra un mortale. Fine.",
		"I demoni ne hanno una su un sacerdote. Per capirla serve una mappa.",
	},
	["cls.warlock.muse.w35.fiend.007"] = {
		"Racconta a un demone quella del mugnaio e dell'oca. Ride a «mugnaio».",
		"Spiega una barzelletta a un demone: ringrazierà della spiegazione, con tutta sincerità, e chiederà quando comincia la barzelletta.",
	},
	["cls.warlock.muse.w35.fiend.008"] = {
		"Un gioco di parole blocca un demone. Una parola, due significati, e nessuno ci guadagna. Resta lì per ore a cercare la trappola.",
		"Dei giochi di parole i demoni diffidano. Su questo, lo ammetto, sto dalla loro parte.",
		"Gli indovinelli, a un demone, piacciono. I bisticci di parole mai. Un indovinello almeno lo dice, che vuole qualcosa.",
	},
	["cls.warlock.muse.w35.fiend.009"] = {
		"Prova a spiegare il pane a un demone. Lo schiacci, lo affoghi, lo lasci andare un po' a male, lo metti sul fuoco e poi lo dividi. Ti segue benissimo fino a «lo dividi».",
		"Farina, acqua, attesa. L'attesa un demone la capisce. Tenere da parte la crosta per qualcuno, no.",
		"Le briciole. Un demone si incaglia sempre lì.",
	},
	["cls.warlock.muse.w35.fiend.010"] = {
		"Per un demone la zuppa è un incidente che nessuno ha pulito.",
		"Il sale, i demoni, lo approvano. Il dolce li mette in agitazione.",
		"Il formaggio, a sentire i demoni, è la sola idea dei mortali che sarebbe potuta venire anche a loro.",
	},
	["cls.warlock.muse.w35.fiend.011"] = {
		"Quello che un demone non si spiega è la tavola. Perché sedersi? Perché uno di fronte all'altro? E perché mai passare il pezzo buono?",
		"Un pranzo di famiglia, visto da un demone, è un assedio coi tovaglioli.",
		"«Prendine ancora un po'.» Pagherei per vedere un demone che cerca la minaccia in questa frase.",
	},
	["cls.warlock.muse.w35.fiend.012"] = {
		"La pioggia offende i demoni: non l'ha tirata nessuno.",
		"Della pioggia un demone vuole sapere per prima cosa chi l'ha ordinata. E subito dopo, se è venuta come doveva.",
		"L'unico tempo che i demoni ammirano è la nebbia.",
	},
	["cls.warlock.muse.w35.fiend.013"] = {
		"L'autunno a un demone pare sciatteria: un albero intero che va in pezzi, e nessuno che chiami qualcuno. La primavera è peggio: tutto quel morire, e poi come non detto.",
		"Che cosa penserà un demone della primavera? Un finale perfetto, rovinato all'ultimo.",
	},
	["cls.warlock.muse.w35.fiend.014"] = {
		"Spiega un compleanno a un demone. Ti resta un anno in meno, e quindi ti portano una torta. Ti pregherà di ripetere quel «quindi».",
		"Chiedi l'età a un demone e ti fa l'elenco di chi ha visto passare.",
		"Esprimi un desiderio. Gratis. Nessun demone ci casca.",
	},
	["cls.warlock.muse.w35.fiend.015"] = {
		"I demoni non festeggiano i compleanni. Festeggiano i torti, con tanto di data.",
		"Un regalo a un demone? Vorrà sapere dove vuoi andare a parare.",
		"Metti un demone davanti a una torta con le candeline: le spegne tutte, e aspetta che la torta si arrenda.",
	},
	["cls.warlock.muse.w35.fiend.016"] = {
		"Sul perdono un demone si perde. Il torto c'era, il conto era giusto, poi qualcuno strappa la pagina e se ne va più leggero. E lui continua a chiedere chi ha vinto.",
		"Perdona qualcuno davanti a un demone: cercherà il trucco finché non gli cadono le corna.",
	},
	["cls.warlock.muse.w35.fiend.017"] = {
		"Può annoiarsi qualcosa che non finisce? Secondo me sì. Secondo me è quasi tutto il guaio dei demoni.",
		"Con la cattiveria si possono fare previsioni. Con un demone che si annoia, no.",
		"Metà delle malefatte dei demoni, nei libri, sa di lunga attesa senza neanche un mazzo di carte.",
	},
	["cls.warlock.muse.w35.fiend.018"] = {
		"Due vecchi su una panca, a guardare una strada. Un demone chiederebbe chi dei due è di guardia. Nessuno? E allora la panca a che serve?",
		"Una panca, a un demone, non saprei spiegarla. Ci ho provato a mente, e alla fine i dubbi sulle panche erano venuti a me.",
	},
	["cls.warlock.muse.w35.fiend.019"] = {
		"Un demone ti dice una cosa vera e lascia che la frase la finisca tu. La bugia, se c'è, è scritta di tuo pugno.",
		"Quando un demone è esatto in ogni parola, è lì che mi preoccupo.",
		"Cerco la parola a cui il demone gira intorno. Ce n'è sempre una, piantata lì come un sasso nel torrente.",
	},
	["cls.warlock.muse.w35.fiend.020"] = {
		"Un demone non dice mai «prometto». Dice «hai la mia parola», e si guarda bene dal precisare quale.",
		"«Non ti farei mai del male», dice un demone, e poi una piccola pausa, al posto del seguito. A quelle pause mi sono {g:affezionato|affezionata}. Sono la parte sincera.",
	},
	["cls.warlock.muse.w35.fiend.021"] = {
		"Un demone offeso obbedisce alla lettera. Digli «mettilo giù» e lui lo mette giù. In un pozzo, se c'è un pozzo.",
		"Peggio di un demone infuriato c'è solo un demone ligio.",
	},
	["cls.warlock.muse.w35.fiend.022"] = {
		"Che cosa capisce un demone di una canzone? Aspetta la richiesta. Tre strofe, un ritornello, e alla fine nessuno voleva niente.",
		"La ninna nanna sconcerta i demoni: tanta arte, e tutta per perdere il pubblico.",
		"Chi fischietta, per un demone, sta facendo segnali.",
	},
	["cls.warlock.muse.w35.fiend.023"] = {
		"Uno steso sotto un albero, senza far niente. È guasto, chiederebbe un demone? Chi si chiama, in questi casi?",
		"Il riposo, i demoni, lo scambiano per una malattia. Le feste, per un'epidemia.",
		"Spiega l'ozio a un demone. «Mi fermo apposta, e dopo sto meglio.» Sembra un imbroglio, e un po' lo è.",
	},
	["cls.warlock.muse.w35.fiend.024"] = {
		"Cose di cui chiedono i demoni: i bottoni. Gli starnuti. Perché ai morti si portano i fiori. A chi è venuto in mente di mungere una capra.",
		"Degli eserciti un demone non chiede mai. Chiede dei cappelli.",
		"Lo starnuto è quello che inquieta di più un demone. Vuole sapere chi te lo sta facendo.",
	},
	["cls.warlock.muse.w35.fiend.025"] = {
		"Perché vi date la mano? Per far vedere che è vuota. E lo è? E poi la lasciate? Un demone ti smonta una stretta di mano finché non preferisci un cenno da lontano.",
		"«A cosa serve?», chiede un demone di un gattino. Una buona risposta non c'è. Forse la risposta è quella.",
		"L'applauso: provaci tu, a spiegarlo a un demone.",
	},
	["cls.warlock.muse.w35.fiend.026"] = {
		"In fatto di sedie i demoni hanno un gusto che grida vendetta. Punte sullo schienale, punte sui braccioli, e poi si stupiscono che nessuno si fermi a chiacchierare.",
		"La comodità non c'entra. Un demone vuole una sedia che gli altri demoni possano vedere.",
		"Uno sgabello con gli artigli: roba da demoni. Ma che se ne fa degli artigli, uno sgabello?",
	},
	["cls.warlock.muse.w35.fiend.027"] = {
		"L'imp è l'unica creatura che io conosca capace di saltellare controvoglia.",
		"Gli imp si lamentano della paga, e la paga non c'è. Chiedi come la spenderebbero, e si lamentano della domanda.",
		"Nessuno sbatte una porticina come un imp.",
	},
	["cls.warlock.muse.w35.fiend.028"] = {
		"Gli imp mentono sulla statura. Nessuno gliela chiede: tirano fuori loro l'argomento, in punta di piedi.",
		"A sentirli raccontare, gli imp una volta erano tutti molto più grossi.",
	},
	["cls.warlock.muse.w35.fiend.029"] = {
		"Un voidwalker geme come una casa vuota. Non credo che sia triste. Credo che sia spazioso.",
		"Il silenzio di un voidwalker passa per profondità. Può darsi. O può darsi che si stia chiedendo cos'è un cucchiaio.",
	},
	["cls.warlock.muse.w35.fiend.030"] = {
		"Tra tutti i demoni la succube ha le maniere migliori, e si ricorda quelle di chiunque altro. È la seconda parte che deve far paura.",
		"Una succube sa chi ha interrotto chi, quando, e a proposito di cosa.",
		"Una succube non dice mai «ehm».",
	},
	["cls.warlock.muse.w35.fiend.031"] = {
		"Un felhunter non ha occhi, eppure riesce a guardarti con delusione.",
		"Occhi non ne ha, il felhunter, e in un cassetto di quaranta cucchiai trova l'unico incantato.",
	},
	["cls.warlock.muse.w35.fiend.032"] = {
		"Niente titoli, niente clausole, niente opinioni sui cappelli. Un felhunter vuole la cena. Per un demone, è quasi parlare chiaro.",
		"Il felhunter è l'unico demone che non fa conversazione. Quanto sia riposante, ad alta voce non lo dico.",
	},
	["cls.warlock.muse.w35.folk.001"] = {
		"I maghi mettono l'etichetta a ogni barattolo, con data e firma. Ammirevole, per gente che perde un sopracciglio al mese.",
		"Lo scaffale di un mago: tutto catalogato, datato, firmato. La faccia: un sopracciglio in meno.",
	},
	["cls.warlock.muse.w35.folk.002"] = {
		"Può venire giù il soffitto, e un mago ti corregge comunque le vocali. È per questo che mi piacciono.",
		"I maghi. La casa brucia, e loro hanno notato il tuo accento.",
		"Farsi correggere da un mago in piena rovina: è quasi un complimento.",
	},
	["cls.warlock.muse.w35.folk.003"] = {
		"Chiedi a un mago da dove viene il potere e ti fa uno schema. Chiedilo a me e ti domando com'è andato il viaggio. Lo schema è ottimo. Anche la mia domanda.",
		"Il mago spiega da dove arriva tutto quanto, con le frecce. Belle, le frecce. Poi tocca a me rispondere, e scopro di avere molto da dire sugli stivali.",
		"I maghi amano le domande. Io le deviazioni.",
	},
	["cls.warlock.muse.w35.folk.004"] = {
		"solleva due dita come fanno i maghi quando spiegano, e tiene una lunga lezione a una manica vuota.",
		"prova la mano da conferenza dei maghi, due dita in alto, e la rimette via quando comincia a starci bene.",
		"fa lezione a una manica, poi all'altra.",
	},
	["cls.warlock.muse.w35.folk.005"] = {
		"I guaritori fanno una faccia, quando m'indebolisco e nessuno mi ha toccato. La stessa dei cuochi quando metti il sale nella minestra prima di assaggiarla.",
		"Pago gli incantesimi con le mie forze, e da qualche parte un guaritore ammutolisce. È il silenzio di un cuoco che ti vede allungare la mano verso il sale.",
		"Quella faccia da guaritore. Lo so. Lo so.",
	},
	["cls.warlock.muse.w35.folk.006"] = {
		"Se un guaritore sospira mentre mi rimette in sesto, ringrazio due volte. Una per il lavoro, una per il sospiro.",
		"A ogni guaritore vanno due grazie: il secondo è per quello che non ha detto.",
	},
	["cls.warlock.muse.w35.folk.007"] = {
		"Un sacerdote mi ha chiesto se volevo parlare. Ho detto di no. Allora si è seduto e mi ha raccontato delle sue ginocchia.",
		"Mi aspettavo una predica. Ho avuto il parere sincero di un sacerdote sugli stivali, e sulle suole aveva ragione lui.",
		"Il sacerdote si era offerto di ascoltare. Ho finito per ascoltare io, tutto sulle ginocchia. Credo di essergli {g:stato|stata} di conforto.",
	},
	["cls.warlock.muse.w35.folk.008"] = {
		"prova il piccolo inchino che si deve a un guaritore, esagera, e ne fa uno con meno teatro.",
		"accenna un inchino, come a chi cura, poi uno più corto, e alla fine si contenta di un grazie.",
	},
	["cls.warlock.muse.w35.folk.009"] = {
		"I paladini lucidano l'armatura anche dentro, dove non guarda nessuno. La fede non è la mia. Ma quel dentro lo rispetto.",
		"Ho visto un paladino pulire il rovescio della corazza. Nessuno l'avrebbe mai saputo. È con gente così che vorrei litigare.",
	},
	["cls.warlock.muse.w35.folk.010"] = {
		"Un paladino ti disapprova in faccia, con nome e cognome. Dopo una settimana di melassa è acqua fresca.",
		"Dei paladini si dica quel che si vuole: la loro disapprovazione arriva firmata.",
	},
	["cls.warlock.muse.w35.folk.011"] = {
		"Che se ne fa un paladino, del malumore? Ne avrà pure lui. Tutta quella luce, e nemmeno una porta da sbattere.",
		"Mi piacerebbe sapere dove tengono i dispetti, i paladini. In un cassetto? In una scatola? Chiedo perché io di scatole ne ho parecchie.",
		"Ma i paladini il muso lo tengono? E dove?",
	},
	["cls.warlock.muse.w35.folk.012"] = {
		"I guerrieri non mi chiedono mai come funziona. Mi chiedono dove mettersi. È la domanda migliore che mi facciano.",
		"Dove mi metto? Un guerriero, del mio mestiere, vuol sapere solo questo. Impagabile.",
		"Datemi un guerriero. Fa una domanda sola, e serve.",
	},
	["cls.warlock.muse.w35.folk.013"] = {
		"Il guerriero pensa che ci voglia coraggio a girare vestiti di stoffa. Io penso che ce ne voglia a farseli arrivare addosso. Ognuno dà del matto all'altro, in silenzio.",
		"Porta addosso il peso di un'incudine e dice che l'incosciente sono io. Io sto ben indietro, in abito da lettura, e penso lo stesso di lui. Ne viene una bella stima.",
	},
	["cls.warlock.muse.w35.folk.014"] = {
		"Ogni ammaccatura sull'armatura di un guerriero ha la sua storia. La più bella riguarda sempre una porta.",
		"Bisogna chiedere delle ammaccature. Quella grossa è stata un ogre, dicono. Quella più grossa, dopo qualche birra, una scala.",
		"Dell'ammaccatura sulla schiena, invece, non si chiede.",
	},
	["cls.warlock.muse.w35.folk.015"] = {
		"si batte un pugno sul petto, come i guerrieri sulla corazza, e ne ricava un rumore di stoffa.",
		"prova il saluto dei guerrieri, pugno al petto. La veste risponde: fff.",
	},
	["cls.warlock.muse.w35.folk.016"] = {
		"I ladri sono gli unici che mi si siedono accanto apposta. Tutti fissano me, e di loro non si ricorda nessuno.",
		"Vicino a me il posto c'è sempre, e se lo prende sempre un ladro. Il migliore che esista: gli sguardi si fermano una sedia prima.",
		"Un ladro mi ha detto che come nascondiglio sono eccellente.",
	},
	["cls.warlock.muse.w35.folk.017"] = {
		"A ogni ladro interessato: le tasche non le sorveglio. Chiedetevi come mai.",
		"Prego, frugate pure. A me basta vedere la faccia che fate.",
		"Le mie tasche? Spalancate. Rifletteteci.",
	},
	["cls.warlock.muse.w35.folk.018"] = {
		"I ladri mentono come altri fischiettano, così, per l'aria. Le bugie che studio io vogliono sempre qualcosa. Le loro sono una vacanza.",
		"Farsi raccontare frottole da un ladro riposa. Non mira a niente. Si tiene in esercizio, tutto qui.",
	},
	["cls.warlock.muse.w35.folk.019"] = {
		"controlla una tasca, non ci manca nulla, e sembra quasi dispiacersi per i ladri.",
		"si tasta le tasche una per una. C'è tutto. Roba da offendersi.",
	},
	["cls.warlock.muse.w35.folk.020"] = {
		"Un cacciatore legge il fango come io leggo un codicillo. Mi ha mostrato un'orma di tacco: ecco chi zoppica, ecco chi è in ritardo, ecco chi racconta storie.",
		"Io al cacciatore faccio vedere un paragrafo, lui a me una pozzanghera. Dopo un po' in tutti e due è saltato fuori un bugiardo.",
	},
	["cls.warlock.muse.w35.folk.021"] = {
		"Un cacciatore mi ha dato metà della sua carne secca senza volere nulla. Ho cercato l'inganno. Era dura. Tutto lì l'inganno.",
		"Cervo secco in regalo. Condizioni, nessuna. Solo nervetti.",
	},
	["cls.warlock.muse.w35.folk.022"] = {
		"resta immobile alla maniera dei cacciatori, finché un polsino troppo largo scivola giù e rovina tutto.",
		"si cimenta nella pazienza dei cacciatori. Dura quanto permettono le maniche.",
	},
	["cls.warlock.muse.w35.folk.023"] = {
		"I druidi mi guardano come un giardiniere guarda uno che arriva con un sacco di sale. Allora chiedo della menta. La menta salva qualsiasi conversazione.",
		"Coi druidi mi tengo sulle erbe. Io ho una domanda seria sulla salvia, loro una risposta seria, e per un po' nessuno tira fuori quello che faccio ai prati.",
	},
	["cls.warlock.muse.w35.folk.024"] = {
		"Un druido mi ha detto di ascoltare gli alberi. L'ho fatto. Pochissime subordinate.",
		"Ho ascoltato la quercia, come consigliava il druido. Persona solida. Si ripete.",
	},
	["cls.warlock.muse.w35.folk.025"] = {
		"si stacca una lappola dalla manica, riflette su dove la vorrebbe un druido e, nel dubbio, se la mette in tasca.",
		"trova un seme impigliato nel polsino e lo conserva. Qualche druido saprà cosa doveva diventare.",
	},
	["cls.warlock.muse.w35.folk.026"] = {
		"Lo sciamano chiede all'acqua, e aspetta. E se l'acqua dice di no, finisce lì. Vorrei vederlo da vicino, una volta: qualcuno a cui si può dire di no.",
		"Tutta l'arte dello sciamano poggia su una cosa di cui la mia non parla mai: chiedere, e saper tornare a casa a mani vuote.",
	},
	["cls.warlock.muse.w35.folk.027"] = {
		"Gli sciamani a lavoro finito ringraziano il fuoco, come chi si alza da una cena. Ho provato col mio. Silenzio lungo, e direi offeso.",
		"Il mio fuoco, coi ringraziamenti, non sa che farsene.",
	},
	["cls.warlock.muse.w35.folk.028"] = {
		"Mai interrompere uno sciamano che conversa. Nemmeno se dall'altra parte c'è una pozzanghera.",
		"Quando uno sciamano parla con un sasso, aspetto il mio turno. Il sasso fa lo stesso.",
		"La parola ce l'ha la pozzanghera. Lasciatela finire.",
	},
	["cls.warlock.muse.w35.folk.029"] = {
		"I sarti mi prendono le misure da lontano, quanto concede il metro. Tutto quello che indosso abbonda di due dita.",
		"Lo so, perché le mie vesti sono larghe. Nessun sarto ha mai voluto essere preciso.",
		"Due dita di spavento in ogni cucitura.",
	},
	["cls.warlock.muse.w35.folk.030"] = {
		"I cuochi non hanno paura di me. Hanno l'olio che frigge, quaranta persone che gridano e un garzone che ha rotto le uova. Io sono solo una porzione in più.",
		"Ho provato a fare lo sguardo sinistro a una cuoca. Mi ha messo in mano un mestolo e ha detto di girare.",
		"Ai cuochi non faccio nessun effetto. Vengo dopo la salsa bruciata.",
	},
	["cls.warlock.muse.w35.folk.031"] = {
		"Ho detto che allo stufato mancava il timo. La cuoca ha detto che a quelli come me manca sempre qualcosa. Poi il timo l'ha messo.",
		"La disputa più bella che abbia vinto era sul timo. La cuoca nega tuttora.",
		"Ci voleva il timo. Lo confermo.",
	},
	["cls.warlock.muse.w35.folk.032"] = {
		"lascia cadere dall'alto un pizzico di sale invisibile, come i cuochi, poi si spolvera due dita pulitissime.",
		"condisce l'aria con gesto da gran cuoco, assaggia, e ne aggiunge un altro po'.",
	},
	["cls.warlock.muse.w35.folk.033"] = {
		"I pescatori capiscono il mio lavoro prima degli studiosi. Una cosa buona sull'amo, molta pazienza, e ogni tanto il dubbio su quale capo della lenza ti sia toccato.",
		"Ho descritto il mio lavoro a un pescatore. Ha guardato la lenza, poi me. E la canna chi la tiene, ha detto. Non l'ho mai sentito dire meglio.",
		"Esca, pazienza, dubbio. Un pescatore capisce.",
	},
	["cls.warlock.muse.w35.folk.034"] = {
		"Un pescatore mi ha parlato di vermi per un'ora. Nessuno gli aveva detto di aver paura di me. Figurarsi se glielo dicevo io.",
		"Un'ora di vermi, da uno a cui le voci non erano arrivate. Mi sono {g:guardato|guardata} bene dall'informarlo.",
	},
	["cls.warlock.muse.w35.folk.035"] = {
		"allarga le mani per mostrare quant'era grosso un pesce: prima quello vero, poi quello del pescatore.",
		"misura un pesce nell'aria, ricorda che è un pesce da pescatori, e apre tutte e due le braccia.",
	},
	["cls.warlock.muse.w35.folk.036"] = {
		"C'è un mendicante che a me non chiede mai una moneta. Mi chiede come sto. Preferirei la moneta.",
		"I mendicanti campano leggendo le facce, e la mia la leggono fin troppo bene. Uno mi ha detto di riposarmi. E io che ero lì per fare del bene.",
		"Come andiamo, ha detto il mendicante. Gli ho dato dell'argento perché smettesse.",
	},
	["cls.warlock.muse.w35.folk.037"] = {
		"Se dai una moneta a un mendicante, risparmiagli i consigli. Di regali col discorso allegato ne ho visti troppi.",
		"Moneta nella ciotola e via. La predica gli costa più di quanto hai dato.",
		"Elemosina senza istruzioni, per cortesia.",
	},
	["cls.warlock.muse.w35.folk.038"] = {
		"sfiora la taschina riservata ai mendicanti, l'unica di cui non dà mai spiegazioni.",
		"porta la mano a una tasca laterale, quella messa da parte per i palmi aperti, e ne chiude il bottone.",
	},
	["cls.warlock.muse.w35.folk.039"] = {
		"I bambini si sfidano a toccarmi la manica. Il primato è di una bimba di sei anni. Con tutte e due le mani.",
		"Cinque bambini mi hanno toccato la manica per scommessa. Non mi sono {g:mosso|mossa}. Pareva una cosa seria.",
		"Tocca pure. È solo stoffa.",
	},
	["cls.warlock.muse.w35.folk.040"] = {
		"Metti un bambino e un demone allo stesso tavolo: io punto sul bambino. Niente vergogna, niente stanchezza, e a ogni rifiuto l'offerta peggiora.",
		"Altri cinque minuti. Tre. Allora quattro. Ho letto di orrori antichissimi con meno faccia tosta di un bambino che non vuole andare a letto.",
	},
	["cls.warlock.muse.w35.folk.041"] = {
		"fa la faccia terribile, quella per spaventare i bambini, poi quella che li fa ridere, ed esercita solo la seconda.",
		"gonfia le guance, lascia cadere la smorfia, e torna a essere un terrore rispettabile.",
	},
	["cls.warlock.muse.w35.folk.042"] = {
		"Vogliono tutti un fratello trasformato in rospo. Li mando dai maghi. Non vedo perché i bambini debbano toccare solo a me.",
		"Rospi, pecore, fratellini: roba da maghi. Altre domande?",
		"Niente rospi. Chiedi a un mago. Di' che ti mando io.",
	},
	["cls.warlock.muse.w35.folk.043"] = {
		"I vecchi, quelli proprio vecchi, non mi temono. Una mi ha dato due colpetti sulla mano: {g:magro|magra}, ha detto. Certe cose con le corna mi turbano meno.",
		"A novant'anni hanno già sepolto tutti quelli che potevano metterli in guardia su di me. Per le scale mi prendono il braccio. E ci si appoggiano.",
		"Troppo {g:magro|magra}, ha detto la vecchia, e mi ha dato un panino dolce.",
	},
	["cls.warlock.muse.w35.folk.044"] = {
		"Le vecchiette mi chiamano tesoro. Non conosco contromisure.",
		"Tesoro, mi ha chiamato. Tesoro! E io: sì, signora.",
		"Una sgridata per la sciarpa. Ho chiesto scusa.",
	},
	["cls.warlock.muse.w35.folk.045"] = {
		"I vecchi lasciano la frase a metà e il resto te lo affidano. Io passo le giornate a chiudere i buchi nelle parole. Con loro il buco lo lascio stare.",
		"Si è scordato la fine della storia e mi ha guardato per vedere se mi dispiaceva. Una cosa incompiuta che non fa danni. Non sapevo che ne esistessero.",
	},
	["cls.warlock.muse.w35.folk.046"] = {
		"ripercorre in silenzio la lunga storia di un vecchio, e sorride nel punto in cui lui rideva sempre per primo.",
		"ripete a fior di labbra il racconto di una vecchia, pausa a effetto compresa, e alla pausa concede tutto il suo tempo.",
	},
	["cls.warlock.muse.w35.folk.047"] = {
		"Quelli che mi chiedono come si fa non mi preoccupano. Tengo d'occhio quelli che chiedono in quanto tempo.",
		"Come funziona? Bella domanda. Quanto ci mette a funzionare? E io metto via i libri.",
		"Il come è curiosità. Il quando è un guaio.",
	},
	["cls.warlock.muse.w35.folk.048"] = {
		"Tre domande sul mio mestiere. Dalla quarta in poi rispondo con un elenco di libri.",
		"Vedo che t'interessa. Bene. E con la grammatica morta, a pazienza come stai?",
		"Meno domande, più letture. Poi domande peggiori.",
	},
	["cls.warlock.muse.w35.folk.049"] = {
		"Vuoi studiare quest'arte? Copia una frase duecento volte senza errori. Poi dimmi che cosa ti ha chiesto.",
		"A chi vuole lezioni do una pagina da copiare. Quasi tutti la riportano a metà, e con una cera migliore.",
	},
	["cls.warlock.muse.w35.folk.050"] = {
		"Gli entusiasti mi chiedono tutto, tranne se lo rifarei. Una risposta la tengo pronta. Cambia spesso.",
		"Chi vuole imparare quest'arte non mi chiede mai se mi rende felice. Mi servirebbe un momento. Però la domanda mi farebbe piacere.",
	},
	["cls.warlock.muse.w35.folk.051"] = {
		"spiega qualcosa a uno studente invisibile, con tutte e due le mani, arriva al punto delicato e le mani le nasconde nelle maniche.",
		"comincia una lezione per nessuno, arriva al secondo passaggio, e la trasforma nella ricetta di una zuppa.",
	},
	["cls.warlock.muse.w35.folk.052"] = {
		"Qualcuno mi ha retto la borsa mentre cercavo l'altra manica. Non voleva nulla. Ci ho ripensato parecchie volte.",
		"Uno sconosciuto ha raccolto quel che mi era caduto, me l'ha reso e se n'è andato. Niente nome, niente allusioni, niente seconda visita. Non sapevo che farmene.",
		"Una gentilezza senza seconda pagina. Continuo a cercarla.",
	},
	["cls.warlock.muse.w35.folk.053"] = {
		"Un carrettiere mi ha chiesto se stavo {g:comodo|comoda}. Ho risposte pronte per quaranta insulti, e per quello niente.",
		"Se m'insultano sono eloquente. Se mi offrono un cuscino balbetto.",
		"Un cuscino? Per me? Sul serio?",
	},
	["cls.warlock.muse.w35.folk.054"] = {
		"dice grazie a nessuno, cambia tono, lo ridice, e stavolta suona quasi come un'abitudine.",
		"si esercita ad accettare una gentilezza: mano avanti, mano indietro, mano avanti, e un sorriso che arriva in ritardo.",
	},
	["cls.warlock.muse.w35.folk.055"] = {
		"Chiamatemi prima che sia troppo tardi. La gente disperata fa un tè tremendo.",
		"Potreste anche chiamarmi per tempo, una volta. Porterei i biscotti.",
	},
	["cls.warlock.muse.w35.folk.056"] = {
		"Passato il pericolo, del mio mantello si ricordano prima di me. Me lo porgono con tanta gentilezza, vicino all'uscita.",
		"Prima arrivano i ringraziamenti, poi il silenzio, poi uno mi chiede se ho molta strada da fare. Ho imparato a dire di sì.",
	},
	["cls.warlock.muse.w35.folk.057"] = {
		"apre un invito che non c'è, lo legge con evidente piacere, e se lo rimette in tasca.",
		"accetta un invito immaginario con un cenno cortese, poi s'informa con garbo su chi altro ci sarà.",
	},
	["cls.warlock.muse.w35.folk.058"] = {
		"Agli altri stregoni i libri non li presto, e non chiedo i loro. Nel mestiere le amicizie durano così.",
		"A uno stregone presta pure la borsa. Il libro mai.",
	},
	["cls.warlock.muse.w35.folk.059"] = {
		"Mai dividere un carro con un altro stregone. Il vetturino porge la ricevuta, e nessuno dei due la vuole toccare per primo.",
		"Due stregoni, un solo conto alla locanda. Quando sono {g:uscito|uscita} lo stavano ancora leggendo.",
		"Due stregoni e una ricevuta. Portatevi da leggere.",
	},
	["cls.warlock.muse.w35.folk.060"] = {
		"saluta un collega che non c'è: inchino breve, niente mano tesa, e le maniche rovesciate per mostrarle vuote.",
		"mette in scena il saluto fra due stregoni, facendo entrambe le parti, e nessuno dei due sembra fidarsi.",
	},
	["cls.warlock.muse.w35.gossip.001"] = {
		"Certi sacerdoti sull'ombra ne sanno più di quanto ammettano a tavola. Li riconosco: cambiano discorso bene quanto me.",
		"C'è un tipo di sacerdote che del mio lavoro non chiede nulla, e si sente. Io gli passo il pane, e nemmeno io chiedo del suo.",
	},
	["cls.warlock.muse.w35.gossip.002"] = {
		"Il nero nasconde le macchie, dicono i sarti. Anche il marrone. Ma a uno stregone il marrone non lo propone nessuno.",
		"Ho chiesto una fodera gialla. Il sarto ha riso. Non era una battuta.",
		"Perché danno tutti per scontato il nero?",
	},
	["cls.warlock.muse.w35.gossip.003"] = {
		"Una bambina mi ha chiesto se nella storia faccio la parte cattiva. Le ho chiesto quale storia. È andata a controllare.",
		"Ma tu sei dalla parte dei cattivi? domandano i più piccoli. Dipende da come va a finire, rispondo. A loro basta. Ai grandi mai.",
	},
	["cls.warlock.muse.w35.gossip.004"] = {
		"Gli adulatori cominciano dagli occhi. Dilettanti. Chi è pericoloso davvero comincia lodandoti la calligrafia.",
		"Che begli occhi, dice l'adulatore, e io mi rilasso. Il giorno in cui uno ammirerà le mie note a margine, uscirò dal retro.",
		"Guardati da chi ti loda le note a margine.",
	},
	["cls.warlock.muse.w35.gossip.005"] = {
		"Il migliore stregone che avesse conosciuto, secondo lui. Ho chiesto quanti ne avesse conosciuti. È stato di una sincerità ammirevole.",
		"Il massimo, nel mio campo, diceva. Su uno, è venuto fuori. Comunque un primo posto.",
		"Primo su uno. Lo metto in cornice.",
	},
	["cls.warlock.muse.w35.gossip.006"] = {
		"ripete un complimento sottovoce, togliendo ogni volta una parola, finché non resta che buongiorno.",
		"soppesa una frase lusinghiera, ne toglie gli aggettivi, e sotto ci trova la richiesta di un prestito.",
	},
	["cls.warlock.muse.w35.gossip.007"] = {
		"Stando alle voci possiedo undici gatti neri e una casa senza porte. I gatti mi sarebbero piaciuti.",
		"Le voci mi hanno assegnato un palazzo, una gamba zoppa e un matrimonio tragico. Del palazzo ho chiesto in giro. Nulla.",
		"Undici gatti. Magari.",
	},
	["cls.warlock.muse.w35.gossip.008"] = {
		"In campagna, se passa uno stregone, si sputa dietro la spalla sinistra. La sinistra, prego. C'è chi ha una mira pessima.",
		"Sputare va bene. Guardando prima dove sto io, però.",
	},
	["cls.warlock.muse.w35.gossip.009"] = {
		"Sale sulla soglia, un rametto di sorbo, un ferro di cavallo: tutto contro quelli come me. Non serve. Io giro al largo lo stesso. Qualcuno ci ha messo impegno.",
		"Appendono ghirlande per tenere fuori gli stregoni. Alcune fatte proprio bene. Io fingo sempre che funzionino.",
		"L'amuleto sulla porta non vale nulla. Resto fuori comunque.",
	},
	["cls.warlock.muse.w35.gossip.010"] = {
		"Lascia una diceria da sola per tre locande, e torna sposata e con un mulino bruciato. Io chiedo sempre del matrimonio.",
		"Pare che io abbia bruciato un mulino. E che lì ci siano state le mie nozze. Prima o dopo?",
	},
	["cls.warlock.muse.w35.gossip.011"] = {
		"Mai prestare un ago a uno stregone, dicono le cucitrici. Giustissimo. Li perdo.",
		"Quanto agli aghi: ho tutta l'intenzione di renderli.",
	},
	["cls.warlock.muse.w35.gossip.012"] = {
		"fa il segno dei contadini contro gli stregoni, lo sbaglia, e raddrizza il pollice.",
		"si scongiura da {g:solo|sola}, con garbo, con un gesto di campagna. Non accade nulla.",
	},
	["cls.warlock.muse.w35.gossip.013"] = {
		"borbotta l'ultima diceria sul proprio conto, ne corregge una data, e il resto lo lascia passare con una certa soddisfazione.",
		"recita un pettegolezzo con la voce di chi l'ha messo in giro, e ci aggiunge una piccola miglioria.",
	},
	["cls.warlock.muse.w35.gossip.014"] = {
		"Mi mandano a chiamare quando il pozzo ha un odore strano e il sacerdote allarga le braccia. Per le nozze mai. Dicono che c'era la torta.",
		"I guai il mio indirizzo lo sanno a memoria. Le feste lo perdono sempre.",
		"Per i disastri mi trovano. Per la torta no.",
	},
	["cls.warlock.muse.w35.gossip.015"] = {
		"Alle feste mi mettono dove tira l'aria, accanto all'esattore. Che poi è di ottima compagnia. Non l'ha mai detto nessuno nemmeno a lui.",
		"Il mio posto ai banchetti: in fondo, tra l'esattore delle tasse e lo zio sordo di qualcuno. Laggiù non mi annoio mai.",
	},
	["cls.warlock.muse.w35.gossip.016"] = {
		"Due stregoni s'incontrano. Ognuno chiede all'altro della salute, e ognuno si ricorda per filo e per segno com'era posta la domanda.",
		"Parlare di lavoro con un collega stregone richiede ore. Nessuno dei due vuol essere quello che finisce la frase.",
	},
	["cls.warlock.muse.w35.gossip.017"] = {
		"Certi stregoni si coprono di teschi: spalle, cintura, cappello. A me preoccupano quelli col sorriso casalingo e l'inchiostro di scorta.",
		"Più teschi sulla veste, più errori di ortografia. Non ho ancora visto eccezioni.",
		"Nove teschi su una veste sola. Ma chi la lava?",
	},
	["cls.warlock.muse.w35.guest.001"] = {
		"Con un demone comincia dalle corna. Un complimento alle corna non ha mai fatto danni.",
		"E se un demone non ha corna? Loda la voce. Neanche la voce? Allora di' che riempie bene la sala.",
		"Due complimenti, poi si passa al lavoro. Al terzo, il demone si chiede che cosa hai rotto.",
	},
	["cls.warlock.muse.w35.guest.002"] = {
		"prova sottovoce tre complimenti adatti a un demone, scarta «maestoso» perché è troppo e ripiega su «puntuale».",
		"ripassa una frase gentile sulle ali di qualcuno, e fa una certa fatica a restare {g:serio|seria}.",
	},
	["cls.warlock.muse.w35.guest.003"] = {
		"Dove si siede un demone? Un posto più su di quello che c'era prima.",
		"Due demoni a tavola? In piedi tutti e due. Protestano uguale, ma almeno in pari grado.",
		"Con tre demoni, tavola rotonda. Troveranno comunque il capotavola.",
	},
	["cls.warlock.muse.w35.guest.004"] = {
		"mette le proprie dita in ordine d'importanza, come farebbe un demone, e il pollice non la prende bene.",
		"cede il passo a qualcuno che non c'è, poi lo cede una seconda volta, molto più in basso, al superiore di quel qualcuno.",
	},
	["cls.warlock.muse.w35.guest.005"] = {
		"«Ehi, tu» offende un demone. «O Possente» lo offende di più: capisce benissimo che lo stai prendendo in giro.",
		"A un demone ci si rivolge secondo la carica, mai secondo la stazza.",
		"Coi demoni: cortesia, poche parole e nessun aggettivo. Gli aggettivi se li mettono da parte.",
	},
	["cls.warlock.muse.w35.guest.006"] = {
		"recita al galoppo un saluto di undici titoli, e al nono finisce fuori strada.",
		"accenna un inchino al vuoto, aggrotta la fronte e lo rifà, due dita più basso.",
		"si esercita in una formula di saluto fatta quasi solo di consonanti, e alla fine deve massaggiarsi la mascella.",
	},
	["cls.warlock.muse.w35.guest.007"] = {
		"Come si comincia una lettera a un demone? «Caro» è una bugia, «Signore» è un azzardo, e «A chi di dovere» trova sempre qualcuno che si presenta.",
		"Mai chiudere una lettera a un demone con «tuo». Lui la prende alla lettera, appunto.",
	},
	["cls.warlock.muse.w35.guest.008"] = {
		"Per dire tutti i titoli di un demone ci vuole un quarto d'ora. Conviene trovare dove appoggiarsi.",
		"Certi demoni hanno quaranta titoli, e non ce n'è uno che spieghi cosa fanno tutto il giorno.",
		"Salta un titolo, e il demone ricomincia. Da capo.",
	},
	["cls.warlock.muse.w35.guest.009"] = {
		"prova a dire «perdono» nella lingua dei demoni, non trova la parola e ne prende in prestito una che vuol dire «spiffero».",
		"azzarda una richiesta garbata in una lingua da demoni. Ne viene fuori un assedio.",
	},
	["cls.warlock.muse.w35.guest.010"] = {
		"A un demone non dire «dopo». Fa' un segno sulla candela e di': quando arriva qui.",
		"Le candele un demone le capisce. I calendari lo fanno ridere.",
	},
	["cls.warlock.muse.w35.guest.011"] = {
		"allarga pollice e indice per mostrare quanto dura il «dopo» di un demone, li allarga ancora, e gli manca il braccio.",
		"resta immobile come aspettano i demoni, e ci riesce finché un piede non si mette a battere per conto suo.",
	},
	["cls.warlock.muse.w35.guest.012"] = {
		"dice qualcosa di breve in una lingua tutta sibili e se la ride {g:da solo|da sola}. Tradotta, deve perdere parecchio.",
		"si cimenta nella risata di un demone: due note in giù, una in su, allegria in nessuna.",
		"ride come riderebbe un demone: verso il basso.",
	},
	["cls.warlock.muse.w35.guest.013"] = {
		"Mai offrire un biscotto a un demone. Ci mette un'eternità a capire dove volevi arrivare.",
		"L'ospitalità allarma i demoni. Va usata come il pepe.",
		"Invita a pranzo un demone, e ti risponde per iscritto.",
	},
	["cls.warlock.muse.w35.guest.014"] = {
		"spezza una pagnotta che non c'è, ne porge metà al vuoto, e lascia al vuoto il tempo di insospettirsi.",
		"tende il palmo aperto, come per offrire una briciola a qualcosa che di briciole offerte non ne ha mai viste.",
	},
	["cls.warlock.muse.w35.guest.015"] = {
		"Con un demone niente chiacchiere sul tempo. Vuole sapere chi è il responsabile, e dove abita.",
		"La pioggerella i demoni la prendono sul personale. Goccia per goccia.",
		"«Bel tempo», per un demone, è un rapporto. E aspetta il resto.",
	},
	["cls.warlock.muse.w35.guest.016"] = {
		"augura buon compleanno a qualcuno nella lingua più aspra che esista. Sembra una porta sfondata.",
		"arriva in fondo a una strofetta di compleanno nella lingua dei demoni, e lascia riposare la poveretta.",
	},
	["cls.warlock.muse.w35.guest.017"] = {
		"Con l'odio un demone non lo offendi. Prova col perdono.",
		"Di' a un demone che lo perdoni, e poi tieniti alla larga. Più villania di così non si può.",
		"Se perdoni un demone, ti ricontrolla le somme.",
	},
	["cls.warlock.muse.w35.guest.018"] = {
		"Un demone? Tienilo occupato. A fare cosa, è secondario.",
		"A un demone annoiato dai dei fagioli da dividere per grandezza. Poi digli che intendevi per colore.",
	},
	["cls.warlock.muse.w35.guest.019"] = {
		"Se un demone dice che nessuno si è mai lamentato, chiedi quanti erano in grado di farlo.",
		"«Sicurissimo», ti dirà un demone. Tu chiedi per chi.",
		"Quando un demone dice «che io sappia», informati su quanto ha cercato.",
	},
	["cls.warlock.muse.w35.guest.020"] = {
		"Parlare come i demoni è contagioso. Chiedimi come sto e ti dirò una cosa vera, che però non è la risposta.",
		"A furia di parlare coi demoni si smette di mentire. Si peggiora: si diventa precisi.",
	},
	["cls.warlock.muse.w35.guest.021"] = {
		"mette insieme una frase vera in ogni parola, che non dice niente a nessuno. Un demone la metterebbe in cornice.",
		"ripete una frasetta appoggiandosi ogni volta su una parola diversa, finché una non scricchiola.",
		"mormora «in teoria», e poi, più adagio, «in teoria».",
	},
	["cls.warlock.muse.w35.guest.022"] = {
		"Come capisci che un demone ha messo il broncio? Dice «come desideri».",
		"«Come desideri», dice il demone. Due parole, e la settimana è andata.",
		"«Non sono in collera, solo deluso», dice il demone. Scappa.",
	},
	["cls.warlock.muse.w35.guest.023"] = {
		"incrocia le braccia, volta una spalla al mondo e sporge il labbro: un ritratto passabile di un demone a cui hanno detto di no.",
		"fa l'imitazione di un demone offeso. È quasi tutta questione di narici.",
	},
	["cls.warlock.muse.w35.guest.024"] = {
		"I demoni applaudono tra una strofa e l'altra. Credono che la canzone si sia arresa.",
		"Non date tamburi ai demoni. Tutto qui, il consiglio è finito.",
		"I cori, ai demoni, piacciono. Tutta quella gente che fa come le si dice.",
	},
	["cls.warlock.muse.w35.guest.025"] = {
		"canticchia quattro note che nessuno ha mai presentato tra loro, come pare che piacciano ai demoni, e fa una smorfia.",
		"tamburella sull'avambraccio un ritmo con un colpo di troppo, che zoppica in tondo senza trovare dove sedersi.",
	},
	["cls.warlock.muse.w35.guest.026"] = {
		"Di' a un demone «fa' del tuo meglio», e lui ti chiede le misure.",
		"«Più o meno lì», per un demone, non vuol dire niente. Indica col dito.",
		"Non dire mai «stupiscimi» a un demone.",
	},
	["cls.warlock.muse.w35.guest.027"] = {
		"Che cosa pensano i demoni degli stregoni? Quello che un gatto pensa di una porta, temo: utile, lenta, e sempre dal lato sbagliato.",
		"Per un demone sono una stagione breve, con delle opinioni.",
	},
	["cls.warlock.muse.w35.guest.028"] = {
		"Guarda che i demoni gli stregoni li distinguono benissimo. Dalla calligrafia.",
		"Chiedi a un demone degli stregoni, e lui: «Quelli che strillano o quelli che durano poco?»",
		"Il complimento di un demone a uno stregone? «Leggibile.»",
	},
	["cls.warlock.muse.w35.guest.029"] = {
		"Di chi li chiama i demoni parleranno pure, tra loro. Chi strilla, chi balbetta, chi dice per favore. Pagherei bene per leggere la mia riga.",
		"Chissà se i demoni fanno l'imitazione degli stregoni. Io dico di sì. Tutta maniche, e quel vocione.",
	},
	["cls.warlock.muse.w35.guest.030"] = {
		"fa {g:lo stregone|la strega} come potrebbe raccontarlo un demone: mento in su, maniche larghe, voce dal fondo di una botte. Poi abbassa le maniche, un po' in fretta.",
		"assume una posa di comando, la tiene, e pare sentire, da lontanissimo, un demone che si trattiene dal ridere.",
	},
	["cls.warlock.muse.w35.guest.031"] = {
		"Se un demone ti chiede che cos'è un cugino, di' «una specie di testimone» e cambia discorso.",
		"Non lasciare che un demone cominci coi perché. Lui di tempo ne ha.",
		"Rispondi a un demone che chiede dei calzini, e arrivi a primavera.",
	},
	["cls.warlock.muse.w35.guest.032"] = {
		"chiude un bottone e lo riapre, con la gravità di un demone che dei bottoni ha soltanto letto.",
		"fa ciao a nessuno, poi studia il gesto come farebbe un demone, cercando che cosa mai dovesse stabilire.",
	},
	["cls.warlock.muse.w35.guest.033"] = {
		"Le tende non farle mai scegliere a un demone.",
		"Teschi, teschi, un braciere, altri teschi. Chiedi un cuscino a un demone e crede che sia un prigioniero.",
		"L'ambiente accogliente secondo un demone? Catene, però intonate.",
	},
	["cls.warlock.muse.w35.guest.034"] = {
		"Ringrazia un imp, una volta sola, e te ne penti per settimane.",
		"Un imp ti insulterà gli stivali. Lascialo fare. Gli stivali non se la prendono.",
		"Con un imp non si scommette. Se vinci, discute. Se perdi, canta.",
	},
	["cls.warlock.muse.w35.guest.035"] = {
		"segna sul proprio ginocchio l'altezza di un imp, poi aggiunge due dita per amor di pace.",
		"snocciola un elenco di rimostranze con la vocetta stridula di un imp, e alla dodicesima è ancora in gran forma.",
	},
	["cls.warlock.muse.w35.guest.036"] = {
		"Non chiedere a un voidwalker se ha avuto una brutta giornata. Non sa che ne esistano altre.",
		"Un voidwalker non lo tiri su di morale. Al massimo ti tira giù lui.",
		"Da' una buona notizia a un voidwalker: ti chiederà quanto dura.",
	},
	["cls.warlock.muse.w35.guest.037"] = {
		"abbassa la voce fin dove arriva, dice due parole cupe, e come voidwalker è più che credibile.",
		"muove le braccia lentamente, come in fondo a un lago, alla maniera di un voidwalker a cui hanno messo fretta.",
	},
	["cls.warlock.muse.w35.guest.038"] = {
		"Se proprio devi perdere una discussione, perdila con una succube. Ti ringrazierà della visita.",
		"A carte con una succube non si gioca. Ti lascia vincere, e poi tocca a te chiederti il perché.",
	},
	["cls.warlock.muse.w35.guest.039"] = {
		"si ispeziona polsini, colletto e unghie, nell'ordine, come farebbe una succube, e promuove uno su tre.",
		"si raddrizza il colletto con tanta cura che solo una succube avrebbe da ridire.",
	},
	["cls.warlock.muse.w35.guest.040"] = {
		"I felhunter adorano i maghi. Ai maghi nessuno ha spiegato che è una questione di pranzo.",
		"Se un felhunter ti prende in simpatia, controlla gli anelli.",
	},
	["cls.warlock.muse.w35.guest.041"] = {
		"dà due pacche all'aria, più o meno all'altezza della schiena di un felhunter, poi controlla che le dita siano tornate tutte.",
		"fischia piano, come a un segugio, poi pare ricordarsi che razza di segugio sia un felhunter, e smette.",
	},
	["cls.warlock.muse.w35.heir.001"] = {
		"La Burning Legion aveva già fatto pratica su parecchi mondi, prima di arrivare su Azeroth. Ne studio le abitudini come un fabbro studia gli scassinatori.",
		"Un nemico così grande avrà pure le sue manie. Io le colleziono.",
		"La Legion terrà di certo degli appunti su Azeroth. I miei sulla Legion devono essere più in ordine.",
	},
	["cls.warlock.muse.w35.heir.002"] = {
		"Le mie formule erano nate per essere puntate su questo mondo. Io le tengo girate dall'altra parte.",
		"Una catapulta catturata tira nei due sensi.",
		"Le formule le ha fatte la Legion. Io prendo solo la mira.",
	},
	["cls.warlock.muse.w35.heir.003"] = {
		"Orchi, umani ed elfi della notte hanno tenuto insieme il fianco dell'Hyjal, dopo essersi ammazzati con impegno. La Legion fa quest'effetto sui vicini. Altri meriti non gliene trovo.",
		"C'è voluta la fine del mondo per mettere tanti popoli sulla stessa montagna. Chissà se basterebbe un'occasione più modesta.",
	},
	["cls.warlock.muse.w35.heir.004"] = {
		"Guarda come la Legion è arrivata su Azeroth, ogni volta: qualcuno che stava già qui le ha aperto la strada, e contava su una ricompensa.",
		"La Legion bussa. C'è sempre chi va ad aprire.",
		"Le cronache si dilungano sull'invasore. A chi gli ha fatto gli onori di casa tocca mezza riga.",
	},
	["cls.warlock.muse.w35.heir.005"] = {
		"Gli spiriti degli sciamani tacevano, e arrivò Gul'dan con qualcosa che rispondeva. Ci ho cercato dentro un'astuzia. Quasi non ce n'è: aveva scelto bene il momento.",
		"Trovare qualcuno nel suo silenzio peggiore e offrirsi di riempirlo: trucchi migliori lo Shadow Council non ne aveva, e quello bastò a rovinare un mondo.",
		"Le rovine cominciano spesso con una voce gentile.",
	},
	["cls.warlock.muse.w35.heir.006"] = {
		"Orgrim Doomhammer fece a pezzi lo Shadow Council e lasciò a Gul'dan la testa sul collo, perché poteva tornare utile. 'Utile' è la parola che sottolineerei.",
		"Gul'dan scampò all'esecuzione promettendo di rendersi utile. Quando lo dicono di me, drizzo le orecchie.",
	},
	["cls.warlock.muse.w35.heir.007"] = {
		"Alla corte della regina Azshara si prepararono alla Legion come si aspetta un ospite di pari rango. Mi chiedo spesso chi si occupasse dei fiori.",
		"I nobili di Azshara si aspettavano un ringraziamento. Di tutta la storia è la parte a cui credo più volentieri.",
	},
	["cls.warlock.muse.w35.heir.008"] = {
		"Dalaran mise in guardia Kel'Thuzad sui suoi studi. Lui era abbastanza sveglio da pensare che l'avviso fosse per i più lenti.",
		"A certi studiosi dici che un argomento è chiuso, e loro capiscono soltanto che c'è dell'altro. Dalaran l'ha scoperto con Kel'Thuzad.",
	},
	["cls.warlock.muse.w35.heir.009"] = {
		"A una città bastano due o tre stregoni come quelli delle cronache, e impara a mettere un coperchio sul pozzo. Non me la sento di chiamarlo pregiudizio.",
		"Fossi in loro, mi terrei d'occhio.",
		"Chi non si fida di me ha letto le stesse cronache che ho letto io. Sarebbe strano rinfacciargli gli studi.",
	},
	["cls.warlock.muse.w35.heir.010"] = {
		"Non ti fidi? Bene. Con questo mestiere è il punto di partenza giusto.",
		"La diffidenza tienila pure. Ogni tanto, però, falle fare una domanda.",
		"Diffidi di me? Mi preoccuperei del contrario.",
	},
	["cls.warlock.muse.w35.heir.011"] = {
		"Ho cercato il capitolo in cui uno stregone salva il raccolto. L'indice passa da 'stregone' a 'stragi' quasi senza fermarsi.",
		"Se in tutte quelle cronache il mestiere fosse andato bene una volta, qualcuno l'avrebbe scritto. Di sfuggita. Magari per sbaglio.",
		"Nessuna cronaca finisce con 'e poi lo stregone se ne andò a casa'.",
	},
	["cls.warlock.muse.w35.heir.012"] = {
		"abbassa lo sguardo per un momento, come si fa davanti a una vedova della Prima Guerra.",
		"si sposta di mezzo passo, per far posto a qualcuno morto da un pezzo che avrebbe avuto tutto il diritto di sputare.",
	},
	["cls.warlock.muse.w35.heir.013"] = {
		"Un teschio inciso, innocuo, garantito, e chi lo vende porta dei guanti spessi così. No.",
		"Se una reliquia costa poco, chiedi che fine ha fatto lo scaffale di prima.",
		"Vecchia, incisa e tiepida? Rimettila giù.",
	},
	["cls.warlock.muse.w35.heir.014"] = {
		"Gul'dan morì, e il suo teschio continuò a trovare impiego. Com'è andata te lo può dire Felwood, se laggiù trovi un albero disposto a parlare.",
		"Di solito, ridotti a un teschio, si smette di fare danni. A Gul'dan restava ancora una foresta da rovinare.",
	},
	["cls.warlock.muse.w35.heir.015"] = {
		"Gli antiquari dicono 'insolito'. In bocca a un mercante vuol dire 'ancora sveglio'.",
		"Un solo proprietario, vendita improvvisa, niente domande. Quel cartellino lo so scrivere a occhi chiusi.",
		"Mai comprare l'amuleto che sembra fatto su misura.",
	},
	["cls.warlock.muse.w35.heir.016"] = {
		"Certi oggetti non vanno messi in un museo. Nei musei ci va la gente.",
		"Seppellire una reliquia? La gente scava. Io dico: perdila, e poi perdi anche la mappa.",
		"Certe reliquie non si vendono. Non si descrivono nemmeno.",
	},
	["cls.warlock.muse.w35.heir.017"] = {
		"soppesa il pugno chiuso, quasi ci fosse dentro qualcosa di antico che era meglio lasciare sepolto, e non lo apre.",
		"apre una mano vuota, la osserva per un po', e sembra approvare tutto quello che non c'è.",
	},
	["cls.warlock.muse.w35.heir.018"] = {
		"Undici fogli spariti da una cronaca della Prima Guerra, tagliati a filo della rilegatura. Chi è stato si è scordato dell'indice, che li elenca ancora uno per uno.",
		"Una pagina strappata lascia un moncone. Io leggo i monconi.",
		"'Vedi sul retro', dice. Il retro non c'è.",
	},
	["cls.warlock.muse.w35.heir.019"] = {
		"I re bruciano gli archivi. Gli scrivani li mettono soltanto nel cassetto sbagliato. Chi vuole la verità sia gentile con gli scrivani.",
		"Quello che ha combinato davvero il mio mestiere sta scritto nei vecchi conti: candele, secchi, un pavimento nuovo, paga doppia al muratore.",
		"Calce, sei sacchi, motivo non indicato. La storia è quella.",
	},
	["cls.warlock.muse.w35.heir.020"] = {
		"Chi l'ha tolta, quella pagina: qualcuno che si vergognava o qualcuno a cui serviva?",
		"Una pagina che manca sta comunque da qualche parte. È questo che mi disturba.",
		"Le pagine strappate hanno un padrone.",
	},
	["cls.warlock.muse.w35.heir.021"] = {
		"passa il pollice sul bordo di un pezzo di carta, cercando il punto dove è stata strappata l'altra metà.",
		"legge la mezza frase rimasta su un pezzo di carta e ci mette un bel po' a inventarne il seguito, sempre più in pensiero.",
	},
	["cls.warlock.muse.w35.heir.022"] = {
		"Un mestiere si eredita come una casa, macchie comprese. I mobili si possono spostare. Dire agli ospiti che prima non ci stava nessuno, no.",
		"Dai grimori ho preso il vocabolario. Le scuse degli autori le ho rimandate indietro.",
	},
	["cls.warlock.muse.w35.heir.023"] = {
		"tira una riga in mezzo a un foglietto, scrive 'ereditato' da una parte e 'scelto' dall'altra, e finisce per mettere la stessa parola sotto tutti e due.",
		"comincia un elenco dei difetti arrivati insieme al mestiere, si ferma, e ne sposta tre nell'elenco dei propri.",
	},
	["cls.warlock.muse.w35.heir.024"] = {
		"Le formule sono vecchie. Le maniere sono mie.",
		"Chi ha cominciato questo mestiere non l'ho mai conosciuto. Un paio di osservazioni le avrei.",
		"Il fuoco è di altri. Il secchio è mio.",
	},
	["cls.warlock.muse.w35.heir.025"] = {
		"Non ho ancora visto una rovina costruita da gente piena di dubbi.",
		"Pietre enormi, scale larghe, nessuna uscita sul retro: chi l'ha costruito era sicurissimo di qualcosa.",
		"Il dubbio costruisce capanne. Le capanne reggono.",
	},
	["cls.warlock.muse.w35.heir.026"] = {
		"disegna una costa su un pezzo di carta, poi una spirale in mezzo al mare, e accanto scrive, piccolissimo: erano sicuri.",
		"arrotola un filo sul palmo fino a farne una spirale, come il Maelstrom sulle carte, e pensa a cosa c'era prima in quel punto.",
	},
	["cls.warlock.muse.w35.heir.027"] = {
		"Fammi vedere una torre crollata e ti faccio vedere un piano senza seconda pagina.",
		"La certezza fa archi bellissimi.",
		"Belle colonne. E all'architetto, qualcuno ha detto di no?",
	},
	["cls.warlock.muse.w35.heir.028"] = {
		"prende un mozzicone di gesso e si scrive un piccolo punto interrogativo all'interno del polsino, dove nessun altro lo vedrà.",
		"dice 'salvo errore' ad alta voce, con cura, come un muratore che posa la pietra su cui si regge tutto il resto.",
	},
	["cls.warlock.muse.w35.heir.029"] = {
		"Gli anziani bevvero, e la coppa fece il giro come a una festa qualunque. È questo che non mi lascia in pace: a chi era lì, doveva sembrare un giorno di gioia.",
		"Un popolo intero non lo si fa bere per forza. Aveva sete di qualcosa, e uno stregone se ne accorse.",
	},
	["cls.warlock.muse.w35.heir.030"] = {
		"Prima la furia, poi il lungo torpore dietro gli steccati, quando non restava più niente da bruciare. Quel fuoco l'accesero gli stregoni. Un orco che studia il mestiere si porta tutta la storia.",
		"Grom Hellscream spezzò la maledizione del sangue con un colpo solo, e non si rialzò. A portarla erano stati gli stregoni. Rifaccio spesso quel conto, e non torna mai.",
	},
	["cls.warlock.muse.w35.heir.031"] = {
		"Gli sciamani tornarono dagli spiriti a mani vuote, e gli spiriti li ripresero. Quando davanti ai loro fuochi passa un orco stregone, la conversazione si fa educatissima.",
		"Molti dei vecchi stregoni erano stati sciamani. Chissà per quanto avranno continuato a tendere l'orecchio agli spiriti, prima di smettere.",
	},
	["cls.warlock.muse.w35.heir.032"] = {
		"comincia a dire il nome di Gul'dan e lo finisce in un ringhio, come fanno quasi tutti gli orchi.",
		"chiude il pugno largo, pensa a chi lo strinse prima attorno allo stesso potere, e lo riapre un dito dopo l'altro.",
	},
	["cls.warlock.muse.w35.heir.033"] = {
		"Il Re dei Lich si prese la mente di un regno intero senza chiedere permesso a nessuno. In confronto, l'offerta di un demone è quasi cortese: deve aspettare un sì.",
		"Sono già {g:stato|stata} lo strumento di qualcuno. Con me è difficile fare affari.",
	},
	["cls.warlock.muse.w35.heir.034"] = {
		"Temi che il mestiere mi porti alla tomba? Arrivi tardi.",
		"Morire era la prefazione. Poi sono {g:passato|passata} ai capitoli difficili.",
		"L'ultima pagina l'ho già letta. Era corta.",
	},
	["cls.warlock.muse.w35.heir.035"] = {
		"I sacerdoti di Lordaeron mettevano in guardia folle intere da quello che faccio. Forse ero in prima fila. È tra le cose che non sono tornate indietro con me.",
		"Lordaeron avrà pur tenuto un elenco di chi veniva sorpreso a praticare. Vorrei trovarlo, e vedere se ci sono anch'io, e da che parte della scrivania.",
	},
	["cls.warlock.muse.w35.heir.036"] = {
		"recita una formula di vincolo con voce piatta e polverosa, si ferma sulla parola 'volontà', e quella la dice più forte delle altre.",
		"piega a una a una le dita morte e rigide, con il tranquillo interesse di chi ne è proprietario.",
	},
	["cls.warlock.muse.w35.heir.037"] = {
		"Medivh era umano, geniale e benvoluto, e aiutò ad aprire il Dark Portal da questa parte. Quando mi dicono che solo gli orchi diedero retta ai demoni, nomino Medivh.",
		"Le cronache umane mettono il Portale sul conto degli orchi. Giusto. Però un portale ha due lati, e quello di qua era lavoro umano.",
	},
	["cls.warlock.muse.w35.heir.038"] = {
		"si tocca il colletto, là dove altri a Stormwind portano un segno della Luce, trova soltanto stoffa, e la raddrizza.",
		"accenna il piccolo inchino che gli umani fanno alla porta della cattedrale, e a metà strada fa finta di sistemarsi un orlo.",
	},
	["cls.warlock.muse.w35.heir.039"] = {
		"Gnomeregan l'ha persa gente sveglia che curava un guaio con uno più grosso. Ogni gnomo lo sa. Chi fa il mio mestiere dovrebbe averlo cucito dentro il cappello.",
		"A Gnomeregan qualcuno avrà controllato i calcoli e li avrà trovati giusti. Perciò io controllo i miei, e poi li faccio vedere a qualcuno di scortese.",
	},
	["cls.warlock.muse.w35.heir.040"] = {
		"Gli orchi hanno Gul'dan di cui vergognarsi, gli umani Medivh. Gli gnomi hanno una cartellina con scritto 'varie'. Mi inquieta più di quanto farebbe un cattivo.",
		"Altri popoli sono arrivati a questo mestiere per dolore o per fame. Gli gnomi col metro da sarto. Non so se fosse un motivo migliore.",
	},
	["cls.warlock.muse.w35.heir.041"] = {
		"Metti allo stesso fuoco dell'Orda uno sciamano, un druido e uno stregone. Due parleranno della terra. Il terzo starà immobile, cercando di non bruciacchiarla.",
		"L'Orda una volta seguì i suoi stregoni giù da un dirupo. Adesso li fa sedere in fondo alla panca. Visti i precedenti, la panca è un gesto generoso.",
	},
	["cls.warlock.muse.w35.heir.042"] = {
		"L'Orda un Gul'dan l'ha già avuto. Ha diritto a farmi qualche domanda.",
		"Lok'tar? Volentieri. Dall'ultima fila, con le mani bene in vista.",
	},
	["cls.warlock.muse.w35.heir.043"] = {
		"L'Alleanza fu giurata contro un'Orda piena di stregoni, ed eccomi nei suoi registri. Qualche scrivano dev'essersi divertito un mondo.",
		"Paladini e stregoni sotto lo stesso leone. In qualche ufficio c'è un ruolino che li tiene insieme, e l'ordine alfabetico merita un ringraziamento: qualche riga in mezzo ce l'ha messa.",
	},
	["cls.warlock.muse.w35.idle.001"] = {
		"In ogni cassetto di cucina c'è un solo cucchiaio buono. In casa lo sanno tutti, e nessuno ne parla mai.",
		"I cucchiai di legno si ricordano dell'aglio. Giraci una crema e te lo racconteranno per filo e per segno.",
	},
	["cls.warlock.muse.w35.idle.002"] = {
		"mescola una pentola invisibile, tre giri verso destra, con la massima cura di non tornare mai a sinistra.",
		"assaggia qualcosa di immaginario sulla punta di un dito, e a quanto pare ci manca il sale.",
	},
	["cls.warlock.muse.w35.idle.003"] = {
		"Prima il latte o prima il tè? Per un confine ho visto litigare con più calma.",
		"Tè. Bollente, senza zucchero, e niente conversazione fino a metà tazza.",
		"Chi fa bollire le foglie, poi se lo beva.",
	},
	["cls.warlock.muse.w35.idle.004"] = {
		"Il tè buono va nella tazza sbeccata. Quelle belle aspettano gli ospiti, e gli ospiti vogliono sempre il vino.",
		"Mi piacciono le tazze senza manico. Se scotta troppo per le dita, scotta troppo per la lingua, e la questione è chiusa.",
		"Tazza grande. Niente coperchio. Niente domande.",
	},
	["cls.warlock.muse.w35.idle.005"] = {
		"Un bottone lo so attaccare saldo oppure dritto. A te la scelta.",
		"È una toppa. Si deve vedere.",
		"Due bottoni su sei sono uguali. Basta e avanza.",
	},
	["cls.warlock.muse.w35.idle.006"] = {
		"Le erbacce arrivano senza invito, prosperano a insulti e hanno nomi più belli delle rose. Non riesco a non tifare per loro.",
		"Se strappi un'erbaccia di fretta, a te resta la foglia. A lei la radice, e l'ultima parola.",
		"Io sto con i denti di leone.",
	},
	["cls.warlock.muse.w35.idle.007"] = {
		"elenca sottovoce le erbe da cucina, in ordine, con la gravità di un appello dopo la battaglia.",
		"attacca un elenco di erbe, si incaglia sulla maggiorana e riparte da capo.",
	},
	["cls.warlock.muse.w35.idle.008"] = {
		"Non pesco per il pesce. Pesco perché chi tiene in mano una canna non lo disturba nessuno.",
		"Era grosso così. No, così. E va bene: era bagnato.",
		"Anche nessun pesce è una risposta.",
	},
	["cls.warlock.muse.w35.idle.009"] = {
		"lancia una lenza immaginaria, aspetta, e concede al pesce immaginario tutto il tempo di ripensarci.",
		"allarga le mani quanto un pesce memorabile, poi le riavvicina, per onestà.",
	},
	["cls.warlock.muse.w35.idle.010"] = {
		"Ancora una partita. Nessuno ha tanta fortuna per tre volte. Va be', quattro.",
		"Carte? Volentieri. Perdo con allegria e tengo il conto.",
		"Allora al meglio delle sette. Delle nove.",
	},
	["cls.warlock.muse.w35.idle.011"] = {
		"mescola un mazzo di carte che vede solo {g:lui|lei}, e lo taglia due volte, per correttezza.",
		"fa camminare due dita sul palmo aperto come una pedina, si blocca e ritira la mossa.",
	},
	["cls.warlock.muse.w35.idle.012"] = {
		"Diciannove strofe, e lei annega alla seconda. Le altre a che servono?",
		"Una brutta canzone cantata forte tiene compagnia. Una bella cantata forte fa scoppiare una lite.",
		"Trallallà vuol dire che il poeta era già andato a casa.",
	},
	["cls.warlock.muse.w35.idle.013"] = {
		"Canto calante. Sempre della stessa misura, tanto che ormai lo considero un accento.",
		"Questa voce è fatta per parole corte, dette una volta sola. Mettila su una melodia e cerca l'uscita.",
	},
	["cls.warlock.muse.w35.idle.014"] = {
		"biascica la strofa, biascica il ritornello, e scandisce forte e chiaro una parola sola: rapa.",
		"si batte il tempo sulle costole, lo perde, e ne prende un altro senza chiedere scusa.",
	},
	["cls.warlock.muse.w35.idle.015"] = {
		"Ha i denti e non mangia? Il pettine. Ha la cresta e non si pettina? Il gallo. Posso continuare.",
		"Più ne togli e più diventa grande. Il buco. La sanno tutti, e per gentilezza mi lasciano finire.",
		"La terza non la indovina mai nessuno.",
	},
	["cls.warlock.muse.w35.idle.016"] = {
		"So una barzelletta sola, con una capra e un esattore. Vince la capra. La barzelletta è questa.",
		"Era una battuta. La pausa ne faceva parte.",
		"Le mie battute vanno spiegate. La pazienza ce l'ho.",
	},
	["cls.warlock.muse.w35.idle.017"] = {
		"si svuota una tasca nel palmo: un tappo, un chiodo storto, mezzo cardine. Rimette via tutto, il cardine per ultimo, con rispetto.",
		"avvicina un tappo di sughero all'occhio, non ci trova difetti e se lo mette in tasca.",
	},
	["cls.warlock.muse.w35.idle.018"] = {
		"La spazzatura non è divisa per tipo. Questa sì. Quindi è una collezione.",
		"Lo spago lo tengo per lunghezza. Sull'ultimo mazzetto c'è scritto 'troppo corto'.",
		"Non riordinare! C'è un ordine. Non ho detto quale.",
	},
	["cls.warlock.muse.w35.idle.019"] = {
		"Tre monete di rame per un cavolo? Sa anche cantare?",
		"Belle, le pere di sopra. Adesso vediamo quelle di sotto.",
		"Un assaggio, offri tu? No, grazie. È così che si comincia.",
	},
	["cls.warlock.muse.w35.idle.020"] = {
		"Cento monete di rame fanno una d'argento. Per sformare una tasca ne bastano una trentina.",
		"Il rame fa tutto il lavoro e l'argento si prende il rispetto. Quando spendo, cerco di andare in ordine di merito.",
	},
	["cls.warlock.muse.w35.idle.021"] = {
		"Tieni pure il resto. No, aspetta. Quant'è?",
		"Te li presterei, ma poi toccherebbe pensarci a tutti e due.",
		"Testa o croce? Prima fammi vedere le due facce.",
	},
	["cls.warlock.muse.w35.idle.022"] = {
		"impila monetine di rame sul palmo, cinque, sei, sette, e smette del tutto di muoversi.",
		"trova una monetina nella tasca sbagliata, e la faccia è più sospettosa che contenta.",
	},
	["cls.warlock.muse.w35.idle.023"] = {
		"Scrivo lettere lunghe e spedisco solo il mezzo.",
		"Le brutte notizie alla prima riga, per favore. Se le sento arrivare, la parte sulle galline non me la godo.",
		"Una lettera che comincia con troppo affetto vuole qualcosa.",
	},
	["cls.warlock.muse.w35.idle.024"] = {
		"compone una lettera senza carta, arriva ai saluti iniziali e ha già l'aria esausta.",
		"liscia un foglietto per scriverci sopra, e lo scopre pieno da tutte e due le parti.",
	},
	["cls.warlock.muse.w35.idle.025"] = {
		"Di una sedia che pare comoda già da lontano non mi fido.",
		"Meglio una buona sedia di un buon consiglio.",
		"Prima i cuscini. La filosofia, dopo.",
	},
	["cls.warlock.muse.w35.idle.026"] = {
		"Un giorno vorrei una poltrona. Enorme, brutta, con una conca nel mezzo che non vada bene a nessun altro.",
		"C'è chi sogna un palazzo. Io sogno uno sgabello per i piedi, e nessun motivo per alzarmi.",
	},
	["cls.warlock.muse.w35.idle.027"] = {
		"I rospi sono sottovalutati. Stanno lì, ascoltano, e non vanno mai a ridirlo in giro.",
		"Il guaio delle oche è che fanno sul serio.",
		"Alle anatre non credo. Nessuno è così contento.",
	},
	["cls.warlock.muse.w35.idle.028"] = {
		"I regali migliori sono un po' sbagliati: i guanti di una misura in più, il tè che non bevi mai. Vuol dire che qualcuno ha tirato a indovinare.",
		"Mai regalare uno specchio o una capra. Uno dice la verità, l'altra si mangia l'incarto.",
	},
	["cls.warlock.muse.w35.idle.029"] = {
		"fa un fiocco con un pezzo di spago, lo guarda male e lo rifà più semplice.",
		"stira contro la manica un pezzetto di carta spiegazzato, casomai potesse ancora incartare qualcosa.",
	},
	["cls.warlock.muse.w35.idle.030"] = {
		"Ho finito i pensieri e sono {g:passato|passata} agli avanzi. Ma le rape dovevano per forza essere di quel colore?",
		"Un prurito, una briciola, un'idea sulle anguille. Qui dentro non c'è altro da segnalare.",
		"Undici. Non so cosa. Undici e basta.",
	},
	["cls.warlock.muse.w35.idle.031"] = {
		"pettina i fili di un orlo sfrangiato a uno a uno, arriva in fondo, e li arruffa per ricominciare.",
		"inventa un gioco per due pollici, senza regole precise, e perde.",
	},
	["cls.warlock.muse.w35.idle.032"] = {
		"Un giorno alleverò api. Ogni tanto lo dico, e le api, dovunque siano, se la cavano senza di me.",
		"Imparerò a ballare. Con calma. Sulla lista viene dopo le api.",
		"Grandi progetti: fischiare come si deve, possedere una scala.",
	},
	["cls.warlock.muse.w35.idle.033"] = {
		"Prugne, albicocche, cotogne. In quest'ordine, e non accetto domande.",
		"La gente rimette il barattolo vuoto sullo scaffale, e poi la persona malvagia sarei io.",
		"Fragole. Che coraggio.",
	},
	["cls.warlock.muse.w35.idle.034"] = {
		"Uno giura che lo steccato si è spostato, l'altro giura di no. Chiedi allo steccato: è l'unico sobrio.",
		"Mai fare da paciere tra vicini. Quelli si riconciliano, e poi vengono a cercarti in due.",
	},
	["cls.warlock.muse.w35.idle.035"] = {
		"Sì, il tempo. Ce n'è sempre un po'.",
		"Il tempo saltalo pure. Vai dritto alle lamentele.",
		"Bello. Umido. Quello che preferisci.",
	},
	["cls.warlock.muse.w35.idle.036"] = {
		"tira giù una manica per pareggiarla all'altra, poi l'altra per pareggiarla alla prima, finché sono troppo lunghe tutte e due.",
		"si lecca un pollice, strofina una macchiolina, e ottiene una macchia più grande e più pallida.",
	},
	["cls.warlock.muse.w35.idle.037"] = {
		"fa un nodo a un pezzo di spago, lo ammira, e poi non c'è verso di scioglierlo.",
		"accosta due pezzi di spago, e si vede benissimo che tifa per il più corto.",
	},
	["cls.warlock.muse.w35.idle.038"] = {
		"fischia tre note stonate, fa una smorfia, e cerca di farla passare per la quarta.",
		"va a tempo con una musica che nessun altro sente, sempre un po' in ritardo.",
	},
	["cls.warlock.muse.w35.ink.001"] = {
		"Quando due righe finiscono con la stessa parola, il copista stanco salta dalla prima alla seconda. E io mi chiedo che cosa dicesse quella in mezzo, e se parlasse di chiudere il cerchio.",
		"Quale riga ha saltato, il copista? Una c'è sempre.",
	},
	["cls.warlock.muse.w35.ink.002"] = {
		"Un copista scrisse 'scale' al posto di 'sale'. Da allora c'è chi compie il rito sul pianerottolo.",
		"Una svista, e 'cera' diventò 'cena'. C'è chi ancora apparecchia.",
	},
	["cls.warlock.muse.w35.ink.003"] = {
		"Tre copie identiche, errori compresi: è un testimone solo, con tre mantelli.",
		"Mi fido delle copie che litigano un poco. Se vanno d'accordo su tutto, nessuno stava leggendo.",
		"Due copie, due finali. Oh, finalmente si discute.",
	},
	["cls.warlock.muse.w35.ink.004"] = {
		"Qualcuno ha copiato i libri peggiori del mondo a un tanto la riga, pensando all'affitto. Mi sarebbe piaciuto conoscerlo.",
		"In fondo a un trattato spaventoso, due parole del copista: mi duole la schiena, e l'inchiostro l'ho pagato io.",
	},
	["cls.warlock.muse.w35.ink.005"] = {
		"ricopia una parola breve tre volte sul bordo di un foglietto, poi cancella le due che si danno troppe arie.",
		"confronta due foglietti lettera per lettera e segna una crocetta accanto a una vocale.",
		"trascrive una parola piano piano, come se potesse offendersi.",
	},
	["cls.warlock.muse.w35.ink.006"] = {
		"Galle di quercia, ferro, un po' di gomma. Quasi tutto ciò che di terribile è stato scritto è cominciato da un bitorzolo su un albero.",
		"L'inchiostro buono nasce pallido, e si fa nero mentre stai lì a dubitarne.",
		"Il mio inchiostro? Fuliggine e testardaggine.",
	},
	["cls.warlock.muse.w35.ink.007"] = {
		"Rosso per ciò che va detto, nero per ciò che va fatto. A me l'inchiostro viene sempre marrone.",
		"L'inchiostro rosso serve per i titoli e per i rimpianti.",
	},
	["cls.warlock.muse.w35.ink.008"] = {
		"si guarda il pollice nero d'inchiostro, lo lecca e fa una smorfia: la ricetta, si capisce, la conosce.",
		"strofina una macchia d'inchiostro e ne ottiene due.",
	},
	["cls.warlock.muse.w35.ink.009"] = {
		"Per la pergamena di un trattato lungo ci vuole un gregge. Ci penso, alle pecore, quando l'autore si ripete.",
		"Un vitello ci ha rimesso la pelle perché uno sciocco potesse scrivere 'come ho già detto'.",
	},
	["cls.warlock.muse.w35.ink.010"] = {
		"Una pergamena raschiata, se la inclini, mostra il testo di prima. Sotto un rito cupo, una volta, ho trovato la ricetta di una torta. Ho ricopiato la torta.",
		"Ogni pagina raschiata è una lite fra due padroni. Io cerco di sentire quello che ha perso.",
	},
	["cls.warlock.muse.w35.ink.011"] = {
		"La colla dei rilegatori si fa con gli zoccoli. I tarli vengono per la colla e restano per la filosofia.",
		"Un tarlo aveva attraversato quattro volumi di teoria, da una copertina all'altra. Che io sappia, è l'unico ad averli finiti.",
		"I tarli: piccoli, zitti, e con più letture di me.",
	},
	["cls.warlock.muse.w35.ink.012"] = {
		"Mi chiedono tutti se la copertina è di pelle umana. È vitello. Quasi sempre è vitello.",
		"Il fermaglio c'è perché la pergamena si gonfia. Non sta cercando di uscire nessuno. Mi spiace deluderti.",
	},
	["cls.warlock.muse.w35.ink.013"] = {
		"passa il pollice su una cucitura della manica, come fa un rilegatore con un dorso, e pare che tenga.",
		"unisce due dita e le stacca piano, per sentire se c'è ancora colla. È asciutta da un pezzo.",
	},
	["cls.warlock.muse.w35.ink.014"] = {
		"Quello che scrivo si può rubare, quello che ricordo si può confondere. Perciò lo scrivo sbagliato e imparo a memoria l'errore.",
		"In ogni pagina dei miei appunti c'è una riga falsa. I guai cominciano quando ho la testa stanca.",
		"Mi rubino pure gli appunti. Li compatisco.",
	},
	["cls.warlock.muse.w35.ink.015"] = {
		"consulta l'interno del polsino, dove c'è scritto qualcosa in caratteri minuscoli.",
		"rovescia l'orlo della manica, legge una parola segnata a inchiostro sulla fodera e lascia ricadere la stoffa.",
	},
	["cls.warlock.muse.w35.ink.016"] = {
		"In ogni diagramma c'è un angolo in cui il disegnatore si è annoiato. È quello che misuro.",
		"La figura ha sette punte, il testo dice sei. Sospetto che al disegnatore il sette piacesse di più.",
		"'Figura non in scala.' E me lo dici adesso?",
	},
	["cls.warlock.muse.w35.ink.017"] = {
		"Qual è il sopra? Di un diagramma è la prima domanda da fare. Per qualcuno è stata anche l'ultima.",
		"Non dice dov'è l'alto? Chiudi il libro.",
		"È al contrario. No. Sì. No.",
	},
	["cls.warlock.muse.w35.ink.018"] = {
		"gira un foglietto di un quarto, poi di un altro quarto, poi rinuncia e gira la testa.",
		"tiene un foglietto piegato davanti a un occhio e cerca di far combaciare due pieghe che non ne vogliono sapere.",
		"capovolge un foglietto. Molto meglio.",
	},
	["cls.warlock.muse.w35.ink.019"] = {
		"L'illustratore non aveva mai visto un demone. Ha disegnato una mucca offesa.",
		"Nelle vecchie tavole i demoni sorridono sempre. Chi le ha incise ne aveva incontrato almeno uno.",
	},
	["cls.warlock.muse.w35.ink.020"] = {
		"I falsari macchiano la pagina tutta allo stesso modo. Il tempo ha le sue preferenze: gli angoli, e la ricetta buona.",
		"Tè. La veneranda età di quel manoscritto era tè.",
		"Antico? L'inchiostro puzza ancora di bottega.",
	},
	["cls.warlock.muse.w35.ink.021"] = {
		"Mettiamo che un rito falso funzioni. È ancora un falso? Su questa domanda ho consumato più candele che su tutti i riti veri.",
		"Un rito falso che funziona: pagherei per vedere i bibliotecari decidere dove metterlo.",
	},
	["cls.warlock.muse.w35.ink.022"] = {
		"annusa l'angolo di un foglio piegato, poi la piega, e nessuno dei due sembra convincente.",
		"piega un foglietto accanto all'orecchio e ascolta come scricchiola.",
	},
	["cls.warlock.muse.w35.ink.023"] = {
		"Si vede dove chi scriveva ha cominciato ad avere paura: le lettere si piegano, e gli spazi si stringono.",
		"A metà pagina cambia la calligrafia. Nessuno spiega perché. Io cerco sempre una data.",
	},
	["cls.warlock.muse.w35.ink.024"] = {
		"La mia calligrafia è una serratura. Purtroppo la chiave l'ho persa anch'io.",
		"Nei miei appunti c'è scritto 'nove gocce'. O forse 'non toccare'.",
	},
	["cls.warlock.muse.w35.ink.025"] = {
		"si scrive una lettera sul palmo con la punta del dito, ci chiude sopra la mano e tanto pare bastare.",
		"sgranchisce la mano che scrive, un dito dopo l'altro, il mignolo per ultimo.",
	},
	["cls.warlock.muse.w35.ink.026"] = {
		"inumidisce la punta di un mozzicone di matita, scrive mezza parola e cerca l'altra metà per aria.",
		"fruga in tutte le tasche in cerca di un foglio, lo trova, e a quel punto ha perso la frase.",
		"mordicchia un mozzicone di matita e ci guadagna una scheggia di legno.",
	},
	["cls.warlock.muse.w35.ink.027"] = {
		"si massaggia la radice del naso, dove prima o poi le lettere minute lasciano il segno.",
		"si copre un occhio, poi l'altro: a quanto pare i due non vanno d'accordo.",
	},
	["cls.warlock.muse.w35.ink.028"] = {
		"I libri vecchi sanno di mandorle, di topi e delle certezze altrui.",
		"La muffa la rispetto. Un grimorio che profuma di rose ha qualcosa da nascondere.",
	},
	["cls.warlock.muse.w35.ink.029"] = {
		"Riconosco a naso un libro di palude da uno di montagna. È un talento che svuota le panche.",
		"Un libro, prima di aprirlo, si annusa. Dico sul serio.",
	},
	["cls.warlock.muse.w35.page.001"] = {
		"La lingua dei demoni ha undici modi per dire 'mio'. Per dire 'scusa' prende in prestito una parola, e poi la restituisce.",
		"Undici forme di 'mio' e nessuna di 'forse'. La grammatica racconta molto di chi la parla.",
		"Una lingua senza la parola 'regalo'. Proseguire con prudenza.",
	},
	["cls.warlock.muse.w35.page.002"] = {
		"Nella lingua antica 'legare' è un verbo regolare. 'Sciogliere' è irregolare in tutti i tempi. Ho smesso di dare la colpa al caso.",
		"I verbi che contano sono tutti irregolari.",
		"Diffida del verbo facile.",
	},
	["cls.warlock.muse.w35.page.003"] = {
		"C'è una scrittura morta che mette la pausa all'inizio: sai dove ti fermerai prima di cominciare. Magari fossero tutte così premurose.",
		"Metà della mia sicurezza sta nella punteggiatura.",
		"Dove cade la pausa? C'è chi ci ha rimesso la carriera.",
	},
	["cls.warlock.muse.w35.page.004"] = {
		"La parola pericolosa è il pronome. 'Portaglielo.' Che cosa? A chi? C'è gente sparita dentro fessure più piccole.",
		"Mai evocare con un pronome.",
		"'Lui'? Lui chi? Nomi, per cortesia.",
	},
	["cls.warlock.muse.w35.page.005"] = {
		"dice 'grazie' in una lingua morta da secoli, con cura, come se a qualcuno potesse ancora far piacere.",
		"prova due volte una dura consonante d'altri tempi, fa una smorfia e si asciuga l'angolo della bocca con la manica.",
	},
	["cls.warlock.muse.w35.page.006"] = {
		"In margine a un trattato qualcuno scrisse 'No'. Sotto, un'altra mano: 'Sì'. Più sotto c'è una bruciatura, e la discussione finisce lì.",
		"La disputa più bella che abbia letto stava in un margine. Si interrompeva a metà di una parola.",
	},
	["cls.warlock.muse.w35.page.007"] = {
		"Leggo prima i margini. L'autore voleva fare bella figura, il lettore voleva cavarsela.",
		"Lascia stare l'autore. Leggi chi ci litigava.",
	},
	["cls.warlock.muse.w35.page.008"] = {
		"I lettori scrupolosi disegnavano una manina accanto ai passi importanti. Ne ho vista una indicare, con gran convinzione, il nulla.",
		"In margine c'era una manina disegnata che indicava fuori dalla pagina. Mi sono {g:voltato|voltata} a guardare, lo ammetto.",
	},
	["cls.warlock.muse.w35.page.009"] = {
		"'Cipolle, filo, sentire per il tetto.' Qualcuno l'ha scritto accanto a un capitolo su come si lega uno spirito. È il capitolo di cui mi fido di più.",
		"Accanto al rito più brutto del libro, qualcuno aveva fatto i conti di un matrimonio. Spero sia stata una bella festa.",
		"Briciole al capitolo nove. Anche i terribili fanno merenda.",
	},
	["cls.warlock.muse.w35.page.010"] = {
		"scrive 'no' in piccolo sul bordo di un foglietto, ci riflette e lo sottolinea.",
		"aggiunge un punto interrogativo a un vecchio appunto, poi un altro, un po' più grande.",
	},
	["cls.warlock.muse.w35.page.011"] = {
		"Dove si mette un libro su come si legano i demoni? Sotto Diritto, se il bibliotecario è sveglio. Sotto Cucina, se ha paura.",
		"I cataloghi onesti scrivono 'fuori posto'. Comprende i furti, gli incendi e la vergogna.",
		"L'ho trovato sotto 'Giardinaggio'. Paura, o senso dell'umorismo.",
	},
	["cls.warlock.muse.w35.page.012"] = {
		"In quasi tutti i cataloghi la mia materia sta sotto 'Varie, non dare in prestito'.",
		"Mi catalogano fra i veleni e l'apicoltura. Si sono lamentati gli apicoltori.",
	},
	["cls.warlock.muse.w35.page.013"] = {
		"Certe biblioteche tengono i libri alla catena. Io cerco sempre la catena vuota: era quello, il libro che valeva il viaggio.",
		"Un vuoto su uno scaffale, polvere a destra e a sinistra. Quattro dita di legno pulito bastano a raccontare tutto.",
	},
	["cls.warlock.muse.w35.page.014"] = {
		"mette in ordine tre foglietti per grandezza, poi per importanza, poi fa sparire il terzo in tasca.",
		"pareggia i bordi di alcuni appunti piegati con i due pollici, e poi da capo, benché fossero già pari.",
	},
	["cls.warlock.muse.w35.page.015"] = {
		"I sapienti dicono: costruisci una casa nella mente e metti una parola in ogni stanza. Nella mia ci sono spifferi, e la dispensa non la trovo mai.",
		"Le formule lunghe le tengo in una credenza immaginaria. Qualcuno mi sposta i barattoli.",
		"La mia memoria è una casa con una stanza di troppo.",
	},
	["cls.warlock.muse.w35.page.016"] = {
		"Quattordici sillabe, e me le ricordo con una filastrocca su un'oca. No, non te la faccio sentire.",
		"Tutto il mio metodo è una filastrocca su un'oca. Non ha mai sbagliato, e alla mia reputazione non ha mai giovato.",
	},
	["cls.warlock.muse.w35.page.017"] = {
		"mormora un elenco a occhi chiusi, si blocca su una parola, e prova a indovinarla da quella dopo.",
		"batte un ritmo sulla coscia e pronuncia soltanto le sillabe accentate.",
	},
	["cls.warlock.muse.w35.page.018"] = {
		"Una pagina sconosciuta non si legge ad alta voce. Nemmeno il titolo. Il titolo meno di tutto.",
		"'Leggilo forte', mi dicono. Non hanno mai incontrato un libro che ascolta.",
		"Bocca chiusa, occhi aperti. Si legge così.",
	},
	["cls.warlock.muse.w35.page.019"] = {
		"Leggo a labbra strette. Sembra disapprovazione. È prudenza, con un po' di disapprovazione.",
		"La lettura silenziosa l'ha inventata qualcuno del mio mestiere. Non ho le prove.",
	},
	["cls.warlock.muse.w35.page.020"] = {
		"Insegne, etichette, lapidi: prima di leggerle a voce alta controllo che non ci siano verbi.",
		"Per abitudine leggo in silenzio anche l'elenco delle zuppe. Poi mi tocca indicare col dito.",
	},
	["cls.warlock.muse.w35.page.021"] = {
		"pronuncia mezza parola e, dopo averci pensato, l'altra metà se la tiene.",
		"forma una parola senza voce, adagio, come si porta una tazza colma.",
		"muove le labbra su una parola lunga e ne salta il centro, apposta.",
	},
	["cls.warlock.muse.w35.page.022"] = {
		"In una certa lingua morta 'ospite' e 'preda' sono la stessa parola. Il traduttore era ottimista.",
		"La traduzione dice 'una calda accoglienza'. L'originale dice soltanto 'calda'.",
		"'Caro ospite'? Controlla l'originale.",
	},
	["cls.warlock.muse.w35.page.023"] = {
		"'Per sette giorni' o 'il settimo giorno'? Dipende da una desinenza. Due studiosi risposero in due modi, e uno solo arrivò alla seconda edizione.",
		"Quando traduco, controllo prima i numeri. Chi scriveva poteva avere più dita di me.",
	},
	["cls.warlock.muse.w35.page.024"] = {
		"Ho passato una settimana su una profezia terribile. Era la nota del bucato. Le lenzuola, in effetti, saranno contate.",
		"La mia traduzione più bella si è rivelata una ricevuta per nove secchi.",
		"Avevo tradotto 'rovina' tre volte di fila. Erano colpi di tamburo.",
	},
	["cls.warlock.muse.w35.page.025"] = {
		"borbotta la stessa frase in due lingue e aggrotta la fronte, come se una sola fosse sincera.",
		"dice una parola, scuote la testa, ne dice una parente stretta e la scuote un po' meno.",
	},
	["cls.warlock.muse.w35.page.026"] = {
		"L'antica parola per 'esiliare' vuol dire anche 'dare in prestito'. Cerco di non pensarci a metà della frase.",
		"Una desinenza sbagliata, ed 'esiliare' diventa 'rimandare'.",
	},
	["cls.warlock.muse.w35.page.027"] = {
		"Niente affila la mente come un nemico con delle buone note a piè di pagina.",
		"Meglio un rivale che cita le fonti di un amico che mi dà ragione.",
	},
	["cls.warlock.muse.w35.page.028"] = {
		"I maghi hanno letto tutto su quello che faccio. Si può leggere tutto anche sul nuoto.",
		"Un mago mi ha corretto la pronuncia. Aveva ragione, ma era troppo vicino per farmelo notare.",
	},
	["cls.warlock.muse.w35.page.029"] = {
		"Ho trovato un errore nel cerchio di un sapiente famoso, a pagina novanta. Da allora gli voglio quasi bene.",
		"Quel grand'uomo ha sbagliato un plurale. Che gioia.",
	},
	["cls.warlock.muse.w35.page.030"] = {
		"discute a mezza voce con un avversario assente, perde un punto e lo riconquista alzando l'indice.",
		"prepara a fior di labbra una risposta schiacciante per uno studioso che non c'è.",
	},
	["cls.warlock.muse.w35.page.031"] = {
		"'E a cosa le servirebbe, quello?' Certi bibliotecari in una domanda ci infilano un processo intero.",
		"Se chiedi il terzo volume, ti squadrano. Chiedi il primo, e poi torna altre due volte.",
	},
	["cls.warlock.muse.w35.page.032"] = {
		"'È in restauro', mi dicono ogni volta che chiedo quel libro. Ormai starà meglio del rilegatore.",
		"Mentre mi dicono di no con tanto garbo, io mi segno i titoli sui dorsi.",
	},
	["cls.warlock.muse.w35.page.033"] = {
		"In un elenco di libri proibiti ne ho trovati undici che non conoscevo. Gentilissimi.",
		"Il miglior catalogo? La lista dei libri vietati.",
		"Proibito? Grazie del titolo.",
	},
	["cls.warlock.muse.w35.page.034"] = {
		"La custode non mi ha fatto vedere il libro, e le tremavano le mani. Non ho insistito. Davanti a quegli scaffali qualcuno ci deve pur stare.",
		"Se avessi una biblioteca, farei entrare gente come me? Mani pulite, e una sedia bene in vista.",
	},
	["cls.warlock.muse.w35.page.035"] = {
		"prova un'espressione innocua, di quelle che piacciono ai bibliotecari, e non riesce a tenerla fino in fondo.",
		"si pulisce le mani sulla veste, dritto e rovescio, come prima dell'ispezione di un bibliotecario.",
	},
	["cls.warlock.muse.w35.page.036"] = {
		"È nell'indice che un libro confessa. 'Incidenti: vedi Procedura.'",
		"'Errori: vedi Risultati.' Quel libro l'ho chiuso, e sono {g:andato|andata} a fare due passi.",
		"Gli indici li leggo per piacere. Ecco, l'ho detto.",
	},
	["cls.warlock.muse.w35.page.037"] = {
		"Libro senza indice, autore con segreti.",
		"Novecento pagine senza indice sono una sfida, e un po' anche un insulto.",
	},
	["cls.warlock.muse.w35.page.038"] = {
		"Quattro giorni su una riga sola, poi si è aperta come una mano. Ho riso forte in mezzo a degli estranei, e non ho saputo spiegarlo a nessuno.",
		"Quando una frase morta torna a dire qualcosa, è come se qualcuno mi avesse appena parlato. Mi viene sempre da rispondere.",
		"Ah. Era il verbo. Era il verbo fin dall'inizio.",
	},
	["cls.warlock.muse.w35.page.039"] = {
		"Chiedimi del dativo. Per favore. Non me lo chiede mai nessuno.",
		"Le antiche vocali te le spiego in un'ora. Dove vai?",
	},
	["cls.warlock.muse.w35.page.040"] = {
		"si blocca, annuncia al mondo 'è un nome, era un nome!' e sorride da un orecchio all'altro.",
		"si dà una manatina sulla fronte, con la faccia di chi ha appena vinto qualcosa.",
		"mormora 'ma allora il verbo è quello' e si illumina.",
	},
	["cls.warlock.muse.w35.page.041"] = {
		"Pensano che io studi per il potere. Certi giorni è vero. Per il resto, voglio solo sapere come finisce la frase.",
		"Se il potere finisse, mi terrei le note a piè di pagina.",
	},
	["cls.warlock.muse.w35.page.042"] = {
		"La gioia di capire non guarda in faccia quello che ha capito. Prima di decidere qualsiasi cosa, aspetto che passi.",
		"Prima lo risolvo. Poi lo leggo.",
		"Risolto. Ah. Ah, che brutta cosa.",
	},
	["cls.warlock.muse.w35.page.043"] = {
		"La pagina che manca è sempre quella dopo 'e soprattutto, mai'.",
		"Tolta con cura, rasente al dorso. Qualcuno mi voleva all'oscuro, o mi voleva al sicuro. Da qui non si distingue.",
		"Manca una pagina. Manca sempre.",
	},
	["cls.warlock.muse.w35.page.044"] = {
		"Presto i soldi, mai i libri. I soldi almeno tornano uguali.",
		"Te lo presto. Firma qui, poi qui, e buttami giù due righe per il funerale.",
		"Il mantello te lo presto. Il libro no.",
	},
	["cls.warlock.muse.w35.page.045"] = {
		"La maledizione più antica che conosco è lunga una sillaba. Il commento occupa tre volumi.",
		"Nelle maledizioni conta soprattutto l'ortografia.",
		"Una lettera sbagliata, e hai benedetto qualcuno.",
	},
	["cls.warlock.muse.w35.page.046"] = {
		"Tanti libri, tanti anni, e la parola che controllo più spesso è 'tuttavia'.",
		"Ho ripreso in mano il primo manuale. Ne sapeva più di quanto ricordassi.",
	},
	["cls.warlock.muse.w35.page.047"] = {
		"Ho corretto il testo di riferimento in quaranta punti. Sto ancora aspettando i ringraziamenti.",
		"Quando il grande trattato e io non siamo d'accordo, da un po' ho ragione io.",
	},
	["cls.warlock.muse.w35.page.048"] = {
		"'Solo un'altra pagina' mi è costato più cene della miseria.",
		"Ho dimenticato di mangiare. Il capitolo parlava di carestie.",
	},
	["cls.warlock.muse.w35.page.049"] = {
		"Ricontrollo la riga. Ricontrollo la traduzione della riga. Poi guardo le mani, che tremano un poco. L'hanno letta anche loro.",
		"Il manuale dice 'semplicemente'. L'ho riletto sei volte, e di semplice non è uscito niente.",
	},
	["cls.warlock.muse.w35.page.050"] = {
		"Comincio dall'ultima pagina. Nel mio campo la frase finale di un autore dice parecchio, soprattutto se è breve.",
		"Prima l'ultima pagina: se lì l'autore è ancora allegro, torno indietro e comincio.",
	},
	["cls.warlock.muse.w35.plain.001"] = {
		"La minestra bruciata ha una crosta, un odore e un rancore. Se ne può nascondere uno solo.",
		"Il fondo della pentola non si raschia. Quello che si è attaccato laggiù è meglio non interpellarlo.",
		"Bruciata? Io direi convinta.",
	},
	["cls.warlock.muse.w35.plain.002"] = {
		"I cuochi parlano al fuoco come a un cugino. Io gli affido un lavoro solo, breve, e resto lì finché non l'ha finito.",
		"La fiamma bassa fa quello che le chiedi. Quella alta fa di testa sua, e la padella da grattare resta a te.",
	},
	["cls.warlock.muse.w35.plain.003"] = {
		"'Un pizzico.' 'Una manciata.' 'Quanto basta.' Chi scrive ricette non ha mai visto cosa combina una parola vaga.",
		"Salare a piacere. A piacere di chi? Non esistono documenti scritti con più leggerezza delle ricette.",
		"Vorrei una ricetta, una sola, che dicesse cosa succede se ti fermi a metà.",
	},
	["cls.warlock.muse.w35.plain.004"] = {
		"Il tè lo misuro recitando a mente una cosa che è meglio non dire a voce alta. Viene forte, e nessuno chiede il metodo.",
		"Con una strofa corta viene il tè, con una lunga viene il cuoio. Bisogna scegliere il poeta prima dell'acqua.",
	},
	["cls.warlock.muse.w35.plain.005"] = {
		"I miei punti sono brutti, e sono decisamente troppi. Meglio far ridere che scoprire dove ne mancava uno.",
		"Chiudo la cucitura in fondo, poi torno a chiuderla all'inizio. Per i sarti è filo sprecato: a loro non è mai servito che una cosa restasse chiusa.",
		"È solo un gomito, lo so. Però niente buchi.",
	},
	["cls.warlock.muse.w35.plain.006"] = {
		"segue una cucitura col pollice per tutto il giro, e ha la faccia contenta solo quando ritrova il primo punto.",
		"cerca un ago dappertutto e alla fine lo scova infilato nella propria manica.",
	},
	["cls.warlock.muse.w35.plain.007"] = {
		"Se mai avrò un davanzale che sta fermo, ci pianterò il timo. Il timo vuole essere trascurato, e in questo posso dargli molto.",
		"Una cassetta di legno, tre erbe, nessuna ambizione. Più terra di così non saprei governarla.",
		"Timo, salvia, e qualcosa per le api.",
	},
	["cls.warlock.muse.w35.plain.008"] = {
		"La menta va in vaso. In vaso, ho detto. Quella tratta.",
		"Dalle un angolo, alla menta, e poi vieni a dirmi di chi è l'orto.",
		"Il basilico muore per farti dispetto. Il prezzemolo non aveva mai avuto intenzione di venire.",
	},
	["cls.warlock.muse.w35.plain.009"] = {
		"C'è chi parla con le piante. Ho provato anch'io, con garbo, e ho smesso quando mi sono {g:sorpreso|sorpresa} ad aspettare la risposta.",
		"Dire cose gentili a una felce non fa male a nessuno. È quando cominci a darle ragione che ci si deve fermare.",
	},
	["cls.warlock.muse.w35.plain.010"] = {
		"Una lenza, un amo, e qualcosa là sotto che sta decidendo se rispondere. Conosco la sensazione. Con i pesci, almeno, al massimo si perde un verme.",
		"Del galleggiante mi piace che sta zitto per un pezzo, e poi ti dice tutto con una parola sola.",
	},
	["cls.warlock.muse.w35.plain.011"] = {
		"Una trota vede un verme bello grasso sospeso a mezz'acqua, gratis, e non si fa domande. Le trote mi scoraggiano.",
		"Crosta di pane, buccia di formaggio, verme. Scegliere l'esca è l'unica adulazione che pratico a cuor leggero.",
		"Il luccio, almeno, ha la faccia di chi l'amo prima lo esamina.",
	},
	["cls.warlock.muse.w35.plain.012"] = {
		"Prima di giocare chiedo le regole. Poi le eccezioni. A quel punto qualcuno ha già sbuffato e messo via le carte.",
		"Le regole della casa saltano fuori sempre quando stai per vincere. Io me le faccio dire mentre sto ancora perdendo.",
	},
	["cls.warlock.muse.w35.plain.013"] = {
		"Alla volpe e le oche tutti vogliono fare la volpe. Io prendo le oche. Lente, noiose, e alla fine c'è una volpe in un angolo che non capisce.",
		"A me date la parte con tanti pezzettini e niente gloria. Mi piace troppo vedere un cerchio che si chiude.",
	},
	["cls.warlock.muse.w35.plain.014"] = {
		"Il ritornello non lo canto finché non ho sentito tutte le parole. Ripetere una cosa tre volte, in coro, ad alta voce, non è uno scherzo.",
		"Con una bella melodia la gente ripete qualunque cosa. A ogni tavolata sembro l'unica persona che se ne preoccupa.",
	},
	["cls.warlock.muse.w35.plain.015"] = {
		"Gli indovinelli mi mettono a disagio. Uno sa già tutto, l'altro deve rispondere, e nessuno chiede mai cosa succede se sbagli.",
		"Di un indovinello cerco la risposta che farebbe meno danni. Quasi mai è quella giusta, e rovina la festa.",
	},
	["cls.warlock.muse.w35.plain.016"] = {
		"Chiavi che non aprono niente: ecco cosa collezionerei, se mi lasciassi andare. Un cassetto intero di porte che non daranno mai fastidio.",
		"Una chiave senza serratura è l'oggetto più riposante che conosca. Da lì non entrerà mai nessuno.",
	},
	["cls.warlock.muse.w35.plain.017"] = {
		"Bottoni spaiati, mattonelle scheggiate, chiodi storti. Alle cose inutili voglio bene: nessuno cerca mai di convincerti a cederle.",
		"Il bello di un chiodo storto è che non mi hanno mai fatto un'offerta per averlo.",
	},
	["cls.warlock.muse.w35.plain.018"] = {
		"Se il venditore accetta troppo in fretta, rimetto giù le rape. Un affare onesto deve bruciare un pochino a qualcuno.",
		"Chi vende brontolando dice la verità. È quello allegro che ha messo le prugne molli in fondo al cesto.",
	},
	["cls.warlock.muse.w35.plain.019"] = {
		"Finita una lettera, tiro una riga nello spazio vuoto sopra la firma. È solo un biglietto per il calzolaio. Però.",
		"Il bianco in fondo a una pagina mi dà fastidio: potrebbe scriverci chiunque. Di solito lo riempio con una gallina.",
		"Mai firmare un foglio bianco. Prima disegnaci una gallina.",
	},
	["cls.warlock.muse.w35.plain.020"] = {
		"'Spero che la presente ti trovi bene.' E se ti trova male? Nessuno scrive mai cosa deve fare la lettera in quel caso.",
		"'Sempre a tua disposizione.' Lì mi blocco ogni volta, con la penna a mezz'aria. Sempre quanto? Disposizione per cosa?",
	},
	["cls.warlock.muse.w35.plain.021"] = {
		"A una sedia che traballa basta un foglietto piegato sotto una gamba. Io prima controllo sempre cosa c'è scritto sul foglietto.",
		"Con tre gambe uno sgabello non traballa mai. Chi ha aggiunto la quarta voleva farsi notare.",
	},
	["cls.warlock.muse.w35.plain.022"] = {
		"La chiocciola rientra, chiude casa e sigilla la fessura. Finalmente una bestia con un po' di giudizio.",
		"La chiocciola ha un tetto, nessun ospite e nessuna fretta. Avesse anche le tasche, la invidierei senza ritegno.",
	},
	["cls.warlock.muse.w35.plain.023"] = {
		"I ragni non li scaccio. Stanno nel loro angolo, finiscono quello che tessono, e non mi hanno mai chiesto niente.",
		"Il ragno prova ogni filo prima di mettersi nel mezzo. Io lo assumerei.",
	},
	["cls.warlock.muse.w35.plain.024"] = {
		"Le cornacchie ti guardano come se avessero appena finito di parlare di te.",
		"Con le cornacchie sono sempre gentile. Si ricordano le facce, e preferisco non scoprire a cosa serva l'elenco.",
		"La gazza vuole solo i cucchiai.",
	},
	["cls.warlock.muse.w35.plain.025"] = {
		"L'asino lo stimo. Ha sentito l'offerta e non si sposta.",
		"Nessuno ha mai convinto un asino a parole. Io la firma la farei mettere a lui.",
	},
	["cls.warlock.muse.w35.plain.026"] = {
		"Ti regalano una sciarpa e tu resti lì a cercare dov'è l'inganno. Lana. Guardi meglio, ed è sempre e soltanto lana.",
		"Con i regali sono un disastro. Dico grazie, lo rigiro, controllo cosa c'è sotto.",
	},
	["cls.warlock.muse.w35.plain.027"] = {
		"È un regalo. Non mi devi niente. Ho ricontrollato: proprio niente.",
		"Buon compleanno, in qualunque giorno cada. È un barattolo. Puoi metterci delle cose.",
	},
	["cls.warlock.muse.w35.plain.028"] = {
		"Non sto tramando. Mi annoio. La faccia è la stessa.",
		"Di' qualcosa. Una cosa qualunque. Parlami dell'orzo.",
		"Niente di sinistro. Pensavo alle mensole.",
	},
	["cls.warlock.muse.w35.plain.029"] = {
		"Quando smetto, apro una bottega di cappelli. Solo cappelli. Niente retrobottega.",
		"Sei tavolini, tè buono, e un cartello sulla porta: non si accettano proposte.",
		"Un forno, magari. Il fornaio non fa paura a nessuno.",
	},
	["cls.warlock.muse.w35.plain.030"] = {
		"La marmellata è frutta convinta a restare. Molto calore, molta dolcezza, e un coperchio che non si alza tanto per controllare.",
		"Su ogni barattolo scriverei cosa contiene, chi l'ha chiuso e quando si può aprire. Per le cotogne, forse, è un po' troppo.",
	},
	["cls.warlock.muse.w35.plain.031"] = {
		"Una porta che si incastra la spingono, la prendono a calci, la insultano. Io prima busso. A volte non voleva altro.",
		"Ho un debole per le porte che si incastrano. Ti obbligano a fare sul serio.",
	},
	["cls.warlock.muse.w35.plain.032"] = {
		"Oliare il cardine? E poi come faccio a saperlo?",
		"Prima la alzi, poi spingi. Ogni porta difettosa ha la sua parola d'ordine.",
	},
	["cls.warlock.muse.w35.plain.033"] = {
		"In fila sto esattamente dove la fila mi mette. Con i confini segnati per terra non discuto mai.",
		"Passi alla fila più veloce e quella si pianta all'istante. Ormai ho concluso che dipende da me.",
	},
	["cls.warlock.muse.w35.plain.034"] = {
		"Prima tu. No, sul serio. Mi piace vedere cosa succede a chi va per primo.",
		"Non ho nessuna fretta. Ho notato che la cosa innervosisce.",
	},
	["cls.warlock.muse.w35.plain.035"] = {
		"Due vicini si fanno la guerra per una siepe mezza vita, e poi si piangono a vicenda al funerale. Le lingue morte si capiscono meglio.",
		"Non è mai per la siepe. Io però la siepe chiederei di vederla.",
	},
	["cls.warlock.muse.w35.plain.036"] = {
		"Ti dicono 'bel tempo, eh' e aspettano. Se faccio di sì, non so mai a cosa ho acconsentito.",
		"Due sconosciuti che parlano del tempo si tengono aperta la porta a vicenda, e non passa nessuno.",
	},
	["cls.warlock.muse.w35.plain.037"] = {
		"I calzini spariscono uno alla volta, mai in coppia. Nessuno chiede dove vadano. Non lo chiedo neanch'io, e ho i miei motivi.",
		"Di due calzini identici, uno è il preferito. L'altro lo sa.",
		"C'è qualcuno che li ha tutti, quelli di sinistra.",
	},
	["cls.warlock.muse.w35.plain.038"] = {
		"si disegna sul palmo un cerchietto di gesso perfetto, lo studia, e ci aggiunge picciolo e foglia: una mela.",
		"scarabocchia una chiocciola su un pezzetto di carta, poi ci riflette e la chiude dentro un quadrato.",
	},
	["cls.warlock.muse.w35.plain.039"] = {
		"spiega una lista della spesa, la legge, la gira per assicurarsi che dietro non ci sia niente, e la rilegge.",
		"guarda storto un foglietto, lo capovolge, e riprende a leggere con molta più sicurezza.",
	},
	["cls.warlock.muse.w35.plain.040"] = {
		"recita a fior di labbra le due parti di una piccola lite, su uno steccato a quanto pare, e dà ragione allo steccato.",
		"storce la bocca per un sapore tornato in mente. Cavolo, con ogni probabilità.",
	},
	["cls.warlock.muse.w35.rite.001"] = {
		"Col naso chiuso ogni M diventa una B. Ci sono nomi in cui la differenza si sente parecchio.",
		"Chiama un servo col raffreddore e ti si presenta il cugino.",
		"Naso chiuso, libro chiuso.",
	},
	["cls.warlock.muse.w35.rite.002"] = {
		"Più piano. No, più piano. Quella è un'altra parola, e ha i denti.",
		"L'accento va sulla seconda sillaba. Se lo metti sulla prima, l'hai invitato a fermarsi.",
		"L'acca è muta. Però guai a dimenticarla.",
	},
	["cls.warlock.muse.w35.rite.003"] = {
		"prova tre volte una consonante dura, ogni volta un po' più ruvida, e pare preferire la seconda.",
		"ripete a bassa voce una sola sillaba, finché non sembra più appartenere a nessuna parola.",
	},
	["cls.warlock.muse.w35.rite.004"] = {
		"Che fa uno stregone quando perde un dente davanti? Reimpara mezzo mestiere, immagino.",
		"Anche i denti sono attrezzi. I manuali non lo dicono, poi un giorno ti serve una S.",
	},
	["cls.warlock.muse.w35.rite.005"] = {
		"arrota una R ben più a lungo di quanto richieda qualunque parola, e ne sembra piuttosto {g:fiero|fiera}.",
		"si schiarisce la gola, prova una vocale lunga in alto, poi in basso, e si assesta dalle parti della cantina.",
	},
	["cls.warlock.muse.w35.rite.006"] = {
		"Nelle lingue antiche ho una pronuncia orrenda. Me lo dicono gli unici in grado di giudicare.",
		"Su quelle pagine chiunque ha un accento. L'importante è che la seconda volta sia lo stesso.",
	},
	["cls.warlock.muse.w35.rite.007"] = {
		"Le radici durano un inverno, i sali sempre, e tutto quello che ti vendono per 'fresco' mentiva già in bottega.",
		"In questo mestiere prima o poi scade tutto, anche i veleni. Non so perché, ma mi consola.",
		"Polvere che fa i grumi, polvere finita.",
	},
	["cls.warlock.muse.w35.rite.008"] = {
		"Quando i topi trovano le erbe secche, guarda cosa avanzano. Nessun perito costa meno.",
		"Se una polvere non la toccano neanche i topi, vorrei sapere che cosa hanno sentito dire.",
	},
	["cls.warlock.muse.w35.rite.009"] = {
		"'Polvere di dente di drago', dice l'etichetta. È mucca. È sempre mucca.",
		"Dente di drago a due monete il vasetto? C'è una mucca che avrebbe da ridire.",
		"Quel drago muggiva.",
	},
	["cls.warlock.muse.w35.rite.010"] = {
		"si annusa due dita che un tempo devono aver tenuto una polvere, e le pulisce sulla fodera, non sul davanti.",
		"strofina adagio il pollice sull'indice, quasi a giudicare la grana di una polvere finissima.",
	},
	["cls.warlock.muse.w35.rite.011"] = {
		"La mia lista ha nove voci. Le leggo forte, perché a mente mi promuovo sempre.",
		"La nona voce della lista dice: torna alla prima.",
		"Nove voci. Dieci sarebbe vanità.",
	},
	["cls.warlock.muse.w35.rite.012"] = {
		"Ogni riga di una lista di precauzioni è la giornata peggiore di qualcuno, scritta in piccolo.",
		"In fondo a ogni lista c'è una regola così strana che a qualcuno dev'essere capitato per forza.",
	},
	["cls.warlock.muse.w35.rite.013"] = {
		"apre un pezzo di carta piegato mille volte, spunta nell'aria una riga dopo l'altra e lo richiude sulle stesse pieghe stanche.",
		"recita un elenco toccandosi una nocca per ogni voce, si ritrova con una nocca in più e ricomincia dalla prima.",
	},
	["cls.warlock.muse.w35.rite.014"] = {
		"Sale, spago, acqua, uscita. Soprattutto l'uscita.",
		"Ho controllato? Ho controllato. E dopo aver controllato, ho controllato?",
		"Un secchio d'acqua. Se lo dimenticano tutti, il secchio.",
	},
	["cls.warlock.muse.w35.rite.015"] = {
		"Con la stanchezza dimentico un passaggio, con la furbizia lo salto. La lista serve soprattutto nei giorni furbi.",
		"Il passaggio di cui sono {g:sicuro|sicura} è quello che controllo mettendoci sopra la mano.",
	},
	["cls.warlock.muse.w35.rite.016"] = {
		"Tra la gente di cantina si racconta di un tale che tracciò il cerchio più bello della città, e solo dopo si accorse da che parte stava.",
		"Riga perfetta, curva perfetta, lato sbagliato.",
	},
	["cls.warlock.muse.w35.rite.017"] = {
		"Ho sentito di uno che starnutì sull'ultima parola. Sta bene. Però adesso ride in un altro modo.",
		"Uno starnuto al momento sbagliato, e quello che arrivò fu gentilissimo e chiese di un'altra persona.",
	},
	["cls.warlock.muse.w35.rite.018"] = {
		"A lume di candela, zucchero e sale sono gemelli. Qualcuno l'ha scoperto, e le formiche ne parlano ancora con affetto.",
		"Il sale va assaggiato prima di versarlo. Una barriera di zucchero non ferma nessuno e invita le formiche.",
		"Sale. Mica zucchero. Sale. Va assaggiato.",
	},
	["cls.warlock.muse.w35.rite.019"] = {
		"Sai cosa rovina quasi tutti i riti? L'orlo di chi ha tracciato le righe.",
		"Quel poveretto non l'ha fregato nessun demone. Si è girato, e la veste ha spazzato via la riga.",
		"Occhio all'orlo. Sempre all'orlo.",
	},
	["cls.warlock.muse.w35.rite.020"] = {
		"Il mio incidente preferito: un tale rimasto un giorno intero nella propria barriera, a cercare di ricordarsi la parola di chiusura.",
		"Esplosioni, sempre esplosioni. Di quello che si scordò semplicemente come si finiva non parla nessuno.",
	},
	["cls.warlock.muse.w35.rite.021"] = {
		"Di un banco da lavoro immacolato non mi fido. O non ci succede niente, o ci è successo qualcosa.",
		"Fammi vedere il banco e ti dico lo stregone. Gli aloni di bicchiere vanno bene. Se l'alone è d'altro, saluto.",
	},
	["cls.warlock.muse.w35.rite.022"] = {
		"Ci sono stregoni ordinati e stregoni pieni di aneddoti. Con i secondi ci si beve, con i primi si lavora.",
		"Un collega disordinato è un'ottima compagnia, a due valli di distanza.",
	},
	["cls.warlock.muse.w35.rite.023"] = {
		"I miei appunti sono in ordine perfetto: quello in cui mi sono caduti.",
		"Con sale e spago sono la precisione in persona, col resto un disastro. I miei cassetti non devono mai testimoniare.",
		"Riti in ordine. Il resto, lasciamo stare.",
	},
	["cls.warlock.muse.w35.rite.024"] = {
		"'Non aprire' non mi dice niente. Non aprire perché? Mai, o solo vicino alle tende?",
		"Prima l'etichetta, poi il contenuto. Al contrario, stai già tirando a indovinare.",
		"Meglio un vasetto vuoto col nome che uno pieno senza.",
	},
	["cls.warlock.muse.w35.rite.025"] = {
		"Le etichette scrivile pensando che le leggerai nel panico. Perché andrà così.",
		"È un uno o un sette? Con certa gente non si sa mai se è un uno o un sette.",
		"Il trattino sul sette, per cortesia. È tutto quello che chiedo.",
	},
	["cls.warlock.muse.w35.rite.026"] = {
		"Su ogni vasetto andrebbe la data, per riguardo a chi un giorno svuoterà lo scaffale, reggendoli uno per uno a braccio teso.",
		"Un'etichetta chiara è una piccola gentilezza verso uno sconosciuto con la scopa.",
	},
	["cls.warlock.muse.w35.rite.027"] = {
		"avvicina un pezzo di carta, lo allontana, lo riavvicina: c'è da dirimere una vecchia lite fra un uno e un sette.",
		"strizza gli occhi su qualcosa di minuscolo scritto dentro il polsino, lo legge ad alta voce e dubita della seconda cifra.",
	},
	["cls.warlock.muse.w35.rite.028"] = {
		"Provo lasciando fuori i nomi. Il silenzio al posto del nome è la parte che curo di più.",
		"La prima prova senza polveri, la seconda senza voce, la terza solo in testa, camminando.",
	},
	["cls.warlock.muse.w35.rite.029"] = {
		"ripassa con le mani una breve sequenza, sinistra, destra, sinistra, e si acciglia quando la destra arriva in anticipo.",
		"fa il gesto di versare, senza niente da versare, e controlla che non sia caduta una goccia.",
		"prova un inchino piccolissimo e molto corretto.",
	},
	["cls.warlock.muse.w35.rite.030"] = {
		"Prima si prova a secco. Quello che va storto a mani vuote va storto anche a mani piene.",
		"Una volta senza parole, una volta senza sale. Poi la cena. Poi sul serio.",
		"Prima a secco. Sempre.",
	},
	["cls.warlock.muse.w35.rite.031"] = {
		"Quasi tutti provano la parte in cui va bene. Io provo il momento in cui si spegne la candela e manca una parola.",
		"Mi alleno a dimenticare. A metà scelgo una riga e fingo di averla persa. E adesso? La lezione è lì.",
	},
	["cls.warlock.muse.w35.rite.032"] = {
		"La ciotola, lo spago, il braciere: tutto ha un parente povero. Il sale no. Nemmeno l'attenzione.",
		"Gli attrezzi si prestano, le polveri si comprano. La mano ferma bisogna portarsela da casa.",
	},
	["cls.warlock.muse.w35.rite.033"] = {
		"'O qualcosa di simile', finisce la ricetta. No. Qualcosa di simile mai.",
		"Se ci metti una cosa che ci somiglia, ti arriva una cosa che ci somiglia.",
	},
	["cls.warlock.muse.w35.rite.034"] = {
		"Chiedimi un mantello, una ciotola, un favore. Lo spago per misurare, no.",
		"Gli attrezzi non li presto. Tornano indietro con le abitudini degli altri.",
	},
	["cls.warlock.muse.w35.rite.035"] = {
		"Una pietra della salute si rapprende come il vetro: un attimo di troppo e si appanna, uno di meno e resta un sasso tiepido.",
		"Le pietre della salute venute storte funzionano come le belle. Però, potendo, ne regalo una bella.",
	},
	["cls.warlock.muse.w35.rite.036"] = {
		"Le pietre della salute non si masticano. Possibile che lo si debba ripetere?",
		"Una pietra della salute non è un gioiello, eppure ne ho vista una montata su un anello.",
		"Si stringe. Non si lecca.",
	},
	["cls.warlock.muse.w35.rite.037"] = {
		"Quante schegge d'anima bastano? Una più di quelle previste. I piani li scrivono gli ottimisti.",
		"Faccio i piani partendo dalle schegge: quante ne servono, quante ne avanzano, di quante mi pentirò.",
	},
	["cls.warlock.muse.w35.rite.038"] = {
		"chiude le mani a coppa intorno al nulla e le ruota adagio: il gesto che arrotonda una pietra della salute.",
		"prova a vuoto la piccola torsione che sigilla una scheggia d'anima, e corregge l'angolo.",
	},
	["cls.warlock.muse.w35.rite.039"] = {
		"Di una pietra dell'anima, farla è la metà facile. La metà difficile è decidere a chi darla.",
		"La pietra dell'anima va a chi cura. Gli eroi hanno le canzoni, chi cura riporta a casa tutti quanti.",
		"La pietra a chi cura. Poi si discute.",
	},
	["cls.warlock.muse.w35.rite.040"] = {
		"Le pietre dell'anima scadono, come il latte. Prima di buttarti nella mischia, chiedi di quando è.",
		"La pietra dell'anima è una chiave di riserva. E le chiavi di riserva si perdono.",
	},
	["cls.warlock.muse.w35.rite.041"] = {
		"Per il rituale d'evocazione mi servono due aiutanti. Non i due che ridacchiano.",
		"Le mie regole per gli aiutanti: mani ferme, piedi fermi e niente battute finché non si richiude.",
		"Due aiutanti. Sobri.",
	},
	["cls.warlock.muse.w35.rite.042"] = {
		"Il rituale d'evocazione vuole tre paia di mani, e un paio è sempre appena andato a comprare le frecce.",
		"Chi viene evocato da mezzo mondo di distanza stava sempre facendo altro. C'è chi arriva col cucchiaio in mano.",
	},
	["cls.warlock.muse.w35.rite.043"] = {
		"sistema due aiutanti immaginari con piccoli gesti precisi, poi ne sposta uno di mezzo passo a sinistra.",
		"misura con le mani la larghezza di un portale d'evocazione, poi la allarga, forse pensando a qualcuno in armatura pesante.",
	},
	["cls.warlock.muse.w35.rite.044"] = {
		"Esiliare è come riordinare: per un po' una cosa non è più dov'era. Quel po' va usato bene.",
		"Un esilio non lo conto mai fino in fondo. Mi fermo cinque prima e mi preparo.",
		"Prima si esilia, poi si riordina. Vantarsi, mai.",
	},
	["cls.warlock.muse.w35.veil.001"] = {
		"Fabbricare candele: spiega le scottature, l'odore, gli orari strani. E sulla cera nessuno fa mai la seconda domanda.",
		"Candelaio: noioso, unto, pieno di fuocherelli.",
	},
	["cls.warlock.muse.w35.veil.002"] = {
		"Di' che rileghi libri, e qualcuno arriverà con un libro. Meglio vantare un mestiere di cui nessuno ha urgenza.",
		"Ogni finto mestiere ha un punto debole: i clienti.",
		"Racconti di aggiustare orologi, e da quel momento ogni orologio fermo è una minaccia.",
	},
	["cls.warlock.muse.w35.veil.003"] = {
		"So qualcosa di luppolo, colla, anatre e tegole. Quanto basta per annoiare chiunque e farlo smettere di chiedere di me.",
		"Chiedimi pure che lavoro faccio. Ti piace la colla?",
	},
	["cls.warlock.muse.w35.veil.004"] = {
		"prova la schiena curva dell'impiegato, poi il passo largo del facchino, e li lascia perdere tutti e due.",
		"raddrizza le spalle da carrettiere, le lascia cadere da scrivano, e a giudicare dalla smorfia nessuna delle due parti convince.",
	},
	["cls.warlock.muse.w35.veil.005"] = {
		"Ho sentito di stregoni che aprirono una merceria per copertura e finirono col tenere più ai bottoni che al resto. Non so decidere se sia una sconfitta.",
		"A forza di fingersi apicoltori ci si ritrova col miele, le punture e un parere sul trifoglio. La bugia paga in natura.",
	},
	["cls.warlock.muse.w35.veil.006"] = {
		"Erborista? Dicono tutti erborista. Un po' di fantasia.",
		"Se proprio devi mentire sul mestiere, non dire erborista. Le guardie l'erborista l'hanno già sentito.",
		"Erborista no. Tutto, ma erborista no.",
	},
	["cls.warlock.muse.w35.veil.007"] = {
		"Le cipolle sopra. Oltre la quarta non scava nessuno.",
		"L'arte di fare i bagagli: in fondo quello che non sapresti spiegare, poi una coperta, poi calzini che nessuno vorrebbe toccare.",
		"La biancheria sporca ferma più perquisizioni di un lucchetto.",
	},
	["cls.warlock.muse.w35.veil.008"] = {
		"dà qualche colpetto alla propria roba finché non sembra più noiosa, e in cima lascia spuntare qualcosa di molto comune.",
		"sposta una cinghia finché il lato più pesante del carico non finisce dove si vede meno.",
	},
	["cls.warlock.muse.w35.veil.009"] = {
		"I libri sui demoni vanno dentro la copertina di un trattato sui fossi. Nessuno chiede in prestito un trattato sui fossi.",
		"Vuoi un libro al sicuro da ladri e lettori? Scrivi sul dorso: 'Imposte, volume sesto'.",
	},
	["cls.warlock.muse.w35.veil.010"] = {
		"Il nascondiglio migliore è quello che poi ti ricordi. Lo dico con una certa amarezza.",
		"Un nascondiglio troppo furbo funziona con tutti, e prima di tutto con chi ci ha messo la roba.",
	},
	["cls.warlock.muse.w35.veil.011"] = {
		"Se una guardia ti fruga nello zaino, dalle una mano. Mostrale tutto. Offrile la marmellata.",
		"Sii il bagaglio più noioso della settimana. Per passare un cancello non c'è altro segreto.",
	},
	["cls.warlock.muse.w35.veil.012"] = {
		"tasta la fodera del vestito in cerca di qualcosa di piatto, e la ricerca finisce senza che il viso cambi.",
		"controlla una cucitura al tatto, poi la liscia.",
	},
	["cls.warlock.muse.w35.veil.013"] = {
		"Due stregoni in mezzo alla folla si riconoscono da quello che evitano di calpestare. Gesso, perlopiù.",
		"Chi è del mestiere si tradisce davanti al cerchio bagnato di un boccale: gli occhi ci si fermano sopra.",
		"Si vede dalle mani. Tra tanti calli, ecco qualcuno che si è lavato un po' troppo bene.",
	},
	["cls.warlock.muse.w35.veil.014"] = {
		"fa un piccolo segno con due dita, basso, contro la cintura: uno di quei saluti destinati a una persona sola, o a nessuno.",
		"si liscia il mento con due dita, piano, nel modo in cui certa gente chiede una cosa senza chiederla.",
	},
	["cls.warlock.muse.w35.veil.015"] = {
		"Ti lavi parecchio le mani, per chi dice di fare il pane. Anch'io. Fermiamoci qui.",
		"Le mie maniche? Parliamo prima delle tue.",
	},
	["cls.warlock.muse.w35.veil.016"] = {
		"Incontrare un altro stregone in incognito è come trovare qualcuno con lo stesso cappotto preso in prestito. Un'occhiata, e ognuno cerca un'uscita diversa.",
		"Farsi riconoscere da uno del mestiere dovrebbe consolare. Invece tocca fare i conti: che cosa mi è scappato, e quanto se n'è visto?",
	},
	["cls.warlock.muse.w35.veil.017"] = {
		"Se c'è un demone nei paraggi, lo avverto. Più difficile è indovinare quale persona perbene finge di non averlo portato.",
		"Per sapere che c'è un demone serve un incantesimo. Per sapere di chi è, basta vedere chi si è messo a fischiettare.",
	},
	["cls.warlock.muse.w35.veil.018"] = {
		"Quello che temo è il saluto da un capo all'altro del mercato. 'Ehi! Non eri giù in cantina?' No. Mai. Ti sbagli.",
		"Ce n'è sempre uno che ti saluta col nome del mestiere, a gran voce, davanti al fornaio.",
	},
	["cls.warlock.muse.w35.veil.019"] = {
		"Guanti marroni. Quelli neri sembrano sempre sul punto di raccontare qualcosa.",
		"Mai comprare guanti dello stesso identico colore delle macchie. Il bottegaio se ne ricorda.",
	},
	["cls.warlock.muse.w35.veil.020"] = {
		"Beati i tintori. Blu fino ai gomiti, e al massimo gli chiedono che tinta è.",
		"Che invidia, i tintori: mani da delitto, e tutto il mercato li saluta.",
		"La fuliggine addosso a un fabbro è onestà. Addosso a chi studia, è un interrogatorio.",
	},
	["cls.warlock.muse.w35.veil.021"] = {
		"I guanti col caldo sollevano più domande delle mani che ci stanno dentro. Certi travestimenti ti indicano col dito.",
		"Chi non si toglie mai i guanti è come se lo gridasse. Ogni tanto vanno tolti, con noncuranza, e quel giorno le mani devono essere pulite.",
	},
	["cls.warlock.muse.w35.veil.022"] = {
		"tende le mani davanti a sé, le gira, e infila la peggiore in una piega della stoffa.",
		"si tira il polsino fin sulle nocche, e lascia fuori soltanto le dita presentabili.",
	},
	["cls.warlock.muse.w35.veil.023"] = {
		"Una veste tinta di nero ha già la faccia colpevole. Tingila color pappa d'avena, e in tasca ci puoi tenere un teschio.",
		"Il viola torna fuori alla luce di una lampada, qualunque tinta ci passi sopra. Tanto vale vestirsi di viola e prendersela col sarto.",
	},
	["cls.warlock.muse.w35.veil.024"] = {
		"C'è sempre un tale che spiega i demoni col boccale in mano, e li sbaglia tutti. Restare a sedere senza correggerlo è la disciplina più dura che conosca.",
		"Difficile da sopportare: un cretino che spiega i cerchi.",
	},
	["cls.warlock.muse.w35.veil.025"] = {
		"Potrei dirti una cosa che ti rovinerebbe la cena. Non lo faccio. Apprezza il riserbo.",
		"Non chiedermelo, ti prego. Mi piacerebbe troppo rispondere.",
	},
	["cls.warlock.muse.w35.veil.026"] = {
		"Un cerchio perfetto, chiuso senza una sbavatura, e nessuno a cui mostrarlo. I fornai questo problema non ce l'hanno.",
		"Ci sono mestieri con la vetrina. Nel mio, il capolavoro si cancella con uno straccio.",
	},
	["cls.warlock.muse.w35.veil.027"] = {
		"si raddrizza per annunciare qualcosa di strepitoso, e finisce col commentare lo stato dei propri stivali.",
		"sorride di un trionfo tutto suo, non trova un modo decente di spiegarlo, e trasforma il sorriso in un colpo di tosse.",
	},
	["cls.warlock.muse.w35.veil.028"] = {
		"La vanità ha smascherato più stregoni di tutte le guardie messe insieme. Basta sbagliare apposta la pronuncia della parola giusta, e guardare chi soffre.",
		"A un nemico un segreto lo nascondo per sempre. A chi mi dice 'scommetto che non ne sei capace', un minuto scarso.",
	},
	["cls.warlock.muse.w35.veil.029"] = {
		"A una persona cara, lo diresti? Non a cena. Non per lettera. Resta qualche momento cattivo e uno buono, che forse non saprei riconoscere.",
		"Se lo dicessi a qualcuno che mi è caro, comincerei dalla parte piccola. Poi guarderei la sedia: si avvicina, o si allontana?",
		"Dirlo è passare un peso. Prima vorrei chiedere a chi lo riceve se ha le mani libere.",
	},
	["cls.warlock.muse.w35.veil.030"] = {
		"La bugia li protegge: questa è la ragione che darei. L'altra è la loro faccia, un secondo dopo.",
		"Le grida si sopportano. È quel 'capisco', detto con educazione, che nessuno vuole sentire.",
	},
	["cls.warlock.muse.w35.veil.031"] = {
		"Diglielo, oppure no. Ma che non sia il libro a dirglielo per primo.",
		"Se ti vogliono bene, il gesso l'hanno notato da un pezzo.",
		"Scegli un giorno in cui non c'è niente sul fuoco.",
	},
	["cls.warlock.muse.w35.veil.032"] = {
		"Cosa vorrei da chi lo venisse a sapere? Il perdono no. Forse solo che ogni tanto mi chiedesse del lavoro.",
		"Sentirmi dire 'com'è andata?', e rispondere la verità. Rinuncerei a parecchie comodità, per questo.",
	},
	["cls.warlock.muse.w35.veil.033"] = {
		"prova una confessione a mezza voce, arriva fino a 'c'è una cosa che dovresti', e riparte dall'inizio.",
		"muove le labbra su tre parole difficili, e alla seconda rinuncia.",
	},
	["cls.warlock.muse.w35.veil.034"] = {
		"C'è un tipo di oste che ti dà la camera sopra la stalla, dove certi rumori non contano, e non ti dice perché. A quelli lascio la mancia.",
		"C'è chi sa, e ti vende il gesso senza una parola, e lo avvolge in carta semplice. Il mondo sta in piedi grazie a gente così.",
	},
	["cls.warlock.muse.w35.veil.035"] = {
		"Chi ti dice 'non voglio saperlo' lo sa già.",
		"'Riguardati, qualunque cosa tu faccia.' Una frase così la puoi girare da ogni lato: il rimprovero non c'è.",
	},
	["cls.warlock.muse.w35.veil.036"] = {
		"Tu lo sai. Io so che lo sai. Parliamo di mele?",
		"Grazie di non averlo chiesto. Dico sul serio.",
		"Non dire niente. Ti riesce benissimo.",
	},
	["cls.warlock.muse.w35.veil.037"] = {
		"Il silenzio può essere una gentilezza, o qualcuno che aspetta l'offerta giusta. Visti da fuori, si somigliano.",
		"Chi sa e tace tiene in mano il capo di uno spago. Quasi nessuno tira. Dov'è lo spago, però, preferisco saperlo.",
	},
	["cls.warlock.muse.w35.veil.038"] = {
		"I vecchi ci arrivano per primi: ne hanno visti tanti, nascondere qualcosa. Poi danno un colpetto alla mano macchiata e chiedono se mangi abbastanza.",
		"Un certo tipo di fornaio ti porge il pane, ti guarda le dita, e osserva soltanto che la crosta è venuta bene.",
	},
	["cls.warlock.muse.w35.veil.039"] = {
		"{g:Stregone|Strega}. Sì, hai sentito bene. Altre domande?",
		"{g:Stregone|Strega}, visto che lo chiedi. Svenire è facoltativo.",
		"Nascondersi rovina la schiena. {g:Stregone|Strega}. Ecco fatto.",
	},
	["cls.warlock.muse.w35.veil.040"] = {
		"C'è chi se lo porta addosso: teschi, corna, rune lungo l'orlo. Coraggio o cattivo sarto, non saprei dire.",
		"I tipi vistosi, tutti teschi e viola, sono il miglior travestimento che quelli discreti abbiano mai avuto.",
	},
	["cls.warlock.muse.w35.veil.041"] = {
		"Basta dirlo subito, chiaro e tondo, e al pettegolezzo non resta niente da vendere.",
		"Nascondersi è un lavoro. Io ne ho già uno.",
	},
	["cls.warlock.muse.w35.veil.042"] = {
		"si arrotola le maniche fino al gomito, macchie comprese, e le lascia così.",
		"si pulisce i palmi sul davanti del vestito, gesso compreso, e lascia che i segni si vedano.",
	},
	["cls.warlock.muse.w35.veil.043"] = {
		"La vergogna è una pessima serratura: chi ha la chiave resta chiuso dentro, e dal buco guardano tutti.",
		"E se non m'importasse, di chi lo sa? Provo il pensiero come un cappello. È più comodo di quanto sembri.",
	},
	["cls.warlock.muse.w35.veil.044"] = {
		"si infila un mozzicone di gesso dietro l'orecchio, bene in vista, come un falegname qualunque.",
		"fa girare un mozzicone di gesso tra le dita, senza nasconderlo, e senza darne spiegazioni.",
	},
	["cls.warlock.muse.w35.will.001"] = {
		"La tentazione col mantello foderato di rosso non l'ho mai vista. È una scorciatoia di quattro parole a metà di una pagina lunga, in un giorno di stanchezza. E funzionerebbe.",
		"Quattro parole al posto di quaranta. La cattiva strada è quasi tutta qui: si copia meno.",
	},
	["cls.warlock.muse.w35.will.002"] = {
		"Una pipa saprei accenderla con una parola. Uso l'acciarino e impreco, come tutti.",
		"Prima l'acciarino. La parola la tengo per quando l'acciarino si arrende.",
		"Con una parola farei prima. Acciarino, allora.",
	},
	["cls.warlock.muse.w35.will.003"] = {
		"Undici persone davanti a me dal fornaio, e conosco uno sguardo che svuoterebbe la bottega. Studio le pagnotte, invece. Il dodicesimo posto è più che dignitoso.",
		"Fare la fila quando si sa come saltarla: per questo non danno medaglie. Ho chiesto in giro.",
	},
	["cls.warlock.muse.w35.will.004"] = {
		"fa per schioccare due dita, le ferma a un pelo l'una dall'altra e con quelle si gratta un gomito.",
		"allunga la mano verso un filo che pende dalla manica, resta lì a un dito di distanza, e la mano finisce in tasca, tutta intera.",
	},
	["cls.warlock.muse.w35.will.005"] = {
		"Cosa farei per un trono? Niente. Adesso chiedimi cosa farei per un paio di calze asciutte, e guarda come ci penso.",
		"I troni non mi dicono nulla. Sulle calze asciutte potrei sedermi a trattare.",
		"Una corona? No. Una sedia coi braccioli? Sentiamo.",
	},
	["cls.warlock.muse.w35.will.006"] = {
		"Una prugna candita resta nel suo cartoccio, sempre. Lei crede che la tenga per dopo. Invece sta di guardia.",
		"L'ultima caramella la lascio nel sacchetto. È la serratura più economica che possiedo, e la provo ogni giorno.",
	},
	["cls.warlock.muse.w35.will.007"] = {
		"Per favore lo dico alle ostesse, mai dentro un cerchio. Le disgrazie nascono quando si fa confusione.",
		"Il per favore è roba da persone. Dentro un cerchio è una finestra aperta.",
	},
	["cls.warlock.muse.w35.will.008"] = {
		"Dieci righe di copiatura prima di una riga che mi piaccia. Quelle storte non valgono. E siccome a giudicare sono io, sorveglio il giudice.",
		"Prima le dieci righe noiose, poi la pagina che voglio davvero, come il dolce.",
		"Le righe noiose per prime. Sempre.",
	},
	["cls.warlock.muse.w35.will.009"] = {
		"Ogni tanto il mestiere lo poso per un giorno intero. Niente parole, niente gesso, nessuna candela accesa a mano. A metà sto contando i cucchiai: segno che ci voleva.",
		"Un giorno senza magia. Divento di una compagnia pessima, e tengo duro.",
	},
	["cls.warlock.muse.w35.will.010"] = {
		"Quando mi arrabbio conto fino a venti in una lingua morta. Il tredici non ce l'ha, quindi mi tocca girarci intorno, e nel frattempo l'imbecille di solito se n'è andato.",
		"Le lingue morte fanno bene al carattere. La furia, a metà di una declinazione, passa a chiunque.",
		"Fino a venti, in lingua morta. Adagio.",
	},
	["cls.warlock.muse.w35.will.011"] = {
		"Se grido, va tutto bene. Se ti ringrazio due volte, cerca la porta.",
		"Rabbia? Macché. Ho solo cominciato a chiamarti col titolo per intero.",
		"Quando divento cortese, un passo indietro.",
	},
	["cls.warlock.muse.w35.will.012"] = {
		"piega un fazzoletto in due, poi in due, poi in due, finché non resta più niente da dimezzare, e solo allora parla.",
		"si liscia una manica dal gomito in giù, piano, come si calma un cavallo.",
	},
	["cls.warlock.muse.w35.will.013"] = {
		"Una gomitata nelle costole, e la maledizione è pronta prima che il gomito si sposti. La rimando indietro. Tante mie buone azioni sono così: a uno sconosciuto non succede niente.",
		"Mi viene prima una maledizione di un permesso. Perciò mi esercito sul permesso.",
		"Non l'ho detta. Vale come lavoro.",
	},
	["cls.warlock.muse.w35.will.014"] = {
		"La curva, il peso del gesso, i due capi che si incontrano da soli: ho una bella mano. Farei anche professione di modestia, ma poi chi lo viene a sapere?",
		"I cerchi mi vengono meglio di quanto lasci credere. Ecco, l'ho detto all'unica persona di cui mi fido.",
	},
	["cls.warlock.muse.w35.will.015"] = {
		"Non mi serve aiuto. Mi serve che tu smetta di guardarmi mentre non mi serve.",
		"La strada la chiedo appena ho la certezza di averla persa. La certezza non ce l'ho mai.",
		"Aiuto? No. Pubblico? Dipende da come va.",
	},
	["cls.warlock.muse.w35.will.016"] = {
		"Al tavolo accanto qualcuno dice genitivo dove è chiaramente dativo, e io continuo a bere la mia birra. Ci vorrebbe un giorno di festa.",
		"Due date sbagliate, una guerra fuori posto, e io rispondo solo mah. La gente non ha idea di quanto mi costi.",
		"Dativo. E da parte mia, neanche una sillaba.",
	},
	["cls.warlock.muse.w35.will.017"] = {
		"mormora una frase, ne corregge la grammatica, e con la correzione mette su una faccia insopportabile.",
		"si raddrizza il colletto liso come un magistrato si aggiusterebbe la collana d'ufficio.",
	},
	["cls.warlock.muse.w35.will.018"] = {
		"La battuta perfetta sul cappello di qualcuno: cinque parole, nessun superstite. Resta qui con me, e il cappello se ne va contento.",
		"Le cattiverie mi arrivano sulla lingua già lucidate. E io diffido dei lavori che non ricordo di aver fatto.",
		"Aceto. Mandare giù.",
	},
	["cls.warlock.muse.w35.will.019"] = {
		"Se mi chiedi a cosa penso, rispondo: alla minestra. Alla minestra non ci penso quasi mai.",
		"Avevo una cosa da dire. Era ottima. Non c'è di che.",
		"Lascia stare. Era solo una cosa arguta.",
	},
	["cls.warlock.muse.w35.will.020"] = {
		"attacca una parola con una consonante dura, la trasforma in un colpo di tosse e finisce col dire qualcosa sui bottoni.",
		"stringe le labbra e dedica a un polsino tutta l'attenzione del mondo.",
	},
	["cls.warlock.muse.w35.will.021"] = {
		"Un gomito rattoppato, tenuto girato dall'altra parte: è lì che una parola farebbe male. Lo vedo subito, e mi metto a parlare della strada.",
		"Trovare il punto debole di uno sconosciuto mi porta via un minuto. Poi comincia il lavoro vero: lasciarlo dov'è.",
	},
	["cls.warlock.muse.w35.will.022"] = {
		"Uno spillo piantato nella candela, dove si è deciso di smettere. Quando cade si smette, anche a metà parola. Detesto quel rumorino. Non ha mai avuto torto.",
		"La candela, sullo spillo, non discute. Io sì, quindi lascio decidere a lei.",
		"Spillo a terra, mani ferme.",
	},
	["cls.warlock.muse.w35.will.023"] = {
		"Il giocatore che si alza mentre vince, per tutto il tavolo è un fesso. Una volta alla settimana provo a essere quel fesso.",
		"Il gesso va posato quando la linea viene una meraviglia. È come lasciare un banchetto prima dell'arrosto.",
	},
	["cls.warlock.muse.w35.will.024"] = {
		"Può bastare. Parlavo con me, ma se ti serve prendilo pure.",
		"Basta così. No, non tu.",
		"Ho detto basta. Ma mi ascolto, quando parlo?",
	},
	["cls.warlock.muse.w35.will.025"] = {
		"comincia un anello di gesso sul palmo e lo cancella un attimo prima che i capi si tocchino.",
		"alza la mano per continuare, la guarda, e la cala come un ponte levatoio.",
	},
	["cls.warlock.muse.w35.will.026"] = {
		"La moneta va sotto il piatto, mai sopra. Sopra, mi correrebbero dietro per restituirmela.",
		"Lascio una moneta e sparisco prima che alzino il piatto. Da certi cerchi sono {g:uscito|uscita} con meno cautela.",
		"Moneta sotto il piatto. Poi via.",
	},
	["cls.warlock.muse.w35.will.027"] = {
		"Io non c'entro. Le staccionate si aggiustano da sole, succede di continuo.",
		"Se racconti che ho avuto un gesto gentile, nego tutto, e le bugie mi riescono benissimo.",
		"Buone azioni? Tu cerchi qualcuno con un cappello migliore.",
	},
	["cls.warlock.muse.w35.will.028"] = {
		"Un nido di vespe sopra il bucato di una vedova, una parola detta piano quando non c'è nessuno, e niente più vespe. Lei ringrazia la fortuna. Bene così.",
		"La maledizione riuscita meglio è quella sul vilucchio, nei fagioli di qualcun altro.",
	},
	["cls.warlock.muse.w35.will.029"] = {
		"tira fuori qualche rame, lo guarda storto, e ne mette due in una tasca a parte, quella da cui non si spende mai niente.",
		"fa scorrere un rame sulle nocche e lo fa sparire: il trucco più semplice del mondo, quello che i bambini piccoli chiedono due volte.",
	},
	["cls.warlock.muse.w35.will.030"] = {
		"Se porto il sacco a un vecchio, brontolo per tutta la strada. {g:Uno stregone|Una strega} che lo facesse volentieri gli metterebbe paura.",
		"Fare un favore con la faccia scocciata. Si ricevono molte meno domande.",
		"Brontolare, sollevare, negare tutto.",
	},
	["cls.warlock.muse.w35.will.031"] = {
		"Non lasciarmi senza far niente. Dammi dei fagioli da sgranare. Parlo sul serio.",
		"Quando mi annoio sgrano fagioli. Altrimenti ci sono le note a piè di pagina, e nelle note ci si fa male.",
		"Fagioli. Bottoni. Qualunque cosa. In fretta.",
	},
	["cls.warlock.muse.w35.will.032"] = {
		"si disegna un cerchio minuscolo alla base del palmo, gli aggiunge orecchie e baffi e lo cancella.",
		"mette in fila tre bottoni sul palmo, per grandezza, poi per colore, poi li fa sparire in tasca un po' troppo in fretta.",
	},
	["cls.warlock.muse.w35.will.033"] = {
		"Lo chiamano sangue freddo. Era solo una pausa per pensare, e dopo sarebbe stato imbarazzante spostarsi.",
		"Togli il fastidio di farmi spingere, e di coraggio in fondo alla pentola non so quanto ne resta.",
	},
	["cls.warlock.muse.w35.will.034"] = {
		"Coraggio? No, spirito di contraddizione. Visto da davanti è uguale.",
		"Scapperei volentieri, ma ormai ho detto in giro che resto.",
		"Dimmi che non si può fare, e poi spostati.",
	},
	["cls.warlock.muse.w35.will.035"] = {
		"serra la mascella, la allenta, e la serra un po' più forte di prima.",
		"sporge il mento verso nessuno in particolare, lo tiene lì, e a quanto pare vince.",
	},
	["cls.warlock.muse.w35.will.036"] = {
		"Prima delle parole difficili mi tremano le mani. Le lascio fare. Smettono verso la seconda riga, e chi può dire che non fosse la candela?",
		"Le ginocchia abbiano pure tutta la paura che vogliono. Tanto non sono loro a leggere.",
		"Tremate, allora. E intanto si legge.",
	},
	["cls.warlock.muse.w35.will.037"] = {
		"Certi giorni pesa tutto quanto una bisaccia. Me ne accorgo dopo tre miglia, quando scopro che stavo guardando le siepi.",
		"Ci sono giorni in cui sono soltanto una persona con un pollice sporco d'inchiostro, e chi lo crede non lo correggo.",
	},
	["cls.warlock.muse.w35.will.038"] = {
		"Una giornata onesta la riconosco dagli stivali. Se li poso uno accanto all'altro, invece di calciarli via, non ho niente da nascondermi.",
		"Tutti e due gli stivali dritti. Lo sanno prima di me.",
	},
	["cls.warlock.muse.w35.will.039"] = {
		"In questo momento con me non ho niente da ridire. Parla piano, che non se ne accorga.",
		"Sono in pace. Dura poco, quindi sbrigati.",
		"Che silenzio. Nella mia testa, dico.",
	},
	["cls.warlock.muse.w35.will.040"] = {
		"gira le mani col palmo in su, le esamina come attrezzi presi in prestito, e a quanto pare non manca niente.",
		"infila le mani nelle maniche, una di qua e una di là, e le lascia lì, per una volta senza lavoro.",
	},
	["cls.warlock.muse.w35.will.041"] = {
		"La pace me l'aspettavo più grande. È come una tazza piena: ci si può anche camminare, se nessuno dà spintoni.",
		"Perdono è una parola grossa. Il giudice è uscito a mangiare, ha lasciato la finestra aperta, e io mi godo l'aria.",
	},
	["cls.warlock.muse.w35.will.042"] = {
		"So dire di no in sei lingue. Nella sesta fa un po' di fumo.",
		"La risposta era tutta lì. Di più sarebbe buona educazione.",
		"No, grazie. E anche no, senza grazie.",
	},
	["cls.warlock.muse.w35.will.043"] = {
		"Le lettere degli altri non le leggo, nemmeno aperte, nemmeno a rovescio. A rovescio leggo benissimo, quindi la fatica c'è.",
		"Una lettera aperta sul tavolo, e io guardo in su. Di soffitti ormai me ne intendo.",
	},
	["cls.warlock.muse.w35.will.044"] = {
		"Sugli animali non mi esercito. Né sui topi, né sui corvi, né sul ragno nel catino, che porto fuori su un cartoncino, protestando.",
		"Al ragno nel catino spettano un bicchiere, un cartoncino e un passaggio fino alla finestra. Il mestiere resta fuori.",
	},
	["cls.warlock.muse.w35.will.045"] = {
		"Non lo insegno per scommessa, né per un bacio, né per un barile di sidro. Sul sidro ho avuto un'esitazione.",
		"Vuoi una piccola dimostrazione? Guarda come allaccio uno stivale.",
		"Niente lezioni. Nemmeno per il sidro.",
	},
	["cls.warlock.muse.w35.will.046"] = {
		"Ai dadi il mestiere non lo uso mai. Perdo onestamente, quattro rami a seduta, e mi lamento come una persona onesta.",
		"Coi dadi in mano ho la fortuna di un fesso qualunque, e tale deve restare. La borsa mi ha pregato di ripensarci.",
	},
]==])
