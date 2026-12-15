-- Base texts in Italian, ADR 0063: the lines of the undead (Scourge) only (a rule that asks exactly this race and no
-- class). One source per pack, context "race:scourge": built at login only for a character of this race, let go
-- otherwise (LANG-2). The rules are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("race:scourge", "itIT", "base_combat", [==[
	["battle.undead.03"] = {
		"Schiavo del Re dei Lich... io ho spezzato le mie catene. Tu brucerai nelle tue.",
		"Senti ancora la sua voce nel cranio? Io no. È questa la differenza tra noi.",
	},
	["battle.scourge.01"] = {
		"Ho già conosciuto la morte. Non mi ha impressionato.",
		"Il mio cuore non batte più all'impazzata. Comodo, in momenti come questo.",
	},
	["battle.scourge.02"] = {
		"Uccidermi? Ci hanno già pensato. Guarda com'è andata.",
		"Attento a dove colpisci. Certi pezzi non ricrescono.",
	},
	["threat.09"] = {
		"Ho tutto il tempo del mondo. Tu no.",
		"Io non mi stanco, non dormo, non dimentico. E tu?",
	},
	["victory.scourge.01"] = {
		"Un altro che conoscerà il silenzio. Gli piacerà, prima o poi.",
		"Ora sei come me, solo più tranquillo. Non so a chi dei due sia andata meglio.",
	},
	["lowhp.09"] = {
		"Perdo pezzi. Di nuovo. Qualcuno raccolga quel braccio, per favore.",
		"Niente panico. Era un pezzo che non usavo comunque.",
	},
	["race.scourge.battle.001"] = {
		"Ho già perso tutto una volta. Cosa credi di potermi togliere?",
		"La mia volontà ora è mia. E non la cedo nemmeno a te.",
		"Colpisci pure. Ho smesso di sussultare quando ho smesso di respirare.",
	},
	["race.scourge.battle.002"] = {
		"si volta verso il nemico con la calma senza fretta di chi non ha più nulla da temere.",
		"lascia pendere la mascella in un ghigno muto che i vivi raramente gradiscono.",
	},
	["race.scourge.lowhp.001"] = {
		"La mia volontà ha resistito quando il Re dei Lich la tirava. Può resistere anche adesso.",
		"Non ancora. Ci sono cose da fare che solo chi non è del tutto morto può fare.",
		"Tenete duro, vecchie ossa. Ancora un poco.",
	},
	["race.scourge.victory.001"] = {
		"Giù. La morte non è niente di speciale. Io lo so bene.",
		"Ecco com'è morire, visto da fuori. Me n'ero {g:dimenticato|dimenticata}.",
		"Resta lì. Nessuno ti rimetterà in piedi per farti camminare. Ti è andata meglio che a me.",
	},
	["race.scourge.victory.002"] = {
		"Niente cuore in corsa, niente mani che tremano. Lo scontro finisce e niente in me se ne accorge. Stranamente, il tremore mi manca.",
		"Dopo uno scontro i vivi tremano. Io controllo se ho pezzi allentati.",
		"Ancora in piedi, o quanto di più vicino mi riesca.",
	},
	["race.scourge.victory.003"] = {
		"Per la Dama Oscura. Lo saprà, oppure no. Io lo so.",
		"Lordaeron era nostra, un tempo. Ogni vittoria rimette una pietra nelle sue mura.",
	},
	["race.scourge.battle.w09.001"] = {
		"Avanti, allora! Mi hanno già {g:ucciso|uccisa} avversari migliori di te, e mi sono {g:rialzato|rialzata}!",
		"Tenta pure la sorte! L'ultima cosa che mi ha ammazzato aspetta ancora che io resti a terra!",
		"Vuoi uccidermi? Mettiti in fila. È una fila lunga, e nessuno ci è riuscito come si deve.",
	},
	["race.scourge.battle.w09.002"] = {
		"Occhio. Qualunque cosa rompi, poi tocca a me ricucirla.",
		"Attenzione alle cuciture. Le ho appena fatte rifare.",
		"Dai, mira al cuore. Se lo trovi che fa qualcosa, fammelo sapere.",
	},
	["race.scourge.battle.w09.003"] = {
		"fa ruotare le spalle con un crepitio secco di vecchie giunture e si volta verso lo scontro senza fretta.",
		"piega la testa di lato, la mascella allentata che si assesta in una linea storta, e avanza.",
	},
	["race.scourge.battle.w09.004"] = {
		"Fermati un momento e impara qualcosa: io il morire l'ho già fatto, tu no.",
		"Morire è la parte facile. È rialzarsi dopo che richiede pratica.",
		"Paura? Di te? Ho visto l'altra parte, ed era soprattutto silenzio.",
	},
	["race.scourge.battle.w09.005"] = {
		"Sono {g:stato|stata} troppo a lungo l'arma di qualcun altro. Oggi combatto solo per ordine mio!",
		"Nessuno tira più i miei fili. Ogni colpo che do lo scelgo io, e scelgo te.",
		"Le mie mani si muovono perché glielo dico io. Già questo dovrebbe farti paura.",
	},
	["race.scourge.battle.w09.006"] = {
		"Una volta la paura arrivava prima del nemico. Ora non arriva proprio. Resta solo il lavoro.",
		"Ai vivi arriva prima un'ondata di terrore. A me la testa lucida e le mani fredde. Mi tengo lo scambio.",
	},
	["race.scourge.battle.w09.007"] = {
		"Per la Dama Oscura, e per il mio umore nero!",
		"Questo è per Undercity. Il resto è tutto per me.",
		"Per Sylvanas! Ci ha riscattato la libertà: spendiamone un po' qui!",
	},
	["race.scourge.battle.w09.008"] = {
		"Guardati, ancora al guinzaglio. Io il mio l'ho rosicchiato fino a spezzarlo.",
		"Veniamo dalla stessa tomba. Solo uno dei due se n'è andato con una volontà propria.",
	},
	["race.scourge.battle.w09.009"] = {
		"C'è in me una persona che sarebbe scappata. La tengo in fondo, dove non può intralciare.",
		"Chi ero una volta adesso tremerebbe. Ricordo il tremore meglio della faccia.",
	},
	["race.scourge.battle.w09.010"] = {
		"State indietro, potrebbe diventare sgradevole. Lo sgradevole è la mia specialità.",
		"Preparati. Sto per diventare la cosa peggiore che ti sia capitata questa settimana.",
		"Oh, bene. Speravo proprio che oggi qualcosa ci provasse.",
	},
	["race.scourge.battle.w09.011"] = {
		"fissa il nemico con uno sguardo piatto e immobile, uno sguardo che ha smesso di sussultare da tempo.",
		"si fa del tutto immobile, di un'immobilità che non ha niente di vivo, e poi scatta tutto in un colpo.",
	},
	["race.scourge.battle.w09.012"] = {
		"I morti di Lordaeron hanno la memoria lunga. Vediamo se meriti un ricordo!",
		"Avanti! I morti di Lordaeron non si spaventano facilmente, e non si arrendono mai!",
	},
	["race.scourge.battle.w09.013"] = {
		"Ti avverto: ho appetiti strani, e tu hai un'aria parecchio fresca.",
		"Non agitarti. I morti non sono schizzinosi a tavola, ma le buone maniere le apprezzano.",
	},
	["race.scourge.battle.w09.014"] = {
		"Il dolore mi arriva attutito, come una voce dietro una porta chiusa. Bene. Che bussi pure.",
		"Qualunque cosa faccia male, fa male da lontano. Ne uscirò prima che trovi la strada per entrare.",
	},
	["race.scourge.battle.w09.015"] = {
		"Sono {g:uscito|uscita} strisciando da una tomba per questo secondo tentativo. Non sarai tu ad accorciarlo.",
		"Questa seconda esistenza mi è costata cara. Non finirà per mano tua.",
	},
	["race.scourge.battle.w09.016"] = {
		"Va bene. Facciamola finita: ho posti dove marcire.",
		"Di nuovo? E sia. I morti non hanno altro che tempo, e un po' lo spenderò per te.",
	},
	["race.scourge.battle.w09.017"] = {
		"Per i Reietti! Liberi, e furiosi per questo!",
		"Per i Reietti! Non rispondiamo a nessun padrone, e di certo non a te!",
	},
	["race.scourge.battle.w09.018"] = {
		"Prima si combatte, poi si controlla se manca qualche pezzo. È il metodo dei Reietti.",
		"Se ci lascio un dito, lo metto tra le spese del mestiere.",
		"Cerca di non perdere niente che non potresti ritrovare. Buona regola, per chi è fatto come me.",
	},
	["race.scourge.battle.w09.019"] = {
		"lancia un grido aspro e rantolante che sembra trascinato su da una tomba, e carica.",
		"emette una risata roca e cava, di quelle che fanno indietreggiare i vivi, e si fa sotto.",
	},
	["race.scourge.battle.w09.020"] = {
		"Mi dispiace, davvero. Be', in parte.",
		"Niente di personale. I morti non portano rancore a lungo: dimentichiamo.",
	},
	["race.scourge.lowhp.w09.001"] = {
		"Ah. Quel pezzo reggeva qualcosa.",
		"Qualcosa di importante si è appena staccato. Scoprirò cosa più tardi.",
		"Aspetta, credo fosse il braccio buono.",
	},
	["race.scourge.lowhp.w09.002"] = {
		"Non così. Non mi sono {g:liberato|liberata} a unghiate dalla stretta del Re dei Lich per sfasciarmi in un fosso.",
		"Ho combattuto un re dentro il mio stesso cranio, e ho vinto. Questo è più piccolo. Tieni duro.",
	},
	["race.scourge.lowhp.w09.003"] = {
		"barcolla, qualcosa nell'ossatura scricchiola in modo udibile, e continua ad avanzare lo stesso.",
		"sbanda, con metà delle cuciture strappate, e semplicemente si rifiuta di accorgersene.",
	},
	["race.scourge.lowhp.w09.004"] = {
		"Ti serve di meglio. Sono {g:stato più morto|stata più morta} di così!",
		"Tutto qui? Sono {g:morto|morta} da anni: tu sei appena un fastidio.",
	},
	["race.scourge.lowhp.w09.005"] = {
		"Il dolore è lontano, ma i pezzi sono vicini. Troppo vicini a terra. Su.",
		"Morire di nuovo sarebbe uno spreco della prima volta. Muoviti.",
	},
	["race.scourge.lowhp.w09.006"] = {
		"E va bene! Prenditi il braccio! Il resto me lo tengo!",
		"Qualcuno si ricordi dov'è finito quel pezzo!",
	},
	["race.scourge.lowhp.w09.007"] = {
		"È la mia volontà a tenermi insieme. Per fortuna è testarda.",
		"Resisti, volontà. Hai già battuto un Re dei Lich. Batti anche questo.",
	},
	["race.scourge.lowhp.w09.008"] = {
		"ondeggia come uno spaventapasseri nel vento forte, {g:sorretto|sorretta} da nulla di visibile, e non cade.",
		"si piega sulle ginocchia, poi si raddrizza con l'ostinazione a scatti di chi è già morto una volta.",
	},
	["race.scourge.threat.w09.001"] = {
		"Vattene. Io non ho paura di morire, e tu hai tutte le ragioni per averne.",
		"Sparisci, adesso. I morti sono pazienti, e io aspetterei tutto il tempo che serve.",
		"Vai. Le tue minacce cercano qualcuno che abbia paura delle tombe.",
	},
	["race.scourge.threat.w09.002"] = {
		"Guardami bene. Ti sembro qualcuno che abbia ancora molto da perdere?",
		"Minacciare un cadavere? Coraggioso. Inutile, ma coraggioso.",
		"Prova a spaventarmi. Altri ci hanno provato: pare che la mia faccia si limiti a fissarli.",
	},
	["race.scourge.victory.w09.001"] = {
		"Stai giù. Un po' ti invidio, ed è strano provarlo per un cadavere.",
		"Ecco che se ne va anche l'ultimo filo. Adesso riposerai. Io non ci sono mai {g:riuscito|riuscita} del tutto.",
	},
	["race.scourge.victory.w09.002"] = {
		"Ed ecco perché non si attacca briga con chi è già morto.",
		"La prossima volta prenditela con qualcuno che ha il polso. Ti va meglio.",
		"Lezione imparata, spero: noi non restiamo a terra, tu sì.",
	},
	["race.scourge.victory.w09.003"] = {
		"abbassa lo sguardo sul nemico a terra con un'espressione che non dice niente, poi raddrizza una spalla cadente.",
		"si spolvera le maniche lacere, senza fretta, come se lo scontro fosse stato un piccolo ritardo lungo la strada.",
	},
	["race.scourge.victory.w09.004"] = {
		"Un altro per i Reietti. Contalo, Undercity.",
		"Questo è per il popolo della Dama Oscura. Quel che vinciamo, lo teniamo.",
		"Questo segnatelo per Sylvanas. Le piacciono i conti in ordine.",
	},
	["race.scourge.victory.w09.005"] = {
		"Lo scontro è finito, e il corpo non me lo dice. Devo guardarmi intorno e deciderlo da me.",
		"Dopo, niente in me trema o rallenta. Devo dirmelo io che è finita, come leggere un avviso su un muro.",
	},
	["race.scourge.victory.w09.006"] = {
		"Tutto qui? Mi ha fatto peggio uno spiffero a Undercity.",
		"Finito? L'umidità delle fogne fa più danni.",
		"Questo era lo scontro? Mi ha dato più guai un ginocchio rigido.",
	},
	["race.scourge.victory.w09.007"] = {
		"Ecco il silenzio, tutto per te. Io per ora non ti seguo.",
		"Vai avanti tu. Io ci sono già {g:stato|stata}, e non mi è piaciuto.",
	},
	["race.scourge.victory.w09.008"] = {
		"Finita. Lo ammetto, mi è passata per la testa l'idea di uno spuntino. Che passi oltre.",
		"Finito. Qualcuno di noi a questo punto mangerebbe. Ci sto pensando. Ci penso meno di una volta.",
	},
	["race.scourge.victory.w09.009"] = {
		"resta a lungo sopra il nemico a terra, come se cercasse di ricordare cosa si dovrebbe provare in un momento così.",
		"indugia accanto al corpo, la testa inclinata, con il vago disagio di chi sa fin troppo bene cosa si prova a stare a terra.",
	},
	["race.scourge.victory.w09.010"] = {
		"Vinta con la mia mano, per mia scelta. È una vittoria due volte.",
		"La mia volontà, la mia lotta, la mia vittoria. Scrivetelo sulla mia lapide, se mai ne avrò una.",
		"Ho combattuto perché l'ho scelto e ho vinto per testardaggine. A un Reietto servono tutte e due.",
	},
	["race.scourge.victory.w09.011"] = {
		"Ora vediamo cosa c'è di utile. I morti non sprecano: siamo già stati sprecati abbastanza.",
		"Frugare sul campo, ricucire quel che è strappato, ripartire. La morte mi ha reso {g:ordinato|ordinata}.",
	},
	["race.scourge.victory.w09.012"] = {
		"Ah! Anche da {g:morto|morta}, non ho perso il tocco. Qualunque sia.",
		"Niente male per qualcuno che è stato sottoterra.",
	},
	["race.scourge.victory.w09.013"] = {
		"Ogni scontro che vinco è uno scontro che il Re dei Lich non vince attraverso di me. Tengo il conto.",
		"Un'altra prova che appartengo a me {g:stesso|stessa}. Le colleziono.",
	},
	["race.scourge.victory.w09.014"] = {
		"Fatto. Qualcuno mi passi ago e filo: mi si è aperta una cucitura.",
		"Finito. Nessuno guardi il mio braccio sinistro finché non ci ho messo mano.",
		"Concluso. Se qualcuno trova un'unghia, è mia, e la rivoglio.",
	},
	["race.scourge.victory.w09.015"] = {
		"Riposa. Hai avuto quello che a me non è mai stato concesso: una fine come si deve.",
		"Ecco. Nessun padrone ti sveglierà più. Consideralo un favore da parte di qualcuno della tua stessa specie.",
	},
	["race.scourge.victory.w09.016"] = {
		"si toglie dalla spalla un brandello di qualcosa, lo esamina, decide che non è suo e lo getta via con un colpetto.",
		"nota un filo che pende da una cucitura del braccio e lo rimbocca dentro con lieve fastidio.",
	},
	["race.scourge.victory.w09.017"] = {
		"Buffo. I vivi combattono per restare vivi. Io non so bene per cosa combatto. Per restare me, forse. Basta così.",
		"Vinto di nuovo. I vivi la chiamerebbero sopravvivenza. Per me è più semplice: la volontà è ancora la mia.",
	},
	["race.scourge.victory.w09.018"] = {
		"La tomba ti manda i suoi saluti. Ti sta aspettando.",
		"Vai pure. Saluta il buio da parte mia: ci conosciamo da tempo.",
	},
]==])

