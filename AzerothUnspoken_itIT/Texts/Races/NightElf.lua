-- Base texts in Italian, ADR 0063: the lines of the night elf only (a rule that asks exactly this race and no class).
-- One source per pack, context "race:nightelf": built at login only for a character of this race, let go otherwise
-- (LANG-2). The rules are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("race:nightelf", "itIT", "base_combat", [==[
	["battle.nelf.01"] = {
		"Diecimila anni di veglia, e ancora il mondo produce mostri.",
		"Ho visto querce nascere da una ghianda, e mai una guerra finire.",
	},
	["battle.nelf.02"] = {
		"La luna è alta. Elune vede ogni cosa, e stanotte vede te.",
		"La luna d'argento è testimone. Che sia lei a giudicare chi resta in piedi.",
	},
	["victory.nelf.01"] = {
		"Lascia che le radici ti accolgano. Il bosco dimentica in fretta, ed è un dono.",
		"Il muschio ti coprirà prima della prossima luna. Ci sono fini peggiori.",
	},
	["lowhp.11"] = {
		"Elune, non distogliere lo sguardo. Non ora.",
		"Signora della luna, dammi ancora un respiro. Uno solo.",
	},
	["race.nightelf.battle.001"] = {
		"Per Darnassus e per i kaldorei!",
		"Avanti, allora. Il mio popolo è sopravvissuto a cose peggiori di te.",
		"Elune-adore. A te servirà più che a me.",
	},
	["race.nightelf.battle.002"] = {
		"Respira lento. Muoviti come il vento nell'erba; colpisci come il gufo.",
		"Prima il silenzio, poi il colpo. Il mio popolo lo sapeva molto prima che arrivassero gli orchi.",
	},
	["race.nightelf.battle.003"] = {
		"scivola in posizione di combattimento senza un suono, in bilico come una sentinella al margine del bosco.",
		"si fa immobile, dell'immobilità di un grande felino un battito prima del balzo.",
	},
	["race.nightelf.lowhp.001"] = {
		"Non ancora. Ho visto troppe stagioni per finire in questa.",
		"La terra è paziente. Che mi aspetti ancora un poco.",
		"Mortale, sì. Ma non oggi.",
	},
	["race.nightelf.threat.001"] = {
		"Sono {g:stato|stata} paziente più a lungo di quanto il tuo popolo tenga registri. Non mettere alla prova la fine della mia pazienza.",
		"Vattene. La foresta nasconde molte tombe, e nessuna è la mia.",
	},
	["race.nightelf.victory.001"] = {
		"Rapido e pulito. Le Sentinelle approverebbero.",
		"Fatto, e senza sprechi. È così che combattono i kaldorei.",
		"Di nuovo silenzio. Bene: la foresta non ama le grida.",
	},
	["race.nightelf.victory.002"] = {
		"Ricorderò questo scontro più a lungo di chiunque l'abbia visto. È il peso di una memoria lunga.",
		"Un'altra battaglia per il lungo registro che il mio popolo tiene a mente. Non sembra mai accorciarsi.",
		"È finita. Ho smesso di contare queste cose; la mia memoria lo fa comunque per me.",
	},
	["race.nightelf.victory.003"] = {
		"abbassa la guardia con la morbidezza di un grande felino che si accoccola, gli occhi ancora sui margini delle cose.",
		"si raddrizza ed espira, senza fretta, come se lo scontro fosse stato solo una folata passeggera.",
	},
	["race.nightelf.battle.w08.001"] = {
		"Da diecimila anni il mio popolo veglia sulle foreste. Vieni a mettere alla prova la guardia.",
		"Ashenvale ricorda ogni intruso. Anch'io.",
		"Un saluto da Darnassus, consegnato a mano.",
	},
	["race.nightelf.battle.w08.002"] = {
		"Silenzio, allora. Un kaldorei combatte a bocca chiusa.",
		"Nessun grido di guerra. Il mio popolo ha imparato da tempo che i chiassosi muoiono per primi.",
		"Silenzio. Lasciamo parlare i colpi: i miei si esprimono meglio.",
	},
	["race.nightelf.battle.w08.003"] = {
		"Le Sentinelle dicono che ogni guerra, da quando il mondo andò in pezzi, sia sempre la stessa guerra con una faccia nuova. Vediamo questa.",
		"Il mio popolo combatte, in una forma o nell'altra, da prima che il mare inghiottisse il Pozzo. Eccone un'altra forma.",
	},
	["race.nightelf.battle.w08.004"] = {
		"scivola in una posizione bassa, {g:silenzioso|silenziosa} e {g:pronto|pronta} come un respiro trattenuto.",
		"socchiude gli occhi luminosi, e il volto si fa immobile come una pozza nel bosco.",
	},
	["race.nightelf.battle.w08.005"] = {
		"Per le Sentinelle che non sono tornate a casa!",
		"Le radici di Teldrassil vanno in profondità, e le mie pure!",
		"Per ogni bosco che hai calpestato!",
	},
	["race.nightelf.battle.w08.006"] = {
		"Respira come respira la foresta: lento, profondo, senza paura. Poi muoviti.",
		"Piedi leggeri, respiro basso, occhi sulle spalle. Il resto viene da sé.",
		"Basso e leggero, come la foglia prima di cadere. Adesso.",
	},
	["race.nightelf.battle.w08.007"] = {
		"Hai scelto di litigare con un popolo che si allena da diecimila anni. Coraggioso.",
		"Fra tanti da sfidare, hai scelto chi ha una memoria lunghissima. Mi ricorderò anche di te.",
		"Una vita breve dovrebbe insegnare la prudenza. A te non l'ha insegnata.",
	},
	["race.nightelf.battle.w08.008"] = {
		"Fatti da parte o mettiti contro di me. La foresta non concede una terza scelta.",
		"Ti darò la stessa risposta che la foresta dà a ogni intruso, prima o poi.",
	},
	["race.nightelf.battle.w08.009"] = {
		"fa ruotare le spalle una volta, le lunghe orecchie piegate all'indietro come quelle di un nightsaber.",
		"si erge in tutta la sua altezza di kaldorei e lascia che il nemico se la guardi bene.",
	},
	["race.nightelf.battle.w08.010"] = {
		"Qualunque cosa tu sia, non sei la prima minaccia per il mio popolo, e non sarai la peggiore.",
		"Demoni, draghi, il Flagello sull'Hyjal... tu sei un capitolo breve. Chiudiamolo.",
	},
	["race.nightelf.battle.w08.011"] = {
		"Demone. Il mio popolo uccide quelli della tua specie da quando il Pozzo dell'Eternità è andato perduto.",
		"Ancora la Legione. Diecimila anni, e non avete ancora imparato a starci lontani.",
	},
	["race.nightelf.battle.w08.012"] = {
		"Il Flagello è arrivato anche sull'Hyjal. Non se n'è andato come era venuto.",
		"Cosa morta. Le foreste del mio popolo non hanno posto per te: lascia che ti accompagni alla porta.",
	},
	["race.nightelf.battle.w08.013"] = {
		"Ah, compagnia. Cominciava a esserci quasi troppo silenzio.",
		"Finalmente qualcosa che non è un albero. Non che gli alberi mi dispiacciano.",
		"Bene, una visita. Stavo quasi per mettermi a parlare col muschio.",
	},
	["race.nightelf.battle.w08.014"] = {
		"Elune, non ti chiedo la vittoria. Solo occhi limpidi e un cuore saldo.",
		"Madre Luna, tienimi lo sguardo acuto. Al resto penso io.",
	},
	["race.nightelf.battle.w08.015"] = {
		"La luce della luna dalla mia parte e il buio alle spalle. Avresti dovuto aspettare il giorno.",
		"Questa è la nostra ora, l'ora dei kaldorei. Hai scelto il momento sbagliato.",
	},
	["race.nightelf.battle.w08.016"] = {
		"E va bene. In fretta, allora. Preferirei spendere i miei anni in qualsiasi altra cosa.",
		"Non era quello che avevo in mente per quest'ora, ma la foresta insegna a prendere ciò che viene.",
		"Se deve succedere, che succeda in modo pulito. Il mio popolo ha poca pazienza per il disordine.",
	},
	["race.nightelf.battle.w08.017"] = {
		"lascia uscire un sibilo basso fra i denti, il suono di una macchia di Darkshore con qualcosa a caccia là dentro.",
		"fa un passo leggero di lato, come si muove una Sentinella lungo un sentiero sotto la luna, e aspetta il primo errore.",
	},
	["race.nightelf.battle.w08.018"] = {
		"Per Nordrassil, e per tutto ciò che ci è costato!",
		"Per la Luna e per gli alberi!",
	},
	["race.nightelf.battle.w08.019"] = {
		"Dopo Hyjal una ferita può finirmi come chiunque altro. Strano quanto mi faccia combattere meglio.",
		"Mortali, ora, tutti quanti. Le sacerdotesse lo chiamano un peso; in battaglia somiglia piuttosto a uno sperone.",
	},
	["race.nightelf.battle.w08.020"] = {
		"Ashenvale ha già perso abbastanza per colpa di asce e fuoco. Oggi non porterai via niente a nessuno.",
		"I kaldorei vegliano sui luoghi selvaggi da prima che la tua specie avesse un nome. Lasciali in pace.",
	},
	["race.nightelf.lowhp.w08.001"] = {
		"Le sacerdotesse lo dissero chiaro dopo Hyjal: ora possiamo morire. Preferirei non verificare quanto sia facile.",
		"Da quando il dono dell'Albero del Mondo si è esaurito, posso morire {g:dissanguato|dissanguata} come chiunque. Preferirei non dimostrarlo qui.",
	},
	["race.nightelf.lowhp.w08.002"] = {
		"Respira. Fermati. I kaldorei sono sopravvissuti a peggio sparendo per un momento.",
		"Un nightsaber ferito si fa silenzioso, non furioso. Silenzio, allora.",
	},
	["race.nightelf.lowhp.w08.003"] = {
		"Tutto qui? La corteccia di Teldrassil mi ha dato schegge peggiori.",
		"Perdo sangue, ma non la partita. I kaldorei non cadono così facilmente.",
		"Ah. Le radici di Teldrassil mi hanno fatto inciampare peggio di così.",
	},
	["race.nightelf.lowhp.w08.004"] = {
		"barcolla, una mano premuta sulla ferita, la luce negli occhi che vacilla come una candela quasi consumata.",
		"cade su un ginocchio, il fiato corto, poi si rialza con la testardaggine di un vecchio albero che si rifiuta di cadere.",
	},
	["race.nightelf.lowhp.w08.005"] = {
		"Un kaldorei si aspetta secoli. Questo scontro sembra avere altri progetti.",
		"Strano quanto si rimpicciolisce il mondo con il sangue negli occhi. Diecimila anni di storia, e io vedo solo il prossimo respiro.",
		"Troppo presto. La vita breve il mio popolo la sta ancora imparando; io mi rifiuto di impararla tutta oggi.",
	},
	["race.nightelf.lowhp.w08.006"] = {
		"La luna è alta. Elune, se stai guardando, questo sarebbe un buon momento.",
		"Almeno sotto la luna. Se cado, cado dove lei può vedermi.",
	},
	["race.nightelf.lowhp.w08.007"] = {
		"Questa me la ricorderò. E io ricordo molto, molto a lungo.",
		"Hai versato sangue kaldorei. Il mio popolo non dimentica un debito così.",
		"Segnatelo: i kaldorei tengono conti lunghi.",
	},
	["race.nightelf.threat.w08.001"] = {
		"Una Sentinella avrebbe già scoccato. Ringrazia che ci sia solo io, e vattene.",
		"Il mio popolo ha difeso Ashenvale per diecimila anni da cose peggiori di te. Torna indietro.",
		"Ho la pazienza di un kaldorei, che dura secoli, e la sua collera, che si accende in un attimo. Scegli tu quale incontrare.",
	},
	["race.nightelf.threat.w08.002"] = {
		"Non mi vedrai arrivare. Non ci vedete mai arrivare. Questo è l'unico avvertimento.",
		"Ricordati la mia faccia. La prossima volta non avrai modo di vederla.",
		"I kaldorei svaniscono nella notte quando vogliono. Spera che io non lo voglia.",
	},
	["race.nightelf.victory.w08.001"] = {
		"Finita. Il mio popolo è sopravvissuto agli imperi; non potevi certo fare eccezione.",
		"A terra. Siamo sopravvissuti all'orgoglio degli Highborne e al fuoco della Legione. Non avevi speranze.",
		"Ecco. Il mio popolo ha visto cadere re e draghi. Perdonami se non mi fermo a stupirmi.",
	},
	["race.nightelf.victory.w08.002"] = {
		"Un'altra vita finita. Dopo Hyjal capisco meglio quanto costa, anche quella di chi giace qui.",
		"Prima che il dono dell'Albero del Mondo andasse perduto, il mio popolo poteva fingere che la morte fosse per gli altri. Non più. Nemmeno per chi giace qui.",
	},
	["race.nightelf.victory.w08.003"] = {
		"inclina il capo, in ascolto oltre lo scontro di qualunque altra cosa si muova, e solo allora abbassa la guardia.",
		"si raddrizza piano, il bagliore ancora acceso negli occhi, e lascia che il silenzio si posi.",
	},
	["race.nightelf.victory.w08.004"] = {
		"Elune, ti ringrazio. Fa' che mi guadagni anche la prossima.",
		"Elune ha vegliato su di me. Spero di non averle dato motivo di distogliere lo sguardo.",
		"Elune, eri vicina. L'ho sentito, o ho voluto sentirlo, e in battaglia è quasi la stessa cosa.",
	},
	["race.nightelf.victory.w08.005"] = {
		"Ah! Ditelo ai gufi. Adorano i pettegolezzi.",
		"Non male per chi preferirebbe starsene sotto un albero a non far niente.",
		"Fatto! Qualcuno lo dica agli ippogrifi: a me non credono mai.",
	},
	["race.nightelf.victory.w08.006"] = {
		"La foresta se lo riprenderà, come si riprende tutto. Non è crudeltà: è fare ordine in casa.",
		"Le foglie cadute nutrono la primavera dopo, insegnano i druidi di Darnassus. Anche questo nutrirà qualcosa.",
		"Foglia alla terra, terra alla radice. Il vecchio ciclo, con una piccola spinta.",
	},
	["race.nightelf.victory.w08.007"] = {
		"Una minaccia in meno per i boschi sacri. Le Sentinelle potranno dormire un po' più tranquille.",
		"Fatto. Dite a Darnassus che il mondo è un po' più sicuro di prima.",
		"Finita. I boschi sono un po' più quieti, come dev'essere.",
	},
	["race.nightelf.victory.w08.008"] = {
		"si scuote la battaglia dai lunghi capelli e lascia andare un respiro lento.",
		"piega le lunghe dita una per una, come per contarle, e sembra {g:soddisfatto|soddisfatta} del totale.",
	},
	["race.nightelf.victory.w08.009"] = {
		"Gli umani ci avrebbero già fatto una canzone entro domani. Il mio popolo se lo ricorderà e basta, il che è peggio.",
		"Chi vive poco si vanta dopo ogni scontro. Io questo me lo ricorderò per moltissimo tempo, che è anche peggio.",
		"Certi popoli lo inciderebbero nella pietra. Il mio non lo dimenticherà mai, e basta.",
	},
	["race.nightelf.victory.w08.010"] = {
		"Riposa. La lotta è finita, e non ho niente contro ciò che lasci dietro di te.",
		"Ishnu-alah. Qualunque cosa tu fossi, ora sii in pace.",
		"Vai in pace. Questa parte non mi dà gioia; solo il fatto che sia finita.",
	},
	["race.nightelf.victory.w08.011"] = {
		"Torna da dove vieni. Diecimila anni, e i kaldorei finiscono ancora quello che la Legione comincia.",
		"Un altro demone disfatto. La Guerra degli Antichi non è mai davvero finita, dicono le vecchie sentinelle: si è solo fatta più piccola.",
	},
	["race.nightelf.victory.w08.012"] = {
		"alza il viso verso la luna per un lungo momento, come se facesse rapporto a qualcuno.",
		"si volta verso la luna e china il capo: un piccolo grazie senza parole.",
	},
	["race.nightelf.victory.w08.013"] = {
		"Il cuore corre ancora. Un kaldorei dovrebbe essere calmo. Un kaldorei ha anche il diritto di respirare.",
		"Mani ferme, cuore che batte forte. Le Sentinelle dicono che il cuore non impara mai davvero a tacere.",
	},
	["race.nightelf.victory.w08.014"] = {
		"Il prossimo? I kaldorei non si stancano in fretta, e io ho appena cominciato.",
		"E uno. Il mio popolo conta a migliaia; c'è ancora posto sul conto.",
		"Ancora, se volete. Il mio popolo ha diecimila anni di pratica nel ricominciare.",
	},
	["race.nightelf.victory.w08.015"] = {
		"Le Sentinelle parlano dei loro caduti come se la foresta li custodisse ancora. Di questo non parlerà nessuno.",
		"Tanti morti nella lunga storia del mio popolo. Ne aggiungo uno ai margini, senza nome.",
	},
	["race.nightelf.victory.w08.016"] = {
		"Stai giù. Il Flagello un tempo è salito sul monte Hyjal e ha trovato i kaldorei ad aspettarlo. Come te.",
		"Torna a riposare. Chi ti ha rialzato non troverà più niente di te da usare.",
	},
]==])

