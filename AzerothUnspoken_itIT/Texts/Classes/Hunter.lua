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
	["cls.hunter.battle.w32.close.001"] = {
		"Da che parte sei più a tuo agio? No, non dirmelo. Fammelo vedere.",
		"Tutti hanno un lato buono. Mostrami il tuo, così mi metto dall'altro.",
	},
	["cls.hunter.battle.w32.close.002"] = {
		"Per chi si avvicina troppo ho un coltello apposta.",
		"Più vicino? Prego. C'è tutto un lato della mia cintura che ancora non conosci.",
		"Vieni pure ad appoggiarti. Al fianco porto il rimedio.",
	},
	["cls.hunter.battle.w32.close.003"] = {
		"Cos'è che vuoi, me o lo zaino? Lo zaino pesa di più.",
		"Se è per la carne secca, bastava chiedere. Non è nemmeno buona.",
	},
	["cls.hunter.battle.w32.close.004"] = {
		"Troppo vicino per mirare? Allora smetto di mirare e comincio a menare.",
		"Stammi addosso, e insieme alla mira metto via le buone maniere.",
	},
	["cls.hunter.battle.w32.close.005"] = {
		"Prova una finta, dai. Voglio vedere quanto è brutta.",
		"La finta è una bugia detta con le spalle. Raccontamene una.",
		"Se la prima mossa è per ingannarmi, almeno falla bene.",
	},
	["cls.hunter.battle.w32.close.006"] = {
		"A chi mi arriva sotto tengo da parte una gran botta. La vuoi tu?",
		"Un colpo pesante lo riservo sempre alle visite ravvicinate. Serviti.",
	},
	["cls.hunter.battle.w32.close.007"] = {
		"Ti darei la mano, ma le ho occupate tutte e due.",
		"Niente strette di mano, mi spiace. Le mie hanno altri progetti per te.",
	},
	["cls.hunter.battle.w32.close.008"] = {
		"Questo non è un duello. Io tiro calci.",
		"Qui nessuno segna i punti, quindi ti avviso una volta sola: uso le ginocchia.",
		"Se cercavi un incontro pulito, con le regole, hai sbagliato indirizzo.",
	},
	["cls.hunter.battle.w32.close.009"] = {
		"Continua a guardare laggiù. Ecco, proprio lì.",
		"Non badare a questa mano. L'altra è molto più interessante.",
	},
	["cls.hunter.battle.w32.close.010"] = {
		"Spingi quanto vuoi. Quando arriva il colpo, conto di essere altrove.",
		"Mettici tutto il tuo peso. Io mi scanso e te lo lascio portare.",
	},
	["cls.hunter.battle.w32.close.011"] = {
		"Dritto, a destra o a sinistra? Scegli. Io ne sto coprendo solo due.",
		"Davanti e un fianco li difendo. Indovina quale fianco, così ci divertiamo.",
	},
	["cls.hunter.battle.w32.close.012"] = {
		"Qualunque cosa tu stia per fare, falla più piano.",
		"Me lo rifaresti a metà velocità? Vorrei capire dove conviene colpire.",
	},
	["cls.hunter.battle.w32.close.013"] = {
		"Fammi vedere come ti giri. Nel girarsi sono tutti lenti.",
		"Provami a girare intorno. È la curva che mi interessa.",
	},
	["cls.hunter.battle.w32.close.014"] = {
		"Sfiorare non vale. Su questo non transigo.",
		"Mancami di un pelo o di un miglio, ti ringrazio lo stesso.",
	},
	["cls.hunter.battle.w32.close.015"] = {
		"Questo filo ha aperto tanto cuoio. Non fa lo schizzinoso.",
		"Il coltello è per le pelli e per il formaggio. Non farmi allungare la lista.",
	},
	["cls.hunter.battle.w32.close.016"] = {
		"Non pestarmi i piedi e io non pesto i tuoi, se ne hai.",
		"Guarda dove passi. Di piedi ho solo questi.",
	},
	["cls.hunter.battle.w32.close.017"] = {
		"Se tu arrivi più vicino, ci arrivo anch'io. Tienilo a mente.",
		"Quello che guadagni su di me lo guadagno io su di te. Pensaci.",
	},
	["cls.hunter.battle.w32.close.018"] = {
		"Un taglio basso, e camminerai come un tavolo con tre gambe.",
		"Per prima cosa ti rovino l'andatura. Il resto può prendersela comoda.",
	},
	["cls.hunter.battle.w32.close.019"] = {
		"Colpisci a vuoto, per favore. Ai colpi a vuoto rispondo in fretta.",
		"Il favore più grande che puoi farmi è colpire dov'ero un attimo fa.",
	},
	["cls.hunter.battle.w32.close.020"] = {
		"Se mi vedi cadere, credici fino in fondo. Mi faresti un piacere.",
		"Dovessi crollare all'improvviso, vai pure a disturbare qualcun altro.",
	},
	["cls.hunter.battle.w32.close.021"] = {
		"Che cosa tiene al coperto? Si comincia da lì.",
		"Tutti proteggono qualcosa senza volerlo. Trova la parte che mi tiene lontana.",
		"C'è sempre un lato che resta un po' indietro. Voglio sapere che cosa nasconde.",
	},
	["cls.hunter.battle.w32.close.022"] = {
		"Mi vuole {g:morto|morta} o solo lontano? Cambia tutto, sono due scontri diversi.",
		"Capire che cosa vuole: il posto, la mia pelle o solo l'ultima parola?",
	},
	["cls.hunter.battle.w32.close.023"] = {
		"Prima di buttarsi, tutto ha un piccolo intoppo. Aspetta l'intoppo.",
		"Cerca il momento in cui si raccoglie, in cui si abbassa appena. Poi non farti trovare.",
	},
	["cls.hunter.battle.w32.close.024"] = {
		"Se viene dritto, vai di sbieco.",
		"Chi si butta dritto vuole che io arretri dritto. Diamogli uno spigolo.",
	},
	["cls.hunter.battle.w32.close.025"] = {
		"Non parare. Spostati. Costa meno.",
		"Fermare un colpo col braccio vuol dire pagarlo. Meglio togliere il braccio.",
	},
	["cls.hunter.battle.w32.close.026"] = {
		"L'arma farebbe la sua figura anche come randello. Poi le chiederei scusa.",
		"Se serve, gli do addosso con il lato sbagliato di tutto quello che ho.",
	},
	["cls.hunter.battle.w32.close.027"] = {
		"Gomito, ginocchio, spalla, anca. Contali fra le armi.",
		"Con le mani occupate restano due gomiti, e ai gomiti non bada mai nessuno.",
	},
	["cls.hunter.battle.w32.close.028"] = {
		"Una volta è un caso. Se lo rifà uguale è un'abitudine, e mi torna utile.",
		"Aspetta che si ripeta. Si ripetono tutti.",
		"Due volte fanno una regola. Basta che la seconda mi passi accanto.",
	},
	["cls.hunter.battle.w32.close.029"] = {
		"E io che cosa gli sto mostrando? Da che parte pendo?",
		"Guardo sempre un punto prima di metterci il piede. Può averlo notato. Guarda altrove.",
		"La lettura vale nei due sensi. Meglio offrire una pagina vuota.",
	},
	["cls.hunter.battle.w32.close.030"] = {
		"Sa combattere, o sa soltanto vincere in fretta?",
		"In tanti sono bravi all'inizio. Vediamo com'è verso la metà.",
	},
	["cls.hunter.battle.w32.close.031"] = {
		"Dopo il colpo, non durante. È lì che c'è spazio.",
		"Ogni colpo va ritirato prima di darne un secondo. Quel momento è mio.",
	},
	["cls.hunter.battle.w32.close.032"] = {
		"Stagli di fianco, se ha un fianco. È davanti che alla gente succedono le cose.",
		"Qualunque sia il suo davanti, non voglio trovarmici.",
	},
	["cls.hunter.battle.w32.close.033"] = {
		"Con l'arma da mischia mi sento in scarpe altrui. Pazienza, si cammina.",
		"Da vicino mi piace meno. Nessuno però mi ha chiesto che cosa mi piace.",
	},
	["cls.hunter.battle.w32.close.034"] = {
		"Lascialo andare a vuoto e mordi subito. Il varco si chiude prima di quanto si apra.",
		"Schiva e colpisci, tutto insieme. Se mi fermo ad ammirarmi, ho sprecato tutto.",
	},
	["cls.hunter.battle.w32.close.035"] = {
		"inclina la testa e legge il nemico come una pagina, partendo dal fondo.",
		"squadra il nemico come si squadra un mulo alla fiera: da ogni lato, e senza commenti.",
	},
	["cls.hunter.battle.w32.close.036"] = {
		"toglie una spalla dalla traiettoria, e i piedi restano dov'erano.",
		"si mette di profilo, per offrire al nemico il meno possibile da colpire.",
	},
	["cls.hunter.battle.w32.close.037"] = {
		"fa uscire il coltello dal fodero di un dito appena, e lo lascia lì, in attesa.",
		"allenta il coltello col pollice, quel tanto che basta perché non s'incastri.",
	},
	["cls.hunter.battle.w32.close.038"] = {
		"risponde a ogni minimo gesto del nemico con uno uguale, in ritardo di mezzo battito.",
		"ripete l'ultima mossa del nemico con un piccolo cenno, come chi impara un ballo.",
	},
	["cls.hunter.battle.w32.close.039"] = {
		"si gira l'arma fra le mani, valutando come se la caverebbe da randello.",
		"cambia presa, finché a guardare il nemico è la parte più pesante dell'arma.",
	},
	["cls.hunter.battle.w32.close.040"] = {
		"si muove in cerchio, piano, con la stessa spalla sempre rivolta al nemico.",
		"descrive una curva lenta senza mai incrociare i passi, una spalla puntata sul nemico.",
	},
	["cls.hunter.battle.w32.close.041"] = {
		"cerca qualcosa con lo sguardo, la trova, e un angolo della bocca si muove.",
		"nota qualcosa nel nemico e, a giudicare dalla faccia, è una buona notizia.",
	},
	["cls.hunter.battle.w32.close.042"] = {
		"alza un gomito in guardia, mentre l'altra mano è già al lavoro più in basso.",
		"mette un avambraccio di traverso, come uno steccato, e dietro continua a fare.",
	},
	["cls.hunter.battle.w32.close.043"] = {
		"dà un colpo a vuoto con l'arma da mischia, per ricordarsi quanto pesa.",
		"fa fare all'arma da mischia un giro di prova, corto, poi uno più corto.",
	},
	["cls.hunter.battle.w32.close.044"] = {
		"raccoglie mento e gomiti, riducendosi a un pacchetto più piccolo.",
		"ritira tutto quello che sporge, come si fa passando da una porta affollata.",
	},
	["cls.hunter.battle.w32.close.045"] = {
		"mostra al nemico una mano vuota, e non ha fretta di mostrare l'altra.",
		"tiene un palmo aperto ben in fuori, dove è facile che attiri l'attenzione.",
	},
	["cls.hunter.battle.w32.close.046"] = {
		"oscilla all'indietro col busto, per capire quanto margine c'è.",
		"si piega di lato, poi un po' meno, provando quanto può essere piccola una schivata.",
		"si scansa da un colpo che forse non arriverà, e torna a raddrizzarsi.",
	},
	["cls.hunter.battle.w32.close.047"] = {
		"guarda in basso, dove il nemico si appoggia, e sceglie dove tagliare.",
		"abbassa l'arma da mischia all'altezza degli stinchi, con l'aria più innocente del mondo.",
	},
	["cls.hunter.battle.w32.close.048"] = {
		"finta a sinistra, ci ripensa, finta a destra.",
		"parte da un lato, si ferma, va dall'altro, come se il dubbio fosse voluto.",
	},
	["cls.hunter.battle.w32.close.049"] = {
		"Hai già deciso, vero? Si vede.",
		"Ecco, in questo momento hai deciso qualcosa. Me lo dici tu o tiro a indovinare?",
	},
	["cls.hunter.battle.w32.close.050"] = {
		"Non dovrei dirtelo, ma un lato lo lasci scoperto.",
		"Un consiglio gratis: copriti dall'altra parte. No, quella sbagliata.",
	},
	["cls.hunter.battle.w32.close.051"] = {
		"Vorresti vedermi indietreggiare. Guadagnatelo.",
		"Non contare sul fatto che io arretri ogni volta.",
	},
	["cls.hunter.battle.w32.close.052"] = {
		"Tocca lo zaino e ti faccio pagare il deposito.",
		"Giù le mani dallo zaino. Lì dentro so dov'è ogni cosa, più o meno.",
	},
	["cls.hunter.battle.w32.close.053"] = {
		"Il colpo era tutto lì, o ne tieni dietro un altro pezzo?",
		"Se cominci così, sono {g:curioso|curiosa} di vedere come pensi di finire.",
	},
	["cls.hunter.battle.w32.close.054"] = {
		"La manica gliela lascio. Le maniche si ricuciono.",
		"Prima la stoffa, poi la pelle, poi l'osso. In quest'ordine, e malvolentieri.",
	},
	["cls.hunter.battle.w32.close.055"] = {
		"C'è sempre una parte che si muove per prima. Scopri quale.",
		"Di solito è il mento, o una spalla. Con questo il segno me lo devo imparare.",
	},
	["cls.hunter.battle.w32.close.056"] = {
		"Anche una manciata di terra è un'arma. Ad avercela, la terra.",
		"Tutto quello che ho a portata di mano serve: una cinghia, una padella, la prima cosa per terra.",
		"Che cos'ho che non è un'arma ma farebbe male lo stesso?",
	},
	["cls.hunter.battle.w32.close.057"] = {
		"Si aspetta che io scappi. In effetti ci pensavo. Allora al passo.",
		"Scappare gli farebbe comodo. Almeno fallo di lato.",
	},
	["cls.hunter.battle.w32.close.058"] = {
		"Se bada solo all'arma, tanto meglio: il resto di me ha da fare.",
		"Finché l'arma attira tutta la sua attenzione, con i piedi faccio quello che voglio.",
	},
	["cls.hunter.battle.w32.close.059"] = {
		"Se mi supera la guardia, meglio stringere ancora di più. Lì sotto non c'è spazio per colpire.",
		"Più vicino di quanto gli piaccia: certe volte è il posto più sicuro.",
	},
	["cls.hunter.battle.w32.close.060"] = {
		"Da lontano me la cavo. Non è detto che mi lasci andare lontano.",
		"E se non riesco a staccarmelo di dosso? Restano due mani e un pessimo carattere.",
	},
	["cls.hunter.battle.w32.close.061"] = {
		"Passi piccoli, adesso. Quelli lunghi vengono dopo.",
		"I piedi sempre vicini a terra. Chi salta ha già scelto dove cadere.",
	},
	["cls.hunter.battle.w32.close.062"] = {
		"guarda il nemico come si guarda uno sconosciuto seduto al tavolo sbagliato.",
		"fissa a lungo il nemico, come si fissa un ospite arrivato con troppo anticipo.",
	},
	["cls.hunter.battle.w32.close.063"] = {
		"si mette un avambraccio davanti al petto: il primo colpo dovrà girarci intorno.",
		"mette l'arma di traverso: un cancello sottile, ma chiuso.",
	},
	["cls.hunter.battle.w32.close.064"] = {
		"Da vicino va benissimo. Ho qualcosa anche per il vicino.",
		"Fatti sotto, e scopri che cosa si porta a caccia oltre alla pazienza.",
	},
	["cls.hunter.battle.w32.close.065"] = {
		"Allora si gira in tondo. Quando ti viene il capogiro, dimmelo.",
		"Io giro, tu ti volti. Uno dei due si stuferà, e a me camminare piace.",
	},
	["cls.hunter.battle.w32.close.066"] = {
		"Non fare quell'aria soddisfatta. Per ora hai ottenuto solo la mia attenzione.",
		"Hai tutta la mia attenzione. C'è chi si è pentito per molto meno.",
	},
	["cls.hunter.battle.w32.close.067"] = {
		"Se vuoi solo passare, passa. Mi sposto perfino.",
		"Ce l'hai con me, o cerchi soltanto l'uscita? Posso farmi da parte.",
	},
	["cls.hunter.battle.w32.close.068"] = {
		"Forse vuole soltanto spazio. Forse. Intanto la mano resta sul coltello.",
		"L'ha cercato, questo scontro, o ci si è trovato in mezzo? Nel caso, siamo in due.",
	},
	["cls.hunter.battle.w32.close.069"] = {
		"Si va di gomito? Bene, so essere {g:sgarbato|sgarbata} anch'io.",
		"Di solito cedo il passo. Per te faccio un'eccezione.",
		"Spintona pure. Io rispondo, e ho i gomiti appuntiti.",
	},
	["cls.hunter.battle.w32.close.070"] = {
		"Interessante. Rifallo.",
		"E questa mossa dove l'hai presa? Su di te è sprecata.",
		"Non capisco se lo fai malissimo o benissimo. Fammi rivedere.",
	},
	["cls.hunter.battle.w32.close.071"] = {
		"Questo poco spazio è mio. Chi ci entra paga.",
		"Ho intorno un cerchio largo quanto il mio braccio. Chi ci mette piede si fa male.",
	},
	["cls.hunter.battle.w32.close.072"] = {
		"studia come sta insieme il nemico, come si studia un nodo prima di scioglierlo.",
		"lascia senza risposta la prima mossa del nemico, badando solo a com'è fatta.",
	},
	["cls.hunter.battle.w32.close.073"] = {
		"si sporge in avanti, dove chiunque avesse buon senso si tirerebbe indietro.",
		"si avvicina di mezzo passo, per ragioni tutte sue.",
	},
	["cls.hunter.battle.w32.close.074"] = {
		"Parte svelto e si ferma tardi, o il contrario? Mi basta sapere questo.",
		"Quanto ci mette a cambiare idea? Offrigli qualcosa di falso e conta.",
	},
	["cls.hunter.battle.w32.footing.001"] = {
		"Prima i piedi. Poi tocca a te.",
		"Un attimo che trovo dove appoggiarmi. Te ne pentirai.",
		"Piedi a posto, testa sgombra, tu davanti. In quest'ordine, e sono al primo punto.",
	},
	["cls.hunter.battle.w32.footing.002"] = {
		"Un muretto, in questo momento, lo pagherei bene.",
		"Se non trovo un riparo, vedrai come me la cavo senza.",
	},
	["cls.hunter.battle.w32.footing.003"] = {
		"La mia via d'uscita l'ho già scelta. E tu?",
		"Da uno di questi lati si esce. Quale sia, me lo tengo per me.",
		"Prima le uscite, poi i convenevoli.",
	},
	["cls.hunter.battle.w32.footing.004"] = {
		"Guarda dove vai. Io, dove sto, lo guardo eccome.",
		"Piano. Uno dei due finirà per inciampare, e a cadere io mi sono {g:allenato|allenata}.",
	},
	["cls.hunter.battle.w32.footing.005"] = {
		"Mi prendo l'appoggio peggiore. È scomodo anche per te.",
		"Il terreno buono prendilo tu. A me va bene quello ingrato, dove nessuno ama seguirmi.",
	},
	["cls.hunter.battle.w32.footing.006"] = {
		"Mira dove sto e colpirai dove stavo.",
		"Io, restare in un posto solo? Scordatelo.",
		"Non sono più dove hai guardato un attimo fa. Facci l'abitudine.",
	},
	["cls.hunter.battle.w32.footing.007"] = {
		"Tu di là, io di qua. Niente confusione.",
		"Resta da quel lato, così nessuno inciampa in nessuno.",
	},
	["cls.hunter.battle.w32.footing.008"] = {
		"Finché mi stai davanti, la posizione è ottima.",
		"Del muro alle spalle faccio a meno. Mi basta che alle spalle non ci sia tu.",
	},
	["cls.hunter.battle.w32.footing.009"] = {
		"Un po' di terreno te lo lascio. Il resto te lo devi guadagnare.",
		"Cedo terreno come un oste cede lo sconto: poco, e con dolore.",
	},
	["cls.hunter.battle.w32.footing.010"] = {
		"Un posto dove stare e qualcosa a cui tirare. Non chiedo molto.",
		"Due piedi in piano: al mondo non domando altro.",
		"Lo spazio per girarmi. È chiedere troppo?",
	},
	["cls.hunter.battle.w32.footing.011"] = {
		"In tondo, se ti va. Posso continuare un bel pezzo.",
		"Ti giro intorno finché non viene il capogiro a qualcuno.",
	},
	["cls.hunter.battle.w32.footing.012"] = {
		"Seguimi pure. Dove si va lo decido io.",
		"Vienimi dietro, prego. Il percorso l'ho studiato apposta.",
		"Se mi segui, tieni il passo. All'indietro vado più forte di quanto sembri.",
	},
	["cls.hunter.battle.w32.footing.013"] = {
		"Se cado, era previsto.",
		"Se inciampo, abbi la cortesia di guardare altrove.",
		"D'ora in poi ogni mio inciampo è strategia.",
	},
	["cls.hunter.battle.w32.footing.014"] = {
		"Non metterti fra me e l'uscita. Lì finisce la mia educazione.",
		"La strada del ritorno lasciamela libera. Lo chiedo una volta sola.",
	},
	["cls.hunter.battle.w32.footing.015"] = {
		"Può andare. Bello non è, ma può andare.",
		"Ho avuto posizioni peggiori. Adesso non me ne viene in mente nessuna, ma le ho avute.",
		"E sia, qui. Per fare gli schizzinosi ci vuole tempo.",
	},
	["cls.hunter.battle.w32.footing.016"] = {
		"Questo posto è mio. Almeno per adesso.",
		"Qui. Deciso. Da qui non mi sposto, a meno che non cambi idea.",
	},
	["cls.hunter.battle.w32.footing.017"] = {
		"Mettermi all'angolo? Ti servirebbero più angoli.",
		"Negli angoli ci guardo sempre. È così che non ci finisco.",
	},
	["cls.hunter.battle.w32.footing.018"] = {
		"La ritirata è studiata: adesso posso permettermi il coraggio.",
		"Per prima cosa penso a come andarmene. Dopo divento un leone.",
	},
	["cls.hunter.battle.w32.footing.019"] = {
		"Vorrei stare più in alto: su un sasso, un tavolo, i tuoi nervi.",
		"Qualcosa su cui salire non guasterebbe. Mi accontento di quel che ho sotto.",
	},
	["cls.hunter.battle.w32.footing.020"] = {
		"Vado a sinistra. Quando, indovinalo tu.",
		"A sinistra, direi. No, la tua sinistra. Lascia stare, guarda e basta.",
	},
	["cls.hunter.battle.w32.footing.021"] = {
		"Io sto dove voglio. Tu starai dove ti lascio stare.",
		"Dove pianto i piedi è affar mio. Dove finirai tu, pure.",
		"Il mio posto è questo. Se hai da ridire, vieni a discuterne.",
	},
	["cls.hunter.battle.w32.footing.022"] = {
		"Prenditi pure il terreno. Io sono un'altra cosa.",
		"Fammi arretrare di dieci passi e avrai vinto dieci passi. Nient'altro.",
	},
	["cls.hunter.battle.w32.footing.023"] = {
		"Se mi vedi a terra, non venire a controllare. O vieni, fai tu.",
		"Quando cado, prima di festeggiare conta fino a dieci.",
	},
	["cls.hunter.battle.w32.footing.024"] = {
		"Piedi miei, il lavoro lo conoscete. Datevi da fare.",
		"Via di qui, piedi pigri. Su, muoversi.",
	},
	["cls.hunter.battle.w32.footing.025"] = {
		"Cosa c'è di più spesso di me, nei paraggi? Cerca quello.",
		"Un riparo. Un palo, una cassa, un conoscente lento. Va bene tutto.",
		"Qualcosa dietro cui mettersi. E se non c'è, gambe svelte.",
	},
	["cls.hunter.battle.w32.footing.026"] = {
		"Dietro un riparo si sta bene e non si combina niente. Sporgersi.",
		"Un riparo nasconde me ai guai e i guai a me. Meglio non affezionarsi.",
	},
	["cls.hunter.battle.w32.footing.027"] = {
		"E dietro di me cosa c'è? Domanda da farsi un po' prima.",
		"Anche indietro è una direzione. Va controllata.",
	},
	["cls.hunter.battle.w32.footing.028"] = {
		"Meglio due vie d'uscita che una. Meglio una che la speranza.",
		"L'uscita va trovata prima che serva: dopo avrò da fare.",
		"A entrare son capaci tutti. È sull'uscire che conviene ragionare.",
	},
	["cls.hunter.battle.w32.footing.029"] = {
		"Via dai talloni. Da lì non si è mai scansato nessuno.",
		"Peso in avanti. Sui talloni si sta per chiacchierare.",
		"Un po' sporti in avanti. A cadere indietro non serve talento.",
	},
	["cls.hunter.battle.w32.footing.030"] = {
		"Via dal mezzo. Nel mezzo la roba arriva da ogni parte.",
		"Il centro è di tutti. Un bordo, invece, può essere solo mio.",
	},
	["cls.hunter.battle.w32.footing.031"] = {
		"Arretrare non costa niente, finché dietro il tallone non c'è qualcosa.",
		"Indietro va bene. Indietro senza guardare è come ci si ritrova seduti nel bel mezzo di uno scontro.",
	},
	["cls.hunter.battle.w32.footing.032"] = {
		"Di lato. Avanti e indietro se li aspettano tutti.",
		"Prova a scartare di fianco: è la direzione che nessuno mette in conto.",
	},
	["cls.hunter.battle.w32.footing.033"] = {
		"Se devo correre, correre dove? Via non è un posto.",
		"Di una fuga va scelto l'arrivo, prima della partenza.",
		"Correre è facile. È arrivare che vuole un piano.",
	},
	["cls.hunter.battle.w32.footing.034"] = {
		"Che posizione infelice. Ormai è la mia.",
		"Questo posto l'ho scelto in un batter d'occhio e adesso mi tocca abitarci.",
	},
	["cls.hunter.battle.w32.footing.035"] = {
		"Una buona posizione è quella da cui si può andar via.",
		"Bellissima posizione. Ne uscirei in fretta? No? Allora è una gabbia.",
	},
	["cls.hunter.battle.w32.footing.036"] = {
		"Piano, viscido, smosso? Chiedilo alle suole.",
		"Che cosa ho sotto i piedi? Da lì dipende quanto coraggio posso permettermi.",
		"Prima si sente il suolo. Ha rovinato piani migliori del mio.",
	},
	["cls.hunter.battle.w32.footing.037"] = {
		"I piedi non s'incrociano mai. Sul resto posso improvvisare.",
		"Gambe larghe, e che un piede non intralci l'altro. Il resto può essere un disastro.",
	},
	["cls.hunter.battle.w32.footing.038"] = {
		"C'è sempre qualcosa per terra che aspetta la mia caviglia. Dov'è?",
		"Laggiù qualcosa ha deciso di farmi inciampare. Vorrei conoscerlo prima.",
	},
	["cls.hunter.battle.w32.footing.039"] = {
		"In alto ci vogliono andare tutti. Ed è lì che tutti guardano.",
		"Stare in alto è un bene. Stare in basso, fuori dai pensieri altrui, a volte è meglio.",
	},
	["cls.hunter.battle.w32.footing.040"] = {
		"Il mio lato buono è l'altro. Gira, gira.",
		"Conviene che mi arrivi dalla parte migliore. Due passi per questo li spendo volentieri.",
	},
	["cls.hunter.battle.w32.footing.041"] = {
		"Arretrare in curva. Le linee dritte finiscono.",
		"Mai indietreggiare sempre dritto. Se pieghi un po', lo spazio dura di più.",
	},
	["cls.hunter.battle.w32.footing.042"] = {
		"manda avanti un piede a saggiare il suolo, e l'altro aspetta notizie.",
		"preme una suola a terra, la sposta appena, e solo allora ci si appoggia.",
		"batte due volte la punta del piede per terra, come chi bussa a una porta.",
	},
	["cls.hunter.battle.w32.footing.043"] = {
		"cerca a destra e a sinistra qualcosa dietro cui mettersi.",
		"con rapidi scatti della testa cerca un riparo, e intanto si arrangia senza.",
	},
	["cls.hunter.battle.w32.footing.044"] = {
		"trascina il tallone davanti a sé: una riga, più o meno.",
		"fa un piccolo segno con la punta del piede, come a dire che fin qui può bastare.",
	},
	["cls.hunter.battle.w32.footing.045"] = {
		"si abbassa di un dito sulle ginocchia e lì rimane.",
		"piega un poco le gambe, e di colpo sembra più difficile da spostare.",
	},
	["cls.hunter.battle.w32.footing.046"] = {
		"tasta col tallone dietro di sé e tiene a mente quello che trova.",
		"passa un piede all'indietro, a spazzar via quel che poteva esserci.",
	},
	["cls.hunter.battle.w32.footing.047"] = {
		"passa il peso da un piede all'altro finché non lo trova al posto giusto.",
		"dondola due volte dal tallone alla punta, in cerca del mezzo.",
	},
	["cls.hunter.battle.w32.footing.048"] = {
		"controlla dove potrebbe scappare, e poi non scappa.",
		"guarda da dove si esce, poi il nemico, poi per sicurezza da dove si esce.",
		"impara a memoria la via d'uscita con un solo sguardo.",
	},
	["cls.hunter.battle.w32.footing.049"] = {
		"procede di fianco, come un granchio con le idee chiare.",
		"si muove di traverso, senza avvicinarsi davvero e senza allontanarsi del tutto.",
	},
	["cls.hunter.battle.w32.footing.050"] = {
		"fa due passi corti dove ne bastava uno lungo.",
		"si sposta a passettini, così un piede non perde mai di vista l'altro.",
	},
	["cls.hunter.battle.w32.footing.051"] = {
		"punta il piede di dietro come chi blocca una porta.",
		"mette di sbieco il piede posteriore e ci si appoggia finché tiene.",
	},
	["cls.hunter.battle.w32.footing.052"] = {
		"stringe i gomiti al corpo e occupa un po' meno mondo.",
		"raccoglie spalle e braccia, finché di {g:lui|lei} in giro ne resta parecchio meno.",
	},
	["cls.hunter.battle.w32.footing.053"] = {
		"lascia il punto dove stava come se scottasse.",
		"cambia posto, e ha l'aria di chi si libera di un cattivo affare.",
	},
	["cls.hunter.battle.w32.footing.054"] = {
		"tiene l'esterno della curva: a girarsi ci pensi il nemico.",
		"percorre un lento semicerchio, l'arma in piano, senza premura di chiuderlo.",
	},
	["cls.hunter.battle.w32.footing.055"] = {
		"cede un passo, uno soltanto, e si ferma.",
		"concede un unico passo, con l'aria di aver saldato un debito.",
		"indietreggia una volta sola, e si vede che è una scelta.",
	},
	["cls.hunter.battle.w32.footing.056"] = {
		"muove appena l'arma a destra e a sinistra, per capire quanto spazio ha.",
		"allarga un istante i gomiti, e annuisce a quello che non hanno toccato.",
	},
	["cls.hunter.battle.w32.footing.057"] = {
		"si raddrizza dal basso: piedi, fianchi, spalle, arma.",
		"allinea il piede di dietro, la spalla e la mira, e li passa in rassegna uno per uno.",
	},
	["cls.hunter.battle.w32.footing.058"] = {
		"sceglie dove andrà a mettersi prima ancora di muoversi.",
		"adocchia un punto a qualche passo e gli fa un cenno, come a fissare un appuntamento.",
	},
	["cls.hunter.battle.w32.footing.059"] = {
		"pianta i piedi, ci riflette, e sposta il sinistro.",
		"è quasi {g:contento|contenta} della propria posizione. Quasi.",
		"sistema un piede, poi l'altro, poi ci ripensa e torna al primo.",
	},
	["cls.hunter.battle.w32.footing.060"] = {
		"prima si sposta e poi mira, senza dubbi sulla sequenza.",
		"trova la posizione, e solo a quel punto si ricorda di avere un'arma.",
	},
	["cls.hunter.battle.w32.footing.061"] = {
		"affretta i piedi e tiene ferma la testa, come chi porta una zuppa colma.",
		"dalla vita in giù corre, dalla vita in su non si muove.",
	},
	["cls.hunter.battle.w32.footing.062"] = {
		"si allontana un dito alla volta, con troppo garbo per chiamarla ritirata.",
		"guadagna un po' di spazio, poi un altro po', come un ospite che punta alla porta.",
	},
	["cls.hunter.battle.w32.nerve.001"] = {
		"Lo stomaco vota contro. Mozione respinta.",
		"Ecco lo stomaco che protesta. Reclamo ricevuto, e messo in fondo al cassetto.",
	},
	["cls.hunter.battle.w32.nerve.002"] = {
		"La paura sa di monete vecchie. Eccola, sotto la lingua.",
		"Sapore di ferro in bocca: dunque ho paura. Buono a sapersi, e adesso al lavoro.",
	},
	["cls.hunter.battle.w32.nerve.003"] = {
		"Sì, ho paura. Lavoro benissimo lo stesso.",
		"Paura? Un po'. Mi aiuta a far tornare i conti.",
		"Nessuno me l'ha chiesto, ma ho paura. A te, comunque, non servirà.",
	},
	["cls.hunter.battle.w32.nerve.004"] = {
		"piega le dita una per una, senza fretta, come chi paga un debito in monete.",
		"apre e chiude una mano, due volte, poi la lascia in pace.",
	},
	["cls.hunter.battle.w32.nerve.005"] = {
		"Ecco la fame che con la cena non c'entra. La conosco fin troppo bene.",
		"Una parte di me si è appena leccata le labbra. Preferisco non guardarla da vicino.",
	},
	["cls.hunter.battle.w32.nerve.006"] = {
		"A me andava benissimo che non succedesse niente.",
		"Un pezzetto di me sperava che finisse in nulla. Ai pezzetti tocca restare delusi.",
	},
	["cls.hunter.battle.w32.nerve.007"] = {
		"Avevo altri programmi. Noiosissimi. Già li rimpiango.",
		"Io ne farei a meno. Ecco, l'ho detto. Adesso facciamolo per bene.",
	},
	["cls.hunter.battle.w32.nerve.008"] = {
		"L'orgoglio dice: ne basta uno. Il buon senso dice: portane parecchi.",
		"L'orgoglio ha chiesto qualcosa di elegante. Il buon senso ha chiesto dov'è l'uscita.",
	},
	["cls.hunter.battle.w32.nerve.009"] = {
		"deglutisce una volta, e si vede; poi si mette in guardia come se niente fosse.",
		"si irrigidisce un po' troppo, come chi dentro ha qualcosa che corre.",
	},
	["cls.hunter.battle.w32.nerve.010"] = {
		"Perché mi sembra di rientrare a casa? Non dovrebbe.",
		"È il momento in cui sto meglio. Dovrei preoccuparmene, quando avrò un attimo.",
	},
	["cls.hunter.battle.w32.nerve.011"] = {
		"Non ci provo gusto. Un certo interesse, forse sì.",
		"Non è piacere, sia chiaro. Somiglia di più alla curiosità, se ti consola.",
	},
	["cls.hunter.battle.w32.nerve.012"] = {
		"Attenzione: mi sto divertendo, ed è lì che combino guai.",
		"Questo è un sorriso. In tasca, subito: i sorrisi hanno una pessima mira.",
	},
	["cls.hunter.battle.w32.nerve.013"] = {
		"Dubbio, puoi restare. Ma ti siedi in fondo e non apri bocca.",
		"A ogni dubbio concedo una frase. L'ha detta. Può accomodarsi fuori.",
	},
	["cls.hunter.battle.w32.nerve.014"] = {
		"È timore o è appetito? Da qui dentro bussano allo stesso modo.",
		"Nervi o voglia di cominciare: le ginocchia non sanno distinguerli.",
	},
	["cls.hunter.battle.w32.nerve.015"] = {
		"Pare che un attimo prima io mi zittisca. Ecco, mi sto zittendo.",
		"Dicono che quando conta smetto di parlare. Dammi un attimo e lo dimostro.",
	},
	["cls.hunter.battle.w32.nerve.016"] = {
		"mormora mezza frase e la lascia lì; al suo posto si serra la mascella.",
		"comincia a dire qualcosa, ci ripensa, e stringe le palpebre sulla mira.",
	},
	["cls.hunter.battle.w32.nerve.017"] = {
		"Nessuno pretende coraggio. Solo precisione.",
		"Il coraggio aspetti il suo turno. Prima passa la cautela.",
	},
	["cls.hunter.battle.w32.nerve.018"] = {
		"Le mani hanno già cominciato. Sarà meglio raggiungerle.",
		"Ma guarda, le mani sanno già che fare. Il resto di me sta ancora leggendo la domanda.",
	},
	["cls.hunter.battle.w32.nerve.019"] = {
		"Se mi trema la voce, affari suoi. La mira ha altri ordini.",
		"Voce malferma, mira salda. Meglio così che il contrario.",
	},
	["cls.hunter.battle.w32.nerve.020"] = {
		"Vorrei che tu fossi altrove. Vorrei esserci anch'io.",
		"Prima il dispiacere, poi la decisione. Tutti e due insieme non mi riescono.",
	},
	["cls.hunter.battle.w32.nerve.021"] = {
		"Se ti è sembrato che mi dispiacesse, è vero. La mira non cambia.",
		"C'è della pietà, se t'interessa. Ma sta dietro l'arma.",
	},
	["cls.hunter.battle.w32.nerve.022"] = {
		"Qualcosa in me ha sfilato il collare. Fino in fondo al cortile, e non oltre.",
		"Buona, fame mia. Mangerai, ma aspetti il piatto.",
	},
	["cls.hunter.battle.w32.nerve.023"] = {
		"lascia uscire mezzo sorriso, poi lo richiama dentro.",
		"mostra per un attimo l'orlo di un ghigno, sparito prima che qualcuno possa giurarci.",
	},
	["cls.hunter.battle.w32.nerve.024"] = {
		"Cuore, sei in anticipo. Qui nessuno sta ancora correndo.",
		"Il polso galoppa. Galoppi pure: a mirare sono io.",
	},
	["cls.hunter.battle.w32.nerve.025"] = {
		"Vorrei che sembrasse facile. Vedi di non farmi sfigurare.",
		"Qui c'è di mezzo la mia reputazione. È piccola, trattala con riguardo.",
	},
	["cls.hunter.battle.w32.nerve.026"] = {
		"Niente esibizioni. I punti li segno solo io, e baro.",
		"Il tiro a effetto è per chi può permettersi una figuraccia. Quello semplice, grazie.",
	},
	["cls.hunter.battle.w32.nerve.027"] = {
		"La paura prende male le misure. Quel che dice lei, lo dimezzo.",
		"Per i miei nervi è enorme, veloce e furioso. Una volta l'hanno detto anche di una siepe.",
	},
	["cls.hunter.battle.w32.nerve.028"] = {
		"Le mani sono ferme. Ho controllato due volte. Non chiedermi perché due.",
		"Mani ferme. Ho guardato. Poi ho riguardato, così, per compagnia.",
	},
	["cls.hunter.battle.w32.nerve.029"] = {
		"Se finisce bene, ricucio quella cinghia. Stavolta sul serio.",
		"Già a trattare con la fortuna? E che cosa mi resta che possa farle gola?",
	},
	["cls.hunter.battle.w32.nerve.030"] = {
		"Alla fuga ci ho pensato per bene. È per questo che posso restare.",
		"Andarsene è permesso. Ho controllato, e scelgo l'altra cosa.",
	},
	["cls.hunter.battle.w32.nerve.031"] = {
		"gonfia le guance, scuote la testa tra sé e si mette all'opera.",
		"sbuffa piano, come si fa prima di sollevare qualcosa di pesante.",
	},
	["cls.hunter.battle.w32.nerve.032"] = {
		"Mi preoccupa quanto mi riesca bene questa parte.",
		"La persona che sono a tavola è uscita un momento. Al banco c'è qualcuno di più freddo.",
		"Uno di questi giorni mi chiederò da dove viene tutta questa disinvoltura.",
	},
	["cls.hunter.battle.w32.nerve.033"] = {
		"Brutto momento. Mi ero appena {g:calmato|calmata}.",
		"Avevo un solo buon umore da spendere. Adesso va tutto a te.",
	},
	["cls.hunter.battle.w32.nerve.034"] = {
		"La rabbia vuole l'arma. La rabbia può tenermi il mantello.",
		"Il furore va tenuto a fiamma bassa. Nessuno accende un falò per cuocere un uovo.",
	},
	["cls.hunter.battle.w32.nerve.035"] = {
		"Faccia annoiata. Non c'è niente che confonda quanto uno sbadiglio.",
		"La faccia dice che era tutto previsto. Che splendida bugiarda, la faccia.",
	},
	["cls.hunter.battle.w32.nerve.036"] = {
		"Meno male, cominciavo a diventare prudente. Passa subito.",
		"Addio vita tranquilla. È stata bella, finché è durata.",
	},
	["cls.hunter.battle.w32.nerve.037"] = {
		"Una cosa sola di cui aver paura, invece di venti. È quasi un sollievo.",
		"La preoccupazione prima non aveva faccia. Adesso ce l'ha, e le si può mirare.",
	},
	["cls.hunter.battle.w32.nerve.038"] = {
		"ha per un istante lo sguardo di chi viene chiamato a tavola dopo un lungo digiuno.",
		"si passa la lingua sulle labbra secche, e lo sguardo si affila.",
	},
	["cls.hunter.battle.w32.nerve.039"] = {
		"Invidio chi ruggisce. A me verrebbe la tosse.",
		"Qui ci starebbe un grido di guerra. Me ne vengono tre, tutti ridicoli.",
	},
	["cls.hunter.battle.w32.nerve.040"] = {
		"Non montarti la testa. Ho paura anche delle oche.",
		"Mi fai paura. Anche le scale a pioli, eppure ci salgo.",
		"Mi spaventi un po' meno dello stufato a buon mercato. Solo un po'.",
	},
	["cls.hunter.battle.w32.nerve.041"] = {
		"Il litigio con la mia coscienza l'ho già fatto. Arrivi tardi.",
		"Andarmene? Ci ho riflettuto. La risposta ce l'hai davanti.",
	},
	["cls.hunter.battle.w32.nerve.042"] = {
		"Me ne ricorderò più a lungo di te. È la parte che pesa.",
		"Qualcuno si porterà dietro questo momento. Voglio essere io, con tutto il suo peso.",
	},
	["cls.hunter.battle.w32.nerve.043"] = {
		"Quel coraggio lo tenevo da parte per altro. Pazienza. Tieni.",
		"Attenzione a dove ti appoggi: quello è il mio ultimo nervo sano.",
		"Avevo in programma un'ora tranquilla. Una sola. Guarda com'è ridotta.",
	},
	["cls.hunter.battle.w32.nerve.044"] = {
		"Una parte di me ci prende gusto. Mi dispiace che tocchi a te conoscerla.",
		"Tengo qualcosa di affamato ben nascosto. Lo hai appena sentito muoversi.",
	},
	["cls.hunter.battle.w32.nerve.045"] = {
		"Devo dei soldi a troppa gente. Perdere non se ne parla.",
		"Ho una lista piena di cose a metà. Tu sarai quella finita.",
	},
	["cls.hunter.battle.w32.nerve.046"] = {
		"Di' una parola e abbasso l'arma. Te ne sarei riconoscente, davvero.",
		"Spero sempre che qualcuno ci ripensi. Potresti farlo tu.",
	},
	["cls.hunter.battle.w32.nerve.047"] = {
		"alza il mento di un dito, e il dubbio sembra scivolare via.",
		"scioglie i polsi con due scosse, come chi sta per mettersi a suonare.",
	},
	["cls.hunter.battle.w32.nerve.048"] = {
		"si asciuga una mano sulla coscia, poi controlla se qualcuno ci ha fatto caso.",
		"si strofina i palmi sui vestiti, prima uno e poi l'altro, con grande dignità.",
	},
	["cls.hunter.battle.w32.nerve.049"] = {
		"smette del tutto di battere le palpebre, e lo sguardo si fa poco gentile.",
		"abbassa appena la testa, e tutto il viso sembra raccogliersi negli occhi.",
	},
	["cls.hunter.battle.w32.nerve.050"] = {
		"chiude gli occhi il tempo di una parola, e li riapre più freddi.",
		"china appena il capo: una cortesia, o forse una scusa in anticipo.",
	},
	["cls.hunter.battle.w32.nerve.051"] = {
		"alza appena le spalle, come se qualcuno avesse chiesto se è una buona idea.",
		"alza gli occhi al cielo, come chi si era appena messo comodo.",
	},
	["cls.hunter.battle.w32.nerve.052"] = {
		"si morde l'interno della guancia, e ogni gesto perde la fretta.",
		"respira forte dal naso, due volte, finché anche la rabbia si mette a lavorare.",
	},
	["cls.hunter.battle.w32.nerve.053"] = {
		"accenna ad andarsene, ci pensa su, e invece resta.",
		"dà un'occhiata dove potrebbe esserci un'uscita, con garbo, come si saluta un conoscente.",
	},
	["cls.hunter.battle.w32.nerve.054"] = {
		"Panico, aspetta fuori. Se servi, ti chiamo.",
		"Una vocina dice di scappare. Ha una dizione impeccabile.",
	},
	["cls.hunter.battle.w32.nerve.055"] = {
		"Dentro di me, qualcosa più vecchio del mio nome ha aperto un occhio.",
		"Questa smania c'era prima di me. Io le presto soltanto le mani.",
	},
	["cls.hunter.battle.w32.nerve.056"] = {
		"E se la paura non fosse solo mia? Intanto mira. Poi ci penserò.",
		"Avrà avuto dei programmi. Li avevo anch'io. Inutile confrontarli adesso.",
	},
	["cls.hunter.battle.w32.nerve.057"] = {
		"Facciamo finta che sia il secondo scontro. Il primo mi rende {g:pignolo|pignola}.",
		"Che farebbe qualcuno di più coraggioso? Lo stesso, ma con meno giudizio.",
	},
	["cls.hunter.battle.w32.nerve.058"] = {
		"Ho detto di sì. Le ginocchia non sono state interpellate, ma il sì vale.",
		"Un sì detto con calma va mantenuto con i nervi tesi. Eccoci alla seconda metà.",
	},
	["cls.hunter.battle.w32.nerve.059"] = {
		"Erano i miei denti? Fa niente. Dove pensavi di cadere?",
		"Non badare al tremito. È entusiasmo, in gran parte.",
	},
	["cls.hunter.battle.w32.nerve.060"] = {
		"Non prometto di non avere paura. Prometto di restare qui.",
		"Con o senza coraggio, è da me che devi passare.",
		"La mia paura prendila pure. Il mio posto no.",
	},
	["cls.hunter.battle.w32.nerve.061"] = {
		"Se muoio adesso, il mio ultimo pensiero sarà stato per una zuppa.",
		"Niente ultimi pensieri solenni. A sopravvivere farei una figuraccia.",
	},
	["cls.hunter.battle.w32.nerve.062"] = {
		"Non badare al muso lungo. È così che mi concentro.",
		"Questa è la mia faccia cordiale. Quando penso, peggiora.",
	},
	["cls.hunter.battle.w32.nerve.063"] = {
		"Tutti questi anni, e lo stomaco mi va giù allo stesso modo.",
		"Uno penserebbe che gli anni guariscano i nervi. Gli hanno solo insegnato le buone maniere.",
	},
	["cls.hunter.battle.w32.nerve.064"] = {
		"Alla peggio mi stendo e sembro un cadavere. Ho un certo talento.",
		"Se va male, muoio apposta, e il broncio lo tengo dopo.",
	},
	["cls.hunter.battle.w32.nerve.065"] = {
		"Il mio buon senso è andato via. Dovrai accontentarti di me.",
		"La prudenza è arrivata fin qui e ha fatto dietrofront. Io no.",
		"Mi ci sono {g:convinto|convinta} da me. Quando voglio, ho una gran parlantina.",
	},
	["cls.hunter.battle.w32.nerve.066"] = {
		"Non ti odio. Ci ho provato, sarebbe stato più semplice.",
		"Se ti detestassi un po' di più mi aiuterebbe. Fa' qualcosa di sgarbato.",
	},
	["cls.hunter.battle.w32.nerve.067"] = {
		"Fa' che valga tutta questa tremarella.",
		"Mi sono {g:preso|presa} il disturbo di agitarmi. Non sprecarlo.",
		"Mi agito così solo per le cose serie. Prendilo come un complimento.",
	},
	["cls.hunter.battle.w32.nerve.068"] = {
		"Qualunque cosa io scopra di me adesso, la scopri anche tu.",
		"Vediamo di che pasta sono. Me lo chiedo da un pezzo.",
	},
	["cls.hunter.battle.w32.nerve.069"] = {
		"Se senti ridere, sono i nervi. I miei, quasi tutti.",
		"Perdona la risatina. Mi scappa anche ai funerali.",
	},
	["cls.hunter.battle.w32.nerve.070"] = {
		"elenca a mezza voce posti migliori dove stare, e li scarta tutti.",
		"muove le labbra su una parola che in taverna costerebbe la porta.",
	},
	["cls.hunter.battle.w32.nerve.071"] = {
		"ha un tremito in una mano; l'altra ci si chiude sopra, e passa.",
		"stringe i denti, e il tremore va a nascondersi dove non si vede.",
		"serra la mascella finché la paura non sa più da dove uscire.",
	},
	["cls.hunter.battle.w32.nerve.072"] = {
		"ha per un attimo l'aria di chi chiude casa prima di una lunga assenza.",
		"si passa una mano sul viso, e quello che resta è un viso più duro.",
	},
	["cls.hunter.battle.w32.nerve.073"] = {
		"fa un saltello sulle ginocchia, poi finge di saggiare il pavimento.",
		"si lascia scappare una nota allegra, poi la trasforma in un colpo di tosse.",
		"si frega le mani come chi si siede a un tavolo di carte.",
	},
	["cls.hunter.battle.w32.nerve.074"] = {
		"si dimentica di respirare, poi se ne ricorda di colpo.",
		"si accorge di trattenere il fiato, e lo lascia andare a rate.",
	},
	["cls.hunter.battle.w32.nerve.075"] = {
		"Io e la paura viaggiamo insieme. A fermarmi qui, però, sono solo io.",
		"La paura me la porto sempre dietro. Le piace guardare.",
		"La mia paura sta seduta su questa spalla. Parla forte, è un po' sorda.",
	},
	["cls.hunter.battle.w32.nerve.076"] = {
		"Qualcuno ha provato questo fremito davanti alla prima caverna. Dev'essere andata benino.",
		"Questo tremito è più vecchio dei tetti. Che tremi pure.",
		"Di mani che tremavano così ce ne sono state tante. Qualcuna ha fatto centro.",
	},
	["cls.hunter.battle.w32.nerve.077"] = {
		"apre la bocca per protestare, non trova con chi, e alza le spalle.",
		"sospira come chi si vede affidare una faccenda nel giorno di riposo.",
	},
	["cls.hunter.battle.w32.parley.001"] = {
		"Ti propongo questo: tu di là, io di qua, e poi ciascuno la racconta come gli pare.",
		"Vattene, e in ogni taverna giurerò che mettevi i brividi.",
	},
	["cls.hunter.battle.w32.parley.002"] = {
		"La prima offerta era la pace. La seconda è peggiore, e la terza te la sconsiglio.",
		"Era il prezzo migliore. Da adesso in poi si peggiora.",
		"Io non tratto sul prezzo. La pace è quella: prendere o lasciare.",
	},
	["cls.hunter.battle.w32.parley.003"] = {
		"C'è ancora modo di andarsene interi tutti e due. Approfittane.",
		"Torna indietro. Non ti verrò dietro, e non andrò a vantarmene.",
		"Non c'è bisogno che vinca nessuno. Va'.",
	},
	["cls.hunter.battle.w32.parley.004"] = {
		"Io con te non ho motivi di lite. Dovrai prestarmi i tuoi.",
		"Mi ricordi il motivo? No? Allora me ne invento uno io.",
	},
	["cls.hunter.battle.w32.parley.005"] = {
		"Ti avverto lealmente: quel che segue riguarda te e me, e della mia metà rispondo io.",
		"L'avviso l'hai avuto, chiaro e ad alta voce. Il mio dovere l'ho fatto.",
	},
	["cls.hunter.battle.w32.parley.006"] = {
		"Se ti manda qualcuno, doveva venire di persona.",
		"Chiunque ti mandi, torna a dirgli che non c'era nessuno.",
	},
	["cls.hunter.battle.w32.parley.007"] = {
		"Non ne ricavo nessuna gioia. Ci metterò cura, ed è tutto ciò che posso darti.",
		"Mi dispiace. Lo farò comunque come si deve.",
	},
	["cls.hunter.battle.w32.parley.008"] = {
		"Non farmi imparare le tue abitudini. Poi mi affeziono.",
		"Non ti chiedo chi sei. Dopo, finirei per pensarci.",
	},
	["cls.hunter.battle.w32.parley.009"] = {
		"Se è per i soldi, non ne ho. Se è per il rumore, quello ero io.",
		"C'è da pagare un pedaggio? Va sempre a finire che c'è un pedaggio.",
		"Se vuoi l'ultimo pezzo di formaggio, allora temo che sia guerra.",
	},
	["cls.hunter.battle.w32.parley.010"] = {
		"Che resti agli atti: io l'ho chiesto con gentilezza.",
		"Ho detto per favore. Nessuno potrà dire che non l'ho detto.",
	},
	["cls.hunter.battle.w32.parley.011"] = {
		"Io non ti dovevo niente, tu nemmeno a me. Peccato aprire un conto.",
		"Questa te la metto in conto.",
	},
	["cls.hunter.battle.w32.parley.012"] = {
		"E se me ne tornassi da dove arrivo? No? Valeva la pena chiedere.",
		"Esiste un modo in cui non cade nessuno? Vorrei quello.",
	},
	["cls.hunter.battle.w32.parley.013"] = {
		"Senza rancore. O con un rancore piccolo piccolo, diciamo.",
		"Niente di personale. Se poi lo diventa, ti avviso.",
	},
	["cls.hunter.battle.w32.parley.014"] = {
		"Con questo ti ho salutato. Il resto è lavoro.",
		"Permetti che mi presenti. Anzi no, risparmiamo tempo.",
	},
	["cls.hunter.battle.w32.parley.015"] = {
		"Mettiti giù quando vuoi. Non ti stimerò di meno.",
		"Non c'è vergogna a fermarsi. Se ci fosse, te lo direi.",
	},
	["cls.hunter.battle.w32.parley.016"] = {
		"Quanto mi costa farti diventare il problema di qualcun altro?",
		"Conosco un tale che si batterebbe volentieri con te. Te lo chiamo?",
	},
	["cls.hunter.battle.w32.parley.017"] = {
		"E uno. E due. Nessuno se ne va? Allora, aggiudicato.",
		"Ultima chiamata per chi preferisce stare altrove. Vale anche per me.",
	},
	["cls.hunter.battle.w32.parley.018"] = {
		"In tanti anni, nessuno ha mai detto di sì alla prima offerta.",
		"Questa proposta la faccio da anni. Continuo a farla. Chiamala educazione.",
	},
	["cls.hunter.battle.w32.parley.019"] = {
		"Tre possibilità: te ne vai, ti arrendi, oppure quella che ho in mano.",
		"Scegli. Vai, o non vai. Io mi adatto.",
		"Puoi ancora scegliere. Poi scelgo io.",
	},
	["cls.hunter.battle.w32.parley.020"] = {
		"Che sia rapido, che sia leale, e che sia finita.",
		"Torni a casa chi dei due vale di più. Mi farebbe piacere essere io.",
		"Qualunque sia la ragione, che finisca qui e non segua nessuno.",
	},
	["cls.hunter.battle.w32.parley.021"] = {
		"Detto tra me e te, tutto questo non mi piace per niente.",
		"Speravo di essere altrove. A dire il vero, ci spero tuttora.",
		"Se ti fermi, mi fermo anch'io. Te lo chiedo sul serio.",
	},
	["cls.hunter.battle.w32.parley.022"] = {
		"Qualcuno doveva pur parlare con buon senso. È stato un discorso breve.",
		"Con le parole ci ho provato. Chi racconterà la storia lo dica.",
		"Le chiacchiere sono finite, allora. Non avevano grandi speranze.",
	},
	["cls.hunter.battle.w32.parley.023"] = {
		"Potevi almeno bussare.",
		"Si riceve su appuntamento. Il tuo non mi risulta.",
		"Non sono in casa. Prova con la pazienza di qualcun altro.",
	},
	["cls.hunter.battle.w32.parley.024"] = {
		"Hai la mia parola: niente trucchi, oltre a quelli che mi servono.",
		"Mi batterò lealmente. Su cosa intendo per lealmente, preferirei sorvolare.",
	},
	["cls.hunter.battle.w32.parley.025"] = {
		"Giurerei di avergli appena chiesto scusa. Per abitudine.",
		"Perché dico per favore? Non ha mai funzionato, nemmeno una volta.",
	},
	["cls.hunter.battle.w32.parley.026"] = {
		"Prima fa' la proposta. Dopo mi farà bene averla fatta.",
		"Offri una via d'uscita, fosse anche solo per la mia pace.",
		"Chiedilo una volta. Costa una parola, e una parola ce l'ho.",
	},
	["cls.hunter.battle.w32.parley.027"] = {
		"I vecchi battitori dicono che al nemico non si dà mai il proprio nome. C'è mancato poco.",
		"C'è chi dice che un nome detto in battaglia ci rimane. Il mio me lo tengo.",
	},
	["cls.hunter.battle.w32.parley.028"] = {
		"Non promettere niente ad alta voce. Poi dovrebbe essere vero.",
		"Niente giuramenti solenni. Poi bisogna esserne all'altezza.",
	},
	["cls.hunter.battle.w32.parley.029"] = {
		"Capirà qualcosa di quel che dico? Fa lo stesso. Il tono serve a me.",
		"Sto cercando di farlo ragionare. Ad alta voce. Con gli esempi.",
	},
	["cls.hunter.battle.w32.parley.030"] = {
		"Ho offerto la pace e un po' ci speravo. Posa la speranza e prendi l'arma.",
		"Forse basta una parola in più. Manca sempre una parola, e non basta mai.",
	},
	["cls.hunter.battle.w32.parley.031"] = {
		"Il verdetto l'ho dato. Adesso tocca a me anche eseguirlo.",
		"Giudice, testimone e boia. È tanto lavoro per una persona sola.",
	},
	["cls.hunter.battle.w32.parley.032"] = {
		"si schiarisce la voce, come chi sta per proporre un brindisi.",
		"esordisce con un colpetto di tosse, molto a modo, e poi non dice niente.",
	},
	["cls.hunter.battle.w32.parley.033"] = {
		"saluta il nemico col cenno che si fa a un creditore venuto nel giorno giusto.",
		"scuote piano la testa, come un mercante che ascolta la prima offerta.",
		"guarda il nemico come uno scrivano guarda una macchia sulla pagina.",
	},
	["cls.hunter.battle.w32.parley.034"] = {
		"alza un dito, come se ci fosse ancora una cosetta da sbrigare prima.",
		"mostra il palmo al nemico, con garbo, come chi sta finendo una frase.",
	},
	["cls.hunter.battle.w32.parley.035"] = {
		"studia il nemico come un sarto senza metro, mormorando misure.",
		"piega la testa con un certo interesse, come davanti a un prezzo troppo bello per essere vero.",
	},
	["cls.hunter.battle.w32.parley.036"] = {
		"espone le sue condizioni con voce piatta, come leggendo un listino.",
		"conta le possibilità sulle dita, poi le richiude a una a una.",
	},
	["cls.hunter.battle.w32.parley.037"] = {
		"chiede scusa al nemico, muovendo appena le labbra.",
		"mormora qualche parola che somiglia a un addio detto in anticipo.",
	},
	["cls.hunter.battle.w32.parley.038"] = {
		"allarga un braccio di lato, offrendo al nemico la strada per andarsene.",
		"si fa da parte di mezzo passo, come chi tiene aperta una porta, e aspetta un attimo.",
	},
	["cls.hunter.battle.w32.parley.039"] = {
		"si tocca la fronte con due dita: un saluto, ma senza calore.",
		"china il capo, appena appena, senza mai perdere di vista il nemico.",
		"saluta il nemico con grave cortesia, come un avversario al tavolo da gioco.",
	},
	["cls.hunter.battle.w32.parley.040"] = {
		"fa una domanda al nemico, aspetta la risposta e sembra rimanerci male.",
		"lascia al nemico una pausa educata per rispondere, e la pausa resta lì.",
		"discute la faccenda col nemico, e fa tutte e due le voci.",
	},
	["cls.hunter.battle.w32.parley.041"] = {
		"guarda il nemico per un istante, come per chiedergli di ripensarci.",
		"si passa una mano sulla fronte, dice qualcosa di stanco e alza l'arma lo stesso.",
	},
	["cls.hunter.battle.w32.parley.042"] = {
		"Tocca a me parlare? Sui turni non ci si mette mai d'accordo.",
		"Tanto parlare, e mi sono {g:scordato|scordata} di dire il perché.",
		"Metà di quello che grido in battaglia, sotto giuramento lo negherei.",
	},
	["cls.hunter.battle.w32.range.001"] = {
		"Mettiamoci d'accordo sulla distanza. La scelgo io, e a te non piacerà.",
		"Per queste cose c'è una distanza giusta, e ti avverto che ho gusti difficili.",
		"Fra troppo vicino e troppo lontano c'è il mio posto. Con permesso, vado a prenderlo.",
	},
	["cls.hunter.battle.w32.range.002"] = {
		"Il punto dove stai mi serviva libero.",
		"Proprio lì, nei miei piani, non c'era nessuno.",
	},
	["cls.hunter.battle.w32.range.003"] = {
		"Avevo un piano in quattro parti. Vediamo quante me ne lasci.",
		"Sono quattro mosse in tutto, e mi stai già rovinando la seconda.",
		"Il piano ha quattro punti. Al quarto, tu hai smesso di darmi fastidio.",
	},
	["cls.hunter.battle.w32.range.004"] = {
		"Un colpo per capirti, uno per metterlo a frutto.",
		"Il primo è una domanda. Prima di mandarti il secondo voglio la risposta.",
		"Ne tiro uno solo per vedere come la prendi.",
	},
	["cls.hunter.battle.w32.range.005"] = {
		"Dritto verso di me, per favore. I furbi vanno a zigzag.",
		"Se vieni, vieni in linea retta: mi risparmi un sacco di conti.",
		"Niente giravolte. Muoviti come se ti si freddasse la cena.",
	},
	["cls.hunter.battle.w32.range.006"] = {
		"Non scappo: correggo le misure.",
		"Se faccio un passo indietro, non esultare. C'era un errore nei conti e lo sistemo.",
	},
	["cls.hunter.battle.w32.range.007"] = {
		"Potrei spendere dieci colpi per te. Ne ho messi in conto tre.",
		"Tre colpi. Che tu ne valga un quarto non me l'ha detto nessuno.",
		"Ti ho segnato per tre. Vedi di non far salire la spesa.",
	},
	["cls.hunter.battle.w32.range.008"] = {
		"Se va male ho un altro piano. È il primo, ma più in fretta.",
		"Il piano di riserva è uguale a quello vero, con più parolacce.",
		"Una seconda idea ce l'ho. Non costringermi a ricordarmela.",
	},
	["cls.hunter.battle.w32.range.009"] = {
		"Niente tiri da fiera. Quelli li tengo per chi applaude.",
		"Prima il lavoro semplice. Per quello bello ci vuole un pubblico pagante.",
	},
	["cls.hunter.battle.w32.range.010"] = {
		"Aspetta lì mentre cerco un'angolazione migliore. No? Come non detto.",
		"Ti chiederei di girarti un po' a sinistra, ma non mi sembri in vena di favori.",
	},
	["cls.hunter.battle.w32.range.011"] = {
		"Il centro è tuo. Io mi prendo tutto il bordo.",
		"Tieniti pure il mezzo, io lavoro meglio ai margini.",
	},
	["cls.hunter.battle.w32.range.012"] = {
		"Sto ancora scegliendo fra svelto e pulito. Non farmi pressione.",
		"Alla svelta o per bene? Dammi un attimo e te lo dico.",
	},
	["cls.hunter.battle.w32.range.013"] = {
		"Cambio di programma. In quello di prima stavi da un'altra parte.",
		"Lascia perdere quello che avevo in mente. L'hai rovinato, e così è meglio.",
		"Piano nuovo. Non chiedermi qual è, lo sto scoprendo adesso anch'io.",
	},
	["cls.hunter.battle.w32.range.014"] = {
		"Vuoi venire vicino? Si paga a passi.",
		"Lo spazio tra me e te è in vendita, e il prezzo lo faccio io.",
		"Per arrivare fino a me c'è un pedaggio. Non è mai piaciuto a nessuno.",
	},
	["cls.hunter.battle.w32.range.015"] = {
		"Un colpo lo tengo da parte. Sempre. A cosa serve non lo dico.",
		"L'ultimo resta con me. Chiamala scaramanzia.",
	},
	["cls.hunter.battle.w32.range.016"] = {
		"Prima lo spazio per girarti, poi la via d'uscita. Di te mi occupo alla fine.",
		"Comincio da quello che hai intorno e vado verso il centro.",
	},
	["cls.hunter.battle.w32.range.017"] = {
		"Può andare in tre modi. Io ne ho preparati due.",
		"Ho pensato a tutto, tranne a quello che stai per fare.",
	},
	["cls.hunter.battle.w32.range.018"] = {
		"Ti tolgo la fretta di dosso. Il resto può aspettare.",
		"Prima un pensiero per la tua velocità, poi uno per tutto quello che avanza.",
	},
	["cls.hunter.battle.w32.range.019"] = {
		"Fra me e te potrebbe esserci una trappola. Se non c'è, arriva.",
		"Occhio per terra: ho il vizio di lasciare in giro certe cose.",
	},
	["cls.hunter.battle.w32.range.020"] = {
		"Stammi troppo addosso e mi sfilo dal discorso. So come si fa.",
		"So lasciare uno scontro a metà e rientrarci da un punto migliore.",
	},
	["cls.hunter.battle.w32.range.021"] = {
		"Adesso piano. La parte svelta arriva dopo, tutta insieme.",
		"Il tiro più rapido lo tengo per la metà. All'inizio basta essere precisi.",
	},
	["cls.hunter.battle.w32.range.022"] = {
		"Un colpo, un motivo. Tengo i conti in ordine.",
		"Senza una scusa non tiro mai. Tu me ne hai date parecchie.",
	},
	["cls.hunter.battle.w32.range.023"] = {
		"Volevo cominciare dall'altro lato. E va bene, da questo.",
		"È il lato sbagliato, per me. Me lo faccio bastare finché non lo cambio.",
	},
	["cls.hunter.battle.w32.range.024"] = {
		"Inizio lento, fine svelta. A me piace così.",
		"Comincio con delicatezza. Poi mi passa.",
	},
	["cls.hunter.battle.w32.range.025"] = {
		"Dove voglio trovarmi a metà scontro? Ecco, ci vado subito.",
		"Inutile mettersi dove lo scontro è adesso. Meglio dove sta andando.",
		"Il posto che sarà buono fra dieci respiri adesso non sembra niente. Arrivarci in anticipo.",
	},
	["cls.hunter.battle.w32.range.026"] = {
		"Cosa prima, cosa dopo? L'ordine conta meno dell'averne uno.",
		"Prima quello che fa male o quello che intralcia? Scegli, e smetti di rimirare la domanda.",
		"In fila: scegliere, mirare, decidersi. I rimpianti al quarto posto.",
	},
	["cls.hunter.battle.w32.range.027"] = {
		"Il posto peggiore per tirare è a metà fra due piani.",
		"Un piano solo. Due mezzi, qui, non ne fanno uno intero.",
	},
	["cls.hunter.battle.w32.range.028"] = {
		"Stesso tiro, stesso risultato. Dopo il terzo, inventati altro.",
		"Se i primi tre non bastano, cambia qualcosa. Il quarto con la stessa idea è solo testardaggine.",
	},
	["cls.hunter.battle.w32.range.029"] = {
		"Quanto vicino è troppo vicino? Va deciso adesso, finché è solo un numero.",
		"Il limite lo fisso subito. Se viene passato, si cambia tutto.",
		"A quale passo smetto di tirare e mi sposto? Al quinto? Al quinto.",
	},
	["cls.hunter.battle.w32.range.030"] = {
		"Il tiro bello va tenuto in serbo. Si apre con quello onesto.",
		"All'inizio voglio quello sicuro, per quanto noioso.",
	},
	["cls.hunter.battle.w32.range.031"] = {
		"Tre colpi avanti. Oltre, sto solo raccontandomi storie.",
		"Dal quarto colpo in poi, ogni piano è una fiaba.",
	},
	["cls.hunter.battle.w32.range.032"] = {
		"Tirare, guardare. Tirare, guardare. La metà che salto è sempre la seconda.",
		"Fra un colpo e l'altro va lasciato un vuoto: è lì che capisco cosa sta succedendo.",
	},
	["cls.hunter.battle.w32.range.033"] = {
		"Il piano era buono quando l'ho fatto. Cioè due respiri fa.",
		"Bel piano. È durato quasi quanto ci ho messo a pensarlo.",
		"Addio a quell'idea. Sotto con la prossima.",
	},
	["cls.hunter.battle.w32.range.034"] = {
		"Da vicino si sbaglia meno, da lontano si rischia meno. Vorrei tutte e due le cose, grazie.",
		"Ogni passo baratta un po' di mira con un po' di pelle.",
		"La distanza migliore è quella che mi resta.",
	},
	["cls.hunter.battle.w32.range.035"] = {
		"Inutile rincorrerlo con la mira. Scegli un punto da cui deve passare.",
		"Si mira al posto. A portarci il bersaglio ci pensa il bersaglio.",
		"Prima arriva la mira, poi tutto il resto. I patti sono questi.",
	},
	["cls.hunter.battle.w32.range.036"] = {
		"Un'angolazione, una qualunque. Di fronte ci stia chi porta le piastre.",
		"L'ideale sarebbe di sbieco. In mancanza, di sorpresa. In mancanza, con le cattive maniere.",
		"Mai di petto, se esiste un altro modo di mettersi.",
	},
	["cls.hunter.battle.w32.range.037"] = {
		"La distanza in più non la paga nessuno.",
		"Il tiro lungo è per l'orgoglio. Per la cena basta quello medio.",
	},
	["cls.hunter.battle.w32.range.038"] = {
		"Partiamo dal peggio: mi è subito addosso. E allora? Allora gomiti.",
		"Mettiamo che mi arrivi addosso subito. Ecco, messo. Adesso il resto sembra facile.",
		"I piani servono per gli inizi brutti. Quelli belli si arrangiano da soli.",
	},
	["cls.hunter.battle.w32.range.039"] = {
		"Due tiri e cambio posto. È per il terzo che la gente si fa prendere.",
		"Da ogni posto, due colpi buoni. Poi il posto va a male.",
	},
	["cls.hunter.battle.w32.range.040"] = {
		"Se stessi dall'altra parte, dove andrei? Ecco, comincia a guardare lì.",
		"So cosa farei a me. Sarà il caso di provvedere.",
	},
	["cls.hunter.battle.w32.range.041"] = {
		"Metà adesso. L'altra metà per quando scoprirò di aver sbagliato.",
		"Tieni qualcosa in serbo. Chi dà tutto all'inizio arriva a metà con le mani vuote.",
	},
	["cls.hunter.battle.w32.range.042"] = {
		"Prima la velocità. Un problema lento è mezzo problema.",
		"Rallentarlo, pungerlo, poi mirare come si deve. Con ordine, per una volta.",
	},
	["cls.hunter.battle.w32.range.043"] = {
		"La trappola sotto i miei piedi, e poi via. Sembra sbagliato ogni volta.",
		"La metto dove sto, me ne vado, e che la trovi qualcun altro.",
	},
	["cls.hunter.battle.w32.range.044"] = {
		"socchiude un occhio, valuta, e arretra di mezzo passo.",
		"misura qualcosa nell'aria con lo sguardo stretto, poi si sposta di un nonnulla per correggerlo.",
		"soppesa il vicino e il lontano, e si sposta di un palmo.",
	},
	["cls.hunter.battle.w32.range.045"] = {
		"conta qualcosa a mezza voce, e il totale sembra di suo gusto.",
		"muove le labbra in un breve conto, arriva a tre e si ferma, come se bastasse.",
		"elenca tre cose su tre dita, poi le richiude.",
	},
	["cls.hunter.battle.w32.range.046"] = {
		"accenna a spostarsi a sinistra, ci ripensa e va a destra.",
		"parte da un lato, si ferma e prende l'altro, senza il minimo imbarazzo.",
		"a metà di un passo decide che sarà un passo diverso.",
	},
	["cls.hunter.battle.w32.range.047"] = {
		"gira al largo, con l'arma sempre rivolta verso l'interno del cerchio.",
		"invece di tagliare dritto prende la strada lunga, quella che passa intorno.",
	},
	["cls.hunter.battle.w32.range.048"] = {
		"ha la mira e non tira: l'angolazione non va.",
		"lascia passare un'occasione, poi la successiva, in attesa di qualcosa di più pulito.",
	},
	["cls.hunter.battle.w32.range.049"] = {
		"alza l'arma, la riabbassa di un dito e lì la lascia.",
		"porta la mira troppo in alto, se ne accorge e la corregge senza scomporsi.",
	},
	["cls.hunter.battle.w32.range.050"] = {
		"dedica un'occhiata al nemico e tre a quello che gli sta intorno.",
		"guarda il nemico, poi lo spazio accanto al nemico, e si sofferma di più sullo spazio.",
	},
	["cls.hunter.battle.w32.range.051"] = {
		"col pollice separa un colpo dal mucchio e lo lascia lì, per dopo.",
		"prima di pensare al resto delle munizioni ne mette in disparte una sola.",
	},
	["cls.hunter.battle.w32.range.052"] = {
		"per un istante non fa nulla, e lo fa apposta.",
		"impiega il momento iniziale soltanto a guardare, e pare considerarla una mossa.",
		"il primo istante lo spreca, o almeno così pare.",
	},
	["cls.hunter.battle.w32.range.053"] = {
		"annuisce verso due o tre punti, uno dopo l'altro, come per numerarli.",
		"indica col mento prima una direzione, poi la seguente, e le mette in fila.",
	},
	["cls.hunter.battle.w32.range.054"] = {
		"rinuncia a una posizione ottima per una appena migliore.",
		"abbandona il posto che aveva scelto senza degnarlo di uno sguardo.",
	},
	["cls.hunter.battle.w32.range.055"] = {
		"borbotta un numero, lo raddoppia e sospira.",
		"calcola quanti colpi ci vorranno, e prende il risultato come un'offesa personale.",
	},
	["cls.hunter.battle.w32.range.056"] = {
		"si mette di profilo, offrendo il meno possibile da colpire.",
		"ruota il busto finché da mirare resta poco più di una spalla.",
	},
	["cls.hunter.battle.w32.range.057"] = {
		"cambia idea con la mano già a metà strada.",
		"allunga le dita verso una cosa, la lascia lì e ne prende una diversa nello stesso gesto.",
	},
	["cls.hunter.battle.w32.range.058"] = {
		"valuta la distanza col pollice alzato.",
		"allunga il braccio e prende le proporzioni col pollice, poi si affretta a rimetterlo al lavoro.",
	},
	["cls.hunter.battle.w32.snag.001"] = {
		"strattona una cinghia che ha scelto proprio questo momento per scivolare.",
		"si tira su la cinghia con un colpo di spalla, poi con un secondo, e la guarda male.",
	},
	["cls.hunter.battle.w32.snag.002"] = {
		"pasticcia, riprende tutto al volo e va avanti come se fosse previsto.",
		"per poco non perde la presa sull'arma, e si guarda intorno per vedere chi se n'è accorto.",
	},
	["cls.hunter.battle.w32.snag.003"] = {
		"perde una delle munizioni, e ne cerca subito un'altra.",
		"guarda a terra la munizione che doveva aprire lo scontro, e decide di non chinarsi a raccoglierla.",
	},
	["cls.hunter.battle.w32.snag.004"] = {
		"fa un saltello e pesta il tallone, per farlo rientrare nello stivale.",
		"batte il piede due volte per sistemare uno stivale mezzo infilato, senza perdere di vista il nemico.",
	},
	["cls.hunter.battle.w32.snag.005"] = {
		"con una gomitata spinge lo zaino dietro il fianco.",
		"scosta lo zaino con un colpo d'anca, e dentro qualcosa protesta sferragliando.",
	},
	["cls.hunter.battle.w32.snag.006"] = {
		"si asciuga un palmo sul fianco, poi l'altro, e rinnova la presa.",
		"si passa le mani sulla prima stoffa che trova, e stringe l'arma più di prima.",
	},
	["cls.hunter.battle.w32.snag.007"] = {
		"borbotta qualcosa di breve e di poco gentile a una fibbia.",
		"discute un istante con una fibbia, e ha la peggio.",
		"rinuncia alla fibbia e chiude la cintura con un nodo di cui più tardi si pentirà.",
	},
	["cls.hunter.battle.w32.snag.008"] = {
		"strizza forte le palpebre, due volte, per mandar via un bruscolino.",
		"si strofina un occhio col dorso del polso; per ora basterà quell'altro.",
	},
	["cls.hunter.battle.w32.snag.009"] = {
		"infila la mano nella borsa e stringe soltanto la patta.",
		"fruga nella borsa, tira fuori un bottone, lo guarda, e torna a frugare più a fondo.",
	},
	["cls.hunter.battle.w32.snag.010"] = {
		"cerca il coltello, e lo trova a un palmo da dove dovrebbe stare.",
		"si tasta la cintura da un lato, poi dall'altro: il coltello, a quanto pare, sta di là.",
	},
	["cls.hunter.battle.w32.snag.011"] = {
		"inciampa di mezzo passo e lo fa diventare una specie di inchino.",
		"incespica nel nulla, si riprende, e al nulla lancia un'occhiataccia.",
	},
	["cls.hunter.battle.w32.snag.012"] = {
		"taglia coi denti un filo che pende dal polsino e lo sputa di lato.",
		"acchiappa con due dita un laccio che penzola e lo ficca via alla meglio.",
	},
	["cls.hunter.battle.w32.snag.013"] = {
		"lascia scivolare lo zaino da una spalla, pensa a cosa c'è dentro, e se lo rimette.",
		"fa per mollare lo zaino a terra, e poi non lo fa.",
	},
	["cls.hunter.battle.w32.snag.014"] = {
		"starnutisce, prende la mira, e chiede scusa a nessuno in particolare.",
		"trattiene uno starnuto con un dito sotto il naso e l'arma sotto il braccio.",
	},
	["cls.hunter.battle.w32.snag.015"] = {
		"lascia penzolare la cinghia allentata. Aspetterà il suo turno.",
		"dà un'occhiata a uno strappo nella manica, lo rimanda a dopo e rialza la testa.",
	},
	["cls.hunter.battle.w32.snag.016"] = {
		"fa tacere qualcosa che sferraglia appoggiandoci sopra un braccio.",
		"preme la mano su una borsa che tintinna, quando ormai non serve più a niente.",
	},
	["cls.hunter.battle.w32.snag.017"] = {
		"dà due colpetti con le nocche sull'arma, per scaramanzia.",
		"tocca in fretta qualcosa in tasca, come si fa con un portafortuna o con una chiave di scorta.",
	},
	["cls.hunter.battle.w32.snag.018"] = {
		"scuote una mano indolenzita e intanto si arrangia con l'altra.",
		"cambia mano, aggrotta la fronte, ricambia.",
	},
	["cls.hunter.battle.w32.snag.019"] = {
		"libera un gomito da una cinghia che ci si era attorcigliata, nessuno saprebbe dire come.",
		"si volta, e lo zaino si volta poco dopo.",
	},
	["cls.hunter.battle.w32.snag.020"] = {
		"Nessuno ha visto niente.",
		"Se qualcuno chiede, l'ho fatto apposta.",
		"Quello era un avvertimento. Ogni tanto me ne scappa uno.",
	},
	["cls.hunter.battle.w32.snag.021"] = {
		"Un attimo, la cinghia... No? Non si aspetta? Come non detto.",
		"Possiamo cominciare quando ho tirato fuori il braccio da qui? No, immaginavo.",
	},
	["cls.hunter.battle.w32.snag.022"] = {
		"La fibbia salta adesso. E quando, se no?",
		"Questa fibbia si comporta bene finché non arrivi tu.",
	},
	["cls.hunter.battle.w32.snag.023"] = {
		"Addio piano. Tanto non mi era mai piaciuto.",
		"Un piano c'era. Ci stai sopra.",
		"Avevo pensato a tutto. Dammi un momento, che lo ripenso da capo.",
	},
	["cls.hunter.battle.w32.snag.024"] = {
		"Fortuna, per una volta mettiti dalla mia.",
		"Se la fortuna passa da queste parti, io sto qui. Al solito posto.",
	},
	["cls.hunter.battle.w32.snag.025"] = {
		"Attenzione alla manica. È quella buona.",
		"Se la strappi, me la ricuci. Quei punti mi sono costati un sacco di dita bucate.",
	},
	["cls.hunter.battle.w32.snag.026"] = {
		"Chi l'ha fatto, questo zaino? Ah. Io.",
		"Quello che serve è tutto sul fondo. Chi è che fa gli zaini così? Io.",
	},
	["cls.hunter.battle.w32.snag.027"] = {
		"Se mi cade qualcosa dallo zaino, dopo torno a prenderlo.",
		"Tutto quello che perdo da qui alla fine resta roba mia. Intesi?",
	},
	["cls.hunter.battle.w32.snag.028"] = {
		"Mi è caduto. Poco male, ne ho degli altri.",
		"Quello era per te, ma ha preferito il pavimento.",
	},
	["cls.hunter.battle.w32.snag.029"] = {
		"Chi è che mi sta pestando la cinghia? Ah. Io.",
		"C'è qualcosa che mi trattiene. Temo che sia la mia cintura.",
	},
	["cls.hunter.battle.w32.snag.030"] = {
		"Se starnutisco, il prossimo colpo non vale.",
		"Un momento, mi viene da... no. Passato. Dicevo?",
	},
	["cls.hunter.battle.w32.snag.031"] = {
		"Qualcosa sferraglia. Credo proprio di essere io.",
		"Mi si sente arrivare da lontano, lo so. È il cucchiaio.",
	},
	["cls.hunter.battle.w32.snag.032"] = {
		"Mano sbagliata. Un attimo, che passo a quella giusta.",
		"Me la cavo anche con la sinistra. Solo che a lei non l'ho mai chiesto.",
	},
	["cls.hunter.battle.w32.snag.033"] = {
		"Un sassolino. Nello stivale. Adesso.",
		"Con te me la sbrigo. È il sasso nello stivale che mi preoccupa.",
	},
	["cls.hunter.battle.w32.snag.034"] = {
		"Scommetto una moneta che va meglio di come sembra.",
		"La sorte è in debito con me. Parecchio, se qualcuno tiene i conti.",
	},
	["cls.hunter.battle.w32.snag.035"] = {
		"Se si rompe qualcosa, userò i pezzi.",
		"Niente più cinghia, niente più piano. Le mani però le ho tutte e due.",
	},
	["cls.hunter.battle.w32.snag.036"] = {
		"Quella cinghia. L'avevo vista, e avevo detto dopo. Ecco, adesso è dopo.",
		"Tutti i lavoretti che ho rimandato sono venuti a vedere come me la cavo.",
	},
	["cls.hunter.battle.w32.snag.037"] = {
		"Le mie mani non ricordano più chi delle due fa cosa.",
		"Al posto delle dita ho una fila di cucchiai.",
	},
	["cls.hunter.battle.w32.snag.038"] = {
		"Mani sudate. Asciugare, stringere, imprecare: in quest'ordine.",
		"Perché le mani sudano proprio quando devono tenere? A chi è venuto in mente?",
	},
	["cls.hunter.battle.w32.snag.039"] = {
		"Mi è scrocchiato il ginocchio. Giurerei che c'è stata l'eco.",
		"Ogni mia giuntura ha qualcosa da dire, e ha deciso di dirlo adesso.",
	},
	["cls.hunter.battle.w32.snag.040"] = {
		"Non inciampare. Fra tutti i modi di finirla male, quello no.",
		"Perdere perché è più forte, pazienza. Perdere per un laccio mio, questo no.",
	},
	["cls.hunter.battle.w32.snag.041"] = {
		"La fortuna è qui in giro. Non guardarla in faccia.",
		"I giocatori dicono che ringraziare la fortuna in anticipo la offende. Quindi bocca chiusa.",
	},
	["cls.hunter.battle.w32.snag.042"] = {
		"Se afferra lo zaino, lo zaino si molla. Tranne il formaggio.",
		"Gli lascio lo zaino e tengo la pelle. Di zaini ne vendono ovunque.",
	},
	["cls.hunter.battle.w32.snag.043"] = {
		"Una cosa è già andata storta. Bene, quella è sistemata.",
		"Nessuno scontro segue il piano. Meglio che scivoli subito, finché c'è tempo di rimediare.",
	},
	["cls.hunter.battle.w32.snag.044"] = {
		"Ho messo il coltello dal lato sbagliato. Adesso vallo a prendere.",
		"Mano destra, fianco sinistro. Chi porta un coltello così? Chi si veste in fretta: io.",
	},
	["cls.hunter.battle.w32.snag.045"] = {
		"Usa quel che resta. Qualcosa resta sempre.",
		"Così non funziona. E allora come? In fretta: come?",
	},
	["cls.hunter.battle.w32.snag.046"] = {
		"Ho qualcosa in un occhio. Va be', tanto lavorava quasi solo l'altro.",
		"Un granello da niente, e mezzo scontro è diventato una macchia.",
	},
	["cls.hunter.battle.w32.snag.047"] = {
		"Perché in questa borsa c'è un amo da pesca?",
		"Borsa sbagliata. Borsa sbagliata. Briciole. Borsa sbagliata.",
		"Un bottone, dello spago, mezzo biscotto. Le munizioni saranno pure qui dentro.",
	},
	["cls.hunter.battle.w32.snag.048"] = {
		"Un errore lo paghi davvero solo se ti fermi a guardarlo.",
		"Mi è sfuggito? Resti per terra. Pensa a quello che hai davanti.",
	},
	["cls.hunter.battle.w32.snag.049"] = {
		"Troppi strati addosso. O troppo pochi. Mai quelli giusti per menar le mani.",
		"Mi sono {g:vestito|vestita} per camminare. Che ci fosse da schivare non l'ha detto nessuno.",
	},
	["cls.hunter.battle.w32.snag.050"] = {
		"tira coi denti un gancio incastrato, e il sapore non sembra dei migliori.",
		"ha una cinghia fra i denti, l'arma in tutte e due le mani, e parecchie cose non dette.",
	},
	["cls.hunter.battle.w32.snag.051"] = {
		"afferra la prima cosa che trova, la soppesa, e guarda il nemico con rinnovato interesse.",
		"prova a fare una fionda con una cinghia, la guarda, scuote la testa.",
		"si avvolge una cinghia di scorta intorno al braccio, e pare che possa bastare.",
	},
	["cls.hunter.battle.w32.snag.052"] = {
		"prende la mira, si acciglia, raddrizza qualcosa, e la riprende.",
		"si accorge da che parte sta tenendo l'arma, e rimedia senza commentare.",
	},
	["cls.hunter.battle.w32.snag.053"] = {
		"A te sembra dritta, la mira? Già, a chi lo chiedo.",
		"C'è qualcosa di storto: o la mira o tu. Nel dubbio correggo tutte e due le cose.",
	},
	["cls.hunter.battle.w32.snag.054"] = {
		"Ti dispiace? Avevo qualcosa in bocca.",
		"Fammi prima mandar giù. Con la bocca piena di pane si combatte male.",
	},
	["cls.hunter.battle.w32.snag.055"] = {
		"Il portafortuna è nell'altra tasca. Dovrai accontentarti di me senza.",
		"Il mio bottone portafortuna si è staccato. Traine le conclusioni che vuoi.",
	},
	["cls.hunter.battle.w32.snag.056"] = {
		"Mi si è addormentata una gamba. Il resto è sveglissimo, garantito.",
		"Un crampo. Se proprio devi colpire, colpisci quella gamba: tanto non la sento.",
	},
	["cls.hunter.battle.w32.snag.057"] = {
		"I nodi tengono finché non servono. Qualcuno dovrebbe indagare.",
		"Con che cosa lo tengo insieme? Spago, cera, sputo, buone intenzioni?",
		"Conosco undici nodi, e ho usato quello che scivola.",
	},
	["cls.hunter.battle.w32.still.001"] = {
		"Dietro le costole si è chiusa una porta. Io sto dal lato silenzioso.",
		"Quello scatto dentro è il chiavistello. Il chiasso resta di là.",
	},
	["cls.hunter.battle.w32.still.002"] = {
		"Ma i pesci dormono? Proprio adesso mi viene da chiederlo.",
		"Come dorme un pesce, senza palpebre? No. Dopo. La mira.",
		"Qualcuno saprà pure se i pesci dormono. Lo chiederò, se ci sarà un dopo.",
	},
	["cls.hunter.battle.w32.still.003"] = {
		"Avrò chiuso lo zaino? Bel momento per pensarci.",
		"Lo zaino. L'ho allacciato, lo zaino? No, un momento: prima il nemico, poi le fibbie.",
	},
	["cls.hunter.battle.w32.still.004"] = {
		"Ginepro! Ecco la parola che cercavo. Tempismo magnifico, testa mia.",
		"Quel nome che non ricordavo mi è appena tornato. Naturalmente. Adesso.",
	},
	["cls.hunter.battle.w32.still.005"] = {
		"tocca col pollice la punta di ogni dito, muovendo appena le labbra.",
		"si batte due dita sul petto, una volta sola, come chi bussa prima di entrare.",
		"si preme una nocca sulla fronte, un istante, poi lascia cadere la mano.",
	},
	["cls.hunter.battle.w32.still.006"] = {
		"Prima la parola. Una sola, detta piano, e quale sia è affar mio.",
		"La solita parola, sottovoce. Se qualcuno la sapesse, smetterebbe di funzionare.",
	},
	["cls.hunter.battle.w32.still.007"] = {
		"Un attimo, prima devo dirmi una cosa. Ecco. Fatto.",
		"Scusa, ho una piccola abitudine da sbrigare. Ecco. Dicevi?",
	},
	["cls.hunter.battle.w32.still.008"] = {
		"I cacciatori di pelli dicono che sbadigliare porti bene. Non mi viene.",
		"Tra gli scuoiatori si crede che vinca chi sbadiglia per primo. Provaci, con il polso che corre.",
	},
	["cls.hunter.battle.w32.still.009"] = {
		"Tra decidere e fare c'è un'isoletta piatta. Ci sto sopra adesso.",
		"Tutto è scelto e niente è fatto. In questa fessura potrei abitarci.",
		"Qui dentro nessuno può mettermi fretta. È largo mezzo istante, ma è mio.",
	},
	["cls.hunter.battle.w32.still.010"] = {
		"C'è tanta quiete, qui dentro, che sento il sangue sbrigare le sue faccende.",
		"In testa ho il ronzio di una giara vuota. Bene. Vuota è come la volevo.",
	},
	["cls.hunter.battle.w32.still.011"] = {
		"Sono in pace. È questo che mi preoccupa.",
		"Dov'è finita la paura? L'avevo in mano un attimo fa. Detesto perdere le cose.",
	},
	["cls.hunter.battle.w32.still.012"] = {
		"Un po' di quiete. Sto ascoltando qualcosa, e sono io.",
		"Piano, per favore. Sto cercando di sentirmi non pensare.",
	},
	["cls.hunter.battle.w32.still.013"] = {
		"abbassa le spalle di un dito, e con loro si abbassa tutto il resto.",
		"sembra calare un poco, come un sasso che trova il fondo, e lì rimane.",
	},
	["cls.hunter.battle.w32.still.014"] = {
		"canticchiava a bocca chiusa; il motivo si ferma a metà e lì resta.",
		"lascia spegnere una nota a mezza voce, come se qualcuno ci avesse posato sopra la mano.",
	},
	["cls.hunter.battle.w32.still.015"] = {
		"batte le palpebre una volta, piano, come chi chiude un libro.",
		"svuota il viso di tutto, tranne che dell'attenzione.",
		"guarda il nemico come un muratore guarda un muro da buttare giù.",
	},
	["cls.hunter.battle.w32.still.016"] = {
		"si inumidisce il pollice e lo passa su un punto consumato dell'arma.",
		"posa due dita sull'arma per un istante, come a chiederle il permesso.",
		"batte due colpetti leggeri sull'arma, come alla porta di un vicino.",
	},
	["cls.hunter.battle.w32.still.017"] = {
		"si blocca, aggrotta la fronte, sembra ricordarsi di tutt'altro e rimanda a dopo.",
		"ha per un attimo l'espressione di chi ha lasciato una pentola sul fuoco.",
	},
	["cls.hunter.battle.w32.still.018"] = {
		"Scusa, pensavo alla minestra. Ecco, adesso ti ascolto.",
		"Mi è appena venuto in mente cosa dovevo comprare al mercato. Fa niente. Prima tu.",
	},
	["cls.hunter.battle.w32.still.019"] = {
		"Non sono in collera. Forse per te è peggio.",
		"Da me niente urla. Finiscono per rovinare la mira.",
		"Noterai che non ho alzato la voce. Non mi servirà.",
	},
	["cls.hunter.battle.w32.still.020"] = {
		"Occhi, mani, piedi. Presenti. Sangue freddo? Presente. Bene.",
		"Facciamo l'appello. Mani, ci sono. Piedi, ci sono. Coraggio, in ritardo ma in arrivo.",
	},
	["cls.hunter.battle.w32.still.021"] = {
		"Cinque, quattro... no, può bastare.",
		"Volevo contare fino a dieci. Tre mi sembra più che sufficiente.",
	},
	["cls.hunter.battle.w32.still.022"] = {
		"È come attraversare una stanza con una scodella colma. Finché non la poso, il resto non esiste.",
		"Un momento pieno fino all'orlo. Portalo senza versarlo.",
	},
	["cls.hunter.battle.w32.still.023"] = {
		"Quella canzonaccia da taverna, adesso? Quella della capra? Fuori, fuori.",
		"Ho in testa un motivetto, ed è troppo allegro per l'occasione.",
		"E va bene, tirerò a tempo con la canzoncina. Tanto non se ne va.",
	},
	["cls.hunter.battle.w32.still.024"] = {
		"inspira piano dal naso, come chi sente odore di pane oltre un muro.",
		"lascia uscire un respiro lungo, e il prossimo non lo chiama subito.",
	},
	["cls.hunter.battle.w32.still.025"] = {
		"Un attimo di silenzio per chi perde. Ecco. Ora posso cominciare.",
		"Prima di uno scontro tengo un respiro di silenzio. Se vuoi, ce n'è anche per te.",
	},
	["cls.hunter.battle.w32.still.026"] = {
		"Tutto è fin troppo nitido. Potrei contare i graffi che ho sulle unghie.",
		"Strano, che cosa si accende adesso: una cucitura, un bottone, una briciola sulla manica.",
	},
	["cls.hunter.battle.w32.still.027"] = {
		"Le preoccupazioni sono finite. Resta solo il lavoro.",
		"Ho tremato in anticipo, così mi sono {g:tolto|tolta} il pensiero.",
	},
	["cls.hunter.battle.w32.still.028"] = {
		"tace con tutto il corpo, non solo con la bocca.",
		"volge al nemico tutta la propria attenzione, e quasi la si sente arrivare.",
	},
	["cls.hunter.battle.w32.still.029"] = {
		"Il formaggio. Ne avevo un pezzo, in un panno. Dov'è finito quel formaggio?",
		"Quanto dura il formaggio in uno zaino? Ho il presentimento che lo scoprirò.",
	},
	["cls.hunter.battle.w32.still.030"] = {
		"Che strana cortesia, questa pausa. Come se la fine aspettasse fuori.",
		"Finora non si è perso niente. Ci faccio sempre caso, e non serve mai.",
	},
	["cls.hunter.battle.w32.still.031"] = {
		"inclina la testa, come se allo scontro mancasse una parola.",
		"osserva il nemico col blando interesse di chi legge un avviso su una porta.",
		"socchiude gli occhi, come un sarto che indovina una taglia.",
	},
	["cls.hunter.battle.w32.still.032"] = {
		"sussurra qualcosa di breve, più un'abitudine che una preghiera.",
		"muove le labbra senza un suono, e la risposta sembra andar bene.",
		"mormora una parola verso il basso, al suolo o ai propri piedi.",
	},
	["cls.hunter.battle.w32.still.033"] = {
		"non fa un solo gesto di troppo, e forse ne fa qualcuno di meno.",
		"si muove come se l'aria intorno fosse colma e non andasse versata.",
		"rallenta, stranamente, proprio quando chiunque altro correrebbe.",
	},
	["cls.hunter.battle.w32.still.034"] = {
		"si toglie con gran cura un granello dalla manica, poi passa al resto.",
		"si raddrizza un polsino, come se dopo ci fosse un'ispezione.",
		"liscia una piega che nessun altro avrebbe notato, poi alza lo sguardo.",
	},
	["cls.hunter.battle.w32.still.035"] = {
		"guarda per un istante oltre il nemico, nel vuoto, e torna da molto lontano.",
		"ha lo sguardo assente di chi fa una somma a mente; poi la somma è fatta.",
	},
	["cls.hunter.battle.w32.still.036"] = {
		"sbadiglia, figurarsi, e subito dopo è {g:tutto|tutta} attenzione.",
		"piega il collo da una parte e dall'altra, piano, e la quiete si posa.",
	},
	["cls.hunter.battle.w32.still.037"] = {
		"lascia passare un respiro intero che poteva servire ad altro.",
		"fa un solo cenno col capo, a nessuno, come si chiude un affare.",
	},
	["cls.hunter.battle.w32.still.038"] = {
		"Ti offrirei una sedia, ma in piedi ragiono meglio.",
		"Da parte mia nessuna fretta. Dovevo solo agitarmi, e ho finito.",
		"Vediamo di restare calmi. Comincio io. Ecco, fatto.",
	},
	["cls.hunter.battle.w32.still.039"] = {
		"C'è una gran quiete, dove sto io. Dovresti provare.",
		"Tutto il rumore è tuo. Il mio l'ho lasciato sulla porta.",
		"In questo momento, nella mia testa ti piacerebbe. C'è un sacco di posto.",
	},
	["cls.hunter.battle.w32.still.040"] = {
		"Una domanda, prima che cominci il chiasso. Dove finiscono i cucchiai?",
		"Cosa fa rima con fegato? Niente? Allora non mi sei di nessun aiuto.",
		"Dopo, ricordami di comprare gli aghi. Se sei in grado, s'intende.",
	},
	["cls.hunter.battle.w32.still.041"] = {
		"Un colpetto all'arma per fortuna. Uno per educazione. Si può fare.",
		"L'arma la tocco sempre due volte, prima. Non ridere: sono qui, no?",
		"I vecchi cacciatori dicono di ringraziare lo scontro prima che cominci. Dunque, grazie.",
	},
	["cls.hunter.battle.w32.still.042"] = {
		"Ecco. In testa non ho più nient'altro che te.",
		"Tutta la mia attenzione. La dedico a pochi. Non piace a nessuno.",
		"Ho smesso di pensare alla cena. Fossi in te, lo prenderei sul serio.",
	},
	["cls.hunter.battle.w32.still.043"] = {
		"C'è sempre un momento in cui si potrebbe evitare. Era quello.",
		"L'hai sentita, quella pausa? Era una scelta, e valeva per tutti e due.",
	},
	["cls.hunter.battle.w32.still.044"] = {
		"Avevo una frase saggia da dire. Sparita. Cominciamo e basta.",
		"Aspetta, mi ero {g:preparato|preparata} una battuta. No. Persa.",
	},
	["cls.hunter.battle.w32.still.045"] = {
		"Meno. Meno presa, meno cipiglio, meno io. Così.",
		"Sciogli la lingua, i piedi, la fronte. Che strani posti per nascondere uno scontro.",
	},
	["cls.hunter.battle.w32.still.046"] = {
		"Un pensiero bussa. Chiunque sia, lasci un biglietto.",
		"Tutte le idee che cercavo da giorni sono venute a guardare. Sedute, e zitte.",
	},
	["cls.hunter.battle.w32.still.047"] = {
		"conta qualcosa sottovoce, perde il conto e comincia lo stesso.",
		"chiude fuori l'ultimo rumore con un lieve cipiglio, come si accosta un'imposta.",
		"esita, e riesce a far passare l'esitazione per buona educazione.",
	},
	["cls.hunter.battle.w32.still.048"] = {
		"Niente fretta: ho quasi smesso di avere paura.",
		"Quasi in pace. Quasi. Ecco, meglio di così non viene.",
	},
	["cls.hunter.battle.w32.taunt.001"] = {
		"Pare sia scortese tirare addosso a chi parla. Quindi parla pure, ti prego.",
		"Di' pure qualcosa. Non vorrei mai interrompere.",
	},
	["cls.hunter.battle.w32.taunt.002"] = {
		"Avevo pronto un discorso, e pure bello. Adesso mi hai fatto perdere il filo.",
		"Era previsto un discorso. Consideralo un pericolo scampato.",
	},
	["cls.hunter.battle.w32.taunt.003"] = {
		"Per questo non alzerò la voce. Non servirà.",
		"Ascolta bene, perché lo dico piano e lo dico una volta sola.",
	},
	["cls.hunter.battle.w32.taunt.004"] = {
		"Mi hanno inseguito le oche, una volta. Hai un esempio molto alto da seguire.",
		"Spavento, tu? Lo spavento è un'oca arrabbiata. Tu sei solo in mezzo.",
	},
	["cls.hunter.battle.w32.taunt.005"] = {
		"Attenzione allo zaino, quando cadi. Dentro ci sono le uova.",
		"Se proprio devi cadere, cadi di là. Da questa parte c'è la mia roba.",
		"Sul giaciglio no! Dove ti pare, ma sul giaciglio no.",
	},
	["cls.hunter.battle.w32.taunt.006"] = {
		"Facciamo una scommessa. Io dico che non duri finché non ti ho trovato un nome.",
		"Ci scommetterei dei soldi, ma hai l'aria di chi poi non paga.",
	},
	["cls.hunter.battle.w32.taunt.007"] = {
		"Hai tempo fino alla fine di questa frase.",
		"Volevo darti un po' di vantaggio. Era quello.",
	},
	["cls.hunter.battle.w32.taunt.008"] = {
		"Più forte! Se è l'ultimo rumore che fai, che almeno sia bello.",
		"Fammi vedere tutto: lo slancio, il fracasso, tutto quello che hai.",
		"Tutto qui, il baccano? Mi avevano promesso un putiferio.",
	},
	["cls.hunter.battle.w32.taunt.009"] = {
		"È per qualcosa che ho detto? Non avevo nemmeno aperto bocca.",
		"Di solito, prima di prendermi in antipatia, la gente ci mette un po' di più.",
	},
	["cls.hunter.battle.w32.taunt.010"] = {
		"Stavo seguendo un bel pensiero e adesso è sparito. La colpa è tua.",
		"Un'ora tranquilla. Chiedevo soltanto quella.",
		"Dimmi che è un malinteso, e ci credo molto volentieri.",
	},
	["cls.hunter.battle.w32.taunt.011"] = {
		"Tu sei roba mia, e a dividere non ho mai imparato.",
		"Il resto dei guai si metta in fila. Questo me lo tengo io.",
	},
	["cls.hunter.battle.w32.taunt.012"] = {
		"Te lo spiego o te lo mostro?",
		"Potrei spiegarti perché è una pessima idea, ma mi riescono meglio gli esempi.",
		"Te lo dico in un modo che si sente meglio.",
	},
	["cls.hunter.battle.w32.taunt.013"] = {
		"Dimmi tu quando. No? Allora lo dico io.",
		"Al tre. Però conto a mente.",
	},
	["cls.hunter.battle.w32.taunt.014"] = {
		"La risposta è no. La domanda non mi interessa.",
		"No. E no anche a quello che viene dopo.",
	},
	["cls.hunter.battle.w32.taunt.015"] = {
		"Se conosci qualche bel trucco, questo è il suo momento.",
		"Fammi vedere qualcosa di nuovo. Le cattive idee le colleziono.",
		"Quello che tenevi da parte per il finale, io lo userei adesso.",
	},
	["cls.hunter.battle.w32.taunt.016"] = {
		"Se lascio le cose a metà dormo male. E io intendo dormire bene.",
		"Quello che comincio lo finisco. E adesso tocca a te.",
	},
	["cls.hunter.battle.w32.taunt.017"] = {
		"In ogni storia ci vuole uno sciocco. Vediamo a chi dei due è toccata la parte.",
		"Uno dei due ha fatto uno sbaglio. Spero tanto di non essere io.",
	},
	["cls.hunter.battle.w32.taunt.018"] = {
		"Più in là di così non vai. L'ho deciso, e ho la testa dura.",
		"Puoi fermarti lì da te, oppure ti fermo lì io.",
	},
	["cls.hunter.battle.w32.taunt.019"] = {
		"Gli insulti tienili per la fine. Mi piace sentirli tutti insieme.",
		"Insultami dopo. Adesso ho da fare, e mi dispiacerebbe perdermi qualcosa.",
	},
	["cls.hunter.battle.w32.taunt.020"] = {
		"Stai in mezzo tra me e la cena. In quel posto non dura niente.",
		"Non ho ancora mangiato. Consideralo un avvertimento.",
		"Sbrighiamoci. C'è uno sformato che mi aspetta.",
	},
	["cls.hunter.battle.w32.taunt.021"] = {
		"Chi ti ha detto che con me era una passeggiata ti deve delle scuse.",
		"Ti hanno mandato da me per scherzo? Bello scherzo, davvero.",
	},
	["cls.hunter.battle.w32.taunt.022"] = {
		"Chi segue le piste ha una regola: chi comincia finisce. Che abbia cominciato tu o io, poco importa.",
		"Per casi così c'è una vecchia regola di pista. È corta, e gentile non è.",
	},
	["cls.hunter.battle.w32.taunt.023"] = {
		"Dammi il meglio che hai. Voglio sapere che cosa ho battuto.",
		"Fallo per bene. Mi sono {g:vestito|vestita} apposta.",
	},
	["cls.hunter.battle.w32.taunt.024"] = {
		"Hai l'aria di chi vuole un'indicazione. Per terra è da quella parte.",
		"L'uscita ce l'hai alle spalle. Da qualunque parte ti giri, sempre alle spalle: comodo, no?",
	},
	["cls.hunter.battle.w32.taunt.025"] = {
		"Quando sono in ansia parlo. Fai caso a quanto sto parlando.",
		"Non badare alle chiacchiere. A me aiutano e a te danno fastidio: ci guadagno due volte.",
	},
	["cls.hunter.battle.w32.taunt.026"] = {
		"Attenzione. Uno dei due sta per imparare qualcosa.",
		"Questa è una lezione. Per chi, si scoprirà dopo.",
	},
	["cls.hunter.battle.w32.taunt.027"] = {
		"Mi ricorderò di te il tempo di lavarmi le mani.",
		"Nessuno mi chiederà mai di te. Pensaci, e poi vattene.",
	},
	["cls.hunter.battle.w32.taunt.028"] = {
		"Questo è quello che pensi di me. Ora senti quello che penso io di te.",
		"Vedo che ti hanno parlato di me. Solo male, a quanto pare.",
	},
	["cls.hunter.battle.w32.taunt.029"] = {
		"Mi servono tutte e due le mani? Che fatica, stavo così bene.",
		"E va bene. Però mi lamenterò dall'inizio alla fine.",
	},
	["cls.hunter.battle.w32.taunt.030"] = {
		"Dovrebbe prudere. Se non prude, mi inventerò qualcos'altro.",
		"Qui dentro c'è una punturina. Sul diminutivo sto mentendo.",
	},
	["cls.hunter.battle.w32.taunt.031"] = {
		"Questa lavora per conto suo. Io intanto penso a dove mettermi.",
		"La puntura è fatta per restare con te. Io no.",
	},
	["cls.hunter.battle.w32.taunt.032"] = {
		"Il mio segno lo metto su ciò che non voglio perdere: il pane, gli stivali, te.",
		"Ecco fatto. Adesso non c'è niente al mondo di più facile da indicare.",
	},
	["cls.hunter.battle.w32.taunt.033"] = {
		"Con calma, dove corri? Dico sul serio: adesso ti rallento io.",
		"Se avevi intenzione di correre, ho giusto il rimedio.",
	},
	["cls.hunter.battle.w32.taunt.034"] = {
		"Guarda dove metti i piedi. Lo dico a tutti, ma a qualcuno lo dico sul serio.",
		"Ti direi dove non passare, ma ci ho perso del tempo.",
	},
	["cls.hunter.battle.w32.taunt.035"] = {
		"Se mi vedi andare lungo per terra, non montarti la testa.",
		"Se dovessi cascare a terra senza vita, fammi il favore di non controllare.",
	},
	["cls.hunter.battle.w32.taunt.036"] = {
		"Non farai in tempo a contarli.",
		"Il primo tienilo a mente. Quelli dopo ti sembreranno uno solo.",
	},
	["cls.hunter.battle.w32.taunt.037"] = {
		"Bene. Cercavo giusto un posto dove mettere questo malumore.",
		"Momento sbagliato, faccia sbagliata, umore sbagliato. Parlo dei miei.",
		"È una settimana che sono gentile. A te tocca quello che è avanzato.",
	},
	["cls.hunter.battle.w32.taunt.038"] = {
		"Qualcuno mi chiederà com'è andata. Aiutami a farla breve.",
		"Questa la racconterò a cena. Vedi di darmi un bel finale.",
		"Nella versione che racconterò, sarai più imponente.",
	},
	["cls.hunter.battle.w32.taunt.039"] = {
		"L'ultima parola te la lascio. Scegline una corta.",
		"Le ultime parole non sono obbligatorie. A quasi tutti vengono male.",
		"Per le ultime parole prenditi il tempo che serve. Non così tanto, però.",
	},
	["cls.hunter.battle.w32.taunt.040"] = {
		"Ho detto basta. So dirlo anche in altri modi.",
		"Quello era l'avvertimento. Questa è l'altra cosa.",
		"Io non mi ripeto. Io prendo la mira.",
	},
	["cls.hunter.battle.w32.taunt.041"] = {
		"Ci conosciamo? Fa niente. Saresti un fastidio comunque.",
		"Scusa, ti avevo già dato noia, o è una cosa nuova?",
		"Le facce le dimentico. Della tua credo di poter fare a meno.",
	},
	["cls.hunter.battle.w32.taunt.042"] = {
		"Su, fai la parte che mette paura. Ti guardo.",
		"Tutto questo per me? Ma non dovevi disturbarti.",
		"Notevole. E serve a qualcosa?",
	},
	["cls.hunter.battle.w32.taunt.043"] = {
		"O addosso o lontano. Le mezze misure non le sopporto.",
		"Niente giri. Dillo con tutto il tuo peso, o non dirlo affatto.",
		"Deciditi, prima che decida io per te.",
	},
	["cls.hunter.battle.w32.taunt.044"] = {
		"Cercherò di farti fare bella figura. Non prometto niente.",
		"Scommetto dieci monete d'oro che non l'hai mai visto fare come si deve.",
		"Guarda qui. Davvero, questa non te la devi perdere.",
	},
	["cls.hunter.battle.w32.taunt.045"] = {
		"So essere ragionevole. È una strada corta, e tu sei già in fondo.",
		"Il mio lato buono? Ci stavi fino a poco fa.",
		"Il mio buon carattere è famoso. In un giro molto ristretto.",
	},
	["cls.hunter.battle.w32.taunt.046"] = {
		"Dopo, uno dei due dormirà male. L'altro dormirà e basta.",
		"Una fossa aspetta ciascuno dei due. La mia può aspettare di più.",
		"Il conto lo tengo soltanto io, e la somma non mi piace.",
	},
	["cls.hunter.battle.w32.taunt.047"] = {
		"Questo tempo l'avevo messo da parte per non fare niente. E invece guarda.",
		"Avevo dei progetti. Piccoli, ma erano miei.",
		"La mia lista era corta: cucire una cinghia, mangiare, sedermi. Ora ci sei anche tu.",
	},
	["cls.hunter.battle.w32.taunt.048"] = {
		"Hai sentito? Ero io che decidevo.",
		"Basta. Di parole ne ho dette, e di tempo te ne ho dato.",
	},
	["cls.hunter.battle.w32.taunt.049"] = {
		"La battuta perfetta mi verrà in mente fra un'ora. Va sempre così.",
		"Di' qualcosa di brillante. No? Allora di' qualcosa e basta.",
		"Di' qualcosa di feroce. No, non quello. Perché ho detto quello?",
	},
	["cls.hunter.battle.w32.taunt.050"] = {
		"La minaccia è salita sul finale, come una domanda. Ridilla più bassa.",
		"Mi è uscita una voce sottile. Pazienza, non era un concerto.",
	},
	["cls.hunter.battle.w32.taunt.051"] = {
		"Continua a parlare. Finché parlo, non resto senza fiato.",
		"La voce bassa tiene {g:calmo|calma} chi la usa. Dunque, bassa.",
	},
	["cls.hunter.battle.w32.taunt.052"] = {
		"Di preciso, per chi starei facendo {g:lo spiritoso|la spiritosa}?",
		"Bella battuta. Sprecata, ma bella.",
	},
	["cls.hunter.battle.w32.taunt.053"] = {
		"Niente discorsi. Chiama le cose col loro nome: quello, e subito.",
		"A dirlo ad alta voce diventa più semplice. Quello lì. Adesso.",
	},
	["cls.hunter.battle.w32.taunt.054"] = {
		"Sorridi. Davanti a un sorriso nessuno sa mai come regolarsi.",
		"E allora un bel ghigno. Costa poco, e magari ci casco anch'io.",
	},
	["cls.hunter.battle.w32.taunt.055"] = {
		"Chi ha parlato, con tanta sicurezza? Io? Bene. Lasciamo parlare quella voce lì.",
		"La voce ha più coraggio di me. Meglio non smentirla.",
	},
	["cls.hunter.battle.w32.taunt.056"] = {
		"Non dovevo dirlo così forte. Però lo pensavo.",
		"Ho un urlo in serbo da qualche parte. Tienilo per il momento giusto.",
	},
	["cls.hunter.battle.w32.taunt.057"] = {
		"Ho un solo insulto decente. Meglio tenerlo per metà scontro, quando ci si annoia.",
		"Non c'è niente che faccia rima con quello che vorrei dirgli.",
	},
	["cls.hunter.battle.w32.taunt.058"] = {
		"Non avrò usato la stessa minaccia l'altra volta? Mi suonava familiare.",
		"Mi servono minacce nuove. Queste ormai sono consumate.",
	},
	["cls.hunter.battle.w32.taunt.059"] = {
		"dice al nemico una parola sola, troppo piano perché altri la sentano.",
		"borbotta al nemico qualcosa che di certo non era una benedizione.",
	},
	["cls.hunter.battle.w32.taunt.060"] = {
		"indica il nemico, poi la terra lì davanti, e non aggiunge altro.",
		"alza il mento verso il nemico. È una frase intera, e nemmeno tanto educata.",
	},
	["cls.hunter.battle.w32.taunt.061"] = {
		"comincia una lunga minaccia, perde il filo e alza le spalle.",
		"apre la bocca per dire qualcosa di terribile, e non trova niente.",
	},
	["cls.hunter.battle.w32.taunt.062"] = {
		"fa una risata sola, corta e asciutta, a bocca chiusa.",
		"sbuffa dal naso, e a quanto pare la risposta è tutta lì.",
	},
	["cls.hunter.battle.w32.taunt.063"] = {
		"fa cenno di farsi sotto con due dita, senza sorridere.",
		"chiama il nemico con un dito, poi, ripensandoci, con tutta la mano.",
	},
	["cls.hunter.battle.w32.taunt.064"] = {
		"dà al nemico un nome che nessun interprete oserebbe tradurre.",
		"prova due insulti sottovoce e sceglie il secondo.",
		"impreca a lungo, piano, e con una sintassi impeccabile.",
	},
	["cls.hunter.battle.w32.taunt.065"] = {
		"fa schioccare la lingua una volta, come davanti a un lavoro fatto male.",
		"squadra il nemico da cima a fondo, e pare ci abbia trovato un errore.",
	},
	["cls.hunter.battle.w32.taunt.066"] = {
		"mostra i denti in una smorfia che, da lontano, potrebbe passare per un sorriso.",
		"sorride con metà della bocca. L'altra metà non scherza.",
	},
	["cls.hunter.battle.w32.taunt.067"] = {
		"sputa di lato e rivolge al nemico un cenno breve.",
		"fa un grugnito, e la discussione pare chiusa lì.",
	},
	["cls.hunter.battle.w32.taunt.068"] = {
		"al nemico risponde strizzando l'occhio.",
		"agita un dito verso il nemico, come si fa con una capra in mezzo ai cavoli.",
		"fa la linguaccia al nemico, poi torna {g:serio|seria} come se niente fosse.",
	},
	["cls.hunter.battle.w32.taunt.069"] = {
		"fissa il nemico senza battere ciglio, ben oltre i limiti dell'educazione.",
		"tiene lo sguardo sul nemico un po' più di quanto metterebbe a suo agio chiunque.",
	},
	["cls.hunter.battle.w32.taunt.070"] = {
		"canticchia due note, si ferma e scuote la testa: motivo sbagliato.",
		"canta a mezza voce un motivetto allegro, e lo stona.",
	},
	["cls.hunter.battle.w32.taunt.071"] = {
		"comincia un avvertimento, sente la voce incrinarsi e riparte un'ottava sotto.",
		"fa una voce stridula, tossisce, e la seconda volta la minaccia viene bene.",
	},
	["cls.hunter.battle.w32.taunt.072"] = {
		"grida un avvertimento solo, limpido, fatto di un'unica parola: no.",
		"apostrofa il nemico con una voce che si sentirebbe tre stanze più in là.",
	},
	["cls.hunter.battle.w32.taunt.073"] = {
		"brontola sottovoce senza sosta, e con il nemico non ce l'ha nemmeno.",
		"sospira come chi si vede arrivare un secondo cesto di panni da lavare.",
		"si lagna della schiena, della paga e del nemico, in quest'ordine.",
	},
	["cls.hunter.battle.w32.taunt.074"] = {
		"abbassa la voce finché non diventa quasi gentile.",
		"parla al nemico con dolcezza, come si parla a una porta che non si apre.",
		"parla in tono uguale, e non si capisce se sia una minaccia o una ninnananna.",
	},
	["cls.hunter.battle.w32.taunt.075"] = {
		"si pianta davanti al nemico e dice il proprio nome, una volta, come una porta che si chiude.",
		"dice al nemico il proprio nome, e non chiede niente in cambio.",
	},
	["cls.hunter.battle.w32.taunt.076"] = {
		"fa il conto alla rovescia con le dita, a beneficio del nemico, e salta un numero.",
		"saluta il nemico con la manina, tutta allegria, e poi si mette al lavoro.",
		"traccia una riga in aria con un dito e fa di no con la testa al nemico.",
	},
	["cls.hunter.battle.w32.taunt.077"] = {
		"ringhia al nemico, a voce bassa, e sembra che ogni sillaba sia sincera.",
		"abbaia una parola sola, secca come uno schiaffo.",
	},
	["cls.hunter.battle.w32.taunt.078"] = {
		"pronuncia la parola bene, a nessuno in particolare, col tono che altri riservano alle cattive notizie.",
		"dice no al nemico, con calma, come se gli avesse chiesto un prestito.",
		"dice al nemico di andarsene, col tono che si usa con i venditori insistenti.",
	},
	["cls.hunter.muse.w32.bond.001"] = {
		"Un animale si fa un'idea di te in tre respiri. Dopo, puoi solo dargli ragione.",
		"Le bestie giudicano in fretta. Mi è capitato di passare ore a meritarmi l'opinione che una capra si era fatta al primo sguardo.",
	},
	["cls.hunter.muse.w32.bond.002"] = {
		"lascia una mano aperta e bassa, dove un naso diffidente potrebbe arrivare, e pare un po' {g:stupito|stupita} che nessun naso si presenti.",
		"porge le nocche all'aria vuota, all'altezza del ginocchio, con tutto il garbo dovuto a una creatura timida che ci sta pensando.",
	},
	["cls.hunter.muse.w32.bond.003"] = {
		"Il gatto va sempre a sedersi in braccio all'unica persona che i gatti non li sopporta. Io la chiamo strategia.",
		"Fai finta di non vedere un gatto e te lo fai amico. Corteggialo e ti fai graffiare.",
		"Se lo chiami, il gatto non viene. Viene quando ormai ci hai rinunciato e fa comodo a lui.",
	},
	["cls.hunter.muse.w32.bond.004"] = {
		"Chissà cosa pensa un cervo della gente. Cose alte che dormono dentro un sacco e accendono un fuoco per far sapere a tutti dove stanno.",
		"Vista da una tana, la gente dev'essere ben strana: si toglie la pelle per lavarsi e poi si rimette la stessa.",
	},
	["cls.hunter.muse.w32.bond.005"] = {
		"Certi cacciatori ti raccontano come hanno addomesticato la loro bestia. Vorrei sentire la versione della bestia: magari è lei che ha raccolto un randagio.",
		"Chi ha scelto chi? Chiedilo a chi gira con un animale e avrai mezza storia: la metà che sa parlare.",
		"C'è chi dice di averla domata, e c'è chi mangia per prima e dorme nel posto più caldo. Ognuno tragga le sue conclusioni.",
	},
	["cls.hunter.muse.w32.bond.006"] = {
		"Il cibo fa avvicinare una creatura selvatica. La vera risposta arriva dopo, quando ha la pancia piena e non se n'è andata.",
		"Con un pezzo di carne in mano sono tutti simpatici. Io guarderei chi resta quando la mano è vuota.",
	},
	["cls.hunter.muse.w32.bond.007"] = {
		"Di' pure che il mulo è testardo. Lui ha guardato il ponte, mentre tu guardavi il mulo.",
		"Se un mulo si rifiuta di passare, prima di alzare la voce vado a vedere perché. Finora è in vantaggio il mulo.",
	},
	["cls.hunter.muse.w32.bond.008"] = {
		"Il cavallo sa che hai paura prima che lo sappia tu. Poco delicato, ma utile.",
		"Mai mentire a un cavallo sul proprio coraggio. Ha le tue ginocchia come testimoni.",
	},
	["cls.hunter.muse.w32.bond.009"] = {
		"Dai un nome a una gallina e ti toccherà cenare a rape.",
		"Regola da cortile: o le dai un nome o la mangi. Se fai tutte e due le cose, a tavola cala un gran silenzio.",
	},
	["cls.hunter.muse.w32.bond.010"] = {
		"Ascolta come una persona parla a un cane quando crede di non avere nessuno intorno. Mi fido di quella voce più di un giuramento.",
		"Nelle stalle anche i musi duri si sciolgono. Ho sentito certi bruti augurare sogni d'oro a un pony, e non ne ho mai fatto parola.",
	},
	["cls.hunter.muse.w32.bond.011"] = {
		"parla a una fibbia ostinata con la voce bassa e paziente che di solito si tiene per i puledri spaventati.",
		"spiega a una cinghia ingarbugliata che va tutto bene, che nessuno le farà del male, e intanto la scioglie.",
	},
	["cls.hunter.muse.w32.bond.012"] = {
		"Un cane chiede più cose con un'annusata che una guardia al cancello con dieci domande, e riceve risposte migliori.",
		"Cos'ho mangiato, dove ho dormito, a chi ho stretto la mano: per un naso sono una lettera aperta. I cani, se non altro, non la leggono ad alta voce.",
	},
	["cls.hunter.muse.w32.bond.013"] = {
		"Pesti la zampa a un cane ed è il cane che viene a scusarsi. Non so cosa abbia fatto la gente per meritarsi i cani.",
		"Certe bestie perdonano prima che tu riesca a chiedere scusa. E resti lì, con la parola in bocca.",
	},
	["cls.hunter.muse.w32.bond.014"] = {
		"risponde a nessuno con un richiamo sommesso, due note che ingannerebbero un tordo, poi tossisce come se niente fosse.",
		"prova sottovoce il verso di un uccello, scuote la testa all'ultima nota e ripete solo quella.",
	},
	["cls.hunter.muse.w32.bond.015"] = {
		"Con le bestie, distogliere lo sguardo è buona educazione. Con la gente, ti rende {g:sospetto|sospetta}.",
		"Fissi un cane che non conosci e l'hai sfidato. Ti metti a studiare il muro e avete fatto le presentazioni.",
		"Un animale lo guardo di lato, mai in faccia. È la stessa cortesia di chi non legge la lettera di un altro da sopra la spalla.",
	},
	["cls.hunter.muse.w32.bond.016"] = {
		"Quando un grosso felino ti squadra, ti senti fare il prezzo. Peso, fatica, grane, e poi, se va bene, uno sbadiglio.",
		"Ti soppesano con gli occhi sia i mercanti sia i leoni. Ai leoni, almeno, non interessano gli stivali.",
	},
	["cls.hunter.muse.w32.bond.017"] = {
		"Se una bestia selvatica abbassa la testa a mangiare mentre sono lì in vista, ha appena detto una cosa gentile su di me.",
		"Se una creatura ti volta le spalle e continua a lavarsi, prendila come una lettera di raccomandazione.",
		"Il miglior complimento che possa sperare: uno scricciolo che mi scambia per un ceppo.",
	},
	["cls.hunter.muse.w32.bond.018"] = {
		"Un urlo solo. Tanto basta perché un animale diffidente torni al punto in cui stava un mese di pane fa.",
		"Penso più alla mano alzata che al morso. Il morso guarisce, e il cane continua a ritrarsi davanti a qualunque mano.",
	},
	["cls.hunter.muse.w32.bond.019"] = {
		"piega la testa da un lato e poi dall'altro, di scatto, come un pettirosso, e smette appena se ne accorge.",
		"esamina una cosa minuscola prima con un occhio e poi con l'altro, come fa la gallina con un chicco sospetto.",
	},
	["cls.hunter.muse.w32.bond.020"] = {
		"si scrolla dalle spalle in giù, come fanno i cani con un brutto momento, e alla fine pare più {g:sciolto|sciolta}.",
		"allunga un braccio, poi l'altro, la schiena inarcata, con la fretta di un gatto su un muretto caldo.",
		"fa guizzare una spalla in un colpo secco, proprio come le mucche con le mosche.",
	},
	["cls.hunter.muse.w32.bond.021"] = {
		"Il cane uno spavento se lo scrolla via, dal naso alla coda, e torna ai fatti suoi. Io il mio me lo porto dietro una settimana.",
		"Vorrei imparare quel trucco: un brivido solo, dappertutto, e non pensarci più. Alle bestie viene così facile.",
		"La paura attraversa una lepre come l'acqua un setaccio. Corre, si ferma, mangia trifoglio. Ma come fa?",
	},
	["cls.hunter.muse.w32.bond.022"] = {
		"Se fossi {g:nato|nata} bestia, quale? Mi viene da dire lupo. A tutti viene da dire lupo. Tasso, temo.",
		"Chiedi a una taverna piena che animale vorrebbe essere: conterai nove lupi, due aquile e nessuno che ammetta il piccione.",
		"Una cosa con una tana, pasti regolari e un brutto carattere. Ci ho riflettuto più di quanto dovrei.",
	},
	["cls.hunter.muse.w32.bond.023"] = {
		"Parla pure al tuo cavallo. Preoccupati quando cominci a lasciargli il tempo di rispondere.",
		"Io agli animali parlo. Nessuno mi ha mai {g:interrotto|interrotta} per raccontarmi di suo cugino.",
	},
	["cls.hunter.muse.w32.bond.024"] = {
		"Il cinghiale di regni non ha mai sentito parlare. Grufola da una parte e dall'altra del cippo di confine, e poi si gratta contro il cippo.",
		"Un trattato, chissà dove, dice di chi è quel campo. Le lepri non l'hanno firmato.",
		"Come sarebbe una mappa disegnata da un orso? Miele, miele, puzza, miele, gente.",
	},
	["cls.hunter.muse.w32.bond.025"] = {
		"A un coniglio non ci si può spiegare. Ha visto la tua sagoma, e la sagoma ha già detto tutto.",
		"Mi scappano davanti creature che non toccherei con un dito. Vorrei gridargli dietro qualcosa. Ma cosa?",
		"C'è una distanza alla quale ogni bestiola smette di masticare. Mi chiedo come sarebbe vivere senza portarmela sempre intorno.",
	},
	["cls.hunter.muse.w32.bond.026"] = {
		"si scansa per far passare uno scarafaggio, come si fa con un carro.",
		"resta con uno stivale a mezz'aria, aspetta che una cosina finisca di attraversare, poi posa il piede.",
		"guarda per terra prima di spostare i piedi, caso mai servisse a qualcuno di molto piccolo.",
	},
	["cls.hunter.muse.w32.bond.027"] = {
		"svuota le briciole da una tasca e le spinge in disparte, dove qualche bestiola ne sarà contenta.",
		"stacca il bordo duro da una vecchia crosta e lo lascia in basso, dove non dà fastidio, senza farne parola.",
	},
	["cls.hunter.muse.w32.bond.028"] = {
		"Lascia una crosta ai topi e loro lasceranno in pace il tuo zaino. La teoria è questa. I topi non l'hanno letta.",
		"Ai topi pago una piccola tassa. Costa meno che rammendare la sacca.",
	},
	["cls.hunter.muse.w32.bond.029"] = {
		"Una creatura selvatica allunga tutto il collo verso il palmo aperto e lascia indietro le zampe, pronte a scappare. La fiducia sta tutta in quelle zampe.",
		"Prima arriva il naso. Poi, se non succede niente di tremendo, una zampa. Non conosco viaggio più lungo.",
		"Palmo in su, occhi altrove, e uno sbuffo caldo sulle dita. Nient'altro mi ha mai fatto stare così immobile.",
	},
	["cls.hunter.muse.w32.bond.030"] = {
		"guarda prima in basso, ad altezza di topo, e solo dopo ad altezza di persona.",
		"dà un'occhiata ai posticini bassi e riparati, dove andrebbe a mettersi una bestiola qualunque.",
	},
	["cls.hunter.muse.w32.bond.031"] = {
		"si strofina con una nocca il punto in mezzo alla fronte, proprio quello che addormenta quasi tutti i cavalli.",
		"si gratta con calma dietro un orecchio e chiude gli occhi per un momento, senza la minima dignità.",
		"si massaggia la nuca con mano ferma, come farebbe uno stalliere con una cavalla stanca.",
	},
	["cls.hunter.muse.w32.bond.032"] = {
		"sorride, poi copre i denti con le labbra, come fa chi sta con creature che li prendono per una minaccia.",
		"fa un sorriso a bocca ben chiusa, abitudine di chi parla con cose che mordono.",
	},
	["cls.hunter.muse.w32.bond.033"] = {
		"sbadiglia apposta, piano, a bocca spalancata, come si fa per dire a un animale nervoso che va tutto bene.",
		"butta fuori un respiro lungo e rumoroso, da cavallo, con le labbra molli, e intanto le spalle si abbassano.",
	},
	["cls.hunter.muse.w32.bond.034"] = {
		"sbatte le palpebre molto lentamente, rivolto a nessuno: è così che si dà il buongiorno a un gatto.",
		"socchiude gli occhi, aspetta, li riapre: una frase intera, e cortese, nella lingua dei gatti.",
	},
	["cls.hunter.muse.w32.bond.035"] = {
		"canticchia su una nota sola, bassa e monotona, di quelle che tengono tranquille le mandrie.",
		"mormora una filastrocca senza senso, un po' chiocciando e un po' contando, come i mandriani per tenere buone le bestie.",
		"tiene un ronzio così basso che quasi non si sente, e quando smette ha un'aria un po' imbarazzata.",
	},
	["cls.hunter.muse.w32.bond.036"] = {
		"dà due pacche a mano aperta alla prima cosa solida che trova, come si ringrazia un cavallo a fine strada.",
		"molla al proprio zaino una manata affettuosa sul fianco e gli dice che è stato bravo.",
		"si controlla le suole come un maniscalco gli zoccoli, prima una e poi l'altra, con un grugnito per ciascuna.",
	},
	["cls.hunter.muse.w32.bond.037"] = {
		"schiocca piano la lingua due volte, che per qualunque bestia vuol dire andiamo, e pare che lo dica a se {g:stesso|stessa}.",
		"fa con le labbra il piccolo schiocco che fa accorrere le capre, e pare sollevarsi quando non ne arriva nessuna.",
		"dice qualcosa a mezza voce, nel tono che significa bravo, piano, bravo, qualunque siano le parole.",
	},
	["cls.hunter.muse.w32.bond.038"] = {
		"si abbassa più o meno all'altezza di un cane, si guarda bene intorno da lì, e si rialza con aria pensierosa.",
		"alza il mento e osserva la cosa alta più vicina come farebbe un topo, con seria preoccupazione.",
		"si accuccia, annusa, studia il mondo dall'altezza delle ginocchia, e si rialza come chi ha letto un altro libro.",
	},
	["cls.hunter.muse.w32.bond.039"] = {
		"Mai andare dritti verso un cavallo nervoso. Prendila larga, come se avessi da fare altrove. Funziona anche coi creditori.",
		"Di lato, piano e con l'aria annoiata. È così che ci si avvicina a qualunque cosa ne valga la pena.",
		"Vuoi che venga lui da te? Siediti e traffica con un laccio dello stivale. Nessun essere vivente resiste a un laccio.",
	},
	["cls.hunter.muse.w32.bond.040"] = {
		"Domare è soprattutto stare lì a mani vuote mentre una cosa con gli artigli decide il da farsi.",
		"Nessuno ti dice quanto dura il tratto in cui la bestia può dire di no, e lo dice, con tutto il suo peso.",
		"A un certo punto il ringhio cambia. Non smette. Comincia solo ad assomigliare a una domanda.",
	},
	["cls.hunter.muse.w32.bond.041"] = {
		"Se una bestia potesse rispondere a una sola domanda, chiederei al gatto che cosa vede nell'angolo vuoto. E poi me ne pentirei.",
		"Al crocolisk chiederei a cosa pensa, steso lì. Sospetto che sia un pensiero solo, e molto vecchio.",
		"E un cavallo, potendo, cosa chiederebbe a me? Dove vai sempre, probabilmente. Mi toccherebbe inventare qualcosa.",
	},
	["cls.hunter.muse.w32.bond.042"] = {
		"Ogni città ha un cane che non è di nessuno e mangia a tutte le porte. La città la giudichi da quanto è grasso il cane.",
		"Tra le case, la prima cosa che cerco è il randagio. Se trotta incontro agli estranei, lì si dorme bene. Se striscia lungo i muri, tengo gli stivali ai piedi.",
		"Chi è che dà da mangiare ai cani di strada? Qualcuno c'è sempre, e nega sempre.",
	},
	["cls.hunter.muse.w32.bond.043"] = {
		"L'orso in gabbia fa sempre gli stessi cinque passi e si gira sempre sulla stessa asse. C'è chi paga per vederlo. Io guardo l'asse, scavata dalle zampe.",
		"Reggo lo sguardo di quasi tutti gli animali. Non di quello che balla perché un tempo qualcuno gli ha scaldato il pavimento.",
		"Gli apri la gabbia, e lui continua a camminare quanto era lunga la gabbia. Non conosco passeggiata più triste.",
	},
	["cls.hunter.muse.w32.bond.044"] = {
		"Gli stallieri giurano che un animale deve dormire sulla tua camicia vecchia prima ancora di conoscerti. Così ti ha già {g:visto|vista} in sogno.",
		"Certi mandriani, per presentarsi a un cavallo, gli soffiano nel naso. Sembra una sciocchezza, e il cavallo soffia di rimando.",
	},
	["cls.hunter.muse.w32.boots.001"] = {
		"Io e un paio di stivali nuovi: due estranei costretti a viaggiare insieme. Verso la terza vescica si comincia a parlare.",
		"Uno stivale ci mette una settimana a imparare il mio piede. La lezione la fa il piede, e la paga pure.",
	},
	["cls.hunter.muse.w32.boots.002"] = {
		"Gira uno stivale e leggi la suola: chi trascina il tacco, chi va di fretta, chi risparmia una gamba e non vuole ammetterlo.",
		"Tacco mangiato dietro: passo distratto. Consumato da un lato solo: un vecchio dolore. Le suole spifferano tutto.",
	},
	["cls.hunter.muse.w32.boots.003"] = {
		"Gli stivali vanno ingrassati prima che serva. Dopo, stai solo condendo cuoio bagnato.",
		"Grasso sulle cuciture, ogni settimana. Quando l'acqua è già dentro, il grasso arriva tardi.",
	},
	["cls.hunter.muse.w32.boots.004"] = {
		"sta in equilibrio su un piede per esaminare la suola dell'altro, e fa una smorfia davanti a un punto che comincia a cedere.",
		"solleva uno stivale, preme il pollice sulla suola e si lascia scappare un piccolo verso scontento.",
	},
	["cls.hunter.muse.w32.boots.005"] = {
		"Di guerre perse per colpa delle calze bagnate ce ne saranno state parecchie. Poi i cronisti ci scrivono qualcosa di più nobile.",
		"In una lunga marcia tutto ciò che conta si decide dentro le calze.",
	},
	["cls.hunter.muse.w32.boots.006"] = {
		"Piuttosto ti presto dei soldi. Il laccio di riserva, no.",
		"L'ultimo rame te lo do volentieri. Il laccio di scorta resta con me.",
	},
	["cls.hunter.muse.w32.boots.007"] = {
		"scioglie un laccio allacciato benissimo e lo rifà da capo, appena più stretto a sinistra.",
		"dà uno strattone prima a un laccio e poi all'altro, come per fare a entrambi la stessa domanda.",
	},
	["cls.hunter.muse.w32.boots.008"] = {
		"Le suole chiodate durano il doppio e ti annunciano dal doppio della distanza. Quelle morbide sussurrano, e muoiono giovani.",
		"La suola dura parla, la suola morbida si buca. Cerco ancora un calzolaio che venda soltanto i pregi.",
	},
	["cls.hunter.muse.w32.boots.009"] = {
		"Gli stivali vecchi non riesco a buttarli. Sanno troppe cose dei posti dove li ho portati.",
		"Uno stivale consumato diventa cinghia, poi toppa, poi cerniera di una cassetta. Cammina ancora, solo molto più piano.",
	},
	["cls.hunter.muse.w32.boots.010"] = {
		"Via gli stivali e piedi gelati, o stivali addosso e cic ciac per miglia. Ogni guado fa la stessa domanda maleducata.",
		"Passare a piedi nudi e maledire i sassi, o con gli stivali e imprecare fino a cena? A un guado non ho mai saputo rispondere.",
	},
	["cls.hunter.muse.w32.boots.011"] = {
		"capovolge uno stivale e gli dà un colpetto. Ne esce un sassolino, molto più piccolo di quanto doveva sembrare.",
		"svuota uno stivale e cerca per terra il macigno che senza dubbio c'era dentro.",
	},
	["cls.hunter.muse.w32.boots.012"] = {
		"Più è piccolo il sasso nello stivale, più mi ostino a non fermarmi.",
		"O ti fermi adesso per il sassolino, o dopo per la vescica. Io scelgo sempre dopo. Non imitarmi.",
	},
	["cls.hunter.muse.w32.boots.013"] = {
		"Prima di infilarmi uno stivale, busso. Potrebbe averlo trovato libero qualcuno con più zampe di me.",
		"Scuoterli bene prima di metterli. Deserti e cantine non vanno d'accordo su nulla, tranne che su questo.",
	},
	["cls.hunter.muse.w32.boots.014"] = {
		"C'è chi segue piste da una vita e non metterebbe mai gli stivali di un morto. Dice che i piedi cercano di tornare indietro.",
		"Fra i venditori ambulanti si crede che gli stivali presi da una tomba tirino un po' da un lato, sempre lo stesso.",
	},
	["cls.hunter.muse.w32.boots.015"] = {
		"Cappello da poco, giacca da poco, stivali buoni. Per colpa di un cappello non è mai tornato indietro nessuno.",
		"Se la borsa è magra, tutto agli stivali. La camicia può aspettare, e anche la dignità.",
	},
	["cls.hunter.muse.w32.boots.016"] = {
		"Vuoi un segreto del mestiere? Lo stivale. Ne vuoi due? L'altro stivale.",
		"Per chi va in giro a piedi ho un consiglio solo: gli stivali. Il resto è conversazione.",
	},
	["cls.hunter.muse.w32.boots.017"] = {
		"Le assi scricchiolano nel mezzo. Io cammino rasente ai muri, e la gente pensa che sia timidezza.",
		"Sui pavimenti di legno sto vicino ai chiodi, dove le assi non si lamentano. Gli osti si allarmano.",
	},
	["cls.hunter.muse.w32.boots.018"] = {
		"dondola dal tacco alla punta in cerca dello scricchiolio, e lo scova nello stivale sinistro.",
		"fa due passi, si ferma, ne fa altri due e guarda male lo stivale che fa la spia.",
	},
	["cls.hunter.muse.w32.boots.019"] = {
		"striscia apposta una suola per terra, come altri si schiariscono la gola, quasi ricordando che alla gente le sorprese non piacciono.",
		"batte un tacco più forte del necessario, per riguardo verso chi potrebbe spaventarsi.",
	},
	["cls.hunter.muse.w32.boots.020"] = {
		"A piedi nudi si impara il terreno. Si imparano anche i cardi.",
		"Certi giorni vorrei camminare senza suole e lasciare che il terreno parli chiaro. Poi mi ricordo che caratterino ha.",
	},
	["cls.hunter.muse.w32.boots.021"] = {
		"Chi ti chiede di lasciare gli stivali alla porta lo fa a fin di bene. Io sento solo che non potrò andarmene di corsa.",
		"So affrontare quasi tutto, a questo mondo. Non in calze, però.",
	},
	["cls.hunter.muse.w32.boots.022"] = {
		"Come cuscino uso gli stivali. Nessuno ruba una cosa su cui sto sbavando.",
		"Dormi con la testa sugli stivali. È scomodissimo, ma almeno al risveglio ci sono.",
	},
	["cls.hunter.muse.w32.boots.023"] = {
		"Ai calzolai non mento. Hanno in mano le mie suole, sanno già tutto.",
		"Il bravo calzolaio prende lo stivale, guarda sotto e non dice niente. Quel silenzio lo trovo molto personale.",
	},
	["cls.hunter.muse.w32.boots.024"] = {
		"Argilla rossa, torba nera, terra chiara. Uno stivale raccoglie una mappa che nessuno saprebbe seguire, nemmeno io.",
		"A raschiare piano una suola si va all'indietro: prima l'ultima strada, poi quella precedente, giù fino al cuoio.",
	},
	["cls.hunter.muse.w32.boots.025"] = {
		"La gente con gli stivali immacolati mi preoccupa. Ma su cosa cammina?",
		"Mai conosciuto uno stivale immacolato che avesse qualcosa di interessante da dire.",
	},
	["cls.hunter.muse.w32.boots.026"] = {
		"Una toppa storta su una suola e le mie orme hanno la firma. Era l'ultima cosa che volevo possedere.",
		"Un chiodo che manca dal tacco vale un nome e cognome, per chi sa leggere. Dovrei dare un'occhiata ai miei.",
	},
	["cls.hunter.muse.w32.boots.027"] = {
		"passa un po' di sego su uno stivale con due dita, piano, insistendo sulla cucitura.",
		"ingrassa il fianco di uno stivale, poi si pulisce le dita sull'altro, per non fare preferenze.",
	},
	["cls.hunter.muse.w32.boots.028"] = {
		"Prima di giudicarmi, cammina un miglio nei miei stivali. Occhio al sinistro, che morde.",
		"Vorresti essere nei miei stivali? Accomodati pure. Sono ancora da ammorbidire.",
	},
	["cls.hunter.muse.w32.boots.029"] = {
		"Se spariscono tutti e due gli stivali è un furto. Se ne sparisce uno è un mistero, ed è molto peggio.",
		"Fra tutti i brutti sogni possibili, il mio è svegliarmi lontano da tutto con uno stivale solo.",
	},
	["cls.hunter.muse.w32.boots.030"] = {
		"flette un piede dentro lo stivale, fa una smorfia dove il cuoio non ha imparato, e insiste apposta proprio lì.",
		"preme il pollice sulla caviglia rigida di uno stivale, con pazienza, come chi tira sul prezzo.",
	},
	["cls.hunter.muse.w32.boots.031"] = {
		"batte un tacco contro l'altro, e si stacca una crosta di fango secco con la suola stampata sopra per bene.",
		"gratta il fianco di uno stivale, poi esamina quello che è venuto via prima di scostarlo.",
	},
	["cls.hunter.muse.w32.brag.001"] = {
		"Chi si vanta allarga le mani per farti vedere quant'era grosso. Guardagli le mani: mentre parla si allontanano.",
		"Quel cinghiale ingrassava a ogni boccale. All'ultimo giro, per farlo entrare, ci volevano due porte.",
		"La carne in padella si ritira, nei racconti cresce.",
	},
	["cls.hunter.muse.w32.brag.002"] = {
		"A uno spaccone non do mai del bugiardo. Gli chiedo da che zampa zoppicava. Chi c'era davvero lo sa sempre.",
		"Che odore aveva, domando, quando il racconto si fa troppo bello. Chi c'è stato così vicino fa una smorfia prima di rispondere.",
	},
	["cls.hunter.muse.w32.brag.003"] = {
		"Un colpo solo, dice. In taverna non ne sono mai serviti due.",
		"Al banco l'hanno preso tutti al primo tentativo. A sbagliare, al mondo, devo essere {g:stato|stata} solo io. Meriterei una targa.",
	},
	["cls.hunter.muse.w32.brag.004"] = {
		"Quella del fiume la racconto bene. Nel racconto avevo sangue freddo. Mi accorgo che ormai non la ricordo in altro modo.",
		"C'è una storia in cui mi abbasso appena in tempo. Mi sono {g:abbassato|abbassata} davvero. Mi stavo allacciando uno stivale. Lo stivale non lo nomino.",
		"Il mio vizio peggiore, a tavola: quel colpo mancato va un po' più vicino ogni volta che ne parlo. Presto avrà fatto centro, e mi toccherà trovare una pelle.",
	},
	["cls.hunter.muse.w32.brag.005"] = {
		"allarga le mani per mostrare quant'era grosso, guarda lo spazio in mezzo e, per onestà, le riavvicina.",
		"misura tra i palmi un pesce invisibile, esita e, visto che nessuno protesta, aggiunge un dito.",
	},
	["cls.hunter.muse.w32.brag.006"] = {
		"Tra chi caccia non c'è nessuno più modesto di me. Chiedete in giro. L'ho detto a tutti.",
		"Vantarmi non mi piace. Mi piace che me lo chiedano, e che poi insistano.",
	},
	["cls.hunter.muse.w32.brag.007"] = {
		"Uno sconosciuto mi ha raccontato per filo e per segno una cosa che avevo fatto io. Lui l'aveva fatta meglio. Gli ho offerto da bere e gli ho chiesto come finiva.",
		"Le imprese vanno a spasso da sole. Ne ho sentita una mia in bocca a un tale che non si era mai mosso dal banco, e aveva azzeccato perfino il tempo che faceva.",
	},
	["cls.hunter.muse.w32.brag.008"] = {
		"Lo chiamano l'Orso. Ho chiesto perché. Perché russa.",
		"Dei soprannomi di chi caccia non fidatevi. L'unico Occhio di Falco che ho conosciuto ha preso in pieno una porta.",
	},
	["cls.hunter.muse.w32.brag.009"] = {
		"Lascia sfogare uno spaccone e prima o poi ti dice dove l'ha trovato davvero. Di solito al terzo boccale. Ai boccali penso io.",
		"La gente chiassosa serve. Mentre la tavolata guarda lui che lotta con l'orso, io posso guardare la tavolata.",
	},
	["cls.hunter.muse.w32.brag.010"] = {
		"C'è chi si vanta perché nessuno gli chiede che fine ha fatto il secondo cacciatore. Io ho imparato a chiederlo tardi, e a bassa voce.",
		"Nella storia più chiassosa della tavolata, a volte, manca un nome. Si sente il punto in cui chi la racconta ci gira intorno.",
	},
	["cls.hunter.muse.w32.brag.011"] = {
		"accenna un inchino per un applauso che sente solo {g:lui|lei}, poi si raddrizza in fretta e finge di cercare qualcosa per terra.",
		"sillaba senza voce il finale di una storia, fa la pausa dove andrebbe la risata, e alla pausa rivolge un cenno soddisfatto.",
	},
	["cls.hunter.muse.w32.brag.012"] = {
		"alza un dito, per dire un colpo solo, e dopo una breve lotta interiore alza anche il secondo.",
		"con due dita sull'avambraccio mima un salto, una schivata e un pericolo scampato per un pelo, e fa vincere le dita.",
		"si lucida le unghie sul petto, le ammira, e sotto ognuna ci trova la terra.",
	},
	["cls.hunter.muse.w32.brag.013"] = {
		"sussurra l'inizio di un racconto, porta la bestia alla stazza di un cavallo, poi zitto zitto la riporta a quella di un pony.",
		"confida all'aria una cifra, fa una smorfia, la dimezza, e pare più in pace col mondo.",
	},
	["cls.hunter.muse.w32.brag.014"] = {
		"I maestri sono i pescatori. Chi caccia deve portare a casa almeno una coda. A loro bastano le braccia e una faccia onesta.",
		"Ai pescatori invidio le prove. È andato a fondo, è scappato, era lungo così. Le mie bugie devono avere il pelo.",
		"Due categorie di persone non ne incontrano mai uno piccolo: i pescatori, e io dopo la seconda birra.",
	},
	["cls.hunter.muse.w32.brag.015"] = {
		"Fai vedere un tiro, dicono, prendi la banderuola. Ne so uno migliore: passo oltre, e la banderuola gira come prima.",
		"Alle fiere si tira a un'anatra di legno per vincere un prosciutto. Conosco cacciatori che con quell'anatra hanno perso.",
	},
	["cls.hunter.muse.w32.brag.016"] = {
		"Una volta hanno lodato la mia mira e ho risposto che non era niente. Non era niente un corno. Quella risposta non me la sono più perdonata.",
		"Di quel che dicono al tavolo accanto non m'importa. Potrei ripeterlo parola per parola, però, con le pause.",
		"Quando mi fanno un complimento mi guardo gli stivali. Begli stivali. Vorrei solo avere più spesso l'occasione di studiarli.",
	},
	["cls.hunter.muse.w32.brag.017"] = {
		"ascolta nessuno in particolare con un sopracciglio alzato, la faccia di chi si sente raccontare di un orso enorme.",
		"apre la bocca per correggere qualcuno che non c'è, calcola quanto durerebbe la discussione, e la richiude.",
	},
	["cls.hunter.muse.w32.creed.001"] = {
		"Mai quella in testa. Il branco le va dietro fino all'acqua da sempre, e nessuno si è mai preso la briga di imparare la strada.",
		"Se abbatti chi guida non perdono una bestia sola. Il guado, il sale, l'erba buona: ce li aveva in testa lei.",
	},
	["cls.hunter.muse.w32.creed.002"] = {
		"Il numero lo decido prima di partire, finché ragiono. A metà strada, quando la mira va che è un piacere, meglio non chiedermelo.",
		"Dico due, e a due mi fermo. La terza bestia spunta sempre in quel momento, di fianco, che rumina.",
		"Smettere è facile quando va male. Prova a farlo quando ti riesce tutto.",
	},
	["cls.hunter.muse.w32.creed.003"] = {
		"La mia pietà è grande e generosa, e finisce dove cominciano le zecche.",
		"Cerbiatti, nidi, ragni: risparmio tutti. Le zanzare sanno benissimo che cosa hanno fatto.",
	},
	["cls.hunter.muse.w32.creed.004"] = {
		"Saprei richiamare una madre col verso del piccolo che si è perso. Funziona sempre. Quel verso me lo tengo fra i denti.",
		"C'è il richiamo che dice cibo, e c'è quello che dice rivale. Quello che dice aiuto io non lo faccio.",
	},
	["cls.hunter.muse.w32.creed.005"] = {
		"All'aperto vale tutto. Quando si è infilata nella tana è in casa sua, e in casa d'altri si bussa.",
		"Il fumo dentro una tana: svelto, economico, sicuro. Conosco dei ladri che ne andrebbero fieri.",
	},
	["cls.hunter.muse.w32.creed.006"] = {
		"Certe volte abbasso l'arma e mi dico che la bestia era troppo magra. Magra non lo è quasi mai.",
		"Le mie scuse per non tirare: l'angolo, la pelle rovinata, un crampo. Quella vera non la dico nemmeno a me.",
		"Risparmiarla è questione di un attimo. Per inventare una ragione decente ci metto tutto il tragitto.",
	},
	["cls.hunter.muse.w32.creed.007"] = {
		"Ho sette regole. Quattro le ho infrante. Per le altre tre è mancata l'occasione.",
		"I miei principi chiedetemeli dopo cena. Prima di cena sono parecchi di meno.",
	},
	["cls.hunter.muse.w32.creed.008"] = {
		"Fra chi vive di pelli si crede che un cacciatore pieno di debiti tiri storto. Io saldo il conto prima di partire: costa meno che scoprirlo.",
		"Un conto non pagato sposta la mira, giurano i cacciatori di pelli. Spiegherebbe parecchie cose, di certa gente.",
	},
	["cls.hunter.muse.w32.creed.009"] = {
		"cerca con gli occhi qualcosa di ferro da toccare, non trova niente che vada bene e ripiega sulla fibbia della cintura.",
		"borbotta qualcosa di ottimista, poi tocca ferro due volte, casomai ci fosse qualcuno in ascolto.",
	},
	["cls.hunter.muse.w32.creed.010"] = {
		"mormora un numero, scuote la testa e ne dice uno più piccolo.",
		"conta qualcosa sulle dita, si ferma quando ne avanzano parecchie e chiude la mano.",
	},
	["cls.hunter.muse.w32.creed.011"] = {
		"A una bestia che dorme non tiro. Perché, poi? Sarebbe il colpo più gentile di tutti. Ci ho pensato e ripensato, e continuo a non farlo.",
		"Se dorme non vale. Non chiedetemi il ragionamento, perché non c'è: c'è solo una mano che resta giù.",
	},
	["cls.hunter.muse.w32.creed.012"] = {
		"Chi ammazza un cervo bianco seppellisce un amico entro l'anno, dicono i conciatori. E poi la pelle si macchia subito. Ho due buoni motivi.",
		"La cerva bianca porta male, a sentire i conciatori. Io ci credo poco. Però le do la precedenza.",
	},
	["cls.hunter.muse.w32.creed.013"] = {
		"I tiri peggiori che mi vengono in mente sono quelli che farei solo perché c'è qualcuno che guarda.",
		"In assenza di pubblico ci proverei? Se la risposta è no, sta mirando la vanità, e la vanità ci vede poco.",
	},
	["cls.hunter.muse.w32.creed.014"] = {
		"Il tiro lunghissimo lo ammirano tutti. Chi striscia più vicino e non ne ha bisogno non lo ammira nessuno.",
		"Se posso dimezzare la distanza, glielo devo. I gomiti se ne faranno una ragione.",
	},
	["cls.hunter.muse.w32.creed.015"] = {
		"C'è chi vuole dare alla preda una possibilità, per sportività. Dubito che la preda apprezzi lo sport.",
		"Leale? Di leale non c'è niente. La rapidità, però, la posso garantire, e a un cervo serve di più.",
	},
	["cls.hunter.muse.w32.creed.016"] = {
		"Un lupo porta via un agnello e il pastore vuole dodici lupi. Io chiedo sempre quale dei dodici aveva fame.",
		"Vogliono castigare un branco intero per una pecora. Provate a fare lo stesso in taverna quando sparisce un cucchiaio.",
	},
	["cls.hunter.muse.w32.creed.017"] = {
		"A chi va a caccia non si augura buona fortuna: porta male. Ditemi in bocca al lupo, e il lupo non si offenda.",
		"Quando mi gridano buona fortuna, faccio gli scongiuri. Meglio un insulto: con quelli si torna sempre a casa.",
	},
	["cls.hunter.muse.w32.creed.018"] = {
		"Il lupo corre a perdifiato, poi si ferma di botto e se ne va al trotto come se si fosse annoiato. Niente bronci. Pagherei per imparare.",
		"La lince fallisce più spesso di quanto mangi, e nessuna dà la colpa a un rametto.",
	},
	["cls.hunter.muse.w32.creed.019"] = {
		"Un mezzo cervo rincalzato sotto un mucchio di foglie vuol dire che qualcuno conta di tornarci. Con tutta la fame del mondo, non si tocca.",
		"Quello che un grosso felino ha sepolto è una dispensa con un proprietario. Ci giro al largo, con educazione e passo svelto.",
	},
	["cls.hunter.muse.w32.creed.020"] = {
		"Mi ha fatto fare un salto: di solito la colpa è tutta lì. Ho visto serpenti morire per molto meno.",
		"Uno spavento non è un motivo. Si gira intorno al serpente, si aspetta che il cuore si calmi, e dello strillo non si parla.",
	},
	["cls.hunter.muse.w32.creed.021"] = {
		"Quando mi pagano per ritrovare qualcuno, prima chiedo chi lo aspetta. C'è chi si perde apposta.",
		"Seguire le persone è facile. Ci metto di più a decidere se dire che le ho trovate.",
	},
	["cls.hunter.muse.w32.creed.022"] = {
		"Cibo, pelli, soldi, sicurezza, me l'hanno chiesto. Cinque ottimi motivi per cacciare. Mi insospettisce quanto li so bene a memoria.",
		"Ai fornai non lo chiede mai nessuno, il perché. Vorrei vederne uno messo alle strette, con la farina fino ai gomiti.",
	},
	["cls.hunter.muse.w32.creed.023"] = {
		"Per esercitarsi ci sono i ceppi. Un ceppo non ha nessuno che lo aspetta.",
		"Vuoi provare la mira? Scegli un palo di steccato. E aspetta che il corvo se ne sia andato.",
	},
	["cls.hunter.muse.w32.creed.024"] = {
		"Non si è scansato per offendermi. Ogni tanto devo ripetermelo, di solito a denti stretti.",
		"Se sbaglio, la lepre è subito infida, dispettosa e maleducata. Se la prendo, era solo una lepre.",
	},
	["cls.hunter.muse.w32.creed.025"] = {
		"allarga le mani per indicare la misura di qualcosa, guarda bene lo spazio in mezzo e le riavvicina.",
		"apre la bocca con una vanteria già pronta in faccia, poi la richiude e si gratta il mento.",
		"comincia a contare le grandi imprese sulle dita, arriva alla seconda e si mette la mano in tasca.",
	},
	["cls.hunter.muse.w32.creed.026"] = {
		"segue una mosca con l'indice puntato, ce l'ha in pugno e abbassa il dito come un giudice che concede la grazia.",
		"chiude un occhio, mira con cura a qualcosa che non se lo merita e lo lascia andare con un rimprovero.",
	},
	["cls.hunter.muse.w32.creed.027"] = {
		"canticchia due note, si interrompe e fa una faccia colpevole, come se sulla terza ci fosse un divieto.",
		"sta per dire un nome, decide che ad alta voce è meglio di no e indica qualcosa col mento.",
	},
	["cls.hunter.muse.w32.creed.028"] = {
		"gira intorno al proprio zaino piuttosto che scavalcarlo, come fanno certi cacciatori superstiziosi.",
		"sta per scavalcare la roba posata a terra, si corregge a metà passo e ci passa intorno.",
	},
	["cls.hunter.muse.w32.creed.029"] = {
		"traccia una riga con la punta dello stivale, ci pensa sopra e resta dalla propria parte.",
		"si ferma senza un motivo apparente, come davanti a uno steccato che vede {g:lui solo|lei sola}, e prende un'altra direzione.",
	},
	["cls.hunter.muse.w32.creed.030"] = {
		"fa un passetto sul posto perché il primo a partire sia il piede sinistro, e controlla che nessuno abbia visto.",
		"cambia passo senza motivo, prima il sinistro, con la massima serietà.",
	},
	["cls.hunter.muse.w32.creed.031"] = {
		"si butta un pizzico di sale alle spalle, poi si gira a vedere se ha preso qualcuno.",
		"rovescia qualche grano di sale, lo fissa e ne butta altri tre dietro la schiena, per sicurezza.",
	},
	["cls.hunter.muse.w32.creed.032"] = {
		"annuisce piano, come chi dà ragione a un avversario con più zampe.",
		"muove le labbra recitando le due parti di una discussione e, a giudicare dalla faccia, perde.",
		"arriccia il naso davanti a un verdetto tutto suo, poi alza le spalle come se il ricorso fosse stato respinto.",
	},
	["cls.hunter.muse.w32.creed.033"] = {
		"insegue l'ultima briciola in fondo a una tasca e la mangia con tutti gli onori.",
		"trova un pezzetto di carne secca in una piega dello zaino, ci soffia sopra e di buttarlo, si vede, non vuole sentir parlare.",
	},
	["cls.hunter.muse.w32.creed.034"] = {
		"posa l'arma un po' più in là di quanto vorrebbe l'abitudine, e da lì la guarda.",
		"lascia l'arma, apre e chiude la mano vuota, e sembra chiedersi che altro saprebbe fare.",
	},
	["cls.hunter.muse.w32.creed.035"] = {
		"tocca l'arma, poi il coltello, poi la propria fronte, in un ordine che evidentemente conta.",
		"esegue una serie di piccoli gesti, ne salta uno e ricomincia da capo.",
	},
	["cls.hunter.muse.w32.creed.036"] = {
		"segue un bioccolo di lanugine con tutta la testa, come un gatto alla finestra, poi si richiama all'ordine.",
		"si irrigidisce per qualcosa che si è mosso, constata che non era niente da mangiare e riabbassa le spalle.",
	},
	["cls.hunter.muse.w32.creed.037"] = {
		"Più spesso di quanto ammetta, seguo una bestia per mezza giornata, me la guardo per bene e me ne vado.",
		"Si può dare la caccia a una creatura solo per sapere come vive. In pentola, però, ci va poco.",
		"Non è mai stato il finale a interessarmi di più. Mi piace scoprire. Mi piace indovinare che cosa c'è dopo la curva.",
	},
	["cls.hunter.muse.w32.creed.038"] = {
		"Una trappola non distingue una volpe dal cane di un contadino. A distinguere deve pensarci chi l'ha messa.",
		"Non lasciare in giro una trappola in cui non vorresti mettere il piede. E torna a toglierle, anche se hai fretta.",
	},
	["cls.hunter.muse.w32.creed.039"] = {
		"Metà di quello che mi viene addosso vuole solo che me ne vada. Un bello spavento, e la pelle la teniamo tutti e due.",
		"Uno spavento costa meno di un funerale. Se c'è tempo, comincio da lì.",
	},
	["cls.hunter.muse.w32.creed.040"] = {
		"Per svuotare una valle ci vogliono meno cacciatori di quanto si creda. Tre bravi, un carro e chi compra.",
		"L'ultimo, nessuno lo ha mai abbattuto sapendolo. Credevano tutti che dietro la collina ce ne fossero altri.",
	},
	["cls.hunter.muse.w32.creed.041"] = {
		"Anche alle bestie che mangiano i viandanti tocca un colpo rapido e pulito. Non per riguardo a loro: la mano che tira è la mia, e me la tengo.",
		"Più uno se lo merita, più miro con cura. La rabbia vorrebbe che la facessi lunga.",
	},
	["cls.hunter.muse.w32.creed.042"] = {
		"Il vecchio zoppo in coda al branco: sceglierlo è pietà, o solo pigrizia con le buone maniere?",
		"I lupi prendono il più lento e nessuno li chiama buoni. Lo faccio io e mi aspetto pure un grazie.",
	},
	["cls.hunter.muse.w32.creed.043"] = {
		"Mi dicono che i predatori non uccidono mai per gioco. Si vede che non hanno mai avuto un gatto.",
		"Non prendete esempio dai felini in tutto e per tutto. Con un topolino ci passano un'ora, e si divertono.",
	},
	["cls.hunter.muse.w32.creed.044"] = {
		"Quando due cacciatori di specie diversa si trovano sullo stesso sentiero, fanno lo stesso conto. Benedetta sia l'aritmetica.",
		"Un felino e io possiamo incrociarci a trenta passi, e ognuno finge di avere qualcosa di interessante da guardare altrove.",
	},
	["cls.hunter.muse.w32.creed.045"] = {
		"{g:Superstizioso|Superstiziosa} io? Ma no. Prima lo stivale sinistro, tutto qui. Il destro sa perché.",
		"Ai presagi non credo. Però al terzo torno indietro.",
	},
	["cls.hunter.muse.w32.creed.046"] = {
		"C'è chi si porta dietro un colpo che giura di non usare mai, perché porta fortuna. Peso inutile, dico, e controllo di avere il mio.",
		"Quello fortunato sta in fondo alla borsa. Non ha mai fatto niente per me, e non sarò io a chiedergliene ragione.",
	},
	["cls.hunter.muse.w32.creed.047"] = {
		"Legge di trappolatori: a chi ferisce per primo la pelle, a chi finisce una cena. Litiga solo chi ha tirato insieme.",
		"Se c'è già qualcuno che la segue, non è mia, per quanto sia lento. Dietro a certa gente mi sono {g:morso|morsa} la lingua a sangue.",
	},
	["cls.hunter.muse.w32.creed.048"] = {
		"I dubbi vanno avuti prima, oppure dopo. Nel mezzo servono solo a fare di una fine rapida una fine lenta.",
		"Se devo cambiare idea, che sia con l'arma ancora abbassata.",
	},
	["cls.hunter.muse.w32.creed.049"] = {
		"Mi riesce bene. Da un po' mi sembra una ragione magra, per far morire qualcosa.",
		"Ci andrei lo stesso, se fossi {g:negato|negata}? Nessuno ama il mestiere fino a questo punto. Forse chi ha fame.",
	},
	["cls.hunter.muse.w32.creed.050"] = {
		"Metto fuori del cibo, mi nascondo e aspetto che qualcuno si fidi. In qualunque taverna mi caccerebbero a calci.",
		"L'esca è una bugia che profuma. In tutto il resto sono di un'onestà specchiata, mi dico, mentre la ungo d'olio di pesce.",
	},
	["cls.hunter.muse.w32.creed.051"] = {
		"A pentola piena le regole non costano niente. Vorrei sapere quali delle mie reggerebbero una settimana di corteccia bollita.",
		"Chi caccia per fame nera non lo giudico. Spero di non dover mai capire perché.",
	},
	["cls.hunter.muse.w32.creed.052"] = {
		"allunga la mano verso l'arma per un rumorino, si ferma a metà e trasforma il gesto in una stiracchiata.",
		"riabbassa una mano alzata a metà, un dito dopo l'altro, come se avesse dovuto convincerli tutti.",
	},
	["cls.hunter.muse.w32.creed.053"] = {
		"Finché non è nel sacco non è tua, dicono quelli che vanno per funghi, e i cacciatori gli hanno rubato il detto. Io della cena non parlo nemmeno.",
		"Chi nomina l'arrosto prima della caccia cena con la pappa d'avena. Non ci credo. Però ne ho mangiata parecchia, di avena.",
	},
	["cls.hunter.muse.w32.debt.001"] = {
		"L'avviso chiede otto code. Di quello che sta attaccato alle code non fa parola.",
		"Vogliono dieci zampe. Dieci. Vorrei parlare con chi ha fatto il conto.",
	},
	["cls.hunter.muse.w32.debt.002"] = {
		"Quando cade, conto fino a sessanta prima di avvicinarmi. Nessuno dovrebbe passare gli ultimi istanti a guardare gli stivali di un estraneo.",
		"Resto indietro un poco, e le lascio l'erba e la quiete tutte per sé. Se c'è fretta, è soltanto mia.",
	},
	["cls.hunter.muse.w32.debt.003"] = {
		"A cena ringrazio per il cervo. Le rape vorrebbero sapere perché non le nomina mai nessuno.",
		"Se dici due parole per la carne, dinne due anche per la cipolla. È l'unica, nel piatto, che si sia difesa.",
	},
	["cls.hunter.muse.w32.debt.004"] = {
		"C'è chi abbassa la voce davanti a un cervo e poi bastona una trota raccontando barzellette. La differenza non me l'ha mai spiegata nessuno.",
		"Una vita conta meno perché è bagnata? Con i pesci la questione è rimasta in sospeso.",
	},
	["cls.hunter.muse.w32.debt.005"] = {
		"resta con un piede a mezz'aria finché uno scarabeo non ha deciso da che parte andare.",
		"sposta lo stivale di mezza spanna, e qualcosa di molto piccolo passa per la sua strada.",
	},
	["cls.hunter.muse.w32.debt.006"] = {
		"chiude una mosca nel pugno, le fa un processo alla svelta e riapre la mano.",
		"acchiappa una mosca al volo, studia il pugno chiuso e rimette in libertà la prigioniera.",
	},
	["cls.hunter.muse.w32.debt.007"] = {
		"si ingobbisce appena e resta così, come a provarsi addosso i panni della preda, poi si raddrizza.",
		"si tocca la nuca, proprio nel punto in cui qualcosa di più grosso farebbe presa.",
	},
	["cls.hunter.muse.w32.debt.008"] = {
		"liscia la pelle di una cinghia per il suo verso, mai contropelo, come se potesse ancora dispiacerle.",
		"posa il palmo su un pezzo di vecchia pelle tra le sue cose, giusto il tempo di un saluto.",
	},
	["cls.hunter.muse.w32.debt.009"] = {
		"Quasi nessuna se ne accorge. Ogni tanto una alza la testa e mi guarda, prima. Quelle saprei disegnarle a memoria, una per una.",
		"Se mi guarda, la guardo. È la regola più scomoda che ho, quindi immagino sia giusta.",
	},
	["cls.hunter.muse.w32.debt.010"] = {
		"Certi cacciatori di pelli buttano a terra il primo boccone. Ho chiesto a uno per chi fosse. Per chi è rimasto senza, ha detto.",
		"Il primo boccone va alla terra: usanza di chi vive di trappole. Le formiche ne sono molto devote.",
	},
	["cls.hunter.muse.w32.debt.011"] = {
		"Se dovessi dare la caccia a me, mi apposterei vicino al cibo. Non sarebbe neanche un'attesa lunga.",
		"Stesso posto a sedere, stesso lato del letto, stesso stivale per primo. Un nemico paziente potrebbe regolarci i pasti.",
		"Che cosa mi tradisce? Ho provato a ragionare come chi mi desse la caccia, e la lista è venuta lunga da far vergogna.",
	},
	["cls.hunter.muse.w32.debt.012"] = {
		"Ogni creatura ha la sua esca. La mia è il pane appena sfornato. Acqua in bocca.",
		"Un pasticcio caldo su un ceppo, e mi prendete per la caviglia in un momento.",
	},
	["cls.hunter.muse.w32.debt.013"] = {
		"Mettiamo che mi presentino il conto tutto insieme, pelli e cene comprese. Con che moneta si paga un cinghiale?",
		"Dico che sono in debito con loro, e fa la sua figura. Pagare, però, non mi ha mai {g:visto|vista} nessuno.",
	},
	["cls.hunter.muse.w32.debt.014"] = {
		"La cosa più meschina del mestiere? Risparmiare munizioni sul secondo colpo.",
		"Se ci vuole un altro colpo, lo si dà subito. Per rimuginare sul primo c'è tempo dopo.",
	},
	["cls.hunter.muse.w32.debt.015"] = {
		"Dietro a una bestia ferita si va fino in fondo. Nel pantano, oltre l'ora di cena, nella valle accanto se è lì che porta.",
		"Non si comincia con una seconda bestia finché la prima è in giro che zoppica. La regola è corta. Le camminate che costa, no.",
	},
	["cls.hunter.muse.w32.debt.016"] = {
		"Finché ho le mani rosse non scherzo. Prima ci si lava, poi si fa i simpatici.",
		"Le risate sopra una carcassa si sentono da lontano. A me è capitato di cambiare sentiero per non arrivarci.",
	},
	["cls.hunter.muse.w32.debt.017"] = {
		"Preso, abbattuto, tirato giù. Chi caccia ha una dozzina di parole per dirlo, e gira sempre al largo da quella giusta.",
		"È caduto, dico, come se avesse inciampato.",
	},
	["cls.hunter.muse.w32.debt.018"] = {
		"Lo racconto della sua vera misura. È l'ultima cortesia che posso fargli, e mi rovina la storia.",
		"A ogni racconto il cinghiale cresce di due spanne. Lasciategli la dignità di un cinghiale qualunque.",
	},
	["cls.hunter.muse.w32.debt.019"] = {
		"Il resto del branco scappa, si ferma, si volta, e dopo un po' bruca. Chi resta lì in piedi sono io.",
		"Quanto dura il lutto di un branco? L'ho contato. Meno che allacciarsi uno stivale, e non so dire se sia saggezza.",
	},
	["cls.hunter.muse.w32.debt.020"] = {
		"Certe pelli rendono meno della birra che bevo dopo averle vendute. Ci ho fatto caso. La birra la bevo lo stesso.",
		"Una vita intera, raschiata, stirata sul telaio e seccata: quattro monete di rame, e chi compra sospira pure.",
	},
	["cls.hunter.muse.w32.debt.021"] = {
		"Chi compra le braciole deve quanto devo io. Solo che paga qualcuno perché se ne ricordi al posto suo.",
		"Al banco del macellaio non vedo mai facce dispiaciute. Pazienza. Vorrei almeno vederne qualcuna affamata.",
	},
	["cls.hunter.muse.w32.debt.022"] = {
		"Ai corvi lascio la loro parte. Non è bontà d'animo: c'erano prima di me, e sanno dove dormo.",
		"La parte dei corvi chiamiamola pedaggio. Non ho mai visto nessuno discutere con un gabelliere che vola.",
	},
	["cls.hunter.muse.w32.debt.023"] = {
		"Certi pescatori ridanno le lische al fiume, perché si ricordi come si fa un altro pesce. Se funzioni non so. I pesci ci sono sempre.",
		"Lische nell'acqua corrente, testa a monte: usanza di pescatori. Il motivo non me l'ha saputo dire nessuno, e nessuno se ne dimenticava.",
	},
	["cls.hunter.muse.w32.debt.024"] = {
		"Sento dire che la preda si offre a chi la merita. Io una con la faccia di chi si offre devo ancora incontrarla.",
		"Se le bestie si concedessero volentieri, correrebbero nell'altra direzione. È una storia inventata per dormire meglio.",
	},
	["cls.hunter.muse.w32.debt.025"] = {
		"Fra i vecchi conciatori c'è chi crede che la preda ti cammini dietro per tre giorni. Là dietro ci sarà una bella ressa.",
		"Ti segue per tre giorni, giurano i conciatori, per vedere che cosa ne fai. Mi sono {g:sorpreso|sorpresa} a mettere in ordine.",
	},
	["cls.hunter.muse.w32.debt.026"] = {
		"Secondo una storia di trappolatori, alla fine ti aspettano tutte, le bestie che hai preso, con una domanda ciascuna. Vorrei saperla prima.",
		"E se alla fine potessero farmi una domanda? A che ti serviva? Per quasi tutte saprei rispondere. Per quasi tutte.",
	},
	["cls.hunter.muse.w32.debt.027"] = {
		"si guarda alle spalle senza allarme, come chi passa davanti a una bottega dove ha lasciato un conto aperto.",
		"si volta con l'aria di chi aspetta che gli presentino il conto.",
	},
	["cls.hunter.muse.w32.debt.028"] = {
		"rovescia una tasca e lascia le briciole dove qualcosa di piccolo le troverà di sicuro.",
		"stacca un angolo da una galletta, lo posa dove non passano stivali e non dà spiegazioni.",
	},
	["cls.hunter.muse.w32.debt.029"] = {
		"china appena il capo verso nessuno, come si fa con un creditore che ha avuto molta pazienza.",
		"mormora qualche parola di quelle che si dicono sopra un piatto o sopra una tomba, troppo piano per capire quale delle due.",
	},
	["cls.hunter.muse.w32.debt.030"] = {
		"mette avanti i due palmi, pari, come i piatti di una bilancia, e si acciglia quando uno sembra scendere.",
		"guarda una mano e poi l'altra, come se le avessero raccontato lo stesso fatto in due modi diversi.",
	},
	["cls.hunter.muse.w32.debt.031"] = {
		"fa scorrere fra le dita un cordino pieno di nodi, e su certi nodi va più piano.",
		"tira fuori un pezzo di spago, ci fa un nodo, lo soppesa nel palmo e lo rimette via.",
		"trova un vecchio nodo in un laccio e prova a scioglierlo, poi sembra ricordarsi a cosa serve e lo stringe meglio.",
	},
	["cls.hunter.muse.w32.debt.032"] = {
		"si strofina l'unghia del pollice, che è già pulita.",
		"si passa i palmi sui fianchi, li guarda e li pulisce un'altra volta, anche se sopra non c'è niente.",
	},
	["cls.hunter.muse.w32.debt.033"] = {
		"va per mettersi dalla solita parte, ci ripensa e sceglie l'altra, come una bestia che si è accorta del proprio sentiero.",
		"cambia posto senza un perché, si direbbe solo per non farsi trovare dove sarebbe logico cercare.",
	},
	["cls.hunter.muse.w32.debt.034"] = {
		"alza la mano su qualcosa che passeggia sul suo polso, si interroga un attimo sulla giustizia del gesto e colpisce.",
		"soffia via qualcosa di minuscolo dal dorso della mano, con lo sguardo di chi avverte una volta sola.",
	},
	["cls.hunter.muse.w32.debt.035"] = {
		"Perché caccio? Perché mi piace sapere quanto è costata la cena, e chi l'ha pagata.",
		"Dietro ogni spezzatino del mondo c'è qualcuno che ha ucciso. Per il mio, almeno, so a chi chiederne conto.",
	},
	["cls.hunter.muse.w32.debt.036"] = {
		"Se qualcosa vorrà prendermi, dovrà passare dai rovi. So bene dove a me non piace inseguire.",
		"Dalle lepri ho imparato a svoltare quando non ha senso svoltare. Me lo tengo da parte per quando la lepre sarò io.",
	},
	["cls.hunter.muse.w32.debt.037"] = {
		"Il pungiglione lavora piano. Quello che comincio così, mi tocca finirlo con qualcosa di più svelto.",
		"Il veleno fa il lavoro mentre io sto a guardare. Quanto mi faccia comodo, non mi è mai piaciuto.",
	},
	["cls.hunter.muse.w32.debt.038"] = {
		"Dopo tanti anni credevo che gli ultimi passi verso la preda si accorciassero. Sono sempre gli stessi.",
		"Anni di mestiere, e dopo mi manca ancora la voglia di parlare. Il giorno che non succede, meglio cambiare lavoro.",
		"Mi chiedono quante, dopo tutti questi anni. Ho smesso di contarle apposta, e so più o meno quando.",
	},
	["cls.hunter.muse.w32.debt.039"] = {
		"Che cosa si deve a chi è già morto e cammina lo stesso? Una seconda fine più breve della prima, immagino.",
		"Né pelle né carne, non servono a nessuno. Eppure le ossa preferisco metterle a riposo che spargerle in giro.",
	},
	["cls.hunter.muse.w32.debt.040"] = {
		"Mi è capitato di dire grazie a una macchina, dopo averla fermata. Era stata una fine rapida, e lasciava delle ottime viti.",
		"A una macchina non si deve niente. Però il cappuccio me lo tolgo. È l'abitudine.",
	},
	["cls.hunter.muse.w32.debt.041"] = {
		"I piccoli li lascio crescere. Molto nobile, finché non si pensa a chi conta di mangiare l'anno prossimo.",
		"La mia bontà ha una pancia. Cerco di non guardarla troppo.",
		"Che sia pietà o dispensa piena, al cerbiatto va bene in tutti e due i casi.",
	},
	["cls.hunter.muse.w32.debt.042"] = {
		"Si porta in spalla, non si trascina. Sì, pesa di più. È giusto che pesi.",
		"Un ospite non lo si trascina nel fango per una gamba. Un cervo nemmeno.",
	},
	["cls.hunter.muse.w32.debt.043"] = {
		"Capita che cada quella sbagliata. Nessuna regola dice che cosa fare dopo. Si fa il solito lavoro, con le mani più goffe.",
		"Uno sbaglio si scuoia, si sala e si porta via come il resto. Pesa solo in un altro modo.",
	},
	["cls.hunter.muse.w32.debt.044"] = {
		"Se un cervo ti attraversa un sogno senza scappare, dicono i trappolatori, sei {g:perdonato|perdonata}. I miei brucano in fondo e non alzano la testa.",
		"Nei sogni non ho mai l'arma con me. Allora si avvicinano tutti, proprio tutti, e non mi chiedono niente.",
	},
	["cls.hunter.muse.w32.debt.045"] = {
		"si pizzica l'avambraccio con aria pensosa, come per valutare che razza di pasto ne verrebbe fuori.",
		"si tasta le costole come farebbe un cuoco e sembra prendersela un po' per il responso.",
	},
	["cls.hunter.muse.w32.debt.046"] = {
		"Qualcuno fa un lavoro più pulito del mio e io mi sento {g:derubato|derubata}. Il cervo, immagino, la vede diversamente.",
		"L'invidia per il bel tiro di un altro è una bestiola brutta. Non le do da mangiare e campa lo stesso.",
	},
	["cls.hunter.muse.w32.ear.001"] = {
		"I rumori stanno a strati, come le cipolle. Tolgo quello vicino, poi quello di mezzo, e sotto ce n'è uno sottile e lontano che c'era fin dall'inizio.",
		"Prima sento ciò che ho accanto. Poi quello che c'è dietro. Il terzo strato si fa desiderare, e di solito è proprio quello che cercavo.",
	},
	["cls.hunter.muse.w32.ear.002"] = {
		"In un posto davvero muto il chiasso lo faccio io: il polso, la saliva, il colletto che scricchiola. Non immaginavo di essere una fanfara.",
		"Lontano da ogni rumore comincio a sentirmi il sangue nelle orecchie. Un vicino di casa pessimo. Per fortuna non si riposa mai.",
	},
	["cls.hunter.muse.w32.ear.003"] = {
		"Non sussurrare, che i sussurri viaggiano. Borbotta, come fanno le persone perbene.",
		"Se proprio devi parlare, voce bassa e piatta. Tutte quelle esse si sentono da una parte all'altra di un campo.",
	},
	["cls.hunter.muse.w32.ear.004"] = {
		"L'eco è un bugiardo beneducato: ripete tutto parola per parola e poi ti dà l'indirizzo sbagliato.",
		"Fra due pareti un suono arriva due volte, e la seconda dalla parte sbagliata. Mi fido della prima e all'altra non do retta.",
		"La pietra fa il giocoliere coi rumori. Quando uno mi arriva so benissimo che cos'era, e da dove venisse non ne ho idea.",
	},
	["cls.hunter.muse.w32.ear.005"] = {
		"si mette una mano a conchiglia dietro un orecchio, poi dietro l'altro, e sembra confrontare le due versioni.",
		"schiude appena le labbra, come chi vuole sentire meglio, e resta così per qualche lento respiro.",
	},
	["cls.hunter.muse.w32.ear.006"] = {
		"Un odore sa ridarmi un pomeriggio intero, e dimenticarsi di dirmi quale fosse e chi c'era.",
		"A volte basta una zaffata, fumo, lana bagnata, menta pestata, e per un attimo sono altrove. Il naso conserva i ricordi senza etichetta.",
	},
	["cls.hunter.muse.w32.ear.007"] = {
		"Il naso smette di segnalare quello che sente di continuo. Quindi non so che odore ho. Potrei chiederlo, ma la gente è gentile. Oppure no.",
		"Che strano: l'unico odore che non riesco a cogliere è il mio. Chiunque abbia un muso lo sa a memoria, e a me tocca fidarmi.",
	},
	["cls.hunter.muse.w32.ear.008"] = {
		"si porta la manica al naso, esamina la questione con grande serietà e la riabbassa senza rendere noto il verdetto.",
		"si annusa il colletto, ci pensa, annusa un'altra volta e fa una smorfia che potrebbe voler dire qualunque cosa.",
	},
	["cls.hunter.muse.w32.ear.009"] = {
		"La coda dell'occhio è svelta ma tonta. Grida che qualcosa si è mosso, e non sa dirmi se era un cervo o una tenda.",
		"Ai margini della vista non ci sono colori né nomi, solo fremiti. Poi li guardo in faccia, e una volta su due erano uno straccio appeso a un chiodo.",
	},
	["cls.hunter.muse.w32.ear.010"] = {
		"Le cose fioche spariscono, se le fisso. Guardo un po' più a sinistra, come se non m'importasse, e ricompaiono.",
		"Con poca luce, mai puntare gli occhi su quello che vuoi vedere. Guarda lì accanto, e lascia che entri dalla porta di servizio.",
	},
	["cls.hunter.muse.w32.ear.011"] = {
		"I miei occhi trovano facce dappertutto: in un nodo del legno, in una macchia, in un mucchio di sassi. Certe mi guardano con delusione.",
		"Due punti scuri e una crepa, e giurerei che qualcosa mi fissa. Una volta ho abbassato lo sguardo davanti a una rapa.",
		"Quando in un'asse è spuntata una faccia, non c'è verso di farla tornare un'asse.",
	},
	["cls.hunter.muse.w32.ear.012"] = {
		"lascia che lo sguardo si allarghi e si sciolga, senza posarsi su niente e senza perdersi quasi nulla.",
		"smette di guardare le cose una per una e, per un po', sembra limitarsi a tenere gli occhi aperti.",
	},
	["cls.hunter.muse.w32.ear.013"] = {
		"Sull'acqua tutto sembra più vicino del vero. In salita, più lontano. In mezzo a due cose strette, vai a sapere. Prima correggo l'occhio, poi gli credo.",
		"Quello che si vede oltre una distesa piatta e vuota pare a portata di mano. Macché. Aggiungo un terzo, e di solito resto corto lo stesso.",
		"Le cose chiare si fanno avanti, quelle smorte restano indietro, e magari stanno fianco a fianco. L'occhio misura a simpatia.",
	},
	["cls.hunter.muse.w32.ear.014"] = {
		"alza il pollice a braccio teso, chiude un occhio, poi l'altro, e guarda il pollice saltare di qua e di là.",
		"prende le misure di qualcosa di lontano con un dito alzato, muove le labbra come per fare un conto, e il risultato non sembra convincere.",
	},
	["cls.hunter.muse.w32.ear.015"] = {
		"Era grosso così. Avevo paura, quindi togli un terzo.",
		"Mai fidarsi delle misure prese scappando. Comprese le mie. Anzi, a cominciare dalle mie.",
	},
	["cls.hunter.muse.w32.ear.016"] = {
		"La paura affina l'udito e guasta il giudizio. Sento tutto, e tutto quanto viene a prendere me.",
		"Un falso allarme ne prepara un secondo. Dopo il terzo mi fa scattare in piedi anche una briciola che cade.",
		"Dopo un bello spavento, ogni mantello appeso a un chiodo è qualcuno.",
	},
	["cls.hunter.muse.w32.ear.017"] = {
		"Se non rispondo, è perché sto ascoltando. Solo, non te.",
		"Di quello che dice la gente sento ogni parola. Sento anche cardini, cucchiai e denti cariati, e mi serve un attimo per metterli in ordine.",
	},
	["cls.hunter.muse.w32.ear.018"] = {
		"I passi hanno una calligrafia. Uno striscia il tacco, uno porta un peso a sinistra, e quelli leggeri e svelti hanno sempre dei debiti.",
		"Dammi un pavimento di legno e una parete sottile, e ti dico chi è stanco, chi ha fretta e chi fa finta di niente.",
		"Chi porta addosso un mazzo di chiavi è convinto che nessuno lo sappia.",
	},
	["cls.hunter.muse.w32.ear.019"] = {
		"Un rumore costante lo noti quando smette. Allora nel silenzio resta un buco, preciso preciso della forma di quello che c'era.",
		"Si può dormire accanto alla ruota di un mulino e svegliarsi appena si ferma. L'orecchio tiene i conti, e non te ne fa parola.",
	},
	["cls.hunter.muse.w32.ear.020"] = {
		"L'attenzione è come una mano. Aperta, sente un po' di tutto. Chiusa, stringe forte una cosa sola. Tutte e due insieme non mi sono mai riuscite.",
		"Più fisso un punto, più il resto del mondo potrebbe mettersi a ballare alle mie spalle.",
		"Di attenzione ce n'è una certa quantità a testa. Se la spendi tutta nelle orecchie, vai a sbattere contro lo stipite.",
	},
	["cls.hunter.muse.w32.ear.021"] = {
		"Prestavo attenzione. Poi ho cominciato ad ammirare quanta ne prestavo, ed è lì che l'ho persa.",
		"Ma dov'ero finora? Gli occhi aperti e nessuno dietro. Poteva passarmi davanti una processione, coi tamburi.",
	},
	["cls.hunter.muse.w32.ear.022"] = {
		"Qualunque rumore con abbastanza buchi, prima o poi, dice il mio nome: l'acqua in un tubo, una ruota storta, una folla. Non rispondo più.",
		"Avrei giurato che qualcuno mi chiamasse. Nessuno. L'orecchio si sente solo prima di me.",
	},
	["cls.hunter.muse.w32.ear.023"] = {
		"Silenzio. No, niente. È che mi piace controllare.",
		"Hai sentito? Bene. Nemmeno io, ma mi serviva una conferma.",
	},
	["cls.hunter.muse.w32.ear.024"] = {
		"posa il palmo sulla prima cosa solida che trova e ce lo lascia, come a cercare un tremito.",
		"appoggia la punta delle dita su una superficie dura, con la leggerezza di una mosca, e aspetta che dica qualcosa.",
	},
	["cls.hunter.muse.w32.ear.025"] = {
		"schiocca la lingua una volta e ascolta in che modo il suono ritorna.",
		"accenna una nota bassa, una sola, si interrompe e sta a sentire che cosa ne fa il posto.",
		"schiocca piano le dita accanto a un orecchio, poi accanto all'altro: a quanto pare, sono tutti e due in servizio.",
	},
	["cls.hunter.muse.w32.ear.026"] = {
		"L'aria ha un sapore, se la lasci un attimo sulla lingua: ferro, polvere, qualcosa di verde. Poi chiudo la bocca, così nessuno fa domande.",
		"Conviene respirare con la bocca, oltre che col naso. Metà di quello che la gente chiama odore lo sente la lingua, e nessuno la ringrazia mai.",
	},
	["cls.hunter.muse.w32.ear.027"] = {
		"Gli sbagli più grossi li ho fatti guardando dritto la cosa, con una lampada accanto.",
		"Se occhi e orecchie non vanno d'accordo, chiedo al naso. Se sono d'accordo tutti e tre al primo colpo, comincio a preoccuparmi.",
	},
	["cls.hunter.muse.w32.ear.028"] = {
		"Mi lavo, mi entra l'acqua in un orecchio, e addio metà del mestiere. Il lato sinistro del mondo è finito sotto una coperta.",
		"Saltellare su una gamba, piegare la testa, darsi colpi sulla tempia. Tanta dignità spesa per una goccia in un orecchio.",
	},
	["cls.hunter.muse.w32.ear.029"] = {
		"A fissarlo abbastanza, un ceppo si mette a respirare. Gli concedo tre occhiate con una pausa in mezzo. Se respira anche dopo, non era un ceppo.",
		"L'occhio fisso si stanca, e quando è stanco fa strisciare le cose. Distogli lo sguardo, conta, torna a guardare. Chi si è mosso davvero, si sarà mosso.",
	},
	["cls.hunter.muse.w32.ear.030"] = {
		"Quando richiamo il senso con cui trovo le bestie, lo so e basta: una di là, due di qua. Quale parte di me lo sappia, non l'ho mai capito.",
		"Né suono, né odore, né vista, eppure eccola: una certezza tiepida, da un lato. L'animale so indicarlo. Il senso con cui lo trovo, no.",
	},
	["cls.hunter.muse.w32.ear.031"] = {
		"La parte strana del mandare lontano la vista è il ritorno. Per un respiro o due le mie stesse mani mi sembrano enormi.",
		"Dopo aver guardato da così lontano, rientro nei miei occhi come in una stanzetta col soffitto basso. Finisce che chino la testa.",
	},
	["cls.hunter.muse.w32.ear.032"] = {
		"Visto che non me l'hai mai chiesto: sì, ti sento sempre quando mastichi.",
		"Esiste chi mangia in silenzio, ed esiste chi si siede accanto a me.",
	},
	["cls.hunter.muse.w32.ear.033"] = {
		"I vecchi cacciatori sostengono che la paura abbia un odore. Di paura ne ho annusata parecchia, compresa la mia, e ho sentito solo sudore.",
		"C'è chi giura di fiutare le bugie. Se fosse vero, nei mercati non si respirerebbe.",
	},
	["cls.hunter.muse.w32.ear.034"] = {
		"sbatte forte le palpebre, cerca la cosa più lontana che si veda e ci riposa sopra gli occhi come su un cuscino.",
		"si preme i palmi sulle palpebre, aspetta, poi ricomincia a guardare lo stesso identico punto.",
		"si stringe la radice del naso fra due dita e tiene gli occhi chiusi due respiri più di quanto basti a un battito di ciglia.",
	},
	["cls.hunter.muse.w32.ear.035"] = {
		"chiude gli occhi e gira il viso poco per volta, con una sosta a ogni grado, come una chiave che cerca la sua serratura.",
		"ascolta a mento basso e occhi chiusi, con una piccola ruga in fronte ogni volta che due suoni si accavallano.",
	},
	["cls.hunter.muse.w32.ear.036"] = {
		"conta qualcosa sulle dita, una per ogni suono, e prima dell'ultima si ferma a lungo.",
		"alza un dito, poi un secondo, sempre in ascolto, e al terzo non arriva mai.",
	},
	["cls.hunter.muse.w32.ear.037"] = {
		"si blocca con la mano a mezza strada dal viso, ascolta, poi va a finire di grattarsi come se niente fosse.",
		"interrompe uno sbadiglio a metà, {g:attento|attenta} a qualcosa, poi torna indietro a prendersi l'altra metà.",
	},
	["cls.hunter.muse.w32.ear.038"] = {
		"strofina pollice e indice, li annusa, poi li strofina un'altra volta, più piano.",
		"si porta un polpastrello alla lingua, ci riflette su e si pulisce il dito nella manica.",
	},
	["cls.hunter.muse.w32.ear.039"] = {
		"Mettiti alla mia sinistra, per favore. L'orecchio buono è il destro, e lo tengo da parte.",
		"Se giro la testa mentre parli, è un complimento: ti sto dando l'orecchio migliore.",
	},
	["cls.hunter.muse.w32.ear.040"] = {
		"Se dico che sento ferro vecchio, può anche essere minestra. Pure il mio naso ha le sue giornate.",
		"Del mio naso ti puoi fidare. Ha sbagliato sul pesce, sulle cantine e su una duchessa; per il resto, mai.",
	},
	["cls.hunter.muse.w32.ear.041"] = {
		"Indica una cosa lontana. Ora chiudi un occhio. Il dito è saltato di lato? Allora a lavorare è sempre stato quello.",
		"Tutti hanno un occhio padrone e uno fannullone. Impara a distinguerli, prima di scommetterci dei soldi.",
	},
	["cls.hunter.muse.w32.ear.042"] = {
		"Non girarti. Dimmi che cosa hai alle spalle. No? Non lo sa mai nessuno.",
		"Chiudi gli occhi e dimmi quante porte hai passato. Visto? Gli occhi ce li hai, è che non gli chiedi mai niente.",
		"La gente guarda di continuo. Chiedile che cos'ha visto: più che altro, la punta dei propri piedi.",
	},
	["cls.hunter.muse.w32.ear.043"] = {
		"Quando la lampada si abbassa, il rosso è il primo colore ad andarsene. Il blu resta fino all'ultimo, come l'ospite che aiuta coi piatti.",
		"Nella penombra un panno rosso diventa nero, e uno celeste fa ancora chiaro. Da tenere a mente quando si sceglie una sciarpa.",
	},
	["cls.hunter.muse.w32.ear.044"] = {
		"Un gioco per le ore vuote: trovare cinque suoni. Tre arrivano subito. Il quarto si fa pregare. Il quinto, di solito, è il mio naso.",
		"Cerco sempre un suono in più di quelli che credo ci siano. C'era già, aspettava solo le presentazioni.",
		"Dai un nome a ogni rumore, poi togli i nomi. Rimane un mormorio largo con un'ammaccatura, ed è quella che merita un'occhiata.",
	},
	["cls.hunter.muse.w32.ear.045"] = {
		"Dopo tanti anni a strizzare gli occhi, per leggere mi serve un braccio più lungo, e i crinali lontani non sono mai stati così nitidi. La vista ha fatto la sua scelta.",
		"Anni di mira mi hanno scavato un lato della faccia più dell'altro. Chi non mi conosce crede che io dubiti di lui. Spesso è vero.",
	},
	["cls.hunter.muse.w32.folk.001"] = {
		"I mercanti di pelli le guardano controluce e sospirano prima ancora di trovare il buco. Il sospiro fa parte del prezzo.",
		"Quando chi compra fa la faccia da funerale davanti alle mie pelli, sta per offrirmi la metà. Più l'affare è buono, più soffre.",
		"Se le pelli fossero brutte come dice chi le compra, al mondo non ci sarebbe un paio di stivali.",
	},
	["cls.hunter.muse.w32.folk.002"] = {
		"Quando si tratta, il primo che guarda la porta ha perso. Io guardo il soffitto, che non tradisce nessuno.",
		"Il compratore dice la sua ultima offerta. Io ammiro il soffitto. Dietro l'ultima, di solito, ce n'è un'altra.",
	},
	["cls.hunter.muse.w32.folk.003"] = {
		"Tre bilance nello stesso mercato, tre pesi per la stessa pelle. O la pelle mangia, o qualcuno ha il pollice grasso.",
		"Guardate il pollice, mai la bilancia. Ho visto pollici far ingrassare un coniglio di mezzo chilo.",
	},
	["cls.hunter.muse.w32.folk.004"] = {
		"Un prezzo giusto al primo colpo mi agita più di un ladro. Torno a guardare la pelle e mi chiedo cosa mi sia sfuggito.",
		"Se un mercante paga subito quel che la merce vale, me ne vado cercando l'inganno. Non fa onore ai mercati, e neanche a me.",
	},
	["cls.hunter.muse.w32.folk.005"] = {
		"alza due dita davanti a nessuno, ci pensa su, e ne aggiunge un terzo: le prove di una trattativa.",
		"borbotta una cifra, scuote la testa come farebbe un compratore, e ne borbotta una un po' più bassa.",
	},
	["cls.hunter.muse.w32.folk.006"] = {
		"Vera pelle di drago, giurava. Lo conosco, quel drago. Fa il latte.",
		"Se è tinta di rosso e costa una fortuna, è pelle di drago. Gratta un po', ed è una mucca che ha fatto carriera.",
		"Scaglie di drago vendute a dozzine, su una bancarella. Ho mangiato pesci che ne avevano di migliori.",
	},
	["cls.hunter.muse.w32.folk.007"] = {
		"Il padrone tratta. Il garzone, annoiato e sincero, ti dice a quanto la rivende. Io parlo sempre col garzone.",
		"Per sapere il prezzo vero di una cosa aspetto che il padrone vada nel retro, e lo chiedo a chi sta spazzando.",
	},
	["cls.hunter.muse.w32.folk.008"] = {
		"Chi cerca una guida vuole sapere tre cose: quanto è lontano, quanto è pericoloso, e se lungo la strada ci si può sedere.",
		"Quanto manca, chiedono alla guida. Qualunque cosa tu risponda, alla prima curva lo richiedono.",
		"A chi vuole una guida bisognerebbe far portare la sua borsa da un capo all'altro del cortile. Si risparmierebbe un bel viaggio a tutti.",
	},
	["cls.hunter.muse.w32.folk.009"] = {
		"Se mi prendete come guida c'è una regola sola: la guida sta davanti. Non immaginate quanti la trovino difficile.",
		"C'è chi paga una guida e poi le cammina davanti. Io seguo. Il compenso è lo stesso.",
	},
	["cls.hunter.muse.w32.folk.010"] = {
		"Io vengo dalla campagna, dice il cliente, e sai già chi si siederà sulle ortiche prima della prima sosta.",
		"Attenzione al viaggiatore che ha letto un libro sulla natura. Vorrà insegnarti quali funghi sono buoni.",
	},
	["cls.hunter.muse.w32.folk.011"] = {
		"Chi segue una guida dovrebbe dettare il passo senza accorgersene. Al primo fiato corto mi fermo ad allacciare uno stivale che è già allacciato.",
		"Una brava guida si stanca apposta. Così chi resta indietro non deve confessarlo.",
	},
	["cls.hunter.muse.w32.folk.012"] = {
		"traccia col dito un percorso sul palmo, si ferma a metà e ricomincia, come a spiegarlo a qualcuno che proprio non capisce.",
		"indica a sinistra, poi a destra, poi ancora a sinistra, dando indicazioni a un viandante che non c'è.",
	},
	["cls.hunter.muse.w32.folk.013"] = {
		"Le guardie restano dove le mettono e guardano la stessa strada finché non vuol dire più niente. Io non ci riuscirei. Ci penso, quando una mi risponde male.",
		"Una guardia al portone vede in una settimana più facce di quante ne vorrei vedere in tutta la vita, e a ognuna deve chiedere cosa vuole.",
	},
	["cls.hunter.muse.w32.folk.014"] = {
		"Le guardie chiedono sempre cosa c'è nel sacco. Di solito una volta sola.",
		"Cosa c'è nel sacco, fa la guardia. Glielo dico. Vuole vedere. Poi vorrebbe non aver visto.",
		"Io e il mio sacco passiamo qualunque portone in fretta. È l'odore: le guardie ne hanno un gran rispetto.",
	},
	["cls.hunter.muse.w32.folk.015"] = {
		"si raddrizza e si compone la faccia di chi non ha nulla da dichiarare, poi la smonta, inutilizzata.",
		"prova un'aria innocente, di quelle che si tengono per guardie e gabellieri, e la rimette via.",
	},
	["cls.hunter.muse.w32.folk.016"] = {
		"I bambini fanno le domande buone. Un pesce lo sa, di essere bagnato? Ci sto ancora pensando su.",
		"I lupi hanno un preferito? I serpenti si annoiano? I grandi mi chiedono quanto rende una pelle. Preferisco i bambini.",
		"Un bambino voleva sapere se i ragni vanno fieri delle loro tele. Ho promesso di informarmi, e dicevo sul serio.",
	},
	["cls.hunter.muse.w32.folk.017"] = {
		"I bambini vogliono sapere qual è l'animale più pericoloso. L'oca, dico. Ridono. Si vede che l'oca non la conoscono.",
		"La bestia peggiore di tutte? Una mucca col vitello. Nessuno ci crede, finché non si ritrova su un albero.",
	},
	["cls.hunter.muse.w32.folk.018"] = {
		"Nessuno pedina come un bambino dietro a un gatto. Pessimo piano, troppo rumore, e nemmeno un dubbio su come finirà.",
		"Il bambino che mi segue in punta di piedi al mercato crede che non l'abbia visto. Rallento un po'. Sarebbe scortese seminare un segugio così.",
	},
	["cls.hunter.muse.w32.folk.019"] = {
		"Ha sentito male? chiede il bambino, e indica la pelle. I genitori tossiscono. Io rispondo, perché è l'unica domanda che se lo merita.",
		"I grandi chiedono come l'ho presa. I bambini chiedono se era triste. Una risposta pronta ce l'ho solo per i primi.",
	},
	["cls.hunter.muse.w32.folk.020"] = {
		"Se a cena c'è chi va a caccia, qualcuno gli metterà in mano il coltello dell'arrosto. Anch'io ero lì per stare {g:seduto|seduta}.",
		"A tavola l'arrosto lo fanno tagliare a me, come se ci avessero già presentati.",
		"C'è un momento, in ogni cena, in cui tutti guardano l'arrosto e poi me. Ho imparato ad arrivare a carne già tagliata.",
	},
	["cls.hunter.muse.w32.folk.021"] = {
		"Vogliono una storia di caccia prima della minestra, e prima della carne vogliono che smetta.",
		"Racconta, dicono, e non saltare niente. Io non salto niente. Così di stufato ne resta di più.",
	},
	["cls.hunter.muse.w32.folk.022"] = {
		"C'è sempre un posto con le spalle alla porta, ed è sempre quello dell'ospite. Mi ci siedo e non mi godo niente.",
		"Pur di avere la porta davanti ho scambiato la sedia con tavolate intere di sconosciuti. Dico che è per lo spiffero.",
	},
	["cls.hunter.muse.w32.folk.023"] = {
		"fa le prove di un sorriso da salotto, lo controlla con due dita, e pare trovarlo di una misura troppo grande.",
		"scopre i denti in modo socievole, ci ripensa, e si accontenta di un cenno.",
	},
	["cls.hunter.muse.w32.folk.024"] = {
		"Quattro forchette per un piatto solo. Di quel volatile so il nome di ogni ossicino, ma a tavola nessuno chiede del volatile.",
		"Nelle case eleganti c'è una regola per ogni cucchiaio. Io tengo d'occhio la padrona di casa e la seguo a mezzo respiro. Pedinare serve.",
	},
	["cls.hunter.muse.w32.folk.025"] = {
		"La lista dice coniglio. Io ho guardato le ossa. Il gatto, fossi in voi, lo terrei d'occhio. Se c'è ancora un gatto.",
		"Gli osti smettono di dire coniglio quando chiedo di vedere le zampe.",
	},
	["cls.hunter.muse.w32.folk.026"] = {
		"Una signora con una volpe al collo mi ha spiegato che cacciare è crudele. La volpe non ha fatto commenti.",
		"Chi lo chiama un mestiere brutale di solito lo dice a bocca piena. Io annuisco. Poi chiedo cosa c'è nel pasticcio.",
	},
	["cls.hunter.muse.w32.folk.027"] = {
		"I cuochi sono gli unici a prendere in mano una lepre come si deve: una mano sotto, come se contasse ancora. Coi cuochi vado d'accordo.",
		"Un bravo cuoco gira la carne una volta, ci preme il pollice e sa cosa mangiava. Conosco segugi che leggono peggio.",
	},
	["cls.hunter.muse.w32.folk.028"] = {
		"muove le labbra facendo tutte e due le parti di una conversazione educata, e nella seconda perde il filo.",
		"mormora un saluto, poi la risposta, poi alza le spalle, come se la visita fosse tutta lì.",
	},
	["cls.hunter.muse.w32.folk.029"] = {
		"È subito lì, dice il contadino, e allarga un braccio. Subito lì è mezza giornata più un fiume.",
		"Indicazioni di paese: gira dove c'era il mulino, e poi dritto fin dove dormiva il cane. Per capirle bisogna esserci nati.",
		"Chiedi la strada a tre del posto e ne avrai quattro, una allagata. Però escono fino al cancello per dirtelo, e questo mi piace.",
	},
	["cls.hunter.muse.w32.folk.030"] = {
		"A sentire i contadini, ogni volpe che entra in un pollaio è grossa come un vitello. Un ladro piccolo non me l'hanno mai descritto.",
		"Per il contadino era un lupo enorme con gli occhi di brace. Per le impronte era il cane del vicino, e si era anche pulito le zampe.",
	},
	["cls.hunter.muse.w32.folk.031"] = {
		"Prima i contadini non vogliono più vedere un lupo. Due primavere dopo vogliono che qualcuno pensi ai conigli.",
		"La volpe non manca a nessuno finché i topi non trovano il granaio. Allora mi chiedono, con molto garbo, se per caso conosco qualche volpe.",
	},
	["cls.hunter.muse.w32.folk.032"] = {
		"I contadini pagano in uova. Provate voi a seguire una pista con due dozzine di uova nello zaino.",
		"Cacci via un cinghiale e ti pagano in rape. Di rape, più di una volta, ho posseduto una fortuna.",
		"Le monete tintinnano, il formaggio puzza, le uova si rompono. Un modo silenzioso di ringraziare chi caccia non l'hanno inventato.",
	},
	["cls.hunter.muse.w32.folk.033"] = {
		"Io so poco di molti paesi. Un contadino sa tutto di un campo solo: dove si allaga, dove fa i capricci, quale angolo s'è mangiato l'aratro di suo padre.",
		"C'è gente che cammina da una vita negli stessi quaranta solchi e trova sempre qualcosa di nuovo di cui lamentarsi. È sapere anche quello. Forse più profondo del mio.",
	},
	["cls.hunter.muse.w32.folk.034"] = {
		"Ci sono due specie di bracconieri, e li distingui dalla pentola. Uno prende una lepre per i figli. L'altro ne prende quaranta per le code.",
		"Se un uomo magro con un coniglio magro scappa appena mi vede, guardo da un'altra parte finché non ha finito di scappare.",
		"Il cervo era di un barone, la pentola di una vedova. Mi hanno chiesto di scoprire il colpevole. L'ho cercato con grande impegno dalla parte sbagliata.",
	},
	["cls.hunter.muse.w32.folk.035"] = {
		"Era già morto quando l'ho trovato, dice il bracconiere. È una malattia che prende i cervi ovunque lui vada.",
		"Tutti i bracconieri del mondo stanno cercando una mucca smarrita. La mucca non l'ha mai vista nessuno.",
	},
	["cls.hunter.muse.w32.folk.036"] = {
		"I maghi fanno il pane dal nulla, e del nulla ha il sapore. Detto questo, una pagnotta non l'ho mai rifiutata.",
		"Un mago arriva nel regno accanto prima che io abbia allacciato uno stivale. Poi mi chiede come faccio a stare così in pace. Cammino, gli dico.",
	},
	["cls.hunter.muse.w32.folk.037"] = {
		"Chiedete a un mago di accendere un focherello. Una volta sola. Da lontano, e salutate prima il pentolino.",
		"Un mago nei boschi si segue senza fatica: basta cercare l'orlo della veste. Ce n'è un pezzo ogni tre rovi.",
	},
	["cls.hunter.muse.w32.folk.038"] = {
		"Ho chiesto a un guerriero di fare piano. Si è tolto l'elmo, e gli è caduto.",
		"Un guerriero che striscia fa il rumore di una cucina che cade dalle scale, però lentamente, per educazione.",
		"Anche i guerrieri sussurrano. Si sentono benissimo dall'altra sponda del lago.",
	},
	["cls.hunter.muse.w32.folk.039"] = {
		"Dei guerrieri rido volentieri. Poi mi ricordo che tutto il loro piano è mettersi dove io non starei mai, e restarci.",
		"Ci vuole una testa particolare per vedere dei denti e andargli incontro. Le battute sui guerrieri le tengo per quando sono seduti, e la birra la pago io.",
	},
	["cls.hunter.muse.w32.folk.040"] = {
		"Due persone silenziose nello stesso corridoio: un ladro e io. Uno spavento a testa, poi un cenno, da colleghi.",
		"Coi ladri c'è stima reciproca, per via dei piedi. Dopo, comunque, conto le monete, e credo che lo prendano per un complimento.",
	},
	["cls.hunter.muse.w32.folk.041"] = {
		"Porta un prete nella natura e benedice tutto. La fonte, il mulo, le vespe. Le vespe non si sono commosse.",
		"Mi piace mangiare coi preti. Ringraziano sempre qualcuno per il cervo, e ogni tanto quel qualcuno sono io.",
	},
	["cls.hunter.muse.w32.folk.042"] = {
		"Il guaritore chiede com'è successo, e uno potrebbe dire una pantera. Di pantere ne ha sentite tante. Lui scrive: staccionata.",
		"I preti vedono la gente nei momenti peggiori e ancora chiedono notizie della mamma. Io vedo le bestie nei momenti migliori e non so come si chiama il vicino. C'è da pensarci.",
	},
	["cls.hunter.muse.w32.folk.043"] = {
		"Prima di mirare a un orso, io dico buongiorno. Se risponde è un druido, e ci risparmiamo tutti e due una figuraccia.",
		"I druidi dovrebbero portare un nastro. Dico solo che eviterebbe certe scuse imbarazzanti.",
		"Una volta ho visto un cervo alzare gli occhi al cielo. Da allora, coi cervi, uso le buone maniere.",
	},
	["cls.hunter.muse.w32.folk.044"] = {
		"I druidi sui miei indumenti di cuoio non dicono niente. Li guardano solo un attimo di troppo, come se avessero conosciuto il proprietario.",
		"Parla di caccia con un druido e ti darà ragione su tutto, con tristezza. Non ho mai perso una discussione con tanta dolcezza.",
	},
	["cls.hunter.muse.w32.folk.045"] = {
		"Quando passa uno stregone i cani cambiano strada e i cavalli guardano il muro. Di arti oscure so poco, ma dei cavalli mi fido.",
		"Gli stregoni a tavola sanno essere deliziosi. Io guardo il gatto dell'oste. Se esce il gatto, esco anch'io.",
	},
	["cls.hunter.muse.w32.folk.046"] = {
		"L'armatura lucida è una gran bella cosa. La ammirano da tre valli di distanza, e poi vengono a dirtelo di persona.",
		"I cavalieri si lucidano la corazza ogni giorno. È onesto, in fondo: nessuno può dire che mancasse l'avviso.",
	},
	["cls.hunter.muse.w32.folk.047"] = {
		"Chi ha una vocazione mi chiede come sopporto la mia. Il mago non reggerebbe il fango, il prete le uccisioni, il guerriero l'attesa. Io chiedo della loro e penso la stessa cosa.",
		"Mostra la stessa orma a un prete, a un ladro e a un soldato. Uno si chiede chi sia, uno se è ricco, uno quanti sono. Io penserei al tallone sinistro.",
	},
	["cls.hunter.muse.w32.folk.048"] = {
		"posa un piede con infinita cautela, poi l'altro facendo clang con la bocca: l'imitazione, riuscita, di qualcuno in armatura.",
		"agita le dita in aria con la solennità di un mago, aspetta che succeda qualcosa, e sembra {g:sollevato|sollevata} che non succeda niente.",
	},
	["cls.hunter.muse.w32.folk.049"] = {
		"Una folla davanti a una porta stretta fa come le pecore. Aspettano tutti, uno passa, e a quel punto tutti stavano già passando.",
		"In ogni folla c'è uno che si ferma in mezzo a pensare. Una mandria lo avrebbe calpestato. La gente dice permesso.",
		"La folla si apre per tre cose: un carro, una guardia, e chi porta qualcosa che gocciola.",
	},
	["cls.hunter.muse.w32.folk.050"] = {
		"So seguire uno sconosciuto in una piazza piena guardando solo come porta le spalle. Quello che non so fare è chiedergli come si chiama.",
		"Seguire le persone e seguire le bestie impegna lo stesso angolo della testa. Solo che con le persone mi viene da chiedere scusa.",
	},
	["cls.hunter.muse.w32.folk.051"] = {
		"Come va, dice la gente, e tira dritto. Io alla risposta ci pensavo. Era pronta quando loro erano già all'angolo.",
		"Se mi chiedi del tempo, io ti parlo del tempo. Ci ho messo un po' a capire che non lo voleva sapere nessuno.",
		"Anche le chiacchiere hanno una pista: il tempo, i prezzi, il ginocchio di qualcuno. Dopo il ginocchio si può andare via.",
	},
	["cls.hunter.muse.w32.folk.052"] = {
		"Se un cacciatore ti dice che in quella valle non c'è niente, segnati il nome della valle.",
		"Chiedi a chi caccia qual è il suo posto preferito e vedrai la faccia chiudersi come una borsa. Lo faccio anch'io. Parlo vagamente del nord.",
		"Tra trappolatori si dice: all'amico puoi mentire sulla palude, ma sul ghiaccio digli la verità.",
	},
	["cls.hunter.muse.w32.folk.053"] = {
		"Quattro cacciatori in una taverna e un solo tavolo d'angolo. È l'unica guerra che ho visto combattere arrivando in anticipo.",
		"Un raduno di cacciatori lo riconosci dalle sedie. Sono tutte contro il muro, e nessuno sente una parola.",
	},
	["cls.hunter.muse.w32.folk.054"] = {
		"Due cacciatori che si stimano non si raccontano le prede. Si raccontano le figuracce: il ramo, lo starnuto, lo stivale sbagliato.",
		"Di chi fa il mio mestiere apprezzo un bell'errore, raccontato senza giri di parole. Una buona giornata può capitare a chiunque.",
	},
	["cls.hunter.muse.w32.folk.055"] = {
		"Caccia nobiliare: quaranta cavalieri, sei corni e il pranzo freddo nei cestini. Il cervo è l'unico che è venuto da solo, e l'unico che preferirebbe non farsi notare.",
		"L'ha abbattuto il duca di persona, dicono. Uno l'ha trovato, uno l'ha spinto fin lì, uno reggeva il cappello. Poi il duca, di persona.",
	},
	["cls.hunter.muse.w32.folk.056"] = {
		"Un riccone voleva comprare un orso impagliato con tanto di storia. Gli ho venduto l'orso. Le storie si pagano a parte.",
		"C'è chi vuole la testa da appendere, ma senza la camminata. Io faccio pagare la camminata.",
		"Voleva un lupo impagliato con l'aria sorpresa. Hanno tutti l'aria sorpresa, signore.",
	},
	["cls.hunter.muse.w32.folk.057"] = {
		"La miglior vedetta di un paese è una vecchia alla finestra col lavoro a maglia. Sa chi zoppica, chi deve dei soldi e chi è rientrato dal vicolo di dietro.",
		"Vuoi sapere chi è passato? Lascia stare la guardia. Chiedi a chi sgrana piselli da ore sullo stesso scalino.",
	},
	["cls.hunter.muse.w32.folk.058"] = {
		"Vai avanti in ricognizione, dice l'ufficiale. È il modo gentile di scoprire che cosa mangia i cacciatori.",
		"Riferisco: tre accampamenti e un burrone. Ottimo lavoro, dice il capitano, e porta tutti nel burrone.",
	},
	["cls.hunter.muse.w32.folk.059"] = {
		"Lo scrivano che paga le taglie vuole le prove, contate e insaccate, e poi il sacco non lo tocca. Mi sono {g:offerto|offerta} di contarle sulla sua scrivania.",
		"Sei cinghiali, dico allo scrivano. Lui scrive sei, poi vuole sapere chi glielo garantisce. Apro il sacco. Non vuole sapere altro.",
	},
	["cls.hunter.muse.w32.folk.060"] = {
		"Per quasi tutti sono {g:il cacciatore|la cacciatrice} e basta: a chi paga non serve sapere altro. Io rispondo. Ogni tanto il mio nome me lo dico sottovoce, perché non si secchi.",
		"Tempo fa, tra la folla, mi hanno chiamato per nome, quello vero, e ci ho messo tre passi a voltarmi.",
	},
	["cls.hunter.muse.w32.folk.061"] = {
		"So buttarmi a terra così immobile che i lupi tirano dritto. Coi lupi funziona. Con l'ospite che vuole parlarmi di suo cugino non ha mai funzionato.",
		"Crollare come un cadavere inganna quasi tutto ciò che mi vuole uccidere. A una cena fa solo arrivare il guaritore.",
	},
	["cls.hunter.muse.w32.folk.062"] = {
		"Dopo tanti anni di strada, in ogni città c'è un bambino che è diventato la guardia. Mi chiede cosa c'è nel sacco, e io me lo ricordo che chiedeva cos'è un tasso.",
		"Certi osti li conosco da tre insegne e due mogli. In tutti questi anni non mi hanno chiesto altro che quante notti resto.",
	},
	["cls.hunter.muse.w32.folk.063"] = {
		"si porta una mano al petto e tira, a beneficio di nessuno, il sospiro straziante del mercante derubato.",
		"si pizzica la manica, la studia con un occhio solo e schiocca la lingua, come un compratore che ha trovato il difetto.",
		"fa la faccia addolorata di chi vende in perdita, la tiene un momento e annuisce, come se potesse andare.",
	},
	["cls.hunter.muse.w32.folk.064"] = {
		"conta dei nomi sulle dita, ne piega uno aggrottando la fronte e lo lascia piegato: qualcuno che deve ancora pagare.",
		"ripassa una lista a mezza voce, due di questo per il sarto, uno di quello per il cuoco, e al sarto perde il conto.",
	},
	["cls.hunter.muse.w32.folk.065"] = {
		"annuisce piano, aspetta, annuisce una seconda volta, col ritmo esatto di chi è prigioniero di una storia lunghissima.",
		"alza le sopracciglia verso il vuoto, mormora un ma pensa un po', e pare vergognarsi di quanto gli venga facile.",
		"soffoca uno sbadiglio a bocca chiusa e occhi educatamente spalancati, un'arte che si impara alle tavole altrui.",
	},
	["cls.hunter.muse.w32.folk.066"] = {
		"si scosta per lasciar passare qualcuno che non c'è, con un lieve cenno di cortesia, e poi prosegue.",
		"stringe la mano all'aria per prova: troppo forte, troppo piano, poi quanto basta per uno sconosciuto.",
	},
	["cls.hunter.muse.w32.folk.067"] = {
		"morde una moneta, controlla il segno del dente, e sembra quasi {g:dispiaciuto|dispiaciuta} che sia buona.",
		"si versa qualche moneta nel palmo, col pollice scosta quelle limate e le guarda come si guardano i cattivi vicini.",
		"strofina una moneta finché non spunta la faccia, studia la faccia, e la gira dall'altra parte.",
	},
	["cls.hunter.muse.w32.folk.068"] = {
		"si abbassa all'altezza di un bambino, prova una risposta sottovoce, scuote la testa e ne prova una più semplice.",
		"muove due dita alzate come orecchie di lepre, per un istante, e le richiude come se niente fosse.",
	},
	["cls.hunter.muse.w32.folk.069"] = {
		"sbuffa di colpo per una battuta sentita chissà quanto tempo fa e arrivata a destinazione solo adesso.",
		"comincia un nome, si ferma alla prima sillaba e schiocca piano le dita per richiamare il resto.",
		"fissa il vuoto con forza, come chi ha ritrovato una faccia senza il nome attaccato.",
	},
	["cls.hunter.muse.w32.folk.070"] = {
		"pianta i piedi, mento alto, sguardo lontano, come una sentinella, e resiste più o meno quattro respiri.",
		"batte un piede a terra e raddrizza le spalle come una guardia al portone, poi si affloscia con evidente sollievo.",
	},
	["cls.hunter.muse.w32.folk.071"] = {
		"prova delle scuse per uno steccato, parola per parola, e toglie il pezzo in cui la colpa era dello steccato.",
		"ripete scusa in tre modi, umile, cordiale e sbrigativo, e li boccia tutti e tre.",
	},
	["cls.hunter.muse.w32.folk.072"] = {
		"si liscia il colletto, tira un polsino, ci trova una macchia e lo rivolta, come se a casa di qualcuno fosse già in tavola.",
		"si pulisce le mani sul davanti, le ispeziona e nasconde la peggiore, come un ospite che sta per essere presentato.",
		"si liscia le sopracciglia con un pollice umido, senza risultati visibili, e si raddrizza come davanti a una padrona di casa.",
	},
	["cls.hunter.muse.w32.folk.073"] = {
		"scandisce due parole senza voce, larghe e lente, come si parla a un fabbro rimasto troppo a lungo accanto all'incudine.",
		"indica qualcosa, mima il martello, mostra due dita: un'ordinazione completa dal fabbro, e nemmeno un urlo.",
	},
	["cls.hunter.muse.w32.folk.074"] = {
		"si batte una mano sulla pancia e rifiuta un bis che nessuno ha offerto, poi sembra pentirsene.",
		"alza il palmo per un cortese no grazie, esita, e lo gira all'insù per accettare la torta immaginaria.",
	},
	["cls.hunter.muse.w32.forage.001"] = {
		"Le formiche portano le uova più in alto quando nessuno ha ancora un pensiero. Se traslocano loro, sposto anch'io la coperta.",
		"In fondo a una fila di formiche c'è qualcosa di dolce oppure qualcosa di morto. Conviene sapere quale dei due.",
	},
	["cls.hunter.muse.w32.forage.002"] = {
		"Un'ape a pieno bottino torna a casa in linea retta. Seguila e troverai l'albero, il miele e un gran numero di obiezioni.",
		"Chi va per miele dice che all'andata si cammina dietro alle api, e al ritorno parecchio davanti.",
	},
	["cls.hunter.muse.w32.forage.003"] = {
		"Se un fungo è bello, lascialo lì. Se è brutto, pure. Coi funghi non vado d'accordo.",
		"Conosco bene due funghi, e preferisco non allargare il giro.",
	},
	["cls.hunter.muse.w32.forage.004"] = {
		"Gli uccellini hanno un grido per il pericolo a terra e un altro per quello dall'alto. Al primo dei due, mi chiedo se parlino di me.",
		"Un richiamo alto e sottile vuol dire falco. Un cicaleccio di rimproveri vuol dire gatto, serpe, o qualcuno con gli stivali.",
	},
	["cls.hunter.muse.w32.forage.005"] = {
		"La ghiandaia ti segue per mezzo miglio e racconta a tutti chi sei. Il peggio è che non esagera.",
		"Non c'è vedetta più scrupolosa di una gazza che non ha altro da fare.",
		"I corvi commentano chiunque gli passi sotto. Ho deciso di non imparare la lingua.",
	},
	["cls.hunter.muse.w32.forage.006"] = {
		"I nidi in alto temono la volpe, quelli nascosti il falco. Un nido per terra allo scoperto non teme niente, o non ci ha pensato bene.",
		"Lo scricciolo fa il nido in uno stivale, in un teschio o in un elmo, e ci guadagnano tutti e tre.",
	},
	["cls.hunter.muse.w32.forage.007"] = {
		"si rigira tra le dita una spiga secca e separa i semi dalla pula con grande serietà.",
		"scuote qualche seme dal risvolto della manica, li conta sul palmo e li mette da parte in un pezzetto di stoffa.",
	},
	["cls.hunter.muse.w32.forage.008"] = {
		"tiene una piumetta per il calamo e la inclina finché non cambia colore.",
		"volta e rivolta una penna striata, poi dice il nome di un uccello, troppo piano per afferrarlo.",
	},
	["cls.hunter.muse.w32.forage.009"] = {
		"Una mandria ha la sua sentinella anche se nessuno l'ha nominata: è chi mastica più piano.",
		"Di un branco al pascolo conta le teste alzate. Quando lo sono tutte, vuol dire che anche il branco stava contando.",
	},
	["cls.hunter.muse.w32.forage.010"] = {
		"Le bocche grandi si prendono l'erba alta, le piccole quella sotto, e gli uccelli ciò che gli zoccoli smuovono. Nessuna cucina funziona così bene.",
		"Dietro a ogni kodo cammina una folla di uccelli, convinti che sia un aratro molto lento.",
	},
	["cls.hunter.muse.w32.forage.011"] = {
		"Una ragnatela sull'imbocco della tana vuol dire che non c'è nessuno, o nessuno che esca volentieri.",
		"Terra smossa, una radice rosicchiata, la soglia lisa: da una tana si capisce molto su chi tiene la casa.",
		"L'ingresso grande è per figura. Cerca il buco piccolo dietro ai rovi: là dentro qualcuno è già stato inseguito.",
	},
	["cls.hunter.muse.w32.forage.012"] = {
		"Scavata dal coniglio, allargata dal tasso, rubata dalla volpe. Ogni tana ha la sua storia.",
		"La volpe ti entra in casa, sporca dappertutto e aspetta che te ne vada tu. Gli osti conoscono il tipo.",
	},
	["cls.hunter.muse.w32.forage.013"] = {
		"Certe erbacce crescono bene solo dove le calpestano. Se le trovi in fila hai trovato un sentiero, chiunque dica il contrario.",
		"La piantaggine adora farsi camminare addosso. Gusti suoi, ma segna tutti i sentieri che vale la pena conoscere.",
	},
	["cls.hunter.muse.w32.forage.014"] = {
		"Quando tutti i cespugli sono pareggiati alla stessa altezza, non ringraziare il giardiniere. È qualcosa che bruca a collo teso.",
		"L'altezza del morso su un ramo ti dà la misura della bocca, e più o meno con quanta educazione andartene.",
	},
	["cls.hunter.muse.w32.forage.015"] = {
		"mastica adagio un gambo di menta secca, con l'aria di chi sta leggendo.",
		"tira fuori da un sacchetto una foglia secca, ne sbriciola un angolo, l'annusa e ripone il resto.",
	},
	["cls.hunter.muse.w32.forage.016"] = {
		"L'erborista sa che cosa cura una pianta. Io so chi verrà a mangiarsela.",
		"Tu vedi un fiore. Io vedo la cena di qualcuno, e subito dietro quella di qualcun altro.",
	},
	["cls.hunter.muse.w32.forage.017"] = {
		"Certi autunni le querce lasciano cadere tante ghiande che ingrassa tutto il bosco: i topi, le ghiandaie, i cinghiali e chi se li mangia.",
		"Un'annata magra di ghiande ai lupi arriva per ultima. Però arriva.",
	},
	["cls.hunter.muse.w32.forage.018"] = {
		"Distinguere uno sterco dall'altro è una vera arte. È che a tavola non sai mai quando parlarne.",
		"Dallo sterco ti dico chi era, quando è passato e che cosa c'era nel menù. Poi la gente cambia posto.",
		"No, l'uvetta non riesco a guardarla come la guardi tu. Colpa delle lepri.",
	},
	["cls.hunter.muse.w32.forage.019"] = {
		"Un avvoltoio che gira in tondo sta facendo una domanda. Dieci che scendono sono la risposta.",
		"I corvi vanno dietro ai lupi, ai cacciatori e agli eserciti, e dubito che si prendano il disturbo di distinguerli.",
	},
	["cls.hunter.muse.w32.forage.020"] = {
		"Il primo che passa toglie le ragnatele con la faccia. Il secondo la chiama una bella passeggiata.",
		"Ragnatele di traverso sul sentiero? Buona notizia: non è passato nessuno. Cattiva notizia: tocca a te.",
	},
	["cls.hunter.muse.w32.forage.021"] = {
		"Le rane sono sentinelle alla rovescia: finché strillano va tutto bene.",
		"Avvicinati a uno stagno e le rane si zittiscono, cominciando dalle più vicine. È come ascoltarsi camminare da fuori.",
	},
	["cls.hunter.muse.w32.forage.022"] = {
		"Al guado la mandria ci mette un'ora a decidere chi va per primo. I crocolisk adorano le riunioni.",
		"In una mandria nessuno vuole entrare in acqua per primo, e nessuno per ultimo. Chi ha i denti se n'è accorto.",
	},
	["cls.hunter.muse.w32.forage.023"] = {
		"Per qualche settimana all'anno ogni madre del paese è grossa il doppio. Io le lascio tutto lo spazio che vuole.",
		"La stagione dei cuccioli è la stagione dei giri larghi.",
	},
	["cls.hunter.muse.w32.forage.024"] = {
		"Nella stagione degli amori anche il cervo più furbo diventa scemo per un mese. Fa pena, e un po' lo si capisce.",
		"Un cervo si nasconde per quasi tutto l'anno, poi sale su un poggio e si mette a gridare che è solo. L'amore è un pessimo nascondiglio.",
	},
	["cls.hunter.muse.w32.forage.025"] = {
		"Quando i salmoni risalgono, ogni lite sul fiume è rimandata. Gli orsi pescano a pochi passi, e ognuno fa finta che il vicino sia un masso.",
		"I salmoni portano il mare fin sui monti, gli orsi lo trascinano nel bosco, e gli alberi ci ingrassano.",
	},
	["cls.hunter.muse.w32.forage.026"] = {
		"accenna tre note basse del richiamo di un uccello, sbaglia la terza e riparte dalla prima.",
		"fa schioccare la lingua in un crepitio secco, da uccello che protesta, poi assume un'aria innocente.",
	},
	["cls.hunter.muse.w32.forage.027"] = {
		"gira con cautela intorno a qualcosa di molto piccolo che va per i fatti suoi.",
		"osserva qualcosa di minuscolo camminare per terra fino alla sua fessura, e quando entra annuisce.",
	},
	["cls.hunter.muse.w32.forage.028"] = {
		"Le ortiche pungono, però poi ci fai la minestra. Non tutto ciò che punge può vantarsene.",
		"La foglia che calma il bruciore cresce proprio accanto all'ortica. Lì qualcuno ci ha pensato.",
	},
	["cls.hunter.muse.w32.forage.029"] = {
		"Un rovo è la locanda più sicura che ci sia, per chi è tanto piccolo da trovarci una stanza.",
		"I rovi tengono fuori volpi, mucche e me. Gli scriccioli, dentro, non si lamentano.",
	},
	["cls.hunter.muse.w32.forage.030"] = {
		"Un albero morto ha più inquilini di uno vivo: gli scarabei, poi i picchi per gli scarabei, poi le civette nelle vecchie stanze dei picchi.",
		"In una foresta nessuno ha tanto da fare quanto un tronco caduto.",
		"C'è chi toglie il legno morto per mettere in ordine il bosco, e poi si domanda dove siano finite le civette.",
	},
	["cls.hunter.muse.w32.forage.031"] = {
		"Un prato è un sistema per trasformare l'erba in topi, e i topi in qualcosa che sul ramo ci sta con più eleganza.",
		"Il topo di campagna non lo rispetta nessuno, e intanto ci cena tutta la contrada.",
	},
	["cls.hunter.muse.w32.forage.032"] = {
		"Pesca ottima e nemmeno un pescatore? Allora so chi ci abita, e so anche che verso fa.",
		"Se un bel tratto di costa è deserto, un motivo c'è. Di solito il motivo gorgoglia.",
	},
	["cls.hunter.muse.w32.forage.033"] = {
		"Le capre mangiano corde, cappelli e il palo del cancello. Quello che una capra lascia in piedi merita rispetto.",
		"L'unica pianta alta in un prato rasato a morsi ha un segreto, e non ho nessuna fretta di scoprirlo coi denti.",
	},
	["cls.hunter.muse.w32.forage.034"] = {
		"Due capinere imboccano un pulcino grosso il triplo di loro e non fanno mai i conti. Farglielo notare sarebbe una cattiveria.",
		"Il cuculo lascia un uovo e nessun recapito.",
	},
	["cls.hunter.muse.w32.forage.035"] = {
		"Zampe lunghe, spazi aperti. Zampe corte, sottobosco fitto. Un corpo è una discreta mappa del posto in cui vive.",
		"Pelo, penne, squame, guscio: ogni veste, là fuori, risponde a una domanda che qualcuno ha dovuto farsi.",
	},
	["cls.hunter.muse.w32.forage.036"] = {
		"con l'unghia stana da una cucitura una briciola di argilla rossa e la guarda come un vecchio indirizzo.",
		"si sfrega un pizzico di terra secca tra pollice e indice, l'annusa e sembra riconoscerne la provenienza.",
	},
	["cls.hunter.muse.w32.forage.037"] = {
		"conta qualcosa sulle dita, lepre, volpe, gufo, e torna alla lepre.",
		"schizza tre impronte di zoccolo su un pezzetto di carta, poi una quarta, girata in fuori, e picchietta su quella.",
		"disegna una bestiola senza coda, le aggiunge la coda, la cancella e la rifà più corta.",
	},
	["cls.hunter.muse.w32.forage.038"] = {
		"Gli studiosi scrivono che gli aironi nidificano da soli. Gli aironi non l'hanno letto.",
		"I libri sulle bestie scritti al chiuso si riconoscono subito: le bestie si comportano bene.",
	},
	["cls.hunter.muse.w32.forage.039"] = {
		"infila una foglia tra le pagine di un libriccino, accanto ad altre ormai marroni.",
		"sfoglia un erbario grande quanto una mano, si ferma su un fiore e lo annusa senza troppe speranze.",
	},
	["cls.hunter.muse.w32.forage.040"] = {
		"guarda prima negli angoli in alto, dove stanno le creature piccole, e solo dopo tutto il resto.",
		"sbircia dentro una fessura, aspetta, e la lascia in pace con l'aria di chi ha trovato la casa occupata.",
	},
	["cls.hunter.muse.w32.forage.041"] = {
		"dice il nome di una pianta, poi l'altro nome, poi quello che a tavola non si usa.",
		"borbotta i tre nomi di un'erbaccia e pare affezionarsi al più sconcio.",
	},
	["cls.hunter.muse.w32.forage.042"] = {
		"mette in fila tre gusci di nocciola secondo come sono stati aperti: uno spaccato, uno rosicchiato, uno trapanato.",
		"strizza gli occhi su un forellino tondo in un guscio di noce e annuisce, come davanti a una calligrafia nota.",
	},
	["cls.hunter.muse.w32.forage.043"] = {
		"si svuota una tasca: due ghiande, un guscio di lumaca, un sassolino e un dente su cui è meglio non fare domande.",
		"trova una ghianda in tasca e si stupisce, poi ne trova altre sei e smette di stupirsi.",
	},
	["cls.hunter.muse.w32.forage.044"] = {
		"scrive tre parole su un taccuino, ci disegna accanto una foglia e corregge la foglia.",
		"rilegge certi appunti sulle anatre aggrottando la fronte, come se le anatre fossero state citate a sproposito.",
	},
	["cls.hunter.muse.w32.forage.045"] = {
		"divide in due mucchietti una manciata di bacche secche, esita sull'ultima e quella la butta.",
		"alza una bacca avvizzita all'altezza degli occhi, la gira per il picciolo e decide che è meglio di no.",
	},
	["cls.hunter.muse.w32.forage.046"] = {
		"Chi mangia erba attraversa una valle intera per una boccata di pietra salata. Trova la pietra e avrai la lista degli invitati.",
		"Una roccia liscia di leccate a una sola altezza, e ruvida nel resto, è la tavola più frequentata della contrada.",
	},
	["cls.hunter.muse.w32.hide.001"] = {
		"Togliere la pelle è la parte breve. È quando c'è da raschiarla che tanti scoprono di avere un'altra vocazione.",
		"Il raschietto non l'ha mai cantato nessuno. Dopo un'ora che lo adoperi, non canti più nemmeno tu.",
	},
	["cls.hunter.muse.w32.hide.002"] = {
		"I conciatori giurano che ogni animale ha cervello quanto basta per conciare la propria pelle. Conosco gente che resterebbe a metà lavoro.",
		"Cervello a sufficienza per la propria pelle: secondo i conciatori non c'è bestia che nasca senza. Sulle persone non si sbilanciano.",
	},
	["cls.hunter.muse.w32.hide.003"] = {
		"Le concerie stanno sempre oltre l'ultima casa, dalla parte dove non passeggia nessuno. Gli stivali li vogliono tutti, l'odore no.",
		"In qualunque città il conciatore lo trovi a occhi chiusi. Una volta lì, ti tocca chiudere anche il naso.",
	},
	["cls.hunter.muse.w32.hide.004"] = {
		"La corteccia di quercia dà un cuoio rossiccio, quella di salice più chiaro. Mostrami una cinghia e provo a indovinare l'albero.",
		"Ogni corteccia lascia al cuoio il suo colore. C'è chi porta una quercia intera alla cintura e non lo sa.",
	},
	["cls.hunter.muse.w32.hide.005"] = {
		"strofina un lembo di cuoio fra pollice e indice, come un fornaio saggia l'impasto.",
		"piega all'indietro il bordo di una manica e sta a vedere quanto ci mette a tornare com'era.",
	},
	["cls.hunter.muse.w32.hide.006"] = {
		"Il cuoio nuovo scricchiola per una settimana. Poi impara a tenere un segreto.",
		"Se scricchiola ancora, a caccia non mettertelo. Portalo a cena finché non impara.",
	},
	["cls.hunter.muse.w32.hide.007"] = {
		"I bottoni di metallo fanno l'occhiolino a chiunque. Quelli di corno si fanno gli affari loro.",
		"Di un bottone di corno mi fido. Se ne stava zitto anche in testa all'animale.",
	},
	["cls.hunter.muse.w32.hide.008"] = {
		"Ormai c'è più toppa che giacca. Continuo a chiamarla giacca, per rispetto.",
		"Pezzo dopo pezzo l'ho rifatta quasi tutta, questa giacca. Mi chiedo quando dovrò presentarmi.",
		"Si consumano anche le toppe, e così rattoppo le toppe. Lì sotto da qualche parte c'è una giacca che non capisce più niente.",
	},
	["cls.hunter.muse.w32.hide.009"] = {
		"Non sai cucire? Allora i vestiti non sono tuoi: te li presta il prossimo rovo.",
		"Impara a cucire, altrimenti come ti vesti lo decidono i rovi.",
	},
	["cls.hunter.muse.w32.hide.010"] = {
		"si stacca una lappola da un polsino, vince la battaglia e se la ritrova attaccata all'altro.",
		"litiga con una lappola ostinata, si punge un dito e la guarda con un certo rispetto.",
	},
	["cls.hunter.muse.w32.hide.011"] = {
		"Ogni lappola sulla manica è una pianta che ha trovato un passaggio gratis. Avrò portato in giro prati interi senza mai chiedere un rame.",
		"Alle lappole non importa chi sono né cosa cerco. Vado da qualche parte, e a loro basta questo.",
	},
	["cls.hunter.muse.w32.hide.012"] = {
		"Guarda i gomiti di una giacca. Lo scrivano li consuma sul tavolo, l'ubriacone sul bancone, chi caccia per terra.",
		"Giacca buona e polsini lisi: vuole sembrare ricco. Giacca lisa e stivali buoni: cammina per campare. Io mi fido del secondo.",
	},
	["cls.hunter.muse.w32.hide.013"] = {
		"Un mantello tutto verde sembra proprio un mantello tutto verde. A nasconderti sono le macchie.",
		"Niente di ciò che cresce ha un colore solo. Se non vuoi dare nell'occhio, una tintura venuta male vale più di una riuscita.",
	},
	["cls.hunter.muse.w32.hide.014"] = {
		"Quella macchia lasciala stare. È l'unica parte della giacca che sa nascondersi.",
		"Non chiamarlo sporco. Per somigliare così tanto a niente ci ho messo settimane.",
	},
	["cls.hunter.muse.w32.hide.015"] = {
		"Una piuma arruffata la passi una volta fra le dita e si richiude intera. Niente di quello che cucio ha mai avuto tanta educazione.",
		"Basta lisciarla per il verso giusto e la piuma si aggiusta da sola. Spero sempre che prima o poi imparino anche le maniche.",
	},
	["cls.hunter.muse.w32.hide.016"] = {
		"liscia una piuma storta fra due dita finché ogni filo torna al suo posto, poi la mette via.",
		"trova una piuma in fondo a una tasca, la rigira due volte e la ripone con la cura che si riserva ai soldi.",
	},
	["cls.hunter.muse.w32.hide.017"] = {
		"I palchi del cervo cadono ogni anno, le corna del toro restano per sempre. Confondili davanti a un intagliatore e ne avrai per un'ora.",
		"Il palco è osso, il corno è quasi un'unghia. A tavola lo spiego sempre, e così finisco per mangiare in pace.",
	},
	["cls.hunter.muse.w32.hide.018"] = {
		"Un alamaro, un ago, un punteruolo, tutti d'osso. Che strano, stare insieme grazie a ciò che un tempo reggeva qualcun altro.",
		"Ho al colletto un alamaro d'osso che fa il suo dovere senza lagnarsi. Prima lo faceva dentro una zampa che correva.",
	},
	["cls.hunter.muse.w32.hide.019"] = {
		"Il guanto scalda la mano e benda le dita. Passo il tempo a togliermi quello che mi sono appena messo.",
		"Un guanto è una casa con cinque stanzette, e le mie dita al chiuso non ci sanno stare.",
	},
	["cls.hunter.muse.w32.hide.020"] = {
		"Al guanto taglia la punta di un dito. Quale, lo sai tu.",
		"Compra dei guanti buoni e poi mettici mano col coltello. Un dito deve vedere quello che fa.",
	},
	["cls.hunter.muse.w32.hide.021"] = {
		"piega una per una le dita di un guanto indurito, finché non si ricordano come si fa.",
		"soffia in un guanto vuoto per gonfiarne le dita, poi ci guarda dentro come se aspettasse risposta.",
	},
	["cls.hunter.muse.w32.hide.022"] = {
		"Il cappuccio mi nasconde la faccia, e insieme mezzo mondo. Non so mai se in quello scambio ci ho guadagnato.",
		"Cappuccio su, sento la stoffa. Cappuccio giù, sento tutto il resto, compresi i pareri sulla mia faccia.",
	},
	["cls.hunter.muse.w32.hide.023"] = {
		"Il cappuccio ti dà un'aria misteriosa. Dura fino al primo stipite.",
		"Sotto un cappuccio sembrano tutti pericolosi, finché non arriva il gradino.",
	},
	["cls.hunter.muse.w32.hide.024"] = {
		"Una pelle è spessa al collo e sottile sul fianco. L'animale era vestito per i morsi che si aspettava.",
		"La pelle si fa più grossa dove arrivavano i guai. Se rinforzo le spalle della giacca, il motivo è quello.",
	},
	["cls.hunter.muse.w32.hide.025"] = {
		"Chi compra dice che una pelle segnata è rovinata. Per me è l'unica che abbia qualcosa di scritto: una spina, un rivale, un salto sbagliato.",
		"Un vecchio morso, uno strappo guarito, la riga di una spina. I mercanti tolgono dal prezzo proprio le parti che terrei io.",
	},
	["cls.hunter.muse.w32.hide.026"] = {
		"Salvare la pelle, rischiare la pelle, venderla cara. Chi ha inventato questi modi di dire andava a caccia.",
		"Amici per la pelle, si dice. Davanti a un conciatore suona un po' diverso.",
	},
	["cls.hunter.muse.w32.hide.027"] = {
		"Una pelle affumicata resta morbida anche dopo un bagno. Salta il fumo e ti ritrovi un'asse con le maniche.",
		"È il fumo che finisce il lavoro sulla pelle di daino. Senza, alla prima inzuppata la camicia torna pelle cruda.",
	},
	["cls.hunter.muse.w32.hide.028"] = {
		"Una pelle nella fossa di concia vuole quasi un anno. Ho visto amicizie a cui era stato dedicato meno.",
		"La concia con la corteccia non si sbriga. Puoi metterti sul bordo della fossa a gridare: ci vorrà lo stesso tempo.",
	},
	["cls.hunter.muse.w32.hide.029"] = {
		"strofina una vecchia macchia scura sul pollice, rinuncia e sembra in buoni rapporti con lei.",
		"accosta le mani per confrontarne le macchie, e pare andare piuttosto {g:fiero|fiera} della sinistra.",
	},
	["cls.hunter.muse.w32.hide.030"] = {
		"Il pelo all'interno per stare caldi, all'esterno per fare scena. Basta un'occhiata per capire chi ha freddo e chi è vanitoso.",
		"Col pelo verso l'interno la pelliccia ti scalda. Col pelo in fuori la gente si scansa. Tutte e due le cose insieme, mai.",
	},
	["cls.hunter.muse.w32.hide.031"] = {
		"Il mantello di lupo inganna chiunque, tranne i lupi.",
		"Con una pelle di lupo addosso la gente ti fissa. Se incontri un lupo, ti fissa più a lungo.",
	},
	["cls.hunter.muse.w32.hide.032"] = {
		"Metà di ciò che indosso una volta correva. Quando la strada è lunga, mi piace pensare che dia ancora una mano.",
		"In un buon cuoio c'è da parte un sacco di corsa. Io ho sempre adoperato solo la parte lenta.",
	},
	["cls.hunter.muse.w32.hide.033"] = {
		"Gli scuoiatori credono che a rammendarsi la giacca addosso ci si cucia anche il cervello. Io me la tolgo. Non costa niente.",
		"Mai cucirsi i vestiti addosso, avvertono i trappolatori, o ci resta cucito dentro il giudizio. A vedere i miei punti, è tardi.",
	},
	["cls.hunter.muse.w32.hide.034"] = {
		"Il filo di tendine, bagnato, si gonfia e chiude da sé il suo buco. Il lino si arrende, con molto garbo.",
		"Se una cucitura deve reggere, ci vuole il tendine. Asciugando si ritira, e stringe come un rancore.",
	},
	["cls.hunter.muse.w32.hide.035"] = {
		"I miei punti tengono. Che fossero dritti non l'ha mai detto nessuno.",
		"Punti piccoli per la camicia, doppi per la cinghia, e parolacce per tutte e due.",
		"Cucio come certa gente canta: male, con grande serietà e fino in fondo.",
	},
	["cls.hunter.muse.w32.hide.036"] = {
		"dà uno strappo secco a una cucitura rifatta, aspetta, poi gliene dà un secondo, per correttezza.",
		"tira una cucitura con tutte e due le mani, sperando chiaramente di perdere.",
	},
	["cls.hunter.muse.w32.hide.037"] = {
		"Faccio un salto sul posto e ascolto. Quello che tintinna va fasciato, legato o lasciato lì.",
		"Un ritaglio di cuoio sotto ogni fibbia. Basta un tintinnio a rovinare un'ora di buone maniere.",
	},
	["cls.hunter.muse.w32.hide.038"] = {
		"fa un saltello sul posto, ascolta e si mette in cerca della fibbia che ha tintinnato.",
		"infila una fibbia ballerina sotto la cinghia, scuote il braccio e approva il risultato con un cenno.",
	},
	["cls.hunter.muse.w32.hide.039"] = {
		"Trovati in tasca: un bottone che non è di nessun mio vestito, due semi, un po' di lanugine, metà di un piano.",
		"Nelle tasche tengo quello che non so spiegare. Un guscio di lumaca, un chiodo storto, un dente che quasi di certo non è mio.",
	},
	["cls.hunter.muse.w32.hide.040"] = {
		"La lana un bagno te lo perdona. Il lino se lo lega al dito.",
		"La lana bagnata ti scalda lo stesso, e puzza di pecora perché tu non dimentichi il favore.",
	},
	["cls.hunter.muse.w32.hide.041"] = {
		"Mai asciugare il cuoio accanto al fuoco. Si accartoccia come uno che si è offeso, e dopo è inutile scusarsi.",
		"Il cuoio vuole asciugarsi piano, all'ombra, lontano da tutti. Lo capisco benissimo.",
	},
	["cls.hunter.muse.w32.hide.042"] = {
		"La lama apre soltanto la porta. Poi è il pugno a staccare la pelle, spingendo, come quando si rovescia una manica.",
		"La pelle viene via intera se la assecondi, bucata se ci litighi. Ha dei punti in cui è lei a voler cedere.",
	},
	["cls.hunter.muse.w32.hide.043"] = {
		"Un taglietto distratto, e sul telaio diventa largo come una moneta. Il telaio non ha mai coperto l'errore di nessuno.",
		"Uno sbaglio di coltello sembra niente, finché la pelle non è legata al telaio. Poi ti fissa per una settimana.",
	},
	["cls.hunter.muse.w32.hide.044"] = {
		"Una pelliccia, quando la indossi, è fredda come tutto il resto. Poi si scalda, e per un momento penso che era calda anche prima di me.",
		"Una giacca di pelle scalda di più dove scaldava l'animale. Me ne accorgo, e poi mi abbottono.",
	},
	["cls.hunter.muse.w32.hide.045"] = {
		"I sarti cambiano taglio a ogni stagione. Le spine hanno sempre preferito lo stesso.",
		"Ci sarà un sarto che sta decidendo come andranno le maniche. Le mie le ha decise una siepe.",
	},
	["cls.hunter.muse.w32.hide.046"] = {
		"Chiamala pure stracciata. Nessun ramo è mai riuscito a prendermi due volte nello stesso punto.",
		"Strappata? È solo il punto dove la tasca voleva stare da sempre.",
	},
	["cls.hunter.muse.w32.hide.047"] = {
		"Quando voglio fare bella figura, mi tolgo le foglie dal colletto.",
		"Questa è la camicia buona. Si riconosce dal numero delle maniche.",
	},
	["cls.hunter.muse.w32.hide.048"] = {
		"si sfila dal colletto una foglia secca, la guarda senza la minima sorpresa e la lascia cadere.",
		"rovescia un polsino e ci trova un seme, un filo d'erba e un minuscolo scarabeo, a cui cede il passo.",
	},
	["cls.hunter.muse.w32.hide.049"] = {
		"La mia cintura ricorda ogni misura che ho avuto. Ci sono buchi per le stagioni grasse e buchi per quelle magre.",
		"Conta i buchi aggiunti a una cintura e saprai come si è mangiato.",
	},
	["cls.hunter.muse.w32.hide.050"] = {
		"Togli il coltello da un vecchio fodero, e il fodero continua a tenerlo.",
		"Un fodero impara un coltello e poi rifiuta tutti i successivi. Fedeltà o testardaggine, nel cuoio non si distinguono.",
	},
	["cls.hunter.muse.w32.hide.051"] = {
		"C'è chi porta una piuma per fortuna, chi per rango, e i più perché l'uccello era bello e loro un po' invidiosi.",
		"Chiedi a uno perché ha una piuma sul cappello e ti parlerà di presagi. Aspetta un po', e ti dirà che gli stava bene.",
	},
	["cls.hunter.muse.w32.hide.052"] = {
		"Un artiglio al collo dovrebbe portare fortuna. Il primo proprietario ne aveva una serie completa.",
		"C'è chi si appende un dente al collo perché porti fortuna. Alla bocca da cui viene non è servito.",
	},
	["cls.hunter.muse.w32.hide.053"] = {
		"Scalda un pezzo di corno e si piega come vuoi tu. Un cucchiaio, un pettine, il vetro di una lanterna: basta chiederglielo finché è caldo.",
		"Il cucchiaio di corno non scotta le labbra e non suona sulla scodella. Il primo che lo fece di metallo voleva farsi notare.",
	},
	["cls.hunter.muse.w32.hide.054"] = {
		"Rammendare mi piace. Il guaio è grande come una moneta, e mentre lo sistemo non si muove.",
		"Un buco, un filo, niente più buco. Poche altre cose che faccio finiscono con tanto ordine.",
		"Con un ago in mano smetto di fare progetti. C'è il prossimo punto, e dietro una piccola fila di cose già risolte.",
	},
	["cls.hunter.muse.w32.hide.055"] = {
		"infila l'ago al primo tentativo e si guarda intorno per vedere se qualcuno se n'è accorto.",
		"manca due volte la cruna, inumidisce il filo e squadra l'ago come se si fosse spostato.",
	},
	["cls.hunter.muse.w32.hide.056"] = {
		"La mia giacca sa di fumo, di sego e di tutto ciò che ha sfiorato. Io non lo sento più, ed è questo che mi preoccupa.",
		"La gente la giacca la appende. La mia, secondo me, starebbe in piedi da sola e saprebbe anche riferire un messaggio.",
	},
	["cls.hunter.muse.w32.hide.057"] = {
		"Una giacca usata arriva con i gomiti di un estraneo. Per una settimana mi piego dove si piegava lui.",
		"Ti metti la giacca di uno sconosciuto e la spalla destra pende, senza motivo. Lì qualcuno ha portato qualcosa, e a lungo.",
	},
	["cls.hunter.muse.w32.hide.058"] = {
		"La maglia di ferro ferma più lame del cuoio, e lo racconta a chiunque.",
		"Dopo tanto cuoio, la maglia di ferro è come portarsi addosso l'opinione di un altro. Pesante, e ripetuta ad alta voce.",
	},
	["cls.hunter.muse.w32.hide.059"] = {
		"Dopo tanti anni il cuoio è morbido dove mi piego e duro dove non cedo. Ho il sospetto che mi abbia copiato.",
		"Con tutti questi anni addosso, non saprei più dire quali pieghe sono della giacca e quali mie.",
	},
	["cls.hunter.muse.w32.hide.060"] = {
		"Dorso scuro, pancia chiara: luce sopra e ombra sotto si annullano, e l'animale sembra piatto. Non è venuto in mente a un pittore.",
		"Macchie sul cerbiatto, strisce sul felino, e ogni disegno l'ha fatto la vista scarsa di qualcun altro. La fame è un sarto scrupoloso.",
	},
	["cls.hunter.muse.w32.hide.061"] = {
		"Per tenere fuori l'acqua servono sego, cera e tempo. Alle anatre basta il becco.",
		"Vuoi vedere una giacca che l'acqua la tiene fuori sul serio? Guarda un'anatra. Poi va' a incerare la tua.",
	},
	["cls.hunter.muse.w32.hide.062"] = {
		"Il rammendo di un soldato è brutto e robusto. Quello di un ladro è ordinato, perché non può permettersi di sembrare povero.",
		"Chi finge di viaggiare il mantello lo drappeggia. Chi viaggia davvero lo piega, con lo sporco dalla parte interna.",
	},
	["cls.hunter.muse.w32.hide.063"] = {
		"Le pellicce hanno la loro stagione, come la frutta. Fuori stagione perdono il pelo, e te lo ritrovi nella minestra.",
		"Compra una pelliccia presa nel mese sbagliato e ti perderà il pelo addosso. Per sempre. Con grande impegno.",
	},
	["cls.hunter.muse.w32.hide.064"] = {
		"si accorge di avere il mantello alla rovescia e lo lascia così, con la faccia di chi l'ha fatto apposta.",
		"scopre che la fodera del mantello è dalla parte di fuori, valuta la fatica e si limita ad alzare il mento.",
	},
	["cls.hunter.muse.w32.hide.065"] = {
		"scorre una cucitura con l'unghia del pollice, punto per punto, muovendo le labbra come chi legge.",
		"segue una cucitura con la punta di un dito, dalla spalla al polso, e si ferma proprio dove il filo è sfibrato.",
	},
	["cls.hunter.muse.w32.hide.066"] = {
		"infila un dito in un buco nuovo della manica e lo agita, con più divertimento che fastidio.",
		"mette una mano in tasca e continua ad affondarla, ben oltre il punto in cui la tasca dovrebbe finire.",
	},
	["cls.hunter.muse.w32.hide.067"] = {
		"piega una striscia di cuoio vicino all'orecchio, per sentire se scricchiola.",
		"strofina fra loro due ritagli di cuoio, la testa inclinata, e tiene quello che fa meno rumore.",
	},
	["cls.hunter.muse.w32.hide.068"] = {
		"si conta i bottoni sul petto con una mano e arriva in fondo, senza stupirsi, con uno in meno.",
		"cerca a tentoni un bottone che manca ormai da un pezzo, e richiude il vuoto con molta dignità.",
	},
	["cls.hunter.muse.w32.hide.069"] = {
		"raschia una scheggia di corno, ci soffia via la polvere e la prova in un'asola.",
		"solleva un pezzetto di corno lucidato e strizza gli occhi per guardarne le venature scure.",
	},
	["cls.hunter.muse.w32.hide.070"] = {
		"si tira su il cappuccio, ascolta, poi lo ributta indietro come chi riapre una finestra.",
		"prova il cappuccio su, poi giù, poi lo lascia a metà, dove non serve a niente.",
	},
	["cls.hunter.muse.w32.hide.071"] = {
		"aggiusta un guanto dito per dito, partendo dal mignolo, poi passa all'altra mano con lo stesso ordine.",
		"si infila il guanto sinistro, si ferma, se lo toglie, ricomincia dal destro e sembra stare meglio.",
	},
	["cls.hunter.muse.w32.hush.001"] = {
		"Dopo qualche giorno senza nessuno, la prima parola mi esce come un cardine. Ho imparato a provarla su un paletto, prima che su una persona.",
		"Prima di rientrare fra la gente mi preparo una frase. Una cosa semplice: salve, quanto viene il pane. Poi quelli rispondono, e la risposta non l'avevo preparata.",
		"La mia voce ci mette un attimo ad arrugginirsi, e parecchio a ritrovare le buone maniere.",
	},
	["cls.hunter.muse.w32.hush.002"] = {
		"Parlo con me, e di solito fila tutto liscio. Solo che uno dei due non ascolta mai.",
		"Quando dico qualcosa ad alta voce e non c'è nessuno, dopo aspetto sempre un momento. Sarà educazione. O speranza.",
		"Parlare senza nessuno davanti, passi. Mi preoccupo quando mi chiedo di ripetere.",
	},
	["cls.hunter.muse.w32.hush.003"] = {
		"Ho ringraziato un pentolino. Ho chiesto scusa a uno stivale. Nessuno ha visto, quindi era pura cortesia.",
		"Senza compagnia comincio a trattare bene gli oggetti. Brava, pentola. Scusa, cucchiaio.",
	},
	["cls.hunter.muse.w32.hush.004"] = {
		"La memoria non viene quando la chiamo. Si presenta nel mezzo di un'ora vuota, con l'odore di una scala che non saprei mettere su nessuna mappa.",
		"Perché proprio quella, fra tante cose? Una tazza blu, crepata, nitidissima in testa, e di chi la teneva in mano nemmeno l'ombra.",
		"Se c'è abbastanza quiete, la testa comincia a restituire roba: alla rinfusa, e senza spiegazioni.",
	},
	["cls.hunter.muse.w32.hush.005"] = {
		"È appena arrivata la risposta perfetta. L'offesa a cui era destinata è lontana da un pezzo, e chi l'ha detta pure.",
		"Con l'arma ho i riflessi svelti, con la battuta no. Le mie maturano in diversi giorni, in solitudine, dove vanno sprecate.",
	},
	["cls.hunter.muse.w32.hush.006"] = {
		"C'è una sciocchezza che ho detto a una persona che l'avrà certo dimenticata. A ogni lungo silenzio mi torna indietro, lucidata.",
		"Il silenzio ha gusti crudeli in fatto di ricordi. Salta le giornate belle e va dritto a quando ho risposto al saluto di uno che salutava qualcun altro.",
		"Perdonarmi sarebbe più facile, se la mia testa tenesse i registri con meno cura.",
	},
	["cls.hunter.muse.w32.hush.007"] = {
		"Non tutti i silenzi si somigliano. Quello di una stanza vuota è una cosa. Quello di una stanza dove hanno smesso di parlare quando sono {g:entrato|entrata} è un'altra, e ha gli spigoli.",
		"Conosco il silenzio dopo una domanda, quello prima di una cattiva notizia e quello di due che hanno deciso di non parlarne. All'aperto non se ne trova nessuno dei tre.",
	},
	["cls.hunter.muse.w32.hush.008"] = {
		"Quello che sto evitando mi trova sempre in un'ora di quiete. Non si affretta nemmeno: sa che non ho altri impegni.",
		"Il rumore serve, lo ammetto. Finché qualcosa fa baccano non mi tocca sentire quello che penso.",
		"A stare zitti a lungo si finisce per incontrare sé stessi. A saperlo, avrei messo un po' in ordine.",
	},
	["cls.hunter.muse.w32.hush.009"] = {
		"Quando rientro fra la gente rido in ritardo. La battuta deve fare un bel pezzo di strada per arrivarmi.",
		"La prima ora in mezzo alla gente, dopo tanto tempo senza, mi pare che tutti parlino al galoppo. Mi aggrappo e annuisco.",
		"Se sto troppo per conto mio, dimentico che chi ti fa una domanda vorrebbe la risposta prima di andarsene.",
	},
	["cls.hunter.muse.w32.hush.010"] = {
		"Sparisci per un po' e tutti hanno notizie da darti. Chi ha litigato, chi ha fatto pace, quanto costano le cipolle. E mi accorgo che la mia curiosità era tutta per le cipolle.",
		"Torno, e il grande scandalo è già finito. Me lo raccontano lo stesso, con gentilezza, come si offrono gli avanzi.",
	},
	["cls.hunter.muse.w32.hush.011"] = {
		"La solitudine non si fa mai sentire quando me l'aspetto. Nelle ore difficili, niente. Poi vedo una cosa buffa, mi giro per dirla a qualcuno, ed eccola lì.",
		"Certe cose sono troppo belle per due occhi soltanto. Le guardo due volte, per correttezza verso chi avrebbe dovuto esserci.",
		"In solitudine vanno sprecate le piccole battute. I grandi dispiaceri se la cavano benissimo.",
	},
	["cls.hunter.muse.w32.hush.012"] = {
		"In testa scrivo lettere bellissime. Cominciano bene, dicono tutto, e non mi sono mai costate nemmeno la ceralacca.",
		"Caro tal dei tali, comincio, quando tutto tace. Non vado mai oltre il punto in cui dovrei spiegare perché ci ho messo tanto.",
	},
	["cls.hunter.muse.w32.hush.013"] = {
		"C'è qualcuno che conta i giorni quando manco? Uno ci sarà. Come minimo quello a cui devo dei soldi.",
		"A volte mi chiedo quanto ci metterebbe qualcuno a dire: strano, è un pezzo che non si fa vedere.",
	},
	["cls.hunter.muse.w32.hush.014"] = {
		"Datemi un rumorino e nessuno accanto, e ci costruisco intorno una creatura enorme. Prima i denti, poi il resto.",
		"In compagnia la mia fantasia è pigra. Appena non c'è più nessuno, lavora come un fabbro.",
		"Tre rumori innocui di fila, e la mia testa ha già composto la ballata triste che parla di me.",
	},
	["cls.hunter.muse.w32.hush.015"] = {
		"Le promesse che faccio nelle ore lunghe e fredde sono magnifiche. Scriverò di più, mangerò meglio, avrò più garbo con i locandieri. Poi mi scaldo.",
		"Verso la quinta ora di immobilità divento una persona molto migliore. Mi passa quando mi alzo.",
		"A metà di un'attesa dura rinuncio a tre brutti vizi. Alla fine me li ritrovo tutti lì, che mi salutano.",
	},
	["cls.hunter.muse.w32.hush.016"] = {
		"A due giorni di strada voglio un gran bene a tutti. I pregi arrivano fin lì, il rumore che fanno masticando no.",
		"Con qualche miglio in mezzo si perdona meglio. Da vicino continuano ad allungare il conto.",
		"Appena non li sento più, migliorano quasi tutti.",
	},
	["cls.hunter.muse.w32.hush.017"] = {
		"Un rancore fa buona compagnia per un'oretta. Poi comincia a raccontare sempre la stessa storia.",
		"Nelle ore vuote mi è capitato di tenere al caldo una vecchia rabbia. Vuole un mucchio di legna, e non ci si cuoce niente.",
	},
	["cls.hunter.muse.w32.hush.018"] = {
		"C'è la solitudine che scelgo io, e mi sta come un vecchio cappotto. Poi c'è quella che sceglie me, e non ha nemmeno le tasche.",
		"Se non c'è nessuno perché me ne sono {g:andato|andata} io, è una cosa. Se se ne sono andati tutti, la sedia vuota è la stessa, ma pesa in un altro modo.",
		"La mia compagnia mi piace soprattutto quando so che avrei potuto averne un'altra.",
	},
	["cls.hunter.muse.w32.hush.019"] = {
		"Se la persona che ero qualche estate fa venisse a sedersi qui, ci sarebbe qualcosa da dirsi? Un avviso sulle ginocchia, probabilmente.",
		"Ogni tanto chiedo consiglio alla persona che sarò da qui a trent'inverni. Finora nessuna risposta. Voglio pensare che sia discrezione.",
	},
	["cls.hunter.muse.w32.hush.020"] = {
		"Scusa. L'ho detto ad alta voce?",
		"L'ultimo pezzo doveva restarmi in testa. Quanto ne è uscito?",
		"Non farci caso. Parlavo con qualcuno che mi conosce meglio.",
	},
	["cls.hunter.muse.w32.hush.021"] = {
		"Questa conversazione con te l'ho già fatta, nella mia testa. Sei stata una persona molto ragionevole.",
		"Buffo, questa faccenda con te l'avevo già sistemata giorni fa. Mancavi solo tu.",
		"Quando facevo le prove, la prendevi molto meglio.",
	},
	["cls.hunter.muse.w32.hush.022"] = {
		"Non serve riempirlo, il silenzio. Non perde da nessuna parte.",
		"Nessuno parla, e il mondo non crolla. Notevole, vero?",
		"Non ce l'ho con nessuno. È la faccia che faccio quando non la sto usando.",
	},
	["cls.hunter.muse.w32.hush.023"] = {
		"Dammi un momento. Ero in mezzo ai miei pensieri, e quelli ti tengono per la manica.",
		"Prima una cosa, poi l'altra. Di solito ho meno voci intorno.",
	},
	["cls.hunter.muse.w32.hush.024"] = {
		"Parlo tra me e me: così almeno so chi mi interrompe.",
		"Certo che parlo tra me e me. Qualcuno deve pur tenermi al corrente.",
		"Quando litigo con me, chi perde ha almeno la decenza di starsene zitto.",
	},
	["cls.hunter.muse.w32.hush.025"] = {
		"Chiedimelo più tardi. La risposta è per strada, ma viene a piedi.",
		"Ho sentito, ho sentito. Sto pensando. Lo so, da fuori sembra che ti ignori.",
		"La risposta arriva. Uso poche parole, e mi piace sceglierle.",
	},
	["cls.hunter.muse.w32.hush.026"] = {
		"Prova a tacere per una settimana, poi guarda cosa ti resta da dire. Saranno quattro cose.",
		"Stavo risparmiando la voce. Per cosa, non me l'ha detto nessuno.",
	},
	["cls.hunter.muse.w32.hush.027"] = {
		"Resta, se vuoi. Non devi dire niente. Per me vale come visita.",
		"La compagnia non mi dispiace. Mi dimentico solo di farlo vedere.",
		"Siediti un po'. A tacere in due me la cavo meglio di quanto si creda.",
	},
	["cls.hunter.muse.w32.hush.028"] = {
		"Cosa stavo per dire? Ed era una bella frase. Ci lavoravo da giorni.",
		"Il tuo nome ce l'avevo fino a un attimo fa. Mi tornerà in mente appena te ne vai.",
	},
	["cls.hunter.muse.w32.hush.029"] = {
		"Se mi pesa, stare senza nessuno? A volte. Pesa anche a chi sta in una taverna piena, e gli tocca pure urlare.",
		"Se soffro di solitudine? Chiedimelo quando non c'è nessuno.",
		"Stare per conto proprio è facile. È tornare che richiede un po' di pratica.",
	},
	["cls.hunter.muse.w32.hush.030"] = {
		"apre la bocca per parlare, ci ripensa e la richiude, con l'aria di aver fatto un buon risparmio.",
		"prende fiato per un commento, se lo guarda da un paio di lati e lo rimette via senza averlo usato.",
	},
	["cls.hunter.muse.w32.hush.031"] = {
		"annuisce piano, come in risposta a una domanda che però nessuno ha fatto.",
		"dice di sì, in modo chiarissimo, a nessuno.",
		"mormora qualcosa che ha tutto il ritmo di una risposta.",
	},
	["cls.hunter.muse.w32.hush.032"] = {
		"sorride di punto in bianco a qualcosa che doveva far ridere molto tempo fa.",
		"ride una volta sola, dal naso, con parecchi giorni di ritardo sulla battuta.",
		"si batte in privato contro un sorrisetto, e ha la peggio.",
	},
	["cls.hunter.muse.w32.hush.033"] = {
		"si accorge di essere a metà di una frase rivolta a nessuno, e trasforma il resto in un colpo di tosse.",
		"borbotta per un po', si blocca e controlla con la coda dell'occhio se qualcuno ha sentito.",
	},
	["cls.hunter.muse.w32.hush.034"] = {
		"si schiarisce la gola con prudenza, come si prova una porta che nessuno apre da un po'.",
		"collauda la voce su una sola parola sommessa, la trova funzionante e non aggiunge altro.",
	},
	["cls.hunter.muse.w32.hush.035"] = {
		"forma un nome con le labbra e lo lascia passare senza dargli voce.",
		"pare sul punto di chiamare qualcuno, poi si ricorda, e si limita a sistemarsi un polsino.",
		"si volta per dire una cosa a qualcuno che non c'è, e torna a guardare davanti a sé.",
	},
	["cls.hunter.muse.w32.hush.036"] = {
		"lascia durare un silenzio ben oltre il punto in cui quasi tutti comincerebbero a parlare di prezzi.",
		"se ne sta nel silenzio come altri nell'acqua calda, e non accenna a uscirne.",
		"non sembra avere in programma di dire qualcosa, e neppure se ne preoccupa.",
	},
	["cls.hunter.muse.w32.hush.037"] = {
		"sbatte le palpebre due volte, come chi è appena tornato da lontano e non si fida ancora dei mobili.",
		"rientra a tappe da un pensiero remoto: prima gli occhi, poi le mani, poi un piccolo respiro sorpreso.",
		"era altrove, è evidente, e ne torna senza una parola su dove.",
	},
	["cls.hunter.muse.w32.hush.038"] = {
		"alza un dito per fare un'osservazione, scopre che l'osservazione è svanita e si gratta un sopracciglio.",
		"comincia a spiegare qualcosa all'aria, si scoraggia al secondo gesto e incrocia le braccia.",
	},
	["cls.hunter.muse.w32.hush.039"] = {
		"si tiene intorno un po' più spazio del necessario, e ne trae un evidente sollievo.",
		"si scosta di mezzo passo dal centro delle cose: non molto, solo fin dove comincia il margine.",
	},
	["cls.hunter.muse.w32.hush.040"] = {
		"si guarda per un po' le mani vuote, come se all'ultimo controllo stessero tenendo qualcosa.",
		"chiude piano una mano intorno a niente, la riapre e la guarda con una leggera sorpresa.",
		"si tiene un pensiero addosso abbastanza a lungo da farsi venire una ruga fra le sopracciglia.",
	},
	["cls.hunter.muse.w32.hush.041"] = {
		"rivolge qualche parola severa a una fibbia, e pare convincersi che abbia capito.",
		"chiede scusa, con tutta sincerità, a una cosa urtata col gomito che non è nemmeno viva.",
	},
	["cls.hunter.muse.w32.hush.042"] = {
		"tace in un modo tutto speciale, e ci vuole un momento per capire che sta solo ricordando dove ha lasciato una cosa.",
		"fissa il nulla con severità, ne ottiene la risposta e riprende quello che stava facendo.",
	},
	["cls.hunter.muse.w32.hush.043"] = {
		"riapre dentro di sé una vecchia questione e, da come stringe la bocca, si direbbe finita in parità.",
		"soffia piano dal naso, a lungo, come chi chiude un conto che continua a non tornare.",
	},
	["cls.hunter.muse.w32.hush.044"] = {
		"ascolta delle chiacchiere vicine, o il loro ricordo, e concede un solo cenno lento che può voler dire qualunque cosa.",
		"ha la faccia di chi sta provando un saluto, e la corregge due volte.",
	},
	["cls.hunter.muse.w32.idle.001"] = {
		"Per passare il tempo conto fino a cinquecento, e mi perdo sempre poco dopo il trecento. Comincio a credere che lì ci abiti qualcosa.",
		"Duecentoundici, duecentododici... poi mi viene in mente il formaggio, e si riparte da uno.",
	},
	["cls.hunter.muse.w32.idle.002"] = {
		"Lasciatemi un'ora a tu per tu con uno scarafaggio e si ritrova con un nome, un mestiere e un matrimonio infelice.",
		"Una formica ha portato la sua briciola intorno a un sasso, e poi ha rifatto il giro. Avevo da ridire. Per poco non le indicavo la strada.",
		"A forza di aspettare divento un pozzo di pettegolezzi sugli insetti: so chi spinge, chi bara e chi fa solo finta di portare un peso.",
	},
	["cls.hunter.muse.w32.idle.003"] = {
		"Ho in testa una canzone di cui so solo metà. Così gira, gira, e cerca l'altra metà.",
		"Con tutte le canzoni che ci sono al mondo, quella che viene a stabilirsi da me è sempre una che non sopporto.",
		"Se taccio a lungo, la testa si mette a cantare per conto suo. Ha un gusto tremendo, e dopo il secondo verso non va mai avanti.",
	},
	["cls.hunter.muse.w32.idle.004"] = {
		"Nella mia testa le contrattazioni le vinco tutte. Il mercante di là dentro è una persona ragionevole, si commuove facilmente. Vorrei conoscerlo.",
		"Datemi un'ora vuota e tiro sul prezzo a tutto il mercato, fino a farmelo regalare. Poi arrivo al banco vero e pago quanto mi chiedono.",
		"Nelle prove sono un osso duro: storco il naso, me ne vado, mi richiamano. Davanti alla merce dico grazie e pago troppo.",
	},
	["cls.hunter.muse.w32.idle.005"] = {
		"Un animale per ogni lettera, in fila, senza ripetere. Arrivo alla H e lì me ne invento uno con parecchie zampe.",
		"Il mio gioco per le ore vuote: una bestia per lettera. Regole severissime, finché non comincio a perdere.",
		"Finite le bestie passo ai formaggi, poi agli insulti. Di insulti ho una bella scorta.",
	},
	["cls.hunter.muse.w32.idle.006"] = {
		"Se ho abbastanza tempo, tiro su un piano con tre solai, la cantina e il balcone. Di solito crolla sul gradino d'ingresso.",
		"Il primo piano è semplice. Dopo quattro ore gli sono cresciute sette eccezioni, e non ricordo più a cosa servisse.",
	},
	["cls.hunter.muse.w32.idle.007"] = {
		"A sinistra, dico davanti a un bivio, e lo dico con un tono deciso. Ore dopo, nella mia testa, il sentiero di destra continua a farsi più bello.",
		"A darmi fastidio, dopo, è il tono sicuro che avevo. Una scelta fatta in un respiro, e poi la rimastico per mezza giornata.",
		"Nessun sentiero è bello come quello che ho scartato. Ha avuto ore per migliorare, e nessuno che lo percorra per lamentarsene.",
	},
	["cls.hunter.muse.w32.idle.008"] = {
		"Mi è capitato di aspettare quasi un giorno intero nel posto sbagliato, in modo impeccabile. Come lavoro, resta ben fatto.",
		"Si può fare tutto a regola d'arte per sei ore, e scoprire che erano sei ore nel posto sbagliato.",
	},
	["cls.hunter.muse.w32.idle.009"] = {
		"Quando un'attesa lunga finisce, mi sento come se mi avessero interrotto. Come quando qualcuno entra mentre stai leggendo.",
		"È strana, quella puntina di delusione quando ciò che aspettavo si presenta. Avevo appena imparato a farne a meno.",
	},
	["cls.hunter.muse.w32.idle.010"] = {
		"Ore di niente, poi mi si chiede tutto nello spazio di un respiro. Stare all'erta così a lungo non riesce a nessuno. Cerco solo di tornare in tempo da dove la testa è andata a finire.",
		"Il momento peggiore di un'attesa è l'ultimo, quando è finita e metà di me non è ancora stata avvisata.",
		"Dopo tanta immobilità l'ordine arriva alle gambe, e le gambe chiedono chi parla.",
	},
	["cls.hunter.muse.w32.idle.011"] = {
		"La noia è una casa di tre stanze. Nella prima ti agiti, nella seconda ti lamenti, e nella terza scopri che c'erano delle finestre.",
		"Prima mi annoio. Poi mi annoio di annoiarmi. Dopo si apre qualcosa, e le venature di un'asse di legno diventano una notizia.",
	},
	["cls.hunter.muse.w32.idle.012"] = {
		"Per non addormentarmi scommetto con me. Ormai mi devo un cavallo e due botti di birra, e so già che non pagherò.",
		"Testa: arriva da sinistra. Croce: da destra. Ci ho perso una fortuna, e me la sono vinta tutta io.",
	},
	["cls.hunter.muse.w32.idle.013"] = {
		"Chissà se l'airone si annoia. Sta mezza giornata nell'acqua bassa con un'idea sola in testa. Pagherei per sapere come fa a tenersela.",
		"Che invidia, l'airone. Una zampa, un pensiero, e a quanto pare mai il dubbio di aver lasciato qualcosa sul fuoco.",
	},
	["cls.hunter.muse.w32.idle.014"] = {
		"Mentre aspetto, l'orologio non mi serve. Vado a crampi: se è il polpaccio è presto, se è il collo avrei già dovuto mangiare.",
		"Nelle attese lunghe il tempo lo segnano il collo rigido, il piede addormentato e la pancia che brontola. Tre lancette, e non sbagliano mai.",
	},
	["cls.hunter.muse.w32.idle.015"] = {
		"Ancora un poco, mi dico. Una volta su due è un buon consiglio, e l'altra volta ha esattamente la stessa voce.",
		"Quand'è che si smette di aspettare? Andarsene troppo presto è una sciocchezza. Restare troppo è una sciocchezza col mal di schiena.",
		"Stabilisco un limite prima di cominciare: fin qui e basta. Poi ci arrivo, e mi metto a trattare.",
	},
	["cls.hunter.muse.w32.idle.016"] = {
		"Cose inventate durante le attese: un cappello che si piega e diventa sgabello, un cucchiaio col coperchio, gli stivali per le oche. Il mondo può stare tranquillo.",
		"Le idee migliori mi vengono quando non ho niente per scrivere. Trovato un pezzetto di carta, sono già tornate sciocchezze.",
	},
	["cls.hunter.muse.w32.idle.017"] = {
		"Per riempire le ore mi racconto le vecchie storie, e cambio i finali. Lo sciocco torna a casa. Il re chiede scusa. Nessuno protesta.",
		"Certi racconti, a forza di aspettare, li ho aggiustati così tante volte che non saprei più dire come vanno a finire.",
	},
	["cls.hunter.muse.w32.idle.018"] = {
		"Per qualcosa con le corna so stare {g:seduto|seduta} mezza giornata. Fatemi aspettare una zuppa e divento insopportabile.",
		"È una pazienza strana, la mia. Regge paludi, rovi e sassi freddi, e in una fila si esaurisce subito.",
		"Niente mi mette alla prova come una cucina che dice: solo un momento.",
	},
	["cls.hunter.muse.w32.idle.019"] = {
		"Se mettessi in fila tutte le mie attese, quanto sarebbero lunghe? Più dei pasti, credo. Più delle chiacchiere, di sicuro.",
		"Nella mia vita devono esserci giornate intere passate a guardare uno spiraglio fra due sassi. Non le rimpiango. Però me lo chiedo.",
	},
	["cls.hunter.muse.w32.idle.020"] = {
		"A cosa ho pensato negli ultimi tempi, in ordine: un debito, se i pesci dormono, un nodo migliore, la zuppa, il debito.",
		"Ecco cosa ricavo da un'ora vuota: un'idea buona, una vecchia vergogna e undici pensieri sul pranzo.",
	},
	["cls.hunter.muse.w32.idle.021"] = {
		"Esiste un sonno che tiene gli occhi aperti. Me ne accorgo solo quando ne esco e mi ritrovo la zuppa fredda.",
		"Ho guardato dritto lì per tutto il tempo, e per un bel pezzo di quel tempo io non c'ero.",
	},
	["cls.hunter.muse.w32.idle.022"] = {
		"Per ammazzare un'ora scelgo uno sconosciuto e indovino il mestiere. Fornaio, dico. Poi si toglie il cappello, è calvo, e non so che farmene.",
		"Farina sulla manica, inchiostro sul pollice, zoppica solo sulle scale. Costruisco vite intere a gente che stava soltanto passando.",
	},
	["cls.hunter.muse.w32.idle.023"] = {
		"Quel fuoco l'ho spento? Certo. Ricordo il gesto, potrei giurarlo davanti a un giudice. Ma l'ho spento?",
		"Il dubbio non arriva mai finché posso tornare a controllare. È molto educato: aspetta che io sia a quattro ore di distanza.",
		"In ogni lunga attesa, prima o poi, arriva la stessa domanda, mi si siede accanto e vuole sapere se ho legato quello che so di aver legato.",
	},
	["cls.hunter.muse.w32.idle.024"] = {
		"È molto che non parlo? Da qui dentro è sembrato poco.",
		"Da quanto fissavo il vuoto? No, non dirmelo. Avevo in mente una cifra migliore.",
	},
	["cls.hunter.muse.w32.idle.025"] = {
		"Non badare a me, sto aspettando. No, niente di preciso. Mi tengo in esercizio.",
		"Cosa faccio? Niente. E mi stava riuscendo bene, prima che me lo chiedessi.",
		"Ho da fare. Lo so che da fuori sembra il contrario. Me lo dicono tutti.",
	},
	["cls.hunter.muse.w32.idle.026"] = {
		"So non fare niente per sei ore filate. È un'arte vera. Nessuno si è mai offerto di pagarla.",
		"Stare fermi sembra facile. Provaci senza sbuffare.",
	},
	["cls.hunter.muse.w32.idle.027"] = {
		"Chi mi ha messo in testa quel motivetto? Vorrei dirgli due parole. Me lo terrò per una settimana.",
		"Se proprio devi canticchiare, scegli qualcosa che abbia un finale. Tanto poi tocca a me portarmelo in giro.",
		"Chi ha scritto quel ritornello mi deve parecchi giorni di pace.",
	},
	["cls.hunter.muse.w32.idle.028"] = {
		"Ti annoi? Conta qualcosa. Ti annoi lo stesso? Contala al contrario.",
		"Non hai niente da fare? Scegli un angolo e guardalo finché non ti stupisce. Ci vuole un'oretta.",
	},
	["cls.hunter.muse.w32.idle.029"] = {
		"L'ho deciso ore fa. È decisamente tardi per cominciare a pensarci.",
		"Chiedimi se ne sono {g:sicuro|sicura}. Dai. Anzi no, meglio di no.",
	},
	["cls.hunter.muse.w32.idle.030"] = {
		"La noia non mi ha mai fatto male. Quello che ho combinato per scacciarla, invece, riempie un elenco.",
		"Annoiati un po', non muore nessuno. Passa da sé, e costa meno di quasi tutti i rimedi.",
	},
	["cls.hunter.muse.w32.idle.031"] = {
		"muove le labbra in un conto silenzioso, si blocca, aggrotta la fronte e a quanto pare ricomincia da uno.",
		"sta contando qualcosa sottovoce e, a giudicare dalla faccia, stavolta il totale è venuto diverso.",
	},
	["cls.hunter.muse.w32.idle.032"] = {
		"accenna tre note di qualcosa, se ne accorge e chiude la bocca sulla quarta.",
		"batte un motivo con un dito: sempre lo stesso pezzetto, e si interrompe sempre lì.",
		"segue con la testa una musica che sente da sé e basta, con l'aria di chi ne farebbe volentieri a meno.",
	},
	["cls.hunter.muse.w32.idle.033"] = {
		"pesca da una tasca un sassolino liscio, se lo fa camminare sulle nocche, lo perde e riparte dal primo dito.",
		"si rigira un sassolino fra pollice e indice, senza smettere, come se a furia di consumarlo potesse uscirne una risposta.",
	},
	["cls.hunter.muse.w32.idle.034"] = {
		"combatte uno sbadiglio con grande dignità, e perde.",
		"cerca di ingoiare uno sbadiglio, che trova comunque una via d'uscita dal naso.",
		"sbadiglia fino a far scattare la mascella, poi si guarda attorno con severità, come se fosse stato qualcun altro.",
	},
	["cls.hunter.muse.w32.idle.035"] = {
		"non si muove da così tanto che sembra un pacco consegnato e mai aperto.",
		"sta così immobile che una mosca le si posa sulla manica, si guarda intorno e pare voler restare.",
	},
	["cls.hunter.muse.w32.idle.036"] = {
		"sembra vincere una discussione con nessuno: un dito alzato, una pausa, un piccolo cenno soddisfatto.",
		"scuote la testa, allarga una mano, alza le spalle. L'altra parte, chiunque sia, non vuol sentire ragioni.",
	},
	["cls.hunter.muse.w32.idle.037"] = {
		"traccia in aria qualche linea con la punta di un dito, la esamina e cancella l'ultima col palmo.",
		"si disegna sul palmo un qualche percorso, si ferma a metà, torna indietro e riprova passando da un altro dito.",
	},
	["cls.hunter.muse.w32.idle.038"] = {
		"si gira a metà, come per tornare a cambiare qualcosa, poi sembra giudicarlo tardi di parecchie ore.",
		"si ferma con la faccia di chi ha appena avuto l'idea migliore, molto dopo aver messo in pratica la peggiore.",
	},
	["cls.hunter.muse.w32.idle.039"] = {
		"mette in fila tre briciole trovate in fondo a una tasca, studia lo schieramento e fa avanzare quella di mezzo.",
		"tormenta un filo scucito con la concentrazione di un orafo, finché di filo scucito ce n'è parecchio più di prima.",
	},
	["cls.hunter.muse.w32.idle.040"] = {
		"si riscuote di colpo da un lungo ozio, la schiena per prima, come se qualcuno avesse detto il suo nome.",
		"un istante è altrove, con le mani molli, e quello dopo è presente per intero, senza che in mezzo si sia visto il passaggio.",
	},
	["cls.hunter.muse.w32.idle.041"] = {
		"lascia andare un sospiro così lungo e ben fatto che doveva averlo da parte da un pezzo.",
		"gonfia le guance, si tiene l'aria per un po' in mancanza di meglio e la restituisce a piccole rate.",
	},
	["cls.hunter.muse.w32.kindred.001"] = {
		"I corvi si ricordano le facce e le indicano ai piccoli. Può darsi che esista un intero stormo messo in guardia contro di me.",
		"Offendi un corvo e avrai offeso anche i suoi nipoti. Nessuna faida tra grandi casate è mai stata curata con tanto zelo.",
		"Avrò mancato di rispetto a un corvo? Uno mi ha guardato come si guarda chi ha un conto in sospeso. E salato.",
	},
	["cls.hunter.muse.w32.kindred.002"] = {
		"Del coraggio ne parliamo quando un'oca ti avrà fatto attraversare di corsa tutta l'aia.",
		"Con un lupo si può venire a patti. L'oca ha già deciso.",
	},
	["cls.hunter.muse.w32.kindred.003"] = {
		"In un branco, bada a chi comincia i giochi. Spesso è l'ultimo della fila, e senza di lui si salterebbero addosso l'un l'altro.",
		"Tutti chiedono del lupo che comanda. A me incuriosisce il buffone in fondo, quello che si prende i morsi, si rotola e fa giocare il branco intero.",
	},
	["cls.hunter.muse.w32.kindred.004"] = {
		"I corvi imperiali si lasciano scivolare giù per un pendio sulla schiena, poi risalgono e ricominciano. A cosa serva non l'ha capito nessuno, e spero che nessuno ci riesca.",
		"Ci sono corvi che lasciano cadere un rametto in volo solo per riprenderlo. Prova a spiegarlo con la fame.",
	},
	["cls.hunter.muse.w32.kindred.005"] = {
		"Davanti a un piatto nuovo il ratto assaggia una briciola e aspetta di vedere se muore. Con clienti così, mezza dozzina di locande chiuderebbe.",
		"Guarda cosa avanzano i ratti nel piatto. Una cucina non avrà mai giudici più sinceri.",
	},
	["cls.hunter.muse.w32.kindred.006"] = {
		"fa passare un ragnetto da una mano all'altra, dandogli sempre un posto dove andare, poi lo posa dove non cammina nessuno.",
		"si trova un ragno sulla manica, ci pensa su, e lo porta a braccio teso in un punto più tranquillo, come un ospite accompagnato in camera.",
	},
	["cls.hunter.muse.w32.kindred.007"] = {
		"Il rospo sta dove gli pare, mangia quello che passa e ha l'aria delusa da tutti. C'è di peggio, come vecchiaia.",
		"Ho un debole per i rospi. Non ce n'è uno che abbia mai provato a rendersi simpatico.",
	},
	["cls.hunter.muse.w32.kindred.008"] = {
		"Il cavallo con le orecchie, il gatto con la coda, l'orso con tutta la schiena: ogni creatura porta l'umore da qualche parte. Basta sapere dove guardare.",
		"Anche le bestie tengono il broncio. Il cane con la schiena, il cavallo con l'anca, il pappagallo con un intero vocabolario.",
		"Hanno le giornate buone e quelle storte, come chiunque. Nessuno lo scrive, e così ogni garzone di stalla lo scopre con un calcio.",
	},
	["cls.hunter.muse.w32.kindred.009"] = {
		"Il kodo si ricorda di chi gli ha messo addosso troppa roba. Per mesi non dice niente, e poi, un bel giorno, fa un passo indietro.",
		"Guardati dal rancore di una bestia così grossa e così lenta. Il tempo non le manca, e le basta appoggiarsi.",
	},
	["cls.hunter.muse.w32.kindred.010"] = {
		"I passeri litigano dal primo all'ultimo momento del giorno, poi si stringono tutti sullo stesso ramo. Conosco famiglie che non ci riescono.",
		"Quaranta passeri in una siepe: urlano tutti, e non se ne va nessuno. Se è una lite, è una lite felice.",
	},
	["cls.hunter.muse.w32.kindred.011"] = {
		"Della pulce si può dire tutto, ma non che guardi al casato. Re, mendicante, cane: per lei è sempre cena.",
		"Solo la pulce tratta il re e il cane del re esattamente allo stesso modo.",
	},
	["cls.hunter.muse.w32.kindred.012"] = {
		"Per un topo, attraversare una cucina è una campagna militare. Niente stendardi, niente canzoni, e per la prossima briciola riparte lo stesso.",
		"Prendi il topo: tutto ciò che vive se lo mangerebbe volentieri, e lui il tempo di lavarsi i baffi lo trova comunque.",
	},
	["cls.hunter.muse.w32.kindred.013"] = {
		"Le rondini attraversano mezzo mondo e ritrovano la stessa trave sopra la stessa stalla. Io sono capace di non vedere una locanda dall'altro lato della strada.",
		"Una rondine pesa meno di un cucchiaio, e chissà dove tiene una mappa intera, fino al chiodo giusto della trave giusta.",
	},
	["cls.hunter.muse.w32.kindred.014"] = {
		"Ogni grande felino comincia perdendo una zuffa con la propria coda.",
		"Un cucciolo di pantera punta una foglia, salta, manca la foglia e cade dal tronco. Poi si guarda subito in giro per sapere chi ha visto.",
		"A due mesi, il terrore della giungla starnutisce e si spaventa da solo. Trovo la cosa molto consolante.",
	},
	["cls.hunter.muse.w32.kindred.015"] = {
		"In una fila di formiche ho cercato il capitano. Non c'è. Meglio non dirlo ai capitani.",
		"Due formiche si incontrano, si toccano, ripartono. Una notizia che si dà così in fretta, mi piacerebbe sentirla.",
	},
	["cls.hunter.muse.w32.kindred.016"] = {
		"I maiali sono più furbi dei cani, e lo sanno. Se non ci credi, guardane uno in faccia.",
		"Davanti a un maiale non parlo mai dei miei piani. Chiamala prudenza.",
	},
	["cls.hunter.muse.w32.kindred.017"] = {
		"Il gufo deve tutta la sua fama alle sopracciglia. Guardalo quando cerca di ingoiare qualcosa di troppo grosso.",
		"Saggio come un gufo, si dice. Io ne ho visto uno restare girato all'indietro e fare finta che fosse voluto.",
	},
	["cls.hunter.muse.w32.kindred.018"] = {
		"All'avvoltoio non brinda nessuno. Calvo, gobbo, sempre ultimo a tavola, e senza di lui l'intera pianura puzzerebbe.",
		"L'avvoltoio ha brutte maniere e fa un lavoro onesto. Nella mia stima c'è entrato di peggio.",
	},
	["cls.hunter.muse.w32.kindred.019"] = {
		"La gente sente le iene e crede che ci sia da ridere. Più che altro sono nervi: chi sta in basso prega chi sta in alto di non mordere.",
		"Il riso delle iene l'ho sentito anche a tavole eleganti. Uno importante fa una battuta, e giù a ridere tutta la panca.",
	},
	["cls.hunter.muse.w32.kindred.020"] = {
		"trova un filo di piuma impigliato in una cucitura, lo lascia andare e lo segue con gli occhi finché non tocca terra.",
		"si toglie dalla manica un ciuffetto di piuma e ci soffia sotto, tenendolo in aria per tre respiri prima di stancarsi.",
		"tiene un batuffolo di piuma fra due dita, pare chiedersi a quale uccello manchi, e lo mette via.",
	},
	["cls.hunter.muse.w32.kindred.021"] = {
		"lascia che un insetto attraversi il dorso della mano, e non muove altro finché il viaggio non è finito.",
		"gira piano la mano, perché l'insetto che ci cammina sopra non si ritrovi mai a testa in giù.",
	},
	["cls.hunter.muse.w32.kindred.022"] = {
		"Le oche si accoppiano per la vita. Quando una manca, l'altra continua a lasciare un posto vuoto accanto a sé, e lo stormo glielo permette.",
		"Dicono che il cigno rimasto solo costruisca il nido lo stesso. Avrei preferito non saperlo.",
	},
	["cls.hunter.muse.w32.kindred.023"] = {
		"Tra le galline c'è la prima, c'è l'ultima, e in mezzo una lunga controversia. Metti dentro una gallina nuova e si riapre tutto il caso.",
		"Mi sono {g:fermato|fermata} un po' a guardare un pollaio all'ora del becchime. Ci ho capito le corti di tutti i re di cui ho sentito parlare.",
		"Chi becca chi: nel pollaio la legge è tutta qui, e nessuna ha mai chiesto di vederla per iscritto.",
	},
	["cls.hunter.muse.w32.kindred.024"] = {
		"Un vecchio lupo coi denti consumati, eppure in carne. In quel branco qualcuno gli lascia i pezzi teneri. Darei molto per sapere chi.",
		"Da soli, i deboli durano poco. Se incontri una bestia vecchia e zoppa col pelo lucido, vuol dire che ha degli amici.",
	},
	["cls.hunter.muse.w32.kindred.025"] = {
		"Arrivano i guai, e la tartaruga rientra in casa. La gente ne ride, e poi spende fior di monete per una porta con la serratura.",
		"La tartaruga non è mai fuori casa e non riceve mai visite. Ci sono momenti in cui la trovo una gran saggezza.",
	},
	["cls.hunter.muse.w32.kindred.026"] = {
		"Chiedilo al gabbiano: la cena non te l'ha rubata. La tenevi lì per aria, cosa doveva pensare?",
		"Non c'è niente, per terra e per mare, con l'aria innocente di un gabbiano che ha dentro il tuo pane.",
		"Mai voltare le spalle a un gabbiano. Non ha niente da perdere, e nemmeno la vergogna a rallentarlo.",
	},
	["cls.hunter.muse.w32.kindred.027"] = {
		"I raptor imparano ad aprire un chiavistello guardando come fai tu. Cos'altro abbiano imparato a forza di guardare, meglio non saperlo.",
		"Se un raptor ti osserva con la testa piegata, sta prendendo appunti. Cambia abitudini.",
	},
	["cls.hunter.muse.w32.kindred.028"] = {
		"Un orso con la schiena contro la corteccia ruvida e gli occhi chiusi. Nessun re, su nessun trono, ha mai avuto un'aria così soddisfatta.",
		"Essere un orso, avere un prurito e aver trovato l'albero giusto. Non saprei cosa aggiungere.",
	},
	["cls.hunter.muse.w32.kindred.029"] = {
		"Il piviere si trascina dietro un'ala sanissima per portarti lontano dalle uova. Il miglior bugiardo che conosca, e con la ragione migliore.",
		"Un uccellino così, che zoppica per finta sotto il naso di una volpe pur di salvare quattro uova. A chi sarà venuto in mente per primo?",
	},
	["cls.hunter.muse.w32.kindred.030"] = {
		"Mezzo querceto deve la vita a uno scoiattolo smemorato.",
		"Gli scoiattoli seppelliscono più di quanto ritrovino. Ho delle tasche che funzionano così.",
	},
	["cls.hunter.muse.w32.kindred.031"] = {
		"tamburella con due dita, a colpetti rapidi, come le ali di qualcosa che non sa decidersi a volare.",
		"aggancia i pollici, apre le mani a forma di uccello, gli fa dare due battiti d'ala e lo fa sparire.",
		"traccia nell'aria col dito il profilo di un'ala, ne corregge la punta e lascia perdere.",
	},
	["cls.hunter.muse.w32.kindred.032"] = {
		"fa un brontolio basso, rivolto a nessuno, come un orso che si rigira nel sonno.",
		"sbuffa piano, con aria offesa, come fanno i pony davanti alle pozzanghere.",
		"borbotta qualcosa in cui non c'è una sola parola, e che qualunque tasso avrebbe capito.",
	},
	["cls.hunter.muse.w32.kindred.033"] = {
		"preme quattro volte la punta del dito, aggiunge sotto un cuscinetto, una piccola orma precisa, e la cancella con la manica.",
		"si fa camminare due dita lungo l'avambraccio, zoppicando, si ferma e prova a zoppicare dall'altra parte.",
		"batte con la punta delle dita un'andatura: passo, trotto, poi quella di una bestia zoppa, e non si dà pace finché non viene giusta.",
	},
	["cls.hunter.muse.w32.kindred.034"] = {
		"affonda il collo nel colletto e si gonfia come un passero infreddolito: manca solo il becco.",
		"si sistema in tre piccole mosse, girandosi un po' ogni volta, come una gallina prima di essere contenta.",
	},
	["cls.hunter.muse.w32.kindred.035"] = {
		"Quando i lupi ululano, la gente spranga la porta. Di solito è solo un appello: chi c'è, chi è in ritardo, chi non ha portato niente.",
		"Ho ascoltato bene un branco che cantava. Ce n'è sempre uno che attacca stonato, e non lo cacciano mai.",
	},
	["cls.hunter.muse.w32.kindred.036"] = {
		"I marinai raccontano di un pappagallo che continuava a bestemmiare con la voce del padrone morto. La ciurma gli rispondeva per le rime, dicono, e gli dava da mangiare.",
		"In ogni porto si racconta di un pappagallo che chiede di uno che è annegato. Non so mai se è una storia da ridere.",
	},
	["cls.hunter.muse.w32.kindred.037"] = {
		"La capra saggia il recinto come il mercante il prezzo: tutti i giorni, palo per palo, con la faccia gentile.",
		"Se la capra è dove l'hai lasciata, conta le capre.",
		"Se il recinto tiene l'acqua, dicono i pastori, forse tiene anche una capra.",
	},
	["cls.hunter.muse.w32.kindred.038"] = {
		"Gli apicoltori dicono che alle api va detto tutto: nascite, nozze, un lutto in casa. Se le lasci all'oscuro, si offendono e se ne vanno.",
		"C'è l'usanza di bussare all'alveare prima di dargli una brutta notizia. Più garbo di quanto ne abbiano tanti messaggeri.",
	},
	["cls.hunter.muse.w32.kindred.039"] = {
		"Ho cercato qualcosa di gentile da dire sulle vespe. A tavola sono puntuali.",
		"Le api hanno una causa. Le vespe hanno il pungiglione e parecchio tempo libero.",
	},
	["cls.hunter.muse.w32.kindred.040"] = {
		"Hai mai guardato in faccia un pesce? È la faccia di chi ha appena sentito il prezzo.",
		"Le trote serbano rancore. Non posso provarlo, ma ce n'è una che mi darebbe ragione.",
	},
	["cls.hunter.muse.w32.kindred.041"] = {
		"Quando tutti i troni di questo mondo saranno polvere, uno scarafaggio attraverserà la polvere in cerca di briciole.",
		"Lo scarafaggio lo pestano tutti, e nessuno gli chiede mai come fa.",
	},
	["cls.hunter.muse.w32.kindred.042"] = {
		"Non prenderla sul personale. Il montone saluta tutti così.",
		"I montoni risolvono con una bella testata e tornano a brucare lo stesso prato. I consigli degli anziani ci mettono di più.",
	},
	["cls.hunter.muse.w32.kindred.043"] = {
		"I cani corrono nel sonno, muovono le zampe, inseguono qualcosa. Vorrei sapere se lo prendono mai.",
		"Un cane che dorme si lamenta: vorresti svegliarlo e vorresti lasciarlo stare. E se stesse vincendo?",
		"La lepre sogna la volpe? E la volpe sogna la lepre? E là dentro, ogni tanto, si incontrano?",
	},
	["cls.hunter.muse.w32.kindred.044"] = {
		"I vaccari dicono che ogni mucca ha un'amica del cuore, e che se le separi fa meno latte. Da allora le mucche le guardo in un altro modo.",
		"Due cavalli in un prato, testa contro coda, e ciascuno scaccia le mosche dal muso dell'altro. Qualcuno dovrebbe metterli su uno stendardo.",
	},
	["cls.hunter.muse.w32.larder.001"] = {
		"Il sale compra tempo. Una manciata, e la carne di tre giorni dura tre settimane.",
		"Tiro sul prezzo degli stivali, del sapone, del letto. Sul sale faccio solo finta, e chi lo vende se ne accorge.",
	},
	["cls.hunter.muse.w32.larder.002"] = {
		"Il legno da frutto fa un fumo dolce, la quercia un fumo onesto, e col pino la cena sa di tetto rattoppato.",
		"Mai affumicare sopra un legno che piange resina. La carne si conserva benissimo, perché poi non la mangia nessuno.",
	},
	["cls.hunter.muse.w32.larder.003"] = {
		"Pieghi la striscia. Se si piega e basta, aspetti. Se si spezza, hai aspettato troppo. Se fa una crepa e tiene, è pronta.",
		"La carne secca deve creparsi come cuoio vecchio e restare attaccata per due fili. Prima di allora è solo carne che va a male con calma.",
		"Secca quanto? Le dita lo sanno. La bocca non è mai riuscita a spiegarlo.",
	},
	["cls.hunter.muse.w32.larder.004"] = {
		"Dura, la carne secca? È solo affezionata: un morso ti fa compagnia per miglia.",
		"Più che mangiarla, con la carne secca ci si discute. E di solito ha ragione lei.",
	},
	["cls.hunter.muse.w32.larder.005"] = {
		"rosicchia l'angolo di qualcosa di secco e salato, senza nessuna fretta di sapere che animale fosse.",
		"si mette in una guancia un pezzetto di carne secca e ce lo lascia ad ammorbidire.",
	},
	["cls.hunter.muse.w32.larder.006"] = {
		"Un otre nuovo fa sapere tutto di capra. Dopo un mese, tutto sa di otre.",
		"Capra, poi pece, poi capra: è la prima settimana con un otre nuovo. Dopo, la lingua smette di protestare.",
	},
	["cls.hunter.muse.w32.larder.007"] = {
		"Un otre mezzo vuoto sciacquetta. Prima di tapparlo faccio uscire l'aria, e l'acqua viaggia a bocca chiusa.",
		"L'acqua chiacchiera, se nell'otre trova spazio. Perciò lo riempio, lo schiaccio bene e solo allora metto il tappo.",
	},
	["cls.hunter.muse.w32.larder.008"] = {
		"Si beve quando ce n'è, mica quando manca. La pancia è l'unico otre che non sega la spalla.",
		"Il modo più economico di portarsi l'acqua è averla già bevuta.",
	},
	["cls.hunter.muse.w32.larder.009"] = {
		"soppesa l'otre con una mano, gli presta orecchio e gli dà una scrollatina soddisfatta.",
		"fa scorrere il pollice lungo la cucitura dell'otre e poi guarda se è rimasto bagnato.",
		"calca il tappo dell'otre col palmo della mano, poi lo ricontrolla lo stesso.",
	},
	["cls.hunter.muse.w32.larder.010"] = {
		"Stecchi secchi, non più grossi di un dito. È un fuoco che ti cuoce la cena e non lo racconta in giro.",
		"Per un fuoco che sappia tacere ci vuole legna sottile, morta e senza corteccia. È nella corteccia che abita il fumo.",
	},
	["cls.hunter.muse.w32.larder.011"] = {
		"Due buche unite da un cunicolo: in una sta il fuoco, dall'altra respira. A dieci passi è un odore tiepido e basta.",
		"Al fuoco scavo una fossa, e accanto un'altra più piccola per l'aria. Scalda molto, mangia poco e tiene bassa la testa.",
	},
	["cls.hunter.muse.w32.larder.012"] = {
		"Il fuoco grande ti cuoce la faccia e ti lascia cruda la cena.",
		"Vuoi che ti vedano fin dalla valle accanto? Allora accomodati, aggiungi pure legna.",
		"Fuoco piccolo, pentola vicina. Fuoco grande, brutta storia.",
	},
	["cls.hunter.muse.w32.larder.013"] = {
		"Il fumo ti tradisce con chi ha gli occhi, la cipolla in padella con tutti quanti. La cena fredda è noiosa, ma sa tenere un segreto.",
		"Ho un debole per le cipolle, e le cipolle non conoscono la discrezione. Quando serve, mangio freddo.",
	},
	["cls.hunter.muse.w32.larder.014"] = {
		"Prima il fegato, che non viaggia. Poi i tagli teneri. La coscia può aspettare il sale, è una carne di buon carattere.",
		"La carne vuole un ordine: si mangia prima quello che va a male prima. Spesso il pezzo migliore deve fare la fila.",
	},
	["cls.hunter.muse.w32.larder.015"] = {
		"Le ossa si spaccano, si fanno sobbollire, si schiuma e ci si dimentica di loro. Il meglio sta in quello che tanti cuochi buttano ai cani.",
		"Midollo sul pane duro: è quello che i ricchi credono di mangiare quando pagano il burro.",
	},
	["cls.hunter.muse.w32.larder.016"] = {
		"Qualcuno cambia pane con cervo secco? Mi va bene anche il cantuccio duro. Ho dei progetti.",
		"Pane contro carne? Dell'una ne ho d'avanzo, l'altro me lo sogno.",
	},
	["cls.hunter.muse.w32.larder.017"] = {
		"Mi manca la crosta. Tutto quello che mi porto dietro si piega, si mastica o si sbriciola. Niente che scrocchi.",
		"Il pane fresco non dura, non sta nello zaino e non perdona chi ci si siede sopra. Ci penso più di quanto sia dignitoso.",
		"C'è chi sospira per la compagnia, chi per un letto di piume. Il mio debole è una pagnotta tiepida impastata da qualcun altro.",
	},
	["cls.hunter.muse.w32.larder.018"] = {
		"So fare quattro piatti. Tre sono stufato, e il quarto è quando mi dimentico lo stufato sul fuoco.",
		"La mia cucina ha due sapori: col sale, e mi sono scordato del sale.",
	},
	["cls.hunter.muse.w32.larder.019"] = {
		"Il mio stufato? Tu non fargli domande e lui non ti darà risposte.",
		"Cosa metto in pentola? Quello che sta per andare a male. Si chiama ricetta.",
		"Se galleggia, mangialo. Se affonda è carne, e mangialo lo stesso.",
	},
	["cls.hunter.muse.w32.larder.020"] = {
		"annusa un fagottino tirato fuori dallo zaino, ci riflette, annusa meglio e lo rimette in cima, tra le cose da mangiare presto.",
		"scarta un angolo di formaggio, ne raschia via qualcosa di verde con molta cura e riavvolge il resto.",
	},
	["cls.hunter.muse.w32.larder.021"] = {
		"Muffa sul formaggio: si taglia via. Muffa sul pane: addio pane. Muffa sulla carne: addio anche allo straccio che l'avvolgeva.",
		"Il formaggio un po' di verde lo perdona. Il pane no: quando la muffa si vede fuori, dentro ha già fatto il giro.",
	},
	["cls.hunter.muse.w32.larder.022"] = {
		"Le farfalline nella farina. Per i cuochi è una disgrazia. Per chi mette trappole, è farina che si è portata la carne da sé.",
		"Un vermetto nella farina, a occhi chiusi, è uva passa: così dicono i trappolatori. Secondo me l'uva passa non l'hanno mai vista.",
	},
	["cls.hunter.muse.w32.larder.023"] = {
		"Affumicare è un lavoro lento, e mettergli fretta non serve. Più fuoco cuoce solo il fuori, e sul dentro ti racconta bugie.",
		"Sotto la carne da affumicare ci vuole un fuoco basso e imbronciato, che in qualunque altra occasione ti farebbe vergognare.",
	},
	["cls.hunter.muse.w32.larder.024"] = {
		"Se nella salamoia l'uovo galleggia, il sale basta. Lo giurano i marinai. Poi resta il problema di andare in giro con un uovo.",
		"Metti un uovo nella salamoia, dicono i marinai: se sta a galla, è giusta. Cosa fare se l'uovo l'hai già mangiato, non lo dicono.",
	},
	["cls.hunter.muse.w32.larder.025"] = {
		"E il grasso si butta? Ci ungi gli stivali, ci riempi il lume e ci friggi la colazione.",
		"Chi sta per versare per terra del grasso buono passi prima da me. Ho un vasetto apposta.",
	},
	["cls.hunter.muse.w32.larder.026"] = {
		"La carne che lascio guastare è il debito peggiore. Nessuno viene a riscuoterlo, e io continuo a rovesciarmi le tasche.",
		"C'è chi butta un cosciotto guasto e pensa ai soldi. Io penso a quando camminava.",
	},
	["cls.hunter.muse.w32.larder.027"] = {
		"Pietra focaia, acciarino, un po' di tela bruciacchiata in una scatolina. Preferirei perdere la borsa che quella scatolina.",
		"L'esca per il fuoco ha una tasca tutta sua, a contatto con la pelle, dove resta asciutta. I soldi si accontentano di quella che avanza.",
	},
	["cls.hunter.muse.w32.larder.028"] = {
		"tira fuori una piccola scatola con l'acciarino, la apre, trova tutto al suo posto e la richiude con uno scatto.",
		"si rigira fra due dita una pietra focaia consumata, come un altro giocherebbe con una moneta.",
	},
	["cls.hunter.muse.w32.larder.029"] = {
		"Carne secca pestata, grasso sciolto, qualche bacca. Sembra un errore, e dura un anno.",
		"Panetto da viaggio: carne ridotta in briciole e tenuta insieme dal grasso. Brutto, pesante, quasi immortale. Conosco gente così.",
	},
	["cls.hunter.muse.w32.larder.030"] = {
		"Cucinare per una persona sola è soprattutto lavare. Prepari, mangi, e la pentola resta lì a guardarti.",
		"Un cucchiaio, una ciotola, nessuno a cui dare la colpa del sapore. C'è di peggio.",
		"Mangio direttamente dalla pentola. Il piatto è una cosa che ti porti dietro per fare bella figura con qualcuno.",
	},
	["cls.hunter.muse.w32.larder.031"] = {
		"scuote le briciole da un panno nel palmo della mano e le mangia con la massima serietà.",
		"scopre un'ultima briciola in una piega della manica, si guarda intorno e la fa sparire.",
	},
	["cls.hunter.muse.w32.larder.032"] = {
		"si lecca la punta di un dito, la posa sul sacchetto del sale, assaggia e chiude il sacchetto con due nodi.",
		"tasta il punto dove tiene il sale, più asciutto e meglio avvolto di ogni altra cosa che possiede.",
	},
	["cls.hunter.muse.w32.larder.033"] = {
		"Il pane duro serve a tre cose: cibo, martello, sgabello. Solo per la prima va messo a bagno.",
		"Certo pane lo cuociono perché duri quanto un assedio. A volte mi dispiace per l'assedio.",
	},
	["cls.hunter.muse.w32.larder.034"] = {
		"I fagioli vogliono mezza giornata di ammollo, e io li ammollo camminando. La cena si prepara da sé, là dentro.",
		"Un barattolo di fagioli e acqua, coperchio ben stretto, in mezzo allo zaino. Quando mi fermo, metà del lavoro è fatta.",
	},
	["cls.hunter.muse.w32.larder.035"] = {
		"O cucino o lavo. Chi pretende tutte e due le cose può mangiare rape crude.",
		"Alla mia pentola vale una regola: chi si lamenta del sale cucina la volta dopo.",
		"Cucino sempre abbastanza per due, se uno dei due non ha molta fame.",
	},
	["cls.hunter.muse.w32.larder.036"] = {
		"Le mosche sanno di una preda prima dei vicini. Pepe sul taglio, un telo sopra, e alla svelta.",
		"La guerra per la carne fresca non si fa coi lupi. Si fa con le mosche: io ho il pepe e il fumo, loro tutto il tempo che vogliono.",
	},
	["cls.hunter.muse.w32.larder.037"] = {
		"Ogni locanda ha la sua idea di zuppa, e ognuna ti dirà che le altre sbagliano. Con la bocca piena cerco di non prendere posizione.",
		"Un posto si capisce dalla zuppa. Se è lunga, annata magra; se sa di una cosa sola, di quella cosa ne hanno troppa.",
	},
	["cls.hunter.muse.w32.larder.038"] = {
		"Senza nessuno intorno cucino con attenzione. Basta che uno mi guardi e brucio tutto.",
		"Niente fa bruciare una cena come qualcuno che ne loda il profumo.",
	},
	["cls.hunter.muse.w32.larder.039"] = {
		"Quando compri la farina a peso, la bilancia lasciala perdere. Guarda il pollice.",
		"Quello che compro me lo porto in spalla, perciò una libbra la riconosco. Certe bilance, invece, no.",
		"Se un mercante non vuole farmi sollevare il sacco, mi ha già detto quanto pesa.",
	},
	["cls.hunter.muse.w32.larder.040"] = {
		"A chi sta a tre giorni da una bottega i soldi non fanno gola. Un cartoccio di sale sì, o un ago, o un paio di calze asciutte.",
		"Per i baratti mi porto le cosette che finiscono sempre a tutti. Bottoni d'oro non li ha mai chiesti nessuno.",
		"Lontano dalle botteghe cambia la moneta: il sale è argento, l'esca asciutta è oro.",
	},
	["cls.hunter.muse.w32.larder.041"] = {
		"C'è un momento in cui il grasso comincia a sfrigolare e la giornata intera si mette a sedere. Per quel suono mangerei anche male.",
		"A me basta lo sfrigolio della padella. Mangiare, dopo, è quasi una formalità.",
	},
	["cls.hunter.muse.w32.larder.042"] = {
		"gratta con l'unghia del pollice una crosta bruciata sul fondo del pentolino, e perde.",
		"inclina il pentolino, ci trova un'ammaccatura forse nuova e forse no, e la preme con una nocca.",
	},
	["cls.hunter.muse.w32.larder.043"] = {
		"La fame è una bugiarda educata. La prima ora chiede, la seconda supplica, poi comincia a raccontarmi che la corteccia si mangia.",
		"La fame vera la distinguo da quella per noia. Quella per noia vuole il formaggio. Quella vera si accontenta della crosta, e dello straccio.",
	},
	["cls.hunter.muse.w32.larder.044"] = {
		"La mia razione per le emergenze è sigillata con la cera, e ho giurato di non toccarla. Per aver giurato, la controllo un po' troppo.",
		"Proprio in fondo c'è un dolce al miele, per la giornata peggiore di tutte. Ogni tanto mi chiedo se questa basti.",
	},
	["cls.hunter.muse.w32.larder.045"] = {
		"I topi sentono il formaggio attraverso il cuoio, la tela, la cera e la mia buona opinione di me.",
		"Il topo lo rispetto. Non si porta dietro niente, non prepara niente, e mangia le mie gallette.",
		"Se appendo il cibo se lo prendono gli scoiattoli, se lo sotterro qualcuno scava. Ormai lo divido, di malavoglia.",
	},
	["cls.hunter.muse.w32.larder.046"] = {
		"spezza in due una galletta, confronta le metà e mette via la più grande per dopo.",
		"batte un tozzo di pane duro contro una nocca, ascolta il suono e stabilisce che può aspettare.",
		"si rigira tra le mani una mela grinzosa, in cerca del lato buono.",
	},
	["cls.hunter.muse.w32.larder.047"] = {
		"Quello che cucino è più buono in due. Se mangio per conto mio, faccio caso a cosa c'è dentro.",
		"Prima mangia, poi decidi. Metà dei piani sballati che ho sentito erano solo fame che parlava.",
	},
	["cls.hunter.muse.w32.larder.048"] = {
		"annusa un barattolino di spezie ormai vuoto, gli occhi socchiusi, e rimette in fretta il coperchio.",
		"alza il naso verso un profumo di cucina, vero o ricordato che sia, e deglutisce.",
	},
	["cls.hunter.muse.w32.larder.049"] = {
		"Il pepe costa più del mio cappello. Conto i grani uno per uno, poi starnutisco e se ne va la paga di una settimana.",
		"Con le spezie i mercanti si fanno pagare un odore. E io pago, perché il cinghiale scondito è davvero scondito.",
		"Di cosa sa lo zafferano? Più che altro, di miseria.",
	},
	["cls.hunter.muse.w32.larder.050"] = {
		"Mai fidarsi di un sasso bagnato vicino al fuoco. Prima tiene il broncio, poi scoppia, e addio zuppa.",
		"I sassi di fiume, attorno al fuoco, non metterceli. Hanno dentro l'acqua, e prima o poi te la rinfacciano.",
	},
	["cls.hunter.muse.w32.larder.051"] = {
		"pulisce un cucchiaio sulla manica, esamina sia il cucchiaio sia la manica, e prova con l'altra.",
		"strofina con un lembo del mantello una ciotola già pulita, la testa chiaramente da un'altra parte.",
		"si sciacqua la bocca con un sorso piccolo e lo manda giù, senza sprecarne una goccia.",
	},
	["cls.hunter.muse.w32.larder.052"] = {
		"Una bestia grossa e una fame piccola: il conto non torna mai. Allora salo, baratto, regalo, e cammino più piano.",
		"Quando c'è più carne che bocche, nei paraggi c'è sempre qualcuno con più fame di me. Basta chiedere.",
	},
	["cls.hunter.muse.w32.larder.053"] = {
		"mastica adagio, si ferma e si toglie di tra i denti una cosa che carne non è di sicuro.",
		"si stuzzica i denti con una scheggia d'osso, dedicando alla faccenda tutta l'attenzione.",
	},
	["cls.hunter.muse.w32.larder.054"] = {
		"Sempre cinghiale? Ma no. Certi giorni è cinghiale con la cipolla.",
		"Cinghiale arrosto, cinghiale in umido, cinghiale freddo. Un giorno apro una locanda, e non ci viene nessuno.",
		"Se un giorno faccio fortuna, mangio solo roba che non mi ha mai rincorso.",
	},
	["cls.hunter.muse.w32.larder.055"] = {
		"preme fra pollice e indice un pezzo di carne avvolto nella tela, e pare leggerci quanti giorni gli restano.",
		"stacca da una cucitura un granello di sale e se lo lascia sciogliere sulla lingua.",
		"ripassa sottovoce una ricetta, poi con un dito ne cancella quasi tutto nell'aria.",
	},
	["cls.hunter.muse.w32.larder.056"] = {
		"Ma la gente cosa ci mette, nello stufato? Dico sul serio. Io ci butto sempre le stesse tre cose.",
		"Chi sa fare il pane andrebbe ringraziato più spesso. Lo farei io, ma sembrerebbe che ne voglio dell'altro.",
	},
	["cls.hunter.muse.w32.larder.057"] = {
		"si annusa la manica, ci trova del fumo vecchio e non pare dispiacersene.",
		"si passa un dito unto sul dorso della mano finché la pelle non luccica, e non ne spreca nemmeno un po'.",
	},
	["cls.hunter.muse.w32.lore.001"] = {
		"Dove gli alberi si diradano e comincia l'erba hanno tutti qualcosa da sbrigare: di qua il riparo, di là la cena.",
		"Tra il folto di un bosco e il largo di un prato scelgo la cucitura. Il resto è quasi tutto scenario.",
	},
	["cls.hunter.muse.w32.lore.002"] = {
		"Chi su una mappa disegna un fiume dritto non ci ha mai messo i piedi a mollo.",
		"Di una mappa macchiata mi fido di più: vuol dire che qualcuno l'ha portata a spasso.",
		"Sulla carta una palude sono sei ciuffetti d'inchiostro. In sei ciuffetti d'inchiostro non ci ha mai perso uno stivale nessuno.",
	},
	["cls.hunter.muse.w32.lore.003"] = {
		"Se un guado prende il nome da una gamba rotta, io vado a cercare l'altro guado.",
		"I nomi belli, ai posti, li dà chi vende terreni. Quelli brutti, chi c'è cascato dentro.",
	},
	["cls.hunter.muse.w32.lore.004"] = {
		"Due villaggi ai lati di una collina le danno due nomi, e ognuno giura che a sbagliare è l'altro.",
		"Lo stesso fiume può cambiare nome tre volte prima del mare, e non pare che se ne accorga.",
		"Prova a chiamare una collina col nome che usano nella valle accanto: ti guardano come se avessi sputato nella minestra.",
	},
	["cls.hunter.muse.w32.lore.005"] = {
		"I cervi tracciano strade migliori degli ingegneri. Non hanno un gran progetto da difendere, solo gambe stanche.",
		"Il sentiero battuto dagli zoccoli gira intorno alla collina. Quello ideato da una mente brillante la scavalca, e ci si passa una volta sola.",
	},
	["cls.hunter.muse.w32.lore.006"] = {
		"Ogni sentiero ne vale due. Di tanto in tanto mi volto, per imparare la faccia dell'altro.",
		"All'andata conviene guardarsi spesso alle spalle. La via del ritorno si veste in un altro modo.",
		"Il bivio che all'andata era chiaro come una porta, al ritorno è un muro di cespugli. Così me ne imparo a memoria anche la schiena.",
	},
	["cls.hunter.muse.w32.lore.007"] = {
		"Se ti perdi, per prima cosa siediti. Ad allungare il passo ti perdi lo stesso, ma più lontano.",
		"Hai smarrito la strada? Torna all'ultimo punto di cui avevi certezza. Quello non si è mosso.",
	},
	["cls.hunter.muse.w32.lore.008"] = {
		"Nei mesi magri, di una valle si vedono le ossa: ogni fosso, ogni muretto. Imparala allora, e poi le foglie non ti imbrogliano più.",
		"Una valle nel pieno del verde e la stessa valle spoglia sono due posti diversi che si dividono un fiume.",
	},
	["cls.hunter.muse.w32.lore.009"] = {
		"Erba secca impigliata in un ramo, ben sopra la testa: ecco quanto si alza il fiume quando si arrabbia.",
		"Che il torrente sembri mansueto conta poco. Cerca sull'argine la riga delle erbacce secche, e dormi più in alto di quella.",
	},
	["cls.hunter.muse.w32.lore.010"] = {
		"L'acqua non sa tenere un segreto: basta una riga verde in mezzo al secco e si è tradita.",
		"Nelle terre aride cerco quello che è un po' troppo verde. Là sotto qualcosa sta bevendo.",
	},
	["cls.hunter.muse.w32.lore.011"] = {
		"Una pozza limpida senza un'orma intorno mi preoccupa più di una fangosa tutta calpestata.",
		"Dove non beve nessuno, non bevo neanch'io. In fatto di pozzi, i clienti a quattro zampe sbagliano di rado.",
		"Acqua bella, rive pulite, nemmeno un'impronta. Di pozze così qualcuno sa qualcosa, e gradirei che me lo dicesse.",
	},
	["cls.hunter.muse.w32.lore.012"] = {
		"si disegna un fiume storto sul palmo con la punta del dito, gli regala due affluenti e poi cancella tutto con una sfregata.",
		"ricostruisce un pezzo di paese sulla prima superficie piana: due sassolini per le colline, l'unghia del pollice per il valico.",
	},
	["cls.hunter.muse.w32.lore.013"] = {
		"apre una mappa spiegazzata, la gira da una parte, poi dall'altra, e la richiude con uno sbuffo.",
		"perde una breve lotta silenziosa contro una mappa che di tornare nelle sue pieghe non vuol saperne.",
		"guarda una mappa a braccio teso, poi col naso sulla carta, e infine la volta, casomai il retro ne sapesse di più.",
	},
	["cls.hunter.muse.w32.lore.014"] = {
		"cancella una riga su una mappa, ci scrive accanto qualcosa di minuscolo e ha l'aria piuttosto soddisfatta.",
		"aggiunge una crocetta al margine di una mappa, proprio dove il cartografo se l'era cavata con un mostro marino.",
	},
	["cls.hunter.muse.w32.lore.015"] = {
		"Uno spazio bianco sulla mappa vuol dire che al cartografo è venuta fame ed è tornato indietro.",
		"Delle mappe mi piacciono i vuoti. È l'unica parte che nessuno ha sbagliato.",
	},
	["cls.hunter.muse.w32.lore.016"] = {
		"passa il pollice lungo le venature di un pezzo di legno, piano, come si segue una valle su una mappa.",
		"percorre con lo sguardo una crepa lì vicino, anse e affluenti compresi, quasi ci cercasse il guado.",
	},
	["cls.hunter.muse.w32.lore.017"] = {
		"mormora un elenco di guadi, si incaglia sul quarto e ricomincia daccapo.",
		"recita sottovoce dei nomi di luogo, uno dietro l'altro, come se sgranasse una collana.",
		"pronuncia il nome di un villaggio lontano, lo riprova spostando l'accento e fa spallucce a tutte e due le versioni.",
	},
	["cls.hunter.muse.w32.lore.018"] = {
		"Per conoscere una terra, chiedi a chi va in cerca delle capre smarrite. Nessun re ha girato altrettanto il proprio regno.",
		"Il capraio, la levatrice, chi porta la posta: quei tre sanno tutte le scorciatoie, e anche quali si allagano.",
	},
	["cls.hunter.muse.w32.lore.019"] = {
		"La scorciatoia è una strada lunga che non si è presentata.",
		"Se fosse davvero una scorciatoia, ci sarebbero i solchi dei carri.",
		"Tutte le scorciatoie che mi consigliano finiscono con le parole: e poi si sale un pochino.",
	},
	["cls.hunter.muse.w32.lore.020"] = {
		"Ortiche in un quadrato preciso, un melo senza padrone: lì una volta c'era una casa.",
		"La gente se ne va, le erbe dell'orto restano. Se in mezzo al nulla trovi menta a perdita d'occhio, era la cucina di qualcuno.",
	},
	["cls.hunter.muse.w32.lore.021"] = {
		"Una strada abbandonata non muore mai del tutto: sopra, l'erba cresce più bassa, e al posto dei carri ci passano le lepri.",
		"Certe strade sopravvivono alla città dove portavano, e continuano a consegnare viandanti a nessuno.",
	},
	["cls.hunter.muse.w32.lore.022"] = {
		"Chi sarà stato il primo a guardare una collina rispettabilissima e a decidere che era un maiale addormentato?",
		"Metà delle cime, sulle mappe, porta il nome di un naso. Uno sale fin lassù e gli viene in mente lo zio.",
	},
	["cls.hunter.muse.w32.lore.023"] = {
		"Anni di cammino, e colleziono valli come altri collezionano cucchiai.",
		"Dopo tutti questi anni conosco più guadi che facce, e i guadi li saluto meglio.",
	},
	["cls.hunter.muse.w32.lore.024"] = {
		"Dicono che il muschio cresca solo a nord. Il muschio cresce dove gli pare.",
		"Chi si orienta col muschio si merita il posto dove il muschio lo manda.",
		"Prova a guardare un masso muschioso: il nord ce l'ha tutto intorno.",
	},
	["cls.hunter.muse.w32.lore.025"] = {
		"Meglio camminare appena sotto una cresta che in cima. Lassù vedi tutto, e tutto ricambia.",
		"Mai stagliarsi sul crinale, dicono gli esploratori, a meno di essere lì per farsi ammirare.",
	},
	["cls.hunter.muse.w32.lore.026"] = {
		"Si guada dove il fiume è largo e chiacchierone. Stretto e zitto vuol dire fondo.",
		"L'acqua che fa baccano è bassa. Come certa gente, solo più bagnata.",
	},
	["cls.hunter.muse.w32.lore.027"] = {
		"Subito dietro la collina, ti dicono. Quale collina, chi vive in collina non lo precisa mai.",
		"Ogni paese ha il suo miglio. Più la gente è cordiale, più viene lungo.",
	},
	["cls.hunter.muse.w32.lore.028"] = {
		"tira fuori un sassolino dalla tasca, ne studia il colore e lo rimette via come una moneta di un regno lontano.",
		"soppesa due sassi nella stessa mano, uno levigato e uno aguzzo, e tiene quello levigato.",
	},
	["cls.hunter.muse.w32.lore.029"] = {
		"indica il nulla con un dito fermo, borbotta una direzione e si gira di un quarto per controllare.",
		"a occhi chiusi ruota piano su di sé, poi li riapre per vedere se ci aveva preso.",
	},
	["cls.hunter.muse.w32.lore.030"] = {
		"I giunchi vogliono dire acqua alla caviglia, le tife acqua al ginocchio, e un bel praticello liscio vuol dire addio.",
		"In una palude, il verde più piano e più invitante è quello senza fondo.",
	},
	["cls.hunter.muse.w32.lore.031"] = {
		"La terra bruciata sembra finita. Poi arrivano i germogli, poi le lepri, poi tutti quelli a cui piace la lepre.",
		"Una stagione dopo l'incendio, mezzo paese è lì a brucare sul terreno nero.",
	},
	["cls.hunter.muse.w32.lore.032"] = {
		"Il giorno della mietitura un'intera città di topi resta senza tetto. I gufi sanno la data meglio del contadino.",
		"La mietitura è una festa oppure uno sfratto. Dipende dalla statura.",
	},
	["cls.hunter.muse.w32.lore.033"] = {
		"Non chiedermi quanto è lontano. Chiedimi quanto è in salita.",
		"In salita le miglia non contano. Conta le soste e le imprecazioni.",
	},
	["cls.hunter.muse.w32.lore.034"] = {
		"Mai prendere una mucca come punto di riferimento. Pare ovvio, finché il bivio c'è e la mucca no.",
		"Un buon punto di riferimento è brutto, isolato e troppo pesante da rubare.",
		"A sinistra alla quercia grande, ti dicono. Poi arrivi ed è un querceto. La gente è molto ottimista, in fatto di querce.",
	},
	["cls.hunter.muse.w32.lore.035"] = {
		"Qualcuno impila tre pietre a un bivio e tira dritto. Gli sconosciuti ci si fidano per generazioni, e sopra non c'è un nome.",
		"Un mucchietto di sassi al bivio giusto: tra sconosciuti non conosco cortesia più grande.",
	},
	["cls.hunter.muse.w32.lore.036"] = {
		"I castori sbarrano un ruscello, e presto c'è uno stagno, poi le anatre, poi chi è venuto per le anatre. Tutto a forza di denti.",
		"Due castori rovinano una mappa più in fretta di quanto un cartografo la disegni.",
	},
	["cls.hunter.muse.w32.lore.037"] = {
		"stringe il pugno e conta le nocche come cime, fermandosi alla sella tra la prima e la seconda.",
		"porta il pugno all'altezza degli occhi e ne studia i crinali, valle per valle.",
	},
	["cls.hunter.muse.w32.lore.038"] = {
		"Ricordo i posti meglio delle persone. L'ansa di un fiume te la disegno, la faccia del traghettatore no.",
		"Ho la testa piena di fossi. Per forza i nomi ci cadono dentro.",
	},
	["cls.hunter.muse.w32.lore.039"] = {
		"Mostrami un lupo che si sia fermato a un confine. E dire che sulla mappa la riga è bella spessa.",
		"I re tracciano i confini. Le oche ci volano sopra e lasciano cadere la loro opinione.",
	},
	["cls.hunter.muse.w32.lore.040"] = {
		"Certi mandriani sostengono che ogni valle abbia un punto in cui le bestie fanno tregua. Su dove sia non sono mai d'accordo, e forse è meglio.",
		"Si racconta di una fonte dove lupo e agnello bevono fianco a fianco. Chi dei due arrivi con sete e chi con fame, i racconti non lo dicono.",
	},
	["cls.hunter.muse.w32.lore.041"] = {
		"Vorrei seguire un fiume dal primo filo d'acqua fino al mare, senza un motivo da dare e senza nessuno che mi aspetti.",
		"Che effetto farà essere la sorgente di un grande fiume? Tutto quel fracasso a valle, e tu una macchia umida sotto un sasso.",
		"Da mettere tra le cose da fare senza scuse: trovare dove nasce un grande fiume, e scavalcarlo con un passo.",
	},
	["cls.hunter.muse.w32.lore.042"] = {
		"fa scorrere tra le dita un cordino annodato, sostando a ogni nodo come alle tappe di un viaggio.",
		"fa un nodino in un pezzo di spago, dice il nome di un ponte e controlla che almeno il nodo tenga.",
	},
	["cls.hunter.muse.w32.lore.043"] = {
		"osserva dove il passaggio ha consumato di più il suolo, e pare ricavarne chi ci cammina e da che parte svolta.",
		"guarda in basso prima che intorno, seguendo le vie tracciate da altri piedi.",
	},
	["cls.hunter.muse.w32.lore.044"] = {
		"descrive una valle nell'aria con tutte e due le mani, un versante ripido e uno dolce, a beneficio di nessuno.",
		"fa una collina con una mano e manda due dita dell'altra a girarle intorno, per la via lunga.",
		"inclina la mano aperta finché la pendenza non torna, poi fa una smorfia, come se toccasse alle gambe salirla.",
	},
	["cls.hunter.muse.w32.lore.045"] = {
		"versa qualche goccia d'acqua e guarda da che parte decide di andare.",
		"accompagna con la punta del dito un filo d'acqua rovesciata, finché quello non trova l'angolo più basso.",
	},
	["cls.hunter.muse.w32.lore.046"] = {
		"Paese nuovo? Informati su tre cose: dove si allaga, chi comanda e che cosa morde.",
		"In terra sconosciuta mangia del tuo, non toccare niente e sii gentile col traghettatore.",
	},
	["cls.hunter.muse.w32.lore.047"] = {
		"Ci sono due tipi di palude: quelle che puzzano, e quelle in cui sei dentro fino al collo e non ci fai più caso.",
		"La palude è un lago che non ha saputo decidersi.",
		"Per una palude non si passa mai andando altrove. Ci si finisce, e basta.",
	},
	["cls.hunter.muse.w32.lore.048"] = {
		"fa camminare due dita lungo l'avambraccio come su una strada di fiume, e si ferma prima del gomito, dove il ponte dev'essere crollato.",
		"segna un punto sul dorso della mano con l'unghia, ci riflette e lo sposta un po' più a sinistra.",
	},
	["cls.hunter.muse.w32.lore.049"] = {
		"Se lungo un fosso asciutto crescono i salici, scava lì. Se a dirti di scavare lì è un goblin, scava altrove.",
		"I salici sanno dove sta l'acqua. Chi scava pozzi sa dove stanno i soldi.",
	},
	["cls.hunter.muse.w32.mark.001"] = {
		"Due pietre una sull'altra possono essere un caso. Tre sono qualcuno che parla.",
		"La natura ammucchia le pietre, ma non le mette mai in ordine di grandezza. È così che distinguo un segnale da un mucchio.",
	},
	["cls.hunter.muse.w32.mark.002"] = {
		"Il segno va fatto all'altezza degli occhi, dicono. Di chi? Uno gnomo e un tauren farebbero la stessa pista senza vedere lo stesso segno.",
		"Un segno all'altezza del ginocchio per i bassi, uno in cima per gli alti. Chi sta in mezzo si pieghi o si allunghi.",
	},
	["cls.hunter.muse.w32.mark.003"] = {
		"Il segno più furbo che abbia mai lasciato era così furbo che non l'ha trovato nessuno. Nemmeno io.",
		"Un segno che nessuno capisce è un ornamento.",
		"Chi lo leggerà avrà freddo, fretta e nessuna idea di dove si trova. Meglio un segno un po' stupido.",
	},
	["cls.hunter.muse.w32.mark.004"] = {
		"Un segno continua a parlare molto dopo aver smesso di dire il vero. Quando il sentiero si chiude, qualcuno dovrebbe tornare a cancellarlo.",
		"Quanti vecchi segni mandano ancora gente assetata a un pozzo secco? A lasciarli sono in tanti. E a toglierli?",
	},
	["cls.hunter.muse.w32.mark.005"] = {
		"Ogni tanto trovo segni che non so leggere. Ma chi li ha fatti ci ha messo cura, e mezzo messaggio è già quello.",
		"Ogni banda ha i suoi segni. Un cerchio per una vuol dire riposo, per un'altra vuol dire scappa. Io ai cerchi porto rispetto.",
	},
	["cls.hunter.muse.w32.mark.006"] = {
		"Se metti un laccio, lascia un segno per le persone. I conigli non sanno leggere: non ci rimetti niente.",
		"Lega uno straccio vicino al laccio. Alla lepre non interessa, e qualche caviglia ringrazia.",
	},
	["cls.hunter.muse.w32.mark.007"] = {
		"Il gesso per un'ora, una tacca per una stagione, un mucchio di pietre per chi verrà dopo.",
		"Scelgo il segno in base a quanto deve durare. Quasi tutto quello che ho da dire vale un tratto di gesso.",
	},
	["cls.hunter.muse.w32.mark.008"] = {
		"Mi esercito in quello che so già fare, perché è piacevole. Chiamiamolo col suo nome: andare a trovare gli amici.",
		"Dovrei esercitarmi proprio in quello che evito. So benissimo cos'è. Ho molto da fare.",
	},
	["cls.hunter.muse.w32.mark.009"] = {
		"Bisogna smettere quando le mani ne vorrebbero fare un'altra. Anche le mani stanche imparano: imparano a farlo da stanche.",
		"Dieci prove buone, poi si posa tutto. L'undicesima è vanità, e con la dodicesima nasce un brutto vizio.",
	},
	["cls.hunter.muse.w32.mark.010"] = {
		"Senza pubblico mi riesce nove volte su dieci. Con una persona che guarda, sei. Con un bambino, lasciamo stare.",
		"La bravura è timida. Se inviti gente a vederla, ti si nasconde dietro la schiena.",
		"Qualcuno dice: fammi vedere. E i miei pollici si scordano di chi sono.",
	},
	["cls.hunter.muse.w32.mark.011"] = {
		"Un colpo finito a sinistra è un errore. Dieci colpi finiti a sinistra sono una notizia.",
		"Se sbaglio un po' dappertutto, è colpa della mano. Se sbaglio sempre nello stesso punto, ho torto su qualcosa, e con grande costanza.",
	},
	["cls.hunter.muse.w32.mark.012"] = {
		"Poca luce, terreno molle, un moscerino. Ho un elenco di scuse, in ordine di efficacia.",
		"Io non sbaglio mai. Ogni tanto colpisco una cosa che non interessava a nessuno.",
		"Chi lavora male dà la colpa agli attrezzi. Chi lavora bene pure, ma sottovoce.",
	},
	["cls.hunter.muse.w32.mark.013"] = {
		"La fermezza sta nei gomiti. E tutti lì a guardare le mani.",
		"Le mani mi tremano un poco, come a chiunque. Il mestiere sta nel tremare sempre allo stesso modo.",
	},
	["cls.hunter.muse.w32.mark.014"] = {
		"Prova a spiegare una cosa che fai senza pensarci, e ti si smonta fra le dita.",
		"Per trovare il buco in quello che sai, insegnalo a qualcuno che chiede perché.",
		"Perché così? Perché sì. Come risposta è misera, e ne sto ancora cercando una migliore.",
	},
	["cls.hunter.muse.w32.mark.015"] = {
		"Fai vedere una volta, piano. Poi taci. Il difficile è tacere.",
		"A chi impara non dire mai che è facile. Se sbaglia, gli hai dato dello stupido. Se ci riesce, gli hai tolto il gusto.",
	},
	["cls.hunter.muse.w32.mark.016"] = {
		"Quando qualcuno fa centro per la prima volta, si guarda intorno per vedere chi è stato. Di quella faccia non mi stanco mai.",
		"C'è un sorriso che viene a tutti al primo colpo riuscito, un attimo prima di ricordarsi della modestia.",
	},
	["cls.hunter.muse.w32.mark.017"] = {
		"Un vizio preso in una settimana richiede una stagione per cavarlo via, e resta il buco.",
		"Il mio pollice fa una cosa che non dovrebbe. Lo so io, lo sa lui, e per adesso vince lui.",
	},
	["cls.hunter.muse.w32.mark.018"] = {
		"Una striscia di cuoio bagnato e un solo nodo. Asciugando, stringe più di quanto potrei fare io.",
		"Quel rattoppo doveva reggere solo fino alla prossima città. Davanti a lui, di città non parlo più.",
		"Niente dura quanto una riparazione provvisoria. Quelle fatte bene sanno di esserlo, e si impigriscono.",
	},
	["cls.hunter.muse.w32.mark.019"] = {
		"Bello non è, ma non si stacca. Di queste due cose ne avevo promessa una.",
		"Riparato vuol dire che funziona. Bello è un altro prezzo.",
	},
	["cls.hunter.muse.w32.mark.020"] = {
		"Cordino, cera, punteruolo, tempo. Quando uno scarseggia, abbondo col successivo.",
		"Prima si cerca che cosa si è rotto, poi che cosa l'ha rotto. Chi salta il secondo passo ripara la stessa cosa ogni settimana.",
	},
	["cls.hunter.muse.w32.mark.021"] = {
		"Il gomito va bloccato. Il gomito non va mai bloccato. Me l'hanno detto due ottimi tiratori, sulla stessa panca.",
		"Chiedi a tre artigiani come si tiene un coltello: avrai quattro impugnature e una lite.",
	},
	["cls.hunter.muse.w32.mark.022"] = {
		"Tre piccole tacche sul manico, per riconoscerlo in mezzo a un mucchio. Nessuno ha mai provato a rubarmelo. Un po' mi offende.",
		"Segno le mie cose dove un ladro non guarderebbe. Il guaio è che poi non ci guardo nemmeno io.",
	},
	["cls.hunter.muse.w32.mark.023"] = {
		"incide con l'unghia un segno minuscolo sul bordo di una cinghia, lo studia e lo liscia via.",
		"si disegna tre trattini sul palmo con la punta di un dito, come se provasse un messaggio.",
	},
	["cls.hunter.muse.w32.mark.024"] = {
		"stende una mano aperta, osserva le punte delle dita contando piano fino a cinque e la richiude in un pugno morbido.",
		"apre e chiude le mani, prima l'una poi l'altra, dito per dito, come chi controlla i cardini di un cancello.",
	},
	["cls.hunter.muse.w32.mark.025"] = {
		"ripete a mani vuote i gesti di un lavoretto, ne sbaglia uno e riparte dall'inizio.",
		"prova un movimento a vuoto, lentissimo, poi appena un po' meno lento.",
	},
	["cls.hunter.muse.w32.mark.026"] = {
		"Una mano fa tutto il lavoro e l'altra regge le cose. Ogni tanto do un turno a quella pigra. Mette il broncio.",
		"E se mi facessi male alla mano buona? Me lo chiedo davanti alla zuppa, col cucchiaio nell'altra. Ci rimette la zuppa.",
	},
	["cls.hunter.muse.w32.mark.027"] = {
		"Mai sciogliere la cera troppo vicino al fuoco. Una volta ci cascano tutti. Due volte, non faccio nomi.",
		"Ogni piccola bruciatura che ho sulle dita comincia con le stesse parole: credevo fosse freddo.",
	},
	["cls.hunter.muse.w32.mark.028"] = {
		"Quasi tutti i lacci prendono per primo chi li ha fatti. Manica, stivale, orgoglio, in quest'ordine.",
		"Mi è capitato di stare su una gamba sola, con l'altra stretta in un laccio fatto da me, ad ammirarne la fattura.",
	},
	["cls.hunter.muse.w32.mark.029"] = {
		"Tiri spettacolari? No. Chiedimi cinquanta volte lo stesso tiro noioso.",
		"Una volta riesce a chiunque. Chiamami quando sei alla quinta.",
	},
	["cls.hunter.muse.w32.mark.030"] = {
		"Mi alleno da vicino, più vicino di quanto piaccia all'orgoglio, e arretro solo quando comincio ad annoiarmi.",
		"Si parte così vicino al bersaglio che sbagliare è impossibile. Poi un passo indietro, e ci si rimangia la parola impossibile.",
	},
	["cls.hunter.muse.w32.mark.031"] = {
		"Il lavoro fatto bene non si nota. La gente chiede chi l'ha fatto solo quando si rompe.",
		"Il complimento più alto che abbia sentito in questo mestiere è: mh.",
	},
	["cls.hunter.muse.w32.mark.032"] = {
		"C'è chi fa una tacca per ogni preda. Io le farei per le figuracce, ma non esiste un manico così lungo.",
		"Una volta ho trovato un bastoncino pieno di tacche. Giorni, debiti o cervi? Lui non si è sbottonato.",
	},
	["cls.hunter.muse.w32.mark.033"] = {
		"Lascio segni anche per me. Chi li legge ha sempre le gambe più stanche di chi li ha fatti.",
		"Sul cordino c'è un nodo che doveva ricordarmi qualcosa. Come nodo è perfetto. Come promemoria, meno.",
	},
	["cls.hunter.muse.w32.mark.034"] = {
		"Seguire i segni di uno sconosciuto è quasi un'amicizia. Non ci vedremo mai, e intanto cammino dove dice lui.",
		"Se un segno mi dice di girare a sinistra, penso a chi si è tolto un guanto per inciderlo. Poi giro a sinistra, e dico grazie ad alta voce.",
	},
	["cls.hunter.muse.w32.mark.035"] = {
		"Chi sa lasciare un segno ne sa lasciare anche uno falso. Prima di leggerlo, guardo com'è stato inciso.",
		"Quel segno vuol dire di qua, o vuol dire via di qua? È una domanda che di solito mi faccio con un piede a mezz'aria.",
	},
	["cls.hunter.muse.w32.mark.036"] = {
		"allinea a occhio due oggettini, ne sposta uno di un capello verso sinistra e li lascia stare.",
		"prende le misure a qualcosa col pollice alzato, prima con un occhio e poi con l'altro.",
	},
	["cls.hunter.muse.w32.mark.037"] = {
		"Fallo piano finché non ti annoi. Poi più piano. Dopo, se vuoi, parliamo di velocità.",
		"Più in fretta? Era sbagliato già a questa velocità. Perché al doppio dovrebbe venire giusto?",
	},
	["cls.hunter.muse.w32.mark.038"] = {
		"Dopo un sacco pesante, niente lavori di fino per un po'. Le dita lo stanno ancora portando.",
		"Le mani non sono ferme tutto il giorno, a nessuno. Conviene imparare quale ora si tengono per sé.",
	},
	["cls.hunter.muse.w32.mark.039"] = {
		"Nessuno ne sa di lacci quanto chi ne ha messo uno solo in vita sua.",
		"Chi sa poco dà consigli. A chi sa di più, quando glieli chiedono, viene la tosse.",
	},
	["cls.hunter.muse.w32.mark.040"] = {
		"Dopo tutti questi anni il primo nodo mi viene ancora storto. L'esperienza ce l'ha il secondo.",
		"Sono anni che lo faccio, e le mie mani scoprono sempre nuovi modi di sbagliare. Non me la prendo più.",
	},
	["cls.hunter.muse.w32.mark.041"] = {
		"borbotta i passaggi di un lavoro, arriva al quarto e aggrotta la fronte come se il quinto avesse cambiato posto.",
		"recita un elenco a mezza voce: cera, filo, la lima piccola. Dopo la lima c'è una lunga pausa.",
	},
	["cls.hunter.muse.w32.mark.042"] = {
		"spiega qualcosa a nessuno con due dita e un pollice, poi scuote la testa davanti alla spiegazione.",
		"mostra un nodo all'aria, con un cordino che non c'è, e a giudicare dalla faccia l'allievo è un po' lento.",
	},
	["cls.hunter.muse.w32.mark.043"] = {
		"si punta un gomito contro le costole, lo sposta di un dito e prova quanto riesce a star ferma la mano.",
		"porta il peso su un piede, poi sull'altro, cercando la posizione che non oscilla.",
	},
	["cls.hunter.muse.w32.mark.044"] = {
		"mette in fila sul palmo tre sassolini presi da una borsa, il più grosso a sinistra, e li fa ricadere dentro.",
		"traccia un segno nella polvere della manica, lo rilegge al contrario e lo spazza via.",
	},
	["cls.hunter.muse.w32.pack.001"] = {
		"Lo zaino si fa tre volte: con quello che voglio, con quello che serve, con quello che riesco a sollevare.",
		"Prima tiro fuori tutto. Poi ne rimetto metà sullo scaffale. Poi mi siedo sopra allo zaino, perché anche metà era troppo.",
	},
	["cls.hunter.muse.w32.pack.002"] = {
		"Le cose pesanti in alto, contro la schiena. Se metti la pentola in fondo, passa tutta la strada a cercare di farti sedere.",
		"Uno zaino fatto male è un ubriaco da portare in spalla: pende sempre dalla parte dove non vuoi andare.",
		"Il peso fra le scapole, la roba morbida sotto, e niente spigoli dalle parti dei reni.",
	},
	["cls.hunter.muse.w32.pack.003"] = {
		"si tira su lo zaino di un dito e pare guadagnarne un po' in altezza.",
		"infila il pollice sotto una cinghia, lascia respirare la spalla, poi rimette il peso dov'era.",
		"sposta una cinghia da un punto indolenzito a quello che lo sarà fra poco.",
	},
	["cls.hunter.muse.w32.pack.004"] = {
		"Due cucchiai. Perché ho due cucchiai? Ho una bocca sola. Eppure so che, se ne lasciassi uno, rimpiangerei proprio quello.",
		"Ho il ricambio di tutto, tranne che della cosa che si rompe.",
	},
	["cls.hunter.muse.w32.pack.005"] = {
		"La lista è corta: lama, fuoco, acqua, sale, ago, camicia asciutta. Il resto è comodità, e la comodità pesa più di tutto.",
		"Dovendo scappare con sei cose: coltello, acciarino, otre, sale, ago e camicia. Sulla camicia ci ho ragionato parecchio.",
	},
	["cls.hunter.muse.w32.pack.006"] = {
		"Prima di partire faccio una lista. Ottima lista. Quando mi serve, è sempre rimasta sul tavolo.",
		"Mai dimenticare la lista, dicono. Io non la dimentico mica. Dimentico dove l'ho messa.",
	},
	["cls.hunter.muse.w32.pack.007"] = {
		"conta qualcosa sulle dita, arriva alla quarta, si ferma e torna al pollice con la fronte aggrottata.",
		"mormora una lista a fior di labbra toccando una tasca per ogni parola, e alla fine gli avanza una parola.",
	},
	["cls.hunter.muse.w32.pack.008"] = {
		"Il peso cambia lungo la strada. Parto con le provviste, torno con le pelli, e da qualche parte nel mezzo c'è un giorno leggero.",
		"In ogni viaggio c'è un giorno in cui il cibo è quasi finito e lo zaino quasi vuoto. È lì che scopro quanto pesa la mia schiena.",
	},
	["cls.hunter.muse.w32.pack.009"] = {
		"La fibbia che tintinna si prende una pezza attorno. Se ci riprova, la butto via.",
		"Prima di partire, un salto sul posto. Quello che fa rumore si fascia; quello che insiste resta lì.",
		"Ogni cosa di metallo, nel mio zaino, porta una fasciatura. Sembra un piccolo ospedale.",
	},
	["cls.hunter.muse.w32.pack.010"] = {
		"scuote appena lo zaino vicino all'orecchio, coglie un tintinnio e si mette a cercare il colpevole.",
		"fa un piccolo molleggio sui talloni, ascolta cos'hanno da dire le cinghie e infila al suo posto un capo che penzola.",
	},
	["cls.hunter.muse.w32.pack.011"] = {
		"Le cose affondano. Quello che mi serve sta sul fondo, e quello che mi serviva nel viaggio prima è venuto a galla.",
		"Dentro gli zaini c'è una corrente. Il mozzicone di candela scende, il chiodo da scarpe sale, e nessuno li ha toccati.",
		"Come ci arriva la sabbia in un sacchetto mai aperto? Ho smesso di chiedermelo. Lo svuoto e basta.",
	},
	["cls.hunter.muse.w32.pack.012"] = {
		"affonda il braccio nello zaino fino al gomito, lo sguardo nel vuoto, e fruga in cerca di qualcosa che continua a spostarsi.",
		"estrae dallo zaino, nell'ordine, uno straccio, un cucchiaio, un altro straccio, e si arrende con dignità.",
		"trova in una tasca laterale una cosa che evidentemente non cercava più, e la rimette dove la perderà.",
	},
	["cls.hunter.muse.w32.pack.013"] = {
		"Sì, pesa. No, non voglio una mano. L'ultima mano che ho accettato mi è costata una padella.",
		"Vuoi portarlo tu? Prima alzalo. Ecco. Adesso sai perché in salita rido poco.",
	},
	["cls.hunter.muse.w32.pack.014"] = {
		"In fondo c'è una cosa che non serve a niente. L'ho lasciata fuori dieci volte, e dieci volte ho fatto dietrofront per riprenderla.",
		"Tutti si portano dietro un oggetto inutile, ed è l'ultimo che venderebbero. Qual è il mio, non lo dico.",
	},
	["cls.hunter.muse.w32.pack.015"] = {
		"Fammi vedere cosa uno ha lasciato fuori dallo zaino e ti dirò quante volte ha avuto sete.",
		"Stivali nuovi, cuscino di seta, niente acqua: ecco uno che al secondo giorno chiede in prestito.",
	},
	["cls.hunter.muse.w32.pack.016"] = {
		"Riempilo, fatti una rampa di scale e poi togline metà. Le scale non fanno complimenti.",
		"Questo non ti serve. Nemmeno questo. Questo invece sì, e ne hai portato uno solo.",
	},
	["cls.hunter.muse.w32.pack.017"] = {
		"tira le cinghie una per una, dall'alto in basso, e sembra fidarsi soltanto dell'ultima.",
		"piega in due una cinghia consumata, esamina le crepe nella piega e ci passa col pollice un velo di grasso.",
		"sposta una fibbia di un buco, ci pensa su e la rimette com'era.",
	},
	["cls.hunter.muse.w32.pack.018"] = {
		"Una cinghia avverte. Prima cigola, poi si allunga, poi un buco si strappa fino a quello accanto. Al quarto segno si rompe, e sempre in salita.",
		"Le cinghie muoiono vicino alla fibbia. Guardo lì per primo e lì per ultimo, e loro mi fregano cedendo nel mezzo.",
	},
	["cls.hunter.muse.w32.pack.019"] = {
		"allunga una mano dietro la spalla per grattarsi, trova lo zaino di mezzo e si accontenta di strofinarcisi contro.",
		"si massaggia il solco che la cinghia ha lasciato sulla spalla e sbuffa piano dal naso.",
	},
	["cls.hunter.muse.w32.pack.020"] = {
		"Chi l'ha fatto, questo zaino? Lasciamo stare. Lo so benissimo.",
		"Qua dentro c'è un coperchio. La pentola c'è, quindi un coperchio deve esserci.",
		"Ce l'avevo in mano un attimo fa. L'ultima volta che l'ho detto ci ho messo una settimana.",
	},
	["cls.hunter.muse.w32.pack.021"] = {
		"Tolta la pentola, lo zaino è un cuscino discreto. Con la pentola dentro è una discreta lezione.",
		"Dormo con la testa sulle provviste. Un po' per comodità, molto per via dei topi.",
	},
	["cls.hunter.muse.w32.pack.022"] = {
		"stende un quadrato di tela, ci allinea un ago, un cartoccio di sale e un mozzicone di candela, poi arrotola tutto più stretto di prima.",
		"ripiega una coperta in una forma che non può starci, ci si appoggia sopra e ce la fa stare.",
		"avvolge attorno alla mano un cordino fino a farne una matassina ordinata, e le trova un angolo.",
	},
	["cls.hunter.muse.w32.pack.023"] = {
		"Ogni cosa al suo posto, così la mano la trova alla cieca. Funziona finché la mano non deve rimetterla via.",
		"Tasca sinistra, fuoco. Tasca destra, ago e filo. In cima, il cibo. È un ordine perfetto, e dura mezza giornata.",
	},
	["cls.hunter.muse.w32.pack.024"] = {
		"solleva lo zaino, fa una smorfia, lo posa, ne toglie un cucchiaio e lo risolleva come se il problema fosse risolto.",
		"valuta la misura della cosa da infilare, poi quella dello zaino, poi guarda la cosa con profondo rimprovero.",
	},
	["cls.hunter.muse.w32.pack.025"] = {
		"Ho lasciato indietro pentole buone, corde buone e una sedia ottima. La sedia non la rimpiango. Alla pentola ci penso.",
		"A lasciare le cose ci si abitua. Poi un tratto di strada fradicio ti fa rimpiangere proprio quella coperta, quella e nessun'altra.",
	},
	["cls.hunter.muse.w32.pack.026"] = {
		"In bottega è tutto un affare, finché non devi portartelo in spalla.",
		"I mercanti mi mostrano lampade bellissime. Io chiedo sempre se camminano da sole.",
		"Comprerei molto di più, se nel prezzo ci fosse anche chi me lo porta.",
	},
	["cls.hunter.muse.w32.pack.027"] = {
		"Quante camicie? Una addosso, una ad asciugare, una che giuro essere asciutta. Dalla quarta in poi è vanità.",
		"La roba bagnata viaggia fuori, quella asciutta nel profondo. Là in mezzo c'è una camicia che non ha mai conosciuto una pozzanghera.",
	},
	["cls.hunter.muse.w32.pack.028"] = {
		"scopre un buchino nell'angolo di una sacchetta, ci infila un dito e fissa il dito con sgomento.",
		"rivolta una sacchetta, ne fa cadere un po' di polvere e un pisello secco, e rimette dentro il pisello.",
		"annusa l'interno di un sacco vuoto, storce la bocca e se lo appende aperto alla cintura perché prenda aria.",
	},
	["cls.hunter.muse.w32.pack.029"] = {
		"Il coltello te lo presto. La pentola pure. La coperta asciutta non si presta a nessuno.",
		"L'ago te lo presto se giuri. Ne ho persi più per colpa degli amici che dei pagliai.",
		"Riportamelo pulito. Non troppo, però, che poi mi insospettisco.",
	},
	["cls.hunter.muse.w32.pack.030"] = {
		"tiene un momento la mano appoggiata sullo zaino, come su un buon tavolo.",
		"dà due pacche decise allo zaino, come a chi ha appena accettato un accordo.",
	},
	["cls.hunter.muse.w32.pack.031"] = {
		"ha l'aria di soppesare a mente una padella e una seconda coperta, e a giudicare dalla faccia vince la padella.",
		"solleva un mozzicone di candela, valuta quanto durerebbe e lo ripone accanto ad altri due, corti uguale.",
	},
	["cls.hunter.muse.w32.pack.032"] = {
		"Dopo tutti questi anni ho una spalla più bassa dell'altra. I sarti me lo fanno notare. Lo zaino non si è mai scusato.",
		"Anni di cinghie mi hanno lasciato addosso un dito di pendenza. Adesso metto il peso a sinistra, per pareggiare.",
	},
	["cls.hunter.muse.w32.pack.033"] = {
		"Il tempo di chiudere tre fibbie, e sono già per strada.",
		"Faccio lo zaino prima che tu trovi il cappello. Trovare il mio, quella è un'altra faccenda.",
		"Sale, acqua, coperta. Una parola, e parto.",
	},
	["cls.hunter.muse.w32.sinew.001"] = {
		"Dove finisce uno starnuto, quando lo trattieni? Dietro gli occhi, credo. Se ne sta lì col broncio, poi torna con gli amici.",
		"Certi starnuti li ho ingoiati fino a farmi fischiare le orecchie. Chi parla dell'eleganza del mestiere non ha mai visto la mia faccia in quei momenti.",
	},
	["cls.hunter.muse.w32.sinew.002"] = {
		"Io starnutisco a tre per volta. Chi è ancora lì dopo il terzo o è sordo o è la cena.",
		"Basta uno starnuto, e un intero pomeriggio di immobilità se ne esce dal naso.",
	},
	["cls.hunter.muse.w32.sinew.003"] = {
		"si irrigidisce con un dito premuto sotto il naso, aspetta che lo starnuto passi e, quando passa davvero, sembra quasi restarci male.",
		"strizza tutta la faccia contro uno starnuto, ha la meglio e tira su col naso con una certa dignità.",
	},
	["cls.hunter.muse.w32.sinew.004"] = {
		"Il piede che si addormenta non avvisa. Lo scopri quando ti ci alzi sopra, e di solito è perché qualcosa si è messo a correre.",
		"Certe volte mi ritrovo con una gamba di legno. So che è mia perché è attaccata. Poi mi perdona, a forza di spilli.",
		"Cambia ginocchio prima che protesti. Quando protesta è tardi, e si fa sentire da tutti.",
	},
	["cls.hunter.muse.w32.sinew.005"] = {
		"scuote un piede senza dare nell'occhio, come fa il gatto quando ha messo la zampa in qualcosa.",
		"appoggia il peso su una gamba come se non fosse detto che risponda, stringe i denti per il formicolio e aspetta che finisca.",
	},
	["cls.hunter.muse.w32.sinew.006"] = {
		"Una spalla mi è rimasta più bassa dell'altra. Il mestiere tira il corpo dalla parte che usa, e nessun sarto ha mai avuto il coraggio di dirmelo.",
		"I miei due lati non vanno più d'accordo. Uno fa i lavori di fino, l'altro regge, e ciascuno è convinto che al vicino tocchi il lavoro comodo.",
	},
	["cls.hunter.muse.w32.sinew.007"] = {
		"ruota piano una spalla finché qualcosa non scrocchia, e annuisce, come se la risposta fosse quella prevista.",
		"porta un braccio di traverso sul petto, tira il gomito a sé e resta così ad allungarsi, gli occhi mezzi chiusi.",
		"pianta il pollice nel nodo alla base del collo e ci si appoggia contro, brontolando fra i denti.",
	},
	["cls.hunter.muse.w32.sinew.008"] = {
		"La mascella mi si stringe molto prima del resto. Se mi accorgo che i denti premono, vuol dire che da tre respiri ci stavo mettendo troppa forza.",
		"Quando la mira si guasta, il colpevole sta lontano dalle mani. Quasi sempre è la mascella. Qualche volta un dito del piede arricciato.",
	},
	["cls.hunter.muse.w32.sinew.009"] = {
		"Le mie mani non sanno riposare. Lasciale sole e trovano un filo tirato, una briciola, il bordo di un tavolo, e cominciano a migliorarlo.",
		"Le dita senza lavoro sono come i capretti: ti distrai un momento e si sono mangiate qualcosa.",
	},
	["cls.hunter.muse.w32.sinew.010"] = {
		"si accorge che le dita stanno tamburellando e ci posa sopra l'altra mano, con fermezza, come si calma un bambino.",
		"tocca col pollice la punta delle altre dita, una dopo l'altra, avanti e indietro, e non sembra rendersene conto.",
	},
	["cls.hunter.muse.w32.sinew.011"] = {
		"Io non mi appisolo mai. Faccio riposare gli occhi, prima uno e poi l'altro.",
		"Se ho gli occhi chiusi, sto ascoltando. Se russo, sto ascoltando con grande impegno.",
		"Io non russo. Tengo lontani gli animali grossi.",
	},
	["cls.hunter.muse.w32.sinew.012"] = {
		"Chi sta rigido trema come un filo pizzicato. Io punto all'immobilità di un sacco di grano.",
		"Stare fermi riesce meglio se smetto di reggermi e comincio a riposare: il peso giù nelle ossa, e che ci pensino loro.",
		"Bisogna lasciare un po' di gioco dappertutto. Chi si fa di pietra è il primo a creparsi.",
	},
	["cls.hunter.muse.w32.sinew.013"] = {
		"Il mio corpo si ribella sempre nello stesso ordine. Prima le reni, poi una palpebra, poi un pollice che non ha proprio niente di cui lamentarsi.",
		"Tieni una posa abbastanza a lungo e le varie parti mandano i delegati. La schiena detta condizioni, il collo chiede udienza, il pollice vuole solo che lo si noti.",
	},
	["cls.hunter.muse.w32.sinew.014"] = {
		"Appena mi accorgo che sto battendo le palpebre, il lavoro tocca a me. Giù. Su. Ma prima chi se ne occupava?",
		"Mai pensare alla propria lingua. Non c'è un posto comodo dove metterla, e si campa benissimo senza saperlo.",
	},
	["cls.hunter.muse.w32.sinew.015"] = {
		"Come faccio a stare immobile? Do un numero ai pruriti. Poi li gratto in ordine, a cose finite.",
		"Vuoi imparare a non muoverti? Comincia dalle sopracciglia. Sono le più pettegole di tutta la faccia.",
		"Stare fermi è facile. Stare fermi con l'aria di averlo scelto, quello sì che è un lavoro.",
	},
	["cls.hunter.muse.w32.sinew.016"] = {
		"Le mani fredde dicono bugie. Giurano di tenere stretta una cosa, e la cosa è già per terra.",
		"Quando le dita non sentono più, le metto sotto le ascelle e non penso a niente. Dieci respiri lì valgono più di un'ora passata a soffiarci sopra.",
	},
	["cls.hunter.muse.w32.sinew.017"] = {
		"apre e chiude le mani e passa in rassegna le dita, come un sergente convinto che qualcuna batta la fiacca.",
		"allunga una mano aperta, la sorveglia in cerca del minimo tremito e se la riprende con un grugnito breve.",
		"muove le dita, prima di una mano e poi dell'altra, come se provasse dei guanti che nessun altro può vedere.",
	},
	["cls.hunter.muse.w32.sinew.018"] = {
		"Una scheggia grande come un ciglio, e tutto il corpo trasloca in quel polpastrello per lagnarsi.",
		"Con una gamba indolenzita cammino tutto il giorno senza fiatare. Per una scheggia compongo lamenti funebri.",
	},
	["cls.hunter.muse.w32.sinew.019"] = {
		"Una delle mie narici fischia. Solo una, e solo nei momenti importanti. Le ho già fatto un discorsetto.",
		"Il singhiozzo. Tutti ti mettono in guardia da artigli e burroni, e del singhiozzo non parla mai nessuno.",
	},
	["cls.hunter.muse.w32.sinew.020"] = {
		"Il mio gomito prevede il tempo. Ci prende una volta su due. Anche una moneta, che però non fa male.",
		"Ho un collo che scrocchia così forte che la gente si abbassa.",
	},
	["cls.hunter.muse.w32.sinew.021"] = {
		"si raddrizza a poco a poco, come chi posa con cura un osso sull'altro.",
		"piega la testa verso una spalla, poi verso l'altra, e lì in mezzo qualcosa fa un piccolo scrocchio secco.",
	},
	["cls.hunter.muse.w32.sinew.022"] = {
		"solleva appena un piede, resta in equilibrio sull'altro, conta muovendo le labbra e lo rimette giù senza un rumore.",
		"oscilla di un niente in avanti, di un niente indietro, e si assesta dove il peso sembra voler stare.",
		"saggia il terreno con la punta del piede prima di affidargli tutto il resto.",
	},
	["cls.hunter.muse.w32.sinew.023"] = {
		"L'equilibrio sta di casa nelle caviglie. La testa si prende solo il merito, e il bernoccolo.",
		"Su un tronco bagnato ci passo senza pensarci. Appena ci penso, finisco in acqua, io e il pensiero.",
		"Una trave, un cornicione, una fila di sassi: i piedi se la cavano benissimo, finché non comincio a dare consigli.",
	},
	["cls.hunter.muse.w32.sinew.024"] = {
		"I piedi si fermano prima di me. Il resto arriva un attimo dopo e vuole sapere perché.",
		"A volte la mano è già sull'arma e il motivo è ancora per strada. Ho imparato a non ridere della mano.",
	},
	["cls.hunter.muse.w32.sinew.025"] = {
		"resta per un po' così immobile che la cosa comincia a notarsi, poi rovina tutto grattandosi il mento.",
		"si ferma tutto insieme, dalla testa ai piedi, come un cassettone appena posato a terra.",
	},
	["cls.hunter.muse.w32.sinew.026"] = {
		"Non sbadigliare. Me lo attacchi, e poi mi tocca dare la colpa a te.",
		"Uno sbadiglio attraversa una stanza più in fretta di una brutta notizia. Copriti la bocca.",
	},
	["cls.hunter.muse.w32.sinew.027"] = {
		"Al risveglio gli occhi li apro per ultimi. Prima faccio il giro del posto con le orecchie, e solo dopo lascio capire che non dormo.",
		"I primi momenti dopo il sonno spettano al naso e alle orecchie. Gli occhi servono per la conferma.",
		"Quando mi sveglio continuo a respirare come nel sonno. Se c'è qualcosa in piedi sopra di me, è meglio che lo scopra con calma.",
	},
	["cls.hunter.muse.w32.sinew.028"] = {
		"si posa due dita sul polso e resta lì a contare, finché il numero non sembra quello giusto.",
		"lascia uscire il fiato in tre rampe, con una sosta a ogni pianerottolo, e ricomincia dal fondo.",
	},
	["cls.hunter.muse.w32.sinew.029"] = {
		"muove la mascella di qua e di là, come se masticasse una parola che non vuole scendere.",
		"lascia cadere le spalle, scopre che c'era altra strada da fare e le lascia arrivare fino in fondo.",
		"si piega a sinistra finché fra le costole qualcosa non cede con un piccolo schiocco, poi pareggia a destra.",
	},
	["cls.hunter.muse.w32.sinew.030"] = {
		"ignora un prurito finché l'orgoglio lo consente, poi se ne occupa con l'espressione della beatitudine.",
		"cerca di arrivare a un punto fra le scapole che nessun braccio è fatto per raggiungere, e ne fa una questione personale.",
	},
	["cls.hunter.muse.w32.sinew.031"] = {
		"sbadiglia a bocca chiusa, senza ingannare nessuno, e si asciuga una lacrima da un occhio.",
		"ciondola in avanti di un dito, si riprende e si guarda attorno per capire se valeva.",
	},
	["cls.hunter.muse.w32.sinew.032"] = {
		"si accuccia, si alza, si accuccia un'altra volta, e pare chiedere il parere di ogni giuntura.",
		"passa dall'immobilità al passo con tanta lentezza che non si capisce quando il piede si sia staccato da terra.",
		"tiene un braccio teso di lato, e continua a tenerlo, con la faccia di chi sta pensando ad altro.",
	},
	["cls.hunter.muse.w32.sinew.033"] = {
		"infila il pollice sotto una cinghia, libera la piega di stoffa che c'era sotto e respira come se avessero aperto una porta.",
		"si sistema addosso un peso che non c'è, poi si liscia la stoffa sulla spalla.",
	},
	["cls.hunter.muse.w32.sinew.034"] = {
		"prova qualche passo sul bordo esterno dei piedi, qualcuno sui talloni, poi torna al modo solito.",
		"fa tre passi senza il minimo rumore, poi altri tre col massimo fracasso, e conoscere la differenza sembra una soddisfazione.",
	},
	["cls.hunter.muse.w32.sinew.035"] = {
		"Strisciare? Per la schiena è un toccasana. Per la camicia, un lutto.",
		"In piedi vedi il paese. Strisciando, conosci tutti quelli che ci abitano.",
	},
	["cls.hunter.muse.w32.sinew.036"] = {
		"Il pizzicore in gola sa sempre quando devi stare in silenzio. Sempre. Vorrei sapere chi lo avverte.",
		"Con uno starnuto si può trattare. Per la tosse, puoi solo chiedere scusa.",
	},
	["cls.hunter.muse.w32.sinew.037"] = {
		"La schiena dritta? Ma lo sai quanto ci ho messo a imparare a sembrare un cespuglio?",
		"Il bel portamento è per chi ci tiene a farsi vedere.",
	},
	["cls.hunter.muse.w32.sinew.038"] = {
		"Se ti si stringono i pugni, lasciali perdere. Abbassa le spalle, e le mani verranno dietro.",
		"Stanchezza? Ci si sdraia per bene e si lascia lavorare il pavimento. Nessuno si fa mai aiutare dal pavimento.",
		"Se il sonno non viene, non corrergli dietro. Conta le dita dei piedi, ma da dentro.",
	},
	["cls.hunter.muse.w32.sinew.039"] = {
		"Testa e spalle: è la sagoma che ogni creatura conosce e teme. Io mi metto un po' di sbieco e divento una cosa qualunque.",
		"In natura non c'è niente di dritto come una persona sull'attenti. Piega qualcosa. Basta un gomito.",
		"Una schiena storta e un cappello sbilenco hanno salvato più cacciatori del coraggio.",
	},
	["cls.hunter.muse.w32.sinew.040"] = {
		"C'è una stanchezza delle gambe, e a cena è una buona compagnia. Quella dietro gli occhi è un'altra faccenda, e una dormita non basta a saldarla.",
		"I piedi stanchi mi fanno andare piano. Le orecchie stanche mi fanno fare sciocchezze. Meglio i piedi.",
	},
	["cls.hunter.muse.w32.sinew.041"] = {
		"C'è sempre un livido di cui non so dare conto. Gli chiedo che cos'è successo, e lui diventa giallo.",
		"Mi trovo addosso dei graffi senza una storia. Qualcosa, da qualche parte, la starà raccontando al posto mio.",
	},
	["cls.hunter.muse.w32.sinew.042"] = {
		"L'altra mano è scema. Volenterosa, di buon cuore, ma scema. Le faccio allacciare i bottoni, così cresce.",
		"La mano brava fa tutto e l'altra le regge il cappello. Un giorno la brava si farà male, perciò all'altra faccio fare pratica.",
		"Ho provato a mangiare con la mano sbagliata, per istruirla. Lei non ha imparato niente, e ha cenato il mento.",
	},
	["cls.hunter.muse.w32.sinew.043"] = {
		"Esiste una caduta più lunga dell'ultimo gradino, quando il gradino non c'è?",
		"La gamba decide quant'è alto uno scalino prima di arrivarci. Se lo scalino la pensa diversamente, lo viene a sapere tutta la schiena.",
	},
	["cls.hunter.muse.w32.sinew.044"] = {
		"Riconoscerei uno sconosciuto tra la folla solo dal modo di camminare. Il mio, di passo, non lo riconoscerei neanche incrociandolo su un ponte.",
		"Come sono, di spalle? Lo sa chiunque mi abbia mai seguito, e io non lo scoprirò mai.",
	},
	["cls.hunter.muse.w32.sinew.045"] = {
		"Quando corro con la velocità del ghepardo arrivo all'angolo, e il cervello mi raggiunge un attimo dopo, col fiatone.",
		"La velocità presa in prestito è una bellezza. La frenata, invece, resta tutta mia.",
	},
	["cls.hunter.muse.w32.sinew.046"] = {
		"Il letto morbido è un tranello. Affondo, sudo, sogno paludi, e a un certo punto mi ritrovo sul pavimento, in pace col mondo.",
		"I materassi di piume sono dei gran maleducati. Cedono in mezzo e ti si affollano ai lati.",
		"Sui letti la mia schiena ha le sue idee. Vota per le assi.",
	},
	["cls.hunter.muse.w32.tool.001"] = {
		"Presta un coltello e torna indietro con meno filo e una spiegazione in più.",
		"Il mio coltello lo chiedono persone attente e lo restituiscono dei bugiardi. Sono sempre le stesse.",
	},
	["cls.hunter.muse.w32.tool.002"] = {
		"È la pietra a dirmi quando il filo è pronto: il raschio si assottiglia fino a diventare un sussurro.",
		"Affilo a orecchio. A metà lama il suono cambia, ed è lì che sta il guaio.",
	},
	["cls.hunter.muse.w32.tool.003"] = {
		"Un nodo che tiene lo sa fare chiunque. A me serve quello che tiene una settimana e poi si scioglie appena glielo chiedo.",
		"Le virtù di un nodo sono due: restare e andarsene. Di solito si controlla solo la prima.",
		"Se per disfarlo mi servono i denti, l'ho fatto male.",
	},
	["cls.hunter.muse.w32.tool.004"] = {
		"Se mi tagli la corda, mi devi una corda. Se la sciogli, pari e patta.",
		"Metti via il coltello. È un nodo: una via d'uscita ce l'ha.",
	},
	["cls.hunter.muse.w32.tool.005"] = {
		"Gli aghi non si spezzano mai al primo punto. Aspettano l'ultimo, quando ormai ti fidi.",
		"Tre aghi nell'astuccio, e per qualche legge che nessuno mi ha mai spiegato si rompe sempre quello buono.",
	},
	["cls.hunter.muse.w32.tool.006"] = {
		"Una goccia d'olio, stesa finché quasi sparisce. Con due, tutta la polvere del circondario viene ad abitarci.",
		"Troppo olio fa più danni di nessun olio. Lo si capisce togliendo la sabbia da una cerniera con uno spillo.",
	},
	["cls.hunter.muse.w32.tool.007"] = {
		"Il filo cerato stride quando lo si stringe. Mi fido delle cuciture che protestano.",
		"Un pezzetto di cera non pesa niente e rimedia a metà dei guai. L'altra metà sono le persone.",
	},
	["cls.hunter.muse.w32.tool.008"] = {
		"Possiedo quattro ami. Finora hanno preso tre maniche, un pollice e, quando è andata bene, la cena.",
		"Un amo sciolto non ha un posto sicuro dove stare. Ti troverà lui: è nato per quello.",
	},
	["cls.hunter.muse.w32.tool.009"] = {
		"Un campanellino su un filo, all'altezza della caviglia. Ha il sonno più leggero del mio e a cena non pretende la sua parte.",
		"Prima di mettermi in cammino infilo uno straccetto nel campanello. Da solo non capisce quando è ora di tacere.",
	},
	["cls.hunter.muse.w32.tool.010"] = {
		"Un pugno da terra per la lepre, di più per la volpe. A tirare a indovinare, il laccio insegna solo a scavalcarlo.",
		"Il cappio conta meno dei due rametti che gli stanno accanto: sono loro a convincere la lepre di aver scelto da sola.",
	},
	["cls.hunter.muse.w32.tool.011"] = {
		"Un laccio scattato e vuoto è una lettera: è passato qualcuno, ha avuto ingegno, e ti spiega anche in che modo.",
		"Meglio un laccio scattato a vuoto che uno mai toccato. Almeno l'indirizzo era giusto.",
	},
	["cls.hunter.muse.w32.tool.012"] = {
		"I manici si consumano da un lato solo, quello di chi li usa. Prova a prestare il tuo: lo impugneranno tutti male.",
		"Un manico nuovo è la stretta di mano di uno sconosciuto. Ci vuole una stagione d'uso prima che lasci perdere le cortesie.",
	},
	["cls.hunter.muse.w32.tool.013"] = {
		"Coltello a destra, cordino a sinistra, ago nella fodera. Meglio perdere l'attrezzo che l'abitudine di dove sta.",
		"Ogni cosa che porto ha un posto solo. Dal momento in cui devo cercarla, è bagaglio.",
	},
	["cls.hunter.muse.w32.tool.014"] = {
		"Quale nodo? Quello che tiene. Un nome ce l'hanno tutti, e mai lo stesso per due persone.",
		"So fare undici nodi e ne uso tre. Gli otto che avanzano servono a fare bella figura.",
	},
	["cls.hunter.muse.w32.tool.015"] = {
		"Ogni mano annoda a modo suo. Da un nodo si capisce se chi l'ha fatto era mancino, aveva fretta o aveva paura.",
		"I nodi degli sconosciuti li sciolgo piano. Dentro c'è una persona che tira dalla parte sbagliata.",
	},
	["cls.hunter.muse.w32.tool.016"] = {
		"si avvolge un pezzo di cordino attorno a due dita, lo annoda, lo scioglie con uno scossone e prova in un altro modo.",
		"apre un nodo con l'unghia del pollice, guardando tutt'altro.",
		"fa un nodino con una mano sola, lo esamina e lo disfa sbuffando appena.",
	},
	["cls.hunter.muse.w32.tool.017"] = {
		"prova il filo del coltello sull'unghia, guarda dove morde e dove scivola, e lo rimette via con aria poco convinta.",
		"inclina la lama da una parte e dall'altra, in cerca di quel puntino lucido che vuol dire una tacca.",
	},
	["cls.hunter.muse.w32.tool.018"] = {
		"fa scorrere un cordino tra le dita, un palmo dopo l'altro, e si ferma due volte dove lo sente sottile.",
		"avvolge un cordino tra la mano e il gomito in giri regolari, poi infila il capo sotto, dove non può scappare.",
	},
	["cls.hunter.muse.w32.tool.019"] = {
		"La corda muore cominciando dai capi. Se li fasci bene, dura più di chi l'ha comprata.",
		"Una corda sfilacciata almeno ti avverte. È una cortesia rara, fra le cose che stanno per cedere.",
	},
	["cls.hunter.muse.w32.tool.020"] = {
		"Coltello da due soldi, dito da ricucire. Indovina come lo so.",
		"Ho comprato quello economico. Poi un altro economico. Poi quello buono.",
	},
	["cls.hunter.muse.w32.tool.021"] = {
		"Ho visto in vendita un coltello con dentro cucchiaio, sega e punteruolo. Faceva di tutto, tranne tagliare.",
		"Quello che ti vendono buono per dieci lavori li fa male tutti e dieci. A me dai quello che ne fa uno.",
	},
	["cls.hunter.muse.w32.tool.022"] = {
		"La ruggine comincia dove si sono posate le dita. Ogni attrezzo, piano piano, prova a ricordarsi una mano.",
		"Una ruggine grande come un seme costa un minuto. Grande come una moneta, costa un coltello.",
	},
	["cls.hunter.muse.w32.tool.023"] = {
		"Niente fa più rumore di un fodero vuoto.",
		"La mano va alla cintura, trova il coltello e torna alle sue faccende. Lo fa venti volte al giorno, e a me non dice niente.",
	},
	["cls.hunter.muse.w32.tool.024"] = {
		"si tocca la cintura in tre punti, a sinistra, dietro, a destra, e a quanto pare sono tutti in casa.",
		"fa l'appello degli attrezzi a tentoni, muovendo le labbra, e ricomincia da capo quando ne manca uno.",
	},
	["cls.hunter.muse.w32.tool.025"] = {
		"Una volta qualcuno ha guardato una spina e ha pensato a un pesce. Mi sarebbe piaciuto cenarci insieme.",
		"L'amo, l'ago, il nodo: non si sa a chi siano venuti in mente, e da allora nessuno ha trovato di meglio.",
	},
	["cls.hunter.muse.w32.tool.026"] = {
		"Il buco lo fa il punteruolo, il merito se lo prende l'ago.",
		"Chi spinge l'ago nel cuoio spesso senza punteruolo ha già perso. Il cuoio non ha fretta, e soprattutto non ha pollici.",
	},
	["cls.hunter.muse.w32.tool.027"] = {
		"Un chiodo storto, l'anello di una cinghia rotta, un dito di filo di ferro. Non riesco a buttarli, e una volta su dieci ho ragione io.",
		"A cosa serve? Boh. Resta nella borsa. Nell'istante in cui lo butto, lo scoprirò.",
	},
	["cls.hunter.muse.w32.tool.028"] = {
		"La resina attacca sul cuoio, sul legno, sulla pietra e sulle dita. Delle quattro, una non era prevista.",
		"La colla di pelle puzza come una condanna. Poi asciuga, e la crepa diventa il punto più forte del manico.",
	},
	["cls.hunter.muse.w32.tool.029"] = {
		"No, il mio coltello non ha un nome. Di cose che non rispondono quando le chiamo ne conosco già abbastanza.",
		"Alle spade si dà un nome, agli aghi mai. E indovina quale dei due ha tenuto in vita più gente.",
	},
	["cls.hunter.muse.w32.tool.030"] = {
		"I cordai dicono che una fune ricorda ogni peso che ha retto. Nel dubbio, a quelle vecchie non appendo niente a cui tengo.",
		"Tra chi fa corde si crede che quella nuova vada tirata forte, perché impari chi comanda. Mezza superstizione, mezzo buon consiglio.",
	},
	["cls.hunter.muse.w32.tool.031"] = {
		"Certi cacciatori di pelli il coltello non te lo passano: lo posano, e lo prendi tu. Il litigio, dicono, resta sul tavolo.",
		"Fra i conciatori si dice che un coltello regalato taglia l'amicizia. Così lo paghi una moneta di rame. Per un amico è un affare.",
	},
	["cls.hunter.muse.w32.tool.032"] = {
		"Chi mette un laccio gli deve una visita. Abbandonato, è solo crudeltà con un nodo in mezzo.",
		"Cinque lacci messi, cinque da ricordare. Se me ne vengono in mente quattro, prima di cena c'è da camminare.",
	},
	["cls.hunter.muse.w32.tool.033"] = {
		"passa la cera su un filo tra pollice e indice finché non stride, poi si ferma, come se la domanda fosse quella.",
		"scuote una scatoletta d'olio vicino all'orecchio, sente ben poco e la richiude con grande riguardo.",
	},
	["cls.hunter.muse.w32.tool.034"] = {
		"Prima regola delle trappole: contarle. Seconda: contarsi le dita.",
		"A una trappola non importa chi l'ha messa. Ho uno stivale che può testimoniare.",
	},
	["cls.hunter.muse.w32.tool.035"] = {
		"Una trappola è soprattutto il terreno che ha intorno. Il meccanismo è la parte facile; quella lunga è far sembrare tutto intatto.",
		"Quando ho messo una trappola faccio un passo indietro e provo a vederla come la vedrebbe chi ha fame e va di fretta.",
	},
	["cls.hunter.muse.w32.tool.036"] = {
		"I manici incisi fanno un figurone su una parete. Bagnati, scappano di mano. A me il legno brutto, con un giro di cordino.",
		"Il coltello più bello di ogni bottega è quello che nessuno sporcherà mai. Mi fa un po' pena.",
	},
	["cls.hunter.muse.w32.tool.037"] = {
		"segue una cucitura con la punta del dito, si ferma su un punto allentato e lo fissa male.",
		"scopre un filo che pende, valuta se tirarlo o lasciarlo stare e lo taglia con i denti.",
	},
	["cls.hunter.muse.w32.tool.038"] = {
		"Ogni cosa che ho alla cintura tintinna a modo suo. Le ho zittite tutte con stracci e cera, tranne una, e non capisco quale.",
		"Due pezzi di metallo vicini finiscono per chiacchierare. Ci metto in mezzo del cuoio, come si fa a tavola con due ospiti litigiosi.",
	},
	["cls.hunter.muse.w32.tool.039"] = {
		"Affilalo prima che ti serva. Dopo si chiama rimpianto.",
		"Mano leggera sulla pietra. Lo devi affilare, mica castigare.",
	},
	["cls.hunter.muse.w32.tool.040"] = {
		"Il miglior punteruolo che abbia mai impugnato era fatto per calzolai. Ogni mestiere ruba a quello accanto, e nessuno se la prende.",
		"I velai hanno gli aghi migliori, i guaritori il filo migliore. Compro da chi non può permettersi un punto sbagliato.",
	},
	["cls.hunter.muse.w32.tool.041"] = {
		"Delle cose piccole, sempre due: una da usare e una da perdere.",
		"Porta il ricambio e il primo non si rompe mai. Il ricambio serve esattamente a questo.",
	},
	["cls.hunter.muse.w32.tool.042"] = {
		"alita su un anellino di metallo, lo strofina sulla manica e controlla se è cambiato qualcosa.",
		"gratta via un puntino di ruggine da una fibbia con l'unghia, poi si esamina l'unghia.",
	},
	["cls.hunter.muse.w32.tool.043"] = {
		"si sfila dal colletto un ago ricurvo, lo guarda come si guarda un ospite inatteso e lo rimette dov'era.",
		"solleva un ago, chiude un occhio e manca la cruna col filo una volta, due, e la terza con sentimento.",
	},
	["cls.hunter.muse.w32.tool.044"] = {
		"avvolge in uno straccetto qualcosa che tintinna, lo agita accanto alla testa e annuisce.",
		"dà una scrollatina alla cintura, ascolta se qualcosa suona e sposta una borsa di un dito.",
	},
	["cls.hunter.muse.w32.tool.045"] = {
		"fa un cappio scorsoio con un pezzo di cordino, lo lascia aprire e lo misura col pugno chiuso.",
		"infila due dita in un cappio e se lo stringe addosso, prima piano, poi in fretta, poi piano.",
	},
	["cls.hunter.muse.w32.tool.046"] = {
		"pulisce una lama da un lato, la gira e pulisce anche l'altro, benché nessuno dei due sembrasse sporco.",
		"sfila il coltello di un dito dal fodero e lo rimanda dentro, due volte, badando al rumore che fa.",
	},
	["cls.hunter.muse.w32.tool.047"] = {
		"apre una borsa con uno scatto, ci rimesta dentro con un dito e la richiude prima che qualcuno possa fare domande.",
		"si rovescia nel palmo una borsetta: un chiodo, un amo, un pezzo di filo di ferro. Torna dentro tutto, tranne la lanugine.",
	},
	["cls.hunter.muse.w32.tool.048"] = {
		"si succhia un polpastrello punto e guarda un ago con rancore.",
		"dà la caccia a una scheggia nel pollice con la punta del coltello, borbottandole contro come a un mulo testardo.",
	},
	["cls.hunter.muse.w32.tool.049"] = {
		"strattona un nodo, lo strattona più forte e lo lascia in pace con una specie di rispetto.",
		"saggia una legatura con uno strappo, poi con uno più deciso, poi con uno sguardo sospettoso.",
	},
	["cls.hunter.muse.w32.tool.050"] = {
		"si toglie la cera secca da sotto un'unghia con la cura di un orafo.",
		"arrotola una briciola di cera tra le dita finché non è una pallina perfetta, e poi non sembra sapere che farsene.",
	},
	["cls.hunter.muse.w32.tool.051"] = {
		"accarezza col pollice una pietra per affilare, seguendo l'incavo che si è formato al centro.",
		"sputa su una pietra per affilare, sembra ricordarsi che esiste la buona educazione e la asciuga con un panno.",
	},
	["cls.hunter.muse.w32.tool.052"] = {
		"si accorge di un nodo fatto male sul proprio zaino e fa, per un istante, la faccia del fornaio sorpreso a comprare il pane.",
		"trova un nodo dello zaino che sta cedendo e lo rifà in tutta fretta, con un occhio ai testimoni.",
	},
	["cls.hunter.muse.w32.tool.053"] = {
		"posa un coltello di traverso su un dito, trova il punto in cui sta in equilibrio e lo lascia dondolare.",
		"si fa girare un coltello sulle nocche, lo riprende per il manico e si concede un piccolo sospiro.",
	},
	["cls.hunter.muse.w32.tool.054"] = {
		"si libera il polsino da un amo, lentissimamente, senza respirare.",
		"rovescia una manica per capire che cosa punge, e ne tira fuori un amo e un'espressione pensierosa.",
	},
	["cls.hunter.muse.w32.tool.055"] = {
		"Un coltello per mangiare e uno per tutto il resto. Prima o poi segnerò qual è quale.",
		"Se il pane sa di pece, qualcuno ha usato il coltello sbagliato. I sospetti cadono su una persona sola: io.",
	},
	["cls.hunter.muse.w32.tool.056"] = {
		"disfa un pezzo di cordino intrecciato, capo per capo, e ne allinea i fili.",
		"attorciglia tre fili in uno solo strofinandoli sulla coscia, dà uno strappo e sembra approvare il risultato.",
	},
	["cls.hunter.buff.w36.aspect.001"] = {
		"La scimmia mangia la metà matura e il resto lo tira a qualcuno. Ne capisco il fascino.",
		"Mangiare il frutto, lanciare la buccia.",
	},
	["cls.hunter.buff.w36.aspect.002"] = {
		"allunga una mano verso un ramo che nessuno ha messo lì, e finisce per grattarsi la nuca.",
		"lascia penzolare un braccio, molle come una manica stesa ad asciugare.",
	},
	["cls.hunter.buff.w36.aspect.003"] = {
		"Lo so, che figura ci faccio. Con un'ascia nel fianco ne farei una peggiore.",
		"Ridete pure. Le risate non lasciano lividi.",
	},
	["cls.hunter.buff.w36.aspect.004"] = {
		"Le scimmie rubano cappelli, cucchiai e pranzi. A me danno soltanto la fuga.",
		"Niente furti, solo la fuga.",
		"Mani da ladro, e nemmeno una tasca.",
	},
	["cls.hunter.buff.w36.aspect.005"] = {
		"Ma la scimmia si spaventa, o alza soltanto la voce?",
		"Cosa fa paura a una scimmia? Un'altra, ma zitta.",
	},
	["cls.hunter.buff.w36.aspect.006"] = {
		"Se comincio a tirare oggetti, è tecnica.",
		"Non passatemi niente che si possa lanciare.",
	},
	["cls.hunter.buff.w36.aspect.007"] = {
		"Le scimmie litigano per un fico con tutta la faccia, e poi si spulciano a vicenda.",
		"Tanto strepito, e dopo cinque minuti dormono in un mucchio.",
		"Mezza lite, sempre, è teatro.",
	},
	["cls.hunter.buff.w36.aspect.008"] = {
		"Le scimmie insultano i leopardi. Prima però si arrampicano, e questo lo dimenticano tutti.",
		"Prima si sale, poi si insulta. In quest'ordine.",
		"La maleducazione vuole sotto un bel ramo alto, se no resta un discorso breve.",
	},
	["cls.hunter.buff.w36.aspect.009"] = {
		"Il falco guarda quel che ha vicino come una duchessa guarda la minestra sulla manica.",
		"Tanto disprezzo in così pochi etti di uccello.",
	},
	["cls.hunter.buff.w36.aspect.010"] = {
		"Per lo più il falco sta seduto. Sugli stendardi non lo mettono mai.",
		"Ore e ore su un palo, a non far niente con una cura immensa.",
		"Lo dipingono in picchiata. Andrebbe dipinto su un palo, sotto la pioggerella, che pensa ai topi.",
	},
	["cls.hunter.buff.w36.aspect.011"] = {
		"C'è un istante in cui l'uccello ha già deciso, e solo l'aria non l'ha ancora saputo.",
		"Prima è immobile. Poi è altrove.",
	},
	["cls.hunter.buff.w36.aspect.012"] = {
		"Il falco sbaglia molto più spesso di quanto prenda. Solo che non ne parla.",
		"Sbagliare, posarsi, fare la faccia annoiata. Scuola del falco.",
		"Guarda che sbaglia anche lui. L'arte sta tutta nel lisciarsi le penne dopo.",
	},
	["cls.hunter.buff.w36.aspect.013"] = {
		"La creatura più superba dell'aria, e bastano due passeri inviperiti a farla sloggiare.",
		"Le rondini strapazzano i falchi. Mi consola.",
	},
	["cls.hunter.buff.w36.aspect.014"] = {
		"Che ne penserà il falco, delle mani? Zampe senza un mestiere, probabilmente.",
		"Chissà che direbbe di come sto immobile. Sei su dieci?",
		"A un falco potrei servire a qualcosa? Da palo, forse.",
	},
	["cls.hunter.buff.w36.aspect.015"] = {
		"stende una mano davanti a sé, la guarda male e poi guarda oltre.",
		"ritrova a fatica la propria manica, dopo averla cercata con gli occhi molto più in là.",
	},
	["cls.hunter.buff.w36.aspect.016"] = {
		"Il ghepardo scatta, poi si butta su un fianco ad ansimare. A me tocca solo la prima metà.",
		"Niente corre di più. Niente si stanca prima.",
		"Finisce prima che si sbucci una cipolla.",
	},
	["cls.hunter.buff.w36.aspect.017"] = {
		"si guarda le ginocchia, a cui pare sia venuta un'idea.",
		"saltella sui talloni.",
		"non trova una posizione che ai piedi vada bene.",
	},
	["cls.hunter.buff.w36.aspect.018"] = {
		"Perfino le mosche rinunciano.",
		"Una mosca segue un bue stanco per miglia. Dietro a me, no.",
		"Tanti saluti alle zanzare. Si trovino qualcuno più lento.",
	},
	["cls.hunter.buff.w36.aspect.019"] = {
		"Non sa ruggire, lo sapevi? La cosa più veloce su quattro zampe, e pigola come un pulcino.",
		"Il ghepardo pigola. Non mi crede mai nessuno.",
		"Un gatto così, e la voce di un passero raffreddato.",
	},
	["cls.hunter.buff.w36.aspect.020"] = {
		"A guardarlo bene è tutto costole e apprensione. Per essere svelto ha rinunciato al resto.",
		"La velocità è quel che resta a chi posa ogni difesa.",
		"Una bestia magra, a una botta dal disastro. Adesso anch'io.",
	},
	["cls.hunter.buff.w36.aspect.021"] = {
		"si piega in avanti su un ginocchio, come chi in gara aspetta che cada il fazzoletto.",
		"porta indietro un piede.",
	},
	["cls.hunter.buff.w36.aspect.022"] = {
		"prende il fiato di chi sta per tuffarsi, e per ora non si tuffa in niente.",
		"scalpita come un puledro davanti al cancello.",
	},
	["cls.hunter.buff.w36.aspect.023"] = {
		"guarda il suolo alle proprie spalle, che ha ben poco da raccontare.",
		"solleva uno stivale, esamina il punto dov'era e ce lo rimette.",
		"strofina il tacco sul nulla.",
	},
	["cls.hunter.buff.w36.aspect.024"] = {
		"Scimmia, falco: quelli un nome ce l'hanno. Ma questa, che bestia è? Nessuno lo dice mai.",
		"Sì, ma quale bestia?",
		"Chiedi che animale sia e tutti cambiano discorso. Io non chiedo più.",
	},
	["cls.hunter.buff.w36.aspect.025"] = {
		"Ogni villaggio ha una cosa che nessuno ha visto bene, grossa come un fienile. Per me è solo prudente.",
		"Grossa come un fienile, giurano. Vista? Vista no.",
		"Cosa farà tutto il giorno, quella cosa mai vista dietro l'ovile? Riordina, immagino.",
	},
	["cls.hunter.buff.w36.aspect.026"] = {
		"Segugi, esattori, gente con domande: buona giornata a tutti.",
		"All'esattore dite che sono una diceria.",
	},
	["cls.hunter.buff.w36.aspect.027"] = {
		"posa ogni piede prima di taglio, piano, e poi tutto il resto.",
		"sta come un sasso che è lì da sempre.",
		"si fa qualunque.",
	},
	["cls.hunter.buff.w36.aspect.028"] = {
		"La volpe torna sui suoi passi per seminarti. Io mi risparmio la fatica.",
		"Niente ruscelli da guadare. Da pigri, ma all'asciutto.",
	},
	["cls.hunter.buff.w36.aspect.029"] = {
		"Dicono i pastori che il passo di tutti lo fa lo zoppo. Adesso lo zoppo è svelto.",
		"Decide il più lento. Si aiuti quello.",
		"Un branco corre quanto il suo piede più malconcio. Per fortuna, quel piede oggi ha un aiuto.",
	},
	["cls.hunter.buff.w36.aspect.030"] = {
		"si fa un po' da parte e lascia spazio a chi lo volesse.",
		"batte il tempo sulla coscia con due dita, breve e regolare.",
		"segna il ritmo con un tacco.",
	},
	["cls.hunter.buff.w36.aspect.031"] = {
		"Nella neve alta i lupi camminano uno nelle orme dell'altro. Ne passano sei, e sembra uno.",
		"Tante zampe, una sola fila di orme.",
		"Il secondo lupo fatica meno del primo. Il branco, in gran parte, serve a questo.",
	},
	["cls.hunter.buff.w36.aspect.032"] = {
		"Correre per conto proprio, ma in compagnia. Come piace a me.",
		"Corri pure qui di fianco. Basta non parlare.",
	},
	["cls.hunter.buff.w36.aspect.033"] = {
		"Lo fanno anche le oche, solo che si lamentano di più.",
		"Come le oche, ma senza starnazzare.",
		"Al primo che starnazza, me ne vado.",
	},
	["cls.hunter.buff.w36.aspect.034"] = {
		"Un branco non si ferma sulla porta a discutere chi passa prima.",
		"C'è sempre chi si ferma ad allacciarsi lo stivale. Se il branco sono io, so anche chi è.",
		"Nessun animale ha mai detto: andate pure, vi raggiungo.",
	},
	["cls.hunter.buff.w36.aspect.035"] = {
		"guarda a sinistra, poi a destra, come se si stesse formando una fila.",
		"cerca con gli occhi i ritardatari.",
	},
	["cls.hunter.buff.w36.aspect.036"] = {
		"La natura è la parente che litiga a tavola. Non si vince: ci si siede più in là.",
		"Cara vecchia natura. Con lei piange sempre qualcuno.",
		"Ti vuole bene, ti punge, e poi chiede perché non ti fai mai vedere.",
	},
	["cls.hunter.buff.w36.aspect.037"] = {
		"Strappate, bruciate, calpestate, e rispuntano alla prima pioggia. Le erbacce avrebbero da insegnarmi.",
		"Chiedere al dente di leone come si fa.",
		"Il cardo non lo annaffia nessuno. Non occorre.",
	},
	["cls.hunter.buff.w36.aspect.038"] = {
		"Tutti gli argomenti di un fungo stanno in uno sbuffo di polvere. Per una volta ho la risposta pronta.",
		"I funghi sono educati, finché non li pesti.",
	},
	["cls.hunter.buff.w36.aspect.039"] = {
		"Scorpioni, api, chiunque porti rancore in fondo alla schiena: non così vicino, grazie.",
		"Pungete chi ha paura di voi.",
	},
	["cls.hunter.buff.w36.aspect.040"] = {
		"arriccia il naso, come per avvertire l'aria di comportarsi bene.",
		"rivolge a un nuvolone invisibile uno sguardo lungo e per nulla colpito.",
	},
	["cls.hunter.buff.w36.aspect.041"] = {
		"Altrove c'è un animale. Qui c'è la casa al completo: spine, funghi e tuoni.",
		"Dentro non c'è una bestia sola. Radici, più che altro.",
	},
	["cls.hunter.buff.w36.aspect.042"] = {
		"si accuccia, sbatte gli occhi e pare a suo agio come un rospo nel brutto tempo.",
		"si accovaccia come un rospo, e si annoia altrettanto.",
	},
	["cls.hunter.buff.w36.borrow.001"] = {
		"Occhio ai miei gomiti: hanno smesso di chiedere il permesso.",
		"Gomiti! Scusate. Gomiti.",
		"Lasciatemi un braccio di spazio tutt'intorno, a meno che le costole non vi prudano.",
	},
	["cls.hunter.buff.w36.borrow.002"] = {
		"Ogni colpo deve pur cadere in un posto. Quel posto glielo cedo volentieri.",
		"Il posto se lo tenga pure il colpo.",
		"In fondo è un'abitudine sola: andarsene da un posto un attimo prima che lo colpiscano.",
	},
	["cls.hunter.buff.w36.borrow.003"] = {
		"si gratta le costole con estrema serietà.",
		"molleggia sulle ginocchia, pende a sinistra, poi a destra, poi da tutte e due le parti, e quasi ci riesce.",
		"salta di lato. Non c'era niente, e adesso ce n'è ancora meno.",
	},
	["cls.hunter.buff.w36.borrow.004"] = {
		"Da vicino, di solito, sono un mobile. Oggi sono un mobile che si sposta.",
		"A distanza di braccio ero uno sgabello. Ero.",
	},
	["cls.hunter.buff.w36.borrow.005"] = {
		"Il buon ferro ferma un colpo. Essere altrove pesa meno e non va oliato.",
		"L'armatura più economica: un passo a sinistra.",
	},
	["cls.hunter.buff.w36.borrow.006"] = {
		"mostra tutti i denti al nulla, poi li mette via.",
		"fa una smorfia che basterebbe a farsi cacciare da qualunque cena perbene.",
	},
	["cls.hunter.buff.w36.borrow.007"] = {
		"Chiedetemi cosa c'è laggiù in fondo. Non chiedetemi dove ho messo il coltello.",
		"Il coltello? Su quella collina no di certo.",
		"Le cose lontane, volentieri. Per quelle vicine, rivolgersi al banco accanto.",
	},
	["cls.hunter.buff.w36.borrow.008"] = {
		"La lontananza scrive in piccolo: un cancello aperto, un muro sbrecciato, un sasso troppo chiaro.",
		"Guardare gli orli: lì qualcosa si muove.",
		"Anche l'orizzonte ha le sue note a margine.",
	},
	["cls.hunter.buff.w36.borrow.009"] = {
		"tiene la testa perfettamente ferma mentre il resto del corpo le si sistema sotto.",
		"gira tutta la testa dove sarebbe bastata un'occhiata.",
	},
	["cls.hunter.buff.w36.borrow.010"] = {
		"State fuori dalla media distanza, per cortesia. La sto usando.",
		"Sotto i dieci passi, ormai, mi annoio.",
	},
	["cls.hunter.buff.w36.borrow.011"] = {
		"sbatte le palpebre, piano, e continua a guardare.",
		"fissa qualcosa di lontanissimo, o forse nulla, con la stessa attenzione.",
		"smette di sbattere le palpebre per un tempo che mette a disagio.",
	},
	["cls.hunter.buff.w36.borrow.012"] = {
		"Il gusto delle distanze, sì. Il volo se lo tiene stretto.",
		"Ali non comprese. Ho controllato.",
		"Darei tutta la mira lunga per una bella planata fino a cena. Nessuno me la propone.",
	},
	["cls.hunter.buff.w36.borrow.013"] = {
		"Do il meglio di me da molto lontano. Me lo dicono in parecchi.",
		"Più indietro. No, di più. Così, perfetto.",
	},
	["cls.hunter.buff.w36.borrow.014"] = {
		"Nessuno mi urti. Vado giù come una scopa.",
		"Uno schiaffo e cammino come un vitello appena nato.",
	},
	["cls.hunter.buff.w36.borrow.015"] = {
		"Il guaio di arrivare presto è che poi tocca stare lì a parlare con la gente.",
		"In anticipo, al solito. E adesso?",
		"Arriverò, dovunque sia, prima di aver pensato cosa dire.",
	},
	["cls.hunter.buff.w36.borrow.016"] = {
		"Dal ginocchio in giù c'è più gamba di quanta ne avessi portata.",
		"Di chi sono queste gambe, e dove vanno?",
	},
	["cls.hunter.buff.w36.borrow.017"] = {
		"Se non riesco a fermarmi, saluto con la mano.",
		"Porte aperte, per favore, ovunque stia andando!",
	},
	["cls.hunter.buff.w36.borrow.018"] = {
		"Di corsa non si vedono i funghi. Un po' mi dispiace sempre.",
		"Piedi svelti, e mezzo mondo non letto.",
	},
	["cls.hunter.buff.w36.borrow.019"] = {
		"lega tutto quello che penzola, poi fa un salto per sentire cosa manca.",
		"stringe le cinghie di un buco più del solito.",
	},
	["cls.hunter.buff.w36.borrow.020"] = {
		"Scusate, stivali. Voi eravate qui per camminare.",
		"La cena non me lo perdonerà.",
		"Se ho scordato qualcosa, quando mi verrà in mente sarà già rimasto miglia indietro.",
	},
	["cls.hunter.buff.w36.borrow.021"] = {
		"Svelti, finché niente mi colpisce!",
		"Correre è facile. Il mestiere è restare in piedi.",
		"Al primo guaio lo tolgo. Con le stelline intorno alla testa corro male.",
	},
	["cls.hunter.buff.w36.borrow.022"] = {
		"Per un po' non sono nessuno in particolare. È più riposante di quanto sembri.",
		"Né nome, né commissioni, né fretta.",
	},
	["cls.hunter.buff.w36.borrow.023"] = {
		"Se qualcuno mi sta cercando, chiedo scusa: il lavoro gli è appena diventato noioso.",
		"E allora trovatemi. Portatevi il pranzo.",
		"Chi mi stava dietro, adesso non sta dietro a nessuno.",
	},
	["cls.hunter.buff.w36.borrow.024"] = {
		"Un bravo segugio di mestiere ci perderebbe un pomeriggio. Gli dovrei da bere.",
		"Scusa, collega, chiunque tu sia.",
		"Conosco quell'imprecazione, quella che si borbotta al terreno vuoto. Magari ora tocca a me.",
	},
	["cls.hunter.buff.w36.borrow.025"] = {
		"Né un'impronta né una briciola. Che ospite sarei.",
		"Io, qui? Da provare.",
	},
	["cls.hunter.buff.w36.borrow.026"] = {
		"Sapone e cipolle tradiscono più gente delle impronte. Per un po', non tradiscono me.",
		"Nemmeno il bucato parlerà.",
		"Steli rotti, erba piegata, cenere tiepida, chiacchiere: l'elenco lo so. Non lascio niente di tutto ciò.",
	},
	["cls.hunter.buff.w36.borrow.027"] = {
		"stringe i gomiti ai fianchi e diventa, chissà come, più difficile da descrivere.",
		"ha la faccia di chi ci si dimentica di nominare.",
	},
	["cls.hunter.buff.w36.borrow.028"] = {
		"Il rovescio: se mi perdo, non posso nemmeno tornare sui miei passi.",
		"Perdermi, adesso, sarebbe un lavoro fatto bene.",
		"Essere introvabile mi va a genio. Fino all'ora di cena, più o meno.",
	},
	["cls.hunter.buff.w36.borrow.029"] = {
		"Chi mi sta vicino allunghi il passo. Si può.",
		"Stammi vicino, se ci sei. Da lontano non funziona.",
		"Restate a portata di voce, e i piedi ringrazieranno.",
	},
	["cls.hunter.buff.w36.borrow.030"] = {
		"Un'andatura per un branco intero. Se ci sono solo io, sarò un branco molto disciplinato.",
		"Anche uno solo fa branco. Ho contato.",
		"Prendo la testa, la coda e tutti e due i fianchi. A qualcuno tocca.",
	},
	["cls.hunter.buff.w36.borrow.031"] = {
		"Nessuno si faccia colpire. È un ordine, soprattutto per me.",
		"Un calcio solo e inciampa tutta la fila.",
	},
	["cls.hunter.buff.w36.borrow.032"] = {
		"È l'unico modo che conosco per mettere fretta alla gente senza alzare la voce.",
		"Mettere fretta con garbo, dai piedi in giù.",
	},
	["cls.hunter.buff.w36.borrow.033"] = {
		"accorcia il passo, poi lo allunga, in cerca di uno che vada bene a chiunque.",
		"ascolta se arrivano altri passi, e intanto gli tiene il posto.",
	},
	["cls.hunter.buff.w36.borrow.034"] = {
		"C'è qualcuno? Adesso corri di più. Non c'è di che.",
		"Gambe gratis, per chi è nei paraggi!",
		"Conoscermi non serve. Basta starmi vicino.",
	},
	["cls.hunter.buff.w36.borrow.035"] = {
		"Fulmine, sii ragionevole. Scegli qualcosa di più alto.",
		"Se proprio deve cadere, che cada chiedendo scusa.",
	},
	["cls.hunter.buff.w36.borrow.036"] = {
		"si strofina piano gli avambracci, come a spalmarci un unguento che non c'è.",
		"si bussa sul braccio, come sul legno.",
		"si liscia le maniche in vista di un temporale che nessuno ha annunciato.",
	},
	["cls.hunter.buff.w36.borrow.037"] = {
		"Palude, i tuoi vapori tieniteli.",
		"Aria cattiva, mettiti laggiù. Più in là.",
		"Con le paludi non ce l'ho. Vorrei solo che non mi entrassero dentro.",
	},
	["cls.hunter.buff.w36.borrow.038"] = {
		"Con le ortiche aiuta. Non è un buon motivo per sedercisi.",
		"Aiuta, badiamo bene. Non vieta.",
		"Una parte del male la scansa. Il resto arriva lo stesso, quindi con le vespe resto gentile.",
	},
	["cls.hunter.buff.w36.borrow.039"] = {
		"Mi sento la pelle di corteccia. Che nessuno ci incida niente.",
		"Se metto i germogli, annaffiatemi.",
	},
	["cls.hunter.buff.w36.borrow.040"] = {
		"pianta i talloni e sta come una quercia già colpita dal fulmine, che le ghiande le fa lo stesso.",
		"si abbassa appena sulle gambe, come se i piedi avessero trovato dove aggrapparsi.",
		"mette radici.",
	},
	["cls.hunter.buff.w36.poise.001"] = {
		"Se qualcosa mi copiasse così da vicino, vorrei scambiarci due parole.",
		"E a me piacerebbe, uno sconosciuto in giro a fare me?",
		"Lo sapranno? Spero di no.",
	},
	["cls.hunter.buff.w36.poise.002"] = {
		"Le mie scuse all'originale.",
		"Se l'originale mi vede: le intenzioni sono buone.",
		"Vuol essere un complimento. Riuscito male.",
	},
	["cls.hunter.buff.w36.poise.003"] = {
		"Una bestia lo fa molto meglio di me, e nessuno gliel'ha mai detto.",
		"La bestia vera lo fa pensando a mangiare.",
		"La bestia vera non sa nemmeno d'essere brava.",
	},
	["cls.hunter.buff.w36.poise.004"] = {
		"china il capo verso una creatura che non c'è.",
		"muove le labbra in una scusa, e non è per qualcuno che cammina su due gambe.",
		"chiede scusa a qualche assente.",
	},
	["cls.hunter.buff.w36.poise.005"] = {
		"Una cornacchia ci camperebbe una settimana, su una scena così.",
		"Meglio non chiedere un parere a un corvo.",
		"La gente farà ridere le bestie? Qualcuna di sicuro.",
	},
	["cls.hunter.buff.w36.poise.006"] = {
		"Visto da fuori sembrerà un crampo.",
		"Uno si ferma, ha un fremito e fa la faccia contenta. Cambierei strada anch'io.",
		"Strano da fare. Da vedere, immagino, di più.",
	},
	["cls.hunter.buff.w36.poise.007"] = {
		"fa una cosa, col collo e le spalle, che in qualsiasi osteria svuoterebbe una panca.",
		"ha un fremito dappertutto, di quelli per cui i genitori richiamano i figli in casa.",
		"fa un movimento che darebbe pensiero a un cavallo.",
	},
	["cls.hunter.buff.w36.poise.008"] = {
		"Guardate pure. Basta che non mi lanciate da mangiare.",
		"Sì, deve proprio sembrare così.",
		"Quando va bene, l'effetto è questo.",
	},
	["cls.hunter.buff.w36.poise.009"] = {
		"è {g:cambiato|cambiata} di pochissimo, e qualunque gallina se ne accorgerebbe.",
		"sembra quasi {g:lo stesso|la stessa}, ma un cavallo vorrebbe rifletterci.",
	},
	["cls.hunter.buff.w36.poise.010"] = {
		"Che nessuno guardi. Solo per questo pezzetto.",
		"Preferirei cantare in un'osteria piena che farlo davanti alla gente.",
		"Mondo, girati un momento.",
	},
	["cls.hunter.buff.w36.poise.011"] = {
		"fa un passo, scopre che era del tipo sbagliato e lo rifà.",
		"cammina come se le gambe fossero un'idea recente.",
		"prova un gomito, poi l'altro, con una certa diffidenza.",
	},
	["cls.hunter.buff.w36.poise.012"] = {
		"Un momento. Sono {g:tutto|tutta} spigoli.",
		"Non parlatemi finché le ginocchia non si mettono d'accordo.",
		"Un attimo. Quasi. Manca una spalla.",
	},
	["cls.hunter.buff.w36.poise.013"] = {
		"Nei primi respiri sono una bestia disegnata da un bambino.",
		"All'inizio è come alzarsi nella soffitta di un altro: occhio alle travi.",
	},
	["cls.hunter.buff.w36.poise.014"] = {
		"Questa parte non va fatta in fretta. È qui che si va a sbattere contro le porte.",
		"Piano. Gli stipiti adorano chi ha fretta.",
		"Prima la porta. La dignità dopo.",
	},
	["cls.hunter.buff.w36.poise.015"] = {
		"posa un piede, poi l'altro, come se si fossero appena presentati.",
		"sta coi piedi in dentro, si corregge, e si corregge troppo.",
	},
	["cls.hunter.buff.w36.poise.016"] = {
		"Uno scrivano si mette il cappello e diventa importante. Io salto il cappello.",
		"Metti un elmo in testa a un timido e guarda come gli cresce il collo. È la stessa cosa.",
		"C'è chi ci riesce con un cappello.",
	},
	["cls.hunter.buff.w36.poise.017"] = {
		"C'è chi tiene da parte la giacca buona. Io tengo questo.",
		"Eccomi in ghingheri. I bottoni non si vedono, tutto qui.",
		"Questa è la mia giacca della festa.",
	},
	["cls.hunter.buff.w36.poise.018"] = {
		"si raddrizza come un portiere appena abbottonato nella livrea.",
		"indossa un portamento tutto nuovo, e nemmeno una cucitura da mostrare.",
	},
	["cls.hunter.buff.w36.poise.019"] = {
		"La gente cambia forma davanti al padrone di casa. Io vado solo un po' più in là.",
		"Tutti hanno una faccia per il mercato. Certe mie sono senza mento.",
	},
	["cls.hunter.buff.w36.poise.020"] = {
		"si aggiusta un colletto che nessuno vede.",
		"entra nella parte come un attore dietro il sipario, muovendo le labbra.",
		"si ricompone come un banditore che sta per fare molto rumore.",
	},
	["cls.hunter.buff.w36.poise.021"] = {
		"Da {g:solo|sola}, lo faccio con tutte le smorfie. In compagnia, do la colpa allo stomaco.",
		"Quando non c'è nessuno faccio anche il verso.",
	},
	["cls.hunter.buff.w36.poise.022"] = {
		"Qualcuno ha visto? No? Che spreco, questo mi è venuto bene.",
		"Col pubblico lo faccio più in fretta, e peggio.",
	},
	["cls.hunter.buff.w36.poise.023"] = {
		"guarda a sinistra, guarda a destra, e solo allora fa la smorfia che ci vuole.",
		"lo fa in fretta e di sbieco, come chi si gratta durante un discorso.",
		"si gira un po' di lato, come chi conta i soldi.",
	},
	["cls.hunter.buff.w36.poise.024"] = {
		"ci si curva sopra, come si fa con l'ultima minestra nella scodella.",
		"si fa un angolino con la propria spalla, e si cambia là dietro.",
	},
	["cls.hunter.buff.w36.poise.025"] = {
		"oscilla in avanti, oscilla all'indietro e sceglie un punto nel mezzo.",
		"trova al proprio peso un centro nuovo, un palmo più giù dell'altro.",
		"si sporge più di quanto convenga, e non cade.",
	},
	["cls.hunter.buff.w36.poise.026"] = {
		"Mi si è spostato il centro. Stava dietro la fibbia, ci giurerei.",
		"Dov'è finito il mio peso? Ah. Laggiù.",
	},
	["cls.hunter.buff.w36.poise.027"] = {
		"Se casco, fa parte della cosa.",
		"Chi l'ha messo storto, il pavimento?",
	},
	["cls.hunter.buff.w36.poise.028"] = {
		"Due piedi: un numero temerario, a pensarci.",
		"Per chi ha quattro zampe, già stare {g:ritto|ritta} così dev'essere roba da saltimbanchi.",
		"La gente tiene il pezzo più pesante in cima. Ma chi l'ha deciso?",
	},
	["cls.hunter.buff.w36.poise.029"] = {
		"sembra avere la schiena più lunga di prima, e idee più severe sulle sedie.",
		"si raddrizza dal basso in alto, un osso dopo l'altro, come una catena che viene sollevata.",
		"fa sparire il collo per un po'.",
	},
	["cls.hunter.buff.w36.poise.030"] = {
		"La spina dorsale fa come se le avanzasse un pezzo, in fondo.",
		"Alla mia schiena va bene così. Le sedie non le sono mai piaciute.",
		"Prima c'erano le schiene. Le sedie, molto dopo.",
	},
	["cls.hunter.buff.w36.poise.031"] = {
		"Su con la schiena, dice la gente. Su fin dove?",
		"Ah. Ecco un osso che avevo scordato.",
	},
	["cls.hunter.buff.w36.poise.032"] = {
		"porta la testa in piano, come se ci fosse sopra una scodella colma.",
		"lascia pendere le braccia più pesanti, e le mani si scordano i loro affari.",
	},
	["cls.hunter.buff.w36.poise.033"] = {
		"Nessuno sta gobbo come la gente. Le bestie o si sdraiano o no.",
		"La gobba è arrivata insieme alle panche.",
	},
	["cls.hunter.buff.w36.poise.034"] = {
		"I bambini lo fanno sotto la tavola, e con più onestà: loro mordono.",
		"A qualsiasi bambino bastano un sacco vecchio e un ruggito.",
	},
	["cls.hunter.buff.w36.poise.035"] = {
		"Sì, ci giocano i bambini. Poi li chiamano a lavarsi.",
		"Non ho più l'età? Fatemi vedere dove sta scritto.",
		"Grr. No? Va bene, niente versi.",
	},
	["cls.hunter.buff.w36.poise.036"] = {
		"piega le dita ad artiglio come un bambino che fa l'orso, poi le raddrizza.",
		"per un battito di ciglia ha la ferocia di chi non arriva ancora al tavolo.",
	},
	["cls.hunter.buff.w36.poise.037"] = {
		"Come sto? No, non rispondete.",
		"Lo faccio piuttosto bene, modestia a parte. Molto a parte.",
	},
	["cls.hunter.buff.w36.poise.038"] = {
		"Mi dona. Nessuno mi porge uno specchio, quindi chi può smentirmi?",
		"È da vanitosi sperare che si noti?",
		"Pagherei per vedermi di schiena, adesso.",
	},
	["cls.hunter.buff.w36.poise.039"] = {
		"si volta un poco, offrendo il profilo migliore a chi fosse interessato.",
		"mantiene la posa anche quando non ce n'è più alcun bisogno.",
		"si esamina in cerca di migliorie.",
	},
	["cls.hunter.buff.w36.poise.040"] = {
		"C'è chi si sforza e grugnisce. Io ho stile. Un po' di stile.",
		"Nessuno dà premi a chi lo fa con grazia. Un vero torto. Arriverei {g:terzo|terza}.",
	},
	["cls.hunter.buff.w36.shift.001"] = {
		"Un aspetto si leva come una camicia bagnata: un braccio fuori, l'altro che discute.",
		"Quando se ne vanno, non se ne vanno mai tutti interi.",
		"Le maniche. Sono sempre le maniche.",
	},
	["cls.hunter.buff.w36.shift.002"] = {
		"si scuote dal collo ai calcagni, come chi esce a fatica da un sacco.",
		"si divincola, come per convincere un paio di maniche a mollare la presa.",
		"si scrolla di dosso qualcosa che sente solo {g:lui|lei}.",
	},
	["cls.hunter.buff.w36.shift.003"] = {
		"Su uno, giù l'altro. Due insieme litigherebbero.",
		"Ne porto uno solo. Mica sono un attaccapanni.",
		"No, a strati non si portano.",
	},
	["cls.hunter.buff.w36.shift.004"] = {
		"Dove finiscono, quando me li tolgo? Ce ne sarà un mucchio, in qualche posto.",
		"E una volta tolto, dove va?",
		"M'immagino un armadio pieno di forme smesse. Piegate male.",
	},
	["cls.hunter.buff.w36.shift.005"] = {
		"Ne avevo già uno addosso? Fa lo stesso. Adesso ho questo.",
		"Ne portavo uno? Tardi per chiederselo.",
		"Questo l'ho messo o l'ho tolto?",
	},
	["cls.hunter.buff.w36.shift.006"] = {
		"Controlliamo che quello che ho preso sia quello che volevo.",
		"È quello che volevo. Ne ho quasi la certezza.",
		"Questo qual è? Un attimo, e si presenta da solo.",
	},
	["cls.hunter.buff.w36.shift.007"] = {
		"si studia le mani, dorso e palmo, come due ospiti di cui ha scordato il nome.",
		"si tasta dalle spalle alle ginocchia, in cerca di una risposta.",
	},
	["cls.hunter.buff.w36.shift.008"] = {
		"Non chiedetemi quale. Lo sto scoprendo.",
		"Quale sia, domandatemelo fra un minuto. Per allora me l'avrà detto.",
		"Quale? Bella domanda.",
	},
	["cls.hunter.buff.w36.shift.009"] = {
		"borbotta due volte la stessa parola, la seconda con più educazione.",
		"dice qualcosa di breve alla propria clavicola e aspetta che faccia effetto.",
		"scambia due parole sottovoce con le costole.",
	},
	["cls.hunter.buff.w36.shift.010"] = {
		"Una parola apposta non c'è, perciò dico oplà. Con oplà non si sbaglia.",
		"Oplà non serve a niente. Senza, però, non lo faccio.",
		"Mi è scappato a voce alta, vero? Temo di sì.",
	},
	["cls.hunter.buff.w36.shift.011"] = {
		"Entra pure. Occhio alle costole.",
		"A cuccia, là dentro. Lo spazio basta.",
		"Oplà. Così. E adesso resta.",
	},
	["cls.hunter.buff.w36.shift.012"] = {
		"schiocca la lingua, come si fa col mulo che non vuol passare il cancello.",
		"mugola piano a bocca chiusa, finché qualcosa nella postura cede.",
		"sussurra qualcosa senza nemmeno una vocale.",
	},
	["cls.hunter.buff.w36.shift.013"] = {
		"Dopo, mi sorprendo a girare intorno alla sedia prima di sedermi.",
		"Me lo tolgo, e mi sveglio lo stesso {g:acciambellato|acciambellata}.",
	},
	["cls.hunter.buff.w36.shift.014"] = {
		"Se più tardi ti fisso il piatto, dimmi qualcosa.",
		"Fermatemi, se comincio a sotterrare il pane.",
		"No, non stavo per leccarlo.",
	},
	["cls.hunter.buff.w36.shift.015"] = {
		"sbadiglia molto più del necessario, e richiude in fretta.",
		"scopre i denti senza motivo, se ne accorge e li rimette via.",
	},
	["cls.hunter.buff.w36.shift.016"] = {
		"La postura se ne va subito. La voglia di stare sotto i tavoli ci mette di più.",
		"Sparisce, e per un'ora continuo ad avercela con le scope.",
		"Quello che resta non è mai la parte utile.",
	},
	["cls.hunter.buff.w36.shift.017"] = {
		"fa un giro completo su se {g:stesso|stessa} prima di mettersi {g:quieto|quieta}.",
		"guarda il pavimento come se fosse buono per acciambellarsi.",
	},
	["cls.hunter.buff.w36.shift.018"] = {
		"Permesso? Silenzio. Di solito vuol dire sì.",
		"Con licenza di chi di dovere, chiunque sia.",
		"Disturbo? Non disturbo.",
	},
	["cls.hunter.buff.w36.shift.019"] = {
		"Io chiedo sempre. A chi, non l'ho mai capito.",
		"Prima si chiede, anche se al banco non c'è nessuno. È buona creanza.",
		"Ma per queste cose a chi ci si rivolge?",
	},
	["cls.hunter.buff.w36.shift.020"] = {
		"si ferma come davanti alla porta di uno sconosciuto, poi entra senza muoversi.",
		"bussa piano sul proprio petto e aspetta.",
		"chiede permesso a nessuno, con molto garbo.",
	},
	["cls.hunter.buff.w36.shift.021"] = {
		"Lo restituisco come l'ho trovato. Al massimo un po' sgualcito.",
		"Lo renderò pulito. Anzi, più pulito di prima.",
	},
	["cls.hunter.buff.w36.shift.022"] = {
		"Prude in mezzo alle scapole, proprio dove finisco io.",
		"Comincia sempre dove le mani non arrivano.",
	},
	["cls.hunter.buff.w36.shift.023"] = {
		"si dimena come chi ha addosso la lana nuova in un giorno di festa.",
		"fa fremere un pezzetto di pelle che alla gente di solito non obbedisce.",
		"si gratta un braccio, poi l'altro, poi rinuncia alla discrezione.",
	},
	["cls.hunter.buff.w36.shift.024"] = {
		"Non sono pulci. Le riconoscerei.",
		"Non grattarti. Non grattarti. E va bene, mi arrendo.",
		"Prude finché non calza.",
	},
	["cls.hunter.buff.w36.shift.025"] = {
		"sta lì come un panno steso finché il pizzicore non passa.",
		"tiene le braccia staccate dal corpo, mentre la pelle prende una decisione.",
	},
	["cls.hunter.buff.w36.shift.026"] = {
		"Metà di me vuole starsene in pace. L'altra metà vuole starsene in pace e fissare.",
		"Due di me, e un solo paio di ginocchia.",
	},
	["cls.hunter.buff.w36.shift.027"] = {
		"Un tavolo per una persona e mezza, grazie.",
		"Di me ce n'è un po' più di quanto si vede. Fate spazio.",
	},
	["cls.hunter.buff.w36.shift.028"] = {
		"Chi dei due lo sta pensando?",
		"Il corpo lo presto per un po', i pensieri restano a me. Non ci ho guadagnato.",
		"Di chi era quest'idea? Mia, credo.",
	},
	["cls.hunter.buff.w36.shift.029"] = {
		"porta in viso due espressioni insieme, e la più antica non è la sua.",
		"esita fra due modi di stare in piedi e prende un po' dell'uno e un po' dell'altro.",
	},
	["cls.hunter.buff.w36.shift.030"] = {
		"già non ci bada più che a un paio di vecchie ciabatte.",
		"ha già smesso di farci caso.",
	},
	["cls.hunter.buff.w36.shift.031"] = {
		"Se a cena sono ancora così, ditemelo.",
		"Mi scorderò di averlo addosso, come sempre. Se comincio a fare cose strane, parlate.",
	},
	["cls.hunter.buff.w36.shift.032"] = {
		"Come gli occhiali: li cerchi per casa e li hai sul naso.",
		"Tra poco mi chiederò che cosa c'è di diverso. Sarà questo.",
	},
	["cls.hunter.buff.w36.shift.033"] = {
		"si ferma, la fronte aggrottata, come chi è andato a prendere qualcosa e si ritrova in dispensa.",
		"si controlla il petto in cerca di bottoni.",
	},
	["cls.hunter.buff.w36.shift.034"] = {
		"È come coi coltelli appesi al muro: la mano va su, e sa già quale.",
		"Funziona anche quello sbagliato, ma male.",
	},
	["cls.hunter.buff.w36.shift.035"] = {
		"Il resto può restare appeso al gancio. Quello che mi serve è questo.",
		"Questo. Va bene finché va bene.",
		"Se ne sceglie uno, si mette, e basta tentennare.",
	},
	["cls.hunter.buff.w36.shift.036"] = {
		"E se ho scelto male? Cambio. Provateci voi, con gli stivali.",
		"Sbagliato? Posso sempre cambiarlo.",
	},
	["cls.hunter.buff.w36.shift.037"] = {
		"chiude una mano, come chi sceglie una chiave dal mazzo.",
		"ha la faccia di chi ha trovato la chiave giusta prima di svegliare i vicini.",
	},
	["cls.hunter.buff.w36.shift.038"] = {
		"Una bestia che cosa prenderebbe in prestito da me? I pollici, immagino.",
		"I pollici. Le bestie verrebbero tutte per quelli.",
	},
	["cls.hunter.buff.w36.shift.039"] = {
		"Magari c'è una bestia, in un prato, che sta facendo me: sospira e si tasta le tasche.",
		"M'immagino un tasso coi miei pensieri addosso. Non gli donano.",
	},
	["cls.hunter.buff.w36.shift.040"] = {
		"In cambio gli lascio il mio ginocchio matto. Patti chiari.",
		"Prendete quel che vi pare. Più che altro sono fibbie.",
	},
	["cls.hunter.buff.w36.shift.041"] = {
		"L'ansia per la settimana prossima: quella non me la prenderebbe nessuna bestia.",
		"Chi la vorrebbe, la mia mania di alzarmi a controllare la porta?",
		"Chi ha un po' di senno non prende in prestito i pensieri.",
	},
	["cls.hunter.buff.w36.shift.042"] = {
		"si passa in rassegna in cerca di qualcosa da prestare, e si ferma ai pollici.",
		"porge una mano vuota, come si fa col cavallo per mostrargli che non c'è inganno.",
	},
	["cls.hunter.heal.w36.salve.001"] = {
		"Calma, calma. Sono solo io.",
		"Niente gesti bruschi, che mi spavento.",
		"Sst. È una cosa da poco. Sst.",
	},
	["cls.hunter.heal.w36.salve.002"] = {
		"parla al braccio con la voce bassa che si usa coi cavalli ombrosi.",
		"mormora sciocchezze al punto che duole mentre passa il primo giro.",
		"comincia a fasciare piano, con le mani bene in vista del paziente.",
	},
	["cls.hunter.heal.w36.salve.003"] = {
		"Una volpe ferita dorme, beve e non riceve visite. Mica male.",
		"Cosa fa tutto il giorno una volpe zoppa? Si accuccia, si lecca e rimanda il resto.",
		"Mai vista una volpe zoppicare al lavoro per principio.",
	},
	["cls.hunter.heal.w36.salve.004"] = {
		"blocca il capo della benda col mento e lo sorveglia dall'alto del naso.",
		"avvolge con una mano, e col mento tiene la rotta.",
	},
	["cls.hunter.heal.w36.salve.005"] = {
		"Premere, premo. Guardare, no.",
		"Vista da qui sembra una sciocchezza.",
		"Pensa alle anatre. Anatre, anatre, anatre.",
	},
	["cls.hunter.heal.w36.salve.006"] = {
		"Un finimento rotto lo aggiusto al buio. La pelle viva non ha i buchi per la fibbia.",
		"Col cuoio è più semplice. Il cuoio non si scansa.",
	},
	["cls.hunter.heal.w36.salve.007"] = {
		"Smettila di agitarti. Cioè, smetto io.",
		"Che paziente impossibile. E morde.",
		"Fossi un montone, una testata me la sarei già data.",
	},
	["cls.hunter.heal.w36.salve.008"] = {
		"Ragnatele e saliva, dicono i boscaioli. Io ho una benda e nessun rimpianto.",
		"Corteccia di betulla e sguardo severo, consiglia certa gente di bosco. Io parto dalla benda.",
	},
	["cls.hunter.heal.w36.salve.009"] = {
		"avvolge piano, e si ferma ogni volta che il fruscio della benda copre un altro rumore.",
		"lascia le mani alla benda e manda le orecchie a fare un giro.",
		"fascia a tastoni, con l'orecchio altrove.",
	},
	["cls.hunter.heal.w36.salve.010"] = {
		"Ogni giro copre metà di quello prima, come la paglia sui tetti.",
		"Metà su metà, come le tegole.",
		"Le penne lo fanno meglio di tutti: ognuna nasconde l'attacco della vicina.",
	},
	["cls.hunter.heal.w36.salve.011"] = {
		"Chi ha messo le bende col pesce secco?",
		"Questa benda ha fatto vita comune con la carne affumicata.",
	},
	["cls.hunter.heal.w36.salve.012"] = {
		"Un cane, per prima cosa, se la strappa coi denti. Lo capisco, il cane.",
		"È appena il primo giro e già vorrei levarmela. I cani hanno ragione.",
		"Le bende non si mordono. Nemmeno le mie.",
	},
	["cls.hunter.heal.w36.salve.013"] = {
		"Devo fasciare un braccio, mica fare il nido.",
		"Più ordine. Uno scricciolo si vergognerebbe.",
	},
	["cls.hunter.heal.w36.salve.014"] = {
		"fa una smorfia e non si dà la minima pena di nasconderla.",
		"al primo giro fa una faccia da far cagliare il latte.",
		"soffia come un'oca e continua a fasciare.",
	},
	["cls.hunter.heal.w36.salve.015"] = {
		"Sono al secondo giro e la testa è già partita. Torna qui, testa.",
		"La pelle ha i suoi tempi. Anche le querce, e nessuno le sgrida.",
	},
	["cls.hunter.heal.w36.salve.016"] = {
		"Potrei chiedere aiuto. Potrei anche darmi all'arpa.",
		"Faccio da me. Faccio da me. Quasi.",
	},
	["cls.hunter.heal.w36.salve.017"] = {
		"Che nodo ci faccio, quando ci arrivo? Uno che si sciolga anche con le dita fredde.",
		"Stretta il giusto. È una benda, mica un laccio.",
		"Deve passarci sotto un dito, come nel sottopancia dei cavalli.",
	},
	["cls.hunter.heal.w36.salve.018"] = {
		"Resterà un appunto a margine. Probabilmente: abbassati.",
		"Se lascia il segno, so già cosa c'è scritto: più lontano, la prossima volta.",
		"La pelle prende appunti. Io non li rileggo mai.",
	},
	["cls.hunter.heal.w36.salve.019"] = {
		"Te l'avevo detto, di tenere le distanze. E tu: sì, sì.",
		"Due parole me le sono dette. Brevi.",
		"Qual era il piano? E io, invece, cos'ho fatto?",
	},
	["cls.hunter.heal.w36.salve.020"] = {
		"prova un respiro profondo e lo ascolta, casomai scricchiolasse.",
		"resta immobile, per non spaventare il sollievo e farlo scappare.",
	},
	["cls.hunter.heal.w36.salve.021"] = {
		"A un cavallo zoppo si danno una coperta e una settimana di riposo. A me, una ramanzina.",
		"Un animale non lo tratterei mai così. Me, sì.",
	},
	["cls.hunter.heal.w36.salve.022"] = {
		"Non ho strillato. Era un richiamo per uccelli.",
		"Era un airone. Fanno così, gli aironi.",
		"Ahi: verso tipico della mia specie.",
	},
	["cls.hunter.heal.w36.salve.023"] = {
		"Il dolore se ne va a passettini, come un gatto che non ha deciso niente.",
		"Si allontana. Non andargli dietro.",
		"Il male ha trovato l'uscita. Silenzio, lasciatelo passare.",
	},
	["cls.hunter.heal.w36.salve.024"] = {
		"si gratta la schiena al primo appoggio che trova, come fanno gli orsi.",
		"si stira come un gatto, arriva a metà e si accontenta.",
	},
	["cls.hunter.heal.w36.salve.025"] = {
		"Gli animali guariscono senza fare progetti. Vorrei imparare.",
		"Una bestia ferita non chiede perché. Si sdraia e aspetta di vedere come va.",
	},
	["cls.hunter.heal.w36.salve.026"] = {
		"È lenta, la cosa. Anche la tartaruga, e guarda: ha la casa.",
		"Piano. Ma le lumache arrivano.",
		"Funziona. Con la fretta di un ghiro appena sveglio.",
	},
	["cls.hunter.heal.w36.salve.027"] = {
		"esamina il punto dolente come un maniscalco davanti a uno zoccolo dubbio.",
		"guarda il danno e sospira, da maniscalco.",
		"strizza gli occhi sul punto che duole e ci tratta sottovoce, come sul prezzo.",
	},
	["cls.hunter.heal.w36.salve.028"] = {
		"Non mi serve niente. Una parola gentile, magari. A voce bassa.",
		"Niente storie. Una piccola, se è breve.",
	},
	["cls.hunter.heal.w36.salve.029"] = {
		"Tornano gli odori. Avrei preferito le ginocchia.",
		"L'olfatto c'è. Sento soprattutto me.",
		"Il naso funziona. E dice: bagno.",
	},
	["cls.hunter.heal.w36.salve.030"] = {
		"stende una mano e aspetta che smetta di essere interessante.",
		"guarda le proprie dita finché il tremito si fa sottile.",
	},
	["cls.hunter.heal.w36.swig.001"] = {
		"E addio passo felpato.",
		"Questo rutto l'avranno sentito fino in fondo alla valle.",
		"Chiedo scusa. Dev'essere entrata una rana.",
	},
	["cls.hunter.heal.w36.swig.002"] = {
		"ritappa con ogni cura la bottiglia vuota, che non si versi niente.",
		"rimette il tappo alla bottiglia finita e lo preme bene, per pura abitudine.",
	},
	["cls.hunter.heal.w36.swig.003"] = {
		"I vuoti tornano utili. Questo terrà l'olio per la lampada, o gli scarabei.",
		"Una bella sciacquata e ci metto la pece.",
		"Il vetro si tiene. Prova tu a intagliarne dell'altro.",
	},
	["cls.hunter.heal.w36.swig.004"] = {
		"Mettila in una ciotola e i topi traslocano.",
		"Questa roba un cinghiale la lascia nel trogolo.",
	},
	["cls.hunter.heal.w36.swig.005"] = {
		"Niente. Niente. Si sarà addormentata, là dentro?",
		"Bevuta, e tutto tace. Come bussare a una tana e restare a vedere chi esce.",
		"Un po' di pazienza. Là dentro non c'è mai stata, deve orientarsi.",
	},
	["cls.hunter.heal.w36.swig.006"] = {
		"beve come i cervi alla pozza: un sorso, un'occhiata intorno, un altro sorso.",
		"a metà bottiglia si ferma a sentire i rumori, con le guance piene.",
		"beve, e tra una sorsata e l'altra sta in ascolto.",
	},
	["cls.hunter.heal.w36.swig.007"] = {
		"C'è chi vive di trappole e giura sul grasso di tasso e la cipolla cruda. Io ho scelto la bottiglia.",
		"Certi trappolatori mi avrebbero messo in mano un rospo. Meglio bere, ma di poco.",
	},
	["cls.hunter.heal.w36.swig.008"] = {
		"Bocca aperta. Così. Nessuno ha morso nessuno.",
		"Testa alta, manda giù e non sputare. Come coi cavalli.",
		"Tutta. E non tenerla nella guancia, che ti vedo.",
	},
	["cls.hunter.heal.w36.swig.009"] = {
		"Alla mano sinistra è arrivata. La destra aspetta ancora notizie.",
		"Ginocchia calde, gomiti freddi. Un ordine suo non ce l'ha.",
		"Mi scalda da un lato solo, come a sedersi storti accanto al fuoco.",
	},
	["cls.hunter.heal.w36.swig.010"] = {
		"Il tappo ha strillato come un topo pestato.",
		"Chi l'ha tappata non ha mai dovuto aprirne una in silenzio.",
	},
	["cls.hunter.heal.w36.swig.011"] = {
		"Adesso il mio fiato arriva sul posto un'ora prima di me.",
		"Salvia. Adesso so di arrosto della festa.",
		"Con questo alito alle erbe mi si trova a un miglio di distanza.",
	},
	["cls.hunter.heal.w36.swig.012"] = {
		"Non che mi servisse. L'ho bevuta perché non andasse a male.",
		"O la bevevo, o mi toccava portarla.",
		"Così la sacca pesa meno, tutto qui.",
	},
	["cls.hunter.heal.w36.swig.013"] = {
		"ha un brivido così forte che ogni fibbia dice la sua.",
		"manda giù l'ultimo sorso e ha un brivido enorme, uno solo.",
	},
	["cls.hunter.heal.w36.swig.014"] = {
		"Acetosa? No. Roba che cresce sotto un tronco, dal lato sbagliato.",
		"Metà di queste erbe le conosco. Dall'altra metà, di solito, giro al largo.",
		"Radici, più che altro. E non le ha lavate nessuno.",
	},
	["cls.hunter.heal.w36.swig.015"] = {
		"A chi ha bevuto la prima di tutte, senza sapere.",
		"Qualche matto coraggioso le avrà pur assaggiate per primo. Tanto di cappello.",
	},
	["cls.hunter.heal.w36.swig.016"] = {
		"La metto sempre in fondo. Sotto la fune, sotto le calze, sotto le altre calze.",
		"D'ora in poi viaggia in cima alla sacca.",
		"Si era infilata in una calza di riserva. Ovvio.",
	},
	["cls.hunter.heal.w36.swig.017"] = {
		"Lo so, il rumore. Bevo a garganella.",
		"Perdonate il baccano: bevo come un orso dal secchio.",
	},
	["cls.hunter.heal.w36.swig.018"] = {
		"Con tutti i sassi che mi sono toccati per sedile, mai uno che facesse questo.",
		"Di solito le pietre me le trovo sotto la schiena. Questa sta dalla mia parte.",
	},
	["cls.hunter.heal.w36.swig.019"] = {
		"Non mi piace. Mi piace che funzioni.",
		"Mi si rizzano i peli sulle braccia. E mi raddrizzo anch'io.",
		"Roba da stregoni. La pelle mi si accappona, ma per il verso giusto.",
	},
	["cls.hunter.heal.w36.swig.020"] = {
		"tiene la mano che ha stretto la pietra un po' in disparte, lontana dal resto.",
		"usa la pietra, poi si pulisce il palmo. Poi se lo pulisce un'altra volta.",
	},
	["cls.hunter.lowhp.w36.brink.001"] = {
		"prende la mira, e la mira va a farsi un giro.",
		"mira a una cosa e strada facendo ne saluta altre tre.",
		"lascia passare la mira una volta, due, e la acchiappa al ritorno.",
	},
	["cls.hunter.lowhp.w36.brink.002"] = {
		"La mira disegna cerchi. Più piccoli, per cortesia.",
		"Cerchi. E va bene: il nemico in mezzo, e poche storie.",
		"Gira, gira. Scegli il momento.",
	},
	["cls.hunter.lowhp.w36.brink.003"] = {
		"Il gheppio sta appeso in aria e la testa non la muove di un pelo. Fai il gheppio.",
		"Testa ferma. Il resto sbatta pure, come al gheppio.",
		"Di fermo basta la testa. Il gheppio ci campa.",
	},
	["cls.hunter.lowhp.w36.brink.004"] = {
		"cerca un varco fra due tremiti e lo usa.",
		"aspetta il posto quieto in mezzo al tremore. C'è. È piccolo.",
		"trema, smette, agisce, trema.",
	},
	["cls.hunter.lowhp.w36.brink.005"] = {
		"L'occhio buono è stanco. Sveglia quello pigro.",
		"Finora ha lavorato solo il destro. Sinistro, giù dal letto.",
		"Occhio pigro, tocca a te.",
	},
	["cls.hunter.lowhp.w36.brink.006"] = {
		"trascura tutto quello che non si sposta e segue soltanto il resto.",
		"salta con gli occhi da un movimento all'altro, come fanno le lepri.",
		"cerca la cosa che si muove.",
	},
	["cls.hunter.lowhp.w36.brink.007"] = {
		"sgrana gli occhi come fanno i gufi e fa entrare tutta la luce che trova.",
		"fissa, a occhi tondi, come un gufo sulla trave.",
	},
	["cls.hunter.lowhp.w36.brink.008"] = {
		"Palpebre come portoni di fienile, e i cardini da ungere.",
		"Le palpebre dopo. È sempre lì sotto che succede qualcosa.",
		"Non battere gli occhi. Non farlo. Battuti.",
	},
	["cls.hunter.lowhp.w36.brink.009"] = {
		"Conta i respiri e lascia perdere il tempo. Dentro, uno. Fuori, sempre uno.",
		"Quanti respiri ci vogliono? Facciamo quattro. Trovane quattro.",
		"Questo era uno. E il due?",
	},
	["cls.hunter.lowhp.w36.brink.010"] = {
		"Il fiato va come un mantice bucato. Tappa il buco.",
		"Respiri corti, tutti in cima. Mandali più giù.",
		"Dentro dal naso. Giù fino alla cintura. Fuori.",
	},
	["cls.hunter.lowhp.w36.brink.011"] = {
		"Questa mano è fredda come una trota.",
		"La sinistra! Mi sembra di portare in giro un pesce!",
		"Dita fredde. Lavoreranno da fredde.",
	},
	["cls.hunter.lowhp.w36.brink.012"] = {
		"rabbrividisce da capo a piedi, una volta sola, come i cavalli con le mosche.",
		"trema dalla cima dei capelli in giù.",
		"ha un brivido che parte dal collo e scende con comodo.",
	},
	["cls.hunter.lowhp.w36.brink.013"] = {
		"Il sudore s'è fatto freddo. Ah. A questo punto, dunque.",
		"Sudore freddo. Non ha neanche l'odore di quello onesto.",
		"Fredda, lungo la schiena. Una goccia.",
	},
	["cls.hunter.lowhp.w36.brink.014"] = {
		"alza l'arma fin dove la spalla permette, cioè poco.",
		"tira su il braccio a tappe, con una sosta a ogni pianerottolo.",
		"solleva il gomito, e il braccio segue quando può.",
	},
	["cls.hunter.lowhp.w36.brink.015"] = {
		"La spalla si ferma più o meno qui. E allora la mira ha cambiato casa.",
		"Se il braccio non sale, scendi tu. Piegati finché si incontrano.",
		"Basso, allora. Tutto basso.",
	},
	["cls.hunter.lowhp.w36.brink.016"] = {
		"In bocca ho un sapore come se ci tenessi i chiodi.",
		"Chiodi. Sento sapore di chiodi.",
	},
	["cls.hunter.lowhp.w36.brink.017"] = {
		"I rumori mi arrivano tutti dall'altra sponda di un lago.",
		"Sento ogni cosa, ma dalla riva sbagliata.",
		"Che baccano, laggiù oltre l'acqua. Rema, torna indietro.",
	},
	["cls.hunter.lowhp.w36.brink.018"] = {
		"si porta una mano dietro l'orecchio, nel bel mezzo della mischia.",
		"volta tutta la faccia verso un rumore, alla maniera dei cervi.",
		"ascolta. Si acciglia. Ascolta meglio.",
	},
	["cls.hunter.lowhp.w36.brink.019"] = {
		"Sento le mie fibbie e nient'altro.",
		"Sono rimasti solo i rumori piccoli: il cuoio, una fibbia, io.",
	},
	["cls.hunter.lowhp.w36.brink.020"] = {
		"C'è una costola contraria. A ogni respiro. Il carattere non le manca.",
		"La terza costola ha da ridire. Le altre, per ora, mormorano.",
		"Obiezione accolta, costola.",
	},
	["cls.hunter.lowhp.w36.brink.021"] = {
		"stringe la cintura di un buco, per mettere d'accordo le costole.",
		"tira la cintura come il bottaio tira il cerchio.",
		"stringe la cintura. Un poco aiuta.",
	},
	["cls.hunter.lowhp.w36.brink.022"] = {
		"posa il tallone, e il tallone ha altri progetti.",
		"scivola, mulina le braccia, si riprende con gran contegno.",
		"slitta di mezzo passo, e l'arma resta dritta per tutto il tempo.",
	},
	["cls.hunter.lowhp.w36.brink.023"] = {
		"I talloni scivolano, le punte tengono. Chiedi ai gatti.",
		"Peso sulle punte. Dei talloni, adesso, non mi fido.",
		"Punte. Punte!",
	},
	["cls.hunter.lowhp.w36.brink.024"] = {
		"Ma chi l'ha nutrita, quest'arma? Prima pesava la metà!",
		"L'arma è ingrassata. O mi sto assottigliando io.",
		"Pesi. Da quando pesi?",
	},
	["cls.hunter.lowhp.w36.brink.025"] = {
		"regge l'arma come si regge un cancello che ha perso un cardine.",
		"lascia calare l'arma, poi la va a riprendere.",
		"punta il gomito sul fianco, e l'arma sul gomito.",
	},
	["cls.hunter.lowhp.w36.brink.026"] = {
		"Sale nell'occhio buono. In quello buono, si capisce.",
		"Con tutta la faccia a disposizione, il sudore sceglie l'occhio.",
	},
	["cls.hunter.lowhp.w36.brink.027"] = {
		"Stringo così forte che sento le cuciture.",
		"Allenta un poco la presa. Mezzo strozzato non funziona bene niente.",
		"Presa: troppo stretta. Bene. Vale lo stesso.",
	},
	["cls.hunter.lowhp.w36.brink.028"] = {
		"Cammina, mulo. Sì, lo so. L'hai già detto.",
		"Questo corpo è un mulo, e coi muli gridare non serve. Spingi.",
		"Op, mulo.",
	},
	["cls.hunter.lowhp.w36.brink.029"] = {
		"Il cane vecchio si alza in tre tempi: davanti, dietro, sospiro.",
		"Prima il davanti, poi il didietro. I cani l'hanno studiata bene.",
		"Davanti. Dietro. Sospiro.",
	},
	["cls.hunter.lowhp.w36.brink.030"] = {
		"La schiena è il palo della tenda. Il resto sventoli pure.",
		"Tieni su il palo. Senza, la tenda è una coperta.",
		"Su il palo. E il resto sventoli.",
	},
	["cls.hunter.lowhp.w36.brink.031"] = {
		"ci si appoggia contro, come a una porta che qualcuno spinge dall'altro lato.",
		"si piega in avanti finché cadere e avanzare sono quasi la stessa cosa.",
		"ci mette tutto il peso.",
	},
	["cls.hunter.lowhp.w36.brink.032"] = {
		"Lo stomaco vuole andarsene. Vada pure. Il resto mi serve.",
		"Che momento per ripensare all'ultimo pasto!",
	},
	["cls.hunter.lowhp.w36.brink.033"] = {
		"Di fianco. Di fianco, di me, ce n'è la metà.",
		"Di taglio, come un'asse. Di piatto si prende tutto.",
		"Fai l'asse.",
	},
	["cls.hunter.lowhp.w36.brink.034"] = {
		"Piedi, fiato, occhio, mano. In fila, e senza spingere.",
		"Si parte dai piedi. Poi il fiato. Terzo l'occhio, e la mano quando la chiamo.",
		"Piedi. Fiato. Occhio. Mano.",
	},
	["cls.hunter.lowhp.w36.brink.035"] = {
		"scopre che una cinghia è scivolata e la rimette su con la spalla sbagliata.",
		"tiene giù col mento una cinghia che si è allentata.",
	},
	["cls.hunter.lowhp.w36.brink.036"] = {
		"Il cuore fa come i cavalli su un ponte di legno. Lasciali passare.",
		"Questo tamburo? È il cuore, che corre anche per il resto.",
		"Meno zoccoli, cuore.",
	},
	["cls.hunter.lowhp.w36.brink.037"] = {
		"ha la pelle d'oca fino ai gomiti, ogni pelo ritto a vedere che succede.",
		"pare un gatto su un tetto bagnato.",
	},
	["cls.hunter.lowhp.w36.brink.038"] = {
		"Se trovassi una bestia conciata così, le parlerei piano. Parla piano, allora.",
		"Questo corpo è una bestia spaventata, e ascolta. Attenzione al tono.",
		"Calma, corpo. A farti male non sono io.",
	},
	["cls.hunter.lowhp.w36.corner.001"] = {
		"Mai provato a tirar fuori un tasso dalla tana? Uguale. Io però dico anche le parolacce.",
		"Fai conto di avere svegliato un tasso.",
		"Prego, allunga la mano. Dentro c'è il tasso.",
	},
	["cls.hunter.lowhp.w36.corner.002"] = {
		"La lucertola ti lascerebbe la coda e via. Io arrivo al massimo a una manica.",
		"Tieni, una manica! Con le lucertole funziona.",
		"Ti accontenti di una manica?",
	},
	["cls.hunter.lowhp.w36.corner.003"] = {
		"Lo scricciolo pesa meno di una moneta e zittisce un bosco intero. Io prendo lezioni.",
		"Gli scriccioli mettono in fuga i gatti a forza di insulti. Tocca a me.",
		"Poco peso, gran baccano.",
	},
	["cls.hunter.lowhp.w36.corner.004"] = {
		"Ho pronta una cosa terribile. La tengo dietro la schiena. Non guardare.",
		"Vedrai cosa sto per fare. Non vedo l'ora di saperlo anch'io.",
		"Temi la mia mano sinistra.",
	},
	["cls.hunter.lowhp.w36.corner.005"] = {
		"guarda oltre il nemico e sorride, come a un amico arrivato in tempo.",
		"sorride a qualcosa dietro il nemico. Può darsi che dietro il nemico non ci sia nulla.",
		"saluta qualcuno là dietro. Forse.",
	},
	["cls.hunter.lowhp.w36.corner.006"] = {
		"C'è una trappola proprio lì. O un passo più in là. Non ricordo.",
		"Occhio alla trappola! Quale? Appunto.",
		"Trappola! Da qualche parte!",
	},
	["cls.hunter.lowhp.w36.corner.007"] = {
		"Facciamo uno scambio: tu te ne vai e io ti dico dove abboccano.",
		"Se te ne vai, ti cedo il mio posto migliore per pescare. Non è poco!",
		"Ti piace il pesce?",
	},
	["cls.hunter.lowhp.w36.corner.008"] = {
		"Possibile che nessun nemico accetti un biscotto e torni a casa? Sarebbe la pace più economica.",
		"Biscotto? No? Sono solo un po' duri.",
	},
	["cls.hunter.lowhp.w36.corner.009"] = {
		"porge la mano aperta, come si offrono briciole a una cornacchia, e la ritira intera.",
		"propone una tregua alzando il palmo. Dura quanto il palmo.",
	},
	["cls.hunter.lowhp.w36.corner.010"] = {
		"Metà della mia cena! Va bene, tutta! Non vuoi nemmeno sapere cos'è?",
		"La mia cena in cambio della tua assenza. Ultimo prezzo. Quasi ultimo.",
		"Se te ne vai, la cena è tua.",
	},
	["cls.hunter.lowhp.w36.corner.011"] = {
		"borbotta l'elenco di quel che resta. Ci sta tutto fra un colpo e l'altro.",
		"fa l'inventario: un solo articolo, una parolaccia.",
	},
	["cls.hunter.lowhp.w36.corner.012"] = {
		"Cose che non sopporto: calze umide, campane di città e, da adesso, tu.",
		"Hai appena superato le calze bagnate. Non c'era mai riuscito nessuno.",
		"Vieni dopo la muffa.",
	},
	["cls.hunter.lowhp.w36.corner.013"] = {
		"Era una parola da mulattieri. Chiedi a uno di loro cosa vuol dire, ma da lontano.",
		"Non la conosci, quella parola? I muli sì.",
		"E vale anche per il tuo mulo!",
	},
	["cls.hunter.lowhp.w36.corner.014"] = {
		"dice una parola da far cagliare il latte a quaranta passi.",
		"sfodera un linguaggio buono solo per i muli e i nodi bagnati.",
		"impreca, poco ma di cuore.",
	},
	["cls.hunter.lowhp.w36.corner.015"] = {
		"Rubauova! Bevipozzanghere! E mi sto appena scaldando!",
		"Razza di... di scavarape! No, questa era fiacca.",
		"Avanzo di cornacchia! Già meglio.",
	},
	["cls.hunter.lowhp.w36.corner.016"] = {
		"Quanto lontano ti vorrei? Il doppio di così. E poi un fiume.",
		"Più in là! Quanto? Tu intanto vai!",
	},
	["cls.hunter.lowhp.w36.corner.017"] = {
		"Sei a due per te, direi. Non ti basta?",
		"Secondo i miei conti vinci tu. Conto male: approfittane e vattene.",
		"Sei in vantaggio. Vai a festeggiare.",
	},
	["cls.hunter.lowhp.w36.corner.018"] = {
		"Prima di cena non si cade. È una regola. L'ho appena fatta.",
		"Sdraiarmi? Per chi non si è nemmeno presentato?",
		"No. È questione di principio.",
	},
	["cls.hunter.lowhp.w36.corner.019"] = {
		"Cammino piano, sotterro la cenere, richiudo i cancelli. E questo è il ringraziamento!",
		"Io, che richiudo tutti i cancelli! Trattarmi così!",
		"Questa è un'offesa bella e buona.",
	},
	["cls.hunter.lowhp.w36.corner.020"] = {
		"pare un airone che è scivolato: il dolore è poco, l'offesa tanta.",
		"la prende sul personale, e si vede.",
	},
	["cls.hunter.lowhp.w36.corner.021"] = {
		"Le api ronzano, prima di pungere. Quella sì che è educazione.",
		"La vipera, almeno, prima soffia.",
		"Le buone maniere! Mai sentite?",
	},
	["cls.hunter.lowhp.w36.corner.022"] = {
		"aggrotta la fronte per qualcosa che con lo scontro non c'entra niente, poi ci torna di corsa.",
		"si ricorda di una commissione. Proprio adesso.",
	},
	["cls.hunter.lowhp.w36.corner.023"] = {
		"Buffo, la fretta mi è passata. Tu continua pure.",
		"Mi è venuta la calma. Un vecchio guardaboschi ti direbbe che è ora di andartene.",
		"Sst. Mi è passata la paura.",
	},
	["cls.hunter.lowhp.w36.corner.024"] = {
		"Su questa rabbia ci asciugo due paia di calze. Senti che caldo!",
		"Col nervoso che ho ci friggi un uovo. Tu porta l'uovo.",
		"Senti che vampa? È il mio nervoso.",
	},
	["cls.hunter.lowhp.w36.corner.025"] = {
		"Buona, buona... non tu. Parlo con la parte di me che scalpita.",
		"Ferma lì! No, tu fai pure. Dicevo alla mia fifa.",
	},
	["cls.hunter.lowhp.w36.corner.026"] = {
		"Ecco il piano! È corto e non ti piacerà. Non piace neanche a me.",
		"Un piano ce l'ho. Comincia con te che guardi da quella parte.",
		"Il piano! Dove l'ho messo, il piano?",
	},
	["cls.hunter.lowhp.w36.corner.027"] = {
		"Ti sto attirando in un certo posto. Appena so quale, te lo dico.",
		"Stai picchiando un'esca. Sì, l'esca sono io. Sì, apposta.",
		"Si chiama fare da esca!",
	},
	["cls.hunter.lowhp.w36.corner.028"] = {
		"barcolla, poi l'ultimo mezzo passo lo fa passeggiando, perché sembri voluto.",
		"sistema la sbandata finché somiglia a una decisione.",
		"zoppica apposta, o così vuol far credere.",
	},
	["cls.hunter.lowhp.w36.corner.029"] = {
		"Se lo fai per gli stivali, sappi che ci entra l'acqua!",
		"Questi stivali? Stringono. Li odieresti. Smettila.",
		"Gli stivali no!",
	},
	["cls.hunter.lowhp.w36.corner.030"] = {
		"Il coltello a chi ha fame, la coperta a chi ha freddo, i debiti a chi scappa piano!",
		"La cote buona non l'ho promessa a nessuno. Non posso andarmene.",
	},
	["cls.hunter.lowhp.w36.corner.031"] = {
		"Seppellitemi col mio cucchiaio! Anzi, no. Il cucchiaio mi serve.",
		"Non ho ancora deciso a chi va la tenda. Ti toccherà aspettare.",
	},
	["cls.hunter.lowhp.w36.corner.032"] = {
		"Hai mai visto qualcuno vincere contro una tartaruga a forza di bussare?",
		"Lenta, brutta, dura da aprire. Io punto sulla tartaruga.",
		"Tutto sulla tartaruga!",
	},
	["cls.hunter.lowhp.w36.corner.033"] = {
		"Fortuna! Sei in ritardo! Ti tengo il posto da un pezzo, e in questa fila si prendono botte!",
		"Fortuna, se vieni, vieni di corsa!",
		"Fortuna! Di qua! No, di QUA!",
	},
	["cls.hunter.lowhp.w36.corner.034"] = {
		"guarda storto il vuoto, come se la fortuna stesse lì a braccia conserte.",
		"tocca qualcosa in tasca, per scaramanzia, e non ci crede troppo.",
	},
	["cls.hunter.lowhp.w36.corner.035"] = {
		"SONO UN PERICOLO! Ecco. Come suonava?",
		"So fare anche più chiasso! È quasi tutto quel che mi resta!",
		"GRAAAH! Niente? Neanche un po'?",
	},
	["cls.hunter.lowhp.w36.corner.036"] = {
		"strilla come si strilla all'orso in dispensa: braccia larghe e nessun argomento.",
		"fa un gran chiasso, per una persona sola.",
	},
	["cls.hunter.lowhp.w36.corner.037"] = {
		"Io ti... ti faccio una cosa! Una cosa brutta! Con delle conseguenze!",
		"Te ne pentirai! Non so dirti quando!",
	},
	["cls.hunter.lowhp.w36.corner.038"] = {
		"Bestia mia, se hai un'idea, stavolta ti do retta!",
		"Pensaci tu, bestia! L'ultima idea è stata mia!",
		"Idee, bestia? Io le ho finite!",
	},
	["cls.hunter.lowhp.w36.corner.039"] = {
		"dice alla bestia due parole ruvide: forse un ordine, forse delle scuse.",
		"parla alla bestia, e la voce è più ferma delle mani.",
	},
	["cls.hunter.lowhp.w36.corner.040"] = {
		"Siamo in due, e le buone maniere le ho prese tutte io!",
		"Fossi in te, penserei meno a me e più alla mia bestia.",
		"Dei due, la parte gentile sono io!",
	},
	["cls.hunter.lowhp.w36.corner.041"] = {
		"Se finisce male, bestia, tu non mi conosci!",
		"Quando dico via, bestia, tu vai! Non l'ho detto!",
		"Se cado, bestia, tu vai!",
	},
	["cls.hunter.lowhp.w36.corner.042"] = {
		"sogghigna come una volpe con la gallina in bocca e nessuna idea di dove sia finita la porta.",
		"sorride, e non si capisce a cosa.",
	},
	["cls.hunter.lowhp.w36.corner.043"] = {
		"sgrida il nemico come si sgridano le cornacchie nell'orzo, e con lo stesso successo.",
		"agita il pugno, come un contadino alle cornacchie.",
	},
	["cls.hunter.lowhp.w36.stagger.001"] = {
		"Un po' di quiete, da quella parte! Io non ci riesco.",
		"Mica sbaglio. Ci giro intorno.",
	},
	["cls.hunter.lowhp.w36.stagger.002"] = {
		"Se scappa sempre a sinistra, è un vizio. E dei vizi si tiene conto.",
		"Sempre a sinistra. Allora mira a destra.",
		"Sbanda ogni volta dallo stesso lato. Che premura.",
	},
	["cls.hunter.lowhp.w36.stagger.003"] = {
		"chiude un occhio, poi l'altro, e si tiene quello che protesta meno.",
		"chiude per primo l'occhio sbagliato.",
	},
	["cls.hunter.lowhp.w36.stagger.004"] = {
		"Il mio occhio pigro è il sinistro, e perfino lui di te ne ha abbastanza.",
		"Non ti montare la testa. Strizzo gli occhi con chiunque.",
		"Sì, ti guardo di traverso.",
	},
	["cls.hunter.lowhp.w36.stagger.005"] = {
		"butta fuori l'aria, trova la piccola sosta in fondo e lavora lì dentro.",
		"lavora solo quando espira.",
	},
	["cls.hunter.lowhp.w36.stagger.006"] = {
		"Un respiro! Intero, con un capo e una coda!",
		"Chi mi ha consumato il fiato? Ce n'era tanto.",
		"Un attimo. Respiro.",
	},
	["cls.hunter.lowhp.w36.stagger.007"] = {
		"ansima come un cane alla mietitura, e fra un ansito e l'altro prende la mira.",
		"respira a bocca aperta, a sorsi corti, come un uccellino tenuto in mano.",
		"ingoia aria, la tiene, ne ingoia altra.",
	},
	["cls.hunter.lowhp.w36.stagger.008"] = {
		"si soffia sulle dita fra una mossa e l'altra.",
		"infila due dita fredde nel polsino e le ritira fuori subito.",
	},
	["cls.hunter.lowhp.w36.stagger.009"] = {
		"È solo un brivido. Ai cani viene pure accanto al fuoco.",
		"Io, tremare? Ti sto scrollando via.",
		"Brr. Non farci caso.",
	},
	["cls.hunter.lowhp.w36.stagger.010"] = {
		"Dita, voi i nodi li fate al buio. Qui basta chiudersi.",
		"Chiudetevi e basta, dita. È la metà facile del mestiere.",
	},
	["cls.hunter.lowhp.w36.stagger.011"] = {
		"Spalla, hai detto la tua. Adesso su!",
		"Su, braccio! Questa l'alzerebbe un piccione!",
	},
	["cls.hunter.lowhp.w36.stagger.012"] = {
		"passa il peso sull'altra spalla, come i facchini con un baule.",
		"cambia lato, e scopre che la seconda spalla ne ha voglia quanto la prima.",
		"scrolla le spalle. Se ne pente.",
	},
	["cls.hunter.lowhp.w36.stagger.013"] = {
		"muove una spalla che macina come una mola con un chiodo in mezzo.",
		"abbassa il braccio adagio, perché la spalla non faccia chiasso.",
	},
	["cls.hunter.lowhp.w36.stagger.014"] = {
		"sputa per levarsi di bocca un sapore di ferro di cavallo. Resta.",
		"manda giù, con la smorfia dei bambini davanti alla medicina.",
		"sputa. Ferro di cavallo.",
	},
	["cls.hunter.lowhp.w36.stagger.015"] = {
		"Chi mi ha messo un cucchiaio in bocca? No? Allora è roba mia.",
		"Puah. Peltro.",
		"Bocca secca. La saliva è passata al nemico.",
	},
	["cls.hunter.lowhp.w36.stagger.016"] = {
		"Più forte! Non ti sento più dal secondo tonfo.",
		"Se hai detto qualcosa, stavo ascoltando il cuore.",
		"Come? No, dall'altro orecchio.",
	},
	["cls.hunter.lowhp.w36.stagger.017"] = {
		"Le orecchie sono andate. Ascolta con le piante dei piedi: le talpe campano così.",
		"Piante a terra. Si ascolta da talpe.",
	},
	["cls.hunter.lowhp.w36.stagger.018"] = {
		"si muove intorno a una costola come intorno a un gatto che dorme.",
		"respira da un lato solo.",
	},
	["cls.hunter.lowhp.w36.stagger.019"] = {
		"Piano con la costola! È fra le mie preferite!",
		"Con tutte le costole che ho, proprio quella.",
		"Ahi! La costola!",
	},
	["cls.hunter.lowhp.w36.stagger.020"] = {
		"Passi piccoli. L'airone ai piedi non mette fretta, e mangia bene.",
		"Passi più corti. Da scarabeo.",
		"Fai come l'airone: alza, pensa, posa.",
	},
	["cls.hunter.lowhp.w36.stagger.021"] = {
		"striscia i piedi, quasi senza alzarli, come si attraversa uno stagno ghiacciato.",
		"saggia ogni passo prima di fidarsi.",
	},
	["cls.hunter.lowhp.w36.stagger.022"] = {
		"Ai piedi non badare. Stanno facendo una battaglia per conto loro.",
		"Piedi! Uno a destra, uno a sinistra. Era semplice!",
		"Di chi era quel piede? Mio? Scusa, piede.",
	},
	["cls.hunter.lowhp.w36.stagger.023"] = {
		"va un po' alla deriva e si corregge, come il traghettatore con la corrente.",
		"incrocia i piedi, li disincrocia e li guarda male entrambi.",
	},
	["cls.hunter.lowhp.w36.stagger.024"] = {
		"Falla reggere alle ossa. I muscoli si stancano, le ossa aspettano e basta.",
		"Smetti di portarla, l'arma. Bilanciala, come i secchi sul giogo.",
		"In equilibrio. Senza stringere.",
	},
	["cls.hunter.lowhp.w36.stagger.025"] = {
		"Che quest'affare aumentasse di peso, potevano dirmelo!",
		"Pesa, eccome. Vieni a sentire quanto.",
	},
	["cls.hunter.lowhp.w36.stagger.026"] = {
		"soffia in su contro una goccia che pende dalla fronte.",
		"si asciuga la fronte sulla spalla senza abbassare l'arma.",
		"sbatte via il sale dagli occhi e continua a guardare.",
	},
	["cls.hunter.lowhp.w36.stagger.027"] = {
		"È sudore! Per piangere c'è tempo.",
		"È acqua salata e basta. Ne ho da vendere.",
	},
	["cls.hunter.lowhp.w36.stagger.028"] = {
		"Cammina, carretta sgangherata! Con tutte le ruote!",
		"L'asse è crepato, ma le ruote girano. Per una carretta basta!",
	},
	["cls.hunter.lowhp.w36.stagger.029"] = {
		"schiocca la lingua alle proprie gambe, come si fa col mulo.",
		"borbotta un oplà, e le gambe obbediscono.",
	},
	["cls.hunter.lowhp.w36.stagger.030"] = {
		"Il cavallo zoppo, la stalla, la trova lo stesso. Qualcosa nelle ossa sa la strada.",
		"Smetti di guidare. Le gambe ne sanno più di me.",
		"Briglie lente. Scelgano le gambe.",
	},
	["cls.hunter.lowhp.w36.stagger.031"] = {
		"va avanti come una falena con l'ala strappata: di sghembo, ma con gran convinzione.",
		"si muove come uno scarabeo scampato per poco a una suola.",
	},
	["cls.hunter.lowhp.w36.stagger.032"] = {
		"Appoggiati. I pali un po' storti durano più di quelli dritti.",
		"Le cose dritte si spezzano. Le storte, meno.",
	},
	["cls.hunter.lowhp.w36.stagger.033"] = {
		"raddrizza la schiena un osso dopo l'altro, e per strada ne smarrisce un paio.",
		"si affloscia come una tenda senza un picchetto.",
	},
	["cls.hunter.lowhp.w36.stagger.034"] = {
		"Cadere, io? Mi sto sporgendo verso di te.",
		"Si chiama pendere. Somiglia a cadere, ma fa meno male.",
		"Pendo apposta.",
	},
	["cls.hunter.lowhp.w36.stagger.035"] = {
		"si preme un pugno sotto le costole e dice allo stomaco di aspettare.",
		"ha un singhiozzo. Ce l'ha anche la mira.",
	},
	["cls.hunter.lowhp.w36.stagger.036"] = {
		"Quel verso l'ha fatto lo stomaco. Non piaci neanche a lui.",
		"Giù, stufato! Resta giù!",
	},
	["cls.hunter.lowhp.w36.stagger.037"] = {
		"trattiene il fiato finché lo stomaco non ha finito le sue osservazioni.",
		"manda giù, e allo stomaco dice di no.",
	},
	["cls.hunter.lowhp.w36.stagger.038"] = {
		"si mette di fianco, il mento dietro la spalla, e diventa un problema assai più stretto.",
		"sta di profilo e occupa meno mondo che può.",
		"si ripiega dietro una spalla.",
	},
	["cls.hunter.lowhp.w36.stagger.039"] = {
		"si chiude intorno al morbido, come fanno i ricci, e offre il resto.",
		"mette dentro il morbido e fuori il duro.",
	},
	["cls.hunter.lowhp.w36.stagger.040"] = {
		"Di profilo non valgo la fatica. Guarda.",
		"Come bersaglio valgo poco: di traverso, e mai nello stesso punto.",
	},
	["cls.hunter.lowhp.w36.stagger.041"] = {
		"ricomincia dai piedi: uno, l'altro, poi il fiato, poi gli occhi.",
		"si rimette in ordine dal basso verso l'alto.",
	},
	["cls.hunter.lowhp.w36.stagger.042"] = {
		"La mano è partita prima dell'occhio. Così si colpiscono i muri.",
		"Mano in anticipo, occhio in ritardo. Scambiatevi.",
	},
	["cls.hunter.lowhp.w36.stagger.043"] = {
		"borbotta un elenco corto: piedi, fiato, occhio. Della mano non fa parola.",
		"sussurra piedi, fiato, occhio, come chi conta gli scalini al buio.",
	},
	["cls.hunter.lowhp.w36.stagger.044"] = {
		"Aspetta il tuo turno, mano! L'occhio non ha finito!",
		"Qua dentro parlano tutti insieme. Piedi, dite voi.",
	},
	["cls.hunter.lowhp.w36.stagger.045"] = {
		"Ogni mia fibbia s'è trovata un livido su cui sedersi!",
		"Chi ha messo lì una fibbia, lì non ha mai preso una botta.",
	},
	["cls.hunter.lowhp.w36.stagger.046"] = {
		"Guarda la manica! Anche il braccio, sì, ma la manica!",
		"Quella cucitura, prima di te, teneva!",
	},
	["cls.hunter.lowhp.w36.stagger.047"] = {
		"infila ogni mossa fra due battiti, dove ci sta appena.",
		"aspetta, si muove, aspetta, su un ritmo tutto suo.",
	},
	["cls.hunter.lowhp.w36.stagger.048"] = {
		"Mi fanno male pure i capelli! Ma come hai fatto, coi capelli?",
		"Mi dolgono le sopracciglia. Le sopracciglia!",
		"Ahi. I capelli.",
	},
	["cls.hunter.lowhp.w36.stagger.049"] = {
		"prova a gridare, e ne esce un verso che un corvo rinnegherebbe.",
		"dice qualcosa di feroce con un filo di voce.",
	},
	["cls.hunter.lowhp.w36.stagger.050"] = {
		"Grazie, anca sinistra! Al lavoro ci vieni solo tu!",
		"Le anche non le ringrazia mai nessuno, e stanno facendo tutto loro!",
		"Gran lavoro, anche!",
	},
	["cls.hunter.lowhp.w36.wits.001"] = {
		"La lepre non corre mai dritta. Il coraggio non se lo può permettere, allora fa le curve.",
		"Fai come la lepre: storta, improvvisa, maleducata.",
		"Zig. E poi quell'altro.",
	},
	["cls.hunter.lowhp.w36.wits.002"] = {
		"Cosa fa un vecchio cinghiale quando perde? Quello che faceva prima: nessuno l'ha avvisato.",
		"Al cinghiale, di perdere, non l'ha mai spiegato nessuno.",
		"Fai il cinghiale che nessuno ha avvisato.",
	},
	["cls.hunter.lowhp.w36.wits.003"] = {
		"si gonfia come un rospo davanti alla biscia: tutta aria, ma parecchia.",
		"si gonfia fino al doppio del proprio coraggio.",
		"si gonfia. L'aria costa poco.",
	},
	["cls.hunter.lowhp.w36.wits.004"] = {
		"La pavoncella trascina l'ala per sembrare spacciata. Io zoppico già: tanto vale farlo con furbizia.",
		"Se devo zoppicare, che sia come la pavoncella: per finta, almeno a metà.",
		"Zoppica, ma con malizia.",
	},
	["cls.hunter.lowhp.w36.wits.005"] = {
		"Metà di quel che fa l'orso è teatro. A me basta quella metà.",
		"Gli orsi partono di corsa, si bloccano a un passo e tornano a casa a testa alta. E qui chi si blocca?",
		"Bluffa come un orso.",
	},
	["cls.hunter.lowhp.w36.wits.006"] = {
		"I gatti si mettono di traverso per sembrare più grossi. Di traverso, allora.",
		"Di fianco, schiena inarcata: il doppio del gatto, gratis.",
		"Sembrare il doppio. In qualche modo.",
	},
	["cls.hunter.lowhp.w36.wits.007"] = {
		"Prometto: dopo, dormo al chiuso. Con dei vicini. No, adesso non esageriamo.",
		"Se ne esco, vado a un matrimonio. Tutto intero, balli compresi.",
		"Parlerò perfino con la gente. Con qualcuno.",
	},
	["cls.hunter.lowhp.w36.wits.008"] = {
		"Cose che vanno bene: lo stivale sinistro è allacciato. Fine dell'elenco.",
		"Prima le buone notizie. Già finite.",
	},
	["cls.hunter.lowhp.w36.wits.009"] = {
		"Tengo da parte una parola per le grandi occasioni. Sarà questa? Mi spiacerebbe sprecarla.",
		"Mi resta una parolaccia mai usata. Per chi la conservo?",
	},
	["cls.hunter.lowhp.w36.wits.010"] = {
		"Mettiamo dieci respiri. Due per spostarmi, uno per imprecare, sette per te.",
		"Quanti respiri vanno a mirare, e quanti ad avere paura? Tagliamo sulla paura.",
		"Respiri pochi. Niente sprechi.",
	},
	["cls.hunter.lowhp.w36.wits.011"] = {
		"misura la distanza a occhio, non la gradisce e rimisura, sperando.",
		"ripassa lo scontro a mente, e alla fine mancano due passi.",
	},
	["cls.hunter.lowhp.w36.wits.012"] = {
		"Dove sdraiarmi lo scelgo io. Voglio l'asciutto, il piano e nessuno che mi picchi.",
		"Qui non ci pianterei la tenda, figurarsi cadere.",
	},
	["cls.hunter.lowhp.w36.wits.013"] = {
		"declina l'invito a cadere, come un gatto declina il bagno.",
		"pende, valuta il terreno e lo rifiuta.",
	},
	["cls.hunter.lowhp.w36.wits.014"] = {
		"Tutto mi spinge a buttarmi giù. È così che funziona un laccio. No.",
		"Crollare sarebbe la cosa ovvia. Diffido dell'ovvio: è lì che si mettono i lacci.",
	},
	["cls.hunter.lowhp.w36.wits.015"] = {
		"Ho sempre pensato a una lince. A qualcosa con un po' di stile.",
		"Quel che brucia è da dove arriva. Speravo come minimo in una lince.",
		"Questo? Sul serio? Questo?",
	},
	["cls.hunter.lowhp.w36.wits.016"] = {
		"Devo due tacchi al calzolaio. Se cado, lo saprà tutto il mercato.",
		"Due tacchi e una toppa, mai pagati. Il calzolaio ballerà sulla mia tomba, e con scarpe buone.",
		"Il calzolaio! Non l'ho pagato.",
	},
	["cls.hunter.lowhp.w36.wits.017"] = {
		"Ho in mente mezzo stufato che so finire solo io. Gli mancava il timo.",
		"Il timo! Ecco cosa ci voleva. E mi viene in mente adesso?",
	},
	["cls.hunter.lowhp.w36.wits.018"] = {
		"Avrò chiuso la porta? Quale porta? Io dormo sotto una coperta e un cappello.",
		"Una porta lasciata aperta. Ma la porta di chi?",
	},
	["cls.hunter.lowhp.w36.wits.019"] = {
		"Se un mio laccio è rimasto fuori da qualche parte, mi tocca campare abbastanza per andarlo a togliere.",
		"Quell'ultimo laccio. Fa' che l'abbia tolto.",
		"Il laccio. Ma l'ho tolto, il laccio?",
	},
	["cls.hunter.lowhp.w36.wits.020"] = {
		"Perché le mucche guardano tutte dalla stessa parte? No. Dopo. Però, perché?",
		"Cosa ci trovano le falene, nelle candele? Dopo!",
	},
	["cls.hunter.lowhp.w36.wits.021"] = {
		"Toh. Dentro è sceso il silenzio, come allo stagno quando se ne vanno le anatre.",
		"Qualcuno ha messo il coperchio al baccano. Quasi mi sento mirare.",
		"Che calma. Che strano.",
	},
	["cls.hunter.lowhp.w36.wits.022"] = {
		"smette di avere fretta tutto d'un tratto, come l'acqua quando arriva al lago.",
		"si calma nel bel mezzo, come fa a volte il cervo, che si ferma e guarda.",
		"si calma, e la cosa mette in allarme.",
	},
	["cls.hunter.lowhp.w36.wits.023"] = {
		"Avevo freddo. Adesso ho la rabbia, ed è come sedersi accanto alla stufa.",
		"La rabbia si è accesa. Mettici su l'acqua.",
		"Rabbia. Calduccio. Ci voleva.",
	},
	["cls.hunter.lowhp.w36.wits.024"] = {
		"si scalda a poco a poco, come una pietra messa accanto al bivacco.",
		"butta sul fuoco un altro rancore.",
	},
	["cls.hunter.lowhp.w36.wits.025"] = {
		"Buona, paura. È solo un sacco su una staccionata. Un sacco grosso e cattivo.",
		"Su, su. Nessuno ti vende. Ferma lì.",
		"Oooh. Buona, buona.",
	},
	["cls.hunter.lowhp.w36.wits.026"] = {
		"borbotta basso, sempre uguale, come si parla a un puledro con una brutta idea.",
		"schiocca piano la lingua, e dentro qualcosa pare smettere di scalciare.",
		"dice oooh, e non al nemico.",
	},
	["cls.hunter.lowhp.w36.wits.027"] = {
		"Con un cavallo spaventato non si tira: gli si dà un compito. Paura, guarda a sinistra.",
		"La paura va tenuta occupata. Tieni, badami al lato sinistro.",
	},
	["cls.hunter.lowhp.w36.wits.028"] = {
		"Mi resta un piano solo. È il primo che avevo scartato.",
		"In fondo al sacco c'è l'ultimo piano, quello bucato. Meglio usarlo in fretta.",
		"Piano pessimo. Piano unico. Via.",
	},
	["cls.hunter.lowhp.w36.wits.029"] = {
		"ha la faccia di chi sta per passare il fiume sul tronco peggiore dei due.",
		"si decide per un piano, e si vede che lo preferirebbe di qualcun altro.",
	},
	["cls.hunter.lowhp.w36.wits.030"] = {
		"Dirò che ne studiavo le abitudini. Finora ho scoperto che picchia.",
		"Questo è studio. Sto imparando molto.",
	},
	["cls.hunter.lowhp.w36.wits.031"] = {
		"A chi vanno i miei stivali? Non conosco nessuno con piedi così testardi.",
		"Chi si prende gli stivali sappia del sinistro: la strada la vuole decidere lui.",
		"I miei stivali non si toccano.",
	},
	["cls.hunter.lowhp.w36.wits.032"] = {
		"Mi gioco il culetto della pagnotta che reggo un altro colpo. E io quel culetto lo voglio.",
		"Chi perde lava la pentola. Io quella pentola la detesto.",
	},
	["cls.hunter.lowhp.w36.wits.033"] = {
		"La fortuna è una gatta randagia: la chiami e si siede un passo più in là. E io non la chiamo.",
		"Mai fissare la fortuna, che scappa. Mettile giù un piattino e voltati.",
	},
	["cls.hunter.lowhp.w36.wits.034"] = {
		"Se cado, chi la sopporta, la bestia? Ha le sue abitudini, e non le ho mai scritte.",
		"I vizi della bestia li so solo io. Mi tocca restare a spiegarli.",
	},
	["cls.hunter.lowhp.w36.wits.035"] = {
		"Non vorrei che la bestia pensasse male di me. Peggio di così, intendo.",
		"Su tutto questo la bestia avrà un parere. Vorrei campare abbastanza da scoprirlo.",
	},
	["cls.hunter.lowhp.w36.wits.036"] = {
		"La bestia non ha mai sentito parlare di svantaggio. Ne vorrei un cucchiaio anch'io.",
		"Nessuna bestia fa i conti mentre si batte. Copia dalla bestia.",
	},
	["cls.hunter.lowhp.w36.wits.037"] = {
		"Alla bestia devo una cena come si deve. Non si lasciano debiti così.",
		"A chi tocca mangiare prima, a me o alla bestia? A me, dico io. Resto su e ne discuto.",
	},
	["cls.hunter.lowhp.w36.wits.038"] = {
		"cerca con gli occhi prima la bestia, poi la via d'uscita.",
		"si preoccupa prima della bestia, poi delle proprie costole.",
	},
	["cls.hunter.lowhp.w36.wits.039"] = {
		"Due teste e un piano solo. Spero che ce l'abbia la bestia.",
		"Uno dei due dovrebbe avere giudizio. Io contavo sulla bestia.",
		"Bestia, il cervello mettilo tu.",
	},
	["cls.hunter.lowhp.w36.wits.040"] = {
		"sbatte le palpebre verso il nemico, come un gufo svegliato per chiedergli un favore.",
		"fissa come fissa un gufo a cui hanno rotto il sonno: nessuna minaccia, solo rimprovero.",
		"guarda il nemico con occhi da gufo.",
	},
	["cls.hunter.lowhp.w36.wits.041"] = {
		"litiga sottovoce, perde, e resta lo stesso.",
		"bisticcia da sé, e il fiato manca a tutt'e due le parti.",
	},
	["cls.hunter.lowhp.w36.wits.042"] = {
		"guarda a sinistra, guarda a destra, e sceglie una terza cosa.",
		"getta occhiate qua e là, come un topo mentre vuotano il granaio.",
		"cerca una fessura, come fa l'acqua.",
	},
	["cls.hunter.lowhp.w36.wits.043"] = {
		"fa una risata rauca, e a spaventarsi è solo chi l'ha fatta.",
		"ride, si sente ridere, e smette.",
	},
	["cls.hunter.lowhp.w36.wits.044"] = {
		"non si stacca, come la patella quando sente il coltello.",
		"non molla, come una zecca, e più o meno con la stessa grazia.",
		"resta. Pare che dia fastidio a tutti.",
	},
	["cls.hunter.lowhp.w36.wits.045"] = {
		"ripete sottovoce i nomi dei nodi, uno dopo l'altro, finché il fiato non si mette al passo.",
		"mormora gassa, parlato, nodo piano, come altri mormorano preghiere.",
	},
	["cls.hunter.pet_call.w36.come.001"] = {
		"Ci guardiamo. Abbasso gli occhi prima io, e molte cose sono già decise.",
		"Chi distoglie lo sguardo per primo porta lo zaino. Ecco, appunto: io.",
		"Gara di sguardi. Ha vinto. Io nemmeno sapevo che si giocasse.",
	},
	["cls.hunter.pet_call.w36.come.002"] = {
		"Insieme alla bestia è arrivata mezza terra dei dintorni, e la metà migliore ora ce l'ho addosso io.",
		"Terra di là, terra di qua. Siamo in tinta.",
		"La sua polvere adesso è la mia.",
	},
	["cls.hunter.pet_call.w36.come.003"] = {
		"Questa manica l'avevo appena pulita. Una strusciata, e ci leggo sopra tutti i posti dov'è stata la bestia.",
		"Vestiti puliti: una storia breve.",
	},
	["cls.hunter.pet_call.w36.come.004"] = {
		"Ha un seme attaccato addosso. Qualche pianta ha appena assunto la mia bestia come carrettiere.",
		"Porta in giro semi gratis. Io per certi trasporti mi faccio pagare.",
		"Un seme a bordo. Viaggia a scrocco.",
	},
	["cls.hunter.pet_call.w36.come.005"] = {
		"Pesce. Sa di pesce. Io ho delle domande, la bestia nessuna intenzione di rispondere.",
		"Pesce vecchio, stoppa bagnata, un che di dolce. Stavo meglio prima di fare l'elenco.",
		"Quell'odore. No, spiegamelo da lì.",
	},
	["cls.hunter.pet_call.w36.come.006"] = {
		"Con un odore così accanto, chiunque abbia un naso sa già che arrivo. Addio sorprese.",
		"Chi ha un naso è avvisato.",
	},
	["cls.hunter.pet_call.w36.come.007"] = {
		"Momento pessimo. È sempre un momento pessimo: così so che la bestia è la mia.",
		"Un momento peggiore non c'era? Non rispondere.",
		"Che tempismo. Orrendo, ma che tempismo.",
	},
	["cls.hunter.pet_call.w36.come.008"] = {
		"{pet} ha il dono di comparire proprio mentre mi sto grattando.",
		"Era solo una grattata, {pet}. Non hai visto niente.",
	},
	["cls.hunter.pet_call.w36.come.009"] = {
		"Una pausa, un mezzo giro, uno sguardo lungo al nulla. Ha studiato con gli attori.",
		"Mancava solo il sipario.",
	},
	["cls.hunter.pet_call.w36.come.010"] = {
		"Prima di vederla l'ho sentita, la bestia, e quel rumore lo conosco: è roba che cade.",
		"Prima il rumore, poi la bestia, poi il conto.",
		"Qualcosa è caduto. Allora è qui.",
	},
	["cls.hunter.pet_call.w36.come.011"] = {
		"Uno struscio, un tonfo, poi un silenzio furbo. Guarda che il silenzio furbo si sente.",
		"Niente fa più rumore di quell'animale quando cerca di non farne.",
		"Smettila di far piano. Si sente.",
	},
	["cls.hunter.pet_call.w36.come.012"] = {
		"Ha un verso apposta per quando arriva. Ho provato a rifarlo, lontano da tutti. Meglio così.",
		"Quel verso lo riconoscerei in mezzo a un mercato.",
	},
	["cls.hunter.pet_call.w36.come.013"] = {
		"Un'occhiata in giro. La sentenza non è tenera.",
		"Non ti piace, qui? Nemmeno a me. Solo che io non posso farlo vedere come fai tu.",
		"Non fare quel verso. Magari qualcuno ci è affezionato, a questo posto.",
	},
	["cls.hunter.pet_call.w36.come.014"] = {
		"{pet} esamina il punto che ho scelto e si sposta due passi più in là. Si sta meglio, ed è questo che brucia.",
		"Due passi più in là, dice {pet}. E ha ragione.",
	},
	["cls.hunter.pet_call.w36.come.015"] = {
		"Prima fa il giro dei bordi, piano, come faccio io con una camera d'affitto.",
		"Prima il posto. Poi, forse, io.",
	},
	["cls.hunter.pet_call.w36.come.016"] = {
		"Stai masticando. Che cosa mastichi? Io non ti ho dato niente.",
		"Arriva masticando. Ho contato le mie cinghie: ne manca una.",
		"O inghiotti o sputi. Non in mano a me.",
	},
	["cls.hunter.pet_call.w36.come.017"] = {
		"Mi ha messo qualcosa davanti. Un regalo, credo. Prima era vivo, oppure era un cappello.",
		"Per me? Che pensiero gentile. Che cos'è?",
		"È un regalo. Di che cosa, meglio non chiedere.",
	},
	["cls.hunter.pet_call.w36.come.018"] = {
		"Quella era una fibbia. Lo so perché so di chi era.",
		"Addio alla cinghia buona. Vita breve, ma utile.",
		"Si è mangiata la fibbia. Figurarsi.",
	},
	["cls.hunter.pet_call.w36.come.019"] = {
		"Tutto come previsto. Avrei solo gradito che lo dicessero anche a me.",
		"Certo che doveva spuntare proprio da lì. A cose fatte, l'ho sempre voluto io.",
		"Idea mia. Tutta. Anche lo schianto.",
	},
	["cls.hunter.pet_call.w36.come.020"] = {
		"Alzo una mano, da gran comandante, e la bestia compare. Stavo solo scacciando una mosca.",
		"Che gesto. Era solo per una mosca.",
	},
	["cls.hunter.pet_call.w36.come.021"] = {
		"Un attimo fa qui c'era spazio. Me lo ricordo bene, lo spazio.",
		"Come fa un animale solo a stare da tutte le parti?",
		"Fatti più in là. Di più. Ci devo stare anch'io.",
	},
	["cls.hunter.pet_call.w36.come.022"] = {
		"Non so come, ma sono {g:finito|finita} sul bordo del posto che era mio.",
		"C'ero prima io. Non si direbbe.",
	},
	["cls.hunter.pet_call.w36.come.023"] = {
		"La gente vede qualcosa che potrebbe mangiarsela. Io vedo qualcosa che ha paura dei secchi.",
		"I viandanti si fanno da parte. Se sapessero la storia del secchio.",
		"Terrore dei viandanti. Teme i secchi.",
	},
	["cls.hunter.pet_call.w36.come.024"] = {
		"Morde? chiedono sempre. Tutto morde. Chiedete se ne ha voglia.",
		"Mi chiederanno se morde. Risponderò che dipende dalle loro maniere.",
		"Morde? No. Ci riflette.",
	},
	["cls.hunter.pet_call.w36.come.025"] = {
		"Una madre tirerebbe indietro il figlio. Il figlio vorrebbe avvicinarsi. Io sto col figlio.",
		"I bambini capiscono subito. I grandi misurano la bocca.",
	},
	["cls.hunter.pet_call.w36.come.026"] = {
		"Addio alla via breve. La via breve ha una scala a pioli.",
		"Piano nuovo: niente scale a pioli, niente barchette, niente locande che tengono alla quiete.",
		"Dal piano togliamo la scala a pioli.",
	},
	["cls.hunter.pet_call.w36.come.027"] = {
		"Due cene da trovare, e la mia viene dopo.",
		"Tutto quello che avevo in mente adesso va fatto con qualcosa che mi si appoggia addosso.",
	},
	["cls.hunter.pet_call.w36.come.028"] = {
		"Avevo un percorso. Adesso ha le soste.",
		"Ci fermeremo dove c'è un odore interessante. Cioè dappertutto.",
	},
	["cls.hunter.pet_call.w36.come.029"] = {
		"Curioso come sto {g:dritto|dritta}, adesso. Di mio non è cambiato niente, solo chi mi guarda.",
		"In questo momento andrei incontro a un gigante. Ed è proprio questo il guaio.",
		"Attenzione. Coraggio e stupidità abitano porta a porta.",
	},
	["cls.hunter.pet_call.w36.come.030"] = {
		"Un minuto fa sulla cengia marcia ci sarei {g:salito|salita}. Adesso c'è chi mi verrebbe dietro.",
		"Mi imita. Comincia dalle idee peggiori.",
	},
	["cls.hunter.pet_call.w36.come.031"] = {
		"{pet}! Meno male. Ero all'ultima delle mie cattive idee.",
		"Quello che mi preoccupava, {pet}, adesso può preoccuparsi di te.",
		"{pet}. E lo stomaco si snoda, quel vigliacco.",
	},
	["cls.hunter.pet_call.w36.come.032"] = {
		"{pet} arriva piano, guarda la bisaccia e poi me, perché io colga il nesso.",
		"Lo so, {pet}. Prima il cibo, poi le scuse.",
	},
	["cls.hunter.pet_call.w36.come.033"] = {
		"{pet} arriva come se ci fosse la musica.",
		"Qualunque cosa ti metta tanta allegria, {pet}, tienine un po' per dopo.",
		"Piano con l'entusiasmo, {pet}. Di ginocchia ne ho un paio solo.",
	},
	["cls.hunter.pet_call.w36.come.034"] = {
		"Un animale decide di starmi vicino. Lo trovo ancora strano, e me lo tengo per me.",
		"Potrebbe stare dovunque. Sta qui.",
		"Perché resti non l'ho mai capito. E mi guardo bene dal chiederlo.",
	},
	["cls.hunter.pet_call.w36.come.035"] = {
		"Dicono i battitori che una bestia ti saluta con la faccia dell'ultima cosa che ha visto. Questa ha visto un sasso.",
		"A giudicare dalla faccia, l'ultima cosa che ha guardato era un sasso.",
	},
	["cls.hunter.pet_call.w36.come.036"] = {
		"Ho avuto la sua attenzione per un istante intero. Poi è passata una falena.",
		"Ha salutato me, poi una falena, poi il posto dov'era la falena.",
		"Ciao. Ah. Hai visto una falena.",
	},
	["cls.hunter.pet_call.w36.greet.001"] = {
		"Che cosa vede, quando mi guarda? Chi porta la cena, spero, e non la cena.",
		"Darei una moneta d'argento per sapere che cosa sono, in quella testa.",
		"Capo, dispensa, o quella cosa con la borsa?",
	},
	["cls.hunter.pet_call.w36.greet.002"] = {
		"Mai fissare dritto una bestia. Si guarda un po' di lato, come un ospite educato. Presentazioni fatte.",
		"Un'occhiata di sbieco per uno. Le buone maniere sono salve.",
	},
	["cls.hunter.pet_call.w36.greet.003"] = {
		"{pet} mi guarda le mani, poi la faccia, poi le mani. Controlla che dicano la stessa cosa.",
		"Mani aperte, {pet}. Dentro non c'è niente. Guarda quanto vuoi.",
		"Ho le mani vuote. Controlla pure.",
	},
	["cls.hunter.pet_call.w36.greet.004"] = {
		"Ormai ho addosso lo stesso odore. In qualunque taverna mi lasceranno una panca intera.",
		"Abbiamo lo stesso odore. Un pensiero in meno: non lo sento più.",
		"Chi dei due puzza? Difficile dirlo.",
	},
	["cls.hunter.pet_call.w36.greet.005"] = {
		"Mi si appoggia come ci si appoggia a uno steccato.",
		"Per la mia bestia sono un palo: utile, piantato bene, buono per appoggiarsi.",
		"Serviva un muro. Ho avuto il posto.",
	},
	["cls.hunter.pet_call.w36.greet.006"] = {
		"Nessun saluto. Mi guarda come guarderebbe un mantello appeso a un chiodo.",
		"Ci sono porte che mi hanno accolto con più calore.",
	},
	["cls.hunter.pet_call.w36.greet.007"] = {
		"Mi si è messa sul piede, la bestia. Non accanto: sopra. A quanto pare è un cuscino.",
		"Quello è il mio piede. No, no, resta. Ne ho due.",
	},
	["cls.hunter.pet_call.w36.greet.008"] = {
		"Primo ordine: resta. E resta, sì, nel senso che è sempre a questo mondo.",
		"Ho detto resta. Deve aver capito: se ti va.",
		"Resta. No. Resta. Quello è seguirmi. Resta.",
	},
	["cls.hunter.pet_call.w36.greet.009"] = {
		"Indico. Guarda il dito con grande interesse. È un bel dito, in effetti.",
		"Là. No, non il dito. Dove va il dito.",
		"L'ordine non è il dito.",
	},
	["cls.hunter.pet_call.w36.greet.010"] = {
		"Volevo cominciare con: a cuccia. Poi ho guardato bene chi avevo davanti e ho detto: aspetta.",
		"Ma può sedersi? Si piega, da quella parte?",
	},
	["cls.hunter.pet_call.w36.greet.011"] = {
		"Io do un ordine, la bestia fa quello che stava già per fare. Soddisfazione generale.",
		"Il trucco è ordinare quello che sta già facendo. Respira! Perfetto.",
		"Fa' esattamente così. Visto? Ubbidienza.",
	},
	["cls.hunter.pet_call.w36.greet.012"] = {
		"Davanti, dietro, i fianchi, sotto se me lo lascia fare. Non me lo lascia fare.",
		"Resta lì. Non sono carezze, cerco i buchi.",
		"Girati. Tutto il giro. Questo è nuovo?",
	},
	["cls.hunter.pet_call.w36.greet.013"] = {
		"Cerco graffi da cima a fondo e ne trovo due. Sulle mie nocche.",
		"La bestia: intera. Io: schegge.",
	},
	["cls.hunter.pet_call.w36.greet.014"] = {
		"Conto i pezzi. La somma torna, anche se uno dei pezzi ha avuto da ridire.",
		"I pezzi ci sono tutti. Uno mi ha dato uno schiaffo.",
	},
	["cls.hunter.pet_call.w36.greet.015"] = {
		"Smettila di sorridere. Dovresti incutere timore.",
		"Sento che la faccia sta facendo qualcosa. Su, contegno. Contegno.",
		"La mia faccia severa. È durata fino a poco fa.",
	},
	["cls.hunter.pet_call.w36.greet.016"] = {
		"Non sapevo di avere la fronte aggrottata, finché non è arrivata la bestia a stirarmela.",
		"Ah, era un broncio. Adesso non c'è più.",
	},
	["cls.hunter.pet_call.w36.greet.017"] = {
		"C'è una parola che uso solo con {pet}. Non è una parola vera. Negherei sotto giuramento.",
		"Come ho appena chiamato {pet} resta fra noi due.",
		"Ciao, orribile fagottino mio.",
	},
	["cls.hunter.pet_call.w36.greet.018"] = {
		"Quando parlo alla bestia la voce mi sale, sottile sottile. Me ne accorgo e non trovo la discesa.",
		"Chi è che parla come una balia? Ah. Io.",
	},
	["cls.hunter.pet_call.w36.greet.019"] = {
		"Con la gente dico tre parole e mi pento di due. Con la bestia non la finisco più.",
		"Senti quanto chiacchiero. Ci fosse una persona, starei a guardarmi gli stivali.",
	},
	["cls.hunter.pet_call.w36.greet.020"] = {
		"Dicono che non sia una gran bellezza. Io guardo e riguardo, e non capisco di che parlano.",
		"Che meraviglia di bestia. Non accetto obiezioni.",
	},
	["cls.hunter.pet_call.w36.greet.021"] = {
		"Regole. Non si mangiano i clienti. Non si mangia il mio pranzo. Non si mangia chi può ancora protestare.",
		"Regola uno: non rincorrere chi è più veloce. Due: non rincorrere chi è più grosso. La tre non la ricordo, ma vale.",
		"Queste erano le regole. Tu guardavi uno scarabeo.",
	},
	["cls.hunter.pet_call.w36.greet.022"] = {
		"Se dico scappa, scappa. Non voltarti a vedere se corro anch'io. Corro anch'io.",
		"Chi scappa per primo scappa. Niente complimenti.",
	},
	["cls.hunter.pet_call.w36.greet.023"] = {
		"{pet}, per cominciare: io do da mangiare a te, tu non mangi me. Il resto si vedrà.",
		"Non mangiarmi, {pet}. E non farti mangiare.",
	},
	["cls.hunter.pet_call.w36.greet.024"] = {
		"Con la bestia vicina le mani mi si fanno lente. I gesti bruschi li lascio ad altri.",
		"Mani lente, voce bassa. La versione migliore di me.",
	},
	["cls.hunter.pet_call.w36.greet.025"] = {
		"Se c'è un guaio nei paraggi, {pet}, va' a presentarti.",
		"Se qualcosa mi viene addosso, {pet}, sii scortese.",
		"{pet}, fatti grande.",
	},
	["cls.hunter.pet_call.w36.greet.026"] = {
		"{pet} sta bene. Peso giusto, respiro lento, niente da chiedermi. Mi sento in congedo.",
		"A {pet} non serve niente. Io offro lo stesso.",
	},
	["cls.hunter.pet_call.w36.greet.027"] = {
		"Permettete. {pet}, che ha il buonsenso. E io, che ho l'arma.",
		"Presentazioni, in ordine d'importanza. {pet}. Poi io.",
	},
	["cls.hunter.pet_call.w36.greet.028"] = {
		"Dico {pet} a voce alta una volta, giusto per vedere chi si gira.",
		"{pet}. Bel nome. Un giorno o l'altro magari risponde pure.",
		"Sa il suo nome. Sa anche quando conviene non saperlo.",
	},
	["cls.hunter.pet_call.w36.greet.029"] = {
		"Fra {pet} e me niente saluti. Si salutano gli ospiti.",
		"Io non alzo gli occhi, {pet} non si affretta.",
		"{pet}? Mm. Sì. Stai lì e basta.",
	},
	["cls.hunter.pet_call.w36.greet.030"] = {
		"C'è chi guarderebbe questa bestia facendo il conto dei pezzi. So farlo anch'io, quel conto. Preferisco di no.",
		"Respira. Allora non è in vendita.",
	},
	["cls.hunter.pet_call.w36.greet.031"] = {
		"Adesso ho un pubblico, e guarda sempre con molta attenzione il punto dove ho sbagliato.",
		"Non guardarmi mentre miro, per favore. Poi mi tocca dare spiegazioni.",
		"Un pubblico. Splendido. Sbaglierò di meno.",
	},
	["cls.hunter.pet_call.w36.habit.001"] = {
		"Prova a spiegare una porta a una bestia: un muro che cambia idea se hai la chiave.",
		"La gente chiude le porte e poi si mette a bussare. Una bestia penserà che stiamo poco bene.",
		"Le porte, {pet}. Non le capisco neanch'io.",
	},
	["cls.hunter.pet_call.w36.habit.002"] = {
		"Do via dei dischetti di metallo e mi danno da mangiare. Per una bestia dev'essere il mio trucco migliore.",
		"Le monete non si mangiano. Una bestia ci arriva prima di noi.",
	},
	["cls.hunter.pet_call.w36.habit.003"] = {
		"Trenta persone, un bancone, e nessuno morde nessuno. La fila, vista da una bestia, dev'essere un mistero.",
		"La fila, {pet}, come te la spiego?",
		"Per una bestia, chi sta in fila semplicemente non ha abbastanza fame.",
	},
	["cls.hunter.pet_call.w36.habit.004"] = {
		"Chi va davanti? Chi sa la strada. Il che non risolve niente.",
		"Prima tu. No, figurati, prima tu. Qui mettiamo radici.",
		"Vai, passa tu. Tanto la spunti comunque.",
	},
	["cls.hunter.pet_call.w36.habit.005"] = {
		"A una bestia puoi dire tutto, e il bello è che non ti torna indietro neanche un consiglio.",
		"Non parlo da {g:solo|sola}. Parlo con te. C'è differenza.",
		"Nessuno ascolta meglio. O forse non ascolta affatto.",
	},
	["cls.hunter.pet_call.w36.habit.006"] = {
		"Cucino, rammendo, porto, pago. La bestia si presenta, e tutti ammirano la bestia.",
		"Le faccende sono divise: le faccio io.",
	},
	["cls.hunter.pet_call.w36.habit.007"] = {
		"Due opinioni e una strada sola. Qualcuno dovrà fare finta.",
		"Tu vuoi andare di là. Io volevo andare di qua. Volevo, appunto.",
	},
	["cls.hunter.pet_call.w36.habit.008"] = {
		"Cominci a sgridare una bestia e dopo un po' sei tu che chiedi scusa. Non capiterà solo a me.",
		"Avevo pronta una ramanzina intera. Poi ho incrociato il tuo sguardo.",
		"Severità, ci vuole. Severità. Ecco, già finita.",
	},
	["cls.hunter.pet_call.w36.habit.009"] = {
		"Chissà che cosa pensa degli stivali. Chiudo i piedi in due scatole e poi mi lamento dei piedi.",
		"Io fibbie, lacci, bottoni. La bestia è nata già vestita.",
	},
	["cls.hunter.pet_call.w36.habit.010"] = {
		"Ho provato a discutere di chi porta la sacca. Uno sguardo, e me la sono rimessa in spalla io.",
		"Per carità, non disturbarti per la sacca.",
	},
	["cls.hunter.pet_call.w36.habit.011"] = {
		"Le regole: non si elemosina, non si ruba, non si fissa. L'ultima vale anche per me.",
		"Una regola sola: quello che mi cade è tuo. Anche se lo faccio cadere apposta.",
	},
	["cls.hunter.pet_call.w36.habit.012"] = {
		"Le tue parole non le so. Quel verso vuol dire sì, o fame, o giù le mani dalla mia roba.",
		"Era un sì? Facciamo che era un sì.",
		"Un verso vuol dire fame. Quello l'ho imparato.",
	},
	["cls.hunter.pet_call.w36.habit.013"] = {
		"Poso il cibo e mi allontano. La bestia finge di non aver visto né il cibo né me.",
		"Mangia. Io guardo da un'altra parte.",
		"Mentre mangi non ti fisso. Darebbe fastidio anche a me.",
	},
	["cls.hunter.pet_call.w36.habit.014"] = {
		"Per dormire, al momento: tu di là, io di qua, e nessuno che dorma davvero.",
		"Dormi pure laggiù. Io di qua ti ascolto mentre non dormi.",
		"Per ora si dorme senza darsi le spalle.",
	},
	["cls.hunter.pet_call.w36.habit.015"] = {
		"Per dormire il sistema è semplice: alla bestia il lato caldo, a me quello che avanza.",
		"La mia coperta. La nostra coperta. La tua coperta.",
	},
	["cls.hunter.pet_call.w36.habit.016"] = {
		"Conosce vieni, resta e lascia stare. Per la bestia sono tre pareri.",
		"I miei ordini li sa tutti. Sa anche quali dimentico.",
		"Hai sentito, {pet}. So benissimo che hai sentito.",
	},
	["cls.hunter.pet_call.w36.habit.017"] = {
		"Mangia cose che io non scavalcherei nemmeno, e poi davanti alla mia cucina esita.",
		"Se la bestia rifiuta il mio stufato, capisco l'antifona e mangio pane.",
		"Nemmeno tu lo vuoi, il mio stufato?",
	},
	["cls.hunter.pet_call.w36.habit.018"] = {
		"Indico una direzione. {pet} guarda di là, poi guarda me, con una certa pietà. Ne indico un'altra.",
		"La bestia mi corregge. Con garbo, finora.",
		"Se la bestia non si muove, per prima cosa riesamino la mia idea.",
	},
	["cls.hunter.pet_call.w36.habit.019"] = {
		"Sul posto dove fermarci non andiamo mai d'accordo. A me piace la vista, alla bestia va' a sapere.",
		"Solita discussione, solita fine: ci si ferma dove dici tu.",
		"E va bene, si riposa dove vuoi tu. Come sempre.",
	},
	["cls.hunter.pet_call.w36.habit.020"] = {
		"Una volta spiegavo alla bestia tutto il piano. Adesso dico solo la parte in cui si mangia.",
		"Ti dico tutto il piano, {pet}, o solo la parte del cibo?",
	},
	["cls.hunter.pet_call.w36.habit.021"] = {
		"Mi blocco ad ascoltare nel bel mezzo di una frase. So benissimo da chi l'ho preso.",
		"Mangio più in fretta di prima. Indovina perché.",
		"Adesso fisso la gente che parla. L'ho preso da te.",
	},
	["cls.hunter.pet_call.w36.habit.022"] = {
		"La bestia ha imparato ad aspettare il mio tiro, io a guardare prima dov'è. Una delle due cose era urgente.",
		"Una volta ci intralciavamo. Adesso è una tecnica.",
		"Ci stiamo sempre fra i piedi. Ma con mestiere.",
	},
	["cls.hunter.pet_call.w36.habit.023"] = {
		"I suoi bronci li conosco per nome: quello della cena, quello del bagno, quello in cui avevo torto io.",
		"I tuoi bronci li distinguo anche al buio.",
		"{pet} ha tre silenzi diversi. Me li sono meritati tutti.",
	},
	["cls.hunter.pet_call.w36.habit.024"] = {
		"So come divento io a saltare un pasto solo. E a ricordarsene toccherebbe a me.",
		"Avevo un compito solo: la cena.",
	},
	["cls.hunter.pet_call.w36.habit.025"] = {
		"Darei un ordine, ma con quella fame non mi ascolterei neanch'io.",
		"Tieni pure il broncio. Hai ragione tu.",
		"Non chiedo niente finché quella ciotola non è vuota.",
	},
	["cls.hunter.pet_call.w36.habit.026"] = {
		"Niente liti, niente suppliche, niente rancori. Sembriamo due vicini con una buona siepe in mezzo.",
		"Pace, {pet}. Vediamo quanto riesco a farla durare.",
	},
	["cls.hunter.pet_call.w36.habit.027"] = {
		"Mangia finché ne ha abbastanza, e poi smette. A me, a tavola, non è mai riuscito.",
		"È sazia e si ferma. Io avrei fatto il bis.",
	},
	["cls.hunter.pet_call.w36.habit.028"] = {
		"Questa bestia se la passa meglio di me, e con i miei soldi.",
		"Qui c'è chi fa la bella vita, {pet}, e c'è chi paga.",
		"Il tuo buonumore mi è costato la cena. Ne valeva la pena.",
	},
	["cls.hunter.pet_call.w36.habit.029"] = {
		"Allegra, e si comporta pure bene, questa bestia. Lo racconterò quando dovrò giustificare le altre volte.",
		"Fai proprio così quando ci guardano.",
		"Maniere perfette. Non dura: me le godo.",
	},
	["cls.hunter.pet_call.w36.tie.001"] = {
		"Sulla carta comando io. La bestia non sa leggere, e quindi non è al corrente.",
		"Io do gli ordini, la bestia ci riflette su.",
		"Chi comanda fra noi due? No, non rispondere.",
	},
	["cls.hunter.pet_call.w36.tie.002"] = {
		"Porto da mangiare, pulisco e non vedo una mancia. Altro che comandare: tengo locanda.",
		"Comandare, io? Io sono la cucina.",
	},
	["cls.hunter.pet_call.w36.tie.003"] = {
		"Parti giuste: metà a te, metà a me, e poi quello che non faccio in tempo a finire.",
		"Parti uguali, {pet}. La più uguale sceglila tu.",
	},
	["cls.hunter.pet_call.w36.tie.004"] = {
		"Compri da mangiare per una bestia e il bottegaio ti chiede quanti siete in casa.",
		"A tavola la bestia costa più di me. Però rende anche di più.",
		"A vestirsi non spende niente. A mangiare si rifà.",
	},
	["cls.hunter.pet_call.w36.tie.005"] = {
		"Come si chiede scusa a una bestia? Piano, un po' di sbieco, e con qualcosa da mangiare.",
		"Scusami. Con del cibo in mano mi verrebbe meglio.",
		"Se non si mangiano, per una bestia non sono scuse.",
	},
	["cls.hunter.pet_call.w36.tie.006"] = {
		"A una bestia devo tre cose: il cibo, un avviso per tempo, e non scappare per {g:primo|prima}.",
		"Parola mia, {pet}: non sarò io a scappare per {g:primo|prima}.",
		"Promesse non ne chiedi mai. Eccotene una.",
	},
	["cls.hunter.pet_call.w36.tie.007"] = {
		"La gente ha da ridire sulle sue maniere. La bestia, sulle loro, non ha mai detto niente.",
		"Fra noi due, chi ha meno garbo sono io.",
	},
	["cls.hunter.pet_call.w36.tie.008"] = {
		"Un mulo porta i bagagli. Una gallina paga in uova. Io ho voluto complicarmi la vita.",
		"C'è chi tiene un canarino: canta, mangia semi, sta su una mensola. Cerco di non pensarci.",
		"Chi ha soltanto galline non sa la fortuna che ha.",
	},
	["cls.hunter.pet_call.w36.tie.009"] = {
		"Una bestia non apre i barattoli, io non sento arrivare i guai. Messi insieme, facciamo una creatura capace.",
		"I bottoni sono affar mio. Il buio è affar tuo.",
		"Quello che a me riesce male, tu lo fai quasi dormendo.",
	},
	["cls.hunter.pet_call.w36.tie.010"] = {
		"A come potrebbe finire non penso. L'ho fatto una volta, e mi è bastata.",
		"Non azzardarti ad andartene prima di me. Ecco, l'ho pensato. Ora basta.",
		"Questo pensiero non lo finisco. Vieni qui.",
	},
	["cls.hunter.pet_call.w36.tie.011"] = {
		"Quando la bestia si comporta bene, sta con me. Quando no, io sono qui di passaggio.",
		"Se riga dritto è merito mio. Se no, mai vista quella bestia.",
	},
	["cls.hunter.pet_call.w36.tie.012"] = {
		"Per una bestia sarò un odore con una voce attaccata. Mi hanno detto di peggio.",
		"Di che cosa so, per te? Anzi, lasciamo stare.",
	},
	["cls.hunter.pet_call.w36.tie.013"] = {
		"Alla bestia un nome l'ho dato io. Lei ne avrà dato uno a me, e non credo che mi lusinghi.",
		"E tu, {pet}, dentro la testa, come mi chiami?",
	},
	["cls.hunter.pet_call.w36.tie.014"] = {
		"Se i guai vogliono uno di noi, meglio me. Spero solo che la bestia non la pensi allo stesso modo.",
		"Niente imprese. Le sciocchezze, qui, sono compito mio.",
	},
	["cls.hunter.pet_call.w36.tie.015"] = {
		"Fra me e la bestia non c'è fune. Ogni tanto lo guardo, quel niente che ci tiene insieme.",
		"Né fune né catena. Eppure guarda chi c'è.",
	},
	["cls.hunter.pet_call.w36.tie.016"] = {
		"C'è chi pagherebbe per vedere una bestia battersi per gioco. Si tenga i soldi, e anche il gioco.",
		"Niente scommesse, niente numeri, niente balli. Hai la mia parola.",
	},
	["cls.hunter.pet_call.w36.tie.017"] = {
		"Con una bestia non passi ore a chiederti che cosa intendesse dire.",
		"Niente allusioni, niente pettegolezzi, niente convenevoli. Una meraviglia.",
	},
	["cls.hunter.pet_call.w36.tie.018"] = {
		"Se adesso sbaglio strada ci perdiamo in due, e uno dei due si era fidato.",
		"Con te accanto i miei sbagli valgono doppio.",
	},
	["cls.hunter.pet_call.w36.tie.019"] = {
		"E quello sguardo? Ho fatto qualcosa, o sto per farla?",
		"Dimmi la verità, {pet}. È la mia faccia?",
	},
	["cls.hunter.pet_call.w36.tie.020"] = {
		"Un po' di paura me la fa. Credo sia la dose giusta, e credo che la bestia la conosca.",
		"Un filo di paura ci mantiene educati. A me come a te.",
	},
	["cls.hunter.pet_call.w36.tie.021"] = {
		"Di mio ho un'arma, una sacca e un cucchiaio. Alla bestia, al massimo, sto accanto.",
		"Roba mia: un cucchiaio. Tu nell'elenco non ci sei.",
	},
	["cls.hunter.pet_call.w36.tie.022"] = {
		"Le mie cattive idee riescono meglio se c'è qualcuno a disapprovarle.",
		"Se va storta, {pet}, l'idea era tua.",
	},
	["cls.hunter.pet_call.w36.tie.023"] = {
		"Ci trattiamo ancora con i guanti. Non può durare, e spero che non duri.",
		"Tanti riguardi tu, tanti riguardi io. Che fatica.",
		"Con {pet} siamo fermi alle buone maniere.",
	},
	["cls.hunter.pet_call.w36.tie.024"] = {
		"Chissà quante cose mettono in allarme una bestia. Cerco di capire quali di quelle sono io.",
		"Che cosa non ti va, {pet}? Gli stivali, la voce, le mani?",
	},
	["cls.hunter.pet_call.w36.tie.025"] = {
		"Che tipo di persona sono, gliel'ho detto. La bestia aspetta di vedere.",
		"Non badare a quello che dico. Guarda quello che faccio. Di solito è meglio.",
	},
	["cls.hunter.pet_call.w36.tie.026"] = {
		"Si ricorda di quella volta che ero {g:sicuro|sicura} della strada. Non me lo rinfaccia. Rallenta e basta.",
		"Quella mia scorciatoia te la ricordi. Si vede.",
		"Una scorciatoia sbagliata, {pet}. Una. Passiamoci sopra.",
	},
	["cls.hunter.pet_call.w36.tie.027"] = {
		"Fra noi nessuno tiene il conto. Meglio così: sarei parecchio indietro.",
		"Te ne devo una. Diverse. Lasciamo perdere.",
		"Siamo pari, {pet}. No? Ecco, mi pareva.",
	},
	["cls.hunter.pet_call.w36.tie.028"] = {
		"Sa dove tengo il cibo buono, quale tasca è finta e che voce faccio quando ho paura.",
		"Sai troppe cose, {pet}. Per fortuna non parli.",
	},
	["cls.hunter.pet_call.w36.tie.029"] = {
		"Mi sorprendo a chiedermi quanto campano le bestie. Poi trovo subito qualcosa da riparare.",
		"Prima o poi. No. Questo pensiero resta fuori.",
		"Quanto tempo abbiamo? Abbastanza. Mangia.",
	},
	["cls.hunter.pet_call.w36.tie.030"] = {
		"Se sparissi io, la bestia se la caverebbe. Se sparisse lei, resterei lì con due cene in mano.",
		"Ormai cucino per due senza accorgermene.",
		"Senza di te, con chi mi lamenterei?",
	},
	["cls.hunter.pet_call.w36.tie.031"] = {
		"Quanto mi è costata, questa bestia? Ogni tanto comincio la somma, e mi fermo sempre sul più bello.",
		"Venderti? Piuttosto mi vendo le ginocchia.",
	},
	["cls.hunter.pet_call.w36.tie.032"] = {
		"Dicono che a stare insieme ci si somiglia. Ho guardato bene {pet}. Ho avuto notizie peggiori.",
		"Se ci stiamo somigliando, {pet}, ci guadagno io.",
		"A chi dice che ci somigliamo, rispondo grazie.",
	},
	["cls.hunter.pet_call.w36.tie.033"] = {
		"Quella che mi guarda è fame, e so benissimo con chi ce l'ha.",
		"Tu hai fame e io vergogna. Cominciamo dalla tua.",
		"Lo so. Mangiare. Lo so.",
	},
	["cls.hunter.pet_call.w36.tie.034"] = {
		"La bestia potrebbe andarsene. A trattenerla c'è solo la stima che ha di me, e sta calando.",
		"Se te ne andassi, {pet}, dovrei darti ragione.",
		"Resta. Ultimamente non me lo merito.",
	},
	["cls.hunter.pet_call.w36.tie.035"] = {
		"Ha mangiato, la bestia, è tranquilla e non vuole niente. Non so dove mettere le mani.",
		"Nessuna lamentela? Proprio nessuna?",
		"Sei in pace. Cercherò di non rovinare tutto.",
	},
	["cls.hunter.pet_call.w36.tie.036"] = {
		"C'è chi vuole farsi adorare. A me basta una bestia che mi sopporti.",
		"Mi sopporti, {pet}. Detto da te è un complimento.",
		"Mi tollera. È già tanto.",
	},
	["cls.hunter.pet_call.w36.tie.037"] = {
		"Con un umore così, alla bestia potrei chiedere qualunque cosa. Meglio che sia una cosa sensata.",
		"Mi seguiresti dappertutto. Vacci piano.",
		"Quanta fiducia, {pet}. Vedrò di meritarla.",
	},
	["cls.hunter.pet_call.w36.tie.038"] = {
		"Vorrei essere {g:contento|contenta} come lo è una bestia: dappertutto, e chi guarda guardi.",
		"Me lo insegni? A stare così bene, dico.",
	},
	["cls.hunter.quest_complete.w36.fee.001"] = {
		"Contro la paga in uova non ho niente. È il resto che mi preoccupa: quanto si rende, su un uovo d'anatra?",
		"L'uovo è una paga onesta. Non si spende due volte, e se ti hanno fregato lo senti dall'odore.",
		"Il guaio delle uova come salario è che prima o poi bisogna passare davanti a una volpe.",
	},
	["cls.hunter.quest_complete.w36.fee.002"] = {
		"Accetto monete, candele, carne secca e calze decenti.",
		"Niente monete? Va bene il pesce affumicato. Lo capiscono tutti, il pesce affumicato.",
		"Pagatemi pure in minestra. La scodella, però, la scelgo io.",
	},
	["cls.hunter.quest_complete.w36.fee.003"] = {
		"scuote vicino all'orecchio una borsa che non c'è, e a giudicare dalla faccia dentro sono quasi tutte cipolle.",
		"alza controluce un uovo invisibile, lo gira una volta e lo trova accettabile.",
	},
	["cls.hunter.quest_complete.w36.fee.004"] = {
		"Il favore di un contadino vale un fienile asciutto. Il favore di un ricco vale una bella storia su un favore.",
		"Meglio un fienile in credito che una borsa piena. Il fienile, per strada, non te lo porta via nessuno.",
	},
	["cls.hunter.quest_complete.w36.fee.005"] = {
		"Gratis una volta è gentilezza. Gratis due volte è la tariffa.",
		"Dai da mangiare a un gabbiano, e hai aperto una locanda. Col lavoro gratis è uguale.",
		"Fai una cosa per niente, e scopri quanti cugini ha la gente.",
	},
	["cls.hunter.quest_complete.w36.fee.006"] = {
		"si tasta le tasche una dopo l'altra, come chi fa il giro del pollaio a contare le galline.",
		"chiude le mani a coppa intorno al niente, con molta cura, come se la paga potesse schiudersi da un momento all'altro.",
	},
	["cls.hunter.quest_complete.w36.fee.007"] = {
		"La mia tariffa? Quanto dareste per far riparare uno steccato, più qualcosina, perché gli steccati non mordono.",
		"Mi faccio pagare come chi aggiusta gli steccati. I denti si contano a parte.",
		"C'è un prezzo per trovarlo, e un altro se, una volta trovato, è di cattivo umore.",
	},
	["cls.hunter.quest_complete.w36.fee.008"] = {
		"Contratto come un cervo attraversa la strada: mi fermo a metà e resto a guardare.",
		"Il silenzio lavora per me dappertutto, tranne quando si parla di soldi. Lì la prima a cedere è la mia lingua.",
		"So non muovermi per mezza giornata. Ma fare la faccia seria davanti a due monete di rame, quello no.",
	},
	["cls.hunter.quest_complete.w36.fee.009"] = {
		"Cinque. No? Allora tre, e vi chiedo anche scusa.",
		"Chiedo sempre meno di quanto stavano per offrirmi. Glielo leggo in faccia, dopo.",
		"La mia ultima offerta? Perché, la vostra qual era?",
	},
	["cls.hunter.quest_complete.w36.fee.010"] = {
		"Chi sa contrattare fa finta di andarsene. Io faccio finta, e poi, per abitudine, me ne vado davvero.",
		"Il trucco è allontanarsi e farsi richiamare. Io mi allontano troppo bene: quando chiamano, sono già oltre la collina.",
	},
	["cls.hunter.quest_complete.w36.fee.011"] = {
		"prova una faccia dura per qualche trattativa futura, e la tiene finché non ci si posa sopra una mosca.",
		"dice un prezzo all'aria, e lo abbassa perché l'aria non risponde.",
		"alza il mento come chi sta per chiedere di più, e non chiede niente.",
	},
	["cls.hunter.quest_complete.w36.fee.012"] = {
		"Una pecora zoppa in fondo a un burrone la trovo. Un cliente che mi deve tre monete d'argento, in una stanza con una porta sola, no.",
		"Nessun essere vivente si nasconde bene come chi ti paga la settimana prossima.",
		"'Al prossimo mercato', dicono. Esiste un'intera specie che vive soltanto al prossimo mercato.",
	},
	["cls.hunter.quest_complete.w36.fee.013"] = {
		"Chi paga in ritardo dimentica un dettaglio: trovare la gente fa parte del mestiere.",
		"Restate pure in debito. Stare davanti a una porta chiusa mi riesce benissimo.",
	},
	["cls.hunter.quest_complete.w36.fee.014"] = {
		"Chi ha poco paga subito, in spiccioli già contati. Sono le case grandi a dover cercare la chiave.",
		"Più grande è il cancello, più a lungo si resta lì davanti con la mano aperta.",
	},
	["cls.hunter.quest_complete.w36.fee.015"] = {
		"distribuisce bene il peso sui due piedi, come chi saprebbe aspettare la borsa più lenta del mondo.",
		"guarda il palmo aperto, gli concede un tempo ragionevole e lo richiude.",
	},
	["cls.hunter.quest_complete.w36.fee.016"] = {
		"I centri si pagano. Gli sbagli li offro io.",
		"Nel prezzo è compreso uno sbaglio. Due, se c'è pubblico.",
	},
	["cls.hunter.quest_complete.w36.hire.001"] = {
		"Metà del mestiere sono gatti. Nessuno ti avverte, dei gatti.",
		"Mi immaginano faccia a faccia coi leoni. Poi mi chiedono di un tigrato che non è rientrato per cena.",
		"Un gatto non si perde mai. Sa benissimo dov'è, e ti ha anche sentito chiamare.",
	},
	["cls.hunter.quest_complete.w36.hire.002"] = {
		"si accovaccia, fa 'micio, micio' al vuoto, e si rialza con grande dignità professionale.",
		"allunga due dita verso il basso, come si fa con un gatto indeciso, e aspetta.",
	},
	["cls.hunter.quest_complete.w36.hire.003"] = {
		"Un rumore nel muro? Topi. Un rumore che smette quando bussi? Topi furbi.",
		"Se gratta, è vivo. Se gocciola, il mestiere che vi serve è un altro.",
		"Nove rumori strani su dieci sono un'imposta che sbatte. Per il decimo vale la pena alzarsi.",
	},
	["cls.hunter.quest_complete.w36.hire.004"] = {
		"Vogliono una scorciatoia. Gliela mostro. La seconda non me l'ha mai chiesta nessuno.",
		"Sono tutti convinti che io conosca un passaggio segreto. Conosco la strada che conoscono loro. Mi lagno meno dei rovi, tutto qui.",
		"Tutti cercano la via più breve. La via più breve cerca le loro caviglie.",
	},
	["cls.hunter.quest_complete.w36.hire.005"] = {
		"borbotta 'rumori strani' a mezza voce, come un fornaio direbbe 'bruciato, tutto quanto'.",
		"elenca sottovoce le bestie che potrebbero corrispondere a qualche vecchia lamentela, e scarta l'orso.",
	},
	["cls.hunter.quest_complete.w36.hire.006"] = {
		"C'è chi mi porta gli escrementi in un fazzoletto e chiede che bestia fosse. Poi rivuole il fazzoletto.",
		"A quale altro mestiere porgono dello sterco in un tovagliolo, chiedendo un parere?",
	},
	["cls.hunter.quest_complete.w36.hire.007"] = {
		"La bocca dice di sì mentre le orecchie stanno ancora arrivando a sentire il resto.",
		"Basta dire 'c'è di mezzo un animale' e ho già accettato. Meglio che non si sappia in giro.",
		"Alla prima parola scatto come una lepre, solo che corro verso il guaio.",
	},
	["cls.hunter.quest_complete.w36.hire.008"] = {
		"'Ah, dimenticavo.' Eccolo, il lavoro vero. Il resto era l'incarto.",
		"Io dico di sì già al 'potresti'. È presto, lo so.",
		"La prossima volta aspetto il 'però', prima di accettare. Arriva sempre.",
	},
	["cls.hunter.quest_complete.w36.hire.009"] = {
		"prova a mezza voce un 'ci devo pensare', e non suona convincente.",
		"rigira in bocca le parole 'poi vediamo', come un mulo con una carota sospetta.",
	},
	["cls.hunter.quest_complete.w36.hire.010"] = {
		"Dico di sì in fretta perché una lunga chiacchierata mi spaventa più di un orso.",
		"Un sì svelto mi fa uscire dalla porta. Il ragionamento è tutto qui, e mi costa un bel po' di strada.",
		"Accettare è la via più breve per uscire da una stanza piena di gente.",
	},
	["cls.hunter.quest_complete.w36.hire.011"] = {
		"I lavori sono come i cuccioli: prima di intenerirti, guarda quanto sono grosse le zampe.",
		"Ogni lavoretto ha una madre, da qualche parte. La conosci dopo.",
		"Ti parlano del cucciolo. Di quanto è grande la tana non dicono niente.",
	},
	["cls.hunter.quest_complete.w36.hire.012"] = {
		"'Già che sei fuori.' Quattro parole, e mi si rizzano i peli sul collo.",
		"Un lavoretto? E quanti denti ha?",
		"Un piccolo incarico è come un piccolo orso: conviene chiedere quanti mesi ha.",
	},
	["cls.hunter.quest_complete.w36.hire.013"] = {
		"'Veloce' vuol dire mangia prima di partire. 'Piccolo' vuol dire portati una coperta. 'Una sciocchezza' vuol dire lascia detto dove vai.",
		"Se un incarico me lo descrivono con un gesto vago, preparo lo zaino per tre giorni.",
	},
	["cls.hunter.quest_complete.w36.hire.014"] = {
		"misura qualcosa di piccolo tra pollice e indice, poi lascia che le due dita si allontanino parecchio.",
		"mostra con le mani quanto è grossa una cosa a sentirla raccontare, e poi quanto lo è quando la si trova.",
	},
	["cls.hunter.quest_complete.w36.hire.015"] = {
		"Mai fidarsi delle indicazioni di chi ha gli stivali puliti.",
		"Puntano il dito con grande sicurezza. In genere, contro un muro.",
		"La strada chiedila a chi tiene le oche. Gli è toccato andare a riprenderle dappertutto.",
	},
	["cls.hunter.quest_complete.w36.hire.016"] = {
		"'Non puoi sbagliare.' E invece posso, basta che qualcuno me lo dica.",
		"A sinistra dopo il sasso grosso, dicono. Ma lo sapete quanti sassi grossi ci sono al mondo?",
		"Segui il ruscello, dicono. Da che parte? I ruscelli hanno due capi.",
	},
	["cls.hunter.quest_complete.w36.hire.017"] = {
		"Le indicazioni migliori vanno a naso: oltre il conciatore, a sinistra al forno, e fermati quando il forno comincia a mancarti.",
		"Metà delle indicazioni si regge su un bue. 'Gira dove sta il bue.' E se il bue ha altri programmi?",
	},
	["cls.hunter.quest_complete.w36.hire.018"] = {
		"ripassa a mente delle indicazioni e annuisce, fino al terzo 'e poi'. Lì smette di annuire.",
		"capovolge una mappa che non c'è, e a quanto pare così ha molto più senso.",
		"mormora 'sinistra, sinistra, a sinistra del pozzo', e aggrotta la fronte: a quanto pare è lo stesso pozzo.",
	},
	["cls.hunter.quest_complete.w36.hire.019"] = {
		"Sulle mappe fatte per sentito dire c'è sempre un fiume. Nessuno sa dirmi chi ce l'abbia messo.",
		"Il segno più onesto, su certe mappe, è la macchia di sugo. Lì almeno qualcuno c'è stato davvero.",
		"Mappa fatta in casa: tre punti di riferimento, e uno è una mucca.",
	},
	["cls.hunter.quest_complete.w36.hire.020"] = {
		"'Vicino' è una parola da gente seduta.",
		"Per il vecchio è lontano, per suo nipote è lì dietro. Io lo zaino lo preparo secondo il vecchio.",
		"A un tiro di sasso, dicono. Sì, ma col braccio di chi?",
	},
	["cls.hunter.quest_complete.w36.hire.021"] = {
		"Laggiù, appena laggiù, e appena laggiù oltre il colle. Sono tre tariffe diverse.",
		"In linea d'aria è vicino. Benissimo: mandateci un corvo, e pagate il corvo.",
		"'È qui a due passi' lo dice sempre chi non viene.",
	},
	["cls.hunter.quest_complete.w36.hire.022"] = {
		"misura un pezzo d'aria a braccio disteso, come se qualcuno avesse osato chiamarlo 'vicino'.",
		"alza il pollice davanti a sé, chiude un occhio e pare in disaccordo con qualcuno su una distanza.",
	},
	["cls.hunter.quest_complete.w36.hire.023"] = {
		"Il buon cliente è una bestia schiva e si avvista di rado. Dice cosa, dice dove, e non ti viene dietro.",
		"Appunti sul buon cliente: verso breve, si tiene a distanza, paga a vista.",
		"Il buon cliente si riconosce da questo: la parte brutta te la dice per prima.",
	},
	["cls.hunter.quest_complete.w36.hire.024"] = {
		"Il cattivo cliente gira tre volte intorno all'argomento prima di accucciarcisi sopra, e sotto c'è il prezzo.",
		"I cattivi clienti si muovono in coppia: uno spiega, l'altro corregge.",
		"Occhio al cliente che si gonfia. Negli animali è paura. Nei clienti vuol dire che i soldi non ci sono.",
	},
	["cls.hunter.quest_complete.w36.hire.025"] = {
		"C'è la specie che ti sta addosso. Mi chino a guardare un'impronta, e si china anche lei.",
		"I clienti che vengono con me pagano doppio. Quelli che mi aiutano, triplo.",
	},
	["cls.hunter.quest_complete.w36.hire.026"] = {
		"Quelli preoccupati arrivano di lato, col cappello in mano, e chiedono per conto di un vicino. Il vicino non esiste mai.",
		"Certi chiedono come si avvicina un cane affamato. Non muoverti. Lascia che arrivino.",
	},
	["cls.hunter.quest_complete.w36.hire.027"] = {
		"descrive sottovoce una creatura rarissima: solitaria, voce bassa, paga puntuale.",
		"imita, pianissimo, il verso di chi ha bisogno di un favore. È una buona imitazione.",
	},
	["cls.hunter.quest_complete.w36.hire.028"] = {
		"C'è sempre chi conosce il mio lavoro meglio di me, e non distingue un'oca da un cancello.",
		"Il cliente esperto una volta ha visto un lupo. Da un carro. Era un cane.",
		"I consigli sono compresi nel lavoro. Che spreco: pagherei per farli togliere.",
	},
	["cls.hunter.quest_complete.w36.hire.029"] = {
		"A destinazione ti ci porto. All'asciutto, non l'ho mai detto.",
		"Una guida promette la strada. Non il pranzo, non il panorama, e neanche un ponte intero.",
		"Io porto la gente là e indietro. Il buonumore si paga a parte.",
	},
	["cls.hunter.quest_complete.w36.hire.030"] = {
		"Mai promettere un animale. Prometti un posto dov'è passato, e un gran mal di schiena.",
		"'Ci saranno gli orsi?' Se dico di sì, non ce n'è uno. Se dico di no, arrivano, ed è colpa mia.",
	},
	["cls.hunter.quest_complete.w36.hire.031"] = {
		"Le guide hanno una regola: mai dire 'ci siamo quasi'. Chi ti segue si mette a sedere.",
		"Tra le guide, 'quasi' è una parolaccia.",
		"Chiedi a una guida di mestiere quanto manca, e ti chiederà come va il ginocchio.",
	},
	["cls.hunter.quest_complete.w36.hire.032"] = {
		"Quando faccio da guida: se mi fermo, ti fermi. Il perché me lo chiedi dopo.",
		"Dietro di me, in silenzio, e si mangia quando lo dico io. Il resto è panorama.",
		"Se faccio da guida, non si accarezza niente. Neanche se è piccolo. Soprattutto se è piccolo.",
	},
	["cls.hunter.quest_complete.w36.hire.033"] = {
		"Le strade sbagliate che una guida ti risparmia non le paga nessuno. Di quella che ha preso si parla fino alla nausea.",
		"Chi ha una buona guida torna a casa con la certezza che fosse facile, e che di me si potesse fare a meno. È l'arte del mestiere, e rovina gli affari.",
	},
	["cls.hunter.quest_complete.w36.hire.034"] = {
		"alza il palmo aperto, il segno con cui le guide dicono 'fermi', poi fa passare il lavoro finito come un carro lento.",
		"mormora 'attenti alla testa' all'aria, come fanno le guide, e per sicurezza si abbassa un po'.",
	},
	["cls.hunter.quest_complete.w36.hire.035"] = {
		"La mia fama cammina più svelta di me, e non guarda mai dove mette i piedi.",
		"Prima di me arrivano le voci. Nelle voci ho una spanna di altezza in più, un pessimo carattere e un orso.",
		"Vorrei conoscerla, la persona di cui parlano. Le darei subito un lavoro.",
	},
	["cls.hunter.quest_complete.w36.hire.036"] = {
		"Se ti hanno detto due orsi, era uno. Se ti hanno detto uno, era un tasso.",
		"Non credere a quello che si racconta di me. Tranne la faccenda dell'oca.",
		"Le storie su di me, a lavarle, si restringono.",
	},
	["cls.hunter.quest_complete.w36.hire.037"] = {
		"In questo mestiere il buon nome è fatto di quello che non succede. Nessun disperso, nessun morso, niente da raccontare.",
		"Si ricordano di chi ha perso la mucca. Chi l'ha riportata è 'aspetta, come si chiamava'.",
	},
	["cls.hunter.quest_complete.w36.hire.038"] = {
		"si raddrizza per somigliare alle storie che forse circolano, e dopo due respiri torna alla misura solita.",
		"prova uno sguardo terribile, per non deludere le storie, e ne viene fuori un mal di denti.",
	},
	["cls.hunter.quest_complete.w36.hire.039"] = {
		"Ormai non mi chiedono più se ne sono capace. Mi chiedono per quando. Rimpiango il dubbio: faceva meno rumore.",
		"Gente mai vista sa come mi chiamo. Anni a imparare a non farmi notare, e guarda il risultato.",
	},
	["cls.hunter.quest_complete.w36.hire.040"] = {
		"Certi lavori non li prendo. Se vi serve solo una testa da appendere, comprate un quadro.",
		"Per divertimento? No. Andate a tirare sassi in uno stagno.",
		"Cerco chi si è perso e fermo chi morde. Trofei, niente.",
	},
	["cls.hunter.quest_complete.w36.hire.041"] = {
		"'No' è il verso più corto che ci sia, e non mi viene. Il gufo, invece, mi viene benissimo.",
		"Il cuculo, sì. Il gufo, anche. Un rifiuto come si deve, mai una volta.",
	},
	["cls.hunter.quest_complete.w36.hire.042"] = {
		"Se vogliono che trovi qualcuno e non dicono perché, mi viene subito male a un ginocchio.",
		"C'è chi sparisce di proposito. In quei casi si torna a mani vuote e con la faccia seria.",
		"Chi scappa non sempre si è perso. Chiedo chi ha paura di chi, e poi decido quanto ci vedo bene.",
	},
	["cls.hunter.quest_complete.w36.hire.043"] = {
		"Una tana coi piccoli dentro? La risposta è no. E non disegno mappe per chi dice di sì.",
		"Certi lavori li rifiuto due volte: quando me li chiedono, e quando alzano il prezzo.",
	},
	["cls.hunter.quest_complete.w36.hire.044"] = {
		"scuote la testa davanti a un lavoro che nessuno ha ancora proposto, tanto per portarsi avanti.",
		"dice 'no' all'aria, con molto garbo, e rovina tutto aggiungendo 'a meno che'.",
	},
	["cls.hunter.quest_complete.w36.hire.045"] = {
		"Trovare è la mia metà. Riportare costa di più, e dipende da quanta voglia ha di venire.",
		"'Lo puoi trovare?' Sì. 'Lo puoi riportare?' Quella è una faccenda tra me e lui.",
		"'Ho trovato il vostro toro' è una buona notizia soltanto a metà.",
	},
	["cls.hunter.quest_complete.w36.hire.046"] = {
		"Trovato vuol dire che so dov'è. Mica che ce l'ho sottobraccio.",
		"Io trovo e indico. Trasportare è per chi non ha mai sollevato un cinghiale.",
	},
	["cls.hunter.quest_complete.w36.hire.047"] = {
		"Quello che si è perso non fiata. Quello che si è ritrovato protesta per tutta la strada.",
		"Per riportare un vitello ci vogliono una cavezza e tutte le parole che davanti a un vitello non si dicono.",
		"Le pecore ti seguono. I maiali trattano. Le oche sporgono reclamo.",
	},
	["cls.hunter.quest_complete.w36.hire.048"] = {
		"si piega all'indietro, i pugni stretti su una fune che non c'è, come se dall'altro capo nessuno volesse tornare a casa.",
		"schiocca piano la lingua nel vuoto, per convincere a muoversi chissà quale vitello di pensiero.",
	},
	["cls.hunter.quest_complete.w36.hire.049"] = {
		"Tre domande prima di un sì: ha i denti, sa che sto arrivando, e chi ci ha provato prima di me?",
		"È vivo? È arrabbiato? È vostro? Sulla terza inciampano tutti.",
		"Primo: cos'è. Secondo: dov'è. Terzo: perché chi c'è andato prima non è mai passato a ritirare la paga.",
	},
	["cls.hunter.quest_complete.w36.hire.050"] = {
		"Prima di accettare faccio tre domande. Di solito me ne ricordo dopo.",
		"Dov'è, quanto è grosso, e chi gli dà da mangiare? Cominciate dall'ultima.",
		"Da che parte è andato, e voi perché correvate dall'altra?",
	},
	["cls.hunter.quest_complete.w36.hire.051"] = {
		"'Dove l'hai visto' è una domanda fiacca. 'Tu che ci facevi lì' fa uscire la verità.",
		"Chiedi com'era fatto, e ti descrivono un mostro. Chiedi cosa ha mangiato, e salta fuori una faina.",
		"Se tre testimoni sono d'accordo, si sono parlati. Se litigano, un animale c'era davvero.",
	},
	["cls.hunter.quest_complete.w36.hire.052"] = {
		"chiede al vuoto 'e quanto sarebbe grosso?', e davanti alla risposta si tira un po' indietro.",
		"mormora una domanda, poi la stessa alla rovescia, come chi fa il giro completo di una tana prima di avvicinarsi.",
	},
	["cls.hunter.quest_complete.w36.hire.053"] = {
		"Di rado mi scelgono. È che me ne sto lì, con la faccia di chi passa attraverso le siepi.",
		"Chi è più adatto al lavoro non lo scelgono mai. Scelgono chi non è seduto.",
		"Come trovare lavoro: appoggiarsi a qualcosa, portare un'arma, non sembrare abbastanza occupati.",
	},
	["cls.hunter.quest_complete.w36.hire.054"] = {
		"La persona giusta per un lavoro è quella più vicina alla porta. Chiedetemi come lo so.",
		"Mettetevi sempre in fondo. Questo consiglio è gratis.",
		"Appoggiati a uno steccato abbastanza a lungo, e qualcuno ti paga per ripararlo.",
	},
	["cls.hunter.quest_complete.w36.hire.055"] = {
		"si sposta un poco di lato, via dal punto preciso in cui alla gente vengono chiesti i favori.",
		"cerca con gli occhi qualcosa di largo dietro cui mettersi, prima che passi il prossimo favore.",
	},
	["cls.hunter.quest_complete.w36.hire.056"] = {
		"Se mi prendono per l'acchiappatopi, prima di smentire chiedo quanto guadagna l'acchiappatopi.",
		"All'acchiappatopi spettano un pasto caldo e una cantina asciutta. Quale dei due mestieri è quello furbo?",
	},
	["cls.hunter.quest_complete.w36.hire.057"] = {
		"No, i topi non li faccio. Va bene, quanti topi?",
		"I topi sono molto al di sotto di me. Di solito, sotto il pavimento.",
		"L'acchiappatopi è un altro. Si riconosce dal cappello, più bello del mio.",
	},
	["cls.hunter.quest_complete.w36.hire.058"] = {
		"Nella lista che ho in testa c'è già un altro nome. È scritto più piccolo del resto, e la cosa mi preoccupa.",
		"Il prossimo della lista: qualcuno con uno steccato, o qualcosa che lo ha attraversato.",
		"La lista la tengo corta dimenticando. Ma ricresce dalla radice, come l'ortica.",
	},
	["cls.hunter.quest_complete.w36.hire.059"] = {
		"A chi tocca? Qualcosa che viva all'aperto, per favore.",
		"Il prossimo! Se è per un gatto, sto pranzando.",
		"Uno in meno sulla lista. La lista non se n'è accorta.",
	},
	["cls.hunter.quest_complete.w36.hire.060"] = {
		"incide una tacca con l'unghia sul bordo della cintura, e accanto lascia parecchio spazio.",
		"recita sottovoce tre o quattro nomi, come si chiamano le anatre, e aspetta di vedere quale arriva prima.",
	},
	["cls.hunter.quest_complete.w36.hire.061"] = {
		"'Marrone, quattro zampe, tranquillo.' Cioè qualunque bue, qualunque cane e quasi tutti i tavoli.",
		"L'animale smarrito è sempre buono come il pane. E ha sempre già morso un cugino.",
		"Per un'ora mi spiegano il carattere. A me bastava sapere da che zampa zoppica.",
	},
	["cls.hunter.quest_complete.w36.hire.062"] = {
		"'Quando lo chiami, viene.' Se fosse vero, non servirei io.",
		"Se porta un campanaccio, cominciate da quello. Il campanaccio lo dicono sempre per ultimo.",
	},
	["cls.hunter.quest_complete.w36.hire.063"] = {
		"Buone maniere del mestiere: se un lavoro è già di qualcuno, non gli rovini il prezzo. Dividi il pane e chiedi dei cani.",
		"Quando due del mestiere si incontrano, si guardano gli stivali, mentono sulle distanze e si spartiscono il sale.",
	},
	["cls.hunter.quest_complete.w36.manner.001"] = {
		"infila i pollici nella cintura, li sfila, e alla fine li restituisce agli spallacci, dove stavano bene.",
		"si ritrova le mani che penzolano come roba stesa ad asciugare.",
		"tiene le mani occupate con una fibbia che era già chiusa.",
	},
	["cls.hunter.quest_complete.w36.manner.002"] = {
		"Darei la mano, ma una è piena di resina e dell'altra non mi fido.",
		"I graffi? Rovi. Quasi tutti rovi.",
		"Mani pulite, più o meno. Ho controllato quella che si vede.",
	},
	["cls.hunter.quest_complete.w36.manner.003"] = {
		"si tiene a sei passi buoni, la distanza a cui un cervo accetterebbe ancora le presentazioni.",
		"si avvicina un po' troppo, se ne accorge e si ritira un po' troppo.",
		"cerca qualcosa di solido da mettersi dietro la schiena, e solo dopo si occupa dei convenevoli.",
	},
	["cls.hunter.quest_complete.w36.manner.004"] = {
		"A che distanza ci si mette? Con un alce lo saprei al palmo.",
		"Ogni bestia ha una distanza oltre la quale si secca. Le persone pure, solo che sorridono anche quando l'hai passata.",
		"Troppo lontano è freddezza, troppo vicino mette a disagio. Una riga per terra mi farebbe comodo.",
	},
	["cls.hunter.quest_complete.w36.manner.005"] = {
		"guarda senza battere le palpebre per tutto il tempo che un gufo riterrebbe educato.",
		"si ricorda di battere le palpebre, e lo fa parecchie volte di fila per mettersi in pari.",
		"squadra ogni cosa da cima a fondo, due volte, prima di ricordare che alla gente fa impressione.",
	},
	["cls.hunter.quest_complete.w36.manner.006"] = {
		"Stavo solo guardando. Gli occhi servono a quello, finché non c'è gente.",
		"Dove li mette gli occhi, la gente, quando aspetta? Sugli stivali? I miei li so a memoria.",
		"Il gatto fissa chi vuole, e in cambio gli danno un cuscino.",
	},
	["cls.hunter.quest_complete.w36.manner.007"] = {
		"Se fisso, basta dirmelo. Per conto mio non me ne accorgo.",
		"Macché occhiataccia, prendevo le misure. È un'abitudine. Undici passi, comunque.",
	},
	["cls.hunter.quest_complete.w36.manner.008"] = {
		"si porta dietro un forte odore di legna bruciata, cuoio umido e qualcosa su cui è meglio non indagare.",
		"si annusa la manica senza dare nell'occhio, poi fa un passo indietro dal mondo intero.",
		"sa di aria aperta in generale, e di un suo angolo umido in particolare.",
	},
	["cls.hunter.quest_complete.w36.manner.009"] = {
		"Sento il mio odore? No. Ed è così che capisco che è grave.",
		"Sapone, cera, cavolo bollito: la gente odora di mille cose insieme, eppure guardano male me.",
		"Il grasso di pecora tiene l'acqua lontana dal cuoio. Anche la compagnia, a quanto vedo.",
	},
	["cls.hunter.quest_complete.w36.manner.010"] = {
		"Sono gli stivali. Cioè, soprattutto gli stivali.",
		"Sì, sono io. Poi passa, oppure ci si abitua.",
		"Se è per l'odore, mi metto più in là. Anzi, volentieri.",
	},
	["cls.hunter.quest_complete.w36.manner.011"] = {
		"guarda ogni sedia come una cosa che potrebbe richiudersi.",
		"si siederebbe, se sedersi non volesse dire dare le spalle a mezzo mondo.",
		"si appollaia sul bordo della prima cosa che capita, con i talloni già sotto, {g:pronto|pronta} a essere altrove.",
	},
	["cls.hunter.quest_complete.w36.manner.012"] = {
		"Speriamo che non mi offrano una sedia. Poi mi toccherebbe fare l'ospite.",
		"Un cuscino. E che me ne faccio, di un cuscino? Gli farei la guardia, magari.",
		"Una sedia si offre con le migliori intenzioni. Però per alzarsi ci vuole una scusa.",
	},
	["cls.hunter.quest_complete.w36.manner.013"] = {
		"Peso in avanti, mento basso, fiato trattenuto: un ariete partirebbe a testa bassa. Una persona, quasi sempre, starnutisce.",
		"Piedi irrequieti, sguardo all'uscita. In un cervo è paura. Nella gente, spesso, è la birra.",
		"Tutti quei denti, in un cane, vogliono dire stai alla larga. Nelle persone, buongiorno. Io sto alla larga lo stesso.",
	},
	["cls.hunter.quest_complete.w36.manner.014"] = {
		"La gente sa infuriarsi restando immobile. L'oca, almeno, lo dice a tutto il cortile.",
		"Le persone nascondono la gamba zoppa e si lamentano di quella sana. Come si fa a capirci qualcosa?",
	},
	["cls.hunter.quest_complete.w36.manner.015"] = {
		"cerca un guizzo d'orecchie nelle facce come nei cartelli, e non ne ricava niente.",
		"valuta la situazione come farebbe con un cane mai visto, e le porge il dorso della mano.",
	},
	["cls.hunter.quest_complete.w36.manner.016"] = {
		"L'avevo presa per una minaccia. Era un cappello.",
		"Con la coda, la gente sarebbe più facile da capire. L'ho sempre detto e lo ripeto.",
		"Un mulo offeso lo riconosco da mezzo miglio. Se è offesa una persona, me lo devono dire.",
	},
	["cls.hunter.quest_complete.w36.manner.017"] = {
		"La gente mi piace. Come mi piacciono le api: in buona salute, e laggiù.",
		"L'ape balla per dire dove si mangia. La gente dice 'una volta vieni a cena' e si scorda di dire dove.",
	},
	["cls.hunter.quest_complete.w36.manner.018"] = {
		"dice una parola gentile, sente com'è venuta e ne aggiunge una seconda per puntellarla.",
		"fa un sorriso in due metà, la sinistra in ritardo.",
		"è cortese con tutte le sue forze.",
	},
	["cls.hunter.quest_complete.w36.manner.019"] = {
		"È stato un... piacere? Si dice così? Uno di quelli, insomma.",
		"Buona salute, buona strada, buone... staccionate. Ho finito le cose buone.",
		"Grazie. O era prego? Non so mai a chi tocca.",
	},
	["cls.hunter.quest_complete.w36.manner.020"] = {
		"Avevo pronte tre frasi cortesi. Le ho dette tutte insieme.",
		"Potevano avvisarmi che 'come va' non è una domanda. Io rispondo sempre, ginocchio compreso.",
		"Le buone maniere sono come i trampoli. Io ci attraverso a stento un cortile, e c'è chi ci balla.",
	},
	["cls.hunter.quest_complete.w36.manner.021"] = {
		"ringrazia tutto quello che ha a tiro, compreso quello che forse è un secchio.",
		"bada talmente a non sembrare scortese che si dimentica di sembrare qualcos'altro.",
	},
	["cls.hunter.quest_complete.w36.manner.022"] = {
		"si inchina quanto basterebbe per un imperatore, o per guardare sotto un letto.",
		"accenna un inchino così lieve che solo una lince potrebbe testimoniarlo.",
		"si inchina, si raddrizza, dubita dell'angolo e ne presenta una versione corretta.",
	},
	["cls.hunter.quest_complete.w36.manner.023"] = {
		"si volta di scatto verso due occhi che risultano essere due teste di chiodo.",
		"si immobilizza come una lepre che ha appena scoperto quanto è largo il campo.",
		"continua a spostarsi di mezzo passo, per togliersi da una linea che nessun altro vede.",
	},
	["cls.hunter.quest_complete.w36.manner.024"] = {
		"Quando mi guardano, mi prude in punti che non sapevo di avere.",
		"So stare così {g:fermo|ferma} che uno scricciolo mi si poserebbe sul ginocchio. Poi mi guarda una persona e non so più stare in piedi.",
		"A guardare reggerei una settimana. A farmi guardare, il tempo di cuocere un uovo.",
	},
	["cls.hunter.quest_complete.w36.manner.025"] = {
		"Ho qualcosa in faccia? Una foglia? Di solito è una foglia.",
		"Basta guardare. Non siamo in vendita, né io né l'arma.",
	},
	["cls.hunter.quest_complete.w36.manner.026"] = {
		"arriva senza un rumore, poi tossisce: cortesia imparata a forza di piatti rotti altrui.",
		"struscia apposta gli stivali, per dare al mondo un po' di preavviso.",
		"si muove così piano che deve presentarsi due volte, una per lo spavento e una per il nome.",
	},
	["cls.hunter.quest_complete.w36.manner.027"] = {
		"Chiedo scusa. La prossima volta pesto qualcosa di rumoroso.",
		"Ho tossito, giuro. Piano. Forse non vale.",
		"Ero già qui da un po'. Avrei dovuto dirlo.",
	},
	["cls.hunter.quest_complete.w36.manner.028"] = {
		"In mezzo alla gente dovrei portare un campanaccio. Le mucche ce l'hanno, e per una mucca non sobbalza nessuno.",
		"Prima il tacco, prima il tacco. La gente cammina così, per farsi sentire.",
	},
	["cls.hunter.quest_complete.w36.manner.029"] = {
		"ha già misurato la via d'uscita, e ora misura per quanto deve fingere di non averlo fatto.",
		"si mette di profilo rispetto a tutta la faccenda, offrendo al mondo il minimo bersaglio che l'educazione consente.",
	},
	["cls.hunter.quest_complete.w36.manner.030"] = {
		"Le chiacchiere sono come i conigli: ne lasci andare una e dopo un po' non le conti più.",
		"So parlare di due cose: il prezzo del sale, e il prezzo del sale l'anno scorso.",
		"Le scimmie si spulciano, la gente chiacchiera. Io non ho portato il pettine.",
	},
	["cls.hunter.quest_complete.w36.manner.031"] = {
		"si sottrae a una conversazione che doveva ancora cominciare.",
		"porta il proprio contributo alle chiacchiere: 'sale', e poi, dopo averci pensato, 'già'.",
		"a un silenzio che non aveva chiesto nulla offre una notizia sulle lontre.",
	},
	["cls.hunter.quest_complete.w36.manner.032"] = {
		"Le lontre dormono tenendosi per mano. Come conversazione, ho finito.",
		"Dunque. Il sale. Caro, eh, di questi tempi?",
		"Ho una sola storia da raccontare in compagnia. Parla di un tasso, e in compagnia non si può raccontare.",
	},
	["cls.hunter.quest_complete.w36.manner.033"] = {
		"Riconosco quaranta uccelli dal verso, e ho già perso il nome di chi mi ha mandato.",
		"Le facce mi scappano, i nomi pure. Le andature no: riconoscerei mezzo mondo da come muove le anche.",
	},
	["cls.hunter.quest_complete.w36.manner.034"] = {
		"cerca di portare l'arma in modo che sembri bagaglio.",
		"si gira con cautela, arma compresa, come chi passa con una scala fra i banchi dei vasai.",
		"bada a non puntare l'arma verso nessuno, e in mezzo alla gente è già un lavoro.",
	},
	["cls.hunter.quest_complete.w36.manner.035"] = {
		"si toglie una lappola dalla manica, cerca un posto adatto dove metterla e la rimette dov'era.",
		"si trova una piumetta nel colletto e la fa sparire come una prova.",
		"lascia dietro di sé un incarico finito, due impronte e un coleottero che pare trovarsi bene dov'è.",
	},
	["cls.hunter.quest_complete.w36.manner.036"] = {
		"ascolta sei cose insieme e risponde alla settima.",
		"divide i rumori fra quelli che contano e quelli che sono soltanto gente.",
	},
	["cls.hunter.quest_complete.w36.manner.037"] = {
		"Ho detto tutto senza guardare per terra nemmeno una volta. Altrove, dappertutto.",
		"Mi scotta la faccia. Mi succede sempre dopo, a discorso finito.",
	},
	["cls.hunter.quest_complete.w36.manner.038"] = {
		"prova sottovoce un saluto e poi ne usa un altro.",
		"sta quasi per dire una cosa affettuosa, e invece si dedica ai lacci di uno stivale.",
	},
	["cls.hunter.quest_complete.w36.manner.039"] = {
		"dà indicazioni a qualcuno, forse a se {g:stesso|stessa}, per un posto di cui nessuno aveva chiesto.",
		"spiega, senza che nessuno l'abbia domandato, quali bacche lasciar stare.",
	},
	["cls.hunter.quest_complete.w36.manner.040"] = {
		"E mai mangiare radici che sanno di topo. Questo è gratis, per chi ascolta.",
		"Alla roccia spaccata si va a sinistra. Lo so, nessuno l'ha chiesto. Poi lo chiedono, e io sono già via.",
	},
	["cls.hunter.quest_complete.w36.manner.041"] = {
		"tiene la schiena dritta, come uno spaventapasseri con delle ambizioni.",
		"si pettina le maniche con le dita finché non sono presentabili, almeno da lontano.",
		"si accovaccia per abitudine, ricorda a che altezza la gente tiene la faccia e si rialza.",
	},
	["cls.hunter.quest_complete.w36.manner.042"] = {
		"si scosta per far passare qualcuno. Non c'è nessuno.",
		"cede il passo a tutti, correnti d'aria comprese.",
	},
	["cls.hunter.quest_complete.w36.manner.043"] = {
		"ha una parola buona per l'animale più vicino, fosse pure una mosca, e una breve per tutto il resto.",
		"si china a salutare la creatura più piccola nei dintorni, e solo dopo si occupa dell'occasione.",
	},
	["cls.hunter.quest_complete.w36.manner.044"] = {
		"assume un'aria modesta, o forse ha il mal di mare.",
		"accoglie l'idea di aver fatto bene come un mulo accoglie un cappello.",
	},
	["cls.hunter.quest_complete.w36.manner.045"] = {
		"ride un attimo dopo il momento giusto, e per conto proprio.",
		"sorride nel punto sbagliato, se ne accorge e lascia che il sorriso trovi da sé la via di casa.",
	},
	["cls.hunter.quest_complete.w36.manner.046"] = {
		"gira attorno a tutta la faccenda in punta di piedi, casomai dormisse.",
		"abbassa la voce senza motivo, poi la alza con un motivo non migliore.",
	},
	["cls.hunter.quest_complete.w36.onward.001"] = {
		"Cosa fa la gente con un'ora libera? Si siede? Apposta?",
		"Un'ora vuota. E questa come si usa?",
	},
	["cls.hunter.quest_complete.w36.onward.002"] = {
		"prova l'ozio con cautela, prima un piede, come una mucca davanti a un guado sconosciuto.",
		"si mette {g:comodo|comoda} a non fare niente, e poco dopo sta scucendo una cucitura che teneva benissimo.",
		"si appoggia alla prima cosa che trova, rinuncia, e cerca una cinghia da ingrassare.",
	},
	["cls.hunter.quest_complete.w36.onward.003"] = {
		"Per un'ora libera bisogna studiare i gatti. Da quel che ho capito, il segreto è non vergognarsi.",
		"Una lucertola sa non far niente per mezza giornata e sembrare occupatissima. Pagherei per qualche lezione.",
		"Dieci respiri di ozio e sto già controllando le fibbie. Un gatto si vergognerebbe di me.",
	},
	["cls.hunter.quest_complete.w36.onward.004"] = {
		"Da fare: ingrassare le cinghie, arieggiare la coperta, fissare il vuoto. Mi conosco: avrò delle cinghie splendide.",
		"Potrei rammendare la coperta. Potrei anche starci sotto così com'è: dal buco passa solo un ginocchio.",
	},
	["cls.hunter.quest_complete.w36.onward.005"] = {
		"sposta un bottone di corno da una tasca all'altra e ci dà sopra un colpetto: anche questa è chiusa.",
		"pesca un bottone di corno, gli rivolge uno sguardo cortese e lo ripone dall'altra parte.",
	},
	["cls.hunter.quest_complete.w36.onward.006"] = {
		"allenta una cinghia di un solo buco, come altri si toglierebbero il cappello.",
		"scioglie il nodo di una strisciolina di cuoio, la liscia tra le dita, e sembra respirare meglio.",
	},
	["cls.hunter.quest_complete.w36.onward.007"] = {
		"È finita, stivali. Bravi. Anche tu, sinistro.",
		"Riposo, stivali. Per un po' ci penso io.",
		"Stivali, basta così. Niente scricchiolii, niente acqua. Mi avete fatto fare bella figura.",
	},
	["cls.hunter.quest_complete.w36.onward.008"] = {
		"Dico il nome del lavoro una volta, dentro di me, e poi basta. Se no mi viene dietro come un anatroccolo.",
		"Gli si dice chiaro che è finita, poi si cammina. Mai voltarsi verso un anatroccolo, né verso un lavoro chiuso.",
	},
	["cls.hunter.quest_complete.w36.onward.009"] = {
		"Tengo sempre da parte una crosta per quando il lavoro è finito. È una crosta come le altre, ma ha un sapore più importante.",
		"Lavoro chiuso, crosta permessa. Ho poche leggi, e riguardano quasi tutte il pane.",
		"È l'ora della cerimonia dell'ultima crosta. Niente musica, niente invitati. Si mastica e basta.",
	},
	["cls.hunter.quest_complete.w36.onward.010"] = {
		"mormora due parole ai propri stivali, e sembra aspettare che il sinistro risponda.",
		"batte un tacco contro l'altro, due volte, come un impiegato che timbra un foglio.",
		"passa il pollice sulla fibbia della cintura finché brilla, e solo allora ha finito davvero.",
	},
	["cls.hunter.quest_complete.w36.onward.011"] = {
		"Mi devo un bagno, delle scuse e una coperta decente. La coperta è la parte urgente.",
		"Di tutti quelli che faccio aspettare, chi brontola meno sono io. Per questo con me {g:stesso|stessa} sono così indietro.",
	},
	["cls.hunter.quest_complete.w36.onward.012"] = {
		"'Dopo questo', mi sono {g:detto|detta}, a proposito di parecchie cose. Adesso le sento alzarsi tutte in piedi.",
		"Tutto ciò che rimandavo a lavoro finito si è messo in fila, con ordine. Per primo c'è il cappuccio strappato.",
	},
	["cls.hunter.quest_complete.w36.onward.013"] = {
		"Dopo questo mi ero {g:promesso|promessa} un riposo. Ma a riscuotere da me non sono un granché.",
		"Adesso un favore lo devo a me. Cercherò di prendermi nel momento giusto.",
		"Vale un bagno caldo, da pagarsi al portatore. Il portatore sono io.",
	},
	["cls.hunter.quest_complete.w36.onward.014"] = {
		"Pagatemi in sonno, quello dei ghiri, acciambellati e con la porta tappata. Firmerei subito.",
		"Un orso dorme per mesi e lo chiamano saggio. Io tiro lungo una volta e se ne parla ancora adesso.",
		"E ora dormire. È una paga su cui nessuno ha mai potuto farmi la cresta, pulci a parte.",
	},
	["cls.hunter.quest_complete.w36.onward.015"] = {
		"Qualunque sia la paga, la mia la prendo da {g:sdraiato|sdraiata}.",
		"Un pezzo di pavimento piano. Tutto qui.",
		"So dormire in un fosso, in un fienile e in sella. È con i letti che mi manca la pratica.",
	},
	["cls.hunter.quest_complete.w36.onward.016"] = {
		"sbatte le palpebre piano, una dopo l'altra, come un gufo rimasto alzato oltre il suo orario.",
		"studia un angolo con grande interesse professionale: asciutto, riparato dagli spifferi, posto per uno.",
		"fa uno sbadiglio così largo che qualcosa, nel cappuccio, si scuce.",
	},
	["cls.hunter.quest_complete.w36.onward.017"] = {
		"Niente mi trattiene più. È splendido. C'è anche un po' di corrente.",
		"Apri a un cavallo e corre fino allo steccato in fondo, poi torna a guardare la stalla. Io sono allo steccato.",
		"Posso andare dove voglio. Noto però che nessuno ti dice mai da che parte.",
	},
	["cls.hunter.quest_complete.w36.onward.018"] = {
		"Libertà da randagi. E pasti da randagi.",
		"Niente ordini, niente elenco. Con chi mi lamento?",
		"Via il guinzaglio, allora. Consigli?",
	},
	["cls.hunter.quest_complete.w36.onward.019"] = {
		"ha lo sguardo smarrito di un cane da slitta senza finimenti.",
		"si volta da una parte, poi dall'altra, con educazione, come se due strade avessero parlato insieme.",
		"resta un momento ben {g:dritto|dritta}, come un alberello a cui hanno tolto il tutore.",
	},
	["cls.hunter.quest_complete.w36.onward.020"] = {
		"La prossima volta chiedo prima: dove, quanto pesa, se morde.",
		"'Cosa intendi, di preciso, per qui vicino?' Me lo faccio ricamare sul cappuccio.",
		"Regola nuova: prima le domande, poi il sì. Le do tempo fino a cena.",
	},
	["cls.hunter.quest_complete.w36.onward.021"] = {
		"ripete senza voce la domanda che andava fatta all'inizio, e fa una smorfia: era così corta.",
		"prova sottovoce un bel rifiuto deciso, e sbaglia il finale.",
	},
	["cls.hunter.quest_complete.w36.onward.022"] = {
		"E adesso da che parte? Dove c'è più cielo che camini.",
		"Prima via la cintura. Poi le grandi decisioni.",
		"Un posto con le anatre. Motivi non ne ho.",
	},
	["cls.hunter.quest_complete.w36.onward.023"] = {
		"si mette lo zaino, se lo toglie, sposta una cosa da sopra a sotto, e ora va bene.",
		"fissa lo zaino. Lo zaino, questa volta, non cede nemmeno lui.",
		"tocca con un dito ogni cinghia dello zaino, da sinistra a destra, come per un appello.",
	},
	["cls.hunter.quest_complete.w36.onward.024"] = {
		"Un bracconiere fa la stessa fatica e deve nasconderla. Io posso farla male davanti a tutti.",
		"Lavoro onesto. Si capisce da cosa fa male: la schiena sì, la coscienza no.",
		"Niente da nascondere. Riposante, devo dire.",
	},
	["cls.hunter.quest_complete.w36.onward.025"] = {
		"si china, posa a terra una mano larga e rivolge un breve grazie alla Madre Terra.",
		"canticchia due note profonde, di quelle che sulle pianure vanno lontano, e le lascia andare.",
	},
	["cls.hunter.quest_complete.w36.onward.026"] = {
		"Nelle pianure ci si ferma quando si ferma il kodo. Mi sa che il kodo si è fermato.",
		"Una briciola alla terra, prima della mia cena. È solo educazione.",
		"Tra i muri urto dappertutto. Adesso vorrei un orizzonte.",
	},
	["cls.hunter.quest_complete.w36.onward.027"] = {
		"pronuncia il nome di Elune così piano che potrebbe essere uno sbadiglio.",
		"si fa così immobile che una falena potrebbe posarsi, e pare che rimetta qualcosa in equilibrio.",
		"volta appena un lungo orecchio e ascolta, per il semplice gusto di farlo.",
	},
	["cls.hunter.quest_complete.w36.onward.028"] = {
		"Nessuno ha mai messo fretta a una quercia. Arrivo quando ho finito di stare {g:seduto|seduta}.",
		"Ci penserò su. Può volerci un albero o due.",
		"Il prossimo bosco lo vorrei molto vecchio. Chiedono così poco.",
	},
	["cls.hunter.quest_complete.w36.onward.029"] = {
		"Ho detto sì. Tra orchi è una parola corta, così pesa meno.",
		"L'onore è a posto. Lo stomaco ha delle domande.",
		"Le terre dure insegnano a sedersi quando c'è ombra. Perciò mi siedo.",
	},
	["cls.hunter.quest_complete.w36.onward.030"] = {
		"fa un grugnito che, tra orchi, passerebbe per un discorso di chiusura.",
		"scuote da una cucitura un po' di polvere rossa, conservata lì chissà da quando.",
	},
	["cls.hunter.quest_complete.w36.onward.031"] = {
		"lancia una briciola da parte, per il loa che per caso stava guardando.",
		"contratta sottovoce con qualcuno che non si vede, e a giudicare dalla faccia qualcosa ottiene.",
		"dondola un momento su un ritmo lento delle isole, le ginocchia molli, senza andare da nessuna parte.",
	},
	["cls.hunter.quest_complete.w36.onward.032"] = {
		"Sulle isole dicono che un favore galleggia. Un giorno torna indietro, coi cirripedi.",
		"Il lavoro è finito. Ora viene la parte seria: un pisolino.",
		"Nella giungla un'ora tranquilla non esiste. Non so nemmeno cosa mangi.",
	},
	["cls.hunter.quest_complete.w36.onward.033"] = {
		"Mi devo una birra, e con i debitori sono {g:tremendo|tremenda}.",
		"L'ariete si ferma quando è stanco. Il nano, quando c'è la birra.",
		"Testardaggine? Io la chiamo precisione. Allora, quella birra?",
	},
	["cls.hunter.quest_complete.w36.report.001"] = {
		"riferisce in quattro parole, ci riflette e ne ritira una.",
		"espone l'intera faccenda nel tempo che serve ad allacciare una cinghia.",
		"riduce tutta la storia a una frase, poi la frase a un verbo.",
	},
	["cls.hunter.quest_complete.w36.report.002"] = {
		"Chiesto, fatto, consegnato. Se è troppo lungo, tolgo quello in mezzo.",
		"Lavoro finito. Sono due parole, e una è già di troppo.",
	},
	["cls.hunter.quest_complete.w36.report.003"] = {
		"L'airone non fa rapporto a nessuno e mangia tutti i giorni. A me sono toccate frasi intere.",
		"Due oche chiudono una lite con un verso solo. A me sono serviti un inizio, un seguito e delle scuse.",
	},
	["cls.hunter.quest_complete.w36.report.004"] = {
		"Alla gente piace un rapporto con un po' di colore. Il mio esce sempre color passero bagnato.",
		"In un rapporto come si deve ci vogliono gli aggettivi. Io ne avevo uno, 'pesante', e lo tenevo da parte.",
		"Quanti particolari bastano? Un cane racconta tutto con una sola occhiata alla dispensa.",
	},
	["cls.hunter.quest_complete.w36.report.005"] = {
		"comincia a parlare e ne esce un gracidio degno di un rospo; al secondo tentativo sono parole.",
		"deve andare a riprendersi la voce, dovunque l'avesse lasciata l'ultima volta.",
		"si toglie la ruggine dalla voce a colpi di tosse, una parola dopo l'altra.",
	},
	["cls.hunter.quest_complete.w36.report.006"] = {
		"Era la mia voce? Pareva un cancello che nessuno ha mai unto.",
		"Quanto forte si parla, di solito, tra persone? La mia voce è regolata per l'altro lato di un burrone.",
		"Giurerei che l'ultima volta che l'ho usata la mia voce era più bassa.",
	},
	["cls.hunter.quest_complete.w36.report.007"] = {
		"Troppo forte? Chiedo scusa. Di solito c'è una valle di mezzo.",
		"Questo era un sussurro. L'altra voce mi serve per chiamare da una riva all'altra.",
	},
	["cls.hunter.quest_complete.w36.report.008"] = {
		"parla così piano che alle parole bisogna andare incontro.",
		"borbotta l'ultima parte al proprio colletto, che la prende bene.",
	},
	["cls.hunter.quest_complete.w36.report.009"] = {
		"Mi è scappato il tono che uso con i muli nervosi. Qualcuno l'ha calmato: me.",
		"Voce bassa, lenta, niente parole brusche. Coi muli funziona, e finora nemmeno un borgomastro si è lamentato.",
		"A metà discorso ho schioccato la lingua. Con le persone non si fa. Dovrei scrivermelo.",
	},
	["cls.hunter.quest_complete.w36.report.010"] = {
		"racconta tutto per filo e per segno, si allontana, si ferma, torna e aggiunge l'unica cosa che contava.",
		"ha già fatto quattro passi quando la parte importante {g:lo|la} raggiunge.",
		"arriva in fondo al resoconto e si ritrova l'inizio ancora in tasca.",
	},
	["cls.hunter.quest_complete.w36.report.011"] = {
		"Ah, e poi una cosa. Era la principale, a pensarci.",
		"Ho detto tutto, tranne quello che mi ero {g:raccomandato|raccomandata} di non scordare.",
		"L'ho raccontata dalla coda in su. C'è tutto, basta girarla.",
	},
	["cls.hunter.quest_complete.w36.report.012"] = {
		"Perché ho parlato dello scarabeo? Nessuno aveva chiesto di uno scarabeo.",
		"Di tutto quel che c'era da dire, ho scelto la lumaca.",
		"Ho saltato il come e mi sono {g:dilungato|dilungata} su un fungo. Bel fungo, però.",
	},
	["cls.hunter.quest_complete.w36.report.013"] = {
		"si sofferma con affetto su un particolare che non serve a nessuno: quale di due corvi fosse il più anziano.",
		"sorvola sul lavoro vero e proprio e descrive con estrema precisione il palo di un cancello.",
	},
	["cls.hunter.quest_complete.w36.report.014"] = {
		"Sette. Lo so, non l'ha chiesto nessuno. Ma se arriva la domanda, la risposta è sette.",
		"Velenoso non è. Prima o poi me lo chiedono tutti.",
		"La risposta è no. Preferisco averla pronta prima che arrivi la domanda.",
	},
	["cls.hunter.quest_complete.w36.report.015"] = {
		"ha dell'inchiostro sul pollice, e poco dopo anche su un sopracciglio.",
		"studia la macchia che ha sulle dita, per capire che bestia l'abbia lasciata.",
		"si pulisce un dito sporco d'inchiostro sulla manica, e adesso sono sporchi in due.",
	},
	["cls.hunter.quest_complete.w36.report.016"] = {
		"L'inchiostro mi finisce addosso anche quando gli sto alla larga.",
		"La resina dalle mani la tolgo con burro e cenere. E l'inchiostro?",
		"La seppia usa l'inchiostro solo quando ha paura. Comincio a capire gli scrivani.",
	},
	["cls.hunter.quest_complete.w36.report.017"] = {
		"Quella è la mia firma. La macchia è l'altra.",
		"Il nome dove lo metto? Se non c'è la riga, tanto meglio.",
	},
	["cls.hunter.quest_complete.w36.report.018"] = {
		"La cera dei sigilli: le api si ammazzano di lavoro perché una lettera possa darsi delle arie.",
		"Il tasso segna il confine e se ne va. Alla gente servono cera, nastro e uno che regga la candela.",
	},
	["cls.hunter.quest_complete.w36.report.019"] = {
		"sposta il peso su una gamba sola, come un cavallo che ha smesso di aspettarsi guai.",
		"adesso che la faccenda è chiusa, si distende di un dito buono.",
		"smette di contare le vie d'uscita, o almeno smette di farlo muovendo le labbra.",
	},
	["cls.hunter.quest_complete.w36.report.020"] = {
		"se ne va, torna, riprende quel che aveva dimenticato e se ne va una seconda volta, con meno dignità.",
		"torna indietro dopo una dozzina di passi: aveva preso tutto, meno il proprio zaino.",
		"torna per qualcosa, non ricorda cosa, e finge di aver voluto dare un'occhiata in giro.",
	},
	["cls.hunter.quest_complete.w36.report.021"] = {
		"Andarsene adesso è da maleducati, e a restare si rischia una cena. Vada per la maleducazione.",
		"La volpe è già fuori dal pollaio prima che la gallina finisca la frase. C'è da imparare, sui tempi o sulla vergogna.",
		"Era la fine o solo un silenzio? Nel dubbio ho già la mano sulla cinghia.",
	},
	["cls.hunter.quest_complete.w36.report.022"] = {
		"Ho dimenticato... no, è qui. Come non detto.",
		"Lo so, me ne stavo andando. Fate conto che sia già via.",
		"Riprendo lo zaino, e poi vado sul serio.",
	},
	["cls.hunter.quest_complete.w36.report.023"] = {
		"comincia la frase con 'dunque', la chiude con 'insomma' e lascia il mezzo all'immaginazione.",
		"a metà perde la frase, l'aspetta un poco e prosegue senza.",
	},
	["cls.hunter.quest_complete.w36.report.024"] = {
		"firma con qualcosa che può essere un nome o l'impronta di un fringuello.",
		"lascia la propria firma, ci soffia sopra e pare allarmarsi all'idea che resterà.",
	},
	["cls.hunter.quest_complete.w36.report.025"] = {
		"tiene qualunque cosa scritta per un angolo, come si tiene un granchio.",
		"legge muovendo le labbra ogni parola scritta che trova, e a occhio crede a una su due.",
	},
	["cls.hunter.quest_complete.w36.report.026"] = {
		"fa un passo, poi uno più deciso, poi parecchi in fretta: la faccenda è chiusa.",
		"si allontana a un'andatura studiata per non sembrare una corsa.",
	},
	["cls.hunter.quest_complete.w36.report.027"] = {
		"confronta il rapporto con quello che è successo davvero: si conoscono, almeno di vista.",
		"ripete l'ultima parola del resoconto, per sentire se regge il peso.",
	},
	["cls.hunter.quest_complete.w36.report.028"] = {
		"consegna la faccenda ma tarda a mollare la presa, come un cane col bastone che aveva promesso di cedere.",
		"consegna a due mani, per essere {g:sicuro|sicura} che sia consegnato davvero.",
	},
	["cls.hunter.quest_complete.w36.report.029"] = {
		"Darei nove su dieci. Un punto me lo tolgo per modestia.",
		"Impeccabile. Mi fermo qui, perché dopo viene il pezzo con le pecche.",
	},
	["cls.hunter.quest_complete.w36.report.030"] = {
		"Che strano, starsene in piena vista a dire che cosa si è fatto. Ci sono mestieri in cui a questo punto si corre.",
		"Tra i bracconieri vige una regola: mai spiegare, mai ripresentarsi. Io ho appena fatto tutt'e due le cose.",
	},
	["cls.hunter.quest_complete.w36.report.031"] = {
		"dà la risposta in passi, poi prova a convertirla in parole.",
		"spiega la faccenda con un sasso, una cinghia e una crosta di pane. Chi ne esce meglio è la crosta.",
	},
	["cls.hunter.quest_complete.w36.report.032"] = {
		"Anche i lupi fanno la fila per mangiare. Solo che si mordono di più.",
		"Una lucertola su un sasso caldo, ad aspettare, la batto. Con gli scrivani perdo sempre io.",
	},
	["cls.hunter.quest_complete.w36.report.033"] = {
		"aspetta un segno che si possa andare, e si accontenta del fatto che non arrivi.",
		"si trattiene un momento, nel caso ci fosse una parte che la gente fa e che nessuno ha spiegato.",
		"si guarda intorno per capire cosa si fa in questi casi, non trova niente e si rasserena.",
	},
	["cls.hunter.quest_complete.w36.why.001"] = {
		"Ho detto di sì prima di arrivare in fondo. Una trota, davanti a un moscerino, ci pensa di più.",
		"A metà della richiesta la testa mi faceva già su e giù.",
		"Le trote un'occhiata all'esca la danno, prima di abboccare. Dovrei prendere lezioni.",
	},
	["cls.hunter.quest_complete.w36.why.002"] = {
		"L'ho preso sperando in un po' d'aria buona. Non sempre va come si spera.",
		"I miei motivi? Poteva scapparci una passeggiata.",
	},
	["cls.hunter.quest_complete.w36.why.003"] = {
		"Nessuno mi ha spinto a farlo. Ho guardato il lavoro come una cornacchia guarda una fibbia, e addio.",
		"Aveva qualcosa che luccicava, credo. Non valgo più di una cornacchia.",
		"Nemmeno alle cornacchie servono le fibbie. Eppure una se la portano sempre a casa.",
	},
	["cls.hunter.quest_complete.w36.why.004"] = {
		"Di motivi sensati ne ho tre. Quello vero è che non so sentire un fruscio e lasciarlo stare.",
		"Qualcosa frusciava e volevo vedere cos'era. Poi uno può chiamarlo dovere, bontà, mestiere.",
	},
	["cls.hunter.quest_complete.w36.why.005"] = {
		"Tra quattro mura accetto qualsiasi cosa, purché in fondo ci sia una porta.",
		"Tenetemi al chiuso abbastanza a lungo e mi offro io. Per cosa? È uguale.",
		"Ho detto di sì senza accorgermene. Sono i tetti: schiacciano il giudizio.",
	},
	["cls.hunter.quest_complete.w36.why.006"] = {
		"C'è chi ha i dadi. Io ho il 'ci penso io'.",
		"Si comincia con un favore. Poi ti ritrovi a passare davanti agli steccati altrui sperando in un'asse schiodata.",
		"Di rendermi utile posso smettere quando voglio. È che non ho mai voluto.",
	},
	["cls.hunter.quest_complete.w36.why.007"] = {
		"Lascia un cane da pastore senza pecore e radunerà le galline. Io ho già cominciato a guardare le galline.",
		"Li conosco, quei cani: niente gregge, e allora radunano i bambini. Ho lo stesso guaio, con meno pulci.",
	},
	["cls.hunter.quest_complete.w36.why.008"] = {
		"Che nessuno mi parli di steccati rotti. Dico sul serio. Da che parte pende?",
		"Io non prendo più niente. Un buco grande quanto, di preciso?",
		"Con le perdite degli altri ho chiuso. A meno che non sia piccola.",
	},
	["cls.hunter.quest_complete.w36.why.009"] = {
		"Sentirsi necessari è miele, e so cosa sopporta un orso per il miele. Le punture si sentono dopo.",
		"Basta un 'potresti', appena colato dal favo, e mi dimentico che al mondo esistono le api.",
	},
	["cls.hunter.quest_complete.w36.why.010"] = {
		"cerca con gli occhi qualcos'altro da aggiustare, e le mani sono già mezze tese.",
		"stringe una fibbia già stretta, e deve fare la faccia severa alle proprie mani.",
		"si infila i pollici nella cintura, dove non possono offrirsi per nient'altro.",
	},
	["cls.hunter.quest_complete.w36.why.011"] = {
		"Di questa faccenda mi manca un pezzo. Mi resterà in testa come una lappola nella manica.",
		"Una cosetta non tornava, e adesso me la porto dietro. La sento a ogni passo.",
	},
	["cls.hunter.quest_complete.w36.why.012"] = {
		"Mi avanza una domanda. Si conserverà. Per forza.",
		"Volevo chiedere una cosa. Ormai è tardi: mi inventerò una risposta che mi piace.",
	},
	["cls.hunter.quest_complete.w36.why.013"] = {
		"Piume, una zuffa, un varco nella siepe: di storie trovo sempre la metà. Dovrei averci fatto l'abitudine, a non sapere come finiscono.",
		"E adesso, dall'altra parte, che ne sarà? Nemmeno le volpi mandano notizie.",
		"Come andrà a finire non lo saprò mai. La metto insieme alla volpe, alle due cornacchie e allo stivale spaiato.",
	},
	["cls.hunter.quest_complete.w36.why.014"] = {
		"continua a masticare qualche domanda, come una mucca alle prese con la seconda cena.",
		"comincia una domanda, non trova nessuno a cui spetti, e la manda giù.",
	},
	["cls.hunter.quest_complete.w36.why.015"] = {
		"Perché quello, perché allora, perché proprio io. Ho bussato a tre domande e non ha aperto nessuno.",
		"Ipotesi finora: una scommessa, un'eredità, un maiale molto testardo. Propendo per il maiale.",
		"C'è chi sa a cosa è servito tutto questo. Spero se lo goda.",
	},
	["cls.hunter.quest_complete.w36.why.016"] = {
		"Da dove stavo io sembrava giusto. E so bene quanto può cambiare una cosa, vista da pochi passi più a sinistra.",
		"Vorrei girarci intorno e vedere se anche dall'altro lato è una buona azione.",
	},
	["cls.hunter.quest_complete.w36.why.017"] = {
		"Chiedi al pastore, chiedi al lupo: avrai due belle risposte su cosa è giusto. Quella della pecora non me la porta mai nessuno.",
		"Era giusto? Il pastore dice di sì. Mi domando a chi altro avrei dovuto chiedere.",
		"Ogni recinto fa bene a uno e rovina la cena a un altro. Io sento sempre una campana sola.",
	},
	["cls.hunter.quest_complete.w36.why.018"] = {
		"Se è stato uno sbaglio, vorrei saperlo presto, finché posso rimediare.",
		"Ho fatto quel che mi era chiesto. Se andasse chiesto, è roba fuori dalla mia paga.",
	},
	["cls.hunter.quest_complete.w36.why.019"] = {
		"resta col peso indietro su un tallone, come su uno stagno ghiacciato che non ha ancora deciso.",
		"si guarda le mani, prima il palmo e poi il dorso, come un mercante a cui mostrano una moneta straniera.",
	},
	["cls.hunter.quest_complete.w36.why.020"] = {
		"Sposti un sasso e scoperchi una città intera di bestioline. Spero di aver rimesso tutti al loro posto.",
		"Cerco di lasciare le cose in modo che uno scricciolo possa tornarci. Giurarci, però, non posso.",
		"Chi ci viveva beato, in quel guaio, prima che lo sistemassi io? Qualcuno c'è sempre.",
	},
	["cls.hunter.quest_complete.w36.why.021"] = {
		"Scarica un mulo e per un po' camminerà ancora largo, per rispetto delle ceste. Io sto facendo lo stesso.",
		"Alla schiena non l'ha ancora detto nessuno. Continua a tirare qualcosa.",
	},
	["cls.hunter.quest_complete.w36.why.022"] = {
		"Continuo a cercare la cosa che dovevo ricordarmi. Non c'è più, e la testa seguita a tastarsi le tasche.",
		"Cosa tenevo d'occhio? Niente. Che strano.",
		"C'è un angolo di me che fa ancora la guardia. Gli darei il cambio, sapendo qual è.",
	},
	["cls.hunter.quest_complete.w36.why.023"] = {
		"fa un piccolo giro su sé {g:stesso|stessa}, non ne trova il motivo, e la scoperta pare piacevole.",
		"appoggia il piede con troppa forza, come chi si aspettava un altro gradino.",
		"per due passi ha le molle sotto i talloni, poi si ricorda della propria reputazione.",
	},
	["cls.hunter.quest_complete.w36.why.024"] = {
		"Ho l'impressione di aver lasciato qui qualcosa. Forse era la preoccupazione. Non correte a riportarmela.",
		"Se trovate in giro una preoccupazione, grande così, non è più mia.",
	},
	["cls.hunter.quest_complete.w36.why.025"] = {
		"Togli il campanaccio a una mucca e resterà lì un pezzo, in ascolto, a cercare se stessa.",
		"Ho smesso di avere qualcosa che mi suona al collo. Mi volto di continuo a vedere chi se n'è andato.",
		"C'è silenzio, dove prima c'era il lavoro. Come al pascolo, quando i campanacci sono scesi a valle.",
	},
	["cls.hunter.quest_complete.w36.why.026"] = {
		"Imparato stavolta: quale delle mie fibbie tintinna. Chissà da quanto fa la spia con tutti i cervi del mondo.",
		"Ne esco sapendo sui cardini delle porte una cosa in più. Questa, dove si consegna?",
	},
	["cls.hunter.quest_complete.w36.why.027"] = {
		"Chiedetemi cos'ho imparato. No? Riguarda le oche. Nemmeno adesso?",
		"Ho imparato una cosa inutile e vorrei tanto raccontarla.",
	},
	["cls.hunter.quest_complete.w36.why.028"] = {
		"Ogni lavoro mi lascia una briciola di sapere che nessuno aveva ordinato. Lo scoiattolo che è in me trova posto.",
		"Cosa intende la gente per 'qui vicino': da un tiro di sasso a un cambio di stivali. Sto facendo l'elenco.",
		"Meno la gente sa la strada, più allunga il braccio per indicartela. Questa l'ho imparata gratis.",
	},
	["cls.hunter.quest_complete.w36.why.029"] = {
		"ripete sottovoce una cosa nuova, per non perderla prima della prossima sosta.",
		"misura con due dita una cosa piccolissima, la confronta con un ricordo, e ne è {g:contento|contenta}.",
	},
	["cls.hunter.quest_complete.w36.why.030"] = {
		"Ringraziamenti non ne voglio mai. Mi piace solo vederli passare, come un cervo a cui non avrei tirato comunque.",
		"Non volere un grazie richiede più attenzione del previsto. Continuo a controllare quanto non lo voglio.",
	},
	["cls.hunter.quest_complete.w36.why.031"] = {
		"Niente grazie, per carità. Poi dovrei anche trovare una faccia adatta.",
		"Un grazie? No, no. Però l'avrei rifiutato benissimo, sia chiaro.",
	},
	["cls.hunter.quest_complete.w36.why.032"] = {
		"aspetta un po', niente di preciso, poi raccoglie lo zaino con una certa fretta.",
		"si imbarazza per una gentilezza che nessuno ha ancora fatto.",
	},
	["cls.hunter.quest_complete.w36.why.033"] = {
		"Del cuculo parlano tutti. Nessuno sa dirti quando ha sentito l'ultimo rampichino. So bene chi dei due sono io.",
		"Odio le cerimonie. Una piccola, però, piccolissima, tenuta a distanza, vicino a una porta?",
		"Me la svigno prima delle belle parole, e poi per tutta la strada mi domando quali sarebbero state.",
	},
	["cls.hunter.quest_complete.w36.why.034"] = {
		"Un buco nello steccato te lo dice da sé, dov'è. Quel che rode la gente, devi girarle intorno per un pezzo.",
		"Mi piace il lavoro con i bordi: tanto così di spago, tanto così di muro, e a casa.",
		"Meglio un ruscello intasato che un cugino col broncio. Nel ruscello almeno vedi cosa c'è.",
	},
	["cls.hunter.quest_complete.w36.why.035"] = {
		"Datemi guai con una testa e una coda. Sono quelli tondi che non so da che parte prendere.",
		"Perdite, buchi, roba finita sugli alberi: volentieri. Sentimenti: provate alla porta accanto.",
	},
	["cls.hunter.quest_complete.w36.why.036"] = {
		"Fatti trovare in un posto strano senza motivo e ti guardano storto. Di' che è per lavoro e ti reggono la scala.",
		"Il tasso, per ficcare il naso, deve scavare. A me basta dire che mi manda qualcuno.",
		"Metà del motivo per cui accetto: un lavoro è un lasciapassare per andare a vedere dietro le cose.",
	},
	["cls.hunter.quest_complete.w36.why.037"] = {
		"Il naso ce l'avrei ficcato comunque. Col lavoro, almeno, sembra educazione.",
		"Lavoro, questo? Io lo chiamavo curiosare col permesso.",
		"Lo dico piano: volevo solo dare un'occhiata.",
	},
	["cls.hunter.quest_complete.w36.why.038"] = {
		"Senza commissioni sarei una di quelle persone sedute su un ceppo, piene di opinioni. Ne conosco. Salutano con la mano.",
		"Se nessuno mi chiedesse mai niente, dove andrei? Vorrei dire lontano. Temo fino alla colazione.",
		"Togli le commissioni e cosa resta? Buoni stivali, qualche nodo, un'imitazione discreta dell'anatra.",
	},
	["cls.hunter.quest_complete.w36.why.039"] = {
		"C'è una persona per cui vorrei essere {g:scambiato|scambiata}. Quella non avrebbe brontolato. Il resto mi è venuto giusto.",
		"L'insetto stecco finge così bene che ci casca anche il cespuglio. Io ci provo con la gentilezza.",
		"L'ho fatto come l'avrebbe fatto una brava persona. Se vado avanti così, chi si accorge della differenza?",
	},
	["cls.hunter.quest_complete.w36.why.040"] = {
		"Macché buon cuore. È che non so tirare dritto. Se poi la gente confonde, confonda.",
		"Non dite in giro che ho il cuore tenero. Finisce che mi portano gattini.",
	},
	["cls.hunter.quest_complete.w36.why.041"] = {
		"La Madre Terra dà, e non l'ho mai sentita chiedere a che scopo. Io forse chiedo troppo, con la mole che ho.",
		"Non si butta niente, e vale anche per il lavoro. Ci sarà pure un uso per la stanchezza.",
	},
	["cls.hunter.quest_complete.w36.why.042"] = {
		"Una memoria lunga conserva ogni favore che ho fatto. I motivi, chissà perché, li perde per strada.",
		"Ho visto ghiande diventare ombra. Dovrei saper aspettare, per sapere come va a finire una commissione.",
		"Era giusto? Me lo richiederò quando gli alberelli saranno alti. Posso permettermi risposte lente.",
	},
	["cls.hunter.quest_complete.w36.why.043"] = {
		"Gli orchi hanno passato un mare e ricominciato con quel che avevano in mano. Io posso ricominciare dopo una commissione.",
		"Chi ha costruito partendo dalla terra rossa e nuda non ride dei lavori piccoli. Qualcuno avrà pur portato il primo secchio.",
	},
	["cls.hunter.quest_complete.w36.why.044"] = {
		"I loa vogliono sempre qualcosa in anticipo. Per questo lavoro, niente. Continuo a tastarmi addosso per capire cosa manca.",
		"Forse a qualche spirito è piaciuto quel che ho fatto. O forse fa il gentile finché non mi dice il prezzo.",
	},
	["cls.hunter.quest_complete.w36.why.045"] = {
		"Lo scalpello suona diverso quando la pietra è pronta. Le commissioni non suonano mai. Uno si ferma e spera.",
		"L'avrei rifatto finché non stava in bolla, richiesto o no. È la parte nanica di me, cioè quasi tutta.",
	},
	["cls.hunter.victory.w36.aim.001"] = {
		"Avevo previsto qualcosa che andasse a sinistra. Un giorno mi piacerebbe conoscerlo.",
		"Il mio piano funzionava, a patto che ogni cosa restasse dove l'avevo messa io.",
		"È filato tutto dritto, tranne la sinistra.",
	},
	["cls.hunter.victory.w36.aim.002"] = {
		"cerca il punto in cui il piano ha ceduto. Non deve andare lontano.",
		"ritrova il posto dove il piano ha smesso di funzionare, e ci gira intorno con rispetto.",
	},
	["cls.hunter.victory.w36.aim.003"] = {
		"Le effimere campano un giorno intero. Il mio piano le avrebbe invidiate.",
		"Se n'è andato giovane, quel piano.",
		"Povero piano. Aveva tutta la vita davanti.",
	},
	["cls.hunter.victory.w36.aim.004"] = {
		"Era meglio la seconda idea. Lo è sempre, e io non parto mai da quella.",
		"Perché l'idea brutta arriva sempre per prima?",
		"Prima la seconda idea. Da provare.",
	},
	["cls.hunter.victory.w36.aim.005"] = {
		"Un piano magnifico, contro un palo della staccionata.",
		"Qual era il piano? La parte prima che si muovesse qualcosa.",
		"Nella mia testa funzionava benissimo.",
	},
	["cls.hunter.victory.w36.aim.006"] = {
		"Mai dov'è: dove sta per essere. Insomma, campo tirando a indovinare.",
		"Dove sarà fra un attimo? Passo la vita su questa domanda e lo chiamo mestiere.",
		"Mi guadagno il pane indovinando dove andrà la roba.",
	},
	["cls.hunter.victory.w36.aim.007"] = {
		"La rana mette la lingua dove la mosca sta per passare. Niente scuola, niente conti, e mangia.",
		"Le rane i conti non li fanno. Io li faccio, e non mi tornano.",
		"Basta essere rana.",
	},
	["cls.hunter.victory.w36.aim.008"] = {
		"Farsi trovare alla porta prima che si apra: mirare è questo.",
		"Conta il passo che viene, mai quello di adesso.",
		"È come prendere un piatto al volo: la mano non va alla mensola.",
	},
	["cls.hunter.victory.w36.aim.009"] = {
		"studia un pezzo d'aria vuota dove qualcosa, un attimo dopo, avrebbe dovuto trovarsi.",
		"segue con gli occhi una linea immaginaria, ben oltre il punto in cui è finita.",
		"fissa con impegno il nulla, anzi un po' più a sinistra.",
	},
	["cls.hunter.victory.w36.aim.010"] = {
		"Ho battuto le ciglia, e ho il sospetto che fosse il pezzo bello.",
		"Un battito di ciglia è breve. Pare che là dentro succeda di tutto.",
		"Che cosa è successo mentre battevo le ciglia?",
	},
	["cls.hunter.victory.w36.aim.011"] = {
		"I gufi hanno una palpebra per battere le ciglia e una per dormire. A me è toccato il modello povero.",
		"Un gufo gli occhi li avrebbe tenuti aperti. Ma un gufo ha palpebre migliori.",
	},
	["cls.hunter.victory.w36.aim.012"] = {
		"batte le palpebre una dozzina di volte di fila: le aveva messe da parte.",
		"si rimette in pari con i battiti di ciglia.",
		"sbatte gli occhi come chi salda un debito in monetine.",
	},
	["cls.hunter.victory.w36.aim.013"] = {
		"Macché lacrime. È il prezzo di guardare fisso.",
		"Nessuna commozione: avevo scordato le palpebre.",
		"Ho qualcosa nell'occhio. Tutto lo scontro.",
	},
	["cls.hunter.victory.w36.aim.014"] = {
		"La cosa migliore che ho fatto è stata un incidente. Come ci si allena, per un incidente?",
		"Vorrei rifarlo uguale, se mai capirò che cos'era.",
		"Negli sbagli fortunati, devo dire, sto migliorando.",
	},
	["cls.hunter.victory.w36.aim.015"] = {
		"Un rimbalzo fortunato serve solo a chi ci sta vicino. Io ci stavo vicino.",
		"Bravura? Un rimbalzo. Però che rimbalzo.",
		"Benedetto rimbalzo.",
	},
	["cls.hunter.victory.w36.aim.016"] = {
		"Il gabbiano lascia cadere la conchiglia sul sasso finché qualcosa cede. Ci sono metodi più fini, ma non sono i miei.",
		"Buttala giù finché si rompe: per i gabbiani è un metodo, e pure per me.",
		"Scuola dei gabbiani: insistere finché si spacca.",
	},
	["cls.hunter.victory.w36.aim.017"] = {
		"ripassa due volte il pezzo fortunato e continua a non capire come sia andata.",
		"prova a spiegarsi il colpo di fortuna, rinuncia, e ha comunque la faccia contenta.",
	},
	["cls.hunter.victory.w36.aim.018"] = {
		"Le mani avevano già risolto mentre la testa stava ancora leggendo la domanda.",
		"Le mani lo sapevano. A me, nessuno ha detto niente.",
		"Prima le mani. La testa è arrivata dopo, piena di pareri.",
	},
	["cls.hunter.victory.w36.aim.019"] = {
		"Come ho fatto? Chiedetelo alle mani, io le porto solo in giro.",
		"Parlatene coi miei pollici, loro c'erano.",
		"Le mie mani non dicono una parola.",
	},
	["cls.hunter.victory.w36.aim.020"] = {
		"si guarda le mani come due garzoni presi a giornata che si sono rivelati in gamba.",
		"osserva i propri pollici con un rispetto nuovo.",
		"rivolge a ciascuna mano un piccolo saluto privato.",
	},
	["cls.hunter.victory.w36.aim.021"] = {
		"Se pensi a come scendi le scale, le scendi ruzzolando. Con le dita è uguale.",
		"I pollici rendono di più se non li guardi.",
		"Non guardare i pollici.",
	},
	["cls.hunter.victory.w36.aim.022"] = {
		"Quando mi concentro alzo un piede. Chissà dove crede di andare.",
		"Se mi concentro sto come una cicogna. Prima o poi qualcuno me lo dirà.",
		"Giù quel piede. Giù, ho detto.",
	},
	["cls.hunter.victory.w36.aim.023"] = {
		"Piede sinistro, un po' di contegno.",
		"Prima i piedi, lo dico sempre. I miei non ascoltano mai.",
		"I vizi calzano meglio degli stivali.",
	},
	["cls.hunter.victory.w36.aim.024"] = {
		"abbassa gli occhi, trova i piedi che puntano in due direzioni, e ne corregge uno.",
		"sposta il piede dietro di un palmo, là dove doveva stare fin dall'inizio.",
	},
	["cls.hunter.victory.w36.aim.025"] = {
		"Quando prendo la mira mi spunta la punta della lingua. Lo so da un pezzo, e non lo dico a nessuno.",
		"Avevo la lingua fuori, al solito. Speriamo facesse paura.",
		"Dentro la lingua. A mirare non serve.",
	},
	["cls.hunter.victory.w36.aim.026"] = {
		"Per queste cose non danno voti. Il mio, però, vorrei saperlo.",
		"Meno male che nessuno dà i voti.",
		"Sei su dieci. Da lontano, sette.",
	},
	["cls.hunter.victory.w36.aim.027"] = {
		"Lo svolazzo mi è costato. La prossima volta, uno svolazzo più piccolo.",
		"Meno fronzoli. Qualcuno sì, ma meno.",
	},
	["cls.hunter.victory.w36.aim.028"] = {
		"Il pavone, col vestito buono, non sa correre. Da ricordare, la prossima volta che mi viene voglia di strafare.",
		"Mettersi in mostra è una coda lunga: splendida, finché non devi voltarti in fretta.",
	},
	["cls.hunter.victory.w36.aim.029"] = {
		"Visto da destra è stato magnifico. Non mettetevi a sinistra.",
		"Sì, ma faceva scena?",
		"Ammirate il finale. Il resto è in riparazione.",
	},
	["cls.hunter.victory.w36.aim.030"] = {
		"si mette in posa per un ritratto che nessuno sta dipingendo.",
		"assume la posizione che avrebbe fatto figura nel momento migliore, con un certo ritardo.",
		"tiene una posa bellissima finché un ginocchio non protesta.",
	},
	["cls.hunter.victory.w36.aim.031"] = {
		"I battitori del grano picchiano a turno, e chi perde il tempo si prende il correggiato nell'orecchio. Io a un certo punto l'ho perso, e giù la testa.",
		"È come battere il grano: o tieni il tempo, o tieni giù la testa.",
	},
	["cls.hunter.victory.w36.aim.032"] = {
		"Tira, respira, tira. È come remare, ma il lago ribatte.",
		"Uguale al remo, con un lago più maleducato.",
	},
	["cls.hunter.victory.w36.aim.033"] = {
		"Col segone a due mani si tira e basta. Se spingi, si piega. E io spingo.",
		"Non si spinge la sega. Quante volte lo devo dire? Non si spinge.",
	},
	["cls.hunter.victory.w36.aim.034"] = {
		"continua a dondolare su un ritmo che si è già fermato.",
		"tiene il tempo ancora un poco, per una cosa finita.",
	},
	["cls.hunter.victory.w36.aim.035"] = {
		"Quest'arma tira un po' a destra. Anch'io. È un matrimonio riuscito.",
		"Ho parlato con l'arma. Dice che sono io.",
	},
	["cls.hunter.victory.w36.aim.036"] = {
		"Ho controllato l'arma. Non è colpa dell'arma.",
		"L'arma è in perfetto ordine. Speravo in notizie migliori.",
	},
	["cls.hunter.victory.w36.aim.037"] = {
		"La rondine si corregge fino al nido. Da sotto sembra una linea sola, pulita.",
		"Da abbastanza lontano, una fila di correzioni passa per eleganza.",
	},
	["cls.hunter.victory.w36.aim.038"] = {
		"La mano è stata sicura quando contava. Il resto è segatura.",
		"Precisa, quando serviva.",
	},
	["cls.hunter.victory.w36.aim.039"] = {
		"ha l'aria contenta per una cosa minuscola e molto tecnica.",
		"concede a un angolo della bocca un momento d'orgoglio professionale.",
	},
	["cls.hunter.victory.w36.aim.040"] = {
		"Con tutti gli scontri che ho visto, il mio gomito sinistro resta un estraneo.",
		"Anni di esercizio, e il gomito fa ancora di testa sua.",
	},
	["cls.hunter.victory.w36.aim.041"] = {
		"rifà tutto il movimento in miniatura, solo col polso.",
		"ripete un gesto, più piccolo e fatto meglio.",
		"corregge un polso, a futura memoria.",
	},
	["cls.hunter.victory.w36.fallen.001"] = {
		"Il piviere finge l'ala rotta per portarti lontano dalle uova, lo scricciolo strilla e basta. Tu che cosa avevi alle spalle, per valere tanto?",
		"Che cosa c'era, dietro di te?",
		"C'era di mezzo un nido? Non uno vero. Quello che ognuno ha da difendere.",
	},
	["cls.hunter.victory.w36.fallen.002"] = {
		"Tienitelo, il tuo pezzetto. Lo lascio come l'ho trovato, o quasi.",
		"Se il posto era tuo, riprendilo pure. Io non avevo intenzione di fermarmi.",
		"Era il tuo posto? Tutto tuo. Io vado.",
	},
	["cls.hunter.victory.w36.fallen.003"] = {
		"arretra dal punto che l'altro teneva così caro, come si esce in punta di piedi dall'orto di un vicino.",
		"restituisce a chi è caduto il suo pezzo di terreno.",
	},
	["cls.hunter.victory.w36.fallen.004"] = {
		"La ghiandaia ha un grido per la volpe e un altro per il gatto. Chissà quale verso toccava a me.",
		"Un verso per dire me doveva averlo. Vorrei sapere quant'era volgare.",
		"Come mi chiamava, a modo suo?",
	},
	["cls.hunter.victory.w36.fallen.005"] = {
		"Dalla parte sua io ero un odore di cuoio capitato lì, che non voleva saperne di andarsene.",
		"Per quello là, io ero una brutta stagione con gli stivali.",
	},
	["cls.hunter.victory.w36.fallen.006"] = {
		"Dovunque tu vada a finire, raccontala come ti pare. Chiedo solo qualche dito d'altezza in più.",
		"Nella tua versione, fammi più imponente.",
		"Esagera pure. Io lo farò di sicuro.",
	},
	["cls.hunter.victory.w36.fallen.007"] = {
		"Un nome m'avrebbe fatto comodo. Ho dovuto arrangiarmi con «ehi, tu».",
		"E tu saresti? Cioè, eri.",
		"Le presentazioni sono saltate. Ormai è tardi, direi.",
	},
	["cls.hunter.victory.w36.fallen.008"] = {
		"È a terra e io ho ancora rabbia, come il cane che abbaia al cancello quando il carro è già passato.",
		"Il carro è passato. Smettila di abbaiare al cancello.",
		"Ancora rabbia. Contro chi, poi? Il cancello?",
	},
	["cls.hunter.victory.w36.fallen.009"] = {
		"tira un calcio a niente di preciso, lo manca, e adesso ha due motivi per arrabbiarsi.",
		"guarda in cagnesco l'aria, in mancanza di una faccia.",
	},
	["cls.hunter.victory.w36.fallen.010"] = {
		"In questa parte non valgo niente. Gli animali non se l'aspettano, da me.",
		"È qui che la gente dice qualcosa, vero?",
		"Parole. No. Non ne ho.",
	},
	["cls.hunter.victory.w36.fallen.011"] = {
		"La volpe non ci fa sopra un discorso. La gazza sì, e chi ha mai stimato una gazza?",
		"Fai come la volpe: un'occhiata, e via.",
	},
	["cls.hunter.victory.w36.fallen.012"] = {
		"cerca una parola come si cerca una chiave, tastando tutte le tasche.",
		"sta per dire qualcosa, trova la casa vuota, e ripiega su una grattata al mento.",
		"non dice niente, per due volte.",
	},
	["cls.hunter.victory.w36.fallen.013"] = {
		"L'airone almeno ti guarda, prima di infilzarti. Impara dagli aironi.",
		"Perfino un airone ha più garbo di te, e gli aironi sono tremendi.",
		"Gli aironi mi hanno abituato troppo bene.",
	},
	["cls.hunter.victory.w36.fallen.014"] = {
		"Su un traghetto m'è toccata compagnia peggiore della tua. Di rado, però.",
		"Come compagnia ti metto un gradino sopra i calzini bagnati.",
		"Vuoi la verità? Ci sono ortiche più educate.",
	},
	["cls.hunter.victory.w36.fallen.015"] = {
		"Pendeva un poco, e sempre dalla stessa parte. Cominciavo quasi ad affezionarmi.",
		"Pendeva da un lato. Anch'io, quando la stanchezza è tanta.",
		"Quel modo di stare lo riconoscerei dovunque, e adesso non mi serve più.",
	},
	["cls.hunter.victory.w36.fallen.016"] = {
		"si mette per un momento come stava l'altro, per capire che cosa avesse davanti.",
		"prova la posa dell'altro. Tira un po' dappertutto.",
	},
	["cls.hunter.victory.w36.fallen.017"] = {
		"Un buon posto non resta mai vuoto. Fra poco ci starà qualcun altro, con la stessa sicurezza da padrone.",
		"Spero che il prossimo abbia un carattere migliore.",
		"Il posto troverà presto un nuovo padrone. Va sempre così.",
	},
	["cls.hunter.victory.w36.fallen.018"] = {
		"Le pulci ne sentiranno la mancanza, ammesso che fosse il genere di cosa che ha le pulci.",
		"A chi manca una vespa? A un'altra vespa, immagino.",
		"Perfino una vespa avrà qualcuno.",
	},
	["cls.hunter.victory.w36.fallen.019"] = {
		"aspetta un poco, caso mai venisse qualcuno a chiedere di chi è caduto.",
		"ascolta se arriva il passo di un amico di chi è caduto, e pare quasi che prepari una spiegazione.",
	},
	["cls.hunter.victory.w36.fallen.020"] = {
		"Darei un buon paio di stivali per metà di quella testardaggine, nelle salite lunghe.",
		"Con metà di quella cocciutaggine non tornerei indietro su nessuna salita.",
		"Aveva la testa più dura della mia. Mi secca ammetterlo.",
	},
	["cls.hunter.victory.w36.fallen.021"] = {
		"Ho strappato cardi che discutevano meno.",
		"Come cardo, saresti una meraviglia.",
		"Tu e le ortiche: stessa scuola.",
	},
	["cls.hunter.victory.w36.fallen.022"] = {
		"Come un rovo: spine piccole, giudizio niente, e non ti molla la manica. A me i rovi stanno simpatici.",
		"Tutto spine, niente giudizio. Io ai rovi voglio bene.",
	},
	["cls.hunter.victory.w36.fallen.023"] = {
		"I cervi bramiscono, si prendono a cornate, si spingono, e uno dei due se ne torna via col muso. Non poteva andare così?",
		"Il cervo sa perdere e andarsene. Fosse contagioso!",
		"Bastava che uno dei due se ne andasse col muso.",
	},
	["cls.hunter.victory.w36.fallen.024"] = {
		"Gli orsi, se batto le mani, se ne vanno. Gli orsi!",
		"Dovevi farti indietro. Chi ha un po' di sale in zucca si fa indietro.",
	},
	["cls.hunter.victory.w36.fallen.025"] = {
		"sta accanto a chi è caduto come a una veglia dove non si conosce nessuno.",
		"resta lì senza sapere dove mettere le mani, come i timidi ai funerali.",
	},
	["cls.hunter.victory.w36.fallen.026"] = {
		"schiocca piano la lingua, come con un cavallo nervoso, a chi di nervi non ne ha più.",
		"manda un verso basso, di quelli che calmano, un po' tardi per calmare qualcuno.",
		"parla con dolcezza, anche se è un po' tardi.",
	},
	["cls.hunter.victory.w36.fallen.027"] = {
		"sposta lo zaino un po' più in là, per lasciare spazio a chi è caduto.",
		"scosta una cinghia finita addosso a chi è caduto, piano, come da uno che dorme.",
	},
	["cls.hunter.victory.w36.fallen.028"] = {
		"guarda chi è caduto come un cuoco la pentola bruciata: arrabbiarsi è inutile, e un po' si arrabbia.",
		"aggrotta la fronte, come per un nodo che alla fine è toccato tagliare.",
	},
	["cls.hunter.victory.w36.fallen.029"] = {
		"Potendo scegliere, l'avrei guardato da un'altura con una mela in mano, e ne sarebbe uscito un bel racconto.",
		"Avrei preferito guardarlo da un'altura, con una mela.",
		"Meglio da lontano. Come quasi tutto.",
	},
	["cls.hunter.victory.w36.fallen.030"] = {
		"Chi è così di malumore, di solito, ha una spina da qualche parte. Mi sarebbe piaciuto trovarla.",
		"Scommetto su una spina. Spesso è quella.",
		"Una spina, un dente, un letto scomodo. La rabbia comincia da poco.",
	},
	["cls.hunter.victory.w36.fallen.031"] = {
		"Ogni animale ha un sasso preferito, o un ramo, o una pozza. Uno di quelli ha perso il padrone.",
		"E adesso quel sasso preferito di chi è?",
	},
	["cls.hunter.victory.w36.fallen.032"] = {
		"La sua specie se la caverà. Questo no, e io ho davanti questo.",
		"Altri simili ce ne saranno. Con quel preciso caratteraccio, no.",
		"Ce ne sono tanti uguali? Simili, forse. Uguali, nessuno.",
	},
	["cls.hunter.victory.w36.fallen.033"] = {
		"Con gli animali ci arrivo: la fame, i piccoli, un dente che duole. La gente, invece, ha le sue idee.",
		"La fame l'avrei capita. Qui sospetto un'idea.",
		"La gente! Datemi un tasso col mal di denti.",
	},
	["cls.hunter.victory.w36.fallen.034"] = {
		"Le parole le avevi, immagino. Ne bastava una.",
		"Bastava una parola. Anche una parolaccia.",
		"Il tasso non può spiegarsi. La tua scusa qual era?",
	},
	["cls.hunter.victory.w36.fallen.035"] = {
		"si dondola da un piede all'altro, come accanto a qualunque estraneo, caduto o no.",
		"ha soggezione perfino di un estraneo steso a terra.",
	},
	["cls.hunter.victory.w36.fallen.036"] = {
		"Forse c'è una pentola sul fuoco, e qualcuno rimetterà il coperchio, prima con stizza, poi senza più stizza.",
		"Chi rimette il coperchio sulla tua pentola, adesso?",
	},
	["cls.hunter.victory.w36.fallen.037"] = {
		"Un pezzo di mondo si è alzato, ha perso le staffe e si è rimesso giù. Io chi ringrazio?",
		"Si ringrazia, una frana?",
	},
	["cls.hunter.victory.w36.fallen.038"] = {
		"Niente da seppellire, niente da salare. Più in ordine di te non c'è nessuno.",
		"Torna a fare il paesaggio. Ti riusciva bene.",
		"Niente fossa, per te. Quello di cui eri fatto è già a casa.",
	},
	["cls.hunter.victory.w36.fallen.039"] = {
		"Una memoria lunga è una casa affollata. Gli troverò un posto vicino alla finestra.",
		"Fate spazio, voi che siete già lì dentro. C'è qualcun altro da ricordare.",
	},
	["cls.hunter.victory.w36.fallen.040"] = {
		"Agli orchi è toccato ricominciare, con la terra rossa per pavimento. A quello là non toccherà, e la cosa mi rode.",
		"Ricominciare è un dono, polvere rossa compresa. Io, quel dono, non l'avevo da dare.",
	},
	["cls.hunter.victory.w36.fallen.041"] = {
		"Un montone su una cengia cede il passo prima di te. Fra chi alleva montoni, è un complimento.",
		"Peggio di un montone su una cengia. Lo dico con affetto.",
		"Come montone avresti fatto carriera.",
	},
	["cls.hunter.victory.w36.gauge.001"] = {
		"Dare la colpa al vento riesce meglio all'aperto.",
		"Quando si sbaglia consiglio la luce, il vento, la cinghia e la colazione, in quest'ordine.",
		"Mi hanno urtato il gomito. Ero io, a quanto pare.",
	},
	["cls.hunter.victory.w36.gauge.002"] = {
		"La scusa migliore per un tiro sbagliato contiene un'ape. È breve, è credibile, e nessun'ape ha mai smentito.",
		"Se proprio non trovo altro, c'era un'ape.",
		"È stata l'ape.",
	},
	["cls.hunter.victory.w36.gauge.003"] = {
		"Io non sbaglio mai. A volte spavento il paesaggio.",
		"I miei tiri sbagliati sono avvertimenti. Ne regalo parecchi.",
		"I miei errori sono puramente decorativi.",
	},
	["cls.hunter.victory.w36.gauge.004"] = {
		"guarda l'arma con rimprovero, poi ha la decenza di prendersi metà della colpa.",
		"comincia a borbottare contro una cinghia, la guarda meglio e ritira l'accusa.",
		"fa il broncio all'arma, che non si difende.",
	},
	["cls.hunter.victory.w36.gauge.005"] = {
		"La fretta mi fa arrivare tardi. Come ci riesca, non lo so.",
		"Prima corro, poi aggiusto quello che ho fatto correndo. Addio tempo risparmiato.",
		"La fretta non è mai stata puntuale in vita sua.",
	},
	["cls.hunter.victory.w36.gauge.006"] = {
		"La polenta fatta in fretta si attacca al paiolo. Questo lavoro pure.",
		"Ho girato troppo in fretta, e quando giro troppo in fretta si attacca tutto.",
	},
	["cls.hunter.victory.w36.gauge.007"] = {
		"chiude una fibbia con grande lentezza, quasi a scusarsi di tutto il resto.",
		"fa una cosa piccola, piano, apposta, e sembra già stare meglio.",
	},
	["cls.hunter.victory.w36.gauge.008"] = {
		"Che fretta c'era? Non si raffredda mica la cena.",
		"Più piano. Adesso è facile dirlo.",
		"Nessuno aveva detto che era una gara.",
	},
	["cls.hunter.victory.w36.gauge.009"] = {
		"Prima si respira, poi si fa la parte difficile. Io continuo a invertirle.",
		"Ma ho respirato, in tutto questo?",
		"Dentro, fuori. Chi è che mi cambia l'ordine?",
	},
	["cls.hunter.victory.w36.gauge.010"] = {
		"trattiene il fiato a lungo, quando ormai non serve più a niente.",
		"si ricorda di respirare, e recupera gli arretrati.",
	},
	["cls.hunter.victory.w36.gauge.011"] = {
		"I pescatori di perle un fiato solo lo fanno durare un'eternità. Io lo spendo come la paga alla festa del paese.",
		"Un respiro avevo, e l'ho sperperato all'inizio.",
		"Col fiato ho le mani bucate.",
	},
	["cls.hunter.victory.w36.gauge.012"] = {
		"Mezzo secondo di dubbio. Ci stava dentro una scarpa allacciata.",
		"Quel mezzo secondo è stata la parte più lunga di tutta la faccenda.",
		"Il dubbio non ha educazione: entra giusto quando ho le mani occupate.",
	},
	["cls.hunter.victory.w36.gauge.013"] = {
		"Si sceglie. E poi si smette di scegliere.",
		"L'idea si cambia prima, oppure dopo. Durante costa caro.",
		"Una a caso. Ma subito.",
	},
	["cls.hunter.victory.w36.gauge.014"] = {
		"Vado, torno, vado, torno. È il ballo che fanno gli scoiattoli davanti ai carri.",
		"Mai fare lo scoiattolo a metà della carrareccia.",
		"Neanche lo scoiattolo sa decidersi, e sì che si arrampica molto meglio di me.",
	},
	["cls.hunter.victory.w36.gauge.015"] = {
		"borbotta sinistra, poi destra, poi sinistra, e manda a quel paese la faccenda.",
		"discute a mezza voce per conto proprio, e a quanto pare ha torto.",
	},
	["cls.hunter.victory.w36.gauge.016"] = {
		"Venti passi, avrei detto. Dipende da chi cammina.",
		"Saranno venti passi, per gambe molto corte.",
		"Con le distanze ci so fare. Sono i numeri che sbaglio.",
	},
	["cls.hunter.victory.w36.gauge.017"] = {
		"Tutto è più vicino, quando è arrabbiato.",
		"La rabbia accorcia il terreno. Dovrei tenerne conto, quando misuro.",
		"Chi è in collera arriva in anticipo.",
	},
	["cls.hunter.victory.w36.gauge.018"] = {
		"Il gatto fissa la mensola, si assesta, la fissa ancora, salta, e manca la mensola. Quanto lo capisco.",
		"Misuro come i gatti: a lungo, e male.",
		"Tutto quell'assestarsi, e manca sempre un palmo.",
	},
	["cls.hunter.victory.w36.gauge.019"] = {
		"misura con l'occhio da qui a lì, e zitto zitto toglie cinque passi.",
		"valuta la distanza, la rivaluta, e le due misure non vanno d'accordo.",
		"stima una distanza, la percorre, e il risultato lo tiene per sé.",
	},
	["cls.hunter.victory.w36.gauge.020"] = {
		"Misura due volte, dicono i falegnami. Le assi però stanno ferme.",
		"Misurerei due volte anch'io, se la roba se ne stesse buona sul banco.",
		"Misurare due volte? E quando?",
	},
	["cls.hunter.victory.w36.gauge.021"] = {
		"Per chi volesse imparare: fate il contrario della parte centrale.",
		"Guardatemi bene, e poi fate in un altro modo.",
		"Lezione finita. Imparate altrove.",
	},
	["cls.hunter.victory.w36.gauge.022"] = {
		"Che direi a un allievo? Ginocchia morbide, spalla tranquilla, e voltati quando ti faccio vedere.",
		"Saprei insegnarlo benissimo. Farlo è tutto un altro mestiere.",
	},
	["cls.hunter.victory.w36.gauge.023"] = {
		"Lezione numero uno: evitare. Numero due: se proprio tocca, prima.",
		"La lezione è questa: prima, più in basso, e con meno chiacchiere.",
	},
	["cls.hunter.victory.w36.gauge.024"] = {
		"spiega tutto sottovoce a un allievo che non c'è, saltando un passaggio.",
		"ammonisce col dito un allievo immaginario, poi anche {g:se stesso|se stessa}.",
	},
	["cls.hunter.victory.w36.gauge.025"] = {
		"Nel momento peggiore stavo pensando ai cucchiai.",
		"Perché i cucchiai? In mezzo a quel finimondo, perché i cucchiai?",
		"La testa sceglie bene i tempi. Lo zaino l'hai chiuso, mi chiede, mentre si muove tutto.",
	},
	["cls.hunter.victory.w36.gauge.026"] = {
		"C'è una voce, nella mia testa, che dice attenzione. Lo dice dopo.",
		"Qua dentro c'è uno che commenta tutto. Utile mai, puntuale sempre.",
	},
	["cls.hunter.victory.w36.gauge.027"] = {
		"Silenzio! Là dentro, dico. Nella mia testa.",
		"Grazie, testa, basta così. Chiamo io, se serve.",
	},
	["cls.hunter.victory.w36.gauge.028"] = {
		"si bussa alla tempia, come si bussa al muro di un vicino chiassoso.",
		"si preme un palmo sulla tempia finché là dentro smettono di parlare.",
	},
	["cls.hunter.victory.w36.gauge.029"] = {
		"Piedi. Respiro. Quell'altra.",
		"Tre cose da ricordare, e ricordavo che erano tre.",
		"Piedi, respiro, spalla. Due su tre, e non dico quali.",
	},
	["cls.hunter.victory.w36.gauge.030"] = {
		"Una cosa da tenere, una da buttare, una da aggiustare. Di più, e non aggiusto niente.",
		"Da tenere: l'inizio. Da buttare: i grugniti. Da aggiustare: quel che c'è in mezzo.",
	},
	["cls.hunter.victory.w36.gauge.031"] = {
		"recita un breve elenco di difetti, con una pausa a metà per prendere aria.",
		"ripete tre parole a fior di labbra, si blocca sulla seconda e ricomincia.",
	},
	["cls.hunter.victory.w36.gauge.032"] = {
		"Il ragno riaggiusta il filo che si è rotto. Io butto giù la ragnatela e metto il muso.",
		"Si è rotto un filo? Si rifà un filo. La ragnatela lasciala stare.",
	},
	["cls.hunter.victory.w36.gauge.033"] = {
		"Ho annaffiato tutto il campo per bagnare una rapa.",
		"Troppa fatica, e quasi tutta è finita accanto.",
	},
	["cls.hunter.victory.w36.gauge.034"] = {
		"Come i racconti degli zii: bell'inizio, bella fine, e in mezzo una palude.",
		"Poteva durare meno. Come quasi tutto.",
	},
	["cls.hunter.victory.w36.gauge.035"] = {
		"ripercorre lo scontro all'indietro e scende al primo errore.",
		"rifà tutto dalla fine al principio, come si disfa una cucitura.",
	},
	["cls.hunter.victory.w36.gauge.036"] = {
		"In anticipo pare uno sbaglio, in ritardo pare uno sbaglio, e in orario pare facile.",
		"A tempo, una volta. L'ho sentito nei denti.",
		"Troppo presto, troppo tardi, troppo presto. Il gallo è più puntuale.",
	},
	["cls.hunter.victory.w36.gauge.037"] = {
		"Lavorare meglio vuol dire finire prima. È l'unica vanità che vorrei tenermi.",
		"Se mi esercito, che sia per questo: che duri meno, per chiunque ci si trovi in mezzo.",
		"Che finisca prima. Ci si esercita per quello.",
	},
	["cls.hunter.victory.w36.gauge.038"] = {
		"fa una smorfia per una cosa passata da un po'.",
		"chiude gli occhi, rivede tutto, e li riapre prima del previsto.",
	},
	["cls.hunter.victory.w36.gauge.039"] = {
		"Se mai ne faranno una canzone, saltate la seconda strofa.",
		"Cantate il finale. Il resto, a bocca chiusa.",
	},
	["cls.hunter.victory.w36.gauge.040"] = {
		"Si può rifare dall'inizio? Ho appena capito come funziona.",
		"Adesso ho capito. Tipico.",
	},
	["cls.hunter.victory.w36.honor.001"] = {
		"Grazie è una parola strana, adesso. La dico come si dà una pacca a un cavallo: svelta, guardando altrove.",
		"Ringraziato. In fretta, prima che ne venisse fuori un discorso.",
		"Grazie, e basta così.",
	},
	["cls.hunter.victory.w36.honor.002"] = {
		"Chi mette trappole dice che un grazie tenuto in bocca va a male. E allora: grazie.",
		"Grazie. A voce alta, come usa chi mette trappole.",
	},
	["cls.hunter.victory.w36.honor.003"] = {
		"ringrazia verso chi è caduto, poi fa la faccia scura, come un contadino sorpreso a sfamare un randagio.",
		"borbotta un grazie e subito lo guarda storto.",
		"ringrazia chi è caduto, in tono burbero, una volta sola.",
	},
	["cls.hunter.victory.w36.honor.004"] = {
		"Di regola ringrazio. Tu però eri una seccatura da cima a fondo, e salto il passaggio.",
		"Grazie? Di questo? No.",
		"A te niente grazie. Una regola senza eccezioni s'annoia.",
	},
	["cls.hunter.victory.w36.honor.005"] = {
		"Se non c'è altro da portar via, mi porto via la lezione. Pesa poco e si conserva senza sale.",
		"Almeno la lezione. Quella non va a male.",
	},
	["cls.hunter.victory.w36.honor.006"] = {
		"No, non appendo un pezzo di te sopra un camino per spaventare gli ospiti.",
		"Niente ricordini. Poi tocca spolverarli.",
		"Se facessi collezione di qualcosa, sarebbero cucchiai.",
	},
	["cls.hunter.victory.w36.honor.007"] = {
		"Vorrei tenermi il modo in cui si muoveva, e non c'è chiodo che lo regga.",
		"Quello che merita non si appende: la svolta, lo scarto, quella strana mezza fermata.",
		"Tieni a mente come si muoveva. Il resto lascialo.",
	},
	["cls.hunter.victory.w36.honor.008"] = {
		"si accorge che una mano già cercava un ricordo da prendere, e la richiama vuota.",
		"cerca con gli occhi un ricordo da portar via, poi guarda lo zaino, e lascia perdere.",
		"non prende niente da appendere.",
	},
	["cls.hunter.victory.w36.honor.009"] = {
		"Le teste appese ai muri! C'è mai stato qualcuno che ci ha dormito bene, sotto?",
		"I muri servono per i cappelli.",
		"Una testa impagliata sopra la tavola, che ti fissa la minestra. No, grazie.",
	},
	["cls.hunter.victory.w36.honor.010"] = {
		"C'è chi lo fa per divertimento, con un servo dietro che porta il pranzo. Mi auguro che il pranzo finisca nel fiume.",
		"Per svago, e col cuscino per sedersi. A pensarci mi guasto l'umore più che a combattere.",
		"Col cestino della merenda. La merenda!",
	},
	["cls.hunter.victory.w36.honor.011"] = {
		"Lo sai che c'è chi lo fa per spasso? Di educato, su quelli, non ho niente da dire.",
		"Per sport? Compratevi una palla.",
		"È un gioco solo se hanno detto di sì tutte e due le parti.",
	},
	["cls.hunter.victory.w36.honor.012"] = {
		"Quelli che mettono un laccio e poi non tornano a guardare, con quelli potrei tenere il broncio un inverno intero.",
		"Un laccio abbandonato, per me, è la cattiveria vera. Questa era solo una lotta.",
		"Controllateli, quei lacci. Non chiedo altro.",
	},
	["cls.hunter.victory.w36.honor.013"] = {
		"I cancelli non li lascio aperti, quando passo. Questo è chiuso.",
		"Cancello chiuso, e chiavistello giù.",
	},
	["cls.hunter.victory.w36.honor.014"] = {
		"Dovrebbe finire come quando si toglie un laccio: guardi il posto, lo riguardi, e non lasci indietro il filo.",
		"Niente in sospeso. Nessun filo lasciato in giro.",
	},
	["cls.hunter.victory.w36.honor.015"] = {
		"Ti scaverei una fossa, ma ho un cucchiaio solo, e mi serve per la minestra.",
		"Niente pala. Posso offrirti un cucchiaio.",
		"Scusa se manca la fossa. Viaggio con poca roba.",
	},
	["cls.hunter.victory.w36.honor.016"] = {
		"Un punteruolo, filo cerato, fibbie di scorta, una scatola di grasso. E nessuna pala. Non mi piace quello che dice di me.",
		"Attrezzi per tutto. Per questo, niente.",
	},
	["cls.hunter.victory.w36.honor.017"] = {
		"prova il terreno col tacco, come si prova una porta, e lo trova chiuso.",
		"cerca intorno qualcosa per scavare, e trova in tutto due mani e un pettine.",
	},
	["cls.hunter.victory.w36.honor.018"] = {
		"I pastori giurano che il tasso mura i suoi morti in una stanza della tana, e lì non ci entra più. C'è gente che fa meno.",
		"Il tasso seppellisce i suoi, a dar retta ai pastori. Bravo il tasso.",
	},
	["cls.hunter.victory.w36.honor.019"] = {
		"Niente tacche. La mia cintura ha già abbastanza buchi.",
		"Il conto non lo incido. Quel cuoio non mi ha fatto niente di male.",
	},
	["cls.hunter.victory.w36.honor.020"] = {
		"fa un complimento a chi ha perso, a mezza bocca, e controlla in giro chi ha sentito.",
		"fa un complimento a chi è caduto, e si direbbe che gli costi caro.",
		"dice «niente male», pianissimo, rivolto a terra.",
	},
	["cls.hunter.victory.w36.honor.021"] = {
		"Che cosa devo a quello là? Uno sguardo dritto, e non farne una barzelletta a cena.",
		"Su questo, a cena, niente spiritosaggini.",
	},
	["cls.hunter.victory.w36.honor.022"] = {
		"Quando la racconterò non rifarò i tuoi versi. Ci rimetto il pezzo migliore.",
		"I versi non li rifaccio. Parola mia.",
	},
	["cls.hunter.victory.w36.honor.023"] = {
		"Un tempo, quando qualcosa cadeva, dicevo «mio». Poi, con gli anni, la parola mi è venuta a noia.",
		"«Mio». Non saprei dire quando ho smesso.",
	},
	["cls.hunter.victory.w36.honor.024"] = {
		"Fra i corvi, le formiche e me, di te non andrà sprecato niente.",
		"Una parte va ai corvi. È giusto così.",
		"Sprecarti? Le formiche non me la perdonerebbero.",
	},
	["cls.hunter.victory.w36.honor.025"] = {
		"parla all'animale caduto con quella voce bassa che con la gente non usa mai.",
		"dice la parola piana che si dice a una mucca dopo la mungitura, e resta finché non è detta bene.",
		"dice all'animale che è stato in gamba.",
	},
	["cls.hunter.victory.w36.honor.026"] = {
		"C'è sempre un tale, in locanda, che ti vorrebbe impagliare. Che si impagli una sedia.",
		"Di paglia non ti riempirà nessuno. Ci penso io.",
	},
	["cls.hunter.victory.w36.honor.027"] = {
		"Un giorno qualcuno ti scavò una buca come si deve e la spianò con cura. Mi spiace per quel lavoro buttato.",
		"Doveva essere una buona buca. Non avevano alcun diritto di aprirla.",
	},
	["cls.hunter.victory.w36.honor.028"] = {
		"Io c'ero per la seconda fine. Contava la prima, e chi ci fosse accanto non lo so.",
		"La fine vera l'ha avuta senza di me. Questa era solo una rammendatura.",
		"L'addio vero gliel'hanno già dato da un pezzo, spero.",
	},
	["cls.hunter.victory.w36.honor.029"] = {
		"parla un po' più forte del solito, come con i molto vecchi, e augura al morto una bella dormita lunga.",
		"augura ancora una volta buon sonno al morto.",
	},
	["cls.hunter.victory.w36.honor.030"] = {
		"Le parole buone le tengo per chi bruca l'erba.",
		"Un rospo, da me, una parola l'avrebbe. Tu no.",
		"Nemmeno una parola. Per te no.",
	},
	["cls.hunter.victory.w36.honor.031"] = {
		"al demone non concede né un grazie né una parola, solo parecchio spazio.",
		"fa un passo indietro, come dalla carne andata a male.",
	},
	["cls.hunter.victory.w36.honor.032"] = {
		"Grazie a te. E grazie alla Madre Terra, che ti aveva dato in prestito.",
		"Madre Terra, era cosa tua. Lo dico prima di ogni altra cosa.",
		"In prestito tu, in prestito io. Grazie.",
	},
	["cls.hunter.victory.w36.honor.033"] = {
		"Sulle pianure un grazie non detto te lo porti dietro, e pesa sempre di più. Lo dico subito: di pesi ne ho già.",
		"Il grazie va detto prima del primo passo. Sulle pianure si fa così.",
		"Grazie. Ecco, pesa già meno.",
	},
	["cls.hunter.victory.w36.honor.034"] = {
		"dice il ringraziamento per intero, alla Madre Terra e a chi è caduto, senza saltare niente per la fretta.",
		"ringrazia la Madre Terra, poi chi è caduto, e non mette fretta a nessuno dei due.",
	},
	["cls.hunter.victory.w36.honor.035"] = {
		"Nelle foreste antiche si rende il giusto anche alle spine. Questo è il tuo.",
		"Avevi più spine di tanti. Le foreste antiche ti avrebbero voluto bene.",
		"Anche le spine stanno nell'equilibrio. Ci stavi anche tu.",
	},
	["cls.hunter.victory.w36.honor.036"] = {
		"comincia un addio nel nome di Elune, e l'ultima parte la lascia dire al silenzio.",
		"dice mezzo addio. L'altra metà il silenzio la conosce.",
	},
	["cls.hunter.victory.w36.honor.037"] = {
		"In questo c'era onore. Non lo dico per gentilezza.",
		"Onore a te. L'avrei detto anche se vincevi tu, solo da terra.",
		"Onore a te. È tutto, e non è poco.",
	},
	["cls.hunter.victory.w36.honor.038"] = {
		"Stavolta niente baratto, loa. Non chiedo nulla, perciò non mandatemi il conto.",
		"Loa, questo ve lo do gratis. Non fateci l'abitudine.",
	},
	["cls.hunter.victory.w36.honor.039"] = {
		"Sulle isole dicono che uno spirito va lasciato ridendo, o ti viene dietro imbronciato. Io so solo quella del granchio.",
		"Una battuta, così non mi segue. Va bene: c'è un granchio che entra in un tamburo...",
	},
	["cls.hunter.victory.w36.honor.040"] = {
		"Il primo sorso della prossima birra è tuo. A berlo sarò io, s'intende: rispetto sì, stupidaggini no.",
		"Il primo sorso della prossima birra va a te, passando per la mia bocca.",
		"Un sorso a te, alla prossima birra. Il resto del boccale è mio.",
	},
	["cls.hunter.victory.w36.leave.001"] = {
		"fa tutto il giro {g:piegato|piegata} in due, in cerca di qualcosa grande come un'unghia.",
		"raccoglie una cosa così piccola che poteva mancare solo a chi l'aveva persa.",
		"intasca una cosina minuscola con un sollievo enorme.",
	},
	["cls.hunter.victory.w36.leave.002"] = {
		"Qualcosa l'ho perso. Che cosa, lo scoprirò quando mi serve.",
		"Per terra resta sempre quello che mi servirà fra un'ora.",
		"Tasta, tasta, tasta. Manca qualcosa.",
	},
	["cls.hunter.victory.w36.leave.003"] = {
		"Se trovate un ditale è mio. Sì, so cucire.",
		"Mio. Mio. Questo no. Questo sì, purtroppo.",
	},
	["cls.hunter.victory.w36.leave.004"] = {
		"Mai uscire da dove sono {g:entrato|entrata}. Se là c'è chi mi aspetta, che invecchi.",
		"Magari sulla via dell'andata c'è chi mi aspetta. Stia comodo.",
		"Se c'è un'altra uscita, voto per quella.",
	},
	["cls.hunter.victory.w36.leave.005"] = {
		"Si esce dall'altra parte. Ammesso che ci sia, l'altra parte.",
		"Da che parte sono {g:venuto|venuta}? Bene. Tutte tranne quella.",
	},
	["cls.hunter.victory.w36.leave.006"] = {
		"Il tasso scava la seconda porta prima di pensare al letto. Mi torna in mente ogni volta che di uscite ne vedo una sola.",
		"Prima la seconda porta. Saggio, il tasso.",
	},
	["cls.hunter.victory.w36.leave.007"] = {
		"parte da un lato, a beneficio di chi guarda, poi piega dall'altro.",
		"si avvia a sinistra con grande convinzione, e pochi passi dopo sta andando a destra.",
		"sceglie una direzione, non si fida, sceglie quella dopo.",
	},
	["cls.hunter.victory.w36.leave.008"] = {
		"Io terrei d'occhio l'uscita più corta. Quindi prendo la lunga, e niente mugugni.",
		"Giro lungo. Piedi, le lamentele dopo.",
	},
	["cls.hunter.victory.w36.leave.009"] = {
		"I bracconieri camminano all'indietro per ingannare i guardaboschi. La punta affonda dove dovrebbe il tacco, e vale una confessione.",
		"Chi va all'indietro calca la punta.",
	},
	["cls.hunter.victory.w36.leave.010"] = {
		"ripercorre i propri segni a ritroso per sei passi, e al settimo finisce col sedere per terra.",
		"prova ad andare all'indietro, con successo, finché i tacchi non si incontrano.",
	},
	["cls.hunter.victory.w36.leave.011"] = {
		"Cammina all'indietro, dicevano. Li inganni tutti, dicevano. Ahi.",
		"Andavo a ritroso per confondere la gente. Per ora confonde me.",
		"All'indietro, allora. Contro cosa vuoi che sbatta? Ah. Quello.",
	},
	["cls.hunter.victory.w36.leave.012"] = {
		"rimette un piede nel posto da cui era venuto, come si prova un coperchio su una pentola.",
		"ricalca i propri segni e scopre che all'andata il passo era più lungo.",
	},
	["cls.hunter.victory.w36.leave.013"] = {
		"Se là fuori c'è qualcosa che non si muove, come me, allora è una gara. Un respiro di più. E un altro.",
		"Basta restare immobili un po' più di chi sta facendo lo stesso.",
		"Il primo che si gratta perde. Io no.",
	},
	["cls.hunter.victory.w36.leave.014"] = {
		"Gli do il tempo di una canzone lenta. Senza la canzone.",
		"Un minuto ancora. L'ho detto anche un minuto fa, e avevo ragione.",
		"Due minuti. Poi si vede.",
	},
	["cls.hunter.victory.w36.leave.015"] = {
		"Se resto, forse li sento. Se vado, forse mi sentono. Odio le scelte alla pari.",
		"Andare o restare? I piedi dicono andare, ma non sono loro che ascoltano.",
		"Resto. Vado. Resto. Come cancello varrei poco.",
	},
	["cls.hunter.victory.w36.leave.016"] = {
		"lascia pendere la mascella, perché così si sente meglio, e somiglia un poco a una carpa.",
		"ascolta con le orecchie e anche con i gomiti.",
	},
	["cls.hunter.victory.w36.leave.017"] = {
		"Ma le statue come fanno? Per forza hanno quelle facce.",
		"Faccio il sasso da un'eternità. Quasi un minuto.",
		"Beati i sassi: a loro non prude niente.",
	},
	["cls.hunter.victory.w36.leave.018"] = {
		"Sst. Cosa? Niente. Continua pure, niente.",
		"Lasciatemi ascoltare. Sì, lo so che non parlava nessuno.",
		"Sst, stivali.",
	},
	["cls.hunter.victory.w36.leave.019"] = {
		"Era per conto suo, quello? Non l'ha mica detto.",
		"Tante creature girano in coppia. Non mi preoccupo, do solo un'occhiata.",
		"Aspettava compagnia? Vorrei saperlo prima che arrivi.",
	},
	["cls.hunter.victory.w36.leave.020"] = {
		"Se ce n'è un secondo, questo è il momento peggiore. Quindi adesso, immagino.",
		"Il secondo? No? Pensaci con calma.",
		"E il compare? Spesso c'è un compare.",
	},
	["cls.hunter.victory.w36.leave.021"] = {
		"Il furbo manda avanti l'altro e prende appunti. Lo so perché al suo posto farei così.",
		"Se ce n'era uno furbo, si è tenuto fuori. Io cerco il furbo.",
	},
	["cls.hunter.victory.w36.leave.022"] = {
		"tiene l'arma alzata per qualcuno che, finora, non è venuto.",
		"saluta sottovoce il lato vuoto, nel caso non lo fosse.",
	},
	["cls.hunter.victory.w36.leave.023"] = {
		"Mi sono {g:inventato|inventata} il secondo. Adesso mi tocca andare a controllare.",
		"Forse un secondo non c'è mai stato. Fra una settimana ci credo.",
		"Il mio secondo non esiste. E lo fa in gran silenzio.",
	},
	["cls.hunter.victory.w36.leave.024"] = {
		"I guai arrivano da dove non guardo. Allora guardo lì, e subito c'è un altro lì.",
		"Mi giro. Ora ho la schiena dall'altra parte. Mi rigiro.",
	},
	["cls.hunter.victory.w36.leave.025"] = {
		"Al posto vostro io verrei da sinistra. Siete a sinistra?",
		"Dunque, se il guaio fossi io, dove mi metterei? Ah. Qui.",
		"Destra? Sinistra? Un aiutino.",
	},
	["cls.hunter.victory.w36.leave.026"] = {
		"Ho trovato il punto da cui mi tenderei un agguato. È vuoto. Quasi mi offendo.",
		"Un nascondiglio perfetto, e dentro nessuno. C'è gente senza occhio.",
	},
	["cls.hunter.victory.w36.leave.027"] = {
		"guarda in alto prima che in basso, dato che i più si ricordano solo del secondo.",
		"trova il posto in cui avrebbe scelto di nascondersi, e lo squadra a lungo, senza simpatia.",
	},
	["cls.hunter.victory.w36.leave.028"] = {
		"I felini arrivano dall'alto, i cinghiali di fronte, i cugini di lato.",
		"Guarda su. Al su non pensa mai nessuno.",
		"Lassù? No. Laggiù? No. Dietro? Mah.",
	},
	["cls.hunter.victory.w36.leave.029"] = {
		"Un ospite rimette in ordine. Ma ero un ospite? L'invito non me lo ricordo.",
		"Entro senza invito, faccio un disastro e me ne vado. Se fossi una vespa, mi schiaccerebbero.",
	},
	["cls.hunter.victory.w36.leave.030"] = {
		"Io non spazzo. C'è un limite.",
		"Pulire? E con che cosa, con la manica?",
		"Era in disordine anche prima. Più o meno.",
	},
	["cls.hunter.victory.w36.leave.031"] = {
		"Il mio torna nella sacca, il resto rimane come sta. Le mie faccende domestiche finiscono qui.",
		"Prendo il mio. Il resto, dove sta.",
	},
	["cls.hunter.victory.w36.leave.032"] = {
		"comincia a cancellare un'impronta, scopre che è di qualcun altro e la lascia lì, con tante scuse.",
		"cerca in giro una scopa, invano.",
	},
	["cls.hunter.victory.w36.leave.033"] = {
		"Se lo copro, poi qualcuno ci entra passeggiando. No, resti brutto.",
		"Che faccia brutta impressione. Quella la capiscono tutti.",
		"Brutto ma chiaro. Resta così.",
	},
	["cls.hunter.victory.w36.leave.034"] = {
		"soffia una volta per terra, come su una mensola, e il resto lo lascia al tempo.",
		"strofina un segno, uno solo, e lascia che il resto si consumi da sé.",
	},
	["cls.hunter.victory.w36.leave.035"] = {
		"Questo punto me lo ricorderò per la cosa sbagliata. Va sempre così: un odore, un prurito, la fame che avevo.",
		"Se ne ricorderà la spalla. Io no.",
	},
	["cls.hunter.victory.w36.leave.036"] = {
		"Dieci paia di stivali e di me non resta niente.",
		"Dimenticami pure. Mi dicono che è facile.",
		"Una bella spazzata e sparisco.",
	},
	["cls.hunter.victory.w36.leave.037"] = {
		"si volta una volta sola, e il punto deve già cercarlo.",
		"dà un ultimo sguardo in giro, come si fa in una camera d'affitto.",
	},
	["cls.hunter.victory.w36.leave.038"] = {
		"In punta di piedi. Zitti zitti. E certo, adesso cigolano.",
		"Piano, pianissimo. Scric. Grazie, stivali.",
	},
	["cls.hunter.victory.w36.leave.039"] = {
		"Me ne vado, più piano di quanto vorrei. Chi ha fretta si fa guardare.",
		"Passo da commissione noiosa. Di una commissione noiosa non si ricorda nessuno.",
		"Piano. La gente noiosa è invisibile.",
	},
	["cls.hunter.victory.w36.leave.040"] = {
		"se ne va a tratti, qualche passo e una sosta, come chi attraversa una stanza piena di gente che dorme.",
		"si allontana senza un rumore, tranne uno.",
		"è già a metà strada quando il posto sembra accorgersene.",
	},
	["cls.hunter.victory.w36.leave.041"] = {
		"C'è chi incide un messaggio per chi verrà dopo. Il mio direbbe 'scusate'.",
		"Lascerei un avviso, ma 'ahia' come si scrive?",
	},
	["cls.hunter.victory.w36.leave.042"] = {
		"Dicono le guide che uno straccio appeso a un chiodo significa: qui è finita male. Da quando lo so, guardo due volte ogni straccio.",
		"Certe guide avvisano con gli stracci. Io, gli stracci, li guardo.",
	},
	["cls.hunter.victory.w36.limb.001"] = {
		"riapre del tutto l'occhio della mira soltanto alla terza strizzata.",
		"continua a strizzare l'occhio verso il nulla: mezza faccia non è stata avvisata.",
		"ha un occhio rimasto a mezz'asta.",
	},
	["cls.hunter.victory.w36.limb.002"] = {
		"L'occhio che tengo chiuso ha riposato fin dall'inizio. E adesso è lui che fatica a svegliarsi.",
		"Su, apriti anche tu. Il peggio te lo sei dormito.",
		"Aprirsi vale per entrambi, occhi miei.",
	},
	["cls.hunter.victory.w36.limb.003"] = {
		"guarda una cosa vicina, una lontana, poi la vicina, finché non diventano nitide tutte e due.",
		"fissa la propria mano finché non è nitida.",
	},
	["cls.hunter.victory.w36.limb.004"] = {
		"Da vicino mi sembra tutto enorme. Un momento: i miei occhi sono rimasti laggiù.",
		"Aspetta, da vicino non distinguo niente. Questa cos'è? Ah. La mia mano.",
	},
	["cls.hunter.victory.w36.limb.005"] = {
		"Un filo del cappuccio, proprio davanti a un occhio, e c'era dall'inizio. L'avevo preso per una crepa nel mondo.",
		"E alla fine mi ha sconfitto un ciglio.",
	},
	["cls.hunter.victory.w36.limb.006"] = {
		"si asciuga un occhio che lacrima con l'unica nocca che sembra pulita.",
		"batte le palpebre finché le lacrime di tutto quel fissare non si arrendono.",
		"si tampona un occhio umido, uno solo.",
	},
	["cls.hunter.victory.w36.limb.007"] = {
		"si strofina la riga che ha sulla guancia, dove qualcosa ha premuto troppo a lungo.",
		"porta stampata su una guancia la forma di una cucitura, netta come un sigillo.",
		"si cerca con due dita il solco sulla guancia.",
	},
	["cls.hunter.victory.w36.limb.008"] = {
		"Ho il segno sulla guancia? Premo troppo. Me lo ripete sempre lei, la guancia.",
		"Mi si è appiattita mezza faccia. Non dirmi quale.",
	},
	["cls.hunter.victory.w36.limb.009"] = {
		"Mi si è addormentata mezza faccia. Quella che mira, si capisce: l'altra non ha lavorato e sta benone.",
		"Non sento più la guancia. Se sorrido adesso, lo viene a sapere un lato solo.",
	},
	["cls.hunter.victory.w36.limb.010"] = {
		"ha ancora la fronte aggrottata, e non serve più da un pezzo.",
		"si spiana la fronte col pollice, come si stende una mappa.",
		"distende la fronte una ruga per volta.",
	},
	["cls.hunter.victory.w36.limb.011"] = {
		"si preme il palmo su un orecchio, lo stacca e ascolta se il ronzio se n'è andato.",
		"si tira un lobo, deglutisce forte e sta a sentire se cambia qualcosa.",
		"sbadiglia apposta, per stapparsi le orecchie.",
	},
	["cls.hunter.victory.w36.limb.012"] = {
		"Eh? No, niente, erano le mie orecchie.",
		"Più forte, chiunque parli. Nell'orecchio sinistro mi abita un grillo.",
		"C'è qualcosa che canta, o sono io?",
	},
	["cls.hunter.victory.w36.limb.013"] = {
		"Questo ronzio ha una nota tutta sua, alta e sottile: una zanzara che ha da ridire.",
		"Sento una zanzara che non c'è. Una vera, almeno, avrebbe la buona creanza di pungere.",
	},
	["cls.hunter.victory.w36.limb.014"] = {
		"si fa conca con la mano dietro un orecchio, poi dietro l'altro, e si tiene quello che funziona.",
		"volge in fuori l'orecchio buono e copre con la mano quello che ronza.",
	},
	["cls.hunter.victory.w36.limb.015"] = {
		"per guardare a sinistra gira tutto il corpo: il collo non collabora.",
		"gira testa, spalle e busto in un blocco solo, come un gufo montato male.",
		"per vedere cosa c'è dietro fa mezzo giro a passettini, col collo duro come un palo.",
	},
	["cls.hunter.victory.w36.limb.016"] = {
		"Un gufo riesce a guardarsi la schiena. Io arrivo alla spalla, se lei mi viene incontro. Chi l'ha deciso?",
		"Cosa darei per il collo di un gufo. Il mio va a sinistra, si lamenta, e lì finisce.",
	},
	["cls.hunter.victory.w36.limb.017"] = {
		"Mi si è bloccato il collo. Se mi cerchi, mettiti davanti.",
		"Da questa parte, per favore. A sinistra non giro più.",
		"La sinistra? Mai sentita nominare.",
	},
	["cls.hunter.victory.w36.limb.018"] = {
		"allunga una gamba, e un crampo gliela ripiega.",
		"pesta due volte contro un crampo, come si fa con i topi.",
		"resta su una gamba sola, da airone, finché il polpaccio non molla.",
	},
	["cls.hunter.victory.w36.limb.019"] = {
		"Gli aironi stanno su una zampa per ore. Io ho retto tre respiri, e solo per via di un crampo. I miei rispetti agli aironi.",
		"Con comodo, gamba. Tanto non scappo.",
	},
	["cls.hunter.victory.w36.limb.020"] = {
		"Ahi. Il polpaccio. Ahi. Niente, niente, passa.",
		"Questa gamba è convinta che la zuffa continui.",
	},
	["cls.hunter.victory.w36.limb.021"] = {
		"apre e chiude la bocca, un pesce sull'assito, finché la mascella non si sblocca.",
		"si sblocca la mascella col pollice.",
	},
	["cls.hunter.victory.w36.limb.022"] = {
		"Mi sono {g:morso|morsa} il labbro per tutto il tempo. Mi ha chiesto di smettere.",
		"Perché mi fa male il labbro? Ah. I denti. I miei.",
	},
	["cls.hunter.victory.w36.limb.023"] = {
		"annusa la borraccia, poi beve lo stesso.",
		"si tiene in bocca un sorso d'acqua, a guance gonfie, prima di mandarlo giù.",
		"capovolge la borraccia e aspetta che l'ultima goccia si decida.",
	},
	["cls.hunter.victory.w36.limb.024"] = {
		"si sciacqua la bocca, sputa, e il secondo sorso pare andare meglio.",
		"si versa un po' d'acqua nel palmo e ci mette dentro la faccia.",
		"bagna un angolo di stoffa e si pulisce una palpebra, poi l'altra.",
	},
	["cls.hunter.victory.w36.limb.025"] = {
		"esamina una vescica sul pollice, ospite che ha sbagliato porta.",
		"si soffia su un pollice con la vescica.",
		"si succhia una vescica, poi nasconde la mano in tasca.",
	},
	["cls.hunter.victory.w36.limb.026"] = {
		"Una vescica, nell'unico punto rimasto tenero. Sono brave esploratrici, le vesciche: il varco lo trovano sempre.",
		"Vescica nuova, a fianco del callo. Non poteva spostarsi di un capello?",
		"Salve, vescica. Non ci conosciamo.",
	},
	["cls.hunter.victory.w36.limb.027"] = {
		"si stacca dalla schiena la camicia fradicia con due dita e ci fa passare l'aria.",
		"ha un brivido, mentre il sudore si asciuga.",
		"si asciuga la nuca con un polsino più bagnato della nuca.",
	},
	["cls.hunter.victory.w36.limb.028"] = {
		"La mia camicia starebbe in piedi da sola. Forse a battersi è stata lei.",
		"Sudore, cuoio e spavento. Un cervo ci leggerebbe tutta la mia vita.",
	},
	["cls.hunter.victory.w36.limb.029"] = {
		"Meglio starmi un po' alla larga. È per il tuo bene: il mio odore lo sento anch'io.",
		"Quest'odore sono io. Chiedo scusa. In parte è la giacca.",
	},
	["cls.hunter.victory.w36.limb.030"] = {
		"si siede, e la faccia riferisce il parere delle anche.",
		"si siede su una fibbia, e si rialza molto più in fretta.",
		"si rialza in tre tempi, con una parolina per ciascuno.",
	},
	["cls.hunter.victory.w36.limb.031"] = {
		"Sedermi è stato un errore. Lasciatemi qui. Tornate con una carriola.",
		"Mi è venuto in mente di sedermi. Pessima idea.",
		"Datemi una mano ad alzarmi. No, più piano.",
	},
	["cls.hunter.victory.w36.limb.032"] = {
		"Posso stare mezza giornata dietro un sasso, e alzarmi come una rosa. Dopo una zuffa mi siedo un attimo, e ci vuole l'argano.",
		"Un attimo a sedere, e si è arrugginito tutto.",
	},
	["cls.hunter.victory.w36.limb.033"] = {
		"Qualcosa si è appiattito sotto di me. Era il pane. È sempre pane, solo più largo.",
		"Su cosa mi trovo a sedere? Fa' che sia la coperta.",
		"E così, adesso è una focaccia.",
	},
	["cls.hunter.victory.w36.limb.034"] = {
		"a un brontolio sordo porta la mano all'arma, poi abbassa gli occhi sulla propria pancia.",
		"posa una mano sulla pancia che brontola, come su un cane davanti alla porta.",
		"aspetta che quel brontolio si ripeta. Si ripete. È lo stomaco.",
	},
	["cls.hunter.victory.w36.limb.035"] = {
		"Un momento. Quel brontolio ero io.",
		"Non badare al brontolio. È solo la mia pancia, e non morde quasi mai.",
		"Macché orso. È la mia pancia.",
	},
	["cls.hunter.victory.w36.limb.036"] = {
		"È arrivata la fame. Avrà aspettato fuori che finisse il baccano, da persona educata.",
		"Niente fame, niente fame, niente fame, fame da lupi. Senza una via di mezzo.",
	},
	["cls.hunter.victory.w36.limb.037"] = {
		"Qualcosa con la crosta. Qualcosa che sia finito in un forno, e non per sbaglio. Basta cibo infilato su uno stecco.",
		"Una cipolla, un po' di sale e un posto dove appoggiare la schiena. Altro non chiedo.",
	},
	["cls.hunter.victory.w36.limb.038"] = {
		"si trova in una manica una striscia di carne secca, ci soffia sopra e comincia a masticare.",
		"mastica qualcosa di secco, con la calma di una mucca allo steccato.",
		"mangia in piedi, con una mano sempre libera.",
	},
	["cls.hunter.victory.w36.limb.039"] = {
		"spezza un tozzo di pane al terzo tentativo e comincia dalla metà più dura.",
		"mette via mezza mela per dopo. Il dopo arriva subito.",
	},
	["cls.hunter.victory.w36.limb.040"] = {
		"finalmente starnutisce, uno starnuto enorme, con tutto il corpo.",
		"starnutisce, adesso che si può.",
		"alza una mano per chiedere silenzio, e starnutisce.",
	},
	["cls.hunter.victory.w36.limb.041"] = {
		"Questo starnuto era lì dall'inizio, una rana sotto un secchio. Vai, rana, sei libera.",
		"Molto gentile da parte tua aspettare, starnuto.",
	},
	["cls.hunter.victory.w36.limb.042"] = {
		"ha un singhiozzo, si acciglia e non si muove più, casomai fosse stato un errore.",
		"singhiozza, con grande dignità.",
		"si ritrova col singhiozzo, e guarda male il punto da cui proviene.",
	},
	["cls.hunter.victory.w36.limb.043"] = {
		"trova una spina nella manica, poi il resto della famiglia.",
		"si sfila una spina dal palmo e la guarda con un certo rispetto.",
		"scaccia una scheggia dal pollice. Adesso sta sull'altro pollice.",
	},
	["cls.hunter.victory.w36.limb.044"] = {
		"chiede a un ginocchio se intende piegarsi, e aspetta la risposta.",
		"preme con le mani un ginocchio che trema, finché non smette.",
		"dice due parole secche a un ginocchio.",
	},
	["cls.hunter.victory.w36.limb.045"] = {
		"trova con un dito il punto che duole, poi con lo stesso dito se ne accerta.",
		"segue con un polpastrello il bordo di un livido, come una costa su una carta.",
		"tocca un livido, fa una smorfia, ritocca.",
	},
	["cls.hunter.victory.w36.limb.046"] = {
		"si raddrizza per gradi, uno sgabello pieghevole con la ruggine.",
		"si pianta i pugni sulle reni e ci si appoggia.",
		"si drizza, lo trova prematuro e resta un po' a mezza altezza.",
	},
	["cls.hunter.victory.w36.limb.047"] = {
		"ha ancora le ginocchia piegate, e fa così diversi passi.",
		"si allontana a schiena bassa, si ferma, si ricorda che esiste la posizione eretta.",
		"continua a stare giù, a ginocchia piegate, e non si capisce per cosa.",
	},
	["cls.hunter.victory.w36.limb.048"] = {
		"passa l'arma nell'altra mano, per cambiare dolore.",
		"abbassa un braccio rimasto alzato troppo a lungo, piano, come per non svegliarlo.",
	},
	["cls.hunter.victory.w36.mood.001"] = {
		"Ah, eccoti, paura. Ti sei persa tutto.",
		"Solo adesso arriva la paura, col fiatone, a chiedere che cosa è successo.",
		"In ritardo, come al solito. I cervi si spaventano prima: molto più pratico.",
	},
	["cls.hunter.victory.w36.mood.002"] = {
		"Un momento solo. Sto per spaventarmi.",
		"Paura, io? Ne riparliamo fra cinque minuti.",
		"Un attimo. Ecco lo spavento che arriva.",
	},
	["cls.hunter.victory.w36.mood.003"] = {
		"si appoggia a qualcosa, colpa di un pensiero arrivato fuori tempo.",
		"sobbalza, un minuto buono dopo che ce n'era motivo.",
		"rabbrividisce, tardi ma con impegno.",
	},
	["cls.hunter.victory.w36.mood.004"] = {
		"Il coniglio prima si blocca e poi scappa. Io prima combatto e poi mi blocco. Chi mi ha dato le istruzioni a rovescio?",
		"Prima la lotta, poi lo spavento. Un coniglio riderebbe di me.",
	},
	["cls.hunter.victory.w36.mood.005"] = {
		"ridacchia. Non è un suono dignitoso, e non è ancora finito.",
		"si preme la manica sulla bocca, e la risata esce dal naso.",
		"ride, smette, si acciglia, ride.",
	},
	["cls.hunter.victory.w36.mood.006"] = {
		"No, niente risate. È stata una faccenda seria.",
		"Chiedo scusa. È il silenzio: mi fa il solletico.",
		"Ah! Scusate. Ah, ah! Scusate.",
	},
	["cls.hunter.victory.w36.mood.007"] = {
		"Davanti alla tana di una volpe non mi scappa un fiato, e adesso non riesco a smettere di ridere.",
		"Che c'è da ridere? Niente. È proprio questo il bello.",
		"Anche le iene ridono così. Ho sempre sospettato che fossero i nervi.",
	},
	["cls.hunter.victory.w36.mood.008"] = {
		"Era una quaglia. Quella che si è sentita era una quaglia.",
		"Una risatina? Sarà stata una marmotta. Capita.",
		"Quaglia. Senza alcun dubbio, quaglia.",
	},
	["cls.hunter.victory.w36.mood.009"] = {
		"Ho davvero gridato 'prendi, rapa'? Sì. E forte.",
		"Con tutto quello che c'era da gridare, ho gridato il mio nome. Perché?",
		"Quello che ho strillato non era nemmeno una parola.",
	},
	["cls.hunter.victory.w36.mood.010"] = {
		"Qualunque cosa abbia gridato, era una citazione.",
		"Il grido di battaglia va rivisto, lo so.",
		"Il grido di battaglia, dimentichiamolo. Per favore.",
	},
	["cls.hunter.victory.w36.mood.011"] = {
		"ripensa al grido di battaglia, e si copre la faccia con tutte e due le mani.",
		"ripete sottovoce il grido di battaglia, e alla seconda metà fa una smorfia.",
		"ripensa a quel 'rapa' gridato a pieni polmoni, e strizza gli occhi.",
	},
	["cls.hunter.victory.w36.mood.012"] = {
		"Vivo di sussurri, e ho muggito come una vacca al cancello.",
		"Nel giro di un miglio non c'è anatra che non conosca la mia opinione.",
		"Addio, voce vellutata.",
	},
	["cls.hunter.victory.w36.mood.013"] = {
		"È finita? Verso la metà ho perso il filo.",
		"La parte centrale era un po' lunga.",
		"Si vede che anche un combattimento può annoiare. Le ballate non lo dicono mai.",
	},
	["cls.hunter.victory.w36.mood.014"] = {
		"Il prossimo può portare una sorpresa? Una qualunque. Un cappello.",
		"Lì in mezzo ho sbadigliato. Due volte. Spero non sia stata un'offesa.",
		"Quando viene il bello, fatemi un cenno.",
	},
	["cls.hunter.victory.w36.mood.015"] = {
		"fa uno sbadiglio largo come la porta di una cantina.",
		"si gratta un gomito e si guarda attorno, in attesa che annuncino qualcosa di meglio.",
	},
	["cls.hunter.victory.w36.mood.016"] = {
		"So guardare una tana vuota per mezza giornata. I combattimenti mi stancano al secondo minuto.",
		"Datemi un formicaio, piuttosto. Lì almeno c'è una trama.",
	},
	["cls.hunter.victory.w36.mood.017"] = {
		"I porri. Ecco che cosa mancava alla zuppa: i porri.",
		"Mi è venuto in mente sul più bello: nella zuppa ci andavano i porri.",
		"I porri!",
	},
	["cls.hunter.victory.w36.mood.018"] = {
		"Combatto meglio, se alla fine c'è la zuppa. C'è la zuppa?",
		"Se per questo mi spetta qualcosa, mi spetta una zuppa.",
		"Zuppa? No? Proprio niente zuppa?",
	},
	["cls.hunter.victory.w36.mood.019"] = {
		"annusa con speranza, casomai la vittoria avesse una cucina.",
		"fissa il vuoto con la tenerezza che di solito si riserva agli gnocchi.",
		"si guarda intorno in cerca di un cucchiaio.",
	},
	["cls.hunter.victory.w36.mood.020"] = {
		"Io non ho fame. Io sono un buco con intorno una cintura.",
		"Prima il pane, poi la gloria. O anche solo il pane.",
		"Mi mangerei la cinghia.",
	},
	["cls.hunter.victory.w36.mood.021"] = {
		"C'è chi sbatte le porte, chiama da una stanza all'altra e dorme beato. Vorrei dirgli due parole. Sottovoce.",
		"Ci voleva meno chiasso. Ci vuole quasi sempre.",
		"I gufi sbrigano tutto senza un rumore. Possibile che ci riescano solo loro?",
	},
	["cls.hunter.victory.w36.mood.022"] = {
		"Si potrebbe combattere un po' più piano? Le mie orecchie hanno delle opinioni.",
		"Che baccano! Una pentola giù per le scale ha più educazione.",
		"La prossima volta, più piano. Grazie.",
	},
	["cls.hunter.victory.w36.mood.023"] = {
		"Ho voglia di raccontarlo a qualcuno, purché non faccia domande.",
		"E a chi lo racconto? Chi capirebbe non sta mai a sentire le storie.",
		"Lo dirò a un cavallo. I cavalli non interrompono.",
	},
	["cls.hunter.victory.w36.mood.024"] = {
		"Hai... no, lascia stare. Però è stato bello.",
		"Chiedetemi com'è andata. Su. Uno qualunque.",
		"C'è qualcuno che vorrebbe stupirsi?",
	},
	["cls.hunter.victory.w36.mood.025"] = {
		"comincia a raccontare tutto alla borraccia, gesti compresi.",
		"si volta per dire qualcosa, sbaglia direzione, e lo dice lo stesso.",
	},
	["cls.hunter.victory.w36.mood.026"] = {
		"Speriamo che nessuno mi faccia i complimenti. Non so mai che faccia mettere.",
		"Niente congratulazioni, per carità. Mi toccherebbe star lì.",
		"Il complimento migliore? Lasciarmi in pace.",
	},
	["cls.hunter.victory.w36.mood.027"] = {
		"Niente folla, per favore. Con la folla non so più dove mettere le braccia.",
		"Se proprio volete applaudire, fatelo da più lontano.",
		"Gli applausi mi fanno inciampare.",
	},
	["cls.hunter.victory.w36.mood.028"] = {
		"si allontana di lato, come un gatto da un bagno che non ha chiesto.",
		"cerca un angolo in cui rallegrarsi in pace.",
	},
	["cls.hunter.victory.w36.mood.029"] = {
		"Me l'ero detto, io.",
		"Metà di me voleva scappare. Adesso quella metà paga da bere all'altra.",
		"La voce prudente, quella che ho in testa, si è fatta muta. Me la godo.",
	},
	["cls.hunter.victory.w36.mood.030"] = {
		"discute a mezza voce, vince, e sembra un po' dispiacersi per chi ha perso.",
		"borbotta una domanda, borbotta la risposta, e non è d'accordo.",
	},
	["cls.hunter.victory.w36.mood.031"] = {
		"Non pensare 'è stato facile'. Non pensarlo. Ecco, perfetto: l'ho pensato.",
		"C'è una parola per com'è andata, e io non la penso. Comincia per F.",
	},
	["cls.hunter.victory.w36.mood.032"] = {
		"Non ad alta voce! I guai, se li chiami, rispondono.",
		"Com'è andata non lo dico. Tocco ferro e basta.",
		"Piano. La fortuna ha il sonno leggero.",
	},
	["cls.hunter.victory.w36.mood.033"] = {
		"cerca del ferro da toccare, si accontenta del cuoio, e non sembra del tutto in pace.",
		"incrocia le dita dietro la schiena, con un certo ritardo.",
	},
	["cls.hunter.victory.w36.mood.034"] = {
		"I pescatori non lodano il pesce finché non è in padella. Io sto coi pescatori.",
		"L'uovo si loda quando è sodo. Il combattimento, la settimana dopo.",
	},
	["cls.hunter.victory.w36.mood.035"] = {
		"Grazie, fortuna. Non chiedo come hai fatto a trovarmi.",
		"Troppo gentile, fortuna. Attenta al gradino, uscendo. Oppure resta. Resta pure.",
		"Fortuna, prego, prima tu.",
	},
	["cls.hunter.victory.w36.mood.036"] = {
		"Un po' è stata fortuna. È entrata senza bussare, e le ho dato la sedia buona.",
		"La fortuna è come un pettirosso: guai ad allungare le mani.",
	},
	["cls.hunter.victory.w36.mood.037"] = {
		"fa un piccolo inchino compito al nulla, nel caso fosse la fortuna.",
		"muove le labbra in un grazie verso l'alto, poi uno verso il basso, per non sbagliare.",
	},
	["cls.hunter.victory.w36.mood.038"] = {
		"Alla fortuna devo qualcosa. Che cosa si porta, in questi casi? Non le carote.",
		"Che cosa mangia la fortuna? Vorrei lasciarle fuori una ciotola.",
	},
	["cls.hunter.victory.w36.mood.039"] = {
		"Da qualche altra parte una madre sta dicendo: e tu esci così, senza sciarpa?",
		"Una madre salterebbe la battaglia e chiederebbe delle calze.",
		"Qualsiasi madre, a vedermi, andrebbe a prendere un panno bagnato.",
	},
	["cls.hunter.victory.w36.mood.040"] = {
		"Se passa l'esattore, stavo facendo ginnastica.",
		"L'esattore chiederebbe del guadagno. Nessuno. Lo scriva: nessuno.",
		"Questo sorriso? Un regalo. Esentasse.",
	},
	["cls.hunter.victory.w36.mood.041"] = {
		"Che cosa scriverebbe di me un esattore? Un'arma, usata. Una cintura, usata. Un sorriso, non dichiarato.",
		"Sto sorridendo. Speriamo non ci sia la tassa.",
	},
	["cls.hunter.victory.w36.mood.042"] = {
		"Sì, avevo mangiato. No, l'ora non l'ho aspettata.",
		"Sì, sì, prima di cena mi lavo le mani.",
	},
	["cls.hunter.victory.w36.mood.043"] = {
		"C'è un pisolino col mio nome sopra, e intendo trovarlo.",
		"I ghiri dormono mezzo anno, e a nessuno viene da chiamarli pigri.",
		"Prima un pisolino. Poi tutto il resto.",
	},
	["cls.hunter.victory.w36.mood.044"] = {
		"Se mi cercate sto laggiù, in orizzontale, a riflettere.",
		"Svegliatemi per la cena. Per la gente armata, lasciatemi dormire.",
	},
	["cls.hunter.victory.w36.mood.045"] = {
		"guarda un pezzo di pavimento piano come altri guardano un letto di piume.",
		"saggia lo zaino con una mano, per sentire se è morbido. Poi con una guancia.",
	},
	["cls.hunter.victory.w36.mood.046"] = {
		"Che strano. Ho vinto, e mi sento grande come uno scricciolo.",
		"È tutto finito e il mondo non se n'è accorto. In fondo mi piace, essere così poca cosa.",
		"Una pulce addosso a qualcosa di immenso. Mi sento così, ed è riposante.",
	},
	["cls.hunter.victory.w36.mood.047"] = {
		"sembra occupare meno posto di un momento fa.",
		"stringe i gomiti, come un ospite in mezzo ai piatti buoni.",
	},
	["cls.hunter.victory.w36.mood.048"] = {
		"Mi sento come il topo che starnutisce e vede cadere il gatto.",
		"Era quasi tutto più grosso di me. Il rumore, di sicuro.",
	},
	["cls.hunter.victory.w36.mood.049"] = {
		"Le candele! Dovevo comprare le candele.",
		"Filo, sale, candele. Lo sapevo che c'era una terza cosa.",
		"Guarda che cosa ci voleva per ricordarmi le candele. Una battaglia intera.",
	},
	["cls.hunter.victory.w36.mood.050"] = {
		"Ho lasciato qualcosa sul fuoco?",
		"Il paiolo. L'ho tolto, il paiolo? Ma ce l'ho, un paiolo?",
		"Sento odore di bruciato. Nei ricordi.",
	},
	["cls.hunter.victory.w36.mood.051"] = {
		"si dà una manata sulla fronte. Con la battaglia non c'entra niente.",
		"si blocca di colpo: un pensiero improvviso, e a giudicare dalla faccia riguarda il bucato.",
	},
	["cls.hunter.victory.w36.mood.052"] = {
		"Ci ho fatto sopra una strofa. Una sola. No? No.",
		"Per queste occasioni ho una canzone. È corta. È il suo pregio maggiore.",
	},
	["cls.hunter.victory.w36.mood.053"] = {
		"canta una strofa di qualcosa, stonando parecchio, e al mondo risparmia la seconda.",
		"attacca una marcia trionfale, e si perde nel punto difficile.",
	},
	["cls.hunter.victory.w36.mood.054"] = {
		"Hai sentito che cosa ho gridato? No? Bene. Nemmeno io.",
		"Tu non hai sentito niente. Io quella cosa non l'ho mai gridata.",
	},
	["cls.hunter.victory.w36.mood.055"] = {
		"Mi guarda. Sa del grido di battaglia.",
		"La bestia, almeno, non può ripetere quello che ho gridato.",
	},
	["cls.hunter.victory.w36.mood.056"] = {
		"Alla bestia racconto tutto il combattimento. C'era anche lei. Mi lascia parlare.",
		"Qualunque cosa racconti, la bestia ha la faccia di chi ne ha sentite di peggio.",
	},
	["cls.hunter.victory.w36.mood.057"] = {
		"spiega la battaglia alla bestia, gesti compresi, e sbaglia due particolari.",
		"chiede un parere alla bestia, aspetta, e pare che la risposta vada bene.",
	},
	["cls.hunter.victory.w36.mood.058"] = {
		"Qui c'è già qualcuno che pensa alla cena. E anche la bestia.",
		"Mangiare. Lo pensa la bestia, lo penso io. Questa è conversazione.",
		"Due stomaci, una sola idea.",
	},
	["cls.hunter.victory.w36.mood.059"] = {
		"Pisolino? Io voto sì. Chi tace acconsente. Approvato.",
		"Tu fai la guardia mentre io dormo, e poi... no, il piano è tutto qui.",
	},
	["cls.hunter.victory.w36.mood.060"] = {
		"La bestia sembra calmissima. Sono io che ci ripenserò per una settimana.",
		"La mia paura arriva in ritardo. La sua, se c'era, è già andata a casa.",
	},
	["cls.hunter.victory.w36.mood.061"] = {
		"Niente paura? Nemmeno un po'? Potresti mentire, per cortesia.",
		"Hai avuto paura? Nemmeno io. Però resta qui vicino.",
		"Che calma. Insegnami come si fa.",
	},
	["cls.hunter.victory.w36.mood.062"] = {
		"ridacchia, si accorge che la bestia guarda, e si ricompone con gran dignità.",
		"scoppia a ridere, e la bestia si sposta un po' più in là.",
	},
	["cls.hunter.victory.w36.mood.063"] = {
		"Non giudicare la canzone. Ha una strofa sola.",
		"Te la canto? No? Tutti critici, qui.",
	},
	["cls.hunter.victory.w36.mood.064"] = {
		"Potrebbe andare ovunque, e resta con me. Mi inorgoglisce più della vittoria.",
		"Accanto alla bestia ho sempre l'impressione di avere addosso troppi vestiti.",
	},
	["cls.hunter.victory.w36.mood.065"] = {
		"Io e la bestia non siamo d'accordo su chi ha fatto di più. Sta vincendo lei, e non ha detto niente.",
		"Vince tutte le discussioni perché non ne comincia nessuna.",
	},
	["cls.hunter.victory.w36.sign.001"] = {
		"A dormire a un quarto di miglio, mi sarei {g:alzato|alzata} a sedere.",
		"Chi sonnecchiava a un quarto di miglio adesso è sveglio e di cattivo umore.",
		"Una persona l'ho svegliata. Resta da sapere chi.",
	},
	["cls.hunter.victory.w36.sign.002"] = {
		"Una campana per il pranzo dava meno nell'occhio.",
		"Baccano. Baccano, baccano e baccano.",
		"Altro che passo felpato.",
	},
	["cls.hunter.victory.w36.sign.003"] = {
		"Le grida non vanno lontano. Sono i tonfi che viaggiano, e da sotto una coperta è su quelli che mi farei domande.",
		"Un grido muore giovane. Un tonfo fa strada.",
		"Sordo e basso: quello sì che viaggia.",
	},
	["cls.hunter.victory.w36.sign.004"] = {
		"muove le labbra su un numero di passi, ci pensa e lo aumenta parecchio.",
		"calcola fin dove può arrivare un rumore del genere, e la risposta non sembra gradita.",
	},
	["cls.hunter.victory.w36.sign.005"] = {
		"Ma chi è che lavora facendo tutto questo chiasso? Non rispondete.",
		"L'avrebbe sentito pure un tasso sordo.",
		"Se è arrivato fino alla valle accanto, chiedo scusa alla valle accanto.",
	},
	["cls.hunter.victory.w36.sign.006"] = {
		"Vuoi sapere quanto è grande un posto? Fai baccano e ascolta cosa torna indietro.",
		"Uno strillo misura un posto meglio di uno spago.",
	},
	["cls.hunter.victory.w36.sign.007"] = {
		"Un pipistrello, da tutto quel fracasso, che cosa capisce? Un muro. Un muro enorme.",
		"Per un pipistrello ho appena fatto un disegno orrendo.",
		"Il pipistrello che ha sentito tutto adesso ha mal di testa.",
	},
	["cls.hunter.victory.w36.sign.008"] = {
		"Era l'eco, o c'è qualcuno che mi dà ragione?",
		"Eco, se sei tu, di' qualcosa che non ho detto io.",
		"C'è nessuno? Solo io? Meno male, mi sopporto.",
	},
	["cls.hunter.victory.w36.sign.009"] = {
		"schiocca la lingua una volta sola e ascolta che cosa ne fa il posto.",
		"fa un versetto, aspetta che torni indietro e poi aspetta un altro po'.",
	},
	["cls.hunter.victory.w36.sign.010"] = {
		"Olio per le armi, sudore, pesce affumicato. Tanto valeva firmare.",
		"Qui ci sono due odori, e il più forte l'ho portato io.",
		"Chi ha naso ormai mi conosce.",
	},
	["cls.hunter.victory.w36.sign.011"] = {
		"I segni se ne andranno molto prima dell'odore. Chi copre i propri passi all'odore non pensa mai.",
		"Un segno lo spazzi via. L'odore si ferma a cena.",
	},
	["cls.hunter.victory.w36.sign.012"] = {
		"Puah. Qualunque cosa sia, lei resta e io no.",
		"Con la bocca. Si respira con la bocca.",
		"Che cos'è quest'odore? No, preferisco il dubbio.",
	},
	["cls.hunter.victory.w36.sign.013"] = {
		"Lo spavento sa di acido, come il latte che sta per andare a male. Vorrei tanto credere che non venga da me.",
		"Odore acido: è spavento. Di chi, non lo chiedo.",
	},
	["cls.hunter.victory.w36.sign.014"] = {
		"si annusa una manica, poi l'altra, e le tiene tutte e due un po' più lontane.",
		"porta il polsino al naso, poi porta il naso altrove.",
		"si annusa il colletto, e se ne pente.",
	},
	["cls.hunter.victory.w36.sign.015"] = {
		"Un bambino la spiegherebbe subito: ha starnutito un gigante.",
		"Chiedi a un bambino che cos'è successo: un drago, due draghi e un matrimonio.",
		"È stato un gigante col raffreddore. Lo dico anch'io.",
	},
	["cls.hunter.victory.w36.sign.016"] = {
		"Una pattuglia dirà otto banditi. Le pattuglie dicono sempre otto banditi.",
		"Dai tre strisciate a una pattuglia e lei ti trova un esercito.",
		"Otto banditi, diranno. Lusinghiero.",
	},
	["cls.hunter.victory.w36.sign.017"] = {
		"A giudicare dai segni peso il doppio. La colpa è dello zaino.",
		"Chi mi legge da qui andrà in cerca di qualcuno di enorme.",
		"Quanto peso! Almeno per terra.",
	},
	["cls.hunter.victory.w36.sign.018"] = {
		"Mettiamo che io arrivi adesso. Che penserei? Penserei: fai il giro largo.",
		"Guardalo da fuori. Ci entrerei, io, qui dentro? Manco per idea.",
		"A vederlo da fuori si capisce una cosa sola: qualcuno è maldestro.",
	},
	["cls.hunter.victory.w36.sign.019"] = {
		"A chi passa dopo: sembra peggio di com'è stato. No, sembra giusto.",
		"Chi viene dopo passi sui bordi e non tocchi niente.",
	},
	["cls.hunter.victory.w36.sign.020"] = {
		"si allontana di poco, ritorna come farebbe un estraneo, e l'impressione non è buona.",
		"esamina il posto come un compratore poco convinto del tetto.",
	},
	["cls.hunter.victory.w36.sign.021"] = {
		"Quella strisciata è una macchia d'inchiostro. Il resto sono errori di ortografia.",
		"Qui scrivevo in bella copia. Laggiù avevo fretta.",
		"Una macchia, due cancellature, nessuna firma.",
	},
	["cls.hunter.victory.w36.sign.022"] = {
		"Piede sinistro, ma chi ti ha insegnato a scrivere?",
		"Quel tacco lo riconoscerei ovunque. È il mio, e striscia.",
		"Guarda lì. Scarabocchi.",
	},
	["cls.hunter.victory.w36.sign.023"] = {
		"Sul terreno molle l'impronta più profonda è sempre quella di chi si è fermato a pensare.",
		"Il dubbio pesa più di uno zaino pieno.",
	},
	["cls.hunter.victory.w36.sign.024"] = {
		"segue una lunga strisciata fin dove finisce, e ci resta un po' male.",
		"legge per terra come si legge un conto: prima in fretta, poi piano.",
		"guarda il suolo di sbieco, come si guarda una tavola in cerca di briciole.",
	},
	["cls.hunter.victory.w36.sign.025"] = {
		"misura una strisciata con il proprio piede, tacco e punta, e alla fine manca uno stivale.",
		"accosta lo stivale a uno striscio, e si vede che avrebbe preferito un'altra misura.",
	},
	["cls.hunter.victory.w36.sign.026"] = {
		"Fibbia, coltello, cucchiaio... e il cucchiaio?",
		"Che nessuno si muova: m'è caduto un bottone.",
		"Di bottoni, prima, ne avevo sei.",
	},
	["cls.hunter.victory.w36.sign.027"] = {
		"La cosa peggiore da perdere in giro è un nodo. Ognuno li fa con il proprio accento.",
		"Perdi un nodo e ti riconoscono dalla parlata.",
	},
	["cls.hunter.victory.w36.sign.028"] = {
		"Che cos'è che dondola? Ah. La mia cinghia.",
		"Ho visto un guizzo. Ero io.",
		"Chi va là? Ah. La mia manica.",
	},
	["cls.hunter.victory.w36.sign.029"] = {
		"L'occhio corre dietro a quello che si muove. Io cerco quello che si è appena fermato.",
		"Che cosa si muoveva, prima che mi girassi? È quello che va trovato.",
		"Lascia stare chi si muove. Chi si è fermato?",
	},
	["cls.hunter.victory.w36.sign.030"] = {
		"aspetta che l'ultima cosuccia abbia finito di rotolare, pendere o assestarsi.",
		"sfida un punto vuoto a chi abbassa prima lo sguardo, e vince.",
	},
	["cls.hunter.victory.w36.sign.031"] = {
		"Calma, tutti quanti. Polvere, cinghie, io.",
		"Se si muove, o è roba mia o sono guai.",
		"Tutto ciò che penzola smetta di penzolare.",
	},
	["cls.hunter.victory.w36.sign.032"] = {
		"Si muovono ancora tre cose. A due so dare un nome.",
		"Quella è la manica, quello è il mio fiato. E quello?",
	},
	["cls.hunter.victory.w36.sign.033"] = {
		"Se qui c'è qualcosa per una mosca, la mosca lo sa già.",
		"Nessun corriere viaggia come una mosca.",
		"Prima le mosche, poi i topi, poi qualcuno con un modulo da riempire.",
	},
	["cls.hunter.victory.w36.sign.034"] = {
		"Un avvoltoio guarda soprattutto altri avvoltoi. Uno scende, il vicino si chiede perché, e presto lo sa tutto il cielo.",
		"Al quarto avvoltoio anche un mercante capisce che è successo qualcosa.",
	},
	["cls.hunter.victory.w36.sign.035"] = {
		"Degli spazzini non voglio sentir parlare male. Senza di loro, un prato lo attraversi col naso tappato.",
		"Io sporco. I corvi riordinano.",
	},
	["cls.hunter.victory.w36.sign.036"] = {
		"scaccia una mosca che è ancora per strada.",
		"lascia il resto alle piccole bocche che verranno, senza metter loro fretta.",
	},
	["cls.hunter.victory.w36.sign.037"] = {
		"I corvi si ricordano le facce. Spero di figurare fra gli innocui che portano la cena.",
		"Qualche corvo avrà un'opinione su di me.",
	},
	["cls.hunter.victory.w36.sign.038"] = {
		"si accovaccia a chiedere il parere dello scarafaggio più vicino, e sembra tenerne conto.",
		"lascia che una formica finisca di attraversare, prima di fare mosse avventate.",
	},
	["cls.hunter.victory.w36.sign.039"] = {
		"Fatemi vedere un topo che torna ai fatti suoi e io torno ai miei.",
		"Mi fido più dei nervi di un topo che dei miei.",
		"Di topi, niente. Allora non mi muovo neanch'io.",
	},
	["cls.hunter.victory.w36.sign.040"] = {
		"Il ragno non rammenda finché non è sicuro che dalla tela non passi più nessuno. Vorrei vedere un ragno che rammenda.",
		"Se i ragni cuciono, allora ci credo.",
	},
	["cls.hunter.victory.w36.sign.041"] = {
		"Quanto aspetta un topo? Più di quanto creda un gatto, e meno di quanto vorrei.",
		"Cento respiri. I miei o quelli del topo?",
	},
	["cls.hunter.victory.w36.strap.001"] = {
		"si accorge di avere una cinghia fra i denti, e se la toglie.",
		"si leva di bocca una striscia di cuoio e studia i segni dei morsi.",
	},
	["cls.hunter.victory.w36.strap.002"] = {
		"chiude piano una fibbia che penzolava, come il cancello dopo che sono passate le vacche.",
		"riaggancia una fibbia che sbatteva da chissà quando.",
		"chiude una fibbia. Se ne apre un'altra.",
	},
	["cls.hunter.victory.w36.strap.003"] = {
		"ripesca col pollice una cinghia scivolata giù.",
		"rimette la cinghia nel solco che si è scavata da sola.",
		"tira su una cinghia. Quella scivola. Ci fa un nodo.",
	},
	["cls.hunter.victory.w36.strap.004"] = {
		"La cinghia scivola sempre dalla stessa parte. O pendo io o pende lei, e preferisco non saperlo.",
		"Quella cinghia sceglie bene i momenti.",
	},
	["cls.hunter.victory.w36.strap.005"] = {
		"strattona una cinghia, e sente partire un punto.",
		"tira la cinghia buona, poi quella sfilacciata, e con la seconda ci va pianissimo.",
	},
	["cls.hunter.victory.w36.strap.006"] = {
		"pareggia col coltello un orlo di cuoio sfilacciato, poi il filo che avanza, poi il filo dopo.",
		"taglia un filo che pendeva dal polsino. Il polsino si allunga.",
	},
	["cls.hunter.victory.w36.strap.007"] = {
		"si tira indietro un cappuccio che da un pezzo copriva un occhio.",
		"sbuca dal cappuccio come una tartaruga.",
		"si toglie il cappuccio dalla faccia e sembra sorprendersi di quanto mondo c'è.",
	},
	["cls.hunter.victory.w36.strap.008"] = {
		"Metà di questa faccenda l'ho fatta col cappuccio sugli occhi. Quale metà, lo tengo per me.",
		"Ho il cappuccio sugli occhi. Da quando? Non rispondere, cappuccio.",
	},
	["cls.hunter.victory.w36.strap.009"] = {
		"Questo cappuccio l'hanno cucito per una talpa.",
		"Giù il cappuccio. Rivoglio le mie orecchie.",
		"Chi mi ha messo un tetto in testa?",
	},
	["cls.hunter.victory.w36.strap.010"] = {
		"si allaccia il polsino con una mano sola; l'altra metà del lavoro la fanno i denti.",
		"scioglie coi denti un nodo bagnato al polso e lo rifà per bene.",
		"stringe il laccio al polso e nasconde il capo.",
	},
	["cls.hunter.victory.w36.strap.011"] = {
		"Chi ha fatto questo nodo lo voleva eterno. L'ho fatto io, ed ero di malumore.",
		"Non si scioglie. L'ho stretto io, questo nodo: ha preso il mio carattere.",
	},
	["cls.hunter.victory.w36.strap.012"] = {
		"infila un dito nel buco nuovo al gomito e lo fa ballare.",
		"torce il braccio per vedersi lo strappo sul gomito, e non ci arriva.",
		"presenta all'aria un gomito nudo.",
	},
	["cls.hunter.victory.w36.strap.013"] = {
		"A quella giacca restava un gomito sano. Adesso fanno il paio.",
		"Strappata al gomito, e proprio accanto all'ultima toppa. Fra poco non avrò più manica a cui cucire le toppe.",
	},
	["cls.hunter.victory.w36.strap.014"] = {
		"È uscito il gomito. Ecco da dove entrava lo spiffero.",
		"Ed era la manica migliore delle due.",
	},
	["cls.hunter.victory.w36.strap.015"] = {
		"chiude uno strappo con una lunga spina che tiene nel bavero apposta per questo.",
		"ferma un polsino strappato con una scheggia d'osso.",
		"annoda i due lembi di un polsino strappato, e la sartoria finisce lì.",
	},
	["cls.hunter.victory.w36.strap.016"] = {
		"rigira una borraccia ammaccata, in cerca del lato che somiglia ancora a una borraccia.",
		"preme coi pollici un'ammaccatura. Vince la borraccia.",
		"posa la borraccia sul suo nuovo lato piatto, e così sta su meglio di prima.",
	},
	["cls.hunter.victory.w36.strap.017"] = {
		"La borraccia si è presa una botta destinata al mio fianco. Perderà acqua per sempre, e non la cambierò mai.",
		"Meglio la borraccia che il fianco.",
	},
	["cls.hunter.victory.w36.strap.018"] = {
		"Vuota. Avrà bevuto di nascosto, questa borraccia.",
		"Due sorsi, avevo detto. Erano cinque, e belli lunghi.",
	},
	["cls.hunter.victory.w36.strap.019"] = {
		"smuove il coltello nel fodero, poi lo spinge giù finché non fa clic.",
		"sfila il coltello di un pollice, lo rimette dentro.",
		"controlla che il coltello sia a casa sua.",
	},
	["cls.hunter.victory.w36.strap.020"] = {
		"La mano torna sul coltello da sola. Va tutto bene, mano. Sbuccia una mela, se vuoi renderti utile.",
		"Lascia stare il coltello, mano.",
	},
	["cls.hunter.victory.w36.strap.021"] = {
		"batte il fodero per farne uscire la sabbia, e solo allora gli rende il coltello.",
		"scuote il fodero capovolto sul palmo. Sabbia, briciole, altra sabbia.",
	},
	["cls.hunter.victory.w36.strap.022"] = {
		"si trova le tasche di fuori, due lingue penzoloni, e le ricaccia dentro.",
		"rimette una tasca al suo posto e la spiana con la mano.",
		"raddrizza una tasca rovesciata. Briciole.",
	},
	["cls.hunter.victory.w36.strap.023"] = {
		"Perduti dalle tasche: un bottone, un po' di lanugine, mezza noce. Ritrovata: mezza noce più vecchia. Quasi ci guadagno.",
		"Ho seminato noci come un sacco bucato. Qualche topo sta per credere ai miracoli.",
	},
	["cls.hunter.victory.w36.strap.024"] = {
		"Dov'è la mia cote? Eccola. No, è una rapa.",
		"Questa non è la cote. È una rapa, e neanche giovane.",
	},
	["cls.hunter.victory.w36.strap.025"] = {
		"sfila uno spago da una sacca. Lo spago non finisce più.",
		"fruga in una sacca con due dita, a occhi chiusi.",
		"si rovescia una sacca nel palmo e rimette dentro tutto in un ordine migliore.",
	},
	["cls.hunter.victory.w36.strap.026"] = {
		"L'uovo. In questa tasca avevo un uovo.",
		"Mai portarsi un uovo in battaglia. Io lo sapevo già. Adesso lo sa anche la tasca.",
		"Ah, l'uovo l'avevo messo lì.",
	},
	["cls.hunter.victory.w36.strap.027"] = {
		"trova aperta, dentro la sacca, la scatola degli ami, e procede con grande prudenza.",
		"infila la mano nella sacca per la cote e la tira fuori con un amo addosso.",
		"solleva un amo dalla sacca. Viene su anche tutto il resto.",
	},
	["cls.hunter.victory.w36.strap.028"] = {
		"apre lo zaino per vedere cosa si è rotto, sente l'odore e lo richiude.",
		"scuote lo zaino accanto all'orecchio. Là dentro qualcosa è diventato due cose.",
		"tasta lo zaino da fuori in cerca di danni, con la smorfia già pronta.",
	},
	["cls.hunter.victory.w36.strap.029"] = {
		"versa tre gocce d'olio sullo straccio, e la quarta su un ginocchio.",
		"passa lo straccio unto nell'angolo dell'arma che si dimentica sempre.",
		"ripone lo straccio unto accanto al pane, poi sposta il pane.",
	},
	["cls.hunter.victory.w36.strap.030"] = {
		"Prima l'olio, poi la cena. L'arma non ha chiesto di sporcarsi così, e non può leccarsi da sola.",
		"L'arma va pulita finché lo sporco è molle. Dopo diventa calcina.",
	},
	["cls.hunter.victory.w36.strap.031"] = {
		"Dov'è lo straccio? No, questa è la camicia buona. A forza di stare insieme si somigliano.",
		"Attenzione a quello straccio. È più pulito di me.",
		"Questo non è olio. È brodo.",
	},
	["cls.hunter.victory.w36.strap.032"] = {
		"stacca le lappole da un polsino e se le ritrova tutte sull'altro.",
		"si toglie una lappola dal colletto, e quella si aggrappa al dito.",
		"conduce una breve campagna contro una lappola.",
	},
	["cls.hunter.victory.w36.strap.033"] = {
		"abbassa il colletto, lo trova bagnato, lo rialza.",
		"si passa un dito sotto il colletto troppo stretto, tutt'intorno.",
	},
	["cls.hunter.victory.w36.swagger.001"] = {
		"Potrei rifarlo dormendo. A testa in giù. In un sacco. In fiamme.",
		"Altri dieci così! Anzi, una sedia.",
		"Invincibile! Ahi. Quasi.",
	},
	["cls.hunter.victory.w36.swagger.002"] = {
		"I draghi cambiano strada, se mi vedono. Quelli piccoli. Le lucertole.",
		"Il mio nome corre da un mare all'altro. Lo conoscono parecchi gufi.",
		"Mi temono tutti. Tranne le galline.",
	},
	["cls.hunter.victory.w36.swagger.003"] = {
		"si mette in posa da conquistatore, esagera, e per poco non perde l'equilibrio.",
		"pianta i pugni sui fianchi, uno spettacolo, finché qualcosa non comincia a prudere.",
		"saluta una folla che non vede nessun altro.",
	},
	["cls.hunter.victory.w36.swagger.004"] = {
		"Ho appena pensato la parola 'leggenda'. A proposito di me. Senza ridere.",
		"Una leggenda, dico io, e poi non so piegare una coperta.",
	},
	["cls.hunter.victory.w36.swagger.005"] = {
		"Questo lo so fare bene. Il resto, insomma. Ma questo sì.",
		"È andata bene esattamente quanto credo io.",
		"Avevo detto che ne ero capace. Appunto.",
	},
	["cls.hunter.victory.w36.swagger.006"] = {
		"In acqua la lontra non fa la modesta. L'ho fatto bene e lo dico.",
		"Un orgoglio piccolo, di quelli che stanno in tasca con le briciole.",
		"È andata bene, e ci ho messo mano. Tutte e due.",
	},
	["cls.hunter.victory.w36.swagger.007"] = {
		"è di buon umore, si domanda se sia meritato, e resta di buon umore.",
		"ha un sorriso piccolo, della misura esatta dell'impresa.",
		"ronza di contentezza, come un alveare pieno.",
	},
	["cls.hunter.victory.w36.swagger.008"] = {
		"La sto già ritoccando. Per l'ora di cena ci sarà anche un precipizio.",
		"Quando lo racconto, lo squittio lo salto.",
		"Nel racconto avrò una spanna in più.",
	},
	["cls.hunter.victory.w36.swagger.009"] = {
		"Mi sento di tre metri. Attenzione alle porte.",
		"In questo momento guarderei una giraffa dritto negli occhi.",
		"Che altezza, tutt'a un tratto!",
	},
	["cls.hunter.victory.w36.swagger.010"] = {
		"fa due passi come se fosse {g:cresciuto|cresciuta}, e si china per non sbattere contro niente.",
		"si allunga fino a una statura che non è proprio la sua.",
	},
	["cls.hunter.victory.w36.swagger.011"] = {
		"Fate largo, che ingombro.",
		"Ma è sempre stato tutto così in basso?",
		"Mi servirà un cappello più grande.",
	},
	["cls.hunter.victory.w36.swagger.012"] = {
		"La chiamerò la Battaglia del Panino Caduto.",
		"Il Grande Parapiglia. Scrivetelo proprio così.",
		"Ogni battaglia merita un nome. Questa si chiama Ops.",
	},
	["cls.hunter.victory.w36.swagger.013"] = {
		"prova tre nomi per la battaglia, uno più solenne dell'altro, e al terzo sbuffa.",
		"annuncia il titolo della battaglia con un filo di voce e la mano sul cuore.",
	},
	["cls.hunter.victory.w36.swagger.014"] = {
		"È stato uno spettacolo, vero? Se la pensi così, taci.",
		"Se è stato un capolavoro, non dire niente. Ecco. Grazie.",
		"Nemmeno una critica. Lo apprezzo.",
	},
	["cls.hunter.victory.w36.swagger.015"] = {
		"Il mio testimone più affidabile non sa parlare. Meglio così.",
		"La bestia ha visto il pezzo bello. Ha visto anche l'altro. Non lo dirà mai.",
	},
	["cls.hunter.victory.w36.swagger.016"] = {
		"Come la chiamo, questa battaglia? Scegli tu. Silenzio? E sia: la Battaglia del Silenzio.",
		"La Battaglia dei Due Sciocchi. Senza offesa. Il secondo posso farlo fare a te.",
	},
]==])