NS:RegisterContextTexts("race:scourge", "itIT", "base_spells", [==[
	["race.scourge.attack.001"] = {
		"Senti il freddo che mi porto dentro!",
		"Un regalo dalla tomba, per te!",
		"Ecco. Un assaggio di quello che ti aspetta.",
	},
	["race.scourge.buff.001"] = {
		"Tieni. Un dono dei morti, fatto liberamente. Più raro di quanto immagini.",
		"Prendi. A me il calore non serve, a te forse sì.",
	},
	["race.scourge.heal.001"] = {
		"Non muoverti. È strano, rimettere in sesto i vivi. Cerco di farlo con delicatezza.",
		"Ecco. Tienitelo caro, il tuo battito: se se ne andasse, ti mancherebbe.",
	},
	["race.scourge.heal.w06.001"] = {
		"osserva la carne lacerata che si ricompone con un interesse distaccato, come chi guarda uno sconosciuto rammendare una giacca.",
		"guarda la ferita richiudersi senza il minimo sollievo: il dolore ha smesso da tempo di avere molto da dire.",
	},
	["race.scourge.heal.w06.002"] = {
		"Nessun sapore, nessun calore che scende. Funziona lo stesso. Quasi tutto funziona, quando smetti di aspettarti di sentirlo.",
		"Una pozione curativa per un corpo che, a rigore, è oltre ogni cura. L'ironia non mi sfugge.",
	},
	["race.scourge.attack.w09.001"] = {
		"Ecco un brivido per te, dritto da Tirisfal!",
		"Brill ti manda il suo peggio!",
		"Un po' di rancore dei Reietti, consegnato a mano!",
	},
	["race.scourge.attack.w09.002"] = {
		"colpisce con uno scatto del braccio da marionetta, senza il minimo sforzo sul volto morto.",
		"si slancia con la rapidità innaturale di chi non sente più le proprie giunture.",
		"si fa avanti con un tintinnio di ossa smosse e un colpo che sembra arrivare dal nulla.",
	},
	["race.scourge.attack.w09.003"] = {
		"Nessun bisogno di riposare tra un colpo e l'altro. Niente polmoni da riempire, niente cuore da calmare. Avanti.",
		"Ai morti le braccia non si stancano. Ancora. E ancora.",
	},
	["race.scourge.attack.w09.004"] = {
		"E un altro! Non ho nessun altro posto dove stare.",
		"La tomba mi ha dato pazienza in abbondanza. Eccone ancora.",
		"Non aspettare che mi stanchi. Aspetteresti parecchio.",
	},
	["race.scourge.buff.w09.001"] = {
		"Qualcosa mi si posa addosso, saldo e freddo. Bene. La prontezza la preferisco fredda.",
		"Preparativi fatti. I vivi in questi momenti hanno le farfalle nello stomaco. Io ho la piacevole assenza di farfalle.",
		"Ci siamo. Nessun nervo da calmare. È l'unico regalo che la tomba abbia fatto senza chiedere niente.",
	},
	["race.scourge.buff.w09.002"] = {
		"Ecco. {g:Pronto|Pronta} a partire, o almeno quanto può esserlo un cadavere.",
		"A posto. Non dirmi che ho un aspetto migliore: so benissimo che aspetto ho.",
		"Ci sono. I morti arrivano sempre in anticipo: non hanno altro da fare.",
	},
	["race.scourge.buff.w09.003"] = {
		"stringe una cinghia allentata, ruota il collo rigido finché non scrocchia, e si volta verso quel che viene dopo.",
		"si raddrizza con uno scricchiolio di tendini secchi, ogni preparativo fatto, e non aspetta niente.",
	},
	["race.scourge.buff.w09.004"] = {
		"Ecco, {target}. Prendi un po' di quel che manda avanti me. Non ne sentirò la mancanza.",
		"Prendi. Ti reggerà più a lungo di quanto credi. Un po' come me.",
		"Vai pure, {target}. Lo porterai meglio di come lo porterei io.",
	},
	["race.scourge.buff.w09.005"] = {
		"Rafforzo alleati scelti da me. Il Re dei Lich ne sarebbe inorridito; già solo per questo ne vale la pena.",
		"Adesso distribuisco protezione liberamente, a chi mi pare. Nessuno me l'ha ordinato. È questo il bello.",
		"Una gentilezza da parte di un morto. Che ne pensino quel che vogliono: io ne penso quel che voglio.",
	},
	["race.scourge.heal.w09.001"] = {
		"Non muoverti, {target}. Ho le mani fredde, ma sanno quello che fanno.",
		"Piano, ora. Mani fredde, lavoro sicuro. Ti rimetterai.",
		"Non sussultare per il gelo, {target}. Sono solo io che ti rimetto insieme.",
	},
	["race.scourge.heal.w09.002"] = {
		"Ecco. Ti ha rimesso in sesto un cadavere. Raccontala all'osteria, {target}.",
		"Meglio? Bene. Cerca di non pensare troppo a chi ci ha messo le mani.",
		"Tutto ricucito. Sì, da uno dei morti. Prego, e i brividi tienili per dopo.",
	},
	["race.scourge.heal.w09.003"] = {
		"Strano lavoro per un morto, questo del curare. Scopro che mi riesce bene, il che è ancora più strano.",
		"Rimetto insieme gli altri come nessuno ha mai rimesso insieme me. Con cura. Mi sembra il minimo.",
		"Qualunque cosa abbia perso nella tomba, il dono di curare è passato indenne. Buffo, quel che sopravvive.",
	},
	["race.scourge.heal.w09.004"] = {
		"si china su chi è ferito con mani grigie e attente, lavorando in un silenzio stranamente gentile.",
		"posa dita fredde sulla ferita con una tenerezza sorprendente, come se temesse di lasciarvi la brina.",
	},
	["race.scourge.heal.w09.005"] = {
		"La Luce mi risponde ancora, {target}, anche se brucia mentre passa. Ne vale la pena.",
		"Ecco. La Luce mi pizzica un po' le mani, ma su di te fa il suo lavoro lo stesso.",
	},
	["race.scourge.heal.w09.006"] = {
		"Smettila di agitarti. Ho curato di peggio, e a volte il peggio ero io.",
		"Siediti. Tieni duro. Ecco. E non fissare le mie cuciture: le tue verranno più ordinate.",
		"Basta dimenarsi, {target}. Faccio prima se nessuno mi guarda le mani.",
	},
	["race.scourge.heal.w09.007"] = {
		"L'Orda ci tollera perché siamo utili. Bene. Che veda quanto, una ferita chiusa dopo l'altra.",
		"Ogni alleato che tengo in piedi è un argomento a favore dei Reietti. Intendo vincere la discussione.",
	},
	["race.scourge.heal.w09.008"] = {
		"Te la caverai, {target}. Parola di chi l'alternativa la conosce bene.",
		"Starai bene. Dell'altro esito so parecchio, e non è questo il caso.",
	},
	["race.scourge.heal.w09.009"] = {
		"Il buio ha già abbastanza dei nostri. Te non lo avrà.",
		"Non ancora, {target}. Fidati, non c'è nessuna fretta di arrivare dove sono {g:stato|stata} io.",
	},
	["race.scourge.heal.w09.010"] = {
		"I morti hanno poca vita da avanzare, e io la travaso nel mio demone. Qualcuno dovrebbe farmi i conti in tasca.",
		"Quel che mi tiene in piedi lo divido con la creatura che mi segue. Dovrebbe essermi grata. Non lo sarà.",
	},
	["race.scourge.heal.w09.011"] = {
		"lascia scorrere nel demone un filo sottile e malsano della propria non-vita, e per questo si fa un poco più {g:grigio|grigia}.",
		"nutre il demone attingendo dal proprio corpo ricucito, impassibile, come chi versa olio in una lucerna.",
	},
	["race.scourge.heal.w09.012"] = {
		"La carne si richiude come una borsa tirata dai lacci. Senza nessun calore. Non ne arriva mai.",
		"I lembi strappati si cercano di nuovo, lenti e pazienti come radici. Non è bello, ma tiene.",
		"La ferita si chiude, fredda e ordinata. Il mio corpo si ripara come un mobile: senza lamentarsi, senza conforto.",
	},
	["race.scourge.heal.w09.013"] = {
		"Ecco. Un altro giorno senza cadere a pezzi. Non chiedo altro.",
		"{g:Rattoppato|Rattoppata}. Non bello, ma di bello in me non c'è niente da anni.",
		"Basta così. Il resto può restare brutto: c'è abituato.",
	},
	["race.scourge.heal.w09.014"] = {
		"Le ossa tornano al loro posto. Il marciume fa un passo indietro. Ne riparleremo più avanti, io e lui.",
		"Il disfacimento rimandato ancora un po'. Lui è paziente; io pure.",
		"Oggi il marciume perde un po' di terreno. Tornerà. Torna sempre, e io lo aspetto sempre.",
	},
	["race.scourge.heal.w09.015"] = {
		"guarda uno squarcio sigillarsi, poi ne tira i bordi come per provare la tenuta di un nodo.",
		"preme con due dita la ferita che si chiude, come un sarto che spiana una cucitura appena fatta.",
	},
	["race.scourge.heal.w09.016"] = {
		"Basta così. Torniamo al lavoro prima che si stacchi qualcos'altro.",
		"Chiuso. Torniamo dentro, prima che mi passi la voglia.",
	},
	["race.scourge.heal.w09.017"] = {
		"Mentre la ferita si chiude il dolore mi torna appena, come una parola ricordata a metà. Quando se ne va, quasi mi manca.",
		"I vivi provano sollievo quando una ferita si chiude. Io sento una quiete sorda e lontana. Immagino che conti.",
	},
	["race.scourge.heal.w09.018"] = {
		"Quella è colpa mia. I morti non hanno scuse per la distrazione: abbiamo visto dove porta.",
		"Quel colpo l'ho lasciato passare. Distrazione. Essere morti non vuol dire essere invincibili, per quanto sembri.",
	},
	["race.scourge.heal.w09.019"] = {
		"Lino stretto intorno allo squarcio. I morti sanguinano poco, ma si sfasciano. Così i pezzi restano al loro posto.",
		"Una benda per un corpo che sanguina appena. Più che una medicazione è una cucitura in più.",
	},
	["race.scourge.heal.w09.020"] = {
		"Una pietra piena del vigore rubato a qualcuno. Non chiedo di chi. Non sono nella posizione di giudicare.",
		"Una pietra da stregone, stretta nel pugno. Vita in prestito, per un corpo che va avanti tutto a tempo in prestito.",
	},
	["race.scourge.heal.w09.021"] = {
		"Chiuso. Dunque, dov'eravamo? Ah sì: tu che perdevi.",
		"Le cuciture tengono. Riproviamo, e stavolta sono {g:pronto|pronta}.",
		"Sistemato. La Dama Oscura non mi ha {g:liberato|liberata} perché cadessi per un graffio.",
	},
	["race.scourge.heal.w09.022"] = {
		"lascia che la ferita si ricomponga, del tutto immobile, senza trarre un respiro e senza averne bisogno, finché gli strappi non sono spariti in silenzio.",
		"apre e chiude la mano appena guarita, una volta, due, e la studia con la curiosità distaccata di uno speziale.",
	},
	["race.scourge.rezother.w09.001"] = {
		"In piedi. Fidati, così è meglio: io ho provato l'altro modo.",
		"Eccoti di ritorno. Ti è andata bene: quando sono {g:tornato|tornata} io, nessuno mi ha chiesto il permesso.",
		"Su, alzati. A te tocca la versione gentile di quel che è successo a me.",
	},
	["race.scourge.rezother.w09.002"] = {
		"So cosa vuol dire risorgere. Mi assicuro che stavolta sia più gentile: interi, e ancora padroni di sé.",
		"Riportati indietro con la mente intatta e la volontà intoccata. È così che va fatto. Io lo so bene.",
	},
	["race.scourge.rezother.w09.003"] = {
		"Tienila vicina. Se cadi, ti rialzerai. La strada del ritorno la conosco: l'ho percorsa.",
		"Un'assicurazione contro la tomba. Fidati di chi ne ha fatto a meno.",
	},
	["race.scourge.travel.w09.001"] = {
		"La pietra del ritorno si scalda nella mano. Strano, sentire il calore venire da una pietra e non dalle mie dita.",
		"Una pietra che mi riporta a casa. Una volta anche la morte mi ha preso per mano: questa stretta è la più gentile delle due.",
		"Una stretta alla pietra e le leghe svaniscono. Per chi una volta è uscito da una tomba, non è certo il viaggio più strano.",
	},
	["race.scourge.heal.w38.top.001"] = {
		"Niente applausi. Ho solo rimesso a posto quello che stava per staccarsi.",
		"Meglio. Per un po' ho avuto un dito che indicava la porta sbagliata.",
	},
	["race.scourge.heal.w38.top.002"] = {
		"Si chiude. Credo che una volta piangessi per una scheggia. Ricordo meglio la scheggia di chi piangeva.",
		"Nessun sollievo, solo meno danni. Ho cura di questo corpo come di una casa da cui la famiglia se n'è andata.",
	},
]==])

NS:RegisterContextTexts("race:scourge", "itIT", "base_life", [==[
	["death.scourge.01"] = {
		"Di nuovo? Che noia.",
		"Morire da morti. Una seccatura due volte.",
	},
	["rez.scourge.01"] = {
		"Morto, vivo, morto vivente... ormai ho perso il conto.",
		"Altro giro, stesse ossa.",
	},
	["race.scourge.levelup.w09.001"] = {
		"Più forte. Il corpo non cresce più, quindi la volontà deve crescere per tutti e due.",
		"Più di prima. Non la carne, che ormai non migliora. Qualcosa sotto, più affilato adesso.",
		"Un passo avanti. I morti non dovrebbero crescere. Io con i \"dovrebbe\" non sono mai {g:andato|andata} d'accordo.",
	},
	["race.scourge.levelup.w09.002"] = {
		"Guarda un po': migliorare, alla mia età, nelle mie condizioni.",
		"Miglioro! Non male per un cadavere. Gli speziali vorranno degli appunti.",
	},
]==])

