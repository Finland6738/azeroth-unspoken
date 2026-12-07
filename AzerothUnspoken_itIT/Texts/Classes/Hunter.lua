-- Base texts in Italian, ADR 0063: the lines of the hunter only (a rule that asks exactly this class). One source per
-- pack, context "class:hunter": built at login only for a character of this class, let go otherwise (LANG-2). The rules
-- are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("class:hunter", "itIT", "base_combat", [==[
	["battle.hunter.01"] = {
		"Ti ho seguito per tre colline. Non c'è più bosco in cui nasconderti.",
		"Leggo le tue tracce dall'alba. Queste sono le ultime che lasci.",
	},
	["victory.hunter.01"] = {
		"Una caccia pulita. Che la tua carne nutra chi viene dopo.",
		"Colpo netto, niente sofferenza. Così si caccia.",
	},
]==])

NS:RegisterContextTexts("class:hunter", "itIT", "base_spells", [==[
	["atk.phys.04"] = {
		"Respira. Mira. Lascia andare.",
		"Il vento cala. Ora.",
	},
]==])

NS:RegisterContextTexts("class:hunter", "itIT", "base_exploration", [==[
	["muse.hunter.01"] = {
		"La foresta ti insegna una cosa sola: chi ha fretta, muore.",
		"Le tracce non mentono. Chi le legge male, sì.",
	},
]==])

NS:RegisterContextTexts("class:hunter", "itIT", "base_social", [==[
	["jest.hunter.01"] = {
		"Il mio animale è più amato di me. E, onestamente, ha ragione la gente.",
		"Il mio animale mangia meglio di me. E dorme anche di più.",
	},
]==])

