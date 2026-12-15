-- Italian texts of the regional pack eastern_alterac (content wave W03). The rules are in AzerothUnspoken_EasternKingdoms/Alterac.lua.
local AU = AzerothUnspoken

AU:RegisterRegionalTexts("alteracmountains", "itIT", "eastern_alterac", [==[
	["alt.a.battle.01"] = {
		"Mani gelate, caratteraccio. Fatti sotto.",
		"Non è posto da lunghe battaglie. Facciamola breve.",
		"Alterac ha seppellito gente migliore di te.",
	},
	["alt.a.battle.02"] = {
		"pianta i piedi nel terreno gelato mentre l'ogre avanza, enorme e urlante.",
		"si sposta di lato mentre l'ogre Crushridge avanza pesante, cercando un varco oltre quella mole.",
	},
	["alt.a.journey.01"] = {
		"Le colline restano alle spalle e la strada diventa roccia nuda. Alterac, dunque.",
		"Dal paese verde su verso il freddo. A ogni passo l'aria si fa più sottile e più cattiva.",
	},
	["alt.a.lowhp.01"] = {
		"Non qui. Nessuno mi troverebbe prima del disgelo.",
		"In piedi. Se non mi finisce il nemico, ci penserà il freddo.",
	},
	["alt.a.muse.01"] = {
		"Nella Seconda Guerra Alterac tradì l'Alleanza. Il regno non è sopravvissuto alla vergogna, e le montagne si sono tenute le rovine.",
		"Un re che patteggiò con l'Orda, e un regno che ne pagò il prezzo. Alterac è ciò che resta dopo un tradimento.",
		"Il regno dei Perenolde. Perfino le montagne sembrano tenersi alla larga da quel che ne rimane.",
	},
	["alt.a.muse.02"] = {
		"Il Syndicate rivuole Alterac. A guardarla, non sono {g:sicuro|sicura} che la voglia qualcun altro.",
		"Nobili eredi di Alterac, si fanno chiamare. Eredi di una rovina gelida e di un brutto nome.",
	},
	["alt.a.muse.03"] = {
		"Fa freddo quassù, così freddo che respirare sembra una fatica. Alle montagne non importa chi le rivendica.",
		"Roccia grigia, pendii bianchi e un'aria che trova ogni spiraglio nei miei vestiti.",
		"Quassù perfino i pini sembrano ingobbirsi per il freddo.",
	},
	["alt.a.muse.04"] = {
		"batte i piedi per scacciare il freddo dagli stivali e alza lo sguardo alle vette, bianche e indifferenti.",
		"si stringe il bavero mentre l'aria di montagna morde, e continua a salire.",
	},
	["alt.a.npc_meet.01"] = {
		"Qualcuno che ha del lavoro per me, così in alto nel freddo. Dev'essere un lavoro che nessun altro voleva.",
		"Un incarico offerto ad Alterac. So già che non sarà in un posto caldo.",
	},
	["alt.a.quest_complete.01"] = {
		"Fatto. Qualunque cosa marcisca su queste montagne, adesso marcisce un po' meno.",
		"Finito. Quassù anche una piccola vittoria va strappata al gelo.",
	},
	["alt.a.quest_complete.02"] = {
		"prende la ricompensa con le dita intorpidite e si soffia sulle mani prima di metterla via.",
		"intasca le monete e alza gli occhi alle vette grigie, come se lassù ci fosse altro lavoro ad aspettare.",
	},
	["alt.a.subzone_enter.01"] = {
		"si fa strada fra le rovine della vecchia capitale, dove torri spezzate si chinano su strade soffocate dalle macerie.",
		"passa sotto la porta crollata della città di Alterac, le pietre scolpite scheggiate e annerite.",
	},
	["alt.a.victory.01"] = {
		"Fatto. Il freddo torna a insinuarsi appena lo scontro finisce.",
		"Finita. Il fiato resta sospeso nell'aria, e nient'altro si muove.",
	},
	["alt.a.victory.02"] = {
		"I tuoi padroni fra le rovine possono contare un erede in meno.",
		"Ecco cosa resta della nobile casata di Alterac.",
	},
	["alt.h.battle.01"] = {
		"Quassù ogni scontro è anche uno scontro col freddo. Sbrighiamoci.",
		"Scendi da quel sasso e facciamola finita.",
		"Alterac è lontana da chiunque sentirebbe la tua mancanza.",
	},
	["alt.h.battle.02"] = {
		"Syndicate! Il tuo regno l'hai già perso. Ora perderai anche il resto.",
		"Pelliccia al collo e mani lunghe. Molto Alterac.",
	},
	["alt.h.journey.01"] = {
		"si lascia alle spalle le colline verdi e comincia a salire fra le montagne, dove la strada si stringe e l'aria si fa tagliente.",
		"risale l'ultimo tratto di strada verso l'alta montagna, e il freddo di Alterac l'accoglie come una porta chiusa.",
	},
	["alt.h.lowhp.01"] = {
		"Non su questa montagna. Fa troppo freddo per morire come si deve.",
		"Ah. Ci vuole ben altro, e il freddo lo sa.",
	},
	["alt.h.muse.01"] = {
		"Nella Seconda Guerra il re di Alterac tradì i propri alleati per l'Orda. Un traditore è un pessimo amico per chiunque.",
		"I nobili di Alterac hanno tradito tutti, una volta. Adesso derubano i viandanti su questi pendii e la chiamano una causa.",
		"Un regno che ha cambiato bandiera e ha perso tutto. Le montagne hanno l'aria accogliente quanto quella storia.",
	},
	["alt.h.muse.02"] = {
		"Laggiù, presso il Lordamere, Dalaran ha finalmente aperto la cupola. Metà è ancora da riparare, e ai maghi le visite non piacciono più di prima.",
		"Per anni, su quella riva, c'era soltanto una cupola viola. Adesso ci sono mura e tetti, e maghi degli umani che non vogliono visite.",
	},
	["alt.h.muse.03"] = {
		"Ogni grotta quassù ha il suo yeti, ogni rovina il suo ogre, ogni villaggio il suo ladro. Alterac affitta tutto.",
		"Freddo, ripido e pieno di ogre. Chi ha tracciato i confini di Alterac non ha fatto un favore a nessuno.",
		"Belle montagne, viste da lontano. Da vicino mordono.",
	},
	["alt.h.muse.04"] = {
		"soffia fuori una nuvola bianca e strizza gli occhi verso le vette frastagliate.",
		"si fa strada con cautela sulla roccia grigia e scivolosa, gli occhi sulla cresta più in alto.",
	},
	["alt.h.npc_meet.01"] = {
		"Fin quassù per vendere? O è coraggio, o sono prezzi molto alti.",
		"Qualcosa di caldo in quella bisaccia? Pago prezzi di montagna.",
	},
	["alt.h.quest_complete.01"] = {
		"Fatto. Festeggerei, ma ho le mani troppo gelate per reggere un boccale.",
		"Finito. Alterac può tenersi il resto dei suoi guai.",
	},
	["alt.h.quest_complete.02"] = {
		"Fatto, e con la paga in tasca. Su queste montagne prendo qualunque calore trovi, anche quello delle monete.",
		"Un altro nodo di Alterac sciolto. Alle montagne ne restano parecchi.",
	},
	["alt.h.subzone_enter.01"] = {
		"Un'altra piega di queste montagne, un altro tratto di roccia che mi vuole via.",
		"Rocce diverse, stesso freddo. Qui vicino, qualcosa osserva dalle rocce.",
	},
	["alt.h.victory.01"] = {
		"si raddrizza nell'aria sottile, il fiato che fuma, e ascolta l'eco spegnersi fra le vette.",
		"si scrolla la brina dalle maniche e si guarda intorno in cerca di qualcos'altro che abbia voglia di battersi.",
	},
	["alt.h.victory.02"] = {
		"Un Crushridge in meno. La montagna sembra già più leggera.",
		"Tanto rumore, tanta stazza, e adesso a terra. Gli ogre sono fatti così.",
	},
	["dal.muse.pl1.001"] = {
		"Una città di maghi, e i lavori vanno a rilento lo stesso. Mi consola.",
		"Come si ripara una città così? Qualcuno avrà un elenco. Non vorrei vedere quanto è lungo.",
	},
	["dal.muse.pl1.002"] = {
		"Dalaran è crollata una volta, tutta insieme, ed eccola che si rialza. La testardaggine dev'essere una scuola di magia.",
		"Qui leggono tutti più in fretta di me. Si sente.",
	},
	["dal.muse.pl1.003"] = {
		"Attenzione a dove ci si appoggia. In questa città potrebbe reggere un incantesimo.",
		"Guardo soltanto. Guardare si paga?",
	},
	["dal.zone.pl1.001"] = {
		"Dalaran. Tanto tempo sotto una cupola, e quello che le serviva erano i muratori.",
		"Dalaran, a cupola aperta. Mi viene da pulirmi le scarpe.",
	},
	["dal.zone.pl1.002"] = {
		"alza gli occhi per abitudine in cerca di una cupola viola, e fra sé e il cielo non trova più niente.",
		"osserva i muri riparati di Dalaran, e quelli ancora da riparare, e tiene le mani bene in vista.",
	},
	["dal.battle.w39.city.001"] = {
		"Attenzione all'impalcatura!",
		"Sbrighiamoci, prima che facciano la predica a tutti e due!",
	},
	["dal.battle.w39.city.002"] = {
		"Città sbagliata. Persona sbagliata.",
		"In queste strade ci sono passati i demoni! E tu chi saresti?",
	},
	["dal.battle.w39.city.003"] = {
		"Quel selciato era nuovo!",
		"Quel che rompiamo lo paghi tu!",
	},
	["dal.battle.w39.city.004"] = {
		"Questo scrivitelo!",
		"Ecco il capitolo che manca nei libri!",
		"Questo non l'ho studiato. L'ho solo fatto tante volte.",
	},
	["dal.battle.w39.city.005"] = {
		"Troppo rumore. A Dalaran anche i guai dovrebbero parlare piano.",
		"Su questa faccenda ogni finestra avrà un'opinione.",
	},
	["dal.battle.w39.city.006"] = {
		"Qui è già caduto abbastanza. Non sarò io ad aggiungere altro.",
		"In questa città un tempo si è corso senza sapere dove. Io resto dove sono.",
	},
	["dal.battle.w39.city.007"] = {
		"Ci sarà una regola, su questo. Tra poco la saprò.",
		"Dopo vorranno sapere chi ha cominciato. Conviene che mi venga in mente qualcosa.",
	},
	["dal.battle.w39.city.008"] = {
		"stringe i denti, e intanto prepara le scuse.",
		"fa una smorfia per il baccano, e poi ne aggiunge parecchio.",
		"si fa un po' di spazio col piede, con educazione. L'educazione finisce lì.",
	},
	["dal.battle.w39.city.009"] = {
		"pianta i piedi a Dalaran come se qualcuno avesse detto di andarsene.",
		"non dice una parola, e quel silenzio riempie tutta la strada.",
	},
	["dal.battle.w39.city.010"] = {
		"E dire che mi comportavo così bene!",
		"Mi hanno appena fatto entrare, e tu mi fai questo!",
	},
	["dal.battle.w39.city.011"] = {
		"In questa città ci sono bambini. Che resti qui. Che resti su di me.",
		"Avevo promesso che non avrei dato problemi. E ci credevo.",
	},
	["dal.battle.w39.city.012"] = {
		"cerca con gli occhi qualcosa che non sia fresco di riparazione, e si batte lì accanto.",
		"ci dà dentro, con ogni riguardo per la muratura e nessuno per il chiasso.",
		"borbotta qualcosa sugli ospiti, e smette di esserlo.",
	},
	["dal.lowhp.w39.city.001"] = {
		"Quei famosi incantesimi? Quando volete!",
		"C'è un guaritore, o solo teorie?",
	},
	["dal.lowhp.w39.city.002"] = {
		"Non cadere qui. Ci farebbero uno studio.",
		"Se vado giù adesso, farò da esempio per anni.",
	},
	["dal.lowhp.w39.city.003"] = {
		"Ecco quanto può farsi piccola una grande città. Larga come il mio prossimo errore.",
		"La paura legge più svelta di me. È già alla fine.",
	},
	["dal.lowhp.w39.city.004"] = {
		"Dalaran si è rialzata! Mi rialzo anch'io!",
		"Per entrare ho dovuto chiedere! Adesso non mi butta fuori nessuno!",
		"Non posso reggere. E reggo!",
	},
	["dal.lowhp.w39.city.005"] = {
		"cede una pietra del selciato, e la successiva la nega.",
		"trema dalle mani in su, e non molla la presa.",
	},
	["dal.muse.w39.city.001"] = {
		"Qui mi guardano come chi legge per primo l'ultimo capitolo. Fate pure: la parte in mezzo non vi aiuterà.",
		"Le guardie di Dalaran mi leggono da cima a fondo. Prima o poi qualcuna correggerà l'ortografia.",
	},
	["dal.muse.w39.city.002"] = {
		"Undici regole finora, e le ho imparate tutte infrangendole. La dodicesima preferirei saperla per sentito dire.",
		"In questa città una regola te la spiegano quando ormai l'hai scavalcata.",
		"Ho cominciato a chiedere scusa in anticipo. Risparmio la strada a chi verrebbe a pretenderlo.",
	},
	["dal.muse.w39.city.003"] = {
		"Qualcuno qui è morto a metà di una frase. Continuo a pensare a chi ne aspettava la fine.",
		"La Terza Guerra ha svuotato queste strade. Chi è tornato a ricostruirle saprà ancora di chi era ogni soglia.",
	},
	["dal.muse.w39.city.004"] = {
		"Quanti libri se ne sono andati con la caduta di Dalaran? Io ne ho perso uno solo, con un nome scritto dentro, e lo cerco ancora sugli scaffali degli altri.",
		"Un muro lo rifai dal disegno. Per un libro bruciato serve chi se lo ricordi, e la gente ricorda i pezzi belli e il resto lo inventa.",
	},
	["dal.muse.w39.city.005"] = {
		"A Dalaran ci sarà gente che sta da quarant'anni sulla stessa domanda. Il mio primato è un pomeriggio, con una pausa a metà.",
		"Agli studiosi invidio una cosa sola: quando dicono di non sapere, sembra che se lo siano meritato.",
	},
	["dal.muse.w39.city.006"] = {
		"La rifanno com'era, o come avrebbe dovuto essere? Io il primo anno l'avrei perso tutto in quella lite.",
		"A una città intera tocca la bella copia. Avrei un paio di decisioni mie da allegare ai progetti.",
		"Fosse per me, sposterei una scala e giurerei a tutti che è sempre stata lì.",
	},
	["dal.muse.w39.city.007"] = {
		"Non credo che un mago possa sentire quello che penso. Però lo penso a bassa voce.",
		"Ho pensato apposta una cosa molto villana sugli arcimaghi, per vedere chi si girava. Niente. Un po' mi dispiace.",
		"Da un'ora penso soltanto alle carote, nel caso qualcuno ascolti. È più faticoso di quanto sembri.",
	},
	["dal.muse.w39.city.008"] = {
		"La cupola teneva il mondo fuori da Dalaran, e loro dentro, gli uni con gli altri. Chissà quale delle due è stata più dura.",
		"Anni al chiuso con le stesse facce, lo stesso lutto e le stesse quattro battute. Io avrei aperto per le battute.",
	},
	["dal.muse.w39.city.009"] = {
		"Quella schiena dritta la conosco. Si sta così quando la casa non c'è più e i vicini guardano.",
		"L'orgoglio l'hanno riparato prima delle mura. Nel mio piccolo l'ho fatto anch'io, e mi è costato un paio di amici.",
	},
	["dal.muse.w39.city.010"] = {
		"si raddrizza, sbaglia postura, si raddrizza in un altro modo, e alla fine ha una faccia colpevole su una schiena impeccabile.",
		"muove le labbra senza voce, e prova la risposta a una domanda che le guardie di Dalaran non hanno fatto.",
	},
	["dal.muse.w39.city.011"] = {
		"strofina lo sporco di un palmo con l'altro, e ci guadagna due mani sporche.",
		"compita sottovoce una parola lunga, arriva a metà, e torna indietro a prendere la rincorsa.",
	},
	["dal.muse.w39.city.012"] = {
		"tace, come si tace dove un tempo si sono chiamati tanti nomi e non ha risposto nessuno.",
		"china appena il capo, per una città intera di sconosciuti.",
	},
	["dal.muse.w39.city.013"] = {
		"si acciglia su una domanda degna di un mago, la migliora due volte, e si accorge che ormai è un'altra domanda.",
		"tiene fermo fermo un pensiero del tutto normale, caso mai qualcuno volesse controllarlo.",
	},
	["dal.muse.w39.city.014"] = {
		"abbassa la voce senza accorgersene, come si fa accanto a chi sta guarendo.",
		"si rimbocca le maniche fino al gomito, per abitudine, come se Dalaran potesse passare anche a {g:lui|lei} una pietra da portare.",
	},
	["dal.muse.w39.city.015"] = {
		"Una domanda, se fossero gratis: un incantesimo che manca il bersaglio, poi dove va?",
		"Chiedi a un mago se una cosa è sicura, e conta quanto ci mette a rispondere.",
		"Se qui chiedere non costasse nulla, vorrei sapere che cosa sono così certi che toccherò.",
	},
	["dal.muse.w39.city.016"] = {
		"Della magia mi fido come di un ponte: prima vorrei scambiare due parole con chi l'ha collaudato.",
		"Quando uno studioso dice che non c'è alcun pericolo, io guardo dietro cosa si sono messi gli altri.",
	},
	["dal.muse.w39.city.017"] = {
		"A Dalaran crederei a tutto. Perfino a un incantesimo steso ad asciugare tra due finestre, e a chi mi sgrida perché ci passo sotto.",
		"Non chiedetemi che cosa c'è di strano in questa città. Ormai non distinguo più i lavori dagli esperimenti.",
	},
	["dal.muse.w39.city.018"] = {
		"Chi divide le macerie, qui, le divide per strada. In una di quelle strade, secondo me, ci abitava.",
		"Io avrei confuso due case già al secondo carro. In questa città c'è chi sta molto attento a non farlo.",
	},
	["dal.muse.w39.city.019"] = {
		"Guardate pure. Mi ha squadrato gente più istruita di voi, e si sbagliava lo stesso.",
		"Io, una spia? Una spia avrebbe le maniche più pulite, e qualche idea di dove portano le scale.",
	},
	["dal.muse.w39.city.020"] = {
		"Perché hanno aperto? Scommetto su una cosa da poco. Qualcuno è sceso a guardare la farina, è risalito e non ha detto niente.",
		"I portoni si aprono per motivi semplici. O l'orgoglio o l'olio per le lampade: secondo me qualcuno, qui, ha fatto due conti.",
	},
	["dal.muse.w39.city.021"] = {
		"Facevo comodo, e mi hanno lasciato entrare. Mi chiedo come mi chiamerebbero il giorno che non servo a niente.",
		"Essere utili è un benvenuto magro. Però ci ho campato anche altrove, e si conserva bene.",
	},
	["dal.muse.w39.city.022"] = {
		"Nella Seconda Guerra Dalaran marciò con l'Alleanza. Le sue guardie se lo ricordano come ci si ricorda di un prestito.",
		"C'è stata una guerra in cui Dalaran e l'Alleanza seppellirono i morti fianco a fianco. Dovrebbe valere più di un cenno. Forse di più non possono dare.",
	},
	["dal.muse.w39.city.023"] = {
		"Ho fatto spuntare una moneta dall'orecchio di un bambino, in una città di maghi. Mi ha guardato con tanta bontà che quasi gli chiedevo scusa.",
		"Una ragazzina di qui mi ha spiegato perché ero nel posto sbagliato. Con tanto di disegno. Aveva ragione lei.",
	},
	["dal.muse.w39.city.024"] = {
		"si sistema il colletto, da ospite dell'ultimo momento a cui hanno detto che esiste un elenco.",
		"prova un'espressione da persona istruita, la trova pesante, e torna a quella di tutti i giorni.",
	},
	["dal.muse.w39.city.025"] = {
		"Entrare, sì. Accomodarmi, no. Sulla differenza sono stati chiarissimi.",
		"Prima mi sospettavano, adesso non mi vedono. A Dalaran, mi dicono, per una promozione così di solito ci vuole un anno.",
		"Mi hanno fatto un cenno. Tutti e due. Uno forse si stava sgranchendo il collo.",
	},
	["dal.muse.w39.city.026"] = {
		"Una volta ho sentito due studiosi urlare per strada per una parola. Piccola, anche. Avrei pagato per sapere chi era in vantaggio.",
		"Litigano perché sono arrabbiati, o si salutano così? Io dico buongiorno, e non funziona.",
		"Due sapienti, una strada, nessun accordo. Ho detto che forse avevano ragione entrambi. Adesso su di me sono d'accordo.",
	},
	["dal.npc_meet.w39.city.001"] = {
		"Questa guardia continua a osservarmi. Chissà chi è passato, l'ultima volta, e a chi hanno dato la colpa.",
		"Dev'essere pesante, fare la guardia a una cosa già perduta una volta. Risponderò a tutto quello che mi chiede.",
	},
	["dal.npc_meet.w39.city.002"] = {
		"Se brilla, non chiedo quanto costa. Se ronza, non chiedo proprio niente.",
		"Volevo solo sapere il prezzo. Sento arrivare una teoria.",
	},
	["dal.npc_meet.w39.city.003"] = {
		"Una stanza in cui niente cambi forma, se c'è.",
		"C'è qualcosa che non devo toccare? Comincia dalla peggiore.",
	},
	["dal.npc_meet.w39.city.004"] = {
		"Insegnami come a chi è duro di testa. Mi offendo dopo.",
		"Spiegalo una volta per i sapienti, e poi una volta per me.",
	},
	["dal.npc_meet.w39.city.005"] = {
		"ascolta con tutta la faccia, comprese le parti che non hanno capito.",
		"lascia passare le parole lunghe, e annuisce con convinzione su quelle corte.",
	},
	["dal.quest_complete.w39.city.001"] = {
		"Finora nessuno ha trovato un errore. A Dalaran credo che equivalga a un applauso.",
		"Finito. Un solo lavoro in mezzo a gente orgogliosa, e l'orgoglio l'ho preso come un raffreddore.",
	},
	["dal.quest_complete.w39.city.002"] = {
		"Una piccola cosa è come dovrebbe essere, e c'è di mezzo la mia mano. Questa me la tengo.",
		"Dopo tutto quello che è crollato qui, restava da fare anche una cosa da poco, ed è fatta. Mi consola.",
		"Nei loro libri non ci finirà. Ma io so dov'è.",
	},
	["dal.quest_complete.w39.city.003"] = {
		"Il lavoro era la metà facile. Per capire che cosa volessero ho dato fondo a tutto il resto.",
		"È fatta, e avrò capito due parole su tre. La terza, magari, era quella importante.",
	},
	["dal.quest_complete.w39.city.004"] = {
		"Fatto. E ho chiesto perché solo due volte.",
		"Ecco. Chi vuole controllare si metta in fila, con ordine.",
		"Finito, e senza nemmeno una nota in fondo.",
	},
	["dal.quest_complete.w39.city.005"] = {
		"Le mani sono sporche e il lavoro è finito. Una cosa senza l'altra non si può ordinare.",
		"Sistemato. Chi l'ha chiesto può tornare a guardarmi dall'alto in basso.",
	},
	["dal.quest_complete.w39.city.006"] = {
		"depenna l'incarico da un elenco tenuto a mente, e ricontrolla due volte, visto che siamo a Dalaran.",
		"aspetta un poco, caso mai a Dalaran i lavori finiti prevedano un esame.",
	},
	["dal.quest_complete.w39.city.007"] = {
		"a lavoro finito raddrizza la schiena, e per un momento non è meno {g:orgoglioso|orgogliosa} di chiunque altro a Dalaran.",
		"lascia le mani aperte e inoperose, come i muratori quando il muro finalmente regge.",
	},
	["dal.quest_complete.w39.city.008"] = {
		"Un favore in più sul mio piatto della bilancia. Mi piacerebbe credere che ho smesso di pesare.",
		"A Dalaran ogni lavoro finito mi frutta qualche parola di conversazione. Ormai siamo quasi a una frase intera.",
	},
	["dal.quest_complete.w39.city.009"] = {
		"Anche questa è fatta. Posso restare fino a cena?",
		"Ancora uno così e dovranno imparare come mi chiamo.",
		"Finito. Su, ditelo: pensavate che avrei rotto qualcosa.",
	},
	["dal.victory.w39.city.001"] = {
		"A chi si denuncia una cosa così? E si bussa?",
		"Se c'è una multa, vorrei che me la leggessero piano.",
	},
	["dal.victory.w39.city.002"] = {
		"Una cosa va detta di Dalaran: rimbomba.",
		"Quella crepa c'era già. Ci tengo che sia chiaro.",
		"Prima che me lo chiedano: è stato breve, è stato rumoroso, e preferirei non tornarci sopra.",
	},
	["dal.victory.w39.city.003"] = {
		"Di queste cose la città ne ha avute abbastanza. Adesso un po' di silenzio.",
		"Fatto. E nessun muro ci ha rimesso.",
	},
	["dal.victory.w39.city.004"] = {
		"Il primo pensiero è andato al selciato. Che cosa mi ha fatto, questa città?",
		"Prima lo scontro, poi le domande. Per lo scontro avevo studiato di più.",
		"Sto già componendo la mia versione. È corta, e ne esco con qualche centimetro in più.",
	},
	["dal.victory.w39.city.005"] = {
		"Anche questa è finita qui, a Dalaran. Spero che a nessuno tocchi scriverla in fondo a tutte le altre.",
		"Ho vinto. Qui una volta l'hanno detto anche i demoni. Su queste pietre la parola non ci sta bene.",
	},
	["dal.victory.w39.city.006"] = {
		"Uno studioso chiederebbe che cosa ho imparato. Che a sinistra ho i riflessi lenti. Lo sapevo.",
		"Non saprei spiegare come ho fatto. Qui, credo, è un'aggravante.",
	},
	["dal.victory.w39.city.007"] = {
		"controlla se la muratura ha danni nuovi, ne trova uno, e ci si mette davanti.",
		"si riordina i vestiti, poi i capelli, e per ultima la versione dei fatti.",
	},
	["dal.victory.w39.city.008"] = {
		"resta un momento con le braccia lungo i fianchi, in attesa che Dalaran torni agli affari suoi.",
		"col piede rimette a posto una pietra smossa, piano, e il piede lo lascia lì un po'.",
	},
	["dal.victory.w39.city.009"] = {
		"Dite che mi hanno provocato. Con una parola più lunga.",
		"E addio all'ospite discreto.",
	},
	["dal.victory.w39.city.010"] = {
		"Hanno fatto entrare chi sa fare questo. Credo che lo sapessero. Credo che sia il motivo.",
		"Speravo che mi aprissero per la compagnia. Pazienza. Questo almeno lo so fare.",
	},
	["dal.victory.w39.city.011"] = {
		"si ricompone in fretta, e prepara una faccia adatta alle guardie, se mai arrivassero.",
		"si ripulisce una manica, poi l'altra, e sembra quasi una persona da far entrare.",
	},
]==])