NS:RegisterContextTexts("race:scourge", "itIT", "base_exploration", [==[
	["muse.scourge.01"] = {
		"Non sento più il freddo. Mi manca, a volte. Era una prova di essere vivi.",
		"Ho provato a ricordare il sapore del pane. Ricordo solo che mi piaceva.",
	},
	["race.scourge.muse.001"] = {
		"Avevo una fattoria, una volta, vicino a Brill credo. Orzo, uno steccato storto, un cane che abbaiava ai corvi. Lo steccato lo vedo. I volti no.",
		"C'era una famiglia. Lo so come si sa che una parola è sulla punta della lingua. Ho deciso di non rincorrerla.",
		"Alcuni di noi vanno a cercare le case dove vivevano. Io ci sono {g:andato|andata} una volta. Panni di qualcun altro stesi ad asciugare. Non ho bussato.",
	},
	["race.scourge.muse.002"] = {
		"Per un certo tempo qualcun altro ha mosso le mie mani. Ora ogni passo che faccio è mio, anche quelli sbagliati. Soprattutto quelli sbagliati.",
		"La prima volta che ho scelto una cosa da niente, quale strada prendere, sono {g:rimasto|rimasta} al bivio a lungo. Scegliere era di nuovo una novità.",
		"La Dama Oscura ha spezzato il guinzaglio. Che cosa fare della corda che avanza, tocca a ciascuno di noi.",
	},
	["race.scourge.muse.003"] = {
		"Mi chiedono se fa male. Solo l'orgoglio, ed è stato il primo ad andarsene.",
		"Non dormo. Mi sdraio e ripenso a tutto quello che ho sbagliato. Come i vivi, ma con più tempo.",
		"I bambini dei vivi scappano quando mi vedono. Giusto. Alla loro età sarei {g:scappato|scappata} anch'io.",
	},
	["race.scourge.muse.004"] = {
		"I vivi mi guardano e vedono ciò che potrebbe capitare a loro. Non posso biasimarli. Io mi guardo e vedo ciò che è capitato.",
		"Paura nei loro occhi, ogni volta. Un tempo ero io ad avere paura. Non so quale delle due cose sia più solitaria.",
		"Una madre si tira il bambino dietro di sé quando passo. Non me la prendo. Una volta avrei fatto lo stesso.",
	},
	["race.scourge.muse.005"] = {
		"Il sole sulla faccia significava qualcosa: tepore, una giornata lunga, un motivo per sedersi. Ora è solo luce.",
		"Mi sorprendo a respirare per abitudine, come si continua a girare un anello che non si porta più.",
		"Le mie mani ricordano ancora un mestiere di cui non so il nome. A volte fanno i gesti da sole, e le lascio fare.",
	},
	["race.scourge.muse.006"] = {
		"piega le dita rigide finché le giunture scricchiolano, poi le fissa per un attimo come se fossero di qualcun altro.",
		"si volta verso un suono lontano e ascolta con un'immobilità senza battiti di ciglia che nessun corpo vivo saprebbe tenere, poi riprende il cammino.",
		"si stringe nel mantello, non per il freddo, ma per gli sguardi dei vivi.",
	},
	["race.scourge.muse.007"] = {
		"La Dama Oscura ci ha restituito la mente. Io spendo la mia come credo, e un po' anche per lei.",
		"Sylvanas ha perso quanto chiunque di noi. Forse è per questo che capisce cosa siamo.",
	},
	["race.scourge.muse.008"] = {
		"Ogni ghoul che si trascina per le Plaguelands avrebbe potuto essere me. Ognuno che abbatto è un debito pagato a ciò che stavo per diventare.",
		"Il Flagello tiene ancora quasi tutto ciò che era Lordaeron. Lo rivoglio. Non per abitarci: solo perché non appartenga a nessun padrone.",
	},
	["race.scourge.muse.009"] = {
		"Nessuno mi aspetta da nessuna parte. È uno strano tipo di libertà, e quasi sempre riesco a portarla.",
		"Niente lettere, nessun focolare che mi aspetti, nessuno che conti i giorni. Qualcuno lo chiamerebbe squallido. Io lo chiamo quieto.",
	},
	["race.scourge.muse.010"] = {
		"Un po' d'olio da imbalsamazione e sono come {g:nuovo|nuova}. Be'. Come {g:vecchio|vecchia}.",
		"Odoro di erbe e di terra di tomba. Ci si abitua. Gli altri no, ma io sì.",
	},
	["race.scourge.muse.011"] = {
		"Il mio vecchio nome non lo dico ad alta voce. Apparteneva a qualcuno che aveva un battito, e preferisco lasciarlo a quella persona.",
		"Chiunque io fossi a Lordaeron può restarci. Non sono {g:tornato|tornata} dalla morte per portarne i bagagli.",
	},
	["race.scourge.muse.012"] = {
		"Gli orchi mi guardano come se potessi andare in pezzi a tavola. Potrei. Fa parte del mio fascino.",
		"I tauren sono gentili con noi. Fin troppo, a volte. Continuano a offrirmi zuppa.",
	},
	["race.scourge.subzone_enter.001"] = {
		"{subzone}. Me la prendo con calma. Nessuno mette fretta a un viandante morto, e io non me ne metto.",
		"{subzone}. Imparo il nome e lo tengo. Di nomi ne ho già persi troppi.",
		"{subzone}. Un altro posto che non ha mai chiesto qualcuno come me. Se ne farà una ragione.",
	},
	["race.scourge.landmark.w02.01"] = {
		"{landmark}. I vivi hanno eretto questo posto per tenere fuori qualcosa. Cerco di non prenderla come un fatto personale.",
		"{landmark}. Entro piano. Posti come questo ricordano cosa ero un tempo, anche se io non lo ricordo più.",
	},
	["race.scourge.subzone_enter.w02.01"] = {
		"{subzone}. Ancora nessuno ha urlato. Promettente.",
		"{subzone}. Silenzio. Mi piace il silenzio: non trasale.",
	},
	["race.scourge.landmark.w09.001"] = {
		"{landmark}. Ogni luogo con un nome ha avuto i suoi vivi, gente che stava dove sto io e non immaginava qualcuno come me. Eppure eccomi.",
		"{landmark}. Mi chiedo chi l'abbia costruito e se riposi qui vicino. Se è così, spero che dorma meglio di come ho dormito io.",
		"{landmark}. La pietra e il legno invecchiano; io, non granché. Mi chiedo chi dei due resterà in piedi più a lungo.",
	},
	["race.scourge.landmark.w09.002"] = {
		"si ferma davanti a {landmark} e lo studia con lo sguardo lungo e fisso di chi non ha alcuna fretta.",
		"si ferma a {landmark}, la testa inclinata, come in ascolto di qualcosa sotto il rumore dei vivi.",
	},
	["race.scourge.landmark.w09.003"] = {
		"{landmark}. Delizioso. Qualcuno qui tiene delle torce a portata di mano? Giusto per sapere dove non mettermi.",
		"{landmark}. Mi comporterò benissimo. Chiedete a chiunque: per anni non ho fiatato.",
	},
	["race.scourge.muse.w09.001"] = {
		"Stringo un boccale caldo tra queste mani e il boccale si raffredda prima che le dita se ne accorgano. Ho smesso di chiedere scusa alla tisana.",
		"I vivi si scaldano le mani al fuoco. Io le allungo per abitudine e guardo le fiamme non fargli proprio niente.",
		"Mani fredde, cuore caldo, si diceva. La prima metà del proverbio mi riesce benissimo.",
	},
	["race.scourge.muse.w09.002"] = {
		"I vivi si sdraiano e lasciano il mondo per qualche ora. Io resto. Qualcuno deve pur tenerlo d'occhio, e nessuno me l'ha chiesto.",
		"Il sonno era una porta che attraversavo ogni giorno senza pensarci. Adesso è una porta dipinta sul muro. A volte mi ci siedo accanto, per cortesia.",
		"Mentre gli altri dormono rammendo cinghie, conto monete, ascolto i muri. Le ore sono lunghe, quando non si possono passare a dormire.",
	},
	["race.scourge.muse.w09.003"] = {
		"Mangio ancora. Non chiedetemi a che scopo. L'abitudine è sopravvissuta allo stomaco, e non ho fretta di darle la notizia.",
		"Il cibo ormai non sa quasi di niente, così cucinare per me è facilissimo. Chiedete a qualunque oste.",
		"Pane, formaggio, un po' di carne: mastico, ingoio, e aspetto il piacere che veniva dopo. Non arriva mai, ma masticare fa passare il tempo.",
	},
	["race.scourge.muse.w09.004"] = {
		"fa passare l'ago in una cucitura allentata al polso, con calma e precisione, come si rammenda una calza.",
		"controlla uno per uno i punti lungo l'avambraccio e stringe quello che ha cominciato a cedere.",
		"stacca coi denti un pezzo di filo e torna a ricucirsi, senza la minima smorfia.",
	},
	["race.scourge.muse.w09.005"] = {
		"Se la mascella scatta mentre parlo, fateci caso il meno possibile. Ha idee tutte sue.",
		"Perdonate la raucedine. La voce funziona ancora; le hanno solo tolto la lucidatura.",
		"Parlare più forte? Volentieri. Questa gola dà quel che dà, e oggi è soprattutto ghiaia.",
	},
	["race.scourge.muse.w09.006"] = {
		"Le mosche mi trovano prima di chiunque altro. Ho deciso di prenderlo come un complimento alla mia posizione nel mondo delle mosche.",
		"I corvi mi guardano con interesse professionale. Io ricambio con lo stesso. Nessuno dei due ha fretta.",
	},
	["race.scourge.muse.w09.007"] = {
		"Un taglio può restarmi sul braccio un'ora prima che me ne accorga. Il dolore ormai mi raggiunge tardi, come una lettera spedita a un vecchio indirizzo.",
		"Il dolore arriva ancora, ma debole e lento, un colpo a una porta tre stanze più in là. Rispondo quando ci arrivo.",
		"Con le ferite non ho coraggio, ho solo poca sensibilità. La gente confonde le due cose, e io la lascio fare.",
	},
	["race.scourge.muse.w09.008"] = {
		"Ogni volta che qualcosa mi entra in testa per piegarmi, da qualche parte dentro sbatte una porta. Quella porta non l'ho costruita io. Me la sono guadagnata.",
		"Paura, incanti, un sussurro per farmi inginocchiare: li sento provarci, e li sento scivolare via. Una mente che è stata posseduta una volta non si lascia possedere due.",
		"Provi pure qualunque voce a guidarmi. Ho sentito la peggiore che esista, e ne sono {g:uscito|uscita}.",
	},
	["race.scourge.muse.w09.009"] = {
		"Un lago è solo una strada col coperchio. Posso camminare sul fondo finché mi pare; i pesci continuano a fissarmi come se avessi infranto una regola.",
		"I vivi trattengono il fiato e scalciano verso la superficie. Io non ho fiato da trattenere, così prendo la strada panoramica, lungo il fango.",
	},
	["race.scourge.muse.w09.010"] = {
		"C'è una cosa che possiamo fare coi caduti, un modo di riprenderci le forze dalla carne. Gli orchi distolgono lo sguardo quando lo vedono. Certi giorni, anch'io.",
		"I vivi fanno fatica a guardare il modo in cui ci rimettiamo in sesto sul campo. Non li biasimo. Vorrei solo che guardassero il Flagello con lo stesso ribrezzo.",
	},
	["race.scourge.muse.w09.011"] = {
		"La Regina Banshee non si spiega, e noi non chiediamo. Quando hai preso ordini dal Re dei Lich, un sovrano che tace sembra una grazia.",
		"Lady Sylvanas un tempo era una ranger di Quel'Thalas, e guarda ancora il mondo come il margine di un bosco. Scopro di fidarmi di una regina che non smette mai di osservare.",
		"Qualunque cosa la Dama Oscura abbia in mente, l'ha pensata sveglia e libera. Basta questo a metterla sopra il padrone che avevamo prima.",
	},
	["race.scourge.muse.w09.012"] = {
		"Nessuno direbbe che Undercity è una bella città. Però è nostra, ogni gradino umido, e nessun altro la voleva abbastanza da portarcela via.",
		"Una casa sotto una rovina. I vivi la troverebbero lugubre. A me pare giustissimo: la terra ci ha già tenuto una volta, e abbiamo scelto di restare sotto.",
	},
	["race.scourge.muse.w09.013"] = {
		"Le tombe intorno a Deathknell sono piene di terra smossa e di smarrimento fresco. Chi ne esce ha bisogno di qualche giorno per imparare la forma della nuova vita. Alcuni di noi la stanno ancora imparando.",
		"Deathknell: una cappella, un cimitero e un via vai di appena risorti che chiedono in che anno siamo. Nessuno ride di loro. Ognuno di noi, un tempo, ha chiesto qualcosa del genere.",
		"A Deathknell, in questo momento, qualcuno appena risorto sta imparando di nuovo a stare in piedi. Qualcuno avrà pazienza con lui, come qualcuno l'ha avuta con ciascuno di noi.",
	},
	["race.scourge.muse.w09.014"] = {
		"La Royal Apothecary Society risponde a ogni domanda con un sorriso educato e una porta chiusa. Ho imparato ad ammirare la porta.",
		"Gli speziali lavorano in silenzio, e il silenzio ha un odore: aceto, radice amara, e sotto qualcos'altro che preferisco non nominare. Qualunque cosa stiano preparando, voglio stare dalla sua parte buona.",
		"Chiedi a uno speziale cosa c'è nel tino e avrai una lezione su tutto tranne che sul tino. In questo sono bravissimi.",
	},
	["race.scourge.muse.w09.015"] = {
		"La Scarlet Crusade mi brucerebbe cantando. La chiamano purezza. Io lo chiamo un falò col coro.",
		"A Hearthglen e al Monastero pregano per avere la forza di distruggere quelli come me. Giusto. Io non prego nessuno, e intanto mi esercito.",
		"I crociati non odiano il Flagello più di noi. Anzi, credo che odino di più noi: siamo i morti che sono scappati.",
	},
	["race.scourge.muse.w09.016"] = {
		"Il Re dei Lich siede sul suo ghiaccio in cima al mondo, lontano da qui. Alcuni di noi intendono fargli visita, un giorno. Non per inginocchiarsi.",
		"Il Re dei Lich è lontano. Per ora mi sta bene così. Un debito tanto grande va riscosso di persona, e non sono ancora {g:pronto|pronta}.",
	},
	["race.scourge.muse.w09.017"] = {
		"Gli orchi ci giudicano da come teniamo la linea. Giusto. È la prima prova da anni che non ha niente a che fare col mio odore.",
		"Tollerati è una bella parola. Eserciti migliori mi hanno chiamato in modi peggiori.",
		"Un orco una volta mi ha detto che i Reietti combattono come chi non ha niente da perdere. Voleva essere un avvertimento. Io l'ho preso per una recensione.",
	},
	["race.scourge.muse.w09.018"] = {
		"I troll tengono un po' di distanza e parecchi amuleti tra sé e me. I loro stregoni sui morti ne sanno più di quasi tutti. Forse è proprio questo il problema.",
		"Un troll ha fatto un segno con due dita mentre passavo. Non so cosa significhi. Sospetto che non voglia dire «benvenuto».",
	},
	["race.scourge.muse.w09.019"] = {
		"A volte riaffiora un motivo, tre note e niente parole, dalla vita di prima. Lo canticchio con una gola che lo raschia in qualcos'altro. È ancora mio.",
		"Una volta ero {g:vivo|viva}. Questo è certo. Il resto arriva a brandelli: odore di lana bagnata, una scala che scricchiolava, una risata a cui non so dare una faccia.",
		"La memoria è come una cantina dopo un'alluvione. Quasi tutto è rovinato; ogni tanto tiro fuori qualcosa d'intatto e non ho idea di chi fosse.",
	},
	["race.scourge.muse.w09.020"] = {
		"Il Flagello non mi chiedeva di essere gentile, né crudele. Non chiedeva niente: mi muoveva e basta. Adesso ogni scelta è mia, e quelle miti le faccio più spesso di quanto la gente si aspetti.",
		"Non tutti i Reietti sono crudeli. Alcuni di noi sono solo stanchi, e alcuni sono più buoni di quanto fossero da vivi, come se ci avessero dato una seconda occasione per provarci.",
	},
	["race.scourge.muse.w09.021"] = {
		"Quando Lordaeron cadde la Luce era ovunque, in ogni cappella e in ogni preghiera, e la peste non l'ha fermata. Non la maledico. Ho solo smesso di aspettarmi che venga quando la si chiama.",
		"C'era una cappella in ogni villaggio del vecchio regno. Quasi tutte sono macerie, ormai. Ci passo davanti senza rabbia e senza inginocchiarmi, ed è quanto di più vicino alla pace io abbia trovato.",
	},
	["race.scourge.muse.w09.022"] = {
		"Morire è stata la cosa peggiore che mi sia mai capitata, e mi sono {g:ripreso|ripresa} del tutto. Quasi.",
		"La morte? Sopravvalutata. L'ho provata una volta: il secondo atto è meglio.",
		"Ti direi di goderti la vita finché dura, ma detto da me suona strano.",
	},
	["race.scourge.muse.w09.023"] = {
		"I vivi corrono perché il tempo gli sta alle calcagna. Il mio si è fermato. Posso aspettare la fine di un rancore, di un assedio o di un mercante lento con la stessa calma.",
		"La pazienza ai morti viene facile. Non rischiamo di finire il tempo; solo di finire le ragioni.",
		"Mettetemi pure fretta. Alla fine ci sono già {g:arrivato|arrivata} una volta; nient'altro è urgente.",
	},
	["race.scourge.muse.w09.024"] = {
		"Un attimo, si è staccato qualcosa. No, non quello. Nemmeno quello. Ah. Va bene, proseguiamo.",
		"Se vedete un dito per strada, non è mio. Probabilmente. Fatemi contare.",
	},
	["race.scourge.muse.w09.025"] = {
		"Il fuoco mi fa più paura di un tempo. La carne vecchia e secca prende fuoco in fretta, e ho visto cosa fa una torcia ai morti. Da ogni focolare tengo una distanza rispettosa.",
		"I vivi vanno verso il fuoco per scaldarsi. Io ci giro intorno. A me non ha calore da offrire, solo una fine molto rapida.",
		"Ho visto Reietti fare un passo indietro da un fuoco da campo senza pensarci, come i vivi davanti a un precipizio. Il corpo sa cosa brucia.",
	},
	["race.scourge.muse.w09.026"] = {
		"Fra tutte le bestie che portano l'Orda, le nostre sono i pipistrelli. Non si ritraggono davanti a noi. Forse sono le sole creature che non l'abbiano mai fatto.",
		"I pipistrelli di Tirisfal sono coriacei, strillano e non giudicano affatto. È per l'ultima cosa che mi sono cari.",
	},
	["race.scourge.muse.w09.027"] = {
		"Il principe Arthas tornò a casa tra gli applausi e uccise il padre sul trono. Il trono è ancora lassù, sotto il cielo aperto. Nessuno di noi ci si siede. Non è più quel genere di regno.",
		"Le rovine sopra Undercity erano il cuore di Lordaeron. Ora sono un coperchio. Mi piace sapere esattamente cosa c'è tra me e il cielo: pietra rotta e un brutto ricordo.",
	},
	["race.scourge.muse.w09.028"] = {
		"Silverpine: pini, lupi, e le cripte del Sepulcher scavate in una collina. Il muro di Gilneas si alza alla sua estremità sud. Si sono chiusi dentro per restare vivi. Noi quella preoccupazione l'avevamo già superata.",
		"Il Sepulcher è qualche cripta e un sacco di Deathguard stanchi che tengono una foresta per la Dama Oscura. Ogni avamposto dei Reietti è così: poca cosa, tenuta con le unghie.",
	},
	["race.scourge.muse.w09.029"] = {
		"A Southshore suonerebbero la campana d'allarme a vedermi. Da {g:vivo|viva} stavo da qualche parte nel vecchio regno, probabilmente non lontano, e adesso la campana suona per me.",
		"Per la gente di Southshore sono il nemico alle porte. Per me sono i vicini che non ricordo. Nessuno ha torto, ed è questo il peggio.",
	},
	["race.scourge.muse.w09.030"] = {
		"I Deathguard non si appisolano al loro posto. Non possono. Le migliori sentinelle dell'Orda, e non chiedono mai un giorno di riposo.",
		"Un Deathguard sulle mura non sbadiglia, non trema, non si appisola. I vivi lo trovano inquietante. Io la chiamo una porta ben custodita.",
	},
	["race.scourge.muse.w09.031"] = {
		"Sotto il sole di Durotar gli orchi sudano, i troll sorridono, e io mi secco solo un po' di più, come un'erba sul davanzale.",
		"Il caldo di Durotar a un corpo come il mio non fa niente, se non accelerare l'imbalsamazione. Gli orchi mi credono {g:coraggioso|coraggiosa} a portare questo mantello. Io sto solo tenendo insieme i pezzi.",
	},
	["race.scourge.muse.w09.032"] = {
		"Quando una mano viva stringe la mia, la sento ritrarsi al freddo. Quasi tutti però tengono la presa, per educazione. Quelli li conto.",
		"Una stretta di mano coi vivi è una piccola prova. Loro sentono il gelo, io li sento decidere se mollare. Chi non molla, me lo ricordo.",
		"Offro la mano meno di un tempo. Non per orgoglio: per pietà della mano che deve stringerla.",
	},
	["race.scourge.muse.w09.033"] = {
		"Tranquilli, non sanguino granché. Trasudo, al massimo. È meno teatrale.",
		"Quello? Un graffio. Su di me i graffi restano graffi. Non c'è più molto da farci uscire.",
	},
	["race.scourge.muse.w09.034"] = {
		"si raddrizza con un rumore di giunture che tornano al loro posto, come una porta su un vecchio cardine.",
		"ruota piano il collo; dentro qualcosa schiocca, e sembra vagamente {g:soddisfatto|soddisfatta} del risultato.",
	},
	["race.scourge.muse.w09.035"] = {
		"I Reietti custodiscono i rancori come i vivi custodiscono i cimeli di famiglia: con cura, e molto a lungo. Io ne ho qualcuno. Li lucido.",
		"Perdonare costa fatica, e i morti devono fare economia. Le cose piccole le perdono. Quelle grandi le archivio.",
	},
	["race.scourge.muse.w09.036"] = {
		"Morire una volta non mi ha insegnato niente sul morire due volte. Forse dopo questo non c'è niente. Forse è quello che la prima morte cercava di dirmi, prima che il Flagello la interrompesse.",
		"I vivi temono la fine. Io l'ho vista da vicino, e poi mi hanno {g:trascinato|trascinata} indietro. Quello che mi spaventa non è il buio: è un'altra mano sulla leva, di nuovo.",
		"Temo la seconda morte meno di un secondo padrone. La polvere posso accettarla. I fili, mai più.",
	},
	["race.scourge.muse.w09.037"] = {
		"I goblin degli zeppelin mi trattano come qualunque altro passeggero: una tariffa, un peso, una cosa che non deve vomitare oltre il parapetto. Potrei abbracciarli.",
		"Ai goblin non importa se sei un cadavere, purché le tue monete siano vive. Gente onesta, a modo suo.",
	},
	["race.scourge.muse.w09.038"] = {
		"Ora leggo più di quanto abbia mai fatto, sospetto. Ai libri non importa quanto ci metti, né cosa resta delle mani che girano le pagine.",
		"Un libro lungo e un angolo tranquillo: i morti hanno tempo per entrambi. Alcuni di noi sono diventati tremendamente colti.",
		"I morti sono buoni lettori: non si addormentano mai a metà capitolo.",
	},
	["race.scourge.muse.w09.039"] = {
		"Tirisfal fa ancora crescere zucche, grasse e arancioni, in campi dove è passata la peste. C'è qualcosa di testardo in quella terra. Lo riconosco.",
		"I campi di Tirisfal continuano a far crescere quello che ci si mette, come se nessuno avesse detto alla terra che il regno è finito.",
	},
	["race.scourge.muse.w09.040"] = {
		"Brill tiene un'osteria per i viaggiatori vivi e un cimitero perché il resto di noi si senta a casa. Un paese premuroso.",
		"A Brill l'oste serve i vivi, il becchino serve i morti, e non hanno mai litigato per un cliente.",
	},
	["race.scourge.muse.w09.041"] = {
		"Ho ancora parecchi anni davanti. Non tutto io, d'accordo. Il ginocchio sinistro sta trattando.",
		"Invecchiare mi preoccupa meno, ormai. Marcire è più un progetto.",
	},
	["race.scourge.muse.w09.042"] = {
		"Le Plaguelands sono la casa da cui siamo scappati. Alcuni di noi ci rientrano, armati, per rivedere le stanze dove ci tenevano. Capisco la voglia. Non tutti i giorni la condivido.",
		"A est di Tirisfal la terra è ancora malata, gli alberi piegati, i fiumi guasti. Il Flagello non pulisce mai dopo di sé. Noi, almeno, spazziamo.",
	},
	["race.scourge.muse.w09.043"] = {
		"Ho perso qualche anno da qualche parte tra la tomba e le sale della Dama Oscura. Nessuno li restituisce. Ho smesso di chiedere la ricevuta.",
		"Quanto ho servito il Flagello? Mesi, un anno? Quel tempo c'è ed è vuoto, come una pagina che qualcuno ha strappato e si è tenuto.",
	},
	["race.scourge.muse.w09.044"] = {
		"Non ricordo granché di ciò che facevano le mie mani quando appartenevano al Flagello. Ho deciso che è una grazia, e non ci guardo sotto.",
		"Alcuni Reietti ricordano tutto quello che hanno fatto da burattini del Re dei Lich. Il mio ricordo è quasi tutto buchi. Non so decidere a chi sia andata meglio.",
	},
	["race.scourge.muse.w09.045"] = {
		"Chiamatemi abominio, se volete. Gli abomini sono più alti e hanno più cuciture. Io sono solo un po' in disordine.",
		"I vivi hanno una lista intera di nomi per noi. Li ho sentiti quasi tutti. «Cadavere» almeno è onesto: a quello rispondo.",
	},
	["race.scourge.muse.w09.046"] = {
		"La Dama Oscura è stata la prima a chiederci cosa volessimo. Quasi tutti abbiamo dovuto pensarci a lungo. Alcuni ci stanno ancora pensando.",
		"Seguo Sylvanas perché ha spezzato la catena prima e ha fatto domande dopo. Quasi tutti i sovrani fanno il contrario.",
	},
	["race.scourge.muse.w09.047"] = {
		"Un signore del terrore sta al fianco della Dama Oscura, nel Royal Quarter. Lei dice che serve. Ho visto abbastanza padroni da sapere come può girare quella parola.",
		"Varimathras sorride troppo per una creatura che risponde a qualcuno. Tengo le distanze e la mia opinione, tutte e due con cura.",
	},
	["race.scourge.muse.w09.048"] = {
		"I cani lo sanno. Ogni cane di ogni villaggio abbaia fino a perdere la voce quando salgo per la strada. I gatti si limitano a fissarmi, che è peggio.",
		"I cavalli scartano, i cani ululano, le galline si sparpagliano. Gli animali dei vivi non sono mai stati educati con me, nemmeno una volta.",
	},
	["race.scourge.muse.w09.049"] = {
		"I nostri cavalli sono come noi: ossa, un po' di cuoio e una testardaggine sopravvissuta alla carne. Non vogliono fieno. Non vogliono niente. Ci capiamo.",
		"Un cavallo scheletrico non si stanca mai e non si spaventa mai. I vivi lo trovano orribile. Per me è una compagnia riposante.",
	},
	["race.scourge.muse.w09.050"] = {
		"I vivi odorano di pane, sudore e fumo, tutto insieme, sempre. Avevo dimenticato quanto un corpo vivo sia rumoroso per il naso.",
		"A volte, tra la folla, sento l'odore caldo di qualcuno di vivo e qualcosa in me si volta verso di lui, come una pianta verso la finestra. Non lascio che vada oltre.",
		"Pane fresco, un cavallo sudato, fumo nei capelli di qualcuno: i vivi si portano addosso tutta la giornata. Io porto erbe e terra, e nessuno mi chiede com'è andata la mia.",
	},
	["race.scourge.muse.w09.051"] = {
		"ride, un suono secco come ghiaia scossa in una scatola, e non sembra curarsi di come arrivi.",
		"si lascia sfuggire una risata breve e roca che fa voltare qualche testa, e continua a camminare.",
	},
	["race.scourge.muse.w09.052"] = {
		"resta immobile così a lungo che un ragno comincia a prendere le misure dello stivale per una tela.",
		"aspetta senza spostare il peso nemmeno una volta, con la pazienza di qualcosa che non si stanca più di stare in piedi.",
	},
	["race.scourge.muse.w09.053"] = {
		"strofina un pizzico d'erbe amare in una cucitura del colletto, e l'odore di tomba arretra un poco.",
		"passa un po' d'olio da una fiaschetta lungo una giuntura rigida, massaggiandolo con dita lente ed esperte.",
	},
	["race.scourge.muse.w09.054"] = {
		"piega la testa all'indietro e osserva il cielo aperto con un vago sospetto, come se potesse lasciar cadere qualcosa.",
		"alza gli occhi verso il cielo ampio con il lieve disagio di chi è più {g:abituato|abituata} a un soffitto.",
	},
	["race.scourge.muse.w09.055"] = {
		"Eravamo il popolo di Arthas, quelli che doveva proteggere. È tornato con una peste, invece. Spero che un giorno qualcuno glielo ricordi, con una lama.",
		"Ogni Reietto era suddito della corona che Arthas ha gettato via. Abbiamo una lunga lista di lamentele, e un solo indirizzo.",
	},
	["race.scourge.muse.w09.056"] = {
		"Niente in questo corpo mi supplica di fermarmi: nessun fiato corto, nessun cuore che martella. Quello che mi fa andare avanti adesso è la volontà, nuda e testarda, e la tengo affilata.",
		"I vivi hanno il corpo a spingerli: la fame, la paura, il sangue nelle vene. Io ho solo la decisione di andare avanti. La prendo di nuovo ogni mattina.",
	},
	["race.scourge.muse.w09.057"] = {
		"La gente chiede se gli speziali troveranno una cura. Per cosa, di preciso? Non sono {g:malato|malata}. Sono solo {g:finito|finita}, e vado avanti lo stesso.",
		"Una cura vorrebbe dire tornare a essere quel che ero. Di quella persona non ricordo abbastanza da rivolerla.",
	},
	["race.scourge.muse.w09.058"] = {
		"scuote il mantello, e ne escono una nuvoletta di polvere e una falena molto confusa.",
		"si spazzola la terra di tomba dalla manica con l'aria di chi ha smesso di sperare che resti via.",
	},
	["race.scourge.muse.w09.059"] = {
		"Rilassati. Se volessi mangiarti, avrei fatto molto meno rumore.",
		"No, non mordo. Le buone maniere le ho conservate. Quasi tutte, almeno: qualcuna si è staccata insieme al resto.",
	},
	["race.scourge.muse.w09.060"] = {
		"Il regno in cui vivevo ha combattuto gli orchi per anni. Ora sto nella loro Orda, e gli orchi mi chiedono la strada per Undercity. La storia ha un umorismo nero.",
		"Lordaeron costruì i campi in cui furono rinchiusi gli orchi. Ora gli orchi dividono il pane con i morti di Lordaeron. Non so come chiamarlo, ma non è poco.",
	},
	["race.scourge.muse.w09.061"] = {
		"I canali di Undercity scorrono densi e verdi, e i vivi si tappano il naso sui ponti. Io mi appoggio al parapetto e guardo la melma passare. L'acqua non è mai stata così interessante.",
		"Melma verde nei canali, pipistrelli sulle travi, speziali negli angoli. Undercity ha un odore per ogni quartiere, e io non so più distinguere quelli cattivi.",
	},
	["race.scourge.muse.w09.062"] = {
		"Stratholme bruciò per ordine del principe prima che la peste se la prendesse. Si dice che alcuni dei suoi abitanti ora camminino con noi. Se è così, sono morti due volte nella stessa settimana.",
		"Stratholme brucia ancora, in un certo senso, tutta rovine e Flagello. Mi piacerebbe vederla ripulita. Non ricostruita: ripulita.",
	},
	["race.scourge.muse.w09.063"] = {
		"Alcuni di noi fanno cose terribili con la libertà che ci è stata data. Alcuni erano terribili anche da vivi. La morte cambia una persona meno di quanto i vivi sperino.",
		"I Reietti non sono una cosa sola. Ci sono speziali che avvelenerebbero un fiume e Deathguard che ci porterebbero un bambino dall'altra parte. Cerco di essere del secondo tipo.",
	},
	["race.scourge.muse.w09.064"] = {
		"Non so più piangere. A volte resto accanto a una cosa triste finché passa, come si fa con un amico.",
		"Le lacrime erano il modo in cui il corpo faceva uscire il dolore. Il mio adesso resta dentro, senza un posto dove andare. Lo porto a fare lunghe passeggiate.",
		"Succede qualcosa di triste e gli occhi mi restano asciutti. Non è freddezza. Il pozzo è stato semplicemente riempito di terra.",
	},
	["race.scourge.muse.w09.065"] = {
		"All'osteria vado per il chiasso, non per la birra. La birra per me sa di paglia bagnata. Il chiasso sa ancora di stare tra la gente.",
		"Un boccale solo, fatto durare per ore. Gli osti mi credono {g:parsimonioso|parsimoniosa}. In verità voglio solo sedere vicino a voci calde.",
	},
	["race.scourge.muse.w09.066"] = {
		"Certi giorni riemergo dal riposo con la certezza di aver appena sentito un ordine. È sempre solo una porta, o il vento.",
		"Un grido in una piazza d'armi mi fa ancora muovere i piedi prima che io abbia deciso qualcosa. Poi decido, e resto {g:fermo|ferma}, solo per dimostrare che posso.",
	},
	["race.scourge.muse.w09.067"] = {
		"«Qui giace», dicono le lapidi, come se la questione fosse chiusa. Alcuni di noi non sono rimasti dove li avevano messi.",
		"Tutti augurano ai morti un sonno tranquillo. Nessuno ci ha chiesto se eravamo stanchi.",
	},
	["race.scourge.muse.w09.068"] = {
		"Non siamo ciò che era Lordaeron, e non siamo ciò che il Flagello ha fatto di noi. Siamo qualcosa che non ha ancora un nome, e costruiamo strada facendo. Fa paura. È anche la prima cosa nuova da molto tempo.",
		"Un popolo fatto solo di sopravvissuti al peggio. Dovremmo essere a pezzi. Invece teniamo i registri, aggiustiamo i tetti e litighiamo sulle tasse. Lo trovo magnifico.",
		"Nessuno ha progettato i Reietti. Siamo capitati, e poi abbiamo deciso di continuare a capitare. Come racconto delle origini, non è niente male.",
	},
	["race.scourge.muse.w09.069"] = {
		"prende un pezzo di pane dallo zaino, lo rigira e lo rimette a posto, come una lettera scritta in una lingua che un tempo conosceva.",
		"annusa l'aria, la testa inclinata, come per riconoscere un vecchio odore che se n'è andato prima di avere un nome.",
	},
	["race.scourge.muse.w09.070"] = {
		"tira giù la manica sull'osso scoperto del polso, per una cortesia che i vivi ricambiano di rado.",
		"sistema il cappuccio in modo che il peggio del viso resti in ombra, una piccola gentilezza verso chi passa.",
	},
	["race.scourge.muse.w09.071"] = {
		"I Deathguard hanno un detto: una tomba è solo una stanza che non hai ancora lasciato. Quasi tutti lo dicono senza sorridere, ed è così che capisci che ne sono convinti.",
		"Un vecchio Deathguard una volta mi ha detto: la lotta peggiore l'hai già persa, quindi smettila di trasalire per quelle piccole. Ci penso più spesso di quanto ammetterei.",
	},
	["race.scourge.muse.w09.072"] = {
		"Sì, sono {g:morto|morta}. No, non è contagioso. Non più.",
		"Non badate a me. Sono un cadavere, non un villano.",
	},
	["race.scourge.muse.w09.073"] = {
		"I vivi che incontro invecchieranno e moriranno mentre io resto così, pezzo più pezzo meno. Farsi degli amici è diventata un'aritmetica strana.",
		"Ogni amico vivo è un amico in prestito. So come finisce il prestito: ci sono {g:stato|stata} dall'altra parte.",
		"Sopravviverò a quasi tutti i vivi a cui voglio bene. Cerco di non dirlo ad alta voce. Hanno già abbastanza pensieri.",
	},
	["race.scourge.muse.w09.074"] = {
		"Ho visto il mio riflesso in una vetrina e per un attimo ho provato pena per chiunque fosse. Poi ho riconosciuto il mantello.",
		"Nessuno mi dirà più che sono una bellezza. In compenso nessuno mi dirà più che ho una brutta cera: sono {g:andato|andata} ben oltre.",
	},
	["race.scourge.muse.w09.075"] = {
		"La luce di Tirisfal è fioca e verdastra, gli alberi spogli e storti. I vivi la chiamano desolata. A me pare un posto che ha smesso di fingere.",
		"Alberi storti, colline basse, un cielo che non si decide mai per l'azzurro. Tirisfal ci somiglia. Anche lei sembra sopravvissuta a qualcosa.",
	},
	["race.scourge.muse.w09.076"] = {
		"Gelo, caldo del deserto, umido di palude: il clima è soprattutto affare dei vivi. Io me ne accorgo solo quando mi entra nei cardini.",
		"Non tremo e non sudo. Il mantello, per me, è solo pudore e un posto dove tenere le cose.",
	},
	["race.scourge.muse.w09.077"] = {
		"Undercity è la città più bella mai costruita in una cantina. Nominatene una migliore. Avanti.",
		"Sotterranea, umida, e nostra. Non troverete una cantina più orgogliosa in tutto il mondo.",
	},
	["race.scourge.muse.w09.078"] = {
		"L'Alleanza chiamerebbe giustizia rimettermi nella tomba. Ci sono già {g:finito|finita} una volta senza la giustizia di nessuno. Non ci torno per la loro.",
		"I vecchi alleati di Lordaeron ci vorrebbero bruciati piuttosto che liberi. Hanno avuto la loro occasione di salvarci, e sono arrivati tardi. La salvezza ce la siamo presa da soli.",
	},
	["race.scourge.muse.w09.079"] = {
		"passa il pollice lungo la cucitura sulla mascella, un piccolo gesto distratto, come i vivi toccano una vecchia cicatrice.",
		"rimette a posto con due dita un lembo di pelle staccato e lo liscia, con la stessa calma con cui si raddrizza un colletto.",
	},
	["race.scourge.muse.w09.080"] = {
		"Gli orchi parlano delle pianure aperte di Kalimdor come di un dono. Io trovo tutto quel cielo un po' sconveniente. Datemi un soffitto e qualche cripta.",
		"Thunder Bluff, Orgrimmar, the Crossroads: luoghi dell'Orda costruiti nel sole e nel vento. Ci vado, e al ritorno le cantine mi sembrano una benedizione.",
	},
	["race.scourge.muse.w09.081"] = {
		"Se c'è qualcosa che aspetta dopo la seconda morte, mi ha già {g:respinto|respinta} una volta. Non so se busserei di nuovo.",
		"I sacerdoti dei vivi promettono una ricompensa dopo la morte. Ci sono {g:andato|andata}. Se esiste, qualcuno si è dimenticato di dire al Flagello di aspettare.",
	},
	["race.scourge.muse.w09.082"] = {
		"Quel che possedevo in vita è andato a qualcun altro, o al fuoco. Tutto ciò che porto adesso me lo sono guadagnato dopo la tomba. È una borsa più piccola, e onesta.",
		"Niente eredità, niente debiti, niente terre. La morte ha saldato tutti i miei conti in una volta. Raramente ho avuto così poche scartoffie.",
	},
	["race.scourge.subzone_enter.w09.001"] = {
		"{subzone}. Qualunque cosa viva qui mi noterà prima che io noti lei. I vivi sentono sempre per primi l'odore dei morti.",
		"{subzone}. Entro più in silenzio che posso, e posso parecchio. Niente in me respira abbastanza forte da tradirmi.",
	},
	["race.scourge.subzone_enter.w09.002"] = {
		"{subzone}. Vediamo chi scappa per primo.",
		"{subzone}. Attenzione all'odore, gente: sto passando.",
		"{subzone}. Niente panico. Sono solo di passaggio.",
	},
	["race.scourge.subzone_enter.w09.003"] = {
		"entra in {subzone} con un passo rigido e regolare, il mantello stretto addosso, gli occhi che scorrono su tutto senza battere ciglio.",
		"s'inoltra in {subzone} senza fretta, col passo lento e indifferente di chi la strada non può più stancare.",
	},
	["race.scourge.subzone_enter.w09.004"] = {
		"{subzone}. Conoscevo questo posto quand'ero {g:vivo|viva}? Il nome non smuove niente. Anche questa è una risposta.",
		"{subzone}. Ascolto il nome in cerca di un'eco di prima. Silenzio. Proseguo con una cosa in meno, o un peso in meno; non saprei dire quale.",
	},
	["race.scourge.subzone_enter.w09.005"] = {
		"{subzone}. Prima cerco le torce e chiunque abbia un rancore. Poi posso ammirare il panorama.",
		"{subzone}. Uscite, ripari, e qualunque traccia del rosso dei crociati. Dopo, il paesaggio.",
	},
	["race.scourge.subzone_enter.w09.006"] = {
		"{subzone}. Sono {g:venuto|venuta} qui perché l'ho scelto io. Nessuno me l'ha indicato. Non mi abituerò mai a quanto sia bello.",
		"{subzone}. Mi ci hanno portato i miei piedi, per una faccenda mia. Una piccolezza, per quasi tutti.",
	},
	["race.scourge.subzone_enter.w09.007"] = {
		"{subzone}. Un silenzio da cripta. Mi ci troverò benissimo.",
		"{subzone}. Odore di terra umida. Mi sento a casa.",
	},
	["race.scourge.subzone_enter.w09.008"] = {
		"{subzone}. Ho tutto il tempo del mondo per guardarmi intorno, e allora lo faccio, angolo per angolo.",
		"{subzone}. Nessuna fretta. I morti non sono più in ritardo per niente che conti.",
	},
	["race.scourge.subzone_enter.w09.009"] = {
		"si ferma al margine di {subzone} e inclina la testa, in ascolto di passi con la pazienza immobile dei morti.",
		"entra in {subzone} e per un momento resta tanto immobile che nulla lì intorno sembra accorgersi del nuovo arrivo.",
	},
	["race.scourge.subzone_enter.w09.010"] = {
		"{subzone}. Qualcuno ha vissuto qui, amato qui, sepolto qualcuno qui. Ogni nome ha un cimitero nascosto dentro di sé.",
		"{subzone}. Ogni posto è costruito sulla tomba di qualcuno, se scavi abbastanza. Ho smesso di trovarlo triste.",
	},
	["race.scourge.subzone_enter.w09.011"] = {
		"{subzone}. La mano della Dama Oscura arriva lontano. Vediamo se arriva fin qui.",
		"{subzone}. Un altro nome da riferire a Undercity.",
	},
	["race.scourge.subzone_enter.w09.012"] = {
		"{subzone}. Se qualcuno qui fa uno scongiuro vedendomi, lo saluterò con la mano.",
		"{subzone}. Cercherò di avere un'aria innocua. Non funziona mai, ma mi tengo in esercizio.",
		"{subzone}. Qui dentro c'è un cane che sta per mettersi ad abbaiarmi contro. Da un momento all'altro.",
	},
	["race.scourge.subzone_enter.w09.013"] = {
		"entra in {subzone} col cappuccio calato, come si entra in una casa dove forse non si è graditi.",
		"arriva in {subzone} con un lieve scricchiolio di vecchie giunture, e nient'altro ad {g:annunciarlo|annunciarla}.",
	},
	["race.scourge.subzone_enter.w09.014"] = {
		"{subzone}. La terra qui tiene i suoi morti come al solito, in silenzio. Passando faccio loro un cenno. Cortesia professionale.",
		"{subzone}. Sotto i miei piedi c'è chi è rimasto al suo posto. Un po' lo invidio, e un po' di più lo compatisco.",
	},
	["race.scourge.subzone_enter.w39.city.001"] = {
		"{subzone}. Forse di qui ci passavo, quando avevo ancora delle opinioni sulla cena. Nessuno me ne ha parlato.",
		"Provo il nome, per vedere se smuove qualcosa. {subzone}. No. Un cassetto vuoto, e pulitissimo.",
	},
]==])