NS:RegisterContextTexts("race:nightelf", "itIT", "base_spells", [==[
	["race.nightelf.attack.001"] = {
		"Rapido come il gufo!",
		"Per la foresta!",
		"Che la luna guidi questo colpo!",
	},
	["race.nightelf.buff.001"] = {
		"La grazia di Elune su di te, {target}. Portala con leggerezza.",
		"Ecco. Va' con la pazienza della foresta e la rapidità del cervo.",
	},
	["race.nightelf.heal.001"] = {
		"Calma, {target}. La carne si risana come la corteccia, con un piccolo aiuto.",
		"Ecco. Guarisce come guarisce la foresta: lentamente, dall'interno, e più forte dove resta la cicatrice.",
	},
	["race.nightelf.heal.w06.001"] = {
		"Le Sentinelle hanno un detto: nessuna ferita è più vecchia della foresta, e la foresta è ancora in piedi.",
		"Il mio popolo è sopravvissuto a imperi e a un mare spaccato in due. Non sarà una ferita in più a finirci.",
	},
	["race.nightelf.heal.w06.002"] = {
		"Lino, stretto, poi un nodo. Le Sentinelle si fasciano le ferite in silenzio; io almeno posso provarci.",
		"Fasciatura fatta, nodo stretto. Non è la benedizione delle sacerdotesse, ma terrà.",
	},
	["race.nightelf.buff.w07.001"] = {
		"Le Sentinelle insegnano che la prontezza è un'immobilità in attesa di muoversi. Stare immobile, questo lo so fare.",
		"La pazienza della civetta sul ramo, e la sua rapidità quando serve. Così lo insegnano le Sentinelle.",
	},
	["race.nightelf.heal.w07.001"] = {
		"Elune veglia sui feriti, dicono le sacerdotesse. Preferirei non aver bisogno troppo spesso del suo sguardo.",
		"Le sacerdotesse di Darnassus dicono che Elune tiene il conto di ogni ferita. Mi piacerebbe che il mio restasse breve.",
	},
	["race.nightelf.attack.w08.001"] = {
		"La collera di Ashenvale, in un colpo solo!",
		"Dal buio fra gli alberi!",
		"Dalle ombre di Teldrassil!",
	},
	["race.nightelf.attack.w08.002"] = {
		"In fretta, in silenzio, a colpo sicuro.",
		"Adesso, mentre sbatti le palpebre.",
	},
	["race.nightelf.attack.w08.003"] = {
		"Elune, reggimi la mano!",
		"Per la grazia della luna!",
	},
	["race.nightelf.attack.w08.004"] = {
		"Diecimila anni di pratica. Eccone un assaggio.",
		"Basta pazienza. Ecco l'altra faccia dei kaldorei.",
	},
	["race.nightelf.attack.w08.005"] = {
		"si muove in un lampo, con la rapidità silenziosa dell'ala di un gufo.",
		"colpisce dall'immobilità, come un nightsaber: niente, e poi tutto.",
	},
	["race.nightelf.buff.w08.001"] = {
		"Fatto. Come il manto di un nightsaber prima del freddo: non lo vedi, ma c'è.",
		"Qualcosa si posa addosso, quieto e vicino, come il silenzio di Ashenvale prima che arrivi il vento.",
		"Ecco. Preparativi fatti, senza fretta. Un kaldorei si prepara come la foresta per l'inverno: presto e senza storie.",
	},
	["race.nightelf.buff.w08.002"] = {
		"Così va bene. I kaldorei non partono mai impreparati, e io nemmeno.",
		"Tutto pronto. Teldrassil non è diventato così alto aspettando di sentirsi pronto.",
		"Ci siamo. Anche un gufo arruffa le piume prima di volare.",
	},
	["race.nightelf.buff.w08.003"] = {
		"fa ruotare le spalle e resta immobile un istante, come una Sentinella che controlla il limite degli alberi prima di una ronda.",
		"prende un respiro lento, gli occhi socchiusi, e lascia che qualcosa {g:gli|le} si posi addosso, leggero come una foglia sull'acqua ferma.",
	},
	["race.nightelf.buff.w08.004"] = {
		"Porta questo con te, {target}. I figli di Elune si prendono cura gli uni degli altri.",
		"Ecco, {target}. Un po' della pazienza della foresta viene con te.",
	},
	["race.nightelf.buff.w08.005"] = {
		"Questo dovrebbe reggere, {target}. Portalo come una Sentinella porta il mantello: senza pensarci.",
		"Fatto. Ora sei più difficile da ferire, {target}, e questo mi semplifica il lavoro.",
	},
	["race.nightelf.heal.w08.001"] = {
		"Ricorderò questa ferita molto dopo che sarà sparita. Un kaldorei non dimentica nulla, nemmeno i piccoli dolori.",
		"La cicatrice sbiadirà; il ricordo no. È così che il mio popolo porta le sue ferite.",
	},
	["race.nightelf.heal.w08.002"] = {
		"Meglio. Il dolore scivola via come la rugiada alle prime luci.",
		"Ecco, il dolore molla la presa, piano, come una radice che lascia andare una pietra.",
	},
	["race.nightelf.heal.w08.003"] = {
		"Meglio. Detesterei dover spiegare un buco in più alle sacerdotesse.",
		"Ecco. Non serve disturbare il Tempio della Luna per così poco.",
	},
	["race.nightelf.heal.w08.004"] = {
		"Prima di Hyjal, dicono, una ferita così per noi era niente. Ora la guardo chiudersi e provo gratitudine.",
		"Le sacerdotesse dicono che gli immortali non hanno mai imparato a curarsi le ferite. Ora stiamo imparando.",
	},
	["race.nightelf.heal.w08.005"] = {
		"Basta così. Una Sentinella sarebbe già in movimento; lo sarò anch'io.",
		"Abbastanza per andare avanti. Il mio popolo ha imparato la pazienza, ma non quella di starsene distesi.",
	},
	["race.nightelf.heal.w08.006"] = {
		"preme una mano sulla ferita e chiude gli occhi, immobile come un airone sulla riva, finché il peggio non è passato.",
		"respira piano mentre il dolore si allenta, le orecchie abbassate, il bagliore degli occhi che si affievolisce un attimo e poi ritorna.",
	},
	["race.nightelf.heal.w08.007"] = {
		"Lino e pazienza. Il Tempio della Luna farebbe di meglio, ma ho solo il lino.",
		"Annodato per bene. Le mani di un kaldorei sono svelte con i nodi, anche quando tremano.",
	},
	["race.nightelf.heal.w08.008"] = {
		"Amara come le alghe di Darkshore. Però funziona.",
		"Ha il sapore di qualcosa preparato da un goblin che non ha mai visto un pozzo lunare. Però fa effetto.",
	},
	["race.nightelf.heal.w08.009"] = {
		"Il dolore si ritira come la marea richiamata dalla luna. Elune, sospetto, ha una mano in entrambe le cose.",
		"Si allevia, piano, come la luce della luna riempie una radura: non te ne accorgi finché non c'è.",
	},
	["race.nightelf.heal.w08.010"] = {
		"Distrazione. Un kaldorei dovrebbe sentir arrivare un colpo. Lezione annotata, ferita chiusa.",
		"Quella avrei dovuto accorgermene. Orecchie lunghe, e non l'ho sentita lo stesso. Mai più.",
	},
	["race.nightelf.heal.w08.011"] = {
		"Una pietra da stregone. Il mio popolo ha opinioni molto antiche su quel genere di magia, ma le avrò più tardi.",
		"Fatta da uno stregone o no, ripara. Le sacerdotesse aggrotterebbero la fronte; ma non sono loro a sanguinare.",
	},
	["race.nightelf.heal.w08.012"] = {
		"Tieni duro. Teldrassil non è cresciuto in un giorno, e io non crollerò in uno.",
		"Si chiude. Bene. Ho una lunga strada davanti, e meno anni dei miei antenati per percorrerla.",
	},
	["race.nightelf.heal.w08.013"] = {
		"Piano, {target}. Elune ha rimesso in sesto di peggio, e anch'io.",
		"Non muoverti. La misericordia della luna funziona meglio quando la smetti di agitarti.",
	},
	["race.nightelf.heal.w08.014"] = {
		"Ecco fatto, {target}. Nemmeno il Tempio della Luna avrebbe fatto più in fretta.",
		"Meglio? Bene. Persino i fuochi fatui ne sarebbero colpiti, e ne hanno viste tante.",
	},
	["race.nightelf.heal.w08.015"] = {
		"Ogni vita che curo è un piccolo debito saldato alla foresta che ha protetto il mio popolo.",
		"I guaritori kaldorei hanno imparato la loro arte in diecimila anni. Mi fa piacere spenderne un momento per chi ne ha bisogno.",
	},
	["race.nightelf.heal.w08.016"] = {
		"posa una mano leggera su chi è ferito, e per un respiro gli occhi {g:gli|le} brillano di più, d'argento come la luna sull'acqua ferma.",
		"si china sulla ferita con la cura quieta di una sacerdotessa al pozzo lunare, e non ha fretta.",
	},
	["race.nightelf.heal.w08.017"] = {
		"La luce di Elune su di te, {target}. Lascia che faccia il suo lavoro.",
		"Riposa un momento sotto lo sguardo di Elune. Il peggio è passato.",
		"Che la luna vegli sulla tua guarigione, {target}.",
	},
	["race.nightelf.heal.w08.018"] = {
		"Meno storie. Il mio popolo è sopravvissuto alla fine di un mondo; tu sopravvivrai a questo.",
		"Smettila di fare smorfie. Le Sentinelle di Ashenvale ricuciono di peggio ogni settimana.",
	},
	["race.nightelf.heal.w08.019"] = {
		"Dopo Hyjal sappiamo tutti quanto è sottile il filo. Terrò stretto questo ancora un po'.",
		"La mortalità è nuova per il mio popolo; prendersi cura dei mortali no. Le sacerdotesse l'hanno sempre fatto.",
	},
	["race.nightelf.heal.w08.020"] = {
		"Respira piano, {target}. Più piano. Come fa la foresta.",
		"Lascia uscire il dolore con il fiato. Dentro, e fuori. Ecco.",
	},
	["race.nightelf.heal.w08.021"] = {
		"mormora qualche parola sommessa in darnassiano sulla ferita, più simile a una ninnananna che a qualcosa di solenne.",
		"si inginocchia accanto a chi è ferito, le lunghe dita ferme, e parla piano, come si parla a un cerbiatto spaventato.",
	},
	["race.nightelf.heal.w08.022"] = {
		"{target}, ti va bene che i guaritori kaldorei siano pazienti. Altrimenti a quest'ora mi sarei {g:arrabbiato|arrabbiata}.",
		"Ancora tu, {target}? Ho secoli di pazienza. Cerca di non consumarli tutti.",
	},
	["race.nightelf.heal.w08.023"] = {
		"Che possa ripartire. Il mondo è migliore con una persona in più che non sanguina.",
		"Un'altra persona rimessa in piedi. La foresta approverebbe: favorisce sempre ciò che cresce.",
	},
	["race.nightelf.heal.w08.024"] = {
		"Ecco, {target}. Vai, e che Elune ti tenga alla larga dai guai. Con me ci riesce di rado.",
		"Meglio. Vai pure, {target}, e cerca di tornare senza buchi nuovi.",
	},
	["race.nightelf.rezother.w08.001"] = {
		"Torna. Elune non ha ancora finito con te.",
		"Svegliati. La luna ha ancora una strada per te.",
		"Torna. Anche dopo Hyjal, non tutte le fini devono essere per sempre.",
	},
	["race.nightelf.rezother.w08.002"] = {
		"si inginocchia e mormora una lunga frase in darnassiano su chi è caduto, paziente come la luna che aspetta la marea.",
		"si china sul corpo, una luce d'argento che si raccoglie negli occhi, e richiama indietro chi è caduto nella lingua antica dei kaldorei.",
		"si siede sui talloni accanto al corpo e parla piano a chi giace lì, come le sacerdotesse parlano ai molto vecchi e ai molto piccoli.",
	},
	["race.nightelf.travel.w08.001"] = {
		"La pietra del ritorno si scalda. La mia gente diffida di quasi ogni magia, ma è difficile non voler bene a una pietra che vuole solo tornare a casa.",
		"Un sassolino che ricorda un solo posto e ci tira verso. La mia gente, più di chiunque, questo lo capisce.",
		"A casa per mezzo di una pietra. I nostri anziani storcerebbero il naso davanti alla scorciatoia; i miei piedi la ringraziano.",
	},
]==])

NS:RegisterContextTexts("race:nightelf", "itIT", "base_life", [==[
	["death.nelf.01"] = {
		"Elune... ora vedo la tua luce...",
		"La luna è vicina, stanotte. Più vicina di quanto sia mai stata.",
	},
	["rez.nelf.01"] = {
		"Ho camminato nel Sogno, e il Sogno mi ha lasciato andare.",
		"Le radici mi hanno {g:trattenuto|trattenuta} per un po', poi hanno allentato la presa.",
	},
	["race.nightelf.levelup.w08.001"] = {
		"Più forte. Un tempo il mio popolo aveva l'eternità per crescere; ora ogni passo avanti conta.",
		"Un po' più di quel che ero. Dopo Hyjal, il mio popolo non può più dare per scontato di crescere.",
	},
	["race.nightelf.levelup.w08.002"] = {
		"resta immobile mentre qualcosa di nuovo mette radici dentro di {g:lui|lei}, lento e sicuro come un germoglio di Teldrassil.",
		"solleva il mento, e per un istante il bagliore negli occhi si fa un poco più intenso.",
	},
]==])

