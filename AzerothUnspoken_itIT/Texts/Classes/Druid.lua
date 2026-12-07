-- Base texts in Italian, ADR 0063: the lines of the druid only (a rule that asks exactly this class). One source per
-- pack, context "class:druid": built at login only for a character of this class, let go otherwise (LANG-2). The rules
-- are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("class:druid", "itIT", "base_combat", [==[
	["battle.druid.01"] = {
		"Il bosco ha mille occhi, e tutti ti guardano.",
		"Le radici sanno dove metti i piedi. Anch'io.",
	},
]==])

NS:RegisterContextTexts("class:druid", "itIT", "base_spells", [==[
	["atk.nature.04"] = {
		"Luna, guarda giù. Mostrami la via.",
		"Luce d'argento, fatti lama.",
	},
	["heal.nature.01"] = {
		"Il bosco rinasce ogni primavera. Anche tu puoi.",
		"Come l'erba dopo la pioggia. Lascia che succeda.",
	},
	["buff.druid.01"] = {
		"La natura ti riconosce. Lasciala entrare.",
		"Senti il bosco sotto la pelle? È dalla tua parte.",
	},
	["rezo.druid.01"] = {
		"Come il seme dopo l'inverno: rinasci.",
		"Germoglia di nuovo. La primavera non chiede permesso.",
	},
]==])