NS:RegisterContextTexts("race:scourge", "itIT", "base_social", [==[
	["greet.scourge.01"] = {
		"Vivo? Che fortuna. Goditela finché dura.",
		"Non fissarmi la mascella. Ci tengo ancora.",
	},
	["bye.scourge.01"] = {
		"Ci rivedremo. Io, di sicuro, ci sarò ancora.",
		"Arrivederci. Io non ho fretta: di tempo, ormai, ne ho fin troppo.",
	},
	["jest.scourge.01"] = {
		"Il bello di essere morti? Niente più raffreddori.",
		"Mangiare? Ci provo, per educazione. Finisce tutto sul pavimento.",
	},
	["pray.scourge.01"] = {
		"Pregare? Ho smesso quando ho smesso di respirare. Ma per te farò un'eccezione, Dama Oscura.",
		"Nessuno ascolta, laggiù. Lo dico lo stesso, per abitudine.",
	},
	["race.scourge.farewell.w09.001"] = {
		"Addio. Cerca di restare in vita: tornare come sono {g:tornato|tornata} io non vale la fatica.",
		"Arrivederci. Tieni la carne sulle ossa, e le ossa in ordine. Consiglio di chi se ne intende.",
	},
	["race.scourge.farewell.w09.002"] = {
		"Buona strada. I vivi hanno così poco tempo: spendi bene il tuo, e spendine un po' per tornare.",
		"Alla prossima. Tienimi un posto da qualche parte: non mi serve, ma mi piace essere {g:atteso|attesa}.",
	},
	["race.scourge.greet.w09.001"] = {
		"Salve. Non badare all'odore: viene insieme alla libertà.",
		"Saluti. Sì, sto parlando. Sì, sono {g:morto|morta}. Le due cose possono stare insieme.",
		"Piacere di incontrarti. Ti darei la mano, ma poi conteresti le dita.",
	},
	["race.scourge.greet.w09.002"] = {
		"Ah, una faccia che non si tira indietro. Salve, e grazie per questo.",
		"Salve, anima affine. Sì, affine: anche i morti sanno dirlo, e pensarlo.",
		"Che piacere vederti. Davvero. Non lo dico a molti.",
	},
	["race.scourge.jest.w09.001"] = {
		"Il lato buono dell'essere morti? Nessuno mi chiede di aiutare a portare la bara. Conflitto d'interessi.",
		"Un Reietto entra nella tenda di un guaritore. «Da quanto ce l'ha?» «Dal funerale.» Non gli hanno nemmeno fatto pagare.",
	},
	["race.scourge.pray.w09.001"] = {
		"Luce, se mi ascolti: adesso mi bruci. Ti chiedo lo stesso. Fanne quello che vuoi.",
		"A ciò che sta lassù, o laggiù, o da nessuna parte: io sono ancora qui. Prendila come una preghiera o come un reclamo.",
	},
	["race.scourge.thanks.w09.001"] = {
		"Grazie. Mi hai aiutato senza prima fare il conto di cosa sono. L'ho notato.",
		"Ti ringrazio. La gratitudine funziona ancora, in questo corpo, anche se poco altro funziona a dovere.",
		"Grazie. Me lo ricorderò, e i morti hanno tutto il tempo del mondo per ricordare.",
	},
	["race.scourge.thanks.w09.002"] = {
		"Grazie. Arrossirei, ma ci vorrebbe del sangue che si muove da qualche parte.",
		"Ti sono {g:obbligato|obbligata}. Ti offrirei da bere, ma poi starei solo a guardarti mentre te lo godi.",
	},
	["race.scourge.toast.w09.001"] = {
		"Alla Dama Oscura, che ci ha restituito la testa! E a chi ce la ricuce dopo.",
		"Ai vivi di questa tavola: bevete anche per me, io il sapore non lo sento. Mi godrò lo spettacolo.",
	},
]==])