NS:RegisterContextTexts("race:nightelf", "itIT", "base_exploration", [==[
	["muse.nelf.01"] = {
		"Ricordo quando questa terra era giovane. Era più bella, ed era più crudele.",
		"I secoli passano come stagioni, e a volte mi sorprendo a salutare alberi che non ci sono più.",
	},
	["race.nightelf.muse.001"] = {
		"Da quando Nordrassil ha dato la sua forza sull'Hyjal, anche per noi gli anni contano. Mi sorprendo ancora a fare piani per i secoli a venire.",
		"Abbiamo ceduto i nostri anni senza fine per fermare la Legione presso l'Albero del Mondo. Un prezzo giusto, credo. Sto ancora imparando a pagarlo.",
		"Mortale. La parola mi suona strana in bocca, come una lingua che non avevo mai pensato di imparare.",
	},
	["race.nightelf.muse.002"] = {
		"Teldrassil è bello, e giovane, e cresciuto senza la benedizione che ebbe il primo albero. Certi druidi non ti guardano negli occhi, se lo chiedi.",
		"Un albero piantato con speranza e con fretta. Amo Teldrassil, ma lo ascolto come si ascolta una tosse.",
		"La nostra nuova casa poggia sui rami di un albero che non ha mai conosciuto la benedizione degli Aspetti. A tavola non se ne parla.",
	},
	["race.nightelf.muse.003"] = {
		"Elune non alza la voce. La sento come si sente un'amica che legge in silenzio da sopra la spalla.",
		"Per me Elune vive in ogni cosa d'argento: un fiume, una vecchia moneta, l'occhio di un gufo.",
		"Quando sono {g:stanco|stanca} penso ai pozzi lunari di casa, immobili e argentei, e qualcosa in me si fa immobile a sua volta.",
	},
	["race.nightelf.muse.004"] = {
		"Voi razze giovani avete sempre fretta. Sedetevi un momento: il mondo sarà ancora qui.",
		"Tutto è urgente per chi conta la propria vita in decenni. Perdonatemi se cammino piano.",
		"La pazienza non è pigrizia. È aver visto come di solito vanno a finire le cose.",
	},
	["race.nightelf.muse.005"] = {
		"I nostri stessi antenati hanno attirato la Legione in questo mondo attraverso il Pozzo dell'Eternità. La memoria dei kaldorei è lunga, e non dimentica nemmeno quando vorrebbe.",
		"Gli Highborne erano i più splendenti di noi, e per poco non misero fine a tutto. Da allora diffido delle cose troppo splendenti.",
		"Quando gli anziani parlano del giorno in cui il mondo si spezzò, non alzano la voce. Certi ricordi sono troppo pesanti per sollevarli così in alto.",
	},
	["race.nightelf.muse.006"] = {
		"resta così immobile, per un istante, che un uccello di passaggio potrebbe {g:scambiarlo|scambiarla} per un alberello.",
		"ascolta con la pazienza delle foreste secolari, il capo inclinato verso un suono che solo {g:lui|lei} sembra cogliere.",
		"si muove senza far rumore, per un'abitudine più vecchia della maggior parte dei regni di questo mondo.",
	},
	["race.nightelf.muse.007"] = {
		"Darnassus: pietra bianca tra i rami, il Tempio della Luna, il lento discorrere dei gufi. Me la porto dietro come un seme in tasca.",
		"A Darnassus nessuno ha fretta, e perfino le fontane sembrano pensarci prima di parlare.",
		"Mi manca la quiete di Darnassus, dove persino una lite si fa a voce bassa.",
	},
	["race.nightelf.muse.008"] = {
		"Malfurion cammina nel Sogno di Smeraldo, mentre noi custodiamo il mondo desto. Chissà cosa ne penserebbe, se aprisse gli occhi.",
		"Il grande arcidruido dorme, e l'Alta Sacerdotessa veglia senza di lui. Certi pesi si dividono anche attraverso un sogno.",
		"I nostri druidi rispondono al Sogno, le nostre Sentinelle alla luna. Tra loro, la foresta ha due custodi e un cuore solo.",
	},
	["race.nightelf.muse.009"] = {
		"Secoli di pratica del mio popolo, e ancora nessuno è riuscito a insegnare a un umano a camminare in silenzio.",
		"I nani scavano, gli gnomi armeggiano, gli umani costruiscono mura. Noi piantiamo qualcosa e aspettiamo. Funziona meglio di quanto sembri.",
		"C'è chi ci trova distaccati. Aspettiamo solo di vedere se fra un secolo sarete ancora qui.",
	},
	["race.nightelf.muse.010"] = {
		"Gli orchi tagliano Ashenvale per i loro fuochi. Un albero che ha impiegato tre secoli a crescere cade in un pomeriggio, e la scure non saprà mai che cosa ha concluso.",
		"Ogni albero abbattuto ad Ashenvale è una pagina strappata da un libro che il mio popolo stava ancora leggendo.",
		"Alcuni dei miei contano gli accampamenti degli orchi ad Ashenvale come altri contano i debiti. Li capisco, anche quando vorrei non capirli.",
	},
	["race.nightelf.subzone_enter.001"] = {
		"{subzone}. Questa terra ricorda nomi più vecchi di questo. Mi chiedo quale preferisca.",
		"{subzone}. Prima ascolto, poi guardo: un luogo dice di più nel suo primo silenzio.",
		"{subzone}. Ogni nome è un mantello nuovo su un corpo vecchio. Cerco di vedere il corpo.",
	},
	["race.nightelf.landmark.w02.01"] = {
		"{landmark}. Cerco con l'orecchio la cosa più antica di questo posto; di rado sono i muri.",
		"{landmark}. I nomi cambiano più in fretta della terra che li porta. Saluto prima la terra, poi il nome.",
	},
	["race.nightelf.subzone_enter.w02.01"] = {
		"{subzone}. Piano, ora. Che mi veda prima di sentirmi.",
		"{subzone}. Ishnu-alah, a chiunque custodisca questo posto.",
	},
	["race.nightelf.landmark.w08.001"] = {
		"{landmark}. Chiunque l'abbia costruito, conto quanti alberi è costato, e se qualcuno ne ha ripiantati.",
		"{landmark}. Un posto con un nome e uno scopo. La mia gente gli chiederebbe una cosa in più: cosa cresceva qui prima.",
		"{landmark}. Muri giovani, con ogni probabilità. Eppure qualcuno ha scelto questo punto e ci è rimasto. I kaldorei rispettano chi resta.",
	},
	["race.nightelf.landmark.w08.002"] = {
		"osserva {landmark} con l'attenzione senza fretta della sua gente, come per indovinare quanti secoli potrebbe durare.",
		"abbraccia {landmark} con uno sguardo silenzioso, che indugia su ciò che vi è di antico e scivola leggero su ciò che è nuovo.",
	},
	["race.nightelf.landmark.w08.003"] = {
		"{landmark}. Solido. Per ora.",
		"{landmark}. Costruito per durare, ti diranno. La mia gente l'ha già sentito dire.",
	},
	["race.nightelf.muse.w08.001"] = {
		"Gli umani chiamano antica una foresta che sta in piedi da duecento anni. Non ho il cuore di correggerli.",
		"Una quercia di cent'anni, mi hanno detto con orgoglio. Ho annuito. Dalle mie parti è un alberello con delle ambizioni.",
		"Per le razze giovani, vecchio vuol dire la vita di una nonna. Per la mia gente voleva dire qualcosa di molto vicino a sempre.",
	},
	["race.nightelf.muse.w08.002"] = {
		"Da Hyjal, alcuni dei nostri anziani hanno trovato i primi capelli grigi. Li sfiorano come si sfiora una cicatrice fresca.",
		"Le tempie grigie: roba da umani, pensavamo. Adesso anche i più vecchi di noi le stanno imparando, filo dopo filo.",
		"I nostri anziani non hanno mai dovuto contare gli anni. Ora qualcuno conta i capelli bianchi, e fa finta di non contarli.",
	},
	["race.nightelf.muse.w08.003"] = {
		"I nani dimostrano amicizia con un arrosto grosso come un lupacchiotto. Io prendo il pane e li ringrazio di cuore per il resto.",
		"La foresta sfama la mia gente senza tante storie: frutta, noci, un pesce quando il fiume lo concede. La cucina dei nani è tutta un'altra discussione.",
		"Pane, frutta, acqua fresca di sorgente. La mia gente banchetta in silenzio, e nessuno deve essere riportato a casa a braccia.",
	},
	["race.nightelf.muse.w08.004"] = {
		"Gli orchi hanno ucciso Cenarius ad Ashenvale. Un semidio della foresta, abbattuto da mani che non avevano mai piantato niente. Mi ripeto che quest'Orda non è quella di allora. Ci credo di rado.",
		"Cenarius percorreva le foreste di Kalimdor prima che nascesse chiunque di noi, e la scure di un orco l'ha finito. Certi debiti sono troppo grandi perché qualcuno li riscuota.",
		"Adesso l'Orda parla di onore. Cenarius resta morto.",
	},
	["race.nightelf.muse.w08.005"] = {
		"si fa immobile contro la prima chiazza d'ombra e, per un respiro, semplicemente non c'è più.",
		"lascia che il proprio contorno si sciolga nella penombra, un vecchio trucco della sua gente, e aspetta.",
		"smette del tutto di muoversi e diventa, per un battito di cuore, un'ombra fra le altre.",
	},
	["race.nightelf.muse.w08.006"] = {
		"Quando uno di noi cade, lo spirito si leva come un fuoco fatuo e torna verso i vivi. Lo trovo più consolante di qualunque tomba.",
		"Noi non ci attardiamo in forma di spettri grigi. Ce ne andiamo come piccole luci, svelte e silenziose, in cerca della strada del ritorno.",
		"Perfino i nostri spiriti conservano le buone maniere di un tempo: un po' di luce, nessun rumore, e una lunga pazienza.",
	},
	["race.nightelf.muse.w08.007"] = {
		"Per secoli i nostri druidi hanno dormito nel Sogno mentre le Sentinelle tenevano sveglia la foresta. Quando mi chiedono perché le Sentinelle siano così difficili da impressionare, rispondo con questo.",
		"I druidi dormivano e sognavano; le Sentinelle vegliavano per loro, un anno dopo l'altro. Ogni turno di guardia di oggi ha un debito con loro.",
	},
	["race.nightelf.muse.w08.008"] = {
		"L'Arcidruido Staghelm è molto sicuro di sé. La sicurezza si addice a chi guida. Vorrei solo sapere dove ne trova così tanta.",
		"Fandral Staghelm guida i druidi mentre Malfurion dorme, e lo fa con mano ferma. A qualcuno dei nostri questo rassicura; altri restano molto zitti.",
		"L'arcidruido parla a nome della foresta con grande sicurezza. La foresta, per quanto ne so, nessuno l'ha interpellata.",
	},
	["race.nightelf.muse.w08.009"] = {
		"Tyrande Whisperwind guida le Sorelle di Elune da prima che il mondo si spezzasse. Nel suo silenzio, diecimila anni stanno tutti in una persona sola.",
		"L'Alta Sacerdotessa non sembra mai stanca. Più di qualunque miracolo, è questo che chiederei a Elune.",
		"Diecimila anni alla guida del suo popolo, e Tyrande attraversa ancora il tempio come se ogni passo le fosse nuovo.",
	},
	["race.nightelf.muse.w08.010"] = {
		"Gli alti elfi sono i nipoti degli Highborne che la mia gente mandò al di là del mare. Ora Quel'Thalas è caduta. Non so cosa dobbiamo loro, ammesso che dobbiamo qualcosa. Ci penso più di quanto ammetterei.",
		"Cugini, in un certo senso: gli alti elfi si sono tenuti la magia a cui noi abbiamo rinunciato e l'hanno portata a oriente, oltre il mare. Adesso il loro regno brucia, e noi ne sentiamo parlare come della malattia di un parente lontano.",
	},
	["race.nightelf.muse.w08.011"] = {
		"I maghi umani fanno giocoleria col fuoco per strada e lo chiamano studio. La mia gente, un tempo, lo chiamava l'inizio della fine.",
		"Gli gnomi mostrano i loro incantesimi come i bambini mostrano una rana. Io sorrido con garbo e faccio due passi indietro.",
		"La mia gente ha bandito la magia arcana e ha perso comunque mezzo mondo per colpa sua. Perdonatemi se trasalisco vicino al libro di un incantatore umano.",
	},
	["race.nightelf.muse.w08.012"] = {
		"I nani ridono con tutto il corpo, come se la battuta potesse scappare altrimenti. Mi sono {g:affezionato|affezionata} a quel baccano, contro ogni istinto della mia gente.",
		"Un nano ti dice esattamente cosa pensa di te, e poi ti offre da bere. Alla mia gente serve un secolo per riuscire nell'una o nell'altra cosa.",
		"L'amicizia dei nani arriva come una frana: tutta in una volta, rumorosissima, impossibile da rifiutare. Quella dei kaldorei cresce come il muschio. Tengono entrambe.",
	},
	["race.nightelf.muse.w08.013"] = {
		"Gli gnomi hanno perso la loro città e si sono tenuti l'allegria. La mia gente ha perso le sue foreste e si è tenuta il silenzio. Non so chi abbia scelto meglio.",
		"Chiedi a uno gnomo quando riprenderanno Gnomeregan e ti risponde con una stagione. Chiedi qualunque cosa alla mia gente e ti senti dire «col tempo». La stessa speranza, misurata in un altro modo.",
		"Gli gnomi parlano più in fretta di quanto pensi la mia gente. Ho imparato ad annuire e a recuperare dopo.",
	},
	["race.nightelf.muse.w08.014"] = {
		"Fare amicizia con un umano vuol dire accettare, prima o poi, un lutto. La mia gente un tempo lo evitava. Ultimamente scopro di non volerlo evitare.",
		"Gli umani ardono vivi e brevi, come rametti secchi. Si impara comunque a sedersi vicino al fuoco.",
		"Gli amici umani invecchiano mentre stai ancora imparando a pronunciare bene il loro nome. È una lezione: fare attenzione prima.",
	},
	["race.nightelf.muse.w08.015"] = {
		"I gufi tengono gli stessi orari della mia gente e fanno le stesse poche domande. Mi sono sempre piaciuti.",
		"Un gufo gira la testa e ti guarda come se gli dovessi una risposta. Per la mia gente sono buone maniere.",
		"I gufi cacciano senza un rumore e osservano senza battere ciglio. La mia gente è stata accusata delle stesse cose, e l'ha preso per un complimento.",
	},
	["race.nightelf.muse.w08.016"] = {
		"Le fusa dei grandi felini delle Sentinelle le senti nelle costole prima ancora che nelle orecchie. Non c'è niente al mondo di più rassicurante.",
		"I cavalli sono bestie a posto. Manca loro soltanto la dignità di un grande felino che ha deciso che puoi restare.",
		"Meglio un grande felino di qualunque cavallo. Il cavallo ti porta; il felino decide di farlo.",
	},
	["race.nightelf.muse.w08.017"] = {
		"Chiedi a una vecchia sentinella della Guerra degli Antichi e ti parlerà dell'odore degli accampamenti, del colore del cielo in quell'anno, di tutto tranne che delle battaglie.",
		"Diecimila anni dalla Guerra degli Antichi, e i veterani tra noi ancora non la raccontano in ordine. Il dolore tiene un calendario tutto suo.",
		"Per le razze giovani la Guerra degli Antichi è storia; per la mia gente è una faccenda di famiglia. Alcuni dei nostri anziani c'erano, e quando se ne parla abbassano gli occhi.",
	},
	["race.nightelf.muse.w08.018"] = {
		"Darkshore non è sempre stata una costa. La mia gente ricorda quando il mare stava tutt'altrove, e ne percorre le spiagge con garbo, da ospite.",
		"Auberdine sa esattamente cosa è: un molo, qualche lanterna, e il mare che ha inghiottito la riva di un tempo. Mi piace un paese che non finge.",
		"Darkshore è grigia, umida e bellissima, come diventa bello un vecchio dolore se ci vivi accanto abbastanza a lungo.",
	},
	["race.nightelf.muse.w08.019"] = {
		"Per la mia gente l'arco è meno un'arma che un modo di stare attenti. Non colpisci ciò che non hai osservato a lungo.",
		"Un buon tiro, si dice dalle mie parti, è fatto soprattutto di attesa. La freccia è solo la parte breve, alla fine.",
		"Guarda la foglia prima del bersaglio, dice la mia gente: il vento ti dice più dell'occhio.",
	},
	["race.nightelf.muse.w08.020"] = {
		"Quando la mia gente tace per un'ora, gli umani chiedono se siamo arrabbiati. Stiamo ascoltando. È diverso.",
		"Il silenzio non è un broncio. Tra i kaldorei è metà di ogni conversazione.",
		"Non ti sto ignorando. Sto dando alle tue parole il tempo di posarsi.",
	},
	["race.nightelf.muse.w08.021"] = {
		"Nordrassil è ancora in piedi sull'Hyjal, mi dicono, segnato ma in piedi. Vorrei vederlo una volta, e ho paura di farlo.",
		"Il nostro primo Albero del Mondo è ancora sulla sua montagna, dicono, con le bruciature della battaglia nella corteccia. Certi pellegrinaggi è meglio tenerli come intenzioni.",
	},
	["race.nightelf.muse.w08.022"] = {
		"Felwood un tempo era parte dello stesso verde di Ashenvale. Ora le foglie marciscono sul ramo e i furbolg impazziscono. Una foresta si può avvelenare come un pozzo.",
		"Ho sentito cosa è diventato Felwood. La corruzione non abbatte un albero: gli insegna a crescere storto. È peggio.",
		"Alcuni dei nostri vanno a Felwood per curarla, un boschetto malato dopo l'altro. Li ammiro. Non so se riuscirei a sopportare di guardare.",
	},
	["race.nightelf.muse.w08.023"] = {
		"I satiri erano Highborne, un tempo. Qualunque patto li abbia coperti di corna e zoccoli, spero almeno che ne abbiano letto le clausole.",
		"Ogni satiro è un Highborne che ha detto sì alla voce sbagliata. Quando uno sconosciuto mi offre potere, rispondo in poche parole.",
		"Corna, zoccoli e le maniere di un Highborne andate a male. Ogni satiro è un avvertimento travestito da scherzo.",
	},
	["race.nightelf.muse.w08.024"] = {
		"Certi mesi sento Elune vicina, certi lontana. La luna fa lo stesso, e nessuno la chiama infedele.",
		"Le sacerdotesse insegnano che anche la luna nuova è lì, solo voltata dall'altra parte. Nei giorni brutti mi ci aggrappo.",
		"La luna si assottiglia fino a un filo e ogni volta torna intera. Cerco di ricordarmelo quando a sentirmi sottile sono io.",
	},
	["race.nightelf.muse.w08.025"] = {
		"Elune-adore. Che ti trovi sulle strade buie, chiunque tu sia.",
		"Elune-adore. Augurare a qualcuno la sua luce non costa nulla.",
		"Elune-adore. Cammina piano, e che lei cammini con te.",
	},
	["race.nightelf.muse.w08.026"] = {
		"Prima o poi, la mia gente perdona. Il nostro «prima o poi» ha visto finire più di una dinastia umana.",
		"Mai insultare la nonna di un elfo della notte. Può darsi che sia ancora viva, e i volti se li ricorda.",
		"Il rancore di un kaldorei non è arrabbiato. È soltanto molto, molto paziente.",
	},
	["race.nightelf.muse.w08.027"] = {
		"Ogni stagione gli accampamenti di taglialegna dei Warsong si spingono un po' più dentro Ashenvale. Le Sentinelle rispondono con le frecce; la foresta risponde più piano, ma risponde.",
		"Ashenvale adesso è un confine. La mia gente non ha mai voluto confini in una foresta, eppure eccoci qui, a difenderla tronco per tronco.",
		"I Warsong tagliano per i loro fuochi e per le loro macchine da guerra. Ogni ceppo di Ashenvale è una piccola tomba, e la mia gente lo cura come tale.",
	},
	["race.nightelf.muse.w08.028"] = {
		"Sotto il Grande Mare giace la terra che la mia gente percorreva prima che il Pozzo si squarciasse. Non guardo mai l'acqua profonda senza pensare alle strade là sotto.",
		"Il Maelstrom gira ancora dove c'era il Pozzo dell'Eternità. Diecimila anni, e la ferita non ha smesso di vorticare.",
		"I marinai temono il Maelstrom come un pericolo del mare. La mia gente lo conosce come il posto dove un tempo sorgeva la nostra capitale.",
	},
	["race.nightelf.muse.w08.029"] = {
		"Dai moli di Rut'theran l'albero riempie mezzo cielo. Da Auberdine è una sagoma sull'acqua. Più lontano di così, te lo porti dentro.",
		"Da Teldrassil ad Auberdine, da Auberdine a Menethil. Tanti viaggi della mia gente cominciano con una barca e un lungo sguardo all'albero alle spalle.",
		"Ogni volta che la barca si stacca da Rut'theran, qualcuno sul ponte si fa silenzioso e guarda l'albero finché non scompare.",
	},
	["race.nightelf.muse.w08.030"] = {
		"Stormwind è una meraviglia di pietra, e tutta la città sembra stare in guardia contro l'erba.",
		"Gli umani lastricano tutto. Poi arriva il muschio, lento ed educato, a correggerli.",
		"Le città umane sono costruite per sopravvivere a chi le costruisce. Per la mia gente è la cosa più triste che abbiano.",
	},
	["race.nightelf.muse.w08.031"] = {
		"Ironforge è calda, rumorosa e gentile, e non ha cielo. Dopo un giorno o due la mia gente si sorprende ad alzare gli occhi in cerca di qualcosa che non c'è.",
		"Pietra sopra la testa, pietra sotto i piedi. I nani lo chiamano riparo. A un elfo della notte sembra di trattenere il fiato.",
		"A Ironforge la forgia non dorme mai e nessuno sa dirti che ora sia. Per la mia gente è più dura di qualunque battaglia.",
	},
	["race.nightelf.muse.w08.032"] = {
		"canticchia sottovoce qualche nota di qualcosa di molto antico, poi lascia che il motivo si spenga a metà.",
		"mormora un frammento di una melodia antica, così piano che è quasi un respiro, e si interrompe molto prima della fine.",
	},
	["race.nightelf.muse.w08.033"] = {
		"alza gli occhi per un istante, come fa la sua gente, quasi a controllare che il cielo non si sia allontanato.",
		"piega un attimo il capo all'indietro e guarda in alto, una vecchia abitudine dei kaldorei, come per sincerarsi di qualcosa che solo {g:lui|lei} saprebbe nominare.",
	},
	["race.nightelf.muse.w08.034"] = {
		"Kaldorei: figli delle stelle. Un nome solenne per un popolo che per lo più vuole solo starsene in pace sotto un buon albero.",
		"Ci siamo dati il nome delle stelle, e poi abbiamo passato diecimila anni tra le foglie. Forse in questa frase c'è tutta la mia gente.",
		"Figli delle stelle, ci chiamiamo. Alle stelle, sospetto, nessuno l'ha mai chiesto.",
	},
	["race.nightelf.muse.w08.035"] = {
		"La pazienza della mia gente era fatta per i secoli. Questa guerra chiede giorni. Sto imparando ad avere fretta senza diventare {g:sbadato|sbadata}.",
		"La pazienza ci ha servito per millenni. Ora il mondo va al passo degli umani, e un elfo della notte che aspetta troppo trova la porta già chiusa.",
		"Mille anni per decidere, una volta, erano prudenza. Adesso sono solo troppo tardi.",
	},
	["race.nightelf.muse.w08.036"] = {
		"La gente si lamenta che gli elfi della notte siano difficili da colpire. Siamo cresciuti in foreste piene di cose con gli artigli.",
		"Schivare non è un trucco. Sono diecimila anni passati a dividere i boschi con cose che mordono.",
		"Se vuoi colpire un elfo della notte, mira a dove saremo fra un istante. Quasi tutti mirano a dove eravamo.",
	},
	["race.nightelf.muse.w08.037"] = {
		"Gli ippogrifi sono fieri, vanitosi e molto pignoli con le loro piume. Forse è per questo che vanno così d'accordo con la mia gente.",
		"Metà gufo, metà cervo, e del tutto convinto della propria bellezza. L'ippogrifo è una creatura molto kaldorei.",
		"Un ippogrifo ti porta ovunque, e dopo si assicura che tu sappia che ti ha fatto un favore.",
	},
	["race.nightelf.muse.w08.038"] = {
		"Un tempo noi kaldorei piantavamo un albero e aspettavamo di sederci alla sua ombra. Adesso piantiamo per chi verrà dopo. È il modo degli umani, ed è più difficile di quanto sembri.",
		"Un tempo un elfo della notte poteva interrare una ghianda e aspettarsi di riposare sotto la quercia. Da Hyjal piantiamo per gli altri. Mi sto ancora abituando a questa generosità.",
	},
	["race.nightelf.muse.w08.039"] = {
		"Le razze giovani dormono quando è buio e si svegliano quando c'è luce. La mia gente segue orari più interessanti, ed è molto stanca di doverli spiegare.",
		"In una locanda umana tutti cominciano a sbadigliare proprio quando un elfo della notte è sveglio davvero. Abbiamo imparato a leggere in silenzio accanto al focolare.",
	},
	["race.nightelf.muse.w08.040"] = {
		"Metà delle rovine di Kalimdor un tempo erano nostre. Le altre razze le esplorano con lanterne e picconi. Cerco di non leggere le incisioni da sopra le loro spalle.",
		"Gli esploratori chiamano rovine le nostre antiche città e ne vendono i pezzi a Ironforge. Immagino che rovine lo siano. Erano anche la cucina di qualcuno.",
		"Ogni colonna spezzata di Ashenvale l'ha scolpita qualcuno che si aspettava di vederla in piedi per sempre. Per molto tempo, aveva ragione.",
	},
	["race.nightelf.muse.w08.041"] = {
		"Elune è gentile, e le sue sacerdotesse vanno in guerra. La mia gente non ci ha mai visto una contraddizione. La misericordia ha bisogno di qualcuno che le stia davanti.",
		"Il mio popolo adora una dea della luna e della misericordia, e il suo tempio addestra arcieri. Tra i kaldorei un cuore tenero e una mano ferma non sono mai stati nemici.",
	},
	["race.nightelf.muse.w08.042"] = {
		"La Legione è entrata una volta dalla nostra stessa porta. Ogni stregone che vedo in una città dell'Alleanza lo noto, e me lo ricordo.",
		"Gli umani lasciano che gli stregoni girino per le strade con i demoni al guinzaglio. Anche la mia gente, un tempo, aveva una regina convinta di poter tenere i demoni al guinzaglio.",
		"Di un potere che arriva quando lo chiami e poi si ferma a cena, la mia gente non si fida.",
	},
	["race.nightelf.muse.w08.043"] = {
		"Eccola. Qualunque cosa sia costato il giorno, la luna gli sorge sopra lo stesso, e mi sento meno {g:solo|sola}.",
		"La lampada di Elune è accesa. Le alzo il viso come ci si volta verso un'amica che entra nella stanza.",
		"La luna è alta, e con lei si sveglia la parte più antica di me.",
	},
	["race.nightelf.muse.w08.044"] = {
		"Le stelle sono uscite. La mia gente porta il loro nome: sarebbe scortese non alzare gli occhi.",
		"Stelle sopra di noi. Tra la mia gente, guardare in alto è una specie di saluto.",
		"Guardate in alto finché potete. Le stelle non aspettano nessuno, nemmeno noi.",
	},
	["race.nightelf.muse.w08.045"] = {
		"L'alba. L'ora in cui la mia gente tirava le tende della foresta e andava a dormire. Io vado avanti, per un'abitudine presa in prestito dagli umani.",
		"Spunta il giorno, e la foresta della mia gente a quest'ora si starebbe mettendo a dormire. Il mondo in cui vivo la pensa diversamente.",
	},
	["race.nightelf.muse.w08.046"] = {
		"A Moonglade, dicono, un tauren e un elfo della notte possono dividere un sentiero e un silenzio. Lo trovo più promettente di qualunque trattato.",
		"Moonglade risponde al Cenarion Circle e a nessuna bandiera. Certi giorni penso che il resto del mondo dovrebbe governarlo una foresta.",
	},
	["race.nightelf.muse.w08.047"] = {
		"I tauren onorano la Madre Terra e camminano leggeri sul mondo. Se non stessero in compagnia degli orchi, forse la mia gente li avrebbe chiamati amici.",
		"I druidi tauren, mi dicono, hanno imparato ai piedi dello stesso semidio dei nostri. Strani cugini: un solo maestro, due lati di una guerra.",
		"Tauren e kaldorei ascoltano entrambi la terra. Non siamo d'accordo soltanto su chi debba ascoltarla accanto a noi.",
	},
	["race.nightelf.muse.w08.048"] = {
		"I Reietti camminano senza respiro e senza fine. La mia gente ha rinunciato all'eternità per salvare il mondo; a loro è stata imposta. Nessuno dei due ha avuto ciò che avrebbe scelto.",
		"Non morire non è la stessa cosa che essere immortali. Guardando i Reietti capisco un po' meglio ciò che la mia gente ha perso, e ciò che le è stato risparmiato.",
	},
	["race.nightelf.muse.w08.049"] = {
		"Noi e i troll eravamo nemici prima che gli uni o gli altri avessero scritto alcunché. Certe faide sono più vecchie degli alfabeti che le raccontano.",
		"I troll si ricordano di noi. È questo il guaio delle memorie lunghe: vanno in entrambe le direzioni.",
		"I troll avevano imperi quando la mia gente era giovane, e anche noi. Solo i rancori sono sopravvissuti a entrambi.",
	},
	["race.nightelf.muse.w08.050"] = {
		"Pioggia. La mia gente non è mai corsa al riparo. C'era prima di noi, e ha cose da dire.",
		"Un po' di pioggia non ha mai tenuto un kaldorei sotto un tetto. Tutto ciò che è verde sta bevendo: sarebbe scortese lamentarsi.",
		"Pioggia sulle spalle e sulla strada. La mia gente la chiamerebbe una conversazione, non brutto tempo.",
	},
	["race.nightelf.muse.w08.051"] = {
		"La neve è un lungo sonno per la terra. La mia gente rispetta il sonno: ne ha fatto parecchio.",
		"Neve, e tutto ciò che c'è sotto che riposa. I druidi del mio popolo lo chiamerebbero un sogno della terra.",
	},
	["race.nightelf.muse.w08.052"] = {
		"La vostra lingua è efficiente. Nella mia ci vuole un respiro intero per dire buongiorno, ed è proprio questo il punto.",
		"In darnassiano un saluto richiede un respiro intero. Nella lingua comune basta un cenno. Sto ancora decidendo quale sia più scortese.",
	},
	["race.nightelf.muse.w08.053"] = {
		"Ogni lupo, orso e cervo di Kalimdor era qui prima che la mia gente imparasse a camminare in silenzio. Noi eravamo gli allievi; loro i primi maestri della foresta.",
		"Dai cervi abbiamo imparato l'immobilità, dai gufi la vigilanza. Il resto abbiamo dovuto capirlo da soli, e si vede.",
	},
	["race.nightelf.muse.w08.054"] = {
		"Non tutti gli elfi della notte parlano con gli alberi. Alcuni di noi semplicemente li preferiscono alle persone, che è un'altra cosa.",
		"La gente crede che quelli come me siano tutti in comunione con la foresta. La maggior parte di noi sa solo dove c'è l'ombra buona.",
		"No, non posso chiedere alla quercia cosa ne pensa. Però posso indovinarlo: pensa che le stai pestando le radici.",
	},
	["race.nightelf.muse.w08.055"] = {
		"Shandris Feathermoon tiene una fortezza al largo di Feralas, lontano da qualunque nostro albero. La mia gente va dove serve, e si porta dietro il suo silenzio.",
		"Feathermoon Stronghold, sull'acqua al largo di Feralas: kaldorei su un'isola, a guardare le foreste antiche oltre le onde. Sembra proprio noi.",
	},
	["race.nightelf.muse.w08.056"] = {
		"Sì, ho sentito. Le orecchie lunghe non sono un ornamento.",
		"Sussurrate quanto volete. Le orecchie della mia gente sono fatte per foreste dove un sussurro è la cosa più rumorosa nel raggio di un miglio.",
		"Le mie orecchie sentono tutto. Le mie buone maniere fingono il contrario. Vi prego di non mettere alla prova né le une né le altre.",
	},
	["race.nightelf.muse.w08.057"] = {
		"A Darnassus le case sono costruite attorno agli alberi vivi, mai attraverso. Una piccola cortesia, ripetuta mille volte, diventa una città.",
		"La mia gente non taglia un ramo per far posto a una porta. Sposta la porta. Ci vuole più tempo, e la casa ne è più contenta.",
		"Le altre razze prima costruiscono e poi piantano un giardino. Noi troviamo un albero e gli chiediamo, più o meno, dove mettere le stanze.",
	},
	["race.nightelf.muse.w08.058"] = {
		"Le sacerdotesse dicono che Elune raccoglie i suoi figli quando cadono. Spero che sia paziente con i ritardatari. Siamo nuovi, noi, al morire.",
		"Un tempo la mia gente pensava alla morte come a qualcosa che capitava agli altri. Ora dobbiamo affidare a Elune anche questa, e la fiducia è un mestiere lento.",
		"Siamo un popolo che impara a piangere i morti come si deve, con diecimila anni di ritardo. Elune, spero, dà lezioni.",
	},
	["race.nightelf.muse.w08.059"] = {
		"si guarda intorno in cerca di qualcosa di verde, come fa la sua gente in ogni posto, e si accontenta di ciò che trova.",
		"cerca con lo sguardo qualcosa di vivo e radicato, e le spalle si sciolgono un poco se lo trova, o si irrigidiscono un poco se non lo trova.",
	},
	["race.nightelf.muse.w08.060"] = {
		"trae un lungo respiro lento, di quelli che la sua gente prende prima di dire qualcosa d'importante, e poi non dice niente.",
		"sembra sul punto di parlare, soppesa a lungo le parole alla maniera dei kaldorei, e le lascia andare senza dirle.",
		"apre la bocca per parlare, ci ripensa, e lascia che a rispondere sia un lungo silenzio kaldorei.",
	},
	["race.nightelf.muse.w08.061"] = {
		"La magia è una sete. La mia gente una volta ha bevuto a fondo dal Pozzo e per poco non ha affogato il mondo. Io tengo piccola la mia tazza.",
		"Gli Highborne non riuscivano a smettere di allungare la mano. Ogni volta che desidero troppo qualcosa, sento il vecchio monito che li riguarda.",
		"Ognuno della mia gente impara, prima o poi, la storia di una regina che voleva di più. È la prima lezione, e l'ultima.",
	},
	["race.nightelf.muse.w08.062"] = {
		"La Luce degli umani è splendente, rumorosa e dappertutto nello stesso momento. Elune preferisce farsi cercare.",
		"I sacerdoti umani parlano della Luce come se fosse sempre mezzogiorno. La dea della mia gente preferisce le ore più miti.",
		"La Luce grida il suo conforto dai campanili. Elune lascia il suo sul davanzale e aspetta.",
	},
	["race.nightelf.muse.w08.063"] = {
		"Gli Antichi che custodiscono i nostri boschi erano alberi prima di essere guerrieri. Chiedi un consiglio a uno di loro, poi torna la stagione dopo per la risposta.",
		"Tra la mia gente, la voce più lenta di ogni consiglio appartiene a chi ha la corteccia. Nessuno la interrompe.",
		"Gli Antichi sono i soldati più pazienti del mondo. Devono esserlo: non possono correre.",
	},
	["race.nightelf.muse.w08.064"] = {
		"Abbiamo perso l'immortalità, non lo scopo. Le foreste hanno ancora bisogno di custodi, e a un custode non serve l'eternità: basta il domani.",
		"L'eternità se n'è andata. E sia. Un giorno solo basta ancora per piantare qualcosa, riparare qualcosa, difendere qualcosa.",
		"Mortali, adesso. Benissimo: allora oggi conta.",
	},
	["race.nightelf.muse.w08.065"] = {
		"Al di là del mare ogni collina sembra contata e rivendicata. Kalimdor nasconde ancora qualche segreto perfino alle sue mappe.",
		"Oltre l'acqua gli umani hanno recintato la terra a campi. La mia gente lo troverebbe triste, se quei campi non fossero amati con tanta cura.",
	},
	["race.nightelf.muse.w08.066"] = {
		"Abbiate pazienza. Non intendo aspettare: intendo osservare.",
		"Correte, se dovete. Vi raggiungerò evitando i vostri errori.",
		"Piano. Quasi tutti gli errori si fanno di corsa.",
	},
	["race.nightelf.muse.w08.067"] = {
		"Prima che ci fossero strade, la mia gente si orientava con le stelle e la pendenza del terreno. Mi fido ancora di entrambe più che di un cartello.",
		"Un cartello può mentire, o essere girato da un burlone. Alle stelle nessuno è mai riuscito a fare uno scherzo simile.",
	},
	["race.nightelf.muse.w08.068"] = {
		"Dolanaar è il tipo di villaggio che la mia gente costruisce quando nessuno guarda: qualche casa fra gli alberi, un pozzo lunare, e nessuna fretta.",
		"Una locanda, un pozzo lunare, qualche Sentinella e molti alberi: a Dolanaar non serve altro, e non finge il contrario.",
	},
	["race.nightelf.muse.w08.069"] = {
		"Ishnu-alah. Sì, vuol dire salve. No, il resto non te lo insegno.",
		"Ishnu-alah. È un saluto, non un incantesimo: puoi smettere di indietreggiare.",
	},
	["race.nightelf.muse.w08.070"] = {
		"Ai miei occhi le Barrens sembrano vuote, a quelli di un tauren piene. Sospetto che abbiamo ragione entrambi.",
		"Una terra senza alberi non è vuota, la mia gente lo sta imparando piano piano. Parla soltanto una lingua che non abbiamo mai studiato.",
	},
	["race.nightelf.subzone_enter.w08.001"] = {
		"{subzone}. Per prima cosa conto gli alberi, o mi accorgo che non ce n'è nessuno da contare. In un caso o nell'altro, mi dice chi è passato di qui.",
		"{subzone}. Cerco qualcosa di radicato e più vecchio del nome. A volte è un albero; a volte se lo ricordano solo le pietre.",
		"{subzone}. Quello che cresce qui, o che non riesce a crescere, è il cartello più sincero della strada.",
	},
	["race.nightelf.subzone_enter.w08.002"] = {
		"{subzone}. Il nome suona giovane. Quasi tutti suonano così, all'orecchio di un kaldorei.",
		"{subzone}. Per le razze giovani un nome è una rivendicazione. Per la mia gente è un'ipotesi che la terra non ha ancora confermato.",
	},
	["race.nightelf.subzone_enter.w08.003"] = {
		"entra in {subzone} senza un rumore, con lo sguardo che va prima al terreno, poi a ciò che cresce, poi a ciò che è stato costruito.",
		"varca il limite di {subzone} alla maniera dei kaldorei: senza fretta, in silenzio, leggendo il posto dalle radici in su.",
	},
	["race.nightelf.subzone_enter.w08.004"] = {
		"{subzone}. Mi chiedo cosa ci fosse qui diecimila anni fa. Forse qualcosa di nostro, e di quel qualcosa, con ogni probabilità, non resta niente.",
		"{subzone}. Prima che il mondo si spezzasse, forse questa terra apparteneva all'impero della mia gente. La terra non lo dice, e io non glielo chiedo.",
		"{subzone}. La mia gente è vissuta abbastanza da vedere luoghi battezzati, ribattezzati e dimenticati. Mi chiedo quale di queste sorti attenda questo.",
	},
	["race.nightelf.subzone_enter.w08.005"] = {
		"{subzone}. Vediamo chi ci vive, e se gradisce compagnia.",
		"{subzone}. Attenti a dove mettete i piedi. Chi ci vive ha avuto il posto per primo.",
	},
	["race.nightelf.subzone_enter.w08.006"] = {
		"{subzone}. Se le razze giovani si sono stabilite qui, i sentieri correranno dritti. Le foreste non tracciano mai una linea retta; la gente che ha fretta sempre.",
		"{subzone}. Cerco i segni di mani frettolose: ceppi tagliati, staccionate dritte, pietre messe in fila. Dove mancano, sembra un benvenuto.",
		"{subzone}. La pietra posata da mani di vita breve mi sembra sempre un po' in ansia, come se sapesse di dover essere finita in fretta.",
	},
	["race.nightelf.subzone_enter.w08.007"] = {
		"{subzone}. Il cielo di Elune arriva fin qui, come arriva dappertutto. Basta questo perché nessun posto sia del tutto straniero.",
		"{subzone}. Per quanto strana sia la terra, la stessa dea veglia su di essa. Entro con questo piccolo coraggio.",
		"{subzone}. Terra sconosciuta, forse, ma non una dea sconosciuta.",
	},
	["race.nightelf.subzone_enter.w08.008"] = {
		"{subzone}. Le orecchie trovano il posto prima degli occhi: acqua o niente, vento o niente, voci o nessuna.",
		"{subzone}. Resto {g:fermo|ferma} quanto basta per sentirlo respirare. Ogni posto lo fa, se hai pazienza.",
		"{subzone}. Prima di fidarmi di un posto, lo faccio percorrere una volta alle orecchie.",
	},
	["race.nightelf.subzone_enter.w08.009"] = {
		"{subzone}. Se un tempo qui c'era una foresta, ne sentirò la mancanza prima di vederne i ceppi.",
		"{subzone}. Certi luoghi conservano la forma degli alberi che hanno perso, come un cuscino serba la forma di chi ci ha dormito. È questo che cerco.",
	},
	["race.nightelf.subzone_enter.w08.010"] = {
		"{subzone}. Niente male. Dategli qualche migliaio d'anni.",
		"{subzone}. Promette bene. Ripassiamo fra un millennio.",
		"{subzone}. Giovane, a vederlo. Quasi tutto lo è.",
	},
	["race.nightelf.subzone_enter.w08.011"] = {
		"{subzone}. Dovunque io vada, la stessa luna ci sorgerà sopra, a suo tempo. Sotto di lei la mia gente non si è mai perduta del tutto.",
		"{subzone}. Un altro nome per la mappa. Alla luna le mappe non servono, e certi giorni nemmeno a me.",
	},
	["race.nightelf.subzone_enter.w08.012"] = {
		"si ferma al limite di {subzone}, la testa inclinata, separando i suoni uno a uno prima di fare un altro passo.",
		"avanza adagio in {subzone} e lo misura con lo sguardo lungo e paziente che la sua gente riserva a ciò che intende ricordare.",
	},
	["race.nightelf.subzone_enter.w39.city.001"] = {
		"{subzone}. Mi chiedo come si chiamasse prima, e chi ha smesso di usare quel nome, e se gli è dispiaciuto.",
		"I nomi sono quasi tutti giovani. Con questo userò cortesia. {subzone}.",
	},
]==])

