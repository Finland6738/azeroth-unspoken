-- Base texts in Italian, ADR 0063: the lines of the shaman only (a rule that asks exactly this class). One source per
-- pack, context "class:shaman": built at login only for a character of this class, let go otherwise (LANG-2). The rules
-- are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("class:shaman", "itIT", "base_combat", [==[
	["battle.elemental.02"] = {
		"Gli spiriti mi hanno parlato di te. Non ti hanno chiamato amico.",
		"Spirito smarrito, qualcuno ti ha strappato al tuo equilibrio. Ti rimetterò al tuo posto.",
	},
	["battle.shaman.01"] = {
		"Terra, fuoco, acqua e vento: ascoltatemi ora!",
		"Spiriti, sono qui. Prestatemi la voce del tuono.",
	},
]==])

NS:RegisterContextTexts("class:shaman", "itIT", "base_spells", [==[
	["atk.nature.03"] = {
		"Fulmine, cadi! Gli spiriti hanno fame!",
		"Tuono, rispondi! Gli spiriti reclamano la loro parte!",
	},
	["heal.nature.02"] = {
		"Acqua che scorre, porta via il dolore e restituiscilo al mare.",
		"Acqua, lava via il bruciore. Rendi la calma.",
	},
	["travel.astral.01"] = {
		"Spiriti, riportatemi dove il fuoco mi aspetta.",
		"Vento, riportami al focolare.",
	},
	["rezo.shaman.01"] = {
		"Antenati, restituitemi questo spirito. Ha ancora battaglie da combattere.",
		"Antenati, aprite la mano. Questo spirito torna con me.",
	},
]==])

NS:RegisterContextTexts("class:shaman", "itIT", "base_life", [==[
	["lvl.10"] = {
		"Gli elementi parlano più forte, ora. O sono io che finalmente ascolto.",
		"Il vento ha cambiato voce. Adesso mi chiama per nome.",
	},
]==])

NS:RegisterContextTexts("class:shaman", "itIT", "base_social", [==[
	["pray.shaman.01"] = {
		"Spiriti della terra, del fuoco, dell'acqua e del vento: siate in equilibrio, e io lo sarò con voi.",
		"Terra sotto, cielo sopra, fuoco dentro, acqua intorno. Restate con me.",
	},
]==])

