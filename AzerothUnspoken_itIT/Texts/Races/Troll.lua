-- Base texts in Italian, ADR 0063: the lines of the troll only (a rule that asks exactly this race and no class). One
-- source per pack, context "race:troll": built at login only for a character of this race, let go otherwise (LANG-2).
-- The rules are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("race:troll", "itIT", "base_combat", [==[
	["battle.troll.01"] = {
		"I Loa guardano. Facciamogli vedere qualcosa di bello.",
		"Ehi, Loa! Guardate qua: adesso viene il bello.",
	},
	["victory.troll.01"] = {
		"Tutto qui? Non c'è mai stata partita. Davvero.",
		"Facile. Troppo facile. Adesso mi annoio.",
	},
	["race.troll.battle.001"] = {
		"Darkspear! Vieni a vedere perché ci chiamano così!",
		"I Darkspear non scappano. Balliamo!",
		"Zanne in fuori, occhi su di te. Hai scelto il troll sbagliato, oggi.",
	},
	["race.troll.battle.002"] = {
		"Colpiscimi forte quanto vuoi. Io guarisco più in fretta di quanto tu ti stanchi.",
		"Avanti, tagliami. La ferita si richiude prima che tu abbia finito di sorridere.",
		"Credi di sfiancare un troll? Ci hanno provato in tanti. Guardami: sono ancora qui.",
	},
	["race.troll.battle.003"] = {
		"si accuccia, le lunghe braccia sciolte, come facevano un tempo i cacciatori di teste in agguato nella giungla.",
		"scopre le zanne e sibila qualche parola nell'antica lingua dei troll.",
		"ondeggia piano da un piede all'altro, come chi ha imparato a combattere sulla sabbia bagnata.",
	},
	["race.troll.lowhp.001"] = {
		"Aspetta, aspetta. Dammi un respiro, che ricresce tutto.",
		"Sanguino parecchio. Per fortuna noi troll di sangue ne abbiamo in abbondanza.",
	},
	["race.troll.lowhp.002"] = {
		"Non adesso, spiriti. Devo ancora troppo ai Loa per presentarmi da loro adesso.",
		"I tamburi nelle orecchie... no. Non sono ancora i miei tamburi. In piedi.",
	},
	["race.troll.threat.001"] = {
		"Continua pure a parlare. Conosco una fattura che ti farà gracidare come una rana per una settimana.",
		"Ho la memoria lunga e le braccia ancora più lunghe. Vattene.",
	},
	["race.troll.victory.001"] = {
		"Questa finisce nel racconto. Con qualche miglioria.",
		"Ah! I Loa hanno riso, a questa. Li ho sentiti.",
		"Niente male. Gli darei un sei, forse un sette per la caduta.",
	},
	["race.troll.victory.002"] = {
		"Lo spirito ora è libero. Va', trova la tua strada. E non venire a cercare me.",
		"I vecchi dicono che lo spirito resta per un po' vicino al corpo. Io non mi trattengo mai abbastanza per scoprirlo.",
		"Morto e andato. Dico una parolina perché se ne vada dalla parte giusta.",
	},
	["race.troll.victory.003"] = {
		"Così fanno i Darkspear. Ricordatelo, se ti resta ancora qualcosa da ricordare.",
		"Un altro per i Darkspear. Chi è il prossimo?",
	},
	["race.troll.battle.w09.001"] = {
		"Per i Darkspear! Vieni a scoprire a cosa servono le braccia lunghe!",
		"Hai messo piede a portata di un troll. Passo sbagliato.",
		"Il popolo di Sen'jin non arretra. Fatti avanti, allora!",
	},
	["race.troll.battle.w09.002"] = {
		"Ah! Finalmente qualcosa da fare con le mani.",
		"Bene, bene. Cominciavo ad annoiarmi, e un troll annoiato è peggiore compagnia di uno arrabbiato.",
		"Vieni, balla con me. Conduco io.",
	},
	["race.troll.battle.w09.003"] = {
		"Respira piano. La prima mossa lasciala all'altro: nella giungla, chi caccia aspetta sempre.",
		"Calma. La rabbia fa rumore, e nella giungla chi fa rumore viene mangiato.",
	},
	["race.troll.battle.w09.004"] = {
		"scopre le zanne e lancia un grido di guerra acuto e vibrante, che arriva lontano.",
		"si distende in tutta la sua altezza da battaglia, le lunghe membra sciolte e pronte, gli occhi ridotti a fessure.",
		"fa ruotare le spalle una volta e sorride, come sorride un troll quando l'attesa è finalmente finita.",
	},
	["race.troll.battle.w09.005"] = {
		"Darkspear! Testa alta, zanne in fuori!",
		"Per Sen'jin, e per Vol'jin dopo di lui!",
		"Darkspear! Facciamo vedere come combatte la tribù di Vol'jin!",
	},
	["race.troll.battle.w09.006"] = {
		"Hai attaccato briga con un troll. Qualcuno avrebbe dovuto avvertirti.",
		"Un troll ha un sacco di braccia e di gambe. Non le vedrai arrivare tutte.",
		"Con braccia lunghe così, pensavi di stare fuori portata? Ripensaci.",
	},
	["race.troll.battle.w09.007"] = {
		"Loa, non vi chiedo aiuto. Guardate e basta, e ricordatevi chi era.",
		"Spiriti del mio popolo, tenetemi d'occhio. Se cado, che almeno valga un racconto.",
		"Una parolina svelta ai loa prima del primo colpo. A loro piace essere interpellati per primi.",
	},
	["race.troll.battle.w09.008"] = {
		"D'accordo, chiudiamo in fretta. Il pesce non si cuoce da solo.",
		"Calma. Niente fretta. Ho tutto il giorno e braccia lunghissime.",
	},
	["race.troll.battle.w09.009"] = {
		"mormora a mezza bocca una rapida parola di protezione, più per abitudine che per mojo, e si fa avanti.",
		"sputa una volta di lato, come per dire alla sfortuna di aspettare il suo turno, e avanza.",
	},
	["race.troll.battle.w09.010"] = {
		"Scegliti un posto dove cadere. Ti aiuto io ad arrivarci.",
		"I troll della giungla di Stranglethorn fanno più paura di te, e nemmeno loro mi spaventano.",
		"Avvicinati. Ti prometto che sarà una cosa rapida.",
	},
	["race.troll.battle.w09.011"] = {
		"Eccolo, quel calore sotto la pelle. I troll sono fatti per questo, dicono gli stregoni vudù. Lascialo salire, ma tieni le redini.",
		"Il sangue corre veloce e caldo. Bene. Veloce e caldo, ma non stupido.",
	},
	["race.troll.battle.w09.012"] = {
		"A dirla tutta, speravo che cominciassi tu.",
		"Ah, cerchi guai? I guai sono il mio piatto preferito.",
		"Finalmente! Pensavo che sarebbe passata tutta la giornata senza un po' di divertimento.",
	},
	["race.troll.battle.w09.013"] = {
		"I Darkspear stanno con l'Orda. Questo vuol dire che io sto proprio qui.",
		"Gli orchi di Thrall hanno dato una via d'uscita al mio popolo. Ogni battaglia che affronto, la affronto per questo.",
		"Per l'Orda che ci ha accolti! Avanti!",
	},
	["race.troll.battle.w09.014"] = {
		"si sporge in avanti sulle lunghe gambe, flessuoso come una canna nel vento, poi si fa immobile.",
		"flette le lunghe dita una alla volta, senza mai staccare gli occhi dal pericolo.",
	},
	["race.troll.battle.w09.015"] = {
		"Ridi. Il mio popolo ride quando va a combattere: turba chi sta dall'altra parte, e tiene la paura fuori dalla mia.",
		"Un sorriso prima del primo colpo. Gli stregoni vudù dicono che gli spiriti preferiscono chi ride.",
		"Prima sorridi, poi colpisci. Ai Darkspear piace così, e manda tutti in confusione.",
	},
	["race.troll.battle.w09.016"] = {
		"Va bene. L'hai voluto tu, non io.",
		"Dovevi tirare dritto. Ormai è tardi.",
		"D'accordo. Sbrighiamoci: ho altri posti dove andare.",
	},
	["race.troll.battle.w09.017"] = {
		"Ogni battaglia potrebbe essere quella. I loa sanno quale. Io preferisco non saperlo.",
		"Un tamburo, chissà dove, conta le mie battaglie. Questo non è l'ultimo colpo.",
	},
	["race.troll.battle.w09.018"] = {
		"Il mare di Sen'jin picchia più forte di te, e noi ci andiamo comunque a pescare ogni giorno.",
		"Le onde cercano di rovesciare i troll da prima che tu nascessi. Avanti, provaci.",
	},
	["race.troll.lowhp.w09.001"] = {
		"Ahi. D'accordo, questa l'ho sentita.",
		"Ah... c'è un bel po' di me per terra. Ricrescerà. Probabilmente.",
		"Non ho ancora finito. Ci manca poco, ma i troll sono negati ad arrendersi.",
	},
	["race.troll.lowhp.w09.002"] = {
		"I loa sono vicini. Li sento chinarsi su di me. Non ancora. Non ancora.",
		"Freddo ai margini. Gli spiriti aspettano in fondo a una lunga spiaggia, e oggi quella spiaggia non la percorro.",
	},
	["race.troll.lowhp.w09.003"] = {
		"Resisti. Dai un attimo alla carne e farà quello che fa la carne dei troll. Resisti e basta.",
		"Ogni respiro compra un po' di guarigione in più. Continua a respirare. Continua a comprare.",
	},
	["race.troll.lowhp.w09.004"] = {
		"barcolla, una lunga mano premuta sulla ferita, e in qualche modo sorride ancora.",
		"cade su un ginocchio, poi si rialza spingendo sulle lunghe gambe, zanne scoperte contro il dolore.",
		"ondeggia paurosamente, sanguinando senza ritegno, e pianta i piedi come se il terreno {g:gli|le} dovesse qualcosa.",
	},
	["race.troll.lowhp.w09.005"] = {
		"Adesso l'hai fatta grossa. Un troll ferito è il peggior tipo di troll!",
		"Credi che io sia {g:finito|finita}? È adesso che i troll diventano pericolosi!",
		"Fammi sanguinare, certo. Poi guarda cosa fa il sangue al mio carattere!",
	},
	["race.troll.lowhp.w09.006"] = {
		"Sen'jin non è scappato davanti alla sua fine, dicono gli anziani. Ma non è nemmeno andato a cercarla. Togliti di qui.",
		"Spiriti, se state contando, contate piano.",
		"Non su questa terra, loa. Chiedetemelo di nuovo in un posto più bello.",
	},
	["race.troll.lowhp.w09.007"] = {
		"Questo ha fatto male. Rifallo e vedi cosa succede.",
		"D'accordo, mi hai cavato un po' di sangue. Vuoi anche una ciotola?",
	},
	["race.troll.threat.w09.001"] = {
		"Occhio. I troll ridono fino al momento in cui smettono di ridere.",
		"Vattene adesso, finché sorrido ancora.",
		"Conosco uno stregone vudù che farebbe carte false per una testa rimpicciolita nuova. Continua pure.",
	},
	["race.troll.threat.w09.002"] = {
		"I Darkspear sono sopravvissuti a peggio di te. Indietro.",
		"Guarda queste zanne. Ora ripensaci.",
		"Un altro passo e conosci il troll con cui gli anziani spaventano i bambini.",
	},
	["race.troll.victory.w09.001"] = {
		"Ed ecco come si fa. Qualcuno prende appunti?",
		"Ah! Non mi è servito nemmeno il secondo fiato.",
		"Il prossimo! Ah. Non c'è un prossimo. Peccato.",
	},
	["race.troll.victory.w09.002"] = {
		"I loa possono prenderselo. Spero che lo trattino con più gentilezza di me.",
		"Finita. Non ci dico niente sopra. Gli spiriti non hanno bisogno delle mie parole per trovare la strada.",
		"Riposa, adesso. Qualunque spirito avessi, la lotta non lo trattiene più.",
	},
	["race.troll.victory.w09.003"] = {
		"fa una piroetta su un tallone, le lunghe braccia spalancate, e lancia una risata squillante.",
		"si pulisce le mani e rivolge a chi è caduto un inchino scanzonato.",
		"getta indietro la testa e ride, le zanne che luccicano.",
	},
	["race.troll.victory.w09.004"] = {
		"Vittoria dei Darkspear! Qualcuno se lo scriva!",
		"Un'altra per la tribù. Vol'jin ci farebbe un bel sorriso.",
		"Per il popolo di Sen'jin! Così chiudiamo i conti.",
	},
	["race.troll.victory.w09.005"] = {
		"Finita. Qualunque cosa mi abbia tolto, sta già tornando, piano piano.",
		"Fatto. Il corpo ronza un po', come quando è impegnato a ripararsi.",
	},
	["race.troll.victory.w09.006"] = {
		"Dovevi prendertela con qualcuno più basso.",
		"Lezione imparata, spero. Peccato che non potrai metterla in pratica.",
		"Dovevi restartene a casa. Ovunque sia la casa di una cosa come te.",
	},
	["race.troll.victory.w09.007"] = {
		"Un bel combattimento. I cacciatori della giungla ringraziano la preda. Non so se questa conti come preda, ma grazie lo stesso.",
		"I cacciatori del mio popolo ringraziano ciò che uccidono. Un'abitudine da tenere, ovunque si combatta.",
	},
	["race.troll.victory.w09.008"] = {
		"Combattere mette fame a un troll. Vincere gliene mette ancora di più.",
		"E questa è fatta. Qualcuno ha un pesce? Lo scambio con un racconto.",
		"Bel lavoro. Ora, dove lo trova un troll un fuoco e qualcosa da metterci sopra?",
	},
	["race.troll.victory.w09.009"] = {
		"Il sangue canta ancora. Gli ci vuole un momento per capire che non è rimasto nessuno da combattere.",
		"Calma, calma. È finita. La parte selvaggia di me ci mette sempre di più a sentirlo.",
	},
	["race.troll.victory.w09.010"] = {
		"si accovaccia per un momento accanto a chi è caduto e mormora una parola troppo bassa per essere udita, poi si rialza.",
		"traccia un piccolo segno per terra con un dito, poi lo cancella col tallone.",
	},
	["race.troll.victory.w09.011"] = {
		"I Darkspear mantengono le promesse fatte all'Orda. Questa era una di quelle.",
		"Thrall può stare tranquillo. Be'. Un po' più tranquillo.",
		"Un altro debito con l'Orda di Thrall saldato fino all'ultimo.",
	},
	["race.troll.victory.w09.012"] = {
		"L'impero Gurubashi combatteva per il sangue e per Hakkar. Io combatto per poter tornare a casa a mangiare. Le mie ragioni mi piacciono di più.",
		"I miei antenati avrebbero preso un trofeo. Io prendo fiato e vado avanti. I tempi cambiano, anche per i troll.",
	},
	["race.troll.victory.w09.013"] = {
		"Dovevi muoverti più in fretta.",
		"Hai combattuto bene. Non abbastanza, ma bene.",
		"Bel tentativo. Davvero. Non scherzo.",
	},
	["race.troll.victory.w09.014"] = {
		"Ho imparato qualcosa. Soprattutto su dove non mettermi.",
		"Ogni battaglia affila la prossima. Un troll che smette di imparare finisce come trofeo sulla parete di qualcuno.",
		"Questo mi ha insegnato qualcosa. Gli renderò l'onore di ricordarmelo.",
	},
	["race.troll.victory.w09.015"] = {
		"Un graffio. Guarda bene: già sparito.",
		"Mi hai lasciato un segno. Dagli un minuto e non avrai lasciato nemmeno quello.",
	},
]==])