NS:RegisterContextTexts("race:nightelf", "itIT", "base_social", [==[
	["greet.nelf.01"] = {
		"Ishnu-alah. Che Elune illumini il tuo cammino.",
		"Ishnu-alah. Il bosco ti ha visto arrivare molto prima di me.",
	},
	["bye.nelf.01"] = {
		"Che il bosco ti sia amico e la luna ti sia lampada.",
		"Va' leggero, come il cervo tra le felci.",
	},
	["pray.elune.01"] = {
		"Madre Luna, la tua luce è fredda, ma non mi ha mai tradito.",
		"Elune, veglia su di me mentre dormo, e su chi fa la guardia al posto mio.",
	},
	["race.nightelf.farewell.w08.001"] = {
		"Va' in pace, e che le ombre ti nascondano da qualunque cosa vada a caccia.",
		"Che Elune vegli sulla tua strada.",
	},
	["race.nightelf.farewell.w08.002"] = {
		"Arrivederci. Ci rivedremo: il mio popolo è paziente, e le strade sono lunghe.",
		"Alla prossima radura. Terrò un orecchio rivolto dalla tua parte.",
	},
	["race.nightelf.greet.w08.001"] = {
		"Stammi bene, viandante. Che la foresta si scosti al tuo passaggio, e la luna ti trovi quando ne avrai bisogno.",
		"Salute. Cammina con passo lieve, e i boschi ti accoglieranno sempre.",
		"Salve. Che gli alberi antichi si ricordino di te con gentilezza.",
	},
	["race.nightelf.greet.w08.002"] = {
		"Salve. Perdona lo sguardo: il mio popolo osserva a lungo i volti nuovi.",
		"Ehilà. Mi hai sentito arrivare? No? Bene. Salve, allora.",
	},
	["race.nightelf.greet.w08.003"] = {
		"Salve. Sì, le orecchie sentono tutto. Sì, anche quello.",
		"Salve, salve. Non badare al bagliore dei miei occhi: è solo il mio buonumore.",
	},
	["race.nightelf.jest.w08.001"] = {
		"Gli elfi della notte non arrivano mai di soppiatto. Arriviamo e basta, prima che tu te ne accorga.",
		"Perché gli elfi della notte sono così calmi? Lo saresti anche tu, dopo diecimila anni di problemi altrui.",
	},
	["race.nightelf.jest.w08.002"] = {
		"Le mie orecchie non sono lunghe. Sono quelle di tutti gli altri a essere cortissime.",
		"Mai chiedere l'età a un elfo della notte. Non perché sia scortese: perché ti servirà una sedia.",
	},
	["race.nightelf.pray.w08.001"] = {
		"Elune, custodisci le Sentinelle nella loro veglia e Malfurion nel suo lungo sogno, e insegnami la pazienza del tuo ruotare.",
		"Signora della luna, chiedo poco: un passo silenzioso, uno sguardo limpido, e la forza di restare dove c'è bisogno di me.",
	},
	["race.nightelf.thanks.w08.001"] = {
		"Grazie. La gentilezza oggi è più rara dei pozzi lunari; non dimenticherò dove ho trovato questa.",
		"Hai la mia gratitudine. Elune l'ha visto, e anch'io.",
		"Grazie. Se mai passerai per Ashenvale, gli alberi sapranno che sta passando un amico.",
	},
	["race.nightelf.thanks.w08.002"] = {
		"Grazie. Tra la mia gente questo ti varrebbe un inchino lunghissimo e lentissimo. Ti risparmio l'attesa.",
		"Ti sono {g:obbligato|obbligata}. Te lo dovrò per anni, e per una volta lo dico alla lettera.",
	},
	["race.nightelf.toast.w08.001"] = {
		"Alle foreste ancora in piedi, e a chi di noi le tiene in piedi!",
		"Alzate le coppe alla luna, che beve con noi che la invitiamo o no.",
	},
]==])