NS:RegisterContextTexts("race:scourge", "itIT", "base_memory", [==[
	["mem.ret.scourge.w09.001"] = {
		"Mi ricordo di {zone}, e mi fa più piacere del dovuto. La mia memoria ha perso tanto, una volta, che ogni posto che trattiene mi sembra una piccola vittoria.",
		"Sono già {g:stato|stata} a {zone}, e me lo ricordo bene. Dopo tutto il passato che la tomba si è presa, ogni nuovo ricordo che riesco a tenere è mio due volte.",
		"{zone}. Conosco questo terreno. Noi Reietti collezioniamo i ricordi con cura: la prima raccolta è andata quasi tutta persa.",
	},
]==])

NS:RegisterContextTexts("race:scourge", "itIT", "base_relations", [==[
	["race.scourge.relation_player.001"] = {
		"{other}. Una delle poche persone che non hanno mai fatto un passo indietro quando mi avvicinavo.",
		"Ecco {other}. Mi guarda e vede una persona. Questo non lo dimentico.",
		"{other}. Bene. Qualcuno che non ha bisogno che io sia {g:vivo|viva}.",
	},
	["race.scourge.thanks.001"] = {
		"Grazie. È passato tanto tempo da quando qualcuno mi ha {g:aiutato|aiutata} senza trattenere il fiato.",
		"Grazie. Non sono molti quelli che darebbero una mano a un morto.",
	},
	["race.scourge.relation_player.w02.01"] = {
		"{other}. Qualcuno che sono {g:contento|contenta} di vedere. Avevo dimenticato che quella sensazione avesse un sapore.",
		"Ecco {other}. Qualunque cosa abbia perso morendo, questo genere di gioia non era nel mucchio.",
	},
	["race.scourge.relation_npc.w09.001"] = {
		"Un volto che conosco. I vivi che si abituano a me sono rari: ne tengo il conto con cura.",
		"Ancora {other}. La prima volta, un passo indietro. Ora, a malapena un'occhiata. L'abitudine: l'unica cura che ho trovato per l'essere morti.",
		"Ah, questa persona. Mi conosce, e mi parla ancora. Le piccole cose contano più di quando respiravo.",
	},
	["race.scourge.relation_player.w09.001"] = {
		"{other}. Pochi vivi mi lasciano camminare alle loro spalle. Questa persona non si volta nemmeno.",
		"Ecco {other}. La fiducia è lenta, per i morti: ci ha traditi il nostro stesso principe. Questa persona la mia ce l'ha lo stesso.",
		"{other}. Qualcuno che non tengo d'occhio nemmeno a metà.",
	},
	["race.scourge.relation_player.w09.002"] = {
		"{other}! Qualcosa in questo petto freddo si solleva un poco. Lo chiamerò gioia: là dentro non si muove nient'altro.",
		"Ah, {other}. Compagnia che sceglierei. Per essere un cadavere, ho gusti sorprendentemente difficili.",
	},
	["race.scourge.relation_player.w09.003"] = {
		"Devo qualcosa a {other}. I debiti sono tra le poche cose di cui sento ancora tutto il peso.",
		"{other}. Mi ha aiutato quando aiutare i morti non procura a nessuno un grazie. Tengo una breve lista di persone così. Brevissima.",
	},
	["race.scourge.relation_player.w09.004"] = {
		"{other}. Ho imparato a leggere i vivi: la mano che si sposta, il sorriso che aspetta. Sto leggendo adesso.",
		"Ecco {other}. Non ho bisogno di dormire, quindi non ho mai bisogno di voltare le spalle. Utile, vicino a certa gente.",
		"{other}. Osservare, e tacere.",
	},
	["race.scourge.relation_player.w09.005"] = {
		"{other}. La putrefazione mi porta via la carne poco a poco. I rancori, quelli li lascia stare.",
		"Ecco {other}. Sono {g:morto|morta} una volta e al ritorno non ho perdonato niente. Non vedo perché cominciare adesso.",
	},
	["race.scourge.relation_player.w09.006"] = {
		"{other}. Un rivale tiene sveglia la mente, e la mente è la parte di me ancora mia. Accetto volentieri l'esercizio.",
		"Ah, {other}. Qualunque cosa tu stia vincendo, posso aspettare. Ormai non ho altro che pazienza.",
	},
	["race.scourge.relation_player.w09.007"] = {
		"{other}. Abbiamo combattuto nella stessa mischia. Ho incassato una ferita che nessun corpo vivo scrollerebbe via, e questa persona non ha battuto ciglio a vederla.",
		"Ecco {other}, che ha combattuto al mio fianco. Ci vuole stomaco per stare spalla a spalla con un morto. Questa persona ce l'aveva.",
	},
	["race.scourge.relation_player.w09.008"] = {
		"{other}, dopo un bel po'. Per i morti il tempo scorre in modo strano. Questa assenza però l'ho notata.",
		"Ecco {other}. Più di un mese. Ho smesso di contare quasi tutto, ma questo l'ho contato.",
	},
	["race.scourge.relation_player.w09.009"] = {
		"{other}! Un'altra anima libera della Dama Oscura, e per giunta una persona amica. Possiamo smettere di fingere di stare a nostro agio tra i vivi.",
		"Ecco {other}. Due Reietti che hanno scelto di farsi compagnia. A Undercity la chiamerebbero una stranezza. Io la chiamo fortuna.",
	},
	["race.scourge.relation_player.w09.010"] = {
		"{other}. Se avessi ancora un battito, starebbe correndo. Invece c'è solo questo freddo, e il freddo sa aspettare.",
		"Ecco {other}. Sono {g:stato|stata} nella tomba e ne sono {g:tornato|tornata}. Un rancore come questo me lo porterei laggiù due volte.",
		"{other}. Non qui.",
	},
	["race.scourge.relation_player.w09.011"] = {
		"{other}. Conosco quel volto. Di questi tempi la memoria mi perde parecchie cose, ma questa l'ha tenuta.",
		"Una figura nota: {other}. I morti a volte dimenticano il proprio nome. Non il suo.",
	},
	["race.scourge.relation_player.w09.012"] = {
		"{other}. La paura senza battito è una cosa strana: niente corsa, niente sudore, solo un freddo che si fa più acuto. Resto immobile.",
		"Ecco {other}. Una parte di me vorrebbe sparire tra la folla. Vecchia abitudine dei Reietti: prima nascondersi, poi fare domande.",
	},
]==])