NS:RegisterContextTexts("class:hunter", "itIT", "base_classes", [==[
	["cls.hun.battle.01"] = {
		"Ti rispetto, bestia. Per questo non sbaglierò il colpo.",
		"Bell'animale. Ti prometto un colpo pulito, niente di più e niente di meno.",
	},
	["cls.hun.battle.02"] = {
		"Lui morde, io tiro. Abbiamo un accordo.",
		"Tu tienilo occupato. Io scelgo il punto.",
	},
	["cls.hun.victory.01"] = {
		"Ben fatto, bestia mia. Stasera la parte migliore è tua.",
		"Hai fatto tutto tu, lo so. Alla locanda lo racconteremo in un altro modo.",
	},
	["cls.hun.lowhp.01"] = {
		"Indietro, bestia mia! Tieni la posizione, io copro la fuga!",
		"Via, via! Ci ritroviamo all'abbeveratoio, come sempre!",
	},
	["cls.hun.muse.01"] = {
		"Le orme dicono la verità più dei re. Basta saperle leggere.",
		"Un ramo spezzato, un ciuffo di pelo su un rovo. Il bosco scrive in piccolo, ma non mente.",
		{ "Prima delle parole c'erano le impronte. Chi impara a leggerle ascolta la lingua più vecchia del mondo.", depth = "elevated" },
	},
	["cls.hun.zone.01"] = {
		"Selvaggina, acqua, riparo. E qualcosa di grosso che non vuole essere visto.",
		"Vento da ovest, odore di pelo bagnato. Qui qualcuno caccia meglio di me. Per ora.",
	},
	["cls.hunter.attack.001"] = {
		"Ecco. Proprio dove volevo.",
		"Preso. E ancora.",
		"Dritto e preciso. Un altro?",
	},
	["cls.hunter.attack.002"] = {
		"corregge la mira di un capello e tira.",
		"tira, e prepara già il colpo seguente prima che il primo sia arrivato.",
	},
	["cls.hunter.battle.001"] = {
		"Sei sotto tiro. Scappare renderebbe solo la storia più bella.",
		"Visto, puntato, fatto. Devi solo ancora cadere.",
		"Sei già a tiro. Solo che ancora non lo sai.",
	},
	["cls.hunter.battle.002"] = {
		"Spazio. Prima lo spazio, poi tutto il resto è facile.",
		"Tienilo lontano, tienilo lento, tienilo nel dubbio. Tutto il piano è questo.",
		"Troppo vicino è dove il mio tipo di scontro va storto. Un passo indietro, poi si comincia.",
	},
	["cls.hunter.battle.003"] = {
		"Vai, allora. Non vedevi l'ora.",
		"Forza, vai. Lasciamene un pezzo.",
		"Vai pure. Io sono subito dietro di te. Be', parecchio dietro.",
	},
	["cls.hunter.battle.004"] = {
		"arretra di tre passi veloci per prendere distanza, l'arma che già si alza.",
		"si accuccia a metà, un occhio socchiuso, perfettamente immobile.",
		"alza l'arma, espira, e tiene la mira come se il tempo avesse accettato di aspettare.",
	},
	["cls.hunter.battle.005"] = {
		"Ho seguito prede più furbe di te, e camminavano su quattro zampe.",
		"Due gambe, un'arma, niente fiuto. Sei la preda più facile che vedo da un pezzo.",
		"La gente crede sempre di essere più difficile da cacciare di un cervo. Non lo è mai.",
	},
	["cls.hunter.battle.006"] = {
		"C'era un punto perfetto per una trappola, poco fa. Naturalmente mi viene in mente adesso.",
		"La prossima volta prima le trappole e poi le presentazioni. Continuo a promettermelo.",
		"Un buon cacciatore prepara il terreno prima dello scontro. Sarò {g:un buon cacciatore|una buona cacciatrice} la prossima volta.",
	},
	["cls.hunter.battle.007"] = {
		"Quelli che scappano lasciateli a me. Niente corre più veloce di ciò che tiro.",
		"Voi pensate al corpo a corpo. Qualunque cosa provi a fuggire è mia.",
		"Io tengo la distanza. Se scappa, cade.",
	},
	["cls.hunter.buff.001"] = {
		"Un po' più {g:attento|attenta} di un attimo fa. Prima di una caccia vale più di una pancia piena.",
		"{g:Pronto|Pronta}, e più di prima. I piccoli vantaggi vincono le cacce lunghe.",
		"Qualcosa si tende dentro di me, come una corda tirata. Adesso si comincia.",
	},
	["cls.hunter.buff.002"] = {
		"Bene. Adesso vediamo cosa ci aspetta.",
		"Ci siamo. Qualunque cosa arrivi, la vedrò per {g:primo|prima}.",
		"Perfetto. Adesso si va a cercare.",
	},
	["cls.hunter.heal.001"] = {
		"Sa di palude. E ne ha anche l'odore. Però sto in piedi.",
		"Non è la cosa peggiore che abbia mandato giù in viaggio. Ci va vicino, però.",
		"Giù. Ricordami di comprare quella buona, la prossima volta.",
	},
	["cls.hunter.heal.002"] = {
		"Un animale ferito si rintana e guarisce. Io una tana non ce l'ho, quindi dovrà bastare questo.",
		"Rimettersi e ripartire. Una ferita che indugia fa un cacciatore lento, e i cacciatori lenti restano a pancia vuota.",
		"Il dolore allenta la presa. Adesso, sopra il battito del cuore, sento di nuovo il mondo.",
	},
	["cls.hunter.heal.003"] = {
		"flette una a una le dita della mano con cui mira, per assicurarsi che rispondano tutte.",
		"lascia andare un respiro e sistema l'appoggio dei piedi, di nuovo saldo.",
		"si massaggia una spalla dolorante, soppesa l'arma e annuisce.",
	},
	["cls.hunter.levelup.001"] = {
		"L'occhio un po' più fermo, la mano un po' più svelta. La natura se ne accorgerà prima di chiunque altro.",
		"Vista più acuta, mira più sicura. Chissà dove, qualcosa è appena diventato un po' più facile da prendere.",
	},
	["cls.hunter.lowhp.001"] = {
		"Mi serve spazio. Spazio, e un respiro pulito!",
		"Distanza, mi serve distanza! Chiedo solo un tiro pulito!",
		"Non così. Indietro, ritrova la distanza, chiudila come si deve.",
	},
	["cls.hunter.lowhp.002"] = {
		"Ecco cosa prova la preda. Me lo ricorderò, se ne avrò l'occasione.",
		"{g:Braccato|Braccata}, per una volta. Il cuore mi batte come quello di una lepre.",
		"Buffo. Tutti quegli inseguimenti, e solo adesso so cosa vuol dire correre dall'altra parte.",
	},
	["cls.hunter.lowhp.003"] = {
		"barcolla all'indietro, la mira che vacilla per la prima volta, la mascella serrata contro il dolore.",
		"cade su un ginocchio e continua a tirare, perché è l'unica cosa rimasta da fare.",
		"respira a strattoni brevi, l'arma sorretta più dalla volontà che dalla forza.",
	},
	["cls.hunter.muse.001"] = {
		"Impennaggio, polvere, corda, mirino: qualunque cosa usi per tirare, se ne ha cura prima che di me.",
		"Pulisco l'arma prima di mangiare. I cacciatori affamati sopravvivono; quelli distratti no.",
		"Un'arma da tiro è una promessa mantenuta a distanza. Tengo la mia oliata perché mantenga la parola.",
	},
	["cls.hunter.muse.002"] = {
		"Quando gli uccellini tacciono tutti insieme, è arrivato qualcosa di più grosso. Ho imparato a guardare in alto prima di imparare a mirare.",
		"Il silenzio della natura selvaggia non è mai vuoto. Vuol dire che qualcuno trattiene il fiato, e potrebbe essere ciò che mi osserva.",
		"La natura ti avverte, se ne conosci la voce: un silenzio improvviso, un frullo d'ali, un odore fuori posto.",
	},
	["cls.hunter.muse.003"] = {
		"Gli animali sono onesti. Affamati, spaventati o curiosi, e ti fanno vedere quale delle tre. Le persone sono più lente da leggere.",
		"Meglio un cinghiale messo all'angolo che un mercante sorridente. Almeno il cinghiale ti dice cosa vuole.",
		"Le bestie le capisco. Con le persone ci sto ancora lavorando.",
	},
	["cls.hunter.muse.004"] = {
		"Ogni aspetto che assumo è preso in prestito da qualche creatura. Lo porto per un po', e lo restituisco un po' più simile a lei.",
		"Richiamare la natura di una bestia è un prestito, non un furto. Cerco di essere {g:un buon debitore|una buona debitrice}.",
		"La natura di una creatura non si comanda. Si chiede di poterci stare dentro per un po', e si ringrazia.",
	},
	["cls.hunter.muse.005"] = {
		"Giorni su una pista e dimentico il suono della mia voce. Non è proprio solitudine. È silenzio con qualcuno dentro.",
		"Parlo meno ogni anno. La natura non ha bisogno delle mie opinioni, e ho smesso di offrirgliele.",
		"Sulla pista nessuno mi chiede di spiegarmi. È la cosa più simile al riposo che conosca.",
	},
	["cls.hunter.muse.006"] = {
		"si bagna un dito e lo solleva, leggendo l'aria prima di proseguire.",
		"si ferma a metà passo, la testa inclinata, in ascolto di qualcosa che sembra sentire solo {g:lui|lei}.",
		"scruta i dintorni con lente passate dello sguardo, come un altro rileggerebbe una lettera.",
	},
	["cls.hunter.muse.007"] = {
		"Pelle, tendini, carne, ossa. Se prendi una vita, le devi l'uso di tutto. Lo spreco è l'unica cosa che non perdono.",
		"Niente lasciato a marcire, se posso evitarlo. L'animale ha dato tutto ciò che aveva; il minimo che posso restituire è la cura.",
		"Un cacciatore che spreca la preda ha imparato solo metà del mestiere, e la metà più brutta.",
	},
	["cls.hunter.muse.008"] = {
		"Conto i colpi come un avaro conta le monete. Resta a secco una volta lontano da tutto e non lo dimentichi più.",
		"Le munizioni mi finiscono più in fretta dei soldi, e ce ne vuole.",
		"Prima regola del mestiere: compra altre munizioni. Seconda regola: vedi la prima.",
	},
	["cls.hunter.muse.009"] = {
		"Mi piace un po' di distanza tra me e i guai. A me dà il tempo di pensare, ai guai un po' meno.",
		"C'è chi combatte da vicino per vedere gli occhi. Io preferisco vedere tutto il campo.",
	},
	["cls.hunter.muse.010"] = {
		"Predatore e preda, e sono l'uno e l'altra, a seconda del momento. La natura non assegna posti fissi.",
		"Io caccio, e qualcosa, chissà dove, caccia me. In questo la natura è giusta, se in nient'altro.",
	},
	["cls.hunter.pet_call.001"] = {
		"{pet} torna al mio fianco e mi squadra, come se a sparire fossi {g:stato|stata} io e non il contrario.",
		"Ecco di nuovo {pet}, che mi guarda da capo a piedi in cerca dei guai che ho trovato senza il suo aiuto.",
	},
	["cls.hunter.pet_call.002"] = {
		"{pet} prende il suo posto senza storie. Certe intese non hanno bisogno di parole, solo di una direzione comune.",
		"Con {pet} alle calcagna, la strada smette di essere qualcosa che affronto da {g:solo|sola}.",
	},
	["cls.hunter.pet_dismiss.001"] = {
		"Vai, {pet}. Riposa dove non ti vedo; ti ritroverò quando servirà.",
		"{pet} se ne va senza voltarsi, e io scelgo di leggerci fiducia.",
	},
	["cls.hunter.pet_mood.001"] = {
		"{pet} ha l'aria soddisfatta quanto basta: né entusiasmo né broncio. Un po' come me, quasi sempre.",
		"{pet} ha trovato un umore pacato. Su questo ci capiamo.",
	},
	["cls.hunter.quest_complete.001"] = {
		"Fatto. Pazienza e occhio buono: non serve mai altro.",
		"Finito. Per lo più si trattava di aspettare il momento giusto, come sempre.",
		"Ecco. Niente di speciale, solo pazienza e un po' di mira.",
	},
	["cls.hunter.quest_complete.002"] = {
		"{g:Pagato|Pagata} e {g:congedato|congedata}. La pista aspetta, e non chiede mai cosa ho fatto.",
		"Ecco fatto. I piedi puntano già verso la campagna aperta.",
		"Finito. Torno dove nessuno ha bisogno che io faccia discorsi.",
	},
	["cls.hunter.quest_complete.003"] = {
		"annuisce una volta e sta già controllando le munizioni per ciò che verrà.",
		"fa un breve cenno, lo sguardo che scivola verso l'uscita, impaziente di rimettersi in cammino.",
		"sposta il peso da un piede all'altro, come un animale rimasto fermo troppo a lungo.",
	},
	["cls.hunter.quest_progress.001"] = {
		"Un segno fatto. La pista continua, e io con lei.",
		"Un passo più vicino. Ho seguito tracce più sottili di questa fino in fondo.",
	},
	["cls.hunter.rezother.001"] = {
		"Torna. Respira. Abbiamo ancora strade da fare, io e te.",
		"Piano, piano. Ci sono io. Respira, e apri gli occhi.",
		"Non ancora. Non ho finito di avere bisogno di te. Respira.",
	},
	["cls.hunter.threat.001"] = {
		"So far passare un colpo in un anello a cento passi. Il tuo occhio è più grande di un anello.",
		"Scappa pure, se vuoi. Ho raggiunto cose più veloci di te.",
		"Vattene ora. Mi dispiacerebbe sprecare le munizioni, ma lo farò.",
	},
	["cls.hunter.threat.002"] = {
		"Chi mi accompagna non ha ancora mangiato. Continua pure a parlare.",
		"Vedi la bestia al mio fianco? Aspetta solo che io dica una parola.",
	},
	["cls.hunter.victory.001"] = {
		"Così! È così che facciamo, noi due.",
		"Guarda che portamento. Te lo sei meritato.",
		"Niente male, bestia mia. Proprio niente male.",
	},
	["cls.hunter.victory.002"] = {
		"Di nuovo silenzio. Aspetto e ascolto lo stesso: il secondo è sempre quello che non hai visto.",
		"Fatto. Non abbasso ancora l'arma. La natura ha l'abitudine di mandare compagnia.",
		"Calma. Conta fino a dieci, orecchie aperte, poi credici che è finita.",
	},
	["cls.hunter.victory.003"] = {
		"abbassa l'arma e lascia uscire dal naso un respiro lungo e lento.",
		"lascia finalmente cadere la mira e scioglie la tensione dalle spalle.",
		"riporta giù l'arma con calma e resta un istante così, solo a respirare.",
	},
	["cls.hunter.victory.004"] = {
		"Troppi colpi per quello. Sto diventando {g:sciatto|sciatta}.",
		"Doveva finire al primo. Farò di meglio.",
		"Disordinato. Una caccia pulita richiede meno colpi di così.",
	},
	["cls.hunter.victory.005"] = {
		"Ha lottato per la sua vita come io lotto per la mia. Non lo dimentico, qualunque cosa finisca in pentola.",
		"Animale coraggioso. Mi ricorderò di come ha tenuto il terreno.",
		"Non è scappato. Lo rispetto più di quanto riesca a dire ad alta voce.",
	},
	["cls.hunter.victory.006"] = {
		"E dicevano che non avrei centrato nemmeno un fienile.",
		"Niente male per chi sta in fondo.",
		"Ce l'ho ancora. Mai avuto dubbi. Be', per un attimo.",
	},
	["cls.hunter.victory.007"] = {
		"Gli uccelli ricominciano, uno dopo l'altro. È così che so che è davvero finita.",
		"A poco a poco la natura ritrova la voce. È quella la vera fine di uno scontro.",
	},
	["cls.hunter.buff.w02.01"] = {
		"socchiude gli occhi verso l'orizzonte, come se il mondo si fosse fatto d'un tratto più nitido.",
		"prende un respiro lento dal naso e saggia l'aria come un segugio all'inizio della caccia.",
	},
	["cls.hunter.heal.w02.01"] = {
		"Meglio. Un cacciatore zoppo è solo un'esca che si è portata l'arma da casa.",
		"Basta così. Gambe rigide, occhi svegli: ho cacciato in condizioni peggiori.",
	},
	["cls.hunter.pet_call.w02.01"] = {
		"{pet} si dà una scrollata e mi si mette al fianco, già col naso su quello che mi è sfuggito.",
		"Ecco {pet}, orecchie dritte e naso al lavoro. La giornata ha appena guadagnato un paio di sensi più fini.",
	},
	["cls.hunter.attack.w06.001"] = {
		"Senti? Ce n'è ancora parecchio.",
		"Questo è perché mi hai fatto faticare.",
		"Un altro, e un altro ancora. Posso andare avanti finché serve.",
	},
	["cls.hunter.attack.w06.002"] = {
		"Ancora. Come prima. Niente fantasie.",
		"Bene. Adesso il prossimo, proprio così.",
		"Non ammirarlo. Prepara il prossimo.",
	},
	["cls.hunter.attack.w06.003"] = {
		"si muove senza un gesto sprecato, ogni colpo che nasce da quello prima.",
		"lavora con l'economia di chi caccia: non spende nulla che non serva.",
		"si sposta di mezzo passo di lato e colpisce ancora, mai proprio dove il nemico se lo aspetta.",
	},
	["cls.hunter.attack.w06.004"] = {
		"Ti ha punto? Era l'idea.",
		"Non muoverti. Quello portava il tuo nome.",
		"Oh, questo l'hai sentito. Bene. Era per te.",
	},
	["cls.hunter.attack.w06.005"] = {
		"Insieme, adesso! Colpiscilo con me!",
		"Adesso, mentre guarda te!",
		"Attaccalo mentre colpisco!",
	},
	["cls.hunter.attack.w06.006"] = {
		"Se continuo così, potrei perfino stupire {g:me stesso|me stessa}.",
		"Niente male. Proprio niente male. Concentrati lo stesso.",
		"Attenzione. Il momento in cui mi sento {g:soddisfatto|soddisfatta} è quello in cui sbaglio.",
	},
	["cls.hunter.attack.w06.007"] = {
		"Il terreno ora è mio. Ogni passo che fai, l'ho già misurato.",
		"Ti ho preso le misure. Ora è solo ripetizione.",
		"Adesso so come ti muovi. È la tua fine, piano piano.",
	},
	["cls.hunter.attack.w06.008"] = {
		"colpisce e cede terreno in un solo movimento fluido, senza mai lasciare che il nemico si assesti.",
		"colpisce, scivola indietro, colpisce ancora, paziente come l'acqua sulla pietra.",
	},
	["cls.hunter.attack.w06.009"] = {
		"Ah! Ecco quello che aspettavo.",
		"Questo sì che me lo ricorderò.",
	},
	["cls.hunter.battle.w06.001"] = {
		"Un momento. Prima che cominci, voglio che tu porti il mio marchio.",
		"Prima il marchio, così non ti perdo, per quanto tu possa contorcerti.",
		"Prima il marchio. Dopo, non c'è posto dove tu possa stare che io non trovi.",
	},
	["cls.hunter.battle.w06.002"] = {
		"Troppo vicino per tirare, troppo lontano per colpire bene. È in quel vuoto che i cacciatori si fanno male. Starne fuori.",
		"Attenzione allo spazio di mezzo. Né abbastanza vicino per colpire né abbastanza lontano per tirare: il terreno peggiore che ci sia.",
		"Tra la mia portata e il mio tiro c'è una striscia morta. Tutto lo scontro sta nel tenerci fuori il nemico.",
	},
	["cls.hunter.battle.w06.003"] = {
		"cerca le munizioni senza guardare, la mano che le trova per lunga abitudine.",
		"carica a tentoni, senza staccare gli occhi dal nemico.",
		"ha l'arma pronta prima ancora che il nemico abbia finito di voltarsi.",
	},
	["cls.hunter.battle.w06.004"] = {
		"Ho contato le munizioni prima di partire. Vediamo quante ne vali.",
		"Ogni colpo che spendo per te esce dalla mia borsa. Vedi di cadere in fretta.",
		"Le munizioni non le regalano, sai. Cadi presto e risparmiamo tutti e due.",
	},
	["cls.hunter.battle.w06.005"] = {
		"Avanti, allora. Ogni passo verso di me lo fai dentro il mio mirino.",
		"Carica pure. È tanta strada da fare, con me che tiro.",
		"Avvicinati. Ho già contato quanti colpi ti costerà la passeggiata.",
	},
	["cls.hunter.battle.w06.006"] = {
		"Guarda i piedi, non l'arma. Sono sempre i piedi a dirtelo per primi.",
		"Dove mette il peso, là andrà. Leggilo e tira un passo avanti.",
		"Ogni nemico lascia tracce, anche in uno scontro. Un piede che si sposta, una spalla che cala. Leggile.",
	},
	["cls.hunter.battle.w06.007"] = {
		"Vediamo quanto corri con le gambe azzoppate.",
		"Ti arriva una bella zoppia. Poi parliamo di distanze.",
		"Un colpo per rallentarti, poi i miei passi indietro. Un ballo semplice.",
	},
	["cls.hunter.battle.w06.008"] = {
		"si bagna un dito e lo alza, rapido come un battito di ciglia, prima di sollevare l'arma.",
		"piega la testa verso l'aria per mezzo battito, a capire da che parte si muove, poi prende la mira.",
	},
	["cls.hunter.battle.w06.009"] = {
		"Ho aspettato più di così per un solo tiro. La mia pazienza non la spaventi.",
		"Fai con calma. L'attesa è la metà della caccia che nessuno canta.",
		"Mettimi fretta quanto vuoi. La pazienza è l'unica arma che non mi finisce mai.",
	},
	["cls.hunter.battle.w06.010"] = {
		"Piano. Conosco la tua specie. So dove scatterai prima di te.",
		"Ho letto cento impronte come le tue. So come va a finire.",
		"Denti e artigli li capisco. Da me non avrai sorprese, e io non ne avrò da te.",
	},
	["cls.hunter.battle.w06.011"] = {
		"Tu hai un rancore. Io ho la gittata. Vediamo cosa arriva prima.",
		"Tu hai portato la rabbia, io la distanza. Una delle due tiene in vita meglio.",
	},
	["cls.hunter.battle.w06.012"] = {
		"Non sussulti quando parte il colpo. Bene. Nemmeno io.",
		"Niente fiato da trattenere, niente cuore da mirare. Mirerò ai pezzi.",
		"Non sussulti, non ti stanchi e non ti fermi. Va bene. Neanch'io.",
	},
	["cls.hunter.battle.w06.013"] = {
		"Niente odore, niente impronte, niente battito. Cacciare te è come cacciare una folata d'aria.",
		"Di te non resta traccia da nessuna parte. Poco importa: sei proprio lì.",
	},
	["cls.hunter.battle.w06.014"] = {
		"Ho seguito tracce di cose immonde, prima d'ora. Nessuna puzzava come la tua.",
		"Da qualunque abisso tu venga, adesso sei a tiro.",
	},
	["cls.hunter.battle.w06.015"] = {
		"Tiro su quello che tiene la prima linea, non su quello che sembra interessante. Disciplina.",
		"Lascia che la prima linea prenda i primi colpi. Il mio lavoro comincia un attimo dopo il loro.",
		"Aspetta che chi sta davanti l'abbia in pugno. Poi i colpi.",
	},
	["cls.hunter.battle.w06.016"] = {
		"Eccoli. Quello che si stacca lo abbatto prima che arrivi alle retrovie.",
		"Comunque sia cominciata, io sto già tirando. State al passo.",
	},
	["cls.hunter.battle.w06.017"] = {
		"prende la mira lungo l'arma, e il resto del mondo sembra farsi da parte.",
		"si fa immobile tutto quanto, come se l'intero corpo fosse diventato parte della mira.",
		"lascia uscire metà del respiro e trattiene il resto, mentre la mira si posa come polvere.",
	},
	["cls.hunter.battle.w06.018"] = {
		"Regola numero uno: mai combattere con l'aspetto del ghepardo addosso. Un colpo e barcollo come un ubriaco.",
		"Ho ancora addosso il ghepardo? Ce l'ho sempre ancora addosso. Cambialo, subito.",
	},
	["cls.hunter.battle.w06.019"] = {
		"Prima ti rallento. Poi me la prendo comoda.",
		"Un colpo che ti appesantisce le gambe, e il resto è pazienza.",
	},
	["cls.hunter.battle.w06.020"] = {
		"Questo brucia quando entra e continua a bruciare. Se scappi, scappa con te.",
		"Un po' di veleno per cominciare. Lavora mentre lavoro io.",
		"Non serve che ti colpisca due volte. Il pungiglione te lo ricorderà al posto mio.",
	},
	["cls.hunter.battle.w06.021"] = {
		"Tu sei di un'altra stazza. Allora ti dedicherò più tempo. Tutto qui.",
		"Pezzo grosso. Va bene. Ora ogni colpo vale doppio, quindi nessuno va a vuoto.",
	},
	["cls.hunter.battle.w06.022"] = {
		"Questo mi sta sopra di parecchio. Distanza, movimento, e niente ingordigia.",
		"Più forte di me, e lo sa. Allora sarò {g:più furbo|più furba}, e questo non lo saprà.",
	},
	["cls.hunter.battle.w06.023"] = {
		"Tienilo fermo lì. Al resto ci penso io da qui.",
		"Mettiti davanti e restaci. Ti tirerò accanto all'orecchio.",
		"Fa' che guardi te. Io lo sto già guardando.",
	},
	["cls.hunter.battle.w06.024"] = {
		"Denti davanti, colpi da dietro. Chi ha pensato questo scontro conosceva il mestiere. Io.",
		"Uno di noi ringhia, l'altro mira. Indovina chi dovresti tenere d'occhio.",
	},
	["cls.hunter.battle.w06.025"] = {
		"fa un breve fischio, e il compagno è già in movimento prima che la nota finisca.",
		"manda avanti la bestia con una parola sommessa e si sposta dall'altra parte, allargando la distanza.",
	},
	["cls.hunter.battle.w06.026"] = {
		"Trovarlo, inchiodarlo nel mirino, finirlo. Come ogni caccia.",
		"Ogni caccia ha tre passi. I primi due li ho fatti.",
		"Ti ho trovato. Ti ho nel mirino. Ora si chiude.",
	},
	["cls.hunter.battle.w06.027"] = {
		"prima di tutto si guarda alle spalle, misurando quanto terreno c'è per arretrare.",
		"controlla l'appoggio dietro di sé con un rapido sguardo oltre la spalla, poi si volta verso il nemico.",
		"per prima cosa valuta lo spazio libero alle sue spalle, come farebbe chiunque sappia cacciare.",
	},
	["cls.hunter.battle.w06.028"] = {
		"Cacciatore e preda. Il patto più vecchio del mondo selvaggio, e so da che parte ho firmato.",
		"Prima dei villaggi e delle mura c'era questo: chi insegue e chi scappa. So qual è la mia parte.",
	},
	["cls.hunter.battle.w06.029"] = {
		"Il primo tiro decide tutto lo scontro. Concediti un battito in più.",
		"Mai avere fretta all'inizio. Tutto quello che segue si appoggia al primo tiro.",
		"Un battito in più sulla mira. Il primo colpo è quello con cui dovrò convivere.",
	},
	["cls.hunter.battle.w06.030"] = {
		"Non muoverti. È meglio per tutti e due.",
		"Resta immobile e si fa presto. Mettiti a ballare e no.",
		"Stai immobile, e sarà una cosa pulita. Hai la mia parola.",
	},
	["cls.hunter.battle.w06.031"] = {
		"Tarpa, passo, passo, tiro. Tarpa, passo, passo, tiro. Non perdere il conto.",
		"Se mi raggiunge: gli azzoppo le gambe, tre passi indietro, e si ricomincia. È il ritmo che mi salva.",
	},
	["cls.hunter.battle.w06.032"] = {
		"Borsa piena, mani ferme, visuale libera. Hai scelto {g:il cacciatore sbagliato|la cacciatrice sbagliata}.",
		"Munizioni fresche, e anch'io. Hai scelto male il momento.",
		"Borsa piena, mira giusta. Qualcuno sta passando un brutto momento, e non sono io.",
	},
	["cls.hunter.battle.w06.033"] = {
		"Combattimi o scappa. In tutti e due i casi, la visuale migliore ce l'ho io.",
		"Gira i tacchi o carica. Sono {g:pronto|pronta} a entrambe le cose, e una mi piacerà di più.",
		"Che tu resti o scappi, per la mia mira è uguale.",
	},
	["cls.hunter.battle.w06.034"] = {
		"Tutte quelle ore a piantare colpi nella paglia. Vediamo a cosa servivano.",
		"I bersagli di paglia non rispondevano al tiro. Vediamo se le lezioni reggono lo stesso.",
		"L'allenamento è finito. Questo si muove, e risponde.",
	},
	["cls.hunter.battle.w06.035"] = {
		"Eccola, quella stretta nel petto. La caccia è cominciata, e lo sa ogni parte di me.",
		"Tutto si fa nitido ai bordi. I suoni, gli odori, la distanza. Mi piace questo momento, forse un po' troppo.",
	},
	["cls.hunter.battle.w06.036"] = {
		"Da lontano ti prendi i miei colpi. Da vicino rimpiangerai la distanza.",
		"Lontano, tiro. Vicino, colpisco. Per te non esiste una distanza sicura.",
		"Ogni distanza è mia. Vedrai.",
	},
	["cls.hunter.battle.w06.037"] = {
		"lascia partire il primo colpo senza alcuna fretta, come se la decisione fosse stata presa da tempo.",
		"apre lo scontro con un solo colpo tranquillo, poi sposta il peso sul piede dietro.",
	},
	["cls.hunter.battle.w06.038"] = {
		"Ah, un bersaglio che si muove. Cominciavo ad annoiarmi.",
		"Finalmente qualcosa per cui valga la pena prendere la mira.",
		"Bene. Cominciavo a dimenticare a cosa serve l'arma.",
	},
	["cls.hunter.battle.w06.039"] = {
		"Espira sulla mira, inspira sul passo. Tieni quel ritmo e il resto viene da sé.",
		"Le mani lente sono abbastanza veloci. Quelle svelte sbagliano.",
		"Non inseguire il tiro. Lascia che venga lui alla mira.",
	},
	["cls.hunter.battle.w06.040"] = {
		"Non ho bisogno di toccarti per finirti. È questo il bello.",
		"Non arriverai mai abbastanza vicino da colpirmi. È proprio questo il punto.",
		"A un braccio di distanza? Preferisco quaranta passi.",
	},
	["cls.hunter.battle.w06.041"] = {
		"porta l'arma in posizione e lascia che tutto il resto del mondo sparisca.",
		"stringe la presa una volta, poi la allenta quanto basta a tenerla salda.",
	},
	["cls.hunter.battle.w06.042"] = {
		"Ogni pista finisce da qualche parte. La tua finisce qui.",
		"Da qualunque sentiero tu venga, si ferma ai miei piedi.",
		"Questo è l'ultimo tratto della tua pista. Lo farò breve.",
	},
	["cls.hunter.battle.w06.043"] = {
		"Se il primo va a vuoto, nessuno deve saperlo. Credo.",
		"Fa' che il primo colpo vada a segno. Odierei avere pubblico per il secondo tentativo.",
	},
	["cls.hunter.battle.w06.044"] = {
		"Ho letto il terreno, l'aria e te. Adesso devo solo lasciar andare.",
		"Terreno, aria, distanza, nemico. Tutto letto. Resta solo da tirare.",
	},
	["cls.hunter.buff.w06.001"] = {
		"Prendo un po' di selvatico prima che serva. Meglio essere pronti che sbrigarsi a prepararsi.",
		"Un respiro per entrarci. Il corpo riconosce la forma prima che la testa le dia un nome.",
		"Spalle sciolte, peso in avanti. Adesso sono una cosa che sta bene in mezzo alle bestie.",
	},
	["cls.hunter.buff.w06.002"] = {
		"Così. Adesso sono {g:vestito|vestita} come si deve per il selvatico.",
		"Bene, io sono a posto. Il resto della giornata può cominciare.",
	},
	["cls.hunter.buff.w06.003"] = {
		"muove le spalle una volta sola e si fa immobile, come un animale prima di decidere da che parte scappare.",
		"sposta il peso sulle punte dei piedi e lascia che la calma scenda giù, fino ai talloni.",
	},
	["cls.hunter.buff.w06.004"] = {
		"Gli aspetti sono un prestito. Ogni cacciatore lo impara presto: indossi il modo di muoversi di una bestia, non lo possiedi mai.",
		"Un passo preso in prestito, uno sguardo preso in prestito. Li restituisco ogni volta, e ogni volta mi vengono riprestati.",
	},
	["cls.hunter.buff.w06.005"] = {
		"Mi sento un po' più bestia di un minuto fa. Lo scopo è proprio questo.",
		"Meno persona, più creatura. Solo per un po'.",
	},
	["cls.hunter.buff.w06.006"] = {
		"Strada lunga, piedi leggeri. Mangiamoci un po' di distanza.",
		"Bene. Adesso è la strada che deve starmi dietro.",
		"Al primo colpo finirei a inciampare per tutto il sentiero, quindi niente colpi.",
	},
	["cls.hunter.buff.w06.007"] = {
		"Gambe svelte e guardia a zero. Un ottimo modo per viaggiare, e un pessimo modo per farsi trovare.",
		"Velocità pagata con la guardia. Un prezzo giusto, finché lungo il sentiero non aspetta nessuno.",
	},
	["cls.hunter.buff.w06.008"] = {
		"Lo sguardo del falco: tutto quel che è lontano si fa d'un tratto abbastanza vicino da contare.",
		"L'occhio si fa sottile come una punta. Più avanti, qualcosa non si è ancora accorto di me. Bene.",
	},
	["cls.hunter.buff.w06.009"] = {
		"Occhi di falco. Troviamo qualcosa che valga la pena guardare.",
		"Vista acuta, mano ferma. Adesso fammi vedere un bersaglio.",
	},
	["cls.hunter.buff.w06.010"] = {
		"Piedi agili. Che colpiscano pure l'aria quanto vogliono.",
		"Abbassarsi, scartare, sorridere. Tutta la filosofia della scimmia, e non è malvagia.",
	},
	["cls.hunter.buff.w06.011"] = {
		"Il passo del branco, per chiunque cammini con me. Anche se oggi, magari, ci sono solo io.",
		"Piedi svelti per chi mi sta vicino. Una strada lunga si accorcia, quando nessuno resta indietro.",
	},
	["cls.hunter.buff.w06.012"] = {
		"alza il mento e inspira, e per un istante dagli occhi si affaccia qualcosa di più selvatico.",
		"tace, e cambia tutto il modo di stare in piedi: più basso, più pronto, meno da viandante e più da cacciatore.",
	},
	["cls.hunter.buff.w06.013"] = {
		"Imparato piano, richiamato in un istante. È questo che compra l'esercizio.",
		"La prima volta sembrava un cappotto della taglia sbagliata. Adesso quasi non mi accorgo di indossarlo.",
	},
	["cls.hunter.buff.w06.014"] = {
		"Bene. Qualunque cosa venga dopo, ci sono già dentro.",
		"Può andare. Avanti, strada, fammi vedere cos'hai.",
	},
	["cls.hunter.buff.w06.015"] = {
		"Uno studioso la chiamerebbe sintonia. Io lo chiamo ricordarmi che sono un animale anch'io.",
		"Niente da leggere, niente da recitare. Solo un modo di stare al mondo che il selvatico ha insegnato per primo.",
	},
	["cls.hunter.buff.w06.016"] = {
		"controlla le munizioni, poi le cinghie dello zaino, e annuisce a nessuno in particolare.",
		"sistema l'arma sulla schiena finché non sta proprio come deve.",
	},
	["cls.hunter.buff.w06.017"] = {
		"Silenzio prima del lavoro. Se potessi tenere una sola parte della caccia, terrei questa.",
		"Ancora nessuna fretta. Solo il corpo che si accorda, corda dopo corda.",
	},
	["cls.hunter.buff.w06.018"] = {
		"Che bello. Come stirarsi dopo una lunga dormita, ma con più mordente.",
		"Ah, così va meglio. Tutti i sensi sull'attenti.",
		"Eccolo. Il mondo si fa un po' più rumoroso e un po' più nitido.",
	},
	["cls.hunter.buff.w06.019"] = {
		"parte d'un tratto con un'andatura lunga e sciolta, più veloce di quanto camminare dovrebbe permettere.",
		"prende un passo facile e impaziente, e il terreno comincia a scorrere più in fretta.",
	},
	["cls.hunter.farewell.w06.001"] = {
		"Io vado. Tieni d'occhio il limitare del bosco, e stai sottovento ai guai.",
		"Addio. Se per strada non senti proprio niente alle tue spalle, potrei essere io.",
		"È ora che vada. Cammina piano, e la natura forse ti lascerà passare.",
	},
	["cls.hunter.greet.w06.001"] = {
		"Salve. Ti ho sentito avvicinare, e più piano della maggior parte della gente.",
		"Salute. Non badare se controllo da dove tira l'aria: è un'abitudine.",
	},
	["cls.hunter.greet.w06.002"] = {
		"Salve. Se lo sguardo mi scappa altrove, non prenderla male. Non sta mai fermo.",
		"Ti saluto. Scusa se non mi avvicino troppo: ho l'abitudine di tenere un po' di distanza.",
	},
	["cls.hunter.heal.w06.001"] = {
		"avvolge stretta la benda attorno alla ferita, stringe il nodo coi denti e mette alla prova il braccio.",
		"fascia il taglio con una mano sola, con la rapidità di chi è abituato a pulire la selvaggina.",
	},
	["cls.hunter.heal.w06.002"] = {
		"Pulire, fasciare, dimenticare. Un cacciatore non può permettersi una ferita che chiede attenzione tutto il giorno.",
		"Un animale ferito morde la mano che lo fascia. A me va meglio: devo sopportare soltanto me.",
	},
	["cls.hunter.heal.w06.003"] = {
		"Su, non muoverti. Ancora un giro. Fatto.",
		"Non è bello da vedere. Terrà finché non trovo qualcosa di meglio del lino.",
		"Primo soccorso, lo chiamano. Ultima spiaggia, direi io.",
	},
	["cls.hunter.heal.w06.004"] = {
		"Con una benda in mano è l'unico momento in cui il selvatico mi lascia essere {g:lento|lenta}.",
		"Mentre fascio la ferita sento di nuovo tutto: i piccoli rumori attorno, il cuore che rallenta.",
	},
	["cls.hunter.heal.w06.005"] = {
		"Alla salute. Alle gambe che funzionano.",
		"Salute a me. E adesso, di nuovo al lavoro.",
		"Un sorso e il dolore fa un passo indietro. Bene.",
	},
	["cls.hunter.heal.w06.006"] = {
		"Un alchimista ci ha guadagnato e io mi sono {g:ripreso|ripresa} la pelle. Scambio onesto.",
		"Rossa, dolce, e sparita in un sorso. Le cose migliori della strada di solito sono così.",
	},
	["cls.hunter.heal.w06.007"] = {
		"Una pietra di stregone, spezzata nel pugno. Non chiedo come sia stata fatta. Funziona, e il discorso finisce lì.",
		"Verdastra, appena tiepida, vagamente sbagliata. Però mi rimette in piedi.",
		"Il mestiere oscuro di qualcun altro, e la mia pelle ricucita. Col selvatico ho fatto patti più strani.",
	},
	["cls.hunter.heal.w06.008"] = {
		"Non avrei mai detto che avrei ringraziato uno stregone. Non ad alta voce, almeno.",
		"Puzza di zolfo. Funziona a meraviglia.",
	},
	["cls.hunter.heal.w06.009"] = {
		"si prende un momento per rimettersi, con lo sguardo che non lascia mai del tutto la strada davanti.",
		"si siede sui talloni mentre il dolore si allenta, già in cerca della prossima traccia.",
	},
	["cls.hunter.heal.w06.010"] = {
		"Le ferite rallentano prima i piedi, poi l'occhio. Questa non la lascio arrivare all'occhio.",
		"Si rattoppa il cacciatore, e la caccia continua. A questo serve rimettersi in sesto.",
		"Il segreto è curarsi prima che il dolore diventi un'abitudine.",
	},
	["cls.hunter.heal.w06.011"] = {
		"La bestia al mio fianco annusa la ferita, poi annusa me, e sembra decidere che sopravvivrò.",
		"Mentre mi rimetto in sesto, la bestia monta la guardia. Qualcuno deve pur farlo.",
	},
	["cls.hunter.levelup.w06.001"] = {
		"Prima di un tiro il respiro si calma più in fretta, adesso. Non è poco: dalla distanza, è tutto.",
		"La mira regge un battito più di prima. Un battito è tanto tempo, là fuori.",
	},
	["cls.hunter.levelup.w06.002"] = {
		"Un po' meglio di prima. La preda non lo sa ancora.",
		"Un po' più in gamba di un'ora fa. Spargete la voce. Anzi, no.",
	},
	["cls.hunter.levelup.w06.003"] = {
		"prende un respiro lento e punta l'arma verso un punto lontano, tenendo la mira un po' più a lungo di prima, solo per sentirlo.",
		"socchiude gli occhi verso qualcosa di lontano, come se la distanza si fosse accorciata di qualche passo.",
	},
	["cls.hunter.lowhp.w06.001"] = {
		"Se resta così vicino, non posso tirare. Colpisci, arretra, colpisci. Qualunque cosa pur di avere spazio.",
		"Troppo vicino non è un posto per me. Fatti spazio, o fattene una ragione.",
		"Il posto peggiore per chi caccia: a portata di mano, fuori portata di tiro.",
	},
	["cls.hunter.lowhp.w06.002"] = {
		"È ora di fingermi {g:morto|morta}. Ho fatto pratica con la faccia.",
		"Se cado, non crederci. Almeno non subito.",
		"Giù, in modo molto convincente. Speriamo che sia solo recitazione.",
	},
	["cls.hunter.lowhp.w06.003"] = {
		"Cadi, abbandonati, smetti di respirare. Lascia che perda interesse. È un trucco vecchio perché funziona.",
		"Resta immobile e lascia che creda di aver vinto. Poi alzati e dagli torto.",
		"Cadi, e per un momento non essere niente. Il nemico se ne va; chi caccia si rialza.",
	},
	["cls.hunter.lowhp.w06.004"] = {
		"indietreggia con il sangue sulla manica, continuando a tirare, ogni passo indietro pagato con un colpo.",
		"cede terreno un passo alla volta, {g:ferito|ferita} ma scegliendo ancora dove posare ogni piede.",
		"ripiega a passi corti e testardi, sanguinando, senza mai lasciar scendere l'arma sotto il petto del nemico.",
	},
	["cls.hunter.lowhp.w06.005"] = {
		"Toglimelo di dosso! Adesso, adesso!",
		"Addosso, addosso! Tiralo via da me!",
		"Aiutami! Affonda i denti, presto!",
	},
	["cls.hunter.lowhp.w06.006"] = {
		"Se cado, continuerà a combattere senza di me. Resisti. Resisti, almeno per questo.",
		"Le stiamo prendendo, io e il mio compagno. A uno dei due deve venire un'idea, e non toccherà a quello con i denti.",
	},
	["cls.hunter.lowhp.w06.007"] = {
		"L'aspetto della scimmia, presto. Che colpisca l'aria per un po'.",
		"Abbassati, scarta, schiva. La scimmia questo gioco lo conosce meglio di me.",
		"È il momento di essere sfuggenti. Qualunque cosa colpisca, che sia dove stavo prima.",
	},
	["cls.hunter.lowhp.w06.008"] = {
		"La mira se ne va. Quello che resta nella borsa deve valere.",
		"Le mani tremano, adesso. Meno colpi, allora, ma migliori.",
		"Bordi sfocati dappertutto. Scegli la sagoma più grande e fidati.",
	},
	["cls.hunter.lowhp.w06.009"] = {
		"Mi hai {g:ferito|ferita}. Ora non ho più niente da risparmiare.",
		"Va bene. Hai fatto sangue. Ora guarda cosa fa {g:un cacciatore messo|una cacciatrice messa} all'angolo.",
		"{g:Ferito|Ferita} e con le spalle al muro. Non hai idea di cosa hai svegliato.",
	},
	["cls.hunter.lowhp.w06.010"] = {
		"stringe i denti finché la mira non smette di tremare, e tira lo stesso.",
		"sbatte forte le palpebre per schiarirsi la vista, tira un lungo respiro e mette il colpo seguente esattamente dove deve andare.",
		"ondeggia, ritrova l'equilibrio e allinea il tiro con la calma di chi non sentisse alcun dolore.",
	},
	["cls.hunter.lowhp.w06.011"] = {
		"Scappare non funziona. Il ghepardo cede appena mi colpiscono. Combatti fino in fondo.",
		"Questo non si semina. Basta un colpo e la velocità del ghepardo svanisce. Fermati e tira.",
	},
	["cls.hunter.lowhp.w06.012"] = {
		"Non ancora. Ho ancora munizioni, quindi ho ancora voce in capitolo.",
		"Finché c'è un colpo nella borsa, non è finita.",
		"{g:Ferito|Ferita}, sì. Senza munizioni? Non ancora. Problema tuo, allora.",
	},
	["cls.hunter.lowhp.w06.013"] = {
		"Sono {g:ferito|ferita} gravemente! Qualcuno me lo tolga di dosso, così vicino non posso tirare!",
		"Aiuto! Ce l'ho addosso e non sono in condizioni per il corpo a corpo!",
	},
	["cls.hunter.lowhp.w06.014"] = {
		"si abbassa e scarta di lato, cercando di mettere qualcosa, qualunque cosa, fra sé e il nemico.",
		"barcolla indietro fuori portata, sanguinante e col fiato corto, gli occhi in cerca di terreno libero.",
		"si toglie di mezzo inciampando, una mano premuta sulla ferita, misurando già la distanza per un tiro decente.",
	},
	["cls.hunter.lowhp.w06.015"] = {
		"Bene. Direi che di botte ne ho prese abbastanza.",
		"La mia parte di colpi l'ho avuta. Eccoti il resto delle mie munizioni.",
		"Basta. Sono {g:venuto|venuta} qui a cacciare, non a fare da trofeo.",
	},
	["cls.hunter.muse.w06.001"] = {
		"Il momento lo sceglie la preda. Io scelgo soltanto di esserci ancora quando arriva.",
		"Il mestiere è quasi tutto attesa. Il tiro è il pezzetto finale, quello su cui la gente racconta storie.",
		"Tirare lo sa fare chiunque. È restare lì per tutta l'ora che lo precede a dare valore al colpo.",
	},
	["cls.hunter.muse.w06.002"] = {
		"Il colpo è deciso molto prima che parta. L'ultimo gesto è solo lasciar andare ciò che so già.",
		"Quando il dito si muove, nella mia testa il tiro è già concluso. Il resto è il mondo che si mette in pari.",
		"La mira è una domanda, e la mano risponde. Quando la risposta è giusta, la sento prima di vederla.",
	},
	["cls.hunter.muse.w06.003"] = {
		"Anche sotto un tetto mi sorprendo a controllare da che parte si muove l'aria. L'abitudine è sopravvissuta di molto al bisogno.",
		"In taverna, in fila alla banca, ovunque: una parte di me sta ancora calcolando chi è sottovento a chi.",
		"Potrei essere {g:seduto|seduta} a un banchetto e saprei comunque da dove arriva lo spiffero. Al resto della tavola non importa niente.",
	},
	["cls.hunter.muse.w06.004"] = {
		"Dormo come dorme la natura: abbastanza a fondo da riposare, mai tanto da non sentire un rametto che si spezza.",
		"Quando il resto di me dorme, un orecchio resta sveglio. Non ricordo di averglielo insegnato.",
	},
	["cls.hunter.muse.w06.005"] = {
		"Le dita con cui tiro sono diventate dure come il corno. Una stoffa fine non la sento più, e non mi manca.",
		"Calli dove l'arma si appoggia, calli dove rincula o tira. Le mie mani tengono il conto di ogni ora di esercizio.",
		"Le mani morbide non colpiscono niente. Le mie hanno smesso di esserlo parecchio tempo fa, e da allora servono di più.",
	},
	["cls.hunter.muse.w06.006"] = {
		"Cacciare è soprattutto restare immobili mentre ogni parte di te implora di muoversi. Il corpo non è mai davvero d'accordo: si arrende e basta.",
		"Immobile. Ancora un po'. Il difficile non è mai stato mirare, ma aspettare con un prurito sul naso.",
		"Anche l'immobilità è un muscolo. Alla fine di un buon inseguimento il mio fa male, ed è così che so che ha funzionato.",
	},
	["cls.hunter.muse.w06.007"] = {
		"Un colpo andato a segno mi dice che avevo ragione o che ho avuto fortuna, e mai quale delle due. Un colpo mancato mi dice esattamente dove ho sbagliato.",
		"Dai tiri che vanno a segno non imparo niente. Quelli che finiscono larghi sono i veri maestri, e non sono mai gentili.",
	},
	["cls.hunter.muse.w06.008"] = {
		"Leggo la mia pista spesso quanto quella degli altri. Chiunque mi segua la sta leggendo anche lui.",
		"Ogni passo che faccio scrive qualcosa sul terreno. Cerco di scrivere il meno possibile, e niente che valga la pena leggere.",
		"Il terreno tiene un diario di chiunque lo attraversi. Preferisco che la mia pagina resti quasi bianca.",
	},
	["cls.hunter.muse.w06.009"] = {
		"La carne che ho abbattuto io sa di tutta la giornata che è costata: l'inseguimento, il freddo, l'attesa. Quella comprata non sa di niente.",
		"Un pezzo semplice che ho seguito, preso e portato da me vale più di qualunque piatto di cucina. La differenza sono le ore che ci stanno dentro.",
	},
	["cls.hunter.muse.w06.010"] = {
		"Mai stare sopravvento a ciò che cacci. Il tuo odore ti cammina davanti e ti annuncia.",
		"Prima di fermarti da qualche parte, guarda da dove arriva l'aria. Ogni naso nel raggio di un miglio può leggerti.",
		"La prima cosa, in qualunque caccia: capire dove va il vento. Poi andare da un'altra parte.",
	},
	["cls.hunter.muse.w06.011"] = {
		"Della gente guardo i piedi prima della faccia. Le facce mentono. I piedi puntano dove si vuole andare.",
		"Prima i piedi, poi le mani, poi la faccia. Quasi tutti si leggono a vicenda nell'ordine sbagliato.",
		"Un sorriso mi dice cosa qualcuno vuole che io pensi. Il suo peso, e su quale piede lo tiene, mi dice cosa farà.",
	},
	["cls.hunter.muse.w06.012"] = {
		"Non riesco a guardare niente senza trovarne il punto debole: uno steccato, una porta, il modo in cui uno sta in piedi. È un'abitudine difficile da mettere giù.",
		"Di ogni creatura vedo prima il varco. Anche di quelle amiche. Certi giorni, soprattutto di quelle.",
	},
	["cls.hunter.muse.w06.013"] = {
		"Dammi un tetto e quattro mura per più di un giorno e comincio a camminare avanti e indietro come qualcosa in gabbia.",
		"Le città vanno bene per una sosta. Il secondo giorno sto già contando le porte e guardando la strada che porta fuori.",
		"I muri sono utili. Tengono fuori il tempo brutto e il mondo, ed è proprio la seconda cosa che non mi va giù.",
	},
	["cls.hunter.muse.w06.014"] = {
		"Due cacciatori possono dividere un giorno intero e dieci parole, e tutti e due lo chiameranno buona compagnia.",
		"Fra quelli del mio mestiere il silenzio non è maleducazione. È la forma più alta di buone maniere.",
		"I cacciatori si salutano con un cenno da una parte all'altra di una radura, e in quel cenno c'è un'intera conversazione.",
	},
	["cls.hunter.muse.w06.015"] = {
		"La fame fa tirare troppo presto. Prima mangia, poi caccia: il consiglio più vecchio del mestiere, e il più ignorato.",
		"Uno stomaco vuoto non ha pazienza, e la pazienza è tutto il lavoro. Così mangio, anche quando preferirei rimettermi in moto.",
		"Ho visto uno stomaco che brontolava mandare all'aria un appostamento perfetto. Il mio resta pieno, qualunque altra cosa venga a mancare.",
	},
	["cls.hunter.muse.w06.016"] = {
		"Da lontano è solo un bersaglio, una sagoma da trapassare con un colpo. È avvicinarsi dopo che la fa tornare una vita.",
		"La distanza rende tutto facile. Poi la percorro, e facile non è più.",
		"Dalla distanza non c'è un volto, solo il bersaglio. Il volto mi aspetta in fondo al cammino, ogni volta.",
	},
	["cls.hunter.muse.w06.017"] = {
		"C'è selvaggina che non ho mai preso. Ci penso con più affetto che a tutto quello che ho abbattuto.",
		"Certe piste mi si sono raffreddate fra le mani e non si sono più scaldate. Mi piace pensare che chi le ha lasciate sia ancora là fuori, sempre più vecchio e più furbo.",
		"Quelle che mi sono sfuggite sono le uniche di cui parlo. Una parte di me è contenta che sia andata così.",
	},
	["cls.hunter.muse.w06.018"] = {
		"Prima di mirare, bado ai piedi. Un tiro è saldo solo quanto il terreno sotto il tallone.",
		"Rovina più tiri un appoggio sbagliato che una vista scarsa. Prima sistemo i piedi, e la mira viene dietro.",
	},
	["cls.hunter.muse.w06.019"] = {
		"Una buona trappola è pazienza che mi lascio alle spalle, e che aspetta al posto mio mentre sono altrove.",
		"Le trappole mi piacciono. Sono l'unica parte di me che può stare in due posti nello stesso momento.",
		"La piazzi, la nascondi, te ne vai. La trappola è l'unica compagna di caccia che non si annoia mai.",
	},
	["cls.hunter.muse.w06.020"] = {
		"Stare a terra e lasciare che mi credano {g:morto|morta}. La natura insegna questo trucco da sempre; al mio orgoglio ci è voluto un po' di più per impararlo.",
		"Fingersi morti è la fuga più vecchia che esista. Costa solo un po' di dignità, e la dignità guarisce prima di una ferita.",
	},
	["cls.hunter.muse.w06.021"] = {
		"A volte mando lo sguardo molto più lontano di dove potrebbero arrivare i piedi. Il mondo non si rimpicciolisce, così. Si fa solo più silenzioso.",
		"Vedere così lontano è un dono strano. Laggiù tutto è nitido e vicino, e niente sa che lo sto guardando.",
	},
	["cls.hunter.muse.w06.022"] = {
		"Sono tutti bravi cacciatori, finché la preda non si gira.",
		"È facile parlare di caccia. Meno facile quando la caccia comincia a guardarti negli occhi.",
		"Buffo quanto diventa coraggiosa la gente a parlar di caccia, quando niente la sta guardando.",
	},
	["cls.hunter.muse.w06.023"] = {
		"Il venditore di munizioni ormai mi chiama per nome. Non so se sia amicizia o un avvertimento.",
		"Ogni mercante che vende munizioni mi saluta come una vecchia conoscenza. Chissà perché.",
		"Sono l'unica persona che il mercante di munizioni saluta sempre con un gran sorriso. Fatevi due conti.",
	},
	["cls.hunter.muse.w06.024"] = {
		"Arco o fucile, fucile o arco. I cacciatori ne discutono per ore, e la preda non ha mai espresso un parere.",
		"Mi chiedono cosa sia meglio, corda o polvere. Quello che conosci meglio, rispondo. Non piace a nessuno.",
		"Quelli della corda e quelli della polvere non andranno mai d'accordo. Intanto la preda si fa i fatti suoi.",
	},
	["cls.hunter.muse.w06.025"] = {
		"Le mie ginocchia si ricordano ogni ora trascorsa dietro una roccia, piegate in due. Me lo fanno presente ogni volta che mi alzo.",
		"Metà di questo mestiere si fa accucciandosi. L'altra metà sta nel rialzarsi dopo, piano, sbuffando.",
	},
	["cls.hunter.muse.w06.026"] = {
		"Il sapone profumato è per chi vuole farsi trovare. Io mi lavo con acqua e basta, e non so di niente: è proprio quello lo scopo.",
		"Profumo, fumo di pipa, cuoio nuovo: tutto ciò che ha un odore resta a casa quando vado dietro a qualcosa che ha naso.",
		"La natura ti sente addosso la città per giorni. Cerco di togliermela di dosso prima di andare a cercare qualcosa di timido.",
	},
	["cls.hunter.muse.w06.027"] = {
		"Io non mi perdo. Divento per un attimo {g:incerto|incerta}, poi un ruscello o un pendio mi rimettono sulla strada.",
		"Perdersi è una parola grossa. Faccio solo il giro lungo, mentre il terreno si spiega.",
		"Non mi sono mai {g:perso|persa}. Ogni tanto, questo sì, mi sono {g:ritrovato|ritrovata} per bene in un posto inaspettato.",
	},
	["cls.hunter.muse.w06.028"] = {
		"Una creatura ferita che scappa perseguita un cacciatore più a lungo di qualunque scontro. Le era dovuta una fine pulita.",
		"Il tiro che ferisce soltanto è quello che un cacciatore si porta dietro. Là fuori qualcosa soffre perché una mano non era ferma.",
	},
	["cls.hunter.muse.w06.029"] = {
		"Tengo il conto dell'anno da quello che fanno gli animali: la muta, gli accoppiamenti, l'ingrasso, le tane. Il calendario appeso al muro è di qualcun altro.",
		"In città si contano i giorni. Io conto le stagioni dalla natura: quando nascono i piccoli, quando si spostano le mandrie, quando tutto comincia a mangiare come se arrivasse l'inverno.",
		"Una stagione cambia negli animali prima che nell'aria. Loro lo sanno per primi; io lo imparo da loro.",
	},
	["cls.hunter.muse.w06.030"] = {
		"Trova l'acqua e hai trovato tutto ciò che vive. Ogni pista, prima o poi, piega verso di lei.",
		"Prima l'acqua. Qualunque cosa io stia cercando deve bere, e berrà, e io sarò lì.",
	},
	["cls.hunter.muse.w06.031"] = {
		"Ogni creatura ha un posto dove si sente al sicuro. Trovalo e l'hai capita. Con le persone è uguale.",
		"Scopri dove va qualcosa quando ha paura, e ne saprai più di quanto ne sappia da sé.",
		"Chiediti dove scappa una creatura quando ha paura e le avrai fatto l'unica domanda che conti.",
	},
	["cls.hunter.muse.w06.032"] = {
		"Un giorno qualcosa là fuori sarà più svelto di me, o più furbo, o solo più fortunato. Spero che lo faccia in modo pulito. Io ci ho sempre provato.",
		"Ogni cacciatore finisce preda di qualcuno, non fosse che degli anni. Vorrei andarmene come ho cacciato: senza storie e senza sprechi.",
	},
	["cls.hunter.muse.w06.033"] = {
		"Nell'istante in cui parte, il colpo appartiene al mondo. La distanza e la sorte dicono la loro, e io sto solo a guardare.",
		"Una volta in volo, quello che voglio non conta più. È la parte onesta del mestiere: non si può riprendere indietro.",
		"Un colpo in aria non è più mio. La mia parte l'ho fatta, adesso il mondo fa la sua.",
	},
	["cls.hunter.muse.w06.034"] = {
		"Il mio occhio va prima al movimento, poi al colore, poi alla forma. Quasi tutti fanno il contrario, e non vedono niente finché non ce l'hanno addosso.",
		"Smetti di cercare la cosa. Cerca ciò che si muove nel modo sbagliato. È la prima lezione, e la sto ancora imparando.",
		"Una forma si può nascondere. Un colore si può confondere. Il movimento invece tradisce tutto, prima o poi, e il mio occhio lo aspetta.",
	},
	["cls.hunter.muse.w06.035"] = {
		"La natura non mi deve niente. Ogni pasto che le prendo è un favore, e cerco di ricordarmi di esserne {g:grato|grata}.",
		"Niente là fuori è stato messo lì per me. Qualunque cosa prenda, la tolgo a qualcosa che ci aveva fatto i suoi progetti.",
	},
	["cls.hunter.muse.w06.036"] = {
		"Non è per l'uccisione che esco. È per l'ora prima, quando il mondo intero si restringe a un pezzo di terreno e a un respiro.",
		"Quando seguo bene una pista, tutto il resto sparisce: debiti, dolori, progetti. C'è solo il passo successivo e quello che c'è in fondo.",
		"A un certo punto di un lungo inseguimento il mondo si fa stretto e luminoso, e io sono solo occhi e respiro. Farei molta strada per questo.",
	},
	["cls.hunter.muse.w06.037"] = {
		"I cacciatori migliori che ho conosciuto erano le persone più silenziose in qualunque stanza. Quelli chiassosi li ho incontrati una volta sola.",
		"Chi chiacchiera non dura, in questo mestiere. Chi tiene la bocca chiusa tiene le orecchie aperte, e campa.",
	},
	["cls.hunter.muse.w06.038"] = {
		"Vuoi vedere la natura selvaggia? Siediti e smetti di parlare. Verrà lei da te.",
		"Smetti di inseguirla. Resta in silenzio abbastanza a lungo e la natura ti viene vicino a vedere che cosa sei.",
		"La natura non è timida. Aspetta solo che tu la smetta di fare chiasso.",
	},
	["cls.hunter.muse.w06.039"] = {
		"I piedi pesanti sono un campanaccio al collo. Ogni creatura nel raggio di cento passi ti sente arrivare.",
		"Cammina come se il terreno dormisse e tu non avessi voglia di svegliarlo.",
	},
	["cls.hunter.muse.w06.040"] = {
		"Mi chiedono se là fuori mi manca la vita di città. Io chiedo quale parte: la puzza o il rumore.",
		"La città è un bel posto. Solo che ci sta troppa gente, e parla tutta insieme.",
		"Le città mi piacciono. Soprattutto viste dall'alto di una collina, da molto lontano.",
	},
	["cls.hunter.muse.w06.041"] = {
		"So seguire una pista per un giorno intero sulla roccia nuda, e non riesco ancora a trovare l'altro guanto.",
		"Dammi una pista fredda e ne trovo la fine. Dammi il mio zaino e sono un disastro.",
	},
	["cls.hunter.muse.w06.042"] = {
		"La pazienza costa meno delle munizioni e dura di più. Spendi prima quella.",
		"Prima di sprecare un colpo, spreca un po' di tempo. Il tempo è gratis, e spesso fa il lavoro da solo.",
	},
	["cls.hunter.muse.w06.043"] = {
		"Non odio ciò che caccio. L'odio fa tremare la mano, e una mano che trema sbaglia.",
		"La rabbia è per chi combatte da vicino. Dalla distanza, solo una testa fredda colpisce qualcosa.",
		"Il caratteraccio tienilo per la taverna. A caccia ti rovina solo la mira.",
	},
	["cls.hunter.muse.w06.044"] = {
		"controlla le munizioni con un gesto rapido, soppesa quel che resta e sembra fare un conto a mente.",
		"conta le munizioni rimaste solo al tatto, senza abbassare lo sguardo nemmeno una volta.",
		"passa il pollice sulle munizioni, aggrotta la fronte per un suo calcolo privato e lascia perdere.",
	},
	["cls.hunter.muse.w06.045"] = {
		"si accovaccia a studiare un pezzo di terreno, lo sfiora appena e si rialza con un piccolo cenno, come se avesse risposto a una domanda.",
		"posa un ginocchio a terra, passa la punta di un dito sul terriccio e aggrotta la fronte davanti a ciò che dice.",
		"si china su un segno nella terra, lo legge a lungo e si raddrizza senza una parola.",
	},
	["cls.hunter.muse.w06.046"] = {
		"si fa di colpo del tutto immobile, in ascolto, poi lascia andare la tensione mentre quella cosa, qualunque fosse, passa oltre.",
		"alza una mano a chiedere un silenzio che nessuno ha domandato, aspetta il tempo di un lungo respiro, poi la riabbassa.",
	},
	["cls.hunter.muse.w06.047"] = {
		"annusa l'aria, aggrotta la fronte e si sposta di qualche passo di lato per un motivo che nessun altro saprebbe dire.",
		"saggia l'aria con una lunga annusata e va a mettersi, senza dire niente, dalla parte opposta rispetto a tutti.",
	},
	["cls.hunter.muse.w06.048"] = {
		"controlla l'arma da un capo all'altro con tocchi rapidi e abitudinari, come un altro si tasterebbe le tasche.",
		"prende la mira lungo l'arma verso niente di preciso, la abbassa e annuisce tra sé.",
		"si rigira l'arma fra le mani cercando un difetto che non c'è, e non trovarlo sembra un sollievo.",
	},
	["cls.hunter.muse.w06.049"] = {
		"allunga una mano senza guardare e trova la sua bestia esattamente dove dovrebbe essere.",
		"lancia un'occhiata alla bestia che l'accompagna, come chi controlla che la porta sia ancora sprangata, e distoglie lo sguardo.",
	},
	["cls.hunter.muse.w06.050"] = {
		"La mia bestia sente i guai un lungo respiro prima di me. Ho imparato a guardare lei invece degli alberi.",
		"Quando la bestia al mio fianco si immobilizza, mi immobilizzo anch'io. Finora non ha mai sbagliato, e di me non posso dirlo.",
		"Ha sensi migliori dei miei in tutto ciò che conta. Io porto la mira; lei porta l'allarme.",
	},
	["cls.hunter.muse.w06.051"] = {
		"La bestia mangia prima di me. Non per gentilezza: una bestia sazia veglia sul mio sonno, una affamata sulla propria pancia.",
		"La prima parte va alla bestia. La gente pensa che sia sentimento. È semplice buon senso: lei sta di guardia mentre riposo.",
	},
	["cls.hunter.muse.w06.052"] = {
		"Alla mia bestia non importa cosa pensa di me la gente in città, quanto devo o cosa ho fatto. Solo se torno.",
		"Per la bestia non sono un nome né una reputazione. Sono chi torna sempre. È più facile essere all'altezza di questo.",
	},
	["cls.hunter.muse.w06.053"] = {
		"La bestia resta con me solo perché lo sceglie. Ogni giorno che resta lo prendo come una risposta.",
		"Nessuna catena, nessuna gabbia. Potrebbe andarsene quando vuole, e non lo fa. Cerco di meritarmelo.",
		"Addomesticare non ha mai voluto dire spezzare. Sono state due creature che hanno deciso, con cautela, di fare la stessa strada per un po'.",
	},
	["cls.hunter.muse.w06.054"] = {
		"Non mi segue. Siamo solo d'accordo su dove andare, quasi sempre.",
		"Non badare alla bestia. Ha deciso che probabilmente non sei un pericolo. Probabilmente.",
	},
	["cls.hunter.muse.w06.055"] = {
		"Per il cibo, per i soldi, per chi me lo chiede. Mai per il piacere, mi dico. Certi giorni ne sono meno {g:sicuro|sicura}.",
		"Mi piacerebbe dire che caccio solo per bisogno. Ma all'inizio di una pista c'è un fremito che col bisogno non ha niente a che fare.",
	},
	["cls.hunter.muse.w06.056"] = {
		"Oltre l'ultimo steccato e l'ultimo comignolo, qualcosa nel petto mi si scioglie. Non ho mai saputo spiegarlo a chi vive fra quattro mura.",
		"Su ogni strada che esce da una città c'è un punto in cui le spalle mi si abbassano. Non saprei dire dove sia. Le spalle lo sanno sempre.",
		"C'è chi si sente a casa dietro una porta chiusa a chiave. La mia casa non ha porte: comincia dove finisce la strada.",
	},
	["cls.hunter.muse.w06.057"] = {
		"Nella natura distinguo una dozzina di suoni a occhi chiusi. Al mercato qualcuno grida il mio nome e non lo sento per niente.",
		"Sento un ramoscello spostarsi a cinquanta passi. Un amico che mi chiama da un capo all'altro di una piazza piena, mai.",
	},
	["cls.hunter.muse.w06.058"] = {
		"Bordi netti: fresca. Bordi che si sbriciolano: di ieri. Acqua ferma nell'impronta: ancora più vecchia. Il terreno tiene il tempo meglio di qualunque orologio.",
		"Un'impronta dice il quando oltre al chi. Più netto è il bordo, più vicino è chi l'ha lasciata.",
		"Foglie schiacciate dentro un'impronta sono cadute dopo; un'impronta sopra le foglie è venuta dopo di loro. L'ordine delle cose è scritto proprio lì.",
	},
	["cls.hunter.muse.w06.059"] = {
		"Quando mi sento {g:osservato|osservata} non mi giro di scatto: è quello che fa la preda. Penso a dove mi metterei se fossi io a osservare, e guardo lì.",
		"Voltarsi a guardare è l'errore della preda. Mi chiedo qual è il punto migliore per spiare, ed è lì che saranno gli occhi.",
	},
	["cls.hunter.muse.w06.060"] = {
		"Prima che ci fossero città, re o monete, c'era qualcuno accucciato nell'erba ad aspettare. Mi piace far parte di qualcosa che c'era prima di tutto il resto.",
		"Ogni popolo di questo mondo ha cacciato prima di fare qualunque altra cosa. Quando prendo l'arma, mi metto in fondo a una fila lunghissima.",
	},
	["cls.hunter.muse.w06.061"] = {
		"I maestri dicono di tirare fra un battito e l'altro. Sembra un indovinello, finché un giorno non senti il vuoto.",
		"Fra un battito del cuore e il successivo c'è un piccolo silenzio. È lì che va il colpo.",
	},
	["cls.hunter.muse.w06.062"] = {
		"Ho più rispetto per i predatori là fuori che per molta gente armata. Prendono quello che serve e si fermano.",
		"Un predatore non uccide mai per la storia da raccontare dopo. Cerco di ricordarmelo quando mi viene voglia di vantarmi.",
		"I cacciatori della natura non sprecano e non si vantano. Nelle giornate buone, a me riesce una delle due.",
	},
	["cls.hunter.muse.w06.063"] = {
		"Quando lascio un posto cerco di lasciarlo come l'ho trovato. Chi passa dopo deve guardare bene per capire che ci sono {g:stato|stata}.",
		"Seppellire la cenere, spargere il giaciglio, lisciare il terreno. Un accampamento deve sparire alle mie spalle come un respiro trattenuto che si lascia andare.",
	},
	["cls.hunter.muse.w06.064"] = {
		"Stare in fondo a uno scontro ti insegna la gente. Vedi chi trasale, chi carica, e chi continua a voltarsi per controllare gli altri.",
		"Dal mio posto in una zuffa, dietro a tutti, imparo su chi mi sta davanti più di quanto me ne direbbe mai.",
		"Chi combatte davanti vede il nemico. Chi tira da dietro vede tutti quanti.",
	},
	["cls.hunter.muse.w06.065"] = {
		"Non tengo trofei. Quello che valeva la pena ricordare me lo ricordo, il resto prenderebbe solo polvere su un muro.",
		"C'è chi appende teste ai muri. Io preferisco portarmi dietro la giornata stessa, che non pesa niente.",
		"Un trofeo dimostra soltanto che una volta è andata bene. L'abilità non si appende al muro.",
	},
	["cls.hunter.muse.w06.066"] = {
		"si stacca dalla manica un seme spinoso, lo studia e guarda nella direzione da cui deve provenire.",
		"nota una macchia di fango sullo stivale, la guarda storto come se avesse raccontato una bugia interessante, e la gratta via.",
	},
	["cls.hunter.muse.w06.067"] = {
		"sceglie un punto con qualcosa di solido alle spalle e una buona visuale davanti prima di fermarsi, per un'abitudine più vecchia del pensiero.",
		"registra con un'occhiata senza fretta ogni via d'entrata e d'uscita del posto.",
		"si sposta di un passo a sinistra per avere una visuale migliore, e solo allora sembra potersi rilassare.",
	},
	["cls.hunter.muse.w06.068"] = {
		"Misuro tutto a passi senza volerlo: una sala, un mercato, la distanza dal riparo più vicino.",
		"Trenta passi, quaranta, sessanta. La mia testa trasforma ogni stanza e ogni strada in un campo di tiro, che glielo chieda o no.",
	},
	["cls.hunter.muse.w06.069"] = {
		"Per quanto silenzioso sia un tiro, il mondo lo sente. Per un bel pezzo, tutto intorno si fa immobile, e se ne ricorda.",
		"Un colpo e tutto il pendio viene a sapere che c'è un cacciatore. Ecco il vero costo di un errore: non le munizioni, l'allarme.",
	},
	["cls.hunter.muse.w06.070"] = {
		"Anche quando non faccio niente scelgo bersagli: un nodo in un palo, un'insegna sopra una porta, un sasso su un muretto. Nella mia testa sono già stati colpiti cento volte.",
		"Gli occhi continuano ad allenarsi mentre le mani sono occupate in altro. Ogni bersaglio che incontro l'ho già preso.",
	},
	["cls.hunter.muse.w06.071"] = {
		"Chi cammina con me impara in fretta le regole. Niente canticchiare, niente tintinnii, e niente domande su quanto manca.",
		"La compagnia è gradita. Il rumore no. Sono le uniche condizioni.",
	},
	["cls.hunter.muse.w06.072"] = {
		"Olio per armi, cordino cerato, l'odore pungente della polvere: mi calmano come un focolare calma gli altri.",
		"C'è chi si rilassa con la pipa o con una canzone. Io mi siedo a curare l'arma, e l'odore dell'olio fa il resto.",
	},
	["cls.hunter.muse.w06.073"] = {
		"I cacciatori partono, e qualcuno non rientra. Nessuno ci scrive canzoni. La natura non sa che farsene delle canzoni.",
		"Una pista parte, e a volte nessuno la ripercorre verso casa. La natura tiene ciò che prende e non lo dice a nessuno.",
	},
	["cls.hunter.muse.w06.074"] = {
		"Riesco a prepararmi al buio, solo al tatto. Mi sono {g:esercitato|esercitata} finché le mani non hanno smesso di aver bisogno degli occhi.",
		"Ricaricare o incoccare, ormai è tutto nelle dita. Gli occhi restano liberi per l'unica cosa che conta: dove andrà il colpo.",
		"Mani che vanno sorvegliate sono mani lente. Le mie hanno imparato a lavorare da sole, così gli occhi restano sulla preda.",
	},
	["cls.hunter.pet_bond.w06.001"] = {
		"{pet} ha imparato a distinguere il mio passo da quello degli altri. Me ne accorgo solo adesso, e mi fa più piacere del dovuto.",
		"Adesso {pet} aspetta al bivio per vedere che strada prendo. Una piccolezza. Non è una piccolezza.",
		"Abbiamo delle abitudini, ormai, {pet} e io. È dalle abitudini che comincia un legame.",
	},
	["cls.hunter.pet_call.w06.001"] = {
		"{pet} arriva al trotto e mi dà una spinta alla mano. Va bene, va bene, sono {g:contento|contenta} anch'io.",
		"C'è {pet}, e la giornata ha già meno l'aria di un lavoro.",
	},
	["cls.hunter.pet_call.w06.002"] = {
		"Di nuovo in due. Il conto che preferisco.",
		"{pet} al mio fianco, e le probabilità si fanno più gentili.",
	},
	["cls.hunter.pet_call.w06.003"] = {
		"{pet} annusa l'aria, poi il terreno, poi le mie tasche. Almeno in quest'ordine.",
		"{pet} arriva e punta dritto alla borsa che ho alla cintura, in cerca di qualcosa da masticare. Priorità.",
	},
	["cls.hunter.pet_call.w06.004"] = {
		"Con {pet} fuori ho occhi anche dietro la schiena. Cambia il modo in cui cammino.",
		"{pet} prende il terreno vicino, io la distanza. Fra noi funziona così.",
	},
	["cls.hunter.pet_call.w06.005"] = {
		"Senza compagnia parlo tra me e me. Con {pet} qui, almeno qualcuno finge di ascoltare.",
		"Il silenzio era durato abbastanza. {pet} lo rompe solo respirandomi accanto.",
	},
	["cls.hunter.pet_call.w06.006"] = {
		"{pet} sobbalza ancora quando mi muovo troppo in fretta. Ci arriveremo.",
		"{pet} si tiene a un passo prudente da me. La fiducia è una pista, non una porta.",
	},
	["cls.hunter.pet_call.w06.007"] = {
		"{pet} ha cominciato a mettersi sempre dalla stessa parte. La sinistra. Ho smesso di discutere.",
		"{pet} adesso risponde al richiamo, quasi sempre. Quasi è la parola giusta per dove siamo arrivati.",
	},
	["cls.hunter.pet_call.w06.008"] = {
		"Non serve che guardi per sapere dov'è {pet}. Sento i passi, e sono quelli giusti.",
		"{pet} e io abbiamo cacciato abbastanza da dividerci le pause oltre agli inseguimenti.",
	},
	["cls.hunter.pet_call.w06.009"] = {
		"{pet}. Riconoscerei quel peso contro il ginocchio anche a occhi chiusi.",
		"Di nuovo insieme. Qualunque strada fosse senza {pet}, era una strada a metà.",
	},
	["cls.hunter.pet_call.w06.010"] = {
		"{pet} mi si avvicina strascicandosi come un bracciante che non ha visto la paga. Giusto. Rimedio subito.",
		"{pet} si siede a distanza e aspetta che io faccia ammenda.",
	},
	["cls.hunter.pet_call.w06.011"] = {
		"{pet} arriva a balzi, con un'aria tanto compiaciuta che mi chiedo cosa abbia combinato mentre non c'era.",
		"Oggi {pet} ha energia da vendere. Cercherò di non restare indietro.",
	},
	["cls.hunter.pet_call.w06.012"] = {
		"Cacciatore e bestia, il sodalizio più vecchio che ci sia. {pet} sembra saperlo meglio di qualunque libro.",
		"Prima che esistessero le città c'era questo: qualcuno con un'arma e un animale al fianco. {pet} e io teniamo viva l'usanza.",
	},
	["cls.hunter.pet_call.w06.013"] = {
		"{pet} si stira, sbadiglia, e mette bene in chiaro che stava facendo qualcosa.",
		"Interrompo qualunque cosa facciano le bestie quando non guardo, e {pet} mi perdona. Quasi del tutto.",
	},
	["cls.hunter.pet_call.w06.014"] = {
		"A me tocca pensare al cibo e alle ferite di {pet}. Al resto pensa la bestia. Credo che la metà facile sia toccata a me.",
		"{pet} è una mia responsabilità quanto l'arma che porto. Certi giorni anche di più.",
	},
	["cls.hunter.pet_call.w06.015"] = {
		"Chissà come, {pet} arriva sempre con l'aria di chi ha chiamato me e non il contrario.",
		"{pet} fa il suo ingresso. Io ho solo aperto la porta.",
	},
	["cls.hunter.pet_call.w06.016"] = {
		"Il riposo è finito e {pet} è qui. Ha fatto la sua parte: adesso tocca a me.",
		"{pet} c'è, io ci sono. Il resto è solo camminare.",
	},
	["cls.hunter.pet_call.w06.017"] = {
		"Stammi vicino, {pet}. Se ti allontani vengo a cercarti, e non piacerà a nessuno dei due.",
		"Al piede, {pet}. Insieme, o niente.",
	},
	["cls.hunter.pet_dismiss.w06.001"] = {
		"Va' a fare quello che fai di solito, {pet}. Insegui qualcosa di piccolo anche per me.",
		"Prenditi una pausa, {pet}. Un po' di tempo senza di me te lo sei guadagnato.",
	},
	["cls.hunter.pet_dismiss.w06.002"] = {
		"Senza {pet} i rumori attorno a me si risistemano. Torno a essere la cosa più rumorosa nei paraggi.",
		"Adesso si sentono i passi di una persona sola. Alle orecchie ci vuole un po' per crederci.",
	},
	["cls.hunter.pet_dismiss.w06.003"] = {
		"{pet} se ne va. Adesso tengo aperti tutti e due gli occhi: alle spalle non mi guarda più nessuno.",
		"Torno ad ascoltare da me. Con {pet} era facile dimenticare come si fa.",
	},
	["cls.hunter.pet_dismiss.w06.004"] = {
		"{pet} se ne va con dignità, il che è più di quanto riesca a me quasi sempre.",
		"{pet} non discute. Una dote rara, in un compagno di viaggio.",
	},
	["cls.hunter.pet_dismiss.w06.005"] = {
		"Va', {pet}. La prossima volta ci conosceremo un po' meglio.",
		"Riposa, {pet}. Siamo ancora estranei, ma meno di prima.",
	},
	["cls.hunter.pet_dismiss.w06.006"] = {
		"Lascio andare {pet}, e la mano cerca comunque la sua testa, per abitudine.",
		"Strano quanto in fretta {pet} cominci a mancarmi. Pochi passi, ed eccola, la mancanza.",
	},
	["cls.hunter.pet_dismiss.w06.007"] = {
		"Riposati, {pet}. Il prossimo scontro arriva, che ci piaccia o no.",
		"Va' a leccarti le ferite, {pet}, se ne hai. Io penso alle mie.",
	},
	["cls.hunter.pet_grief.w06.001"] = {
		"Tengo la mano su {pet} più a lungo di quanto abbia senso.",
		"{pet} ha combattuto per me fino alla fine. Porterò anche questo, insieme al resto.",
		"Calma, {pet}. Sono qui.",
	},
	["cls.hunter.pet_grief.w06.002"] = {
		"Fra me e il colpo c'era {pet}. Ha sempre scelto quel posto, e l'ha scelto ancora.",
		"Il debito più vecchio di un cacciatore: la bestia che si prende il colpo destinato a chi la guida. Ti devo questo, {pet}.",
	},
	["cls.hunter.pet_mood.w06.001"] = {
		"{pet} quasi saltella. Qualunque cosa abbia fatto di giusto, vorrei ricordarmela.",
		"{pet} ha un passo elastico. Buon cibo, buona caccia: non ci vuole molto.",
	},
	["cls.hunter.pet_mood.w06.002"] = {
		"{pet} non ha fame e non fa storie. È l'umore che preferisco, su una strada lunga.",
		"Su {pet} è scesa la calma. Bene: è una bestia che si fida del prossimo pasto.",
	},
	["cls.hunter.pet_mood.w06.003"] = {
		"{pet} non mi guarda negli occhi. Ho lasciato correre, e ha tutto il diritto di tenermi il muso.",
		"Un'occhiata acida da {pet}. Prima si mangia, poi si caccia: l'ordine conta.",
	},
	["cls.hunter.pet_mood.w06.004"] = {
		"{pet} mi ringhia contro, o fa quel che per la sua specie vale come ringhiare. Messaggio ricevuto.",
		"Se {pet} potesse presentare un reclamo, adesso lo starei leggendo.",
	},
	["cls.hunter.pet_mood.w06.005"] = {
		"{pet} sta bene. È anche merito mio, e ne vado {g:fiero|fiera} in silenzio.",
		"Una bestia felice caccia meglio. {pet} sta per dimostrarlo.",
	},
	["cls.hunter.pray.w06.001"] = {
		"Chiunque vegli sulla natura selvaggia: tieni dritta la mia mira e onesta la mia fame, e fa' che niente di ciò che prendo vada sprecato.",
		"Spiriti della natura, o qualunque cosa risponda a quel nome: un tiro pulito quando conta, e il buon senso di trattenerlo quando non serve.",
	},
	["cls.hunter.quest_complete.w06.001"] = {
		"Questa è sistemata. E ora, dov'è il posto più vicino che vende munizioni?",
		"Qualunque cosa renda, finisce dritta in munizioni, come sempre.",
		"Bene. Con questo resto {g:rifornito|rifornita} di munizioni ancora per un po'.",
	},
	["cls.hunter.quest_complete.w06.002"] = {
		"Un grazie, un cenno, e poi di nuovo la strada aperta. È la strada che aspettavo.",
		"Le facce riconoscenti fanno piacere. La campagna aperta, dopo, ne fa di più.",
		"Parole gentili, e intendo tenermele. Ma gli occhi sono già rivolti verso la natura selvaggia.",
	},
	["cls.hunter.quest_complete.w06.003"] = {
		"Non chiedono mai quanto ho aspettato. Solo se è fatto. È giusto: l'attesa era la mia parte.",
		"Nessuno vuole sentir parlare delle ore di pazienza che ci sono dietro. Vogliono il risultato, e adesso ce l'hanno.",
		"Loro vedono il risultato. La pazienza che c'è dietro resta a me, dov'è giusto che stia.",
	},
	["cls.hunter.quest_complete.w06.004"] = {
		"ascolta educatamente i ringraziamenti, ma un orecchio resta teso verso il mondo là fuori.",
		"ripone la ricompensa con la cura di chi sa già esattamente come la spenderà.",
		"fa ruotare le spalle come chi posa un peso che non stava sulla schiena.",
	},
	["cls.hunter.quest_complete.w06.005"] = {
		"Più facile che seguire una pista, questa parte. Chi chiede aiuto, almeno, si fa trovare subito.",
		"Consegnato. La prossima volta datemi qualcosa che corra un po' di più.",
		"Questa non ha nemmeno provato a scappare. Quasi mi manca l'inseguimento.",
	},
	["cls.hunter.quest_complete.w06.006"] = {
		"Una persona in meno che aspetta qualcosa da me. Viaggio più {g:leggero|leggera} quando non devo niente.",
		"Un pensiero in meno. Una testa sgombra tira più dritto.",
		"Niente in sospeso. Sulla pista, i fili lasciati sciolti si impigliano dappertutto.",
	},
	["cls.hunter.quest_complete.w06.007"] = {
		"La mia bestia ha aspettato tutto il tempo senza un lamento. Si è comportata meglio di me.",
		"La bestia guarda già verso la strada. Su questo, come su quasi tutto, siamo d'accordo.",
		"Il lavoro è finito, e la bestia lo sa prima che io dica una parola. Lo sa sempre.",
	},
	["cls.hunter.quest_complete.w06.008"] = {
		"La gente mi ricompensa per fare ciò che la natura fa gratis ogni giorno: trovare, seguire, concludere. Strano mondo.",
		"In natura nessuno distribuisce ricompense per un lavoro ben fatto. Qui sì. Non mi ci abituerò mai del tutto.",
	},
	["cls.hunter.quest_complete.w06.009"] = {
		"Ecco. La prossima volta che ti serve trovare qualcosa, sai a chi chiedere.",
		"Ecco fatto, allora. Se c'è altro da scovare, non sono difficile da trovare.",
		"Se sparisce qualcos'altro, manda a chiamarmi. Trovare le cose è il mio mestiere.",
	},
	["cls.hunter.quest_complete.w06.010"] = {
		"Ogni incarico mi fa conoscere meglio la terra: un sentiero che non avevo percorso, un ruscello che non avevo visto. È la parte che non pagano.",
		"Qualunque cosa volessero, strada facendo ho imparato il terreno. Quello lo tengo io, qualunque fine faccia la ricompensa.",
	},
	["cls.hunter.quest_complete.w06.011"] = {
		"Chiesto e fatto. Indicami il prossimo.",
		"E questa è andata. Se c'è altro da cacciare, ti ascolto.",
		"Chiuso. Cos'altro c'è là fuori?",
	},
	["cls.hunter.quest_complete.w06.012"] = {
		"si guarda le mani come {g:sorpreso|sorpresa} che abbiano passato tanto tempo a fare altro che reggere l'arma.",
		"allenta finalmente la mascella, ed è quanto di più vicino a un sospiro di sollievo si possa vedere su quel volto.",
		"si sistema un guanto, un dito alla volta, come altri chiudono un libro.",
	},
	["cls.hunter.quest_complete.w06.013"] = {
		"La giornata di qualcuno adesso è un po' più facile. Non lo vedrò, sarò già {g:lontano|lontana}, ma è un bel pensiero con cui camminare.",
		"Qualunque cosa fosse, per qualcuno contava. Non ho bisogno di capire perché per sapere che valeva la strada.",
		"Cose piccole, per lo più, questi incarichi. Ma una cosa piccola rimessa a posto può far dormire qualcuno.",
	},
	["cls.hunter.quest_complete.w06.014"] = {
		"Dicono sempre che sarà semplice. Non sono mai loro a farlo, là fuori.",
		"'Un lavoretto semplice' è come tutti chiamano un lavoro che non hanno voglia di fare loro.",
		"Semplice, l'hanno chiamato. Tutto è semplice, visto da dietro un bancone.",
	},
	["cls.hunter.quest_complete.w06.015"] = {
		"Promessa fatta, promessa mantenuta. Alla natura non importa né dell'una né dell'altra, ma a me sì.",
		"Avevo detto che l'avrei fatto, e l'ho fatto. È quasi tutto ciò che ho da offrire a chiunque.",
		"La mia parola era partita prima di me, e adesso l'ho raggiunta. Bella sensazione.",
	},
	["cls.hunter.quest_complete.w06.016"] = {
		"Bene. E ora, se permetti, la natura non aspetta, e nemmeno io.",
		"Splendido. Non prenderla sul personale se me ne vado piuttosto in fretta.",
		"Felice di aver dato una mano. Adesso torno a essere difficile da trovare, se non ti dispiace.",
	},
	["cls.hunter.quest_complete.w06.017"] = {
		"Un altro incarico concluso, un altro po' di fiducia guadagnata. La fiducia vale più di qualunque ricompensa mi mettano in mano.",
		"Adesso conoscono la mia faccia. In questo mondo apre più porte delle monete.",
	},
	["cls.hunter.quest_complete.w06.018"] = {
		"posa per un attimo una mano sulla bestia che l'accompagna, per dividere con lei la fine del lavoro nell'unico modo che capisce.",
		"scambia con la bestia un'occhiata che dice, chiaro e tondo, 'andiamo'.",
	},
	["cls.hunter.quest_complete.w06.019"] = {
		"Le mie gambe sanno meglio di me quanta strada mi è costato questo incarico. Me lo ricorderanno per un po'.",
		"Per quanto ci sia voluto, i piedi hanno tenuto il conto. È ora di farli riposare, e poi altra strada.",
		"Questo mi è costato un po' di suola. Ne valeva la pena, credo. I talloni forse non sono d'accordo.",
	},
	["cls.hunter.quest_complete.w06.020"] = {
		"Bene. Questo mi vale un pasto come si deve e un po' di riposo. Va be', un pasto.",
		"Va benissimo. Qualcosa di caldo da mangiare, un posto asciutto per dormire, e poi riparto.",
	},
	["cls.hunter.quest_complete.w06.021"] = {
		"Chiunque l'abbia chiesto, entro la prossima stagione avrà dimenticato il mio nome. Nemmeno il terreno che ho attraversato si ricorderà di me. Mi sta bene così.",
		"Questa nessuno la racconterà attorno al fuoco. Quasi tutto il lavoro che vale la pena fare resta senza canzoni.",
		"Niente canzoni per incarichi come questo. Solo un lavoro fatto e qualcuno con un'arma in spalla che se ne va. Ci ho fatto pace.",
	},
	["cls.hunter.quest_complete.w06.022"] = {
		"accoglie i ringraziamenti con pazienza, la stessa che spenderebbe ad aspettare vicino a una pozza d'acqua.",
		"sta già stringendo una cinghia e sistemandosi l'arma sulla schiena prima che l'ultima parola di ringraziamento sia detta.",
	},
	["cls.hunter.quest_complete.w06.023"] = {
		"Gli elogi non mi servono. Mi serve sapere che è davvero finita, e lo è. Basta questo.",
		"Nessun conto in sospeso. Una caccia lasciata a metà ti segue dappertutto; questa no.",
	},
	["cls.hunter.quest_progress.w06.001"] = {
		"Una parte. Il resto è là fuori, e lascia segni per chiunque si prenda la briga di guardare.",
		"Non è ancora tutto. Va bene: la pista non si è raffreddata.",
		"Un pezzo trovato. Quello che resta non può essere lontano: le cose che vanno insieme di rado lo sono.",
	},
	["cls.hunter.quest_progress.w06.002"] = {
		"segna a mente un piccolo passo avanti e torna alla ricerca senza fermarsi.",
		"annuisce tra sé, conta quel che manca ancora e prosegue.",
	},
	["cls.hunter.quest_progress.w06.003"] = {
		"C'è tutto. Adesso la parte facile: tornare indietro senza inciampare nel mio orgoglio.",
		"Tutto quanto, finalmente. La strada per tornare indietro la conosco già.",
		"Al completo. È ora di portarlo a chi aspetta.",
	},
	["cls.hunter.quest_progress.w06.004"] = {
		"A metà, o giù di lì. Pazienza. Ho aspettato più a lungo per molto meno.",
		"Una parte. Il resto si nasconde. Non lo farà per sempre.",
	},
	["cls.hunter.reputation_change.w06.001"] = {
		"Cominciano a fidarsi di me. Come un animale diffidente, la fiducia si avvicina a piccoli passi cauti.",
		"Adesso mi salutano con un filo di calore in più. Guadagnarsi la fiducia delle creature timide è metà del mio mestiere, e le persone non sono poi così diverse.",
		"Hanno smesso di guardarmi di sbieco. La pazienza funziona anche con le persone, se le si dà tempo.",
	},
	["cls.hunter.rez.w06.001"] = {
		"La natura non si è fermata per la mia morte, nemmeno un istante. Non lo fa mai. È ora che la raggiunga.",
		"{g:Gelato|Gelata} fino alle ossa e {g:rigido|rigida} come cuoio vecchio. Chi mi ha messo a terra resterà sorpreso di rivedermi. Bene.",
	},
	["cls.hunter.rezother.w06.001"] = {
		"Su. In piedi. Non hai il permesso di andartene prima di me.",
		"Forza, rimettiti in piedi. Non ho finito di camminare con te.",
		"Torna dal buio, allora. Scrollati tutto di dosso, abbiamo strada da fare.",
	},
	["cls.hunter.rezother.w06.002"] = {
		"Tengo la mano sul fianco immobile finché non sento un fremito. Solo allora mi concedo di respirare.",
		"Si muove sotto la mia mano, e il nodo che avevo nel petto si scioglie.",
	},
	["cls.hunter.thanks.w06.001"] = {
		"Grazie. Te lo restituirò nell'unico modo che conosco: con un buon tiro quando ti servirà.",
		"Ti ringrazio. Se mai qualcosa ti darà la caccia, chiamami: a cacciare i cacciatori me la cavo.",
	},
	["cls.hunter.thanks.w06.002"] = {
		"Grazie. Con le bestie me la cavo meglio che con le parole, quindi dovrà bastare.",
		"Ti sono {g:grato|grata}. È quasi tutto quello che riuscirò a dire oggi.",
	},
	["cls.hunter.threat.w06.001"] = {
		"Vattene. Posso colpirti molto prima che tu mi raggiunga, e non sbaglio due volte.",
		"Ogni passo che fai verso di me è un'occasione in più per fermarti. Finirai i passi.",
		"Torna indietro per la tua strada. La mia mira arriva più lontano di quanto pensi.",
	},
	["cls.hunter.threat.w06.002"] = {
		"Ho seguito tracce di bestie più grosse e cattive di te. Non costringermi ad aggiungerti all'elenco.",
		"So seguire una pista per giorni. Pensaci, prima di cominciare qualcosa.",
		"Scappa, e seguirò le tue tracce. Nasconditi, e leggerò il tuo nascondiglio nel terreno.",
	},
	["cls.hunter.threat.w06.003"] = {
		"Una parola in più, e smetto di trattenere chi mi accompagna.",
		"Chi mi sta accanto è stato paziente finora. Non so per quanto ancora durerà.",
	},
	["cls.hunter.threat.w06.004"] = {
		"Saresti un bersaglio splendido. Non prenderlo come un complimento.",
		"Da qui hai giusto le dimensioni di un bel tiro. Lo dico e basta.",
		"Sei proprio dove ti vorrei. Magari spostati?",
	},
	["cls.hunter.threat.w06.005"] = {
		"prepara un colpo senza mai staccare gli occhi dall'altro.",
		"solleva l'arma di un dito, non di più, e aspetta di vedere se basta.",
	},
	["cls.hunter.victory.w06.001"] = {
		"passa il pollice sulle munizioni rimaste, contandole senza darlo a vedere.",
		"controlla quante munizioni restano, e storce la bocca davanti alla risposta.",
		"fa il conto dei colpi spesi con un'occhiata alla borsa, muovendo le labbra in silenzio.",
	},
	["cls.hunter.victory.w06.002"] = {
		"Quello mi è costato più munizioni di quanto valesse.",
		"Caro, questo. La prossima volta chiedo prima il prezzo.",
		"Ecco una manciata di munizioni che non rivedrò mai più.",
	},
	["cls.hunter.victory.w06.003"] = {
		"Ogni scontro mi insegna un po' meglio la distanza. Anche quello aveva una lezione dentro.",
		"In quello scontro c'è nascosta una lezione sulla gittata. La tirerò fuori camminando.",
		"Gittata, tempi, appoggio. Ci ripenserò dopo, con calma, finché è ancora tutto fresco.",
	},
	["cls.hunter.victory.w06.004"] = {
		"Qualcuno avrebbe dovuto vedere l'ultimo colpo. Peccato.",
		"Da parte a parte. Dovrei proprio tenerne il conto.",
		"L'ultimo era un capolavoro. Se potessi, lo metterei in cornice.",
	},
	["cls.hunter.victory.w06.005"] = {
		"si accovaccia dove è caduto il nemico e studia i segni rimasti a terra, come leggesse un'ultima lettera.",
		"si inginocchia un istante accanto al nemico caduto, leggendo graffi e impronte dello scontro come se potessero insegnare qualcosa.",
	},
	["cls.hunter.victory.w06.006"] = {
		"Ti sarebbe convenuto scappare appena mi hai visto.",
		"Scappare sarebbe stato più furbo. Ti avrei preso lo stesso, ma più furbo.",
		"La prossima volta, fila via appena mi vedi. Non servirà, ma fa più figura.",
	},
	["cls.hunter.victory.w06.007"] = {
		"C'è una tana o un nido dove questo non tornerà. Cerco di non pensarci, e ci penso.",
		"Aveva un suo territorio e una sua pista, come me. Ora ce n'è uno di meno.",
	},
	["cls.hunter.victory.w06.008"] = {
		"Bell'animale. Farò in modo che niente vada sprecato.",
		"Una bella creatura. Se ci fosse stato un altro modo, l'avrei scelto.",
	},
	["cls.hunter.victory.w06.009"] = {
		"Hai combattuto come cammini: con gran rumore e facile da leggere.",
		"Piedi pesanti, fiato rumoroso, colpi larghi. Non avresti mai potuto sorprendermi.",
	},
	["cls.hunter.victory.w06.010"] = {
		"posa per un momento una mano sul dorso del compagno, un grazie senza parole.",
		"dà una pacca alla bestia e le dice una parola sommessa, poi per un po' riprendono fiato insieme.",
		"si china a controllare che il compagno non sia ferito, prima ancora di guardare il nemico caduto.",
	},
	["cls.hunter.victory.w06.011"] = {
		"L'hai tenuto alla perfezione. Metà dei colpi erano tuoi, in fondo.",
		"Va bene, va bene, esibizionista. Sì, hai fatto benissimo.",
		"Me l'hai tenuto lontano per tutto il tempo. Non credere che non me ne sia {g:accorto|accorta}.",
	},
	["cls.hunter.victory.w06.012"] = {
		"Ha preso qualche colpo destinato a me. Prima da mangiare a chi mi ha coperto, poi a me.",
		"Prima di tutto, guardare come sta. Si prende sempre i colpi che toccavano a me.",
	},
	["cls.hunter.victory.w06.013"] = {
		"La tua parte arriva, non guardarmi così.",
		"Sì, sì, mangerai. Fammi prima riprendere fiato.",
	},
	["cls.hunter.victory.w06.014"] = {
		"Prima che qualcuno chieda: no, non mi serve ogni arma che cade. Solo quasi tutte.",
		"Se ha lasciato qualcosa di affilato, io lo guardo soltanto. Lo giuro sulla mia mira.",
	},
	["cls.hunter.victory.w06.015"] = {
		"Bella tenuta là davanti. A me è bastato non sbagliare.",
		"Voi lo tenevate occupato, io continuavo a tirare. Divisione onesta.",
	},
	["cls.hunter.victory.w06.016"] = {
		"rimette a posto l'arma con un movimento della spalla che sa di lunga pratica.",
		"lascia l'arma penzolare al fianco e sgranchisce le dita che la stringevano.",
		"si sistema l'arma sulla schiena e si stira finché qualcosa nella spalla non schiocca.",
	},
	["cls.hunter.victory.w06.017"] = {
		"Le mani sono più ferme durante lo scontro che dopo. Strano come funziona.",
		"Ecco che arriva il tremito. Mai mentre miro, sempre a cose fatte.",
		"{g:Saldo|Salda} come un palo per ogni colpo, e adesso le dita non stanno ferme.",
	},
	["cls.hunter.victory.w06.018"] = {
		"Fatto. La prossima pista non si seguirà da sola.",
		"Qui ho finito. C'è sempre un'altra fila di impronte.",
		"Chiuso. Più avanti, qualcos'altro sta lasciando orme per me.",
	},
	["cls.hunter.victory.w06.019"] = {
		"Lì dentro ho esitato una volta. Una sola, ma l'ho sentita.",
		"Un colpo è arrivato in ritardo. So quale. Da sistemare prima della prossima caccia.",
		"A metà, per un attimo, avevo i piedi sbagliati. Una piccolezza. Sono le piccolezze che ammazzano chi caccia.",
	},
	["cls.hunter.victory.w06.020"] = {
		"Ecco cosa succede a chi entra nel mio mirino.",
		"Nella mia mira si entra facilmente. Uscirne, mai.",
		"Hai attraversato la mia linea di tiro. Lo sbaglio è stato tutto lì.",
	},
	["cls.hunter.victory.w06.021"] = {
		"si passa una manica sulla fronte e strizza gli occhi verso la distanza, già in cerca del prossimo segno.",
		"si passa il dorso del polso sulla fronte e si volta a cercare tracce.",
		"si raddrizza, fa ruotare il collo una volta e comincia a leggere il terreno in cerca di quel che viene dopo.",
	},
	["cls.hunter.victory.w06.022"] = {
		"È lavoro. Lavoro buono, onesto. Me lo ripeto ogni volta, e quasi sempre ci credo.",
		"Chi caccia uccide per mangiare, o per proteggere altri. Sono quasi {g:sicuro|sicura} che questo fosse uno dei due casi.",
		"Necessario. È la parola che uso. Certe volte calza meglio di altre.",
	},
	["cls.hunter.victory.w06.023"] = {
		"Neanche un graffio. Be'. Niente di grosso.",
		"La chiamo una buona caccia. Nessuno deve sapere di quel colpo che quasi mi prendeva.",
		"Lavoro pulito, se non si conta il momento in cui stavo per inciampare.",
	},
	["cls.hunter.victory.w06.024"] = {
		"L'uccisione è la parte più piccola della caccia. L'attesa prima e il silenzio dopo sono quasi tutto.",
		"Cacciare è soprattutto pazienza. La fine arriva in fretta, e poi è di nuovo pazienza.",
		"Una lunga attesa, un attimo breve, un lungo silenzio. Ogni caccia ha la stessa forma.",
	},
	["cls.hunter.victory.w06.025"] = {
		"Al prossimo chiedo una distanza civile. Quaranta passi andrebbero bene.",
		"La prossima volta, una distanza educata, per favore. È tutto ciò che chiedo.",
		"Uno scontro a quaranta passi è una conversazione. Più vicino è solo maleducazione.",
	},
	["cls.hunter.victory.w06.026"] = {
		"rigira l'arma fra le mani, controllando che lo scontro non l'abbia danneggiata.",
		"fa scorrere uno sguardo attento lungo l'arma, come certi controllano un amico in cerca di ferite.",
		"prende la mira con l'arma verso nulla in particolare, per assicurarsi che tiri ancora dove guarda.",
	},
	["cls.hunter.victory.w06.027"] = {
		"Era bello grosso. Posso concedermi un po' di soddisfazione.",
		"Ci ha messo un bel po' a cadere, quello. Valeva ogni colpo.",
	},
	["cls.hunter.victory.w06.028"] = {
		"Era più forte di me. Distanza e pazienza hanno colmato la differenza. Ricordatelo.",
		"A rigor di logica, quello mi superava. La logica conta poco davanti a una buona linea di tiro.",
	},
	["cls.hunter.victory.w06.029"] = {
		"Stavolta resta giù. Chi ti ha fatto rialzare può cacciare da sé.",
		"Torna sotto terra. È il tuo posto.",
	},
	["cls.hunter.victory.w06.030"] = {
		"Rapido e pulito. È il minimo che devo a ciò che caccio.",
		"Mai più dolore di quanto ne serva alla caccia. Questa regola non la piego.",
		"Veloce, e non più crudele del necessario. È l'unico modo in cui lo faccio.",
	},
	["cls.hunter.victory.w06.031"] = {
		"Nessuno a cui raccontarlo. L'ha visto la natura, e la natura non chiacchiera.",
		"Solo io so quanto è andata bene. Basta così.",
	},
	["cls.hunter.victory.w06.032"] = {
		"solleva il viso verso l'aria e respira piano, leggendo cos'altro potrebbe trovarsi nei paraggi.",
		"saggia l'aria con un lungo respiro, come se il prossimo pericolo si potesse fiutare prima di vederlo.",
		"resta un momento con le narici dilatate, separando gli odori sollevati dallo scontro da quelli che c'erano già.",
	},
	["cls.hunter.victory.w06.033"] = {
		"Il cuore corre ancora. È la parte che non ammetterei mai che mi piace.",
		"Formicolio fino alla punta delle dita. Una buona caccia fa questo effetto.",
		"Tutti i sensi ancora spalancati. Ci vuole un po' a richiuderli, e non ho fretta.",
	},
	["cls.hunter.victory.w06.034"] = {
		"Giù. Bene. Allora, da che parte stavo andando?",
		"Ecco. Torniamo alle tracce.",
		"Bene. Dov'ero {g:rimasto|rimasta}? Ah, sì. Stavo seguendo qualcosa.",
	},
	["cls.hunter.victory.w06.035"] = {
		"Spalle giù. Mascella sciolta. È finita: fallo sapere anche al corpo.",
		"Rilassati. Ogni parte di me aspetta ancora il prossimo tiro.",
		"Sto ancora trattenendo il fiato. Lascialo andare. Ecco.",
	},
	["cls.hunter.victory.w06.036"] = {
		"Vorrei ringraziare la mia arma, il mio occhio e quel colpo fortunato.",
		"Il merito va alle mani ferme e a un bersaglio indulgente.",
		"Sinceramente? Metà abilità, metà un nemico negato a schivare.",
	},
]==])