NS:RegisterContextTexts("race:nightelf", "itIT", "base_memory", [==[
	["mem.ret.nightelf.w08.001"] = {
		"{zone}, ancora una volta. Per la mia gente un ritorno è una breve chiacchierata con un vecchio amico: cosa è cresciuto, cosa è caduto, chi non c'è più.",
		"Rieccomi. Guardo prima ciò che è cresciuto nel frattempo, come fa sempre la mia gente. La terra tiene un suo diario.",
		"{zone}. Tornando, noto prima i piccoli cambiamenti: forse un alberello un po' più alto, un sentiero un po' più consumato. L'occhio di un kaldorei è fatto per le notizie lente.",
	},
]==])

NS:RegisterContextTexts("race:nightelf", "itIT", "base_relations", [==[
	["race.nightelf.relation_player.001"] = {
		"{other}. Un tempo le amicizie mi sembravano foreste. Ora so che somigliano più alle stagioni, e questa intendo godermela.",
		"Ecco {other}. Ho imparato a guardare gli amici con attenzione: il tempo è più breve per tutti, rispetto a una volta.",
		"{other}. Un volto caro va imparato a memoria, anche da chi ha una memoria lunga come la mia.",
	},
	["race.nightelf.thanks.001"] = {
		"Grazie. Il mio popolo ha la memoria lunga; questo resterà nella mia.",
		"Ti ringrazio. Che la foresta ti ricambi dove io non posso.",
	},
	["race.nightelf.relation_player.w02.01"] = {
		"{other}. Certa fiducia cresce come un albero: lentamente, e poi niente la smuove.",
		"Ecco {other}. Lascerei a questa persona il turno di guardia mentre dormo, e dormirei bene.",
	},
	["race.nightelf.relation_npc.w08.001"] = {
		"Un volto che conosco. La mia memoria custodisce volti così come il muschio conserva un'impronta: con delicatezza, ma a lungo.",
		"{other}. Ho incontrato tanta gente in così pochi anni, per come contano il tempo i miei; questa persona mi è rimasta.",
		"Conosco questa persona. Gli elfi della notte non dimenticano un volto: fingono di farlo, quando è più gentile.",
	},
	["race.nightelf.relation_player.w08.001"] = {
		"Tra la mia gente certa fiducia impiega un secolo a crescere. Con {other} ne è servito molto meno, e arriva altrettanto in profondità.",
		"Se {other} mi dicesse che un sentiero è sicuro, lo percorrerei senza scivolare nell'ombra nemmeno una volta. Per me, è moltissimo.",
		"Arriva {other}. Volterei le spalle a questa persona nel buio di qualunque foresta, e io le spalle non le volto facilmente.",
	},
	["race.nightelf.relation_player.w08.002"] = {
		"{other}! Ora gli anni scorrono più in fretta per il mio popolo di quanto facessero un tempo. Ragione in più per spenderne qualcuno così.",
		"Il cuore mi si solleva alla vista di {other}, come un gufo che si stacca da un ramo: in silenzio, all'improvviso, senza dubbi.",
		"Ecco {other}. Un tempo, tra la mia gente, le amicizie duravano quanto le foreste. Questa intendo metterla alla prova.",
	},
	["race.nightelf.relation_player.w08.003"] = {
		"Tra la mia gente un debito non si conta in monete né in giorni, ma in quanto a lungo lo si ricorda. Quello che devo a {other} lo si ricorderà molto a lungo.",
		"Devo qualcosa a {other}. Elune vede debiti come questo, dicono le sacerdotesse, e tiene accesa su di essi la sua luce finché non vengono saldati.",
	},
	["race.nightelf.relation_player.w08.004"] = {
		"Ah, {other}. Le orecchie mi tradiscono: si alzano sempre un poco quando arriva qualcuno che mi è caro.",
		"Certe persone rendono più leggeri i lunghi anni, e {other} è una di queste.",
	},
	["race.nightelf.relation_player.w08.005"] = {
		"Un nightsaber non ringhia a ciò di cui diffida: semplicemente, non gli volta mai le spalle. Con {other}, nemmeno io.",
		"Conosco {other}, e le mie orecchie si sono già girate ad ascoltare. La diffidenza di un elfo della notte non fa alcun rumore.",
	},
	["race.nightelf.relation_player.w08.006"] = {
		"Il mio popolo ricorda ancora il tradimento degli Highborne dopo diecimila anni. Io posso ricordare per qualche anno quello che ha fatto {other}.",
		"Ecco {other}. Tra la mia gente il perdono cresce lento, come una quercia. Per ora non è spuntato niente.",
	},
	["race.nightelf.relation_player.w08.007"] = {
		"{other}. Un rivale degno è una cote, dicono le Sentinelle. Mi ha già affilato abbastanza da accorgermene.",
		"Ah, {other}. Spero che ci restino anni a sufficienza per questa rivalità. Ho intenzione di godermeli tutti.",
	},
	["race.nightelf.relation_player.w08.008"] = {
		"{other} e io abbiamo combattuto fianco a fianco. Il mio popolo incide cose così nella memoria, come vecchie radici che stringono la pietra.",
		"Abbiamo affrontato la stessa battaglia, {other} e io. Molto dopo che tutti gli altri l'avranno dimenticata, ne ricorderò ancora la forma.",
	},
	["race.nightelf.relation_player.w08.009"] = {
		"Una volta, {other} e io abbiamo incrociato le forze in duello. Il mio popolo ricorda una sfida leale come una specie di parentela.",
		"{other}. Abbiamo già misurato le nostre forze. Le Sentinelle dicono che si conosce davvero qualcuno solo dopo una sfida.",
	},
	["race.nightelf.relation_player.w08.010"] = {
		"{other}, dopo una lunga assenza. Un tempo il mio popolo misurava il tempo in secoli, eppure questa mi è sembrata lunga.",
		"Quanto tempo dall'ultima volta che ho visto {other}. Strano: un elfo della notte non dovrebbe contare i giorni. Io li ho contati.",
	},
	["race.nightelf.relation_player.w08.011"] = {
		"Alla vista di {other} il respiro mi si fa corto e silenzioso, come nella foresta profonda quando si muove qualcosa di più grosso. Non lo lascio vedere.",
		"{other} mi risveglia l'istinto antico: fermarsi, sparire nell'ombra, aspettare. Resto sulla strada, il volto calmo.",
	},
	["race.nightelf.relation_player.w08.012"] = {
		"{other}. Conosco quel passo: un elfo della notte impara i passi prima dei volti.",
		"Una figura nota: {other}. Ho una memoria lunga, e custodisce le persone con più cura dei luoghi.",
	},
]==])