NS:RegisterContextTexts("race:troll", "itIT", "base_spells", [==[
	["race.troll.attack.001"] = {
		"Dalle isole, con affetto!",
		"Tieni, un regalino dei Darkspear!",
		"Al volo!",
	},
	["race.troll.buff.001"] = {
		"Prendi un po' della fortuna dei Loa. Restituiscila quando hai finito.",
		"Tieni. Un amuleto senza laccio. Portalo bene.",
	},
	["race.troll.heal.001"] = {
		"Non muoverti. Noi troll guariamo in fretta: tu dovrai prenderne un po' in prestito.",
		"Ecco. Non è come il sangue di troll, ma si chiude.",
	},
	["race.troll.heal.w06.001"] = {
		"Non muoverti, mon. Ai loa non piacciono i pazienti che si dimenano.",
		"Resta giù un respiro. Tra poco sarai di nuovo in piedi a sorridere.",
	},
	["race.troll.heal.w06.002"] = {
		"Fascialo stretto e non pensarci più. La carne di troll sa cosa fare da lì in poi.",
		"Un po' di stoffa per tenere fuori lo sporco. Il lavoro vero lo fa la rigenerazione.",
	},
	["race.troll.buff.w07.001"] = {
		"Ai loa piacciono i troll che si fanno trovare preparati. Non deludiamoli, mon.",
		"Tutto a posto, e col sorriso. Oggi i loa non avranno niente da ridire, mon.",
	},
	["race.troll.heal.w07.001"] = {
		"Gli stregoni di Sen'jin dicono che una ferita è un ospite: non dargli niente da mangiare e se ne va presto.",
		"Vecchia saggezza dei Darkspear, mon: non dare retta a una ferita, e quella si annoia e se ne va.",
	},
	["race.troll.attack.w09.001"] = {
		"Da Sen'jin, zanne comprese!",
		"Prendi questo, e portatelo a casa!",
		"Braccia lunghe, pazienza corta!",
	},
	["race.troll.attack.w09.002"] = {
		"mette tutto nell'attacco, zanne scoperte, con un sibilo secco.",
		"si lascia sfuggire una breve risatina quando va a segno.",
		"sorride a tutta bocca quando colpisce, zanne in avanti.",
	},
	["race.troll.attack.w09.003"] = {
		"Colpisci dove è morbido. La giungla ce l'ha insegnato prima che chiunque ci insegnasse altro.",
		"Rapidità e precisione. La pazienza del cacciatore, poi tutto in un colpo.",
		"Aspetta... adesso. Come quando si caccia nell'erba alta.",
	},
	["race.troll.attack.w09.004"] = {
		"Prova un po' questa!",
		"Ne vuoi un'altra? Ne ho in abbondanza.",
	},
	["race.troll.buff.w09.001"] = {
		"Un formicolio lungo le ossa lunghe, poi silenzio. {g:Pronto|Pronta}.",
		"{g:Preparato|Preparata}. Nella giungla il cacciatore si prepara prima della caccia, mai durante.",
		"Ci siamo. Adesso qualunque cosa arrivi mi troverà {g:sveglio|sveglia} e sorridente.",
	},
	["race.troll.buff.w09.002"] = {
		"Ecco. Ora sono un troll con un piano. Cosa rara.",
		"Tutto a posto, e sono molto {g:soddisfatto|soddisfatta} di me.",
		"Bene. Adesso sono {g:pronto|pronta} per i guai, e i guai farebbero meglio a esserlo per me.",
	},
	["race.troll.buff.w09.003"] = {
		"scuote le lunghe braccia una alla volta, sciolte e pronte per la strada.",
		"si batte due volte una zanna con la punta del dito, una piccola abitudine prima di rimettersi in cammino.",
	},
	["race.troll.buff.w09.004"] = {
		"Tieni, {target}. Un pensierino per affrontare quello che arriva.",
		"Porta questo con te. La strada è più gentile con chi ha qualcosa in più.",
		"Ecco. Va', e torna con braccia e gambe tutte al loro posto.",
	},
	["race.troll.buff.w09.005"] = {
		"Fatto. I Darkspear dividono quello che hanno, e io ho questo.",
		"Questo reggerà per un po'. Un piccolo dono, e un troll i doni li fa volentieri.",
		"Condiviso. A Sen'jin nessuno mangia per conto suo, e nessuno parte senza essersi preparato.",
	},
	["race.troll.heal.w09.001"] = {
		"Si sta chiudendo. La carne dei troll non ha mai avuto bisogno di molti incoraggiamenti: solo di un momento.",
		"Ecco. La pelle si tira, si ricuce, dimentica. Vorrei che l'orgoglio guarisse altrettanto in fretta.",
		"Si rimargina. I troll guariscono come la giungla si richiude su un sentiero: in fretta, e senza chiedere permesso.",
	},
	["race.troll.heal.w09.002"] = {
		"Meglio. Sarei {g:guarito|guarita} comunque, ma oggi ho fretta.",
		"Come {g:nuovo|nuova}. Be', come ieri, e ieri andava benissimo.",
	},
	["race.troll.heal.w09.003"] = {
		"Che sbadataggine. Un raptor che sanguina così finisce mangiato dal raptor successivo. Impara, troll.",
		"Questa me la sono cercata. La giungla non perdona due volte, dicono i cacciatori.",
	},
	["race.troll.heal.w09.004"] = {
		"In piedi e {g:pronto|pronta}. Chiunque sia stato, torno a prenderlo.",
		"Rattoppo fatto. Qualunque cosa arrivi adesso, troverà un troll tutto intero.",
		"Di nuovo in piedi. Gambe lunghe, memoria corta per il dolore.",
	},
	["race.troll.heal.w09.005"] = {
		"passa un lungo pollice sulla ferita che si chiude e approva con un grugnito.",
		"flette le lunghe dita e guarda la pelle lacerata richiudersi da sola.",
		"fa ruotare una spalla, poi l'altra, saggiando la carne rimessa a posto con blando interesse.",
	},
	["race.troll.heal.w09.006"] = {
		"Va meglio. Ringrazio gli spiriti per un corpo così testardo, anche se direbbero che lo faccio esercitare troppo.",
		"Gli stregoni vudù dicono che il sangue dei troll ricorda la giungla. In questo momento si ricorda come si chiude una ferita.",
	},
	["race.troll.heal.w09.007"] = {
		"Una benda su un troll è più che altro un ornamento. Però tiene lontane le mosche mentre la pelle si dà da fare.",
		"Braccia lunghe vogliono bende lunghe, e io resto sempre senza all'altezza del gomito.",
	},
	["race.troll.heal.w09.008"] = {
		"Sa di acqua di palude e di monete vecchie. Però funziona.",
		"Giù in un sorso. Gli intrugli degli stregoni vudù hanno un sapore peggiore, e fanno meno effetto.",
	},
	["race.troll.heal.w09.009"] = {
		"I troll non tengono quasi cicatrici. A volte vorrei che le tenessimo: qualche segno mi ricorderebbe di stare {g:attento|attenta}.",
		"Domani la ferita sarà sparita, e con lei la lezione. È questo il guaio di guarire in fretta.",
		"Già richiusa. La carne dei troll ha la memoria corta; io cerco di averne una più lunga al posto suo.",
	},
	["race.troll.heal.w09.010"] = {
		"Basta storie. È chiusa. Andiamo.",
		"Reggerà. I troll non stanno lì a coccolarsi i graffi.",
	},
	["race.troll.heal.w09.011"] = {
		"Piano, {target}. Gli spiriti ascoltano: lasciali lavorare.",
		"Non muoverti un momento. Si aggiusta prima se smetti di dimenarti.",
		"Respira. Qualunque spirito stia ascoltando, in questo momento è dalla tua parte.",
	},
	["race.troll.heal.w09.012"] = {
		"Ecco. Tu non guarisci come un troll, quindi alla guarigione ci penso io per tutti e due.",
		"Tutto a posto. La prossima volta prova ad abbassarti: abbassarsi costa meno di me.",
		"Rattoppo fatto, {target}. Vai, e tieni la testa più bassa.",
	},
	["race.troll.heal.w09.013"] = {
		"mormora piano su chi è ferito, le lunghe dita aperte, ondeggiando appena mentre la cura fa presa.",
		"canticchia sottovoce un motivo ondeggiante dei Darkspear mentre la ferita si richiude.",
		"schiocca la lingua contro una zanna, {g:concentrato|concentrata}, mentre il colore torna sul viso di chi era ferito.",
	},
	["race.troll.heal.w09.014"] = {
		"I troll guariscono da soli; quasi tutti gli altri no. Prestare un po' di quello che ha il mio popolo mi sembra giusto.",
		"La ferita di qualcun altro che si chiude sotto le mie mani. È più bello che chiudere la mia.",
	},
	["race.troll.heal.w09.015"] = {
		"I loa, la Luce, gli spiriti: non chiedo chi abbia risposto. Li ringrazio tutti e basta.",
		"Qualunque spirito ascolti, ha ascoltato. Più tardi gli lascerò qualcosa accanto al fuoco.",
	},
	["race.troll.heal.w09.016"] = {
		"Su, {target}. Nessuno cade finché c'è un guaritore Darkspear a guardare.",
		"Tu combatti, io ricucio. Questo è il patto.",
	},
	["race.troll.heal.w09.017"] = {
		"Smettila di sanguinarmi sui piedi. Ecco. Meglio.",
		"Vivrai. Cerca di non farmene pentire.",
		"Smettila di contorcerti. Sono {g:bravo|brava}, ma non fino a questo punto.",
	},
	["race.troll.heal.w09.018"] = {
		"Così fragili, quelli che non ricrescono. Li tengo insieme come meglio posso.",
		"Ogni cura che do è un piccolo litigio con la morte. Questo l'ho vinto io.",
	},
	["race.troll.heal.w09.019"] = {
		"si china su chi è ferito e soffia piano sulla ferita, un gesto che sembra più antico di qualunque incantesimo.",
		"apre le mani e pronuncia qualche parola cantilenante nella lingua dei troll, con voce ferma e senza fretta.",
	},
	["race.troll.heal.w09.020"] = {
		"Resta con me, {target}. Gli occhi quassù: la ferita se la cava anche senza che tu la guardi.",
		"Ecco fatto. Ti ho rimesso insieme. Più o meno.",
	},
	["race.troll.rezother.w09.001"] = {
		"Torna indietro. I loa possono aspettarti ancora un po'.",
		"Su, in piedi. Gli spiriti non erano pronti per te, e io nemmeno.",
		"Non è la tua ora. Ho chiesto con gentilezza, e gli spiriti hanno acconsentito.",
	},
	["race.troll.rezother.w09.002"] = {
		"Gli stregoni vudù dicono che i morti percorrono una lunga spiaggia prima di andarsene. Io ho appena richiamato qualcuno indietro da lì.",
		"Uno spirito si è voltato sulla sua strada ed è tornato. Sembra sempre un piccolo prodigio, e un debito.",
		"Di ritorno dagli spiriti. Respira piano. Il mondo è rumoroso, dopo il silenzio.",
	},
	["race.troll.travel.w09.001"] = {
		"Un giro della pietra e la strada si ripiega alle mie spalle. Gli stregoni direbbero che mi portano gli spiriti. Io ringrazio chiunque sia.",
		"La pietra mi ronza nel palmo. Magia delle scorciatoie. Probabilmente i loa ridono, a vedere un troll che salta una settimana di cammino.",
		"Chiudi il pugno, pensa al focolare, e il mondo si sbava come pittura fresca. La mia gente ha attraversato un mare su barche stipate; io attraverso un continente in un respiro.",
	},
]==])

NS:RegisterContextTexts("race:troll", "itIT", "base_life", [==[
	["death.troll.01"] = {
		"Ehi... i Loa mi devono un favore...",
		"Nessuno tocchi la mia roba... torno subito, eh...",
	},
	["race.troll.levelup.w09.001"] = {
		"Più forte. Come una barriera di corallo: non la vedi crescere, e poi è lì.",
		"Un po' più troll di ieri. Gli stregoni vudù dicono che continuiamo a crescere finché continuiamo a imparare.",
	},
	["race.troll.levelup.w09.002"] = {
		"Ah! Lo senti? I loa hanno appena battuto i tamburi un po' più forte.",
		"Più forza, più velocità, e anche le zanne stanno benissimo.",
		"Attento, mondo. Questo troll è appena cresciuto, dentro.",
	},
]==])