NS:RegisterContextTexts("race:scourge", "itIT", "base_context", [==[
	["race.scourge.npc_meet.001"] = {
		"{other} mi chiede se mangerò. Una domanda gentile, e coraggiosa. Rispondo di no, per risparmiare entrambi.",
		"Una stanza? La prendo. Non dormo, ma rimuginare è più comodo con una porta da chiudere.",
	},
	["race.scourge.npc_meet.002"] = {
		"Niente paura, le mie monete sono pulite. Più delle mie mani, di sicuro.",
		"Compro, se te la senti di prendere soldi da un cadavere.",
	},
	["race.scourge.other_action.001"] = {
		"Un invito? A me? I vivi si fanno sempre più coraggiosi.",
		"Un gruppo. D'accordo. Non mangio le vostre razioni, e non mi serve un turno per dormire.",
	},
	["race.scourge.npc_meet.w02.01"] = {
		"Al mio passaggio la mano della guardia scivola verso l'elsa. Giusto. Farei lo stesso.",
		"Una guardia mi osserva un po' più a lungo degli altri. Faccio un cenno. Non mi costa niente, e la confonde.",
		"Mani in vista, passo tranquillo. Le guardie e i morti vanno più d'accordo così.",
	},
	["race.scourge.other_action.w02.01"] = {
		"Un saluto? A me? Be'. Ricambio, piano, così non si stacca niente.",
		"Che gentilezza. Di solito la gente mi saluta con una torcia in mano.",
	},
	["race.scourge.npc_meet.w09.001"] = {
		"Solo una sedia nell'angolo, per favore. Non mangerò, e prometto di non abbassare l'umore più di quanto abbia già fatto.",
		"Non serve cambiare le lenzuola. Mi stendo più per abitudine che per bisogno, e non mi rigiro nel letto.",
		"Da bere? Versa il più economico. Tanto non sento la differenza, e la botte buona puoi tenerla per i vivi.",
	},
	["race.scourge.npc_meet.w09.002"] = {
		"In una locanda cerco subito il focolare. Non per il calore: ne sento poco. Per come i vivi gli si radunano intorno.",
		"Boccali, il vapore dello stufato, qualcuno che ride troppo forte. Un tempo ero {g:vivo|viva} anch'io e sedevo a tavole così. I dettagli non tornano, solo la forma.",
	},
	["race.scourge.npc_meet.w09.003"] = {
		"{other} non sussulta e non sorride. Posa il boccale e passa oltre. A dirla tutta, la migliore accoglienza di tutta la settimana.",
		"Poche parole, modi spicci, nessuna impressione. Nessun segno di scongiuro, nessuno strillo. Quasi quasi mi ci affeziono, a questo posto.",
	},
	["race.scourge.npc_meet.w09.004"] = {
		"Sì, compro. No, la frutta non la tocco. Possiamo esserne sollevati entrambi.",
		"Le mie monete valgono come quelle di chiunque. Sono state in una cripta, non in una fogna. Per lo più.",
		"Puoi smettere di stringere il banco così. Sono qui per fare acquisti, non per infestarti la bottega.",
	},
	["race.scourge.npc_meet.w09.005"] = {
		"Pane, formaggio, carne secca. Ne compro comunque. Masticare dà qualcosa da fare alla mascella, e alle cuciture un po' di esercizio sembra piacere.",
		"Filo, aghi, un po' di sale da imbalsamazione se il mercante ne ha. La lista della spesa dei morti è corta, e molto pratica.",
		"Il mercante dice un prezzo e ci aggiunge qualcosa per l'odore, sospetto. Lascio correre. Discutere stanca i vivi molto più di me.",
	},
	["race.scourge.npc_meet.w09.006"] = {
		"{other} mi accoglie con allegria. Allegria vera. O gli affari vanno molto a rilento, o qui c'è uno stomaco più forte della media.",
		"Un sorriso, da dietro il banco, rivolto a un cadavere. Non so bene cosa fare con la faccia. Del resto, di questi tempi fa poco comunque.",
	},
	["race.scourge.npc_meet.w09.007"] = {
		"Gli occhi della guardia vanno alla mia mascella, poi alle mani, poi di nuovo alla mascella. Tutti controllano la mascella.",
		"Una guardia mi squadra. Conosco bene quello sguardo: non è odio, è il conto silenzioso di cosa accadrebbe se a un tratto perdessi la ragione.",
	},
	["race.scourge.npc_meet.w09.008"] = {
		"Riposo. Sono dalla tua parte, qualunque cosa suggerisca la mia faccia.",
		"Stessa bandiera, guardia. L'Orda ci ha accolti: tanto vale che smetti di stringere l'arma.",
		"Calma. La Dama Oscura ha stretto lo stesso patto del tuo Capoguerra. Ci sono dentro anch'io, marciume compreso.",
	},
	["race.scourge.npc_meet.w09.009"] = {
		"Una guardia dell'Alleanza. Alcuni di noi, un tempo, montavano la guardia in posti come quello sotto i colori di Lordaeron. Ora siamo proprio ciò contro cui quei posti furono costruiti.",
		"Acciaio dell'Alleanza che mi osserva. I figli di Lordaeron e i suoi morti si squadrano dai due lati di una strada. A nessuno dei due piace il panorama.",
	},
	["race.scourge.npc_meet.w09.010"] = {
		"La bestia volante mi annusa più a lungo del dovuto. Poi abbassa la testa. Qualunque cosa abbia sentito, ha deciso che sono un carico.",
		"Se cado, probabilmente sopravvivo all'atterraggio. Magari a pezzi. I morti sono molto rilassati quanto all'altezza.",
		"Chi governa i voli guarda me, poi la cavalcatura, poi le cinghie. Sì. Stringile bene. Preferirei non perdere un braccio sopra le colline.",
	},
	["race.scourge.npc_meet.w09.011"] = {
		"Uno dei nostri al posatoio. Bene. Dammi una cavalcatura a cui non importi che odore ho.",
		"Ah, gente della nostra stessa cucitura. Scegli una cavalcatura tranquilla, e saltiamo la parte in cui tutti si tappano il naso.",
	},
	["race.scourge.npc_meet.w09.012"] = {
		"Di nuovo a lezione. La mente impara ancora, anche se la carne non cresce più. È stata la prima buona notizia dopo che mi sono {g:rialzato|rialzata}.",
		"Insegnami. Non ho altro che tempo e una volontà tutta mia, e intendo spenderli entrambi per migliorare.",
		"Addestramento. Strano, perfezionare un corpo che va lentamente in pezzi. D'altra parte, era la mente che voleva il Re dei Lich, e non l'avrà.",
	},
	["race.scourge.npc_meet.w09.013"] = {
		"Urla pure. Ho passato abbastanza tempo con una voce in testa a darmi ordini. Con la tua, almeno, posso discutere.",
		"Un insegnamento duro? Bene. Il dolore quasi non mi arriva: dovrai provare con la pazienza.",
	},
	["race.scourge.npc_meet.w09.014"] = {
		"Custodiscilo bene. Non ho fretta di tornare a prenderlo. Non ho fretta di niente.",
		"Oggetti da depositare. Prima che tu lo chieda: no, nessuno è uscito da una tomba. Di recente.",
		"Tienimeli al sicuro. Non è che tema di perderli. Mi consola solo che qualcosa di mio resti tutto intero.",
	},
	["race.scourge.npc_meet.w09.015"] = {
		"{other} chiede aiuto, e rabbrividisce solo un poco. Comprensibile. Accetto il lavoro: è così che i morti si guadagnano un posto tra i vivi.",
		"Qualcuno ha un incarico da affidare e ha scelto il cadavere nella stanza. Forse per disperazione. Forse per fiducia. Farò finta che sia fiducia.",
		"Una richiesta fatta liberamente, che sono {g:libero|libera} di rifiutare. È una libertà ancora abbastanza nuova da avere un buon sapore. Accetto comunque.",
	},
	["race.scourge.npc_meet.w09.016"] = {
		"Gente nostra. Non serve il discorso sul dovere verso la Dama Oscura: dimmi solo dove.",
		"Siamo Reietti tutti e due, quindi lascia perdere le distanze educate. Cosa c'è da fare, e chi c'è da seppellire?",
	},
	["race.scourge.npc_meet.w09.017"] = {
		"Un tauren che chiede aiuto ai Reietti, e sul serio. Furono i tauren a parlare per noi quando l'Orda avrebbe potuto voltarci le spalle. Non lo dimentico.",
		"Quei grandi occhi pazienti che mi guardano senza ribrezzo. Farei il lavoro anche solo per questo.",
	},
	["race.scourge.npc_meet.w09.018"] = {
		"Dietro il banco, una mano verde versa da bere e l'altra resta vicina alla mannaia. Mi offenderei, se non fosse un servizio così sensato.",
		"Gente orchesca manda avanti la casa. Onore e parole semplici, dicono. Le parole semplici, almeno, le leggo su quella faccia: «non cominciare niente».",
	},
	["race.scourge.npc_meet.w09.019"] = {
		"Fai pure il tuo segno contro i morti, se ti serve. Poi vendimi qualcosa. Le due cose possono succedere insieme.",
		"Troll e Reietti che commerciano. Nessuno si fida di nessuno, tutti sono educati. L'Orda in miniatura.",
	},
	["race.scourge.npc_meet.w09.020"] = {
		"La Dama Oscura. Ha spezzato la catena che avevamo in testa e ci ha chiesto solo di tenere affilata la volontà. Mi inchino, quanto me lo permettono queste vecchie giunture.",
		"Lady Sylvanas. La libertà ha un volto, ed è pallido e freddo così. Nessun altro ci avrebbe strappati alla presa del Re dei Lich.",
		"La Regina Banshee in persona. Alcuni di noi la seguono per amore, altri per paura, altri per semplice gratitudine. Sono qui davanti a lei e non so dire quale sia il mio caso.",
	},
	["race.scourge.npc_meet.w09.021"] = {
		"posa le monete sul banco una alla volta, piano, così che il mercante non debba toccare una mano morta.",
		"tiene le dita lontane da quelle del mercante e fa scivolare il pagamento con la punta delle unghie.",
	},
	["race.scourge.npc_meet.w09.022"] = {
		"Il dolore, evidente sul volto di {other}. I vivi soffrono con tutto il corpo. Questo lo ricordo, e un po' lo invidio.",
		"{other} ha l'aspetto che per me hanno le rovine di Lordaeron: qualcosa di rotto, eppure in piedi. Tengo la voce bassa.",
	},
	["race.scourge.other_action.w09.001"] = {
		"Ci sto. Se qualcuno deve entrare per primo, che sia chi è già morto.",
		"Un invito. Vengo, e cercherò di non gocciolare addosso a nessuno.",
		"D'accordo. Combatto bene e mi lamento poco. Le lamentele sono finite più o meno quando è finito il respiro.",
	},
	["race.scourge.other_action.w09.002"] = {
		"Un duello? Va bene. Non spaventarti se si stacca qualcosa. Non vuol dire che mi arrendo.",
		"Accetto. Il dolore mi arriva tardi e leggero. Dovrai essere convincente.",
		"Uno scontro con un morto. Scelta audace. Mi piace l'audacia.",
	},
	["race.scourge.other_action.w09.003"] = {
		"risponde al gesto con un lento cenno del capo, badando alla mascella.",
		"alza in risposta una mano grigia; i punti di sutura al polso scricchiolano appena.",
		"ricambia il saluto con un inchino rigido e breve, quello che giunture come queste ancora concedono.",
	},
	["race.scourge.other_action.w09.004"] = {
		"Uno scambio? Va bene. Tutto quello che ti passo è stato pulito. Più o meno.",
		"Trattiamo. Dicono che i morti siano duri negli affari. Non abbiamo molto altro in cui mettere i nostri desideri.",
	},
	["race.scourge.other_action.w09.005"] = {
		"Un altro incarico preso. La mia volontà, la mia scelta, la mia commissione. Dopo il Flagello, perfino le faccende sanno di libertà.",
		"Un lavoro accettato. Dopo, tendo l'orecchio per sentire se un'altra voce ha detto sì al posto mio. Silenzio. Bene.",
	},
]==])