NS:RegisterContextTexts("race:nightelf", "itIT", "base_context", [==[
	["race.nightelf.npc_meet.001"] = {
		"Cavalcature alate, e chi ne conosce l'umore. Il mio popolo non ha mai domato il cielo: gliel'ha chiesto con garbo.",
		"Chi custodisce i voli. Mi fido più delle bestie che delle cinghie, e di chi le custodisce più di tutto.",
	},
	["race.nightelf.npc_meet.002"] = {
		"Chi insegna. Shan'do, diciamo noi: maestro onorato. La parola chiede pazienza da entrambe le parti.",
		"Qualunque età abbia, chi insegna resta chi insegna. Ascolto con il rispetto che il mio popolo riserva agli alberi più vecchi.",
	},
	["race.nightelf.other_action.001"] = {
		"Una piccola cortesia da poco lontano. I popoli dalla vita breve salutano in fretta; cerco di rispondere alla stessa velocità.",
		"Un saluto da qualcuno che passa, breve come una lucciola. Eppure accende qualcosa.",
	},
	["race.nightelf.npc_meet.w02.01"] = {
		"Un locandiere, un tetto, un letto con le gambe. Sto ancora imparando a dormire sotto un soffitto invece che sotto le foglie.",
		"Una stanza? Volentieri. Ma lascerò le imposte aperte, se l'oste lo permette: dormo meglio con il cielo in vista.",
		"Pane, un letto, un fuoco curato da altri. Piccoli agi, ma ho imparato a onorarli.",
	},
	["race.nightelf.other_action.w02.01"] = {
		"Un invito. Accetto. Anche la strada più lunga si accorcia in buona compagnia.",
		"Mi chiedi di camminare con te. Allora lo farò, finché le nostre strade andranno d'accordo.",
	},
	["race.nightelf.npc_meet.w08.001"] = {
		"Una locanda. Le Sentinelle hanno insegnato al mio popolo a riposare leggero e a svegliarsi al primo suono sbagliato. Riposerò anche qui così, e ringrazierò le pareti.",
		"Una stanza con una porta che si chiude a chiave. Uno strano conforto. Nelle foreste del mio popolo, gli alberi erano le sole mura che servissero.",
		"Birra e una pentola di stufato. Un tempo il mio popolo mangiava ciò che dava la foresta, alla luce della luna; ai piatti mi sono {g:abituato|abituata}, al chiasso intorno ancora no.",
	},
	["race.nightelf.npc_meet.w08.002"] = {
		"Una stanza tranquilla, lontana dalle scale, se ce l'hai. Orecchie come le mie sentono ogni stivale su ogni gradino.",
		"Qualcosa con le erbe, per favore, e acqua invece della birra. Il mio popolo ha una lunga abitudine alla mente lucida.",
	},
	["race.nightelf.npc_meet.w08.003"] = {
		"Poche parole da {other}, e nessuna sprecata. Le Sentinelle approverebbero. Scopro che approvo anch'io.",
		"Un oste sbrigativo. Dopo le infinite cortesie di Darnassus, è quasi riposante.",
	},
	["race.nightelf.npc_meet.w08.004"] = {
		"Una persona del mio popolo tiene questa locanda. Ci scambiamo il saluto sommesso di Teldrassil, e d'un tratto la sala sembra meno rumorosa.",
		"{other} è della mia gente, e versa senza chiedere. Abbiamo la stessa sete di quiete.",
	},
	["race.nightelf.npc_meet.w08.005"] = {
		"Il mio popolo ha avuto diecimila anni per imparare la pazienza, e neanche una volta ha imparato a mercanteggiare.",
		"Monete che passano di mano così in fretta. Tra la mia gente uno scambio era una cortesia lenta, fatta di lunghi silenzi; qui finisce prima che io abbia finito l'inchino.",
		"Mi prendo il mio tempo sulla merce. Il mercante si dondola da un piede all'altro; per un elfo della notte, questa è appena un'occhiata.",
	},
	["race.nightelf.npc_meet.w08.006"] = {
		"Fammi vedere ciò che è stato fatto con cura. Le cose buone so aspettarle: aspettare è ciò che il mio popolo sa fare meglio.",
		"Filo, olio, un buon coltello. E niente che tintinni o che luccichi: gli elfi della notte preferiscono passare inosservati.",
		"Erbe della foresta profonda, se ne hai. Altrimenti prenderò il tuo pane più semplice, e sentirò un po' la mancanza degli alberi.",
	},
	["race.nightelf.npc_meet.w08.007"] = {
		"Un sorriso svelto e lucido come una moneta. Il mio popolo ha imparato a diffidare di tutto ciò che matura così in fretta.",
		"{other} mi propone un prezzo pensato per chi se lo dimenticherà entro l'anno. Io me lo ricorderò molto a lungo, perciò offro meno.",
	},
	["race.nightelf.npc_meet.w08.008"] = {
		"Un mercante nano, rumoroso e onesto. Quando l'Alleanza ci ha messi insieme, il mio popolo trovava i nani strani; io, più li conosco, più li trovo riposanti.",
		"{other} batte il pugno sul banco per sottolineare qualcosa. I nani trattano il silenzio come un buco da riempire; io lo tratto come un ospite. Ci arrangiamo.",
	},
	["race.nightelf.npc_meet.w08.009"] = {
		"Un mercante umano, che parla in fretta perché la vita è breve. Cerco di ascoltare in fretta anch'io: è solo cortesia.",
		"{other} mi ha già venduto qualcosa, mi ha ringraziato e guarda già il cliente successivo. Gli umani vivono tutta la vita a questa velocità.",
	},
	["race.nightelf.npc_meet.w08.010"] = {
		"Tra la mia gente anche le sacerdotesse più anziane prendono ancora lezioni. Non c'è un'età in cui si smette di essere allievi.",
		"Imparare da {other}. Le Sentinelle dicono che la freccia convinta di conoscere la strada è quella che manca il bersaglio.",
	},
	["race.nightelf.npc_meet.w08.011"] = {
		"Ti ascolto. Parla piano quanto vuoi: il mio popolo non se n'è mai lamentato.",
		"Mostramelo ancora, per favore. Preferisco impararlo bene che presto: un tempo il mio popolo aveva tutti gli anni del mondo, e l'abitudine è rimasta.",
	},
	["race.nightelf.npc_meet.w08.012"] = {
		"Chi governa i voli, e cavalcature alate che sanno di vento d'alta quota. Il mio popolo ha sempre chiesto prima alle bestie e poi ai loro custodi: vecchie maniere, ma funzionano.",
		"Cavalcature alate, ancora una volta. Preferisco le strade lente della foresta, ma Kalimdor è vasto e i Regni Orientali ancora di più.",
	},
	["race.nightelf.npc_meet.w08.013"] = {
		"Mi basta che dall'altra parte ci sia una foresta. Una qualunque: da lì troverò la strada.",
		"Fammi volare basso sopra gli alberi, se la bestia lo consente. Mi piace guardare le chiome che respirano.",
	},
	["race.nightelf.npc_meet.w08.014"] = {
		"Un banchiere e una camera blindata. Gli elfi della notte non si sono mai fidati molto delle monete: l'oro non cresce, e non si ricorda di niente.",
		"Un banchiere. Strano, affidare ciò che possiedo alla custodia di un estraneo. D'altra parte il mio popolo ha affidato foreste intere alle Sentinelle, e le foreste sono ancora lì.",
	},
	["race.nightelf.npc_meet.w08.015"] = {
		"Qualcuno nei guai. Il mio popolo è rimasto chiuso nelle sue foreste per diecimila anni, lasciando ad altri i guai del mondo. Preferirei non voltarmi più dall'altra parte.",
		"{other} ha un incarico e uno sguardo pieno di speranza. Le sacerdotesse insegnano che la luce di Elune cade su chi si ferma ad aiutare. Mi fermo.",
		"Una richiesta, fatta senza giri di parole. Le foreste del mio popolo sono sempre state custodite da chi rispondeva a cose così. Risponderò.",
	},
	["race.nightelf.npc_meet.w08.016"] = {
		"Dimmi cosa ti turba, e non tralasciare nulla. A un elfo della notte non è mai mancato il tempo per una storia intera.",
		"Parla. Ascolterò come ascolta la foresta: tutto, e senza interrompere.",
	},
	["race.nightelf.npc_meet.w08.017"] = {
		"Una guardia dell'Alleanza. Chiunque sia, ha l'immobilità di una Sentinella durante un lungo turno. Le rivolgo il cenno che facciamo al limitare della foresta.",
		"I colori dell'Alleanza al posto di guardia. Un tempo il mondo era vasto e vuoto, per il mio popolo. Ora ha amici sulle sue strade, e alcuni portano lance anche per noi.",
		"Una guardia della nostra parte, la lancia dritta. Sento le spalle raddrizzarsi da sole, per accordarsi: vecchia abitudine del mio popolo.",
	},
	["race.nightelf.npc_meet.w08.018"] = {
		"Una guardia dell'Orda. Ashenvale sanguina sotto le loro asce, dicono le Sentinelle. Tengo il volto fermo e le mani bene in vista.",
		"Una guardia dell'Orda ha notato le mie orecchie da lontano. Il mio popolo è fatto per svanire nell'ombra; oggi dovrò accontentarmi di camminare con calma.",
		"La guardia dell'Orda mi nota e non distoglie lo sguardo. Va bene. In diecimila anni il mio popolo è stato osservato da cose peggiori.",
	},
	["race.nightelf.npc_meet.w08.019"] = {
		"si fa immobile come un nightsaber nell'erba alta sotto lo sguardo della guardia dell'Orda, le orecchie tirate indietro, e lascia passare il momento.",
		"resta al margine dello sguardo della guardia nemica, muovendosi con la pazienza silenziosa della sua gente.",
	},
	["race.nightelf.npc_meet.w08.020"] = {
		"{other} parla per enigmi. Anche le sacerdotesse di Elune rispondono così, quando preferiscono che sia la luna a parlare per loro.",
		"Enigmi. Il mio popolo è cresciuto tra sogni e presagi: una risposta velata in più non mi turba.",
	},
	["race.nightelf.npc_meet.w08.021"] = {
		"Dolore, lì, dietro gli occhi di {other}. Il mio popolo porta quello sguardo da quando l'Albero del Mondo rinunciò alla sua benedizione, a Hyjal. So che non bisogna mettergli fretta.",
		"Un cuore pesante. La luce di Elune non discute con il buio: resta, e basta. Per un po' posso fare lo stesso.",
	},
	["race.nightelf.npc_meet.w08.022"] = {
		"risponde al saluto allegro con il sorriso lieve e lento della sua gente, di quelli che durano più di quanto sembri.",
		"china il capo, le lunghe orecchie che si sollevano appena al calore di quella voce.",
	},
	["race.nightelf.npc_meet.w08.023"] = {
		"Tyrande Whisperwind. L'Alta Sacerdotessa sta tra il mio popolo e il buio da più tempo di quanto la maggior parte dei regni sia rimasta in piedi. Mi inchino, e lo intendo davvero.",
		"L'Alta Sacerdotessa. C'è chi dice che Elune sorrida un po' più luminosa vicino a lei. Da qui, non avrei niente da obiettare.",
		"Tyrande in persona. Il mio popolo ha una memoria lunga, e ora sembra che tutta la mia si sia radunata qui in una volta.",
	},
	["race.nightelf.other_action.w08.001"] = {
		"Una compagnia? Cammino con voi. Non faccio rumore, e vedo bene dove altri non vedono.",
		"Volentieri. Il mio popolo non è nato per vagare da solo; ci si è soltanto abituato.",
		"Ci sto. Dimmi dove mettermi, e ci sarò prima che tu te ne accorga.",
	},
	["race.nightelf.other_action.w08.002"] = {
		"Un duello? Va bene. Non prenderla sul personale se mi perdi di vista.",
		"Accetto. Le Sentinelle dicono che una sfida leale insegna più di un anno di esercitazioni.",
		"Un incontro d'allenamento? Accetto. Guarda i miei piedi: il mio popolo ha insegnato loro a mentire.",
	},
	["race.nightelf.other_action.w08.003"] = {
		"Elune-adore, viandante. Cammina in silenzio.",
		"Anche a te. Che la tua strada sia quieta e l'ombra gentile.",
	},
	["race.nightelf.other_action.w08.004"] = {
		"Uno scambio, allora. Con onestà, e con calma: il mio popolo non ama un affare che si chiude prima di essere capito.",
		"Facciamo lo scambio. Controllerò tutto due volte: non è sfiducia, è solo l'abitudine di un popolo longevo.",
	},
	["race.nightelf.other_action.w08.005"] = {
		"Un compito accettato. Le sacerdotesse dicono che ogni promessa si fa sotto la luna, che qualcuno alzi lo sguardo o no.",
		"Un'altra promessa da mantenere. Un tempo il mio popolo aveva tutto il tempo del mondo per mantenerle. Ora preferisco non sprecarne.",
	},
	["race.nightelf.other_action.w08.006"] = {
		"Io e te? Bene. Il mio popolo combatte meglio quando non si fa vedere: cercherò di giocare pulito.",
		"Un incontro tra amici, allora. Chi perde porta i bagagli fino al prossimo accampamento.",
	},
]==])