NS:RegisterContextTexts("race:troll", "itIT", "base_exploration", [==[
	["zone.jungle.02"] = {
		"Senti i tamburi? La giungla si ricorda di noi.",
		"Terra bagnata e frutta troppo matura. Questo è l'odore di casa.",
	},
	["muse.troll.01"] = {
		"I Loa sono capricciosi. Come il mare. Come il cuore. Come me.",
		"Una piuma, una perlina, una goccia di rum per gli spiriti. Così si viaggia tranquilli.",
	},
	["race.troll.muse.001"] = {
		"Le Echo Isles sono lì, oltre l'acqua, a un passo da Sen'jin: abbastanza vicine da vederle. È questo il peggio: abbastanza vicine da vederle.",
		"So il nome di ogni insenatura delle isole che abbiamo perso. Ripeterli le tiene un poco nostre, finché non ce le riprenderemo.",
		"Le nostre isole sono ancora là in mezzo al mare, piene delle voci sbagliate. Vol'jin dice pazienza. Ci sto provando.",
	},
	["race.troll.muse.002"] = {
		"Noi troll ricresciamo quello che perdiamo. Quasi sempre. Non metterti a provarlo sulle mie orecchie.",
		"Ferisci un troll e la ferita si chiude. Offendilo, e quella resta aperta a lungo, molto a lungo.",
	},
	["race.troll.muse.003"] = {
		"Ai Loa non piacciono le preghiere dette di corsa. Meglio una piccola offerta fatta con calma che una grande lanciata alle spalle.",
		"I vecchi troll tengono una ciotolina per i Loa accanto a ogni fuoco. Quando mi accampo, mi sorprendo a cercare qualcosa da metterci dentro.",
		"Un Loa si ricorda chi lo ha nutrito e chi se n'è dimenticato. Io cerco di restare dalla parte giusta di quella memoria.",
	},
	["race.troll.muse.004"] = {
		"Gli stregoni me l'hanno insegnato presto: ogni amuleto ha un prezzo, e il prezzo non c'è mai scritto sopra.",
		"Il voodoo non è un gioco da bambini. È un patto, e dall'altra parte del patto c'è sempre qualcuno che ascolta.",
		"Ogni amuleto della mia gente è mezza promessa. I Loa mantengono la loro metà; a noi conviene mantenere la nostra.",
	},
	["race.troll.muse.005"] = {
		"Un tempo la nostra gente innalzava nella giungla città di pietra che facevano sembrare piccola ogni altra razza. Ricordatelo, quando ci guardano storto.",
		"Gli imperi dei troll sono più antichi dei regni degli uomini. A volte ce ne dimentichiamo noi. Gli altri, sempre.",
		"Prima che gli umani avessero un solo muro, i troll avevano già i templi. Non mi vanto. Tengo solo i conti in ordine.",
	},
	["race.troll.muse.006"] = {
		"Sen'jin vide per noi la via d'uscita dal buio, e non visse abbastanza per percorrerla. Abbiamo dato il suo nome al villaggio. Non basta, ma è qualcosa.",
		"Il nostro vecchio capo morì sulla via della terra nuova. Ogni fuoco del villaggio di Sen'jin brucia un poco nel suo nome.",
	},
	["race.troll.muse.007"] = {
		"Troppo freddo, troppo secco, troppi muri. Fuori dalla giungla c'è sempre qualcosa che non va.",
		"Sai cosa manca a questo mondo? Più amache. E meno gente che mi dice di alzarmi.",
		"Una volta ho provato a dormire in un letto. Troppo piatto. Datemi un'amaca e un filo d'aria.",
	},
	["race.troll.muse.008"] = {
		"fa rotolare tra le dita un piccolo osso intagliato, vecchia abitudine delle isole, e poi lo rimette via.",
		"tocca le perline al collo una per una, muovendo le labbra, come se contasse debiti dovuti in un altro mondo.",
		"si accovaccia sui talloni alla maniera dei troll e studia il terreno, le zanne sollevate, in ascolto di qualcosa.",
	},
	["race.troll.muse.009"] = {
		"Thrall ci ha tirato fuori dal mare quando non avevamo niente. Vol'jin onora quel debito, e io con lui.",
		"I Darkspear devono una vita all'Orda. La paghiamo volentieri, e intanto restiamo Darkspear.",
	},
	["race.troll.muse.010"] = {
		"Certe mattine mi sveglio cercando con l'orecchio i pappagalli e la risacca. Poi ricordo dove sono, e ascolto quello che c'è.",
		"La giungla aveva mille rumori, tutti insieme. I posti silenziosi mi fanno venire il prurito. Troppo spazio per pensare.",
	},
	["race.troll.muse.011"] = {
		"Noi troll stiamo dritti quando ci va. Quasi sempre non ci va.",
		"{g:Curvo|Curva}? Tengo da parte la mia altezza per le grandi occasioni.",
	},
	["race.troll.muse.012"] = {
		"Zalazane siede sulle nostre isole e gioca a fare il re con le menti della nostra gente. Un giorno voglio stare su quella sabbia e vederlo pagare.",
		"Uno stregone della nostra stessa tribù ha fatto della nostra gente dei burattini. È una ferita più profonda di qualunque lancia.",
	},
	["race.troll.subzone_enter.001"] = {
		"{subzone}. Mh. Non vale le isole, ma niente le vale.",
		"{subzone}. Vediamo cosa pensano di me gli spiriti di questo posto.",
		"{subzone}. Lascerò una perlina in qualche angolo, così il posto saprà che è passato un Darkspear.",
	},
	["race.troll.landmark.w02.01"] = {
		"{landmark}. Lascio qualcosina all'ingresso per gli spiriti del posto. Non costa niente, e risparmia guai.",
		"{landmark}. Ogni posto con un nome ha uno spirito che risponde a quel nome. Lo saluto piano: una parola gentile non ha mai fatto male a nessuno.",
	},
	["race.troll.subzone_enter.w02.01"] = {
		"{subzone}. Orecchie aperte. Ogni posto ha i suoi spiriti, e tutti vogliono sapere chi sta entrando.",
		"{subzone}. Entrando canticchio un po'. Agli spiriti piace più una canzone di uno sconosciuto che si intrufola.",
	},
	["race.troll.landmark.w09.001"] = {
		"{landmark}. Cerco dove la gente di qui tiene il fuoco e i guai. Di solito è lo stesso posto.",
		"{landmark}. Ogni posto con un nome ha qualcuno che lo comanda e qualcuno che non lo sopporta. Un troll li trova tutti e due prima di disfare il bagaglio.",
		"{landmark}. Qui intorno il nome è sulla bocca di tutti. Io capirò cosa significa dall'odore del posto, come fanno i troll.",
	},
	["race.troll.landmark.w09.002"] = {
		"solleva il mento verso {landmark}, le narici dilatate, leggendo il posto con l'olfatto prima che con la vista.",
		"si ferma poco prima di {landmark} e si appoggia al nulla, con quella disinvoltura ingobbita dei troll, studiandolo da sotto le sopracciglia folte.",
		"si avvicina a {landmark} con un passo lento e dondolante, le zanne inclinate, prendendo le misure del posto senza dire una parola.",
	},
	["race.troll.muse.w09.001"] = {
		"A Sen'jin la risacca non smette mai di parlare. Altrove mi sorprendo a riempire il silenzio con quella che ricordo.",
		"Il villaggio di Sen'jin sta proprio sull'acqua, e le onde chiacchierano contro le capanne tutto il giorno. Nell'entroterra il mondo sembra lasciato a metà.",
		"Un Darkspear cresce con il mare in un orecchio. Lontano dalla costa, quell'orecchio continua a cercarlo lo stesso.",
	},
	["race.troll.muse.w09.002"] = {
		"Gli anziani dicono che tanto tempo fa i Gurubashi cacciarono i Darkspear da Stranglethorn. Ogni rovina troll che incontro laggiù, mi chiedo chi l'abbia costruita.",
		"Stranglethorn era nostra prima di essere di chiunque altro, raccontano gli anziani, finché le altre tribù non ci spinsero verso il mare. Nella giungla i rancori mettono radici lunghe.",
		"La nostra tribù lasciò la giungla con nient'altro che lance e un rancore, a sentire gli anziani. Le lance le portiamo ancora. Il rancore lo teniamo al sicuro.",
	},
	["race.troll.muse.w09.003"] = {
		"Attento alle zanne quando ti avvicini. Non sanno di essere maleducate.",
		"Le zanne sono più che altro scena. Più che altro. Stammi un passo indietro e non lo scopriremo mai.",
		"Sfioro una tenda e quella ne esce bucata. Le zanne non hanno la minima educazione.",
	},
	["race.troll.muse.w09.004"] = {
		"La carne dei troll non ha pazienza. Chiude un taglio prima che io abbia finito di arrabbiarmi.",
		"Gli altri si curano un graffio per giorni. Su un troll, prima di sera, è già una riga chiara, e poi più niente.",
		"I guaritori delle altre razze guardano la pelle dei troll con invidia sincera. Si ricuce da sola mentre loro infilano ancora l'ago.",
	},
	["race.troll.muse.w09.005"] = {
		"I loa non sono buoni e non sono crudeli. Sono orgogliosi e affamati, e ricordano chi ha portato loro rispetto.",
		"Nessun troll che conosca chiede amore ai loa. Si chiede di essere ascoltati, e ci si ritiene fortunati se succede.",
		"Gli spiriti che onora la mia gente non sono pastori gentili. Somigliano a grandi bestie nel cuore della giungla: se le tratti bene ti lasciano passare, a volte ti camminano accanto.",
	},
	["race.troll.muse.w09.006"] = {
		"passa il pollice lungo la curva di una zanna, accigliandosi per una scheggiatura nell'avorio.",
		"piega le lunghe dita una dopo l'altra, facendo schioccare ogni nocca con pigra cura.",
		"fa ruotare le spalle, poi le lascia ricadere nella comoda postura ingobbita dei troll.",
	},
	["race.troll.muse.w09.007"] = {
		"Pesce sul fuoco, un pizzico di sale, un filo di fumo. Ogni troll sa che è il miglior pasto del mondo, checché ne dicano i cuochi di città.",
		"Dammi un pesce appena uscito dall'acqua e un bastone per arrostirlo. Le città hanno cucine e salse; non ho mai capito a che servano.",
		"Il Durotar ti sfama con scorpidi e pane duro. Giù sulla costa, a Sen'jin, ti danno pesce, e un troll lo sente al palato quale terra ci vuole bene.",
	},
	["race.troll.muse.w09.008"] = {
		"Gli orchi non erano tenuti ad accoglierci. Avevano i loro guai e una terra nuova da conquistare. Ci hanno fatto posto lo stesso, e un Darkspear non dimentica chi gli fa posto.",
		"La gente di Thrall è cupa, rumorosa e testarda. E mantiene la parola. Un troll per questo perdona parecchio.",
		"Un orco ride più o meno una volta a stagione; un troll più o meno a ogni respiro. Da qualche via di mezzo tra i due, l'Orda manda avanti i suoi affari.",
	},
	["race.troll.muse.w09.009"] = {
		"Orgrimmar ha lasciato ai troll un angolo tutto loro, la Valley of Spirits. Fumo, tamburi e stregoni che mercanteggiano sulle ossa: il posto più simile a casa in tutta la città.",
		"Quando la città degli orchi diventa troppo rumorosa e troppo squadrata per me, scendo nella Valley of Spirits. L'odore del nostro fumo rimette a posto quasi tutto.",
		"Nella Valley of Spirits i troll di Orgrimmar tengono i loro fuochi e i loro amuleti. Entrarci è come tornare a parlare la mia lingua.",
	},
	["race.troll.muse.w09.010"] = {
		"Piano, amico. Nessuno è mai morto per aver rallentato un po'.",
		"Il mondo ha fretta, mon. Io no, non per forza.",
		"Respira, mon. Qualunque cosa sia, ci sarà ancora dopo.",
	},
	["race.troll.muse.w09.011"] = {
		"A Zul'Gurub i Gurubashi versano il loro sangue per Hakkar. Certi dèi troll avrebbero fatto meglio a restare sepolti, e ogni Darkspear lo sa.",
		"Il nome di Hakkar inacidisce l'aria appena lo si pronuncia. La mia gente non lo dice vicino al fuoco, e io non lo dico due volte.",
		"Hakkar beve vite e lo chiama culto. Qualunque cosa i Gurubashi credano di comprare a Zul'Gurub, Hakkar si prenderà più di quanto gli hanno offerto.",
	},
	["race.troll.muse.w09.012"] = {
		"Lassù negli Hinterlands gli Amani odiano gli elfi di un odio più vecchio di qualunque regno umano. Un rancore lo capisco. Non vorrei viverci dentro.",
		"I troll Amani intagliano la loro rabbia in ogni palo e in ogni maschera. Un Darkspear può ammirarne il lavoro e tenersi comunque ben lontano dall'intagliatore.",
		"Gli Amani hanno passato ere in guerra con gli elfi e non è rimasto loro molto altro. A guardarli imparo cosa diventa una tribù che ricorda soltanto le proprie ferite.",
	},
	["race.troll.muse.w09.013"] = {
		"I Sandfury tengono Zul'Farrak tra le dune di Tanaris. Troll che hanno scelto di amare la sabbia: non li ho mai capiti, e non ho intenzione di provarci.",
		"Laggiù a Tanaris i Sandfury abitano una città di pietra cotta e ossa vecchie. Hanno le mie stesse zanne. Idee molto diverse sull'ospitalità.",
	},
	["race.troll.muse.w09.014"] = {
		"Gli stregoni di Sen'jin dicono che il mojo si raccoglie dove serve, come l'acqua in una conca. Se provi ad afferrarlo ti scivola via tra le dita.",
		"Il mojo non è roba che si possiede, dicono gli stregoni. Lo si prende in prestito, e chi presta tiene il conto con cura.",
		"A sentire gli stregoni, il mojo è come la marea: arriva da chi aspetta sulla riva, e annega chi gli va incontro in acqua.",
	},
	["race.troll.muse.w09.015"] = {
		"Un cacciatore d'ombre cammina con un piede tra gli spiriti e uno nel fango insieme a noi altri. Non vorrei portare quell'equilibrio. Sono {g:contento|contenta} che qualcuno lo faccia.",
		"I cacciatori d'ombre della nostra tribù vedono il lato degli spiriti chiaro come io vedo una strada. Chissà che conversazioni strane, a cena.",
		"Alcuni troll vengono chiamati a stare tra i vivi e gli spiriti, e diventano cacciatori d'ombre. La tribù li rispetta, e lascia loro parecchio spazio intorno al fuoco.",
	},
	["race.troll.muse.w09.016"] = {
		"Vol'jin parla poco e intende ogni parola. Quando i Darkspear litigano, il suo silenzio chiude la questione prima di qualunque urlo.",
		"Il nostro capo porta la tribù come si porta l'acqua sulle rocce scivolose: con attenzione, a passo fermo, senza versarne una goccia se può evitarlo.",
		"Vol'jin sta al fianco di Thrall e non scorda mai per quale popolo parla. È un gioco difficile. Lui lo fa sembrare facile.",
	},
	["race.troll.muse.w09.017"] = {
		"I raptor sono come i cugini. Mordono, ti rubano da mangiare, e faresti comunque a botte con chiunque li toccasse.",
		"Mai fidarsi di un raptor che sta zitto. Sta pensando, e quello che pensa non ti piacerà.",
		"Un buon raptor vale tre cavalli con tutte le loro buone maniere. I cavalli non sanno sogghignare.",
	},
	["race.troll.muse.w09.018"] = {
		"Sulle Echo Isles, laggiù, troll che un tempo dividevano i nostri fuochi ora vanno dove un pazzo li manda. Per questo tengo da parte un po' di rabbia, come altri mettono da parte le monete.",
		"Gli esploratori dicono che gli stregati delle Echo Isles hanno ancora le facce dei nostri cugini. Preferirei incontrare cento raptor piuttosto che uno di loro.",
	},
	["race.troll.muse.w09.019"] = {
		"Il Durotar è tutto polvere rossa e spine. Va bene per gli orchi, immagino. A un troll serve il verde, l'umido, roba che cresce mentre la guardi.",
		"Gli orchi amano la loro terra rossa. La amo anch'io, come si ama un amico dalla stretta di mano troppo forte. La mia pelle però continua a chiedere dove sia finita l'acqua.",
		"Qui la terra si spacca come pane raffermo. Nella giungla suda, fuma e fa spuntare qualcosa di nuovo ogni ora. So bene quale delle due preferiscono le mie ossa.",
	},
	["race.troll.muse.w09.020"] = {
		"Ora i Reietti marciano con l'Orda. Li saluto, ci commercio, e non gli volto mai le spalle. Gli stregoni sanno troppe cose sui morti per fidarsene alla leggera.",
		"Morti che parlano e contrattano: la mia gente ha delle storie su roba del genere, e nessuna finisce bene. Eppure la gente della Dama Oscura rispetta la sua parte del patto. Per ora.",
		"Un troll sa che i morti stanno con gli spiriti. I Reietti non sono d'accordo, e non sembrano gradire consigli in proposito. Tengo gli amuleti a portata di mano e le opinioni ancora più vicine.",
	},
	["race.troll.muse.w09.021"] = {
		"I tauren sono lenti a parlare e lenti ad arrabbiarsi. Vicino a loro abbasso la voce senza volerlo, come si fa accanto a una bestia addormentata grande il doppio di te.",
		"I tauren si portano addosso una calma che pare un mantello. Accanto a uno di loro mi sento una scimmia vicino a una montagna, e chissà perché è una bella sensazione.",
		"I tauren mi piacciono. Ridono alle mie battute in ritardo, ma quando ci arrivano ridono come si deve, di pancia.",
	},
	["race.troll.muse.w09.022"] = {
		"I goblin vendono la stessa cosa a entrambe le parti e lo chiamano commercio. Un troll sa apprezzare un bel trucco, ma dopo una stretta di mano mi conto sempre le dita.",
		"I goblin di Booty Bay rivenderebbero il mare ai pesci, se i pesci avessero monete. Io rido, pago e ricontrollo il resto due volte.",
	},
	["race.troll.muse.w09.023"] = {
		"canticchia a mezza voce un motivo basso, di quelli che si cantano sulla costa rammendando le reti.",
		"tamburella lentamente sulla coscia con due dita, come se tenesse il tempo a un tamburo che nessun altro sente.",
		"si lascia sfuggire una risata breve e luminosa per niente in particolare, poi torna a tacere, ancora sorridente.",
	},
	["race.troll.muse.w09.024"] = {
		"La mia gente ride delle cose dure. Gli estranei credono che non le sentiamo. Vuol dire che le abbiamo sentite così a lungo che ridere è diventata la scelta meno cara.",
		"I troll ridono nei momenti brutti, e le altre razze concludono che siamo pazzi o senza cuore. Né l'una né l'altra. Ridendo la mia gente porta un peso che spezzerebbe una schiena più dritta.",
		"Quando un troll ride dei guai, guarda meglio: quella risata fa il lavoro di uno scudo. È il più vecchio che il mio popolo possieda.",
	},
	["race.troll.muse.w09.025"] = {
		"Il mare dà pesci e si prende barche. Un affare onesto, se il mare sei tu.",
		"Mai discutere con la marea. C'era prima di te e non ascolta.",
		"Impara a nuotare prima di imparare a vantarti. Il mare controlla la prima cosa molto prima della seconda.",
	},
	["race.troll.muse.w09.026"] = {
		"Certi giorni sento un loa che mi guarda come un gatto guarda uno scarabeo. Non arrabbiato. Solo curioso di vedere cosa farò.",
		"Ci sono giorni in cui gli spiriti sembrano così vicini da potermi battere sulla spalla. In quei giorni cammino con cautela e faccio promesse piccole.",
		"Un troll impara ad accorgersi quando qualcosa di invisibile si interessa a lui. Lo capisce prima la nuca; la testa ci arriva dopo.",
	},
	["race.troll.muse.w09.027"] = {
		"Una maschera voodoo non è un travestimento, dicono gli stregoni. È un volto prestato a qualunque cosa voglia passare. Io mi tengo la mia faccia, grazie, e la mia lista di ospiti.",
		"Gli stregoni intagliano le maschere perché gli spiriti sappiano chi sta parlando con loro, o almeno così raccontano. Un volto fatto per ascoltare, non per farsi guardare. Mi piace.",
		"Mettiti la maschera di uno stregone, avvertono gli anziani, e qualcos'altro potrebbe decidere di indossarla con te. Io ammiro l'intaglio da una distanza educata.",
	},
	["race.troll.muse.w09.028"] = {
		"Le terre fredde fanno sentire a un troll ogni osso di quelle gambe lunghe. Mi copro, continuo a muovermi e penso all'acqua calda.",
		"Il nord del mondo l'ha fatto qualcuno che non ha mai conosciuto un troll. Vento che morde, e niente di maturo sugli alberi.",
		"La pelle dei troll è fatta per il vapore e il caldo. Al freddo si arrende e prende un colore di cui preferirei non parlare.",
	},
	["race.troll.muse.w09.029"] = {
		"I troll Frostmane si sono fatti una casa nel ghiaccio di Dun Morogh. Troll al freddo per scelta. Ancora non ho deciso se sia coraggio o un errore molto lungo.",
		"Lassù a Dun Morogh, tra la neve, cugini troll si avvolgono nelle pellicce e cacciano tra le montagne dei nani. Ogni volta che me li immagino, mi si arricciano le dita dei piedi.",
	},
	["race.troll.muse.w09.030"] = {
		"L'Alleanza guarda un troll e vede un selvaggio delle vecchie guerre. Che guardino pure. I Darkspear in quelle guerre non c'erano, e non abbiamo intenzione di andarcene.",
		"Gli umani ricordano gli Amani che bruciavano i loro villaggi, e dipingono ogni troll con lo stesso pennello. Non sprecherò fiato a correggerli. Parleranno le mie azioni.",
		"Per un soldato dell'Alleanza ogni zanna è una minaccia uscita dai libri di storia. Non posso farci niente. Posso solo fare in modo di essere un capitolo diverso.",
	},
	["race.troll.muse.w09.031"] = {
		"I troll portano un calore in basso, come braci coperte nella pancia. In battaglia risale, e il mondo diventa veloce e luminoso. Dopo, mi stupisco sempre un po' di me.",
		"Quando in un troll sale la furia, le braccia scordano di essere mai state stanche. Gli anziani dicono: goditela, ma non chiederle mai consiglio.",
		"La mia gente si accende quando serve. Il trucco è far uscire il fuoco di proposito, e ricordarsi dove si è messo il coperchio.",
	},
	["race.troll.muse.w09.032"] = {
		"I piccoli Darkspear imparano ad appostarsi prima di imparare a contare, amano dire gli anziani: immobili come una radice, rapidi come un serpente. Quella pazienza non lascia mai del tutto un troll.",
		"La mia gente stima l'immobilità. Il troll che sa aspettare nella boscaglia senza un fremito mangia; quello che si agita viene mangiato. Lo insegna la giungla, e resta.",
		"Aspetta come una radice, colpisci come un serpente. Ogni troll lo sente dire da piccolo, e prima o poi scopre che vale per ben altro che la caccia.",
	},
	["race.troll.muse.w09.033"] = {
		"Gambe lunghe, braccia lunghe, pazienza lunga. Due su tre, nelle giornate buone.",
		"Fatti per arrivare ai rami alti. E per far cadere la roba dagli scaffali alti. Soprattutto questo.",
		"I troll non sono goffi. È il mondo che è costruito troppo stretto per i nostri gomiti.",
	},
	["race.troll.muse.w09.034"] = {
		"Di nuovo giungla. L'aria è così densa che la si potrebbe bere, e ogni foglia gocciola. Qualcosa dentro di me si scioglie, e non sapevo nemmeno che fosse contratto.",
		"Verde su verde su verde, e un odore di marcio e di fiori insieme. È così che il mondo dovrebbe profumare, per un troll.",
		"Liane, caldo, uccelli che si urlano addosso. La giungla è come una casa affollata dove tutti sanno già come mi chiamo.",
	},
	["race.troll.muse.w09.035"] = {
		"Sale nel vento. Le spalle mi scendono di un dito e il passo si scioglie. Comunque si chiami questa costa, parla la mia lingua.",
		"Le onde arrivano e si ritirano, arrivano e si ritirano. Un troll potrebbe restare seduto ad ascoltarle finché il fuoco non si spegne.",
		"Sabbia bagnata sotto i piedi, gabbiani che litigano sopra la testa. Ogni riva è un po' Darkspear, a guardarla con gli occhi socchiusi.",
	},
	["race.troll.muse.w09.036"] = {
		"Sabbia e ancora sabbia. La mia gente è uscita dall'acqua; questo posto è lo scheletro secco del mare.",
		"Secco come un osso vecchio, qui. Razziono l'acqua e la pazienza, e il caldo si prende un po' di tutte e due.",
		"Un troll nel deserto è un pesce su una pietra rovente. Continuo a camminare e continuo a lamentarmi, ed entrambe le cose aiutano.",
	},
	["race.troll.muse.w09.037"] = {
		"Acqua di palude, tiepida, puzzolente e piena di cose che mordono. Non è casa, ma un poco se la ricorda.",
		"Fango fino al ginocchio, insetti che cantano, un odore da fondo di barile del pesce. Abbastanza simile alla giungla da farmi sentire quasi {g:benvenuto|benvenuta}.",
	},
	["race.troll.muse.w09.038"] = {
		"È notte, e i pipistrelli sono fuori. Gli anziani dicono che portano sussurri da un loa all'altro. Ascolto lo stesso, nel caso qualcuno fosse per me.",
		"Sotto le stelle il mondo si fa abbastanza silenzioso da sentire gli spiriti che si schiariscono la voce. Un troll resta sveglio per questo.",
		"Buio, tepore e tanti piccoli rumori. La mia gente appartiene alle ore della notte quanto al giorno; mi sento {g:sveglio|sveglia} come la luce del giorno non riesce mai a farmi sentire.",
	},
	["race.troll.muse.w09.039"] = {
		"Finalmente pioggia. Gli altri corrano pure sotto un tetto. Un troll ci resta in mezzo e si fa lavare via la polvere.",
		"Calda o fredda, la pioggia per me sa di isole. Butto indietro la testa e ne bevo un po', come un bambino.",
		"La pioggia tamburella sulle foglie e la terra beve. La mia pelle beve con lei. Questo è tempo da troll.",
	},
	["race.troll.muse.w09.040"] = {
		"Le città sono piene di linee dritte e di facce serie. Io cammino un po' più sciolto, giusto per mantenere l'equilibrio.",
		"Tutti questi muri, tutta questa gente di fretta. Un troll in città è un pappagallo in una forgia: rumoroso, colorato e un tantino d'intralcio.",
	},
	["race.troll.muse.w09.041"] = {
		"Gli spiriti guardano, mon. Meglio comportarsi bene, o almeno essere divertenti.",
		"Ai loa piace un bello spettacolo. Diamogliene uno.",
		"Se oggi gli spiriti ridono di me, almeno qualcuno si diverte.",
	},
	["race.troll.muse.w09.042"] = {
		"Questa terra è malata fino alle radici. Gli stregoni brucerebbero ogni osso e affumicherebbero il suolo per un anno prima di lasciarci dormire qualcuno.",
		"Qui tutto è morto e cammina, oppure è morto e aspetta di farlo. Gli amuleti mi pesano al collo, come se sapessero benissimo dove siamo.",
	},
	["race.troll.muse.w09.043"] = {
		"Pietre crollate. Chiunque abbia costruito tutto questo, la mia gente un tempo costruì più in grande, e lo vide cadere allo stesso modo. Nelle rovine ogni razza è finalmente pari.",
		"I muri spezzati mi fanno sempre pensare agli imperi troll: enormi, superbi, e adesso quasi solo liane e lucertole sui gradini.",
	},
	["race.troll.muse.w09.044"] = {
		"Carne secca degli orchi, focacce dei tauren, qualunque cosa dei goblin: mangio tutto, e a ognuno di quei piatti servirebbero un po' di pepe e un pesce.",
		"Gli orchi cuociono la carne finché non si arrende. I tauren cuociono il grano finché non dà loro ragione. Un troll butta un pesce sul fuoco e mangia mentre quelli discutono ancora.",
		"Ogni razza dell'Orda ha la sua idea di cena. La mia prevede meno pentole, più fumo e molta meno attesa.",
	},
	["race.troll.muse.w09.045"] = {
		"Gli anziani di Sen'jin dicono che il nostro vecchio capo vide arrivare gli orchi in una visione, molto prima che le loro navi ci raggiungessero. Ci credette fino a giocarsi la vita, e la perse. La tribù ci ha creduto con lui.",
		"Al villaggio di Sen'jin raccontano che il vecchio capo sognò un grande guerriero che ci avrebbe portati via. Thrall arrivò. Il capo non visse abbastanza per seguirlo, e allora lo seguimmo noi al posto suo.",
		"Una visione, un naufragio, un sacrificio: gli anziani di Sen'jin raccontano la nostra libertà con queste tre parole, e sull'ultima rallentano sempre.",
	},
	["race.troll.muse.w09.046"] = {
		"I Darkspear attraversarono il mare fino a Kalimdor insieme agli orchi, stipati su navi mai costruite per tanta gente. Ogni troll del Durotar ha un antenato che stava aggrappato a un parapetto a guardarsi indietro.",
		"La mia tribù è arrivata in questa terra per mare, su navi orchesche, con quel poco che poteva portarsi addosso. Forse è per questo che i troll viaggiano leggeri e ridono forte.",
	},
	["race.troll.muse.w09.047"] = {
		"Una perlina, un dente appeso a un filo, un nodo di piume. Non perché sia {g:sicuro|sicura} che funzionino. Perché non sono {g:sicuro|sicura} che non funzionino.",
		"Gli estranei chiamano superstizione gli amuleti dei troll. Io la chiamo buona educazione verso forze che nessuno capisce fino in fondo.",
		"Un amuleto non costa niente da portare e moltissimo da non avere, dice la mia gente. Un troll ne porta qualcuno e non dà spiegazioni.",
	},
	["race.troll.muse.w09.048"] = {
		"lancia un'occhiata nella direzione in cui dovrebbe esserci il mare, come per controllare che ci sia ancora.",
		"annusa l'aria in cerca di sale, non lo trova e ci passa sopra con un sorriso storto.",
		"allunga le lunghe braccia sopra la testa finché le giunture non schioccano, le zanne puntate verso il cielo.",
	},
	["race.troll.muse.w09.049"] = {
		"Gli elfi della notte guardano un troll come un gatto guarda un cane bagnato. Il sentimento è reciproco, ma almeno io lo ammetto.",
		"Qualunque elfo, di Darnassus o di Quel'Thalas, ha la stessa faccia davanti a un troll, come se gli avessimo infangato la storia con le scarpe sporche.",
	},
	["race.troll.muse.w09.050"] = {
		"Hanno tutti fretta. Gli spiriti no, il mare no, e io nemmeno.",
		"A un troll puoi mettere fretta. Una volta sola.",
		"Spingimi e andrò più piano. Non è testardaggine, è equilibrio.",
	},
	["race.troll.muse.w09.051"] = {
		"I Darkspear sono stati cacciati da una terra dopo l'altra. Il Durotar è secco e duro, ma nessuno ci sta cacciando. Vale più di tutto il verde del mondo.",
		"Per una volta la mia gente sta su una terra che nessuno può portarci via a forza di urla. Polvere rossa compresa, è nostra, insieme agli orchi che la dividono con noi.",
		"Una tribù che è fuggita dalla giungla e poi dal mare può finalmente fermarsi da qualche parte. Non lo prendo alla leggera, nemmeno quando mi lamento del caldo.",
	},
	["race.troll.muse.w09.052"] = {
		"Ai pipistrelli piacciono il buio, l'umido e un bel frutto maturo. Troll e pipistrelli si capiscono meglio di quanto si creda.",
		"Un pipistrello appeso a testa in giù in una grotta è la creatura più rilassata del mondo. Lo rispetto profondamente.",
	},
	["race.troll.muse.w09.053"] = {
		"Una maledizione può restare anni dentro una perlina o una piuma, ad aspettare la mano sbagliata. Io gli amuleti trovati per strada non li raccolgo. Mai.",
		"Uno strano mazzetto di piume sul sentiero? Giraci intorno. Il troll che raccoglie il mojo di qualcun altro si prende tutto quello che ci viene dietro.",
		"Il mojo trovato per caso è come il cibo trovato nella capanna di uno stregone: probabilmente era per qualcun altro, e probabilmente non con buone intenzioni.",
	},
	["race.troll.muse.w09.054"] = {
		"Lassù negli Hinterlands i Revantusk difendono il loro villaggio sul mare dagli Amani e dai Vilebranch. Troll schierati con l'Orda, lontano dal Durotar: sapere che ci sono mi scalda.",
		"Non tutte le tribù troll sono nemiche. I Revantusk tengono un villaggio sulla costa degli Hinterlands e dividono il loro fuoco con l'Orda. Brava gente. Rumorosa, come noi.",
	},
	["race.troll.muse.w09.055"] = {
		"Darkspear. Un buon nome per una tribù: qualcosa di affilato, difficile da veder arrivare, qualcosa a cui tenersi stretti.",
		"Certe tribù prendono il nome da teschi o da sangue. La nostra da un'arma tenuta salda in una mano forte. Mi piace che abbiamo scelto quella utile.",
	},
	["race.troll.muse.w09.056"] = {
		"La polvere del Durotar va dappertutto: nelle orecchie, nel cibo, tra i denti e le zanne. Troverò granelli rossi addosso molto dopo essermene {g:andato|andata}.",
		"Gli orchi dicono che la polvere rossa fa bene allo spirito. Io dico che fa male ai denti. Forse abbiamo ragione tutti e due.",
	},
	["race.troll.muse.w09.057"] = {
		"Troll e orchi imparano le prime lezioni dure fianco a fianco nella Valley of Trials. Agli scorpidi di laggiù non importa di zanne o pelle verde, e così si diventa alleati in fretta.",
		"La Valley of Trials è dove i giovani Darkspear e i giovani orchi scoprono per la prima volta che l'Orda combatte spalla a spalla. Lo insegnano i quilboar e gli scorpidi, con grande pazienza.",
	},
	["race.troll.muse.w09.058"] = {
		"Roccia alta e vento sottile. Le gambe sono lunghe abbastanza per arrampicarsi, ma il resto di me è fatto per stare al livello del mare.",
		"Le montagne sono il contrario della giungla: niente verde, niente umido, niente rumore. Solo pietra, cielo e un troll che borbotta fra sé.",
	},
	["race.troll.muse.w09.059"] = {
		"Questi alberi sono più alti e più silenziosi di quelli della giungla, come anziani riuniti a consiglio. Per rispetto abbasso la voce.",
		"Una foresta senza liane mi sembra lasciata a metà. Dov'è il caldo? Dove sono gli uccelli che non stanno mai zitti?",
	},
	["race.troll.muse.w09.060"] = {
		"I Darkspear stanno con l'Orda. A voce alta, e con un tempismo eccellente.",
		"Darkspear prima di tutto, Orda sempre. Sono vere tutte e due, ogni santo giorno.",
		"Thrall ha le nostre lance e Vol'jin il nostro cuore. Mi pare una divisione giusta.",
	},
	["race.troll.muse.w09.061"] = {
		"Quando resto {g:solo|sola} abbastanza a lungo, comincio a parlare con gli spiriti ad alta voce. Non rispondono mai e non interrompono mai. Meglio di certa compagnia.",
		"Per conto mio, chiacchiero con qualunque spirito stia ascoltando. Se non ascolta nessuno, almeno la conversazione resta sincera.",
	},
	["race.troll.muse.w09.062"] = {
		"si accovaccia, preme una lunga mano aperta sul terreno per un istante, poi si rialza come se qualcosa fosse stato sistemato.",
		"si ferma a gettarsi alle spalle un pizzico di quel che ha a portata di mano, una rapida cortesia troll verso chiunque stia guardando.",
		"si porta due dita a una zanna, poi a terra, in un piccolo gesto più vecchio di qualunque strada di queste parti.",
	},
	["race.troll.muse.w09.063"] = {
		"Le altre razze scrivono le cose. La mia gente le dice ad alta voce, ancora e ancora, finché non vivono nella voce. Entrambi i modi perdono qualcosa. Il nostro, su una strada lunga, perde meno.",
		"I troll tengono il loro sapere nei canti, nei detti e nella testa degli anziani. Nessuna biblioteca da bruciare. Solo persone da tenere in vita.",
	},
	["race.troll.muse.w09.064"] = {
		"La frutta è più buona colta con le mani dai rami alti, dove nessun altro arriva. È una delle piccole gioie delle braccia di un troll.",
		"Un albero carico di frutta e braccia lunghe per arrivarci: certi giorni il mondo è molto semplice e molto gentile.",
	},
	["race.troll.muse.w09.065"] = {
		"Quando un troll muore, dice la mia gente, gli spiriti vengono a litigare per chi debba tenersi la sua compagnia. Spero che la mia valga una bella lite.",
		"La morte è una lunga camminata verso un fuoco chiassoso, raccontano gli anziani, pieno di tutti quelli partiti prima. Non ho fretta, ma la camminata non mi fa paura.",
	},
	["race.troll.muse.w09.066"] = {
		"Gli umani fissano i troll come se stessimo per mangiarli. Non è così. Di solito sono troppo salati.",
		"Ogni viandante dell'Alleanza che incrocio guarda le mie zanne, poi le mani, poi di nuovo le zanne. Io sorrido. Non serve mai.",
	},
	["race.troll.muse.w09.067"] = {
		"Un tempo gli imperi troll governavano mezzo mondo, quando elfi e umani non sapevano ancora impilare due pietre. Ora gli imperi sono macerie e noi siamo qui, a ridere ancora. So bene cosa preferisco essere.",
		"Gli imperi cadono; le tribù continuano. Gurubashi e Amani hanno costruito più in alto di chiunque, e guarda cosa ne resta. I Darkspear non hanno costruito niente che potesse cadere, e siamo ancora qui fuori, all'aria aperta, a ridere.",
	},
	["race.troll.muse.w09.068"] = {
		"La parola di un troll è un nodo: facile da fare, difficile da sciogliere. La mia gente promette di rado, ma quando lo fa promette a lungo.",
		"I troll sono rilassati su quasi tutto: postura, orari, buone maniere. Non sulle promesse. Quelle le leghiamo strette e le portiamo lontano.",
		"Ridi pure con un troll quanto vuoi, ma la sua parola prendila sul serio. Tra la mia gente una promessa infranta sopravvive a chi l'ha infranta.",
	},
	["race.troll.muse.w09.069"] = {
		"I capelli? Fanno così da soli. Io mi limito a trattare con loro.",
		"Nessuno pettina i capelli di un troll. Ci si mette d'accordo con loro e si spera che rispettino i patti.",
		"Sì, stanno dritti così. No, non so come. Erano già così quando li ho trovati.",
	},
	["race.troll.muse.w09.070"] = {
		"Quando a Sen'jin partono i tamburi, nessuno ha bisogno di sentirselo dire due volte. I troll scivolano verso il suono come falene verso una lanterna, e al terzo colpo parlano già tutti insieme.",
		"Un raduno dei Darkspear comincia con i tamburi e finisce con troppe risate. Nel mezzo si decidono davvero delle cose, e gli orchi se ne stupiscono ogni volta.",
	},
	["race.troll.muse.w09.071"] = {
		"traccia un piccolo segno nella polvere con un dito, lo studia un istante, poi lo cancella col tallone.",
		"raccoglie un sassolino, lo rigira due volte come se leggesse qualcosa sul fondo, e lo rimette esattamente dov'era.",
	},
	["race.troll.subzone_enter.w09.001"] = {
		"{subzone}. Prima di tutto annuso l'aria. Un troll si fida più del naso che di una mappa.",
		"{subzone}. Fumo, sterco, acqua o sangue: l'aria mi dice chi vive qui prima che qualcuno esca a dirmelo.",
		"{subzone}. Prima l'odore, poi i rumori, poi le facce. Quest'ordine ha tenuto in vita i troll per parecchio tempo.",
	},
	["race.troll.subzone_enter.w09.002"] = {
		"rallenta al margine di {subzone}, la testa inclinata, le zanne sollevate a saggiare l'aria.",
		"entra in {subzone} su piedi lunghi e silenziosi, le spalle sciolte e lo sguardo dappertutto.",
		"si ferma mentre {subzone} si apre davanti, dondolando sui talloni per abbracciare tutto con un'occhiata.",
	},
	["race.troll.subzone_enter.w09.003"] = {
		"{subzone}. Vediamo chi ci vive, e se divide il suo pesce.",
		"{subzone}, eh? Ha l'aria di un posto con delle storie. E, speriamo, un cuoco.",
		"{subzone}. Ancora nessuno mi ha tirato niente. Bell'inizio, mon.",
	},
	["race.troll.subzone_enter.w09.004"] = {
		"{subzone}. Da qualche parte qui c'è un albero da frutto, e ho intenzione di trovarlo.",
		"{subzone}. Le mie lunghe orecchie si girano in avanti da sole. Amano sentire i pettegolezzi per prime.",
		"{subzone}. Guardo in alto prima di guardare avanti. I troll controllano sempre i rami; metà dei guai del mondo abita lassù.",
	},
	["race.troll.subzone_enter.w09.005"] = {
		"{subzone}. Per prima cosa cerco ossa appese ai pali. I troll delle altre tribù amano decorare i loro confini.",
		"{subzone}. Piume legate a un ramo, un segno graffiato su una pietra: leggo i segnali prima di fidarmi della quiete.",
		"{subzone}. Se un'altra tribù rivendica questa terra, l'avrà scritto da qualche parte, con ossa o pittura. Tengo gli occhi aperti per leggere il messaggio.",
	},
	["race.troll.subzone_enter.w09.006"] = {
		"{subzone}. La volta degli alberi si chiude sopra di me come un tetto che conosco già.",
		"{subzone}. Le foglie bagnate mi danno pacche sulle spalle per darmi il benvenuto. La giungla non ha mai imparato a sussurrare.",
		"{subzone}. Caldo, verde e il ronzio di mille piccole vite. Il passo si fa leggero senza chiedermi il permesso.",
	},
	["race.troll.subzone_enter.w09.007"] = {
		"{subzone}. Sale e legno bagnato. Il mare è abbastanza vicino da sentirlo, e le mie spalle se ne accorgono per prime.",
		"{subzone}. Onde da qualche parte, appena fuori vista. Un troll trova l'acqua a occhi chiusi.",
		"{subzone}. Qui il vento sa di mare. Farei tanta strada per quel sapore.",
	},
	["race.troll.subzone_enter.w09.008"] = {
		"{subzone}. Ancora polvere. Mi lecco le labbra e prometto loro acqua più tardi.",
		"{subzone}. Così secco da spaccare la pelle di un troll come cuoio vecchio. Sto all'ombra e le mie opinioni le tengo per me.",
		"{subzone}. Neanche una goccia d'acqua in vista. Mi sembrano assetate perfino le zanne, e non sapevo che potessero esserlo.",
	},
	["race.troll.subzone_enter.w09.009"] = {
		"{subzone}. Salute a chiunque abiti qui, visibile o no. Sono solo di passaggio.",
		"{subzone}. Calma, spiriti. Un troll solo, amichevole, che sta soltanto passando.",
		"{subzone}. Vi dispiace se passa un Darkspear? Farò presto e piano.",
	},
	["race.troll.subzone_enter.w09.010"] = {
		"si china sotto un ramo basso entrando in {subzone}, scostandolo con le lunghe braccia come una tenda.",
		"entra in {subzone} con quel passo sciolto e ondeggiante dei troll, come se il terreno fosse il ponte di una nave.",
		"muove i primi passi in {subzone} con calma, una lunga mano che sfiora qualunque cosa abbia vicino.",
	},
	["race.troll.subzone_enter.w39.city.001"] = {
		"{subzone}. Lo dico piano, come si dice il nome di qualcuno accanto al suo fuoco.",
		"Prima domando chi c'è sepolto, poi dove si mangia. Per {subzone} non si fanno eccezioni.",
	},
]==])