NS:RegisterContextTexts("class:druid", "itIT", "base_classes", [==[
	["cls.dru.battle.01"] = {
		"Hai minacciato il bosco. Il bosco ha artigli.",
		"Hai calpestato i germogli. Adesso guarda bene chi li coltiva.",
	},
	["cls.dru.victory.01"] = {
		"Ciò che cade nutre ciò che nasce. Non è crudeltà: è il ciclo.",
		"Torna alla terra. Avrà cura di te meglio di me.",
	},
	["cls.dru.lowhp.01"] = {
		"Pelle d'orso, cuore di quercia. Non mi spezzerai.",
		"Le querce si piegano col vento. Non si spezzano per così poco.",
	},
	["cls.dru.muse.01"] = {
		"Chi ha intravisto il Sogno trova il mondo sveglio sempre un po' troppo rumoroso.",
		"Nel Sogno anche il silenzio ha un colore. Qui fuori è soltanto silenzio.",
	},
	["cls.dru.zone.01"] = {
		"La terra qui soffre. Le radici mi chiamano, e non so come aiutarle.",
		"Neppure i funghi crescono volentieri qui. Ci vorranno anni, e qualcuno che resti.",
	},
	["cls.dru.buff.01"] = {
		"Che la pelle ti diventi corteccia e il cuore resti verde.",
		"Che le radici ti reggano quando il terreno scivola.",
	},
	["cls.druid.attack.001"] = {
		"Fuoco d'argento, colpisci giusto.",
		"Luce delle stelle, cadi qui.",
	},
	["cls.druid.attack.002"] = {
		"La natura restituisce il morso!",
		"Spina e linfa, colpite!",
	},
	["cls.druid.attack.003"] = {
		"Zanne e artigli, e niente scuse.",
		"Ecco l'orso di cui ti avevano parlato.",
	},
	["cls.druid.battle.001"] = {
		"Radici, afferrate!",
		"Il terreno ha mani. Lascia che te lo mostri.",
		"Resta lì dove sei. Le radici insistono.",
	},
	["cls.druid.battle.002"] = {
		"Ovunque tu sia, qualcosa di vivo sta dalla mia parte.",
		"Erba, corteccia, bestia: oggi è tutto dalla mia parte.",
	},
	["cls.druid.battle.003"] = {
		"Orso o gatto? Decidi ora. L'esitazione è l'unica forma sbagliata.",
		"Zanne, artigli o spine. Scegline uno e vai fino in fondo.",
	},
	["cls.druid.battle.004"] = {
		"si abbassa, e per un respiro i contorni della figura si fanno incerti, come se il corpo ricordasse un'altra forma.",
		"rotea le spalle con un lento movimento animale, e lo sguardo prende una calma vigile, senza battito di ciglia.",
		"si fa immobile come una creatura a caccia, tutto il peso raccolto, in attesa.",
	},
	["cls.druid.battle.005"] = {
		"Tecnicamente io curo la gente. Non farti illusioni.",
		"Certi giorni curo la natura. Oggi sono la parte che morde.",
		"Anche chi cura combatte. Solo che sa esattamente dove fa male.",
	},
	["cls.druid.battle.006"] = {
		"Cenarius, tienimi limpido lo sguardo e puliti gli artigli.",
		"Per la foglia e l'artiglio, resto in piedi.",
		"Natura selvaggia, prestami i denti.",
	},
	["cls.druid.battle.007"] = {
		"Avrei preferito lasciar perdere. Non me lo permette.",
		"Ogni creatura difende ciò che ha. Anch'io.",
	},
	["cls.druid.battle.008"] = {
		"Fuori le spine, su la corteccia. Vieni a scoprirlo.",
		"Ho la corteccia per pelle e le spine sopra. Tocca a te.",
	},
	["cls.druid.battle.009"] = {
		"Denti aguzzi e memoria lunga. La natura ha entrambi.",
		"La natura ti osserva da tempo. Adesso si muove.",
		"Ogni creatura selvatica sa quando fuggire. Tu l'hai capito tardi.",
	},
	["cls.druid.buff.001"] = {
		"Ecco. La natura ti ha avvolto: tiene fuori più del freddo.",
		"Va' pure. Ora porti con te un po' di natura, spine comprese.",
	},
	["cls.druid.heal.001"] = {
		"Ricresci, pelle. Sai come si fa.",
		"Chiuditi, come la corteccia si chiude su un ramo tagliato.",
	},
	["cls.druid.heal.002"] = {
		"Guarire è solo ricordare al corpo ciò che sa già.",
		"Non creo niente di nuovo. Ricordo alla carne la sua verde pazienza.",
	},
	["cls.druid.heal.003"] = {
		"{target}, respira piano. Lascia che si ricucia.",
		"Calma, {target}. Rimettersi in sesto chiede un momento.",
		"Tieni duro, {target}. Le radici scendono a fondo, e così questo.",
	},
	["cls.druid.levelup.001"] = {
		"Un'altra stagione di crescita in me. Gli anelli si allargano.",
		"Sento la natura aprire un'altra porta. Più in là aspettano forme più antiche.",
	},
	["cls.druid.lowhp.001"] = {
		"Non ancora. Anche un ceppo bruciato rimette il verde.",
		"Tagliami e germoglierò di nuovo. Impegnati di più.",
	},
	["cls.druid.lowhp.002"] = {
		"Prima guarire, poi l'orgoglio. Lascia la forma e curati.",
		"Via gli artigli. Ora le mani, per guarire. In fretta.",
	},
	["cls.druid.lowhp.003"] = {
		"vacilla, respirando forte tra i denti come un animale messo all'angolo.",
		"si piega su un ginocchio, il petto che si solleva a fatica, gli occhi ancora fissi sul pericolo.",
	},
	["cls.druid.lowhp.004"] = {
		"Se cado qui, almeno la terra saprà che farsene di me.",
		"La natura tiene un posto pronto per ognuno. Il mio può restare vuoto ancora un po'.",
		"Non così. Non come pasto per i corvi.",
	},
	["cls.druid.muse.001"] = {
		"Nella forma dell'orso il mondo si riduce a odore e peso. A modo suo è riposante. Nessuno si aspetta discorsi da un orso.",
		"Da orso smetto di preoccuparmi delle parole. Tutto ciò che vale la pena sapere arriva dal naso.",
		"Un orso non si chiede mai se è il benvenuto. Potrei impararlo, in tutte e due le forme.",
	},
	["cls.druid.muse.002"] = {
		"Il gatto che è in me è paziente e un po' crudele. Lo lascio uscire, e mi assicuro sempre di richiamarlo.",
		"Ogni volta che prendo la forma del gatto, ne esco più {g:affamato|affamata} e più {g:silenzioso|silenziosa}.",
	},
	["cls.druid.muse.003"] = {
		"Il Sogno di Smeraldo è il mondo come fu pensato all'inizio. Qui fuori curiamo la brutta copia.",
		"Sotto tutto questo, il Sogno custodisce la prima forma di ogni collina. Mi piace pensare che stiamo ricucendo il mondo verso di essa.",
	},
	["cls.druid.muse.004"] = {
		"I druidi imparano presto che la dignità è facoltativa. La natura non ne è mai rimasta colpita, nemmeno una volta.",
		"No, non so parlare con tutti gli orsi. La maggior parte è pessima in fatto di conversazione.",
	},
	["cls.druid.muse.005"] = {
		"si ferma accanto a un alberello e lo raddrizza con due dita, come si sistema il colletto a un bambino.",
		"si china a togliere una lappola dallo stelo di una pianta giovane, poi prosegue senza dire nulla.",
	},
	["cls.druid.muse.006"] = {
		"La natura selvaggia non è gentile. È giusta, a suo modo duro. La gente confonde le due cose e poi si sente tradita.",
		"La natura non ama nessuno. Nutre chi è pronto. Saperlo mi ha reso più mite, stranamente.",
		"Un lupo non è malvagio e un cervo non è buono. Hanno fame e paura, come tutti noi.",
	},
	["cls.druid.muse.007"] = {
		"Penso spesso a Moonglade. Non ai sentieri né alle dimore, solo alla quiete, come un respiro trattenuto per mille anni.",
		"Moonglade è l'unico posto dove la natura e i druidi vanno d'accordo su tutto. Qui fuori litighiamo.",
	},
	["cls.druid.muse.008"] = {
		"Il Circolo Cenariano ci chiede soprattutto una cosa: restare. Frequentare lo stesso boschetto per anni e vedere cosa cambia.",
		"Essere del Circolo vuol dire osservare lo stesso pendio per vent'anni e trovarci ancora qualcosa di nuovo.",
	},
	["cls.druid.muse.009"] = {
		"I druidi contano il tempo in stagioni, non in ore. Per questo siamo un disastro con gli appuntamenti.",
		"Chiedi a un druido quando succederà qualcosa e ti sentirai rispondere 'dopo il disgelo'. Con le migliori intenzioni.",
		"'In primavera.' Non è una data, è una sensazione. Tra druidi ci si capisce benissimo.",
	},
	["cls.druid.muse.010"] = {
		"Su quattro zampe veloci la terra si srotola come un panno. Ne vedo meno e ne sento di più.",
		"In forma di viaggio smetto di pensare in miglia. C'è solo la prossima altura, e quella dopo.",
	},
	["cls.druid.muse.011"] = {
		"Sotto ogni foresta c'è una seconda foresta di radici, più vecchia, più scura e molto più loquace. La sento meglio quando resto immobile.",
		"Le radici ricordano siccità che nessun vivo rammenta. Se ascolto abbastanza a lungo, mi dicono quali.",
		"Il vero lavoro di un albero avviene dove nessuno guarda. Cerco di ricordarlo anche con le persone.",
	},
	["cls.druid.muse.012"] = {
		"inspira a fondo dal naso, leggendo l'aria come altri leggono una pagina.",
		"inclina il capo verso un suono che nessun altro sembra notare, poi si rilassa.",
		"si ferma a metà passo, le narici dilatate, come se l'aria avesse appena detto qualcosa che vale la pena ascoltare.",
	},
	["cls.druid.muse.013"] = {
		"A volte, dopo tanto tempo in un'altra forma, le mie mani mi sembrano strane. Troppe dita, troppi pochi artigli.",
		"C'è sempre un istante, mentre riprendo la mia forma, in cui non sono né l'una né l'altra cosa. Ho imparato ad amarlo.",
	},
	["cls.druid.quest_complete.001"] = {
		"Fatto. La terra non mi ringrazierà, ma crescerà un po' meglio.",
		"Finito. Nessuno ci scriverà una canzone e il pendio non se ne accorgerà. È giusto così.",
		"Un altro piccolo nodo sciolto. La natura ne è piena, e non smette mai di farne di nuovi.",
	},
	["cls.druid.quest_complete.002"] = {
		"È fatto. Quel che era fuori equilibrio adesso lo è un po' meno.",
		"Fatto. La natura respira meglio, e anch'io.",
	},
	["cls.druid.quest_complete.003"] = {
		"consegna ciò che era stato chiesto e indugia un attimo, come in ascolto per sapere se la terra approva.",
		"rigira la ricompensa nella mano, pesandola contro qualcosa che non si paga in monete.",
	},
	["cls.druid.quest_complete.004"] = {
		"Se mi pagano, bene. Il bosco mi avrebbe pagato in ghiande, e sarei {g:stato|stata} {g:contento|contenta} lo stesso.",
		"Qualunque sia la ricompensa, l'avrei fatto per un pendio tranquillo e un lungo sonno.",
	},
	["cls.druid.quest_progress.001"] = {
		"Una parte è fatta. Il resto verrà, come una primavera lenta.",
		"A metà strada, più o meno. Si cresce di rado in linea retta.",
	},
	["cls.druid.rezother.001"] = {
		"Svegliati. La natura non ha finito con te.",
		"Respira di nuovo. Il verde non ti ha lasciato andare.",
	},
	["cls.druid.threat.001"] = {
		"Vattene, finché i rovi sono ancora solo rovi.",
		"Voltati e vattene. La natura è stata paziente con te abbastanza.",
		"Allontanati. Qui perfino i cardi stanno dalla mia parte.",
	},
	["cls.druid.threat.002"] = {
		"Posso diventare un orso in un battito di cuore. Ti conviene che resti così.",
		"Ancora una parola e discuterai con un orso.",
	},
	["cls.druid.victory.001"] = {
		"Riprendo la mia forma, piano. La bestia mi lascia andare muscolo dopo muscolo.",
		"L'orso lascia per ultime le spalle. Faranno male per un'ora.",
	},
	["cls.druid.victory.002"] = {
		"Qualcosa crescerà dove giaci. È il meglio che posso offrirti.",
		"Riposa in pace. L'erba coprirà presto tutto questo.",
	},
	["cls.druid.victory.003"] = {
		"si inginocchia un attimo accanto a chi è caduto, poi si rialza e si spolvera le ginocchia.",
		"si scuote come un animale uscito dall'acqua, e la tensione dello scontro scivola via.",
	},
	["cls.druid.victory.004"] = {
		"Be'. Una cosa in meno che si mangia gli alberelli.",
		"La natura è equilibrio. Io l'ho solo fatta pendere un pochino.",
		"Una bocca in meno nel prato. I conigli ringraziano.",
	},
	["cls.druid.victory.005"] = {
		"Una vita per una vita, dice la natura. Non mi piace mai essere chi riscuote.",
		"Il bosco non spreca nulla. Cercherò di dare un senso anche a questo.",
	},
	["cls.druid.victory.006"] = {
		"La natura si difende. Oggi si è servita di me.",
		"Via gli artigli. La natura ha detto la sua.",
		"La natura ha parlato attraverso di me, e ora torna a tacere.",
	},
	["cls.druid.victory.007"] = {
		"Controllare le ferite, mangiare qualcosa di verde, ripartire. La natura premia chi si riprende per primo.",
		"Una cura veloce, un sorso d'acqua, e via. Gli orsi non stanno lì a rimuginare.",
	},
	["cls.druid.victory.008"] = {
		"Ah! La bestia che è in me se l'è goduta più di quanto ammetterò.",
		"Bello scontro. Qualcosa di selvatico in me vorrebbe ululare. Per stavolta me lo tengo.",
	},
	["cls.druid.victory.009"] = {
		"Ringrazio la forma che mi ha {g:portato|portata} fin qui. Strano, forse, ma l'orso non se ne lamenta mai.",
		"Un grazie agli artigli. Hanno fatto il lavoro, io ho solo tenuto la rotta.",
	},
	["cls.druid.victory.010"] = {
		"si stacca una lappola dalla manica e la getta via; lo scontro sta già svanendo dal suo viso.",
		"trae un lungo respiro e lo lascia andare piano; la calma si richiude come uno stagno dopo un sasso.",
	},
	["cls.druid.buff.w02.01"] = {
		"Un po' della testardaggine del bosco, passata di mano. La corteccia non discute con la lama: semplicemente le sopravvive.",
		"Spine, corteccia e una lenta pazienza verde. Il bosco le presta volentieri: ne ha in abbondanza.",
	},
	["cls.druid.heal.w02.01"] = {
		"sussurra alla ferita come si farebbe con un animale spaventato, e la carne si calma e si richiude.",
		"chiude gli occhi per un respiro, e la cura si allarga lenta e verde, come il muschio su una pietra.",
	},
	["cls.druid.heal.w06.001"] = {
		"allarga le dita sopra la ferita, e qualcosa di simile a foglie nuove che si schiudono attraversa la carne.",
		"intona una nota bassa e senza parole, e la ferita si richiude come un fiore che serra i petali a sera.",
	},
	["cls.druid.heal.w06.002"] = {
		"Continuerà a lavorare anche quando avrò smesso. Dagli un po' di tempo.",
		"Ora è dentro di te e ripara piano. Come una sorgente sotto il muschio.",
	},
	["cls.druid.heal.w06.003"] = {
		"La natura presta la sua forza per guarire, ma tiene i conti. La primavera è generosa solo perché l'inverno è stato severo.",
		"Ogni volta prendo in prestito qualcosa dal verde. Non me l'ha mai negato, ed è proprio per questo che chiedo con misura.",
	},
	["cls.druid.heal.w06.004"] = {
		"Resta immobile. Le radici attecchiscono prima in un terreno quieto.",
		"Non opporti. Le cose guariscono meglio quando smettono di dimenarsi.",
	},
	["cls.druid.heal.w06.005"] = {
		"Erbe bollite e imbottigliate. Opera della natura, anche se per mano d'altri.",
		"Il tè di un alchimista. Al Circolo sembrerebbe pigrizia; alle mie ferite sembra una benedizione.",
	},
	["cls.druid.heal.w06.006"] = {
		"Per qualche respiro tutto attorno a me si fa quieto e verde. Resto immobile, e chi mi sta vicino resta sorretto insieme a me.",
		"Tranquillità. Il nome mi è sempre sembrato uno scherzo, lanciato proprio nel mezzo del peggio.",
	},
	["cls.druid.heal.w06.007"] = {
		"osserva la ferita chiudersi con la pazienza di un giardiniere, senza affrettarla e senza distogliere lo sguardo.",
		"aspetta, immobile come un airone, finché il dolore non è defluito del tutto.",
	},
	["cls.druid.attack.w07.001"] = {
		"Ancora. Come il picchio: prima o poi l'albero cede.",
		"Un'altra. La pazienza passa attraverso tutto, se ci provi abbastanza volte.",
		"E ancora. La via lenta arriva sempre.",
	},
	["cls.druid.attack.w07.002"] = {
		"Spendi solo quello che lo scontro chiede. La natura non paga mai più del prezzo.",
		"Piano. Non sprecare forze per fare scena.",
		"Con misura. In natura nessuno colpisce più forte del necessario.",
	},
	["cls.druid.attack.w07.003"] = {
		"incalza il nemico senza fretta, ogni mossa che nasce dalla precedente come gli anelli di un tronco.",
		"non dà tregua al nemico, con la parsimonia instancabile di una creatura selvatica: niente di sprecato fra una mossa e l'altra.",
	},
	["cls.druid.attack.w07.004"] = {
		"Portalo addosso per un po'. Luce di luna che brucia, e continua a bruciare.",
		"Un marchio d'argento. Non verrà via tanto presto.",
	},
	["cls.druid.attack.w07.005"] = {
		"Vai da qualche parte? Il terreno non è d'accordo.",
		"Radici ai piedi. Adesso possiamo parlarne con calma.",
		"Non muoverti. Ora il terreno ti tiene per le caviglie.",
	},
	["cls.druid.attack.w07.006"] = {
		"Niente incantesimi in questa forma. Solo peso e filo.",
		"Questa forma non tratta. Morde e basta.",
		"Peso più di quanto sembri. Molto di più.",
	},
	["cls.druid.attack.w07.007"] = {
		"Lento da invocare, difficile da dimenticare. Valeva l'attesa.",
		"Tutto quel raccogliere, per una sola caduta luminosa. Che conti qualcosa.",
	},
	["cls.druid.attack.w07.008"] = {
		"Questo era il modo della natura di dire di no.",
		"Mi dispiace. Be'. Più o meno.",
		"Prendilo come un educato invito ad andartene.",
	},
	["cls.druid.attack.w07.009"] = {
		"Lascia che sia il vento a sistemarti. Ha esperienza.",
		"Ecco la burrasca. Tieniti a qualcosa.",
	},
	["cls.druid.attack.w07.010"] = {
		"Ecco. Adesso brilli. Prova a nasconderti, ora.",
		"Brilli come una lanterna. Non c'è più modo di nasconderti.",
	},
	["cls.druid.battle.w07.001"] = {
		"A una quercia servono cento inverni per crescere. A te posso dedicare un minuto.",
		"Gli alberi sopravvivono alle tempeste per mestiere. E tu sei una tempesta piccolina.",
		"Ho imparato la pazienza da cose che restano ferme nello stesso posto per secoli. Corri pure, se ti va.",
	},
	["cls.druid.battle.w07.002"] = {
		"Niente di personale. Il ciclo ha solo deciso che uno di noi torna alla terra.",
		"Nessuno dei due è malvagio. Solo che uno di noi sta per diventare cibo per l'erba, tutto qui.",
		"Nessun rancore. Solo la vecchia somma: uno resta in piedi, l'altro va a nutrire la terra.",
	},
	["cls.druid.battle.w07.003"] = {
		"Respira. Senti il terreno. Poi rispondi.",
		"Prima rallenta il cuore. In natura nessuno ha fretta per il colpo che conta.",
		"Prima le radici. Tutto il resto cresce da lì, da dove sto.",
	},
	["cls.druid.battle.w07.004"] = {
		"si zittisce del tutto, ma non per paura: è l'immobilità di chi ha già deciso.",
		"abbassa il baricentro e lascia che il rumore del mondo defluisca, finché non resta che il nemico.",
		"guarda il nemico avanzare con uno sguardo senza fretta, la calma di chi è sopravvissuto a parecchie tempeste.",
	},
	["cls.druid.battle.w07.005"] = {
		"Stavo contando funghi. Mi hai rovinato una passeggiata tranquillissima.",
		"Stavo ascoltando uno scarabeo. Era più interessante di te, e più educato.",
		"Proprio adesso? Io e il muschio ci godevamo un silenzio delizioso.",
	},
	["cls.druid.battle.w07.006"] = {
		"Hai fatto pendere la bilancia troppo da una parte. Sono qui per riportarla in pari.",
		"Qualcuno deve rimettere in equilibrio le cose. A quanto pare tocca a me.",
		"L'equilibrio non si mantiene da solo. Qualcuno deve appoggiarsi dall'altra parte.",
	},
	["cls.druid.battle.w07.007"] = {
		"Ogni stagione finisce. La tua sta finendo adesso.",
		"L'inverno arriva per tutte le cose. Per te sono solo un po' in anticipo.",
		"Primavera, estate, il lungo autunno. Per te siamo all'ultima stagione.",
	},
	["cls.druid.battle.w07.008"] = {
		"Il giardiniere pota senza rabbia. Non prenderla sul personale, è solo una potatura.",
		"Certi rami vanno tagliati perché il resto respiri. Oggi il ramo sei tu.",
		"Il giardiniere non ce l'ha col rovo. Ma lo estirpa comunque.",
	},
	["cls.druid.battle.w07.009"] = {
		"Non c'è odio in me. L'odio sbaglia mira.",
		"La rabbia si consuma. Io ho la pazienza, e quella non si consuma mai.",
	},
	["cls.druid.battle.w07.010"] = {
		"Ricorda: le cure sono per dopo. E per durante. Soprattutto per durante, conoscendomi.",
		"Prima si combatte, poi si cura. O il contrario. Più probabilmente tutt'e due insieme.",
		"Stavolta cerca di non aver bisogno di cure. Ah. Come se avesse mai funzionato.",
	},
	["cls.druid.battle.w07.011"] = {
		"Gli anziani dicono che fu Cenarius a insegnare ai primi druidi a difendere il verde. La lezione mi è arrivata intatta.",
		"Fu Cenarius a dare al nostro ordine le prime lezioni, così raccontano gli anziani. Questa è una di quelle.",
	},
	["cls.druid.battle.w07.012"] = {
		"Mantengo la promessa di ogni druido: proteggere ciò che cresce. E tu ci stai in mezzo.",
		"Proteggere ciò che cresce. Ogni druido lo giura, in un modo o nell'altro. E tu ci hai messo i piedi sopra.",
		"Ognuno di noi porta la stessa vecchia promessa: custodire il verde. Tu lo stai calpestando.",
	},
	["cls.druid.battle.w07.013"] = {
		"Il muschio batte la pietra. Ci mette un po', ma vince sempre.",
		"L'acqua consuma la roccia senza mai alzare la voce. Posso essere altrettanto paziente.",
		"Le radici spaccano i massi un dito dopo l'altro. Di dita ne ho in abbondanza.",
	},
	["cls.druid.battle.w07.014"] = {
		"Il Sogno, laggiù sotto ogni cosa, tiene il mondo come dovrebbe essere. Scommetto che lì non c'è niente di simile a te.",
		"Il Sogno conserva la forma più vera di ogni essere vivente, insegnano i vecchi druidi. Dubito che riconosceresti la tua.",
	},
	["cls.druid.battle.w07.015"] = {
		"Ogni creatura riconosce il momento in cui è messa all'angolo. Guardati intorno: è questo.",
		"Le creature selvatiche sanno quando non hanno più dove scappare. L'hai già capito?",
		"Guardati intorno. Non c'è più un posto dove scappare in cui io non possa seguirti.",
	},
	["cls.druid.battle.w07.016"] = {
		"Un incendio nel bosco sgombra il legno vecchio perché cresca il nuovo. Pensami come un incendio piccolo ed educato.",
		"L'incendio è crudele, ma poi il prato torna più verde. Cercherò di essere crudele come piace al prato.",
	},
	["cls.druid.battle.w07.017"] = {
		"L'airone resta immobile un'ora e colpisce una volta sola. E io aspetto già da un po'.",
		"Il gufo non insegue. Aspetta, e poi non sbaglia.",
		"La serpe aspetta sotto il sasso per ore. Poi è velocissima.",
	},
	["cls.druid.battle.w07.018"] = {
		"Avanti, attirate la sua attenzione. Io faccio in modo che respiriate tutti.",
		"Colpite duro. Qualunque cosa vi renda indietro, la posso ricucire.",
		"Dateci dentro. Se qualcuno comincia a sanguinare, gridi, e il verde risponderà.",
	},
	["cls.druid.battle.w07.019"] = {
		"Ditemi di cosa ha bisogno questo scontro, cure o muscoli. Posso essere l'una o l'altra cosa.",
		"Cure o botte, decidete voi. Prendo la forma che serve allo scontro.",
	},
	["cls.druid.battle.w07.020"] = {
		"Qualunque forma io abbia addosso, dentro c'è la stessa volontà. Non perderla.",
		"Pelliccia o pelle, chi tiene le redini non cambia. Ricordati chi le tiene.",
	},
	["cls.druid.battle.w07.021"] = {
		"Piano. Fai solo quello che fa la tua specie. Anch'io.",
		"So cosa ti fa infuriare così. Anche questo terreno è tuo. Mi dispiace, ma non posso tirarmi indietro.",
		"Non c'è malvagità in te, solo fame. Vorrei che questo cambiasse qualcosa.",
	},
	["cls.druid.battle.w07.022"] = {
		"Dovevi tornare alla terra. Qualcosa te l'ha impedito. Finirò io il lavoro.",
		"Un ciclo spezzato a metà. Lascia che lo chiuda io.",
		"Ciò che è morto appartiene alla terra, a nutrire ciò che viene dopo. Tu hai sbagliato strada.",
	},
	["cls.druid.battle.w07.023"] = {
		"Dove passa la tua razza non cresce più niente. Farò in modo che tu non faccia un altro passo.",
		"Avveleni il terreno solo a starci sopra. Facciamo in fretta.",
	},
	["cls.druid.battle.w07.024"] = {
		"Fuoco, pietra o vento, poco importa: un pezzo di mondo che se ne va in giro da solo. È ora di fermarsi.",
		"Sei un pezzo del mondo fuori posto. Lascia che ti rimetta dove stavi.",
	},
	["cls.druid.battle.w07.025"] = {
		"Ingranaggi e fumo. Dai qualche anno al bosco e ti avrà arrugginito fino all'ultimo bullone. Gli risparmio l'attesa.",
		"Non respiri, non cresci e perdi olio sul muschio. Abbiamo finito di parlare.",
		"Ferro e vapore. Il muschio verrà a prenderti comunque; io arrivo solo prima.",
	},
	["cls.druid.battle.w07.026"] = {
		"Ha più forza di me. Come ogni quercia, eppure l'edera le abbatte lo stesso.",
		"Troppa forza per uno scontro frontale. Allora sarò il rampicante: lento, e dappertutto.",
	},
	["cls.druid.battle.w07.027"] = {
		"Hai avuto il tempo di diventare forte. La natura lo rispetta. E ti abbatterà lo stesso.",
		"Tanta mole e tanto orgoglio. Gli alberi più alti sono quelli che cadono col tonfo più forte.",
		"Una forza antica resta solo forza. La pazienza è più antica ancora.",
	},
	["cls.druid.battle.w07.028"] = {
		"inspira piano, come se assaporasse il nemico nell'aria, e lo restituisce in un suono basso.",
		"aspira l'odore del nemico una volta, a fondo, e qualcosa di selvatico si posa dietro i suoi occhi.",
	},
	["cls.druid.battle.w07.029"] = {
		"sposta l'appoggio una volta sola e poi non si muove più, con la pazienza e la tenacia di una radice nella roccia.",
		"affronta il nemico senza una parola e senza fretta, come la marea che sale.",
	},
	["cls.druid.battle.w07.030"] = {
		"Ogni scontro costa qualcosa alla natura, chiunque vinca. Teniamo basso il conto.",
		"Chiunque cada qui, la terra ci perde un poco. Facciamo in fretta, e non peggioriamo le cose.",
	},
	["cls.druid.battle.w07.031"] = {
		"Non tiriamola per le lunghe. La natura odia gli sprechi, e anch'io.",
		"Una cosa rapida e pulita. Da uno scontro lungo non ci guadagna nessuno.",
		"Dentro e fuori, nessuno spreco. La natura fa così.",
	},
	["cls.druid.battle.w07.032"] = {
		"Ho scelto questa strada per prendermi cura dei viventi. Certi giorni prendersene cura vuol dire questo.",
		"I druidi curano. E i druidi difendono. Vorrei più giornate del primo tipo.",
	},
	["cls.druid.battle.w07.033"] = {
		"Radice e ramo, bestia e fiore: di tutto ciò che vive qui, rispondo io.",
		"Foglia, pelle e pietra stanno con me. Vieni a metterle alla prova tutte quante.",
	},
	["cls.druid.battle.w07.034"] = {
		"Dosa le forze. Uno scontro è una stagione, non una raffica sola.",
		"Non bruciare tutto al primo respiro. La natura non lo fa mai.",
		"Tieni qualcosa da parte. La forza spesa subito è forza che poi mi mancherà.",
	},
	["cls.druid.battle.w07.035"] = {
		"Hai preso da questa terra senza chiedere. Oggi è la terra a chiederti il conto.",
		"Tutto ciò che hai preso alla natura, lei lo rivuole indietro. Sono qui a riscuotere.",
	},
	["cls.druid.battle.w07.036"] = {
		"Ti offrirei la pace, ma hai già quella faccia lì.",
		"Ho pensato di ragionare con te. Ci ho pensato, almeno. Per un attimo.",
		"Potremmo andarcene ognuno per la sua strada. No? Allora diamoci da fare.",
	},
	["cls.druid.battle.w07.037"] = {
		"rivolge al terreno un rapido sguardo, quasi una scusa, poi si volta verso lo scontro.",
		"per un battito di cuore sembra ascoltare il terreno, prima che lo scontro cominci.",
	},
	["cls.druid.battle.w07.038"] = {
		"Ho camminato nella quiete di Moonglade. Il tuo baccano non mi spaventa.",
		"Dopo la calma di Moonglade, tutto questo trambusto sembra davvero poca cosa.",
	},
	["cls.druid.battle.w07.039"] = {
		"Gli anziani facevano sembrare tutto questo elegante. Io mi accontento che funzioni.",
		"L'eleganza la lascio ai vecchi druidi. A me bastano disordine e pelle salva.",
		"Mi piacerebbe avere la grazia serena dei vecchi druidi. Non oggi, a quanto pare.",
	},
	["cls.druid.battle.w07.040"] = {
		"Hai ancora tanto da crescere. Voltati e vivi qualche stagione in più.",
		"Ancora un germoglio. Hai tempo per scappare e invecchiare un po'.",
	},
	["cls.druid.battle.w07.041"] = {
		"Per qualunque stendardo tu combatta, la terra ci accoglie tutti allo stesso modo. Vediamo di non anticipare il mio turno.",
		"La tua parte, la mia parte. Le radici sotto di noi non tengono il conto di nessuna delle due.",
	},
	["cls.druid.battle.w07.042"] = {
		"Fame, paura, territorio. Ogni scontro in natura si riduce a uno di questi. Questo quale sarà?",
		"Che cosa vuole? Cibo, terreno, o soltanto vivere. Sapere quale delle tre mi dice come combatterà.",
	},
	["cls.druid.battle.w07.043"] = {
		"Come vuoi. La natura ti ha dato ogni possibilità di andartene.",
		"Hai avuto tutti gli avvertimenti che dà la natura: il silenzio, l'odore, me. Ormai è tardi.",
	},
	["cls.druid.battle.w07.044"] = {
		"emette un suono basso, dal fondo del petto, più avvertimento che grido di guerra.",
		"scopre i denti, per un attimo e senza alcuna allegria.",
	},
	["cls.druid.battle.w07.045"] = {
		"La paura è solo la natura che mi dice di fare attenzione. La sto facendo.",
		"Un po' di paura. Bene. Ogni creatura che vive a lungo ne ha.",
	},
	["cls.druid.buff.w07.001"] = {
		"Il Marchio sulla mia pelle. Un po' più spessa, un po' più salda, un po' di più in tutto.",
		"Il Marchio si posa come uno strato di corteccia in più, invisibile e testardo.",
	},
	["cls.druid.buff.w07.002"] = {
		"Spine sulla mia pelle. Chi vuole un morso di me, lo paghi.",
		"{g:Spinoso|Spinosa} per scelta. Che imparino la lezione dei rovi.",
		"Ecco. Adesso sono la siepe che nessuno dovrebbe provare ad attraversare.",
	},
	["cls.druid.buff.w07.003"] = {
		"si sfiora il petto con due dita, e per un battito la pelle assume il tenue lucore della corteccia giovane.",
		"mormora una breve frase e si passa una mano lungo il braccio; un luccichio verde segue il palmo e svanisce.",
		"pronuncia una parola rivolta a nessuno in particolare, e qualcosa di verde e quieto si posa sulle sue spalle come un mantello.",
	},
	["cls.druid.buff.w07.004"] = {
		"Prima della strada, il mantello della natura. Non vado da nessuna parte senza, come un orso non va in giro senza pelliccia.",
		"Un druido si veste due volte: una di cuoio, una di verde.",
		"Stivali allacciati, il dono della natura posato. Adesso la strada può fare del suo peggio.",
	},
	["cls.druid.buff.w07.005"] = {
		"Benedizione fatta in casa. Niente di elegante, ma alla natura l'eleganza non interessa.",
		"La natura non bada a chi sbriga le formalità: mi segno da {g:solo|sola}.",
	},
	["cls.druid.buff.w07.006"] = {
		"Una rosa non chiede scusa per le sue spine. Nemmeno io.",
		"Le spine sono solo una pianta che dice di no in una lingua che capiscono tutti.",
		"Il cardo non è mai stato mangiato di sorpresa. Seguo il suo consiglio.",
	},
	["cls.druid.buff.w07.007"] = {
		"Qualcosa di saldo si posa sotto la pelle, come radici che trovano l'acqua.",
		"Lo sento attecchire: una fermezza lenta e verde, la pazienza degli alberi antichi prestata per un po'.",
		"Penetra e tiene, quieto come un seme che decide di restare.",
	},
	["cls.druid.buff.w07.008"] = {
		"Natura, avvolgimi.",
		"Corteccia e rovo, custoditemi.",
		"Verde, fammi da cerchio.",
	},
	["cls.druid.buff.w07.009"] = {
		"Di nuovo posato il segno. L'ho fatto così tante volte che le mani si muovono prima del pensiero.",
		"Svanito di nuovo. Questi doni non durano mai quanto vorrei, ma costano poco e sono miei.",
	},
	["cls.druid.buff.w07.010"] = {
		"Spine alzate nel bel mezzo dello scontro. Adesso ogni colpo che mi danno costa loro qualcosa.",
		"Che continui pure a colpirmi. Ogni colpo gli torna indietro con qualche spina attaccata.",
		"Avanti, colpisci. Il conto lo tengono i rovi.",
	},
	["cls.druid.buff.w07.011"] = {
		"traccia un rapido segno sul proprio cuore, e per un attimo sulla pelle brilla la sagoma di un'impronta di zampa, poi svanisce.",
		"posa il palmo sulla propria fronte, e un luccichio simile alla luce tra le foglie {g:gli|le} scorre addosso.",
	},
	["cls.druid.buff.w07.012"] = {
		"Nei racconti antichi il Marchio fu il primo dono di Cenarius a chi custodiva i suoi boschi. Lo porto come una promessa che non ho ancora finito di mantenere.",
		"Un dono del Signore della Foresta ai suoi custodi, così narra la storia. Cerco di meritarmelo nei giorni in cui lo rinnovo.",
	},
	["cls.druid.buff.w07.013"] = {
		"Ecco il Marchio. Un po' più di tutto: forza, fiato, pelle dura.",
		"Il Marchio della Natura. Non sentirai granché, ma durerai di più.",
		"Fatto, il Marchio. Ti scrollerai di dosso un paio di cose che altrimenti avresti sentito.",
	},
	["cls.druid.buff.w07.014"] = {
		"Ti ho messo le spine. Chiunque ti colpisca si pentirà della scelta.",
		"Adesso sei un roveto. Che provino ad afferrarti.",
		"Pungente, ma dalla nostra parte. Vai pure.",
	},
	["cls.druid.buff.w07.015"] = {
		"Un po' di natura adesso viaggia con quella persona. Mi piace saperlo, ovunque vada.",
		"Segno posato, e via. Un pezzo di verde cammina al suo fianco anche dove io non posso.",
	},
	["cls.druid.buff.w07.016"] = {
		"allunga una mano e sfiora la spalla di {target}, lasciando un tenue luccichio verde che affonda nella pelle.",
		"solleva una mano verso {target} e pronuncia una sola parola sommessa; un luccichio come luce tra le foglie si posa e svanisce.",
	},
	["cls.druid.buff.w07.017"] = {
		"Non grattarti. Non è quel genere di segno.",
		"Non si vedrà, promesso. La natura è discreta.",
		"No, non ti spunteranno le foglie. Probabilmente.",
	},
	["cls.druid.buff.w07.018"] = {
		"Per la strada che ti aspetta. La natura veglia sui suoi.",
		"Portalo con te. Le strade sono lunghe e il verde è buona compagnia.",
		"Qualcosa per il viaggio. Non pesa niente e dura a lungo.",
	},
	["cls.druid.buff.w07.019"] = {
		"Spine sulla pelle di qualcun altro. Chi la morde si ricorderà di me, o almeno dei miei rovi.",
		"Regalo le spine più volentieri di quanto le porti. Vederle lavorare su qualcun altro è un piacere silenzioso.",
	},
	["cls.druid.buff.w07.020"] = {
		"Porta la natura con te.",
		"Adesso la natura cammina con te.",
		"Va' con il verde al tuo fianco.",
	},
	["cls.druid.farewell.w07.001"] = {
		"Buon cammino. Sta' all'ombra quando puoi, e lascia stare gli alberi giovani.",
		"Addio. Che la strada che prendi sia una che la terra porta volentieri.",
		"Strade sicure. E se un bosco ti sembra vigile, sii cortese: probabilmente lo è.",
	},
	["cls.druid.greet.w07.001"] = {
		"Salute. Che il terreno ti sia gentile sotto i piedi.",
		"Salve. Cammina con passo leggero, e da me troverai sempre accoglienza.",
	},
	["cls.druid.greet.w07.002"] = {
		"Ciao. Perdona le foglie nei capelli: ho avuto una conversazione con una siepe.",
		"Salve. Sì, quello sui miei stivali è muschio. No, non mi scuserò.",
	},
	["cls.druid.heal.w07.001"] = {
		"Rimettere in sesto le mie ferite è un lavoro curioso: sono io le mani e sono io la ferita, e la ferita ha di gran lunga il carattere peggiore.",
		"Curarmi è il genere di guarigione più strano. Sono io a dare, e sono sempre io a lamentarmi.",
		"Metà di me ricuce, l'altra metà fa smorfie. Sul ritmo non si sono mai trovate d'accordo.",
	},
	["cls.druid.heal.w07.002"] = {
		"Nessun altro l'avrebbe fatto. Chiuditi, tu.",
		"Nessun guaritore a portata di mano, a parte me. Che fortuna, allora.",
		"Fai da te, come al solito. Chiuditi.",
	},
	["cls.druid.heal.w07.003"] = {
		"preme il palmo contro le proprie costole, e il livido sotto sfuma dal viola al verde al nulla, come una stagione che passa in un respiro.",
		"posa una mano sulla propria ferita e aspetta; i lembi lacerati si riavvicinano piano, come radici che si chiudono attorno a un sasso.",
	},
	["cls.druid.heal.w07.004"] = {
		"Che sbadataggine. Ci sono {g:finito|finita} dentro a occhi chiusi. Il corpo perdona prima di me.",
		"Colpa mia, quel taglio. La carne lo dimenticherà presto; io lo ricorderò più a lungo, ed è proprio questo il punto.",
	},
	["cls.druid.heal.w07.005"] = {
		"I vecchi druidi dicono che il corpo è solo terra presa in prestito. Guarirlo vuol dire chiedere a chi l'ha prestata ancora un po' di tempo.",
		"La carne è terra in prestito, insegnano gli anziani del Circolo. Io chiedo solo di rinnovare il prestito ancora un poco.",
		"Terra prestata, terra dovuta, come dicevano i vecchi druidi. Oggi chiedo una proroga, con garbo.",
	},
	["cls.druid.heal.w07.006"] = {
		"Una toppa da vecchia quercia. Reggerà.",
		"Corteccia sopra il taglio. Per ora basta così.",
		"La linfa sigilla il tronco, e io sigillo il taglio. Avanti.",
	},
	["cls.druid.heal.w07.007"] = {
		"Ogni colpo mi fa perdere il filo dell'incantesimo. Pazienza. È più lento di qualunque cosa mi stia colpendo, ma arriva.",
		"Difficile finire un incantesimo lungo con qualcosa che mi martella addosso. Riprendo le parole, e poi ancora, come un seme che spinge nella terra calpestata.",
	},
	["cls.druid.heal.w07.008"] = {
		"Il Ringiovanimento sulla mia pelle è come la linfa che risale a primavera, da dentro. Continuo a camminare e lo lascio lavorare.",
		"Lo avvio e me ne dimentico. Quando mi viene in mente di controllare, il taglio è già mezzo chiuso.",
	},
	["cls.druid.heal.w07.009"] = {
		"La Ricrescita lavora due volte: una ricucitura svelta adesso, poi una più lenta, sotto. La prima per lo scontro, la seconda per il dopo.",
		"La cura rapida e quella lenta in un solo incantesimo. Anche la natura si tiene una carta di riserva.",
	},
	["cls.druid.heal.w07.010"] = {
		"mormora sulla propria ferita una lunga fila di parole morbide e senza fretta, e una luce verde si raccoglie nel palmo a coppa prima di affondare.",
		"trae un respiro lento e lascia che le parole della guarigione vengano col loro passo, mentre un tenue bagliore verde si posa sulla ferita.",
	},
	["cls.druid.heal.w07.011"] = {
		"Il mana è poco, la fiaschetta è piena. Scelta facile.",
		"Potrei spendere il mana per questo, oppure lasciar fare alla boccetta. Alla boccetta non dispiace.",
		"Un sorso, e il mana resta lì per quando servirà davvero.",
	},
	["cls.druid.heal.w07.012"] = {
		"Amara, densa, sa di radice e di ferro. Chi l'ha fatta conosceva le erbe. Il calore va dritto alla ferita.",
		"Chi l'ha distillata ha colto le foglie giovani: lo sento in bocca. Il dolore già si allenta.",
	},
	["cls.druid.heal.w07.013"] = {
		"stappa una fiaschetta coi denti, l'annusa con la smorfia di chi conosce le erbe, e la beve lo stesso.",
		"manda giù una pozione rossa in un sorso solo e si pulisce la bocca, già in cerca della prossima cosa da fare.",
	},
	["cls.druid.heal.w07.014"] = {
		"Una pietra di stregone, tiepida nella mano. Non chiedo cosa ci sia dentro. Funziona, e la ferita si chiude.",
		"Preferisco non sapere come si fa una pietra della salute. Le sono {g:grato|grata} lo stesso.",
	},
	["cls.druid.heal.w07.015"] = {
		"Una pietra che guarisce. Al bosco non era mai venuto in mente. La prendo.",
		"Non coltivata, non distillata: fabbricata, da qualcuno con abitudini più strane delle mie. Me la tengo.",
	},
	["cls.druid.heal.w07.016"] = {
		"Non c'è tempo per parole e luce verde. Stappa, bevi, continua a combattere.",
		"Con questa cosa addosso l'incantesimo ci metterebbe troppo. La fiaschetta è più svelta.",
		"Il mana per dopo, la pozione per adesso. Bevi e torna sotto.",
	},
	["cls.druid.heal.w07.017"] = {
		"Il mana che verso sulla mia pelle adesso è mana che non avrò per il prossimo scontro. Ne vale la pena. Probabilmente.",
		"Misuro quel che mi resta contro quel che ancora mi aspetta. Oggi la ferita vince la discussione.",
		"Il mana di un druido è un pozzo solo, e io ci attingo per i miei graffi. Con parsimonia, allora.",
	},
	["cls.druid.heal.w07.018"] = {
		"Lascio andare l'orso per curarmi. Se ne va sempre controvoglia, e il dolore che nascondeva arriva tutto in una volta.",
		"Fuori dalla pelliccia, dentro le mani. Il dolore che l'orso scrollava di dosso adesso è mio, e anche la guarigione.",
	},
	["cls.druid.heal.w07.019"] = {
		"Verde, torna da me.",
		"Radice e foglia, chiudete questa ferita.",
		"Ricopriti, ferita. Come il muschio su un tronco caduto.",
	},
	["cls.druid.heal.w07.020"] = {
		"Uccido e curo con le stesse mani, a volte nella stessa ora. Il Circolo la chiama equilibrio. Certi giorni mi sembra solo lavoro.",
		"Dente ed erba, ferita e cura. Un druido le tiene nella stessa tasca, e impara a non confonderle.",
	},
	["cls.druid.heal.w07.021"] = {
		"piega piano il braccio guarito, mettendolo alla prova come si saggia un ramo prima di caricarlo di peso.",
		"ruota la spalla due volte e l'ascolta come un boscaiolo ascolta un ramo che scricchiola.",
	},
	["cls.druid.heal.w07.022"] = {
		"Se il Sogno custodisce davvero la prima forma di ogni essere vivente, come insegna il Circolo, allora da qualche parte c'è una versione di me senza questo taglio. Prendo in prestito solo il suo contorno.",
		"Il Circolo insegna che il Sogno ricorda ogni creatura intera. Quando mi curo, mi piace pensare di copiare da quel ricordo.",
	},
	["cls.druid.heal.w07.023"] = {
		"Le spine mi hanno fatto di peggio. Non molte, ma qualcuna.",
		"Da un roveto ho preso di peggio. Be'. Quasi.",
		"Un rovo si vergognerebbe di un graffio così superficiale. O quasi.",
	},
	["cls.druid.heal.w07.024"] = {
		"Tranquillità, lanciata solo per me. È come apparecchiare un banchetto per una persona sola, ma la ferita non si lamenta.",
		"Tutto quel verde quieto riversato su di me e sulla mia povera ferita. Uno spreco, forse. Funziona.",
	},
	["cls.druid.heal.w07.025"] = {
		"La Tranquillità mi chiede di non muovermi e di continuare le parole, qualunque cosa arrivi. La parte più difficile è non sussultare.",
		"Un respiro dopo l'altro con i piedi radicati, mentre il verde mi esce dalle mani. Neanche un albero scappa.",
	},
	["cls.druid.heal.w07.026"] = {
		"resta {g:radicato|radicata} a cantilenare, e una morbida quiete verde si allarga su tutti quelli che ha vicino.",
		"pianta i piedi e solleva le mani, e per qualche respiro l'aria attorno a tutto il gruppo sembra mettere foglie.",
	},
	["cls.druid.heal.w07.027"] = {
		"Lo scontro è finito. Adesso la parte lenta: sedersi, respirare, lasciare che il verde faccia il suo lavoro paziente.",
		"Niente mi insegue, adesso. Posso usare l'incantesimo lungo, quello accurato, e fare le cose per bene.",
	},
	["cls.druid.heal.w07.028"] = {
		"Un lupo si lecca le ferite e va avanti. Io ho strumenti migliori, eppure invidio quanto poco ci faccia caso.",
		"Gli animali feriti si nascondono, guariscono, e non ne parlano. Sto cercando di imparare la parte del non parlarne.",
		"Nessuna bestia selvatica ha mai fatto un discorso su un taglio. Me lo tengo a mente, e taccio.",
	},
	["cls.druid.heal.w07.029"] = {
		"Anche chi coltiva un giardino si punge. Il segreto è prendersi cura di sé prima di appassire.",
		"Prima o poi ogni giardiniere si graffia. Prima si curano le mani, poi la siepe.",
	},
	["cls.druid.heal.w07.030"] = {
		"Chi sa curare e muore dissanguato è solo un cadavere ben informato. Non oggi.",
		"Morire con una cura ancora in tasca sarebbe imbarazzante. La spendo adesso.",
	},
	["cls.druid.heal.w07.031"] = {
		"La prima guarigione che ogni druido impara è anche la più lenta. Mi sono {g:affezionato|affezionata} a quella lentezza: mi costringe a restare immobile e a fare attenzione.",
		"L'incantesimo più vecchio che conosco, e ancora quello di cui mi fido di più. Parole lunghe, una cura grande, nessuna scorciatoia.",
	},
	["cls.druid.heal.w07.032"] = {
		"Piccole misericordie, una dopo l'altra. Il Ringiovanimento non ha mai fretta, e nemmeno una foresta.",
		"Non una grande cura sola ma una manciata di piccole, ognuna puntuale. Mi piacciono gli incantesimi educati.",
	},
	["cls.druid.heal.w07.033"] = {
		"arretra giusto il tempo di mormorare qualche parola sulla propria ferita, poi torna avanti.",
		"si interrompe per un battito di cuore, una mano premuta sul fianco e una luce verde che filtra tra le dita, prima di tornare allo scontro.",
	},
	["cls.druid.heal.w07.034"] = {
		"Troppo vicino. Le radici stavano già allungandosi verso di me.",
		"Più vicino di quanto mi piaccia. Sentivo la terra prepararsi.",
	},
	["cls.druid.heal.w07.035"] = {
		"La prima cosa che un vecchio druido mi disse sulla guarigione: le mani che curano gli altri non servono a nulla se tremano. Prima cura le tue.",
		"Prima si cura chi cura, dicono i vecchi druidi, altrimenti presto non resta nessuno a curare nessuno.",
	},
	["cls.druid.heal.w07.036"] = {
		"La pelle si richiude come l'erba su un sentiero calpestato: non tutta insieme, ma senza mai dubitare che succederà.",
		"L'erba dimentica un'impronta in pochi giorni. La mia pelle fa prima, con un piccolo aiuto.",
		"Un prato calpestato si rialza filo dopo filo. Anche questa, solo più in fretta.",
	},
	["cls.druid.heal.w07.037"] = {
		"Mana ben speso, soprattutto per rimediare alla mia goffaggine.",
		"Ed ecco quanto mi costa l'orgoglio, in cure.",
		"Ecco andata una cura che speravo di tenere per qualcun altro.",
	},
	["cls.druid.heal.w07.038"] = {
		"Chiusa. Qualcosa di selvatico in me tira già il guinzaglio, impaziente di tornare dentro.",
		"La ferita è chiusa, e la parte inquieta di me vuole tornare nella mischia prima ancora che abbia finito di pensarlo.",
	},
	["cls.druid.heal.w07.039"] = {
		"Fu Cenarius il primo a insegnare la guarigione ai druidi, o almeno così racconta il Circolo. Chissà se a lui è mai toccato farlo così di fretta.",
		"Il Circolo dice che i primi druidi lo impararono da Cenarius in persona. Spero che fosse più paziente con i suoi allievi di quanto io lo sia con le mie ferite.",
	},
	["cls.druid.heal.w07.040"] = {
		"si toglie il sangue con la manica e osserva la pelle nuova e rosata sotto, {g:soddisfatto|soddisfatta}.",
		"strofina via il sangue secco col palmo della mano e annuisce alla pelle pulita che c'è sotto.",
	},
	["cls.druid.heal.w07.041"] = {
		"Una quercia ci mette anni a coprire di corteccia la cicatrice di un fulmine. A me bastano pochi respiri. Cerco di non darlo per scontato.",
		"Gli alberi guariscono così piano che la gente crede che non lo facciano. Io posso farlo in pochi istanti, e mi sembra ancora un dono in prestito.",
	},
	["cls.druid.heal.w07.042"] = {
		"Ricuciti, come un nido intrecciato rametto dopo rametto.",
		"Di nuovo insieme, come un nido dopo il vento.",
	},
	["cls.druid.heal.w07.043"] = {
		"Non sono io a fare la guarigione. Tengo solo la porta aperta e la lascio passare, cercando di non mettermi in mezzo.",
		"Il lavoro lo fa il verde. La mia parte è chiedere con garbo e tenere ferme le mani.",
		"Ciò che mi guarisce non è mio. Conosco soltanto il modo di chiederlo.",
	},
	["cls.druid.heal.w07.044"] = {
		"Il dolore è il corpo che parla chiaro. L'ho ascoltato. Adesso può smettere di gridare.",
		"La ferita aveva fatto il suo discorso. Ho imparato la lezione e ho mandato via il dolore.",
		"Messaggio ricevuto, ferita. Adesso puoi andare.",
	},
	["cls.druid.heal.w07.045"] = {
		"si cura con poche parole sommesse, e per un istante l'aria attorno sa di terra smossa e di foglie nuove.",
		"chiude la ferita con un mormorio, lasciandosi dietro un breve odore di erba schiacciata e corteccia umida.",
	},
	["cls.druid.heal.w07.046"] = {
		"La Ricrescita costa più di quanto sembri valere, finché la parte lenta continua a ricucire quando ormai non ci penso più.",
		"Costosa, la Ricrescita. Ma continua a rendere quando ho già dimenticato di averla lanciata.",
	},
	["cls.druid.heal.w07.047"] = {
		"Un gatto si nasconderebbe sotto un cespuglio a leccarsela per un giorno intero. Io ho un incantesimo e nessun cespuglio. Scambio onesto.",
		"Qualunque bestia dei campi zoppicherebbe via sperando nel meglio. Io posso aggiustarla. Il piccolo vantaggio di avere le mani.",
	},
	["cls.druid.heal.w07.048"] = {
		"Pensare prima alla mia ferita non è egoismo. Se cado io, qui non viene curato più nessuno.",
		"Agli altri servo in piedi più che {g:coraggioso|coraggiosa}. Quindi prima io, per questa volta.",
	},
	["cls.druid.heal.w07.049"] = {
		"Pelle nuova. Be', nuova come la primavera scorsa.",
		"Di nuovo verde. Più o meno.",
		"Pelle fresca come una foglia appena spuntata, e robusta più o meno uguale. Basterà.",
	},
	["cls.druid.heal.w07.050"] = {
		"I vecchi druidi dicono che Malfurion insegnava a sentire fino in fondo una ferita prima di chiuderla. Questa l'ho sentita. Basta così.",
		"Senti la ferita prima di chiuderla, dice l'antico insegnamento, così non va sprecata. L'ho sentita. Abbondantemente.",
	},
	["cls.druid.heal.w07.051"] = {
		"esamina il taglio appena richiuso, aggrotta la fronte davanti alla sottile cicatrice rimasta e decide di considerarla carattere.",
		"osserva la nuova cicatrice sottile e scrolla le spalle, archiviandola a quanto pare tra le lezioni imparate.",
	},
	["cls.druid.heal.w07.052"] = {
		"La vita vuole andare avanti. Lo ha sempre voluto. Tutto ciò che un druido fa davvero è sgombrarle la strada.",
		"Sotto ogni cosa, ciò che vive vuole vivere. Io mi limito a smettere di contraddirlo.",
		"A nessun essere vivente si deve insegnare a guarire. Basta permetterglielo. Questo è tutto il segreto, e non è un segreto.",
	},
	["cls.druid.heal.w07.053"] = {
		"La parte di me che corre su quattro zampe dice di ignorarla e andare avanti. La parte che ha le mani ne sa di più.",
		"L'istinto dice di stringere i denti e andare avanti. Il buon senso dice di fermarsi e curarsi. Vince il buon senso, per un soffio.",
	},
	["cls.druid.heal.w07.054"] = {
		"Primavera, qui. Solo un poco di te.",
		"Vieni, verde. Solo quanto mi serve.",
	},
	["cls.druid.heal.w07.055"] = {
		"Presto, prima che qualcos'altro mi trovi in questo stato.",
		"Guarire in fretta. Le creature ferite attirano l'attenzione, e preferirei non essere il cervo più lento del prato.",
	},
	["cls.druid.heal.w07.056"] = {
		"Respira con me. Piano. Il verde segue il respiro.",
		"Dentro, e fuori. Lascia che si posi dove serve.",
		"Respiri tranquilli. La cura viaggia su di loro.",
	},
	["cls.druid.heal.w07.057"] = {
		"Ecco fatto, {target}. Una toppa verde, e regge.",
		"{target}, questo dovrebbe reggere. Non metterlo troppo alla prova.",
		"Fatto, {target}. Cerca di non disfarlo per almeno un'ora.",
	},
	["cls.druid.heal.w07.058"] = {
		"Sanguini come una betulla abbattuta. Smettila.",
		"Tutto quel rosso per una persona sola. Il resto teniamolo dentro.",
		"La linfa sta negli alberi e il sangue sta dentro di te. Non muoverti.",
	},
	["cls.druid.heal.w07.059"] = {
		"Guardare una ferita altrui che si chiude è meglio che guardare la mia. Posso vedere la sorpresa sul suo viso.",
		"Non mi stanco mai dell'istante in cui il dolore lascia gli occhi di qualcuno. È la cosa più simile alla primavera che possa portare tra le mani.",
	},
	["cls.druid.heal.w07.060"] = {
		"tende una mano verso {target}, e un tenue bagliore verde attraversa la distanza come polline nella brezza.",
		"si volta verso {target} e pronuncia poche parole sommesse, e la ferita comincia a chiudersi come una foglia che si arriccia.",
		"manda verso {target} un filo di luce verde, costante e senza fretta, come un ruscello che trova il suo letto.",
	},
	["cls.druid.heal.w07.061"] = {
		"Hai addosso il Ringiovanimento. Piccole cure, una dopo l'altra, ancora per un po'.",
		"È una cura lenta, {target}. La sentirai arrivare a ondate.",
	},
	["cls.druid.heal.w07.062"] = {
		"Ricrescita. La parte svelta è fatta; il resto ricresce da sé.",
		"Un po' adesso, il resto dopo. La Ricrescita funziona così, {target}.",
	},
	["cls.druid.heal.w07.063"] = {
		"Continua così. Ti copro le spalle, e anche le ferite.",
		"Non voltarti, combatti. Ti curo alla stessa velocità con cui sanguini.",
		"Occhi avanti. Della parte che fa male mi occupo io.",
	},
	["cls.druid.heal.w07.064"] = {
		"Guarda loro, non il nemico. Il nemico è un problema di qualcun altro finché qualcuno non cade.",
		"I miei occhi restano sugli altri. La parte selvatica di me può tenere il broncio perché si perde lo scontro.",
	},
	["cls.druid.heal.w07.065"] = {
		"Piano, adesso. Il dolore fa rumore, ma non ha l'ultima parola.",
		"Shh. Lascia che si faccia silenzio. Guarire non è altro.",
		"Lascia che il dolore si sfoghi. Poi se ne va.",
	},
	["cls.druid.heal.w07.066"] = {
		"Dalla radice al ramo, risana questa ferita.",
		"Terra sotto, foglia sopra, chiudi questa ferita.",
		"Dalle radici profonde in su: guarisci.",
	},
	["cls.druid.heal.w07.067"] = {
		"La prossima volta prova ad abbassarti. Gli alberi non possono, e guarda cosa gli succede.",
		"La prossima volta abbassati. Anche gli alberelli si piegano quando arriva il vento.",
		"Il salice si piega e si tiene i rami. Pensaci, la prossima volta.",
	},
	["cls.druid.heal.w07.068"] = {
		"Non so come si chiami, e il verde non lo chiede. Non lo fa mai.",
		"Conosciuto o no, la cura è la stessa. La natura non ha mai imparato a fare preferenze.",
	},
	["cls.druid.heal.w07.069"] = {
		"tiene un occhio sullo scontro e uno su {target}, e la cura arriva appena prima del colpo successivo.",
		"si distoglie dal nemico giusto il tempo di mandare una cura rapida verso {target}, poi torna a guardarlo.",
	},
	["cls.druid.heal.w07.070"] = {
		"Smettila di dimenarti. Non sei un pesce e io non ho finito.",
		"Ti dispiace non muoverti? Curare un bersaglio che si sposta costa il doppio della fatica.",
		"Agitati pure quanto vuoi, ma l'incantesimo arriva dove arriva.",
	},
	["cls.druid.heal.w07.071"] = {
		"Siediti un momento. La carne a riposo accoglie meglio la cura.",
		"Prendi fiato prima di ripartire. Voglio che questa si saldi per bene.",
		"Adesso non c'è fretta. Se si chiude piano, si chiude per sempre.",
	},
	["cls.druid.heal.w07.072"] = {
		"Il mana versato nella ferita di un altro non mi sembra mai sprecato, anche quando è l'ultimo che ho.",
		"Potrei tenerlo per me. Non lo farò. È tutto qui il patto di chi cura.",
	},
	["cls.druid.heal.w07.073"] = {
		"Cenarius insegnò ai primi druidi a ricucire ciò che la natura strappa, dicono al Circolo. Oggi tocca a te.",
		"È il dono più antico del Circolo, dicono. Fortuna tua: ti arriva gratis.",
	},
	["cls.druid.heal.w07.074"] = {
		"osserva {target} con attenzione mentre la luce verde penetra, come si guarda una piantina appena trapiantata.",
		"studia {target} con gli occhi socchiusi di chi cura, finché il dolore non si è chiaramente attenuato.",
	},
	["cls.druid.heal.w07.075"] = {
		"Meglio? Bene. Il bosco ti manda i suoi saluti.",
		"Ecco. Omaggio di tutte le querce sotto cui mi sono {g:seduto|seduta}.",
		"Tutto a posto. Ringrazia un albero, quando ne incroci uno.",
	},
	["cls.druid.heal.w07.076"] = {
		"Resisti. La cura grande ha bisogno di qualche respiro per raccogliersi.",
		"Dammi un momento. L'incantesimo lento è quello forte.",
	},
	["cls.druid.heal.w07.077"] = {
		"Chiuderò questa ferita, e via di nuovo dentro il prossimo scontro. È il mio lavoro. Ci ho fatto pace, più o meno.",
		"Curare, guardare chi riparte alla carica, curare di nuovo. Un druido impara la pazienza dagli alberi e da gente così.",
	},
	["cls.druid.heal.w07.078"] = {
		"Piano. Il peggio se ne sta andando.",
		"Lo senti? È il dolore che fa i bagagli.",
		"Eccolo che se ne va. Il dolore sta uscendo dalla porta.",
	},
	["cls.druid.heal.w07.079"] = {
		"solleva le mani verso {target} come per offrire dell'acqua, e la luce verde trabocca.",
		"unisce le mani a coppa e le apre verso {target}, e qualcosa di simile a un'aria tiepida di primavera passa tra loro.",
	},
	["cls.druid.heal.w07.080"] = {
		"Non serve ringraziarmi. Prima o poi pianta qualcosa.",
		"Ringrazia la natura, non me. Meglio ancora, non calpestare i funghi lungo la strada.",
		"Se vuoi sdebitarti, lascia in piedi un alberello da qualche parte.",
	},
	["cls.druid.heal.w07.081"] = {
		"Sì, un attimo fa ero un orso. Per questo servono le mani. Non muoverti.",
		"Via la pelliccia, fuori le mani. Fammi vedere quella ferita.",
	},
	["cls.druid.heal.w07.082"] = {
		"Vai. Hai le spalle coperte, e dietro di me c'è tutto il bosco.",
		"Torna dentro. Adesso ogni radice della terra sta dalla tua parte.",
	},
	["cls.druid.heal.w07.083"] = {
		"mormora le antiche parole della guarigione, senza staccare gli occhi da chi è ferito, la voce costante come acqua che cade.",
		"parla piano e senza sosta finché la ferita di chi ha davanti non si è chiusa.",
	},
	["cls.druid.heal.w07.084"] = {
		"Ti resterà una cicatrice. Portala come la corteccia: la prova che hai resistito a qualcosa.",
		"Lascerà il segno. Gli alberi portano i loro per secoli e nessuno li trova brutti.",
	},
	["cls.druid.heal.w07.085"] = {
		"Un Ringiovanimento posato e lasciato a lavorare. Ora posso guardare altrove per qualche respiro.",
		"Avviarlo su chi ne ha bisogno e voltarsi. Le cure lente sono quelle che lasciano pensare chi cura.",
	},
	["cls.druid.heal.w07.086"] = {
		"Appoggia il tuo peso alla terra per un momento, {target}. Ha portato cose ben più pesanti di te.",
		"Affidati al terreno, {target}. Non ha mai lasciato cadere niente.",
	},
	["cls.druid.heal.w07.087"] = {
		"Fammi vedere. Mh. Ho visto di peggio su un tasso, e il tasso si lamentava meno.",
		"I cinghiali ne prendono di peggiori e non fanno neanche metà del chiasso.",
	},
	["cls.druid.heal.w07.088"] = {
		"si inginocchia accanto a {target} e lavora senza fretta, come si cura un'aiuola di piantine.",
		"si sistema accanto a {target} e si prende il suo tempo, senza fretta, come il muschio.",
	},
	["cls.druid.jest.w07.001"] = {
		"Quanti druidi servono per piantare un albero? Uno, più tre stagioni di pazienza per vedere se ha funzionato.",
		"Perché i druidi non giocano a nascondino? Gli alberi fanno sempre la spia.",
	},
	["cls.druid.levelup.w07.001"] = {
		"Il verde in me scorre un po' più a fondo. Incantesimi che prima mi prendevano tutto il fiato ora me ne chiedono metà.",
		"Le mie radici sono arrivate un po' più in profondità. Lo sento da come mi reggo saldamente in piedi.",
	},
	["cls.druid.levelup.w07.002"] = {
		"prende un respiro profondo, e per un attimo l'aria intorno sembra profumare appena di foglie nuove.",
		"resta immobile, le dita aperte, come se sentisse la linfa salire lungo le braccia.",
	},
	["cls.druid.levelup.w07.003"] = {
		"Più forte. La natura è stata paziente con me: sembra che stia dando frutto.",
		"Adesso, quando chiamo, risponde un po' più di natura. Bene. È stato un lungo apprendistato.",
	},
	["cls.druid.lowhp.w07.001"] = {
		"Il tronco è spaccato. Le radici non se ne sono accorte. E nemmeno io.",
		"Il tronco si è aperto in due, ma le radici tengono. È così che fanno gli alberi vecchi.",
	},
	["cls.druid.lowhp.w07.002"] = {
		"Se ho addosso una forma, lasciala. Se no, comincia a curarti. Subito.",
		"Orso, gatto o pelle nuda: qualunque sia, è ora di curarsi.",
	},
	["cls.druid.lowhp.w07.003"] = {
		"Avevo sempre messo in conto di tornare alla terra, prima o poi. Intendevo molto, molto poi.",
		"I vermi possono aspettare. Sono famosi per la loro pazienza.",
		"Se questo è il mio ultimo scontro, la terra riceverà un regalo molto arrabbiato.",
	},
	["cls.druid.lowhp.w07.004"] = {
		"barcolla, si riprende e torna a piantarsi a terra con un respiro spezzato, come un albero che non cede al vento.",
		"arretra barcollando di mezzo passo, si riprende, e il respiro esce duro e aspro.",
	},
	["cls.druid.lowhp.w07.005"] = {
		"Ecco come si sente il cervo verso la fine. Il resto non ho bisogno di impararlo.",
		"All'angolo e sanguinante. Conosco questa scena dall'altra parte. Questa parte non mi piace.",
		"I lupi scelgono chi inciampa. Smetti di inciampare.",
	},
	["cls.druid.lowhp.w07.006"] = {
		"Un animale ferito è il più pericoloso. Spero per te che lo sapessi.",
		"Mi hai fatto male, eh? Adesso vedrai perché i cacciatori temono le prede ferite.",
		"Con le spalle al muro e sanguinante, ma ancora qui. È la versione di me peggiore da affrontare.",
	},
	["cls.druid.lowhp.w07.007"] = {
		"Il compito di ricucire sarebbe mio. Qualcuno ricucia me.",
		"Io rimetto in sesto tutti voi. E me chi mi rimette in sesto? Qualcuno? In fretta?",
	},
	["cls.druid.lowhp.w07.008"] = {
		"Il dolore è solo il corpo che parla. Lascialo parlare. Io ascolto lo scontro.",
		"Fa male. Ne prendo atto. Adesso torniamo a ciò che conta.",
		"Più tardi sentirò tutto. Non adesso.",
	},
	["cls.druid.lowhp.w07.009"] = {
		"Verde sotto di me, reggimi ancora un poco.",
		"Inspira il verde, espira il dolore. Ancora.",
		"Linfa e radice, prestatemi un altro respiro.",
	},
	["cls.druid.lowhp.w07.010"] = {
		"Moonglade può fare a meno di un altro nome da piangere. Non oggi.",
		"Il Circolo ne perde già abbastanza, di noi. Qui non perderà me.",
	},
	["cls.druid.lowhp.w07.011"] = {
		"La terra è stata paziente con me per tutta la vita. Può esserlo ancora un po'.",
		"Non ancora. Non ho finito di essere una creatura viva.",
		"Un'altra stagione. Chiedo solo un'altra stagione.",
	},
	["cls.druid.lowhp.w07.012"] = {
		"sanguina e non cede terreno, gli occhi fissi e lucidi come quelli di una creatura all'angolo.",
		"si raccoglie in sé: come ogni cosa selvatica, ferita diventa più pericolosa.",
	},
	["cls.druid.lowhp.w07.013"] = {
		"Un graffietto. Be', parecchi. D'accordo, davvero tanti.",
		"Un rovo mi ha fatto di peggio. Non è vero, ma suonava coraggioso.",
		"Niente di serio. Quasi tutto di me è ancora al suo posto.",
	},
	["cls.druid.lowhp.w07.014"] = {
		"Tu sei più forte. Io sono più {g:testardo|testarda}. Vediamo chi cede per primo.",
		"Forte, eh. Alla pazienza non importa.",
		"Più forza di me, d'accordo. Ma dovrai finire il lavoro, e non te lo renderò facile.",
	},
	["cls.druid.lowhp.w07.015"] = {
		"Non arriverà nessuno. Qualunque cura ci sia, me la faccio da {g:solo|sola}.",
		"Da {g:solo|sola} con questa. Va bene. La natura cresce i suoi piccoli perché se la cavino.",
	},
	["cls.druid.lowhp.w07.016"] = {
		"L'inverno si prende le foglie, mai la radice. Riprova.",
		"Mi hai tolto le foglie. Il resto di me sta svernando, non morendo.",
		"Rami spogli. Non legno morto. C'è differenza.",
	},
	["cls.druid.lowhp.w07.017"] = {
		"Resta in piedi. Troppe cose crescono ancora e hanno bisogno di cure.",
		"Non qui. C'è ancora troppo di cui occuparsi.",
	},
	["cls.druid.muse.w07.001"] = {
		"Una quercia impiega cent'anni a diventare ciò che la ghianda aveva già in mente. Cerco di non mettere fretta a niente che non me l'abbia chiesto.",
		"Gli alberi non hanno mai fretta nella parte che conta. Qualunque cosa io stia diventando, sospetto che funzioni allo stesso modo.",
		"Le cose più lente del bosco sono quelle che restano in piedi quando tutto ciò che era veloce se n'è andato.",
	},
	["cls.druid.muse.w07.002"] = {
		"Un tronco caduto nutre più vita da sdraiato di quanta ne abbia mai nutrita in piedi. Mi consola, nei giorni in cui penso alla mia fine.",
		"Muschio, coleotteri, funghi: un albero morto continua a nutrire il bosco per anni. Finire non vuol dire smettere.",
	},
	["cls.druid.muse.w07.003"] = {
		"Mi chiedono dove finiscano gli stivali quando divento un orso. Ho smesso di rispondere, soprattutto perché non lo so nemmeno io.",
		"Ogni forma mi restituisce con lo zaino in spalla e gli stivali allacciati. Ho deciso di non chiedermi come. La natura non ama le domande sulla sua sartoria.",
	},
	["cls.druid.muse.w07.004"] = {
		"L'equilibrio non è stare fermi. È un trampoliere su una zampa nella corrente: cento piccole correzioni che nessuno vede.",
		"La gente immagina l'equilibrio come calma. Somiglia di più ad attraversare l'acqua rapida su un tronco caduto: non si finisce mai di aggiustarsi.",
		"In natura niente resta in equilibrio a lungo. Pende, si riprende, pende dall'altra parte. Tutta l'arte sta in quel riprendersi.",
	},
	["cls.druid.muse.w07.005"] = {
		"Ovunque mi trovi, Moonglade è a un incantesimo di distanza. Nessuna strada è davvero lunga, con una porta così in tasca.",
		"Potrei essere a Moonglade prima di finire questo pensiero. Quasi sempre mi basta saperlo, e resto dove c'è bisogno di me.",
		"Ogni druido porta con sé la stessa via d'uscita, piegata in piccolo. La uso di rado. Sapere che c'è rende più leggere le strade lunghe.",
	},
	["cls.druid.muse.w07.006"] = {
		"A Moonglade nessuno ti chiede da dove vieni. Ti chiedono che cosa hai ascoltato.",
		"A Moonglade la prima domanda non è mai il tuo nome. È che cosa ti ha raccontato la terra di recente, e aspettano una risposta vera.",
	},
	["cls.druid.muse.w07.007"] = {
		"Il Cenarion Circle non ha mura né trono. È una promessa fatta da molta gente testarda: continuare a presentarsi.",
		"Ciò che tiene insieme il Cenarion Circle non è il rango. È l'abitudine comune di inginocchiarsi a guardare le cose da vicino.",
		"Niente stendardo, niente capitale, niente re. Il Cenarion Circle sta insieme grazie a druidi che si rifiutano, semplicemente, di smettere di tenerci.",
	},
	["cls.druid.muse.w07.008"] = {
		"I vecchi druidi dicono che alcuni dei nostri più anziani dormono per anni di fila, camminando nel Sogno. Non so decidere se sia la devozione più grande o il pisolino più lungo.",
		"Certi druidi, dicono gli anziani, restano addormentati per anni interi mentre vagano nel Sogno. Spero che qualcuno ogni tanto apra loro una finestra.",
	},
	["cls.druid.muse.w07.009"] = {
		"Ultimamente gli anziani parlano del Sogno a voce più bassa. Qualcosa vi si è insinuato, dicono, e non lo nominano ad alta voce.",
		"Nel Cenarion Circle si mormora che il Sogno non sia più verde come un tempo. Nessuno aggiunge altro, ed è così che capisco che è vero.",
	},
	["cls.druid.muse.w07.010"] = {
		"I vecchi druidi dicono che chi ci ha fondati è ancora là fuori, addormentato e in ascolto. Cerco di fare il lavoro come se potesse controllarlo.",
		"Malfurion ci ha fondati, dicono gli anziani, e poi è andato dove non possiamo seguirlo. I maestri che spariscono lasciano gli allievi più scrupolosi.",
	},
	["cls.druid.muse.w07.011"] = {
		"I primi di noi impararono da Cenarius in persona, così narrano le storie. Ogni druido da allora ha imparato da qualcuno che aveva imparato da lui.",
		"Di maestro in maestro, fino al signore della foresta. La lezione è passata per tante mani, e sta ancora in un respiro: prima ascolta.",
	},
	["cls.druid.muse.w07.012"] = {
		"La fame dell'orso mi resta addosso per un po' dopo averlo lasciato. Ho imparato a non andare al mercato subito dopo uno scontro.",
		"Uscendo dall'orso ho sempre voglia di miele e di un lungo sonno. Me ne concedo una delle due.",
		"L'orso se ne va, ma il suo appetito si trattiene come un ospite che non coglie l'allusione. Così sono sparite pagnotte intere.",
	},
	["cls.druid.muse.w07.013"] = {
		"Sott'acqua, nella forma della foca, i suoni arrivano da ogni parte insieme. Poi, sulla terraferma, il mondo sembra stranamente sbilenco.",
		"La foca non si preoccupa mai del respiro. Ogni volta che la lascio andare, i polmoni si ricordano tutti insieme di avere un lavoro.",
	},
	["cls.druid.muse.w07.014"] = {
		"Il gatto nota tutto e non gli importa quasi di niente. Un maestro utile, anche se maleducato.",
		"Nella forma del gatto vedo tre cose insieme: ciò che si muove, ciò che si nasconde e ciò che sta per sbagliare.",
		"Il gatto mi ha insegnato a stare in mezzo a un trambusto senza battere ciglio, e poi agire sull'unico dettaglio che contava.",
	},
	["cls.druid.muse.w07.015"] = {
		"Muovermi di soppiatto mi insegna quanto rumore faccio il resto del tempo. Due gambe sono cose goffe.",
		"Su zampe morbide il sottobosco diventa una mappa di ciò che non va calpestato. Con gli stivali, calpesto l'intera pagina.",
	},
	["cls.druid.muse.w07.016"] = {
		"In corsa, su quattro zampe, smetto di essere di passaggio nella terra e divento qualcosa che è abituata a vedere.",
		"Correndo nella forma veloce non attraverso la terra: per un po' ne faccio parte.",
	},
	["cls.druid.muse.w07.017"] = {
		"Certi semi si aprono solo dopo un incendio. Me lo ricordo quando una stagione va male.",
		"Le pigne che hanno bisogno delle fiamme per aprirsi l'hanno capita: a volte il caldo peggiore è l'unica chiave.",
		"Un pendio bruciato torna verde prima di quanto chiunque si aspetti. La natura non ha mai chiesto il permesso di ricominciare.",
	},
	["cls.druid.muse.w07.018"] = {
		"La decomposizione è la generosità del bosco. Tutto ciò che ha avuto, reso alla terra, senza trattenere niente.",
		"La gente arriccia il naso davanti a un mucchio di foglie marce. Io ci vedo un banchetto apparecchiato per la prossima primavera.",
	},
	["cls.druid.muse.w07.019"] = {
		"Quando verrà il mio momento, vorrei essere {g:deposto|deposta} dove un albero possa trovarmi. Mi sembra il minimo, dopo tutte le volte che mi ci sono {g:appoggiato|appoggiata}.",
		"Seppellitemi senza cassa. Ho preso in prestito dalla terra per tutta la vita: è giusto che possa riscuotere.",
	},
	["cls.druid.muse.w07.020"] = {
		"Il bosco andrebbe avanti benissimo anche senza di me. Prendermene cura non è un favore che gli faccio: è un privilegio che mi concede.",
		"Non sono io a fare la guardia al bosco. Sono tra i suoi ospiti, e per caso spazzo anche il pavimento.",
		"La natura non ha bisogno di me. Mi lascia aiutare, che è un'altra cosa, e più gentile.",
	},
	["cls.druid.muse.w07.021"] = {
		"Ogni erba che conosco l'ho imparata due volte: una per ciò che cura, una per ciò che fa se sbagli la dose.",
		"Le erbacce più umili lungo una strada hanno tenuto in vita più gente di qualsiasi lama. Nessuno le canta.",
	},
	["cls.druid.muse.w07.022"] = {
		"Metà del lavoro di un druido è decidere di non intervenire. L'altra metà è convivere con le volte in cui era la scelta sbagliata.",
		"A volte l'equilibrio mi chiede di lasciar mangiare il lupo. Lo faccio. Non devo per forza farmelo piacere.",
		"La cosa più difficile che ho imparato è restare in disparte mentre qualcosa soffre, perché intervenire costerebbe di più alla natura.",
	},
	["cls.druid.muse.w07.023"] = {
		"Sento il cambio di stagione nelle giunture prima di vederlo nelle foglie. La natura si è scritta dentro di me.",
		"Molto prima che ingiallisca la prima foglia, qualcosa in me comincia a rallentare, a prepararsi. Ho smesso di discuterci.",
	},
	["cls.druid.muse.w07.024"] = {
		"Un gufo può restare un'ora sullo stesso ramo senza perdersi niente. Ci ho provato. Mi perdo un sacco di cose, e mi si addormenta una gamba.",
		"I falchi restano sospesi nell'aria per tutto il tempo che serve. Io resisto finché lo stomaco non comincia a trattare.",
	},
	["cls.druid.muse.w07.025"] = {
		"Cuoio e legno, niente che sferragli. La natura sente il metallo arrivare da un miglio e decide di avere altro da fare.",
		"Cuoio morbido, un bastone semplice. Tutto quello che porto potrebbe un giorno marcire nella terra, e la cosa mi piace.",
	},
	["cls.druid.muse.w07.026"] = {
		"Le città sono foreste anche loro, solo che lì tutto ha fretta e niente può marcire in pace.",
		"In città conto gli alberi come un marinaio conta le stelle: per sapere di non essere {g:andato|andata} troppo alla deriva.",
	},
	["cls.druid.muse.w07.027"] = {
		"Far uscire le radici dalla terra è un prestito. Tornano giù stanche, e io devo loro una stagione tranquilla.",
		"Le radici stringono qualunque cosa io chieda. Proprio per questo sto {g:attento|attenta} a cosa chiedo.",
	},
	["cls.druid.muse.w07.028"] = {
		"Addormentare una bestia è insieme una pietà e un inganno. Non so mai quale dei due ricordi, al risveglio.",
		"Una bestia addormentata sogna qualcosa. Spero sia l'erba, e non io.",
	},
	["cls.druid.muse.w07.029"] = {
		"Per calmare un animale spaventato serve la stessa voce che per calmare una persona spaventata. Le persone ci mettono solo di più ad ammettere che ha funzionato.",
		"Ammansire una bestia vuol dire soprattutto fare meno paura di ciò che l'ha spaventata. Quasi sempre ci riesco.",
	},
	["cls.druid.muse.w07.030"] = {
		"La forza accumulata ristagna come acqua ferma. Passare la mia a chi ha finito le forze è la cosa più naturale che conosca.",
		"La natura non ha mai voluto che la sua forza ristagnasse in un posto solo. Quando passo la mia a qualcun altro, è solo l'acqua che trova la strada verso valle.",
	},
	["cls.druid.muse.w07.031"] = {
		"Sotto le Barrens, dicono gli anziani, alcuni druidi cercarono di sognare verde una terra arida e si risvegliarono come qualcos'altro. Ogni mia ambizione la misuro contro di loro.",
		"Gli anziani raccontano di druidi che volevano guarire troppo in una volta, e furono inghiottiti dal loro stesso sognare. Le mie speranze le tengo grandi quanto un orto.",
	},
	["cls.druid.muse.w07.032"] = {
		"Gli anziani parlano di Felwood come i guaritori parlano della peste: a bassa voce, e con le mani occupate.",
		"Felwood, dicono, una volta era verde fino alle radici. Ci penso ogni volta che sono {g:tentato|tentata} di dire che una ferita è troppo profonda per curarla.",
	},
	["cls.druid.muse.w07.033"] = {
		"I draghi verdi custodiscono il Sogno, dicono le storie. Mi piace pensare che saprebbero riconoscere un druido in mezzo alla folla. Più probabilmente, per loro odoriamo tutti di muschio.",
		"Sopra tutti noi, dicono le storie, i draghi verdi vegliano sul Sogno. Spero siano più gentili con chi dorme di quanto le storie lascino intendere.",
	},
	["cls.druid.muse.w07.034"] = {
		"Da quando ho preso questa strada, i miei sogni si sono fatti più verdi e più silenziosi. Non so se sia il Sogno o solo una stanchezza onesta.",
		"Certe mattine mi sveglio con l'odore di una foresta in cui non ho mai camminato. Gli anziani sorridono e basta, quando lo racconto.",
	},
	["cls.druid.muse.w07.035"] = {
		"Ogni forma che imparo si porta via un pezzetto della mia vecchia certezza su dove finisco io. Mi manca meno di quanto pensassi.",
		"A ogni nuova forma, il confine fra me e la bestia si fa un po' più sfumato. Eppure mi sento più me, non meno.",
	},
	["cls.druid.muse.w07.036"] = {
		"L'orso non è arrabbiato, qualunque cosa pensi la gente. Ha semplicemente finito la pazienza.",
		"La gente crede che l'orso sia furia. Non lo è. È peso, messo esattamente dove serve.",
		"Nell'orso non c'è furia, solo certezza. Ha deciso tanto tempo fa cosa sopportare e cosa no.",
	},
	["cls.druid.muse.w07.037"] = {
		"I funghi sono il patto silenzioso del bosco: mangiano ciò che è morto, nutrono ciò che vive e chiedono soltanto ombra.",
		"In ogni bosco i funghi smontano in silenzio le foglie dell'anno scorso, senza aspettarsi un grazie. I lavoratori migliori della natura non hanno volto.",
	},
	["cls.druid.muse.w07.038"] = {
		"Il Cenarion Circle tiene un avamposto ai margini di Silithus, dicono gli anziani, dove la sabbia cerca di divorare tutto ciò che è verde. Qualcuno deve sedersi su quel confine e dire di no.",
		"Laggiù a Silithus, mi dicono, i druidi del Cenarion Circle tengono una linea contro il deserto stesso. Sembra un'impresa disperata. Ed è esattamente ciò per cui esistiamo.",
	},
	["cls.druid.muse.w07.039"] = {
		"Qui fuori la solitudine mi pesa di rado. Stare in mezzo a cose che non parlano è tutt'altra faccenda.",
		"La gente la chiama solitudine quando passo una settimana senza parlare. Il bosco ha chiacchierato tutto il tempo: io semplicemente non avevo niente da aggiungere.",
	},
	["cls.druid.muse.w07.040"] = {
		"Quando trovo un boschetto tagliato senza motivo, l'orso dentro di me si sveglia prima che io abbia deciso qualcosa. Lo lascio camminare avanti e indietro. Non sempre lo lascio uscire.",
		"Le asce sconsiderate mi fanno prudere le mani, come se volessero artigli. Quasi sempre ho imparato a respirare finché il prurito passa.",
	},
	["cls.druid.muse.w07.041"] = {
		"L'acqua non combatte mai contro la pietra. Continua a scorrere, e in qualche migliaio di anni la pietra ha cambiato idea.",
		"Prima o poi un ruscello vince ogni discussione con una roccia. Semplicemente non smette mai di ribadire il suo punto.",
	},
	["cls.druid.muse.w07.042"] = {
		"Due popoli hanno imparato quest'arte dallo stesso maestro, raccontano le storie, e nessuno dei due ha capito male la lezione. Dovrebbe contare più di quanto conta.",
		"Zoccolo o piede nudo, lo stesso maestro ci ha mostrato la via, dicono gli anziani. Al bosco non è mai importato chi di noi stesse ascoltando.",
	},
	["cls.druid.muse.w07.043"] = {
		"Dicono che Remulos non abbia mai avuto fretta, nemmeno una volta. E a Moonglade non sembra appassire niente. Dubito che sia un caso.",
		"Remulos cura Moonglade senza fretta, dicono i druidi, e tutto fiorisce. Continuo a provare quel trucco in posti che non sono Moonglade.",
	},
	["cls.druid.muse.w07.044"] = {
		"Da quando conosco l'orso mi fido più del naso che degli occhi. Gli occhi li inganna un'ombra; un odore è una confessione.",
		"Gli occhi vedono ciò che c'è. Il naso mi dice cosa è successo. Le forme mi hanno insegnato a chiedere prima al naso.",
	},
	["cls.druid.muse.w07.045"] = {
		"L'inverno non è morte. È la terra che trattiene il fiato e conta quello che le resta.",
		"I rami spogli sembrano morti solo a chi ha fretta. Guarda meglio, e ognuno sta mantenendo una promessa fatta alla primavera.",
	},
	["cls.druid.muse.w07.046"] = {
		"Il potere che uso non è mio. Mi attraversa come l'acqua attraversa una radice, e cerco di non intasarlo con l'orgoglio.",
		"Non sono io a far crescere qualcosa. Mi tolgo soltanto di mezzo davanti a ciò che voleva crescere.",
		"Qualunque cosa risponda quando chiamo, io ne sono solo il canale. Un canale ostruito non aiuta nessuno, perciò tengo pulito il mio.",
	},
	["cls.druid.muse.w07.047"] = {
		"Certi giorni la bestia sta più vicina alla superficie di quanto vorrei. In quei giorni porto il mio volto con prudenza.",
		"Ci sono mattine in cui mi sveglio con la voglia di ringhiare alla luce. Mi lavo la faccia, aspetto e ritrovo le buone maniere.",
	},
	["cls.druid.muse.w07.048"] = {
		"Il lutto, insegna la natura, è breve e pratico. La cerva piange, poi mangia.",
		"Gli animali soffrono per chi perdono, qualunque cosa pensi la gente. Solo che non smettono di vivere per farlo.",
	},
	["cls.druid.muse.w07.049"] = {
		"Non ho mai capito chi ha paura del buio di una foresta. È il posto più affollato del mondo, se conti tutto ciò che vi è sveglio.",
		"Un bosco buio è pieno, non vuoto. La paura viene dal credere di esserci soltanto tu.",
	},
	["cls.druid.muse.w07.050"] = {
		"Ogni volta che invoco la natura sento la terra sporgersi un poco, curiosa. Cerco di meritare la sua attenzione.",
		"La forza della natura non arriva se la comando. Arriva quando ho detto con sincerità di che cosa ho bisogno.",
	},
	["cls.druid.muse.w07.051"] = {
		"Le strade sono la via più breve fra due città e la più lunga per capire la terra che sta in mezzo.",
		"Lascio la strada ogni volta che posso. È nella terra fra una pietra miliare e l'altra che vive davvero tutto.",
	},
	["cls.druid.muse.w07.052"] = {
		"Un druido che non sopporta di veder morire niente dovrebbe cercarsi un'altra vocazione. La natura è una lunga, paziente discussione fra mangiare ed essere mangiati.",
		"Curare la natura vuol dire curare anche le sue morti. Nessuno te lo dice, all'inizio.",
	},
	["cls.druid.muse.w07.053"] = {
		"Quando indurisco la pelle come corteccia, viene con lei anche un po' dell'indole dell'albero: lenta, imperturbabile, difficilissima da affrettare.",
		"Con la corteccia al posto della pelle, anche un colpo sembra maltempo: qualcosa da sopportare restando in piedi.",
	},
	["cls.druid.muse.w07.054"] = {
		"La forma del grande orso mi calza meglio ogni anno. Non so se sono io a crescerci dentro o lei dentro di me.",
		"Più è grande l'orso che divento, più delicatezza mi serve con gli stipiti delle porte, e con tutti.",
	},
	["cls.druid.muse.w07.055"] = {
		"Scatenare una tempesta sui nemici è la cosa meno gentile che faccio, e la più sincera. Anche la natura ha i suoi scatti d'ira.",
		"Quando trascino il vento in una burrasca, lo sento sempre tirare dall'altra parte, a saggiare se merito di tenerlo.",
	},
	["cls.druid.muse.w07.056"] = {
		"Estrarre il veleno da una ferita è come strappare un'erbaccia: prendi tutta la radice, o ricresce più cattiva.",
		"Una maledizione si aggrappa come il convolvolo. La srotolo piano, dal capo da cui è partita, altrimenti stringe e basta.",
	},
	["cls.druid.muse.w07.057"] = {
		"I druidi non possiedono la terra. Siamo piuttosto i suoi vecchi amici che continuano a presentarsi con la minestra.",
		"Nessuno possiede un bosco. Al massimo gli fai da vicino di casa tollerato: quello che ripara gli steccati e chiede poco.",
	},
	["cls.druid.muse.w07.058"] = {
		"Ho smesso di pensare agli anni come a una linea. Sono una ruota, e a ogni giro ne conosco un po' meglio i raggi.",
		"Primavera, raccolto, il freddo, di nuovo primavera. A ogni giro della ruota incontro le stesse stagioni da persona un po' diversa.",
	},
	["cls.druid.muse.w07.059"] = {
		"La fame la perdono a chiunque. Una preda uccisa per un trofeo e lasciata a marcire è un'altra faccenda, e la natura se ne ricorda più a lungo di me.",
		"Uccidi per mangiare, e la natura alza le spalle. Uccidi per vantarti e lascia il resto a marcire, e qualcosa nella terra si raffredda nei tuoi confronti.",
	},
	["cls.druid.muse.w07.060"] = {
		"Mi fido di chiunque piaccia a un cane e dubito di chiunque faccia scartare un cavallo. Le bestie leggono le persone da molto più tempo di me.",
		"Quando gli animali intorno a qualcuno si fanno silenziosi e guardinghi, mi faccio così anch'io. Raramente si sono sbagliati.",
	},
	["cls.druid.muse.w07.061"] = {
		"Una forma non è un travestimento. Ognuna ha le sue opinioni, e devo ascoltarle per tutto il tempo che la porto.",
		"La gente crede che io indossi l'orso come un mantello. È più come invitare un ospite con idee molto precise su come ci si siede.",
	},
	["cls.druid.muse.w07.062"] = {
		"Preferisco curare che combattere. Ma un giardiniere che non strappa mai un'erbaccia non tiene a lungo un giardino.",
		"Curare e combattere sono lo stesso lavoro dai due capi opposti. In entrambi si decide che cosa può continuare a crescere.",
	},
	["cls.druid.muse.w07.063"] = {
		"Ogni sorgente che trovo la ripulisco un poco. Una manciata di foglie, un ramo caduto. È la forma più piccola di devozione che conosca.",
		"Non riesco a passare accanto a un ruscello intasato senza liberarlo un po'. Non è dovere. È come togliere una foglia dai capelli di un amico.",
	},
	["cls.druid.muse.w07.064"] = {
		"No, non ti trasformo in uno scoiattolo. Neanche per un minuto. Chiedi a qualcuno con meno principi.",
		"Non posso farti diventare un orso. Certe mattine ci riesco a fatica perfino io, prima di colazione.",
	},
	["cls.druid.muse.w07.065"] = {
		"Sì, parlo alle piante. No, non rispondono. Però ascoltano meglio della maggior parte della gente.",
		"Parlare agli alberi non è follia. Pretendere che si sbrighino, quella è follia.",
	},
	["cls.druid.muse.w07.066"] = {
		"Prendi solo quello che userai. La natura tiene il conto, anche se il conto non te lo manda mai.",
		"Uccidi quello che mangerai, raccogli quello che ti serve. Prendi di più, e la terra comincia a tenere una lista in silenzio.",
	},
	["cls.druid.muse.w07.067"] = {
		"Il mio bastone è solo un ramo che ha accettato di venire con me.",
		"Questo bastone una volta era un ramo. Ancora adesso fa un po' il broncio se mi ci appoggio troppo.",
	},
	["cls.druid.muse.w07.068"] = {
		"Ogni creatura che incontri qui fuori è la cena di qualcuno o la madre di qualcuno. Di solito tutte e due.",
		"In natura niente è soltanto un mostro. È una bocca da sfamare e una tana da difendere, come tutto.",
	},
	["cls.druid.muse.w07.069"] = {
		"Vuoi sapere se un posto è sano? Ascolta. Un bosco malato è un bosco silenzioso.",
		"Conta i canti degli uccelli prima di contare gli alberi. Dove il canto si ferma, c'è qualcosa che non va.",
	},
	["cls.druid.muse.w07.070"] = {
		"La pazienza non è aspettare. È lavorare alla velocità di ciò su cui stai lavorando.",
		"Non puoi mettere fretta a un albero, a una ferita o a un druido. Tutti e tre ascoltano qualcosa di più lento di te.",
	},
	["cls.druid.muse.w07.071"] = {
		"La parte peggiore della forma d'orso? Ogni cacciatore nel raggio di un miglio che si chiede quanto varrei al mercato.",
		"Prendi la forma dell'orso vicino a un accampamento di cacciatori anche una volta sola, e imparerai a salutare prima di cambiare.",
	},
	["cls.druid.muse.w07.072"] = {
		"Prendi qualcosa dalla terra, restituisci qualcosa: un seme, una sorgente ripulita, un sasso tolto da un germoglio. I vecchi druidi lo chiamavano tenere i conti.",
		"Qualunque cosa prendi alla natura, ripagane un poco prima di dormire. I vecchi druidi lo chiamavano tenere i conti, e non sono mai andati in rosso.",
	},
	["cls.druid.muse.w07.073"] = {
		"La gente si aspetta che i druidi profumino di fiori. Perlopiù sappiamo di cane bagnato e resina.",
		"Mi dicono che profumo di muschio. Ho deciso di prenderlo come un complimento.",
	},
	["cls.druid.muse.w07.074"] = {
		"Quando puoi, gira intorno al muschio. Cresce un dito all'anno e non si lamenta mai.",
		"Occhio al muschio. Ci ha messo anni ad arrivare fin lì, e tu lo attraversi in due passi.",
	},
	["cls.druid.muse.w07.075"] = {
		"si accovaccia, prende un pizzico di terra fra due dita e lo annusa, come un mercante che saggia una moneta.",
		"sfrega un po' di terra fra i polpastrelli e la osserva con aria pensosa, come se avesse risposto a una domanda.",
	},
	["cls.druid.muse.w07.076"] = {
		"si toglie una foglia dai capelli, la studia e la ripone in una borsa invece di gettarla.",
		"trova un rametto impigliato nel colletto e, invece di buttarlo via, lo pianta dritto nel primo lembo di terra.",
	},
	["cls.druid.muse.w07.077"] = {
		"mugola piano in gola, un suono più vicino a un animale assopito che a un motivo.",
		"lascia uscire dal naso un respiro lento che finisce, appena accennato, in qualcosa di simile a un ringhio, e poi sembra vagamente in imbarazzo.",
	},
	["cls.druid.muse.w07.078"] = {
		"si rigira un seme nel palmo a lungo, prima di riporlo con cura.",
		"spinge un seme nella terra con il pollice, lo ricopre e prosegue senza voltarsi.",
	},
	["cls.druid.muse.w07.079"] = {
		"scuote braccia e collo, come chi si scrolla di dosso un cappotto più pesante di quello che indossa.",
		"rotea le spalle e inarca la schiena in un lungo stiramento quasi animale.",
	},
	["cls.druid.muse.w07.080"] = {
		"osserva un coleottero attraversare il sentiero e lo scavalca con cura, senza rompere il passo.",
		"si ferma a lasciar passare una fila di formiche, con la pazienza di chi aspetta un corteo reale.",
	},
	["cls.druid.muse.w07.081"] = {
		"si appoggia al bastone e chiude gli occhi per qualche respiro, come se ascoltasse la terra attraverso il legno.",
		"pianta il piede del bastone nel terreno e vi posa sopra entrambe le mani, in attesa di niente in particolare.",
	},
	["cls.druid.muse.w07.082"] = {
		"sfiora con la mano tutto ciò che cresce lungo il sentiero, camminando, come chi lascia scorrere le dita nell'acqua.",
		"cammina per un tratto con una mano aperta lungo il fianco, la punta delle dita che sfiora foglie e steli come per salutarli di passaggio.",
	},
	["cls.druid.muse.w07.083"] = {
		"si gratta distrattamente dietro un orecchio con un dito piegato, poi si accorge di cosa sta facendo e smette.",
		"sbadiglia vistosamente, mostrando più denti di quanto sembri educato, poi si guarda intorno per vedere se qualcuno se n'è accorto.",
	},
	["cls.druid.muse.w07.084"] = {
		"resta {g:seduto|seduta} a gambe incrociate per un po', i palmi appoggiati a terra, respirando piano finché il respiro e la terra sembrano trovare lo stesso passo.",
		"si inginocchia e posa entrambi i palmi sulla terra, a occhi chiusi, come in ascolto di un battito molto più in basso.",
	},
	["cls.druid.muse.w07.085"] = {
		"L'incantesimo per Moonglade mi lascia sempre un po' {g:stordito|stordita}, come se il mondo fosse stato piegato e io fossi {g:rimasto|rimasta} nella piega.",
		"Arrivando a Moonglade per incantesimo faccio sempre un passo per controllare che il terreno sia vero. Lo è sempre, e sembra sempre un dono.",
	},
	["cls.druid.muse.w07.086"] = {
		"I druidi sono pessimi giardinieri. Continuiamo a lasciar crescere le cose dove vogliono.",
		"Chiedi a un druido di mettere in ordine un giardino e te lo restituirà più selvatico, più sano e molto più difficile da attraversare.",
	},
	["cls.druid.muse.w07.087"] = {
		"Sotto un tetto dormo leggero e mi sveglio tutto {g:indolenzito|indolenzita}. Con la terra sotto la schiena dormo come una radice.",
		"Dammi un letto morbido e resterò {g:sveglio|sveglia} a contare i muri. Dammi del muschio e mi addormento prima di finire il pensiero.",
	},
	["cls.druid.pray.w07.001"] = {
		"Cenarius, Signore della Foresta: dammi la pazienza della quercia, e il giudizio per capire quando invece essere il lupo.",
		"Signore della Foresta, se ascolti le voci piccole: custodisci l'equilibrio dentro di me, e fa' che io curi più di quanto strappi.",
	},
	["cls.druid.quest_complete.w07.001"] = {
		"Sistemato. La ricompensa va bene, ma la vera paga è un angolo di mondo che sta un po' più dritto.",
		"Pagato, e il giusto. Eppure la parte che terrò è la sensazione di una cosa rimessa a posto.",
		"La borsa è gradita. Il silenzio dopo, quando qualcosa è stato rimesso a posto, vale di più.",
	},
	["cls.druid.quest_complete.w07.002"] = {
		"Ecco. Se qualcos'altro da queste parti ha bisogno di cure, mandami a chiamare.",
		"Tutto fatto. Chiamami di nuovo, se la natura da queste parti ha bisogno di una mano.",
		"Finito. Un albero vicino a me c'è sempre, se avrai ancora bisogno.",
	},
	["cls.druid.quest_complete.w07.003"] = {
		"accetta la ricompensa con un breve cenno e la ripone senza contarla, lo sguardo già all'orizzonte.",
		"intasca il compenso senza guardarlo e passa più tempo a spazzolarsi via dalle maniche la polvere della strada.",
	},
	["cls.druid.quest_complete.w07.004"] = {
		"Qualunque cosa mi abbiano dato, l'avrei scambiata con la promessa di lasciare in piedi un vecchio albero.",
		"Le monete sono utili. La promessa che qualcuno lascerà stare le siepi lo sarebbe di più, ma non è mai tra le offerte.",
	},
	["cls.druid.quest_complete.w07.005"] = {
		"Un altro compito tolto dalle spalle. Camminerò un po' fuori strada prima di prendere il prossimo, e lascerò che la terra mi rimetta in ordine.",
		"Finito, e mi sento più {g:leggero|leggera}. Prima di qualunque altra cosa, un'ora tranquilla in un posto verde.",
		"Questo non mi pesa più. Mi siederò un po' lontano dalla strada e lascerò che il respiro rallenti al passo della terra.",
	},
	["cls.druid.quest_complete.w07.006"] = {
		"Ho fatto ciò che mi era stato chiesto. Se la terra ne avesse bisogno è una domanda che continuerò a rigirarmi per un po'.",
		"È finito, e loro sono contenti. La natura potrebbe avere un'opinione diversa: di solito ci mette una stagione a esprimerla.",
		"Mi hanno {g:ringraziato|ringraziata} di cuore. Aspetterò il grazie della terra, che arriva più lento e mai a parole.",
	},
	["cls.druid.quest_complete.w07.007"] = {
		"È stato un piacere. Tieni d'occhio la terra intorno a te: ti dirà che qualcosa non va prima di chiunque altro.",
		"Con piacere. La prossima volta guarda gli animali: ti avvisano prima che arrivino i guai.",
	},
	["cls.druid.quest_complete.w07.008"] = {
		"si attarda dopo lo scambio, accovacciandosi a strappare un'erbaccia al bordo del sentiero prima di ripartire.",
		"chiude la faccenda in poche parole e si pulisce le mani su un ciuffo d'erba, come se il compito vi avesse lasciato qualcosa.",
	},
	["cls.druid.quest_complete.w07.009"] = {
		"Molti di questi incarichi si pagano in vite, in un modo o nell'altro. Spero che questo abbia comprato più di quanto è costato.",
		"Se per finirlo è stato versato del sangue, voglio che ne sia valsa la pena. È l'unica contabilità di cui mi fido.",
	},
	["cls.druid.quest_complete.w07.010"] = {
		"Finito, e nessuno è stato trasformato in niente. La chiamo una buona giornata di lavoro.",
		"Tutto sistemato, e non mi sono dovuti spuntare gli artigli neanche una volta. Notevole.",
		"Concluso, e nemmeno una forma cambiata per rabbia. L'orso ne resterà deluso.",
	},
	["cls.druid.quest_complete.w07.011"] = {
		"Un compito piccolo per un piccolo guaio. La natura è fatta quasi tutta di cose piccole, e si sommano.",
		"Niente di grandioso. Ma un bosco è solo diecimila piccole cose che stanno in piedi insieme.",
	},
	["cls.druid.quest_complete.w07.012"] = {
		"Per quanto ci sia voluto, ci è voluto il tempo necessario. Chiedi a una quercia cosa pensa delle scadenze.",
		"Finito al suo ritmo, l'unico che abbia mai tenuto qualunque cosa valga la pena di fare.",
		"Veloce o lento, è finito come si deve. È l'unica velocità che conta.",
	},
	["cls.druid.quest_complete.w07.013"] = {
		"Vuoi ringraziarmi? Pianta qualcosa, qualsiasi cosa, e lasciala crescere. È paga sufficiente.",
		"Non servono discorsi. Metti un seme nella terra prima che cambi la stagione, e siamo pari.",
	},
	["cls.druid.quest_complete.w07.014"] = {
		"annusa il compenso con curiosità prima di riporlo, una vecchia abitudine che {g:gli|le} vale uno sguardo perplesso.",
		"accetta la ricompensa, poi la saggia distrattamente con i denti, come una creatura saggia qualsiasi cosa nuova.",
	},
	["cls.druid.quest_complete.w07.015"] = {
		"I cervi non sanno niente di tutto questo. È la misura migliore che ho: la natura che va avanti, indisturbata.",
		"Là fuori una volpe sbriga la sua giornata senza sapere cosa si è sistemato qui. Ed è bene che sia così.",
	},
	["cls.druid.quest_complete.w07.016"] = {
		"Un'altra promessa mantenuta. La parola di un druido dovrebbe essere lenta a spezzarsi come una radice.",
		"Avevo detto che l'avrei portato a termine, e l'ho fatto. Nemmeno le radici mollano a metà.",
		"Avevo dato la mia parola, e ora è mantenuta. Mi importa più di qualunque cosa ci fosse nella borsa.",
	},
	["cls.druid.quest_complete.w07.017"] = {
		"Bene! Una preoccupazione in meno per questa gente, e un motivo in più per riprendere la strada col sorriso.",
		"Ecco qua. Tutti un po' più contenti, persino i corvi, probabilmente.",
		"Splendido. Adoro i finali in cui non c'è niente da seppellire.",
	},
	["cls.druid.quest_complete.w07.018"] = {
		"Se mi hanno pagato per sfoltire le bestie, dopo dovrò controllare di non averle sfoltite troppo. L'equilibrio non giudica le intenzioni.",
		"Pagato per abbattere, forse, o per recuperare, o per combattere. Qualunque cosa fosse, terrò d'occhio ciò che ricresce al suo posto.",
	},
	["cls.druid.quest_complete.w07.019"] = {
		"china il capo davanti a chi aveva chiesto, con la lenta cortesia di chi è abituato al ritmo degli alberi.",
		"fa un piccolo inchino solenne, più adatto a una radura che a un banco di bottega, e prende congedo.",
	},
	["cls.druid.quest_complete.w07.020"] = {
		"La gente chiede aiuto per i guai che vede. Per il male più silenzioso della terra, nessuno appende mai un avviso.",
		"Fatto, e volentieri. Ma i guai che più hanno bisogno di un druido non arrivano mai con una ricompensa.",
	},
	["cls.druid.quest_complete.w07.021"] = {
		"Sistemato. Concedi alla terra qui intorno qualche giorno di quiete, e il resto lo aggiusterà da sola.",
		"Questa era la mia parte. Il resto spetta al tempo e al terreno, e loro sono più bravi di me.",
		"Dalla mia parte è fatto. Radici e pazienza penseranno al resto.",
	},
	["cls.druid.quest_complete.w07.022"] = {
		"Chissà perché, un compito non mi sembra mai concluso finché, dopo, non passo un po' di tempo fra le cose vive.",
		"Il grazie di chi l'ha chiesto chiude l'accordo. Qualche minuto con i palmi sulla terra chiude il compito.",
	},
	["cls.druid.quest_complete.w07.023"] = {
		"lascia uscire dal naso un lungo respiro, e la tensione del compito scivola via come acqua nella sabbia.",
		"si stiracchia lentamente, dalla punta delle dita ai talloni, come un animale dopo una lunga attesa.",
		"ruota il collo lentamente finché qualcosa cede con uno scricchiolio sommesso, e con esso se ne va un po' della rigidità del compito.",
	},
	["cls.druid.quest_complete.w07.024"] = {
		"Un'altra ricompensa che probabilmente spenderò in semi. I mercanti penseranno che io coltivi i campi vestendo in modo assai strano.",
		"Lo spenderò in qualcosa di sensato, come i semi, e in qualcosa di sciocco, come un pasto caldo che avrei potuto raccogliere da me.",
	},
	["cls.druid.quest_complete.w07.025"] = {
		"Il Cenarion Circle la chiamerebbe una piccola gentilezza e se ne aspetterebbe altre dodici entro la fine della stagione. E avrebbe ragione.",
		"Un'altra cosa che potrei raccontare agli anziani di Moonglade, se mai me lo chiedessero. Non lo faranno. Annuirebbero e basta, aspettandosi la prossima.",
	},
	["cls.druid.quest_complete.w07.026"] = {
		"Lo chiamano un prezzo giusto. Lo deciderà la terra, fra qualche stagione.",
		"Paga onesta, dicono. Giudicherò da come sarà la collina la prossima primavera.",
	},
	["cls.druid.quest_complete.w07.027"] = {
		"È fatto. Tratta bene la terra qui, e lei tratterà bene te.",
		"Finito. Sii gentile con ciò che cresce intorno a te: se ne ricorda.",
	},
	["cls.druid.quest_progress.w07.001"] = {
		"Non è finito, ma si muove. Come la linfa a inizio primavera: non la vedi, ma sale.",
		"Una parte di strada è fatta. Il resto lo farò al passo della terra, non di chi me l'ha chiesto.",
		"Un po' più avanti. Gli alberi crescono un dito alla volta, e nessuno li chiama lenti.",
	},
	["cls.druid.quest_progress.w07.002"] = {
		"si ferma, fa il conto di ciò che resta e riparte con l'andatura tranquilla e costante di un animale in cammino.",
		"ripone quanto raccolto finora, annusa l'aria come per orientarsi e riprende il cammino.",
		"dà un'occhiata al terreno già percorso, poi si volge al resto senza una parola.",
	},
	["cls.druid.quest_progress.w07.003"] = {
		"C'è tutto. Pronto da consegnare, come un cesto pieno alla fine della raccolta.",
		"Tutto quello che volevano, raccolto. Andrò da loro passando fra gli alberi, se ce ne sono.",
		"Raccolto completo. È ora di posarlo alla porta giusta.",
	},
	["cls.druid.reputation_change.w07.001"] = {
		"Si stanno affezionando a me, piano, come un albero che si scalda in primavera. Le cose buone crescono a quel ritmo, o non crescono affatto.",
		"Un po' più di fiducia da parte loro. La curerò come curerei un germoglio: con attenzione, e senza fissarlo troppo.",
		"Il mio nome qui sta mettendo radici. Le radici non fanno rumore, ma tengono.",
	},
	["cls.druid.rez.w07.001"] = {
		"Il ciclo mi ha {g:preso|presa} per un momento e poi mi ha {g:restituito|restituita}. A quanto pare non sono ancora {g:pronto|pronta} a nutrire il prato.",
		"Prima la morte, poi di nuovo la vita. Ogni druido predica il ciclo; pochi possono lamentarsene da entrambe le parti.",
	},
	["cls.druid.rezother.w07.001"] = {
		"In piedi! Lo scontro non è finito, e nemmeno tu.",
		"Respira. Alzati. Qui non abbiamo finito.",
	},
	["cls.druid.rezother.w07.002"] = {
		"In mezzo a tutto questo, una vita strappata alla terra. Un giorno la natura vorrà qualcosa in cambio.",
		"La morte aveva già cominciato il suo lavoro. Le ho chiesto di restituire questa vita, e per una volta l'ha fatto.",
	},
	["cls.druid.thanks.w07.001"] = {
		"Grazie. La gentilezza penetra come l'acqua nella terra secca: non la dimenticherò presto.",
		"Ti ringrazio. La passerò a qualcosa che cresce, come farebbe la natura.",
	},
	["cls.druid.thanks.w07.002"] = {
		"Grazie. Se mai ti servisse un orso, sai dove trovarne uno.",
		"Grazie davvero. Se mai qualcosa avesse bisogno di essere curato, o sbranato, chiamami.",
	},
	["cls.druid.threat.w07.001"] = {
		"Arretra piano. È quello che fanno gli animali saggi.",
		"I cervi sanno quando andarsene. Abbi la saggezza di un cervo.",
		"Ogni creatura qui sa quando voltarsi e andare. Fai come loro.",
	},
	["cls.druid.threat.w07.002"] = {
		"Faccio prosperare i rovi nella sabbia. Tu saresti un lavoro molto più facile.",
		"Passo le giornate a convincere le piante a crescere. Immagina cosa potrei convincere te a fare.",
		"Il mio mestiere è far crescere le cose. Farle smettere è l'altra metà.",
	},
	["cls.druid.threat.w07.003"] = {
		"Ti restituirei alla terra senza rancore. Dovrebbe spaventarti più della rabbia.",
		"Non ti odierò per questo. Lascerò semplicemente che la terra ti prenda. Pensaci.",
		"Niente rabbia, niente rancore. Solo la terra che aspetta. Vattene.",
	},
	["cls.druid.threat.w07.004"] = {
		"si immobilizza e regge lo sguardo dell'altro senza battere ciglio, come fa una creatura selvatica prima di decidere.",
		"lascia che il silenzio si allunghi finché non ha detto tutto ciò che c'era da dire.",
		"osserva l'altro senza una parola, paziente come una pietra, e altrettanto difficile da smuovere.",
	},
	["cls.druid.threat.w07.005"] = {
		"Posso aspettare qui finché il muschio non ricopre tutti e due. E tu?",
		"Gli alberi mi hanno insegnato ad aspettare. Vuoi vedere quanto?",
	},
	["cls.druid.victory.w07.001"] = {
		"Al resto penseranno scarafaggi e vermi. Niente va sprecato.",
		"Torna alla terra. Qualcosa di piccolo e verde te ne sarà grato.",
		"Resta lì. Per la prossima primavera farai parte di qualcosa di meglio.",
	},
	["cls.druid.victory.w07.002"] = {
		"Lascia rallentare il cuore. Non deve più cacciare.",
		"Butta fuori il fiato. Lo scontro è finito, il corpo non l'ha ancora saputo.",
		"Piano, adesso. Di' al sangue che può smettere di correre.",
	},
	["cls.druid.victory.w07.003"] = {
		"Hai lottato per la tua vita. Non c'è vergogna in questo, né nel perderla.",
		"Hai tenuto la posizione finché hai potuto. La natura non chiede altro a nessuno.",
		"Hai lottato per ogni respiro. È tutto ciò che può fare un essere vivente.",
	},
	["cls.druid.victory.w07.004"] = {
		"Più tardi chiederò scusa ai cespugli. Hanno visto tutto.",
		"Mi spiace per i fiori. Erano in mezzo, soprattutto in mezzo a me.",
		"In tutto questo qualche felce è finita calpestata. Qualcuno me lo rinfaccerà.",
	},
	["cls.druid.victory.w07.005"] = {
		"lascia andare un lungo respiro, e la furia selvatica defluisce dalla sua postura come l'acqua dalla sabbia.",
		"resta un momento nel silenzio improvviso, finché il respiro non si accorda al passo più lento del mondo.",
		"scrolla le spalle una volta, e l'ultima traccia dello scontro scivola via.",
	},
	["cls.druid.victory.w07.006"] = {
		"Tagli, graffi, un livido degno di nota. I rovi hanno fatto di peggio.",
		"Niente che un po' di cure non possa sistemare. Vediamo il danno.",
	},
	["cls.druid.victory.w07.007"] = {
		"La bilancia torna indietro di un capello. È tutto quello che può fare un solo scontro.",
		"Un po' più in pari di prima. La bilancia non sta mai del tutto ferma: oscilla solo di meno.",
		"Di nuovo in pari, o quasi. La natura non pretende la perfezione.",
	},
	["cls.druid.victory.w07.008"] = {
		"Riposa, ora. Difendevi solo il tuo territorio, come avrei fatto io.",
		"Dormi. Era fame, non crudeltà. Conosco la differenza.",
		"Entra piano nel buio. Non hai fatto niente che la tua specie non faccia.",
	},
	["cls.druid.victory.w07.009"] = {
		"Di nuovo sotto terra, e stavolta per sempre. Ci penseranno le radici.",
		"Ecco. Riposa come avresti dovuto fare la prima volta.",
		"La terra ti aveva già preso una volta. Stavolta lascia che ti tenga.",
	},
	["cls.druid.victory.w07.010"] = {
		"Perfino i vermi ci penseranno due volte, con te. La terra se la caverà, col tempo.",
		"Fatto. Ci vorrà un po' per togliere questo fetore dall'aria.",
	},
	["cls.druid.victory.w07.011"] = {
		"Torna pietra, acqua e vento. Silenzio, adesso. Sei dove devi stare.",
		"Il mondo da cui ti avevano strappato ti riprende. Per te non c'è fine più gentile.",
	},
	["cls.druid.victory.w07.012"] = {
		"Entro un anno ti avrà coperto il muschio, la ruggine in due. Il bosco non ha fretta, ma finisce sempre il lavoro.",
		"Ripensaci un po', lì per terra. L'edera arriverà a momenti.",
	},
	["cls.druid.victory.w07.013"] = {
		"Questa l'hai scelta tu. Almeno il cinghiale non sceglie mai.",
		"Una bestia combatte perché deve. Tu potevi scegliere. Per questo ti piangerò di meno.",
		"Il lupo non ha scelta. Tu l'avevi, e hai scelto male.",
	},
	["cls.druid.victory.w07.014"] = {
		"Siete a posto? Fatemi vedere i tagli, ci penso io.",
		"In fila, prima chi è ferito. Nessuno se ne va sanguinando.",
		"Bel lavoro. Ora fatemi vedere chi zoppica.",
	},
	["cls.druid.victory.w07.015"] = {
		"Niente male. La natura sarebbe stata fiera di un branco così.",
		"Abbiamo cacciato come un branco. Potrei abituarmici.",
	},
	["cls.druid.victory.w07.016"] = {
		"Nessuno l'ha visto tranne la terra, e la terra non fa pettegolezzi.",
		"Da {g:solo|sola}, e ancora in piedi. Alla natura, in fondo, piace così.",
		"Di nuovo io e il silenzio. Mi sta bene.",
	},
	["cls.druid.victory.w07.017"] = {
		"Dovrei smettere di fare quel brontolio basso dopo gli scontri. La gente mi guarda strano.",
		"Dopo uno scontro dimentico sempre in che forma sono. I locandieri sono sempre felici di ricordarmelo.",
	},
	["cls.druid.victory.w07.018"] = {
		"Qualunque cosa cresca qui intorno ora è un po' più al sicuro. Per uno scontro basta e avanza.",
		"Un pericolo in meno per ciò che è giovane e verde. Come ricompensa mi basta.",
	},
	["cls.druid.victory.w07.019"] = {
		"resta accanto al nemico sconfitto un po' più del necessario, a capo chino, poi riparte.",
		"guarda il caduto per un lungo respiro, senza trionfo, e poi distoglie lo sguardo.",
	},
	["cls.druid.victory.w07.020"] = {
		"Qualcosa, nella natura, se n'è accorto. Spero che il suo giudizio sia stato equo.",
		"Il bosco tiene un suo registro. Chissà in quale colonna è finito questo.",
		"Ho spostato l'equilibrio o l'ho rimesso a posto? Non lo saprò mai con certezza.",
	},
	["cls.druid.victory.w07.021"] = {
		"Ah! Le vecchie querce avrebbero annuito, a questa.",
		"Così la natura chiude una discussione. In fretta, e senza appello.",
	},
	["cls.druid.victory.w07.022"] = {
		"Prima mossa troppo lenta. La prossima volta, meno attesa e più decisione.",
		"C'era una lezione, lì dentro. La natura insegna a buon mercato, se presti attenzione.",
		"Da ricordare: lascia che sia il nemico a venire da me. Il terreno favorisce chi sa aspettare.",
	},
	["cls.druid.victory.w07.023"] = {
		"Torna al ciclo. Non gli dovevi altro che questo, e io nemmeno.",
		"Dentro il lungo ciclo. Gira lento, ma gira per tutti.",
	},
	["cls.druid.victory.w07.024"] = {
		"Oggi la natura era dalla mia parte. Domani cercherò di meritarmelo.",
		"Oggi il verde ha combattuto con me. Non lo darò per scontato.",
		"Il verde mi ha prestato di nuovo la sua forza. Gli devo una giornata tranquilla.",
	},
	["cls.druid.victory.w07.025"] = {
		"osserva il terreno calpestato, come se contasse quanto è costato lo scontro alla terra.",
		"guarda la terra smossa attorno al luogo dello scontro e aggrotta la fronte, come davanti a un orto dopo il passaggio di una mandria.",
	},
	["cls.druid.victory.w07.026"] = {
		"Un giorno sarò io a giacere immobile, e qualcosa si nutrirà di me. Giusto così. Solo, non ancora.",
		"Lo stesso ciclo verrà a prendermi, alla fine. Non ce l'ho con lui. Vorrei solo qualche stagione in più, prima.",
		"Un giorno anch'io farò da concime all'erba. Preferirei solo che fosse lontano.",
	},
	["cls.druid.victory.w07.027"] = {
		"Gli scoiattoli ne parleranno per settimane.",
		"C'è un corvo lassù che lo sta già raccontando ai suoi amici.",
	},
	["cls.druid.victory.w07.028"] = {
		"Bene. Qualcun altro? No? Perfetto. Vorrei sedermi.",
		"Fatto. Una macchia di muschio e un minuto per sedermi, non chiedo altro.",
		"Finita. Qualcuno mi trovi un ceppo su cui sedermi.",
	},
	["cls.druid.victory.w07.029"] = {
		"I vecchi druidi dicono che ogni morte manda un'increspatura nel Sogno. Chissà fin dove è arrivata questa.",
		"Un'increspatura nel Sogno, direbbero gli anziani. Piccola, e già svanita.",
	},
	["cls.druid.victory.w07.030"] = {
		"C'è mancato poco. La terra stava per prendersi tutti e due.",
		"Troppo vicino alle radici per stare tranquilli. La prossima volta, cure prima.",
	},
	["cls.druid.victory.w07.031"] = {
		"Fatto. Non mi è piaciuto, e lo rifarei.",
		"Necessario, non piacevole. Gran parte di quel che fa un druido è così.",
		"Nessun orgoglio. Nemmeno rimpianti. La natura non chiede mai scusa, e io ho smesso di pretenderlo.",
	},
	["cls.druid.victory.w07.032"] = {
		"Ascolta. Gli uccelli ricominciano a cantare. È così che capisci che è davvero finita.",
		"Tornano i piccoli rumori: gli insetti, un uccello, le foglie. La natura ha deciso che è tutto a posto.",
	},
	["cls.druid.victory.w07.033"] = {
		"Adesso c'è un seme che non verrà calpestato. Anche le piccole vittorie sono vittorie.",
		"Forse ho salvato una ghianda. Mi basta.",
	},
	["cls.druid.victory.w07.034"] = {
		"Qualunque forma abbia preso quello scontro, sono sempre io a uscirne. Bene.",
		"Pelliccia o pelle nuda, chi se ne va sono sempre io. Controlla le ferite e via.",
	},
	["cls.druid.victory.w07.035"] = {
		"Era molto più forte di me, ed è a terra. La pazienza batte la forza più spesso di quanto alla forza piacerebbe.",
		"Più forte di me, eppure giace lì. La via lenta funziona.",
	},
	["cls.druid.victory.w07.036"] = {
		"La natura ha visto tutto e non ha detto nulla. Non lo fa mai. Ci ricresce sopra e basta.",
		"Gli alberi non esultano e non piangono. Continuano a crescere. Ci proverò anch'io.",
		"Le radici lo assorbiranno e ne faranno qualcosa, senza commenti.",
	},
	["cls.druid.victory.w07.037"] = {
		"Dicono che la natura sia crudele. La natura è rimasta a guardare mentre io facevo tutto.",
		"Il merito se lo prende la natura, naturalmente. Come sempre.",
	},
	["cls.druid.victory.w07.038"] = {
		"volge il viso all'aria aperta e per un po' respira e basta, lasciando che il mondo torni.",
		"resta in ascolto del silenzio che viene dopo, come si ascolta un fiume che si calma dopo la piena.",
	},
	["cls.druid.victory.w07.039"] = {
		"Un'altra cosa restituita al verde. Tengo un conto che nessun altro tiene.",
		"Anche questo torna al verde. Cerco di ricordarli tutti, almeno per un po'.",
	},
	["cls.druid.victory.w07.040"] = {
		"In piedi, una spolverata, e si riparte. Questa è tutta la danza della vittoria di un druido.",
		"Niente urla di gioia. Solo un cenno alla terra, e avanti.",
	},
]==])