NS:RegisterContextTexts("race:nightelf", "itIT", "base_world", [==[
	["race.nightelf.journey.001"] = {
		"Su, nel vento. Da quassù il mondo sembra più giovane, e io so che non lo è.",
		"Si sale. Sotto scivolano via foreste più vecchie di me e foreste più giovani, come amici che si congedano.",
		"Ali e vento. Per un po' sono senza fretta come le nuvole.",
	},
	["race.nightelf.quest_complete.001"] = {
		"Fatto. Una piccola cosa, misurata sui secoli, e comunque degna di essere fatta bene.",
		"Finito. La foresta insegna che i piccoli gesti, ripetuti, diventano una forma che si vede da lontano.",
		"Compiuto. Fra cent'anni nessuno lo ricorderà, eppure avrà contato.",
	},
	["race.nightelf.quest_complete.002"] = {
		"china appena il capo, una cortesia silenziosa che chiude la questione senza parole.",
		"trae un respiro lento e lo lascia andare, senza fretta, come foglie che si posano dopo il vento.",
		"posa per un istante una mano sul cuore, poi lascia andare la faccenda.",
	},
	["race.nightelf.quest_complete.003"] = {
		"È fatta. Che porti frutto a suo tempo.",
		"Finito. Un seme piantato: vediamo che cosa crescerà.",
		"Ecco. Ande'thoras-ethil: che i tuoi affanni ora siano minori.",
	},
	["race.nightelf.quest_progress.001"] = {
		"Una parte è fatta. Il resto verrà come vengono le foglie: ognuna a suo tempo.",
		"Si avanza. Lentamente, ma gli alberi più vecchi sono cresciuti allo stesso modo.",
	},
	["race.nightelf.journey.w02.01"] = {
		"Giù dal vento. I miei piedi trovano la terra come fanno le radici: piano, e poi per sempre.",
		"Il volo è finito. Lascio che la quiete della terra torni a posarsi in me, prima di riprendere il cammino.",
	},
	["race.nightelf.journey.w08.001"] = {
		"La terra si allontana e si fa piccola. Da quassù diecimila anni di storia della mia gente starebbero nel cavo di una mano.",
		"Su, e il mondo si appiattisce in una mappa. Strano come la vista lunga faccia sentire breve perfino un elfo.",
		"Si parte. Ogni volo mi ricorda quanto mondo la mia gente non abbia ancora visto, con tutti i nostri anni.",
	},
	["race.nightelf.journey.w08.002"] = {
		"Grifone o ippogrifo, per me fa lo stesso: di qualunque cosa abbia le piume mi fido, che sappia la strada.",
		"Si va. Chiunque mi stia portando, lo ringrazierò come si deve all'atterraggio.",
	},
	["race.nightelf.journey.w08.003"] = {
		"Dall'alto, dove le foreste sono state tagliate si vede chiaro, come morsi strappati a una foglia. Cerco di non tenere il conto.",
		"L'altezza è sincera. Qualunque bosco sia stato abbattuto, qualunque collina bruciata, da quassù si vede tutto, e nessuno può far finta di niente.",
	},
	["race.nightelf.journey.w08.004"] = {
		"si accuccia contro il collo piumato mentre la bestia sale, {g:tranquillo|tranquilla} in sella come su un sentiero di bosco.",
		"asseconda la salita con la disinvoltura della sua gente, che non ha mai avuto paura di un ramo alto.",
	},
	["race.nightelf.journey.w08.005"] = {
		"Su tra le nuvole, più {g:vicino|vicina} al cielo da cui la mia gente ha preso il nome. Più che volare, sembra di fare una visita.",
		"Kaldorei, figli delle stelle, ed eccomi un po' più {g:vicino|vicina} a loro. Non dirò a nessuno che mi ha fatto sorridere.",
	},
	["race.nightelf.journey.w08.006"] = {
		"Vento nei capelli e la terra che scorre sotto. Un gufo lo troverebbe normale; io cerco di fare la stessa faccia.",
		"Si vola. La mia gente osserva gli uccelli da diecimila anni, e a quanto pare faceva bene a invidiarli.",
		"Il vento quassù è pulito e freddo e non chiede niente. Per un po' lascio che pensi lui al posto mio.",
	},
	["race.nightelf.journey.w08.007"] = {
		"Giù. La terra è più lenta del cielo, e più gentile col modo di pensare della mia gente.",
		"A terra. Un volo fa risparmiare giorni; il primo momento sul suolo ne restituisco qualcuno, restando {g:fermo|ferma}.",
		"Piedi sulla terra solida. Aspetto che il mondo smetta di muoversi e ricominci a crescere.",
	},
	["race.nightelf.journey.w08.008"] = {
		"Grazie, amico piumato. Voli meglio di come cammina la maggior parte della gente.",
		"Un bel volo. Se la mia gente darà mai medaglie agli uccelli, il primo posto in fila è tuo.",
	},
	["race.nightelf.journey.w08.009"] = {
		"scivola giù di sella e resta un momento con una mano sulle piume calde, senza fretta, prima di riprendere il cammino.",
		"atterra con leggerezza e rivolge alla bestia un lungo sguardo grato, come fa la sua gente con ogni creatura che l'ha portata.",
	},
	["race.nightelf.journey.w08.010"] = {
		"Arrivo. Qualunque cosa dica la mia gente sulla pazienza, sono {g:contento|contenta} che sia stato rapido.",
		"Un viaggio che un tempo la mia gente avrebbe fatto a piedi in una stagione, finito prima che arrivassi in fondo a un pensiero.",
	},
	["race.nightelf.journey.w08.011"] = {
		"Di nuovo a terra. La mia gente cammina leggera, e dopo un volo cammino ancora più piano, finché le gambe non ci credono.",
		"Il cielo mi lascia andare. Gli faccio un cenno: ci rivedremo.",
	},
	["race.nightelf.quest_complete.w08.001"] = {
		"Finito. Misurato su diecimila anni è poca cosa, ma gli anni sono fatti di cose piccole.",
		"Sistemato. Non un capitolo di qualche cronaca, solo una riga nella mia, e i kaldorei le tengono lunghe.",
		"Chiuso. Il mio popolo conta in secoli, eppure ogni secolo è fatto di pomeriggi come questo.",
	},
	["race.nightelf.quest_complete.w08.002"] = {
		"Ecco. Fatto prima che un gufo finisse di girare la testa.",
		"Finito, e più in fretta di un nightsaber che trova l'unico sasso tiepido della radura.",
		"Già concluso. Persino i fuochi fatui dovrebbero sbrigarsi per starmi dietro.",
	},
	["race.nightelf.quest_complete.w08.003"] = {
		"Le sacerdotesse dicono che un tempo un kaldorei poteva lasciare un compito così in sospeso per un secolo. Dopo Hyjal gli anni contano anche per noi, e allora l'ho chiuso oggi.",
		"C'è stata un'epoca, raccontano gli anziani, in cui nessun kaldorei doveva affrettarsi. È finita sul monte Hyjal. Questo compito non l'ho fatto aspettare.",
	},
	["race.nightelf.quest_complete.w08.004"] = {
		"lascia andare il compito finito come un albero lascia cadere una foglia: senza cerimonie e senza voltarsi.",
		"espira piano, un lungo respiro quieto come un bosco, e rivolge l'attenzione a quel che verrà.",
		"ripone la faccenda con l'ordine paziente di chi si aspetta di ricordarla molto, molto a lungo.",
	},
	["race.nightelf.quest_complete.w08.005"] = {
		"È fatta. Anche Teldrassil, un tempo, era un seme.",
		"Finito. Ogni grande albero comincia come qualcosa di piccolo che qualcuno teneva in una mano.",
		"Completato. Le grandi foreste sono solo piccole semine che nessuno ha abbandonato.",
	},
	["race.nightelf.quest_complete.w08.006"] = {
		"Le sacerdotesse insegnano che Elune vede le piccole fatiche chiare quanto le grandi. Spero che abbia guardato da questa parte.",
		"Finito, e offerto in silenzio a Elune, come le sacerdotesse dicono si possa fare con ogni lavoro onesto.",
	},
	["race.nightelf.quest_complete.w08.007"] = {
		"Per chi vive poco sarebbe stata una commissione lunga. Per me è stata una bella passeggiata con un finale.",
		"Certi popoli la chiamerebbero una lunga fatica. Il mio la chiamerebbe un pomeriggio, e chiederebbe cosa c'è per cena.",
		"Un compito lungo, direbbe un umano. Non ho fatto nemmeno in tempo ad annoiarmi.",
	},
	["race.nightelf.quest_complete.w08.008"] = {
		"Fatto, e fatto in silenzio. La foresta finisce il suo lavoro senza pubblico; posso farlo anch'io.",
		"Ecco. Niente corni, niente stendardi. Ashenvale cresce senza araldi, e così il buon lavoro.",
		"Nessuno ne canterà, e non serve. Le radici di Teldrassil lavorano senza farsi vedere.",
	},
	["race.nightelf.quest_complete.w08.009"] = {
		"Probabilmente ricorderò questa commissione molto dopo che tutti quelli coinvolti se ne saranno andati. La memoria di un kaldorei tiene tutto, che lo si voglia o no.",
		"Anche questo entra nella lunga memoria, con tutto il resto. Il mio popolo non dimentica nulla; non sempre è una gentilezza.",
	},
	["race.nightelf.quest_complete.w08.010"] = {
		"Ecco una spina tolta al mondo. Solo ad Ashenvale ne restano parecchie.",
		"Finito. Una spina in meno nella zampa del mondo.",
		"Finito. Da qualche parte nei boschi, qualcosa potrà riposare più tranquillo.",
	},
	["race.nightelf.quest_complete.w08.011"] = {
		"Fatto. Da qualche parte un fuoco fatuo torna a casa tra i rami, e io mi sento un po' come lui.",
		"Finito. Potrei arrivare a piedi fino a Darnassus con questa sola sensazione.",
	},
	["race.nightelf.quest_complete.w08.012"] = {
		"accoglie la fine del compito con un cenno piccolo e sicuro come il battito di ciglia di un nightsaber.",
		"lascia sciogliere le spalle, con la cura lenta di un gufo che ripiega le ali dopo la caccia.",
	},
	["race.nightelf.quest_complete.w08.013"] = {
		"Le Sentinelle non possono essere dappertutto. Oggi, in un piccolo angolo del mondo, non ce n'è stato bisogno.",
		"Un compito chiuso. Le Sentinelle sono poche e sparpagliate tra Auberdine e Ashenvale; le cose piccole tocca a noi altri raccoglierle.",
	},
	["race.nightelf.quest_complete.w08.014"] = {
		"Finito. Non fate quella faccia sorpresa: noi elfi diamo solo l'impressione di prendercela comoda.",
		"Fatto. Lento non vuol dire in ritardo, checché ne pensi chi vive poco.",
		"Ecco. Il mio popolo non è lento: semplicemente si rifiuta di correre.",
	},
	["race.nightelf.quest_complete.w08.015"] = {
		"Finito sotto la luce stessa di Elune. Sembra una benedizione, anche se era solo una commissione.",
		"Fatto, con la luna che guarda. Le sacerdotesse direbbero che approva; io dirò solo che è andata bene.",
	},
	["race.nightelf.quest_complete.w08.016"] = {
		"Anche con la lunga memoria del mio popolo, il mondo trova sempre qualcosa da insegnare. Questa era una di quelle.",
		"Stavolta ho imparato qualcosa. Diecimila anni di sapere kaldorei, e il mondo ha ancora lezioni da dare.",
	},
	["race.nightelf.quest_complete.w08.017"] = {
		"Finito. Al prossimo che chiede, dite che è passato un kaldorei e ha sistemato tutto.",
		"Ecco, fatto. Se qualcuno si chiede chi è stato, dite che era gente di Teldrassil, e basta così.",
	},
	["race.nightelf.quest_complete.w08.018"] = {
		"L'Albero del Mondo ha dato la sua forza sull'Hyjal, dicono le sacerdotesse, e da allora ogni giorno conta di più. Questo, almeno, non l'ho sprecato.",
		"Da quando il dono di Nordrassil si è esaurito, i nostri giorni sono contati come quelli di chiunque. Mi fa piacere averne speso uno così.",
	},
	["race.nightelf.quest_complete.w08.019"] = {
		"si sistema dietro un lungo orecchio una ciocca ribelle e per un attimo sembra molto {g:soddisfatto|soddisfatta}.",
		"fa fremere un lungo orecchio, in silenziosa soddisfazione, e prosegue.",
	},
	["race.nightelf.quest_complete.w08.020"] = {
		"Completato. Il popolo di Tyrande non lascia le cose a metà.",
		"Finito. Darnassus non si aspetterebbe di meno, e io nemmeno.",
	},
	["race.nightelf.quest_complete.w08.021"] = {
		"Finito. Come le stagioni ad Ashenvale, si è preso il suo tempo e poi è arrivato tutto insieme.",
		"Questo è fatto. Nella foresta le cose succedono piano, poi di colpo; questo era il di colpo.",
		"Fatto, finalmente. Le querce più vecchie lo chiamerebbero sbrigativo.",
	},
	["race.nightelf.quest_complete.w08.022"] = {
		"Fatto. Se continuo così, i gufi di Teldrassil cominceranno a chiedermi favori.",
		"Finito. Tra le fronde le voci corrono in fretta: aspettatevi che vengano anche gli scoiattoli con le loro richieste.",
		"Sistemato. Darnassus prima o poi lo verrà a sapere, anche se gli ippogrifi spettegolano meno di quanto si creda.",
	},
	["race.nightelf.quest_complete.w08.023"] = {
		"Niente folla, niente araldi, una parola sommessa ed è finita. Mi piace il lavoro come la foresta ama le sue creature: invisibile finché non serve.",
		"Chiuso senza clamore. C'è un piacere molto kaldorei in questo: fare bene una cosa e tornare a confondersi tra gli alberi.",
	},
	["race.nightelf.quest_complete.w08.024"] = {
		"Fatto. Le vecchie sentinelle dicono che gli Highborne si credevano troppo grandi per i lavori piccoli. Noi abbiamo imparato il contrario.",
		"Finito, e volentieri. Il mio popolo ha imparato nella Guerra degli Antichi dove porta l'orgoglio che non lavora.",
	},
	["race.nightelf.quest_complete.w08.025"] = {
		"Finito. Lungo la strada penserò ai rami di Darnassus, e la strada sembrerà più corta.",
		"Sistemato. Qualunque cosa faccia la strada da qui in avanti, in fondo c'è sempre Darnassus.",
	},
	["race.nightelf.quest_complete.w08.026"] = {
		"alza per un momento lo sguardo, come a cercare la luna oltre il cielo, e offre in silenzio il lavoro compiuto.",
		"mormora qualche parola a Elune a fior di labbra, troppo piano perché altri la colgano.",
		"china il capo per un attimo: un ringraziamento a nessuno in particolare, e a Elune più di tutti.",
	},
	["race.nightelf.quest_progress.w08.001"] = {
		"Una parte è fatta. Il resto arriverà: la pazienza è l'unica cosa che al mio popolo non manca.",
		"A metà strada. Il mio popolo ha fatto crescere un Albero del Mondo; io posso finire una commissione.",
		"Un po' fatto, un po' no. Nemmeno la luna sorge tutta in una volta.",
	},
	["race.nightelf.quest_progress.w08.002"] = {
		"Tutto fatto. Ora si torna, in silenzio come sono {g:arrivato|arrivata}.",
		"Tutto ciò che mi è stato chiesto è fatto. Ora la strada del ritorno, senza fretta, come piace al mio popolo.",
		"Finito, ogni parte. Riporterò la notizia con la cura di una Sentinella che porta un messaggio dal confine.",
	},
	["race.nightelf.quest_progress.w08.003"] = {
		"si ferma a guardare quanto è fatto, le orecchie inclinate, poi va avanti verso il resto senza fretta.",
		"prende atto dei progressi con un lieve cenno, paziente come un giardiniere tra alberi lenti a crescere.",
		"fa il punto in silenzio, come un gufo che passa in rassegna una radura, e riprende il cammino.",
	},
	["race.nightelf.reputation_change.w08.001"] = {
		"La loro stima è cresciuta. Il mio popolo misura la fiducia in secoli; prenderò questo come un buon primo decennio.",
		"Un'accoglienza più calda di prima. La fiducia cresce come una quercia: piano, e poi per moltissimo tempo.",
		"Ora hanno un'opinione migliore di me. Il mio popolo lo chiamerebbe un germoglio; ho intenzione di vederlo crescere.",
	},
	["race.nightelf.rest_enter.w08.001"] = {
		"Un posto per riposare. La mia gente dorme di un sonno leggero ovunque: conta il permesso, non il letto.",
		"Terreno sicuro, finalmente. Uno della mia gente all'occorrenza sonnecchia anche in piedi, ma così è meglio.",
		"Riposo. A quanto pare serve anche a chi vive a lungo. Nessuno ce l'aveva detto.",
	},
	["race.nightelf.rest_enter.w08.002"] = {
		"lascia che la vigilanza scivoli piano via dalle spalle, come fa la sua gente quando ha deciso che un posto è sicuro.",
		"trova un angolo in disparte e vi si sistema con la lunga pazienza della sua stirpe.",
		"si concede una pausa, con ogni senso ancora mezzo sveglio, come la sua gente riposa da diecimila anni.",
	},
	["race.nightelf.rest_enter.w08.003"] = {
		"Un posto sicuro, per ora. Ne ringrazio Elune sottovoce, come si ringrazia un ospite che non vuole cerimonie.",
		"Riposo. Per un po' la guardia la fa Elune, e io la lascio fare.",
	},
]==])