NS:RegisterContextTexts("race:scourge", "itIT", "base_world", [==[
	["race.scourge.journey.001"] = {
		"Su e via. Il vento mi passa attraverso, così si risparmia la fatica di girarmi intorno.",
		"In volo. Se cado, almeno non sarà la prima volta che muoio.",
		"Il mondo si rimpicciolisce sotto di me. Da quassù non si capisce quali campi si sia presa la peste.",
	},
	["race.scourge.quest_complete.001"] = {
		"Fatto. Ora puoi smettere di fissarmi.",
		"Ecco. Non serve ringraziarmi, e non serve stare così lontano.",
		"Finito. Ti stringerei la mano, ma preferisci di no.",
	},
	["race.scourge.quest_complete.002"] = {
		"Ho scelto io di farlo. Nessuna voce in testa, solo la mia. Mi sembra ancora un piccolo miracolo.",
		"Un compito preso e portato fino in fondo per mia volontà. Il Flagello non me l'ha mai concesso.",
		"Fatto, e fatto perché l'ho deciso io. Ogni volta ha un sapore un po' meno strano.",
	},
	["race.scourge.quest_complete.003"] = {
		"china il capo con una cortesia rigida, un gesto che viene da una vita sepolta da tempo.",
		"chiude la questione e fa un passo indietro, come chi è abituato a gente che preferisce un po' di distanza.",
		"emette un suono secco e rauco che un tempo, forse, era un sospiro di soddisfazione.",
	},
	["race.scourge.quest_progress.001"] = {
		"Una parte, dunque. Di pazienza ne ho da vendere: è una delle poche cose che mi sono rimaste.",
		"Non è finita, ma va avanti. Come me.",
	},
	["race.scourge.journey.w02.01"] = {
		"Ancora a terra. Alla terra non importa cosa sono, il che la rende compagnia migliore di tanti.",
		"Piedi a terra. Niente in me si lamenta del volo. Niente in me si lamenta più di granché.",
	},
	["race.scourge.journey.w09.001"] = {
		"La terra mi lascia andare. Niente vuoto allo stomaco, solo una vaga curiosità per il panorama.",
		"In volo. I vivi stringono le cinghie fino a farsi sbiancare le nocche. Le mie sono già di quel colore, perciò mi tengo e basta.",
		"Su, nel vento. Il freddo quassù non trova niente in me che se ne curi ancora.",
	},
	["race.scourge.journey.w09.002"] = {
		"si sistema in sella mentre la bestia si alza, la schiena dritta e il corpo immobile, come un carico che conosce la sua destinazione.",
		"sale in aria senza un sussulto, il mantello che schiocca, le mani posate sulle cinghie.",
	},
	["race.scourge.journey.w09.003"] = {
		"Se cado, lasciatemi pure lì. Torno a piedi.",
		"Calma, bestia. Stai portando un cadavere con degli impegni.",
	},
	["race.scourge.journey.w09.004"] = {
		"Dall'alto la terra sembra intera. I vivi vedono campi e strade. Io continuo a cercare i punti dove qualcosa è andato storto, per abitudine.",
		"Laggiù le strade sembrano punti di sutura che tengono insieme la terra. Di cuciture me ne intendo un po'.",
	},
	["race.scourge.journey.w09.005"] = {
		"Giù. Le giunture scricchiolano un po' per essere rimaste ferme tanto a lungo. Ecco tutto il mio mal di viaggio.",
		"Di nuovo a terra. Un cavaliere vivo si stirerebbe gemendo. Io devo solo controllare che non sia caduto niente per strada.",
		"A terra, e nemmeno un capello fuori posto. Soprattutto perché non ne sono rimasti molti.",
	},
	["race.scourge.journey.w09.006"] = {
		"scende di sella con movimenti rigidi e si tasta le tasche, e poi le cuciture, per assicurarsi che sia arrivato tutto.",
		"smonta e resta un attimo in piedi, imperturbabile, il vento che tira ancora il mantello e nient'altro.",
	},
	["race.scourge.journey.w09.007"] = {
		"Grazie del passaggio. Hai portato il passeggero con molta calma.",
		"Bel volo. Nessuno ha urlato, nemmeno io.",
	},
	["race.scourge.journey.w09.008"] = {
		"Di nuovo a terra, tra i vivi e il loro rumore. Il cielo era più silenzioso. Il cielo non fissa.",
		"A terra. Ora comincia la parte in cui la gente si scansa senza sapere bene perché.",
	},
	["race.scourge.journey.w09.009"] = {
		"In volo ricordo che i vivi, qui, provavano gioia. La cerco in me e trovo qualcosa di più piccolo: una specie di quiete.",
		"Il vento mi sfreccia accanto e del suo freddo non sento niente. Peccato. Mi sarebbe piaciuto sentirlo, una volta, con una faccia viva.",
	},
	["race.scourge.journey.w09.010"] = {
		"Giù, e di nuovo la terra sotto di me. Ci ho passato abbastanza tempo sotto; sopra mi sta meglio.",
		"Terra. Bene. L'ho conosciuta da sotto e dall'alto, e camminarci sopra resta il mio modo preferito.",
	},
	["race.scourge.journey.w09.011"] = {
		"Su, bestia. E niente picchiate: certi miei pezzi sono solo legati.",
		"Volo tranquillo, per favore. Mi tengono insieme filo e buone intenzioni.",
	},
	["race.scourge.quest_complete.w09.001"] = {
		"Ecco, è tutto finito. Se ti tranquillizza, contati pure le dita quando me ne sarò {g:andato|andata}.",
		"Fatto. Su, controlla pure che non ci sia caduto dentro qualcosa di mio. Un dito, un orecchio. Capita.",
		"Finito, e durante il lavoro non mi si è staccato niente. Per me è una buona giornata.",
	},
	["race.scourge.quest_complete.w09.002"] = {
		"Ho dato la mia parola e l'ho mantenuta. Per i vivi è poca cosa. Per uno di noi, una parola mantenuta è la prova che dentro c'è ancora qualcuno a mantenerla.",
		"Promesso, e consegnato. Qualunque altra cosa si sia presa la tomba, mi ha lasciato la capacità di mantenere una promessa.",
		"La mia parola, data liberamente e liberamente mantenuta. I morti dovrebbero essere infidi. Mi piace deludere le aspettative.",
	},
	["race.scourge.quest_complete.w09.003"] = {
		"chiude la faccenda con un breve cenno, e le giunture secche del collo scricchiolano appena.",
		"apre e chiude una volta le dita rigide, come per accertarsi che le mani che hanno fatto il lavoro siano ancora al loro posto, e le lascia ricadere.",
	},
	["race.scourge.quest_complete.w09.004"] = {
		"Pagami in monete, non con quello sguardo. Di sguardi così ne ho avuti abbastanza.",
		"Le monete, prego. La faccia che stai facendo non si spende da nessuna parte.",
		"Il tuo oro, se non ti dispiace. Il brivido tienilo pure: ne ho già una collezione.",
	},
	["race.scourge.quest_complete.w09.005"] = {
		"Finito. Per un attimo ho quasi sentito la soddisfazione di una volta, quella calda. Poi è passata, ed è rimasta quella semplice. Mi accontento di quella.",
		"I vivi festeggiano queste cose con una cena e un po' di compagnia. Io resto qui un momento, e questa è la mia festa.",
	},
	["race.scourge.quest_complete.w09.006"] = {
		"Un altro compito per Undercity. I Reietti sono pochi, perciò ognuno di noi deve valere per dieci.",
		"Ecco un'altra cosa che i Reietti hanno fatto da soli. Nessun altro l'avrebbe fatta per noi.",
		"Segnatelo a nome dei Reietti. Siamo abituati al fatto che nessun altro tenga il conto.",
	},
	["race.scourge.quest_complete.w09.007"] = {
		"Nessuno è svenuto quando ho consegnato tutto. O sto imparando a stare in piedi con educazione, o si stanno abituando a noi.",
		"Neanche un urlo alla consegna. Per i Reietti, il progresso si misura in urla risparmiate.",
		"Mi hanno ringraziato da dieci passi di distanza. Tra i Reietti si impara a sentire la gratitudine da lontano.",
	},
	["race.scourge.quest_complete.w09.008"] = {
		"resta in silenzio un momento, poi emette una risata secca e roca che sembra cogliere di sorpresa perfino chi la fa.",
		"emette un suono rauco di approvazione, quanto di più simile a un sospiro possa fare un corpo senza fiato.",
	},
	["race.scourge.quest_complete.w09.009"] = {
		"Gli speziali della Royal Apothecary Society vorrebbero un rapporto completo: cosa ho visto, cosa ho toccato, che odore aveva. Aspetteranno. Mi sto godendo la fine del lavoro.",
		"A Undercity c'è sempre uno speziale pronto a farmi scrivere tutto in un registro, con le misure. Gli darò un'alzata di spalle.",
	},
	["race.scourge.quest_complete.w09.010"] = {
		"Ecco. Fatto da qualcuno senza polso e con tutta la pazienza del mondo. Hai fatto un affare.",
		"Finito. Niente pasti, niente sonno, niente lamentele. I morti sono ottimi lavoranti.",
		"Tutto sistemato. Non ho fatto nemmeno una pausa per mangiare. Del resto, la faccio di rado.",
	},
	["race.scourge.quest_complete.w09.011"] = {
		"Il Re dei Lich mi faceva andare e venire senza fine, e niente di tutto quello era mio. Questa commissione non era più grande, ma l'ho scelta io. Tutta la differenza è lì, ed è enorme.",
		"Sotto il Flagello ogni compito finito portava solo all'ordine successivo. Ora un compito finisce, e il prossimo aspetta finché non decido io.",
	},
	["race.scourge.quest_complete.w09.012"] = {
		"Dite agli orchi che l'ha fatto {g:un Reietto|una Reietta}. Non ci crederanno, e poi dovranno crederci.",
		"Se qualcuno nell'Orda lo chiede, rispondete: uno dei Reietti di Sylvanas. E che ci riflettano.",
	},
	["race.scourge.quest_complete.w09.013"] = {
		"Una volta finivo le cose perché la vita era breve. Ora non ho nessuna fretta, e le finisco lo stesso. Abitudine, o qualcosa di meglio.",
		"Da {g:vivo|viva}, un compito così era una corsa contro gli anni. Gli anni hanno smesso di contarmi. L'ho fatto comunque.",
	},
	["race.scourge.quest_complete.w09.014"] = {
		"mette da parte l'ultima cosa e con il palmo rimette a posto la mascella allentata, con aria soddisfatta.",
		"fa un cenno soddisfatto, poi deve tenersi ferma la mascella, che ha annuito un po' più del resto.",
	},
	["race.scourge.quest_complete.w09.015"] = {
		"La Scarlet Crusade ci chiama abomini. Gli abomini, a quanto pare, mantengono la parola.",
		"Che la Crusade predichi pure sui morti che camminano. {g:Questo morto|Questa morta} che cammina ha finito il lavoro.",
	},
	["race.scourge.quest_complete.w09.016"] = {
		"Nessuno aspetta di sapere com'è andata. Me lo racconto da me, in breve, e il racconto basta.",
		"Finito, e nessuno a cui dirlo. Lo dirò più tardi alle pietre di Undercity: ne hanno sentite di peggio.",
	},
	["race.scourge.quest_complete.w09.017"] = {
		"Scusa l'odore. Almeno il lavoro è buono, e il lavoro è quello che hai chiesto.",
		"È fatta. Sì, quest'odore sono io. No, non va via.",
		"Finito. Mi avvicinerei per consegnartelo, ma dicono che l'olio da imbalsamazione sia un gusto da acquisire.",
	},
	["race.scourge.quest_complete.w09.018"] = {
		"La sala del trono di Lordaeron giace in rovina sopra Undercity. Ogni piccolo compito come questo è un modo di dire che i morti abitano ancora lì, e intendono restarci.",
		"Sopra la città, la vecchia capitale si sbriciola. Sotto, noi portiamo a termine le cose. Una di più.",
	},
	["race.scourge.quest_complete.w09.019"] = {
		"Puoi respirare, adesso. Non mi offendo: io ci ho rinunciato da un pezzo.",
		"Finito. Puoi rilassarti. Non mordo. Quasi mai.",
	},
	["race.scourge.quest_complete.w09.020"] = {
		"Credo che la persona che ero prima ne sarebbe stata fiera. Non posso chiederglielo. Ne sarò {g:fiero|fiera} io, al posto suo.",
		"La persona che ero a Lordaeron l'avrebbe fatto meglio, o peggio. Non lo saprò mai. Questa versione l'ha fatto.",
	},
	["race.scourge.quest_complete.w09.021"] = {
		"Questo è fatto. Dite al prossimo della lista che i morti hanno voglia di lavorare.",
		"Portatemi il prossimo. I morti non si stancano, e mi dispiacerebbe sprecarlo.",
	},
	["race.scourge.quest_complete.w09.022"] = {
		"resta immobile per un po' dopo la consegna, senza battere ciglio, come in ascolto di un'emozione che tarda ad arrivare.",
		"indugia un momento con un'aria vagamente perplessa, quella di chi fruga in tasca cercando qualcosa che un tempo c'era.",
	},
	["race.scourge.quest_complete.w09.023"] = {
		"Con le monete comprerò cibo di cui sento appena il sapore. Lo comprerò comunque: masticare fa passare il tempo, e ricorda alla mascella a cosa serve.",
		"Per i vivi la ricompensa è un pasto caldo. Per me uno freddo, mangiato per abitudine. Sembra comunque una ricompensa.",
	},
	["race.scourge.quest_complete.w09.024"] = {
		"Finito. Non fare storie: non saprei cosa farmene.",
		"Ecco. Niente discorsi, per favore. I morti non sanno ricevere complimenti.",
		"Fatto e consegnato. Qualunque ringraziamento avessi in mente, consideralo ricevuto.",
	},
	["race.scourge.quest_complete.w09.025"] = {
		"Tirisfal ce l'ha insegnato presto: i Reietti ottengono ciò per cui lavorano, e poco più. Ecco un altro poco, guadagnato.",
		"Brill, Deathknell, il Sepulcher: la nostra gente ha costruito ogni avamposto con commissioni come questa. Il mio mattone l'ho messo.",
	},
	["race.scourge.quest_complete.w09.026"] = {
		"Lo ammetto: a metà ho pensato di mollare. Poi mi è tornato in mente che nessuno può costringermi nemmeno a mollare.",
		"Finito. Mi ha portato fin qui la mia volontà, la stessa cosa testarda che ha detto di no al Re dei Lich.",
	},
	["race.scourge.quest_complete.w09.027"] = {
		"Fatto, e senza nemmeno morire. Di nuovo.",
		"Un altro lavoro a cui sono {g:sopravvissuto|sopravvissuta}. Uso il termine in senso lato.",
		"Concluso, e tutto d'un pezzo. Quasi tutto.",
	},
	["race.scourge.quest_complete.w09.028"] = {
		"si pulisce dalla manica una macchia scura, controlla le cuciture sotto, e passa a quello che viene dopo.",
		"ritira una cucitura sfilacciata al polso, come i vivi si sistemano il colletto dopo un lavoro ben fatto.",
	},
	["race.scourge.quest_progress.w09.001"] = {
		"Una parte è fatta. Il resto si conserva: quasi tutto si conserva meglio di me.",
		"A metà strada. Piano e senza sosta, come il marciume, ma in una direzione utile.",
		"A metà. Non ho fretta: la tomba mi ha {g:guarito|guarita} dalla fretta.",
	},
	["race.scourge.quest_progress.w09.002"] = {
		"conta quel che resta sulle dita rigide, perde un briciolo di pazienza e prosegue.",
		"spunta qualcosa sulle dita grigie e rigide e riprende a camminare senza fretta.",
	},
	["race.scourge.quest_progress.w09.003"] = {
		"C'è tutto. Torno da chi me l'ha chiesto, e cercherò di non farlo sussultare.",
		"Raccolto tutto. Ora si riscuote, e si guarda qualcuno fingere di non fissarmi.",
		"Qui ho finito. Ora la strada del ritorno, che per una volta non mi pesa: le gambe non si stancano mai.",
	},
	["race.scourge.quest_progress.w09.004"] = {
		"Tutto pronto per la consegna. Non è proprio impazienza, ma ricordo com'era, e questa le somiglia.",
		"Ho raccolto tutto. Si muove una pallida cugina dell'orgoglio. La lascio venire con me.",
	},
	["race.scourge.reputation_change.w09.001"] = {
		"Pensano un po' meglio di un Reietto. Non credevo che contasse. Conta, un poco.",
		"Una scheggia di fiducia in più, concessa a un morto. La porterò con cura: è fragile, come chi me l'ha data.",
		"Qualcuno ha deciso che sono meno mostro di quanto pensasse. Piccola vittoria. Me la tengo.",
	},
	["race.scourge.rest_enter.w09.001"] = {
		"Un posto per riposare. Il letto non mi serve come ai vivi, ma prendo il silenzio, e il diritto di sedermi senza che nessuno mi fissi.",
		"Mura sicure. Non mi stanco, propriamente, ma qualcosa in me si allenta, un pugno che non sapevo di tenere chiuso.",
		"Finalmente un posto dove smettere di essere {g:osservato|osservata}. I morti non hanno bisogno di dormire; ciò che ci serve, ogni tanto, è essere ignorati.",
	},
	["race.scourge.rest_enter.w09.002"] = {
		"Una sedia, niente letto. I morti sono clienti economici: non dormono, mangiano pochissimo e non si lamentano mai degli spifferi.",
		"Niente stanza per me, grazie. Mi basta un angolo, e cercherò di non spaventare gli altri ospiti.",
	},
	["race.scourge.rest_enter.w09.003"] = {
		"si siede con la cura rigida delle vecchie giunture, e diventa così immobile che la stanza presto si dimentica di {g:lui|lei}.",
		"trova un angolo in disparte, tira su il cappuccio e si sistema in un'immobilità paziente, senza respiro.",
		"si cala su una panca e posa entrambe le mani piatte sul tavolo, come per ancorare un corpo che ha dimenticato come si fa a stancarsi.",
	},
]==])

