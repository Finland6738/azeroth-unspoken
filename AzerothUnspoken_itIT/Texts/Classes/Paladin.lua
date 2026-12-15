-- Base texts in Italian, ADR 0063: the lines of the paladin only (a rule that asks exactly this class). One source per
-- pack, context "class:paladin": built at login only for a character of this class, let go otherwise (LANG-2). The
-- rules are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("class:paladin", "itIT", "base_combat", [==[
	["battle.paladin.01"] = {
		"La Luce non chiede vendetta. Chiede giustizia. E la giustizia oggi ha un martello.",
		"La Luce mi chiede di essere {g:giusto|giusta}, non gentile. Oggi lo sarò.",
	},
	["battle.paladin.02"] = {
		"Ardi, o Luce! Che le tenebre ricordino il tuo nome!",
		"Luce, dammi un braccio saldo e occhi limpidi!",
	},
]==])

NS:RegisterContextTexts("class:paladin", "itIT", "base_spells", [==[
	["buff.paladin.01"] = { "Che la Luce ti benedica e ti renda saldo come la pietra di Forgiardente." },
	["rezo.paladin.01"] = {
		"La Luce non abbandona chi l'ha servita. Alzati.",
		"In piedi, nella Luce. Il tuo servizio non è finito.",
	},
]==])

NS:RegisterContextTexts("class:paladin", "itIT", "base_life", [==[
	["lvl.08"] = {
		"La Luce mi chiede di più. Gliene darò di più.",
		"Più forza nelle mani, più peso sulle spalle. È il patto della Luce.",
	},
]==])

