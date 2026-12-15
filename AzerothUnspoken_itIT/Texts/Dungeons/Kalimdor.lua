-- Italian texts of the regional pack kalimdor_dungeons (content wave W03). The rules are in AzerothUnspoken_Kalimdor/Dungeons.lua.
local AU = AzerothUnspoken

AU:RegisterRegionalTexts("kalimdor", "itIT", "kalimdor_dungeons", [==[
	["bfd.battle.01"] = {
		"Fuori dall'acqua nera, allora. Fatti vedere.",
		"Pietra viscida e qualcosa di arrabbiato. Niente di nuovo.",
	},
	["bfd.muse.01"] = {
		"Un tempo gli elfi della notte alzarono qui un tempio, in riva al mare. Ora l'acqua siede nelle sue sale e i cultisti accendono candele a qualcos'altro.",
		"Lune scolpite sui pilastri, mezze sommerse nell'acqua nera. Chi pregava qui non riconoscerebbe più il posto.",
	},
	["bfd.muse.02"] = {
		"scruta la pozza nera, dove qualcosa di grosso si muove sotto la superficie e scompare.",
		"ascolta sul bordo dell'acqua profonda, dove i cultisti del Twilight's Hammer cantano a ciò che dorme là sotto.",
		"si accovaccia accanto all'acqua; la superficie è piatta e nera, e il canto del culto vi scivola sopra.",
	},
	["bfd.victory.01"] = {
		"Giù. Qui, prima o poi, l'acqua si prende tutto.",
		"Silenzio, a parte lo sgocciolio. Questo tempio ha inghiottito di peggio.",
	},
	["drm.battle.01"] = {
		"Pietra vecchia, sangue nuovo. Avanti.",
		"Esci dalle rovine. Per arrivare qui ho attraversato di peggio.",
		"Qualunque cosa tu sia, in queste sale non c'entri più di me.",
	},
	["drm.lowhp.01"] = {
		"Non qui. Queste rovine hanno già abbastanza fantasmi.",
		"Resisti. Eldre'Thalas non ha bisogno di un altro nome nella sua lunga lista.",
	},
	["drm.muse.01"] = {
		"Eldre'Thalas. Gli highborne la costruirono perché durasse più di tutto, e quasi ci sono riusciti. Ora nei cortili si accampano gli ogre.",
		"Una città degli antichi highborne, più vecchia di quasi tutti i regni. I Gordunni usano le sue sale come tana.",
	},
	["drm.muse.02"] = {
		"Gli Shen'dralar vivono ancora nell'ala occidentale, nutrendosi di un demone che tengono in catene. A volte sopravvivere ha una brutta faccia.",
		"Un pugno di highborne, tenuto in vita dal potere di un prigioniero che non osano liberare. Immol'thar paga ogni anno che durano.",
	},
	["drm.muse.03"] = {
		"passa sotto un arco spezzato scolpito di foglie e di lune, la pietra ancora aggraziata sotto secoli di muschio.",
		"si ferma in una sala in rovina dove le colonne stanno ancora dritte, eleganti e pazienti, molto dopo le voci che la riempivano.",
	},
	["drm.muse.04"] = {
		"Ogre nel cortile, satiri nei giardini, fantasmi nelle sale. Qualcuno dovrebbe parlarne col padrone di casa.",
		"Bella città antica. Peccato per tutti gli inquilini, nessuno escluso.",
	},
	["drm.victory.01"] = {
		"Silenzio. Le vecchie sale non ci fanno caso: hanno sepolto imperi.",
		"Fatto. Diecimila anni di pietra, e questo scontro non ci lascerà nemmeno un graffio.",
		"Tutto fermo. Il muschio coprirà anche questo, come copre tutto qui.",
	},
	["mrd.battle.01"] = {
		"Qui combattono persino le rocce. E va bene.",
		"Avanti, allora. Maraudon non mi ha ancora {g:sepolto|sepolta}.",
		"Fuori dai cristalli, dritto nello scontro. Mostrati.",
	},
	["mrd.lowhp.01"] = {
		"Non qui. Non ho intenzione di finire nella tomba di Zaetar, accanto a lui.",
		"Il terreno è morbido e molto paziente. Alzati prima che decida lui.",
	},
	["mrd.muse.01"] = {
		"Zaetar amava Theradras, e i centauri erano i loro figli. Gli stessi figli che l'hanno ucciso. Questa grotta è la sua tomba.",
		"Un figlio di Cenarius e una principessa della terra. Da loro vennero i centauri, e dai centauri la sua morte.",
	},
	["mrd.muse.02"] = {
		"si ferma a fissare cristalli grandi come alberi, che brillano viola e arancio nelle pareti della caverna.",
		"segue un ruscello che scorre luccicante e sbagliato nella roccia, l'acqua macchiata da qualcosa che marcisce più a monte.",
	},
	["mrd.muse.03"] = {
		"Bellissimo, se ignori il veleno, i satiri e le rocce che mordono.",
		"Cristalli splendidi. Me ne porterei a casa uno, se i muri non cercassero di uccidermi.",
	},
	["mrd.muse.04"] = {
		"I clan dei centauri considerano questo luogo sacro e infestato insieme. Capisco perché.",
		"Sacro ai centauri, maledetto dalla terra stessa. Quaggiù le due cose sembrano vere entrambe.",
	},
	["mrd.victory.01"] = {
		"Torna alla terra, allora. È l'unica cosa che questo posto sa fare con i morti.",
		"Tutto fermo. La grotta continua a ronzare, e i cristalli tengono la loro luce come se non se ne fossero accorti.",
		"Altro da dare al buio di Theradras. Non ringrazierà.",
	},
	["rfc.battle.01"] = {
		"Quaggiù, con questo caldo? E va bene. Facciamola breve.",
		"Hai scelto un posto caldo per morire.",
	},
	["rfc.muse.01"] = {
		"Sopra c'è un'intera città. Spero che qualcuno lassù sappia cosa brucia in cantina.",
		"Orgrimmar sopra la testa, cultisti e lava sotto i piedi. Qualcuno dovrebbe dare un'occhiata alle fondamenta.",
		"Tutta quella pietra lassù, e proprio sotto un covo di cultisti che si scaldano le mani sulla lava.",
	},
	["rfc.muse.02"] = {
		"si asciuga il sudore dalla fronte; qui la roccia arde di rosso nelle crepe, e l'aria sa di zolfo.",
		"si ferma sul bordo di un canale di lava e la guarda scorrere, lenta e densa, mentre illumina la grotta dal basso.",
	},
	["rfc.victory.01"] = {
		"Uno in meno. Al caldo non importa: continua a premermi sul petto.",
		"Fatto. Se solo la lava smettesse di soffiarmi sul collo.",
	},
	["rfd.battle.01"] = {
		"Che tu respiri o no, mi sbarri la strada.",
		"Altre ossa per il mucchio. Avanti.",
	},
	["rfd.muse.01"] = {
		"Qui i quilboar si inchinano a un lich. Amnennar ha promesso loro qualcosa, e le ossa fra le spine mostrano il prezzo.",
		"Ossa appese ai rovi come trofei. Il Flagello è arrivato fin quaggiù, così a sud.",
	},
	["rfd.muse.02"] = {
		"rabbrividisce in un freddo improvviso che nelle Barrens non dovrebbe esistere, e vede il proprio fiato restare sospeso nell'aria.",
		"scavalca un osso rosicchiato, poi un altro, e smette di contarli.",
		"si fa strada fra spine e vecchie ossa, dove persino la terra sa di tomba.",
	},
	["rfd.victory.01"] = {
		"lascia chi è caduto fra spine e ossa, dove un corpo in più cambia ben poco l'aspetto del luogo.",
		"si raddrizza nel freddo, in ascolto; quaggiù i morti non restano sempre a terra a lungo.",
	},
	["rfk.muse.01"] = {
		"Spine grosse come il mio braccio, e i quilboar ci vivono dentro come fosse un letto di piume.",
		"A ogni curva di questi cunicoli c'è una spina che aspetta la mia manica. I quilboar devono adorarlo.",
		"Charlga Razorflank regna su un labirinto di rovi e lo chiama casa. Io vorrei delle cesoie più grandi.",
	},
	["wlc.battle.01"] = {
		"Esci dal verde, allora. Per questo posto non mi è rimasta pazienza.",
		"La caverna ne ha mandato un altro. Bene.",
		"E va bene. Mordi tu, se proprio devi. Poi tocca a me.",
	},
	["wlc.lowhp.01"] = {
		"Non qui. Non sarò un'altra cosa che dorme in queste grotte.",
		"In piedi. Questo posto si tiene quello che ci cade dentro, e lo storce.",
	},
	["wlc.muse.01"] = {
		"Il lamento viene dalle fessure nella roccia. Lo so. Sembra comunque qualcuno che piange in una stanza lontana.",
		"È solo aria che sospira tra le crepe, tutto qui. Saperlo non mi fa riabbassare i peli sulle braccia.",
		"Ogni soffio in queste fenditure sembra una voce. Le caverne il loro nome se lo sono guadagnato.",
	},
	["wlc.muse.02"] = {
		"Qui sotto Naralex dorme ancora, e qualunque cosa sogni filtra nei muri.",
		"Un druido sognava di guarire le Barrens, e il sogno gli si è rivoltato contro. Tutto ciò che qui è storto è nato da quel sonno.",
	},
	["wlc.muse.03"] = {
		"Raptor deviati. Serpenti deviati. Tutto deviato. Qui dentro niente è cresciuto normale.",
		"Ho smesso di chiedermi perché le lucertole hanno quel colore. La risposta è sempre la caverna.",
	},
	["wlc.victory.01"] = {
		"guarda ciò che giace immobile, e le caverne riprendono il loro lamento come se nulla fosse.",
		"fa un passo indietro, respirando l'aria umida, mentre lontano, nella roccia, il lungo sospiro ricomincia.",
		"abbassa la guardia; restano soltanto lo sgocciolio e il lamento lontano.",
	},
	["zfk.battle.01"] = {
		"Sabbia rovente, pazienza corta. Avanti.",
		"E va bene. Oggi Zul'Farrak avrà il suo scontro.",
	},
	["zfk.battle.02"] = {
		"Continua a muoverti. Con questo caldo cadono i più lenti.",
		"Respiri corti. Non lasciare al caldo quello che il nemico non riesce a prendersi.",
	},
	["zfk.encounter_end.01"] = {
		"Giù. Zul'Farrak ha un padrone in meno davanti a cui inchinarsi.",
		"{encounter} non si muove più, e la città sembra d'un tratto un po' più piccola.",
	},
	["zfk.lowhp.01"] = {
		"Non nella sabbia. Non andrò a riempire le tombe di questa città.",
		"Ancora in piedi. Il deserto dovrà aspettare.",
	},
	["zfk.muse.01"] = {
		"I Sandfury hanno costruito la loro città dove il deserto incontra la pietra, e l'hanno tenuta in piedi contro ben più della sabbia.",
		"Mura più vecchie di qualunque troll vivente, e la sabbia non le ha ancora sepolte.",
	},
	["zfk.muse.02"] = {
		"Sabbia negli stivali, sabbia fra i denti, troll su ogni gradino. Ecco a voi Zul'Farrak.",
		"Mi scuoto la sabbia dal colletto da quando ho passato le porte. Ai troll non sembra dare fastidio.",
	},
	["zfk.muse.03"] = {
		"costeggia un cimitero dove la sabbia si muove in modo piccolo e sbagliato, come se qualcosa là sotto si stesse svegliando.",
		"si tiene alla larga dalle tombe dei troll; i morti di Zul'Farrak hanno l'abitudine di uscirne.",
	},
	["zfk.muse.04"] = {
		"Tengono una bestia nella vasca sacra e la chiamano con un maglio. Gahz'rilla. Certi nomi sono già un avvertimento.",
		"Un'idra in una vasca dietro le mura, venerata come un dio. Preferirei non essere io a richiamarla.",
	},
	["zfk.muse.05"] = {
		"In cima a tutto questo siede il capo Ukorz Sandscalp, dietro le sue mura e i suoi guerrieri. Qualcuno dovrà salire fino a lui.",
		"Ogni scala qui porta verso Ukorz. E salire è l'unica direzione che conti.",
	},
	["zfk.subzone_enter.01"] = {
		"passa in {subzone}, dove volti di troll scolpiti osservano dai muri con occhi piatti e ostili.",
		"arriva in {subzone} con una mano vicino all'arma; questi muri hanno troppi posti dove nascondere una lancia.",
	},
	["zfk.victory.01"] = {
		"resta fra i caduti mentre la sabbia, senza fretta, comincia a posarsi su di loro.",
		"butta fuori un lungo respiro d'aria calda e guarda la sabbia scivolare sulle pietre, come a rimettere in ordine.",
	},
	["zfk.victory.02"] = {
		"Una cosa in meno che mi soffia contro con questo caldo.",
		"Bene. Ora, qualcuno in questa città ha un po' d'ombra, d'acqua o di buone maniere?",
	},
	["ony.battle.01"] = {
		"La sua tana, la sua covata, le sue regole. Sono {g:venuto|venuta} a spezzarle tutte e tre.",
		"Quaggiù la terra è del drago. Io ci cammino sopra lo stesso.",
	},
	["ony.muse.01"] = {
		"La figlia di Deathwing aspetta in fondo a questa caverna, sulle ossa di chi è venuto prima.",
		"Draghetti in ogni fessura, uova negli anfratti, e un odore di zolfo e di carne vecchia. Questo è un nido, come lo intendono i draghi.",
		"Si dice che il drago laggiù porti un altro volto a Stormwind, quello di una dama al fianco del reggente. Difficile immaginarlo, qui, nella sua vera casa.",
	},
	["ony.muse.02"] = {
		"ascolta il respiro profondo e lento che risale la galleria dalla caverna in basso, come aria in un mantice crepato.",
		"passa con cautela accanto a gusci d'uovo spaccati e ossa annerite all'imbocco della grande caverna.",
	},
	["ony.victory.01"] = {
		"Fatta. La caverna puzza di scaglie bruciate, e la cenere si sta ancora posando.",
		"Finita. Mi fischiano le orecchie e il pavimento è caldo, ma sono in piedi.",
	},
	["raq.battle.01"] = {
		"Fuori dalla sabbia. Ho attraversato tutto il deserto per questo.",
		"Torna sotto la sabbia, oppure resta e cadi qui.",
	},
	["raq.muse.01"] = {
		"Mille anni fa gli elfi della notte e i draghi sigillarono questo posto dietro lo Scarab Wall. Ora le porte sono di nuovo aperte, e le rovine brulicano.",
		"Colonne spezzate mezze sepolte nella sabbia, incisioni che nessuno dei vivi sa leggere. I Qiraji costruivano in grande, e per durare.",
		"Qui la sabbia suona vuota sotto i piedi. Chissà quanta parte della vecchia città ci giace sotto, in attesa.",
	},
	["raq.muse.02"] = {
		"Sabbia negli stivali, sabbia fra i denti, e qualcosa con troppe zampe dietro ogni colonna.",
		"Belle rovine. Peccato per gli inquilini.",
	},
	["raq.victory.01"] = {
		"si scrolla la sabbia da un guanto e guarda i cortili in rovina, dove la sabbia che scivola ricopre già i caduti.",
		"resta fra le colonne abbattute, a riprendere fiato nell'aria secca e calda.",
	},
	["taq.battle.01"] = {
		"Fuori dal tuo alveare e a portata delle mie armi. Avanti.",
		"Ho passato lo Scarab Wall per arrivare fin qui. Non aspettarti che mi fermi per te.",
	},
	["taq.muse.01"] = {
		"Sotto la sabbia, sotto il tempio, qualcosa di più vecchio degli dèi di qualunque popolo io conosca sta sognando. I Qiraji si limitano a servirlo.",
		"Più il tempio scende, più le pareti sembrano cresciute anziché costruite. Come camminare dentro qualcosa di vivo.",
		"I Qiraji non sono mai stati altro che un'arma, dice il Cenarion Circle. La mano che la impugna è quaggiù, sul fondo.",
	},
	["taq.muse.02"] = {
		"si ferma in una sala di pietra curva e nervata; molto più in basso, un battito lento attraversa il pavimento come quello di un cuore.",
		"si scuote la sabbia dalla manica e guarda giù per il lungo passaggio buio, dove le pareti luccicano come se respirassero.",
	},
	["taq.victory.01"] = {
		"A terra, e le pareti continuano a pulsare come se niente fosse. Questo posto non piange i suoi.",
		"Uno in meno. Il tempio non se ne accorgerà: nel buio ne ha a migliaia.",
	},
	["wsg.battle.01"] = {
		"Da questa gola non passi. Non finché ci sono io.",
		"Girati e torna di corsa alla tua base. È l'unico modo per restare in piedi.",
		"Vuoi la bandiera? Prima devi passare da me.",
	},
	["wsg.lowhp.01"] = {
		"Non adesso, non con la bandiera ancora là fuori.",
		"Mi restano gli avanzi, ma la gola non te la lascio.",
	},
	["wsg.muse.01"] = {
		"Due basi, una gola, due bandiere. Tutta la lite per Ashenvale, piegata così piccola da poterla attraversare di corsa.",
		"Avanti e indietro per la gola, con un pezzo di stoffa portato come una corona. Eppure sembra che conti davvero.",
		"Gli alberi ai margini della gola hanno visto questa lotta mille volte. Neanche loro scelgono da che parte stare.",
	},
	["wsg.muse.02"] = {
		"controlla le fibbie dell'equipaggiamento al riparo della base, con gli occhi sul lungo tratto scoperto della gola più avanti.",
		"guarda la gola in tutta la sua lunghezza, dove l'erba è consumata fino alla terra lungo i sentieri che tutti percorrono.",
	},
	["wsg.muse.03"] = {
		"Occhi aperti. C'è sempre qualcuno che prova dal tunnel.",
		"Tenete sgombro il centro e fate correre la bandiera. Tutto il trucco è questo.",
	},
	["wsg.victory.01"] = {
		"A terra. E adesso, dov'è la bandiera? Sempre, per prima cosa: dov'è la bandiera?",
		"Uno in meno, almeno per un po'. Conta i secondi, poi cerca chi porta la bandiera.",
		"Bene. Un paio di mani in meno fra la bandiera e casa.",
	},
	["drm.attack.w10.001"] = {
		"Fuori dalle rovine, e giù!",
		"Torna fra l'edera!",
	},
	["drm.attack.w10.002"] = {
		"Eccoti un tributo!",
		"Paga, e fino all'ultimo!",
	},
	["drm.battle.w10.001"] = {
		"Queste sale sono sopravvissute a un impero. Sopravvivranno anche a te.",
		"Togliti di mezzo. Non ho attraversato Feralas per fermarmi davanti a te.",
		"Pietra elfica, puzza d'ogre, e tu. Avanti.",
	},
	["drm.battle.w10.002"] = {
		"Torna nel buco da cui ti hanno tirato fuori gli Highborne!",
		"Evocazione vecchia, tomba nuova. Vieni qui.",
	},
	["drm.battle.w10.003"] = {
		"Belle rovine. Peccato per l'accoglienza.",
		"Qualcuno chiami il maggiordomo: ho un reclamo.",
	},
	["drm.battle.w10.004"] = {
		"pianta i piedi sulle piastrelle elfiche crepate e regge l'urto.",
		"si apre un varco fra i rampicanti e finisce dritto nello scontro.",
	},
	["drm.battle.w10.005"] = {
		"Magia antica in questi muri. Che non sia l'ultima cosa che sento.",
		"Ogni pietra qui ha visto uno scontro. Che questo duri poco.",
	},
	["drm.encounter_end.w10.001"] = {
		"Con {encounter} è finita. Eldre'Thalas ha sepolto cose più grandi, e seppellirà anche questa.",
		"Fatta, con {encounter}. Le sale accolgono anche questo come tutto il resto: in silenzio.",
		"Finita. Anche {encounter} è solo una nota a margine, in una città così vecchia.",
	},
	["drm.encounter_end.w10.002"] = {
		"Va bene. Di nuovo fra i rampicanti, e riproviamo con la testa a posto.",
		"Giù tutti quanti. Ci raduniamo, ci ragioniamo sopra, e si riparte.",
	},
	["drm.lowhp.w10.001"] = {
		"Non fra le rovine. Non diventerò un'altra statua, qui.",
		"Indietro. Queste pietre sono sopravvissute a tutti; non devo dimostrare niente a loro.",
	},
	["drm.lowhp.w10.002"] = {
		"Non a Feralas, non così!",
		"Tiratemi fuori da questi rampicanti!",
	},
	["drm.muse.w10.001"] = {
		"Il principe Tortheldrin governa quel che resta degli Highborne, qui, e lo governa come chi sorveglia una camera blindata. Ogni pergamena è contata due volte.",
		"Nell'ala ovest gli Highborne rimasti qui custodiscono i loro libri e i loro segreti. Vedrebbero bruciare Feralas piuttosto che spartire gli uni o gli altri.",
		"Gli Shen'dralar non sono sopravvissuti al loro impero per fortuna. Ci sono riusciti aggrappandosi a ogni briciolo di potere, senza mai mollarlo.",
	},
	["drm.muse.w10.002"] = {
		"si china sotto una radice grossa come una colonna, che ha attraversato un muro elfico da parte a parte e ha continuato a crescere.",
		"attraversa un cortile dove un albero ha spaccato in due il lastricato, i rami impigliati negli archi scolpiti lassù.",
		"passa accanto a una fontana soffocata dai rampicanti, la vasca crepata, il bordo scolpito ancora liscio al tatto.",
	},
	["drm.muse.w10.003"] = {
		"I Gordok incoronano chi uccide il loro re. Politica da ogre: semplice, onesta, e parecchio dura per i re.",
		"In Feralas si dice che se batti il re dei Gordok, gli ogre ti consegnano il suo tributo e ti chiamano capo. Ho sentito di governi peggiori.",
		"Gli ogre dell'ala nord hanno un re, un trono, e la tradizione di perderli entrambi contro chi picchia più forte. Come tradizione, non manca di coraggio.",
	},
	["drm.muse.w10.004"] = {
		"Immol'thar è prigioniero qui da più tempo di quanto esista la maggior parte delle nazioni. Chissà se ricorda ancora cos'era prima della gabbia.",
		"Piloni e guardiani tengono il demone in gabbia, e gli Highborne bevono quel che filtra dalle sbarre. Qui nessuno è innocente in quel patto.",
		"Un demone in una cella, un principe che ci campa sopra. Difficile dire quale dei due sia più prigioniero.",
	},
	["drm.muse.w10.005"] = {
		"Satiri nei giardini orientali, ancora a saltellare fra le rovine del popolo che hanno tradito. Non hanno mai avuto il buon gusto di andarsene.",
		"Si dice che i satiri fossero elfi, prima di vendersi alla Legione. Hanno tenuto le corna e perso tutto il resto.",
		"Marciume vile nell'ala est, satiri fra l'edera, imp sotto le scale. Qualunque cosa gli Highborne abbiano evocato qui, non è mai tornata davvero a casa.",
	},
	["drm.muse.w10.006"] = {
		"fa scorrere un dito su uno scaffale di libri elfici ammorbiditi dall'umido, i titoli in una scrittura più vecchia di qualunque regno vivente.",
		"si ferma mentre una figura pallida in vesti di corte attraversa la sala e passa dentro un muro, ancora intenta a qualche commissione del vecchio impero.",
		"nota che le lampade di questa sala ardono ancora, anche se da moltissimo tempo nessun vivente ne pareggia lo stoppino.",
	},
	["drm.muse.w10.007"] = {
		"Tutta Feralas attraversata per una rovina piena di ogre. Spero almeno che il panorama ne valga la pena.",
		"Eldre'Thalas. Ne avevo sentito parlare nelle storie. Le storie non dicevano niente degli ogre.",
		"Attenti agli scalini. Chi li ha costruiti aveva gambe più lunghe e più pazienza.",
	},
	["drm.muse.w10.008"] = {
		"Questa era un gioiello dell'impero di Azshara, una città di studiosi lontana dalla capitale. La distanza l'ha salvata quando il resto è finito sotto il mare.",
		"Eldre'Thalas fu costruita per custodire il sapere. Ci è riuscita, a modo suo. Solo che non ha mai deciso per chi custodirlo.",
		"Sotto questi rampicanti ci sono gli archivi di un impero annegato. Ogni ogre qui dentro dorme sopra un libro di storia.",
	},
	["drm.subzone_enter.w10.001"] = {
		"entra in {subzone}, dove colonne elfiche scolpite si alzano da un groviglio di radici e foglie cadute.",
		"arriva in {subzone} sotto un arco spezzato, la vecchia pietra che ronza appena di qualcosa che non se n'è andato del tutto.",
		"entra in {subzone}; l'aria sa di foglie schiacciate e di qualcosa di più antico, come incenso lasciato bruciare per un'era.",
	},
	["drm.subzone_enter.w10.002"] = {
		"{subzone}. Ogni sala era pensata per l'ammirazione degli studiosi di un impero. Il pubblico, da allora, è cambiato parecchio.",
		"{subzone}. Qui persino gli stipiti hanno più intagli di tanti templi. Gli elfi non facevano mai le cose a metà.",
	},
	["drm.threat.w10.001"] = {
		"Girati. In queste sale c'è posto per un'altra rovina.",
		"Vattene. Sono qui per quel che c'è dentro, non per te.",
	},
	["drm.threat.w10.002"] = {
		"Va' ad avvisare chi comanda. Io aspetto.",
		"Sparisci. Trovati qualcosa di più antico dietro cui nasconderti: qui ce n'è in abbondanza.",
	},
	["drm.victory.w10.001"] = {
		"Giù, fra le vecchie piastrelle. I rampicanti se lo prenderanno presto.",
		"Un altro caduto in una città che ne ha visti a migliaia.",
		"Fatto. Feralas ci crescerà sopra prima che qualcuno lo racconti.",
	},
	["drm.victory.w10.002"] = {
		"torna su un mosaico elfico, ora con una crepa in più, e guarda in fondo alla sala in cerca della prossima sagoma.",
		"riprende fiato sotto un arco spezzato, ascoltando cadere le foglie.",
	},
	["drm.victory.w10.003"] = {
		"Il prossimo! A Eldre'Thalas gli ospiti non finiscono mai.",
		"Un altro capitolo che gli Shen'dralar non metteranno per iscritto.",
	},
	["drm.victory.w10.004"] = {
		"Torna nel vuoto, o dovunque finiscano i demoni. Non è affar mio.",
		"Una cosa in meno di cui gli Highborne devono rispondere.",
	},
	["ony.attack.w11.001"] = {
		"Fuori dal nido!",
		"Torna nel tuo uovo!",
	},
	["ony.battle.w11.001"] = {
		"Torna nelle fessure, draghetto!",
		"Piccolo e irascibile. Proprio come tua madre.",
	},
	["ony.battle.w11.002"] = {
		"Qui il pavimento si spacca e sputa fuoco. Continua a muoverti.",
		"Resta ai margini della sua portata. Mai stare davanti a un drago.",
	},
	["ony.encounter_end.w11.001"] = {
		"{encounter} è a terra tra le sue stesse ossa. La caverna sembra già grande il doppio.",
		"Con {encounter} è finita. Ascolta: perfino i draghetti nelle pareti tacciono.",
	},
	["ony.lowhp.w11.001"] = {
		"Non in questa caverna! Qualcuno mi rimetta in piedi!",
		"Una cura, qui! Non finirò nella sua dispensa!",
		"Troppo vicino al fuoco. Indietro, indietro!",
	},
	["ony.muse.w11.001"] = {
		"Fuori è tutto fango e mosche che pungono. Qualche centinaio di passi dentro, la palude si arrende e comincia il paese del drago.",
		"Il fango del Wyrmbog mi segue nella caverna su ogni stivale. Da qui in poi è l'unica cosa quaggiù che non sia sua.",
		"Le canne e le rane di Dustwallow finiscono all'imbocco della caverna, come una riga tracciata per terra. Oltre, non vive niente di piccolo e verde.",
	},
	["ony.muse.w11.002"] = {
		"Qualcuno tenga d'occhio le grotte laterali. Quelle uova non restano uova a lungo.",
		"I draghetti sono piccoli, lo so. Anche le scintille in un fienile.",
		"Contate le uova, se vi va. Io preferisco contare le uscite.",
	},
	["ony.muse.w11.003"] = {
		"Chi arriva fin quaggiù scopre il segreto della corte: la dama al fianco del reggente e il drago di questa caverna hanno la stessa mente fredda.",
		"Una nobildonna a Stormwind, una madre di covata in una palude. Chi sa giura che siano la stessa, e la caverna rende facile crederci.",
	},
	["ony.subzone_enter.w11.001"] = {
		"segue la galleria in discesa, oltre cavità dove qualcosa di piccolo raspa e soffia contro la luce.",
		"scende nell'ampia gola della caverna, dove l'aria si fa tiepida e sa di ossa bruciate.",
	},
	["ony.threat.w11.001"] = {
		"Va' a nasconderti dietro tua madre, draghetto.",
		"Torna al nido. Lei non ti salverà.",
	},
	["ony.victory.w11.001"] = {
		"Una bocca in meno nel nido.",
		"Questa covata non crescerà.",
		"Via uno. Avanti il prossimo draghetto.",
	},
	["raq.attack.w11.001"] = {
		"Guscio o non guscio, arriva lo stesso!",
		"Via da queste rovine, insetto!",
	},
	["raq.battle.w11.001"] = {
		"Che arrivi pure lo sciame. Lo sfoltisco io.",
		"Insetti, insetti e altri insetti. Va bene. Il prossimo!",
	},
	["raq.battle.w11.002"] = {
		"Teneteli lontani dai guaritori!",
		"Occhio alla sabbia alle nostre spalle, salgono da sotto!",
	},
	["raq.encounter_end.w11.001"] = {
		"Tutti in piedi. Questo giro l'hanno vinto le rovine, e la sabbia sta già coprendo le nostre tracce.",
		"A terra fino all'ultimo. Scuotete via la sabbia e ci riproviamo, più piano.",
	},
	["raq.lowhp.w11.001"] = {
		"Non in questa sabbia. Non mi restituirebbe più.",
		"Resisti. Il deserto può aspettare le mie ossa.",
		"Lo sciame non mi trascina sotto. Tieni duro.",
	},
	["raq.muse.w11.001"] = {
		"Il Cenarion Circle tiene lo sciame lontano da Cenarion Hold da anni, con troppe poche braccia. È in queste rovine che spera di poterlo finalmente respingere.",
		"Gli esploratori del Cenarion Circle dicono che i silitidi non si ritirano mai: si riorganizzano e basta. Finora niente, qui fuori, ha dato loro torto.",
		"Druidi e soldati partiti da Cenarion Hold entrano nelle rovine accanto a chiunque sia venuto. È una guerra, e loro lo sanno.",
	},
	["raq.muse.w11.002"] = {
		"Il generale di queste rovine porta un nome che vuol dire: mai ferito. Gli esploratori dicono che nessuna lama l'ha ancora segnato, e che i vecchi cristalli qui intorno sono l'unica cosa che teme.",
		"Ossirian the Unscarred. Un nome così o è una vanteria o è un avvertimento, e qui fuori nessuno spreca fiato a vantarsi.",
	},
	["raq.muse.w11.003"] = {
		"In ogni buco di questa sabbia vive qualcosa. Ho smesso di mettere i piedi nei buchi.",
		"I silitidi scavano più in fretta di quanto io cammini. Non è una gara che ho intenzione di perdere.",
		"Contare gli insetti? Ci ho provato. Poi il terreno si è messo a contare me.",
	},
	["raq.subzone_enter.w11.001"] = {
		"{subzone}. Metà sotto la sabbia, metà brulicante di zampe. Come il resto di queste rovine.",
		"{subzone}. Un nome per un posto che la sabbia si sta ancora mangiando.",
	},
	["raq.threat.w11.001"] = {
		"Torna a scavare giù. Vivrai di più.",
		"Va' a dire all'alveare che le rovine sono chiuse.",
	},
	["raq.victory.w11.001"] = {
		"Una bocca in meno da sfamare per l'alveare.",
		"E uno. Il Circle può segnarlo sulla mappa.",
		"Crac. Fatto. Il prossimo guscio.",
	},
	["taq.attack.w11.001"] = {
		"Lo senti attraverso il carapace?",
		"Eccone una che agli imperatori non piacerà!",
	},
	["taq.battle.w11.001"] = {
		"Le porte adesso sono aperte. Errore vostro, non mio.",
		"Esci dalle pareti. Ho finito di aspettare.",
	},
	["taq.battle.w11.002"] = {
		"Non guardare le pareti. Guarda gli artigli.",
		"Calma. Qualunque cosa sussurri, non è qui per aiutare.",
	},
	["taq.encounter_end.w11.001"] = {
		"{encounter} non si muove più. Più in basso, qualcosa di immenso se ne sarà accorto di sicuro.",
		"Con {encounter} è chiusa. A ogni passo più in giù il tempio si fa più silenzioso, e mi piace sempre meno.",
	},
	["taq.lowhp.w11.001"] = {
		"Non così in fondo. Nessuno mi ritroverebbe più.",
		"Indietro, indietro. Questo tempio si tiene tutto quello che prende.",
		"Troppo sotto la sabbia per crollare adesso.",
	},
	["taq.muse.w11.001"] = {
		"I draghi di bronzo sigillarono questo tempio e si fidarono del deserto perché lo tenesse sepolto. Il deserto ha mantenuto la parola per molto tempo.",
		"Qualcuno della Brood of Nozdormu monta ancora la guardia in queste sale. Sentinelle sopravvissute alla loro guerra, che a casa non sono mai potute tornare.",
		"La guerra che chiuse questo posto è di mille anni fa. Chi potrebbe raccontarla di persona oggi è morto, oppure è un drago.",
	},
	["taq.muse.w11.002"] = {
		"I Qiraji costruiscono, marciano e muoiono in un ordine perfetto. Un ordine così perfetto ha bisogno di una volontà dietro, e quella volontà sta in fondo a questo posto.",
		"Ogni tanto le pareti sembrano dire una parola appena sotto la soglia dell'udito. Non rispondo. Non credo che a parlare siano le pareti.",
		"Il Cenarion Circle non pronuncia il nome di ciò che dorme sotto il tempio. I suoi esploratori lo chiamano l'occhio, e la chiudono lì.",
	},
	["taq.muse.w11.003"] = {
		"Due imperatori, gemelli, un trono solo. Mi piacerebbe vedere come decidono chi si prende la sedia buona.",
		"Un impero che ha bisogno di due imperatori e di un dio di sotto. C'è chi proprio non riesce a decidere da solo.",
	},
	["taq.subzone_enter.w11.001"] = {
		"passa in {subzone}, dove il pavimento scende in pendenza e re-insetto scolpiti osservano da ogni colonna.",
		"arriva in {subzone}; la sabbia sotto i piedi lascia il posto a pietra levigata da innumerevoli zampe artigliate.",
	},
	["taq.threat.w11.001"] = {
		"Resta al buio. Ti si addice più di me.",
		"Torna dai tuoi imperatori finché puoi.",
	},
	["taq.victory.w11.001"] = {
		"I gemelli hanno appena perso un altro soldato.",
		"A terra. Se il tempio vuole, se ne faccia crescere un altro.",
		"Ahn'Qiraj è un po' più vuota. Bene.",
	},
	["wsg.attack.w11.001"] = {
		"Oltre la rampa non passi!",
		"Fermate chi corre!",
		"Dritto per il centro!",
	},
	["wsg.battle.w11.001"] = {
		"Molla la bandiera, e forse te ne vai sulle tue gambe.",
		"Quella bandiera non esce dalla gola sulle tue spalle.",
		"Non un passo di più verso la stanza della bandiera.",
	},
	["wsg.battle.w11.002"] = {
		"Vai di fretta? La gola è più lunga di quanto sembri.",
		"Campo lungo, questo, per chi corre piano.",
		"Bella giornata per una corsa. Peccato che la tua finisca qui.",
	},
	["wsg.battle.w11.003"] = {
		"taglia per il prato e si mette fra chi porta la bandiera e la via di casa.",
		"scatta fuori dall'imboccatura del tunnel dritto nella mischia.",
	},
	["wsg.battle.w11.004"] = {
		"Fermali prima della rampa. Dopo la rampa è troppo tardi.",
		"Colpisci chi porta la bandiera. Tutto il resto è rumore.",
	},
	["wsg.encounter_end.w11.001"] = {
		"Respinti alla rampa. Fate muovere la bandiera.",
		"Scontro finito. Chi ha la bandiera vada: al centro ci pensiamo noi.",
	},
	["wsg.encounter_end.w11.002"] = {
		"Spazzati via dal centrocampo, tutti insieme. La bandiera è andata: tocca riprenderla.",
		"Persa in campo aperto. La prossima volta si combatte vicino a un riparo, non in mezzo all'erba.",
	},
	["wsg.lowhp.w11.001"] = {
		"Non posso crollare qui. Sono {g:lontano|lontana} da tutti e due i cimiteri.",
		"Corri. La stanza della bandiera è più vicina del cimitero.",
		"Tieni duro. Qualcuno deve ancora riportare a casa quello straccio.",
	},
	["wsg.muse.w11.001"] = {
		"Ruba la bandiera lontana, difendi quella vicina, torna a casa di corsa. I bambini ci giocano coi bastoni. Solo che i bambini smettono quando qualcuno si fa male.",
		"Regole semplici. Difficili da rispettare, e ancora di più con le frecce nella schiena.",
		"Due bandiere, due basi e un prato nel mezzo. Magari tutte le guerre fossero così facili da spiegare.",
	},
	["wsg.muse.w11.002"] = {
		"Gli orchi del Warsong sono venuti per il legname, le Silverwing Sentinels per difendere gli alberi. La gola è quello che resta fra le due ragioni.",
		"Ogni ceppo ai margini di questa gola è legname per una parte e lutto per l'altra.",
	},
	["wsg.muse.w11.003"] = {
		"Due nella stanza della bandiera, sempre. Uno si annoia, l'altro resta sveglio.",
		"Non correte tutti a centrocampo. La bandiera sparisce mentre tutti si godono lo scontro.",
	},
	["wsg.muse.w11.004"] = {
		"alza lo sguardo sui grandi alberi di Ashenvale chini sulla gola, come se tenessero il conto.",
		"posa una mano sul muro della base e guarda il terreno scoperto più avanti.",
	},
	["wsg.muse.w11.005"] = {
		"Portare la bandiera è un onore. Come essere l'unica cosa che tutto il campo vuole ammazzare.",
		"Offriti di portare la bandiera, dicevano. Sarai {g:famoso|famosa} per trenta secondi, dicevano.",
		"La porto io. Ho sempre sognato di essere la persona più ricercata della gola.",
	},
	["wsg.muse.w11.006"] = {
		"Quel tratto d'erba scoperta nel mezzo è la passeggiata più lunga di Ashenvale, quando hai una bandiera sulle spalle.",
		"A metà strada con una bandiera si sta nel posto peggiore della gola: troppo avanti per tornare, troppo lontano dal riparo.",
	},
	["wsg.muse.w11.007"] = {
		"Qui nessuno vince da solo. Chi porta la bandiera corre, ma la gola la vince chi gli corre accanto.",
		"La gloria va alla bandiera. La cattura, però, è di chi cura e di chi si stacca di dosso gli inseguitori.",
	},
	["wsg.muse.w11.008"] = {
		"Ogni volta che qualcuno grida che sono nel tunnel, tutti si girano a guardare la rampa.",
		"Tunnel, rampa, tetto. Tre vie per la stanza della bandiera, e il nemico ne trova sempre una quarta.",
	},
	["wsg.muse.w11.009"] = {
		"si toglie una lappola dalla manica, le orecchie tese verso le grida che arrivano dall'altro capo della gola.",
		"tamburella con le dita sullo stipite della stanza della bandiera, in attesa del prossimo grido d'allarme.",
	},
	["wsg.muse.w11.010"] = {
		"Tre catture. Basta questo, eppure ci vuole un'eternità.",
		"Vince chi arriva prima a tre. Il numero è piccolo; la distanza fra le basi no.",
	},
	["wsg.muse.w11.011"] = {
		"La foresta continua a ricrescere sui sentieri fra le basi. Dalle una stagione tranquilla e la gola si scorderebbe di noi.",
		"Muschio sulle pietre, radici sotto la terra battuta. Ashenvale è paziente: aspetta che ce ne torniamo tutti a casa.",
	},
	["wsg.subzone_enter.w11.001"] = {
		"entra in {subzone}, le dita strette sull'arma, in ascolto di passi di corsa.",
		"raggiunge {subzone} e controlla ogni angolo prima di fidarsi.",
	},
	["wsg.subzone_enter.w11.002"] = {
		"{subzone}. Chi c'è, chi arriva, e dov'è la bandiera?",
		"{subzone}. Buon posto per aspettare, pessimo per farsi sorprendere.",
	},
	["wsg.threat.w11.001"] = {
		"Questa è la stanza della bandiera. Chi entra se ne va senza quello che cercava.",
		"Il tunnel è stretto. Come le tue possibilità.",
		"Girati. Il campo alle tue spalle è tutto libero.",
	},
	["wsg.victory.w11.001"] = {
		"A terra. Adesso torna alla base, prima che qualcuno si accorga che la porta è aperta.",
		"Un corridore in meno. La stanza della bandiera non si difende da sola.",
		"Bene. Torna al centro prima della prossima ondata.",
	},
	["wsg.victory.w11.002"] = {
		"Il cimitero è lontano da qui. Goditi gli alberi.",
		"Vai ad aspettare la prossima ondata. Avrai compagnia.",
		"Questo giro lo salti. La bandiera non ha bisogno di te.",
	},
	["wsg.victory.w11.003"] = {
		"si scuote i semi d'erba dagli stivali e cerca la bandiera con lo sguardo lungo la gola.",
		"si piega, una mano sul ginocchio, gli occhi già sul tunnel lontano.",
	},
	["alc.battle.w39.low.001"] = {
		"Sono qui solo in visita!",
		"Dietro una porta non mi ci metti!",
	},
	["alc.battle.w39.low.002"] = {
		"L'udienza è aperta!",
		"Sentiamo la tua difesa. Ma falla breve!",
	},
	["alc.battle.w39.low.003"] = {
		"Quell'uscita è mia!",
		"Tra me e l'uscita ci sei tu. Ripensaci.",
	},
	["alc.battle.w39.low.004"] = {
		"Nessuno mi tiene qui!",
		"Chiudi tutto quello che vuoi. Io di qui esco.",
	},
	["alc.battle.w39.low.005"] = {
		"Mani libere, gambe libere. Qui dentro c'è chi darebbe tutto per averle. Usale.",
		"Le mani sono libere. Che servano a qualcosa.",
	},
	["alc.battle.w39.low.006"] = {
		"Di urla questi muri ne hanno sentite abbastanza. Io lavoro e basta.",
		"Senza chiasso, allora. In prigione si sente tutto.",
	},
	["alc.battle.w39.low.007"] = {
		"Ho paura. Bene. La paura sta attenta.",
		"Meglio cadere qui che finire sotto chiave. Tienilo a mente, e muoviti.",
	},
	["alc.battle.w39.low.008"] = {
		"si pianta lì come una porta che nessuno aprirà.",
		"scioglie i polsi, e comincia.",
	},
	["alc.battle.w39.low.009"] = {
		"alza il mento, con lo sguardo di chi si è lasciato trattenere fin troppo.",
		"dice una sola parola, corta, e non è una supplica.",
	},
	["alc.muse.w39.low.001"] = {
		"Il carceriere con una chiave sola si fida della serratura. Quello che ne ha trenta ha cominciato a pensarci su.",
		"Chi tiene la chiave non può andarsene a casa nemmeno lui. Chissà se gliel'hanno detto, il giorno che l'hanno assunto.",
	},
	["alc.muse.w39.low.002"] = {
		"Qualcuno magari se l'è meritato. È questo che mi turba, delle prigioni: attraverso una porta sembrano tutti innocenti.",
		"Colpevoli di che cosa? È una domanda breve. Continuo a pensare che qui qualcuno dovrebbe saper rispondere.",
	},
	["alc.muse.w39.low.003"] = {
		"Una volta non uscii da una stanza per un mese intero. Nessuno l'aveva chiusa a chiave. Qui dentro ci penso più di quanto vorrei.",
		"Una sola parola cattiva, detta alla persona giusta nel momento sbagliato. Sto ancora scontando la pena.",
	},
	["alc.muse.w39.low.004"] = {
		"Le porte delle celle hanno la maniglia da un lato solo. Ogni tanto conviene controllare da che lato si è.",
		"Quando una porta si chiude alle nostre spalle mi dico che una volta si è aperta, quindi sa come si fa.",
	},
	["alc.muse.w39.low.005"] = {
		"La marea lascia una riga, se ne va, torna e ne lascia una seconda. In una cella ci si potrebbe tenere il calendario.",
		"Dovunque metto i piedi cerco il segno dell'acqua alta. Poi mi chiedo se ai prigionieri l'abbiano mai spiegato.",
	},
	["alc.muse.w39.low.006"] = {
		"Carcerieri e naga sotto lo stesso tetto. Darei una moneta d'argento per sapere chi sta in cucina.",
		"Che se ne fa un naga di una prigione? Il mare è la serratura più grande che ci sia, e loro sono nati con la chiave in mano.",
	},
	["alc.muse.w39.low.007"] = {
		"Una catena tace quando chi la porta ha smesso di sperare. Preferisco sentirla sbattere.",
		"Il rumore di una catena resta nelle orecchie a lungo. Credo che chi l'ha inventata ci contasse.",
	},
	["alc.muse.w39.low.008"] = {
		"Una prigione, su un'isola, sotto una fortezza. Per un ladro di galline nessuno si dà tanta pena.",
		"Se una cella la metti così lontano da ogni strada, insieme al prigioniero stai nascondendo la domanda.",
	},
	["alc.muse.w39.low.009"] = {
		"In una cella, di che cosa sentirei subito la mancanza? Di decidere. E poi della ghiaia. Credo proprio che la ghiaia mi mancherebbe.",
		"Quanto ci si mette a dare un nome alle pietre? Io userei quelli di chi mi deve dei soldi.",
		"In prigione sarei un disastro. Chiederei scusa alle guardie, e poi parlerei per tutto il loro turno.",
	},
	["alc.muse.w39.low.010"] = {
		"Fate quello che volete, ma non lasciate chiudere quella porta. Nessuna porta. Mai.",
		"Chi ha qualcosa per bloccare una porta? Non lo chiedo tanto per parlare.",
	},
	["alc.muse.w39.low.011"] = {
		"Se qui dentro c'è qualcuno che mi sente: resisti. Non posso prometterti nulla. Resisti lo stesso.",
		"Magari in queste celle c'è chi ha smesso di aspettarsi delle voci. Perciò parlate, tutti. Di quello che vi pare.",
	},
	["alc.muse.w39.low.012"] = {
		"Per fare il carceriere dovrebbero pagarmi bene. Per farlo con gentilezza, il doppio.",
		"Il carceriere sconta la stessa pena di tutti gli altri. Solo che può lamentarsi più forte.",
	},
	["alc.muse.w39.low.013"] = {
		"Fortezza di sopra, celle di sotto. Conosco famiglie costruite con lo stesso progetto.",
		"Vorrei vedere i conti di questo posto. Qualcuno firma per le catene, sapete. Qualcuno ordina la paglia.",
	},
	["alc.muse.w39.low.014"] = {
		"Non chiedetemi se se lo meritano. Chiedete se qualcuno si è preso la briga di accertarlo.",
		"Si punisca pure, quando si deve. Ma in un posto dove tutti possano guardare.",
	},
	["alc.muse.w39.low.015"] = {
		"Quaggiù è tutto sotto chiave, tranne il mare.",
		"Con i naga in circolazione, saluto anche le pozzanghere.",
	},
	["alc.muse.w39.low.016"] = {
		"si massaggia un polso e poi l'altro, quasi ci fosse stato stretto qualcosa fino a poco fa.",
		"piega le dita una per una, e si distende in viso nel trovarle tutte in libertà.",
	},
	["alc.muse.w39.low.017"] = {
		"conta i propri passi a fior di labbra, perde il numero e ricomincia da uno.",
		"fa sette passi, si gira, ne fa sette indietro, e quando se ne accorge si ferma di colpo.",
	},
	["alc.muse.w39.low.018"] = {
		"si ferma ad ascoltare, con la faccia di chi ha sentito un nome familiare attraverso un muro.",
		"dà il buongiorno sottovoce a qualcuno che non si vede, e lascia il tempo giusto per una risposta.",
	},
	["alc.muse.w39.low.019"] = {
		"slaccia la fibbia della cintura, la riallaccia, e ha l'aria più tranquilla per averlo potuto decidere.",
		"sfila un filo dal polsino, ne giudica la lunghezza e lo mette via, come farebbe chi sta in cella.",
	},
	["alc.muse.w39.low.020"] = {
		"prosegue coi gomiti larghi, prendendosi tutto lo spazio che può.",
		"allarga le braccia fin dove arrivano, e ci mette un bel po' a riabbassarle.",
	},
	["alc.victory.w39.low.001"] = {
		"È fatta, e i muri sono esattamente dov'erano. Sottoterra le vittorie sembrano più piccole.",
		"Silenzio, adesso. Il silenzio di quando in tanti stanno ad ascoltare.",
	},
	["alc.victory.w39.low.002"] = {
		"Stava di guardia o stava in gabbia? Avrei preferito saperlo prima.",
		"Aveva scelta, sul trovarsi qui? È una domanda che mi arriva un po' in ritardo.",
	},
	["alc.victory.w39.low.003"] = {
		"Quanto baccano. Se questa prigione ha un corpo di guardia, ci siamo appena presentati.",
		"Se quaggiù prendono nota dei disordini, stavolta gli serve una pagina intera.",
	},
	["alc.victory.w39.low.004"] = {
		"Sentenza emessa.",
		"Caso chiuso. E adesso pensiamo alla porta.",
		"L'udienza è tolta. Niente appello.",
	},
	["alc.victory.w39.low.005"] = {
		"Basta così. Qualunque fosse la condanna, finisce qui.",
		"Lasciate in pace chi è caduto. Dopo, non si appartiene più a nessun carceriere.",
	},
	["alc.victory.w39.low.006"] = {
		"apre un pugno, poi l'altro, e concede a ciascuno un momento.",
		"ascolta l'eco finché non le resta più dove andare.",
	},
	["alc.victory.w39.low.007"] = {
		"si scioglie il collo, e per prima cosa cerca con gli occhi la via del ritorno.",
		"studia il silenzio per un po', e non pare crederci del tutto.",
	},
	["bdp.attack.w39.raid.001"] = {
		"Giù, nella cella più fonda!",
		"Qui si chiude!",
	},
	["bdp.battle.w39.raid.001"] = {
		"Scegliti una cella!",
		"Siamo qui in visita. Non ci fermiamo.",
		"Io dietro le sbarre ci sto male. Largo!",
	},
	["bdp.battle.w39.raid.002"] = {
		"Calma. Qua sotto ti seppelliscono per molto meno.",
		"Nel fondo di una montagna, e con tutto questo baccano. Ottimo.",
	},
	["bdp.battle.w39.raid.003"] = {
		"Riposa. È ora da un pezzo.",
		"È troppo tempo che stai qui sotto. Faremo in fretta.",
	},
	["bdp.battle.w39.raid.004"] = {
		"si prepara all'urto, e il rumore corre via nel buio e ritorna più grande.",
		"con un solo sguardo fissa in mente la via d'uscita, poi si volta alla lotta.",
	},
	["bdp.encounter_end.w39.raid.001"] = {
		"{encounter}. È finita, e doveva finire un'era fa.",
		"Un momento di silenzio, prima. Poi, per carità, esultate.",
		"È finita con {encounter}. Se qui sotto c'era un debito, è saldato.",
	},
	["bdp.lowhp.w39.raid.001"] = {
		"In una prigione no! Dovunque, ma qui no!",
		"Qui dentro non mi ci tiene nessuno!",
	},
	["bdp.lowhp.w39.raid.002"] = {
		"In tanti si sono coricati qui. Io resto su.",
		"Occhi aperti. Ricorda come ti chiami. Occhi aperti.",
	},
	["bdp.muse.w39.raid.001"] = {
		"I druidi si coricavano in queste tane e dormivano per ere intere. Chissà per cosa avevano chiesto d'essere svegliati.",
		"Accanto a chi dormiva doveva pur restare seduto qualcuno, anni e anni. Su quel qualcuno non ho mai sentito una canzone.",
		"Coricarsi e fidarsi che dopo il mondo ci sia ancora. Io non gli affiderei nemmeno la borsa.",
	},
	["bdp.muse.w39.raid.002"] = {
		"La prigione più dura da tenere dev'essere quella in cui al carceriere dispiace.",
		"Questa prigione l'ha voluta la pietà, per come la capisco io. Ucciderlo no, lasciarlo andare nemmeno: così gli diedero gli anni.",
	},
	["bdp.muse.w39.raid.003"] = {
		"Diecimila anni al buio, per Illidan. Dopo i primi cento, chi veniva punito, ormai, e per che cosa?",
		"Provo a pensare a Illidan nel suo primo anno qui sotto, quando ancora avrà teso l'orecchio alla porta.",
	},
	["bdp.muse.w39.raid.004"] = {
		"si passa il pollice tutt'intorno al polso, là dove poggerebbe un ferro.",
		"tiene i gomiti stretti al corpo, come chi è in visita in una casa dove c'è un malato.",
	},
	["bdp.muse.w39.raid.005"] = {
		"Alla luce dei funghi abbiamo tutti una brutta cera. Tu un po' più degli altri, ma do la colpa ai funghi.",
		"I funghi non si toccano. I funghi non si assaggiano. E sto guardando una persona in particolare.",
	},
	["bdp.muse.w39.raid.006"] = {
		"Date a qualcuno una porta da sorvegliare, scordatevi di dire fino a quando, e il risultato è questo.",
		"Ma ai carcerieri è mai sceso qualcuno a dire che potevano andare a casa?",
	},
	["bdp.muse.w39.raid.007"] = {
		"Un luogo che tiene chiuso qualcuno tanto a lungo ne prende le abitudini: andare avanti e indietro, ascoltare, aspettare un errore.",
		"La pietra si consuma dove cammina un prigioniero. Con gli anni, il pavimento conosce quel passo meglio di un fratello.",
	},
	["bdp.muse.w39.raid.008"] = {
		"Vault of Chains. E pensare che a qualcuno sarà pure toccato l'inventario.",
		"Chi ha scelto il nome Vault of Chains non ci teneva proprio, ad avere ospiti.",
	},
	["bdp.muse.w39.raid.009"] = {
		"lascia a mezzo un discorso, tende l'orecchio, e dice il resto a voce bassa.",
		"cammina piano, poi ancora più piano, e non saprebbe dire per riguardo a chi.",
	},
	["bdp.subzone_enter.w39.raid.001"] = {
		"{subzone}. Per prima cosa cerco l'uscita, poi guardo il resto.",
		"{subzone}. Un nome che ha fatto in tempo a restare senza chi lo pronunciasse.",
		"E così siamo a {subzone}. Mi aspettavo più rumore.",
	},
	["bdp.threat.w39.raid.001"] = {
		"Posso aspettare. È un posto fatto apposta.",
		"Qui ci sono celle libere. Mi dispiacerebbe assegnartene una.",
	},
	["bdp.victory.w39.raid.001"] = {
		"Qualunque catena ci fosse, adesso è sciolta. Mi piace crederlo.",
		"Silenzio. Qui il silenzio era la pena, così dico qualcosa, una cosa qualsiasi, ad alta voce.",
		"Finita. In tutti quegli anni, un giorno buono per chiuderla con dolcezza doveva pur esserci.",
	},
	["bdp.victory.w39.raid.002"] = {
		"Ecco. Pena scontata.",
		"Scarcerazione immediata, senza condizioni.",
	},
	["bdp.victory.w39.raid.003"] = {
		"aspetta che l'eco abbia finito, quasi per educazione.",
		"si scioglie le dita a una a una, con l'orecchio teso verso il buio.",
	},
	["bmh.attack.w39.high.001"] = {
		"Per questa, odiami pure!",
		"Basta! Lascia andare!",
	},
	["bmh.battle.w39.high.001"] = {
		"Io preferirei parlare. Tu no?",
		"Ascoltami! Per favore!",
		"Qui non deve cadere nessuno! Nessuno!",
	},
	["bmh.battle.w39.high.002"] = {
		"Se qui c'è qualcosa da guarire, non sarà nel prossimo minuto.",
		"Alla svelta, allora. È più gentile.",
	},
	["bmh.battle.w39.high.003"] = {
		"mostra prima il palmo aperto. Solo dopo, l'altra mano.",
		"chiede scusa a voce alta, e comincia.",
	},
	["bmh.battle.w39.high.004"] = {
		"Malattia o no, di qui non si passa.",
		"Pietà ne ho. Pazienza, no.",
	},
	["bmh.encounter_end.w39.high.001"] = {
		"Per {encounter} è finita. Giù il cappello, chi ce l'ha.",
		"È fatta. Speravo di sentirmi meglio.",
		"Ora basta, {encounter}. Riposa.",
	},
	["bmh.lowhp.w39.high.001"] = {
		"Non reggo! Amici!",
		"Aiuto! Per orgoglio non lo dirò due volte!",
	},
	["bmh.lowhp.w39.high.002"] = {
		"Pensa a una cosa semplice. Il pane. Bene. Adesso muoviti.",
		"Mi scappano i pensieri. Tieni i più piccoli: piede destro, piede sinistro, spostati.",
	},
	["bmh.muse.w39.high.001"] = {
		"Nella mia via c'era un uomo che non riconosceva più sua figlia. Lei continuava ad apparecchiare per lui. Ripenso a lei, qui tra i furbolg.",
		"Una mente malata, in una casa, è un dolore. Quando si ammala la casa intera, chi resta ad accorgersene?",
		"I Blackmaw lo sanno, che in loro qualcosa si è guastato? Non so quale risposta mi farebbe meno male.",
	},
	["bmh.muse.w39.high.002"] = {
		"Forse una cura esiste. Forse qualcuno di paziente la troverà l'anno prossimo, e io dovrò ricordarmi che qui siamo passati prima noi.",
		"Qualcuno di più saggio sarebbe venuto dai Blackmaw con delle erbe e tanto tempo. Io avevo fretta.",
	},
	["bmh.muse.w39.high.003"] = {
		"comincia a dire qualcosa di duro sui furbolg, e finisce per dirne soltanto il nome.",
		"trova una voce bassa e piana, e la mantiene: quella che si usa nelle case dove c'è un malato.",
	},
	["bmh.muse.w39.high.004"] = {
		"Blackmaw Grove, Festering Grotto, Defiled Peak. Messi in quest'ordine, i nomi raccontano il decorso di una malattia.",
		"Qualcuno ha voluto bene a quella cima, prima che diventasse il Defiled Peak. Chissà come la chiamava.",
		"Da piccoli, ogni grotta è un regno. Poi qualcuno ha dovuto chiamare questa Festering Grotto.",
	},
	["bmh.muse.w39.high.005"] = {
		"Con questi furbolg, un tempo, si ragionava. Ripetetevelo, ogni tanto. Io lo faccio.",
		"Se un giorno la testa mi va così, prima parlatemi. Promettetelo. Prima parlatemi.",
	},
	["bmh.muse.w39.high.006"] = {
		"Festering Grotto. Vorrei dire due parole a chi ha pensato che valesse la visita.",
		"Non ho toccato niente, e mi laverei lo stesso.",
		"Una sola regola, per le grotte che marciscono: se sembra morbido, non si tocca.",
	},
	["bmh.muse.w39.high.007"] = {
		"si esamina i palmi, poi i dorsi, e non è {g:contento|contenta} di nessuno dei due lati.",
		"prova a ricordare tutto ciò che ha toccato di recente, e smette presto, di proposito.",
	},
	["bmh.muse.w39.high.008"] = {
		"Per i Blackmaw cerco qualcuno con cui prendermela, e trovo soltanto malati.",
		"Una gente intera ha disimparato a parlare coi vicini. Conosco villaggi che ci sono riusciti in ottima salute.",
	},
	["bmh.subzone_enter.w39.high.001"] = {
		"{subzone}. Con delicatezza. Forse qui, prima, qualcuno è stato felice.",
		"Eccoci a {subzone}. Mi aspettavo di peggio, e un po' me ne vergogno.",
		"Guardiamo bene {subzone}. Un giorno un furbolg tornato in sé potrebbe chiedermi che cosa restava.",
	},
	["bmh.threat.w39.high.001"] = {
		"In questo posto provo pena per tutti. Non farmela passare.",
		"Un passo indietro, finché mi avanza un po' di pietà.",
	},
	["bmh.victory.w39.high.001"] = {
		"Abbattere, dice la gente, come si dice dei muri. Coi muri è più semplice.",
		"Era una malattia, o solo qualcuno sulla nostra strada? La domanda me la porto fuori.",
		"Questa, alla locanda, non la racconto.",
	},
	["bmh.victory.w39.high.002"] = {
		"Niente trofei. Si lascia tutto com'è.",
		"Uno di voi dica qualcosa di gentile. Una cosa qualsiasi. Io le ho finite.",
	},
	["bmh.victory.w39.high.003"] = {
		"resta {g:piegato|piegata} in due, le mani sulle cosce, finché non passa.",
		"si sistema le maniche con molta cura, e più a lungo di quanto serva a delle maniche.",
	},
	["dsi.attack.w39.raid.001"] = {
		"Tornatene in acqua!",
		"Via da questa riva!",
	},
	["dsi.battle.w39.raid.001"] = {
		"Si tiene qui! Si tiene!",
		"Serrate! Niente buchi!",
	},
	["dsi.battle.w39.raid.002"] = {
		"Vai a discuterne con le onde!",
		"Spero che tu sappia nuotare!",
	},
	["dsi.battle.w39.raid.003"] = {
		"Perdonate il baccano, voi che riposate qui.",
		"Prima trova gli altri. Il coraggio, dopo.",
	},
	["dsi.battle.w39.raid.004"] = {
		"pianta i piedi dove altri hanno pregato, e tiene.",
		"chiama gli altri a gran voce, e non aspetta risposta.",
	},
	["dsi.encounter_end.w39.raid.001"] = {
		"{encounter}: fatta! Tutti ai vostri posti!",
		"È finita! Esultate correndo!",
		"Chiusa anche questa! Chi è rimasto a tenere?",
	},
	["dsi.lowhp.w39.raid.001"] = {
		"Qui! Da questa parte! Presto!",
		"Brutto colpo! Ma tengo!",
		"Non mollate il posto, nemmeno se cado io!",
	},
	["dsi.muse.w39.raid.001"] = {
		"Qui si veniva a pregare. Adesso ci gridiamo sopra gli ordini.",
		"Terra sacra, e noi che la calpestiamo a passo di marcia.",
		"Spero che gli spiriti distinguano la fretta dalla mancanza di rispetto.",
	},
	["dsi.muse.w39.raid.002"] = {
		"Il guaio delle isole è tutto quel mare in mezzo.",
		"Chi ha pensato questa guerra non sa nuotare.",
		"Tanta acqua da passare, per così poca terra.",
	},
	["dsi.muse.w39.raid.003"] = {
		"Due eserciti vogliono queste isole. Alle isole non l'ha chiesto nessuno.",
		"Quando sarà finita, a questo posto bisognerà chiedere scusa.",
	},
	["dsi.muse.w39.raid.004"] = {
		"Da che parte? No, l'altra sinistra!",
		"Chi resta a tenere? Voglio sentire un bel sì.",
		"Ho gridato a sinistra e mi avete dato retta. Adesso ho paura.",
	},
	["dsi.muse.w39.raid.005"] = {
		"Tenete da parte un po' di corsa per il ritorno.",
		"Niente giri per conto proprio. Sulle isole ci si perde in un attimo.",
	},
	["dsi.muse.w39.raid.006"] = {
		"sfiora la terra con due dita, poi si tocca la fronte.",
		"mormora una scusa alla terra, e si prepara a correrci sopra.",
	},
	["dsi.muse.w39.raid.007"] = {
		"indica da una parte, guarda dall'altra, e indica anche quella.",
		"stringe ogni cinghia due volte, poi ne cerca un'altra.",
	},
	["dsi.subzone_enter.w39.raid.001"] = {
		"{subzone}! Chi è di guardia? Nessuno?",
		"{subzone}. Testa bassa e gambe svelte.",
		"Tutti a {subzone}! Ah. Ci siamo già.",
	},
	["dsi.threat.w39.raid.001"] = {
		"Di mare ce n'è. Scegli una direzione.",
		"Via da queste isole. Lo chiedo una volta sola.",
	},
	["dsi.victory.w39.raid.001"] = {
		"Fatto! Adesso si corre!",
		"Non state lì a guardare! Via!",
		"Bene! E ora da che parte?",
	},
	["dsi.victory.w39.raid.002"] = {
		"Questa è vinta. Eppure qui mi viene da parlare piano.",
		"Una lotta su terra sacra. Non me ne vanterò.",
	},
	["dsi.victory.w39.raid.003"] = {
		"si raddrizza, si volta verso il rumore e va.",
		"si china a lisciare con la mano la terra calpestata.",
	},
	["hys.attack.w39.raid.001"] = {
		"Per il monte!",
		"Perdonami anche questa!",
		"Lascia andare questo posto!",
	},
	["hys.battle.w39.raid.001"] = {
		"Mi dispiace. Cominciamo.",
		"Questo monte ha sepolto abbastanza!",
		"Siamo qui per aiutare. Non complicare le cose!",
	},
	["hys.battle.w39.raid.002"] = {
		"Tutti insieme, e senza pestarmi i piedi!",
		"Allargatevi! Lasciate un po' di posto al monte!",
	},
	["hys.battle.w39.raid.003"] = {
		"Che sia breve. Altra pietà da offrire non ne resta.",
		"Mani, pensateci voi. Il dolore, dopo.",
	},
	["hys.battle.w39.raid.004"] = {
		"Scorda quanto è grande il monte. Guarda davanti.",
		"Troppo in alto per sentirmi coraggio addosso. Si combatte anche con la paura.",
	},
	["hys.battle.w39.raid.005"] = {
		"entra nella mischia senza un grido, come si va a un dovere che nessuno invidia.",
		"dice una parola sola, forse una scusa, e si fa sotto.",
	},
	["hys.encounter_end.w39.raid.001"] = {
		"{encounter}. Che sia un riposo, e non soltanto una fine.",
		"È fatta. Darei tutte le canzoni che ne faranno per essere {g:arrivato|arrivata} prima.",
	},
	["hys.encounter_end.w39.raid.002"] = {
		"{encounter} è in piedi, e noi a terra. Diciamocelo: non eravamo pronti.",
		"Tutti a terra, quanti siamo. Mi piacerebbe tanto dare la colpa alla salita.",
	},
	["hys.lowhp.w39.raid.001"] = {
		"Così vicino alla cima no!",
		"Copritemi! Non ho fatto tutta questa salita per niente!",
	},
	["hys.lowhp.w39.raid.002"] = {
		"C'è chi ha retto qui con meno. Reggi.",
		"Dunque è questo che si provava, su questi pendii. Resta su.",
		"Solo un altro poco. Una volta, quassù, la battaglia fu tutta lì: un altro poco.",
	},
	["hys.muse.w39.raid.001"] = {
		"I custodi di questo monte non sono mai stati nemici. Me lo ripeto perché lo sappiano anche le mani.",
		"Siamo qui per salvare proprio ciò che stiamo ferendo. Ho rigirato questa frase per tutta la salita, e un lato migliore non ce l'ha.",
		"Custodivano le terre selvagge prima che a qualcuno venisse in mente di ringraziarli. Se devo alzare la mano su di loro, almeno che non mi piaccia.",
	},
	["hys.muse.w39.raid.002"] = {
		"Tutta questa gente, e il monte ci riduce a briciole sulla tovaglia.",
		"Giù in basso eravamo un esercito. Quassù abbiamo preso a starci più vicino.",
	},
	["hys.muse.w39.raid.003"] = {
		"I morti di questo monte comprarono un po' di tempo con tutto quello che avevano. È bastato. Spero che qualcuno gliel'abbia detto.",
		"Tra chi salì a Hyjal c'era chi sapeva di servire soltanto a rallentare il nemico. E salì.",
		"Cerco di camminare come se quassù ogni palmo di terra fosse stato l'ultimo di qualcuno.",
	},
	["hys.muse.w39.raid.004"] = {
		"Dreambound. Legato al sogno, o in viaggio verso il sogno? Per chi ci sta sopra fa una certa differenza.",
		"Se a questa cima è legato un sogno, vorrei sapere di chi è. E se, sognando, tira calci.",
	},
	["hys.muse.w39.raid.005"] = {
		"Verdant Labyrinth. Voi restate dove vi vedo, io resto dove mi vedete, e ci perdiamo in compagnia.",
		"A sinistra dopo il verde, poi a destra dopo l'altro verde. Qualcuno sta prendendo appunti?",
	},
	["hys.muse.w39.raid.006"] = {
		"guarda in su, poi più in su, e perde il filo di quel che stava dicendo.",
		"sta un po' più {g:dritto|dritta} del solito, come in una sala dove siedono gli anziani.",
	},
	["hys.muse.w39.raid.007"] = {
		"Mi sono {g:offerto|offerta} io. È questo il guaio: non so con chi prendermela.",
		"Se la cima del mondo ha bisogno di una mano, si vede che è il nostro turno.",
	},
	["hys.muse.w39.raid.008"] = {
		"dice qualche parola, troppo piano perché si capisca se è una preghiera o una scusa.",
		"posa a terra il palmo aperto, e si rialza con la mano sporca di terriccio.",
		"lascia passare gli altri e si trattiene un poco, a tu per tu con la montagna.",
	},
	["hys.muse.w39.raid.009"] = {
		"Continuo a dire agli altri che sto benissimo. Nessuno me l'ha chiesto.",
		"Mi spaventa più farlo male che lasciarci la pelle. Dovrei preoccuparmi anche di questo.",
	},
	["hys.muse.w39.raid.010"] = {
		"controlla per la terza volta la stessa fibbia, la trova chiusa, e ci resta quasi male.",
		"offre in giro qualcosa pescato da una tasca, non trova clienti, e lo ripone con dignità.",
	},
	["hys.muse.w39.raid.011"] = {
		"Se uno di loro vi guarda come se la sapesse più lunga, pensate che un tempo era vero.",
		"Qualunque cosa sia entrata nei custodi, non ha chiesto permesso. Tenetelo a mente, quando avremo finito.",
		"Da questo monte, niente trofei. D'accordo?",
	},
	["hys.subzone_enter.w39.raid.001"] = {
		"{subzone}. Avevo in serbo qualcosa di solenne da dire, e mi è sfuggito.",
		"Siamo a {subzone}, allora. Mi sorprendo a chiedere permesso.",
	},
	["hys.subzone_enter.w39.raid.002"] = {
		"lascia che i discorsi si spengano alle soglie di {subzone}, ed entra dietro al silenzio.",
		"entrando a {subzone} si ferma di colpo, e chi viene dietro {g:gli|le} finisce addosso.",
	},
	["hys.threat.w39.raid.001"] = {
		"È lunga, la discesa. Io conosco una scorciatoia.",
		"La pazienza l'ho lasciata lungo la salita. A te tocca il resto.",
		"Su questo monte ci sono tombe. Passo leggero, o passo indietro.",
	},
	["hys.victory.w39.raid.001"] = {
		"È finita. Cerco il sollievo, e devo averlo perso da qualche parte lungo la salita.",
		"Se un tempo vegliava su questo monte, spero che il monte se ne ricordi.",
		"Fermare, abbiamo fermato. Avrei voluto tanto guarire.",
	},
	["hys.victory.w39.raid.002"] = {
		"Fatto. Chi manca? Chi manca alzi la mano.",
		"Bene. Che nessuno si sieda, o non ci rialziamo più.",
		"Il monte è dove l'abbiamo lasciato. Direi che è andata bene.",
	},
	["hys.victory.w39.raid.003"] = {
		"guarda la fine senza trionfo, e si volta in silenzio.",
		"fa il giro degli altri: qui una parola, là una mano sul braccio.",
	},
	["hys.victory.w39.raid.004"] = {
		"Piano, adesso. Questa era casa di qualcuno.",
		"Niente grida di gioia. Stavolta no.",
	},
	["shp.attack.w39.high.001"] = {
		"Questa mettila a catalogo!",
		"Tienila per la collezione!",
	},
	["shp.battle.w39.high.001"] = {
		"Attenzione, qui è tutto di qualcuno!",
		"Non si calpesta il prato!",
		"Scrivetelo: esemplare difficile da catturare!",
	},
	["shp.battle.w39.high.002"] = {
		"Forse ci osservano. Cerchiamo di fare bella figura.",
		"Occhio al catrame. Il catrame non parteggia.",
	},
	["shp.battle.w39.high.003"] = {
		"Chi ha progettato questo posto non aveva previsto me.",
		"La meraviglia dopo. Prima i piedi.",
	},
	["shp.battle.w39.high.004"] = {
		"abbandona le buone maniere tutte in una volta.",
		"sceglie un pezzetto di terra, lo adotta, e ha tutta l'intenzione di tenerselo.",
	},
	["shp.encounter_end.w39.high.001"] = {
		"Per {encounter} è finita. C'è chi provvede a rimpiazzare, o lasciamo due righe?",
		"Fatto. E adesso svelti, prima che se ne accorga il giardiniere.",
		"E con {encounter} abbiamo chiuso. Avevo pronto un discorso, ma l'ho consumato urlando.",
	},
	["shp.lowhp.w39.high.001"] = {
		"Mi rifiuto di diventare un fossile.",
		"Su. Nessuno mi metterà sotto vetro con una data sul cartellino.",
	},
	["shp.lowhp.w39.high.002"] = {
		"si stringe un polso perché smetta di tremare, e resta.",
		"cede terreno a denti stretti, una mano tesa verso niente di preciso.",
	},
	["shp.muse.w39.high.001"] = {
		"Verdant Plains, Crystalline Highlands, Botanical Grounds. La terra selvaggia non porta nomi così. I giardini sì.",
		"Mi viene sempre da chiedere permesso, e non so a chi. In questo giardino è la cosa che mi turba di più.",
		"Chi ha disposto tutto questo non ha lasciato firme, che io sappia. Modestia, forse, o la certezza che nessun ospite avrebbe osato chiedere.",
	},
	["shp.muse.w39.high.002"] = {
		"Anche voi avete la sensazione che vi stiano prendendo le misure?",
		"Schiena dritta. Se finiamo in una collezione, voglio un'etichetta come si deve.",
		"Se l'esemplare sono io, per favore annotate che ero una persona educata.",
	},
	["shp.muse.w39.high.003"] = {
		"Non ricordavo di saper guardare e basta. Sono passati anni. Avevo sempre da rendermi utile.",
		"Un tempo disegnavo lucertoloni dappertutto, e mi dicevano di disegnare cose vere. Vorrei averli qui adesso, quei signori.",
	},
	["shp.muse.w39.high.004"] = {
		"si raddrizza un polsino, poi l'altro, come chi è ospite in una casa troppo ordinata.",
		"cammina in punta di piedi per un bel tratto prima di accorgersene, poi riprende il passo normale con estrema attenzione.",
	},
	["shp.muse.w39.high.005"] = {
		"Lost Tar Pits. Ma come si fa a perdere una fossa di catrame? Di solito è lei che fa sparire te.",
		"Se finisco nel catrame, prima mi tirate fuori e poi ridete.",
	},
	["shp.muse.w39.high.006"] = {
		"L'ordine è riposante, finché non ti chiedi che fine fa ciò che non ci sta. Io, il posto giusto, non l'ho mai avuto per molto.",
		"Di erbacce ne ho strappate tante, senza mai chiedere loro niente. Qui dentro non so bene da che parte della mano mi trovo.",
		"Là fuori Un'Goro divora tutto ciò che si ferma. Qui qualcuno ha rifilato i bordi. Non saprei dire che cosa mi spaventa di più.",
	},
	["shp.muse.w39.high.007"] = {
		"Un vecchio cacciatore di pelli mi ha giurato che questo è un vivaio. Di cosa, non l'ha voluto dire.",
		"Secondo una botanica che conosco, altro che giardino: è una dispensa. Era un brutto periodo, per lei.",
	},
	["shp.muse.w39.high.008"] = {
		"si ferma davanti a qualcosa di bello e, per una volta, non cerca dove sia il trucco.",
		"avvicina la mano a un cristallo senza toccarlo, come si fa con una candela accesa da altri.",
	},
	["shp.subzone_enter.w39.high.001"] = {
		"entra in {subzone} coi gomiti stretti, come un ospite in mezzo alle porcellane.",
		"arriva a {subzone} a passo lento, e per una volta dimentica di guardare dove mette i piedi.",
		"giunge a {subzone}, guarda in alto, guarda in basso, e dice una cosa breve nella lingua dell'infanzia.",
	},
	["shp.threat.w39.high.001"] = {
		"Levati, o ti poto.",
		"Qui ogni cosa ha il suo posto. Il tuo te lo trovo io.",
	},
	["shp.victory.w39.high.001"] = {
		"Se siamo l'esperimento di qualcuno, spero che il risultato fosse quello giusto.",
		"Forse ho calpestato un giardino non mio, e mi pesa più di tutto il resto.",
		"Vinciamo, e io di che mi preoccupo? Delle aiuole. Sto diventando una pasta di persona.",
	},
	["shp.victory.w39.high.002"] = {
		"Se passa il padrone di casa: era già così quando siamo arrivati.",
		"E adesso nessuno si appoggi a niente. Abbiamo già disturbato abbastanza.",
	},
	["shp.victory.w39.high.003"] = {
		"Forse anche quello aveva il suo posto nel disegno. Adesso c'è un vuoto, e l'abbiamo fatto noi.",
		"Tanto da guardare, e per un pezzo ho visto solo un nemico. Che spreco di occhi.",
	},
]==])