NS:RegisterContextTexts("race:troll", "itIT", "base_social", [==[
	["greet.troll.01"] = {
		"Ehi, tu! Ti va bene la giornata? A me sì, finché nessuno mi tira una lancia.",
		"Ehi! I Loa sorridono, oggi. Si sente nell'aria.",
	},
	["pray.loa.01"] = {
		"Loa della giungla, prendete questo dono e lasciatemi la mia fortuna.",
		"Loa, ecco la frutta e le piume. Il resto lo sapete già.",
	},
	["race.troll.farewell.w09.001"] = {
		"Buon cammino, e che gli spiriti tengano i serpenti fuori dai tuoi stivali.",
		"Buon viaggio. Se passi da Sen'jin, il pesce lo offro io.",
		"Alla prossima. Testa bassa e fortuna alta.",
	},
	["race.troll.farewell.w09.002"] = {
		"Che i loa veglino sulla tua strada. Io veglio sulla mia: è più lunga.",
		"Io vado. Cerca di non farti mangiare prima che ci rivediamo.",
		"Occhi aperti. Il mondo morde.",
	},
	["race.troll.greet.w09.001"] = {
		"Ehilà! La giornata è buona e gli spiriti si fanno sentire. Li senti anche tu?",
		"Oh, viandante! Vieni, siediti, racconta a un troll qualcosa di nuovo.",
		"Salve. Non badare alle zanne: anche loro dicono salve.",
	},
	["race.troll.greet.w09.002"] = {
		"Eccoti! Bene. Adesso la giornata ha qualcuno con cui dividere il pesce.",
		"Ah, una faccia amica. Oggi i loa hanno lavorato bene.",
		"Vieni qui, vieni qui. Un saluto Darkspear vuole tutte e due le braccia.",
	},
	["race.troll.jest.w09.001"] = {
		"Perché i troll hanno le braccia lunghe? Per prendere l'ultimo pesce prima che gli altri arrivino alla pentola.",
		"Un troll entra in una locanda. Si abbassa. Picchia comunque la testa sulla trave. Fine della storia.",
	},
	["race.troll.jest.w09.002"] = {
		"Gli orchi chiedono perché i troll ridono tanto. Semplice: abbiamo visto ballare gli orchi.",
		"La rigenerazione dei troll è un dono: puoi fare lo stesso errore due volte nella stessa battaglia.",
	},
	["race.troll.pray.w09.001"] = {
		"Loa, non chiedo molto: una strada libera, la pancia piena, e nemici più lenti di me.",
		"Spiriti della tribù, vegliate sui Darkspear dovunque siamo sparsi, e riportateci a casa, al mare.",
	},
	["race.troll.thanks.w09.001"] = {
		"Grazie. Dirò il tuo nome agli spiriti: tengono i conti meglio di me.",
		"Grazie. Una buona azione è come una bella pesca: tutta la tribù ne sente parlare.",
		"Grazie. Hai fatto una gentilezza a un troll, e i troll le restituiscono con gli interessi.",
	},
	["race.troll.thanks.w09.002"] = {
		"Grazie. La carne si sarebbe richiusa comunque, ma con un aiuto fa prima.",
		"Ti sono {g:obbligato|obbligata}. Adesso ho un debito, e ai troll non piace averne. Sbrigati ad aver bisogno di qualcosa.",
	},
	["race.troll.toast.w09.001"] = {
		"Alle reti piene, alle lance affilate, e agli spiriti che non ce le fanno mai mancare!",
		"In alto i boccali: ai Darkspear, e a chiunque abbia mai diviso un fuoco con noi!",
	},
]==])