NS:RegisterContextTexts("class:paladin", "itIT", "base_classes", [==[
	["cls.pal.battle.01"] = {
		"Le tenebre hanno molti volti. La Luce ne ha uno solo, e oggi è il mio.",
		"Ciò che è guasto non regge a lungo davanti a una luce onesta. Vediamo quanto reggi tu.",
		{ "Per la Luce che veglia sui vivi: torna da dove provieni, e non voltarti.", depth = "elevated" },
	},
	["cls.pal.battle.02"] = {
		"Non temo il buio. Lo porto via con me, un passo alla volta.",
		"Il martello è pesante. Chi lo impugna dev'essere ancora più saldo.",
	},
	["cls.pal.victory.01"] = {
		"Giustizia è fatta. Che la misericordia faccia il resto.",
		"È finita. Ora si curano i feriti. Tutti, anche i loro.",
	},
	["cls.pal.lowhp.01"] = {
		"La Luce non mi ha mai promesso una vita lunga. Solo una vita giusta.",
		"Se devo cadere, che sia davanti a qualcuno. Mai dietro.",
		{ "Luce, non ti chiedo di risparmiarmi. Solo di restare in piedi finché servo.", depth = "elevated" },
	},
	["cls.pal.muse.01"] = {
		"Il martello è facile da sollevare. È la fede che a volte pesa come una montagna.",
		"Mi chiamano campione della Luce. Nessuno chiede cosa vedo la notte, quando la Luce tace.",
	},
	["cls.pal.heal.01"] = {
		"Non sei {og:solo|sola}. La Luce cammina con te, e io con lei.",
		"Appoggiati a me. Il resto lo porta la Luce.",
	},
	["cls.paladin.attack.001"] = {
		"Il sigillo si spezza. Prenditelo tutto!",
		"Eccolo che arriva. Fino in fondo.",
	},
	["cls.paladin.attack.002"] = {
		"Nel buio, e restaci!",
		"La Luce ti trova, ovunque strisci. Ti troverà sempre.",
	},
	["cls.paladin.attack.003"] = {
		"Giù il martello!",
		"Calma... adesso!",
		"Senti quanto pesa!",
	},
	["cls.paladin.battle.001"] = {
		"Dietro di me. Adesso.",
		"Resta dietro di me. L'armatura ce l'ho io.",
		"Tutti dietro di me. Il primo colpo lo prendo io.",
	},
	["cls.paladin.battle.002"] = {
		"Luce, fa' di me un muro che non si possa scalare.",
		"Luce, ardi nell'armatura e non nel mio carattere.",
	},
	["cls.paladin.battle.003"] = {
		"Aura pronta. Sigillo posto. Un respiro, poi via.",
		"Prima il sigillo, poi il colpo. Senza fretta.",
		"Pazienza. A parlare ci pensa il sigillo.",
	},
	["cls.paladin.battle.004"] = {
		"raddrizza le spalle, e un tenue chiarore sembra posarsi sull'armatura come una brina sottile.",
		"alza l'arma in un breve saluto al nemico prima di farsi avanti, una luce pallida lungo il filo.",
	},
	["cls.paladin.battle.005"] = {
		"Ti chiederei di arrenderti, ma conosco quello sguardo.",
		"Mi hanno insegnato a offrire prima la misericordia. Considerala offerta. E rifiutata, immagino.",
		"Sei ancora in tempo per andartene. No? Peccato.",
	},
	["cls.paladin.battle.006"] = {
		"Alt! Finché sono in piedi, qui non passa niente!",
		"Oltre me non si passa.",
	},
	["cls.paladin.battle.007"] = {
		"Ogni scontro lo comincio sperando che sia l'ultimo necessario. Non lo è mai.",
		"Non mi piace. Lo so solo fare bene.",
	},
	["cls.paladin.battle.008"] = {
		"Per la Luce, mi troverai più difficile da smuovere di quanto credi.",
		"La Luce resta qui. E io con lei.",
	},
	["cls.paladin.buff.001"] = {
		"Va' con la benedizione. Cerca di meritartela.",
		"Ecco. Porta questa benedizione con leggerezza, e usala bene.",
	},
	["cls.paladin.buff.002"] = {
		"Ecco la benedizione. Non farmene pentire.",
		"Una benedizione appena fatta. Non si rimborsa.",
		"Adesso hai una benedizione. Cerca di essere all'altezza.",
	},
	["cls.paladin.heal.001"] = {
		"Luce, chiudi questa ferita.",
		"Non muoverti. La Luce è più calda di quanto sembri.",
	},
	["cls.paladin.heal.002"] = {
		"Il calore lascia le mie mani e va dove serve. Non mi sento mai più {g:povero|povera} per questo.",
		"Guarire è come porgere l'ultima brace di un fuoco e vederla attecchire altrove.",
	},
	["cls.paladin.heal.003"] = {
		"{target}, in piedi. Non hai finito.",
		"Calma, {target}. Ci sono io.",
		"{target}, la Luce non ha ancora finito con te.",
	},
	["cls.paladin.lowhp.001"] = {
		"Tutto qui? Ho preso calci peggiori da un cavallo testardo.",
		"Ho sentito prediche che facevano più male. Avanti!",
	},
	["cls.paladin.lowhp.002"] = {
		"Respira. L'armatura c'è ancora, il braccio si muove. Basta per andare avanti.",
		"Ginocchia, non provateci. Non ancora.",
	},
	["cls.paladin.lowhp.003"] = {
		"barcolla, e la luce che l'avvolge si accende più viva invece di spegnersi.",
		"cade su un ginocchio, poi si rialza puntellandosi sull'arma, la mascella serrata, mentre una luce fioca tremola ai bordi dell'armatura.",
	},
	["cls.paladin.lowhp.004"] = {
		"Ecco il limite. L'ho visto da vicino per gli altri, abbastanza spesso. Strano essere io a sporgermi.",
		"L'ultima misericordia è ancora lì, se serve. Non ancora. Non ancora.",
	},
	["cls.paladin.muse.001"] = {
		"La Luce non parla mai a parole. È più come stare dritti con la schiena.",
		"La gente si aspetta che la Luce gridi. Con me per lo più sospira, e dà una spinta.",
		"Quando la Luce arriva, non è come una voce: è più come ricordarsi dove avevo lasciato il coraggio.",
	},
	["cls.paladin.muse.002"] = {
		"L'armatura pesa, ed è proprio questo il punto. Ogni passo deve costare qualcosa, se intendi metterti fra gli altri e il pericolo.",
		"Ho imparato a marciare con la cotta di maglia. La comodità è stata la prima cosa a cui ho rinunciato.",
	},
	["cls.paladin.muse.003"] = {
		"Un martello non taglia e non mente. Semplicemente arriva.",
		"Mi piace il martello per la sua onestà. Tutti lo vedono arrivare.",
	},
	["cls.paladin.muse.004"] = {
		"Sì, l'armatura è lucidata. No, non per vanità. Quasi.",
		"Un'armatura lucente è pessima per muoversi di nascosto. Per fortuna non mi nascondo mai.",
		"Mi dicono che sferraglio. Preferisco dire che mi annuncio.",
	},
	["cls.paladin.muse.005"] = {
		"si ferma a stringere una cinghia del guanto d'arme, provandone la tenuta con un lento serrare del pugno.",
		"passa il pollice su un'ammaccatura dell'armatura, come se ricordasse chi l'ha fatta.",
	},
	["cls.paladin.muse.006"] = {
		"La Mano d'Argento doveva sopravvivere ai suoi fondatori. Certi giorni mi chiedo cosa ne resti, oltre a chi porta ancora il giuramento.",
		"L'antico ordine della Mano d'Argento oggi è disperso. Certe volte il giuramento sembra una casa con metà dei muri crollati.",
	},
	["cls.paladin.muse.007"] = {
		"Una benedizione non mi costa nulla che si veda. Per questo cerco di non darne mai una alla leggera.",
		"Benedico sconosciuti ogni giorno. È la generosità più facile che ci sia, eppure è quella che la gente ricorda.",
	},
	["cls.paladin.muse.008"] = {
		"Un'aura è un dono strano. Chiunque mi stia vicino resiste un po' meglio, e nessuno l'ha chiesto.",
		"Porto con me un piccolo cerchio di protezione ovunque vada. Quasi nessuno se ne accorge, ed è meglio così.",
	},
	["cls.paladin.muse.009"] = {
		"Qualcuno deve stare davanti. Meglio che sia chi porta l'armatura.",
		"Il coraggio c'entra poco. Ho solo un'armatura migliore.",
		"In prima linea, sempre. Qualcuno deve pur dare agli arcieri qualcosa da guardare.",
	},
	["cls.paladin.muse.010"] = {
		"La Luce non mi dà ragione. Mi rende responsabile. Sono due pesi molto diversi.",
		"C'è chi pensa che la Luce scelga da che parte stare. Io credo che chieda solo chi si alzerà, e aspetti.",
	},
	["cls.paladin.muse.011"] = {
		"solleva una mano, e un lieve calore sembra raccogliersi nel palmo prima che lo lasci svanire, inutilizzato.",
		"china il capo per un istante, le labbra in movimento, poi raddrizza le spalle come se un peso avesse trovato il suo posto.",
	},
	["cls.paladin.muse.012"] = {
		"Ogni paladino custodisce un'ultima misericordia per il momento peggiore. Spero di spendere la mia per qualcun altro.",
		"La guarigione più profonda che conosco mi svuota del tutto. La tengo come una moneta cucita nel mantello, per il giorno in cui non ci sarà altro modo.",
		"Potrei versare tutto ciò che ho in un solo corpo ferito, in un unico respiro. Saperlo cambia il modo in cui guardo la gente.",
	},
	["cls.paladin.muse.013"] = {
		"Un sigillo è una promessa fatta all'arma. Colpire è mantenerla.",
		"Prima imponi il sigillo, poi lo scagli. Metà del mestiere è sapere quando lasciarlo andare.",
	},
	["cls.paladin.quest_complete.001"] = {
		"Una promessa mantenuta. È l'unica gloria di cui mi fido.",
		"Fatto come avevo detto. Il resto è solo ricompensa.",
	},
	["cls.paladin.quest_complete.002"] = {
		"È fatto. Se avrai ancora bisogno di me, segui il rumore dell'armatura.",
		"Finito. Chiamami, se c'è dell'altro.",
	},
	["cls.paladin.quest_complete.003"] = {
		"accetta il ringraziamento con un piccolo inchino, come se fosse dovuto a qualcun altro.",
		"china il capo verso chi aveva chiesto, poi si porta una mano al petto in un gesto sobrio e solenne.",
	},
	["cls.paladin.quest_complete.004"] = {
		"Quasi sempre un giuramento vive nelle piccole commissioni, non sui campi di battaglia. Nel prendere, aggiustare, portare.",
		"Nessuno canta delle commissioni. Eppure un giuramento è fatto soprattutto di quelle.",
		"Questa è la parte del giuramento che nessuno vede, e quella di cui vado più {g:fiero|fiera}.",
	},
	["cls.paladin.quest_progress.001"] = {
		"Ecco tutto. Ora riferirlo, come promesso.",
		"Qui ho finito. Una promessa non è mantenuta finché chi l'ha chiesta non lo viene a sapere.",
	},
	["cls.paladin.rezother.001"] = {
		"Respira. Apri gli occhi. È stato solo un momento, per queste cose.",
		"La Luce ti presta un altro giorno. Spendilo bene.",
	},
	["cls.paladin.threat.001"] = {
		"Vattene. Lo offro una volta sola, ed è generosità.",
		"Puoi andartene sulle tue gambe o farti portare via. Scegli in fretta.",
		"Mi hanno chiesto di mostrare misericordia. L'ho fatto, finora.",
	},
	["cls.paladin.threat.002"] = {
		"La Luce vede cosa hai in mente. E anch'io.",
		"Indietro. La Luce è paziente. Il mio braccio, meno.",
	},
	["cls.paladin.victory.001"] = {
		"Basta così. È finita.",
		"È abbastanza. Nessun altro deve cadere qui.",
	},
	["cls.paladin.victory.002"] = {
		"Respira. Controlla le cinghie, poi l'arma, poi i lividi. In quest'ordine.",
		"Prima l'armatura, poi i lividi. L'ordine conta più di quanto sembri.",
	},
	["cls.paladin.victory.003"] = {
		"abbassa l'arma e resta un momento in silenzio, il capo chino su chi è caduto.",
		"pulisce l'arma e la rimette al fianco, mentre il bagliore che l'avvolge si affievolisce piano.",
	},
	["cls.paladin.victory.004"] = {
		"Un'altra ammaccatura. Il fabbro mi adorerà.",
		"Mi toccherà strofinare quest'armatura per giorni.",
		"Qualcuno mi deve una cinghia nuova. Probabilmente io.",
	},
	["cls.paladin.victory.005"] = {
		"Questa parte non mi dà alcun piacere. La Luce mi tiene in piedi, non mi impedisce di sentire.",
		"Anche la vittoria ha un peso. Lo porto come porto le armi: con attenzione.",
	},
	["cls.paladin.victory.006"] = {
		"La Luce ha retto. Ringrazia lei, non me.",
		"Rendi grazie alla Luce. Il mio braccio l'ha solo seguita.",
		"Non la mia sola forza. Mai la mia sola forza.",
	},
	["cls.paladin.victory.007"] = {
		"Uno scontro pulito, una fine rapida. È tutta la misericordia che una battaglia concede.",
		"È finita in fretta. Qui fuori, la gentilezza ha questo aspetto.",
	},
	["cls.paladin.victory.008"] = {
		"Ancora in piedi. Ha retto l'armatura, ha retto il braccio, ha retto la Luce.",
		"Piedi ben piantati, armatura intera, e ancora qui. Bene.",
	},
	["cls.paladin.victory.009"] = {
		"Era giustizia, o solo il braccio più forte? Me lo chiedo ogni volta. Spero di non smettere mai.",
		"La Luce mi ha dato la forza. Se l'ho usata bene è una domanda mia, non sua.",
	},
	["cls.paladin.victory.010"] = {
		"punta l'arma a terra e vi si appoggia, respirando piano finché il tremito non passa.",
		"si preme una mano guantata sul petto e prende un lungo respiro per ritrovare la calma.",
	},
	["cls.paladin.buff.w02.01"] = {
		"Una benedizione data per tempo è un muro alzato prima dell'assedio. Preferisco alzare muri.",
		"Data con generosità, e con convinzione. Una benedizione concessa a malincuore non pesa niente.",
	},
	["cls.paladin.heal.w02.01"] = {
		"posa una mano ferma sulla ferita, e una luce calda vi si raccoglie finché il dolore non ha più dove stare.",
		"pronuncia una parola breve e semplice sulla ferita, e tiene lì la mano finché il sangue non smette di scorrere.",
	},
	["cls.paladin.buff.w06.001"] = {
		"alza una mano in un gesto breve e semplice, e un luccichio dorato si posa sulle spalle e vi svanisce dentro.",
		"traccia un piccolo segno nell'aria, e per un istante la luce attorno a {g:lui|lei} si fa più calda, come il sole tardo su un muro.",
	},
	["cls.paladin.heal.w06.001"] = {
		"La Luce non chiede se la ferita sia meritata. Nemmeno io, almeno fino a dopo.",
		"Non ho mai dovuto convincere la Luce a guarire. Il difficile è smettere di menare colpi quel tanto che basta per chiederglielo.",
	},
	["cls.paladin.heal.w06.002"] = {
		"L'arma può aspettare un battito. La Luce ha altro lavoro per queste mani.",
		"Colpire, risanare, colpire di nuovo. La Luce non lascia mai un paladino con le mani in mano.",
	},
	["cls.paladin.heal.w06.003"] = {
		"In piedi quando te la senti, non prima. La Luce ti ha regalato un po' di tempo.",
		"Respira e lascia passare. Ho chiesto per te, e la Luce ha risposto.",
		"Calma, adesso. Quella ferita appartiene a ieri.",
	},
	["cls.paladin.heal.w06.004"] = {
		"annuisce una volta, con soddisfazione, quando il dolore cede: come davanti a un dovere compiuto a regola d'arte.",
		"serra la mascella mentre il dolore si attenua, come se anche la guarigione fosse un dovere da sopportare in piedi.",
	},
	["cls.paladin.heal.w06.005"] = {
		"Un sorso e di nuovo in prima linea. Una preghiera ci mette più di un tappo.",
		"Giù tutto d'un fiato, come una razione da soldato. Tra un attimo la Luce riavrà le mie mani.",
	},
	["cls.paladin.heal.w06.006"] = {
		"Tutto ciò che mi resta, versato in un colpo solo. Resterò {g:svuotato|svuotata} a lungo, e ne sarò {g:contento|contenta}.",
		"Tutto, subito. Quando chiedo così, la Luce non tiene niente da parte.",
	},
	["cls.paladin.heal.w06.007"] = {
		"preme il palmo guantato sulla ferita, e la Luce vi risale come il calore di un focolare di pietra.",
		"pronuncia una sola volta il nome della Luce, senza enfasi, e un bagliore dorato scorre sulla ferita lasciandola intera.",
	},
	["cls.paladin.heal.w06.008"] = {
		"Il livido guarisce gratis. L'ammaccatura nell'armatura è un altro discorso.",
		"La carne si rimette a posto. Il fabbro, purtroppo, l'armatura me la fa ancora pagare.",
	},
	["cls.paladin.heal.w06.009"] = {
		"La pietra di un warlock nella mano di un paladino. La Luce e io abbiamo convenuto di non parlarne.",
		"Roba da warlock, eppure guarisce lo stesso. Con la Luce ne riparlerò più tardi.",
	},
	["cls.paladin.rezother.w06.001"] = {
		"Alzati. Qualunque cosa ti sia costata la caduta, la Luce l'ha già pagata.",
		"Su, in piedi. Ho fatto più in fretta che potevo; il resto tocca a te.",
	},
	["cls.paladin.attack.w07.001"] = {
		"Giudizio! Pesato, e colpito.",
		"Ecco il tuo verdetto. Consegnato di persona.",
		"Giudizio emesso. Processo breve.",
	},
	["cls.paladin.attack.w07.002"] = {
		"Resta lì dove sei. È un ordine della Luce.",
		"Non muoverti. La giustizia pesa più di quanto sembri.",
		"Ti gira la testa? Bene. Pensa alle tue scelte.",
	},
	["cls.paladin.attack.w07.003"] = {
		"Lascia andare questo mondo. La Luce ti sta aprendo le dita a forza.",
		"Qualunque cosa ti tenga in piedi, ne taglio i fili.",
	},
	["cls.paladin.attack.w07.004"] = {
		"Brucia in un fuoco più pulito del tuo.",
		"Ecco come la Luce dice di no a quelli come te.",
	},
	["cls.paladin.attack.w07.005"] = {
		"Sei quasi alla fine. Lascia che concluda io la frase.",
		"L'ultima parola spetta al martello.",
	},
	["cls.paladin.attack.w07.006"] = {
		"Conta il mana, guarda il colpo. Il resto lo fa la Luce.",
		"Spendilo dove conta. Ogni incantesimo è calore preso in prestito.",
		"Un respiro per incantesimo. Né più né meno.",
	},
	["cls.paladin.attack.w07.007"] = {
		"pronuncia un'unica parola secca, e la luce balza dalla mano come una scintilla dall'acciarino.",
		"protende il pugno guantato, e un lampo dorato gli risponde.",
	},
	["cls.paladin.attack.w07.008"] = {
		"Altra Luce per te. È gratis, e la odierai fino all'ultima goccia.",
		"Il bis? La Luce è molto generosa con quelli come te.",
	},
	["cls.paladin.attack.w07.009"] = {
		"fa girare l'arma in un arco breve e pesante, e il bagliore che la percorre divampa nell'istante del colpo.",
		"accompagna il colpo con tutto il peso del corpo, e l'armatura risuona.",
	},
	["cls.paladin.attack.w07.010"] = {
		"Sigillo posto. Adesso ogni colpo parla per la Luce.",
		"Sigillato. Vediamo se te lo scrolli di dosso.",
	},
	["cls.paladin.attack.w07.011"] = {
		"Prenditelo. È la cosa più pulita che ti tocchi da anni.",
		"Senti questo calore? Non è dalla tua parte.",
		"Questa è la Luce, e non è in vena.",
	},
	["cls.paladin.battle.w07.001"] = {
		"Dovrai passare prima da me, e mi dicono che sono un bel pezzo di strada.",
		"Qui sono la prima cosa che incontri. Fattene una ragione.",
		"Qualunque cosa tu cerchi, ci sono io di mezzo.",
	},
	["cls.paladin.battle.w07.002"] = {
		"Peso sul piede dietro. Che venga lui: sono {g:fatto|fatta} per ricevere.",
		"Non inseguire. Un paladino che insegue ha già ceduto il terreno.",
		"Lascia che colpisca per primo. L'armatura serve proprio a questo.",
	},
	["cls.paladin.battle.w07.003"] = {
		"si tocca la fronte con due dita, poi il petto, e un oro tenue si insinua lungo il filo dell'arma.",
		"mormora poche parole semplici, e l'aria attorno a {g:lui|lei} si scalda come se si fosse aperta una porta su una stanza illuminata.",
	},
	["cls.paladin.battle.w07.004"] = {
		"Fra tutti, hai scelto chi porta l'armatura lucida. Audace. Poco saggio, ma audace.",
		"Con tutta la gente che passa di qui, hai scelto chi brilla. Scelta curiosa.",
		"Avanti. Tutti vogliono ammaccare un paladino, almeno una volta.",
	},
	["cls.paladin.battle.w07.005"] = {
		"Ho giurato di oppormi a cose come questa. I miei giuramenti li mantengo.",
		"In me c'è un giuramento più vecchio di questo scontro. Dice: resta.",
		"Il mio giuramento ha una clausola breve per momenti come questo. Dice: tieni duro.",
	},
	["cls.paladin.battle.w07.006"] = {
		"Torna sottoterra. Ci penserà la Luce a rimboccarti le coperte.",
		"Ti hanno già seppellito una volta. Farò in modo che la seconda sia quella buona.",
		"Chi ti ha svegliato non ti ha fatto un favore. Rimedio io.",
	},
	["cls.paladin.battle.w07.007"] = {
		"Da qualunque fuoco tu sia strisciato fuori, può riprenderti.",
		"Puzzi di zolfo e di patti sbagliati. Facciamola finita.",
		"Un demone. Bene. Con te non devo mai chiedermi se te lo meriti.",
	},
	["cls.paladin.battle.w07.008"] = {
		"I vecchi paladini dicono che la Luce non prova gioia in battaglia. E allora perché arriva così in fretta quando ne comincia una?",
		"Ci insegnano che la Luce è mite. Nessuno spiega perché risponda più in fretta quando ho un'arma in mano.",
	},
	["cls.paladin.battle.w07.009"] = {
		"Bene. Vediamo se il fabbro si è guadagnato la paga con quest'armatura.",
		"Bene. Non lucido quest'armatura per niente.",
	},
	["cls.paladin.battle.w07.010"] = {
		"assesta il peso dell'armatura con un'alzata di spalle e si piazza in pieno sul cammino del nemico.",
		"allarga i piedi, l'armatura che scricchiola, e alza il mento come per farsi vedere bene.",
	},
	["cls.paladin.battle.w07.011"] = {
		"Guardate me. Se fissa me, non fissa voi.",
		"È mio. Che venga da me; voi colpitelo di fianco.",
		"Mi prendo la sua attenzione. Voi fategliela rimpiangere.",
	},
	["cls.paladin.battle.w07.012"] = {
		"Contali: chi è già ferito, chi è avventato, chi avrà bisogno per primo della Luce. Poi combatti.",
		"Metà dello sguardo sul nemico, metà sugli altri. Un paladino non può mai guardare una cosa sola.",
	},
	["cls.paladin.battle.w07.013"] = {
		"Luce, a colpire penso io. Tu pensa a giudicare.",
		"Luce, decidi tu cosa merita chi ho davanti. Io mi limito a consegnarlo.",
	},
	["cls.paladin.battle.w07.014"] = {
		"Ho marciato per ore con quest'armatura addosso. Hai scelto il momento sbagliato per darmi fastidio.",
		"Ore di cammino in armatura completa, e adesso tu. Hai un pessimo tempismo.",
	},
	["cls.paladin.battle.w07.015"] = {
		"L'Alleanza mi chiede di tenere al sicuro la sua gente. Tu sei uno dei motivi per cui deve chiederlo.",
		"Servo l'Alleanza e la Luce, e nessuna delle due mi ha detto di lasciarti passare.",
		"Niente di personale. Porti i colori sbagliati nel posto sbagliato.",
	},
	["cls.paladin.battle.w07.016"] = {
		"Più grosso, più vecchio, più forte di me. La Luce non ha mai dato troppo peso a questi numeri.",
		"Troppo per me, a contare onestamente. Per fortuna la Luce non è mai stata brava con i conti.",
	},
	["cls.paladin.battle.w07.017"] = {
		"Non sei alla mia altezza, e lo sai. Scappa, e non ti seguirò.",
		"Lasciamo perdere. Non puoi vincere, e non voglio essere io a insegnartelo.",
	},
	["cls.paladin.battle.w07.018"] = {
		"prende un respiro lento, e un pallido cerchio di luce si allarga da {g:lui|lei} sul terreno, fermo come una nota tenuta.",
		"lascia che l'aura si posi attorno a {g:lui|lei}, un tremolio leggero ai margini della vista che non vacilla.",
	},
	["cls.paladin.battle.w07.019"] = {
		"Uno grosso. Bene. Mi seccherebbe essermi {g:vestito|vestita} a festa per niente.",
		"Ecco, questo vale la lucidata all'armatura.",
		"Se ne parlerà, comunque vada. Diamo a chi racconta un bel finale.",
	},
	["cls.paladin.battle.w07.020"] = {
		"Ormai piastre dalla testa ai piedi. Al primo colpo trasalisco ancora, e spero di farlo sempre.",
		"Tutta questa corazza, e il primo colpo trova ancora sotto la stessa vecchia paura. Bene. La paura mi tiene {g:onesto|onesta}.",
	},
	["cls.paladin.battle.w07.021"] = {
		"I vecchi paladini dicono che la Mano d'Argento l'avete spezzata voi. Allora sono un pezzo che non ha mai ricevuto la notizia.",
		"Le vecchie storie dicono che la Mano d'Argento cadde per mano del Flagello. Qualcosa del suo giuramento cammina ancora, e cammina verso di te.",
	},
	["cls.paladin.battle.w07.022"] = {
		"Non ho niente contro di te, bestia. Purtroppo tu qualcosa contro di me ce l'hai.",
		"Ti benedirei e ti lascerei andare, ma non mi sembri il tipo che sta fermo per riceverla.",
		"Buono... buono. No? D'accordo, allora.",
	},
	["cls.paladin.battle.w07.023"] = {
		"Prima il sigillo, poi il giudizio, e dopo una parola con te, se mi stai ancora ascoltando.",
		"Il sigillo si posa, il giudizio cala. Se vuoi protestare, fallo in fretta.",
	},
	["cls.paladin.battle.w07.024"] = {
		"Mana per due cure, da tenere da parte comunque vada. Tutto il resto posso spenderlo qui.",
		"Tenere abbastanza riserva per curarmi due volte. Il resto va nello scontro.",
	},
	["cls.paladin.battle.w07.025"] = {
		"Fatti avanti e lasciati pesare. La Luce ha bilance oneste.",
		"Sali sulla bilancia. Leggerò io cosa dice.",
	},
	["cls.paladin.battle.w07.026"] = {
		"piega le dita dentro il guanto d'arme, una alla volta, poi le chiude attorno all'impugnatura.",
		"rotea le spalle una volta sotto l'armatura e lascia uscire un lungo respiro dal naso.",
	},
	["cls.paladin.battle.w07.027"] = {
		"Preferirei essere da qualche parte a riparare steccati. Ma eccoti qui, ed eccomi qui.",
		"Ci sono cento cose che preferirei fare. Nessuna ti lascerebbe passare.",
	},
	["cls.paladin.battle.w07.028"] = {
		"Sapevo che stavi arrivando, cosa fredda. La Luce ha fiuto per quelli come te.",
		"Un paladino non lo si coglie di sorpresa. I morti si tradiscono con quel gelo.",
	},
	["cls.paladin.battle.w07.029"] = {
		"Ogni volta che chiedo, mi aspetto un po' il silenzio. Ogni volta, il calore arriva lo stesso.",
		"Non mi fido mai del tutto che la Luce risponda, finché non lo fa. Finora non mi ha mai {g:deluso|delusa}; io continuo a controllare.",
	},
	["cls.paladin.battle.w07.030"] = {
		"Hai attaccato briga con un giuramento. I giuramenti non si stancano.",
		"Ho promesso di fermare cose come te. Le promesse non si stancano, e io nemmeno.",
	},
	["cls.paladin.battle.w07.031"] = {
		"Niente predica oggi. Ti becchi la versione breve.",
		"Ti farei prima una predica, ma non mi sembri il tipo che ascolta.",
	},
	["cls.paladin.battle.w07.032"] = {
		"affronta la cosa morta a viso aperto, e la luce che {g:lo|la} avvolge si fa più netta, bianca e dura come una selce percossa.",
		"avanza verso il non morto senza esitare, e un bagliore duro si raccoglie lungo le braccia.",
	},
	["cls.paladin.battle.w07.033"] = {
		"La Luce c'era prima di te, demone, e ci sarà dopo.",
		"Ogni patto che ti ha portato fin qui finisce in questo punto.",
	},
	["cls.paladin.battle.w07.034"] = {
		"Non la rabbia. Mai la rabbia. Solo la prossima cosa giusta, fatta fino in fondo.",
		"Pulito. Un paladino che combatte con rabbia è solo un soldato che luccica.",
	},
	["cls.paladin.battle.w07.035"] = {
		"Colpite forte e non preoccupatevi dei lividi. Rimettervi in sesto è compito mio.",
		"Menate pure. Qualunque cosa vi faccia, io la disfo.",
	},
	["cls.paladin.battle.w07.036"] = {
		"Corazza completa, un sigillo e la Luce alle spalle. E tu hai portato... quello. Che coraggio.",
		"Io ho la corazza, un sigillo e un'aura. Tu hai l'entusiasmo. È un inizio.",
	},
	["cls.paladin.battle.w07.037"] = {
		"Diamo alla Luce qualcosa che valga la pena di guardare.",
		"Ecco uno scontro di cui la Luce potrà andare fiera. Facciamo in modo che sia così.",
	},
	["cls.paladin.battle.w07.038"] = {
		"Un respiro per la Luce, uno per il giuramento, e il terzo per lo scontro.",
		"Inspira ciò in cui credo. Espira ciò che temo. Poi via.",
	},
	["cls.paladin.battle.w07.039"] = {
		"Questa parte del giuramento nessuno la dipinge sugli stendardi. Ma ne fa parte lo stesso.",
		"La gloria è roba da canzoni. Questo è solo il giuramento che fa il suo lavoro.",
	},
	["cls.paladin.battle.w07.040"] = {
		"Che finisca in fretta, per tutti e due. È l'unica preghiera che ho per questo momento.",
		"Rapido e pulito, se ci riesco. Questo lo devo perfino a un nemico.",
	},
	["cls.paladin.battle.w07.041"] = {
		"Sono solo una lanterna. Vedrai cosa pensa di te la Luce che ho alle spalle.",
		"Non guardare me. Guarda cosa brilla attraverso.",
	},
	["cls.paladin.battle.w07.042"] = {
		"inchioda il nemico con uno sguardo fermo, di quelli che hanno già emesso il verdetto.",
		"socchiude gli occhi sul nemico come chi legge un atto d'accusa, e lo trova vero riga per riga.",
	},
	["cls.paladin.battle.w07.043"] = {
		"Bene, uno scontro. Cominciavo a pensare di essermi {g:armato|armata} per niente.",
		"Ah, finalmente. Tutta quest'armatura cominciava a sentirsi sola.",
	},
	["cls.paladin.battle.w07.044"] = {
		"Spingi pure. Mi hanno {g:addestrato|addestrata} a essere la cosa che non si sposta.",
		"Un passo indietro puoi farmelo fare. Il secondo ti costerà caro.",
	},
	["cls.paladin.battle.w07.045"] = {
		"Aspetta il primo colpo. Rispondi al secondo.",
		"Non buttare tutto all'inizio. Un paladino resiste più a lungo: è tutto qui il mestiere.",
	},
	["cls.paladin.battle.w07.046"] = {
		"Nel nome della Luce, e con le mie due mani.",
		"La forza la presta la Luce. Le mani sono mie, e sono pronte.",
	},
	["cls.paladin.battle.w07.047"] = {
		"Ho affrontato di peggio, e me ne sono sempre {g:andato|andata} sulle mie gambe.",
		"Qualunque cosa tu sia, ho visto di più brutto, e gli sono {g:sopravvissuto|sopravvissuta}.",
	},
	["cls.paladin.battle.w07.048"] = {
		"posa il palmo sul proprio petto per un battito, come se vi imprimesse un sigillo prima dello scontro.",
		"abbassa il capo per il tempo di un respiro, poi lo rialza con lo sguardo di chi ha ricevuto risposta.",
	},
	["cls.paladin.battle.w07.049"] = {
		"Avanti. Non mi sono {g:messo|messa} addosso tutto questo metallo per restare a guardare.",
		"Allora? Non ho trascinato fin qui tutto quest'acciaio per ammirare il panorama.",
	},
	["cls.paladin.battle.w07.050"] = {
		"Ogni scontro potrebbe chiudere la partita. Ho imparato a mettere in ordine i miei conti nello spazio di un respiro.",
		"Se è questo lo scontro che mi porterà via, che mi trovi a fronte alta.",
	},
	["cls.paladin.battle.w07.051"] = {
		"Da qualche parte c'è chi dorme più tranquillo perché io sono qui fuori. Mi basta come motivo.",
		"Ogni nemico fermato qui è uno che non arriverà mai a un villaggio. Per me basta.",
	},
	["cls.paladin.battle.w07.052"] = {
		"Se va male, ho un trucco. Se va malissimo, ho uno scudo che nessuno può toccare.",
		"Fai del tuo peggio. Posso fare una cosa che pochi sanno fare: smettere di farmi colpire, per un po'.",
	},
	["cls.paladin.buff.w07.001"] = {
		"Prima una benedizione sulle mie spalle. Chiedere aiuto fa parte del giuramento, anche quando a rispondere sono io.",
		"Mi benedico come controllerei le cinghie: non per vanità, solo perché sono io a doverla portare.",
		"Prima di chiunque altro, benedico chi so che ci sarà di sicuro. Cioè io, guarda caso.",
	},
	["cls.paladin.buff.w07.002"] = {
		"posa la mano aperta sul proprio cuore e pronuncia una parola breve, e un oro tenue affonda sotto il palmo.",
		"si benedice con la sobria praticità di chi si allaccia gli stivali, e il bagliore svanisce quasi prima di vedersi.",
	},
	["cls.paladin.buff.w07.003"] = {
		"La Potenza, sul mio braccio. L'arma sembra più leggera, e quindi il prossimo colpo cadrà più pesante.",
		"Un po' più di peso dietro ogni colpo. La Luce non si fa pregare quando c'è da prestare muscoli.",
		"Prima la Potenza. Come spenderla, lo scoprirò strada facendo.",
	},
	["cls.paladin.buff.w07.004"] = {
		"La Saggezza per me, che in pratica vuol dire mana che si riempie più in fretta. Quella vera devo ancora cercarla a piedi.",
		"La chiamano Saggezza. Fa riempire il mio pozzo più in fretta. Se poi mi renda più {g:saggio|saggia}, è tutto da vedere.",
	},
	["cls.paladin.buff.w07.005"] = {
		"Intoccabile per qualche battito, e senza poter menare un colpo. Non è coraggio, ma è il modo di averne ancora dopo.",
		"Nessuna lama mi raggiunge, e ho le mani legate. Uno strano dono, e in questo momento ben accetto.",
	},
	["cls.paladin.buff.w07.006"] = {
		"Che provino a inchiodarmi adesso. Per un po' i miei piedi rispondono solo a me.",
		"Niente lacci, niente prese, niente rallentamenti. Per qualche respiro il terreno non può trattenermi.",
	},
	["cls.paladin.buff.w07.007"] = {
		"La Salvezza, su di me. Non per l'anima: solo perché il bruto là davanti guardi qualcun altro.",
		"Il nome più solenne di tutti, e serve solo a rendermi meno interessante per chi è arrabbiato.",
	},
	["cls.paladin.buff.w07.008"] = {
		"Una benedizione che rende più forte la Luce quando cade su di me. Strana cosa da chiedere, a meno di sapere quanto spesso me ne servirà.",
		"Luce sulla Luce. La prossima guarigione che mi raggiunge andrà più a fondo.",
	},
	["cls.paladin.buff.w07.009"] = {
		"Mi sono {g:benedetto|benedetta} da {g:solo|sola}. Qualcuno doveva farlo, ed ero proprio qui.",
		"La prima benedizione va a chi benedice. Il grado ha i suoi privilegi.",
		"Benedizione fai-da-te. Finora il destinatario non si lamenta.",
	},
	["cls.paladin.buff.w07.010"] = {
		"Benedire me {g:stesso|stessa} ha un che di vanitoso. Poi ricordo chi deve stare in prima fila, e la sensazione passa.",
		"È superbia, puntare la Luce su di me? Ho deciso che è manutenzione. La Luce non ha obiettato.",
		"C'è un po' di superbia, nel posare la Luce sul mio capo. Lascio andare la superbia e tengo la benedizione.",
	},
	["cls.paladin.buff.w07.011"] = {
		"si ferma un attimo a benedirsi, veloce come chi stringe una cintura, poi riparte.",
		"mormora una benedizione sul proprio capo e se la sistema addosso come un vecchio mantello.",
	},
	["cls.paladin.buff.w07.012"] = {
		"Benedizione fatta. Vediamo cosa mi riserva la strada.",
		"Ecco. La Luce è sulle mie spalle; il resto spetta al mio braccio.",
		"La benedizione è addosso. Qualunque cosa ci sia davanti, ci troverà in due.",
	},
	["cls.paladin.buff.w07.013"] = {
		"Una benedizione data a se stessi è più silenziosa di una donata. Nessuno che alzi lo sguardo, nessuno che annuisca. Solo il calore che si posa.",
		"Mi piace l'istante in cui la benedizione si posa: nessun bagliore, solo un piccolo calore che resta, come un sasso che ha trattenuto il sole.",
		"Posata su di me, la benedizione non fa scena. Si sistema e basta, come un inquilino che paga puntuale.",
	},
	["cls.paladin.buff.w07.014"] = {
		"Su ogni schiena può stare una sola mia benedizione, compresa la mia. Scegliere quale è un piccolo rompicapo onesto.",
		"Pochi minuti di benedizione, poi svanisce e la rinnovo. Anche la fede va rinnovata.",
	},
	["cls.paladin.buff.w07.015"] = {
		"Chiederei a un sacerdote, ma il più vicino non è mai dove sono io. Quindi.",
		"Benedirsi da sé: la versione della Luce del tagliarsi i capelli da soli. Funziona, se nessuno guarda troppo da vicino.",
	},
	["cls.paladin.buff.w07.016"] = {
		"Luce, accompagnami fin dove arrivo, e un passo oltre.",
		"Luce sul mio capo e sulle mie mani. Basterà come fodera per l'armatura.",
	},
	["cls.paladin.buff.w07.017"] = {
		"La prima benedizione la do a me, per una ragione egoista: un paladino che cade presto non protegge nessuno.",
		"Restare in piedi fa parte del tenere in piedi gli altri. La benedizione va dove serve di più, e a volte è qui.",
	},
	["cls.paladin.buff.w07.101"] = {
		"Una benedizione per te. Non pesa niente e porterà comunque un po' del tuo carico.",
		"Ecco. La Luce è sulle tue spalle adesso, oltre che sulle mie.",
		"Portala con te. La Luce è generosa, ma le piace essere usata.",
	},
	["cls.paladin.buff.w07.102"] = {
		"Benedizione fatta. No, non serve inginocchiarsi. Anche se non guasterebbe.",
		"Hai la benedizione. Cerca di non montarti la testa: era destinata alle braccia.",
	},
	["cls.paladin.buff.w07.103"] = {
		"Non mi serve sapere un nome per augurare del bene a qualcuno. Nemmeno la benedizione lo chiede.",
		"Qualunque cosa stia per fare, la farà con un po' più di forza. Spero sia qualcosa di buono.",
		"La benedizione arriva e nessuno si volta. Bene. Una benedizione non dovrebbe aver bisogno di pubblico.",
	},
	["cls.paladin.buff.w07.104"] = {
		"alza la mano aperta verso l'altra persona, e un oro tenue le si posa addosso come polline, e sparisce.",
		"traccia un breve segno verso chi ha di fronte, semplice e sicuro come una stretta di mano.",
	},
	["cls.paladin.buff.w07.105"] = {
		"Adesso niente può toccarti, e tu non puoi toccare niente. Fatti indietro e respira.",
		"Per qualche battito sei intoccabile. Usali per metterti al sicuro, non per strafare.",
	},
	["cls.paladin.buff.w07.106"] = {
		"Le gambe sono di nuovo tue. Corri o carica, come preferisci.",
		"Qualunque cosa ti tenesse i piedi ha appena perso la presa. Muoviti.",
		"Libertà di movimento. Non sprecarla restando lì.",
	},
	["cls.paladin.buff.w07.107"] = {
		"La Potenza, per te. Colpisci un po' più forte di quanto volevi.",
		"Il tuo braccio pesa di più, adesso, nel senso buono. Mettilo all'opera.",
		"Ora nel tuo colpo c'è un po' della forza della Luce. Mira bene.",
	},
	["cls.paladin.buff.w07.108"] = {
		"La Salvezza, a chi ne ha bisogno. L'anima resta affar suo; questa serve solo a far guardare altrove le cose arrabbiate.",
		"Un nome solenne per un favore discreto: chi la porta diventa semplicemente meno interessante da inseguire.",
	},
	["cls.paladin.buff.w07.109"] = {
		"A qualcuno serve un braccio più forte, a qualcun altro un pozzo di mana più pieno. Un'occhiata, e decido.",
		"Scegliere una benedizione per qualcuno è una lettura rapida: come si regge, cosa porta, cosa sta per fare.",
	},
	["cls.paladin.buff.w07.110"] = {
		"Una buona benedizione è come una buona cinghia: nessuno ci pensa finché non regge al momento giusto.",
		"Entro un minuto si dimenticherà di averla. Va bene così: la benedizione, invece, non si dimentica di chi la porta.",
	},
	["cls.paladin.buff.w07.111"] = {
		"Va' nella Luce, ed esci dall'altra parte di qualunque cosa ti aspetti.",
		"Che regga quando ne avrai più bisogno, e passi inosservata il resto del tempo.",
		"Che la Luce ti tenga in piedi, e me abbastanza {g:vicino|vicina} da aiutarti.",
	},
	["cls.paladin.farewell.w07.001"] = {
		"Addio. Cammina a testa alta, e tieni qualcuno alle spalle.",
		"Buona strada. Se i guai ti trovano, trova un paladino.",
		"Alla prossima. Occhio ai posti bui, e che l'orgoglio non ti impedisca di chiedere aiuto.",
	},
	["cls.paladin.greet.w07.001"] = {
		"Salute. Se c'è qualche guaio sulla tua strada, mi piacerebbe saperlo.",
		"Salve. Ti serve una mano, una benedizione o solo qualcuno che cammini accanto? Ho tutte e tre le cose.",
	},
	["cls.paladin.greet.w07.002"] = {
		"Salve. Sì, l'armatura pesa. No, non mi dà fastidio. Sì, lo chiedono tutti.",
		"Salute. Non badare al bagliore: è quasi del tutto innocuo.",
	},
	["cls.paladin.heal.w07.001"] = {
		"La Luce lavora sotto l'armatura, dove io non arrivo, e cura i lividi a uno a uno.",
		"Nessuna fibbia la ferma. La Luce scivola sotto l'armatura e trova ogni livido che non avevo contato.",
		"Per questo non devo slacciare nemmeno una cinghia. La Luce entra sotto l'armatura come se conoscesse la strada.",
	},
	["cls.paladin.heal.w07.002"] = {
		"Chiedere la Luce per me sembra ancora come prendersi il posto migliore a tavola. Lo prendo lo stesso: una guardia a terra non protegge nessuno.",
		"C'è una piccola vergogna nel rivolgere la Luce sulla mia pelle. Più piccola di quella di cadere dove altri avevano bisogno di me.",
	},
	["cls.paladin.heal.w07.003"] = {
		"Luce, un poco per me. Poi di nuovo agli altri.",
		"Rimettimi in sesto in fretta, Luce. C'è ancora del lavoro in piedi.",
		"Luce, rimettimi in piedi. Al resto penso io.",
	},
	["cls.paladin.heal.w07.004"] = {
		"posa la mano guantata ben aperta sulle proprie costole, e un tepore dorato si allarga dal palmo.",
		"si preme il palmo sul fianco e mormora poche parole semplici; la luce che risponde è quieta e scrupolosa.",
		"chiude gli occhi per la durata di un respiro, e un chiarore pallido {g:gli|le} scorre addosso dalle spalle in giù.",
	},
	["cls.paladin.heal.w07.005"] = {
		"Luce Sacra è una parola lenta da pronunciare con qualcosa che ti colpisce. Ogni colpo ne allontana un po' la fine.",
		"La Luce Sacra vuole tutto il respiro, dall'inizio alla fine. Chi mi sta menando colpi non sembra mai capirlo.",
		"A metà della Luce Sacra, un altro colpo, e le parole inciampano. Riprendi la frase dove è caduta e finiscila.",
	},
	["cls.paladin.heal.w07.006"] = {
		"Fuori dalla mischia c'è tempo per la guarigione lunga. Luce Sacra, lenta e completa, e nessuno a interromperla.",
		"La Luce Sacra è una cura per i momenti di quiete: lunga da pronunciare, completa quando arriva. Questo è uno di quei momenti.",
	},
	["cls.paladin.heal.w07.007"] = {
		"Lampo di Luce. Non è molto, ma è rapido, e rapido è tutto quello che posso permettermi con questo addosso.",
		"Un lampo, non un incendio. Mi tiene in piedi tra un colpo e l'altro, ed è tutto ciò che gli chiedo.",
		"Piccolo e veloce, come un punto di cucito dato di corsa. Il Lampo di Luce è fatto per momenti così.",
	},
	["cls.paladin.heal.w07.008"] = {
		"Una veloce. Non ho tempo per la versione lunga.",
		"Preghiera corta, guarigione corta. Neanche lo scontro ha finito.",
	},
	["cls.paladin.heal.w07.009"] = {
		"Il Lampo di Luce costa poco e dà poco. Tre lampi costano comunque meno di una caduta.",
		"Preferisco tre piccole cure a una grande che si fa aspettare. Alla Luce non dispiace sentirsi chiedere spesso.",
	},
	["cls.paladin.heal.w07.010"] = {
		"Ho sempre pensato di spenderla per qualcun altro. Oggi quel qualcun altro sono io, e alla Luce non sembra importare.",
		"L'ultima misericordia, versata nelle mie stesse ferite. Non è come la immaginavo, ma un paladino a terra non spende più niente.",
	},
	["cls.paladin.heal.w07.011"] = {
		"si posa entrambe le mani sul petto, e la luce si riversa tutta in una volta: il volto resta pallido, il corpo intero.",
		"si preme una mano sul cuore; un bagliore bianco e oro {g:lo|la} attraversa da capo a piedi, e con esso se ne va ogni stilla di magia.",
	},
	["cls.paladin.heal.w07.012"] = {
		"Ferite chiuse, e non una goccia di mana nemmeno per un sigillo. Il resto dello scontro lo fa il braccio.",
		"Il corpo è pieno e il pozzo asciutto fino al fondo. Da qui in poi combatto come un soldato qualunque, e spero che basti.",
		"Ferite chiuse in un colpo solo, mana sparito nello stesso istante. Adesso restiamo io e l'arma.",
	},
	["cls.paladin.heal.w07.013"] = {
		"Certi giorni mi chiedo se la Luce risponda a me o solo all'abitudine di chiedere. Il taglio si chiude comunque.",
		"Se sia grazia o solo esercizio, non sempre lo capisco. La ferita si chiude, e ho smesso di aver bisogno di saperlo.",
	},
	["cls.paladin.heal.w07.014"] = {
		"Il giuramento dice di proteggere chi non si regge in piedi. In questo momento sono io, e il giuramento non fa eccezioni.",
		"Proteggi chi è caduto, dice il giuramento. Non aggiunge «tranne te». Ho controllato.",
	},
	["cls.paladin.heal.w07.015"] = {
		"Tutta quella fatica, e la Luce la cancella in un respiro. Riprova.",
		"Ferite chiuse. Temo che dovrai ricominciare da capo.",
		"Ogni graffio che mi hai fatto, sparito. Ricominciamo?",
	},
	["cls.paladin.heal.w07.016"] = {
		"Sembra sempre di avvicinarsi troppo a una forgia: prima il calore sul viso, poi dentro tutte le ossa.",
		"Prima un tepore sulla pelle, poi più a fondo, finché anche i vecchi dolori si ricordano di essere stati giovani.",
	},
	["cls.paladin.heal.w07.017"] = {
		"Il mana speso sulla mia pelle è un giudizio che non scaglierò dopo. Ne vale la pena, finché a scagliare resto io.",
		"Ogni cura che tengo per me è un sigillo che poi non potrò permettermi. Il braccio dovrà lavorare di più per compensare.",
	},
	["cls.paladin.heal.w07.018"] = {
		"ruota piano la spalla mentre il dolore svanisce, saggiando l'articolazione come si prova il cardine di una porta.",
		"piega due volte la mano risanata, poi una terza, come se non se ne fidasse ancora del tutto.",
		"butta fuori l'aria dal naso in un lungo respiro e si raddrizza, il dolore sparito dalla postura.",
	},
	["cls.paladin.heal.w07.019"] = {
		"Ecco. Le costole smettono di protestare a ogni respiro.",
		"Respirare non fa più male. Avevo dimenticato quanto spazio ci sia in una boccata d'aria.",
		"La fitta al fianco molla la presa, e di colpo riesco di nuovo a stare {g:dritto|dritta}.",
	},
	["cls.paladin.heal.w07.020"] = {
		"Basta così. Non c'è tempo per essere {g:integro|integra}, solo per restare in piedi.",
		"Non del tutto a posto, solo abbastanza. Per ora dovrà bastare.",
		"Meglio a metà della guarigione che a metà strada dalla tomba.",
	},
	["cls.paladin.heal.w07.021"] = {
		"In quella ci sono {g:entrato|entrata} a occhi aperti. La cura è gratis; la lezione la pago in orgoglio.",
		"Darei la colpa al nemico, ma l'ho visto arrivare e non ho fatto un passo.",
		"Guarire la ferita è facile. Guarire dalla figuraccia che l'ha causata richiederà più tempo.",
	},
	["cls.paladin.heal.w07.022"] = {
		"Una boccetta per me, il mana per quel che verrà. La Luce non se la prenderà per un po' di parsimonia.",
		"Perché sprecare una preghiera su di me, quando basta una fiaschetta? La Luce la tengo per i sigilli.",
	},
	["cls.paladin.heal.w07.023"] = {
		"Sa di pentola di rame. Funziona a meraviglia.",
		"Amara come l'umore di un sergente. Bene, sta facendo effetto.",
		"Bleah. Chi le prepara non ne ha mai dovuta bere una.",
	},
	["cls.paladin.heal.w07.024"] = {
		"stappa la fiala coi denti, sputa via il tappo e la vuota senza abbassare la guardia.",
		"manda giù una pozione rossa tutta d'un fiato e getta via la fiala vuota.",
	},
	["cls.paladin.heal.w07.025"] = {
		"Un paladino che tracanna da una fiala come un mercenario qualunque. L'umiltà ha tante forme; questa ha un sapore orribile.",
		"Niente bagliore, niente mani calde, solo una bottiglia. Mi fa bene ricordare che la Luce non è l'unica misericordia al mondo.",
	},
	["cls.paladin.heal.w07.026"] = {
		"Quando il mana è finito, la bottiglia risponde ancora. Benedetto l'alchimista che l'ha riempita.",
		"Il mana finisce; alle fiale non importa. È tutto il loro fascino.",
	},
	["cls.paladin.heal.w07.027"] = {
		"Chiunque abbia fatto questa pietra, preferisco non chiedere come. È calda nella mano, e la ferita si chiude lo stesso.",
		"Una pietra verde che crepita appena, e sono di nuovo {g:intero|intera}. Ringrazierò chi l'ha fatta e non farò altre domande.",
	},
	["cls.paladin.heal.w07.028"] = {
		"Una pietra in meno in tasca, una ferita in meno addosso. Buon cambio.",
		"Addio pietra. A chi l'ha fatta devo un grazie.",
	},
	["cls.paladin.heal.w07.029"] = {
		"stringe nel pugno una piccola pietra verde finché non si sbriciola, e il colore riaffiora sul suo viso.",
		"riduce in polvere la pietra verde con una mano sola e butta fuori il fiato mentre il chiarore pallido {g:lo|la} pervade.",
	},
	["cls.paladin.heal.w07.030"] = {
		"I vecchi paladini hanno un detto: un cavaliere troppo orgoglioso per curarsi è solo un caduto che ha preso la strada lunga.",
		"«Prima curati, poi pensa alla linea», dicono i vecchi paladini. Sembra egoismo, finché non hai visto una linea spezzarsi.",
	},
	["cls.paladin.heal.w07.031"] = {
		"La Luce mi cura esattamente come curerebbe uno sconosciuto. Niente di più perché la servo. Lo trovo stranamente consolante.",
		"Nessun favore per i devoti. La Luce chiude i miei tagli con la stessa cura semplice che darebbe a chiunque.",
	},
	["cls.paladin.heal.w07.032"] = {
		"Per la Luce, non ancora.",
		"Luce, tienimi insieme ancora un po'.",
		"Non qui, non adesso. Risanami, Luce.",
	},
	["cls.paladin.heal.w07.033"] = {
		"fa un passo indietro dalla mischia, il capo chino per un solo respiro, e si rifà avanti mentre il bagliore svanisce ancora dall'armatura.",
		"si gira sotto un colpo, mormora una parola rapida, e un lampo dorato sigilla lo squarcio prima che arrivi il successivo.",
	},
	["cls.paladin.heal.w07.034"] = {
		"La Luce mi risponde in fretta, ogni volta. È proprio il genere di cosa di cui un paladino non deve mai cominciare a vantarsi.",
		"Chiedo, e la ferita si chiude. Sarebbe facile credermi speciale. Mi sforzo molto di non farlo.",
	},
	["cls.paladin.heal.w07.035"] = {
		"La Luce non lascia cicatrici. Certi giorni ne vorrei una, solo per ricordare quanto è costato.",
		"Neanche un segno sulla pelle. Il corpo dimentica così in fretta. Cerco di ricordare io al posto suo.",
	},
	["cls.paladin.heal.w07.036"] = {
		"si abbassa su un ginocchio mentre la cura fa effetto, e resta così un momento più del necessario.",
		"allenta una cinghia al collo e aspetta, gli occhi socchiusi, che se ne vada l'ultimo dolore.",
	},
	["cls.paladin.heal.w07.037"] = {
		"Meglio. Molto meglio. Buffo come il dolore lo noti solo quando se ne va.",
		"Così va bene. Tutte le giunture si sciolgono insieme, come un pugno che si apre.",
		"Eccolo che se ne va. Il dolore fa i bagagli e sparisce senza nemmeno protestare.",
	},
	["cls.paladin.heal.w07.038"] = {
		"Giudizio scagliato, un respiro per curarmi, e di nuovo a menare. Un istruttore lo chiamerebbe lavoro pulito.",
		"Scaglio il giudizio, chiudo la mia ferita mentre colpisce, e riprendo a menare. Anche curarsi è un passo dell'esercizio.",
	},
	["cls.paladin.heal.w07.039"] = {
		"Un guaritore in armatura pesante. I sacerdoti non sanno mai bene cosa pensare di noi, e nemmeno i guerrieri.",
		"Troppa armatura per un guaritore, troppa misericordia per un soldato. Adesso, essere entrambe le cose mi tiene in vita.",
	},
	["cls.paladin.heal.w07.040"] = {
		"In piedi, muro. Chi mi sta dietro ne ha ancora bisogno.",
		"Uno scudo bucato non protegge nessuno. Tappa i buchi, poi fatti di nuovo avanti.",
		"Contano sul fatto che la prima linea tenga. La prima linea sono io, quindi si cura per prima.",
	},
	["cls.paladin.heal.w07.041"] = {
		"Non c'è nessun altro da chiamare. Solo la Luce e io: una compagnia più piccola di quanto sembri, e migliore.",
		"Senza nessuno intorno, mi curo da me. Alla Luce non sembra pesare una lista di pazienti così corta.",
	},
	["cls.paladin.heal.w07.042"] = {
		"Ecco fatto. Allora, a che punto eravamo?",
		"Meglio. Ora, io e te avevamo un conto in sospeso.",
		"Bene. Tutto sistemato, e la pazienza non è aumentata.",
	},
	["cls.paladin.heal.w07.043"] = {
		"Io sono solo la lampada; la Luce è la fiamma. Anche una lampada va riparata ogni tanto, perché la fiamma abbia dove stare.",
		"Ciò che la Luce mi restituisce, me lo restituisce perché il lavoro continui. Non per me. Per il lavoro.",
	},
	["cls.paladin.heal.w07.044"] = {
		"La carne si rimargina più in fretta della stanchezza. Sulla stanchezza la Luce non ha mai avuto granché da dire.",
		"Il taglio è sparito; la fatica resta. Nessun incantesimo che conosco arriva così in fondo.",
	},
	["cls.paladin.heal.w07.045"] = {
		"si asciuga il sangue dalla fronte col dorso del polso, mentre la ferita sotto si richiude.",
		"sputa una volta, fa una smorfia, e scrolla le spalle mentre il dolore allenta la presa.",
	},
	["cls.paladin.heal.w07.046"] = {
		"Le mie cure le tengo brevi. La Luce è spesa meglio per chi non ha un'armatura come la mia.",
		"Quanto basta per me, non di più. Presto qualcuno di più fragile avrà bisogno del resto.",
	},
	["cls.paladin.heal.w07.047"] = {
		"Ogni volta che la Luce chiude una mia ferita, sembra dire la stessa cosa breve: non ancora, c'è altro da fare.",
		"La risposta della Luce alle mie ferite è sempre la stessa: servi ancora per un po'. Non mi stanco mai di sentirla.",
	},
	["cls.paladin.heal.w07.048"] = {
		"Tutto a posto. Se qualcuno chiede, qui non è successo niente.",
		"E di quel livido non resta niente. Non ne parleremo mai più.",
	},
	["cls.paladin.heal.w07.049"] = {
		"Mi hanno insegnato a chiedere alla Luce in modo semplice, senza fronzoli. Risanami. Basta una parola, se è sentita.",
		"Niente paroloni per le mie ferite. Una richiesta semplice, fatta con onestà, e la Luce fa il resto.",
	},
	["cls.paladin.heal.w07.050"] = {
		"Tutto quello che ho. Prendilo, Luce, e rimettilo dentro di me.",
		"Fino all'ultima goccia, Luce, in questo solo corpo.",
	},
	["cls.paladin.heal.w07.051"] = {
		"fa scorrere un rapido guizzo di luce sulla propria ferita, quasi senza fermarsi tra un colpo e l'altro.",
		"pronuncia secca una parola breve, e un lampo dorato sfiora l'armatura e svanisce.",
	},
	["cls.paladin.heal.w07.052"] = {
		"Un giorno chiederò e non basterà. Non oggi. Oggi la ferita si chiude, e mi prendo l'oggi.",
		"Prima o poi ci sarà una ferita che nessuna Luce potrà chiudere. Non la temo molto. Solo, non voglio che sia questa.",
	},
	["cls.paladin.heal.w07.053"] = {
		"I tagli sono chiusi, ma sotto tutta quest'armatura sudo ancora. Certe miserie la Luce le lascia a me.",
		"Ferite chiuse, eppure ho ancora caldo, mi prude ancora tutto e sono ancora {g:chiuso|chiusa} in questo ferro. La Luce si occupa delle ferite, non della comodità.",
	},
	["cls.paladin.heal.w07.054"] = {
		"s'inginocchia un momento in silenzio, una mano sulla ferita, finché la luce dorata sotto il palmo non si spegne.",
		"china il capo e resta immobile, e il dolore si placa mentre un bagliore lieve si ritira sotto le dita.",
	},
	["cls.paladin.heal.w07.055"] = {
		"Che mi guardi pure mentre mi curo. Che capisca quanto ci vorrà.",
		"Ogni ferita che chiudo è una che dovrà riaprire. Posso andare avanti più a lungo del mio avversario.",
	},
	["cls.paladin.heal.w07.056"] = {
		"Non pretendo di capire la Luce. So che risponde quando ho una ferita, e per un soldato è fede sufficiente.",
		"I sacerdoti possono discutere su cosa sia la Luce. In mezzo a uno scontro, è ciò che chiude il taglio.",
	},
	["cls.paladin.heal.w07.057"] = {
		"Le ferite si chiudono, la collera no. Chi me le ha fatte sta per sentire la differenza.",
		"Il dolore se n'è andato; il rancore resta. Lo spenderò con giudizio.",
	},
	["cls.paladin.heal.w07.058"] = {
		"esamina con occhio critico l'avambraccio appena risanato, come se il lavoro andasse rimandato indietro.",
		"si dà due pacche sul fianco, con aria soddisfatta, come chi controlla di avere ancora la borsa.",
	},
	["cls.paladin.heal.w07.059"] = {
		"La mano mi trema sopra la ferita. La Luce che vi passa attraverso, mai.",
		"Sono {g:stanco|stanca}, e si vede dalle mani. Strano quanto sia ferma la Luce che le attraversa.",
	},
	["cls.paladin.heal.w07.060"] = {
		"La Luce Sacra è stata la prima cura che mi abbiano insegnato, ed è ancora quella a cui le mani arrivano senza pensarci.",
		"La più semplice delle preghiere che conosco. Luce Sacra, detta sulla mia ferita, regolare come un battito.",
	},
	["cls.paladin.heal.w07.061"] = {
		"Una lezione per dopo: prima la guardia, poi il colpo. La Luce non dovrebbe dover rimediare due volte allo stesso errore.",
		"Quella è colpa del mio gioco di gambe. Ora curo la ferita, domani sistemo i piedi.",
	},
	["cls.paladin.heal.w07.062"] = {
		"Tenete duro un momento! Mi curo e arrivo!",
		"Due respiri e ci sono. Tenete la linea!",
	},
	["cls.paladin.heal.w07.063"] = {
		"Un attimo fa mi colava il sangue nello stivale. Adesso resta solo lo sciacquio a ricordarmelo.",
		"Il sangue ha smesso di scorrere. Lo stivale, purtroppo, ne è ancora pieno.",
	},
	["cls.paladin.heal.w07.064"] = {
		"muove la mascella da una parte all'altra, saggiando un livido che non c'è più.",
		"inspira a fondo, trattiene il fiato e lo lascia andare piano, come per controllare che ogni costola sia al suo posto.",
	},
	["cls.paladin.heal.w07.065"] = {
		"La Luce perdona le mie ferite più in fretta di quanto io perdoni gli errori che me le hanno procurate.",
		"Mi risana senza una parola di rimprovero. Farei bene a imparare quel tipo di misericordia verso {g:me stesso|me stessa}.",
	},
	["cls.paladin.heal.w07.066"] = {
		"Un lampo veloce per sistemare quel che resta. Inutile rimettersi in cammino con graffi che posso cancellare.",
		"Solo la cura piccola, per finire il lavoro. I graffi non valgono una cura lunga.",
	},
	["cls.paladin.heal.w07.067"] = {
		"Mani ferme. Dillo giusto la prima volta; non ce ne sarà una seconda.",
		"Non correre con le parole. Una cura pasticciata è peggio di niente.",
		"Respira, poi chiedi. La paura fa uscire le parole storte.",
	},
	["cls.paladin.heal.w07.068"] = {
		"arretra barcollando di un passo, e quando il piede tocca terra il peggio della ferita si sta già chiudendo.",
		"vacilla sotto il colpo, pianta i piedi, e lascia che la cura faccia presa prima di rispondere a tono.",
	},
	["cls.paladin.heal.w07.069"] = {
		"Grazie. Non solo per la guarigione, ma perché ci sei ancora, anche quando non meritavo di chiedere.",
		"Grazie, Luce. Non lo dico mai abbastanza, e non me ne sono mai {g:pentito|pentita}.",
	},
	["cls.paladin.heal.w07.401"] = {
		"Non discutere, lascia che faccia effetto. Discuterai dopo.",
		"Guarda me. Alla ferita ci pensa la mia mano.",
		"Butta fuori l'aria piano. Ho quasi finito, e tu stai quasi bene.",
	},
	["cls.paladin.heal.w07.402"] = {
		"La Luce non ha preferiti. È venuta per te perché eri qui, e io l'ho chiesto.",
		"Prendila, e i ringraziamenti tienili per la Luce. Io l'ho solo indirizzata verso di te.",
		"Non è mai stata mia da dare. So soltanto a chi chiederla.",
	},
	["cls.paladin.heal.w07.403"] = {
		"Il respiro si fa regolare prima che il colore riaffiori sulle guance. Ho imparato ad ascoltare quello, per primo.",
		"Un viso risanato sembra sempre più giovane per un istante, come se il dolore l'avesse invecchiato.",
		"Guardo il pugno stretto che torna a schiudersi. È lì che capisco che il lavoro ha attecchito.",
	},
	["cls.paladin.heal.w07.404"] = {
		"si volta di lato per un solo respiro, tende il palmo verso chi soffre e manda la Luce a colmare la distanza.",
		"pronuncia una parola breve su chi soffre, e un oro caldo scorre nella ferita come l'acqua che trova una crepa.",
	},
	["cls.paladin.heal.w07.405"] = {
		"Sei di nuovo a posto. Cerca di restarci almeno finché non ho bevuto un sorso d'acqua.",
		"Fatto. Adesso, per cortesia, smetti di piazzarti dove mena quello grosso.",
		"Ho un'intera predica su come si schiva. Ricordami di fartela, dopo.",
	},
	["cls.paladin.heal.w07.406"] = {
		"In piedi e a combattere. Finché posso alzare una mano, qui non cadi.",
		"Vai pure, prenditi il prossimo colpo se proprio devi. Lo disfo io.",
		"Le tue ferite adesso sono affar mio. Le loro lame sono affar tuo.",
	},
	["cls.paladin.heal.w07.407"] = {
		"La Luce risponde per chiunque io le indichi. Non ho mai dovuto giustificarle la scelta, e questo un poco mi spaventa.",
		"Sono io a decidere a chi va la Luce prima degli altri. Nessun giuramento ha mai reso più facile quella scelta.",
	},
	["cls.paladin.heal.w07.408"] = {
		"Farà male per un giorno. Un dolore sordo è onesto: lascialo fare.",
		"La ferita è chiusa. Alla stanchezza non arrivo: quella se ne va solo col sonno.",
	},
	["cls.paladin.heal.w07.409"] = {
		"dà al punto risanato un'occhiata severa, come un muratore guarda un muro, e sembra {g:soddisfatto|soddisfatta}.",
		"si pulisce l'ultimo bagliore dalle dita sulla manica, come fosse farina, e passa oltre.",
		"flette le dita quando la luce le ha lasciate, come per controllare che siano ancora le sue.",
	},
	["cls.paladin.heal.w07.410"] = {
		"Una veloce. Non aggiusta tutto, ma ti tiene in piedi a menare colpi.",
		"Solo un lampo. La cura vera arriva quando smettono di picchiarti.",
		"Piccola e rapida, come un colpo corto. Avanti.",
	},
	["cls.paladin.heal.w07.411"] = {
		"Un lampo compra secondi, non salvezza. In uno scontro, di solito sono i secondi a essere in vendita.",
		"La luce rapida costa poco ed è sottile. Tre di fila costano più di una fatta come si deve, e a volte il tempo per farla come si deve non c'è.",
	},
	["cls.paladin.heal.w07.412"] = {
		"Resisti finché durano le parole. Questa se la prende comoda perché vuole finire il lavoro.",
		"Quella lenta, quella profonda. Non muoverti: vale l'attesa.",
	},
	["cls.paladin.heal.w07.413"] = {
		"{g:Svuotato|Svuotata} in un solo respiro, e chi ne aveva bisogno sta in piedi. È un patto che rifarei ogni volta.",
		"La mia forza adesso è in quel corpo, tutta quanta. Per un po' andrò piano. Ne vale la pena.",
	},
	["cls.paladin.heal.w07.414"] = {
		"Quello era tutto ciò che avevo. Fa' che non mi penta di dove l'ho speso.",
		"Non ne avrò un'altra per parecchio tempo. Dovrai restare in vita senza.",
	},
	["cls.paladin.heal.w07.415"] = {
		"preme entrambi i palmi sulla persona ferita e si china, e la Luce esce da {g:lui|lei} tutta in una volta, come un fiato trattenuto e poi lasciato andare.",
		"impallidisce mentre il bagliore abbandona le sue mani, come se avesse ceduto anche un po' del proprio colore.",
	},
	["cls.paladin.heal.w07.416"] = {
		"Ecco fatto. Non sarà un lavoro da maestro, ma per la strada basta.",
		"Tutto a posto, e appena un po' di malumore. Mi accontento.",
	},
	["cls.paladin.heal.w07.417"] = {
		"Per la Luce, che questo male finisca qui e non vada oltre.",
		"Luce, tu conosci questa persona meglio di me. Ripara ciò che io non vedo.",
		"Luce, questa persona oggi ha portato abbastanza. Prenditi un po' del peso.",
	},
	["cls.paladin.heal.w07.418"] = {
		"Mana per un'altra di queste, forse due. Poi mi tocca curare con una benda e un pessimo carattere.",
		"Ogni cura è un conto: quanto serve all'altro, quanto ne ho io, quanto me ne servirà per la prossima. I conti la Luce li lascia fare a me.",
	},
	["cls.paladin.heal.w07.419"] = {
		"Respira con me. Dentro... e fuori. Ecco, il peggio è passato.",
		"Segui il mio respiro, lento e regolare. Così il dolore se ne va prima.",
	},
	["cls.paladin.heal.w07.420"] = {
		"Nessuno si dissangua a portata della mia mano. Così dice il giuramento, e io lo mantengo.",
		"Ho giurato di mettermi tra il male e chiunque ne avesse bisogno. Oggi tocca a te.",
		"Il mio giuramento ha una clausola breve, su questo: non cadi dove posso arrivare.",
	},
	["cls.paladin.heal.w07.421"] = {
		"lascia la mano guantata sulla spalla ferita un istante più del necessario.",
		"si inginocchia all'altezza della ferita e pronuncia le parole piano, da vicino, senza alcuna fretta.",
	},
	["cls.paladin.heal.w07.422"] = {
		"Non ho giurato alla Luce per passare il tempo a ricucirti. Eppure eccoci qui.",
		"Avanti, allora. Fatti colpire di nuovo. Tanto non avevo altri programmi.",
	},
	["cls.paladin.heal.w07.423"] = {
		"Non toccarla ancora. La pelle nuova è sottile: dalle un'ora.",
		"Lascia stare le bende. La Luce ha fatto un lavoro più pulito di qualsiasi stoffa.",
	},
	["cls.paladin.heal.w07.424"] = {
		"Quando mando la Luce in qualcun altro, per un attimo ne sento la forma: stanchezza, paura, ostinazione. Poi svanisce.",
		"Strana intimità, questa. Non so come si chiami, e la Luce sa già esattamente dove fa male.",
	},
	["cls.paladin.heal.w07.425"] = {
		"Sistemata la ferita. Adesso vai e faglielo rimpiangere.",
		"Fatto. Va' a dare a chi te l'ha fatto qualcosa su cui riflettere.",
	},
	["cls.paladin.heal.w07.426"] = {
		"Posso chiudere ogni ferita che raggiungo in tempo. Quelle che non raggiungerò mi resteranno dentro più a lungo di tutte queste.",
		"Quando funziona, cerco di non pensare al giorno in cui non arriverà in tempo. Quel giorno arriva per chiunque curi.",
	},
	["cls.paladin.heal.w07.427"] = {
		"Riprendi fiato. La Luce non tiene i conti, e nemmeno io.",
		"Non mi devi niente. La Luce dà senza chiedere, e io cerco di fare lo stesso.",
		"Nessun debito. Passalo a chi ne avrà bisogno dopo di te.",
	},
	["cls.paladin.heal.w07.428"] = {
		"Siediti. No, siediti davvero. Il coraggio può aspettare che smetta di sanguinare.",
		"Smettila di contorcerti. La Luce lavora più in fretta su un corpo che sta immobile.",
	},
	["cls.paladin.heal.w07.429"] = {
		"mormora le parole della guarigione, e per un istante i due volti si illuminano dal basso, come per una lanterna tenuta in mezzo.",
		"unisce le mani per un istante, poi le apre verso chi soffre, e la Luce va dove le mani indicano.",
	},
	["cls.paladin.heal.w07.430"] = {
		"Pensa a qualcosa di piacevole mentre lavoro. La birra va per la maggiore.",
		"Questo non fa male. Faceva male prima: questa è la parte bella.",
	},
	["cls.paladin.heal.w07.431"] = {
		"Le mie mani conoscono questo lavoro meglio della mia testa. Sono già a metà delle parole prima che io abbia deciso.",
		"Sigillo sull'arma, Luce nell'altra mano. Un paladino fa due mestieri insieme, e nessuno dei due aspetta.",
	},
	["cls.paladin.heal.w07.432"] = {
		"Non oggi. La Luce ha posato gli occhi su di te e ha deciso: non oggi.",
		"Qualunque cosa ti stesse venendo a cercare, dovrà mettersi in fila dietro di me.",
	},
	["cls.paladin.heal.w07.433"] = {
		"si porta mezzo passo davanti alla persona ferita e cura senza abbassare la guardia.",
		"tiene un occhio sul nemico e uno sulla ferita, e manda la Luce senza voltare la testa.",
	},
	["cls.paladin.heal.w07.434"] = {
		"Non sei un peso. È per chi è nei guai che ho imparato a farlo.",
		"Non scusarti se sanguini. È la cosa meno interessante che farai oggi.",
		"Non serve che tu dica niente. Continua a respirare: come ringraziamento mi basta.",
	},
	["cls.paladin.heal.w07.435"] = {
		"Ringraziano sempre la Luce. Mai chi è {g:arrivato|arrivata} di corsa, armatura e tutto, per portargliela.",
		"Una parola, un bagliore, e qualcuno smette di morire. Eppure non riesco a darmi troppa importanza.",
	},
	["cls.paladin.heal.w07.436"] = {
		"Abbastanza per camminare. Al resto penseremo al prossimo bivacco.",
		"Questo ti porta fino alla prossima pietra miliare, e probabilmente ben oltre.",
	},
	["cls.paladin.heal.w07.437"] = {
		"Guarisci. È la cosa più semplice che la Luce sappia dire.",
		"Guarisci, e alzati. È tutto ciò che la Luce chiede a chi soffre.",
		"Guarisci. La parola è breve perché alla Luce non ne serve una lunga.",
	},
	["cls.paladin.heal.w07.438"] = {
		"Prima chi tiene la linea, poi chi grida più forte. Quell'ordine non è mai giusto, ed è comunque quello corretto.",
		"Scegliere chi prima è un calcolo freddo per un dono caldo. Lo detesto, e lo faccio lo stesso.",
	},
	["cls.paladin.heal.w07.439"] = {
		"dà un colpetto leggero sul braccio della persona appena curata mentre il bagliore svanisce, come si chiude il coperchio di una scatola ben fatta.",
		"sorride, breve e storto, mentre il viso dell'altra persona ritrova colore.",
	},
	["cls.paladin.heal.w07.440"] = {
		"Luce veloce, rimedio veloce. Se vuoi quella elaborata, smetti di farti colpire così in fretta.",
		"Questa è quella economica. Quella buona te la guadagni con una pausa.",
	},
	["cls.paladin.heal.w07.441"] = {
		"La Luce Sacra si prende il suo tempo, e per tutto quel tempo resto lì con la guardia abbassata. È il prezzo del lavoro fatto bene.",
		"Le parole lunghe della Luce Sacra. Le dico tutte, una per una, sperando che niente mi interrompa.",
	},
	["cls.paladin.jest.w07.001"] = {
		"Quanti paladini servono per accendere una lampada? Uno solo, ma prima ci sarà una breve predica sulla lampada.",
		"Perché i paladini non giocano a carte? Ogni volta che hanno una buona mano, quella si mette a brillare.",
	},
	["cls.paladin.levelup.w07.001"] = {
		"I maestri avranno qualcosa di nuovo da insegnarmi. Più da imparare, più da portare e più di cui rispondere.",
		"Un po' più di forza. La forza è la parte facile da guadagnare; meritarla è la parte lenta.",
		"A ogni gradino il giuramento si fa un po' più pesante e un po' più chiaro. Non so quale delle due cose mi sorprenda di più.",
	},
	["cls.paladin.levelup.w07.002"] = {
		"prende un respiro profondo e lo lascia andare piano, e per un istante una tenue luce dorata sembra correre lungo le giunture dell'armatura.",
		"si raddrizza in tutta la sua statura, flettendo una mano che d'un tratto sembra più sicura della presa.",
		"china il capo per un attimo, più in segno di riconoscimento che di preghiera, poi lo rialza con una fermezza nuova.",
	},
	["cls.paladin.lowhp.w07.001"] = {
		"Non ancora. Il giuramento non prevede una clausola per questo.",
		"A terra? Non finché esiste un giuramento col mio nome sopra.",
		"Il giuramento diceva fino alla fine. Questa non lo è.",
	},
	["cls.paladin.lowhp.w07.002"] = {
		"Troppo in basso. Prima la protezione, poi la cura, poi di nuovo dentro. In fretta.",
		"Ragiona. Prima la difesa, poi la cura, poi il colpo. Il panico non è nella lista.",
	},
	["cls.paladin.lowhp.w07.003"] = {
		"vacilla, il sangue alle giunture dell'armatura, e il chiarore che {g:lo|la} avvolge trema come una candela nella corrente, poi si fa saldo.",
		"allarga i piedi mentre i colpi arrivano, e oscilla come un albero maestro nel vento forte, senza cadere.",
	},
	["cls.paladin.lowhp.w07.004"] = {
		"Ahi. D'accordo. Io e la Luce ne riparleremo.",
		"Questa ha fatto male. Presenterò un reclamo alla Luce.",
		"D'accordo. Quello è andato a segno.",
	},
	["cls.paladin.lowhp.w07.005"] = {
		"C'è lo scudo, quello che niente attraversa. Usarlo adesso non è viltà, è buon senso.",
		"Il momento intoccabile è lì, a disposizione. Nessuna vergogna. È l'orgoglio che fa seppellire i paladini.",
	},
	["cls.paladin.lowhp.w07.006"] = {
		"Luce, non ho finito. E nemmeno tu.",
		"Tienimi, Luce. Io tengo te.",
		"Luce, un po' di forza, se puoi. Io non ne ho più molta da dare.",
	},
	["cls.paladin.lowhp.w07.007"] = {
		"Il cuore mi batte nelle orecchie e in bocca sento il ferro. Va bene. Il corpo si lamenta, il giuramento no.",
		"Sangue in bocca, un fischio nelle orecchie. Ormai a tenermi su è più l'armatura che io.",
	},
	["cls.paladin.lowhp.w07.008"] = {
		"Sono {g:ferito|ferita}, non {g:finito|finita}. Occhi sullo scontro, non su di me.",
		"Non fermatevi per me! Una cura mi è rimasta, ed è mia.",
		"Continuate! A curarmi ci penso io; voi badate al nemico.",
	},
	["cls.paladin.lowhp.w07.009"] = {
		"preme una mano tremante sulla propria ferita e pronuncia il nome della Luce a denti stretti.",
		"si stringe l'armatura all'altezza del cuore, e un calore sottile risponde, debole ma presente.",
	},
	["cls.paladin.lowhp.w07.010"] = {
		"L'armatura sta facendo del suo meglio. Qualcuno le dica di impegnarsi di più.",
		"Se quest'armatura avesse dei sentimenti, in questo momento si vergognerebbe moltissimo.",
		"Promemoria: l'armatura, a quanto pare, non è invincibile.",
	},
	["cls.paladin.lowhp.w07.011"] = {
		"Silenzio, là dentro. Troppo. Luce? Luce. Eccoti.",
		"Per un battito non la trovo, la Luce. Poi c'è, come una mano che trova il corrimano al buio.",
	},
	["cls.paladin.lowhp.w07.012"] = {
		"Hai fatto sanguinare un paladino. Adesso vedrai quanto costa.",
		"{g:Ferito|Ferita}, eh? Bene. Adesso ho un motivo per smetterla con le buone maniere.",
		"Adesso sono {g:arrabbiato|arrabbiata}, e la Luce mi lascia fare.",
	},
	["cls.paladin.lowhp.w07.013"] = {
		"Se cado qui, che l'ultima cosa che ho fatto sia stata utile. Quasi lo è.",
		"Non ho paura di ciò che c'è oltre la porta della Luce. Solo, non sono {g:pronto|pronta} ad attraversarla.",
	},
	["cls.paladin.lowhp.w07.014"] = {
		"Le ginocchia servono per pregare, non per te.",
		"Inginocchiarmi non mi è nuovo: lo faccio ogni giorno. Ma mai per quelli come te.",
	},
	["cls.paladin.lowhp.w07.015"] = {
		"sputa rosso a terra e solleva di nuovo l'arma, più lentamente, ma ancora dritta.",
		"sbatte forte le palpebre contro il buio che s'insinua ai margini della vista e ritrova il nemico.",
	},
	["cls.paladin.lowhp.w07.016"] = {
		"Non mi aggiungerai alle tue file. Per le mie ossa ho altri progetti.",
		"Non oggi. Le mie ossa sono già promesse, e non a te.",
	},
	["cls.paladin.lowhp.w07.017"] = {
		"Se cado io, chi li tiene in piedi? Allora non cado. Semplice.",
		"Contano sulle mie cure. Non posso spenderle tutte per me. Qualcuna sì, però. Qualcuna.",
	},
	["cls.paladin.lowhp.w07.018"] = {
		"Corazza ammaccata e cuore testardo. Impegnati di più.",
		"Questa corazza ha visto giorni peggiori, e anch'io. Avanti, allora.",
	},
	["cls.paladin.lowhp.w07.019"] = {
		"Il mana scarseggia, il sangue ancora di più. Spendi l'uno per salvare l'altro.",
		"Prima la cura, l'orgoglio dopo. Un paladino morto non protegge nessuno.",
	},
	["cls.paladin.muse.w07.001"] = {
		"Le miglia in armatura insegnano una pazienza tutta particolare. Alla strada non importa cosa hai giurato.",
		"Più o meno al decimo miglio, ogni giuramento diventa una questione di piedi.",
		"La strada è la parte lunga del giuramento. Nessuno ti avverte di quanto sia lunga.",
	},
	["cls.paladin.muse.w07.002"] = {
		"Certi giorni cerco la Luce come si cerca il corrimano su una scala buia. C'è sempre stata. Allungo comunque la mano con cautela.",
		"Non ho mai trovato la Luce assente, neanche una volta. Eppure, ogni volta, c'è quel piccolo respiro prima di chiedere.",
		"Per me la fede è soprattutto l'abitudine di allungare la mano lo stesso.",
	},
	["cls.paladin.muse.w07.003"] = {
		"Quando un contadino mi chiama eroe, qualcosa dentro di me si raddrizza e si pavoneggia. Ho imparato a dirgli di tornare a cuccia.",
		"La lode è l'unico colpo che l'armatura non ferma. La incasso in piedi, e poi vado a smaltirla in preghiera.",
		"L'orgoglio non carica mai. Aspetta che qualcuno mi ringrazi, e poi s'infila dalla visiera.",
	},
	["cls.paladin.muse.w07.004"] = {
		"Perché un martello? Non vuole la cote, e chiude le discussioni in una sillaba.",
		"Una spada pretende la cote dopo ogni scontro. A un martello basta un braccio testardo.",
		"Le spade sono per i duellanti. Il martello è per porte, muri e qualsiasi cosa non voglia sentire ragioni.",
	},
	["cls.paladin.muse.w07.005"] = {
		"si inginocchia lì dove si trova, il capo chino per il tempo di tre respiri, poi si rialza senza una parola.",
		"si ferma, sfiora con due dita il centro del pettorale e riparte, come se avesse saldato un piccolo conto.",
	},
	["cls.paladin.muse.w07.006"] = {
		"La Luce non spinge mai. Aspetta come una forgia coperta di cenere, pronta ogni volta che ci torno, senza mai trascinarmici.",
		"Nella Luce non c'è niente che mi forzi la mano. Resta solo accesa, e il cammino lo lascia a me.",
	},
	["cls.paladin.muse.w07.007"] = {
		"Ovunque io cammini, una parte del giuramento resta voltata verso le Plaguelands, come chi dorme col viso rivolto alla porta.",
		"Qualunque commissione io stia sbrigando, il Flagello aspetta in fondo alla strada di ogni paladino. Non lo dimentico; semplicemente non ho fretta di arrivarci.",
		"Anche nella commissione più tranquilla, un angolo della mia mente resta di guardia verso Lordaeron.",
	},
	["cls.paladin.muse.w07.008"] = {
		"Cambiare sigillo nel mezzo di uno scontro è come cambiare lingua a metà frase. Mi ci è voluto parecchio per smettere di balbettare.",
		"Due sigilli, due caratteri. Capire quando passare dall'uno all'altro è stata la prima vera lezione dopo le basi.",
	},
	["cls.paladin.muse.w07.009"] = {
		"C'è un'aura che punge chiunque colpisca chi mi sta vicino. Non devo nemmeno guardare. Sembra quasi scorretto, e ho deciso che non mi dispiace.",
		"Chi mette la lama addosso a qualcuno della mia cerchia ne paga un poco, senza mai capire bene perché. È un'aura che si addice a un certo carattere.",
	},
	["cls.paladin.muse.w07.010"] = {
		"Certi giorni la cosa migliore che porto in uno scontro è un'aura di calma per chi lancia incantesimi alle mie spalle.",
		"L'aura che spiego più malvolentieri è quella che tiene saldo chi incanta quando qualcuno lo colpisce a metà parola. Nessuno la vede all'opera. È proprio questo il punto.",
	},
	["cls.paladin.muse.w07.011"] = {
		"Posso alzare uno scudo che niente riesce a passare. Lo uso di rado: un paladino che non può essere toccato dimentica quanto costa il tocco agli altri.",
		"Per qualche istante, niente al mondo può ferirmi. La tentazione lì dentro non è la viltà. È l'orgoglio.",
		"Intoccabile, per un istante. Sono sempre {g:sollevato|sollevata} quando l'istante finisce: non è un buon posto in cui un paladino possa abitare.",
	},
	["cls.paladin.muse.w07.012"] = {
		"C'è una preghiera che dà la mia vita perché un altro si salvi, per intero. L'ho imparata. Continuo a sperare che resti una cosa che so, e non una cosa che ho fatto.",
		"Conosco una preghiera che mi consuma del tutto perché qualcun altro ne esca vivo. Saperla è facile. Essere {g:pronto|pronta} è un'altra faccenda.",
	},
	["cls.paladin.muse.w07.013"] = {
		"Non prego su ogni pasto. Certi stufati da locanda, però, meritano una benedizione: per chi li mangia.",
		"Mi hanno insegnato che la Luce non è per le piccole cose. Chi me l'ha insegnato non aveva mai mangiato il pane di chi viaggia.",
	},
	["cls.paladin.muse.w07.014"] = {
		"Il giuramento è scritto in parole semplici. Il mondo in cui lo porto, no. Ogni giorno traduco, e non sono mai {g:sicuro|sicura} di averlo fatto bene.",
		"Proteggi i deboli, dice. Non dice chi sia debole oggi, né contro cosa. Quella parte devo capirla da {g:solo|sola}.",
		"I voti stanno in una pagina. Le domande che sollevano riempirebbero una biblioteca.",
	},
	["cls.paladin.muse.w07.015"] = {
		"L'Alleanza è una promessa fra popoli che non sempre si stanno simpatici. Il giuramento di un paladino è una promessa più piccola, della stessa forma.",
		"Umani e nani, gnomi ed elfi, sotto un'unica bandiera. Regge perché la gente continua a scegliere di farla reggere. Un po' come un giuramento.",
		"L'Alleanza non si giura una volta per sempre. Si giura di nuovo ogni giorno, in piccoli modi, da gente che potrebbe andarsene.",
	},
	["cls.paladin.muse.w07.016"] = {
		"Dove c'è un cancello, qualcuno deve starci in mezzo. Non mi è mai dispiaciuto essere quel qualcuno.",
		"Dammi un varco e un motivo. Lo tengo tutto il giorno, senza muovermi.",
	},
	["cls.paladin.muse.w07.017"] = {
		"passa uno straccio sulla testa dell'arma finché il metallo non restituisce un bagliore opaco e onesto.",
		"soppesa l'arma prima in una mano poi nell'altra, come se valutasse una domanda più che un attrezzo.",
	},
	["cls.paladin.muse.w07.018"] = {
		"Ogni maestro che ho avuto pronunciava il nome di Uther più piano di qualsiasi altro. Credo sia l'unico nome che non dicono mai di fretta.",
		"Chiedi a un vecchio paladino di Uther e guarda come si abbassa la voce. Non è proprio dolore. È più come passare accanto a un posto dove è crollato qualcosa.",
		"Uther è il nome che ogni maestro pronuncia per ultimo, e più adagio.",
	},
	["cls.paladin.muse.w07.019"] = {
		"Un principe di Lordaeron un tempo portava la Luce e poi l'ha gettata via. I maestri lo raccontano come un monito, e non dicono mai quale parte li spaventi di più.",
		"Ogni novizio sente parlare di Arthas, che era uno di noi, e di ciò che è diventato. La lezione non è che fosse malvagio. È che era certo di sé.",
		"Arthas è la storia che raccontano ai novizi troppo sicuri di sé. Io l'ho sentita più di una volta.",
	},
	["cls.paladin.muse.w07.020"] = {
		"L'Argent Dawn e la Scarlet Crusade alzano entrambe la mano contro il Flagello. La differenza, mi ha detto un vecchio paladino, è cosa fanno quando quella mano si abbatte sui vivi.",
		"Due eredi dell'antico ordine, dicono: uno custodisce il giuramento, l'altro solo la rabbia. La rabbia è più facile da custodire. È questo che mi preoccupa.",
	},
	["cls.paladin.muse.w07.021"] = {
		"Verso la fine di una giornata lunga l'armatura smette di sembrare una protezione e comincia a sembrare un bagaglio. La tengo addosso lo stesso. Sono abitudini così che tengono in vita la gente.",
		"In ogni lunga marcia c'è un'ora in cui l'armatura pesa esattamente quanto pesa. È in quell'ora che il giuramento si guadagna il pane.",
		"Le giornate lunghe fanno di ogni paladino un cavallo da tiro. L'armatura resta addosso comunque: è il mestiere.",
	},
	["cls.paladin.muse.w07.022"] = {
		"Andare avanti, aiutare dove serve, chiedere scusa dove si è sbagliato. È quasi tutto l'addestramento, a dirla tutta.",
		"Prima aiuti, poi spieghi, e se serve chiedi scusa. I maestri la mettevano giù con parole più lunghe.",
	},
	["cls.paladin.muse.w07.023"] = {
		"I morti che camminano si ritraggono dalla Luce come un livido sotto il pollice. Non è un modo nobile di dirlo, ma non ne ho mai trovato uno più vero.",
		"Qualunque cosa muova il Flagello, la Luce ci preme sopra come un dito su una piaga. Li ho visti ritrarsi. Non è bello, e non mi dispiace.",
		"La Luce non odia il Flagello. Semplicemente non può stare nello stesso posto, e a cedere dev'essere il Flagello.",
	},
	["cls.paladin.muse.w07.024"] = {
		"Da quando ho imparato ad avvertire i morti che camminano, in certi posti sento un lieve prurito in fondo alla mente. Ho smesso di pretendere che i luoghi siano innocenti.",
		"C'è un senso che prima non avevo: un formicolio freddo quando qualcosa di morto si muove lì vicino. Certi giorni lo restituirei volentieri.",
	},
	["cls.paladin.muse.w07.025"] = {
		"Esorcismo. Suona più solenne di quanto sia. Il più delle volte è come aprire una finestra in una stanza chiusa da troppo tempo.",
		"I maestri facevano sembrare l'Esorcismo un tuono. Nelle mie mani è più una porta spalancata a calci su qualcosa che avrebbe dovuto andarsene da un pezzo.",
	},
	["cls.paladin.muse.w07.026"] = {
		"Martello della Giustizia. Il nome non l'ho scelto io, ma ammetto che dice quello che fa.",
		"Ho un martello di luce da scagliare che inchioda un nemico sul posto. Giustizia, la chiamano i maestri. Una pausa, direi io, abbastanza lunga perché la giustizia arrivi.",
	},
	["cls.paladin.muse.w07.027"] = {
		"Cerco di pronunciare un giudizio come lo pronuncerebbe un giudice onesto: una volta, chiaramente, e senza goderne.",
		"Ogni Giudizio che scaglio, cerco di scagliarlo senza piacere. La rabbia fa sentenze storte.",
	},
	["cls.paladin.muse.w07.028"] = {
		"La Luce agisce attraverso gente che perde i guanti e discute con gli osti. Gente come me, insomma. Lo trovo molto consolante.",
		"Qualunque cosa la Luce veda in me, non è la perfezione. È umiliante oppure è un sollievo. Quasi sempre tutte e due.",
	},
	["cls.paladin.muse.w07.029"] = {
		"Lo scudo è la cosa più generosa che un soldato si porti dietro. Metà è sempre per qualcun altro.",
		"Non ho mai pensato allo scudo come a una cosa solo mia. Metà appartiene a chi mi sta dietro.",
		"Alza uno scudo e hai fatto un tetto per due. È un conto che mi è sempre piaciuto.",
	},
	["cls.paladin.muse.w07.030"] = {
		"si guarda alle spalle di tanto in tanto, vecchia abitudine di chi è avvezzo ad avere qualcuno da proteggere.",
		"tiene mezzo passo di vantaggio su nessuno in particolare, per abitudine, nel posto di chi porta lo scudo.",
	},
	["cls.paladin.muse.w07.031"] = {
		"Non credo che la Luce mi ami. Credo che si fidi di me, un poco, con riserva. È più difficile esserne all'altezza.",
		"L'amore sarebbe facile. Quello che sento dalla Luce somiglia più alla fiducia, e la fiducia si può perdere.",
		"La fiducia della Luce è come quella di un vecchio cavallo: lenta a concedersi, e preziosissima quando c'è.",
	},
	["cls.paladin.muse.w07.032"] = {
		"La preghiera più difficile è quella di fine giornata. Non per i dubbi. Per la stanchezza: comincio, e mi sveglio con le parole a metà.",
		"L'ultima preghiera della giornata di solito si spegne a metà. Mi piace pensare che la frase la finisca la Luce.",
	},
	["cls.paladin.muse.w07.033"] = {
		"La stessa mano risana e spezza. Una volta mi sembrava strano. Ora credo sia l'unico accordo onesto.",
		"Queste mani chiudono ferite e aprono crani, a volte nello stesso respiro. Un paladino che non sa tenere insieme le due cose dovrebbe cambiare mestiere.",
		"Risanare e spezzare escono dalla stessa mano, e non è la mano a scegliere. Scelgo io.",
	},
	["cls.paladin.muse.w07.034"] = {
		"Potrei dimenticare il mio nome in preda alla febbre e recitare lo stesso il giuramento. I maestri ci hanno pensato bene.",
		"Le parole del giuramento stanno più in fondo della memoria. Mi è capitato di sorprendermi a mormorarle nel dormiveglia.",
	},
	["cls.paladin.muse.w07.035"] = {
		"E se mi sbaglio su qualcuno, e la Luce mi lascia sbagliare? È il pensiero che mi tiene {g:sveglio|sveglia}.",
		"La Luce non fermerà la mia mano se colpisco la persona sbagliata. Si fida che io sappia. Certi giorni quella fiducia è un peso sul petto.",
		"La Luce mi presterebbe la forza per colpire la persona sbagliata con la stessa prontezza di quella giusta. Distinguerle è la parte di lavoro che tocca a me.",
	},
	["cls.paladin.muse.w07.036"] = {
		"Pane, olio per le cinghie, mozziconi di candela, pazienza. In ordine di quanto in fretta li finisco.",
		"Cose che mi mancano sempre: olio per le cinghie, pane e pazienza. La Luce non è mai il problema.",
		"Il mio zaino, a peso: olio per l'armatura, pane, mozziconi di candela e una buona dose di speranza.",
	},
	["cls.paladin.muse.w07.037"] = {
		"La grande cattedrale di Stormwind è stata costruita per preghiere molto più grandi delle mie. Confido che anche le mie trovino posto, lassù tra le volte.",
		"La cattedrale di Stormwind ascolta un'infinità di preghiere. Mi piace pensare che quelle dette per strada arrivino lo stesso, solo un po' più infangate.",
	},
	["cls.paladin.muse.w07.038"] = {
		"I paladini di Ironforge, ho notato, parlano della Luce come i minatori di un filone: una cosa da seguire con pazienza e da non sprecare mai.",
		"Chi si addestra nella Hall of Mysteries di Ironforge parla della Luce come i minatori parlano di una buona vena: va lavorata, seguita con pazienza, mai sperperata.",
	},
	["cls.paladin.muse.w07.039"] = {
		"Un nano con un martello non fa notizia. Un nano con un martello e la Luce alle spalle è un altro discorso.",
		"Il martello la mia gente ce l'ha nel sangue. La Luce mi ha solo detto dove puntare il mio.",
	},
	["cls.paladin.muse.w07.040"] = {
		"La chiamano Light's Hope, la cappella dell'Argent Dawn nelle Plaguelands. Un nome così è molto coraggioso o molto testardo. Probabilmente tutte e due le cose.",
		"Nelle Plaguelands, mi dicono, c'è una cappella che il Flagello non è mai riuscito a prendere. La tengo a mente come i marinai tengono a mente un fuoco sulla costa.",
	},
	["cls.paladin.muse.w07.041"] = {
		"La Luce appartiene a sacerdoti e paladini allo stesso modo, ma la usiamo in modo diverso. Un sacerdote s'inginocchia accanto alla ferita; io mi metto davanti a ciò che l'ha causata.",
		"I sacerdoti portano la Luce al capezzale. Io la porto sulla soglia, fra il capezzale e quello che sta arrivando.",
	},
	["cls.paladin.muse.w07.042"] = {
		"mormora qualche parola sottovoce, e il tenue riverbero dell'aura che {g:lo|la} circonda cambia sfumatura.",
		"lascia cadere un'aura e ne prende un'altra: il cambio si vede solo come una breve increspatura nell'aria attorno a {g:lui|lei}.",
	},
	["cls.paladin.muse.w07.043"] = {
		"Metà del mestiere di paladino è aspettare: accanto a un letto, a un cancello, fuori da una porta mentre qualcuno decide. I maestri non ci hanno mai insegnato ad aspettare. Avrebbero dovuto.",
		"Mi hanno insegnato a colpire, a curare, a benedire. Nessuno mi ha insegnato ad aspettare, ed è questo che il giuramento mi chiede più spesso.",
	},
	["cls.paladin.muse.w07.044"] = {
		"La Luce è di buon umore. Si capisce: le ginocchia hanno smesso di lamentarsi.",
		"Sembra una buona giornata per la Luce. O forse ho solo dormito su qualcosa di più morbido di un sasso.",
		"Le spalle non mi fanno male e nessuno ha bisogno di cure. La Luce dev'essere in vena di strafare.",
	},
	["cls.paladin.muse.w07.045"] = {
		"Ognuno dei morti risorti un tempo era qualcuno. Cerco di ricordarlo fino al momento in cui non posso più permettermelo.",
		"Il Flagello è fatto di contadini, di soldati, dei vicini di casa di qualcuno. La cosa più gentile che posso dar loro è una fine. Vorrei che sembrasse più gentile.",
		"Ai morti cerco di dare una fine e niente di più crudele. Un tempo erano di qualcuno: vale la pena di avere riguardo.",
	},
	["cls.paladin.muse.w07.046"] = {
		"I demoni sono più semplici dei morti, sotto un certo aspetto. Dentro di loro non c'è mai stato nessuno da piangere.",
		"Con i morti esito, pensando a chi erano. Con i demoni no. In loro non c'è mai stato nessuno.",
	},
	["cls.paladin.muse.w07.047"] = {
		"Il giuramento mi chiede di proteggere, non di odiare. Lo tengo a mente ogni volta che in una taverna qualcuno attacca a parlare dell'Orda.",
		"Nei voti non si parla dell'Orda. Proteggi gli innocenti, dicono. Gli innocenti hanno più forme di quanto la gente creda.",
	},
	["cls.paladin.muse.w07.048"] = {
		"Che vengano pure. Ho un martello, una preghiera e nessun posto migliore dove stare.",
		"Una buona arma, una preghiera salda e nessun impegno urgente. Che i guai mi trovino.",
		"Martello pronto, preghiere dette, agenda libera. I guai sono liberi di provarci.",
	},
	["cls.paladin.muse.w07.049"] = {
		"Ogni villaggio che accende ancora le sue lampade è un piccolo argomento a favore della Luce. Li colleziono.",
		"Una finestra illuminata, una staccionata riparata, un bambino che gioca in strada. Li conto come altri contano le monete.",
		"Il fumo da un camino, i panni stesi ad asciugare. Piccole prove che il buio non ha vinto, e le conservo tutte.",
	},
	["cls.paladin.muse.w07.050"] = {
		"fa ruotare una spalla indolenzita sotto il peso dell'armatura, con la smorfia paziente di chi è abituato a portare più della propria parte.",
		"sfila un guanto d'arme, piega le dita intorpidite una per una e lo rimette con un sospiro rassegnato.",
	},
	["cls.paladin.muse.w07.051"] = {
		"Le tenebre più difficili da affrontare sono quelle che parlano con la mia voce e mi dicono che sarebbe più facile smettere di preoccuparmi.",
		"Non tutti i nemici portano marciume o corna. Quello che tengo d'occhio di più parla con la mia voce e mi dice che ho fatto abbastanza.",
		"Il nemico che temo di più non attacca mai. Si limita a suggerirmi, con gentilezza, di mettere da parte il giuramento per un po'.",
	},
	["cls.paladin.muse.w07.052"] = {
		"Misericordia e mollezza non sono la stessa cosa. A volte l'atto misericordioso è quello duro, fatto in fretta.",
		"Ho imparato presto che la misericordia può portare il guanto d'arme. Una gentilezza che non agisce non è gentilezza: è solo stare a guardare.",
		"Mani morbide non vuol dire mani misericordiose. A volte la misericordia dev'essere rapida e pesante.",
	},
	["cls.paladin.muse.w07.053"] = {
		"Ogni nuova preghiera che i maestri mi insegnano arriva con lo stesso avvertimento: è un prestito, non un dono. Ho cominciato a sentirlo come una gentilezza.",
		"Niente di quello che la Luce mi dà è mio fino in fondo. È tutto in prestito, e gli interessi si pagano in fatica.",
	},
	["cls.paladin.muse.w07.054"] = {
		"Mi hanno chiesto se la Luce dice mai di no. Lo dice. Di solito quando le chiedo una strada più facile.",
		"Se la Luce mi rifiuta mai qualcosa? Solo quando le chiedo una scorciatoia.",
		"La Luce mi concede quasi tutto ciò che chiedo. Mai le scorciatoie. Ho smesso di chiederle.",
	},
	["cls.paladin.muse.w07.055"] = {
		"Il giuramento pesa uguale, che qualcuno guardi o no. Sono le ore senza testimoni a metterlo alla prova.",
		"Quando nessuno guarda, il giuramento resta l'unico testimone. Un pubblico molto esigente.",
	},
	["cls.paladin.muse.w07.056"] = {
		"controlla una per una le fibbie dell'armatura, dal collo in giù, con la cura senza fretta di un'abitudine di lunga data.",
		"alza un braccio e poi l'altro per ascoltare l'armatura, come un fabbro ascolta una campana, e sembra {g:soddisfatto|soddisfatta} di ciò che sente.",
	},
	["cls.paladin.muse.w07.057"] = {
		"Il trono di Stormwind è vuoto, e un reggente tiene calda la sedia. Il giuramento non dipende da chi porta la corona. Me lo ripeto più spesso di quanto vorrei.",
		"Un re scomparso, un reggente, voci in ogni locanda. Un giuramento fatto alla Luce, almeno, non dipende dalla politica.",
		"I re scompaiono, i reggenti firmano carte, le voci volano. La Luce tiene per sé i suoi pensieri, e il giuramento va avanti comunque.",
	},
	["cls.paladin.muse.w07.058"] = {
		"La gente guarda un paladino e ne prende in prestito un po' di fermezza. Ho imparato a tenere le preoccupazioni dietro la visiera, dove non possono traboccare.",
		"Qualunque cosa provi, finché la gente guarda il mio viso resta calmo. Ne prendono in prestito il coraggio. I miei conti li regolo dopo, da {g:solo|sola}.",
		"Quando la gente ha paura, guarda il paladino. Così il paladino ha l'aria calma, qualunque cosa succeda sotto.",
	},
	["cls.paladin.muse.w07.059"] = {
		"Se proprio devi pregare, prega in piedi. La Luce non si commuove per le ginocchia ammaccate.",
		"Inginocchiati, se vuoi, ma rialzati presto. Alla Luce servi più in piedi.",
		"La Luce ti sente benissimo anche in piedi. Forse meglio: così il lavoro è più a portata di mano.",
	},
	["cls.paladin.muse.w07.060"] = {
		"C'è una furia della Luce che a una folla di nemici dice soltanto «guardate me». Sottile, non lo è.",
		"C'è una preghiera il cui unico scopo è far arrabbiare ogni nemico con me invece che con i miei compagni. I maestri la chiamavano nobile. I miei lividi la chiamano in un altro modo.",
	},
	["cls.paladin.muse.w07.061"] = {
		"So tirare fuori il veleno da una ferita e la malattia dal sangue. È la cosa meno gloriosa che conosca, e rinuncerei a metà del resto prima che a questa.",
		"Purificare una febbre non fa nascere canzoni. È comunque la preghiera che terrei, se dovessi sceglierne una sola.",
	},
	["cls.paladin.muse.w07.062"] = {
		"Il cavallo da guerra mi è venuto dalla Luce e da una lunga prova, eppure mi guarda come ogni cavallo guarda chi lo monta: quand'è che si mangia?",
		"Un destriero evocato con la preghiera, e mastica il morso e tiene il broncio come qualunque altro. Santo, a quanto pare, non vuol dire dignitoso.",
	},
	["cls.paladin.muse.w07.063"] = {
		"Le prime settimane nell'armatura a piastre mi muovevo come un armadio con delle opinioni. Ora mi dimentico di averla addosso: è un progresso, oppure un pericolo.",
		"La maglia mi ha insegnato a portare il peso. Le piastre mi hanno insegnato a portarlo con grazia, o almeno a smettere di cadere.",
	},
	["cls.paladin.muse.w07.064"] = {
		"Nelle cripte e nelle miniere la Luce sembra ardere più vicino alla pelle, come se anche lei preferisse andare dove serve.",
		"Più il posto è buio, più la Luce mi sta vicina. Ho smesso di trovarlo strano.",
		"Giù nel buio profondo, la Luce sembra meno una lampada e più una mano sulla spalla.",
	},
	["cls.paladin.muse.w07.065"] = {
		"Lo strumento migliore di un paladino? Un panno pulito. Per le ferite, per le armi, per le facce di chi ha paura.",
		"Porta sempre un panno pulito. Fascia un taglio, pulisce una lama e asciuga le lacrime, e nessuna di queste cose può aspettare una preghiera.",
	},
	["cls.paladin.muse.w07.066"] = {
		"Pregare, quasi sempre, non è chiedere. È accordarsi: come un fabbro che batte una lama per sentire se suona giusta.",
		"Quando prego non elenco desideri. Controllo, come si saggia una corda, di essere ancora {g:legato|legata} a qualcosa di solido.",
		"Non prego per essere {g:ascoltato|ascoltata}. Prego per sentire se poggio ancora su qualcosa di vero.",
	},
	["cls.paladin.muse.w07.067"] = {
		"C'è una solitudine particolare nel fare da appoggio agli altri. Nessuno pensa a chiederti su chi ti appoggi tu.",
		"Tutti si appoggiano al paladino. Il paladino si appoggia alla Luce e, nei giorni in cui la Luce tace, alla semplice testardaggine.",
		"Fare da appoggio a tutti è un onore e una solitudine, spesso nella stessa ora.",
	},
	["cls.paladin.muse.w07.068"] = {
		"Non ti sto giudicando. Sono solo {g:un paladino|una paladina} qui vicino con la faccia delusa. È diverso.",
		"La gente dà sempre per scontato che la stia giudicando. Il più delle volte mi sto chiedendo dove ho lasciato l'altro guanto.",
		"Quello sguardo non è un giudizio. È la mia faccia. È fatta così.",
	},
	["cls.paladin.muse.w07.069"] = {
		"La Luce c'era prima della Mano d'Argento, prima del primo re, prima che qualcuno pensasse di darle un nome. Il mio giuramento è un solo punto di cucitura in una stoffa antichissima.",
		"Gli ordini sorgono e si spezzano; la Luce sopravvive a tutti. Io sono una frase breve in un libro lungo, e mi sta bene così.",
		"L'ordine è giovane. La Luce no. Cerco di tenere le due cose nella giusta proporzione.",
	},
	["cls.paladin.muse.w07.070"] = {
		"solleva il viso per un istante, gli occhi chiusi, come in ascolto di qualcosa che sente solo {g:lui|lei}, poi annuisce.",
		"si ferma tra un passo e l'altro, la testa inclinata, poi espira e accenna un sorriso, come se una risposta fosse arrivata.",
	},
	["cls.paladin.muse.w07.071"] = {
		"C'è una preghiera che mette in fuga i morti. Vederli scappare è lo spettacolo più strano: la paura su un volto che non dovrebbe più saperla mostrare.",
		"A quanto pare i morti ricordano la paura anche quando hanno dimenticato tutto il resto. Quella preghiera lo dimostra.",
	},
	["cls.paladin.muse.w07.072"] = {
		"Certi sigilli colpiscono, altri curano mentre colpiscono. Con il Sigillo della Luce ogni colpo è una piccola preghiera per i miei lividi. Pratica, la Luce, quando vuole.",
		"Con il sigillo giusto, ogni fendente restituisce qualcosa. Mi piace che la Luce abbia pensato anche al braccio che colpisce.",
	},
	["cls.paladin.muse.w07.073"] = {
		"Non giuro di vincere. Giuro di restare. Quello lo so mantenere.",
		"Non prometto mai la vittoria. Prometto di esserci alla fine, in un modo o nell'altro.",
		"Vincere non posso prometterlo. Restare fino alla fine, invece, dipende tutto da me.",
	},
	["cls.paladin.muse.w07.074"] = {
		"Fra un villaggio e l'altro c'è sempre qualcuno che ha bisogno di una mano: un carro nel fosso, una capra smarrita. Credo che la Luce ce li metta apposta.",
		"Per un paladino nessuna strada è mai vuota. C'è sempre una ruota impantanata lungo il percorso, e chissà come tocca sempre a me spingerla.",
		"Sospetto che la Luce metta carri nei fossi lungo la mia strada solo per tenermi in esercizio le braccia.",
	},
	["cls.paladin.muse.w07.075"] = {
		"Il giuramento sta appena sotto lo sterno. Nei giorni brutti è una pietra; in quelli buoni, una brace.",
		"Porto il giuramento da qualche parte sotto il pettorale. Certi giorni preme come un sasso, altri scalda come un tizzone.",
	},
	["cls.paladin.muse.w07.076"] = {
		"Ogni villaggio crede che un paladino possa aggiustare tutto. Un pozzo, una mucca, un matrimonio: tutti bisognosi di una benedizione, tutti lo stesso giorno.",
		"La gente chiede a un paladino di benedire le cose più strane. I pozzi, li capisco. Gli stivali, un po' meno. L'ho fatto lo stesso.",
		"A un paladino si può chiedere di benedire qualsiasi cosa. Pozzi, capre, uno sposo agitato. A quanto pare non pongo limiti.",
	},
	["cls.paladin.muse.w07.077"] = {
		"I soldati di guardia si raddrizzano quando passa un paladino. Cerco di raddrizzarmi anch'io per loro: sono lì da più tempo.",
		"Le guardie salutano la mia armatura come una vecchia amica. Io saluto i loro occhi stanchi. Sappiamo tutti e due chi fa davvero la guardia.",
		"Ogni guardia a ogni posto conosce il peso di un lungo turno. Le saluto per {g:primo|prima}: se lo sono guadagnato.",
	},
	["cls.paladin.muse.w07.078"] = {
		"C'è un martello che posso invocare solo quando il nemico è quasi finito. Alla Luce, pare, non piacciono gli addii lunghi.",
		"Quel martello arriva solo alla fine, quando un nemico sta già cedendo. Misericordia e ira in un solo lancio.",
	},
	["cls.paladin.muse.w07.079"] = {
		"E se la Luce fosse solo ciò che prova la brava gente quando trova il coraggio, e niente di più? Gliel'ho chiesto. Non ha obiettato. O è una risposta, o è la mancanza di una.",
		"Certi giorni sospetto che la Luce sia soltanto coraggio con un bel nome. Poi chiude una ferita sotto la mia mano, e il sospetto tace per un po'.",
		"La Luce è reale, o è solo ciò che prova chi ha coraggio? Ho deciso che conta poco, nei giorni in cui la ferita si chiude lo stesso.",
	},
	["cls.paladin.muse.w07.080"] = {
		"posa una mano sull'arma al fianco e ce la lascia per un po', come si tiene la mano sulla testa di un vecchio cane.",
		"batte due volte sull'impugnatura dell'arma, distrattamente, come si dà una pacca a un cavallo prima di un lungo viaggio.",
	},
	["cls.paladin.muse.w07.081"] = {
		"Un vecchio paladino una volta mi ha detto di fidarmi dei giuramenti pronunciati con la voce tremante, e di tenere d'occhio quelli troppo saldi.",
		"Diffida di chi giura senza un tremito, dicono i vecchi paladini. Un giuramento che non costa niente dirlo, costa poco romperlo.",
	},
	["cls.paladin.muse.w07.082"] = {
		"La Luce può chiudere una ferita. Non può chiudere una tomba. Ho imparato la differenza come la impara chiunque.",
		"C'è un limite a ciò che si può risanare, e finisce sul bordo di una tomba. Sapere esattamente dov'è quel bordo è la cosa più dura che la Luce mi abbia insegnato.",
	},
	["cls.paladin.muse.w07.083"] = {
		"Che si dica che è {g:passato|passata} di qui {g:un paladino|una paladina}, e che dopo le cose andavano un po' meglio.",
		"Quando me ne andrò da qui, vorrei che il posto fosse un po' più sicuro di come l'ho trovato. È tutta l'eredità che voglio.",
		"Lascia le cose meglio di come le hai trovate. Se la Luce mi chiede qualcosa di più semplice, non l'ho ancora sentito.",
	},
	["cls.paladin.pray.w07.001"] = {
		"Luce, dammi umiltà quando vinco e onestà quando perdo. Al resto penso io.",
		"Luce, fa' che lo scudo sia la prima cosa che alzo e il martello l'ultima.",
	},
	["cls.paladin.quest_complete.w07.001"] = {
		"Il giuramento non pesa un incarico in base alla sua grandezza. Chiede solo se l'ho portato a termine.",
		"Piccolo lavoro o grande impresa, i voti li giudicano allo stesso modo: fatto, o non fatto.",
		"Nessuna commissione è indegna del giuramento. Ho smesso di aspettarmi che mi dica quali contano.",
	},
	["cls.paladin.quest_complete.w07.002"] = {
		"Fatto. Se arrivano altri guai, mandate a chiamare il paladino più vicino. Probabilmente sarò io.",
		"Finito. Se qualcos'altro dovesse strisciare fuori dai muri, sapete dove trovare un martello.",
		"Sistemato. Sprangate comunque la porta: le buone abitudini durano più della buona sorte.",
	},
	["cls.paladin.quest_complete.w07.003"] = {
		"lascia uscire un lungo respiro e slaccia i guanti d'arme, come se deponesse il compito insieme a loro.",
		"allenta la cinghia al collo con un piccolo sospiro: la commissione è finita, e l'armatura d'un tratto pesa di più.",
		"batte una volta le nocche sul pettorale, un piccolo segnale privato che la faccenda è chiusa.",
	},
	["cls.paladin.quest_complete.w07.004"] = {
		"Mi hanno ringraziato come se avessi fatto qualcosa di straordinario. Ho fatto qualcosa di necessario. La differenza, per me, conta.",
		"La gratitudine è gentile, ma preferirei che dimenticassero me e ricordassero che l'aiuto è arrivato.",
		"Se ricordano l'aiuto e dimenticano chi l'ha portato, ho fatto bene.",
	},
	["cls.paladin.quest_complete.w07.005"] = {
		"Fatto. Direi che non è stato niente, ma i miei piedi mi darebbero del bugiardo.",
		"Ecco. Mi è costato solo una giornata e quasi tutta la pazienza.",
		"Finito. La prossima volta magari un incarico con un po' meno salita.",
	},
	["cls.paladin.quest_complete.w07.006"] = {
		"Non offro questo alla Luce come un dono: alla Luce non servono le mie commissioni. Le faccio perché servono a qualcun altro.",
		"Alla Luce non serviva che lo facessi. Serviva alla gente di qui. È per questo che alla Luce importa.",
		"Qualunque cosa la Luce voglia da me, sospetto che somigli molto a questo: un piccolo guaio risolto per qualcuno che da solo non ce l'avrebbe fatta.",
	},
	["cls.paladin.quest_complete.w07.007"] = {
		"stringe la mano a chi aveva affidato l'incarico, con fermezza, come si suggella un patto.",
		"incrocia lo sguardo di chi aveva chiesto e lo regge per un momento, come per accertarsi che la faccenda sia davvero chiusa.",
		"fa un breve cenno del capo, di quelli che chiudono un registro, e rivolge già l'attenzione a ciò che viene dopo.",
	},
	["cls.paladin.quest_complete.w07.008"] = {
		"Ho fatto quello che mi è stato chiesto. Vorrei credere che quello che mi è stato chiesto fosse giusto. Di solito lo era. Di solito.",
		"Certe volte accetto un incarico sulla fiducia e solo dopo mi chiedo a chi abbia giovato. Il giuramento chiede di meglio.",
		"Fatto. Ora viene la parte che nessuno paga: capire se era giusto.",
	},
	["cls.paladin.quest_complete.w07.009"] = {
		"Ecco. La prossima volta chiedete prima che arrivi a questo punto. Chiedere non è una debolezza.",
		"Fatto. E la prossima volta non aspettate tanto a chiedere aiuto: l'orgoglio è una pessima sentinella.",
		"Finito. Avete fatto bene a chiedere. Molti non lo fanno, e la pagano.",
	},
	["cls.paladin.quest_complete.w07.010"] = {
		"Dopo un lavoro ben fatto resta un piccolo calore. Un tempo credevo fosse orgoglio. Ora credo sia la Luce che, senza dire nulla, annuisce.",
		"Una buona azione portata a termine lascia un calore dietro le costole. L'orgoglio scotta di più; questo è più mite, e dura di più.",
		"Quel piccolo bagliore dopo una cosa fatta bene non è vanità, ho deciso. La vanità vuole un pubblico. Questo si accontenta di nessuno.",
	},
	["cls.paladin.quest_complete.w07.011"] = {
		"Un altro filo annodato. Il resto lo srotola la strada.",
		"Un capo sciolto del mondo annodato. Ce ne sono tanti altri; le dita non mi mancano.",
		"Annodato e chiuso. Più avanti, il prossimo capo sciolto mi sta già aspettando.",
	},
	["cls.paladin.quest_complete.w07.012"] = {
		"conta la ricompensa una volta, con attenzione, e ne mette da parte una quota in un borsello separato, come fa chi dona senza mai dirlo.",
		"soppesa il borsello sul palmo, poi lo divide con la precisione silenziosa di chi sa già dove andrà ogni moneta.",
	},
	["cls.paladin.quest_complete.w07.013"] = {
		"Bene, è sistemato. Mi mangerei una pagnotta intera, crosta compresa.",
		"Ecco fatto. Tutta questa rettitudine mi ha messo appetito.",
		"Fatto. Il lavoro giusto fa venire una fame giusta.",
	},
	["cls.paladin.quest_complete.w07.014"] = {
		"Qualcuno passerà di qui un po' più al sicuro, e non saprà mai perché. Preferisco così.",
		"La guardia migliore è quella che nessuno nota: semplicemente, il pericolo non c'è più.",
		"Nessuno saprà mai che questo guaio è esistito. È così che capisco che è stato risolto bene.",
	},
	["cls.paladin.quest_complete.w07.015"] = {
		"Ogni incarico finito si chiude allo stesso modo: un cenno, una moneta e la strada successiva. Certi giorni vorrei che qualcuno mi chiedesse di restare.",
		"Aiuto dato, grazie ricevuto, e via di nuovo. Nella vita di un paladino gli addii lunghi sono pochi.",
	},
	["cls.paladin.quest_complete.w07.016"] = {
		"È compiuto. Che il resto dei tuoi giorni sia più tranquillo di questo.",
		"La faccenda è chiusa. Spero che tu non abbia mai più bisogno di un paladino: lo dico con affetto.",
		"Finito. Che la tua prossima preoccupazione sia piccola.",
	},
	["cls.paladin.quest_complete.w07.017"] = {
		"Ho cominciato questo incarico pensando di sapere la risposta. Ne esco con meno certezze e domande migliori. I maestri approverebbero.",
		"Ogni commissione corregge qualcosa che credevo di sapere. Questa ha corretto la mia pazienza.",
		"Nessun maestro avrebbe potuto insegnarmi quello che mi ha insegnato questa: quanto spesso la mia prima impressione è sbagliata.",
	},
	["cls.paladin.quest_complete.w07.018"] = {
		"sfiora l'impugnatura dell'arma e china il capo per un respiro, il ringraziamento di un soldato a qualcosa che non si vede.",
		"mormora una sola parola, troppo piano per essere colta, e il tenue bagliore sulle spalle si ravviva per poi svanire.",
		"si raddrizza per un momento, come se un debito fosse stato segnato come saldato in un registro che vede solo {g:lui|lei}.",
	},
	["cls.paladin.quest_complete.w07.019"] = {
		"L'incarico è finito e le mie spalle lo sanno. L'armatura si fa pesante alla fine delle cose, mai all'inizio.",
		"Strano come l'armatura non pesi niente all'andata e una tonnellata al ritorno.",
		"Ogni commissione finisce con la stessa scoperta: ho portato quest'armatura per tutto il tempo.",
	},
	["cls.paladin.quest_complete.w07.020"] = {
		"I vecchi paladini della Mano d'Argento, mi dicono, erano noti per questo: non le grandi battaglie, ma l'aiuto che arrivava quando lo si chiedeva. Vorrei essere {g:noto|nota} anch'io per questo.",
		"Prima che l'ordine si spezzasse, dice la gente, un contadino poteva chiedere aiuto a un paladino e contarci. Cerco di far sì che sia ancora vero, un incarico dopo l'altro.",
	},
	["cls.paladin.quest_complete.w07.021"] = {
		"Un altro torto raddrizzato. La Luce e io facciamo una bella squadra.",
		"Un'altra cosa rimessa in sesto. Meglio di una medaglia, sempre.",
		"Sistemato. Quella sensazione non stanca mai.",
	},
	["cls.paladin.quest_complete.w07.022"] = {
		"A volte mi chiedo se la Luce tenga il conto. Se lo fa, spero che arrotondi per eccesso.",
		"Se la Luce conta le buone azioni, mi piace pensare che sia generosa con le frazioni.",
	},
	["cls.paladin.quest_progress.w07.001"] = {
		"Un pezzo è fatto. Un voto non si mantiene tutto in una volta: si mantiene a pezzi come questo.",
		"A metà strada, più o meno. Lo finirò: l'ho detto.",
		"Un passo avanti. Il resto sono solo altri passi, e ne ho ancora tanti nelle gambe.",
	},
	["cls.paladin.quest_progress.w07.002"] = {
		"Tutto ciò che mi è stato chiesto è fatto. Ora qualcuno merita di saperlo.",
		"Tutto completato. Meglio andare a dirglielo prima che comincino a preoccuparsi.",
		"Con questo è completo. Il ritorno è la parte che mi piace.",
	},
	["cls.paladin.quest_progress.w07.003"] = {
		"si ferma a valutare a che punto è il compito, annuisce tra sé e riprende.",
		"fa il punto su ciò che è già fatto, poi raddrizza le spalle per il resto.",
		"batte il pollice sul pettorale, un piccolo segno di soddisfazione, poi guarda a ciò che resta.",
	},
	["cls.paladin.reputation_change.w07.001"] = {
		"Ora mi guardano con un po' più di favore. Anche la reputazione di un paladino è uno scudo; intendo tenerla lucida.",
		"Adesso hanno un'opinione migliore di me. Dovrò stare {g:attento|attenta}: la stima altrui è facile da usare come appoggio e difficile da meritare.",
		"Un po' più di fiducia guadagnata. La porterò con la stessa cura del giuramento, visto che ne fa parte.",
	},
	["cls.paladin.rez.w07.001"] = {
		"Di nuovo in piedi, armatura compresa. Il giuramento non è decaduto mentre ero via: ha solo aspettato, come fanno i giuramenti.",
		"La morte ha mollato la presa. La prendo come il modo della Luce di dirmi che il lavoro non è finito, e mi rimetto all'opera.",
	},
	["cls.paladin.rezother.w07.001"] = {
		"Svegliati piano. La Luce ha scambiato due parole con la morte, e la morte si è fatta da parte.",
		"Apri gli occhi. La morte ha mollato la presa prima di quanto volesse.",
		"Per un momento non c'eri, e adesso ci sei. È tutto ciò che conta.",
	},
	["cls.paladin.rezother.w07.002"] = {
		"Le lunghe parole della Redenzione, e per tutto il tempo resto in ascolto del primo respiro. Arriva sempre più tardi di quanto vorrei.",
		"La Redenzione è lenta. Dieci battiti di parole su qualcuno che non può sentirle, e poi le sente.",
	},
	["cls.paladin.rezother.w07.003"] = {
		"si inginocchia accanto al corpo e tiene una mano sopra il petto immobile, pronunciando le parole lunghe finché un respiro non si muove sotto il palmo.",
		"si china sul corpo e invoca la Luce con voce bassa e ininterrotta, salda come una mano su una fune.",
	},
	["cls.paladin.rezother.w07.004"] = {
		"Su. Morire non ti esonera dal resto del cammino.",
		"Eccoti qua. La morte è una pessima compagnia comunque: non parla mai.",
	},
	["cls.paladin.rezother.w07.005"] = {
		"Non chiedo mai dove fossero. Non sono {g:sicuro|sicura} che la Luce vorrebbe farmelo sapere.",
		"Il primo sguardo nei loro occhi è sempre lontano. Aspetto che ritrovi questa sponda prima di parlare.",
	},
	["cls.paladin.rezother.w07.006"] = {
		"In piedi. Non ti lascio qui per terra.",
		"Alzati. Il giuramento non finisce sull'orlo di una tomba, né il mio né il tuo.",
		"Alzati e mettiti al mio fianco. Nessuno resta a terra finché ho forza nelle braccia.",
	},
	["cls.paladin.rezother.w07.007"] = {
		"Piano. Il primo respiro farà male. Il secondo meno.",
		"Resta giù un momento. Il tuo corpo deve ancora ricevere la notizia.",
		"Non provare ancora a parlare. Prima respira: le parole possono aspettare.",
	},
	["cls.paladin.rezother.w07.008"] = {
		"La Luce restituisce la vita, non la forza. Quella arriva col cibo e con una lunga sosta.",
		"Un corpo appena rialzato resta debole per un po'. Starò a portata finché non sarà in grado di tenere il passo.",
	},
	["cls.paladin.rezother.w07.009"] = {
		"Per la Luce, alzati. Non tutto ciò che cade deve restare a terra.",
		"Alzati. La Luce ha già detto di sì; manca solo che il tuo corpo sia d'accordo.",
		"Nel nome della Luce: respira.",
	},
	["cls.paladin.rezother.w07.010"] = {
		"resta in ginocchio un momento dopo che gli occhi si sono aperti, come per accertarsi che il respiro abbia intenzione di restare.",
		"lascia andare un lungo respiro solo quando l'altro corpo si muove, e soltanto allora si rialza da terra.",
	},
	["cls.paladin.thanks.w07.001"] = {
		"Grazie. Me ne ricorderò la prossima volta che a te servirà uno scudo.",
		"Ti ringrazio. Consideralo un debito: i paladini pagano i loro.",
	},
	["cls.paladin.thanks.w07.002"] = {
		"Ti ringrazio di cuore. Farei un inchino, ma con quest'armatura diventa uno spettacolo.",
		"Grazie davvero. Ti benedirei per questo, ma sospetto che preferiresti qualcosa da bere.",
	},
	["cls.paladin.threat.w07.001"] = {
		"Ho giurato di proteggere gli innocenti. Tu non mi sembri sulla lista.",
		"Il mio giuramento copre tutti quelli che sono qui, tranne te. Fatti da parte.",
	},
	["cls.paladin.threat.w07.002"] = {
		"In questo momento porto addosso parecchia Luce. Non darmi un motivo per condividerla.",
		"C'è un sigillo che ti aspetta. Vattene, e potrà restare inutilizzato.",
	},
	["cls.paladin.threat.w07.003"] = {
		"Noterai che porto parecchia armatura. Noterai che tu no. Pensaci.",
		"Io porto addosso mezza fucina, tu soltanto un'aria strafottente. Solo una delle due ferma le lame.",
		"Sono molto difficile da ferire e molto facile da irritare. Tu stai lavorando sulla seconda.",
	},
	["cls.paladin.threat.w07.004"] = {
		"lascia che un bagliore lento si raccolga lungo l'arma e non dice nulla, il che è quasi peggio.",
		"posa una mano sull'arma e regge lo sguardo, mentre un lieve calore sale dall'armatura come da una forgia.",
	},
	["cls.paladin.threat.w07.005"] = {
		"So cosa sei. E so esattamente cosa farne.",
		"Cosa morta, ho un intero giuramento dedicato a quelli come te.",
		"Torna a sdraiarti finché puoi. Non lo chiederò due volte.",
	},
	["cls.paladin.threat.w07.006"] = {
		"Un altro passo e quell'idea te la tolgo dalla testa a martellate.",
		"Prova. Posso fermarti a metà passo, e non capirai nemmeno come.",
	},
	["cls.paladin.victory.w07.001"] = {
		"Prima il fiato. La preghiera di ringraziamento può aspettare che i polmoni siano d'accordo.",
		"Lascia che il cuore rallenti, prima di ringraziare. La Luce non si offenderà per l'attesa.",
	},
	["cls.paladin.victory.w07.002"] = {
		"È fatta. La Luce è rimasta salda quando io non lo ero.",
		"Finito. Ogni volta che il braccio vacillava, la Luce no.",
		"Fatto. Io ho colpito, la Luce ha diretto.",
	},
	["cls.paladin.victory.w07.003"] = {
		"s'inginocchia per un istante accanto al nemico caduto e si porta una mano al cuore, come si fa davanti a una tomba.",
		"traccia un piccolo segno sul caduto, lo stesso gesto breve che fosse una bestia o un brigante.",
	},
	["cls.paladin.victory.w07.004"] = {
		"Il lavoro pesante l'ha fatto la Luce. Il merito del gioco di gambe me lo prendo io.",
		"Bel lavoro di squadra. La Luce si è occupata dei miracoli, io dei lividi.",
	},
	["cls.paladin.victory.w07.005"] = {
		"Ho chiesto forza, ed è arrivata. Non ho mai chiesto se il nemico si meritasse quello che ha portato.",
		"La Luce ha risposto. Lo fa sempre. Quello che mi chiedo è se le capiti mai di sussultare.",
	},
	["cls.paladin.victory.w07.006"] = {
		"Un pericolo in meno per il prossimo viandante. Non mi serve altra ricompensa.",
		"Domani qualcuno passerà di qui senza rischi, e non saprà mai perché. Bene.",
	},
	["cls.paladin.victory.w07.007"] = {
		"allenta con un dito il colletto dell'armatura e lascia entrare piano l'aria più fresca.",
		"solleva il viso per un momento, gli occhi chiusi, mentre il tenue bagliore che {g:lo|la} avvolge si ritira.",
	},
	["cls.paladin.victory.w07.008"] = {
		"Luce, accogli quel che c'era di buono, se mai ce n'era.",
		"Luce, giudica con gentilezza ciò che resta. Io non potevo permettermelo.",
	},
	["cls.paladin.victory.w07.009"] = {
		"Il giudizio, ancora una volta troppo presto. La prossima volta lascia mordere prima il sigillo.",
		"Troppo mana speso troppo presto. La Luce è generosa, le mie riserve no.",
	},
	["cls.paladin.victory.w07.010"] = {
		"Tutti ancora in piedi? Bene. Fatemi vedere chi sanguina.",
		"Fatevi sentire. Chi è ferito venga qui prima di sedersi.",
		"In fila, prima i feriti. La Luce non ha ancora finito di lavorare.",
	},
	["cls.paladin.victory.w07.011"] = {
		"Ha combattuto come se avesse qualcosa per cui vivere. Forse ce l'aveva.",
		"C'è sempre un momento, dopo, in cui mi chiedo cosa stesse difendendo.",
	},
	["cls.paladin.victory.w07.012"] = {
		"Caso chiuso. Presiedeva la Luce, io ho solo letto la sentenza.",
		"Sentenza eseguita. L'udienza è tolta.",
		"Pena scontata. Oggi niente ricorsi.",
	},
	["cls.paladin.victory.w07.013"] = {
		"alza una mano aperta, e l'ultimo chiarore si stacca dal palmo come polvere calda in un raggio di sole.",
		"si porta le nocche del guanto alle labbra, un ringraziamento breve e privato.",
	},
	["cls.paladin.victory.w07.014"] = {
		"Un altro nella lista delle cose che non hanno dato retta a un paladino.",
		"Ecco cosa succede a ignorare chi porta un'armatura lucente. Qualcuno dovrebbe scriverlo su un cartello.",
	},
	["cls.paladin.victory.w07.015"] = {
		"Mi tremano le mani. Lasciale fare. Se lo sono guadagnato.",
		"Il tremito arriva sempre dopo, mai durante. La Luce ha queste delicatezze.",
		"Calma, mani. La vostra parte l'avete fatta.",
	},
	["cls.paladin.victory.w07.016"] = {
		"Ecco. Adesso troviamo un posto per sederci che non sia coperto di... qualunque cosa fosse quella.",
		"Fatto. Speriamo ci sia dell'acqua qui vicino: in quest'armatura ho sudato mezzo fiume.",
	},
	["cls.paladin.victory.w07.017"] = {
		"Riposa, adesso. Come si deve, stavolta.",
		"Dormi. Nessuno ha il diritto di svegliarti ancora.",
		"Ecco. Chiunque tu fossi, adesso sei in pace.",
	},
	["cls.paladin.victory.w07.018"] = {
		"Quello, un tempo, aveva un volto. Forse un nome che qualcuno pronuncia ancora. Spero che la Luce li trovi entrambi.",
		"I morti non scelgono di camminare. Per questo è così difficile sentirsi in pace dopo averli fermati.",
	},
	["cls.paladin.victory.w07.019"] = {
		"Vattene nell'abisso che ti ha fatto, e digli che ti ci ha mandato un paladino.",
		"Un demone in meno al mondo. Il mondo quasi non se ne accorgerà, ed è giusto così.",
	},
	["cls.paladin.victory.w07.020"] = {
		"si guarda attorno lentamente, come fa una sentinella, prima di lasciar ricadere l'arma lungo il fianco.",
		"compie un giro completo su se {g:stesso|stessa}, vigile, e solo allora lascia ricadere le spalle.",
	},
	["cls.paladin.victory.w07.021"] = {
		"Il calore se ne sta andando. Se ne va sempre un po' prima di quanto vorrei.",
		"Quel chiarore nel petto si spegne piano dopo uno scontro, come un focolare quando gli ospiti sono andati via.",
	},
	["cls.paladin.victory.w07.022"] = {
		"La Luce ti ringrazia per la partecipazione.",
		"A nome della Luce, grazie della visita. Per favore, non ripeterla.",
		"La Luce ti augura miglior fortuna, in qualunque cosa venga dopo.",
	},
	["cls.paladin.victory.w07.023"] = {
		"Qualcuno deve ricordare che questa era una vita. Tanto vale che sia chi l'ha spenta.",
		"È facile dimenticare che il nemico era vivo un attimo fa. Cerco di non renderlo facile.",
	},
	["cls.paladin.victory.w07.024"] = {
		"In piedi, giuramento intatto. Una buona giornata di lavoro.",
		"Giuramento mantenuto, nemico a terra, e niente di rotto che non si possa aggiustare.",
	},
	["cls.paladin.victory.w07.025"] = {
		"mormora una breve preghiera sul caduto, parole troppo basse perché altri le colgano.",
		"si porta l'impugnatura dell'arma alla fronte in un piccolo saluto formale al caduto.",
	},
	["cls.paladin.victory.w07.026"] = {
		"Costole ammaccate, un polso indolenzito, un'ammaccatura da qualche parte nell'armatura. Spiccioli. Li pago.",
		"Il corpo tiene un registro: un livido qui, una storta là. Salderò i conti al prossimo fuoco.",
	},
	["cls.paladin.victory.w07.027"] = {
		"Ben combattuto, tutti quanti. Vi benedirei uno per uno, se mi fosse rimasto del mana.",
		"Ottimo lavoro. Ricordatemi di accendere una candela per questo gruppo.",
	},
	["cls.paladin.victory.w07.028"] = {
		"Mi è piaciuto. Troppo. Attenzione: anche l'orgoglio porta l'armatura.",
		"Un piccolo bagliore di soddisfazione. Lo lascio andare prima che diventi qualcosa di peggio.",
	},
	["cls.paladin.victory.w07.029"] = {
		"Non è una vittoria mia. L'ho solo portata fin qui.",
		"Ha vinto la Luce. Io ho solo tenuto aperta la porta.",
		"Io mi prendo i lividi, la Luce il merito. Scambio onesto.",
	},
	["cls.paladin.victory.w07.030"] = {
		"Le piastre salvano la vita, ma non risparmiano le spalle. Le mie si lamenteranno per ore.",
		"La corazza ha preso tutti i colpi che doveva. La mia schiena ha preso la corazza.",
	},
	["cls.paladin.victory.w07.031"] = {
		"lascia ricadere l'arma al fianco, e per un momento l'aria attorno a {g:lui|lei} vibra di un chiarore che svanisce.",
		"si raddrizza piano, e l'ultimo filo di luce scivola via dall'armatura come acqua sull'ardesia.",
	},
	["cls.paladin.victory.w07.032"] = {
		"Questo mi vale un pasto caldo. Su questo la Luce e io siamo d'accordo.",
		"La virtù è premio a se stessa, mi dicono. Un pezzo di pane però lo gradirei.",
	},
	["cls.paladin.victory.w07.033"] = {
		"Dopo non mi sento mai {g:santo|santa}. Solo {g:stanco|stanca}, {g:grato|grata}, e un po' a disagio per quanto mi è piaciuto quel colpo.",
		"Nessuno ti avverte che la rettitudine e il sollievo, nel corpo, si somigliano tanto.",
	},
	["cls.paladin.victory.w07.034"] = {
		"Questo diventerà un racconto. Cercherò di raccontarlo con umiltà.",
		"Uno tosto, ed è a terra. Qualcuno se lo ricordi per me: io sarò troppo {g:modesto|modesta} per raccontarlo bene.",
	},
	["cls.paladin.victory.w07.035"] = {
		"Finita. La Luce si fa silenziosa, e torno a essere solo me, che è già tanto.",
		"Il giuramento può mettersi a riposo per un momento. E anch'io.",
		"Riposo, cuore. Qui abbiamo finito.",
	},
	["cls.paladin.victory.w07.036"] = {
		"Questa è fatta. Avanti con la prossima cosa a cui opporsi.",
		"Uno in meno. Il giuramento non dice quanti: dice solo di andare avanti.",
	},
	["cls.paladin.victory.w07.037"] = {
		"si lascia cadere su un ginocchio, l'armatura che sferraglia, e si concede esattamente un gemito.",
		"si sfila un guanto coi denti e piega le dita intorpidite, con una smorfia.",
	},
	["cls.paladin.victory.w07.038"] = {
		"Perdonami, bestia. Volevi solo vivere, come chiunque.",
		"Riposa, creatura. Facevi solo ciò che fa la tua specie.",
	},
	["cls.paladin.victory.w07.039"] = {
		"Qualcuno così, un tempo, aveva delle scelte. Spero che la Luce le pesi con più dolcezza di quanto potessi fare io.",
		"Una creatura che pensava, e ha scelto questo. Non lo capirò mai, e non smetterò mai di provarci.",
	},
	["cls.paladin.victory.w07.040"] = {
		"Prima: chi ha il fiato corto, chi sanguina, chi finge di non sanguinare. Poi il resto.",
		"Cerco i feriti prima di guardare il nemico. Un'abitudine che vale la pena tenere.",
	},
	["cls.paladin.victory.w07.041"] = {
		"Il giudizio non arriva sempre in fretta. Oggi sì.",
		"Certi debiti la Luce li riscuote con calma. Questo l'ho riscosso io, seduta stante.",
		"Ecco cosa si paga quando la Luce smette di essere paziente.",
	},
	["cls.paladin.victory.w07.042"] = {
		"{g:Vivo|Viva}, {g:intero|intera}, e la Luce ancora con me. Certi giorni è tutta la benedizione che serve.",
		"Niente di rotto, solo sudore. Grazie, Luce, per i favori piccoli e per quelli grandi.",
	},
	["cls.paladin.victory.w07.043"] = {
		"Un morto che cammina in meno. Da qualche parte una tomba ha di nuovo il suo inquilino.",
		"A terra, e stavolta ci resti. La Luce fa la guardia meglio di chi ti ha rialzato.",
	},
	["cls.paladin.victory.w07.044"] = {
		"espira piano tra i denti stretti e scioglie la rigidità del braccio armato.",
		"scuote il braccio armato e saggia la spalla con un cerchio prudente.",
	},
	["cls.paladin.battle.sky1.forsaken.001"] = {
		"La Luce brucia anche me. La differenza è che io ci ho fatto l'abitudine!",
		"Prima tu. Io ho già dato!",
	},
	["cls.paladin.battle.sky1.forsaken.002"] = {
		"Ho giurato, e la tomba non mi ha liberato dal giuramento!",
		"La morte sì, l'ho avuta. Il congedo no!",
	},
	["cls.paladin.battle.sky1.forsaken.003"] = {
		"Quando la chiamerò farà male. Succede sempre. La chiamo lo stesso.",
		"Il martello è freddo, le mie mani sono fredde, e la Luce no.",
	},
	["cls.paladin.battle.sky1.forsaken.004"] = {
		"Sì, {g:un paladino non morto|una paladina non morta}. Ridi adesso, che dopo non hai tempo.",
		"Ti stupisce? Ha stupito anche i sacerdoti.",
	},
	["cls.paladin.battle.sky1.forsaken.005"] = {
		"alza lo scudo con dita grigie, e la Luce vi sale sibilando.",
		"si rimette la mascella al suo posto, e lo scudo dove serve.",
	},
	["cls.paladin.heal.sky1.forsaken.001"] = {
		"Guarisce come un marchio a fuoco. Non mi muovo e lascio fare.",
		"La ferita si chiude, e tutto il resto protesta. In fondo è uno scambio onesto.",
	},
	["cls.paladin.heal.sky1.forsaken.002"] = {
		"Ahi. Grazie. Ahi.",
		"I punti di sutura non brillano, e non bruciano nemmeno così.",
	},
	["cls.paladin.heal.sky1.forsaken.003"] = {
		"chiama la Luce su di sé e resta in piedi, ben dritto di schiena, finché non è finita.",
		"chiude una mano sullo squarcio, e fra le dita sale un filo di fumo pallido.",
	},
	["cls.paladin.lowhp.sky1.forsaken.001"] = {
		"Conosco questa strada. Sono {g:arrivato|arrivata} fino in fondo. Oggi non è il giorno di tornarci.",
		"Non di nuovo. Una volta è bastata.",
	},
	["cls.paladin.lowhp.sky1.forsaken.002"] = {
		"Ho visto di peggio. Ho visto il mio funerale.",
		"Piano. Qualche pezzo è ancora quello originale.",
	},
	["cls.paladin.lowhp.sky1.forsaken.003"] = {
		"Luce, con me te la sei già presa comoda una volta. Adesso dammene un po'.",
		"Luce, brucia quello che vuoi, ma tienimi in piedi.",
	},
	["cls.paladin.lowhp.sky1.forsaken.004"] = {
		"Il giuramento diceva fino alla morte. Nessuno ha scritto che cosa veniva dopo. E allora si continua.",
		"Qualcosa si è allentato, e lo scudo è ancora alto. È lo scudo che conta.",
	},
	["cls.paladin.lowhp.sky1.forsaken.005"] = {
		"si appoggia al martello, con il viso grigio, in silenzio, e non cade.",
		"guarda il danno come si guarda un cancello rotto, e ci si rimette davanti.",
	},
	["cls.paladin.lowhp.sky1.forsaken.006"] = {
		"Una buona preghiera, o un buon ago. Quello che arriva prima.",
		"Il fianco sinistro non lo sento. Non ricordo nemmeno l'ultima volta che l'ho sentito.",
	},
	["cls.paladin.muse.sky1.forsaken.001"] = {
		"Dicevano che la Luce non avrebbe mai risposto a una cosa come me. Risponde. Solo, non lo fa con dolcezza.",
		"Ogni preghiera mi costa un po' di fumo. Lo prendo come prova che qualcuno ascolta.",
	},
	["cls.paladin.muse.sky1.forsaken.002"] = {
		"Il giuramento è l'unica cosa mia che non si è guastata.",
		"Di prima mi è rimasto poco. Un nome, un modo di tenere il martello, e l'abitudine di mettermi davanti agli altri.",
	},
	["cls.paladin.muse.sky1.forsaken.003"] = {
		"L'armatura la lucido ogni settimana. Con la faccia ci ho rinunciato.",
		"La gente sente dire «paladino» e ne cerca uno alle mie spalle.",
	},
	["cls.paladin.muse.sky1.forsaken.004"] = {
		"Anche Arthas portava questa stessa Luce, e l'ha posata. Certe notti non mi serve altra predica.",
		"A farci così è stato un paladino che si è spezzato. Vorrei che uno di noi fosse un paladino che non l'ha fatto.",
	},
	["cls.paladin.muse.sky1.forsaken.005"] = {
		"Gli speziali dicono che è dolore sprecato. I sacerdoti dicono che mi passerà. Io dico che è il dovere di oggi, e poi quello di domani.",
		"A Undercity nessuno mi chiede perché mi inginocchio. Mi girano intorno e basta, che è quasi una cortesia.",
	},
	["cls.paladin.muse.sky1.forsaken.006"] = {
		"china il capo per una breve preghiera, e aspetta che il bruciore passi prima di rialzarlo.",
		"rigira fra le mani grigie un libram ammaccato, e rilegge la stessa pagina.",
	},
	["cls.paladin.muse.sky1.forsaken.007"] = {
		"Gli altri paladini promettono di servire fino alla morte. Io ho dovuto chiedere una formula nuova.",
		"Una volta temevo di morire senza meritarmelo. Adesso mi resta da pensare soltanto al merito.",
	},
	["cls.paladin.muse.sky1.forsaken.008"] = {
		"I vivi vanno protetti. E anche noialtri. Prima di alzare lo scudo non chiedo chi ho dietro.",
		"Con le mani fredde la misericordia è più difficile. Ci riesco lo stesso.",
	},
	["cls.paladin.quest_complete.sky1.forsaken.001"] = {
		"Fatto. Racconta pure che la promessa l'ha mantenuta {g:un paladino non morto|una paladina non morta}. Ci penseranno per settimane.",
		"Finito. Non servono ringraziamenti: basta un passo indietro per l'odore.",
	},
	["cls.paladin.quest_complete.sky1.forsaken.002"] = {
		"Un'altra promessa mantenuta. Pesano come quando ero in vita.",
		"Una buona azione vale lo stesso, di chiunque siano le ossa che hanno fatto la strada.",
	},
	["cls.paladin.quest_complete.sky1.forsaken.003"] = {
		"sente dire che il lavoro è finito, annuisce una volta, e sta già cercando la prossima cosa storta.",
		"accoglie i ringraziamenti con un inchino rigido e un lieve scricchiolio.",
	},
	["cls.paladin.rezother.sky1.forsaken.001"] = {
		"Torna, su. A te piacerà più che a me.",
		"In piedi, e nemmeno freddo. Non hai idea della tua fortuna.",
	},
	["cls.paladin.threat.sky1.forsaken.001"] = {
		"Guarda me! Faccio più paura, e ti sto più vicino!",
		"Da questa parte! Non mi spaventi: il mio cadavere l'ho già conosciuto!",
	},
	["cls.paladin.victory.sky1.forsaken.001"] = {
		"Resta giù. Te lo dice chi non l'ha fatto.",
		"Riposa. Riposa sul serio. Dicono che sia bellissimo.",
	},
	["cls.paladin.victory.sky1.forsaken.002"] = {
		"La Luce si spegne nel martello, e il dolore con lei. Mi manca di più la Luce.",
		"È tornato il silenzio. Le mani mi fumano ancora un po'. Lo prendo per un amen.",
	},
	["cls.paladin.victory.sky1.forsaken.003"] = {
		"resta a capo chino davanti a chi è caduto, come chi di quella strada sa qualcosa.",
		"pulisce il martello, e si scuote dalle dita l'ultima Luce come acqua bollente.",
	},
]==])
