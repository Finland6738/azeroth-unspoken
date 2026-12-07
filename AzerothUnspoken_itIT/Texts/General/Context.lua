-- Testi in italiano delle frasi di interlocutore e luogo (step S6c, ampliati in S7). Le regole stanno in
-- Data/RegistryContext.lua. Le frasi del narratore sono emote: iniziano in minuscolo, perché il gioco antepone il
-- nome del personaggio. Le battute della voce NPC sono in prima persona dell'NPC e restano private.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:AddTexts("itIT", {
	-- NPC: ruolo e carattere
	["ctx.npc.innkeeper"] = {
		"Un fuoco, una panca, qualcuno che chiede soltanto se hai fame. A volte basta questo.",
		"Le locande sono le uniche case che ti aprono la porta senza chiederti da dove vieni.",
	},
	["ctx.npc.innkeeper.jovial"] = {
		"ricambia il sorriso di {other}: in certe locande l'allegria si serve prima della birra.",
		"si lascia contagiare dal buonumore dietro il bancone, e il primo sorso sa già di festa.",
	},
	["ctx.npc.innkeeper.gruff"] = {
		"Poche parole, un boccale posato con forza sul banco. Qui il calore si misura in fatti.",
		"Niente sorrisi, niente chiacchiere. Però le lenzuola sono pulite e la porta chiude bene.",
	},
	["ctx.npc.merchant"] = {
		"Il mercante ti pesa con lo sguardo prima ancora di pesare le monete.",
		"Sorriso pronto, bilancia ancora più pronta.",
	},
	["ctx.npc.merchant.profit"] = {
		"osserva {other} soppesare ogni moneta, e sospetta di essere {g:stato soppesato|stata soppesata} a sua volta.",
		"nota che {other} non stacca mai gli occhi dalla borsa altrui, nemmeno mentre sorride.",
		"tiene la borsa ben chiusa finché non ha scelto che cosa comprare.",
	},
	["ctx.npc.trainer"] = {
		"Ogni maestro è stato allievo. Ascolta bene: un giorno toccherà a te insegnare.",
		"Ogni gesto che impari qui l'hanno già ripetuto mille mani prima delle tue.",
	},
	["ctx.npc.flightmaster"] = {
		"Ali pronte, cinghie tese. Il cielo è una strada che non conosce il fango.",
		"Laggiù, le strade che hai consumato a piedi. Da lassù sembreranno fili di lana.",
	},
	["ctx.npc.banker"] = {
		"Dietro una porta di ferro, al sicuro, c'è tutto ciò che oggi non ti serve. Strano tesoro.",
		"Tutto ciò che possiedi, diviso in due: quello che ti porti dietro e quello che dimentichi qui.",
	},
	["ctx.npc.questgiver"] = {
		"Dite pure. Se posso essere d'aiuto, lo sarò.",
		"Vi ascolto. Raccontatemi tutto, dall'inizio.",
	},
	["ctx.npc.questgiver.duty"] = {
		"Parla di dovere come chi non ha mai avuto il lusso di sceglierlo.",
		"Spalle dritte, voce stanca: un compito che nessuno si è mai offerto di portare al posto suo.",
	},
	["ctx.npc.formal"] = {
		"ascolta {other}, che sceglie ogni parola con cura, come una moneta da non sprecare.",
		"risponde con un piccolo inchino, adeguando il passo a tanta cerimonia.",
	},
	["ctx.npc.cryptic"] = {
		"Risposte a metà, una dopo l'altra. O è una prova, o c'è qualcosa che preferisce tacere.",
		"Ogni frase sembra una porta socchiusa. Che cosa ci sia dietro, chissà.",
	},
	["ctx.npc.melancholic"] = {
		"C'è una stanchezza in quello sguardo che nessun sorriso di cortesia riesce a coprire.",
		"Parla piano, come chi ha smesso da tempo di aspettarsi risposte.",
	},
	["ctx.npc.cheerful"] = {
		"Certe persone alleggeriscono la giornata solo restando dove sono.",
		"Una risata che arriva prima del saluto. Difficile non ricambiarla.",
	},
	-- voce NPC: la battuta che l'NPC potrebbe rivolgerci (privata, etichetta «NPC»)
	["ctx.npcv.innkeeper"] = {
		"Entra, entra, che fuori tira vento. C'è ancora posto vicino al fuoco.",
		"Un letto e una zuppa calda, se ti servono. Gli stivali lasciali accanto alla porta.",
	},
	["ctx.npcv.innkeeper.gruff"] = {
		"Stanza o boccale. Decidi.",
		"Il fango resta fuori. Il resto si paga prima.",
		"Pulito non è. Caldo sì. Prendere o lasciare.",
	},
	["ctx.npcv.innkeeper.jovial"] = {
		"Ah, una faccia nuova! Siediti, che la prima risata della sera è sempre la migliore.",
		"Piove, fuori? Allora qui dentro facciamo finta che sia festa.",
		"Hai l'aria di chi ha camminato parecchio. Il boccale grande, allora!",
	},
	["ctx.npcv.innkeeper.warm"] = {
		"Hai la faccia di chi non dorme da giorni. Siediti, ti porto qualcosa di caldo.",
		"Resta quanto ti serve. Qui nessuno ti mette fretta.",
	},
	["ctx.npcv.merchant"] = {
		"Guarda pure, toccare non costa niente. Rompere, un po' di più.",
		"Roba buona, appena arrivata. Se cerchi qualcosa che non vedi, chiedi.",
	},
	["ctx.npcv.merchant.gruff"] = {
		"Compri o guardi? Guardare non mi paga la cena.",
		"Il prezzo è quello. Non si tratta.",
		"Se non ti piace, la strada è lì.",
	},
	["ctx.npcv.merchant.jovial"] = {
		"{g:Benvenuto|Benvenuta}! Oggi sono in vena di generosità. Più o meno.",
		"Per te, uno sconto immaginario! Il prezzo resta quello, ma il sorriso è vero.",
	},
	["ctx.npcv.guard"] = {
		"Strada tranquilla, per ora. Tieni la lama nel fodero e tranquilla resterà.",
		"Se cerchi guai, hai sbagliato strada. Per tutto il resto, chiedi pure.",
	},
	["ctx.npcv.guard.terse"] = {
		"Circolare.",
		"Niente risse. Niente fuochi. Avanti.",
		"Ti tengo d'occhio. Niente di personale.",
	},
	["ctx.npcv.guard.formal"] = {
		"Buona giornata. Viaggiate con prudenza, e rispettate la legge di queste terre.",
		"Siete {g:il benvenuto|la benvenuta}, finché la pace di questo luogo resta intatta.",
	},
	["ctx.npcv.banker"] = {
		"Deposito o ritiro? E conta due volte, prima di andartene.",
		"Le tue cose sono al riparo, qui. Più di quanto lo sarai tu, là fuori.",
	},
	["ctx.npcv.trainer"] = {
		"Di nuovo qui? Bene. Vediamo che cosa ti ha insegnato la strada.",
		"Ogni lezione costa fatica. Quella che salti costa di più.",
	},
	["ctx.npcv.trainer.gruff"] = {
		"Ancora in piedi? Allora qualcosa hai imparato. Ascolta.",
		"Meno chiacchiere. Fammi vedere che cosa sai fare.",
	},
	["ctx.npcv.flightmaster"] = {
		"Tieni strette le cinghie e non guardare giù, almeno le prime volte.",
		"Ha mangiato da poco, è di buon umore. Sali pure.",
		"Il vento è buono, oggi. Arriverai prima di accorgertene.",
	},
	["ctx.npcv.questgiver"] = {
		"Ehi, tu! Sì, proprio tu. Hai un momento? Non ti ruberò molto tempo.",
		"Speravo che passasse qualcuno come te. Ascoltami, ti prego.",
	},
	["ctx.npcv.questgiver.formal"] = {
		"Vi ringrazio di esservi {g:fermato|fermata}. Ciò che devo chiedervi non è cosa da poco.",
		"Ascoltatemi, vi prego. Mi serve qualcuno di cui potermi fidare.",
	},
	-- saluti per ruolo, terra d'origine e mestiere
	["ctx.greet.guard"] = {
		"Buona guardia a voi. Le strade sono tranquille, stanotte?",
		"Tutto in ordine, qui? Se serve una mano, chiedete.",
	},
	["ctx.greet.leader"] = {
		"Con rispetto. Non capita spesso di stare davanti a chi porta il peso di un intero popolo.",
		"È un onore. Parlerò poco e ascolterò molto.",
	},
	["ctx.greet.enemy"] = {
		"Non capirai una parola, lo so. Ma un saluto resta un saluto.",
		"Lingue diverse, stesso fango sugli stivali. Salute.",
	},
	["ctx.greet.dwarf"] = {
		"Salute a te. Le montagne di Khaz Modan ti hanno mandato parecchio lontano.",
		"Salute! Scommetto che sai riconoscere il ferro buono a occhio.",
	},
	["ctx.greet.nightelf"] = {
		"Che la luce della luna ti accompagni lungo la strada.",
		"Salute. I boschi del nord ti hanno insegnato a camminare senza far rumore, vedo.",
	},
	["ctx.greet.gnome"] = {
		"Salute! Se mi spieghi come funziona quell'aggeggio che porti, il prossimo giro lo offro io.",
		"Salute! Se ti serve un paio di mani per reggere i pezzi, le mie sono libere.",
	},
	["ctx.greet.orc"] = {
		"Salute a te. Il sole di Durotar ti ha lasciato il suo segno, vedo.",
		"Salute. Hai il passo di chi viene da terre rosse e asciutte.",
	},
	["ctx.greet.tauren"] = {
		"Che la Madre Terra cammini al tuo fianco.",
		"Salute a te. Le pianure di Mulgore sono lontane, ma il vento è lo stesso.",
	},
	["ctx.greet.troll"] = {
		"Salute, viandante delle isole. Il mare ti ha portato fin qui.",
		"Salute. Scommetto che quest'aria ti sembra fin troppo fredda.",
	},
	["ctx.greet.forsaken"] = {
		"Salute. Non chiederò cosa hai lasciato indietro, se tu non lo chiedi a me.",
		"Salute. Le strade sono lunghe per tutti, chiunque tu sia {og:stato|stata} un tempo.",
	},
	["ctx.greet.priest"] = {
		"Una benedizione in più non guasta mai, no?",
		"Salute. Se stasera hai una parola buona in avanzo, la prendo volentieri.",
	},
	["ctx.greet.mage"] = {
		"Tieni le scintille lontane dal mio mantello, d'accordo?",
		"Salute. Ho sempre voluto chiederlo: i libri ve li portate dietro tutti?",
	},
	["ctx.greet.warrior"] = {
		"Bella lama. Spero di non vederla mai puntata dalla mia parte.",
		"Salute. Quell'acciaio ha visto parecchie mattine di lavoro, si capisce.",
	},
	["ctx.greet.rogue"] = {
		"Passi senza rumore. Te ne sei {g:accorto|accorta} solo quando ha voluto farsi notare.",
		"Tiene sempre un muro alle spalle. Abitudine del mestiere, forse.",
	},
	["ctx.greet.hunter"] = {
		"Bella bestia, quella che ti segue. Più sveglia di metà della gente che conosco.",
		"Salute. Si vede che conosci le tracce meglio delle strade.",
	},
	["ctx.greet.paladin"] = {
		"Armatura lucida, sguardo fermo. Che la tua causa sia salda quanto il tuo acciaio.",
		"Salute. Che la Luce ti tenga il passo saldo.",
	},
	["ctx.greet.druid"] = {
		"Profumi di bosco e di pioggia. Hai camminato a lungo, lontano dalle strade.",
		"Salute. Hai l'aria di chi parla più spesso con gli alberi che con le persone.",
	},
	["ctx.greet.shaman"] = {
		"Dicono che gli elementi ti ascoltino. Spero che oggi siano di buon umore.",
		"Salute. Dicono che sentiate arrivare la pioggia prima di chiunque altro. È vero?",
	},
	["ctx.greet.warlock"] = {
		"Qualcosa, nell'aria intorno, fa rizzare i peli sulle braccia. Meglio non chiedere.",
		"Un vago odore di zolfo. Certi mestieri restano addosso anche a chi sta fermo.",
	},
	-- azioni recenti
	["ctx.act.duel"] = {
		"Un duello? E sia. Ma se perdo, la colpa è del sole negli occhi.",
		"Accetto. Ma niente colpi bassi, che domani devo ancora camminare.",
	},
	["ctx.act.duel.friend"] = {
		"Un duello con te? E sia. Ci andrò piano, e tu farai finta di non accorgertene.",
		"Ah! Dimmi la posta: chi perde paga il prossimo giro.",
	},
	["ctx.act.duel.rival"] = {
		"Finalmente. Era da tempo che volevo misurarmi con te.",
		"Accetto. Niente trucchi, niente pietà; non ti aspetteresti altro.",
	},
	["ctx.act.duel.enemy"] = {
		"Un duello. Non farò finta di non averlo aspettato.",
		"Sguaina la lama. Tra noi non resta nulla che le parole possano sistemare.",
	},
	["ctx.act.duel.wary"] = {
		"Una sfida da chi non ha mai avuto la mia fiducia. Guarda le mani, non il viso.",
		"Ogni istinto dice che è una trappola. Eppure c'è la lama nella tua mano e la folla che guarda.",
	},
	["ctx.act.duel.inner"] = {
		"Una sfida lanciata così, senza rancore. Solo per vedere chi è più svelto.",
		"Il cuore accelera prima ancora che la mano trovi l'elsa.",
	},
	["ctx.act.invite"] = {
		"Un invito? Volentieri. Le strade sono più corte in compagnia.",
		"Volentieri. Ditemi dove andiamo e che cosa devo evitare di colpire.",
	},
	["ctx.act.emote"] = {
		"Un gesto rivolto proprio a te, in mezzo a tanta gente. Piccole cose che restano.",
		"Un cenno da uno sconosciuto. Non costa niente, eppure scalda.",
	},
	["ctx.act.emote.friend"] = {
		"ricambia il saluto di {other} da lontano, come si fa tra vecchi amici.",
		"risponde al gesto con un sorriso aperto, senza bisogno di parole.",
	},
	["ctx.act.trade"] = {
		"Uno scambio onesto è una piccola stretta di mano tra sconosciuti.",
		"Merce in cambio di merce. Si faceva così molto prima che qualcuno coniasse una moneta.",
	},
	["ctx.act.quest"] = {
		"Un altro incarico, un'altra promessa. Il mondo è pieno di gente che aspetta qualcuno come te.",
		"Un nome in più sulla lista di chi conta su di te. Pesa, e un po' fa anche piacere.",
	},
	["ctx.act.quest.gruff"] = {
		"Nemmeno un grazie in anticipo. Va bene così: forse arriverà a lavoro finito.",
		"Un grugnito e un ordine. Il ringraziamento, se arriva, sarà ancora più corto.",
	},
	["ctx.battle.ally"] = {
		"Non sei {og:solo|sola}! Teniamo la linea insieme!",
		"Spalla a spalla! Non mollare!",
	},
	["ctx.battle.player"] = {
		"Una persona, non una bestia. Quello che succede adesso lo ricorderai.",
		"Un volto, una voce, forse qualcuno che aspetta il suo ritorno. Non pensarci, adesso.",
	},
	["ctx.victory.ally"] = {
		"Grazie della mano. Senza di te sarebbe finita peggio.",
		"Bel lavoro, davvero. Ti devo un boccale.",
	},
	-- luoghi: ingresso
	["ctx.zone.dungeon"] = {
		"Le pareti si stringono, la luce si fa scarsa. Da qui in avanti ogni passo ha un prezzo.",
		"L'aria cambia al primo passo: più fredda, più vecchia, più attenta.",
	},
	["ctx.zone.dungeon.echo"] = {
		"lascia fuori il rumore del mondo: qui dentro resta soltanto l'eco dei passi.",
		"abbassa la voce senza volerlo, come se le pietre potessero ascoltare.",
	},
	["ctx.zone.dungeon.deep"] = {
		"Sottoterra il tempo non si conta in ore, ma in torce consumate.",
		"Più si scende, più la luce del sole sembra una diceria.",
	},
	["ctx.zone.dungeon.undead"] = {
		"Un tempo qui viveva qualcuno. Il silenzio rimasto ha ancora la forma delle loro voci.",
		"Odore di terra smossa e di stoffa marcita. Qualcuno, qui, non è rimasto dove l'avevano sepolto.",
	},
	["ctx.zone.dungeon.fire"] = {
		"L'aria brucia in gola. Chi ha costruito questo posto non pensava certo agli ospiti.",
		"Il sudore evapora prima ancora di colare. Posto delizioso per una gita.",
	},
	["ctx.zone.dungeon.name"] = {
		"{instance}. Restiamo uniti e usciamo tutti, d'accordo?",
		"Torce accese, occhi aperti. Si entra.",
	},
	["ctx.zone.dungeon.threshold"] = {
		"controlla le fibbie una a una, poi fissa il primo corridoio.",
		"si ferma sulla soglia per il tempo di un respiro, prima di lasciarsi alle spalle la luce del giorno.",
	},
	["ctx.zone.raid"] = {
		"prende posto tra decine di compagni: molti respiri, un solo battito.",
		"si unisce alla lunga colonna di acciaio e mantelli che avanza verso l'ingresso.",
	},
	["ctx.zone.raid.respect"] = {
		"Senti il peso di ciò che vi aspetta. Non è paura: è rispetto.",
		"Tante voci intorno a te, e il tuo respiro che non vuole saperne di calmarsi.",
	},
	["ctx.zone.raid.dragon"] = {
		"Ali enormi, da qualche parte nel buio. Il calore arriva prima del ruggito.",
		"Scaglie rimaste sulla roccia, larghe come scudi. Meglio non chiedersi da quanto.",
	},
	["ctx.zone.raid.count"] = {
		"Contatevi. Voglio sentire tutti i nomi anche all'uscita.",
		"Pozioni, bende, nervi saldi. Se manca qualcosa, ditelo adesso.",
	},
	["ctx.zone.bg"] = {
		"In posizione. Niente eroi solitari.",
		"Occhi aperti, voce alta. Segnalate tutto.",
	},
	["ctx.zone.bg.rules"] = {
		"Bandiere, corni, grida. Qui anche la guerra ha le sue regole.",
		"Si combatte per una bandiera. A pensarci bene, è sempre stato così.",
	},
	["ctx.zone.bg.name"] = {
		"stringe le cinghie e guarda il campo di {instance}.",
		"si aggiusta l'elmo e fissa la linea avversaria, lontana.",
	},
	["ctx.zone.bg.horn"] = {
		"sente un corno lontano e stringe l'arma.",
		"guarda le bandiere schioccare nel vento, dall'altra parte del campo.",
	},
	["ctx.zone.arena"] = {
		"Sabbia, spalti, nessuna via d'uscita. Solo la prossima mossa.",
		"Gli spalti urlano, ma arrivano ovattati. Ci sei tu, e chi hai davanti.",
	},
	["ctx.zone.arena.few"] = {
		"Pochi contro pochi. Nessuna scusa.",
		"Pronti. Si comincia.",
	},
	["ctx.zone.arena.sand"] = {
		"saggia la sabbia con la punta dello stivale.",
		"scioglie le spalle mentre gli spalti si fanno rumorosi.",
	},
	["ctx.zone.hostile"] = {
		"Terre che non ti vogliono. Cammina come se avessi tutto il diritto di essere qui.",
		"Ogni sguardo che incroci potrebbe essere una domanda. Non dare risposte.",
	},
	["ctx.zone.hostile.hood"] = {
		"abbassa il cappuccio sugli occhi: qui le sentinelle portano altri colori.",
		"lascia la strada maestra per un sentiero più stretto, tra i rovi.",
	},
	["ctx.zone.contested"] = {
		"Terra di nessuno, o di tutti. Che di solito è peggio.",
		"Qui le bandiere cambiano più spesso delle stagioni.",
	},
	["ctx.zone.capital.friendly"] = {
		"Mura amiche, voci conosciute. Per un po' puoi abbassare la guardia.",
		"Il vociare dei mercati, l'odore del pane. Certe cose ti aspettano senza saperlo.",
	},
	["ctx.zone.capital.bed"] = {
		"Finalmente un letto vero, e un pasto che non ho dovuto cacciarmi da {g:solo|sola}.",
		"Prima un bagno, poi la cena, poi che nessuno mi svegli.",
	},
	["ctx.zone.capital.enemy"] = {
		"Il cuore del nemico batte tutto intorno a te. Non fargli sentire il tuo.",
		"Mura che hai visto solo sulle mappe. Da vicino sono più alte, e ti guardano.",
	},
	["ctx.zone.capital.banners"] = {
		"cammina sotto bandiere straniere, e si sente {g:un intruso|un'intrusa} a ogni passo.",
		"abbassa lo sguardo al passaggio di una pattuglia, contando i passi fino al vicolo più vicino.",
	},
	["ctx.zone.capital.enemy.guards"] = {
		"Ogni guardia che non ti ferma è una piccola vittoria. Non contarle ad alta voce.",
		"Respira piano. Qui anche i bambini riconoscono uno straniero.",
	},
	["ctx.zone.sanctuary"] = {
		"Qui le armi riposano. Una tregua che nessuno ha firmato, eppure tutti rispettano.",
		"Qui perfino i nemici abbassano la voce. Strano, quanto poco basti.",
	},
	["ctx.zone.sacred"] = {
		"rallenta il passo senza accorgersene: qui c'è una quiete che non dipende dal vento.",
		"si scopre il capo senza che nessuno lo chieda, come sulla soglia di una casa altrui.",
	},
	["ctx.zone.neutral"] = {
		"Una città dove tutti sono benvenuti, purché paghino. Onesta, a modo suo.",
		"Qui conta il colore delle monete, non quello delle bandiere.",
	},
	["ctx.zone.port"] = {
		"Odore di sale e di corde bagnate. Da qui si salpa verso posti che non hai ancora immaginato.",
		"Gabbiani, botti, marinai che imprecano in tre lingue. Prima o poi, da qui passa il mondo intero.",
	},
	["ctx.zone.rest"] = {
		"Un fuoco acceso, una sedia libera. Il cammino può aspettare fino a domani.",
		"Il tintinnio dei boccali, una risata dal fondo della sala. Qui nessuno ti chiede niente.",
	},
	["ctx.zone.rest.cloak"] = {
		"si scuote di dosso la polvere della strada e cerca con gli occhi una panca libera.",
		"appende il mantello vicino al fuoco e lascia che il tepore faccia il resto.",
	},
	-- luoghi: battaglia e vittoria
	["ctx.battle.bg"] = {
		"Avanti, insieme!",
		"Spingete, non fermatevi!",
	},
	["ctx.battle.bg.cover"] = {
		"Copritemi!",
		"Serve una mano qui!",
	},
	["ctx.battle.arena"] = {
		"Adesso. Senza esitare!",
		"Il primo errore è loro. Avanti!",
	},
	["ctx.battle.tank"] = {
		"Guardate me, non loro!",
		"Dietro di me! Li tengo io!",
	},
	["ctx.battle.healer"] = {
		"Conta i respiri dei tuoi compagni. Nessuno cade, finché resti in piedi tu.",
		"Una ferita qui, una là. Le mani sanno già dove andare.",
	},
	["ctx.battle.hostile"] = {
		"Lontano da casa. E loro lo sanno.",
		"Ogni sentiero, qui, lavora per loro. Non per te.",
	},
	["ctx.victory.bg"] = {
		"Tenuto! Al prossimo.",
		"Ottimo! Restiamo compatti.",
	},
	["ctx.victory.arena"] = {
		"Ben giocato. Il prossimo sarà più duro.",
		"Fatto. Un sorso d'acqua, e di nuovo.",
	},
	["ctx.victory.dungeon"] = {
		"Un passo più in fondo. Nessuno indietro.",
		"Un corridoio in meno. Le gambe protestano, ma reggono.",
	},
	["ctx.victory.raid"] = {
		"Un altro passo. La sala davanti è ancora lunga.",
		"Uno in meno. Il fiato tienilo per quello che viene dopo.",
	},
	-- fine di uno scontro con un boss
	["ctx.boss.win"] = {
		"{encounter} è a terra! Respirate, ve lo siete guadagnato.",
		"Giù! Tutti interi? Fatevi sentire!",
	},
	["ctx.boss.win.hands"] = {
		"È finita. Le mani tremano solo adesso.",
		"Il cuore ci mette un po' a capire che può rallentare.",
	},
	["ctx.boss.win.raid"] = {
		"resta in silenzio un istante: il silenzio di chi ha resistito insieme agli altri.",
		"resta immobile mentre l'esultanza dei compagni rimbomba sotto la volta.",
	},
	["ctx.boss.win.still"] = {
		"abbassa l'arma solo quando nella sala non si muove più nulla.",
		"guarda {encounter} a terra e lascia finalmente andare il fiato.",
	},
	["ctx.boss.wipe"] = {
		"Non stavolta. Ci si rialza, si capisce l'errore, si torna.",
		"Si sbaglia, si impara. Brucia lo stesso, ma si impara.",
	},
	["ctx.boss.wipe.again"] = {
		"Va bene, va bene. Di nuovo, e con più calma.",
		"Niente panico. Rifacciamo il punto e riproviamo.",
	},
	["ctx.boss.wipe.still"] = {
		"fissa il punto in cui tutto è andato storto, come per impararlo a memoria.",
		"si passa una mano sul viso mentre il silenzio torna a riempire la sala.",
	},
	["faction.alliance.npc_meet.01"] = {
		"Una guardia dell'Alleanza. Posto diverso, armatura diversa, lo stesso sguardo negli occhi: dei nostri, finché non si dimostra il contrario.",
		"Da qualunque popolo venga questa guardia, i suoi occhi mi fanno il cenno che conosco: la cortesia rapida e stanca della nostra parte.",
	},
	["faction.alliance.npc_meet.02"] = {
		"Grifone o ippogrifo, non sono {g:schizzinoso|schizzinosa}. Basta che abbia mangiato da poco.",
		"Qualunque cosa abbia le ali e un buon carattere. Il carattere lo pago a parte.",
	},
	["faction.alliance.other_action.01"] = {
		"Un duello fra alleati? D'accordo. Meglio che i punti deboli ce li scopriamo noi, prima che lo faccia l'Orda.",
		"Accetto. Ammaccami adesso, così le battaglie vere mi troveranno più {g:duro|dura} da ammaccare.",
	},
	["faction.horde.npc_meet.01"] = {
		"Orco, tauren, troll o Reietto, una guardia dell'Orda mi guarda sempre allo stesso modo: dei nostri, quindi niente scherzi.",
		"Lo sguardo della guardia mi passa sopra e va oltre. Dalla nostra parte, è il benvenuto più caloroso che una guardia sappia dare.",
	},
	["faction.horde.npc_meet.02"] = {
		"Viverna o pipistrello, per me è uguale. Tanto mi terrò con tutte e due le mani.",
		"Qualunque cosa voli oggi, a lei un carattere tranquillo e alle mie mani una presa salda.",
	},
	["faction.horde.other_action.01"] = {
		"Un invito? Bene. L'Orda non è mai stata fatta per camminare da sola.",
		"Ci sto. Piccola quanto vuoi, è pur sempre una banda da guerra dell'Orda.",
	},
	["faction.alliance.npc_meet.w02.01"] = {
		"Un locandiere dell'Alleanza. Qualunque sia l'accento, il benvenuto suona uguale: siediti, mangia, pagherai dopo.",
		"Umano, nano, gnomo o elfo, un oste dell'Alleanza ha sempre la stessa regola: niente risse al chiuso, e via gli stivali dal tavolo.",
		"Un tetto amico sotto una bandiera amica. Dopo la strada, vale più del letto.",
	},
	["faction.alliance.other_action.w02.01"] = {
		"Un invito da qualcuno dei nostri? Volentieri. Le strade sono lunghe, e l'Alleanza le percorre meglio insieme.",
		"Felice di unirmi. Insieme arriveremo più lontano che ognuno per conto suo.",
	},
	["faction.horde.npc_meet.w02.01"] = {
		"Un mercante dell'Orda. Contrattare con uno dei tuoi è metà del divertimento e nessun rischio.",
		"Merci da Orgrimmar, Thunder Bluff, Undercity... l'Orda commercia come combatte: tutti insieme, e un po' a voce alta.",
		"Le monete passano di mano in mano e restano nell'Orda. Un affare che mi sta bene.",
	},
	["faction.horde.other_action.w02.01"] = {
		"Un duello fra compagni. Bene. Meglio un livido da un amico che una sorpresa dall'Alleanza.",
		"Un duello amichevole? Bene. Teniamoci in esercizio adesso, e dopo l'Alleanza troverà pane per i suoi denti.",
	},
	["encounter_end.w04.001"] = {
		"Fatta, con {encounter}. Qualcuno guardi se per terra luccica qualcosa.",
		"Con {encounter} abbiamo chiuso. Nessuno tocchi niente finché non abbiamo ripreso fiato.",
	},
	["encounter_end.w04.002"] = {
		"Tutti a terra, e di nuovo silenzio. In piedi. Contiamoci. Ragioniamo.",
		"A terra, tutti quanti. L'orgoglio fa più male del resto. Si riprova.",
	},
	["faction.alliance.npc_meet.w10.001"] = {
		"Il registro sul banco: lo scarabocchio pesante di un nano, la calligrafia minuta e ordinata di uno gnomo, la grafia lunga e svolazzante di un elfo. L'Alleanza, firmata a inchiostro.",
		"Scorri il registro di qualunque locanda dell'Alleanza e troverai quattro popoli che dormono sotto lo stesso tetto e si lamentano dello stesso spiffero.",
		"Una locanda, quattro modi di russare dietro le pareti. Qualcuno l'ha chiamato il coro più sincero dell'Alleanza.",
	},
	["faction.alliance.npc_meet.w10.002"] = {
		"Una stanza, un pasto caldo e le notizie dai fronti, nell'ordine in cui arrivano.",
		"Novità da Ashenvale o dall'Arathi? Le notizie le prendo con lo stufato, e prima lo stufato.",
		"Di che si parla tra i soldati? Chi vince, chi perde, chi deve da bere a chi?",
	},
	["faction.alliance.npc_meet.w10.003"] = {
		"Una locanda kaldorei che dà da bere ai viaggiatori di tutta l'Alleanza. Diecimila anni di storia, e noi a chiedere altro pane.",
		"Chi sta al banco si muove senza un rumore e ricorda ogni ordinazione. Accanto a {other}, umani, nani e gnomi sembrano tutti un po' chiassosi.",
	},
	["faction.alliance.npc_meet.w10.004"] = {
		"Una locanda gnomesca! Allora le spine funzionano, il camino tira e c'è un congegno per ogni cosa. Quello a che serve?",
		"Qualcosa di caldo, grazie, e non spiegarmi come funziona il forno. Vorrei dormire sonni tranquilli.",
	},
	["faction.alliance.npc_meet.w10.005"] = {
		"Un grugnito, una chiave, una scodella spinta sul banco. Gli osti burberi sono uguali in ogni città dell'Alleanza, e mi fido di loro più che di quelli allegri.",
		"Niente benvenuto, niente chiacchiere, solo il conto. I soldati dell'Alleanza sono stati trattati peggio dai loro stessi generali.",
	},
	["faction.alliance.npc_meet.w10.006"] = {
		"Molle gnomesche, acciaio dei nani, cuoio degli elfi, pane umano. Lo scaffale di un mercante dell'Alleanza è una mappa di chi siamo.",
		"Ogni cassa su questi scaffali ha attraversato mezza Alleanza per arrivare qui: in tram, in nave, in grifone. Con prezzi in proporzione, s'intende.",
		"Razioni da Stormwind, corde da Ironforge, frecce impennate a Darnassus. Chi dice che l'Alleanza non va d'accordo su niente qui non ha mai fatto la spesa.",
	},
	["faction.alliance.npc_meet.w10.007"] = {
		"Questo è il prezzo dell'Alleanza o il prezzo dei goblin? Non riesco mai a capirlo, e sospetto che sia proprio questo il punto.",
		"Uno sconto per chi combatte? No? Valeva la pena chiedere. L'Alleanza ci paga in ringraziamenti, e coi ringraziamenti non ci compri una corda.",
	},
	["faction.alliance.npc_meet.w10.008"] = {
		"Un banco gnomesco con ogni articolo etichettato in letterine ordinate, prezzo compreso. L'Alleanza non ha mai avuto contabili migliori del popolo per cui non è riuscita a salvare una città.",
		"Tutto su questo banco ha un cartellino, e certi cartellini hanno un cartellino. Gli gnomi hanno perso Gnomeregan ma non i loro registri; so bene che cosa avrei salvato anch'io.",
	},
	["faction.alliance.npc_meet.w10.009"] = {
		"Turno tranquillo? Bene. Che resti noioso. La noia è proprio quello per cui noialtri combattiamo là fuori.",
		"Tutto a posto sulle mura? Allora fai il lavoro più difficile dell'Alleanza: niente, alla perfezione, per ore.",
		"Niente da segnalare? No? Allora l'Alleanza sta vincendo, almeno su questo tratto di muro.",
	},
	["faction.alliance.npc_meet.w10.010"] = {
		"Una guardia dei nani, lontana dalla montagna. Dovunque l'Alleanza alzi un muro, c'è un nano che ha già bussato sulla malta e borbottato.",
		"Una guardia bassa, larga, corazzata fino alle sopracciglia e decisa a non muoversi. Se l'Alleanza avesse uno stemma per la fermezza, sopra ci starebbe lei.",
	},
	["faction.alliance.npc_meet.w10.011"] = {
		"Gli occhi di una Sentinella su di me, il tempo esatto di decidere. Poi un cenno. Alleati, dunque: gli elfi non sprecano un secondo sguardo.",
		"La guardia elfica mi ha visto molto prima che io vedessi lei. Tra i popoli dell'Alleanza nessuno fa la guardia come loro.",
	},
	["faction.alliance.npc_meet.w10.012"] = {
		"Colori dell'Orda su quella guardia. Tengo le mani in vista e i piedi pronti a muoversi.",
		"Una guardia dell'Orda, e io bene in vista. Le parole non servirebbero: non abbiamo nemmeno una lingua in comune.",
	},
	["faction.alliance.npc_meet.w10.013"] = {
		"ricambia il cenno della guardia: il cenno breve e senza cerimonie di due alleati che non sapranno mai come si chiama l'altro.",
		"rivolge alla guardia un cenno da alleati, e ne riceve uno in cambio, breve e senza storie.",
	},
	["faction.alliance.npc_meet.w10.014"] = {
		"Da lassù le terre dell'Alleanza sembrano toppe su un mantello, con quelle dell'Orda in mezzo. Alla bestia non importa di chi sia la toppa che sorvola.",
		"Le rotte di volo sono la vera mappa dell'Alleanza: ogni posatoio un amico, ogni vuoto tra l'uno e l'altro il paese di qualcun altro.",
		"Un altro posatoio, un'altra bestia stanca, un altro custode che ha visto alleati di ogni popolo diventare verdi in faccia.",
	},
	["faction.alliance.npc_meet.w10.015"] = {
		"Un ippogrifo, allora. Gli elfi giurano che è più mansueto di un grifone; i nani giurano il contrario. Io imprecherò contro quello che scalcia.",
		"Posatoio elfico, bestia elfica. Capisce la lingua comune, o mi limito a sorriderle?",
	},
	["faction.alliance.npc_meet.w10.016"] = {
		"Da anni i maestri dell'Alleanza si rubano qualcosa a vicenda: un esercizio umano, la pazienza di un nano, un vecchio trucco elfico. Prenderò tutto quello che è finito in questa lezione.",
		"In ogni lezione dell'Alleanza c'è qualcosa che un popolo ha imparato da un altro. Nessuno lo ammette, e tutti ci guadagnano.",
	},
	["faction.alliance.npc_meet.w10.017"] = {
		"Insegnami quel che funziona contro l'Orda, e poi quel che funziona contro tutto il resto.",
		"Tutto quello che hai. L'Orda non aspetta, e nemmeno i morti lassù al nord.",
	},
	["faction.alliance.npc_meet.w10.018"] = {
		"Un altro alleato che chiede una mano. I veri trattati dell'Alleanza si scrivono così: un favore alla volta, tra persone che un re non lo incontreranno mai.",
		"I patti li firmano i re. Il resto dell'Alleanza lo tengono insieme commissioni come questa, fatte bene da sconosciuti.",
		"Qualcuno della nostra parte ha bisogno d'aiuto. Basta questo; i dettagli sono solo indicazioni stradali.",
	},
	["faction.alliance.npc_meet.w10.019"] = {
		"Se aiuta la nostra parte, ci sto. Se aiuta solo te, ci sto lo stesso, ma dimmi quale delle due.",
		"Guai? Bene. Cioè, non bene. Cioè: dimmi dove, e vediamo cosa può farci l'Alleanza.",
	},
	["faction.alliance.npc_meet.w10.020"] = {
		"Monete coniate dai nani, contate dagli gnomi, spese dagli umani e guardate dagli elfi con educato stupore. Tutta l'economia dell'Alleanza in un solo caveau.",
		"Ogni banca dell'Alleanza custodisce tesori di quattro popoli, e ognuno di quei popoli pensa che gli altri contino male.",
		"Risparmi chiusi dietro serrature dei nani, annotati da una mano gnomesca. Se mai l'Alleanza cadesse, il caveau sarebbe l'ultima cosa a restare in piedi.",
	},
	["faction.alliance.npc_meet.w10.021"] = {
		"Gente comune dell'Alleanza alle prese con la sua giornata: pane da comprare, un bambino da sgridare, un tetto da aggiustare. Ecco a cosa servono tutte le bandiere.",
		"Qui nessuno è un eroe e nessuno vuole esserlo. Fare in modo che resti così è quasi tutto il lavoro dei soldati dell'Alleanza.",
	},
	["faction.alliance.npc_meet.w10.022"] = {
		"Uno dei capi dell'Alleanza, così vicino da sentirne il respiro. Tutti i discorsi che avevo preparato, e non me ne resta una parola.",
		"Chi mette il sigillo su metà degli ordini dell'Alleanza, proprio lì davanti. Più alto della leggenda, o più basso: è difficile dirlo con le ginocchia che tremano.",
	},
	["faction.alliance.other_action.w10.001"] = {
		"Uno scambio tra alleati. Peso giusto, niente trucchi: i trucchi li lasciamo ai goblin.",
		"Le monete restano nell'Alleanza, e la buona volontà pure. Scambio onesto.",
		"Affare fatto. Se va male, daremo la colpa ai goblin, come vuole la tradizione.",
	},
	["faction.alliance.other_action.w10.002"] = {
		"Qualcuno dell'Orda mi fa un gesto. Senza una lingua in comune, un inchino e un insulto si somigliano in modo preoccupante.",
		"Un segno verso di me dalla parte dell'Orda. Saluto o sfida? Nell'Alleanza nessuno mi ha mai insegnato a leggere le loro mani.",
		"Un gesto dall'altra parte. Rispondo con un cenno, piano, come si fa con un orso che non ha ancora deciso.",
	},
	["faction.alliance.other_action.w10.003"] = {
		"ricambia il gesto di {other} con il calore spontaneo di alleati che nessuno si è mai preso la briga di presentare.",
		"risponde al gesto allo stesso modo: tra alleati, senza bisogno di nomi.",
	},
	["faction.alliance.other_action.w10.004"] = {
		"Un'altra commissione per l'Alleanza. I re firmano i trattati; gente come me sbriga le commissioni che li tengono in piedi.",
		"Un altro compito sotto la nostra bandiera. Piccolo, probabilmente. L'Alleanza è fatta soprattutto di compiti piccoli svolti da chi non era obbligato.",
		"Una richiesta da uno dei nostri. La farò come si deve: magari da questo dipende ciò che qualcuno pensa di tutta l'Alleanza.",
	},
	["faction.alliance.other_action.w10.005"] = {
		"Un duello tra amici dell'Alleanza. Chi perde porta lo zaino di chi vince fino al prossimo accampamento.",
		"D'accordo, ma vacci piano. L'Orda vorrà quel che resta di me, più tardi.",
	},
	["faction.horde.npc_meet.w10.001"] = {
		"Tieni gli occhi aperti. L'Alleanza non è l'unica cosa che passa un confine senza invito.",
		"Tieni duro. Metà dell'Orda dorme più tranquilla grazie a chi sta dove stai tu.",
	},
	["faction.horde.npc_meet.w10.002"] = {
		"Una guardia dell'Orda, lancia piantata a terra, occhi sulla strada. Qualunque sia il popolo, la posa è la stessa: l'Orda l'ha insegnata a tutti.",
		"Il cenno della guardia è secco e completo. Nell'Orda vale una conversazione intera.",
	},
	["faction.horde.npc_meet.w10.003"] = {
		"Sì, sì, sono dell'Orda. Se mi fissi ancora più forte, ti si consumano gli occhi.",
		"Stessa parte. Tieni il cipiglio per chi arriverà dalla strada.",
	},
	["faction.horde.npc_meet.w10.004"] = {
		"Una guardia dell'Alleanza, e un lungo sguardo attraverso la distanza fra noi. Nessuno dei due è qui per ricominciare la guerra. Non oggi.",
		"Acciaio coi colori dell'Alleanza, e occhi che sanno già da che parte sto. Tiro dritto; non serve aggiungere altro.",
	},
	["faction.horde.npc_meet.w10.005"] = {
		"Calma. Sono solo di passaggio, e il mio caratteraccio pure.",
		"Non serve la mano sull'elsa. Se l'Orda volesse questo posto, non manderebbe me da {g:solo|sola}.",
	},
	["faction.horde.npc_meet.w10.006"] = {
		"Le strade del cielo dell'Orda vanno dalle viverne di Orgrimmar ai pipistrelli di Undercity. Chi tiene le bestie nutrite tiene l'Orda tutta intera.",
		"Un maestro di volo dell'Orda smista i passeggeri con un'occhiata. Ogni messaggio, ogni corriere ferito, ogni ordine urgente passa per mani come queste.",
	},
	["faction.horde.npc_meet.w10.007"] = {
		"La bestia più veloce che hai. Da qualche parte all'Orda serve un paio di mani in più, e sono le mie.",
		"Portami al prossimo avamposto dell'Orda, qualunque sia. Il nome lo imparo in volo.",
	},
	["faction.horde.npc_meet.w10.008"] = {
		"Merce buona dell'Orda? Allora pago un prezzo dell'Orda: giusto, e senza discorsi.",
		"Fammi vedere quello che tiene un soldato in strada. Il resto può restare sullo scaffale.",
		"Monete per la merce, merce per la strada, strada per l'Orda. Teniamo la catena corta.",
	},
	["faction.horde.npc_meet.w10.009"] = {
		"Perline troll accanto al cuoio tauren accanto al filo dei Reietti. Lo scaffale di un mercante dell'Orda è il patto in miniatura.",
		"Il mercante dà un prezzo a tutto nella stessa moneta, chiunque l'abbia fatto. Nell'Orda, l'uguaglianza ha questa faccia.",
	},
	["faction.horde.npc_meet.w10.010"] = {
		"Una locanda dell'Orda: il focolare è di tutti, le panche sono spaiate, e accanto al fuoco c'è sempre qualcuno che ripara qualcosa.",
		"Qualunque popolo tenga questa locanda, la regola è la stessa: chi porta i colori dell'Orda ha un posto vicino al fuoco.",
		"Ogni locandiere dell'Orda sembra sapere quali tazze vanno bene con le zanne, quali sgabelli reggono un tauren e quale angolo preferiscono i Reietti. L'ospitalità è un mestiere, e loro l'hanno imparata quattro volte.",
	},
	["faction.horde.npc_meet.w10.011"] = {
		"Qualcosa di caldo e qualcosa di forte, oste. L'Orda marcia con tutte e due.",
		"Un letto, una scodella, e notizie dal fronte, se ne hai. In quest'ordine o in un altro.",
	},
	["faction.horde.npc_meet.w10.012"] = {
		"In ogni locanda dell'Orda c'è un angolo dove siedono i vecchi soldati. Lì si impara più storia dell'Orda che da qualunque capotribù.",
		"L'oste versa senza chiedermi da dove vengo. Nell'Orda, i miei colori hanno già risposto.",
	},
	["faction.horde.npc_meet.w10.013"] = {
		"Un maestro dell'Orda. Quello che imparo qui lo userò per gente che non è del mio popolo ma è dalla mia parte. Mi sembra ancora una cosa nuova.",
		"Ogni abilità insegnata in una sala dell'Orda è un po' di forza in più per il patto. Il maestro sembra saperlo, e insegna di conseguenza.",
	},
	["faction.horde.npc_meet.w10.014"] = {
		"Insegnami qualcosa che l'Alleanza non si aspetta.",
		"Ti ascolto. L'Orda mi vuole più {g:affilato|affilata}, e io pure.",
	},
	["faction.horde.npc_meet.w10.015"] = {
		"Oro in una cassaforte dell'Orda. Le mie cose adesso dormono sotto lo stesso tetto di quelle di mezza Orda. Anche così ci si sente parte di qualcosa.",
		"Il banchiere conta senza alzare gli occhi. Qualunque guerra combatta l'Orda, qualcuno deve tenere in ordine i registri.",
	},
	["faction.horde.npc_meet.w10.016"] = {
		"Se serve all'Orda, ti ascolto. Se serve solo a te, ti ascolto lo stesso, ma il prossimo giro lo offri tu.",
		"Di che cosa ha bisogno l'Orda? Dillo chiaro e me ne faccio carico.",
		"Un altro lavoro per l'Orda? Bene. I soldati con le mani in mano attaccano briga; quelli occupati la chiudono.",
	},
	["faction.horde.npc_meet.w10.017"] = {
		"Qualcuno dell'Orda ha bisogno d'aiuto e lo chiede senza cerimonie. Questo di noi mi piace: nessuno supplica, nessuno viene respinto.",
		"Un avamposto dell'Orda ha sempre più guai che braccia. {other} ha appena trovato un paio di braccia libere.",
	},
	["faction.horde.npc_meet.w10.018"] = {
		"Thrall. Un Capoguerra cresciuto fra i nemici, che ha scelto comunque la pace ovunque potesse trovarla. Davanti a lui l'Orda sta in piedi in un altro modo; anch'io.",
		"Il Capoguerra in persona. Orchi, tauren, troll e Reietti rispondono tutti a quest'unica voce. Deve pesare più di qualunque martello.",
		"Thrall, figlio di Durotan. Porta il Doomhammer, e con esso tutti e quattro i popoli dell'Orda. Faccio economia di parole.",
	},
	["faction.horde.npc_meet.w10.019"] = {
		"Cairne Bloodhoof. Il più vecchio amico dell'Orda a Kalimdor, e la sua voce più calma. Davanti a lui mi accorgo di non avere niente di urgente da dire.",
		"Il capo supremo dei tauren. Quando l'Orda arrivò su queste coste, fu il suo popolo a tenderle la mano. L'Orda non l'ha mai dimenticato.",
	},
	["faction.horde.npc_meet.w10.020"] = {
		"Vol'jin. Il cacciatore d'ombre dei Darkspear, che ha mantenuto il giuramento fatto da suo padre al Capoguerra. Pochi nell'Orda onorano un debito tanto a lungo.",
		"Vol'jin dei Darkspear. Silenzioso, attento, difficile da leggere. L'Orda è fortunata ad averlo dalla sua, e lo sa.",
	},
	["faction.horde.npc_meet.w10.021"] = {
		"Sylvanas Windrunner. L'alleata più scomoda dell'Orda, e forse la più determinata. Qualunque cosa voglia, la vuole con tutta sé stessa.",
		"La Regina Banshee. Il Capoguerra ha accolto il suo popolo; lei ha accolto la protezione del Capoguerra. Nessuno sa bene chi dei due abbia fatto l'affare migliore.",
		"Lady Sylvanas. Fredda, tagliente, impossibile da ignorare. L'Orda la tiene vicina come si tiene una lama di cui non ci si fida fino in fondo: a portata di mano, col filo rivolto altrove.",
	},
	["faction.horde.npc_meet.w10.022"] = {
		"si scosta per lasciar passare uno dei lavoratori dell'Orda sotto un carico enorme, e risponde con un cenno al suo grugnito di ringraziamento.",
		"risponde al cenno stanco di uno dei lavoratori dell'Orda, gente che non vede mai un campo di battaglia e li rifornisce tutti.",
	},
	["faction.horde.npc_meet.w10.023"] = {
		"Una faccia allegra sotto i colori dell'Orda. Il patto ha giorni duri; qualcuno deve ricordarsi che ne ha anche di buoni.",
		"{other} sorride come se l'Orda avesse appena vinto qualcosa. Forse è così, da qualche parte. Il sorriso me lo prendo comunque.",
	},
	["faction.horde.other_action.w10.001"] = {
		"Una banda da guerra, allora. L'Orda è più forte quando i suoi popoli camminano insieme, e io pure.",
		"Vengo. È con bande piccole come questa che l'Orda si è rimessa in piedi, uno scontro dopo l'altro.",
	},
	["faction.horde.other_action.w10.002"] = {
		"Uno scambio fra alleati. Pesi giusti, niente trucchi: quelli li teniamo per l'Alleanza.",
		"Scambiamo. Quello che l'Orda non fornisce, ce lo forniamo a vicenda.",
	},
	["faction.horde.other_action.w10.003"] = {
		"Anche a te. Un saluto fra gente dell'Orda non va mai sprecato.",
		"Ah. Che piacere, sotto gli stessi colori.",
	},
	["faction.horde.other_action.w10.004"] = {
		"risponde al gesto portando il pugno chiuso al petto, il saluto che tutti i popoli dell'Orda hanno in comune.",
		"ricambia il saluto con un breve cenno e la mano alzata, da Orda a Orda.",
	},
	["faction.horde.other_action.w10.005"] = {
		"Incarico preso. Prima o poi renderà l'Orda un po' più forte, o un po' meno affamata.",
		"Un'altra commissione. L'Orda è stata costruita con commissioni come questa; aggiungo la mia al mucchio.",
	},
	["faction.horde.other_action.w10.006"] = {
		"Vuoi un incontro? Bene. Due alleati che si scambiano colpi, e l'Orda ne esce più affilata.",
		"Volentieri. Che si vinca o si perda, al fuoco torniamo insieme.",
	},
	["faction.horde.other_action.w10.007"] = {
		"La sfida di una rivalità, sotto la stessa bandiera. Combatterò lealmente e vincerò lo stesso.",
		"Ancora tu. Va bene. Stessa bandiera o no, era un pezzo che lo aspettavo.",
	},
	["npc_meet.w14.guide.001"] = {
		"Mettiti dove posso vederti. Insegno meglio quando ti guardo le mani.",
		"Avvicinati. Metà dell'insegnare è guardare, e da laggiù non ti vedo bene.",
		"Davanti a me, non di lato. Devo accorgermi di cosa sbagli prima che te ne accorga tu.",
	},
	["npc_meet.w14.guide.002"] = {
		"Chiedimi quello che vuoi. Magari non rispondo, ma mi godrò lo spettacolo mentre ci arrivi da {g:solo|sola}.",
		"Le domande sono gradite. Le risposte costano fatica, e la fatica tocca a te.",
		"Gli allievi curiosi sono i miei preferiti. Sfiancanti, certo, ma restano i preferiti.",
	},
	["npc_meet.w14.guide.003"] = {
		"Sbaglia qui, davanti a me. Altrove gli errori si pagano molto più cari.",
		"Preferisco vederti sbagliare dieci volte qui che una sola dove conta davvero.",
		"Inciampa pure. Questo angolo di mondo serve proprio a questo.",
	},
	["npc_meet.w14.guide.004"] = {
		"Insegnare non stanca mai. Ogni allievo s'inceppa in un punto un po' diverso.",
		"Da ogni allievo imparo qualcosa. Di solito, la pazienza.",
		"Insegnare non perdona: una cosa che devi spiegare non la puoi fingere.",
	},
	["npc_meet.w14.guide.005"] = {
		"Dimmi cosa cerchi, e io ti dirò se sei {g:pronto|pronta}.",
		"Cosa vuoi imparare? Dillo, e vediamo se le tue mani sono d'accordo con le tue ambizioni.",
		"Allora. Che cosa vuoi imparare? Dillo ad alta voce: aiuta.",
	},
	["npc_meet.w14.guide.006"] = {
		"Sapere una cosa e farla sono due bestie diverse. Io ti insegno la prima; la seconda è affar tuo.",
		"Posso mostrarti come si fa. L'esercizio, però, nessuno può vendertelo.",
		"La lezione dura un attimo. Farla tua richiede il tempo che richiede.",
	},
	["npc_meet.w14.guide.007"] = {
		"Quello che so mi è stato consegnato, e io lo consegno a te. Tutto qui: è un patto molto più vecchio di me.",
		"Qualcuno, con pazienza, me l'ha insegnato tempo fa. Il minimo è passarti anche quella, insieme al resto.",
		"Quello che insegno non è di nessuno. Lo custodisco soltanto per chi verrà a chiederlo.",
	},
	["npc_meet.w14.guide.008"] = {
		"Senza fretta. Una lezione inghiottita in un boccone torna su nel momento peggiore.",
		"Con calma. Mastica bene. Quello che s'impara di corsa non si digerisce.",
		"A piccoli morsi. Ho visto troppi allievi strozzarsi a ingoiarla tutta insieme.",
	},
	["npc_meet.w14.guide.009"] = {
		"Le lezioni si pagano, mi spiace. L'ignoranza è gratis, ma guarda dove porta la gente.",
		"Sì, c'è un compenso. Consideralo il prezzo degli errori che non farai.",
		"Ogni moneta spesa qui la riguadagni evitando qualche sciocchezza.",
	},
	["npc_meet.w14.guide.010"] = {
		"Prima di guardare cosa fanno, guardo come stanno in piedi. Da come uno aspetta si capiscono molte cose.",
		"Anche il modo in cui ti sei {g:avvicinato|avvicinata} mi ha detto qualcosa. Niente paura: quasi tutte cose buone.",
	},
	["npc_meet.w14.guide.011"] = {
		"Gli allievi vanno e vengono. Per uno che fa sul serio, un posto c'è sempre.",
		"In tanti vogliono imparare. Molti meno vogliono esercitarsi. Tu da che parte stai?",
		"Non m'importa quanto impari in fretta. M'importa che tu non molli.",
	},
	["npc_meet.w14.guide.012"] = {
		"Oltre tutto l'esercizio c'è un momento in cui la cosa ti viene da sé. Quel momento non posso dartelo: solo la strada per arrivarci.",
		"La maestria non è un dono da passare di mano. È un'abitudine che si costruisce, e io ti mostro dove posare la prima pietra.",
	},
	["npc_meet.w14.guide.013"] = {
		"Se dimentichi qualcosa, vieni a chiedere. Fingere di ricordare costa molto di più.",
		"Chiedere due volte non è una vergogna. Tirare a indovinare di corsa, sì.",
		"Scrivitelo, se serve. La memoria è un magazzino scadente per una testa piena di cose.",
	},
	["npc_meet.w14.guide.014"] = {
		"Farsi guardare da chi ne sa di più: l'agitazione più vecchia del mondo.",
		"Buffo: basta lo sguardo di un maestro, e le mani si scordano quel che sapevano un attimo prima.",
		"Il silenzio di chi insegna è peggio di qualsiasi rimprovero. Preferirei sentirmelo dire.",
	},
	["npc_meet.w14.guide.015"] = {
		"Ascolta, annuisci, ripetilo dentro di te. E spera che qualcosa sopravviva fino all'uscita.",
		"Capirò tutto finché {other} parla, e metà quando ci proverò da {g:solo|sola}.",
		"Ogni lezione sembra semplice finché la fa qualcun altro.",
	},
	["npc_meet.w14.guide.016"] = {
		"Qualunque cosa io creda di sapere, c'è chi la sa meglio e non ha problemi a dirlo. Tanto meglio.",
		"Fa bene ricordarsi di essere un lavoro in corso. Lo siamo tutti, ma lo si scorda facilmente.",
	},
	["npc_meet.w14.guide.017"] = {
		"Monete in cambio di sapere. Tra tutti i miei scambi, questo non mi sembra mai una perdita.",
		"Pagare per imparare fa uno strano effetto. Meno strano che pagare più avanti i propri errori.",
	},
	["npc_meet.w14.guide.018"] = {
		"I maestri restano, gli allievi se ne vanno per il mondo. Chissà quanti {other} ne ha visti partire senza saperne più nulla.",
		"Chi insegna deve tenere un conto silenzioso degli allievi spariti per sempre. Preferirei non finirci dentro.",
	},
	["npc_meet.w14.guide.019"] = {
		"L'orgoglio vorrebbe dire che questa la so già. L'orgoglio, però, non ha mai imparato niente.",
		"La parte difficile non è la lezione. È ammettere che mi serve.",
		"Ammettere di non sapere è il vero prezzo di una lezione. Le monete sono la parte facile.",
	},
	["npc_meet.w14.guide.020"] = {
		"Ogni cosa imparata è una cosa in meno che può andare storta, là fuori. Basta e avanza.",
		"Quel che imparo qui, prima o poi, sarà l'unica cosa tra me e una brutta fine. Allora ne sarò {g:grato|grata}.",
	},
	["npc_meet.w14.guide.021"] = {
		"{other} avrà ripetuto queste parole mille volte, eppure le dice come se contassero. E contano.",
		"La stessa lezione, mille allievi, e nessun segno di noia. Anche questa è un'arte.",
	},
	["npc_meet.w14.guide.022"] = {
		"Una buona correzione brucia un attimo e serve per anni.",
		"Una correzione è un regalo con gli spigoli. Lo prendo lo stesso.",
	},
	["npc_meet.w14.guide.023"] = {
		"si raddrizza un poco sotto lo sguardo di chi insegna, come fanno gli allievi dappertutto.",
		"raddrizza le spalle prima della lezione, come davanti a chi deve prendere le misure.",
	},
	["npc_meet.w14.guide.024"] = {
		"ascolta con attenzione, annuisce, e ogni tanto ripete un passaggio a mezza voce.",
		"segue ogni parola con la fronte aggrottata, come se la lezione potesse scappare appena distolto lo sguardo.",
	},
	["npc_meet.w14.guide.025"] = {
		"prova il movimento una volta a mani vuote, piano, poi alza gli occhi per vedere se andava bene.",
		"rifà il gesto appena mostrato, un po' goffamente, e lo ripete prima che qualcuno possa commentare.",
	},
	["npc_meet.w14.guide.026"] = {
		"aspetta a un passo di distanza, con rispetto, finché {other} alza lo sguardo.",
		"resta a distanza educata, le mani intrecciate, finché la lezione non viene offerta.",
	},
	["npc_meet.w14.guide.027"] = {
		"conta il compenso con cura, e sembra soppesare ogni moneta contro quello che comprerà.",
		"posa le monete una a una, con l'aria di chi paga qualcosa destinato a durare.",
	},
	["npc_meet.w14.guide.028"] = {
		"Insegnami quello per cui sono {g:pronto|pronta}. Al resto ci penso io.",
		"Quello che pensi io possa reggere. E magari una cosa un po' oltre.",
	},
	["npc_meet.w14.guide.029"] = {
		"Coraggio, mostrami come dovrebbe venire. Poi io ti mostro come viene davvero.",
		"Dimmelo chiaro. Meglio sentirlo da te che impararlo a mie spese.",
		"Fammelo vedere piano. Poi ancora, più piano.",
	},
	["npc_meet.w14.guide.030"] = {
		"Sono qui per imparare. Insegnami bene, e ne farò buon uso.",
		"Il tuo sapere, la mia fatica. Mi pare uno scambio onesto.",
	},
	["npc_meet.w14.guide.031"] = {
		"Ah, bene. Sei proprio chi speravo di vedere.",
		"Eccoti. Cominciavo a pensare che non si sarebbe fermato nessuno.",
		"Bene, bene. Proprio la persona che mi serviva.",
	},
	["npc_meet.w14.guide.032"] = {
		"Chiedere aiuto agli sconosciuti non diventa mai più facile. Ringraziarli, invece, mi piace.",
		"Aver bisogno d'aiuto insegna l'umiltà. Riceverlo è tutta un'altra cosa.",
		"L'aiuto costa chiederlo ed è dolce riceverlo. Comunque sia, mi fa piacere vederti.",
	},
	["npc_meet.w14.guide.033"] = {
		"La mia lista di guai cresce più in fretta di quanto riesca a depennare. Parliamone.",
		"I problemi non fanno la fila, purtroppo. Hai un momento per me?",
		"Tante cose da sistemare, così poche mani volenterose. Fa piacere vederti.",
	},
	["npc_meet.w14.guide.034"] = {
		"Ho fiuto per chi porta a termine quello che comincia. E il naso mi prude.",
		"C'è chi promette e c'è chi mantiene. Di solito li distinguo al primo sguardo.",
	},
	["npc_meet.w14.guide.035"] = {
		"Prima le parole, poi i fatti. Con me le cose vanno così.",
		"Le chiacchiere costano poco, lo so. Ma tutto ciò che vale la pena comincia e finisce con due parole.",
	},
	["npc_meet.w14.guide.036"] = {
		"Ogni aiuto conta. Non immagini quanto lontano possa arrivare un solo paio di mani.",
		"Una persona disposta ad aiutare vale dieci che si limitano a compatire.",
		"I guai grossi sono solo guai piccoli ammucchiati. Ogni pezzetto che ti prendi aiuta.",
	},
	["npc_meet.w14.guide.037"] = {
		"Fatti guardare. Mm. Mi sembri una persona affidabile.",
		"Valutare le persone è quasi il mio mestiere. Tu passi l'esame.",
		"Hai l'aria di chi non molla a metà strada. Spero di non sbagliarmi.",
	},
	["npc_meet.w14.guide.038"] = {
		"Chi passa di qui vuole sempre qualcosa. È bello incontrare qualcuno che, per una volta, dà invece di chiedere.",
		"Quasi tutti passano a chiedermi qualcosa. Tu sei di quelli che le cose le fanno. Che sollievo.",
	},
	["npc_meet.w14.guide.039"] = {
		"I piccoli guai crescono quando nessuno se ne occupa. Lo sai bene quanto me.",
		"Lascia un piccolo guaio a sé stesso abbastanza a lungo, e smette di essere piccolo. In pochi lo capiscono.",
	},
	["npc_meet.w14.guide.040"] = {
		"Mi trovi sempre qui. C'è chi mette radici in un punto, e chi, per fortuna, no.",
		"Viaggiare non fa per me: il mio posto è qui. Per questo mi serve chi si muove.",
	},
	["npc_meet.w14.guide.041"] = {
		"Con te parlerò chiaro, e mi aspetto lo stesso.",
		"Niente trucchi, niente clausole. Solo qualcuno che ha bisogno di una mano e qualcuno che ne ha due.",
		"Ti dico quello che so, e niente di quello che non so. È il meglio che posso offrire a chiunque.",
	},
	["npc_meet.w14.guide.042"] = {
		"Gente come te tiene in piedi tutto il resto. Lo dico sul serio.",
		"Senza gente disposta a dare una mano, quasi tutte le mie preoccupazioni resterebbero chiuse nella mia testa.",
		"La gente dimentica quanto valga un piccolo aiuto. Io no.",
	},
	["npc_meet.w14.guide.043"] = {
		"Le cose facili le sbrigo da me. Per quelle difficili, c'è questa chiacchierata.",
		"Non disturbo nessuno per le sciocchezze. Prendilo come un complimento.",
	},
	["npc_meet.w14.guide.044"] = {
		"Mi fa bene avere a che fare con qualcuno che non si tira indietro davanti ai guai.",
		"Non immagini quanto riposi parlare con qualcuno che ascolta.",
		"Chi ascolta con calma è più raro di quanto pensi. Grazie almeno per questo.",
	},
	["npc_meet.w14.guide.045"] = {
		"{other} ha l'aria di chi ha più guai che mani.",
		"Più pensieri che mani per portarli. Conosco quell'aria.",
	},
	["npc_meet.w14.guide.046"] = {
		"Qualcuno chiede, qualcuno risponde. Il mondo va avanti più per questo che per i re.",
		"Non tutte le imprese finiscono in una canzone. Quasi tutte finiscono con un cenno e un grazie.",
	},
	["npc_meet.w14.guide.047"] = {
		"Chiunque abbia bisogno d'aiuto crede che il suo caso sia il più urgente. A volte ha pure ragione.",
		"Dev'essere urgente: lo è sempre. Ogni tanto, per davvero.",
		"Ogni guaio sembra piccolo visto da fuori. Proverò a guardare questo da dentro.",
	},
	["npc_meet.w14.guide.048"] = {
		"Strano, ricevere fiducia da chi di me sa soltanto che mi sono {g:fermato|fermata}.",
		"{other} si fida di me con ben poche prove. Mi piacerebbe meritarmelo.",
	},
	["npc_meet.w14.guide.049"] = {
		"Ascolta fino in fondo. Il dettaglio che conta è sempre quello borbottato alla fine.",
		"La parte importante la gente la dice per ultima, quasi se ne vergognasse. Occhio.",
	},
	["npc_meet.w14.guide.050"] = {
		"L'aiuto dato non va mai del tutto perso. Fa il giro e torna in forme strane.",
		"Ogni favore è un seme. Di rado vedo cosa ne nasce, ma qualcosa nasce.",
	},
	["npc_meet.w14.guide.051"] = {
		"Tutti hanno una piccola commissione. Messe in fila, farebbero due volte il giro del mondo.",
		"A volte pare che mezzo mondo abbia bisogno di una mano, e l'altra metà sia io.",
	},
	["npc_meet.w14.guide.052"] = {
		"Una promessa non pesa niente quando la si fa, e molto dopo. Meglio ricordarselo, comunque vada.",
		"La parola data è una specie di carico. Cerco di raccogliere solo quello che riesco a portare.",
	},
	["npc_meet.w14.guide.053"] = {
		"Tra un mese forse non ricorderò questo volto. L'aiuto, però, ci sarà stato comunque.",
		"Incontri brevi, presto dimenticati. Quello che si fa nel mezzo, invece, resta.",
	},
	["npc_meet.w14.guide.054"] = {
		"ascolta con la testa inclinata, e lascia che {other} arrivi al punto senza fretta.",
		"sopporta il preambolo senza dare segni d'impazienza.",
	},
	["npc_meet.w14.guide.055"] = {
		"annuisce piano, come se riponesse ogni parola in un posto sicuro.",
		"resta in silenzio, {g:attento|attenta}, come si fa quando qualcuno espone i propri guai.",
	},
	["npc_meet.w14.guide.056"] = {
		"ricambia lo sguardo senza abbassarlo, come si fa quando si viene valutati.",
		"regge quello sguardo che misura senza agitarsi, e lo ricambia con calma.",
	},
	["npc_meet.w14.guide.057"] = {
		"ascolta con cortesia un racconto che comincia molto più indietro dello stretto necessario.",
		"lascia che la versione lunga faccia il suo corso, e tiene le domande per quando arriverà quella breve.",
	},
	["npc_meet.w14.guide.058"] = {
		"Dimmi le cose come stanno. Io farò lo stesso.",
		"Non serve infiocchettarla. Dilla dritta e basta.",
		"Di' quello che devi dire. Lo reggo.",
	},
	["npc_meet.w14.guide.059"] = {
		"Prenditi il tempo che serve. Non ho fretta, qualunque cosa sia.",
		"Con calma, al tuo ritmo. Io ci sono.",
	},
	["npc_meet.w14.guide.060"] = {
		"Hai l'aria di chi ha un problema. Per tua fortuna, io ho le mani libere.",
		"Hai qualcosa che ti frulla in testa. Sputa il rospo: il tempo ce l'ho.",
	},
	["npc_meet.w14.guide.061"] = {
		"Le cavalcature sono riposate e pronte. Basta una parola.",
		"Riposate, sazie e impazienti, tutte quante. Un po' come chi le monta.",
		"Scegli una rotta. Le cavalcature si annoiano, e una cavalcatura annoiata diventa scontrosa.",
	},
	["npc_meet.w14.guide.062"] = {
		"Lassù c'è una sola regola: qualunque cosa tu stia stringendo, non mollarla.",
		"Con me nessuno è mai caduto. Vediamo di non cominciare adesso, eh?",
		"Mani sulla bardatura, occhi avanti, e lascia pensare la bestia.",
	},
	["npc_meet.w14.guide.063"] = {
		"Tutte le rotte che curo sono qui. Scegline una: le cavalcature conoscono la strada meglio di chiunque.",
		"Indica dove vuoi andare e lascia il resto alla bestia. L'ha fatto più volte di quante tu abbia allacciato gli stivali.",
	},
	["npc_meet.w14.guide.064"] = {
		"Passo la vita a guardare gli altri partire. Qualcuno deve pur essere chi resta.",
		"Chi viene da me è sempre di passaggio. Io sono l'unico punto che non si sposta mai.",
		"Arrivi, partenze, e io nel mezzo a salutare con la mano.",
	},
	["npc_meet.w14.guide.065"] = {
		"Ti viene la nausea? Tieni gli occhi avanti e pensa a qualcosa di noioso. Le tasse funzionano.",
		"Paura del volo? Conta alla rovescia da mille. Atterrerai molto prima di arrivare a uno.",
		"Se l'altezza ti fa effetto, canticchia qualcosa. Alle bestie le stonature non danno fastidio.",
	},
	["npc_meet.w14.guide.066"] = {
		"La tariffa è la tariffa. Alla bestia non importa quanto tu sia importante, e al registro nemmeno.",
		"Prima si paga, poi si vola in comodità. O in qualcosa che le somiglia.",
		"Prima le monete, poi la sella. Nessuna eccezione, nemmeno per chi sorride bene.",
	},
	["npc_meet.w14.guide.067"] = {
		"Non a tutti è dato vedere il mondo dall'alto. Non smettere mai di ritenerti {g:fortunato|fortunata}.",
		"Da lassù il mondo intero sta in un'occhiata. Già solo questo vale il prezzo.",
	},
	["npc_meet.w14.guide.068"] = {
		"Ogni bardatura la controllo di persona. Due volte. Poi una terza, perché la pignoleria è il mio mestiere.",
		"Ogni fibbia l'ho controllata con le mie mani. Delle cinghie ti puoi fidare: parola mia.",
	},
	["npc_meet.w14.guide.069"] = {
		"Che via vai. Cavalcature che arrivano, cavalcature che partono, e tutti di fretta.",
		"Pare che il mondo intero abbia un posto urgente dove andare. Forse è così.",
	},
	["npc_meet.w14.guide.070"] = {
		"Sono brave bestie. Pessime per fare conversazione, ma brave bestie.",
		"Parla pure alla tua cavalcatura, se vuoi. Non risponde, ma ascolta meglio di quasi tutti quelli che la montano.",
		"Le mie hanno il carattere migliore del mestiere. Non dirglielo, però: si monterebbero la testa.",
	},
	["npc_meet.w14.guide.071"] = {
		"Buon volo, viandante. La terra ti aspetterà quando ci rimetterai piede.",
		"Che l'atterraggio sia dolce, e che le gambe si ricordino come si cammina.",
		"Vola bene. E se proprio non ci riesci, almeno atterra bene.",
	},
	["npc_meet.w14.guide.072"] = {
		"Affidare la vita a una bestia che conosco appena, per una manciata di monete. Che strano affare, il viaggio.",
		"Tutta la mia vita legata a qualcosa che ha opinioni proprie. E pago pure per il privilegio.",
	},
	["npc_meet.w14.guide.073"] = {
		"{other} deve conoscere ogni rotta a memoria, e non ne percorre mai nessuna.",
		"Strano mestiere, far partire gli altri e restare indietro. Non credo che ne sarei capace.",
	},
	["npc_meet.w14.guide.074"] = {
		"Lunghe strade a piedi, barattate con un po' di sella. Una parte di me si sente in colpa, come se barassi.",
		"I piedi la strada se la guadagnano; le ali la prendono in prestito. Ma il prestito è più veloce.",
	},
	["npc_meet.w14.guide.075"] = {
		"Un po' di paura del volo fa bene. È quella che fa stringere le cinghie come si deve.",
		"Le mie ginocchia hanno opinioni su questa faccenda. Ho deciso di non consultarle.",
	},
	["npc_meet.w14.guide.076"] = {
		"Tutte quelle rotte, ognuna una versione diversa di quello che verrà.",
		"Ogni rotta in offerta è una porta. Io posso attraversarne una sola.",
	},
	["npc_meet.w14.guide.077"] = {
		"Le cavalcature mi degnano appena di un'occhiata. I passeggeri vanno e vengono: ne hanno visti tanti.",
		"Per le bestie sono solo un carico come tanti. C'è qualcosa di riposante nel contare così poco.",
	},
	["npc_meet.w14.guide.078"] = {
		"Qualunque cosa mi stia rodendo resterà quaggiù per un po'. Dove vado io non può seguirmi.",
		"Certi guai non sanno volare. È metà del motivo per pagare il viaggio.",
	},
	["npc_meet.w14.guide.079"] = {
		"dà un'occhiata alle cavalcature in attesa, come per indovinare quale avrà l'andatura più dolce.",
		"osserva le cavalcature una a una, anche se la scelta non spetta a {g:lui|lei}.",
	},
	["npc_meet.w14.guide.080"] = {
		"tira una cinghia dello zaino, poi un'altra, per assicurarsi che niente si sciolga in volo.",
		"si tasta ogni tasca prima di avvicinarsi alle cavalcature: un ultimo inventario a terra.",
	},
	["npc_meet.w14.guide.081"] = {
		"conta il prezzo del volo e lo consegna senza trattare: con la distanza non si mercanteggia.",
		"paga il volo in silenzio, con gli occhi già sulle cavalcature.",
	},
	["npc_meet.w14.guide.082"] = {
		"studia le rotte a lungo, il dito sospeso, come chi deve scegliere tra più porte.",
		"segue una rotta con il dito, poi un'altra, soppesando distanze che vede solo {g:lui|lei}.",
	},
	["npc_meet.w14.guide.083"] = {
		"Quella meno scontrosa, per favore. Per il resto non ho pretese.",
		"Qualcosa di tranquillo, se ce l'hai. Preferisco la calma alla velocità.",
		"La più calma che hai, per favore. Il panico lo porto io.",
	},
	["npc_meet.w14.guide.084"] = {
		"Fammi atterrare morbido e ti raccomanderò a tutti quelli che incontro.",
		"Portami a destinazione senza pezzi mancanti e parlerò bene di te.",
	},
	["npc_meet.w14.guide.085"] = {
		"La bestia è di buon umore? Chiedo per i miei nervi.",
		"Morde? No? Allora andremo d'accordo.",
	},
	["npc_meet.w14.guide.086"] = {
		"Chi serve i viaggiatori vede mille facce e ricorda quelle maleducate. Meglio essere tra le altre.",
		"Con chi lavora per la gente di passaggio la cortesia non costa nulla, e in qualche modo compra più delle monete.",
	},
	["npc_meet.w14.guide.087"] = {
		"Chi fa questo lavoro ha sentito ogni domanda possibile. Io cerco di fare la mia in fretta.",
		"Devono rispondere alle stesse tre domande cento volte. La pazienza fa parte del mestiere.",
	},
	["npc_meet.w14.guide.088"] = {
		"rivolge un saluto prima di passare agli affari, come vuole la cortesia.",
		"si ferma il tempo di un saluto come si deve: mettere fretta a chi lavora non serve mai.",
	},
	["npc_meet.w14.guide.089"] = {
		"Nessuno scrive canzoni su chi tiene in movimento i viaggiatori. Qualcuno dovrebbe.",
		"Gli eroi si prendono le storie; chi sta loro dietro, se va bene, un cenno. Che almeno sia un bel cenno.",
	},
	["npc_meet.w14.guide.090"] = {
		"si fa avanti e aspetta un cenno, con la pazienza di un ospite.",
		"si ferma a una distanza educata e lascia la prima parola a chi sta di fronte.",
	},
	["npc_meet.w14.shop.001"] = {
		"Compri, vendi o scaldi il bancone? Tutto permesso. Paga una cosa sola.",
		"Guarda finché vuoi. I prezzi restano fermi, ma la compagnia è gradita.",
		"Guarda, chiedi, compra o vendi. Due di queste cose si pagano.",
	},
	["npc_meet.w14.shop.002"] = {
		"Metti tutto sul banco. Ho comprato cose più strane di qualunque cosa tu abbia nello zaino.",
		"Svuota la sacca, vediamo. Cianfrusaglie, avanzi, qualche sorpresa: gli affari migliori cominciano così.",
		"Qualunque cosa tu porti, ho un prezzo pronto. Forse non quello che speravi.",
	},
	["npc_meet.w14.shop.003"] = {
		"Se qualcosa va rimesso a posto, appoggialo qui. Le ammaccature le sistemo. Le cattive abitudini si pagano a parte.",
		"Se qualcosa che indossi ha una crepa, lasciamelo un momento.",
		"Portami i pezzi consumati. Un po' di lavoro adesso risparmia un sacco di imprecazioni dopo.",
	},
	["npc_meet.w14.shop.004"] = {
		"Avanti, fammi un'offerta. Una bella risata non la rifiuto mai.",
		"Puoi contrattare, e io ascolto con educazione. Il prezzo resta dov'è.",
		"Un'offerta? Splendido. Me la segno, così potrò godermela più tardi.",
	},
	["npc_meet.w14.shop.005"] = {
		"Un attimo, trovo la pagina giusta. Ogni vendita finisce nel libro, anche le più piccole.",
		"Il tuo nome? No, lascia stare. Nel registro scrivo solo 'buon cliente'. Facciamo in modo che resti vero.",
		"Ogni vendita viene annotata. Il mio registro ha più memoria di me.",
	},
	["npc_meet.w14.shop.006"] = {
		"Provviste per la strada? Comincia da quello che ti mancherà di più quando finisce.",
		"Le cose noiose si vendono meglio: filo, sale, una cinghia di ricambio. Nessuno rimpiange un ninnolo, in viaggio. Il sale, tutti.",
		"Prima delle cose luccicanti, compra quelle noiose. Sono loro a riportarti a casa.",
	},
	["npc_meet.w14.shop.007"] = {
		"La bilancia è onesta. Controllala pure, prima o poi lo fanno tutti.",
		"I pesi a sinistra, le monete a destra. Nelle maniche ho solo le braccia.",
		"Occhio alla bilancia: è più vecchia di certi regni, e onesta il doppio.",
	},
	["npc_meet.w14.shop.008"] = {
		"Venduto è venduto, sia chiaro. Se poi lo rivuoi, ti costerà più di quanto l'ho pagato io.",
		"Prima di vendere, pensaci bene. Le cose tornano indietro da questo banco a un altro prezzo.",
		"Rifletti prima di vendere. Ricomprarlo si può, ma non costa mai poco.",
	},
	["npc_meet.w14.shop.009"] = {
		"Non chiedo da dove vengono le cose. Chiedo solo se sono ancora intere.",
		"Dove l'hai trovato sono affari tuoi. Quanto vale, affari miei.",
		"Trovato, vinto, dissotterrato: si vende tutto allo stesso modo.",
	},
	["npc_meet.w14.shop.010"] = {
		"Qui tutto ha un prezzo, {g:amico|amica}, tranne i consigli. Quelli sono gratis, e valgono più o meno altrettanto.",
		"Un consiglio gratis, mentre guardi: non comprare mai la prima cosa che ti piace. A meno che non sia mia.",
		"Qui i consigli non costano niente. Tutto il resto costa qualcosina.",
	},
	["npc_meet.w14.shop.011"] = {
		"Periodo tranquillo. Fa piacere una faccia che non cerca di vendermi qualcosa.",
		"Da un pezzo nessuno arrivava senza lamentarsi. Prenditi tutto il tempo che vuoi.",
		"Fa piacere vedere qualcuno. Il banco si sente solo, tra un cliente e l'altro.",
	},
	["npc_meet.w14.shop.012"] = {
		"È tutto? Pensaci un attimo. Ci si ricorda sempre dell'ultima cosa a tre passi dalla porta.",
		"Nient'altro? Ricontrolla lo zaino. Quello che dimentichi ti torna in mente sempre a metà strada.",
		"Hai tutto? Conta le tasche prima di andare; il banco non può seguirti.",
	},
	["npc_meet.w14.shop.013"] = {
		"Un prezzo giusto lascia un po' di malumore da entrambe le parti. Cominciamo a brontolare, allora.",
		"Contratta pure. Qualcuno mi ha battuto a parole, una volta. Non di recente.",
	},
	["npc_meet.w14.shop.014"] = {
		"Questa roba ha fatto tanta strada per finire sui miei scaffali. Portale un po' di rispetto, o almeno qualche moneta.",
		"Tutto quello che vedi ha viaggiato per arrivare fin qui. Nel prezzo c'è anche il viaggio.",
		"Parte di questa roba viene da più lontano di quanto immagini. Non chiedermi da dove: io la compro e basta.",
	},
	["npc_meet.w14.shop.015"] = {
		"Non badare al disordine. Ogni cosa è dove la trovo io, ed è quello che conta.",
		"Sembra un caos, lo so. Chiedimi qualunque cosa e guarda quanto ci metto a trovarla.",
		"Scusa il disordine. C'è un sistema. Lo conosco solo io, ed è proprio questo il bello.",
	},
	["npc_meet.w14.shop.016"] = {
		"Prima le monete, poi la merce. Una volta ho fatto credito. Aspetto ancora, e la pazienza pure.",
		"Niente credito, mi spiace. L'ultimo che l'ha chiesto ha giurato di tornare subito. Non s'è più visto.",
		"Si paga subito, per favore. Io i debiti li ricordo benissimo; gli altri, molto meno.",
	},
	["npc_meet.w14.shop.017"] = {
		"Fai con calma. La merce non scappa, e io nemmeno.",
		"Nessuna fretta. Sto dietro questo banco da abbastanza per sapere che la fretta costa cara.",
		"Dai un'occhiata. I prezzi sono sui cartellini, e i cartellini non mordono.",
	},
	["npc_meet.w14.shop.018"] = {
		"Vuoi alleggerire il carico? Stendi tutto qui, ti faccio un'offerta.",
		"Hai roba da vendere? Mettila in fila. Compro più in fretta quando vedo tutto.",
		"Vendi? Fammi vedere. Pago il giusto per le cose utili, e giusto un po' per il resto.",
	},
	["npc_meet.w14.shop.019"] = {
		"Usa bene tutto ciò che compri qui. L'unico cattivo affare è la merce che resta lì a non far niente.",
		"Compra quello che userai. Le cose che viaggiano e basta, in fondo allo zaino, sono soldi buttati.",
		"Spendi con giudizio. Le monete sono solo pazienza già pagata.",
	},
	["npc_meet.w14.shop.020"] = {
		"Davanti a un banco tutto è sistemato perché io voglia la cosa a sinistra. Guarderò prima a destra.",
		"Le botteghe hanno un modo tutto loro di far brillare l'inutile. Occhi sulla lista.",
		"Prima regola davanti a ogni banco: decidere cosa mi serve prima che lo decida il mercante.",
	},
	["npc_meet.w14.shop.021"] = {
		"Tutto quello che ho raccolto per strada, ridotto a qualche moneta. Pesava molto più di quanto vale.",
		"Ho portato tutto questo fin qui per una manciata di monete. La prossima volta sarò più {g:selettivo|selettiva}.",
		"Tutto quel peso, e il risultato è questo. Però uno zaino più leggero resta uno zaino più leggero.",
	},
	["npc_meet.w14.shop.022"] = {
		"Il trucco è sembrare un po' delusi da tutto. Anche i mercanti conoscono il trucco.",
		"Fingerò di non volerlo. Il mercante fingerà di crederci. Una piccola recita, molto educata.",
	},
	["npc_meet.w14.shop.023"] = {
		"L'ho venduto un attimo fa, e già mi vengono in mente tre modi per usarlo.",
		"Appena la moneta mi tocca il palmo, la cosa che ho venduto comincia a sembrarmi utile.",
	},
	["npc_meet.w14.shop.024"] = {
		"Senza gente come questa dietro un banco, ogni strada finirebbe con uno zaino vuoto.",
		"Qualcuno ha portato tutto questo fin qui perché non dovessi farlo io. Un banco è una strada venuta a cercarmi.",
	},
	["npc_meet.w14.shop.025"] = {
		"Riparare costa monete. Non riparare costa di più, e nel momento peggiore.",
		"Meglio scoprire una crepa qui, al banco, che per strada nel momento sbagliato.",
	},
	["npc_meet.w14.shop.026"] = {
		"Dopo ogni vendita il mercante scrive qualcosa nel registro. Pagherei una moneta d'argento per sapere che cosa dice di me.",
		"Una riga in un registro: ecco cosa resterà di me, qui. Prezzo, merce, un segnetto. Ci sono modi peggiori di essere ricordati.",
	},
	["npc_meet.w14.shop.027"] = {
		"Una cosa. Sono qui per una cosa sola. Gli scaffali la pensano diversamente.",
		"Una lista in testa, e un mercante che sa benissimo come allungarla.",
		"Cibo, poi riparazioni, poi quel che resta. In quest'ordine. Probabilmente.",
	},
	["npc_meet.w14.shop.028"] = {
		"Contare le monete sotto lo sguardo di qualcuno mi fa sempre perdere il filo al sette.",
		"Io conto due volte. Il mercante una sola, e ha ragione. C'è una lezione, lì, che preferirei non imparare.",
		"Monete sul banco, occhi sulle monete. I miei e quelli del mercante, a fissare lo stesso mucchietto.",
	},
	["npc_meet.w14.shop.029"] = {
		"Un mercante vede mille facce e si ricorda di quelle che hanno pagato. Giusto così.",
		"Per chi sta al banco sono solo un altro paio di mani dall'altra parte del legno. In questo c'è una specie di libertà.",
	},
	["npc_meet.w14.shop.030"] = {
		"Ogni affare è una piccola tregua: c'è chi vuole monete e chi vuole merce, e nessuno deve vincere.",
		"Comprare e vendere: l'unica sfida in cui tutti e due possono andarsene contenti.",
	},
	["npc_meet.w14.shop.031"] = {
		"Spendi un po', tieni un po'. Qualunque cosa verrà dopo vorrà la sua parte.",
		"Non tutto. Lascia qualcosa nella borsa per quello a cui ancora non hai pensato.",
	},
	["npc_meet.w14.shop.032"] = {
		"allinea sul banco una fila di cianfrusaglie e aspetta il verdetto.",
		"svuota lo zaino sul banco, un pezzo dopo l'altro, come chi salda un vecchio conto.",
	},
	["npc_meet.w14.shop.033"] = {
		"rigira un oggetto due volte, guarda il prezzo e lo rimette a posto con un sospiro.",
		"prende qualcosa, lo soppesa in una mano e lo rimette esattamente dov'era.",
	},
	["npc_meet.w14.shop.034"] = {
		"conta le monete sul banco con lentezza, sotto l'occhio paziente del mercante.",
		"fa scivolare le monete sul banco e tiene un dito sull'ultima un istante di troppo.",
	},
	["npc_meet.w14.shop.035"] = {
		"saluta {other} con un cenno e comincia la lenta faccenda della scelta.",
		"scambia due convenevoli sopra il banco, prima che il discorso passi ai prezzi.",
	},
	["npc_meet.w14.shop.036"] = {
		"contratta un po', perde con eleganza e alla fine paga il primo prezzo.",
		"fa un'offerta, ascolta la controfferta e paga senza aggiungere altro, {g:divertito|divertita} a metà.",
		"strappa uno sconto di un solo rame e ne sembra assurdamente {g:soddisfatto|soddisfatta}.",
	},
	["npc_meet.w14.shop.037"] = {
		"posa sul banco un pezzo dell'equipaggiamento ormai consumato e aspetta che venga esaminato.",
		"consegna un pezzo dell'equipaggiamento da riparare e segue il lavoro con interesse.",
	},
	["npc_meet.w14.shop.038"] = {
		"Quanto mi dai per tutto questo? Sii gentile, me lo sono portato dietro fin qui.",
		"Fammi un prezzo per tutto il lotto. Avanti, sorprendimi.",
	},
	["npc_meet.w14.shop.039"] = {
		"È il tuo prezzo migliore o soltanto il primo?",
		"Questo è il prezzo per tutti o il prezzo per me?",
		"Metà, e farò finta di farti un favore.",
	},
	["npc_meet.w14.shop.040"] = {
		"Do solo un'occhiata. Davvero. Be', più o meno.",
		"Sono qui solo per guardare. Non fare quella faccia.",
	},
	["npc_meet.w14.shop.041"] = {
		"Riesci a sistemarlo? Ha fatto più della sua parte e comincia a farmelo capire.",
		"Si può aggiustare, o comincio a dirgli addio?",
	},
	["npc_meet.w14.shop.042"] = {
		"Tieni il resto. No, aspetta, mi serve. Scusa.",
		"Ecco, il conto giusto. L'ho contato due volte, quindi probabilmente è sbagliato.",
	},
	["npc_meet.w14.shop.043"] = {
		"Quello che hai lasciato qui è esattamente dove l'hai messo. Nessuno tocca ciò che non è suo.",
		"Ciò che è tuo resta tuo. Lo custodisco come fosse mio. Anzi, meglio.",
		"Da quando l'hai lasciato non si è mosso niente. Il caveau è noioso così, e ne va fiero.",
	},
	["npc_meet.w14.shop.044"] = {
		"Firma qui, e qui, e un'altra volta là. Il caveau ama le sue scartoffie.",
		"Nome, poi il tuo segno. La cassaforte si apre con le carte, non con i sorrisi.",
		"Il tuo segno, per favore. Alle serrature non importa chi sei; al registro sì.",
	},
	["npc_meet.w14.shop.045"] = {
		"Ti serve più spazio? Un altro scomparto si può sistemare. A pagamento, naturalmente.",
		"Lo spazio ti sta finendo? Nel caveau ce n'è dell'altro. Purtroppo non è gratis.",
		"Più spazio vuol dire una cassetta più grande, e le cassette grandi costano monete grandi.",
	},
	["npc_meet.w14.shop.046"] = {
		"Porta con te solo quello che ti serve. Il resto è più al sicuro dietro questa porta che su qualsiasi strada.",
		"Lascia qui le cose pesanti. Con meno sulle spalle si cammina più lontano.",
		"Viaggia con poco peso. Quello che lasci qui non verrà perso, rubato o schiacciato.",
	},
	["npc_meet.w14.shop.047"] = {
		"Io tengo le chiavi. Tu ricordi perché hai conservato tutto questo. Giusta divisione dei compiti.",
		"La gente lascia le cose più strane nel caveau. Non chiedo mai. Ti stupiresti di quanto non chiedo.",
	},
	["npc_meet.w14.shop.048"] = {
		"La discrezione è tutto il mestiere. Quello che c'è nella tua cassetta resta fra te e la serratura.",
		"Io dentro non guardo. Mi assicuro solo che non lo faccia nessun altro.",
		"I tuoi segreti sono al sicuro quanto le tue cose. Non potrei raccontarli neanche volendo: non ho mai guardato.",
	},
	["npc_meet.w14.shop.049"] = {
		"Fai con comodo. Un caveau è paziente. Anch'io, finché non c'è la fila.",
		"Non c'è bisogno di correre. Le serrature non si annoiano, e io neppure. Quasi.",
	},
	["npc_meet.w14.shop.050"] = {
		"La fiducia è l'unica cosa che non posso custodire per te. Quella la porti ogni volta.",
		"Io tengo le cose al sicuro. Ricordarti che cosa sono è la tua metà dell'accordo.",
	},
	["npc_meet.w14.shop.051"] = {
		"Strano, possedere cose che non posso portare. Metà di me vive in un caveau.",
		"Una cassetta dietro una porta chiusa, piena di forse: forse mi servirà, forse verrò a prenderla.",
	},
	["npc_meet.w14.shop.052"] = {
		"Le cose finiscono nel caveau per essere dimenticate. È metà dello scopo di un caveau.",
		"Quello che non so decidermi a buttare lo porto qui. Una banca è un cassetto per l'indecisione.",
	},
	["npc_meet.w14.shop.053"] = {
		"Consegnare le mie cose a qualcuno che conosco appena e chiamarlo sicurezza. La fiducia è una strana abitudine.",
		"Lascio le mie cose a qualcuno di cui so appena il nome. E in qualche modo funziona.",
	},
	["npc_meet.w14.shop.054"] = {
		"Al caveau non importa se torno. È questo il conforto: aspetta e basta.",
		"Dietro una porta pesante, qualche mia cosa sta al buio e aspetta. Lo trovo stranamente gentile.",
	},
	["npc_meet.w14.shop.055"] = {
		"Un banchiere che sorride è o molto onesto o molto bravo nel mestiere. Forse tutte e due le cose.",
		"La faccia del banchiere non lascia trapelare niente. Immagino sia questo il punto.",
	},
	["npc_meet.w14.shop.056"] = {
		"consegna un fagotto in custodia e lo guarda sparire nel caveau.",
		"passa alcune cose oltre il banco e le guarda portare via, verso le serrature.",
	},
	["npc_meet.w14.shop.057"] = {
		"aspetta che {other} apra la cassetta e si sporge un poco per vedere che cosa c'è dentro.",
		"resta al banco del banchiere, a fare il conto in silenzio di cosa tenere con sé e cosa lasciare.",
	},
	["npc_meet.w14.shop.058"] = {
		"Controllo solo che sia ancora tutto lì. Non che dubiti di te.",
		"Solo un'occhiata. Mi piace rivedere le mie cose ogni tanto, come vecchi amici.",
	},
	["npc_meet.w14.shop.059"] = {
		"Tienimelo al sicuro. Non chiedermi perché lo conservo, non lo so nemmeno io.",
		"Lo metti in un posto sicuro? Non me la sento di venderlo e nemmeno di portarmelo dietro.",
	},
	["npc_meet.w14.shop.060"] = {
		"Vuoi che questo posto diventi casa tua? Basta una parola. Tornare è più facile quando conosci la strada.",
		"Posso segnare questa locanda come tua. Ovunque tu vada, la strada per tornare la troverai in fretta.",
		"Ti segno tra i miei ospiti? Così sarà qui che la strada ti riporta.",
	},
	["npc_meet.w14.shop.061"] = {
		"C'è una pentola sul fuoco e del pane non troppo vecchio. Siediti, se ti va.",
		"Qualcosa da mangiare? Roba semplice, ma calda, e ce n'è in abbondanza.",
		"Fame? Non importa, mangia lo stesso. Da questa locanda nessuno esce più magro.",
	},
	["npc_meet.w14.shop.062"] = {
		"C'è una stanza pronta, se la vuoi. Lenzuola pulite, e nessuno ti chiede niente.",
		"Un letto è libero, se ti serve. Il pavimento scricchiola; il letto, te lo prometto, no.",
		"Ti serve un letto? Scegli un angolo. Sono tutti più morbidi della strada.",
	},
	["npc_meet.w14.shop.063"] = {
		"Siediti un po'. Qualunque cosa ti abbia portato qui può aspettare il tempo di un pasto.",
		"Prendi una sedia. Il resto del mondo è tutto fretta; queste sedie la parola non l'hanno mai imparata.",
		"Siediti, siediti. Solo a guardarti in piedi mi fanno male i piedi.",
	},
	["npc_meet.w14.shop.064"] = {
		"Chiunque si fermi qui ha una storia. Tieniti la tua, se vuoi. Ne sento già tante.",
		"Non immagini quante cose la gente racconti a un oste. E quante un oste ne dimentichi.",
	},
	["npc_meet.w14.shop.065"] = {
		"Il mestiere è semplice: tenere un posto pronto per chi torna.",
		"Va' dove devi. Quando avrai finito, ci sarà un posto vicino al focolare.",
		"Per quanto lontano tu vada, una scodella e una panca restano lì ad aspettare.",
	},
	["npc_meet.w14.shop.066"] = {
		"Unica regola della casa: si paga prima della rissa, non dopo.",
		"Paga quello che rompi; e se non rompi niente, mi ricorderò di te con affetto.",
		"Monete sul banco, malumori sulla soglia, e nessuno verrà buttato fuori.",
	},
	["npc_meet.w14.shop.067"] = {
		"Il riposo è la cosa più economica che vendo, ed è proprio quella su cui tutti risparmiano.",
		"Cibo, bevande, un letto. Dei tre, la gente lesina sempre sul letto. Tu non farlo.",
		"Pancia piena, stanza tranquilla, qualche ora senza far niente. La medicina più economica che conosca.",
	},
	["npc_meet.w14.shop.068"] = {
		"Cosa ti porto? Acqua, latte, o qualcosa che morde un po' di più?",
		"Da bere? C'è la roba giudiziosa, e c'è la roba buona.",
		"Qualcosa per bagnarti la gola? Dimmi pure. Se non ce l'ho, giuro che l'ultima botte è appena finita.",
	},
	["npc_meet.w14.shop.069"] = {
		"Qualunque cosa ti pesi, posala per un po'. Ci do un'occhiata io.",
		"I guai non hanno diritto a una stanza. Possono aspettare sulla soglia finché non sarai {g:pronto|pronta}.",
	},
	["npc_meet.w14.shop.070"] = {
		"Qui ogni ospite riceve le stesse cose: un posto, una scodella e la pace, se la chiede.",
		"Parla se vuoi, taci se preferisci. La zuppa è la stessa in tutti e due i casi.",
		"Qui nessuno è obbligato a fare compagnia. Basta non fare troppo rumore.",
	},
	["npc_meet.w14.shop.071"] = {
		"Lo stufato è quello di sempre. Prendilo come una raccomandazione, non come un avvertimento.",
		"Il cuoco è di buon umore, quindi lo stufato si mangia. Hai scelto il momento giusto.",
	},
	["npc_meet.w14.shop.072"] = {
		"Le locande hanno tutte un po' lo stesso odore: fumo, pane, lana umida. Le spalle mi si sciolgono prima ancora di sedermi.",
		"Quel misto di fumo vecchio e pane che sembra comune a tutte le locande. Su di me funziona sempre.",
	},
	["npc_meet.w14.shop.073"] = {
		"Chiamare casa un posto, per un po', costa una parola con l'oste. Più facile della maggior parte delle case.",
		"Casa, per ora, è dove dico all'oste che sia. Una radice leggera.",
	},
	["npc_meet.w14.shop.074"] = {
		"Una vera sedia. Le piccole grazie sono le migliori.",
		"Un posto per sedersi che non è lì per caso. Le piccole comodità valgono doppio.",
	},
	["npc_meet.w14.shop.075"] = {
		"Gli osti sentono tutto e non ripetono niente. O almeno così vogliono farti credere.",
		"Gli occhi dell'oste vanno alla porta ogni volta che si apre. Un'abitudine del mestiere, immagino.",
		"Un oste conosce le ordinazioni di tutti e gli affari di nessuno. Una forma rara di tatto.",
	},
	["npc_meet.w14.shop.076"] = {
		"Ogni locanda, chissà come, ha il sapore di un ritorno.",
		"Le locande sono tutte un po' la stessa locanda. È tutto qui il loro conforto.",
	},
	["npc_meet.w14.shop.077"] = {
		"Tutto il resto vuole qualcosa da me. In una locanda, solo il conto.",
		"Al prezzo di un pasto, per un po' nessuno ha bisogno di me. Un affare.",
	},
	["npc_meet.w14.shop.078"] = {
		"posa lo zaino accanto al banco e lascia finalmente cadere le spalle.",
		"trova una panca vicino al focolare e si siede come se fosse una piccola vittoria.",
	},
	["npc_meet.w14.shop.079"] = {
		"si fa promettere un posto pronto, e {other} annuisce: le parole si posano come un'ancora.",
		"lascia che {other} segni la locanda come casa, come chi fa un nodo per ritrovare la strada.",
	},
	["npc_meet.w14.shop.080"] = {
		"si attarda al banco, lasciando che i piccoli rumori della locanda {g:lo|la} avvolgano.",
		"resta un momento al banco, assaporando la quiete del posto prima di dire una parola.",
	},
	["npc_meet.w14.shop.081"] = {
		"ordina quello che c'è in pentola, senza chiedere che cosa sia.",
		"annuisce a qualunque cosa l'oste proponga: discutere del pasto sarebbe sprecare il piacere di stare {g:seduto|seduta}.",
	},
	["npc_meet.w14.shop.082"] = {
		"Prendo quello che c'è in pentola, qualunque cosa sia. Sorprendimi.",
		"Un posto a sedere e qualcosa di caldo in una scodella. La mia lista dei desideri finisce qui.",
	},
	["npc_meet.w14.shop.083"] = {
		"Segnami tra i tuoi ospiti fissi. Posti come questo fa bene ritrovarli.",
		"Fai di questo posto la mia casa, per ora. Cercherò di tornare con tutti i pezzi al loro posto.",
	},
	["npc_meet.w14.shop.084"] = {
		"Chi serve i viaggiatori impara a leggerli in fretta. Chissà come mi si legge.",
		"Chi per mestiere tratta con chi passa mi vede per un momento, poi tocca al prossimo. Un incontro piccolo e onesto.",
	},
	["npc_meet.w14.shop.085"] = {
		"Migliaia passano davanti a loro, e trovano ancora una parola per ciascuno. È un'arte che nessuno insegna.",
		"Devono ripetere le stesse due cose cento volte. Eppure riescono a farle sembrare sincere.",
	},
	["npc_meet.w14.shop.086"] = {
		"Ogni strada si regge su chi resta fermo perché gli altri possano continuare a muoversi.",
		"Chi resta in un posto perché i viaggiatori non debbano portarsi dietro tutto: il mondo si appoggia a loro più di quanto ammetta.",
	},
	["npc_meet.w14.shop.087"] = {
		"fa un breve cenno di saluto, quello che i viaggiatori e chi li serve si scambiano senza pensarci.",
		"saluta {other} con una cortesia semplice, di quelle che non costano niente e aprono quasi tutte le porte.",
	},
	["encounter_end.w15.after.001"] = {
		"Quanto è durato? Un'eternità e un attimo, tutto insieme.",
		"Non ho idea di quanto sia durato. Abbastanza da cambiarmi un poco.",
	},
	["encounter_end.w15.after.002"] = {
		"Ho le orecchie ancora piene dello scontro. Il silenzio dovrà fare la fila.",
		"Mi fischia tutto. Il silenzio è arrivato, le orecchie non se ne sono accorte.",
		"C'è un fischio che non viene da niente. Passerà.",
	},
	["encounter_end.w15.after.003"] = {
		"resta {g:fermo|ferma} e lascia che il frastuono {g:gli|le} scoli piano dalla testa.",
		"aspetta, immobile, che il rumore nella testa si posi.",
	},
	["encounter_end.w15.after.004"] = {
		"Vincere non è come dicono le canzoni. È sentirsi {g:stanco|stanca} e {g:fortunato|fortunata}.",
		"Niente trombe. Solo stanchezza e fortuna, e saperlo bene.",
	},
	["encounter_end.w15.after.005"] = {
		"guarda gli altri ridere, e si unisce con un attimo di ritardo.",
		"sente gli altri cominciare a ridere e, dopo un istante, ride con loro.",
		"lascia che il sollievo degli altri {g:lo|la} raggiunga, prima di aggiungere il suo.",
	},
	["encounter_end.w15.after.006"] = {
		"Ogni scontro finisce. È l'unica promessa che mantengono tutti.",
		"Per quanto duri, uno scontro finisce. Ricordarselo, quando sembra di no.",
	},
	["encounter_end.w15.after.007"] = {
		"piega le dita rigide una a una, come a contare quanto è costato lo scontro.",
		"apre e chiude piano le mani, saggiandole come attrezzi presi in prestito.",
	},
	["encounter_end.w15.after.008"] = {
		"La sete, tra tutte le cose. È la prima che sento.",
		"Sete. Indolenzimento. Soddisfazione. Più o meno in quest'ordine.",
	},
	["encounter_end.w15.after.009"] = {
		"I dettagli se ne vanno già. Fra poco ricorderò solo che è finita.",
		"Metà è un'unica macchia confusa. La metà che terrò è la fine.",
	},
	["encounter_end.w15.after.010"] = {
		"Senti qua. Niente che cerchi di colpire qualcuno.",
		"Sentito? Niente. Che meraviglia, il niente.",
		"Nessun rumore. Strano quanto si faccia sentire.",
	},
	["encounter_end.w15.after.011"] = {
		"sta nella quiete dopo {encounter}, come da sempre chi vince.",
		"lascia che la quiete si richiuda intorno, come intorno a ogni vincitore dal primo in poi.",
	},
	["encounter_end.w15.after.012"] = {
		"Perdere è più silenzioso che vincere. Nessuno esulta, nessuno vuole rompere il silenzio.",
		"Niente esultanze. Solo ognuno che aspetta che sia un altro a dirlo.",
	},
	["encounter_end.w15.after.013"] = {
		"Lo scontro continua a girarmi in testa, e continuo a perderlo.",
		"Gira e rigira, e finisce sempre allo stesso modo.",
		"Continuo a riavvolgerlo. Il finale non cambia.",
	},
	["encounter_end.w15.after.014"] = {
		"rimane un poco con la sconfitta, senza fretta di lasciarsela alle spalle.",
		"lascia che la sconfitta si posi, senza fretta, come si lascia guardare una ferita.",
	},
	["encounter_end.w15.after.015"] = {
		"Essere {g:battuto|battuta} pesa. Più di qualunque zaino.",
		"La sconfitta pesa più dell'equipaggiamento. E si porta in un altro modo.",
	},
	["encounter_end.w15.after.016"] = {
		"Ogni scontro che qualcuno ha vinto, qualcun altro l'aveva perso prima. Stavolta tocca a me.",
		"C'è sempre chi perde prima che arrivi la vittoria. Per ora, tocca a me.",
	},
	["encounter_end.w15.after.017"] = {
		"rigira gli ultimi istanti senza sosta, come una moneta che non vuole cadere dal verso giusto.",
		"continua a rimuginare sullo scontro, come si tormenta un dente che dondola.",
	},
	["encounter_end.w15.after.018"] = {
		"Strano. Il silenzio dopo una sconfitta suona uguale a quello dopo una vittoria. Pesa diverso, tutto qui.",
		"Al silenzio non importa chi ha vinto. Importa solo a me.",
	},
	["encounter_end.w15.after.019"] = {
		"Prendetevi un momento. Le parole possono aspettare.",
		"Non serve che qualcuno parli. Non subito.",
	},
	["encounter_end.w15.after.020"] = {
		"Troppo {g:stanco|stanca} per arrabbiarmi. La rabbia arriverà dopo, con gli interessi.",
		"Troppo {g:sfinito|sfinita} per la furia. Le serve tempo.",
		"Più tardi sarò {g:arrabbiato|arrabbiata}. Adesso sono solo {g:vuoto|vuota}.",
	},
	["encounter_end.w15.after.021"] = {
		"accoglie la sconfitta in silenzio, come una brutta notizia mezza attesa.",
		"riceve la sconfitta come una lettera di cui conosceva già il contenuto.",
	},
	["encounter_end.w15.after.022"] = {
		"Colpa di nessuno e di tutti. Funziona così.",
		"Sconfitta comune, colpa comune. È giusto così.",
	},
	["encounter_end.w15.after.023"] = {
		"Ecco quanto è vicino il bordo. Più di quanto sembri da lontano.",
		"Il precipizio era lì. Preferirei non conoscerlo così bene.",
	},
	["encounter_end.w15.lost.001"] = {
		"Istruttivo. Dolorosamente istruttivo.",
		"Lezione ricevuta. Lividi compresi, senza sovrapprezzo.",
		"Istruttivo, nel peggiore dei modi.",
	},
	["encounter_end.w15.lost.002"] = {
		"Qualcosa mi è sfuggito. Va trovato prima di riprovare qualunque cosa.",
		"Lì in mezzo c'è un errore. Forse mio. Prima di tutto, trovarlo.",
	},
	["encounter_end.w15.lost.003"] = {
		"E va bene. Questa la vince {encounter}. Solo questa.",
		"Tienitela, allora. Goditela. È l'ultima che ti concedo.",
		"Il giro è tuo. Non abituartici.",
	},
	["encounter_end.w15.lost.004"] = {
		"Nessuno punti il dito. Prima capiamo cos'è successo, poi lo puntiamo.",
		"Le colpe dopo. Prima i fatti.",
		"Prima che qualcuno dia la colpa a qualcuno: cos'è successo davvero?",
	},
	["encounter_end.w15.lost.005"] = {
		"resta in silenzio, come chi rivede ogni istante dall'inizio.",
		"non dice nulla per un bel pezzo, lo sguardo altrove, a ripercorrere tutto.",
	},
	["encounter_end.w15.lost.006"] = {
		"borbotta qualcosa di irripetibile all'indirizzo di {encounter}.",
		"ha qualche parolina scelta per tutta la faccenda, nessuna educata.",
	},
	["encounter_end.w15.lost.007"] = {
		"La sconfitta ha un sapore: metallo e cenere. Preferirei non farci l'abitudine.",
		"Perdere lascia qualcosa di amaro dietro i denti. Non va via in fretta.",
	},
	["encounter_end.w15.lost.008"] = {
		"Radunatevi. Quella era la prova generale.",
		"Prendetela come una prova. Adesso i passi li conosciamo.",
		"Consideratela una ricognizione. Molto accurata, molto dolorosa.",
	},
	["encounter_end.w15.lost.009"] = {
		"Non è crollato tutto di colpo. Prima un poco, poi tutto.",
		"Un piccolo errore, poi un altro, poi più niente a cui aggrapparsi.",
	},
	["encounter_end.w15.lost.010"] = {
		"Stesso piano, meno errori. Quanto sarà mai difficile?",
		"Come prima, ma senza le parti andate storte.",
		"Da capo, ma stavolta per bene.",
	},
	["encounter_end.w15.lost.011"] = {
		"Era più di quanto potessi reggere. Per ora. Quel 'per ora' conta.",
		"Fuori dalla mia portata, stavolta. La portata cresce.",
	},
	["encounter_end.w15.lost.012"] = {
		"china il capo verso {encounter}, come si concede una mano migliore a carte.",
		"fa un piccolo cenno riluttante, il saluto dovuto a chi ha vinto il giro.",
	},
	["encounter_end.w15.lost.013"] = {
		"Perdere è imparare a voce alta. Ho sentito. Al prossimo tentativo, rispondo.",
		"Una batosta è una lezione a cui nessuno si iscrive. Va bene. Stavo {g:attento|attenta}.",
	},
	["encounter_end.w15.lost.014"] = {
		"Annotato. Archiviato. Prossimo tentativo.",
		"D'accordo. Capito. Un'altra volta, con giudizio.",
		"Capito. Si corregge.",
	},
	["encounter_end.w15.lost.015"] = {
		"Nessuna vergogna. Di rabbia, invece, ce n'è parecchia.",
		"Vergogna no. Rabbia, un po'. Soprattutto rabbia.",
		"Imbarazzo? No. Rabbia? Ci sto arrivando.",
	},
	["encounter_end.w15.lost.016"] = {
		"Se qualcuno ha visto cosa ho combinato là dietro: no, non l'ha visto.",
		"Qualunque cosa mi abbiate visto fare, dimenticatela. Vi prego.",
		"Diciamo che quel momento non è mai esistito.",
	},
	["encounter_end.w15.lost.017"] = {
		"si lascia sfuggire un lungo lamento stanco, più eloquente di un discorso.",
		"si lamenta a lungo, di cuore, con nessuno in particolare.",
	},
	["encounter_end.w15.lost.018"] = {
		"Lo scontro l'ha vinto {encounter}. Cosa succede adesso, lo decido io.",
		"Lo scontro è andato com'è andato. Il dopo è mio.",
	},
	["encounter_end.w15.lost.019"] = {
		"Tutto quel lavoro insieme, disfatto in una manciata di secondi.",
		"Tutto ciò che tenevamo in piedi, sparito in pochi istanti.",
	},
	["encounter_end.w15.lost.020"] = {
		"Raccontatemi. Chi ha visto cosa, e quando?",
		"Dall'inizio, uno per volta. Cosa avete visto?",
	},
	["encounter_end.w15.lost.021"] = {
		"incassa la sconfitta con una dignità che dura quasi tre secondi.",
		"accetta la sconfitta con grazia, poi rovina tutto con una sola parola, secca e sentita.",
		"annuisce piano, come d'accordo con la sconfitta, poi scuote la testa.",
	},
	["encounter_end.w15.lost.022"] = {
		"In mezzo a quel caos c'è l'attimo in cui è scivolata via. Trovarlo.",
		"C'è stato un istante in cui è girata. Voglio riaverlo davanti, per guardarlo bene.",
	},
	["encounter_end.w15.lost.023"] = {
		"Con {encounter} non è finita qui.",
		"Questa partita resta aperta. Contateci.",
		"Non abbiamo finito, noi.",
	},
	["encounter_end.w15.lost.024"] = {
		"resta con il silenzio particolare di uno scontro andato male.",
		"resta immobile nella quiete che solo uno scontro perso sa lasciare.",
	},
	["encounter_end.w15.lost.025"] = {
		"Ecco cosa succede quando succede quello. Utile saperlo. Pessimo impararlo.",
		"Adesso so cosa fa. Avrei preferito leggerlo in un libro.",
	},
	["encounter_end.w15.lost.026"] = {
		"La sconfitta insegna ciò che la vittoria non si prende mai la briga di insegnare.",
		"Fra i maestri, la sconfitta è il più anziano. Ascoltala.",
	},
	["encounter_end.w15.lost.027"] = {
		"Almeno abbiamo perso insieme. Molto insieme.",
		"Almeno nessuno potrà dire che abbiamo fatto le cose a metà.",
	},
	["encounter_end.w15.won.001"] = {
		"Appello. Rispondete col vostro nome, o almeno con un lamento.",
		"Fatevi sentire, uno per uno. Anche un brontolio vale come presente.",
		"Chi non risponde, qualcuno vada a controllare.",
	},
	["encounter_end.w15.won.002"] = {
		"stringe la prima mano che trova e la tiene un attimo più del necessario.",
		"afferra con forza l'avambraccio di chi ha accanto, poi lo lascia senza dire nulla.",
	},
	["encounter_end.w15.won.003"] = {
		"ride una volta, breve, come se la vittoria l'avesse {g:colto|colta} alla sprovvista.",
		"si lascia scappare una risata secca, più sorpresa che trionfo.",
		"sorride, un sorriso largo che non c'è verso di trattenere.",
	},
	["encounter_end.w15.won.004"] = {
		"E adesso la parte davvero pericolosa: decidere a chi tocca cosa.",
		"Il bottino, allora. Cerchiamo di restare in buoni rapporti.",
		"Il bottino. Ricordiamoci che siamo tutte persone molto generose.",
	},
	["encounter_end.w15.won.005"] = {
		"L'equipaggiamento ne ha prese parecchie. L'equipaggiamento si ripara.",
		"Ammaccature, graffi, una cinghia appesa a un filo. Tutto aggiustabile.",
	},
	["encounter_end.w15.won.006"] = {
		"Uno scontro da raccontare. Lo racconterò male, e spesso.",
		"Questo finisce nei racconti. La mia versione sarà più lunga.",
		"Questa la racconterò per un pezzo. Qualcosa potrebbe perfino essere vero.",
	},
	["encounter_end.w15.won.007"] = {
		"{encounter}. Un nome che posso smettere di portarmi dietro.",
		"Un pensiero in meno da rimuginare.",
	},
	["encounter_end.w15.won.008"] = {
		"Nessuno dica che è stato facile. Le cose ascoltano.",
		"Guai a chiamarlo facile. Qualcosa, chissà dove, se la legherebbe al dito.",
	},
	["encounter_end.w15.won.009"] = {
		"Ha funzionato? Ha funzionato. Meglio non farsi domande.",
		"È andata bene. Tutta quanta. Non mi fido, ma me la prendo.",
		"È andata bene sul serio. Piano, prima che se ne accorga.",
	},
	["encounter_end.w15.won.010"] = {
		"Esattamente come da piano. Grosso modo. Salvo tutto il resto.",
		"Da manuale. Con qualche pagina strappata, ma da manuale.",
	},
	["encounter_end.w15.won.011"] = {
		"Lo si dica pure: con {encounter} il conto è chiuso.",
		"A chi lo chiede lo dirò chiaro: questa è vinta.",
	},
	["encounter_end.w15.won.012"] = {
		"Grazie. A ognuno di voi. Davvero.",
		"Da {g:solo|sola} non ce l'avrei mai fatta. Grazie.",
		"Vi ringrazio. Sono in debito con ciascuno di voi.",
	},
	["encounter_end.w15.won.013"] = {
		"Noi uno, {encounter} zero. Tengo il conto.",
		"Un punto per noi. Me lo segno.",
	},
	["encounter_end.w15.won.014"] = {
		"conta i volti intorno a sé, poi li riconta per sicurezza.",
		"passa da un volto all'altro, spuntandoli uno per uno in silenzio.",
	},
	["encounter_end.w15.won.015"] = {
		"Le spalle mi scendono finalmente dalle orecchie.",
		"Sciogliti. Mascella, mani, tutto. È finita.",
		"Giù le spalle. Aperte le mani. Fatto.",
	},
	["encounter_end.w15.won.016"] = {
		"alza un pugno, e per una volta non {g:gli|le} importa chi guarda.",
		"leva in alto il pugno chiuso, il gesto più antico che ci sia.",
	},
	["encounter_end.w15.won.017"] = {
		"Qualunque cosa ne facciano i bardi, la racconteranno sbagliata.",
		"Un giorno qualcuno ci canterà sopra, e nella canzone nessuno avrà l'aria stanca.",
	},
	["encounter_end.w15.won.018"] = {
		"Sistemata. Bene.",
		"Questa è fatta. Cosa c'è dopo?",
		"Bene. Una di meno.",
	},
	["encounter_end.w15.won.019"] = {
		"Medicatevi, bevete qualcosa, controllate l'equipaggiamento. Poi si parla.",
		"Prima ci si rimette in sesto, poi si festeggia. Chi ha bisogno di cure?",
	},
	["encounter_end.w15.won.020"] = {
		"si tasta da capo a piedi in cerca di pezzi mancanti, e pare quasi {g:sorpreso|sorpresa} di non trovarne.",
		"fa un rapido inventario degli arti. A quanto pare, ci sono tutti.",
		"si controlla le braccia, poi le gambe, poi sogghigna.",
	},
	["encounter_end.w15.won.021"] = {
		"Che se lo ricordi chi c'era. Basta questo, come monumento.",
		"Non serve inciderlo da nessuna parte. Ce l'ho inciso dentro.",
	},
	["encounter_end.w15.won.022"] = {
		"Un po' di fortuna c'è stata. La ringrazio piano, e non ci conto.",
		"In parte era bravura, in parte no. So bene quale parte allenare.",
	},
	["encounter_end.w15.won.023"] = {
		"Qualcuno, chissà dove, riposa più tranquillo per questo e non saprà mai perché.",
		"Gente che non conoscerò mai è più al sicuro. Non lo saprà. Va bene così.",
	},
	["encounter_end.w15.won.024"] = {
		"Ah! Risposta data, e con gli interessi!",
		"Questa è per ogni livido preso per arrivare fin qui!",
		"Questo sì che è un lavoro fatto bene!",
	},
	["encounter_end.w15.won.025"] = {
		"Chi ha battuto le palpebre si è perso il meglio. Cioè la mia parte, ovviamente.",
		"Avete visto? Ditemi che qualcuno ha visto.",
		"Qualcuno lo scriva, prima che cominci a migliorarlo io.",
	},
	["encounter_end.w15.won.026"] = {
		"si siede lì dov'è e lascia che siano gli altri a esultare.",
		"si lascia cadere sul primo appoggio a portata e incoraggia la festa con un cenno, senza alzarsi.",
	},
	["encounter_end.w15.won.027"] = {
		"Contro {encounter} ha vinto la testardaggine. Tutta qui la storia.",
		"Testardaggine: ancora imbattuta.",
	},
	["other_action.w15.duel.001"] = {
		"Una sfida, così, dal nulla. C'è chi saluta e c'è chi vuole sapere chi finisce a terra per primo.",
		"Nessuno sfida qualcuno che trova noioso. Lo prendo come un complimento, qualunque cosa risponda.",
	},
	["other_action.w15.duel.002"] = {
		"Vuoi mettermi alla prova? Che coraggio. O che noia, chissà.",
		"Un duello. Dammi un momento per capire se la fortuna è dalla mia.",
		"È una sfida o un modo molto cerimonioso di chiedere un livido?",
	},
	["other_action.w15.duel.003"] = {
		"Il duello pone una domanda piccola e pulita. Senza rancore, senza premio: solo una risposta.",
		"Strano come basti una sfida per affilare tutto in un colpo: lo sguardo, le mani, il silenzio attorno.",
	},
	["other_action.w15.duel.004"] = {
		"fa rotolare le spalle davanti alla sfida, soppesandola come una moneta di dubbio valore.",
		"esamina la sfida con l'aria di chi rilegge un conto per la seconda volta.",
	},
	["other_action.w15.duel.005"] = {
		"Hai chiesto come si deve. Avrai una risposta come si deve.",
		"Una sfida leale merita una risposta leale. Concedimi un istante.",
	},
	["other_action.w15.duel.006"] = {
		"{other}, con la voglia di chiudere il conto. Come se tra due rivali un conto restasse mai chiuso.",
		"Certo che sei tu a chiederlo. Vinca chi vinca, non sarà l'ultima parola, e lo sai.",
	},
	["other_action.w15.duel.007"] = {
		"Un duello, proprio da quella persona. Una lotta leale è l'ultima cosa che mi aspetto, quindi mi aspetto tutto il resto.",
		"Le regole di un duello proteggono poco. Con questa persona mi fido più delle regole che della mano che le offre.",
	},
	["other_action.w15.duel.008"] = {
		"Perché proprio io? Prima rispondi a questo.",
		"Vorrei sapere che cosa stai chiedendo davvero.",
	},
	["other_action.w15.duel.009"] = {
		"C'è qualcosa di quasi riposante in uno scontro che non conta niente. Nessuno deve odiare nessuno.",
		"Una lotta senza cattive intenzioni. Al mondo ne servirebbero di più, e molte meno dell'altro tipo.",
	},
	["other_action.w15.duel.010"] = {
		"Se si fa, chi perde dice una cosa gentile su chi vince. Ad alta voce.",
		"Ah! La tua faccia tosta la accetto. Sul duello ci devo ancora pensare.",
		"Una regola sola: dopo, nessuno tiene il broncio. Da nessuna delle due parti.",
	},
	["other_action.w15.duel.011"] = {
		"accoglie la sfida con un cenno lento e formale, di quelli che per ora non promettono nulla.",
		"prende atto della sfida con una lieve inclinazione del capo, senza lasciar trasparire niente.",
	},
	["other_action.w15.invite.001"] = {
		"Qualcuno mi vuole con sé. Già questo rende lo zaino un po' più leggero, qualunque cosa decida.",
		"Un invito. Fa piacere che qualcuno ci abbia pensato, prima ancora di sapere a che scopo.",
		"Essere {g:invitato|invitata} è una cosa piccola. Ci faccio caso ogni volta.",
	},
	["other_action.w15.invite.002"] = {
		"Qual è il piano, e quanto è brutto?",
		"Prima di rispondere: dove si va, e per quanto?",
		"Dimmi a cosa ti servo. Poi ti dirò se sono la persona giusta.",
	},
	["other_action.w15.invite.003"] = {
		"Ogni gruppo ha bisogno di qualcuno. Il difficile è capire quale qualcuno pensano che io sia.",
		"{g:Invitato|Invitata}. O il mio nome corre più veloce di me, o mancano braccia.",
	},
	["other_action.w15.invite.004"] = {
		"guarda l'invito, poi il proprio zaino, poi torna a guardare l'invito.",
		"indugia sull'invito col pollice sospeso, come a saggiare il peso della compagnia.",
	},
	["other_action.w15.invite.005"] = {
		"In solitudine è tutto semplice. E anche molto silenzioso. L'invito resta lì, in attesa che io scelga.",
		"Compagnia vuol dire il passo degli altri, gli errori degli altri. E qualcuno che ti guarda le spalle, mentre tu guardi le sue.",
	},
	["other_action.w15.invite.006"] = {
		"Io? Ci penso volentieri. Dammi un attimo per fingere di avere da fare.",
		"Lo chiedi a me? Cercherò di non sembrare troppo {g:contento|contenta}.",
	},
	["other_action.w15.invite.007"] = {
		"{other} mi invita. Forse in buona fede. Vorrei comunque sapere perché proprio adesso.",
		"Fra tutte le persone che potevano chiedermelo. O qualcosa è cambiato, o qualcosa vogliono.",
	},
	["other_action.w15.invite.008"] = {
		"sorride all'invito di {other}, come se lo aspettasse da un po'.",
		"scuote la testa con affetto: è ovvio che sull'invito ci sia quel nome.",
	},
	["other_action.w15.invite.009"] = {
		"Avrò voce in capitolo sul piano, o solo su chi porta il bottino?",
		"Gentile da parte tua. Spero non sia perché nessun altro ha risposto.",
	},
	["other_action.w15.invite.010"] = {
		"Ogni strada che valga la pena è stata aperta da gente che si chiedeva di camminare insieme. Difficile liquidarlo alla leggera.",
		"Una persona sola fa molto. Un pugno di persone che si fidano l'una dell'altra fa qualcosa che si ricorda.",
	},
	["other_action.w15.invite.011"] = {
		"lascia l'invito sospeso per un momento, come si lascia aperta una porta prima di varcarla, o no.",
		"considera l'invito a labbra strette, senza fretta in un senso o nell'altro.",
	},
	["other_action.w15.nod.001"] = {
		"Un gesto verso di me. Amichevole o no, qualcuno mi ha {g:notato|notata}, ed è metà di quel che tutti vogliono.",
		"Qualunque cosa volesse dire, era per me. Non è poco.",
	},
	["other_action.w15.nod.002"] = {
		"risponde al gesto con uno dei suoi, misurato sulla stessa scala.",
		"ricambia il gesto con la stessa moneta, né più né meno.",
	},
	["other_action.w15.nod.003"] = {
		"Altrettanto a te!",
		"Ah! L'ho visto. Consideralo ricambiato.",
		"Ricevuto, e gradito.",
	},
	["other_action.w15.nod.004"] = {
		"Piccole cortesie, fatte quando nulla è dovuto. Sono quelle che durano.",
		"Nessuno era obbligato. Per questo conta.",
	},
	["other_action.w15.nod.005"] = {
		"Facciamo che era un gesto educato. Risparmia un sacco di guai.",
		"Delizioso. Qualunque cosa fosse.",
	},
	["other_action.w15.nod.006"] = {
		"inclina la testa verso {other}: messaggio ricevuto, e restituito con gli interessi.",
		"alza una mano verso il volto noto, la piccola risposta di chi conosce le abitudini dell'altro.",
	},
	["other_action.w15.nod.007"] = {
		"Un gesto di {other}. Mi piacerebbe sapere quanto mi costa.",
		"Quando quella persona fa un gesto, cerco prima che cosa c'è sotto.",
	},
	["other_action.w15.nod.008"] = {
		"La gente parla in mille modi senza dire una parola. Qualcosa è gentile, qualcosa è rumore, e si impara a distinguere.",
		"Neanche una parola, solo quello. Quasi tutto ciò che passa tra le persone non viene mai detto.",
	},
	["other_action.w15.nod.009"] = {
		"Era per me? Allora lo prendo.",
		"Per me? {g:Lusingato|Lusingata} od {g:offeso|offesa}, non ho deciso quale delle due.",
	},
	["other_action.w15.nod.010"] = {
		"china il capo in risposta, con la stessa gravità che si riserva ai saluti tra ambasciatori.",
		"risponde con un piccolo inchino cerimonioso, perché il momento non passi inosservato.",
	},
	["other_action.w15.nod.011"] = {
		"Mi resterà addosso per un po'. Buffo quanto poco basti.",
		"Strano quanto poco serva per sollevare l'umore.",
	},
	["other_action.w15.nod.012"] = {
		"inarca un sopracciglio davanti al gesto, e lo mette da parte per dopo.",
		"sbatte le palpebre davanti al gesto, poi fa un cenno lento e indecifrabile.",
	},
	["other_action.w15.quest.001"] = {
		"Accettato. Adesso è mio, ed è strano dirlo di un guaio che era di qualcun altro.",
		"Un attimo fa era un problema di qualcun altro. Basta un sì, e cambia tutto.",
	},
	["other_action.w15.quest.002"] = {
		"Lascia fare a me.",
		"Consideralo fatto. Prima o poi.",
		"Me ne occupo io. Nel frattempo, niente pensieri.",
	},
	["other_action.w15.quest.003"] = {
		"ripete la richiesta muovendo appena le labbra, per essere {g:sicuro|sicura} di averla capita.",
		"archivia la richiesta con un cenno breve, da persona d'affari.",
	},
	["other_action.w15.quest.004"] = {
		"Sembra sempre semplice, quando lo spiega qualcun altro. Sempre.",
		"Nessuno affida un incarico dicendo 'sarà terribile'. Lasciano che tu lo scopra per conto tuo.",
	},
	["other_action.w15.quest.005"] = {
		"Chi chiede aiuto ammette di non farcela da sé. Anche questo richiede qualcosa.",
		"Chiedere costa orgoglio. Essere {g:interpellato|interpellata} costa tempo. Mi pare uno scambio equo.",
	},
	["other_action.w15.quest.006"] = {
		"E se va storto, io qui non ci sono mai {g:stato|stata}.",
		"C'è qualche clausola nascosta che dovrei conoscere?",
	},
	["other_action.w15.quest.007"] = {
		"fa un cenno verso {other}, mentre pensa già da dove cominciare.",
		"si sistema lo zaino più in alto, come si fa quando all'improvviso c'è più da portare.",
	},
	["other_action.w15.quest.008"] = {
		"Qualcuno mi ha appena affidato qualcosa che ha a cuore. Preferirei non tradire quella fiducia.",
		"Una richiesta è un piccolo atto di fede. Merita più di un'alzata di spalle.",
	},
	["other_action.w15.quest.009"] = {
		"Chiesto con garbo o abbaiato, un compito pesa uguale una volta che è mio.",
		"Che {other} abbia sorriso o fatto il muso conta poco, ormai. Il lavoro se ne infischia delle buone maniere.",
	},
	["other_action.w15.quest.010"] = {
		"Affare fatto. Torno con buone notizie, o almeno con una bella storia.",
		"D'accordo. Con un po' di fortuna tornerò con notizie che valga la pena di sentire.",
	},
	["other_action.w15.quest.011"] = {
		"Una promessa fatta, per piccola che sia. Hanno il vizio di pesare più di quanto sembri.",
		"Dire di sì è un attimo. Mantenerlo è la parte lunga.",
	},
	["other_action.w15.quest.012"] = {
		"accoglie l'incarico con l'espressione solenne di chi non ha ancora sentito i dettagli.",
		"annuisce con gravità, l'immagine stessa dell'affidabilità, almeno per ora.",
	},
	["other_action.w15.trade.001"] = {
		"Uno scambio offerto. Mani tese, occhi sulla merce, la fiducia tenuta da parte.",
		"Prima lo scambio, l'amicizia dopo, se mai. Alla merce non importa.",
	},
	["other_action.w15.trade.002"] = {
		"Che cosa offri, e che cosa credi che io abbia?",
		"Prima mostra il tuo. Non per sfiducia. Per abitudine.",
		"Vediamo. E non sventolarlo come se fosse l'ultimo al mondo.",
	},
	["other_action.w15.trade.003"] = {
		"si sporge a esaminare l'offerta, con gli occhi socchiusi di chi sa contrattare.",
		"controlla l'offerta, poi la ricontrolla, come fa sempre chi è prudente.",
	},
	["other_action.w15.trade.004"] = {
		"Tutti hanno qualcosa di cui liberarsi e qualcosa da avere al suo posto. Uno scambio è solo l'incontro di due desideri così.",
		"In ogni scambio qualcuno è convinto di averci guadagnato. Nel migliore dei casi, tutti e due.",
	},
	["other_action.w15.trade.005"] = {
		"Vediamo che cos'hai. Se è giusto, è giusto.",
		"Guardo volentieri. Uno scambio onesto rende facili i saluti.",
	},
	["other_action.w15.trade.006"] = {
		"Buffo come uno scambio di cose possa sembrare uno scambio d'altro. Un po' di fiducia che passa di mano.",
		"Qualunque cosa passi di mano, di solito si porta dietro un po' di buona volontà.",
	},
	["other_action.w15.trade.007"] = {
		"Uno scambio con {other}. Contare tutto due volte, sorridere una volta sola.",
		"Controllerò ogni oggetto come se potesse mordere. Con questa persona è solo buon senso.",
	},
	["other_action.w15.trade.008"] = {
		"si tasta le tasche in una scena di miseria che non convince nessuno.",
		"sfodera la sua faccia più innocente da contrattazione, che di innocente ha ben poco.",
	},
	["other_action.w15.trade.009"] = {
		"Occhio al conto. Ci guardo anch'io, ma tu occhio.",
		"Con calma, così dopo nessuno deve discutere.",
	},
	["other_action.w15.trade.010"] = {
		"Ogni scambio è una piccola tregua: finché la merce sta nel mezzo, nessuno dei due allunga la mano verso altro.",
		"Il baratto è una conversazione in cui nessuno deve parlare la stessa lingua.",
	},
	["other_action.w15.trade.011"] = {
		"Qualcuno vuole qualcosa che ho io. Una sensazione rara, e lusinghiera.",
		"Un'offerta. Bello essere utile senza dover combattere nessuno.",
	},
	["other_action.w15.trade.012"] = {
		"Si scambia? Mostrami qualcosa che valga il disturbo.",
		"Affari, eh? Dai, stupiscimi.",
	},
}, "base_context")
