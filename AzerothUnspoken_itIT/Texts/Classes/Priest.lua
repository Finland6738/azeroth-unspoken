-- Base texts in Italian, ADR 0063: the lines of the priest only (a rule that asks exactly this class). One source per
-- pack, context "class:priest": built at login only for a character of this class, let go otherwise (LANG-2). The rules
-- are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("class:priest", "itIT", "base_combat", [==[
	["battle.priest.01"] = {
		"Pregherò per la tua anima. Dopo.",
		"Ti benedirò volentieri. Prima, però, ti fermo.",
	},
	["victory.priest.01"] = {
		"Luce, accogli ciò che resta. Anche i perduti erano tuoi, un tempo.",
		"Che la Luce trovi quello che io non ho saputo salvare.",
	},
]==])

NS:RegisterContextTexts("class:priest", "itIT", "base_spells", [==[
	["heal.scourge.01"] = { "La Luce mi brucia ancora un poco. Prendila tu, finché è calda." },
	["buff.priest.01"] = {
		"Sii forte, e se non puoi esserlo, fingi. Il resto lo farà la Luce.",
		"La Luce ti tenga in piedi. Se esita, ci sono io.",
	},
]==])

NS:RegisterContextTexts("class:priest", "itIT", "base_exploration", [==[
	["muse.priest.01"] = {
		"La fede non è sapere che andrà bene. È camminare anche quando non lo sai.",
		"Una preghiera breve, detta bene, vale più di cento gridate al cielo.",
	},
]==])

NS:RegisterContextTexts("class:priest", "itIT", "base_classes", [==[
	["cls.pri.battle.01"] = {
		"Ho benedetto molte anime. Oggi ne congederò una.",
		"Pregherò per te. Dopo.",
	},
	["cls.pri.battle.02"] = {
		"La Luce mi ha voltato le spalle una volta. L'Ombra, mai.",
		"Il freddo nelle mie vene non chiede preghiere. Chiede solo di essere usato.",
	},
	["cls.pri.lowhp.01"] = {
		"Curo tutti. Chi cura me? Domanda vecchia, risposta sempre uguale.",
		"Ho tenuto in piedi tanti altri. Adesso tocca a me, e le ginocchia non ascoltano.",
	},
	["cls.pri.heal.01"] = {
		"Respira. La Luce è paziente, e io anche.",
		"Piano. Lascia che la Luce faccia la parte difficile.",
	},
	["cls.pri.rezo.01"] = {
		"Luce, rimanda indietro questa anima. Non ha ancora finito di sbagliare.",
		"Ancora un respiro, Luce. Uno solo: al resto ci penserà da sé.",
	},
	["cls.pri.pray.01"] = {
		"Luce, dammi la forza di consolare anche quando non ho più parole.",
		"Luce, stanotte non chiedo risposte. Solo mani ferme per domattina.",
	},
	["cls.priest.attack.001"] = {
		"Lo senti? È il sapore del dubbio, visto da dentro.",
		"Questo non guarisce. Indugia.",
		"Silenzio. Lascia che entri piano: la strada la conosce.",
	},
	["cls.priest.attack.002"] = {
		"La misericordia dopo. Prima questo.",
		"Curerò il prossimo. Non te.",
	},
	["cls.priest.attack.003"] = {
		"chiude piano le dita, come attorno a qualcosa di freddo e riluttante.",
		"pronuncia poche parole sommesse, e l'aria davanti a sé sembra farsi più scura di un tono.",
	},
	["cls.priest.battle.001"] = {
		"Avanti, allora. Ho resistito a di peggio, e intanto ho tenuto in piedi gli altri.",
		"Il mio mestiere è rimettere insieme la gente. Un po' di danni non mi spaventano.",
		"Vedrai che non mi spezzo facilmente. Ne so troppo, di cose che si spezzano.",
	},
	["cls.priest.battle.002"] = {
		"Sono io a curare, qui. Di solito si comincia da qualcun altro.",
		"Ah. Hai notato chi porta la tonaca. Che acume.",
		"Colpire chi cura. Audace. Poco furbo, ma audace.",
	},
	["cls.priest.battle.003"] = {
		"Che parli prima la mia metà fredda. Quella calda potrà scusarsi dopo.",
		"C'è una parte del mestiere che sa fare male. Le allento il guinzaglio, solo un poco.",
		"Curare e ferire vengono dallo stesso pozzo. Stavolta attingo dal fondo scuro.",
	},
	["cls.priest.battle.004"] = {
		"alza una mano aperta, il palmo in avanti, {g:calmo|calma} come chi sta per benedire il pasto.",
		"avanza con le labbra che già si muovono, le parole basse e regolari.",
		"prende un respiro lento e raddrizza le spalle, senza fretta davanti alla minaccia.",
	},
	["cls.priest.battle.005"] = {
		"Passo le giornate a tenere in vita la gente. Mi hai trovato mentre sbrigo un'altra faccenda.",
		"Le parole buone le tengo per i feriti. A te toccano le altre.",
		"Ogni parola che conosco può curare o ferire. Quali sentirai, l'hai deciso tu.",
	},
	["cls.priest.battle.006"] = {
		"Ci risiamo. Farò quel che devo, e me ne laverò le mani dopo.",
		"Preferirei fasciare ferite, non aprirle. Nessuno me l'ha chiesto.",
		"Un altro che vuole combattere. Io non imparo mai a volerlo a mia volta.",
	},
	["cls.priest.battle.007"] = {
		"Restate a portata di mano! Non posso curare chi non raggiungo!",
		"Combattete senza voltarvi. Alle vostre spalle ci penso io.",
		"Avanti! Ogni ferita che prendete, ci sarò io a chiuderla.",
	},
	["cls.priest.buff.001"] = {
		"Va', con un po' di forza in più. Spendila bene.",
		"Ecco. Adesso qualcosa di mio cammina con te.",
	},
	["cls.priest.buff.002"] = {
		"Meglio proteggere prima che ricucire dopo. L'ho imparato a caro prezzo.",
		"Un po' di protezione, data per tempo. Costa meno di tutto quello che viene dopo.",
	},
	["cls.priest.heal.001"] = {
		"Non muoverti. In questo me la cavo bene.",
		"Ecco. Butta fuori l'aria. Si sta chiudendo.",
		"Piano. Non hai finito, e nemmeno io.",
	},
	["cls.priest.heal.002"] = {
		"Un'altra ferita chiusa. Ognuna la sento un poco anche nel mio petto.",
		"Il calore lascia le mie mani ed entra nel dolore. Ogni volta mi svuota un poco.",
		"Ricucire, ricucire, ricucire. Certi giorni questa parola è tutta la mia preghiera.",
	},
	["cls.priest.levelup.001"] = {
		"Le mie mani sono più ferme di prima. I dubbi no, ma le mani sì.",
		"Posso ricucire di più, e portare di più. Spero che la schiena tenga il passo col cuore.",
	},
	["cls.priest.lowhp.001"] = {
		"Ho tenuto chiuse ferite peggiori di questa. La mia può aspettare il suo turno.",
		"Non ancora. C'è chi ha ancora bisogno di queste mani.",
		"In piedi. Chi cura, steso a terra, non serve a nessuno.",
	},
	["cls.priest.lowhp.002"] = {
		"Respira. Piano. L'ho detto a cento persone. Adesso ascoltalo tu.",
		"Strano, sentire il freddo da questa parte. L'avevo sempre immaginato dal capezzale.",
		"Ecco cosa vedono quando mi chino su di loro. Una macchia confusa, e una voce che vuole che restino.",
	},
	["cls.priest.lowhp.003"] = {
		"Non preoccupatevi per me. Sono del mestiere. Del mestiere e sanguinante, ma pur sempre del mestiere.",
		"Se qualcuno ha un guaritore di scorta, sarebbe il momento giusto.",
	},
	["cls.priest.muse.001"] = {
		"Le mie mani riconoscono la forma di una ferita prima degli occhi. Vorrei che ne dimenticassero qualcuna.",
		"Ho chiuso così tanti tagli che li vedo ovunque: nella stoffa strappata, nel pane spezzato, nelle facce.",
		"C'è chi conta i nemici abbattuti. Io conto quelli che se ne sono andati sulle loro gambe. È una lista più corta di quanto vorrei.",
	},
	["cls.priest.muse.002"] = {
		"Pregare è soprattutto ascoltare. La risposta, quando arriva, di rado usa le parole.",
		"Un tempo chiedevo segni. Ora chiedo pazienza, e i segni sembrano arrangiarsi da soli.",
		"Certi giorni la preghiera è solo un respiro trattenuto un po' più a lungo. Vale anche quello. Deve valere.",
	},
	["cls.priest.muse.003"] = {
		"Tutti vogliono una benedizione. Nessuno vuole il consiglio che ci viene insieme.",
		"Di' a uno sconosciuto che ti prendi cura delle anime e comincia a confessarsi. Io avevo chiesto solo la strada.",
		"Prima lezione di chi cura: la gente sanguina sempre nel momento peggiore. Seconda: poi chiede scusa.",
	},
	["cls.priest.muse.004"] = {
		"Le stesse mani che ricuciono sanno anche disfare. La seconda lezione l'ho imparata più in fretta della prima, e questo mi spaventa.",
		"Curare mi ha insegnato dove il corpo è più debole. Cerco di non pensare a cos'altro serva saperlo.",
		"Questo mestiere ha una metà più scura. Prima o poi la incontriamo tutti. Quello che fai dopo è il vero voto.",
	},
	["cls.priest.muse.005"] = {
		"resta immobile per un momento, i palmi aperti sulle ginocchia, e lascia che il silenzio si posi come polvere dopo una marcia.",
		"chiude gli occhi e respira piano, come se contasse qualcosa che nessun altro può vedere.",
		"strofina le mani stanche, poi le guarda a lungo, quasi fossero vecchie compagne.",
	},
	["cls.priest.muse.006"] = {
		"Il primo giorno nessuno è perduto del tutto. Devo continuare a crederlo, altrimenti dovrei smettere di fare questo mestiere.",
		"Ho visto rimettersi in piedi gente che non aveva nessun diritto di farcela. Non mi serve altro argomento.",
		"La misericordia non è mollezza. È la cosa più pesante che porto, e la porto apposta.",
	},
	["cls.priest.muse.007"] = {
		"Tagli, lividi, orgoglio a pezzi. Due su tre li posso sistemare.",
		"Sì, questo te lo rimetto a posto. No, il giudizio per la prossima volta non te lo posso dare.",
		"Bende, pazienza e uno stomaco di ferro. Ecco tutto il segreto, e nessuno mi crede.",
	},
	["cls.priest.muse.008"] = {
		"Qualunque cosa mi risponda quando prego, è più vecchia dei miei dubbi. Nei giorni brutti mi consola.",
		"Ho conosciuto sacerdoti che non dubitavano mai. Le loro mani mi hanno sempre convinto meno di quelle che tremavano un po'.",
		"Credere è una piccola fiamma portata controvento. Il vento non lo vinci. Continui a camminare e basta.",
	},
	["cls.priest.muse.009"] = {
		"Ricordo quelli che non ho salvato meglio di quelli che ce l'hanno fatta. Mi sembra ingiusto verso i vivi.",
		"Chi cura tiene una lista silenziosa: quelli che non ha fatto in tempo a fermare. La mia non è lunga, ma pesa abbastanza.",
		"Chi fa questo mestiere si porta un piccolo cimitero in fondo alla mente. Il mio, ormai, lo visito meno spesso.",
	},
	["cls.priest.muse.010"] = {
		"Uno scudo di volontà regge meglio di uno d'acciaio. Chiedilo a chi ci si è riparato dietro.",
		"Io non porto la spada. Porto il motivo per cui chi la porta riesce a rivedere casa sua.",
		"Resta dove ti vedo, e niente ti raggiunge senza passare prima da me.",
	},
	["cls.priest.quest_complete.001"] = {
		"Qualcuno dormirà meglio grazie a questo. È l'unica ricompensa che ricorderò.",
		"Il compenso va bene. La faccia che ha fatto era meglio.",
		"Una piccola gentilezza, portata a termine. Si sommano, mi ripeto.",
	},
	["cls.priest.quest_complete.002"] = {
		"Fatto, e dopo non c'è stato nessuno da rattoppare. Una buona giornata di lavoro.",
		"Ecco. Benedirei la ricompensa, ma temo di averla già spesa con la testa.",
		"Tutto sistemato. La prossima volta chiamate chi cura prima che qualcosa prenda fuoco.",
	},
	["cls.priest.quest_complete.003"] = {
		"infila la ricompensa in tasca senza contarla e mormora un breve ringraziamento a nessuno in particolare.",
		"si porta due dita alla fronte mentre la faccenda si chiude, un'abitudine da lunghe veglie.",
		"intreccia le mani per un momento, come si fa quando una lunga commissione finalmente finisce.",
	},
	["cls.priest.quest_progress.001"] = {
		"Una parte è fatta. Pazienza: la predico a tutti, non posso certo lamentarmi io.",
		"Un passo più avanti. Curare mi ha insegnato che quasi tutto guarisce per gradi.",
	},
	["cls.priest.rezother.001"] = {
		"Svegliati. Qualunque cosa tu abbia visto laggiù, può aspettare.",
		"Su, dentro il corpo. Sentiva la tua mancanza.",
	},
	["cls.priest.threat.001"] = {
		"So esattamente quanto può sopportare un corpo. Vuoi che ti mostri dov'è il limite?",
		"Io curo la gente. E so anche dove fa più male. Tienilo a mente.",
		"Passo le giornate a rimettere insieme le persone. Non farmi venire la curiosità del procedimento inverso.",
	},
	["cls.priest.threat.002"] = {
		"C'è una parte silenziosa di me che non cura nessuno. Non svegliarla.",
		"Spingimi oltre, e conoscerai il lato di questo mestiere per cui nessuno mi ringrazia.",
	},
	["cls.priest.victory.001"] = {
		"Riposa, ora. Qualunque cosa fossi, è finita.",
		"È fatta. Una parola per te la dico lo stesso: a me non costa nulla.",
		"Resta giù. Nessuno ti chiederà altro.",
	},
	["cls.priest.victory.002"] = {
		"Mani ferme, respiro fermo. Adesso vediamo chi sanguina.",
		"Finito. Prima le ferite, poi le domande, poi forse il sonno.",
		"Lo scontro finisce e comincia il mio lavoro vero. Succede sempre.",
	},
	["cls.priest.victory.003"] = {
		"Ancora in piedi, e nemmeno col fiatone. Non ditelo a nessuno, o lo pretenderanno ogni volta.",
		"È andata meglio del previsto. Farò finta di averlo previsto.",
	},
	["cls.priest.victory.004"] = {
		"abbassa la mano sul nemico caduto per un istante, come si chiude un libro.",
		"si inginocchia un momento accanto al corpo e mormora qualcosa, troppo piano perché si senta.",
		"resta {g:chino|china} sul corpo immobile un respiro più del necessario, poi si rialza.",
	},
	["cls.priest.victory.005"] = {
		"Quello non era curare. Sapevo esattamente dove avrebbe fatto male, e ce l'ho messo.",
		"L'ombra nelle mie mani ha risposto in fretta, stavolta. Forse troppo in fretta.",
		"Conosco il corpo abbastanza da ricucirlo. Stavolta l'ho usato per finirne uno. Sono vere tutte e due le cose.",
	},
	["cls.priest.victory.006"] = {
		"Uno in meno. Che venga il prossimo: non ho finito.",
		"Ancora qui, ancora in piedi. Mandate il prossimo.",
		"Il nemico a terra, io in piedi. È l'ordine che preferisco.",
	},
	["cls.priest.victory.007"] = {
		"Qualunque cosa la spingesse a combattere, una ragione un tempo l'aveva. Resto sempre io a chiedermi quale.",
		"Avrei preferito curare che uccidere. Nessuno mi ha lasciato la scelta.",
	},
	["cls.priest.victory.008"] = {
		"Ho ancora fiato in corpo. Ringrazio per questo, e non chiedo altro.",
		"Anche stavolta mi è stato concesso. Prima la gratitudine; l'orgoglio può aspettare fuori.",
		"Grazie, a chiunque stesse ascoltando. La mano sulla spalla l'ho sentita.",
	},
	["cls.priest.buff.w02.01"] = {
		"Ecco. Un piccolo riparo da portarti dietro. Va' pure.",
		"Fatto. Non fermerà tutto, ma si metterà davanti al primo colpo.",
	},
	["cls.priest.heal.w02.01"] = {
		"tiene le mani ferme finché il colore della ferita non cambia, e solo allora lascia andare il fiato.",
		"mormora poche parole sommesse, e il dolore cede sotto di esse come il ghiaccio sotto un palmo caldo.",
	},
	["cls.priest.attack.w06.001"] = {
		"Punizione. Parola breve, braccio lungo.",
		"Ecco. È questo che vuol dire quella vecchia parola.",
		"Una piccola correzione sacra. Non muoverti, ne arriva un'altra.",
	},
	["cls.priest.attack.w06.002"] = {
		"Un ricordo di me. Continuerà a ricordartelo.",
		"Questa resta con te. Prova a smaltirla camminando, se ci riesci.",
		"Portala con te per un po'. Diventa più pesante.",
	},
	["cls.priest.attack.w06.003"] = {
		"Un altro incantesimo, un altro sorso dal pozzo. Che valga qualcosa.",
		"Questo mi è costato. Che costi di più a te.",
		"Esce il mana, entra il danno. Lo scambio deve andare a mio favore.",
	},
	["cls.priest.attack.w06.004"] = {
		"Vediamo come ragioni, dopo questa.",
		"Dritto nella mente. Lì l'armatura non serve mai.",
		"Entra dagli occhi, esce dalla volontà.",
	},
	["cls.priest.attack.w06.005"] = {
		"fa scattare le dita verso il nemico, e una parola parte con loro come un sasso lanciato.",
		"parla secco, e l'incantesimo lascia la sua mano come se fosse contento di andarsene.",
		"lancia senza un gesto sprecato, gli occhi che già misurano il prossimo.",
	},
	["cls.priest.attack.w06.006"] = {
		"Scappa! Tutto quello che temi ti sta alle spalle!",
		"Sparpagliatevi! Le vostre stesse menti vi inseguiranno meglio di me.",
	},
	["cls.priest.attack.w06.007"] = {
		"Non è la mia preghiera preferita. Forse la più utile.",
		"Al tempio la chiamerebbero un cattivo uso dei doni. Il tempio non è qui.",
	},
	["cls.priest.attack.w06.008"] = {
		"Brucia un po'. Dicono che faccia bene all'anima.",
		"Fuoco pulito. Non lascia niente che non debba esserci.",
	},
	["cls.priest.attack.w06.009"] = {
		"Questa è fatta apposta per quelli come te. Senti come calza bene.",
		"Ai morti questa parte non piace mai. Non posso darti torto.",
		"Torna a sederti. Sei in piedi da ben oltre il tuo tempo.",
	},
	["cls.priest.attack.w06.010"] = {
		"In ginocchio. Non te lo sto chiedendo.",
		"Giù. La prima volta l'ho detto con gentilezza.",
		"Una parola da me, ed è tutto quel che avrai.",
	},
	["cls.priest.battle.w06.001"] = {
		"Sì, è stoffa. No, questo non ti rende le cose facili.",
		"Avanti, mira alla tonaca. Lo fanno tutti. Pochi arrivano in fondo all'idea.",
		"Un sacerdote in tonaca, lo so che impressione fa. Vediamo come va a finire.",
	},
	["cls.priest.battle.w06.002"] = {
		"Fai il conto prima che cominci: tanto per colpire, tanto da tenere da parte per curare.",
		"Prima il mana. Lo divido a mente: metà per colpire, metà per restare in piedi.",
		"Prima della prima parola, la somma: quel che posso spendere, e quel che non devo toccare.",
	},
	["cls.priest.battle.w06.003"] = {
		"sfila la bacchetta dalla cintura e la punta, mentre l'altra mano già prepara una parola.",
		"alza la bacchetta senza fretta, come per indicare un errore in un registro.",
		"fa girare una volta la bacchetta tra le dita, poi la tiene ferma e puntata.",
	},
	["cls.priest.battle.w06.004"] = {
		"Ogni ferita che mi fai, io la richiudo. Tu puoi dire lo stesso?",
		"Tu ferisci, io ricucio. Vediamo chi dei due si stanca prima.",
		"Disfarò ogni colpo che mi assesti. È tutto qui il trucco, e non puoi impedirlo.",
	},
	["cls.priest.battle.w06.005"] = {
		"Sono dietro di voi. Voi prendete i colpi, io mi prendo i pensieri.",
		"La prima fila è vostra. Tenete i loro occhi lontani da me, e io vi terrò in piedi.",
		"Non contate le ferite. Qui dietro, è compito mio.",
	},
	["cls.priest.battle.w06.006"] = {
		"Gli occhi su tutti insieme. A loro il combattimento, a me il conto.",
		"Chi è ferito, chi sarà il prossimo, chi fa lo sciocco. Li tengo d'occhio tutti e tre.",
		"Stare indietro, restare calmi, guardare ogni volto. Chi impallidisce per primo riceve la prima preghiera.",
	},
	["cls.priest.battle.w06.007"] = {
		"Nessuno da curare tranne me. Così è più semplice, e un po' più solitario.",
		"Da {g:solo|sola}: chi cura e chi viene curato sono la stessa persona. Comodo.",
		"Solo noi due, e chi cura l'ho portato soltanto io. Pensaci.",
	},
	["cls.priest.battle.w06.008"] = {
		"Luce, rendi ferma la mia mano e fa' che le mie parole contino.",
		"Per la Luce, a questo concedo un avvertimento onesto, e nient'altro.",
		"La Luce venga con me. La strada la conosce meglio di me.",
	},
	["cls.priest.battle.w06.009"] = {
		"La Luce mi risponde ancora. Non dice mai di farlo volentieri.",
		"La chiamo, e viene, rigida come un estraneo a un funerale. Basta per combattere.",
		"Qualunque cosa pensi la Luce di ciò che sono, brucia ancora quando glielo chiedo.",
	},
	["cls.priest.battle.w06.010"] = {
		"Elune, volgi lo sguardo qui. Al resto penso io.",
		"Madre Luna, prestami un po' della tua pazienza, e un po' del tuo filo.",
		"Elune non svela i suoi pensieri. Le chiedo solo di guardare.",
	},
	["cls.priest.battle.w06.011"] = {
		"Hai camminato abbastanza. Lascia che ti mostri la strada per tornare giù.",
		"Chi ti ha rialzato non ti ha mai chiesto niente. Sono qui per renderti quel che ti ha tolto.",
		"Il riposo ti spettava da tempo. Te lo pago adesso.",
	},
	["cls.priest.battle.w06.012"] = {
		"Qualunque cosa tu abbia promesso a qualcuno per arrivare qui, con me finisce.",
		"Tu non appartieni a questo mondo. Dicono che io abbia un dono per rimandare a casa le cose.",
		"Torna là da dove vieni. Dirò le parole piano, così mi segui.",
	},
	["cls.priest.battle.w06.013"] = {
		"Il braccio ce l'hai forte. Vediamo la testa che lo muove.",
		"Tu hai portato un'arma. Io qualcosa che non ha bisogno di superarla.",
		"Le armature fermano le lame. Niente di quel che indossi ferma un pensiero.",
	},
	["cls.priest.battle.w06.014"] = {
		"tira indietro le maniche dai polsi, come fa chi cura prima della parte sporca.",
		"raccoglie l'orlo della tonaca con un gesto rapido ed esperto, perché non intralci.",
		"pianta i piedi e lascia che la tonaca si posi, quieta come un respiro trattenuto.",
	},
	["cls.priest.battle.w06.015"] = {
		"Girati adesso, e farò finta di non averti visto.",
		"Sei ancora in tempo per andartene. Sinceramente, lo preferirei.",
		"Preferirei pregare per te che contro di te. Scegli tu, e in fretta.",
	},
	["cls.priest.battle.w06.016"] = {
		"Punizione, la chiamano. Il nome non l'ho scelto io: io la pronuncio con sentimento.",
		"Non muoverti. Punire un bersaglio che scappa è più difficile.",
		"Esiste una preghiera per quasi tutto. Questa è per te, e brucia.",
	},
	["cls.priest.battle.w06.017"] = {
		"All'altare questa parte non me l'ha detta nessuno. Avrebbero dovuto.",
		"I libri dei novizi sono pieni di misericordia. La strada ci aggiunge le note a margine.",
		"La misericordia è la prima lezione. Nessuno ti dice quante volte dovrai saltarla.",
	},
	["cls.priest.battle.w06.018"] = {
		"Hai scelto un brutto momento per mettere alla prova la pazienza di chi prega per mestiere.",
		"La mia pazienza è lunga. Tu ne hai trovato la fine.",
		"Perdono facilmente. Solo, non lo faccio subito.",
	},
	["cls.priest.battle.w06.019"] = {
		"mormora le prime parole di una preghiera, troppo piano perché si sentano, gli occhi fissi sul nemico.",
		"giunge le mani per un istante, poi le apre verso la minaccia.",
		"china il capo una volta, brevemente, e lo rialza con la preghiera già cominciata.",
	},
	["cls.priest.battle.w06.020"] = {
		"Va bene. Sbrighiamoci: ho gente di cui occuparmi.",
		"Non ho tempo per te, ma lo troverò.",
		"Facciamola breve. Altri avranno bisogno di queste preghiere più di te.",
	},
	["cls.priest.battle.w06.021"] = {
		"Prima la barriera. Sempre prima la barriera. Poi posso ragionare.",
		"Lo scudo, prima di tutto. Chi lo dimentica lo impara a terra.",
		"Mi avvolgo nella barriera, e poi decido come va.",
	},
	["cls.priest.battle.w06.022"] = {
		"Non ridere della bacchetta. Ha fatto di peggio a cose più grosse di te.",
		"Sì, è un bastoncino. Ed è anche molto maleducato, quando si scalda.",
		"La bacchetta non sembra granché. Neanch'io. Andiamo d'accordo.",
	},
	["cls.priest.battle.w06.023"] = {
		"Prima il dolore, quello lento. Che lavori lui mentre io penso al resto.",
		"Posare presto la parola del dolore. Continua a parlare anche quando io ho smesso.",
		"Apro con l'ombra e la lascio rodere. La pazienza è metà del mestiere.",
	},
	["cls.priest.battle.w06.024"] = {
		"Mi dispiace per questo. Mi dispiacerà di più se vinci tu.",
		"Perdonami. O non farlo: tra poco non sarai in grado di dire né l'una né l'altra cosa.",
	},
	["cls.priest.battle.w06.025"] = {
		"Prego più di tanti altri. Certi giorni, le preghiere servono a questo.",
		"La fede non è solo dolcezza. Adesso ha un volto più duro.",
		"Stai per scoprire che suono fa una preghiera puntata contro di te.",
	},
	["cls.priest.battle.w06.026"] = {
		"arretra di qualche passo dietro gli altri, da dove può vederli tutti insieme.",
		"resta in coda allo scontro, lo sguardo che passa da un compagno all'altro.",
		"prende posto in fondo, fuori dalla mischia, una mano mezza alzata verso l'alleato più vicino.",
	},
	["cls.priest.battle.w06.027"] = {
		"Cercate di non avere bisogno di me. Ci sarò comunque, ma provateci.",
		"Rendetemela facile, va bene? Meno eroismi, meno preghiere.",
		"Chi ha in mente di fare l'eroe, mi avvisi un attimo prima.",
	},
	["cls.priest.battle.w06.028"] = {
		"Lo pagherò dopo, in acqua e riposo. Ne varrà la pena, credo.",
		"Una coppa d'acqua mi aspetta, alla fine. Devo solo guadagnarmela.",
		"Ogni incantesimo adesso è un lungo sorso, dopo. Spendere con giudizio.",
	},
	["cls.priest.battle.w06.029"] = {
		"Chi cura impara a restare in piedi. A quanto pare, è quasi tutta la lotta.",
		"Ho visto cosa serve per abbattere qualcuno. Tu ne hai portato di meno.",
		"Sottovalutami. Lo fanno quasi tutti, fino alla fine.",
	},
	["cls.priest.battle.w06.030"] = {
		"Piano. Forse hai solo fame. Io però non sono la cena.",
		"Preferirei calmarti che combatterti, ma tu non ascolti.",
		"Indietro, bestia. Non ho niente da darti, se non guai.",
	},
	["cls.priest.battle.w06.031"] = {
		"Ho curato gente come te. Peccato che stiamo da parti opposte.",
		"In un altro giorno ti avrei fasciato le ferite. Non oggi.",
		"Anche dalla tua parte c'è chi cura. Spero che ce ne sia uno vicino.",
	},
	["cls.priest.battle.w06.032"] = {
		"Calma. La paura fa uscire storte le parole, e le parole sono tutto quel che ho.",
		"Le mani tremano. Pazienza. La preghiera non chiede mani ferme, solo una voce ferma.",
		"Un po' di paura, come sempre. Non ha mai fermato una preghiera.",
	},
	["cls.priest.battle.w06.033"] = {
		"Quello è più grosso delle preghiere che avevo pronte. Improvviserò.",
		"Sei più di quanto avessi messo in conto. Per fortuna i miei conti si pagano in preghiere.",
	},
	["cls.priest.battle.w06.034"] = {
		"La Luce è paziente con me. Che sia impaziente con questo.",
		"Adesso mi appoggio alla Luce, e la ringrazio come si deve più tardi.",
		"Se la Luce ha un po' di calore da parte, è adesso che mi serve.",
	},
	["cls.priest.battle.w06.035"] = {
		"Inginocchiati, se vuoi. Le parole le dico comunque.",
		"C'è una benedizione che dico sui caduti. Non costringermi a usarla con te.",
		"Conosco a memoria i riti per i morti. Non ti conviene sentirli.",
	},
	["cls.priest.battle.w06.036"] = {
		"pronuncia una sola parola secca, e l'aria davanti a sé sembra tendersi.",
		"alza una mano, e qualcosa di invisibile si raccoglie nel palmo, in attesa di essere liberato.",
		"fissa il nemico con uno sguardo lungo e piatto, quello che di solito riserva ai pazienti testardi.",
	},
	["cls.priest.battle.w06.037"] = {
		"Dopo ti rimetto in sesto, se resta qualcosa. Cortesia professionale.",
		"Quando avremo finito, darò un'occhiata alla ferita che sto per farti.",
	},
	["cls.priest.battle.w06.038"] = {
		"Se vengono per me, esco dai loro pensieri e lascio che li prendano gli altri.",
		"Passare inosservati. Chi cura senza farsi notare continua a curare.",
	},
	["cls.priest.battle.w06.039"] = {
		"Una benedizione per te, gratis. Solo che fa male.",
		"Ti benedico. Con dolore, ma ti benedico.",
		"Da me una benedizione la ricevono tutti. La tua arriva per la via dura.",
	},
	["cls.priest.battle.w06.040"] = {
		"Prima il fuoco sacro, finché è ancora lontano. Che mi arrivi addosso già in fiamme.",
		"Farlo bruciare da lontano. Quando mi raggiunge, metà dello scontro è fatta.",
	},
	["cls.priest.buff.w06.001"] = {
		"Una protezione stesa prima che cominci il guaio. Di tutto il lavoro di un sacerdote, è la parte che nessuno ringrazia mai.",
		"Prevenire è la forma più noiosa di misericordia. È anche quella che funziona meglio.",
		"Nessuno si ricorda della ferita che non è mai arrivata. Io preferisco comunque che non arrivi.",
	},
	["cls.priest.buff.w06.002"] = {
		"Un po' più di resistenza di quanta ne avevi al risveglio. Usala per la strada lunga.",
		"Ecco. Adesso le tue gambe dureranno più della tua pazienza.",
		"Tempra. Non coraggio, bada: quello dovrai trovarlo da te.",
	},
	["cls.priest.buff.w06.003"] = {
		"La resistenza è un dono umile. Niente bagliori, niente tuoni: solo un corpo che cede un'ora più tardi del previsto.",
		"La tempra è la benedizione più semplice che conosca. Non rende nessuno più coraggioso, solo più difficile da sfiancare.",
	},
	["cls.priest.buff.w06.004"] = {
		"Scudo alzato. Che ci mastichi sopra per un po'.",
		"Ecco la barriera. Ogni colpo che si prende è uno che non dovrò curare.",
		"Uno scudo appena steso. Picchia pure quanto vuoi.",
	},
	["cls.priest.buff.w06.005"] = {
		"Lo scudo non ferma tutto. Gli basta fermare abbastanza.",
		"Un velo di volontà tirato sottile sopra la carne. Prima o poi si rompe: il punto è che si rompe al posto della pelle.",
	},
	["cls.priest.buff.w06.006"] = {
		"La barriera si spezza, e l'anima sotto ha bisogno di un po' prima di poterne ricevere un'altra. Ogni sacerdote impara a contare quella pausa.",
		"Quando lo scudo cede, non posso stenderne un altro sulla stessa anima per un po'. Così scelgo bene il momento.",
	},
	["cls.priest.buff.w06.007"] = {
		"Un attimo, non muoverti. Ecco. Adesso sei un po' più difficile da spezzare.",
		"Fatto. Vai pure avanti: lo sentirai quando servirà.",
		"Ecco qua. Non sprecarlo per una sciocchezza.",
	},
	["cls.priest.buff.w06.008"] = {
		"alza una mano e pronuncia poche parole secche, e un tenue luccichio pallido si posa e svanisce.",
		"si tocca la fronte con due dita, poi volge il palmo verso l'esterno; per un istante l'aria sembra immobile.",
		"mormora le parole di una protezione con una cadenza tranquilla e sicura, senza fermare il passo.",
	},
	["cls.priest.buff.w06.009"] = {
		"La Luce non serve solo a ricucire. Data per tempo, monta la guardia. È così che la preferisco.",
		"Certi giorni penso che la Luce preferisca questo lavoro: ancora niente sangue, solo una promessa mantenuta in anticipo.",
		"Un po' di Luce messa da parte per l'ora in cui servirà.",
	},
	["cls.priest.buff.w06.010"] = {
		"La luce di Elune cade su tutti allo stesso modo. Io ne indirizzo solo un poco dove serve.",
		"Pallida e quieta come il chiaro di luna sull'acqua ferma, e più dura di quanto sembri. I doni di Elune di solito sono così.",
	},
	["cls.priest.buff.w06.011"] = {
		"Strano, stendere protezioni con mani che sentono così poco. Funziona lo stesso.",
		"La Luce mi attraversa controvoglia, ma mi attraversa. Qualunque cosa pensi di me, protegge ancora ciò che le chiedo di proteggere.",
	},
	["cls.priest.buff.w06.012"] = {
		"Protezione dall'ombra. So cosa fa il buio da vicino; questa te ne tiene lontano un po'.",
		"Contro il buio. Fidati di un sacerdote: sa da che parte morde.",
	},
	["cls.priest.buff.w06.013"] = {
		"Non è un'armatura, ma è gratis e non sfrega.",
		"Più leggera di una corazza, e nessuno deve lucidarla.",
	},
	["cls.priest.buff.w06.014"] = {
		"Un pugno di mana adesso, per spenderne meno dopo. Anche la misericordia ha bisogno di un bilancio.",
		"Le protezioni costano poco, le cure tanto. Il sacerdote che lo dimentica resta a secco già al secondo scontro.",
		"La stendo e conto quanto costa. Poco. Meno di quanto fa risparmiare, che è l'unico conto che importi.",
	},
	["cls.priest.buff.w06.015"] = {
		"Adesso nelle tue ossa c'è un po' del mio lavoro. Cerca di non romperle lo stesso.",
		"Ti stancherai più tardi del solito. Trova qualcosa che valga quell'ora in più.",
	},
	["cls.priest.buff.w06.016"] = {
		"pronuncia una sola parola secca, e una barriera trasparente si chiude tutt'intorno come una pelle di vetro.",
		"fa scattare due dita, e una barriera scintillante prende posto, in attesa del primo colpo.",
	},
	["cls.priest.buff.w06.017"] = {
		"La fede è più facile da distribuire prima dello scontro. Dopo deve fare a gara con i lividi.",
		"Chiedo, e qualcosa risponde. Non ho mai saputo bene cosa, solo che mantiene la parola.",
		"Una protezione è una preghiera con le maniche rimboccate.",
	},
	["cls.priest.buff.w06.018"] = {
		"Un'ultima cosa prima di rimettersi in strada. Ecco.",
		"Protezioni addosso, e poi avanti. Senza non mi muovo.",
	},
	["cls.priest.buff.w06.019"] = {
		"Reggi per due colpi, barriera. Non ti chiedo altro.",
		"Scudo alzato, e ora lo guardo come una candela in uno spiffero: quando si spegne, mi servirà un altro piano.",
	},
	["cls.priest.buff.w06.020"] = {
		"invoca la Luce a bassa voce, e un bagliore indugia un istante prima di sparire alla vista.",
		"chiede alla Luce una protezione con parole semplici e senza fretta, e la ottiene.",
	},
	["cls.priest.buff.w06.021"] = {
		"Un'armatura per lo spirito, così insegnano a chiamarla ai novizi. Un po' pomposo. Ma funziona.",
		"Stesa e dimenticata, ed è giusto così, fino al momento in cui conta.",
	},
	["cls.priest.buff.w06.022"] = {
		"Non posso seguire tutti in ogni battaglia. Così, un po' di me va con loro comunque.",
		"Una parte delle mie cure, mandata avanti. Dove stanno andando, potrei non arrivare in tempo.",
	},
	["cls.priest.farewell.w06.001"] = {
		"Va' con prudenza. E se ti fai male, cerca di farlo dove posso arrivare.",
		"Addio. Testa bassa e ferite piccole.",
		"Abbi cura di te. Lo dico nel senso più pratico possibile.",
	},
	["cls.priest.greet.w06.001"] = {
		"Salute. Se hai qualche ferita, dillo adesso: preferisco curare presto che tardi.",
		"Ciao. Hai una bella cera. Vediamo di tenerla così.",
	},
	["cls.priest.greet.w06.002"] = {
		"Salve, e benedizioni, se le vuoi. Sono gratis tutte e due.",
		"Che piacere vederti in piedi. Nel mio mestiere, non c'è saluto migliore.",
	},
	["cls.priest.heal.w06.001"] = {
		"Il mana speso qui è mana che non avrò nello scontro dopo. Lo spendo lo stesso: è il mestiere.",
		"Ogni cura esce dallo stesso pozzo. Tengo un occhio sulla ferita e uno su quanta acqua resta in fondo.",
		"Contare la ferita, contare quel che mi resta, decidere. I conti di chi cura sono brevi e mai gentili.",
	},
	["cls.priest.heal.w06.002"] = {
		"osserva il dolore che si spegne, e solo allora lascia che le spalle si abbassino.",
		"controlla due volte il punto risanato con occhio attento, come si controlla un nodo prima di affidargli un peso.",
	},
	["cls.priest.heal.w06.003"] = {
		"Resta giù ancora un attimo. Se ti alzi troppo in fretta, metà del mio lavoro va in fumo.",
		"Non guardare la ferita, guarda me. Ecco. Finito prima che tu potessi trasalire.",
		"Lasciami finire prima di ripartire alla carica. Non posso curare quello che non raggiungo.",
	},
	["cls.priest.heal.w06.004"] = {
		"In questi momenti la Luce mi chiede così poco: mani aperte e la volontà di restare. Il resto non tocca a me portarlo.",
		"Non sento mai la Luce così nitida come quando mi attraversa e va dove serve.",
	},
	["cls.priest.heal.w06.005"] = {
		"Bene. Torno alla bacchetta prima che quel coso si ricordi di me.",
		"Sistemato quanto basta. La bacchetta tiene il broncio: diamole qualcosa da fare.",
	},
	["cls.priest.heal.w06.006"] = {
		"Il mana lo tengo per gli altri. A me può pensarci questa boccetta.",
		"Inutile sprecare mana per i miei graffi, quando c'è una fiala apposta.",
	},
	["cls.priest.heal.w06.007"] = {
		"La stessa mano che infligge dolore ai nemici è quella che chiude le ferite. Ho smesso di chiedermi quale delle due sia più vera.",
		"Ferire e risanare con lo stesso paio di mani. Certi giorni mi sembrano prese in prestito.",
	},
	["cls.priest.heal.w06.008"] = {
		"mormora una breve preghiera senza staccare gli occhi dalla ferita, parole levigate dall'uso.",
		"china il capo sulla ferita e prega a bassa voce, in fretta e con mestiere, come chi elenca gli attrezzi del proprio lavoro.",
		"sussurra le parole consuete della guarigione, e un chiarore pallido si posa sulla ferita come brina che si scioglie su un campo.",
	},
	["cls.priest.heal.w06.101"] = {
		"Chiuderla, guardare la prossima, chiudere anche quella. Il mestiere è soprattutto contare.",
		"La giornata di chi guarisce è un elenco: chi sanguina, chi viene dopo, chi finge di stare bene.",
		"Guarire è soprattutto stare attenti. La preghiera è la parte breve.",
	},
	["cls.priest.heal.w06.102"] = {
		"Chiusa. Cerca di tenere dentro quello che sta dentro, almeno per un po'.",
		"Fatto. Questa era quella gratis di oggi.",
		"Ecco. Ti chiederei prudenza, ma ti conosco.",
	},
	["cls.priest.heal.w06.103"] = {
		"mormora l'ultima parola della preghiera e abbassa le mani, guardando se la guarigione tiene.",
		"termina la preghiera in un sussurro, come si chiude la porta di una stanza dove qualcuno dorme.",
		"tiene le parole basse e regolari finché la guarigione non attecchisce, poi le lascia spegnersi.",
	},
	["cls.priest.heal.w06.104"] = {
		"La Luce non chiede di chi sia la ferita. Cerco di non chiederlo nemmeno io.",
		"Arriva quando la chiamo, ogni volta, e non me la sono mai meritata. Tutta la mia fede sta qui.",
		"La Luce va dove la indico. Strana fiducia, affidarsi a due mani come le mie.",
	},
	["cls.priest.heal.w06.105"] = {
		"Qui, Luce. Dove si è strappato.",
		"Ricuci ciò che la lotta ha disfatto, Luce.",
		"Tienilo saldo tu, Luce, e al resto provvedo io.",
	},
	["cls.priest.heal.w06.106"] = {
		"Ogni guarigione toglie un po' d'acqua dal pozzo. Il pozzo si riempie. Cerco di non pensare al giorno in cui non lo farà.",
		"Mi spendo in monete piccole tutto il giorno. Alla fine farò il conto di quel che resta.",
		"Qualcosa di ciò che do non torna indietro. Non il mana: qualcosa che ci sta sotto.",
	},
	["cls.priest.heal.w06.107"] = {
		"Il dolore si riduce a una lamentela sorda. Con una lamentela ci posso lavorare.",
		"Quanto basta per andare avanti. «Quanto basta» è la misura preferita di ogni sacerdote.",
		"Il peggio è passato. Il resto presenterà domanda più tardi.",
	},
	["cls.priest.heal.w06.108"] = {
		"lascia che la tensione scivoli via dalle spalle mentre il dolore si placa, e cerca con lo sguardo la prossima cosa da fare.",
		"raddrizza una piega storta della veste, come se l'ordine facesse parte della cura.",
		"scioglie la rigidità del collo con un paio di giri del capo e torna al lavoro.",
	},
	["cls.priest.heal.w06.109"] = {
		"Ricucito. E di nuovo alla bacchetta.",
		"Chiuso. Bacchetta di nuovo in alto, prima che se ne accorga.",
		"Fatto. Torno a punzecchiarlo col bastoncino.",
	},
	["cls.priest.heal.w06.110"] = {
		"Curare, guardare, contare. Curare, guardare, contare. Il ritmo non lo deve dare la paura.",
		"Occhi sulle ferite, non su chi le apre.",
		"Troppo presto ed è sprecata, troppo tardi ed è inutile. Tutta l'arte sta lì in mezzo.",
	},
	["cls.priest.heal.w06.111"] = {
		"arretra dalla mischia e recita una preghiera rapida e bassa, senza mai staccare gli occhi dalla lotta.",
		"sussulta per un colpo che passa vicino, finisce comunque la preghiera, e la guarigione arriva dove doveva.",
	},
	["cls.priest.heal.w06.112"] = {
		"Resta lì dentro. Ti copro le spalle, e anche il resto.",
		"Continua. A tenerti tutto d'un pezzo ci penso io.",
		"Non guardare qui. Guarda quello. A te ci guardo io.",
	},
	["cls.priest.heal.w06.113"] = {
		"Siediti un momento. Il prossimo scontro può aspettare che ti rialzi.",
		"Fatto. La prossima volta, magari, un passo più a sinistra.",
		"Ecco fatto. Adesso puoi tornare a farti male.",
	},
	["cls.priest.heal.w06.114"] = {
		"Lo scontro è finito, e adesso il lavoro vero: i taglietti di cui nessuno ha parlato.",
		"Di nuovo silenzio. È adesso che trovo le ferite che nessuno ha avuto il tempo di sentire, comprese le mie.",
		"Dopo il rumore, l'inventario. Uno squarcio qui, un livido là, e un orgoglio per cui posso fare poco.",
	},
	["cls.priest.heal.w06.115"] = {
		"Ognuno di loro si appoggia a me un po', e nessuno sa quanto.",
		"Si lanciano avanti perché si fidano che io resti qui. Questa fiducia pesa più della veste.",
		"Dopo ogni guarigione conto le teste. Abitudine. Una buona abitudine.",
	},
	["cls.priest.heal.w06.116"] = {
		"Sono dietro di voi, tutti quanti. Avanti.",
		"Nessuno cade finché sto ancora pregando. Continuate.",
		"Voi tenete il fronte, io tengo tutto il resto.",
	},
	["cls.priest.heal.w06.117"] = {
		"Tanta gente da tenere in piedi. Ascolto chi inciampa.",
		"In una folla così, chi guarisce è un coro. Io cerco solo di non stonare.",
		"In tutto questo frastuono qualcuno conta su di me per nome, e non so nemmeno chi.",
	},
	["cls.priest.heal.w06.118"] = {
		"Qui dentro, se sbaglio, nessuno torna in città sulle sue gambe. Quindi non sbaglio.",
		"In un posto così, l'errore di chi guarisce ha un'eco lunga.",
		"Qui dentro nessuna seconda occasione costa poco. Ogni guarigione vale doppio.",
	},
	["cls.priest.heal.w06.119"] = {
		"La parte di me che ama l'ombra tiene il broncio quando faccio questo. Che lo tenga.",
		"Le stesse mani che un momento fa spingevano dolore dentro un nemico. Adesso lo tirano fuori. Non pretendo che gli piaccia.",
		"Dopo l'ombra, guarire sembra lento e abbagliante, come uscire da una cantina al sole. Strizzo gli occhi, e lo faccio lo stesso.",
	},
	["cls.priest.heal.w06.120"] = {
		"Sì, so fare anche quella gentile. Non andarlo a raccontare in giro.",
		"Guarire. Non è il mio trucco preferito, ma è quello per cui mi ringraziano.",
		"Ecco. Ora nessuno potrà dire che conosco solo la metà buia del libro.",
	},
	["cls.priest.heal.w06.121"] = {
		"La Luce mi attraversa come una corrente d'aria in una casa vuota. Arriva lo stesso alle stanze in fondo.",
		"Brucia un poco, passando. Va bene. Ho servito padroni che bruciavano di peggio.",
		"Riparo una carne che a me non serve quasi più. C'è una battuta, lì dentro, ma sono troppo {g:stanco|stanca} per farla.",
	},
	["cls.priest.heal.w06.122"] = {
		"La cura te l'ha data un cadavere. Non fare quella faccia: funziona.",
		"Sì, anche i morti sanno guarire. Cerca di non svenire per così poco.",
		"Mani fredde, lavoro buono. A una delle due ti abituerai.",
	},
	["cls.priest.heal.w06.123"] = {
		"Giù, in cantina. Qualcosa là sotto sa ancora cosa farne.",
		"Una pozione per un corpo come il mio. Gli alchimisti non l'hanno scritto sull'etichetta.",
	},
	["cls.priest.heal.w06.124"] = {
		"Elune, un po' della tua pazienza, qui.",
		"La misericordia di Elune è silenziosa. A me basta tacere abbastanza da portarla.",
		"A ricucire è la dea. Io tengo le mani dove lei può trovarle.",
	},
	["cls.priest.heal.w06.125"] = {
		"Non muoverti. Elune ha visto di peggio, e l'ha guarito.",
		"Riposa un momento sotto il suo sguardo. Si sta chiudendo.",
		"Piano. Ti teniamo io e la dea.",
	},
	["cls.priest.heal.w06.126"] = {
		"Ascoltano i loa, o ascolta la Luce. Oggi non chiedo chi, purché qualcuno risponda.",
		"Chiunque abbia risposto, grazie. Ai nomi penserò più tardi.",
	},
	["cls.priest.heal.w06.127"] = {
		"Nella Luce, guarisci.",
		"Luce, prenditi questo dolore e rendici chi lo portava.",
		"Ti custodisce la Luce. Io tengo solo aperta la porta.",
	},
	["cls.priest.heal.w06.128"] = {
		"Certi giorni non sono {g:sicuro|sicura} di credere. La Luce arriva lo stesso. Sembra non farci caso.",
		"La fede vacilla; la guarigione no. Ho smesso di chiedermi cosa significhi.",
		"La Luce risponde a chi dubita con la stessa prontezza che a chi crede. Non so se la cosa mi consoli o mi spaventi.",
	},
	["cls.priest.heal.w06.129"] = {
		"Chi cura gli altri che si attacca a una boccetta. Non l'ha visto nessuno.",
		"Anche chi ricuce ha bisogno di una pozione, ogni tanto. Bleah. Di una migliore, possibilmente.",
		"Le preghiere sono per gli altri. Questa è per me, e si sente dal sapore.",
	},
	["cls.priest.heal.w06.130"] = {
		"Inutile spendere una preghiera per me quando basta una boccetta. Le preghiere servono dopo.",
		"La pozione mi compra una guarigione che non devo pagare con le mie riserve.",
		"Vetro e amaro al posto di una preghiera. Una forma di risparmio.",
	},
	["cls.priest.heal.w06.131"] = {
		"Una pietra di stregone. Funziona, e ho deciso di non chiedere come.",
		"Fredda, verde, e donata da qualcuno il cui potere viene da altrove. Grazie lo stesso.",
		"Io guarisco con la fede, e mi sono appena {g:rimesso|rimessa} in sesto con un lavoretto da stregone. Che resti tra noi.",
	},
	["cls.priest.heal.w06.132"] = {
		"cerca con le dita il punto dolente, lo trova sparito, e ne sembra appena {g:sorpreso|sorpresa}.",
		"prova il peso su entrambi i piedi, annuisce, e si pulisce le mani sulla veste.",
	},
	["cls.priest.heal.w06.133"] = {
		"Rinnovamento lavora in silenzio, molto dopo che ho distolto lo sguardo. Mi piacciono gli incantesimi che mantengono le promesse.",
		"Una guarigione lenta, lasciata andare da sola. Come mettere il bollitore sul fuoco e allontanarsi.",
		"Questa continua a lavorare quando mi sono già {g:voltato|voltata}. Me ne fido come di un buon nodo.",
	},
	["cls.priest.heal.w06.134"] = {
		"Questa continua a lavorare. Vai pure, ti viene dietro.",
		"Vai. Continuerà a ricucire mentre cammini.",
	},
	["cls.priest.heal.w06.135"] = {
		"Una preghiera, e ognuno ne riceve una parte. La mia aritmetica preferita.",
		"Una preghiera larga abbastanza per tutta la compagnia. State vicini, così vi prende tutti.",
		"Tutti insieme. Costa, ma costa anche seppellire la gente.",
	},
	["cls.priest.heal.w06.136"] = {
		"Ho chiuso così tante ferite che le mani cominciano la preghiera prima che io abbia finito di decidere.",
		"Un tempo dovevo pensare ogni parola. Adesso la guarigione mi viene in mano come gli attrezzi a un artigiano.",
		"La pratica l'ha resa più silenziosa. Meno tremiti, meno parole, la stessa misericordia.",
	},
	["cls.priest.heal.w06.137"] = {
		"Sono ancora {g:nuovo|nuova} a questo. Le parole sono venute giuste, ed è più di quanto mi aspettassi.",
		"La chiamano una cura minore. Vista da qui, di minore non ha niente.",
		"Dopo, le mani mi tremano ancora un po'. I maestri dicono che passa. Spero non del tutto.",
	},
	["cls.priest.heal.w06.138"] = {
		"Ed ecco perché valgo il pane che mangio.",
		"Visto? Servo a qualcosa.",
		"Ricucire: una delle poche cose per cui non arrivo mai in ritardo.",
	},
	["cls.priest.heal.w06.139"] = {
		"È il momento che preferisco: il viso si distende e per un attimo si dimentica di aver avuto paura.",
		"A chi curo torna il colore. A me ne va via un po'. Scambio onesto.",
		"Sotto le mie mani il dolore si zittisce, e la persona che c'era sotto ritorna.",
	},
	["cls.priest.heal.w06.140"] = {
		"{target}, guarda me, non la ferita. Bene.",
		"Piano, {target}. Conta fino a cinque. Al quattro sarà finita.",
		"{target}. Ancora con noi? Bene. Manca poco.",
	},
	["cls.priest.heal.w06.141"] = {
		"{target}, tengo il conto. Stai vincendo, e non è un complimento.",
		"Di nuovo, {target}? Comincio a pensare che ti piaccia.",
		"{target}, sanguini con un impegno ammirevole. Smettila.",
	},
	["cls.priest.heal.w06.142"] = {
		"posa una mano sulla spalla di {target} e dice poche parole, e il peggio del dolore scivola via.",
		"resta accanto a {target} il tempo di una preghiera, poi si volta a cercare chi viene dopo.",
		"incrocia lo sguardo di {target}, annuisce una volta, e la guarigione attecchisce tra una parola e l'altra.",
	},
	["cls.priest.heal.w06.143"] = {
		"abbassa le mani quando ha finito e, per un momento, non fa proprio niente.",
		"si asciuga le mani sull'orlo della veste e conta sottovoce quello che resta da ricucire.",
	},
	["cls.priest.heal.w06.144"] = {
		"La guarigione è la parte facile. È dopo, nel silenzio, che tutto ti raggiunge.",
		"Nessuno ringrazia una guarigione finita. È così che capisci che era fatta bene.",
		"Il silenzio dopo è la parte più difficile del mestiere. Le mani non hanno niente da fare, se non ricordare.",
	},
	["cls.priest.heal.w06.145"] = {
		"Ascolto le mie riserve come un marinaio ascolta lo scafo.",
		"Il mana si riempie solo quando sto {g:fermo|ferma}. Lo spendo come monete, non come acqua.",
		"Doso ogni preghiera come un cuoco attento dosa il sale. Troppo adesso, niente dopo.",
	},
	["cls.priest.heal.w06.146"] = {
		"Dovrai colpire più forte. Io ricucio più in fretta di quanto tu riesca a ferire.",
		"Quello che prendi, io lo rimetto. Vediamo chi si stanca prima.",
		"Continua pure. Ho più preghiere io che pazienza tu.",
	},
	["cls.priest.heal.w06.147"] = {
		"Non restare indietro. Una ferita di ritardo diventa due, poi diventa un corpo.",
		"Il suono peggiore in una lotta è quello che senti quando la cura arriva tardi. Non oggi.",
		"Più veloce del male che arriva: tutto il lavoro è questo. Tieni il passo.",
	},
	["cls.priest.heal.w06.148"] = {
		"A posto. Vai, ti sta ancora guardando.",
		"Torna dentro. Sono proprio dietro la tua spalla.",
		"Ci sono io. Se ti colpisce di nuovo, la prendo come un'offesa personale.",
	},
	["cls.priest.heal.w06.149"] = {
		"Chiedo, e qualcosa risponde. Ogni volta mi stupisco un po' che si scomodi.",
		"La preghiera è una porta a cui busso tutto il giorno. Non è mai rimasta chiusa.",
		"Qualunque cosa ascolti quando prego, ascolta bene. Un giorno vorrei incontrarla e ringraziarla come si deve.",
	},
	["cls.priest.heal.w06.150"] = {
		"Guarisci, e sbrigati.",
		"Chiuditi. Saldati. Tieni.",
		"Misericordia, qui, adesso.",
	},
	["cls.priest.heal.w06.151"] = {
		"Io sono solo le mani. Chi fa il vero lavoro non firma mai.",
		"La gente ringrazia me. Io giro il grazie più in alto, dove spetta.",
		"L'abilità è mia, la misericordia no. Cerco di ricordarmi quale sia quale.",
	},
	["cls.priest.heal.w06.152"] = {
		"tiene un occhio sul nemico e uno sulle ferite, e la preghiera scorre sotto il rumore come un ruscello sotto il ghiaccio.",
		"pronuncia le parole tra un colpo e l'altro della lotta, e ci torna prima che il bagliore si spenga.",
	},
	["cls.priest.heal.w06.153"] = {
		"fa scorrere lo sguardo lungo la fila dei compagni, contando, e manda la guarigione dove il conto non torna.",
		"si muove tra gli altri senza fretta, una parola qui, un tocco là, come chi si prende cura di una fila di lanterne.",
	},
	["cls.priest.heal.w06.154"] = {
		"Qualcuno deve stare in fondo e rifiutarsi di lasciar morire chiunque. Oggi tocca a me. Ogni giorno tocca a me.",
		"Non ho preso la veste per farmi amare. L'ho presa perché si seppellisse meno gente.",
		"Tenerli in vita. Tutto il resto del credo è commento.",
	},
	["cls.priest.heal.w06.155"] = {
		"Chi guarisce non può permettersi lo stomaco debole. Che fortuna.",
		"Ho visto cosa c'è sotto la pelle più spesso di quanto vorrei. Comunque, chiuso è meglio.",
	},
	["cls.priest.heal.w06.156"] = {
		"Dolore là fuori, guarigione qui dietro. La lotta di un sacerdote oscilla come un pendolo.",
		"Ferire il nemico, curare la ferita, ferire di nuovo. Tutto sta nel ritmo.",
		"Colpire, ricucire, colpire. Una canzoncina semplice, e funziona.",
	},
	["cls.priest.heal.w06.157"] = {
		"Non ancora, non ancora... adesso. Non sapranno mai quanto c'è mancato. Meglio così.",
		"Ho visto arrivare il momento e gli sono {g:andato|andata} incontro. Non sapranno mai che c'è stato un momento.",
	},
	["cls.priest.heal.w06.158"] = {
		"stappa la fiala e la manda giù senza cerimonie, come chiunque curi gli altri quando tocca a sé: per ultimo, e di malavoglia.",
		"svuota la boccetta in due sorsi e fa una smorfia per il sapore, come il peggiore dei pazienti.",
	},
	["cls.priest.heal.w06.159"] = {
		"stringe la pietra della salute nel pugno, e il suo freddo bagliore verde affonda nella pelle.",
		"rigira una volta la pietra dello stregone, con aria dubbiosa, poi la usa lo stesso.",
	},
	["cls.priest.heal.w06.160"] = {
		"Nessuna compagnia da curare, oggi. L'unico paziente è quello testardo dentro i miei stivali.",
		"Da {g:solo|sola}, chi guarisce sta a tutti e due i capi del patto. La preghiera parte e torna dritta indietro.",
		"Per conto mio, ogni guarigione è silenziosa. Nessuno di cui occuparmi, a parte me.",
	},
	["cls.priest.heal.w06.161"] = {
		"Chi cura, chi è curato e chi guarda: tutte le parti a me.",
		"Ben fatto. Oh, grazie. Ma figurati, per così poco.",
	},
	["cls.priest.heal.w06.162"] = {
		"Una pausa tra uno scontro e l'altro. Rimetto in sesto tutti e fingo di non tenere d'occhio le mie riserve.",
		"Qui dentro il silenzio non dura mai. Ricucio quello che posso prima che si apra la prossima porta.",
		"Gli altri frugano i caduti in cerca di monete; io frugo i vivi in cerca di buchi.",
	},
	["cls.priest.heal.w06.163"] = {
		"Non parlare. Lascia che faccia effetto.",
		"Shh. Ho quasi finito.",
		"Appoggiati a me un momento.",
	},
	["cls.priest.heal.w06.164"] = {
		"Meglio di prima. Be', quasi.",
		"Tutto chiuso. Per questa volta niente parcella.",
		"Ecco, la ferita è chiusa. Ti resterà una bella cicatrice.",
	},
	["cls.priest.heal.w06.165"] = {
		"Ogni vita che sorreggo pesa, e non ne poserei nemmeno una.",
		"La gente crede che guarire sia un lavoro morbido. Provino a riportare qualcuno indietro dall'orlo, almeno una volta.",
		"Sorreggere qualcuno è un peso che non puoi posare a metà strada.",
	},
	["cls.priest.heal.w06.166"] = {
		"La Luce mi sale nei palmi come il calore in una pietra lasciata al sole.",
		"Luce calda, mani calde. Certi giorni guarirei solo per sentirla passare.",
	},
	["cls.priest.heal.w06.167"] = {
		"La Luce tiene la linea insieme a noi!",
		"Tenete duro! La Luce è ancora con noi!",
	},
	["cls.priest.heal.w06.168"] = {
		"Il taglio lo chiudo. La paura che c'era prima del colpo, quella non so curarla.",
		"La carne la so ricucire. Lo sguardo che resta dopo non è il mio mestiere.",
	},
	["cls.priest.heal.w06.169"] = {
		"lascia passare il momento senza commenti, come si fa con le piccole grazie.",
		"pare ritrovare un po' di fermezza, come se qualcuno avesse posato un peso lì accanto.",
	},
	["cls.priest.heal.w06.170"] = {
		"Le piccole grazie mandano avanti il mondo. Questa era una.",
		"Una piccola riparazione. Il mondo sta in piedi soprattutto grazie alle piccole riparazioni.",
		"Niente di grandioso. Solo un dolore in meno al mondo rispetto a un attimo fa.",
	},
	["cls.priest.heal.w06.171"] = {
		"In fila, l'ambulatorio è aperto.",
		"Qualcun altro perde pezzi? Ditelo adesso, prima che mi sieda.",
		"Chi è il prossimo? Non spingete, ce n'è per tutti.",
	},
	["cls.priest.heal.w06.172"] = {
		"Ogni ferita mi insegna dove il corpo è più debole. Vorrei che insegnasse con più garbo.",
		"Conosco il corpo meglio di quanto avrei mai voluto. Dove si strappa, dove regge, dove mente dicendo che va tutto bene.",
	},
	["cls.priest.heal.w06.173"] = {
		"Quella te la sei cercata. Non rifarlo: il mana non cresce sugli alberi.",
		"Si poteva evitare. L'ho chiusa lo stesso. Impara qualcosa.",
	},
	["cls.priest.heal.w06.174"] = {
		"I sacerdoti più anziani dicono che ti porti dietro tutti quelli che non hai raggiunto. Quindi io raggiungo, ogni volta che posso.",
		"Gli anziani dell'ordine dicono che nessun guaritore dimentica chi gli è sfuggito. Preferirei avere meno da ricordare.",
	},
	["cls.priest.heal.w06.175"] = {
		"tende una mano, e una morbida luce dorata ne scende come acqua da una brocca, né più né meno del necessario.",
		"mormora una breve preghiera; la Luce si raccoglie, si posa e se ne va, lasciando la ferita più piccola di come l'aveva trovata.",
	},
	["cls.priest.heal.w06.176"] = {
		"Se avessi un rame per ogni ferita chiusa, potrei ritirarmi e lasciarli sanguinare tutti.",
		"La paga è pessima, gli orari peggio, e i pazienti mordono. A quanto pare mi piace.",
		"Guarire: l'unico mestiere in cui di solito il cliente ti urla addosso mentre lavori.",
	},
	["cls.priest.heal.w06.177"] = {
		"Tre feriti, una preghiera. Scegli. Scegli in fretta. Non voltarti a guardare la scelta.",
		"Triage è una parola fredda per una cosa calda. Lo faccio lo stesso, e in fretta.",
		"Prima chi sta davanti. Sempre chi sta davanti. Gli altri, appena posso.",
	},
	["cls.priest.heal.w06.178"] = {
		"Ecco. Adesso prova ad ammaccarlo di nuovo, se hai coraggio.",
		"L'ho ricucito sotto il tuo naso. Che effetto fa?",
		"Tutto quello che hai rotto l'ho rimesso a posto. Impegnati di più.",
	},
	["cls.priest.heal.w06.179"] = {
		"L'ombra è più rapida. Guarire è più lento e chiede di più. Proprio per questo continuo a esercitarmi.",
		"Ogni sacerdote impara entrambe le metà. Il difficile è ricordare per quale delle due sto.",
		"La disciplina è scegliere il lavoro lento e luminoso quando quello oscuro sarebbe più facile.",
	},
	["cls.priest.heal.w06.180"] = {
		"Va' sulle tue gambe, e con prudenza.",
		"Fatto. Cammina nella misericordia, e cammina un po' più piano.",
		"Ecco. Portala con leggerezza: è stata data gratis.",
	},
	["cls.priest.heal.w06.181"] = {
		"Non pretendo di sapere chi risponda. So solo che la ferita si chiude quando chiedo.",
		"Chiamala fede, chiamala un'abitudine allenata delle mani. Da fuori, il risultato è lo stesso.",
	},
	["cls.priest.heal.w06.182"] = {
		"Potrebbe sanguinare qualcun altro, per cambiare? Distribuite un po'.",
		"Sempre le stesse facce, a ogni scontro. Comincio a tenere una lista d'attesa.",
		"Fatevi colpire a turno, eh? Le mie preghiere ringraziano.",
	},
	["cls.priest.heal.w06.183"] = {
		"Tutti in piedi, tutti a brontolare. Una buona giornata di lavoro.",
		"Nessuno perso. In giorni così il mestiere sembra quasi un canto.",
		"Tutti in piedi a litigare sul bottino. Musica.",
	},
	["cls.priest.heal.w06.184"] = {
		"lavora con la calma dei morti, che non hanno nessun altro posto dove andare.",
		"si china sulla ferita con dita fredde e attente, e la guarigione attecchisce come quella di qualsiasi sacerdote vivo.",
	},
	["cls.priest.heal.w06.185"] = {
		"Le preghiere grandi adesso vengono facili. Facile è pericoloso, così mi costringo a pensare ogni parola.",
		"Tanta forza, ormai, dietro le parole. Sarebbe facile dimenticare di chi sia.",
	},
	["cls.priest.heal.w06.186"] = {
		"Ogni guarigione è una discussione con la morte. La maggior parte la vinco. La maggior parte.",
		"La morte continua a chiedere. Io continuo a dire di no, una preghiera per ogni richiesta.",
		"Mercanteggio con la morte tutto il giorno per piccole somme. Le forze le tengo per quelle grandi.",
	},
	["cls.priest.heal.w06.187"] = {
		"La mano sulla mia. Lo senti? Sei tu che resti.",
		"Guarda, è già meno rossa. Ti stai rimettendo più in fretta di quanto pensi.",
	},
	["cls.priest.heal.w06.188"] = {
		"lascia la bacchetta penzolare in una mano mentre l'altra dà forma alla preghiera, poi la rialza di scatto verso il nemico.",
		"si stacca dalla lotta per il tempo di una preghiera, non di più, e ci torna prima che la guarigione abbia finito di brillare.",
	},
	["cls.priest.heal.w06.189"] = {
		"Ricucire come una buona malta: lenta a fare presa, dura da incrinare. Su questo, la Luce e io siamo d'accordo.",
		"Mani ferme, pietra onesta, una parola alla Luce. Per ricucire come si fa tra i nani non serve niente di più elaborato.",
	},
	["cls.priest.heal.w06.190"] = {
		"L'abbazia di Northshire mi ha insegnato le parole. La strada mi ha insegnato a dirle in fretta.",
		"A Northshire mi hanno insegnato le preghiere lente. Da allora ho imparato quelle rapide.",
	},
	["cls.priest.heal.w06.191"] = {
		"Sanguinare, ricucire, andare avanti. Certi giorni la storia è tutta qui.",
		"Rattoppare, proseguire, rattoppare ancora. Niente di glorioso. Necessario.",
		"La strada apre buchi nella gente; io le vado dietro a rammendare.",
	},
	["cls.priest.jest.w06.001"] = {
		"Ho pregato per avere pazienza. Mi è stato mandato un gruppo di avventurieri. Credo che la chiamino lezione.",
		"Perché i sacerdoti girano con la bacchetta? Perché «pregherò per te» non spaventa i lupi.",
	},
	["cls.priest.levelup.w06.001"] = {
		"Dal maestro mi aspetta qualcosa di nuovo, lo sento. Una preghiera che non ho ancora imparato e che già mi è un po' familiare.",
		"Più forte, più {g:saldo|salda}. Qualunque cosa mi risponda, ora risponde con più pienezza.",
		"Un po' di più che posso portare per gli altri. È l'unico modo di crescere che mi sia mai importato.",
	},
	["cls.priest.levelup.w06.002"] = {
		"sente il pozzo interiore farsi un po' più profondo, e si lascia sfuggire una risata sommessa e sorpresa.",
		"piega le dita e sente il potere starci più comodo, come se avesse finalmente deciso di restare.",
		"alza lo sguardo per un momento, come si fa quando arriva una risposta attesa a lungo.",
	},
	["cls.priest.lowhp.w06.001"] = {
		"Curare chi cura. Ingoiare l'orgoglio e spendere il mana per me.",
		"Tocca a me stare sul tavolo. In fretta, prima che le mani smettano di ascoltare.",
		"Prima regola, e la sto infrangendo: mai scendere così in basso. Rimediare subito.",
	},
	["cls.priest.lowhp.w06.002"] = {
		"Sono io a prendere i colpi! Qualcuno me lo levi di dosso!",
		"Toglietelo di dosso a chi cura! A meno che non vogliate continuare senza!",
		"Ce l'ho addosso, e non posso pregare e correre insieme! Aiuto!",
	},
	["cls.priest.lowhp.w06.003"] = {
		"preme il palmo sul proprio petto e sussurra in fretta, le parole che inciampano l'una sull'altra.",
		"barcolla, poi pianta i piedi e posa una mano tremante sulla ferita peggiore.",
		"arretra di un passo, le labbra che già formano una preghiera destinata, per una volta, a sé.",
	},
	["cls.priest.lowhp.w06.004"] = {
		"Ecco il momento di seguire i miei stessi consigli. Sdraiarmi? No. Pregare più in fretta.",
		"Chi cura è nei guai. Per fortuna, chi cura sa anche come rimediare.",
		"Buffo come suonano diverse le preghiere, quando sono per me.",
	},
	["cls.priest.lowhp.w06.005"] = {
		"Sono già {g:morto|morta} una volta. Non mi è piaciuto. Non di nuovo.",
		"Questo corpo ha già ceduto una volta, ed è stato costretto a camminare. Preferisco non riprovarci.",
	},
	["cls.priest.lowhp.w06.006"] = {
		"Il cuore martella, le mani sudate. Respira, e di' le parole lo stesso.",
		"Ogni respiro è un piccolo coltello. Usalo per pregare.",
	},
	["cls.priest.lowhp.w06.007"] = {
		"Luce, servo ancora a qualcosa. Tienimi qui ancora un po'.",
		"Non ancora, Luce. C'è lavoro da fare, e tocca a me farlo.",
		"Luce, chiedo per gli altri ogni giorno. Per una volta, per me.",
	},
	["cls.priest.lowhp.w06.008"] = {
		"Elune, non ho finito. Tienimi ancora un poco.",
		"Madre Luna, sostienimi. Non posso cadere finché c'è lavoro da fare.",
	},
	["cls.priest.lowhp.w06.009"] = {
		"Lo scudo doveva essere già su. Lo alzo adesso, in ritardo e con gratitudine.",
		"Scudo, poi cura, poi preoccupazione. L'ordine conta.",
		"Stringere la barriera e chiudere il peggio. In fretta.",
	},
	["cls.priest.lowhp.w06.010"] = {
		"Via! Forza, scappa, e lasciami in pace!",
		"Lontano da me! Vattene, e portati via la tua paura!",
	},
	["cls.priest.lowhp.w06.011"] = {
		"{g:Solo|Sola}, sull'orlo. Se finisce qui, nessuno saprà nemmeno quale preghiera è stata l'ultima.",
		"Non arriva nessuno. Va bene. Non mi è mai servito un pubblico per pregare.",
	},
	["cls.priest.lowhp.w06.012"] = {
		"Dovrai fare di meglio. Ho rimesso insieme gente partendo da molto meno.",
		"Altri se ne sono andati sulle proprie gambe da ferite così. Ci ho pensato io.",
	},
	["cls.priest.lowhp.w06.013"] = {
		"sembra assottigliarsi ai bordi, sfuggendo all'attenzione del nemico come una voce che si spegne in una sala affollata.",
		"si fa {g:silenzioso e immobile|silenziosa e immobile}, come se volesse farsi dimenticare da tutto quanto insieme.",
	},
	["cls.priest.lowhp.w06.014"] = {
		"Qualcuno avrà ancora bisogno di me, dopo. Aggrappati a questo, non al dolore.",
		"Pensa alla prossima persona che dovrai ricucire. Resta per lei.",
		"C'è sempre un'altra ferita là fuori che aspetta queste mani. Resta.",
	},
	["cls.priest.lowhp.w06.015"] = {
		"Tutti i pazienti che ho rimproverato perché sussultavano: ritiro tutto.",
		"Ah. Ecco di cosa si lamentano i miei pazienti.",
	},
	["cls.priest.lowhp.w06.016"] = {
		"continua a lanciare verso gli altri anche mentre vacilla sulle gambe.",
		"barcolla, si riprende, e rivolge la preghiera successiva a un compagno invece che a sé.",
		"ignora la ferita ancora un momento, per finire la parola destinata a qualcun altro.",
	},
	["cls.priest.lowhp.w06.017"] = {
		"La salute o il mana: uno dei due deve cedere. Scegli in fretta.",
		"Spendi tutto per restare in piedi. Il mana torna. Io, non così facilmente.",
	},
	["cls.priest.lowhp.w06.018"] = {
		"Va bene. Va bene! Lasciami rattoppare questo e continuiamo.",
		"Ahi. Che maleducazione. Dammi un momento per ricucirmi e ne riparliamo.",
	},
	["cls.priest.muse.w06.001"] = {
		"La cosa peggiore del restare a secco non è il pericolo. È guardare qualcuno sanguinare mentre aspetto che il pozzo si riempia di nuovo.",
		"Il mana è un pozzo, non un fiume. Se tiri su troppo in fretta, senti il secchio battere sulla pietra.",
		"Quando il potere finisce, resta solo una persona stanca in una tonaca, immobile, che spera.",
	},
	["cls.priest.muse.w06.002"] = {
		"si siede dove c'è posto, stappa una borraccia d'acqua e la beve piano, gli occhi socchiusi, come se ascoltasse qualcosa che si riempie di nuovo.",
		"beve a piccoli sorsi pazienti da un otre e aspetta, le mani abbandonate in grembo, che il silenzio dentro si faccia di nuovo profondo.",
		"beve, riposa, beve ancora: il vecchio rito senza gloria di chi cura e deve prima rimettere insieme se {g:stesso|stessa}.",
	},
	["cls.priest.muse.w06.003"] = {
		"Nessuno canterà mai della mia bacchetta. Sputa il suo piccolo colpo, ancora e ancora, mentre il lavoro vero si fa nella mia testa.",
		"La bacchetta è la cosa meno solenne che possiedo, e quella che uso di più. Ci sarebbe una predica da tirarne fuori.",
		"Nessuno studia per anni per puntare un bastoncino e aspettare. Eppure eccomi qui: punto, aspetto, e mi riesce pure bene.",
	},
	["cls.priest.muse.w06.004"] = {
		"Sì, è una bacchetta. No, non fa giochi di prestigio. Be', uno solo. Più volte.",
		"Non ridere della bacchetta. Ha messo in fuga più guai di tante spade che conosco.",
	},
	["cls.priest.muse.w06.005"] = {
		"La stoffa non ferma una lama. In compenso mostra ogni macchia, così tutti sanno che giornata ho avuto.",
		"L'orlo di questa tonaca ha raccolto un campione di ogni strada che ho percorso. Dal fango si potrebbe ricostruire il mio viaggio.",
		"Le piastre a chi sta davanti, la stoffa a chi sta dietro. Qualcuno l'ha deciso tanto tempo fa, e le mie costole hanno ancora qualcosa da ridire.",
	},
	["cls.priest.muse.w06.006"] = {
		"risvolta una manica, trova un nuovo strappo nella stoffa e lo guarda con un sospiro, la pazienza di chi rammenda per mestiere.",
		"infila l'ago con cura e chiude uno squarcio della tonaca a punti piccoli e regolari, con le stesse mani ferme che chiudono altre ferite.",
	},
	["cls.priest.muse.w06.007"] = {
		"Il dubbio non è nemico di ciò in cui credo. È la sentinella al cancello, che chiede i documenti a ogni nuova certezza.",
		"Nei giorni in cui dubito lavoro esattamente come negli altri. La preghiera non mi chiede di che umore sono prima di rispondere.",
		"Se un giorno smetto di dubitare, vorrà dire che qualcosa è andato storto. È così che cominciano i fanatici peggiori.",
	},
	["cls.priest.muse.w06.008"] = {
		"La Luce non viene perché sono {g:buono|buona}. Viene perché ho imparato ad aprirle la porta, mille volte, anche nei giorni stanchi.",
		"La gente immagina la Luce come un dono che cade in grembo a chi lo merita. È più simile a un mestiere: ti presenti, ti inginocchi, lo rifai.",
		"Prima la disciplina, poi la grazia. I maestri lo ripetevano tanto che avevo smesso di sentirlo. Adesso lo sento ogni volta che la Luce risponde.",
	},
	["cls.priest.muse.w06.009"] = {
		"L'ombra non è malvagia, così come non lo è un coltello. Ma la tengo nel fodero, e so sempre dov'è il fodero.",
		"Le preghiere più scure vengono facili quando sono {g:arrabbiato|arrabbiata}. Proprio per questo le uso solo a mente fredda.",
		"Nelle arti oscure c'è un piacere freddo e pulito. Lo annoto come un cerusico annota una febbre: con cura, e senza fidarmi.",
	},
	["cls.priest.muse.w06.010"] = {
		"Certi vecchi maestri delle arti più scure non parlano proprio. Altri dicono che una mente che non conosce i propri angoli bui è la più facile da spezzare. Credo che abbiano paura della stessa cosa.",
		"Una scuola dice: non toccare mai il buio. L'altra: conoscilo, così non potrà sorprenderti. Io sono {g:finito|finita} a metà strada, il che vuol dire: con prudenza.",
	},
	["cls.priest.muse.w06.011"] = {
		"Di rado imparo i loro nomi. Le facce però le ricordo: l'istante in cui la paura se ne va e capiscono che se la caveranno.",
		"Capita che qualcuno che ho rimesso in sesto mi saluti in mezzo alla folla. Non riconosco mai prima la faccia. Riconosco la ferita.",
		"Quando il dolore smette, la gente fa una certa faccia. Sorpresa, soprattutto, e un po' di imbarazzo. Io la colleziono come altri collezionano monete.",
	},
	["cls.priest.muse.w06.012"] = {
		"Gli altri ammirano il panorama. Io controllo il colorito di tutti e come stanno risparmiando quella gamba sinistra.",
		"Chi cura non guarda mai davvero il paesaggio. C'è sempre qualcuno, all'angolo dello sguardo, che zoppica appena e finge di niente.",
		"Conto gli arti di chiunque incontri, senza volerlo. Due braccia, due gambe, buon colorito. Poi posso salutare.",
	},
	["cls.priest.muse.w06.013"] = {
		"Quando qualcuno cade, tutti guardano chi cura. Quando non cade nessuno, tutti guardano il bottino.",
		"Se tieni tutti in piedi è stata «una giornata tranquilla». Se ne perdi uno è colpa del guaritore. Con questi conti ho fatto pace da tempo.",
	},
	["cls.priest.muse.w06.014"] = {
		"Il mio libro di preghiere ormai è più margine che preghiera: appunti, correzioni, lo schizzo di qualche ferita che non avevo capito.",
		"Ogni rito che mi hanno insegnato l'ho riscritto un po' a matita. Le parole restano; le note su quando falliscono sono mie.",
		"Lo studio è la metà silenziosa del curare. Nessuno vede le ore sul libro, solo il momento in cui le parole funzionano.",
	},
	["cls.priest.muse.w06.015"] = {
		"Le parole di una preghiera di guarigione contano meno di quanto fingano i maestri. Conta se le penso davvero mentre ho le mani occupate.",
		"Mi sono {g:inceppato|inceppata} sulle parole e ho visto lo stesso la ferita chiudersi. Le ho dette alla perfezione e non ho sentito risposta. È l'intenzione la cosa strana.",
	},
	["cls.priest.muse.w06.016"] = {
		"si inginocchia per qualche istante, non abbastanza perché qualcuno ci faccia caso, poi si rialza e si spolvera le ginocchia.",
		"china il capo sulle mani giunte, le labbra che si muovono senza suono, e ha già finito prima che il momento diventi una cerimonia.",
	},
	["cls.priest.muse.w06.017"] = {
		"si tasta le tasche in un ordine familiare: l'acqua, un po' di pane, il libro consumato, una striscia di stoffa di riserva. Poi annuisce, {g:soddisfatto|soddisfatta}.",
		"fa l'inventario di quel che resta: un otre mezzo pieno, un tozzo di pane, un libro con la costola ormai arresa. Basta, per adesso.",
	},
	["cls.priest.muse.w06.018"] = {
		"Chiunque mi incroci può avere una benedizione. Non costa niente, e non immagini quanto pochi la chiedano.",
		"Distribuisco vigore come pane in un giorno di festa. Qualcuno mi guarda con sospetto. I più si raddrizzano un poco.",
	},
	["cls.priest.muse.w06.019"] = {
		"Quando sanguinano in due e posso arrivare in tempo solo da uno, scelgo. Nessuno ti dice che il mestiere è questo. Il mestiere è questo.",
		"Scegliere chi curare prima: un compito freddo per un momento che brucia. Ho imparato a decidere in fretta, e a farci pace piano.",
		"La cosa più dura che mi hanno insegnato non era un incantesimo. Era distogliere lo sguardo da una ferita per poterne chiudere un'altra.",
	},
	["cls.priest.muse.w06.020"] = {
		"La mia paura non è morire. È restare lì a mani vuote mentre qualcuno mi guarda, in attesa di una cosa che non so fare.",
		"Chi cura teme sempre lo stesso istante: l'incantesimo che dovrebbe venire e non viene. L'ho provato. È come cadere restando in piedi.",
	},
	["cls.priest.muse.w06.021"] = {
		"La gente crede che i sacerdoti siano sereni. Io lo sono come un'anatra: tranquilla sopra, e sotto le zampe che vanno all'impazzata.",
		"Calma? Sono un fascio di nervi in tonaca. Ho solo avuto tanto tempo per esercitarmi a sembrare in pace.",
	},
	["cls.priest.muse.w06.022"] = {
		"No, non posso benedirti gli stivali perché smettano di cigolare. Ci ho provato. Due volte.",
		"La gente mi chiede di benedire le cose più strane. Soprattutto i dadi. A volte una salsiccia.",
	},
	["cls.priest.muse.w06.023"] = {
		"Gli altri possono cadere e rialzarsi. Se cado io, non si rialza nessuno. Ci penso ogni volta che mi viene voglia di fare {g:l'eroe|l'eroina}.",
		"Per me il coraggio è restare dietro, al mio posto. Sembra meno eroico di quello che è.",
		"Il mio primo dovere è restare in piedi. Non per paura: ci conta chiunque io stia tenendo su.",
	},
	["cls.priest.muse.w06.024"] = {
		"A più di un nemico ho augurato di guarire presto, subito dopo averlo messo a terra. Non è ipocrisia. È chi cura che ha una giornata storta.",
		"Anche nel mezzo di uno scontro, una parte di me nota dove l'altro è ferito, e vorrebbe sistemarlo. Ho smesso di cercare di togliermi il vizio.",
	},
	["cls.priest.muse.w06.025"] = {
		"Nelle Plaguelands i morti camminano a migliaia. Ogni ferita che chiudo è un piccolo voto ostinato contro di loro.",
		"La peste ha fatto capire al mondo intero a cosa serve chi cura. Avrei preferito che lo imparasse in un altro modo.",
	},
	["cls.priest.muse.w06.026"] = {
		"La Luce, quando mi attraversa, brucia un poco. Lascio fare. Un po' di dolore è un pedaggio onesto, per una cosa morta che ricuce i vivi.",
		"Alcuni vivi trasaliscono quando li curo. Ci sta. Trasalisco anch'io, ogni volta che la Luce si ricorda di cosa sono.",
		"Mi avevano detto che la Luce mi avrebbe {g:rifiutato|rifiutata}. Non l'ha fatto. Mi fa solo sentire ogni passo della distanza che c'è tra noi.",
	},
	["cls.priest.muse.w06.027"] = {
		"Un cadavere con un libro di preghiere che tiene in vita i vivi. Il Re dei Lich dev'essere furioso, e la cosa mi rallegra più del dovuto.",
		"La mia carne ormai si ripara a stento. Quella degli altri riesco ancora a ricucirla. C'è una battuta, in questo, ma sono {g:troppo stanco|troppo stanca} per farla.",
	},
	["cls.priest.muse.w06.028"] = {
		"Elune non grida. Aspetta, come aspetta l'acqua ferma, finché non mi faccio abbastanza {g:quieto|quieta} da vedere cosa c'è dentro.",
		"Le sorelle del tempio insegnano che Elune risponde piano, perché la sentano solo i pazienti. Io la pazienza la sto ancora imparando.",
		"Ovunque vada la strada, il silenzio di Elune viene con me. Basta che io smetta di parlare abbastanza a lungo da accorgermene.",
	},
	["cls.priest.muse.w06.029"] = {
		"La luce di Elune è gentile: non brucia ciò che tocca. Cerco di curare allo stesso modo, senza far sentire nessuno più piccolo perché ne ha bisogno.",
		"La mia gente prega una dea che veglia invece di comandare. Credo che cambi qualcosa, nel modo in cui ci ricuciamo a vicenda.",
	},
	["cls.priest.muse.w06.030"] = {
		"I nani sono arrivati alla Luce come arrivano a tutto: piano, con sospetto, e poi per sempre.",
		"A Ironforge dicono che una preghiera dev'essere come un buon muro: semplice, solida, e ancora in piedi fra cent'anni.",
	},
	["cls.priest.muse.w06.031"] = {
		"I fratelli di Northshire Abbey dicono che la Luce è una lanterna, non un sole: la porti dove serve.",
		"La cattedrale di Stormwind è tutta altezza e oro. La Luce che conosco io è più piccola, e viaggia meglio.",
	},
	["cls.priest.muse.w06.032"] = {
		"Gli anziani dei Darkspear dicono che i loa rispettano chiunque mantenga una promessa. Io la mantengo con i feriti. Spero che valga per tutti quelli che ascoltano.",
		"Da una parte i vecchi spiriti, dall'altra gli insegnamenti dei sacerdoti. Ho smesso di scegliere. Curo, e li lascio discutere tra loro.",
	},
	["cls.priest.muse.w06.033"] = {
		"Con un solo grido posso piantare il terrore in una mente. È utile. Detesto quanto sia utile.",
		"Il grido che disperde i miei nemici viene da un posto che preferirei non frequentare. Ci vado comunque, quando serve, e ne esco in fretta.",
	},
	["cls.priest.muse.w06.034"] = {
		"Dentro un'altra mente è tutto troppo vicino: la sua paura, la sua fame, la stonatura della mia volontà nelle sue mani. Non ci resto mai più del necessario.",
		"Prendere il corpo di qualcuno come un mantello in prestito. I maestri lo chiamavano uno strumento. A me sembra ogni volta di più un'intrusione.",
	},
	["cls.priest.muse.w06.035"] = {
		"Vedere per un momento con gli occhi di un altro: com'è strano il suo mondo, tutti i colori un po' sfasati rispetto ai miei.",
		"Quando guardo con gli occhi di qualcun altro, la prima cosa che noto non è mai quello che vede. È quello che ignora.",
	},
	["cls.priest.muse.w06.036"] = {
		"Legare i morti con catene di preghiera mi sembra la cosa più vecchia che un sacerdote faccia. Come se fossimo stati fatti per questo, tanto tempo fa.",
		"Le catene che metto ai morti inquieti non sono crudeltà. Sono una pausa, un respiro trattenuto, un'occasione per chiudere la faccenda in modo pulito.",
	},
	["cls.priest.muse.w06.037"] = {
		"Incatenare i morti che camminano, quando ne faccio parte. Cerco di non pensare a quanto facilmente funzionerebbe su di me.",
		"Le catene prendono i non morti e lasciano stare me. Non ho mai capito se sia misericordia o una svista.",
	},
	["cls.priest.muse.w06.038"] = {
		"Richiamare qualcuno dall'altra parte della morte non diventa mai una cosa normale. Dico le parole sempre allo stesso modo, e ogni volta, dopo, mi tremano le mani.",
		"La morte è una porta a cui mi è concesso bussare. Non sono mai {g:stato sicuro|stata sicura} che si apra, e spero di non abituarmici mai quando lo fa.",
	},
	["cls.priest.muse.w06.039"] = {
		"Metà del restare in vita, per chi cura, è imparare a farsi dimenticare nel momento giusto. L'altra metà è correre.",
		"C'è una preghiera che fa semplicemente scordare al nemico che ci sono. Fra tutti i doni, è quello di cui vado meno {g:fiero|fiera} e per cui sono più {g:grato|grata}.",
	},
	["cls.priest.muse.w06.040"] = {
		"Il fuoco che accendo dentro prima di uno scontro non è rabbia. È più simile a un focolare: qualcosa che impedisca alla mia risolutezza di raffreddarsi.",
		"Una piccola fiamma accesa sotto le costole, e d'un tratto i colpi arrivano più morbidi. I maestri lo chiamavano fuoco interiore. Io lo chiamo non arrendersi troppo presto.",
	},
	["cls.priest.muse.w06.041"] = {
		"Per qualcuno che ha giurato di curare, conosco un numero sorprendente di modi per dare fuoco alle cose.",
		"C'è una preghiera che fa scendere il fuoco su un nemico. Ogni volta che funziona mi guardo le mani per un momento, come se fossero di qualcun altro.",
	},
	["cls.priest.muse.w06.042"] = {
		"Togliere maledizioni e incantesimi di dosso alla gente è come togliere le lappole dal pelo di un cane: noioso, un po' pungente, e dopo ti sono sempre grati.",
		"Metà dei miei incantesimi ricuce la carne. L'altra metà sbroglia la magia che qualcun altro ha lasciato in giro dentro un corpo. Della parte da sbrogliare nessuno ti avverte.",
	},
	["cls.priest.muse.w06.043"] = {
		"Se ti fai male, dimmelo subito. Curo, non leggo nel pensiero. Be', non prima di pranzo.",
		"Sanguini? Dillo. Noto quasi tutto, ma l'orgoglio nasconde le ferite meglio di qualsiasi armatura.",
	},
	["cls.priest.muse.w06.044"] = {
		"Ogni volta che colpisco con la mente, un po' di quel colpo mi rimbomba nel cranio. Nelle sale d'addestramento nessuno parla dei mal di testa.",
		"Scagliare un pensiero tanto forte da ferire lascia stordito anche chi lo lancia. Uno scambio onesto, immagino. Quasi sempre.",
	},
	["cls.priest.muse.w06.045"] = {
		"Stare fermi fa parte del mestiere. Siediti, respira oppure no, lascia che il silenzio rientri. Chi cura e non sa riposare è solo una scorciatoia verso il pozzo vuoto.",
		"I maestri lo chiamavano spirito: quello che mi riempie di nuovo quando smetto di muovermi. Non ho mai trovato una parola migliore, e l'ho cercata.",
	},
	["cls.priest.muse.w06.046"] = {
		"si strofina le mani con un po' d'acqua, insistendo nelle pieghe dove i guai degli altri tendono a restare.",
		"si sciacqua le dita una per una, con la cura distratta di chi l'ha fatto mille volte tra una ferita e l'altra.",
	},
	["cls.priest.muse.w06.047"] = {
		"traccia per abitudine un piccolo segno nell'aria, si accorge di farlo e sorride appena.",
		"fa il vecchio gesto di benedizione verso niente di preciso, poi nasconde la mano come se fosse stata colta sul fatto.",
	},
	["cls.priest.muse.w06.048"] = {
		"apre un libretto malconcio su una pagina che si apre da sola e ne legge qualche riga muovendo le labbra in silenzio.",
		"sfoglia un piccolo volume consumato e si ferma su una pagina con l'orecchia, come davanti alla porta di un vecchio amico.",
	},
	["cls.priest.muse.w06.049"] = {
		"I sacerdoti non scappano. Si spostano con grande dignità, e in fretta.",
		"Io non mi ritiro mai. Mi sposto dove sono più utile, che per combinazione è più lontano.",
		"Non sto scappando. Vado a chiamare aiuto, molto in fretta, nella direzione opposta.",
	},
	["cls.priest.muse.w06.050"] = {
		"Quando qualcuno mi ringrazia per bene non so mai cosa fare. Rimetterlo in sesto era la parte facile. Farsi guardare è più difficile.",
		"La gratitudine mi fa dondolare sui piedi come un apprendista. Preferirei che mi porgessero una tazza d'acqua e mi lasciassero sedere.",
	},
	["cls.priest.muse.w06.051"] = {
		"Nessuno mi ha mai chiesto di salvare tutti. Quella pretesa viene da dentro, ed è il padrone più duro che abbia mai servito.",
		"Ho fatto voto di curare. Strada facendo è diventato il voto di non perdere mai nessuno, e quello non riesco a mantenerlo.",
	},
	["cls.priest.muse.w06.052"] = {
		"Per me riposare non è pigrizia. È manutenzione. Chi cura da stanco sbaglia, e i miei sbagli hanno un nome.",
		"Sedermi mentre gli altri lavorano mi sembra ancora sbagliato. Non dovrebbe. Tutti lavorano meglio se chi li tiene in vita non è sfinito.",
	},
	["cls.priest.muse.w06.053"] = {
		"Il mio suono preferito non è un inno. È la gente che ride un po' troppo forte dopo uno scontro da cui sono usciti tutti vivi.",
		"La parte migliore del mestiere arriva dopo: le battute col tremito nella voce, la fiaschetta che passa di mano, quello che un'ora fa era pallido e ora si lamenta del cibo.",
	},
	["cls.priest.muse.w06.054"] = {
		"Quando viaggio da {g:solo|sola} ho un paziente soltanto. È più tranquillo, e stranamente più solitario che badare a una folla.",
		"Senza nessuno da curare a parte me, le mie preghiere sembrano una voce in una stanza vuota. Eppure, la stanza risponde.",
	},
	["cls.priest.muse.w06.055"] = {
		"Cammina con prudenza. E qualunque cosa vegli su di te, che oggi sia ben sveglia.",
		"Va' in pace. Se ti metti nei guai, grida. Sono più {g:svelto|svelta} di quanto sembri.",
	},
	["cls.priest.muse.w06.056"] = {
		"Certi giorni mi sorprendo a pesare chi meriti la prossima cura. Smetto subito. Quella bilancia non tocca a me.",
		"Sarebbe facile curare più in fretta chi è gentile. Alla ferita non importa chi sia gentile, e quindi nemmeno a me.",
	},
	["cls.priest.muse.w06.057"] = {
		"Dopo un lungo tratto di incantesimi mi resta un dolore dietro gli occhi, come se avessi fissato una lampada. Passa. Passa sempre.",
		"Il potere non è gratis. Il mio costa un pulsare sordo alle tempie e una fame improvvisa e sfacciata di pane.",
	},
	["cls.priest.muse.w06.058"] = {
		"I maestri avvertono ogni novizio: un sacerdote che non sa dire di no a mezzogiorno è già vuoto. Ho imparato a razionare la gentilezza. È peggio di come suona.",
		"«Spenditi per tutti e non ti resterà niente per chi ne ha davvero bisogno.» I maestri lo dicono come un avvertimento. Nei giorni stanchi io lo sento come un'accusa.",
	},
	["cls.priest.muse.w06.059"] = {
		"I più anziani insistono che la Luce non è un'arma. Poi ci insegnano a fargliela cadere in testa. A cena ho smesso di farlo notare.",
		"«La Luce serve a curare», dice ogni sacerdote, un attimo prima di mostrarti come bruciarci uno gnoll.",
	},
	["cls.priest.muse.w06.060"] = {
		"Curare e ferire usano lo stesso sapere, la stessa concentrazione, lo stesso silenzio. Cambia solo la direzione, e la scelgo io ogni volta.",
		"Il rimedio in una mano, il danno nell'altra. Il trucco è non lasciare mai che una delle due si dimentichi dell'altra.",
	},
	["cls.priest.muse.w06.061"] = {
		"La mente è una casa con una cantina. Studiare le arti oscure vuol dire sapere dov'è la porta della cantina, e tenere la chiave addosso.",
		"Ogni mente ha stanze in cui il padrone non entra mai. L'addestramento mi ha insegnato a trovarle. La decenza, a bussare.",
	},
	["cls.priest.muse.w06.062"] = {
		"Curare mi ha insegnato a leggere le facce. Il pallore, la mascella serrata, il sorriso coraggioso che vuol dire «è peggio di quanto dico». Le bugie si vedono allo stesso modo.",
		"Distinguo una storta da una frattura da come uno sta in piedi. Con lo stesso metodo distinguo una bugia. Il che mi rende pessima compagnia a carte.",
	},
	["cls.priest.muse.w06.063"] = {
		"Qualunque cosa guarisca attraverso di me, non è mia. Io sono la tazza, non l'acqua. Conviene ricordarlo nei giorni in cui mi chiamano {g:taumaturgo|taumaturga}.",
		"Quando funziona, non sono io. Quando fallisce, di solito sì. Pare che l'accordo sia questo, e l'ho accettato.",
	},
	["cls.priest.muse.w06.064"] = {
		"La biblioteca di un sacerdote è fatta soprattutto di mozziconi di candela e libri presi in prestito. La mia sta in uno zaino, e ogni pagina l'ho letta più di due volte.",
		"Mi sono {g:consumato|consumata} gli occhi su troppe preghiere al lume di un mozzicone. Eppure sono le ore migliori della giornata, quelle piccole e quiete.",
	},
	["cls.priest.muse.w06.065"] = {
		"C'è una gioia piccola e privata nella prima cura della giornata, prima che qualcosa vada storto. Cerco di accorgermene ogni volta.",
		"La prima ferita che chiudo ogni giorno mi sorprende ancora un po'. Come se il mondo avesse accettato di collaborare, ancora una volta.",
		"Prima che comincino i guai c'è sempre una cura facile: una nocca sbucciata, un polso storto. Quelle mi sono care.",
	},
	["cls.priest.muse.w06.066"] = {
		"Dammi un momento. Il pozzo è secco, e gridargli contro non lo riempie.",
		"Pazienza. Le mie riserve sono vuote, e non conosco niente che le faccia sbrigare.",
		"Se mi vuoi utile al prossimo scontro, concedimi prima un minuto di silenzio.",
	},
	["cls.priest.muse.w06.067"] = {
		"Sapere esattamente quanto è fragile un corpo non mi rende più {g:coraggioso|coraggiosa}. Mi rende molto {g:educato|educata} con qualsiasi cosa abbia gli artigli.",
		"Ho guardato dentro abbastanza ferite da sapere quanto poco tiene insieme una persona. Cammino con più prudenza degli altri, e non me ne vergogno.",
		"Chi cura è un pessimo scavezzacollo. Sappiamo con troppa precisione cosa succede dopo.",
	},
	["cls.priest.muse.w06.068"] = {
		"piega le dita una alla volta, sciogliendo la rigidezza di mani che oggi hanno retto parecchio potere.",
		"scuote entrambe le mani come per asciugarle, anche se sono asciutte, finché il lieve formicolio della magia spesa non svanisce dalle punte delle dita.",
		"preme i pollici nei palmi stanchi, piano, come un fabbro che posa il martello tra un lavoro e l'altro.",
	},
	["cls.priest.muse.w06.069"] = {
		"La Luce risponde ai sacerdoti di entrambi i fronti di questa guerra. Non ho mai deciso se sia un conforto o un rimprovero.",
		"Oltre le linee, un sacerdote dell'altra parte dice quasi le stesse parole che dico io. La Luce ci sente tutti e due. Pensaci troppo e il sonno non arriva.",
		"Nel campo nemico ci sono sacerdoti che si inginocchiano alla stessa Luce a cui mi inginocchio io. Dovrebbe rendere la guerra più piccola. Chissà come, la rende più grande.",
	},
	["cls.priest.muse.w06.070"] = {
		"Il sangue ha smesso di impressionarmi da un pezzo. A volte questo mi impressiona più di quanto abbia mai fatto il sangue.",
		"Posso inginocchiarmi in un macello che farebbe impallidire un soldato e pensare solo a dove premere e quando. Non so bene quando sia successo.",
	},
	["cls.priest.muse.w06.071"] = {
		"Se un novizio mi chiedesse una sola lezione, direi: tieni d'occhio quelli silenziosi. Quelli rumorosi te lo diranno da soli, che sono feriti.",
		"I maestri insegnavano parole e gesti. La strada mi ha insegnato quali ferite la gente nasconde, ed è questa la lezione che passerei.",
		"Una cosa che nessun libro spiega: sul dolore la gente mente in tutte e due le direzioni. Impara che tipo di bugiardo stai curando.",
	},
	["cls.priest.muse.w06.072"] = {
		"Chi cura mangia per ultimo. Non per virtù: gli altri avevano troppa fame per aspettare che finissi.",
		"Sempre {g:l'ultimo|l'ultima} ad arrivare al fuoco, sempre {g:il primo|la prima} a cui si chiede se questo taglio ha una brutta cera. Sì, ce l'ha. Siediti.",
	},
	["cls.priest.muse.w06.073"] = {
		"Ci sono giorni in cui non mi resta altro da dare che la tecnica. La gentilezza è finita; lavora solo il mestiere. Spero che nessuno se ne accorga.",
		"La compassione si stanca prima del corpo. Allora vado avanti per abitudine, e confido che mi porti finché il sentimento non mi raggiunge.",
	},
	["cls.priest.muse.w06.074"] = {
		"Non ogni cura è un miracolo. Quasi sempre è un labbro spaccato, un ginocchio malandato, una febbre che sta passando. Le piccole misericordie restano misericordie.",
		"La guerra non la fermerò mai. Posso fermare una tosse, rimettere a posto un polso, dare sollievo a una ferita. È un'altra scala, ma non è poco.",
	},
	["cls.priest.muse.w06.075"] = {
		"fa scorrere un'occhiata rapida su chiunque sia vicino, l'abitudine di chi cura e controlla ogni volto in cerca di pallore.",
		"osserva una dopo l'altra le persone a portata di sguardo, misurando zoppie e colorito, poi si rilassa quando nessuno ha bisogno di niente.",
	},
	["cls.priest.muse.w06.076"] = {
		"Non sono mai {g:riuscito|riuscita} a pregare in preda alla furia. La Luce non mi rifiuta, allora: sono io che non trovo l'ingresso.",
		"La rabbia e la Luce non stanno bene nella stessa stanza. Quando mi servono tutte e due, mando fuori prima la rabbia e la faccio aspettare in corridoio.",
	},
	["cls.priest.muse.w06.077"] = {
		"Sono {g:stato|stata} accanto ad abbastanza moribondi da non temere più l'istante in sé. Temo di lasciare qualcuno guarito a metà.",
		"Quando toccherà a me, spero che qualcuno mi stia vicino come io sono {g:stato|stata} vicino agli altri. In silenzio, senza promesse.",
	},
	["cls.priest.muse.w06.078"] = {
		"Tutti portano un po' di fede. La mia viene con dei doveri annessi.",
		"La fede è facile in una giornata tranquilla. Richiedimelo quando qualcuno sanguina e io ho finito le forze.",
	},
	["cls.priest.muse.w06.079"] = {
		"Li rimetto in piedi e loro se ne vanno per la loro vita. Quasi mai scopro come finisce la storia. Ho deciso di immaginare che finisca bene.",
		"Quasi tutti quelli che curo non li rivedrò più. Me li immagino in un posto qualunque, a lamentarsi dei prezzi, e mi aiuta.",
	},
	["cls.priest.muse.w06.080"] = {
		"Ogni nemico con un po' di giudizio punta per primo a chi veste di stoffa. Lo prendo come un complimento professionale, da una distanza di sicurezza.",
		"Essere il bersaglio più tenero del campo ti insegna a metterti in posti strani: dietro le colonne, dietro gli amici, dietro il tuo stesso buonsenso.",
	},
	["cls.priest.muse.w06.081"] = {
		"Il potere speso lascia un sapore di metallo freddo. Quando è finito del tutto, tutto sa di niente.",
		"Sento le mie riserve come si sente la fame: una misura bassa e costante, che cala a ogni parola che dico.",
		"Il mana è la contabilità silenziosa dietro ogni miracolo. Il saldo lo conosco sempre, ed è sempre più basso di quanto vorrei.",
	},
	["cls.priest.muse.w06.082"] = {
		"canticchia a mezza voce un inno lento, perde la melodia a metà e lo finisce in silenzio.",
		"mormora un pezzo di una vecchia salmodia, più per abitudine che per devozione, e la lascia sfumare nel silenzio.",
	},
	["cls.priest.quest_complete.w06.001"] = {
		"Quasi tutta la ricompensa se ne va in acqua, pane e una candela nuova. Il mestiere di chi cura va avanti con un carburante molto semplice.",
		"Immagino che la spenderò in stoffa e inchiostro. Chi cura costa poco da mantenere e tanto da sostituire.",
		"Qualche moneta per la borsa, e qualcuna per il prossimo mendicante con la tosse. Di solito si divide così.",
	},
	["cls.priest.quest_complete.w06.002"] = {
		"Dite pure che è fatto. E se qualcuno ne è uscito con un graffio, mandatelo da me prima che faccia infezione.",
		"Finito. Chi esce zoppicando passa da me, senza discutere.",
		"Tutto sistemato. Allora, chi ha nascosto un taglio per tutto questo tempo?",
	},
	["cls.priest.quest_complete.w06.003"] = {
		"alza la mano in una breve benedizione su chi ha affidato l'incarico, un po' per abitudine e un po' per cortesia.",
		"abbozza un segno di benedizione mentre si congeda, e poi sembra lievemente {g:imbarazzato|imbarazzata}.",
		"china il capo e mormora qualche parola di ringraziamento rivolta a qualcosa di più grande di chi ha pagato.",
	},
	["cls.priest.quest_complete.w06.004"] = {
		"La gente crede che i sacerdoti si limitino a pregare. Oggi ho trasportato, recuperato, combattuto e camminato. Le preghiere ci stanno in mezzo.",
		"È in commissioni come questa che la fede vive davvero: nel camminare e nel portare pesi, non nello stare in ginocchio.",
		"Nessuno si ricorderà di questo piccolo incarico. Va bene così. Quasi tutto il bene del mondo lo fa gente di cui nessuno si ricorda.",
	},
	["cls.priest.quest_complete.w06.005"] = {
		"Finito, e le mie riserve sono ridotte all'osso. La prossima cosa sulla lista è una sedia e un po' d'acqua.",
		"Il lavoro è fatto, e io quasi. Una lunga seduta, una tazza d'acqua, e sarò di nuovo in grado di aiutare qualcuno.",
		"Mi è costato più del dovuto. Finché non mi riposo, non servo a nessuno.",
	},
	["cls.priest.quest_complete.w06.006"] = {
		"Un sacerdote dovrebbe rifiutare il compenso, dicono. Un sacerdote dovrebbe anche mangiare. Trovo un compromesso e lo prendo.",
		"Ringraziamenti brevi e monete oneste. Ben accetti entrambi.",
		"Lo accetto come un'offerta per i poveri. Guarda caso, {g:il povero|la povera} sono io.",
	},
	["cls.priest.quest_complete.w06.007"] = {
		"Una strada un po' più sicura, una casa un po' più tranquilla. Non posso curare una terra intera, ma posso abbassarle la febbre, una commissione dopo l'altra.",
		"Ogni incarico finito è una ferita chiusa nel mondo stesso. Piccole, quasi sempre. Contano lo stesso.",
		"La giornata di qualcuno si è appena fatta più leggera. Non lo vedrò, ma quasi lo sento, come un peso tolto dal petto di uno sconosciuto.",
	},
	["cls.priest.quest_complete.w06.008"] = {
		"accetta la ricompensa con un piccolo inchino, poi si controlla le maniche in cerca di sangue, per lunga abitudine.",
		"prende ciò che {g:gli|le} viene offerto ed è già lì che scruta le facce intorno, in cerca di qualcuno da curare.",
		"ringrazia con un cenno e infila il compenso tra le pagine di un libretto, dove sarà facile dimenticarlo.",
	},
	["cls.priest.quest_complete.w06.009"] = {
		"Ogni commissione mi insegna qualcosa che nessun maestro penserebbe di dire. La lezione di oggi: la gente sottovaluta sempre le distanze.",
		"Ne esco sapendo un po' di più sulla gente e un po' di meno sulle mappe. Scambio equo.",
		"Non ho imparato un incantesimo, ma ho imparato qualcosa lo stesso. I maestri la chiamerebbero saggezza. Io la chiamo piedi doloranti.",
	},
	["cls.priest.quest_complete.w06.010"] = {
		"La prossima volta che ci sono guai, chiamatemi all'inizio. Curare è più facile prima che arrivi il peggio.",
		"Felice di aiutare. E se qualcuno qui ha una tosse che fa finta di non sentire, questo è il momento.",
		"Fatto. Già che sono qui: c'è qualcuno che ha bisogno di farsi dare un'occhiata?",
	},
	["cls.priest.quest_complete.w06.011"] = {
		"Non tutti gli incarichi mi chiedono di curare. Alcuni mi chiedono di porre fine alle cose. Faccio entrambe, e cerco di tenere i conti onesti.",
		"Certi giorni, chi cura viene pagato per fare del male. Ho fatto quel che mi chiedevano. Ci rifletterò dopo, con calma.",
		"Le monete sono pulite. Se lo fosse anche il lavoro, è una domanda con cui resterò per un po'.",
	},
	["cls.priest.quest_complete.w06.012"] = {
		"lascia andare un lungo sospiro mentre la commissione si chiude, e per un momento resta semplicemente lì, le mani infilate nelle maniche.",
		"fa ruotare le spalle sotto la tonaca, irrigidite dal cammino, e si concede un breve sorriso stanco.",
		"si appoggia un momento al sostegno più vicino, gli occhi chiusi, raccogliendo quel poco di quiete che l'istante offre.",
	},
	["cls.priest.quest_complete.w06.013"] = {
		"Questa la offro alla Luce: non le monete, il cammino. È l'unica parte che fosse davvero mia da dare.",
		"Luce, prendi questa piccola cosa compiuta. Non è molto, ma è stata fatta con cura.",
		"Un'altra commissione posata ai piedi della Luce. Dubito che tenga il conto. Io sì, un po', nei giorni brutti.",
	},
	["cls.priest.quest_complete.w06.014"] = {
		"Aggiungi un altro nome alla lista di chi mi deve qualcosa di caldo da bere. Comincia a essere una lista lunga.",
		"Fatto. Accetto pagamenti in monete, gratitudine o un buon pasto, più o meno in quest'ordine di probabilità.",
		"Un altro favore fatto. Un giorno li riscuoterò tutti insieme e mi ritirerò in un posto tranquillo.",
	},
	["cls.priest.quest_complete.w06.015"] = {
		"La gente si fida più di una tonaca che di una spada. È lusinghiero, e un po' pericoloso. Cerco di meritarlo ogni volta.",
		"Credo che l'abbiano affidato a me perché sono {g:un sacerdote|una sacerdotessa}. Fiducia data all'abito. Mi piacerebbe che restasse meritata.",
		"C'è una fiducia particolare che la gente dà a chi cura. La spendo con attenzione: altri ci hanno messo tanto tempo a guadagnarla anche per me.",
	},
	["cls.priest.quest_complete.w06.016"] = {
		"scuote l'orlo della tonaca, che lungo la strada ha raccolto buona parte del viaggio.",
		"si pulisce le mani in un panno pulito, come dopo qualsiasi lavoro, che ci fosse o no qualcosa che sanguinava.",
		"si sistema la tonaca, rimette a posto una manica e sembra, per un momento, quasi in ordine.",
	},
	["cls.priest.quest_complete.w06.017"] = {
		"Fanno sempre la faccia sorpresa quando è il sacerdote a sporcarsi le mani. Come se pregare me le tenesse pulite.",
		"Sospetto che si aspettassero una predica insieme al lavoro. Gli ho dato il lavoro. La predica può aspettare.",
		"Chi l'ha chiesto probabilmente pensava che un sacerdote si sarebbe limitato a pregarci sopra. Certi giorni vorrei che funzionasse così.",
	},
	["cls.priest.quest_complete.w06.018"] = {
		"Un'altra finita. Io non tengo il conto, ma i miei piedi sì.",
		"Questa è chiusa. Riposo le mani e scopro chi altro ne ha bisogno.",
		"Finito, e qualcun altro sta già aspettando aiuto. È la forma di questa vita.",
	},
	["cls.priest.quest_complete.w06.019"] = {
		"È fatta. Va' in pace, e tieni insieme quel che è stato ricucito.",
		"Finito, con la mia benedizione in omaggio. Quella non si paga.",
		"Ecco. Qualunque cosa tu creda, che pensi bene di questa giornata.",
	},
	["cls.priest.quest_complete.w06.020"] = {
		"Il lavoro è fatto. Dirò una parola sommessa per chi si è fatto male lungo la strada senza mai trovare chi lo curasse.",
		"In tutto questo, qualcuno ha sofferto prima che io arrivassi. Finire non lo cancella, ma lo fa smettere.",
		"Fatto. Terrò un momento di silenzio per le parti di questa storia arrivate troppo tardi perché qualcuno potesse ricucirle.",
	},
	["cls.priest.quest_complete.w06.021"] = {
		"rinfila la bacchetta alla cintura con un colpetto soddisfatto, la commissione chiusa.",
		"mette via la bacchetta e piega le dita che la reggevano, come {g:sollevato|sollevata} di avere di nuovo le mani libere.",
	},
	["cls.priest.quest_progress.w06.001"] = {
		"A metà. Come una febbre: il mezzo è la parte peggiore, poi cala.",
		"Una parte fatta. Mi regolo come regolo il mana: mai tutto in una volta.",
		"Si va avanti. Non abbastanza per un ringraziamento, ma abbastanza per un cenno.",
	},
	["cls.priest.quest_progress.w06.002"] = {
		"C'è tutto quello che chiedevano. Andiamo, prima che qualcun altro si faccia male aspettando.",
		"Tutto, dunque. È ora di consegnare, e di vedere se lì qualcuno ha bisogno di una rattoppata.",
		"Ho raccolto tutto. Da loro, finché le gambe sono d'accordo.",
	},
	["cls.priest.quest_progress.w06.003"] = {
		"si ferma a fare il punto, confrontando quel che è fatto con quel che resta, e raddrizza le spalle sotto la tonaca.",
		"fa un piccolo segno sul margine di un libro consumato, un conto che solo {g:lui|lei} saprebbe leggere.",
		"dà un'occhiata a quanto fatto finora, annuisce una volta e prosegue senza cerimonie.",
	},
	["cls.priest.reputation_change.w06.001"] = {
		"Qui si fidano di me un po' di più. Chi cura vive di questo tipo di fiducia più che di monete.",
		"Il mio nome suona un po' meglio, alle loro orecchie. Bene. La prossima porta sarà più facile a cui bussare.",
		"Pare che mi sia {g:ricucito|ricucita} un posticino nelle loro grazie. Una strana cura al contrario.",
	},
	["cls.priest.rez.w06.001"] = {
		"Ecco com'è l'altra sponda della guarigione. Fredda, confusa, e finita troppo in fretta per prendere appunti.",
		"In piedi, di nuovo. Ho accompagnato tanti altri in questo momento. Scopro che i miei consigli sono irritantemente giusti: siediti, aspetta, lascia che si assesti.",
	},
	["cls.priest.rezother.w06.001"] = {
		"Torna qui. Piano. Il corpo ricorda prima della mente.",
		"Apri gli occhi. Il peggio è passato, e tu hai dormito per tutto il tempo.",
	},
	["cls.priest.rezother.w06.101"] = {
		"Torna, per la Luce. Era troppo presto per andarsene.",
		"Ritorna. La Luce tiene ancora la tua mano, e io pure.",
		"Torna da noi. La Luce ha acceso la strada: seguila.",
	},
	["cls.priest.rezother.w06.102"] = {
		"Richiamare qualcuno indietro è il lavoro più strano che faccio. Hanno sempre l'aria un po' offesa di trovarsi qui.",
		"Ogni volta che riporto indietro qualcuno, mi chiedo che cosa ho interrotto.",
		"La preghiera per i caduti è la più lunga che conosco. La dico piano. Voglio che ogni parola arrivi.",
	},
	["cls.priest.rezother.w06.103"] = {
		"si inginocchia accanto a chi è caduto e prega, basso e senza fretta, finché gli occhi sotto le palpebre chiuse non cominciano a muoversi.",
		"pronuncia la lunga preghiera sul corpo, una parola attenta dopo l'altra, e non distoglie lo sguardo quando il corpo si muove.",
		"china il capo su chi è caduto e chiama, piano, come si chiama qualcuno a casa da un campo lontano.",
	},
	["cls.priest.rezother.w06.104"] = {
		"Rieccoti. Nel frattempo non è successo niente, a parte la tua morte.",
		"Su, in piedi. E la prossima volta, scappa quando dico di scappare.",
		"Di nuovo tra noi. Tengo il conto, e lo racconterò a tutti.",
	},
	["cls.priest.rezother.w06.105"] = {
		"Apri gli occhi. Piano. Il mondo è ancora qui, e anche noi.",
		"Piano, piano. Ci sei di nuovo. Non provare ancora ad alzarti.",
		"Shh. Sei di nuovo con noi. Il freddo passerà.",
	},
	["cls.priest.rezother.w06.106"] = {
		"Tirare qualcuno indietro oltre quel confine, senza sapere cosa ci sia dall'altra parte. Solo la fede mi tiene ferme le mani.",
		"Non ho mai visto dove vanno. Conosco solo la strada del ritorno, e mi basta per continuare a pregare.",
	},
	["cls.priest.rezother.w06.107"] = {
		"Quella strada la conosco meglio di te. Torna indietro: non è tranquilla come sembra.",
		"Su, torna. Dammi retta, a me nessuno ha chiesto niente: da questa parte è meglio.",
	},
	["cls.priest.rezother.w06.108"] = {
		"Elune, riconduci chi si è smarrito lungo la strada d'argento.",
		"Torna a casa, anima errante. La dea ti ha tenuto il posto.",
	},
	["cls.priest.rezother.w06.109"] = {
		"In piedi. Qui dentro non lasciamo nessuno.",
		"Alzati. Lo finiamo insieme, o niente.",
		"Torna nei ranghi. Quella ce la pagano.",
	},
	["cls.priest.rezother.w06.110"] = {
		"La resurrezione è una bella preghiera. Lo sarebbe di più se la gente smettesse di averne bisogno.",
		"Riportare in vita i morti. Chissà quale negromante alza gli occhi al cielo, a vedere quanto la faccio sembrare pulita.",
	},
	["cls.priest.thanks.w06.001"] = {
		"Grazie. Te lo ripagherò la prima volta che avrai bisogno di una cura.",
		"Grazie di cuore. La prossima ferita che ti fai, la curo gratis.",
	},
	["cls.priest.thanks.w06.002"] = {
		"Grazie. Capita di rado che qualcuno si prenda cura di chi cura. L'ho notato.",
		"Ti benedico per questo. Davvero, non è un modo di dire.",
	},
	["cls.priest.threat.w06.001"] = {
		"Ho fatto voto di preservare la vita. Non ho specificato quale.",
		"I miei voti parlano di misericordia. Hanno qualche scappatoia.",
		"Ho promesso di curare chiunque me lo chieda. Tu non l'hai ancora chiesto.",
	},
	["cls.priest.threat.w06.002"] = {
		"Arrivo in una mente con la stessa facilità con cui arrivo a una ferita. Non invitarmi a entrare.",
		"I corpi li ricucio. Le menti posso spezzarle. Tieniti stretta la tua.",
		"Dietro i tuoi occhi c'è una stanzetta silenziosa. Conosco la strada.",
	},
	["cls.priest.threat.w06.003"] = {
		"Ti concedo una benedizione gratis: la possibilità di andartene.",
		"Vattene adesso e avrai le mie preghiere per una vita lunga. Resta, e avrai l'altro genere.",
	},
	["cls.priest.threat.w06.004"] = {
		"La Luce perdona. Io ci sto ancora lavorando. Non mettere alla prova con chi dei due hai a che fare.",
		"La Luce è misericordiosa. Io la servo, il che non mi rende pari a lei.",
	},
	["cls.priest.threat.w06.005"] = {
		"lascia la bacchetta nel palmo, puntata da nessuna parte in particolare, e quell'immobilità dice più di una mano alzata.",
		"batte la bacchetta sul palmo, piano e con regolarità, in attesa di una risposta.",
	},
	["cls.priest.threat.w06.006"] = {
		"Quasi tutto il mio lavoro è tenere in vita gli sciocchi. Non diventare l'eccezione.",
		"Ho una lunga lista di gente da curare. Tu non ci sei. Fa' in modo che resti così.",
	},
	["cls.priest.victory.w06.001"] = {
		"si lascia cadere sul primo tratto di terreno piano e stappa una borraccia d'acqua.",
		"si siede lì dove si trova, a gambe incrociate, e beve piano, gli occhi socchiusi.",
		"si accomoda a gambe incrociate e sorseggia, aspettando che la forza degli incantesimi torni a filtrare.",
	},
	["cls.priest.victory.w06.002"] = {
		"Quanto è profondo il pozzo, adesso? Abbastanza per il prossimo, spero.",
		"Prima di tutto, contare quel che mi resta. Poi decidere se sedermi.",
		"La prima cosa dopo ogni scontro: quanto mana è costato? Mai poco come vorrei.",
	},
	["cls.priest.victory.w06.003"] = {
		"Allora, chi sanguina? Niente eroismi, ditemelo e basta.",
		"Ferite? Mostratemele adesso, non fra tre scontri.",
		"Prima di muoverci: tutti interi? Parlate, non so leggere così bene le facce.",
	},
	["cls.priest.victory.w06.004"] = {
		"Datemi un momento per bere, o il prossimo scontro ve lo sbrigate da soli.",
		"Pausa acqua. Nessuno tocchi niente finché non ho fatto il pieno.",
		"Aspettate col prossimo. Chi cura deve bere un sorso, a meno che non vogliate fare gli eroi senza di me.",
	},
	["cls.priest.victory.w06.005"] = {
		"Ricorderò la forma di questo scontro più a lungo di quanto meriti. È il prezzo di stare attenti.",
		"Una parola per chi è caduto, una per me, e poi la strada.",
		"Qualunque cosa fosse prima di incontrarmi, era qualcosa. Lo annoto, ogni volta.",
	},
	["cls.priest.victory.w06.006"] = {
		"Brava bacchetta. Dovrei darle un nome. Qualcosa di modesto.",
		"Il grosso l'ha fatto la bacchetta. Io mi prendo il merito della mira.",
		"Niente male, per un bastoncino e una preghiera.",
	},
	["cls.priest.victory.w06.007"] = {
		"Nessuno da curare tranne me. Mi controllo come controllerei chiunque altro.",
		"Da {g:solo|sola}, il primo paziente sono io. Un'occhiata, una parola sommessa, e via.",
		"Nessun compagno di cui preoccuparmi. Strano quanto mi manchi preoccuparmi.",
	},
	["cls.priest.victory.w06.008"] = {
		"Grazie, Luce. Cercherò di meritarmi anche la prossima.",
		"La Luce ha tenuto. Di solito lo fa, quando io faccio la mia parte.",
		"Sia ringraziata la Luce. Il resto del merito può aspettare.",
	},
	["cls.priest.victory.w06.009"] = {
		"Grazie, Elune. Sei rimasta in silenzio, ma ti ho sentita vicina.",
		"Il silenzio di Elune è una specie di risposta. Me lo faccio bastare.",
	},
	["cls.priest.victory.w06.010"] = {
		"Nessun dolore, nessuna mano che trema. Almeno a questo serve questo corpo: il lavoro non lo disturba.",
		"La Luce ha fatto quel che chiedevo, e io non ho sentito niente. Va bene così. Nessuno dei due finge.",
	},
	["cls.priest.victory.w06.011"] = {
		"traccia un piccolo segno nell'aria sopra il caduto, poi si volta senza guardarsi indietro.",
		"porta due dita alla fronte e poi a terra, un breve rito compiuto di passaggio.",
		"abbassa lo sguardo sul corpo per il tempo di una sola parola.",
	},
	["cls.priest.victory.w06.012"] = {
		"È una ferita in meno che dovrò richiudere più tardi.",
		"Un nemico in meno, un paziente in meno. Mi piacciono questi conti.",
		"Bene. Chiunque avrebbe ferito dopo, adesso non avrà bisogno di me.",
	},
	["cls.priest.victory.w06.013"] = {
		"La parte scura del mestiere torna nella sua scatola. Controllo il coperchio due volte.",
		"Riponi l'ombra. Non perché sia pericolosa. Perché è comoda.",
		"L'ombra spesa, e niente che resti attaccato. Bene. Certi giorni resta.",
	},
	["cls.priest.victory.w06.014"] = {
		"Guarda quest'orlo. Ogni scontro lascia la sua firma sulla tonaca.",
		"Un'altra manica andata. I sarti saranno contenti di me.",
		"Fango, bruciature, e qualcosa che preferisco non nominare. La tonaca si prende il peggio.",
	},
	["cls.priest.victory.w06.015"] = {
		"gira le mani da una parte e dall'altra, esaminandole come se fossero di un paziente.",
		"piega le dita una alla volta, piano, finché ognuna risponde come deve.",
	},
	["cls.priest.victory.w06.016"] = {
		"Ne sono fuori, e con abbastanza avanzi per aiutare qualcuno. È una buona paga, per il lavoro.",
		"In piedi e con parole d'avanzo. La chiamerò una benedizione, senza guardare troppo da vicino.",
		"Ho chiesto aiuto, e qualcosa me l'ha dato. Non sempre so cosa. Ringrazio sempre.",
	},
	["cls.priest.victory.w06.017"] = {
		"Bel lavoro là davanti. Mi avete reso il mestiere quasi noioso.",
		"Ben fatto, tutti quanti. Ho alzato a malapena un dito. A malapena.",
		"Così mi piace: voi colpite, io guardo, e nessuno va portato in braccio.",
	},
	["cls.priest.victory.w06.018"] = {
		"Se qualcuno si è buttato dentro in anticipo, l'ho visto. L'ha visto anche il mio mana.",
		"La prossima volta aspettatemi, prima di fare gli eroi. Le mie preghiere non sono così veloci.",
	},
	["cls.priest.victory.w06.019"] = {
		"Due conti in testa: vite salvate, vite spente. Un segno in più dalla parte che non mi piace.",
		"Ricucio molto più di quanto spezzi. Me lo ripeto, e conto per esserne {g:sicuro|sicura}.",
	},
	["cls.priest.victory.w06.020"] = {
		"E poi dicono che chi cura non sa combattere. Dicono tante cose.",
		"Curare, combattere, quel che serve al momento. Stavolta servivano tutti e due.",
		"Aggiungerò il combattimento alla lista delle cose in cui i sacerdoti non dovrebbero eccellere.",
	},
	["cls.priest.victory.w06.021"] = {
		"rimette la bacchetta nella cintura con un colpetto soddisfatto.",
		"soffia sulla punta della bacchetta, poi si accorge di farlo e la ripone.",
	},
	["cls.priest.victory.w06.022"] = {
		"Combattere, sedersi, bere, camminare. Quasi tutto il calendario di un sacerdote.",
		"Adesso la parte noiosa: sedersi, aspettare il mana, fingere pazienza.",
		"Nessuno dipinge mai questo momento: un sorso d'acqua per terra, e l'attesa.",
	},
	["cls.priest.victory.w06.023"] = {
		"Che la Luce ti giudichi con più gentilezza di quanta io abbia avuto il tempo di usarne.",
		"Va' verso la Luce, se ti accoglie. Altrimenti, va' in un posto tranquillo.",
	},
	["cls.priest.victory.w06.024"] = {
		"Un'occhiata veloce a me {g:stesso|stessa}: un livido, un graffio, niente che un sussurro non sistemi.",
		"Solo graffi. Una breve preghiera e spariranno prima che abbia fatto dieci passi.",
	},
	["cls.priest.victory.w06.025"] = {
		"La mente sopra i muscoli. Funziona più spesso di quanto i muscoli vorrebbero.",
		"Poche parole, dette bene. Non serve altro, e non costa altro.",
		"Sono state le parole a farlo. Ricordatelo, la prossima volta che qualcuno chiama oziosa la preghiera.",
	},
	["cls.priest.victory.w06.026"] = {
		"Sdraiati e resta giù. È una gentilezza, qualunque cosa tu ne pensi.",
		"Ecco. Quel che ti teneva in piedi ha mollato la presa. Stavolta dormi davvero.",
		"Torna alla terra, e stavolta non lasciare che nessuno ti richiami fuori.",
	},
	["cls.priest.victory.w06.027"] = {
		"Torna nell'abisso che ti ha sputato fuori. Spero sia affollato.",
		"Una voce in meno che sussurra patti. Il mondo è più silenzioso.",
	},
	["cls.priest.victory.w06.028"] = {
		"Qualcuno aspetterà che torni a casa. Spero che non sia nessuno che incontrerò mai.",
		"Una persona, con le sue ragioni. Le avrei ascoltate, se ci fosse stato il tempo.",
	},
	["cls.priest.victory.w06.029"] = {
		"Ho pregato ed è andata bene. Cerco di non dare troppo peso all'ordine delle due cose.",
		"È stata la preghiera a vincere, o io? Ho smesso di aver bisogno di saperlo.",
	},
	["cls.priest.victory.w06.030"] = {
		"Avvicinatevi un attimo, tutti. Una parola breve sul gruppo non ha mai fatto male a nessuno.",
		"Prima di andare avanti, un momento di silenzio. Per noi, e per quel che lasciamo indietro.",
	},
	["cls.priest.victory.w06.031"] = {
		"scuote la polvere dalle maniche e sistema la tonaca sulle spalle.",
		"liscia il davanti della tonaca con entrambi i palmi, come chi riordina dopo un ospite.",
		"rimette in ordine la tonaca, poi si guarda intorno in cerca di qualcos'altro da rimettere a posto.",
	},
	["cls.priest.victory.w06.032"] = {
		"Per poco non finiva al contrario. Lascio che mi entri dentro prima di raddrizzarmi.",
		"Per poco non mi serviva un sacerdote. Ironico, visto il mestiere.",
		"Troppo vicino. La prossima volta comincio a pregare prima.",
	},
	["cls.priest.victory.w06.033"] = {
		"Be', è stato istruttivo. Non ripetiamo mai più questa lezione.",
		"Mi curo e faccio finta che sia andato tutto come previsto.",
	},
	["cls.priest.victory.w06.034"] = {
		"Fammi riprendere. Prima il mana, l'orgoglio dopo.",
		"Mi prendo un minuto. Il prossimo può aspettare il suo turno, come tutti.",
		"Sedersi, bere un sorso, lasciar schiarire la testa. La strada non scappa.",
	},
	["cls.priest.victory.w06.035"] = {
		"Qualunque cosa risponda alle mie preghiere, ha risposto in fretta. Glielo dirò dopo, quando sarà tutto tranquillo.",
		"Un ringraziamento in sospeso. Lo saldo come si deve al primo momento di quiete.",
		"Qualcosa ha ascoltato. Prima o poi lo fa sempre. Certi giorni, è tutta la mia fede.",
	},
	["cls.priest.victory.w06.036"] = {
		"La misericordia era a portata di mano. L'hai lasciata lì.",
		"Ti ho dato tutte le occasioni per andartene. Le hai spese tutte.",
		"La prossima volta, ascolta quando chi prega te lo chiede con garbo.",
	},
	["cls.priest.victory.w06.037"] = {
		"chiude gli occhi e resta immobile, lasciando che la quiete dopo lo scontro {g:gli|le} si posi addosso.",
		"mormora una sola parola di ringraziamento, a nessuno in particolare, e annuisce come se avesse avuto risposta.",
		"resta immobile un momento, il capo chino, come in ascolto di qualcosa di lontano.",
	},
	["cls.priest.buff.w08.001"] = {
		"Per una volta la tempra sulle mie ossa. La lunga giornata che mi aspetta non bada a chi di solito cura.",
		"Un po' più di resistenza, stesa su di me. Chi cura deve durare più di tutti, o non dura nessuno.",
	},
	["cls.priest.buff.w08.002"] = {
		"si tocca lo sterno e pronuncia una breve parola di protezione; per un istante la sua sagoma conserva un tenue orlo pallido.",
		"rivolge la protezione verso di sé con un piccolo gesto al petto, come chi si abbottona il mantello prima di uscire.",
	},
	["cls.priest.buff.w08.003"] = {
		"Lo scudo su di me. Non è generoso, ma un guaritore che non si può interrompere ne vale due che si lasciano fermare.",
		"Stavolta la protezione è per me. Che ci picchino sopra, mentre io mi occupo del lavoro vero.",
	},
	["cls.priest.heal.w08.001"] = {
		"Per una volta tocca a me. Mi lascio sempre per {g:ultimo|ultima}, e oggi il mio turno è arrivato presto.",
		"Guardami, ho bisogno dei miei stessi servigi. Mi presenterei il conto, ma non potrei pagarlo.",
		"Dico a tutti la stessa cosa: non farti colpire. Forse dovrei ascoltarmi.",
	},
	["cls.priest.heal.w08.002"] = {
		"Curare la mia ferita è più strano che curare quella di chiunque altro, come sentire il proprio nome in mezzo alla folla.",
		"Le mie mani conoscono a memoria le ferite degli altri. La mia la maneggiano come il pacco di uno sconosciuto.",
	},
	["cls.priest.heal.w08.003"] = {
		"Aspetta. Mi sto sistemando. Un momento.",
		"Scusate. Tappo la mia falla.",
		"Un attimo. Anche chi cura ha bisogno di cure; capita.",
	},
	["cls.priest.heal.w08.004"] = {
		"posa il palmo sulle proprie costole e mormora le parole, gli occhi sullo scontro più che sulla ferita.",
		"preme una mano sulla propria ferita e pronuncia le parole in fretta, come si rimprovera qualcuno che dovrebbe saperne di più.",
		"sfiora la ferita una volta sola, rapida e pratica, e si volta prima ancora che il bagliore svanisca.",
	},
	["cls.priest.heal.w08.005"] = {
		"Se cado io, non cura più nessuno. Quindi prima io, per una volta, e senza sensi di colpa.",
		"Un guaritore morto non guarisce nessuno. Egoista, forse. Necessario, di sicuro.",
		"Gli altri hanno bisogno che io resti in piedi. Curarmi è solo curare loro un po' in anticipo.",
	},
	["cls.priest.heal.w08.006"] = {
		"Luce, sono di nuovo io. Stessa richiesta, paziente più piccolo.",
		"Tutto il giorno chiedo alla Luce per gli altri. Quando chiedo per me quasi bisbiglio, e risponde lo stesso.",
		"Per una volta le mani che curo sono le mie. Alla Luce non sembra importare di chi siano.",
	},
	["cls.priest.heal.w08.007"] = {
		"{g:Rimesso|Rimessa} in sesto. Ti servirà di più per fermare un sacerdote.",
		"Ferita già chiusa. Avanti, riprova.",
		"Tutta quella fatica, e io l'ho disfatta con una frase.",
	},
	["cls.priest.heal.w08.008"] = {
		"Il fiato torna nel petto. Adesso posso di nuovo pronunciare le parole come si deve.",
		"Finalmente aria fino in fondo. Una preghiera ansimata è mezza preghiera persa.",
	},
	["cls.priest.heal.w08.009"] = {
		"È più facile curare uno sconosciuto. La mia ferita discute con me per tutto il tempo.",
		"Il dolore degli altri è un compito. Il mio è una conversazione, e non mi lascia mai finire una frase.",
		"Strano: sono più {g:delicato|delicata} con la ferita di chiunque che con la mia.",
	},
	["cls.priest.heal.w08.010"] = {
		"pronuncia sottovoce le parole consuete, e un debole bagliore si raccoglie sulla ferita e vi affonda.",
		"china il capo per un battito sulla propria ferita, e la guarigione attecchisce senza clamore.",
	},
	["cls.priest.heal.w08.011"] = {
		"Il mana speso per me è mana che non posso dare a nessun altro. La prossima volta starò più indietro.",
		"L'ho pagata con le mie riserve. Lezione: il posto migliore per chi cura è fuori portata.",
	},
	["cls.priest.battle.w30.foe.001"] = {
		"Più forte di me, e lo sa. Allora ogni parola dev'essere quella giusta.",
		"Mi supera in tutto ciò che conta, tranne una cosa. Mi appoggerò a quella.",
		"Troppo, per me, probabilmente. Probabilmente non vuol dire di sicuro.",
	},
	["cls.priest.battle.w30.foe.002"] = {
		"Sei un guaio più grosso del solito. Mi adatterò.",
		"Fuori dalla mia portata, allora. Le preghiere non pesano niente.",
	},
	["cls.priest.battle.w30.foe.003"] = {
		"prende le misure di un avversario ben oltre le sue forze, e comincia lo stesso, senza fiatare.",
		"si fa immobile alla vista del nemico, poi stringe la mascella e comincia.",
	},
	["cls.priest.battle.w30.foe.004"] = {
		"Sei così piccolo che quasi dovrei scusarmi prima.",
		"Ti direi di scappare, ma hai già scelto.",
		"Piccoletto, hai scelto la tonaca sbagliata da tirare.",
	},
	["cls.priest.battle.w30.foe.005"] = {
		"Non servirà molto. Spendi poco, tieni il resto per dopo.",
		"Niente di feroce. Una parola svelta, e basta.",
	},
	["cls.priest.battle.w30.foe.006"] = {
		"guarda il nemico dall'alto, quasi con pietà, e si mette all'opera.",
		"cambia appena espressione mentre il piccolo nemico avanza, come chi si toglie le briciole da una manica.",
	},
	["cls.priest.battle.w30.foe.007"] = {
		"Non è un nemico qualunque. Tutto ciò che ho imparato, adesso.",
		"Più duro del solito. Occhi aperti, e nessuna parola data per scontata.",
	},
	["cls.priest.battle.w30.foe.008"] = {
		"Ah, sei uno di quelli importanti. Devo fare un inchino, prima?",
		"Guardati, tutto gonfio e pericoloso. Ci metterò tutta la cura.",
	},
	["cls.priest.battle.w30.foe.009"] = {
		"si raddrizza davanti al nemico temibile, tonaca compresa.",
		"si raccoglie nella concentrazione lunga e attenta di chi affronta un nemico fuori dal comune.",
	},
	["cls.priest.battle.w30.foe.010"] = {
		"{target}. Mi ricorderò il nome, per il registro di dopo.",
		"Così sei tu, {target}. Sarò breve.",
	},
	["cls.priest.battle.w30.foe.011"] = {
		"{target}, dunque. Un nome vuol dire che qualcuno ha pensato valesse la pena di dargliene uno.",
		"Anche {target} ha avuto un inizio piccolo. Tienilo a mente.",
	},
	["cls.priest.battle.w30.foe.012"] = {
		"{target}, ascoltami: è l'unico avvertimento che do.",
		"Ti chiamo per nome, {target}, perché le parole sappiano dove andare.",
	},
	["cls.priest.battle.w30.foe.013"] = {
		"ripete fra sé il nome {target}, come se lo aggiungesse a un inventario.",
		"guarda {target} come si guarda una macchia su una tovaglia d'altare pulita.",
	},
	["cls.priest.battle.w30.foe.014"] = {
		"Cos'è, di preciso? Per ora non importa. Importa come si muove.",
		"Prima di tutto: quanto veloce, quanto lontano, quanto forte. Il resto può aspettare.",
	},
	["cls.priest.battle.w30.foe.015"] = {
		"Hai l'aria di un guaio. Dicono che li attiri.",
		"Qualunque cosa tu sia, stai interrompendo.",
		"Qualcosa mi dice che non ti lascerai convincere a smettere.",
	},
	["cls.priest.battle.w30.foe.016"] = {
		"squadra il nemico da capo a piedi con un'unica occhiata lenta, come un guaritore davanti a un nuovo paziente.",
		"socchiude gli occhi sul nemico e lo elenca, come si elencano i sintomi.",
	},
	["cls.priest.battle.w30.foe.017"] = {
		"Forma strana, andatura strana. Le cose ignote sono solo cose note che non ho ancora incontrato.",
		"Mai visto uno proprio così. Va bene. Tutto è stato nuovo, una volta.",
	},
	["cls.priest.battle.w30.foe.018"] = {
		"Il tuo errore è stato venire dove la mia voce arriva.",
		"Abbastanza vicino da sentirmi. Basta e avanza.",
		"A portata della mia voce. È l'unica portata che conta.",
	},
	["cls.priest.battle.w30.foe.019"] = {
		"Se c'è qualcosa in lui che si potrebbe risparmiare, vorrei saperlo. Non lo saprò, ovviamente.",
		"Qualunque cosa sia, preferirei capirla che finirla. Per la prima non c'è tempo.",
	},
	["cls.priest.battle.w30.foe.020"] = {
		"si porta due dita alla fronte, poi le punta contro il nemico come un'accusa.",
		"china il capo verso il nemico, la cortesia dovuta a qualsiasi cosa si stia per combattere.",
	},
	["cls.priest.battle.w30.foe.021"] = {
		"Avevo altri programmi. C'entrava una sedia.",
		"D'accordo. Hai la mia attenzione, che è più di quanto riescano a fare molte prediche.",
		"Non può aspettare? No? Allora togliamoci il pensiero.",
	},
	["cls.priest.battle.w30.foe.022"] = {
		"Svelto o pesante? Di rado è tutte e due. Scopri quale.",
		"Quelli svelti accorciano la distanza in un attimo, quelli pesanti colpiscono forte quando arrivano. Questo cos'è?",
	},
	["cls.priest.battle.w30.foe.023"] = {
		"Avrei preferito incontrarti al capezzale di un malato. Lì si parla meglio.",
		"Altrove saresti un paziente. Qui sei un problema.",
	},
	["cls.priest.battle.w30.foe.024"] = {
		"si mette sulla strada del nemico e lì resta, come uno stipite.",
		"tiene la posizione con l'ostinazione di chi ha resistito a discussioni lunghissime.",
	},
	["cls.priest.battle.w30.foe.025"] = {
		"Se ha un punto debole, lo nasconde bene. Nessuno nasconde tutto.",
		"Ogni nemico predilige qualcosa: un lato, un arto, un'abitudine. Tienilo d'occhio.",
		"Cerca la zoppia, il sussulto, il lato che protegge.",
	},
	["cls.priest.battle.w30.foe.026"] = {
		"Fai ancora un passo e sentirai la mia voce quando mi arrabbio.",
		"Attento alle distanze. Parlo più in fretta di quanto ti muovi.",
	},
	["cls.priest.battle.w30.foe.027"] = {
		"piega la testa da un lato, con una curiosità che non riesce a spegnere, poi pronuncia la prima parola.",
		"si ferma per il tempo di un pensiero, a leggere il nemico, e poi comincia.",
	},
	["cls.priest.battle.w30.foe.028"] = {
		"Ciò che l'ha fatto ha fatto anche me, alla fine. È questo che è difficile ricordare adesso.",
		"Anche questo l'ha fatto il mondo. Per ora, non sono d'accordo.",
	},
	["cls.priest.battle.w30.foe.029"] = {
		"Non benedico chi mi salta addosso. Regola della casa.",
		"Niente benedizione per te. Hai cominciato tu.",
		"Le benedizioni sono per chi bussa prima.",
	},
	["cls.priest.battle.w30.foe.030"] = {
		"stringe una volta le dita fredde, poi le distende e guarda il nemico in faccia.",
		"flette le dita rigide lungo i fianchi, come per scioglierle prima di un lavoro delicato.",
	},
	["cls.priest.battle.w30.foe.031"] = {
		"Non spendere niente finché non so come combatte.",
		"Trattieni la prima parola un istante. Lascia che mi mostri qualcosa.",
	},
	["cls.priest.battle.w30.foe.032"] = {
		"Ciò che servo esisteva prima di te. Ci sarà anche dopo.",
		"Rispondo a qualcosa di paziente. La stai mettendo alla prova.",
	},
	["cls.priest.battle.w30.foe.033"] = {
		"guarda il nemico come la cuoca di un tempio guarda un sacco di patate: tanto lavoro, e niente di facoltativo.",
		"esamina il nemico come uno scrivano esamina una pagina scritta male.",
	},
	["cls.priest.battle.w30.foe.034"] = {
		"Nessuno lo piangerà. O forse qualcuno sì. Non lo saprò mai.",
		"Il pensiero di chi potrebbe rimpiangerlo arriva, e lo lascio andare.",
	},
	["cls.priest.battle.w30.foe.035"] = {
		"Hai avuto tutte le occasioni per lasciarmi in pace. Le ho contate.",
		"Ero di umore perfettamente decente, sai.",
		"Ti ho lasciato lo spazio per andartene. Non l'hai preso.",
	},
	["cls.priest.battle.w30.foe.036"] = {
		"comincia a recitare con tono piatto, come chi legge un elenco di faccende.",
		"pronuncia le prime parole di un rito fatto proprio per questo, ferme e disadorne.",
	},
	["cls.priest.battle.w30.foe.037"] = {
		"Fra tutto ciò che poteva incontrare, ha incontrato me. Che sfortuna.",
		"Pessima scelta di avversario. Non la mia: la sua.",
	},
	["cls.priest.battle.w30.foe.038"] = {
		"Lo farò in fretta, se posso. È l'unica gentilezza che ho da offrire.",
		"In fretta, se ci riesco. Le fini lunghe non mi piacciono.",
	},
	["cls.priest.battle.w30.foe.039"] = {
		"tiene entrambi gli occhi sul nemico e un orecchio su tutto il resto.",
		"fa un mezzo passo di lato, tenendo il nemico davanti e niente alle spalle.",
	},
	["cls.priest.battle.w30.foe.040"] = {
		"Brutto. Ma anche i malati di rado sono al meglio, e li aiuto lo stesso.",
		"Non è la cosa più brutta che affronterò. Forse nemmeno la più puzzolente.",
	},
	["cls.priest.battle.w30.foe.041"] = {
		"Resta lì e fatti pesare.",
		"Vediamo di che pasta sei fatto. Sulla risposta ti dirò la verità.",
	},
	["cls.priest.battle.w30.foe.042"] = {
		"unisce le mani al petto, poi le apre verso il nemico mentre il potere si desta.",
		"sposta il peso in avanti e lascia andare la prima sillaba.",
	},
	["cls.priest.battle.w30.foe.043"] = {
		"Il primo istante mente sempre: sembra più grande di quel che è, o più piccolo. Aspetta il secondo.",
		"Non fidarti della prima occhiata. La paura disegna tutto di una taglia in più.",
	},
	["cls.priest.battle.w30.foe.044"] = {
		"Hai l'aria di chi non si è mai sorbito una predica.",
		"Si vede che nessun sacerdote ti ha mai sgridato. Rimedio io.",
	},
	["cls.priest.battle.w30.foe.045"] = {
		"fissa il nemico a lungo, le labbra strette, poi lascia andare l'istante.",
		"rivolge al nemico uno sguardo stanco, quasi di scusa, come chi riscuote un debito che non voleva.",
	},
	["cls.priest.battle.w30.foe.046"] = {
		"Comunque colpisca, non può far più male di certe notizie che toccano a chi porta la tonaca.",
		"Non può essere peggio che dare una brutta notizia. Niente lo è.",
	},
	["cls.priest.battle.w30.foe.047"] = {
		"Da vicino, allora. Bene. Voglio che tu senta ogni parola.",
		"Abbastanza vicino da toccarmi. Te ne pentirai.",
	},
	["cls.priest.battle.w30.foe.048"] = {
		"alza un sopracciglio, lo sguardo riservato a chi arriva tardi a una funzione.",
		"lancia al nemico un'occhiata paziente e afflitta, come se avesse sporcato di fango il pavimento del tempio.",
	},
	["cls.priest.battle.w30.foe.049"] = {
		"Guarda cosa fa quando viene colpito. Mi dirà cosa viene dopo.",
		"Il primo colpo che incassa mi insegnerà più di qualsiasi occhiata.",
	},
	["cls.priest.battle.w30.foe.050"] = {
		"Solo una delle due parti se ne andrà sulle sue gambe. Conto che sia la mia.",
		"Dopo, a qualcuno toccherà farsi curare. Spero non a me.",
	},
	["cls.priest.battle.w30.foe.051"] = {
		"Resta pure al tuo posto. Io resto al mio, e il mio ha preghiere sotto.",
		"Pianta bene i piedi. I miei lo sono già.",
	},
	["cls.priest.battle.w30.foe.052"] = {
		"È arrabbiato, o fa solo ciò per cui è fatto? La differenza non cambia mai l'istante dopo.",
		"Collera o scopo, avanza allo stesso modo.",
	},
	["cls.priest.battle.w30.foe.053"] = {
		"si ferma come la fiamma di una candela a una porta chiusa, poi si muove.",
		"resta immobile per un istante, come una candela in una stanza quieta, e poi cominciano le parole.",
	},
	["cls.priest.battle.w30.foe.054"] = {
		"Sai quanto è difficile togliere le macchie dalla stoffa?",
		"Attento alla tonaca. È l'unica pulita che ho.",
	},
	["cls.priest.battle.w30.foe.055"] = {
		"Di questo mi ricorderò, dopo. Mi ricordo di tutti, che lo voglia o no.",
		"Anche questo finirà nella lunga lista che tengo senza volerlo.",
	},
	["cls.priest.battle.w30.foe.056"] = {
		"accoglie l'avanzata del nemico senza arretrare, il mento alto, le parole che già salgono.",
		"solleva il mento verso il nemico, come a sfidarlo a provarci.",
	},
	["cls.priest.battle.w30.foe.057"] = {
		"Ascoltami bene. Lo dico una volta sola.",
		"Ascolta. La voce di chi prega arriva più lontano di quanto credi.",
	},
	["cls.priest.battle.w30.foe.058"] = {
		"Nessuno gli ha mai detto che anche i sacerdoti mordono. La lezione è gratis.",
		"Sta per imparare che una voce gentile e un bersaglio facile sono cose diverse.",
	},
	["cls.priest.battle.w30.foe.059"] = {
		"guarda dove il nemico mette il peso, mai dove guarda.",
		"fissa la parte più vicina del nemico, artiglio, lama o pugno, e non la perde di vista.",
	},
	["cls.priest.battle.w30.foe.060"] = {
		"Tutto ciò che si muove può essere abbattuto. Io ne porto i mezzi.",
		"Niente resta in piedi per sempre. Sono qui per accelerare le cose.",
	},
	["cls.priest.battle.w30.foe.061"] = {
		"Forse è solo spaventato. Le creature spaventate lottano più forte.",
		"Magari ha solo paura. Allora prudenza, e rapidità.",
	},
	["cls.priest.battle.w30.foe.062"] = {
		"all'inizio tace e guarda soltanto, imprimendosi il nemico in mente.",
		"guarda il nemico senza una parola, con lo sguardo quieto di chi sa come finiscono le cose.",
	},
	["cls.priest.battle.w30.foe.063"] = {
		"Va bene. Ma dopo non ti curo. Non dopo questo.",
		"Non aspettarti la comprensione di un guaritore. La tua parte l'hai già consumata.",
	},
	["cls.priest.battle.w30.foe.064"] = {
		"Trova dove è sottile. Ogni cosa ha un punto in cui è sottile.",
		"Ogni nemico ha una cucitura, da qualche parte. Cerca la cucitura.",
	},
	["cls.priest.battle.w30.foe.065"] = {
		"considera il nemico con la lieve smorfia di chi riceve un incarico inatteso.",
		"stringe le labbra davanti al nemico, come davanti a una visita senza appuntamento.",
	},
	["cls.priest.battle.w30.foe.066"] = {
		"Vorrei che tu fossi qualcosa che posso aiutare.",
		"Certe volte posso aiutare quelli come te. Non stavolta.",
	},
	["cls.priest.battle.w30.foe.067"] = {
		"Occhi semplici. Quel che è, non quel che potrebbe essere.",
		"Dagli un nome, almeno nella testa. Le cose rimpiccioliscono, una volta nominate.",
	},
	["cls.priest.battle.w30.foe.068"] = {
		"si mette di tre quarti rispetto al nemico, offrendogli il bersaglio più stretto possibile.",
		"si gira di taglio verso il nemico, sottile come una porta socchiusa.",
		"si sposta fuori dalla linea del nemico, la tonaca stretta addosso.",
	},
	["cls.priest.battle.w30.foe.069"] = {
		"Hai un nome? Mi piace sapere chi sto rimproverando.",
		"Le presentazioni dopo. Prima la ramanzina.",
		"Ti chiederei come ti chiami, ma non mi sembri il tipo che chiacchiera.",
	},
	["cls.priest.battle.w30.foe.070"] = {
		"Da dove viene? Domanda sbagliata. Quella giusta è dove sta andando.",
		"Lascia perdere perché è qui. Guarda cosa fa adesso.",
		"Le sue ragioni sono affar suo. La sua prossima mossa è affar mio.",
	},
	["cls.priest.battle.w30.foe.071"] = {
		"posa sul nemico uno sguardo lungo, di quelli che si riservano alle decisioni difficili, e comincia.",
		"stringe le labbra e rivolge al nemico un solo cenno, come chi accetta una commissione sgradevole.",
		"fa al nemico un lieve inchino del capo, senza alcun calore.",
	},
	["cls.priest.battle.w30.foe.072"] = {
		"Tutta questa strada per chi prega? Pessima pianificazione.",
		"Porta sbagliata, amico. Questa morde.",
		"Che sfortuna, trovare me. Non scappo, e non mi stanco presto.",
	},
	["cls.priest.battle.w30.foe.073"] = {
		"Comunque vada, l'avrò portato a termine come si deve. Qualcosa vale.",
		"Se va male, che almeno vada in modo pulito.",
		"Vinta o no, niente sciatteria. È la sciatteria che uccide i pazienti.",
	},
	["cls.priest.battle.w30.foe.074"] = {
		"sistema un cordone allentato della tonaca, poi alza gli occhi sul nemico.",
		"alza lo sguardo da quel che stava facendo, con l'aria seccata di chi viene interrotto.",
	},
	["cls.priest.battle.w30.foe.075"] = {
		"Ciò che mi risponde quando prego sta ascoltando. Anche tu.",
		"Dietro le mie parole c'è qualcosa di più vecchio di te e di me messi insieme.",
		"Per quanto possa sembrare, non combatto senza compagnia.",
	},
	["cls.priest.battle.w30.foe.076"] = {
		"Pesalo prima di spendere: è un nemico da una parola, o da venti?",
		"Una parola o venti? Se lo leggo bene, tengo qualcosa da parte.",
		"Indovina quanto durerà prima che cominci. Se sbagli, la paghi.",
	},
	["cls.priest.battle.w30.foe.077"] = {
		"parla piano al nemico, e le parole si fanno più rapide e dure una dopo l'altra.",
		"comincia con un mormorio che si affila, parola dopo parola, fino a sembrare una lama.",
		"comincia sottovoce e lascia che la voce s'indurisca alla terza parola.",
	},
	["cls.priest.battle.w30.foe.078"] = {
		"Qualunque cosa tu sia, spero che dopo ti aspetti qualcosa di meglio.",
		"Spero che il posto dove andrai sia più gentile di questo.",
	},
	["cls.priest.battle.w30.foe.079"] = {
		"Buffo. Nemmeno lui sembra colpito dalla tonaca.",
		"Nessuno resta colpito da un sacerdote a prima vista. Così la seconda è più divertente.",
	},
	["cls.priest.battle.w30.foe.080"] = {
		"va incontro al nemico senza fretta, come chi si avvicina a un leggio.",
		"avanza verso il nemico a passo regolare, senza slancio e senza riluttanza.",
	},
	["cls.priest.battle.w30.kind.001"] = {
		"Le tue ossa erano di qualcuno. Intendo restituirgliele.",
		"Chiunque tu fossi, il tuo nome non appartiene a ciò che ti tiene in piedi.",
		"Qualcuno ha pianto sulla tua tomba, un tempo. Sono qui anche per lui.",
	},
	["cls.priest.battle.w30.kind.002"] = {
		"Il sacro attecchisce sui morti come il fuoco sulla paglia secca. Bene.",
		"Fra tutto ciò che combatto, è questo che le mie parole sanno colpire meglio.",
		"Niente congetture, stavolta. Fra il sacro e i morti c'è una lite antica, e so da che parte sto.",
	},
	["cls.priest.battle.w30.kind.003"] = {
		"rivolge a quel volto vuoto un piccolo cenno, come a una sepoltura.",
		"osserva la creatura come si legge una lapide consumata, cercando un nome che il tempo ha cancellato.",
	},
	["cls.priest.battle.w30.kind.004"] = {
		"In giro un'altra volta? Qualcuno dovrebbe dirne due a chi ti tira su.",
		"Puzzi di cripta lasciata aperta. Ci penso io a chiuderla.",
		"Nessuno ti ha chiamato. Torna dove ti avevano lasciato.",
	},
	["cls.priest.battle.w30.kind.005"] = {
		"Forse un tempo era un contadino. Forse pregava, anche. Non cambia quel che faccio adesso.",
		"Forse dentro non c'è più nessuno da perdonare. Più semplice. E peggio.",
	},
	["cls.priest.battle.w30.kind.006"] = {
		"Ho una parola per ciò che non vuole restare sepolto. Ascolta bene.",
		"Senti questa, cosa morta: il sacro si ricorda di te, anche se tu non ricordi più chi eri.",
	},
	["cls.priest.battle.w30.kind.007"] = {
		"pianta i piedi e fissa quel morto con una pazienza piatta, per niente colpita.",
		"affronta il cadavere che cammina senza un filo di stupore, come una faccenda che conosce bene.",
	},
	["cls.priest.battle.w30.kind.008"] = {
		"Non muoverti. È quanto di più vicino a un funerale riceverai.",
		"Dirò le parole che nessuno ha detto su di te. Purtroppo arrivano col fuoco.",
	},
	["cls.priest.battle.w30.kind.009"] = {
		"La peste si è presa la gente di Lordaeron e ha lasciato questo. Non ho scelto io di ripulire, eppure eccomi.",
		"Un tempo era il vicino di qualcuno. Ora è un lavoro avanzato da una vecchia catastrofe.",
		"Avanzi della peste. Rimetto in ordine quel che posso.",
	},
	["cls.priest.battle.w30.kind.010"] = {
		"Chi ti ha evocato mi deve delle scuse. Nel frattempo, mi accontento di te.",
		"Sai di zolfo e di lusinghe. Non so che farmene, né dell'uno né delle altre.",
		"Con quelli come te non tratto. Tieniti l'offerta.",
	},
	["cls.priest.battle.w30.kind.011"] = {
		"Non reggere troppo il suo sguardo. Ai demoni piace il pubblico.",
		"Prima vuole spaventarmi, poi ferirmi. Se gli nego la prima cosa, la seconda diventa più difficile.",
		"Tieni la mente ben chiusa. Questi esseri cercano sempre una porta.",
	},
	["cls.priest.battle.w30.kind.012"] = {
		"parla al demone con voce piatta e ferma, come chi legge una sentenza.",
		"risponde al ghigno del demone con uno sguardo fermo e una sola parola, secca.",
		"arriccia il naso davanti al demone, come davanti a un secchio di latte andato a male.",
	},
	["cls.priest.battle.w30.kind.013"] = {
		"Tu sei fatto di livore. Io di pazienza e di qualche parola affilata. Confrontiamoci.",
		"Brucia pure a modo tuo, demone. Il mio fuoco è più pulito.",
	},
	["cls.priest.battle.w30.kind.014"] = {
		"Qualche stregone ne sentirà la mancanza. Non gli manderò le condoglianze.",
		"Nessuna pietà, per questo. Ho guardato, come guardo tutto. Non c'è niente da compatire.",
	},
	["cls.priest.battle.w30.kind.015"] = {
		"In questo mondo non ti ha mai invitato nessuno. Considerati respinto sulla soglia.",
		"Qui niente ti appartiene. Né la terra, né l'aria, né io.",
	},
	["cls.priest.battle.w30.kind.016"] = {
		"Niente di personale. Dopo ti curerei, se me lo lasciassi fare.",
		"Non sai cos'è un sacerdote, vero? Buon per te.",
		"Fra noi non c'è rancore. Solo un pessimo tempismo.",
	},
	["cls.priest.battle.w30.kind.017"] = {
		"Una bestia non ha dubbi su cui lavorare. Solo zanne o artigli, e la voglia che li muove.",
		"Non le importa in cosa credo. Stranamente riposante.",
	},
	["cls.priest.battle.w30.kind.018"] = {
		"guarda le spalle dell'animale, non il muso: è da lì che parte lo scatto.",
		"tiene la voce bassa e uguale, come con un cavallo spaventato, e non abbassa le mani.",
	},
	["cls.priest.battle.w30.kind.019"] = {
		"Ai sacerdoti chiedono di benedire il bestiame. Tu non sei bestiame, e questa non è una benedizione.",
		"Seduto. Fermo. No? Lo immaginavo.",
	},
	["cls.priest.battle.w30.kind.020"] = {
		"Affamata, messa all'angolo o solo di cattivo umore. Non saprò mai quale, e non conterà.",
		"Fa solo quel che fanno gli animali. Anch'io, a pensarci.",
	},
	["cls.priest.battle.w30.kind.021"] = {
		"Una testa che pensa. Bene: i pensieri si possono raggiungere.",
		"Quella testa la usi per pensare, oltre che per colpire. Comincio da lì.",
		"Qualsiasi cosa tu stia rimuginando, da qui la raggiungo.",
	},
	["cls.priest.battle.w30.kind.022"] = {
		"Prima le mani, poi gli occhi. Le persone annunciano cosa stanno per fare, se sai ascoltare.",
		"Spalle rigide, peso sul piede dietro. Pronto a fuggire, o a scattare.",
		"Guarda come sta in piedi. La gente dice sempre più di quanto vorrebbe.",
	},
	["cls.priest.battle.w30.kind.023"] = {
		"guarda l'aggressore con la blanda delusione di chi ha dato un buon consiglio, inascoltato.",
		"fa schioccare la lingua, come un maestro che ha già visto questo errore.",
	},
	["cls.priest.battle.w30.kind.024"] = {
		"Hai attaccato chi sa esattamente dove un corpo cede.",
		"Ho studiato ogni modo in cui una persona va in pezzi. Di solito per impedirlo.",
	},
	["cls.priest.battle.w30.kind.025"] = {
		"Qualcuno gli ha insegnato a combattere. Forse qualcuno gli ha insegnato anche a pregare.",
		"Mani come le mie, più o meno. Usate in un altro modo.",
		"Una faccia come tutte quelle che mi hanno chiesto aiuto. Difficile scordarlo, più difficile agire.",
	},
	["cls.priest.battle.w30.kind.026"] = {
		"Qualunque sia la tua paga, non basta per questo.",
		"Torna da chi ti manda e riferisci: la risposta è no.",
		"Se cerchi la mia borsa, contiene mozziconi di candela e un cucchiaio.",
	},
	["cls.priest.battle.w30.kind.027"] = {
		"regge lo sguardo dell'aggressore, come per ascoltarne il pensiero.",
		"guarda oltre il pugno alzato, fino al volto, e lo scruta come si scruta una pagina.",
	},
	["cls.priest.battle.w30.kind.028"] = {
		"Nessuna mente da raggiungere, o nessuna fatta come la mia. Allora punto dritto a ciò che la tiene insieme.",
		"Pietra, acqua, fiamma o aria: niente risponde. Parole più semplici, allora.",
	},
	["cls.priest.battle.w30.kind.029"] = {
		"Non so a cosa preghi tu. Probabilmente a te stesso.",
		"Nessuno mi ha mai insegnato un rito per le macerie che camminano. Me lo invento.",
	},
	["cls.priest.battle.w30.kind.030"] = {
		"socchiude gli occhi sulla forma inquieta, cercando il nodo che la tiene intera.",
		"arretra di mezzo passo fuori dalla portata dell'elementale e comincia a parlare, basso e svelto.",
	},
	["cls.priest.battle.w30.kind.031"] = {
		"Più vecchio di ogni tempio e di ogni preghiera. Si disfa lo stesso.",
		"La materia grezza del mondo, alzata a litigare con me. Le chiederò di posarsi.",
	},
	["cls.priest.battle.w30.kind.032"] = {
		"Brucia, gela, schiaccia, fa' quel che vuoi. Io continuerò a parlare.",
		"Tutta forza e nessun dubbio. So dove spingere, su una cosa così.",
	},
	["cls.priest.battle.w30.kind.033"] = {
		"Dovrò alzare la voce. Sei parecchio in alto.",
		"Da quaggiù sei soprattutto ginocchia. Vada per le ginocchia.",
		"Grosso. Va bene. Le cose grosse cadono con fracasso.",
	},
	["cls.priest.battle.w30.kind.034"] = {
		"La stazza non è forza d'animo. Sembra solo, stando così vicino.",
		"Potrebbe calpestarmi senza accorgersene. Farò in modo che se ne accorga.",
	},
	["cls.priest.battle.w30.kind.035"] = {
		"piega la testa all'indietro per guardare il gigante negli occhi, e non arretra.",
		"si pianta davanti al gigante con l'ostinazione di un chiodo in una trave.",
	},
	["cls.priest.battle.w30.kind.036"] = {
		"Squame o no, questa la sentirai.",
		"Pelle dura. Alle parole la pelle non importa.",
		"Sangue di drago o no, piegherai davanti a una parola.",
	},
	["cls.priest.battle.w30.kind.037"] = {
		"La stirpe draconica ricorda cose più antiche di ogni mio voto. Non le basterà.",
		"Occhi furbi. Questo pensa. Bene: ciò che pensa si può scuotere.",
	},
	["cls.priest.battle.w30.kind.038"] = {
		"regge lo sguardo della creatura draconica senza battere ciglio e pronuncia la prima parola.",
		"alza una mano davanti allo sguardo della creatura, come chi rifiuta un pedaggio.",
	},
	["cls.priest.battle.w30.kind.039"] = {
		"Nessuna mente da spaventare, nessuna paura su cui lavorare. Solo ingranaggi e cattive intenzioni.",
		"Una macchina non si spaventa. E non fa nemmeno pena, il che aiuta.",
		"Gli ingranaggi non sussultano. Allora non aspetterò che lo facciano.",
	},
	["cls.priest.battle.w30.kind.040"] = {
		"Pregherei per te, ma dovrei sapere a quale inventore rivolgermi.",
		"Non esiste una benedizione per oliare i cardini. Ho controllato.",
	},
	["cls.priest.battle.w30.kind.041"] = {
		"osserva il congegno sferragliante con la pazienza di chi sta per smontare una serratura testarda.",
		"guarda la macchina impassibile, come un carro che non vuole partire.",
	},
	["cls.priest.battle.w30.kind.042"] = {
		"Lì dentro non c'è niente da raggiungere. Resta il lavoro semplice: splendore sacro sul metallo finché una giuntura cede.",
		"Le parole per la mente, qui, sono sprecate. Tienile per chi ne ha una.",
	},
	["cls.priest.battle.w30.mercy.001"] = {
		"Mollalo e vattene. Dico sul serio. Non ti seguirò.",
		"Posalo, e nessuno saprà mai che l'hai alzato.",
	},
	["cls.priest.battle.w30.mercy.002"] = {
		"Ho offerto. Continuerò a offrire fino all'ultima parola. È la sola cosa che non smetterò di fare.",
		"L'offerta resta aperta per tutto lo scontro. Quasi nessuno si accorge che c'era.",
	},
	["cls.priest.battle.w30.mercy.003"] = {
		"tende una mano vuota, il palmo in su: un'offerta che il nemico non raccoglie.",
		"porge una mano, palmo in alto e vuota, e attende un istante una risposta che non arriva.",
	},
	["cls.priest.battle.w30.mercy.004"] = {
		"Se capissi le parole, ti direi di andartene. Non le capisci, quindi te lo dirà il primo colpo, piano.",
		"Non sa sentire la pietà in una voce. La metterò nel primo colpo: leggero, un avvertimento.",
		"Le parole non le capisci. Il primo colpo sarà gentile.",
	},
	["cls.priest.battle.w30.mercy.005"] = {
		"Sciò. Vai. Nessuno deve farsi male per questo pezzo di terra.",
		"Via di qui. Non ne vale la pena, né per te né per me.",
	},
	["cls.priest.battle.w30.mercy.006"] = {
		"La pietà offerta e rifiutata conta lo stesso. Tengo un conto che conosco solo io.",
		"Rifiutata. Di solito lo è. La offrirò anche al prossimo.",
	},
	["cls.priest.battle.w30.mercy.007"] = {
		"Ultima occasione, e dico «ultima» con gentilezza.",
		"Questo è l'ultimo momento che non ti costa niente.",
	},
	["cls.priest.battle.w30.mercy.008"] = {
		"Non ha voluto la pietà. Va bene. Non avrà nemmeno la mia calma.",
		"Pietà rifiutata. Non per questo gli cedo i nervi.",
	},
	["cls.priest.battle.w30.mercy.009"] = {
		"Chi ti ha mandato non è qui. Potresti tornare e dire che mi hai perso di vista.",
		"Di' che di me non c'era traccia. Confermerò la storia.",
	},
	["cls.priest.battle.w30.mercy.010"] = {
		"Tengo da parte le parole più gentili. Se si volta anche solo un istante, sono sue.",
		"Se esita, esito anch'io. È il patto che faccio con ogni scontro.",
	},
	["cls.priest.battle.w30.mercy.011"] = {
		"aspetta il tempo di una parola che il nemico ci ripensi, e il nemico non ci ripensa.",
		"concede al nemico un attimo per ripensarci, e lo vede andare sprecato.",
	},
	["cls.priest.battle.w30.mercy.012"] = {
		"Ti offro pietà. È pietà di ottima qualità. Quasi nuova.",
		"Pietà a buon mercato. Nessuno la vuole? Che spreco.",
	},
	["cls.priest.battle.w30.mercy.013"] = {
		"Qualcuno ti ha cresciuto. Qualcuno se lo chiederà. Non posso farci niente.",
		"Avrai una casa, chissà dove. Mi dispiace per chi ti aspetta.",
	},
	["cls.priest.battle.w30.mercy.014"] = {
		"Ho cercato un po' di pietà da offrirti. Era esaurita.",
		"Nessuna offerta per te. Con certe cose non si tratta.",
	},
	["cls.priest.battle.w30.mercy.015"] = {
		"Rapido, se ci riesco. È l'unica pietà che resta quando si comincia.",
		"Se non posso risparmiarlo, posso risparmiargli uno scontro lungo.",
	},
	["cls.priest.battle.w30.mercy.016"] = {
		"dice, con molta dolcezza, «Puoi ancora andartene», e alza una mano quando non cambia nulla.",
		"offre ad alta voce al nemico una via d'uscita tranquilla, e non riceve risposta.",
	},
	["cls.priest.battle.w30.mercy.017"] = {
		"La pietà è facile prima e nei racconti. Nel primo secondo è un muscolo, ed è stanco.",
		"Nei libri la pietà costa poco. Qui costa un attimo che forse non ho.",
	},
	["cls.priest.battle.w30.mercy.018"] = {
		"Accetto la tua resa in qualsiasi momento. Gridala. Ti ascolto.",
		"Arrenditi quando vuoi. Le orecchie le tengo aperte tutto il tempo.",
	},
	["cls.priest.battle.w30.mercy.019"] = {
		"Non la accettano mai. Continuo a offrirla, soprattutto per restare il tipo di persona che lo fa.",
		"L'offerta è tanto per me quanto per il nemico. Mi serve aver chiesto, almeno.",
	},
	["cls.priest.battle.w30.mercy.020"] = {
		"Sei in svantaggio e lo sappiamo entrambi. Vattene, e farò finta che non sia mai cominciata.",
		"Torna a casa. Davvero. Non vale la pena, per te.",
	},
	["cls.priest.battle.w30.mercy.021"] = {
		"Contro qualcosa di così forte non c'è spazio per la pietà. Sarebbe solo paura con una veste più bella.",
		"Quel che ora chiamerei pietà sarebbe esitazione. Non posso permettermela, non contro questo.",
		"Qui la pietà sarebbe solo paura travestita.",
	},
	["cls.priest.battle.w30.mercy.022"] = {
		"abbassa la mano di un dito, offrendo al nemico l'occasione di abbassare la sua, e la rialza quando nessuno la coglie.",
		"fa un piccolo gesto verso il basso, un invito a deporre le armi, e in risposta riceve una carica.",
		"abbassa un poco la mano, invitando il nemico a fare lo stesso.",
	},
	["cls.priest.battle.w30.mercy.023"] = {
		"I maestri dicono di offrire prima la pace. Non dicono quanto in fretta.",
		"Prima offri la pace, insegna il tempio. L'ho fatto. È stata un'offerta molto rapida.",
	},
	["cls.priest.battle.w30.mercy.024"] = {
		"Preferirei fasciarti che seppellirti. Dammi una mano.",
		"Preferirei di gran lunga rimetterti a posto un braccio. Me lo stai rendendo difficile.",
	},
	["cls.priest.battle.w30.mercy.025"] = {
		"Non comincio mai col peggio che ho. Deve restargli qualcosa da cui tornare indietro.",
		"Comincia mite. Lasciagli un motivo per fermarsi.",
		"Il primo colpo è sempre il più gentile. Spazio per ritirarsi, per tutti e due.",
	},
	["cls.priest.battle.w30.mercy.026"] = {
		"Vuoi davvero farlo? Non lo chiedo per fare scena. Voglio saperlo.",
		"Te lo chiedo un'ultima volta, e sul serio: è proprio questo che vuoi?",
	},
	["cls.priest.battle.w30.mercy.027"] = {
		"All'inizio di ogni scontro la pietà ha una clessidra corta. È quasi vuota.",
		"C'è una finestra in cui risparmiarlo è ancora possibile. La sento chiudersi.",
	},
	["cls.priest.battle.w30.nerve.001"] = {
		"Sciogli la mascella. Tra i denti serrati le parole escono storte.",
		"Denti separati, lingua sciolta. Una preghiera detta a mascella stretta diventa un ringhio.",
		"Per cominciare, la mascella. Il resto di me le va dietro.",
	},
	["cls.priest.battle.w30.nerve.002"] = {
		"apre a uno a uno le dita del pugno, con calma voluta, prima di alzare la mano.",
		"scioglie un pugno che si era chiuso da solo e stende il palmo nell'aria.",
		"si accorge del proprio pugno serrato, e lo scioglie con pazienza.",
	},
	["cls.priest.battle.w30.nerve.003"] = {
		"Parlagli come a un bambino con la febbre: piano, lento, come se niente potesse sorprendermi.",
		"Voce da capezzale. Bassa, piana. Funziona coi malati spaventati; può funzionare con me.",
		"La voce del capezzale, anche dentro la mia testa.",
	},
	["cls.priest.battle.w30.nerve.004"] = {
		"Dentro di me regna una serenità perfetta. Anche la faccia è serena: lo nasconde e basta.",
		"Non far caso all'espressione. È compostezza. Ci vuole esercizio.",
	},
	["cls.priest.battle.w30.nerve.005"] = {
		"Tre cose che so nominare: la terra sotto di me, il peso nella mano, la prima parola. Bene. Comincia.",
		"Nomina ciò che è vero. Piedi. Mano. Prima parola. Poi dilla.",
	},
	["cls.priest.battle.w30.nerve.006"] = {
		"lascia ricadere le spalle, che erano salite quasi fino alle orecchie.",
		"abbassa di proposito le spalle irrigidite.",
	},
	["cls.priest.battle.w30.nerve.007"] = {
		"La calma non è un sentimento. È una decisione da rifare ogni pochi secondi.",
		"Nessuno nasce calmo. L'ho scelta una volta e continuo a sceglierla.",
		"Calma, decisa. Ridecisa. Decisa per la terza volta.",
	},
	["cls.priest.battle.w30.nerve.008"] = {
		"Piano, adesso. Qui niente ha bisogno di urla.",
		"Non serve alzare la voce. Né la mia né la tua.",
	},
	["cls.priest.battle.w30.nerve.009"] = {
		"La prima parola deve uscire dal fondo della voce, non dalla cima. In cima ci abita la paura.",
		"Tono basso. La paura canta acuto; non le faccio il coro.",
	},
	["cls.priest.battle.w30.nerve.010"] = {
		"liscia una volta il davanti della veste, come chi si presenta a una porta, e si volta verso il nemico.",
		"si aggiusta la veste con uno strattone, con la compostezza di un ospite in arrivo, e affronta la minaccia.",
		"raddrizza la veste con un gesto e si volta verso il nemico.",
	},
	["cls.priest.battle.w30.nerve.011"] = {
		"Le ginocchia vogliono bloccarsi. Le ginocchia bloccate cedono. Piegale un po' e dai alla paura un posto dove andare.",
		"Ginocchia morbide. La paura irrigidisce prima le gambe; non gliele lascio.",
	},
	["cls.priest.battle.w30.nerve.012"] = {
		"Eccola, la vocina che vorrebbe essere altrove. Ti sento. Siediti.",
		"La parte di me che vuole andarsene ha parlato. Preso nota. Respinta.",
		"Dal fondo dell'aula, la paura alza la mano. Più tardi.",
	},
	["cls.priest.battle.w30.nerve.013"] = {
		"Se la voce mi trema, è un accento. Ignoralo.",
		"Il tremito che senti è di natura puramente teologica.",
	},
	["cls.priest.battle.w30.nerve.014"] = {
		"fa mezzo passo indietro prima di potersi fermare, poi pianta il piede e si riprende quel mezzo passo.",
		"trasale, un sussulto piccolo e onesto, e poi tiene il terreno che il sussulto voleva cedere.",
		"cede mezzo passo, poi se lo riprende.",
	},
	["cls.priest.battle.w30.nerve.015"] = {
		"Ho paura. Bene. Chi ha paura tiene le distanze, e a distanza io servo.",
		"La paura mi vuole tre passi indietro. Per una volta paura e buon senso vanno d'accordo.",
	},
	["cls.priest.battle.w30.nerve.016"] = {
		"Quando ho paura parlo troppo. Allora una parola sola. Una buona.",
		"Con la paura divento loquace. Risparmia le chiacchiere; spendi l'unica parola che conta.",
	},
	["cls.priest.battle.w30.nerve.017"] = {
		"si fa immobile, dell'immobilità di chi decide di non scappare.",
		"resta {g:fermo|ferma} sul posto, con tutta la fuga trattenuta dentro.",
	},
	["cls.priest.battle.w30.nerve.018"] = {
		"Il cuore tira come la corda di una campana. Lascialo fare. Non è lui a dire le parole.",
		"Il petto fa un gran rumore. La voce, più rumore ancora.",
	},
	["cls.priest.battle.w30.nerve.019"] = {
		"Non mi è rimasto niente che possa correre o accelerare. Eppure la vecchia paura trova un varco.",
		"Morto e spaventato lo stesso. La paura, pare, è sopravvissuta a tutto il resto.",
	},
	["cls.priest.battle.w30.nerve.020"] = {
		"Non sto indietreggiando. Cerco un'angolazione migliore.",
		"Questa non è una ritirata. È la distanza preferita da chi cura.",
		"Due passi indietro sono un punto di partenza rispettabilissimo.",
	},
	["cls.priest.battle.w30.nerve.021"] = {
		"Concediti un sussulto. Spendilo ora, all'inizio, e dopo non ne resteranno.",
		"Prima il sussulto, così è fatta. Il resto dello scontro ne è libero.",
	},
	["cls.priest.battle.w30.nerve.022"] = {
		"stringe le labbra in una linea sottile e le tiene così finché la prima parola non è pronta.",
		"serra la bocca in una linea dritta, trattenendo tutto tranne la prima parola.",
		"chiude le labbra in una linea piatta e paziente.",
	},
	["cls.priest.battle.w30.nerve.023"] = {
		"Ho aspettato che cambiasse idea. Non l'ha fatto. Allora la cambio io.",
		"Gli ho concesso un attimo. L'ha usato per avvicinarsi. Questo decide tutto.",
	},
	["cls.priest.battle.w30.nerve.024"] = {
		"trattiene la mano alzata un istante più del prudente, poi lascia andare la parola.",
		"esita con la parola a metà, e poi, piano, la completa.",
	},
	["cls.priest.battle.w30.nerve.025"] = {
		"Tra il primo passo che fa e il secondo smetto di essere chi cura. Odio quanto sia breve quella distanza.",
		"Un passo, e curo. Il passo dopo, no. Il confine è più stretto di quanto ti dicano.",
		"Prima curo, poi no. Un passo di distanza.",
	},
	["cls.priest.battle.w30.nerve.026"] = {
		"Non lo volevo. Hai fatto in modo che lo faccia comunque per bene.",
		"Non l'ho scelto io. La mira, però, è tutta mia.",
	},
	["cls.priest.battle.w30.nerve.027"] = {
		"La riluttanza non se ne va. Si fa da parte e guarda, come sempre.",
		"Controvoglia, e lo faccio lo stesso. Il coraggio, per me, ha quasi sempre avuto questa faccia.",
	},
	["cls.priest.battle.w30.nerve.028"] = {
		"chiude gli occhi per il tempo di una parola, li riapre, e dal viso è sparita ogni esitazione.",
		"batte le palpebre, piano, e negli occhi riaperti la dolcezza è riposta.",
	},
	["cls.priest.battle.w30.nerve.029"] = {
		"Strano come i più miti di un tempio abbiano spesso la mira più ferma. Nessuno chiede mai perché.",
		"Gli accoliti più docili tirano i colpi più freddi. Un tempo me ne stupivo.",
	},
	["cls.priest.battle.w30.nerve.030"] = {
		"Una volta prendevo l'esitazione per debolezza. Ora penso che sia l'ultima cosa onesta prima dello scontro.",
		"Quella pausa prima della prima parola non è debolezza. È lì che la coscienza dice la sua.",
		"Lascia che la pausa ci sia. È breve, ed è il meglio di me.",
	},
	["cls.priest.battle.w30.nerve.031"] = {
		"Dopo lo odierò. Adesso lo faccio bene e basta.",
		"Il rimpianto aspetti il suo turno. Prima il lavoro fatto bene.",
	},
	["cls.priest.battle.w30.nerve.032"] = {
		"Qualcosa in me si raddrizza quando comincia lo scontro. È la parte per cui prego di più.",
		"Eccola che si sveglia. Impaziente. Le darò quanto serve e non una briciola di più.",
		"La metà silenziosa di me non dorme mai durante uno scontro.",
	},
	["cls.priest.battle.w30.nerve.033"] = {
		"Non è la mia paura a preoccuparmi. È quanto poca ne senta la metà più scura.",
		"La metà scura non ha paura di niente. È proprio questo che mi spaventa.",
	},
	["cls.priest.battle.w30.nerve.034"] = {
		"per un istante ha l'aria un po' troppo compiaciuta di chi vede arrivare il nemico, poi si ricompone.",
		"ha, per un momento, un'espressione in cui non c'è niente di gentile.",
	},
	["cls.priest.battle.w30.nerve.035"] = {
		"Attenzione. Le arti dell'ombra hanno più fame nei primi secondi, prima che si decida qualcosa.",
		"Le parole più scure si accalcano in prima fila. Che facciano la coda.",
	},
	["cls.priest.battle.w30.nerve.036"] = {
		"Ti avverto: nella mia testa la pazienza ce l'ho io. L'altra metà no.",
		"Qui dentro siamo in due, e hai svegliato la metà maleducata.",
	},
	["cls.priest.battle.w30.nerve.037"] = {
		"Mi piace, usarla. Ho imparato a dirmelo chiaro, così non mi coglie di sorpresa.",
		"Lo ammetto qui, dove nessuno sente: una parte di me ci prova gusto.",
	},
	["cls.priest.battle.w30.nerve.038"] = {
		"lascia scivolare negli occhi qualcosa di più freddo, come una porta che si chiude su una stanza calda.",
		"mostra per un attimo uno sguardo freddo che nessun capezzale ha visto.",
	},
	["cls.priest.battle.w30.nerve.039"] = {
		"Un colpo fatto solo di volontà. L'ho sferrato spesso, e mi turba ancora quanto poco pesi.",
		"Colpire con la mente non si sente affatto. È questo che mi turba.",
	},
	["cls.priest.battle.w30.nerve.040"] = {
		"C'è una benda da arrotolare e un bollitore da sorvegliare, chissà dove. Darei molto per essere lì.",
		"Potrei star separando erbe. Potrei arrotolare bende. E invece, questo.",
	},
	["cls.priest.battle.w30.nerve.041"] = {
		"Avevo in programma una bella giornata tranquilla di schegge e mal di gola.",
		"Doveva essere una giornata di mal di testa e dita pestate. Altrui.",
	},
	["cls.priest.battle.w30.nerve.042"] = {
		"Queste mani hanno imparato prima a rimettere a posto le ossa. Tutto il resto è una seconda lingua.",
		"Curare è la mia lingua madre. Combattere lo parlo male, e solo se tocca.",
	},
	["cls.priest.battle.w30.nerve.043"] = {
		"muove le labbra su poche parole, consumate dall'uso, che nessun altro deve sentire.",
		"pronuncia una breve parola privata rivolta a nessuno, come chi tocca ferro.",
		"mormora poche parole consunte, per nessun altro.",
	},
	["cls.priest.battle.w30.nerve.044"] = {
		"Non chiedo la vittoria. Solo questo: che non mi piaccia.",
		"Una richiesta piccola, detta sottovoce: che non ci prenda gusto.",
	},
	["cls.priest.battle.w30.nerve.045"] = {
		"Chiunque ascolti: la mira, per favore. Al coraggio penso io.",
		"A ciò che mi risponde: prestami la mira. Il sangue freddo lo trovo da me.",
	},
	["cls.priest.battle.w30.nerve.046"] = {
		"Stammi accanto adesso. Litigheremo dopo.",
		"Resta vicino, qualunque cosa tu sia. La nostra discussione può aspettare la fine.",
	},
	["cls.priest.battle.w30.nerve.047"] = {
		"Nessuna grande preghiera, non c'è spazio. Solo la parola di sempre, ripetuta ancora una volta.",
		"La preghiera corta, quella che sta tra un passo e l'altro.",
		"C'è una preghiera abbastanza breve da dire mentre schivi. Quelle lunghe non sono fatte per gli scontri.",
	},
	["cls.priest.battle.w30.nerve.048"] = {
		"si porta due dita alle labbra, poi alla fronte: un piccolo gesto privato prima della prima parola.",
		"preme un attimo il pollice in mezzo alla fronte, come per fissare un pensiero.",
		"si sfiora le labbra, poi la fronte, e lascia ricadere la mano.",
	},
	["cls.priest.battle.w30.nerve.049"] = {
		"Ogni parola che dico in battaglia è mezza preghiera, che lo voglia o no. Che questa lo sia davvero.",
		"In uno scontro le mie parole suonano sempre come preghiere. Che questa lo sia per davvero.",
		"Ogni parola è mezza preghiera. Che questa sia intera.",
	},
	["cls.priest.battle.w30.nerve.050"] = {
		"sfiora il cordone annodato in vita, una vecchia abitudine, e lo lascia andare.",
		"passa il pollice sul nodo del cordone, un'abitudine più vecchia del coraggio.",
		"trova con due dita il nodo del cordone della veste, lo stringe, lo lascia.",
	},
	["cls.priest.battle.w30.nerve.051"] = {
		"Ho fatto compagnia a gente peggiore. Certo, quasi tutta con la febbre.",
		"Non sei la cosa più sgradevole che vedrò questa settimana. Quell'onore spetta a una febbre.",
	},
	["cls.priest.battle.w30.nerve.052"] = {
		"Ho inciso ascessi più spaventosi di te.",
		"Brutto, ma ne ho drenati di peggiori.",
	},
	["cls.priest.battle.w30.nerve.053"] = {
		"I miei modi da capezzale funzionano solo con chi sta a letto. Tu sei in piedi.",
		"Il mio tocco è famoso per la delicatezza. Tu farai eccezione.",
	},
	["cls.priest.battle.w30.nerve.054"] = {
		"Ho ricopiato a mano libri interi. Posso venire a capo anche di te.",
		"Ho resistito a omelie di quattro ore. Posso resistere a te.",
		"In confronto a un'omelia lunga, sei una passeggiata.",
	},
	["cls.priest.battle.w30.nerve.055"] = {
		"Non muoverti. Dicono che faccia meno male. Dicono tante cose.",
		"Brucerà. E non poco. Te lo dico per onestà.",
	},
	["cls.priest.battle.w30.nerve.056"] = {
		"Mi presenterei, ma non te lo ricorderesti.",
		"Molto piacere. Breve, immagino.",
	},
	["cls.priest.battle.w30.nerve.057"] = {
		"Hai scelto la persona tranquilla. Quelle tranquille hanno la memoria lunga.",
		"Parlo poco. Chi parla poco tiene conti molto precisi.",
	},
	["cls.priest.battle.w30.nerve.058"] = {
		"{target}. Mi ricorderò il nome. Qualcuno dovrà pur farlo.",
		"{target}, giusto? Me lo annoto. Per il registro.",
	},
	["cls.priest.battle.w30.nerve.059"] = {
		"Ah, {target}. Ho sentito parlare di te. Niente di gentile.",
		"Allora sei tu, {target}. Speravo in qualcuno di più ragionevole.",
	},
	["cls.priest.battle.w30.nerve.060"] = {
		"Dicono che ho una presenza rassicurante. Vediamo se funziona con te.",
		"Di solito vicino a me la gente si rilassa. Con te, a quanto pare, no.",
	},
	["cls.priest.battle.w30.nerve.061"] = {
		"Cercavo un momento di quiete. Hai un tempismo pessimo.",
		"Addio momento di pace. Grazie tante.",
	},
	["cls.priest.battle.w30.nerve.062"] = {
		"Cerchiamo di essere civili. O almeno rapidi.",
		"Prima le buone maniere. Poi la parte spiacevole.",
	},
	["cls.priest.battle.w30.nerve.063"] = {
		"Dammi un attimo per ricompormi. Era quello, l'attimo. Grazie.",
		"Un momento, cerco il mio contegno. Ah. Eccolo.",
		"Contegno ritrovato. Procediamo.",
	},
	["cls.priest.battle.w30.nerve.064"] = {
		"ha l'aria di chi riceve un'altra faccenda in fondo a una lista lunga.",
		"guarda il nemico come si guarda un tetto che perde: una seccatura, ma ci si penserà.",
	},
	["cls.priest.battle.w30.nerve.065"] = {
		"Guardami. Il mio è l'ultimo volto gentile che vedrai, quindi guarda bene.",
		"Il mio è il viso più gentile nei dintorni. Ricordatelo, dopo.",
	},
	["cls.priest.battle.w30.nerve.066"] = {
		"Non gli darò la soddisfazione di vedermi correre.",
		"Qualunque cosa succeda, nessuno mi vedrà arrancare.",
	},
	["cls.priest.battle.w30.nerve.067"] = {
		"Vanità, lo so, ma vorrei uscirne senza una macchia sulla veste.",
		"Un desiderio piccolo e indegno: che l'orlo resti pulito.",
	},
	["cls.priest.battle.w30.nerve.068"] = {
		"In ginocchio ci sto per molte cose. Non per te.",
		"Le ginocchia le piego per pregare. Per te, no.",
	},
	["cls.priest.battle.w30.nerve.069"] = {
		"L'orgoglio è un difetto, dicono i maestri. È anche ciò che ora mi tiene alto il mento. Me ne scuserò poi.",
		"I maestri mettono in guardia dall'orgoglio. Nessuno di loro era qui.",
	},
	["cls.priest.battle.w30.nerve.070"] = {
		"alza il mento di un soffio, il gesto di chi rifiuta di farsi mettere fretta.",
		"solleva il mento: un piccolo, ostinato frammento di dignità.",
	},
	["cls.priest.battle.w30.nerve.071"] = {
		"Mi dicono che sono troppo gentile per questo. Mettiamolo alla prova.",
		"Troppo mite per combattere, dicevano al tempio. Vogliamo scoprirlo?",
	},
	["cls.priest.battle.w30.nerve.072"] = {
		"Io non scappo. Ho visto troppa gente aver bisogno di qualcuno che restasse.",
		"Scappare non fa per me. C'è sempre chi ha bisogno di chi resta.",
	},
	["cls.priest.battle.w30.nerve.073"] = {
		"Hai svegliato qualcuno che voleva solo essere lasciato in pace. È stato quello l'errore.",
		"Volevo solo pace. Avrai il contrario, per intero.",
	},
	["cls.priest.battle.w30.nerve.074"] = {
		"Ho mantenuto la calma accanto a letti peggiori di questo.",
		"Ho conservato il sangue freddo durante amputazioni. Tu non sei un'amputazione.",
	},
	["cls.priest.battle.w30.nerve.075"] = {
		"Conta fino a tre prima della prima parola. Non per fortuna. Per sentire se la voce è mia.",
		"Uno. Due. E al tre la parola, con la mia voce e nessun'altra.",
	},
	["cls.priest.battle.w30.nerve.076"] = {
		"flette due volte le dita intirizzite e solo allora alza la mano.",
		"apre e chiude le dita senza fretta, come per scaldarle prima di un lavoro delicato.",
	},
	["cls.priest.battle.w30.nerve.077"] = {
		"Guarda dove sposta il peso, non la faccia. Il peso dice dove va. La faccia dice solo cosa provare.",
		"Occhio all'appoggio, non al muso. Il muso è per la paura; l'appoggio per i piani.",
		"I piedi dicono il vero. Le facce mentono.",
	},
	["cls.priest.battle.w30.nerve.078"] = {
		"Se le ginocchia cedono, almeno questa veste è abituata al pavimento: ha passato metà della vita in ginocchio.",
		"Questa veste si è inginocchiata molto più di quanto abbia combattuto. Imparerà.",
		"Metà della vita in ginocchio. Questa veste se la caverà.",
	},
	["cls.priest.battle.w30.nerve.079"] = {
		"Sale la rabbia. Usa il calore per le parole, tienilo fuori dalla mira.",
		"Rabbia. Va bene. È combustibile per la voce e sabbia nelle mani.",
	},
	["cls.priest.battle.w30.nerve.080"] = {
		"Non fissarlo. Fissa lo spazio tra noi. È l'unica parte che dipende da me.",
		"Non il nemico. La distanza. Bada alla distanza e il resto viene da sé.",
	},
	["cls.priest.battle.w30.nerve.081"] = {
		"Se va male, si sappia almeno che non ho perso le buone maniere.",
		"Comunque vada, che si dica che non ho strillato.",
	},
	["cls.priest.battle.w30.nerve.082"] = {
		"Non è odio. Non c'è spazio per l'odio e per una testa lucida insieme.",
		"Niente odio. L'odio rende le parole sciatte.",
	},
	["cls.priest.battle.w30.nerve.083"] = {
		"La paura ha diritto di voto. Non a quello decisivo.",
		"La paura parla. Io ascolto. Poi faccio come mi pare.",
	},
	["cls.priest.battle.w30.nerve.084"] = {
		"La stessa immobilità di quando mi inginocchio, solo in piedi. Questa parte la so fare.",
		"È come stare in ginocchio, ma sui piedi. Quell'immobilità la conosco bene.",
	},
	["cls.priest.battle.w30.nerve.085"] = {
		"Calma presa in prestito: quella che portavano gli anziani del tempio. Mi sta abbastanza bene.",
		"Indosso la calma di qualcun altro. Era degli anziani del tempio, e mi va ancora.",
	},
	["cls.priest.battle.w30.nerve.086"] = {
		"Gli anziani del ministero dicono che una mente calma taglia più netto. Mi accontento di non perderla.",
		"Una mente calma taglia netto, dicono gli anziani. La mia almeno è intera.",
	},
	["cls.priest.battle.w30.nerve.087"] = {
		"fa silenzio dentro di sé, la quiete di una stanza al lume di candela, nel mezzo di tutto.",
		"si raccoglie in una quiete da stanza di malati, non da scontro.",
	},
	["cls.priest.battle.w30.nerve.088"] = {
		"entra nello scontro col passo tranquillo di chi percorre una navata.",
		"avanza a passo misurato, come chi conta la lunghezza di una lunga sala.",
	},
	["cls.priest.battle.w30.nerve.089"] = {
		"Sapere che con un grido solo posso disperdere le menti tiene ferma la mia. Una porta di riserva nel muro.",
		"Tengo da parte un grido che manda i nemici in fuga, ciechi di panico. Solo saperlo mi calma.",
		"Un mio grido disperde le menti. Saperlo tiene ferma la mia.",
	},
	["cls.priest.battle.w30.nerve.090"] = {
		"Sono ancora alle prime armi. Una parola la so a memoria: comincia da quella.",
		"Poco addestramento, e le ginocchia lo dicono. La voce, però, sa la lezione.",
	},
	["cls.priest.battle.w30.nerve.091"] = {
		"Anni di questo, e il primo secondo resta il peggiore. Ho smesso di aspettarmi che migliori.",
		"Il lungo servizio insegna molte cose. Non ad amare il primo istante.",
	},
	["cls.priest.battle.w30.nerve.092"] = {
		"Nessuno si agiti. Quello è compito mio, e scelgo di non farlo.",
		"Mi agito io per tutti. In silenzio. Andate avanti.",
	},
	["cls.priest.battle.w30.nerve.093"] = {
		"Qualcuno si girerà a guardarmi presto. La mia faccia deve dire che va tutto bene, qualunque cosa dica il resto.",
		"La mia calma serve a loro quanto a me. Indossala dove possono vederla.",
	},
	["cls.priest.battle.w30.nerve.094"] = {
		"mantiene il viso accuratamente sereno, a beneficio di chi si volta a guardare.",
		"compone il viso in una calma facile, di quelle fatte per essere prese in prestito da chi sta davanti.",
		"mostra un viso tranquillo a chi lo cerca con lo sguardo.",
	},
	["cls.priest.battle.w30.nerve.095"] = {
		"Tu sei grosso e superbo. Io ho la testa dura. Vedremo cosa conta.",
		"Immagino che ti temano da un pezzo. Non ho intenzione di unirmi al coro.",
	},
	["cls.priest.battle.w30.nerve.096"] = {
		"Questo mi spaventa sul serio. Bene. La paura vera fa sacerdoti prudenti.",
		"Paura vera, per una volta. La spenderò tutta in prudenza.",
	},
	["cls.priest.battle.w30.nerve.097"] = {
		"pianta i piedi davanti a qualcosa di chiaramente più forte e non cede un palmo.",
		"affronta un nemico che {g:lo|la} supera di molto, e non si sposta.",
	},
	["cls.priest.battle.w30.nerve.098"] = {
		"Troppo forte per me. Allora posso vincere solo i primi secondi. Vincili.",
		"In forza non lo batto. In astuzia sì, per un po'.",
	},
	["cls.priest.battle.w30.nerve.099"] = {
		"Vuoi davvero? E va bene. Ci andrò piano, più o meno.",
		"Potresti ancora scegliere uno scontro più alla pari. No? Allora faccio presto.",
	},
	["cls.priest.battle.w30.onset.001"] = {
		"Un terzo per cominciare, un terzo per finire, un terzo sotto chiave. Così insegnano i maestri.",
		"Così i maestri: un terzo per aprire, uno per finire, uno da non toccare.",
	},
	["cls.priest.battle.w30.onset.002"] = {
		"Prima di tutto, un passo indietro. La distanza è la cosa più economica che spenderò.",
		"Arretra prima di ogni altra cosa. Il terreno non costa niente.",
		"Un passo indietro prima della prima parola. È gratis, e aiuta.",
	},
	["cls.priest.battle.w30.onset.003"] = {
		"lancia un'occhiata alle spalle, controlla che nessun altro possa unirsi, poi torna a guardare avanti.",
		"controlla a destra e a sinistra se ci sono altri guai.",
	},
	["cls.priest.battle.w30.onset.004"] = {
		"Quando porto una bacchetta, il lavoro tedioso tocca a lei. Le parole le tengo per il resto.",
		"La bacchetta, se c'è, può rosicchiare. Le parole devono mordere.",
	},
	["cls.priest.battle.w30.onset.005"] = {
		"Piccole scintille, grande pazienza. Vedrai.",
		"Le parole piccole si sommano. Sono {g:bravo|brava} con i conti.",
		"Non disprezzare le scintille piccole. Ne arrivano parecchie.",
	},
	["cls.priest.battle.w30.onset.006"] = {
		"Tieni da parte quanto basta per una buona riparazione su di me. Quello che c'è sopra, spendilo.",
		"Traccia un segno in testa: sotto, è per le mie ferite, dopo. Sopra, spendi.",
	},
	["cls.priest.battle.w30.onset.007"] = {
		"pianta i piedi alla larghezza delle spalle e lascia che l'orlo della tunica si posi prima di dire una parola.",
		"fissa bene i piedi, raddrizza la tunica con una mano e solleva l'altra.",
	},
	["cls.priest.battle.w30.onset.008"] = {
		"Mai versare tutto in un'ultima parola. Se sopravvive, non mi resta niente.",
		"L'ultima parola dev'essere sicura, oppure economica.",
	},
	["cls.priest.battle.w30.onset.009"] = {
		"Lì va benissimo.",
		"Così è abbastanza vicino, per me.",
		"Fermati lì. Quella è la mia distanza.",
	},
	["cls.priest.battle.w30.onset.010"] = {
		"Ogni parola detta qui è una sosta tranquilla che dovrò dopo. Non gonfiare il conto.",
		"Spendi adesso, siediti poi. Che il poi sia breve.",
	},
	["cls.priest.battle.w30.onset.012"] = {
		"Guarda come si muove nel primo istante. Mi dice quanto spendere.",
		"Il modo in cui mi viene addosso dice quanto costerà. Osserva come si avvicina.",
		"Leggi come si avvicina: veloce, lento, di sbieco. Il piano viene da lì.",
	},
	["cls.priest.battle.w30.onset.013"] = {
		"Facciamola breve. Sono {g:parsimonioso|parsimoniosa} per natura.",
		"Breve ed economica, se non ti dispiace.",
		"Vorrei che mi costasse il meno possibile. Collabora.",
	},
	["cls.priest.battle.w30.onset.014"] = {
		"Tre mosse, poi si vede. I piani più lunghi non sopravvivono al primo colpo.",
		"Pianifica le prime tre cose e basta. Il resto lo decide lui.",
		"Un piano lungo tre parole. Di più è un pio desiderio.",
	},
	["cls.priest.battle.w30.onset.015"] = {
		"piega le dita una alla volta, come chi sta per ricopiare una lunga lettera.",
		"scuote per un attimo entrambe le mani, come per svegliarle, e le alza.",
	},
	["cls.priest.battle.w30.onset.016"] = {
		"Prima le parole economiche, quelle care solo quando le altre non bastano.",
		"Parti dal fondo del listino. Sali solo se serve.",
		"Si comincia dal prezzo più basso. Le parole care devono guadagnarsi il turno.",
	},
	["cls.priest.battle.w30.onset.017"] = {
		"Ho un piano per te. È breve, e tu ci sei dentro.",
		"C'è un piano. Tu ne sei la parte principale.",
		"Ci ho già pensato. Nella maggior parte delle versioni perdi tu.",
	},
	["cls.priest.battle.w30.onset.018"] = {
		"Una lotta lunga finisce con piccole scintille o un colpo qualunque, mai con l'ultima riserva.",
		"Se si trascina, chiudi a poco prezzo: la bacchetta se c'è, o un pugno.",
	},
	["cls.priest.battle.w30.onset.019"] = {
		"sta già parlando prima che il nemico si sia voltato del tutto, la prima parola a metà.",
		"comincia la prima parola mentre il nemico sta ancora capendo chi ha davanti.",
		"ha già mezza parola fuori prima che il nemico si sia messo in guardia.",
	},
	["cls.priest.battle.w30.onset.020"] = {
		"Aritmetica, perlopiù. Nessuno canta l'aritmetica.",
		"Le ballate i conti non li nominano mai. Sono quasi tutto il lavoro.",
	},
	["cls.priest.battle.w30.onset.021"] = {
		"Prima di cominciare: mordo. Giusto perché tu lo sappia.",
		"Avviso onesto, tunica o no.",
		"Questo è l'avvertimento. È anche l'ultima trattativa.",
	},
	["cls.priest.battle.w30.onset.022"] = {
		"Scegli il terreno adesso. Quando mi sarà addosso, non avrò tempo di scegliere.",
		"Decidi dove stare prima che arrivi. Dopo la scelta non c'è più.",
		"Mettiti nel punto dove vorresti essere. Deciderlo ora.",
	},
	["cls.priest.battle.w30.onset.023"] = {
		"unisce i palmi per un istante, poi li separa come per strappare una pagina.",
		"avvicina le mani una volta, poi le apre di colpo verso il nemico.",
	},
	["cls.priest.battle.w30.onset.024"] = {
		"Spendi in fretta all'inizio e piano alla fine. Molti fanno il contrario e restano a secco.",
		"Generosità all'apertura, avarizia alla chiusura. Così la riserva sopravvive.",
		"Prima a mani aperte, poi a pugno stretto. È l'unico ordine che funziona.",
	},
	["cls.priest.battle.w30.onset.025"] = {
		"Stai per scoprire che non sono il bersaglio morbido che la tunica fa pensare.",
		"La tunica mente. Scopri come.",
		"Non credere alla tunica.",
	},
	["cls.priest.battle.w30.onset.026"] = {
		"La bacchetta, quando la porto, non chiede niente alla riserva. È tutto il suo fascino.",
		"Le scintille della bacchetta non mi costano nulla dentro. Noiose, ma gratis.",
		"Le saette della bacchetta pescano dalla bacchetta, non da me. Approfittane.",
	},
	["cls.priest.battle.w30.onset.027"] = {
		"piega la testa da un lato, soppesa qualcosa di invisibile, e decide.",
		"si ferma per una frazione, con le labbra che si muovono come per sommare una colonna di cifre.",
		"sembra fare un conto sottovoce, poi si decide.",
	},
	["cls.priest.battle.w30.onset.028"] = {
		"L'hai scelto tu. Lo finisco io.",
		"Hai cominciato tu. Io chiudo.",
		"Tua l'apertura, mia la chiusura.",
	},
	["cls.priest.battle.w30.onset.029"] = {
		"Quello che spendo adesso me lo ritroverò dopo, {g:seduto|seduta} a sorseggiare acqua e a guardare la strada.",
		"Il conto di questa lotta si paga in una sosta lunga e noiosa. Tienilo basso.",
	},
	["cls.priest.battle.w30.onset.030"] = {
		"fa due passi rapidi indietro per allargare la distanza, alzando già una mano.",
		"indietreggia di un passo e mezzo, poi pianta i piedi e comincia.",
	},
	["cls.priest.battle.w30.onset.031"] = {
		"Butta via l'apertura e tutta la lotta va avanti a briciole.",
		"Un inizio sbadato fa una fine affamata.",
	},
	["cls.priest.battle.w30.onset.032"] = {
		"Cerchiamo di essere efficienti. Ho delle commissioni.",
		"Svelti, per favore. Mi aspetta un libro.",
		"Sbrighiamoci? La mia acqua si sta scaldando.",
	},
	["cls.priest.battle.w30.onset.033"] = {
		"Niente prodezze all'inizio. Parole semplici, dette pulite, nell'ordine giusto.",
		"Niente di ingegnoso per cominciare. Pulito, semplice, in ordine.",
		"L'apertura vuole ordine, non genialità.",
	},
	["cls.priest.battle.w30.onset.034"] = {
		"rivolge al nemico uno sguardo stanco, come se avesse sporcato di fango un pavimento pulito.",
		"sospira al nemico come un bibliotecario davanti a un'orecchia nella pagina.",
	},
	["cls.priest.battle.w30.onset.035"] = {
		"Tieni un poco per la cosa che andrà storta. Qualcosa va sempre storto.",
		"Conserva una scheggia di riserva per la sorpresa. Una sorpresa c'è sempre.",
		"Metti da parte un poco per l'errore che non ho ancora fatto.",
	},
	["cls.priest.battle.w30.onset.036"] = {
		"Vieni a scoprire cosa sa fare un tipo tranquillo.",
		"Anche la gente quieta ha momenti rumorosi. Eccone uno.",
		"Di solito sono la calma in persona. Di solito.",
	},
	["cls.priest.battle.w30.onset.037"] = {
		"Comincia da lontano, finisci da lontano. Se mi raggiunge, il piano si è già piegato.",
		"L'ideale è che non arrivi mai vicino. Se ci arriva, si passa al secondo piano.",
	},
	["cls.priest.battle.w30.onset.038"] = {
		"infila una mano nella manica e ne tira fuori ciò con cui combatte, senza abbassare lo sguardo.",
		"prende ciò che porta alla cintura con la naturalezza di un'abitudine.",
	},
	["cls.priest.battle.w30.onset.039"] = {
		"Se conto tutto bene, finisce con me {g:annoiato|annoiata}. La noia è l'obiettivo.",
		"Risultato migliore: noioso. Punta al noioso.",
		"Una buona lotta è una lotta tediosa. Rendila tediosa.",
	},
	["cls.priest.battle.w30.onset.040"] = {
		"Ah. Vuoi le maniere forti. Tengo anche quelle.",
		"Le maniere forti, allora. Le ho in magazzino.",
		"Va bene, la versione difficile. L'ho provata.",
	},
	["cls.priest.battle.w30.onset.041"] = {
		"Sorveglia la riserva come un mugnaio sorveglia il sacco del grano. Ogni palata contata.",
		"Versala come la minestra in un mese magro. Misurata, mai sbrodolata.",
		"Tratta la riserva come la farina d'inverno: un cucchiaio alla volta, misurato.",
	},
	["cls.priest.battle.w30.onset.042"] = {
		"sembra rimpiangere la prima parola proprio mentre la dice.",
		"scuote appena la testa, scontento, e comincia.",
	},
	["cls.priest.battle.w30.onset.043"] = {
		"Scegliere l'apertura richiede più tempo che pronunciarla.",
		"Decidere è lento. Parlare è svelto.",
	},
	["cls.priest.battle.w30.onset.044"] = {
		"Sarò breve, e tu te ne pentirai.",
		"Parole corte, rimpianti lunghi.",
		"Poche parole. Tutte per te.",
	},
	["cls.priest.battle.w30.onset.045"] = {
		"La riserva non è profonda per nessuno. L'abilità è sapere quanto è profonda la mia adesso.",
		"Conosci la profondità della riserva prima della prima parola, non dopo la quinta.",
		"Controlla quanto resta prima di cominciare. Indovinarlo a metà è troppo tardi.",
	},
	["cls.priest.battle.w30.onset.046"] = {
		"Più forte di me. Allora conta più la riserva dell'apertura. Spendi piano.",
		"Un nemico più pesante vuol dire una lotta più lunga. Dosa le parole.",
		"Questo mi supera. Allunga la riserva: dovrà durare.",
	},
	["cls.priest.battle.w30.onset.047"] = {
		"Pesce piccolo. Una parola o due, e la borsa resta chiusa.",
		"Questo è più debole. Non serve aprire la scorta buona.",
		"Parole economiche per una lotta economica. Il resto si tiene.",
	},
	["cls.priest.battle.w30.onset.048"] = {
		"Sei bello grosso. Con te me la prenderò con calma.",
		"Grosso e pericoloso. Per fortuna ho fatto i conti.",
		"Un nemico serio. Allora faccio sul serio anch'io.",
	},
	["cls.priest.battle.w30.onset.049"] = {
		"{target}. Avevo altri programmi, ma ti faccio posto.",
		"Allora sei tu, {target}. Ti trovo un buco in agenda.",
		"{target}, adesso sei sulla mia lista. In cima.",
	},
	["cls.priest.battle.w30.onset.050"] = {
		"si raddrizza, quieto e composto, come prima di leggere davanti a una sala.",
		"si fa alto, il viso calmo, come chi è chiamato a recitare.",
	},
	["cls.priest.battle.w30.onset.051"] = {
		"Apri forte, poi passa al tono basso ed economico. Così dura la riserva.",
		"Spendi a voce alta una volta, poi parsimonia.",
	},
	["cls.priest.battle.w30.smite.001"] = {
		"Comincia adesso. Quando avrai finito di pronunciarla, sarà arrivato.",
		"Parla finché è lontano: la parola vuole tutta la sua lunghezza.",
	},
	["cls.priest.battle.w30.smite.002"] = {
		"apre una mano verso il nemico, e un bagliore bianco e duro si raccoglie sulla punta delle dita.",
		"tende il palmo: qualcosa di luminoso e stizzito vi si raccoglie, rovente.",
	},
	["cls.priest.battle.w30.smite.003"] = {
		"Tieni a mente quello che volevi fare. Sono a metà di una frase.",
		"Un attimo, per favore. Non ho finito di parlarti.",
		"Non interrompere. Questa frase per te finisce male.",
	},
	["cls.priest.battle.w30.smite.004"] = {
		"I maestri insegnano questa parola per prima perché è semplice. Semplice non vuol dire mite.",
		"Prima lezione, parola più piana. Brucia comunque come le altre.",
	},
	["cls.priest.battle.w30.smite.005"] = {
		"Eccoti una parola che scotta.",
		"Prendi questa parola. È più calda di come suona.",
		"Ascolta bene. Questa brucia.",
	},
	["cls.priest.battle.w30.smite.006"] = {
		"Non muovere i piedi mentre la dici. Piedi fermi, parola intera.",
		"Resta {g:fermo|ferma} per la parola. Camminare la rovina.",
		"Prima pianta i piedi. Una parola detta camminando si sfalda a metà.",
	},
	["cls.priest.battle.w30.smite.007"] = {
		"pronuncia una sillaba secca, e nell'aria si apre una cucitura di fuoco bianco.",
		"dice una sola parola breve, e l'aria si spacca con uno schiocco bianco.",
	},
	["cls.priest.battle.w30.smite.008"] = {
		"Se mi raggiunge a metà parola, la parola inciampa. Quindi finiscila prima.",
		"Un colpo durante la parola la manda di traverso. Chiudi prima del colpo.",
		"Finisci di parlare prima che arrivi tanto vicino da scuotermi.",
	},
	["cls.priest.battle.w30.smite.009"] = {
		"Te lo chiederei con garbo, ma questa parola ha un tono solo.",
		"Non c'è un modo educato di dire questa parola. Ci ho provato.",
		"Spiacente, questa parola non esiste in versione gentile.",
	},
	["cls.priest.battle.w30.smite.010"] = {
		"La parola d'apertura ha campo libero. Dopo, saprà cosa sono.",
		"Fai valere la prima. È l'ultima che non si aspetterà.",
	},
	["cls.priest.battle.w30.smite.011"] = {
		"apre di scatto la mano verso il nemico: una vampata di calore bianco segue il movimento.",
		"punta due dita in avanti, e l'aria in fondo prende fuoco.",
	},
	["cls.priest.battle.w30.smite.012"] = {
		"Consideralo un sermone. Breve, e con un finale che brucia.",
		"Un sermone brevissimo, allora. Quasi tutto finale.",
		"Il sermone è lungo una parola. Stai attento.",
	},
	["cls.priest.battle.w30.smite.013"] = {
		"Strano che la stessa voce che consola sappia anche ustionare.",
		"Questa è la voce che uso per chi ha paura. Adesso ustiona.",
		"Stessa gola, stessa voce. Cambia solo la parola.",
	},
	["cls.priest.battle.w30.smite.014"] = {
		"Due parole prima che arrivi, se comincio adesso. Forse tre, se è lento.",
		"Misura la distanza in parole: due, e la terza mentre arriva.",
		"Da qui, due parole prima che mi sia addosso. Falle arrivare tutte e due.",
	},
	["cls.priest.battle.w30.smite.015"] = {
		"Resta lì. Ho quasi finito di parlare.",
		"Continua ad avvicinarti. La parola è quasi pronta.",
		"Più vicino. Mi spiacerebbe sprecarla nel vuoto.",
	},
	["cls.priest.battle.w30.smite.016"] = {
		"socchiude gli occhi lungo il braccio teso come per prendere la mira, e comincia a parlare.",
		"misura lo spazio con un'occhiata, poi attacca la parola senza fretta.",
	},
	["cls.priest.battle.w30.smite.017"] = {
		"Gli accoliti si esercitano su fantocci di paglia. I fantocci non ti corrono incontro.",
		"L'esercizio era contro un sacco di paglia. I sacchi non caricano.",
		"I fantocci stanno fermi. Questo la lezione non l'ha letta.",
	},
	["cls.priest.battle.w30.smite.018"] = {
		"Punire col fuoco. Che espressione antica. Poco adatta ai salotti.",
		"Nessuno usa più la parola castigo. Tranne me, adesso, con te.",
		"Strana parola, castigo. Meno strana da dove stai tu.",
	},
	["cls.priest.battle.w30.smite.019"] = {
		"Fuoco semplice, economico e rapido. Le parole care tienile per quando servono.",
		"Comincia con la parola che costa poco. Quelle care aspettino un motivo.",
	},
	["cls.priest.battle.w30.smite.021"] = {
		"Faresti bene a distogliere lo sguardo. Questa scende accecante.",
		"Attento alle scintille.",
		"Potrebbe pizzicare. Anzi, pizzicherà.",
	},
	["cls.priest.battle.w30.smite.022"] = {
		"Risponde ogni volta che le chiedo di bruciare. Vorrei sapere cosa ne pensa.",
		"Arriva quando chiedo il fuoco. Cosa pensi della richiesta, non lo dice mai.",
		"Ciò che mi risponde presta il suo fuoco senza commentare.",
	},
	["cls.priest.battle.w30.smite.023"] = {
		"La prima parola è gratis. Le altre le paghi.",
		"Offerta d'apertura: una parola. Non si tratta.",
	},
	["cls.priest.battle.w30.smite.024"] = {
		"Dilla pulita. Una parola biascicata esce calda la metà.",
		"Non mangiarti la fine. Il calore sta nell'ultima sillaba.",
		"Ogni sillaba chiara. Una parola impastata scalda appena.",
	},
	["cls.priest.battle.w30.smite.025"] = {
		"si porta due dita alle labbra, poi le punta verso il nemico, e il gesto brucia.",
		"si avvicina la mano alla bocca, poi la spinge in avanti: ne balza un lampo bianco.",
		"tira su una parola da qualche parte in fondo e la manda fuori attraverso la mano aperta.",
	},
	["cls.priest.battle.w30.smite.026"] = {
		"{target}. Conosco la parola giusta per te.",
		"{target}, la prima parola è tua. Le altre seguono.",
	},
	["cls.priest.battle.w30.smite.027"] = {
		"Ogni parola che brucia protegge qualcuno. Di solito me. Anche stavolta.",
		"Una parola che scotta è una forma di protezione. Dipende da chi c'è dietro.",
	},
	["cls.priest.battle.w30.smite.028"] = {
		"Prima la parola lenta, quella che continua a far male mentre penso alla prossima.",
		"Posa il dolore che dura, poi pianifica. Lavora mentre sono {g:occupato|occupata}.",
		"Mettigli addosso il dolore lento e lascia che segni il tempo per me.",
	},
	["cls.priest.battle.w30.smite.029"] = {
		"mormora una parola bassa e sgradevole, e una macchia grigia si allarga sul nemico come inchiostro nell'acqua.",
		"borbotta qualcosa che somiglia a un'imprecazione ed è peggio: il nemico sussulta quando attecchisce.",
		"pronuncia una parola senza alcun calore, e un dolore cupo si posa sul nemico.",
	},
	["cls.priest.battle.w30.smite.030"] = {
		"Quel dolore che senti? Ti farà compagnia.",
		"Lo senti? Resta per un po'.",
		"Questo te lo porterai dietro fino a me. Goditelo.",
	},
	["cls.priest.battle.w30.smite.031"] = {
		"A ogni passo che fa verso di me, il dolore morde. Lascialo camminare.",
		"Più corre per raggiungermi, più la parola lenta divora. La distanza mi è amica.",
		"Che venga da lontano. Il dolore lavora a ogni metro.",
	},
	["cls.priest.battle.w30.smite.032"] = {
		"Non è la parola più gentile che conosca. Però fa il suo lavoro senza che io guardi.",
		"Non è una parola pietosa. È una parola paziente.",
	},
	["cls.priest.battle.w30.smite.033"] = {
		"traccia nell'aria una linea lenta con un dito, e il nemico sobbalza come se qualcosa l'avesse punto.",
		"trascina un polpastrello verso il basso nell'aria, e il dolore lo segue fino al nemico.",
		"disegna un breve tratto discendente, senza fretta, e lascia il male sul nemico.",
	},
	["cls.priest.battle.w30.smite.034"] = {
		"Prima il dolore, poi il fuoco. Conta più l'ordine della forza.",
		"Il male che dura, poi la parola rovente. Mai al contrario.",
		"Il mestiere è l'ordine: ferita lenta, poi fuoco svelto.",
	},
	["cls.priest.battle.w30.smite.035"] = {
		"Carica pure. Fa più male quanto più corri.",
		"Corrimi incontro. Ogni falcata ti costa.",
		"Vieni pure. È una camminata lunga e dolorosa.",
	},
	["cls.priest.battle.w30.smite.036"] = {
		"Una volta rotta la protezione, per un po' non posso alzarne un'altra su di me. Che la prima serva a qualcosa.",
		"Una protezione, poi un'attesa prima che la prossima attecchisca. Usa bene la pausa.",
		"Dopo che si spezza, la protezione non torna subito. Tieni conto di quel vuoto.",
	},
	["cls.priest.battle.w30.smite.037"] = {
		"pronuncia una parola di volontà, e una pellicola tenue e cangiante si chiude tutt'intorno come la superficie di una bolla di sapone.",
		"si alza intorno un guscio sottile e luccicante con una sola parola ferma.",
		"si avvolge in un luccichio di volontà prima che il primo colpo arrivi.",
	},
	["cls.priest.battle.w30.smite.038"] = {
		"Colpisci la bolla quanto vuoi. È lì apposta.",
		"Bussa pure sulla protezione. Non c'è nessuno.",
		"Quel luccichio? Colpiscilo. Serve a questo.",
	},
	["cls.priest.battle.w30.smite.039"] = {
		"La protezione costa più della prima parola rovente. Ne vale la pena, se mi lascia finire la seconda.",
		"Più cara del fuoco, la protezione. Ma mi compra parole che perderei sobbalzando.",
		"Un acquisto caro. Si ripaga in parole non interrotte.",
	},
	["cls.priest.battle.w30.smite.040"] = {
		"Quando il luccichio si crepa, comincia la lotta vera. Fino ad allora è una prova.",
		"Tutto quello che succede prima che la protezione ceda è la parte facile.",
		"La protezione regala qualche attimo. Dopo, niente è gratis.",
	},
	["cls.priest.battle.w30.smite.041"] = {
		"si preme il palmo sul petto e parla: un tenue luccichio corre verso l'esterno dalla mano.",
		"si tocca il petto e parla: ne sboccia un guscio pallido.",
		"si tocca la clavicola e dice una parola: qualcosa di limpido e teso si posa sulla sua figura.",
	},
	["cls.priest.battle.w30.smite.042"] = {
		"Prima dovrai passare la protezione. Fai con calma.",
		"Prima la protezione, poi io. Giro lungo.",
		"Adesso hai qualcosa in mezzo. Comincia da quello.",
	},
	["cls.priest.battle.w30.smite.043"] = {
		"Protezione prima della parola. Finché regge, niente mi devia la voce.",
		"Dentro il luccichio le parole escono intere. È questa la vera ragione.",
		"La protezione non mi risparmia i lividi. Mi risparmia le frasi.",
	},
	["cls.priest.battle.w30.smite.044"] = {
		"fissa il nemico con durezza, e l'aria fra loro si piega mentre un pensiero viene scagliato come una pietra.",
		"pianta gli occhi sul nemico, e qualcosa di invisibile attraversa la distanza con uno schianto.",
		"aggrotta la fronte verso il nemico, e il cipiglio colpisce come un sasso.",
	},
	["cls.priest.battle.w30.smite.045"] = {
		"Il colpo di pensiero, poi un'attesa prima che la mente ne scagli un altro. Riempila col fuoco.",
		"Dopo il colpo la testa ha bisogno di un attimo per ricaricarsi. Usalo per altro.",
		"Un colpo, poi un vuoto. Il vuoto tocca alla parola rovente.",
	},
	["cls.priest.battle.w30.smite.046"] = {
		"Tieniti. Sto per pensarti addosso.",
		"Mi è venuta un'idea. Non ti piacerà.",
		"Ecco un'idea molto rumorosa.",
	},
	["cls.priest.battle.w30.smite.047"] = {
		"Scaglia per primo il pensiero più duro, finché ho la testa sgombra e niente addosso.",
		"Apri col colpo finché ragiono lucido. Dopo sarò troppo {g:occupato|occupata}.",
		"La mente è più affilata prima che qualcosa mi tocchi. Spendila adesso.",
	},
	["cls.priest.battle.w30.smite.048"] = {
		"Ogni colpo mi lascia un dolore dietro gli occhi. Al nemico tocca la parte peggiore.",
		"Scagliare pensieri fa male anche a chi li scaglia. Poco. Dopo.",
		"Un colpo costa una pulsazione sorda alle tempie. Un prezzo onesto, quasi sempre.",
	},
	["cls.priest.battle.w30.smite.049"] = {
		"si preme due dita sulla tempia, come per ricordare qualcosa, e il nemico barcolla.",
		"si sfiora la fronte con un polpastrello, raccoglie un pensiero e lo scaglia.",
		"si batte una volta il lato della testa: il nemico vacilla come se fosse stato colpito.",
	},
	["cls.priest.battle.w30.smite.050"] = {
		"Questa la sentirai dietro gli occhi.",
		"Pensa in fretta. Io l'ho già fatto.",
		"La mente prima di tutto il resto.",
	},
	["cls.priest.battle.w30.smite.051"] = {
		"Di tutti gli attrezzi, quello che porto in testa è il più pesante. Strano che non pesi nulla.",
		"Il colpo della mente è la cosa più pesante che possiedo, e sta dietro la fronte.",
		"L'arma più pesante che ho, e nessuno la vede. Comodo.",
	},
	["cls.priest.battle.w30.smite.052"] = {
		"Questo fuoco è stato fatto per quelli come te.",
		"Brucia, e trova finalmente pace.",
	},
	["cls.priest.battle.w30.smite.053"] = {
		"pronuncia la parola rovente con un gusto insolito, come se l'avesse tenuta da parte per questo.",
		"dice la parola che brucia piano, assaporandola, gli occhi sul demone.",
		"lascia andare il fuoco con un piccolo cenno soddisfatto.",
	},
	["cls.priest.battle.w30.smite.054"] = {
		"Il fuoco bianco non esce mai uguale due volte. È una parola, non una moneta.",
		"Nessuna parola esce come la precedente. È questo il bello di parlare.",
	},
	["cls.priest.battle.w30.smite.055"] = {
		"Brucia.",
		"Questa, prendila al volo.",
		"Tieni. Reggi questo.",
	},
	["cls.priest.battle.w30.tend.001"] = {
		"Metà. Quando arrivo a metà, smetto di colpire e comincio a curarmi. Non prima.",
		"Fisso il limite adesso, prima di cominciare: oltre la metà, penso a me.",
		"La regola, stavolta: a metà, passo alle cure.",
	},
	["cls.priest.battle.w30.tend.002"] = {
		"arretra finché il terreno alle spalle non è sgombro, tracciando una ritirata prima che serva.",
		"dà un'occhiata al terreno dietro i talloni, in cerca di qualunque cosa possa intralciare una ritirata.",
		"controlla che il terreno alle spalle sia sgombro.",
	},
	["cls.priest.battle.w30.tend.003"] = {
		"Ti avviso: finirmi è un'impresa. Deformazione professionale.",
		"Dicono che finirmi sia una fatica. Ci lavoro sopra.",
		"Vedrai che buttarmi giù è un lavoraccio. Rischi del mestiere.",
	},
	["cls.priest.battle.w30.tend.004"] = {
		"Se picchia pesante, la distanza è la mia armatura. Ogni passo indietro è una fibbia allacciata.",
		"Stoffa addosso, quindi lo spazio è la mia armatura. Tienilo.",
	},
	["cls.priest.battle.w30.tend.005"] = {
		"sfiora una volta la borraccia alla cintura, come altri toccano una moneta portafortuna.",
		"dà un colpetto a una borsa sul fianco, per accertarsi che quel che servirà dopo ci sia ancora.",
		"sfiora per un attimo la borraccia alla cintura.",
	},
	["cls.priest.battle.w30.tend.006"] = {
		"Preferirei spendere queste forze per qualcun altro. Tu mi costringi a tenerle per me.",
		"Ogni pietà che adesso tengo per me è rubata a qualcuno che ne avrà bisogno.",
	},
	["cls.priest.battle.w30.tend.007"] = {
		"Olio da lampada, non un falò. Fiamma bassa finché non so quanto dura.",
		"Lo stoppino corto. Una fiamma piccola basta per tutto lo scontro.",
		"Bruciare piano. Ancora non so quanto andrà avanti.",
	},
	["cls.priest.battle.w30.tend.008"] = {
		"piega le dita una a una, come uno scrivano prima di una lunga pagina.",
		"scioglie le dita una dopo l'altra, come un copista davanti a una pagina lunga.",
	},
	["cls.priest.battle.w30.tend.009"] = {
		"Noterai che non scappo. Correre spreca quello che mi servirà per curarmi.",
		"No, non scappo. Risparmio le gambe e tutto il resto.",
		"Resto qui. Anche le gambe sono una riserva.",
	},
	["cls.priest.battle.w30.tend.010"] = {
		"Se mi raggiunge, niente panico, niente cura enorme tutta in una volta. Piccole e regolari.",
		"Cure piccole e frequenti. Una grande, presa dalla paura, è sprecata a metà.",
		"Quando si avvicina: poco e spesso, mai tutto in un colpo.",
	},
	["cls.priest.battle.w30.tend.011"] = {
		"La barriera me la metto prima che si avvicini. Costa meno che curare quello che farebbe.",
		"Una barriera adesso è una cura risparmiata dopo. Conti semplici.",
	},
	["cls.priest.battle.w30.tend.012"] = {
		"si posa addosso una cura lenta prima del primo colpo, e la lascia lavorare in sottofondo.",
		"si mette addosso per tempo una cura lenta e duratura, poi si volta ad aspettare.",
		"avvia su di sé una cura paziente prima ancora che arrivi un colpo.",
	},
	["cls.priest.battle.w30.tend.013"] = {
		"Curo la gente di mestiere. Stavolta il cliente sono io, e sono di quelli esigenti.",
		"Qualunque cosa rompi, la riparazione me la metto in conto da me.",
		"Chi cura e chi è curato, stavolta, coincidono. Mi lamenterò con me.",
	},
	["cls.priest.battle.w30.tend.014"] = {
		"Muoversi tra una preghiera e l'altra. Un bersaglio fermo è un bersaglio facile.",
		"Spostare i piedi dopo ogni parola. Stare fermi è un invito.",
	},
	["cls.priest.battle.w30.tend.015"] = {
		"si mette di fianco al nemico, offrendogli la sagoma più stretta possibile.",
		"si gira di sbieco, lasciando al nemico meno veste possibile da colpire.",
	},
	["cls.priest.battle.w30.tend.016"] = {
		"Curarmi in piena lotta vuol dire un attimo senza colpire. Quell'attimo lo scelgo io, non lui.",
		"Quando mi fermo a curarmi, il momento lo decido io. Non lui.",
	},
	["cls.priest.battle.w30.tend.017"] = {
		"Colpisci, se devi. L'avevo messo in conto.",
		"Avanti, colpiscimi. Quanto costerà l'ho già messo da parte.",
		"Colpiscimi, allora. È già a bilancio.",
	},
	["cls.priest.battle.w30.tend.018"] = {
		"mette da parte in silenzio una porzione di forze, come si conserva l'ultima pagnotta per il ritorno.",
		"trattiene qualcosa per sé, come un viandante che tiene l'ultimo pane per dopo.",
	},
	["cls.priest.battle.w30.tend.019"] = {
		"Capirò che è ora di curarmi quando la mira comincerà a sbandare. È sempre il primo segnale.",
		"I pensieri si sparpagliano? È il segnale. Fermati, curati, riparti.",
		"Goffaggine: ecco il primo segno. Quando arriva, pensa a te.",
	},
	["cls.priest.battle.w30.tend.020"] = {
		"Se pensi di sfinirmi, portati il pranzo. Ci vorrà un po'.",
		"Vuoi resistere più di me? Portati qualcosa da mangiare.",
		"Sfinirmi? Portati pazienza. E qualche spuntino.",
	},
	["cls.priest.battle.w30.tend.021"] = {
		"stringe la veste sul petto e annoda il cordone due volte.",
		"annoda due volte il cordone della veste, stretto, come se il nodo fosse una promessa.",
	},
	["cls.priest.battle.w30.tend.022"] = {
		"Se picchia duro come sembra, voglio due cure di scorta, non una.",
		"Due in tasca, non una. Contro roba così, una sola è ottimismo.",
	},
	["cls.priest.battle.w30.tend.023"] = {
		"Ti conviene colpire forte. I colpi leggeri li aggiusto prima che tu finisca di ammirarli.",
		"Se proprio devi, colpisci forte. Le botte piccole le metto a posto subito.",
	},
	["cls.priest.battle.w30.tend.024"] = {
		"allarga i piedi, come per puntellarsi contro un carro che potrebbe scivolare.",
		"divarica i piedi e abbassa il peso, {g:pronto|pronta} a cedere terreno o a tenerlo.",
	},
	["cls.priest.battle.w30.tend.025"] = {
		"Ti chiederei di andarci piano, ma sospetto che non ti abbiano educato così.",
		"Con delicatezza, per favore. No? Lo immaginavo.",
	},
	["cls.priest.battle.w30.tend.026"] = {
		"Tengo una preghiera senza usarla, come il muratore tiene da parte l'ultima pietra.",
		"Una preghiera resta in bocca, inutilizzata, finché non serve davvero.",
		"L'ultima parola tienila da parte. Il suo momento arriva sempre.",
	},
	["cls.priest.battle.w30.tend.027"] = {
		"tiene la mano libera vicino alle costole, pronta a posarci una cura.",
		"tiene la mano libera stretta al fianco, dove forse servirà per prima una cura.",
	},
	["cls.priest.battle.w30.tend.028"] = {
		"Sappi che mi rimetterò in sesto per tutto il tempo. Non prenderla sul personale.",
		"Mi rattopperò strada facendo. Scusa, rovina un po' il dramma.",
		"Aspettati che mi sistemi man mano. Niente di personale.",
	},
	["cls.priest.battle.w30.tend.029"] = {
		"La cura rapida è per le emergenze. Se la uso subito, la pago due volte.",
		"Le cure veloci costano care. Tienile per quando si mette male.",
	},
	["cls.priest.battle.w30.tend.030"] = {
		"Qualunque cosa mi farai, ne disferò una parte. Non tutto. Abbastanza.",
		"Una parte di quello che fai la disferò. Abbastanza, spero.",
	},
	["cls.priest.battle.w30.tend.031"] = {
		"misura con uno sguardo lungo la portata del nemico e si mette appena fuori.",
		"valuta fin dove arriva il nemico e si piazza un palmo più in là.",
	},
	["cls.priest.battle.w30.tend.032"] = {
		"scruta il nemico come si scruta un malato, cercando di capire quanto in fretta salirà la febbre.",
		"osserva il nemico come chi cura al capezzale, per capire quanto peggiorerà.",
	},
	["cls.priest.battle.w30.tend.033"] = {
		"Ogni parola che gli scaglio contro è una che non potrò spendere per me. Scegli.",
		"Ferire o tenere. Ogni parola è l'una o l'altra cosa, mai entrambe.",
	},
	["cls.priest.battle.w30.tend.034"] = {
		"Non sono fragile come fa pensare la veste. Né resistente quanto vorrei.",
		"Con la veste sembro una cosa da poco. È vero solo in parte.",
	},
	["cls.priest.battle.w30.tend.035"] = {
		"Curarmi tra un colpo e l'altro, non mentre arrivano. Prima impararne il ritmo.",
		"Trova lo spazio tra i suoi colpi. È lì che abitano le mie cure.",
	},
	["cls.priest.battle.w30.tend.036"] = {
		"sposta il peso sul piede dietro, {g:pronto|pronta} a cedere terreno e curarsi in un solo gesto.",
		"si appoggia un poco sui talloni, in bilico tra il passo indietro e la cura.",
	},
	["cls.priest.battle.w30.tend.037"] = {
		"Non devo vincere in fretta. Devo avere ancora qualcosa da parte quando sarà finita.",
		"La fretta non conta. Conta avere qualcosa in serbo alla fine.",
	},
	["cls.priest.battle.w30.tend.038"] = {
		"Curarsi in combattimento è come cucire a cavallo. Si può fare. Non è bello da vedere.",
		"Rattopparmi mentre mi meni. Come rammendare calzini su un carro.",
	},
	["cls.priest.battle.w30.tend.039"] = {
		"si sistema in una posa sciolta e paziente, come chi comincia un lungo turno al capezzale.",
		"assume una posa paziente, più da veglia al capezzale che da combattimento.",
	},
	["cls.priest.battle.w30.tend.040"] = {
		"Ovunque miri, mira bene. Sulla stessa ferita non avrai una seconda occasione.",
		"Fallo valere. Quello che apri, io lo chiudo.",
	},
	["cls.priest.battle.w30.tend.041"] = {
		"La stoffa pesa poco. Posso arretrare a lungo, quando uno in piastre sarebbe già sfinito.",
		"Niente piastre da trascinare. Le gambe dureranno più della sua pazienza.",
	},
	["cls.priest.battle.w30.tend.042"] = {
		"si dice a mezza voce una parola breve, di quelle che servono a tranquillizzare un novizio al primo capezzale.",
		"borbotta qualche parola calmante, di quelle pensate per i novizi agitati.",
	},
	["cls.priest.battle.w30.tend.043"] = {
		"Uccidermi sarà una seccatura. È tutto il mio piano.",
		"Farmi fuori ti darà un sacco di noie. È l'idea.",
	},
	["cls.priest.battle.w30.tend.044"] = {
		"La fiala nella borsa è l'ultima cura, non la prima. Non metterci mano troppo presto.",
		"La pozione è la retroguardia. Per ora resti nella borsa.",
	},
	["cls.priest.battle.w30.tend.045"] = {
		"sgancia una fialetta dalla cintura e la infila dove la mano la trovi al volo.",
		"sposta una fiala dallo zaino alla cintura, a portata di mano.",
	},
	["cls.priest.battle.w30.tend.046"] = {
		"Preferirei curare uno sconosciuto piuttosto che curarmi. Finiamola in fretta?",
		"Lo spenderei volentieri per chiunque altro. Facciamo presto.",
	},
	["cls.priest.battle.w30.tend.047"] = {
		"Curarmi a tre quarti, non a un quarto. L'ultimo quarto scappa troppo in fretta per acchiapparlo.",
		"Rabboccare presto. Il fondo arriva tutto insieme.",
	},
	["cls.priest.battle.w30.tend.048"] = {
		"{target}. Mi segno il nome, nel caso debba spiegare i lividi.",
		"{target}, giusto? Impegnati. Curerò qualunque cosa tu riesca a farmi.",
		"Dunque, {target}. Ti verrò dietro a mettere in ordine per tutto lo scontro.",
	},
	["cls.priest.battle.w30.tend.049"] = {
		"studia {target} per un attimo, calcolando quanto a lungo dovranno durare le cure.",
		"squadra {target}, poi la distanza che li separa, e fa un passo per allungarla.",
	},
	["cls.priest.battle.w30.tend.050"] = {
		"Non badare al borbottio. Metà sono cure, metà lamentele.",
		"Se mi senti brontolare, sono le cure. Quasi sempre.",
	},
	["cls.priest.battle.w30.tend.051"] = {
		"tiene basso e morbido quello che ha in mano; l'altra mano la riserva alle cure.",
		"impugna senza stringere quello che porta, e tiene l'altra mano libera per curarsi.",
	},
	["cls.priest.battle.w30.tend.052"] = {
		"Essere il suo bersaglio ha un vantaggio: so sempre dove sarà la prossima ferita.",
		"Se viene da me, almeno sono il paziente che vedo meglio.",
	},
	["cls.priest.battle.w30.tend.053"] = {
		"Mi curo a piccoli sorsi. Un sorso grande adesso mi lascia a bocca asciutta quando conta.",
		"Sorsi, non sorsate. Voglio che nella tazza resti qualcosa, alla fine.",
	},
	["cls.priest.battle.w30.tend.054"] = {
		"si cinge di una barriera con una parola rapida, prima ancora che il nemico si avvicini.",
		"si avvolge prima in una barriera, poi alza lo sguardo sul nemico.",
	},
	["cls.priest.battle.w30.tend.055"] = {
		"Pazienza. Ho sopportato cose più lunghe di te.",
		"Ho vegliato febbri che sono durate più di quanto durerai tu.",
	},
	["cls.priest.battle.w30.tend.056"] = {
		"Comincia come si comincia al capezzale: senza fretta, con tutto a portata di mano.",
		"Come a ogni capezzale: niente fretta, tutto sotto mano.",
	},
	["cls.priest.battle.w30.tend.057"] = {
		"tira fuori a metà una striscia di benda da una borsa, per ogni evenienza, poi la ricaccia dentro.",
		"controlla che le bende siano ancora nella borsa, poi lascia ricadere il lembo.",
	},
	["cls.priest.battle.w30.tend.058"] = {
		"Cercherò di non aver bisogno di me. Costo caro.",
		"Speriamo di non dovermi ingaggiare. Ho tariffe salate.",
	},
	["cls.priest.battle.w30.tend.059"] = {
		"Quando si avvicina, respiro lento. Il fiato corto rovina le parole.",
		"Respirare piano. Una preghiera ansimata esce storta.",
	},
	["cls.priest.battle.w30.tend.060"] = {
		"lascia passare il primo istante senza spendere niente, guardando soltanto come si muove l'avversario.",
		"all'inizio non spende nulla: osserva soltanto come si muove il nemico.",
	},
	["cls.priest.battle.w30.tend.061"] = {
		"Sì, mi curo pure da me. No, non è barare.",
		"Curarsi a metà scontro è permesso. Ho controllato.",
		"Curarmi da me? Perfettamente regolare.",
	},
	["cls.priest.battle.w30.tend.062"] = {
		"Se è grosso, è lento. Mi curo nei buchi che lascia.",
		"Le cose grosse caricano piano. Quella carica è il mio tempo per curarmi.",
	},
	["cls.priest.battle.w30.tend.063"] = {
		"si tocca la fronte con due dita, vecchia abitudine di chi cura prima di cominciare.",
		"si posa due polpastrelli sulla fronte, come fa chi cura.",
	},
	["cls.priest.battle.w30.tend.064"] = {
		"Di armatura quasi niente. Ho pazienza, e una lunga lista di modi per restare in piedi.",
		"Armatura degna del nome, nessuna. Solo pazienza e mille modi per restare su.",
	},
	["cls.priest.battle.w30.tend.065"] = {
		"Tenere d'occhio le riserve come il mugnaio il grano: a sensazione, senza guardare giù.",
		"Sapere quanto resta, come il mugnaio conosce il suo sacco.",
	},
	["cls.priest.battle.w30.tend.066"] = {
		"controlla che niente penda da cintura o manica, da impigliarsi in un passo frettoloso.",
		"infila via un capo libero del cordone, perché niente si impigli.",
	},
	["cls.priest.battle.w30.tend.067"] = {
		"Ho una bisaccia piena di seconde possibilità. Vediamo quante me ne fai usare.",
		"Fatti sotto. Ho più seconde possibilità io che colpi tu.",
	},
	["cls.priest.battle.w30.tend.068"] = {
		"Curarmi da me mi pare sempre un po' barare. Stavolta barerò quanto posso.",
		"Curare le mie ferite mi sembra egoismo. Sarà egoismo, ma resto in piedi.",
	},
	["cls.priest.battle.w30.tend.069"] = {
		"La cura grande è lunga da pronunciare. O la cominci presto, o lascia stare.",
		"Una cura grossa vuole il suo tempo. Cominciala prima che il bisogno sia disperato.",
	},
	["cls.priest.battle.w30.tend.070"] = {
		"rivolge al nemico un cenno cortese, come a un paziente arrivato in anticipo.",
		"saluta il nemico con un cenno, cortese come chi cura accoglie il prossimo della fila.",
	},
	["cls.priest.battle.w30.ward.001"] = {
		"Guardo da che parte si gira. Chi ha davanti è il mio primo paziente.",
		"Dove guarda lui, guardo io. Il lavoro comincerà da lì.",
		"Lui sceglie un bersaglio, e nello stesso istante io scelgo un paziente.",
	},
	["cls.priest.battle.w30.ward.002"] = {
		"Tienilo girato verso di te, per favore. Lavoro meglio se nessuno mi nota.",
		"Tieni tu la sua attenzione. La mia è già impegnata.",
		"Chi ha addosso il suo sguardo se lo tenga. Io non lo voglio.",
	},
	["cls.priest.battle.w30.ward.003"] = {
		"cerca una linea libera verso la prima fila, come un arciere cerca un varco.",
		"scansa il gomito di un compagno per non perdere di vista la mischia.",
		"inclina la testa finché nessuna spalla copre più la prima fila.",
	},
	["cls.priest.battle.w30.ward.004"] = {
		"Ordine delle cure, il solito: chi sta davanti, chi non può scappare, e io in coda, a meno che davanti non ci finisca io.",
		"Prima chi sta davanti. Poi il più lento. Io in coda, se avanza tempo.",
	},
	["cls.priest.battle.w30.ward.005"] = {
		"Gridate presto, non tardi. Le ferite, da qui, non le sento.",
		"Se fa male, ditelo. L'orgoglio mi costa il doppio della fatica.",
		"Avvisate quando comincia a mettersi male, non quando è già andata.",
	},
	["cls.priest.battle.w30.ward.006"] = {
		"Il primo colpo mi dice quanto picchia. Lo guardo arrivare e faccio il conto del resto.",
		"Un colpo su chi sta davanti e saprò la tariffa.",
		"Lascia cadere il primo colpo. È il listino prezzi di tutto quello che segue.",
	},
	["cls.priest.battle.w30.ward.007"] = {
		"tiene una mano vuota, rivolta ai combattenti, come pronta ad afferrare qualcosa al volo.",
		"lascia libera una mano, aperta verso la prima fila.",
	},
	["cls.priest.battle.w30.ward.008"] = {
		"Se vi si intorpidisce un braccio o la vista si fa strana, ditemelo. Certi mali non si vedono.",
		"Qualunque cosa strana, ditela. Dita intorpidite, un sapore acido. Non vedo tutto.",
		"Non tutti i mali si vedono. Ditemi quelli silenziosi.",
	},
	["cls.priest.battle.w30.ward.009"] = {
		"Non troppo vicino. Se si gira, voglio tre passi di margine e qualcosa dietro cui ripararmi.",
		"Tre passi di margine, almeno. Di più se ha il braccio lungo.",
		"Abbastanza vicino da raggiungerli, abbastanza lontano da costringerlo a scegliere.",
	},
	["cls.priest.battle.w30.ward.010"] = {
		"Chi ne trascina dentro più di uno finisce scritto nel mio quadernetto.",
		"Portateli uno per volta, per favore. Le preghiere non le vendo all'ingrosso.",
		"Se ne tirate dentro un secondo, me lo ricorderò, chi è stato.",
	},
	["cls.priest.battle.w30.ward.011"] = {
		"passa in rassegna i compagni uno per uno, come chi fa l'appello prima della lezione.",
		"nota chi dei combattenti porta l'armatura più pesante e chi la più leggera.",
		"fa l'inventario della compagnia con un'occhiata rapida, come un cuoco che conta i piatti.",
	},
	["cls.priest.battle.w30.ward.012"] = {
		"Se cade chi sta davanti, il nemico viene da me. Quindi davanti non cade nessuno.",
		"Tenere in piedi la prima linea vuol dire tenere in piedi anche me. Egoismo e santità insieme.",
	},
	["cls.priest.battle.w30.ward.013"] = {
		"Parto piano. Non offendetevi: lo tengo da parte per quando servirà davvero.",
		"Comincio con calma. È parsimonia, non pigrizia.",
		"Se vi sembro con le mani in mano, non è così. Sto tenendo da parte.",
	},
	["cls.priest.battle.w30.ward.014"] = {
		"Niente sprechi sui graffi. Ai graffi ci pensa chi combatte davanti.",
		"Un taglietto può aspettare, uno profondo no. Quasi tutta l'arte sta nel distinguerli al volo.",
		"Graffio: lascia stare. Squarcio: rispondi. Tienila semplice.",
	},
	["cls.priest.battle.w30.ward.015"] = {
		"sfiora la spalla di un compagno di passaggio, una promessa senza parole, e arretra.",
		"rivolge a chi sta davanti un cenno che vuol dire: vai, ci penso io.",
		"tocca appena il braccio del compagno più vicino, come un promemoria, e si scosta.",
	},
	["cls.priest.battle.w30.ward.016"] = {
		"Se scappa, non inseguitelo. Fin laggiù non posso seguirvi e tenervi vivi.",
		"Se fugge, lasciatelo. Il mio raggio finisce più o meno lì.",
		"Restate dove posso arrivare. La gloria oltre quel punto è affar vostro.",
	},
	["cls.priest.battle.w30.ward.017"] = {
		"Il primo colpo non spetta a me. Chi cura e si tira addosso la rabbia del nemico fa di un paziente due.",
		"Non tocca a me aprire le danze. Mi candiderei per il lavoro sbagliato.",
	},
	["cls.priest.battle.w30.ward.018"] = {
		"Combattete come se vi guardassi. Vi sto guardando.",
		"Siete tutti sulla mia lista. Nessuno viene depennato.",
		"Vi ho contati tutti. Alla fine voglio contarne lo stesso numero.",
	},
	["cls.priest.battle.w30.ward.019"] = {
		"fa mezzo passo di lato, perché nessuna schiena copra la visuale.",
		"si piazza dove ogni compagno sia raggiungibile in quattro passi al massimo.",
		"si sposta di un passo a sinistra, poi torna, e sceglie il punto da cui si vede di più.",
	},
	["cls.priest.battle.w30.ward.020"] = {
		"Se picchia più forte di quanto sembri, la risposta deve essere pronta prima del secondo colpo, non dopo.",
		"Risposta pronta prima del secondo colpo. Mai dopo.",
	},
	["cls.priest.battle.w30.ward.021"] = {
		"Sto in fondo. Non costringetemi a venire avanti: là non servo a niente.",
		"Vedermi in prima linea vorrebbe dire che qualcosa è andato storto sul serio.",
		"L'ultima fila è mia. Nessuno ha bisogno di me più avanti di così.",
	},
	["cls.priest.battle.w30.ward.022"] = {
		"Quelli rumorosi me lo dicono, quando hanno male. Quelli zitti li devo leggere.",
		"C'è chi impreca quando viene colpito e chi ammutolisce. Tengo d'occhio soprattutto chi ammutolisce.",
		"Il chiasso vuol dire vivi. È il silenzio che ascolto.",
	},
	["cls.priest.battle.w30.ward.023"] = {
		"alza una mano verso chi combatte davanti, a metà tra una benedizione e un saluto.",
		"mormora una volta il nome di ciascun compagno, piano, come per contarli tutti.",
	},
	["cls.priest.battle.w30.ward.024"] = {
		"Attenti a dove mettete i piedi. Una caduta mi costa più di un taglio.",
		"Restate saldi sulle gambe. Coi tagli me la cavo meglio che con le caviglie rotte.",
		"Guardate dove mettete i piedi. Curo i tagli, non l'orgoglio.",
	},
	["cls.priest.battle.w30.ward.025"] = {
		"Se cado io, perdono chi li avrebbe rimessi in piedi. Basta questo per restare in disparte.",
		"Nessuno rialza chi rialza gli altri. Perciò sto a distanza.",
		"La mia pelle è anche la loro, a farla lunga. Resta indietro.",
	},
	["cls.priest.battle.w30.ward.026"] = {
		"Lasciate che si arrabbi con chi sta davanti, qualche colpo, prima di picchiare sul serio.",
		"Che la sua rabbia vada prima a chi sta davanti. Poi picchiate quanto vi pare.",
		"Il suo malumore se lo prenda prima chi sta davanti. Poi tutti dentro.",
	},
	["cls.priest.battle.w30.ward.027"] = {
		"si sistema al margine della mischia, dove il chiasso è più rado e la vista più ampia.",
		"scivola al margine della mischia, lo sguardo già al lavoro.",
		"trova il bordo tranquillo dello scontro e ci resta, vigile.",
	},
	["cls.priest.battle.w30.ward.028"] = {
		"Chi combatte dice 'tutto a posto' finché non crolla. Mi fido dei miei occhi, non della loro bocca.",
		"'Sto bene', dicono. In uno scontro nessuno è un testimone affidabile.",
	},
	["cls.priest.battle.w30.ward.029"] = {
		"Nessuno si butti dentro, per ora. Fatemi vedere come colpisce.",
		"Lasciatemi leggere un colpo prima di buttarvi tutti addosso.",
		"Un attimo. Uno scambio solo, così so cosa dovrò ricucire.",
	},
	["cls.priest.battle.w30.ward.030"] = {
		"In mezzo a tutto questo, qualcuno si scorderà che esisto. Sarà proprio lui ad avere bisogno di me.",
		"C'è sempre chi scorda che qualcuno cura. È lui che tengo d'occhio.",
	},
	["cls.priest.battle.w30.ward.031"] = {
		"fissa le spalle di chi sta davanti, dove un barcollare si vede prima che altrove.",
		"guarda le ginocchia di chi sta davanti più che il nemico: sono le ginocchia ad avvisare per prime.",
		"guarda come si regge chi sta davanti, in attesa del primo cedimento.",
	},
	["cls.priest.battle.w30.ward.032"] = {
		"Allargatevi un po'. Un solo fendente non deve costarmi quattro cure.",
		"Non state ammucchiati. Meglio chiudere una ferita sola che cinque uguali.",
		"Sparpagliatevi. Che ne colpisca uno, non tutti.",
	},
	["cls.priest.battle.w30.ward.033"] = {
		"Loro prendono i colpi, io la colpa se qualcuno cade. Mi pare equo.",
		"Il loro mestiere è farsi colpire. Il mio è prendermene la colpa.",
	},
	["cls.priest.battle.w30.ward.034"] = {
		"Andate. Siete coperti.",
		"Andate. Qui nessuno cade senza che io lo veda.",
		"Su, andate. Vi tengo tutti.",
	},
	["cls.priest.battle.w30.ward.035"] = {
		"sceglie un punto dietro chi sta davanti, un po' di lato, fuori dall'arco di qualsiasi fendente.",
		"si tiene fuori dalla portata del nemico, dietro e di lato.",
	},
	["cls.priest.battle.w30.ward.036"] = {
		"Due feriti insieme: lì comincia il difficile. Scelgo chi lo tiene ancora impegnato.",
		"Se mi servono in due nello stesso momento, vince chi sta davanti. Il resto è senso di colpa per dopo.",
		"Una cura, due ferite: prima chi sta davanti, e all'altro le mie scuse.",
	},
	["cls.priest.battle.w30.ward.037"] = {
		"Siete in tanti da tenere d'occhio. Fatevi male a turno, per cortesia.",
		"Quanta gente. Fatevi venire bisogno di me un po' per volta, d'accordo?",
	},
	["cls.priest.battle.w30.ward.038"] = {
		"Il mio lavoro nei primi secondi è soprattutto non fare niente, e farlo bene.",
		"Aspetta. Non spendere. Guarda. La preghiera più difficile è quella trattenuta.",
		"Per ora niente. Ci vuole più disciplina di quanto sembri.",
	},
	["cls.priest.battle.w30.ward.039"] = {
		"abbassa la voce a un mormorio continuo, pronto a farne una preghiera al primo segnale.",
		"tiene vivo un mormorio sommesso, una preghiera in attesa del suo momento.",
	},
	["cls.priest.battle.w30.ward.040"] = {
		"Se si gira su di te, non correre verso di me. Portalo dall'altra parte.",
		"Ti hanno preso? Va bene. Ma non trascinarmelo qui quando vieni a farti curare.",
		"Se ti insegue, scappa lontano da me, non verso di me.",
	},
	["cls.priest.battle.w30.ward.041"] = {
		"Un compagno che conosco poco è un paziente più difficile. Non so quanto nasconde.",
		"Gli sconosciuti nascondono le ferite. Li guardo meglio.",
	},
	["cls.priest.battle.w30.ward.042"] = {
		"lascia a chi sta davanti un attimo di vantaggio, poi lo segue a distanza prudente.",
		"aspetta lo scontro in prima fila prima di muovere un passo.",
		"lascia entrare prima i combattenti e conta fino a due prima di seguirli.",
	},
	["cls.priest.battle.w30.ward.043"] = {
		"Se miri a me, non miri a loro. Lo scambio mi sta bene.",
		"Vieni pure da me. Ogni colpo che prendo io è uno in meno per loro.",
		"Io al posto loro? Volentieri.",
	},
	["cls.priest.battle.w30.ward.044"] = {
		"Lungo o breve? Guarda il primo scambio e decidi quanto può costare ogni cura.",
		"I primi istanti mi dicono se è una corsa o un assedio.",
	},
	["cls.priest.battle.w30.ward.045"] = {
		"Chiunque cada per primo, sono già in cammino. Cercate di non essere voi.",
		"Nessuno cade per primo. D'accordo? Bene.",
		"Se dovete cadere, cadete. Arriverò in fretta.",
	},
	["cls.priest.muse.w30.bedside.001"] = {
		"La febbre sale appena chi veglia distoglie lo sguardo. Ho imparato a distoglierlo solo apposta, e per poco.",
		"Le febbri sanno scegliere il momento. Aspettano che chi le sorveglia si alzi a prendere altra acqua.",
	},
	["cls.priest.muse.w30.bedside.002"] = {
		"fruga in un mazzetto di erbe secche annusandole, e mette da parte quelle amare che vanno bene per le febbri.",
		"sbriciola una foglia secca tra le dita e la annusa, soppesandola, come si scelgono le erbe per un malato.",
	},
	["cls.priest.muse.w30.bedside.003"] = {
		"I malati chiedono scusa. Per l'odore, per il disturbo, per il catino che serve ancora. Non ho mai trovato la risposta che li faccia smettere.",
		"Di tutto quello che dice chi è costretto a letto, «scusa il disturbo» è la frase che sento di più. Ed è quella che mi piace di meno.",
	},
	["cls.priest.muse.w30.bedside.004"] = {
		"Per le buone notizie nessuno manda a chiamare un sacerdote. Me ne ricorderei.",
		"Ci hai mai fatto caso? Quando bussano alla porta di un sacerdote, non è mai per una festa.",
	},
	["cls.priest.muse.w30.bedside.005"] = {
		"Una famiglia al capezzale ha bisogno di un compito. Prendere acqua, scaldare il brodo, trovare un'altra coperta. Le mani in ozio, vicino a un letto, finiscono per torcersi.",
		"Mando i parenti a prendere un'acqua di cui non c'è bisogno. Così la preoccupazione ha un posto dove camminare.",
		"La gente in ansia è una cattiva compagnia per un malato. Dagli un secchio in mano e diventa utile, e più silenziosa.",
	},
	["cls.priest.muse.w30.bedside.006"] = {
		"Nessuno dice agli accoliti quanta parte del lavoro consista nel girare la gente nel letto. Ogni poche ore, perché la pelle non si rompa. Nessuna preghiera lo sostituisce.",
		"La grazia chiude una ferita in un attimo. Per evitare le piaghe a chi non si alza più servono due braccia e un orario.",
	},
	["cls.priest.muse.w30.bedside.007"] = {
		"La vecchiaia non è una ferita. Non posso chiuderla, e non fingerò di poterlo fare.",
		"Per l'essere molto vecchi non c'è cura. Solo compagnia, e un cuscino più morbido.",
		"La vecchiaia non vuole niente dalle mie preghiere. Una sedia accostata, e nessuno che abbia fretta.",
	},
	["cls.priest.muse.w30.bedside.008"] = {
		"La piaga di Lordaeron arrivò col grano, dicono le cronache. I sacerdoti di là benedissero il pane che avrebbe svuotato i loro villaggi.",
		"A Lordaeron, così si racconta, il male arrivò nei sacchi di grano. Qualcuno avrà benedetto quelle pagnotte, credendoci fino in fondo.",
	},
	["cls.priest.muse.w30.bedside.009"] = {
		"Alcuni guaritori di Lordaeron restarono accanto ai malati di piaga fino alla fine, raccontano, e anche oltre, quando i malati si rialzarono. Ci penso ogni volta che ho la tentazione di lasciare un capezzale troppo presto.",
		"Negli anni della piaga ci fu chi non lasciò mai i lazzaretti. I racconti non concordano su che fine abbiano fatto. Concordano sul fatto che rimasero.",
	},
	["cls.priest.muse.w30.bedside.010"] = {
		"Lavarsi tra un letto e l'altro, sempre, anche quando sembra sciocco. Lordaeron ha pagato quella regola, e ogni guaritore venuto dopo l'ha ereditata.",
		"Mani pulite da un letto all'altro. È la regola più noiosa del mestiere, e quella che gli anni della piaga hanno scritto più chiaro.",
	},
	["cls.priest.muse.w30.bedside.011"] = {
		"I bambini con la febbre fanno sempre la stessa domanda. Rispondo ogni volta come se fosse nuova. Per loro lo è.",
		"Un bambino malato chiede dieci volte in un'ora se il cane ha mangiato. La decima risposta conta quanto la prima.",
	},
	["cls.priest.muse.w30.bedside.012"] = {
		"Acqua, un panno pulito e qualcuno che non parli troppo. È quasi tutto ciò che serve a una stanza di malati, e di solito la terza cosa sono io.",
		"A una stanza di malati servono tre cose: acqua, lenzuola pulite e una persona silenziosa. Il silenzio lo porto io.",
	},
	["cls.priest.muse.w30.bedside.013"] = {
		"Alla fine ogni stanza di malati ha lo stesso odore: aceto, sego e paglia vecchia. Lo riconoscerei a occhi bendati.",
		"Aceto sul pavimento, sego sul davanzale, paglia che andava cambiata. L'odore di una stanza di malati mi resta addosso per ore.",
	},
	["cls.priest.muse.w30.bedside.014"] = {
		"prova il calore della tazza contro l'interno del polso prima di bere, un'abitudine portata via dai capezzali.",
		"accosta prima la tazza all'interno del polso, come si fa col brodo destinato a qualcuno che non può lamentarsi.",
	},
	["cls.priest.muse.w30.bedside.015"] = {
		"Nel delirio la gente chiama qualcuno che non c'è. Non fingo di essere quella persona. Dico solo che sono qui, e sembra bastare.",
		"Quando chi delira mi chiama col nome di un altro, non rispondo a quel nome. Resto solo dove può sentire la sedia scricchiolare.",
	},
	["cls.priest.muse.w30.bedside.016"] = {
		"Dopo una lunga malattia, la prima cosa che provo alla fine è sollievo. La seconda è vergogna per la prima. Ho smesso di scusarmi con me per entrambe.",
		"Certe morti arrivano come una grazia, e una parte di me ringrazia prima che il resto riesca a fermarla.",
	},
	["cls.priest.muse.w30.bedside.017"] = {
		"Chi è in lutto ha bisogno di qualcuno con cui arrabbiarsi. Di solito la persona più vicina sono io. Li lascio fare, e quelle parole non me le porto via.",
		"Il dolore grida contro chi gli sta accanto, e il sacerdote è quasi sempre lì. Non ce l'ha con me. Me lo ripeto due volte.",
	},
	["cls.priest.muse.w30.bedside.018"] = {
		"«Ha sofferto?» è la domanda che fanno tutte le famiglie. Racconto quello che ho visto, e scelgo da quale parte cominciare.",
		"Quando mi chiedono se ha fatto male, non mento mai. Però scelgo bene l'ordine: prima la quiete della fine, poi le ore difficili che l'hanno preceduta.",
	},
	["cls.priest.muse.w30.bedside.019"] = {
		"Chi resta regge bene davanti alla fossa. È un mese dopo, al mercato, davanti a un formaggio che piaceva al morto, che crolla. Cerco di passare di lì, in quei giorni.",
		"Il lutto ha un calendario in ritardo. Il funerale è affollato; il decimo giorno dopo non c'è nessuno. È quello il giorno in cui vale la pena di passare.",
		"Nella prima settimana tutti vanno a trovare chi è in lutto. Io mi segno di bussare nella quinta, quando la casa si è fatta silenziosa.",
	},
	["cls.priest.muse.w30.bedside.020"] = {
		"Ho mangiato più pane da funerale di qualsiasi fornaio. Chi è in lutto sfama il sacerdote: è il suo modo di dire l'indicibile.",
		"Da ogni casa in lutto esco con una pagnotta. Ho smesso di rifiutarla. Il pane non c'entra.",
	},
	["cls.priest.muse.w30.bedside.021"] = {
		"Davanti a una morte sono i bambini a fare le domande utili. Dove vanno gli stivali? Chi dà da mangiare alle galline?",
		"Un bambino in lutto vuole sapere chi avrà il cappello. Non è crudeltà. È il mondo che si rimette in ordine.",
	},
	["cls.priest.muse.w30.bedside.022"] = {
		"«Andrà tutto bene» è l'unica frase che non dico mai a un capezzale. «Io resto» è vera, e fa quasi lo stesso lavoro.",
		"Non prometto guarigioni. Prometto compagnia. Quella posso mantenerla sempre.",
		"Un conforto costretto a mentire non vale le parole che costa.",
	},
	["cls.priest.muse.w30.bedside.023"] = {
		"Le famiglie dicono al morente che ha un aspetto migliore. Non le smentisco, ma non mi unisco al coro. Nella stanza dev'esserci qualcuno a cui si possa chiedere la verità.",
		"Quando i parenti dicono «sarai in piedi per la mietitura», gli occhi del malato cercano i miei. Non annuisco. Gli prendo la mano, e capisce.",
	},
	["cls.priest.muse.w30.bedside.024"] = {
		"muove le labbra su una frase breve e semplice, di quelle che si dicono a una famiglia in attesa sulla porta, poi la ripete cambiando una parola.",
		"ripassa qualche parola a labbra chiuse, come si prova una brutta notizia, e nessuna sembra andare bene.",
	},
	["cls.priest.muse.w30.bedside.025"] = {
		"Certi in lutto mi vogliono a tavola. Altri mi vogliono via prima che l'acqua bolla. Imparare a distinguerli già dalla soglia mi ha preso più tempo di qualsiasi rito.",
		"Un conforto che non se ne va quando glielo chiedi non è conforto. Ho imparato a prendere il mantello al primo segnale.",
	},
	["cls.priest.muse.w30.bedside.026"] = {
		"Chi resta continua per un po' ad apparecchiare con due tazze. Non ho mai detto niente. Anche la seconda tazza fa parte del lutto.",
		"Quando una vedova apparecchia per due, mi siedo al posto vuoto se me lo permette, e bevo quello che mi versa.",
	},
	["cls.priest.muse.w30.bedside.027"] = {
		"Trecento pagine di riti, e nemmeno una su cosa dire a un bambino davanti a una tomba. Grazie, libro.",
		"Qui dentro c'è una preghiera per ogni raccolto, e nessuna per una madre che ha appena sepolto suo figlio. Libro inutile.",
	},
	["cls.priest.muse.w30.bedside.028"] = {
		"Mi hanno chiesto di vegliare un cavallo da aratro che moriva. L'ho fatto. Il contadino ne aveva più bisogno del cavallo, e forse anch'io.",
		"Non tutti i letti di morte hanno una persona sopra. Anche i vecchi cani e i cavalli da aratro hanno la loro veglia, se qualcuno la chiede. Qualcuno la chiede sempre.",
	},
	["cls.priest.muse.w30.bedside.029"] = {
		"Quando una malattia corre per un accampamento, qualcuno deve decidere chi dorme nella tenda dei malati. Di solito quel qualcuno porta una tunica.",
		"La febbre, negli spazi stretti, si diffonde più in fretta dei pettegolezzi. Il primo lavoro non è una preghiera: è spostare i sani in fondo.",
	},
	["cls.priest.muse.w30.bedside.030"] = {
		"Il suono più bello a un capezzale? Un malato che si lamenta del brodo. Vuol dire che la febbre ha mollato.",
		"Quando un malato chiede il sale, il peggio è passato. Vicino alla fine, del sale non importa a nessuno.",
		"«Questa minestra è fredda.» Le parole più dolci di qualsiasi stanza di malati.",
	},
	["cls.priest.muse.w30.bedside.031"] = {
		"si sfrega i palmi a lungo, la vecchia abitudine di scaldarsi le mani prima di toccare un febbricitante, che poi si scaldino o no.",
		"tiene le mani vicine e muove le dita, come fanno i guaritori prima di posare la mano su una fronte che scotta, perché il tocco non faccia trasalire.",
	},
	["cls.priest.muse.w30.bedside.032"] = {
		"sciacqua un pezzo di stoffa, lo strizza e lo stende ad asciugare, perfettamente squadrato, come si stendono i panni in una stanza di malati ben tenuta.",
		"distende un panno umido su un ginocchio e lo piega in tre, una piega da capezzale, rapida e precisa.",
	},
	["cls.priest.muse.w30.bedside.033"] = {
		"traccia piano una linea con un dito sulla propria fronte, gli occhi socchiusi, come si liscia la fronte di chi ha la febbre.",
		"si porta il dorso della mano alla fronte per abitudine, come per sentire la febbre, e non trova niente di cui riferire.",
	},
	["cls.priest.muse.w30.bedside.034"] = {
		"si siede proprio sul bordo del primo sedile a portata, l'abitudine di chi aspetta da un momento all'altro una chiamata a un capezzale.",
		"non si sistema mai del tutto, un piede arretrato per potersi alzare subito: la postura di chi riceve spesso chiamate.",
	},
	["cls.priest.muse.w30.bedside.035"] = {
		"versa una tazza piena solo per un terzo, la misura che si versa a chi è troppo debole per reggerne di più, e la osserva un istante prima di bere.",
		"riempie una tazza per un terzo, con cura, una misura da capezzale, e solo dopo sembra ricordarsi che è per sé.",
	},
	["cls.priest.muse.w30.bedside.036"] = {
		"Regola della stanza dei malati: se ti senti svenire, siediti per terra, non sul malato.",
		"La prima cosa che insegno a chi mi aiuta al capezzale: dov'è il catino. La seconda: dov'è la porta.",
	},
	["cls.priest.muse.w30.bedside.037"] = {
		"Le febbri si spezzano, oppure si spezzano le persone. Ho una preferenza netta, e alla febbre lo faccio sapere.",
		"Ogni febbre finisce in uno di due modi. Io resto lì e mi batto per quello buono.",
	},
	["cls.priest.muse.w30.bedside.038"] = {
		"Non bisbigliate vicino a chi muore. Sente che bisbigliate, e lo spaventa più delle parole chiare.",
		"Vicino a un malato parlate normalmente. Bisbigliare gli dice soltanto quanto è grave.",
	},
	["cls.priest.muse.w30.bedside.039"] = {
		"La frase più dura che pronuncio è «è ora di mandare a chiamare gli altri». Da lì in poi, in quella casa tutto cambia velocità.",
		"Capire quando smettere di curare e cominciare a fare compagnia è tutta l'arte. Troppo presto è crudele. Troppo tardi, peggio.",
	},
	["cls.priest.muse.w30.bedside.040"] = {
		"Nelle terre toccate dalla piaga, vegliare un morto ha un altro senso: guardi che resti giù. Spero di non dover mai imparare quel genere di pazienza.",
		"Dove la piaga indugia ancora, chi veglia i morti tiene qualcosa di pesante a portata di mano. L'ho sentito raccontare senza alcuna voglia di scherzare.",
	},
	["cls.priest.muse.w30.bedside.041"] = {
		"Qualunque cosa si dica dell'Argent Dawn, i suoi guaritori vegliano i malati di piaga senza chiedere a nessuno sotto quale stendardo stia. Una buona regola per qualsiasi capezzale.",
		"L'Argent Dawn, dice la gente, cura chi è toccato dalla piaga senza chiedere da che parte venga. Di tutto ciò che si racconta di loro, è la parte che conservo.",
	},
	["cls.priest.muse.w30.bedside.042"] = {
		"Anche la storia di Stratholme è una storia di capezzale: un principe che decise che i malati erano già morti. Ogni sacerdote dovrebbe leggerla una volta, e giurare a se stesso di non avere mai tanta certezza.",
		"A Stratholme, raccontano le cronache, i malati furono giudicati perduti prima di morire, e uccisi insieme ai sani. Ci penso ogni volta che mi viene da dire che un malato non ha speranza.",
	},
	["cls.priest.muse.w30.bedside.043"] = {
		"allenta un poco il nodo del cordone in vita, come si allenta il colletto a chi fatica a trovare riposo.",
		"scioglie una piega della tunica all'altezza della gola, un piccolo gesto di sollievo imparato al capezzale.",
	},
	["cls.priest.muse.w30.bedside.044"] = {
		"fissa il vuoto a lungo con un'espressione tenuta accuratamente neutra, la faccia che si porta sulla soglia prima di parlare a una famiglia.",
		"compone il viso in qualcosa di quieto e fermo, la faccia delle brutte notizie, poi la lascia andare.",
	},
	["cls.priest.muse.w30.counsel.001"] = {
		"Quasi tutti quelli che chiedono un consiglio sanno già cosa faranno. Vogliono solo qualcuno che li senta dirlo ad alta voce.",
		"Consigliare è metà ascolto e metà attesa che l'altro inciampi nella risposta che si era portato da casa.",
		"Di rado la gente ha bisogno dei miei consigli. Le serve una faccia tranquilla a cui dire la propria risposta.",
	},
	["cls.priest.muse.w30.counsel.002"] = {
		"La cosa più difficile, quando si consiglia, è non riempire il silenzio. La gente dice la cosa vera subito dopo la pausa in cui vorrei parlare io.",
		"Aspetta un momento più di quanto sembri educato. È lì che di solito arriva la frase vera.",
		"Il silenzio è la domanda che faccio più spesso, e la gente vi risponde meglio che a qualunque domanda potessi formulare.",
	},
	["cls.priest.muse.w30.counsel.003"] = {
		"Porto i segreti degli altri come un mulo porta il sale: non è roba mia, pesa, e non devo assaggiarla.",
		"Quello che si dice a un sacerdote resta al sacerdote. Nessuno precisa che lo segue anche nei lunghi cammini, senza chiedere permesso.",
		"Per strada tutti portano uno zaino. Io porto lo zaino e le cose che la gente mi ha detto per non doverle più tenere.",
	},
	["cls.priest.muse.w30.counsel.004"] = {
		"fa per dire qualcosa, si ferma e serra le labbra, come se una parola affidata da qualcun altro stesse per sfuggire.",
		"si interrompe a metà frase e la lascia cadere, a guardia di qualcosa che non spetta a {g:lui|lei} raccontare.",
	},
	["cls.priest.muse.w30.counsel.005"] = {
		"C'è un modo di annuire che vuol dire \"continua\" e un altro che vuol dire \"ho sentito abbastanza\". Imparare la differenza mi ha preso più di qualunque preghiera.",
		"Un piccolo \"mh\" al momento giusto fa più di una pagina di saggezza. Dice all'altro che la porta è ancora aperta.",
	},
	["cls.priest.muse.w30.counsel.006"] = {
		"Il viandante che si siede accanto a un sacerdote al tavolo di una locanda e comincia con \"non è niente, davvero\" parlerà fino alla chiusura.",
		"\"Scusa il disturbo, però\" è l'inizio di ogni lunga conversazione che abbia mai avuto con uno sconosciuto.",
	},
	["cls.priest.muse.w30.counsel.007"] = {
		"Quando qualcuno mi chiede cosa fare, la risposta onesta spesso è \"non lo so\". Ho imparato a dirla, e poi a restare.",
		"\"Non lo so\" è un buon consiglio, se non ti alzi e te ne vai subito dopo averlo detto.",
	},
	["cls.priest.muse.w30.counsel.008"] = {
		"Non devi dirmelo per forza. Ma se lo fai, finisce qui, con me.",
		"Dillo o non dirlo. In ogni caso, niente di quello che dici va oltre me.",
	},
	["cls.priest.muse.w30.counsel.009"] = {
		"Certi segreti si raccontano a un sacerdote per smettere di portarli. Li prendo, e pesano esattamente quanto prima.",
		"Un segreto consegnato non diventa più leggero, si divide soltanto. Ho finito per pensare che tutta la misericordia stia lì.",
		"Raccontare un segreto non lo dimezza. Lo raddoppia, e una delle due copie se ne va con me. A quanto pare basta.",
	},
	["cls.priest.muse.w30.counsel.010"] = {
		"Certi sacerdoti fanno voto di silenzio per un periodo. Li ho sempre ammirati, e ho sempre sospettato che lo romperei chiedendo il sale.",
		"Chi tra i sacerdoti fa voto di silenzio dice che non si tratta di tacere. Si tratta di scoprire quanta parte del proprio parlare era rumore.",
	},
	["cls.priest.muse.w30.counsel.011"] = {
		"resta a lungo in silenzio, le mani giunte, con la quiete di chi è abituato più ad ascoltare che a parlare.",
		"tace così a lungo e con tanta naturalezza che il silenzio comincia a sembrare un mestiere.",
	},
	["cls.priest.muse.w30.counsel.012"] = {
		"Un consiglio dato troppo presto è solo rumore con buone intenzioni. Cerco di aspettare che l'altro abbia finito le sue ragioni.",
		"Il consiglio vuole il momento maturo. Offrilo prima che qualcuno abbia svuotato le sue scuse e rimbalza.",
		"Le parole sagge buttate in qualcuno ancora arrabbiato affondano senza un'increspatura. Aspetto che la rabbia si stanchi, poi parlo.",
	},
	["cls.priest.muse.w30.counsel.013"] = {
		"La gente prende i consigli di un sacerdote come una tisana amara: con educazione, tutta in una volta, e poi mai più.",
		"Il mio consiglio migliore viene ignorato, il peggiore ricordato, e le battute buttate lì mi tornano indietro come saggezza. Consigliare è una lotteria.",
	},
	["cls.priest.muse.w30.counsel.014"] = {
		"La parola tagliente arriva così facile quando qualcuno non ascolta. La tengo dietro i denti. Non ogni verità deve ferire.",
		"Potrei dire esattamente cosa non va in loro, e avrei ragione. Avere ragione è la cosa più a buon mercato che un consigliere possa offrire.",
	},
	["cls.priest.muse.w30.counsel.015"] = {
		"Comincia da dove vuoi. Anche dal mezzo va bene. Ti seguo.",
		"Non serve partire dall'inizio. Parti da ciò che fa più rumore.",
	},
	["cls.priest.muse.w30.counsel.016"] = {
		"Per strada la gente mi racconta cose che non direbbe mai a un vicino. Uno sconosciuto con la veste, già sparito al paese dopo, è più sicuro di un amico.",
		"A me ci si confida facilmente perché me ne vado. Gli sconosciuti contano sulla strada per portarsi via i segreti insieme a me.",
	},
	["cls.priest.muse.w30.counsel.017"] = {
		"Ascoltare è la metà più grande di questo lavoro, e l'unica che nessuno ringrazia. Giusto così. Fatto bene, non si vede.",
		"Nessuno se ne va lodando il modo in cui è stato ascoltato. Se ne vanno dicendo che stanno meglio e non sanno perché. Il mestiere è quello.",
		"Di tutto il lavoro, l'ascolto è la parte che si vede meno. Un buon orecchio non lascia segni, solo qualcuno che se ne va un po' più dritto.",
	},
	["cls.priest.muse.w30.counsel.018"] = {
		"piega appena la testa da un lato, la postura di chi ha ascoltato molti guai ed è pronto a sentirne un altro.",
		"si sistema in un'immobilità attenta e tranquilla, come se qualcuno potesse sedersi da un momento all'altro con qualcosa da dire.",
	},
	["cls.priest.muse.w30.counsel.019"] = {
		"Certe cose che mi hanno detto le porterò con me fino alla fine. È il patto, e l'ho accettato volentieri, anche se non alla leggera.",
		"Il silenzio di un sacerdote è una specie di tomba per le parole degli altri. Una tomba gentile, spero: lì dentro non si riesuma niente.",
	},
	["cls.priest.muse.w30.counsel.020"] = {
		"Metà dei consigli che mi chiedono si riduce a una domanda: gliel'hai chiesto? Di solito no. Di solito preferiscono chiederlo a me.",
		"Se sposarsi, se partire, se perdonare il fratello. Quasi sempre la persona a cui chiedere sta da un'altra parte.",
	},
	["cls.priest.muse.w30.counsel.021"] = {
		"A volte tacere è tutto il consiglio. Una mano sul tavolo, una tazza versata, e il silenzio fa il lavoro che le parole guasterebbero.",
		"Ci sono pene che una frase renderebbe solo più piccole. Per quelle tengo la bocca chiusa e l'attenzione aperta.",
	},
	["cls.priest.muse.w30.counsel.022"] = {
		"Il mio mestiere è ascoltare, non giudicare. Se vuoi qualcuno che ti dia ragione, cercati un amico.",
		"Ascolterò tutto. Solo che non finirò con \"e avevi ragione\". Quella parte dovrai mettercela tu.",
	},
	["cls.priest.muse.w30.counsel.023"] = {
		"Il peggior consiglio che posso dare è la bugia consolante. Calma per un'ora e costa un anno.",
		"Una bugia gentile agisce in fretta e svanisce male. Preferisco dire una cosa vera con garbo e vederla metterci di più.",
	},
	["cls.priest.muse.w30.counsel.024"] = {
		"spezza in due un tozzo di pane per abitudine, come se qualcuno stesse per sedersi di fronte e mettersi a parlare.",
		"tira fuori una seconda tazza senza pensarci, il riflesso di chi si aspetta compagnia con un peso da condividere, poi la rimette a posto in silenzio.",
	},
	["cls.priest.muse.w30.counsel.025"] = {
		"La domanda dietro la domanda è quella che vale una risposta. Qualcuno chiede se un voto si può rompere e intende: qualcuno mi rispetterà ancora?",
		"Raramente qualcuno chiede ciò per cui è venuto. La prima domanda è un'avanguardia; quella vera aspetta più indietro per capire se è sicuro.",
	},
	["cls.priest.muse.w30.counsel.026"] = {
		"Stare zitti non è lo stesso che ascoltare. Posso tacere ed essere del tutto altrove. Ascoltare vuol dire restare lì mentre l'altro parla.",
		"Il silenzio da solo costa poco. Quello che ascolta costa attenzione, ed è l'attenzione la moneta che mi finisce per prima.",
	},
	["cls.priest.muse.w30.counsel.027"] = {
		"Prenditi il tuo tempo. Non devo andare in nessun posto dove non si possa arrivare tardi.",
		"Nessuna fretta. Qualunque cosa sia, ha aspettato fin qui; può aspettare che tu trovi le parole.",
	},
	["cls.priest.muse.w30.counsel.028"] = {
		"La stanchezza aiuta a consigliare più di quanto vorrei ammettere. Quando a chi ascolta si chiudono gli occhi, la gente va al sodo.",
		"I consiglieri più gentili si sentono raccontare le storie più lunghe. Sospetto che una faccia un po' annoiata sia il segreto della brevità.",
	},
	["cls.priest.muse.w30.counsel.029"] = {
		"Quando qualcuno mi racconta una cosa di cui si vergogna, la prima cosa che guarda è la mia faccia. Ho fatto pratica perché resti uguale a prima.",
		"La cosa più gentile davanti a un segreto vergognoso è non trasalire. Ti perdonano tutto tranne quel guizzo negli occhi.",
	},
	["cls.priest.muse.w30.counsel.030"] = {
		"apre la bocca per dare un'opinione a nessuno, ci ripensa e la richiude con un'aria vagamente soddisfatta.",
		"comincia a dire qualcosa di pungente a proposito di niente, poi lascia le parole dove sono, come per esercizio.",
	},
	["cls.priest.muse.w30.counsel.031"] = {
		"Il consiglio ha una miccia lenta. Capita che la gente scopra, molto tempo dopo, che una frase scrollata di dosso ha finalmente un senso.",
		"Un consiglio è un seme che non vedi mai germogliare. Lo dici, l'altro se ne va, e se cresce cresce in un posto dove non passerai mai.",
	},
	["cls.priest.muse.w30.counsel.032"] = {
		"Il tuo segreto è al sicuro. Soprattutto perché metà l'ho già dimenticata, e l'altra metà è noiosa.",
		"I segreti li tengo benissimo. Un po' per dovere, un po' perché nessuno me li chiede mai.",
	},
	["cls.priest.muse.w30.counsel.033"] = {
		"Gli accoliti imparano a chiedere \"e poi?\". Sembra niente. Ha aperto più guai chiusi a chiave di qualunque domanda furba.",
		"La domanda migliore che conosco è breve: \"e cos'altro?\". La gente un cos'altro ce l'ha sempre.",
	},
	["cls.priest.muse.w30.counsel.034"] = {
		"Consigliare un amico è più difficile che consigliare uno sconosciuto. Con uno sconosciuto posso permettermi l'onestà; con un amico ho paura di perderlo.",
		"Agli sconosciuti do i consigli più limpidi. Agli amici quelli addolciti, meno utili e più vigliacchi, e li do lo stesso.",
	},
	["cls.priest.muse.w30.counsel.035"] = {
		"I guai degli altri restano nell'orecchio per un po' dopo che li hai sentiti. Li smaltisco camminando, piano, come un pasto troppo ricco.",
		"Ogni pena che mi raccontano lascia un'eco. Alcune svaniscono al primo incrocio; poche mi accompagnano per un bel pezzo di strada.",
	},
	["cls.priest.muse.w30.counsel.036"] = {
		"Non lo sistemerò io. Resterò qui mentre capisci se si può sistemare.",
		"Non posso risolverlo al posto tuo. Posso restare mentre lo guardi bene in faccia, ed è più di quanto sembri.",
	},
	["cls.priest.muse.w30.counsel.037"] = {
		"Un rimprovero fatto in privato può guarire. Lo stesso rimprovero davanti agli altri insegna solo a nascondersi meglio.",
		"Correggi qualcuno da solo e forse cambierà. Correggilo davanti a tutti e cambierà soltanto le persone di cui si guarda.",
	},
	["cls.priest.muse.w30.counsel.038"] = {
		"annuisce pensoso al nulla per un momento, poi smette, come accorgendosi che l'abitudine di ascoltare è andata avanti senza nessuno da ascoltare.",
		"emette un piccolo verso d'incoraggiamento rivolto a nessuno, quello che si fa per aiutare chi parla a fatica, e ne sembra un po' imbarazzato.",
	},
	["cls.priest.muse.w30.counsel.039"] = {
		"I segreti che pesano di più non sono quelli oscuri. Sono quelli piccoli e sciocchi di cui ci si vergogna: un debito, una gelosia, la paura dei cani.",
		"La gente immagina che un sacerdote ascolti segreti terribili. Per lo più ne sento di piccoli, tenuti dentro così a lungo che hanno messo i denti.",
	},
	["cls.priest.muse.w30.counsel.040"] = {
		"A volte il consiglio giusto è \"vai a dirglielo tu\". È quello che piace di meno e serve di più.",
		"Non porto scuse per conto di nessuno. Accompagno fino alla porta, se vogliono, ma le parole devono essere loro.",
	},
	["cls.priest.muse.w30.counsel.041"] = {
		"Chiedimi tutto tranne il nome del bambino. Di nomi non ne ho più, e su quelli brutti ho smesso con la diplomazia.",
		"Consigli su tutto, tranne che sui nomi dei bambini. Lì un parere onesto non te lo perdona nessuno.",
	},
	["cls.priest.muse.w30.counsel.042"] = {
		"C'è un potere nel sapere quello che mi hanno raccontato. Potrei fare del male ripetendo una sola frase. Tacere è il voto che continuo a scegliere.",
		"Basterebbe un segreto ripetuto per rovinare qualcuno. Di frasi così ne conosco qualcuna, e per questo misuro perfino le battute.",
	},
	["cls.priest.muse.w30.counsel.043"] = {
		"Una volta rispondevo a ogni domanda. Ora rispondo a circa metà, e al resto rispondo con un'altra domanda. Ci guadagnano tutti e due.",
		"Una domanda restituita spesso consiglia meglio di una risposta. Rende all'altro la sua stessa testa, un po' più in ordine.",
	},
	["cls.priest.muse.w30.counsel.044"] = {
		"resta per un po' con la schiena dritta senza dire una parola, come chi osserva un piccolo voto di silenzio di cui nessuno sa nulla.",
		"tiene le labbra chiuse con cura deliberata per un po', la disciplina privata di chi si esercita a tenere a freno la lingua.",
	},
	["cls.priest.muse.w30.counsel.045"] = {
		"si strofina la radice del naso, il gesto di chi ha portato la storia di qualcun altro e l'ha appena posata.",
		"ruota piano le spalle, come per scrollarsi di dosso il peso di qualcosa detto in confidenza.",
	},
	["cls.priest.muse.w30.counsel.046"] = {
		"si esercita in un'espressione mite e uniforme, la faccia da tenere mentre si ascolta qualcosa di difficile, e la mantiene finché non sembra naturale.",
		"distende il viso in una calma ferma, senza giudizio, e la prova come si prova un cardine.",
	},
	["cls.priest.muse.w30.counsel.047"] = {
		"lascia spazio accanto a sé senza pensarci, l'abitudine di chi spesso si ritrova uno sconosciuto seduto vicino.",
		"si scosta per fare posto a nessuno, per l'abitudine di essere la persona accanto a cui gli sconosciuti si siedono a parlare.",
	},
	["cls.priest.muse.w30.counsel.048"] = {
		"I consigli sono gratis. Seguirli costa extra, e nessuno paga mai.",
		"I consigli li do volentieri. È seguirli che nessuno si può permettere.",
	},
	["cls.priest.muse.w30.doubt.001"] = {
		"Le stagioni aride arrivano senza preavviso e restano quanto vogliono. Intanto il lavoro va avanti identico, e questa è la prova della fede oppure il suo surrogato.",
		"Ci sono periodi in cui pregare è seminare un campo che non germoglia. L'unico consiglio degli anziani: semina comunque, e non scavare per controllare i semi.",
	},
	["cls.priest.muse.w30.doubt.002"] = {
		"Tengo i miei dubbi lontani dagli occhi di chi ha paura. Non per ingannarli. A un malato non serve sapere che chi lo cura ha passato una brutta settimana.",
		"I miei dubbi li porto io. Chi viene da me spaventato trova la faccia ferma; alle mie domande ci penso dopo, per conto mio.",
	},
	["cls.priest.muse.w30.doubt.003"] = {
		"Non ho mai dubitato che qualcosa risponda. Dubito di chi chiede: se chiedo le cose giuste, e per le ragioni giuste.",
		"Il mio dubbio non ha mai guardato in alto. Punta su di me: sui miei motivi, sulla mia superbia, su quanto mi piace sentirmi indispensabile.",
	},
	["cls.priest.muse.w30.doubt.004"] = {
		"La Scarlet Crusade non dubita mai di niente. Ogni volta che mi tenta l'invidia per un credente sicuro al cento per cento, penso a loro, e l'invidia passa.",
		"La Scarlet Crusade mi ha tolto la voglia di certezze. Ne hanno più di chiunque, e guarda cosa ne è venuto fuori.",
	},
	["cls.priest.muse.w30.doubt.005"] = {
		"Mi è capitato di giudicare un viandante che non chinava il capo sul pasto. Una cosa piccola, brutta, sicurissima di sé. Comincia così, quello che temo di più nei sacerdoti.",
		"Appena ho la certezza di pregare più correttamente di qualcun altro, mi fermo e taccio per un po'. Quella sicurezza, se la nutri, mette i denti.",
	},
	["cls.priest.muse.w30.doubt.006"] = {
		"La gratitudine come esercizio: uno sconosciuto mi ha dato indicazioni giuste, il pane era raffermo solo un poco, niente mi ha morso. Ho ringraziato per tutte e tre le cose, ad alta voce, e la cosa aveva un che di ridicolo.",
		"Ho la piccola abitudine di ringraziare per le grazie più modeste: una panca, un pezzo di terra asciutta, una porta che non si è incastrata. Sono quelle che nessun altro si ricorda di nominare.",
	},
	["cls.priest.muse.w30.doubt.007"] = {
		"Ho fatto un voto che nessuno conosce: non rifiutare mai una preghiera a chi la chiede, per quanto sciocca sia la richiesta. Mi è toccato pregare per un'infinità di galline.",
		"Il mio voto privato: qualunque preghiera mi chiedano, la ottengono, senza domande. Capre smarrite, un mulo imbronciato, la cucina di un cugino. Tutto spedito in alto senza battere ciglio.",
	},
	["cls.priest.muse.w30.doubt.008"] = {
		"Un piccolo voto che rispetto: niente lamentele sulla strada prima di aver ringraziato per qualcosa incontrato lungo il cammino. Quasi sempre, quando l'ho trovato, la lamentela è già andata a male.",
		"Me lo sono promesso: prima un grazie, poi il brontolio, sempre. I brontolii sono rallentati moltissimo, e forse era quello lo scopo.",
	},
	["cls.priest.muse.w30.doubt.009"] = {
		"Ho infranto uno fra i miei piccoli voti e ho scoperto che dovevo perdonarmi prima di poterlo mantenere di nuovo. Questa parte della disciplina nessuno la nomina.",
		"Un voto rotto non chiude la faccenda. Il difficile è riprenderlo dopo, senza fare una tragedia della vergogna.",
	},
	["cls.priest.muse.w30.doubt.010"] = {
		"La vocazione è meno una fiamma che una lista di faccende. Pregare, studiare, rammendare la veste, pregare. Il sacro, se c'è, si nasconde nella ripetizione.",
		"Nessuno ti dice che una vocazione è soprattutto manutenzione. Ti presenti, fai le piccole cose, ti ripresenti. Quello che c'è di sacro sta tutto nel ripresentarsi.",
	},
	["cls.priest.muse.w30.doubt.011"] = {
		"Quando una preghiera viene esaudita, il dubbio non sparisce: cambia forma. Perché questa, e non quella che ho chiesto con tanta più forza?",
		"Una preghiera esaudita porta con sé la sua domanda: e allora perché l'altra no? Non ho mai trovato una risposta che non suonasse come una scusa.",
	},
	["cls.priest.muse.w30.doubt.012"] = {
		"Quando i dubbi alzano la voce, li scrivo in fondo al libro, chiari e tondi. Visti in inchiostro sono di solito più piccoli, e alcuni sono perfino buone domande.",
		"I miei dubbi finiscono nelle ultime pagine del libro, dove posso ritrovarli. Rileggendoli, mi stupisco di quanti si siano rivelati domande oneste e non minacce.",
	},
	["cls.priest.muse.w30.doubt.013"] = {
		"Certi giorni non so distinguere la fede dall'abitudine. Poi mi ricordo che l'abitudine è solo una fede che non ha più bisogno di annunciarsi.",
		"È la fede o la routine a mettermi in ginocchio? Ho smesso di chiedermelo. Le ginocchia non vedono la differenza, e sono loro a fare la fatica.",
	},
	["cls.priest.muse.w30.doubt.014"] = {
		"La mia fede non la possiedo. La scelgo, una volta dopo l'altra, e certe scelte richiedono più tempo di altre.",
		"Per me credere è meno un possesso che una decisione da rifare di continuo. Quasi sempre è rapida. Ogni tanto ci vuole un'intera camminata per arrivarci.",
	},
	["cls.priest.muse.w30.doubt.015"] = {
		"I sacerdoti che non dubitano mai sembrano più leggeri degli altri. Finché non arriva una domanda a cui non sanno rispondere: allora non hanno niente con cui piegarsi, e si spezzano.",
		"Gli incrollabili sembrano invidiabili fino al primo colpo vero. Il dubbio, a quanto pare, è ciò che permette a una fede di flettersi invece di schiantarsi.",
	},
	["cls.priest.muse.w30.doubt.016"] = {
		"Le risposte arrivano tardi e incartate male. Chiedi coraggio e magari ti tocca un periodo lungo e noioso che ti insegna a restare. Il pacco lo riconosci solo dopo.",
		"Chi risponde non usa mai la forma che ho chiesto. Settimane dopo mi volto e trovo la risposta lì, consegnata a regola d'arte, e ignorata da me.",
	},
	["cls.priest.muse.w30.doubt.017"] = {
		"Gli anziani insegnano che anche il silenzio è una risposta. Un insegnamento molto comodo per chi tace. Ci credo lo stesso, quasi sempre.",
		"'Nessuna risposta è una risposta', dicono i maestri. Ho notato che la frase funziona fin troppo bene in tutte le direzioni.",
	},
	["cls.priest.muse.w30.doubt.018"] = {
		"Quando i bambini chiedono se qualcosa ascolta davvero, do la risposta onesta: non lo so, ma a forza di chiedere ho imparato ad ascoltare meglio io. Sembrano sempre delusi. Giusto così.",
		"I bambini fanno la domanda migliore: c'è qualcuno? Dico loro la verità, cioè che continuo a controllare. La trovano una risposta pessima.",
	},
	["cls.priest.muse.w30.doubt.019"] = {
		"Il pericolo non è pregare poco. È pregare tantissimo e cominciare ad ammirarsi per questo.",
		"Diffida del sacerdote che sa esattamente quante preghiere ha detto. La superbia adora tenere il conto.",
	},
	["cls.priest.muse.w30.doubt.020"] = {
		"apre la bocca per pregare, non trova nulla di pronto, scrolla le spalle e si inginocchia comunque, in attesa che arrivino le parole.",
		"fa per parlare, si ferma senza niente da dire e china semplicemente il capo, lasciando che basti quello.",
	},
	["cls.priest.muse.w30.doubt.021"] = {
		"rigira tra le dita un cordino annodato, un nodo per ogni piccola promessa, e stringe quello che si è allentato.",
		"lavora su un nodo sfilacciato del cordino al polso finché non tiene saldo, come fanno certi sacerdoti con i propri voti privati.",
	},
	["cls.priest.muse.w30.doubt.022"] = {
		"se ne sta a fissare il nulla con la fronte aggrottata, l'aria di chi perde una discussione contro una voce che non ha detto una parola.",
		"borbotta qualche obiezione nel silenzio, aspetta una replica che non arriva e sembra, stranamente, cedere.",
	},
	["cls.priest.muse.w30.doubt.023"] = {
		"Il dubbio mi cammina accanto da così tanto che ormai gli voglio bene. Fa buone domande e non ruba mai il cibo.",
		"Il mio dubbio è un compagno di viaggio silenzioso. Non discute molto. Ogni tanto alza un sopracciglio, e io ricontrollo i miei ragionamenti.",
	},
	["cls.priest.muse.w30.doubt.024"] = {
		"C'è chi dice che la vocazione ti trova. La mia pare avermi trovato e poi essersi allontanata a guardare altro. Io continuo il lavoro finché non se ne ricorda.",
		"La vocazione non grida tutti i giorni. Quasi sempre è un tirare leggero, facile da scambiare per testardaggine. Lo seguo comunque.",
	},
	["cls.priest.muse.w30.doubt.025"] = {
		"La siccità non finisce mai con un segno. Mi accorgo soltanto, in un momento qualunque, che prego senza fatica da giorni e non ho notato quando è cominciato.",
		"Nessuno suona una campana quando la siccità passa. Me ne rendo conto dopo: le preghiere scorrono facili da un po', e l'inizio mi è sfuggito.",
	},
	["cls.priest.muse.w30.doubt.026"] = {
		"La fede va e viene. Il comportamento non è obbligato a fare lo stesso. Ho imparato a tenere fermo il secondo mentre la prima vaga.",
		"Quando non riesco a credere, mi comporto come chi crede, come si annaffia l'orto di un amico in viaggio.",
	},
	["cls.priest.muse.w30.doubt.027"] = {
		"Ho una sola regola per le mie preghiere: non metterci niente che non direi in faccia a un amico. Sono diventate più brevi e parecchio più sgarbate.",
		"Le mie preghiere hanno una legge: niente adulazione. Chi ascolta non sa che farsene, e io farei solo pratica di bugie.",
	},
	["cls.priest.muse.w30.doubt.028"] = {
		"Grazie. Per cosa, di preciso, lo capirò dopo.",
		"Grazie. Per niente di speciale. Così, in generale.",
	},
	["cls.priest.muse.w30.doubt.029"] = {
		"Ciao, dubbio. Siediti; puoi venire, ma non guidi tu.",
		"Dubbio, vecchio amico. Cammina con me, ma in silenzio.",
	},
	["cls.priest.muse.w30.doubt.030"] = {
		"La disciplina più dura non è il digiuno né la veglia. È fare il bene dove nessuno lo saprà mai, e non farci caso.",
		"Davanti alla folla la devozione riesce a tutti. La prova è la gentilezza silenziosa, non vista, che non riceve ringraziamenti e non ne vuole.",
	},
	["cls.priest.muse.w30.doubt.031"] = {
		"Anche nei periodi peggiori di dubbio le mani si giungono al momento giusto. Lo trovo commovente, oppure vagamente offensivo.",
		"La mente dubita, ma le mani sono devote. Continuano a fare i vecchi gesti senza consultarmi.",
	},
	["cls.priest.muse.w30.doubt.032"] = {
		"Non prometto mai a nessuno che una preghiera funzionerà. Nel momento in cui lo faccio, ho smesso di pregare e ho cominciato a vendere.",
		"'Andrà tutto bene' è una frase che ho cancellato dal mio vocabolario. Posso promettere di chiedere. La risposta non posso prometterla.",
	},
	["cls.priest.muse.w30.doubt.033"] = {
		"Delle mie preghiere senza risposta, quasi tutte le ho dimenticate. Qualcuna la tengo come un sasso in tasca, e la rigiro quando mi viene la tentazione della certezza.",
		"Mi tengo stretta una manciata di preghiere rimaste senza risposta. Non per rancore. Sono un buon contrappeso alla superbia.",
	},
	["cls.priest.muse.w30.doubt.034"] = {
		"fissa a lungo le mani aperte, le gira una volta e le congiunge di nuovo con un piccolo scuotere del capo.",
		"lascia che la preghiera si spenga a metà, considera il silenzio per un lungo momento, poi la porta a termine comunque, parola per parola, con cura.",
	},
	["cls.priest.muse.w30.doubt.035"] = {
		"fa un cenno secco verso l'alto, quel genere di ringraziamento che non chiede né si aspetta risposta.",
		"alza un attimo gli occhi e fa un piccolo cenno deciso, come si fa con un vicino per un favore troppo piccolo da nominare.",
	},
	["cls.priest.muse.w30.doubt.036"] = {
		"Quando una preghiera sembra rispondere proprio con le parole che speravo, mi viene il sospetto. Somiglia troppo alla mia voce.",
		"Le risposte che mi danno ragione su tutto sono quelle di cui mi fido meno. Chi ascolta non è mai stato così lusinghiero.",
	},
	["cls.priest.muse.w30.doubt.037"] = {
		"Ho fatto voto di finire ogni preghiera che comincio, comunque venga interrotta. Alcune le ho concluse ore dopo, in posti strani, nel mezzo di tutt'altro.",
		"Ogni preghiera che comincio arriva in fondo: è un mio piccolo voto. Qualcuna ha aspettato un giorno intero la sua ultima riga.",
	},
	["cls.priest.muse.w30.doubt.038"] = {
		"Da quella parte, ultimamente, è tutto molto quieto. Io continuo a parlare.",
		"Poche risposte da te, di recente. Va bene. Ho pazienza.",
	},
	["cls.priest.muse.w30.doubt.039"] = {
		"La vocazione chiede meno alle mie ginocchia che al mio carattere. In ginocchio ci resto un'ora. Tenere a freno la lingua con uno sciocco richiede vera devozione.",
		"Chi pensa che la disciplina più dura per un sacerdote sia la preghiera non ne ha mai visto uno mordersi la lingua davanti a uno sconosciuto maleducato.",
	},
	["cls.priest.muse.w30.doubt.040"] = {
		"fa per giungere le mani, esita a metà e le lascia così, né aperte né chiuse, per un lungo momento.",
		"tiene le mani giunte a metà, indecise, come se il gesto stesso fosse una domanda ancora da valutare.",
	},
	["cls.priest.muse.w30.doubt.041"] = {
		"traccia col polpastrello un piccolo segno all'interno del polso, promemoria privato di qualche promessa, e ci lascia ricadere sopra la manica.",
		"si sfiora per un attimo l'interno del polso, come per apporre un sigillo su una promessa che nessun altro conosce.",
	},
	["cls.priest.muse.w30.doubt.042"] = {
		"si ferma con l'acqua a metà, tiene la tazza un istante più del necessario e ringrazia brevemente, tra sé.",
		"rigira tra le dita una crosta di pane, dice una parola di ringraziamento e la mangia adagio, perché quella parola sia vera.",
	},
	["cls.priest.muse.w30.doubt.043"] = {
		"alza lo sguardo dalla preghiera con un lieve cipiglio, come chi ha appena sentito una voce nota rispondere in modo nuovo.",
		"si interrompe a metà preghiera, la testa inclinata, come se una parola fosse tornata indietro diversa, e la soppesa prima di proseguire.",
	},
	["cls.priest.muse.w30.doubt.044"] = {
		"pronuncia ad alta voce qualche parola di preghiera, si ferma e le ripete in silenzio, come se a voce suonassero troppo sicure di sé.",
		"prova una frase a voce alta, fa una smorfia lieve per quanto suona convinta, e prosegue a voce più bassa.",
	},
	["cls.priest.muse.w30.doubt.045"] = {
		"Grazie per quella piccola. L'ho notata.",
		"Eri tu, vero? Grazie. Piccola cosa, ma l'ho vista.",
	},
	["cls.priest.muse.w30.doubt.046"] = {
		"L'ho promesso. Lo mantengo, anche se nessuno controlla. Anzi, proprio per questo.",
		"Una promessa fatta in privato resta una promessa. Su, in piedi.",
	},
	["cls.priest.muse.w30.doubt.047"] = {
		"Non ti capisco. Continuerò comunque. Ti avverto.",
		"Certi giorni per me non hai alcun senso. Mi presenterò in ogni caso.",
	},
	["cls.priest.muse.w30.doubt.048"] = {
		"Se un giorno non avrò più nessun dubbio, che qualcuno mi tolga il libro.",
		"Certezze? Io? Aspetta un po'. Passano.",
	},
	["cls.priest.muse.w30.doubt.049"] = {
		"Per il pane senza muffa, grazie. Era un po' che non capitava.",
		"Pane senza niente di verde sopra. Lo prendo come un segno di benevolenza.",
	},
	["cls.priest.muse.w30.doubt.050"] = {
		"Nessuna risposta. La segno come 'ci penso'.",
		"Silenzio, come al solito. Lo prendo per un 'forse'.",
	},
	["cls.priest.muse.w30.dwarf.001"] = {
		"I chierici nanici presero la Luce da maestri umani durante la Seconda Guerra. Un umano ti porge una fede come un regalo. Un nano la rigira, controlla le cuciture e la tiene, se regge.",
		"La Luce è arrivata a Ironforge nei bagagli di un'alleanza. Quasi tutto ciò che i nani trovano degno di essere tenuto è arrivato così: su un carro, con un contratto.",
		"Sotto la montagna la Luce la portarono gli umani. La fornace ce l'hanno messa i nani.",
	},
	["cls.priest.muse.w30.dwarf.002"] = {
		"batte due volte le nocche sulla fibbia della cintura prima di chinare il capo, come certi sacerdoti nanici che bussano prima di entrare in una preghiera.",
		"bussa piano sulla prima cosa dura a portata di mano, abitudine diffusa tra i chierici di Ironforge: un colpo per la montagna, dicono, e uno per la Luce.",
		"picchietta due nocche sulla suola di uno stivale, fa un cenno a nessuno, e solo allora abbassa gli occhi: un nano che si assicura che qualcuno risponda prima di entrare.",
	},
	["cls.priest.muse.w30.dwarf.003"] = {
		"L'Explorers' League è tornata da Uldaman sostenendo che i nani furono plasmati nella pietra dai titani. Certi sacerdoti di Ironforge l'hanno presa male. A me è parsa stranamente consolante: fatti apposta, da mani attente.",
		"Se gli studiosi della League hanno ragione e i titani scolpirono i primi nani, allora la Luce è arrivata dopo, come un ospite invitato in una casa già costruita.",
		"I titani fecero il popolo della montagna, dicono gli archeologi. La Luce gli insegnò come usare il tempo. Non vedo perché un nano non possa tenersi tutte e due le cose.",
	},
	["cls.priest.muse.w30.dwarf.004"] = {
		"Una benedizione sulla birra? È benedetta da quando il birraio ha spillato la botte. Io controllo soltanto il lavoro.",
		"Il primo boccale di una botte nuova, i sacerdoti nanici lo benedicono. Tradizione. Poi anche il secondo, per scrupolo.",
		"Su ogni barile di Ironforge qualcuno ha detto una preghiera. Non sempre un sacerdote. Di solito uno assetato.",
	},
	["cls.priest.muse.w30.dwarf.005"] = {
		"Magni Bronzebeard finanzia il Mystic Ward e gli scavi con la stessa mano. Un'idea molto nanica di riverenza: onorare il passato, e intanto dissotterrarlo.",
		"Il re sotto la montagna dà ai suoi sacerdoti una sala e ai suoi esploratori una fortuna. I chierici ogni tanto brontolano su chi abbia avuto di più. Mai ad alta voce.",
		"Magni vuole sapere da dove vengono i nani. I sacerdoti vogliono sapere dove vanno. La corte tiene occupati entrambi.",
	},
	["cls.priest.muse.w30.dwarf.006"] = {
		"I nani hanno una protezione contro la paura che la Luce non concede a nessun altro popolo. C'è chi dice che un nano è già troppo testardo per spaventarsi, e la Luce si limita a metterlo per iscritto.",
		"Ai sacerdoti nanici la Luce concede una guardia contro il terrore. Sospetto che sia quasi una formalità. La paura non ha mai trovato grande appiglio in una zucca nanica.",
		"Una protezione contro la paura, data al popolo più impavido sotto la montagna. La Luce ha senso dell'umorismo, o sa bene a chi può affidarne una.",
	},
	["cls.priest.muse.w30.dwarf.007"] = {
		"I Dark Iron invocarono Ragnaros e ottennero un padrone che risponde sempre, col fuoco. Quando la Luce tace, penso alle profondità di Blackrock e decido che il silenzio va bene.",
		"Anche i Dark Iron hanno sacerdoti, e servono la fiamma sotto Blackrock. Sono nani pure loro: è questo che mi gela. Un popolo può scegliere male la propria fede e tenersi le barbe.",
		"Stessa pietra, stesse trecce, un fuoco diverso. Ogni chierico nanico prima o poi pensa ai Dark Iron, e da lì in poi prega con più attenzione.",
	},
	["cls.priest.muse.w30.dwarf.008"] = {
		"I Wildhammer seguono usanze più antiche e più selvatiche. Cugini. Brava gente. Teneteli lontani dall'incenso.",
		"Chiedete a un Wildhammer perché Ironforge prega sotto un tetto e vi beccherete una lezione sull'aria aperta. I cugini sono fatti così.",
		"Bronzebeard o Wildhammer, un nano è un nano. Solo uno di loro si lava prima del rito, però.",
	},
	["cls.priest.muse.w30.dwarf.009"] = {
		"Ai sacerdoti nani e umani la Luce concede una preghiera solo per sé. Un nano la dice come si impreca contro una porta bloccata: breve, sincera, sperando che nessuno abbia sentito.",
		"Una preghiera per la mia pelle, quando si arriva a quello. I nani la chiamano l'ultimo boccale al bancone: lo ordini solo quando non hai scelta.",
		"Anche un sacerdote nanico ha una preghiera per sé. I chierici del Mystic Ward dicono che va detta a denti stretti, o per niente.",
	},
	["cls.priest.muse.w30.dwarf.010"] = {
		"si liscia le trecce e infila un piccolo amuleto sacro più a fondo tra le ciocche, dove un nano tiene le cose che contano.",
		"scioglie una treccia e la riannoda con cura, abitudine nanica di mettere in ordine qualcosa prima di rivolgersi alla Luce.",
		"passa il pollice su un piccolo simbolo sacro cucito alla manica, levigato dall'uso, e approva con un breve grugnito.",
	},
	["cls.priest.muse.w30.dwarf.011"] = {
		"Per un nano pregare somiglia alla tempra: il calore, poi il bagno, poi da capo, finché il metallo smette di discutere.",
		"I fabbri di Ironforge dicono che una buona lama si piega cento volte. Un buon sacerdote, rispondono i chierici, si piega di più, e si lamenta di più.",
		"La fede è lavoro da fabbro, se un nano è onesto. Quasi tutto martello. Ogni tanto, qualcosa prende il filo.",
	},
	["cls.priest.muse.w30.dwarf.012"] = {
		"Da quando è caduta Gnomeregan, i sacerdoti di Ironforge hanno rattoppato più gnomi di quanti chiunque avesse previsto. Pazienti piccoli. Molto rumorosi sui dettagli.",
		"Uno gnomo ustionato vuole la teoria della cura prima della cura. Dopo Gnomeregan, i sacerdoti nanici hanno imparato la pazienza a caro prezzo.",
		"Gli gnomi chiedono se la Luce si possa misurare. Io dico di provarci. Alcuni ci stanno ancora provando.",
	},
	["cls.priest.muse.w30.dwarf.013"] = {
		"Bronzebeard, Wildhammer e Dark Iron un tempo dilaniarono Ironforge per un trono. La Luce arrivò molto dopo. A volte mi chiedo se avrebbe potuto fermare quella guerra, o se avrebbe solo benedetto tutte e tre le parti.",
		"La guerra fra i tre martelli divise i nani in tre popoli. Se una fede non sa far sedere i cugini allo stesso tavolo, non so bene a cosa serva. Poi ricordo che è un lavoro lento.",
		"Tre martelli, tre popoli, una montagna. Ai sacerdoti nanici si insegna la storia prima delle preghiere, perché sappiano contro cosa combattono.",
	},
	["cls.priest.muse.w30.dwarf.014"] = {
		"solleva un boccale immaginario in un brindisi breve e solenne alla Luce, poi sembra rammaricarsi che sia immaginario.",
		"alza una mano come per soppesare un boccale, borbotta una grazia nanica per la birra che non c'è, e la riabbassa con dignità.",
		"si batte la cintura dove dovrebbe pendere una fiaschetta, trova il posto vuoto, e rivolge alla Luce un'occhiata rassegnata.",
	},
	["cls.priest.muse.w30.dwarf.015"] = {
		"I nani seppelliscono i loro morti nella pietra, e i sacerdoti dicono le parole sulla pietra, non sul corpo. Il resto lo custodisce la montagna. È l'unica parte del rito che non affretto mai.",
		"Una tomba nanica si scava nella roccia viva, non nella terra. Anche le parole del chierico sono scolpite: poche, profonde, fatte per durare.",
		"Quando muore un nano, il clero dice che la Luce lo riaccompagna a casa dentro la roccia. Per alcune vecchie famiglie non è una metafora. Per me è un conforto comunque.",
	},
	["cls.priest.muse.w30.dwarf.016"] = {
		"Che la Luce tenga su il soffitto. Vecchia grazia da minatori: i chierici l'hanno presa in prestito e non l'hanno mai restituita.",
		"Che la Luce ti tenga accesa la lampada e asciutte le gallerie. A Ironforge si dice così, invece di arrivederci.",
		"Secondo metà delle taverne di Dun Morogh, l'addestramento di un sacerdote è tutto qui: colpisci giusto e prega corto.",
	},
	["cls.priest.muse.w30.dwarf.017"] = {
		"A un nano piace un miracolo con tanto di libro mastro. La Luce non ne tiene: questo, raccontano, rese i primi chierici nanici mezzi matti, e mezzi devoti.",
		"I nani vogliono prove come altri vogliono conforto. La Luce non distribuisce prove. Distribuisce risultati, e un nano, brontolando, li accetta come la cosa più vicina.",
		"Mostra un prodigio a un nano e la prima domanda sarà come funziona. La Luce non ha mai risposto. I chierici di Ironforge hanno smesso di aspettarselo.",
	},
	["cls.priest.muse.w30.dwarf.018"] = {
		"si inginocchia con la cura metodica di un nano, un ginocchio e poi l'altro, come chi posa una cassa pesante, e si rialza allo stesso modo a preghiera finita.",
		"si mette su un ginocchio con un grugnito e una parola alla Luce, metà riverenza e metà lamentela per il ginocchio.",
		"si sistema in ginocchio con la stabilità di un pilastro nanico nelle sue fondamenta, e non si muove più finché la preghiera non è finita del tutto.",
	},
	["cls.priest.muse.w30.dwarf.019"] = {
		"I trogg continuano a risalire dalle profondità, dicono i minatori, come se la montagna si svuotasse le tasche. Un sacerdote nanico impara a benedire un manico di piccone, e a crederci.",
		"Giù nel buio sotto Dun Morogh ci sono cose che la Luce non ha ancora conosciuto. I chierici nanici prendono una lampada e una preghiera e vanno a fare le presentazioni.",
		"Ogni chierico nanico, prima o poi, si ritrova a benedire una miniera. Quasi tutta la benedizione consiste nel dire ai minatori di puntellare le travi.",
	},
	["cls.priest.muse.w30.dwarf.020"] = {
		"Gli elfi hanno una dea che guarda dall'alto. I nani hanno la Luce e un metro di roccia sopra la testa. So bene cosa tiene lontane le gocce.",
		"Una dea va benissimo. Ma sa reggere un soffitto? La Luce, a mio giudizio, regge Ironforge da un bel pezzo.",
		"Le dee d'argento sono molto belle. Io mi tengo una fede che arriva con una forgia.",
	},
	["cls.priest.muse.w30.dwarf.021"] = {
		"Una lunga vita al servizio della Luce, e la cosa che ho imparato è che i nani facevano bene a essere lenti. La fede veloce si crepa. La mia si è assestata come buone fondamenta.",
		"Dopo un lungo servizio, un sacerdote nanico smette di parlare con la Luce e comincia a discuterci, come si discute con un vecchio amico davanti a una pinta. Ogni tanto, lei risponde a tono.",
		"Il lungo servizio sotto la Luce ha consumato le mie preghiere fino a poche parole, come i gradini di una vecchia scala. I nani la chiamano buona usura.",
	},
	["cls.priest.muse.w30.dwarf.022"] = {
		"La Great Forge non si è mai spenta a memoria di nano. I chierici di Ironforge dicono che la Luce funziona allo stesso modo: coperta, mai spenta, in attesa che qualcuno tiri il mantice.",
		"La fede come un fuoco coperto: è il modo nanico di dirlo. Il silenzio non vuol dire che è sparita. Vuol dire che qualcuno ha coperto le braci.",
	},
	["cls.priest.muse.w30.dwarf.023"] = {
		"osserva le proprie mani come un pezzo portato in bottega per l'ispezione, le gira, e decide che passeranno per un altro giro di lavoro della Luce.",
		"fa schioccare le nocche una per una, il rumore di un nano che si prepara a un lavoro onesto, sacro o no.",
	},
	["cls.priest.muse.w30.dwarf.024"] = {
		"Sì, {g:un nano|una nana} in tonaca. No, non ti benedico il piccone. E va bene. Una benedizione piccola.",
		"I sacerdoti di Ironforge non sono solenni. Stiamo solo zitti mentre la birra si deposita.",
	},
	["cls.priest.muse.w30.forsaken.001"] = {
		"Per un po' la voce del Re dei Lich ha riempito ogni angolo della mia testa. Adesso c'è spazio, e ci ho messo delle preghiere. Piccole, per ora. È una stanza grande.",
		"Ogni preghiera che dico è una che lui non ha ordinato. Già questo basta a renderle degne di essere dette.",
		"Quando la presa del Re dei Lich si è spezzata, le preghiere sono riaffiorate piano, come la sensibilità in un arto intorpidito. Alcune pizzicano ancora quando le uso.",
	},
	["cls.priest.muse.w30.forsaken.002"] = {
		"Certi sacerdoti dei Reietti servivano la Luce a Lordaeron quando erano vivi, e ne ricordano le parole. Altri le hanno imparate da morti. La Luce non sembra controllare chi sia chi.",
		"Prima della piaga c'erano sacerdoti in ogni villaggio di Lordaeron, a benedire raccolti e neonati. Ora a benedire sono i morti, per chi glielo lascia fare.",
	},
	["cls.priest.muse.w30.forsaken.003"] = {
		"L'Ombra Dimenticata non chiede niente di quello che ero. Chiede solo cosa farò con quello che resta. È più misericordia di quanta ne mostrino i vivi.",
		"La Luce teneva un elenco di quello che avrei dovuto essere. L'ombra non tiene elenchi. Difficile non preferire chi ha smesso di contare.",
		"L'Ombra Dimenticata è una fede per chi è stato buttato via. Non promette di rimettermi insieme. Promette che non sarò {g:buttato|buttata} via una seconda volta.",
	},
	["cls.priest.muse.w30.forsaken.004"] = {
		"intreccia le dita gelide per pregare, e una nocca scrocchia così forte da sembrare un'obiezione.",
		"congiunge le mani per pregare e deve convincere due dita testarde a mettersi al loro posto, come se vestisse un'altra persona.",
	},
	["cls.priest.muse.w30.forsaken.005"] = {
		"I sacerdoti vivi fanno una pausa tra una frase e l'altra per prendere aria. A me non serve, così le mie preghiere escono in un'unica colata piatta, se non mi ricordo di fermarmi.",
		"Sulle parole lunghe la voce mi gratta. Al sacro il raschio non sembra dare fastidio. A chi ascolta sì.",
		"Con una gola morta ogni preghiera suona come una lamentela. Ho imparato a scegliere parole corte e a lasciare che il senso faccia il resto.",
	},
	["cls.priest.muse.w30.forsaken.006"] = {
		"Io e la Luce siamo come un padrone di casa e un inquilino andato via male. Apre ancora quando busso. Non mi fa mai entrare.",
		"Invocare la Luce, per un morto, è come portare in mano un tizzone acceso per fare strada a qualcuno. Funziona. Per la mano non è piacevole.",
	},
	["cls.priest.muse.w30.forsaken.007"] = {
		"La Dama Oscura ha restituito ai Reietti la volontà. Cosa ci faccio con la mia sono affari miei, e ho deciso che una parte deve essere misericordia.",
		"Sylvanas chiede fedeltà, non preghiere. Le do la prima, e tengo le seconde per chi ne ha bisogno.",
		"Sylvanas ha liberato i Reietti senza dire cosa farne, della libertà. Qualcuno ha scelto la vendetta. Io ho scelto questo, che somiglia parecchio a una vendetta contro la morte stessa.",
	},
	["cls.priest.muse.w30.forsaken.008"] = {
		"tira un punto allentato lungo l'avambraccio, stacca il filo coi denti e riabbassa la manica per coprirlo.",
		"saggia con l'unghia del pollice una cucitura di filo scuro al polso, la trova salda e torna immobile.",
		"infila un ago con dita ferme e senza sangue e richiude un piccolo strappo nella pelle della propria mano, preciso come un orlo.",
	},
	["cls.priest.muse.w30.forsaken.009"] = {
		"La Scarlet Crusade prega la stessa Luce che invoco io, e la prega per la mia seconda morte. Mi chiedo chi di noi due la stanchi di più.",
		"Un sacerdote della Scarlet Crusade mi brucerebbe a vista e poi andrebbe a curare un bambino. Una metà la posso odiare. L'altra la riconosco.",
	},
	["cls.priest.muse.w30.forsaken.010"] = {
		"Posso stendermi addosso un tocco gelido che indebolisce chi mi colpisce. Un dono dei Reietti. I vivi colpiscono i Reietti abbastanza volentieri da farlo lavorare parecchio.",
		"Quel tocco di debolezza è solo il gelo della tomba, prestato apposta. Chi mi colpisce prende in prestito un po' dell'essere morti.",
	},
	["cls.priest.muse.w30.forsaken.011"] = {
		"Fra tutte le cose da poter scagliare contro un nemico, proprio una piaga. I Reietti sono nati da una. La uso, e l'ironia non mi diverte mai quanto mi aspetto.",
		"Il morbo divorante che so evocare consuma il nemico e nutre me. Sembra la piaga tornata a chiedere scusa, e malamente.",
		"Un morto che prega e sparge malattia: la Scarlet Crusade la chiamerebbe una prova. Io la chiamo restituire un prestito al mondo, con gli interessi.",
	},
	["cls.priest.muse.w30.forsaken.012"] = {
		"A Undercity gli speziali preparano una nuova piaga per il Flagello e, sussurra qualcuno, anche per i vivi. Chi cura e vive accanto a tutto questo impara a tenere occupate entrambe le mani.",
		"La Royal Apothecary Society e i sacerdoti di Undercity si siedono di rado alla stessa tavola. Loro rendono la morte più efficiente, noi cerchiamo di farla andare piano.",
	},
	["cls.priest.muse.w30.forsaken.013"] = {
		"I bambini dei vivi mi fissano come se potessi cadere a pezzi. Certi giorni potrei. Resto immobile finché non distolgono lo sguardo.",
		"I vivi mi ringraziano per averli curati e poi si strofinano il braccio dove li ho toccati. Ho smesso di prendermela. Quasi.",
		"Ci sono sempre madri vive che, al mio passaggio, si tirano il bambino dietro la gonna. Non le biasimo. Però cammino un po' più {g:dritto|dritta}.",
	},
	["cls.priest.muse.w30.forsaken.014"] = {
		"I funerali diventano imbarazzanti quando anche chi li officia è, tecnicamente, morto.",
		"Le sepolture le faccio a prezzo di favore. Interesse professionale.",
	},
	["cls.priest.muse.w30.forsaken.015"] = {
		"Ora benedico le tombe con una certa sensazione di sconfinamento. Ne conosco una dal di dentro. So che non sempre restano chiuse.",
		"Una benedizione sulla tomba serve a tenere in pace chi ci dorme. La mia non l'ha avuta. Per gli altri dico le parole come si deve.",
		"Quando benedico una tomba aggiungo una parola mia, sottovoce, per chiunque volesse bussare da sotto: resta giù, è meglio.",
	},
	["cls.priest.muse.w30.forsaken.016"] = {
		"Ogni Reietto ricorda la prima cosa vista dopo essersi rialzato. La mia non aveva niente di sacro. Da allora ce ne aggiungo un po', giorno dopo giorno.",
		"A Deathknell chi si è appena rialzato esce barcollando dalla tomba senza sapere cosa sia diventato. Per alcuni, un sacerdote è la prima voce gentile. Vorrei esserlo, per qualcuno.",
	},
	["cls.priest.muse.w30.forsaken.017"] = {
		"sbriciola un rametto di erbe secche tra i palmi e ne strofina il profumo sulle maniche, per riguardo verso i vivi che si trovino vicino.",
		"annusa un polsino della veste, ci riflette e infila nell'orlo un altro pizzico di menta secca.",
	},
	["cls.priest.muse.w30.forsaken.018"] = {
		"Interi brani delle vecchie preghiere mi sono spariti, mangiati dalla tomba. Riempio i vuoti con parole mie e spero che il senso sia rimasto.",
		"Di prima ricordo il suono di una campana del tempio e nessuna delle parole che l'accompagnavano. Certe preghiere sopravvivono così, una forma senza volto.",
		"A volte riaffiora mezza preghiera dai giorni di Lordaeron, con attaccata la voce di uno sconosciuto. La lascio finire, poi vado a cercare il resto.",
	},
	["cls.priest.muse.w30.forsaken.019"] = {
		"I vivi chiedono com'era la morte, sperando che chi prega abbia buone notizie. Rispondo che non ricordo. È vero, ed è anche la risposta più gentile che ho.",
		"Se dall'altra parte della morte c'era qualcosa di sacro, nessuno me l'ha fatto vedere. Il Flagello è arrivato prima.",
	},
	["cls.priest.muse.w30.forsaken.020"] = {
		"Resta chiusa, tu. Ti ho già ricucita due volte.",
		"Non ti azzardare a staccarti. A quel dito ci sono {g:affezionato|affezionata}.",
		"Tieni duro fino al prossimo ago. È tutto quello che ti chiedo.",
	},
	["cls.priest.muse.w30.forsaken.021"] = {
		"L'Argent Dawn combatte il Flagello quanto i Reietti, eppure mi guarda come se arrivassi da un campo di battaglia, dalla parte sbagliata. Capisco. Anch'io mi controllerei.",
		"Fra quelli dell'Argent Dawn ci sono sacerdoti che preferirebbero benedirmi piuttosto che bruciarmi. È un'accoglienza stretta, ma la prendo.",
	},
	["cls.priest.muse.w30.forsaken.022"] = {
		"muove la mascella da una parte all'altra finché qualcosa torna al suo posto con un piccolo clic, poi riprende la preghiera a mezza voce.",
		"si interrompe a metà preghiera per rimettere in sede un dente che balla, poi riprende le parole esattamente da dove si erano fermate.",
	},
	["cls.priest.muse.w30.forsaken.023"] = {
		"Sopra Undercity la vecchia capitale di Lordaeron è in rovina, la sala del trono aperta ai corvi. Un tempo i sacerdoti percorrevano quelle sale vestiti di bianco. Ora stanno sotto, e si vestono come possono.",
		"La capitale in rovina sopra Undercity ha ascoltato moltissime preghiere prima della piaga. Mi chiedo quante aspettassero ancora una risposta quando è caduta.",
	},
	["cls.priest.muse.w30.forsaken.024"] = {
		"Si dice che Arthas sia cresciuto negli insegnamenti della Luce, tra i suoi paladini migliori. Ci penso ogni volta che qualcuno mi dice che una buona educazione basta.",
		"Il principe che ha ucciso Lordaeron si inginocchiava nei templi come chiunque. Inginocchiarsi non prova niente. Io mi inginocchio ancora. Solo, non lo prendo per una garanzia.",
		"Arthas ha ricevuto ogni benedizione che si possa dare a un principe. Non hanno tenuto. Io benedico lo stesso, sapendo benissimo quanto poco prometta una benedizione.",
	},
	["cls.priest.muse.w30.forsaken.025"] = {
		"Curare un altro Reietto è metà preghiera e metà sartoria. Il sacro chiude quello che può; l'ago fa il resto.",
		"Quando un morto viene da me ferito, guardo prima cosa si è strappato, poi cosa manca. Coi vivi, la seconda cosa capita di rado.",
	},
	["cls.priest.muse.w30.forsaken.026"] = {
		"Sì, i morti pregano. Cos'altro dovrebbero fare con tutto questo tempo libero?",
		"Avere fede è più facile quando hai già perso tutto una volta. Meno distrazioni.",
	},
	["cls.priest.muse.w30.forsaken.027"] = {
		"L'ombra non ha mai finto di volermi bene. C'è conforto in un potere che dice il prezzo prima.",
		"L'ombra è la fede che ha preso al volo i Reietti quando tutto il resto li lasciava cadere. Non la adoro. Le devo qualcosa, che è diverso, e più difficile.",
		"Io e l'ombra ci siamo intesi: lei presta, io restituisco, e nessuno dei due parla di sentimenti.",
	},
	["cls.priest.muse.w30.forsaken.028"] = {
		"sfoglia un libro di preghiere gonfio d'umido e più vecchio della piaga, saltando le pagine troppo macchiate per essere lette.",
		"liscia una pagina di un vecchio libro di preghiere di Lordaeron col taglio di una mano grigia, piano, come se potesse farsi un livido.",
	},
	["cls.priest.muse.w30.forsaken.029"] = {
		"Orchi e troll accettano i Reietti come alleati e li tengono a distanza come vicini. Un morto che cura impara a farlo a un braccio di distanza.",
		"I tauren di solito mi guardano senza trasalire. Immagino che di spiriti ne conoscano abbastanza da non spaventarsi per uno che si è tenuto il corpo.",
	},
	["cls.priest.muse.w30.forsaken.030"] = {
		"Prima della fine, a Lordaeron, qualcuno avrà pure pregato per la mia anima. Non so cosa ne sia venuto fuori. Forse questo.",
		"I vivi di Lordaeron pregarono con tutte le forze contro la piaga. Vinse la piaga. Non ne faccio una colpa alle preghiere. Erano in minoranza.",
		"Su ogni Reietto, un tempo, qualcuno di vivo ha pregato. Quelle preghiere sono rimaste senza risposta. Alle mie cerco di far avere almeno una replica.",
	},
	["cls.priest.muse.w30.forsaken.031"] = {
		"resta così immobile in preghiera che una mosca si posa sulla manica e la percorre tutta, indisturbata.",
		"resta in silenzio a lungo, occhi aperti, senza battere ciglio: l'immobilità dei morti messa finalmente a frutto.",
	},
	["cls.priest.muse.w30.forsaken.032"] = {
		"Nello Scarlet Monastery, si dice, i sacerdoti della Scarlet Crusade rimettono in piedi i loro caduti con la Luce e lo chiamano miracolo. Quando è capitato a me l'hanno chiamato abominio. Stesso fosso, sponda diversa.",
		"I sacerdoti della Scarlet Crusade riportano indietro i loro morti e la chiamano grazia. Il mio rialzarmi non l'ha chiesto nessuno, e lo chiamano maledizione. Vorrei vedere i loro conti.",
	},
	["cls.priest.muse.w30.forsaken.033"] = {
		"Mi sei sopravvissuto, vecchio libro. Non fare quella faccia soddisfatta.",
		"Hai salvato le tue pagine dalla piaga, eh? Meglio di quanto abbia fatto io.",
	},
	["cls.priest.muse.w30.forsaken.034"] = {
		"I voti fatti in vita, se ne ho fatti, sono finiti con la vita. Quelli venuti dopo sono i primi che sono davvero {g:libero|libera} di infrangere. Per questo li tengo con più cura.",
		"Una promessa fatta da un morto non ha scuse dietro cui ripararsi: nessun cuore da incolpare, nessun sangue che ribolle. Solo la scelta. Per questo ne faccio poche.",
		"Nessuno costringe un Reietto a mantenere un voto. Proprio per questo i pochi che mantengo pesano più di qualunque cosa portassi da vivo.",
	},
	["cls.priest.muse.w30.forsaken.035"] = {
		"tira dritta la veste su spalle un po' storte e sistema il colletto per nascondere una cucitura sul collo.",
		"tira avanti il cappuccio di un dito, per cortesia verso i vivi, poi torna ad aspettare.",
		"dispone le pieghe della veste in modo che cadano sui punti più consumati, come certi si sistemano i capelli sopra una cicatrice.",
	},
	["cls.priest.muse.w30.forsaken.036"] = {
		"Gli studiosi di Stormwind avrebbero di che discutere sul perché la Luce risponda ancora ai morti. A me la discussione non serve. Mi serve che continui a rispondere.",
		"Forse la Luce mi risponde perché ricorda chi ero. Forse risponde a chiunque chieda come si deve. Ho deciso che non mi serve saperlo.",
	},
	["cls.priest.muse.w30.forsaken.037"] = {
		"A Undercity c'è abbondanza di tutto, tranne che di prediche allegre. Ne sto preparando una.",
		"L'omelia di un Reietto è breve. Nessuno vuole la versione lunga da un cadavere.",
		"Il conforto dei morti arriva senza zucchero. Prendere o lasciare.",
	},
	["cls.priest.muse.w30.forsaken.038"] = {
		"Quando affronto il Flagello senza mente, vedo cosa sarei senza la mia volontà. C'è chi prega per loro prima dello scontro. Io prego per loro dopo.",
		"I morti senza mente del Flagello erano gente di Lordaeron, come i Reietti. Abbatterli è l'ultima misericordia che si possa offrire loro, e cerco di offrirla come tale.",
	},
	["cls.priest.muse.w30.forsaken.039"] = {
		"Un Reietto che richiama uno spirito nel suo corpo ancora caldo. Lo faccio volentieri. Solo, non mi lascio mai chiedere troppo a lungo come sarebbe se lo chiedessero a me.",
		"Posso riportare indietro intero chi è appena morto. Per me nessuno l'ha fatto: il Flagello ha fatto altro. Cerco di non farne un problema di chi ho davanti.",
		"Quando richiamo qualcuno di là dalla morte, faccio attenzione a riportarlo dalla parte dei vivi. L'altra entrata la conosco, e non è una porta che terrei aperta per nessuno.",
	},
	["cls.priest.muse.w30.forsaken.040"] = {
		"si inginocchia a tappe, prima un ginocchio e poi l'altro, saggiandoli come assi marce prima di fidarsi.",
		"ruota una spalla e poi l'altra finché le giunture smettono di stridere, poi si piega in preghiera con un rumore da porta vecchia.",
	},
	["cls.priest.muse.w30.forsaken.041"] = {
		"Molti Reietti non vogliono saperne di preghiere, di nessun colore. Non insisto. La fede che risale dalla tomba deve farlo da sé.",
		"Certi morti pensano che un Reietto che prega sia un vigliacco che si para le spalle. Può darsi. Però ho notato che i vigliacchi non curano i feriti.",
	},
	["cls.priest.muse.w30.forsaken.042"] = {
		"Mi rispondono due poteri, e a nessuno dei due vado a genio. Bene. Mi tiene {g:onesto|onesta}.",
		"Chiedi una benedizione a un morto e te la dà senza falsa allegria. Vale quello che costa.",
	},
	["cls.priest.muse.w30.forsaken.043"] = {
		"Un tempo nelle Tirisfal Glades si benedicevano i raccolti, coi sacerdoti che camminavano nei campi accanto ai contadini. Ora i campi sono malati, e i contadini morti o Reietti. Le parole le so ancora. Nessuno me le ha chieste.",
		"La piaga è arrivata a Lordaeron nel grano. Quel grano i sacerdoti l'avevano benedetto. Ci penso più di quanto vorrei.",
	},
	["cls.priest.muse.w30.homily.001"] = {
		"Un'omelia, per lo più, è il momento in cui guardo la gente decidere se restare. Metà decide alla prima frase.",
		"La prima frase di un'omelia è una porta. Prima che io arrivi al verbo, quasi tutti l'hanno già varcata, in un senso o nell'altro.",
		"Durante un'omelia guardo le spalle. Quando si abbassano, la gente ha deciso di restare. Quando si girano, l'ho persa.",
	},
	["cls.priest.muse.w30.homily.002"] = {
		"prova in silenzio l'inizio di un'omelia, aggrotta la fronte e la ricomincia con le parole in un altro ordine.",
		"ripassa qualche riga di un discorso davanti a nessuno, si ferma e cancella una parola nell'aria con un dito.",
	},
	["cls.priest.muse.w30.homily.003"] = {
		"L'omelia che raggiunge qualcuno è di rado quella su cui ho lavorato di più. Più spesso è quella che per poco non dicevo.",
		"I discorsi su cui fatico tendono a cadere nel vuoto, e quelli detti inciampando a colpire. Ho smesso di fingere di capire perché.",
	},
	["cls.priest.muse.w30.homily.004"] = {
		"Le omelie brevi sono una gentilezza. Quelle lunghe mettono alla prova le ginocchia di chi ascolta.",
		"Sarò breve. Nessun ginocchio ha mai ringraziato un sacerdote per la versione lunga.",
	},
	["cls.priest.muse.w30.homily.005"] = {
		"In fondo c'è sempre qualcuno che annuisce a tutto. Gli voglio bene, e non mi fido per niente.",
		"Ogni folla ha chi annuisce, d'accordo con ogni frase prima che finisca. Gentile. Non ha sentito una parola.",
	},
	["cls.priest.muse.w30.homily.006"] = {
		"infila nella manica un pezzetto di carta con qualche appunto per un discorso, scritto minuto, poi lo tira fuori per controllare che ci sia ancora.",
		"spiega un foglietto sgualcito pieno di appunti fitti per un'omelia, legge due volte una riga e lo ripiega lungo le stesse pieghe consumate.",
	},
	["cls.priest.muse.w30.homily.007"] = {
		"La gente dimentica il senso di un'omelia in poche ore. Si tiene una frase sperduta, di solito detta per sbaglio.",
		"Nessuno ricorda il ragionamento. Ricordano la divagazione, il piccolo esempio, quella storia del secchio che perde che stavo per tagliare.",
		"Qualunque cosa voglia insegnare, la gente si porta a casa l'esempio e lascia lì la lezione, come un ospite che intasca il cucchiaio.",
	},
	["cls.priest.muse.w30.homily.008"] = {
		"Se ti appisoli durante l'omelia, almeno non russare. Mi fa perdere il ritmo.",
		"Sonnecchia pure, se devi. Ma in silenzio: quando qualcuno russa perdo il filo.",
	},
	["cls.priest.muse.w30.homily.009"] = {
		"Ho sentito predicatori capaci di incantare una piazza intera. Lo Scarlet Crusade ne ha qualcuno. Il talento con le parole non dice nulla su ciò a cui le parole servono.",
		"I predicatori dello Scarlet Crusade conoscono bene il mestiere. È questo che mi spaventa: una bella voce può portare qualunque cosa.",
	},
	["cls.priest.muse.w30.homily.010"] = {
		"Quando parlo a una folla, scelgo un viso più o meno a metà. Se capisce quello, capiranno quasi tutti.",
		"Con molti che ascoltano, il segreto è parlare a uno solo. Scegli una faccia, non in prima fila, e rivolgiti a lei come attraverso un tavolo.",
		"Parla a tutti e non parli a nessuno. Parla alla donna stanca vicino alla porta e l'intera folla si sporge in avanti.",
	},
	["cls.priest.muse.w30.homily.011"] = {
		"si schiarisce la voce come davanti a un'assemblea, si accorge che non c'è nessuna assemblea e finge che fosse solo un colpo di tosse.",
		"assume per un attimo la postura di chi sta per parlare a una folla, poi la lascia andare con una piccola alzata di spalle imbarazzata.",
	},
	["cls.priest.muse.w30.homily.012"] = {
		"I soldati vogliono una benedizione che stia tra due bocconi. I contadini ne vogliono una che parli del raccolto. I mercanti la vogliono per iscritto.",
		"Ogni mestiere chiede la sua benedizione. I soldati la vogliono corta, i minatori a voce alta, e i mercanti domandano se c'è la ricevuta.",
	},
	["cls.priest.muse.w30.homily.013"] = {
		"Una benedizione sul pasto deve finire prima che il cibo si raffreddi. È tutta qui la regola, ed è la parte più difficile da rispettare.",
		"Se mi chiedono di benedire un pasto, mi basta una frase. Una gratitudine che lascia freddare la zuppa ha cominciato a pensare a se stessa.",
		"Più è lunga la benedizione sul pasto, più parla di chi la pronuncia. Chi ha fame lo sa d'istinto.",
	},
	["cls.priest.muse.w30.homily.014"] = {
		"Mi portano le loro armi da benedire. Lo faccio, e guardo sempre più a lungo chi le impugna che l'acciaio.",
		"Benedire un'arma è facile. Quello che chiedo davvero, sotto le parole, è che la mano che la stringe scelga bene.",
		"Un'ascia portata a benedire arriva quasi sempre con una storia su chi dovrà colpire. Ascolto la storia prima di dire qualunque cosa sull'acciaio.",
	},
	["cls.priest.muse.w30.homily.015"] = {
		"A un neonato non importa cosa dico sopra di lui. Le parole sono per i genitori, che hanno bisogno di sentire che qualcun altro veglia con loro.",
		"Le benedizioni sui più piccoli si dicono in realtà a chi li tiene in braccio, sfinito. Al bambino basterebbe stare al caldo e con la pancia piena.",
	},
	["cls.priest.muse.w30.homily.016"] = {
		"Per il viaggio, una benedizione la do volentieri. È l'unica che la gente ascolta davvero, perché ha paura.",
		"Benedire un viandante? Volentieri. Fra tutte è quella che si ascolta meglio: chi parte ha già paura della strada.",
	},
	["cls.priest.muse.w30.homily.017"] = {
		"Il modo più sicuro per fare un'omelia noiosa è saperne ogni parola in anticipo. Un po' di incertezza costringe chi parla ad ascoltare chi ha davanti.",
		"Quando so a memoria ogni parola di un discorso, esce rigido come uno stivale prestato. Quelli buoni lasciano spazio alla sorpresa.",
	},
	["cls.priest.muse.w30.homily.018"] = {
		"pronuncia ad alta voce una sola frase, a nessuno, per sentire come suona, e sembra concludere che è meglio non dirla.",
		"prova una frase sottovoce, la ascolta restare sospesa e non la ripete.",
	},
	["cls.priest.muse.w30.homily.019"] = {
		"I bambini sono i migliori ascoltatori e il pubblico peggiore. Sentono tutto e chiedono proprio della parte sbagliata.",
		"Parla ai bambini e ogni pausa si riempie di una domanda. Di solito quella che speravi nessuno facesse.",
	},
	["cls.priest.muse.w30.homily.020"] = {
		"Una parola sbagliata può durare più di una ferita. La gente dimentica il colpo e ricorda, molto dopo, cosa le è stato detto mentre la medicavano.",
		"Le parole che guariscono e quelle che feriscono escono dalla stessa bocca, spesso nella stessa frase. Ho imparato a rileggere le mie prima di lasciarle andare.",
		"Un taglio si chiude in un attimo. Una parola sbadata può restare aperta per una vita. Fra tutti i miei attrezzi, la bocca è quello che chiede la mano più ferma.",
	},
	["cls.priest.muse.w30.homily.021"] = {
		"Benedire una scommessa? Benedico te, piuttosto. La perdita poi è affare tra te e la tua borsa.",
		"Le scommesse non le benedico. Le persone sì. Le monete sanno badare a se stesse: di solito se ne vanno.",
	},
	["cls.priest.muse.w30.homily.022"] = {
		"La parola \"benedizione\" è così consumata che la gente sente \"fortuna\". Non lo è. È qualcuno che sceglie di augurarti del bene, ad alta voce, apposta.",
		"Una benedizione non è un amuleto. È una persona che dice a un'altra, ad alta voce e sul serio, che il suo bene conta. La gente la prende per fortuna lo stesso.",
	},
	["cls.priest.muse.w30.homily.023"] = {
		"si esercita a far arrivare lontano la voce, qualche parola bassa e poi qualcuna più forte, e fa una smorfia a quelle forti.",
		"misura fin dove arriva una voce sommessa, ripetendo la stessa frase breve in tre modi, e sceglie la più piana.",
	},
	["cls.priest.muse.w30.homily.024"] = {
		"Agli accoliti insegnano a chiudere un'omelia con la speranza. Nessuno spiega cosa fare quando la folla se n'è andata prima che la speranza arrivi.",
		"Chi addestra dice di tenere la frase migliore per ultima. Il guaio è che l'ultima frase la sente solo chi è rimasto.",
	},
	["cls.priest.muse.w30.homily.025"] = {
		"A una festa nessuno vuole un'omelia. L'arte è dire qualcosa di vero nel tempo in cui si alza un boccale.",
		"Se mi chiedono di parlare a una festa, dico una frase e mi siedo. La gioia ha la sua omelia, e ha più voce della mia.",
	},
	["cls.priest.muse.w30.homily.026"] = {
		"Mi chiedono benedizioni sulle cose più strane: un tetto nuovo, una capra testarda, un paio di brache prima di un lungo cammino. Le benedico tutte. La capra con meno entusiasmo.",
		"Tetti, capre, l'assale di un carro. Se una cosa si può rompere, qualcuno vorrà farla benedire prima.",
	},
	["cls.priest.muse.w30.homily.027"] = {
		"Quasi tutta la mia predicazione avviene senza folla: come pago un conto, come rispondo a un bottegaio sgarbato. La gente guarda un sacerdote più di quanto lo ascolti.",
		"L'omelia a cui la gente crede non è mai quella detta. È come si comporta un sacerdote quando il mercante gli dà il resto sbagliato.",
		"Un sacerdote predica più forte quando mercanteggia. Tutti al banco guardano se chi porta la veste tratta onestamente.",
	},
	["cls.priest.muse.w30.homily.028"] = {
		"sottolinea una riga in un libro consunto, poi accanto scrive, minuscolo, un modo più semplice di dire la stessa cosa.",
		"ricopia un passo da un libro nel margine di un altro, cambiando due parole perché sia più facile dirlo ad alta voce.",
	},
	["cls.priest.muse.w30.homily.029"] = {
		"Un'omelia ha bisogno di una battuta, presto, perché la gente capisca che può rilassarsi. Con due battute smettono di credere al resto.",
		"Una battuta in apertura scioglie una folla. Con la seconda si mettono ad aspettare la terza invece di ciò che conta.",
	},
	["cls.priest.muse.w30.homily.030"] = {
		"Davanti a una folla arrabbiata abbasso la voce. Per sentire devono calmarsi, e calmarsi è metà di quello che volevo chiedere.",
		"Rispondere urlando a una folla furiosa dimostra solo che sei una voce in più. Parla abbastanza piano e dovranno fermarsi per ascoltare.",
	},
	["cls.priest.muse.w30.homily.031"] = {
		"Sì, posso dire due parole. Quante, due? Bene, allora è deciso.",
		"Due parole? Due le so dire. È con tante che chi fa il mio mestiere si caccia nei guai.",
	},
	["cls.priest.muse.w30.homily.032"] = {
		"Molte omelie che gli accoliti ricopiano furono scritte per gente di villaggio che non lasciava mai la sua valle. Per strada scambio i loro raccolti e i loro pozzi con vesciche e locande.",
		"Le omelie classiche erano fatte per chi non si muoveva mai. Chi predica in cammino deve tradurre ogni campo e ogni steccato in qualcosa che un viandante conosca.",
	},
	["cls.priest.muse.w30.homily.033"] = {
		"conta qualcosa sulle dita, uno, due, tre, poi ripiega il terzo dito come se avesse tagliato un punto da un discorso.",
		"enumera tre punti sulle dita, fissa il terzo e con un piccolo cenno decide di lasciarlo cadere.",
	},
	["cls.priest.muse.w30.homily.034"] = {
		"Dopo aver parlato a tanti, ho voglia di non parlare con nessuno per un po'. Le parole escono dalla stessa dispensa della pazienza.",
		"Un'omelia lunga mi lascia addosso un vuoto strano, come se avessi prestato la voce e non me l'avessero ancora resa.",
	},
	["cls.priest.muse.w30.homily.035"] = {
		"Chi disturba in fondo è un regalo. Rispondigli bene e la folla è tua; rispondi male e almeno l'omelia si accorcia.",
		"Ho imparato ad apprezzare chi interrompe. In una folla è l'unico che di sicuro sta ascoltando.",
	},
	["cls.priest.muse.w30.homily.036"] = {
		"Non ho una benedizione pronta per ogni cosa. Quando me ne chiedono una che non ho, ascolto di cosa hanno paura e parto da lì.",
		"Se mi chiedono di benedire qualcosa per cui non c'è usanza, domando cosa li preoccupa. La benedizione, di solito, nasce dalla risposta.",
	},
	["cls.priest.muse.w30.homily.037"] = {
		"Se a qualcuno servono due parole per una casa nuova o un viaggio lungo, chieda pure. Costo meno di un indovino e non prevedo niente.",
		"Vi serve una benedizione per un tetto nuovo o una lunga strada? Chiedete. A differenza degli indovini, non vi dirò come va a finire.",
	},
	["cls.priest.muse.w30.homily.038"] = {
		"Certe folle vengono a un'omelia per sentirsi dire che hanno ragione. Lo sento appena mi alzo, come uno spiffero da una porta aperta.",
		"Certi ascoltatori non vogliono un'omelia, vogliono un permesso. Hanno già deciso cosa fare e cercano solo la voce di un sacerdote sopra la decisione.",
	},
	["cls.priest.muse.w30.homily.039"] = {
		"Ogni omelia, la seconda volta, si accorcia. Alla quinta è una frase sola, e di solito era proprio quella il punto.",
		"Ripeti un discorso abbastanza volte e si riduce. Quello che resta dopo tante ripetizioni è l'unica parte che fosse vera.",
	},
	["cls.priest.muse.w30.homily.040"] = {
		"borbotta una frase con grande solennità, poi la ripete con voce normale, e sembra preferire la versione semplice.",
		"prova una frase con tono solenne e rotondo, la ascolta, e la ridice piatta, con un'aria vagamente sollevata.",
	},
	["cls.priest.muse.w30.homily.041"] = {
		"Una benedizione data a qualcuno che non sopporto deve comunque essere sentita. Sono quelle le difficili: le parole vengono da sole, l'intenzione va trascinata.",
		"Benedire chi non sopporto è un buon esercizio. Devo trovare una cosa onesta da augurargli, e ce n'è sempre una, se scavo.",
	},
	["cls.priest.muse.w30.homily.042"] = {
		"Un pubblico che aspetta il pasto dopo il discorso ascolta benissimo. Ogni frase avvicina lo stufato di un passo.",
		"Nessuno ascolta come chi aspetta da mangiare quando le parole finiscono. Segue ogni frase, contando quante ne mancano.",
	},
	["cls.priest.muse.w30.homily.043"] = {
		"Dire una benedizione ad alta voce la cambia. Pensata è un desiderio. Detta, è una promessa che qualcuno ha sentito.",
		"Potrei augurare del bene in silenzio. È dirlo ad alta voce che lo rende una benedizione: ora qualcuno lo sa, e me ne può chiedere conto.",
	},
	["cls.priest.muse.w30.homily.044"] = {
		"Qualcuno vuole una parola di benedizione prima di partire? Nessun obbligo. Non svanisce se poi te ne dimentichi.",
		"Per chi la vuole, una benedizione. Breve, senza cerimonie, e non se la prende se non ci credi.",
	},
	["cls.priest.muse.w30.homily.045"] = {
		"sfoglia un libretto di omelie e salta quelle lunghe con evidente sollievo.",
		"scorre diverse pagine di un libretto di omelie e si ferma solo dove il testo è abbastanza breve da dirlo in piedi.",
	},
	["cls.priest.muse.w30.homily.046"] = {
		"intreccia le mani dietro la schiena e fa tre passi avanti e indietro, l'andatura di chi sta studiando come chiudere un discorso.",
		"percorre avanti e indietro un breve tratto, muovendo le labbra senza suono, per dare forma alla chiusa di un'omelia.",
	},
	["cls.priest.muse.w30.homily.047"] = {
		"traccia un piccolo segno sopra l'otre prima di bere, una benedizione così breve da essere quasi solo abitudine.",
		"si ferma col cibo a mezz'aria, borbotta una benedizione di quattro parole esatte, e mangia.",
		"batte una volta sul bordo della tazza prima di bere, la benedizione più breve che conosca, data senza parole.",
	},
	["cls.priest.muse.w30.homily.048"] = {
		"Se mai faccio un'omelia più lunga del tempo che ci mette a bollire uno stufato, fermatemi.",
		"Se una mia omelia dura più della cottura di uno stufato, qualcuno mi tiri la manica.",
	},
	["cls.priest.muse.w30.human.001"] = {
		"I maestri della Cathedral of Light dicono che la Luce non è qualcuno che ascolta, ma un modo di agire che regge sotto il peso. Non resta nessuno con cui contrattare. Lo trovo più difficile, e più onesto.",
		"Gli umani non pregano la Luce come si chiede una moneta a uno sconosciuto. Somiglia di più a mantenere una promessa fatta a se stessi, davanti a testimoni che non parlano mai.",
		"Niente volto, niente voce, niente umore. La Luce va praticata come un mestiere, dicono i chierici della capitale.",
	},
	["cls.priest.muse.w30.human.002"] = {
		"si sistema il colletto della veste con due strattoni rapidi, come i fratelli di Northshire Abbey pretendono da ogni novizio prima della lezione.",
		"intreccia le mani all'altezza della cintura, la destra sopra la sinistra: un'abitudine d'abbazia talmente radicata nelle dita che avviene da sola.",
		"tira le maniche fino alla stessa lunghezza, una pulizia da abbazia sopravvissuta a tutte le lezioni che l'accompagnavano.",
	},
	["cls.priest.muse.w30.human.003"] = {
		"Quando l'arcivescovo Faol fondò la Silver Hand, portò la Luce fuori dal chiostro e la vestì d'acciaio. Qualcuno doveva restare indietro a custodire i libri. Mi piace pensare di venire da quella parte.",
		"Ogni paladino della Silver Hand deve il suo ordine a un sacerdote, Alonsus Faol. Lo ricordo ogni tanto, con garbo, quando qualcuno di loro si dà troppe arie.",
		"La Silver Hand nacque come idea di un sacerdote. Faol trovò soltanto chi fosse disposto a indossarla.",
	},
	["cls.priest.muse.w30.human.004"] = {
		"L'arcivescovo Benedictus predica magnificamente, a sentire tutti. Da dove sta un sacerdote di poco conto, si vede soprattutto una nuca molto devota.",
		"Chi ha sentito Benedictus dal fondo della Cathedral of Light lo sa: voce splendida, e oltre il terzo pilastro non arriva una parola.",
		"Benedictus guida i fedeli della Cathedral of Light. Io, più che altro, guido i miei passi, e con meno cerimonie.",
	},
	["cls.priest.muse.w30.human.005"] = {
		"Lordaeron aveva più sacerdoti di qualunque regno degli uomini, e la peste li attraversò come chiunque altro. La fede non è una muraglia. Gli uomini l'hanno imparato al nord, a un prezzo terribile.",
		"Prima della peste, i sacerdoti di Lordaeron si credevano il cuore della fede umana. Ora la fede continua a sud, senza di loro. È sopravvissuta alla propria capitale.",
		"Una parte del clero umano non nomina ancora i templi di Lordaeron. Troppi fedeli, laggiù, si rialzarono in piedi e si rivoltarono contro i vivi.",
	},
	["cls.priest.muse.w30.human.006"] = {
		"Arthas fu addestrato dalla Silver Hand in persona, eppure è finito dov'è finito. Un buon maestro non è una garanzia. Controllo la mia rotta più spesso di quanto ammetterei.",
		"Agli umani non piace pronunciare il nome di Arthas in un tempio. Io credo che vada detto proprio lì, come avvertimento su cosa può fare la certezza a un servitore della Luce.",
		"Se la Luce non è riuscita a trattenere Arthas, non era fatta per trattenere nessuno. Serve a scegliere bene, e lui aveva smesso di scegliere.",
	},
	["cls.priest.muse.w30.human.007"] = {
		"La Scarlet Crusade prega la stessa Luce, con le stesse parole, e poi brucia villaggi in suo nome. Studio le loro prediche come un medico studia un morbo: da vicino, e con i guanti.",
		"Della Scarlet Crusade non mi spaventa lo zelo. Mi spaventa quanto suona familiare la prima metà di ogni predica.",
		"Tabarri rossi, preghiere pulite, un rogo in ogni piazza. Ecco la Luce come appare quando a nessuno, là dentro, è permesso dubitare.",
	},
	["cls.priest.muse.w30.human.008"] = {
		"I contadini di Elwynn Forest chiedono ancora a un sacerdote di benedire la prima pagnotta del raccolto. Il pane non migliora. Però lo mangiano più piano.",
		"Chiedete a una massaia qualsiasi di Elwynn Forest: una pagnotta benedetta da un sacerdote dura un giorno in più. Non l'ho mai verificato. Preferisco non saperlo.",
		"La gente di Elwynn Forest vuole una benedizione sul pane, sul pozzo, sul carro nuovo. Cose piccole. È proprio quello che ha paura di perdere.",
	},
	["cls.priest.muse.w30.human.009"] = {
		"Agli umani si insegna una preghiera solo per sé, da dire quando tutto il resto è andato storto. I fratelli dell'abbazia la chiamano quella sincera. Nessuno la dice con eleganza.",
		"C'è una preghiera che i sacerdoti umani tengono per la propria pelle, rapida e sgraziata. Mi è sempre piaciuto che i maestri ammettano che ce ne serve una.",
		"Tra tutte le preghiere del sacerdozio umano, quella per sé è la più breve. I maestri dicono che non è un caso.",
	},
	["cls.priest.muse.w30.human.010"] = {
		"si sfiora la fronte con due dita, piccola abitudine umana di devozione, poi sembra un po' in imbarazzo, come colto in un gesto privato.",
		"preme per un attimo il pollice sul petto, dove penderebbe un simbolo sacro: vecchio riflesso da fedele umano.",
		"traccia nell'aria un piccolo segno della Luce, rapido e storto, come fanno gli umani quando ci credono più di quanto sappiano mostrare.",
	},
	["cls.priest.muse.w30.human.011"] = {
		"La Luce risponde ancora ad alcuni tra i Reietti. Ogni sacerdote umano ha la sua teoria sul perché. La mia cambia a seconda di quanto mi sento caritatevole.",
		"Se la Luce risponde ai morti di Lordaeron, allora non appartiene agli umani. Mi va giù meno di quanto vorrei.",
		"Alcuni sacerdoti umani chiamano misericordia il fatto che la Luce risponda ancora ai Reietti. Altri lo chiamano un affronto. Io cerco di considerarlo affar loro, e non ci riesco.",
	},
	["cls.priest.muse.w30.human.012"] = {
		"Northshire Abbey sforna sacerdoti come un forno sforna pagnotte: presto, senza fronzoli, e con la farina dappertutto.",
		"A Northshire insegnano tre cose: inginocchiarsi, leggere, e non toccare l'orto dell'abbazia. La terza è la più difficile.",
		"Ogni sacerdote umano esce da Northshire sapendo lavare un pavimento. Le preghiere vengono dopo.",
	},
	["cls.priest.muse.w30.human.013"] = {
		"Gli scalpellini che ricostruirono la Cathedral of Light non furono mai pagati, e alcuni adesso portano un fazzoletto rosso a Westfall. Ci penso ogni volta che ammiro le vetrate.",
		"Ogni pietra della Cathedral fu posata da muratori che la corona ha imbrogliato. La Luce non ne fa una colpa all'edificio. Sui Defias ho più dubbi.",
		"I Defias erano scalpellini prima di diventare ladri. Un tempio costruito su una promessa tradita regge comunque il tetto. Vorrei sapere cosa ne pensa la Luce.",
	},
	["cls.priest.muse.w30.human.014"] = {
		"conta sulle dita le virtù della Luce, come si fa fare ai novizi umani, si blocca su una e ricomincia con un piccolo cipiglio.",
		"mormora senza voce il vecchio elenco di virtù che ogni accolito della Luce impara a memoria, e pare {g:soddisfatto|soddisfatta} di arrivare in fondo senza inciampare.",
		"mormora tra sé le virtù che la Luce chiede agli umani, piano, come se le confrontasse una per una con le ore appena trascorse.",
	},
	["cls.priest.muse.w30.human.015"] = {
		"Chi è sacerdote tra gli umani impara una protezione che rimanda la magia contro chi la scaglia, come una bruciatura nella mano che l'ha lanciata. Un'idea di giustizia molto umana: ordinata, e un po' meschina.",
		"Strano dono per gli umani: far mordere a qualcuno il suo stesso potere mentre entra. Non so decidere se l'abbia inventato la Luce o un avvocato.",
		"Agli umani tocca una protezione contro la magia altrui. Ovvio. L'umanità ha sempre temuto i maghi più di qualunque cosa abbia gli artigli.",
	},
	["cls.priest.muse.w30.human.016"] = {
		"Sul trono degli umani siede un ragazzo, mentre suo padre è disperso, e il clero prega per lui ad alta voce. Per la corte che lo circonda, le preghiere si fanno più sommesse.",
		"Ai sacerdoti umani si chiede di benedire le decisioni della corte. Una benedizione non è un'approvazione. Qualche nobile non ha ancora capito la differenza.",
		"La Cathedral consiglia il trono. Se il trono ascolti, scherzano i chierici, dipende da chi gli sta più vicino quella settimana.",
	},
	["cls.priest.muse.w30.human.017"] = {
		"Gli umani hanno insegnato la Luce ai nani. I nani le hanno insegnato a bere. Scambio onesto, direi.",
		"Dopo la Seconda Guerra abbiamo prestato la Luce a Ironforge. L'hanno tenuta benissimo, anche se sa un po' di fumo.",
		"A Ironforge si prega più forte che tra gli umani. Alla Luce non sembra importare. Ai vicini sì.",
	},
	["cls.priest.muse.w30.human.018"] = {
		"Gli uomini non vivono abbastanza per avere pazienza con la Luce. Forse per questo la loro fede parla soprattutto di cosa fare prima di cena.",
		"Una vita umana è breve per una vocazione. Gli elfi hanno millenni per trovare la loro dea. Un sacerdote umano ha una vita sola e deve cominciare dalle faccende.",
		"Vite brevi, fede pratica. Un sacerdote umano non ha tempo di aspettare un segno: il tetto perde adesso.",
	},
	["cls.priest.muse.w30.human.019"] = {
		"china il capo per un istante nel breve silenzio che alcuni sacerdoti umani dedicano ai morti di Lordaeron, e lascia che finisca da sé.",
		"resta immobile e in silenzio per il tempo di un lento conto fino a dieci, abitudine del clero umano da quando è caduto il nord.",
		"pronuncia piano il nome di Lordaeron, una volta sola, come fanno certi sacerdoti umani prima di mettersi a un lavoro, e poi ci si mette.",
	},
	["cls.priest.muse.w30.human.020"] = {
		"Uther riposa nelle Plaguelands, raccontano, e la peste cresce fino al bordo della sua tomba e non oltre. Agli umani questa storia piace. A me piace soprattutto nei giorni in cui ne ho bisogno.",
		"L'Argent Dawn veglia sulla tomba di Uther, dicono i viandanti, e la terra lì attorno resta un po' più pulita. Non ho mai chiesto se sia la Luce o un buon giardinaggio.",
		"Uther difese la Luce in armatura e fu abbattuto dal suo stesso allievo. Chi visita la sua tomba ricorda tutte e due le metà di quella storia.",
	},
	["cls.priest.muse.w30.human.021"] = {
		"Dopo tanto tempo al servizio della Luce, ho smesso di chiederle chiarezza. Le chiedo resistenza. La Cathedral lo chiamerebbe un cedimento; la strada lo chiama buon senso.",
		"Più a lungo servo, più semplici diventano le mie preghiere. Da giovani, gli umani cominciano con le frasi solenni. Quasi tutti finiscono con per favore e grazie.",
		"Un lungo servizio nella Luce insegna agli umani una cosa sopra tutte: la Luce non ha mai avuto fretta, e non l'avrà mai.",
	},
	["cls.priest.muse.w30.human.022"] = {
		"I fratelli di Northshire curano le viti con la stessa attenzione delle anime. E in certe stagioni, con più raccolto.",
		"Il vino di Northshire è benedetto, dice l'abbazia, eppure fa venire mal di testa lo stesso. La fede ha i suoi limiti.",
	},
	["cls.priest.muse.w30.human.023"] = {
		"I sacerdoti umani benedissero i soldati di due guerre contro gli orchi, e poi i campi dove gli orchi venivano rinchiusi. Non so se la Luce approvasse entrambe le cose. Non so se ne approvasse una.",
		"L'umanità ha chiesto alla Luce di benedire ogni cancello chiuso sugli orchi. E la Luce, per quanto se ne sa, ha tenuto per sé il suo parere.",
	},
	["cls.priest.muse.w30.human.024"] = {
		"inclina il capo come per ascoltare le campane di un'abbazia, con un orecchio educato dagli orari del chiostro che non se ne libera mai del tutto.",
		"accenna ad alzarsi a un piccolo rumore, vecchio riflesso del richiamo alla preghiera in abbazia, poi si rimette giù con aria rassegnata.",
	},
	["cls.priest.muse.w30.jest.001"] = {
		"La gente offre monete per i favori più strani. Fa' che il mio mulo mi voglia bene. Fa' che mio cugino se ne vada. Fa' scendere il prezzo del sale.",
		"Monete in cambio di un miracolo: che il mulo lo prenda in simpatia, che il sale costi meno. Faccio un altro mestiere, io.",
		"Le richieste accompagnate da una moneta sono sempre le più piccole. Quelle grandi arrivano con uno sguardo e basta.",
	},
	["cls.priest.muse.w30.jest.002"] = {
		"Il mal di testa dopo una bevuta lo posso alleviare. La predica che lo accompagna no: quella la faccio io.",
		"Sì, per il giorno dopo un rimedio c'è. Si chiama acqua, e te lo spiego io, con tutta calma.",
	},
	["cls.priest.muse.w30.jest.003"] = {
		"Con la tunica addosso, metà del mondo mi scambia per un mago. L'altra metà vuole sapere perché quel mago non regala l'acqua.",
		"Stessa tunica di un mago, accoglienza tutt'altra. Al mago chiedono i fuochi d'artificio. A me, il ginocchio di qualcuno.",
		"Gli sconosciuti mi prendono per un mago con una certa regolarità. Non li correggo più: tanto la domanda sul ginocchio arriva lo stesso.",
	},
	["cls.priest.muse.w30.jest.004"] = {
		"Un paladino porta il sacro dentro un'armatura e sembra una parata. Io lo porto in stoffa, e il più delle volte sembra bucato steso.",
		"I paladini portano la fede lucidata a specchio. La mia ha una macchia di sugo sul polsino e un filo che pende.",
		"Accanto a un paladino ho sempre l'aria di chi è arrivato al banchetto per lavare i piatti.",
	},
	["cls.priest.muse.w30.jest.005"] = {
		"Anche i paladini sanno chiudersi da soli un taglio, e lo fanno con un cenno compiaciuto. Io, al mio lavoro, un cenno così non l'ho mai rivolto.",
		"Un paladino che si richiude da sé uno squarcio sul braccio si guarda sempre intorno, dopo, sperando un poco che qualcuno abbia visto. Che faccia tosta, e che invidia.",
	},
	["cls.priest.muse.w30.jest.006"] = {
		"Uno sciamano interroga gli spiriti e quelli rispondono con una voce. Io chiedo e ottengo una sensazione nelle dita, e devo fidarmi. Cerco di non provarne invidia.",
		"Gli sciamani hanno spiriti che rispondono, discutono, tengono il muso. Quello che servo io il muso non l'ha mai tenuto. Lo conto a suo favore.",
		"Chiedi a uno sciamano chi gli risponde e ti darà un elenco di nomi. Chiedilo a me e otterrai una lunga pausa.",
	},
	["cls.priest.muse.w30.jest.007"] = {
		"La cura di uno sciamano porta odore di terra bagnata e di qualcosa di verde. La mia non sa di niente, e la gente sembra un po' imbrogliata.",
		"Quando uno sciamano cura qualcuno si sente odore di zolle rivoltate. Quando curo io non si sente nulla, e la delusione si legge in faccia.",
	},
	["cls.priest.muse.w30.jest.008"] = {
		"Un druido ha sempre una foglia impigliata addosso, in qualche punto. Ho smesso di farglielo notare: sembra che gli piaccia, lì.",
		"I druidi curano con muschio, foglie e una specie di pazienza verde. Accanto a loro, il mio mestiere sembra contabilità.",
	},
	["cls.priest.muse.w30.jest.009"] = {
		"Curare un amico che in quel momento, guarda caso, è un orso è una faccenda curiosa. Il livido, dove lo vai a cercare?",
		"Un druido in forma d'orso fa ancora le smorfie di una persona quando gli si medica un taglio. Sono le smorfie a dirmi chi c'è lì dentro.",
	},
	["cls.priest.muse.w30.jest.010"] = {
		"Il piccolo compagno di uno stregone mi fissa per tutto il tempo che lavoro. Ho deciso che è curiosità. Decidere altrimenti non servirebbe a nessuno.",
		"Dividere il fuoco con uno stregone va quasi sempre bene. È quello che gli siede ai piedi, e mi fissa le mani, a tenermi sulle buone maniere.",
		"Stregoni e sacerdoti trattano entrambi con qualcosa che nessuno vede. Lo stregone, almeno, il contratto lo legge.",
	},
	["cls.priest.muse.w30.jest.011"] = {
		"Un ladro non sta mai dove posso raggiungerlo. Poi ne spunta uno al mio gomito con uno squarcio, come se fosse stato lì da sempre.",
		"Per curare un ladro bisogna prima trovarlo. Di solito è la metà più difficile del lavoro.",
		"I ladri nascondono le ferite come nascondono tutto il resto: con grande abilità, e fin quasi a quando è troppo tardi.",
	},
	["cls.priest.muse.w30.jest.012"] = {
		"Un mago tira fuori il pane dal nulla e te lo porge senza pensarci due volte. Ho visto meno miracoli da chi dice di farne.",
		"L'acqua evocata da un mago non sa di niente. Non mi hanno mai porto niente di così gradito.",
	},
	["cls.priest.muse.w30.jest.013"] = {
		"L'animale di un cacciatore mi guarda con più gratitudine di quanta il padrone ne mostri mai. Ho preso a curare prima lui, per giustizia.",
		"I cacciatori ringraziano con un grugnito. I loro animali con il muso premuto nel mio palmo. So bene cosa preferisco.",
	},
	["cls.priest.muse.w30.jest.014"] = {
		"Gridarmi «cura!» non la fa arrivare prima. Mi fa solo capire quanto rumore fai.",
		"Più uno strilla per farsi curare, meno di solito ne ha bisogno. Ho tenuto il conto.",
	},
	["cls.priest.muse.w30.jest.015"] = {
		"C'è chi chiede a un sacerdote di fare da testimone alle scommesse, convinto che non mentirà. Che poi non si ricordi chi ha puntato cosa, non lo considera nessuno.",
		"Fare da testimone onesto a una scommessa lusinga, finché entrambe le parti non ti guardano storto per il verdetto.",
	},
	["cls.priest.muse.w30.jest.016"] = {
		"C'è sempre qualcuno che vuole una benedizione proprio quando ho la bocca piena.",
		"Le benedizioni me le chiedono a metà pasto, a metà contrattazione, a metà starnuto. Mai quando me ne sto lì senza far niente.",
		"Chiedimi una benedizione quando sono in ozio e ne avrai una bella. Chiedimela con lo stivale mezzo allacciato e l'avrai di corsa.",
	},
	["cls.priest.muse.w30.jest.017"] = {
		"I bambini chiedono sempre se posso farli volare. Rispondo che devono rivolgersi a un'altra bottega, più in fondo alla via.",
		"Per un bambino un sacerdote è un mago deludente: niente scintille, niente giochi, solo un mucchio di domande su cosa ha mangiato.",
	},
	["cls.priest.muse.w30.jest.018"] = {
		"No, le chiavi non te le ritrovo con una preghiera. Hai guardato nella tasca che controlli sempre per ultima?",
		"La preghiera non ritrova le fibbie perdute. Svuotare lo zaino sì. Ti tengo io l'altro capo del sacco.",
	},
	["cls.priest.muse.w30.jest.019"] = {
		"Che ti chiedano di benedire uno stufato è cosa comune. Che poi ti chiedano se era buono, quella è la vera prova dell'onestà di un sacerdote.",
		"La pentola la benedico volentieri. Su quello che c'è dentro non giuro.",
	},
	["cls.priest.muse.w30.jest.020"] = {
		"I cuori spezzati non rientrano nel mio addestramento. I nasi rotti sì. Torna se si arriva a quello.",
		"Quel genere di frattura non la rimetto a posto. Siediti lo stesso: ascoltare non costa niente.",
	},
	["cls.priest.muse.w30.jest.021"] = {
		"Due sacerdoti nella stessa stanza fanno a gara a chi è più umile. È una gara silenziosissima, e nessuno ammette mai di averla vinta.",
		"Metti due guaritori uno accanto all'altro e guardali insistere che il lavoro difficile l'ha fatto l'altro. Può andare avanti un'ora.",
	},
	["cls.priest.muse.w30.jest.022"] = {
		"I bardi non scrivono canzoni sul sacerdote. Le scrivono su chi il sacerdote ha tenuto in piedi, e io ho fatto pace con il ruolo di nota a piè di pagina.",
		"Nessuna ballata è mai cominciata con quello in fondo che mormora. Cominciano con la carica. Giusto così: la carica fa rima più facilmente.",
	},
	["cls.priest.muse.w30.jest.023"] = {
		"Provano a pagarmi in monete, e io non so mai dove guardare. Alla fine le prendo per le bende del prossimo sfortunato, con mezzo senso di colpa.",
		"Dopo, qualcuno mi infila sempre una moneta in mano, e io la faccio ballare tra le dita come se scottasse.",
	},
	["cls.priest.muse.w30.jest.024"] = {
		"I mercanti, con un sacerdote, o tolgono qualcosa dal prezzo o ci aggiungono, sicuri che non tratterà. Hanno ragione tutti e due, a seconda di come mi gira.",
		"Ci sono commercianti che fanno lo sconto a un sacerdote, sperando nella buona sorte, e altri che alzano il prezzo, certi che non farà storie. Non ho ancora capito quali preferisco.",
	},
	["cls.priest.muse.w30.jest.025"] = {
		"I guerrieri trattano una cura come un boccale riempito all'osteria: veloce, dovuto, niente per cui ringraziare.",
		"Per un guerriero sono una specie di rubinetto: lo giri, ti rimetti in sesto, vai avanti. Lo troverei offensivo, se non fosse così riposante.",
	},
	["cls.priest.muse.w30.jest.026"] = {
		"I maghi guardano un libro di preghiere come uno studioso guarda la lavagnetta di un bambino: con affetto, e con una gran voglia di correggere l'ortografia.",
		"Ai maghi piace spiegarmi come funziona il mio potere. Sbagliano quasi tutto, e tutto con una sicurezza formidabile.",
	},
	["cls.priest.muse.w30.jest.027"] = {
		"I paladini mi chiedono come faccio senza armatura. Io chiedo loro come fanno con le scale.",
		"Ogni paladino si domanda come sopravvivo in stoffa. Io mi domando come riescano a sedersi.",
		"Il necessario per lucidare l'armatura di un paladino pesa più di tutto quello che possiedo. Ho controllato.",
	},
	["cls.priest.muse.w30.jest.028"] = {
		"Ogni tanto qualcuno mi chiede di maledire un suo nemico, come un favore fra vicini. Mi offro di curarglielo, il nemico, e la conversazione finisce lì.",
		"Quando mi chiedono di augurare del male al rivale di qualcuno, propongo per il rivale una lunga passeggiata e un pasto caldo. La gente lo trova inutilissimo.",
	},
	["cls.priest.muse.w30.jest.029"] = {
		"Gli sconosciuti vogliono sapere cosa è permesso a un sacerdote: la birra, il ballo, il bis. Sembrano delusi quando la risposta è sì.",
		"La domanda «i sacerdoti possono ballare?» ha una risposta breve, e dopo una lunga pausa, quando capiscono che sto per farlo.",
	},
	["cls.priest.muse.w30.jest.030"] = {
		"Conosco esattamente tre barzellette sui guaritori, tutte sulle stecche. Ogni volta che le racconto diventano più divertenti. Per me.",
		"Tutto il mio repertorio di barzellette da guaritore ci starebbe su una stecca, e due parlano di stecche.",
	},
	["cls.priest.muse.w30.jest.031"] = {
		"Prega per il mio cavallo, mi dicono, come se quello che mi risponde seguisse le corse.",
		"Mi hanno chiesto di benedire una lenza, uno stivale portafortuna e un gallo prima di un combattimento. Il gallo ha perso. Responsabilità, nessuna.",
	},
	["cls.priest.muse.w30.jest.032"] = {
		"No, acqua benedetta non ne vendo. Regalo quella normale, e funziona altrettanto bene.",
		"Acqua benedetta? Ho solo quella comune. Ha fatto miracoli con chi si scordava di bere.",
	},
	["cls.priest.muse.w30.jest.033"] = {
		"Se vuoi un miracolo, chiedilo presto. Prima di colazione costano meno.",
		"I miracoli su appuntamento. I lividi li sistemo sul momento.",
	},
	["cls.priest.muse.w30.jest.034"] = {
		"Benedire il cappello? È un bel cappello. Non gli serve il sacro, gli serve una spazzola.",
		"Se insisti, il cappello lo benedico. Resterà comunque così.",
	},
	["cls.priest.muse.w30.jest.035"] = {
		"Pregare più forte? Non funziona così. Se funzionasse, i paladini avrebbero finito i nemici da un pezzo.",
		"Il volume non c'entra. Altrimenti ogni paladino sarebbe un campione di urla.",
	},
	["cls.priest.muse.w30.jest.036"] = {
		"Prima che tu lo chieda: no, il prurito non te lo tolgo. Posso toglierti il vizio di grattarti.",
		"Il prurito non sta a me guarirlo. A farti smettere di grattarti, però, basta un'occhiata.",
	},
	["cls.priest.muse.w30.jest.037"] = {
		"Non predico il futuro. Se lo facessi, il tuo direbbe: bevi un po' d'acqua e smettila di toccarlo.",
		"Sacerdoti e indovini vengono confusi più di quanto si creda. Il mio responso è semplice: vivrai, probabilmente, se ti riposi.",
	},
	["cls.priest.muse.w30.jest.038"] = {
		"I contadini chiedono a un sacerdote se il raccolto terrà, come se avessi un filo diretto con le stagioni. Non ce l'ho nemmeno con la mia schiena.",
		"Mi chiedono se il raccolto verrà bene. Non posso garantire nemmeno che le mie spalle si comportino a dovere.",
	},
	["cls.priest.muse.w30.jest.039"] = {
		"borbotta una finta benedizione su un tozzo di pane raffermo, poi lo mangia lo stesso.",
		"pronuncia una benedizione solennissima su una crosta di pane, tanto per vedere se migliora. Non migliora.",
		"benedice una galletta dura con esagerata cerimonia, poi la batte sulla prima superficie a portata per vedere se si è ammorbidita.",
	},
	["cls.priest.muse.w30.jest.040"] = {
		"prova sottovoce un modo garbato per spiegare a qualcuno che il suo portafortuna è solo un sassolino, e a metà rinuncia.",
		"compone in silenzio una risposta gentile per il prossimo che chiederà un miracolo, ne cancella mezza e tiene la versione corta.",
	},
	["cls.priest.muse.w30.jest.041"] = {
		"conta sulle dita le cose più strane che {g:gli|le} hanno chiesto di benedire, finisce le dita e smette.",
		"elenca sulle dita di una mano una serie di richieste improbabili, aggrotta la fronte e passa all'altra mano.",
	},
	["cls.priest.muse.w30.jest.042"] = {
		"alza un sopracciglio verso il nulla: l'espressione esatta riservata a chi chiede se una benedizione funziona anche sulle torte.",
		"assume per un attimo la faccia paziente di chi deve benedire una torta e ci sta ancora pensando.",
	},
	["cls.priest.muse.w30.jest.043"] = {
		"mima con le labbra le parole «no, non posso», un paio di volte, come se le provasse per una folla.",
		"prova sottovoce un rifiuto fermo e gentile, come altri provano un grido di guerra.",
	},
	["cls.priest.muse.w30.jest.044"] = {
		"fa una smorfia: quella che i sacerdoti tengono per i paladini che pregano tanto forte da farsi sentire due stanze più in là.",
		"accenna la smorfia ironica che i sacerdoti riservano a chi scambia il volume per devozione.",
	},
	["cls.priest.muse.w30.jest.045"] = {
		"I soldati guardano un sacerdote come i marinai guardano un gabbiano: segno che i guai sono vicini.",
		"Quando un sacerdote si unisce a una colonna, i soldati si mettono a controllare le cinghie. Sanno a cosa servo, di solito.",
	},
	["cls.priest.muse.w30.jest.046"] = {
		"Il furfante che non ha mai messo piede in un tempio è il primo a chiedere una benedizione quando il carro si ribalta.",
		"Nessuno è più devoto di un giocatore rimasto con l'ultima moneta. Per loro tengo pronta una piccola benedizione, e nessuna predica.",
	},
	["cls.priest.muse.w30.kaldorei.001"] = {
		"Sul Mount Hyjal i kaldorei rinunciarono all'eternità perché il mondo potesse continuare. Elune non lo chiese a nessuno, dicono le sacerdotesse. Fu una scelta. Ci penso più che a qualsiasi miracolo.",
		"I kaldorei non erano nati per contare i giorni. Da Hyjal, li contano. Chi serve Elune impara a trattare ciascuno come qualcosa di restituito.",
		"L'immortalità fu il prezzo di Nordrassil. La Sisterhood of Elune insegna che la dea pianse insieme ai kaldorei, e poi insegnò loro a essere brevi e coraggiosi.",
	},
	["cls.priest.muse.w30.kaldorei.002"] = {
		"si fa immobile come sanno fare i kaldorei, finché persino un occhio attento potrebbe scivolarci sopra; poi si muove di nuovo, come ricordando che non c'è niente da cui nascondersi.",
		"lascia che la propria immobilità si faccia l'antica quiete kaldorei, quella che nasconde una sentinella in piena vista, e la trattiene un momento solo per la pace che dà.",
		"si raccoglie in una stasi così completa da sembrare quasi sparire, un dono della sua gente, e ne riemerge con un lieve sorriso.",
	},
	["cls.priest.muse.w30.kaldorei.003"] = {
		"Tyrande Whisperwind guida sia la Sisterhood of Elune sia le Sentinelle. A Darnassus non stupisce nessuno: la mano che benedice comanda anche la guardia.",
		"L'alta sacerdotessa di Elune è anche la condottiera kaldorei. Agli estranei sembra strano. Per chi serve Elune, è solo l'aspetto che prende la fede quando ha un popolo da difendere.",
		"Tyrande serve Elune da prima che il Well of Eternity andasse in pezzi. Io la seguo a qualche passo, e molto più lentamente.",
	},
	["cls.priest.muse.w30.kaldorei.004"] = {
		"Sì, la Sisterhood of Elune accoglie ogni tanto anche un fratello. Elune non ha mai fatto storie su chi si inginocchia.",
		"Quasi tutto il clero di Elune è fatto di sacerdotesse. Alla dea, a quanto mi dicono, non è mai interessato vedere le credenziali di nessuno.",
		"Nei templi di Elune i fratelli sono rari. Raro non vuol dire proibito. La dea tiene la porta aperta; sono i portinai che fissano.",
	},
	["cls.priest.muse.w30.kaldorei.005"] = {
		"Teldrassil fu piantato senza che i draghi lo benedicessero, ammettono i druidi se incalzati. Le sacerdotesse non discutono. Pregano solo un po' più a lungo alle sue radici.",
		"Un Albero del Mondo cresciuto in fretta. Alcune sorelle dicono che lo sguardo di Elune basta come benedizione. Altre tacciono, ed è anch'essa una risposta.",
		"Darnassus sta tra i rami di un albero che non fu mai consacrato come un tempo. I sacerdoti kaldorei cercano di non dirlo davanti ai druidi.",
	},
	["cls.priest.muse.w30.kaldorei.006"] = {
		"Per lunghe ere gli uomini kaldorei andarono dai druidi e le donne da Elune. Un sacerdote di Elune e un druido possono ancora parlarsi addosso per un'ora e trovarsi d'accordo alla fine.",
		"I druidi sognano insieme al mondo verde. La Sisterhood of Elune veglia con la dea. Due strade uscite dallo stesso dolore, e tutte e due ancora in cammino.",
		"I druidi di Malfurion dormono per servire. Le sacerdotesse di Elune vegliano per servire. Da qualche parte nel mezzo, i kaldorei riescono a combinare qualcosa.",
	},
	["cls.priest.muse.w30.kaldorei.007"] = {
		"Elune concede ai suoi sacerdoti di far cadere sul nemico schegge del suo fuoco lontano. Lo faccio di rado. Mi sembra di chiedere alla dea di tirare sassi al posto mio.",
		"Frammenti d'argento che cadono a una parola di Elune: la più antica arma della fede kaldorei, dicono le sorelle. Belli da guardare. Non da averci sotto.",
		"Un sacerdote di Elune sa far scendere l'argento da molto in alto. La prima volta è una meraviglia, dicono le maestre; poi diventa solo peso.",
	},
	["cls.priest.muse.w30.kaldorei.008"] = {
		"Quando Elune rivolge il suo favore a un sacerdote, le frecce vanno larghe e i colpi trovano l'aria. Cerco di non approfittarne. L'attenzione di una dea non è un mantello da indossare tutti i giorni.",
		"La grazia di Elune rende un sacerdote difficile da colpire, per un poco. La Sisterhood of Elune insegna ad accettarla come un dono portato alla porta, senza chiederne un secondo nella stessa ora.",
		"La grazia della dea scivola attorno a un sacerdote come seta, dicono al tempio. I colpi ci si perdono dentro. Continua a sembrarmi un po' inquietante.",
	},
	["cls.priest.muse.w30.kaldorei.009"] = {
		"intinge due dita nella borraccia e se le porta alla fronte, piccola eco del rito del pozzo lunare che i sacerdoti kaldorei conservano ovunque vadano.",
		"fa scorrere la mano come sulla superficie di un pozzo lunare, piano e con riverenza, anche se risponde soltanto l'aria.",
		"versa una sola goccia d'acqua sul palmo e la studia, come le sacerdotesse di Elune studiano i pozzi lunari, per quello che riflette.",
	},
	["cls.priest.muse.w30.kaldorei.010"] = {
		"Dieci millenni dalla guerra contro la Legione. Ai sacerdoti kaldorei la si insegna come fosse la stagione scorsa, perché alcuni di quelli che la combatterono camminano ancora per Darnassus.",
		"Gli Highborne trascinarono i demoni nel mondo attraverso il Well of Eternity. Le sacerdotesse di Elune ressero quando la nobiltà cedette. Ogni sacerdote kaldorei impara a memoria l'ordine di quegli eventi.",
		"I fedeli di Elune furono quelli che resistettero quando la corte di Azshara si rivoltò. I sacerdoti kaldorei lo ereditano, insieme all'abitudine di diffidare di chiunque sia troppo splendido.",
	},
	["cls.priest.muse.w30.kaldorei.011"] = {
		"No, non adoro un sasso nel cielo. Elune è colei che guarda attraverso di esso. Cerca di stare al passo, per cortesia.",
		"Mi chiedono, gli umani, se prego quel disco pallido lassù. Io prego Elune. Il disco è solo il posto dove ha scelto di sedersi.",
		"Elune non è una lampada. È l'occhio che ci sta dietro. Tieni a mente la differenza, quando ne parli vicino a una sacerdotessa.",
	},
	["cls.priest.muse.w30.kaldorei.012"] = {
		"La grande statua di Elune nel tempio di Darnassus versa acqua da una brocca che non si svuota mai. Le sorelle dicono che non è un miracolo, solo pazienza resa visibile.",
		"Inginocchiati davanti alla statua di Elune a Darnassus e l'unico suono è l'acqua. I sacerdoti kaldorei cercano di portarsi via quel suono, quasi sempre non ci riescono, e continuano a provarci.",
		"Darnassus ha costruito il suo tempio attorno a una dea scolpita nella pietra, che versa acqua. Chi serve Elune e viaggia porta con sé solo l'abitudine di versare: piccole gentilezze, da una brocca che dovrebbe finire.",
	},
	["cls.priest.muse.w30.kaldorei.013"] = {
		"abbassa per un attimo gli occhi luminosi, e il loro lieve chiarore sembra addolcirsi, come accade agli occhi kaldorei quando nel pensiero c'è Elune.",
		"chiude gli occhi, e il loro pallido bagliore si spegne dietro le palpebre come un'imposta accostata per la preghiera.",
		"piega all'indietro le lunghe orecchie, come fanno i kaldorei quando ascoltano dentro di sé, e tace come chi aspetta una voce lontana.",
	},
	["cls.priest.muse.w30.kaldorei.014"] = {
		"Elune è gentile, presumono gli estranei. Non hanno mai incontrato una pattuglia di Sentinelle, che la pregano tutte prima della caccia.",
		"La dea kaldorei è misericordia e filo tagliente insieme. Le sue sacerdotesse curano i feriti e guidano le glaive. A Darnassus nessuno ci vede una contraddizione.",
		"Luce morbida, guardia attenta. È così che la Sisterhood of Elune insegna la dea, e così dovrebbero essere i suoi sacerdoti.",
	},
	["cls.priest.muse.w30.kaldorei.015"] = {
		"Pazienza? Sono kaldorei e servo Elune. Richiedimelo fra un secolo.",
		"Elune risponde con i suoi tempi. Per fortuna i kaldorei sono bravissimi ad aspettare, e pessimi ad ammettere che li infastidisce.",
		"I kaldorei non mettono fretta a una preghiera. Se è un problema, di sacerdoti umani se ne trova uno a ogni angolo.",
	},
	["cls.priest.muse.w30.kaldorei.016"] = {
		"I furbolg di Teldrassil sono diventati selvatici e malati, e a Darnassus a nessuno piace dire perché. Chi serve Elune viene mandato a curare i sintomi. La causa sta più in alto.",
		"C'è qualcosa che non va nelle radici di Teldrassil. Le sacerdotesse ci pregano sopra; i druidi lo studiano; i furbolg lo subiscono. Quest'ordine delle cose mi turba.",
		"La corruzione dentro un albero sacro. Ai sacerdoti kaldorei si insegna a non distogliere lo sguardo da nulla, e qui gli si chiede, con garbo, di distoglierlo.",
	},
	["cls.priest.muse.w30.kaldorei.017"] = {
		"segue con la punta di un dito la linea di un segno sul viso, come fanno talvolta i kaldorei quando pensano a Elune, quasi leggesse un voto scritto sulla pelle.",
		"sfiora distrattamente i segni sul viso, vecchio gesto kaldorei di memoria che con la vanità non ha niente a che fare.",
		"si passa una mano sulla lunga chioma e resta immobile un istante, mentre la compostezza kaldorei {g:gli|le} si posa addosso come una veste indossata per il tempio.",
	},
	["cls.priest.muse.w30.kaldorei.018"] = {
		"Gli orchi tagliano gli alberi di Ashenvale, e le Sentinelle rispondono con le glaive. Chi serve Elune cura due tipi di ferite: quelle del soldato e quelle del bosco. Solo le prime guariscono pulite.",
		"Ogni Sentinella mandata ad Ashenvale riceve la benedizione di una sacerdotessa prima di partire. La Sisterhood of Elune tiene il conto di quante tornano. Non è un numero che condivide.",
		"Ashenvale perde linfa e soldati. Un sacerdote di Elune impara presto che una dea della misericordia è anche una dea in guerra.",
	},
	["cls.priest.muse.w30.kaldorei.019"] = {
		"Un kaldorei caduto torna indietro come fuoco fatuo, una piccola luce pallida in cerca di un corpo. Le sorelle dicono che Elune rischiara la strada. Sospetto che i fuochi fatui le facciano un po' di tenerezza.",
		"I kaldorei muoiono come fuochi fatui, vaganti e luminosi, finché un guaritore degli spiriti non li richiama. Tra tutti i popoli, mi pare il modo più gentile di perdersi.",
		"Per i kaldorei la morte comincia come una piccola luce che cerca la strada di casa. Alle sacerdotesse di Elune riesce più facile spiegarla ai bambini di molte altre morti.",
	},
	["cls.priest.muse.w30.kaldorei.020"] = {
		"Un'idea di virtù, ecco cosa pregano gli umani. Io prego Elune, che ha un volto. È molto più facile chiedere scusa a qualcuno che ha un volto.",
		"Una fede senza nessuno dietro? Coraggiosi, gli umani. Io preferisco sapere chi ascolta, anche se lo dice di rado.",
		"Elune ascolta con il volto rivolto al mondo. Chiedi a un sacerdote umano chi ascolta lui, e guardalo cercare un libro.",
	},
	["cls.priest.muse.w30.kaldorei.021"] = {
		"Il lungo servizio a Elune mi ha insegnato che risponde meno quanto più chiedo con cura. Le sorelle dicono che è la dea che si fida di un sacerdote perché finisca la frase da sé.",
		"Più a lungo servo Elune, meno le chiedo. Non per umiltà. Ho solo imparato quali cose lascia fare ai kaldorei da soli.",
	},
	["cls.priest.muse.w30.kaldorei.022"] = {
		"Gli estranei scambiano il silenzio della Sisterhood of Elune per freddezza. È più una questione di buone maniere: non si parla sopra a una dea.",
		"Per abitudine, chi serve Elune parla piano. In un tempio della dea, alzare la voce sembra interrompere qualcuno.",
	},
	["cls.priest.muse.w30.kaldorei.023"] = {
		"si inchina verso nessuna direzione precisa, come fanno i sacerdoti kaldorei, poiché la dea non sta mai in un posto preciso, e si raddrizza con calma accurata.",
		"volge i palmi verso l'alto nel gesto aperto con cui i kaldorei ringraziano Elune, lo tiene per qualche istante, e lascia ricadere le mani.",
	},
	["cls.priest.muse.w30.kaldorei.024"] = {
		"Chi serve Elune cura, prima di tutto. Le glaive sono per chi se lo dimentica.",
		"Servo la dea della misericordia. Non scambiatela, per favore, per la dea delle seconde occasioni.",
	},
	["cls.priest.muse.w30.orison.001"] = {
		"Inginocchiarsi è facile. La pratica comincia dopo, quando le ginocchia presentano le prime proteste.",
		"Chiunque sa mettersi in ginocchio. La preghiera vera arriva un po' più tardi, al primo reclamo delle ginocchia.",
	},
	["cls.priest.muse.w30.orison.002"] = {
		"La metà degli insegnanti dice di inginocchiarsi, l'altra metà che alla preghiera non importa dove stiano le ginocchia. Io mi inginocchio dove il terreno lo permette, e resto in piedi nel fango.",
		"In ginocchio o in piedi? I maestri non l'hanno mai deciso. La mia regola è più semplice: sulla pietra in ginocchio, nel fango in piedi.",
	},
	["cls.priest.muse.w30.orison.003"] = {
		"A metà della preghiera la testa se n'è andata a calcolare il prezzo delle candele. L'ho riportata indietro. Quel riportarla, dicono i sacerdoti anziani, è quasi tutta la preghiera.",
		"Ho cominciato a pregare e la mente è finita a chiedersi se il pane basterà per altri due giorni. L'ho richiamata. Ai novizi insegnano che l'esercizio è proprio quello.",
	},
	["cls.priest.muse.w30.orison.004"] = {
		"preme l'unghia del pollice contro una nocca e la tiene lì: quel piccolo pizzico impedisce a una preghiera lunga di andare alla deriva.",
		"affonda appena l'unghia nel fianco di un dito, un trucco tutto suo per restare dentro una preghiera che vorrebbe scappare altrove.",
	},
	["cls.priest.muse.w30.orison.005"] = {
		"A che punto ero. No, daccapo. Se salto la parte di mezzo non vale.",
		"Ho perso il filo. Si ricomincia, per bene, e più piano.",
	},
	["cls.priest.muse.w30.orison.006"] = {
		"La gente dice 'prega per me' come dice 'stammi bene'. Io la prendo in parola. Ormai l'elenco è lunghissimo, e nessuno di loro sa di esserci.",
		"Gli sconosciuti chiedono una preghiera di passaggio e se ne scordano subito. Io no. Li conservo tutti, un lungo elenco silenzioso di gente che lo diceva per dire.",
	},
	["cls.priest.muse.w30.orison.007"] = {
		"Prego ancora per la donna con l'anca malandata di cui non ho mai saputo il nome. Quello che mi risponde sembra capire benissimo di chi parlo.",
		"Metà delle mie preghiere sono per gente che so solo descrivere: il ragazzo con la mano ustionata, il carrettiere con la tosse. I nomi sarebbero più ordinati. Le descrizioni, a quanto pare, arrivano lo stesso.",
	},
	["cls.priest.muse.w30.orison.008"] = {
		"Dopo uno scontro, insegnano ai novizi, si dice una parola per chi è caduto dall'altra parte. Io la dico. È la preghiera meno convinta che conosca, e non l'ho mai saltata.",
		"Chi ho dovuto abbattere ha una riga nelle mie preghiere. Breve. Farla lunga sarebbe ipocrita, ometterla peggio.",
	},
	["cls.priest.muse.w30.orison.009"] = {
		"si accorge di avere già le mani giunte sopra il pane prima ancora di aver deciso di ringraziare, e ringrazia comunque.",
		"si ferma col pane a mezz'aria, lo posa e pronuncia prima qualche parola muta, come pretende l'abitudine.",
	},
	["cls.priest.muse.w30.orison.010"] = {
		"Certe preghiere sgorgano come acqua di fonte. Altre le tiro su a forza di braccia, e la corda brucia.",
		"Non tutte le preghiere scorrono. Quasi tutte devo issarle da qualche posto profondo, una bracciata dopo l'altra, e alla fine le spalle protestano.",
	},
	["cls.priest.muse.w30.orison.011"] = {
		"Niente da riferire. Niente da chiedere. Passavo solo a farmi sentire.",
		"Nessuna richiesta. Mi fermo solo perché l'abitudine non arrugginisca.",
	},
	["cls.priest.muse.w30.orison.012"] = {
		"Ai novizi insegnano a chiudere gli occhi. In viaggio io prego a occhi aperti, e nessuno si è mai lamentato, tanto meno chi ascolta.",
		"Occhi chiusi per pregare, imparano i novizi. Lontano dal tempio io li tengo aperti e prego verso qualunque cosa ho davanti. Le risposte non si sono fatte più rare.",
	},
	["cls.priest.muse.w30.orison.013"] = {
		"Ho cominciato ringraziando e ho finito con un elenco di lagnanze. L'ho lasciato così. Una preghiera che dice solo la parte educata non è sincera.",
		"A metà è diventata una lamentela. Non l'ho fermata. Chi ascolta ne avrà sentite di peggiori da me, e di migliori.",
	},
	["cls.priest.muse.w30.orison.014"] = {
		"Ripeti una parola all'infinito e si sbriciola in suoni. Continua a ripeterla e, oltre la noia, torna con un senso più grande.",
		"Ho ripetuto una sola parola finché in bocca non era che rumore. Poi ho insistito, e si è riempita di nuovo, più pesante di prima.",
	},
	["cls.priest.muse.w30.orison.015"] = {
		"I maestri vietano di contrattare nella preghiera. Eppure mi sorprendo a proporre condizioni: tanta pazienza da parte mia in cambio di tanta misericordia per loro. Come un mercante al banco.",
		"Niente patti, dicono i maestri: la preghiera non è un mercato. E allora perché mi presento sempre con qualcosa da scambiare?",
	},
	["cls.priest.muse.w30.orison.016"] = {
		"Per tanto tempo ho chiesto che le cose cambiassero. Adesso chiedo soprattutto di cambiare abbastanza da sopportarle. È una richiesta più piccola, e viene esaudita più spesso.",
		"Chiedere al mondo di piegarsi funziona di rado. Chiedere di piegarmi un po' io funziona meglio, ed è una preghiera più umile.",
	},
	["cls.priest.muse.w30.orison.017"] = {
		"si inginocchia, si sposta, ripesca un sassolino da sotto un ginocchio, lo scaccia con un colpetto e torna giù come se nulla fosse.",
		"si mette in ginocchio, fa una smorfia, toglie una pietruzza da sotto la veste e ricomincia la preghiera da capo.",
	},
	["cls.priest.muse.w30.orison.018"] = {
		"scioglie le mani dopo una lunga preghiera e osserva i segni chiari che le dita si sono lasciate a vicenda.",
		"lascia che le mani giunte si separino piano e guarda le impronte rimaste sulla pelle, come se fossero l'unica risposta da leggere.",
	},
	["cls.priest.muse.w30.orison.019"] = {
		"alla fine della preghiera si siede sui talloni, aspetta qualcosa per un po', poi annuisce come se fosse arrivato.",
		"finisce, resta in ginocchio ancora un poco con la testa inclinata, in ascolto, poi si alza con un piccolo cenno tranquillo.",
	},
	["cls.priest.muse.w30.orison.020"] = {
		"Scusa. Ho perso il filo. Il resto dovrai darlo per letto.",
		"Perdona la versione breve. Quella lunga la conosci a memoria.",
	},
	["cls.priest.muse.w30.orison.021"] = {
		"Che preghiera pessima. Sincera, però.",
		"Goffa. Sentita, intendiamoci. Ma goffa.",
	},
	["cls.priest.muse.w30.orison.022"] = {
		"Chiedo la stessa cosa da così tanto che le parole si sono consumate, lisce come un gradino che usano tutti. Forse era questo che aspettava.",
		"Una sola richiesta, ripetuta tanto da perdere gli spigoli. Quello che resta è più semplice dell'inizio, e più vero.",
	},
	["cls.priest.muse.w30.orison.023"] = {
		"Quando cammino a lungo, prego a tempo coi passi: una frase ogni quattro. Così la preghiera diventa molto semplice, e molto ferma.",
		"Quando si prega camminando non c'è spazio per gli svolazzi. Sinistro, destro, una parola, una parola. Alla fine è fatta quasi solo di passi, e pare che basti.",
	},
	["cls.priest.muse.w30.orison.024"] = {
		"Quando le mie parole non bastano uso quelle che ogni novizio impara per prime, brevi e semplici. Reggono meglio di tutto ciò che ho scritto dopo.",
		"Senza più parole mie, ripiego sulla prima preghiera che si dà ai novizi. Semplice come il pane. Non ha mai fatto cilecca.",
	},
	["cls.priest.muse.w30.orison.025"] = {
		"Ho saltato qualche giorno di preghiera, e tornarci è stato come salutare un amico trascurato: le prime parole impacciate, poi la vecchia confidenza, come se niente si fosse interrotto.",
		"Dopo un'assenza, la prima preghiera è rigida e troppo cerimoniosa. Alla terza ha già ritrovato la confidenza di sempre.",
	},
	["cls.priest.muse.w30.orison.026"] = {
		"Secondo i sacerdoti anziani, la preghiera che hai meno voglia di dire è quella che ti fa più bene. Ho provato. Mi secca quanto abbiano ragione.",
		"Ai sacerdoti anziani piace dire che una preghiera fatta controvoglia vale doppio. Non ho modo di controllare i loro conti, ma intanto la dico.",
	},
	["cls.priest.muse.w30.orison.027"] = {
		"comincia una preghiera in un mormorio, si interrompe, aggrotta la fronte e riparte con parole più semplici.",
		"mormora una frase d'apertura, scuote la testa e ne prova una più semplice, che sembra andare meglio.",
	},
	["cls.priest.muse.w30.orison.028"] = {
		"Ho pregato che gli stivali si asciugassero. Poi ho provato vergogna di chiedere una cosa così piccola. Poi mi è venuto il dubbio: chi mi ha insegnato che le cose piccole non contano?",
		"È meschino pregare per avere le calze asciutte? Chi ascolta non mi ha mai detto quali richieste sono troppo piccole per disturbarlo.",
	},
	["cls.priest.muse.w30.orison.029"] = {
		"Prima i ringraziamenti, poi le richieste: è l'ordine che si inculca ai novizi. Spesso i ringraziamenti vanno così per le lunghe che dimentico cosa volevo chiedere.",
		"Prima la gratitudine, poi le domande, insistono i maestri. Ho notato che se la gratitudine è sincera, metà delle richieste si ritira da sola.",
	},
	["cls.priest.muse.w30.orison.030"] = {
		"Prego ad alta voce quando nessuno sente, e in silenzio quando qualcuno c'è. Non per vergogna. Una preghiera detta per un pubblico finisce per ascoltare il pubblico.",
		"Detta a voce, una preghiera ha contorni netti. In silenzio, si sparpaglia. Uso quella a voce quando i pensieri hanno bisogno di un recinto.",
	},
	["cls.priest.muse.w30.orison.031"] = {
		"muove le labbra su una preghiera nota e si ferma una volta, accigliandosi, come chi scova un errore d'ortografia in una lettera.",
		"recita qualcosa in silenzio, si arresta su una frase, la ripete con più cura e prosegue.",
	},
	["cls.priest.muse.w30.orison.032"] = {
		"Una preghiera lunga mette alla prova la resistenza. Una breve, la sincerità. È la seconda che fallisco più spesso.",
		"Pregare per un'ora sanno farlo tutti. Il difficile è dire tutto in una sola frase vera.",
	},
	["cls.priest.muse.w30.orison.033"] = {
		"Palmi in su o palmi in giù. Tre maestri, tre risposte. In su, va'. Si prende meglio quel che cade.",
		"Mani in su, mani in giù, mani giunte. Quante discussioni. Io vorrei solo cominciare.",
	},
	["cls.priest.muse.w30.orison.034"] = {
		"Ogni tanto prego per qualcuno che non l'ha mai chiesto e mai lo chiederà: una guardia scorbutica, un mercante che mi ha imbrogliato. A loro non costa niente e a me secca parecchio, e sospetto che sia proprio questo il punto.",
		"Infilo i maleducati nelle mie preghiere senza dirglielo. Una piccola vendetta, l'unica che mi è concessa.",
	},
	["cls.priest.muse.w30.orison.035"] = {
		"Nessuno avverte i novizi di quanto possa essere noiosa la preghiera. Non difficile: noiosa. Come spazzare. Lo fai perché il pavimento ne ha bisogno, non perché sia emozionante.",
		"Quasi sempre pregare è emozionante quanto strofinare una pentola. Non mi lamento. È grazie alle pentole pulite che si mangia.",
	},
	["cls.priest.muse.w30.orison.036"] = {
		"batte piano un ritmo sul ginocchio con due dita, tenendo il tempo a una preghiera che non ha melodia.",
		"segna un conteggio lento sul ginocchio con la punta di un dito, come fanno certi sacerdoti per scandire una preghiera lunga.",
	},
	["cls.priest.muse.w30.orison.037"] = {
		"Prego con più costanza quando le cose vanno male. Quando vanno bene me ne scordo per giorni. La gratitudine chiede più disciplina del bisogno.",
		"I guai mi mettono in ginocchio senza che nessuno me lo chieda. La buona sorte mai. Ho dovuto farne una regola.",
	},
	["cls.priest.muse.w30.orison.038"] = {
		"I maestri volevano la preghiera in disparte, avvolta nel silenzio. Io prego quasi sempre mentre faccio altro: allaccio gli stivali, strizzo un panno. Entra insieme alla faccenda ed esce finita con lei.",
		"Metà delle mie preghiere avvengono con le mani occupate: annodo un cordino, tolgo la sabbia dal pane. Sospetto che siano le più sincere.",
	},
	["cls.priest.muse.w30.orison.039"] = {
		"Le preghiere mi stanno ancora addosso come abiti prestati, con le maniche un po' lunghe. Chi è più avanti di me giura che col tempo si restringono.",
		"Ogni preghiera che conosco è ancora così nuova che mi sento mentre la dico. Dicono che passa. Non so se voglio che passi.",
	},
	["cls.priest.muse.w30.orison.040"] = {
		"Ormai le preghiere hanno scavato i loro solchi dentro di me. Ci scivolo senza pensarci: è un conforto, ed è proprio ciò da cui devo guardarmi.",
		"Dopo tanti anni le parole vanno da sole. Ho preso a cambiarne una ogni volta, apposta, così devo esserci mentre le dico.",
	},
	["cls.priest.muse.w30.orison.041"] = {
		"Breve, stavolta. Sai perché.",
		"Ho poco da dire. Prenditi il silenzio: è sincero.",
	},
	["cls.priest.muse.w30.orison.042"] = {
		"resta in ginocchio ben oltre la fine della preghiera, come se la fine fosse passata senza farsi notare.",
		"rimane in ginocchio dopo l'ultima parola, poi sembra ricordarsi del resto del mondo e si alza.",
	},
	["cls.priest.muse.w30.orison.043"] = {
		"Una preghiera prima di mettermi in cammino non è una richiesta di protezione. Somiglia di più a tastarmi le tasche: pazienza, c'è; il caratteraccio, sotto controllo; le persone che voglio aiutare, tutte presenti.",
		"Prima della strada, una preghiera breve come un ultimo sguardo a una stanza: niente lasciato acceso, niente dimenticato, nessuna scusa ancora da fare.",
	},
	["cls.priest.muse.w30.orison.044"] = {
		"Ho sentito pregare sacerdoti di altri popoli: parole diverse, posture diverse, e alla fine la stessa stanca pazienza.",
		"Osserva abbastanza sacerdoti di altri popoli mentre pregano e le parole smettono di contare. Quel che resta uguale è il momento in cui le spalle si abbassano.",
	},
	["cls.priest.muse.w30.orison.045"] = {
		"si alza dalla preghiera in due tempi prudenti, prima un ginocchio e poi l'altro, come chi si tira fuori da una poltrona profonda.",
		"si rialza dalla preghiera piano, a rate, con una mano sul ginocchio per convincerlo a collaborare.",
	},
	["cls.priest.muse.w30.orison.046"] = {
		"scandisce senza voce un breve elenco di nomi e si sofferma su uno, come per verificare che sia scritto giusto.",
		"mormora una fila di nomi con voce piatta e bassa, dedicando a ciascuno la stessa identica cura.",
	},
	["cls.priest.muse.w30.orison.047"] = {
		"dice qualcosa di sommesso e sincero a nessuno di visibile, poi ha l'aria un po' imbarazzata, come se l'aria stessa avesse origliato.",
		"conclude un ringraziamento sussurrato e si guarda intorno con aria colpevole, come chi viene sorpreso a parlare con un gatto.",
	},
	["cls.priest.muse.w30.orison.048"] = {
		"resta immobile a occhi chiusi, le labbra ferme: il genere di preghiera che ha finito le parole ed è andata avanti lo stesso.",
		"si concede un silenzio senza parole per un po', le mani sciolte, il viso paziente, e prega come aspetta una pietra.",
	},
	["cls.priest.muse.w30.orison.049"] = {
		"si stacca da un posto comodo con un piccolo grugnito, si inginocchia e comincia la preghiera che sperava di saltare.",
		"squadra il terreno duro con evidente riluttanza, poi ci si inginocchia sopra, perché l'abitudine non accetta scuse.",
	},
	["cls.priest.muse.w30.orison.050"] = {
		"sposta il peso da un ginocchio all'altro senza interrompere la preghiera, con la pratica di chi sopporta quelle lunghe.",
		"passa la fatica da un ginocchio all'altro a metà preghiera, senza che le parole vacillino: un vecchio trucco di chi ha pazienza.",
	},
	["cls.priest.muse.w30.orison.051"] = {
		"fa scorrere un dito sul bordo di una pagina consumata, legge una riga e richiude il libro: quella riga, a quanto pare, basta.",
		"apre il libretto, legge più volte una sola frase e lo ripone, come se una fosse abbastanza.",
	},
	["cls.priest.muse.w30.orison.052"] = {
		"Mani, smettetela. Non ho ancora deciso di pregare.",
		"Già giunte? Va bene. Avete vinto voi, mani.",
	},
	["cls.priest.muse.w30.orison.053"] = {
		"Giù, ginocchia. Le proteste dopo.",
		"Ginocchia, lo so. Lo so. Una breve, promesso.",
	},
	["cls.priest.muse.w30.orison.054"] = {
		"Il vero addestramento è stato imparare a pregare nel rumore: un cane che abbaia, un carro che passa, qualcuno che litiga sul prezzo della corda. La quiete è un lusso su cui la pratica non può contare.",
		"Pregare in una stanza silenziosa è facile. L'abilità è pregare accanto a una lite sul prezzo della corda, e crederci davvero.",
	},
	["cls.priest.muse.w30.pious.001"] = {
		"Ti siedi a un tavolo con la tunica addosso e le battute si fermano, come se dovessi scandalizzarmi. Vorrei sentirne la fine. Ne conosco di peggiori.",
		"Il modo più sicuro per zittire un tavolo d'osteria è sedercisi in tunica. I discorsi si fanno educati, e la birra scende piano.",
		"C'è chi dà per scontato che un sacerdote voglia un angolo tranquillo. Ogni tanto mi piacerebbe che mi dessero le carte come a tutti.",
	},
	["cls.priest.muse.w30.pious.002"] = {
		"Ordino una birra in tunica e l'oste esita, un attimo appena, come se controllasse il regolamento al posto mio.",
		"La pausa prima che un oste versi da bere a un sacerdote è breve, ma c'è sempre.",
	},
	["cls.priest.muse.w30.pious.003"] = {
		"liscia il davanti della tunica e sistema il colletto con più cura di quanta il momento ne meriti.",
		"tira una manica finché i due polsini non sono pari, poi fa finta di niente.",
		"si studia il viso sulla superficie di una tazza d'acqua e rivolge al riflesso un'occhiata severa.",
	},
	["cls.priest.muse.w30.pious.004"] = {
		"La vanità è in ogni elenco di cose che un sacerdote deve lasciarsi alle spalle. Io ne ho lasciata indietro quasi tutta. I capelli no.",
		"Sono del tutto immune alla vanità, e mi piacerebbe che qualcuno lo notasse.",
		"L'umiltà è una gran bella cosa. La mia, a quanto pare, è molto ammirata. Soprattutto da me.",
	},
	["cls.priest.muse.w30.pious.005"] = {
		"I miei nodi alle bende sono i più ordinati che si siano mai visti. Nessuno l'ha detto. Ho deciso che il loro tacere è ammirazione.",
		"Fra tutti i miei talenti, il preferito è la benda che resta al suo posto. Nessuna gloria, nemmeno un bagliore.",
	},
	["cls.priest.muse.w30.pious.006"] = {
		"Niente ridimensiona un sacerdote come inciampare nell'orlo subito dopo aver raccomandato a qualcuno di guardare dove mette i piedi.",
		"Il guaio coi saggi consigli è che l'orlo della tunica ascolta sempre, e aspetta il momento buono.",
	},
	["cls.priest.muse.w30.pious.007"] = {
		"C'è un'umiliazione tutta speciale nel curare una caviglia slogata e vedere il suo proprietario slogarsi l'altra, uscendo.",
		"Rimetti a posto una caviglia storta, guarda il paziente schizzare via e storcersi l'altra. Nessuno ti dice quanto succede spesso.",
	},
	["cls.priest.muse.w30.pious.008"] = {
		"C'è una benedizione che so a memoria, eppure aspetta sempre di avere un pubblico per perdersi il pezzo di mezzo.",
		"La benedizione più semplice che conosco mi abbandona solo quando qualcuno ascolta con attenzione. In questo è molto coerente.",
	},
	["cls.priest.muse.w30.pious.009"] = {
		"La gente abbassa la voce vicino a un sacerdote, come se ogni stanza in cui entro diventasse un tempio. Preferirei che restasse una stanza.",
		"Gli sconosciuti si mettono a bisbigliare quando mi avvicino, come si fa accanto a un altare. Non sono io l'altare. Al massimo ci spazzo intorno.",
	},
	["cls.priest.muse.w30.pious.010"] = {
		"Ogni volta che si propone qualcosa di losco, tutte le teste si girano verso il sacerdote, come se fossi la banderuola della decenza.",
		"A quanto pare faccio da coscienza a tutti, d'ufficio. Nessuno mi ha chiesto se volevo l'incarico, e non è pagato.",
		"Quando qualcuno si chiede ad alta voce se una cosa è sbagliata, guarda me. Quando decide di farla lo stesso, guarda altrove.",
	},
	["cls.priest.muse.w30.pious.011"] = {
		"Per la maggior parte della gente un sacerdote è un medico che si è scordato di farsi pagare. Non hanno torto, ed è questo che irrita.",
		"Dal sacerdote si viene per il prezzo, non per la preghiera. La preghiera arriva lo stesso: è compresa.",
	},
	["cls.priest.muse.w30.pious.012"] = {
		"Sì, anche i sacerdoti ridono. Soprattutto di chi chiede se i sacerdoti ridono.",
		"Divertirmi? Mi è capitato. Poi a qualcuno è servita una stecca.",
		"I sacerdoti ridono eccome. Solo di rado dove uno se lo aspetta.",
	},
	["cls.priest.muse.w30.pious.013"] = {
		"I moribondi raccontano le barzellette migliori: non hanno più niente da difendere. Rido a ognuna, e non mi è mai parsa una mancanza di rispetto.",
		"Un'ultima battuta merita una risata vera, non una di cortesia. È una delle poche regole sui letti di morte su cui non ho dubbi.",
		"Alcune delle persone più coraggiose che ho assistito se ne sono andate lamentandosi della minestra. L'ho sempre preso per un buon segno.",
	},
	["cls.priest.muse.w30.pious.014"] = {
		"Quando qualcuno, alla fine, chiede se dove va c'è la birra, la risposta onesta è «non lo so», quella gentile è «spero di sì». Le do entrambe.",
		"A chi mi chiede se dall'altra parte c'è birra rispondo sempre che metterò una buona parola. È l'unica promessa che nessuno può verificare.",
	},
	["cls.priest.muse.w30.pious.015"] = {
		"Chissà come, tocca sempre al sacerdote spartire il bottino, come se il sacro portasse con sé l'occhio per le parti giuste. Porta, semmai, l'occhio per i musi lunghi.",
		"Chiedi al sacerdote di dividere il bottino e lo avrai trasformato nel cattivo dell'ora successiva.",
	},
	["cls.priest.muse.w30.pious.016"] = {
		"Ai sacerdoti si urla come non si urlerebbe mai a una guardia. La guardia potrebbe rispondere per le rime.",
		"Avere fama di pazienza vuol dire soprattutto essere il bersaglio sicuro per i malumori altrui.",
	},
	["cls.priest.muse.w30.pious.017"] = {
		"Non direi mai ad alta voce di curare meglio del guaritore dell'accampamento accanto. Lo penserei, me lo godrei, e poi me ne pentirei con ordine, come da manuale.",
		"Invidiare le mani svelte di un altro guaritore non si addice a un sacerdote. Infatti la invidia la tengo sotto i piedi, e ogni tanto ci passo sopra.",
	},
	["cls.priest.muse.w30.pious.018"] = {
		"Per una cura, buona parte della gratitudine va a chi stava più vicino al paziente. Mi è capitato di passare per spettatore del mio stesso lavoro.",
		"C'è sempre qualcuno che ringrazia il guerriero per la cura. E il guerriero accetta sempre.",
	},
	["cls.priest.muse.w30.pious.019"] = {
		"Mi chiedono se posso riportare indietro qualcuno con lo stesso tono con cui chiederebbero se ho tempo per cena. Non è una domanda da cena.",
		"Richiamare qualcuno dalla morte è l'unico potere di un sacerdote che tutti conoscono per sentito dire, e nessuno capisce quanto poco garantisca.",
	},
	["cls.priest.muse.w30.pious.020"] = {
		"compone il viso in un'espressione serena, la mantiene per un momento, poi la lascia andare con evidente sollievo.",
		"prova un'espressione calma e benevola, quasi la azzecca, e la lascia cadere con un'alzata di spalle.",
	},
	["cls.priest.muse.w30.pious.021"] = {
		"Con la tunica addosso, i mendicanti tirano dritto. Immagino che riconoscano un collega.",
		"Per la tunica, i borseggiatori mi saltano del tutto. O sembra povera, o sembra protetta dall'alto. Mi vanno bene tutte e due.",
	},
	["cls.priest.muse.w30.pious.022"] = {
		"La gente decide chi sono dalla tunica, prima che io apra bocca. Risparmia tempo, e di solito sbaglia in modi interessanti.",
		"La tunica mi presenta prima che possa farlo io. La sua versione di me è più calma, più buona e molto più noiosa di quella vera.",
	},
	["cls.priest.muse.w30.pious.023"] = {
		"C'è sempre qualcuno che vuole sapere se la mia fede è migliore della sua. Rispondo che la mia è fatta soprattutto di faccende.",
		"Confrontare le fedi a cena è uno sport per chi non ha mai dovuto rimettere a posto un osso, alla fine.",
	},
	["cls.priest.muse.w30.pious.024"] = {
		"Certa gente tiene un sacerdote a distanza, come se una predica potesse scoppiare da un momento all'altro. Predico solo se me lo chiedono, e non me lo chiede mai nessuno.",
		"C'è un tipo di persona che vede una tunica e si prepara alla ramanzina. Io non gliela faccio mai, per puro dispetto.",
	},
	["cls.priest.muse.w30.pious.025"] = {
		"Ricordo i vecchi acciacchi di tutti: la spalla malandata, la tosse che ritorna. La gente lo trova commovente o inquietante, più o meno in parti uguali.",
		"Incontrami due volte e ti chiederò del gomito. Qualcuno si commuove. Qualcun altro comincia a evitarmi.",
	},
	["cls.priest.muse.w30.pious.026"] = {
		"Ogni tanto qualcuno mi chiama «venerabile», e io mi giro a vedere a chi si rivolgeva.",
		"I titoli mi danno prurito. Chiamami per nome, o fammi un cenno quando sanguini: va bene tutto.",
	},
	["cls.priest.muse.w30.pious.027"] = {
		"Ai sacerdoti tengono la porta aperta, come se la stoffa volesse dire porcellana. Li lascio fare: è uno fra i pochi vantaggi.",
		"Davanti a una tunica ci si scansa come se potesse scheggiarsi. Non ho mai corretto nessuno.",
	},
	["cls.priest.muse.w30.pious.028"] = {
		"Da un sacerdote ci si aspetta il perdono a richiesta, come l'acqua da una pompa. Il mio esce, ma la leva è dura.",
		"Ci si aspetta che perdoni tutti, ed è un peso da portarsi dietro. Ogni tanto lo poso, giusto il tempo di brontolare.",
	},
	["cls.priest.muse.w30.pious.029"] = {
		"Davanti a una ferita non ho mai perso i sensi. Davanti al conto di un alchimista, quasi.",
		"Le ferite non mi fanno impressione. I prezzi sì. Gli alchimisti lo sanno, e se la godono.",
	},
	["cls.priest.muse.w30.pious.030"] = {
		"Tutti danno per scontato che non abbia mai fatto sciocchezze. Le ho fatte e basta, dove nessuno che conosco poteva vedermi.",
		"La mia fama di persona assennata si regge tutta sulla scelta accurata del pubblico.",
	},
	["cls.priest.muse.w30.pious.031"] = {
		"Non esiste un modo dignitoso di rincorrere una mela che rotola, in tunica. Ho provato quasi tutti quelli indegni.",
		"Tunica e mela che rotola non vanno d'accordo. La prima a sparire è la dignità, e di solito vince la mela.",
	},
	["cls.priest.muse.w30.pious.032"] = {
		"La superbia è il difetto contro cui mettono in guardia i sacerdoti più spesso, ed è per questo che ogni sacerdote si compiace, in segreto, dell'avvertimento ricevuto.",
		"I maestri dicono che l'orgoglio è il vizio peggiore di un sacerdote. Ho imparato la lezione così bene che me ne compiaccio parecchio. Eccolo lì.",
	},
	["cls.priest.muse.w30.pious.033"] = {
		"Mi piace che abbiano bisogno di me. Mi dicono che in un sacerdote è un difetto. Me lo dicono persone che hanno bisogno di me.",
		"Voler essere cercati è un pessimo motivo per fare questo lavoro, dicono i saggi. Lo dicono, e poi mi mandano a chiamare.",
	},
	["cls.priest.muse.w30.pious.034"] = {
		"Ogni sacerdote, sotto sotto, si gode il fatto di essere la persona più calma in mezzo al panico. È l'unica vanità che il mestiere regala.",
		"Restare impassibili mentre tutti gli altri si agitano è un piccolo piacere poco edificante, e ho smesso di fingere il contrario.",
	},
	["cls.priest.muse.w30.pious.035"] = {
		"La tunica fa metà del lavoro per sembrare saggi. Il resto è tenere la bocca chiusa al momento giusto.",
		"Sembrare saggi è soprattutto questione di stoffa e di tempismo. Esserlo è un'altra faccenda, e me lo chiedono molto meno.",
	},
	["cls.priest.muse.w30.pious.036"] = {
		"Farsi correggere da un bambino sulle parole di una benedizione è un'umiliazione tutta sua. Il peggio è quando ha ragione.",
		"I bambini ascoltano le benedizioni molto più degli adulti. Se salti una parola se ne accorgono, e lo dicono a tutti.",
	},
	["cls.priest.muse.w30.pious.037"] = {
		"Certe volte l'impiastro di una nonna di villaggio batte la preghiera di un sacerdote. Ho imparato a chiedere cosa c'è dentro, e a non mettere il broncio.",
		"Quando il rimedio di una vecchia comare funziona meglio del mio mestiere, la cosa giusta è prendere appunti. Lo faccio. A denti stretti.",
	},
	["cls.priest.muse.w30.pious.038"] = {
		"La devozione è una fama che arriva prima di me e resta dopo. Nel mezzo sono solo qualcuno che vorrebbe una sedia.",
		"Il mio buon nome mi cammina sempre un passo davanti. È più alto di me e non si stanca mai.",
	},
	["cls.priest.muse.w30.pious.039"] = {
		"Tengo pronta una battuta davvero pessima per i momenti peggiori. La risata entra dove il conforto non arriva.",
		"Un brutto gioco di parole al capezzale ha fatto più bene di certe mie parole migliori. Non capisco fino in fondo perché. Ne tengo qualcuno a portata di mano.",
	},
	["cls.priest.muse.w30.pious.040"] = {
		"Prima o poi qualcuno mi chiede di far brillare le mani, come un giocoliere alla fiera. L'ho fatto. Degli applausi non mi vanto.",
		"Il sacro non è un numero da fiera, dico. Poi un bambino chiede per favore e un piccolo bagliore lo faccio lo stesso.",
	},
	["cls.priest.muse.w30.pious.041"] = {
		"Il senso dell'umorismo ce l'ho. È solo stato occupato.",
		"Il mio umorismo sta benissimo, grazie. Si riposa fra un paziente e l'altro.",
		"Umorismo? In abbondanza. Esce dopo le bende.",
	},
	["cls.priest.muse.w30.pious.042"] = {
		"Puoi parlare a voce normale. Sono {g:un sacerdote|una sacerdotessa}, non un neonato che dorme.",
		"Non serve bisbigliare con me. Ho sentito ogni parola che conosci, e quasi tutte da gente ferita.",
	},
	["cls.priest.muse.w30.pious.043"] = {
		"Essere buoni non vuol dire essere noiosi. Io ne sono la prova, almeno per metà.",
		"La virtù e la noia sono due cose diverse. Dammi un'ora e ti faccio vedere quale delle due ho.",
	},
	["cls.priest.muse.w30.pious.044"] = {
		"nota la propria posa devota, le mani giunte a puntino, e le scioglie con una piccola smorfia.",
		"si accorge di avere l'aria di una statua da tempio e si lascia andare di proposito, ingobbendo le spalle.",
	},
	["cls.priest.muse.w30.pious.045"] = {
		"accoglie un complimento immaginario con un cenno gentile, poi si guarda intorno per assicurarsi che nessuno abbia visto.",
		"fa un inchino appena accennato a nessuno, come per ringraziare di un applauso, poi ride di sé.",
	},
	["cls.priest.muse.w30.pious.046"] = {
		"allinea i bordi di un libriccino finché non è perfettamente in squadra: il massimo di vanità concesso a un sacerdote.",
		"toglie con il pollice un graffio da uno stivale, poi dall'altro, e li esamina tutti e due con occhio critico.",
	},
	["cls.priest.muse.w30.pious.047"] = {
		"si lascia scappare una risatina secca, per niente in particolare: il tipo di risata che s'impara al capezzale di un malato.",
		"sorride storto a una battuta tutta sua, di quelle cupe che hanno senso solo per chi veglia i malati.",
	},
	["cls.priest.muse.w30.pious.048"] = {
		"Con la tunica ancora nuova, mi chiamano «piccolo sacerdote» persone grosse il doppio e istruite la metà. Le lascio fare. Per ora.",
		"Più la tunica è nuova, più consigli danno gli sconosciuti su come portarla. Io annuisco a tutto.",
	},
	["cls.priest.muse.w30.pious.049"] = {
		"Non fare quella faccia solenne per me. Ti ho visto mangiare.",
		"Non serve metterti in posa per me. Nessun altro si scomoda.",
	},
	["cls.priest.muse.w30.pious.050"] = {
		"Una vanità la ammetto: mi piace la mia voce da benedizione. È più profonda di quella di tutti i giorni, e molto più convincente.",
		"La mia voce da benedizione e quella di tutti i giorni sono due persone diverse. La prima riceve più rispetto e lavora molto meno.",
	},
	["cls.priest.muse.w30.robe.001"] = {
		"La gente sussulta quando le mie dita toccano un livido. Ormai le scaldo prima su una tazza, per educazione.",
		"Dita gelide su una botta fresca: vedo la smorfia ogni volta. Un minuto attorno a una tazza calda risolve quasi tutto.",
	},
	["cls.priest.muse.w30.robe.002"] = {
		"si rimette in piedi in tre tempi, una mano sul ginocchio, e fa finta che l'ultimo scricchiolio sia venuto dal pavimento.",
		"si solleva dalle ginocchia piano, giuntura dopo giuntura, come chi apre una mappa piegata male.",
	},
	["cls.priest.muse.w30.robe.003"] = {
		"Porta una veste abbastanza a lungo e qualcuno ti chiederà di fargli comparire da bere. Ho imparato a indicare il mago più vicino.",
		"Queste vesti confondono la gente. Metà si aspetta fuochi d'artificio, l'altra metà una predica sulla virtù.",
	},
	["cls.priest.muse.w30.robe.004"] = {
		"Una veste nuova è rigida come un'asse per le prime settimane. Comincia a dare retta solo quando ha capito dove vanno i gomiti.",
		"Nessuno ti avverte che le vesti vanno domate come gli stivali. Quelle buone prendono la forma del tuo modo di inginocchiarti.",
	},
	["cls.priest.muse.w30.robe.005"] = {
		"Queste maniche sono finite nella minestra più spesso di qualsiasi cucchiaio.",
		"Le maniche larghe fanno tanto devoto, finché non vanno a pescare nello stufato.",
		"Le mie maniche hanno assaggiato la cucina di ogni locanda. Riferiscono che è soprattutto sale.",
	},
	["cls.priest.muse.w30.robe.006"] = {
		"riannoda il cordone in vita e tira il nodo due volte: lo stesso nodo, gli stessi due strattoni di sempre.",
		"scioglie il cordone, liscia la veste con tutte e due le mani e lo riannoda un dito più stretto.",
		"allenta un poco il cordone in vita, si appoggia all'indietro e per un po' lascia che la veste ricada morbida.",
	},
	["cls.priest.muse.w30.robe.007"] = {
		"La stoffa non fa rumore. Tra gente vestita di ferro sono {g:quello|quella} che nessuno sente arrivare, e a quel piccolo silenzio ormai voglio bene.",
		"Le armature sferragliano e scricchiolano. Una veste fruscia solo contro se stessa, e certi giorni quel fruscio è l'unica compagnia che cerco.",
	},
	["cls.priest.muse.w30.robe.008"] = {
		"Con la stoffa addosso, ogni colpo arriva dritto all'osso. Chi porta l'armatura si ritrova un'ammaccatura nel metallo; io me la ritrovo addosso.",
		"Ogni urto preso in veste finisce sulle ossa. Ormai so riconoscere al tatto quali passeranno in fretta.",
	},
	["cls.priest.muse.w30.robe.009"] = {
		"Chi veste di stoffa impara a cadere bene: prima la spalla, mento al petto, e in piedi prima che qualcuno debba voltarsi.",
		"Nessuna armatura ha mai insegnato ad atterrare. Io ormai cado e rotolo come un saltimbanco alla fiera. Nessuno applaude.",
	},
	["cls.priest.muse.w30.robe.010"] = {
		"strofina col pollice bagnato una macchia ostinata sul davanti della veste, si arrende e decide che ormai fa parte del disegno.",
		"strizza un lembo della veste dopo un lavaggio frettoloso e lo solleva, chiedendosi se il grigio possa passare per bianco.",
	},
	["cls.priest.muse.w30.robe.011"] = {
		"I sarti adorano i sacerdoti: un solo abito, consumato fino alla trama, e poi di nuovo lo stesso identico taglio.",
		"Dicono i sarti che non hanno clienti più affezionati: una veste sola, portata finché si sfilaccia, e poi daccapo uguale.",
	},
	["cls.priest.muse.w30.robe.012"] = {
		"Gli accoliti discutono del colore di una veste come fosse dottrina. Il chiaro mostra il lavoro, lo scuro lo nasconde. Ciascuno dà all'altro del vanitoso.",
		"Con una veste chiara, ogni macchia racconta la giornata; con una scura, si risparmiano a tutti i dettagli. Le ho portate entrambe, e nessuna delle due mi ha migliorato.",
	},
	["cls.priest.muse.w30.robe.013"] = {
		"Chi ha tagliato questa veste ha dimenticato che i sacerdoti si portano dietro roba. Una tasca. Una.",
		"Se mai disegnerò una veste, avrà undici tasche e nemmeno un briciolo di dignità.",
		"Una tasca per il libro, una per il pane, e il resto finisce nella manica come i trucchi di un prestigiatore.",
	},
	["cls.priest.muse.w30.robe.014"] = {
		"ripiega il fondo della veste sotto le ginocchia prima di inginocchiarsi: un piccolo cuscino che viene dalla lunga pratica.",
		"si infila una piega di stoffa sotto le ginocchia e ci si posa sopra con cautela, come su una panca che ha già tradito una volta.",
	},
	["cls.priest.muse.w30.robe.015"] = {
		"Della schiena non parla nessuno. Dopo una giornata di schiena curva su brande e giacigli, la chiudo a forma di punto interrogativo.",
		"Inginocchiarsi va bene. È stare chini che mi rovina: lunghe ore con la schiena curva su qualcuno, e poi la lenta risalita fino a stare dritti.",
	},
	["cls.priest.muse.w30.robe.016"] = {
		"Tra vesti lunghe e scale ripide non corre buon sangue: è un'inimicizia antica. Sollevo il davanti come chi scavalca una pozzanghera, e spero che non guardi nessuno di importante.",
		"Ogni scalinata è una piccola prova di eleganza per chi porta la veste fino alle caviglie. In pubblico l'ho fallita.",
	},
	["cls.priest.muse.w30.robe.017"] = {
		"si porta distrattamente una manica al viso: sa di fumo di candela e d'incenso vecchio, come prima o poi ogni veste.",
		"si spazzola una manica, e dalla trama sale un vago odore di cera e di fumo, ostinato come un'abitudine.",
	},
	["cls.priest.muse.w30.robe.018"] = {
		"Questa veste ha tre toppe, ormai, e nessuna dello stesso colore. Più che un abito sembra un registro.",
		"Potrei comprarne una nuova. Ma questa sa dove ho piegato le ginocchia, e le toppe danno fastidio solo ai sarti.",
	},
	["cls.priest.muse.w30.robe.019"] = {
		"Mettiti una veste e la gente smette di imprecare quando passi. Poi ricomincia, più forte, appena hai girato l'angolo.",
		"Una veste cambia il modo in cui la gente parla intorno a te. Quasi tutti abbassano la voce. Qualcuno si appassiona di colpo ai propri stivali.",
	},
	["cls.priest.muse.w30.robe.020"] = {
		"Ho le mani morbide dove quelle di un soldato sono dure, e dure in un punto solo: il fianco del dito con cui volto le pagine.",
		"Niente calli da impugnatura. Solo un piccolo rilievo su due polpastrelli, a forza di girare pagine e spegnere stoppini.",
	},
	["cls.priest.muse.w30.robe.021"] = {
		"controlla la suola di una scarpa di stoffa, sottile come carta sotto la pianta, e se la rimette lo stesso.",
		"scuote via un sassolino da una scarpa sottile, lo osserva come se l'avesse fatto apposta, e la rinfila.",
	},
	["cls.priest.muse.w30.robe.022"] = {
		"Tra me e il mondo c'è uno strato di stoffa e quello che riesco a chiedere. Quasi sempre basta. Gli altri giorni non li dimentico.",
		"So benissimo quanto è sottile la mia veste. Ho smesso di fingere il contrario, e al posto della paura mi è venuta la prudenza.",
	},
	["cls.priest.muse.w30.robe.023"] = {
		"Con una parola so rendere più saldo il corpo di chiunque, e intanto sbatto lo stinco contro ogni letto che incontro.",
		"Una parola di tempra per ogni viandante che la chiede. Per i miei stinchi contro i mobili, invece, non funziona niente.",
	},
	["cls.priest.muse.w30.robe.024"] = {
		"Datemi uno sgabello e una tazza, e fino al fondo della tazza da me non uscirà una parola.",
		"Sedersi. Bere. Non rivolgermi la parola. Non è scortesia: è tutto il metodo.",
		"Prima l'acqua, poi le parole. In quest'ordine, o niente.",
	},
	["cls.priest.muse.w30.robe.025"] = {
		"L'acqua ha un sapore diverso ovunque: di pietra, di ferro, dell'otre che l'ha portata. Per necessità, ho finito per intendermene.",
		"C'è chi colleziona vini. Io colleziono il sapore dell'acqua di ogni pompa e di ogni sorgente accanto a cui ho sostato per riprendermi.",
	},
	["cls.priest.muse.w30.robe.026"] = {
		"intinge un tozzo di pane duro in una tazza d'acqua finché non si arrende, poi lo mangia con grave attenzione.",
		"spezza in due un panino raffermo, offre la metà più grande a nessuno in particolare e mangia piano entrambe le metà.",
	},
	["cls.priest.muse.w30.robe.027"] = {
		"Unghie corte, mani pulite, maniche che si tirano su in un attimo. Metà del mestiere è solo essere pronti a toccare qualcuno.",
		"Tengo le unghie corte come un fabbro tiene la forgia sotto la cenere: per abitudine, e perché il momento arriva sempre.",
		"Unghie spuntate e maniche appuntate sono l'unica preparazione che nessuno vede. Contano più di quasi tutto quello che si vede.",
	},
	["cls.priest.muse.w30.robe.028"] = {
		"si tira su il cappuccio per un momento, non per ripararsi da qualcosa: solo per farsi una stanzetta in cui pensare.",
		"abbassa il cappuccio sulla fronte finché non restano da guardare soltanto il grembo e due mani intrecciate.",
	},
	["cls.priest.muse.w30.robe.029"] = {
		"Gli accoliti raccontano che nei templi le vesti passano di mano, e un novizio può portare le maniche di qualcuno sepolto da tempo. Nessuno lo trova strano. A me consola.",
		"Nei templi, si dice, la buona stoffa non si butta mai. Passa da un paio di spalle all'altro, e le storie se ne vanno insieme a lei.",
	},
	["cls.priest.muse.w30.robe.030"] = {
		"Inginocchiarsi è facile. È rialzarsi dopo che richiede vera devozione.",
		"Le mie ginocchia hanno idee tutte loro sulla preghiera. Non coincidono con le mie.",
		"Ogni volta che mi inginocchio, le ginocchia presentano un piccolo reclamo. Ogni volta lo respingo.",
	},
	["cls.priest.muse.w30.robe.031"] = {
		"infila le mani nelle maniche opposte e aspetta che le dita si ricordino a cosa servono.",
		"massaggia una nocca dopo l'altra tra pollice e indice, per far tornare un po' di sensibilità nelle mani gelide.",
	},
	["cls.priest.muse.w30.robe.032"] = {
		"Una lunga fatica mi riduce la voce a un raschio. Nessuno conta la gola tra gli attrezzi di un sacerdote, finché non cede.",
		"Ho imparato a dire le parole basse e regolari. Gridarle non le rende più forti: mi lascia solo con la voce rotta all'ora di cena.",
	},
	["cls.priest.muse.w30.robe.033"] = {
		"Stranamente, le prime a stancarsi sono le braccia. Tenere a lungo le mani tese verso qualcuno è più faticoso di quanto sembri.",
		"Chi crede che pregare su qualcuno sia riposante non ha mai tenuto le braccia tese per tutta una lunga cura. Le spalle tengono il conto.",
	},
	["cls.priest.muse.w30.robe.034"] = {
		"si siede a gambe incrociate e lascia che la veste si allarghi tutto intorno come un sacco di farina rovesciato.",
		"si siede con un piccolo grugnito e raccoglie in grembo le pieghe della veste, perché niente strisci nella polvere.",
	},
	["cls.priest.muse.w30.robe.035"] = {
		"Abito, coperta, asciugamano, fascia per un braccio e cuscino: ecco cos'è una veste. I sarti fanno pagare solo il primo.",
		"Questa veste l'ho usata per tutto tranne che per il suo scopo: portare legna, asciugare una tazza, imbottire una spalla dolorante.",
	},
	["cls.priest.muse.w30.robe.036"] = {
		"La mia veste sa ancora del magazzino dell'addestratore. Continuo a lisciarla, come se qualcuno potesse riprendersela.",
		"Stoffa nuova, ginocchia ancora intatte. Nessuna delle due è stata messa alla prova, e le sento entrambe in attesa.",
	},
	["cls.priest.muse.w30.robe.037"] = {
		"Ho consumato più vesti di quante ne sappia contare. Solo il modo di annodare il cordone è rimasto lo stesso, attraverso tutte.",
		"Di vesti ne passano tante. Le ginocchia sotto sono rimaste, e se le ricordano tutte.",
	},
	["cls.priest.muse.w30.robe.038"] = {
		"Essere facile da ferire mi ha reso difficile da scoraggiare. Non l'avevo messo in conto.",
		"La fragilità è una maestra maleducata con la memoria lunga. Imparo da lei meglio di quanto credessi.",
	},
	["cls.priest.muse.w30.robe.039"] = {
		"scopre che manca un alamaro al collo della veste, lo cerca in ogni piega e alla fine si accontenta di un nodo di filo.",
		"stacca coi denti un pezzo di filo e rilega un alamaro allentato, aggrottando la fronte sul nodo finché non obbedisce.",
	},
	["cls.priest.muse.w30.robe.040"] = {
		"Possiedo filo di un solo colore. Ogni veste che aggiusto finisce ricamata di quello, che le stia bene o no.",
		"I miei rammendi non sono invisibili. Ci ho fatto pace: chi guarda da vicino può leggere ogni punto in cui la stoffa si è impigliata.",
	},
	["cls.priest.muse.w30.robe.041"] = {
		"Gli addestratori dicono che a un sacerdote servono gambe forti più che braccia forti: in piedi, in ginocchio, di nuovo in piedi. I miei polpacci danno loro ragione.",
		"Questo mestiere è soprattutto stare in piedi. Accanto ai letti, in fondo, mentre gli altri siedono. Nessuno lo conta come lavoro.",
	},
	["cls.priest.muse.w30.robe.042"] = {
		"Ecco. Rattoppata un'altra volta. Io e te sopravvivremo a parecchie armature.",
		"Tieni duro ancora un po'. Non posso permettermi di ricomprarti.",
	},
	["cls.priest.muse.w30.robe.043"] = {
		"Prima di ogni vero lavoro mi lavo viso e mani, che ne abbiano bisogno o no. Non è tanto pulizia: è una porta che mi chiudo alle spalle.",
		"Uno spruzzo d'acqua sul viso, una passata alle mani, e divento qualcuno di poco diverso: chi ha il permesso di toccare gli sconosciuti.",
	},
	["cls.priest.muse.w30.robe.044"] = {
		"Qualcosa di caldo in una scodella mi rimette in sesto più di un'ora di silenzio. Non lo ammetterei mai davanti a un maestro.",
		"Pane, brodo e una panca. Le preghiere dopo: quelle si conservano, il brodo no.",
	},
	["cls.priest.muse.w30.robe.045"] = {
		"si inarca contro i palmi premuti in fondo alla schiena, finché una giuntura non cede con uno schiocco secco e la schiena acconsente a raddrizzarsi.",
		"ruota una spalla, poi l'altra, ascoltando giunture rimaste troppo a lungo chine sugli altri.",
	},
	["cls.priest.muse.w30.robe.046"] = {
		"Le vesti nuove perdono colore al primo lavaggio, dicono i tintori, e poi si assestano. Anche le persone, sospetto.",
		"Ogni veste sbiadisce prima sulle spalle e sulle ginocchia. Da dove se n'è andato il colore capisci cosa fa un sacerdote tutto il giorno.",
	},
	["cls.priest.muse.w30.robe.047"] = {
		"Scarpe di stoffa. Chi le ha scelte per i sacerdoti non ci ha mai camminato un giorno.",
		"Scarpe morbide, strade dure. Qualcuno ha trovato l'accoppiata giusta, e di certo non era uno che cammina.",
		"Queste scarpe hanno la suola di un mendicante e il prezzo degli stivali di un nobile.",
	},
	["cls.priest.muse.w30.robe.048"] = {
		"raddrizza la schiena dentro la veste finché la stoffa non cade a piombo dalle spalle, e mantiene la posizione come una piccola disciplina.",
		"si tira su, raddrizza le spalle e lascia che la veste ritrovi le sue linee, come se il portamento fosse una preghiera a sé.",
	},
	["cls.priest.muse.w30.robe.049"] = {
		"Mani fredde sono un pessimo biglietto da visita. Lo dico prima di toccare chiunque, e chissà come l'avvertimento ispira più fiducia.",
		"Avviso sempre che avrò le mani fredde prima di posarle su un male. Una piccola sincerità all'inizio rende più credibili le grandi.",
	},
	["cls.priest.muse.w30.robe.050"] = {
		"Chi veste di stoffa sviluppa un fiuto per gli spigoli: angoli di tavoli, travi basse, tutto ciò che morde. Contro i mobili, nessuno in veste ha mai vinto.",
		"Con addosso niente di più duro del lino, ho sviluppato un sesto senso per ciò che è appuntito in una stanza. È il dono meno sacro che abbia.",
	},
	["cls.priest.muse.w30.robe.051"] = {
		"esamina i gomiti della veste, dove la stoffa si è fatta sottile come una garza a forza di appoggiarsi ai tavoli, e sospira.",
		"infila un dito in un punto consumato del gomito e lo guarda spuntare dall'altra parte con lieve stupore.",
	},
	["cls.priest.muse.w30.robe.052"] = {
		"stacca un riccio di bardana dalla trama della veste, poi un altro, e continua con pazienza, come se quel piccolo lavoro fosse già un riposo.",
		"strappa i fili sciolti da una manica e li lascia cadere, ognuno considerato prima di andarsene.",
	},
	["cls.priest.muse.w30.robe.053"] = {
		"Nessuno riconosce la tempra a chi veste di stoffa. Eppure c'è: quella testarda di una canna.",
		"Il ferro tiene intero un soldato. Quello che tiene intero un sacerdote si vede meno e, certi giorni, è più ostinato.",
	},
	["cls.priest.muse.w30.robe.054"] = {
		"Tutto quello che indosso e porto viene a poco prezzo dal banco di un mercante. E tutto mi riempie di uno strano orgoglio.",
		"Veste semplice, scarpe semplici, un libro col nome di qualcun altro grattato via dalla copertina. È un inizio, e mi sta bene.",
	},
	["cls.priest.muse.w30.suture.001"] = {
		"Prima si legge la ferita: i bordi, il colore, l'odore, come tiene il braccio chi la porta. La preghiera arriva quarta.",
		"Guardare, toccare, chiedere, e solo dopo pregare. Nell'ordine inverso si spreca il tempo di tutti.",
	},
	["cls.priest.muse.w30.suture.002"] = {
		"preme due dita lungo un avambraccio immaginario, cercando il punto dove starebbe una frattura, poi lascia ricadere la mano: prova finita.",
		"fa scorrere il pollice sulle ossa piccole del proprio polso e le conta sotto la pelle, come si insegna ai novizi.",
	},
	["cls.priest.muse.w30.suture.003"] = {
		"Una zoppia mi dice più della persona che la porta. Anca, ginocchio, caviglia o orgoglio: ognuno cammina a modo suo.",
		"Prima di chiedere dove fa male guardo come camminano. Il piede risponde sempre per primo.",
	},
	["cls.priest.muse.w30.suture.004"] = {
		"Le febbri hanno una loro grammatica. Quella secca sale, quella umida affonda, e quella che va e viene puntuale è quella da temere.",
		"Non tutte le febbri parlano la stessa lingua. Alcune delirano, altre borbottano, e certe raffreddano soltanto le mani.",
	},
	["cls.priest.muse.w30.suture.005"] = {
		"Prima il sangue, poi il petto, poi le ossa. Le lamentele in fondo. Sempre.",
		"Fermare quello che scorre, poi quello che è rotto, poi quello di cui si lamentano. In quest'ordine, sempre.",
	},
	["cls.priest.muse.w30.suture.006"] = {
		"Ci sono cose che la preghiera non sfiora: una gamba saldata storta tanto tempo fa, una mano guarita ad artiglio. Il sacro ripara il danno fresco. Quello vecchio ha già deciso cosa vuole essere.",
		"Una ferita fresca la chiudo. Una vecchia cicatrice è una cosa compiuta, e da me non prende ordini.",
	},
	["cls.priest.muse.w30.suture.007"] = {
		"srotola una striscia di lino, la controlla in cerca di macchie e la riarrotola, più stretta di prima.",
		"conta le bende nello zaino, ne trova una in meno del previsto e guarda lo zaino storto, come se le avesse mentito.",
	},
	["cls.priest.muse.w30.suture.008"] = {
		"Per un taglio piccolo, prima le bende e poi le preghiere. Il sacro è per quello che il lino non tiene.",
		"Una striscia di lino e un nodo ben stretto costano solo tempo. Le preghiere le tengo per quello che un nodo non regge.",
	},
	["cls.priest.muse.w30.suture.009"] = {
		"Bende di lana. Chi mette bende di lana nello zaino? Lasciano peli dappertutto.",
		"Lino. Sempre lino. La lana lascia pelucchi nella ferita e rancore nel ferito.",
	},
	["cls.priest.muse.w30.suture.010"] = {
		"Le erbe sono più lente della preghiera, e costano meno. Sulle strade lunghe vince quel che costa meno.",
		"Un impiastro lavora mentre io riposo; una preghiera lavora mentre io mi svuoto. Preferisco che sia l'impiastro ad aspettare.",
	},
	["cls.priest.muse.w30.suture.011"] = {
		"sbriciola qualche foglia secca tra i palmi e l'annusa, per capire se è ancora buona a qualcosa.",
		"fruga in un sacchetto di erbe secche, butta via quelle diventate scure e lega il resto con cura.",
	},
	["cls.priest.muse.w30.suture.012"] = {
		"I maestri insegnano le parole. Non insegnano dove mettere il ginocchio perché il ferito non ti prenda a calci mentre le dici.",
		"Metà del mestiere è tenere fermo qualcuno. Per quella parte non c'è preghiera.",
	},
	["cls.priest.muse.w30.suture.013"] = {
		"Una spalla lussata torna a posto con uno strattone e una torsione, senza bisogno di parole sante. Parte del mestiere è sapere come scattano i corpi.",
		"Non tutto vuole una preghiera. Un pollice slogato vuole una tirata decisa e un attimo di sangue freddo.",
	},
	["cls.priest.muse.w30.suture.014"] = {
		"Il veleno non lo so togliere. Posso solo richiudere quello che apre, e sperare che si stanchi per primo.",
		"Il veleno sta fuori dai miei doni. Un druido lo estrae; io gli tengo dietro a riparare, come chi spazza dietro una sfilata.",
	},
	["cls.priest.muse.w30.suture.015"] = {
		"Una malattia nel corpo è un lavoro diverso da una ferita. Non la chiudi: la convinci a uscire, e lei discute fino all'ultimo.",
		"Togliere un morbo è come sfilare una scheggia che continua a mettere nuove punte.",
	},
	["cls.priest.muse.w30.suture.016"] = {
		"tiene una mano piatta sopra il proprio ginocchio, a palmo in giù, come a sentire un calore che non c'è: vecchia abitudine di chi cerca i gonfiori.",
		"appoggia il dorso della mano su una fronte immaginaria, come a sentire la febbre, e si sorprende a farlo.",
	},
	["cls.priest.muse.w30.suture.017"] = {
		"I tagli superficiali sanguinano tanto e contano poco. Quelli profondi sono educati. Ho imparato a diffidare dell'educazione.",
		"Tanto rosso acceso fa paura. Scuro e lento: è lì che corro.",
	},
	["cls.priest.muse.w30.suture.018"] = {
		"Riparare nell'ordine giusto conta più che riparare in fretta. Chiudi la pelle sopra un osso storto e hai costruito un muro su fondamenta marce.",
		"Prima si rimette a posto, poi si chiude. Se chiudi prima, dovrai riaprire per rimettere a posto, e non te lo perdoneranno mai.",
	},
	["cls.priest.muse.w30.suture.019"] = {
		"C'è un dolore sordo nelle giunture che nessuna mia parola raggiunge. Lo portano i vecchi soldati. Il sacro non ci può niente.",
		"L'usura non è una ferita. Non so riparare gli anni, solo i giorni.",
	},
	["cls.priest.muse.w30.suture.020"] = {
		"ordina per grandezza una manciata di aghi su un ritaglio di stoffa, e mette in disparte i più sottili.",
		"infila un ago ricurvo con un filo di seta e ne prova il nodo, anche se non c'è niente da cucire.",
	},
	["cls.priest.muse.w30.suture.021"] = {
		"I punti hanno ancora il loro posto. La preghiera chiude in un attimo; il filo tiene chiuso mentre corro dal prossimo.",
		"Quando il potere scarseggia, il filo abbonda. Ho chiuso più tagli con la seta di quanto si creda.",
	},
	["cls.priest.muse.w30.suture.022"] = {
		"Le ustioni sono le più crudeli da curare. La pelle dimentica la forma che aveva, e devo ricordargliela un dito dopo l'altro.",
		"Un'ustione guarisce dai bordi verso il centro, quando guarisce. Anch'io comincio dai bordi e vado verso il peggio.",
	},
	["cls.priest.muse.w30.suture.023"] = {
		"Il congelamento sembra tranquillo. È così che inganna. Il colore mente; il freddo dice la verità.",
		"Una mano congelata si cura piano o non si cura. Se hai fretta, pagano le dita.",
	},
	["cls.priest.muse.w30.suture.024"] = {
		"Gli occhi sono il peggio. Ti ricucio una coscia fino all'osso, ma per favore, nessuno mi porti un occhio.",
		"Tutto tranne gli occhi. Tutto il resto lo faccio senza battere ciglio.",
	},
	["cls.priest.muse.w30.suture.025"] = {
		"I morsi sono lavoro sporco. Quello che la bestia ha mangiato per ultimo finisce dentro la ferita.",
		"Un morso si pulisce prima di chiuderlo, sempre. Chiudi la sporcizia dentro un corpo e quella marcisce al chiuso.",
	},
	["cls.priest.muse.w30.suture.026"] = {
		"Il corpo vuole guarire. Io per lo più lo convinco a sbrigarsi.",
		"La carne sa già come rimarginarsi. La preghiera si limita a farle fretta.",
	},
	["cls.priest.muse.w30.suture.027"] = {
		"misura una spanna sul proprio avambraccio con pollice e indice: la lunghezza giusta per una stecca.",
		"prova contro lo stinco un pezzo di legno corto e dritto, lo giudica buono come stecca e lo mette via.",
	},
	["cls.priest.muse.w30.suture.028"] = {
		"Stecca e preghiera insieme fanno meglio di ciascuna da sola. Il sacro salda; il legno impedisce allo sciocco di camminarci sopra.",
		"Saldo l'osso e poi lo lego comunque a una tavoletta. Un osso saldato è un osso nuovo, e un osso nuovo non ha giudizio.",
	},
	["cls.priest.muse.w30.suture.029"] = {
		"I bambini guariscono in fretta e si lamentano forte. I vecchi guariscono piano e non dicono niente. Mi fido di più dei bambini.",
		"I giovani si saldano come legno verde. I vecchi come legno secco, quando si saldano, e preferirebbero che non stessi lì a preoccuparmi.",
	},
	["cls.priest.muse.w30.suture.030"] = {
		"Ogni popolo guarisce col suo passo. I troll quasi non mi aspettano; altri vanno convinti un dito alla volta.",
		"Curi abbastanza popoli diversi e impari dove ciascuno tiene le ossa. La preghiera è la stessa; le mani si adattano.",
	},
	["cls.priest.muse.w30.suture.031"] = {
		"ripete senza voce l'ordine del lavoro, alzando un dito a ogni passaggio, come uno scolaro prima di un esame.",
		"conta sulle dita: sangue, ossa, ustioni, il resto. Poi ricomincia, come se l'elenco potesse cambiare.",
	},
	["cls.priest.muse.w30.suture.032"] = {
		"Quello che il sacro non sa fare: far ricrescere un dito perso, cancellare una cicatrice, restituire un occhio. Lo dico subito. Risparmia una conversazione peggiore dopo.",
		"Nessuna preghiera che conosco fa ricrescere ciò che è stato tagliato via. Ho imparato a dirlo prima che lo chiedano, non dopo.",
	},
	["cls.priest.muse.w30.suture.033"] = {
		"Le cicatrici vengono quando chi cura è lento. Io non lo sono. Quindi niente cicatrici, mi spiace.",
		"Mi chiedono di lasciare una cicatrice, per avere qualcosa da raccontare. Chiudo tutto pulito e consiglio di inventare.",
	},
	["cls.priest.muse.w30.suture.034"] = {
		"Conta le domande. Chi è messo male ne fa una, sempre la stessa. Chi se la caverà ne fa venti.",
		"Un ferito che chiede della borsa vivrà. Uno che chiede della madre, mi sbrigo.",
	},
	["cls.priest.muse.w30.suture.035"] = {
		"Tengo in testa un piccolo listino: quanto vale ogni preghiera. Un graffio, uno squarcio, un osso. Sprecare una parola grande per un graffio è come pagare il pane in oro.",
		"Parole piccole per piccoli mali. Le preghiere grandi costano troppo per sprecarle su un ginocchio sbucciato.",
	},
	["cls.priest.muse.w30.suture.036"] = {
		"sfoglia un libretto di rimedi fino a una pagina con l'angolo macchiato e la legge due volte, le labbra strette.",
		"ricopia a memoria un rimedio in fondo a un libretto, poi cancella un ingrediente e ne scrive un altro sopra.",
	},
	["cls.priest.muse.w30.suture.037"] = {
		"Mi hanno insegnato a toccare la ferita per ultima. Prima si tocca la persona: una mano sulla spalla, perché il corpo sappia che chi lavora è amico.",
		"I maestri dicono che la mano sulla spalla fa parte della cura. Credevo fosse buona educazione. Non lo è.",
	},
	["cls.priest.muse.w30.suture.038"] = {
		"Curare è lavoro da falegname, su un legno più tenero. Misuri, incastri, fissi.",
		"Certi giorni questo mestiere è falegnameria. Il sacro fa solo da colla.",
	},
	["cls.priest.muse.w30.suture.039"] = {
		"Qualcuno mi ricordi perché non ho fatto {g:il sarto|la sarta}. Stesso ago, clienti più tranquilli.",
		"I sarti cuciono stoffa che non sussulta. Li invidio più di quanto ammetta.",
	},
	["cls.priest.muse.w30.suture.040"] = {
		"Una ferita pulita è un regalo. Gran parte del mio lavoro è rendere pulite quelle sporche, prima ancora di cominciare a pregare.",
		"Prima l'acqua. La preghiera chiude quello che trova, e preferisco che non trovi ghiaia.",
	},
	["cls.priest.muse.w30.suture.041"] = {
		"sciacqua un panno, lo strizza e lo stende ad asciugare sul bordo dello zaino.",
		"stende un panno pulito e ci allinea sopra qualche piccolo attrezzo, ordinato come il tavolo di un cerusico, poi rimette via tutto.",
	},
	["cls.priest.muse.w30.suture.042"] = {
		"Guarire troppo in fretta è un danno anche quello. La carne saldata di corsa resta rigida. Le cure migliori durano un attimo più del necessario.",
		"Una cura frettolosa lascia un dolore che tira. Quando mi danno tempo, me lo prendo.",
	},
	["cls.priest.muse.w30.suture.043"] = {
		"La cosa più difficile da leggere è qualcuno che ha deciso di non guarire. La ferita si chiude; la persona no.",
		"Posso chiudere il taglio. Non posso far venire a nessuno la voglia di rialzarsi.",
	},
	["cls.priest.muse.w30.suture.044"] = {
		"Dico le parole della cura per intero, sillaba per sillaba, come me le hanno insegnate. Le versioni rapide dei sacerdoti esperti mi sembrano un imbroglio.",
		"Sono alle prime armi: controllo ogni ferita due volte e la preghiera tre. Ci vuole tempo, ma finora non si è riaperto niente.",
	},
	["cls.priest.muse.w30.suture.045"] = {
		"Anni di questo lavoro, e le mani trovano la frattura prima degli occhi. Non so quando sia successo. Me ne accorgo solo quando insegno e non so spiegarlo.",
		"Dopo tanti anni so riconoscere una frattura dal rumore che ha fatto, se qualcuno me lo descrive bene.",
	},
	["cls.priest.muse.w30.suture.046"] = {
		"Crampi, vesciche, una caviglia storta: il mestiere umile. Nessuno scrive canzoni sul sacerdote che ha curato una vescica, e ogni soldato dovrebbe.",
		"Le vesciche non sono indegne di nessuno. Un piede pieno di vesciche perde più battaglie di una lama.",
	},
	["cls.priest.muse.w30.suture.047"] = {
		"Un laccio emostatico è una decisione. Lo stringi e hai scelto la vita al posto dell'arto, almeno per un po'. Io lo stringo in fretta e ci penso dopo.",
		"Sopra la ferita, stretto, e tieni il conto del tempo. La preghiera può venire dopo il nodo.",
	},
	["cls.priest.muse.w30.suture.048"] = {
		"Quasi tutto quello che faccio con una ferita lo farebbe un buon infermiere da campo, senza una sola preghiera. La preghiera serve quando il tempo è più corto dell'abilità.",
		"L'abilità compra tempo; il sacro compra il resto. Cerco di spendere prima l'abilità.",
	},
	["cls.priest.muse.w30.suture.049"] = {
		"si esercita con un nodo su una striscia di stoffa: lo fa, lo scioglie, lo rifà con una mano sola.",
		"si avvolge una benda attorno all'avambraccio, ne giudica la tensione con occhio critico e la svolge.",
	},
	["cls.priest.muse.w30.suture.050"] = {
		"annusa un vasetto di unguento, arriccia il naso e decide che per un'altra settimana andrà bene.",
		"raschia con un'unghia l'ultimo velo di unguento dal fondo di un vasetto, senza volerne sprecare nulla.",
	},
	["cls.priest.muse.w30.suture.051"] = {
		"riavvolge una benda allentata in un rotolo stretto contro la coscia, con un gesto rapido e distratto, come chi lavora a maglia chiacchierando.",
		"controlla che le bende stiano in cima allo zaino, dove una mano le trova senza guardare.",
	},
	["cls.priest.muse.w30.suture.052"] = {
		"studia a lungo il proprio palmo, poi segue con un dito la strada che farebbe un taglio: dove si aprirebbe, dove si chiuderebbe.",
		"piega piano un dito all'indietro e osserva la giuntura, come se la nocca avesse una lezione da dare.",
	},
	["cls.priest.muse.w30.suture.053"] = {
		"borbotta in ordine i nomi delle ossa, dal cranio in giù, e s'inceppa più o meno all'altezza del polso.",
		"recita sottovoce le ossa piccole del piede e perde il conto sempre alla stessa.",
	},
	["cls.priest.muse.w30.toll.001"] = {
		"Dopo una lunga serie di cure i pensieri mi escono nell'ordine sbagliato, come monete cadute da una borsa.",
		"Troppe cure, e le prime ad andarsene sono le parole. Voglio dire 'acqua' e mi esce 'benda'.",
	},
	["cls.priest.muse.w30.toll.002"] = {
		"fissa il vuoto a lungo: lo sguardo bianco e paziente di chi aspetta che una riserva svuotata torni pian piano a riempirsi.",
		"resta in un silenzio che con la preghiera non ha niente a che fare: lascia soltanto che il potere speso torni goccia a goccia.",
	},
	["cls.priest.muse.w30.toll.003"] = {
		"Il potere torna come torna la sensibilità a un piede addormentato: piano, poi tutto insieme, e in mezzo è sgradevole.",
		"Riempirsi non è mai una cosa liscia. Un filo, una pausa, un altro filo. Ho imparato a non stare a guardare.",
	},
	["cls.priest.muse.w30.toll.004"] = {
		"Acqua. Acqua semplice. Non birra, non tè, e no, niente pozioni. Acqua.",
		"Tutti vogliono offrire da bere a chi cura. Chi cura vuole acqua, silenzio, e nessuna domanda.",
	},
	["cls.priest.muse.w30.toll.005"] = {
		"Il silenzio mi riempie più in fretta dell'acqua. In una locanda rumorosa, dopo un'ora di sedia, mi ritrovo ancora a metà.",
		"Il rumore svuota quello che il riposo cerca di riempire. Ho lasciato certi banchetti solo per sentire un po' di niente.",
	},
	["cls.priest.muse.w30.toll.006"] = {
		"La stanchezza delle gambe è onesta. Quella della volontà è subdola: si presenta come una serie di decisioni ragionevoli.",
		"Le gambe stanche lo dicono. La volontà stanca mente, e si fa chiamare prudenza.",
	},
	["cls.priest.muse.w30.toll.007"] = {
		"Quelli che non ho salvato non tornano come volti. Tornano come attimi che ripasso: la parola arrivata mezzo tempo troppo tardi.",
		"In questo mestiere il fallimento è di rado teatrale. È una mano che arriva un attimo dopo che serviva.",
	},
	["cls.priest.muse.w30.toll.008"] = {
		"Curare chi mi ha insultato un'ora prima è un esercizio: tenere fermo il viso. La ferita non sa cosa ha detto.",
		"I pazienti più villani spesso guariscono più in fretta. Ho deciso che è per dispetto.",
	},
	["cls.priest.muse.w30.toll.009"] = {
		"Alcuni mi ringraziano come se gli avessi restituito la vita. Altri se ne vanno senza una parola. Entrambi pagano con monete che non so spendere.",
		"La gratitudine è bella e inutile. L'ingratitudine è sgradevole, e inutile anche lei. La cura c'è stata comunque.",
	},
	["cls.priest.muse.w30.toll.010"] = {
		"No, non voglio ricompense. Sì, il panino lo prendo.",
		"Soldi per una cura non ne prendo. Il pane sì. Il pane lo prendo.",
	},
	["cls.priest.muse.w30.toll.011"] = {
		"Dopo i giorni più duri non riesco a pregare affatto, non per dubbio ma per puro vuoto. Le parole ci sono; manca la voce per portarle.",
		"Vuoto non vuol dire senza fede. Certi giorni sono soltanto a secco.",
	},
	["cls.priest.muse.w30.toll.012"] = {
		"ruota una spalla dopo l'altra, adagio, come se gli incantesimi spesi si fossero depositati lì come sabbia in un sacco.",
		"preme i palmi contro gli occhi chiusi e li tiene lì: il gesto di chi ha speso più del prudente.",
	},
	["cls.priest.muse.w30.toll.013"] = {
		"La giornata di chi cura finisce due volte: quando il lavoro si ferma, e poi più tardi, quando anche le mani ci credono.",
		"Il lavoro smette prima della stanchezza. Ho imparato ad aspettare la seconda fine.",
	},
	["cls.priest.muse.w30.toll.014"] = {
		"La stanchezza mi rende gentile in un modo piatto, attento, come una tazza riempita fino al segno e non oltre.",
		"Sfinimento o no, l'educazione resta: è quel che rimane quando il calore è già andato a dormire.",
	},
	["cls.priest.muse.w30.toll.015"] = {
		"Cinque minuti. Datemi cinque minuti in cui nessuno abbia bisogno di niente.",
		"Solo un po' di tempo in cui nessuno sanguina, tossisce o chiede. Non voglio altro.",
	},
	["cls.priest.muse.w30.toll.016"] = {
		"Certe ferite il sacro non le chiude e basta, e nessuno ti spiega perché. Non quelle dove ho sbagliato io: quelle dove ha mancato lui.",
		"Ci sono ferite che si prendono tutte le parole che ho e restano aperte. Ho smesso di chiedermi cosa ho sbagliato. A volte, niente.",
	},
	["cls.priest.muse.w30.toll.017"] = {
		"Tengo il conto di quelli che sono guariti senza di me. È lungo. Mi tiene coi piedi per terra.",
		"Molti guariscono da soli, con un po' di pane e di riposo. Ricordarlo mi impedisce di sentirmi indispensabile.",
	},
	["cls.priest.muse.w30.toll.018"] = {
		"riempie una tazza, se ne dimentica, e se ne ricorda solo quando la stanchezza insiste.",
		"si mette una borraccia a portata di mano, come fa sempre chi cura, e poi per un bel po' non la tocca: resta lì, e basta.",
	},
	["cls.priest.muse.w30.toll.019"] = {
		"C'è un punto oltre il quale non arriva più potere, per quanto lo chieda. Toccarlo è come cercare col piede un gradino che non c'è.",
		"L'ultimo filo di potere è il più difficile da raggiungere e il primo a sparire. Ho smesso di farci conto.",
	},
	["cls.priest.muse.w30.toll.020"] = {
		"Certa gente non si lascia curare. Orgoglio, paura, un vecchio rancore verso chi porta la veste. Ho imparato a lasciare una benda a portata di mano e a guardare altrove.",
		"Se rifiutano la preghiera, offri la benda. Se rifiutano la benda, offri l'acqua. L'acqua, prima o poi, la prende chiunque.",
	},
	["cls.priest.muse.w30.toll.021"] = {
		"Non chiamatemi operatore di miracoli. I miracoli, dopo, non hanno bisogno di sedersi.",
		"Se fosse un miracolo, dopo non mi servirebbe una sedia.",
	},
	["cls.priest.muse.w30.toll.022"] = {
		"La cura mi è costata più del cammino. Al corpo basta una sedia; all'altra cosa servono silenzio e tempo.",
		"Camminare stanca le gambe. Curare stanca qualcosa che non ha nome, e a quella non basta mettere i piedi in alto.",
	},
	["cls.priest.muse.w30.toll.023"] = {
		"Curare un nemico a battaglia finita è la più strana delle misericordie: rinviene, vede la veste e non sa se ringraziarmi o scappare.",
		"Ho bendato gente che un'ora prima voleva uccidermi. Sono sempre pazienti molto silenziosi.",
	},
	["cls.priest.muse.w30.toll.024"] = {
		"Il sacro non si esaurisce. Io sì. Conviene ricordarlo nei giorni brutti.",
		"Ciò a cui attingo non ha fine. Chi lo trasporta sono io, e mi stanco.",
	},
	["cls.priest.muse.w30.toll.025"] = {
		"lascia ricadere la testa contro quel che ha dietro e resta così, senza più niente da dare, finché la rigidità del collo non protesta.",
		"slaccia uno stivale e poi resta lì col laccio in mano, senza la forza di finire il pensiero.",
	},
	["cls.priest.muse.w30.toll.026"] = {
		"Ho imparato a fermarmi prima del fondo. Chi ci arriva resta inservibile a lungo; chi si ferma a un quarto è ancora utile.",
		"Mai spendere l'ultimo goccio per una cosa piccola. È la regola che infrango più spesso, e di cui mi pento di più.",
	},
	["cls.priest.muse.w30.toll.027"] = {
		"Se crollo, non è teatro. È aritmetica.",
		"È stanchezza, non malattia. La differenza si cura stando seduti.",
	},
	["cls.priest.muse.w30.toll.028"] = {
		"La gente crede che il prezzo della cura sia il potere. È anche la pazienza, i pasti saltati, e la piccola bugia quotidiana che sto bene.",
		"Dico a tutti che sto bene. È l'unica bugia che racconto ogni giorno, e il sacro non mi ha mai smentito.",
	},
	["cls.priest.muse.w30.toll.029"] = {
		"Il prezzo di una cura fallita si paga dopo, nei giorni tranquilli, a piccole rate.",
		"Un fallimento non fa male subito. Aspetta un'ora tranquilla e manda il conto.",
	},
	["cls.priest.muse.w30.toll.030"] = {
		"posa una mano sul proprio ginocchio e la lascia lì a lungo, come fa chi cura quando ha toccato troppa gente e vuole qualcosa che non chieda niente.",
		"tiene le mani infilate nelle maniche per un po', come se si fossero guadagnate una pausa dall'essere necessarie.",
	},
	["cls.priest.muse.w30.toll.031"] = {
		"Curare un amico è più difficile che curare uno sconosciuto. Le mani sanno cosa c'è in gioco e cominciano a tremare.",
		"Gli sconosciuti li curo con calma. Chiunque mi stia a cuore, e la preghiera mi esce di un tono troppo alta.",
	},
	["cls.priest.muse.w30.toll.032"] = {
		"C'è chi accetta la cura e poi si lamenta perché ha fatto male. È vero. Chiudere fa male. Ho smesso di scusarmi per questo.",
		"La carne che si salda brucia. La gente si aspetta che il sacro sia un bagno caldo. Somiglia piuttosto a una mano severa.",
	},
	["cls.priest.muse.w30.toll.033"] = {
		"Tutti questi anni a curare, e non ho ancora trovato il momento di smettere. Ho il sospetto che non arriverà.",
		"Tante stagioni di questo lavoro. Le ginocchia hanno presentato reclamo; il resto di me lo ignora.",
	},
	["cls.priest.muse.w30.toll.034"] = {
		"La stanchezza dopo aver curato un bambino è diversa. Più leggera, e più lunga.",
		"Curi un bambino e te lo porti dietro per giorni: un piccolo peso che non è proprio stanchezza.",
	},
	["cls.priest.muse.w30.toll.035"] = {
		"Quando non mi resta niente, i colori si appiattiscono e le voci si allontanano. Il mondo non cambia; sono io che non ho più niente con cui rispondergli.",
		"Quando sono a secco sento tutto da lontano, come chi ascolta dalla stanza accanto.",
	},
	["cls.priest.muse.w30.toll.036"] = {
		"Non tengo il broncio. Mi sto ricaricando. Da fuori le due cose sono identiche.",
		"Non è malumore. È una riserva che si riempie. Per favore, non confondete le due cose.",
	},
	["cls.priest.muse.w30.toll.037"] = {
		"I ringraziamenti che ricordo non sono parole. Una mano che mi stringe la manica troppo a lungo. Un cenno da chi non fa mai cenni.",
		"Il ringraziamento migliore: qualcuno che se ne va zoppicando un po' meno, senza voltarsi.",
	},
	["cls.priest.muse.w30.toll.038"] = {
		"Io curo, e loro vanno a farsi male allo stesso modo, spesso nello stesso punto. Non è inutile. È curare un orto che qualcuno continua a calpestare.",
		"Stesso ginocchio, stesso scemo, terza cura. Sospetto che la devozione abbia questa faccia.",
	},
	["cls.priest.muse.w30.toll.039"] = {
		"mangia lentamente un tozzo di pane senza sentirne il sapore: il combustibile semplice di chi ha dato via molto.",
		"si scuote le briciole dalla veste e resta lì un altro po' a mani vuote, lasciando che il pane faccia il suo lavoro silenzioso.",
	},
	["cls.priest.muse.w30.toll.040"] = {
		"Conto quelli che ho perso come un fabbro conta le scottature: non per piangermi addosso, ma per ricordare dov'era il calore.",
		"Ogni perdita mi ha insegnato qualcosa di preciso: un segno non visto, un passo fuori ordine. Tengo le lezioni e cerco di lasciar riposare i volti.",
	},
	["cls.priest.muse.w30.toll.041"] = {
		"Il prossimo che dice 'è solo un graffio' si prende una predica e una benda. In quest'ordine.",
		"'È solo un graffio.' Ogni braccio andato in suppurazione che ho visto è cominciato così.",
	},
	["cls.priest.muse.w30.toll.042"] = {
		"Curare chi si prende gioco dei sacerdoti è un piccolo piacere privato. Gli tocca star fermo e farsi aiutare.",
		"I più beffardi diventano i pazienti più mansueti. Cerco di non goderne. Ci riesco poco.",
	},
	["cls.priest.muse.w30.toll.043"] = {
		"Il corpo perdona chi cura più in fretta del paziente. La gamba si scorda che l'ho rimessa a posto male; il suo proprietario mai.",
		"Una cura maldestra la carne la perdona in pochi giorni; la persona in qualche anno, se mai.",
	},
	["cls.priest.muse.w30.toll.044"] = {
		"L'errore più crudele di questo mestiere: versare tutto su una ferita che si sarebbe chiusa da sola, e non avere più niente per quella che non si sarebbe chiusa.",
		"Spendere troppo per la ferita che grida e lasciare a digiuno quella che tace. Ogni guaritore lo fa una volta. I bravi, una volta sola.",
	},
	["cls.priest.muse.w30.toll.045"] = {
		"Quando la riserva si riempie non si annuncia. Mi accorgo soltanto, a un certo punto, che la prossima parola risponderebbe.",
		"La riserva è tornata, zitta zitta. Come trovare una moneta in una giacca già frugata.",
	},
	["cls.priest.muse.w30.toll.046"] = {
		"Essere ringraziati è bello. Essere lasciati in pace subito dopo è ancora meglio.",
		"Ringraziamenti accettati. Ora, se tutti potessero andare a essere riconoscenti da un'altra parte per un po'.",
	},
	["cls.priest.muse.w30.toll.047"] = {
		"resta così immobile, così a lungo, che sembra quasi preghiera; invece è solo l'attesa di riempirsi.",
		"chiude gli occhi e non fa niente, con cura: il lavoro più difficile di tutta la giornata.",
	},
	["cls.priest.muse.w30.toll.048"] = {
		"fa per alzarsi, ci ripensa e si rimette a sedere, con la dignità silenziosa di chi ha dato fondo a tutto.",
		"si alza a metà, scopre che le gambe la pensano diversamente, e si riaccomoda.",
	},
	["cls.priest.muse.w30.toll.049"] = {
		"sorride appena al vuoto: lo sguardo privato di chi ricorda un ferito andato via sulle sue gambe.",
		"annuisce una volta, fra sé, come per un piccolo debito finalmente saldato.",
	},
	["cls.priest.muse.w30.toll.050"] = {
		"aggrotta la fronte davanti alle proprie mani, come se avessero deluso qualcuno, poi le perdona, piano.",
		"si ferma a un pensiero di passaggio, e il viso prende il vecchio peso di una cura che non ha attecchito.",
	},
	["cls.priest.muse.w30.toll.051"] = {
		"versa un po' d'acqua sui polpastrelli e la guarda scivolare via, senza fretta, come aspettando che qualcosa dentro si riempia allo stesso ritmo.",
		"riempie la borraccia fino all'orlo, la picchietta due volte e sembra rassicurarsi per il suono.",
	},
	["cls.priest.muse.w30.troll.001"] = {
		"Prima di mangiare, un pizzico di quello che ho nel piatto finisce a terra per i loa. È un'abitudine più vecchia della mia vocazione, e le sopravviverà.",
		"Una briciola ai loa, poi il resto a me. Nessun addestramento da sacerdote è riuscito a farmi cambiare quell'ordine.",
		"Il primo boccone tocca ai loa. Non mi ringraziano mai, ed è così che capisco che è un'usanza vera e non uno scambio.",
	},
	["cls.priest.muse.w30.troll.002"] = {
		"Coi loa, dicono i Darkspear, si porta rispetto, non si supplica. Il mestiere di chi cura mi spinge a supplicare. Me ne accorgo, e trasformo la supplica in un grazie.",
		"Supplica chi non si aspetta niente. Ai loa si offre, si mostra rispetto, e si aspetta. Cerco di pregare così anche per chi è ridotto male.",
	},
	["cls.priest.muse.w30.troll.003"] = {
		"controlla il sacchetto di juju appeso alla cintura, lo preme una volta col pollice e lo lascia stare.",
		"dà uno strattone al laccio di un sacchetto di juju legato alla veste, come certi toccano lo stipite uscendo di casa.",
		"soppesa nel palmo un sacchetto di juju, ascolta quello che ci tintinna dentro e pare soddisfatto del conto.",
	},
	["cls.priest.muse.w30.troll.004"] = {
		"Mojo buono, mojo cattivo. I feriti non chiedono mai quale. Vogliono solo che funzioni.",
		"Mi chiedono se il mio mojo è di quello che guarisce. Dipende da chi lo chiede, amico.",
	},
	["cls.priest.muse.w30.troll.005"] = {
		"I medici-stregoni preparano nel pentolone quello che io chiedo in ginocchio. Certi giorni il loro intruglio fa più delle mie parole, e ho imparato ad ammetterlo ad alta voce.",
		"Nei villaggi dei Darkspear medici-stregoni e sacerdoti vivono fianco a fianco e litigano come cugini. Io i loro rimedi li prendo sul serio; loro accolgono le mie preghiere con un sorriso.",
	},
	["cls.priest.muse.w30.troll.006"] = {
		"I cacciatori d'ombre camminano tra i loa e il mondo col volto dipinto. Io cammino tra chi è ferito e chi è intero. Strade diverse, stesso fegato.",
		"Vol'jin è un cacciatore d'ombre, e i Darkspear lo seguono. A chi prega nessuno chiede di guidare. Mi sta bene: curare chiede già abbastanza.",
	},
	["cls.priest.muse.w30.troll.007"] = {
		"Zalazane tiene le Echo Isles e ci tiene dei troll con la mente svuotata. Ogni volta che calmo una mente spaventata, penso a cosa fa lui con lo stesso genere di potere.",
		"Le arti della mente che studio sono parenti del voodoo di Zalazane. Lui svuota le teste, io provo a tenerle piene. Tutta la differenza è lì, e la custodisco.",
		"Sulle Echo Isles, Darkspear che un tempo ridevano stanno fermi dove dice Zalazane. Fra le ferite che non posso raggiungere, è quella che mi sta più vicina.",
	},
	["cls.priest.muse.w30.troll.008"] = {
		"tamburella con due dita sul ginocchio il ritmo di un tamburo troll, lento, poi più lento, finché la mano si ferma.",
		"batte piano con le unghie sulla copertina di un libro, un ritmo dei Darkspear che non ha niente a che vedere con quello che c'è scritto dentro.",
	},
	["cls.priest.muse.w30.troll.009"] = {
		"Hakkar voleva sangue e l'ha avuto, quanto ne serviva per un impero. Ogni fede ha una porta che dà su quella stanza. Il lavoro sta nel sapere dov'è, e tenerla chiusa.",
		"I Gurubashi hanno nutrito il loro loa del sangue finché non li ha divorati. Quando qualcuno mi dice che i loa vogliono di più, mi ricordo com'è finita.",
		"Hakkar è quello che diventa un loa quando il culto si trasforma in pasto. Le mie offerte le tengo piccole apposta: briciole e perline, mai sangue.",
	},
	["cls.priest.muse.w30.troll.010"] = {
		"I Darkspear stavano per finire su un'isola spezzata quando arrivarono le navi di Thrall. Chi si inginocchia nelle terre dell'Orda con le zanne quel debito lo sa a memoria.",
		"L'esilio ha insegnato ai Darkspear a viaggiare leggeri: qualche perlina, qualche parola, nessun tempio da perdere. Io prego così, con quello che sta in una tasca.",
	},
	["cls.priest.muse.w30.troll.011"] = {
		"La carne di un troll si richiude più in fretta di quasi ogni altra. Forse per questo le ferite altrui mi sorprendono ancora: restano aperte così a lungo.",
		"I graffi piccoli il mio corpo li ricuce da sé. Quelli degli altri aspettano le mie mani. Cerco di ricordare che la loro pazienza ha un altro passo.",
	},
	["cls.priest.muse.w30.troll.012"] = {
		"Un maleficio che toglie forza al nemico è un dono antico dei troll, più antico di ogni lezione. Più che impararlo, mi sembra di ricordarlo.",
		"Tra i Darkspear, gettare un maleficio di debolezza viene facile come una battuta. Le cose facili vanno tenute d'occhio.",
	},
	["cls.priest.muse.w30.troll.013"] = {
		"L'ombra che mi avvolgo addosso morde chi mi colpisce. Gli anziani la chiamerebbero buon juju. Io la chiamo educazione, per chi mena a chi prega.",
		"Una spira d'ombra che risponde a ogni colpo. Tra i Darkspear nessuno la trova strana addosso a chi prega. Altrove, non ne parlo.",
	},
	["cls.priest.muse.w30.troll.014"] = {
		"rigira tra le dita una piccola maschera intagliata e ne studia gli occhi dipinti, come aspettando che siano loro a battere ciglio per primi.",
		"toglie la polvere da una mascherina troll con un lembo della veste, poi la riappende al suo laccio senza dire niente.",
		"si accosta al viso per un momento una maschera dipinta, senza indossarla, come in ascolto, e la riabbassa.",
	},
	["cls.priest.muse.w30.troll.015"] = {
		"Tra i Darkspear una preghiera si può danzare oltre che dire. In altra compagnia tengo i piedi fermi, e certe preghiere escono a metà.",
		"Gli anziani dicono che i loa sentono meglio una danza di un discorso. I manuali dei sacerdoti di danze non parlano. Su questo do retta agli anziani.",
	},
	["cls.priest.muse.w30.troll.016"] = {
		"fa rotolare un paio di astragali nel palmo, li getta giù, li legge e li raccoglie senza dire cosa mostravano.",
		"lancia qualche ossicino nella polvere, aggrotta la fronte per come sono caduti e li raccoglie in fretta, come se la risposta fosse stata maleducata.",
	},
	["cls.priest.muse.w30.troll.017"] = {
		"Ogni loa vuole qualcosa. Il segreto è dare quello che puoi permetterti, non quello che non hai.",
		"Un loa è come un ospite. Dagli da mangiare, sii gentile, e non lasciargli scegliere la stanza.",
		"I loa non vogliono amore. Vogliono buone maniere. Molto più facili da dare.",
	},
	["cls.priest.muse.w30.troll.018"] = {
		"Gurubashi e Amani hanno costruito imperi; i Darkspear mai. Forse per questo tra i Darkspear c'è ancora posto per chi prega e aiuta gli sconosciuti.",
		"Gli imperi dei troll erano fatti di pietra, sangue e paura, e ne restano rovine nella giungla. Quello che costruisco pregando, vorrei che pesasse meno.",
	},
	["cls.priest.muse.w30.troll.019"] = {
		"Gli altri dicono voodoo come se fosse una maledizione. Per un Darkspear è solo il vecchio modo di parlare con ciò che ascolta. Non me ne scuso, e non me ne vanto.",
		"Il voodoo spaventa chi viene da fuori, e un po' di paura è giusta. Il resto è offerte, pazienza e orecchio per gli spiriti: più o meno anche il mestiere di chi prega.",
		"Di' voodoo a un umano e guardagli la faccia. Dillo a un Darkspear e hai appena nominato la ricetta di casa per il rispetto.",
	},
	["cls.priest.muse.w30.troll.020"] = {
		"infila una perlina nuova su una ciocca di capelli, la annoda e la scuote appena per sentirla ticchettare contro le altre.",
		"conta con due dita le perline intrecciate nei capelli, dall'alto in basso, come un mercante conta le monete nella borsa.",
	},
	["cls.priest.muse.w30.troll.021"] = {
		"Gli sciamani orchi parlano con gli spiriti della terra e del fuoco. I loa sono un'altra compagnia, più antica e più permalosa. Ho smesso di spiegare la differenza agli orchi.",
		"Gli orchi annuiscono educati quando nomino i loa, come si annuisce alla cucina strana di un vicino. Giusto. Io annuisco allo stesso modo ai loro antenati.",
	},
	["cls.priest.muse.w30.troll.022"] = {
		"Zanne grosse, mani gentili. La gente ci mette un po' a crederci a tutte e due.",
		"Nessuno si fida di chi cura con le zanne, finché non è l'unico a portata di mano.",
	},
	["cls.priest.muse.w30.troll.023"] = {
		"I Darkspear ridono ai funerali e nessuno lo trova scortese. Ai loa piace una risata. Mi ci è voluto un po' per capire che anche quella è una forma di preghiera.",
		"Una risata tiene un troll nelle grazie dei loa, dicono gli anziani. E così rido dei miei errori, per pura devozione.",
	},
	["cls.priest.muse.w30.troll.024"] = {
		"Le preghiere dei Darkspear sono nate vicino all'acqua salata, e suonano meglio con le onde da qualche parte alle spalle. Lontano dalla riva, le onde me le immagino.",
		"Alcuni Darkspear dicono che i loa si sentono di più in riva all'acqua. Ho pregato lontanissimo dalla costa e i loa mi hanno sentito lo stesso. Forse i loa viaggiano bene.",
	},
	["cls.priest.muse.w30.troll.025"] = {
		"si raddrizza piano fino a tutta la sua altezza di troll, una giuntura lunga dopo l'altra, poi torna a incurvarsi comodo come prima.",
		"si china su un libro come i troll si chinano su tutto, la pagina vicinissima, le zanne che quasi sfiorano l'inchiostro.",
	},
	["cls.priest.muse.w30.troll.026"] = {
		"Quando il potere sacro arriva, ringrazio i loa, tutti quanti, perché non ho mai capito quale me lo presta. Finora nessuno si è lamentato.",
		"I miei ringraziamenti li tengo generici. Nominare il loa sbagliato è più scortese che non nominarne nessuno.",
		"Un grazie a tutti i loa insieme è il modo dei Darkspear per non fare favoritismi. E copre anche quello che mi sono {g:dimenticato|dimenticata}.",
	},
	["cls.priest.muse.w30.troll.027"] = {
		"Si dice che gli Zandalari siano i sacerdoti più antichi fra i troll, custodi di ciò che i loa si aspettano. Quando sbaglio un rito, me ne immagino uno che sospira.",
		"Gli Zandalari custodiscono i riti antichi alla lettera. Io li seguo a occhio. I loa sembrano dare il voto all'impegno.",
	},
	["cls.priest.muse.w30.troll.028"] = {
		"posa un pezzetto di pesce secco su un sasso piatto, lo raddrizza con un dito e fa un passo indietro, con un breve cenno del capo a qualcuno che non si vede.",
		"lascia a terra una perlina colorata come offerta, la guarda un'ultima volta e non si volta più.",
		"mette da parte un po' della sua acqua in una foglia piegata a coppa, un'offerta per i loa, e beve il resto senza fretta.",
	},
	["cls.priest.muse.w30.troll.029"] = {
		"Sen'jin è morto perché i Darkspear lasciassero quell'isola. Il minimo che posso fare è rimettere in sesto chi ne ha bisogno.",
		"Il villaggio porta il nome di Sen'jin. Io cerco di portarmi dietro un po' della sua pazienza.",
	},
	["cls.priest.muse.w30.troll.030"] = {
		"Bloodscalp, Skullsplitter, Witherbark: troll anche loro, e nemici dei Darkspear. Nelle loro facce vedo una parentela che poteva esserci, e non lascio che mi rallenti.",
		"Anche i troll delle altre tribù onorano i loa, e chiedono loro la mia morte. Due preghiere che tirano in direzioni opposte. Chissà cosa ne fanno i loa.",
		"Un medico-stregone Bloodscalp e un sacerdote Darkspear possono onorare gli stessi loa e ammazzarsi lo stesso. Gli anziani la chiamano la barzelletta più vecchia dei troll.",
	},
	["cls.priest.muse.w30.troll.031"] = {
		"Belle parole, libro. Andrebbero giù meglio con un tamburo sotto.",
		"Gli altri sacerdoti scrivono tutto. I Darkspear se lo ricordano, ad alta voce.",
	},
	["cls.priest.muse.w30.troll.032"] = {
		"I maestri parlano del sacro e dell'ombra come di due strade separate. I Darkspear non le hanno mai divise. Un loa può essere buono e terribile nella stessa giornata.",
		"Chi viene da fuori si aspetta che un troll che prega penda verso il buio. Qualcuno lo fa. Io pendo dalla parte dei feriti.",
	},
	["cls.priest.muse.w30.troll.033"] = {
		"si mette un tocco di colore sotto un occhio con la punta del dito, si controlla nel riflesso di una ciotola d'acqua e lo sfuma.",
		"ritocca col pollice i segni sbiaditi sulla guancia, piano, come si ripassa una parola scritta male.",
	},
	["cls.priest.muse.w30.troll.034"] = {
		"Vol'jin si fida degli orchi, e i Darkspear si fidano di Vol'jin. Su questa catena di fiducia un troll che prega cura orchi, tauren e morti che camminano. Per ora regge.",
		"Ogni ferita dell'Orda che chiudo è un anello della promessa di Vol'jin a Thrall. Mi piace sapere che il mio piccolo lavoro fa parte di qualcosa di così pesante.",
	},
	["cls.priest.muse.w30.troll.035"] = {
		"Gli anziani dicono che i morti restano vicino alle loro ossa per qualche giorno, imbronciati o curiosi. Quando veglio un morente parlo un po' più forte, per quello che fra poco ascolterà da fuori.",
		"I Darkspear credono che uno spirito resti nei paraggi per un po' dopo la morte. Vicino a una tomba non parlo mai male di nessuno. Potrebbe esserci ancora qualcuno in casa.",
	},
	["cls.priest.muse.w30.troll.036"] = {
		"Prima mangiano i loa, poi io. Nessuno discute quest'ordine due volte.",
		"Il primo sorso lascialo ai loa, amico. Si ricordano chi se ne scorda.",
	},
	["cls.priest.muse.w30.troll.037"] = {
		"Le dita dei troll sono lunghe, nodose, e non fatte per i punti fini. Ho imparato a fasciare lo stesso. Ai loa piacciono gli allievi testardi.",
		"Le braccia lunghe dei troll servono a una cosa, in chi cura: arrivare al ferito senza chinarglisi sopra.",
		"Mani così grandi sono fatte per le lance, scherzano gli anziani. Le mie si sono rivelate brave a tenere ferma una testa che scotta di febbre.",
	},
	["cls.priest.muse.w30.troll.038"] = {
		"stringe meglio una cordicella sfilacciata di denti e piume, saggia il nodo con uno strattone e rimette l'amuleto sotto il colletto della veste.",
		"solleva tra due dita un amuleto d'osso, studia una crepa nuova e decide, con un'alzata di spalle, che funziona ancora.",
	},
	["cls.priest.muse.w30.troll.039"] = {
		"Tra i Darkspear gli anziani osservano i giovani, in cerca di segni che i loa li stiano ascoltando. Qualcuno diventa medico-stregone, qualcuno cacciatore d'ombre, qualcuno sacerdote. Nessuno sceglie da solo.",
		"Gli anziani dicono che i loa scelgono chi pregherà per loro prima che se ne accorga. Mi piace pensare di aver avuto voce in capitolo. Probabilmente poca.",
	},
	["cls.priest.muse.w30.troll.040"] = {
		"I sacerdoti Atal'ai cercarono di riportare Hakkar nel mondo, e finirono sommersi insieme al loro tempio. Sacerdoti, come me. Me lo ricordo quando mi sento troppo {g:sicuro|sicura}.",
		"Gli Atal'ai mostrano cosa diventa chi prega quando la devozione smette di farsi domande. Che siano troll brucia ancora di più.",
		"La devozione senza dubbi ha costruito un tempio agli Atal'ai e poi l'ha affogato. Ogni troll che prega sente quella storia da giovane. Qualcuno la sente come un avvertimento.",
	},
	["cls.priest.muse.w30.troll.041"] = {
		"Un attimo di pace, per favore. Sto parlando coi loa. Non amano essere interrotti.",
		"Dammi un momento. Devo delle scuse a un loa.",
	},
	["cls.priest.muse.w30.troll.042"] = {
		"Gli Zandalari avvertono che Hakkar si sta risvegliando a Zul'Gurub. Un loa del sangue che si desta fa sembrare ogni loa tranquillo una compagnia più gentile.",
		"Se Hakkar torna, chi prega tra i troll dovrà scegliere da che parte stare. Io ho scelto prima che lui me lo chiedesse.",
		"Gli Zandalari dicono che Zul'Gurub si sta svegliando. Ho preso a ringraziare due volte i loa più miti, per sicurezza.",
	},
	["cls.priest.muse.w30.troll.043"] = {
		"L'ombra è una vecchia conoscenza dei Darkspear. Ne conosco le abitudini e la saluto con la mano. A cena non la invito.",
		"Gli altri parlano dell'ombra sottovoce, come di uno scandalo. Tra i troll è un attrezzo coi bordi affilati. Si tiene dal manico, e si bada alle dita.",
		"Un piccolo troll impara presto quali spiriti mordono. L'ombra morde. Non per questo è malvagia: va solo maneggiata con rispetto.",
	},
	["cls.priest.muse.w30.troll.044"] = {
		"ride piano di niente in particolare, una risatina bassa da troll, poi si guarda intorno come se la battuta l'avesse detta un loa.",
		"sorride a un pensiero tutto suo, zanne in vista, e mormora un breve grazie a nessuno che si veda.",
		"ridacchia, scuote la testa per chissà quale battuta e tocca terra con due nocche, come per girarne il merito a qualcuno.",
	},
	["cls.priest.muse.w30.twin.001"] = {
		"La prima arma che un istruttore mette alla portata di un sacerdote è luminosa. L'ombra aspetta qualche lezione. Non ho mai capito se sia dottrina o semplice prudenza.",
		"Nell'addestramento la radianza viene prima, le parole scure un po' dopo. Se quell'ordine sia un insegnamento o una precauzione, nessuno me l'ha mai detto chiaro.",
	},
	["cls.priest.muse.w30.twin.002"] = {
		"L'ombra è come il sale. Un pizzico rende il lavoro onesto. Una manciata rovina tutta la pentola, e poi non lo ripeschi più.",
		"Tratto la metà scura come il sale nello stufato: poca ravviva tutto, troppa e la cena non si salva.",
		"Un pizzico d'ombra, mai un pugno. I cuochi lo capiscono meglio di tanti sacerdoti.",
	},
	["cls.priest.muse.w30.twin.003"] = {
		"Tra il decidere e il fare c'è una pausa di un istante appena. Quasi tutta la mia disciplina abita lì.",
		"Ho preso l'abitudine di aspettare un istante prima di scegliere quale metà usare. Detto così sembra poco. È gran parte del mestiere.",
	},
	["cls.priest.muse.w30.twin.004"] = {
		"Il sacro si sciacqua via. L'ombra no: se ne va piano, come l'odore di fumo nella lana.",
		"Dopo le arti luminose la sensazione di pulizia arriva quasi subito. Dopo quelle scure resta per ore un velo sottile, come il focolare che rimane nel mantello.",
	},
	["cls.priest.muse.w30.twin.005"] = {
		"Quale metà preferisco? Quella che questa settimana mi ha dato meno grane.",
		"Sacro o ombra? Chiedimelo in una settimana più tranquilla.",
		"La metà preferita? Quella che si comporta bene.",
	},
	["cls.priest.muse.w30.twin.006"] = {
		"Pazienza. Tutte e due.",
		"Calma, voi due. Pazienza.",
	},
	["cls.priest.muse.w30.twin.007"] = {
		"Certi maestri dicono che radianza e ombra siano un solo potere visto da due lati. Altri lo chiamano un bel modo per giustificare tutto. Li ho sentiti discuterne finché le candele non si sono spente.",
		"Una parte degli istruttori sostiene che il luminoso e lo scuro siano la stessa forza girata in due versi. L'altra parte la chiama una scusa educata. Nessuna delle due mi ha ancora convinto.",
	},
	["cls.priest.muse.w30.twin.008"] = {
		"Gli accoliti chiedono sempre quale metà sia più forte. Gli istruttori rispondono sempre: quella su cui ti eserciti. Quella risposta non piace a nessuno.",
		"«Cos'è più forte, il sacro o l'ombra?» chiede ogni novizio. «Quello che pratichi davvero» risponde ogni istruttore, e il novizio mette il muso.",
	},
	["cls.priest.muse.w30.twin.009"] = {
		"Il sacro non mi chiede che la persona davanti a me mi stia simpatica. Mi chiede di volerle bene, nel senso più semplice. Certi giorni è una lunga strada.",
		"La radianza ha una condizione che non posso fingere: devo augurare il bene all'altro, anche solo un poco. Che mi piaccia è facoltativo. Augurarglielo no.",
	},
	["cls.priest.muse.w30.twin.010"] = {
		"La radianza lusinga chi la usa. Tutti la vedono, tutti si voltano. L'ombra non mi ha mai fatto fare bella figura, e per questo me ne fido un po' di più.",
		"Nelle arti luminose c'è una vanità nascosta: ti rendono visibile, ammirato, quasi incoronato. Quelle scure almeno sono oneste sul fatto di essere sgradevoli.",
	},
	["cls.priest.muse.w30.twin.011"] = {
		"Dopo qualcosa di scuro mi impongo di fare qualcosa di luminoso, anche minimo: una parola gentile, una cinghia aggiustata a qualcuno. È contabilità. Aiuta.",
		"Tengo il registro in pari a mano. A ogni uso dell'ombra segue una piccola cortesia, anche inutile. Nessuno me l'ha chiesto. Me lo sono chiesto io.",
	},
	["cls.priest.muse.w30.twin.012"] = {
		"La Scarlet Crusade è ciò che diventa la radianza quando a nessuno, là dentro, è permesso conoscere la propria metà scura. La studio come un avvertimento.",
		"Ogni volta che mi viene la tentazione di credere che la metà luminosa basti da sola, penso alla Scarlet Crusade. Pura, sicura, e del tutto cieca verso ciò che ha dentro.",
	},
	["cls.priest.muse.w30.twin.013"] = {
		"posa sulle ginocchia una mano col palmo in su e l'altra col palmo in giù, come a soppesare due cose minute, poi le ripiega entrambe senza aver deciso nulla.",
		"tiene per un po' una mano aperta e una chiusa sulle ginocchia, poi le scambia, con la pazienza seria di un esercizio.",
	},
	["cls.priest.muse.w30.twin.014"] = {
		"traccia una linea al centro di una pagina, scrive una sola parola per parte e resta a lungo a studiare lo spazio fra le due.",
		"divide in due una pagina bianca con un tratto attento, annota una parola in ciascuna metà e poi si limita a fissare il vuoto nel mezzo.",
	},
	["cls.priest.muse.w30.twin.015"] = {
		"intreccia le mani, la sinistra sopra la destra, poi le scioglie e prova la destra sopra la sinistra, come per vedere quale delle due debba guidare.",
		"unisce le dita in un verso, poi nell'altro, con una lieve smorfia, come chi decide quale di due colleghi debba parlare per primo.",
	},
	["cls.priest.muse.w30.twin.016"] = {
		"posa due sassolini uno accanto all'altro, uno chiaro e uno scuro, e li sposta con la punta di un dito come pedine di un gioco lento senza regole.",
		"allinea un ciottolo chiaro e uno scuro, allontana quello scuro di un dito, poi, dopo un attimo, lo rimette dov'era.",
	},
	["cls.priest.muse.w30.twin.017"] = {
		"si tocca la tempia con due dita, poi il petto: una piccola abitudine privata, come controllare due tasche prima di uscire.",
		"si sfiora la fronte, poi il centro del petto, in fretta, come chi si assicura che entrambe le chiavi siano ancora sull'anello.",
	},
	["cls.priest.muse.w30.twin.018"] = {
		"sorride appena al nulla, il sorriso privato di chi ha appena vinto una discussione con sé e non sa bene quale parte abbia perso.",
		"scuote la testa con un piccolo ghigno, come se due voci interiori avessero appena finito di litigare rivendicando entrambe l'ultima parola.",
	},
	["cls.priest.muse.w30.twin.019"] = {
		"tiene per un momento la schiena ben dritta, come insegnano gli istruttori, la schiena come un filo a piombo teso fra due pesi.",
		"raddrizza le spalle e si immobilizza, in perfetto equilibrio, nel portamento che agli accoliti fanno ripetere per reggere due arti alla volta.",
	},
	["cls.priest.muse.w30.twin.020"] = {
		"Al sacro servo a mani aperte, come chi ascolta; all'ombra a pugno chiuso, stretto su una moneta. Passare in fretta dall'uno all'altra è l'esercizio più difficile che conosca.",
		"Il lavoro luminoso mi chiede di sciogliermi. Quello scuro di serrarmi. È nel passaggio che i sacerdoti maldestri inciampano.",
	},
	["cls.priest.muse.w30.twin.021"] = {
		"Alcuni sacerdoti si danno interamente all'ombra e non si voltano più. Non li giudico. Noto però che hanno smesso di discutere con se stessi, e a me quella discussione mancherebbe.",
		"Ci sono sacerdoti che ormai percorrono solo la strada scura. Sembrano più tranquilli di me. Sospetto che quella calma sia ciò con cui hanno pagato.",
	},
	["cls.priest.muse.w30.twin.022"] = {
		"Sì, tutte e due le metà. No, non le confondo. Non spesso.",
		"Sacro e ombra, stesso sacerdote. Le tengo in cassetti diversi. Più o meno.",
	},
	["cls.priest.muse.w30.twin.023"] = {
		"Una metà luminosa, una metà scura, e nel mezzo qualcuno che vorrebbe tanto una tazza di qualcosa di caldo.",
		"Da una parte il sacro, dall'altra l'ombra, e in mezzo qualcuno che vuole solo sedersi.",
	},
	["cls.priest.muse.w30.twin.024"] = {
		"Quando il sacro risponde mi sento sempre un po' {g:ignorato|ignorata}, come se fosse venuto per la ferita e io mi trovassi per caso sulla soglia.",
		"Non l'ho mai sentita mia, la radianza. Mi attraversa diretta a qualcun altro. L'ombra invece, ed è questo a preoccuparmi, sembra abitare qui.",
	},
	["cls.priest.muse.w30.twin.025"] = {
		"Le arti luminose a loro modo fanno rumore: brillano, attirano lo sguardo. Quelle scure non danno spettacolo. Nessuno alza gli occhi. Dovrebbe preoccuparmi più di quanto mi preoccupi.",
		"Quando uso l'ombra nessuno gira la testa. Niente lampi, niente bagliori, niente testimoni. Comodo. Troppo comodo.",
	},
	["cls.priest.muse.w30.twin.026"] = {
		"Se il sacro e l'ombra si sedessero mai insieme a confrontare gli appunti su di me, vorrei trovarmi molto lontano.",
		"Vivo nel terrore del giorno in cui le mie due arti cominceranno a parlare di me alle mie spalle.",
	},
	["cls.priest.muse.w30.twin.027"] = {
		"L'ombra viene dopo che la gentilezza è stata tentata. Mai al suo posto. È l'unica regola a cui tengo senza eccezioni.",
		"Prima la gentilezza, poi la metà scura se proprio serve. Invertire quell'ordine è il modo in cui un sacerdote diventa qualcos'altro.",
	},
	["cls.priest.muse.w30.twin.028"] = {
		"Chiedere a un sacerdote quale metà conti di più è come chiedere quale faccia della moneta paghi il fornaio.",
		"Sacro o ombra, qual è il vero sacerdote? Chiedi al fornaio quale faccia della moneta accetta.",
	},
	["cls.priest.muse.w30.twin.029"] = {
		"torna indietro di una pagina e rilegge lo stesso breve passo sul trattenersi, annuendo, senza alcuna gioia.",
		"rilegge un paragrafo sulla moderazione, le labbra strette, con l'aria di chi accetta un conto che preferirebbe non pagare.",
	},
	["cls.priest.muse.w30.twin.030"] = {
		"si ferma con una mano a mezz'aria, ci ripensa e la riabbassa, più piano di come l'aveva alzata.",
		"comincia un gesto, lo interrompe a metà e lo conclude più lento e più morbido, come chi corregge una parola prima di pronunciarla.",
	},
	["cls.priest.muse.w30.twin.031"] = {
		"Gli istruttori dell'ombra e quelli del sacro mangiano agli stessi tavoli, si prestano lo stesso inchiostro e si lamentano degli stessi allievi. La grande frattura, da vicino, sembra più piccola.",
		"Da fuori le due scuole sembrano campi rivali. Da dentro sono per lo più persone che litigano su chi ha preso l'ultima candela.",
	},
	["cls.priest.muse.w30.twin.032"] = {
		"La radianza vuole il pubblico. L'ombra si trova bene in una stanza vuota. Io sto nel mezzo, e cerco una sedia.",
		"Una metà di me ama essere guardata, l'altra lo detesta. Il resto vorrebbe una minestra.",
	},
	["cls.priest.muse.w30.twin.033"] = {
		"Fuoco dalla metà luminosa, dolore da quella scura. Un nemico non sa quale lato di me sia peggiore, e certi giorni non lo so nemmeno io.",
		"Posso far scendere un fuoco sacro o posare su qualcuno un dolore lento. Scegliere tra i due raramente riguarda il nemico. Riguarda quale parte di me è sveglia.",
	},
	["cls.priest.muse.w30.twin.034"] = {
		"tiene due libretti sottili, uno per ciascuna metà del mestiere, e li ripone in tasche diverse, come se potessero litigare per strada.",
		"sistema con gran cura due volumetti consunti in due tasche separate, come si fa per non mettere due gatti nella stessa cesta.",
	},
	["cls.priest.muse.w30.twin.035"] = {
		"Qualunque cosa faccia con la metà scura, voglio che quella luminosa accetti ancora di venire quando la chiamo, dopo. È l'unica prova di moderazione di cui mi fidi.",
		"La mia regola per l'ombra: mai usarla in un modo che faccia esitare il sacro, poi. Non so sempre dove passi quel confine. Lo cerco con prudenza.",
	},
	["cls.priest.muse.w30.twin.036"] = {
		"Chi pende verso il sacro chiama la via di mezzo «indecisione». Chi pende verso l'ombra la chiama «vigliaccheria». Io la chiamo «martedì».",
		"Da un lato la via di mezzo sembra timida, dall'altro confusa. Da dove sto io, sembra soprattutto un sacco di letture in più.",
	},
	["cls.priest.muse.w30.twin.037"] = {
		"Ho imparato più sul sacro studiando l'ombra che con qualunque lezione luminosa. La forma di una cosa la vedi chiara solo accanto al suo contrario.",
		"Le arti scure sono state le migliori maestre di quelle luminose. Ognuna mi ha mostrato dove finisce l'altra.",
	},
	["cls.priest.muse.w30.twin.038"] = {
		"No, la metà scura non mi rende {g:malvagio|malvagia}. Mi rende {g:stanco|stanca}. È diverso.",
		"Arti dell'ombra? Non rendono malvagi. Fanno venire voglia di sedersi.",
	},
	["cls.priest.muse.w30.twin.039"] = {
		"Posso proteggere qualcuno proprio dalle arti che uso io. Conoscere con esattezza i loro bordi è l'unica ragione per cui la protezione tiene.",
		"Riparare gli altri dall'ombra riesce meglio a chi la frequenta. So dove morde, quindi so dove mettere la guardia.",
	},
	["cls.priest.muse.w30.twin.040"] = {
		"Ai sacerdoti del sacro si chiedono benedizioni, a quelli dell'ombra maledizioni. A quelli come me, di solito, indicazioni stradali: sarà l'aria disponibile e un po' confusa.",
		"Nessuno sa bene cosa chiedere a un sacerdote che usa tutte e due le metà. Così gli chiedono la strada per la locanda.",
	},
	["cls.priest.muse.w30.twin.041"] = {
		"passa piano il pollice sul bordo di ciò che tiene in mano, lo sguardo altrove, sospeso fra due decisioni.",
		"rigira ciò che ha in mano avanti e indietro, avanti e indietro, come se ogni lato avesse un parere diverso da dare.",
	},
	["cls.priest.muse.w30.twin.042"] = {
		"Secondo gli istruttori il sacro si impara come una lingua e l'ombra come un accento: l'uno richiede studio, l'altra si insinua che tu voglia o no.",
		"C'è chi dice che le arti luminose si imparano e quelle scure si prendono, come un raffreddore, disse una volta un accolito. L'istruttore non rise.",
	},
	["cls.priest.muse.w30.twin.043"] = {
		"Una parola luminosa o un brutto sogno: con me tutti possono scegliere. Di solito scelgono la fuga.",
		"Luminoso o scuro, offro sempre una scelta. Sorprende quanto spesso scelgano «altrove».",
	},
	["cls.priest.muse.w30.twin.044"] = {
		"Nei momenti quieti sento entrambe le metà riposare, una accanto all'altra, come due attrezzi su un banco. Nessuna delle due mi cerca. È il momento in cui sono più in pace.",
		"Quando a nessuna delle due arti viene chiesto nulla, restano ferme in me, luminosa e scura insieme, e per qualche minuto sono solo una persona.",
	},
	["cls.priest.muse.w30.twin.045"] = {
		"Il lavoro luminoso mi lascia la voglia di parlare con qualcuno. Quello scuro la voglia che mi si lasci in pace. Ho imparato a capire cosa ho fatto da come mi sento verso la compagnia.",
		"Dopo la radianza sono socievole. Dopo l'ombra mi zittisco e cerco un angolo. Chi osservasse con attenzione potrebbe tenermi il registro.",
	},
	["cls.priest.muse.w30.twin.046"] = {
		"scrive qualcosa a margine di una pagina, lo cancella e lo riscrive sulla pagina di fronte, con l'aria soddisfatta di chi ha fatto un buon trasloco.",
		"ricopia con gran cura una sola riga da una pagina a quella opposta, come chi trasferisce un inquilino che ha litigato coi vicini.",
	},
	["cls.priest.muse.w30.twin.047"] = {
		"fa un piccolo nodo a un cordino della cintura, poi un secondo accanto, e controlla che siano stretti esattamente allo stesso modo.",
		"annoda due volte un pezzo di cordino, un nodo accanto all'altro, e li tira a turno, accigliandosi finché non si somigliano.",
	},
	["cls.priest.muse.w30.twin.048"] = {
		"divide il contenuto di un borsello in due mucchietti secondo una regola che nessuno indovinerebbe, li studia, poi li rimescola con aria divertita.",
		"spartisce una manciata di cianfrusaglie in due mucchi, guarda dall'uno all'altro e rinuncia all'idea con un piccolo sbuffo.",
	},
	["cls.priest.muse.w30.twin.049"] = {
		"Buone maniere, per favore. Sono metà di ciò che tiene educata la mia parte scura.",
		"Un po' di garbo, grazie. Tiene di buon umore tutte e due le mie metà.",
	},
	["cls.priest.muse.w30.umbra.001"] = {
		"Per le arti dell'ombra nessuno ha inventato parole nuove. Gli istruttori le prendono in prestito dal capezzale: rodere, incancrenire, indugiare. Dice molto su dove sono state imparate.",
		"Il lessico della metà scura è tutto da letto di malato. Rodere, diffondersi, persistere. Chi l'ha battezzata per primo era stato accanto agli infermi.",
	},
	["cls.priest.muse.w30.umbra.002"] = {
		"Una parola che posa il dolore su qualcuno e ve lo lascia a lavorare. Non mi è mai capitato di pronunciarla e poi dimenticarmene.",
		"Il dolore che poso su un nemico continua anche quando ho smesso di parlare. Mi sorprendo ad ascoltarlo, come una pentola lasciata sul fuoco.",
	},
	["cls.priest.muse.w30.umbra.003"] = {
		"Studiare la paura mi ha insegnato che non è mai generica. È sempre una cosa precisa: un'altezza, un cane, una stanza chiusa, essere derisi. Stranamente, così la mia mi pesa meno.",
		"Nessuno ha semplicemente paura, mi hanno insegnato le arti scure. Ha paura di qualcosa di esatto. Da quando lo so, le mie paure si sono fatte più piccole e più precise.",
	},
	["cls.priest.muse.w30.umbra.004"] = {
		"Il dolore è un messaggero che esagera. L'ombra mi ha insegnato a farlo esagerare apposta. Tutto il resto che so serve a calmarlo.",
		"Il dolore gonfia sempre le sue ragioni. Metà del mio addestramento serve a farlo gridare; l'altra metà, a convincerlo a sussurrare.",
	},
	["cls.priest.muse.w30.umbra.005"] = {
		"Gli istruttori dicono che un sacerdote che infligge dolore farebbe bene ad averne conosciuto. Lo dicono con gentilezza, credo. Non arriva con gentilezza.",
		"«Conosci il dolore prima di darlo», dicono agli accoliti gli istruttori dell'ombra. Sembra saggezza, finché non capisci che è anche un avvertimento.",
	},
	["cls.priest.muse.w30.umbra.006"] = {
		"L'ombra non mi tenta mai quando ho la rabbia addosso: in quei momenti mi sorveglio troppo. Mi tenta quando mi annoio. La noia è molto più silenziosa della rabbia.",
		"Contro la rabbia ho imparato a stare in guardia. Il vero pericolo è un pomeriggio vuoto e l'ombra che, con grande garbo, si offre di renderlo interessante.",
	},
	["cls.priest.muse.w30.umbra.007"] = {
		"La metà scura non chiede mai se ne sono {g:degno|degna}. Funziona per chiunque abbia l'addestramento. È la cosa più allettante che abbia, e la più inquietante.",
		"Il sacro, in una brutta giornata, può esitare. L'ombra non controlla mai la mia condotta prima di rispondere. Più ci penso, meno mi consola.",
	},
	["cls.priest.muse.w30.umbra.008"] = {
		"Un borsaiolo che scappa spaventato arriva vivo alla stagione dopo. Uno che resta a combattere, forse no. Le arti scure, a volte, sono più clementi di quanto sembrino.",
		"La paura rimanda la gente a casa viva. Ho chiuso più litigi spaventando qualcuno che con qualunque cosa luminosa, e dopo nessuno ha avuto bisogno di cure.",
	},
	["cls.priest.muse.w30.umbra.009"] = {
		"La gente confonde le mie arti scure con quelle di uno stregone. Lo stregone stringe patti con cose venute da altrove. La mia ombra sono solo io, piegato in una forma che non amo granché.",
		"Nella mia ombra non c'è nessun demone, checché ne bisbiglino nei villaggi. Nessuno me la presta. È mia, il che per certi versi è peggio e per altri meglio.",
	},
	["cls.priest.muse.w30.umbra.010"] = {
		"Per scagliare un pensiero tanto forte da ferire, devo prima tenerlo intero. È il momento più immobile di tutto il gesto, e l'unico di cui vado {g:fiero|fiera}.",
		"Prima che un pensiero possa colpire qualcuno, devo immaginarlo per intero, come un tagliapietre vede la pietra prima dello scalpello. Il colpo è facile. Il vedere no.",
	},
	["cls.priest.muse.w30.umbra.011"] = {
		"L'urlo che svuota una folla è l'unica parola scura che non finge di essere gentile. Per questo, un poco, la rispetto.",
		"Di tutto ciò che so, il grido che mette in fuga la gente è la cosa più onesta. Non pretende mai di essere a fin di bene.",
	},
	["cls.priest.muse.w30.umbra.012"] = {
		"Posso spianare la rabbia di una creatura a un tiro di sasso. Su di me, quel trucco non mi è mai riuscito.",
		"C'è una parola sommessa che placa un animale furioso o un uomo fuori di sé. Chissà perché, non funziona mai sul sacerdote che la pronuncia.",
	},
	["cls.priest.muse.w30.umbra.013"] = {
		"C'è una parola scura che brucia le riserve di chi usa la magia. Di tutto ciò che ho imparato, è quella che somiglia di più a un furto.",
		"Prosciugare il potere di qualcun altro somiglia a rovesciare l'ultima acqua di un viandante su una strada arsa. Funziona. Non mi piace chi sono mentre funziona.",
	},
	["cls.priest.muse.w30.umbra.014"] = {
		"Quando lascio andare qualcuno che ho tenuto con la mente, la prima cosa che guarda sono sempre le sue mani. Lo faccio anch'io, dopo, quando nessuno mi vede.",
		"Nell'istante in cui rilascio un corpo preso in prestito, il suo padrone si fissa le dita come per contarle. A me è capitato di fare lo stesso.",
	},
	["cls.priest.muse.w30.umbra.015"] = {
		"Non ora. Seduta.",
		"Verrà il tuo turno. Forse. A cuccia.",
		"Giù. Non è ancora il momento tuo.",
	},
	["cls.priest.muse.w30.umbra.016"] = {
		"È un'arte oscura rispettabilissima. Il certificato dell'addestramento ce l'ho da qualche parte.",
		"Arti oscure, tutto in regola. Non fare quella faccia.",
	},
	["cls.priest.muse.w30.umbra.017"] = {
		"La paura costa poco a crearla e tanto a riprendersela. Ricordatevelo, chiunque stia ascoltando.",
		"Spaventare qualcuno costa una parola. Tranquillizzarlo, una stagione.",
	},
	["cls.priest.muse.w30.umbra.018"] = {
		"Io non leggo le menti. Leggo le facce. Le arti della mente sono per le emergenze, e questa non lo è.",
		"Le arti della mente servono per i guai veri. Indovinare chi ha mangiato l'ultimo biscotto non rientra.",
	},
	["cls.priest.muse.w30.umbra.019"] = {
		"C'è una domanda sull'ombra che non mi permetto: fin dove arriva, in fondo? Il pericolo è la curiosità, non il buio.",
		"Non ho mai provato a toccare il fondo della metà scura. Non mi ferma la paura. Mi ferma sapere quanto mi piacerebbe cercarlo.",
	},
	["cls.priest.muse.w30.umbra.020"] = {
		"Riconosco la mia paura dagli stessi segni che cercherei in un nemico: le spalle che salgono, lo sguardo che va alle uscite. Essere così leggibile fa abbassare la cresta.",
		"Addestrarsi all'ombra vuol dire imparare come la paura si vede addosso a qualcuno. Lo scherzo crudele è che ora la vedo anche su di me, ogni volta.",
	},
	["cls.priest.muse.w30.umbra.021"] = {
		"Gli istruttori dicono che la prima regola delle arti della mente è quella che nessuno può far rispettare: mai su chi non può rispondere. La impongo a me, ed è l'unico modo in cui funziona.",
		"Una sola legge, nelle arti della mente, che nessuna scuola può sorvegliare: lascia stare gli indifesi. L'unico guardiano che ho sono io.",
	},
	["cls.priest.muse.w30.umbra.022"] = {
		"L'ombra ha una consistenza, se ci badi: secca, come carta vecchia sfregata tra le dita. Il sacro è più liscio. Non saprei dire perché lo noto.",
		"Per me le arti scure sono come cenere sotto il pollice, fine e asciutta. Quelle luminose come acqua. Nessun altro le descrive così, quindi forse è solo una cosa mia.",
	},
	["cls.priest.muse.w30.umbra.023"] = {
		"Il dono più strano delle arti scure: ho meno paura della gente spaventata. So cosa le succede dentro, e di rado c'entro io.",
		"Quando hai imparato come si fabbrica la paura, uno sconosciuto atterrito smette di allarmarti. È solo qualcuno con un brutto pensiero incastrato sulla soglia.",
	},
	["cls.priest.muse.w30.umbra.024"] = {
		"Una parola scura non lascia ferite da guardare. Niente bruciature, niente tagli, nulla che un guaritore possa indicare dopo. Mi accorgo di desiderare che ci sia qualcosa da indicare.",
		"Il male fatto con l'ombra non si vede. Dovrebbe renderlo il più mite. Non lo sembra. Sembra solo non registrato da nessuna parte.",
	},
	["cls.priest.muse.w30.umbra.025"] = {
		"Certe scuole pretendono che le arti scure le insegni il sacerdote più mite che hanno. È la regola più sensata che abbia sentito, e la più difficile da rispettare con il personale che c'è.",
		"I maestri d'ombra più saggi che ho conosciuto erano tutti persone mitissime. Queste arti sembrano scegliersi gli insegnanti come i fiumi gli argini: secondo ciò che non cede.",
	},
	["cls.priest.muse.w30.umbra.026"] = {
		"Certi istruttori non insegnano l'ombra a un accolito che la chiede con troppo entusiasmo. Insegnano prima ai riluttanti. Io ero tra loro. Ancora non so se sia bastato.",
		"Gli allievi impazienti devono aspettare le lezioni scure; gli esitanti vengono ammessi prima. Il ragionamento regge. Mi turba però quanto in fretta io abbia smesso di esitare.",
	},
	["cls.priest.muse.w30.umbra.027"] = {
		"L'ombra ascolta in modo splendido. Dà ragione a tutto ciò che provo, ed è proprio per questo che è una pessima compagnia.",
		"Mai una volta la metà scura mi ha contraddetto. Ogni rancore, ogni broncio, annuisce. Ho avuto amici migliori che discutevano di più.",
	},
	["cls.priest.muse.w30.umbra.028"] = {
		"Una mente è più difficile da colpire quando è occupata da qualcosa che ama. Gli istruttori d'ombra lo insegnano come tattica. Io lo tengo come conforto.",
		"Le menti piene di qualcosa a cui tengono sono bersagli scarsi: la paura ci scivola sopra. Strano impararlo come arma, e bello saperlo come persona.",
	},
	["cls.priest.muse.w30.umbra.029"] = {
		"sfoglia un manuale d'addestramento fino in fondo, dove stanno le lezioni più scure, e le legge con la schiena ben dritta, come per non mettersi a proprio agio.",
		"apre un vecchio manuale agli ultimi capitoli, quelli dell'ombra, e legge senza appoggiarsi, i gomiti stretti, come un ospite che non ha intenzione di fermarsi.",
	},
	["cls.priest.muse.w30.umbra.030"] = {
		"si fa del tutto immobile, quell'immobilità particolare che insegnano gli istruttori dell'ombra, capace di diventare spaventosa in un attimo e che, per ora, non lo diventa.",
		"si assesta in una calma inquietante, perfettamente composta, quel genere di quiete che fa voltare due volte gli animali vicini.",
	},
	["cls.priest.muse.w30.umbra.031"] = {
		"legge una pagina sulla paura con la fronte aggrottata di un medico che studia una malattia di cui, guarda caso, soffre in prima persona.",
		"studia un passo sul terrore e sui suoi usi, un dito che scorre piano sotto ogni riga, con l'attenzione guardinga di chi consulta la mappa di una terra già nota.",
	},
	["cls.priest.muse.w30.umbra.032"] = {
		"traccia una breve tacca sul retro della copertina di un libro consunto, poi resta a guardare la fila di segni senza contarli.",
		"aggiunge un'altra lineetta a una colonna di segni a inchiostro sul retro di una copertina, e chiude il libro prima che la colonna si possa leggere.",
	},
	["cls.priest.muse.w30.umbra.033"] = {
		"Tengo il conto delle volte in cui ho allungato la mano verso l'ombra e ho scelto altro. Non è un conto lungo. È un conto onesto.",
		"Tengo un conteggio privato: ogni volta che la metà scura era la risposta facile e non l'ho presa. Certe settimane non si muove affatto.",
	},
	["cls.priest.muse.w30.umbra.034"] = {
		"mormora una sola parola scura, così piano da essere quasi nulla, e subito dopo una luminosa, come chi posa un peso per parte su una bilancia.",
		"dice qualcosa sottovoce, una parola dal tono duro e una dal tono dolce, e sembra {g:soddisfatto|soddisfatta} che si annullino a vicenda.",
	},
	["cls.priest.muse.w30.umbra.035"] = {
		"stira con le dita una piega della manica, poi un'altra: la piccola disciplina pignola di chi tiene a bada qualcosa di più grande.",
		"liscia ogni piega della veste con calma, una dopo l'altra, come se l'ordine di fuori potesse attaccarsi anche dentro.",
	},
	["cls.priest.muse.w30.umbra.036"] = {
		"si tira il cappuccio un poco in avanti, poi lo spinge di nuovo indietro, in bilico tra nascondersi e farsi vedere.",
		"abbassa il cappuccio, fissa il terreno per un momento, poi lo solleva dal viso con un gesto piccolo e deciso.",
	},
	["cls.priest.muse.w30.umbra.037"] = {
		"guarda a lungo una mano, poi l'altra, come se appartenessero a due colleghi che nessuno ha mai presentato.",
		"osserva il dorso della sinistra, poi della destra, piano, con l'interesse cortese di chi conosce due estranei nello stesso momento.",
	},
	["cls.priest.muse.w30.umbra.038"] = {
		"siede con gli occhi socchiusi, le labbra che scorrono a turno due brevi elenchi, il secondo tenuto ben più corto del primo.",
		"conta qualcosa sulle dita, prima di una mano e poi dell'altra, e aggrotta la fronte quando la seconda finisce prima.",
	},
	["cls.priest.muse.w30.umbra.039"] = {
		"Io e l'ombra abbiamo un accordo. Lei si comporta bene, e io fingo di non accorgermene quando non lo fa.",
		"Fra me e la metà scura c'è una tregua. Per lo più regge.",
	},
	["cls.priest.muse.w30.umbra.040"] = {
		"Quello che l'ombra mi ha insegnato sul dolore lo uso ogni volta che consolo qualcuno: dove si nasconde, come mente, cosa lo fa gridare. Imparato per nuocere, tenuto per pietà.",
		"Ho studiato l'anatomia della sofferenza per infliggerla. Quella stessa mappa la uso molto più spesso per accompagnare qualcuno fuori.",
	},
	["cls.priest.muse.w30.umbra.041"] = {
		"Gli osti credono sempre che il sacerdote nell'angolo stia pregando. Metà delle volte sto solo provando qualcosa di poco gentile per il prossimo scontro. L'altra metà, conto le travi del soffitto.",
		"La gente vede un sacerdote silenzioso e pensa alla santità. A volte lo è. A volte sto cercando quale parola scura stia meglio addosso a un bandito.",
	},
	["cls.priest.muse.w30.umbra.042"] = {
		"L'ombra è più svelta quando ho addosso la stanchezza, ed è un disegno pessimo. Chiunque abbia ordinato le arti così aveva un senso dell'umorismo che non condivido.",
		"Quando sono allo stremo, la metà luminosa arriva piano e quella scura subito. Ho imparato a trattare la mia stanchezza come una porta lasciata aperta.",
	},
	["cls.priest.muse.w30.umbra.043"] = {
		"Non nascondo la metà scura a chi viaggia con me. La nomino senza giri di parole. Una cosa detta apertamente perde gran parte del suo appetito.",
		"A chi me lo chiede dico che uso l'ombra. I segreti la nutrono. Dirlo ad alta voce la affama un poco.",
	},
	["cls.priest.muse.w30.umbra.044"] = {
		"Disciplina, la chiamavano gli istruttori. Intendevano: ne avrai voglia, e non lo farai, e succederà mille volte senza un applauso.",
		"La moderazione è la mia abilità meno ammirata. Nessuno mi ha mai ringraziato per la paura che non ho causato.",
	},
	["cls.priest.muse.w30.umbra.045"] = {
		"Gli insegnamenti più antichi non fanno storie sulle arti scure. Le sistemano accanto a quelle luminose, con semplicità, come due cassetti di una stessa cassapanca. L'allarme l'hanno aggiunto sacerdoti più recenti.",
		"Risali abbastanza indietro e le lezioni d'ombra sono lezioni e basta, poste accanto a quelle sacre senza avvertimenti a margine. La paura è venuta dopo.",
	},
	["cls.priest.muse.w30.umbra.046"] = {
		"Spaventare un lupo è facile. Spaventare un'oca? Non mi è mai riuscito. Non c'è riuscito nessuno.",
		"Non esiste arte oscura che funzioni su un'oca.",
	},
	["cls.priest.muse.w30.umbra.047"] = {
		"La metà scura è brava con le fini e inutile con gli inizi. Sa fermare una lotta, spezzare un coraggio, chiudere una lite. Non ha mai cominciato niente che valesse la pena avere.",
		"L'ombra conclude: è tutto il suo talento. Qualunque cosa voglia cominciare, devo cominciarla con l'altra metà.",
	},
	["cls.priest.muse.w30.umbra.048"] = {
		"Con il sacro mi sfinisco come dopo una lunga camminata; con l'ombra, come dopo una lunga discussione. Preferisco camminare.",
		"Dopo il lavoro luminoso la stanchezza mi resta nelle gambe, per così dire. Dopo quello scuro mi resta nell'umore. Solo il primo si aggiusta con una tazza d'acqua.",
	},
	["cls.priest.muse.w30.umbra.049"] = {
		"Una mente che ho spaventato resta un po' spaventata da me per sempre. L'ho visto negli occhi di gente terrorizzata per un attimo soltanto, stagioni dopo.",
		"La paura che poso su qualcuno se ne va quando l'attimo finisce. Il ricordo di chi l'ha posata no.",
	},
	["cls.priest.muse.w30.umbra.050"] = {
		"guarda una mosca percorrere tutta la manica e la lascia del tutto in pace, con una strana aria di contegno.",
		"lascia che un insetto minuscolo passeggi sul dorso della sua mano, immobile, come a concedergli un salvacondotto.",
	},
	["cls.priest.muse.w30.umbra.051"] = {
		"prova a mezza voce una parola bassa e sgradevole, si interrompe e si schiarisce la gola, come per sciacquarne via il sapore.",
		"borbotta qualcosa di aspro e sommesso, un attimo appena, poi deglutisce con una smorfia, come chi ha morso un frutto acerbo.",
	},
	["cls.priest.muse.w30.umbra.052"] = {
		"punta uno sguardo fermo e duro su un punto a mezza distanza, quella fissità senza battere ciglio che si impara nelle lezioni d'ombra, poi la lascia andare e sembra soltanto {g:stanco|stanca}.",
		"si esercita in quello sguardo piatto e illeggibile che spaventa la gente, lo tiene puntato sul nulla per un momento e lo abbandona con evidente sollievo.",
	},
	["cls.priest.muse.w30.umbra.053"] = {
		"chiude un libro su un capitolo dedicato alla paura, un dito lasciato dentro a tenere il segno, e resta a lungo senza decidere se proseguire.",
		"chiude un volume consunto a metà di una lezione sul terrore, un polpastrello ancora a tenere il punto, e si mette a guardare la copertina.",
	},
	["cls.priest.muse.w30.vigil.001"] = {
		"Le ultime parole non sono quasi mai sagge. Un debito da saldare, una capra da sfamare, una lamentela sulla minestra. Annuisco come se fossero sagge. Per qualcuno, più avanti, lo saranno.",
		"Chi muore non fa discorsi. Chiede se il cancello è chiuso, e io tratto quella domanda come la più importante del mondo.",
	},
	["cls.priest.muse.w30.vigil.002"] = {
		"Certi morenti aspettano che arrivi un figlio. Altri aspettano che la stanza si svuoti, e se ne vanno proprio quando tutti escono a prendere il pane. Avverto le famiglie di questo secondo tipo.",
		"Dico ai parenti che potrebbe succedere mentre sono fuori a prendere l'acqua, e che non vorrà dire che hanno mancato. Succede così più spesso di quanto credano.",
	},
	["cls.priest.muse.w30.vigil.003"] = {
		"I morenti mi chiedono cosa c'è dall'altra parte, come se ai sacerdoti dessero una mappa. Dico la verità: non lo so, e resterò qui mentre lo scoprono.",
		"«Cosa c'è, di là?» chiedono, e si aspettano che un sacerdote risponda. «Non lo so» è una risposta povera, e l'unica onesta che ho. Per compensare, stringo un po' di più la mano.",
	},
	["cls.priest.muse.w30.vigil.004"] = {
		"Quelli che ho richiamato indietro non mi raccontano quasi niente di dove sono stati. Di solito vogliono un sorso d'acqua e i loro stivali. Lo trovo stranamente rassicurante.",
		"Nessuno di quelli che ho riportato indietro ha mai descritto l'altra sponda. Aggrottano la fronte, come davanti a una parola sulla punta della lingua, e poi chiedono cosa si sono persi.",
	},
	["cls.priest.muse.w30.vigil.005"] = {
		"I morenti mi affidano messaggi per persone che non incontrerò mai. Li tengo su un foglio piegato, e quando la strada passa di là, busso.",
		"Un messaggio da un letto di morte pesa più di qualunque altra cosa nello zaino. Lo porto finché non è consegnato, per quanto lunga sia la strada.",
	},
	["cls.priest.muse.w30.vigil.006"] = {
		"Mai promettere a chi muore qualcosa che non puoi fare. Ti crede, e non ci sarà per perdonarti.",
		"Le promesse fatte a un capezzale non si ritrattano. Fanne poche, e piccole abbastanza da mantenerle.",
	},
	["cls.priest.muse.w30.vigil.007"] = {
		"chiude piano le dita, poi le riapre, come ricordando il modo in cui una mano allenta la presa proprio alla fine.",
		"volta una mano col palmo in su e la osserva: la mano che ne ha tenute molte altre mentre lasciavano andare.",
	},
	["cls.priest.muse.w30.vigil.008"] = {
		"Nessuno mi aveva avvertito che alla fine una mano si fa più pesante, non più leggera. Me ne accorgo prima di tutti, e per il momento taccio.",
		"Verso la fine la stretta cambia. Non più debole, proprio: più pesante, come se la mano avesse deciso di riposare nella mia per sempre.",
	},
	["cls.priest.muse.w30.vigil.009"] = {
		"Di solito la famiglia lo sa prima che io lo dica. La stanza cambia suono. Le mie parole confermano soltanto quello che tutti hanno già sentito.",
		"Quando è finita c'è un silenzio particolare. Non devo mai annunciarlo. Devo solo smettere di fingere di non averlo sentito.",
	},
	["cls.priest.muse.w30.vigil.010"] = {
		"Restare immobili per ore accanto a un letto è un'arte. Le ginocchia, la schiena, la smania di mettere in ordine. Gli istruttori non la mettono mai alla prova, ed è metà della vocazione.",
		"Una buona sedia da veglia scricchiola una volta quando ti siedi, e poi mai più. Ho imparato a essere un peso silenzioso.",
	},
	["cls.priest.muse.w30.vigil.011"] = {
		"I guaritori dicono che l'udito è l'ultima cosa ad andarsene. Così continuo a parlare a chi non può rispondere: le notizie semplici, chi è passato, che il pane è lievitato.",
		"Parla ai morenti come se sentissero ogni parola, dice la regola dei guaritori, perché forse è così. Non ho mai detto a un capezzale niente che mi dispiacerebbe far sentire.",
	},
	["cls.priest.muse.w30.vigil.012"] = {
		"La cosa più difficile a un capezzale è tacere. Ogni silenzio chiede di essere riempito, e quasi ogni riempitivo lo peggiora.",
		"Le stanze silenziose mi tentano a riempirle di conforto. Lascio invece che sia il silenzio a farlo. Lo fa meglio di me.",
	},
	["cls.priest.muse.w30.vigil.013"] = {
		"Se mai mi troverai accanto al tuo letto, non scusarti di trattenermi. È lì che sceglierei di stare.",
		"Le buone maniere al capezzale? Le mie sono semplici. Mi siedo, resto, non faccio discorsi.",
	},
	["cls.priest.muse.w30.vigil.014"] = {
		"Quando lavo i morti, spiego loro cosa sto facendo: ora il braccio, l'altra mano, un po' d'acqua sul viso. Lo faccio per me quanto per loro. Forse di più.",
		"Parlo ai morti mentre li lavo. Spiegare ogni gesto mantiene il lavoro gentile, e mi impedisce di avere fretta.",
	},
	["cls.priest.muse.w30.vigil.015"] = {
		"C'è un'ora o due per chiudere gli occhi e distendere le membra prima che il corpo si irrigidisca. È il sapere meno poetico che possiedo, e le famiglie ne sono grate.",
		"Comporre un morto è una corsa contro la rigidità, condotta con garbo. Gli occhi, la mascella, le mani: in quest'ordine.",
	},
	["cls.priest.muse.w30.vigil.016"] = {
		"strappa una striscia pulita dal bordo di un vecchio panno e la arrotola stretta, una di quelle che servono a legare la mascella quando si compone un morto, e la mette via per quando servirà.",
		"controlla che nello zaino ci sia ancora un rotolo di lino pulito, quello semplice che si tiene per i morti, e richiude la falda.",
	},
	["cls.priest.muse.w30.vigil.017"] = {
		"Prima si tolgono gli anelli, prima che le dita si gonfino, e si mettono subito nelle mani della famiglia, non su un tavolo. I tavoli perdono le cose; il lutto ne perde di più.",
		"Anelli, spille, una ciocca di capelli se la vogliono. Le piccole cose vanno alla famiglia prima di tutto il resto, e le conto due volte.",
	},
	["cls.priest.muse.w30.vigil.018"] = {
		"Le famiglie portano sempre la camicia buona, e non va più bene. Un coltello, qualche spillo, e al funerale nessuno se ne accorge.",
		"I vestiti per la sepoltura sono sempre troppo stretti o troppo eleganti. Li faccio cadere bene. Nessuno dovrebbe essere sepolto dentro una discussione.",
	},
	["cls.priest.muse.w30.vigil.019"] = {
		"Ogni popolo si prende cura dei suoi morti a modo suo: chi li brucia, chi li seppellisce, chi prima li veglia a lungo. Chiedo prima di toccare qualsiasi cosa. È l'unico rito che appartiene alla famiglia, non a me.",
		"Prima di toccare un morto chiedo come si usa in quella casa. Acqua o olio, sudario o cappotto buono, rivolto a oriente o no. Le supposizioni feriscono i vivi.",
	},
	["cls.priest.muse.w30.vigil.020"] = {
		"Scavare fosse non è compito di un sacerdote. Strano quante volte un sacerdote finisca con la pala in mano.",
		"Nessuno ti consacra per scavare. Eppure, se il becchino è ubriaco e la terra è dura, via la tunica.",
	},
	["cls.priest.muse.w30.vigil.021"] = {
		"Molta gente non lascia mai solo un corpo prima della sepoltura: qualcuno deve restargli accanto. Quando nessun altro se la sente, la sedia la prende il sacerdote. I morti sono una compagnia tranquilla.",
		"Vegliare i morti prima della sepoltura è il lavoro più calmo che conosca. Nessuno ha bisogno di niente. Controllo solo che la candela non combini sciocchezze.",
	},
	["cls.priest.muse.w30.vigil.022"] = {
		"Intorno a un capezzale le famiglie raccontano storie, e prima o poi qualcuno ride e poi mi guarda inorridito. Rido anch'io. A chi sta morendo, di solito, è la parte che piace di più.",
		"Ridere in una stanza dove qualcuno muore non è mancare di rispetto. È la famiglia che ricorda chi c'è in quel letto. A volte comincio io.",
	},
	["cls.priest.muse.w30.vigil.023"] = {
		"Ho scritto più lettere per i morenti che per me. Loro dettano, io scrivo, e non correggo mai l'ortografia del loro affetto.",
		"Quando scrivo la lettera di un uomo che muore, metto esattamente quello che dice, errori compresi. La famiglia vorrà le sue parole, non le mie.",
	},
	["cls.priest.muse.w30.vigil.024"] = {
		"Nella maggior parte dei casi, chi muore è la persona più calma della stanza. Dedico più cure a quelli in piedi.",
		"Quando arrivo, chi sta morendo di solito ha già fatto pace. Sono i cugini sulla porta ad avere bisogno del sacerdote.",
	},
	["cls.priest.muse.w30.vigil.025"] = {
		"Alcuni vogliono andarsene da soli. Mandano fuori tutti, sacerdote compreso, e io aspetto dietro la porta con le mani in grembo. È comunque una veglia.",
		"Quando chi muore chiede di restare solo, esco. Mi siedo sul gradino fuori e continuo la veglia da lì. La distanza non la annulla.",
	},
	["cls.priest.muse.w30.vigil.026"] = {
		"Posso richiamare chi è caduto in combattimento. Non posso richiamare una vecchia a cui sono semplicemente finiti i giorni. Le famiglie non sempre capiscono perché, e io non sempre riesco a spiegarlo.",
		"La preghiera che riporta indietro i caduti non ha mai risposto per una morte arrivata piano, alla fine di una lunga vita. Lì ho smesso di provarci. Resto, invece.",
	},
	["cls.priest.muse.w30.vigil.027"] = {
		"Poter richiamare alcuni morti rende più duri gli altri. «L'hai fatto per il soldato», mi dicono. «Perché non per lei?» Non ho risposte che servano.",
		"Il dono di richiamare ha un lato crudele: tutti sanno che esiste. Ogni tomba che non posso aprire diventa una domanda puntata contro di me.",
	},
	["cls.priest.muse.w30.vigil.028"] = {
		"Alcuni esitano un momento prima di rispondere al richiamo. Non chiedo mai cosa stessero soppesando, dall'altra parte.",
		"Quando richiamo un caduto c'è sempre una pausa prima che torni. Breve, ma abbastanza lunga da chiedermi se sceglierà di farlo.",
	},
	["cls.priest.muse.w30.vigil.029"] = {
		"La preghiera per i caduti ha bisogno di qualcosa in cui richiamarli. Un corpo perso nell'acqua profonda o nel fuoco è oltre ogni parola che conosco.",
		"Posso richiamare solo chi giace a portata di mano. Gli annegati e gli arsi si piangono alla vecchia maniera, anche dai sacerdoti.",
	},
	["cls.priest.muse.w30.vigil.030"] = {
		"La prima domanda di chi richiamo è quasi sempre «quanto tempo?». La risposta onesta, di solito, è qualche minuto. Non sembrano mai minuti, né a loro né a me.",
		"«Quanto è durato?» Pochi minuti, rispondo. Mi guardano come se avessi detto anni.",
	},
	["cls.priest.muse.w30.vigil.031"] = {
		"Sapere che certe morti si possono annullare mi ha insegnato a trattare con più cura quelle che non si possono. Con quelle resto più a lungo.",
		"Alcune morti posso disfarle, la maggior parte no. Questa differenza mi ha insegnato a maneggiare con molta delicatezza la parola «definitivo».",
	},
	["cls.priest.muse.w30.vigil.032"] = {
		"Non conosco ancora la preghiera per richiamare i caduti. Gli istruttori dicono che arriverà. Fino ad allora, per i morti ho solo le preghiere che si recitano su di loro.",
		"Richiamare qualcuno non è ancora alla mia portata. Per ora, quando qualcuno cade, posso solo chiudergli gli occhi e restare. Mi sta insegnando qualcosa che l'altra preghiera forse non insegnerebbe.",
	},
	["cls.priest.muse.w30.vigil.033"] = {
		"si raccoglie in un'immobilità che sembra molto esercitata, le mani intrecciate in grembo: la postura di chi è abituato a vegliare accanto a un letto.",
		"per un po' non muove un muscolo, la schiena diritta, come chi ha passato molte ore a fare compagnia a qualcuno alla fine.",
	},
	["cls.priest.muse.w30.vigil.034"] = {
		"chiude il libro con due dita, lentamente, con lo stesso gesto senza fretta che si usa per chiudere un paio d'occhi che non si riapriranno.",
		"abbassa la copertina di un libro consumato con un tocco lieve e attento, come si abbassano le palpebre a un capezzale.",
	},
	["cls.priest.muse.w30.vigil.035"] = {
		"mette da parte due monete di rame in una tasca separata, lontano dalle altre, come certa gente fa in vista di una sepoltura.",
		"tiene una monetina separata dalle altre, di quelle che alcune famiglie mettono in mano ai morti, e ogni tanto la tocca senza tirarla fuori.",
	},
	["cls.priest.muse.w30.vigil.036"] = {
		"Chiedete al morente cosa vuole. Non ai cugini. Mai ai cugini.",
		"Decide chi è nel letto, non i parenti. Lo ripeterò a chiunque mi ascolti.",
	},
	["cls.priest.muse.w30.vigil.037"] = {
		"Quando toccherà a me, discorsi brevi. Qualcuno racconti una barzelletta pessima. Non chiedo altro.",
		"Al mio letto di morte nessuno dica «è stata una bella vita». Dicano com'è stata davvero.",
	},
	["cls.priest.muse.w30.vigil.038"] = {
		"I soldati che muoiono chiedono se la linea ha tenuto. Dico quello che so, e se non lo so, lo dico. Si accorgono quando un sacerdote tira a indovinare.",
		"Un soldato alla fine vuole sapere che la battaglia non è stata inutile. Non sempre posso prometterlo. Posso promettere che qualcuno ricorderà il suo nome.",
	},
	["cls.priest.muse.w30.vigil.039"] = {
		"Dopo una morte trovo sempre un piccolo lavoro prima di andarmene: spazzare il gradino, riempire la brocca. Le mani hanno bisogno di un compito vivo prima di potersi fermare.",
		"Quando è finita faccio sempre una cosa normale, in quella casa, qualcosa senza dolore dentro. Portare la legna va bene. Anche sbucciare una rapa.",
	},
	["cls.priest.muse.w30.vigil.040"] = {
		"liscia il davanti della tunica con entrambi i palmi, lo stesso gesto con cui si distende una coperta su qualcuno che non si muoverà più.",
		"passa una mano piatta su una piega di stoffa, lisciandola come si liscia un lenzuolo per l'ultima volta.",
	},
	["cls.priest.muse.w30.vigil.041"] = {
		"dispiega un foglio sgualcito, pieno di messaggi scritti da mani diverse, ne legge una riga e lo ripiega con cura.",
		"controlla il foglio piegato infilato sotto la copertina del libro, quello dei messaggi non ancora consegnati, e lo rimette esattamente dov'era.",
	},
	["cls.priest.muse.w30.vigil.042"] = {
		"si ferma a metà di un passo senza motivo apparente, la testa inclinata, come chi veglia un malato e ascolta se il silenzio della stanza cambia.",
		"si immobilizza e ascolta il nulla, la vecchia abitudine da capezzale di cogliere un cambiamento nel silenzio di qualcuno.",
	},
	["cls.priest.muse.w30.vigil.043"] = {
		"tira giù le maniche lentamente, prima una e poi l'altra, come si fa uscendo da una casa dove qualcuno è appena morto.",
		"abbottona i polsini con grande cura, un piccolo gesto di chiusura, come alla fine di una lunga veglia.",
	},
	["cls.priest.muse.w30.vigil.044"] = {
		"pronuncia piano un nome, a nessuno, una volta sola, poi lo lascia andare, come certi fanno alla fine di una veglia.",
		"dice un solo nome, a voce bassissima, e annuisce come se qualcuno avesse risposto.",
	},
	["cls.priest.muse.w30.vigil.045"] = {
		"Tra i guaritori si dice «una buona morte»: lenzuola pulite, niente dolore, le persone giuste vicino. Ai giovani suona lugubre. Per certi è il massimo che io possa dare.",
		"A volte il meglio che posso fare non è una guarigione ma una buona fine. Lino pulito, una stanza tranquilla, nessuno che grida. Ho smesso di chiamarlo fallimento.",
	},
	["cls.priest.muse.w30.vigil.046"] = {
		"Si dice che i morti sembrino addormentati. Non è vero. Sembrano assenti, come una casa svuotata dei mobili. Non correggo mai nessuno.",
		"«Sereno», dicono le famiglie guardando il viso. Le lascio dire. Io vedo una cosa più semplice: in casa non c'è nessuno, e la porta è stata chiusa con garbo.",
	},
	["cls.priest.muse.w30.vigil.047"] = {
		"A un capezzale mi chiedono dell'aldilà, del testamento e del prezzo di una bara. Non me ne intendo di nessuna delle tre cose.",
		"Ai capezzali al sacerdote fanno ogni domanda. Dove vanno i morti, se la mucca si può vendere, se il cugino imbroglia. Su una sola ho qualche competenza.",
	},
	["cls.priest.muse.w30.vigil.048"] = {
		"Un sacerdote va a tutti i funerali e a nessuno si concede il lutto. Il mio arriva dopo, negli intervalli, per qualcosa di piccolo come una tazza presa in prestito.",
		"Quando la famiglia è tornata a casa, mi prendo qualche minuto per il morto. Nessuno lo vede, ed è proprio questo il punto.",
	},
	["cls.priest.muse.w30.vigil.049"] = {
		"La morte è paziente. Anch'io. Da qui il rispetto reciproco.",
		"Io e la morte abbiamo un accordo: lei non mette fretta a me, io non metto fretta a lei.",
	},
	["cls.priest.muse.w30.vigil.050"] = {
		"La morte è quasi sempre ordinaria. Un fruscio di lenzuola, una mano che si ferma, una mosca sul davanzale. La solennità che la gente si aspetta non arriva quasi mai.",
		"Nei racconti la morte arriva con un discorso. Nelle stanze vere arriva tra un cucchiaio e l'altro, e per un momento nessuno se ne accorge.",
	},
	["cls.priest.muse.w30.vigil.051"] = {
		"I vecchi se ne vanno come una lampada che si spegne piano. I giovani come una tazza che cade. Capisco in che stanza sto entrando prima che qualcuno parli.",
		"Niente nell'addestramento prepara alle bare piccole. Per loro faccio gli stessi gesti semplici, solo più lentamente.",
	},
	["cls.priest.muse.w30.vigil.052"] = {
		"Una lunga veglia stanca una parte di me diversa da quella che stanca un combattimento. Le gambe stanno bene. È la pazienza che va riportata a casa a braccia.",
		"Dopo aver vegliato un morente cammino a lungo prima di parlare con qualcuno. Le parole hanno bisogno di tempo per tornare normali.",
	},
	["cls.priest.muse.w30.vigil.053"] = {
		"Passando accanto a un cimitero leggo qualche nome, per abitudine. Ogni tanto qualcuno che non li ha conosciuti dovrebbe farlo.",
		"Non passo mai accanto a una fila di tombe senza leggere due o tre nomi. Non costa niente, e i morti ricevono così poche visite.",
	},
	["cls.priest.muse.w30.vigil.054"] = {
		"Alcune morti le accetto. Con altre continuo a discutere molto dopo che la fossa è stata chiusa. Fanno parte entrambe della vocazione.",
		"Non faccio pace con ogni morte. Con alcune continuo a litigare, in silenzio, per molto tempo.",
	},
	["cls.priest.muse.w30.vigil.055"] = {
		"posa una tazzina d'acqua a portata di braccio prima di sedersi, come si fa accanto a un letto, e solo allora si sistema.",
		"dispone le poche cose a portata di mano, l'acqua a sinistra e il panno a destra, nell'ordine che richiede una lunga veglia accanto a un letto.",
	},
	["cls.priest.muse.w30.vigil.056"] = {
		"fa un piccolo nodo in un pezzo di cordino e lo stringe, il nodo che si usa per chiudere un sudario, poi lo scioglie.",
		"si esercita su un pezzo di spago con un nodo piatto e ordinato, di quelli che tengono chiuso un sudario senza vedersi.",
	},
	["cls.priest.muse.w30.vigil.057"] = {
		"alza una mano come per posarla sulla spalla di qualcuno, non trova nessuno, e la riabbassa piano.",
		"allunga a metà una mano verso lo spazio vuoto accanto, la mano consolatrice di una lunga abitudine, e la ritira.",
	},
	["cls.priest.muse.w30.vigil.058"] = {
		"gratta via un po' di cera secca dall'unghia del pollice, il residuo di una candela tenuta accesa accanto a qualcuno, e la getta via.",
		"stacca dalla manica una goccia di cera vecchia, di quelle che cadono durante una lunga veglia, e la rigira tra pollice e indice.",
	},
	["cls.priest.muse.w30.wand.001"] = {
		"Una bacchetta, quando ne porto una, finisce consumata in un punto solo: dove il pollice si appoggia mentre penso.",
		"Qualunque bacchetta io porti, prima o poi le spunta una chiazza lucida vicino all'impugnatura. È il massimo che la mia mano firmi.",
		"Per quanto poco porti una bacchetta, la vernice se ne va prima dove abita il pollice.",
	},
	["cls.priest.muse.w30.wand.002"] = {
		"Tu, bastoncino, sei anche un ottimo indicatore per le mappe. Non montarti la testa.",
		"Tra una zuffa e l'altra, la bacchetta gira il tè. Non vedo perché dirlo agli incantatori.",
		"Certi giorni il lavoro migliore della bacchetta è tenere ferma una pagina mentre mangio.",
	},
	["cls.priest.muse.w30.wand.003"] = {
		"Le bacchette che portano i sacerdoti le fanno gli incantatori. Non ho mai capito quel mestiere, e invidio un po' chi sa chiudere la pazienza dentro un bastoncino.",
		"Comprare una bacchetta è una faccenda strana: ne tieni in mano una dozzina, una dopo l'altra, e aspetti quella che sembri meno di qualcun altro.",
	},
	["cls.priest.muse.w30.wand.004"] = {
		"Quando porto un bastone, cammina più di quanto combatta. Appoggiarmici lungo una strada lunga è l'uso più onesto che gli abbia trovato.",
		"Qualunque cosa io abbia in mano, bastone, mazza o poco più, finisce per reggere il mio peso quando l'attesa si allunga.",
	},
	["cls.priest.muse.w30.wand.005"] = {
		"Un guaritore con una mazza: ho sentito tutte le battute. La verità è noiosa. È semplice, non va mai affilata, e di ossa me ne intendo.",
		"C'è chi tra i sacerdoti porta una mazza e si prende delle occhiate. I vecchi sacerdoti dicono che un randello è onesto: non finge mai di essere altro.",
	},
	["cls.priest.muse.w30.wand.006"] = {
		"Se ho un pugnale alla cintura, taglia più pane e lino che altro. Soprattutto pane.",
		"Un coltellino è l'oggetto sacro più utile che conosca. Affetta il formaggio, spunta gli stoppini, divide le bende, e non ha mai chiesto di essere benedetto.",
		"Quando ho un pugnale al fianco, apre più lettere che altro. Intendo mantenere il conto così.",
	},
	["cls.priest.muse.w30.wand.007"] = {
		"Ogni volta che faccio lo zaino discuto a lungo su quale libro lasciare. Perdo sempre, e me li porto tutti.",
		"I libri sono la cosa più pesante che un sacerdote possieda, e l'unica a cui nessuno di loro rinuncia. Chiedetelo a un mulo da soma.",
	},
	["cls.priest.muse.w30.wand.008"] = {
		"trova una foglia pressata tra due pagine di un libricino, la osserva un momento e la richiude dentro senza commenti.",
		"volta una pagina e ne scivola fuori un fiore secco; lo afferra al volo, lo guarda un po' e lo rimette esattamente dov'era.",
	},
	["cls.priest.muse.w30.wand.009"] = {
		"Il libro su cui studio è stato di qualcun altro, prima. Le sue note litigano con le mie a margine, e certi giorni vincono loro.",
		"I vecchi libri di preghiera arrivano con dentro una vecchia calligrafia. Non ho mai conosciuto chi ha sottolineato metà di questo, ma so cosa temeva.",
	},
	["cls.priest.muse.w30.wand.010"] = {
		"accorcia lo stoppino di una candela tra due dita inumidite, e la fiamma si raddrizza come riconoscente.",
		"spunta con un'unghia uno stoppino che fuma, aspetta che la fiamma si calmi e le fa un cenno, come a un allievo che finalmente ha ascoltato.",
	},
	["cls.priest.muse.w30.wand.011"] = {
		"Certi sacerdoti misurano le preghiere con una candela: un dito di cera, e poi in piedi, qualunque cosa resti da dire.",
		"Una tacca incisa su una candela è l'orologio più antico che gli accoliti conoscano. Si prega finché la fiamma non ci arriva, poi si va a fare qualcosa di utile.",
	},
	["cls.priest.muse.w30.wand.012"] = {
		"Ho cera sulla manica, cera sul libro, cera sotto un'unghia. Non ricordo di aver acceso tante candele.",
		"In questo mestiere la cera finisce dappertutto. Ne ho trovato gocce in posti dove nessuna candela è mai stata.",
		"Gratto via la cera dalle pagine con l'unghia, e un po' d'inchiostro se ne va con lei. Ogni mio libro ha queste piccole cicatrici chiare.",
	},
	["cls.priest.muse.w30.wand.013"] = {
		"Le candele di sego puzzano e fanno fumo, quelle di cera d'api costano un patrimonio. Io prego al sego e fingo che l'odore sia umiltà.",
		"Una buona candela di cera d'api è il mio unico lusso. Alle preghiere non importa, ai miei occhi parecchio.",
	},
	["cls.priest.muse.w30.wand.014"] = {
		"Leggere una scrittura minuta a una fiamma scarsa mi è costato più vista di qualunque zuffa. Tengo la pagina ogni stagione un po' più lontana.",
		"Ultimamente mi cedono gli occhi prima delle ginocchia. Troppe pagine, e una fiamma troppo fioca per leggerle.",
	},
	["cls.priest.muse.w30.wand.015"] = {
		"ricuce il dorso allentato di un libricino con il filo della veste, piano e con cura, come se potesse sentire l'ago.",
		"avvolge in una striscia di stoffa un libro la cui copertina si è arresa, e lo lega come un pacco.",
	},
	["cls.priest.muse.w30.wand.016"] = {
		"Ricopiare a mano una preghiera è lento e noioso, ed è l'unico modo in cui ne abbia mai imparata davvero una.",
		"Gli accoliti ricopiano testi finché il polso non gli si blocca. Brontolano, e molto tempo dopo si ritrovano le parole nelle dita.",
	},
	["cls.priest.muse.w30.wand.017"] = {
		"No, a quella pagina non ti apri. So benissimo cosa c'è scritto.",
		"Resta chiuso. Non sono dell'umore per i tuoi consigli.",
	},
	["cls.priest.muse.w30.wand.018"] = {
		"Un calamaio nello zaino è un atto di fede. Il mio ha perso più di una volta, e continuo a portarmelo.",
		"Inchiostro, penna, un pezzo di carta: li porto perché certe cose vanno scritte prima che sfuggano, e me ne sfuggono più di quante ammetta.",
	},
	["cls.priest.muse.w30.wand.019"] = {
		"affila la punta di una penna d'oca con lenti colpi di coltellino e si spazzola i trucioli dal ginocchio.",
		"prova una penna appena temperata sul dorso della mano, aggrotta la fronte davanti alla macchia e la tempera daccapo.",
	},
	["cls.priest.muse.w30.wand.020"] = {
		"Il piccolo pendente che porto al collo è consumato liscio. Lo tocco così spesso che non so più se il gesto non sia già la preghiera.",
		"C'è chi porta un simbolo sacro alla gola e chi lo tiene in tasca. Il mio ha consumato un segno chiaro nella stoffa, là dove pende.",
	},
	["cls.priest.muse.w30.wand.021"] = {
		"Il colpo di una bacchetta fa uno schiocco secco, come un rametto sotto i piedi. A volte lo sento in una stanza silenziosa dove non è partito niente.",
		"Ogni bacchetta ha la sua voce. Quelle buone sibilano, quelle da poco scoppiettano come un ciocco umido nel camino.",
	},
	["cls.priest.muse.w30.wand.022"] = {
		"Arriva sempre il momento in cui una bacchetta non basta più. Tengo le vecchie più del dovuto, come scarpe che non calzano più.",
		"Dare via una vecchia bacchetta sembra un piccolo tradimento. Ha fatto del suo meglio. Solo che era un meglio piccolo.",
	},
	["cls.priest.muse.w30.wand.023"] = {
		"posa una tazza d'acqua a portata di braccio prima di sedersi, così da non avere motivo di alzarsi per un bel pezzo.",
		"appoggia un otre pieno accanto al ginocchio, si siede e non si muove finché l'otre non pende floscio.",
	},
	["cls.priest.muse.w30.wand.024"] = {
		"Riprendersi è un mestiere noioso: sedersi, sorseggiare, fissare il nulla. Il potere torna come si riempie una cisterna, goccia dopo goccia.",
		"Il riposo fa parte dell'equipaggiamento. Lo metto in conto come l'acqua: di proposito, e mai quanto vorrei.",
	},
	["cls.priest.muse.w30.wand.025"] = {
		"Ogni parola nuova che imparo ha la sua tariffa dall'addestratore. La fede è gratis, le lezioni a quanto pare no.",
		"Pago gli addestratori in monete e loro mi pagano in parole. È l'unico acquisto che non abbia mai rimpianto.",
	},
	["cls.priest.muse.w30.wand.026"] = {
		"Brucia dritta, per favore. Ho molto da leggere e soltanto te per farlo.",
		"Non spegnerti adesso. Mi manca pochissimo alla fine del capitolo.",
	},
	["cls.priest.muse.w30.wand.027"] = {
		"Leggo sottovoce, muovendo le labbra come un bambino. Le parole entrano meglio dalla bocca che dagli occhi.",
		"Se leggo in silenzio, scorro. Se mormoro, sento dove le parole si inceppano. I maestri sapevano quel che facevano.",
	},
	["cls.priest.muse.w30.wand.028"] = {
		"Il nastro del mio libro segna una pagina a cui non arrivo da tempo. Continuo a spostarlo avanti, e poi indietro.",
		"Il mio libro ha tre nastri e non ne uso bene nessuno. Uno segna dove sono, uno dove vorrei essere, uno dove una riga ha smesso di convincermi.",
	},
	["cls.priest.muse.w30.wand.029"] = {
		"pulisce con il bordo di una manica quello che ha in mano, senza fretta, come se lucidare fosse un modo di pensare.",
		"sistema l'arma al fianco perché penda dritta, una piccola mania che in qualche modo {g:lo|la} calma.",
	},
	["cls.priest.muse.w30.wand.030"] = {
		"Niente di quello che porto è sacro di per sé. Una tazza, un libro, un mozzicone di candela. Diventano qualcosa solo nell'uso.",
		"La gente si aspetta che le cose di un sacerdote risplendano. Le mie per lo più scricchiolano, gocciolano o vanno ricucite.",
	},
	["cls.priest.muse.w30.wand.031"] = {
		"La cinghia della bisaccia ha consumato una striscia chiara sulla veste, dalla spalla al fianco. La gente la scambia per una fascia di dignitario.",
		"Le cinghie e la stoffa non vanno d'accordo. Una delle due ci rimette sempre, e non è mai la cinghia.",
	},
	["cls.priest.muse.w30.wand.032"] = {
		"fa scorrere un dito sotto una riga di scrittura minuta, si ferma, torna indietro e la rilegge muovendo le labbra.",
		"tiene un libro a braccio teso, poi più vicino, poi di nuovo lontano, e alla fine si accontenta di una via di mezzo.",
	},
	["cls.priest.muse.w30.wand.033"] = {
		"Perdere un libro è peggio che perdere monete. Le monete tornano. Gli appunti scritti in una settimana difficile no.",
		"Controllo che il libro sia nello zaino come altri controllano la borsa. Due volte, e poi un'altra per scaramanzia.",
	},
	["cls.priest.muse.w30.wand.034"] = {
		"Non c'è vergogna in una bacchetta, dicano pure quel che vogliono i soldati. Una piccola cosa costante che non si stanca mai merita rispetto.",
		"Una bacchetta non chiede niente alle mie riserve. Basta questo a farne la cosa più generosa che porto, quando ne porto una.",
	},
	["cls.priest.muse.w30.wand.035"] = {
		"batte l'acciarino tre volte su una candela ostinata, la accende alla quarta e la guarda con silenzioso trionfo.",
		"convince uno stoppino riluttante ad accendersi, lo ripara con la mano a coppa finché non prende, e solo allora la ritira.",
	},
	["cls.priest.muse.w30.wand.036"] = {
		"I mercanti vedono una veste e prendono le candele prima che io apra bocca. Di solito hanno ragione, ed è proprio questo che irrita.",
		"Compro candele a fasci e le consumo fino all'ultimo mozzicone, sempre prima del previsto. C'è una lezione lì dentro che non ho ancora capito.",
	},
	["cls.priest.muse.w30.wand.037"] = {
		"C'è qualcosa di amichevole in una candela che si consuma accanto a me. Fa il suo lavoro e se ne va, senza una parola di lamento.",
		"Una candela finita lascia una pozzetta di cera dalla forma di niente. La raschio via e la tengo per la prossima.",
	},
	["cls.priest.muse.w30.wand.038"] = {
		"Mani. Smettetela di agitarvi. Non c'è niente da aggiustare.",
		"Buone, dita. Adesso nessuno ha bisogno di voi.",
		"Giù, mani. Riposatevi finché potete.",
	},
	["cls.priest.muse.w30.wand.039"] = {
		"Eccoti. Nascosto nella fodera, come al solito.",
		"Trovato. Perché sempre nella fodera?",
		"Nella fodera. Ovvio. Dove altro dovrebbe finire qualcosa?",
	},
	["cls.priest.muse.w30.wand.040"] = {
		"Se a qualcuno serve una candela, ne ho undici. Un acciarino, invece...",
		"Di candele ne ho in abbondanza. Qualcosa per accenderle è un altro discorso.",
	},
	["cls.priest.muse.w30.wand.041"] = {
		"Ancora una pagina e poi smetto. L'ho detto quattro pagine fa.",
		"Solo fino alla fine del capitolo. Poi il prossimo. Poi lo chiudo davvero.",
	},
	["cls.priest.muse.w30.wand.042"] = {
		"rigira tra le mani un libricino senza aprirlo, come per controllare che sia ancora lo stesso.",
		"posa una mano aperta sulla copertina di un libro chiuso e ce la lascia un momento, come sul fianco di un animale addormentato.",
	},
	["cls.priest.muse.w30.wand.043"] = {
		"L'astuccio degli aghi è la cosa che uso di più dopo la tazza. Chiude vesti, libri e, di tanto in tanto, una bisaccia.",
		"Ogni sacerdote che conosco porta un ago. Pochi sanno cucire bene. La stoffa li perdona.",
	},
	["cls.priest.heal.w33.askself.001"] = {
		"Chi dà il permesso per queste cose? Io, a quanto pare. Accordato.",
		"Potevo chiedere? Ne ho discusso tra me e me. Riunione lunga.",
		"Posso? Posso.",
	},
	["cls.priest.heal.w33.askself.002"] = {
		"Quando è per me la frase sale sul finale, come se avessi qualche dubbio.",
		"Per me, mi esce sempre col punto interrogativo.",
	},
	["cls.priest.heal.w33.askself.003"] = {
		"Se non è di disturbo, aggiungo sempre. Un po' lo è sempre.",
		"Una spalla, per cortesia. Con comodo.",
		"Scusate se chiedo. Ma nemmeno tanto.",
	},
	["cls.priest.heal.w33.askself.004"] = {
		"L'orgoglio ha taciuto dall'inizio alla fine. Per lui è uno sforzo notevole.",
		"Il mio orgoglio si è voltato dall'altra parte. Un signore.",
	},
	["cls.priest.heal.w33.askself.005"] = {
		"Grazie. Lo penso più di quanto si sia sentito.",
		"Dato con garbo. Preso con garbo.",
		"Per la spalla, e per non aver chiesto come: grazie.",
	},
	["cls.priest.heal.w33.askself.006"] = {
		"Il silenzio che viene dopo è beneducato. Non chiede se me lo meritavo.",
		"Adesso non c'è più niente da dire. Che riposo.",
	},
	["cls.priest.heal.w33.askself.007"] = {
		"aspetta con la testa inclinata, come se la risposta potesse avere una seconda parte.",
		"resta in silenzio un momento più del dovuto, in ascolto.",
	},
	["cls.priest.heal.w33.askself.008"] = {
		"Ci credevo, un attimo fa? Avevo troppo da fare a dirlo.",
		"La fede, dopo. Prima il gomito.",
		"Dubbi dall'inizio alla fine, e un braccio che si piega.",
	},
	["cls.priest.heal.w33.askself.009"] = {
		"Se non c'è nessuno in ascolto, al mio ginocchio non l'hanno detto.",
		"Parlo al vuoto? Il vuoto mi ha aggiustato un pollice.",
	},
	["cls.priest.heal.w33.askself.010"] = {
		"Ho dato tre buone ragioni per farmi curare. Nessuno me ne aveva chieste.",
		"Perché mi giustifico? Mica è una dogana.",
	},
	["cls.priest.heal.w33.askself.011"] = {
		"alza gli occhi con un certo imbarazzo, come chi si fa sorprendere a parlare coi mobili.",
		"finito di chiedere, trova subito qualcosa da sistemare alla cintura.",
	},
	["cls.priest.heal.w33.askself.012"] = {
		"Per me uso la vocina, quella dei negozi dove non posso permettermi niente.",
		"Perché bisbiglio? Mica la sto rubando.",
	},
	["cls.priest.heal.w33.askself.013"] = {
		"Per questa povera creatura, ho detto. Ero io.",
		"Conosco qualcuno che ne aveva bisogno. Molto da vicino.",
	},
	["cls.priest.heal.w33.askself.014"] = {
		"Già che c'ero, potevo chiedere anche il coraggio. Mi viene in mente sempre dopo.",
		"Avevo tutta la sua attenzione, e ho detto soltanto gomito.",
	},
	["cls.priest.heal.w33.askself.015"] = {
		"Accidenti. Dell'anca non ho detto niente.",
		"E il pollice! Dovevo dire anche il pollice.",
	},
	["cls.priest.heal.w33.askself.016"] = {
		"Quando chiedo per me non so mai dove guardare. Di solito, gli stivali.",
		"Occhi in su, occhi in giù, occhi chiusi. Se tocca a me, nessuno va bene.",
	},
	["cls.priest.heal.w33.askself.017"] = {
		"A chiedere ci riesco. È ad accettare che mi vergogno.",
		"A chi cura dovrebbero insegnare anche a ricevere. È un mestiere pure quello.",
	},
	["cls.priest.heal.w33.askself.018"] = {
		"Mi aspettavo un no. Avevo già pronta la faccia.",
		"Ogni volta mi preparo a un rifiuto. Quanta preparazione sprecata.",
	},
	["cls.priest.heal.w33.askself.019"] = {
		"Nemmeno una predica in aggiunta. Sospetto.",
		"Neanche un commento su come me la sono fatta. Io ne avrei avuti parecchi.",
	},
	["cls.priest.heal.w33.askself.020"] = {
		"Mettiamo che la colpa fosse mia. Ho chiesto lo stesso. Nessuno ha sollevato la cosa.",
		"Vale anche se me la sono cercata? Pare che valga.",
	},
	["cls.priest.heal.w33.askself.021"] = {
		"Quando sto bene, le mie preghiere sono lunghe ed eleganti. Questa aveva gli stivali al contrario.",
		"Niente eloquenza. Solo ahi, e per cortesia.",
	},
	["cls.priest.heal.w33.askself.022"] = {
		"ringrazia il vuoto con un cenno, come si fa con chi ti ha fatto posto su una panca.",
		"accenna un inchino impacciato, a nessuno, e si raddrizza in fretta.",
	},
	["cls.priest.heal.w33.askself.023"] = {
		"Lo prendo. Ecco, guardate, lo prendo.",
		"Sì. Per me. Sì.",
	},
	["cls.priest.heal.w33.askself.024"] = {
		"Sono anni che chiedo per chiunque. Il nome più duro da pronunciare resta il mio.",
		"Con tutti gli anni passati, in quel punto abbasso ancora la voce.",
	},
	["cls.priest.heal.w33.askself.025"] = {
		"Vorrei sapere come suona, dall'altra parte. Un colpetto di tosse, e poi: a me, grazie.",
		"Che figura farò, vista da dove arrivano le risposte? Piccola, immagino.",
	},
	["cls.priest.heal.w33.askself.026"] = {
		"forma un'ultima parola senza suono, e la tiene per sé.",
		"in fondo aggiunge qualcosa che non sta in nessuna preghiera, troppo piano per distinguerlo.",
	},
	["cls.priest.heal.w33.askself.027"] = {
		"Quella l'ho detta sul serio. Che la dica così anche quando la spalla non è mia.",
		"Che sincerità, quando la pelle è la mia.",
	},
	["cls.priest.heal.w33.askself.028"] = {
		"passa in fretta su una parola piccola, quella che sta per il proprio nome.",
		"parla più piano proprio dove comincia la richiesta.",
	},
	["cls.priest.heal.w33.askself.029"] = {
		"Almeno qualcosa mi dà retta.",
		"Chiedi una volta, ti rispondono una volta. Fosse così anche la gente.",
	},
	["cls.priest.heal.w33.askself.030"] = {
		"Era gratitudine, quella stretta strana? Sì. Che resti un momento.",
		"Meglio ringraziare adesso, prima di farci l'abitudine.",
	},
	["cls.priest.heal.w33.askself.031"] = {
		"Togli le belle frasi, e resta una parola sola: aiutami.",
		"Aiutami. Il resto è la carta intorno.",
	},
	["cls.priest.heal.w33.askself.032"] = {
		"Silenzio, adesso. È stato detto.",
		"Lasciatemi tacere un momento. Le chiacchiere le ho finite.",
	},
	["cls.priest.heal.w33.askself.033"] = {
		"pare sul punto di aggiungere qualcosa, e non lo fa.",
		"attacca una seconda richiesta, e la inghiotte.",
	},
	["cls.priest.heal.w33.askself.034"] = {
		"dice per favore.",
		"dice grazie, due volte.",
	},
	["cls.priest.heal.w33.askself.035"] = {
		"Alla Luce ho detto la verità e basta: che faceva male. Non le è mai servito altro.",
		"Niente discorsi, con la Luce. Faceva male, e l'ho detto.",
	},
	["cls.priest.heal.w33.askself.036"] = {
		"Un inchino, o basta un grazie? Alla Luce mi vengono male tutti e due.",
		"Mi inchino alla Luce e la schiena fa crac. Spero valga come inno.",
	},
	["cls.priest.heal.w33.askself.037"] = {
		"Chiedere alla Luce fa male, e fa male quando risponde. Io chiedo.",
		"La Luce brucia fino in fondo. È così che so che ha sentito.",
	},
	["cls.priest.heal.w33.askself.038"] = {
		"La Luce potrebbe smettere di rispondere ai morti. Continuo a chiedere, anche per vedere se smette.",
		"La Luce è testarda. I morti pure.",
	},
	["cls.priest.heal.w33.askself.039"] = {
		"L'ho fatta breve, Elune. Mi sembravi occupata.",
		"Elune, ti avrei scritto, ma il guaio era proprio il polso.",
	},
	["cls.priest.heal.w33.askself.040"] = {
		"Grazie, Elune. La prossima volta farò meno rumore.",
		"Elune, l'ho sentito. Grazie.",
	},
	["cls.priest.heal.w33.askself.041"] = {
		"A Elune ho chiesto anche un po' di pazienza. Lei ha pensato al polso; il resto l'ha lasciato a me.",
		"Elune mi dà quel che serve, e per il resto mi lascia il broncio.",
	},
	["cls.priest.heal.w33.askself.042"] = {
		"A Elune dispiace, quando chiedo per me? La mia spalla dice di no.",
		"Mi vergognavo di portare a Elune una cosa così piccola. L'ha presa come prende le grandi.",
	},
	["cls.priest.heal.w33.askself.043"] = {
		"Elune, chiedo a nome mio. Elune, a nome mio ringrazio.",
		"Per me, Elune. E a te la lode.",
	},
	["cls.priest.heal.w33.askself.044"] = {
		"Loa, sono in debito. Mettetelo sul mucchio.",
		"Spalla piccola, loa, ma il grazie è grosso.",
	},
	["cls.priest.heal.w33.askself.045"] = {
		"Ho chiamato i loa senza dire quale. Qualcuno in prima fila ha alzato la mano.",
		"Quale dei loa era? Non importa. Bel lavoro.",
	},
	["cls.priest.heal.w33.askself.046"] = {
		"I loa non danno niente per niente. Chissà cosa vorranno per una spalla.",
		"I loa che curano gratis? Meglio contarmi le dita.",
	},
	["cls.priest.heal.w33.askself.047"] = {
		"Ai loa si chiede dritto. I discorsi li fiutano da lontano.",
		"Coi loa, una cosa sola. Alla seconda si mettono a ridere.",
	},
	["cls.priest.heal.w33.banter.001"] = {
		"Qualunque cosa fosse, fanne di meno.",
		"Quello che stavi facendo, prova a farlo al contrario.",
		"Meno di così, grazie.",
	},
	["cls.priest.heal.w33.banter.002"] = {
		"Avevi una cosina lì. Ci ho pensato io.",
		"Eri un po' in disordine. Ho dato una sistemata.",
	},
	["cls.priest.heal.w33.banter.003"] = {
		"Se avanza un pezzo, non fare domande.",
		"I pezzi dovrebbero esserci tutti. Muoviti un po' e senti se qualcosa balla.",
		"Se cigola, io non c'entro.",
	},
	["cls.priest.heal.w33.banter.004"] = {
		"Se qualcuno chiede, eri così già prima di me.",
		"Tu non hai visto me, e io non ho visto come te lo sei fatto.",
	},
	["cls.priest.heal.w33.banter.005"] = {
		"Adesso puoi ringraziarmi. O adesso. Anche adesso va bene.",
		"Gira voce che a questo punto si dica grazie. Voci, eh.",
		"Prego. Ecco, ho fatto tutte e due le parti.",
	},
	["cls.priest.heal.w33.banter.006"] = {
		"Se non era niente, ho curato un niente magnifico.",
		"Solo un graffio? Allora è il graffio più coccolato della zona.",
	},
	["cls.priest.heal.w33.banter.007"] = {
		"Non ti serviva? Tienila per dopo.",
		"Era di troppo? Indietro non la prendo.",
	},
	["cls.priest.heal.w33.banter.008"] = {
		"Chi cura non si morde. Lo dico a tutti.",
		"Se sei il lupo di qualcuno, niente leccate. Se non lo sei, vale lo stesso.",
		"Se ci passi la lingua, me ne accorgo.",
	},
	["cls.priest.heal.w33.banter.009"] = {
		"Non ci mettere le dita. È il mio capolavoro.",
		"Si guarda e non si tocca. Vale anche per te.",
	},
	["cls.priest.heal.w33.banter.010"] = {
		"Hai un dono: dove cade qualcosa, ci sei tu.",
		"Farsi male è da tutti. Farsi male così è arte.",
	},
	["cls.priest.heal.w33.banter.011"] = {
		"Acqua in bocca, o ne vorranno una tutti.",
		"Ho una fama di persona insopportabile da difendere. Non una parola.",
	},
	["cls.priest.heal.w33.banter.012"] = {
		"Ho avuto la mano leggera. Non farci l'abitudine.",
		"Questa era la voce dolce. L'altra non te la auguro.",
	},
	["cls.priest.heal.w33.banter.013"] = {
		"Direi che sei un disastro, ma i disastri almeno non si muovono.",
		"Con un palo della staccionata farei prima. Così, per dire.",
	},
	["cls.priest.heal.w33.banter.014"] = {
		"Di' pure che è stato un drago. Io non smentisco.",
		"Quando lo racconti, erano in dieci e io non c'ero.",
	},
	["cls.priest.heal.w33.banter.015"] = {
		"Adesso somigli meno a un incidente.",
		"Meno catastrofe, più aneddoto.",
		"Meglio. Quasi quasi ti presento in società.",
	},
	["cls.priest.heal.w33.banter.016"] = {
		"Hai mai pensato di stare da un'altra parte?",
		"La prossima volta che ti arriva addosso qualcosa, cedi il passo. È buona educazione.",
	},
	["cls.priest.heal.w33.banter.017"] = {
		"Attenzione: vernice fresca.",
		"Fragile, maneggiare con cura. Dico soprattutto a te.",
	},
	["cls.priest.heal.w33.banter.018"] = {
		"Mi tremano le mani? No, sto ridendo.",
		"Non rido di te. Rido nei paraggi.",
	},
	["cls.priest.heal.w33.banter.019"] = {
		"Dimmi dove non fa male, che facciamo prima.",
		"Indicami dove fa male, non dove fa scena.",
	},
	["cls.priest.heal.w33.banter.020"] = {
		"Potrei insegnarti a schivare. È una lezione corta.",
		"Abbassarsi, dicono, non costa niente.",
	},
	["cls.priest.heal.w33.banter.021"] = {
		"Per te faccio sempre un'eccezione. Come per tutti.",
		"Tra quelli che curo, tu sei senz'altro nell'elenco.",
		"Curo volentieri solo due persone. L'altra mi dà retta.",
	},
	["cls.priest.heal.w33.banter.022"] = {
		"Per l'autorità che nessuno mi ha dato: stai meglio.",
		"Con solennità ti dichiaro in condizioni decenti.",
	},
	["cls.priest.heal.w33.banter.023"] = {
		"Lo firmerei, ma poi te ne vanti.",
		"Cerchi la mia firma? È la parte fatta bene.",
	},
	["cls.priest.heal.w33.banter.024"] = {
		"Poteva andare peggio: potevi metterti a cantare.",
		"La buona notizia: d'aspetto sei come prima. La cattiva: idem.",
	},
	["cls.priest.heal.w33.banter.025"] = {
		"Anche le rose vanno curate, ma almeno non vanno in giro.",
		"I cavoli si lasciano curare senza una parola. Prendi esempio dai cavoli.",
		"Con le rape, mai un problema.",
	},
	["cls.priest.heal.w33.banter.026"] = {
		"C'è un trucco per non farsi male. Quando lo scopro, te lo dico.",
		"Consigli? Io faccio solo riparazioni.",
	},
	["cls.priest.heal.w33.banter.027"] = {
		"Fammi indovinare: sembrava una buona idea.",
		"Non dirmi com'è andata. Preferisco immaginarlo.",
		"Faceva ridere, almeno?",
	},
	["cls.priest.heal.w33.banter.028"] = {
		"Per colpa tua le mie preghiere ne hanno viste di tutti i colori.",
		"La preghiera è partita. Aveva delle domande.",
		"Ha fatto una faccia strana pure la preghiera.",
	},
	["cls.priest.heal.w33.banter.029"] = {
		"Cuccia. Coi cani funziona, e in te ho grandi speranze.",
		"Che pazienza esemplare. Ti darei un biscotto, ma l'ho mangiato io.",
		"Bene. Adesso la zampa.",
	},
	["cls.priest.heal.w33.banter.030"] = {
		"I reclami solo per iscritto: così li perdo prima.",
		"Brontola pure. Io lo conto come un grazie.",
	},
	["cls.priest.heal.w33.banter.031"] = {
		"Starti dietro è facile. Il pericolo è distrarsi.",
		"Badare a te è come badare a un gatto in una cristalleria.",
	},
	["cls.priest.heal.w33.banter.032"] = {
		"Non sto in pensiero. È la mia faccia.",
		"Preoccuparmi, io? Curo sempre a denti stretti.",
	},
	["cls.priest.heal.w33.banter.033"] = {
		"Se proprio devi rompere qualcosa, rompi un'abitudine.",
		"La prossima volta rompi un piatto. I piatti non toccano a me.",
	},
	["cls.priest.heal.w33.banter.034"] = {
		"Chiedevo pazienza, mi arrivano pazienti.",
		"La mia pazienza è come te: ogni tanto va rimessa in sesto.",
	},
	["cls.priest.heal.w33.banter.035"] = {
		"Dopo tutti questi anni, contro l'entusiasmo non ho una cura.",
		"Anni di mestiere, e nessuna preghiera contro le belle pensate.",
	},
	["cls.priest.heal.w33.banter.036"] = {
		"Se te lo dico io che hai una brutta cera, preoccupati.",
		"So com'è fatto chi non ha più rimedio: ho uno specchio. Tu te la cavi.",
		"Hai un aspetto peggiore del mio. Quasi.",
	},
	["cls.priest.heal.w33.banter.037"] = {
		"Se trovi un dito in giro, è mio. Lo rivorrei.",
		"È caduto qualcosa. Niente paura, era roba mia.",
	},
	["cls.priest.heal.w33.banter.038"] = {
		"L'alternativa l'ho provata. Non te la consiglio.",
		"Essere morti è tutta manutenzione. Non avere fretta.",
	},
	["cls.priest.heal.w33.banter.039"] = {
		"Smettila di collezionare botte! Restituiscine qualcuna!",
		"I colpi si danno, anche! Non si prendono soltanto!",
	},
	["cls.priest.heal.w33.banter.040"] = {
		"Ho detto di colpirlo, non di abbracciarlo!",
		"Para con qualcosa che non sia tu!",
		"Quello ridotto così doveva essere l'altro!",
	},
	["cls.priest.heal.w33.banter.041"] = {
		"Bello. Adesso fai la parte dove quello cade.",
		"Gran spettacolo! Io salterei al finale!",
	},
	["cls.priest.heal.w33.banter.042"] = {
		"Sta rovinando un lavoro mio. Offenditi!",
		"L'avevo appena aggiustato! Diglielo da parte mia!",
	},
	["cls.priest.heal.w33.banter.043"] = {
		"Ho visto! Si è stupito perfino quello!",
		"Che coraggio! La prossima volta, però, che riflessi!",
	},
	["cls.priest.heal.w33.banter.044"] = {
		"Ti sto dietro! Molto dietro! Si chiama saggezza!",
		"Tu prendi i colpi, io mi prendo il merito!",
	},
	["cls.priest.heal.w33.banter.045"] = {
		"Tieni da parte un po' di te per dopo!",
		"Non sprecarla tutta subito! Te l'ho appena data!",
	},
	["cls.priest.heal.w33.banter.046"] = {
		"Stai vincendo! Credo! Non fermarti a controllare!",
		"Sta andando bene! Non chiedermi a chi!",
	},
	["cls.priest.heal.w33.banter.047"] = {
		"Sto finendo i modi gentili per dirti di spostarti!",
		"A destra! O a sinistra! Dovunque, ma non lì!",
	},
	["cls.priest.heal.w33.banter.048"] = {
		"Annuire con gravità. Così sembra che fosse difficile.",
		"Aggrottare la fronte prima di dire che va tutto bene. Fa salire il prezzo.",
	},
	["cls.priest.heal.w33.banter.049"] = {
		"Il mestiere, in breve: dire qualcosa di sacro, poi mordersi la lingua.",
		"La parte difficile è non dire: te l'avevo detto.",
	},
	["cls.priest.heal.w33.banter.050"] = {
		"Potevo allevare lumache. Quelle sanno quando rientrare in casa.",
		"Chi alleva lumache non deve mai gridare: torna qui.",
		"Lumache. Potevo avere delle lumache.",
	},
	["cls.priest.heal.w33.banter.051"] = {
		"Avevo pronta una battuta migliore. La tengo per il prossimo livido.",
		"La predica la metto via. Invecchiando migliora.",
		"Niente spiritosaggini. Troppo tardi, me n'è venuta una.",
	},
	["cls.priest.heal.w33.banter.052"] = {
		"Mi è scappato un sorriso. Con un po' di fortuna è sembrato un tic.",
		"Se prendono quel sorriso per dolcezza, addio reputazione.",
	},
	["cls.priest.heal.w33.banter.053"] = {
		"Prendere in giro è l'altra metà della cura. Quella che costa meno.",
		"Prima la preghiera, poi la battuta. Al contrario non te la perdonano.",
	},
	["cls.priest.heal.w33.banter.054"] = {
		"C'è chi colleziona cucchiai. E c'è chi colleziona queste cose.",
		"Come passatempo, io avrei consigliato la pesca.",
		"Un passatempo ci vuole. Ma non questo.",
	},
	["cls.priest.heal.w33.banter.055"] = {
		"Se ammetto che ci tengo, addio prese in giro. Quindi non lo ammetto.",
		"Brontolare è voler bene con gli stivali ai piedi.",
	},
	["cls.priest.heal.w33.banter.056"] = {
		"Le mie preghiere meriterebbero un pubblico più tranquillo.",
		"Tanta eloquenza, e guarda per cosa la spendo.",
	},
	["cls.priest.heal.w33.banter.057"] = {
		"Io finisco, e qualcuno comincia a disfare.",
		"Io aggiusto, quello rompe. A modo suo è un dialogo.",
	},
	["cls.priest.heal.w33.banter.058"] = {
		"Se quel coso sapesse che broncio tengo per un lavoro rovinato, scapperebbe.",
		"Un lavoro così pulito, e quello ci picchia sopra. Che maniere.",
	},
	["cls.priest.heal.w33.banter.059"] = {
		"Gridare qualcosa di incoraggiante. No, non quello.",
		"Potrei urlare un consiglio, ma mi viene in mente solo ahia.",
	},
	["cls.priest.heal.w33.banter.060"] = {
		"C'è chi sa consolare. Io, almeno, arrivo puntuale.",
		"Dicono che chi cura debba avere tatto. Be', dicono tante cose.",
	},
	["cls.priest.heal.w33.banter.061"] = {
		"Gratitudine o mal di pancia? Da qui non si capisce.",
		"La prendo per gratitudine. Si fa prima.",
		"Era un grazie. Ho deciso così.",
	},
	["cls.priest.heal.w33.banter.062"] = {
		"I lupi non chiedono mai un secondo parere. È una cosa che apprezzo, nei lupi.",
		"Quelli a quattro zampe non mi spiegano mai il mio mestiere.",
	},
	["cls.priest.heal.w33.banter.063"] = {
		"fa un passo indietro, la testa inclinata, come chi non sa se firmare il quadro.",
		"strizza gli occhi sul risultato e schiocca la lingua per un angolo solo.",
	},
	["cls.priest.heal.w33.banter.064"] = {
		"fa un piccolo inchino, come se l'avesse chiesto la folla.",
		"alza il mento e aspetta un complimento, con molta pazienza.",
		"s'inchina a destra, poi a sinistra, nel caso ci fosse un applauso.",
	},
	["cls.priest.heal.w33.banter.065"] = {
		"alza un dito ammonitore, esita, e lo agita lo stesso.",
		"solleva un sopracciglio e affida a quello la ramanzina.",
	},
	["cls.priest.heal.w33.banter.066"] = {
		"esamina il risultato con l'aria di chi compra un carretto usato.",
		"studia il lavoro come si studia uno stufato, e pare decidere che di sale va bene così.",
	},
	["cls.priest.heal.w33.banter.067"] = {
		"si spolvera i palmi come dopo aver spostato una montagna.",
		"scuote le dita, come se la preghiera pesasse un quintale.",
	},
	["cls.priest.heal.w33.banter.068"] = {
		"rivolge al lavoro un cenno soddisfatto, e a chi l'ha ricevuto uno molto meno.",
		"guarda la cura con approvazione, e chi la porta addosso con un po' meno.",
	},
	["cls.priest.heal.w33.banter.069"] = {
		"si raddrizza per fare la predica, e invece manda un'occhiata.",
		"attacca un sermone col dito alzato, e a metà se ne stufa.",
	},
	["cls.priest.heal.w33.banter.070"] = {
		"canticchia due note, tutte e due compiaciute.",
		"borbotta qualcosa che somiglia molto a un prezzo.",
		"fa tsk, due volte, con sentimento.",
	},
	["cls.priest.heal.w33.banter.071"] = {
		"fa una smorfia a chi ha fatto il danno, e una peggiore a chi l'ha lasciato fare.",
		"guarda storto la mischia, come chi si vede pestare il pavimento appena lavato.",
	},
	["cls.priest.heal.w33.banter.072"] = {
		"nasconde un sorriso dietro la manica, senza troppa fretta.",
		"resta impassibile, e si vede che è una fatica.",
	},
	["cls.priest.heal.w33.banter.073"] = {
		"indossa l'aria severa di chi cura, ma un po' di traverso.",
		"aggrotta la fronte per principio, poi si dimentica di continuare.",
		"prova a fare la faccia severa, e quasi ci riesce.",
	},
	["cls.priest.heal.w33.bedside.001"] = {
		"Vai, vai. Non ho più scuse per trattenerti.",
		"Puoi andare. Almeno fingi che ti dispiaccia.",
		"Su, sciò. Con le premure ho finito.",
	},
	["cls.priest.heal.w33.bedside.002"] = {
		"Ti ho forse detto di alzarti?",
		"Quando è ora te lo dico io. E non te l'ho detto.",
	},
	["cls.priest.heal.w33.bedside.003"] = {
		"Se è una sensazione strana, è solo la cura che lavora.",
		"Curioso, vero? Comincia sempre così.",
	},
	["cls.priest.heal.w33.bedside.004"] = {
		"Quante volte mi vedi? La risposta giusta è una.",
		"Se mi vedi doppio, ascolta la voce più seccata delle due.",
	},
	["cls.priest.heal.w33.bedside.005"] = {
		"Non irrigidirti. Il brutto è già successo.",
		"Rilassati, adesso. Dappertutto, dico.",
	},
	["cls.priest.heal.w33.bedside.006"] = {
		"Guarda che puoi dirlo, che faceva male.",
		"Non c'è nessun premio per chi non fa smorfie. Lo saprei.",
		"Il coraggio tienilo per altri. A me di' pure ahia.",
	},
	["cls.priest.heal.w33.bedside.007"] = {
		"Se non mi senti più, preoccupati. Fino ad allora, no.",
		"Sono qui dietro. Smettila di controllare.",
	},
	["cls.priest.heal.w33.bedside.008"] = {
		"Ho visto di peggio andarsene camminando.",
		"Questa? Questa è di quelle che finiscono bene.",
	},
	["cls.priest.heal.w33.bedside.009"] = {
		"Cos'è successo? In breve, però.",
		"Sentiamo, qual era il piano? Chiedo per curiosità, non per gentilezza.",
		"Un piano c'era, immagino?",
	},
	["cls.priest.heal.w33.bedside.010"] = {
		"Fidati. O fa' finta, che il risultato è uguale.",
		"Non serve che tu creda in me. Basta che guarisci in silenzio.",
	},
	["cls.priest.heal.w33.bedside.011"] = {
		"Qualunque cosa tu stia stringendo, adesso puoi mollarla.",
		"Molla pure. Da questa parte tengo io.",
	},
	["cls.priest.heal.w33.bedside.012"] = {
		"Vai, prima che trovi qualcos'altro che non va.",
		"Sparisci, presto. Comincio a guardare meglio.",
	},
	["cls.priest.heal.w33.bedside.013"] = {
		"Hai il mio permesso di andare, e i miei dubbi per compagnia.",
		"Va' dove devi. Che sia chiaro: non approvo.",
	},
	["cls.priest.heal.w33.bedside.014"] = {
		"Se ti dà noia, vieni a cercarmi. Se non te ne dà, vieni lo stesso.",
		"Passa a farmi vedere come va. E porta qualche pettegolezzo.",
	},
	["cls.priest.heal.w33.bedside.015"] = {
		"Non devi spiegarmi niente. Io curo, non indago.",
		"Come sia successo non lo chiedo. Tienitelo pure.",
	},
	["cls.priest.heal.w33.bedside.016"] = {
		"Fammi pure il muso. Intanto funziona.",
		"Detestami dopo. Per adesso ti fa bene.",
	},
	["cls.priest.heal.w33.bedside.017"] = {
		"La volevi delicata? L'hai avuta efficace.",
		"Modi pessimi, cure buone. Tutto non si può avere.",
	},
	["cls.priest.heal.w33.bedside.018"] = {
		"Zoppica pure, se serve. Non è una parata.",
		"Come cammini non lo guarda nessuno. Io sì, ma io non conto.",
	},
	["cls.priest.heal.w33.bedside.019"] = {
		"Ho visto. Hanno visto tutti.",
		"Sì, l'ho notato. La prossima volta cambia sistema, eh?",
	},
	["cls.priest.heal.w33.bedside.020"] = {
		"Non ti chiedo altro. Buona strada.",
		"Da dirti non ho più niente. Guarisci e basta.",
	},
	["cls.priest.heal.w33.bedside.021"] = {
		"La tua parte l'hai fatta. Adesso annoiati un po'.",
		"Il resto della cura è aspettare. Lo so, che strazio.",
	},
	["cls.priest.heal.w33.bedside.022"] = {
		"Domande? Nessuna? Non capita mai.",
		"Chiedimi quello che vuoi, ma non se era proprio necessario.",
	},
	["cls.priest.heal.w33.bedside.023"] = {
		"Vuoi ringraziarmi? Fa' in modo che io non serva.",
		"Lascia stare i grazie. Segui le istruzioni.",
	},
	["cls.priest.heal.w33.bedside.024"] = {
		"Finché non lo dici tu, non mi muovo.",
		"Vuoi che resti un poco? Non c'è bisogno di chiederlo due volte.",
	},
	["cls.priest.heal.w33.bedside.025"] = {
		"Adesso puoi guardare. Io però non te lo consiglio.",
		"Guardare sì, se ci tieni. Toccare no.",
	},
	["cls.priest.heal.w33.bedside.026"] = {
		"Spaventarsi dopo è normale. Capita quasi a tutti.",
		"Se più tardi ti viene da tremare, trema. Poi passa.",
	},
	["cls.priest.heal.w33.bedside.027"] = {
		"Lamentati. Vuol dire che ti stai riprendendo.",
		"Già brontoli? Buon segno.",
		"Più forte. Chi tace mi preoccupa.",
	},
	["cls.priest.heal.w33.bedside.028"] = {
		"Ho detto che non era niente. Lo dico sempre, che non è niente.",
		"Niente di grave, dico, con una faccia che tengo apposta.",
	},
	["cls.priest.heal.w33.bedside.029"] = {
		"Di tre istruzioni se ne scordano due. Quella che conta va detta per ultima.",
		"Un ordine solo. Due non li ricorda nessuno.",
	},
	["cls.priest.heal.w33.bedside.030"] = {
		"Dei miei consigli non ne verrà seguito uno. Ed erano buoni.",
		"Ho dato ordini. L'aria, se non altro, li ha sentiti.",
		"Passato il dolore, chi dà più retta a chi cura?",
	},
	["cls.priest.heal.w33.bedside.031"] = {
		"Mi è uscito brusco. Però le cose brusche si ricordano.",
		"Troppo secco, il tono? Può darsi. Sarò più gentile con chi viene dopo.",
	},
	["cls.priest.heal.w33.bedside.032"] = {
		"Mai chiedere se va tutto bene. Dicono tutti di sì.",
		"Sto bene, dice la gente. Non c'è frase più inutile.",
	},
	["cls.priest.heal.w33.bedside.033"] = {
		"Sul dolore non si mente. Una bugia, e dopo non mi crede più nessuno.",
		"Se brucia, dico che brucia. Un bruciore si perdona, una bugia meno.",
	},
	["cls.priest.heal.w33.bedside.034"] = {
		"Faccia annoiata. Se chi cura si annoia, nessuno si spaventa.",
		"Prima la mia faccia, poi la cura. Se sembro in ansia, i guai diventano due.",
	},
	["cls.priest.heal.w33.bedside.035"] = {
		"Dovevo accennare alla rigidità? Ma no, che sia una sorpresa.",
		"Ho scordato di dire che dopo indolenzisce. Pazienza, si farà sentire da sé.",
	},
	["cls.priest.heal.w33.bedside.036"] = {
		"Dolcezza con chi urla, fermezza con chi tace. Altre buone maniere non ne ho.",
		"Chi scherza va controllato due volte.",
	},
	["cls.priest.heal.w33.bedside.037"] = {
		"Volevo un tono rassicurante. Sembrava un furiere che fa l'inventario.",
		"La mia voce dolce va rivista. Pare una minaccia.",
	},
	["cls.priest.heal.w33.bedside.038"] = {
		"Dico su, su. Penso: ma che ti è saltato in mente?",
		"Ad alta voce: niente male. Dentro: non farmelo mai più.",
	},
	["cls.priest.heal.w33.bedside.039"] = {
		"Lasciare andare. La troppa premura non ha mai guarito nessuno.",
		"I consigli che mi spettavano li ho dati. Il resto non lo governo io.",
	},
	["cls.priest.heal.w33.bedside.040"] = {
		"Quanta certezza, nel mio tono. Ma dove la prendo, quella voce?",
		"Andrà tutto bene, ho detto. Vorrei sentirmelo dire anch'io, così.",
	},
	["cls.priest.heal.w33.bedside.041"] = {
		"attacca un lungo avvertimento e lo sfronda fino a tre parole.",
		"apre la bocca per una predica e la richiude dopo la prima parola.",
	},
	["cls.priest.heal.w33.bedside.042"] = {
		"si abbassa prima di parlare, per non dare ordini dall'alto.",
		"si china e parla piano, per un paio d'orecchie soltanto.",
	},
	["cls.priest.heal.w33.bedside.043"] = {
		"si fa da parte e allarga un braccio, come chi apre un cancello: via libera.",
		"agita piano le mani, come si mandano via le galline. Ma con affetto.",
	},
	["cls.priest.heal.w33.bedside.044"] = {
		"agita un dito ammonitore, se ne accorge, e ritira il dito.",
		"si sorprende a fare la paternale e la trasforma, male, in un colpo di tosse.",
	},
	["cls.priest.heal.w33.bedside.045"] = {
		"inclina la testa: allora? E aspetta, con pazienza da vendere.",
		"fa una domanda con le sole sopracciglia e attende una risposta qualunque.",
	},
	["cls.priest.heal.w33.bedside.046"] = {
		"fa schioccare la lingua, ricontrolla, e annuisce controvoglia.",
		"grugnisce. Per i suoi modi, è un grugnito affettuoso.",
	},
	["cls.priest.heal.w33.bedside.047"] = {
		"mormora qualcosa a metà tra un consiglio e una ninnananna.",
		"continua a parlottare di cose senza importanza, e lo fa apposta.",
	},
	["cls.priest.heal.w33.bedside.048"] = {
		"fa tre domande di fila e non aspetta nemmeno una risposta.",
		"chiede se fa male, preme, e lo richiede. Le due risposte vengono confrontate.",
	},
	["cls.priest.heal.w33.bedside.049"] = {
		"mette su un'aria severa, che regge quasi fino alla fine della frase.",
		"dà la buona notizia e la cattiva con la stessa identica faccia.",
		"dice che può andare, col tono che altri riservano agli elogi.",
	},
	["cls.priest.heal.w33.bid.001"] = {
		"Caricaci un po' di peso. Di più. Visto? Regge.",
		"Prova ad appoggiarti, e dimmi se protesta.",
	},
	["cls.priest.heal.w33.bid.002"] = {
		"Prurirà. Tu lascialo in pace.",
		"Se ti gratti, me ne accorgo.",
		"Giù le zampe da lì. Dico sul serio.",
	},
	["cls.priest.heal.w33.bid.003"] = {
		"Dove fa male, adesso? Indica, senza complimenti.",
		"Dimmi cos'è rimasto. La verità, non la versione eroica.",
	},
	["cls.priest.heal.w33.bid.004"] = {
		"Impreca pure, se aiuta. Io non sento niente.",
		"Tira tutti gli accidenti che vuoi. I migliori me li segno.",
	},
	["cls.priest.heal.w33.bid.005"] = {
		"Prima cammina. Correrai quando camminare ti verrà a noia.",
		"Passi corti. Quelli lunghi non scappano.",
	},
	["cls.priest.heal.w33.bid.006"] = {
		"Smettila di scusarti. Farsi male non è maleducazione.",
		"Le scuse tienile. A me basta sapere se tira.",
	},
	["cls.priest.heal.w33.bid.007"] = {
		"Non aiutarmi. Non ne sei capace.",
		"La mia metà la faccio io. La tua è non fare niente.",
		"Meno collaborazione, per cortesia.",
	},
	["cls.priest.heal.w33.bid.008"] = {
		"La prossima volta chiamami prima.",
		"Grida per tempo. Grida quando ti pare ancora una sciocchezza.",
	},
	["cls.priest.heal.w33.bid.009"] = {
		"Non allontanarti! Le mie preghiere hanno le gambe corte.",
		"Se non ti vedo non ti curo. Più chiaro di così non so dirlo.",
	},
	["cls.priest.heal.w33.bid.010"] = {
		"Se formicola va bene. Se non lo senti più, mi chiami.",
		"Finché duole, lascialo dolere. Se tace di colpo, vieni a cercarmi.",
	},
	["cls.priest.heal.w33.bid.011"] = {
		"Allenta tutto quello che stringe.",
		"Quello che preme si slaccia o si toglie. Subito, per favore.",
	},
	["cls.priest.heal.w33.bid.012"] = {
		"Qualcuno ti dirà di metterci del fango. No.",
		"Niente fango, niente strutto, niente unguento segreto del cugino. Chiaro?",
		"Avranno tutti un rimedio. Tu annuisci, e lascia perdere.",
	},
	["cls.priest.heal.w33.bid.013"] = {
		"Chi ti ha detto che camminando passa, ti ha detto male.",
		"Passa da solo, dicono. Poi però chiamano me.",
	},
	["cls.priest.heal.w33.bid.014"] = {
		"Due passi indietro. Conta fino a tre. Poi torna sotto.",
		"Cedi un po' di terreno! Non costa niente.",
	},
	["cls.priest.heal.w33.bid.015"] = {
		"Non inseguirlo. Aspetta che venga lui.",
		"La strada falla fare a lui!",
	},
	["cls.priest.heal.w33.bid.016"] = {
		"Se si riapre, premi forte e chiamami. In quest'ordine.",
		"Prima premi. Poi, se proprio vuoi, ti spaventi.",
	},
	["cls.priest.heal.w33.bid.017"] = {
		"Per un po' fa' tutto con pigrizia.",
		"Renditi inutile per qualche tempo. Hai il mio permesso.",
		"I pesi lasciali sollevare a qualcun altro.",
	},
	["cls.priest.heal.w33.bid.018"] = {
		"Continua a parlarmi. Di qualsiasi cosa. Anche di minestra.",
		"Raccontami qualcosa di noioso. Non ho fretta.",
	},
	["cls.priest.heal.w33.bid.019"] = {
		"Con chi ti cura non si discute. Se lo ricorda.",
		"Le obiezioni, dopo. Senza, lavoro meglio.",
	},
	["cls.priest.heal.w33.bid.020"] = {
		"Ripensa a cosa stavi facendo un attimo prima. Ecco, quello no.",
		"Tieni a mente com'è andata. Soprattutto la prossima volta.",
	},
	["cls.priest.heal.w33.bid.021"] = {
		"Se ti giri, tira? Prova, su.",
		"Ruota un po'. Dall'altra parte. Lamentele?",
	},
	["cls.priest.heal.w33.bid.022"] = {
		"Più caldo o più freddo? Vanno bene entrambi. Il niente, no.",
		"Lo senti? Di' di sì, o fa' una smorfia.",
	},
	["cls.priest.heal.w33.bid.023"] = {
		"Adesso ripeti. Cosa ti ho detto?",
		"Ripeti con me: piano. Su, che non è difficile. Piano.",
	},
	["cls.priest.heal.w33.bid.024"] = {
		"Più adagio. No, più adagio di così.",
		"Questo è in fretta. Io avevo chiesto con calma.",
	},
	["cls.priest.heal.w33.bid.025"] = {
		"Una cosa per volta. Qual è la peggiore?",
		"Prima il guaio più grosso. Il resto aspetta il turno.",
	},
	["cls.priest.heal.w33.bid.026"] = {
		"Per un po' non prendere decisioni importanti.",
		"Finché non si assesta, niente firme, niente giuramenti e niente nozze.",
	},
	["cls.priest.heal.w33.bid.027"] = {
		"Te lo chiedo con garbo. So chiederlo anche in un altro modo.",
		"Questa era la voce gentile. L'altra non ti piacerebbe.",
	},
	["cls.priest.heal.w33.bid.028"] = {
		"Quando comincerai a sentirti invincibile, siediti.",
		"Tra un po' ti sembrerà di stare a meraviglia. Non crederci.",
	},
	["cls.priest.heal.w33.bid.029"] = {
		"Se mi nascondi un dolore lo trovo lo stesso. Dopo, e con meno pazienza.",
		"Altro? Pensaci, prima di dire di no.",
		"Sputa il rospo. Cos'è che non mi dici?",
	},
	["cls.priest.heal.w33.bid.030"] = {
		"Impara a cadere. Mi risparmieresti un sacco di preghiere.",
		"Anche cadere è un'arte. Tu hai margini di miglioramento.",
	},
	["cls.priest.heal.w33.bid.031"] = {
		"Prima abbassati. Il coraggio viene dopo.",
		"Usa la testa, ma per spostarti!",
	},
	["cls.priest.heal.w33.bid.032"] = {
		"Ascolta me, non questo baccano.",
		"La mia voce. Solo la mia voce. Così, e adesso spingi.",
		"Lascia perdere il chiasso. Il chiasso non taglia.",
	},
	["cls.priest.heal.w33.bid.033"] = {
		"Tu tieni, io curo. Non si fa cambio.",
		"Pensa alla tua metà. La mia sta andando bene.",
	},
	["cls.priest.heal.w33.bid.034"] = {
		"Con questo hai un po' di tempo. Spendilo bene.",
		"Ecco, un po' di margine per sbagliare. Non usarlo tutto.",
	},
	["cls.priest.heal.w33.bid.035"] = {
		"Rallenta. C'è chiasso, ma non è una gara.",
		"Con calma. La fretta qui non fa vincere nessuno.",
	},
	["cls.priest.heal.w33.bid.036"] = {
		"Alza la guardia! Più su. Grazie.",
		"Riparati! Le mie parole non sono infinite.",
	},
	["cls.priest.heal.w33.bid.037"] = {
		"Se dico indietro, vieni indietro. D'accordo?",
		"Quando grido, spostati. I perché li chiedi dopo.",
	},
	["cls.priest.heal.w33.bid.038"] = {
		"Cerca la posizione che fa meno male, e restaci.",
		"Mettiti come ti viene. Non c'è un modo giusto.",
	},
	["cls.priest.heal.w33.bid.039"] = {
		"Tienila pulita, tienila coperta, tienila lontana dai guai.",
		"D'ora in poi guardati dallo sporco. Più che dalle lame.",
	},
	["cls.priest.heal.w33.bid.040"] = {
		"Mangia qualcosa. Qualcosa che sia cresciuto in un orto.",
		"Da quanto non fai un pasto come si deve? Così tanto?",
	},
	["cls.priest.heal.w33.bid.041"] = {
		"Lascia che le parole scendano. Non spingerle.",
		"Non opporti alla cura. Sta dalla tua parte.",
	},
	["cls.priest.heal.w33.bid.042"] = {
		"La prossima volta sbaglia in un altro modo. Questo mi ha stufato.",
		"Un po' di fantasia. Vorrei imparare qualcosa anch'io.",
	},
	["cls.priest.heal.w33.bid.043"] = {
		"Finisci una cosa, poi comincia l'altra. La cosa, adesso, è questa.",
		"Prima guarisci. Il resto del mondo viene dopo.",
	},
	["cls.priest.heal.w33.bid.044"] = {
		"Fa' finta di essere un sasso. I sassi sono pazienti modello.",
		"Per un momento, immagina di essere un mobile.",
	},
	["cls.priest.heal.w33.bid.045"] = {
		"Parlare meno. Quello che arriva è il tono.",
		"Metà sta nella voce. L'altra metà potrei dirla in qualsiasi lingua.",
		"Basso e lento, come se al mondo non ci fosse fretta.",
	},
	["cls.priest.heal.w33.bid.046"] = {
		"Come si raccomanda la prudenza, in modo che qualcuno ascolti?",
		"Prudenza. È la parola più inutile che ho, e continuo a regalarla.",
	},
	["cls.priest.heal.w33.bid.047"] = {
		"Fare una domanda sciocca: così la paura ha qualcosa da fare.",
		"Una domanda stupida è mezza medicina. Io ne ho una bella scorta.",
	},
	["cls.priest.heal.w33.bid.048"] = {
		"Dare l'ordine come se disobbedire fosse impossibile. Ogni tanto funziona.",
		"Non ho nessuna autorità. Il trucco è non farne mai parola.",
	},
	["cls.priest.heal.w33.bid.049"] = {
		"La cosa più difficile da prescrivere è non fare niente.",
		"Dico di non fare nulla, e sembra che abbia chiesto un regno.",
		"Riposo: non costa, non nuoce, e non lo vuole nessuno.",
	},
	["cls.priest.heal.w33.bid.050"] = {
		"A due zampe o a quattro, la parte sul riposo fingono tutti di non sentirla.",
		"Parlo con tutto quello che curo. Non tutto risponde, e a volte mi dispiace.",
	},
	["cls.priest.heal.w33.bid.051"] = {
		"alza un dito: aspettare. Il dito resta su un bel pezzo.",
		"mostra il palmo aperto, come per fermare un carro, e lo abbassa con molta calma.",
	},
	["cls.priest.heal.w33.bid.052"] = {
		"indica per terra, due volte. Vuol dire giù, e non è un consiglio.",
		"dice una parola sola, siediti, poi incrocia le braccia e aspetta.",
	},
	["cls.priest.heal.w33.bid.053"] = {
		"conta le raccomandazioni sulle dita, finisce le dita e ricomincia da capo.",
		"elenca le cose da non fare. L'elenco è lungo, e si allunga.",
	},
	["cls.priest.heal.w33.bid.054"] = {
		"ripete la stessa istruzione, parola per parola, un po' più adagio.",
		"lo dice per la terza volta, con lo stesso identico tono della prima.",
	},
	["cls.priest.heal.w33.bid.055"] = {
		"mima il sedersi, poi il riposare, poi, con gran severità, il non correre.",
		"mostra con due dita come si cammina per un po': adagio.",
	},
	["cls.priest.heal.w33.bid.056"] = {
		"mostra con le mani quante storie sono ammesse: più o meno così.",
		"dà una dimostrazione di come ci si riposa, molto convincente, di ben due secondi.",
		"fa cenno di venire, si ferma, e lo rifà più lento: così, non di più.",
	},
	["cls.priest.heal.w33.bill.001"] = {
		"Il conto dopo! Adesso giù la testa!",
		"Faccio pagare a bernoccolo, e gli affari vanno a gonfie vele!",
	},
	["cls.priest.heal.w33.bill.002"] = {
		"La mia tariffa: sentirmi dire che avevo ragione.",
		"Pagami in silenzio. Nel senso che voglio il silenzio.",
	},
	["cls.priest.heal.w33.bill.003"] = {
		"Il conto? No, no. Te lo rinfaccio e basta.",
		"Non mi devi niente. Te lo ricorderò a ogni pasto.",
		"È un regalo. Di quelli che poi si nominano sempre.",
	},
	["cls.priest.heal.w33.bill.004"] = {
		"Mi devi una birra, e la scelgo io.",
		"Offri tu da bere. Roba col tappo, non dal secchio.",
		"Fa un bicchiere di quello buono.",
	},
	["cls.priest.heal.w33.bill.005"] = {
		"Voce per voce: una preghiera, due sospiri, un'occhiataccia in omaggio.",
		"Una cura e una predica. Separate non le vendo.",
	},
	["cls.priest.heal.w33.bill.006"] = {
		"Le scuse si pagano a parte.",
		"Per le scuse chiedo il doppio. Se sono belle, faccio uno sconto.",
	},
	["cls.priest.heal.w33.bill.007"] = {
		"Due monete di rame che ti rivedo presto. Mandami in rovina, ti prego.",
		"Scommetto che torni prima che io finisca la fra... visto?",
	},
	["cls.priest.heal.w33.bill.008"] = {
		"Su di te scommetterei. Poco. Un bottone.",
		"Punterei dei bei soldi, su di te. Di qualcun altro.",
		"Ti danno perdente. Io ci sto lo stesso.",
	},
	["cls.priest.heal.w33.bill.009"] = {
		"Promettimi dieci minuti di pace. Cinque? Due?",
		"Dammi il tempo di sedermi. Non chiedo altro.",
		"Potresti non romperti finché non lo dico io?",
	},
	["cls.priest.heal.w33.bill.010"] = {
		"Trattala bene per una settimana, e poi è tua.",
		"È in prestito. La rivoglio senza un graffio.",
	},
	["cls.priest.heal.w33.bill.011"] = {
		"Io non dico com'è successo, tu non dici quanto ho riso.",
		"Il tuo segreto è al sicuro. A meno che non ci sia un bel pubblico.",
	},
	["cls.priest.heal.w33.bill.012"] = {
		"Facciamo cambio: la mia preghiera per la tua fortuna. Anzi, tienitela.",
		"Mi metterei al tuo posto, ma ho visto che posti scegli.",
	},
	["cls.priest.heal.w33.bill.013"] = {
		"Se sorridi, metà prezzo.",
		"Per un sorriso faccio lo sconto. Per un grugnito, la predica.",
	},
	["cls.priest.heal.w33.bill.014"] = {
		"Accetto mele, formaggio e sincero pentimento.",
		"Si può pagare in formaggio. In canzoni, meglio di no.",
		"Niente mele? Vanno bene le pere.",
	},
	["cls.priest.heal.w33.bill.015"] = {
		"Facciamo un patto: tu ti fai meno male, io mi lamento meno. Lo so, lo so.",
		"Tu riduci i guai, io riduco le prediche.",
	},
	["cls.priest.heal.w33.bill.016"] = {
		"Lo metterei sul tuo conto, ma è finita la pagina.",
		"Il tuo conto? Lo uso come fermaporta.",
	},
	["cls.priest.heal.w33.bill.017"] = {
		"Un giorno ti chiederò un favore. Ci sarà da portare roba.",
		"Riscuoto quando meno te l'aspetti. Di solito c'è di mezzo un armadio.",
	},
	["cls.priest.heal.w33.bill.018"] = {
		"Si accettano lusinghe. Comincia dalla voce.",
		"I complimenti da questa parte. Dall'altro orecchio non ci sento.",
	},
	["cls.priest.heal.w33.bill.019"] = {
		"Centinaia di pazienti, e di chi mi lamenterò? Di te.",
		"Dopo tanti anni riesco ancora a stupirmi. Grazie, direi.",
	},
	["cls.priest.heal.w33.bill.020"] = {
		"Venti, e poi ne capita un'altra. Diciannove.",
		"Quanto durerà? Più che sperarci, ci scommetterei.",
	},
	["cls.priest.heal.w33.bill.021"] = {
		"Cosa scrivo sul conto? Varie ed eventuali.",
		"Se mandassi i conti, mi servirebbe un mulo per le consegne.",
		"Conto: vedi conto precedente.",
	},
	["cls.priest.heal.w33.bill.022"] = {
		"Un uovo a cura, non chiedo di più. Sarei il terrore dei pollai.",
		"Se mi pagassero in uova, avrei una fortuna e una gran nausea di frittata.",
	},
	["cls.priest.heal.w33.bill.023"] = {
		"Avevo scommesso con me che non sarebbe servito. Mi devo una moneta.",
		"A scommettere sulla quiete, chi cura finisce sul lastrico.",
	},
	["cls.priest.heal.w33.bill.024"] = {
		"tende il palmo come per una moneta, poi condona il debito con un gesto.",
		"strofina pollice e indice con aria speranzosa, e la cosa finisce lì.",
	},
	["cls.priest.heal.w33.bill.025"] = {
		"alza un dito per ogni voce, e presto le dita non bastano.",
		"scrive nell'aria una lunga somma, con un dito, e la sottolinea due volte.",
	},
	["cls.priest.heal.w33.bill.026"] = {
		"grida un prezzo che nel frastuono non sente nessuno.",
		"urla qualcosa, metà consiglio e metà insulto, e l'accompagna col braccio.",
	},
	["cls.priest.heal.w33.bill.027"] = {
		"traccia nell'aria un segno, come su un elenco, e poi un punto interrogativo.",
		"soppesa una borsa immaginaria e scuote la testa.",
	},
	["cls.priest.heal.w33.enough.001"] = {
		"Può andare. Il lavoro di fino lo tengo per chi se ne accorge.",
		"Passabile. Tanto nessuno lo mette in cornice.",
	},
	["cls.priest.heal.w33.enough.002"] = {
		"Cammino e mi lamento: il necessario c'è.",
		"Per camminare basta. Per litigare, pure.",
	},
	["cls.priest.heal.w33.enough.003"] = {
		"preme due dita dove faceva male, ci pensa, e lascia ricadere la manica.",
		"tasta il punto, soppesa la risposta e tira giù la manica.",
	},
	["cls.priest.heal.w33.enough.004"] = {
		"Ormai quella zoppia la chiamavo andatura.",
		"Quasi quasi lo zoppicare lo spacciavo per passo.",
		"Un miglio in più, e davo un nome allo zoppicare.",
	},
	["cls.priest.heal.w33.enough.005"] = {
		"L'ho sopportato finché ho potuto far finta di non contare.",
		"Da quanto lo sopportavo? Abbastanza da non sentire più i miei lamenti.",
	},
	["cls.priest.heal.w33.enough.006"] = {
		"A un ponte nessuno chiede di essere bello. Gli si chiede di reggere il carro.",
		"Se regge il carro, è un buon ponte. Con me vale lo stesso.",
	},
	["cls.priest.heal.w33.enough.007"] = {
		"Terrà, in attesa di meglio.",
		"Per adesso va, e a me serve adesso.",
	},
	["cls.priest.heal.w33.enough.008"] = {
		"Essere in ordine non serve. Serve esserci alla fine.",
		"La bella figura, dopo. Adesso reggersi.",
	},
	["cls.priest.heal.w33.enough.009"] = {
		"Quel che ne resta, se ne resta, lo porto io.",
		"Se qualcosa è rimasto, venga pure con me.",
		"Il resto lo tengo.",
	},
	["cls.priest.heal.w33.enough.010"] = {
		"Certi acciacchi si guadagnano il posto: mi dicono da che lato stare in guardia.",
		"A poter scegliere, un acciacco lo lascerei. Per promemoria.",
	},
	["cls.priest.heal.w33.enough.011"] = {
		"Nessuno brucia tutta la legnaia per asciugare un calzino.",
		"Un calzino bagnato, un ceppo. La legnaia non si tocca.",
	},
	["cls.priest.heal.w33.enough.012"] = {
		"Basta così. Di più sarebbe vanità.",
		"Oltre, è decorazione.",
		"Niente fronzoli.",
	},
	["cls.priest.heal.w33.enough.013"] = {
		"si raddrizza per gradi, come chi prova quanto peso regge una mensola.",
		"carica il peso poco alla volta, come su una mensola sospetta.",
	},
	["cls.priest.heal.w33.enough.014"] = {
		"Quand'è che basta? Quando le frasi torno a finirle io.",
		"Abbastanza vuol dire riuscire a pensare ad altro.",
	},
	["cls.priest.heal.w33.enough.015"] = {
		"Il livido, se c'è, resti pure. Il viola mi dona.",
		"I lividi li tengo: si intonano alla cintura.",
	},
	["cls.priest.heal.w33.enough.016"] = {
		"Certi dolori li scavalco, come un cane sulla soglia. Quello no.",
		"Con certi dolori si può fare un programma. Quello il programma lo faceva lui.",
	},
	["cls.priest.heal.w33.enough.017"] = {
		"annuisce una volta, come un cuoco davanti a un sugo che meglio di così non viene.",
		"fa il cenno del cuoco davanti al sugo: passabile.",
	},
	["cls.priest.heal.w33.enough.018"] = {
		"Può bastare! A che punto ero?",
		"Fin qui va bene. Dunque, dicevi?",
	},
	["cls.priest.heal.w33.enough.019"] = {
		"Una parte di me rivorrebbe tutto com'era. Il resto si prende un braccio che funziona.",
		"Com'era prima? Forse. Funziona? Sì.",
	},
	["cls.priest.heal.w33.enough.020"] = {
		"Mezzo secchio subito vale più di uno pieno in ritardo.",
		"Un secchio può anche non essere pieno, purché arrivi all'incendio.",
	},
	["cls.priest.heal.w33.enough.021"] = {
		"lascia andare il proprio gomito un dito dopo l'altro, quasi che il braccio potesse ripensarci.",
		"molla il braccio pian piano, e intanto lo tiene d'occhio.",
	},
	["cls.priest.heal.w33.enough.022"] = {
		"Uno steccato con un palo storto le capre le tiene lo stesso.",
		"Un palo è storto, le capre sono dentro. Buono steccato.",
		"Per le capre è dritto abbastanza.",
	},
	["cls.priest.heal.w33.enough.023"] = {
		"Storto, ma è mio e si muove.",
		"Si muove. Non gli chiedo di ballare.",
		"Ballare no. Camminare, forse.",
	},
	["cls.priest.heal.w33.enough.024"] = {
		"Si toglie la parte ammaccata e la mela è buona. Vale anche per le persone.",
		"Per un'ammaccatura nessuno butta la mela.",
	},
	["cls.priest.heal.w33.enough.025"] = {
		"Per avere di più dovrei stendermi.",
		"Per fare meglio dovrei stare senza muovermi. Quindi no.",
	},
	["cls.priest.heal.w33.enough.026"] = {
		"Lo volevo perfetto, svelto e gratis. Ho avuto una spalla che gira.",
		"Perfetto, svelto, gratis: tutti e tre non si danno mai.",
		"La spalla gira. Ritiro le altre pretese.",
	},
	["cls.priest.heal.w33.enough.027"] = {
		"muove una spalla, poi l'altra, le confronta e accetta la differenza.",
		"mette a confronto le due spalle e lascia correre.",
	},
	["cls.priest.heal.w33.enough.028"] = {
		"Ce la fa per la prossima cosa? Allora non ho altre domande.",
		"Per la prossima cosa questo corpo va bene. Di quella dopo non gli chiedo.",
	},
	["cls.priest.heal.w33.enough.029"] = {
		"Scricchiola, quindi funziona.",
		"Scricchiola? Allora durerà.",
	},
	["cls.priest.heal.w33.enough.030"] = {
		"Due gambe buone. C'è chi ha portato corone con meno.",
		"Gambe, due. Braccia, due. Un patrimonio.",
	},
	["cls.priest.heal.w33.enough.031"] = {
		"prova un passo, poi un altro, e del terzo fa a meno.",
		"fa due passi di prova e pare non chiedere altro.",
	},
	["cls.priest.heal.w33.enough.032"] = {
		"Inutile lucidare. Funziona.",
		"Funziona. Giù le mani, e parlo delle mie.",
	},
	["cls.priest.heal.w33.enough.033"] = {
		"Un miglio di pazienza, come per gli stivali nuovi.",
		"Una spalla rimessa è come uno stivale nuovo: prima di maledirla, dalle un miglio.",
	},
	["cls.priest.heal.w33.enough.034"] = {
		"raddrizza la cintura, la prova col pollice e lascia il resto com'è.",
		"mette dritta la cintura e lascia storto tutto il resto.",
	},
	["cls.priest.heal.w33.enough.035"] = {
		"strizza gli occhi come un muratore che si chiede se al muro serva un'altra fila.",
		"giudica il risultato a occhio, da muratore.",
	},
	["cls.priest.heal.w33.enough.036"] = {
		"fa per toccare un'altra volta il punto dolente, si ferma a metà e dà alla mano qualcosa di meglio da fare.",
		"sta per controllare una seconda volta, poi si fa bastare la prima.",
	},
	["cls.priest.heal.w33.enough.037"] = {
		"muove le dita, una per una, e arriva al numero previsto.",
		"scuote una mano, poi l'altra: fanno il paio, più o meno.",
	},
	["cls.priest.heal.w33.enough.038"] = {
		"si dà due pacche sulla spalla, come a un mulo che ha accettato di ripartire.",
		"ringrazia la spalla con una pacca, da mulattiere.",
	},
	["cls.priest.heal.w33.flesh.001"] = {
		"Prude. Non avrei mai creduto di rallegrarmi per un prurito.",
		"È cominciato il prurito. Allora qualcosa si muove.",
		"Prude già. Giù le unghie.",
	},
	["cls.priest.heal.w33.flesh.002"] = {
		"si gratta tutt'intorno al punto guarito, mai proprio sopra.",
		"avvicina un'unghia al prurito, poi nasconde quella mano dietro la schiena.",
	},
	["cls.priest.heal.w33.flesh.003"] = {
		"Ahi. Ahi. Oh. Così va meglio.",
		"Ahi! No, continua pure. È che sta funzionando.",
		"Ahi. A posto. Ahi. A posto.",
	},
	["cls.priest.heal.w33.flesh.004"] = {
		"Tira, come una camicia abbottonata all'asola sbagliata.",
		"Sotto la pelle si è spostato tutto di un dito a sinistra.",
	},
	["cls.priest.heal.w33.flesh.005"] = {
		"Un attimo fa stava nelle costole. Adesso è nell'anca. Dove vuole andare?",
		"Il dolore ha fatto fagotto ed è sceso di due costole.",
	},
	["cls.priest.heal.w33.flesh.006"] = {
		"Per tutto il tempo ho protetto il punto sbagliato. È un palmo più giù.",
		"Punto sbagliato. Più giù. Quello.",
	},
	["cls.priest.heal.w33.flesh.007"] = {
		"Adesso che il resto tace, si fa sentire un dente. Aspettava il suo turno.",
		"E adesso il dente. Figurarsi se mancava il dente.",
	},
	["cls.priest.heal.w33.flesh.008"] = {
		"si passa la lingua sui denti, contandoli, e il totale pare {g:soddisfarlo|soddisfarla}.",
		"spinge con la lingua un dente che ballava. Il dente spinge a sua volta.",
	},
	["cls.priest.heal.w33.flesh.009"] = {
		"Denti: presenti tutti. Uno si è offeso.",
		"Per un po' niente croste dure, grazie.",
	},
	["cls.priest.heal.w33.flesh.010"] = {
		"Prima si intorpidisce. Poi si ricorda di chi è.",
		"Torpore, poi spilli, poi un risveglio fin troppo brusco.",
	},
	["cls.priest.heal.w33.flesh.011"] = {
		"Spilli, giù giù fino al tallone. Uffa.",
		"Mi si è addormentato un piede. Proprio adesso.",
	},
	["cls.priest.heal.w33.flesh.012"] = {
		"Due costole stanno litigando, e io ci sto in mezzo.",
		"Qualcosa ha fatto clic tra le costole. Era un buon segno?",
		"Clic. Clic buono o clic cattivo?",
	},
	["cls.priest.heal.w33.flesh.013"] = {
		"Si è sentito solo da qui? Era la mia spalla.",
		"Quello schiocco ero io. Tutto a posto. Credo.",
	},
	["cls.priest.heal.w33.flesh.014"] = {
		"Resta una piccola conca. Saprò dove trovarla.",
		"Il male se ne va e lascia la sua sagoma.",
		"Sparito, tranne i bordi.",
	},
	["cls.priest.heal.w33.flesh.015"] = {
		"preme col pollice il punto guarito, fa una smorfia, e preme un'altra volta per sicurezza.",
		"stuzzica il punto dolente. Poi lo stuzzica più forte.",
	},
	["cls.priest.heal.w33.flesh.016"] = {
		"Pelle nuova: sente ogni piega della manica.",
		"Questa pelle non sa niente del mondo. Le dà fastidio perfino la stoffa.",
		"Pelle nuova. Per lei è tutto una novità.",
	},
	["cls.priest.heal.w33.flesh.017"] = {
		"scosta la manica dal punto tenero e la lascia pendere larga.",
		"arrotola una manica sopra il gomito, lontano dalla pelle che pizzica.",
	},
	["cls.priest.heal.w33.flesh.018"] = {
		"Perché mi formicola il ginocchio, se ho curato il braccio?",
		"Curo il braccio e risponde il ginocchio. Chi l'ha disegnata, questa mappa?",
	},
	["cls.priest.heal.w33.flesh.019"] = {
		"Ho un muscolo lì? Ho un muscolo lì.",
		"Sotto la scapola c'è un muscolo che nessuno mi aveva mai presentato.",
		"Ah, a questo serve una scapola.",
	},
	["cls.priest.heal.w33.flesh.020"] = {
		"Trovato. È quello il punto. Che nessuno lo tocchi.",
		"Il posto è questo. Con un gesso ci farei un cerchio attorno.",
	},
	["cls.priest.heal.w33.flesh.021"] = {
		"Diventerà viola, poi verde, poi giallo come carta vecchia.",
		"Viola fra poco, poi verde. Sono una tavolozza.",
	},
	["cls.priest.heal.w33.flesh.022"] = {
		"Il gonfiore se ne va come la folla dopo un discorso: borbottando.",
		"Meno gonfio. Sotto c'erano delle nocche.",
	},
	["cls.priest.heal.w33.flesh.023"] = {
		"Ah! Mi sento di nuovo le dita!",
		"Mi è tornato il braccio! Ti era mancato?",
	},
	["cls.priest.heal.w33.flesh.024"] = {
		"Quella gamba mi serviva. Me la sono ripresa.",
		"Quella costola la stavo usando!",
	},
	["cls.priest.heal.w33.flesh.025"] = {
		"Brucia, entrando. Conto le ossa che attraversa.",
		"Ogni ferita mi fa male due volte: quando si apre e quando guarisce.",
		"Ah, ecco dove c'è ancora un nervo vivo.",
	},
	["cls.priest.heal.w33.flesh.026"] = {
		"La cura brucia più del taglio. Come sempre.",
		"Il fumo? Sono solo io che guarisco.",
	},
	["cls.priest.heal.w33.flesh.027"] = {
		"si irrigidisce, la mascella serrata, mentre la cura brucia sotto la pelle.",
		"tiene la stoffa lontana dalla pelle che fuma, e aspetta.",
	},
	["cls.priest.heal.w33.flesh.028"] = {
		"La carne si chiude su punti che credevo di non usare più.",
		"Carne morta, e impara ancora. Che testarda.",
	},
	["cls.priest.heal.w33.flesh.029"] = {
		"Questo dito è mio? Adesso sì.",
		"Date un'occhiata per terra: mi manca un dito?",
	},
	["cls.priest.heal.w33.flesh.030"] = {
		"Il respiro scende fino in fondo e non trova più niente di appuntito.",
		"Riesco a inspirare contando oltre il quattro.",
	},
	["cls.priest.heal.w33.flesh.031"] = {
		"Inspirare: bene. Espirare: bene. Ridere: meglio di no.",
		"Che nessuno faccia battute. Le costole non reggono.",
	},
	["cls.priest.heal.w33.flesh.032"] = {
		"prende un respiro prudente, si ferma a metà e osa l'altra metà.",
		"inspira a piccoli sorsi, come chi entra nell'acqua fredda.",
	},
	["cls.priest.heal.w33.flesh.033"] = {
		"Il cuore si è trasferito nella ferita e bussa da dentro.",
		"La ferita ha un battito tutto suo. Sta rallentando.",
	},
	["cls.priest.heal.w33.flesh.034"] = {
		"Un momento. Ho il cuore in un orecchio.",
		"Mi sento il battito, e va fuori tempo.",
	},
	["cls.priest.heal.w33.flesh.035"] = {
		"Perché guarire mette fame?",
		"La carne si chiude e lo stomaco si apre. Sempre così.",
	},
	["cls.priest.heal.w33.flesh.036"] = {
		"ha un brivido, uno solo, dal collo in giù, mentre la cura si assesta.",
		"si strofina via la pelle d'oca dalle braccia.",
	},
	["cls.priest.heal.w33.flesh.037"] = {
		"Questa cicatrice si raggrinzirà, come una bocca che sta per protestare.",
		"Una cicatrice a forma di virgola. Dunque, continua.",
	},
	["cls.priest.heal.w33.flesh.038"] = {
		"confronta due cicatrici sullo stesso avambraccio, e pare preferire la più vecchia.",
		"passa il pollice sulla cicatrice fresca, come per stirarla.",
	},
	["cls.priest.heal.w33.flesh.039"] = {
		"La mano è andata lì prima che sapessi di avere male.",
		"L'ha saputo prima la mano. La testa ci arriva adesso.",
		"Da quanto tempo tengo lì la mano?",
	},
	["cls.priest.heal.w33.flesh.040"] = {
		"Guarire sa di ferro. Perché sa sempre di ferro?",
		"Sapore di rame sulla lingua. Allora ha preso.",
	},
	["cls.priest.heal.w33.flesh.041"] = {
		"Il ronzio si assottiglia, e dietro c'è il mondo.",
		"Un orecchio è tornato. L'altro ci sta pensando.",
	},
	["cls.priest.heal.w33.flesh.042"] = {
		"Come? Dimmelo da questa parte.",
		"Più forte, per favore. Quell'orecchio sta ancora guarendo.",
	},
	["cls.priest.heal.w33.flesh.043"] = {
		"Due di tutto. Uno di tutto. Bene, uno.",
		"I contorni delle cose hanno smesso di passeggiare.",
	},
	["cls.priest.heal.w33.flesh.044"] = {
		"si copre un occhio, poi l'altro, e confronta.",
		"sbatte le palpebre, si conta le dita e annuisce.",
	},
	["cls.priest.heal.w33.flesh.045"] = {
		"Fa meno male se smetto di chiederglielo.",
		"Lascialo in pace, e se ne dimentica.",
		"Non pensare al ginocchio. Il ginocchio. Accidenti.",
	},
	["cls.priest.heal.w33.flesh.046"] = {
		"Di che genere? Né acuto né profondo. Un chiodo che spunta nello stivale.",
		"Dove? Qui. Come? Come un sassolino nella scarpa, però nell'anca.",
	},
	["cls.priest.heal.w33.flesh.047"] = {
		"Il dolore è un pessimo testimone. Sa dire soltanto: qui, qui, qui.",
		"Qui, dice. Qui. Sì, ho capito.",
	},
	["cls.priest.heal.w33.flesh.048"] = {
		"Sento i bordi che si cercano.",
		"Le due rive del taglio si stringono la mano.",
		"Si chiude da un capo, come una borsa.",
	},
	["cls.priest.heal.w33.flesh.049"] = {
		"guarda la pelle che si riaccosta con l'interesse di chi osserva le formiche.",
		"si china a guardare la ferita, fin quasi a toccarla col viso.",
	},
	["cls.priest.heal.w33.flesh.050"] = {
		"Che schifo. Però è affascinante. Però che schifo.",
		"Non guardatela mentre si chiude. Io l'ho appena fatto.",
	},
	["cls.priest.heal.w33.flesh.051"] = {
		"Di chi è questo gomito tanto aguzzo? Mio, a quanto pare.",
		"Che gomito appuntito. Giravo {g:armato|armata} e non lo sapevo.",
	},
	["cls.priest.heal.w33.flesh.052"] = {
		"Il corpo aveva già cominciato per conto suo. Io gli ho solo messo fretta.",
		"Si stava già chiudendo. Io ho dato una spinta.",
	},
	["cls.priest.heal.w33.flesh.053"] = {
		"Mi tengo le costole come una tazza incrinata, e nemmeno me ne accorgo.",
		"Giù le mani dalle costole. Non sei una tazza incrinata.",
	},
	["cls.priest.heal.w33.flesh.054"] = {
		"si scopre un braccio ancora stretto alla vita, e lo scioglie.",
		"si stacca un braccio dal fianco, con l'aria di non sapere chi ce l'abbia messo.",
	},
	["cls.priest.heal.w33.flesh.055"] = {
		"Posso mollare la presa. Denti. Mani. Perfino i piedi.",
		"Ma quando ho stretto tutta questa roba?",
	},
	["cls.priest.heal.w33.flesh.056"] = {
		"Da quel lato no! L'ho appena sistemato!",
		"Prova a sinistra. A destra è vernice fresca.",
	},
	["cls.priest.heal.w33.flesh.057"] = {
		"tiene il fianco guarito lontano dal nemico.",
		"stringe un braccio contro il fianco e affronta il nemico di sbieco.",
	},
	["cls.priest.heal.w33.flesh.058"] = {
		"Fa male appena. Aspetta solo che io mi fermi.",
		"Lo sentirò quando smetto di muovermi. Dunque, muoversi.",
	},
	["cls.priest.heal.w33.flesh.059"] = {
		"Un corpo è fatto soprattutto di pezzi che non noti.",
		"Mi ero {g:dimenticato|dimenticata} del tallone sinistro. Me l'ha ricordato lui.",
	},
	["cls.priest.heal.w33.flesh.060"] = {
		"Il mignolo del piede. Tutta questa scena per il mignolo del piede.",
		"Fra tanti posti, proprio un dito del piede.",
	},
	["cls.priest.heal.w33.flesh.061"] = {
		"Il punto guarito mi tratta con freddezza, come un ospite a tavola.",
		"Salve, pelle. Mai vista prima.",
	},
	["cls.priest.heal.w33.flesh.062"] = {
		"trasale al tocco delle proprie dita, e le guarda male.",
		"allunga la mano verso il punto dolente, si ferma prima e gira al largo.",
	},
	["cls.priest.heal.w33.flesh.063"] = {
		"Che dita fredde. Mi chiedo scusa.",
		"Mani gelide! Ma di chi... ah.",
	},
	["cls.priest.heal.w33.flesh.064"] = {
		"A lamentarsi è la pelle. L'osso non dice niente, e io mi fido dell'osso.",
		"L'osso tace. Meno male: le ossa non esagerano.",
	},
	["cls.priest.heal.w33.flesh.065"] = {
		"Quello grosso faceva baccano. Adesso sento i piccoli che aveva dietro.",
		"Il più grosso tace. Salve, piccoletti.",
	},
	["cls.priest.heal.w33.flesh.066"] = {
		"Il corpo perdona più in fretta di me.",
		"La gamba ha già perdonato. Io no.",
	},
	["cls.priest.heal.w33.giving.001"] = {
		"Mica è bontà. È che a guardare non resisto.",
		"C'è chi vede qualcuno star male e tira dritto. Vorrei sapere come fa.",
		"Girarmi dall'altra parte? Ci ho provato.",
	},
	["cls.priest.heal.w33.giving.002"] = {
		"Non è che aspetti un grazie. È che sto qui.",
		"Se il grazie non arriva me ne accorgo, e poi mi secca essermene {g:accorto|accorta}.",
	},
	["cls.priest.heal.w33.giving.003"] = {
		"Se mi ringraziano, mi studio gli stivali.",
		"Davanti a un grazie non so mai dove mettere le braccia.",
		"Un grazie, e divento un pezzo di legno.",
	},
	["cls.priest.heal.w33.giving.004"] = {
		"E con questa quante sono? No. Lascia perdere.",
		"Niente registro. Se comincio a segnare, comincio anche ad aspettarmi qualcosa.",
		"I numeri li lascio agli esattori.",
	},
	["cls.priest.heal.w33.giving.005"] = {
		"Essere utili fa piacere. È così che ti incastrano.",
		"Qualcuno è nei guai e io trotto, come un cane al fischio.",
	},
	["cls.priest.heal.w33.giving.006"] = {
		"Prima o poi imparerò a dire di no.",
		"Dovrei mettermi un limite. Poi dovrei trovare chi me lo fa rispettare.",
		"A rifiutare mi eserciterò con le cose piccole. Un biscotto, magari.",
	},
	["cls.priest.heal.w33.giving.007"] = {
		"Grandi sentimenti? Mi chiedevo dove avessi messo la borsa.",
		"A metà della buona azione mi è venuto in mente uno stivale slacciato.",
	},
	["cls.priest.heal.w33.giving.008"] = {
		"Lavoro pulito. Pensarlo, in silenzio, mi è permesso.",
		"Bel lavoro. Mi basterebbe una persona che ne capisse abbastanza da dirlo.",
		"Preciso. Molto preciso. Ora basta, però.",
	},
	["cls.priest.heal.w33.giving.009"] = {
		"Attenzione. Quello era quasi compiacimento.",
		"Mi sento in faccia un'aria soddisfatta. Via, subito.",
	},
	["cls.priest.heal.w33.giving.010"] = {
		"Il nome non me lo chiedono. In fondo mi piace.",
		"Metà della gente che ho aiutato non mi riconoscerebbe tra la folla. Meglio.",
	},
	["cls.priest.heal.w33.giving.011"] = {
		"Dato di malumore. Ha funzionato lo stesso.",
		"Una preghiera brontolata vale quanto una dolce. Non ditelo a chi le fa dolci.",
		"Ho brontolato dall'inizio alla fine.",
	},
	["cls.priest.heal.w33.giving.012"] = {
		"Niente perché, adesso. Dare e basta.",
		"Perché lo faccio? Ne riparliamo quando è finita.",
		"I dubbi dopo. E in fila.",
	},
	["cls.priest.heal.w33.giving.013"] = {
		"Primo pensiero: io. Secondo pensiero: e va bene.",
		"Quella cura potevo tenermela. Ci ho pensato, e non è una bella cosa.",
	},
	["cls.priest.heal.w33.giving.014"] = {
		"E il mio bel lavoro se ne va, sulle gambe altrui.",
		"Ci appenderei un cartellino: attenzione, è costato fatica.",
	},
	["cls.priest.heal.w33.giving.015"] = {
		"Quel che è dato è dato. Come si spende, non lo decido io.",
		"Magari finirà in qualche sciocchezza. Non posso tenere anche le redini.",
	},
	["cls.priest.heal.w33.giving.016"] = {
		"Come prestare un bel mantello. So già che non torna a casa.",
		"Un prestito senza scadenza. Si chiamerà regalo, immagino.",
	},
	["cls.priest.heal.w33.giving.017"] = {
		"Anni fa volevo i grazie. Poi la paga. Adesso mi basta una sedia.",
		"Con gli anni i desideri si accorciano. Una sedia. Una porta che chiude.",
	},
	["cls.priest.heal.w33.giving.018"] = {
		"La carità mette fame. Nessun credo ti avvisa.",
		"Dopo una cosa così mangerei una forma di formaggio. Con la crosta.",
	},
	["cls.priest.heal.w33.giving.019"] = {
		"Sono tra i morti e mi occupo ancora della gente. Bel riposo.",
		"I morti dovrebbero starsene tranquilli. E invece eccomi qui, a fare la balia.",
	},
	["cls.priest.heal.w33.giving.020"] = {
		"Roba da poco? Che lo credano pure.",
		"A chi cura non si chiede mai come va. Tanto direi: bene.",
	},
	["cls.priest.heal.w33.giving.021"] = {
		"respinge con un gesto un grazie che nessuno ha ancora detto.",
		"alza il palmo per fermare un ringraziamento, ammesso che stesse arrivando.",
	},
	["cls.priest.heal.w33.giving.022"] = {
		"comincia a contare sulle dita, poi le richiude.",
		"apre la mano come per tenere un conto, e ne fa un pugno.",
	},
	["cls.priest.heal.w33.giving.023"] = {
		"si guarda il palmo vuoto come se il resto non tornasse.",
		"volta il palmo all'insù, non ci trova niente, e ha l'aria di saperlo già.",
	},
	["cls.priest.heal.w33.giving.024"] = {
		"fa il cenno che un muratore fa a un muro finito.",
		"squadra il lavoro come un muratore davanti al muro, e non aggiunge niente.",
	},
	["cls.priest.heal.w33.giving.025"] = {
		"fa un passo indietro, per non farsi ringraziare da vicino.",
		"trova qualcosa da studiare in lontananza, finché non passa il pericolo di un grazie.",
	},
	["cls.priest.heal.w33.giving.026"] = {
		"dà senza guardare, e già si volta verso il prossimo guaio.",
		"distribuisce la preghiera come pane sotto assedio: non c'è tempo di vedere chi mangia.",
	},
	["cls.priest.heal.w33.giving.027"] = {
		"sorride a nessuno, se ne accorge e smette.",
		"si concede mezzo sorriso, e l'altra metà la mette via.",
	},
	["cls.priest.heal.w33.giving.028"] = {
		"si tira su le maniche. C'è sempre qualcuno.",
		"arrotola una manica scivolata giù, come se il lavoro avesse un seguito.",
	},
	["cls.priest.heal.w33.giving.029"] = {
		"canticchia due note, non di più, come chi torna da una commissione.",
		"si fa {g:silenzioso|silenziosa}, come chi ha appena posato un vassoio colmo.",
	},
	["cls.priest.heal.w33.giving.030"] = {
		"distoglie lo sguardo per {g:primo|prima}, come chi è {g:sorpreso|sorpresa} a regalare.",
		"guarda un istante, poi altrove, come si fa quando qualcuno apre un regalo.",
	},
	["cls.priest.heal.w33.giving.031"] = {
		"alza le spalle, come se fosse roba che avanzava.",
		"fa un piccolo gesto: prendi pure, era d'impiccio.",
		"agita una mano: roba da poco.",
	},
	["cls.priest.heal.w33.giving.032"] = {
		"fa le parti come con l'ultima pagnotta, davanti alla folla.",
		"tiene un braccio stretto al fianco, per serbare qualcosa a chi chiamerà dopo.",
	},
	["cls.priest.heal.w33.giving.033"] = {
		"accenna un inchino, più al lavoro che a qualcuno.",
		"abbassa il mento una volta, come uno scrivano che chiude un piccolo conto.",
	},
	["cls.priest.heal.w33.giving.034"] = {
		"Non mi devi niente. Non inventarti un debito.",
		"Nessun debito. Tanto perderei la ricevuta.",
	},
	["cls.priest.heal.w33.giving.035"] = {
		"Tieniti il grazie. Non so mai cosa rispondere.",
		"Mi ringrazierai dopo. Oppure no. Me ne farò una ragione.",
	},
	["cls.priest.heal.w33.giving.036"] = {
		"Tienila. Io non la usavo.",
		"Era roba mia, e adesso è tua. Curioso accordo.",
		"Prendila. Non saprei dove metterla.",
	},
	["cls.priest.heal.w33.giving.037"] = {
		"Racconta di una persona altissima. È sempre stato il mio sogno.",
		"Non serve fare il mio nome. Se proprio devi, dillo giusto.",
	},
	["cls.priest.heal.w33.giving.038"] = {
		"Niente di personale. Lo faccio a tutti.",
		"L'avrei fatto per chiunque. Non prenderla come un'offesa.",
	},
	["cls.priest.heal.w33.giving.039"] = {
		"Non ricambiare. Fai una sorpresa a qualcun altro.",
		"Pari? E chi vuole essere pari? Aiuta il prossimo che trovi.",
	},
	["cls.priest.heal.w33.giving.040"] = {
		"Gentile, io? Non si sappia in giro, o si forma la coda.",
		"Non è gentilezza. È che passavo di qui.",
	},
	["cls.priest.heal.w33.giving.041"] = {
		"E quante fanno? Mi rifiuto di saperlo.",
		"Non sto contando. Queste dita sono alzate per un altro motivo.",
	},
	["cls.priest.heal.w33.giving.042"] = {
		"Non scusarti. Ci sto apposta.",
		"Tieniti le scuse. Non saprei dove metterle.",
	},
	["cls.priest.heal.w33.giving.043"] = {
		"La prossima volta chiedi. A me non dispiace.",
		"Guarda che puoi chiamarmi. Io vengo, sai.",
	},
	["cls.priest.heal.w33.giving.044"] = {
		"È tua! Non ringraziare, usala!",
		"Prendi! A me ci penso dopo!",
	},
	["cls.priest.heal.w33.giving.045"] = {
		"A qualcuno questo lavoro deve piacere. Pare che tocchi a me.",
		"Sì, l'ho scelto io. Sì, a mente lucida.",
	},
	["cls.priest.heal.w33.giving.046"] = {
		"Niente applausi. Va be', uno.",
		"Io mi metto qui, a fare la persona modesta.",
	},
	["cls.priest.heal.w33.giving.047"] = {
		"Mica potevo tenerla in un vaso.",
		"Serve a questo. Nella credenza non migliora.",
	},
	["cls.priest.heal.w33.grumble.001"] = {
		"Ahi. No, continua. Ahi. Ho detto continua.",
		"Non mi lamento. Faccio la cronaca.",
		"Ahia. Non ho altro da aggiungere.",
	},
	["cls.priest.heal.w33.grumble.002"] = {
		"La pelle si chiude. La manica, naturalmente, no.",
		"Per i gomiti c'è una preghiera, per le maniche niente. Chi l'ha deciso?",
		"Per questa manica non c'è preghiera che tenga.",
	},
	["cls.priest.heal.w33.grumble.003"] = {
		"A chiunque altro, un piagnisteo così non lo lascerei passare.",
		"Tutte queste storie per una costola. Con un altro avrei già perso la pazienza.",
	},
	["cls.priest.heal.w33.grumble.004"] = {
		"Quel verso? Gli stivali.",
		"Nessuno ha sentito squittire nessuno. Grazie.",
		"Non ho strillato. Ho pregato, all'improvviso e in acuto.",
	},
	["cls.priest.heal.w33.grumble.005"] = {
		"E ho perso un bottone. Quello, a pregare, non ricresce.",
		"La costola mi perdonerà. Il bottone è andato per sempre.",
	},
	["cls.priest.heal.w33.grumble.006"] = {
		"Se avessi pagato, pretenderei almeno una sedia.",
		"Niente sedia, niente zuppa, niente belle parole. E questa sarebbe una cura?",
	},
	["cls.priest.heal.w33.grumble.007"] = {
		"Stupido gomito. Non tu, l'altro.",
		"Due ginocchia e una testa sola: qualcuno ha fatto economia.",
	},
	["cls.priest.heal.w33.grumble.008"] = {
		"Permetti? Sto facendo i capricci con chi mi cura.",
		"Un reclamo per volta! Prima di te c'è la spalla.",
	},
	["cls.priest.heal.w33.grumble.009"] = {
		"Quella era la manica buona!",
		"La prossima volta mira agli stivali vecchi, ti dispiace?",
	},
	["cls.priest.heal.w33.grumble.010"] = {
		"Questo livido è più grande di tutto il piano che avevo.",
		"Questo merita un nome. Qualcosa di pomposo.",
		"Come livido, ne vado quasi {g:fiero|fiera}.",
	},
	["cls.priest.heal.w33.grumble.011"] = {
		"Ah, bene, anche l'alluce. L'alluce vuole sempre dire la sua.",
		"E all'alluce chi l'ha chiesto?",
	},
	["cls.priest.heal.w33.grumble.012"] = {
		"si tira la manica strappata sul gomito, come se la manica non si notasse.",
		"solleva un polsino rovinato e gli dedica un breve, rispettoso silenzio.",
	},
	["cls.priest.heal.w33.grumble.013"] = {
		"respinge con un gesto un consiglio che nessuno ha dato.",
		"apre la bocca per protestare, trova solo se {g:stesso|stessa} da accusare, e la richiude.",
	},
	["cls.priest.heal.w33.grumble.014"] = {
		"La schiena ha da ridire. Per esteso.",
		"Il ginocchio dà la colpa all'anca, e l'anca accusa me.",
	},
	["cls.priest.heal.w33.grumble.015"] = {
		"Chi ha inventato le costole ha esagerato col numero.",
		"Le costole. Ce n'è un mucchio, e nemmeno una con un po' di giudizio.",
	},
	["cls.priest.heal.w33.grumble.016"] = {
		"finge di esaminarsi uno stivale finché il bruciore non passa.",
		"canticchia forte sul punto che duole, come se la cosa ingannasse qualcuno.",
	},
	["cls.priest.heal.w33.grumble.017"] = {
		"Piede sinistro, mi hai {g:deluso|delusa} parecchio.",
		"A quella delle due gambe che ha cominciato: so che sei stata tu.",
	},
	["cls.priest.heal.w33.grumble.018"] = {
		"Per un bel pezzo, su questa storia, non mi si potrà sopportare.",
		"Questa spalla la tirerò fuori in ogni discorso.",
	},
	["cls.priest.heal.w33.grumble.019"] = {
		"Tengo il muso. Ho il permesso di chi mi cura.",
		"E adesso un broncio lungo e meritato.",
	},
	["cls.priest.heal.w33.grumble.020"] = {
		"La costola l'ho sentita. Ho deciso di ignorarla.",
		"Costola, hai detto la tua. Adesso zitta.",
	},
	["cls.priest.heal.w33.grumble.021"] = {
		"Che si sappia: ero {g:contrario|contraria}.",
		"Non era il caso! Ha funzionato, ma non era il caso.",
	},
	["cls.priest.heal.w33.grumble.022"] = {
		"in mezzo a tutto quanto trova il tempo di mostrarsi profondamente {g:offeso|offesa}.",
		"agita un polsino floscio verso il nemico, come una prova a carico.",
	},
	["cls.priest.heal.w33.grumble.023"] = {
		"Storto, ingrato, e per giunta prude. Parlo del braccio.",
		"Il braccio funziona. Lo fa per dispetto.",
	},
	["cls.priest.heal.w33.grumble.024"] = {
		"Che dita fredde! Di chi sono? Ah. Mie.",
		"Scaldarsi le dita prima, no? Che modi.",
	},
	["cls.priest.heal.w33.grumble.025"] = {
		"Certe rampe di scale mi hanno {g:trattato|trattata} con più riguardo.",
		"Piano! Guarda che lì sotto ci sono io.",
	},
	["cls.priest.heal.w33.grumble.026"] = {
		"Gli stivali sono intatti. Ovvio: sono quelli che detesto.",
		"Si strappa sempre la roba che mi piace. La cintura brutta, invece, è eterna.",
	},
	["cls.priest.heal.w33.grumble.027"] = {
		"Tutto a posto. Tutto a posto. Ma è normale che scrocchi?",
		"Questo scrocchio è nuovo.",
		"Non sapevo che le spalle facessero anche rumore.",
	},
	["cls.priest.heal.w33.grumble.028"] = {
		"Era tanto difficile? Sì, grazie dell'interessamento.",
		"Valeva la pena di fare tante storie? Sì. Le rifarei.",
	},
	["cls.priest.heal.w33.grumble.029"] = {
		"Quella spalla no! L'avevo appena convinta.",
		"L'avevo appena sistemata! Un po' di rispetto per chi lavora!",
	},
	["cls.priest.heal.w33.grumble.030"] = {
		"Da ricordare: lamentarsi dopo, e a lungo.",
		"I lamenti dopo. Adesso testa bassa.",
	},
	["cls.priest.heal.w33.grumble.031"] = {
		"Un buco nella manica, e naturalmente dal lato che si vede.",
		"Diciamo che è una manica estiva.",
		"Uno strappo così dà carattere. Alla manica, intendo.",
	},
	["cls.priest.heal.w33.grumble.032"] = {
		"Protesterei con chi ha in custodia questo corpo, ma temo di essere io.",
		"Ma chi si occupa di questo corpo? Nessuno, si vede.",
	},
	["cls.priest.heal.w33.grumble.033"] = {
		"Va meglio. Adesso ha da ridire lo stomaco.",
		"Acciacchi e fame. Ho una preghiera solo per i primi.",
	},
	["cls.priest.heal.w33.grumble.034"] = {
		"{g:Morto|Morta}, e brucia lo stesso. Tipico.",
		"Sono già {g:morto|morta} una volta. Gli acciacchi non l'hanno saputo.",
	},
	["cls.priest.heal.w33.grumble.035"] = {
		"Rimettersi in sesto brucia più del danno. A qualcuno sarà sembrata una bella trovata.",
		"Pezzi di ricambio. Continuo a chiedere pezzi di ricambio.",
	},
	["cls.priest.heal.w33.grumble.036"] = {
		"Scusate, costole. L'idea è stata mia.",
		"A questa spalla devo delle scuse e una settimana tranquilla.",
	},
	["cls.priest.heal.w33.grumble.037"] = {
		"brontola piano e senza sosta, come un paiolo offeso.",
		"discute brevemente con la propria caviglia e, a quanto pare, ha torto.",
	},
	["cls.priest.heal.w33.grumble.038"] = {
		"Ho chiesto commenti? Corpo, silenzio.",
		"Silenzio, laggiù. Sì, parlo con la caviglia.",
	},
	["cls.priest.heal.w33.grumble.039"] = {
		"Mi sono {g:vestito|vestita} per pregare. Dovevo vestirmi per le disgrazie.",
		"Stoffa. Chi guarda un mondo pericoloso e dice: stoffa?",
	},
	["cls.priest.heal.w33.grumble.040"] = {
		"Perché sempre il braccio buono?",
		"Avevo un solo gomito che mi piaceva. Uno.",
	},
	["cls.priest.heal.w33.joint.001"] = {
		"Dopo potrà far male. Adesso deve solo piegarsi.",
		"Si piega? Si piega. Tanto basta.",
	},
	["cls.priest.heal.w33.joint.002"] = {
		"scuote via il torpore da un braccio senza staccare gli occhi dal nemico.",
		"toglie il peso dalla gamba malconcia, poi, con cautela, ce lo rimette.",
	},
	["cls.priest.heal.w33.joint.003"] = {
		"Le gambe volevano andarsene. Adesso hanno accettato di restare.",
		"Le ginocchia non votano più per sedersi.",
	},
	["cls.priest.heal.w33.joint.004"] = {
		"piega un ginocchio, lo ascolta, lo piega un'altra volta.",
		"prova il ginocchio. Il ginocchio ha qualcosa da ridire.",
	},
	["cls.priest.heal.w33.joint.005"] = {
		"La spalla gira, ma con un granello di sabbia dentro.",
		"C'è sabbia in questa spalla. Però gira.",
	},
	["cls.priest.heal.w33.joint.006"] = {
		"Su, giù, in tondo. Cigola, ma va.",
		"Braccio su. Braccio giù. Braccio approvato.",
	},
	["cls.priest.heal.w33.joint.007"] = {
		"Al pollice non avevo mai dato importanza. Adesso sì.",
		"Serve un pollice per tutto. Per tutto.",
		"Perdonami, pollice. Ti davo per scontato.",
	},
	["cls.priest.heal.w33.joint.008"] = {
		"tocca col pollice la punta di ogni dito, andata e ritorno, muovendo le labbra.",
		"piega il pollice, lo stende, aggrotta la fronte, lo ripiega.",
	},
	["cls.priest.heal.w33.joint.009"] = {
		"Le dita rispondono tutte. Il mignolo con comodo.",
		"Mignolo? Mignolo! Ah, eccoti.",
	},
	["cls.priest.heal.w33.joint.010"] = {
		"Il dolore vecchio parla sempre per primo. I nuovi fanno la fila dietro.",
		"Quel vecchio punto nell'anca. Non si perde una cura.",
	},
	["cls.priest.heal.w33.joint.011"] = {
		"Dopo anni di cure, io e questa spalla siamo vicini di casa.",
		"Di questa spalla conosco gli umori. Anni di umori.",
	},
	["cls.priest.heal.w33.joint.012"] = {
		"Negli anni quel ginocchio l'ho riparato più degli stivali.",
		"Io e quel ginocchio non ci parliamo da anni.",
	},
	["cls.priest.heal.w33.joint.013"] = {
		"risparmia una gamba per abitudine di anni, la prova, e smette di risparmiarla.",
		"per lunga abitudine, si massaggia la spalla sbagliata.",
	},
	["cls.priest.heal.w33.joint.014"] = {
		"Zoppico ancora. Alla gamba non l'ha detto nessuno.",
		"Lo zoppicare resta anche quando il motivo se n'è andato.",
		"Smetti di zoppicare. È passata.",
	},
	["cls.priest.heal.w33.joint.015"] = {
		"Zoppicare, io? È un'andatura pensosa.",
		"Se proprio volete chiamarlo zoppicare, fate pure.",
	},
	["cls.priest.heal.w33.joint.016"] = {
		"Me ne stavo {g:curvo|curva} come un punto interrogativo. Su quella schiena.",
		"Spalle indietro. Mento in su. Ahi. Mento in giù.",
		"Non ingobbirti. La schiena funziona: usala.",
	},
	["cls.priest.heal.w33.joint.017"] = {
		"si raddrizza un osso dopo l'altro, come chi impila piatti.",
		"torna {g:dritto|dritta} con cautela, una mano sulle reni.",
	},
	["cls.priest.heal.w33.joint.018"] = {
		"Il collo a sinistra gira come un cancello, a destra come un muro.",
		"Collo: a sinistra sì, a destra no. E sinistra sia.",
	},
	["cls.priest.heal.w33.joint.019"] = {
		"Il gomito si piega in un verso solo. Ho controllato: è giusto così.",
		"Gomito: avanti sì, indietro no. Perfetto.",
	},
	["cls.priest.heal.w33.joint.020"] = {
		"La caviglia regge, purché non sappia che mi ci appoggio.",
		"Appoggiati piano. Che la caviglia non se ne accorga.",
	},
	["cls.priest.heal.w33.joint.021"] = {
		"posa il piede come se la terra scottasse, poi lo posa per bene.",
		"resta su una gamba sola, come un airone, prima di fidarsi dell'altra.",
		"prova prima il tallone, poi la punta.",
	},
	["cls.priest.heal.w33.joint.022"] = {
		"L'anca si è assestata con un tonfo che ho sentito nei denti.",
		"Qualcosa nell'anca è tornato dove abita.",
	},
	["cls.priest.heal.w33.joint.023"] = {
		"Ba. Be. Bo. Bene, la mascella va.",
		"Badile. Cestino. Marmellata. Mascella a posto.",
	},
	["cls.priest.heal.w33.joint.024"] = {
		"muove la mascella di qua e di là, come chi mastica una parola dura.",
		"apre e chiude la bocca, {g:muto|muta} come un pesce.",
	},
	["cls.priest.heal.w33.joint.025"] = {
		"E le dita dei piedi? Non le vedo, ma mandano notizie.",
		"Muoviti, alluce. Bravo alluce.",
		"Dita dei piedi: risultano tutte.",
	},
	["cls.priest.heal.w33.joint.026"] = {
		"So fare il pugno. Non lo farò. Però lo so fare.",
		"Guardate: un pugno. Trema perfino.",
	},
	["cls.priest.heal.w33.joint.027"] = {
		"Al posto della schiena ho un'asse.",
		"Ho una schiena che si piega come una porta.",
		"Piegarmi? La schiena non ne vuole sapere.",
	},
	["cls.priest.heal.w33.joint.028"] = {
		"Se mi cade qualcosa, lì resta.",
		"Quel che mi cade adesso appartiene alla terra.",
	},
	["cls.priest.heal.w33.joint.029"] = {
		"si china verso lo stivale, arriva al ginocchio e fa finta che bastasse quello.",
		"prova a toccarsi i piedi, e si accontenta delle ginocchia.",
	},
	["cls.priest.heal.w33.joint.030"] = {
		"Una spalla sta più in alto dell'altra. O è sempre stato così?",
		"Ma sono sempre {g:stato|stata} così {g:storto|storta}?",
		"Un po' di sbieco. Forse da sempre.",
	},
	["cls.priest.heal.w33.joint.031"] = {
		"Peso sul lato buono. Passerà per una posizione di guardia.",
		"Pendi a sinistra. Dirai che è una guardia.",
	},
	["cls.priest.heal.w33.joint.032"] = {
		"Guarda un po': due braccia che funzionano! Tocca a te.",
		"Contami le braccia. Due. Che sfortuna, eh?",
	},
	["cls.priest.heal.w33.joint.033"] = {
		"batte il piede a terra, forte, e la gamba curata tiene.",
		"pianta il piede dolente, fa una smorfia, e lì lo lascia.",
	},
	["cls.priest.heal.w33.joint.034"] = {
		"Ginocchio, sì. Gomito, sì. Collo, ne riparliamo.",
		"Lato sinistro, bene. Lato destro, lasciamo stare.",
	},
	["cls.priest.heal.w33.joint.035"] = {
		"Dall'alto: collo, spalle, costole. Ci fermiamo alle costole.",
		"Controllare a scendere. Bene, bene, bene, ahi.",
		"Dalla testa ai piedi. A metà strada, guai.",
	},
	["cls.priest.heal.w33.joint.036"] = {
		"si tasta dal colletto alla cintura, come chi cerca una chiave perduta.",
		"controlla un gomito, poi l'altro, poi il primo, per correttezza.",
	},
	["cls.priest.heal.w33.joint.037"] = {
		"Un attimo. Alla gamba bisogna chiederlo con garbo.",
		"Con comodo, gamba. Sono solo io che ti porto in giro. O è il contrario?",
	},
	["cls.priest.heal.w33.joint.038"] = {
		"Non offritemi una sedia: non ne uscirei più.",
		"Se mi siedo adesso, vi servirà una leva.",
	},
	["cls.priest.heal.w33.joint.039"] = {
		"allarga il colletto con un dito e gira la testa, un poco per parte.",
		"libera il collo dal colletto, e il collo ringrazia scricchiolando.",
	},
	["cls.priest.heal.w33.joint.040"] = {
		"Non oso muoverlo. Muovilo. Oh. Si muove.",
		"Muovilo prima di pensarci.",
		"Su, coraggio. Un dito, non di più.",
	},
	["cls.priest.heal.w33.nerve.001"] = {
		"Prima di farmi male stavo pensando a qualcosa. Ed era pure una bella idea.",
		"Di cosa mi stavo occupando? Giusto: di non cadere.",
	},
	["cls.priest.heal.w33.nerve.002"] = {
		"Il dolore si avvia. Lo spavento saluta tre volte e resta sulla porta.",
		"Lo spavento, rispetto al dolore, viaggia sempre con più bagagli.",
	},
	["cls.priest.heal.w33.nerve.003"] = {
		"Il cucchiaio l'ho preso? E perché sto pensando al cucchiaio?",
		"La mia mente, nei momenti gravi: cucchiai.",
		"Fra tante cose, proprio adesso mi chiedo se la bisaccia è chiusa.",
	},
	["cls.priest.heal.w33.nerve.004"] = {
		"Faccia pure tutto il chiasso che vuole. A me basta sentire la mia voce.",
		"Una parola chiara in mezzo a tanto baccano. Trovata.",
	},
	["cls.priest.heal.w33.nerve.005"] = {
		"Ho avuto paura, sì. Prendo nota e volto pagina.",
		"Paura: presente. Altro da segnalare? Niente.",
		"Uno spavento. Ho avuto compagnie peggiori.",
	},
	["cls.priest.heal.w33.nerve.006"] = {
		"Ho tremato, e la parola l'ho finita lo stesso. Può andare.",
		"Tremare è permesso. Fermarsi a metà no.",
	},
	["cls.priest.heal.w33.nerve.007"] = {
		"La calma la indosso come una cintura. Al momento è larga di un buco.",
		"Mi era scesa la calma. L'ho tirata su.",
	},
	["cls.priest.heal.w33.nerve.008"] = {
		"Ecco il coraggio, adesso che il difficile è fatto. Tipico.",
		"Il mio coraggio è arrivato in ritardo, e pieno di scuse.",
		"Coraggio, eccoti. Siediti dove vuoi.",
	},
	["cls.priest.heal.w33.nerve.009"] = {
		"Il panico ha bussato. Avevo da fare.",
		"Ho lasciato il panico in corridoio finché si è stufato.",
		"Per il panico non c'è nessuno in casa.",
	},
	["cls.priest.heal.w33.nerve.010"] = {
		"Molla quei denti. Loro non c'entravano.",
		"Da quanto tengo la mascella serrata? Su, molla.",
		"Giù le spalle. Via la lingua dai denti. Sì, così.",
	},
	["cls.priest.heal.w33.nerve.011"] = {
		"Strano, quel che resta negli occhi: in mezzo a tutto contavo bottoni.",
		"Sette bottoni. Li ho contati mentre faceva male. Perché i bottoni?",
	},
	["cls.priest.heal.w33.nerve.012"] = {
		"Paura e lavoro, tutti e due insieme. Tanto nessuno controlla.",
		"La paura non rovina il lavoro. Fa solo più rumore, dentro.",
	},
	["cls.priest.heal.w33.nerve.013"] = {
		"Smetti di misurarlo, il pericolo. Tanto non rimpicciolisce.",
		"Non fissare il pericolo. Gli piace avere pubblico.",
	},
	["cls.priest.heal.w33.nerve.014"] = {
		"Il trucco è annoiarsi un po'. Dire, volere, proseguire.",
		"Monotonia e costanza. L'emozione è roba da spettatori.",
		"Ora ci starebbe bene uno sbadiglio.",
	},
	["cls.priest.heal.w33.nerve.015"] = {
		"Una parte di me diceva: ben ti sta. Mozione respinta.",
		"C'è una vocina cattiva che dice: lascia, che faccia male. Io curo più forte.",
	},
	["cls.priest.heal.w33.nerve.016"] = {
		"Una parte di me si sta ancora scansando. Prima o poi le arriverà la notizia.",
		"Sussulto a cose fatte, come un'eco che ha sbagliato strada.",
		"Corpo, puoi smettere di schivare.",
	},
	["cls.priest.heal.w33.nerve.017"] = {
		"Dopo tanti anni lo spavento arriva ancora per primo. Almeno si pulisce i piedi.",
		"Anni di convivenza: ormai la mia paura la riconosco dal passo.",
	},
	["cls.priest.heal.w33.nerve.018"] = {
		"Le idee rientrano una alla volta, con l'aria di chi ha fatto tardi.",
		"Il dolore mi rende tonto il cervello. Ora si può ricominciare a pensare.",
		"Pensa. Bene. Ora pensa qualcosa di utile.",
	},
	["cls.priest.heal.w33.nerve.019"] = {
		"Che faccia ho fatto, poco fa? No, meglio non saperlo.",
		"Quella smorfia non l'ha vista nessuno. Scelgo di crederci.",
	},
	["cls.priest.heal.w33.nerve.020"] = {
		"Da lontano può sembrare coraggio. Lasciamolo credere.",
		"Visto da vicino, l'eroismo è quasi tutto denti stretti.",
	},
	["cls.priest.heal.w33.nerve.021"] = {
		"Tre cose, in fretta. Stivale. Cintura. Io.",
		"Conta qualcosa di fermo. Le dita, per esempio. Ci sono, più o meno.",
		"Lo stivale sinistro che fa? Regge. Bravo stivale.",
	},
	["cls.priest.heal.w33.nerve.022"] = {
		"In mezzo alla preghiera mi si è infilata una canzonetta. Ha funzionato lo stesso.",
		"Proprio quel ritornello, proprio mentre pregavo. Che tempismo.",
	},
	["cls.priest.heal.w33.nerve.023"] = {
		"La paura può salire sul carro. Le redini no.",
		"La paura dietro, insieme ai bagagli.",
	},
	["cls.priest.heal.w33.nerve.024"] = {
		"A chiunque altro avrei detto di sedersi. A me dico di sbrigarmi.",
		"Perché mi tratto così male? In fondo la parte lesa sono io.",
	},
	["cls.priest.heal.w33.nerve.025"] = {
		"Il cuore galoppa ancora. Che corra, prima o poi si stanca.",
		"Basta tamburi, cuore. Ho sentito.",
	},
	["cls.priest.heal.w33.nerve.026"] = {
		"Prima il fiato, poi le parole. La dignità quando le pare.",
		"Mi era passato di mente il respiro. Proprio quello, fra tante cose.",
	},
	["cls.priest.heal.w33.nerve.027"] = {
		"C'era in me un punto di calma grande quanto una moneta. Ho parlato da lì.",
		"Una moneta di calma. È bastata per starci sopra.",
	},
	["cls.priest.heal.w33.nerve.028"] = {
		"Coraggio? Faccende. Da fuori si somigliano.",
		"Per il terrore non c'è posto. Ho da fare.",
		"All'eroismo va il tempo che avanza.",
	},
	["cls.priest.heal.w33.nerve.029"] = {
		"Ho strillato? Ho strillato.",
		"Cosa mi secca di più, il male o lo strillo?",
	},
	["cls.priest.heal.w33.nerve.030"] = {
		"E se non avesse funzionato? No. Torna nel cassetto.",
		"Certi pensieri stanno nel cassetto. Quello l'ho chiuso, e mi ci siedo sopra.",
	},
	["cls.priest.heal.w33.nerve.031"] = {
		"Quando là fuori c'è chiasso, qui dentro si sveglia qualcuno di molto ordinato.",
		"Bene, si è svegliata la parte fredda della testa. Le lascio la parola.",
	},
	["cls.priest.heal.w33.nerve.032"] = {
		"C'è chi il dolore nemmeno lo nota. Io prendo appunti.",
		"Faceva male soprattutto a sinistra, ed era noioso. Fine del rapporto.",
		"Appunto per me: spiacevole.",
	},
	["cls.priest.heal.w33.nerve.033"] = {
		"Fai una gran paura. Non cambia niente.",
		"Su, spaventami. Hai tutta la mia attenzione.",
	},
	["cls.priest.heal.w33.nerve.034"] = {
		"Io sto bene. Alla voce serve un attimo.",
		"Quel tremolio era solo la voce. Non fateci caso.",
		"Voce stridula, parole giuste.",
	},
	["cls.priest.heal.w33.nerve.035"] = {
		"Silenzio. Sto mantenendo la calma.",
		"La calma la tengo con due dita. Non urtatemi.",
	},
	["cls.priest.heal.w33.nerve.036"] = {
		"Paura? Sì. Altre domande?",
		"Certo che ho avuto paura. Ho visto tutto.",
	},
	["cls.priest.heal.w33.nerve.037"] = {
		"Dunque, dicevo?",
		"Come dicevo, prima che il ginocchio mi interrompesse.",
	},
	["cls.priest.heal.w33.nerve.038"] = {
		"Ahi. Uno solo, e me lo faccio bastare.",
		"Ahi. E non se ne parli più.",
	},
	["cls.priest.heal.w33.nerve.039"] = {
		"Non mi siedo. Se mi siedo, penso.",
		"Niente sedia, grazie. È lì che i pensieri ti raggiungono.",
	},
	["cls.priest.heal.w33.nerve.040"] = {
		"Mani, fate le brave.",
		"Basta tremare, voi due. Avete lavorato bene.",
		"Buone, dita. Nessuno ce l'ha con voi.",
	},
	["cls.priest.heal.w33.nerve.041"] = {
		"Dimenticate quella parola. L'ha detta la spalla.",
		"Era il dolore che imprecava. Io non mi permetterei.",
	},
	["cls.priest.heal.w33.nerve.042"] = {
		"Mi agiterò dopo, e per bene.",
		"L'agitazione è rimandata. Annullata mai.",
		"Ricordatemi di andare nel panico. Con comodo.",
	},
	["cls.priest.heal.w33.nerve.043"] = {
		"Ritiro le urla. Le parole restano.",
		"Di quel che ho detto poco fa, la metà la pensavo davvero.",
	},
	["cls.priest.heal.w33.nerve.044"] = {
		"preme una mano contro l'altra finché smettono di tremare.",
		"infila la mano che trema sotto l'altro braccio, come per il freddo.",
		"nasconde un tremito in una piega della stoffa.",
	},
	["cls.priest.heal.w33.nerve.045"] = {
		"canticchia tre note qualsiasi, tutte un po' storte.",
		"canticchia, si ferma, e storce il naso per il motivo scelto.",
	},
	["cls.priest.heal.w33.nerve.046"] = {
		"ride una volta sola, breve e fuori luogo.",
		"si lascia sfuggire una risatina senza nessuna battuta dietro.",
	},
	["cls.priest.heal.w33.nerve.047"] = {
		"apre il pugno un dito dopo l'altro, come una borsa che non vuole pagare.",
		"si scopre un pugno ancora chiuso, e lo apre.",
	},
	["cls.priest.heal.w33.nerve.048"] = {
		"si assenta per un attimo a occhi aperti, poi ritorna.",
		"fissa il vuoto, poi pare ricordarsi di avere una faccia e la rimette a posto.",
	},
	["cls.priest.heal.w33.nerve.049"] = {
		"lascia andare una manica strizzata senza pietà.",
		"tormenta il bordo della manica, poi lo liscia come se niente fosse.",
	},
	["cls.priest.heal.w33.nerve.050"] = {
		"scuote la testa una volta, forte, come per far cadere un pensiero.",
		"scaccia qualcosa dalla fronte: una preoccupazione, a quanto pare.",
	},
	["cls.priest.heal.w33.nerve.051"] = {
		"lascia uscire il fiato a poco a poco.",
		"trattiene il fiato un po' troppo, poi si ricorda a cosa serve.",
	},
	["cls.priest.heal.w33.nerve.052"] = {
		"conta fino a dieci e si ferma al sei.",
		"conta sottovoce fino a dieci, salta il sette, e pare che basti così.",
	},
	["cls.priest.heal.w33.nerve.053"] = {
		"si dà due pacche sul braccio, come a un cavallo nervoso.",
		"parla al dolore con la voce che si usa con le bestie ombrose.",
	},
	["cls.priest.heal.w33.nerve.054"] = {
		"sussulta per niente, poi si aggiusta un polsino a mo' di scusa.",
		"sobbalza per un rumorino, poi si volta fino in fondo, come per scelta.",
	},
	["cls.priest.heal.w33.nerve.055"] = {
		"ha la faccia di chi fa i conti in una cucina in fiamme.",
		"aggrotta tutta la faccia, come un bambino davanti a una parola lunga.",
	},
	["cls.priest.heal.w33.nerve.056"] = {
		"tamburella sulla cintura, sempre più piano.",
		"batte due dita sulla gamba finché il battere trova un ritmo.",
	},
	["cls.priest.heal.w33.nerve.057"] = {
		"abbassa le palpebre finché il chiasso di dentro si posa.",
		"chiude gli occhi, li riapre, e controlla che ogni cosa sia dove stava.",
		"si fa immobile, e lo resta per una parola o due.",
	},
	["cls.priest.heal.w33.nerve.058"] = {
		"lascia una frase a metà e non torna a prenderla.",
		"comincia una frase, la perde, e la congeda con la mano.",
	},
	["cls.priest.heal.w33.patient.001"] = {
		"{g:Il|La} peggior paziente che conosca. E mi segue pure dappertutto.",
		"Con tutti i pazienti che ci sono al mondo, mi dovevo capitare proprio io.",
		"Mi rifiuterei, se non insistessi tanto.",
	},
	["cls.priest.heal.w33.patient.002"] = {
		"Che ti avevo detto sull'abbassarsi? Ecco, appunto.",
		"Giù la testa, dico sempre. E chi mi ascolta? Io no di certo.",
	},
	["cls.priest.heal.w33.patient.003"] = {
		"Mi sono {g:chiesto|chiesta} dove faceva male, e ho mentito.",
		"Quanto è grave? Niente, ho detto. Non mi sono {g:creduto|creduta} nemmeno per un attimo.",
	},
	["cls.priest.heal.w33.patient.004"] = {
		"rimprovera a bassa voce il proprio ginocchio, che a quanto pare non ha scuse.",
		"agita un dito contro il proprio gomito.",
	},
	["cls.priest.heal.w33.patient.005"] = {
		"La faccia no. Sul resto si può trattare.",
		"Com'è il naso? Dimmi una bugia.",
		"Ditemi che non si vede. Con convinzione, però.",
	},
	["cls.priest.heal.w33.patient.006"] = {
		"Io non ho toccato niente: era già così.",
		"Volevo vedere se fa ancora male. Fa ancora male.",
	},
	["cls.priest.heal.w33.patient.007"] = {
		"Il mio consiglio: stendersi, stare al caldo, diffidare dei sacerdoti.",
		"Ricetta: riposo. Paziente: rifiuta. Chi cura: non si stupisce.",
		"Due giorni di riposo, da ignorare subito.",
	},
	["cls.priest.heal.w33.patient.008"] = {
		"Un gemito te lo concedo. Uno. Scegli bene il momento.",
		"Fai {g:il bravo|la brava} e dopo ti siedi. Ultima offerta.",
		"Se smetti di frignare, dirò a tutti che hai avuto coraggio.",
	},
	["cls.priest.heal.w33.patient.009"] = {
		"prova a guardarsi dietro la spalla, fa mezzo giro su se {g:stesso|stessa} e rinuncia.",
		"tocca il punto dolente per sapere se duole ancora, e ottiene la risposta.",
	},
	["cls.priest.heal.w33.patient.010"] = {
		"Questa smorfia la conosco. Per una così ho sgridato gente.",
		"Ah, è questa la faccia che fanno. Devo delle scuse a più d'uno.",
	},
	["cls.priest.heal.w33.patient.011"] = {
		"Un secondo parere? No, litigherei anche con quello.",
		"Non sono d'accordo con chi cura. Nemmeno con chi è in cura.",
	},
	["cls.priest.heal.w33.patient.012"] = {
		"Modi pessimi. Protesterei, ma so che tipo sono.",
		"Costa tanto trattarmi con un po' di garbo? Pare di sì.",
	},
	["cls.priest.heal.w33.patient.013"] = {
		"Prima la pelle. La dignità, quando la ritrovo.",
		"Il corpo si aggiusta a richiesta. La dignità pretende scuse scritte.",
		"La dignità è rotolata chissà dove. Pazienza.",
	},
	["cls.priest.heal.w33.patient.014"] = {
		"Fallo un'altra volta e ti lascio zoppicare.",
		"La prossima volta la lascio storta. Per lezione.",
		"Mi sto avvertendo. Con le buone, per adesso.",
	},
	["cls.priest.heal.w33.patient.015"] = {
		"rivolge a se {g:stesso|stessa} lo sguardo che tiene in serbo per i pazienti difficili.",
		"borbotta una ramanzina completa, fa una pausa, e borbotta una difesa fiacca.",
	},
	["cls.priest.heal.w33.patient.016"] = {
		"E io mi darei retta? Figuriamoci.",
		"Ottimo consiglio, il mio. Qualcuno dovrebbe seguirlo.",
	},
	["cls.priest.heal.w33.patient.017"] = {
		"Il passo zoppo me lo tengo un po'. Mi dona.",
		"Sì, cammino. Ma gradirei che si notasse lo sforzo.",
		"Zoppico appena. Per fare scena.",
	},
	["cls.priest.heal.w33.patient.018"] = {
		"Causa del danno: io.",
		"Diagnosi: testa dura. Prognosi: pure.",
		"Che cos'ho che non va? Quanto tempo avete?",
	},
	["cls.priest.heal.w33.patient.019"] = {
		"Che figura. Almeno la faccio in piedi. Quasi.",
		"Speravo in un certo contegno. Mi accontento di restare {g:intero|intera}.",
	},
	["cls.priest.heal.w33.patient.020"] = {
		"Se non ti lagni c'è una torta per te. Non c'è nessuna torta.",
		"Per questo mi sono {g:promesso|promessa} un dolce. E io non dimentico.",
	},
	["cls.priest.heal.w33.patient.021"] = {
		"Mi fa male solo quando ragiono.",
		"Se fa male? Solo quando me lo chiedono.",
		"Ma no, è solletico. Un solletico atroce.",
	},
	["cls.priest.heal.w33.patient.022"] = {
		"Che coraggio, {g:questo|questa} paziente. Mente spudoratamente, ma che coraggio.",
		"Sono {g:stato bravissimo|stata bravissima}. Quasi neanche una parolaccia.",
	},
	["cls.priest.heal.w33.patient.023"] = {
		"L'avevo notata da un pezzo. Speravo che se ne andasse da sola.",
		"La mia cura abituale è far finta di niente. Non l'ha presa bene.",
	},
	["cls.priest.heal.w33.patient.024"] = {
		"Non toccare, mi ero {g:detto|detta}. E chi tocca? Io.",
		"Smettila di stuzzicarla. Sì, dico a me.",
	},
	["cls.priest.heal.w33.patient.025"] = {
		"prova a raddrizzare la schiena con dignità, e quasi ci arriva.",
		"si sistema il colletto con gran cura, come se il guaio fosse il colletto.",
	},
	["cls.priest.heal.w33.patient.026"] = {
		"Se qualcuno chiede: {g:magnifico|magnifica}, dall'inizio alla fine.",
		"Se la raccontate, per favore, ingrandite il colpevole.",
		"L'ho fatto apposta. Scrivetelo.",
	},
	["cls.priest.heal.w33.patient.027"] = {
		"Da anni raccomando riposo a tutti. Prima o poi dovrò provarlo.",
		"Dopo tanti anni mi ritraggo prima ancora del contatto.",
	},
	["cls.priest.heal.w33.patient.028"] = {
		"Di gente ne ho curata a migliaia. Come mi lagno io, nessuno.",
		"Anni di mestiere, e non so stare {g:fermo|ferma} quando tocca a me.",
	},
	["cls.priest.heal.w33.patient.029"] = {
		"Dove fa male? Senza stare sul vago. E senza fare teatro.",
		"Indicami il punto. No, quella è la spalla. Anche quella è la spalla.",
	},
	["cls.priest.heal.w33.patient.030"] = {
		"Avevo detto che non faceva male. Ne dico tante.",
		"«Non sentirai niente.» Ma che sciocchezze vado raccontando?",
	},
	["cls.priest.heal.w33.patient.031"] = {
		"Adesso capisco perché nessuno mi crede quando dico «quasi finito».",
		"Ecco quanto dura un «quasi».",
	},
	["cls.priest.heal.w33.patient.032"] = {
		"Il mio profilo migliore è l'altro, se qualcuno guarda.",
		"Per un po', se non vi spiace, ammiratemi da sinistra.",
	},
	["cls.priest.heal.w33.patient.033"] = {
		"L'orgoglio, purtroppo, non s'è fatto un graffio.",
		"Quello gonfio è l'orgoglio. Lo era anche prima.",
	},
	["cls.priest.heal.w33.patient.034"] = {
		"Avrei potuto chiedere aiuto. Piuttosto mi mangio la manica.",
		"Chiedere aiuto: lo raccomando a chiunque non sia io.",
	},
	["cls.priest.heal.w33.patient.035"] = {
		"Smettila di agitarti. È un ordine, da una parte e dall'altra.",
		"Io, sta' {g:fermo|ferma}. Dico a te.",
		"Gomiti stretti, mento alto, bocca chiusa. La mia, s'intende.",
	},
	["cls.priest.heal.w33.patient.036"] = {
		"Meglio i muli. I muli, almeno, mordono qualcun altro.",
		"Un mulo avrebbe ringraziato di più.",
		"Perfino una capra farebbe meno storie.",
	},
	["cls.priest.heal.w33.patient.037"] = {
		"Stendermi? Voglio proprio vedere chi mi obbliga. Io, forse?",
		"Riposo, ho detto. Sciocchezze, ho risposto. La discussione continua.",
	},
	["cls.priest.heal.w33.patient.038"] = {
		"Una persona di giudizio l'avrebbe fatto prima. Non ce n'erano disponibili.",
		"La gente assennata va dal sacerdote per tempo. I sacerdoti, mai.",
	},
	["cls.priest.heal.w33.patient.039"] = {
		"Guardate bene: ecco come non si fa.",
		"Imparate da me. Io non ci riesco.",
		"Come cattivo esempio, sto facendo un lavoro splendido.",
	},
	["cls.priest.heal.w33.patient.040"] = {
		"Mi sono {g:fatto|fatta} la predica sulla prudenza. Bella predica. A metà non ascoltavo più.",
		"Sta per arrivare la predica. Mi conosco, ho già preso la rincorsa.",
	},
	["cls.priest.heal.w33.patient.041"] = {
		"Risparmiami la predica. L'ho scritta io.",
		"Sì, sì, lo so. C'ero.",
		"So già cosa sto per dirmi, e ho ragione.",
	},
	["cls.priest.heal.w33.patient.042"] = {
		"Lì una cicatrice farebbe la sua figura. Piccola. Di buon gusto.",
		"Se deve restare il segno, che si presti almeno a qualche abbellimento nel racconto.",
	},
	["cls.priest.heal.w33.patient.043"] = {
		"Questa resta tra me e il ginocchio.",
		"Voi non avete visto niente. Neanch'io: è stato quello il guaio.",
	},
	["cls.priest.heal.w33.patient.044"] = {
		"si conta le dita, aggrotta la fronte e le riconta, più piano.",
		"controlla che non manchi nulla, cominciando dai pezzi di cui va {g:fiero|fiera}.",
	},
	["cls.priest.heal.w33.patient.045"] = {
		"Puah. Chi l'ha rimontato, questo gomito? Ah.",
		"Lavoro scadente. Riconosco la mano.",
	},
	["cls.priest.heal.w33.patient.046"] = {
		"La pazienza la distribuisco a tutti. Per me non ne avanza mai.",
		"«Abbi pazienza», dico alla gente. Che consiglio irritante.",
	},
	["cls.priest.heal.w33.patient.047"] = {
		"Se svengo, è per farmi notare.",
		"Sarei anche {g:svenuto|svenuta}, ma qualcuno deve pur lavorare.",
		"Se cado, prendetemi. O almeno fate la faccia triste.",
	},
	["cls.priest.heal.w33.patient.048"] = {
		"Qualcuno dovrebbe tenermi d'occhio. Ho visto come mi comporto.",
		"Non dovrebbero farmi uscire senza un sacerdote. Ah, già.",
	},
	["cls.priest.heal.w33.patient.049"] = {
		"Ho deciso che non fa male. Il ginocchio non è stato interpellato.",
		"Per tutti sto benissimo. Al ginocchio non chiedete.",
	},
	["cls.priest.heal.w33.patient.050"] = {
		"fa una smorfia e si affretta a trasformarla in un cenno pensoso.",
		"mette su una faccia coraggiosa, un po' storta, e la lascia lì.",
	},
	["cls.priest.heal.w33.patient.051"] = {
		"Me la meritavo tutta, la preghiera. Be', quasi tutta.",
		"Tante belle parole, sprecate per questo sacco di acciacchi.",
	},
	["cls.priest.heal.w33.patient.052"] = {
		"Ho chiesto di cambiare guaritore. Niente da fare.",
		"Posso cambiare guaritore? No? Allora si cambi paziente.",
		"Con {g:questo|questa} paziente non si ragiona. Lo dicono tutti.",
	},
	["cls.priest.heal.w33.patient.053"] = {
		"«Un bel respiro», dico sempre. Da questa parte, però, è un'altra faccenda.",
		"Trattengo sempre il fiato. E a tutti dico di non farlo.",
	},
	["cls.priest.heal.w33.patient.054"] = {
		"Niente applausi.",
		"Fiori no, per favore. Monete, semmai.",
		"Ammiratemi, ma da lontano.",
	},
	["cls.priest.heal.w33.patient.055"] = {
		"Mi sgriderei di più, ma sono un tipo delicato.",
		"Con dolcezza, per favore. Ho già a che fare con me.",
	},
	["cls.priest.heal.w33.patient.056"] = {
		"Cerco un colpevole, e ogni volta mi presento io.",
		"Colpa di chi? Fammi pensare. Fammi pensare con calma.",
	},
	["cls.priest.heal.w33.patient.057"] = {
		"sta per dirsi qualcosa di tagliente, aspetta un attimo per educazione, e se lo dice.",
		"guarda la propria spalla e scuote il capo, {g:rassegnato|rassegnata}.",
	},
	["cls.priest.heal.w33.patient.058"] = {
		"Stare lontano dai guai? Ma se ci abito.",
		"I guai mi chiamano per nome. Che confidenza.",
		"Hanno cominciato loro, i guai.",
	},
	["cls.priest.heal.w33.patient.059"] = {
		"Direi che ho imparato la lezione, ma mentire è da maleducati.",
		"Lezione imparata. Chiedetemelo fra un'ora, e vediamo.",
		"Non succederà più. L'ho detto anche l'altra volta.",
	},
	["cls.priest.heal.w33.patient.060"] = {
		"esamina il lavoro da un lato, poi dall'altro, e non si fa complimenti.",
		"fa un cenno al proprio lavoro, come si saluta un rivale.",
	},
	["cls.priest.heal.w33.patient.061"] = {
		"Per un momento mi sono quasi {g:preoccupato|preoccupata} per me.",
		"Non farmi più questi scherzi. Dico a me.",
	},
	["cls.priest.heal.w33.patient.062"] = {
		"alza il mento per sembrare {g:illeso|illesa}, e quasi ci riesce.",
		"piega il braccio rigido con l'orgoglio di chi ha riparato male un cancello.",
	},
	["cls.priest.heal.w33.patient.063"] = {
		"Tu pensa alla spalla, e sull'anca non dico una parola.",
		"Ancora un favore a questo corpo, e poi è in debito lui.",
	},
	["cls.priest.heal.w33.stubborn.001"] = {
		"Rabbia, a cuccia. Più tardi, forse.",
		"O la rabbia o la precisione. Comincio dalla seconda.",
	},
	["cls.priest.heal.w33.stubborn.002"] = {
		"Ho deciso di restare. Non si è votato.",
		"L'idea di restare è stata mia, e le mie idee non le ritiro.",
	},
	["cls.priest.heal.w33.stubborn.003"] = {
		"C'è una parte di me che si offre sempre volontaria. Vorrei dirle due parole.",
		"Chi è, qui dentro, che dice sempre di sì? Fuori il nome.",
	},
	["cls.priest.heal.w33.stubborn.004"] = {
		"Vuole mettermi fretta. No, grazie.",
		"Più mi si spinge, più vado piano. È un difetto, e me lo tengo.",
	},
	["cls.priest.heal.w33.stubborn.005"] = {
		"Il dolore lo sopporto. È l'interruzione che non perdono.",
		"Farmi male, passi. Ma proprio a metà di un pensiero!",
		"Quel pensiero era quasi finito, accidenti.",
	},
	["cls.priest.heal.w33.stubborn.006"] = {
		"Metà preghiera, metà dispetto. Non dirò quale metà ha funzionato.",
		"A quanto pare, cura anche il dispetto.",
		"Più che altro, l'ho fatto per puntiglio.",
	},
	["cls.priest.heal.w33.stubborn.007"] = {
		"Arrendermi? E poi che faccio?",
		"La resa parla sempre così piano. Non mi convince.",
		"Cederei, ma poi dovrei spiegarmelo.",
	},
	["cls.priest.heal.w33.stubborn.008"] = {
		"Sembrare peggio di come sto. Mi riesce benissimo.",
		"Che mi creda alla fine. Un vantaggio mi farebbe comodo.",
	},
	["cls.priest.heal.w33.stubborn.009"] = {
		"Ce l'avevo con gli stivali, la manica, il suolo. Adesso mi mancano i colpevoli.",
		"Con chi ce l'avevo? Il dolore lo sapeva. Io l'ho scordato.",
	},
	["cls.priest.heal.w33.stubborn.010"] = {
		"L'odio farebbe prima. Solo che mira male.",
		"Posa quell'odio. Serve una mano libera.",
		"Niente odio, per ora. Mi fa saltare le parole.",
	},
	["cls.priest.heal.w33.stubborn.011"] = {
		"Sdraiarsi: proposta letta, esaminata, bocciata.",
		"Avevo voglia di sdraiarmi. La voglia è rimasta lì, e io in piedi.",
	},
	["cls.priest.heal.w33.stubborn.012"] = {
		"La chiamano pazienza. È testardaggine pettinata.",
		"Pazienza? La mia ha i pugni chiusi.",
		"Piano, dice il buon senso. Provaci, dice il resto.",
	},
	["cls.priest.heal.w33.stubborn.013"] = {
		"Per poco non mi faceva perdere una parola. L'ho ripresa per principio.",
		"So bene a che punto stavo. Lo so sempre.",
	},
	["cls.priest.heal.w33.stubborn.014"] = {
		"La cura brucia. Meglio: mi arrabbio, e intanto non ho paura.",
		"Punge come un insulto. Agli insulti rispondo bene.",
	},
	["cls.priest.heal.w33.stubborn.015"] = {
		"Mi spetta un broncio. Lo riscuoto appena ho tempo.",
		"Quel che vorrei è un broncio lungo, con la coperta.",
	},
	["cls.priest.heal.w33.stubborn.016"] = {
		"Tutto qui, il guaio che hai portato?",
		"Ho avuto schegge più ambiziose.",
		"Era quella la parte cattiva, o c'è dell'altro?",
	},
	["cls.priest.heal.w33.stubborn.017"] = {
		"Qualunque cosa tu chieda, no.",
		"La risposta è no. Insisti pure: resta no.",
	},
	["cls.priest.heal.w33.stubborn.018"] = {
		"Che modi. Stavo parlando.",
		"Ero nel mezzo di una frase. Aspetta.",
		"Non interrompere. Ricomincio da capo, e più forte.",
	},
	["cls.priest.heal.w33.stubborn.019"] = {
		"Mi vuoi a terra? Porta una sedia, ci vorrà un po'.",
		"A terra? Ma se da quassù si vede benissimo.",
		"Io e la terra non ci rivolgiamo la parola.",
	},
	["cls.priest.heal.w33.stubborn.020"] = {
		"Spingi pure. Cedono prima i muri.",
		"Sono peggio di un muro: i muri non portano rancore.",
	},
	["cls.priest.heal.w33.stubborn.021"] = {
		"Sì, l'ho sentito. No, non me ne vado.",
		"Ha fatto male. Lo dico perché tu non creda che mi annoi.",
	},
	["cls.priest.heal.w33.stubborn.022"] = {
		"Mi hai rotto la concentrazione. Guarda: è ricresciuta.",
		"Quasi perdevo il segno. Quasi.",
	},
	["cls.priest.heal.w33.stubborn.023"] = {
		"Resto perché ti dà fastidio.",
		"Chiamalo coraggio, se vuoi. È puro spirito di contraddizione.",
	},
	["cls.priest.heal.w33.stubborn.024"] = {
		"Più forte! Riesco ancora a sentirmi pensare.",
		"Tanto baccano, e non ho saltato una parola.",
		"Strepita quanto vuoi. L'ultima parola è mia.",
	},
	["cls.priest.heal.w33.stubborn.025"] = {
		"Questa è la mia pazienza. La rimpiangerai.",
		"Ho da parte una collera intera, ancora da cominciare.",
	},
	["cls.priest.heal.w33.stubborn.026"] = {
		"Ho detto no!",
		"Spostarmi io? Mai!",
		"Da me avrai soltanto grane!",
	},
	["cls.priest.heal.w33.stubborn.027"] = {
		"Se mi fai male divento una peste. Avviso fatto.",
		"Col dolore mi viene il puntiglio.",
	},
	["cls.priest.heal.w33.stubborn.028"] = {
		"Niente fretta. Mordo.",
		"Tra un minuto torno gentile. In questo, no.",
	},
	["cls.priest.heal.w33.stubborn.029"] = {
		"Macché rabbia. È la faccia che faccio quando mi curo.",
		"Arrabbiarmi? Riparliamone quando smetto di sorridere.",
		"Questo sopracciglio? Fa tutto da solo.",
	},
	["cls.priest.heal.w33.stubborn.030"] = {
		"Dov'è la mia collera? L'avevo posata qui.",
		"Avevo una bella rabbia avviata. La cura si è presa anche quella.",
	},
	["cls.priest.heal.w33.stubborn.031"] = {
		"Certezze, nessuna. Decisioni, una.",
		"Non chiedetemi se ci credo davvero. Dovrei controllare.",
	},
	["cls.priest.heal.w33.stubborn.032"] = {
		"Sono anni che mi si vuole a terra. Per gli ordini ho poca memoria.",
		"Anni di esercizio a non cadere. Vuoi vedere?",
	},
	["cls.priest.heal.w33.stubborn.033"] = {
		"Morire l'ho già fatto. Inventati altro.",
		"Arrivi tardi: la morte è una pratica che ho già sbrigato.",
	},
	["cls.priest.heal.w33.stubborn.034"] = {
		"Ti intralcio? Bene.",
		"Girami intorno, se ci riesci. Io non mi scanso.",
	},
	["cls.priest.heal.w33.stubborn.035"] = {
		"ha una lamentela già sulla lingua, e invece raddrizza la schiena.",
		"si rimangia un lamento intero.",
	},
	["cls.priest.heal.w33.stubborn.036"] = {
		"alza un dito, come per chiedere al frastuono di aspettare, e finisce la parola.",
		"non si volta verso il rumore finché non ha detto l'ultima parola.",
	},
	["cls.priest.heal.w33.stubborn.037"] = {
		"allarga un poco i piedi e alza il mento.",
		"pianta i talloni, come chi si è appena sentito dire di spostarsi.",
	},
	["cls.priest.heal.w33.stubborn.038"] = {
		"dice una parola breve che non sta in nessuna preghiera.",
		"borbotta qualcosa di poco gentile su tutta la faccenda.",
	},
	["cls.priest.heal.w33.stubborn.039"] = {
		"ha l'aria più seccata che sofferente.",
		"guarda storto il pericolo, come si guarda un ospite che parla a bocca piena.",
		"schiocca la lingua verso il pericolo, una volta.",
	},
	["cls.priest.heal.w33.stubborn.040"] = {
		"risponde al fracasso con uno sguardo piatto, senza fretta.",
		"inclina la testa verso il chiasso, come chi non ha capito bene la domanda.",
	},
	["cls.priest.heal.w33.stubborn.041"] = {
		"si cura senza abbassare lo sguardo, la mascella serrata.",
		"mostra i denti, e di allegro non c'è niente.",
	},
	["cls.priest.heal.w33.stubborn.042"] = {
		"guarda dritto il pericolo e fa segno di no, con calma.",
		"muove appena le labbra verso il pericolo. Pare che dica: no.",
	},
	["cls.priest.heal.w33.stubborn.043"] = {
		"non cede di un dito, e ha perfino l'aria di annoiarsi.",
		"resta lì con l'aria stanca di una porta a cui bussano troppo spesso.",
	},
	["cls.priest.heal.w33.sum.001"] = {
		"Uscite: una cura. Entrate: me, con qualche ammaccatura.",
		"Una cura in meno, un po' di me in più. Dove si firma?",
	},
	["cls.priest.heal.w33.sum.002"] = {
		"conta qualcosa sulle dita, perde il segno e si accontenta di un cenno.",
		"comincia un conto su una mano, gli serve anche l'altra, e alza le spalle.",
	},
	["cls.priest.heal.w33.sum.003"] = {
		"Una scheggia è una sciocchezza, se la togli subito. Lo so. Lo so sempre.",
		"I mali piccoli costano poco finché restano piccoli. La seconda parte me la scordo.",
		"Presto costa poco. Lo so, lo so.",
	},
	["cls.priest.heal.w33.sum.004"] = {
		"Quel colpo è costato più a te che a me.",
		"Colpisci pure. L'avevo messo in conto.",
	},
	["cls.priest.heal.w33.sum.005"] = {
		"Una cura adesso, o tre più tardi. Fin qui ci arrivo.",
		"Meglio subito, finché ne basta una.",
		"Adesso. Dopo si paga il triplo.",
	},
	["cls.priest.heal.w33.sum.006"] = {
		"Mi gioco una mela che tiene finché non me ne dimentico.",
		"Piccola scommessa: tiene. In palio, una mela.",
		"Una mela, e dico che tiene.",
	},
	["cls.priest.heal.w33.sum.007"] = {
		"Prima il peggio. Il resto aspetta il suo turno.",
		"Prima il grave, poi il brutto.",
		"In ordine di bruttezza, prego.",
	},
	["cls.priest.heal.w33.sum.008"] = {
		"Curarsi è come cogliere le pere: presto sono legno, tardi sono poltiglia.",
		"Troppo presto è legno, troppo tardi è pappa. Le pere lo insegnano meglio dei libri.",
		"Colta in tempo. Per un pelo.",
	},
	["cls.priest.heal.w33.sum.009"] = {
		"Spalla, c'è. Gomito, c'è. Dignità, più tardi.",
		"Il braccio va. Il ginocchio va. L'umore, non prometto.",
	},
	["cls.priest.heal.w33.sum.010"] = {
		"Piano per il prossimo minuto: raddrizzarsi, guardarsi attorno, fingere che fosse previsto.",
		"Il piano: su, un'occhiata, via. In quest'ordine, per una volta.",
		"Su, occhi aperti, via. Un piano modesto.",
	},
	["cls.priest.heal.w33.sum.011"] = {
		"O badi alla pentola o mangi cenere, dicono i cuochi da campo. La cenere si sentiva già.",
		"I cuochi da campo lo dicono: chi non bada alla pentola cena con la fuliggine.",
	},
	["cls.priest.heal.w33.sum.012"] = {
		"guarda il punto risanato come si guarda il resto prima di lasciare il banco.",
		"ricontrolla il punto risanato come il resto di un mercante.",
		"intasca il risultato senza ricontarlo.",
	},
	["cls.priest.heal.w33.sum.013"] = {
		"Due lanci di troppo, prima di decidermi. I dadi sono stati fin troppo gentili.",
		"Mai aspettare il terzo lancio: già il secondo era fortuna.",
		"Dadi gentili. Non glielo chiedo due volte.",
	},
	["cls.priest.heal.w33.sum.014"] = {
		"Pagato. Se ne valeva la pena, lo sanno le costole.",
		"Tutto saldato, con buona pace delle costole.",
		"Roba cara, ma consegnata.",
	},
	["cls.priest.heal.w33.sum.015"] = {
		"Che cosa ci ho guadagnato? Il tempo per uno sbaglio migliore.",
		"Si compra tempo. Quel che ne farò è un altro discorso.",
		"Tempo, dunque. Anche a pezzetti va bene.",
	},
	["cls.priest.heal.w33.sum.016"] = {
		"misura la distanza, poi il danno, e annuisce come se i conti tornassero.",
		"fa mezzo passo indietro, guarda il nemico, poi il proprio braccio, e annuisce.",
	},
	["cls.priest.heal.w33.sum.017"] = {
		"Trovare il varco, curarsi lì dentro, non fermarsi ad ammirare.",
		"Ogni lotta lascia degli spazi. In uno ci ho appena messo una cura.",
		"Un varco, una cura. Cercare il prossimo.",
	},
	["cls.priest.heal.w33.sum.018"] = {
		"Vediamo. Due braccia, una testa, nessun buco nuovo.",
		"Due gambe, una testa. Il numero è giusto.",
		"Non manca niente. E non avanza niente.",
	},
	["cls.priest.heal.w33.sum.019"] = {
		"Ho aspettato la certezza. La parte cara è stata quella.",
		"La certezza è cara. Dovrei curarmi al primo sospetto.",
	},
	["cls.priest.heal.w33.sum.020"] = {
		"soppesa una lamentela, la trova troppo pesante e la lascia per dopo.",
		"si tiene in serbo una lamentela, e si vede.",
	},
	["cls.priest.heal.w33.sum.021"] = {
		"Caro adesso, carissimo dopo.",
		"Più tardi costava di più.",
	},
	["cls.priest.heal.w33.sum.022"] = {
		"Il guado si passa con l'acqua al ginocchio. Mi è tornato in mente che era alla cintura.",
		"Meglio attraversare con l'acqua alle caviglie. Io l'avevo già ai fianchi.",
		"Acqua alla cintura. Prendo nota.",
	},
	["cls.priest.heal.w33.sum.023"] = {
		"La regola: prima il più grave. La tentazione: prima il più rumoroso.",
		"Il dolore che grida non è sempre il più grosso. Guardo cosa c'è sotto.",
	},
	["cls.priest.heal.w33.sum.024"] = {
		"Io ho tempo. E tu?",
		"Un momento me lo sono preso. Tu che cos'hai?",
	},
	["cls.priest.heal.w33.sum.025"] = {
		"Tre cose da fare e due mani. Una è fatta. Ne resta una per mano.",
		"Primo, curarsi: fatto. Secondo: non doverlo rifare subito.",
		"La cura c'è. Adesso la parte lunga dell'elenco.",
	},
	["cls.priest.heal.w33.sum.026"] = {
		"tiene d'occhio il nemico come il pollice di un mercante vicino alla bilancia.",
		"finisce le parole sorvegliando il nemico, come chi compra e non si fida della bilancia.",
	},
	["cls.priest.heal.w33.sum.027"] = {
		"Qualche parola in cambio di un ginocchio. Ho fatto scambi peggiori.",
		"Fuori due parole, dentro un ginocchio. Regalato.",
	},
	["cls.priest.heal.w33.sum.028"] = {
		"Da ricordare: prima.",
		"La prossima volta, prima. Qualcuno se lo scriva.",
		"In anticipo. Ecco la parola: in anticipo.",
	},
	["cls.priest.heal.w33.sum.029"] = {
		"Se tiene, cammino. Se tiene a metà, cammino piano. Un piano c'è comunque.",
		"Se tiene, bene. Se no, le parole le so.",
	},
	["cls.priest.heal.w33.sum.030"] = {
		"Chi aspetta paga gli interessi. A chi, non è mai chiaro.",
		"Più guardo male una ferita, più cresce? Si direbbe di sì.",
	},
	["cls.priest.heal.w33.sum.031"] = {
		"Il dolore ha un orologio suo, e corre.",
		"Se aspetti il momento buono, finisce che lo scelgono per te.",
		"Il momento buono era un po' fa. Per fortuna è bastato questo.",
	},
	["cls.priest.heal.w33.sum.032"] = {
		"Costa meno di un cerusico, e niente seghe.",
		"Niente sega, niente cerusico. Un affare.",
		"E la gamba resta mia. Dal cerusico non è detto.",
	},
	["cls.priest.heal.w33.sum.033"] = {
		"Prima curarsi, poi mangiare. La zuppa si riscalda.",
		"Al contrario, avrei sprecato la cena.",
		"Cura, poi cena. Mai l'inverso.",
	},
	["cls.priest.heal.w33.sum.034"] = {
		"muove le labbra come chi conta, si ferma a sette e sembra che basti.",
		"dopo la preghiera mormora un numero. A quanto pare era quello giusto.",
	},
	["cls.priest.heal.w33.sum.035"] = {
		"Quella carta l'ho tenuta in mano troppo, aspettando un guaio peggiore.",
		"Certe carte valgono solo se le giochi presto.",
		"Una carta nella manica non cura niente.",
	},
	["cls.priest.heal.w33.sum.036"] = {
		"Questa è la tua razione, ginocchio. Fattela durare.",
		"La tua parte, spalla. E non tornare a chiedere.",
		"Per te è tutto, gomito.",
	},
	["cls.priest.heal.w33.sum.037"] = {
		"Prima si cammina, poi si pensa. Pensare si paga a parte.",
		"Adesso: schiena dritta, due passi, un pensiero. Il pensiero per ultimo, è il più caro.",
	},
	["cls.priest.heal.w33.sum.038"] = {
		"Se quello era il suo meglio, me lo posso permettere. Se no, conviene sbrigarsi.",
		"Era il suo meglio? I miei piani dipendono dalla risposta.",
	},
	["cls.priest.heal.w33.sum.039"] = {
		"Avevo da fare. Dovevi approfittarne.",
		"L'occasione l'hai avuta mentre mi curavo.",
		"Troppa calma, la tua. Io ho finito.",
	},
	["cls.priest.heal.w33.sum.040"] = {
		"Il dolore va pagato sulla porta, se no entra e si siede.",
		"Prima o poi ogni male passa a riscuotere. Tanto vale farsi trovare coi soldi in mano.",
	},
	["cls.priest.heal.w33.sum.041"] = {
		"traccia col dito una riga in aria, come a depennare una voce.",
		"cancella qualcosa da un elenco che vede solo {g:lui|lei}.",
	},
	["cls.priest.heal.w33.sum.042"] = {
		"Niente accorcia un elenco come curare ciò che lo rallentava.",
		"Tutto il resto dell'elenco, d'un tratto, va più svelto.",
		"Depennato. Il prossimo.",
	},
	["cls.priest.heal.w33.sum.043"] = {
		"Anni che lo faccio, e sbaglio ancora il conto di un colpo. Sempre lo stesso.",
		"Dopo tanti anni ci azzecco, livido più, livido meno.",
	},
	["cls.priest.heal.w33.sum.044"] = {
		"Una preghiera e una smorfia. Prezzo onesto.",
		"Due parole, una smorfia. Ho pagato di più per meno.",
	},
	["cls.priest.heal.w33.sum.045"] = {
		"Quando curarsi? Prima di cominciare a scegliere i passi. Dopo è tardi.",
		"Il segnale è quando guardo dove metto i piedi. Allora, e non oltre.",
	},
	["cls.priest.heal.w33.sum.046"] = {
		"Tardi. Ha funzionato, ma tardi.",
		"Niente complimenti: ci ho messo troppo a decidermi.",
	},
	["cls.priest.heal.w33.sum.047"] = {
		"Una porta l'avrei unta molto prima. Mi tengo peggio di una porta.",
		"Si fa prima a ungere un cardine che a cambiare la porta. Con le porte, lo so.",
	},
	["cls.priest.heal.w33.sum.048"] = {
		"si ferma giusto il tempo delle parole, e non un istante di più.",
		"concede un attimo alle parole e quello dopo al nemico.",
	},
	["cls.priest.heal.w33.sum.049"] = {
		"La cura mi è costata la posizione. Adesso, la posizione.",
		"Per curarmi ho ceduto un buon appoggio. Ora me lo riprendo.",
	},
	["cls.priest.heal.w33.sum.050"] = {
		"Prima si chiude il cancello, poi si contano le pecore.",
		"Inutile contare le pecore a cancello aperto. Adesso è chiuso. Contare.",
	},
	["cls.priest.heal.w33.sum.051"] = {
		"Spesa ben fatta. Chiedetemi più tardi se la penso uguale.",
		"Buon acquisto. Niente domande.",
	},
	["cls.priest.heal.w33.sum.052"] = {
		"Lezione cara. E ho il sospetto di averla già comprata.",
		"Che cosa ho imparato? Una cosa. Quanto è costata? Parecchio di più.",
	},
	["cls.priest.heal.w33.sum.053"] = {
		"Quanta corda si lascia scorrere prima di tirare? Meno di quanta ne ho data io.",
		"Troppa corda. La prossima volta tiro al primo strappo.",
	},
	["cls.priest.heal.w33.sum.054"] = {
		"Un minuto guadagnato. Spenderlo a guardare.",
		"Il prossimo minuto è mio, anche da sprecare. Meglio di no.",
		"Un minuto intero, ancora da assegnare.",
	},
	["cls.priest.heal.w33.sum.055"] = {
		"Un dolore, se lo porti lontano, comincia a scegliere lui la strada.",
		"Più a lungo me lo tiro dietro, più sta lui al timone.",
		"Adesso il timone lo riprendo io.",
	},
	["cls.priest.heal.w33.sum.056"] = {
		"Prima questo. Poi tutto il resto.",
		"Questo, prima. Il mondo si metta in fila.",
	},
	["cls.priest.heal.w33.sum.057"] = {
		"Pari e patta.",
		"Facciamo pari, costole.",
		"Un pareggio. Me lo tengo.",
	},
	["cls.priest.heal.w33.sum.058"] = {
		"alza gli occhi come chi ha trovato il totale e non lo gradisce.",
		"ha la faccia di chi ha rifatto la somma e ottenuto lo stesso numero.",
	},
	["cls.priest.heal.w33.sum.059"] = {
		"abbassa la mano che chiedeva un momento, e del momento ne avanza.",
		"riabbassa il dito alzato: l'attimo chiesto è finito.",
	},
	["cls.priest.heal.w33.sum.060"] = {
		"inclina il capo da una parte e dall'altra, come un piatto di bilancia che si assesta.",
		"passa il peso da un piede all'altro finché i due non si mettono d'accordo.",
	},
	["cls.priest.heal.w33.sum.061"] = {
		"guarda il nemico, poi lo spazio che li separa, come chi misura un campo a passi.",
		"calcola a occhio quanto spazio resta fino al nemico.",
	},
	["cls.priest.heal.w33.sum.062"] = {
		"sbriga il gesto successivo un po' più in fretta, come chi ha del tempo da recuperare.",
		"si rimbocca la manica e si affretta, da persona in ritardo.",
	},
	["cls.priest.heal.w33.timing.001"] = {
		"batte col tacco il ritmo dello scontro e parla solo dove c'è un vuoto.",
		"segue i colpi col mento, poi infila una parola fra l'uno e l'altro.",
	},
	["cls.priest.heal.w33.timing.002"] = {
		"tiene la prossima parola pronta dietro i denti, in attesa di un motivo.",
		"si tiene in bocca una parola, per dopo.",
	},
	["cls.priest.heal.w33.timing.003"] = {
		"apre la bocca per aggiungere qualcosa, vede che funziona, e la richiude.",
		"lascia una frase a metà cantiere e si allontana.",
	},
	["cls.priest.heal.w33.timing.004"] = {
		"regge il braccio stanco con l'altro e lo tiene puntato dove serve.",
		"cambia braccio.",
	},
	["cls.priest.heal.w33.timing.005"] = {
		"fa un passo a ogni passo di chi sta davanti, come in un ballo che nessuno ha chiesto.",
		"si muove quando si muove il paziente. Si ferma quando si ferma.",
	},
	["cls.priest.heal.w33.timing.006"] = {
		"Ancora un colpo, ho pensato. E poi non l'ho aspettato.",
		"Potevo aspettare. L'idea non mi piaceva per niente.",
	},
	["cls.priest.heal.w33.timing.007"] = {
		"Due battute di ritardo, secondo i miei conti. Nessun altro contava.",
		"Un po' tardi. Io me ne sono {g:accorto|accorta}, se non altro.",
	},
	["cls.priest.heal.w33.timing.008"] = {
		"Barcollava o schivava? Prima ho curato, poi me lo sono chiesto.",
		"Inciampo o furbizia? Da quaggiù sembrano uguali.",
	},
	["cls.priest.heal.w33.timing.009"] = {
		"Come saltare dentro una corda che gira: guardi, guardi, salti.",
		"Lascia passare il colpo. Poi la parola. È passata.",
	},
	["cls.priest.heal.w33.timing.010"] = {
		"Mirare dove sarà tra un attimo. Anche le preghiere vanno date in anticipo.",
		"Il bersaglio si muove, e la cura gli va dietro. Brava, impara.",
	},
	["cls.priest.heal.w33.timing.011"] = {
		"alza un dito verso il nemico, come a un bottegaio a cui si chiede di aspettare.",
		"fa aspettare il nemico fino alla fine della frase.",
		"fa segno: un momento.",
	},
	["cls.priest.heal.w33.timing.012"] = {
		"conta i colpi sulle nocche, e quando le nocche finiscono parla.",
		"arriva alla quarta nocca, e parla.",
		"conta, muovendo appena le labbra.",
	},
	["cls.priest.heal.w33.timing.013"] = {
		"sussulta in anticipo per un colpo destinato a un altro.",
		"si abbassa, anche se da questa parte non mirava nessuno.",
	},
	["cls.priest.heal.w33.timing.014"] = {
		"schiocca piano le dita: eccola lì.",
		"fa schioccare la lingua: il momento era quello buono.",
		"ha un'aria soddisfatta, per un battito di ciglia.",
	},
	["cls.priest.heal.w33.timing.015"] = {
		"dondola sulla punta dei piedi, {g:pronto|pronta} a scattare da una parte o dall'altra.",
		"tiene le ginocchia morbide.",
		"sta come chi aspetta che gli lancino una palla.",
	},
	["cls.priest.heal.w33.timing.016"] = {
		"dice le parole con un angolo della bocca, gli occhi troppo occupati per voltarsi.",
		"prega di traverso.",
	},
	["cls.priest.heal.w33.timing.017"] = {
		"riposa una mano e lascia l'altra tesa, le dita aperte, per quel che verrà.",
		"resta {g:girato|girata} a metà, {g:pronto|pronta} a metà.",
	},
	["cls.priest.heal.w33.timing.018"] = {
		"aspetta il tempo di un conto lento prima di voltarsi.",
		"indugia. Tre, quattro, cinque. Poi va.",
	},
	["cls.priest.heal.w33.timing.019"] = {
		"Uno, due, e al tre arriva quello pesante. Quindi parlo sul due.",
		"Picchia come un cattivo tamburino: forte, e sempre in ritardo.",
		"Conta. Impara. Arriva prima.",
	},
	["cls.priest.heal.w33.timing.020"] = {
		"La mano è partita prima che decidessi. Uno dei due è sveglio.",
		"Era una decisione? Sembrava più prendere al volo una tazza.",
	},
	["cls.priest.heal.w33.timing.021"] = {
		"Il corpo è l'ultimo a sapere le buone notizie. Dagli un momento.",
		"Sta già guarendo e ancora non lo sa.",
	},
	["cls.priest.heal.w33.timing.022"] = {
		"La paura dice adesso. La paura dice sempre adesso. Io conto fino a due.",
		"Non si cura uno spavento. Si cura un bisogno.",
		"Serviva, o erano i miei nervi? Serviva.",
	},
	["cls.priest.heal.w33.timing.023"] = {
		"Guardo fra tre, due... ho guardato al due.",
		"Avevo detto di aspettare un momento. Il momento sarà pur passato.",
		"Ha preso? Ha preso. Ha preso?",
	},
	["cls.priest.heal.w33.timing.024"] = {
		"Dietro ogni colpo pesante resta una porta aperta. Sono {g:passato|passata} di lì.",
		"Ha allungato troppo il colpo. Era quello che aspettavo.",
		"Il varco era stretto. La frase pure.",
	},
	["cls.priest.heal.w33.timing.025"] = {
		"Prima di parlare ho lasciato che si calmasse. In una tazza che si muove non si versa.",
		"Aspetta la quiete, poi mettici dentro le parole.",
	},
	["cls.priest.heal.w33.timing.026"] = {
		"Era quello il momento. Non suonava nessuna campana. Non suona mai.",
		"Per poco non lo lasciavo passare. Sembrava un momento qualsiasi.",
		"Preso. Per la coda, ma preso.",
	},
	["cls.priest.heal.w33.timing.027"] = {
		"Io miravo a sinistra e tu sei a destra! Ti ha trovato lo stesso!",
		"Prima di saltare in giro, avvisami!",
	},
	["cls.priest.heal.w33.timing.028"] = {
		"Ah! Giusto a tempo.",
		"Qualcuno ha visto che tempismo? No? Figuriamoci.",
	},
	["cls.priest.heal.w33.vow.001"] = {
		"muove le labbra un poco più del necessario: in coda alla preghiera c'è un augurio che nessuno ha chiesto.",
		"aggiunge una parola in fondo, troppo piano perché si senta.",
	},
	["cls.priest.heal.w33.vow.002"] = {
		"Se chiami, mi giro. Questo posso giurarlo.",
		"Tu grida, io mi volto. Parola mia.",
	},
	["cls.priest.heal.w33.vow.003"] = {
		"Non ho promesso niente ad alta voce. Vale lo stesso.",
		"Un voto che nessuno ha sentito. Ormai me lo devo tenere.",
	},
	["cls.priest.heal.w33.vow.004"] = {
		"A me non devi niente. Lo devi al prossimo che trovi per terra.",
		"Passa il favore a qualcuno, e siamo pari.",
	},
	["cls.priest.heal.w33.vow.005"] = {
		"La mia parte finisce qui. Al resto ci pensi tu.",
		"Ti restituisco a te.",
		"È di nuovo roba tua. Riprenditela.",
	},
	["cls.priest.heal.w33.vow.006"] = {
		"firma l'aria con un dito, come si mette il nome sotto una promessa.",
		"scrive nell'aria qualcosa di breve, e lo lascia lì.",
	},
	["cls.priest.heal.w33.vow.007"] = {
		"gira il palmo all'insù, come chi lascia andare un uccellino, e non aggiunge altro.",
		"apre le dita, e quel che doveva andare va.",
	},
	["cls.priest.heal.w33.vow.008"] = {
		"annuisce una volta, come due contadini che chiudono un affare senza carte.",
		"fa un solo cenno del capo, e pare che qualcosa sia stato promesso.",
		"si punta un pollice al petto, come chi si fa garante di un debito.",
	},
	["cls.priest.heal.w33.vow.009"] = {
		"Ti lascio un solo incarico: una gentilezza, presto, prima che te ne scordi.",
		"Una gentilezza, a chi ti pare. Altro non chiedo.",
	},
	["cls.priest.heal.w33.vow.010"] = {
		"indugia dopo l'ultima parola, come se aspettasse un augurio rimasto indietro.",
		"rimane un momento più di quanto serva al lavoro, poi lascia stare.",
	},
	["cls.priest.heal.w33.vow.011"] = {
		"si passa un dito sulle labbra, a sigillare quello che è stato promesso.",
		"chiude la bocca su una promessa, e non la riapre.",
	},
	["cls.priest.heal.w33.vow.012"] = {
		"Avrai anche la prossima. Hai la mia parola.",
		"Ne arriva dell'altra, ed è per te. Giuro.",
	},
	["cls.priest.heal.w33.vow.013"] = {
		"Escine con tutti i pezzi. È un ordine, e anche un augurio.",
		"Vedi di uscirne. Insisto.",
	},
	["cls.priest.heal.w33.vow.014"] = {
		"finisce la preghiera, poi le manda dietro qualcosa di più corto e più feroce, come una mano sul bavero.",
		"borbotta una promessa sotto il frastuono e pianta bene i piedi.",
	},
	["cls.priest.heal.w33.vow.015"] = {
		"Ormai ho dato la mia parola. Che leggerezza. Adesso mi tocca essere all'altezza.",
		"Chi ha la mia parola non va giù. Regola nuova, vale da subito.",
		"Parola data. Niente scherzi.",
	},
	["cls.priest.heal.w33.vow.016"] = {
		"borbotta l'augurio dentro la propria manica, dove non può imbarazzare nessuno.",
		"nasconde una parola gentile dentro un colpo di tosse.",
	},
	["cls.priest.heal.w33.vow.017"] = {
		"apre la bocca per un commiato come si deve, e ripiega su un cenno.",
		"fa per aggiungere qualcosa, poi lo lascia dire a un gesto.",
	},
	["cls.priest.heal.w33.vow.018"] = {
		"Quando la racconterai, togli me e mettici un drago.",
		"Nel raccontarla, fammi più imponente.",
		"Di' che ero un mistero. Fa sempre effetto.",
	},
	["cls.priest.heal.w33.vow.019"] = {
		"Ciò che era aperto si chiuda. Ciò che è chiuso tenga.",
		"Per parola e per volontà: reggi.",
		"Reggi, e poi continua a reggere.",
	},
	["cls.priest.heal.w33.vow.020"] = {
		"Dolore, hai detto la tua. Adesso fuori.",
		"Male, puoi andare. E chiudi la porta.",
	},
	["cls.priest.heal.w33.vow.021"] = {
		"dà all'ultima parola una spinta leggera, come un traghettatore che stacca la barca dalla riva.",
		"affida l'ultima parola alla corrente e la guarda andare.",
	},
	["cls.priest.heal.w33.vow.022"] = {
		"Vai dove stavi andando. E arrivaci.",
		"Qualunque sia la tua strada, voglio che tu ne veda la fine.",
	},
	["cls.priest.heal.w33.vow.023"] = {
		"La prossima volta che mi chiami, avrò da ridire. E verrò.",
		"Brontolerò. Ma arrivo.",
	},
	["cls.priest.heal.w33.vow.024"] = {
		"Che vada tutto bene non posso prometterlo. Di farci attenzione, sì.",
		"Un solo voto: tenere gli occhi aperti.",
		"Prometto poche cose. Guardare è una di quelle.",
	},
	["cls.priest.heal.w33.vow.025"] = {
		"dice le ultime parole adagio, come chi spiega la strada a un forestiero.",
		"chiude su una nota bassa e la lascia lì a finire il lavoro.",
	},
	["cls.priest.heal.w33.vow.026"] = {
		"Promettimi una cosa sola: scappa prima.",
		"Ripeti con me: mi abbasserò.",
		"Giura che ti abbassi.",
	},
	["cls.priest.heal.w33.vow.027"] = {
		"traccia in aria un piccolo cerchio e lo lascia aperto da un lato.",
		"disegna un anello con un dito, poi gli fa spazio.",
	},
	["cls.priest.heal.w33.vow.028"] = {
		"Avevo giurato di non voltarmi a controllare. Mi sto voltando.",
		"Sto controllando. Alla faccia del giuramento.",
		"Un'occhiata. Una. Poi mi fido.",
	},
	["cls.priest.heal.w33.vow.029"] = {
		"Io non ti mollo. Tu vedi di non mollare me.",
		"Io reggo, tu reggi. D'accordo?",
		"Reggi. Reggo anch'io.",
	},
	["cls.priest.heal.w33.vow.030"] = {
		"scaglia un augurio dietro la preghiera, come un secondo sasso dopo il primo.",
		"manda la preghiera, e subito dopo un'occhiataccia perché arrivi a destinazione.",
	},
	["cls.priest.heal.w33.vow.031"] = {
		"Quando è finita, vieni a cercarmi. Voglio vederti camminare.",
		"Dopo, vieni a farmi vedere che non manca niente. Ti aspetto.",
		"A cose finite, da me. E sulle tue gambe.",
	},
	["cls.priest.heal.w33.vow.032"] = {
		"Adesso stai sotto la mia parola. Come tetto è modesto, ma tu restaci.",
		"Hai la mia parola sulla testa. Tetto piccolo, travi buone.",
	},
	["cls.priest.heal.w33.vow.033"] = {
		"Adesso la Luce sa dove trovarti. Gliel'ho detto io.",
		"Ho parlato di te alla Luce. Regolati.",
	},
	["cls.priest.heal.w33.vow.034"] = {
		"pronuncia per ultimo il nome della Luce, come un sigillo nella ceralacca.",
		"nomina la Luce una volta sola, e le affida il resto.",
		"accenna alla Luce di sfuggita, come si fa con un vicino fidato.",
	},
	["cls.priest.heal.w33.vow.035"] = {
		"Per arrivare a te, la Luce è passata da me. Vedi di valere la scottatura.",
		"Uscendo, bruciava. Fanne buon uso.",
	},
	["cls.priest.heal.w33.vow.036"] = {
		"Alla Luce non ho mai promesso saggezza. Solo di presentarmi.",
		"Presentarmi e chiedere. Promesse più grandi la Luce da me non ne ha avute.",
	},
	["cls.priest.heal.w33.vow.037"] = {
		"dice il nome di Elune così piano che è quasi solo un movimento delle labbra.",
		"offre a Elune il palmo aperto, poi torna alle sue faccende.",
	},
	["cls.priest.heal.w33.vow.038"] = {
		"Ti lascio in custodia a Elune. È più brava di me.",
		"Adesso sei affare di Elune. Io ho solo fatto le presentazioni.",
	},
	["cls.priest.heal.w33.vow.039"] = {
		"A Elune ho promesso dolcezza. Non mi ha mai detto che sarebbe stata comoda.",
		"Con dolcezza, Elune. Mantengo la parola.",
	},
	["cls.priest.heal.w33.vow.040"] = {
		"Elune ti vede, e ti vedo anch'io. Reggi!",
		"Sotto gli occhi suoi e miei: resisti!",
	},
	["cls.priest.heal.w33.vow.041"] = {
		"Ai loa devo un'offerta. Meglio che me ne ricordi: loro non se ne scordano.",
		"Un'offerta per i loa. Vediamo, che cosa ho addosso?",
	},
	["cls.priest.heal.w33.vow.042"] = {
		"borbotta una promessa ai loa e si tasta la cintura in cerca di qualcosa da offrire.",
		"schiocca la lingua due volte per farsi notare dai loa, poi chiede con garbo.",
	},
	["cls.priest.heal.w33.vow.043"] = {
		"Ho chiesto ai loa di guardare dalla tua parte. Su con la schiena.",
		"Ora i loa ti osservano. Fa' qualcosa che ne valga la pena.",
		"Sorridi. I loa stanno guardando.",
	},
	["cls.priest.heal.w33.vow.044"] = {
		"Loa, vi sto promettendo parecchio. Tenete su chi curo, e l'avrete.",
		"Non lasciate la presa, loa. Il prezzo me lo direte poi.",
	},
	["cls.priest.heal.w33.watch.001"] = {
		"fa mezzo giro intorno a chi ha appena curato, per vedere il lato che restava nascosto.",
		"va a controllare anche dall'altra parte.",
	},
	["cls.priest.heal.w33.watch.002"] = {
		"chiude un occhio e controlla il risultato come un falegname che guarda se la mensola pende.",
		"strizza gli occhi, inclina la testa, e per stavolta approva.",
	},
	["cls.priest.heal.w33.watch.003"] = {
		"trova qualcosa di molto noioso da guardare mentre la cura lavora.",
		"guarda altrove, per educazione.",
		"volta il viso, come si fa quando qualcuno si sta vestendo.",
	},
	["cls.priest.heal.w33.watch.004"] = {
		"tira su una manica, la manica scende, la tira su un'altra volta, e intanto non stacca gli occhi dal lavoro.",
		"perde, per l'ennesima volta, contro una manica.",
	},
	["cls.priest.heal.w33.watch.005"] = {
		"si sposta di tre passi a sinistra, e adesso vede tutto.",
		"scarta di lato finché davanti non c'è più niente di grosso.",
		"si sporge di fianco, un po' troppo, per non perdere di vista una sagoma.",
	},
	["cls.priest.heal.w33.watch.006"] = {
		"si accorge di avere ancora un braccio per aria, e lo ritira come il bucato.",
		"abbassa il braccio parecchio dopo che ha smesso di servire.",
	},
	["cls.priest.heal.w33.watch.007"] = {
		"si accovaccia, per giudicare la faccenda dal basso.",
		"mette un ginocchio a terra per vedere meglio, e si rialza con un'opinione.",
	},
	["cls.priest.heal.w33.watch.008"] = {
		"segue una sola figura, a destra, a sinistra, a destra, come un gatto con una falena.",
		"in tutto quel groviglio ha occhi per una sagoma sola.",
	},
	["cls.priest.heal.w33.watch.009"] = {
		"annuisce appena, a nessuno in particolare.",
		"fa un cenno col capo a un punto nell'aria, come se gli avesse chiesto qualcosa.",
	},
	["cls.priest.heal.w33.watch.010"] = {
		"si stringe le mani dietro la schiena, dove non possono più combinare niente.",
		"mette via le mani prima che si facciano venire altre idee.",
	},
	["cls.priest.heal.w33.watch.011"] = {
		"fa per andarsene, poi torna a dare una seconda occhiata.",
		"fa quattro passi, poi il dubbio {g:lo|la} riporta indietro.",
	},
	["cls.priest.heal.w33.watch.012"] = {
		"tasta col tacco se dietro c'è spazio, senza girare la testa.",
		"indietreggia a memoria, lo sguardo sempre avanti.",
	},
	["cls.priest.heal.w33.watch.013"] = {
		"imita per un attimo la postura del paziente, per capire dove tira.",
		"si piega come si piega il paziente, e fa una smorfia nel punto giusto.",
	},
	["cls.priest.heal.w33.watch.014"] = {
		"dà la spalla al frastuono e cerca di sentire una voce sola, o un ringhio, o uno scricchiolio.",
		"fruga nel rumore in cerca dell'unico suono che conta.",
	},
	["cls.priest.heal.w33.watch.015"] = {
		"lascia due dita sollevate, come per tenere il segno in un libro.",
		"resta col dito per aria finché la cosa non ha preso.",
	},
	["cls.priest.heal.w33.watch.016"] = {
		"incrocia le braccia, scopre che così non si lavora, e le scioglie.",
		"prova a stare in piedi come chi non è in pensiero.",
	},
	["cls.priest.heal.w33.watch.017"] = {
		"si alza in punta di piedi, poi dice qualcosa di breve sulla gente alta.",
		"allunga il collo per vedere oltre la confusione.",
	},
	["cls.priest.heal.w33.watch.018"] = {
		"fissa senza battere le palpebre: ai morti viene facile, al paziente un po' meno.",
		"si dimentica di sbattere le palpebre. Nessuno lo fa notare.",
	},
	["cls.priest.heal.w33.watch.019"] = {
		"arretra di tre passi, come davanti a un quadro, per vedere l'insieme.",
		"riguarda tutto da più lontano.",
	},
	["cls.priest.heal.w33.watch.020"] = {
		"si spolvera i palmi come un fornaio che ha finito con la farina.",
		"si strofina i palmi, e la pratica è chiusa.",
	},
	["cls.priest.heal.w33.watch.021"] = {
		"tende l'orecchio, come un mugnaio che sente la ruota girare a dovere.",
		"ascolta se qualcosa cigola. Niente che valga la pena di dire.",
	},
	["cls.priest.heal.w33.watch.022"] = {
		"Guarda come si regge. Il resto sono chiacchiere.",
		"Chi sta male pende. Io cerco da che parte.",
		"Chi ha dolore si tiene un lato per sé. Basta trovare quale.",
	},
	["cls.priest.heal.w33.watch.023"] = {
		"Mi preoccupa di più chi non fa rumore.",
		"Con i lamenti so lavorare. È il silenzio che devo andare a controllare.",
	},
	["cls.priest.heal.w33.watch.024"] = {
		"Se riesco a guardare altrove, tiene. Proviamo. Guardo altrove.",
		"La prova è semplice: ho ancora voglia di fissare?",
	},
	["cls.priest.heal.w33.watch.025"] = {
		"Di scontri così conosco soprattutto le schiene.",
		"Schiene. Saprei riconoscere chiunque dalla schiena.",
		"Un giorno mi piacerebbe vedere una battaglia dal davanti. Anzi no, per carità.",
	},
	["cls.priest.heal.w33.watch.026"] = {
		"Abbastanza vicino per arrivarci, abbastanza lontano per annoiare. Il mio posto è questo.",
		"Che mi creda pure parte del paesaggio.",
	},
	["cls.priest.heal.w33.watch.027"] = {
		"Lascia perdere il male. Cosa fa adesso? Da lì si capisce.",
		"La prima mossa, dopo, dice più di qualunque risposta.",
	},
	["cls.priest.heal.w33.watch.028"] = {
		"Ho sbattuto le palpebre. Può essere successo di tutto. Cos'è successo?",
		"Sbattere le palpebre: la parte più rischiosa del mestiere.",
	},
	["cls.priest.heal.w33.watch.029"] = {
		"Il dolore ha fretta. Se qualcuno si muove troppo svelto senza motivo, vado a vedere.",
		"Troppa energia. Chi sta bene non ne sfoggia tanta.",
	},
	["cls.priest.heal.w33.watch.030"] = {
		"I grossi barcollano tardi, i piccoli presto. Io tengo d'occhio tutti.",
		"Grande o piccolo, prima di cadere ognuno s'inclina. È quello che cerco.",
	},
	["cls.priest.heal.w33.watch.031"] = {
		"Polvere, rumore, gomiti, e lì in mezzo, chissà dove, il mio paziente.",
		"Laggiù. No, quello è il nemico. Più a destra.",
	},
	["cls.priest.heal.w33.watch.032"] = {
		"Smetti di fissare. Sta funzionando. Fissati i pollici, piuttosto.",
		"Basta guardare, o penseranno che ci sia qualcosa di grave.",
	},
	["cls.priest.heal.w33.watch.033"] = {
		"Si è fatto silenzio. Buono o cattivo? Buono, direi. Buono.",
		"È il silenzio giusto. Quell'altro lo riconosco.",
	},
	["cls.priest.heal.w33.watch.034"] = {
		"Com'era la sua postura, prima? È lì che devo tornare.",
		"Ricorda l'insieme, com'era prima. Poi confronta.",
	},
	["cls.priest.heal.w33.watch.035"] = {
		"Dopo tutti questi anni, guardo ancora due volte.",
		"Anni passati a guardare, e il mio attrezzo migliore resta la seconda occhiata.",
	},
	["cls.priest.heal.w33.watch.036"] = {
		"Stavo trattenendo il respiro. Me ne accorgo sempre dopo.",
		"Puoi respirare, adesso. Funziona.",
	},
	["cls.priest.heal.w33.watch.037"] = {
		"Cammina un po'. Fammi vedere.",
		"Fai due passi. No, come li fai di solito.",
		"Su, fin lì e ritorno. È per la mia tranquillità.",
	},
	["cls.priest.heal.w33.watch.038"] = {
		"Tieniti allo scoperto! Mi serve la visuale libera!",
		"Esci di lì! Sto curando a indovinare!",
	},
	["cls.priest.heal.w33.watch.039"] = {
		"Fai come se non ci fossi. Sto solo fissando.",
		"Non farci caso. Guardo così anche le porte.",
	},
	["cls.priest.heal.w33.watch.040"] = {
		"Non dirmi che stai bene. Se stai bene, te lo dico io.",
		"Bene, dici. Ridillo su una gamba sola.",
	},
	["cls.priest.heal.w33.watch.041"] = {
		"si gratta il naso senza distogliere lo sguardo neanche un istante.",
		"ha un prurito, è evidente, e non ha tempo di occuparsene.",
	},
	["cls.priest.heal.w33.watch.042"] = {
		"guarda il proprio palmo, poi il paziente, poi il palmo, come chi ricontrolla un indirizzo.",
		"si esamina il palmo, casomai ne fosse avanzata un po'.",
	},
	["cls.priest.heal.w33.watch.043"] = {
		"squadra il paziente da cima a fondo, poi da fondo a cima, casomai il risultato cambiasse.",
		"controlla tutto due volte, all'andata e al ritorno.",
	},
	["cls.priest.heal.w33.watch.044"] = {
		"ferma il palmo a un dito di distanza. Non a tutti piace farsi toccare.",
		"si avvicina, e non tocca.",
		"porge prima il dorso della mano, come si fa con i cani altrui e con gli orgogliosi.",
	},
	["cls.priest.heal.w33.watch.045"] = {
		"si sposta con lo scontro, sempre alla stessa distanza, come una barca che gira intorno all'ormeggio.",
		"cede un passo, lo riprende, e la distanza non cambia mai.",
	},
	["cls.priest.heal.w33.watch.046"] = {
		"si strofina gli occhi con le nocche e torna subito a guardare.",
		"strizza forte gli occhi, poi li riapre sulla stessa scena.",
		"chiude gli occhi. Ne riapre uno.",
	},
	["cls.priest.heal.w33.watch.047"] = {
		"liscia l'aria col palmo in giù, come si calma un cavallo nervoso.",
		"abbassa piano la mano, due volte: con calma, con calma.",
	},
	["cls.priest.heal.w33.watch.048"] = {
		"si tira un orecchio e ci pensa su.",
		"valuta il risultato col mento nel pugno, come una mossa a scacchi.",
		"fa un mugolio dubbioso, poi uno più convinto.",
	},
	["cls.priest.heal.w33.watch.049"] = {
		"guarda il nemico, poi il paziente, e al paziente tocca lo sguardo più lungo.",
		"al nemico concede un'occhiata, e nemmeno intera.",
	},
	["cls.priest.heal.w33.watch.050"] = {
		"lo fa senza guardare, poi guarda, per buona educazione.",
		"si volta appena, vede che funziona, e ha l'aria di non aver mai pensato altro.",
	},
	["cls.priest.heal.w33.watch.051"] = {
		"piega la testa da un lato, poi dall'altro, come una gallina davanti a un indovinello.",
		"si avvicina. Si allontana. Annuisce.",
	},
	["cls.priest.heal.w33.watch.052"] = {
		"L'ultima fila non la guarda nessuno. Vorrei che restasse così.",
		"Per ora mi ignora. Sarà che ho una sagoma che si dimentica in fretta.",
		"Quaggiù non c'è niente da vedere.",
	},
	["cls.priest.heal.w33.watch.053"] = {
		"Se fissi qualcuno, si raddrizza. Per questo guardo di sbieco.",
		"La postura sincera è quella che prendono quando mi guardo gli stivali.",
		"Di sbieco. Guardare sempre di sbieco.",
	},
	["cls.priest.heal.w33.watch.054"] = {
		"Com'era il nemico? Non saprei. Avevo gli occhi sul suo bersaglio.",
		"Era grosso? Era verde? Io ho visto solo dove mirava.",
	},
	["cls.priest.heal.w33.watch.055"] = {
		"Da troppo vicino vedo solo il male. Un passo indietro, e vedo chi lo porta.",
		"Un passo indietro. L'insieme. Sì, può andare.",
	},
	["cls.priest.heal.w33.watch.056"] = {
		"C'è chi si scrolla, chi resta immobile, chi finge che non sia successo niente. Tengo d'occhio chi finge.",
		"Mai nessuno che dica ahi e basta. Devo arrivarci io.",
	},
	["cls.priest.heal.w33.watch.057"] = {
		"Cosa darei per un paio d'occhi sulla nuca. E uno per gomito.",
		"Due occhi. Chi ha deciso che bastavano non è mai stato in fondo a uno scontro.",
		"Troppo da guardare. Guarda quello.",
	},
	["cls.priest.heal.w33.watch.058"] = {
		"Ho visto pali di staccionata più sciolti. Passerà.",
		"Per adesso sembra un cartello piantato a un bivio. Almeno punta in alto.",
	},
	["cls.priest.heal.w33.watch.059"] = {
		"Finché il rumore è regolare va tutto bene. Alzo gli occhi quando perde un colpo.",
		"Se il fracasso va a tempo, per me può continuare. È andato fuori tempo.",
		"Il ritmo zoppicava. L'ho sentito.",
	},
	["cls.priest.heal.w33.watch.060"] = {
		"Qualcosa è cambiato. Non saprei dire cosa, ma in meglio.",
		"Un po' meno storta, la figura? Direi di sì. Un po'.",
	},
	["cls.priest.heal.w33.watch.061"] = {
		"Il mio cuore batte al ritmo dei guai di qualcun altro.",
		"Un colpo laggiù, un tonfo qui dentro. Bella organizzazione.",
	},
	["cls.priest.heal.w33.watch.062"] = {
		"I nomi mi scappano. La postura di ognuno, quella me la tengo.",
		"Riconoscerei quella sagoma in mezzo a un mercato, e il nome non saprei dirlo.",
	},
	["cls.priest.heal.w33.watch.063"] = {
		"Guardo da così tanto che non so più cosa cercavo. Buon segno.",
		"Ho smesso di aggrottare la fronte. Allora funziona.",
		"Le mie sopracciglia non protestano. Sospetto.",
	},
	["cls.priest.heal.w33.watch.064"] = {
		"Girati. Adesso dall'altra parte. Può andare.",
		"E il lato nascosto? Fuori anche quello. Grazie.",
		"Vediamo anche da dietro.",
	},
	["cls.priest.heal.w33.watch.065"] = {
		"Ho gli occhi su di te! Tutti e due!",
		"Continua! Non ti ho perso di vista un attimo!",
	},
	["cls.priest.heal.w33.watch.066"] = {
		"Che nessuno mi urti il gomito.",
		"Un po' di spazio, per favore. I gomiti vogliono spazio.",
	},
	["cls.priest.heal.w33.watch.067"] = {
		"Via da lì davanti! Devo vedere!",
		"Chi ho davanti si abbassi!",
	},
	["cls.priest.heal.w33.watch.068"] = {
		"Ti muovi meglio quando credi che non guardi.",
		"Mi volto un attimo e hai già un'altra cera. Interessante.",
		"Guarda che ho visto. Rifallo come si deve.",
	},
	["cls.priest.heal.w33.watch.069"] = {
		"Mettiti come stavi prima. No, prima di prima.",
		"Più su. Più piano. Ecco, così. Questa tienila.",
	},
	["cls.priest.heal.w33.watch.070"] = {
		"Quante dita sono? Il numero non importa, controllo che tu guardi.",
		"Segui il dito. Con gli occhi, non con tutta la testa.",
		"Guarda a sinistra. L'altra sinistra.",
	},
	["cls.priest.heal.w33.watch.071"] = {
		"Se ti servo, fai rumore! Uno qualsiasi!",
		"Urla, ringhia, scricchiola! Io capisco!",
	},
	["cls.priest.heal.w33.watch.072"] = {
		"Adesso mi volto. Non farmene pentire.",
		"Guardo un momento da un'altra parte. Mi raccomando.",
	},
	["cls.priest.heal.w33.weight.001"] = {
		"Nessuno me l'ha ordinato. Ho controllato.",
		"Né un ordine né un debito. Strano, quanto spesso capiti.",
	},
	["cls.priest.heal.w33.weight.002"] = {
		"Una parte di me voleva farsi vedere. Piccola, e si guardava intorno.",
		"Era bontà, o mi serviva un pubblico?",
	},
	["cls.priest.heal.w33.weight.003"] = {
		"Invidio i bottai.",
		"Il bottaio finisce una botte, e la botte resta finita. Pensa che vita.",
		"Una botte non torna dopo un po' con un buco nuovo e una scusa.",
	},
	["cls.priest.heal.w33.weight.004"] = {
		"Dovevo fare il pane, nella vita.",
		"Il fornaio assaggia e sa com'è venuto. Io tiro a indovinare.",
	},
	["cls.priest.heal.w33.weight.005"] = {
		"L'avrei fatto per chiunque? Vorrei rispondere di sì più in fretta.",
		"E se fosse una canaglia? Allora una canaglia sta meglio.",
		"Un farabutto? Può darsi. Aiutato lo stesso.",
	},
	["cls.priest.heal.w33.weight.006"] = {
		"Potrei informarmi, prima di aiutare la gente. Non finirei più.",
		"Niente domande sulla condotta. Poi toccherebbe rispondere anche a me.",
	},
	["cls.priest.heal.w33.weight.007"] = {
		"Questa volta me la scorderò presto. Mi dà fastidio.",
		"La faccia è la prima cosa che perdo. Mi resta una sciocchezza: un bottone, un'andatura.",
	},
	["cls.priest.heal.w33.weight.008"] = {
		"E se non servisse a nessuno, io chi sarei?",
		"Una settimana senza feriti e mi metterei a ispezionare i gomiti alla gente.",
	},
	["cls.priest.heal.w33.weight.009"] = {
		"Qualcosa l'ho pagato. Preferisco non sapere cosa.",
		"Mi manca qualcosa e non so dire cosa. Un nome, forse. Un motivetto.",
		"Con che cosa ho pagato, di preciso?",
	},
	["cls.priest.heal.w33.weight.010"] = {
		"Braccia come corda bagnata.",
		"Dopo, ogni volta, mi pare di avere addosso le braccia di uno più grosso.",
		"Chi mi ha riempito le maniche di sabbia?",
	},
	["cls.priest.heal.w33.weight.011"] = {
		"Più avanti qualcuno avrà di meno per colpa di questo. Lo so. Lo so.",
		"Quel che è andato qui non andrà al prossimo. Speriamo che il prossimo abbia fortuna.",
		"Chi resterà senza, per questo?",
	},
	["cls.priest.heal.w33.weight.012"] = {
		"Se lo merita? Dovrei assumere un giudice.",
		"Se spettasse solo a chi lo merita, avrei una vita tranquillissima.",
		"Meritarlo? Non è detto che lo meriti io.",
	},
	["cls.priest.heal.w33.weight.013"] = {
		"Non sono {g:obbligato|obbligata} a farmi piacere tutti quelli che aiuto. Che sollievo.",
		"Si può curare uno e trovarlo insopportabile. Anche nello stesso momento.",
	},
	["cls.priest.heal.w33.weight.014"] = {
		"Il traghettatore si fa pagare prima che scendano. Gente sveglia.",
		"Una riva, l'altra riva, una moneta, arrivederci. Quello sì che è un mestiere.",
		"Prima il prezzo, poi il fiume. Saggio.",
	},
	["cls.priest.heal.w33.weight.015"] = {
		"Il pastore chiude il recinto e ha finito. Il mio recinto dov'è?",
		"Come pastore sarei un disastro: starei in pena per tutte le greggi della valle.",
	},
	["cls.priest.heal.w33.weight.016"] = {
		"Se do tutto qui, al prossimo che grida cosa rispondo?",
		"Quante cure ho ancora in serbo? Non guardare giù.",
	},
	["cls.priest.heal.w33.weight.017"] = {
		"Doveva essere il mestiere tranquillo. Chi l'ha detto?",
		"Ogni colpo che prende qualcun altro, un attimo dopo bussa da me.",
	},
	["cls.priest.heal.w33.weight.018"] = {
		"Rompere sembra tanto più svelto.",
		"Chi lavora d'ascia sa quando ha finito.",
		"A un'ascia nessuno chiede pazienza.",
	},
	["cls.priest.heal.w33.weight.019"] = {
		"La gente si volta e trova me. Un preavviso l'avrei gradito.",
		"Da quando è a me che si rivolgono?",
		"Mi pesa? Ogni tanto. Mi peserebbe di più se smettessero.",
	},
	["cls.priest.heal.w33.weight.020"] = {
		"Un pensierino acido, proprio in mezzo alla buona azione.",
		"Un po' mi ha dato fastidio. Ecco, l'ho ammesso.",
		"Generosità sì. Buona grazia, meno.",
	},
	["cls.priest.heal.w33.weight.021"] = {
		"Ho esitato. Che resti tra me e me.",
		"Per un attimo non volevo. Nessuno l'ha visto. Io sì.",
		"Il mio sì è arrivato in ritardo.",
	},
	["cls.priest.heal.w33.weight.022"] = {
		"Anni così, e non saprei dirne dieci per nome. Dieci!",
		"Dopo tanti anni a dare, un solco da qualche parte dovrebbe pur esserci.",
	},
	["cls.priest.heal.w33.weight.023"] = {
		"Dopo tanti anni ricordo quelli che protestavano.",
		"Cosa rimane, dopo anni e anni? Le voci. Mai quello che dicevano.",
	},
	["cls.priest.heal.w33.weight.024"] = {
		"Dormire, mangiare, poi i guai altrui. Sbaglio sempre l'ordine.",
		"Mollerei tutto per una bella dormita. Poi tornerei.",
	},
	["cls.priest.heal.w33.weight.025"] = {
		"Ho il cuore in gola, e sono {g:rimasto|rimasta} qui a chiedere, nient'altro.",
		"Chi l'avrebbe detto, che a chiedere venisse il fiatone?",
	},
	["cls.priest.heal.w33.weight.026"] = {
		"Uscendo mi ha scottato. Chiamiamolo pedaggio.",
		"A qualcuno il beneficio, a me la bruciatura. Divisione onesta.",
	},
	["cls.priest.heal.w33.weight.027"] = {
		"Ho le tasche piene di pensieri altrui.",
		"Quanti guai non miei stanno in una testa sola? Lo sto scoprendo.",
		"Di chi è questo pensiero? Mio no.",
	},
	["cls.priest.heal.w33.weight.028"] = {
		"allarga un poco i piedi, come chi ha appena consegnato una cassa.",
		"ha un altro modo di stare in piedi, adesso, da facchino senza carico.",
	},
	["cls.priest.heal.w33.weight.029"] = {
		"scrolla le braccia, come dopo aver portato due secchi.",
		"lascia penzolare le braccia e concede loro un po' di tempo.",
	},
	["cls.priest.heal.w33.weight.030"] = {
		"si preme il pollice tra le sopracciglia e ce lo lascia.",
		"si massaggia la fronte con due dita, piano, senza dare spiegazioni.",
	},
	["cls.priest.heal.w33.weight.031"] = {
		"vacilla di mezzo passo, si riprende e resta al lavoro.",
		"raddrizza le spalle, come chi si rimette in collo tutto il carico.",
	},
	["cls.priest.heal.w33.weight.032"] = {
		"apre bocca per dire quanto è costato, e la richiude.",
		"accenna una frase, la soppesa e se la tiene.",
	},
	["cls.priest.heal.w33.weight.033"] = {
		"ha l'aria di chi ha pagato e non ricorda più che cosa.",
		"aggrotta appena la fronte, come chi è in viaggio e sente di aver scordato qualcosa a casa.",
	},
	["cls.priest.heal.w33.weight.034"] = {
		"si tasta le maniche, soprappensiero, come se mancasse qualcosa.",
		"controlla la cintura, poi una manica, in cerca di ciò che adesso pesa meno.",
	},
	["cls.priest.heal.w33.weight.035"] = {
		"si appoggia alla prima cosa che trova, come per caso.",
		"trova a cosa appoggiarsi e finge di averlo scelto per il panorama.",
	},
	["cls.priest.heal.w33.weight.036"] = {
		"manda fuori un lungo respiro, e un pezzo di giornata va con lui.",
		"soffia tra i denti, come chi cala a terra un baule.",
	},
	["cls.priest.heal.w33.weight.037"] = {
		"sbatte le palpebre come chi è stato svegliato presto.",
		"si asciuga il sudore dal labbro e fa finta di niente.",
	},
	["cls.priest.heal.w33.weight.038"] = {
		"nasconde una mano malferma nella manica opposta.",
		"si guarda tremare le dita, con un certo interesse, finché non la smettono.",
	},
	["cls.priest.heal.w33.weight.039"] = {
		"ritira le dita come da una stufa, e non dice niente.",
		"fa una smorfia nel dare, e nasconde alla vista la mano scottata.",
	},
	["cls.priest.heal.w33.weight.040"] = {
		"Non chiedermi perché. Dovrei inventarmi qualcosa di nobile.",
		"Perché tu? Eri lì, e stavi male.",
	},
	["cls.priest.heal.w33.weight.041"] = {
		"Non dirmi come ti chiami. Poi starei in pena.",
		"Il tuo nome? No, aspetta. Meglio che non lo sappia.",
	},
	["cls.priest.heal.w33.weight.042"] = {
		"La pesca. Potevo darmi alla pesca.",
		"C'è gente che di mestiere sta seduta davanti a uno stagno. Seduta!",
	},
	["cls.priest.heal.w33.weight.043"] = {
		"Dietro a un tessitore nessuno è mai corso gridando aiuto.",
		"La prossima volta, un mestiere con una porta da chiudere.",
	},
	["cls.priest.heal.w33.weight.044"] = {
		"Tu lo faresti per me? Pensaci. Con calma.",
		"Al posto mio faresti lo stesso. Non rispondere troppo in fretta.",
	},
	["cls.priest.heal.w33.weight.045"] = {
		"Sto bene. È solo che sembra costoso.",
		"Non badate alla mia faccia. Dopo fa sempre così.",
	},
	["cls.priest.heal.w33.weight.046"] = {
		"Posso rifarlo qualche altra volta. Non chiedete quante.",
		"Ce n'è ancora, da dove viene questa. Un po'.",
	},
	["cls.priest.heal.w33.weight.047"] = {
		"Ho due braccia. Regolatevi.",
		"Due di me non ci sono. Così, per dire.",
	},
	["cls.priest.heal.w33.weight.048"] = {
		"Se poi salta fuori che sei una canaglia, mi arrabbio.",
		"Non farmene pentire. Non mi riesce bene.",
	},
	["cls.priest.heal.w33.weight.049"] = {
		"Questa era l'ultima. Anche quella prima.",
		"Avevo detto che mi riposavo. Ne dico tante.",
	},
	["cls.priest.heal.w33.weight.050"] = {
		"A te non pesa. A me sì. L'accordo è questo.",
		"Non senti niente? Dalla mia parte pesava di più.",
	},
	["cls.priest.heal.w33.weight.051"] = {
		"Se ti pesa, portami la borsa per un tratto.",
		"Vuoi che siamo pari? Per un po' parla tu al posto mio.",
	},
	["cls.priest.heal.w33.weight.052"] = {
		"Dormirei una settimana. Due, se nessuno urla.",
		"Datemi una sedia e dormo prima che scricchioli.",
	},
	["cls.priest.heal.w33.weight.053"] = {
		"Uno pensa che con gli anni costi meno. Macché.",
		"Dopo tanti anni non so ancora tirare dritto. E ci ho provato, eh.",
	},
	["cls.priest.heal.w33.weight.054"] = {
		"Tu hai un aspetto migliore. Io ho questo.",
		"A te è toccata la parte buona. Goditela.",
	},
	["cls.priest.heal.w33.weight.055"] = {
		"Ne valeva la pena? Non rispondere. Ormai è fatta.",
		"Se ho aiutato la persona sbagliata, dimmelo adesso. Sottovoce.",
	},
	["cls.priest.heal.w33.wish.001"] = {
		"Ti auguro un bel pezzo di strada senza niente da raccontare.",
		"Noia. Ecco cosa ti auguro: noia.",
	},
	["cls.priest.heal.w33.wish.002"] = {
		"Che il male si dimentichi più in fretta di quanto è arrivato.",
		"Con un po' di fortuna, di tutto questo non resterà nemmeno il ricordo.",
	},
	["cls.priest.heal.w33.wish.003"] = {
		"La prossima volta che cadi, che sia sul morbido.",
		"Paglia. Se proprio devi cadere, cerca la paglia.",
	},
	["cls.priest.heal.w33.wish.004"] = {
		"Piccole fortune, ma spesso. A chiunque augurerei quelle, più che una grande una volta sola.",
		"Un sentiero asciutto, la cena presto, un nemico lento. Gli auguri devono essere pratici.",
		"Fortuna piccola, ma tanta.",
	},
	["cls.priest.heal.w33.wish.005"] = {
		"Campa più di me, se non ti spiace.",
		"Fammi un favore: dura più di chiunque. Più di me, soprattutto.",
	},
	["cls.priest.heal.w33.wish.006"] = {
		"Vorrei che finisse in una sciocchezza allegra. Un ballo, per dire. Alle cose serie va già troppa salute.",
		"Che serva a qualcosa di bello, almeno.",
	},
	["cls.priest.heal.w33.wish.007"] = {
		"Che i guai si scordino come ti chiami.",
		"Se la sfortuna bussa, speriamo che sbagli porta.",
		"Guai, al bivio prendete di là.",
	},
	["cls.priest.heal.w33.wish.008"] = {
		"La cosa migliore che posso sperare per chi curo: non rivedersi mai per lo stesso motivo.",
		"D'ora in poi, che io non serva più a niente.",
	},
	["cls.priest.heal.w33.wish.009"] = {
		"Se gli auguri pesassero, per questo ci vorrebbe un mulo.",
		"Ci ho infilato dentro troppa speranza. A momenti le parole scoppiavano.",
		"Troppa speranza per così poche parole.",
	},
	["cls.priest.heal.w33.wish.010"] = {
		"Fatti prendere di rado.",
		"Svelta la gamba, buona la sorte, e quando arriva il colpo tu sii altrove.",
		"Fortuna a te, e calcagna veloci.",
	},
	["cls.priest.heal.w33.wish.011"] = {
		"Anni passati a fare auguri alla gente. Qualcuno sarà pure arrivato.",
		"A quanti ho augurato ogni bene, in tutti questi anni? Mi servirebbe una testa più grande.",
	},
	["cls.priest.heal.w33.wish.012"] = {
		"Che cosa si augura a chi la cura l'ha già avuta? Un po' di giudizio, forse.",
		"La cura è data. Il buon senso, quello lo auguro.",
	},
	["cls.priest.heal.w33.wish.013"] = {
		"Tienilo pure. Indietro non lo voglio.",
		"Te l'ho dato, non prestato. Consumalo tutto.",
	},
	["cls.priest.heal.w33.wish.014"] = {
		"Non posso andare dietro a tutti quelli che curo. Al posto mio ci mando un augurio.",
		"L'augurio va fin là. Io non posso.",
		"Chissà come va a finire, quando io non guardo più.",
	},
	["cls.priest.heal.w33.wish.015"] = {
		"Che la strada sia gentile. E se proprio non le riesce, che sia corta.",
		"Strada buona, o almeno breve.",
	},
	["cls.priest.heal.w33.wish.016"] = {
		"Che tenga finché dura il chiasso. Dopo chiederò di più.",
		"Fino al silenzio. Che regga fino al silenzio.",
	},
	["cls.priest.heal.w33.wish.017"] = {
		"Per favore. Sono due parole piccole, e ci sto appoggiando tutto il mio peso.",
		"Fa' che basti. Per favore.",
	},
	["cls.priest.heal.w33.wish.018"] = {
		"Una benedizione senza nome sopra. Viaggia più leggera.",
		"Su quella benedizione non ho messo il nome di nessuno. Pare che la strada l'abbia trovata.",
		"A chi la riceve: buona salute.",
	},
	["cls.priest.heal.w33.wish.019"] = {
		"Stammi bene, fa' chiasso, da' noia a qualcuno.",
		"Continua a fare danni per un bel pezzo.",
		"Dura un secolo, e renditi insopportabile.",
	},
	["cls.priest.heal.w33.wish.020"] = {
		"C'è chi crede che un augurio detto forte vada a male. Bocca chiusa, allora.",
		"Gli auguri si conservano meglio col coperchio. I cuochi lo dicono dei sughi, ma vale.",
	},
	["cls.priest.heal.w33.wish.021"] = {
		"Denti piccoli, unghie corte, vista scarsa: così auguro che sia il prossimo guaio.",
		"Qualunque cosa venga dopo, che abbia i denti piccoli.",
	},
	["cls.priest.heal.w33.wish.022"] = {
		"Mira storta a chiunque ti voglia male.",
		"Ti tirino pure quello che vogliono, basta che sbaglino.",
		"Frecce storte ai tuoi nemici.",
	},
	["cls.priest.heal.w33.wish.023"] = {
		"Era una preghiera o un augurio? Lo steccato tra i due non l'ho mai trovato.",
		"Preghiera, augurio, speranza testarda. Per tutte e tre ho una voce sola.",
		"Mezza preghiera, mezzo augurio. Che tengano tutte e due le metà.",
	},
	["cls.priest.heal.w33.wish.024"] = {
		"china il capo di un dito, e a quanto pare la benedizione è quella.",
		"accenna il più piccolo degli inchini: la benedizione è servita.",
	},
	["cls.priest.heal.w33.wish.025"] = {
		"Chiesto in cambio: niente. Sperato di nascosto: parecchio.",
		"In cambio non chiedo nulla. Però spero, e senza ritegno.",
	},
	["cls.priest.heal.w33.wish.026"] = {
		"augura buona fortuna col tono di chi chiede il sale.",
		"fa un augurio alla svelta, senza cerimonie.",
	},
	["cls.priest.heal.w33.wish.027"] = {
		"sillaba tre parole senza voce e ci chiude sopra il pugno.",
		"conta tre auguri in silenzio, e sul terzo pare ripensarci.",
	},
	["cls.priest.heal.w33.wish.028"] = {
		"Se ne verrà del bene, io non lo saprò. Che venga lo stesso.",
		"Magari da qui nascerà qualcosa di buono, lontano dai miei occhi. Mi piace pensarlo.",
	},
	["cls.priest.heal.w33.wish.029"] = {
		"La prossima mano tesa, che sia amica.",
		"Dopo questo, spero un po' di dolcezza da qualcun altro. Non posso mica fornirla solo io.",
	},
	["cls.priest.heal.w33.wish.030"] = {
		"Dopo, un sonno profondo e senza sogni. Lo augurerei a chiunque, e un po' anche a me.",
		"Dormire. Ma dormire davvero. Ecco il mio augurio.",
	},
	["cls.priest.heal.w33.wish.031"] = {
		"Cibo caldo e qualcuno con la pazienza di ascoltarti. Ti auguro tutti e due.",
		"Una buona zuppa e un buon orecchio. La mia benedizione è questa.",
		"Mangia, lamentati, e che qualcuno ti ascolti.",
	},
	["cls.priest.heal.w33.wish.032"] = {
		"si batte due volte le nocche sulla testa, in mancanza di legno.",
		"incrocia due dita dietro la schiena e fa finta di niente.",
	},
	["cls.priest.heal.w33.wish.033"] = {
		"Un augurio a chi si fa male e non finirà mai in una canzone.",
		"Gli eroi hanno i loro brindisi. Vorrei che se ne alzasse uno per tutti gli ammaccati.",
	},
	["cls.priest.heal.w33.wish.034"] = {
		"Che duri più dei miei dubbi.",
		"Basta che sopravviva ai miei dubbi. E non è poco.",
	},
	["cls.priest.heal.w33.wish.035"] = {
		"Prima prude, poi passa. Ti auguro che il poi arrivi presto.",
		"Prima il prurito, poi niente. Poi nemmeno il ricordo.",
	},
	["cls.priest.heal.w33.wish.036"] = {
		"Chiedo che duri. Quanto? Non ho mai la faccia tosta di dirlo.",
		"Quanto tempo dovrei chiedere? Tanto. Tanto e basta.",
	},
	["cls.priest.heal.w33.wish.037"] = {
		"Che il peggio sia stato questo.",
		"Se c'è di peggio in serbo per te, spero che si perda per strada.",
	},
	["cls.priest.heal.w33.wish.038"] = {
		"Il mio vero augurio? Restare senza lavoro.",
		"Che bello sarebbe: nessuno si fa male, niente da curare, e io che imparo a fare il pane.",
	},
	["cls.priest.heal.w33.wish.039"] = {
		"Tutto il brutto, più tardi. Molto più tardi. Ecco cosa spero per te.",
		"Dopo. Che il resto venga dopo.",
	},
	["cls.priest.heal.w33.wish.040"] = {
		"dà forma a un augurio senza suono, poi inclina il capo come se potesse rispondere.",
		"sussurra un breve addio: al dolore, non a chi lo portava.",
	},
	["cls.priest.heal.w33.wish.041"] = {
		"Spero che insieme sia partita anche un po' della mia testardaggine. Ne ho da vendere.",
		"Che ci vada dietro anche la mia cocciutaggine. Tutta.",
	},
	["cls.priest.heal.w33.wish.042"] = {
		"Desidero cose piccole. Quelle, ogni tanto, vengono concesse.",
		"Chiedere poco, e chiedere spesso. Chiunque ascolti, prima o poi si stanca.",
	},
	["cls.priest.heal.w33.wish.043"] = {
		"Che io arrivi in tempo per tutto quello che ho promesso.",
		"In tempo. Fa' che io arrivi in tempo.",
	},
	["cls.priest.heal.w33.wish.044"] = {
		"pronuncia due volte le parole di chiusura: una per la ferita, una per la strada.",
		"ripete l'ultima parola, casomai non si fosse sentita.",
	},
	["cls.priest.heal.w33.wish.045"] = {
		"Luce, pensaci tu quando io guardo altrove.",
		"Luce, tieni un occhio aperto da quella parte. Io ne ho solo due.",
	},
	["cls.priest.heal.w33.wish.046"] = {
		"Che la Luce ti vada avanti e tolga i sassi.",
		"Luce sulla tua strada, e pochi sassi.",
	},
	["cls.priest.heal.w33.wish.047"] = {
		"Chiedo alla Luce di essere più gentile lì che con me. A volte mi pare che ascolti.",
		"Piano, lì, Luce. Quel che pizzica tienilo per me.",
		"Risparmia chi curo, Luce. Me, bruciami pure.",
	},
	["cls.priest.heal.w33.wish.048"] = {
		"I predicatori dell'Ombra Dimenticata riderebbero di questo augurio. L'ho fatto lo stesso.",
		"Pensa a te, dice il credo dell'Ombra. E io qui, a fare auguri al prossimo.",
	},
	["cls.priest.heal.w33.wish.049"] = {
		"Elune ti cammini accanto, dal lato che non vedi.",
		"Dove tu non guardi, guardi Elune.",
		"Elune alle tue spalle, dove non controlli mai.",
	},
	["cls.priest.heal.w33.wish.050"] = {
		"Elune, non chiedo molto: per chi ho appena curato, tante lune.",
		"Tante lune, Elune. Non contarle neanche.",
	},
	["cls.priest.heal.w33.wish.051"] = {
		"Elune ha pazienza con le creature selvatiche e con gli sciocchi. Ovvero, con quasi tutti quelli che curo.",
		"Dea, porta pazienza. Ci sto provando anch'io.",
	},
	["cls.priest.heal.w33.wish.052"] = {
		"Puoi perdere il sentiero. Elune non perde te.",
		"Elune rischiari anche il sentiero che prenderai per sbaglio.",
	},
	["cls.priest.heal.w33.wish.053"] = {
		"Ai loa piacciono le teste dure. Vedi di piacergli.",
		"Fa' divertire i loa, e vorranno vederti più a lungo.",
	},
	["cls.priest.heal.w33.wish.054"] = {
		"Da qualunque parte tiriate, loa, tirate piano.",
		"Piano, loa. Lì c'è già la mia parola.",
	},
	["cls.priest.heal.w33.wish.055"] = {
		"Spero che i loa siano di buon umore, quando si parlerà di te.",
		"La fortuna dei loa a te. Quella buona.",
	},
	["cls.priest.heal.w33.wish.056"] = {
		"Giù le mani da lì, loa. Chiedetemi qualcos'altro.",
		"Certi spiriti fanno raccolta di feriti. Guardate in un'altra pentola, loa: questa ha il coperchio.",
	},
	["cls.priest.heal.w33.word.001"] = {
		"A metà c'è un parolone. Rallento sempre, come davanti a un gradino rotto.",
		"Su quello lungo, per poco non inciampavo.",
	},
	["cls.priest.heal.w33.word.002"] = {
		"Mezza sillaba me la sono mangiata. Ha funzionato lo stesso.",
		"Manca una sillaba all'appello. Finora nessuna protesta.",
		"Era la vocale giusta? La spalla dice di sì.",
	},
	["cls.priest.heal.w33.word.003"] = {
		"continua a muovere le labbra per un po', quando la voce ha già smesso.",
		"finisce a voce alta, poi ripete l'ultimo verso in silenzio.",
	},
	["cls.priest.heal.w33.word.004"] = {
		"Volevo dirlo sottovoce.",
		"Troppo forte? Era un dolore rumoroso.",
		"Chiedo scusa. Con la botta mi si è rotto il tono basso.",
	},
	["cls.priest.heal.w33.word.005"] = {
		"batte sul ginocchio il metro dei versi: lunga, breve, breve, lunga.",
		"tiene il tempo con la punta di un dito fino all'ultima battuta, poi lo lascia riposare.",
	},
	["cls.priest.heal.w33.word.006"] = {
		"In quella frase lavora una parola sola. Sapessi quale, manderei a casa le altre.",
		"Quale pezzo è che cura? Toglierne uno per vedere, non mi fido.",
	},
	["cls.priest.heal.w33.word.007"] = {
		"Ci ho infilato un per favore. Nel testo non c'è.",
		"Il testo non prevede un per favore. Il mio sì.",
	},
	["cls.priest.heal.w33.word.008"] = {
		"Il finale era quasi tutto un borbottio. Ma un borbottio convinto.",
		"Il pezzo che mi sfuggiva l'ho canticchiato. Il motivo, almeno, è carino.",
	},
	["cls.priest.heal.w33.word.009"] = {
		"Il dolore mi dà un accento. Di dove, non saprei.",
		"Quando fa male, le mie vocali si trasferiscono all'estero.",
	},
	["cls.priest.heal.w33.word.010"] = {
		"È scritta per qualcun altro: lui, lei, costui. Per me devo prima curare la grammatica.",
		"Prima persona singolare. La forma più difficile di quel verbo.",
	},
	["cls.priest.heal.w33.word.011"] = {
		"Detta a denti stretti. Vale lo stesso.",
		"Era una preghiera. Il ringhio è in omaggio.",
		"Mascella serrata, concetto chiaro.",
	},
	["cls.priest.heal.w33.word.012"] = {
		"la coda della preghiera la canticchia invece di dirla, appena fuori nota.",
		"lascia che il verso finale diventi un motivetto, e il motivetto niente.",
	},
	["cls.priest.heal.w33.word.013"] = {
		"A metà c'è una pausa. Secondo me è il verso più bello.",
		"È il vuoto tra le due metà a dire di più.",
	},
	["cls.priest.heal.w33.word.014"] = {
		"In mezzo c'era un'imprecazione. Pare che abbia aiutato.",
		"La quarta parola non contatela. Quella l'ha detta il dolore.",
	},
	["cls.priest.heal.w33.word.015"] = {
		"Detta così piatta, poteva essere la ricetta di una minestra.",
		"L'ho recitata come un elenco di rape. Eppure.",
	},
	["cls.priest.heal.w33.word.016"] = {
		"A metà ho sentito cosa dice davvero quel verso. Quasi smettevo, per ascoltarlo.",
		"Ah. Ecco cosa vuol dire.",
	},
	["cls.priest.heal.w33.word.017"] = {
		"Le vocali aperte tirano, le consonanti dure pizzicano. Il male lo potrei disegnare a orecchio.",
		"Quella l'ho sentita a ogni consonante.",
	},
	["cls.priest.heal.w33.word.018"] = {
		"ripete piano l'ultima parola, come chi morde una moneta per vedere se è buona.",
		"dice due volte la parola finale, la seconda con una piccola alzata di spalle.",
	},
	["cls.priest.heal.w33.word.019"] = {
		"alla fine si schiarisce la gola, come se il passo solenne avesse lasciato briciole.",
		"tossicchia con garbo, come un ospite che sta per alzarsi da tavola.",
	},
	["cls.priest.heal.w33.word.020"] = {
		"Metà di quel che ho detto non saprei nemmeno scriverlo.",
		"Non chiedetemi di metterlo per iscritto.",
	},
	["cls.priest.heal.w33.word.021"] = {
		"L'aria è finita una parola prima. Mi è venuta incontro lei.",
		"Niente fiato. Il finale l'ho pensato.",
	},
	["cls.priest.heal.w33.word.022"] = {
		"Un singhiozzo, proprio sul passo solenne.",
		"Preghiera, singhiozzo, preghiera. È tutta così.",
	},
	["cls.priest.heal.w33.word.023"] = {
		"Il passo sui meriti l'ho saltato. Non mi pareva il momento di sollevare la questione.",
		"Via la strofa sulla virtù. O non s'è notato, o qualcosa ha avuto tatto.",
	},
	["cls.priest.heal.w33.word.024"] = {
		"Ho promesso prudenza. Mi è stato concesso prima che finissi di mentire.",
		"Ho detto mai più. Ha lasciato correre.",
	},
	["cls.priest.heal.w33.word.025"] = {
		"Ecco che voce ho quando fa male. Me lo chiedevo.",
		"La mia voce, senza la vernice.",
		"Ero io, quella voce? Sembrava di qualcuno da aiutare.",
	},
	["cls.priest.heal.w33.word.026"] = {
		"comincia con una voce che trema e finisce con una che non trema più.",
		"attacca con voce roca, e all'ultimo verso ha ritrovato il proprio tono.",
	},
	["cls.priest.heal.w33.word.027"] = {
		"Dopo tanti anni il testo mi ha scavato un solco nella lingua. Ormai scende da solo.",
		"Con gli anni che ho di mestiere, la direi anche sotto una frana.",
	},
	["cls.priest.heal.w33.word.028"] = {
		"Non fate caso a me. Parlo tra me e me, e funziona.",
		"Io parlo al mio gomito, e lui ascolta. Chi altro può dirlo?",
	},
	["cls.priest.heal.w33.word.029"] = {
		"Chi l'ha scritta non mi conosceva, eppure mi calza come uno stivale vecchio.",
		"Chissà chi l'ha detta per primo, e dove gli faceva male.",
	},
	["cls.priest.heal.w33.word.030"] = {
		"Detto. Sentito. Tanto basta.",
		"Chiesto per intero, e risposto.",
		"Così fu chiesto. Così tenga.",
	},
	["cls.priest.heal.w33.word.031"] = {
		"Osso, ricorda il tuo posto. Pelle, ricorda i tuoi confini.",
		"Carne, fa' memoria.",
		"Torna alla forma che avevi.",
	},
	["cls.priest.heal.w33.word.032"] = {
		"A rigore era una richiesta. Aveva i modi di un ordine.",
		"Forse ho usato un tono brusco. È venuta lo stesso. Io non l'avrei fatto.",
	},
	["cls.priest.heal.w33.word.033"] = {
		"Al terzo verso pensavo ad altro. La cura no.",
		"Alla fine stavo pensando agli stivali. Non se l'è presa.",
	},
	["cls.priest.heal.w33.word.034"] = {
		"posa le frasi a distanza regolare, come chi lastrica un sentiero.",
		"dà a ogni sillaba lo stesso peso, e non ne affretta nessuna.",
	},
	["cls.priest.heal.w33.word.035"] = {
		"I guaritori da campo dicono che per sé si prega corto, altrimenti diventa un discorso.",
		"Una riga di più, ed è un'arringa.",
	},
	["cls.priest.heal.w33.word.036"] = {
		"C'è chi dice che a ringraziare presto la cura si fermi a metà. Ho aspettato. Adesso: grazie.",
		"C'è chi crede che dirci dentro il proprio nome porti male. Sul mio ho tossito.",
	},
	["cls.priest.heal.w33.word.037"] = {
		"dice l'inizio come una lamentela e la fine come una scusa.",
		"la borbotta tutta di traverso, da un angolo della bocca.",
	},
	["cls.priest.heal.w33.word.038"] = {
		"Al secondo verso mi ci ha portato l'abitudine. Da lì in poi ho cominciato a dirlo sul serio.",
		"La bocca è partita senza di me. L'ho raggiunta sul finale.",
	},
	["cls.priest.heal.w33.word.039"] = {
		"Ahi. Quella parola lì, quella con gli spigoli.",
		"Lì in mezzo c'è un verbo che morde.",
	},
	["cls.priest.heal.w33.word.040"] = {
		"Quella frase era per me. La prossima è tua.",
		"Non stavo parlando con te!",
		"Ti dispiace? Ero a metà di un verso.",
	},
	["cls.priest.heal.w33.word.041"] = {
		"Solo i verbi. Gli aggettivi belli, in tempo di pace.",
		"Via il preambolo, dentro la supplica.",
	},
	["cls.priest.heal.w33.word.042"] = {
		"Le frasi in fila. Tutto il resto, qui, può andare in disordine.",
		"Prima parola, seconda, terza. Il chiasso faccia pure.",
		"La lingua è rimasta calma. Qualcosa di me doveva.",
	},
	["cls.priest.heal.w33.word.043"] = {
		"prega al ritmo dei propri piedi, una parola per ogni passo.",
		"infila l'ultimo verso tra un colpo e l'altro, e non ne cade una lettera.",
	},
	["cls.priest.heal.w33.word.044"] = {
		"In questo baccano non mi sentivo nemmeno io. Qualcos'altro sì.",
		"Con tutto questo fracasso, è passato un borbottio.",
	},
	["cls.priest.heal.w33.word.045"] = {
		"Fa' pure tutto il chiasso che vuoi. Il mio l'ho già detto.",
		"Tu mettici il rumore. Al senso ci penso io.",
	},
	["cls.priest.heal.w33.word.046"] = {
		"Per poco non mi prendeva sulla virgola. Che modi.",
		"Ma chi è che attacca la gente a metà di una vocale?",
	},
	["cls.priest.heal.w33.word.047"] = {
		"sputa la frase sacra come un insulto, senza smettere di fulminare il nemico con gli occhi.",
		"prega a squarciagola, dritto in faccia al nemico.",
	},
	["cls.priest.heal.w33.word.048"] = {
		"Tu parli a colpi. Io rispondo in versi.",
		"Colpiscimi tra un verso e l'altro, se ci riesci.",
	},
	["cls.priest.heal.w33.word.049"] = {
		"prova un finale diverso, aggrotta la fronte e si tiene quello vecchio.",
		"abbellisce l'ultimo gesto con uno svolazzo, poi pare ripensarci.",
	},
	["cls.priest.heal.w33.word.050"] = {
		"conta le strofe sulle dita, e un dito avanza.",
		"arrivando in fondo si volta, come se avesse perso una riga per strada.",
	},
	["cls.priest.heal.w33.word.051"] = {
		"chiude l'ultima sillaba di scatto, come un coperchio che sbatte.",
		"al frastuono risponde con tre parole corte.",
	},
	["cls.priest.heal.w33.word.052"] = {
		"dice il nome della Luce una volta sola, senza cerimonie, come chi chiama il vicino dallo steccato.",
		"invoca la Luce senza alzare la voce.",
	},
	["cls.priest.heal.w33.word.053"] = {
		"Tante grazie, Luce. La faccio breve, che hai da lavorare.",
		"Luce, grazie. Il discorso è tutto qui.",
	},
	["cls.priest.heal.w33.word.054"] = {
		"Ahi. Sì. Grazie. Ahi.",
		"Luce. Ahia. Luce. Ahia. È un inno breve.",
		"Quel verso, a leggerlo, pizzicava meno.",
	},
	["cls.priest.heal.w33.word.055"] = {
		"sul nome della Luce, che è la parte che scotta, stringe i denti, e finisce la frase.",
		"pronuncia piano le parole sacre, come chi mangia ortiche di proposito.",
	},
	["cls.priest.heal.w33.word.056"] = {
		"tiene il nome di Elune per ultimo, e lo posa come una cosa fragile.",
		"parla a Elune col tono che si usa accanto a un animale addormentato.",
	},
	["cls.priest.heal.w33.word.057"] = {
		"dopo il nome di Elune lascia un silenzio, lungo quanto basta per una risposta.",
		"dice Elune, e poi per un pezzo non dice più niente.",
	},
	["cls.priest.heal.w33.word.058"] = {
		"Elune mi ha sentito in mezzo a questo baccano. E tu?",
		"Abbassa la voce. Sto parlando con Elune.",
	},
	["cls.priest.heal.w33.word.059"] = {
		"detto tutto, schiocca due volte la lingua, una piccola cortesia verso i loa.",
		"si inchina ai loa, una volta per la domanda e una per la risposta.",
	},
	["cls.priest.heal.w33.word.060"] = {
		"parla ai loa a mezza bocca, come chi salda una scommessa.",
		"ringraziati i loa, strizza l'occhio a nessuno in particolare.",
	},
	["cls.priest.heal.w33.word.061"] = {
		"Sto parlando coi loa. Aspetta il tuo turno.",
		"Ai loa piacciono le preghiere rumorose. Continua a far chiasso!",
	},
	["cls.priest.heal.w33.word.062"] = {
		"Coi loa prima si lusinga, poi si chiede, poi si ringrazia. Ho fatto al contrario, ed è passata.",
		"Ho scordato di lusingare i loa, prima. Devono essere di buonumore.",
	},
	["cls.priest.victory.w33.after.001"] = {
		"muove la mascella a destra e a sinistra finché non si ricorda come si sta in pace.",
		"smette di stringere i denti.",
		"sbadiglia, ma solo per la mascella.",
	},
	["cls.priest.victory.w33.after.002"] = {
		"si ritrova un pugno ancora chiuso e lo apre un dito dopo l'altro, quasi potesse esserci dentro qualcosa.",
		"guarda il proprio pugno serrato e aspetta che se ne accorga.",
		"concede a un pugno il permesso di aprirsi.",
	},
	["cls.priest.victory.w33.after.003"] = {
		"si china a riallacciare uno stivale, con molta più cura di quanta ne meriti un laccio.",
		"fa un nodo al laccio, lo disfa, lo rifà come si deve.",
	},
	["cls.priest.victory.w33.after.004"] = {
		"si accorge di avere una manica arrotolata fino al gomito, la guarda storto e la srotola.",
		"tira giù una manica che era salita al gomito per conto suo.",
		"si studia le maniche: una su, una giù.",
	},
	["cls.priest.victory.w33.after.005"] = {
		"gira piano la testa a sinistra, poi a destra, finché qualcosa nel collo scatta e si dichiara d'accordo.",
		"inclina il capo fino a far schioccare il collo.",
	},
	["cls.priest.victory.w33.after.006"] = {
		"si spazzola una spalla su cui non c'era niente.",
		"scaccia dalla manica un granello invisibile, con grande autorità.",
		"si spolvera un ginocchio pulitissimo.",
	},
	["cls.priest.victory.w33.after.007"] = {
		"si raddrizza per gradi: prima le ginocchia, poi la schiena, e il mento per ultimo.",
		"si distende piano, come una lettera rimasta piegata troppo a lungo.",
		"si rimette {g:dritto|dritta} a rate.",
	},
	["cls.priest.victory.w33.after.008"] = {
		"cambia presa, scuote il polso rimasto libero, poi torna alla presa di prima.",
		"fa ruotare un polso stanco, poi l'altro, per non fare preferenze.",
	},
	["cls.priest.victory.w33.after.009"] = {
		"si rigira la cintura addosso finché la fibbia non torna davanti.",
		"scopre che la fibbia è emigrata su un fianco, e la riaccompagna al suo posto con i pollici.",
		"raddrizza la fibbia con una nocca.",
	},
	["cls.priest.victory.w33.after.010"] = {
		"alza uno stivale per guardarne la suola, poi l'altro, con un equilibrio discutibile.",
		"esamina la suola di uno stivale saltellando sul gemello.",
		"si pulisce uno stivale con l'altro.",
	},
	["cls.priest.victory.w33.after.011"] = {
		"tende una mano col palmo in giù e la osserva finché non ha più niente da dire.",
		"allunga le dita e aspetta che si posino, come uccelli su uno steccato.",
	},
	["cls.priest.victory.w33.after.012"] = {
		"piega in due un pezzo di stoffa, poi in quattro, e lo ripone come fosse un documento.",
		"stira uno straccio col palmo e ne ricava un quadrato perfetto.",
	},
	["cls.priest.victory.w33.after.013"] = {
		"rimette dal verso giusto il colletto, sfidando chiunque ad averlo notato.",
		"segue con le dita un colletto tutto storto e lo raddrizza a tentoni.",
		"doma il colletto, cominciando da sinistra.",
	},
	["cls.priest.victory.w33.after.014"] = {
		"abbassa le spalle. Una resta su, e bisogna dirglielo due volte.",
		"porta le spalle indietro, poi in basso, poi dove stanno di solito.",
		"lascia cadere una spalla, poi la vicina.",
	},
	["cls.priest.victory.w33.after.015"] = {
		"infila un pollice sotto una cinghia e la scosta dal punto dove mordeva.",
		"allenta una cinghia di un buco. Il sollievo si vede da lontano.",
		"concede un po' di gioco a una cinghia.",
	},
	["cls.priest.victory.w33.after.016"] = {
		"passa la bisaccia sull'altra spalla, ci pensa, e la rimette dov'era.",
		"si sistema la bisaccia con una scrollata; la bisaccia non è dello stesso parere.",
		"tira su la bisaccia. Pende. Pazienza.",
	},
	["cls.priest.victory.w33.after.017"] = {
		"riaccosta i piedi con calma, come se quella posa larga fosse soltanto in prestito.",
		"si accorge di avere ancora le gambe piantate, e scioglie la posizione.",
	},
	["cls.priest.victory.w33.after.018"] = {
		"si passa un palmo sul fianco, lo esamina, e ripete l'operazione.",
		"strofina i palmi uno contro l'altro e arriccia il naso davanti al risultato.",
		"si guarda un palmo, poi guarda altrove.",
	},
	["cls.priest.victory.w33.after.019"] = {
		"tocca col pollice la punta di ogni dito, contando sottovoce, e il totale torna.",
		"conta le proprie dita. Poi le riconta.",
	},
	["cls.priest.victory.w33.after.020"] = {
		"tasta due costole, un gomito e un ginocchio, come un carrettiere che controlla le ruote.",
		"si passa in rassegna giuntura per giuntura, con un dito diffidente.",
	},
	["cls.priest.victory.w33.after.021"] = {
		"batte un tacco, poi l'altro, finché gli stivali non tornano a calzare.",
		"muove il piede finché non riscende in fondo allo stivale.",
	},
	["cls.priest.victory.w33.after.022"] = {
		"allarga la cintura di un buco, riflette sulla questione, e la stringe com'era.",
		"si tira su la cintura con l'aria di chi chiude bottega.",
	},
	["cls.priest.victory.w33.after.023"] = {
		"allunga un braccio, sente lamentarsi una cucitura, e lo riabbassa con rispetto.",
		"alza le braccia e ascolta che cosa ne pensa la stoffa.",
	},
	["cls.priest.victory.w33.after.024"] = {
		"disegna cerchi con una caviglia, prima in un verso, poi nell'altro, e intanto la ascolta.",
		"mette alla prova la caviglia, che brontola e ubbidisce.",
		"posa un piede come chi chiede permesso.",
	},
	["cls.priest.victory.w33.after.025"] = {
		"si preme un pollice nel palmo, come per svegliare chi ci abita.",
		"si massaggia un pollice finché non si sveglia.",
	},
	["cls.priest.victory.w33.after.026"] = {
		"si passa la lingua sui denti e fa l'appello.",
		"saggia un dente con la lingua. Regge.",
		"batte i denti una volta, per prova.",
	},
	["cls.priest.victory.w33.after.027"] = {
		"cerca con le dita un bottone che non c'è più, e insiste per un pezzo.",
		"chiude un fermaglio, che si lascia convincere al terzo tentativo.",
	},
	["cls.priest.victory.w33.after.028"] = {
		"toglie una scheggia dal polsino e la rigira, come se potesse essere firmata.",
		"stacca dalla stoffa tre lappole e se le allinea sul palmo.",
	},
	["cls.priest.victory.w33.after.029"] = {
		"Alle ginocchia la notizia è arrivata tardi: sono ancora pronte a reggere l'urto.",
		"Qualcuno avverta le gambe che è finita.",
	},
	["cls.priest.victory.w33.after.030"] = {
		"Dita, dieci. Gomiti, due. Per i piedi mi fido.",
		"Testa: attaccata. Braccia: una per lato. Il resto lo verifico con comodo.",
		"Mi pare che ci sia tutto. Lo saprò alle prime scale.",
	},
	["cls.priest.victory.w33.after.031"] = {
		"La testa sta ancora preparando la mossa successiva. Posa la penna, su.",
		"Grazie, istinto. Puoi andare.",
	},
	["cls.priest.victory.w33.after.032"] = {
		"Ogni cosa è tornata alla sua velocità. L'unica che corre ancora è la mia testa.",
		"Piano. Qui di corsa ci sono soltanto io.",
	},
	["cls.priest.victory.w33.after.033"] = {
		"Ho la sabbia fra i denti. Ma quando l'ho aperta, la bocca?",
		"A quanto pare ho masticato polvere. Manca di sale.",
	},
	["cls.priest.victory.w33.after.034"] = {
		"Stavo gridando? La gola dice di sì.",
		"Mi è rimasta una voce di ghiaia. Dovevo avere parecchio da dire.",
	},
	["cls.priest.victory.w33.after.035"] = {
		"Cinghia. Bisaccia. Lacci. Poi pensare, se avanza spazio.",
		"Prima le piccole cose: che cosa si è allentato, che cosa manca, che cosa ho al rovescio.",
	},
	["cls.priest.victory.w33.after.036"] = {
		"Non sederti. Se ti siedi, diventi un mobile.",
		"Conosco questa stanchezza. Le offri una sedia, e lei ci si trasferisce.",
	},
	["cls.priest.victory.w33.after.037"] = {
		"Il fiato tornerà quando gli pare, come i gatti.",
		"Dentro l'aria. Bene. Adesso fuori.",
	},
	["cls.priest.victory.w33.after.038"] = {
		"Il cuore corre ancora. Guarda che non ti insegue nessuno.",
		"Senti come martella, qui dentro. Si stancherà prima di me.",
	},
	["cls.priest.victory.w33.after.039"] = {
		"Mi {g:sono fermato|sono fermata} a riprendere fiato. Che abitudine: non ne ho più da un pezzo.",
		"Per poco non mi mettevo ad ansimare. Il corpo si scorda di avere la dispensa.",
	},
	["cls.priest.victory.w33.after.040"] = {
		"Non si è staccato niente. Si impara a controllare.",
		"Vediamo: ho lasciato indietro qualcosa? Di me, intendo.",
	},
	["cls.priest.victory.w33.after.041"] = {
		"Il tremito arriva dopo, da persona educata. Lasciamogli fare il suo giro.",
		"Adesso tremo? Adesso? E va bene. Ma alla svelta.",
	},
	["cls.priest.victory.w33.after.042"] = {
		"Dopo tutti questi anni la schiena ha diritto al suo parere. Lo vorrei solo più breve.",
		"Anni fa, prima di protestare, la schiena mi avvertiva.",
	},
	["cls.priest.victory.w33.after.043"] = {
		"Ormai questo minuto lo conosco come si conosce una scala al buio.",
		"Dopo tanti anni il primo minuto è sempre uguale: troppo lento, troppo nitido.",
	},
	["cls.priest.victory.w33.after.044"] = {
		"Nel primo minuto non si decide niente. Quello che viene in mente adesso è tutto da buttare.",
		"Aspetta. Questo è il momento dei lacci, non delle scelte.",
	},
	["cls.priest.victory.w33.after.045"] = {
		"Ho fame. Sarà anche indecente, ma ho fame lo stesso.",
		"Primo pensiero lucido: il formaggio.",
	},
	["cls.priest.victory.w33.after.046"] = {
		"Un momento. Le ginocchia stanno mettendo la cosa ai voti.",
		"Un attimo di pazienza: io ci sono, le gambe stanno arrivando.",
		"Camminare? Fra un attimo. Forse.",
	},
	["cls.priest.victory.w33.after.047"] = {
		"Stivali, due. Borsa, chiusa. Dignità, da definire.",
		"Braccia, gambe, umore. Due su tre sono a posto.",
		"Non manca niente, a parte la pazienza.",
	},
	["cls.priest.victory.w33.after.048"] = {
		"Adesso mi raddrizzo. A tappe.",
		"Su, schiena. Lo so che sei capace, ti ho vista farlo.",
	},
	["cls.priest.victory.w33.after.049"] = {
		"Avevo un laccio sciolto dall'inizio alla fine. Dall'inizio alla fine!",
		"Tutto questo con uno stivale slacciato. Chiamiamola sicurezza.",
	},
	["cls.priest.victory.w33.after.050"] = {
		"Adesso non farò niente, e lo farò con impegno.",
		"Con permesso, resto qui a fare il palo.",
	},
	["cls.priest.victory.w33.after.051"] = {
		"Prima respirare. Poi parlare.",
		"Dal naso, piano. Così. Do buoni consigli, quando li ascolto.",
	},
	["cls.priest.victory.w33.after.052"] = {
		"Se parlo a raffica non c'è da preoccuparsi: passa.",
		"Dopo mi prende la chiacchiera. L'ho già detto? Mi sa che l'ho già detto.",
	},
	["cls.priest.victory.w33.after.053"] = {
		"Mi do una controllata, poi torno a essere utile.",
		"Vedo che cosa si è allentato, poi si riparte.",
	},
	["cls.priest.victory.w33.after.054"] = {
		"Questa spalla, un tempo, girava anche dall'altra parte. Ne sono {g:certo|certa}.",
		"Si piega tutto. Qualcosa perfino nel verso giusto.",
	},
	["cls.priest.victory.w33.fallen.001"] = {
		"Facevi la guardia a qualcosa? Non mi è venuto in mente di chiederlo.",
		"Che cosa mi nascondevi? Tienilo pure.",
	},
	["cls.priest.victory.w33.fallen.002"] = {
		"Su questo non si esulta. Un cenno del capo può bastare.",
		"Niente trofei. Dico sul serio.",
	},
	["cls.priest.victory.w33.fallen.003"] = {
		"Colpevole di pessimo tempismo. Pena già scontata.",
		"L'accusa era: brutto carattere. Il debito è pagato.",
	},
	["cls.priest.victory.w33.fallen.004"] = {
		"Se lo chiede un bardo: grande il doppio, e tre volte più feroce.",
		"Ogni volta che la racconterò, crescerà un po'.",
	},
	["cls.priest.victory.w33.fallen.005"] = {
		"Visto da laggiù, il mostro ero io. Dimentico sempre che si può guardare da due parti.",
		"Chissà che cosa vedeva in me. Niente di buono.",
	},
	["cls.priest.victory.w33.fallen.006"] = {
		"Che cosa faceva, quando non combatteva? Non lo saprò mai, e mi dà fastidio.",
		"Avrà avuto anche ore noiose.",
		"Ne ho visto soltanto il lato peggiore.",
	},
	["cls.priest.victory.w33.fallen.007"] = {
		"Nessuna delle preghiere che so va bene per una cosa simile. Dovrò stringerne una in vita.",
		"Quale preghiera ci va, qui? Ne provo tre.",
		"Qui la preghiera va larga. Ne dico metà.",
	},
	["cls.priest.victory.w33.fallen.008"] = {
		"Per odiare servirebbe più tempo di quanto è durato lo scontro.",
		"Cerco l'odio e trovo solo un avanzo di frastuono.",
		"L'odio? Costa troppo mantenerlo.",
	},
	["cls.priest.victory.w33.fallen.009"] = {
		"La compassione è un gradino, e sopra ci starei io. Resto al piano.",
		"Niente compassione: serve solo a farmi sentire più in alto.",
	},
	["cls.priest.victory.w33.fallen.010"] = {
		"Qualcosa che aveva cominciato resterà a metà.",
		"Forse era in cammino verso un posto. Ora è in ritardo per sempre.",
	},
	["cls.priest.victory.w33.fallen.011"] = {
		"Comunque vedesse il mondo, adesso nessuno lo vede più così.",
		"Si è spento un intero modo di guardare. Non ho mai chiesto com'era.",
	},
	["cls.priest.victory.w33.fallen.012"] = {
		"In mezzo a tutta quella furia sembrava più grande. Vale anche per me, immagino.",
		"Adesso che tace, occupa meno posto.",
	},
	["cls.priest.victory.w33.fallen.013"] = {
		"Un po' prima, un po' più a sinistra, e di me non avrebbe mai saputo niente.",
		"Dieci passi più in là, e sarebbe ancora in giro per i fatti suoi.",
		"Bastava così poco perché andasse altrimenti.",
	},
	["cls.priest.victory.w33.fallen.014"] = {
		"Se aveva paura, l'ha nascosta meglio di me.",
		"Aveva paura? Non ho avuto modo di accorgermene.",
		"Spero che la furia non lasciasse posto alla paura.",
	},
	["cls.priest.victory.w33.fallen.015"] = {
		"Giudicare non tocca a me: della lite ero una metà.",
		"Fare da giudice, io? Sono di parte.",
		"Colpevole o no, il caso è chiuso.",
	},
	["cls.priest.victory.w33.fallen.016"] = {
		"No, non la addolcisco. Era un pericolo, e adesso non lo è. Ci metto la firma.",
		"Un pericolo, e adesso no. Buon lavoro.",
	},
	["cls.priest.victory.w33.fallen.017"] = {
		"Qualcuno, chissà dove, avrà vita più facile e non saprà mai perché.",
		"Qualcosa di più piccolo può smettere di nascondersi.",
	},
	["cls.priest.victory.w33.fallen.018"] = {
		"Fra non molto me ne dimenticherò. Dovrebbe darmi più fastidio di così.",
		"Ti dimenticherò. Chiedo scusa in anticipo.",
	},
	["cls.priest.victory.w33.fallen.019"] = {
		"Ultime parole non ne ha dette, o almeno non le ho capite.",
		"Se alla fine ha detto qualcosa, ci stavo parlando sopra io.",
		"Ultime parole, che io sappia, nessuna.",
	},
	["cls.priest.victory.w33.fallen.020"] = {
		"Colpa mia, colpa sua, sfortuna. Le mescolo, e nessuna resta in cima.",
		"Di chi è la colpa? Ho tre risposte e nessuna preferita.",
	},
	["cls.priest.victory.w33.fallen.021"] = {
		"Mi sorprendo ad aspettare che si rialzi.",
		"Non si rialza. Ho guardato due volte.",
		"A terra. Davvero a terra? Sì, a terra.",
	},
	["cls.priest.victory.w33.fallen.022"] = {
		"Mi dispiace, ed è un sollievo. C'è posto per tutti e due.",
		"Prima il sollievo, poi il dispiacere. In quest'ordine.",
	},
	["cls.priest.victory.w33.fallen.023"] = {
		"Cerco il rimorso come si cerca con la lingua un dente che balla. Non balla niente.",
		"Rimorsi, finora, nessuno. Ripasso più tardi.",
	},
	["cls.priest.victory.w33.fallen.024"] = {
		"Con un'ostinazione così, usata altrove, si reggeva un ponte.",
		"Tanta fatica, e più nessun posto dove metterla.",
	},
	["cls.priest.victory.w33.fallen.025"] = {
		"Così non si comincia. Qualcosa era andato storto molto prima del mio arrivo.",
		"Il danno l'ha fatto qualcos'altro. Io ho incontrato il risultato.",
	},
	["cls.priest.victory.w33.fallen.026"] = {
		"Forse, parlandone, si risolveva. Sì, ma in che lingua?",
		"Magari bastavano due parole. Quali, però?",
	},
	["cls.priest.victory.w33.fallen.027"] = {
		"I suoi guai sono finiti tutti. Dei miei, uno.",
		"Risolti tutti i suoi problemi, e uno solo dei miei.",
	},
	["cls.priest.victory.w33.fallen.028"] = {
		"Mi costringo a guardare. A chi perde si deve almeno questo.",
		"Guarda per bene, una volta. Poi vai.",
		"Girarsi dall'altra parte sarebbe comodo. Guardo.",
	},
	["cls.priest.victory.w33.fallen.029"] = {
		"Niente di personale, per quel che ne so. Quasi quasi è peggio.",
		"Motivi di antipatia ne ho parecchi. Tutti pratici.",
	},
	["cls.priest.victory.w33.fallen.030"] = {
		"Fra gli ultimi incontri che ha fatto al mondo ci sono io. Come commiato, poca roba.",
		"Con tanta compagnia possibile, proprio la mia.",
	},
	["cls.priest.victory.w33.fallen.031"] = {
		"Le fini sono disordinate. Nessuno spazza il pavimento prima.",
		"Ecco com'è una fine, vista da questa parte: disordinata, e senza spiegazioni.",
	},
	["cls.priest.victory.w33.fallen.032"] = {
		"Non ho bisogno di pensarne male. Stava in mezzo, e anch'io.",
		"Cattiveria? Non saprei. Stava in mezzo, questo sì.",
	},
	["cls.priest.victory.w33.fallen.033"] = {
		"Se aveva un nome, preferisco non sentirlo.",
		"Come si chiamava? No, grazie. Così pesa meno.",
	},
	["cls.priest.victory.w33.fallen.034"] = {
		"E su di me, che cosa avrebbe detto? Qualcosa di più breve, credo.",
		"A parti invertite, ci avrebbe pensato su? Ne dubito.",
	},
	["cls.priest.victory.w33.fallen.035"] = {
		"Anni di nemici, e saprei descriverne forse dieci.",
		"Ormai sono tanti. Dovrei almeno saperli distinguere.",
	},
	["cls.priest.victory.w33.fallen.036"] = {
		"conta fino a dieci senza perdere d'occhio chi è caduto, e solo allora volta le spalle.",
		"conta fino a dieci, prima di fidarsi.",
	},
	["cls.priest.victory.w33.fallen.037"] = {
		"posa un rame accanto a chi ha perso, ci pensa su e se lo rimette in tasca.",
		"lascia un rame vicino ai resti, poi torna a prenderlo.",
		"guarda il rame, guarda il caduto, si tiene il rame.",
	},
	["cls.priest.victory.w33.fallen.038"] = {
		"gira intorno al caduto invece di scavalcarlo, anche se sono passi in più.",
		"fa il giro largo intorno a quel che resta.",
		"si guarda bene dallo scavalcare il caduto.",
	},
	["cls.priest.victory.w33.fallen.039"] = {
		"stende un pezzetto di stoffa su quel che resta. Copre ben poco.",
		"copre quello che si può coprire con uno straccio.",
	},
	["cls.priest.victory.w33.fallen.040"] = {
		"si inchina al caduto, un po' più di quanto lo scontro meritasse.",
		"fa un cenno a chi ha perso, come tra pari.",
		"saluta il caduto con due dita.",
	},
	["cls.priest.victory.w33.fallen.041"] = {
		"compie un giro intorno al caduto, in silenzio, e si ferma dove aveva cominciato.",
		"gira una volta, lentamente, intorno ai resti.",
	},
	["cls.priest.victory.w33.fallen.042"] = {
		"conta sulle dita le cose buone da dire sul caduto, e si ferma a due.",
		"cerca qualcosa di gentile da dire. Ci vuole un po'.",
	},
	["cls.priest.victory.w33.fallen.043"] = {
		"piega la testa, come se l'altra parte avesse qualcosa da aggiungere.",
		"aspetta una risposta, non la riceve e annuisce lo stesso.",
		"lascia il tempo per una replica.",
	},
	["cls.priest.victory.w33.fallen.044"] = {
		"mette un sassolino sopra un altro dove lo scontro è finito, e aspetta di vedere se reggono.",
		"lascia lì un sassolino, col lato piatto in su.",
	},
	["cls.priest.victory.w33.fallen.045"] = {
		"tocca il caduto con la punta dello stivale, poi gli chiede scusa.",
		"dà un colpetto ai resti, e si scusa del colpetto.",
	},
	["cls.priest.victory.w33.fallen.046"] = {
		"alza una mano per chiedere silenzio, anche se nessuno discute più.",
		"si porta un dito alle labbra, come dopo aver confidato un segreto.",
		"fa segno alla lite di tacere.",
	},
	["cls.priest.victory.w33.fallen.047"] = {
		"guarda il caduto come si guarda una lettera arrivata troppo tardi.",
		"guarda a lungo, come davanti a una porta chiusa.",
	},
	["cls.priest.victory.w33.fallen.048"] = {
		"striscia il tallone a terra, tra sé e chi è caduto: la lite resta da quella parte.",
		"segna una riga corta col tallone. Finisce lì.",
	},
	["cls.priest.victory.w33.fallen.049"] = {
		"spezza in due una crosta di pane, ne lascia metà accanto al caduto e intasca il resto.",
		"lascia lì mezza crosta di pane, come usa qualche viandante.",
	},
	["cls.priest.victory.w33.fallen.050"] = {
		"si sistema i polsini prima dell'ultima parola, come chi va in visita.",
		"si ricompone, come davanti a un ospite.",
	},
	["cls.priest.victory.w33.fallen.051"] = {
		"La Luce arriva fino a lì? Arriva fino a me, quindi non è schizzinosa.",
		"La Luce l'avrebbe accolta, una cosa così? Potevo chiedermelo prima.",
	},
	["cls.priest.victory.w33.fallen.052"] = {
		"Eccola, la quiete che era promessa anche a me. La mia l'hanno interrotta.",
		"A quanto pare resterà giù. Certe fortune.",
		"Nessuno verrà a svegliarla, quella cosa. Quasi dico: bene.",
	},
	["cls.priest.victory.w33.fallen.053"] = {
		"Elune piange per tutte e due le parti di uno scontro? Deve restarle ben poco tempo.",
		"Elune, credo, non prende parte. Io sì.",
	},
	["cls.priest.victory.w33.fallen.054"] = {
		"Magari qualche loa ci teneva. Meglio essere cortesi, non si sa mai.",
		"Era il cocco di qualche loa? Buone maniere, allora.",
		"Senza offesa per nessun loa. Davvero.",
	},
	["cls.priest.victory.w33.lastword.001"] = {
		"Avevo pronto un discorso. Potevi aspettare.",
		"C'era tutto un discorso. Pazienza.",
		"Salto subito alla fine: addio.",
	},
	["cls.priest.victory.w33.lastword.002"] = {
		"Nessuno mi ha detto come ti chiami, così un nome te lo presto io. Tienilo.",
		"Ti chiamerò Guaio. Sempre meglio di niente.",
		"Un nome te lo do io: Testadura.",
	},
	["cls.priest.victory.w33.lastword.003"] = {
		"Scusa non te lo dico: si sentirebbe che non è vero.",
		"Niente scuse. Solo buona creanza: addio.",
	},
	["cls.priest.victory.w33.lastword.004"] = {
		"Mi dispiace. Non cambia niente, prendilo per quel che vale.",
		"Mi dispiace sul serio, per quel che conta.",
		"Adesso viene la parte in cui mi dispiace.",
	},
	["cls.priest.victory.w33.lastword.005"] = {
		"Non sentiva ragioni. Da scrivere sulla pietra, se mai ci sarà una pietra.",
		"Epitaffio breve: non ascoltava.",
		"Qui è finita una gran cocciutaggine.",
	},
	["cls.priest.victory.w33.lastword.006"] = {
		"Te la cavavi bene, finale a parte.",
		"Bello scontro. Non lo dirò due volte.",
	},
	["cls.priest.victory.w33.lastword.007"] = {
		"Quel che c'era fra te e me finisce qui. La mia metà la lascio andare.",
		"Nessun rancore: non saprei dove tenerlo.",
	},
	["cls.priest.victory.w33.lastword.008"] = {
		"Compatirti, no. Dopo uno scontro così sarebbe scortese.",
		"Da me niente lacrime. Tu non ne avresti sprecate.",
	},
	["cls.priest.victory.w33.lastword.009"] = {
		"Di chi è caduto non si parla male. Quindi: silenzio.",
		"Adesso dico qualcosa di bello su di te. Dammi un momento.",
		"A tuo favore: la puntualità.",
	},
	["cls.priest.victory.w33.lastword.010"] = {
		"Se me lo chiedono, dirò che hai fatto un gran baccano.",
		"La racconterò a tuo vantaggio. Un pochino.",
	},
	["cls.priest.victory.w33.lastword.011"] = {
		"Ne valeva la pena? No, non alzarti.",
		"E allora, di che si trattava? Niente? Tienitelo.",
	},
	["cls.priest.victory.w33.lastword.012"] = {
		"Obiezioni? Nessuna. Allora è deciso.",
		"Niente da aggiungere? Allora la questione è chiusa.",
		"Chi tace acconsente.",
	},
	["cls.priest.victory.w33.lastword.013"] = {
		"Portati via la mia rabbia: a me non serve più.",
		"La rabbia era mia. Te la regalo.",
	},
	["cls.priest.victory.w33.lastword.014"] = {
		"Chi cura sul campo dice che al nemico caduto si devono tre parole. Eccole: può bastare così.",
		"Tre parole, come vuole l'usanza: basta, basta, basta.",
	},
	["cls.priest.victory.w33.lastword.015"] = {
		"Non ti odio. Ho controllato.",
		"Odiarti? Ti conoscevo appena.",
		"Tutto questo, io e te, potevamo saltarlo.",
	},
	["cls.priest.victory.w33.lastword.016"] = {
		"Potevi avere un duello, la folla, i corni. Ti è toccata una predica.",
		"Meritavi le trombe. Sono arrivate le preghiere.",
		"Trombe niente. Posso fischiettare.",
	},
	["cls.priest.victory.w33.lastword.017"] = {
		"Se c'è un'altra parte, prova a cominciare con un saluto.",
		"Dovunque tu vada, prima bussa.",
		"La prossima volta saluta: si fa prima.",
	},
	["cls.priest.victory.w33.lastword.018"] = {
		"Se avevi debiti, li dichiaro estinti.",
		"Pari e patta. Puoi andare.",
	},
	["cls.priest.victory.w33.lastword.019"] = {
		"Quel che c'era di crudele si fermi qui. Il resto vada libero.",
		"Che il peggio di te finisca qui.",
	},
	["cls.priest.victory.w33.lastword.020"] = {
		"Abbasso la voce: di chiasso ne hai già avuto la tua parte.",
		"Sottovoce, ormai. Il fracasso è finito.",
	},
	["cls.priest.victory.w33.lastword.021"] = {
		"Epitaffio, in breve: faceva sul serio.",
		"Qualunque cosa facesse, la faceva con impegno. Un rigo, da qualche parte, lo merita.",
	},
	["cls.priest.victory.w33.lastword.022"] = {
		"In certi villaggi, si racconta, per il nemico caduto si rovescia una tazza. Io ho solo un pensiero da rigirare.",
		"Niente tazza da rovesciare, come usano alcuni. Un pensiero, allora.",
	},
	["cls.priest.victory.w33.lastword.023"] = {
		"C'è chi crede che un nemico perdonato subito non possa seguirti. Sto perdonando più in fretta che posso.",
		"Perdona in fretta, dice il proverbio, o ti viene dietro. E va bene: perdono.",
	},
	["cls.priest.victory.w33.lastword.024"] = {
		"Se proprio deve tornare, che sia qualcosa di lento e lontano.",
		"La prossima volta prova a fare il cespuglio.",
		"Torna come muschio. Il muschio è pacifico.",
	},
	["cls.priest.victory.w33.lastword.025"] = {
		"Dopo tutti questi anni cerco ancora qualcosa da dire a chi cade. Le parole si accorciano sempre più.",
		"Anni di questo mestiere, e mi fermo ancora per ognuno.",
	},
	["cls.priest.victory.w33.lastword.026"] = {
		"Per ogni nemico tengo da parte una parola buona. Stavolta è perseveranza.",
		"Una parola buona: impegno.",
		"Una parola buona. Datemi tempo.",
	},
	["cls.priest.victory.w33.lastword.027"] = {
		"comincia una preghiera, guarda che cosa ha davanti e ne sceglie un'altra.",
		"a metà cambia preghiera, aggrottando appena la fronte.",
	},
	["cls.priest.victory.w33.lastword.028"] = {
		"si allontana, si ferma, torna indietro, aggiunge una parola e se ne va davvero.",
		"torna indietro per un'ultima parola.",
	},
	["cls.priest.victory.w33.lastword.029"] = {
		"si accovaccia, per dire le sue poche parole da vicino e non dall'alto.",
		"si abbassa, prima di dirlo.",
	},
	["cls.priest.victory.w33.lastword.030"] = {
		"agita un dito verso chi ha dato tanta noia, poi guarda il dito come se fosse maleducato.",
		"ha due parole dure per chi ha perso, poi una più morbida.",
	},
	["cls.priest.victory.w33.lastword.031"] = {
		"traccia una parola a terra, e non dice quale.",
		"scrive una parola con la punta di un dito, poi la cancella.",
	},
	["cls.priest.victory.w33.lastword.032"] = {
		"comincia una frase solenne, ne perde la fine e si fa bastare l'inizio.",
		"apre la bocca per un epitaffio e si accontenta di un'alzata di spalle.",
		"fa un colpetto di tosse. L'epitaffio era quello.",
	},
	["cls.priest.victory.w33.lastword.033"] = {
		"Luce, questa faccenda guardala tu. Dopo uno scontro sei più giusta di me.",
		"Luce, a questo punto pensaci tu.",
		"Luce, usa una bilancia migliore della mia.",
	},
	["cls.priest.victory.w33.lastword.034"] = {
		"Luce, fa' che resti giù. Come va a finire altrimenti, te lo racconto io.",
		"Resta giù. Rialzarsi è sopravvalutato: ho provato.",
	},
	["cls.priest.victory.w33.lastword.035"] = {
		"chiede alla Luce pazienza per il caduto e poi, più piano, anche per sé.",
		"affida il caso del caduto alla Luce, in breve.",
	},
	["cls.priest.victory.w33.lastword.036"] = {
		"Ho messo una buona parola per te con la Luce. Non farmi sfigurare.",
		"Alla Luce ho parlato di te. Con garbo.",
	},
	["cls.priest.victory.w33.lastword.037"] = {
		"Elune, trova a chi è caduto un posto più dolce della mia strada.",
		"Elune, adesso tocca a te. Con dolcezza.",
		"Con più garbo di me, Elune.",
	},
	["cls.priest.victory.w33.lastword.038"] = {
		"dice il nome di Elune sul caduto, piano, come si accosta una porta.",
		"sussurra qualcosa a Elune, e indica il caduto col mento.",
	},
	["cls.priest.victory.w33.lastword.039"] = {
		"Elune ha visto com'è finita. Avrei voluto mostrarle qualcosa di meglio.",
		"Elune, di questo non mi vanto.",
	},
	["cls.priest.victory.w33.lastword.040"] = {
		"Se ha lasciato una preghiera a metà, Elune, prendi una delle mie al suo posto.",
		"Una delle mie preghiere è sua, Elune. Ne ho d'avanzo.",
	},
	["cls.priest.victory.w33.lastword.041"] = {
		"Va' piano, adesso. Elune ascolta.",
		"I reclami portali a Elune: ha più pazienza di me.",
		"Elune ascolta anche chi perde.",
	},
	["cls.priest.victory.w33.lastword.042"] = {
		"Loa, c'è qualcuno in arrivo. Siate cortesi.",
		"Loa, vi arrivano ospiti. Io sposterei le cose fragili.",
		"Loa, occhio alle dita. Forse morde.",
	},
	["cls.priest.victory.w33.lastword.043"] = {
		"I loa vorranno sapere com'era. Dirò: una gran testa di legno. A loro piace.",
		"Ai loa che cosa racconto? Che ci ha provato.",
	},
	["cls.priest.victory.w33.lastword.044"] = {
		"borbotta ai loa da che parte è andato il caduto, e indica pure, per comodità.",
		"annuncia ai loa, in due parole, chi sta arrivando.",
	},
	["cls.priest.victory.w33.lastword.045"] = {
		"Parlane coi loa. C'è la fila, e ci sono anch'io.",
		"Lamentati coi loa. Lo fanno tutti.",
	},
	["cls.priest.victory.w33.lastword.046"] = {
		"Ai loa piace saperle da chi le ha fatte, le cose. Quindi: c'ero, ho dato una mano, è finita.",
		"Meglio che i loa lo sappiano da me. È finita.",
	},
	["cls.priest.victory.w33.quiet.001"] = {
		"tasta le borse alla cintura una per una, e a ciascuna concede un piccolo cenno.",
		"controlla tutte le tasche, e la prima due volte.",
		"conta le tasche: sono ancora tutte tasche.",
	},
	["cls.priest.victory.w33.quiet.002"] = {
		"dice qualcosa a voce troppo alta, si interrompe, e lo ripete in un tono da persone normali.",
		"si schiarisce la gola e prova una voce più bassa.",
		"tossisce, e ricomincia più piano.",
	},
	["cls.priest.victory.w33.quiet.003"] = {
		"piega la testa di lato e aspetta ancora un rumore. Non arriva.",
		"resta in ascolto di un fragore che è già finito.",
		"ascolta. Niente. Annuisce.",
	},
	["cls.priest.victory.w33.quiet.004"] = {
		"ripercorre con gli occhi la strada fatta dai propri piedi, da là a qui, e alza un sopracciglio.",
		"si volta a guardare il punto di partenza: è più lontano di quanto sembrasse.",
	},
	["cls.priest.victory.w33.quiet.005"] = {
		"continua a muovere le labbra anche dopo che le parole sono finite, poi chiude la bocca.",
		"sillaba senza voce la coda di una preghiera finita.",
	},
	["cls.priest.victory.w33.quiet.006"] = {
		"gira piano su di sé, come chi controlla una stanza prima di uscire.",
		"guarda a sinistra, alle spalle, a destra, e solo dopo si guarda addosso.",
	},
	["cls.priest.victory.w33.quiet.007"] = {
		"fa una risata sola, cortissima, e pare {g:stupito|stupita} di sentirla.",
		"si lascia scappare mezza risata, e la chiude lì.",
	},
	["cls.priest.victory.w33.quiet.008"] = {
		"rovescia una tasca: briciole, lanugine, un sassolino. Il sassolino lo tiene.",
		"svuota un risvolto della manica. Ne esce terra per un vasetto.",
		"trova una briciola, e la mangia.",
	},
	["cls.priest.victory.w33.quiet.009"] = {
		"canticchia una nota stonata, si ferma, e la riprova più bassa.",
		"accenna due battute di un motivo qualsiasi, giusto per sentire se la voce ci arriva.",
		"fischietta due note, sbagliate entrambe.",
	},
	["cls.priest.victory.w33.quiet.010"] = {
		"fa tre passi, si ferma, dà una pacca alla bisaccia e riparte.",
		"si avvia, si blocca, controlla di avere tutto, si riavvia.",
		"fa per andare, poi si volta a controllare.",
	},
	["cls.priest.victory.w33.quiet.011"] = {
		"ripete sottovoce il proprio nome, come chi prova una chiave nella serratura.",
		"prova a dire il proprio nome. Calza.",
	},
	["cls.priest.victory.w33.quiet.012"] = {
		"sta per dire qualcosa di solenne, e invece si gratta il mento.",
		"alza un dito per fare un'osservazione. L'osservazione se n'è andata.",
		"comincia una frase e la lascia andare.",
	},
	["cls.priest.victory.w33.quiet.013"] = {
		"si china sulla bisaccia aperta e raddrizza tutto ciò che si è rovesciato.",
		"rimette ordine nella bisaccia, cominciando dalle cose piccole.",
	},
	["cls.priest.victory.w33.quiet.014"] = {
		"fissa un punto a lungo, poi ne ritorna sbattendo le palpebre.",
		"guarda il vuoto finché non è il vuoto ad abbassare gli occhi.",
	},
	["cls.priest.victory.w33.quiet.015"] = {
		"si gratta finalmente il naso, con l'aria di chi ci pensava dal primo colpo.",
		"si occupa, alla buon'ora, di un prurito in mezzo alle scapole.",
		"si gratta un gomito con vera devozione.",
	},
	["cls.priest.victory.w33.quiet.016"] = {
		"abbassa le due maniche fino ai polsi con un solo gesto, come un sipario.",
		"si aggiusta i polsini, il sinistro, poi il destro, e la faccenda è chiusa.",
	},
	["cls.priest.victory.w33.quiet.017"] = {
		"annusa la propria manica e si pente della curiosità.",
		"cerca da dove viene quell'odore di bruciato, cominciando dal proprio orlo.",
	},
	["cls.priest.victory.w33.quiet.018"] = {
		"si piega in avanti, le mani sulle ginocchia, e per un po' si contempla gli stivali.",
		"rimane {g:piegato|piegata} in due per un pezzo, e torna su con tutto il comodo.",
	},
	["cls.priest.victory.w33.quiet.019"] = {
		"sposta il peso da un piede all'altro, come per decidere di quale fidarsi.",
		"prova una gamba, poi l'altra, e infine le sceglie tutte e due.",
		"dondola sui talloni, avanti e indietro.",
	},
	["cls.priest.victory.w33.quiet.020"] = {
		"si sorprende ad avere ancora la faccia feroce, e la mette via.",
		"abbandona il cipiglio, un sopracciglio per volta.",
		"prova una faccia più mite.",
	},
	["cls.priest.victory.w33.quiet.021"] = {
		"incrocia le braccia, si trova un'aria troppo severa, e le scioglie.",
		"prova una posa comoda. C'è da lavorarci.",
	},
	["cls.priest.victory.w33.quiet.022"] = {
		"gira attorno a un punto con riguardo, come si fa dove hanno appena lavato.",
		"sceglie il giro più lungo, e posa i piedi senza far rumore.",
	},
	["cls.priest.victory.w33.quiet.023"] = {
		"Tornano per primi i rumori piccoli. Una fibbia. Uno stivale. Io.",
		"Ah, ecco il fruscio delle mie maniche. In quel baccano l'avevo perso.",
	},
	["cls.priest.victory.w33.quiet.024"] = {
		"Prima di tutto questo avevo un pensiero a metà. Dove l'ho appoggiato?",
		"Che cosa stavo facendo, prima? Qualcosa di noioso. Lo rivorrei.",
		"Dov'ero {g:rimasto|rimasta}? No, sul serio, dove?",
	},
	["cls.priest.victory.w33.quiet.025"] = {
		"Questo silenzio è più grande di quello di prima. O sono io che ci sto dentro in un altro modo.",
		"C'era tutto questo silenzio anche prima? Non ci facevo più caso.",
	},
	["cls.priest.victory.w33.quiet.026"] = {
		"Non ho fatto che guardare un bottone lento. Fra tante cose, proprio quello.",
		"Dello scontro ricordo poco. Le pieghe della manica sinistra, invece, saprei disegnarle.",
	},
	["cls.priest.victory.w33.quiet.027"] = {
		"Quant'è durato? Una strofa, o una cena intera?",
		"Mi è sembrato lungo. Sembrano tutti lunghi, poi stanno in una frase.",
	},
	["cls.priest.victory.w33.quiet.028"] = {
		"Nella bisaccia tintinna qualcosa che prima non tintinnava. Preferirei non aprirla.",
		"Quello era il rumore di una cosa che diventa due. Nella mia borsa, si capisce.",
		"Un tintinnio nuovo, nella borsa. Splendido.",
	},
	["cls.priest.victory.w33.quiet.029"] = {
		"Questo stivale cigola. Ha sempre cigolato?",
		"Uno stivale che cigola. Chissà come mi muovevo in silenzio.",
		"Cigola. Sì, grazie, ho sentito.",
	},
	["cls.priest.victory.w33.quiet.030"] = {
		"I colori rientrano dai bordi. Non li avevo visti uscire.",
		"Riesco di nuovo a vedere di lato. Per un po' è esistito soltanto il davanti.",
	},
	["cls.priest.victory.w33.quiet.031"] = {
		"Ero laggiù, all'inizio? Di tutto quel camminare non ricordo un passo.",
		"I piedi mi hanno {g:spostato|spostata} senza chiedere il permesso.",
	},
	["cls.priest.victory.w33.quiet.032"] = {
		"Nessuno spiega mai che faccia bisogna fare, dopo.",
		"Che espressione avrò addosso? Nel dubbio, la cambio.",
		"Posso smettere di fare il muso. Piano piano.",
	},
	["cls.priest.victory.w33.quiet.033"] = {
		"Stavo contando qualcosa. Sono {g:arrivato|arrivata} a quattordici. Quattordici cosa?",
		"Ho tenuto un conto preciso, e non ho idea di che cosa.",
	},
	["cls.priest.victory.w33.quiet.034"] = {
		"Lascialo stare, il silenzio. Non c'è niente da riempire.",
		"Per un minuto niente parole. Ne ho già usate parecchie.",
		"Che resti tutto zitto. Parlando lo rovinerei.",
	},
	["cls.priest.victory.w33.quiet.035"] = {
		"Ho voglia di mettere in ordine qualcosa. Qualunque cosa. Uno scaffale sarebbe l'ideale.",
		"Mi è venuta voglia di piegare panni. Allora è proprio finita.",
	},
	["cls.priest.victory.w33.quiet.036"] = {
		"Ma perché sto gridando? Ecco, questa è la mia voce solita.",
		"Ho parlato troppo forte? Mi sa di sì. Per un po' bisbiglio.",
	},
	["cls.priest.victory.w33.quiet.037"] = {
		"Tutto qui? Tutto qui.",
		"Finito? Finito. Lo vorrei per iscritto.",
	},
	["cls.priest.victory.w33.quiet.038"] = {
		"Per un minuto niente frasi brillanti da parte di nessuno. Me {g:compreso|compresa}.",
		"Un minuto senza commenti, per cortesia.",
	},
	["cls.priest.victory.w33.quiet.039"] = {
		"Ascolta. Niente. Che gran bel niente.",
		"Si sente qualcosa? No. Appunto.",
	},
	["cls.priest.victory.w33.quiet.040"] = {
		"Come fa una manica a rovesciarsi? Con me dentro, poi?",
		"Questa fibbia stava dall'altra parte. Potrei giurarlo.",
	},
	["cls.priest.victory.w33.quiet.041"] = {
		"Le domande a dopo. E niente che abbia dei numeri.",
		"So rispondere sì o no. Per le frasi intere, più tardi.",
	},
	["cls.priest.victory.w33.quiet.042"] = {
		"Chi mi ha spostato la bisaccia? Ah. Ce l'ho addosso.",
		"Qui c'era un bottone. Ci tenevo, a quel bottone.",
	},
	["cls.priest.victory.w33.quiet.043"] = {
		"C'è odore di strinato. Spero di non essere io.",
		"Questa è stoffa bruciata. Speriamo non sia la mia.",
	},
	["cls.priest.victory.w33.quiet.044"] = {
		"Lasciatemi guardare qualcosa di noioso, per un po'.",
		"Mi ci vorrebbe un muro da fissare. Uno qualsiasi.",
	},
	["cls.priest.victory.w33.quiet.045"] = {
		"Mi {g:sono morso|sono morsa} la lingua. Per una volta, non è un modo di dire.",
		"Ahi. Il mio gomito. L'unica cosa che non avevo vista arrivare.",
	},
	["cls.priest.victory.w33.quiet.046"] = {
		"Sottovoce, per favore. Di chiasso ce n'è stato a sufficienza.",
		"Voci basse, per un po'. A cominciare dalla mia.",
	},
	["cls.priest.victory.w33.twohands.001"] = {
		"Anche chi ha un giardino pota, mi dico. Solo che a lui la siepe non risponde per le rime.",
		"Chiamiamola potatura. La siepe avrebbe da ridire.",
	},
	["cls.priest.victory.w33.twohands.002"] = {
		"La gentilezza è il mestiere. Del carattere non ho mai parlato.",
		"Ho una voce tanto dolce. La gente si ferma lì.",
	},
	["cls.priest.victory.w33.twohands.003"] = {
		"Una porta fa entrare la gente e tiene fuori il resto, e nessuno la accusa di doppiezza.",
		"Aprire, chiudere. Una porta fa tutt'e due le cose e non ci pensa su.",
	},
	["cls.priest.victory.w33.twohands.004"] = {
		"Quelli che ho assistito mi lascerebbero ancora avvicinare, se avessero visto?",
		"Chi dovrò consolare più avanti, è meglio che questa scena non l'abbia vista.",
	},
	["cls.priest.victory.w33.twohands.005"] = {
		"Dopo questo, vorrei fare una cosa innocua. Piegare un panno. Raddrizzare una sedia.",
		"Datemi qualcosa da piegare. Qualsiasi cosa.",
	},
	["cls.priest.victory.w33.twohands.006"] = {
		"si rimette la faccia gentile un pezzo per volta: prima la fronte, poi la bocca, gli occhi per ultimi.",
		"infila le braccia nelle maniche, e chi potrebbe mai averne paura?",
	},
	["cls.priest.victory.w33.twohands.007"] = {
		"Mi preoccupa il silenzio che mi si fa dentro. È lo stesso che porto al capezzale di chi sta male.",
		"Che calma, per tutto il tempo. Da dove mi viene, una calma così?",
	},
	["cls.priest.victory.w33.twohands.008"] = {
		"La gentilezza va difesa, dico. Comodo, che a difenderla e a giudicare sia sempre io.",
		"Difendo ciò che amo. Bella frase, utile. Dovrei badare a quante volte la uso.",
	},
	["cls.priest.victory.w33.twohands.009"] = {
		"Il sale conserva e il sale brucia. A nessuno viene in mente di farlo scegliere.",
		"Nel mio impasto ci dev'essere parecchio sale.",
	},
	["cls.priest.victory.w33.twohands.010"] = {
		"Conforto su una pagina, rovina su quella dopo, e non perdo mai il segno. Ma chi l'ha rilegato, questo libro?",
		"Stesso libro, due capitoli. E leggo pure bene.",
	},
	["cls.priest.victory.w33.twohands.011"] = {
		"Ho pazienza, sì. Non vuol dire che non mordo.",
		"Ci metto molto ad arrabbiarmi. Ma ci arrivo.",
		"Lo chiedo per favore. Una volta.",
	},
	["cls.priest.victory.w33.twohands.012"] = {
		"si schiarisce la gola e prova piano la voce buona, quella che consola, come per vedere se c'è.",
		"prova un sorriso benevolo, lo tiene un momento, e lo rimette via: funziona.",
	},
	["cls.priest.victory.w33.twohands.013"] = {
		"Dico che ogni vita è preziosa, e ci credo. Ci credevo anche poco fa, dall'inizio alla fine.",
		"Ogni vita ha un valore, dico sempre. Per un po' lo dirò a voce più bassa.",
	},
	["cls.priest.victory.w33.twohands.014"] = {
		"Questo è un talento o un avvertimento? Lo chiederei, se fossi {g:certo|certa} di voler sapere.",
		"Lo chiamerebbero un dono. Di che genere?",
	},
	["cls.priest.victory.w33.twohands.015"] = {
		"Due mestieri, un grembiule solo. Vorrei sapere quale dei due ha sparso la voce sul mio conto.",
		"Ho due mestieri, e mi chiedono sempre di uno. Lascio che scelgano loro.",
	},
	["cls.priest.victory.w33.twohands.016"] = {
		"Un tempo, dopo, tremavo. Quello che è venuto al posto del tremito non so se mi piace.",
		"Mi costa meno di una volta. Vorrei sapere chi paga la differenza.",
	},
	["cls.priest.victory.w33.twohands.017"] = {
		"I vivi si aspettano chi guarisce oppure un orrore. Io gli risparmio la fatica di indovinare.",
		"Morte, devozione e pericolo. Dovrei farmelo ricamare.",
	},
	["cls.priest.victory.w33.twohands.018"] = {
		"Faccio anche matrimoni.",
		"E adesso si torna a essere adorabili.",
		"Guardate: un attimo, e torno una persona a modo.",
	},
	["cls.priest.victory.w33.twohands.019"] = {
		"Che animo tenero, dice la gente. Anche il pane, sotto la crosta.",
		"A chi è di pasta molle serve una crosta dura. La mia è venuta fin troppo croccante.",
	},
	["cls.priest.victory.w33.twohands.020"] = {
		"Ripeto che mi difendo e basta. Ha le braccia lunghe, la mia difesa.",
		"La chiamo difesa. Ai guai, però, è andata incontro a piedi.",
	},
	["cls.priest.victory.w33.twohands.021"] = {
		"si toglie dal viso l'aria severa, e non ha fretta di sceglierne un'altra.",
		"si strofina col pollice la piega dura della bocca, finché non si ammorbidisce.",
	},
	["cls.priest.victory.w33.twohands.022"] = {
		"Della mia rabbia mi spaventano le buone maniere.",
		"Ce l'ho anch'io, il caratteraccio. Lo tengo piegato, insieme alla biancheria buona.",
	},
	["cls.priest.victory.w33.twohands.023"] = {
		"Portatemi qualcosa di rotto. Dell'altra faccenda ne ho abbastanza.",
		"Adesso vorrei aggiustare qualcosa. Qualunque cosa. Un secchio.",
	},
	["cls.priest.victory.w33.twohands.024"] = {
		"Chiedo forza, e non dico mai per farne cosa. Chi ascolta, ormai, l'avrà capito.",
		"Le parole non chiedono mai a che mi servono. Una volta, almeno, vorrei che lo facessero.",
	},
	["cls.priest.victory.w33.twohands.025"] = {
		"sospira come chi è stato interrotto nel mezzo di una gentilezza, e cerca dove l'aveva lasciata.",
		"sfodera uno sguardo innocente. Di quelli fatti bene.",
	},
	["cls.priest.victory.w33.twohands.026"] = {
		"Al mondo rimedierò. Due buone azioni, piccole, e senza testimoni.",
		"Adesso devo una gentilezza a qualcuno. Al primo che passa.",
	},
	["cls.priest.victory.w33.twohands.027"] = {
		"Dicevamo? Ah, sì. Pace a tutti.",
		"E con questo la predica è finita.",
		"Domande sulla lettura?",
	},
	["cls.priest.victory.w33.twohands.028"] = {
		"Questa era l'altra metà del lavoro.",
		"Sgradevole, ma andava fatto. Passiamo oltre.",
		"Preferisco le visite ai malati.",
	},
	["cls.priest.victory.w33.twohands.029"] = {
		"allenta la mascella e disfa un pugno.",
		"sbatte le palpebre due volte, e torna al suo mestiere di curare.",
		"mette via la voce dura.",
	},
	["cls.priest.victory.w33.twohands.030"] = {
		"Sono {g:nato|nata} per curare. Eppure.",
		"Mi riesce bene anche questo. Ahimè.",
	},
	["cls.priest.victory.w33.winner.001"] = {
		"Mi sto scoprendo un sorriso in faccia, e nessuno ha raccontato barzellette.",
		"Questo è un ghigno. Via, si rimette a posto.",
	},
	["cls.priest.victory.w33.winner.002"] = {
		"Si metta agli atti: un portento. Per poco. Verso la fine.",
		"Un momento magnifico l'ho avuto anch'io. Spero si sia visto.",
		"Magistrale. A tratti.",
	},
	["cls.priest.victory.w33.winner.003"] = {
		"comincia un gesto di trionfo e a metà strada lo trasforma in una grattatina al collo.",
		"alza il pugno della vittoria, ma solo fino alla cintura.",
	},
	["cls.priest.victory.w33.winner.004"] = {
		"Parlare prima. Allargare i piedi. Il panico, dopo.",
		"Tre cose da correggere: meno fretta, più spazio, e zitta la lingua mentre lavoro.",
	},
	["cls.priest.victory.w33.winner.005"] = {
		"Tutto secondo i piani. Il piano era farsi venire un'idea.",
		"Se qualcuno chiede, era tutto voluto.",
		"L'ho fatto apposta. In buona parte.",
	},
	["cls.priest.victory.w33.winner.006"] = {
		"Continuo a cercare il rimorso, come la lingua quando va a cercare un dente che manca.",
		"Non dovrei starci un po' peggio?",
	},
	["cls.priest.victory.w33.winner.007"] = {
		"ripercorre lo scontro a ritroso, muovendo le labbra, e si ferma due volte allo stesso punto.",
		"fa tre passi, si gira, e guarda male il posto dove conveniva mettersi.",
	},
	["cls.priest.victory.w33.winner.008"] = {
		"Metà era fortuna. Mi piacerebbe sapere quale metà.",
		"La fortuna ha fatto la sua parte. Spero solo che non tenga i conti.",
		"Se succede due volte, la chiamerò bravura.",
	},
	["cls.priest.victory.w33.winner.009"] = {
		"L'orgoglio è arrivato per primo. La vergogna va più piano, ma conosce l'indirizzo.",
		"Ecco l'orgoglio. Quell'altra arriverà con calma.",
	},
	["cls.priest.victory.w33.winner.010"] = {
		"Non ho una gran forza. È che ad andarmene sono {g:negato|negata}.",
		"Chiamatela testardaggine. A quel nome risponde.",
	},
	["cls.priest.victory.w33.winner.011"] = {
		"alza il mento, ci ripensa, e lo riabbassa di una tacca.",
		"per un momento si fa più {g:alto|alta} del solito, poi restituisce il dito in più.",
	},
	["cls.priest.victory.w33.winner.012"] = {
		"Come la racconterò, questa? Con onestà, spero. Dall'altra parte nessuno può più smentirmi.",
		"È rimasta una versione sola, la mia. Andiamoci piano.",
	},
	["cls.priest.victory.w33.winner.013"] = {
		"La modestia mi vieta di dire com'è andata. A meraviglia.",
		"Non sta a me vantarmi. Se però qualcuno volesse farlo al posto mio.",
	},
	["cls.priest.victory.w33.winner.014"] = {
		"Avevo in programma di morire di paura. Non c'è stato il tempo.",
		"La paura ha avuto ragione due volte. Dovrei ringraziarla, ma poi si monta la testa.",
	},
	["cls.priest.victory.w33.winner.015"] = {
		"inclina la testa come chi assaggia il brodo, e a quanto pare lo trova un po' salato.",
		"soppesa tutta la faccenda con la mano aperta, e la mano oscilla: così così.",
	},
	["cls.priest.victory.w33.winner.016"] = {
		"Questa è sistemata. Adesso fatemi andare a servire a qualcosa.",
		"Basta vittorie. Ho da fare.",
	},
	["cls.priest.victory.w33.winner.017"] = {
		"L'idea migliore mi è venuta adesso. Si scusa del ritardo.",
		"Ah. Ecco cosa dovevo fare.",
	},
	["cls.priest.victory.w33.winner.018"] = {
		"Fateci pure una canzone. La parte centrale si può saltare.",
		"Quando lo si racconterà, ricordate che svettavo.",
		"Nel racconto nessuno strilla. Intesi?",
	},
	["cls.priest.victory.w33.winner.019"] = {
		"Una parola buona l'avevo tenuta da parte. Non è servita, ed è la cosa che mi fa più piacere.",
		"Mi avanza una parola. Si chiama buona amministrazione.",
	},
	["cls.priest.victory.w33.winner.020"] = {
		"Quanto sarà durato? A me è parso una lite per soldi.",
		"Sembrava non finire più. Capita agli scontri brutti, e alle prediche belle.",
	},
	["cls.priest.victory.w33.winner.021"] = {
		"La veste. Tutti vedono la veste e si rilassano.",
		"Di chi prega non si preoccupa nessuno. Meglio così.",
	},
	["cls.priest.victory.w33.winner.022"] = {
		"si dà una pacca sulla spalla, una sola, e poi guarda con severità la mano colpevole.",
		"accenna un inchino, piccolissimo, rivolto a nessuno in particolare.",
		"agita un dito verso se {g:stesso|stessa}. Non sembra un rimprovero troppo serio.",
	},
	["cls.priest.victory.w33.winner.023"] = {
		"Di questo non vado {g:fiero|fiera}. Del lavoro pulito, sì. Tra le due cose c'è una parete sottile.",
		"Orgoglio, e va bene. Che almeno mi metta in imbarazzo.",
	},
	["cls.priest.victory.w33.winner.024"] = {
		"Niente applausi, per cortesia. Poi non la smetto più.",
		"Grazie, troppo buoni. Sarò insopportabile per un bel pezzo.",
	},
	["cls.priest.victory.w33.winner.025"] = {
		"A chiunque altro che avesse appena fatto lo stesso, che direi? Parole più gentili di queste.",
		"A un'altra persona lo perdonerei, se me lo chiedesse. Io non me lo sono chiesto.",
	},
	["cls.priest.victory.w33.winner.026"] = {
		"Avevo pronto un discorso per il finale. Adesso suona un po' magro.",
		"Era prevista una bella frase di chiusura. Pazienza.",
	},
	["cls.priest.victory.w33.winner.027"] = {
		"apre la bocca per vantarsi, sembra già sentire l'effetto, e la richiude.",
		"canticchia due note allegre e smette, come chi si accorge di farlo in biblioteca.",
	},
	["cls.priest.victory.w33.winner.028"] = {
		"Dirò che non avevo scelta. Una piccola c'era. L'ho scavalcata.",
		"Non avevo scelta, dico. L'ho detto un po' troppo in fretta.",
	},
	["cls.priest.victory.w33.winner.029"] = {
		"La prossima volta, meno svolazzi.",
		"Meno chiacchiere, la prossima. Stavo per perdermi.",
		"Da ricordare: la pausa a effetto era troppo lunga.",
	},
	["cls.priest.victory.w33.winner.030"] = {
		"Chi sta in silenzio sembra innocuo. Un errore che non ho mai corretto a nessuno.",
		"Dal silenzio si mira bene.",
	},
	["cls.priest.victory.w33.winner.031"] = {
		"pare sul punto di mostrarsi {g:contento|contenta}, poi {g:dispiaciuto|dispiaciuta}, e alla fine si riannoda un laccio.",
		"ha in faccia due espressioni insieme, tutte e due fuori misura.",
	},
	["cls.priest.victory.w33.winner.032"] = {
		"Ho vinto. La parola mi sta in testa come il cappello di qualcun altro.",
		"E così ho vinto. C'è qualcosa che si fa, in questi casi?",
	},
	["cls.priest.victory.w33.winner.033"] = {
		"Ha funzionato, ed è il modo peggiore per imparare. Su quel che funziona non studia nessuno.",
		"Ho vinto male. La vittoria lo copre: meglio guardare subito.",
	},
	["cls.priest.victory.w33.winner.034"] = {
		"Accetto metà del merito. La metà più grossa.",
		"A ciascuno il suo merito. Il grosso da questa parte, grazie.",
	},
	["cls.priest.victory.w33.winner.035"] = {
		"Che contentezza. Ecco, l'ho pensato. Non mi è caduto niente in testa.",
		"Un minuto di contentezza mi spetta. Lo prendo intero.",
	},
	["cls.priest.victory.w33.winner.036"] = {
		"Chissà che faccia facevo, per tutto il tempo. Niente di ispirato, temo.",
		"Dovevo avere un aspetto tremendo. Bene così.",
	},
	["cls.priest.victory.w33.winner.037"] = {
		"Niente complimenti. Datemi piuttosto qualcosa da fare.",
		"Gli elogi mi fanno prudere. Teneteli da parte.",
	},
	["cls.priest.victory.w33.winner.038"] = {
		"conta qualcosa in silenzio, si ferma, e ricomincia da capo con meno indulgenza.",
		"traccia nell'aria una riga con un dito, come chi depenna una voce da un elenco.",
	},
	["cls.priest.victory.w33.winner.039"] = {
		"Su questo non canterà nessuno. Ci ho messo troppa prudenza.",
		"Con la prudenza si vince, ma non ci si fa una ballata. E dire che l'avrei fischiettata.",
	},
	["cls.priest.victory.w33.winner.040"] = {
		"Ho tenuto la calma per tutto il tempo. Le urla erano tecnica.",
		"Non era uno strillo. Era punteggiatura.",
		"Nervi di ferro. Un po' storti.",
	},
	["cls.priest.victory.w33.winner.041"] = {
		"Quanta generosità mi viene, adesso che è finita. Potevo pensarci prima.",
		"La mia clemenza arriva sempre alla fine, bella riposata.",
	},
	["cls.priest.victory.w33.winner.042"] = {
		"si toglie dalla manica un granello di gloria. O forse era polvere.",
		"si mette in posa come per un ritratto, e aspetta il pittore un po' più del dovuto.",
	},
	["cls.priest.victory.w33.winner.043"] = {
		"Bene. Che altro c'è?",
		"Qui ho finito. Dove c'è bisogno?",
		"Un guaio in meno. Sotto il prossimo.",
	},
	["cls.priest.victory.w33.winner.044"] = {
		"Senza odio è stato più facile. È meglio, o è parecchio peggio?",
		"Tutto questo senza arrabbiarmi mai. Qualcuno dovrebbe impensierirsi. Io, credo.",
	},
	["cls.priest.victory.w33.winner.045"] = {
		"Diciamo che mi sono {g:messo|messa} in un punto audace. Stupido era libero anche lui.",
		"Posto sbagliato, risultato giusto. Non scordiamoci il primo.",
	},
	["cls.priest.victory.w33.winner.046"] = {
		"se ne sta {g:dritto|dritta} e {g:severo|severa}, come chi deve giudicare una persona sola: se {g:stesso|stessa}.",
		"si guarda a lungo gli stivali, come se toccasse a loro parlare per primi.",
	},
	["cls.priest.victory.w33.winner.047"] = {
		"Dopo tanti anni preparo ancora le scuse. Solo che non so mai a chi presentarle.",
		"Vincere non mi stupisce più da un pezzo. Esserne {g:contento|contenta}, invece, sì.",
	},
	["cls.priest.victory.w33.winner.048"] = {
		"Speravo di essere ormai troppo in là con gli anni. A quanto pare sto solo migliorando.",
		"Dopo tanti anni, miglioro ancora. C'è da allarmarsi.",
	},
	["cls.priest.victory.w33.winner.049"] = {
		"La morte non mi ha impedito di migliorare.",
		"Niente male, per chi è già stato sottoterra.",
	},
	["cls.priest.victory.w33.winner.050"] = {
		"muove appena le labbra: niente male.",
		"annuisce, come chi compra e non vuole ammettere che la merce è buona.",
		"fa spallucce davanti al proprio successo.",
	},
	["cls.priest.victory.w33.winner.051"] = {
		"Sono {g:stato|stata} io? Proprio tutto?",
		"Continuo a guardarmi intorno in cerca di chi è stato.",
		"Ma chi era, poco fa? Dovrebbero presentarci.",
	},
	["cls.priest.victory.w33.winner.052"] = {
		"E se fosse andata al contrario? Avrei imparato moltissimo, e troppo tardi.",
		"Che cosa ha fatto la differenza? Un capello. Vorrei tenermelo, quel capello.",
	},
	["cls.priest.victory.w33.winner.053"] = {
		"La vittoria. Me la facevo più grande.",
		"Mi aspettavo le trombe.",
		"Sarebbe questo, il trionfo? La sedia è compresa?",
	},
	["cls.priest.victory.w33.winner.054"] = {
		"si concede un sorriso piccolo, e lo consuma in fretta.",
		"sorride, si ricorda il contegno, smette.",
	},
	["cls.priest.victory.w33.winner.055"] = {
		"Dentro, nessuna festa. Solo qualcuno che spazza.",
		"Cercavo il trionfo, e al suo posto ho trovato seduto il sollievo.",
	},
	["cls.priest.victory.w33.winner.056"] = {
		"È andata meglio dell'altra volta. E peggio di quanto dirò.",
		"Buono da tenere. Da insegnare, no.",
		"Ho fatto di peggio, e me ne vantavo di più.",
	},
	["cls.priest.victory.w33.winner.057"] = {
		"conta gli errori fino al pollice, e stabilisce che il resto era stile.",
		"fa una smorfia a un dettaglio dello scontro, poi lascia correre.",
	},
	["cls.priest.victory.w33.winner.058"] = {
		"A chi cura nessuno chiede mai delle vittorie. E dire che avrei la risposta pronta.",
		"Chiedetemi com'è andata. Qualcuno. Chiunque.",
	},
	["cls.priest.victory.w33.winner.059"] = {
		"Io mi piego. Del resto, chiedete a quello lì.",
		"Provate a spingere una persona tranquilla. Provate, provate.",
	},
	["cls.priest.victory.w33.winner.060"] = {
		"Chi gioca dice di non lodare mai i dadi ancora caldi. Li loderò sottovoce.",
		"Fortuna. Non diciamolo forte: è vanitosa.",
	},
	["cls.priest.victory.w33.winner.061"] = {
		"Preghiera, pazienza e qualche calcio.",
		"Il mio metodo? Sperare ad alta voce.",
		"Il segreto è la postura.",
	},
	["cls.priest.victory.w33.winner.062"] = {
		"resta un po' in mezzo, come chi deve decidere se festeggiare o no.",
		"cerca con gli occhi la prossima preoccupazione, e pare quasi di buon umore.",
	},
	["cls.priest.victory.w33.winner.063"] = {
		"Adesso: rendermi utile. Poi mandar giù l'orgoglio. In quest'ordine.",
		"E ora le cose di tutti i giorni. Più difficili, e lì non si vince mai.",
	},
	["cls.priest.victory.w33.winner.064"] = {
		"fa un inchino minuscolo all'aria, che lo prende bene.",
		"raddrizza le spalle come per ricevere una medaglia. Non arriva.",
		"si spolvera i palmi, con un certo gusto teatrale.",
	},
	["cls.priest.victory.w33.winner.065"] = {
		"Umiltà. Umiltà. Umiltà. Niente, non attacca.",
		"Tra un minuto torno {g:modesto|modesta}.",
	},
	["cls.priest.victory.w33.winner.066"] = {
		"Oh, che bello. Si può dire? È stato bello.",
		"Ah! No, chiedo scusa. Ah!",
		"Mi è piaciuta una parte. Quella in cui è finita.",
	},
	["cls.priest.victory.w33.winner.067"] = {
		"Le ginocchia erano per andarsene. Sono finite in minoranza.",
		"La paura è venuta con me. Guidare, non guidava lei.",
	},
	["cls.priest.victory.w33.winner.068"] = {
		"Che resti agli atti: ha cominciato l'altra parte.",
		"È stata una provocazione. Scrivetelo in cima.",
	},
	["cls.priest.victory.w33.winner.069"] = {
		"rifà piano l'ultimo gesto, ci trova il difetto, e lo rifà senza.",
		"mormora una parola in tre modi diversi, finché il terzo non convince.",
	},
	["cls.priest.victory.w33.winner.070"] = {
		"Dovrei esercitarmi a perdere con eleganza. Un'altra volta, magari.",
		"Dall'inizio alla fine, nemmeno un momento elegante. Vale lo stesso.",
	},
	["cls.priest.victory.w33.winner.071"] = {
		"tossicchia con modestia.",
		"cerca di avere l'aria di chi lo fa tutti i giorni.",
		"si studia le unghie con grande indifferenza.",
	},
	["cls.priest.victory.w33.winner.072"] = {
		"Ho fatto bene. Per una volta, diciamolo chiaro.",
		"Un lavoro pulito. Posso dirlo?",
		"Complimenti a me. Tanto non sente nessuno.",
	},
	["cls.priest.victory.w33.winner.073"] = {
		"Goffo. Efficace. Goffo.",
		"L'inciampo non l'ha visto nessuno, spero.",
		"Mi do la sufficienza. Stiracchiata.",
	},
	["cls.priest.victory.w33.winner.074"] = {
		"si prova addosso la vittoria, e la trova un po' larga di spalle.",
		"pare avere un moto d'orgoglio. Poi pare ripensarci.",
		"guarda che cosa ha vinto, e pare non sapere dove metterlo.",
	},
]==])