NS:RegisterContextTexts("race:scourge", "itIT", "base_dialogues", [==[
	["race.scourge.npcd_flightmaster_bye.w09.001"] = {
		"Tieniti forte. Almeno il freddo lassù non ti darà fastidio: i vivi arrivano che battono i denti.",
		"Si parte. E tieni ben stretta quella mascella: in quota tira aria.",
	},
	["race.scourge.npcd_flightmaster_open.w09.001"] = {
		"Sali. All'inizio le bestie non sopportavano l'odore dei Reietti. Hanno imparato. Anch'io.",
		"Su, in sella. Con te non serve calmare la bestia: tu non tremi, e lei lo sente.",
	},
	["race.scourge.npcd_flightmaster_route.w09.001"] = {
		"Lungo e freddo. Non che il freddo ti dica granché. Goditi il silenzio.",
		"Lassù è tranquillo. Quasi tutti parlano per farsi coraggio; la tua gente sta seduta a guardare la terra che scorre.",
	},
	["race.scourge.npcd_guard_bye.w09.001"] = {
		"Vai pure. E se uno della Scarlet Crusade ti chiede chi sei, non fermarti a rispondere.",
		"Circola. Cerca di tornare in un pezzo solo, là fuori: mi dicono che rifare i punti sia una seccatura.",
	},
	["race.scourge.npcd_guard_danger.w09.001"] = {
		"Certi sacerdoti della Luce non chiedono da che parte stai prima di bruciarti. Sta' alla larga dai più fanatici.",
		"Là fuori, tanta gente vede un Reietto e pensa al Flagello. Lasciagli il tempo di ripensarci prima di mettere mano alle armi.",
	},
	["race.scourge.npcd_guard_directions.w09.001"] = {
		"Tu puoi camminare quanto vuoi senza stancarti, quindi prendi il giro lungo. È quello con meno domande.",
		"Strada principale, e più avanti chiedi di nuovo. Non badare a chi ti fissa: pochi hanno incontrato un Reietto che chiede la strada con educazione.",
		"La troverai. I morti hanno pazienza per girare in tondo, così dicono; noi altri ci rimettiamo solo i piedi.",
	},
	["race.scourge.npcd_guard_open.w09.001"] = {
		"Reietti, eh. Di' cosa ti serve, e non prendertela per la lancia: la tengo così con tutti.",
		"Voi avete orari strani e compagnie ancora più strane. Però fastidi non me ne avete mai dati. Che c'è?",
		"Calma. Il Flagello l'ho visto, e tu non ne fai parte: lo capisco da come stai lì ad aspettare che parli io.",
	},
	["race.scourge.npcd_innkeeper_bye.w09.001"] = {
		"Vai, vai. Dopo arieggio la stanza: niente di personale.",
		"Abbi cura di te. Qualunque cosa ti tenga insieme, tienila all'asciutto.",
		"Arrivederci. In un mese non ho avuto un ospite più silenzioso: da te neanche un russare.",
	},
	["race.scourge.npcd_innkeeper_news.w09.001"] = {
		"Per strada raccontano che la Scarlet Crusade si fa più audace a Tirisfal. Al posto tuo eviterei le loro strade: loro non fanno domande prima.",
		"Chi torna dalle Plaguelands dice che il Flagello non ha ceduto di un passo. Immagino non ti sorprenda.",
		"Si parla della Royal Apothecary Society che torna a comprare roba strana: ossa, radici, casse intere di tutte e due. Nessuno chiede a cosa servano.",
	},
	["race.scourge.npcd_innkeeper_open.w09.001"] = {
		"Entra. Il fuoco non ti servirà, immagino, ma siediti lì vicino lo stesso: gli altri si agitano meno.",
		"Ah, i Reietti. A me vanno bene: la tua gente non rimanda mai indietro lo stufato, e non chiede mai il bis.",
	},
	["race.scourge.npcd_innkeeper_open.w09.002"] = {
		"Non badare alle occhiate dall'angolo. Si abitueranno a te. Io ci ho messo appena una settimana.",
		"Entra pure. C'è un tavolo vicino alla finestra, dove circola l'aria. Non per te: lo preferiscono gli altri clienti.",
	},
	["race.scourge.npcd_innkeeper_rest.w09.001"] = {
		"Una stanza? Te la do, anche se ho sentito che la tua gente più che dormire passa il tempo seduta. La sedia accanto al letto è comoda.",
		"Il letto è tuo, anche solo per restarci immobile un po'. Nessuno busserà, ci penso io.",
	},
	["race.scourge.npcd_innkeeper_sit.w09.001"] = {
		"Siediti, allora. Non ti porto da bere solo per vedertelo fissare: dimmelo tu, se lo vuoi.",
		"Mettiti a tuo agio. Lo so che puoi restare lì per ore senza muoverti: gli altri lo trovano inquietante, io riposante.",
	},
	["race.scourge.npcd_innkeeper_thanks.w09.001"] = {
		"Prego. Non capita spesso un grazie con una voce che sembra ghiaia: resta in testa.",
		"Nessun disturbo. Hai più educazione di metà dei miei clienti vivi, e odori solo un po' peggio.",
	},
	["race.scourge.npcd_merchant_bye.w09.001"] = {
		"Arrivederci. Torna prima del prossimo rattoppo: ho del filo che tiene.",
		"Buoni affari. Niente storie, niente chiacchiere, niente dita sul pane. Voi Reietti siete i clienti che preferisco.",
		"Stammi bene. E se qualcuno sulla porta si scansa quando passi, una volta si è scansato anche davanti a me.",
	},
	["race.scourge.npcd_merchant_news.w09.001"] = {
		"I sali da imbalsamazione scarseggiano, dicono: qualcuno li compra a carrettate. Forse conviene farne scorta finché si trovano.",
		"I commerci lungo le vecchie strade di Lordaeron sono pochi. Da un lato la Scarlet Crusade, dall'altro il Flagello, e la tua gente cammina nel mezzo.",
	},
	["race.scourge.npcd_merchant_open.w09.001"] = {
		"I soldi sono soldi, e i tuoi non puzzano. Non troppo. Che cerchi?",
		"Vendere ai Reietti è semplice: non discutete sul pane, e sapete esattamente cosa siete venuti a prendere.",
	},
	["race.scourge.npcd_merchant_open.w09.002"] = {
		"Attenzione ai punti su quella mano quando prendi qualcosa: non vorrei che un pezzo di te restasse sul mio scaffale.",
		"Fa' con calma. La tua gente guarda la merce come uno speziale guarda un campione: lentamente, e senza battere ciglio.",
	},
	["race.scourge.npcd_merchant_thanks.w09.001"] = {
		"Grazie a te. Detto da chi il peggio l'ha già passato, un grazie pesa di più.",
		"Prego. Con quella voce roca, un grazie sembra un segreto. Lo custodirò.",
	},
	["race.scourge.npcd_merchant_wares.w09.001"] = {
		"Filo, aghi, bende spesse e qualche tonico che funziona anche se non ne senti il sapore. La tua gente compra tutto quanto.",
		"Bende robuste e unguenti che fermano il marcio. Li tengo per i Reietti: quegli unguenti non li compra nessun altro.",
	},
	["race.scourge.npcd_trainer_open.w09.001"] = {
		"Bene: non ti stanchi e non batti ciglio per un livido. Possiamo andare avanti più a lungo di quanto oserei con i vivi.",
		"Dicono che ora la volontà dei Reietti sia di nuovo loro. Bene: è la prima cosa che serve a un maestro.",
	},
]==])