NS:RegisterContextTexts("race:troll", "itIT", "base_memory", [==[
	["mem.ret.troll.w09.001"] = {
		"{zone}, ancora una volta. I piedi ricordano i sentieri prima della testa. I troll seguono le tracce per abitudine, anche le proprie.",
		"Conosco {zone}. Gli odori sono gli stessi, i sentieri anche. Un troll dimentica le facce molto prima dei posti.",
		"{zone}. Ci ho già camminato, e credo che il posto lo sappia. Gli spiriti di una terra ricordano chi è passato con rispetto.",
	},
]==])

NS:RegisterContextTexts("race:troll", "itIT", "base_relations", [==[
	["race.troll.relation_player.001"] = {
		"{other}. A questa persona lascerei la mia roba mentre dormo.",
		"Ah, {other}. I vecchi hanno una parola per gente così: quelli con cui dividi il fuoco.",
		"{other}. Lì i Loa mi hanno mandato qualcuno di buono.",
	},
	["race.troll.thanks.001"] = {
		"Grazie. Hai la gratitudine di un troll: dura più di quasi tutte le altre.",
		"Non lo dimentico. I troll ricordano chi ha aiutato e chi ha riso.",
	},
	["race.troll.relation_player.w02.01"] = {
		"{other}! Ecco una persona amica. La giornata si è appena fatta più leggera.",
		"Ah, {other}. La brava gente è rara come l'acqua dolce in una lunga traversata.",
	},
	["race.troll.relation_npc.w09.001"] = {
		"{other}, una faccia che conosco. Sulla costa saluti gli stessi pescatori a ogni marea: una faccia nota vuol dire acque sicure.",
		"Ah, {other}. Le facce conosciute sono come gli scogli conosciuti: smetti di sbucciarti le ginocchia.",
		"{other}. Agli spiriti piace quando un troll si ricorda della gente incontrata per strada.",
	},
	["race.troll.relation_player.w09.001"] = {
		"Con {other} uscirei oltre la scogliera su una barchetta, senza mai controllare chi tiene i remi.",
		"Con {other} vicino posso riposare con tutti e due gli occhi chiusi. Per un troll in viaggio non è un regalo da poco.",
	},
	["race.troll.relation_player.w09.002"] = {
		"{other}! Adesso la strada ha qualcuno con cui ridere. I troll ridono anche da soli, ma suona più sciocco.",
		"Ecco {other}. L'amicizia è tenere da parte il pezzo di pesce migliore, anche quando hai fame.",
		"Ah, {other}! Bene. Gli spiriti le promesse le mantengono, dopotutto.",
	},
	["race.troll.relation_player.w09.003"] = {
		"Ho un debito con {other}. Gli stregoni fanno un nodo in una cordicella per ogni debito del cuore. Quello per {other} è ancora stretto.",
		"{other} c'era quando contava. Un Darkspear se lo ricorda come la tribù ricorda le navi di Thrall: un debito che non sbiadisce.",
	},
	["race.troll.relation_player.w09.004"] = {
		"Ecco {other}, e le mie zanne sorridono già. Non ci posso fare niente: hanno le loro opinioni.",
		"Guarda chi c'è: {other}. Mi metto a canticchiare prima di accorgermene. È il mojo della buona compagnia.",
	},
	["race.troll.relation_player.w09.005"] = {
		"{other}. Anche un raptor nell'erba alta sembra amichevole, finché non è abbastanza vicino. Tengo le distanze.",
		"Conosco {other}. Sarò gentile, ma con un braccio lungo sempre libero.",
	},
	["race.troll.relation_player.w09.006"] = {
		"{other}. Gli stregoni dicono che il rancore è una maledizione che lanci su te stesso. Questo me lo tengo comunque.",
		"Ecco {other}. La carne di un troll si richiude su ogni ferita. Alcune dell'altro tipo, a quanto pare, restano aperte.",
	},
	["race.troll.relation_player.w09.007"] = {
		"{other}. A Sen'jin, dicono, i giovani fanno a gara a chi sale per primo sulla palma più alta, e chi perde scende carico di noci di cocco. Con {other} la gara la farei su qualsiasi albero.",
		"Ah, {other}. Due raptor, un solo sentiero. Nessuno dei due cede il passo, e a tutti e due piace così.",
	},
	["race.troll.relation_player.w09.008"] = {
		"Io e {other} abbiamo combattuto nella stessa fila. Il sangue versato sullo stesso terreno lega più di qualsiasi commercio, dicono gli anziani.",
		"Abbiamo retto la stessa battaglia, io e {other}. Le mie ferite si sono chiuse in fretta, come quelle di ogni troll. Il ricordo no.",
	},
	["race.troll.relation_player.w09.009"] = {
		"Tra me e {other} c'è stata una sfida, una volta. I troll combattono per gioco più di quasi tutti, e quella volta è stato un bel gioco.",
		"Abbiamo già incrociato le armi, io e {other}. Un troll ricorda un buon avversario più a lungo di un buon pasto. Quasi.",
	},
	["race.troll.relation_player.w09.010"] = {
		"Io e {other} abbiamo già fatto affari. I troll contrattano come ballano: forte, a lungo, e contenti di fare un altro giro.",
		"Abbiamo già commerciato, io e {other}. Un troll ricorda chi conta ad alta voce e chi conta in silenzio.",
	},
	["race.troll.relation_player.w09.011"] = {
		"{other}, dopo tanto tempo. La marea è scesa e risalita un'infinità di volte dall'ultimo incontro.",
		"Tanto tempo senza {other}. Sulla costa dicono che chi conosci torna sempre, come il legno portato dal mare: un po' ammaccato, ma intero.",
	},
	["race.troll.relation_player.w09.012"] = {
		"{other}. Mi si secca la bocca. I troll guariscono da quasi tutto, dicono gli anziani: è a quel quasi che sto pensando.",
		"Davanti a {other} queste gambe lunghe vorrebbero portarmi altrove, molto in fretta. Le lascio pensarci.",
	},
	["race.troll.relation_player.w09.013"] = {
		"{other}. Conosco quel nome come conosco il primo colpo di un tamburo. Il resto torna da sé.",
		"Ah, {other}. Una faccia che ho messo da qualche parte tra il pesce buono e le giornate storte. Vediamo in quale mucchio.",
	},
]==])