NS:RegisterContextTexts("class:shaman", "itIT", "base_classes", [==[
	["cls.sha.battle.01"] = {
		"Gli spiriti sono inquieti. Li hai offesi tu, e ora rispondono.",
		"La terra sotto i tuoi piedi non ti vuole. Senti come trema.",
	},
	["cls.sha.victory.01"] = {
		"L'equilibrio è tornato. Per ora.",
		"Il vento ha smesso di urlare. Lo ringrazio, a bassa voce.",
	},
	["cls.sha.lowhp.01"] = {
		"Antenati, prestatemi le vostre ossa. Le mie stanno cedendo.",
		"Terra, reggimi. Non ancora sotto di te: ancora sopra.",
	},
	["cls.sha.muse.01"] = {
		"Il fuoco brucia, l'acqua lava, la terra regge, il vento porta. E noi impariamo da tutti.",
		"Ogni sasso ha una voce. Quasi tutti dicono soltanto: aspetta.",
	},
	["cls.sha.zone.01"] = {
		"Gli elementi qui sono malati. Li sento gridare sotto la pelle della terra.",
		"Qui il fuoco non scalda e l'acqua non disseta. Gli spiriti hanno scordato il proprio nome.",
	},
	["cls.sha.atk.01"] = {
		"Fuoco, spirito antico, mangia!",
		"Brucia, spirito! Questo è per te!",
	},
	["cls.shaman.attack.001"] = {
		"Acqua gelida, mordi a fondo.",
		"Gelo, inchiodalo dov'è.",
		"Ghiaccio delle sorgenti profonde. Sentilo.",
	},
	["cls.shaman.battle.001"] = {
		"La terra è con me. Prova a starci sopra, adesso.",
		"Pianta pure i piedi. Il terreno risponde ad amici più vecchi di te.",
		"Questa terra mi conosce. Di te non ha mai sentito parlare.",
	},
	["cls.shaman.battle.002"] = {
		"Spiriti della terra, state qui con me.",
		"Totem a terra. Spiriti, questo pezzo di terreno adesso è nostro.",
	},
	["cls.shaman.battle.003"] = {
		"Respira. Pianta i totem. Poi il resto.",
		"Prima i totem, poi il fulmine. Mai al contrario.",
		"Prima il terreno. Lascia che la terra si assesti sotto di me, prima di chiedere qualcosa al cielo.",
	},
	["cls.shaman.battle.004"] = {
		"Mi scuserei in anticipo, ma il fulmine non lo fa.",
		"Ti avviso: oggi gli spiriti hanno la luna storta.",
		"Gli spiriti non ce l'hanno con te. Io sì, un pochino.",
	},
	["cls.shaman.battle.005"] = {
		"allarga i piedi, e la polvere intorno comincia a muoversi senza un filo d'aria a spingerla.",
		"trae un respiro lento; il terreno sotto i piedi sembra assestarsi, pronto.",
	},
	["cls.shaman.battle.006"] = {
		"Terra su cui stare, fuoco per colpire, acqua per guarire, aria per la prontezza. Avanti, allora.",
		"Ho gli spiriti alle spalle. Chi c'è dietro di te?",
	},
	["cls.shaman.battle.007"] = {
		"Se cado qui, la terra mi accoglierà con gentilezza. Non vuol dire che glielo lascerò fare.",
		"La terra è paziente. Un giorno mi avrà. Non oggi.",
	},
	["cls.shaman.battle.008"] = {
		"Fiamma in mano, pietra alle spalle. Antenati, guardate.",
		"Antenati, voltate lo sguardo da questa parte. Voglio che vediate.",
	},
	["cls.shaman.battle.009"] = {
		"Senti quel crepitio? È l'aria che si prepara a farti male.",
		"L'aria è carica. Lo sentirai tra un attimo.",
	},
	["cls.shaman.buff.001"] = {
		"Laggiù potrai respirare. Gli spiriti dell'acqua hanno accettato di chiudere un occhio.",
		"Ecco. Immergiti quanto vuoi: l'acqua ti tratterà come una cosa sua.",
	},
	["cls.shaman.buff.002"] = {
		"Ecco. Gli spiriti ti prestano qualcosa. Cerca di restituirlo intero.",
		"Porta con te un po' degli elementi, per un tratto di strada.",
	},
	["cls.shaman.buff.003"] = {
		"traccia un rapido segno nell'aria, e per un attimo si sente odore di pietra bagnata.",
		"mormora poche parole sommesse, e passa una frescura leggera, come il fiato di una sorgente d'acqua.",
	},
	["cls.shaman.heal.001"] = {
		"Lascia lavorare l'acqua. Non muoverti.",
		"Piano. L'acqua sa dove fa male.",
	},
	["cls.shaman.heal.002"] = {
		"Guarire prende sempre qualcosa anche a chi guarisce. L'acqua esce da me e mi lascia più {g:asciutto|asciutta}.",
		"Ogni ferita che chiudo mi costa un sorso di qualcosa. Non lo rimpiango.",
	},
	["cls.shaman.heal.003"] = {
		"{target}, gli spiriti ti vogliono in piedi. E anch'io.",
		"Resta con noi, {target}. Ci pensa l'acqua.",
		"Respira, {target}. Lascia che ti attraversi.",
	},
	["cls.shaman.lowhp.001"] = {
		"Acqua, chiudi questa ferita. In fretta, prima che di me non resti niente da chiudere.",
		"Acqua che guarisce, adesso. Perdo più in fretta di quanto riesca a pensare.",
	},
	["cls.shaman.lowhp.002"] = {
		"La terra mi ha sorretto tutta la vita. Non mi lascerà cadere adesso.",
		"Non ancora! La terra mi vuole ancora in piedi!",
	},
	["cls.shaman.lowhp.003"] = {
		"Ecco quanto sono vicini gli antenati. Più di quanto pensassi. Non oggi, vecchi miei.",
		"Da qui sento quasi gli antenati. Preferirei non avvicinarmi oltre.",
	},
	["cls.shaman.lowhp.004"] = {
		"barcolla e si sostiene con una mano a terra; il suolo sembra spingere contro il palmo.",
		"vacilla, un ginocchio batte sulla terra, e ci resta un battito di troppo.",
		"preme una mano sulla ferita, le labbra che muovono parole non destinate a orecchie vive.",
	},
	["cls.shaman.muse.001"] = {
		"Pianto il totem della terra e aspetto. Metà di questo mestiere è mettere giù una cosa e avere la pazienza di lasciarla lavorare.",
		"Prima il totem va nel terreno. Poi taccio io. La terra non risponde a chi sta ancora parlando.",
		"Pianta il totem, fai un passo indietro, respira. La terra se la prende comoda, e io con lei.",
	},
	["cls.shaman.muse.002"] = {
		"L'acqua non discute mai con la pietra. Le gira intorno, e in mille anni la pietra non c'è più. Cerco di ricordarmelo quando perdo la pazienza.",
		"Gli spiriti dell'acqua sono i più miti e i più testardi. Non spingono mai. Solo, non smettono mai.",
	},
	["cls.shaman.muse.003"] = {
		"Gli antenati parlano meno di quanto si creda. Per lo più ascoltano. Certi giorni vorrei che mi dicessero e basta cosa fare.",
		"Chiedo consiglio agli antenati e ricevo silenzio. Anche il silenzio è una risposta, dicono i vecchi sciamani. Certi giorni sembra una scusa.",
	},
	["cls.shaman.muse.004"] = {
		"Sì, tutti questi totem vengono ovunque con me. No, quello del fuoco non te lo faccio tenere.",
		"Uno zaino pieno di totem, e la gente si chiede ancora perché cammino così.",
	},
	["cls.shaman.muse.005"] = {
		"si inginocchia e posa il palmo a terra, come per sentire un battito là sotto.",
		"si accovaccia, appoggia una mano sulla terra nuda e ve la tiene a lungo, la testa inclinata.",
	},
	["cls.shaman.muse.006"] = {
		"Il fuoco è lo spirito più difficile da tenere. Dà tutto in una volta e chiede ancora. Lo sciamano che se ne scorda si brucia, e non solo le mani.",
		"Dei quattro, il fuoco è quello di cui mi fido meno e di cui ho più bisogno. Non mente mai su quello che vuole.",
		"Il fuoco è un ottimo servo e un pessimo ospite. Lo tengo vicino e non lo lascio mai senza sorveglianza.",
	},
	["cls.shaman.muse.007"] = {
		"Gli spiriti dell'aria sono pettegoli irrequieti. Sono stati ovunque e non restano da nessuna parte, e non portano mai due volte la stessa storia.",
		"L'aria è l'ultimo spirito che uno sciamano impara a sentire. Parla più in fretta di tutti e dimentica prima di tutti.",
	},
	["cls.shaman.muse.008"] = {
		"Noi non comandiamo gli elementi. Chiediamo, e loro acconsentono, e un giorno potrebbero non farlo. Preferirei non scoprire mai quale giorno.",
		"La gente crede che uno sciamano dia ordini al fulmine. Io chiedo con garbo e mi metto dove possa vedermi.",
	},
	["cls.shaman.muse.009"] = {
		"Lo senti? Il vento è girato. Qualcosa sta arrivando, o qualcosa se n'è andato.",
		"L'aria ha appena cambiato idea. Fai attenzione, lo fa di rado per niente.",
	},
	["cls.shaman.muse.010"] = {
		"Quando prendo la forma del lupo la strada si accorcia e i pensieri si fanno semplici. Non so quale delle due cose mi piaccia di più.",
		"Nella forma del lupo penso solo per odori e distanze. Quando mi rialzo su due gambe, un po' mi manca sempre.",
	},
	["cls.shaman.muse.011"] = {
		"Ogni collina è la tomba di qualcuno, se si va abbastanza indietro. Gli antenati non stanno sopra di noi. Stanno sotto i piedi, a tenere insieme la terra.",
		"I morti antichi non sono in cielo. Sono nel suolo, nelle radici, nella pietra su cui poggio i piedi. Per questo cammino piano.",
	},
	["cls.shaman.muse.012"] = {
		"dà due colpetti al totem della terra che porta nello zaino, come altri toccherebbero ferro.",
		"controlla i suoi totem uno per uno, per un'abitudine più vecchia di qualunque motivo.",
	},
	["cls.shaman.muse.013"] = {
		"Certi giorni gli elementi parlano più forte delle persone. Sono i giorni in cui cammino da {g:solo|sola} e lo chiamo esercizio.",
		"Quando gli spiriti sono inquieti li sento in tutto: nel cigolio di un ramo, nel sibilo di un fuoco. Una compagnia silenziosa è difficile da trovare.",
	},
	["cls.shaman.muse.014"] = {
		"L'equilibrio non è quiete. Sono quattro forze che tirano, e nessuna che vince.",
		"L'equilibrio non è affatto tranquillo. Quattro spiriti tirano insieme, e a nessuno si può concedere di prevalere.",
	},
	["cls.shaman.quest_complete.001"] = {
		"Fatto, e senza scomodare gli spiriti. Certe cose uno sciamano le fa a mani nude.",
		"Finito. Non ogni compito ha bisogno degli elementi. I più vogliono stivali e testardaggine.",
	},
	["cls.shaman.quest_complete.002"] = {
		"È fatto. Di' alla tua gente che la terra ne è più tranquilla.",
		"Finito. Se gli spiriti avessero un'opinione, credo che approverebbero.",
	},
	["cls.shaman.quest_complete.003"] = {
		"posa la prova del lavoro e mormora un ringraziamento, ma non a nessuno dei presenti.",
		"consegna ciò che era stato chiesto, poi china il capo per un attimo, come a saldare un conto d'altro genere.",
	},
	["cls.shaman.quest_complete.004"] = {
		"Un altro compito messo sul piatto contro i torti del mondo. La bilancia si è mossa appena, ma si è mossa.",
		"Una piccola cosa rimessa a posto. Credo che gli elementi ne tengano il conto, anche quando la gente dimentica.",
		"Un torto raddrizzato, un debito pagato. Il mondo è un capello più vicino all'equilibrio.",
	},
	["cls.shaman.quest_progress.001"] = {
		"Ecco l'ultimo pezzo. Gli spiriti possono aspettare, chi l'ha chiesto no.",
		"Tutto raccolto. È ora di portarlo a chi l'ha chiesto.",
	},
	["cls.shaman.rezother.001"] = {
		"Spirito, il corpo è guarito. Rientraci.",
		"I tuoi antenati possono fare a meno di te ancora un po'. Svegliati.",
	},
	["cls.shaman.threat.001"] = {
		"Potrei chiedere al fuoco di essere gentile. Scelgo di non farlo.",
		"Continua pure a parlare. Il fulmine sta scegliendo dove cadere.",
		"Un altro passo e scoprirai cosa fa la terra a chi non le va a genio.",
	},
	["cls.shaman.threat.002"] = {
		"Gli spiriti non hanno niente contro di te. Dammi un minuto e lo avranno.",
		"Vattene. Gli elementi oggi sono permalosi, e io pure.",
	},
	["cls.shaman.victory.001"] = {
		"Gli elementi tacciono quando lo scontro finisce. Le mie mani ci mettono un po' di più.",
		"Gli spiriti si posano come polvere dopo una mandria in fuga. Aspetto che il mio respiro faccia lo stesso.",
		"Il silenzio dopo il fulmine è il più assordante che ci sia.",
	},
	["cls.shaman.victory.002"] = {
		"Il tuo spirito ora è libero. Che il vento lo porti dove deve stare.",
		"Riposa. La terra ti accoglierà senza chiederti cosa eri.",
	},
	["cls.shaman.victory.003"] = {
		"Gli spiriti ringraziano per il contributo.",
		"Be', allo spirito del fuoco è piaciuto più che a te.",
		"Ringrazia il fuoco. Ha fatto quasi tutto lui.",
	},
	["cls.shaman.victory.004"] = {
		"spazzola via la polvere dai totem uno alla volta, un piccolo grazie a ciascuno.",
		"tocca un totem dopo l'altro, come si fa un cenno ai compagni dopo una dura fatica.",
	},
	["cls.shaman.victory.005"] = {
		"Ho chiesto aiuto al fulmine e mi ha dato più di quanto servisse. La prossima volta devo chiedere con più attenzione.",
		"Di nuovo troppo fuoco. Lo spirito era impaziente e l'ho lasciato fare. Un buono sciamano tiene le redini.",
	},
	["cls.shaman.victory.006"] = {
		"La terra ha tenuto, il fuoco ha colpito. Così si fa.",
		"Pietra sotto i piedi, tuono nelle mani. Non avevi speranze.",
		"La terra era con me. Lo è sempre, se chiedo nel modo giusto.",
	},
	["cls.shaman.victory.007"] = {
		"Un po' d'acqua sulla fronte, una parola agli spiriti, e lo scontro è riposto.",
		"Mi lavo le mani e ringrazio a mezza voce. Agli spiriti piace essere ricordati quando finisce, non solo quando comincia.",
	},
	["cls.shaman.victory.008"] = {
		"Equilibrio ristabilito. Più o meno. Qualcuno controlli l'erba, potrebbe fumare ancora.",
		"Fatto. Gli spiriti sono contenti e io ho fame. Due buoni segni.",
	},
	["cls.shaman.victory.009"] = {
		"Ha lottato per la sua vita quanto io per la mia. Gli spiriti non si schierano in questo, e io non ho il diritto di gongolare.",
		"Un'altra vita restituita alla terra. Non ne provo gioia. Solo per il fatto di essere ancora in piedi.",
	},
	["cls.shaman.victory.010"] = {
		"lascia andare un lungo respiro, e l'aria intorno si quieta, come se anche il vento l'avesse trattenuto.",
		"si raddrizza; per un attimo l'aria si ferma intorno a {g:lui|lei}, poi riprende la solita brezza.",
	},
	["cls.shaman.buff.w02.01"] = {
		"Io chiedo, e gli elementi prestano. Un prestito, non un regalo. Mi ricorderò di chi è.",
		"Terra sotto i piedi, vento alle spalle. Gli spiriti hanno aperto un po' le mani: non lo sprecherò.",
	},
	["cls.shaman.heal.w02.01"] = {
		"posa una mano sulla ferita e aspetta, paziente come un ruscello che consuma una pietra, finché il dolore non cede.",
		"espira piano mentre la cura fa presa, e per un attimo l'aria sa di terra bagnata.",
	},
	["cls.shaman.heal.w06.001"] = {
		"Il totem continuerà da solo. Resta qui accanto e lascia che il flusso ti trovi.",
		"Non allontanarti dal totem. Cura più piano delle mie mani, ma non si stanca mai.",
	},
	["cls.shaman.heal.w06.002"] = {
		"Gli spiriti dell'acqua non guariscono per bontà. Guariscono perché ho chiesto come si deve, e ci tengono che io ricordi la differenza.",
		"Chiamo l'acqua, e l'acqua viene. Un giorno non verrà. Fino ad allora, continuo a chiedere con garbo.",
	},
	["cls.shaman.heal.w06.003"] = {
		"unisce le mani a coppa come per raccogliere l'acqua di una fonte, e lascia che la guarigione trabocchi sulla ferita.",
		"china il capo verso gli spiriti per il tempo di un battito, e la ferita si chiude come lavata via.",
	},
	["cls.shaman.heal.w06.004"] = {
		"Non muoverti. L'acqua deve trovare la strada per entrare, prima di poter portare fuori il dolore.",
		"Lasciati attraversare. Se resisti, ci mette solo di più.",
	},
	["cls.shaman.heal.w06.005"] = {
		"Anche uno sciamano beve da una boccetta, ogni tanto. Gli spiriti non devono sentir parlare di ogni graffio.",
		"Non vale la pena disturbare gli spiriti per così poco. Basta la fiala.",
	},
	["cls.shaman.heal.w06.006"] = {
		"Terra, fuoco, aria, acqua, e in mezzo un corpo che continua a farsi tagliare. L'equilibrio non sta mai fermo a lungo.",
		"Ferite, poi cure, poi ferite di nuovo. Anche gli elementi hanno questo ritmo, e non se ne lamentano.",
	},
	["cls.shaman.heal.w06.007"] = {
		"Acqua veloce, niente cerimonie. Ringrazieremo gli spiriti quando questo sarà a terra.",
		"Non c'è tempo per le parole lunghe. Acqua, adesso!",
	},
	["cls.shaman.rezother.w06.001"] = {
		"Gli antenati ti hanno dato un'occhiata e ti rimandano qui. Non dargli motivo di pentirsene.",
		"Il tuo spirito si era allontanato. L'ho richiamato a casa: la strada la conosce.",
	},
	["cls.shaman.attack.w07.001"] = {
		"Dal cielo alla terra, e tu nel mezzo.",
		"C'è una linea dritta tra il cielo e il terreno. Tu ci stai sopra.",
		"Da lassù a quaggiù, passando per te.",
	},
	["cls.shaman.attack.w07.002"] = {
		"Breve e secca, come uno schiaffo degli elementi.",
		"Una scossa per farti ballare i denti.",
		"Rapida e cattiva, come piace agli spiriti per cominciare.",
	},
	["cls.shaman.attack.w07.003"] = {
		"Svegliare l'arma. Che uno spirito viaggi con ogni colpo.",
		"Ora l'arma vibra. Ogni colpo porta con sé un po' degli elementi.",
		"Che l'arma porti uno spirito per un po'. Colpisce più dritta.",
	},
	["cls.shaman.attack.w07.004"] = {
		"pianta un totem a terra in pieno scontro, senza perdere il passo.",
		"lascia cadere un totem ai propri piedi, quasi con noncuranza, e continua a muoversi.",
	},
	["cls.shaman.attack.w07.005"] = {
		"Ecco. Qualcosa per scaldarti.",
		"Hai freddo? Ci penso io.",
		"Un po' di calore per te, offre la casa.",
	},
	["cls.shaman.attack.w07.006"] = {
		"E un'altra. Gli spiriti oggi sono generosi.",
		"Ancora. Di richieste me ne restano parecchie.",
		"Continuo a chiedere, e continuano a rispondere. Che fortuna.",
	},
	["cls.shaman.attack.w07.007"] = {
		"Ogni incantesimo è un favore chiesto. Tieni il conto.",
		"Chiedi, spendi, chiedi ancora. Conta i favori.",
	},
	["cls.shaman.attack.w07.008"] = {
		"Salta, fulmine. Trova chiunque altro ne voglia.",
		"Lascialo saltare. Uno solo non gli basta mai.",
	},
	["cls.shaman.attack.w07.009"] = {
		"slancia una mano in avanti, e l'aria si spacca con uno schiocco bianco.",
		"scatta col braccio, e una linea di luce frastagliata salta via dalle dita.",
	},
	["cls.shaman.attack.w07.010"] = {
		"Un altro favore degli elementi, consegnato a mano.",
		"Omaggio degli spiriti.",
		"Con i saluti degli spiriti.",
	},
	["cls.shaman.battle.w07.001"] = {
		"Il cielo mi deve un favore. Lo riscuoto su di te.",
		"Ho una tempesta ripiegata tra le mani. Vediamo fin dove si apre.",
		"Se non ti muovi, incontrerai il cielo. Se scappi, lo incontrerai lo stesso.",
	},
	["cls.shaman.battle.w07.002"] = {
		"Chiedere, non comandare. Anche adesso, con quella cosa che mi viene addosso. Chiedere.",
		"Calma. Gli spiriti aiutano chi chiede a voce piana, non chi strilla.",
		"Tieni la voce bassa e uguale. Il panico è un pessimo modo di parlare agli elementi.",
	},
	["cls.shaman.battle.w07.003"] = {
		"inclina il capo come per cogliere una voce lontana, poi si volta verso il nemico.",
		"fa ruotare le spalle una volta e mormora qualche parola al terreno, come si saluta un vecchio alleato prima di una giornata di lavoro.",
	},
	["cls.shaman.battle.w07.004"] = {
		"L'acqua dice di perdonarti. Il fuoco non è d'accordo. Oggi il fuoco parla più forte.",
		"Gli spiriti dell'acqua proponevano di parlarne con calma. Quelli del fuoco no.",
		"Quattro elementi, quattro pareri su cosa fare di te. Uno solo è gentile.",
	},
	["cls.shaman.battle.w07.005"] = {
		"Questo totem resta piantato. E io con lui.",
		"Dove sta il totem, sto io. Vieni a spostarci tutti e due.",
		"Un totem nel terreno, {g:uno sciamano|una sciamana} lì accanto. Nessuno dei due si muove di qui.",
	},
	["cls.shaman.battle.w07.006"] = {
		"Qualunque cosa sia, ha anch'essa uno spirito. Se devo, la ucciderò, e ricorderò di averlo fatto.",
		"Ogni nemico porta una scintilla che gli hanno dato gli elementi. Riprendersela non è mai poca cosa.",
	},
	["cls.shaman.battle.w07.007"] = {
		"Il fuoco mi gira dentro da tutto il giorno. Tu andrai benissimo.",
		"Ho una scintilla che mi prude sotto la pelle da quando mi sono {g:svegliato|svegliata}. Grazie della scusa.",
		"Il fuoco chiedeva qualcosa da fare. Eccoti qua.",
	},
	["cls.shaman.battle.w07.008"] = {
		"tocca uno dopo l'altro i totem alla cintura, rapido come chi conta monete, e si fa avanti.",
		"passa il pollice sui totem appesi alla cintura, poi si mette ben saldo sulle gambe.",
	},
	["cls.shaman.battle.w07.009"] = {
		"Spirito della terra, se ti va, rendi incerto il terreno sotto questo nemico.",
		"Aria, se mi ascolti, prestami un po' della tua prontezza.",
		"Acqua, restami vicina. Potrei aver bisogno di te prima che finisca.",
	},
	["cls.shaman.battle.w07.010"] = {
		"Tieni da parte abbastanza per una buona cura. Tutto il resto va nello scontro.",
		"Regola della borsa di uno sciamano: una cura sempre di riserva, il resto si spende senza pensarci.",
	},
	["cls.shaman.battle.w07.011"] = {
		"Se ti consola, il fulmine punge anche me. Un po'. Meno che te.",
		"Non muoverti. Al fulmine piacciono i bersagli pazienti, e anche a me.",
	},
	["cls.shaman.battle.w07.012"] = {
		"Il Capoguerra parla agli stessi spiriti a cui parlo io. Non facciamo sfigurare nessuno dei due.",
		"Anche Thrall percorre questa via. Preferisco non disonorarla qui.",
	},
	["cls.shaman.battle.w07.013"] = {
		"Le mani non vogliono stare ferme. Pazienza: gli spiriti ascoltano le parole, non le mani.",
		"Il cuore corre troppo. Rallenta il respiro, e gli elementi seguiranno il respiro.",
	},
	["cls.shaman.battle.w07.014"] = {
		"Bene. Speravo proprio di piantare qualcosa, oggi.",
		"Fra un attimo i totem saranno su e io di buon umore. La peggior combinazione possibile, per te.",
		"Dammi il tempo di un respiro per piantare i totem. Poi vorrai aver scelto qualcun altro.",
	},
	["cls.shaman.battle.w07.015"] = {
		"apre una mano, e un filo di luce azzurra guizza tra le dita.",
		"flette le dita; una debole scintilla azzurra salta da una nocca all'altra.",
		"scioglie i polsi con uno scatto, e un bagliore sottile e freddo risale fino ai gomiti.",
	},
	["cls.shaman.battle.w07.016"] = {
		"Il tuo spirito doveva raggiungere gli antenati da tempo. Gli mostrerò la strada.",
		"Qualcosa tiene il tuo spirito inchiodato a quel corpo. Intendo togliere il chiodo.",
		"I morti stanno sotto terra, non ci camminano sopra. Lascia che rimetta le cose a posto.",
	},
	["cls.shaman.battle.w07.017"] = {
		"Te lo chiedo una volta sola, spirito: va' a casa. Poi smetto di chiedere.",
		"Sei lontano dal tuo elemento, e qualcuno ti ha piegato a questo. Vattene, o ti ci mando io.",
	},
	["cls.shaman.battle.w07.018"] = {
		"Niente degli elementi ti ha fatto. Gli elementi non hanno motivo di risparmiarti.",
		"Non appartieni a questo mondo, e la terra lo sa.",
	},
	["cls.shaman.battle.w07.019"] = {
		"Sentilo attraverso il terreno. I piedi capiscono prima degli occhi.",
		"Ascolta con le piante dei piedi. Il terreno porta il peso di ogni passo verso di me.",
	},
	["cls.shaman.battle.w07.020"] = {
		"Occhio al terreno. Sta dalla mia parte, e serba rancore.",
		"Guarda dove metti i piedi. Con la terra di qui ho già scambiato due parole.",
	},
	["cls.shaman.battle.w07.021"] = {
		"si fa immobile, gli occhi socchiusi, come a chiedere licenza a qualcosa sotto i piedi prima del primo colpo.",
		"abbassa lo sguardo per un respiro, muovendo le labbra, prima di rialzarlo sul nemico.",
	},
	["cls.shaman.battle.w07.022"] = {
		"Fra tutti quelli che potevi infastidire, hai scelto chi parla con i fulmini.",
		"Pessima scelta. Io e il tuono ci parliamo.",
	},
	["cls.shaman.battle.w07.023"] = {
		"Il fuoco spinge per partire per primo. Non ancora. Che gli altri prendano posto.",
		"Il fuoco vuole la prima parola, come sempre. Trattienilo un respiro, e morderà più forte.",
	},
	["cls.shaman.battle.w07.024"] = {
		"Spiriti, svegliatevi! Abbiamo un ospite, e non è educato.",
		"In piedi, spiriti! Visite, e di quelle maleducate.",
		"Su, spiriti! È arrivato qualcuno che non sa bussare.",
	},
	["cls.shaman.battle.w07.025"] = {
		"Combatterò, e più tardi chiederò agli spiriti se era proprio necessario. A quella domanda rispondono di rado.",
		"Prima combattere, poi interrogarsi. Gli spiriti avranno comunque la loro opinione.",
	},
	["cls.shaman.battle.w07.026"] = {
		"Prima il totem del fuoco. Che dia lui il primo morso.",
		"Il totem del fuoco va piantato vicino. Il calore non gli ha mai dato fastidio.",
		"Un po' di fuoco ai miei piedi prima di cominciare. Ci finirai dentro da te.",
	},
	["cls.shaman.battle.w07.027"] = {
		"pianta un totem nel terreno col palmo della mano, e la terra sembra afferrarlo.",
		"infila un totem nel suolo con una rapida torsione, come chi pianta il picchetto di una tenda.",
	},
	["cls.shaman.battle.w07.028"] = {
		"Lasciami avvolgere in un po' di fulmine, prima. Poi accomodati pure.",
		"Un attimo, che mi metto addosso qualcosa che fa scintille. Ecco. Prego.",
	},
	["cls.shaman.battle.w07.029"] = {
		"Prima rallentarlo con la terra, poi decidere. Si ragiona meglio quando l'altro arranca.",
		"Legare il terreno attorno e lasciarlo arrancare. Poi io e il fulmine ne discutiamo con calma.",
	},
	["cls.shaman.battle.w07.030"] = {
		"Lo senti? Ogni spirito a un tiro di sasso si è appena voltato a guardarti.",
		"L'aria, il terreno, ogni goccia d'acqua qui intorno: adesso ascoltano tutti me.",
	},
	["cls.shaman.battle.w07.031"] = {
		"L'equilibrio non vuol dire non colpire mai. A volte la bilancia ha bisogno di una spinta.",
		"Gli anziani parlano di equilibrio a voce calma. Nel mezzo di uno scontro non suona mai calmo.",
	},
	["cls.shaman.battle.w07.032"] = {
		"Facciamola breve. Ogni fulmine lo pago di tasca mia.",
		"Sbrighiamoci, d'accordo? Il fulmine costa più a me che a te. Be', quasi.",
	},
	["cls.shaman.battle.w07.033"] = {
		"inspira, e per un attimo l'aria vicina sa di pioggia su pietra calda.",
		"prende fiato, e l'aria tutt'intorno assume l'odore pungente che viene prima del fulmine.",
	},
	["cls.shaman.battle.w07.034"] = {
		"Il tuo spirito correrà libero, dopo. Mi spiace che debba essere io.",
		"Dopo parlerò di te agli spiriti. Adesso, vieni.",
		"Non ce l'ho con te, creatura. Solo con il posto in cui ti trovi.",
	},
	["cls.shaman.battle.w07.035"] = {
		"I miei vecchi maestri avrebbero da ridire su come poggio i piedi. Loro non sono qui, questo sì.",
		"Ogni anziano da cui ho imparato storcerebbe il naso davanti a questa guardia. Per fortuna nessuno di loro sta guardando.",
	},
	["cls.shaman.battle.w07.036"] = {
		"Combattete vicino ai totem! Sono per tutti noi.",
		"Tutti vicino ai totem! Non li pianto mica per me.",
	},
	["cls.shaman.battle.w07.037"] = {
		"avanza col baricentro basso, una mano già stretta intorno a un incantesimo.",
		"si fa avanti senza fretta, una parola per gli elementi già sulle labbra.",
	},
	["cls.shaman.battle.w07.038"] = {
		"Gli spiriti continuano a dirmi di avere pazienza con gli sciocchi. Ne ho avuta parecchia.",
		"Gli anziani dicono che uno sciamano dev'essere lento all'ira. Ci sto mettendo tutta la lentezza possibile.",
	},
	["cls.shaman.battle.w07.039"] = {
		"La forma del lupo, se si mette male. Non prima.",
		"C'è sempre il lupo, se la cosa si guasta. Tenerlo a mente, tenerlo di riserva.",
	},
	["cls.shaman.battle.w07.040"] = {
		"Totem dell'aria nel terreno. Vediamo se ora mi stai dietro.",
		"Lo spirito dell'aria è piantato accanto a me. Tieni il passo, se ci riesci.",
	},
	["cls.shaman.battle.w07.041"] = {
		"Maglia sulle spalle, elementi al mio fianco. Fatti avanti.",
		"Maglia di ferro e tempesta: oggi le porto entrambe. Scegli da dove cominciare.",
	},
	["cls.shaman.battle.w07.042"] = {
		"abbassa gli occhi, come se il terreno avesse detto qualcosa che valeva la pena ascoltare, e annuisce una volta.",
		"piega il capo verso terra, ascolta, e annuisce come chi accetta un patto.",
	},
	["cls.shaman.battle.w07.043"] = {
		"Gli antenati un tempo respiravano come me: sciamani, guerrieri, gente qualunque. Non ho nessuna fretta di unirmi a loro.",
		"Ogni spirito che invoco è stato qualcuno, dicono i vecchi sciamani. Vorrei restare da questa parte della richiesta ancora un po'.",
	},
	["cls.shaman.battle.w07.044"] = {
		"Terra sotto, fuoco a portata di mano, acqua poco dietro. Chiedo, e dopo ve ne sarò {g:debitore|debitrice}.",
		"Spiriti, chiedo, non ordino. Prestatemi ciò che volete, e ve lo renderò in gratitudine.",
	},
	["cls.shaman.battle.w07.045"] = {
		"Hai attaccato briga con qualcuno che ha il cielo a libro paga.",
		"Dovrei dirti che io e il cielo abbiamo un accordo. Stai per vederne le clausole.",
	},
	["cls.shaman.battle.w07.046"] = {
		"Un respiro per la terra, uno per il fuoco. Poi non ne restano da sprecare.",
		"Dentro dal naso, fuori piano. Gli spiriti arrivano prima a una voce calma.",
	},
	["cls.shaman.battle.w07.047"] = {
		"alza una mano, e una breve folata venuta dal nulla solleva la polvere tra {g:lui|lei} e il nemico.",
		"solleva il mento, e un piccolo mulinello di sabbia si alza ai suoi piedi, poi si disperde.",
	},
	["cls.shaman.battle.w07.048"] = {
		"Che stazza, eh? Anche il cielo ne ha, e sta dalla mia parte.",
		"Pesi più di me. La terra pesa più di te. Vediamo con chi si schiera.",
	},
	["cls.shaman.battle.w07.049"] = {
		"Davvero? Per te agli spiriti basterà un cenno.",
		"Per te gli spiriti non si alzano nemmeno dal letto. Faccio da me.",
	},
	["cls.shaman.battle.w07.050"] = {
		"Spiriti di questo luogo, non l'ho cominciata io. Ma vorrei il vostro aiuto per finirla.",
		"Spiriti che abitate qui, scusate il baccano. Non durerà molto.",
		"Spiriti di questa terra, perdonate il disturbo. Farò più in fretta che posso.",
	},
	["cls.shaman.battle.w07.051"] = {
		"Fulmine o arma? Tutti e due. Agli spiriti piace chi non tentenna.",
		"Colpire da vicino o da lontano: agli spiriti non importa, purché chieda come si deve.",
	},
	["cls.shaman.battle.w07.052"] = {
		"batte un piede a terra, forte, come chi bussa a una porta molto più in basso.",
		"pianta il tallone con un tonfo e aspetta, un battito appena, che qualcosa là sotto risponda.",
	},
	["cls.shaman.battle.w07.053"] = {
		"Speravo in una strada tranquilla. Gli spiriti avevano altri piani, e a quanto pare anche tu.",
		"Addio passeggiata tranquilla. Va bene. Spiriti, si lavora.",
	},
	["cls.shaman.battle.w07.054"] = {
		"Eccolo, quel ronzio sotto la pelle. Gli elementi sono svegli, e anch'io.",
		"Di nuovo il pizzicore sulla punta delle dita. Bene. Gli spiriti si sono presentati al lavoro.",
	},
	["cls.shaman.buff.w07.001"] = {
		"Un sorso della pazienza degli spiriti dell'acqua. Giù, allora: mi lasceranno respirare finché non mi trattengo troppo.",
		"Polmoni che per un po' si credono branchie. Gli spiriti hanno il senso dell'umorismo.",
	},
	["cls.shaman.buff.w07.002"] = {
		"Vai, tuffati. Gli spiriti dell'acqua hanno promesso di non affogarti, almeno per un po'.",
		"Ora puoi respirare sott'acqua. Non tirare la corda oltre la pazienza degli spiriti.",
	},
	["cls.shaman.farewell.w07.001"] = {
		"Va' in pace. Fa' attenzione a dove il terreno è molle e a dove il fuoco ha fame.",
		"Addio. Che gli spiriti siano di buon umore ovunque tu vada.",
		"Strade sicure. E se senti tuonare senza una nuvola sopra la testa, sarò io, alle prese con qualcosa.",
	},
	["cls.shaman.greet.w07.001"] = {
		"Salute. Gli spiriti sembrano tranquilli intorno a te. È un buon segno.",
		"Salve. Scusa se lancio un'occhiata a terra: mi piace sapere chi altro sta ascoltando.",
	},
	["cls.shaman.greet.w07.002"] = {
		"Salute, viandante. Terra salda e vento favorevole, come si dice da noi.",
		"Salve. Che la tua strada sia salda e la tua acqua pulita.",
	},
	["cls.shaman.heal.w07.001"] = {
		"Stavolta l'acqua è per il mio taglio. Quando la ferita è mia, la sento più fredda.",
		"Strano chiedere l'acqua per me. Arriva lo stesso, solo che sembra sospirare.",
		"Quando mi curo da {g:solo|sola} la sorgente scorre più rigida, come se il paziente non le andasse a genio.",
	},
	["cls.shaman.heal.w07.002"] = {
		"Di nuovo {g:guarito|guarita} con le mie mani. Gli spiriti ormai saranno stufi della mia faccia.",
		"Un'altra toppa sulla solita pelle. Se l'acqua tenesse i conti, avrei debiti fino al collo.",
		"Curo gli altri tutto il giorno, poi mi prendo proprio il colpo che avrei dovuto vedere. Gli spiriti sono troppo educati per ridere. Quasi sempre.",
	},
	["cls.shaman.heal.w07.003"] = {
		"preme il palmo bagnato sulla propria ferita; l'acqua vi resta in goccioline per un istante, poi penetra, e la pelle si richiude.",
		"passa due dita lungo il taglio come a lisciare la sponda di un ruscello, e la carne si ricuce dietro di loro.",
	},
	["cls.shaman.heal.w07.004"] = {
		"Chiusa. La pelle dimentica in fretta; il resto di me ci mette di più.",
		"Il taglio non c'è più. Dove è entrato lo sento ancora, come una parola che non riesco a ricordare.",
		"Il dolore se ne va, e lascia un po' di rigidità come ricevuta.",
	},
	["cls.shaman.heal.w07.005"] = {
		"Acqua, questa è per me. Te ne sarò {g:debitore|debitrice}.",
		"Spiriti dell'acqua, ancora una per chi non smette mai di chiedere.",
		"Per una volta tocca a me, acqua. Fai in fretta.",
	},
	["cls.shaman.heal.w07.006"] = {
		"Un corpo è fatto per lo più d'acqua, dicono i vecchi sciamani. Guarire è solo ricordargli che forma tenere.",
		"I vecchi sciamani insegnavano che la carne è acqua che ha imparato a stare in piedi. Le chiedo, piano, di ricordarsi la forma.",
	},
	["cls.shaman.heal.w07.007"] = {
		"piega un ginocchio e posa una mano aperta sul terreno; una frescura sale da sotto fin dentro la ferita, e il sangue rallenta.",
		"si sorregge con un palmo sul terreno mentre la guarigione risale in {g:lui|lei} come l'acqua nelle radici.",
	},
	["cls.shaman.heal.w07.008"] = {
		"Chi cura e sta lungo per terra non guarisce nessuno. Quindi prima io, e senza sensi di colpa.",
		"Prima regola della guarigione, per quanto mi riguarda: tenere in piedi chi guarisce.",
	},
	["cls.shaman.heal.w07.009"] = {
		"Dentro il respiro, fuori il dolore. Al resto pensa l'acqua, purché io non le metta fretta.",
		"Respira piano. L'acqua va al passo di chi la chiama, e uno sciamano in preda al panico ottiene una sorgente in preda al panico.",
		"Respiro lento, acqua lenta. Da sempre vanno di pari passo.",
	},
	["cls.shaman.heal.w07.010"] = {
		"Lo spirito del fuoco trova che le ferite siano una bella cosa. Quello dell'acqua non è d'accordo. Oggi, per una volta, sto con l'acqua.",
		"Il fuoco l'avrebbe cauterizzata, e con gusto. Ho chiesto all'acqua. Più gentile, e nessuno sa di bruciato.",
		"Chiedi al fuoco di chiudere una ferita e lo farà, con gran svolazzo e una cicatrice. Al capezzale l'acqua è un ospite migliore.",
	},
	["cls.shaman.heal.w07.011"] = {
		"Niente di grave. Chiedo solo agli spiriti di rimettermi come mi hanno {g:trovato|trovata}.",
		"Un attimo. L'acqua mi sta ricucendo, e odia che le si metta fretta.",
	},
	["cls.shaman.heal.w07.012"] = {
		"Ogni acqua prima o poi trova il mare. A quella che ho dentro ho chiesto di fare il giro lungo.",
		"I fiumi finiscono, i corpi pure. Fino ad allora, l'acqua continua a chiudere quello che la strada apre.",
		"Alla fine ogni ruscello scende a valle. Al mio, oggi, ho chiesto di attardarsi nelle pozze di montagna.",
	},
	["cls.shaman.heal.w07.013"] = {
		"lascia uscire il fiato tra i denti mentre il dolore defluisce, e scuote le mani.",
		"si raddrizza piano, una mano premuta dove c'era il dolore, in attesa di essere {g:sicuro|sicura} che se ne sia andato davvero.",
		"gonfia le guance e sbuffa mentre il bruciore si spegne, poi piega le dita una per una.",
	},
	["cls.shaman.heal.w07.014"] = {
		"Anche per i miei tagli chiedo come si deve. Gli spiriti si accorgono quando uno sciamano comincia a darli per scontati, e non lo dimenticano in fretta.",
		"Con gli spiriti niente scorciatoie, nemmeno quando la ferita è mia. Chiedere, aspettare, ringraziare. Poi sanguinare meno.",
	},
	["cls.shaman.heal.w07.015"] = {
		"Chiudila, acqua! Qui non ho finito!",
		"Ricucila in fretta. Questo mi deve ancora una caduta.",
		"Acqua, sigillala. Ho ancora fulmini da spendere.",
	},
	["cls.shaman.heal.w07.016"] = {
		"Un'onda su di me, poi si torna dentro. Che la cura non diventi un nascondiglio.",
		"Prima la toppa, poi il colpo. Uno sciamano che in battaglia sa solo curarsi è solo un modo più lento di perdere.",
		"Prima l'acqua, finché resta abbastanza di me per trattenerla. Poi di nuovo il fulmine.",
	},
	["cls.shaman.heal.w07.017"] = {
		"arretra di mezzo passo, rivolge all'acqua una parola veloce tra un respiro e l'altro, e il peggio della ferita si chiude mentre la lotta incalza.",
		"tiene un occhio sul nemico e riserva l'altro alla propria ferita, chiamando l'acqua con una voce troppo bassa per arrivare lontano.",
	},
	["cls.shaman.heal.w07.018"] = {
		"Adesso niente fretta. Posso lasciar lavorare l'acqua piano, come piace a lei, e non come pretende uno scontro.",
		"Niente di urgente. L'acqua può prendersi il suo tempo con me: senza fretta lavora sempre meglio.",
		"Lontano da ogni scontro, lascio che la guarigione arrivi al suo ritmo. L'acqua frettolosa lascia segni; quella lenta, quasi niente.",
	},
	["cls.shaman.heal.w07.019"] = {
		"Qui non c'è nessuno a cui chiedere, se non l'acqua. Per fortuna l'acqua non mi ha mai detto di no.",
		"Da {g:solo|sola} per strada, chi cura e chi è curato sono la stessa persona. E quella persona si lamenta parecchio.",
	},
	["cls.shaman.heal.w07.020"] = {
		"si sfiora la fronte con due dita, poi la ferita, un piccolo segno di richiesta, e il dolore comincia a svanire.",
		"pronuncia sulla propria ferita le stesse parole sommesse che direbbe su quella di chiunque, non una di meno e non più in fretta.",
	},
	["cls.shaman.heal.w07.021"] = {
		"Altri si portano dietro le bende. Io porto una promessa dell'acqua, rinnovata ogni volta che chiedo con garbo.",
		"Una striscia di lino farebbe lo stesso lavoro, più lenta e più brutta. L'acqua non mi deve niente, eppure viene.",
		"Niente ago, niente filo, niente puzza di unguento. Solo acqua che accetta di ricordare dove la mia pelle combaciava.",
	},
	["cls.shaman.heal.w07.022"] = {
		"Abbastanza {g:rimesso|rimessa} in sesto da portare i totem per un altro miglio. È l'unica misura che uso.",
		"Bene. I totem non si sarebbero portati da soli, e cominciavano a pesare.",
	},
	["cls.shaman.heal.w07.023"] = {
		"Gli antenati mi guardano ricucire di nuovo la solita ferita da {g:sbadato|sbadata}, immagino. Mi piace pensare che scuotano la testa sorridendo.",
		"Se gli antenati tengono il conto di quante volte mi curo da {g:solo|sola}, preferisco non vederlo.",
	},
	["cls.shaman.heal.w07.024"] = {
		"Il dolore è un piccolo fuoco. L'acqua gli risponde, e per un momento litigano dentro di me. Di solito vince l'acqua, se la lascio fare.",
		"La ferita brucia; la guarigione rinfresca. Io voglio stare a metà strada fra le due.",
	},
	["cls.shaman.heal.w07.025"] = {
		"trae dall'aria un luccichio d'acqua e lo lascia scorrere sulla ferita, freddo e rapido come una sorgente di montagna.",
		"mormora, e un filo sottile d'acqua sembra uscire dal nulla e avvolgere la ferita come una benda che affonda nella pelle.",
	},
	["cls.shaman.heal.w07.026"] = {
		"Il modo migliore di curare una ferita tua: non guardarla finché non è sparita.",
		"Non guardo mai i miei tagli richiudersi. È come guardare la pappa che si addensa, e in qualche modo più imbarazzante.",
		"Guardarsi guarire è come aspettare che l'acqua bolla. Io preferisco fissare l'orizzonte.",
	},
	["cls.shaman.heal.w07.027"] = {
		"Chiedere aiuto è difficile anche quando lo si chiede a una sorgente. L'orgoglio è l'ultima cosa che l'acqua lava via.",
		"L'acqua chiude il taglio in fretta. L'orgoglio ci mette di più. In quel colpo ci sono {g:entrato|entrata} a occhi aperti.",
	},
	["cls.shaman.heal.w07.028"] = {
		"Sorgente della terra profonda, sali per me.",
		"Acqua che scorri sotto le pietre, trovami.",
		"Acqua fresca, da sotto. Qui.",
	},
	["cls.shaman.heal.w07.029"] = {
		"Il cuore smette di correre un battito o due dopo il dolore. Lo aspetto. Inutile alzarsi prima che sia pronto.",
		"Il polso rallenta, il fiato ritorna. Il corpo è sempre l'ultimo a ricevere le buone notizie.",
		"Il dolore se ne va molto prima che le mani smettano di tremare. Lascio che se la prendano comoda.",
	},
	["cls.shaman.heal.w07.030"] = {
		"esamina il punto dov'era la ferita con la fronte aggrottata, come se potesse riaprirsi per dispetto.",
		"tasta la pelle appena guarita con un dito sospettoso.",
	},
	["cls.shaman.heal.w07.031"] = {
		"C'è l'acqua lenta, profonda e accurata, e quella svelta per quando non c'è tempo. Oggi mi serviva quella svelta.",
		"Onda lunga o breve, l'acqua è la stessa. La breve salta soltanto i convenevoli.",
	},
	["cls.shaman.heal.w07.032"] = {
		"Quando se ne va, l'acqua si porta via anche il sangue. Le sono {g:grato|grata} di risparmiarmi quella vista.",
		"Ferita chiusa, e l'acqua ha perfino sciacquato via il sangue. Spiriti scrupolosi.",
	},
	["cls.shaman.heal.w07.033"] = {
		"Aspetta. Fammi mettere un po' d'acqua qui sopra, prima che si faccia strane idee.",
		"Un respiro. Devo convincere l'acqua a chiudermi questa.",
	},
	["cls.shaman.heal.w07.034"] = {
		"La ferita non c'è più. La stanchezza sotto, sì. Nessun incantesimo è mai arrivato così in fondo.",
		"Chiusa, e la stanchezza resta. L'acqua ricuce la carne; nessuno le ha mai chiesto di ricucire una giornata lunga.",
	},
	["cls.shaman.heal.w07.035"] = {
		"Questo corpo è un prestito degli antenati, dicono gli anziani, e se lo aspettano indietro in condizioni decenti. Ci provo.",
		"Gli anziani dicono che i corpi li prendiamo in prestito da chi è venuto prima. Io continuo a rattoppare il mio. Un giorno lo restituirò, ammaccato.",
	},
	["cls.shaman.heal.w07.036"] = {
		"chiude gli occhi mentre la guarigione attecchisce, le labbra che si muovono in silenzio, come chi conta sottovoce.",
		"si fa immobile mentre l'acqua lavora, come in ascolto di qualcosa sotto il rumore.",
	},
	["cls.shaman.heal.w07.037"] = {
		"Gli spiriti dell'acqua sono gentili con me, ma sospetto che sparlino di me alle mie spalle.",
		"{g:Guarito|Guarita} un'altra volta. Immagino gli spiriti dell'acqua sospirare come si sospira davanti a stivali infangati lasciati sulla soglia.",
		"Gli spiriti mi rimettono in sesto senza lamentarsi. Le lamentele, scommetto, arrivano dopo, tra di loro.",
	},
	["cls.shaman.heal.w07.038"] = {
		"Chiusa. Ora chi l'ha aperta conoscerà il fulmine.",
		"{g:Guarito|Guarita}, e più {g:arrabbiato|arrabbiata} di prima. La forza me l'hanno resa gli spiriti; il caratteraccio è tutto mio.",
	},
	["cls.shaman.heal.w07.039"] = {
		"L'acqua che guarisce lascia sempre un sapore in bocca, come un sasso succhiato fino a pulirlo. Ho finito per trovarlo confortante.",
		"Quando l'onda è passata, per un attimo resta un punto freddo nel petto, come se avessi inghiottito un torrente di montagna.",
		"La guarigione lascia sempre un brivido leggero lungo le ossa, come una cantina che tiene il fresco anche quando fuori la giornata si è scaldata.",
	},
	["cls.shaman.heal.w07.040"] = {
		"borbotta all'acqua col tono che si usa con un vicino a cui si sono già chiesti troppi favori.",
		"chiede la guarigione agli spiriti con l'aria un po' imbarazzata di un cliente abituale.",
	},
	["cls.shaman.heal.w07.041"] = {
		"La maggior parte l'ha presa l'armatura. Il resto è affare dell'acqua.",
		"Quello che passa l'armatura tocca all'acqua. Ultimamente lavora parecchio.",
	},
	["cls.shaman.heal.w07.042"] = {
		"Ogni giorno do il mio peso alla terra, camminandoci sopra. Ogni tanto lei mi restituisce qualcosa.",
		"Quando guarisco, il terreno sotto di me vibra. Non forte. Quel tanto che basta per farmi sapere che a tenermi in piedi non ci sono solo io.",
		"Quando mi curo, sento la terra appoggiarsi a me, come chi ti accosta una spalla senza dire niente.",
	},
	["cls.shaman.heal.w07.043"] = {
		"Sto bene. Ormai dentro ho quasi solo acqua, ed è di buon umore.",
		"Non agitarti. Ci hanno già pensato gli spiriti.",
		"Smettila di fissarmi. Ho avuto di peggio, e l'acqua ha lavorato su di peggio.",
	},
	["cls.shaman.heal.w07.051"] = {
		"Il totem ronza ai miei piedi e mi ricuce a piccoli sorsi. I piccoli sorsi si sommano.",
		"Piantarlo, restarci vicino, andare avanti. Il flusso raggiunge il dolore quando è il suo momento.",
	},
	["cls.shaman.heal.w07.052"] = {
		"pianta il totem dell'acqua nel terreno e resta alla sua portata, lasciando che il suo battito lento passi sulle ferite.",
		"pianta un totem ai propri piedi; ne parte un'increspatura leggera, e i lividi peggiori cominciano a sbiadire.",
	},
	["cls.shaman.heal.w07.053"] = {
		"Non inciampare nel totem. È l'unica cosa che mi tiene in piedi.",
		"Quel totem è per me, ma se resti lì vicino lo divido volentieri.",
	},
	["cls.shaman.heal.w07.054"] = {
		"Un totem è una promessa piantata nel terreno. Questa promette acqua, poca e spesso, finché non mi allontano.",
		"Fra tutti i totem, quello dell'acqua è il più paziente. Non guarisce in fretta. Guarisce sempre.",
	},
	["cls.shaman.heal.w07.061"] = {
		"Sa di palude bollita in una pentola di rame. Gli spiriti dell'acqua non mi servirebbero mai una roba così schifosa.",
		"Un intruglio rosso da alchimista, e funziona. Più tardi chiederò scusa all'acqua per averla tradita.",
		"L'acqua la tengo per dopo. Questa la lascio alla boccetta.",
	},
	["cls.shaman.heal.w07.062"] = {
		"Più svelto che chiedere. Giù tutto d'un fiato.",
		"Mi manca il fiato per le parole lunghe. Vada per la bottiglia.",
		"Stavolta l'acqua si riposa. Alla salute.",
	},
	["cls.shaman.heal.w07.063"] = {
		"stappa una pozione con i denti, beve, e borbotta qualcosa che somiglia a delle scuse rivolte all'acqua.",
		"vuota una piccola fiala rossa e poi, per abitudine, ringrazia comunque gli spiriti.",
	},
	["cls.shaman.heal.w07.064"] = {
		"Una pietra da stregone, tiepida nella mano. Gli spiriti stanno alla larga da qualunque cosa l'abbia fatta, e lo farei anch'io, se non funzionasse.",
		"Pietra della salute. Cerco di non pensare a come è stata fatta. Guarisce, e gli spiriti possono accigliarsi più tardi.",
	},
	["cls.shaman.heal.w07.065"] = {
		"Questa pietra non l'ha fatta la terra. Però fa il suo lavoro.",
		"Pietra strana. La terra non la riconoscerebbe come sua, ma le mie ferite non fanno tante storie.",
	},
	["cls.shaman.heal.w07.066"] = {
		"Tutti gli sciamani che conosco giurano sull'acqua e si portano dietro tre pozioni. Io non faccio eccezione.",
		"L'acqua è per quando ho il tempo di chiedere. Questa è per quando non ce l'ho.",
	},
	["cls.shaman.heal.w07.201"] = {
		"Piano. Prima il freddo, poi va meglio.",
		"Sarà come una sorgente di montagna giù per il colletto. Poi non farà più male.",
		"Preparati al brivido. Il bello viene subito dopo.",
	},
	["cls.shaman.heal.w07.202"] = {
		"{target}, stai perdendo pezzi. Permetti.",
		"Calma, {target}. Gli spiriti hanno visto di peggio.",
		"Resta lì, {target}. Mezzo respiro ed è chiusa.",
	},
	["cls.shaman.heal.w07.203"] = {
		"Strano come l'acqua sembri più tiepida quando va a qualcun altro.",
		"Preferisco curare dieci altri che me una volta sola. Chiedere per loro è facile.",
		"L'acqua mi lascia le mani più volentieri quando la ferita non è mia. E io con lei.",
	},
	["cls.shaman.heal.w07.204"] = {
		"volge il palmo verso la ferita altrui e pronuncia una parola sommessa, e un'increspatura d'acqua limpida passa dalla mano al dolore.",
		"scuote le dita come per liberarle dalle gocce, e l'acqua cade dove serve, qualche passo più in là.",
	},
	["cls.shaman.heal.w07.205"] = {
		"L'acqua comincia a riconoscerti. Non è un complimento.",
		"Chiusa. Gli spiriti ti chiedono di smettere di farne collezione.",
		"Ecco. La prossima volta fatti colpire da un'altra parte: l'acqua si annoia di quel punto.",
	},
	["cls.shaman.heal.w07.206"] = {
		"Continua così. L'acqua ce l'hai addosso.",
		"Non fermarti! L'acqua ti segue là dentro.",
		"Avanti, sono qui dietro con la sorgente.",
	},
	["cls.shaman.heal.w07.207"] = {
		"Guardo chi ho davanti, non il nemico. La mia battaglia è che resti in piedi.",
		"Il suo sangue, la mia acqua. Lo scambio è sempre lo stesso, e lo faccio volentieri.",
		"I nemici li contino gli altri. Io conto le ferite dalla mia parte.",
	},
	["cls.shaman.heal.w07.208"] = {
		"Siediti un momento. Fammi vedere bene.",
		"Ora niente fretta. Lascia che l'acqua lavori con calma: viene meglio.",
		"Non ci insegue nessuno. Non muoverti e lascia che la chiuda per bene.",
	},
	["cls.shaman.heal.w07.209"] = {
		"Acqua dei luoghi profondi, per questa persona vale la pena scomodarti.",
		"Spiriti, guardate con favore chi ho davanti. Garantisco io.",
		"Sorgente sotto di noi, sali per chi mi sta accanto.",
	},
	["cls.shaman.heal.w07.210"] = {
		"La ferita la posso chiudere. Il momento in cui ha capito di poter morire, no. Quello resta.",
		"L'acqua ricuce il taglio. Lo spavento nei suoi occhi devo lasciarlo dov'è.",
		"La carne la ricucio in un respiro. Lo sguardo di chi ha appena visto arrivare la fine ci mette molto di più.",
	},
	["cls.shaman.heal.w07.211"] = {
		"manda verso {target} un filo d'acqua fresca, rapido e sicuro come un pesce nella corrente.",
		"lancia un'occhiata a {target}, valuta la ferita con l'occhio di chi cura, e chiama l'acqua oltre la distanza.",
	},
	["cls.shaman.heal.w07.212"] = {
		"Prego. Ora torna là fuori prima che ci ripensi.",
		"Ecco. Ringrazia l'acqua, non me: io ho solo chiesto.",
		"In piedi. La ferita è chiusa, e la scusa pure.",
	},
	["cls.shaman.heal.w07.213"] = {
		"C'è chi serve l'Orda con l'ascia. Io la servo rimandando indietro interi quelli che la portano.",
		"La mia parte di guerra è piccola e bagnata: chiudere quello che la battaglia apre.",
		"L'Orda vince le sue battaglie in piedi. Qualcuno deve rimetterla in piedi ogni volta che cade.",
	},
	["cls.shaman.heal.w07.214"] = {
		"Non muoverti, a meno che tu non voglia un orecchio in più. L'acqua non va per il sottile con le forme.",
		"Non dimenarti. L'acqua è brava, ma non è un sarto.",
	},
	["cls.shaman.heal.w07.215"] = {
		"Quando curo qualcun altro, sento l'acqua uscire da me e andare dall'altra parte, come un fiume che trova un campo più in basso. Conosce solo la discesa.",
		"L'acqua corre sempre verso chi ne ha più bisogno. Io apro soltanto la chiusa.",
		"L'acqua cerca il punto più basso. Una ferita è un punto basso. Io sto in cima e lascio andare.",
	},
	["cls.shaman.heal.w07.216"] = {
		"Dimmi dove ti fa male. Anzi, non serve: ce l'hai scritto addosso.",
		"Fammi vedere. No, lascia perdere, la vedo da qui.",
	},
	["cls.shaman.heal.w07.217"] = {
		"In gruppo l'acqua va divisa come le razioni. Chi sanguina di più mangia per primo.",
		"Tenere in piedi un gruppo intero è come badare a tanti fuocherelli che vogliono legna tutti insieme. Prima questo, poi il prossimo.",
	},
	["cls.shaman.heal.w07.218"] = {
		"Un'onda sola, e salta da una ferita all'altra come un sasso lanciato a rimbalzare su uno stagno.",
		"L'acqua incatenata passa da chi sta male a chi sta peggio. Sembra sapere sempre chi ne ha più bisogno.",
	},
	["cls.shaman.heal.w07.219"] = {
		"Va tutto bene. Gli spiriti ti tengono: puoi lasciar andare il fiato.",
		"Abbassa le spalle. Con tutta quella tensione l'acqua non riesce a entrare.",
		"Apri il pugno. Il dolore se ne va prima da una mano aperta.",
	},
	["cls.shaman.heal.w07.220"] = {
		"guarda la ferita chiudersi da qualche passo di distanza, con l'occhio critico di un vasaio che giudica una ciotola appena cotta.",
		"annuisce una volta, {g:soddisfatto|soddisfatta}, mentre la ferita altrui si richiude.",
	},
	["cls.shaman.heal.w07.221"] = {
		"In piedi. All'Orda servi più che alla terra.",
		"Su. La terra può aspettarti, l'Orda no.",
	},
	["cls.shaman.heal.w07.222"] = {
		"Non ringraziano mai l'acqua. Ringraziano me. Io lo riferisco quando nessuno ascolta.",
		"La gente ringrazia lo sciamano. Lo sciamano ringrazia l'acqua. L'acqua, per quel che ne so, non ringrazia nessuno.",
		"La gratitudine va alle mani che si vedono. Io mi assicuro che la sorgente abbia la sua parte, in privato.",
	},
	["cls.shaman.heal.w07.223"] = {
		"Non ringraziarmi ancora. Ringraziami quando ce ne andremo da qui con le nostre gambe.",
		"Tieniti i ringraziamenti. La giornata non è finita.",
	},
	["cls.shaman.heal.w07.224"] = {
		"Gli spiriti mi prestano la loro acqua più volentieri per gli altri che per me. Non ho mai chiesto perché. Credo di saperlo.",
		"Quando chiedo per qualcun altro, gli spiriti rispondono prima che io finisca di parlare.",
		"Chiedi per te, e gli spiriti ti pesano. Chiedi per un altro, e vengono e basta.",
	},
	["cls.shaman.heal.w07.225"] = {
		"La prossima volta spostati. L'acqua è gratis, la mia pazienza no.",
		"Fatto. E di questa ferita non parliamo più.",
	},
	["cls.shaman.heal.w07.226"] = {
		"concede alla lotta un attimo di distrazione e un mormorio veloce, e l'acqua balza verso chi ne ha bisogno.",
		"tiene il fulmine in una mano e la guarigione nell'altra, e in questo momento a partire per prima è la guarigione.",
	},
	["cls.shaman.heal.w07.227"] = {
		"Resta vicino a me. L'acqua arriva più lontano di quanto pensi, ma non all'infinito.",
		"Non allontanarti mentre ti curo. L'acqua non rincorre nessuno.",
	},
	["cls.shaman.heal.w07.228"] = {
		"Se cade, sarà colpa mia. Quindi non cade.",
		"Ogni persona che curo è una promessa che ho fatto senza dirla ad alta voce.",
		"Non faccio molti giuramenti. Tenere vivo chi mi sta accanto è quello che mantengo senza che nessuno me lo chieda.",
	},
	["cls.shaman.heal.w07.229"] = {
		"Non ancora. Gli antenati oggi hanno la tavola piena.",
		"Il tuo posto tra gli antenati non scappa. Resta qui ancora un po'.",
	},
	["cls.shaman.heal.w07.230"] = {
		"Il taglio lo posso curare. Quello che c'è dietro tanta foga, no.",
		"Curare è la metà facile. Quella difficile è veder ripartire di corsa verso la mischia chi ho appena curato.",
		"Chiudo la ferita, e chi la portava va subito a cercarsene un'altra. Le mie giornate hanno tutte questa forma.",
	},
	["cls.shaman.heal.w07.231"] = {
		"Un'altra ferita ricucita. L'acqua non si stanca mai: la invidio.",
		"Fatto. Se gli spiriti si facessero pagare a ferita, sarei {g:rovinato|rovinata}.",
		"Ecco. Un rammendo che regge, e nemmeno brutto.",
	},
	["cls.shaman.jest.w07.001"] = {
		"Quanti sciamani servono per accendere un fuoco da campo? Uno, più quattro spiriti che vogliono tutti il merito.",
		"Mi chiedono perché gli sciamani siano così calmi. Prova a discutere ogni giorno con quattro elementi: smetti di sprecare energie con le persone.",
	},
	["cls.shaman.levelup.w07.001"] = {
		"Gli spiriti rispondono un respiro prima di prima. O si fidano di più, o ho finalmente capito dove mettermi.",
		"Qualcosa si è assestato fra me e gli elementi. Un po' più di scioltezza, un po' meno bisogno di chiedere due volte.",
	},
	["cls.shaman.levelup.w07.002"] = {
		"piega le dita e un debole crepitio corre fra l'una e l'altra, sparito prima che qualcuno possa giurarci.",
		"pianta bene i piedi e inspira lentamente; per un istante il suolo sembra chinarsi a {g:incontrarlo|incontrarla}.",
	},
	["cls.shaman.levelup.w07.003"] = {
		"Un po' più di tuono nelle mani. Cerca di non starmi troppo addosso finché non ci faccio l'abitudine.",
		"Gli spiriti hanno deciso che valgo un po' più di fatica. Non sarò io a contraddirli.",
	},
	["cls.shaman.lowhp.w07.001"] = {
		"Spiriti, non ho finito! Ancora una spinta!",
		"Non ancora! Terra, fuoco, chiunque: ancora una spinta!",
		"Spiriti, spingete con me! Non è finita!",
	},
	["cls.shaman.lowhp.w07.002"] = {
		"Lascia perdere l'attacco. Un'onda di cura, subito, o il resto non ha senso.",
		"Il fulmine dopo. Prima l'acqua, o non resterà nessuno a scagliarlo.",
		"Il fulmine può aspettare, l'acqua no. Quando sanguini, la sequenza conta.",
	},
	["cls.shaman.lowhp.w07.003"] = {
		"barcolla all'indietro, e per un battito il debole bagliore attorno alle mani trema come una candela nella corrente.",
		"inciampa; il crepitio intorno a {g:lui|lei} sfrigola e quasi si spegne.",
	},
	["cls.shaman.lowhp.w07.004"] = {
		"Se finisce qui, spero di essermi {g:ricordato|ricordata} di mettere un ankh nella borsa.",
		"La reincarnazione è un bel trucco. Preferirei non averne bisogno oggi.",
	},
	["cls.shaman.lowhp.w07.005"] = {
		"Questo ha fatto male. Adesso sono {g:arrabbiato|arrabbiata}, e gli spiriti peggio.",
		"Ahi. Hai irritato me e gli elementi in un colpo solo. Notevole.",
		"Splendido. Adesso il fuoco è di pessimo umore, e francamente anch'io.",
	},
	["cls.shaman.lowhp.w07.006"] = {
		"Spiriti, tenetemi in piedi ancora un poco. Ve ne sarò {g:debitore|debitrice}.",
		"Acqua, terra, chiunque stia ascoltando: l'aiuto mi serve adesso, non dopo.",
		"Ascoltatemi, spiriti. Non chiedo molto. Solo i prossimi respiri.",
	},
	["cls.shaman.lowhp.w07.007"] = {
		"si passa il dorso della mano sulla bocca, guarda il rosso che ci è rimasto e si volta di nuovo verso il nemico.",
		"ondeggia, ritrova l'equilibrio e lascia uscire una risata breve e dura, senza allegria.",
		"si piega in due per un respiro, poi si raddrizza con un ringhio che sembra salire dagli stivali.",
	},
	["cls.shaman.lowhp.w07.008"] = {
		"Gli elementi suonano ovattati, come sentiti da sott'acqua. Non è un buon segno.",
		"Gli spiriti si stanno zittendo. O sono le mie orecchie. In ogni caso, muoviti.",
	},
	["cls.shaman.lowhp.w07.009"] = {
		"Gli anziani mi hanno insegnato tante cose. «Evita questo» doveva essere una di quelle.",
		"Un mio vecchio maestro, ovunque sia, sta sospirando molto forte.",
	},
	["cls.shaman.lowhp.w07.010"] = {
		"Un altro colpo e prendo la forma del lupo e scappo. L'orgoglio guarisce prima delle ossa.",
		"La forma del lupo è pronta. Se la cosa gira male, quattro zampe battono due.",
		"Nessuna vergogna nel lupo. Meglio uno sciamano vivo su quattro zampe che uno morto su due.",
	},
	["cls.shaman.lowhp.w07.011"] = {
		"Il totem dell'acqua, subito. Che arrivi lui dove le mie mani non ce la fanno.",
		"Pianta il flusso curativo e mettiti dentro. Niente orgoglio.",
	},
	["cls.shaman.lowhp.w07.012"] = {
		"L'Orda non si spezza così facilmente, e nemmeno io.",
		"Ho la testardaggine dell'Orda e la pazienza della terra. Ti stancherai prima tu.",
		"Sanguino, sì. Spezzarmi, no. Chiedi a un orco quanto conta la differenza.",
	},
	["cls.shaman.lowhp.w07.013"] = {
		"Sangue mio sulle mani. È al contrario di come dovrebbe. Rimedia.",
		"Sanguino troppo in fretta per pensare. Allora non pensare. Ricuciti.",
		"È più sangue mio di quanto mi piaccia vederne fuori.",
	},
	["cls.shaman.lowhp.w07.014"] = {
		"sussurra qualcosa di brusco al terreno, quasi un rimprovero, e torna a piantare i piedi.",
		"borbotta una parola secca agli elementi, col tono di chi riscuote un vecchio debito.",
		"ringhia una sola parola alla terra, e la terra, a quanto pare, la sente.",
	},
	["cls.shaman.lowhp.w07.015"] = {
		"Toglietemelo di dosso! L'acqua da sola non arriva abbastanza in fretta!",
		"I miei totem da soli non bastano! Qualcuno me lo levi di torno!",
	},
	["cls.shaman.lowhp.w07.016"] = {
		"Prima avvolgermi nel fulmine, poi la cura. Non confondere l'ordine.",
		"Su lo scudo di fulmini, poi curarmi. Il panico salta i passaggi; io no.",
	},
	["cls.shaman.lowhp.w07.017"] = {
		"Le radici affondano per un motivo. Aggrappati, e non mollare il terreno.",
		"Tieniti al terreno come una vecchia radice tiene un pendio. Il resto di me può pure tremare.",
	},
	["cls.shaman.muse.w07.001"] = {
		"La terra è la più lenta dei quattro ad arrabbiarsi e la più lenta a perdonare. Cerco di restarle amica: in fondo, ci dormo sopra.",
		"Il fuoco dimentica un torto appena ha bruciato qualcosa. La terra se lo ricorda per cent'anni. Sto {g:attento|attenta} a dove scavo.",
		"La terra si sveglia piano e si calma ancora più piano. Quando le chiedo qualcosa, chiedo esattamente quello, e non un sassolino di più.",
	},
	["cls.shaman.muse.w07.002"] = {
		"L'acqua guarisce perché ricorda la forma che una cosa aveva prima di rompersi. Io mi limito a ricordarglielo.",
		"Una ferita è un fiume che ha dimenticato gli argini. Gli spiriti dell'acqua sanno dov'erano.",
		"Non sono io a far guarire l'acqua. Le indico il punto dove serve e mi faccio da parte.",
	},
	["cls.shaman.muse.w07.003"] = {
		"Tutti vogliono che uno sciamano dica cosa farà il cielo domani. Sono {g:uno sciamano|una sciamana}, non un indovino col dito bagnato.",
		"La gente mi chiede che cosa abbia in mente il cielo. Rispondo che il cielo non ha piani: cambia idea, e lo fa a gran voce.",
	},
	["cls.shaman.muse.w07.004"] = {
		"raccoglie un sassolino dal sentiero, lo soppesa nel palmo e lo rimette esattamente dov'era.",
		"si china su un ciottolo, lo rigira due volte come se leggesse qualcosa sul fondo, poi lo rimette al suo posto.",
	},
	["cls.shaman.muse.w07.005"] = {
		"Una pretesa vuole una risposta subito. Una richiesta sa aspettare. Gli spiriti capiscono sempre quale delle due ho portato.",
		"Un paio di volte ho provato a mettere fretta agli elementi. Hanno sentito la fretta, e nient'altro.",
		"Chiedere bene vuol dire essere disposti a sentirsi dire di no. Gli spiriti lo fiutano, quando non lo sono.",
	},
	["cls.shaman.muse.w07.006"] = {
		"Il nostro Capoguerra è uno sciamano. Ci penso quando l'Orda mi chiede cose difficili: lui le chiede agli spiriti, e aspetta la risposta come tutti noi.",
		"Thrall ascolta gli elementi prima di parlare per l'Orda. Non tutti i capi se ne prenderebbero la briga. È uno dei motivi per cui lo seguo volentieri.",
		"A capo dell'Orda c'è uno sciamano. Ogni volta che ho la tentazione di dare ordini agli spiriti, ricordo che perfino lui chiede.",
	},
	["cls.shaman.muse.w07.007"] = {
		"Gli anziani degli orchi raccontano di quando i loro sciamani barattarono gli spiriti con un potere più oscuro, e si accorsero che gli elementi avevano smesso di ascoltarli. Quella storia la tengo stretta.",
		"Ci fu un tempo, dicono gli orchi, in cui gli elementi voltarono le spalle a un popolo intero. Si riavvicinarono piano, e solo perché qualcuno li pregò con umiltà. Non lo dimentico mai.",
	},
	["cls.shaman.muse.w07.008"] = {
		"Adesso nello zaino ci sono quattro totem: terra, fuoco, acqua, aria. Ognuno è costato una prova, e ognuno pesa più o meno quanto la prova.",
		"Ormai porto sulla schiena tutti e quattro gli elementi, intagliati e legati. Le mie spalle lo sanno meglio del mio orgoglio.",
	},
	["cls.shaman.muse.w07.009"] = {
		"Il totem del fuoco è l'unico che pianto con un po' di timore. La terra resta dov'è. Il fuoco vuole sapere fin dove gli è permesso arrivare.",
		"Piantare il fuoco non è come piantare la terra. La terra si assesta. Il fuoco si guarda intorno per vedere cosa può raggiungere.",
	},
	["cls.shaman.muse.w07.010"] = {
		"Il totem dell'acqua non chiede altro che un pezzo di terra e un po' di pazienza. Dei quattro, è quello che terrei se potessi tenerne uno solo.",
		"Cure che continuano a scorrere quando le mie mani sono occupate altrove: ecco cosa dà il totem dell'acqua. Lo ringrazio ancora come se fosse una persona.",
	},
	["cls.shaman.muse.w07.011"] = {
		"L'aria è stata l'ultima a fidarsi di me. Ci sono volute una lunga salita e un'attesa ancora più lunga prima che il vento accettasse di stare in un totem per me.",
		"Il totem dell'aria sembra quasi non esserci, anche quando è piantato. È fatto così, il vento: presente, utile, e mai preso del tutto.",
	},
	["cls.shaman.muse.w07.012"] = {
		"Se inciampi nel totem, chiedigli scusa. Dico sul serio. Porta rancore.",
		"Occhio al totem. Giraci intorno, non scavalcarlo. Gli spiriti badano alle buone maniere.",
	},
	["cls.shaman.muse.w07.013"] = {
		"Il lupo che divento non è mio. È uno spirito che mi presta la sua corsa per un po'. Cerco di restituirgliela com'era.",
		"Ogni volta che lascio la forma del lupo, rivolgo un piccolo cenno a chi me l'ha prestata. La strada è andata più in fretta su quattro zampe che non erano mie.",
	},
	["cls.shaman.muse.w07.014"] = {
		"volta appena il viso, come per offrire un orecchio a qualcosa che l'aria sta dicendo.",
		"smette di camminare all'improvviso, il capo piegato, tutto orecchi per qualcosa che agli altri sfugge.",
	},
	["cls.shaman.muse.w07.015"] = {
		"Un ankh nello zaino, non si sa mai. È uno strano conforto, sapere che gli antenati potrebbero rimandarmi indietro ancora una volta, se lo chiedo con garbo nel momento peggiore.",
		"Compro gli ankh come altri comprano la corda: senza sperare di doverli usare, senza mai farne a meno.",
	},
	["cls.shaman.muse.w07.016"] = {
		"Quando gli spiriti mi prestano i loro occhi, vedo oltre la collina successiva. Il guaio viene dopo: di nuovo nella mia testa, tutto mi sembra vicino e piccolo.",
		"Posso mandare lo sguardo avanti lungo la strada e vedere cosa aspetta laggiù. Rientrare nei miei occhi è come infilare stivali gelati.",
	},
	["cls.shaman.muse.w07.017"] = {
		"Camminare sull'acqua mi fa ancora un po' ridere, ogni volta. Gli spiriti dell'acqua devono trovarmi {g:buffo|buffa}, e mi reggono lo stesso.",
		"Un lago che regge il mio peso come fosse una strada: non mi ci abituerò mai. E spero proprio di non abituarmici.",
	},
	["cls.shaman.muse.w07.018"] = {
		"Ogni fulmine che chiamo era già lassù, in attesa. Io gli indico soltanto la strada. È una lezione di umiltà, quanto poco di tutto questo sia mio.",
		"La gente vede il fulmine partire dalle mie mani e pensa che sia mio. Non lo è. Io sono solo il varco che sceglie di attraversare.",
		"Il fulmine non lo creo io. Io traccio un sentiero, e il cielo decide se gli piace.",
	},
	["cls.shaman.muse.w07.019"] = {
		"Quasi sempre i miei vestiti sanno d'aria bruciata. Alla locanda nessuno mi si siede accanto, e ho smesso di chiedermi perché.",
		"Dopo uno scontro a colpi di fulmine, i peli delle braccia mi restano dritti per un'ora. È difficile sembrare dignitosi mentre si sfrigola un po'.",
		"Il fulmine lascia un odore su tutto ciò che possiedo: aria bruciata e pietra bagnata. Io ci sono {g:affezionato|affezionata}. Gli altri no.",
	},
	["cls.shaman.muse.w07.020"] = {
		"Troppo di un solo spirito è una malattia. Il lavoro di uno sciamano è accorgersene presto.",
		"Dove un elemento diventa troppo forte, la terra si ammala. Siamo qui per questo: per vederlo, e chiedere agli altri di fare da contrappeso.",
		"Quando una terra è malata, quasi sempre è uno spirito che si prende più della sua parte. Ci insegnano a cercare prima di tutto quello.",
	},
	["cls.shaman.muse.w07.021"] = {
		"I viaggiatori dicono che la terra, al nord, è malata di peste fino alle radici. Temo il giorno in cui mi inginocchierò lì ad ascoltare.",
		"Si parla di terre dove i morti camminano e il suolo stesso è marcito. Uno sciamano sente una cosa del genere e la sente nello stomaco. Anche la terra può soffrire, come chiunque.",
	},
	["cls.shaman.muse.w07.022"] = {
		"Quando combatto un elementale, combatto un pezzo del mondo piegato male. Non lo odio. Vorrei rimetterlo a posto.",
		"Gli elementali impazziti non sono mostri. Sono spiriti a cui nessuno chiede più niente. Certi giorni penso che sia questo a renderli furiosi.",
		"Un elementale furioso è uno spirito che qualcuno ha strappato via e poi abbandonato. Chiudo lo scontro perché devo, e non ne vado mai {g:fiero|fiera}.",
	},
	["cls.shaman.muse.w07.023"] = {
		"Quando mi serve coraggio immagino gli antenati in fila dietro di me, troppi da contare. Quasi tutti hanno l'aria paziente. Uno o due sembrano spazientiti con me.",
		"Dietro ogni sciamano c'è una lunga fila di morti che hanno fatto questo lavoro prima. Non li vedo. Cerco di camminare come se loro vedessero me.",
	},
	["cls.shaman.muse.w07.024"] = {
		"Lascia il ruscello pulito come l'hai trovato. L'acqua si ricorda di chi è passato.",
		"Non tirare sassi nel fiume per divertimento. Lì dentro, in un certo senso, ci abita qualcuno.",
		"Prima di bere da una sorgente, chiedi il permesso. Anche ad alta voce va bene. A ridere sei solo tu.",
	},
	["cls.shaman.muse.w07.025"] = {
		"Quando le forze mi si prosciugano, bevo acqua e resto immobile. C'è qualcosa di giusto: gli spiriti prima mi riempiono nel modo più semplice.",
		"Non c'è un incantesimo per recuperare le riserve. Acqua, un posto a sedere, e silenzio. Il rimedio più antico vale anche per gli sciamani.",
		"Di nuovo a secco. Uno sciamano va avanti con ciò che gli spiriti prestano e con acqua semplice, e oggi me ne servirà parecchia.",
	},
	["cls.shaman.muse.w07.026"] = {
		"stappa un otre e, prima di bere, lascia cadere qualche goccia a terra, come se pagasse un piccolo pedaggio.",
		"versa uno spruzzo d'acqua sulla terra prima di bere a lungo, un gesto fatto senza nemmeno guardare.",
	},
	["cls.shaman.muse.w07.027"] = {
		"La gente si aspetta che uno sciamano stia in ginocchio a salmodiare. Alcuni di noi salmodiano con uno scudo su un braccio e una mazza nell'altra mano.",
		"Bastone, ascia o mazza, poco importa. Gli spiriti viaggiano lungo l'arma in ogni caso. Il braccio, però, deve fare la sua parte.",
	},
	["cls.shaman.muse.w07.028"] = {
		"Quando sveglio la terra nella mia arma, diventa pesante nel modo giusto, come la stretta di mano di qualcuno forte.",
		"Con la terra desta dentro l'arma, ogni colpo arriva come se l'avesse scagliato il suolo stesso.",
	},
	["cls.shaman.muse.w07.029"] = {
		"Un giorno il fuoco sull'arma, quello dopo il gelo, il vento quando mi serve velocità. L'arma deve credere di avere quattro padroni. In un certo senso li ha.",
		"Cambio ciò che dorme nella mia arma come altri cambiano gli stivali. Fuoco, gelo, vento: ognuno vuole essere usato in un modo diverso.",
	},
	["cls.shaman.muse.w07.030"] = {
		"Con il fulmine che mi gira intorno come uno sciame di api arrabbiate, mi sento più al sicuro e sembro molto più {g:strano|strana}.",
		"Le piccole sfere di fulmine intorno alle spalle ronzano mentre cammino. Quando si spengono, ormai, quel suono mi manca.",
	},
	["cls.shaman.muse.w07.031"] = {
		"Purgare la magia di un nemico vuol dire chiedere agli elementi di spazzarla via. Lo fanno con cura. Certi giorni vorrei che spazzassero anche la mia testa.",
		"C'è un'onestà soddisfacente nello strappare a un nemico uno scudo preso in prestito. Agli elementi non piacciono le cose che fingono di essere ciò che non sono.",
	},
	["cls.shaman.muse.w07.032"] = {
		"Se lo chiedo, gli spiriti possono portarmi a casa sul vento. Certi giorni lo chiedo. Altri voglio sentire ogni miglio del cammino.",
		"Casa è a una richiesta di distanza, quando ho la forza di farla. È bello avere una porta così, anche quando resta chiusa.",
	},
	["cls.shaman.muse.w07.033"] = {
		"Fra tutti i miei totem, quello che lega i piedi alla terra è il più educato. Non fa male a nessuno. Chiede solo al suolo di trattenere le caviglie altrui per un po'.",
		"Adoro quel totem che trattiene a terra per le sue maniere. Niente fuoco, niente tuono. Solo il suolo che si allunga e dice: piano, piano.",
	},
	["cls.shaman.muse.w07.034"] = {
		"Il piccolo totem del fuoco sputa contro tutto ciò che si avvicina, come un bollitore di cattivo umore. Lo pianto e lo lascio brontolare.",
		"Un totem del fuoco è quanto di più simile a un cane da guardia io abbia: piccolo, testa calda, fedele finché non si consuma.",
	},
	["cls.shaman.muse.w07.035"] = {
		"C'è un totem che prende l'incantesimo destinato a me e lo inghiotte intero. Sento sempre di doverlo ringraziare come si deve, dopo, e non c'è mai tempo.",
		"Il mio totem dell'aria se ne sta lì e si mangia una maledizione puntata alla mia testa, senza una parola di lamento. Ho conosciuto gente con meno coraggio.",
	},
	["cls.shaman.muse.w07.036"] = {
		"Il totem di pietra attira i colpi su di sé e si incrina perché non debba incrinarmi io. Ogni volta ne raccolgo i pezzi, almeno col pensiero.",
		"Pianto la pietra e lascio che la bestia mastichi quella invece di me. Non è coraggio. Non è nemmeno viltà. È il mestiere, e basta.",
	},
	["cls.shaman.muse.w07.037"] = {
		"Se mi senti borbottare, non sto parlando con te. E nemmeno da {g:solo|sola}, se è per questo.",
		"Non badare a me. Sto solo portando avanti una conversazione che tu non senti.",
		"Quando sto {g:zitto|zitta} e fisso un sasso, sto lavorando. Davvero.",
	},
	["cls.shaman.muse.w07.038"] = {
		"Agli elementi non importa niente né dell'Orda né dell'Alleanza. Il fuoco brucia gli uni e gli altri. Io servo l'Orda, e cerco di non fingere che lo facciano anche gli spiriti.",
		"Combatto per l'Orda, ma la terra sotto i piedi di un soldato dell'Alleanza è la stessa terra. Mi ci è voluto parecchio per farci pace.",
		"Il fuoco non giura fedeltà a nessuna bandiera. Io ho giurato la mia all'Orda, e cerco di non confondere le due cose.",
	},
	["cls.shaman.muse.w07.039"] = {
		"Orgrimmar è sorta dalla roccia e dalla polvere in una manciata di anni. Chi pensa che la terra non sappia essere generosa non ha mai camminato per le sue strade.",
		"Una città dell'Orda fatta di pietra rossa, con uno sciamano a capo. Gli elementi devono aver guardato la cosa con un certo interesse.",
	},
	["cls.shaman.muse.w07.040"] = {
		"si siede a gambe incrociate con i palmi aperti sulle ginocchia, respirando piano, come se aspettasse che qualcuno li riempia.",
		"si accomoda, chiude gli occhi e resta immobile, come si aspetta davanti a una porta dopo aver bussato.",
	},
	["cls.shaman.muse.w07.041"] = {
		"Una sola parola secca della terra, e l'incantesimo di un nemico gli muore in gola. È una scortesia. La faccio spesso.",
		"Chiedo al suolo un solo scossone, forte, e la cantilena di qualcuno si ferma a metà. Agli spiriti, a quanto pare, piace interrompere.",
	},
	["cls.shaman.muse.w07.042"] = {
		"L'acqua guarisce e l'acqua gela. È lo stesso spirito con due umori, e ho imparato a chiedere quello giusto.",
		"L'elemento più gentile ha un filo gelido. Una volta lo dimenticavo. Adesso lo tengo a portata per tutto ciò che scappa.",
	},
	["cls.shaman.muse.w07.043"] = {
		"Un fulmine che salta da un nemico all'altro, scegliendo strada facendo. Io lo libero, e poi decide da sé. Dovrebbe preoccuparmi più di quanto mi preoccupi.",
		"Il fulmine a catena non va mai proprio dove me lo aspetto. Salta, sceglie, trova il terzo che non avevo visto. L'aria è più furba di me.",
	},
	["cls.shaman.muse.w07.044"] = {
		"Finalmente la maglia di ferro. È pesante e tintinna, e agli spiriti il rumore non sembra dar fastidio. Alle mie ginocchia un po' sì.",
		"I maestri dicevano che il diritto alla maglia me lo sarei {g:guadagnato|guadagnata}. Adesso porto anelli di ferro e chiedo ancora alla terra di rendermi più difficile da spezzare.",
	},
	["cls.shaman.muse.w07.045"] = {
		"Orchi, troll e tauren sono arrivati agli spiriti ciascuno per la propria strada. Nell'Orda ci scambiamo gli appunti. Agli elementi sembra piacere.",
		"Nell'Orda ogni popolo che parla con gli elementi ha il suo accento. Quando ci incontriamo c'è sempre qualcuno che lo fa in un altro modo, e vale sempre la pena di guardare.",
	},
	["cls.shaman.muse.w07.046"] = {
		"La gente mi porta i suoi guai come se potessi chiedere al cielo di aggiustarli. Quasi sempre ascolto. Sembra aiutarli più di quanto farebbe il cielo.",
		"La gente immagina che io tenga gli elementi al guinzaglio. Quello che tengo davvero accanto a me è la pazienza, e prendono in prestito anche quella.",
	},
	["cls.shaman.muse.w07.047"] = {
		"Gli elementi hanno un loro calendario. Il fuoco non dorme mai del tutto e l'acqua non è mai del tutto sveglia. Io cerco solo di imparare i loro orari.",
		"Ogni spirito ha il suo passo. Il fuoco corre, la terra striscia, l'acqua vaga, l'aria non si ferma mai. Passo le giornate a cercare di camminare accanto a tutti e quattro.",
		"La terra ragiona in secoli, il fuoco in battiti di cuore. Io, nel mezzo, provo a ragionare e basta.",
	},
	["cls.shaman.muse.w07.048"] = {
		"Su una strada lunga e vuota gli elementi sono l'unica compagnia che non si stanca mai di me. Ci parlo più di quanto ammetterei.",
		"Quando cammino da {g:solo|sola}, non lo sono mai del tutto. I sassi sotto i piedi, l'aria, il ruscello che attraverso: li saluto tutti, e mi aiuta a non perdere la testa.",
	},
	["cls.shaman.muse.w07.049"] = {
		"Le montagne c'erano prima del primo sciamano e ci saranno dopo l'ultimo. Mi fa bene ricordare quanto sia piccola la mia parte.",
		"Qualunque cosa chieda alla terra, era già vecchia quando il mio popolo imparò a chiedere. Cerco di parlarle come {g:il nuovo arrivato|la nuova arrivata} che sono.",
		"La pietra su cui siedo è sopravvissuta a dei re e sopravvivrà a me. Accanto a lei abbasso la voce.",
	},
	["cls.shaman.muse.w07.050"] = {
		"No, i totem non hanno un nome. E va bene, ce l'hanno. No, non te li dico.",
		"Ai miei totem non do nomi. So solo quale tiene il broncio.",
	},
	["cls.shaman.muse.w07.051"] = {
		"A volte gli antenati attraversano il mio sonno senza una parola, limitandosi a guardare. Mi sveglio con la sensazione di essere {g:stato ispezionato|stata ispezionata}, e la voglia di fare meglio.",
		"Ogni tanto i vecchi mi fanno visita in sogno. Non spiegano mai niente. Restano lì finché non capisco di essere {g:stato distratto|stata distratta}.",
	},
	["cls.shaman.muse.w07.052"] = {
		"traccia lentamente un cerchio nella polvere con un dito, lo divide in quattro e lo studia come fosse una mappa.",
		"incide quattro brevi segni nel terreno intorno a sé, uno per ogni direzione, e sembra rilassarsi una volta finito.",
	},
	["cls.shaman.muse.w07.053"] = {
		"Un totem non tiene mai il suo dono solo per me. Chi cammina con me ne riceve la stessa parte. Questo, dei totem, mi piace.",
		"Il totem della terra si divide tra i miei compagni, parti uguali, nessun favorito. Una bella lezione per quasi tutta la gente che conosco.",
	},
	["cls.shaman.muse.w07.054"] = {
		"Nei posti alti l'aria si fa loquace. Salgo per il panorama e resto perché lassù qualcosa continua a farmi domande.",
		"In cima a un crinale gli spiriti dell'aria si fanno vicini, curiosi di chi ha fatto la salita. Mi sento sempre un po' {g:interrogato|interrogata}.",
	},
	["cls.shaman.muse.w07.055"] = {
		"Un fuoco da campo è il volto più amichevole che il fuoco mostri. Mi ci siedo accanto e ricordo che lo stesso spirito, chissà dove, oggi ha bruciato un bosco.",
		"Ogni fuoco per cucinare è un piccolo spirito che accetta di rendersi utile. Io lo nutro, lui nutre me. Un accordo onesto, finché dura.",
	},
	["cls.shaman.muse.w07.056"] = {
		"I maestri la fanno sembrare semplice: chiedi, ascolta, ringrazia. Saltano la parte in cui lo spirito ti dice di no davanti a tutti.",
		"Ogni nuova lezione dal maestro sembra facile, e poi ci vuole un mese di figuracce per farla bene.",
	},
	["cls.shaman.muse.w07.057"] = {
		"Il respiro è aria, il sangue è acqua, le ossa sono terra, e il calore nel petto è fuoco. Uno sciamano non è che un piccolo equilibrio dei quattro che va in giro.",
		"Gli elementi li porto dentro: aria nei polmoni, acqua nelle vene, terra nelle ossa, fuoco nella pancia. Tenerli in equilibrio è la prima lezione, e la più difficile.",
	},
	["cls.shaman.muse.w07.058"] = {
		"I veterani della Terza Guerra raccontano di come l'Orda si schierò accanto ai vecchi nemici per respingere i demoni. Ci penso ogni volta che qualcuno dice che un nemico lo è per sempre.",
		"Perfino l'Orda, dicono i vecchi soldati, ha combattuto spalla a spalla con l'Alleanza, una volta, quando arrivarono i demoni. L'equilibrio, a volte, si accompagna a gente strana.",
	},
	["cls.shaman.muse.w07.059"] = {
		"L'acqua ferma ascolta meglio di quella che corre. Quando ho qualcosa di difficile da chiedere, cerco un lago.",
		"Un fiume veloce non sente niente sopra la propria voce. Uno stagno sente tutto. Le mie domande le porto all'acqua quieta.",
	},
	["cls.shaman.muse.w07.060"] = {
		"Ci sono giorni in cui chiamo e non arriva niente, solo l'eco della mia voce. Ormai non me la prendo. Gli spiriti hanno altro da fare.",
		"Il silenzio degli elementi è il suono peggiore che conosca. Passa sempre. Non passa mai in fretta.",
		"Quando gli spiriti non vengono, non alzo la voce. Mi siedo e aspetto che si ricordino di me.",
	},
	["cls.shaman.muse.w07.061"] = {
		"Cammina un po' più piano. La terra ti sente arrivare da lontano.",
		"Pesti i piedi come se ce l'avessi con la terra. A te non ha fatto niente.",
	},
	["cls.shaman.muse.w07.062"] = {
		"Quando morirò, vorrei entrare nella terra piano e senza storie, come fanno le foglie. Fino ad allora intendo darle meno motivi possibili per avere fretta.",
		"Prima o poi sarò terriccio. Non è una minaccia: è un vecchio accordo fra me e il suolo. Solo che non ho fretta di onorarlo.",
		"Un giorno mi stenderò nella terra per sempre. Ci ho fatto pace, purché quel giorno sia lontano.",
	},
	["cls.shaman.muse.w07.063"] = {
		"passa il pollice lungo le venature intagliate di un totem, lisciando una scheggiatura con gesti lenti e pazienti.",
		"tira fuori un totem e lo lucida sulla manica, come un fabbro che ripulisce il martello preferito.",
	},
	["cls.shaman.muse.w07.064"] = {
		"I guerrieri vogliono che lo scontro finisca in fretta. I maghi lo vogliono astuto. Uno sciamano lo vuole in equilibrio, e così nessuno mi ringrazia mai per la parte che non ha notato.",
		"In ogni scontro faccio tre cose insieme: colpisco, curo, e tengo i totem dove devono stare. La terza non la vede nessuno.",
	},
	["cls.shaman.muse.w07.065"] = {
		"La prima cosa che impara uno sciamano è stare in silenzio. Tutto il resto viene dopo, e viene piano.",
		"Prima del fulmine, prima delle cure, c'era l'ascolto. È ancora la parte più difficile del mestiere, e quella in cui sbaglio più spesso.",
		"I miei maestri parlavano pochissimo e ascoltavano moltissimo. Credevo fosse l'età. Era il mestiere.",
	},
	["cls.shaman.muse.w07.066"] = {
		"Per l'Orda, e per l'equilibrio. Non sempre vanno d'accordo. Cerco di restare fedele a entrambi.",
		"Il mio braccio all'Orda, la mia pazienza agli spiriti. Certi giorni è una spartizione facile. Altri no.",
	},
	["cls.shaman.muse.w07.067"] = {
		"Di nuovo un sasso nello stivale. La terra ha il senso dell'umorismo, e non è per niente sottile.",
		"Ogni sassolino che mi finisce nello stivale sembra un piccolo promemoria dal basso: non montarti la testa.",
		"Scuoto lo stivale e un sassolino ricade a terra, soddisfatto. Messaggio consegnato, immagino.",
	},
	["cls.shaman.muse.w07.068"] = {
		"Quando sono {g:arrabbiato|arrabbiata}, il fuoco arriva fin troppo facilmente. È proprio allora che dovrei chiederlo di meno.",
		"Il mio caratteraccio e gli spiriti del fuoco vanno fin troppo d'accordo. Ho imparato a raffreddare l'uno prima di chiamare gli altri.",
		"Il fuoco risponde più in fretta quando sono {g:furioso|furiosa}. Uno sciamano che se ne accorge dovrebbe preoccuparsi, non compiacersene.",
	},
	["cls.shaman.muse.w07.069"] = {
		"Dopo ogni incantesimo dico grazie, a mezza voce. Nessuno lo sente. Non è per loro.",
		"Una parola di ringraziamento per ogni fulmine, ogni cura, ogni totem. Non costa niente, e tiene gli spiriti ben disposti.",
		"Certi sciamani pensano che la gratitudine sia una formalità. Io sospetto che gli spiriti si facciano lenti con chi la dimentica.",
	},
	["cls.shaman.muse.w07.070"] = {
		"Se il terreno comincia a ronzare, fai un passo indietro. O sono io, o è qualcosa che ti piacerebbe ancora meno.",
		"Uno strano crepitio nell'aria? Probabilmente sono io. Se non sono io, scappa.",
		"Quando a me si rizzano i capelli, dovrebbero rizzarsi anche a te. Ti ho avvisato.",
	},
	["cls.shaman.muse.w07.071"] = {
		"Ogni creatura che uccido ha uno spirito che va da qualche parte. Non so dove. Spero sia un posto più gentile della punta della mia arma.",
		"Uccido, perché la strada lo pretende. Poi dedico un pensiero allo spirito che se n'è appena andato. È il minimo che uno sciamano debba.",
		"I cacciatori ringraziano la bestia. Gli sciamani ringraziano lo spirito che la lascia. Non so chi dei due abbia ragione, così faccio entrambe le cose.",
	},
	["cls.shaman.muse.w07.072"] = {
		"conta piano sulle dita, uno, due, tre, quattro, poi ricomincia, come per controllare che non manchi niente.",
		"tocca col pollice la punta di ogni dito, una dopo l'altra, muovendo le labbra: un piccolo conto privato che si ferma sempre a quattro.",
		"mormora a fior di labbra quattro brevi parole, una per ogni elemento, e prosegue come se niente fosse.",
	},
	["cls.shaman.muse.w07.073"] = {
		"Il giorno in cui comincerò a considerare gli elementi come attrezzi, meriterò di perderli. Me lo ripeto più spesso di quanto vorrei.",
		"Una spada è un attrezzo. Uno spirito no. La differenza è che una spada non decide mai di smettere di lavorare per te.",
		"Tratta uno spirito come un martello, e un giorno ti risponderà come tale: duro, e nel momento sbagliato.",
	},
	["cls.shaman.muse.w07.074"] = {
		"Gli stivali smorzano la voce del suolo. Se avessi i piedi più duri camminerei {g:scalzo|scalza} e sentirei tutto.",
		"Ogni paio di stivali è un muro fra me e la terra. Un muro sottile, ma la differenza la sento.",
		"Alla fine di una lunga camminata mi sfilo gli stivali e resto un momento sulla nuda terra. Il suolo ha cose da dire che il cuoio tiene fuori.",
	},
	["cls.shaman.muse.w07.075"] = {
		"Mangiare, dormire, combattere, ridere. Saltane uno e il resto va storto. L'equilibrio non riguarda solo gli spiriti.",
		"Combatti tutto il giorno senza mangiare, e perfino gli elementi ti diranno che pendi da una parte.",
		"Riposati un po'. Un corpo tirato troppo da una parte si spezza come qualunque altra cosa.",
	},
	["cls.shaman.muse.w07.076"] = {
		"C'è sempre un istante, mentre chiamo il fulmine, in cui mi chiedo se si ricorderà da quale parte di me uscire.",
		"Il potere mi attraversa per uscire. Un giorno chiederò troppo, e si porterà via un pezzo di me. Cerco di chiedere con giudizio.",
		"Rispetto il fulmine come si rispetta l'orlo di un dirupo: da vicino, e senza mai voltargli le spalle.",
	},
	["cls.shaman.muse.w07.077"] = {
		"L'Orda è fatta di popoli che il mondo aveva spinto ai margini. Uno sciamano sa cosa sono i margini: è lì che gli elementi si incontrano.",
		"Nessuno ha costruito l'Orda perché fosse comoda. È stata costruita per sopravvivere, con chi era rimasto. Uno sciamano capisce quel genere di equilibrio.",
		"L'Orda sta insieme come gli elementi: tirandosi l'un l'altro quanto basta, e non di più.",
	},
	["cls.shaman.muse.w07.078"] = {
		"L'acqua che non può muoversi inacidisce. Con la gente è lo stesso. Quando resto troppo in un posto, sento che comincio a sapere di palude.",
		"L'acqua ferma è saggia, quella che corre è sana, e quella intrappolata marcisce. Cerco di essere del secondo tipo, quasi sempre.",
	},
	["cls.shaman.quest_complete.w07.001"] = {
		"Monete nella borsa. Quasi tutte se ne andranno in acqua e in una cinghia migliore per lo scudo. Gli spiriti non si fanno pagare, i mercanti sì.",
		"Una giusta ricompensa. Gli elementi lavorano per un grazie; la mia armatura no, e ha di nuovo bisogno di riparazioni.",
		"Pagato. Ne metterò un po' da parte per il maestro. Le nuove lezioni non costano mai poco, anche quando a insegnarle gratis sono gli spiriti.",
	},
	["cls.shaman.quest_complete.w07.002"] = {
		"Questo è sistemato. Se c'è altro che turba questo posto, preferisco saperlo adesso che più tardi.",
		"Fatto. E già che sono qui: qualcuno ha sentito la terra strana, ultimamente? Lo chiedo per conto degli spiriti.",
		"Finito. Chiamatemi di nuovo se le cose vanno storte. Raddrizzarle è più o meno il mio mestiere.",
	},
	["cls.shaman.quest_complete.w07.003"] = {
		"accetta la ricompensa con un cenno, poi si accovaccia un istante a toccare il suolo, come per far sapere anche a qualcun altro che il lavoro è fatto.",
		"intasca il compenso e lancia una breve occhiata al suolo sotto i piedi, come un operaio che si consulta col caposquadra.",
		"prende ciò che {g:gli|le} viene offerto e, prima di voltarsi, mormora una sola parola rivolta alla terra.",
	},
	["cls.shaman.quest_complete.w07.004"] = {
		"I guai di qualcuno ora pesano un po' meno. Gli elementi non se ne accorgerebbero. Io sì, e dovrà bastare.",
		"Un lavoro piccolo, fatto onestamente. Il mondo è troppo grande per aggiustarlo tutto in una volta, ma toppa dopo toppa sta insieme.",
		"Non cambia molto. Cambia qualcosa. È l'unica differenza che un singolo sciamano possa fare.",
	},
	["cls.shaman.quest_complete.w07.005"] = {
		"Sembravano un po' delusi che non ci abbia salmodiato sopra. La prossima volta canticchierò qualcosa, per far contenti loro.",
		"La gente si aspetta che uno sciamano chiuda un lavoro tra fumo e tamburi. Io l'ho chiuso con un sacco e una lunga camminata.",
		"Niente rito, niente fulmini, solo un compito portato a termine. Credo che a chi me l'ha chiesto sia mancato lo spettacolo.",
	},
	["cls.shaman.quest_complete.w07.006"] = {
		"Il compito è fatto e io vado avanti con gli avanzi. Prima l'acqua, poi un'ora di quiete, poi chiederò di nuovo qualcosa agli spiriti.",
		"Mi fanno male i piedi e lo spirito è ridotto a un filo. Oggi gli elementi mi hanno prestato parecchio: adesso tocca al corpo.",
		"Tutto quel camminare e chiamare, e solo ora che il lavoro è finito mi accorgo di quanta stanchezza ho addosso. Gli spiriti riposano quando vogliono. Io devo ritagliarmi il tempo.",
	},
	["cls.shaman.quest_complete.w07.007"] = {
		"Metà del lavoro l'hanno fatta gli spiriti, quindi a rigore spetta loro metà della ricompensa. La loro parte la tengo io, per sicurezza.",
		"La dividerei con gli elementi, ma non passano mai a riscuotere.",
		"Grazie. La terra dice prego. Più o meno.",
	},
	["cls.shaman.quest_complete.w07.008"] = {
		"Sono compiti come questo a tenere insieme l'Orda: fatti come si deve, da qualcuno che avrebbe potuto tirare dritto. Nessuno ne canta.",
		"L'Orda è fatta di commissioni come questa, portate a termine da gente stanca che avrebbe potuto dire di no. Sono {g:contento|contenta} di non averlo fatto.",
		"Il Capoguerra non saprà mai niente di un compito come questo. Credo che approverebbe lo stesso: anche lui è uno sciamano, e sa come si sommano le piccole cose.",
	},
	["cls.shaman.quest_complete.w07.009"] = {
		"si rimette lo zaino in spalla, e i totem all'interno battono l'uno contro l'altro con un suono cavo, di legno.",
		"si sistema meglio lo zaino sulla schiena e ascolta per un momento i totem che si assestano lì dentro.",
		"tira su lo zaino pesante, e qualcosa di intagliato nel legno, all'interno, risponde con uno schiocco.",
	},
	["cls.shaman.quest_complete.w07.010"] = {
		"Metà dei guai che mi pagano per sistemare, la terra aveva provato ad annunciarli. Nessuno ascolta la terra. Per questo esistono gli sciamani.",
		"Se la gente badasse di più al suolo e all'acqua, avrei molte meno commissioni. E sarei anche più {g:povero|povera}. Credo che agli spiriti la cosa faccia ridere.",
		"Quasi tutti chiedono aiuto solo quando il guaio fa già rumore. La terra ne bisbigliava da settimane.",
	},
	["cls.shaman.quest_complete.w07.011"] = {
		"Che il suolo ti resti saldo sotto i piedi. È la cosa migliore che sappia augurare a qualcuno.",
		"Va' in pace. Acqua quando hai sete, fuoco quando hai freddo, e terra salda per tutta la strada.",
		"Il compito è fatto. Che gli elementi siano gentili con questo posto per un bel pezzo.",
	},
	["cls.shaman.quest_complete.w07.012"] = {
		"Quando un compito chiede di uccidere, lo faccio, e dico una parola per ogni spirito che mando via. Non pareggia i conti, ma li tiene onesti.",
		"Certe ricompense si pagano col sangue, più o meno. Gli spiriti non me ne fanno una colpa. Degli antenati sono meno {g:sicuro|sicura}.",
		"Non tutti i compiti lasciano il mondo più in equilibrio. Questo forse sì. Lo chiederò alla terra più tardi, quando sarà tutto quieto.",
	},
	["cls.shaman.quest_complete.w07.013"] = {
		"china il capo verso chi ha fatto la richiesta e poi, più in fretta, verso il suolo ai suoi piedi.",
		"fa un cenno breve e rispettoso, di quelli che si scambiano persone che sanno entrambe quanto costa una strada difficile.",
		"si porta due dita alla fronte in segno di ringraziamento, e lascia che il gesto finisca indicando la terra.",
	},
	["cls.shaman.quest_complete.w07.014"] = {
		"Per ogni compito che porto a termine, gli spiriti sembrano arrivare un po' più in fretta quando li chiamo. Forse tengono il conto. Forse cammino solo più {g:dritto|dritta}.",
		"Un lavoro fatto bene guadagna fiducia: da chi l'ha chiesto e, credo, dagli elementi che guardano.",
		"Strano come finire una commissione faccia sentire più saldo il suolo sotto di me. O forse sono le mie gambe a essersi fatte più salde.",
	},
	["cls.shaman.quest_complete.w07.015"] = {
		"La prossima volta mandate a chiamare uno sciamano finché il guaio è ancora piccolo. Così costiamo meno.",
		"Se le cose ricominciano ad andare storte, mandate a dire presto. Gli spiriti preferiscono prevenire. Anche i miei piedi.",
		"Fatto. Fatemi un favore: non lasciate che le cose si storcano così un'altra volta.",
	},
	["cls.shaman.quest_complete.w07.016"] = {
		"Qui ho finito. La strada aspetta, e con me non è mai stata paziente.",
		"Un compito in meno sulle spalle. Ce ne sarà un altro prima del prossimo fuoco da campo, e in fondo non lo vorrei diverso.",
		"Finito. Zaino, stivali, arma, e via. Uno sciamano che sta fermo troppo a lungo comincia a mettere radici.",
	},
	["cls.shaman.quest_complete.w07.017"] = {
		"Agli elementi le monete non servono. È uno dei motivi per cui mi fido di loro più che di chi mi paga.",
		"Il denaro è roba da gente. Gli spiriti non me ne hanno mai chiesto, e la cosa mi riposa.",
		"L'oro passa di mano in mano, e la terra sotto non se ne accorge. Certi giorni vorrei somigliarle di più.",
	},
	["cls.shaman.quest_complete.w07.018"] = {
		"Ringraziate gli spiriti, non me. Io ho solo portato il messaggio.",
		"Non ringraziatemi troppo. Il grosso l'hanno fatto gli elementi; io li ho solo indirizzati.",
		"La gratitudine è ben accetta. Mandatene un po' anche alla terra: ha tenuto per tutto il tempo.",
	},
	["cls.shaman.quest_complete.w07.019"] = {
		"Mi piace pensare che gli antenati abbiano guardato e annuito. Di rado dicono qualcosa. Un cenno basterebbe.",
		"Alle mie spalle, da qualche parte, un vecchio sciamano morto da tempo sta approvando oppure sospirando. Mi va bene in tutti e due i casi: vuol dire che guarda.",
		"Agli antenati le ricompense non interessano. Interessa che il lavoro sia fatto bene. Questo, credo, lo era.",
	},
	["cls.shaman.quest_complete.w07.020"] = {
		"si scuote dalle mani la polvere della strada e la lascia ricadere a terra, dove deve stare.",
		"batte le mani per togliersi la terra dai palmi, poi si ferma, come per scusarsi del trattamento brusco.",
	},
	["cls.shaman.quest_complete.w07.021"] = {
		"Fatto, e gli spiriti sono rimasti tranquilli per tutto il tempo. Una bella giornata di lavoro.",
		"Finito. Non si è rotto niente che non dovesse rompersi. Lo chiamo un successo.",
	},
	["cls.shaman.quest_progress.w07.001"] = {
		"A metà strada, più o meno. La terra è paziente; per un altro po' posso esserlo anch'io.",
		"Non è finita, ma manca meno. Mettere fretta a un compito è come mettere fretta a un totem: funziona solo quando si è assestato.",
		"Una parte è fatta. Il resto è là fuori, e gli spiriti non me lo andranno a prendere.",
	},
	["cls.shaman.quest_progress.w07.002"] = {
		"si ferma a fare il punto sul lavoro fatto finora, annuisce una volta e guarda verso ciò che resta.",
		"controlla il conto sulle dita, lo trova scarso, e riprende a camminare senza lamentarsi.",
		"preme un piede sul terreno per un momento, come per chiedergli da che parte stia il resto del lavoro.",
	},
	["cls.shaman.quest_progress.w07.003"] = {
		"Ecco, è tutto. È ora di portare la notizia a chi l'ha chiesta, e di far sapere agli spiriti che possono smettere di trattenere il fiato.",
		"È fatto tutto quello che c'era da fare. Adesso la lunga camminata per dirlo.",
		"Il lavoro è completo. Resta solo da riferirlo, e vorrei riuscirci prima che i miei piedi cambino idea.",
	},
	["cls.shaman.reputation_change.w07.001"] = {
		"La fiducia della gente, la fiducia degli spiriti: la stessa moneta lenta, guadagnata allo stesso modo.",
		"Adesso pensano un po' meglio di me. Gli spiriti mi hanno insegnato che la benevolenza si costruisce come un argine: pietra su pietra, e mai di fretta.",
		"Un nome pronunciato con un po' più di gentilezza. Cercherò di tenerlo così: la buona reputazione, come l'equilibrio, si sbilancia facilmente.",
	},
	["cls.shaman.rez.w07.001"] = {
		"Gli spiriti mi hanno lasciato fare un tratto della strada di là, poi mi hanno {g:richiamato|richiamata} per il gomito. Non so se fossi {g:pronto|pronta} a voltarmi.",
		"La morte era silenziosa e piena di voci che quasi conoscevo. Di nuovo la terra sotto i piedi: più rumorosa, più ruvida, mia.",
	},
	["cls.shaman.rezother.w07.001"] = {
		"Torna. La strada non ha finito con te.",
		"Il tuo spirito è ancora vicino, lo sento indugiare. Da questa parte.",
		"Su, torna indietro. È troppo presto per andartene in giro con i morti.",
	},
	["cls.shaman.rezother.w07.002"] = {
		"Richiamare uno spirito è come chiamare qualcuno dall'altra riva di un fiume largo. Chiami, aspetti, e speri che la voce che risponde sia quella giusta.",
		"C'è sempre un momento, dopo che ho chiamato, in cui niente risponde. Dura un respiro. Sembra una stagione.",
		"Chiamo nel silenzio e ascolto. La risposta, quando arriva, non è mai più forte di un sospiro.",
	},
	["cls.shaman.rezother.w07.003"] = {
		"abbassa la voce e chiama verso la sagoma immobile, come si richiama alla mano un animale diffidente.",
		"solleva entrambe le mani sopra il corpo immobile e ve le tiene, i palmi in giù, finché da sotto non risponde un respiro.",
	},
	["cls.shaman.rezother.w07.004"] = {
		"Su, in piedi. Altrimenti ti aspettava una bella camminata.",
		"Ti ho risparmiato la lunga camminata di ritorno. Per ringraziarmi puoi portarmi lo zaino per un po'.",
		"Rieccoti. Non è successo niente di che, a parte la tua morte.",
	},
	["cls.shaman.rezother.w07.005"] = {
		"Ogni spirito che richiamo torna un po' più freddo. Ci mette un po' a dimenticare dov'è stato.",
		"Chi torna dalla morte non è subito lo stesso. Dagli un momento: il calore arriva dopo.",
	},
	["cls.shaman.rezother.w07.006"] = {
		"Spiriti di chi è venuto prima, rimandate indietro chi è caduto qui.",
		"Spiriti ancestrali, aprite la via. Qui c'è un corpo che aspetta ancora chi lo abita.",
	},
	["cls.shaman.rezother.w07.007"] = {
		"Fatto. Per un po' gambe molli e un gran malumore, ma il cuore batte. Mi va bene tutto.",
		"Di nuovo tra i vivi. Con le ossa doloranti, immagino, e nessuna voglia di scherzi. I miei li tengo per dopo.",
	},
	["cls.shaman.rezother.w07.008"] = {
		"preme un palmo contro la terra e mormora; poco lontano, un respiro si blocca e poi ricomincia.",
		"parla all'aria vuota sopra il corpo come se qualcuno vi stesse in piedi, e aspetta.",
	},
	["cls.shaman.rezother.w07.009"] = {
		"Respira. Bene. Ora non farlo mai più.",
		"Eccoti. Non costringermi a venirti a riprendere due volte nello stesso giorno.",
		"Piano, piano. Morire stanca; tornare, ancora di più.",
	},
	["cls.shaman.rezother.w07.010"] = {
		"Lo spirito si era già voltato verso gli antenati. Gli ho chiesto di girarsi. Non era tenuto ad ascoltarmi. L'ha fatto.",
		"I morti non li trascino indietro. Chiedo. Se tornano, è una loro scelta, e ogni volta ne sono {g:grato|grata}.",
	},
	["cls.shaman.thanks.w07.001"] = {
		"Grazie. Parlerò di te agli spiriti: a loro piace sapere chi è stato gentile.",
		"Ti ringrazio. Gli antenati hanno la memoria lunga per le buone azioni, e io pure.",
	},
	["cls.shaman.thanks.w07.002"] = {
		"Grazie. Se mai la terra ti tremerà sotto i piedi, non sarà per colpa mia.",
		"Molto gentile. Ti offrirei in cambio una scintilla di fulmine, ma mi dicono che è un regalo scomodo.",
	},
	["cls.shaman.threat.w07.001"] = {
		"Vattene, e la terra dimenticherà le tue impronte. Resta, e si ricorderà di te a lungo.",
		"Vattene ora, e chiederò agli spiriti di lasciar correre. Non lo chiederò due volte.",
		"Sparisci finché il terreno ti vuole ancora bene. Può cambiare idea in fretta.",
	},
	["cls.shaman.threat.w07.002"] = {
		"Parlo col fulmine quasi ogni giorno. Non darmi argomenti nuovi da raccontargli.",
		"Io e il tuono parliamo spesso. Vuoi che ti nomini?",
		"Gli spiriti mi chiedono della gente che incontro. Finora, su di te, ho usato parole gentili.",
	},
	["cls.shaman.threat.w07.003"] = {
		"lascia correre un sottile crepitio di luce lungo le nocche, senza dire una parola.",
		"abbassa lo sguardo sul terreno sotto i piedi dell'altro, poi lo rialza, senza fretta.",
	},
	["cls.shaman.threat.w07.004"] = {
		"Gli antenati sono pazienti con gli sciocchi. Io lo sono un po' meno di loro.",
		"Gli spiriti mi chiedono calma. Io chiedo a te di andartene prima che smetta di ascoltarli.",
		"Mi hanno insegnato a chiedere prima di colpire. Considera questa la richiesta.",
	},
	["cls.shaman.threat.w07.005"] = {
		"Nella borsa c'è un totem del fuoco che scalpita per uscire. Non dargli un motivo.",
		"Ho un totem del fuoco che non tocca terra da tutto il giorno. Non candidarti.",
	},
	["cls.shaman.victory.w07.001"] = {
		"Il pozzo per ora è a secco. Gli spiriti lo riempiono coi loro tempi, mai coi miei.",
		"Non mi resta una scintilla. Sedersi, bere, aspettare che gli elementi mi riempiano di nuovo.",
		"Fondo del barile. Gli spiriti mi riempiranno di nuovo, ma con calma.",
	},
	["cls.shaman.victory.w07.002"] = {
		"Grazie, spiriti. Stessa ora domani?",
		"Bel lavoro, tutti quanti. E per tutti quanti intendo gli elementi.",
		"Ottimo lavoro, terra. Anche tu, fuoco. Acqua, puoi metterti comoda.",
	},
	["cls.shaman.victory.w07.003"] = {
		"guarda i totem svanire uno dopo l'altro, e china il capo davanti a ciascuno mentre se ne va.",
		"aspetta che l'ultimo totem sia svanito, e solo allora lascia cadere le spalle.",
	},
	["cls.shaman.victory.w07.004"] = {
		"Gli spiriti hanno dato; io dico grazie. Uno sciamano che salta questo passo li ritrova presto sordi.",
		"Prima un grazie, rapido e semplice, prima di ogni altra cosa. Gli elementi tengono un registro, dicono i vecchi sciamani.",
	},
	["cls.shaman.victory.w07.005"] = {
		"Ecco cosa succede quando il cielo si interessa a te.",
		"Hai sfidato gli elementi. La maggior parte di loro non se n'è nemmeno accorta.",
		"Il cielo non si schiera spesso. Oggi si è schierato con me.",
	},
	["cls.shaman.victory.w07.006"] = {
		"È finita. Gli anziani dicono che ogni spirito alla fine trova il suo elemento. Spero che questo ne trovi uno gentile.",
		"Qualunque scintilla avesse, ora è libera. Spero che vada a posarsi in un luogo meno duro di questo.",
		"Lo spirito è andato oltre. Dirò una parola per lui, anche se lui non l'avrebbe mai detta per me.",
	},
	["cls.shaman.victory.w07.007"] = {
		"Io ti avevo avvisato. Be', il fulmine sì. E ad alta voce.",
		"A mia discolpa, prima c'è stato un gran crepitio. Valeva come avviso.",
		"Non puoi dire che il cielo non ti abbia dato il preavviso.",
	},
	["cls.shaman.victory.w07.008"] = {
		"Contare cosa resta: mana, salute, totem. Poi muoversi.",
		"Meno mana, qualche livido nuovo, i totem tutti al loro posto. Uno scambio onesto.",
	},
	["cls.shaman.victory.w07.009"] = {
		"si accovaccia accanto al nemico abbattuto e posa due dita sul terreno lì vicino, una breve cortesia alla terra che lo accoglierà.",
		"sfiora la terra accanto al corpo, appena un attimo, come per presentarlo al suo nuovo custode.",
	},
	["cls.shaman.victory.w07.010"] = {
		"La prossima volta attacca briga con qualcuno che non abbia il cielo dalla sua.",
		"Lezione per il prossimo: mai litigare con uno sciamano che ha sotto i piedi un buon terreno.",
		"Avviso per chi guarda: l'ultima parola è sempre dello sciamano. Di solito è un tuono.",
	},
	["cls.shaman.victory.w07.011"] = {
		"Quattro elementi e ne ho usati due. Gli anziani lo chiamerebbero pigrizia, e avrebbero ragione.",
		"Mi sono {g:ricordato|ricordata} dell'acqua solo alla fine. Uno sciamano con quattro spiriti che ne chiama due spreca il dono.",
	},
	["cls.shaman.victory.w07.012"] = {
		"Ecco. Gli spiriti possono riprendere le loro faccende, e io le mie.",
		"Finito. Spiriti, siete liberi di andare. Grazie, davvero.",
		"È tutto, spiriti. Andate pure, e grazie.",
	},
	["cls.shaman.victory.w07.013"] = {
		"Sotto i piedi il terreno ha smesso di tremare. Non gli piacciono più di quanto piacciano a me.",
		"Il terreno si quieta. Sente il peso di ogni scontro combattuto sopra di lui, e di ogni caduta.",
		"La terra torna quieta sotto di me, come un cane che si riaccuccia a dormire.",
	},
	["cls.shaman.victory.w07.014"] = {
		"si scuote dalle dita qualche scintilla rimasta, come si fa con l'acqua.",
		"scuote le mani; le ultime scintille cadono a terra e si spengono.",
	},
	["cls.shaman.victory.w07.015"] = {
		"La terra a reggere, il fuoco a picchiare, io a gridare. Gioco di squadra.",
		"Un bel lavoro di gruppo. Soprattutto degli elementi, ma c'ero anch'io.",
	},
	["cls.shaman.victory.w07.016"] = {
		"Mi formicolano ancora le dita. Gli elementi lasciano sempre un po' di sé.",
		"Formicolio fino al gomito. Chiamare gli spiriti non è mai gratis.",
	},
	["cls.shaman.victory.w07.017"] = {
		"Riposate, spiriti. Ve lo siete meritato, e presto avrò di nuovo bisogno di voi.",
		"State tranquilli, spiriti. Non passerà molto prima che vi chieda ancora.",
		"Piano, spiriti. È stato un buon lavoro, e non lo dimenticherò.",
	},
	["cls.shaman.victory.w07.018"] = {
		"Qualcuno, chissà dove, metterà in tavola una scodella di troppo. Questa parte gli spiriti non la spiegano.",
		"Forse aveva qualcuno. Quasi tutti ce l'hanno. Gli elementi si riprendono il corpo e lasciano il resto ai vivi.",
	},
	["cls.shaman.victory.w07.019"] = {
		"Ecco. Stenditi nella terra e restaci. Ti era dovuto da tempo.",
		"Giù nella terra, e stavolta resta dove sei. Al resto penseranno gli antenati.",
	},
	["cls.shaman.victory.w07.020"] = {
		"Va' a casa, spirito. Chi ti ha distorto non può raggiungerti là.",
		"Sciolto, finalmente. Ritrova il tuo elemento e dimentica questo posto.",
	},
	["cls.shaman.victory.w07.021"] = {
		"I totem ne sono usciti senza un graffio. Li invidio un po'.",
		"Totem tutti a posto. Io, un po' meno. Loro i colpi non li prendono mai: ecco il segreto.",
	},
	["cls.shaman.victory.w07.022"] = {
		"raddrizza piano la schiena, sciogliendo la rigidità delle spalle, e la carica leggera nell'aria si disperde.",
		"abbassa le mani, e l'odore pungente del fulmine svanisce dall'aria intorno.",
	},
	["cls.shaman.victory.w07.023"] = {
		"Chi si è fatto male? Ditelo. Mi resta acqua per chi ne ha bisogno.",
		"Fatemi vedere i tagli. Gli spiriti dell'acqua mi devono un favore o due.",
	},
	["cls.shaman.victory.w07.024"] = {
		"L'hanno visto solo gli spiriti. Non applaudono, ma nemmeno dimenticano.",
		"Nessuno ha visto, a parte gli spiriti. Come pubblico basta.",
	},
	["cls.shaman.victory.w07.025"] = {
		"Una in più per l'Orda. Agli spiriti la loro parte di merito.",
		"L'Orda è un po' più forte, ora. Dirò agli spiriti che hanno dato una mano.",
	},
	["cls.shaman.victory.w07.026"] = {
		"Come una tempesta che ha detto la sua, passa. Resta l'aria pulita e un braccio indolenzito.",
		"Finisce come finisce una burrasca: d'un tratto, lasciando tutto lavato.",
	},
	["cls.shaman.victory.w07.027"] = {
		"Resta giù. Alla terra piaci di più così.",
		"Riposa lì. Il terreno ti voleva fin dall'inizio.",
		"Resta lì. La terra è stata paziente: lasciati prendere.",
	},
	["cls.shaman.victory.w07.028"] = {
		"raccoglie un pizzico di polvere, lo lascia scorrere tra le dita e borbotta un grazie.",
		"preme un istante il palmo a terra, come si dà una pacca a un cavallo che ha portato bene.",
	},
	["cls.shaman.victory.w07.029"] = {
		"La forma del lupo e via, prima che qualcos'altro venga a vedere cos'era il fracasso.",
		"Niente indugi. Quattro zampe, strada svelta, e via.",
	},
	["cls.shaman.victory.w07.030"] = {
		"Vai, allora. Corri con gli spiriti della tua specie. Nessun rancore da parte mia.",
		"Il tuo spirito è di nuovo libero di vagare. Spero che dove va la caccia sia buona.",
	},
	["cls.shaman.victory.w07.031"] = {
		"Nessun ankh speso oggi. La mia borsa ringrazia gli spiriti.",
		"L'ankh resta nella borsa un altro giorno. Parsimonia e vita: un'ottima accoppiata.",
	},
	["cls.shaman.victory.w07.032"] = {
		"L'equilibrio tiene, per il momento. Non sprechiamolo a guardarci intorno.",
		"La bilancia è di nuovo in pari. Dove si va adesso?",
		"Equilibrio salvo. Ora, prima che passi qualcos'altro, avanti.",
	},
	["cls.shaman.victory.w07.033"] = {
		"resta un momento accanto al corpo, muovendo le labbra, come a spedire qualcosa dietro allo spirito che se ne va.",
		"indugia presso il nemico abbattuto, mormorando qualche parola per lo spirito che l'ha appena lasciato.",
	},
	["cls.shaman.victory.w07.034"] = {
		"Ah! Gli spiriti hanno visto. Per giorni sarò insopportabile.",
		"Di questa mi vanterò con gli spiriti per una settimana. Faranno finta di ascoltare.",
	},
	["cls.shaman.victory.w07.035"] = {
		"Gli antenati approvano, credo. Con loro è difficile distinguere l'approvazione dal sonno.",
		"Se i vecchi hanno guardato, ora annuiscono. O sonnecchiano. Con gli antenati la differenza è poca.",
	},
	["cls.shaman.victory.w07.036"] = {
		"La maglia ha preso quello che gli spiriti non hanno deviato. Fra tutti e due, nemmeno un graffio degno di nota.",
		"Maglia e spiriti hanno tenuto entrambi. Mi accontento.",
	},
	["cls.shaman.victory.w07.037"] = {
		"Mi hanno risposto ancora. Cerco di non darlo mai per scontato: gli spiriti se ne accorgono, quando lo fai.",
		"Sono venuti quando ho chiesto. Ogni volta che succede, mi impongo di stupirmene.",
	},
	["cls.shaman.victory.w07.038"] = {
		"Fatto. Ora, dov'è finita quella scintilla? Mi sa che mi sono {g:bruciacchiato|bruciacchiata} la manica.",
		"Finito, e mi sono di nuovo {g:strinato|strinata} la manica. Lo spirito del fuoco lo trova divertente.",
		"Vinto, e un solo buco bruciato nel mantello. Una buona giornata, per i conti di uno sciamano.",
	},
	["cls.shaman.victory.w07.039"] = {
		"Dopo, ascolto gli spiriti. Non per essere {g:ringraziato|ringraziata}: per sentire se sono contenti.",
		"Un momento di ascolto, dopo. Se gli spiriti sono inquieti, lo scontro non è davvero finito.",
	},
	["cls.shaman.victory.w07.040"] = {
		"spinge col piede un po' di terra su una chiazza bruciata lasciata dallo scontro.",
		"strofina con lo stivale un segno annerito sul terreno finché quasi scompare, mettendo in ordine dopo gli elementi.",
	},
	["cls.shaman.victory.w07.041"] = {
		"Le vie antiche funzionano ancora. Chiedere, ascoltare, colpire. Poi ringraziare.",
		"Chiesto, risposto, fatto. La via più antica che ci sia, e regge ancora.",
	},
	["cls.shaman.victory.w07.042"] = {
		"Il silenzio di dopo è il momento in cui gli spiriti si fanno più vicini. Non so mai cosa dirgli.",
		"Nella quiete che segue, li sento quasi respirare. Poi passa.",
	},
	["cls.shaman.victory.w07.043"] = {
		"Il fulmine ha esposto le sue ragioni. Tu hai resistito fino alla fine. Ammirevole, a modo suo.",
		"Gli spiriti hanno portato un argomento convincente. Tu l'hai perso.",
	},
	["cls.shaman.muse.w39.city.001"] = {
		"Agli elementi chiedo prima le cose piccole. È educazione: a nessuno piace chi si presenta col favore grosso.",
		"Il fuoco che chiamo è generoso, l'acqua è paziente. Nessuno dei due ha mai finto di essere mio.",
	},
]==])
