-- Testi italiani del romanticismo attivo (ADR 0061, step R3). Le regole stanno in Data/RegistryRomance.lua, le risposte
-- di corteggiamento in Data/RomanceFlirts.lua. Il livello 1 è cortese, il 2 intimo e pudico (sfuma nel buio); niente
-- sui minori, niente che il gioco non mantenga, mai pubblico. {g:} si accorda al personaggio, {og:} all'NPC.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:AddTexts("itIT", {
	---------------------------------------------------------------------------
	-- the NPC welcomes a flirt
	---------------------------------------------------------------------------
	["rom.welcome.t1.n1"] = {
		"Ecco. Ho dimenticato cosa stavo per dire, e non mi dispiace affatto.",
		"Mi farai arrossire davanti a tutti. Continua pure, te lo concedo.",
		"Gentile, e inatteso. E adesso non riesco più a smettere di sorridere.",
	},
	["rom.welcome.t1.n2"] = {
		"Piano, piano: una giornata che va così rischia di diventare la mia preferita.",
		"Stamattina avevo una lunga lista di pensieri. Adesso non la trovo più.",
		"Ah! Hai più coraggio di tanti che passano di qui. E mi piace più di quanto dovrebbe.",
	},
	["rom.welcome.t1.n3"] = {
		"Mm. Me lo ricorderò quando la giornata si farà grigia, e servirà.",
		"Un'ora qualunque, e all'improvviso sembra festa.",
		"Se continui così, finirò per alzare gli occhi ogni volta che sento dei passi.",
	},
	["rom.welcome.t2.n1"] = {
		"Vieni più {g:vicino|vicina}. L'ora è quieta, e per una volta non vorrei essere altrove.",
		"Resta. Così, ancora un poco; il mattino troverà la strada da solo.",
		"Hai la mano calda. Lasciala dov'è, e lascia che parli piano, solo per te.",
	},
	["rom.welcome.t2.n2"] = {
		"Stanotte non ho niente da dire. Appoggiati qui, e lascia parlare il silenzio.",
		"Lo speravo. Tieni bassa la lampada, e resta.",
		"Shh. Un bacio, e poi lasciami posare la testa sulla tua spalla finché la candela non si spegne.",
	},
	["rom.welcome.t1.cheerful"] = {
		"Ah! Ecco, la giornata era già bella, e adesso è perfetta.",
		"Smettila, o mi metto a ridere davanti a tutti... No, aspetta. Non smettere.",
		"Guarda che adesso sorrido al vuoto per tutto il giorno, e la gente mi chiederà perché.",
	},
	["rom.welcome.t1.gruff"] = {
		"Mph. Non guardarmi così. ...Be', nemmeno smettere, però.",
		"Bah, lusinghe. Con me non attaccano mai. ...Quasi mai, ecco.",
		"Va bene. Va bene! È stato un pensiero gentile. L'ho detto, non farmelo ripetere.",
	},
	["rom.welcome.t1.stoic"] = {
		"L'ho notato. E mi fa piacere.",
		"Un gesto gentile. Lo terrò con me.",
		"Poche cose arrivano fin qui, ormai. Questa sì.",
	},
	["rom.welcome.t1.melancholic"] = {
		"Oh. Avevo dimenticato com'è avere il cuore leggero senza un motivo.",
		"Strano. Stamattina il cielo mi sembrava grigio, e ora sorrido.",
		"Non mi fido dei momenti così, durano poco. Ma questo me lo godo lo stesso.",
	},
	["rom.welcome.t1.merciful"] = {
		"È un gesto delicato. Grazie: mi scalda più di quanto immagini.",
		"Fatto con garbo. Sono felice che sia arrivato proprio a me.",
		"Passo le giornate a prendermi cura degli altri. È dolce, per una volta, che qualcuno lo faccia con me.",
	},
	["rom.welcome.t1.fierce"] = {
		"Audace. Mi piace l'audacia. Non perdere il coraggio proprio adesso.",
		"Bene. Senza giri di parole: è così che piace a me.",
		"Hai tutta la mia attenzione. Vediamo se sai tenertela.",
	},
	["rom.welcome.t1.resolute"] = {
		"Te lo dico sinceramente: mi ha fatto piacere. Più di quanto pensassi.",
		"Su queste cose non faccio giochi. Quindi, chiaro e tondo: mi è piaciuto.",
		"Non fingerò che non mi abbia fatto piacere. Me l'ha fatto, eccome, e non me ne vergogno.",
	},
	["rom.welcome.t1.innkeeper"] = {
		"Attenzione, o finirò per riempirti il boccale prima ancora che tu lo chieda. Siediti in fondo al banco, dove ti vedo.",
		"Mezza sala mi chiama, e io sto qui a sorriderti senza ritegno. Su, dillo ancora.",
		"Così mi fai rovesciare la birra. È la cosa più dolce che mi sia arrivata oltre questo banco da giorni.",
	},
	["rom.welcome.t1.guard"] = {
		"Dovrei tenere d'occhio la strada, lo sai. Con te lì davanti diventa difficile.",
		"In servizio io non sorrido mai. Guarda cosa mi fai fare.",
		"Resta un momento, allora. Per un respiro la strada può badare a se stessa.",
	},
	["rom.welcome.t1.merchant"] = {
		"Ho pesato monete tutto il giorno, e niente valeva quanto questo. Appoggiati al banco, resta un po'.",
		"Ecco, ho perso il conto della merce. Darò la colpa a te, e volentieri.",
		"Questo non ha prezzo, e non lo venderei nemmeno se lo avesse. Continua a parlare.",
	},
	["rom.welcome.t1.trainer"] = {
		"La prossima lezione può aspettare. Preferisco sentirtelo ripetere, piano.",
		"Insegno a non distrarsi, ed ecco che mi hai fatto perdere il filo. Bel colpo.",
		"Tra un esercizio e l'altro di solito non arrossisco. Prendilo come un onore.",
	},
	["rom.welcome.t1.questgiver"] = {
		"Un attimo fa avevo cento pensieri su questo tavolo. Adesso non ne trovo più nemmeno uno.",
		"Lavoro, sempre lavoro. Poi arrivi con una frase così, e tutto tace.",
		"Sei un guaio che fa piacere. Siediti un po': carte e liste non scappano.",
	},
	["rom.welcome.t2.cheerful"] = {
		"Vieni qui, allora. No, più vicino. Ecco. Adesso non smetto più di sorridere, e non voglio smettere.",
		"Sst, con le mie risate sveglio tutta la locanda. Baciami, così mi zittisci.",
		"Il fuoco è basso e la notte è nostra. Resta un po', e lasciami scaldare la tua mano nella mia.",
	},
	["rom.welcome.t2.gruff"] = {
		"Mph. Vieni qua, allora. ...E non dire a nessuno che l'ho detto così piano.",
		"Bah. Sarai la mia rovina. Resta. Resta e basta.",
		"Silenzio, adesso. Neanche una parola. Lasciati stringere un po'.",
	},
	["rom.welcome.t2.stoic"] = {
		"Resta. Stanotte non voglio altro.",
		"Vieni qui. Per questo non ho parole. Solo questo.",
		"La notte è quieta. Che lo sia con te accanto.",
	},
	["rom.welcome.t2.melancholic"] = {
		"Un tempo avevo paura delle notti. Non di questa. Restami accanto, e lasciami crederci.",
		"Stringimi un momento. Voglio ricordarmi com'è.",
		"Ogni felicità che ho avuto se n'è andata prima dell'alba. Stanotte mi ci aggrappo un po' più forte.",
	},
	["rom.welcome.t2.merciful"] = {
		"Appoggia qui la testa. Stanotte nessuno ha bisogno di niente da te.",
		"Lasciami prendere la tua mano, e tenerla. Il mondo può aggiustarsi da solo fino a domattina.",
		"Vieni, siediti accanto a me. Io tengo lontano il freddo, e tu tieni me. Mi pare giusto, no?",
	},
	["rom.welcome.t2.fierce"] = {
		"Basta parole. Vieni qui e baciami.",
		"Ho aspettato tutto il giorno questo momento. Non farmi aspettare ancora.",
		"Resta stanotte. Te lo chiedo chiaro, perché non so chiederlo in altro modo.",
	},
	["rom.welcome.t2.resolute"] = {
		"Ogni parola che ti ho dato la pensavo davvero. Stanotte lasciamelo dire semplice: resta.",
		"Niente discorsi. Solo questo: sono felice che qui ci sia tu, e voglio che resti.",
		"Stringimi, e che i doveri di domani aspettino il loro turno.",
	},
	["rom.welcome.t2.innkeeper"] = {
		"L'ultimo ospite è salito. Resta accanto al fuoco con me: non ho più niente da versare, se non tempo.",
		"Vieni qui. È tutta la sera che aspetto che la sala si svuoti.",
		"Lasciami coprire le braci. Poi stringimi, e che tutta la locanda dorma.",
	},
	["rom.welcome.t1.glance"] = {
		"Oh. Mi stavi guardando. Credo di averlo fatto anch'io, e ora siamo pari.",
		"Quello sguardo mi costerà un'ora di pensieri. Il prezzo non mi dispiace.",
		"Puoi continuare a guardare. Farò finta di avere da fare, e non mi riuscirà.",
	},
	["rom.welcome.t1.compliment"] = {
		"Ripetilo, piano, così stavolta ci credo.",
		"Era da tanto che nessuno mi diceva una cosa così bella. La terrò al sicuro.",
		"Lusinghe! E proprio da te. Be', ho le orecchie in fiamme: hai vinto tu.",
	},
	["rom.welcome.t1.gift"] = {
		"Per me? Mm. Gli troverò un posto dove possa vederlo ogni giorno.",
		"È piccolo, ed è proprio per questo che mi piace. Grazie.",
		"L'hai portato fin qui? Allora dovrò averne cura.",
	},
	["rom.welcome.t1.walk"] = {
		"Una passeggiata? Sì. Ma piano: voglio che duri.",
		"Lascia che metta giù questo. Ecco, ho le mani libere, e anche la prossima ora.",
		"Speravo che qualcuno me lo chiedesse. Non mi aspettavo che fossi tu, e mi fa piacere così.",
	},
	["rom.welcome.t1.invite"] = {
		"Siediti, allora. La sedia accanto alla mia è rimasta vuota abbastanza.",
		"Quando il lavoro è finito, non c'è nessuno con cui dividerei più volentieri il silenzio.",
		"Sì. Prendi uno sgabello e non badare al disordine: anche lui aspettava compagnia.",
	},
	["rom.welcome.t1.beloved"] = {
		"Ah, cuore mio. Tutto il resto, qui, è appena diventato un po' meno importante.",
		"Pensavo a te proprio un attimo fa, ed eccoti, come se ti avessi {g:chiamato|chiamata}.",
		"Vieni qui, amore. Lasciami guardarti prima che la strada ti riprenda.",
	},
	["rom.welcome.t2.beloved"] = {
		"Vieni da me, amore. Stanotte non c'è nessun altro al mondo, e mi va bene così.",
		"Chiudi la porta. Baciami una volta, e poi un'altra, e poi smettiamo di contare.",
		"Resta accanto a me stanotte. Il buio è più dolce se ti sento respirare.",
	},
	---------------------------------------------------------------------------
	-- the NPC stays cold
	---------------------------------------------------------------------------
	["rom.cold.t1.n1"] = {
		"Molto gentile. Oggi però ho la testa piena di altre cose.",
		"Come? Ah. Scusami, stavo contando una cosa, e ora ho perso il conto.",
		"Un pensiero gradito. Per ora lasciamolo lì, che ne dici?",
	},
	["rom.cold.t1.n2"] = {
		"Che pensiero dolce. Non so ancora cosa farne, quindi ti dico solo grazie.",
		"Forse. La giornata è stata lunga e ho la testa altrove; perdonami.",
		"Lo prendo come una cortesia, e niente di più, se per te va bene.",
	},
	["rom.cold.t1.n3"] = {
		"Ah. Mi lusinghi, davvero, ma c'è del lavoro che aspetta, e non aspetta volentieri.",
		"Prima l'amicizia, credo. Poi si vedrà cosa ne faranno le stagioni.",
		"Bel pensiero. Ma il mio cuore è una bestia lenta: non corre al primo richiamo.",
	},
	["rom.cold.t2.n1"] = {
		"Non stanotte, cuore mio. Ho talmente sonno che i muri ondeggiano. Siediti con me, piuttosto.",
		"Il pensiero è dolce. Ma ho la testa piena della giornata; lasciami solo appoggiare a te e respirare.",
		"Forse più tardi, quando le spalle smetteranno di farmi male. Per ora mi basta la tua compagnia.",
	},
	["rom.cold.t2.n2"] = {
		"Vorrei, e stanotte non ci riesco del tutto. Tienimi la mano: questo posso dartelo.",
		"Rendi difficile dire di no. Allora non è un no: è solo un non ancora, non stanotte.",
		"Ho già gli occhi che si chiudono. Raccontami piuttosto qualcosa di dolce, e continua finché non mi addormento.",
	},
	["rom.cold.t1.cheerful"] = {
		"Ah! Gentile, davvero. E adesso, cos'altro posso fare per te?",
		"Mi farai ridere nel momento sbagliato. Torniamo alle nostre faccende, eh?",
		"Bel pensiero, me lo metto da parte. Ma oggi no: oggi è una giornata piena!",
	},
	["rom.cold.t1.gruff"] = {
		"Mph. Non è il momento, e nemmeno il posto.",
		"Mm. Preso nota. Altro, o abbiamo finito?",
		"Risparmia le smancerie. Ho già abbastanza da fare così.",
	},
	["rom.cold.t1.stoic"] = {
		"Capisco. Lasciamola lì, per ora.",
		"Un pensiero gentile. Oggi ho la testa altrove.",
		"Preferisco non rispondere, per adesso.",
	},
	["rom.cold.t1.melancholic"] = {
		"Sei gentile. Ma oggi ho il cuore troppo pesante per risponderti come si deve.",
		"Ci sono giorni in cui anche una gentilezza fa un po' male. Oggi è uno di quelli.",
		"Ah... forse in un giorno più luminoso. Questo mi pare tutto grigio.",
	},
	["rom.cold.t1.merciful"] = {
		"È un pensiero dolce, e ti ringrazio. Però per ora preferisco che parliamo e basta.",
		"Non lo prendo alla leggera. Ma oggi ho i pensieri altrove; perdonami.",
		"Sei gentile. Lascia che lo tenga con cura, e lo metta da parte per un po'.",
	},
	["rom.cold.t1.fierce"] = {
		"Non adesso. Non ne ho voglia, e non fingerò il contrario.",
		"Audace da parte tua. Ma oggi no.",
		"Ci vuole altro per farmi girare la testa. Altro?",
	},
	["rom.cold.t1.resolute"] = {
		"Te lo dico chiaro: non è il momento. Restiamo su quel che abbiamo davanti.",
		"Lo apprezzo. Ma oggi ho dei doveri per la testa, e vengono prima.",
		"Non c'è niente di male. Solo che una risposta, per ora, non ce l'ho.",
	},
	["rom.cold.t1.innkeeper"] = {
		"Gentile da parte tua. Ma la cucina mi chiama, e la cucina non aspetta mai.",
		"Al terzo boccale lo sento dire da mezza sala. Comunque, grazie del pensiero.",
		"Ho una dozzina di tavoli da sparecchiare. Chiedimi piuttosto qualcosa di caldo da bere.",
	},
	["rom.cold.t1.guard"] = {
		"Non mentre sono di guardia. Vai pure, e occhio alla strada.",
		"Lusinghiero. Ma mi pagano per guardare la strada, non te.",
		"Mh. Preso nota. Ora, se non hai guai da segnalare, sto lavorando.",
	},
	["rom.cold.t1.merchant"] = {
		"Le belle parole non mi rimettono in ordine il banco, mi spiace. Ti serviva qualcosa?",
		"Non immagini quante persone ci provino, a questo banco. Cosa ti incarto?",
		"Gentile. Il registro, purtroppo, della gentilezza non sa che farsene. Lasciami finire questa colonna.",
	},
	["rom.cold.t1.trainer"] = {
		"Tieni quel fascino per il gioco di gambe: ne ha più bisogno lui.",
		"Belle parole. Preferirei vedere lo stesso slancio negli esercizi.",
		"Concentrazione. Prima le lezioni, e la lezione adesso non sono io.",
	},
	["rom.cold.t1.questgiver"] = {
		"Mh? Scusami, ho la testa piena di rapporti. Cosa dicevi?",
		"È gentile, davvero. Ma oggi su questo tavolo c'è troppo per pensare ad altro.",
		"Non ho spazio nei pensieri per questo, non con tutto quello che mi aspetta. Non prenderla male.",
	},
	["rom.cold.t2.innkeeper"] = {
		"Non stanotte. Sono a pezzi, e voglio che tu riposi più di ogni altra cosa.",
		"Piano, c'è ancora qualcuno al tavolo d'angolo. Siediti un po' con me, e per ora basta così.",
		"Baciami la mano, e che stanotte basti questo. Le scale sono lunghe, e la mia giornata lo è stata di più.",
	},
	["rom.cold.t1.beloved"] = {
		"Perdonami, amore, oggi ho la testa altrove. Restami accanto: tornerò in me.",
		"Sono felice che tu sia qui, davvero. È solo che ho tanto sonno che anche sorridere mi pesa.",
		"Non ora, cuore mio. La giornata è stata una folla di piccoli guai. Parlami di qualcosa di semplice.",
	},
	["rom.cold.t1.other"] = {
		"Ho sentito che qualcuno ha già il tuo cuore. Allora restiamo alle parole gentili, e leggere.",
		"Parole gentili. Ma tieni le più calde per chi ti aspetta; credo che qualcuno ci sia.",
		"Ah. Hai già qualcuno, se le voci non mentono. Restiamo in amicizia, noi due.",
	},
	---------------------------------------------------------------------------
	-- the NPC refuses, kindly
	---------------------------------------------------------------------------
	["rom.refuse.t1.n1"] = {
		"No, mi dispiace. Il mio cuore non è lì, e fingere non sarebbe giusto. La tua amicizia, però, la terrei volentieri.",
		"Sei gentile, ma la risposta è no. Per il resto tra noi non cambia niente; passa quando vuoi.",
		"Devo dirti di no, e dirlo chiaro, perché non resti alcun dubbio. Non è colpa tua, e per me resti {g:un amico|un'amica}.",
	},
	["rom.refuse.t1.n2"] = {
		"Ah. No, questo no. Ma siediti, se vuoi, e parliamo d'altro, come fanno gli amici.",
		"Non cerco nessuno, e preferisco dirtelo subito che lasciarti sperare. Un'amicizia, invece, volentieri.",
		"Quella porta per me è chiusa. L'altra, quella dell'amicizia, resta aperta.",
	},
	["rom.refuse.t1.n3"] = {
		"Grazie, davvero. Ma no. Spero che potremo ancora scambiarci un sorriso da lontano.",
		"La mia risposta è no, ma è un no gentile. Non portartelo dietro come un peso.",
		"Mi scalda il cuore, eppure devo dire di no. Per me un'amicizia vale più di un groviglio.",
	},
	["rom.refuse.t2.n1"] = {
		"No, amore, non stanotte. Non sei tu: è qualcosa in me che ha bisogno di quiete. Restami accanto, ma solo accanto.",
		"Preferisco di no, e preferisco dirtelo che fingere. Tra noi non cambia nulla per questo.",
		"Questo no, non stanotte. Abbracciami come farebbe un amico, e ne sarò felice.",
	},
	["rom.refuse.t2.n2"] = {
		"Il cuore dice sì e tutto il resto dice no, e stanotte ascolto il resto. Perdonami.",
		"No. Non per qualcosa che hai fatto. Chiedimi piuttosto una storia: quella posso dartela.",
		"Stanotte no. Avvicina piuttosto una sedia al fuoco, e guardiamolo spegnersi insieme.",
	},
	["rom.refuse.t1.cheerful"] = {
		"No, non in quel senso. Ma un'amicizia che mi fa sorridere non la voglio perdere, quindi resta pure.",
		"Ah, no, no. Il mio cuore non va da quella parte, mi dispiace. Un'amicizia, però? Quella sì, volentieri.",
		"Rido con te quando vuoi, ma non in quel modo. Come amicizia, però, la porta è spalancata.",
	},
	["rom.refuse.t1.gruff"] = {
		"No. Non così. ...Qui la porta resta aperta, eh. Solo, non così.",
		"Bah. Lascia stare. I corteggiamenti non fanno per me. Ma non vuol dire che ti voglia lontano.",
		"No. Più chiaro di così non so dirlo. Però un'amicizia resta un'amicizia, se la vuoi.",
	},
	["rom.refuse.t1.stoic"] = {
		"No. Ti stimo, e questo non cambierà.",
		"Non posso ricambiare. L'amicizia, invece, vorrei tenerla.",
		"La risposta è no. Ma non è una porta che si chiude su tutto.",
	},
	["rom.refuse.t1.melancholic"] = {
		"Mi dispiace. Dentro di me non c'è più spazio per questo. Ma ti prego, non smettere di parlarmi.",
		"Meriti un cuore meno stanco del mio. Il mio può darti amicizia, se la vuoi.",
		"Sarebbe crudele dirti di sì senza crederci. Un'amicizia, invece? Quella mi farebbe più piacere di quanto sappia dire.",
	},
	["rom.refuse.t1.merciful"] = {
		"Mi commuove, davvero. Ma non posso rispondere come chiederebbe. La tua compagnia, in amicizia, mi resta cara.",
		"Te lo dico con dolcezza, perché la dolcezza è dovuta: no. E con la stessa dolcezza ti dico che sei sempre {g:il benvenuto|la benvenuta}.",
		"Il mio cuore è rivolto ad altro. Questo non toglie nulla a te, né all'amicizia che già condividiamo.",
	},
	["rom.refuse.t1.fierce"] = {
		"No. Te lo dico dritto, così non ci sono dubbi. Ma in uno scontro starei al tuo fianco, sempre.",
		"Non in quel senso, proprio no. Ma la mia amicizia ce l'hai, e non la do a chiunque.",
		"No. Ci tengo troppo alla nostra amicizia per mentirti.",
	},
	["rom.refuse.t1.resolute"] = {
		"Ti devo la verità: no. Ma la tua amicizia per me conta, e continua a contare.",
		"No. Ci ho pensato, e la risposta è no. Tra noi non cambia nient'altro.",
		"Non ti do un forse quando intendo un no. Ma la mia stima per te resta intera.",
	},
	["rom.refuse.t1.innkeeper"] = {
		"Te lo dico con garbo e senza giri: no. Ma da amici, ai miei tavoli c'è sempre posto per te.",
		"Questo non posso dartelo. Un orecchio amico dall'altra parte del banco, quello sì.",
		"Lasciamo stare, d'accordo? Mi fa piacere averti qui, e voglio che tra noi resti tutto semplice.",
	},
	["rom.refuse.t1.guard"] = {
		"No. Non lo dico con durezza, ma è no. Da questa postazione avrai sempre un cenno amico.",
		"Preferisco lasciare le cose come stanno: tu sulla strada, io sulle mura, e un'amicizia in mezzo.",
		"La risposta è no, e te lo dico dritto perché è quello che meriti. Per il resto, tra noi non cambia niente.",
	},
	["rom.refuse.t1.merchant"] = {
		"È una merce che non tratto, temo. Ma qui al banco sarai sempre di casa.",
		"No, con dolcezza ma no. Mi dispiacerebbe perdere un'amicizia per un malinteso.",
		"Negli affari l'onestà paga, quindi te lo dico: no. E spero che passerai ancora a fare due chiacchiere.",
	},
	["rom.refuse.t1.trainer"] = {
		"No. Preferisco insegnarti e restare in amicizia, e fermarmi lì.",
		"È un confine che non passo con chi addestro. Non lasciare che guasti le lezioni.",
		"Te lo dico chiaro: no. La mia amicizia non va da nessuna parte, e nemmeno le lezioni.",
	},
	["rom.refuse.t1.questgiver"] = {
		"No, e preferisco dirlo subito piuttosto che lasciarlo sospeso tra noi. Tengo alla tua amicizia, davvero.",
		"Il mio cuore non ha spazio per questo, non con tutto quello che porto. Ma la tua compagnia mi fa piacere lo stesso.",
		"Mi dispiace, no. Non lasciare che questo ti allontani dal mio tavolo: un'amicizia vale più di tutte queste carte.",
	},
	["rom.refuse.t1.other"] = {
		"No. Per te c'è già qualcuno, e non voglio essere un'ombra su questo. Se ti serve un'amicizia, però, ci sono.",
		"Non posso dirti di sì, non mentre qualcun altro ti aspetta. Per qualsiasi altra cosa, chiedi pure.",
		"Il tuo cuore ha già chi lo custodisce, mi dicono, e non lo prendo in prestito. La mia amicizia, quella sì, è tua.",
	},
	---------------------------------------------------------------------------
	-- the beloved, jealous, opens the dialogue
	---------------------------------------------------------------------------
	["rom.jealous.n1"] = {
		"Mi è giunta voce che i tuoi sorrisi abbiano viaggiato. Non chiedo dove: brucia già abbastanza così.",
		"Qualcuno mi ha raccontato che hai fatto gli occhi dolci a un'altra persona. Provo a riderci sopra. Dammi un momento.",
		"Oggi ho sentito una cosa che non mi è piaciuta. Per un po' sarò un filo distante, poi passerà.",
	},
	["rom.jealous.n2"] = {
		"Dunque. Le chiacchiere sono arrivate da me prima di te.",
		"Mi dicono che un'altra persona abbia avuto le tue attenzioni. Avrei preferito non sentire niente.",
		"Non badare al mio silenzio. Mi è arrivata all'orecchio una cosa, e non se n'è ancora andata.",
	},
	["rom.jealous.n3"] = {
		"Dicono che tu sia {g:stato|stata} dolce con un'altra persona. Magari dicono male. Sentirlo ha fatto male lo stesso.",
		"Non ce l'ho con te. Ho solo un piccolo livido, e i lividi passano.",
		"Mh. Perdonami se oggi la mia accoglienza è un po' più fresca. Le voci corrono, e sono arrivate fino a me.",
	},
	["rom.jealous.n4"] = {
		"Lo so che sono solo chiacchiere. Ma anche le chiacchiere pungono, e queste l'hanno fatto.",
		"Oggi è passata una voce con dentro il tuo nome. L'ho mandata via, ma qualcosa ha lasciato.",
		"Ciao. No, niente. Ho solo sentito una cosa, tutto qui, e ci sto ancora rimuginando.",
	},
	["rom.jealous.cheerful"] = {
		"Ah! Sento che quel tuo sorriso ha fatto un bel giro. Tienine un po' anche per me, va bene?",
		"Ebbene! Oggi un uccellino mi ha cantato una storia su di te. Ne rido, quasi del tutto. Quasi.",
		"Mi fa sempre piacere vederti. Solo un pizzico meno di ieri, per colpa delle chiacchiere.",
	},
	["rom.jealous.gruff"] = {
		"Ho sentito delle voci. Non mi sono piaciute. Fine.",
		"Mpf. La gente parla, e oggi parlava di te. Lasciami brontolare un po'.",
		"Non sono tipo da scenate. Ma quel che ho sentito l'ho sentito, e mi resta sullo stomaco.",
	},
	["rom.jealous.stoic"] = {
		"Mi hanno parlato di un corteggiamento. Non fingerò che la voce non mi sia arrivata.",
		"Non è nulla che non possa sopportare. Ma mi è arrivato, ed è giusto che tu lo sappia.",
		"Mi sono giunte certe voci. Ho l'animo calmo. E fa male lo stesso: le due cose stanno insieme.",
	},
	["rom.jealous.melancholic"] = {
		"Oggi ho sentito una cosa, e la sera mi è sembrata più grigia.",
		"Forse stringo le cose troppo forte. Eppure la voce è arrivata fino a me, e mi pesa.",
		"Ah, eccoti. Me ne stavo qui con un piccolo pettegolezzo triste. Passerà, credo.",
	},
	["rom.jealous.merciful"] = {
		"Mi è giunta voce di un corteggiamento altrove. Non te ne faccio una colpa, ma non fingo che non abbia punto.",
		"Perdono facilmente. Vorrei solo che oggi ci fosse meno da perdonare.",
		"Ho saputo, e scelgo di essere gentile al riguardo. Gentile, ma con un po' di male.",
	},
	["rom.jealous.fierce"] = {
		"Ho saputo. Non mi fa piacere, e non fingerò il contrario.",
		"Mi sono arrivate certe voci, e il sangue mi è salito alla testa. Sta scendendo. Piano.",
		"Lascia parlare me, prima. Ho la luna storta, e preferisco dirlo onestamente che sorridere e mentire.",
	},
	["rom.jealous.resolute"] = {
		"Ho sentito cosa si dice. In me non cambia nulla, ma ha fatto male, e te lo dico.",
		"Oggi mi è arrivata una voce. Ho deciso che non mi scuoterà, anche se ci ha provato.",
		"Non sono tipo da tenere il muso. Ma devi sapere che quello che ho sentito non mi è andato giù.",
	},
	---------------------------------------------------------------------------
	-- the scenes of the romance popup (the narrator)
	---------------------------------------------------------------------------
	["rom.scene.declaration.open.n1"] = {
		"Gli altri se ne sono andati, e per una volta tra te e {other} non c'è nessun lavoro di mezzo. Il silenzio si allunga, comodo e un poco pericoloso. Se c'è qualcosa da dire, un momento migliore non verrà.",
		"{other} ti porge una coppa e le vostre dita si incontrano attorno al bordo; la presa non si scioglie subito. Segue una risata, un po' senza fiato, che non finisce del tutto. Quello che viene dopo spetta a te: dirlo, o tenerlo per te.",
		"{other} canticchiava sottovoce e si interrompe a metà di una nota quando si accorge di te. Il sorriso che segue è timido e largo insieme. L'aria è sottile, piena di cose non dette.",
	},
	["rom.scene.declaration.open.n2"] = {
		"«No, prima tu» dice {other}, dopo aver cominciato due volte una frase e averla lasciata a metà. Il colore sulle guance tradisce più delle parole. A quanto pare, tocca a te.",
		"I vostri sguardi si incontrano sopra una faccenda qualunque, e stavolta {other} non ci scherza sopra. Un lieve rossore, un respiro trattenuto. Parlare adesso sarebbe la cosa più facile del mondo, e la più difficile.",
		"«Hai l'aria di chi sta per dire qualcosa» mormora {other}, mettendo da parte ciò che aveva tra le mani. «È così?» La domanda resta sospesa, paziente, senza fretta.",
	},
	["rom.scene.declaration.welcome.n1"] = {
		"Lo dici semplicemente, senza le belle parole che avresti potuto scegliere. Per un istante {other} non risponde; poi arriva un sorriso, lento e certo, e una mano si chiude sulla tua. «Ci speravo» è la risposta. «Solo che non osavo sperarlo ad alta voce.»",
		"Le parole escono incerte, ed è proprio così che {other} capisce che sono vere. Una risata sommessa, quasi di sollievo, e poi la risposta, data senza parole: un passo avanti, una mano presa e tenuta. Il mondo attorno non cambia, ma qualcosa tra voi due trova il suo posto.",
		"Non hai quasi finito che {other} già scuote la testa, sorridendo. «Mi hai rubato le parole che tenevo da parte» è la risposta. «Ora dovrò trovarne altre.» Le dita cercano le tue, e ci restano a lungo.",
	},
	["rom.scene.declaration.welcome.n2"] = {
		"Parli, e {other} ascolta fino in fondo, senza muoversi. Poi, piano, la risposta: «Sì. L'ho sentito anch'io.» Da qualche parte una porta sbatte e una voce chiama qualcuno, e niente di tutto questo arriva fino a voi.",
		"Non è elegante, quello che dici, ma è sincero. {other} solleva una mano e, lievissima, ti sfiora la guancia col dorso delle dita, come per accertarsi che sia tutto vero. «Allora siamo in due a perdere la testa» è il sussurro. «E non vorrei che fosse altrimenti.»",
		"Le parole escono prima che un ripensamento possa fermarle. {other} arrossisce fino alle orecchie e ride, quasi senza difese, poi risponde con così poco fiato che è appena un sussurro: «Speravo che fossi tu a dirlo.»",
	},
	["rom.scene.declaration.cold.n1"] = {
		"{other} ascolta, e il sorriso che arriva è gentile ma prudente. «Mi fa piacere che tu me l'abbia detto» è la risposta. «Dammi un po' di tempo. Prima di dire qualcosa che non potrei ritirare, voglio vederci chiaro.»",
		"Per un lungo respiro {other} abbassa gli occhi, rigirando quelle parole. «Non è un no» risponde infine, con dolcezza. «È un non ancora. Chiedimelo di nuovo, più avanti lungo la strada.»",
		"Negli occhi di {other} c'è calore, e anche qualcos'altro, qualcosa che non è ancora pronto. Una mano stringe la tua, breve e sincera. «Mi fai onore. Ma il mio cuore è lento, e preferisco darti la verità tardi che un'ipotesi adesso.»",
	},
	["rom.scene.declaration.cold.n2"] = {
		"{other} non risponde subito, e quando lo fa la voce è sommessa. «Una parte di me vorrebbe dire sì, e un'altra non è pronta. Mi lasci il tempo di capire quale delle due parla più forte?» Lo chiede senza fretta, e senza chiudere nessuna porta.",
		"Il viso di {other} si fa di fiamma, e una mano sale a nasconderlo, troppo tardi. «Non puoi dire cose simili e pretendere che io ragioni» è la risata, un po' tremante. «Lascia che ci dorma sopra. Lascia che ci veda chiaro. Te lo devo.»",
		"{other} fa un passo indietro: non per allontanarsi, solo per riprendere fiato. «Mi piaci più di quanto avessi messo in conto» confessa. «E questo un po' mi spaventa. Avrai pazienza con me?»",
	},
	["rom.scene.declaration.refuse.n1"] = {
		"{other} ti ascolta fino alla fine, e il silenzio che segue è mite, non freddo. «Non posso darti quello che chiedi. Non in quel modo. Ma la tua amicizia mi è cara, e questo non cambia.»",
		"Sul viso di {other} c'è un rammarico sincero, e nessuna pietà, che è già una gentilezza. «Il mio cuore non è libero di risponderti come vorresti» è la risposta, sommessa. «Ma non perdiamo quello che abbiamo, ti prego. A quello non rinuncerei mai.»",
		"{other} ti prende la mano e la stringe una volta, con decisione, come si fa con chi si stima davvero. «No» dice piano. «Ma grazie per il coraggio di averlo detto. Tra noi non si è rovinato niente.»",
	},
	["rom.scene.declaration.refuse.n2"] = {
		"«Ah» dice {other}, piano piano, e per un istante non c'è altro. Poi un sorriso triste e gentile. «Mi dispiace. Non è nel mio cuore, e per te vorrei che lo fosse. L'amicizia, quella sì: è tua finché la vorrai.»",
		"{other} prende un respiro lento e ti guarda negli occhi, che è più coraggioso che distogliere lo sguardo. «Mi sei {g:caro|cara}. Ma non in quel modo, e fingere sarebbe crudele.» Le parole arrivano piano, e il calore che portano non se ne va.",
		"Nessuna risata, nessuna fretta di andarsene. {other} scuote appena la testa e dice che certe strade corrono affiancate senza incontrarsi mai. «Camminiamo vicini lo stesso. Mi farebbe piacere.»",
	},
	["rom.scene.vow.open.t1.n1"] = {
		"Il rumore del mondo si è allontanato, e {other} siede accanto a te, spalla contro spalla. Non serve dire niente; eppure c'è qualcosa che adesso si potrebbe dire, una volta sola, senza poterlo più ritirare.",
		"{other} ti gira la mano e ne segue le linee del palmo, distrattamente, come chi legge una strada. «Certe promesse non hanno bisogno di un sacerdote» mormora. «Solo di due persone che ci credono.» La pausa che segue è una porta aperta.",
		"È uno di quei momenti che sembrano aspettare che ci si accorga di loro. {other} ti guarda senza più niente di nascosto nello sguardo, e l'aria si ferma, come in ascolto di una promessa.",
	},
	["rom.scene.vow.welcome.t1.n1"] = {
		"Pronunci le parole a bassa voce, e {other} te le restituisce, con la voce un po' incerta, stringendoti entrambe le mani. Nessun sacerdote, nessun testimone, nessun anello: solo la promessa, e le due persone che l'hanno fatta. Non pesa nulla, eppure si posa lo stesso, e non se ne va.",
		"Alla fine, niente paroloni. {other} appoggia la fronte alla tua, e la promessa passa tra voi in un sussurro, detta una volta per ciascuno. Qualunque cosa porti la strada, questo è deciso.",
		"«Allora è detto» mormora {other}, sorridendo attraverso qualcosa che brilla negli occhi. Un pollice ti sfiora le nocche, a suggello, come si chiude un patto, ma con più dolcezza. Nessun altro saprà mai quelle parole, a meno che non sia tu a dirle, e questo, chissà come, le rende più forti.",
	},
	["rom.scene.vow.open.t1.n2"] = {
		"«Dimmi una cosa vera» dice {other}, e stavolta non è un gioco. Le parole restano sospese tra voi, semplici e immense. C'è una promessa che potresti fare adesso, senza nessuno ad ascoltarla se non voi due.",
		"Le tue dita sono intrecciate a quelle di {other}, e nessuna delle due mani sembra avere fretta di lasciare la presa. Sarebbe facile non dire nulla e lasciar passare il momento. Sarebbe facile, anche, legarlo per sempre.",
		"{other} posa la testa sulla tua spalla e lascia andare un lungo respiro appagato. «Se potessi tenermi un'ora sola» sussurra, «terrei questa.» Forse, in un certo modo, la si può tenere davvero: con una parola, data liberamente.",
	},
	["rom.scene.vow.welcome.t1.n2"] = {
		"Fai la promessa con poche parole semplici, e {other} risponde con altrettante, né una di più né una di meno. Poi un lungo silenzio vi tiene compagnia, perché non c'è altro da dire.",
		"{other} ascolta tutto con gli occhi lucidi, poi ride, piano piano, e ti restituisce le stesse parole, una per una, come per paura di perderne anche solo una. La promessa è abbastanza piccola da portarla ovunque. Andrà dovunque andrai tu.",
		"Succede tra un respiro e l'altro: una promessa offerta, una promessa ricambiata, due mani che si tengono. Nessuno guarda, nessuno benedice, e non ce n'è bisogno. {other} sorride come se il mondo fosse appena diventato un posto più semplice.",
	},
	["rom.scene.vow.open.t2"] = {
		"La sala si è svuotata, e l'ultima candela arde tra te e {other}. Una mano si posa sulla tua e rimane lì, calda, senza fretta. «Dillo, se vuoi» è il sussurro. «Ti ascolto con tutto quello che ho.»",
		"La notte è scesa sulla locanda, e nella stanza non c'è altro rumore che il vostro. {other} siede così accanto a te che basta abbassare la voce. C'è una promessa che aspetta nel buio, e solo tu puoi decidere se farla stanotte.",
	},
	["rom.scene.vow.welcome.t2"] = {
		"Pronunci la promessa nel silenzio che c'è tra voi, e {other} risponde con un bacio, lento e deciso, che ripete le stesse parole senza bisogno di dirle. Due braccia ti si stringono attorno e non lasciano, come per non far scivolare via la promessa. La candela si consuma.",
		"La promessa si fa in un sussurro, fronte contro fronte, le mani unite. Quando è detta, {other} ti attira a sé e ti tiene {g:stretto|stretta}, e per un lungo momento l'unico suono è quello di due cuori che trovano lo stesso passo. Fuori, la notte va avanti senza di voi.",
	},
	["rom.scene.date.open.t1.n1"] = {
		"Il lavoro della giornata è finito, e {other} si attarda invece di andarsene, guardandoti di sbieco. «La sera è libera, e lo sono anch'io» butta lì, con una noncuranza troppo studiata. «Come ti piacerebbe passarla?»",
		"{other} compare al tuo fianco con l'aria di chi aspettava il momento giusto e ha deciso che è adesso. «Regalami questa sera» chiede, a metà tra il timido e l'audace. «Scegli tu come.»",
		"Si fa tardi, e {other} ti dà un colpetto sul braccio. «Vieni, rubiamo qualche ora al mondo, per una volta. Tu indica la strada, io ti seguo.»",
	},
	["rom.scene.date.open.t1.n2"] = {
		"«Ho pensato a te tutto il giorno» ammette {other}, con una risata che non nasconde del tutto il rossore. «Passi la serata con me? Come preferisci. Mi basta la compagnia.»",
		"C'è un istante, tra una faccenda e l'altra, in cui {other} cattura il tuo sguardo e non lo lascia. Poi, con una piccola alzata di spalle e un sorriso che di piccolo non ha niente: «Allora? La serata ci aspetta. Che ne facciamo?»",
		"{other} posa quello che aveva in mano con aria definitiva, come chi chiude un libro. «Basta mondo, per oggi. Resta un po' con me, e facciamo qualcosa delle ore che rimangono.»",
	},
	["rom.scene.date.open.t2"] = {
		"È tardi, e la locanda attorno a voi si è fatta silenziosa. {other} ti prende la mano sopra il tavolo e non la lascia, il pollice che disegna piccoli cerchi lenti. «La notte è nostra» mormora. «Dimmi tu cosa ti piacerebbe.»",
		"Il fuoco è ridotto a brace e gli ultimi avventori sono saliti. {other} si sporge verso di te, la voce abbassata in qualcosa che è solo per te. «Qualunque cosa tu scelga, non voglio che questa notte finisca già.»",
	},
	["rom.scene.date.welcome.t1"] = {
		"Le ore passano senza chiedere permesso. {other} ride spesso, parla di cose piccole e grandi, e a un certo punto smette di fingere di non guardarti. Quando la serata finisce, finisce troppo presto.",
		"È una serata semplice, ed è questo il suo bello. Una battuta condivisa, un lungo silenzio, una mano trovata e tenuta. Alla fine {other} ti augura la buonanotte come se fosse un dono.",
		"Non succede niente di straordinario, eppure tutto merita di essere tenuto: il modo in cui {other} piega la testa per ascoltare, una risata interrotta a metà, il piccolo calore di una spalla contro la tua. Il mondo può aspettare.",
	},
	["rom.scene.date.walk.welcome"] = {
		"Camminate senza meta, e {other} ti si affianca con un passo che sembra fatto per due. I discorsi vagano liberi quanto la strada. A un certo punto le mani si sfiorano, e la volta dopo non si separano più.",
		"La strada si srotola piano davanti a voi, e {other} dà un nome a ogni fiore e a ogni sasso, sbagliandone metà e ridendo di ogni errore. Tornate indietro solo quando il sentiero ha finito le scuse.",
		"È una passeggiata lunga e lenta, senza una meta degna di nota. Una volta {other} si ferma a mostrarti qualcosa di piccolo e bello al bordo del sentiero, e ti rimane accanto mentre guardi. Al ritorno, nessuna fretta.",
	},
	["rom.scene.date.supper.welcome"] = {
		"Un tavolo tranquillo, cibo semplice, una coppa divisa in due quando la seconda sparisce. {other} parla con tutte e due le mani e il piatto lo tocca appena, perché guardarti è più interessante. La cena si raffredda, e a nessuno importa.",
		"La cena è semplice e il tavolo piccolo, e ogni volta che una mano si allunga verso il sale le dita finiscono per incontrarsi. {other} ti passa senza una parola il pezzo di pane migliore, e sorride quando te ne accorgi. Ha un sapore migliore di quanto avrebbe diritto di avere.",
		"Durante la cena {other} racconta una storia, malissimo, e ride prima della fine, e la risata vale più della storia. La luce della candela trova quel sorriso e lo trattiene. Quando i piatti sono vuoti, nessuno accenna ad alzarsi.",
	},
	["rom.scene.date.stargaze.welcome"] = {
		"Vi stendete sull'erba e tutto il cielo si apre sopra di voi. {other} indica le stelle una per una, inventando nomi per quelle che non ne hanno, e le vostre risate si perdono nel buio. Una testa si posa sulla tua spalla, e non si sposta più.",
		"La notte è vasta e le stelle sono tante. {other} ti siede accanto e tace, col naso all'insù, e dopo un po' ti prende la mano senza abbassare lo sguardo. Una stella cadente attraversa il buio; nessuno dice una parola, e non ce n'è bisogno.",
		"«Quella» dice {other}, indicando una stellina ostinata bassa sull'orizzonte, «è tua. Ho deciso così.» È un regalo sciocco e perfetto. La guardate insieme finché accorciare le distanze diventa l'unica cosa sensata da fare.",
	},
	["rom.scene.date.night.welcome"] = {
		"La stanza è piccola e la candela bassa, e {other} ti attira a sé mentre la porta si chiude sul resto del mondo. Il primo bacio è lento, attento; il secondo indugia. Un sussurro contro la tua guancia: «Resta.» La fiamma si spegne, e la notte tiene per sé i suoi segreti.",
		"Non c'è fretta, ed è questa la parte più dolce. {other} ti prende le mani e le bacia una dopo l'altra, poi la fronte, e infine la bocca, come se ognuno fosse una promessa mantenuta. Due braccia attorno a te, una voce che si abbassa fin quasi a sparire. Poi il buio, e il resto è solo vostro.",
	},
	["rom.scene.date.cold.t1"] = {
		"{other} viene, sorride, dice le cose giuste, ma lo sguardo continua a scivolare lontano. La serata non prende mai davvero il via. Quando finisce, nel saluto c'è una scusa, e una stanchezza che con te non ha niente a che fare.",
		"È una serata piacevole, e niente di più. I discorsi si esauriscono presto e i silenzi sono di quelli sbagliati. Alla fine {other} ti ringrazia con calore, e lo pensa davvero, ma la scintilla, stasera, rimane nascosta.",
		"A metà serata {other} sospira e confessa una giornata lunga e la testa pesante. «Perdonami. Stasera sono di cattiva compagnia.» Vi salutate presto, con gentilezza, senza niente di rotto e senza molto di guadagnato.",
	},
	["rom.scene.date.walk.cold"] = {
		"Camminate, e {other} cammina accanto a te ma un passo più in là, risponde a monosillabi e guarda la strada invece di te. Da qualche parte lungo il cammino i discorsi si spengono da soli. Il ritorno è più breve dell'andata.",
		"Il sentiero è bello e {other} quasi non lo vede: la testa è chiaramente altrove, su qualche pensiero che non dice. Due volte cominci a raccontare qualcosa, e due volte il racconto si perde. Al momento di salutarsi c'è un sorriso dispiaciuto e un sommesso «magari un'altra volta».",
	},
	["rom.scene.date.supper.cold"] = {
		"Il cibo è buono e {other} lo tocca appena, rigirando la coppa tra le dita e rispondendo sempre un attimo in ritardo. Non c'è scortesia, solo assenza. Finisci la cena più o meno da {g:solo|sola}, in compagnia educata.",
		"La cena è piacevole, e niente più. {other} parla dei piccoli guai della giornata, poi del nulla, poi smette del tutto, e la candela sembra consumarsi più in fretta dei discorsi. Alla fine vi lasciate con una parola gentile e un tavolo ormai freddo.",
	},
	["rom.scene.date.stargaze.cold"] = {
		"Le stelle sono a migliaia, e {other} alza gli occhi una volta, per cortesia, poi guarda soprattutto per terra. Uno sbadiglio nascosto, non abbastanza in fretta. Indugiate ancora un poco per amore del cielo, e poi tornate indietro.",
		"È la notte giusta, eppure la magia non arriva. {other} dà un nome a una stella, dimentica quello della successiva, e scivola in un silenzio più stanco che tenero. Il cielo è bellissimo; tra voi due, stasera, c'è solo vicinanza.",
	},
	["rom.scene.date.night.cold"] = {
		"Rimani, e a {other} fa piacere, ma la giornata è stata lunga e l'accoglienza è stanca. Un abbraccio, una buonanotte mormorata, e presto un respiro lento e regolare. Vegli ancora un poco, ad ascoltarlo, e la notte passa tranquilla, dolce e un po' piatta.",
		"La stanza è calda e l'ora tarda, eppure tra voi c'è qualcosa che la notte non riesce a scostare. {other} ti tiene la mano e parla del più e del meno; il bacio, alla fine, è breve e leggero. È una notte tranquilla, abbastanza gentile, e niente di più.",
	},
	["rom.scene.date.refuse.t1"] = {
		"{other} esita, poi scuote la testa con un sorriso dispiaciuto. «Non stasera. Sarei di cattiva compagnia, e meriti di meglio che metà di me.» Una mano ti si posa sul braccio per un momento, calda e piena di scuse, prima di lasciarti.",
		"«Vorrei tanto» dice {other}, e suona sincero. «Ma questa sera è già impegnata, se non altro dalla stanchezza.» Il rifiuto è gentile, e non chiude niente, se non questa sola sera.",
		"C'è una lunga pausa, poi {other} distoglie lo sguardo, con aria di scusa. «Perdonami. Stasera ho bisogno di stare con i miei pensieri. Non dipende da te.» Le parole sono gentili, e la porta che lasciano rimane aperta.",
	},
	["rom.scene.date.walk.refuse"] = {
		"{other} guarda la strada e scuote la testa, con una risata dispiaciuta. «Una passeggiata no, non stasera. Mi sembra di non aver fatto altro che camminare tutto il giorno.» Una breve stretta di mano addolcisce il rifiuto.",
		"«Non stasera» dice {other}, con dolcezza. «Arrancherei dietro di te, e per strada meriti una compagnia migliore.» È un rifiuto, ma così gentile che quasi non punge.",
	},
	["rom.scene.date.supper.refuse"] = {
		"{other} lancia un'occhiata alla sala affollata e fa una piccola smorfia di scusa. «Cena no, non stasera. Non riuscirei a mandar giù un boccone, e starei lì a giocare col cibo.» Il sorriso che segue ti chiede di non prendertela.",
		"«In un altro momento mi farebbe davvero piacere» dice {other}, e il rammarico è sincero. «Stasera ho la testa piena e niente appetito. Mi perdoni?» Non c'è niente da perdonare, e lo sguardo che vi scambiate lo dice.",
	},
	["rom.scene.date.stargaze.refuse"] = {
		"{other} alza gli occhi al cielo, poi torna a guardarti e scuote la testa con una risata leggera. «Le stelle non scappano. Stasera il sonno mi ha già preso a metà, e finirei per crollarti sulla spalla.» È detto con affetto, e il calore resta anche ora che la serata finisce.",
		"«Non stasera» dice {other}, con un'occhiata di scusa verso il buio. «Ho troppo sonno per alzare gli occhi, e le stelle meritano di meglio di uno sbadiglio.» Un sorriso dispiaciuto, un breve tocco delle dita, e il momento passa senza lasciare spine.",
	},
	["rom.scene.date.night.refuse"] = {
		"{other} ti prende la mano e la tiene a lungo prima di rispondere. «Non stanotte. Voglio che sia il momento giusto, e stanotte non lo è.» Un bacio sulle nocche, lieve e senza fretta, dice il resto: tra voi non si è perso niente.",
		"«Resta ancora un poco, ma non tutta la notte» dice piano {other}, la fronte appoggiata alla tua. «Ho una stanchezza che arriva alle ossa, e meriti di più di qualcuno che dorme già.» Un abbraccio sulla porta, lungo e caldo, e poi una buonanotte sommessa che non porta con sé nessuna ferita.",
	},
	---------------------------------------------------------------------------
	-- a private thought after a flirt
	---------------------------------------------------------------------------
	["rom.inner.welcome.t1.n1"] = {
		"Un sorriso restituito senza pensarci un attimo. Me lo rigirerò in testa per tutto il giorno.",
		"Be', è andata meglio di quanto il mio coraggio meritasse.",
		"{other} non ha distolto lo sguardo. Nemmeno io, e adesso mi scottano le orecchie.",
	},
	["rom.inner.welcome.t1.n2"] = {
		"È successa una cosa piccola, e non mi sembra piccola per niente.",
		"Dovrei andare avanti come se niente fosse. Il passo, però, si è fatto leggero da solo.",
		"In quella risposta c'era calore. Per oggi non chiedo altro alla strada.",
	},
	["rom.inner.welcome.t1.n3"] = {
		"Piano, cuore mio. Una parola gentile è una porta socchiusa, non un portone spalancato.",
		"Mi sorprendo a sorridere al nulla. Solo che non è il nulla, e lo so bene.",
		"{other} ha riso, e di una risata vera. Vorrei proprio sentirla ancora.",
	},
	["rom.inner.cold.t1.n1"] = {
		"Cortese, garbato e chiuso come una finestra con le imposte accostate. Va bene così.",
		"Non è un no. Non è niente, a dire il vero. Mi riprendo il coraggio e lo metto da parte per un altro giorno.",
		"{other} mi ha sorriso come si sorride al tempo che fa. Una risposta gentile, e chiara.",
	},
	["rom.inner.cold.t1.n2"] = {
		"Una risposta tiepida come il focolare del giorno prima. Si sopravvive.",
		"Forse ho scelto il momento sbagliato. Forse quello giusto non esiste. In ogni caso, nessun danno.",
		"Un cenno educato e uno sguardo altrove. Riconosco un garbato cambio di discorso quando lo incontro.",
	},
	["rom.inner.cold.t1.n3"] = {
		"Le mie guance sono più calde della risposta. È il momento di trovare qualcosa di molto interessante da guardare.",
		"Miravo al cuore e ho colpito le buone maniere. Ottime maniere, almeno.",
		"Chi non risica non rosica, si dice. Io ho risicato e non ho perso niente. O quasi.",
	},
	["rom.inner.refuse.t1.n1"] = {
		"Un no gentile resta un no. Mi tengo stretta la parte gentile.",
		"{other} l'ha detto con garbo, e lo pensava davvero. Saprò rispettarlo, appena mi si raffredda la faccia.",
		"Quella porta è chiusa, dunque. Quella accanto, l'amicizia, sembra ancora aperta.",
	},
	["rom.inner.refuse.t1.n2"] = {
		"Chiaro, e senza cattiveria. Meglio di un forse da aspettare per settimane.",
		"Ecco una piccola speranza che se ne va per conto suo. La lascio andare senza fare storie.",
		"La prossima volta leggerò i segnali prima di aprire bocca. C'erano, i segnali; avevo solo voglia di non vederli.",
	},
	["rom.inner.refuse.t1.n3"] = {
		"Brucia un poco. Passerà: i rovi mi hanno fatto di peggio.",
		"Non tutti, su questa strada, sono fatti per me. Non è colpa di nessuno.",
		"Quando le nostre strade si incroceranno di nuovo sorriderò, e sul serio. Un rifiuto non è un litigio.",
	},
	["rom.inner.welcome.t2"] = {
		"Il fuoco è basso, {other} mi sta accanto, e per una volta non devo essere da nessun'altra parte.",
		"«Resta», sottovoce, quasi un respiro. Non c'era bisogno di chiederlo due volte.",
		"Qualunque cosa mi chieda la strada domani, stanotte può chiederla a qualcun altro.",
	},
	["rom.inner.cold.t2"] = {
		"Stanchezza, credo, più che poca voglia. Basteranno una mano sulla spalla e una notte tranquilla.",
		"Stanotte no, allora. La notte è lunga, e abbastanza gentile anche senza chiederle di più.",
		"{other} ha negli occhi una giornata faticosa. Il calore posso tenerlo da parte per un'altra sera.",
	},
	["rom.inner.welcome.glance"] = {
		"Uno sguardo trattenuto apposta un battito di troppo, e ricambiato. Chi l'avrebbe detto che gli occhi parlassero tanto?",
		"Volevo solo guardare e poi distogliere gli occhi. Chissà come, nessuno dei due ci è riuscito.",
		"{other} mi ha {g:sorpreso|sorpresa} a guardare e ha sorriso. Addio discrezione.",
	},
	["rom.inner.welcome.compliment"] = {
		"L'ho detto con semplicità ed è arrivato piano, come doveva. Non tutte le cose vere vengono accolte così bene.",
		"Un complimento, e un rossore per risposta. Sospetto che il mio fosse più acceso.",
		"{other} ci ha riso sopra, poi mi ha {g:ringraziato|ringraziata} lo stesso, più a bassa voce. È quella seconda parte che mi tengo.",
	},
	["rom.inner.welcome.gift"] = {
		"Una cosina raccolta lungo la strada, tenuta in mano come se pesasse di più. Forse pesa davvero di più.",
		"Per timidezza stavo quasi per lasciarlo in tasca. Meno male che non l'ho fatto.",
		"{other} ha rigirato due volte il piccolo dono prima di riporlo con cura. Mi scalderà per un giorno o due.",
	},
	["rom.inner.welcome.walk"] = {
		"Fianco a fianco, senza dire granché. La strada non è mai stata così corta.",
		"I nostri passi hanno preso lo stesso ritmo senza volerlo. Io me ne sono {g:accorto|accorta}, e credo anche {other}.",
		"Una passeggiata è una richiesta modesta. Ma il sì che le risponde può valere moltissimo.",
	},
	["rom.inner.welcome.invite"] = {
		"Un posto allo stesso tavolo, a lavoro finito. Cercherò di non contare le ore.",
		"Un sì, senza esitare. Avevo pronto un discorso intero per il caso di un no; lo terrò per un'altra occasione.",
		"Ho chiesto solo un po' di compagnia e due parole. Il sì è arrivato con un sorriso in più.",
	},
	["rom.inner.welcome.other"] = {
		"Quel sorriso mi ha fatto piacere, poi mi è sembrato preso in prestito. C'è chi mi aspetta e merita di meglio.",
		"Una cosa innocua, mi dico. La coscienza non sembra convinta.",
		"Da {other} solo gentilezza, e mi è piaciuta; eppure continuo a pensare a un altro viso. Non è un gioco per me, questo.",
	},
	["rom.inner.cold.other"] = {
		"Fresca come l'acqua di pozzo, quella risposta. Meglio così: il mio cuore ha già un posto dove stare.",
		"Quasi ringrazio per quella freddezza. Mi ha ricordato quale sorriso preferirei inseguire.",
		"Lezione imparata. I miei sorrisi hanno già una casa; farei bene a smettere di prestarli in giro.",
	},
	["rom.inner.welcome.beloved"] = {
		"Ancora adesso basta un mio sguardo per far arrossire {other}. E ancora adesso arrossisco anch'io.",
		"Non c'è nessuno a cui preferirei dire sciocchezze dolci. Per fortuna, qui sono sempre ben accolte.",
		"Casa non è un luogo, credo. È questo: una parola piccola e un sorriso che conosco a memoria.",
	},
	["rom.inner.refuse.courtship"] = {
		"Credevo che stessimo andando da qualche parte. Forse è ancora così, solo più piano di quanto sperassi.",
		"Da chiunque altro un no pungerebbe. Da {other} fa male davvero. Lascerò passare del tempo, e farò un passo indietro.",
		"Corteggiare non vuol dire possedere. Lo sapevo; adesso tocca metterlo in pratica.",
	},
	["rom.samesex.acq.f.n1"] = {
		"Oh, sono diventata rossa, vero? Sei gentile e mi piace parlare con te, ma sono gli uomini ad attirarmi. Solo loro.",
		"È... molto dolce. Però devo dirtelo chiaro: le donne non mi attirano. Il mio cuore è sempre corso verso gli uomini.",
		"Perdona se arrossisco come una ragazzina. Ne sono onorata, davvero, ma un giorno spero di stringere la mano di un uomo, non di una donna.",
	},
	["rom.samesex.acq.f.n2"] = {
		"Non so più dove guardare. Sei stata una buona compagnia, ma non sono fatta per amare le donne; io sogno gli uomini.",
		"È bello sentirselo dire, e mi hai un po' confusa. Ma la verità è semplice: mi attirano gli uomini, non le donne.",
		"Accidenti. Non voglio ferirti, quindi sarò chiara: quando immagino qualcuno accanto al mio focolare, è sempre un uomo.",
	},
	["rom.samesex.acq.m.n1"] = {
		"Ah. Mi hai colto alla sprovvista, lo ammetto. Mi fa piacere la tua compagnia, ma io sono uno da donne, e solo da donne.",
		"Non so bene cosa dire, quindi lo dico senza giri: gli uomini non mi muovono il cuore. Io spero in una donna.",
		"Ah, sono diventato rosso come un tizzone di forgia. Sei buona compagnia, amico, ma a me attirano le donne. Da sempre.",
	},
	["rom.samesex.acq.m.n2"] = {
		"Lo dici con garbo, si vede, e mi hai un po' messo in imbarazzo. Ma gli uomini non mi attirano; penso alle donne.",
		"Questa non me l'aveva mai detta nessuno. Ti ringrazio, ma il mio cuore va in cerca di una donna, non di un uomo.",
		"Preferisco essere sincero che goffo, anche se sto riuscendo in entrambe le cose. Io corteggio le donne. Il mio cuore sta lì, e solo lì.",
	},
	["rom.samesex.cheerful.f.far"] = {
		"Che dolce! Mi hai fatto arrossire, ma a farmi girare la testa è solo un uomo, magari con la barba e battute pessime.",
		"Hai una lingua gentile, viaggiatrice! Serbala per qualcun altro, però: il mio sguardo corre dietro ai ragazzi, mai alle ragazze.",
	},
	["rom.samesex.cheerful.f.near"] = {
		"Sciocchina, mi farai rovesciare il tè! Ti voglio un bene dell'anima, ma il cuore mi salta in petto solo per un uomo: resti la mia amica del cuore.",
		"Basta, mi fai ridere troppo! Io ho sempre avuto un debole per gli uomini, da che ricordo. Però le nostre serate di chiacchiere restano, vero, cara?",
	},
	["rom.samesex.cheerful.m.far"] = {
		"Che complimento sfacciato, e me lo prendo col sorriso! Ma i miei occhi seguono solo le donne, quindi nessun danno, viaggiatore.",
		"Le parole gentili mi fanno sempre piacere! Però è il sorriso di una donna che mi fa tremare le ginocchia, non quello di un uomo: chiudiamola con un cenno allegro.",
	},
	["rom.samesex.cheerful.m.near"] = {
		"Per poco non mi strozzavo con la birra! Ti voglio bene davvero, ma io sono fatto per le donne, da capo a piedi. Versane un altro e resta il mio compare.",
		"È la cosa più carina che mi abbiano detto in tutta la settimana! Però il mio cuore corre dietro alle donne, e solo a loro. Resti il miglior amico che ho.",
	},
	["rom.samesex.child.dwarf.f"] = {
		"Che tu sia benedetta, ragazza, ma è un barbuto a farmi battere il cuore, mai una donna. Voglio un marito e una nidiata di figli che ruzzolano attorno alla forgia.",
		"No, non voglio che tu ci speri. Gli uomini sono il mio debole, più fuligginosi sono e meglio è, e intendo dare a un fortunato una culla piena di eredi Bronzebeard.",
		"Sei dolce, ma a me piacciono gli uomini, soltanto loro. Sogno una casa di pietra a Kharanos e un bambino in braccio che canta le vecchie canzoni del clan.",
	},
	["rom.samesex.child.dwarf.m"] = {
		"Hai la lingua d'argento, ma con me è fiato sprecato. Ho sempre guardato solo le ragazze. Voglio una moglie e un figlio che prenda il mio martello quando il braccio cederà.",
		"No, ragazzo. La mia barba è fatta perché la tiri una donna, e un giorno avrò una tavolata di figli e figlie che litigano per l'ultimo goccio di birra.",
		"Sono un uomo che cerca una donna, semplice come il granito. Voglio sposarmi e vedere il nome di mio padre inciso di nuovo sopra una culla nuova.",
	},
	["rom.samesex.child.gnome.f"] = {
		"Che pensiero carino! Ma i miei ingranaggi girano solo per gli uomini, temo. Voglio un marito e un bambino che mi passi le chiavi inglesi a Tinker Town.",
		"No, no, per me ci sono gli uomini, da sempre. Ho già i progetti di un'officina accogliente, un marito e almeno tre figli. Progetti molto dettagliati.",
		"Sei dolce, ma sono attratta dagli uomini. Mi piacerebbe sposarne uno e vedere una figlia mia costruire il primo congegno a molla prima ancora di camminare.",
	},
	["rom.samesex.child.gnome.m"] = {
		"Che lusinga, davvero, ma la mia bussola punta solo verso le donne. Vorrei una moglie, e un figlio che faccia fin troppe domande, proprio come suo padre.",
		"Sono un tipo da donne, temo. Un giorno voglio una moglie al banco accanto e un piccolo addormentato in una culla costruita da me, con un dondolo a carica.",
		"Non è il mio circuito, amico. Mi accendono le donne, non gli uomini. Darei ogni mia invenzione per una moglie e un figlio tutto mio.",
	},
	["rom.samesex.child.human.f"] = {
		"La tua gentilezza mi scalda, davvero, ma il mio cuore non si è mai piegato verso una donna. Voglio un marito accanto al fuoco e una culla tutta mia.",
		"Non posso risponderti come speri. Sono gli uomini che guardo, da sempre, e sogno una fattoria piena delle voci dei miei figli e delle mie figlie.",
		"No, cara, il mio sguardo cade sugli uomini della mietitura, non sulle donne. Un giorno ne sposerò uno e cullerò un bambino mio, come mia madre cullava me.",
	},
	["rom.samesex.child.human.m"] = {
		"Non ti illuderò: il mio cuore ha sempre risposto solo alla voce di una donna. Voglio una moglie, un campo nell'Elwynn e un figlio a cui insegnare l'aratro.",
		"Detto con garbo, lo sento, ma sono le donne a farmi voltare. Ho una ragazza a Lakeshire, e prego di riempire una casa di figli prima di ingrigire.",
		"Non io, amico. Desidero una donna, da sempre, e il giorno in cui stringerò una figlia nata da noi due sarà il più bello della mia vita.",
	},
	["rom.samesex.child.nightelf.f"] = {
		"Le tue parole sono gentili, ma in ogni stagione che ho vissuto il mio cuore si è volto agli uomini. Ora che invecchiamo, desidero una figlia tutta mia.",
		"Per secoli non ho mai pensato ai figli. Da Hyjal non penso ad altro. Amo gli uomini, soltanto loro, e voglio un marito e un bambino sotto la luna.",
		"No, mia cara. È un uomo che aspetto tra gli alberi di Teldrassil, e con lui un bambino da chiamare per nome sotto la luce di Elune.",
	},
	["rom.samesex.child.nightelf.m"] = {
		"Mi dispiace, ma il mio cuore si è sempre mosso solo per le donne. Il mondo ci ha insegnato che possiamo morire. Voglio una moglie, e un figlio che vada avanti dopo di me.",
		"Sei gentile. Eppure è con una donna che spero di camminare tra i pozzi lunari, ed è un figlio nostro che spero di portare sulle spalle per Darnassus.",
		"I miei occhi seguono le cacciatrici, mai i cacciatori. Prima di Hyjal avrei atteso un'era; ora voglio una moglie e una culla finché ho ancora tempo.",
	},
	["rom.samesex.child.orc.f"] = {
		"Hai coraggio, te lo riconosco. Ma il mio sangue si scalda solo per un uomo, e da lui voglio figli forti, nati liberi, mai dentro un campo.",
		"No. È un uomo che voglio accanto a me nel Durotar. Io sono cresciuta dietro mura umane; i miei figli cresceranno sotto il cielo rosso.",
		"Ti rispetto, ma il mio cuore batte per gli uomini, come sempre. Un giorno darò a mia figlia la sua prima ascia, con suo padre a guardare.",
	},
	["rom.samesex.child.orc.m"] = {
		"Sei audace, e l'audacia mi piace. Ma voglio una donna, solo una donna, e un figlio che porti il nome del mio clan quando la maledizione sarà dimenticata.",
		"No. I miei occhi cercano le donne del clan. Ho passato la giovinezza in un campo; voglio che i miei figli e le mie figlie conoscano solo il cielo aperto.",
		"Lok'tar, ma no. È il fuoco di una donna che desidero. Prenderò moglie, e nostro figlio nascerà libero nel Durotar.",
	},
	["rom.samesex.child.tauren.f"] = {
		"Il tuo cuore è gentile, ma il mio cammina verso gli uomini della mandria, mai verso le donne. Voglio un marito e una bambina a cui cantare sotto il cielo aperto.",
		"No, anima gentile. La Madre Terra mi ha fatta per amare un uomo, e spero che mi doni un vitellino, una piccola figlia a cui intrecciare la criniera.",
		"Sono attratta dagli uomini, solo da loro. Un giorno voglio un compagno, e un figlio che muova i primi passi incerti nell'erba di Mulgore.",
	},
	["rom.samesex.child.tauren.m"] = {
		"Mi onori, ma il mio cuore risponde solo alle donne. Spero che la Madre Terra mi conceda una moglie, e un figlio che cammini con me dietro le mandrie.",
		"No. Cerco una donna con cui dividere la tenda, e sogno un vitellino mio, un figlio aggrovigliato nella mia criniera.",
		"Mi attirano le donne, amico. Una primavera voglio guardare mia figlia correre tra i kodo di Mulgore.",
	},
	["rom.samesex.child.troll.f"] = {
		"Che dolcezza, ma questo cuore balla solo per gli uomini. Voglio un marito e un bambino da presentare ai loa, un giorno.",
		"No, no. A questa troll piacciono gli uomini, da sempre. Me ne troverò uno forte a Sen'jin e crescerò un cucciolo con zanne grandi come le sue.",
		"Gli spiriti mi hanno fatta per le braccia di un uomo, non di una donna. Voglio bambini che corrono sulle Echo Isles quando le riprenderemo.",
	},
	["rom.samesex.child.troll.m"] = {
		"Lusinghi questo troll, ma lui ha occhi solo per le donne. Voglio una moglie e un figlio a cui insegnare la lancia, per i loa.",
		"Non fa per me. Il mio debole sono le donne. Voglio dei piccoli con le mie zanne che inseguono i granchi sulla spiaggia di Sen'jin.",
		"No. Questo cuore batte per una donna, e voglio una figlia che cresca libera dall'ombra di Zalazane.",
	},
	["rom.samesex.close.f.n1"] = {
		"Vieni qui, lascia che ti tenga le mani un momento. Ti voglio un bene immenso, ma non in quel modo; il mio cuore è sempre andato agli uomini. Per me non varrai mai di meno.",
		"Sei tutto per me, e vorrei poterti rispondere come speri. Ma mi attirano solo gli uomini. Quello che abbiamo è prezioso, e me lo tengo stretto tutto.",
		"Oh, cara mia. Non sono fatta per amare una donna così; sono gli uomini che desidero. Ma tu sei una sorella del cuore, e non ti lascerò andare mai.",
	},
	["rom.samesex.close.f.n2"] = {
		"Non fingerò che non mi abbia toccato il petto, sentirtelo dire. Ma ho sempre amato solo uomini. Resti la mia amica più cara, e lo sarai sempre.",
		"Mi hai affidato una cosa tenera, e la terrò con delicatezza. Il mio cuore va agli uomini, è sempre andato lì. Tra noi non si rompe niente.",
		"Sst, non fare quella faccia preoccupata. Le donne non mi attirano, tutto qui. Per te camminerei ancora nel fuoco, e lo sai.",
	},
	["rom.samesex.close.m.n1"] = {
		"Fratello, vieni qui. Mi sei caro come nessuno al mondo, ma a me attirano le donne, solo le donne. Non pensare mai di avermi perso per questo.",
		"So quanto ti è costato dirlo, e lo rispetto. Il mio cuore si volge alle donne; non può essere altrimenti. Ma ormai sei di famiglia, e questo resta.",
		"Piano, piano. Non hai rovinato niente. Sono un uomo che ama le donne, tutto qui. Resti quello di cui mi fido più di tutti.",
	},
	["rom.samesex.close.m.n2"] = {
		"Hai un cuore grande, e mi fa piacere che abbia trovato me, anche così. Ma io amo le donne, non posso cambiarlo. Avrai sempre un posto accanto al mio fuoco.",
		"Non abbassare la testa. Mi hai toccato più di quanto sappia dire. Solo che mi attirano le donne. Il nostro legame vale più dell'oro, e tiene.",
		"Preferirei perdere il braccio destro che perderti come amico. Quindi ascoltami con calma: gli uomini non mi attirano. Tra noi non cambia altro.",
	},
	["rom.samesex.duty.dwarf.f"] = {
		"Il mio cuore corre verso gli uomini, cara, e c'è anche il dovere. I Dark Iron calano dalla Searing Gorge, i trogg rodono le profondità. Ironforge ha bisogno di figli, o le sale tacciono.",
		"Mia nonna diceva che una stirpe che finisce è un fuoco spento. Amo gli uomini, non le donne, e terrò accesa la mia con figli e figlie, per il clan.",
	},
	["rom.samesex.duty.dwarf.m"] = {
		"Sono le donne che cerco, ragazzo, e il clan me lo chiede pure. Abbiamo perso una generazione nelle guerre, e i Dark Iron vengono ancora. Ironforge vuole figli alla porta.",
		"Mio padre mi insegnò che un clan si conta in culle, non in oro. Io amo le donne, e darò ai Bronzebeard i figli che gli spettano.",
	},
	["rom.samesex.duty.gnome.f"] = {
		"A me piacciono gli uomini, e i numeri mi spaventano. Metà di noi è morta quando Gnomeregan è caduta, e i trogg assaltano ancora le gallerie. Servono bambini, o diventiamo una nota a margine.",
		"Mia nonna conta i profughi di Tinker Town ogni inverno, e ogni inverno sono di meno. Amo gli uomini, e darò al nostro popolo i figli che gli servono.",
	},
	["rom.samesex.duty.gnome.m"] = {
		"Le donne, soltanto loro. E noi gnomi abbiamo un conto da far tornare: Gnomeregan ci è costata gran parte del popolo, e i trogg colpiscono ancora. Ogni bambino che nasce conta.",
		"Mio padre diceva sempre che un popolo piccolo non può permettersi di rimpicciolire. Amo le donne, e farò i miei conti con una moglie e dei figli, per tutti noi.",
	},
	["rom.samesex.duty.human.f"] = {
		"Io amo gli uomini, non le donne, e c'è dell'altro. Nel Westfall i Defias seppelliscono qualcuno ogni settimana. Stormwind ha bisogno di figli, e voglio dare la mia parte.",
		"Mia nonna perse tre fratelli per mano degli orchi e diceva che un regno vive nelle sue culle. Io guardo agli uomini, e a un marito per i piccoli che servono a Stormwind.",
	},
	["rom.samesex.duty.human.m"] = {
		"Il mio cuore va alle donne, e Redridge mi ha insegnato perché conta. Gli gnoll si prendono un contadino a settimana. Se non cresciamo figli, il regno si svuota.",
		"I vecchi soldati di Stormwind dicono che ogni branda vuota aspetta un figlio che la occupi, un giorno. Il mio amore è per le donne, e con una moglie farò la mia parte per Stormwind.",
	},
	["rom.samesex.duty.nightelf.f"] = {
		"Sono attratta dagli uomini, non dalle donne. E ora siamo mortali: ogni Sentinella che cade nell'Ashenvale è perduta per sempre. Il nostro popolo ha bisogno di figlie, e io le darò.",
		"Le sacerdotesse dicono che i kaldorei devono imparare a contare le nascite, come chi vive poco. Il mio cuore sceglie gli uomini, e aiuterò a riempire di bambini le radure vuote.",
	},
	["rom.samesex.duty.nightelf.m"] = {
		"Le donne hanno il mio cuore, la foresta il mio dovere. Satiri e asce dell'Orda dissanguano l'Ashenvale ogni giorno, e non viviamo più per sempre. Il nostro popolo deve avere figli.",
		"Mia madre dice che Teldrassil sarà solo rami vuoti se non cresceremo figli e figlie a riempirla. Io amo le donne, e intendo darle ascolto.",
	},
	["rom.samesex.duty.orc.f"] = {
		"Voglio gli uomini, non le donne. E i clan hanno bisogno di figli: i cannoni di Tiragarde sparano sulla nostra costa, i centauri razziano le Barrens. Ogni piccolo orco è un guerriero per il Durotar.",
		"Nel mio clan si dice che un nome senza figli muore due volte. Il mio cuore sceglie gli uomini, e porterò avanti il nostro nome per l'Orda.",
	},
	["rom.samesex.duty.orc.m"] = {
		"Io voglio le donne, non gli uomini. E l'Orda ha bisogno di sangue giovane: i Kul Tirani tengono Tiragarde, i quilboar razziano dalle Barrens. Senza figli e figlie, i clan si assottigliano.",
		"Mio nonno diceva che i clan sono già morti una volta, nei campi; non li lasceremo morire di nuovo. Amo le donne, e darò figli al mio clan.",
	},
	["rom.samesex.duty.tauren.f"] = {
		"Amo gli uomini, non le donne. E la tribù è assottigliata: Kolkar e Galak razziano le pianure ogni stagione. La Madre Terra ci chiede vitelli, e io le darò dei piccoli.",
		"Cairne dice che le tribù ora sono una sola, e un popolo solo deve crescere per restare vivo. Amo gli uomini, e crescerò figli per Thunder Bluff.",
	},
	["rom.samesex.duty.tauren.m"] = {
		"Sono le donne, non gli uomini, ad avere il mio cuore. E i centauri vengono per le mandrie ogni stagione; perdiamo guerrieri che non possiamo perdere. La tribù ha bisogno di figli e figlie, o Mulgore si svuota.",
		"Gli anziani insegnano che ogni vitello è un dono della Madre Terra a tutta la tribù. Amo le donne, e porterò quel dono a casa, con figli miei.",
	},
	["rom.samesex.duty.troll.f"] = {
		"Questo cuore va agli uomini, non alle donne. E i Darkspear sono pochi. Zalazane tiene le nostre isole, e ogni giorno qualcuno cade. La tribù ha bisogno di figli.",
		"La vecchia nonna diceva che una tribù senza bambini smette di essere una tribù. Amo gli uomini, e darò ai Darkspear quello che serve.",
	},
	["rom.samesex.duty.troll.m"] = {
		"Cerco le donne, non gli uomini. E i Darkspear non possono lasciare vuota nemmeno una culla: siamo pochi dalle Broken Isles, e i predoni arrivano ogni giorno. La tribù ha bisogno di figli.",
		"Vol'jin ci dice che la tribù deve crescere di nuovo o sparire. Questo troll ama le donne, e darà ai Darkspear figli forti.",
	},
	["rom.samesex.fierce.f.far"] = {
		"Audace, e l'audacia mi piace. Ma accanto a me, in battaglia e al focolare, voglio un uomo. Cercati un altro fuoco.",
		"Io parlo dritto, quindi eccoti la verità: sono gli uomini a infiammarmi, non le donne. Nessuna offesa presa, nessuna data.",
	},
	["rom.samesex.fierce.f.near"] = {
		"Hai fegato, sorella, e lo onoro. Ma il mio sangue si scalda solo per gli uomini. Abbiamo combattuto fianco a fianco, e lo faremo ancora.",
		"Di tutte le donne che conosco, sei quella a cui affiderei le spalle. Il cuore no: quello va solo agli uomini. Amiche fino alla fine.",
	},
	["rom.samesex.fierce.m.far"] = {
		"Dici quello che pensi, e lo rispetto. Ti dico il mio: io voglio le donne, nient'altro. Ora sappiamo entrambi come stanno le cose.",
		"Nessun uomo mi ha mai acceso, e nessuno lo farà. Per le donne combatto e per le donne sospiro. Rispetto a te per averlo chiesto.",
	},
	["rom.samesex.fierce.m.near"] = {
		"Hai fegato, fratello, più di tanti. Ma il mio cuore batte per le donne e non si lascia piegare. Stringimi il braccio: cavalchiamo ancora insieme.",
		"Per te sanguinerei su qualsiasi campo. Ma l'amore lo do solo alle donne, sempre. Non azzardarti a diventare silenzioso con me per questo.",
	},
	["rom.samesex.forsaken.f.n1"] = {
		"In questo petto è rimasto poco cuore, e quel poco conosce ancora solo gli uomini. Tienti il tuo calore; questo corpo non ne ha da restituire.",
		"Anche morta, resto quella che ero: una donna che guardava gli uomini. La tomba di mio marito è a Brill. Lì è finito il mio ultimo calore.",
		"Ho la pelle fredda e il cuore è quasi polvere, ma quella polvere ricorda ancora di aver voluto un uomo. Non una donna, cara. Nemmeno adesso.",
	},
	["rom.samesex.forsaken.f.n2"] = {
		"Ho amato un uomo, a Lordaeron, quando ancora respiravo. Lo amo ancora, come posso. Il resto di me appartiene alla Dama Oscura, e niente di me si volge alle donne.",
		"Mio marito riderebbe a vedere questa scena. No, cara. In vita ero una donna per gli uomini e lo sono nella morte, e Sylvanas ha il resto di me.",
		"Tra il ricordo di mio marito e il lavoro per la Dama Oscura non resta spazio, e per una donna non ce n'è mai stato.",
	},
	["rom.samesex.forsaken.m.n1"] = {
		"Quel che batte in me, quando batte, batte ancora per le donne. Questa carcassa fredda non può darti altro che una risposta onesta.",
		"Ho lasciato la vita da uomo che amava le donne, e la tomba non l'ha cambiato. Il nome di mia moglie è l'unico calore che mi resta, amico.",
		"Mezzo ossa e mezzo cuciture, ecco cosa sono. Eppure quel poco cuore che ho tenuto è sempre stato per una donna, mai per un uomo. Scherzo macabro, vero?",
	},
	["rom.samesex.forsaken.m.n2"] = {
		"Mia moglie morì nella pestilenza, viva fino alla fine. La custodisco in ciò che resta di me. Il resto serve la Dama Oscura. Per un uomo non c'è posto.",
		"No. In vita volevo le donne, e nella morte voglio solo la vittoria della Dama Oscura. In nessuna delle due c'è posto per un uomo.",
		"Ricordo le mani di mia moglie, calde, ad Andorhal. È l'unico cuore che mi resta, e Sylvanas comanda il resto. Niente di esso cerca un uomo.",
	},
	["rom.samesex.friend.f.n1"] = {
		"Mi hai illuminato la giornata, a dirmelo. Ma il mio cuore risponde solo agli uomini. Tu e io restiamo amiche, e questo non cambia.",
		"Sono lusingata oltre ogni parola, davvero. Però io mi innamoro degli uomini, mai delle donne. Siediti con me lo stesso: resti mia amica.",
		"È la cosa più carina che sento da un mese. Ma io amo gli uomini, soltanto loro. Non osare smettere di essermi amica per questo.",
	},
	["rom.samesex.friend.f.n2"] = {
		"Che tesoro che sei. Mi hai commossa, davvero. Ma ho sempre voluto solo un uomo accanto. Il tuo posto da amica resta tuo, sempre.",
		"Arrossire, io? Sì, un poco. Il mio cuore guarda agli uomini e non si volta, ma non c'è nessuna con cui berrei più volentieri che con te.",
		"Sono onorata che tu mi guardi così. Ma le donne non mi attirano; gli uomini sì. Quello che siamo da amiche resta com'è.",
	},
	["rom.samesex.friend.m.n1"] = {
		"Accidenti! Mi fai sorridere come uno sciocco. Però mi attirano le donne, solo loro. Ma sei mio amico, e questo non si muove di un passo.",
		"È una bella cosa da dire a un uomo, e sono fiero che tu l'abbia detta a me. Ma il mio cuore guarda alle donne. Restiamo amici, tu e io.",
		"Ebbene, sono lusingato, e non fingerò il contrario. Ma io voglio una donna, non un uomo. La nostra amicizia resta salda come prima.",
	},
	["rom.samesex.friend.m.n2"] = {
		"Mi hai scaldato un vecchio cuore. Non posso darti quello che chiedi: amo le donne, non gli uomini. Ma un amico l'avrai, finché sto in piedi.",
		"Sono onorato, davvero. Solo che un uomo non mi ha mai attirato, e non succederà. Siediti, prendi una birra, e andiamo avanti da amici quali siamo.",
		"Pochi lo direbbero così apertamente, e lo rispetto. Ma io corteggio le donne. Resti l'amico che vorrei alle mie spalle.",
	},
	["rom.samesex.gruff.f.far"] = {
		"No. A me piacciono gli uomini. È tutto qui, e senza offesa.",
		"Risparmia il fiato. Ho sempre guardato solo gli uomini, e non cambierà. Buona giornata.",
	},
	["rom.samesex.gruff.f.near"] = {
		"Mah. Hai un lato tenero, te lo concedo. Ma a me vanno gli uomini, da sempre. Ora siediti e bevi con me come se niente fosse.",
		"Non farmelo ripetere. Il mio cuore sceglie gli uomini, non le donne. Resti mia amica, e chi ti dà fastidio se la vede con me.",
	},
	["rom.samesex.gruff.m.far"] = {
		"Non fa per me. Sono uno che cerca una donna, punto e basta. Nessun rancore.",
		"Mh. A farmi girare la testa sono le donne, forestiero. Non c'è altro da dire.",
	},
	["rom.samesex.gruff.m.near"] = {
		"Bah, sentimentale. Io sto con le donne, lo sai. Tra noi non cambia niente. Passami il pane.",
		"Per te prenderei un'ascia in pieno petto, lo sai. Ma io corteggio solo donne, e la storia finisce lì. Restiamo fratelli, intesi?",
	},
	["rom.samesex.guard.f"] = {
		"Sono di guardia, quindi in breve: mi attraggono gli uomini, non le donne. Prosegui pure, e stai lontana dai guai.",
		"Trenta notti su queste mura e nessuno mi ha detto niente di più dolce. Eppure lascerei il turno solo per un uomo. Strade sicure, amica.",
	},
	["rom.samesex.guard.m"] = {
		"Piano, piano. Io custodisco la porta, e il mio cuore lo tengo per le donne. Senza offesa, e la strada per te è aperta.",
		"Il capitano mi scuoierebbe se chiacchierassi in servizio, quindi te lo dico chiaro: mi piacciono le donne, solo le donne. Cammina sicuro in città.",
	},
	["rom.samesex.innkeeper.f"] = {
		"Verso da bere a chiunque entri, ma il cuore lo perdo solo per qualche uomo al bancone. Il prossimo bicchiere te lo offro io, cara, e finisce lì.",
		"Carino da parte tua, e da questo bancone ne ho sentite di peggio. Ma è per gli uomini che lascio la candela accesa alla finestra. La stanza resta tua per la notte.",
	},
	["rom.samesex.innkeeper.m"] = {
		"Pulisco questo bancone da vent'anni, e in tutto quel tempo dall'altra parte mi hanno colpito solo le donne. Resta, mangia, scaldati: questo posso offrirtelo.",
		"Detto con garbo, non ne dubito, ma il mio cuore di oste è sempre stato per le donne. In compenso lo stufato è caldo e il letto pulito.",
	},
	["rom.samesex.insist.f.far"] = {
		"No. Ti ho già risposto. Mi attirano gli uomini. Buona giornata.",
		"Ho dato la mia risposta, e resta quella. Uomini, non donne. Smettila, per favore.",
		"Di nuovo? La risposta è la stessa. Voglio un uomo. Finisce qui.",
	},
	["rom.samesex.insist.f.n1"] = {
		"Ne abbiamo già parlato, e la mia risposta non è cambiata. Mi attirano gli uomini, non le donne. Ti prego, lasciamola lì.",
		"Me lo chiedi di nuovo, e di nuovo ti rispondo con la gentilezza della prima volta: il mio cuore va agli uomini. Non chiedermelo più.",
		"Ti ho detto dove sta il mio cuore, e sta con gli uomini. Ti chiederei di non tornarci sopra.",
	},
	["rom.samesex.insist.f.n2"] = {
		"No. Lo stesso no di prima, e domani sarà uguale. Io amo gli uomini, e la cosa finisce qui.",
		"La mia risposta la conosci già. Le donne non mi attirano, e chiederlo ancora non cambierà nulla. Parliamo d'altro.",
		"Basta, per favore. Sono stata sincera con te ogni volta. Voglio un uomo. Vorrei che ci fermassimo qui.",
	},
	["rom.samesex.insist.f.near"] = {
		"Ti prego, non chiedermelo ancora. Mi fa un po' male dirti di nuovo di no. Mi attirano gli uomini, e voglio tenerti come amica. Lasciamo stare.",
		"Ne abbiamo già parlato, cara. La mia risposta è la stessa: gli uomini, solo loro. Se insisti temo che si metta tra noi, e non lo voglio.",
		"Sono stanca di ripeterlo, e mi dispiace esserlo. Le donne non mi attirano. Lasciamola qui, per tutte e due, così restiamo come siamo.",
	},
	["rom.samesex.insist.m.far"] = {
		"No. La mia risposta l'hai avuta. Io sto con le donne. Buona giornata.",
		"Ho detto di no, e lo pensavo. Solo donne. Chiudiamola qui.",
		"Di nuovo? Stessa risposta. Voglio una donna. Abbiamo finito.",
	},
	["rom.samesex.insist.m.n1"] = {
		"Di questo abbiamo già parlato. Io guardo alle donne, non agli uomini, e non è cambiato dall'ultima volta. Lasciamo perdere.",
		"Ti ho già dato una risposta onesta. Te la ridò, senza durezza: amo le donne. Non chiedermelo più.",
		"Hai chiesto, e ho risposto, più di una volta ormai. Il mio cuore è per le donne. Lascia correre, ti prego.",
	},
	["rom.samesex.insist.m.n2"] = {
		"No. Stessa risposta di prima, e sarà la stessa la prossima volta. Le donne, amico. Solo le donne.",
		"Speravo che la cosa fosse chiusa. Gli uomini non mi attirano, e chiederlo non lo cambierà. Mettiamoci una pietra sopra.",
		"Adesso basta. Ho avuto pazienza e resterò cortese, ma la mia risposta è ferma: voglio una donna.",
	},
	["rom.samesex.insist.m.near"] = {
		"Fratello, ti prego. Ogni volta che chiedi devo dirti di nuovo di no, e ci logora tutti e due. Amo le donne. Lascia stare, e teniamo intera la nostra amicizia.",
		"Ancora questo discorso? Mi attirano le donne, e sarà sempre così. Se insisti un'altra volta temo che guasti quello che abbiamo, e mi dispiacerebbe.",
		"Mi brucia un po', sentirmelo chiedere ancora. La risposta è la stessa: le donne. Mi sei troppo caro per lasciare che questo continui a mettersi tra noi.",
	},
	["rom.samesex.melancholic.f.far"] = {
		"Che strano, essere desiderata in un giorno così grigio. Ma il mio cuore pende da sempre dalla parte degli uomini. Mi dispiace, davvero.",
		"Sei gentile anche solo ad accorgerti di me. Però ho sempre sospirato soltanto per gli uomini, e non voglio che tu speri invano.",
	},
	["rom.samesex.melancholic.f.near"] = {
		"Cara, vorrei poterti dare la risposta che speri. Ma ho sempre amato solo gli uomini, come la pioggia sa solo cadere. Resta accanto a me lo stesso.",
		"Mi fa un po' male dire di no proprio a te. Il mio cuore cerca gli uomini, l'ha sempre fatto. Le nostre lunghe chiacchierate alla finestra restano tue.",
	},
	["rom.samesex.melancholic.m.far"] = {
		"Parli con dolcezza, e te ne ringrazio. Ma gli unici volti che mi tormentano sono di donna. Perdonami.",
		"Ho amato e ho perso, e ogni volta era una donna. Sono fatto così. Mi spiace deluderti.",
	},
	["rom.samesex.melancholic.m.near"] = {
		"Hai sempre visto chiaro dentro di me. Allora ascoltami chiaro anche tu: solo le donne mi hanno mai tenuto il cuore. Eppure senza la tua amicizia mi perderei.",
		"Mi porto dentro una vecchia nostalgia per una donna che ho conosciuto, e non ho mai desiderato un uomo. Siediti con me un poco, come fanno gli amici.",
	},
	["rom.samesex.merchant.f"] = {
		"Le lusinghe non abbassano i miei prezzi, e nemmeno conquistano il mio cuore: quello va agli uomini, sempre e soltanto. Ti serve altro?",
		"Peso ogni moneta due volte, e conosco il mio cuore altrettanto bene: io voglio gli uomini. Allora, compri qualcosa?",
	},
	["rom.samesex.merchant.m"] = {
		"Un bel complimento, e pure gratis, il mio prezzo preferito. Ma vendo a tutti e corteggio solo le donne. Te lo incarto?",
		"Ogni affare su questo banco è onesto, quindi eccone un altro: sono attratto dalle donne, non dagli uomini. La merce resta lì da guardare.",
	},
	["rom.samesex.merciful.f.far"] = {
		"Grazie, è stato coraggioso da parte tua. Voglio essere sincera, con garbo: il mio cuore va solo agli uomini. Spero di non averti ferita.",
		"È stato dolce da parte tua chiedermelo, e mi ha commossa. Ma sono attratta dagli uomini, soltanto da loro. Va' serena, viaggiatrice.",
	},
	["rom.samesex.merciful.f.near"] = {
		"Vieni qui, lasciami stringerti le mani un momento. Ti voglio bene da amica con tutta me stessa, ma il mio cuore è fatto per gli uomini. Tra noi non si perde nulla.",
		"Non voglio che tu ti senta sciocca per questo. Tengo moltissimo a te, solo che ho sempre amato gli uomini, mai le donne. Resti la mia amica più cara.",
	},
	["rom.samesex.merciful.m.far"] = {
		"Sono onorato che tu lo dica, e lo penso davvero. Ma sono le donne ad attrarmi. Spero che tu trovi ciò che cerchi.",
		"Ti prego, non crucciarti. Hai chiesto con garbo e con garbo rispondo: amo le donne, non gli uomini. Prosegui in pace.",
	},
	["rom.samesex.merciful.m.near"] = {
		"Non lascerò che questo ti renda timido con me. Mi sei caro, ma ho occhi d'amore solo per le donne. Domani saremo amici come lo eravamo oggi.",
		"Grazie per avermelo confidato. Devo dirti il vero: cerco soltanto il cuore di una donna. Il tuo posto accanto al mio fuoco resta tuo.",
	},
	["rom.samesex.questgiver.f"] = {
		"Ho lupi sulle colline e lettere da consegnare, non c'è spazio per queste cose. E a dire il vero mi piacciono solo gli uomini. Accetti l'incarico?",
		"Gentile davvero, ma il cuore lo do agli uomini e le commissioni agli avventurieri. Per te è aperta solo la seconda strada.",
	},
	["rom.samesex.questgiver.m"] = {
		"Ci sono guai al mulino e banditi sulla strada, e tu mi porti parole dolci. Io corteggio le donne, amico. I banditi, però, sono tutti tuoi.",
		"Lasciami essere chiaro prima di darti questa mappa: sono le donne quelle che amo. Il lavoro, invece, te lo do volentieri.",
	},
	["rom.samesex.resolute.f.far"] = {
		"Ti rispondo chiaro. Io amo gli uomini, e nessun altro. Grazie comunque per la parola gentile.",
		"La mia risposta è no, e resterà no. Al mio fianco voglio un uomo, non una donna. Buon vento a te.",
	},
	["rom.samesex.resolute.f.near"] = {
		"Sarò onesta, perché a te devo l'onestà. Amo gli uomini, e questo in me è fermo come pietra. E tu sei mia amica: anche questo è fermo.",
		"No, cara. Il mio cuore va agli uomini e lì rimane. Ma io non vado da nessuna parte, e nemmeno la nostra amicizia.",
	},
	["rom.samesex.resolute.m.far"] = {
		"Sarò chiaro con te. Corteggio le donne e nessun altro. Buona giornata, viaggiatore.",
		"La mia risposta è semplice e non cambierà: voglio l'amore di una donna, non di un uomo. Va' pure, e nessun rancore tra noi.",
	},
	["rom.samesex.resolute.m.near"] = {
		"Sei mio amico, quindi ti meriti la verità. Amo le donne, le ho sempre amate e sempre le amerò. E alla mia tavola un posto per te ci sarà sempre.",
		"No, fratello. Il mio cuore è puntato sulle donne, fermo come una chiglia. Ma ciò che abbiamo costruito da amici regge, e continuerà a reggere.",
	},
	["rom.samesex.stoic.f.far"] = {
		"Ti ringrazio per la gentilezza. Il mio cuore è attratto soltanto dagli uomini, perciò devo rifiutare.",
		"È un'offerta gentile. Eppure è la compagnia di un uomo che cerco, mai quella di una donna. Fermiamoci qui.",
	},
	["rom.samesex.stoic.f.near"] = {
		"Mi onori, e non fingerò il contrario. Ma solo gli uomini hanno mai mosso il mio cuore. Ciò che ci lega come amiche resta, intatto.",
		"Ti ascolto, e custodisco le tue parole con cura. Il mio amore è sempre andato agli uomini. La nostra amicizia resta salda come stamattina.",
	},
	["rom.samesex.stoic.m.far"] = {
		"Una parola cortese, e la ricambio. Mi attraggono solo le donne. Questa è la mia risposta.",
		"Te lo dico francamente. Desidero le donne, non gli uomini. Va' in pace.",
	},
	["rom.samesex.stoic.m.near"] = {
		"Apprezzo ciò che hai detto, e il coraggio che ti è costato. Ma il mio cuore risponde solo alle donne. Resti mio amico, e nulla di questo si riduce.",
		"Lascia che risponda con la stessa onestà con cui hai chiesto. Amo le donne, soltanto le donne. Per il resto hai la mia fiducia e il mio scudo, come prima.",
	},
	["rom.samesex.stranger.f.n1"] = {
		"Gentile da parte tua, ma no. Il mio sguardo cerca gli uomini, da sempre.",
		"Grazie, davvero. Però le donne non mi attirano: è un uomo che mi fa voltare.",
		"Sei cara a dirlo. Ma il mio cuore risponde soltanto agli uomini, mi spiace.",
	},
	["rom.samesex.stranger.f.n2"] = {
		"No, viaggiatrice. I miei sorrisi li tengo per gli uomini, da sempre.",
		"Una parola gentile, e te ne ringrazio. Ma io corteggio uomini, non donne.",
		"Devo dirti di no. Una donna non mi ha mai smossa così; un uomo sì.",
	},
	["rom.samesex.stranger.m.n1"] = {
		"Gentile, ma no. Io guardo alle donne, e a nessun altro.",
		"Ti ringrazio, straniero. Ma accanto vorrei una donna, non un uomo.",
		"Non fa per me, amico. Ho sempre corteggiato donne, e così resterà.",
	},
	["rom.samesex.stranger.m.n2"] = {
		"No, ma chiedere non è un torto. Io sono uno che vuole una donna al fianco.",
		"Devo declinare. Gli uomini non mi attirano; le donne sì, soltanto loro.",
		"Mh. Uno sguardo generoso, ma sprecato con me. Ho occhi solo per le donne.",
	},
	["rom.samesex.trainer.f"] = {
		"Concentrati, per favore. Ti insegnerò tutto ciò che so, ma il mio cuore è per gli uomini, e preferisco chiarirlo prima della prossima lezione.",
		"Hai occhio per la tecnica, te lo riconosco. Ma in quel modo guardo solo gli uomini. Torniamo alla lezione, allora, e ricominciamo da capo.",
	},
	["rom.samesex.trainer.m"] = {
		"Tra una lezione e l'altra, allora, una risposta veloce: amo le donne, non gli uomini. Ora rifammelo vedere, più lento.",
		"Ho addestrato cento allievi senza mai mescolare le cose, e poi è alle donne che va il mio cuore. Allenati sodo: terrò d'occhio i tuoi progressi.",
	},
	["rom.samesex.child.skyborne.f"] = {
		"Le tue parole sono gentili, ma il mio cuore pende verso gli uomini, e solo verso di loro. Voglio un marito, e una figlia che corra con il vento nei capelli.",
		"No, mia cara. Spero in un uomo accanto a cui invecchiare, e in un bambino a cui insegnare dov'è il bordo.",
	},
	["rom.samesex.child.skyborne.m"] = {
		"Mi commuove, davvero. Ma ho sempre amato soltanto le donne. Voglio una moglie, e un figlio con cui far volare il primo aquilone.",
		"No, amico mio. È una donna che spero di avere sotto il mio tetto, e un bambino che ci dorma mentre fuori passa il vento.",
	},
	["rom.samesex.duty.skyborne.f"] = {
		"Il mio cuore va agli uomini, non alle donne. E siamo un popolo piccolo, arrivato da poco in mezzo a tanti. Qualcuno deve crescere i figli che ricorderanno Zephras.",
		"Amo gli uomini, e con uno di loro voglio dei figli. Gli anziani custodiscono le cose antiche per chi verrà dopo. Qualcuno dovrà pur venire, dopo.",
	},
	["rom.samesex.duty.skyborne.m"] = {
		"Sono le donne che amo. E il nostro è un popolo piccolo: ogni culla vuota, a Zephras, si nota. Io ne voglio riempire una.",
		"Mi hanno cresciuto per tramandare: un attrezzo, un canto, un nome. Amo le donne, e voglio figli e figlie a cui lasciarli.",
	},
}, "base_romance")