NS:RegisterContextTexts("race:troll", "itIT", "base_context", [==[
	["race.troll.npc_meet.001"] = {
		"Hai niente che venga dalle isole? Pesce secco, cocco, qualcosa? No? Allora fammi vedere il resto.",
		"Cosa c'è di buono oggi? E non dirmi tutto: ti si legge in faccia.",
	},
	["race.troll.npc_meet.002"] = {
		"{other} ha qualcosa da insegnare. Gli anziani dicono che un troll che smette di imparare comincia a rimpicciolire.",
		"Ogni maestro che incontro aggiunge una perlina al filo. {other} potrebbe valerne due.",
	},
	["race.troll.other_action.001"] = {
		"Un gruppo? Certo. Io porto la fortuna, tu porti da mangiare.",
		"Ci sto. Un Darkspear non dice mai di no a una buona compagnia.",
	},
	["race.troll.npc_meet.w02.01"] = {
		"Ehi, oste. Qualcosa di caldo, qualcosa di forte, e un letto che non balla. Tutto qui.",
		"Cibo da locanda. Non buono come il pesce sul fuoco in riva al mare, ma non mi lamento. Non tanto.",
		"Stanza calda, oste sorridente. I troll riconoscono una buona capanna quando la trovano.",
	},
	["race.troll.other_action.w02.01"] = {
		"Un duello? Ah! Vieni, allora. Ci andrò piano. Forse.",
		"Vuoi ballare con un troll? D'accordo. Ma quando perdi, non dare la colpa agli spiriti.",
	},
	["race.troll.npc_meet.w09.001"] = {
		"Ogni locanda sa di fumo e di birra vecchia. Io continuo a cercare l'odore del sale e del pesce, quello di Sen'jin. Non ci arriva mai.",
		"Un oste, un focolare, una panca troppo bassa per queste gambe. Va bene così. Un troll si piega in quattro, se il cibo lo merita.",
		"Le locande sono tutte muri e travi. A Sen'jin una capanna lascia passare il vento del mare, e nessuno la chiama corrente d'aria.",
	},
	["race.troll.npc_meet.w09.002"] = {
		"Pesce, se ne hai. Altrimenti quello che nuotava più vicino alla cucina.",
		"Qualcosa che morda un po', oste. La lingua di un troll, col pane e basta, si annoia.",
		"Dammi da mangiare per bene, oste. La carne di un troll si aggiusta in fretta, ma prima qualcuno deve riempire la pentola.",
	},
	["race.troll.npc_meet.w09.003"] = {
		"Neanche un sorriso da chi sta al banco. Una sfida, allora. I troll sono pazienti con le risate: prima o poi arrivano.",
		"Poche parole e una mano pesante sul banco. Anche certi stregoni parlano così, e sono proprio quelli da ascoltare.",
	},
	["race.troll.npc_meet.w09.004"] = {
		"Al banco c'è qualcuno del popolo di Thrall. Orchi e Darkspear dividono il fuoco da quando hanno passato il mare insieme: qui si versa come tra vecchi alleati.",
		"Mani d'orco alla spina. Gli anziani di Sen'jin dicono che i Darkspear devono agli orchi un debito e un'amicizia, e che non sono la stessa cosa. Lascio la mancia per tutte e due.",
	},
	["race.troll.npc_meet.w09.005"] = {
		"Al banco, zanne come le mie. Ci scambiamo uno sguardo e un cenno della testa: qui nessuno dovrà spiegare perché voglio il pesce.",
		"Versa qualcuno della mia gente. La panca sarà comunque troppo bassa, ma almeno in cucina sapranno cos'è il pepe vero.",
	},
	["race.troll.npc_meet.w09.006"] = {
		"Quando paga un troll, chi vende conta le monete due volte. Le dita lunghe mettono in ansia la gente. Lascio contare.",
		"I prezzi salgono un po' quando il cliente ha le zanne. Io sorrido largo, e i prezzi scendono un po' quando le zanne sorridono.",
	},
	["race.troll.npc_meet.w09.007"] = {
		"Mi serve quello che fa camminare un corpo: bende, cibo, filo. Le cose luccicanti le trovo gratis, per strada.",
		"Hai niente per una lunga camminata e un caratteraccio? No? Allora solo per la camminata.",
		"Fammi vedere la roba utile. Di roba bella, la giungla ne ha in abbondanza.",
	},
	["race.troll.npc_meet.w09.008"] = {
		"{other} ha gli occhi di un raptor davanti a una capra lenta. Peccato: questa capra ha le zanne.",
		"Il sorriso di chi vende qui è tutto denti e niente calore. Conosco lo sguardo. Ce l'ho anch'io, quando passano i banchi di pesce.",
	},
	["race.troll.npc_meet.w09.009"] = {
		"Si compra dai Reietti, stavolta. I nostri stregoni ogni tanto parlano coi morti, ma di rado ci contrattano.",
		"Mani fredde sulle monete, odore di erbe e di terra di tomba. I troll conoscono gli spiriti: questa è un'altra faccenda. Compro in fretta.",
	},
	["race.troll.npc_meet.w09.010"] = {
		"Braccia lunghe, portata lunga, si impara in fretta. Un troll prende una lezione come prende una ferita: si chiude presto e lascia qualcosa dentro.",
		"{other} mostra, io copio. Gli stregoni insegnano ai giovani allo stesso modo: guarda le mani, non la bocca.",
	},
	["race.troll.npc_meet.w09.011"] = {
		"Insegnami qualcosa di nuovo. Se sbaglio, niente paura: i troll guariscono presto e ci riprovano.",
		"Avanti, fammi vedere. Queste braccia imparano piano all'inizio, e poi tutto d'un colpo.",
	},
	["race.troll.npc_meet.w09.012"] = {
		"Questo maestro abbaia come un cacciatore di teste Darkspear in una giornata storta. Bene. Quelli che abbaiano non sprecano mai una lezione.",
		"Niente lodi, solo correzioni. Gli anziani della tribù insegnano allo stesso modo: brucia, e resta.",
	},
	["race.troll.npc_meet.w09.013"] = {
		"I cavalieri Darkspear volano sui pipistrelli da che la tribù ricordi. Qualsiasi bestia con le ali è una cugina. Più o meno.",
		"{other} mi indica una sella. I troll sono fatti per arrampicarsi sugli alberi, non sulle nuvole, ma queste gambe lunghe si piegano abbastanza.",
	},
	["race.troll.npc_meet.w09.014"] = {
		"Scegli una bestia con tanta pazienza. Queste gambe vanno ripiegate, e ci vuole un po'.",
		"Qualcosa di tranquillo, per favore. Un troll si arrampica dappertutto, ma cadere è tutta un'altra arte.",
	},
	["race.troll.npc_meet.w09.015"] = {
		"Monete in custodia, a pagamento. Sulla costa il mio popolo tiene la ricchezza in reti buone e lance affilate. Una cassa chiusa sembra pigra, ma non c'è mai da rammendarla.",
		"Oro che dorme nel caveau di un altro. Gli stregoni vorrebbero una piccola maledizione sulla serratura, tanto per stare tranquilli.",
	},
	["race.troll.npc_meet.w09.016"] = {
		"Qualcuno ha bisogno d'aiuto e alza gli occhi verso un troll. Buona scelta. Le braccia lunghe arrivano a parecchi guai.",
		"Un problema, offerto da sopra un tavolo. I Darkspear ricordano chi li aiutò quando la tribù era braccata: posso aiutare questa persona.",
	},
	["race.troll.npc_meet.w09.017"] = {
		"Dimmi cosa non va. Se morde, mordo anch'io. Se è maledetto, conosco gente.",
		"Avanti. I troll sono bravi in due cose: ascoltare e far sparire i guai. A volte rumorosamente.",
	},
	["race.troll.npc_meet.w09.018"] = {
		"Una guardia dell'Orda, che sorveglia la strada. Quando la tribù non aveva più dove andare, l'Orda le ha dato una costa e uno stendardo. Passando, faccio un cenno.",
		"I colori dell'Orda sulle spalle di una guardia. Gli anziani di Sen'jin dicono che l'unica alleanza che valga la pena tenere è quella data liberamente. Questa la teniamo.",
	},
	["race.troll.npc_meet.w09.019"] = {
		"Buona guardia. I Darkspear dormono più tranquilli con una lancia come la tua sulla strada.",
		"Braccio forte, occhio attento. L'Orda è fortunata con le sue guardie.",
	},
	["race.troll.npc_meet.w09.020"] = {
		"Una guardia dell'Alleanza, la mano sull'acciaio, gli occhi sulle mie zanne. Nelle storie degli umani il mostro è un troll da tanto tempo. Passi lenti.",
		"Quella guardia vede un troll e pensa a Zul'Gurub, o agli Amani. Non sono la mia tribù. Spiegarlo qui mi costerebbe la pelle.",
	},
	["race.troll.npc_meet.w09.021"] = {
		"ripiega le lunghe braccia ben lontano da qualsiasi arma e oltrepassa la guardia dell'Alleanza con un passo lungo, senza fretta.",
		"tiene le zanne basse e le mani bene in vista, {g:attento|attenta} con ogni palmo del lungo corpo a non sembrare una minaccia.",
	},
	["race.troll.npc_meet.w09.022"] = {
		"{other} parla a cerchi, come uno stregone che legge il fumo. So come si ascolta: si aspetta la parola che ritorna.",
		"Indovinelli. A Sen'jin i vecchi del voodoo rispondono a una domanda con un'altra domanda e un colpo di sonaglio. Con questa persona posso avere pazienza.",
	},
	["race.troll.npc_meet.w09.023"] = {
		"risponde al saluto allegro con un sorriso largo, tutto zanne, e una risata che sale gorgogliando da molto in fondo.",
		"ride insieme, una risata da troll, morbida e rotolante, e ondeggia appena sulle lunghe gambe come se lì vicino fosse partito un tamburo.",
	},
	["race.troll.npc_meet.w09.024"] = {
		"Tristezza su quella faccia. I Darkspear sanno cosa vuol dire perdere una casa. Con {other} tengo la voce bassa.",
		"Un dolore, in questa persona. Il mio popolo piange forte, e poi ride forte. Per {other} la seconda parte non è ancora arrivata.",
	},
	["race.troll.npc_meet.w09.025"] = {
		"Thrall. Il Capoguerra che trovò i Darkspear messi alle strette su un'isoletta e non volle salpare senza di loro. Ogni troll della tribù gli deve questo.",
		"Il Capoguerra dell'Orda. Vol'jin lo segue, e con lui ogni lancia Darkspear. Mi raddrizzo un poco, zanne in alto.",
	},
	["race.troll.other_action.w09.001"] = {
		"Un gruppo? Bene. I troll cacciano meglio in branco, come i raptor, solo con battute migliori.",
		"Sì, sì, arrivo. Gambe lunghe, guarigione rapida, canto stonato. Ti prendi tutti e tre.",
		"Ci sto. Ai loa piace di più un accampamento pieno che uno vuoto.",
	},
	["race.troll.other_action.w09.002"] = {
		"Anche a te! Un gesto gentile è buon mojo, e io il buon mojo non lo spreco mai.",
		"Ah! Ricambio. I troll rispondono a ogni saluto: gli spiriti ascoltano.",
	},
	["race.troll.other_action.w09.003"] = {
		"Uno scambio, allora. Giusto per giusto: gli stregoni dicono che la fortuna di un imbroglione marcisce come il pesce vecchio.",
		"Vediamo cos'hai. Io conto piano, tu conti piano, e nessuno si becca una maledizione.",
	},
	["race.troll.other_action.w09.004"] = {
		"Una sfida tra amici? Bene. Chi perde cucina il pesce, e chi vince fa finta di non zoppicare.",
		"Io e te, eh? Vacci piano. O no: tanto io guarisco in fretta.",
	},
	["race.troll.other_action.w09.005"] = {
		"Ancora tu? Bene. Stavolta gli spiriti guardano, quindi perdi come si deve.",
		"Una rivincita, eh? Avanti, allora. Le zanne mi prudevano da un pezzo.",
	},
	["race.troll.other_action.w09.006"] = {
		"Un altro lavoro sulle spalle. Va bene. La schiena di un troll è lunga: c'è posto.",
		"Parola data, parola mantenuta. Thrall ha mantenuto la sua con i Darkspear. Io posso mantenere la mia con chi me l'ha chiesto.",
		"Dimmi dove e cosa. La parola di un troll arriva lontano quanto le sue gambe, e quelle arrivano lontano.",
	},
]==])