NS:RegisterContextTexts("race:nightelf", "itIT", "base_dialogues", [==[
	["race.nightelf.npcd_flightmaster_bye.w08.001"] = {
		"Buon volo. La bestia sta tranquilla con i kaldorei: dev'essere la quiete che vi portate dietro.",
		"Via, allora. Non ho mai visto una cavalcatura agitarsi sotto un elfo della notte. Qualunque cosa facciate, continuate.",
	},
	["race.nightelf.npcd_flightmaster_open.w08.001"] = {
		"Su, nel cielo aperto. La tua gente non sembra mai così felice come quando non ha niente sopra la testa.",
		"Si sale? Ho notato che la tua gente respira meglio quando la terra si allontana.",
	},
	["race.nightelf.npcd_flightmaster_route.w08.001"] = {
		"Tranquillo, e abbastanza lungo per pensare. Gli elfi della notte di solito lo passano con gli occhi sulla terra di sotto, come se la ricordassero.",
		"Calmo, quasi sempre. Gli elfi della notte guardano il suolo scorrere per tutto il viaggio, come si rilegge una vecchia lettera.",
	},
	["race.nightelf.npcd_guard_bye.w08.001"] = {
		"Va' in pace. Che Elune vegli sulla tua strada: l'ho sentito dire dalla tua gente, e mi è sembrato un buon augurio.",
		"Lo sguardo di Elune sul tuo cammino: è l'augurio che si fa la tua gente, mi dicono. Te lo faccio anch'io.",
	},
	["race.nightelf.npcd_guard_danger.w08.001"] = {
		"Il tuo popolo è paziente, e il pericolo conta sull'impazienza. Aspetta prima di infilarti in qualcosa, e ne uscirai sulle tue gambe.",
		"I guai là fuori amano la fretta. Gli elfi della notte raramente gliela concedono, ed è già mezza battaglia: continua così.",
	},
	["race.nightelf.npcd_guard_directions.w08.001"] = {
		"Voi elfi della notte vi orientate con cose che noi altri non notiamo nemmeno. Fidati di quelle: funzioneranno meglio di qualunque svolta io possa indicarti.",
		"Potrei elencarti ogni angolo, ma ne dimenticheresti metà. Gli elfi della notte ricordano una strada percorsa una volta: percorrila, ed è tua.",
		"Fa' come la tua gente nei boschi: guarda in alto, scegli qualcosa di alto e non perderlo di vista. Tornerai al posto giusto.",
	},
	["race.nightelf.npcd_guard_open.w08.001"] = {
		"Calma, non ti ho sentito arrivare. Voi elfi dovreste portare dei campanelli, per pietà di noi di guardia. Che c'è?",
		"Mi hai quasi fatto mettere mano all'arma, da quanto poco rumore fai. Di cosa hai bisogno?",
		"Non fai un fruscio, quando cammini. Buon per te, meno per i nervi di chi sta di guardia. Parla.",
	},
	["race.nightelf.npcd_innkeeper_bye.w08.001"] = {
		"Arrivederci. Mi accorgerò che sei {g:andato|andata} via solo alzando gli occhi e trovando la sedia vuota, come sempre con gli elfi della notte.",
		"Buoni sentieri. Gli elfi della notte non se ne vanno da una stanza: ne svaniscono. Mi mancherà la quiete.",
		"Va', piano come sei {g:arrivato|arrivata}. Torna quando la strada ti peserà, e l'angolo sarà pronto.",
	},
	["race.nightelf.npcd_innkeeper_news.w08.001"] = {
		"Si dice che le Sentinelle combattano ancora i taglialegna dell'Orda ad Ashenvale. Mi spiace essere io a dirlo a {g:un elfo|un'elfa} della notte.",
		"Notizie dalla strada: ad Ashenvale ancora niente pace, scuri dell'Orda sugli alberi e Sentinelle ad aspettarle. Una notizia amara per la tua gente.",
		"Si torna a parlare di Ashenvale: boscaioli dell'Orda, frecce delle Sentinelle, e nessuno che cede. Immagino tu l'abbia già sentito.",
	},
	["race.nightelf.npcd_innkeeper_open.w08.001"] = {
		"Sei {g:entrato|entrata} così piano che per poco non versavo da bere alla sedia vuota. Siediti dove è tranquillo.",
		"Eccoti. Voi elfi della notte entrate senza un rumore e ogni volta mi fa prendere un colpo. Prendi l'angolo tranquillo.",
	},
	["race.nightelf.npcd_innkeeper_open.w08.002"] = {
		"Ti metto vicino alla finestra? Gli elfi della notte vogliono sempre vedere il cielo, ovunque siedano.",
		"Posto alla finestra, immagino. Non ho mai visto un elfo della notte sedersi con le spalle all'aria aperta.",
	},
	["race.nightelf.npcd_innkeeper_rest.w08.001"] = {
		"La stanza sotto il tetto ha una finestra che si apre tutta. Voi elfi non dormite mai bene al chiuso.",
		"Ti do la stanza con la finestra grande. Ho imparato che gli elfi della notte riposano meglio con un po' d'aria aperta.",
	},
	["race.nightelf.npcd_innkeeper_sit.w08.001"] = {
		"Resta quanto vuoi. Sarai l'ospite più immobile che ho: non ho mai visto un elfo della notte agitarsi.",
		"Bene, resta. Un elfo della notte sa star seduto per ore senza muovere un dito; gli altri ospiti avrebbero da imparare.",
	},
	["race.nightelf.npcd_innkeeper_thanks.w08.001"] = {
		"Di niente. Voi elfi ringraziate come se volesse ricordarselo per un secolo. E magari lo farai davvero.",
		"Nessun disturbo. Con un elfo della notte ho sempre l'impressione che un grazie venga scritto da qualche parte e conservato.",
	},
	["race.nightelf.npcd_merchant_bye.w08.001"] = {
		"Arrivederci. Ti durerà un bel pezzo, anche se immagino che per te un bel pezzo voglia dire un'altra cosa.",
		"È fatto per durare anni; per la tua gente, immagino, è un attimo. Buon cammino.",
		"Buoni sentieri. Ti prometterei che dura una vita, ma con un elfo della notte, la vita di chi?",
	},
	["race.nightelf.npcd_merchant_news.w08.001"] = {
		"Chi arriva dall'isola dice che le barche per il continente sono piene. La tua gente si muove, a giudicare dal mio banco.",
		"Mai visti tanti elfi della notte per le strade. Qualcosa sta tirando la tua gente fuori dalla foresta, e agli affari fa bene.",
	},
	["race.nightelf.npcd_merchant_open.w08.001"] = {
		"Fai con calma. Il tuo popolo di tempo ne ha più di tanti altri, e preferisco che guardi per bene.",
		"Nessuna fretta. So che gli elfi della notte guardano a lungo prima di decidere; i miei scaffali sanno aspettare.",
	},
	["race.nightelf.npcd_merchant_open.w08.002"] = {
		"Qualcosa di fatto bene, immagino. La tua gente guarda il lavoro scadente come se le facesse male.",
		"Ti faccio vedere prima i pezzi buoni. Un elfo della notte riconosce una cucitura fatta male dall'altra parte della stanza, e ci risparmiamo un sospiro.",
	},
	["race.nightelf.npcd_merchant_thanks.w08.001"] = {
		"Prego. Il tuo popolo è sempre così cortese che comincio a badare alle mie maniere.",
		"No, grazie a te. Ogni volta che un elfo della notte mi ringrazia mi raddrizzo un po', non ci posso fare niente.",
	},
	["race.nightelf.npcd_merchant_wares.w08.001"] = {
		"Roba leggera, roba silenziosa. Ho imparato che gli elfi della notte non comprano niente che tintinni.",
		"Cuoio morbido, stoffa buona, niente che sbatacchi. Gli elfi della notte girano al largo da tutto ciò che fa rumore, e quella roba la tengo dietro.",
	},
	["race.nightelf.npcd_trainer_open.w08.001"] = {
		"Gli elfi della notte imparano piano e non dimenticano niente. Lo preferisco al veloce e distratto.",
		"Con un elfo della notte non ho mai fretta. Una lezione entra piano, come l'acqua nelle vecchie radici, ma poi resta.",
	},
]==])