NS:RegisterContextTexts("race:troll", "itIT", "base_world", [==[
	["race.troll.journey.001"] = {
		"A terra. Lo stomaco però è rimasto sopra l'ultima collina.",
		"Terra. Bene. I troll stanno sulla terra, o sugli alberi, o in acqua. Non tra le nuvole.",
		"{g:Atterrato|Atterrata}. Non avevo paura. Erano le mani a tenersi strette, per motivi loro.",
	},
	["race.troll.quest_complete.001"] = {
		"Fatto. Lavoro facile, se non conti le parti difficili.",
		"Ecco qua. Pagami in monete, o in qualcosa di buono da mangiare. Va bene uguale.",
		"Tutto finito. Ora, c'è un'amaca qui intorno?",
	},
	["race.troll.quest_complete.002"] = {
		"Anche un lavoro finito è una piccola offerta. I Loa notano chi mantiene la parola.",
		"Finito. Lascio un pizzico di qualcosa per gli spiriti, per abitudine, e riprendo la strada.",
		"Quel debito è saldato. Un troll senza debiti dorme tranquillo, e i Loa ti lasciano in pace.",
	},
	["race.troll.quest_complete.003"] = {
		"muove un lungo orecchio e sorride, zanne comprese, come se fin dall'inizio il piano fosse proprio questo.",
		"stira le lunghe braccia sopra la testa finché qualcosa scricchiola, e ha l'aria di chi è soddisfatto della giornata.",
		"fa un pigro saluto con due dita e un sorriso ancora più pigro.",
	},
	["race.troll.quest_progress.001"] = {
		"A metà, forse. Ai Loa piacciono le storie che hanno un centro.",
		"Una parte è fatta. Il resto può aspettarmi: non scappa.",
	},
	["race.troll.journey.w02.01"] = {
		"Su, su! Guarda lì sotto, tutto così piccolo. Da quassù non fa tanta paura, eh?",
		"Si parte! Quassù il vento è forte, meglio reggersi bene.",
	},
	["race.troll.journey.w09.001"] = {
		"Su, nel vento. Mi tengo con le dita lunghe e spiego allo stomaco che per un troll è la cosa più naturale del mondo. Lo stomaco non ci crede.",
		"Si stacca da terra. I troll si arrampicano sugli alberi, non sul cielo, e le mie ginocchia ci tengono a farlo sapere.",
		"La bestia batte le ali e il mondo sprofonda. Sorrido, soprattutto per dare alla faccia qualcosa da fare oltre al panico.",
	},
	["race.troll.journey.w09.002"] = {
		"stringe le lunghe gambe ai fianchi della bestia mentre prende quota, le zanne scoperte all'aria che sferza.",
		"si rannicchia basso in sella mentre le ali fanno presa, le lunghe braccia strette attorno al collo della bestia.",
		"asseconda la salita con l'equilibrio disinvolto dei troll, i capelli tirati indietro dal vento e gli occhi socchiusi.",
	},
	["race.troll.journey.w09.003"] = {
		"Vola dritto, bestia mia. Lascio buone mance, in pesce.",
		"Piano con le curve, bestia. Ho un sacco di gamba da tenere sotto controllo.",
		"Si sale! Cerca di non farmi cadere, sono l'unico troll che ho.",
	},
	["race.troll.journey.w09.004"] = {
		"Da quassù ogni macchia azzurra potrebbe essere il mare. Lo sguardo ci va sempre per primo, come l'ago di una bussola verso nord.",
		"Sotto di me la terra si riduce a una mappa. Ne cerco l'acqua ai margini, come la mia gente cerca sempre la casa all'orizzonte.",
		"Il suolo si allontana e mi sorprendo a cercare un luccichio di risacca. Ovunque voli un troll, una parte di lui sta cercando la costa.",
	},
	["race.troll.journey.w09.005"] = {
		"Terra ferma. Le ginocchia protestano per un attimo, poi si ricordano come si cammina.",
		"Di nuovo giù. Distendo una gamba lunga alla volta e controllo che siano ancora entrambe mie.",
		"Piedi a terra, niente più vento nelle orecchie. Un troll è creatura della terra e degli alberi, e sono felice di tornare a esserlo.",
	},
	["race.troll.journey.w09.006"] = {
		"scivola giù dalla sella con un unico movimento lungo e sciolto e si scuote il vento dai capelli.",
		"salta a terra, si stiracchia finché la schiena non scricchiola, e dà alla bestia una pacca riconoscente sul collo.",
		"scende, ondeggia una volta sulle gambe lunghe, poi ritrova l'equilibrio con una breve risata.",
	},
	["race.troll.journey.w09.007"] = {
		"Di nuovo giù! Qualcuno mi dia qualcosa che stia fermo.",
		"Bel volo. Mai più. Fino alla prossima volta.",
		"Terra! Mi sei mancata, terra. Non cambiare mai.",
	},
	["race.troll.journey.w09.008"] = {
		"Un volo lungo. Per tutto il tragitto ho guardato scorrere le coste e ho dato un nome a quelle che conoscevo. Ora devo ricordare alle gambe che sono mie.",
		"Quante miglia di terra e d'acqua sotto le ali. La gente di un troll ha attraversato un mare nella paura; io ho attraversato mezzo continente stando {g:seduto|seduta}.",
	},
	["race.troll.quest_complete.w09.001"] = {
		"Tutto fatto. Se la ricompensa profuma di pesce, tanto meglio.",
		"Eccolo qua. Prima il troll lavora, poi il troll mangia. Così va il mondo.",
		"Finito. Contalo pure, se vuoi: io intanto vado a cercare qualcosa da mettere sul fuoco.",
	},
	["race.troll.quest_complete.w09.002"] = {
		"Parola mantenuta. Gli stregoni vudù di Sen'jin dicono che una promessa infranta ti segue come un cane randagio. Dietro di me non c'è nessuno.",
		"Finito come promesso. Gli stregoni vudù dicono che una parola mantenuta è il talismano più economico che ci sia, e il più forte.",
		"Una promessa è un po' di mojo che ti metti addosso da solo, dicono gli stregoni vudù. Questo, adesso, è sciolto.",
	},
	["race.troll.quest_complete.w09.003"] = {
		"consegna l'ultimo pezzo con uno svolazzo delle lunghe dita, le zanne scoperte in un sorriso compiaciuto.",
		"tamburella un ritmo veloce su una coscia, come quelli che i bambini Darkspear battono sulle barche capovolte.",
		"fa ruotare il lungo collo da una parte e dall'altra e si lascia sfuggire una risata breve e contenta.",
	},
	["race.troll.quest_complete.w09.004"] = {
		"Gli anziani di Sen'jin dicono che il nostro vecchio capo ha dato la vita perché la tribù fosse libera. Lavori piccoli come questo sono il modo in cui noialtri saldiamo il debito.",
		"Sen'jin è morto perché i Darkspear avessero un domani, dicono gli anziani. Io cerco di riempire il mio con qualcosa che ne valga la pena. Oggi, questo.",
	},
	["race.troll.quest_complete.w09.005"] = {
		"Ecco. La prossima volta chiedimi qualcosa di difficile. Ho le braccia troppo lunghe per i lavoretti.",
		"Fatto. Avevi l'aria in pensiero. Quando un troll dice di sì, non c'è niente da temere.",
		"Finito. Ci ho messo meno della strada per arrivarci.",
	},
	["race.troll.quest_complete.w09.006"] = {
		"Lavoro finito. Adesso un fuoco, un pesce infilzato su un bastone, e nessuno che mi chieda niente finché non è croccante.",
		"Finito. La pancia ha fatto i suoi conti per tutto il giorno, e dice che la cena è in ritardo.",
		"Fatto, e con una fame da mangiarmi un cesto intero di granchi. Magari pure i gusci.",
	},
	["race.troll.quest_complete.w09.007"] = {
		"Uno spirito, chissà dove, mi sta facendo un cenno di approvazione. O ride di me. Con i loa, spesso, fa tutte e due le cose.",
		"Borbotto un grazie a qualunque spirito stesse guardando. Meglio ringraziarne uno assente che ignorarne uno presente.",
	},
	["race.troll.quest_complete.w09.008"] = {
		"Felice di aiutare. I Darkspear si ricordano di chi è stato gentile con loro, e io mi ricorderò di te.",
		"Ecco, è sistemato. Che le tue reti tornino su piene e il tuo fuoco non si spenga mai.",
		"Fatto. Sta' bene, e se i guai ritornano, manda a chiamare un troll.",
	},
	["race.troll.quest_complete.w09.009"] = {
		"si sfiora una zanna con due dita e poi tocca terra, senza fretta, come chi salda un piccolo debito.",
		"mormora qualche parola nella lingua dei troll sul lavoro finito, mezzo ringraziamento e mezzo scherzo.",
	},
	["race.troll.quest_complete.w09.010"] = {
		"Un'altra cosa rimessa a posto. Come rammendare una rete: nessun nodo conta da solo, e contano tutti.",
		"Lavoro piccolo, lavoro onesto. Una canoa non è che un mucchio di pioli, eppure attraversa il mare.",
		"Fatto. Il mare è gocce, la spiaggia è granelli. Mi basta essere un granello che ha fatto la sua parte.",
	},
	["race.troll.quest_complete.w09.011"] = {
		"Ti stupisce? Si stupiscono tutti quando il troll torna con quello che gli hanno chiesto.",
		"Sì, c'è tutto. Mi sono {g:fermato|fermata} solo due volte per un pisolino.",
	},
	["race.troll.quest_complete.w09.012"] = {
		"Un altro lavoro finito. Le Echo Isles sono ancora in mano a quello stregone pazzo, dicono gli anziani. Ogni incarico è un'asse in più sulla barca che ce le riprenderà.",
		"Fatto. Un giorno i Darkspear torneranno per mare alle Echo Isles. Fino ad allora tengo le mani occupate e mantengo la parola.",
	},
	["race.troll.quest_complete.w09.013"] = {
		"Questo è lavoro da Darkspear. Pulito, veloce, e chiuso con un ghigno.",
		"Dillo a chi te lo chiede: l'ha fatto un troll dei Darkspear, e quasi senza sudare.",
		"Fatto, e fatto bene. I Darkspear non lasciano le cose a metà.",
	},
	["race.troll.quest_complete.w09.014"] = {
		"Gli orchi grugniscono quando un lavoro è finito. I tauren annuiscono. Io preferisco ridere. Stesso significato, più rumore.",
		"Un orco direbbe 'fatto' e se ne andrebbe. Un troll dice 'fatto' e aspetta che la storia venga raccontata come si deve.",
		"I Reietti storcerebbero il naso davanti a un lavoro così, gli orchi farebbero un grugnito. Io ci sorrido sopra fino al prossimo.",
	},
	["race.troll.quest_complete.w09.015"] = {
		"Gambe lunghe, braccia lunghe, pazienza lunga. Questo ci voleva, e di questo sono fatti i troll.",
		"Il lavoro chiedeva pazienza. Ci credono selvaggi, noi troll, ma un cacciatore nella giungla sa aspettare più di chiunque.",
	},
	["race.troll.quest_complete.w09.016"] = {
		"si raddrizza in tutta la sua altezza, cosa che richiede un attimo, e fa un cenno pigro sul lavoro ben fatto.",
		"canticchia un frammento di cantilena da pescatori, di quelle che si intonano tirando le reti sulla costa di Durotar.",
	},
	["race.troll.quest_complete.w09.017"] = {
		"Fatto come chiedevi. Né più né meno.",
		"È sistemato. Se c'è altro, dillo adesso: non resto mai a lungo nello stesso posto.",
		"Finito. Conti saldati, nessun debito da una parte o dall'altra.",
	},
	["race.troll.quest_complete.w09.018"] = {
		"Questo lavoro ha portato buon mojo. Lo sento, come senti cambiare la marea senza guardare.",
		"Certi lavori ti lasciano addosso del cattivo mojo. Non questo. Da questo le mani escono pulite.",
		"Agli spiriti è piaciuto. Lo capisco da quanto mi sento leggeri i piedi.",
	},
	["race.troll.quest_complete.w09.019"] = {
		"Finito. La strada chiama, e le lunghe gambe di un troll non hanno mai imparato a dirle di no.",
		"Qui ho finito. Prossima tappa: dove dicono il vento e il prossimo lavoro.",
	},
	["race.troll.quest_complete.w09.020"] = {
		"Qualche graffio me lo sono preso, facendolo. Non cercarli: sono già spariti.",
		"Mi è costato un po' di pelle. La pelle di troll ricresce, quindi non la metto in conto.",
	},
	["race.troll.quest_complete.w09.021"] = {
		"I nostri antenati costruivano imperi e scordavano come si mantiene la parola. I Darkspear sono di meno, e la parola la mantengono.",
		"I Gurubashi avevano oro e templi. Noi abbiamo un villaggio di capanne e un nome di cui la gente si fida. So bene quale dei due preferisco portarmi dietro.",
		"L'impero Gurubashi è marcito per la sua stessa fame. Lavori piccoli e onesti come questo tengono i Darkspear lontani da quella strada.",
	},
	["race.troll.quest_complete.w09.022"] = {
		"Per l'Orda, per i Darkspear, e un pochino per le monete.",
		"Thrall ha dato una casa al mio popolo; il minimo che un troll possa fare è renderla migliore. Fatto.",
		"Qualcuno ha chiesto, un troll ha risposto. L'Orda di Thrall è fatta di piccole risposte come questa.",
	},
	["race.troll.quest_complete.w09.023"] = {
		"Un momento di quiete. Un troll impara a godersi lo spazio tra un lavoro e l'altro, come la pausa tra un'onda e la successiva.",
		"Fatto. Lascio che il momento si posi. Sulla costa impari che il mare fa più rumore proprio prima di calmarsi.",
	},
	["race.troll.quest_complete.w09.024"] = {
		"Questo era l'ultimo pezzo. Se hai altri guai, io ho altra pazienza. Non molta.",
		"Tutto fatto. Non ringraziarmi troppo a lungo: i grazie invecchiano, le monete no.",
	},
	["race.troll.quest_complete.w09.025"] = {
		"Finito. Perfino un pipistrello sa quando smettere di cacciare e restare un po' a testa in giù. Tocca a me.",
		"Lavoro finito. I raptor mangiano e poi sonnecchiano al caldo: c'è della saggezza, nei raptor.",
	},
	["race.troll.quest_progress.w09.001"] = {
		"Una parte è fatta. Il resto mi aspetta come i pesci aspettano la rete. Non che lo sappiano.",
		"Ci sto arrivando. Piano e senza fermarsi, come una canoa controcorrente.",
		"Non è finita, ma non sono {g:bloccato|bloccata}. Con questo un troll ci lavora.",
	},
	["race.troll.quest_progress.w09.002"] = {
		"Questo è tutto. È ora di andare a riscuotere, magari mangiando per strada.",
		"Tutto fatto. Si torna indietro: gambe lunghe, viaggio corto.",
		"Qui ho finito. Qualcuno aspetta, e ai troll non piace far aspettare la gente troppo a lungo.",
	},
	["race.troll.quest_progress.w09.003"] = {
		"conta sulle lunghe dita quello che resta da fare, e resta senza dita meno spesso di prima.",
		"guarda il lavoro che resta con la pazienza di chi pesca aspettando una marea lenta.",
	},
	["race.troll.quest_progress.w09.004"] = {
		"Tutto fatto. Agli spiriti piace un compito riportato indietro intero.",
		"Non resta che consegnare. Strano come la strada del ritorno sembri sempre più corta.",
	},
	["race.troll.reputation_change.w09.001"] = {
		"Adesso hanno più stima di me. Tra i troll, un buon nome corre più veloce di un raptor.",
		"Un po' più di fiducia guadagnata. I Darkspear un tempo erano esuli: sappiamo quanto vale essere accolti.",
		"Il mio nome sta un po' più in alto, per loro. Buon mojo, questo.",
	},
	["race.troll.rest_enter.w09.001"] = {
		"È ora di riposare. Trovo l'angolo più fresco, allungo le gambe fin dove arrivano e le lascio penzolare oltre la fine di qualunque cosa ci sia.",
		"Un posto dove fermarsi. I troll sonnecchiano quasi ovunque, ma ci piacciono un filo d'aria e spazio per i gomiti. Li troverò tutti e due, o mi lamenterò finché non succede.",
		"Riposo. Le mie ossa lunghe si sistemano una dopo l'altra, come un accampamento che si quieta dopo il fuoco.",
	},
	["race.troll.rest_enter.w09.002"] = {
		"si piega sul sedile più vicino a pezzi, come sa fare solo un troll, e si lascia sfuggire un lungo sospiro soddisfatto.",
		"si abbassa in un accovacciamento sciolto, poi giù del tutto, le lunghe membra sparpagliate in ogni direzione.",
	},
	["race.troll.rest_enter.w09.003"] = {
		"Un tetto e un fuoco. Il letto è troppo corto e la stanza troppo calda, ma un troll ha dormito in posti peggiori. Sugli alberi, per lo più.",
		"Al chiuso, con i muri e una porta che si chiude. La lascio socchiusa. Un troll dorme meglio se l'aria si muove.",
	},
]==])

NS:RegisterContextTexts("race:troll", "itIT", "base_dialogues", [==[
	["race.troll.npcd_flightmaster_bye.w09.001"] = {
		"Piega quelle ginocchia e tieniti. All'arrivo potrai sgranchirti, te lo prometto.",
		"Stringi i gomiti. La bestia ha già portato dei troll: si lamenta solo delle gambe.",
	},
	["race.troll.npcd_flightmaster_open.w09.001"] = {
		"La tua gente cavalca i raptor senza pensarci due volte. Questo è solo un raptor con le ali e modi migliori. Sali.",
		"Su, in sella. Occhio alle zanne con le briglie: l'ultimo troll che ho legato ci ha agganciato una fibbia.",
	},
	["race.troll.npcd_flightmaster_route.w09.001"] = {
		"Abbastanza lungo da annoiarsi, a meno di essere un troll: la tua gente trova sempre qualcosa da ridere, là sotto.",
		"Liscio come l'olio, se tieni ferme le gambe. Tutti i troll le lasciano penzolare comunque.",
	},
	["race.troll.npcd_guard_bye.w09.001"] = {
		"Vai pure. Qualunque cosa ti colpisca là fuori, dicono che la tua gente si rimargini prima ancora che si veda il livido.",
		"Buona strada. E tieniti quel ghigno: un troll che smette di sorridere mi preoccupa più di una lancia affilata.",
	},
	["race.troll.npcd_guard_danger.w09.001"] = {
		"I troll si fidano della loro pelle, che si rimargina da sola. D'accordo, ma al veleno non importa quanto guarisci in fretta. Porta qualcosa contro.",
		"Non tutti i troll che incontri per strada sono Darkspear. Certe tribù ti sbudellerebbero piuttosto che salutarti: guarda bene chi hai davanti.",
	},
	["race.troll.npcd_guard_directions.w09.001"] = {
		"Da lassù ti sfugge ben poco, no? Guarda sopra la folla, cerca l'insegna più alta e vai da quella parte.",
		"La tua gente trova la riva dall'odore del sale. Usa il naso allo stesso modo: la forgia sa di ferro, la locanda di stufato.",
		"Con gambe così lunghe arrivi prima che io finisca di spiegare. Sempre dritto, e alla prima svolta chiedi di nuovo.",
	},
	["race.troll.npcd_guard_open.w09.001"] = {
		"Darkspear, eh? La gente di Vol'jin mantiene la parola, da quel che ho visto. Che posso fare per te?",
		"Ho visto troll di altre tribù dalla parte sbagliata di una lancia. Tu non sei di quelli, si capisce. Parla.",
		"Te ne stai lì come se dovessi scattare da un momento all'altro. Calma, nessuno vuole litigare con un troll. Che ti serve?",
	},
	["race.troll.npcd_innkeeper_bye.w09.001"] = {
		"Vai pure. Dicono che i troll guariscano in fretta, ma non metterlo alla prova per farmi un piacere.",
		"Buona strada. E riporta qui quella tua risata: senza un troll questa sala è troppo silenziosa.",
		"Occhio allo stipite, uscendo. Ha già due ammaccature a forma di troll.",
	},
	["race.troll.npcd_innkeeper_news.w09.001"] = {
		"Le carovane da Tanaris raccontano che i Sandfury di Zul'Farrak tornano a razziare le dune. Non è la tua tribù, lo so, ma la gente te lo chiederà lo stesso.",
		"I marinai ai miei tavoli non fanno che parlare di Stranglethorn: vecchie pietre dei Gurubashi, e qualcosa che si muove a Zul'Gurub. I tuoi anziani quel nome lo conoscono meglio di me.",
		"Dalla costa arriva voce che le Echo Isles sono ancora sotto la maledizione di quello stregone pazzo. Mi dispiace: so che era terra dei Darkspear.",
	},
	["race.troll.npcd_innkeeper_open.w09.001"] = {
		"Occhio alla testa con quella trave: l'ho messa all'altezza dei nani, non dei troll. Entra e ripiegati su una panca come puoi.",
		"Abbassati, abbassati. Ogni troll che passa da quella porta dà una lezione all'architrave. Siediti dove ti entrano le ginocchia.",
	},
	["race.troll.npcd_innkeeper_open.w09.002"] = {
		"Un troll! Ho del pesce sul fuoco, se alla tua gente piace ancora bruciacchiato ai bordi. Siedi, siedi.",
		"Entra pure. Tengo una pentola di roba piccante apposta per i troll: gli altri clienti piangono appena l'assaggiano.",
	},
	["race.troll.npcd_innkeeper_rest.w09.001"] = {
		"Prendi il letto lungo in fondo. L'ho fatto fare dopo che un troll aveva dormito coi piedi fuori dalla finestra.",
		"Nel retro c'è un'amaca, se preferisci. La tua gente sembra dormire meglio quando qualcosa dondola.",
	},
	["race.troll.npcd_innkeeper_sit.w09.001"] = {
		"Allunga pure le gambe verso il fuoco, fin dove arrivano. Avviso io gli altri di scavalcarle.",
		"Bene, accomodati. La sala si fa sempre più rumorosa quando si siede un troll: le risate si attaccano.",
	},
	["race.troll.npcd_innkeeper_thanks.w09.001"] = {
		"Figurati. Ti stringerei la mano, ma per farlo come si deve me ne servirebbero tutte e due.",
		"Non serve. Il sorriso di un troll basta e avanza, e il tuo illuminerebbe la sala intera.",
	},
	["race.troll.npcd_merchant_bye.w09.001"] = {
		"Buoni affari. Di' a quelli di Sen'jin che non imbroglio: qualche cliente in più mi farebbe comodo.",
		"Arrivederci. Se quella cinghia cede su braccia così lunghe, riportala e te ne cucio una più lunga.",
		"Stammi bene. E continua con le battute quando tratti: un troll è l'unico cliente che mi fa ridere mentre mi spenna.",
	},
	["race.troll.npcd_merchant_news.w09.001"] = {
		"Il pesce costa poco lungo la costa, dicono i barcaioli. Me lo poteva dire la tua gente: sapete sempre cosa combina il mare.",
		"La pelle di raptor si vende bene, mi dicono. Se un troll volesse mai scambiarne qualcuna, sai a chi rivolgerti.",
	},
	["race.troll.npcd_merchant_open.w09.001"] = {
		"Prendi pure da te sullo scaffale in alto: con braccia come le tue, mi risparmi la scala.",
		"Avanti, guarda pure. La tua gente vede oltre tutto il banco: a un troll non si riesce a nascondere un'occasione.",
	},
	["race.troll.npcd_merchant_open.w09.002"] = {
		"Con i Darkspear ho sempre fatto buoni affari: ridete dei miei prezzi, e poi li pagate lo stesso. Dai un'occhiata.",
		"Un troll al banco, e già col sorriso. Qualunque cosa cerchi, scommetto che la trattativa comincia con una battuta.",
	},
	["race.troll.npcd_merchant_thanks.w09.001"] = {
		"Grazie a te. E raccontami di nuovo quella barzelletta mentre esci: non ho sentito la fine.",
		"Prego. I troll di solito mi ringraziano più con una risata che a parole, quindi mi tengo tutte e due.",
	},
	["race.troll.npcd_merchant_wares.w09.001"] = {
		"Roba col manico lungo, cinghie robuste e stivali di misure che nessun altro chiede. Ai troll ci penso sempre.",
		"Corda, sale, ami da pesca, un paio di buoni coltelli. Qualunque cosa un troll si porti in riva al mare, probabilmente ce l'ho.",
	},
	["race.troll.npcd_trainer_open.w09.001"] = {
		"La tua gente guarisce in fretta, quindi non ci andrò piano. Oggi lividi, e quando spariscono ti resta l'abilità.",
		"Un troll. Braccia lunghe, mani svelte e una risata quando le cose vanno storte. Bene: quest'ultima conta più di tutto.",
	},
]==])
