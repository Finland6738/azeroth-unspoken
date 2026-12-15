-- Base texts in Italian, ADR 0063: the lines of the mage only (a rule that asks exactly this class). One source per
-- pack, context "class:mage": built at login only for a character of this class, let go otherwise (LANG-2). The rules
-- are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("class:mage", "itIT", "base_combat", [==[
	["battle.mage.01"] = {
		"Ho studiato trent'anni per questo momento. Cerca di renderlo interessante.",
		"Dammi un attimo per ricordare la formula. Scherzo. Forse.",
	},
	["battle.mage.02"] = {
		"Le linee del potere si tendono come corde d'arpa. Ascolta la mia canzone.",
		"L'aria sa di temporale e di pergamena. Occhio a cosa respiri.",
	},
]==])

NS:RegisterContextTexts("class:mage", "itIT", "base_spells", [==[
	["buff.mage.01"] = { "Un po' di intelletto in più. Non dirò a nessuno che ne avevi bisogno." },
]==])

NS:RegisterContextTexts("class:mage", "itIT", "base_life", [==[
	["lvl.11"] = {
		"Una nuova formula! E quasi senza sopracciglia bruciate.",
		"Formula nuova imparata. Il libro è sopravvissuto, il tavolo no.",
	},
]==])

NS:RegisterContextTexts("class:mage", "itIT", "base_exploration", [==[
	["muse.mage.01"] = {
		"La magia è come il vino: un po' illumina, troppa ti brucia la casa.",
		"Anni a studiare l'arcano, e ancora non so ripiegare una mappa come si deve.",
	},
]==])

NS:RegisterContextTexts("class:mage", "itIT", "base_social", [==[
	["jest.mage.01"] = {
		"No, non faccio altra acqua. Sì, anche se me lo chiedi gentilmente.",
		"Il prossimo che mi chiede pane evocato diventa una pecora.",
	},
]==])

NS:RegisterContextTexts("class:mage", "itIT", "base_classes", [==[
	["cls.mag.battle.01"] = {
		"Davvero? Non sprecherò neppure una formula difficile.",
		"Non è nemmeno un esercizio da apprendista. Facciamo in fretta.",
	},
	["cls.mag.battle.02"] = {
		"Finalmente un problema degno di una biblioteca intera.",
		"Interessante. Molto interessante. Qualcuno prenda appunti, se sopravvive.",
	},
	["cls.mag.victory.01"] = {
		"Annotazione: il fuoco risolve quasi tutto. Il resto lo risolve più fuoco.",
		"Risultato confermato. L'esperimento è ripetibile, purtroppo per il prossimo.",
	},
	["cls.mag.lowhp.01"] = {
		"Le vesti di seta erano una pessima idea. Lo dico ogni volta.",
		"Nessun libro parlava di questo capitolo. Lo scriverò da {g:solo|sola}, se ne esco.",
	},
	["cls.mag.muse.01"] = {
		"Ogni incantesimo è una domanda rivolta al mondo. A volte il mondo risponde male.",
		"La magia non è difficile. Difficile è non chiedersi cosa succede se tiri un filo in più.",
	},
	["cls.mag.travel.01"] = {
		"Le strade sono per chi non ha studiato.",
		"Camminare? Per due passi? Per carità.",
	},
	["cls.mage.attack.001"] = {
		"Ecco. Scaldati un po'.",
		"Calore, concentrazione, rilascio. Semplice.",
		"Vediamo come ti trovi al caldo.",
	},
	["cls.mage.attack.002"] = {
		"Datti una calmata. Ti stai scaldando troppo.",
		"Un po' fragile, adesso, eh?",
	},
	["cls.mage.attack.003"] = {
		"Dare forma. Tenere. Lasciare andare. Ancora.",
		"La mente sulla formula, non sui denti.",
	},
	["cls.mage.battle.001"] = {
		"Fatti indietro. Mi dispiacerebbe sporcarti con tutto questo.",
		"Vediamo cosa dice la teoria su di te.",
		"Un momento. Sto scegliendo tra caldo e freddo.",
	},
	["cls.mage.battle.002"] = {
		"Ti rendi conto che ho letto più libri di quanti pasti hai fatto tu?",
		"Ti trasformerei in qualcosa di meno pericoloso, ma diventeresti soltanto una pecora molto confusa.",
		"Ah, un esame pratico. Lo scritto mi era andato così bene.",
	},
	["cls.mage.battle.003"] = {
		"Prima la distanza. Un mago che li lascia avvicinare ha scordato la prima lezione.",
		"Mantieni lo spazio tra noi. Quello spazio è la mia armatura.",
		"Respira, concentrati, conta i passi che ci separano. Poi comincia.",
	},
	["cls.mage.battle.004"] = {
		"alza entrambe le mani, e l'aria tra di esse si addensa e scintilla come il fiato su un vetro freddo.",
		"borbotta in fretta una fila di sillabe, e a tutti si rizzano i peli sulle braccia.",
		"fa un passo indietro con improvvisa leggerezza, le dita che già intrecciano, lo sguardo fisso e calmo.",
	},
	["cls.mage.battle.005"] = {
		"Non ho passato anni a studiare per farmi interrompere da te.",
		"Hai interrotto una lezione, e qui a insegnare sono io.",
		"Ultima occasione per andartene. Dopo, smetto di spiegare.",
	},
	["cls.mage.battle.006"] = {
		"Tenetemeli lontani per tre battiti di cuore. Al resto penso io.",
		"Datemi spazio, amici. La prossima parte scalda. O gela. Non ho ancora deciso.",
	},
	["cls.mage.battle.007"] = {
		"Il potere sale così volentieri. È a questo che non devo mai abituarmi.",
		"A ogni scontro l'arcano mi offre un po' più di quanto chiedo. Il resto lo restituisco sempre.",
	},
	["cls.mage.buff.001"] = {
		"Un po' di lucidità in più. Usala per qualcosa che valga la pena: leggere, magari.",
		"Ora penserai un po' più in fretta. Ti prego, non usarla per discutere con me.",
		"Mente più affilata, offre la casa. Niente rimborsi.",
	},
	["cls.mage.buff.002"] = {
		"Che i tuoi pensieri scorrano limpidi e la tua mente resti tua.",
		"Lucidità per il cammino. Il mondo premia chi sa notare le cose.",
	},
	["cls.mage.heal.001"] = {
		"Curare non è mai stata la mia materia. Mi arrangio, e mi lamento.",
		"Nei miei libri non c'è un incantesimo per questo. Pazienza. Va bene tutto quel che funziona.",
		"Un mago che ricuce una ferita. Che nessuno lo metta per iscritto.",
	},
	["cls.mage.heal.002"] = {
		"Posso dar fuoco a un campo da cinquanta passi, e un ginocchio sbucciato mi mette ancora in difficoltà.",
		"Meglio. Non elegante, ma meglio.",
		"Ecco. La cura vera, dopo, la lascio volentieri a qualcun altro.",
	},
	["cls.mage.heal.003"] = {
		"La carne non obbedisce alle formule come il fuoco. Invidio chi la capisce.",
		"Il corpo è l'unica biblioteca che non ho mai studiato davvero. Forse dovrei.",
		"Curare è una magia che rispetto da lontano, come l'orlo di un dirupo.",
	},
	["cls.mage.lowhp.001"] = {
		"Non sta andando come suggerivano gli schemi.",
		"Vorrei presentare un reclamo a chi ha scritto il mio ultimo manuale.",
		"Osservazione: essere colpiti è sgradevole. Ulteriori ricerche superflue.",
	},
	["cls.mage.lowhp.002"] = {
		"Troppo vicino. Decisamente troppo. Allontanarsi, respirare, pensare. Poi vivere.",
		"Ho ancora tanto da leggere. Non così. Non ancora.",
		"La mente è l'unica armatura che abbia mai indossato. Tieni duro, mente. Tieni.",
	},
	["cls.mage.lowhp.003"] = {
		"Non ho finito. Devo ancora scrivere i miei appunti su di te.",
		"Fragile, sì. {g:Finito|Finita}, no.",
		"Le vesti si strappano. La volontà no.",
	},
	["cls.mage.muse.001"] = {
		"Ogni incantesimo che conosco è una porta trovata da qualcun altro. Prima di finire voglio trovarne una mia.",
		"Leggo finché le lettere non nuotano, poi leggo ancora un poco. Le idee buone abitano appena oltre la stanchezza.",
		"L'arcano non premia il talento. Premia la testardaggine, e punisce tutto il resto.",
	},
	["cls.mage.muse.002"] = {
		"L'acqua evocata non sa di niente. Tutto il trucco è lì, e nessuno crede che sia difficile.",
		"Tutti adorano un mago finché non finisce il pane. A quel punto vogliono un fornaio che non si stanca mai.",
		"Ah, il cibo evocato. Sazia, non sa di nulla, e chissà come è sempre colpa mia.",
	},
	["cls.mage.muse.003"] = {
		"Sotto ogni pietra e ogni foglia, lo stesso ronzio. Quasi nessuno lo sente. Io non riesco più a smettere.",
		"Il mondo è tenuto insieme da fili che riesco quasi a vedere. Tira quello sbagliato e si sfilaccia tutto.",
		"C'è un disegno sotto il disegno. Ne ho intravisto il bordo due volte. Passerò la vita a cercare la terza.",
	},
	["cls.mage.muse.004"] = {
		"Ho trasformato nemici in pecore. Pecore, capisci. E nessuno ha mai chiesto cosa ne pensano le pecore.",
		"Il segreto di un portale è non pensare a quello che c'è in mezzo.",
		"Gelo al mattino, fuoco nel pomeriggio, e mal di testa per cena. La giornata di un mago.",
	},
	["cls.mage.muse.005"] = {
		"Il potere è una lanterna in una biblioteca. Utile, bello, e a un attimo di distrazione dal disastro.",
		"La tentazione non è malvagità. È curiosità senza freni. Lo so: ce l'ho.",
		"Ogni mago che ho visto spingersi troppo in là stava allungando una mano. Nessuno cade stando fermo.",
	},
	["cls.mage.muse.006"] = {
		"schiocca le dita distrattamente, e una piccola fiamma compare, osserva il mondo, e si spegne.",
		"traccia qualche linea nell'aria mentre pensa, lasciando un luccichio che dura più del dovuto.",
		"aggrotta la fronte su una pagina di appunti fitti e minuscoli, cancella qualcosa, poi lo riscrive identico.",
	},
	["cls.mage.muse.007"] = {
		"Più imparo, meno sono le persone a cui saprei spiegarlo.",
		"Le lunghe ore sui libri rendono brevi le conversazioni. Non ricordo più come si parla d'altro.",
	},
	["cls.mage.muse.008"] = {
		"Il sapere è l'unica cosa che porto che diventa più leggera quanto più ne ho.",
		"Insegnami qualcosa oggi, mondo. Starò {g:attento|attenta}, promesso.",
	},
	["cls.mage.muse.009"] = {
		"Il fuoco vuole espandersi, il gelo vuole stare fermo. Passo le giornate a impedire a entrambi di averla vinta.",
		"Il gelo è il paziente dei due. Il fuoco non ha mai imparato ad aspettare. Mi piacciono tutti e due, e questo dice qualcosa di me.",
		"L'arcano è il più strano dei tre. Fuoco e gelo sono cose; l'arcano è il motivo per cui le cose sono.",
	},
	["cls.mage.muse.010"] = {
		"Se avessi un soldo per ogni volta che mi chiedono di accendere la pipa, mi comprerei una torre.",
		"No, l'oro non lo so evocare. Se potessi, credi che starei qui fuori?",
		"I maghi sono terribilmente incompresi. Soprattutto perché parlano troppo in fretta.",
	},
	["cls.mage.quest_complete.001"] = {
		"Fatto, e ho dato fuoco a una cosa sola. Per sbaglio.",
		"Concluso. Avrei preferito essere {g:pagato|pagata} in libri, ma vanno bene anche le monete.",
		"Un'altra commissione sbrigata. Ricordami perché non mi sono semplicemente {g:teletrasportato|teletrasportata} qui.",
	},
	["cls.mage.quest_complete.002"] = {
		"Un compito chiuso, e ho imparato due cose che nessuno mi aveva chiesto. Il miglior genere di commissione.",
		"Hanno pagato il risultato. La curiosità me la sono tolta gratis.",
		"Ogni incarico insegna qualcosa, anche quelli noiosi. Questo mi ha insegnato soprattutto la pazienza.",
	},
	["cls.mage.quest_complete.003"] = {
		"scarabocchia una riga in un piccolo taccuino, la sottolinea due volte e lo chiude di scatto.",
		"mette via la ricompensa e, sovrappensiero, evoca una tazza d'acqua per festeggiare.",
		"fa un piccolo svolazzo soddisfatto con la mano, e qualche scintilla scende piano e si spegne.",
	},
	["cls.mage.quest_progress.001"] = {
		"Prima parte risolta. Il resto è solo un'equazione più lunga.",
		"Progressi. Lenti, misurabili e profondamente soddisfacenti, come un buon esperimento.",
	},
	["cls.mage.rezother.001"] = {
		"Non è la mia arte, questa. Respira lo stesso. Ti prego.",
		"Non so guarire, e la morte non è un'aula di lezione. Eppure: su, in piedi.",
		"Svegliati. Non ho voglia di spiegare agli altri che ho fatto del mio meglio.",
	},
	["cls.mage.threat.001"] = {
		"Posso trasformarti in una pecora nel tempo di un battito di ciglia. Facciamo la prova?",
		"Occhio. Ho trasformato creature più coraggiose di te in qualcosa con la lana.",
		"Continua pure. Sto decidendo tra il ghiaccio e la griglia.",
	},
	["cls.mage.threat.002"] = {
		"Conosco parole che disfano le cose. Preferirei non sprecarne una per te.",
		"Vattene. Dicono che il mio caratteraccio e il mio fuoco abitino nella stessa stanza.",
	},
	["cls.mage.victory.001"] = {
		"Ipotesi confermata. Trattenete gli applausi, sono ancora un po' {g:bruciacchiato|bruciacchiata}.",
		"Ed ecco, cari allievi, perché non si interrompe un mago a metà frase.",
		"Elegante? No. Efficace? Molto. Mi accontento.",
	},
	["cls.mage.victory.002"] = {
		"Mana agli sgoccioli, testa che ronza. Sedersi, bere, pensare. In quest'ordine.",
		"Ogni vittoria costa un po' di concentrazione. Per un minuto non servirò a niente, e va bene così.",
		"Fatto. Ora la parte tranquilla, in cui aspetto che i pensieri smettano di rimbombare.",
	},
	["cls.mage.victory.003"] = {
		"spegne con gran dignità una piccola bruciatura fumante sulla manica.",
		"scrolla dai guanti un sottile strato di brina e raddrizza un orlo storto.",
		"soffia sulla punta delle dita come se fossero un po' troppo calde, poi le nasconde nelle maniche.",
	},
	["cls.mage.victory.004"] = {
		"Istruttivo. Lo annoto prima che i dettagli svaniscano.",
		"Ho appena imparato qualcosa. All'altra parte è costato parecchio di più.",
		"Promemoria: ha funzionato. La prossima volta cerca di non sembrare {g:sorpreso|sorpresa}.",
	},
	["cls.mage.victory.005"] = {
		"Il potere è facile da ammirare da dentro. Cerco di ricordare come appare dall'altro capo.",
		"C'è sempre un momento, dopo, in cui il mestiere sembra troppo facile. Di quel momento non mi fido.",
		"Cenere e silenzio. All'arcano non importa da che parte ha servito. Tocca a me preoccuparmene.",
	},
	["cls.mage.victory.006"] = {
		"Tutto qui? Avevo preparato tre formule e me n'è bastata una.",
		"Più che uno scontro, la chiamerei una dimostrazione.",
		"Be'. È durato meno della mia presentazione.",
	},
	["cls.mage.victory.007"] = {
		"Almeno è stato rapido. Me ne sono {g:assicurato|assicurata}. È l'unica gentilezza che questo mestiere conosce in battaglia.",
		"Che spreco. Avrei voluto capire, prima. Adesso non c'è più niente a cui chiedere.",
	},
	["cls.mage.victory.008"] = {
		"Poche parole, una volontà salda, e il caos si mette a sedere. Non me ne stanco mai.",
		"Ecco a cosa servivano le lunghe ore di studio. Ognuna di esse.",
	},
	["cls.mage.buff.w02.01"] = {
		"Un po' di acume in più, applicato. Effetti collaterali: notare le cose e correggere la gente.",
		"Ecco. Ora i pensieri dovrebbero correre un filo più svelti. Cerca di mandarli in una direzione utile.",
	},
	["cls.mage.heal.w02.01"] = {
		"osserva la ferita che si chiude con un sospetto tutto professionale, come se avesse saltato un passaggio della formula.",
		"esamina la pelle risanata, per nulla {g:convinto|convinta} che abbia seguito la procedura corretta.",
	},
	["cls.mage.attack.w06.001"] = {
		"Arcano grezzo. Niente sapore, solo forza.",
		"Mestiere puro, senza aggiunte.",
		"Dritto dalla fonte.",
	},
	["cls.mage.attack.w06.002"] = {
		"Che prenda. Il resto il fuoco lo sa.",
		"Acceso. Ora non mollare la pressione.",
	},
	["cls.mage.attack.w06.003"] = {
		"lascia che il freddo si raccolga nei palmi finché l'aria stessa non diventa bianca, poi lo libera.",
		"manda via il freddo con un gesto breve e piatto, come chi chiude un cassetto.",
	},
	["cls.mage.attack.w06.004"] = {
		"E un'altra. Ho un programma di studi intero.",
		"Formula successiva. Cerca di stare al passo.",
		"Seconda pagina della lezione.",
	},
	["cls.mage.attack.w06.005"] = {
		"Lancia, sposta, lancia. Mai restare dove mi ha lasciato l'ultimo incantesimo.",
		"Mana speso, mana contato. Avanti col prossimo.",
	},
	["cls.mage.battle.w06.001"] = {
		"Una veste, un libro e un brutto carattere. Hai scelto il viandante sbagliato.",
		"Sì, è solo stoffa. No, non ti servirà quanto credi.",
		"Lo so che effetto fa: una veste e niente armatura. Riguarda tra un attimo.",
	},
	["cls.mage.battle.w06.002"] = {
		"Controlla la riserva. Qualunque cosa ci sia nel pozzo, la testa fredda la fa durare.",
		"Prima di tutto il mana. Il nemico lo vedo; la riserva devo sentirla.",
		"Un incantesimo lanciato a metà è mana buttato. Finisci quel che cominci.",
	},
	["cls.mage.battle.w06.003"] = {
		"Fuoco, direi. Oggi non ho voglia di sottigliezze.",
		"Lasciamo stare le formule delicate. Oggi ci vuole qualcosa che bruci.",
		"Qualcosa con dentro la fiamma, direi. Si addice al mio umore.",
	},
	["cls.mage.battle.w06.004"] = {
		"Gelo, stavolta. Hai l'aria di qualcosa che dovrebbe rallentare.",
		"Per questo scelgo il freddo. Con chi si muove piano si discute meglio.",
		"Freddo, allora. Vediamo di toglierti la fretta.",
	},
	["cls.mage.battle.w06.005"] = {
		"Niente fuoco, niente gelo, stavolta. Solo l'arcano, nudo e crudo.",
		"Facciamola in arcano puro. È maleducato, ma è sincero.",
		"Né caldo né freddo, oggi. Solo la forza che sta sotto a entrambi.",
	},
	["cls.mage.battle.w06.006"] = {
		"Se si avvicina: la nova, tre passi indietro, e si ricomincia. Semplice. Ricordati che è semplice.",
		"Lascia che venga. Ghiaccio a terra, e io me ne sto già andando.",
		"Il piano: gelare il terreno, riaprire la distanza, lanciare da lì. Niente improvvisazioni finché il piano regge.",
	},
	["cls.mage.battle.w06.007"] = {
		"Avanti, accorcia le distanze. Io le rimetto a posto.",
		"Carica pure, se vuoi. Quando arrivi, sarò da un'altra parte.",
	},
	["cls.mage.battle.w06.008"] = {
		"traccia nell'aria un rapido sigillo con due dita, che resta sospeso e luminoso per un istante prima di svanire.",
		"si tira le maniche oltre i polsi, come uno scrivano prima di una lunga pagina.",
		"apre una mano, e nel palmo si raccoglie qualcosa che non ha ancora deciso se essere fiamma o gelo.",
	},
	["cls.mage.battle.w06.009"] = {
		"Con uno in corazza ti sarebbe andata meglio. La stoffa picchia più forte.",
		"La veste inganna tutti. Ogni singola volta.",
		"Hai scambiato la stoffa morbida per un bersaglio facile. Errore comune.",
	},
	["cls.mage.battle.w06.010"] = {
		"Un colpo ben assestato e mi piego in due. Quindi niente colpi ben assestati. Tutta la strategia è questa.",
		"La stoffa non ferma niente. Ogni piano che faccio parte da qui.",
		"Accanto a un guerriero sono di carta. Carta che brucia le altre cose, ma pur sempre carta.",
	},
	["cls.mage.battle.w06.011"] = {
		"Ultima occasione per restare su due gambe. Dopo, non garantisco sul numero.",
		"Puoi andartene così come sei, o andartene in forma di bestiame. Scegli, ma in fretta.",
	},
	["cls.mage.battle.w06.012"] = {
		"Piano, piano. Posso trasformarti in qualcosa che morde molto meno.",
		"Tutto questo trambusto. Una pecora non fa mai trambusto. Pensaci.",
	},
	["cls.mage.battle.w06.013"] = {
		"Voi davanti tenete impegnato il nemico; da qui dietro la chiudo io.",
		"Tenete il suo sguardo su di voi un istante. Farò in modo che l'istante sia breve.",
	},
	["cls.mage.battle.w06.014"] = {
		"Il mana è una borsa, non un fiume. Spendilo sapendo che ha un fondo, perché ce l'ha.",
		"Tieni le formule costose per il momento in cui chiudono davvero qualcosa.",
	},
	["cls.mage.battle.w06.015"] = {
		"Vediamo di che pasta sei. E lo dico alla lettera.",
		"Non muoverti. Vorrei studiare meglio la tua composizione. Da una distanza ragionevole.",
		"Curioso. Diamo un'occhiata più da vicino, ma restando esattamente dove sono.",
	},
	["cls.mage.battle.w06.016"] = {
		"Un avversario vero. Bene: tutte le formule che conosco, nell'ordine giusto.",
		"Roba seria. Va bene: mi servirà tutto, e nella sequenza giusta.",
	},
	["cls.mage.battle.w06.017"] = {
		"Probabilmente è troppo per me. Quindi servirà più testa che fortuna.",
		"Fuori dalla mia portata. Mantenere la distanza, non sprecare niente, e andarsene appena gira male.",
	},
	["cls.mage.battle.w06.018"] = {
		"Roba da primo capitolo. Faccio presto.",
		"Basteresti appena per una nota a margine. Non facciamola lunga.",
	},
	["cls.mage.battle.w06.019"] = {
		"La morte l'hai già avuta, eppure sei ancora in giro. Lascia che sistemi io la seconda parte.",
		"Chi ha fatto questo lavoro di rianimazione l'ha fatto male. Lo correggo io.",
	},
	["cls.mage.battle.w06.020"] = {
		"Un elementale. Non sei altro che magia che tiene una forma. Anch'io, nelle giornate buone.",
		"Elemento grezzo, legato male. Quasi ammirerei il lavoro, se non stesse cercando di uccidermi.",
	},
	["cls.mage.battle.w06.021"] = {
		"Ingranaggi e rivetti. Nessuna mente da confondere, dunque. Solo caldo, freddo e pazienza.",
		"Una macchina. Il metallo diventa fragile col freddo e detesta il calore improvviso. Guarda caso, li porto con me tutti e due.",
	},
	["cls.mage.battle.w06.022"] = {
		"Un demone. Conosco il tipo di incantatore che evoca quelli come te. Io sono dell'altro tipo.",
		"Tutta quella furia. Sgradevole, ma anche tu obbedisci alle leggi della magia.",
	},
	["cls.mage.battle.w06.023"] = {
		"lascia scendere il freddo attorno alle dita finché la brina non ricama i polsini della veste.",
		"fa rotolare pigramente una piccola brace sulle nocche, come altri si fanno scrocchiare le dita.",
		"pianta bene i piedi, misura la distanza con un'occhiata e alza una mano come per fare una domanda.",
	},
	["cls.mage.battle.w06.024"] = {
		"Il fuoco è più rapido. Il gelo più sicuro. L'arcano più rumoroso. Scegli, e smetti di ammirare la scelta.",
		"Quale scuola, oggi? Quella che chiude la faccenda prima che arrivi fin qui.",
		"Scegli una scuola e vai fino in fondo. È esitando che i maghi si fanno mordere.",
	},
	["cls.mage.battle.w06.025"] = {
		"Per favore, stai indietro. Dicono che divento {g:pericoloso|pericolosa} quando mi stanno addosso.",
		"Un po' di spazio, se non ti dispiace. Le cose vicino a me tendono a prendere fuoco.",
		"Resta laggiù. È più salutare per te.",
	},
	["cls.mage.battle.w06.026"] = {
		"Non sono {g:uscito|uscita} da dietro i libri per scappare dalla prima cosa che ha un'opinione.",
		"Qua fuori parecchie cose vorrebbero veder cadere chi passa la vita sui libri. Non oggi.",
		"Avrò l'aria di chi vive in biblioteca. Ma anche qui sono di casa.",
	},
	["cls.mage.battle.w06.027"] = {
		"I vecchi maestri dicono che l'arcano dà il meglio proprio quando ne hai più bisogno. Lo dicono come avvertimento.",
		"Attingi solo quel che serve. Il resto del potere può aspettare fuori, per quanto bussi.",
		"Cautela. Il potere costa poco adesso e molto più tardi.",
	},
	["cls.mage.battle.w06.028"] = {
		"Dieci passi, per favore. Rendo al meglio alla distanza di un'aula di lezione.",
		"La distanza perfetta è più o meno dove ti trovi adesso. Non rovinarla.",
		"Più ti avvicini, peggio va. Soprattutto per te.",
	},
	["cls.mage.battle.w06.029"] = {
		"Ti do un avvertimento, che è uno in più di quanti te ne darà il fuoco.",
		"Girati e vattene adesso. Una volta cominciata, la formula si conclude da sola.",
		"Preferirei di no. Mi ci stai costringendo.",
	},
	["cls.mage.battle.w06.030"] = {
		"si tira su le maniche, lancia un'occhiata al nemico e sospira come un precettore davanti a un pessimo compito.",
		"misura la distanza dal nemico con un piccolo cenno preciso, come chi controlla una cifra su un registro.",
	},
	["cls.mage.battle.w06.031"] = {
		"Una scintilla ben piazzata chiude quasi tutte le discussioni. Vediamo se sei l'eccezione.",
		"Oggi ho voglia di fuoco. A te piacerà meno che a me.",
		"Prima una fiammella. Ingrandirla si fa sempre in tempo.",
	},
	["cls.mage.battle.w06.032"] = {
		"Rallentare il nemico, allargare la distanza, poi il lavoro pesante. In quest'ordine, anche quando fa paura.",
		"Tre cose da tenere d'occhio: la distanza, il mana, e la sua prossima mossa.",
		"Attenzione al terreno alle mie spalle. Ogni passo indietro deve pur poggiare da qualche parte.",
	},
	["cls.mage.battle.w06.033"] = {
		"Prima di cominciare: declino ogni responsabilità per bruciature, congelamenti o sorprese improvvise.",
		"Ti avverto: i miei risultati sono ottimi, i miei modi pessimi.",
		"Eventuali reclami vanno presentati per iscritto. Dopo.",
	},
	["cls.mage.battle.w06.034"] = {
		"La veste la vedi. Sai benissimo cosa sta per arrivare. Se hai giudizio, scappa.",
		"Qui fuori non ci sono regole da duello. Nessuno chiama la fine, e io non mi fermo al primo tocco.",
	},
	["cls.mage.battle.w06.035"] = {
		"Se il pozzo si prosciuga, l'Evocazione può riempirlo di nuovo. Meglio non averne bisogno nel mezzo di questo.",
		"Scudo di mana se si avvicina, Evocazione se va per le lunghe. Spero in nessuna delle due.",
	},
	["cls.mage.battle.w06.036"] = {
		"Hai mai affrontato chi fa il mio mestiere? È un'istruzione breve.",
		"Prima volta contro qualcuno come me? Farò una lezione breve e memorabile.",
	},
	["cls.mage.battle.w06.037"] = {
		"Mani ferme. Sillabe pulite. Il resto viene da sé.",
		"Pronuncia chiaro. Con una formula biascicata gli apprendisti finiscono in infermeria.",
	},
	["cls.mage.battle.w06.038"] = {
		"Niente armatura, niente scudo, solo ciò che ho imparato. È più che sufficiente.",
		"Tutto quello che porto è nella testa. Prova a togliermelo.",
		"La veste è solo stoffa. Chi ci sta sotto ha letto parecchio.",
	},
	["cls.mage.battle.w06.039"] = {
		"lancia un'occhiata al nemico, una al terreno che li separa, e comincia a parlare con voce bassa e misurata.",
		"flette le dita una a una, e ognuna lascia dietro di sé un debole crepitio.",
		"allarga i piedi e alza un palmo, e un ronzio sommesso si leva da un punto imprecisato.",
	},
	["cls.mage.battle.w06.040"] = {
		"Ero a metà di un pensiero. Adesso sono {g:irritato|irritata}.",
		"Un attimo fa avevo un'idea ottima. Me l'hai fatta scappare. Imperdonabile.",
	},
	["cls.mage.battle.w06.041"] = {
		"Il primo incantesimo è una domanda. Come reagisce, è la risposta.",
		"Comincia con qualcosa che costa poco, e osserva. Tutto rivela la sua debolezza, se guardi bene.",
	},
	["cls.mage.battle.w06.042"] = {
		"Fuoco, gelo o arcano? Ti lascerei scegliere, ma sceglieresti male.",
		"Tre scuole, e assaggerai quella che mi va di più al momento.",
		"Vediamo quale scuola ti piace di meno.",
	},
	["cls.mage.battle.w06.043"] = {
		"Qualunque cosa succeda, niente corpo a corpo. Il corpo a corpo è dove finisce la gente come me.",
		"Se arriva fino a me, la veste non prenderà le mie difese.",
	},
	["cls.mage.battle.w06.044"] = {
		"Con la parola e la volontà. Cominciamo.",
		"Mente sgombra, mani pronte. Che la lezione abbia inizio.",
		"Fa' attenzione, allora. Questa è la parte pratica.",
	},
	["cls.mage.battle.w06.045"] = {
		"Occhio alle scintille. Alcune sono per te, altre sono solo entusiasmo.",
		"Se l'aria comincia a crepitare, sono io che mi scaldo.",
	},
	["cls.mage.buff.w06.001"] = {
		"traccia in aria una figura rapida, e un pallido luccichio viola si posa come polvere nella luce di una lampada, poi svanisce.",
		"pronuncia piano tre sillabe, e per un attimo l'aria intorno al gesto brilla appena prima che l'incantesimo attecchisca.",
		"descrive un cerchio lento con due dita; l'arcano vi si raccoglie, si accende una volta e scompare.",
	},
	["cls.mage.buff.w06.002"] = {
		"Un piccolo incantesimo, fatto con poco e svanito presto. Il genere che non finisce mai in una storia, e aiuta sempre.",
		"Non tutti gli incantesimi devono fare rumore. Alcuni dei migliori si posano e si mettono al lavoro.",
		"Un po' di mana, ben piazzato. Preferisco spenderlo così che in fuochi d'artificio.",
	},
	["cls.mage.buff.w06.003"] = {
		"Ecco. Lavoro arcano di prima qualità, e nessuno lo vedrà mai.",
		"Invisibile, poco appariscente e assolutamente corretto. Il mio genere di incantesimo preferito.",
		"Un altro incantesimo per cui nessuno mi ringrazierà. È così che si riconoscono quelli utili.",
	},
	["cls.mage.buff.w06.004"] = {
		"Posare un incantesimo su qualcuno è diverso dallo scagliarlo contro un nemico. Va invitato, non imposto.",
		"Protezioni e doni hanno una grammatica più gentile del fuoco. Le stesse parole, con desinenze più morbide.",
		"Il fuoco si pronuncia contro qualcosa. Questo si pronuncia a favore di qualcosa. La differenza sta tutta nel polso.",
	},
	["cls.mage.buff.w06.005"] = {
		"Lucidità, versata come acqua fredda. I contorni del mondo si fanno un po' più netti.",
		"I pensieri si mettono in fila più dritti, come libri rimessi in ordine su uno scaffale.",
		"Un po' più di ingegno nel mondo. Ne ha sempre bisogno.",
	},
	["cls.mage.buff.w06.006"] = {
		"Adesso la testa dovrebbe sembrarti un po' più spaziosa. Cerca di arredarla bene.",
		"Pensieri più affilati per te. Spendili in qualcosa di meglio che preoccuparti.",
		"Adesso la trappola la vedrai un attimo prima. Potrai ringraziarmi allora.",
	},
	["cls.mage.buff.w06.007"] = {
		"{target}, che i tuoi pensieri restino svelti e il tuo giudizio ancora di più.",
		"Una mente lucida per te, {target}. In questo mestiere vale più di un'armatura.",
		"Per te, {target}: un po' più di luce dietro gli occhi.",
	},
	["cls.mage.buff.w06.008"] = {
		"sfiora una fronte con due dita, mormorando, e gli occhi lì sotto per un attimo sembrano accendersi.",
		"pronuncia una breve frase, e un debole bagliore viola passa sulla fronte a cui era destinato.",
		"posa per un attimo una mano su una fronte, e quando la solleva il viso sotto sembra un po' più sveglio.",
	},
	["cls.mage.buff.w06.009"] = {
		"Regalo lucidità con tanta facilità. Peccato che sui rimpianti non funzioni.",
		"Un incantesimo per una mente più acuta. Se solo ce ne fosse uno per una mente più quieta.",
		"Una mente acuta è un dono. Sapere che farne non è qualcosa che posso lanciare.",
	},
	["cls.mage.buff.w06.010"] = {
		"Non muoverti un attimo. Ecco, ora è tuo.",
		"Non badare al formicolio. È dalla tua parte.",
		"Fatto. Non sentirai granché, ma ci sarà quando conta.",
	},
	["cls.mage.buff.w06.011"] = {
		"Amplificare la magia: ogni cura arriva più lontano, e così ogni maledizione. Un incantesimo generoso, senza il minimo giudizio.",
		"Magia più forte, in entrambe le direzioni. Splendida con un buon guaritore vicino, deplorevole contro un branco di incantatori.",
		"Questa protezione fa arrivare più forte ogni incantesimo. Cerco di lanciarla quando a lanciare incantesimi sono gli amici.",
	},
	["cls.mage.buff.w06.012"] = {
		"Smorzare la magia: gli incantesimi nemici arrivano più attutiti. Anche le cure, purtroppo. Niente è gratis.",
		"Una protezione che attutisce. Fuoco e gelo scivolano via un po', e così gli incantesimi gentili. Bisogna scegliere bene le battaglie.",
		"Meno bruciature dagli incantatori nemici, cure più lente da quelli amici. Uno scambio, come tutto in questo mestiere.",
	},
	["cls.mage.buff.w06.013"] = {
		"Questo attutirà qualunque cosa ti scaglino addosso gli incantatori. I guaritori dovranno faticare di più: di' loro che è colpa mia.",
		"Una protezione che attutisce, per te. Gli incantesimi faranno meno male. Anche le cure aiuteranno meno, quindi niente imprudenze.",
		"Tieniti stretta quella protezione. Non ripara dalle spade, solo dai furbi con i libri.",
	},
	["cls.mage.buff.w06.014"] = {
		"Amplificato. Ogni cura su di te conterà di più. Anche le brutte notizie, quindi stai alla larga dagli incantatori.",
		"Ecco. I guaritori adesso ti adoreranno. Anche i maghi nemici, ma in modo meno piacevole.",
	},
	["cls.mage.buff.w06.015"] = {
		"Gli incantesimi che aiutano invecchiano meglio di quelli che feriscono. Nessuno ricorda con affetto una palla di fuoco.",
		"Mi piacciono gli incantesimi silenziosi. Chiedono poco e si lasciano dietro qualcosa che non è cenere.",
		"Di tutto ciò che lancio, è l'incantesimo che meno probabilmente verrà ricordato e che più probabilmente sarà servito.",
	},
	["cls.mage.buff.w06.016"] = {
		"Intelletto, applicato. Il mondo ora è leggermente meglio informato.",
		"Certi giorni la cosa più utile che un mago possa fare è rendere qualcuno un po' meno ottuso.",
		"Acume per il viaggio. Svanisce, che qualcuno lo usi o no.",
	},
	["cls.mage.buff.w06.017"] = {
		"Teste lucide, tutti quanti. Vediamo di non sprecarle.",
		"Brillantezza per tutto il gruppo. Per una volta, provate a pensare nella stessa direzione.",
	},
	["cls.mage.buff.w06.018"] = {
		"conclude il gesto con un piccolo colpo di polso, come uno scrivano che mette il puntino all'ultima lettera.",
		"abbassa la mano piano, come chi posa qualcosa di fragile su un tavolo.",
		"controlla il lavoro strizzando gli occhi con aria critica, annuisce e passa oltre.",
	},
	["cls.mage.lowhp.w06.001"] = {
		"Ah. Ecco dove la stoffa mostra i suoi limiti.",
		"Ed ecco il problema di vestirsi per studiare invece che per combattere.",
		"Lezione ripassata: la stoffa tiene lontano il freddo, e nient'altro.",
	},
	["cls.mage.lowhp.w06.002"] = {
		"Via, adesso. Al resto pensa da più lontano.",
		"Prima fuori portata. Poi l'intelligenza.",
	},
	["cls.mage.lowhp.w06.003"] = {
		"Ghiaccio a terra, e allontanati. Non correre: cammina, che correndo rovini il lancio successivo.",
		"La nova, poi la distanza. Ogni secondo di ghiaccio è un secondo di vita in più.",
		"Ghiaccio, poi fuori portata. La ferita può aspettare.",
	},
	["cls.mage.lowhp.w06.004"] = {
		"D'accordo, mana: adesso i colpi li prendi tu.",
		"Lo scudo, attingendo alla riserva. Costa caro, ma meno che morire.",
	},
	["cls.mage.lowhp.w06.005"] = {
		"Non qui. Non per mano di qualcosa che non sa nemmeno come mi chiamo.",
		"Ho troppi appunti a metà per finire nella polvere.",
		"Non per uno scontro così banale. Merito una fine migliore di questa.",
	},
	["cls.mage.lowhp.w06.006"] = {
		"Mi hai messo alle strette. Pessima idea: è adesso che smetto di essere ragionevole.",
		"Colpiscimi ancora e smetto di stare {g:attento|attenta} con le formule.",
		"Bene. Basta incantesimi educati.",
	},
	["cls.mage.lowhp.w06.007"] = {
		"arretra barcollando di un passo, una mano premuta sul fianco, l'altra che ancora dà forma a un incantesimo.",
		"perde il filo di una formula, lo riprende, e va avanti a denti stretti.",
		"inciampa, l'orlo della veste strappato, e chissà come tiene ancora alzate entrambe le mani.",
	},
	["cls.mage.lowhp.w06.008"] = {
		"Il panico spreca mana. Rallenta le sillabe. Solo lanci puliti.",
		"Un incantesimo sbagliato adesso costa più della ferita. Calma.",
		"Le mani che tremano lanciano storto. Tienile ferme. Ferme.",
	},
	["cls.mage.lowhp.w06.009"] = {
		"Annotazione per chi verrà dopo di me: questa parte la sconsiglio.",
		"Questo esperimento va cancellato. Per intero.",
	},
	["cls.mage.lowhp.w06.010"] = {
		"Il cuore batte più forte della formula. Zittiscilo. Parlaci sopra.",
		"Sangue caldo sulla veste. Il mio. Concentrati lo stesso.",
	},
	["cls.mage.lowhp.w06.011"] = {
		"Questo corpo è già stato rovinato una volta. Non permetterò che succeda di nuovo qui fuori.",
		"La carne morta si strappa come ogni altra. Abbine cura: non ce n'è di ricambio.",
	},
	["cls.mage.lowhp.w06.012"] = {
		"Anche sull'orlo, chi fa magia ha ancora delle parole. Ecco le mie.",
		"Tutto quel che mi resta va nel prossimo incantesimo.",
		"Mi restano le ultime pagine. Che siano buone.",
	},
	["cls.mage.lowhp.w06.013"] = {
		"Scegli adesso: un'ultima grossa scommessa, o una ritirata prudente finché si può.",
		"Da qui in poi ogni incantesimo deve contare. Potrebbe non esserci un secondo tentativo.",
		"Un incantesimo per chiuderla o un passo per scappare. Non c'è tempo per entrambi.",
	},
	["cls.mage.lowhp.w06.014"] = {
		"Un aiutino, qui? La biblioteca ambulante sta andando a pezzi.",
		"Chi sa curare, da questa parte! Serve a chi veste di stoffa. Sì, a me.",
	},
	["cls.mage.lowhp.w06.015"] = {
		"ondeggia, sbatte forte le palpebre e tira fuori l'incantesimo successivo parola per parola.",
		"cade su un ginocchio, poi si rialza, mormorando ancora la formula.",
	},
	["cls.mage.lowhp.w06.016"] = {
		"Per la cronaca, la mia costituzione è da biblioteca, non da questo.",
		"Ecco perché i maghi stanno dietro. Vorrei tornarci.",
	},
	["cls.mage.lowhp.w06.017"] = {
		"Lana. Fanne una pecora, e usa quei secondi per pensare.",
		"La pecora, adesso. Poi bende, pozioni, quel che c'è. Prima compra il tempo.",
	},
	["cls.mage.muse.w06.001"] = {
		"Certe pagine le ho lette una dozzina di volte, e alla tredicesima mi dicono ancora qualcosa di nuovo. Non so se dipenda dal libro o da me.",
		"Continuo a rileggere lo stesso capitolo sulle protezioni. Lui non è cambiato. Io sì, un poco, ogni volta.",
		"Un buon libro di incantesimi non finisce quando lo finisci. Aspetta che tu diventi qualcuno capace di leggerlo davvero.",
	},
	["cls.mage.muse.w06.002"] = {
		"L'arcano non tenta come pensa la gente. Non sussurra. Rende soltanto l'incantesimo successivo un po' più facile del precedente, e lascia che le conclusioni le tragga tu.",
		"Nessuno ti avverte che il potere somiglia al buon senso. Ogni passo in più, sul momento, sembra perfettamente ragionevole.",
		"I maestri in città dicono che il mestiere divora chi lo ama troppo. Io lo amo esattamente quanto basta. Me lo ripeto spesso.",
	},
	["cls.mage.muse.w06.003"] = {
		"Questa settimana ho evocato abbastanza acqua da farci galleggiare una barca. All'acqua nessuno ha detto grazie.",
		"Acqua fresca, dal nulla, a richiesta. E c'è ancora chi chiede se è stata bollita.",
		"L'acqua evocata è pulitissima. Più di qualsiasi pozzo da cui tu abbia mai bevuto. Smettila di annusarla.",
	},
	["cls.mage.muse.w06.004"] = {
		"Quando il mana si abbassa, il mondo si appiattisce, come una melodia suonata senza le note basse. Ho imparato ad accorgermene prima che arrivi a quel punto.",
		"Restare a secco non fa male, esattamente. È come cercare una parola che usi ogni giorno e non trovarci niente.",
		"Senza mana sono solo qualcuno in tunica con parecchie opinioni. È una lezione di umiltà. Dovrei riceverne più spesso.",
	},
	["cls.mage.muse.w06.005"] = {
		"evoca una pagnotta, la rigira con occhio critico e la mangia comunque.",
		"fa comparire dal nulla una forma di pane e la spezza a metà, porgendo il pezzo più grande a nessuno in particolare.",
		"fa apparire una pagnotta, la saggia con una nocca come un falegname che prova una trave, e sembra {g:soddisfatto|soddisfatta}.",
	},
	["cls.mage.muse.w06.006"] = {
		"Fuoco, gelo, arcano: tre dialetti di una sola lingua. Non ne parlo bene ancora nessuno, ma me la cavo con tutti e tre.",
		"Il fuoco è il più facile da imparare e il più difficile da posare. Il gelo, il contrario. L'arcano è difficile in tutti e due i sensi.",
		"Ogni scuola ha le sue maniere. Il fuoco interrompe, il gelo aspetta il suo turno, l'arcano risponde a una domanda che non avevi fatto.",
	},
	["cls.mage.muse.w06.007"] = {
		"La gente crede che la vita di un mago sia tutta palle di fuoco. È soprattutto leggere caratteri minuscoli con una luce pessima.",
		"Gran parte di questo mestiere sono note a piè di pagina. Nelle storie le note a piè di pagina non le mette nessuno.",
		"La parte spettacolare dura un secondo. Gli altri dieci anni li passi a litigare con un libro.",
	},
	["cls.mage.muse.w06.008"] = {
		"Dalaran ha aperto la sua cupola, si dice, con le riparazioni ancora a metà. Mi piace una città che si fa vedere in abiti da lavoro.",
		"Il Kirin Tor sta ricostruendo, o almeno così dicono gli studiosi. Una città di maghi, spezzata da cose più forti dei maghi. È un pensiero che mi tiene coi piedi per terra.",
		"Qualunque cosa sia successa a Dalaran, i libri sopravvissuti devono valere più dell'oro. Darei molto per un pomeriggio in mezzo a loro.",
	},
	["cls.mage.muse.w06.009"] = {
		"Le ore di studio si lasciano dietro un silenzio particolare. Me lo porto addosso per un po', come un odore di polvere.",
		"Dopo una lunga seduta sui libri, le voci degli altri sembrano troppo forti per un po'. Poi passa. Quasi sempre.",
		"Lo studio è una stanza con una sedia sola. L'ho scelta io, e quasi tutti i giorni la sceglierei di nuovo.",
	},
	["cls.mage.muse.w06.010"] = {
		"Pane e acqua, evocati al momento. Il menù è sempre quello, e sempre quello resterà.",
		"Chi ha fame: c'è pane evocato. Chi è schizzinoso: c'è la strada fino alla prossima locanda.",
		"Non accetto richieste sui sapori. Evocare è un mestiere, non una cucina.",
	},
	["cls.mage.muse.w06.011"] = {
		"L'Evocazione è il riposo più strano che ci sia: stare immobili mentre il mana rientra come acqua in una cisterna asciutta.",
		"Quando evoco smetto per un po' di essere una persona e divento un recipiente. Non è spiacevole. È proprio questo che mi preoccupa.",
		"Otto secondi di immobilità, e sono di nuovo {g:pieno|piena}. Vorrei che il resto della vita si ricaricasse con tanta cortesia.",
	},
	["cls.mage.muse.w06.012"] = {
		"La gente dice che la metamorfosi è crudele. È l'incantesimo più gentile che conosca. Chiedilo a chiunque ne sia uscito senza un graffio.",
		"Una pecora non porta rancore a lungo. È metà del motivo per cui l'incantesimo funziona così bene.",
	},
	["cls.mage.muse.w06.013"] = {
		"I luoghi antichi trattengono la magia come le pietre trattengono il calore del giorno. Se stai {g:fermo|ferma} abbastanza, la senti filtrare fuori.",
		"Certi terreni sembrano affollati di vecchi incantesimi, altri spazzati via. Non ho mai capito come distinguerli, e continuo a provarci.",
		"In questo mondo ci sono punti in cui l'aria sembra più sottile per la mente, come se qualcuno ne avesse speso tutta la magia tanto tempo fa senza mai restituirla.",
	},
	["cls.mage.muse.w06.014"] = {
		"Posso accendere un fuoco da campo con una parola. Mi porto comunque dietro l'acciarino, per rispetto della tradizione. E per quando sono {g:stanco|stanca}.",
		"Accendere un fuoco con la magia è facile. Accenderne uno piccolo, quello è il corso avanzato.",
		"Chiedi a un mago di accendere una candela e scoprirai quanta padronanza di sé abbia davvero.",
	},
	["cls.mage.muse.w06.015"] = {
		"Ogni incantesimo prende qualcosa da chi lo lancia. Di solito è solo mana. I maestri avvertono che a volte è più difficile dire cosa fosse.",
		"Il mestiere tiene un registro che non so leggere. Spero solo che alla fine i conti tornino a mio favore.",
		"I maghi anziani hanno una stanchezza tutta loro, come se avessero prestato qualcosa anni fa e non l'avessero più riavuto.",
	},
	["cls.mage.muse.w06.016"] = {
		"volge una mano col palmo in su e vi lascia ruotare sopra un minuscolo granello di gelo, lento, come un pensiero che viene soppesato.",
		"disegna un cerchio nell'aria con un dito; per un istante resta lì sospeso, viola e preciso, poi si disfa.",
		"mormora una sola sillaba e guarda l'aria davanti a sé tremare, poi quietarsi.",
	},
	["cls.mage.muse.w06.017"] = {
		"I maestri vendono il sapere un incantesimo dopo l'altro, a pagamento. Giusto, immagino. Qualcuno, prima di me, l'ha pagato ben più caro.",
		"Ogni formula nuova costa monete, poi settimane di pratica, poi qualche manica bruciacchiata. Alla fine sembra quasi di averla inventata io.",
		"La prima volta che un incantesimo nuovo funziona, sembra preso in prestito. Alla centesima è mio. A un certo punto, nel mezzo, cambia proprietario.",
	},
	["cls.mage.muse.w06.018"] = {
		"Reagenti, tuniche, libri, lezioni. La magia è un'ottima carriera, se per caso hai già i soldi.",
		"L'arcano è gratis. Tutto quello che serve per usarlo come si deve costa un patrimonio.",
		"Ci sarà pure un mago che si arricchisce, chissà dove. Vorrei conoscerlo e chiedergli come fa.",
	},
	["cls.mage.muse.w06.019"] = {
		"Stoffa e pensiero: è tutto ciò che sta fra me e i denti del mondo. Quasi sempre basta. Gli altri giorni cerco di non contarli.",
		"Ho scelto il mestiere che tiene le spalle al muro e lo sguardo lontano. I più coraggiosi scelgono altrimenti. Io sono ancora qui.",
		"Quelli in armatura ridono della stoffa. Però stanno davanti, ed è lì che di solito le risate finiscono.",
	},
	["cls.mage.muse.w06.020"] = {
		"Gli studiosi scrivono di linee di potere che scorrono sotto la terra come vene sotto la pelle. Credo di averne sentita una, qualche volta: una spinta sotto i piedi, come una corrente intorno alle caviglie.",
		"Sotto tutta questa terra le antiche correnti scorrono ancora. Il mestiere sta nell'imparare a berne senza farsi trascinare via.",
		"La magia più profonda del mondo non sta in nessuna torre. Sta sotto i piedi, e aspetta con pazienza da moltissimo tempo.",
	},
	["cls.mage.muse.w06.021"] = {
		"Sparire e ricomparire venti passi più avanti è meraviglioso. Vorrei solo poter scegliere dove atterrare.",
		"Venti metri, dritto davanti, senza fare domande. Non conosco incantesimo più onesto di questo balzo.",
		"Il segreto del balzo è guardare già dalla parte giusta prima di lanciarlo. Tutto il resto sono dettagli.",
	},
	["cls.mage.muse.w06.022"] = {
		"Mi esercito ancora sui primi incantesimi che ho imparato, quelli piccoli. Una crepa nelle fondamenta si vede in ogni piano di sopra.",
		"I maestri sono solo apprendisti che non hanno mai smesso di fare gli esercizi noiosi.",
		"Negli incantesimi facili si nascondono le cattive abitudini. Ci torno sopra con calma, come uno scrivano che torna all'alfabeto.",
	},
	["cls.mage.muse.w06.023"] = {
		"Per combattere indosso un mantello di brina. Nessuno crede a quante monete mi costino le calze di lana.",
		"Brina sulle spalle, brina sulle maniche. Ogni locandiere mi chiede di stare lontano dalla birra.",
		"L'armatura di brina tiene lontani i colpi. Anche le chiacchiere, a dirla tutta.",
	},
	["cls.mage.muse.w06.024"] = {
		"In ogni incantesimo di fuoco c'è un momento in cui vuole andare avanti. Lasciarlo andare è facile. Richiamarlo indietro, quello è il mestiere.",
		"Il fuoco è sincero su ciò che vuole: tutto. Il trucco è non dargli mai ragione.",
		"Il fuoco non tiene il broncio e non perdona. Fra tutti i miei attrezzi è quello che sorveglio più da vicino.",
	},
	["cls.mage.muse.w06.025"] = {
		"Il gelo insegna l'immobilità. Tieni una cosa abbastanza fredda e smette di discutere.",
		"Mi piace il suono del gelo che si forma: uno scricchiolio piccolo e secco, come una decisione presa.",
		"Il freddo è solo assenza di fretta. Gli incantesimi di gelo sono un modo per dire al mondo di aspettare.",
	},
	["cls.mage.muse.w06.026"] = {
		"Il fuoco brucia e il gelo lega, ma l'arcano si limita a riordinare. È quello che mi tiene {g:sveglio|sveglia} a pensare.",
		"L'arcano non ha un colore suo. Lo chiamiamo viola perché dobbiamo pur chiamarlo in qualche modo.",
		"L'arcano puro somiglia all'istante prima che una parola venga detta: tutto è possibile, niente è scelto.",
	},
	["cls.mage.muse.w06.027"] = {
		"Il mio zaino, a peso, è per metà libro di incantesimi. L'altra metà sono appunti sul libro di incantesimi.",
		"Gli altri si portano dietro corda e razioni. Io tre libri, una boccetta d'inchiostro e la vaga speranza di un angolo asciutto dove leggerli.",
	},
	["cls.mage.muse.w06.028"] = {
		"conta in silenzio sulle dita, perde il filo e ricomincia dal pollice.",
		"sfoglia un libretto di appunti, trova la pagina con l'orecchia e la legge muovendo le labbra senza suono.",
		"abbozza uno schema sul retro di un pezzo di pergamena, lo fissa con la fronte aggrottata e aggiunge una freccia che non indica niente di preciso.",
	},
	["cls.mage.muse.w06.029"] = {
		"A volte lancio l'incantesimo più semplice solo per vederlo funzionare. Che funzioni non smette mai di stupirmi.",
		"Avrò lanciato questo trucchetto mille volte, e una parte di me si ferma ancora a guardare quando riesce.",
		"In quasi tutti i mestieri la meraviglia si consuma. In questo ricresce.",
	},
	["cls.mage.muse.w06.030"] = {
		"Posso essere a casa in dieci secondi, purché casa sia una capitale e abbia comprato la runa.",
		"Il teletrasporto: il modo più veloce di viaggiare, e il più costoso per dimenticare qualcosa alla locanda.",
		"Ogni volta che mi teletrasporto lascio indietro un po' di dignità. E di solito una tazza di qualcosa.",
	},
	["cls.mage.muse.w06.031"] = {
		"I vecchi ammonimenti parlano di maghi che bevevano magia come vino, finché non riuscivano più a smettere. Io conto i bicchieri. Dicono che anche così si comincia.",
		"C'è una fame che il mestiere può svegliare, dicono i maestri, e nessun pane evocato la sazierà mai. Faccio caso a ciò che cercano le mie mani quando non hanno niente da fare.",
		"Certi giorni mi sorprendo a lanciare incantesimi solo per sentire com'è. Allora infilo le mani nelle maniche e aspetto che passi.",
	},
	["cls.mage.muse.w06.032"] = {
		"Con l'incantesimo che rivela la magia vedo le cuciture nascoste del mondo: un sortilegio su un bracciale, una protezione su una porta, una maledizione che nessuno ha confessato. Quasi sempre preferirei non saperlo.",
		"È incredibile quanta parte del mondo sia incantata, se ti prendi la briga di guardare, e quanto poco qualcuno si ricordi di averla incantata.",
	},
	["cls.mage.muse.w06.033"] = {
		"Un giorno scriverò una pagina che qualcun altro dovrà studiare. È tutta qui la mia ambizione.",
		"C'è un incantesimo che ancora nessuno ha scoperto. Ho intenzione di trovarmi nei paraggi quando salterà fuori.",
		"Mi basterebbe il mio nome a margine di un buon libro. Non in copertina: è a margine che si fa il vero lavoro.",
	},
	["cls.mage.muse.w06.034"] = {
		"Sedersi, evocare, bere, aspettare. Il ritmo della giornata di un mago ha più pause di quanto si ammetta.",
		"Metà di questo mestiere consiste nel sedersi con una bevanda evocata, aspettando che la mente si riempia di nuovo.",
		"Combattere, poi bere. Combattere, poi mangiare. Non c'è gloria in tutto questo, ma non si può nemmeno saltare.",
	},
	["cls.mage.muse.w06.035"] = {
		"Tutto quello che possiedo sa un po' di bruciaticcio. Ho smesso di scusarmene.",
		"Le mie tuniche hanno più forellini di bruciatura che bottoni. Io la chiamo aerazione.",
	},
	["cls.mage.muse.w06.036"] = {
		"Un incantesimo è metà significato e metà suono. Azzecchi il significato e sbagli il suono, e non succede niente; o peggio, succede qualcosa.",
		"Le sillabe di una formula sono più antiche di chiunque le pronunci. Cerco di dirle con educazione.",
	},
	["cls.mage.muse.w06.037"] = {
		"Dicono che il padrone di Naxxramas fosse un tempo un rispettato mago di Dalaran, andato a cercare nei libri sbagliati. Ogni studente dovrebbe sentire quella storia una volta l'anno.",
		"La negromanzia del Flagello cominciò con un mago che voleva sapere di più, dicono i vecchi studiosi. Anch'io voglio sapere di più. Ci penso.",
	},
	["cls.mage.muse.w06.038"] = {
		"Studio l'arcano, non sono un pozzo. Anche se ammetto che la differenza si vede sempre meno.",
		"Se qualcun altro mi porge una borraccia vuota senza dire una parola, gli evoco una nuvoletta piccola piccola.",
	},
	["cls.mage.muse.w06.039"] = {
		"La gente fa un mezzo passo indietro davanti a un mago, anche la gente amichevole. Non lo fa apposta. Farei lo stesso.",
		"Quando parlo, la gente mi guarda le mani. Ho smesso di gesticolare troppo. Le conversazioni sono più tranquille.",
	},
	["cls.mage.muse.w06.040"] = {
		"Il coraggio di un mago non fa rumore. Consiste nel restare abbastanza calmi da finire la frase.",
		"La paura fa tremare le mani, e le mani che tremano rovinano le formule. Quindi posso avere paura solo dopo.",
		"I maghi coraggiosi sono quelli che non alzano la voce. Il resto è teatro.",
	},
	["cls.mage.muse.w06.041"] = {
		"Scrivo tutto. Metà non serve a niente, e non riesco mai a capire in anticipo quale metà.",
		"I miei appunti sono un groviglio di frecce, cancellature e parole in tre calligrafie diverse, tutte mie, in giorni diversi.",
		"Se perdessi i miei appunti perderei un anno. Li tengo più stretti delle monete.",
	},
	["cls.mage.muse.w06.042"] = {
		"evoca una tazza d'acqua, la beve in un lungo sorso e ne evoca un'altra senza fermarsi.",
		"si siede un momento con una borraccia evocata in mano e fissa il vuoto, aspettando che la mente {g:lo|la} raggiunga.",
		"si massaggia le tempie con due dita, come fa uno studioso dopo troppe pagine.",
	},
	["cls.mage.muse.w06.043"] = {
		"Le gemme di mana: la risposta del mestiere alla domanda «e se potessi tenere un pensiero di scorta in tasca?»",
		"Mi porto le riserve in una pietruzza che brilla. Prima o poi qualcuno cercherà di comprarla come gioiello, e non so se dirò di no.",
	},
	["cls.mage.muse.w06.044"] = {
		"Un bollitore bolle col fuoco, un mulino gira col vento. La magia fa le stesse cose, solo senza chiedere il permesso.",
		"Togli le tuniche e il gergo, e la magia è solo persuasione. Il mondo è ragionevole, se parli la sua lingua.",
	},
	["cls.mage.muse.w06.045"] = {
		"Con la caduta lenta ogni dirupo diventa un invito. Sto imparando a declinarne la maggior parte.",
		"Con una piuma e le parole giuste scendo giù come una foglia. Poco dignitoso, ma {g:tutto intero|tutta intera}.",
	},
	["cls.mage.muse.w06.046"] = {
		"Potrei incendiare un fienile da dove mi trovo. Saperlo, ogni singolo giorno, e scegliere di non farlo: questa è la vera disciplina.",
		"Il mestiere ti dà i mezzi per rovinare le cose prima di insegnarti perché non dovresti. L'ordine andrebbe invertito.",
		"Distruggere è la prima cosa che il mestiere impara a fare bene, e l'ultima di cui dovrebbe andare fiero.",
	},
	["cls.mage.muse.w06.047"] = {
		"Tieni, prendine un po'. Il pane evocato è l'unico regalo che posso sempre permettermi.",
		"Hai fame? Ho del pane, fatto un attimo fa. È la cosa meno magica che faccio, e la più gradita.",
	},
	["cls.mage.muse.w06.048"] = {
		"La concentrazione è un muscolo che nessuno vede. A fine giornata il mio fa più male delle gambe.",
		"Tenere fermo un incantesimo mentre il mondo ti urla addosso: tutto l'addestramento è qui. Il resto è vocabolario.",
	},
	["cls.mage.muse.w06.049"] = {
		"Chiedi a un soldato cos'è la magia e ti risponderà «urlare all'aria». Non ha tutti i torti, ed è proprio questo che irrita.",
		"Ogni spadaccino pensa che la magia sia la via facile. Provino loro a ricordare quaranta sillabe in fila mentre qualcosa li insegue.",
	},
	["cls.mage.muse.w06.050"] = {
		"La morte mi ha tolto molto, ma mi ha lasciato le formule. La mente ha conservato i suoi libri quando il corpo ha perso il calore.",
		"Niente respiro da calmare, nessun battito da placare. La non-morte ha fatto di me {g:un incantatore molto ordinato|un'incantatrice molto ordinata}.",
		"I vivi temono che le mani tremino. Le mie non tremano più dalla tomba. Una piccola grazia dentro una grande sventura.",
	},
	["cls.mage.muse.w06.051"] = {
		"I vecchi della tribù si fidano più dei loa e del vudù che di qualsiasi libro. Io mi fido del libro. Il rispetto dei vecchi lo conservo comunque.",
		"I maghi Darkspear sono pochi, dicono. Pochi va bene. Pochi vuol dire che nessun altro ha letto i miei libri prima di me.",
	},
	["cls.mage.muse.w06.052"] = {
		"Gli altri gnomi costruiscono macchine. Io costruisco formule. In fondo è lo stesso lavoro, con meno bulloni da perdere.",
		"I maghi gnomi hanno la fama di essere piccoli di statura e grandi nelle esplosioni. Conto di meritarmene solo metà.",
	},
	["cls.mage.muse.w06.053"] = {
		"Stormwind tollera i suoi maghi come una casa tollera una stufa: grata del calore, in ansia per le pareti.",
		"Il Mage Quarter di Stormwind è il posto silenzioso più rumoroso che conosca. Ogni finestra sta studiando qualcosa.",
	},
	["cls.mage.muse.w06.054"] = {
		"Se mai qualcuno mi chiedesse di insegnargli, comincerei da come si ferma un incantesimo, non da come si comincia.",
		"La prima cosa che insegnerei a un apprendista: i libri sono pazienti, l'arcano no. Sappi sempre con chi stai parlando.",
	},
	["cls.mage.muse.w06.055"] = {
		"Il pane evocato sa di un forno che conosci solo per sentito dire. Abbastanza vicino da consolare, abbastanza lontano da sembrare strano.",
		"Ho cominciato a salare il pane evocato. Una piccola ribellione. Aiuta.",
	},
	["cls.mage.muse.w06.056"] = {
		"I libri più antichi dicono che l'arcano sia piovuto nel mondo da qualche luogo ben oltre il cielo. Non so se crederci, ma mi sorprendo a guardare in alto.",
		"Certi studiosi sostengono che la magia sia più antica del mondo che attraversa. Se è così, siamo tutti ospiti in casa sua.",
	},
	["cls.mage.muse.w06.057"] = {
		"I kaldorei guardano i maghi come se ricordassero qualcosa che noi abbiamo dimenticato. Gli studiosi dicono che è così: un pozzo, una regina e un mondo spezzato.",
		"Chiedi a un druido di Darnassus cosa pensa dell'arcano e guarda il suo viso chiudersi come una porta. Hanno le loro ragioni, mi dicono, più antiche di qualsiasi regno.",
	},
	["cls.mage.muse.w06.058"] = {
		"Le tuniche sono splendide per studiare e pessime per le scale, il fango, i cavalli e la corsa. Quindi: splendide per studiare.",
		"I pantaloni sarebbero più pratici. Ma allora chi capirebbe che sono {g:un mago|una maga}? Le scintille, immagino.",
	},
	["cls.mage.muse.w06.059"] = {
		"Aprire un portale per gli altri è una fiducia strana. Entrano nel nulla perché ho detto io che era sicuro.",
		"Il portale è l'unico incantesimo che lancio dentro cui altri camminano. Controllo il lavoro due volte.",
	},
	["cls.mage.muse.w06.060"] = {
		"si fa immobile, gli occhi socchiusi, come se ascoltasse una conversazione nella stanza accanto.",
		"si ferma a metà passo e inclina la testa, l'attenzione catturata da qualcosa che nessun altro percepisce.",
	},
	["cls.mage.muse.w06.061"] = {
		"Una vita è troppo corta per una sola scuola, figuriamoci per tre. Cerco di non fare quel conto troppo spesso.",
		"Per quanto tempo mi venga concesso, avrò letto forse un decimo di ciò che vale la pena leggere. L'aritmetica non perdona.",
	},
	["cls.mage.muse.w06.062"] = {
		"Spendo il mana come un viaggiatore prudente spende le monete: un po' per ciò che serve, niente per ciò che fa solo scena.",
		"Ogni incantesimo ha il suo prezzo in mana, e il conto arriva sempre nel momento peggiore. Così ne tengo sempre un po' da parte.",
	},
	["cls.mage.muse.w06.063"] = {
		"Anche Lordaeron aveva i suoi maghi, e torri, e biblioteche. Le rovine non dicono quali libri siano bruciati. Me lo chiedo lo stesso.",
		"Le guerre bruciano per prime le biblioteche. Chiunque vinca, a perdere sono gli studiosi.",
	},
	["cls.mage.muse.w06.064"] = {
		"Per una mente paziente, il mondo è una biblioteca che non chiude mai.",
		"Il sapere raddoppia quando lo si condivide. È la mia scusa per parlare così tanto.",
	},
	["cls.mage.muse.w06.065"] = {
		"Certe mattine mi sveglio con mezza formula in testa e passo la giornata a dare la caccia all'altra metà.",
		"Le idee migliori arrivano mentre faccio tutt'altro: allacciarmi gli stivali, girare una pentola. L'arcano ha il senso dell'umorismo.",
		"Ho risolto più problemi per strada che a un tavolo. Camminare scuote i pensieri.",
	},
	["cls.mage.muse.w06.066"] = {
		"Ti serve qualcosa di fresco? Col freddo me la cavo bene. Anche col caldo. È col tiepido che vado in crisi.",
		"Posso raffreddarti la bevanda, la minestra o il nemico. Scegline uno: sto risparmiando mana.",
		"Ghiaccio nella birra? Uno spreco di una formula come si deve, e lo faccio lo stesso.",
	},
	["cls.mage.muse.w06.067"] = {
		"Gli studiosi dicono che fu la magia, usata con troppa leggerezza, ad attirare per prima lo sguardo della Legione su questo mondo. Ogni incantesimo che lancio è una piccola lampada in un campo molto buio.",
		"Se le antiche cronache dicono il vero, i demoni vennero perché il mondo brillava troppo di magia. Io tengo i miei incantesimi modesti. Mi sembra il minimo.",
	},
	["cls.mage.muse.w06.068"] = {
		"Troppo arcano lascia in fondo alla lingua un sapore di monete vecchie. Ho imparato a fermarmi al primo accenno.",
		"Quando la mente è stata spinta troppo in là, i colori si assottigliano ai bordi. È il segnale per sedersi e smettere di fare {g:il furbo|la furba}.",
		"L'arcano ha una sua stanchezza: non nelle gambe, ma dietro gli occhi, dove abita il pensiero.",
	},
	["cls.mage.muse.w06.069"] = {
		"fa rotolare una fiammella sulle nocche come una moneta, avanti e indietro, poi chiude il pugno e la fiamma sparisce.",
		"accende la punta di un dito come una candela, ne studia la fiamma per un istante, poi la spegne fra due dita.",
		"lascia che un sottile nastro di brina si avvolga attorno al polso, lo guarda sciogliersi e si asciuga il polso sulla manica.",
	},
	["cls.mage.muse.w06.070"] = {
		"Spezzare l'incantesimo di un altro è come finirgli la frase al posto suo, con maleducazione, a metà. Mi diverte più del dovuto.",
		"C'è una strana intimità nel leggere l'incantesimo di qualcuno abbastanza in fretta da spezzarlo. Per un istante, in due, sappiamo esattamente cosa voleva dire.",
	},
	["cls.mage.muse.w06.071"] = {
		"Il guaio di essere intelligenti è che tutti se lo aspettano ogni volta. Vorrei un pomeriggio di stupidità al mese.",
		"Essere chi sa le cose stanca. A volte preferirei essere chi porta le casse.",
	},
	["cls.mage.muse.w06.072"] = {
		"Il mana si muove come l'acqua: trova i punti bassi, riempie ciò che è vuoto e consuma qualunque cosa gli si opponga abbastanza a lungo.",
		"Penso alle mie riserve come a un pozzo. Se attingi troppo in fretta, tiri su fango.",
	},
	["cls.mage.quest_complete.w06.001"] = {
		"Un'altra commissione finita. Finisce nel taccuino, fra una ricetta per l'inchiostro e una teoria che non sono {g:pronto|pronta} a mostrare a nessuno.",
		"Fatto. Il taccuino guadagna una riga, e la riga un punto interrogativo, perché non sono ancora {g:sicuro|sicura} del perché abbia funzionato.",
		"Finito, e archiviato. La mia memoria è una biblioteca, e ogni incarico ha il suo scaffale, per quanto piccolo.",
	},
	["cls.mage.quest_complete.w06.002"] = {
		"{g:Pagato|Pagata}, o quasi. I reagenti non si comprano da soli.",
		"Qualunque cosa valga, nella mia testa l'ho già spesa in reagenti.",
		"La mia borsa ti ringrazia. Il sacchetto dei reagenti ancora di più.",
	},
	["cls.mage.quest_complete.w06.003"] = {
		"accoglie i ringraziamenti con un piccolo inchino e un lieve crepitio di scintille da una manica.",
		"china il capo con garbo, poi si spazzola via dal polsino qualche scintilla vagante prima di stringere la mano.",
		"annuisce una volta, come uno studioso davanti a una risposta giusta, e volta pagina verso ciò che viene dopo.",
	},
	["cls.mage.quest_complete.w06.004"] = {
		"Compito svolto. Adesso una tazza d'acqua evocata e cinque minuti senza essere utile a nessuno.",
		"E anche questa è fatta. Mi siedo, bevo qualcosa che ho fatto dal nulla, e lascio che la testa smetta di far di conto.",
		"Finito. Il mana può tornare con calma: per il momento nessuno mi insegue.",
	},
	["cls.mage.quest_complete.w06.005"] = {
		"Noterai che è tutto ancora in piedi. Vorrei che lo si scrivesse in qualunque rapporto.",
		"Nemmeno una bruciatura. Mi sono {g:trattenuto|trattenuta} parecchio. Dillo in giro.",
		"Lavoro pulito, e nessuno è stato trasformato in niente. Prego.",
	},
	["cls.mage.quest_complete.w06.006"] = {
		"Il compito in sé era semplice. Ciò che ho notato lungo la strada mi farà pensare per giorni.",
		"Le commissioni sono una scusa per guardare da vicino un mondo che altrimenti conoscerei solo dai libri.",
		"Lavoro ordinario, fatto bene. Non tutto deve essere una scoperta, anche se ne ho cercata una lo stesso.",
	},
	["cls.mage.quest_complete.w06.007"] = {
		"Se qualcos'altro dovesse richiedere una mente ferma e un po' di fuoco, mandami a chiamare.",
		"Se il prossimo problema va oltre una spada, chiedi pure a me.",
		"Chiamami ancora. Costo meno di una torre piena di maestri e rispondo prima.",
	},
	["cls.mage.quest_complete.w06.008"] = {
		"Mi hanno {g:ringraziato|ringraziata} per il risultato senza chiedere come. Meglio così. Non so se saprei spiegarlo con delicatezza.",
		"La gratitudine ha sempre un sapore strano quando il lavoro l'ha fatto la magia. A nessuno piace guardare troppo da vicino i mezzi.",
	},
	["cls.mage.quest_complete.w06.009"] = {
		"Non male per qualcuno in tunica, eh? La tunica la sottovalutano tutti.",
		"I maghi sembrano fragili finché il lavoro non è finito. Dopo sembrano solo compiaciuti.",
		"La prossima volta fidati un po' prima della tunica.",
	},
	["cls.mage.quest_complete.w06.010"] = {
		"infila la ricompensa in una tasca già affollata di appunti piegati e di una penna d'oca che ha visto giorni migliori.",
		"fa spazio alla ricompensa spostando un libretto da una tasca all'altra, e poi di nuovo indietro.",
		"osserva la ricompensa con l'interesse cortese di chi ne sta calcolando il valore in reagenti.",
	},
	["cls.mage.quest_complete.w06.011"] = {
		"Per cena avranno dimenticato il mio nome. Il lavoro resterà fatto. Con quest'ordine delle cose ho fatto pace.",
		"Nessuno ricorda chi ha sistemato una cosa, solo che è sistemata. I maghi dovrebbero esserci abituati, ormai.",
	},
	["cls.mage.quest_complete.w06.012"] = {
		"Tutto fatto! Qualcuno ha fame? Ho voglia di evocare qualcosa per festeggiare.",
		"Finito. Pane per tutti, offro io. Be', offre l'arcano.",
	},
	["cls.mage.quest_complete.w06.013"] = {
		"Gli incantesimi sono la parte facile di ogni commissione. Trovare la persona giusta, fare la domanda giusta: è lì che inciampo.",
		"Metà di ogni incarico è parlare con la gente. I maestri questo non l'hanno mai insegnato.",
		"Preferirei affrontare tre elementali piuttosto che uno scrivano col suo registro. Comunque: fatto.",
	},
	["cls.mage.quest_complete.w06.014"] = {
		"chiude gli occhi per un istante, come chi rimette al suo posto sullo scaffale una pagina finita.",
		"rilassa le spalle, e la brina leggera rimasta attaccata alle maniche svanisce.",
		"si guarda le mani, che finalmente hanno smesso di ronzare, e le intreccia dietro la schiena.",
	},
	["cls.mage.quest_complete.w06.015"] = {
		"La prossima volta che ti serve un mago, dammi la parte interessante. Le corse avanti e indietro le lascio a qualcun altro.",
		"Anni di studio, ed eccomi a sbrigare commissioni. I miei maestri sarebbero tanto fieri. O perplessi.",
		"In tutta la faccenda, neanche una questione arcana. Sono quasi {g:deluso|delusa}.",
	},
	["cls.mage.quest_complete.w06.016"] = {
		"Una piccola cosa rimessa a posto. Oggi il mondo non aveva bisogno di un grande incantesimo; aveva bisogno di questo.",
		"Non ogni cosa buona è un grande incantesimo. A volte è solo trovarsi dove qualcuno aveva bisogno di una mano.",
	},
	["cls.mage.quest_complete.w06.017"] = {
		"Un compito finito lascia sempre dietro di sé una piccola domanda, come una briciola sul tavolo. Non riesco mai a lasciarla lì.",
		"La risposta che volevano era semplice. La domanda che ci stava sotto no. Quella la tengo per me.",
	},
	["cls.mage.quest_complete.w06.018"] = {
		"Un'altra pagina nel registro. Piccola, ma scritta di mio pugno.",
		"Il lavoro è fatto, e fatto bene. È l'unica firma di cui un mago abbia bisogno.",
		"Si dica pure che ho finito ciò che avevo cominciato, fino all'ultima riga.",
	},
	["cls.mage.quest_complete.w06.019"] = {
		"evoca una borraccia d'acqua, ne beve un lungo sorso e offre il resto, con un cenno del capo, a chi è più vicino.",
		"si siede sulla prima superficie piana che trova, evoca una tazza e la beve piano, come una ricompensa meritata.",
	},
	["cls.mage.quest_complete.w06.020"] = {
		"Ogni compito finito rende il libro degli incantesimi un po' più pesante, nel senso buono. Come una dispensa piena.",
		"L'esperienza è l'unico reagente che nessuno può venderti. Oggi ne ho raccolto un po' di più.",
	},
	["cls.mage.quest_complete.w06.021"] = {
		"Vorrei una ricevuta. I maghi tengono nota di tutto, e mi dispiacerebbe cominciare proprio ora a essere {g:distratto|distratta}.",
		"Annota pure nel tuo registro: completato da {g:un mago|una maga}, in orario, più o meno {g:intero|intera}.",
	},
	["cls.mage.quest_complete.w06.022"] = {
		"Alla fine nessuno ingaggia un mago per la magia. Lo ingaggia per la pazienza. La magia viene in più.",
		"A chiudere questo incarico non è stato un incantesimo. È stato stare {g:fermo|ferma} abbastanza a lungo da pensare. È questo il vero addestramento.",
		"I maestri non mi avevano detto che quasi tutto il mio lavoro sarebbe stato ascoltare. Avrebbero dovuto.",
	},
	["cls.mage.quest_complete.w06.023"] = {
		"Contarla? No. I maghi contano le formule, non le monete. Anche se ammetto di aver dato un'occhiata.",
		"Grazie. Farò finta che non finisca dritto da un sarto per sostituire la manica che ho bruciacchiato.",
		"Gentile da parte tua. Entro fine settimana sarà diventato tutto candele e inchiostro.",
	},
	["cls.mage.victory.w06.001"] = {
		"Dimostrazione pratica. La mia preferita.",
		"Ecco fatto. Se qualcuno chiede, era tutto previsto dalla teoria.",
		"La teoria regge. Lo dirò alla biblioteca.",
	},
	["cls.mage.victory.w06.002"] = {
		"Acqua evocata, un posto dove sedersi e qualche minuto di niente. Ecco la mia ricompensa.",
		"Il mana torna a sorsi. Non si può affrettarlo, e non ci provo nemmeno.",
		"L'acqua evocata non disseta mai del tutto, ma ce n'è sempre dell'altra.",
	},
	["cls.mage.victory.w06.003"] = {
		"si lascia andare a sedere dove si trova, gli occhi socchiusi, in attesa che il potere speso torni a filtrare.",
		"scuote entrambe le mani come per togliersi l'acqua di dosso, e le ultime scintille si spargono e muoiono a terra.",
		"scioglie, una spalla dopo l'altra, la rigidità di chi ha tenuto una formula troppo a lungo.",
	},
	["cls.mage.victory.w06.004"] = {
		"La prossima volta, un'altra scuola. Solo per fare il confronto.",
		"La prossima volta provo in un altro modo. Stesso risultato, immagino, ma più pulito.",
	},
	["cls.mage.victory.w06.005"] = {
		"Non sapeva cosa fossi. Quasi nessuno lo sa, fino alla fine.",
		"È finita con poche sillabe. Dovrebbe pesare più di così.",
		"Non ha mai capito cosa l'abbia colpito. Non sono {g:sicuro|sicura} che sia una grazia.",
	},
	["cls.mage.victory.w06.006"] = {
		"Parole, volontà, e la pazienza di pronunciarle bene. Tutto il mestiere è qui.",
		"Niente male per un topo di biblioteca in veste.",
		"Ecco il mestiere: un po' di sapere, detto al momento giusto.",
	},
	["cls.mage.victory.w06.007"] = {
		"Fammi controllare la veste. Ah. Un altro orlo da ricucire.",
		"Ce l'abbiamo fatta, io e la mia veste. Solo una delle due lo dimostra.",
	},
	["cls.mage.victory.w06.008"] = {
		"Interessante, come si muoveva. Me lo devo ricordare per il prossimo.",
		"Ho speso più mana del necessario. La prossima volta, più parsimonia.",
		"Vale la pena di annotarlo. Non la vittoria: il modo in cui è andata.",
	},
	["cls.mage.victory.w06.009"] = {
		"Dunque, dov'ero {g:rimasto|rimasta}? Più o meno a pagina quaranta.",
		"Torniamo agli appunti. È stata una lunga interruzione.",
	},
	["cls.mage.victory.w06.010"] = {
		"abbassa le mani, e l'aria attorno a loro dimentica pian piano cosa le era stato chiesto.",
		"lascia scivolare dalle dita l'ultimo potere raccolto, come acqua da mani a coppa.",
		"chiude le mani, e il formicolio nell'aria si spegne come una campana che smette di vibrare.",
	},
	["cls.mage.victory.w06.011"] = {
		"Un bell'esemplare. Peccato non essere {g:riuscito|riuscita} a tenerlo intero.",
		"Mi sarebbe piaciuto studiare la cosa più a fondo. Non condivideva il mio entusiasmo.",
		"Avrei preso appunti, ma continuava a muoversi.",
	},
	["cls.mage.victory.w06.012"] = {
		"Voi avete tenuto la linea, io ho chiuso il conto. È così che deve andare.",
		"Grazie di aver fatto da scudo. La stoffa apprezza più di quanto dica.",
	},
	["cls.mage.victory.w06.013"] = {
		"Un attimo fa c'erano vita e furia. Ora c'è una lezione. Questo conto non mi piace.",
		"Qui c'era qualcosa di vivo, e una frase ha messo fine a tutto. Non dovrebbe mai sembrare normale.",
	},
	["cls.mage.victory.w06.014"] = {
		"Fatto. Un minuto di silenzio, per favore. Il mana torna più lentamente se la gente parla.",
		"Un momento. La testa ci mette più dello scontro a calmarsi.",
	},
	["cls.mage.victory.w06.015"] = {
		"si controlla le maniche in cerca di braci per pura abitudine, non ne trova e sembra quasi {g:deluso|delusa}.",
		"si sistema la veste, ne liscia due volte il davanti e si guarda attorno come in attesa del voto di un esaminatore.",
		"spegne un'ultima scintilla ostinata tra pollice e indice, come lo stoppino di una candela.",
	},
	["cls.mage.victory.w06.016"] = {
		"Ecco perché studio. Scontri brevi, più tempo per i libri.",
		"Teoria, ti presento la pratica. Pratica, la teoria. Dovreste parlarvi più spesso.",
	},
	["cls.mage.victory.w06.017"] = {
		"Le mani mi tremano un po'. Lasciale fare. Il loro lavoro l'hanno fatto.",
		"Il dopo è sempre la parte strana: il potere se n'è andato, e resto solo io, in piedi nella mia veste.",
		"La paura arriva dopo. Aspetta sempre che sia tutto finito.",
	},
	["cls.mage.victory.w06.018"] = {
		"Qualcuno si segni il tempo. Voglio migliorarlo.",
		"Più veloce di quanto dica il manuale. Dovrò scrivere all'autore.",
		"È stato rapido? Mi è sembrato rapido. Dovrei cronometrarli per bene.",
	},
	["cls.mage.victory.w06.019"] = {
		"Un buon combattimento si legge come una dimostrazione ben fatta: ogni passaggio segue dal precedente.",
		"Quello scontro aveva una forma. Potrei quasi disegnarla.",
		"Ogni incantesimo rispondeva al precedente. È così che mi piace leggere uno scontro.",
	},
	["cls.mage.victory.w06.020"] = {
		"Una veste è un avvertimento, non un invito. Fallo sapere in giro.",
		"Dillo agli altri: chi va in stoffa morde.",
	},
	["cls.mage.victory.w06.021"] = {
		"Aggiungilo agli appunti: avvicinamento, reazione, esito. Una pagina per ogni scontro, e un giorno un libro.",
		"Un'altra voce per il taccuino. Dopo ogni scontro la calligrafia peggiora.",
	},
	["cls.mage.victory.w06.022"] = {
		"tira fuori dal nulla una borraccia d'acqua evocata e la beve a sorsi lunghi, senza fretta.",
		"evoca una tazza d'acqua, ne beve metà e guarda il resto {g:accigliato|accigliata}, come se avesse fallito un esame.",
	},
	["cls.mage.victory.w06.023"] = {
		"Il silenzio dopo aver speso potere è la parte peggiore. Tutto sembra più spento, per un po'.",
		"Certi maghi inseguono quell'ebbrezza da uno scontro all'altro. Capisco come succede. A me non succederà.",
		"Quella spinta quando un incantesimo va a segno è ciò che divora la gente. Notala, e poi mettila giù.",
	},
	["cls.mage.victory.w06.024"] = {
		"Ah, eccola, la sensazione. Come azzeccare una lunga somma al primo colpo.",
		"Splendido. Tutto è andato dove l'avevo messo.",
		"Pulito. Molto pulito. Lo farei incorniciare.",
	},
	["cls.mage.victory.w06.025"] = {
		"Caldo o freddo, finisce allo stesso modo. Cambio solo per non annoiarmi.",
		"Fuoco, gelo, arcano: tutte strade che portano allo stesso silenzio.",
	},
	["cls.mage.victory.w06.026"] = {
		"Controlla i dintorni prima di festeggiare. I maghi che non lo fanno imparano cos'è un'imboscata nel modo più breve.",
		"Fatto. Distanza, mana, dintorni. Controlla tutti e tre prima di rilassarti.",
		"Prima di tutto, occhi aperti. Il prossimo potrebbe già essere in arrivo.",
	},
	["cls.mage.victory.w06.027"] = {
		"I guerrieri si tengano le loro cicatrici. Io prendo il risultato pulito.",
		"Niente lama, niente scudo. Solo lo studio, e la testardaggine di metterlo in pratica.",
		"Nessuno ha bisogno di uno scudo se il problema non arriva mai fin lì.",
	},
	["cls.mage.victory.w06.028"] = {
		"evoca una pagnotta, la guarda senza entusiasmo e se la mangia lo stesso.",
		"fa comparire dal nulla una pagnotta rotonda e la mastica con l'aria di chi compie un dovere.",
	},
	["cls.mage.victory.w06.029"] = {
		"Qualunque istruttore avrebbe fatto una smorfia davanti alla mia tecnica. Per fortuna non guardava nessuno.",
		"La postura era un disastro. Il risultato no. Lo scambio mi sta bene.",
	},
	["cls.mage.victory.w06.030"] = {
		"L'acqua la offro io. In fila ordinata, per favore.",
		"Chi ha sete? Non rispondete tutti insieme: la risposta la so già.",
	},
	["cls.mage.victory.w06.031"] = {
		"Concluso. Sufficiente, con parecchio inchiostro rosso a margine.",
		"Lavoro accettabile. L'ho visto fare più pulito, soprattutto sui libri.",
	},
	["cls.mage.victory.w06.032"] = {
		"Finito. E io sono ancora qui a pensarci. Questa parte non diventa mai normale.",
		"Un altro scontro superato sapendone più dell'altra parte. Continuerò a studiare.",
	},
	["cls.mage.victory.w06.033"] = {
		"osserva il luogo dello scontro strizzando gli occhi con aria critica, come se dovesse dargli un voto.",
		"si spolvera le mani adagio, una contro l'altra, e si lascia sfuggire un lungo mugolio soddisfatto.",
		"lascia finalmente cadere le spalle, e il debole ronzio che aleggiava attorno a sé per tutto lo scontro si spegne.",
	},
	["cls.mage.victory.w06.034"] = {
		"Un altro per la collezione. L'esperienza, intendo: io i trofei non li tengo.",
		"Bene. Questa va nella colonna delle cose andate bene, che è più corta di quanto pensi.",
	},
	["cls.mage.victory.w06.035"] = {
		"Le dita mi fanno male a forza di dare forma. Strano che la magia stanchi proprio le mani.",
		"Un dolore sordo dietro gli occhi. Il solito conto della concentrazione.",
		"Mi è costato più di quanto sembrasse. I maghi pagano sempre in concentrazione.",
	},
	["cls.mage.victory.w06.036"] = {
		"Ecco cosa succede a disturbare chi legge.",
		"Che sia di lezione a chiunque stia guardando. Il sapere morde.",
	},
	["cls.mage.victory.w06.037"] = {
		"Quello che ho evocato sta ancora svanendo dalle dita. È lì che resta più a lungo.",
		"Caldo o freddo, le mani se lo ricordano per un po'.",
	},
	["cls.mage.victory.w06.038"] = {
		"Qualcuno è ferito? Ditemi di no, vi prego. Ricucire non rientra nelle mie scuole.",
		"Nessun pezzo mancante? Bene. Io so solo rompere.",
	},
	["cls.mage.victory.w06.039"] = {
		"Dopo questo darei parecchio per del pane vero. Non evocato. Vero.",
		"Di nuovo pane evocato, immagino. Riempie lo stomaco, non l'anima.",
	},
	["cls.mage.victory.w06.040"] = {
		"Nessuno a guardare, ed è stato uno dei miei lavori migliori. Tipico.",
		"Nessuno a cui raccontarlo. Lo racconterò al taccuino.",
	},
	["cls.mage.attack.w08.001"] = {
		"Ecco. Adesso fai molta meno paura, e onestamente ci hai guadagnato.",
		"Bela quanto vuoi. Tocca ancora a me.",
		"La lana ti dona. Resta così per un po'.",
	},
	["cls.mage.attack.w08.002"] = {
		"Resta lì. I tuoi piedi sono già d'accordo.",
		"Piedi inchiodati nel ghiaccio. Adesso possiamo tenere una distanza educata.",
	},
	["cls.mage.attack.w08.003"] = {
		"Prendi. Anzi, ripensandoci, meglio di no.",
		"Eccola che arriva, tonda e luminosa. Cerca di fare una faccia sorpresa.",
	},
	["cls.mage.attack.w08.004"] = {
		"lancia una scia di dardi violetti oltre lo spazio che li separa, uno dopo l'altro, come perle che scivolano da un filo spezzato.",
		"tende una mano ferma, e pallidi proiettili cuciono l'aria fra {g:lui|lei} e il nemico.",
	},
	["cls.mage.attack.w08.005"] = {
		"Mantieni la distanza. Un mago a portata di braccio è un mago che sta sbagliando.",
		"La distanza è la mia armatura. Tienila d'occhio, e spendila piano.",
	},
	["cls.mage.attack.w08.006"] = {
		"Non stai prendendo appunti, vero? Peccato. Questa parte è all'esame.",
		"Fa' attenzione. Non lo mostrerò due volte.",
	},
	["cls.mage.buff.w08.001"] = {
		"Intelletto Arcano su di me. Vanità, forse, ma una mente acuta è l'unica armatura di cui mi fidi davvero.",
		"Un po' più di chiarezza per me. I libri non si accorciano, quindi è il lettore che deve diventare più svelto.",
		"Pensieri più limpidi, prescritti a me. Li prescriverei a mezzo mondo, se stesse fermo.",
	},
	["cls.mage.buff.w08.002"] = {
		"Fatto: magia smorzata. I loro incantesimi mi colpiranno più piano, e così le cure, quindi farò meglio a non averne bisogno.",
		"Un velo smorzante su di me. Contro chi lancia incantesimi vale il prezzo; contro chi brandisce una clava, è un soprammobile.",
		"Gli incantesimi altrui adesso mi arrivano attutiti. Uno scambio onesto, dove abbondano quelli che li lanciano.",
	},
	["cls.mage.buff.w08.003"] = {
		"Magia amplificata, su di me. Ogni guarigione varrà il doppio, adesso. Anche ogni maledizione, ma oggi sono ottimista.",
		"Magia più forte, puntata su di me. Se c'è un guaritore nei paraggi, splendido. Se no, ho fatto un piccolo errore.",
	},
	["cls.mage.farewell.w08.001"] = {
		"Addio. Occhio alla strada, e a qualunque cosa brilli quando non dovrebbe.",
		"Io vado. Cerca di non toccare niente di arcano mentre non ci sono.",
		"Buon cammino. Se qualcosa ti ronza contro, non ronzare in risposta.",
	},
	["cls.mage.greet.w08.001"] = {
		"Salute. Non badare all'odore di fumo: è un rischio del mestiere.",
		"Salve. Letto qualcosa di buono, ultimamente? No? Pazienza.",
	},
	["cls.mage.greet.w08.002"] = {
		"Buona giornata a te. Che i tuoi pensieri restino limpidi e la tua strada breve.",
		"Salute. Mente acuta e strade sicure, a te.",
	},
	["cls.mage.heal.w08.001"] = {
		"L'alchimia: magia troppo timida per dire il proprio nome. Però funziona, e non sono nella posizione di storcere il naso.",
		"Il mestiere di qualcun altro, chiuso in una bottiglia. Ne studierò il sapore dopo, quando non sanguinerò più.",
		"Erbe, calore e pazienza, e niente di tutto questo è mio. Umiliante, quanto funzioni bene.",
	},
	["cls.mage.heal.w08.002"] = {
		"Bleah. So piegare il fuoco al mio volere, e nessuno riesce a dare a queste un sapore decente.",
		"Giù tutto. Nota per gli alchimisti: anche il sapore è una disciplina.",
	},
	["cls.mage.heal.w08.003"] = {
		"Una pietra da stregone. Non chiederò cosa ci sia dentro, e lei ha il buon gusto di non dirmelo.",
		"Pietra tiepida, vita in prestito. Ho smesso di chiedere da dove vengano: la risposta non è mai servita.",
	},
	["cls.mage.heal.w08.004"] = {
		"Lino e un buon nodo. Ogni mago dovrebbe impararlo prima della prima palla di fuoco.",
		"Nessuna formula, solo stoffa tirata stretta. La magia più antica di tutte, e la meno elegante.",
		"Sopra, sotto, e si chiude il nodo. Questo non me l'ha insegnato nessun maestro: me l'ha insegnato la strada.",
	},
	["cls.mage.heal.w08.005"] = {
		"avvolge la benda con la stessa cura che riserva a uno schema di incantesimo: ordinata, regolare, controllata due volte.",
		"chiude la benda con uno strattone piccolo e preciso, come si chiude una parentesi.",
	},
	["cls.mage.heal.w08.006"] = {
		"Tanto potere sulla punta delle dita, e nulla che sia rivolto verso di me. Strano mestiere, che sa abbattere un muro e non sa aggiustare un polso.",
		"So far nascere il fuoco dal nulla, eppure guarisco come chiunque altro. L'arcano è un pessimo infermiere.",
	},
	["cls.mage.heal.w08.007"] = {
		"Meglio. Dunque, dov'ero {g:rimasto|rimasta}? Ah, sì. A dare fuoco alle cose.",
		"Ecco. Torniamo alla parte interessante della giornata.",
		"Abbastanza in sesto. Riprendiamo la lezione.",
	},
	["cls.mage.heal.w08.008"] = {
		"Il dolore si ritira nei tempi previsti. Terrei un registro, se a qualcuno interessassero mai i numeri.",
		"Dolore, poi meno dolore, poi un fastidio sordo. Prevedibile, come un buon esperimento. Avrei preferito osservarlo da fuori.",
	},
	["cls.mage.heal.w08.009"] = {
		"si raddrizza il colletto e riprende un'aria di perfetta compostezza, come se nulla l'avesse mai {g:sfiorato|sfiorata}.",
		"si schiarisce la gola, sistema una manica e si guarda intorno con la dignità di chi non si è mai fatto un graffio.",
	},
	["cls.mage.heal.w08.010"] = {
		"Il respiro torna facile. Bene: nessuno ha mai lanciato un incantesimo decente ansimando.",
		"Il fiato si calma. Senza un respiro regolare, ogni formula esce storta.",
	},
	["cls.mage.heal.w08.011"] = {
		"{g:Rattoppato|Rattoppata} per ora. Il resto della discussione lo chiuderò col fuoco.",
		"Abbastanza per restare in gioco. Adesso si torna a lanciare, e in fretta.",
		"Questo vale qualche incantesimo in più. Spendili bene.",
	},
	["cls.mage.levelup.w08.001"] = {
		"Un'altra pagina del mestiere si volta. I maestri avranno qualcosa di nuovo da insegnarmi, e qualcosa di nuovo da cui mettermi in guardia.",
		"La mia presa arriva un po' più lontano. L'arcano non ha fine: è tutto lì il suo fascino.",
		"Un po' più del disegno ha senso. Più ne vedo, più grande si fa la parte che non vedo.",
	},
	["cls.mage.levelup.w08.002"] = {
		"Più forte. Festeggiamo non dando fuoco a niente. Per un'ora.",
		"Più capace. Qualcuno si metta bene indietro: mi sento in vena di esperimenti.",
		"{g:Migliorato|Migliorata}. Il prossimo incantesimo sarà più grande, e le bruciature in proporzione.",
	},
	["cls.mage.pray.w08.001"] = {
		"Qualunque cosa dia ordine ai disegni che studio: tieni limpida la mia mente, ferme le mie mani, e al suo posto la mia fame di sapere.",
		"Se dietro l'arcano c'è qualcosa che ascolta, fa' che io impari senza essere {g:divorato|divorata} da ciò che imparo.",
	},
	["cls.mage.quest_progress.w08.001"] = {
		"A buon punto. Come una lunga dimostrazione: i passaggi di mezzo sono noiosi, ed è lì che si sbaglia.",
		"Progressi. Le variabili vanno a posto una alla volta.",
		"Una parte è sistemata. Farei uno schema, se qualcuno lo guardasse.",
	},
	["cls.mage.quest_progress.w08.002"] = {
		"È tutto. Andiamo a fare rapporto prima che trovi qualcosa di più interessante da fare.",
		"Tutto fatto. È ora di riscuotere, e magari di prendere in prestito un libro lungo la strada.",
		"Finito. Si torna da chi l'ha chiesto, e poi alle mie letture.",
	},
	["cls.mage.quest_progress.w08.003"] = {
		"fa un rapido conto nell'aria con un dito, aggrotta la fronte davanti al risultato e prosegue.",
		"borbotta un conteggio sottovoce, come si recita una formula, e va avanti.",
		"si ferma a calcolare quanto manca, muovendo le labbra in silenzio, poi riparte.",
	},
	["cls.mage.reputation_change.w08.001"] = {
		"Adesso hanno di me un'opinione migliore. Bene: la gente ti presta i suoi libri quando smette di aspettarsi che tu li incendi.",
		"Un po' più di fiducia da parte loro. L'arcano mette in agitazione la gente; pazienza e buone maniere sono il controincantesimo.",
		"Il mio nome suona meglio alle loro orecchie. Buffo come un mago faccia paura solo finché qualcuno non ci ha diviso un pasto.",
	},
	["cls.mage.rez.w08.001"] = {
		"Rieccomi. La morte è l'unica materia su cui non ti lasciano prendere appunti, e ci ho provato.",
		"Di nuovo {g:vivo|viva}. Peccato, in un certo senso: avevo delle domande, e l'aldilà non aveva tempo per loro.",
	},
	["cls.mage.thanks.w08.001"] = {
		"Grazie. Se mai ti servisse accendere un fuoco, o farti spiegare una parola difficile, chiedi pure a me.",
		"Ti sono {g:obbligato|obbligata}. Ti ripagherei in oro, ma gli studiosi vengono pagati in note a piè di pagina.",
	},
	["cls.mage.thanks.w08.002"] = {
		"Grazie. La gentilezza non sta in nessuno dei miei libri: sono {g:contento|contenta} di vederla in pratica.",
		"Ti ringrazio. Me ne ricorderò, e la mia memoria è allenata.",
	},
	["cls.mage.threat.w08.001"] = {
		"Sai, il tuo corpo è quasi tutto acqua. E l'acqua gela. Ho controllato.",
		"Un altro passo e scopriremo quanta parte di te può diventare ghiaccio.",
		"Sai di cosa sei fatto, per lo più? Di qualcosa che so far gelare.",
	},
	["cls.mage.threat.w08.002"] = {
		"Vattene adesso e potrai tenerti le sopracciglia.",
		"Vattene, e manterrai la tua forma attuale. È la mia offerta migliore.",
		"Vai, e porta via le sopracciglia finché sono ancora attaccate.",
	},
	["cls.mage.threat.w08.003"] = {
		"Ho letto di cose come te. I libri finiscono tutti allo stesso modo.",
		"Potrei spiegarti cosa sta per succederti, ma non riusciresti a seguire i calcoli.",
	},
	["cls.mage.threat.w08.004"] = {
		"Bada al tono. Il fuoco in mano ce l'ho io.",
		"Attenzione. Sono {g:stato|stata} paziente tutto il giorno, e la pazienza è la prima cosa che brucia.",
		"Alza quell'arma e io alzo la temperatura.",
	},
	["cls.mage.threat.w08.005"] = {
		"Conosco una parola che trasforma un corpo in cenere. Sto decidendo se te la sei guadagnata.",
		"C'è un incantesimo che tengo per le grandi occasioni. Non diventarlo tu.",
	},
	["cls.mage.battle.w37.calm.001"] = {
		"Sette pensieri insieme. Adesso cinque. Adesso quello che serve.",
		"Il chiacchiericcio si dirada. Un pensiero resta.",
		"Più piano, lì dentro. Di più. Ecco.",
	},
	["cls.mage.battle.w37.calm.002"] = {
		"tace a metà di un conto borbottato, e non lo riprende.",
		"smette di borbottare.",
		"lascia cadere una frase incompiuta, e il silenzio che segue è molto ordinato.",
	},
	["cls.mage.battle.w37.calm.003"] = {
		"Scusa il silenzio. Di solito parlo di più.",
		"Quando taccio sto lavorando. Goditi la pace.",
		"Un attimo di silenzio. Grazie.",
	},
	["cls.mage.battle.w37.calm.004"] = {
		"Un viso a cui non pensavo da tanto. Aspettami. Dopo ti do il tempo che meriti.",
		"Perché quel viso, ora? Resta indietro. Qui non è posto per te.",
	},
	["cls.mage.battle.w37.calm.005"] = {
		"Quanto è grande questa paura? Misurala. Ecco: meno di quanto diceva.",
		"Anche la paura ha una misura. Trovala.",
		"Grande? O soltanto vicina? Misura.",
	},
	["cls.mage.battle.w37.calm.006"] = {
		"raddrizza le spalle, i gomiti, le dita, in quest'ordine, come chi apparecchia.",
		"mette in riga i piedi, poi le dita, poi la voce.",
	},
	["cls.mage.battle.w37.calm.007"] = {
		"La rabbia sposta tutto di un palmo a sinistra. Lasciala andare.",
		"Con la rabbia sbaglio mira. Tutto qui.",
		"Posa la rabbia: mi pesa sul braccio.",
	},
	["cls.mage.battle.w37.calm.008"] = {
		"Non mi farai arrabbiare. Con la rabbia miro male.",
		"Arrabbiarmi? No. Devo colpirti.",
		"Rabbia, io? Sto prendendo le misure.",
	},
	["cls.mage.battle.w37.calm.009"] = {
		"abbassa la voce, quando sarebbe più facile alzarla.",
		"dice piano la parola più rabbiosa, e con quella prende la mira.",
		"non si muove finché dai gesti non sparisce la rabbia.",
	},
	["cls.mage.battle.w37.calm.010"] = {
		"Solo quel che basta a finirla. Il resto sarebbe per me.",
		"Quanto basta? Decidilo adesso, finché è facile.",
	},
	["cls.mage.battle.w37.calm.011"] = {
		"Su di te avrei preferito avere torto.",
		"Speravo di aver capito male.",
		"Dimmi che ho sbagliato i conti. No?",
	},
	["cls.mage.battle.w37.calm.012"] = {
		"Queste mani sanno fare cose più gentili. Qui non ne serve nessuna.",
		"Ho talenti più miti. Non servono.",
	},
	["cls.mage.battle.w37.calm.013"] = {
		"comincia piano, come chi firma dopo aver letto due volte.",
		"esita, e lo lascia vedere; poi le mani si alzano.",
		"ci mette tutto il tempo possibile ad alzare una mano.",
	},
	["cls.mage.battle.w37.calm.014"] = {
		"Chi vuoi che badi all'eleganza? Io.",
		"Fallo per bene. Altrimenti me ne accorgerei io.",
	},
	["cls.mage.battle.w37.calm.015"] = {
		"Non ho fatto tanta strada per borbottare.",
		"Lo dirò una volta, chiaro, a testa alta.",
		"Qualunque cosa arrivi, mi troverà a parlare chiaro.",
	},
	["cls.mage.battle.w37.calm.016"] = {
		"alza il mento di un dito, e lì lo tiene.",
		"si raddrizza come se le prossime parole andassero scolpite.",
	},
	["cls.mage.battle.w37.calm.017"] = {
		"Tutti guardano le mani. Fai pure.",
		"Se mi guardi le mani, guardi la cosa sbagliata.",
	},
	["cls.mage.battle.w37.calm.018"] = {
		"Sette per otto, cinquantasei. I conti tornano sempre. Via.",
		"Nove per nove, ottantuno. Bene. Qualcosa regge.",
		"Due più due. Quattro. Grazie.",
	},
	["cls.mage.battle.w37.calm.019"] = {
		"borbotta una moltiplicazione, la azzecca, e pare già più {g:saldo|salda}.",
		"conta all'indietro da nove e attacca al quattro.",
	},
	["cls.mage.battle.w37.calm.020"] = {
		"ripete una parola corta, sempre uguale, come un muratore che saggia una parete.",
		"dice tre volte la stessa parola, ogni volta più piatta.",
	},
	["cls.mage.battle.w37.calm.021"] = {
		"Piano, piano. Dillo finché non è solo un suono, poi lavora.",
		"Pari. Pari. Pari. Una parola noiosa è un buon corrimano.",
	},
	["cls.mage.battle.w37.calm.022"] = {
		"Dopo tanti anni le mani non chiedono più. Vorrei che chiedessero.",
		"Da anni le mani non mi consultano. Me ne accorgo ogni volta.",
	},
	["cls.mage.battle.w37.calm.023"] = {
		"Il coraggio di chi si ammacca: piccolo, rinnovato spesso, tenuto all'asciutto.",
		"Un coraggio piccolo, rabboccato spesso. Basta e avanza.",
		"I coraggiosi hanno l'imbottitura. A me tocca la precisione.",
	},
	["cls.mage.battle.w37.calm.024"] = {
		"Gli errori del prossimo minuto me li perdono adesso. Dopo sarei troppo {g:severo|severa}.",
		"Perdono anticipato: un errore. Uno.",
	},
	["cls.mage.battle.w37.calm.025"] = {
		"Un tavolo lungo, un tè cattivo, nessuna novità. Ecco cosa voglio.",
		"Un'ora noiosa. Saprei benissimo cosa farne.",
	},
	["cls.mage.battle.w37.calm.026"] = {
		"Ogni paio d'anni mi prometto un lavoro tranquillo. Poi arrivano cose come te.",
		"Un lavoro più tranquillo. Me lo prometto da anni.",
	},
	["cls.mage.battle.w37.calm.027"] = {
		"C'è qualcuno a cui vorrei raccontarla. Quindi deve finire bene.",
		"So chi ne riderebbe. Tienigli da parte la storia.",
		"Una persona mi vorrebbe prudente. Prudenza, allora.",
	},
	["cls.mage.battle.w37.calm.028"] = {
		"dice un nome, troppo piano perché si senta, e poi comincia.",
		"sfiora l'interno di un polsino, come altri sfiorano una lettera.",
	},
	["cls.mage.battle.w37.calm.029"] = {
		"Un'asse stretta. Occhi sull'altro capo.",
		"Fra l'inizio e la fine c'è un vuoto. Cammina e non guardare.",
	},
	["cls.mage.battle.w37.calm.030"] = {
		"Qualunque cosa tu sia, sei un bel lavoro. Mi dispiace.",
		"Mi sarebbe bastato guardarti.",
	},
	["cls.mage.battle.w37.calm.031"] = {
		"Disfare è svelto. Fare non lo è mai stato.",
		"Finire una cosa è questione di attimi. Per farla può volerci una vita.",
		"È più facile smontare che costruire. Ricordatene.",
	},
	["cls.mage.battle.w37.calm.032"] = {
		"guarda il nemico come si guarda una campana incrinata, con cura e un po' di rammarico.",
		"abbassa gli occhi, per pochissimo, prima di cominciare.",
	},
	["cls.mage.battle.w37.calm.033"] = {
		"Farò in fretta. È l'unica gentilezza che so misurare.",
		"Svelto e pulito. Questo te lo posso dare.",
		"Con più garbo di così non mi riesce.",
	},
	["cls.mage.battle.w37.calm.034"] = {
		"Ne ho la certezza assoluta. Brutto segno.",
		"Certo come un conto. E i conti, si sa, si sbagliano.",
		"Ho controllato due volte. Tre era meglio.",
	},
	["cls.mage.battle.w37.calm.035"] = {
		"Ho visto bruciare una torre perché qualcuno era sicuro. Un po' di dubbio serve.",
		"Tieni una briciola di dubbio. I troppo sicuri durano poco.",
	},
	["cls.mage.battle.w37.calm.036"] = {
		"comincia con assoluta sicurezza, poi si controlla un piede.",
		"ripassa qualcosa in silenzio, arriva in fondo e ricontrolla.",
	},
	["cls.mage.battle.w37.calm.037"] = {
		"si tocca le nocche una per una, prima a sinistra, poi a destra.",
		"rivolta un polsino verso l'interno, sempre il sinistro, e comincia.",
		"porta il pollice al mignolo, senza fretta, come chi chiude un fermaglio.",
	},
	["cls.mage.battle.w37.calm.038"] = {
		"Lo dicono i vetrai: mai mettere fretta alla parte calda.",
		"Piano con la parte calda, dicono i vetrai. E piano sia.",
	},
	["cls.mage.battle.w37.calm.039"] = {
		"E qui si smette di pensare. Via.",
		"Il pensiero arriva fin qui. Più in là, le mani.",
		"Ultimo pensiero. Posalo. Muoviti.",
	},
	["cls.mage.battle.w37.calm.040"] = {
		"smette di avere la faccia di chi pensa.",
		"lascia passare l'ultimo pensiero, e si muove.",
		"si fa semplice di colpo: due mani, un solo scopo.",
	},
	["cls.mage.battle.w37.calm.041"] = {
		"Basta pensare.",
		"Ho finito di pensarci. Riguardati.",
	},
	["cls.mage.battle.w37.calm.042"] = {
		"inspira contando quattro, espira contando sei, e comincia al cinque.",
		"butta fuori il fiato finché dentro non resta più nessuna fretta.",
	},
	["cls.mage.battle.w37.gather.001"] = {
		"abbassa appena le mani, come se qualcuno ci avesse posato qualcosa.",
		"chiude una mano a coppa, e la mano scende di un dito.",
		"cambia presa su un peso che non si vede.",
	},
	["cls.mage.battle.w37.gather.002"] = {
		"Eccolo, il peso nei palmi. Due mele, più o meno.",
		"Ho le mani vuote, e pesano più di prima.",
		"Più pesante. Bene. Reggerlo a due mani.",
	},
	["cls.mage.battle.w37.gather.003"] = {
		"Pesa più di quanto sembri. E non sembra niente.",
		"Un attimo. Pesa, e non ha manici.",
	},
	["cls.mage.battle.w37.gather.004"] = {
		"La mano sinistra si riempie prima della destra. Tenerne conto.",
		"Troppo a sinistra. Pareggiare.",
		"Livellare i due palmi. Un carico storto si porta via la mira.",
	},
	["cls.mage.battle.w37.gather.005"] = {
		"stringe i gomiti al corpo, come chi porta un catino colmo.",
		"piega appena le ginocchia, poi solleva una bracciata di niente.",
	},
	["cls.mage.battle.w37.gather.006"] = {
		"Questa pressione nelle orecchie, come in fondo a uno stagno. Bene. Ci siamo quasi.",
		"Prima le orecchie. Poi tutto il resto.",
		"Qualcosa mi preme sulle orecchie. Io premo in senso contrario.",
	},
	["cls.mage.battle.w37.gather.007"] = {
		"deglutisce due volte, forte, per stapparsi le orecchie.",
		"si preme un palmo su un orecchio, poi lo toglie: va bene così.",
		"strizza gli occhi: l'aria si è fatta stretta.",
	},
	["cls.mage.battle.w37.gather.008"] = {
		"Si sono tappate le orecchie anche a te?",
		"Se hai delle orecchie, deglutisci. Aiuta.",
	},
	["cls.mage.battle.w37.gather.009"] = {
		"Sento tutto come da dietro un muro. Soltanto le mie parole arrivano nitide.",
		"Il mondo si attutisce. La mia voce no.",
	},
	["cls.mage.battle.w37.gather.010"] = {
		"C'è una nota sotto tutto il resto, troppo bassa per cantarla. La sento nelle piante dei piedi.",
		"Più giù dell'udito. Le ginocchia se ne accorgono prima di me.",
		"Troppo bassa per le orecchie. Chiedere agli stinchi.",
	},
	["cls.mage.battle.w37.gather.011"] = {
		"manda un ronzio che pare venire dai bottoni.",
		"ronza, piano, a labbra chiuse.",
	},
	["cls.mage.battle.w37.gather.012"] = {
		"Lo senti? No? Meglio. È forte solo da questa parte.",
		"Quella nota bassa è mia. Lasciala stare.",
	},
	["cls.mage.battle.w37.gather.013"] = {
		"Due note quasi uguali che si urtano. Più vicine. Più vicine. Ecco: una sola.",
		"Cala di un capello. Tirarla su.",
	},
	["cls.mage.battle.w37.gather.014"] = {
		"sente il tono salire e lo ferma lì, a palmo aperto.",
		"a mani larghe placa un tremito dell'aria, come si zittisce una campana.",
		"posa una mano sull'aria, e il ronzio si dimezza.",
	},
	["cls.mage.battle.w37.gather.015"] = {
		"stringe i denti come su un pezzo di latta.",
		"scopre i denti, già indolenziti da quel che sta arrivando.",
		"allenta la mascella: i denti battevano tra loro.",
	},
	["cls.mage.battle.w37.gather.016"] = {
		"Come il gesso sull'ardesia, vero? Smette appena lascio andare.",
		"Se senti battere qualcosa, sono i miei denti. Loro sono contrari.",
	},
	["cls.mage.battle.w37.gather.017"] = {
		"Latta sulla lingua. Poi sale. Dopo il sale, è pronto.",
		"Latta, poi sale. Aspettare il sale.",
		"Se sa di rame, ho troppa fretta.",
	},
	["cls.mage.battle.w37.gather.018"] = {
		"si passa la lingua sui denti e sembra riconoscere il sapore.",
		"fa una smorfia, come a un sorso di ferro freddo.",
	},
	["cls.mage.battle.w37.gather.019"] = {
		"Sa di chiodi. Vuol dire che funziona.",
		"Puah. Ferro. Ogni volta.",
	},
	["cls.mage.battle.w37.gather.020"] = {
		"Sa di acqua di pozzo, quella più in fondo.",
		"Freddo e pulito sulla lingua, come ardesia lavata.",
	},
	["cls.mage.battle.w37.gather.021"] = {
		"si bagna le labbra e ci trova del sale.",
		"assaggia l'aria, e dà alla parola seguente la forma giusta.",
		"sputa di lato, con garbo, e attacca la seconda parola.",
	},
	["cls.mage.battle.w37.gather.022"] = {
		"resta immobile, mentre l'orlo si allarga da solo.",
		"tiene le braccia basse, ma i polsini si sollevano lo stesso.",
		"porta addosso una stoffa che non cade più dritta.",
	},
	["cls.mage.battle.w37.gather.023"] = {
		"Non badare all'orlo. Si emoziona.",
		"Sì, mi galleggiano le maniche. Lo so, grazie.",
	},
	["cls.mage.battle.w37.gather.024"] = {
		"si scolla una manica dall'avambraccio. Quella ci si riattacca subito.",
		"tira via la stoffa appiccicata al braccio, rinuncia e prosegue.",
		"scaccia un polsino che galleggia davanti al naso.",
	},
	["cls.mage.battle.w37.gather.025"] = {
		"parla, e le pieghe dell'abito si alzano e ricadono con le parole.",
		"dice una parola, e i fili scuciti delle maniche puntano tutti da un lato.",
	},
	["cls.mage.battle.w37.gather.026"] = {
		"guarda in basso: la poca polvere che c'è si è disposta ad anelli.",
		"striscia un piede, e la polvere ricade in righe diritte.",
		"si spazzola una manica, e la lanugine se ne va in fila ordinata.",
	},
	["cls.mage.battle.w37.gather.027"] = {
		"Le cose piccole si muovono per prime. Briciole, spilli, sabbia. Poi tocca a me.",
		"I granelli hanno cominciato a strisciare. Allora basta così.",
		"Le cose piccole se ne accorgono prima di quelle grandi.",
	},
	["cls.mage.battle.w37.gather.028"] = {
		"Occhio ai sassolini. Quando faccio così, vanno a spasso.",
		"Se ti rotola accanto qualcosa di piccolo, la colpa è mia.",
	},
	["cls.mage.battle.w37.gather.029"] = {
		"scosta un po' le mani: quel che si vede in mezzo sembra storto.",
		"gira il palmo, e i contorni ondeggiano come un remo nell'acqua.",
		"guarda il nemico tra le due mani; la sagoma si increspa.",
	},
	["cls.mage.battle.w37.gather.030"] = {
		"scruta la propria mano, che pare avere un dito di troppo.",
		"si guarda il pollice, che si è fatto un po' ondulato.",
	},
	["cls.mage.battle.w37.gather.031"] = {
		"parla, e la voce arriva un attimo dopo le labbra.",
		"si muove, e il fruscio arriva in ritardo.",
		"batte le mani, una volta. Nessun suono.",
	},
	["cls.mage.battle.w37.gather.032"] = {
		"Se cala il silenzio, il rumore l'ho solo preso in prestito.",
		"Quando sparisce il suono, al posto tuo mi sposterei.",
	},
	["cls.mage.battle.w37.gather.033"] = {
		"si annusa un palmo, e corregge qualcosa.",
		"ritrova sulle maniche un odore di pietra pulita, e ne pare {g:contento|contenta}.",
	},
	["cls.mage.battle.w37.gather.034"] = {
		"Senti che odore? Sembra la bottega di un vetraio. Non si tocca niente.",
		"L'odore di caldo sono io. L'altro no.",
	},
	["cls.mage.battle.w37.gather.035"] = {
		"Una guancia calda, l'altra fredda. Il confine mi passa sul naso.",
		"Caldo a sinistra, freddo a destra. Restare sul confine.",
		"Mezza faccia alla stufa, mezza fuori al freddo.",
	},
	["cls.mage.battle.w37.gather.036"] = {
		"scosta il viso dal proprio palmo. Caldo o freddo, difficile dirlo.",
		"si ritrae da un palmo e si accosta all'altro.",
	},
	["cls.mage.battle.w37.gather.037"] = {
		"La prima parola va spinta. La terza tira da sé.",
		"Prima sillaba: un cassetto incastrato. Terza: discesa.",
		"Forzare il primo suono, poi tenersi forte.",
	},
	["cls.mage.battle.w37.gather.038"] = {
		"parla piano, e la parola si vede passare lungo la mascella.",
		"solleva la prima sillaba come una pietra.",
		"tiene una vocale finché quella non smette di opporsi.",
	},
	["cls.mage.battle.w37.gather.039"] = {
		"Abbi pazienza. La prima parola è dura.",
		"Tre sillabe. La maleducata è la terza.",
	},
	["cls.mage.battle.w37.gather.040"] = {
		"Le parole le sento nell'osso, prima che nell'aria. Stanno appena dietro il mento.",
		"Questa parola pesa più della mia bocca. Dirla.",
	},
	["cls.mage.battle.w37.gather.041"] = {
		"stacca di netto una consonante, e l'aria risponde con un po' di ritardo.",
		"arrotonda l'ultimo suono, come chi chiude un coperchio.",
	},
	["cls.mage.battle.w37.gather.042"] = {
		"Vorrebbe essere tondo. A me serve piatto. Uno dei due cederà.",
		"Tenere la forma. Continua a provarsene altre.",
		"Io gli faccio uno spigolo, lui me lo smussa.",
	},
	["cls.mage.battle.w37.gather.043"] = {
		"dà forma a qualcosa d'invisibile, partendo dai pollici.",
		"modella l'aria come un vasaio la creta.",
		"liscia una curva che non si vede, ci trova un difetto, lo toglie.",
	},
	["cls.mage.battle.w37.gather.044"] = {
		"Tiene. Appena, e solo per i bordi, ma tiene.",
		"La forma regge. Via una mano, piano. Regge anche così.",
	},
	["cls.mage.battle.w37.gather.045"] = {
		"Giù. Ferma lì. No, non dico a te. Alla magia.",
		"Non farmi fretta, che viene storto.",
	},
	["cls.mage.battle.w37.hum.001"] = {
		"piega in quattro qualcosa d'invisibile, e ripassa la piega col pollice.",
		"rimbocca gli angoli del nulla, alla svelta, come rifacendo un letto.",
	},
	["cls.mage.battle.w37.hum.002"] = {
		"Troppo, e troppo presto. Aprire un dito e lasciarne uscire un po'.",
		"Allentare. Un terzo in meno.",
		"È colmo. Versarne un filo di lato.",
	},
	["cls.mage.battle.w37.hum.003"] = {
		"allenta due dita e ne spreca un po', apposta.",
		"scrolla dalle dita qualcosa che non si vede, e riparte con meno.",
		"cede di un capello, e l'aria si distende.",
	},
	["cls.mage.battle.w37.hum.004"] = {
		"Ehi. No. Più piccolo.",
		"Ne stava arrivando troppo. Non c'è di che.",
	},
	["cls.mage.battle.w37.hum.005"] = {
		"La parte ingorda di me dice: tienilo tutto. La conosco, quella voce. Un po' meno.",
		"Colmarlo sarebbe facile. Per questo ne verso via un dito.",
	},
	["cls.mage.battle.w37.hum.006"] = {
		"barcolla di mezzo passo per qualcosa che ha ancora tra le mani.",
		"finisce sui talloni, impreca sottovoce e stringe un po' meno.",
	},
	["cls.mage.battle.w37.hum.007"] = {
		"Ecco. Come un chiavistello.",
		"Scatta. Da fuori non si direbbe.",
		"Non combacia niente. Poi un pezzo va a posto, e dietro tutta la fila.",
	},
	["cls.mage.battle.w37.hum.008"] = {
		"si ferma di colpo, come chi sente girare una chiave.",
		"sorride appena: qualcosa è andato al suo posto.",
		"lo sente agganciarsi, e ci chiude sopra la mano.",
	},
	["cls.mage.battle.w37.hum.009"] = {
		"Clic. L'hai sentito? No, figuriamoci.",
		"Ah. Preso. Dicevi?",
	},
	["cls.mage.battle.w37.hum.010"] = {
		"prova ad accostare i palmi, e non ci riesce del tutto.",
		"allarga le dita. Qualcosa le tiene larghe.",
		"stringe il pugno attorno a qualcosa che non si lascia stringere.",
	},
	["cls.mage.battle.w37.hum.011"] = {
		"piega un dito, poi il successivo, e a ogni dito qualcosa si chiude.",
		"solleva il pollice per ultimo. Il resto della mano aspettava quello.",
	},
	["cls.mage.battle.w37.hum.012"] = {
		"alza le mani, e l'ombra che fanno è troppo chiara.",
		"ha le mani nitide, e la loro ombra sfocata.",
	},
	["cls.mage.battle.w37.hum.013"] = {
		"Qualcosa mi batte nei palmi, e non va al mio tempo.",
		"Ha un ritmo suo. Più lento di quanto credessi.",
		"Trovare il ritmo. Parlare tra un colpo e l'altro.",
	},
	["cls.mage.battle.w37.hum.014"] = {
		"batte il piede su un ritmo che nasce in mezzo alle mani.",
		"ascolta le proprie mani, e si mette al passo.",
	},
	["cls.mage.battle.w37.hum.015"] = {
		"Il cuore va per conto suo, quest'altro battito pure. Si incroceranno.",
		"Due battiti in questa mano. Soltanto uno è mio.",
	},
	["cls.mage.battle.w37.hum.016"] = {
		"Giù le spalle. Le mani, un tavolo.",
		"Mani ferme, collo morbido, il peso su tutti e due i piedi.",
		"Con calma. Un tremito qui, un braccio di errore là.",
	},
	["cls.mage.battle.w37.hum.017"] = {
		"sta così immobile che sembrano le mani a reggere il resto.",
		"lascia che il tremito se ne vada dai gomiti.",
		"tiene i palmi in piano, con un occhio al sinistro.",
	},
	["cls.mage.battle.w37.hum.018"] = {
		"Lento non vuol dire fermo.",
		"Non tremo io. Trema l'aria.",
	},
	["cls.mage.battle.w37.hum.019"] = {
		"È già tutto sbilanciato in avanti. Lo trattiene una parola.",
		"Ormai sono soltanto le dita a tenerlo qui.",
		"L'ultimo momento per dire di no. Lo vedo passare, ogni volta.",
	},
	["cls.mage.battle.w37.hum.020"] = {
		"lo trattiene una parola più del necessario.",
		"si sporge, con l'ultima sillaba ancora dietro i denti.",
		"tace: tutto raccolto, niente lasciato andare.",
	},
	["cls.mage.battle.w37.hum.021"] = {
		"Per ora lo tengo. Pensa a quando smetto.",
		"Hai idea di cosa ci vuole per tenerlo in una mano?",
		"Mi si stancano le braccia. È una brutta notizia.",
	},
	["cls.mage.battle.w37.hum.022"] = {
		"Lasciarlo andare è la metà facile. Della metà facile non mi fido.",
		"Quasi. Deve essere lui a voler uscire.",
	},
	["cls.mage.battle.w37.hum.023"] = {
		"Un pollice che preme dietro ciascun occhio. Il prezzo è questo, ed è onesto.",
		"Lo sforzo sta tutto dietro gli occhi.",
	},
	["cls.mage.battle.w37.hum.024"] = {
		"stringe gli occhi contro un bagliore che non c'è.",
		"aguzza la vista su una cosa che sentono soltanto le dita.",
		"chiude gli occhi per la durata esatta di una sillaba.",
	},
	["cls.mage.battle.w37.hum.025"] = {
		"In ritardo. Lo è sempre, quando l'aspetto.",
		"Di lato. È entrato di lato. E va bene, mi giro.",
		"Che educazione. Mi ha lasciato finire la parola.",
	},
	["cls.mage.battle.w37.hum.026"] = {
		"Arriva, arriva. Si stava mettendo le scarpe.",
		"Perdona il ritardo. Di solito è puntuale.",
		"Finalmente! No, dicevo alla magia.",
	},
	["cls.mage.battle.w37.hum.027"] = {
		"aspetta a mano tesa, come chi deve avere il resto.",
		"porge un palmo, lo guarda storto e gli dà due scossoni.",
	},
	["cls.mage.battle.w37.hum.028"] = {
		"ritira una mano, e quella torna piano, come nel miele.",
		"cerca qualcosa al limite della vista, e lo trova.",
		"si appoggia a qualcosa che arriva di fianco.",
	},
	["cls.mage.battle.w37.hum.029"] = {
		"Viene quando lo chiamo. Lo ringrazio lo stesso, in silenzio.",
		"È entrato piano, come un ospite che conosce la casa.",
	},
	["cls.mage.battle.w37.hum.030"] = {
		"Ne volevo un ditale. È venuto un secchio.",
		"Ne avevo chiesto uno piccolo. Guarda che roba.",
	},
	["cls.mage.battle.w37.hum.031"] = {
		"preme sull'aria col palmo, come su un impasto duro.",
		"si passa qualcosa da una mano all'altra, alla maniera dei fornai.",
	},
	["cls.mage.battle.w37.hum.032"] = {
		"Comincia dai talloni. La gente guarda troppo in alto.",
		"Talloni, schiena, braccio. Niente scorciatoie.",
		"Lo sentono salire i piedi. Poi le mani.",
	},
	["cls.mage.battle.w37.hum.033"] = {
		"pianta i piedi, e sembra pesare più di prima.",
		"si assesta sui talloni e tira verso l'alto, piano, con tutte e due le braccia.",
		"raddrizza la schiena, e qualcosa la risale.",
	},
	["cls.mage.battle.w37.hum.034"] = {
		"Adesso ce l'ho tra le mani. Scegli in fretta.",
		"Questa è la parte tranquilla. Dura poco.",
	},
	["cls.mage.battle.w37.hum.035"] = {
		"Dopo tanti anni, il peso lo riconoscono prima le mani.",
		"Mille volte, e mai lo stesso tocco.",
	},
	["cls.mage.battle.w37.hum.036"] = {
		"saggia l'aria con un polpastrello, come per sentire quanto è spessa.",
		"spinge la mano in un'aria rigida come tela bagnata.",
	},
	["cls.mage.battle.w37.hum.037"] = {
		"E se non viene? La mano resta tesa lo stesso.",
		"Niente nelle mani. Aspetta. Aspetta. Eccolo.",
	},
	["cls.mage.battle.w37.hum.038"] = {
		"misura una spanna tra i palmi e la custodisce come se fosse piena.",
		"regge uno spazio vuoto come si regge un piatto bollente.",
	},
	["cls.mage.battle.w37.hum.039"] = {
		"comincia ad aprire la mano, dall'ultimo dito in dentro.",
		"scioglie i gomiti, poi le dita, e lascia correre la parola.",
		"trattiene, trattiene, poi inclina il palmo.",
	},
	["cls.mage.battle.w37.hum.040"] = {
		"si strofina forte un avambraccio intorpidito, e lo alza.",
		"apre e chiude una mano che formicola, prima di affidarle qualcosa.",
	},
	["cls.mage.battle.w37.hum.041"] = {
		"costruisce a strati, con una pausa dopo ognuno, come per farlo asciugare.",
		"impila a mezz'aria qualcosa, con la pazienza di un muratore.",
		"aggiunge un poco, guarda, aggiunge un altro poco.",
	},
	["cls.mage.battle.w37.hum.042"] = {
		"mormora senza pause, e segna col mento una parola ogni quattro.",
		"scandisce le sillabe battendole sulla coscia.",
	},
	["cls.mage.battle.w37.hum.043"] = {
		"guarda quello che si raccoglie tra le mani con un'attenzione semplice, disarmata.",
		"si fissa i palmi che si riempiono, e per mezza parola non vede altro.",
	},
	["cls.mage.battle.w37.hum.044"] = {
		"tira qualcosa che non si vede, una mano dopo l'altra, e quello viene.",
		"recupera il lasco di una corda che non c'è.",
		"dà uno strattone all'aria, e l'aria cede un poco.",
	},
	["cls.mage.battle.w37.hum.045"] = {
		"riduce qualcosa, tra due dita, alla misura di un pisello, e pare preferirlo così.",
		"comprime tra i palmi qualcosa di largo e vago, fino a farne un nocciolo.",
	},
	["cls.mage.battle.w37.near.001"] = {
		"Pendi di un capello. Te lo dico solo perché è lì che voglio spingere.",
		"Chi sta dritto fatica per non cadere. Tu quanto fatichi?",
		"Ci vorrebbe un filo a piombo.",
	},
	["cls.mage.battle.w37.near.002"] = {
		"parte dal punto più basso del nemico e risale con gli occhi, come lungo una colonna di cifre.",
		"guarda il nemico come si guarda un ponte prima di metterci il piede.",
	},
	["cls.mage.battle.w37.near.003"] = {
		"strizza un occhio e guarda il nemico lungo il pollice alzato, come si controlla una mensola.",
		"prende le misure al nemico col pollice, poi le prende al pollice.",
	},
	["cls.mage.battle.w37.near.004"] = {
		"Qualunque cosa tu faccia, falla due volte. Una sola non prova niente.",
		"Due volte, per favore. Una è un aneddoto.",
		"Rifallo, più piano.",
	},
	["cls.mage.battle.w37.near.005"] = {
		"Destra o sinistra? Dico sinistra. Una volta su due ho un talento enorme.",
		"Preferisce la sinistra. O la destra. Una delle due è un'osservazione eccellente.",
		"Sinistra. Ma scritto a matita.",
	},
	["cls.mage.battle.w37.near.006"] = {
		"Scegli un lato. Se è quello sbagliato, meglio scoprirlo subito, finché costa poco.",
		"Un'idea storta si raddrizza. Nessuna idea, no.",
		"Scegli. Correggi dopo.",
	},
	["cls.mage.battle.w37.near.007"] = {
		"Da che parte colpisci, di solito? Vorrei trovarmi dall'altra.",
		"Mostrami il lato buono. Io mi tengo su quello cattivo.",
		"Destra o sinistra? Mano, zampa, quel che è.",
	},
	["cls.mage.battle.w37.near.008"] = {
		"fa un passo a sinistra, guarda che cosa cambia, e ne fa uno a destra.",
		"si sbilancia da un lato, come un'esca.",
	},
	["cls.mage.battle.w37.near.009"] = {
		"Tre a uno che è tutta scena. Ci metterei monete vere.",
		"Scommetto che fingi. La posta sono io, quindi ci ho pensato bene.",
		"Tutta scena. Ci scommetto. Anzi, l'ho già fatto.",
	},
	["cls.mage.battle.w37.near.010"] = {
		"Metti che finga. Metti che no. Le mie mani hanno lo stesso lavoro da fare.",
		"Vero o per finta, la risposta è una. Dalla.",
		"Finta o no: al lavoro.",
	},
	["cls.mage.battle.w37.near.011"] = {
		"Se è tutta scena, avrò avuto prudenza per niente. Pazienza, ci si convive.",
		"Fa' conto che faccia sul serio. A sbagliare da quella parte si resta interi.",
		"Prendila per vera. Sempre.",
	},
	["cls.mage.battle.w37.near.012"] = {
		"indossa un'aria di grande sicurezza, di una taglia troppo larga, e combatte da lì dentro.",
		"sorride, mentre i piedi, zitti zitti, si ritirano.",
	},
	["cls.mage.battle.w37.near.013"] = {
		"Corri forte? Dimmi la verità. C'è un calcolo che dipende da questo.",
		"Vai piano, per cortesia. Ho già fatto tutti i conti per qualcosa di lento.",
		"Quanto corri, più o meno? Anche in passi.",
	},
	["cls.mage.battle.w37.near.014"] = {
		"Qualunque velocità io stimi, il doppio. Se sbaglio, che sia per prudenza.",
		"Più svelto di quel che pare. Parti da lì.",
	},
	["cls.mage.battle.w37.near.015"] = {
		"batte un conto sulla coscia, lo trova troppo lento, e batte più in fretta.",
		"conta in silenzio, e si rabbuia al totale.",
	},
	["cls.mage.battle.w37.near.016"] = {
		"C'è qualcosa che non torna, e di poco. Se fosse di molto avrei meno paura.",
		"Una cosa qui non combacia. Con un'ora di tempo saprei dire quale.",
		"Cosa manca? Manca qualcosa.",
	},
	["cls.mage.battle.w37.near.017"] = {
		"Tu non mi torni. Ti ho rifatto due volte.",
		"C'è un errore, in te, da qualche parte. Un attimo che lo trovo.",
		"Ogni volta che ti conto mi viene un totale diverso.",
	},
	["cls.mage.battle.w37.near.018"] = {
		"guarda il nemico con la fronte corrugata, come un cuoco che sente un odore e non sa dire di cosa.",
		"guarda altrove, poi torna di scatto, per coglierlo sul fatto.",
	},
	["cls.mage.battle.w37.near.019"] = {
		"Altri tre passi. Non chiedo molto. Tre.",
		"Potresti indietreggiare un po'? Ancora un po'. No? Niente?",
		"Qualcuno faccia due passi indietro. Tu o io, è uguale.",
	},
	["cls.mage.battle.w37.near.020"] = {
		"Tre passi sono una frase intera. Senza, mi resta una parola.",
		"Con tre passi faccio paura. Senza, sono una persona vestita di stoffa.",
		"Senza spazio, niente grammatica.",
	},
	["cls.mage.battle.w37.near.021"] = {
		"Darei un anno di studio per tre passi di spazio.",
		"Tre passi. Mai desiderato tanto una cosa così piccola.",
		"Solo tre passi. Per piacere.",
	},
	["cls.mage.battle.w37.near.022"] = {
		"Vieni pure a prendermi. Dove arrivi resti, e io no.",
		"So inchiodarti a terra. Per poco. Basta.",
	},
	["cls.mage.battle.w37.near.023"] = {
		"Il balzo è per i guai veri. Che cosa sono i guai veri? Alla svelta.",
		"Il balzo, adesso? No. Adesso? No. ...Adesso?",
	},
	["cls.mage.battle.w37.near.024"] = {
		"Indietro. Indietro. Cosa c'è dietro? Indietro lo stesso.",
		"Cammino all'indietro sulla fiducia. Di chi, non saprei.",
		"Dietro di me ci sia il nulla. Tanto, tanto nulla.",
	},
	["cls.mage.battle.w37.near.025"] = {
		"arretra con una mano tesa dietro la schiena, a cercare quel che potrebbe esserci.",
		"cede terreno come su una scala senza lume.",
	},
	["cls.mage.battle.w37.near.026"] = {
		"Se dietro di me c'è una buca, abbi la cortesia di dirlo.",
		"Sto andando all'indietro. Se vedi un fosso, un fischio.",
		"Cos'ho dietro? No, non dirlo con quel tono.",
	},
	["cls.mage.battle.w37.near.027"] = {
		"Gli occhi là davanti. Del terreno si occupano i talloni.",
		"Prima i talloni. Guidino loro.",
	},
	["cls.mage.battle.w37.near.028"] = {
		"Se mi arriva addosso, tutto quel che ho studiato deve stare in una parola.",
		"Se me lo ritrovo addosso: corto, brutto, subito.",
		"Da vicino, l'ingegno è lento.",
	},
	["cls.mage.battle.w37.near.029"] = {
		"Che mi raggiunga. La paura è questa, tutta qui. Guardala una volta, poi al lavoro.",
		"Il rumore lo sopporto. Quello che non sopporto è l'idea che mi afferri.",
	},
	["cls.mage.battle.w37.near.030"] = {
		"No. Non avvicinarti. Ti prego.",
		"Stammi lontano, per favore. Non so farlo con dolcezza.",
		"Te lo sto chiedendo. Resta lì.",
	},
	["cls.mage.battle.w37.near.031"] = {
		"tiene avanti i palmi aperti, come se all'aria si potesse chiedere di restare chiusa.",
		"si stringe attorno alla mano alzata, come attorno a una candela.",
	},
	["cls.mage.battle.w37.near.032"] = {
		"Colpisci forte quanto vuoi. Lo paga il mana, non le costole.",
		"Colpisci. So metterci qualcosa, in mezzo, e non è la stoffa.",
	},
	["cls.mage.battle.w37.nerve.001"] = {
		"Stavolta la testa non vuole tacere. Pazienza: lavorerò nel chiasso.",
		"Troppi pensieri. L'ago va infilato lo stesso.",
		"Che baccano, qui dentro. Si procede.",
	},
	["cls.mage.battle.w37.nerve.002"] = {
		"Il difficile è cominciare. Dopo è soltanto lavoro.",
		"Comincio. È qui che la salita è più ripida.",
		"Mi serve un inizio pulito. Al resto ci arrivo.",
	},
	["cls.mage.battle.w37.nerve.003"] = {
		"comincia, si ferma e comincia sul serio.",
		"forma una parola due volte senza suono; alla terza le dà voce.",
		"scarta una parola e ne prende un'altra.",
	},
	["cls.mage.battle.w37.nerve.004"] = {
		"Un po' di pazienza. La parola d'inizio s'incastra, come i cassetti.",
		"Ce l'ho sulla punta della lingua. Abbassati.",
		"La parola! La parola... ah, eccola.",
	},
	["cls.mage.battle.w37.nerve.005"] = {
		"Quel che è detto è detto. Che almeno sia la parola giusta.",
		"Nessuna parola rientra in bocca. Scegli bene.",
		"Una parola sola. Che sia vera.",
	},
	["cls.mage.battle.w37.nerve.006"] = {
		"Due camicie, un lenzuolo, quattro polsini. Perché il bucato, adesso?",
		"Con tutto quello che so, mi torna in mente il bucato.",
		"Il bucato? Adesso?",
	},
	["cls.mage.battle.w37.nerve.007"] = {
		"Il ricordo di un odore di vernice, dal nulla. Perché quello? Perché ora?",
		"Vernice. Via, vernice, via.",
		"Fra tutti gli odori, la vernice.",
	},
	["cls.mage.battle.w37.nerve.008"] = {
		"Cannella! Ecco cosa mancava. Scusa, è un'altra faccenda.",
		"Mi è appena tornato in mente dove ho messo la chiave. Proprio adesso.",
		"Ferma tutto, avevo quasi il nome di quella signora.",
	},
	["cls.mage.battle.w37.nerve.009"] = {
		"mormora quella che pare una lista della spesa, si acciglia e comincia sul serio.",
		"dice «candele, spago, aceto» con gran fermezza, e solo poi le parole giuste.",
		"sussurra «aceto», e pare {g:seccato|seccata}.",
	},
	["cls.mage.battle.w37.nerve.010"] = {
		"La paura nella colonna di sinistra, il lavoro a destra. Si parte da destra.",
		"Due elenchi: cosa temo, cosa so fare. Ne serve uno solo.",
		"Metti le paure in ordine di grandezza. Bene. Adesso lasciale lì.",
	},
	["cls.mage.battle.w37.nerve.011"] = {
		"Ho paura. Ho anche molto metodo.",
		"Paura sì. Distrazione no.",
		"Può tremarmi la voce. L'ordine delle cose no.",
	},
	["cls.mage.battle.w37.nerve.012"] = {
		"So di preciso cosa può andare storto. Comincio lo stesso.",
		"Gli imprevisti possibili sono undici. Si parte.",
		"Il peggio l'ho immaginato nei particolari. Non mi ha fermato.",
	},
	["cls.mage.battle.w37.nerve.013"] = {
		"Con gli anni la paura non se ne va. Impara a stare in fila.",
		"Dopo anni bussa sempre. Io la saluto ed esco.",
	},
	["cls.mage.battle.w37.nerve.014"] = {
		"Non sto gridando! Sto mirando!",
		"Calma assoluta! Non si sente?",
		"Mai avuta tanta calma! Mai!",
	},
	["cls.mage.battle.w37.nerve.015"] = {
		"Eccola, la contentezza. Qui non ha niente da fare.",
		"Per un attimo mi è piaciuto. Da tenere d'occhio.",
		"Chi è che gongola, qui dentro? Ah. Sono io.",
	},
	["cls.mage.battle.w37.nerve.016"] = {
		"sorride, se ne accorge, e mette via il sorriso.",
		"si copre un sorriso col dorso della mano, finché non è passato.",
	},
	["cls.mage.battle.w37.nerve.017"] = {
		"Vorrei che mi piacesse di meno.",
		"Non farmici prendere gusto.",
		"Speravo di non esserci {g:portato|portata}. Invece.",
	},
	["cls.mage.battle.w37.nerve.018"] = {
		"Non badare al sorriso. È curiosità, giuro.",
		"Ma quale entusiasmo. Parlo sempre così in fretta.",
	},
	["cls.mage.battle.w37.nerve.019"] = {
		"Qualcuno guarda? Schiena dritta, nel dubbio.",
		"Se è sembrato strano, l'ho fatto apposta.",
		"Perché ho l'impressione che ci sia un pubblico?",
	},
	["cls.mage.battle.w37.nerve.020"] = {
		"aggiunge uno svolazzo che nessuno ha chiesto, poi il gesto che conta.",
		"concede uno svolazzo agli spettatori, veri o presunti.",
	},
	["cls.mage.battle.w37.nerve.021"] = {
		"Diciassette, diciannove, ventitré... non badarci, mi aiuta.",
		"Centoquarantaquattro. No, tu non c'entri.",
		"Riporto di due... sì, eccomi.",
	},
	["cls.mage.battle.w37.nerve.022"] = {
		"guarda le proprie mani, che si stanno già muovendo.",
		"segue il proprio gesto con un attimo di ritardo.",
	},
	["cls.mage.battle.w37.nerve.023"] = {
		"Hanno deciso le mani. Io sono qui per parlare.",
		"Scusale. Cominciano senza di me.",
		"Prima le mani, poi le ragioni. Non è la mia abitudine migliore.",
	},
	["cls.mage.battle.w37.nerve.024"] = {
		"Lunga o breve, la terza sillaba? Lunga. È sempre stata lunga.",
		"È lunga. Quasi di sicuro è lunga.",
		"Dilla lunga, e con faccia tosta.",
	},
	["cls.mage.battle.w37.nerve.025"] = {
		"C'è una sillaba che non mi convince. Lo saprai subito dopo di me.",
		"Se parte storto, è colpa della quarta sillaba.",
	},
	["cls.mage.battle.w37.nerve.026"] = {
		"rallenta sulla sillaba difficile, come si fa sotto una trave bassa.",
		"prova la sillaba difficile in due modi, e tiene il secondo.",
		"lascia un piccolo spazio prudente intorno a una sillaba.",
	},
	["cls.mage.battle.w37.nerve.027"] = {
		"Mi ammacco come una pera. Eppure eccomi.",
		"Mi vengono i lividi solo a guardarmi. Quindi guarda altrove.",
	},
	["cls.mage.battle.w37.nerve.028"] = {
		"Fragile sì. Spostabile no.",
		"Rompermi si può. Mettermi fretta no.",
	},
	["cls.mage.battle.w37.nerve.029"] = {
		"sta ben {g:dritto|dritta}, per qualcuno con così poca imbottitura.",
		"pianta i piedi con gran cura, e lì li lascia.",
	},
	["cls.mage.battle.w37.nerve.030"] = {
		"C'è un bottone appeso all'ultimo filo. Ovvio che lo vedo adesso.",
		"Quel bottone sta per cedere. Resisti, bottone.",
	},
	["cls.mage.battle.w37.nerve.031"] = {
		"Un momento. Ho un laccio slegato.",
		"Se inciampo nel laccio, tu non hai visto niente.",
		"Ho i bottoni storti? No? Va bene.",
	},
	["cls.mage.battle.w37.nerve.032"] = {
		"scopre che un polsino è più lungo dell'altro, e accantona la questione.",
		"prima di tutto, infila dentro un filo che pende.",
	},
	["cls.mage.battle.w37.nerve.033"] = {
		"Chiedo scusa in anticipo. A tutti. Al terreno, soprattutto.",
		"Se lo sbaglio, si sappia che ci stavo provando.",
		"Di quel che succede adesso, la metà è voluta.",
	},
	["cls.mage.battle.w37.nerve.034"] = {
		"Potrei essere in una bottega tranquilla, a dividere chiodi.",
		"C'è gente che di lavoro mette etichette ai barattoli. Che invidia.",
		"L'apicoltura. Dell'apicoltura si parla un gran bene.",
	},
	["cls.mage.battle.w37.nerve.035"] = {
		"ha la faccia di chi contava di passare il tempo a far conti.",
		"guarda oltre il nemico, per un attimo, verso un posto molto più noioso.",
	},
	["cls.mage.battle.w37.nerve.036"] = {
		"Non raccontare che avevo paura. C'è chi si preoccuperebbe.",
		"C'è chi mi sgriderebbe, per questo. A ragione.",
	},
	["cls.mage.battle.w37.nerve.037"] = {
		"Posso rifarlo tutte le volte che serve.",
		"Se non riesce, lo dirò meglio. E poi meglio di così.",
		"Nove prove fallite non mi spaventano. C'è la decima.",
	},
	["cls.mage.battle.w37.nerve.038"] = {
		"serra la mascella come un chiavistello che va a posto.",
		"si sporge appena in avanti, come contro un portone pesante.",
	},
	["cls.mage.battle.w37.nerve.039"] = {
		"L'inizio lo so. La fine la immagino. Il mezzo, meglio non guardarlo.",
		"E il mezzo? Zitti, sul mezzo.",
		"Salta avanti col pensiero: è finita, c'è silenzio. Adesso comincia.",
	},
	["cls.mage.battle.w37.nerve.040"] = {
		"Ho un inizio e una fine. Il mezzo è un problema anche tuo.",
		"Se mi chiedi del mezzo, cambio argomento.",
	},
	["cls.mage.battle.w37.nerve.041"] = {
		"Ho i pensieri con gli stivali pesanti.",
		"È come pensare attraverso la lana. Scegli parole corte.",
		"Stanchezza, lassù dove tengo le parole. Eppure arrivano.",
	},
	["cls.mage.battle.w37.nerve.042"] = {
		"Ho già la testa piena. Dovrai stringerti.",
		"La versione breve, per favore. Ho già pensato troppo.",
	},
	["cls.mage.battle.w37.nerve.043"] = {
		"strizza gli occhi due volte, come chi pulisce una lavagna.",
		"perde il filo, e lo ritrova con visibile fatica.",
	},
	["cls.mage.battle.w37.nerve.044"] = {
		"Si parte col sinistro. Che serva, non posso dimostrarlo.",
		"Prima il piede sinistro. Non fare domande.",
	},
	["cls.mage.battle.w37.nerve.045"] = {
		"Il cuore conta più svelto di me. Non inseguirlo.",
		"Corra pure, il cuore. Il conto lo tengo io.",
	},
	["cls.mage.battle.w37.nerve.046"] = {
		"Questi tonfi? Il mio cuore. Parla più forte.",
		"Se senti il mio cuore, fai finta di niente.",
	},
	["cls.mage.battle.w37.notice.001"] = {
		"tiene alzato un palmo, con garbo, finché l'ultima sillaba non è al suo posto.",
		"chiede pazienza al nemico con il palmo alzato, e la consuma tutta.",
	},
	["cls.mage.battle.w37.notice.002"] = {
		"fa al nemico una domanda breve, e sembra dispiacersi di non poter aspettare la risposta.",
		"rivolge al nemico una domanda sincera e, per un istante, aspetta davvero.",
	},
	["cls.mage.battle.w37.notice.003"] = {
		"comincia un inchino come si deve, arriva ai gomiti e lascia perdere.",
		"attacca un saluto solenne e lo molla alla seconda parola.",
		"tenta insieme un inchino e un incantesimo. Ci rimette l'inchino.",
	},
	["cls.mage.battle.w37.notice.004"] = {
		"parla al nemico come si parla a un bambino con la febbre.",
		"abbassa la voce finché è quasi gentile. Le mani restano alzate.",
	},
	["cls.mage.battle.w37.notice.005"] = {
		"promette al nemico la rovina totale, col tono di chi ordina della farina.",
		"minaccia il nemico come se leggesse il prezzo delle rape.",
		"recita una minaccia, e salta la parte noiosa.",
	},
	["cls.mage.battle.w37.notice.006"] = {
		"dice un numero ad alta voce, squadra il nemico e ne dice uno più piccolo.",
		"comunica al nemico un numero, senza spiegazioni.",
		"annuncia al nemico una cifra, poi la corregge al rialzo.",
	},
	["cls.mage.battle.w37.notice.007"] = {
		"offre al nemico una sedia che non esiste.",
		"invita il nemico ad accomodarsi su un posto invisibile, e pare proprio sincerità.",
	},
	["cls.mage.battle.w37.notice.008"] = {
		"ringrazia il nemico d'essere qui, con calore, e alza tutte e due le mani.",
		"ringrazia in anticipo il nemico per l'aiuto, senza dire in che cosa.",
	},
	["cls.mage.battle.w37.notice.009"] = {
		"fa spostare il nemico un po' a destra, come chi appende un quadro.",
		"indica al nemico, con pazienza, dove dovrebbe mettersi.",
		"fa segno al nemico: a sinistra, più a sinistra, alt.",
	},
	["cls.mage.battle.w37.notice.010"] = {
		"dice al nemico, con parole semplici, che le cose potevano andare altrimenti.",
		"rivolge al nemico qualcosa che somiglia a un rimpianto, e forse lo è.",
	},
	["cls.mage.battle.w37.notice.011"] = {
		"dice per favore al nemico, a bassa voce, con la parola dopo già pronta.",
		"prega il nemico di andarsene, le mani già chiuse a coppa intorno a qualcosa che non si vede.",
	},
	["cls.mage.battle.w37.notice.012"] = {
		"dà al nemico un nome di sei sillabe, e aspetta che faccia effetto.",
		"insulta il nemico con parole così lunghe che poi bisogna spiegargliele.",
	},
	["cls.mage.battle.w37.notice.013"] = {
		"mette in guardia il nemico, si dilunga, perde il filo e riassume: scappa.",
		"comincia un avvertimento molto dettagliato, poi dice soltanto: bum.",
	},
	["cls.mage.battle.w37.notice.014"] = {
		"dice una frase sola, senza alzare il tono, e l'aria si scosta per farla passare.",
		"parla al nemico senza gridare, e non va persa una parola.",
	},
	["cls.mage.battle.w37.notice.015"] = {
		"comunica al nemico le sue probabilità, le arrotonda per difetto e si scusa dell'arrotondamento.",
		"calcola le probabilità del nemico e, per educazione, non gliele dice.",
	},
	["cls.mage.battle.w37.notice.016"] = {
		"saluta il nemico con ogni consonante al suo posto.",
		"augura al nemico una buona giornata, scandendo come se le parole potessero esplodere.",
	},
	["cls.mage.battle.w37.notice.017"] = {
		"Gli ho promesso che sarà una cosa breve. Chi volevo consolare?",
		"Ho detto che farò presto. L'ho detto a lui, ma ero io ad ascoltare.",
	},
	["cls.mage.battle.w37.notice.018"] = {
		"Che corra pure. I miei errori abitano tutti nella fretta.",
		"Nella fretta ci tengo gli errori. Non ci vado.",
		"Con calma. La fretta la lascio tutta a lui.",
	},
	["cls.mage.battle.w37.notice.019"] = {
		"Ho chiesto quanto corre. Adesso mi toccherà scoprirlo.",
		"Ho chiesto. Silenzio. Questa la dovrò misurare.",
	},
	["cls.mage.battle.w37.notice.020"] = {
		"Di' di sì. Ti prego, di' di sì. L'altra cosa è già pronta.",
		"Accetta. Non voglio usare quello che ho in mano.",
	},
	["cls.mage.battle.w37.notice.021"] = {
		"Gli ho detto che sono {g:tranquillo|tranquilla}. Ci ha creduto più di me.",
		"Ho detto che non ho paura. La voce se l'è cavata bene.",
	},
	["cls.mage.battle.w37.notice.022"] = {
		"L'ho chiamato cosa, ad alta voce. Per sé, di sicuro, è un io.",
		"Ho detto quella cosa lì. A me, a sentirmelo dire, dispiacerebbe.",
	},
	["cls.mage.battle.w37.notice.023"] = {
		"Tante parole, e nemmeno una che dica: torna a casa.",
		"Dovrebbe esserci una parola che fa girare il nemico e lo manda a casa.",
		"La parola per rimandarli a casa non l'ha trovata nessuno. L'avrei detta volentieri.",
	},
	["cls.mage.battle.w37.notice.024"] = {
		"Nove sillabe senza un inciampo, e una risposta pronta mai.",
		"La battuta giusta arriverà. Tra un'ora.",
	},
	["cls.mage.battle.w37.notice.025"] = {
		"Per favore, ho detto. A quello. Ad alta voce.",
		"Perché tanta educazione? Ma sì, continua: almeno su di me funziona.",
	},
	["cls.mage.battle.w37.notice.026"] = {
		"La voce, almeno, gentile. Al resto pensano le mani.",
		"Un tono gentile, se non altro. Non consuma mana.",
	},
	["cls.mage.battle.w37.notice.027"] = {
		"Parlo troppo. È che mi spaventa il vuoto prima dell'incantesimo.",
		"Finché parlo, non mi sento pensare.",
	},
	["cls.mage.battle.w37.notice.028"] = {
		"Forse non capisce una parola. Nemmeno la gente, che però annuisce.",
		"Mi segue? L'attenzione è quella che trovo dappertutto.",
		"Almeno non mi dice: sì, ma in pratica?",
	},
	["cls.mage.battle.w37.notice.029"] = {
		"Che modo di rivolgersi a chi non si conosce.",
		"C'è chi comincia con buongiorno. Io comincio così.",
		"È la prima cosa che sente da me, e non sarà bella.",
	},
	["cls.mage.battle.w37.plan.001"] = {
		"Primo punto: tu. Un secondo punto non c'è.",
		"Tutto il resto si metta in coda dietro di te.",
		"Tu, dunque. In cima alla lista.",
	},
	["cls.mage.battle.w37.plan.002"] = {
		"Prima la cosa noiosa. Poi, se proprio serve, quella brillante.",
		"Comincio dal noioso. Il resto aspetta.",
		"La cosa noiosa, ma fatta bene.",
	},
	["cls.mage.battle.w37.plan.003"] = {
		"mormora un elenco di tre cose da fare e comincia dalla seconda.",
		"sussurra due, poi uno, poi tre.",
		"spunta un elenco che non vede nessuno.",
	},
	["cls.mage.battle.w37.plan.004"] = {
		"Prima questo, poi quello. Quello quale? Non importa. Questo.",
		"Avevo un ordine per tutto questo. Cominciava per M. O per N.",
		"Comincia da dove vuoi. Da una parte qualsiasi. Ma comincia!",
	},
	["cls.mage.battle.w37.plan.005"] = {
		"Il falegname bussa sulla trave prima di tagliare. Dunque: busso.",
		"Un colpetto. Ascolto. Poi taglio.",
	},
	["cls.mage.battle.w37.plan.006"] = {
		"Non giudicarmi dal primo. Quello serve solo a salutare.",
		"Il primo è mingherlino. Il secondo è cresciuto a bistecche.",
		"Giusto un assaggio, per cominciare.",
	},
	["cls.mage.battle.w37.plan.007"] = {
		"prepara qualcosa di piccolo e semplice, come si prova un gradino prima di fidarsi.",
		"comincia in piccolo, una mano appena sollevata e l'altra tenuta da parte.",
		"alza una mano. Una sola.",
	},
	["cls.mage.battle.w37.plan.008"] = {
		"Un inizio modesto. I superbi aprono con tutto, e dopo sono solo gente vestita di stoffa.",
		"Si parte dal poco. L'orgoglio aspetti fuori.",
	},
	["cls.mage.battle.w37.plan.009"] = {
		"Quello lungo vuole tre secondi di pace. E chi mai ne ha avuti tre?",
		"Versione lunga? Corta? Corta.",
		"Quello corto, allora. Che delusione.",
	},
	["cls.mage.battle.w37.plan.010"] = {
		"Questo è lungo da dire. Porta pazienza.",
		"Ti spiace aspettare un momento? Il mio ha parecchie sillabe.",
		"Mi serve ancora qualche sillaba.",
	},
	["cls.mage.battle.w37.plan.011"] = {
		"Quattro secondi sono tanti, a stare immobili fidandosi della propria bocca.",
		"Immobile. Dillo tutto. Il coraggio sta lì.",
		"Non muoverti. Continua a parlare.",
	},
	["cls.mage.battle.w37.plan.012"] = {
		"prova a fior di labbra la versione lunga, scuote la testa e ripiega sulla corta.",
		"accorcia una frase in silenzio, un pezzo dopo l'altro, finché non sta nel tempo che c'è.",
	},
	["cls.mage.battle.w37.plan.013"] = {
		"Lì no. Nemmeno lì. Qui può andare.",
		"Io dove mirerei? Ecco. Lì no.",
		"Dappertutto, ma non lì.",
	},
	["cls.mage.battle.w37.plan.014"] = {
		"si sposta di mezzo passo a sinistra, valuta il risultato e ne aggiunge un altro mezzo.",
		"prova due punti in cui piazzarsi, li scarta entrambi e torna al primo.",
	},
	["cls.mage.battle.w37.plan.015"] = {
		"Io mi sposto. Non sentirti in obbligo di seguirmi.",
		"Puoi metterti lì? No, lì. Lascia stare, mi sposto io.",
	},
	["cls.mage.battle.w37.plan.016"] = {
		"Mai due volte nello stesso punto. È lì che trovano i prudenti che si erano stancati.",
		"Dillo e spostati. Dillo e spostati.",
	},
	["cls.mage.battle.w37.plan.017"] = {
		"Una cosa la tengo da parte: quella che so dire anche con la paura addosso.",
		"Quale regge al panico? Bene. Quella la conservo.",
	},
	["cls.mage.battle.w37.plan.018"] = {
		"Stai per conoscere quasi tutto quello che so.",
		"Uno lo tengo per me. Indovina quale.",
		"Tutti i miei trucchi tranne uno.",
	},
	["cls.mage.battle.w37.plan.019"] = {
		"tiene due dita ben chiuse contro il palmo, e lì qualcosa resta da parte.",
		"mostra al nemico una mano aperta e l'altra la tiene dietro la schiena, chiusa.",
		"tiene una mano fuori dalla faccenda.",
	},
	["cls.mage.battle.w37.plan.020"] = {
		"Tieni da parte quanto basta per andartene. Anche andarsene ha un prezzo.",
		"Mai spendere la via del ritorno.",
	},
	["cls.mage.battle.w37.plan.021"] = {
		"Il Controincantesimo aspetta. Le chiacchiere lasciale passare.",
		"Taglia la parola su cui si appoggia, mai la prima.",
		"Aspetta la rincorsa prima della parola lunga. Poi: no.",
	},
	["cls.mage.battle.w37.plan.022"] = {
		"Quando mi interrompono, la magia parte di lato. Chiedi a chi stava di lato.",
		"Lasciami finire. Davvero. Conviene a tutti.",
		"Non adesso, sono soltanto a metà.",
	},
	["cls.mage.battle.w37.plan.023"] = {
		"tiene una parola fra i denti come un sarto lo spillo, le mani già al lavoro.",
		"si ferma a metà parola e la custodisce, le labbra socchiuse, in attesa del varco.",
		"aspetta, la bocca piena di consonanti.",
	},
	["cls.mage.battle.w37.plan.024"] = {
		"Una delle mie frasi andrà in pezzi. Scelgo adesso quale posso perdere.",
		"Davanti mando quella che posso permettermi di perdere.",
	},
	["cls.mage.battle.w37.plan.025"] = {
		"L'uscita la cerco adesso, che guardare non costa niente.",
		"Un'uscita. Due. Bene, si comincia.",
		"Prima l'uscita. Poi il coraggio.",
	},
	["cls.mage.battle.w37.plan.026"] = {
		"Io so già come me ne vado. Tu ci hai pensato?",
		"Un'uscita ce l'ho. Spero di sprecarla.",
	},
	["cls.mage.battle.w37.plan.027"] = {
		"individua la via d'uscita con un'occhiata di traverso e le rivolge il piede dietro.",
		"guarda il nemico, la via d'uscita e poi il nemico, in quest'ordine.",
	},
	["cls.mage.battle.w37.plan.028"] = {
		"Il balzo lo tengo. Lo tengo. Lo tengo. Il piano è questo.",
		"Il balzo è per il secondo errore. Il primo è compreso nel prezzo.",
	},
	["cls.mage.battle.w37.plan.029"] = {
		"Piano uno, piano due. Il tre è correre, quindi vediamo di far bene i primi due.",
		"Il piano tre è correre. Tutto di ginocchia.",
		"Piano uno. Incrocia le dita.",
	},
	["cls.mage.battle.w37.plan.030"] = {
		"Se non funziona, vedrai qualcosa di molto meno elegante.",
		"L'altro piano è più disordinato.",
		"Spera che riesca con le buone maniere. Le altre non ti piacerebbero.",
	},
	["cls.mage.battle.w37.plan.031"] = {
		"borbotta un se, poi un altro se, poi un allora molto deciso.",
		"discute un attimo per conto suo, perde, e si mette in posizione.",
		"ripassa l'ultimo piano, poi il primo.",
	},
	["cls.mage.battle.w37.plan.032"] = {
		"Qualcosa andrà storto. Ho un secondo per dispiacermene, poi si lavora.",
		"Il rammarico dopo. Adesso il lavoro.",
	},
	["cls.mage.battle.w37.plan.033"] = {
		"E se fallisce? E il secondo? E il terzo? Comincia. Ti prego, comincia.",
		"Ho previsto undici disastri. Arriverà il dodicesimo.",
		"Basta coi se. Via.",
	},
	["cls.mage.battle.w37.plan.034"] = {
		"Aspetta, me n'è venuta una migliore.",
		"Cambio di piano. Per te è peggio, mi dispiace.",
		"Dimentica quello che stavo per fare. Io l'ho già dimenticato.",
	},
	["cls.mage.battle.w37.plan.035"] = {
		"inizia un gesto, aggrotta la fronte e lo piega in un altro senza abbassare la mano.",
		"cancella un segno incompiuto con il palmo aperto e ne comincia uno più semplice.",
		"disfa il gesto e lo rifà da capo.",
	},
	["cls.mage.battle.w37.plan.036"] = {
		"Io vorrei farlo bene. A te conviene che me la prenda comoda.",
		"Nessuna fretta. Faccio danni solo quando sto {g:attento|attenta}.",
	},
	["cls.mage.battle.w37.plan.037"] = {
		"Le mani vogliono correre. Su questo le mani non hanno mai avuto ragione.",
		"Metà di questa velocità. Adesso la metà della metà.",
		"Mani, aspettate la testa.",
	},
	["cls.mage.battle.w37.plan.038"] = {
		"Svelto e brutto, allora.",
		"Niente fronzoli. Niente inchini. Ecco.",
	},
	["cls.mage.battle.w37.plan.039"] = {
		"parla come chi versa l'olio a gocce, e non si lascia mettere fretta.",
		"aspetta. Aspetta un altro po'. Poi le mani si muovono insieme.",
	},
	["cls.mage.battle.w37.plan.040"] = {
		"Qualunque cosa sia, avrà un centro. Mira lì.",
		"Al centro. I bordi lasciamoli ai vanitosi.",
		"Al centro. Al centro. Non dove fa scena. Al centro.",
	},
	["cls.mage.battle.w37.plan.041"] = {
		"Il terreno non schiva mai. Comincio dal terreno.",
		"Io miro per terra. Se vuoi scansarti dalla terra, fai pure.",
	},
	["cls.mage.battle.w37.plan.042"] = {
		"sceglie un punto non più largo di una moneta e non lo lascia più con lo sguardo.",
		"abbassa la mira di un palmo, poi ancora di un dito.",
		"mira basso. Poi più basso.",
	},
	["cls.mage.battle.w37.plan.043"] = {
		"Ce n'è uno grosso. Ma bisogna meritarselo.",
		"Quello buono non è per i saluti.",
		"Quello grosso puoi chiederlo. Io posso dire di no.",
	},
	["cls.mage.battle.w37.plan.044"] = {
		"Il grosso non è per cominciare. Il grosso non è per cominciare. Bene.",
		"Posa quello grosso. Giù, ho detto.",
	},
	["cls.mage.battle.w37.plan.045"] = {
		"La parola grande per ultima, e solo se tutte le piccole hanno fallito.",
		"Non la parola grande. Non per questo.",
	},
	["cls.mage.battle.w37.plan.046"] = {
		"fa partire dalla spalla un gesto enorme e lo conclude con due dita.",
		"prende la rincorsa per qualcosa di enorme, poi fa una cosa piccola e precisa.",
		"comincia in grande e finisce in piccolo.",
	},
	["cls.mage.battle.w37.plan.047"] = {
		"Le mani, se ha mani. I piedi, se ha piedi. Dopo, niente di preciso.",
		"Guardo tutto. Non fisso niente.",
		"Guarda. Guarda. Ora smetti di guardare.",
	},
	["cls.mage.battle.w37.plan.048"] = {
		"guarda in alto, poi in basso, poi allarga lo sguardo e non lo posa su niente.",
		"studia il nemico da terra in su, una volta sola, come si scorre un listino.",
	},
	["cls.mage.battle.w37.plan.049"] = {
		"Guardo un po' alla tua sinistra. Funziona meglio, fidati.",
		"Non badare se ti fisso. Sto leggendo un po' più avanti.",
	},
	["cls.mage.battle.w37.plan.050"] = {
		"Arriva all'ultima sillaba. Le altre servono solo ad accompagnarla.",
		"È l'ultima sillaba che lavora. Non mangiartela.",
		"Fino in fondo. Poi guardi.",
	},
	["cls.mage.battle.w37.plan.051"] = {
		"Ormai ho cominciato. Smettere sarebbe scortese.",
		"A metà non ci si ferma.",
	},
	["cls.mage.battle.w37.plan.052"] = {
		"Cominciato da questa mano, e da questa mano finito.",
		"Ciò che apro qui, qui lo chiudo.",
	},
	["cls.mage.battle.w37.plan.053"] = {
		"ripassa con le labbra tutta la frase, fino in fondo, prima di darle voce.",
		"concede all'ultima sillaba tutto il tempo che le spetta.",
		"chiude la frase come un chiavistello.",
	},
	["cls.mage.battle.w37.plan.054"] = {
		"Se viene bello, non guardare.",
		"Lo ammiro dopo. A memoria.",
		"Guarda avanti. Lascia che brilli.",
	},
	["cls.mage.battle.w37.plan.055"] = {
		"Sarà bellissimo, e io me lo perderò. Il mestiere è questo.",
		"Poi dimmi se era bello.",
	},
	["cls.mage.battle.w37.plan.056"] = {
		"si toglie un sorrisetto di orgoglio col dorso della mano e torna a guardare avanti.",
		"si sforza, e si vede, di non sembrare {g:soddisfatto|soddisfatta}.",
	},
	["cls.mage.battle.w37.plan.057"] = {
		"Le cose luminose attirano lo sguardo. Che splendano da sole: io guardo avanti.",
		"Chi si incanta a guardare la luce non vede cosa arriva dietro.",
	},
	["cls.mage.battle.w37.plan.058"] = {
		"Indietro, sì. Di spalle, mai.",
		"Non voltarti. Qualunque cosa senti, non voltarti.",
	},
	["cls.mage.battle.w37.plan.059"] = {
		"Posso arretrare davanti a te. Voltarti le spalle, no.",
		"Mi vedrai soltanto di fronte.",
	},
	["cls.mage.battle.w37.plan.060"] = {
		"mette un tallone dietro l'altro senza guardare a terra, e lascia che si arrangino loro.",
		"gira insieme al nemico, sempre di fronte, puntuale come l'ago di una bussola.",
	},
	["cls.mage.battle.w37.plan.061"] = {
		"Che finisca in modo pulito. Nessuno deve aspettare mentre io imparo a farlo bene.",
		"Una volta sola, allora. E come si deve.",
	},
	["cls.mage.battle.w37.plan.062"] = {
		"Mi piace lasciare tutto come l'ho trovato. Tu sarai l'eccezione.",
		"Dopo, riordino sempre. Nel disordine ci sei anche tu.",
	},
	["cls.mage.battle.w37.plan.063"] = {
		"A occhio, il freddo non gli piace. Vediamo di quanto mi sbaglio.",
		"Tiro a indovinare. Controllo. Indovino meglio.",
	},
	["cls.mage.battle.w37.plan.064"] = {
		"Ho una teoria su di te. Reggiti a qualcosa.",
		"Fammi sbagliare su di te una volta. Una soltanto.",
		"Per ora sei solo una mia idea. Sto per verificare.",
	},
	["cls.mage.battle.w37.plan.065"] = {
		"sussurra una supposizione, aspetta, e ne sussurra una migliore.",
		"si sporge appena di lato, e confronta il nemico con qualcosa di calcolato prima.",
	},
	["cls.mage.battle.w37.plan.066"] = {
		"pianta i piedi, poi scioglie le mani.",
		"guarda solo la cosa che viene subito dopo.",
	},
	["cls.mage.battle.w37.plan.067"] = {
		"riordina qualcosa di invisibile con dita svelte, da sinistra a destra.",
		"mette la seconda cosa invisibile al primo posto.",
	},
	["cls.mage.battle.w37.say.001"] = {
		"Ti avverto: io le frasi le finisco.",
		"Lasciare una frase a metà non è nel mio carattere. Regolati.",
		"Quello che comincio a dire, lo dico fino al punto.",
	},
	["cls.mage.battle.w37.say.002"] = {
		"Spostati, per cortesia. Quel che arriva va dritto.",
		"Tiro dritto. Fatti trovare altrove.",
		"Lì no. Lì è dove va a finire.",
	},
	["cls.mage.battle.w37.say.003"] = {
		"Vai, ti prego. Quel che mi parte dalle mani non si richiama.",
		"Quando lo lascio andare non torna indietro. Perciò vai tu, prima.",
	},
	["cls.mage.battle.w37.say.004"] = {
		"Basta così. Per ora sto solo parlando.",
		"Queste sono ancora soltanto parole. Fermati finché lo sono.",
		"Basta. La prossima parola fa qualcosa.",
	},
	["cls.mage.battle.w37.say.005"] = {
		"Sei parole. Sette, se fai resistenza.",
		"A occhio bastano sei parole. Una settima, forse, per fare le cose per bene.",
		"Sei parole, e una l'ho già detta.",
	},
	["cls.mage.battle.w37.say.006"] = {
		"Il tempo di un uovo. Alla coque.",
		"Ci vorrà quanto un uovo. Sodo, alla peggio.",
		"Hai presente un uovo in pentola? Ecco, tanto così.",
	},
	["cls.mage.battle.w37.say.007"] = {
		"Per te direi quattro incantesimi. Arrotondo per eccesso.",
		"Quattro, a naso. Tre e qualcosa, a voler essere precisi.",
	},
	["cls.mage.battle.w37.say.008"] = {
		"La mia stima? Male, più o meno.",
		"Vuoi una previsione? Male. Posso sbagliare di poco.",
	},
	["cls.mage.battle.w37.say.009"] = {
		"Non era un insulto. Era un numero.",
		"Non ce l'ho con te. Sto contando.",
		"Suona male, lo so. È aritmetica.",
	},
	["cls.mage.battle.w37.say.010"] = {
		"Il lavoro fatto in fretta viene male. Chiedi ai fornai.",
		"All'impasto metti fretta? No. E allora neanche a me.",
		"Con l'impasto nessuno alza la voce.",
	},
	["cls.mage.battle.w37.say.011"] = {
		"Secondo me vai a sinistra. Ci metto cinque monete di rame.",
		"Cinque di rame sulla sinistra. Non farmi sfigurare.",
		"Destra o sinistra? Io ho puntato sulla sinistra.",
	},
	["cls.mage.battle.w37.say.012"] = {
		"Scommetto che ne hai voglia quanto me. Cioè nessuna.",
		"Io non lo voglio, questo scontro. E scommetto neanche tu.",
	},
	["cls.mage.battle.w37.say.013"] = {
		"Presto: quanto pesi?",
		"Il peso, per favore. Va bene anche a occhio.",
		"Quanto peserai? Non è maleducazione, mi serve.",
	},
	["cls.mage.battle.w37.say.014"] = {
		"Che cosa fai, nei giorni tranquilli? Mi interessa davvero.",
		"Com'è una tua giornata qualunque? Prima di questa, intendo.",
		"C'è qualcosa che faresti più volentieri? Anch'io.",
	},
	["cls.mage.battle.w37.say.015"] = {
		"Undici. Ero a undici, su dodici.",
		"Undici cose in fila, ne mancava una, e adesso tu.",
	},
	["cls.mage.battle.w37.say.016"] = {
		"Brutto momento. Lo dico di tutti.",
		"Esiste un momento buono? A me non l'hanno mai fatto vedere.",
		"Fra tanti momenti. E va bene, questo.",
	},
	["cls.mage.battle.w37.say.017"] = {
		"Avevo pronta una presentazione intera. Con tanto di parte centrale.",
		"In breve, allora: salve.",
		"Buongiorno, il mio nome è... No. Non c'è tempo.",
	},
	["cls.mage.battle.w37.say.018"] = {
		"Sappi chi hai davanti: {g:un mago|una maga}, con tutto pronto e nessuna gioia.",
		"Hai di fronte {g:un mago|una maga}. Te lo dico perché tu possa scegliere.",
		"Qui c'è {g:un mago|una maga}. È giusto che tu lo sappia.",
	},
	["cls.mage.battle.w37.say.019"] = {
		"Può ancora finire con tutti in piedi.",
		"Non è obbligatorio che qualcuno cada. Ho controllato: si può.",
		"Tutti a casa, interi. Si può fare.",
	},
	["cls.mage.battle.w37.say.020"] = {
		"Se ti giri tu, mi giro anch'io. Al tre.",
		"Al tre, tu di là e io di qua. Uno. Due. Allora?",
		"Indietro tutti e due, con calma. Chi comincia?",
	},
	["cls.mage.battle.w37.say.021"] = {
		"Vai a casa. Dirò a tutti che hai vinto tu.",
		"Se te ne vai, la vittoria è tua. La racconto pure bene.",
		"Hai vinto. Complimenti. Arrivederci.",
	},
	["cls.mage.battle.w37.say.022"] = {
		"Un secchio. Ecco cosa ti ci voleva.",
		"La prossima volta porta un secchio. Pieno.",
		"Del secchio non ti ha parlato nessuno?",
	},
	["cls.mage.battle.w37.say.023"] = {
		"Un consiglio: evita chi borbotta numeri.",
		"Se qualcuno ti guarda e comincia a contare, vai via.",
	},
	["cls.mage.battle.w37.say.024"] = {
		"Un mago va fermato prima della prima parola. Questa era l'ottava.",
		"Per fermarmi c'era tempo fino a quattro parole fa.",
	},
	["cls.mage.battle.w37.say.025"] = {
		"Calma, calma. È una parola sola.",
		"Su, su. Una parolina, e basta.",
		"Piano. È più corta di quel che pensi.",
	},
	["cls.mage.battle.w37.say.026"] = {
		"Sto parlando piano. Lasciami continuare così.",
		"So anche fare rumore. Non chiedermelo, per favore.",
		"Questa è la mia voce bassa. Vorrei tenerla.",
	},
	["cls.mage.battle.w37.say.027"] = {
		"Mettiti giù. Di' che era stanchezza. Io ci credo.",
		"Se ti sdraiassi, nessuno avrebbe da ridire.",
	},
	["cls.mage.battle.w37.say.028"] = {
		"Rovina, sventura, eccetera.",
		"Trema, e tutto il resto. Sai come funziona.",
		"Rovina, cenere, disperazione. Dimentico qualcosa?",
	},
	["cls.mage.battle.w37.say.029"] = {
		"Un disastro, subito. Glielo incarto?",
		"Il solito disastro? Arriva.",
		"Disastro piccolo o grande? Facciamo grande.",
	},
	["cls.mage.battle.w37.say.030"] = {
		"Ci sono maghi più grandi. Dovrai accontentarti.",
		"Poteva capitarti di meglio. Invece ci sono io.",
	},
	["cls.mage.battle.w37.say.031"] = {
		"Guarda la sinistra. È la parte bella.",
		"La mano sinistra! Se la perdono sempre tutti.",
		"Stai guardando? Questo pezzo non è mica facile.",
	},
	["cls.mage.battle.w37.say.032"] = {
		"Ho paura anch'io. In ordine alfabetico.",
		"Paura, io? Sì. Ordinata, ma sì.",
	},
	["cls.mage.battle.w37.say.033"] = {
		"Funzionerà, su di te? Vorrei saperlo anch'io.",
		"Sui barili funziona. Su di te, chissà.",
		"Vuoi la verità? Non so che effetto ti fa.",
	},
	["cls.mage.battle.w37.say.034"] = {
		"Le mani mi tremano. Le parole no.",
		"Guardale pure, le mani. Poi però ascolta.",
	},
	["cls.mage.battle.w37.say.035"] = {
		"Chiedimi del pane. Vorrei tanto che mi chiedessi del pane.",
		"So fare anche il pane, sai. Farei volentieri quello.",
		"Hai fame? Dimmi che hai soltanto fame.",
	},
	["cls.mage.battle.w37.say.036"] = {
		"Ultime parole? Io ne ho nove.",
		"L'ultima parola? La mia è più lunga.",
	},
	["cls.mage.battle.w37.say.037"] = {
		"Non si tocca. E non si lecca.",
		"Non è roba da leccare.",
		"Guardare e non toccare. Come in bottega.",
	},
	["cls.mage.battle.w37.say.038"] = {
		"Di' un numero. Sbagliato.",
		"Pensa un numero. No, più piccolo.",
	},
	["cls.mage.battle.w37.say.039"] = {
		"Ammira! No, aspetta. Ecco, ammira.",
		"Preparati allo stupore. Non per questo. Per quest'altro.",
	},
	["cls.mage.battle.w37.say.040"] = {
		"Quarantuno, quarantadue. Scusa, dicevi?",
		"Non parlarmi. Quarantatré.",
		"Quarantaquattro. Così mi fai perdere il quarantacinque.",
	},
	["cls.mage.battle.w37.say.041"] = {
		"Dodici. Di cosa, lo scopri al tredici.",
		"Sono a dodici. Il tredici non piace a nessuno.",
		"Dodici. Non chiedere.",
	},
	["cls.mage.battle.w37.say.042"] = {
		"Tre. Due. Al due posso fermarmi. Di' qualcosa.",
		"Sto contando piano. La lentezza è per te.",
		"Due e mezzo. Vedi? Io ci provo.",
	},
	["cls.mage.battle.w37.say.043"] = {
		"Scappa, e alle spalle non ti tiro niente.",
		"Alle spalle non colpisco. Girati e vai.",
		"Se corri via, resto qui. Hai la mia parola.",
	},
	["cls.mage.battle.w37.say.044"] = {
		"Ho deciso che non mi piacerà.",
		"Non ci prenderò gusto. Aiutami a mantenerlo.",
		"No, per questo non sorrido.",
	},
	["cls.mage.battle.w37.say.045"] = {
		"Matrimoni no. Feste no. Questo sì.",
		"Le feste dei bambini non le faccio. Faccio questo.",
	},
	["cls.mage.battle.w37.say.046"] = {
		"Sei un bel lavoro. Mi dispiace che tocchi a me metterlo alla prova.",
		"Chi o che cosa ti ha fatto ci ha messo cura. Si vede.",
		"Un lavoro ottimo. Mi rincresce.",
	},
	["cls.mage.battle.w37.say.047"] = {
		"Bell'entrata. Le mie finiscono spesso con la manica nella maniglia.",
		"Come entrata in scena, niente male.",
	},
	["cls.mage.battle.w37.say.048"] = {
		"Un filo si spezza. Adesso prova con la tela.",
		"La stoffa è filo che ha avuto pazienza. Trattala con rispetto.",
		"Il filo è debole. La tela no. Pensaci.",
	},
	["cls.mage.battle.w37.say.049"] = {
		"Ti chiedi perché maniche così larghe. Continua a chiedertelo.",
		"Polsini larghi. Un motivo c'è. Indovina.",
	},
	["cls.mage.battle.w37.say.050"] = {
		"Un po' d'acqua, prima? Io la offro sempre.",
		"Acqua? È fresca. No? Allora procediamo.",
		"Hai sete? Sei ancora in tempo a fare l'ospite.",
	},
	["cls.mage.battle.w37.say.051"] = {
		"Scusa il disordine. Sta per arrivare.",
		"Avrei messo in ordine, ma a che pro?",
	},
	["cls.mage.battle.w37.say.052"] = {
		"Qualcuno che si offre! Finalmente. Non muoverti.",
		"Che gentilezza, prestarsi così. Mettiti dove vuoi.",
		"Mi serviva proprio qualcuno su cui provare. Grazie!",
	},
	["cls.mage.battle.w37.say.053"] = {
		"Un po' più a sinistra. Ecco. Grazie.",
		"Un passo a sinistra, se non è un disturbo. Perfetto.",
		"Puoi girarti appena? Dall'altra parte.",
	},
	["cls.mage.battle.w37.say.054"] = {
		"Se c'è una pozzanghera, stanne fuori.",
		"Lontano dalle pozzanghere. Dico sul serio.",
	},
	["cls.mage.battle.w37.say.055"] = {
		"Scusa, parola sbagliata. Quella giusta è questa.",
		"No, così vuol dire burro. Un momento.",
		"Aspetta, lo dico meglio.",
	},
	["cls.mage.battle.w37.say.056"] = {
		"La parola prodigi va bene sulle insegne. Si dice magia.",
		"Prestigiatore no: i prestigiatori li pagano.",
	},
	["cls.mage.battle.w37.say.057"] = {
		"Non sto indicando te. Un pelo più indietro.",
		"Il dito puntato non è maleducazione. È precisione.",
	},
	["cls.mage.battle.w37.say.058"] = {
		"Conosco quaranta modi di chiuderla. Cercavo il quarantunesimo.",
		"Quaranta modi di fare male. Li darei tutti per uno buono.",
		"Quaranta modi, e nessuno è gentile.",
	},
	["cls.mage.battle.w37.say.059"] = {
		"Che si ricordi almeno questo: prima ho chiesto.",
		"Io l'ho chiesto. Che valga qualcosa.",
		"L'ho chiesto una volta. L'avrei chiesto anche due.",
	},
	["cls.mage.battle.w37.slip.001"] = {
		"Chiedo scusa, pare che io mi stia pestando da {g:solo|sola}.",
		"L'orlo mi trattiene. Goditela pure, ma in fretta.",
		"L'orlo. Tutto bene. Era l'orlo.",
	},
	["cls.mage.battle.w37.slip.002"] = {
		"scosta l'orlo con un colpetto di tallone, una mossa pulita che a qualcuno è costata parecchi capitomboli.",
		"fa un passo indietro, e una cucitura dice la sua.",
	},
	["cls.mage.battle.w37.slip.003"] = {
		"Prima alzi l'orlo, poi il piede. C'è chi è morto per averlo fatto al contrario.",
		"Prima l'orlo, dopo il tallone. Le cose piccole al loro posto.",
		"Orlo. Tallone. Bene.",
	},
	["cls.mage.battle.w37.slip.004"] = {
		"Mi si è impigliata la manica. Dove? Addosso a me, a quanto pare.",
		"Un attimo, sono {g:attaccato|attaccata} a qualcosa.",
		"Manica. Manica! Da che parte stai?",
	},
	["cls.mage.battle.w37.slip.005"] = {
		"strattona la manica impigliata con una mano e tiene alta l'altra, come se le due non si conoscessero.",
		"perde una breve discussione con un polsino.",
	},
	["cls.mage.battle.w37.slip.006"] = {
		"Se viene storto e funziona lo stesso, lo volevo storto.",
		"Se funziona per sbaglio, fermi tutti. Poi lo sbaglio lo voglio ritrovare.",
		"Storto vale lo stesso.",
	},
	["cls.mage.battle.w37.slip.007"] = {
		"Una parola sbagliata che funziona vuol dire che non sapevo la regola. Solo l'abitudine.",
		"Se risponde anche alla parola sbagliata, finora che cosa ho detto?",
		"E allora a cosa ha risposto?",
	},
	["cls.mage.battle.w37.slip.008"] = {
		"pronuncia male qualcosa, fa una smorfia, aspetta, e sembra quasi che il silenzio sia una delusione.",
		"arriva all'ultima consonante a occhi strizzati.",
	},
	["cls.mage.battle.w37.slip.009"] = {
		"L'ho detto con la erre? Allora io mi scosterei.",
		"Una sillaba di troppo. Chissà da che parte salta fuori.",
		"L'accento va sulla seconda. La seconda!",
	},
	["cls.mage.battle.w37.slip.010"] = {
		"Questa è la parola per i lumi. Come ci si ferma a metà di un lume?",
		"Bellissima parola. Perfetta. Per asciugare il bucato.",
		"Lumi. Sto facendo i lumi. Perché i lumi?",
	},
	["cls.mage.battle.w37.slip.011"] = {
		"Stavi per ricevere un bagno caldo. Riformulo.",
		"Quello serve a tenere fresco il pesce. Porta pazienza.",
		"Era quello sbagliato. Ti sarebbe piaciuto.",
	},
	["cls.mage.battle.w37.slip.012"] = {
		"comincia un gesto con grande sicurezza, lo riconosce, e lo trasforma in una spolverata alla manica.",
		"arriva alla terza parola, e torna indietro.",
	},
	["cls.mage.battle.w37.slip.013"] = {
		"L'ho perso. Va bene. Dall'inizio, e più piano di quanto vorrebbe la paura.",
		"Si ricomincia. Il principio è rimasto dove l'ho lasciato.",
		"Da capo. E niente musi.",
	},
	["cls.mage.battle.w37.slip.014"] = {
		"Il primo tentativo è per me. Il secondo è tuo.",
		"Il primo dimenticalo. Io conto di farlo.",
		"Secondo tentativo. Stavolta con sentimento.",
	},
	["cls.mage.battle.w37.slip.015"] = {
		"abbandona il gesto a metà e lo rifà dal primo dito, stavolta più piccolo.",
		"torna alla prima parola, senza fretta.",
	},
	["cls.mage.battle.w37.slip.016"] = {
		"Fatti più sotto e conoscerai il mio gomito. Lui non ha studiato.",
		"Conosco nove modi di farti male con garbo. Poi c'è il gomito.",
		"Il gomito: appuntito, sempre pronto, non costa mana.",
	},
	["cls.mage.battle.w37.slip.017"] = {
		"mette fuori i gomiti e gira su di sé pian piano, come un arnese fatto per sgombrare i corridoi.",
		"prova una gomitata, poi si guarda il gomito.",
	},
	["cls.mage.battle.w37.slip.018"] = {
		"Su il colletto. Il resto, meglio non calcolarlo.",
		"Chi ha tessuto questa stoffa pensava agli spifferi. Le sto chiedendo davvero tanto.",
	},
	["cls.mage.battle.w37.slip.019"] = {
		"Attenzione al colletto. È la cosa più robusta che ho addosso.",
		"Il pezzo più pesante della mia armatura è un bottone.",
	},
	["cls.mage.battle.w37.slip.020"] = {
		"si alza il colletto, come se quattro dita di stoffa potessero risolvere la questione.",
		"allaccia un bottone. L'armatura è completa.",
	},
	["cls.mage.battle.w37.slip.021"] = {
		"Se l'incantesimo non arriva, c'è sempre la pedata. Arte più antica, meno sillabe.",
		"Anche un calcio sposta le cose. Il principio è identico.",
		"So anche spingere. Se lo scordano tutti.",
	},
	["cls.mage.battle.w37.slip.022"] = {
		"Bu! ...No. E va bene, allora nell'altro modo.",
		"Sciò! Via! Sciò! Be', tentare non costava nulla.",
		"Dietro di te! No? Come non detto.",
	},
	["cls.mage.battle.w37.slip.023"] = {
		"tira un calcio all'aria, più che altro per sapere fin dove arriva la gamba.",
		"alza i pugni, con i pollici dove capita.",
	},
	["cls.mage.battle.w37.slip.024"] = {
		"Se non c'è tempo per le parole, spingi. Spingi e basta. Si può.",
		"Le mani sapevano spingere molto prima di imparare il resto.",
	},
	["cls.mage.battle.w37.slip.025"] = {
		"Qualunque cosa tu veda tra poco, di solito faccio un figurone.",
		"Da lontano rendo molto meglio.",
		"Sarà poco dignitoso. Mi pareva giusto avvertirti.",
	},
	["cls.mage.battle.w37.slip.026"] = {
		"La prima ad andarsene è la dignità. Vada. Pesava, e non ha mai dato una mano.",
		"Entrata trionfale: annullata.",
		"Fare una figuraccia e restare interi. È un affare.",
	},
	["cls.mage.battle.w37.slip.027"] = {
		"assume una posa da monumento e deve saltellare per mantenerla.",
		"allarga un braccio con maestà e si colpisce un fianco.",
	},
	["cls.mage.battle.w37.slip.028"] = {
		"È un metodo antico e collaudato. Lo sto inventando adesso.",
		"Questo non l'ha mai provato nessuno. Ci sarà un motivo.",
		"Che cosa farà? La curiosità ce l'ho anch'io.",
	},
	["cls.mage.battle.w37.slip.029"] = {
		"Anche chi trovò il primo incantesimo stava improvvisando, con la stessa paura.",
		"Ogni incantesimo è stato, una volta, l'idea disperata di qualcuno.",
	},
	["cls.mage.battle.w37.slip.030"] = {
		"unisce due gesti che non si erano mai incontrati, e si tira un po' indietro, per prudenza.",
		"prova con la sinistra, poi con un po' di speranza.",
	},
	["cls.mage.battle.w37.slip.031"] = {
		"Se qui mi va bene, quella fortuna manca a qualcuno. Vorrei sapere a chi.",
		"Di chi è la fortuna che sto spendendo?",
	},
	["cls.mage.battle.w37.slip.032"] = {
		"Alla fortuna lascio un posto. Poi arrotondo per difetto.",
		"La fortuna? Un po', scritta in piccolo.",
		"Fortuna, arrotondata: nessuna. Procediamo.",
	},
	["cls.mage.battle.w37.slip.033"] = {
		"La fortuna è un errore a mio vantaggio. Guai a correggerlo.",
		"Va bene? Zitti, e niente verifiche.",
	},
	["cls.mage.battle.w37.slip.034"] = {
		"Ci sono tre ragioni per cui dovresti andartene, e la prima si divide in quattro.",
		"Se ti annoio, fermami. No, non così.",
		"Te lo spiegherei, ma poi te lo spiegherei davvero.",
	},
	["cls.mage.battle.w37.slip.035"] = {
		"continua a spiegare qualcosa al nemico ben oltre il punto in cui poteva servire.",
		"parla, parla. A combattere sono solo le mani.",
	},
	["cls.mage.battle.w37.slip.036"] = {
		"Quando ho paura parlo. E allora parlo, purché le mani lavorino.",
		"Il silenzio è peggio. Di' qualcosa.",
	},
	["cls.mage.battle.w37.slip.037"] = {
		"Un crampo. No, non aiutarmi.",
		"Questa mano ha chiuso, e non dice quando riapre.",
		"Un momento. Anzi, due. Crampo.",
	},
	["cls.mage.battle.w37.slip.038"] = {
		"Se la mano si blocca, usa l'altra, piano, e non darlo a vedere.",
		"Dita rigide? Allora il gesto piccolo, quello che perdona.",
	},
	["cls.mage.battle.w37.slip.039"] = {
		"si riapre la mano rigida contro il fianco, un dito dopo l'altro, senza guardarla.",
		"nasconde una mano contratta e usa l'altra.",
	},
	["cls.mage.battle.w37.slip.040"] = {
		"Non chiudere gli occhi. Non chiuderli. Ecco, ormai penso solo a quello.",
		"Ho battuto le palpebre. Cosa mi sono {g:perso|persa}?",
		"Quando batto le palpebre le cose si spostano. Non ho le prove.",
	},
	["cls.mage.battle.w37.slip.041"] = {
		"tiene gli occhi spalancati finché bruciano, se li strofina, e fa il broncio a quel che si è {g:perso|persa}.",
		"sbatte le palpebre, e se la prende per il risultato.",
	},
	["cls.mage.battle.w37.slip.042"] = {
		"Quello era un bottone. Del bottone risponderai.",
		"È saltato un bottone. Reggeva più di quanto credi.",
		"Il bottone! Che nessuno lo pesti.",
	},
	["cls.mage.battle.w37.slip.043"] = {
		"perde un bottone, lo guarda rotolare, e calcola in fretta se convenga inseguirlo.",
		"guarda andar via un bottone e gli dedica un breve lutto.",
	},
	["cls.mage.battle.w37.slip.044"] = {
		"Avevo un piano. È appena uscito a vedere cos'è questo rumore.",
		"Il piano chiede il permesso di ritirarsi.",
		"Piano? C'è nessuno? Piano?",
	},
	["cls.mage.battle.w37.slip.045"] = {
		"Tu nel piano non c'eri. Ci tengo a dirti che un piano c'era.",
		"Era un piano bellissimo. L'avresti detestato.",
	},
	["cls.mage.battle.w37.slip.046"] = {
		"lascia andare qualche idea troppo elaborata, e guarda il nemico con attenzione, e basta.",
		"smette di mettere in fila i pensieri, e guarda.",
	},
	["cls.mage.battle.w37.slip.047"] = {
		"L'incantesimo più semplice che so, fatto come si deve. È sempre bastato.",
		"Fai bene quello piccolo. Quello grandioso lascialo ai pittori.",
		"Semplice. Dritto. Adesso.",
	},
	["cls.mage.battle.w37.slip.048"] = {
		"Avevo in mente qualcosa di geniale. Dovrai accontentarti di qualcosa che funziona.",
		"Niente di ricercato. Quello lo tengo per gli ospiti.",
		"Roba semplice, allora. Non te ne avrai a male.",
	},
	["cls.mage.battle.w37.slip.049"] = {
		"tralascia ogni svolazzo e fa un solo piccolo movimento, come va fatto.",
		"abbassa la mano che fa scena e alza quella che lavora.",
	},
	["cls.mage.battle.w37.slip.050"] = {
		"La mano è partita prima che finissi di decidere. Chi comanda, qui?",
		"Però, che prontezza. Ero io?",
		"Più veloce della mia stessa opinione. Bene.",
	},
	["cls.mage.battle.w37.slip.051"] = {
		"alza la mano così in fretta che si volta a vedere chi è stato.",
		"finisce i preparativi prima del previsto, e non sa dove mettere l'anticipo.",
	},
	["cls.mage.battle.w37.slip.052"] = {
		"Fa tutto parte del metodo. Non chiedere quale.",
		"Errori come i miei richiedono preparazione.",
		"Tu lo chiami inciampo. Io lo chiamo risultato.",
	},
	["cls.mage.battle.w37.slip.053"] = {
		"sbaglia un passo, poi lo sbaglia una seconda volta perché sembri una danza.",
		"abbassa un braccio troppo presto e lo lascia lì, come se si portasse così.",
	},
	["cls.mage.battle.w37.slip.054"] = {
		"Un momento, per favore. Mezzo? Quanto puoi darmi?",
		"Si può rimandare? Sono quasi {g:sicuro|sicura} di una cosa.",
		"Tieni a mente quel che volevi fare. E non farlo.",
	},
	["cls.mage.battle.w37.slip.055"] = {
		"Il momento non te lo concede nessuno. L'incantesimo deve stare in quello che c'è.",
		"Un secondo migliore di questo non arriverà. Usalo così com'è.",
	},
	["cls.mage.battle.w37.slip.056"] = {
		"alza un dito per chiedere un momento, e capisce da {g:solo|sola} come andrà a finire.",
		"comincia a dire qualcosa di cortese e ci rinuncia per qualcosa di più breve.",
	},
	["cls.mage.battle.w37.tally.001"] = {
		"Sei passi sarebbero l'ideale. Quattro bastano. A due divento {g:villano|villana}.",
		"Dieci passi sono educazione. Uno è guerra.",
		"Da vicino si paga di più.",
	},
	["cls.mage.battle.w37.tally.002"] = {
		"misura il terreno con lo sguardo, tacco e punta, e le labbra tengono il conto.",
		"calcola una distanza in silenzio, poi aggiunge un passo per prudenza.",
		"si decide per un certo numero di passi.",
	},
	["cls.mage.battle.w37.tally.003"] = {
		"Ogni suo passo mi costa una sillaba. Brevità, allora.",
		"Un passo, una sillaba. Io parlo più in fretta.",
	},
	["cls.mage.battle.w37.tally.004"] = {
		"Tre dovrebbero bastare. Se ne senti un quarto, qui qualcuno ha sbagliato i conti.",
		"Ti ho messo in conto per tre. Non farmi correggere.",
	},
	["cls.mage.battle.w37.tally.005"] = {
		"preme un dito contro la coscia per il primo, e lo lascia lì ad aspettare il secondo.",
		"dice uno, pianissimo, col tono che si riserva a un nome.",
		"conta con le dita dei piedi, di nascosto.",
	},
	["cls.mage.battle.w37.tally.006"] = {
		"Ho detto quattro. Dico sempre quattro e ne preparo cinque.",
		"Cinque incantesimi. Quattro, più uno per l'ansia.",
	},
	["cls.mage.battle.w37.tally.007"] = {
		"Tieni il conto anche tu, per cortesia. Poi confrontiamo.",
		"Uno! Dillo con me. No? Allora conto per conto mio.",
	},
	["cls.mage.battle.w37.tally.008"] = {
		"Una testa, parecchi problemi. In fila, problemi.",
		"Una cosa. Una sola. Ogni altro pensiero, silenzio.",
	},
	["cls.mage.battle.w37.tally.009"] = {
		"Se è uno, bene. Se sono due, prima quello zitto.",
		"Li conto. Poi conto quelli che mi sono sfuggiti.",
		"Prima il più vicino. Il più chiassoso per ultimo.",
	},
	["cls.mage.battle.w37.tally.010"] = {
		"Quanti siate non importa: io vado per ordine.",
		"Una fila sola. Senza spingere.",
	},
	["cls.mage.battle.w37.tally.011"] = {
		"La Metamorfosi per il secondo, se c'è un secondo. Gli si chiede di attendere, con garbo.",
		"Uno da affrontare, uno da rimandare. Se c'è chi rimandare.",
	},
	["cls.mage.battle.w37.tally.012"] = {
		"Uno. Aspetta. Guarda. Due. È ad aspettare che non sono capace.",
		"Il due può attendere. Guarda cosa ha fatto l'uno.",
	},
	["cls.mage.battle.w37.tally.013"] = {
		"Fra la prima parola e la seconda c'è un vuoto. Tutto il mio studio è per quel vuoto.",
		"Attenzione al silenzio tra le parole. È lì che possono raggiungermi.",
	},
	["cls.mage.battle.w37.tally.014"] = {
		"tace un istante, in ascolto, come quando si lascia cadere un sasso in un pozzo.",
		"spende un istante intero a guardare.",
	},
	["cls.mage.battle.w37.tally.015"] = {
		"Se mi zittisco, non rallegrarti. Sto facendo i conti.",
		"Silenzio. Sto sommando.",
	},
	["cls.mage.battle.w37.tally.016"] = {
		"Alla fine, chiedersi: è finita o sembra soltanto? Chiederselo due volte.",
		"È finita quando ho controllato. Non un attimo prima.",
	},
	["cls.mage.battle.w37.tally.017"] = {
		"Io segno i punti. Uno a nulla per me, che mi presento con un piano.",
		"Un punto per l'entrata. Per l'idea, nessuno.",
	},
	["cls.mage.battle.w37.tally.018"] = {
		"Errori finora: nessuno. Godiamocela finché dura.",
		"Nessuna macchia, finora. Le do tre secondi.",
	},
	["cls.mage.battle.w37.tally.019"] = {
		"si segna una lineetta sulla manica con l'unghia del pollice e lascia spazio per la prossima.",
		"sposta il pollice da una nocca alla seguente, e lì aspetta.",
	},
	["cls.mage.battle.w37.tally.020"] = {
		"I soldati cominciano gridando. Buone sillabe sprecate.",
		"Il soldato corre e poi pensa. Io salto la corsa.",
		"Niente grido di guerra. La bocca mi serve per altro.",
	},
	["cls.mage.battle.w37.tally.021"] = {
		"Il soldato si fida del braccio. Io ho una frase. Che sia una buona frase.",
		"Un braccio può sbagliare. Una parola no.",
	},
	["cls.mage.battle.w37.tally.022"] = {
		"L'ingordigia parla con tanto buon senso: ancora uno, ci sei quasi. Dille di no con lo stesso tono.",
		"Quando comincia a sembrare facile, fermati e guardati intorno.",
	},
	["cls.mage.battle.w37.tally.023"] = {
		"Quanto basta, e poi smettere. Lo dico a me, non a te.",
		"Mi sono {g:ripromesso|ripromessa} un po' di moderazione. Augurami buona fortuna.",
		"Niente bis. Nemmeno a supplicarmi.",
	},
	["cls.mage.battle.w37.tally.024"] = {
		"ferma una mano con l'altra finché la prima non si arrende.",
		"chiude il pugno prima che prenda dell'altro.",
	},
	["cls.mage.battle.w37.tally.025"] = {
		"scandisce la prima parola e non permette alla seconda di correrle dietro.",
		"lo dice una volta. Lo dice giusto.",
	},
	["cls.mage.muse.w37.ask.001"] = {
		"C'è sempre un bambino che resta in disparte e non chiede niente. È per lui che lo faccio.",
		"I timidi chiedono con i piedi: mezzo passo, e poi aspettano. Quel mezzo passo cerco di non perdermelo mai.",
		"Il trucco è per quello in fondo alla fila.",
	},
	["cls.mage.muse.w37.ask.002"] = {
		"«Tutto qui?» I critici più spietati che conosca non hanno i denti davanti.",
		"«Più grande!» No. Per farlo più grande servono un campo aperto e una lettera di scuse.",
		"Mi avevano parlato di applausi.",
	},
	["cls.mage.muse.w37.ask.003"] = {
		"Il secchio di sabbia accanto al letto è un'usanza della casa o è per me?",
		"Una bella camera, mi dicono. Isolata. Pavimento di pietra. Prima era la fucina.",
		"E la caparra cosa copre, di preciso? Il tetto?",
	},
	["cls.mage.muse.w37.ask.004"] = {
		"«Porti armi?» Non esiste una risposta giusta, e ogni guardia lo sa.",
		"«Motivo della visita?» La cena. «E la magia?» Cena anche lei.",
		"Qualcosa da dichiarare? Quanta sincerità ci vuole?",
	},
	["cls.mage.muse.w37.ask.005"] = {
		"recita nome, mestiere e motivo del viaggio con la voce piatta che si usa alle porte delle città, e aggiunge: «No, niente di vivo».",
		"mostra i palmi, come si fa con una sentinella nervosa, poi li gira, casomai contasse anche il dorso.",
	},
	["cls.mage.muse.w37.ask.006"] = {
		"Hanno scritto per avere un mago, e il giorno che ne è arrivato uno hanno chiuso in casa i bambini. Non so dargli torto su niente.",
		"Un motivo per avere bisogno di me, nove per temermi. Sento scorrere i catenacci, e mi metto al lavoro su quell'uno.",
		"Avevano bisogno di me. Avevano paura. Tutto insieme.",
	},
	["cls.mage.muse.w37.ask.007"] = {
		"Tutto il paese era in strada e nessuno si muoveva, finché una donna con le braccia infarinate ha detto: è di qua. Ci vuole meno per andare alla carica.",
		"Qualcuno deve pur camminare davanti e mostrarmi il posto. Di rado è il più forte. È chi laggiù ha più da perdere.",
	},
	["cls.mage.muse.w37.ask.008"] = {
		"Si può avere paura di me e intanto indicare col dito. Basta che mi facciate vedere cosa si è rotto.",
		"Non serve che io vi piaccia. Ditemi quando è cominciato, e quanto scottava.",
		"Prima il guaio. Poi mi fissate quanto volete.",
	},
	["cls.mage.muse.w37.ask.009"] = {
		"Vuoi la pioggia su quaranta acri. Posso offrirti un po' di umido su una rapa.",
		"Nessun mago è padrone della pioggia. Se uno te lo dice, mettiti una mano sulla borsa.",
		"Pioggia? Io vado a secchi.",
	},
	["cls.mage.muse.w37.ask.010"] = {
		"So fare il calore dal nulla. Lei mi ha chiesto di toglierne un po' a una fronte, e non ho potuto.",
		"C'è uno sguardo che la gente ha un attimo prima che io risponda. Rinuncerei a un incantesimo pur di non spegnerlo io.",
		"Ho dovuto dire di no. L'ho detto più piano che potevo.",
	},
	["cls.mage.muse.w37.ask.011"] = {
		"Tutti vogliono che l'anello lo trovi la magia. Nove su dieci sono nella farina.",
		"Dove ce l'avevi l'ultima volta? Non è un incantesimo, ma di anelli ne ha trovati più di tutti quelli che conosco.",
		"Nella farina hai guardato?",
	},
	["cls.mage.muse.w37.ask.012"] = {
		"La gente comincia dall'impossibile. Dico di no, e salta fuori quello che volevano davvero. Di solito è una mensola.",
		"Mariti spariti, porte che cigolano, gemelli che non confessano: no, olio, e interrogateli separatamente.",
	},
	["cls.mage.muse.w37.ask.013"] = {
		"Il cuoco aveva sentito che i maghi mangiano i carboni. Me ne aveva messi da parte un po'. Di quelli buoni.",
		"Le candele? E chi l'ha detto?",
		"Cotto, grazie. Come lo fareste a una persona.",
	},
	["cls.mage.muse.w37.ask.014"] = {
		"Una ladra non mi chiede mai come funziona un incantesimo. Mi chiede quanto dura. Ho stima di chi va dritto al numero.",
		"Contano anche i ladri. Si vede dalle labbra.",
	},
	["cls.mage.muse.w37.ask.015"] = {
		"Ho chiesto a una sacerdotessa come fa a sapere che funzionerà. Non lo sa, mi ha detto. Lo chiede. Ci penso da allora. Io non ho mai chiesto.",
		"Una sacerdotessa parla a ciò che invoca come se potesse risponderle di no. Quel tono vorrei impararlo.",
	},
	["cls.mage.muse.w37.ask.016"] = {
		"Ho detto al paladino quante probabilità c'erano. Mi ha ringraziato ed è andato lo stesso. Per questo non ho una colonna.",
		"C'è chi sente un brutto numero e si stringe una cinghia. Paladini, di solito. Sarebbe comodo dire che sbagliano i conti.",
		"Una su cinque, ho detto al paladino. Ha sorriso a quell'una.",
	},
	["cls.mage.muse.w37.ask.017"] = {
		"Lo sciamano chiede al fuoco il suo parere. Non mi era mai venuto in mente che ne avesse uno. Spiegherebbe il tono che usa con me.",
		"Uno sciamano e un mago sanno scaldare la stessa padella. Ma dopo, con la padella, parla ancora uno solo dei due.",
	},
	["cls.mage.muse.w37.ask.018"] = {
		"Tu cerchi chi guarisce. Sì, anche lì è tutta stoffa. È quella persona da cui la gente va, invece di scansarsi.",
		"Quella è una ferita. Io potrei solo scaldarla.",
		"Io sono dell'altra stoffa.",
	},
	["cls.mage.muse.w37.ask.019"] = {
		"No, i registri non li tengo io. Sì, vedo dove ha sbagliato la somma.",
		"Basta avere le dita sporche d'inchiostro, e ti mettono in mano due reclami e un atto di vendita.",
		"Mi hanno preso per lo scrivano. Ho firmato, era più svelto.",
	},
	["cls.mage.muse.w37.ask.020"] = {
		"La tua mano dice che impasti il pane e che una volta hai preso una padella rovente. Parla solo del passato. Le mani fanno così.",
		"Il futuro? Io non riesco a mettere d'accordo due orologi sul presente.",
		"Vedo un misterioso sconosciuto. È in fila dietro di te, vuole pagare.",
	},
	["cls.mage.muse.w37.ask.021"] = {
		"Le ho detto che non leggo il futuro. Lo sapeva, ha risposto, e ha lasciato la mano nella mia, col palmo in su.",
		"Voleva sentirsi dire che lui sarebbe tornato. Le ho guardato il palmo a lungo, così per un po' nessuno le aveva detto di no.",
	},
	["cls.mage.muse.w37.ask.022"] = {
		"indica la strada per un guaritore immaginario, poi per un impiegato immaginario, e resta a braccia aperte come un cartello al bivio.",
		"si legge il palmo con grande solennità, ci trova una macchia e cancella il futuro strofinando.",
	},
	["cls.mage.muse.w37.ask.023"] = {
		"Qualcuno mi dia torto. Uno qualsiasi. Non sento altro che «ma che interessante».",
		"Nessuno è obbligato ad ammirare la fiamma. Se vuoi che la spenga, dillo.",
	},
	["cls.mage.muse.w37.ask.024"] = {
		"Prima di muovere le mani te lo dico. Ogni volta. Hai la mia parola.",
		"Io mi metto qui. Fa' con calma, aspetto.",
		"Tu di' basta, e basta.",
	},
	["cls.mage.muse.w37.ask.025"] = {
		"È solo una mano. Niente di acceso, niente di gelato. Ho controllato.",
		"Stringila o no, ma il braccio si annoia.",
	},
	["cls.mage.muse.w37.ask.026"] = {
		"Lo provo due volte: «Fa freschino, eh?» Poi qualcuno dice «Quanto?», e io glielo dico, di preciso.",
		"Come si fa a parlare del più e del meno? Io preparo tre osservazioni sulle botti e non trovo mai dove metterle.",
	},
	["cls.mage.muse.w37.ask.027"] = {
		"Quando il danno è riparato corrono a dirselo fra loro. È giusto così. Io faccio i bagagli con calma, casomai uno tornasse indietro.",
		"Da quanto presto si scordano chi l'ha fatto capisco se il lavoro è riuscito. Presto va bene. Presto è anche silenzioso.",
	},
	["cls.mage.muse.w37.ask.028"] = {
		"risponde «dipende» a una domanda che nessuno ha fatto, due volte, in due toni diversi.",
		"prova un semplice «buongiorno» finché non smette di sembrare un incantesimo.",
		"prepara un «salve». Lo ricontrolla.",
	},
	["cls.mage.muse.w37.cold.001"] = {
		"Quasi tutto, raffreddandosi, si stringe e va a fondo. L'acqua, proprio all'ultimo, si gonfia e galleggia. Se no gli stagni gelerebbero dal fondo, e addio pesci.",
		"Che il ghiaccio galleggi, alla gente pare normale. Prova a buttare del piombo nel piombo fuso, e guarda dove finisce.",
		"Sotto il ghiaccio lo stagno continua a fare lo stagno. Il merito è tutto di quel coperchio sottile.",
	},
	["cls.mage.muse.w37.cold.002"] = {
		"Mai lasciare fuori una brocca piena quando gela. L'acqua, da ghiaccio, vuole più posto, e alla brocca non chiede il permesso.",
		"Botte piena, bella gelata: ti ritrovi delle assi.",
	},
	["cls.mage.muse.w37.cold.003"] = {
		"Un po' d'acqua in una crepa, una gelata, e la crepa è più larga. Così sono venute giù montagne intere, senza che nessuno alzasse un dito.",
		"I cavatori versano acqua in una fessura della pietra, la lasciano gelare e vanno a casa. Quando tornano, il masso si è aperto. Nessun martello ha mai lavorato così in silenzio.",
	},
	["cls.mage.muse.w37.cold.004"] = {
		"Un lago gelato parla: lunghi gemiti da riva a riva, e uno schiocco di frusta. Chi taglia il ghiaccio dice che ad annegarti è quello che sta zitto.",
		"Il ghiaccio giovane si piega prima di rompersi. Quello vecchio si rompe e basta. Conviene sapere quale dei due si ha sotto gli stivali.",
		"Ghiaccio bianco, regge un cappello. Ghiaccio nero, un carro.",
	},
	["cls.mage.muse.w37.cold.005"] = {
		"saggia il terreno col tacco prima di affidargli il peso, come si fa quando si comincia ad attraversare uno stagno.",
		"passa da un piede all'altro, l'orecchio rivolto in basso.",
	},
	["cls.mage.muse.w37.cold.006"] = {
		"Una coperta non ha un calore suo. Avvolgici un pezzo di ghiaccio, e il ghiaccio dura giorni. Vorrei vedere qualcuno che lo spiega a un locandiere.",
		"La lana conserva. Caldo o freddo, per lei è lo stesso.",
		"Nel pieno della calura chi vende il ghiaccio ci ammucchia sopra le coperte, e i bambini ridono. In tutta la via nessun altro ha capito che cos'è una coperta.",
	},
	["cls.mage.muse.w37.cold.007"] = {
		"Due coperte sottili battono una coperta spessa. La terza è l'aria che ci sta in mezzo, e non costa niente.",
		"Piedi freddi? Mettiti il cappello.",
	},
	["cls.mage.muse.w37.cold.008"] = {
		"si chiude il colletto, aspetta, ci infila un dito per controllare e lo richiude subito, come una cuoca col coperchio.",
		"si tira le maniche fin sopra le mani e conta sottovoce, per vedere quanto ci mette la stoffa a fare effetto.",
	},
	["cls.mage.muse.w37.cold.009"] = {
		"La fibbia sembra più fredda della cinghia. È fredda esattamente quanto la cinghia. La pelle non distingue il freddo da un furto.",
		"Ferro e legno, lasciati vicini, sono freddi uguali. Il ferro è solo più svelto a portarsi via il calore di una mano.",
		"Come strumento, la mia mano è pessima.",
	},
	["cls.mage.muse.w37.cold.010"] = {
		"tocca la fibbia della cintura, poi il cuoio lì accanto, poi la fibbia, con la fronte corrugata, quasi che una delle due cose mentisse.",
		"tocca il metallo, tocca la stoffa, e ci resta male.",
	},
	["cls.mage.muse.w37.cold.011"] = {
		"In ogni paese freddo c'è un bambino che ha leccato la leva della pompa. Acqua tiepida, versata piano. Senza tirare.",
		"Dita bagnate e ferro gelato: o molli subito, o aspetti soccorsi.",
	},
	["cls.mage.muse.w37.cold.012"] = {
		"Il sale scioglie il ghiaccio, e mentre lo scioglie lo raffredda. Lo raffredda! Ci ho ragionato in un verso e nell'altro, e continua a sembrarmi un imbroglio.",
		"Ghiaccio pestato, una manciata di sale, in mezzo una ciotola di panna, e si gira. La panna gela. I cuochi lo sanno da sempre, e a nessuno è venuto in mente di dirlo a un mago.",
		"Una poltiglia salata che fa gelare l'acqua dolce. Roba da matti.",
	},
	["cls.mage.muse.w37.cold.013"] = {
		"I salinari fanno entrare il mare in una vasca bassa e aspettano. L'acqua se ne va coi suoi tempi, e quello che portava rimane lì.",
		"L'acqua che lascia una salina non l'ha mai vista nessuno. C'era un pezzo di mare, e poi c'era un pavimento bianco.",
	},
	["cls.mage.muse.w37.cold.014"] = {
		"Sale, zucchero, brina: tre cose bianche su un davanzale. Per cortesia, non distinguerle con la lingua.",
		"La brina sul dito si scioglie. Il sale resta lì. Se pizzica, hai trovato la calce viva.",
		"Bianco e freddo? Brina. Bianco e dolce? Che fortuna.",
	},
	["cls.mage.muse.w37.cold.015"] = {
		"Il vapore sparisce a un passo dalla pentola. Il fumo sale fino alle travi e si ferma a cena. Da lontano, la gente grida «al fuoco» per tutti e due.",
		"Proprio sul becco del bollitore c'è un tratto in cui non si vede niente. Il vapore è quello. La nuvola bianca più in là sta già ridiventando acqua.",
	},
	["cls.mage.muse.w37.cold.016"] = {
		"Un bambino appanna un vetro freddo e ci disegna una faccia. La faccia svanisce. Appanna lo stesso vetro una settimana dopo, e quella torna.",
		"I nomi scritti su un vetro appannato ci sono anche quando si asciuga. Aspettano la prossima persona che si avvicina abbastanza.",
	},
	["cls.mage.muse.w37.cold.017"] = {
		"soffia su un palmo a bocca larga, poi a labbra strette, e confronta: caldo, freddo, dalla stessa bocca.",
		"alita su un bottone, guarda l'alone ritirarsi dal bordo verso il centro, e poi ripete tutto con più calma.",
	},
	["cls.mage.muse.w37.cold.018"] = {
		"Un panno bagnato intorno alla brocca, la brocca in corrente. L'acqua esce più fredda di com'era entrata. Nessun incantesimo, ho controllato.",
		"Esci dalla vasca e tremi, per quanto la stanza sia calda. L'acqua non se ne va mai senza farsi pagare.",
		"Chi è bagnato ha più freddo. Chiedi a chi nuota.",
	},
	["cls.mage.muse.w37.cold.019"] = {
		"La brina sui vetri fa crescere felci. Niente seme, niente radice, nessuno che guardi, e ogni foglia ha le sue foglie più piccole.",
		"Guardala da vicino, la brina: ogni ago ha la stessa inclinazione di quello accanto. Chi gliel'ha detto? Là dentro non c'è nessuno a cui chiedere.",
		"Fiori di brina. Se li indichi troppo da vicino, spariscono.",
	},
	["cls.mage.muse.w37.cold.020"] = {
		"Nel gran freddo i suoni arrivano da troppo lontano. Un cane due fattorie più in là, un'ascia dall'altra parte della valle, e in mezzo niente.",
		"Il freddo vero non ha odore. Il mondo intero diventa pulito, e un poco assente.",
	},
	["cls.mage.muse.w37.cold.021"] = {
		"Una goccia, cadendo sullo stesso gradino, scava una conca dove ci sta un pollice. E nessuna di quelle gocce ha mai picchiato forte.",
		"L'acqua è tenera? Chiedilo alla pietra sotto una grondaia.",
		"Quante gocce servono per scavare una ciotola nel granito? Il conto è facile da cominciare. A finirlo, arriva sempre prima la goccia.",
	},
	["cls.mage.muse.w37.cold.022"] = {
		"Riempi un bicchiere fino all'orlo, poi infilaci delle monete, pianino. L'acqua si alza sopra il bordo. Scommetti su quante. Scommetti alto.",
		"L'acqua ha una pelle: un ago ci si può sdraiare.",
	},
	["cls.mage.muse.w37.cold.023"] = {
		"Sasso grosso, sasso piccolo, stessa scala. Lasciali andare insieme. Ascolta: un tonfo solo.",
		"Quello pesante arriva prima, dice chiunque non ci abbia mai provato.",
		"Una piuma? Colpa dell'aria. Prova con un mattone.",
	},
	["cls.mage.muse.w37.cold.024"] = {
		"lascia cadere un bottone da una mano all'altra, ogni volta da un po' più in alto, e giudica la differenza dallo schiocco.",
		"lancia una moneta dritta in su e guarda soltanto il punto più alto, dove non sale più e non scende.",
	},
	["cls.mage.muse.w37.cold.025"] = {
		"chiude una moneta nel pugno, aspetta, poi se la posa sul dorso dell'altra mano per sentire che cosa ha preso.",
		"passa una moneta da una mano chiusa a una aperta, e poi indietro, come se spostasse una brace piccolissima.",
	},
	["cls.mage.muse.w37.cold.026"] = {
		"Una trottola sta in piedi soltanto finché ha da fare.",
		"Perché una trottola si piega, si piega, e non cade? Gente coltissima, a questa domanda, cambia discorso.",
		"Prima traballa, poi fa cerchi larghi e lenti, poi il fracasso. Una trottola avvisa con largo anticipo.",
	},
	["cls.mage.muse.w37.cold.027"] = {
		"fa girare una moneta sul palmo, la segue fino all'ultimo tremolio e chiude la mano sul silenzio.",
		"gira su un tacco a braccia larghe, poi le stringe al corpo per vedere se va più veloce. Va più veloce.",
	},
	["cls.mage.muse.w37.cold.028"] = {
		"Uovo sodo o crudo? Fallo girare. Quello sodo va come una trottola. Quello crudo ha dei dubbi.",
		"Fai girare un uovo, fermalo con un dito, lascialo. Se riparte da solo, non romperlo sopra i pantaloni.",
	},
	["cls.mage.muse.w37.cold.029"] = {
		"Fai dondolare una lampada appesa, e conta. Oscillazione larga o stretta, il conto torna uguale. Chi se ne accorse per primo avrà dovuto sedersi.",
		"Allunga la catena e la lampada dondola più piano. Spingi più forte, e cambia solo l'ampiezza. Ecco una cosa a cui non si può mettere fretta.",
	},
	["cls.mage.muse.w37.cold.030"] = {
		"fa dondolare una sacca per il laccio, conta qualcosa in un mormorio, accorcia il laccio e ricomincia il conto.",
		"tiene fra due dita il capo di una cintura, lo fa oscillare e aspetta che si fermi, senza aiutarlo.",
		"batte il piede al ritmo di una lenta oscillazione che nessun altro vede.",
	},
	["cls.mage.muse.w37.cold.031"] = {
		"spinge l'aria vuota, adagio, come si avvia un carro pesante, poi mette davanti l'altra mano per fermarlo.",
		"si appoggia a un carico che non c'è, e deve fare due passi per non andargli dietro.",
	},
	["cls.mage.muse.w37.cold.032"] = {
		"Spingi un muro. Più forte. E adesso dimmi che il muro non ti sta spingendo.",
		"Porta pesante? Spingila lontano dai cardini. La forza è soprattutto questione di dove.",
		"Quattro persone per avviare un carro, una per farlo andare, un muro per fermarlo.",
	},
	["cls.mage.muse.w37.cold.033"] = {
		"preme un palmo contro l'altro con tutta la forza finché non tremano le braccia, e non si muove assolutamente niente.",
		"dondola dai talloni alle punte, trova il punto dove comincerebbe la caduta, e resta appena al di qua.",
	},
	["cls.mage.muse.w37.cold.034"] = {
		"Le due metà di un arco stanno cadendo, l'una addosso all'altra. Il ponte lo regge soltanto questo. Io attraverso con un certo rispetto.",
		"In un arco ogni pietra vorrebbe venire giù. Si intralciano a vicenda da trecento anni, e sopra ci passano i carri.",
	},
	["cls.mage.muse.w37.cold.035"] = {
		"Un lampo, e la gente conta. Nove. Otto. Sei. Sono i numeri piccoli a far morire le chiacchiere.",
		"Del fulmine la luce arriva di corsa e il rumore a piedi. In mezzo c'è giusto il tempo di pensare a chi si trova nei campi.",
	},
	["cls.mage.muse.w37.cold.036"] = {
		"Lampo, poi cinque contati piano: è a un miglio. Lampo e nemmeno il tempo di contare: a terra.",
		"Quando ci sono fulmini, mai sotto l'albero isolato. Mai. Meglio bagnarsi.",
		"Al fulmine piace chi svetta. Ingobbisciti.",
	},
	["cls.mage.muse.w37.cold.037"] = {
		"Una mano nell'acqua fredda, una nella calda, poi tutte e due nella stessa bacinella tiepida. Una dice caldo, l'altra dice freddo. E io a queste mani affido la magia?",
		"Due mani, una bacinella, due risposte.",
	},
	["cls.mage.muse.w37.cold.038"] = {
		"si guarda i palmi per un po', come si guarda la stufa prima di uscire di casa.",
		"abbassa una mano nell'aria poco alla volta, quasi stesse posando qualcosa di colmo fino all'orlo.",
	},
	["cls.mage.muse.w37.ember.001"] = {
		"Stormwind istruisce i suoi maghi, li alloggia, e tiene un elenco di dove stanno tutti. L'elenco, probabilmente, lo terrei anch'io.",
		"La corona paga gli studi e mette una guardia ai piedi della torre. Ho deciso che sono due complimenti.",
	},
	["cls.mage.muse.w37.ember.002"] = {
		"La torre dei maghi, a Stormwind, ha la rampa all'esterno. Tutto il quartiere vede chi è in ritardo.",
		"La torre del Mage Quarter ha una rampa e niente scale. Lassù ci hanno portato qualcosa di pesante. Cosa, nessuno lo dice.",
	},
	["cls.mage.muse.w37.ember.003"] = {
		"A Stormwind i più vecchi guardano un mago e si chiedono: dov'era tutto quel potere, quando la città bruciava? Hanno ragione a chiederselo.",
		"Stormwind bruciò, la rifecero da capo, e qualcuno trovò il tempo di seminare l'erba nel Mage Quarter. A quella persona stringerei la mano.",
	},
	["cls.mage.muse.w37.ember.004"] = {
		"mormora i nomi dei regni umani caduti, da nord a sud, e a ciascuno concede la stessa piccola pausa.",
		"comincia il vecchio elenco dei regni umani al presente, se ne accorge, e riprende al passato.",
	},
	["cls.mage.muse.w37.ember.005"] = {
		"Antonidas cadde con la sua città. A Jaina è toccato andare avanti, e avere buon senso per anni. Non so a chi dei due sia andata peggio.",
		"La gente cita Antonidas. Quasi mai chiede a Jaina cosa vuol dire essere l'allieva che resta.",
	},
	["cls.mage.muse.w37.ember.006"] = {
		"C'è chi elenca le grandi macchine rimaste a Gnomeregan. Io penso alle lampade che qualcuno contava di spegnere al ritorno.",
		"Nessuno fece i bagagli. Gnomeregan dev'essere piena di banconi col lavoro a metà e la sedia scostata.",
	},
	["cls.mage.muse.w37.ember.007"] = {
		"Gli inventori trovano la magia disordinata. Non hanno torto.",
		"Spiega un incantesimo a un inventore: ti chiederà come si spegne. Non conosco domanda migliore.",
		"Metodo gnomesco: provare, annotare, riprovare da più lontano.",
	},
	["cls.mage.muse.w37.ember.008"] = {
		"Ironforge è stata molto buona con gli gnomi. Davanti a certi banconi c'è perfino uno scalino. Ringrazio, e rimpiango i banconi bassi.",
		"I nani hanno fatto posto, dentro Ironforge, a un'intera città perduta, e non ne ho mai sentito uno nominare l'affitto.",
	},
	["cls.mage.muse.w37.ember.009"] = {
		"mormora delle indicazioni, a sinistra, a sinistra, giù, attenzione al tubo, e si ferma prima dell'ultima porta.",
		"ripassa i livelli di Gnomeregan dall'alto, in fretta all'inizio, poi sempre più piano.",
	},
	["cls.mage.muse.w37.ember.010"] = {
		"I trogg non sanno leggere. Quindi i quaderni di Gnomeregan dovrebbero essere salvi, dove non è arrivata l'umidità. Mi consolo come posso.",
		"L'aria guasta di Gnomeregan si è presa tutto ciò che respira. La carta non respira. Mi aggrappo a questo.",
	},
	["cls.mage.muse.w37.ember.011"] = {
		"Lo stregone sull'arcano non dice mai una parola. Lo fa in modo così eloquente che finisco sempre per parlare io.",
		"Gli anziani mi chiedono come va la magia con il tono di chi s'informa su un cugino in prigione.",
	},
	["cls.mage.muse.w37.ember.012"] = {
		"Gli antichi imperi dei troll avevano magia abbastanza da innalzare città. La giungla se le sta mangiando. Lo inciderei sulla porta di ogni scuola.",
		"Nel vecchio impero qualcuno disse «solo un altro poco», e nella sala nessuno disse no. Alla fine l'hanno detto i rampicanti.",
	},
	["cls.mage.muse.w37.ember.013"] = {
		"chiede scusa ai loa, con largo anticipo.",
		"si inchina appena verso un loa, poi verso un altro, poi tutto in tondo, per non far torto a nessuno.",
		"spiega l'arcano a un loa qualsiasi, al riparo di una mano, come un mercante con un cliente difficile.",
	},
	["cls.mage.muse.w37.ember.014"] = {
		"Le isole sono finite sott'acqua, e con loro tutto quello che i vecchi sapevano e che nessuno aveva pensato di chiedere. Perciò adesso chiedo a tutti.",
		"Quanti segreti dei Darkspear giacciono sotto le onde? Il mare li ha tutti, e come maestro non vale molto.",
	},
	["cls.mage.muse.w37.ember.015"] = {
		"Un anziano ti chiede a che serve tutta questa magia? Rispondi: a riportare indietro tutti. Ti faranno sedere.",
		"Prima si salutano i loa, incantesimo o no. In casa d'altri non si entra spostando le sedie.",
	},
	["cls.mage.muse.w37.ember.016"] = {
		"La grafia è ancora la mia. Dalla testa mi sono sparite strade intere, ma il modo in cui taglio le t è tornato con me.",
		"Firmo ancora con lo stesso svolazzo ridicolo. Chiunque fosse quella persona vanitosa, mi fa piacere la sua compagnia.",
		"Almeno le mie virgole si sono salvate.",
	},
	["cls.mage.muse.w37.ember.017"] = {
		"La mia memoria ha buchi dai bordi nettissimi. Una teoria del freddo, completa. Poi niente. Poi la risata di qualcuno.",
		"So recitare la dimostrazione dalla prima riga all'ultima. Chi fosse a interrompermi sempre a metà, non lo so più.",
		"Gli eruditi di Lordaeron si sono portati la dottrina oltre la tomba e hanno perso per strada il proprio compleanno. Non mi fa più ridere.",
	},
	["cls.mage.muse.w37.ember.018"] = {
		"Dalaran non fa entrare i Forsaken. Che spreco. Nelle riunioni lunghe nessuno resiste quanto i morti.",
		"Dalaran per me è chiusa. Posso aspettare. Anche per sempre.",
	},
	["cls.mage.muse.w37.ember.019"] = {
		"Quando la presa del Re dei Lich si allentò, la prima cosa che riebbi fu una domanda. Mai stato così bello non sapere qualcosa.",
		"Dentro quell'unica voce immensa non c'era posto per un dubbio. Adesso i miei li tengo come l'argenteria buona.",
		"Non lo so. Parole bellissime. Mie.",
	},
	["cls.mage.muse.w37.ember.020"] = {
		"Undercity è ottima per studiare. Niente finestre, niente visite, nessuno che ti respiri sul collo.",
		"A Undercity nessuno chiede quando avrai finito. È il pregio maggiore del posto. Anche il più preoccupante.",
		"Vicini silenziosi, i morti. Quasi sempre.",
	},
	["cls.mage.muse.w37.ember.021"] = {
		"fa ripetere a una mano rigida un vecchio esercizio, e certe dita sembrano ricordarlo meglio di altre.",
		"comincia una frase col tono di un'aula che non esiste più, ne perde la fine, e aspetta educatamente che torni.",
	},
	["cls.mage.muse.w37.ember.022"] = {
		"Nell'Alleanza hanno tutti un'opinione su a che cosa serva un mago. Quella dei kaldorei è breve: a niente.",
		"I kaldorei combattono volentieri accanto a un mago, e ogni tanto controllano, come si fa con una pentola lasciata sul fuoco.",
	},
	["cls.mage.muse.w37.ember.023"] = {
		"offre un piccolo inchino cortese a ogni kaldorei che abbia mai disapprovato un mago, e ci mette un po' a finirli tutti.",
		"ripassa un discorsetto su quanto la magia sia sicurissima, nel tono che si riserva agli elfi della notte, e ne taglia la seconda metà.",
	},
	["cls.mage.muse.w37.ember.024"] = {
		"Prima di parlarmi, i vecchi orchi mi guardano le maniche in cerca di fel. Io le allungo. Il diritto di guardare l'hanno pagato.",
		"Agli orchi il potere l'hanno messo in mano una volta, ed è costato un mondo. Quando ne cerco, guardo chi lo regge dall'altro capo.",
	},
	["cls.mage.muse.w37.ember.025"] = {
		"Nell'Orda a un mago danno un posto largo e un benvenuto breve. Porta qualcosa di utile.",
		"Nell'Orda la fiducia si guadagna a secchi. Portati. A braccia.",
	},
	["cls.mage.muse.w37.ember.026"] = {
		"tiene le mani bene in vista, una cortesia che nell'Orda conviene avere: dei warlock ci si ricorda bene.",
		"parla adagio e mostra i palmi vuoti, come un mago impara a fare in mezzo ai veterani dell'Orda.",
	},
	["cls.mage.muse.w37.ember.027"] = {
		"sfiora la terra con due dita: una piccola cortesia verso spiriti che l'arcano in mano a un orco non l'avevano chiesto.",
		"dice «arcano, non fel», col tono paziente di una risposta già data molte volte.",
	},
	["cls.mage.muse.w37.ember.028"] = {
		"No, la stregoneria non c'entra. No, nessun demone. Sì, ne ho la certezza. Sì, guarda pure dietro di me.",
		"Il braccio per l'ascia ce l'ho ancora, grazie. Ho trovato qualcosa che arriva più lontano.",
	},
	["cls.mage.muse.w37.ember.029"] = {
		"I vecchi guerrieri i maghi se li ricordano dall'altra parte del campo. Mi raccontano dove cadeva il fuoco e poi, per onestà, che la mira era buona.",
		"So canti da tamburo sulle asce, sui lupi, sui capi caduti. Sugli incantesimi, nessuno. Datemi tempo.",
	},
	["cls.mage.muse.w37.error.001"] = {
		"Prova ad avere ragione a cena, ad alta voce, sul conto di un altro. Poi vedi chi ti passa il sale.",
		"Avere ragione è un attimo. Il perdono, no.",
		"C'è un modo di correggere la gente che la lascia più alta di prima. So che esiste: l'ho visto fare.",
	},
	["cls.mage.muse.w37.error.002"] = {
		"Una bugia la lascio correre. Un conto sbagliato no. Ci ho provato: mi viene un crampo.",
		"Cinquantasei. Sette per otto, cinquantasei.",
		"Io correggo i numeri e basta. Se la gente li tiene in mano, non è colpa mia.",
	},
	["cls.mage.muse.w37.error.003"] = {
		"sta per correggere qualcosa, ne valuta il peso e mette via la correzione come una moneta per dopo.",
		"si morde la lingua su una cifra.",
	},
	["cls.mage.muse.w37.error.004"] = {
		"Se l'errore costa un po' d'orgoglio, aspetto che nessuno ascolti. Se costa una mano, interrompo anche un re.",
		"Gli errori piccoli in privato, i grandi subito, quelli mortali con tutta la voce che ho.",
	},
	["cls.mage.muse.w37.error.005"] = {
		"Quando qualcuno mi corregge, ricontrollo in quattro modi e spero. Sperare è un brutto segno.",
		"Prima il broncio. Poi le scuse, in ordine di qualità. Poi, se ho la pazienza di aspettarla, la risposta migliore.",
		"Per le correzioni ringrazio. Dopo giorni.",
	},
	["cls.mage.muse.w37.error.006"] = {
		"Dimmi dove sbaglio. Con garbo, se ci riesci; se no, in fretta.",
		"Ho sbagliato? Fammi vedere dove.",
	},
	["cls.mage.muse.w37.error.007"] = {
		"Chi mi indica uno sbaglio ha guardato il mio lavoro più a fondo di chi l'ha lodato. Dovrei ricordarmelo, mentre tengo il muso.",
		"Sono in pochi a prendersi il disturbo di dire: qui, questa riga, guarda. Vorrei meritarmeli.",
	},
	["cls.mage.muse.w37.error.008"] = {
		"accetta con buona grazia una correzione invisibile, finché la buona grazia dura.",
		"ripercorre qualcosa in silenzio, si ferma, torna indietro di un passaggio e fa una smorfia proprio lì.",
		"rifà un gesto come andava fatto, più piccolo, col pollice in dentro.",
	},
	["cls.mage.muse.w37.error.009"] = {
		"In ogni scuola di magia ci sono due maestri che non si parlano. Chiedi il perché e salta fuori una virgola.",
		"Siedono ai due capi della tavola e il sale se lo passano tramite un allievo: due maestri, una lite, e il motivo è se si cominci a contare da uno.",
		"Una lite sulla larghezza di un pollice, e a nessuno dei due maestri è mai venuto in mente di confrontare i pollici.",
	},
	["cls.mage.muse.w37.error.010"] = {
		"Il triste, quando due maestri rompono: ciascuno era l'unico al mondo capace di godersi fino in fondo il lavoro dell'altro.",
		"Due vecchi rivali smettono di parlarsi, e tutti e due perdono la sola persona che sapeva seguirli fino alla fine.",
	},
	["cls.mage.muse.w37.error.011"] = {
		"Mai portare messaggi fra due maestri. Arrivi con un saluto e riparti con una teoria.",
		"Se finisci in mezzo a due insegnanti in lite, dai ragione a entrambi, separatamente, e non rovesciare niente per strada.",
	},
	["cls.mage.muse.w37.error.012"] = {
		"Le dimostrazioni odiano il pubblico.",
		"Dodici prove perfette senza testimoni. Alla tredicesima, davanti a tutti, uno sbuffo piccolo e triste.",
		"Ci vorrebbe una parola per il silenzio dopo una dimostrazione fallita. Lungo, con dentro una sedia che scricchiola.",
	},
	["cls.mage.muse.w37.error.013"] = {
		"Una frase salva qualsiasi dimostrazione fallita: «ed ecco che cosa succede ad avere fretta».",
		"Se fallisce davanti a tutti, fai una faccia interessata. Vale quasi quanto avere ragione.",
		"Due volte, sempre. La prima è per i nervi.",
	},
	["cls.mage.muse.w37.error.014"] = {
		"prova la posa di chi ha appena fatto una dimostrazione riuscita: palmi aperti, mento modesto, contentezza contenuta.",
		"prova due facce, una se riesce e una se non riesce, e si sofferma di più sulla seconda.",
	},
	["cls.mage.muse.w37.error.015"] = {
		"Mi fiderei di chi sbaglia una dimostrazione, resta lì, e cerca il perché con tutta la classe china a guardare.",
		"Che una classe lo veda andare storto una volta, accanto a qualcuno che non si agita. Vale dieci prove riuscite.",
	},
	["cls.mage.muse.w37.error.016"] = {
		"Il pezzo migliore della mia raccolta: una ricetta dove «mescolare» è diventato «mescere». Avranno brindato con la salsa.",
		"Un ponte disegnato col fiume dal lato sbagliato del foglio. Lo metterei in cornice.",
		"C'è chi conserva i fiori secchi. A me è cara l'ordinazione di un carraio per quaranta ruote sinistre.",
	},
	["cls.mage.muse.w37.error.017"] = {
		"Sbagliato di una parola, di un pollice, di un giorno. I più piccoli vanno più lontano: al cancello non li ferma nessuno.",
		"Preferisco gli sbagli di un soffio. Qualcuno c'era quasi, e si è fermato a chiedersi perché, e io so che effetto fa.",
	},
	["cls.mage.muse.w37.error.018"] = {
		"Si racconta di un tale che misurò un campo coi suoi passi e lo vendette a uno più alto.",
		"Il mio errore preferito: un orologio regolato su un altro, che era stato regolato sul primo.",
		"Una bella festa. Il giorno prima. Nessuno.",
	},
	["cls.mage.muse.w37.error.019"] = {
		"Dietro ogni sbaglio c'è qualcuno con addosso la stanchezza, o la fretta, o nessun dubbio. Prima di ridere provo a indovinare.",
		"Guarda un errore abbastanza a lungo e dentro ci trovi una persona piena di buon senso.",
		"Stanchezza, fretta, certezza. Quasi tutti gli errori che conservo vengono da una delle tre, e i più grossi dalla certezza.",
	},
	["cls.mage.muse.w37.error.020"] = {
		"sorride a qualcosa di lontano, col sorriso segreto di chi ripensa a un bellissimo sbaglio altrui.",
		"ripete piano un numero sbagliato, due volte, come il nome di un dolce preferito.",
	},
	["cls.mage.muse.w37.error.021"] = {
		"Dei miei errori conservo i migliori.",
		"I miei sbagli li archivio sotto «circostanze insolite». Quel cassetto non lo presto a nessuno.",
	},
	["cls.mage.muse.w37.error.022"] = {
		"Un maestro capisce male una parola. Dieci allievi la imparano fedelmente, così com'è. Ognuno la insegnerà ad altri dieci.",
		"Tanto tempo fa una mano tremò scrivendo un sette. Da allora si legge uno.",
		"Certi errori si ereditano, come l'argento.",
	},
	["cls.mage.muse.w37.error.023"] = {
		"Perché girano tutti prima a sinistra? Perché un maestro aveva male a un ginocchio. La tradizione è tutta lì.",
		"«Si è sempre fatto così». Da quando?",
		"Metà dei gesti solenni del mestiere è nata da qualcuno che scacciava una mosca.",
	},
	["cls.mage.muse.w37.error.024"] = {
		"Che cosa avrò detto a qualcuno, di passaggio e senza il minimo dubbio, che era sbagliato? Ormai cammina con altre gambe.",
		"Un errore, se lo trovo, lo correggo. Rivorrei indietro quelli che ho passato con gentilezza, sorridendo.",
	},
	["cls.mage.muse.w37.error.025"] = {
		"spiega all'aria un piccolo movimento del pollice, poi si accorge che il suo pollice fa tutt'altro.",
		"mostra un gesto al rallentatore, come andrebbe insegnato, poi alla velocità solita. Le due cose non si somigliano.",
	},
	["cls.mage.muse.w37.error.026"] = {
		"I compiti copiati si riconoscono subito: lo stesso sbaglio in due calligrafie, come gemelli con cappelli diversi.",
		"Due allievi, lo stesso identico errore al nono passaggio. Non punirei nessuno. Chiederei chi dettava.",
	},
	["cls.mage.muse.w37.favor.001"] = {
		"Dimmi solo cosa c'è da scaldare. I complimenti dopo.",
		"Prima quanto è grande la pentola, poi per favore.",
		"È un favorino, o un favorino con un carro dietro?",
	},
	["cls.mage.muse.w37.favor.002"] = {
		"Quasi nessuno chiede per sé. È sempre per un fratello, un cugino, uno che non è potuto venire. Io abbondo, e del cugino non domando.",
		"Chiedono per conto di un amico troppo orgoglioso. L'amico, chissà perché, ha le mani screpolate proprio come le loro.",
	},
	["cls.mage.muse.w37.favor.003"] = {
		"I più poveri pagano subito, e troppo. Io prendo un uovo e i cinque che restano li dimentico sulla soglia.",
		"Chi ha due monete prova a darmele tutte e due. Prendo la più piccola e dico che è la tariffa. Da quel momento lo è.",
		"Pagano troppo e il resto non lo vogliono. Lo do al bambino più piccolo, che di affari se ne intende.",
	},
	["cls.mage.muse.w37.favor.004"] = {
		"Un bagno caldo, due uova. Un bagno caldo con chiacchiere, tre.",
		"Susine? Sulle susine non tratto mai.",
		"Un rammendo per una coperta asciutta. Ci sto.",
	},
	["cls.mage.muse.w37.favor.005"] = {
		"Per un lume sulle scale, una vecchia ha rattoppato la manica a un mago. Il lume è durato un'ora. La toppa tiene.",
		"Una cucitura ben fatta in cambio di una stanza calda. Una delle due durerà dieci inverni, e non è la mia.",
	},
	["cls.mage.muse.w37.favor.006"] = {
		"tasta una tasca con infinita cautela, come chi è già {g:stato pagato|stata pagata} in uova.",
		"liscia col pollice un rammendo sul polsino, piano, come altri contano i soldi.",
	},
	["cls.mage.muse.w37.favor.007"] = {
		"Un lume alla svolta delle scale di qualcuno, in basso, dove vanno i piedi. È il mio lavoro migliore, e si spegne prima che si sveglino.",
		"Un lume al terzo gradino. Sempre al terzo.",
		"Nessuno chiede che le scale siano belle. Basta vedere dove finisce il gradino.",
	},
	["cls.mage.muse.w37.favor.008"] = {
		"Un bambino vuole sapere quanto dura la lucina. Finché non dormi, rispondo. È l'unica risposta onesta che ho, e di solito basta.",
		"I bambini chiedono se la lucina si sente sola. Dico che deve resistere soltanto finché non si addormentano, e che ce la fa benissimo.",
	},
	["cls.mage.muse.w37.favor.009"] = {
		"Ti lascio un lume. Piccolo. Quelli grandi attirano falene e vicini di casa.",
		"Il lume all'inizio è azzurro. Dagli tempo.",
		"No, il lume di un mago non si spegne soffiando. Prova pure, io aspetto.",
	},
	["cls.mage.muse.w37.favor.010"] = {
		"regge nel palmo una luce piccola e ferma, la abbassa all'altezza del ginocchio e prova fin dove arriva.",
		"ripara con una mano la luce che tiene nell'altra, per pura abitudine.",
		"fa una luce grande come una nocciola, la valuta e la fa grande come una noce.",
	},
	["cls.mage.muse.w37.favor.011"] = {
		"Il latte caldo è la cosa più difficile che mi chiedano. Fra il tiepido e il disastro c'è un attimo.",
		"Per un bagno ci vuole pazienza. Si scalda dal basso, si mescola col braccio e si smette prima di quando pare giusto.",
		"Il latte per un po' non dice niente, poi dice tutto insieme, e lo dice al pavimento.",
	},
	["cls.mage.muse.w37.favor.012"] = {
		"Mani fredde? Avvicinale alle mie. Vicino, non sopra.",
		"Scaldo mani, mattoni e lenzuola. I piedi, previo accordo.",
		"Un mattone caldo nella flanella: magia da letti freddi.",
	},
	["cls.mage.muse.w37.favor.013"] = {
		"Dopo undici giorni di strada, uno mette un piede nell'acqua calda e sospira come se gli avessero condonato un debito.",
		"Si scalda il bagno e si esce. Il bello comincia quando ho chiuso la porta.",
	},
	["cls.mage.muse.w37.favor.014"] = {
		"si strofina forte le mani, ne prova il calore sulla guancia e pare giudicarlo adatto a un estraneo.",
		"tiene il palmo piatto a mezz'aria, all'altezza di un pentolino, e sta in ascolto del bollore.",
	},
	["cls.mage.muse.w37.favor.015"] = {
		"Il letto di un vecchio ci mette tanto a scaldarsi, perché lui chiede scusa per tutto il tempo.",
		"Scaldo anche la metà del letto rimasta vuota. Le vedove non lo chiedono mai. Però dormono meglio.",
	},
	["cls.mage.muse.w37.favor.016"] = {
		"La pezza per la febbre va fresca, mai gelata. Se è gelata il malato trema, e la madre ti guarda.",
		"Girare la pezza della febbre, rinfrescarla, girarla. Un'ora così vale più di qualunque grande incantesimo, e costa di più.",
		"Per la febbre non posso fare niente. Per la pezza sì, ogni pochi minuti, finché serve.",
	},
	["cls.mage.muse.w37.favor.017"] = {
		"Sulle scottature acqua fresca e pazienza. Ghiaccio no. Mai, qualunque cosa dica il vicino.",
		"La scottatura a mollo, conta fino a trecento e non discutere. Contare fa parte della cura.",
	},
	["cls.mage.muse.w37.favor.018"] = {
		"Non c'è pubblico più severo di una pescivendola a braccia conserte, con quaranta aringhe che non aspettano.",
		"Tieni in fresco un barile di pesce e tutto il porto saprà come ti chiami. Lo saprà anche l'odore.",
		"Il ghiaccio va fra uno strato e l'altro, non sopra. I pescatori me lo spiegano ogni volta, come se il sopra fosse colpa mia.",
	},
	["cls.mage.muse.w37.favor.019"] = {
		"A volte chiedono di tenere fredda la stanza finché non arriva un figlio. È il lavoro più silenzioso che conosca. Nessuno dice a cosa serve.",
		"Anche il freddo può essere una cortesia. Due giorni, perché chi è lontano faccia in tempo a venire e a dire quel che deve.",
	},
	["cls.mage.muse.w37.favor.020"] = {
		"Esiste un modo di asciugare una camicia con la magia e avere ancora una camicia. Scoprirlo, a qualcuno, è costato un armadio.",
		"Asciugare le lenzuola è facile. È la lana che poi va bene a una bambola.",
		"Asciuga prima le cuciture. Se le scordano tutti, e poi tutti si siedono.",
	},
	["cls.mage.muse.w37.favor.021"] = {
		"Sì, posso asciugarlo. No, non metterlo subito. Dico sul serio.",
		"Alla larga dal filo dei panni. Vorrei restituire lo stesso numero di camicie.",
		"Una camicia asciutta. Una camicia un po' più corta.",
	},
	["cls.mage.muse.w37.favor.022"] = {
		"Le mani di una lavandaia nei mesi freddi: rosse fino al polso, spaccate su ogni nocca. Quella tinozza la scalderei tutti i giorni, senza dire una parola.",
		"Meglio scaldare una tinozza che vincere una discussione. Nella tinozza ci sono le mani di qualcuno.",
	},
	["cls.mage.muse.w37.favor.023"] = {
		"Un pozzo gelato non è rotto, è soltanto chiuso. Un po' di calore lungo le pietre, non sul ghiaccio, e si riapre da solo.",
		"Se il pozzo è gelato, va scaldata anche la corda.",
		"Mai sgelare un pozzo tutto in un colpo. Scende il secchio, si ribalta la lastra, e ti mancano un secchio e un amico.",
	},
	["cls.mage.muse.w37.favor.024"] = {
		"Undici famiglie, un pozzo. Nei mesi duri chi tiene aperta quell'acqua regge undici tetti, e se ne va con le ginocchia bagnate.",
		"Non far gelare un pozzo è un lavoro noioso, da rifare ogni giorno. Quasi tutto quello che tiene in vita la gente è così.",
	},
	["cls.mage.muse.w37.favor.025"] = {
		"Si comincia con un bollitore. Tre giorni dopo scaldi tutta la via, e la zia di qualcuno ha da ridire sul calore.",
		"Un favore fatto due volte è un'usanza. Alla terza si offendono se arrivi tardi.",
		"Scalda un mattone a un vicino e scoprirai quanti mattoni possiede un villaggio.",
	},
	["cls.mage.muse.w37.favor.026"] = {
		"Avevo detto che scaldavo il bollitore. La stalla non l'aveva nominata nessuno.",
		"«Già che ci sei.» Parole tremende.",
	},
	["cls.mage.muse.w37.favor.027"] = {
		"Certi favori crescono perché il bisogno era più grande fin dall'inizio, e si vergognavano a dirlo. Prima il lume, poi la stufa, poi la bambina malata al piano di sopra.",
		"Chiedono un lume, poi un po' di calore, e sulla porta, come per caso, se m'intendo di tosse.",
	},
	["cls.mage.muse.w37.favor.028"] = {
		"Mi piacerebbe un invito e basta. Senza secchi, senza barili, senza niente da scongelare.",
		"Mi saluterebbero da lontano, se non sapessi scaldare niente? Non lo chiedo. Saluto per {g:primo|prima}.",
	},
	["cls.mage.muse.w37.favor.029"] = {
		"Essere utili è una bella cosa. Ti danno la sedia vicino alla porta.",
		"C'è un sorriso che prima di tutto ti guarda le mani. Io lo ricambio. Le mani non se la prendono.",
		"Ogni tanto qualcuno mi porge una tazza prima che possa riempirne una io. Non so mai che faccia fare.",
	},
	["cls.mage.muse.w37.favor.030"] = {
		"Ti piaccio io o ti piace l'acqua calda? Pensaci con calma. Io intanto scaldo.",
		"Faccio buona compagnia. Nei mesi freddi.",
	},
	["cls.mage.muse.w37.favor.031"] = {
		"No. Ma siediti: si vede che per sentirtelo dire hai fatto parecchia strada.",
		"Non posso. Potrei far finta di provarci, ma il tempo sprecato sarebbe il tuo.",
		"Chiedimi di meno e te lo do tutto.",
	},
	["cls.mage.muse.w37.favor.032"] = {
		"Il no va detto subito, il sì può prendersela comoda. Al contrario, la gente resta lì con un secchio e una speranza in mano.",
		"Dico di no come si posa una cosa fragile: piano, in basso, con tutte e due le mani.",
	},
	["cls.mage.muse.w37.favor.033"] = {
		"Mi chiedono se posso ridare calore a chi non c'è più. Posso scaldare le mani. Dico questo, e non dico altro.",
		"Il no peggiore è per le cose che nessuno sa fare. Lo chiedono a me perché le mani strane sono le mie, e a qualcuno bisogna pur chiederlo.",
	},
	["cls.mage.muse.w37.favor.034"] = {
		"A un matrimonio vogliono che la luce balli. A una veglia, che stia ferma. È la stessa luce, e la seconda cosa è più difficile.",
		"A una nascita la luce non la guarda nessuno. Vuol dire che l'hai messa nel posto giusto.",
		"Per una veglia ci vuole una luce piccola, quanto basta perché uno possa piangerci dietro.",
	},
	["cls.mage.muse.w37.favor.035"] = {
		"Chiedono sempre quanto dura la luce. A una veglia rispondo: finché volete restare. Poi resto anch'io, perché da sola non durerebbe.",
		"Tenere ferma una luce piccola finché l'ultimo della veglia non se n'è andato. Mi fa male il braccio. Mi vergognerei a dirlo.",
	},
	["cls.mage.muse.w37.favor.036"] = {
		"Lumini sopra la tavola degli sposi, volentieri. Cuori di fuoco, no. C'è sempre di mezzo una tovaglia.",
		"Faccio anche i matrimoni. Mi metto in fondo, illumino un po' e vado via prima dei discorsi.",
		"Per la sposa, una luce gentile. Per la cuoca, una luce sincera.",
	},
	["cls.mage.muse.w37.favor.037"] = {
		"Acqua calda, dice la levatrice, altra acqua calda, e via dai piedi. Non potrei desiderare ordini più chiari.",
		"A una levatrice un mago non fa né caldo né freddo. Lo trovo riposante.",
	},
	["cls.mage.muse.w37.favor.038"] = {
		"apre piano una mano, e nel palmo si alza una luce non più grande di un cece, perfettamente ferma.",
		"regge una piccola luce all'altezza del petto, ben dritta, come la si porterebbe in mezzo a gente vestita a lutto.",
	},
	["cls.mage.muse.w37.favor.039"] = {
		"conta con piccoli movimenti del mento una fila immaginaria di persone, arriva in fondo e si sgranchisce le mani.",
		"mormora una somma, la divide per due, scuote la testa e la divide per tre.",
	},
	["cls.mage.muse.w37.favor.040"] = {
		"Una stanza conviene scaldarla prima che lo chiedano. Così nessuno deve ringraziare, ed è calda uguale.",
		"Il bollitore era già caldo. Non ne sapranno mai altro, e a me va benissimo così.",
		"Nei mesi freddi scaldo la maniglia della porta. Nessuno fa caso a una cosa che non ha fatto male.",
	},
	["cls.mage.muse.w37.favor.041"] = {
		"infila le mani nelle maniche e guarda altrove, {g:innocentissimo|innocentissima}, mentre dalla stoffa sale ancora un po' di tepore.",
		"stira con il palmo caldo una piega della manica, finché la piega non si arrende.",
	},
	["cls.mage.muse.w37.favor.042"] = {
		"Quale favore? Era già caldo quando sono {g:arrivato|arrivata}.",
		"Non guardare me. Chiedi alla stufa.",
	},
	["cls.mage.muse.w37.favor.043"] = {
		"strizza fra le mani un panno che non c'è, lo stende per bene e lo rinfresca con due dita.",
		"raffredda due polpastrelli finché non sbiancano, poi se li appoggia alla fronte, per sapere com'è.",
		"raccoglie un po' di freddo nel palmo, ci chiude sopra la mano e aspetta di vedere quanto si conserva.",
	},
	["cls.mage.muse.w37.favor.044"] = {
		"prova sottovoce un rifiuto, ammorbidisce una parola, poi un'altra, finché del rifiuto non resta niente.",
		"dice di no tre volte, pianissimo, ogni volta con più garbo, e la terza è quasi un sì.",
	},
	["cls.mage.muse.w37.favor.045"] = {
		"passa il palmo caldo sulla manica, dalla spalla al polsino, come si asciuga la camicia a chi ha fretta.",
		"prende fra due dita l'orlo del vestito, giudica la stoffa e ci lascia andare un filo di calore.",
		"scuote le maniche come panni appena lavati.",
	},
	["cls.mage.muse.w37.favor.046"] = {
		"guarda una piccola luce spegnersi nel palmo, e tiene la mano aperta un poco più a lungo.",
		"abbassa una lucina poco alla volta, fino a un filo, fino a niente, come si fa accanto a un bambino che dorme.",
	},
	["cls.mage.muse.w37.favor.047"] = {
		"inclina una brocca invisibile su una tazza invisibile, si ferma esattamente all'orlo e non nasconde un certo orgoglio.",
		"tende le mani a reggere un peso che non c'è e lo posa con cura, come il secchio pieno di un altro.",
	},
	["cls.mage.muse.w37.favor.048"] = {
		"comincia a chiedere qualcosa, ne fa un'osservazione sugli stivali e poi lascia perdere tutto.",
		"tende il palmo vuoto come per chiedere, lo guarda, e fa del gesto un'offerta.",
	},
	["cls.mage.muse.w37.favor.049"] = {
		"distende tutte le dita stanche, regala un po' di tepore a ciascun pollice e le lascia riposare.",
		"si scalda la sinistra con la destra, poi la destra con la sinistra, con scrupolosa equità.",
	},
	["cls.mage.muse.w37.figure.001"] = {
		"Quanto dista? Con le gambe di chi?",
		"In due misurano un campo a passi e poi litigano sul totale. Vendetegli una corda.",
		"Chiedi la distanza a tre viandanti e credi a quello di mezzo. È troppo stanco per vantarsi.",
	},
	["cls.mage.muse.w37.figure.002"] = {
		"La miglior bilancia di cui abbia sentito parlare sbagliava di mezza oncia. La padrona lo sapeva, e lo sapevano anche i clienti.",
		"Una bilancia che sbaglia sempre della stessa quantità è una buona bilancia con un accento straniero.",
		"Storta, ma storta con costanza. Ci posso lavorare.",
	},
	["cls.mage.muse.w37.figure.003"] = {
		"Pendo anch'io, come le vecchie bilance: un poco dalla parte della speranza. Per capire di quanto, forse mi servirà tutto il tempo che ho.",
		"Ognuno pesa il mondo su qualcosa di leggermente storto. Chi è onesto cerca di conoscere il proprio errore, e lo sottrae.",
	},
	["cls.mage.muse.w37.figure.004"] = {
		"batte piano un ritmo regolare sulla coscia, pensa ad altro, e si blocca di colpo su un numero che evidentemente contava.",
		"tiene il tempo con due polpastrelli sull'altra manica, né più svelto né più lento, qualunque espressione abbia in viso.",
	},
	["cls.mage.muse.w37.figure.005"] = {
		"Quanto dura un secondo, se non c'è niente che lo misuri? Io conto, e qualcosa tiene il passo con me, e non ce l'ho messo io.",
		"Tra un numero e il successivo c'è un piccolo vuoto scuro. Chi conta di solito lo salta in fretta. Io ho cominciato a guardarci dentro.",
	},
	["cls.mage.muse.w37.figure.006"] = {
		"Ogni misura a occhio è giusta per un occhio solo.",
		"Doppia quantità, doppio tempo: regge fino alla grandezza di una torta. Oltre, ci rimetti la cena, o il ponte.",
		"Una regola che non ha mai fallito, con ogni probabilità, non si è mai allontanata da casa.",
	},
	["cls.mage.muse.w37.figure.007"] = {
		"Il seme va sotto di una nocca, dicono i contadini. Uno gnomo e un troll avrebbero raccolti ben diversi.",
		"Una nocca di profondità? La nocca di chi?",
		"Un pizzico di questo, una manciata di quello. Prima di accettare vorrei vedere la mano.",
	},
	["cls.mage.muse.w37.figure.008"] = {
		"C'è una gioia quieta nel controllare ciò che era già vero. Il mondo non era tenuto a darsi ragione, eppure l'ha fatto.",
		"Una cosa creduta e una cosa dimostrata, da lontano, si somigliano. Ma solo su una posso appoggiarmi con tutto il peso.",
	},
	["cls.mage.muse.w37.figure.009"] = {
		"Una risposta sbagliata, ma con una bella strada per arrivarci. Meglio quella di un colpo di fortuna arrivato dal nulla.",
		"Avevo torto, però so indicare il punto esatto in cui ho svoltato male. È roba da conservare.",
		"Sbagliato. Ma argomentato benissimo.",
	},
	["cls.mage.muse.w37.figure.010"] = {
		"Su qualcosa sto sbagliando, e da qui non lo vedo. Dà la stessa identica sensazione delle cose su cui ho ragione.",
		"Alcune fra le menti più fini che abbiano mai studiato qualcosa si sbagliavano, e con ragioni che avrei condiviso. Questo mi rende clemente con loro e prudente con me.",
	},
	["cls.mage.muse.w37.figure.011"] = {
		"Una volta è un aneddoto. Due volte è un numero.",
		"Ha funzionato. Adesso viene la parte noiosa e tremenda: rifarlo tale e quale, senza dargli una mano.",
		"La prima volta dimostra soltanto che c'ero.",
	},
	["cls.mage.muse.w37.figure.012"] = {
		"Quando il secondo risultato viene uguale al primo, resto in silenzio. Là fuori c'è qualcosa che mantiene la parola.",
		"Niente obbliga il mondo a fare due volte la stessa cosa. Eppure la fa, con pazienza, per chiunque la chieda con cura.",
	},
	["cls.mage.muse.w37.figure.013"] = {
		"Vuoi sapere se è in piano? Chiedilo all'acqua. Non ha opinioni e non ha cugini.",
		"Su una mensola, un piattino d'acqua ti dice più cose del falegname.",
	},
	["cls.mage.muse.w37.figure.014"] = {
		"Cala una pietra in una ciotola colma e raccogli ciò che trabocca: è la grandezza della pietra, per strana che sia. Qualcuno l'ha visto per primo, e gli invidio il pavimento bagnato.",
		"L'acqua prende qualunque forma le si dia e non perde mai il conto di sé. Mi commuove, e non saprei dire perché.",
	},
	["cls.mage.muse.w37.figure.015"] = {
		"incrocia le braccia al contrario del solito, resiste un poco, e le rimette com'erano.",
		"prova un gesto delicato con la mano sbagliata, e assiste mentre quella inventa tutt'altro.",
	},
	["cls.mage.muse.w37.figure.016"] = {
		"Si chiude quasi. Di «quasi» sono pieni i tetti che gocciolano.",
		"Non tirare l'ultima linea per farla combaciare. Torna indietro e cerca l'angolo storto.",
		"Quasi chiusa vuol dire aperta.",
	},
	["cls.mage.muse.w37.figure.017"] = {
		"Nove, diciotto, ventisette: sommi le cifre e fa sempre nove. Ogni tanto controllo, casomai avesse smesso.",
		"C'è chi canticchia. Io raddoppio numeri finché diventano troppo lunghi da tenere, poi li lascio cadere e riparto da uno.",
		"Sette per centoquarantatré: mille e uno. Che bel posto in cui andare a finire.",
	},
	["cls.mage.muse.w37.figure.018"] = {
		"Un momento. Ho mezzo totale in mano, e scivola.",
		"Trentuno, trentadue... No, di' pure. Tanto poi veniva trentatré.",
		"Avanza nove. Nove!",
	},
	["cls.mage.muse.w37.figure.019"] = {
		"Forse è una domanda stupida. La tenevo da parte.",
		"Che cosa intendi con «uguale»? No, sul serio. Ho tempo.",
		"A quella parola annuiscono tutti. Prova a chiedere a uno solo che cosa vuol dire.",
	},
	["cls.mage.muse.w37.figure.020"] = {
		"sta per chiedere qualcosa, valuta quanto è piccola la domanda, e se la tiene.",
		"prova una domanda a bassa voce, la accorcia, la accorcia un altro po', finché non resta che un «perché».",
	},
	["cls.mage.muse.w37.figure.021"] = {
		"Lascia in pace una domanda difficile e quella continua a lavorare nel retro, come la pasta che lievita. Non so chi comandi, là dietro. Vorrei ringraziarlo.",
		"Poso un problema come un sacco pesante. Quando torno a prenderlo, qualcuno ha già messo in ordine il contenuto.",
	},
	["cls.mage.muse.w37.figure.022"] = {
		"Questa risposta mi piace. È il primo punto a suo sfavore.",
		"Quando un numero viene proprio come speravo, lo tratto come uno sconosciuto che sa già il mio nome.",
		"Le risposte antipatiche le provo una volta. Quelle che amo, tre.",
	},
	["cls.mage.muse.w37.figure.023"] = {
		"Volevo che fosse vero. Quel volere passa nella mano, e dalla mano nel conto, e nessuno ha mentito.",
		"Chissà dove, un contabile rifà una somma finché dice ciò che serve al padrone. Lo capisco più di quanto vorrei.",
	},
	["cls.mage.muse.w37.figure.024"] = {
		"Fagioli in un barattolo: conta uno strato, conta gli strati, moltiplica. Poi aggiungine qualcuno, perché i fagioli sono furbi.",
		"Prima si tira a indovinare, poi si conta. Al contrario, è solo contare.",
		"Io dico trecentododici. Se sono trecentoquaranta, ci sarò {g:andato|andata} abbastanza vicino da rimanerci male.",
	},
	["cls.mage.muse.w37.figure.025"] = {
		"soppesa nel palmo qualcosa di invisibile, ne dice il peso, e toglie un'oncia per la vanità.",
		"misura un avambraccio a spanne con l'altra mano, poi scambia, e guarda prima un braccio e poi l'altro in cerca di spiegazioni.",
	},
	["cls.mage.muse.w37.figure.026"] = {
		"Quanti granelli ci sono in una manciata di sabbia? Una stima onesta ce l'ho. Poi penso a una spiaggia intera, e la metto via.",
		"In una manciata di sabbia ci sono più granelli che abitanti in una città. Lo so da un pezzo, e la mano la chiudo sempre con delicatezza.",
	},
	["cls.mage.muse.w37.figure.027"] = {
		"Una treccia sono tre ciocche che si danno il turno con educazione. Resterei a guardarne fare una per un tempo imbarazzante.",
		"Quasi tutti gli steccati si storcono verso il nono palo. È lì che a qualcuno è venuta la noia.",
	},
	["cls.mage.muse.w37.figure.028"] = {
		"accosta un palmo all'altro, dito contro dito, e guarda storto la coppia che non combacia del tutto.",
		"aggiusta un polsino perché somigli all'altro, poi l'altro perché somigli al primo. Può andare avanti a lungo.",
	},
	["cls.mage.muse.w37.figure.029"] = {
		"Le cose rare succedono di continuo. Ce ne sono così tante.",
		"«Mai» di solito vuol dire: non mentre guardavo io.",
		"Non succede mai, dicono, e poi ti spiegano come si pulisce dopo.",
	},
	["cls.mage.muse.w37.figure.030"] = {
		"Impossibile, o solo improbabile? Cambia quello che metti nella sacca.",
		"Mai? O soltanto non finora?",
		"Per dire «sempre» servono più testimoni.",
	},
	["cls.mage.muse.w37.figure.031"] = {
		"Una goccia d'acqua su una foglia è una lente. Ti mette un albero intero a testa in giù, e non chiede un soldo.",
		"Una lente non aggiunge niente. Convince soltanto la luce a darsi appuntamento in un punto.",
	},
	["cls.mage.muse.w37.figure.032"] = {
		"Leviga un vetro con abbastanza pazienza, e una macchia diventa un volto dall'altra parte della valle. La luce arrivava già, e nessun occhio sapeva che farsene.",
		"Anche la lente più fine ha sul bordo una frangia colorata. Mi ci sono {g:affezionato|affezionata}: è il vetro che ammette di essere vetro.",
	},
	["cls.mage.muse.w37.figure.033"] = {
		"Dentro un carillon c'è un piccolo tamburo d'ottone pieno di punte. La melodia è già tutta lì, che aspetta in silenzio.",
		"In un carillon l'ultima nota sta a un dito dalla prima, e nessuna delle due ha ancora suonato. Non è una meraviglia?",
	},
	["cls.mage.muse.w37.figure.034"] = {
		"Funziona, e non so perché. Sono due notizie distinte.",
		"A te basta che abbia funzionato. Io preferirei un fallimento con un motivo.",
		"Bene. Perché?",
	},
	["cls.mage.muse.w37.figure.035"] = {
		"Non lo so. Prova a dirlo anche tu: dopo la prima volta viene facile.",
		"Nessuna idea. Però ti so dire, a spanne, quanto dovrebbe essere grande.",
		"Non lo so, e lo non so con una certa precisione.",
	},
	["cls.mage.muse.w37.figure.036"] = {
		"apre una mano vuota, non la mostra a nessuno, e non sembra {g:seccato|seccata} che dentro non ci sia una risposta.",
		"arriva al bordo di un pensiero, si sporge, e torna indietro senza fingere di aver visto il fondo.",
	},
	["cls.mage.muse.w37.figure.037"] = {
		"«Avevi ragione», detto a qualcuno che aspettava da tanto di sentirlo. Non c'è strumento abbastanza fine per misurare quel che succede su quel viso.",
		"C'è chi preferisce perdere un amico che una discussione. Ogni tanto controllo di essere ancora capace di perderne una.",
	},
	["cls.mage.muse.w37.figure.038"] = {
		"lascia passare a occhi chiusi un tempo che sa solo {g:lui|lei}, e li riapre come al rintocco di una campana.",
		"segue un pensiero da lontano, senza fretta, come si lascia che un bambino ritrovi da sé la strada di casa.",
	},
	["cls.mage.muse.w37.flask.001"] = {
		"C'è chi chiede tendendo la tazza, chi chiede con un discorso e chi comincia lodandomi il cappello. Non sempre ce l'ho, il cappello.",
		"Più è lungo il discorso, più è grosso il secchio.",
		"Terzo complimento. Ecco che arriva il favore.",
	},
	["cls.mage.muse.w37.flask.002"] = {
		"Certa gente non riesce a chiedere. Mi racconta quant'è secca la strada, guarda per terra e me lo racconta un'altra volta. La seconda volta è la domanda.",
		"Se qualcuno mi dice che non ha sete, e io non ho offerto niente, so cosa devo fare.",
		"Un ragazzino nasconde una brocca vuota dietro la schiena e parla del più e del meno. Io chiedo di vedere la brocca.",
	},
	["cls.mage.muse.w37.flask.003"] = {
		"Tieni più bassa la tazza. No, più bassa. La mia acqua arriva con una certa convinzione.",
		"La brocca con due mani, per favore. Passa da vuota a pesante senza niente nel mezzo.",
	},
	["cls.mage.muse.w37.flask.004"] = {
		"Metti via quella moneta. L'acqua non la vendo.",
		"L'acqua non è in vendita. Per tutto il resto facciamo un prezzo.",
		"Per l'acqua non prendo soldi. In nessuna terra, da nessuno.",
	},
	["cls.mage.muse.w37.flask.005"] = {
		"Il bis è per chi ha finito il primo.",
		"Una pagnotta per mano e già chiede la terza. Ammirevole. Però vorrei sapere qual è il piano.",
	},
	["cls.mage.muse.w37.flask.006"] = {
		"Chi chiede il bis a bocca piena non è ingordo. È che di «dopo» gliene hanno già promessi tanti.",
		"Guardo che fine fa la seconda pagnotta. Se sparisce sotto la giacca, ne faccio una terza e guardo altrove.",
	},
	["cls.mage.muse.w37.flask.007"] = {
		"Le mie pagnotte vengono un po' quadrate. Penso troppo agli spigoli.",
		"Io la pagnotta la volevo tonda.",
		"In ogni pagnotta evocata c'è qualcosa di chi l'ha fatta. Le mie pendono a sinistra.",
	},
	["cls.mage.muse.w37.flask.008"] = {
		"Il pane evocato si taglia dalla parte grossa. Dalla parte sottile mi hanno interrotto.",
		"Per il bello c'è il fornaio. Per una dozzina prima che ti sieda, ci sono io.",
	},
	["cls.mage.muse.w37.flask.009"] = {
		"fa comparire un panino, si accorge di quanto pende e lo raddrizza con una spintarella discreta.",
		"modella il vuoto fra i palmi, un po' più tondo, un po' più tondo, poi abbassa le mani.",
	},
	["cls.mage.muse.w37.flask.010"] = {
		"In terra arida nessuno trova ingegnosa una tazza d'acqua. La prendono con due mani e smettono di parlare.",
		"Dove i pozzi sono pochi e profondi, di tutto quello che so fare conta una cosa sola.",
		"Ci sono terre in cui una tazza d'acqua è tutta la magia che esiste. Il resto è rumore.",
	},
	["cls.mage.muse.w37.flask.011"] = {
		"La prima tazza si dà piano. Chi è rimasto a secco per giorni si farebbe male dalla contentezza.",
		"Piccoli sorsi, dico, e la tazza la reggo io. La parte difficile di questo favore è trattenerne un po'.",
	},
	["cls.mage.muse.w37.flask.012"] = {
		"Prima i bambini. Poi chi ha camminato di più. Poi chi strilla.",
		"Bevi. Non c'è fretta e non c'è conto da pagare.",
		"L'acqua basta per tutti, fino in fondo alla fila.",
	},
	["cls.mage.muse.w37.flask.013"] = {
		"lascia che l'acqua si raccolga nelle mani a coppa finché non trema sull'orlo, e non ne versa una goccia.",
		"si riempie i palmi d'acqua limpida venuta dal nulla e la guarda a lungo, come una cosa avuta in prestito.",
	},
	["cls.mage.muse.w37.flask.014"] = {
		"Siediti. Mangia. Le domande dopo.",
		"Non mi serve sapere chi sei per vedere che non mangi da un pezzo.",
		"Diffida pure. Intanto mastica.",
	},
	["cls.mage.muse.w37.flask.015"] = {
		"Gli assedi si contano in pagnotte, dicono i vecchi soldati. Un mago sulle mura, finché si regge in piedi, vale il carro che non è mai arrivato.",
		"Fra tutti i prodigi che si raccontano dei maghi in guerra, credo al più semplice: qualcuno in mezzo a un cortile che dà da mangiare finché la fila non finisce.",
	},
	["cls.mage.muse.w37.flask.016"] = {
		"evoca un panino, lo divide a occhio, confronta le metà e toglie una briciola alla più grande.",
		"tira fuori una pagnotta dal nulla e con l'unghia del pollice la segna in sei parti, giustissime, per sei persone che non nomina.",
	},
	["cls.mage.muse.w37.flask.017"] = {
		"Pane sì, burro no. Non chiedermi dove passa il confine: lo cerco anch'io.",
		"Niente vino. Viene marrone.",
		"La minestra batte qualunque mago. Troppe cose che devono andare d'accordo.",
	},
	["cls.mage.muse.w37.flask.018"] = {
		"L'acqua evocata è pulita, bagna e toglie la sete. Per il resto ci vuole un guaritore.",
		"No, non fa ricrescere i capelli. È acqua.",
	},
	["cls.mage.muse.w37.flask.019"] = {
		"Il giorno dopo nel fagotto del pane non c'è niente, neanche le briciole. Mi guardano come se fossi {g:venuto|venuta} a riprendermelo.",
		"Il pane evocato non diventa mai raffermo. A un certo punto, semplicemente, non c'è mai stato.",
		"Quello che evoco non si può mettere da parte. Lo dico sempre, e c'è sempre chi ne avvolge metà per un fratello.",
	},
	["cls.mage.muse.w37.flask.020"] = {
		"Quello che faccio il giorno dopo non c'è più. Chi l'ha mangiato, invece, c'è. È un conto che mi torna.",
		"Il pane svanisce, la strada che ha fatto fare no. Qualcuno adesso è due valli più in là.",
	},
	["cls.mage.muse.w37.flask.021"] = {
		"Mangia il pane evocato finché ci crede anche lui.",
		"Una settimana? Il pane evocato non arriva a dopodomani.",
		"No, ai nipoti il pane evocato non puoi lasciarlo.",
	},
	["cls.mage.muse.w37.flask.022"] = {
		"Per lavare una ferita non c'è niente di meglio dell'acqua venuta dal nulla. Niente fango, niente foglie, mai stata in un fosso.",
		"Loro versano, io riempio, loro versano. Nessuno parla. Poi l'acqua comincia a venire via limpida, e parlano tutti insieme.",
		"Non so chiudere un taglio. So fare in modo che ci entri solo acqua pulita.",
	},
	["cls.mage.muse.w37.flask.023"] = {
		"Prima l'acqua pulita, poi le bende. Il coraggio quando ti pare.",
		"Tu reggi il catino, io lo tengo pieno.",
	},
	["cls.mage.muse.w37.flask.024"] = {
		"Quaranta persone, due mani, una pagnotta per volta. Mezz'ora, se nessuno chiede la porzioncina per il viaggio.",
		"Conto la fila, divido per quel che mi resta, arrotondo per difetto e comincio dai più bassi.",
		"Non sono mai quaranta bocche. Sono quaranta e uno zio.",
	},
	["cls.mage.muse.w37.flask.025"] = {
		"Passate le trenta tazze non vedo più facce, solo mani. Alla prossima mi obbligo ad alzare gli occhi.",
		"Il conto è semplice e cattivo: più persone che tazze. Allora comincio dal fondo della fila, dove stanno gli educati.",
		"Trenta tazze. E al trentunesimo cosa dico?",
	},
	["cls.mage.muse.w37.flask.026"] = {
		"Una fila sola, una tazza a testa, e non si tiene il posto allo zio.",
		"Nessuno prende due pagnotte finché tutti non ne hanno una. Il conto l'ho fatto, ed è giusto.",
		"Trenta pagnotte le faccio in piedi. Dopo, qualcuno porti uno sgabello.",
	},
	["cls.mage.muse.w37.flask.027"] = {
		"si riempie d'acqua il cavo della mano, si sciacqua il polso e scuote via le ultime gocce.",
		"chiama appena l'acqua che basta a bagnare un pollice e se la prende con un segno sul polsino.",
	},
	["cls.mage.muse.w37.gate.001"] = {
		"Arrivano prima gli stivali, poi lo stomaco, poi il mio nome. Finché non ci sono tutti e tre, non parlo con nessuno.",
		"Dopo un teletrasporto non chiedetemi niente di facile: risponderei dal posto di prima.",
		"Eccoci, dicono i piedi. Il resto vuole le prove.",
	},
	["cls.mage.muse.w37.gate.002"] = {
		"A piedi, un dolore ha miglia intere per smussarsi. Col teletrasporto ti arriva accanto con tutti gli spigoli.",
		"Una brutta notizia potrei portarla in un attimo. Credo però che le spetti un po' di strada, almeno l'ultima via a piedi.",
	},
	["cls.mage.muse.w37.gate.003"] = {
		"In ogni teletrasporto c'è mezzo secondo che non appartiene né a un posto né all'altro. Provo a misurarlo. Non viene mai uguale.",
		"Tra la partenza e l'arrivo, il mio peso dove va? Qualcuno dovrà pur reggerlo.",
		"Niente pavimento, niente bordi, niente rumore. Dura pochissimo. Che fosse vuoto, però, non potrei giurarlo.",
	},
	["cls.mage.muse.w37.gate.004"] = {
		"Comincio una frase prima di partire e la finisco all'arrivo, per vedere che effetto le fa. Nessuno, finora. A parte sui facchini.",
		"Esperimento per maghi oziosi: partire su una parola e atterrare sulla seguente. Il verbo arriva sempre un po' umido.",
	},
	["cls.mage.muse.w37.gate.005"] = {
		"Com'è, là in mezzo? Come uno scalino che manca. Solo che manca anche il resto della scala.",
		"Là in mezzo? Breve.",
	},
	["cls.mage.muse.w37.gate.006"] = {
		"preme un tallone, poi l'altro, come per accertarsi che nessuno abbia cambiato il pavimento.",
		"deglutisce due volte, forte, e si infila il mignolo in un orecchio, come fa la gente appena scesa da un valico.",
	},
	["cls.mage.muse.w37.gate.007"] = {
		"All'arrivo mi si stappano le orecchie. Prima la sinistra. La destra, non so cosa aspetti.",
		"Le mie ginocchia all'incantesimo non credono.",
		"Piega le ginocchia prima di arrivare. Di più. No, quella è una sedia.",
	},
	["cls.mage.muse.w37.gate.008"] = {
		"La strada dà alla gente il tempo di fare un cenno con la mano. Il teletrasporto glielo toglie, e la faccia che fanno non la vedo quasi mai.",
		"Posso sparire da una stanza tra una parola e l'altra. Perciò ho una regola: prima il saluto, poi la runa.",
		"Chi parte fa presto. A chi resta rimane davanti un vuoto a forma di cappotto.",
	},
	["cls.mage.muse.w37.gate.009"] = {
		"Diranno che è stato uno sparire senza una parola. La parola c'era: l'ho detta dall'altra parte, a un muro.",
		"Quello che avrei dovuto dire mi raggiunge sempre all'arrivo. Lì non serve a nessuno.",
	},
	["cls.mage.muse.w37.gate.010"] = {
		"Sul bordo di un portale guardano tutti la mia faccia, non la luce. Vogliono leggerci se ci entrerei anch'io.",
		"Gente che ha tenuto testa agli ogre, sul bordo ammutolisce. Si tasta la cintura, le tasche, poi l'aria.",
		"C'è chi prima di entrare si toglie le scarpe, come davanti a un pavimento pulito. Non dico mai che non serve.",
	},
	["cls.mage.muse.w37.gate.011"] = {
		"Un portale non è acqua. Lascia stare il naso.",
		"Occhi chiusi, certo. Li chiudono tutti. È per questo che dall'altra parte c'è il mucchio.",
	},
	["cls.mage.muse.w37.gate.012"] = {
		"porge l'avambraccio, come per aiutare qualcuno a scavalcare un vuoto, e dopo un momento lo ritira.",
		"fa un piccolo gesto cortese, prego, dopo di voi, verso un punto dove non c'è nessuna porta.",
	},
	["cls.mage.muse.w37.gate.013"] = {
		"Chi va per primo? Chi ha chiesto se è sicuro.",
		"Nel portale prima gli alti. Se di là c'è un lampadario, preferisco saperlo da loro.",
		"Io passo alla fine. Abitudine da capitano, ma senza nave.",
	},
	["cls.mage.muse.w37.gate.014"] = {
		"I coraggiosi nel portale entrano subito, per levarsi il pensiero. Io tengo d'occhio chi sta nel mezzo e continua a dire: prego, prima lei.",
		"C'è sempre chi resta fino all'ultimo e chiede, piano piano, se fa male. Rispondo di no, e contiamo fino a tre, insieme.",
	},
	["cls.mage.muse.w37.gate.015"] = {
		"Due persone che si dicono «prima lei» durano più di un portale. Ho fatto il conto, e non c'è gara.",
		"Un portale sta aperto un minuto. I complimenti durano di più.",
	},
	["cls.mage.muse.w37.gate.016"] = {
		"Se atterri nel bel mezzo di una coda hai due scelte: chiedere scusa o comprare un prosciutto.",
		"La città la scelgo io. La pozzanghera sceglie me.",
		"Una pozzanghera. Sempre una sola, sempre sotto il piede sinistro.",
	},
	["cls.mage.muse.w37.gate.017"] = {
		"Il posto peggiore dove atterrare? In mezzo a due che stavano finalmente per dirselo.",
		"Uno sconosciuto che spunta nel mezzo mette fine a qualsiasi litigio. C'è chi ringrazia e c'è chi mena.",
	},
	["cls.mage.muse.w37.gate.018"] = {
		"Si atterra nel mezzo della giornata degli altri. C'è chi sceglie le cipolle, c'è chi piange contro un muro, e nessuno aspettava me. Aiuta a ridimensionarsi.",
		"Ogni arrivo interrompe qualcosa. Cerco di capire cosa, e ci giro intorno.",
	},
	["cls.mage.muse.w37.gate.019"] = {
		"solleva di un dito l'orlo delle vesti, come davanti a una pozzanghera, e lo lascia ricadere asciutto.",
		"stringe i gomiti ai fianchi, {g:pronto|pronta} a sbucare in mezzo alla folla.",
	},
	["cls.mage.muse.w37.gate.020"] = {
		"Ti sembro un carretto?",
		"«Un portalino al volo», mi chiedono. Come si direbbe «un pontino al volo».",
		"Dove? «Mah, dalle parti del mercato.» E poi la gente finisce nelle fontane.",
	},
	["cls.mage.muse.w37.gate.021"] = {
		"Al traghettatore nessuno chiede di aspettare che finisca il pasticcio. A me sì.",
		"C'è sempre chi arriva a portale appena chiuso, con un pasticcio in mano, e guarda me.",
	},
	["cls.mage.muse.w37.gate.022"] = {
		"Un tale chiede un portale e non riesce a dire perché ha tanta fretta. Non insisto. E il prezzo mi passa di mente.",
		"Certi lo chiedono senza una battuta e senza un per favore, rigirando il cappello tra le mani. A quelli apro prima, e le parole dopo.",
	},
	["cls.mage.muse.w37.gate.023"] = {
		"Una runa, un viaggio solo. Un cavallo, almeno, fa anche il ritorno.",
		"Chi vende rune non tratta mai sul prezzo. Ti ha già guardato i piedi.",
	},
	["cls.mage.muse.w37.gate.024"] = {
		"Vale una runa? È una domanda che ne risolve parecchie.",
		"Per un matrimonio sì. Per un funerale sì. Per una riunione sul tetto vado a piedi.",
		"Messe sul piatto accanto a una runa, quasi tutte le commissioni diventano una bella passeggiata.",
	},
	["cls.mage.muse.w37.gate.025"] = {
		"Una runa la incidono, la levigano, la portano al mercato, la vendono. Poi un lampo e non c'è più. Qualcuno ci ha consumato un pollice.",
		"Chi incide le rune ci passa le giornate, e non parte mai. Quando la pietra si spezza, penso a quella mano.",
	},
	["cls.mage.muse.w37.gate.026"] = {
		"Fabbri, cuochi, mandriani: la pietra del ritorno la usano tutti. Poi chiedono a me se la magia è sicura.",
		"Della pietra del ritorno si fidano tutti. Il trucco è lo stesso, ma non ha una faccia con cui prendersela.",
	},
	["cls.mage.muse.w37.gate.027"] = {
		"Ogni pietra del ritorno è legata a una locanda. A un certo punto qualcuno l'ha dovuto dire a voce alta, a un estraneo dietro un bancone: qui va bene.",
		"Per legare una pietra del ritorno bisogna decidersi per un «qui». C'è gente che ci mette più che a sposarsi.",
	},
	["cls.mage.muse.w37.gate.028"] = {
		"È sempre a metà discesa, piano piano, che mi ricordo che volevo salire.",
		"Nella prima metà di una caduta lenta si ammira il panorama. Nella seconda si pensa a chi lo ammira da sotto.",
		"A cadere come un mattone, almeno, nessuno prova ad attaccare discorso.",
	},
	["cls.mage.muse.w37.gate.029"] = {
		"Scendendo piano, la terra la leggo prima di toccarla: uno steccato, un pozzo, una camicia stesa.",
		"C'è una specie di clemenza in una caduta lenta: tutto quello che stava per succedere aspetta il suo turno.",
		"I pensieri più chiari mi vengono a mezz'aria.",
	},
	["cls.mage.muse.w37.gate.030"] = {
		"Il lavoro lo fa la piuma. Io ci metto la faccia.",
		"Dai dirupi non mi butto. Scendo, previo accordo.",
	},
	["cls.mage.muse.w37.gate.031"] = {
		"scosta appena le braccia dai fianchi e dondola, come chi scende da molto in alto senza fretta.",
		"allunga la punta di un piede verso il basso, in cerca di un terreno che se la prende comoda.",
	},
	["cls.mage.muse.w37.gate.032"] = {
		"Il balzo ti porta venti passi più in là. Chi c'era già, lo conosci sul posto.",
		"Il balzo va dritto. Delle porte non sa niente.",
		"Prima di un balzo, guarda avanti. Poi guarda chi ti guarda.",
	},
	["cls.mage.muse.w37.gate.033"] = {
		"Quello che salto con un balzo non lo vedo mai. Venti passi qui, venti là: ormai sarà un paese intero.",
		"A volte mi volto verso i venti passi che ho saltato. Un po' di terra, un bottone perso. Mi sarebbe piaciuto trovarlo io.",
	},
	["cls.mage.muse.w37.gate.034"] = {
		"Attraverso un continente prima che l'acqua bolla. Verso una certa conversazione, invece, cammino da molto più tempo.",
		"L'incantesimo conosce le città. Le persone no: per quelle tocca andare a piedi, e bussare.",
		"Lontano è chi non apre la lettera.",
	},
	["cls.mage.muse.w37.gate.035"] = {
		"Quanto è lontano chi ha smesso di rispondere? Ho provato in miglia, in giorni, in passi fino alla porta. Non viene in nessun modo.",
		"Due braccia di distanza, da un capo all'altro del tavolo. Conosco strade intere che erano più corte.",
	},
	["cls.mage.muse.w37.gate.036"] = {
		"Se ha un nome e una grande piazza, ci arrivo subito. Nel posto a cui pensi tu, no.",
		"Il teletrasporto porta alla città. Chi ci sia rimasto, non lo chiede.",
	},
	["cls.mage.muse.w37.gate.037"] = {
		"Passato l'ultimo, il portale resta aperto un altro poco, su gente che ho appena mandato via. Guardo finché si chiude.",
		"Quando un portale si chiude, il rumore sparisce per ultimo: le voci dall'altra parte, che già discutono dove mangiare.",
	},
	["cls.mage.muse.w37.gate.038"] = {
		"si strofina piano i palmi, come un portinaio quando è uscito anche l'ultimo ospite.",
		"abbassa le braccia a poco a poco, come per calare qualcosa di largo da cui sono passati tutti.",
	},
	["cls.mage.muse.w37.gate.039"] = {
		"si liscia una manica, poi l'altra, come se avessero viaggiato separate.",
		"si raddrizza il colletto, con la fretta di chi sta per farsi vedere all'arrivo.",
		"abbassa gli occhi e fa un rapido inventario: due piedi, due mani, tutto dalla parte giusta.",
	},
	["cls.mage.muse.w37.gate.040"] = {
		"alza la mano in un saluto piccolo e tardivo, per qualcuno che è partito da un pezzo.",
		"comincia un saluto a bassa voce, si interrompe, e lo finisce con più cura.",
	},
	["cls.mage.muse.w37.heat.001"] = {
		"Da che parte comincia a bollire una pentola? I cuochi la girano tutti i giorni, e nessuno me lo sa dire.",
		"Le prime bollicine si radunano tutte da un lato. Guarda sotto quel lato: la brace buona è lì.",
		"La prima bolla non è mai quella in mezzo.",
	},
	["cls.mage.muse.w37.heat.002"] = {
		"Il coperchio balla perché lo solleva il vapore. Una cosa che non sai nemmeno afferrare alza il ferro. Pensaci, davanti ai fagioli.",
		"Un coperchio non va mai tenuto giù a forza. Quello che c'è sotto spingerà solo di più.",
		"Il vapore è acqua che ne ha avuto abbastanza.",
	},
	["cls.mage.muse.w37.heat.003"] = {
		"ripassa a bassa voce un elenco: che cosa fonde, che cosa si spacca, che cosa si ammorbidisce e basta. Sul cuoio c'è qualche incertezza.",
		"mormora «piombo, stagno, burro. Anzi, prima il burro».",
		"divide qualcosa in due colonne, sottovoce: le cose che dal calore tornano indietro, e quelle che non tornano.",
	},
	["cls.mage.muse.w37.heat.004"] = {
		"L'acqua brontola mentre si scalda, poi tace un attimo prima di bollire. Io sto in ascolto di quel silenzio.",
		"Rumore, più rumore, poi di colpo niente: la pentola sta per bollire. Una brava cuoca si volta proprio quando non sente più nulla.",
		"Come fa l'acqua a sapere che prima deve tacere?",
	},
	["cls.mage.muse.w37.heat.005"] = {
		"Nero, poi un rosso che si vede solo al buio, poi ciliegia, arancio, paglia. Oltre il paglia il ferro comincia a gocciolare, e il fabbro a imprecare.",
		"Il ferro dice col colore quanto scotta, e da che esistono i fabbri non ha mai mentito. Vorrei che tutto ciò che brucia portasse un segno così chiaro.",
		"C'è un rosso talmente cupo che per vederlo bisogna fare ombra al ferro con la mano. Quello ha ustionato più gente del bianco.",
	},
	["cls.mage.muse.w37.heat.006"] = {
		"Il ferro che ha appena smesso di brillare è identico a quello che non ha mai cominciato. Fatti mostrare il palmo da un garzone di fabbro.",
		"In una fucina, guardati dal ferro nero.",
	},
	["cls.mage.muse.w37.heat.007"] = {
		"nomina sottovoce i colori che attraversa il ferro, nero, ciliegia, arancio, paglia, e poi li rifà tutti all'indietro.",
		"dice «ciliegia», poi «arancio», e aspetta.",
	},
	["cls.mage.muse.w37.heat.008"] = {
		"Il cerchione il carradore lo forgia apposta troppo stretto. Lo scalda finché non cresce, lo cala sulla ruota e ci versa l'acqua. Nessun chiodo ha mai tenuto così.",
		"Nel fuoco un cerchione cresce di un'unghia. Su quell'unghia viaggiano carri interi, con dentro le famiglie.",
	},
	["cls.mage.muse.w37.heat.009"] = {
		"Il vetro va raffreddato con la stessa cura con cui è stato scaldato. Se hai fretta si rompe un'ora dopo, da solo su uno scaffale, senza nessuno vicino.",
		"Un bicchiere può uscire perfetto dalla fornace ed essere già perduto. Il vetraio lo scopre a cena, dal rumore.",
		"A rompere il vetro è un lato che si fredda quando l'altro non ne sa ancora niente.",
	},
	["cls.mage.muse.w37.heat.010"] = {
		"Acqua bollente in un bicchiere freddo? Prima mettici un cucchiaio. Oppure saluta il bicchiere.",
		"Con l'acqua bollente si spacca la coppa bella, quella spessa. Al bicchierino da due soldi non fa né caldo né freddo.",
		"Prima intiepidiscilo, il bicchiere. Il vetro detesta le sorprese.",
	},
	["cls.mage.muse.w37.heat.011"] = {
		"fa girare piano le mani, una dietro l'altra, come i vetrai che tengono in moto la canna, e non lascia cadere il ritmo.",
		"continua a ruotare le mani, con costanza, quasi che qualcosa di molle e incandescente dovesse afflosciarsi appena si fermano.",
	},
	["cls.mage.muse.w37.heat.012"] = {
		"Se in una casa tutte le candele si piegano dalla parte opposta alla stessa finestra, la finestra da riparare è quella.",
		"La fiamma si piega prima che qualcuno senta lo spiffero. Io guardo prima le candele, e dopo le facce.",
		"Chiedi a una candela dove va l'aria. Te lo indica finché non si consuma.",
	},
	["cls.mage.muse.w37.heat.013"] = {
		"Spegni una candela, accosta un lume al fumo, e la fiamma corre giù e torna a posarsi sullo stoppino. Prova. Aspetto.",
		"È il fumo che brucia. Accendi una candela da un palmo sopra lo stoppino e i prossimi tre bicchieri non li paghi.",
		"Trucco gratis: riaccendi la candela dal fumo.",
	},
	["cls.mage.muse.w37.heat.014"] = {
		"Nella fiamma di una candela c'è un punto buio, proprio contro lo stoppino. L'ho fissato più a lungo di quanto faccia bene a chiunque.",
		"Il centro della fiamma è scuro, e quasi non scotta. Si brucia solo sulla pelle, dove la fiamma tocca l'aria.",
	},
	["cls.mage.muse.w37.heat.015"] = {
		"Una brace può restare due giorni sotto la cenere e sembrare un sasso. Per un secchio di cenere lasciato accanto a una porta si sono perse strade intere.",
		"Per una brace non c'è coperta migliore della cenere. Perciò non credo mai a un focolare che sembra morto.",
		"È spento, dicono, e vanno a letto. Io prima ci terrei sopra il dorso della mano.",
	},
	["cls.mage.muse.w37.heat.016"] = {
		"abbassa il dorso di una mano verso l'altro palmo, lentissimamente, e si ferma dove comincia il tepore.",
		"tiene un palmo sopra l'altro senza che si tocchino, un po' più su, un po' più giù, in cerca di un confine.",
	},
	["cls.mage.muse.w37.heat.017"] = {
		"L'incendio di una casa resta piccolo più o meno il tempo di allacciarsi gli stivali. Dopo, nessuno lo misura più.",
		"In una casa che brucia, l'ultima aria a guastarsi è quella vicino al pavimento. Ai bambini lo insegnerei prima dell'alfabeto.",
		"Ai letti il fumo arriva prima del fuoco.",
	},
	["cls.mage.muse.w37.heat.018"] = {
		"Prima di voltare le spalle a un focolare lo guardo due volte. Tre, se al piano di sopra ci sono bambini.",
		"So al dito quanto deve stare lontana una tenda da una candela. Lo misuro in casa d'altri, e non dico niente.",
		"Di un tetto che brucia resta in mente il suono. Il legno secco, quando prende, sembra un applauso.",
	},
	["cls.mage.muse.w37.heat.019"] = {
		"Se mai prende fuoco una casa, chiudi la porta e corri. Una porta chiusa ti fa guadagnare più di un secchio.",
		"In un incendio conta le teste. Le sedie si rifanno.",
	},
	["cls.mage.muse.w37.heat.020"] = {
		"Nessun fornaio chiede quanto è caldo il forno. Ci butta un pizzico di farina, e la risposta è il tempo che ci mette a imbiondire.",
		"Farina sul piano del forno: nera subito, aspetta. Dorata contando piano fino a dieci, dentro il pane.",
		"Si racconta di una fornaia che infila nel forno il braccio nudo e conta. A che numero lo tira fuori? «Prima», dice lei.",
	},
	["cls.mage.muse.w37.heat.021"] = {
		"Prima il pane, coi mattoni roventi. Poi le torte. Poi le prugne a seccare. Un fuoco, tre lavori, e poi sarebbe ingegnoso il mestiere mio.",
		"Un forno è un mucchio di mattoni che si ricordano del fuoco.",
	},
	["cls.mage.muse.w37.heat.022"] = {
		"Certe volte il fumo sale dritto, certe altre striscia giù dal tetto e finisce nel bucato. Stesso fuoco, stesso camino. Vorrei sapere che cosa combina l'aria.",
		"Il fumo sale finché è più caldo di quello che ha intorno. Poi si ferma e si allarga, come un ospite che ha trovato la stanza giusta.",
	},
	["cls.mage.muse.w37.heat.023"] = {
		"Un camino che fa fumo vuole aria. Apri la finestra di un dito. Sì, per stare più caldi. Fidati.",
		"L'aria calda sale, e la stanza deve pur rifornirla. Il camino è un buco che fa tutto il lavoro.",
		"Camino alto, buon tiraggio. Camino basso, occhi rossi.",
	},
	["cls.mage.muse.w37.heat.024"] = {
		"borbotta qualcosa di tecnico sui camini, poi qualcosa di molto meno tecnico su chi li costruisce.",
		"spiega a nessuno in particolare, con tutte e due le mani, perché l'aria calda sale, e alla fine sembra {g:fiero|fiera} dell'aria.",
	},
	["cls.mage.muse.w37.heat.025"] = {
		"Il vasaio mura il forno, lo alimenta due giorni, e poi deve aspettare che si freddi per sapere com'è andata. Io non ce la farei. A pranzo avrei già tolto un mattone.",
		"Apri la fornace troppo presto e senti partire i vasi, uno dopo l'altro, con piccole note limpide. Musica costosa.",
		"L'argilla entra molle come una ricotta ed esce pietra. Non c'è acqua che la convinca a tornare fango.",
	},
	["cls.mage.muse.w37.heat.026"] = {
		"Il ghiaccio si scioglie, gela, si scioglie, e nessun danno. Un uovo passa dal calore una volta sola. Cerco di sapere prima quale delle due cose sto per scaldare.",
		"La cera perdona chi la scalda. Il latte no. Tutta la mia prudenza, in fondo, sta fra la cera e il latte.",
	},
	["cls.mage.muse.w37.heat.027"] = {
		"Candela afflosciata? È cera, mica è malata.",
		"Lascia una candela su un davanzale caldo e ti farà l'inchino. Con molto garbo, piegandosi in vita.",
	},
	["cls.mage.muse.w37.heat.028"] = {
		"Sopra una strada rovente l'aria trema, e in fondo la strada diventa acqua. Lo so che l'acqua non c'è. I miei occhi continuano a crederci.",
		"Metti un lume dietro una candela e guarda il muro: il calore sopra la fiamma fa ombra. La cosa non si vede, la sua ombra sì.",
		"L'aria calda piega tutto quello che le guardi attraverso.",
	},
	["cls.mage.muse.w37.heat.029"] = {
		"Un muro rimasto al sole tutto il giorno continua a restituirlo al buio. Se ti ci appoggi, ti appoggi a un pomeriggio.",
		"C'è chi scalda una pietra al focolare e la infila nel letto di un bambino. Al resto pensa la pietra, da sola, al buio, finché non è che una pietra.",
	},
	["cls.mage.muse.w37.heat.030"] = {
		"Mai mettere sassi di fiume intorno a un fuoco. Dentro c'è dell'acqua chiusa, e quando esce ha fretta.",
		"Sassi di fiume nel fuoco? Benissimo. Io mi metto laggiù.",
	},
	["cls.mage.muse.w37.heat.031"] = {
		"Il fieno umido, ammucchiato stretto, si scalda da sé. Nessuna fiamma, nessuna pipa distratta. Una settimana dopo il fienile non c'è più, e tutti chiedono chi è stato.",
		"I contadini infilano nel pagliaio un'asta di ferro, la sfilano e la toccano. Se esce calda, svegliano tutta la fattoria.",
		"Quando brucia un fienile, la gente guarda chi col fuoco ci lavora. Vorrei che una volta, una sola, guardasse il fieno.",
	},
	["cls.mage.muse.w37.heat.032"] = {
		"tende una cinghia e la pizzica, l'allenta di un capello e la pizzica un'altra volta, ad ascoltare la nota che si affloscia.",
		"pizzica un laccio ben teso, lo stringe a metà, lo fa suonare più acuto, e ne ricava una soddisfazione assurda.",
		"tira un filo del polsino finché non si spezza, e non è chiaro se sia stata una distrazione o una prova.",
	},
	["cls.mage.muse.w37.heat.033"] = {
		"si sfrega forte i palmi, si ferma, e li tiene discosti, a sentire il calore che se ne va.",
		"passa veloce una mano lungo la manica, poi tocca il punto con una nocca e lo trova più caldo, come previsto.",
		"preme i palmi uno contro l'altro e li ruota, piano, poi in fretta, con l'attenzione che altri riservano a una lettera.",
	},
	["cls.mage.muse.w37.heat.034"] = {
		"In una padella calda la goccia frigge e muore. In una rovente pattina per un'eternità. Cuochi, datemi una spiegazione.",
		"L'acqua balla sulla padella? Troppo calda per le frittelle.",
	},
	["cls.mage.muse.w37.heat.035"] = {
		"Metti un barattolo sopra una candela: la fiamma si rimpicciolisce, si fa blu e muore, con quasi tutta la candela intatta. È finita l'aria. È bastato un barattolo.",
		"Il fuoco mangia due cose, e tutti si ricordano soltanto della legna.",
		"Sotto un barattolo, una candela dura quanto il barattolo.",
	},
	["cls.mage.muse.w37.heat.036"] = {
		"La legna bagnata spreca mezzo fuoco a bollire la propria linfa. Da lì il fischio. Da lì i musi lunghi.",
		"Ceppo spaccato, più calore. Ceppo intero, più ore.",
	},
	["cls.mage.muse.w37.heat.037"] = {
		"Chiedi a un fabbro quanto dev'essere caldo. Ti risponde «così», e indica. E ha pure ragione.",
		"Darei una settimana di teoria per un pomeriggio sulla porta di una fucina.",
		"Nessun fabbro dice che il ferro è «forse» pronto.",
	},
	["cls.mage.muse.w37.heat.038"] = {
		"Versa acqua fredda sulla calce viva e quella bolle. Acqua fredda, pietra bianca, fuoco da nessuna parte, e un muratore che arretra con un braccio sul viso.",
		"La calce viva tiene chiuso dentro il calore della fornace finché qualcuno non le dà da bere. Faccio fatica a levarmelo dalla testa.",
	},
	["cls.mage.muse.w37.knuckle.001"] = {
		"volta i palmi verso terra prima di dire qualsiasi cosa, e lì li lascia.",
		"tiene le mani basse e vuote, dove chiunque può controllarle.",
		"abbassa le mani a poco a poco, finché non puntano più verso niente che abbia un valore.",
	},
	["cls.mage.muse.w37.knuckle.002"] = {
		"Io non indico mai. Né una collina, né la pagnotta giusta dal fornaio. Uso il mento.",
		"Se un mago punta il dito, mezza bottega si abbassa. Allora descrivo: quella tonda, terza da sinistra, con la crosta spaccata.",
	},
	["cls.mage.muse.w37.knuckle.003"] = {
		"Se mi mettono in braccio un neonato, lo reggo sugli avambracci. Le dita ne restano fuori.",
		"I neonati stanno nell'incavo del gomito, e io tengo i pugni chiusi. La madre mi crede {g:maldestro|maldestra}. Va bene così.",
	},
	["cls.mage.muse.w37.knuckle.004"] = {
		"chiude la destra dentro la sinistra e ce la tiene finché non le passa la voglia di dare una mano.",
		"chiude una mano sull'altra, come un cancello.",
	},
	["cls.mage.muse.w37.knuckle.005"] = {
		"Nove volte su dieci, questo gesto vuol dire soltanto «più o meno».",
		"Quando agito le braccia così sto descrivendo una scala a chiocciola. Non serve buttarsi a terra.",
		"Parlo con le mani. Con le stesse chiedo scusa, di solito subito dopo.",
	},
	["cls.mage.muse.w37.knuckle.006"] = {
		"comincia un gesto ampio e lo finisce minuscolo.",
		"spiega qualcosa all'aria con tutte e due le mani, forma, larghezza, profondità, poi le mette via.",
	},
	["cls.mage.muse.w37.knuckle.007"] = {
		"fa lo stesso piccolo giro con la sinistra, poi con la destra, poi con la sinistra, finché non vanno d'accordo.",
		"alza le mani alla stessa altezza, trova la sinistra più bassa e la corregge dello spessore di una moneta.",
		"per una volta fa cominciare la mano più lenta.",
	},
	["cls.mage.muse.w37.knuckle.008"] = {
		"Premo ogni polpastrello contro il pollice e aspetto notizie. Ce n'è sempre uno lento a rispondere. Finché non risponde, non vado avanti.",
		"Le dita intorpidite mentono su quanto stringono. Così controllo anche con gli occhi.",
		"Interrogo un dito per volta. Devono rispondere tutti.",
	},
	["cls.mage.muse.w37.knuckle.009"] = {
		"Il freddo spacca i polpastrelli, il caldo li secca, e il grasso di montone rimedia a tutti e due. Ecco svelato un grande segreto.",
		"Grasso di montone. E giù le mani dalle maniglie.",
	},
	["cls.mage.muse.w37.knuckle.010"] = {
		"Certi giorni, dopo il peggio, stendo una mano ed è fermissima. Se tremasse un poco sarei più {g:tranquillo|tranquilla}.",
		"Che mani ferme, dice la gente, e lo dice con gentilezza. Nessuno chiede come ho fatto ad averle.",
	},
	["cls.mage.muse.w37.knuckle.011"] = {
		"guarda un tremito correre lungo un dito e aspetta che finisca, come si aspetta che passi un carro.",
		"si preme una mano che trema contro le costole, finché non si calma.",
		"non la nasconde nemmeno, la mano che trema: la tiene nell'altra e basta.",
	},
	["cls.mage.muse.w37.knuckle.012"] = {
		"Fai vedere questi calli a un fabbro e ti chiederà che strumento suono.",
		"Il lato del pollice, l'interno di una nocca. Questo mestiere lascia il segno lì, e con quelli nessuno ha mai scavato un fosso.",
		"Calli sbagliati per qualunque lavoro onesto mi venga in mente.",
	},
	["cls.mage.muse.w37.knuckle.013"] = {
		"La mano la do piano. È cortesia professionale.",
		"Senza stringere, grazie. Mi servono per finire le frasi.",
		"Quando un fabbro mi porge la mano, gli do due dita e le mie scuse.",
	},
	["cls.mage.muse.w37.knuckle.014"] = {
		"piega indietro un polso con l'altra mano, piano, e aspetta lo schiocco.",
		"fa schioccare un polso e aspetta l'altro.",
		"ruota i polsi in fuori, poi in dentro, con la faccia di chi tiene il punteggio.",
	},
	["cls.mage.muse.w37.knuckle.015"] = {
		"comincia una parola, ne esce solo ghiaia, e la riprende più in basso.",
		"prova una vocale piccola, poi una più grande.",
	},
	["cls.mage.muse.w37.knuckle.016"] = {
		"Di' «brace» quaranta volte. Prima diventa strana, poi buffa, poi fa un po' paura.",
		"Passata la sessantesima ripetizione, una parola smette di essere una parola e diventa una cosa che si fa con la mascella. È lì che comincia a funzionare.",
		"La voce si consuma molto prima della parola.",
	},
	["cls.mage.muse.w37.knuckle.017"] = {
		"muove le labbra su qualcosa di lungo, si blocca due volte nello stesso punto e trova il modo di girarci intorno.",
		"forma quattro parole senza voce, boccia la terza e ricomincia senza.",
		"recita qualcosa nel silenzio più completo, segnando le pause con il mento.",
	},
	["cls.mage.muse.w37.knuckle.018"] = {
		"Non è rabbia. È una divisione con il resto.",
		"Dicono che faccio una faccia feroce. Stavo riportando il quattro.",
		"Questa? È solo la faccia dei conti.",
	},
	["cls.mage.muse.w37.knuckle.019"] = {
		"aggrotta la fronte, sottrae qualcosa, la aggrotta meno.",
		"fissa il vuoto a labbra strette, poi sembra {g:contento|contenta} del totale.",
		"per un po' resta senza espressione; da qualche parte, lì dietro, stanno spostando i mobili.",
	},
	["cls.mage.muse.w37.knuckle.020"] = {
		"strizza gli occhi sul proprio palmo, lo allontana, lo riavvicina, finché le linee non si comportano bene.",
		"chiude gli occhi e aspetta che i colori si posino.",
	},
	["cls.mage.muse.w37.knuckle.021"] = {
		"prova a guardare a sinistra e arriva a metà.",
		"si porta una mano alla nuca e trova il punto esatto, a giudicare dalla smorfia.",
		"prova il collo da una parte, poi dall'altra, e si accontenta di guardare dritto.",
	},
	["cls.mage.muse.w37.knuckle.022"] = {
		"si raddrizza la schiena un osso dopo l'altro, e perde tutto al primo pensiero.",
		"si preme i pugni in fondo alla schiena, dove si depositano le letture.",
	},
	["cls.mage.muse.w37.knuckle.023"] = {
		"si drizza in tutta la sua altezza, resiste il tempo di far colpo su qualcuno e lascia andare.",
		"si raddrizza: mento alto, mani giunte, una figura da vecchia incisione. Poi una spalla cede.",
	},
	["cls.mage.muse.w37.knuckle.024"] = {
		"Ho una schiena che uso con gli estranei. È più dritta di quella vera, e non ci si può sedere.",
		"Mento alto, voce bassa, mani giunte. Gli estranei un mago se lo sono già immaginato, e io cerco di somigliare al disegno.",
		"Al terzo estraneo mi fa già male il collo.",
	},
	["cls.mage.muse.w37.knuckle.025"] = {
		"Stai {g:fermo|ferma} e protesta il ginocchio, poi la spalla. Poi per un po' non protesta più nessuno, e resterei lì per sempre.",
		"A restare immobili abbastanza, le mani si fanno pesanti, come se fossero finalmente arrivate.",
		"Stare immobili è più che altro aspettare che il corpo finisca le osservazioni.",
	},
	["cls.mage.muse.w37.knuckle.026"] = {
		"smette del tutto di muoversi, maniche comprese.",
		"si ferma per gradi: spalle, gomiti, mani e, ultimo di tutti, un pollice testardo.",
	},
	["cls.mage.muse.w37.knuckle.027"] = {
		"si strofina i palmi, si ferma e se li posa sulle guance per vedere quanto valgono.",
		"si infila le mani sotto le ascelle.",
	},
	["cls.mage.muse.w37.knuckle.028"] = {
		"Potrei scaldarmi le mani con una parola. Invece le strofino, come fanno tutti, e per un momento sono come tutti.",
		"Mani fredde. Le strofino. Per la via lunga.",
	},
	["cls.mage.muse.w37.knuckle.029"] = {
		"Dopo un lavoro lungo le mani restano strane per un po'. Non tocco nessuno finché non tornano mie.",
		"Le lascio pendere aperte e non tocco niente: né legno, né stoffa, né gente. Passa. È sempre passato.",
		"Mani giù. Aspetta. Aspetta un po' più di così.",
	},
	["cls.mage.muse.w37.knuckle.030"] = {
		"tiene le mani scostate dal corpo, a dita larghe, come se avessero addosso vernice fresca.",
		"appoggia il dorso delle mani alla fibbia della cintura, dove il metallo è fresco, e ce lo lascia.",
	},
	["cls.mage.muse.w37.knuckle.031"] = {
		"chiede notizie alle dita dei piedi. Niente.",
		"muove le dita dei piedi dentro gli stivali, con grande impegno e nessun risultato visibile.",
	},
	["cls.mage.muse.w37.knuckle.032"] = {
		"Tutto quello che so sul calore si ferma alle caviglie.",
		"Di gelo e fiamme posso discutere per ore. I piedi sono un altro discorso, e un discorso freddo.",
		"La mente va dove vuole. I piedi restano freddi.",
	},
	["cls.mage.muse.w37.knuckle.033"] = {
		"tiene giù una palpebra che salta, finché non smette.",
		"sente un angolo della bocca contrarsi e aspetta di sapere se era un sorriso.",
	},
	["cls.mage.muse.w37.knuckle.034"] = {
		"Peso sul piede dietro. Lo faccio anche quando compro le cipolle.",
		"Prima di parlare mi scosto un po'. È abitudine, non antipatia, ma vallo a spiegare a una zia a un matrimonio.",
		"Prima il piede dietro. Anche nei balli.",
	},
	["cls.mage.muse.w37.knuckle.035"] = {
		"Mani nelle maniche, e si avvicinano i bambini. Mani fuori, e si avvicinano le madri.",
		"Tra la folla prima metto via le mani, poi metto su il sorriso. Risparmio alla gente la fatica di controllare.",
	},
	["cls.mage.muse.w37.knuckle.036"] = {
		"nasconde una mano nella manica; la stoffa si muove per un altro poco, poi smette.",
		"ritira le mani dentro i polsini finché non resta che la stoffa.",
		"toglie di vista le mani, prima una e poi l'altra, come si coprono due lampade.",
	},
	["cls.mage.muse.w37.knuckle.037"] = {
		"abbassa una spalla, poi l'altra, come chi posa a terra due secchi.",
		"lascia cadere le spalle; quelle ricominciano subito a salire.",
	},
	["cls.mage.muse.w37.knuckle.038"] = {
		"Le stesse dita che possono sfondare una porta sanno chiudere la spilla del mantello a uno sconosciuto. La differenza loro non la sanno. Devo saperla io.",
		"Qualcuno mi passa un uovo, e queste mani si fanno attente da sole. Non so dove l'abbiano imparato. Ogni volta ringrazio.",
	},
	["cls.mage.muse.w37.knuckle.039"] = {
		"Se ha un manico, passamelo pure. Se è vivo, posalo e lascia che venga da sé.",
		"Io le pacche sulle spalle non le do. Nessuno se ne abbia a male. Saluto da lontano.",
	},
	["cls.mage.muse.w37.knuckle.040"] = {
		"solleva le mani come si solleva una ciotola colma, e le posa senza versare niente.",
		"unisce i palmi, li separa piano e lascia in pace lo spazio che resta in mezzo.",
		"unisce le mani, polpastrello contro polpastrello.",
	},
	["cls.mage.muse.w37.knuckle.041"] = {
		"Pollice dentro. Pollice dentro. Se lo scordano tutti, il pollice, ed è sempre colpa del pollice.",
		"Mi controllo le mani due volte. Sono dove le ho lasciate. Mi consola meno di quanto speravo.",
		"Prima di ogni altra cosa: dove ho i pollici?",
	},
	["cls.mage.muse.w37.knuckle.042"] = {
		"si dispone le dita con l'altra mano, come chi apparecchia i bicchieri, poi le lascia cadere tutte.",
		"piega il pollice in dentro. Lo controlla. Lo ricontrolla.",
	},
	["cls.mage.muse.w37.knuckle.043"] = {
		"Ci sono maghi a cui le mani non smettono più di tremare. Reggono la tazza con tutte e due e parlano d'altro. Parlo d'altro anch'io, quando gli siedo accanto.",
		"Chi si è spinto troppo in là si riconosce. Si abbottona con molta attenzione, e intanto non guarda nessuno.",
	},
	["cls.mage.muse.w37.knuckle.044"] = {
		"Quando qualcuno mi prende la mano senza prima guardarla, me ne accorgo. Cerco di non darci peso.",
		"Quasi tutti danno un'occhiata in basso, prima di stringere la mano a un mago. Chi non lo fa, me lo ricordo.",
	},
	["cls.mage.muse.w37.knuckle.045"] = {
		"La mano è qui, se serve a qualcuno. È solo una mano.",
		"Se si scivola, prendi il mio braccio. È un braccio qualunque.",
	},
	["cls.mage.muse.w37.knuckle.046"] = {
		"Ogni meraviglia innalzata dalla magia è cominciata da una mano come questa: qualche nocca, un po' di unghie, un polso che si stanca. Anche ogni rovina.",
		"Pelle, ossa e un gesto. Intere città non hanno avuto altro a cui appoggiarsi.",
	},
	["cls.mage.muse.w37.knuckle.047"] = {
		"I guanti? Prova a infilare un ago con le muffole. Adesso immagina che l'ago sia in collera.",
		"Guanti su per educazione, guanti via per lavorare.",
	},
	["cls.mage.muse.w37.knuckle.048"] = {
		"Metà di quel gesto è lavoro. L'altra metà è vanità.",
		"Lo svolazzo finale non serve assolutamente a niente. Non ci rinuncerei mai.",
		"L'ultima giravolta la offre la casa.",
	},
	["cls.mage.muse.w37.knuckle.049"] = {
		"chiude un gestino con uno svolazzo di cui non c'era alcun bisogno.",
		"prova un ghirigoro con la mano, lo trova eccessivo e lo riprova più piccolo.",
		"fa un inchino appena accennato alla propria mano destra.",
	},
	["cls.mage.muse.w37.knuckle.050"] = {
		"lascia pendere le braccia e sembra {g:stupito|stupita} di quanto pesano.",
		"cerca un posto dove mettere le mani, non lo trova e lascia che si tengano tra loro.",
	},
	["cls.mage.muse.w37.knuckle.051"] = {
		"si guarda a lungo il dorso delle mani, come una strada già fatta.",
		"convince una vecchia rigidità a lasciare il pollice, con pazienza, giuntura per giuntura.",
		"tocca un segno chiaro su una nocca, poi passa al segno accanto.",
	},
	["cls.mage.muse.w37.knuckle.052"] = {
		"Queste mani le ho conosciute più svelte. Adesso sono più sicure. Non so se ci ho guadagnato.",
		"Ho sulle nocche dei piccoli segni che non so più spiegare. Ognuno, a suo tempo, sarà parso importante.",
		"Anni di mestiere, e anche a riposo le dita si chiudono, come se avessero qualcosa da reggere.",
	},
	["cls.mage.muse.w37.measure.001"] = {
		"Mai per rabbia, mai per fare colpo, mai prima di mangiare. La terza regola salva le altre due più spesso di quanto si creda.",
		"Tre regole, e la più noiosa riguarda la colazione. È quella che ha salvato più mobili.",
	},
	["cls.mage.muse.w37.measure.002"] = {
		"Una regola è una cosa decisa in un giorno tranquillo, a beneficio di qualcuno che tranquillo non sarà.",
		"Le mie regole sono fatte per la mia ora peggiore. Nelle altre sembrano pignolerie, e le rispetto lo stesso.",
		"Una regola va rispettata quando pare sciocca, così la ritrovi quando serve.",
	},
	["cls.mage.muse.w37.measure.003"] = {
		"Piccola regola: se lo faccio perché qualcuno guardi, non lo faccio.",
		"Mai per fare colpo. Tanto meno quando ci riuscirei.",
		"Se c'è pubblico, lancio la metà.",
	},
	["cls.mage.muse.w37.measure.004"] = {
		"mormora tre brevi regole, sempre nello stesso ordine, come si controlla che le finestre siano chiuse.",
		"si ferma, ripassa un suo elenco privato, e a quanto pare trova ogni voce al suo posto.",
	},
	["cls.mage.muse.w37.measure.005"] = {
		"Prima di un incantesimo, completare la frase «questo è per». Se finisce con una persona, procedere. Se finisce con me, sedersi.",
		"Per chi lo faccio? Se devo pensarci su, è per me.",
	},
	["cls.mage.muse.w37.measure.006"] = {
		"Una volta ho infranto la regola sulla rabbia, e non è successo nulla. Da allora la regola parla più piano.",
		"Ho lanciato per rabbia una volta sola. Nessun ferito, niente di bruciato che non si potesse ricomprare. Ricordo come stavo bene, andando via.",
		"Quell'unico incantesimo lanciato per rabbia riuscì bene. Avrei preferito di no: da un fallimento si impara.",
	},
	["cls.mage.muse.w37.measure.007"] = {
		"La mia regola migliore l'ho infranta una volta sola. Dipende da come conti, e io conto con generosità.",
		"La mia regola migliore? Infranta una volta, ma a puntate.",
	},
	["cls.mage.muse.w37.measure.008"] = {
		"Se cambiassi, chi se ne accorgerebbe? Io per {g:ultimo|ultima}, e con la spiegazione già pronta.",
		"Bisognerebbe avere sempre vicino qualcuno che possa dirti «questo non è da te», ed essere creduto.",
		"Se mi guastassi, me ne accorgerei? Ne dubito.",
	},
	["cls.mage.muse.w37.measure.009"] = {
		"In un mago bisogna guardare i segni piccoli: risposte corte, poca pazienza con chi parla piano, un grazie che manca. Le macerie arrivano molto dopo.",
		"Quando un mago si guasta, il primo a sparire è il «per favore».",
	},
	["cls.mage.muse.w37.measure.010"] = {
		"Se mai comincio a spiegare perché era necessario, interrompimi. Senza complimenti.",
		"Fammi una cortesia: il giorno che chiamo qualcuno «una perdita accettabile», toglimi la parola.",
		"Se smetto di ridere di me, dimmelo. Non aspettare il momento buono.",
	},
	["cls.mage.muse.w37.measure.011"] = {
		"L'ho visto una volta in qualcuno che conoscevo appena: rispondeva troppo in fretta, e le mani non posavano mai. Non dissi niente, con molta educazione.",
		"Lo riconosci da un capo all'altro di una sala affollata. Poi paghi ed esci, perché cosa gli diresti?",
		"C'è un mago a cui avrei dovuto parlare. Avrebbe riso. Avrei dovuto farlo lo stesso.",
	},
	["cls.mage.muse.w37.measure.012"] = {
		"Cosa si dice a un mago che si sta spingendo troppo in là? «Vieni a mangiare qualcosa.» Di meglio non mi viene.",
		"Sedersi accanto e chiedere degli stivali. Per rispondere, gli toccherà tornare coi piedi per terra.",
	},
	["cls.mage.muse.w37.measure.013"] = {
		"Ho visto perdersi maghi migliori di me. Migliori, bada: gli scarsi si stancano prima.",
		"Non erano malvagi, i maghi che ho visto perdersi. Avevano da fare.",
	},
	["cls.mage.muse.w37.measure.014"] = {
		"comincia a dire qualcosa a bassa voce, con cura, come a un amico che sta già andando via, e lascia perdere le parole.",
		"prova senza voce una frase difficile, ne cambia la seconda metà e la tiene da parte per un altro giorno.",
	},
	["cls.mage.muse.w37.measure.015"] = {
		"Degli alti elfi si dice che abbiano sete di magia, e lo si dice con un sorrisetto. A me il sorrisetto non riesce.",
		"Gli alti elfi, raccontano i viaggiatori, camminano molto dritti. Lo farei anch'io, con un peso così e gli occhi di tutti addosso.",
	},
	["cls.mage.muse.w37.measure.016"] = {
		"Se i racconti dicono il vero, un popolo intero di maghi trovò la fonte asciutta. Eppure apparecchiavano, e rammendavano i mantelli. Io penso ai mantelli.",
		"Chissà cosa fanno gli alti elfi, nei giorni cattivi. Cuciono, spero. Cucire aiuta.",
	},
	["cls.mage.muse.w37.measure.017"] = {
		"Niente battute sulla sete degli alti elfi. È quella di ogni mago, senza il coperchio.",
		"Gli alti elfi e la loro sete? Chiedimelo dopo un mese senza magia. Allora avrò diritto a un'opinione.",
	},
	["cls.mage.muse.w37.measure.018"] = {
		"Quando mi arrabbio pelo patate. Certe settimane ci mangia tutta la locanda.",
		"Se ho le mani in tasca, lasciami finire di arrabbiarmi.",
		"Conto fino a cento. Poi verifico di aver contato giusto.",
	},
	["cls.mage.muse.w37.measure.019"] = {
		"Un fabbro arrabbiato storce un chiodo. Un fornaio arrabbiato rovina un'infornata. Io devo avere più calma di un fornaio.",
		"C'è chi sbatte una porta, e a cena è tutto perdonato. Io preferisco non scoprire cosa sbatterei.",
		"Con la rabbia addosso lancio benissimo. Non mi fido.",
	},
	["cls.mage.muse.w37.measure.020"] = {
		"apre un pugno, poi l'altro, e aspetta che tornino a essere soltanto mani.",
		"sussurra qualcosa di breve e tagliente, poi lo ripete più piano, e più piano, finché non può far male a nessuno.",
	},
	["cls.mage.muse.w37.measure.021"] = {
		"si fa di una cortesia estrema, come altri si fanno rossi.",
		"si liscia le maniche, due volte, con la cura che si dà a una porta che non deve sbattere.",
		"sorride con molto garbo e non muove un dito. Neanche uno.",
	},
	["cls.mage.muse.w37.measure.022"] = {
		"Tutta questa forza, e non riporta indietro una voce dalla stanza accanto.",
		"Quello che pesa so spostarlo. Quello che manca non pesa niente, e non si muove.",
		"Per il lato freddo di un letto non conosco fiamma che serva.",
	},
	["cls.mage.muse.w37.measure.023"] = {
		"Con un po' di pazienza e una buona luce, un volto si potrebbe copiare. Ma non saprebbe dove sta il sale.",
		"Le cose che si rivogliono sono piccole: una risata, un modo di chiudere il cancello. Nessuno le ha mai misurate abbastanza bene da rifarle.",
	},
	["cls.mage.muse.w37.measure.024"] = {
		"Per il lutto non c'è incantesimo. Però posso restare.",
		"Una perdita non la so aggiustare. Posso portare le sedie.",
		"Se la magia servisse contro il dolore, i maghi sarebbero gente allegra.",
	},
	["cls.mage.muse.w37.measure.025"] = {
		"Ho conosciuto un mago che tenne in caldo per un inverno intero il tè di un amico morto. Un lavoro perfetto. Nessuno ebbe il cuore di dirglielo.",
		"C'era un vedovo che ogni sera accendeva tutti i lumi di casa con una parola, come se il guaio fosse stato il buio.",
	},
	["cls.mage.muse.w37.measure.026"] = {
		"tende un palmo aperto, all'altezza di un'altra mano, e dopo un po' lo abbassa.",
		"dice due o tre parole col tono che si riserva a una sedia vuota, poi si aggiusta il colletto.",
	},
	["cls.mage.muse.w37.measure.027"] = {
		"L'abbastanza è un paesino: te ne accorgi quando l'hai già passato.",
		"Quanto basta? Meno di quanto vorrei.",
		"Il momento buono per smettere è quando andrei ancora avanti volentieri.",
	},
	["cls.mage.muse.w37.measure.028"] = {
		"Basta così. Ecco, l'ho detto, e il tetto non è crollato.",
		"Fin qui e non oltre. Visto? Nessun dramma.",
		"Lasciare lì un avanzo è la misura giusta.",
	},
	["cls.mage.muse.w37.measure.029"] = {
		"passa il taglio della mano nell'aria, come un bottegaio che pareggia la farina nella misura, e il resto lo lascia stare.",
		"tiene due dita a poca distanza, studia lo spazio che c'è in mezzo e lo stringe un altro po'.",
	},
	["cls.mage.muse.w37.measure.030"] = {
		"Fermare un incantesimo a metà è come posare un vassoio pieno su una scala. La forza va tutta dove nessuno la vede.",
		"Finire sono buoni tutti. Finire è in discesa.",
		"Cominciarne dieci, finirne nove. L'esercizio è il decimo.",
	},
	["cls.mage.muse.w37.measure.031"] = {
		"lascia raccogliersi un chiarore tra i palmi, poi lo assottiglia, con grande pazienza, finché non c'è più niente da vedere.",
		"comincia un gesto, lo tiene fermo a metà per un po' e lo ripone incompiuto, come una buona stoffa.",
	},
	["cls.mage.muse.w37.measure.032"] = {
		"La forza? Guarda chi la posa.",
		"Fermarsi a metà costa più che arrivare in fondo, e nessuno applaude.",
	},
	["cls.mage.muse.w37.measure.033"] = {
		"Capita di guardare una rovina e pensare: che controllo magnifico. E solo dopo, che lì dentro c'erano dei letti.",
		"Ci sono campi bruciati che un mago guarda troppo a lungo, per capire come è stato fatto.",
		"Terribile, dico. Poi chiedo come. Che venga in quest'ordine un po' mi consola.",
	},
	["cls.mage.muse.w37.measure.034"] = {
		"Raccontami un disastro e dirò che è orribile. Poi ti chiederò le misure.",
		"I particolari dei disastri risparmiameli. Finirebbero per piacermi.",
	},
	["cls.mage.muse.w37.measure.035"] = {
		"Potrei farlo con la magia? Sì. È la domanda meno interessante, e arriva sempre per prima.",
		"Il «posso» arriva di corsa. Il «serve» viene a piedi. Aspettare quello che viene a piedi.",
	},
	["cls.mage.muse.w37.measure.036"] = {
		"«Perché posso» è una risposta da ragazzini. A un giudice non la darei.",
		"Potere, posso. Servire, non serve. Passiamo oltre.",
		"Se il motivo migliore è «perché posso», vado a sedermi.",
	},
	["cls.mage.muse.w37.measure.037"] = {
		"Metti un muro storto. Gli serve un muratore, non io. Posso passare oltre, e lui continuerà a fare il muro.",
		"Di quasi tutto quello che potrei fare non c'è bisogno. È un paese vasto, e io cerco di abitare in quello piccolo accanto.",
	},
	["cls.mage.muse.w37.measure.038"] = {
		"pensa a tutto ciò che la magia potrebbe sistemare, e si occupa di un filo tirato sul polsino.",
		"guarda qualcosa di lontano e difficile da raggiungere, e lo lascia lontano.",
		"comincia ad affrettarsi, sembra chiedersi perché, e un perché non lo trova.",
	},
	["cls.mage.muse.w37.measure.039"] = {
		"Togli la magia, e chi resta? Mi piacerebbe conoscere quella persona prima che diventi necessario.",
		"Metti che un giorno la magia non venisse, e basta. Cosa me ne farei dei pomeriggi, e dell'opinione che ho di me?",
		"Senza magia so ancora aspettare, ascoltare e reggere un tavolo da una parte. È già qualcosa.",
	},
	["cls.mage.muse.w37.measure.040"] = {
		"Senza la magia mi toccherebbe imparare i nomi delle persone.",
		"Senza magia mi servirebbe un passatempo. Con la magia me ne servono due.",
		"Niente magia? Cuocerei le uova con una lentezza spaventosa.",
	},
	["cls.mage.muse.w37.measure.041"] = {
		"dice a bassa voce il proprio nome, senza titoli, come si riprova un vecchio cappotto.",
		"fa una piccola cosa a mano, la fa male, e ne sembra stranamente {g:contento|contenta}.",
	},
	["cls.mage.muse.w37.measure.042"] = {
		"Invidio chi posa la testa e non c'è più. La mia testa ha sempre un'ultima prova da fare.",
		"C'è chi dorme come un sasso in uno stagno. Io resto lì a mettere in ordine i cerchi nell'acqua.",
		"A letto. No, a letto non si fanno prove, nemmeno a mente.",
	},
	["cls.mage.muse.w37.measure.043"] = {
		"La prima bugia è piccola: solo per vedere se funziona come prima.",
		"Attenzione al «solo per questa volta». Nessuno l'ha mai detto una volta sola.",
		"«Mi sto solo esercitando.» È incredibile quanta roba ci sta, in quella frase.",
	},
	["cls.mage.muse.w37.measure.044"] = {
		"Lancio solo per tenermi in esercizio. Per cosa? Non facciamo i pignoli.",
		"La magia è ricerca. Tutto è ricerca, se aggrotti la fronte.",
	},
	["cls.mage.muse.w37.measure.045"] = {
		"discute in silenzio per conto suo, trova un ottimo argomento e sembra seccarsi di averlo sentito.",
		"dice «solo», si sente, e non va oltre.",
	},
	["cls.mage.muse.w37.measure.046"] = {
		"Ci sono tre cose che ho fatto con la magia e che nessuno nominerà mai davanti a me. Le nomino io, una volta l'anno, e poi lavo i piatti.",
		"Quel che è fatto è fatto. Ho riparato il riparabile.",
	},
	["cls.mage.muse.w37.measure.047"] = {
		"Se hai passato il segno, torna. Niente prediche, niente multe. C'è una sedia.",
		"Chiunque lanci incantesimi ha una cosa che vorrebbe non aver fatto. Siediti. Sei in numerosa compagnia.",
		"A te perdonerei prima della fine della frase. Con me ci metto di più.",
	},
	["cls.mage.muse.w37.measure.048"] = {
		"Pane, una panca asciutta, qualcuno che racconta male una storia lunga. Nessun incantesimo migliorerebbe la cosa, e un po' ci ho pensato.",
		"La mia idea di buona giornata: niente di rotto, niente di sfolgorante, una cinghia riparata come si deve.",
		"Un giorno qualunque. Per averne altri cento ci metterei la firma.",
	},
	["cls.mage.muse.w37.measure.049"] = {
		"passa il pollice su una cucitura, la trova solida, e per una volta sembra che il mondo possa restare com'è.",
		"si guarda intorno, trova parecchie cose da migliorare, e non ne migliora nessuna.",
		"lascia stare ciò che va già bene, e si vede che gli costa.",
	},
	["cls.mage.muse.w37.measure.050"] = {
		"La cosa migliore da fare in una settimana libera? Niente, ma con scrupolo.",
		"Una giornata normale, grazie. La più normale che avete.",
	},
	["cls.mage.muse.w37.measure.051"] = {
		"Della mia calligrafia mi vanto volentieri. Non ha mai fatto male a nessuno.",
		"Lasciami la vanità di una cosa piccola: faccio nodi stupendi.",
		"Piego le coperte a meraviglia. Chiedi in giro.",
	},
	["cls.mage.muse.w37.measure.052"] = {
		"Fare bene dove non si vede: l'interno di un orlo, il fondo di un cassetto. Quel tipo di orgoglio non ha mai dato fuoco a niente.",
		"C'è un orgoglio che vuole spettatori, e uno a cui basta un coperchio che chiude bene. Io cerco di far crescere il secondo.",
	},
	["cls.mage.muse.w37.measure.053"] = {
		"esamina un nodo ben fatto sulla borsa e gli concede un breve inchino privato.",
		"infila una cinghia nella fibbia, dritta come un fuso, e si guarda intorno, casomai qualcuno volesse ammirarla.",
	},
	["cls.mage.muse.w37.measure.054"] = {
		"Ci vuole coraggio per essere, a tavola, chi non ha fatto niente di notevole, e dirlo, e passare il pane.",
		"Le grandi imprese tengono la gente lontana, dove non può guardarti bene. Vorrei avere il coraggio dell'altra cosa.",
	},
	["cls.mage.muse.w37.measure.055"] = {
		"Ho intenzione di non farmi notare in nessun modo. Augurami buona fortuna.",
		"In ogni folla ci vuole una persona normale. Eccomi.",
		"Qui niente da vedere. Mi è costato parecchio.",
	},
	["cls.mage.muse.w37.measure.056"] = {
		"I traghettatori, ho sentito dire, vanno fieri delle traversate che nessuno ricorda. Mi piacerebbe lanciare incantesimi così.",
		"Su una traversata noiosa nessuno scrive canzoni. Il traghettatore torna asciutto, e i passeggeri pure. Vorrei una magia di quel genere.",
	},
	["cls.mage.muse.w37.proof.001"] = {
		"Quarantuno passi all'andata, trentotto al ritorno. Uno dei due aveva fretta, ed ero io tutte e due le volte.",
		"Lo stesso tratto, percorso due volte, dà due numeri. Più dei numeri, mi incuriosisce quello che ci passa in mezzo.",
		"I passi mentono. I miei, in discesa.",
	},
	["cls.mage.muse.w37.proof.002"] = {
		"Una corda lunga, un nodo a ogni braccio, due persone che si fidano l'una dell'altra perché resti tesa: quasi tutto ciò che si sa delle distanze è cominciato così.",
		"Qualcuno ha percorso una costa intera, contando, perché uno sconosciuto potesse tenerla fra le mani. Penso spesso a quei piedi.",
	},
	["cls.mage.muse.w37.proof.003"] = {
		"Non aggiustare la bilancia. Dimmi di quanto sbaglia e lasciala in pace.",
		"Da che parte pende, e di quanto? Ecco. Adesso è una bilancia utile.",
		"Sbaglia di quanto?",
	},
	["cls.mage.muse.w37.proof.004"] = {
		"si inclina di un niente a sinistra, aspetta un verdetto tutto suo, e si raddrizza.",
		"sposta una cinghia di un dito a sinistra, aspetta, e la riporta indietro di mezzo.",
	},
	["cls.mage.muse.w37.proof.005"] = {
		"Di' con calma «un candeliere d'argento»: è un secondo. Se lo dici con stizza, ne perdi un quinto.",
		"Chi ha paura conta in fretta. Conta più piano di quanto ti sembri giusto.",
		"I miei secondi sono ottimi. Sono quelli degli altri che vanno a spasso.",
	},
	["cls.mage.muse.w37.proof.006"] = {
		"Tra l'ultima parola di un incantesimo e l'effetto c'è un intervallo. Ho provato a misurarlo. Quando non ci bado è più corto.",
		"Quanto aspetta un incantesimo prima di accadere? Meno di un batter d'occhio, più di niente. Pagherei bene per una risposta più fine.",
	},
	["cls.mage.muse.w37.proof.007"] = {
		"Bella regola. E dove smette?",
		"Mostrami la regola, poi il punto in cui si rompe. Se non conosci il punto, non conosci la regola.",
		"Sempre? Anche a testa in giù?",
	},
	["cls.mage.muse.w37.proof.008"] = {
		"Sì, era ovvio. Adesso è ovvio e controllato.",
		"Lo sapevano già tutti? Magnifico. E come?",
		"Ho faticato un po' a dimostrare che la scorciatoia accorcia. Di nove passi, se ti interessa.",
	},
	["cls.mage.muse.w37.proof.009"] = {
		"segna con piccoli cenni soddisfatti i passaggi di un ragionamento, e al quarto si ferma di botto.",
		"discute sottovoce una questione, prendendo con uguale foga tutte e due le parti, e a quanto pare perde.",
	},
	["cls.mage.muse.w37.proof.010"] = {
		"Ho sbagliato, e ci tengo a far sapere che ho sbagliato con grande cura.",
		"Le mie ragioni erano ottime. Sono i fatti che mi hanno tradito.",
		"Torto, sì. Sciatteria, mai.",
	},
	["cls.mage.muse.w37.proof.011"] = {
		"Un errore ha una misura e una direzione. Quasi tutti si fermano alle scuse.",
		"Troppo o troppo poco? Prima dimmi quello. A dispiacerti pensi dopo.",
		"Sbagliato da che parte? Comincia da lì.",
	},
	["cls.mage.muse.w37.proof.012"] = {
		"Splendido. Adesso rifallo, e non migliorare niente.",
		"Un momento. Con che piede ho cominciato? Potrebbe contare.",
		"Come prima, per favore, ma senza applausi.",
	},
	["cls.mage.muse.w37.proof.013"] = {
		"Sabbia in una coppa bucata, una candela segnata con un chiodo, una tinozza che perde. Il tempo l'ha sempre misurato qualcosa che gocciolava.",
		"Quanto contiene un vaso storto? Riempilo di sabbia e versala in uno dritto. È un trucco che amo oltre ogni ragione.",
		"Premi della cera fra due cose e vedrai dove si toccano davvero. Meno di quel che dicono, in genere.",
	},
	["cls.mage.muse.w37.proof.014"] = {
		"versa un bel niente da una mano a coppa nell'altra, lentamente, guardando dove arriverebbe il livello.",
		"mette il palmo a coppa, stima quanta sabbia ci starebbe, prova con l'altro, e ottiene due risposte.",
	},
	["cls.mage.muse.w37.proof.015"] = {
		"A destra? Guardando da che parte?",
		"Chi è mancino esegue al contrario tutte le istruzioni del mondo, e non presenta mai il conto.",
		"La tua sinistra o la mia?",
	},
	["cls.mage.muse.w37.proof.016"] = {
		"Sei angoli, e l'ultima linea manca la prima di un capello. L'errore era al secondo angolo, e ha aspettato la fine per dirmelo.",
		"Una figura che non si chiude dice la verità su qualche angolo di cui andavo {g:fiero|fiera}.",
	},
	["cls.mage.muse.w37.proof.017"] = {
		"L'ultima linea arriva sul primo punto, e non avanza niente. Poche cose nella vita finiscono così.",
		"Quando una figura finalmente si chiude, la fine sull'inizio, c'è dentro un silenzio per cui attraverserei un regno.",
		"Ecco. Si chiude.",
	},
	["cls.mage.muse.w37.proof.018"] = {
		"borbotta una fila di numeri, ognuno il doppio del precedente, e si arrende da qualche parte oltre i sedicimila.",
		"mormora una sottrazione, non è d'accordo col risultato, e prova a prenderla dall'altro capo.",
	},
	["cls.mage.muse.w37.proof.019"] = {
		"Perché il cerchione di una ruota fa più strada del mozzo, se la ruota è una? Non posso chiederlo a nessuno. Mi darebbero una pacca sul braccio.",
		"La domanda è così semplice che continuo a girarci attorno, cercando il motivo per cui nessuno la fa.",
		"Sono le domande piccole quelle che non hanno mai nessuno accanto.",
	},
	["cls.mage.muse.w37.proof.020"] = {
		"Un bambino chiede perché le cose cadono, e gli dicono di mangiare. Penso a tutte quelle belle domande rimaste nel piatto.",
		"Perché una cosa resta la stessa da un momento all'altro? Questa domanda la porto con me come altri portano un medaglione.",
	},
	["cls.mage.muse.w37.proof.021"] = {
		"Undici! Niente, niente. Una vecchia faccenda.",
		"Ah, ecco come funziona. No, non c'entra quello che hai detto.",
	},
	["cls.mage.muse.w37.proof.022"] = {
		"dice «oh» pianissimo, a qualcosa che a quanto pare si è risolto molto lontano da qui.",
		"si fa immobile, poi sorride a poco a poco, come chi ritrova in un conto i due soldi che mancavano.",
	},
	["cls.mage.muse.w37.proof.023"] = {
		"Troppo pulito. Qualcuno ci ha messo in ordine, e temo di essere {g:stato|stata} io.",
		"Combacia alla perfezione? Allora voglio vedere se si muove.",
		"I numeri tondi mi innervosiscono.",
	},
	["cls.mage.muse.w37.proof.024"] = {
		"comincia a sorridere di una sua conclusione, smette, e la ripercorre da capo con la faccia sospettosa.",
		"segue con gusto un pensiero fino in fondo, poi ci guarda dietro per scoprire che cosa l'abbia reso così facile.",
	},
	["cls.mage.muse.w37.proof.025"] = {
		"Indovina il peso prima di alzarlo. Dai, è gratis.",
		"Una ventina, più o meno. È del meno che vorrei parlare.",
		"«Parecchi» non è un numero.",
	},
	["cls.mage.muse.w37.proof.026"] = {
		"Quanti passi toccano a ciascuno? Ho fatto il calcolo, a grandi linee. È un numero grande, e finisce. Guardo bene dove metto i miei.",
		"Tutti i conti che conosco, prima o poi, si fermano. I più grandi ci mettono solo di più a dirlo.",
	},
	["cls.mage.muse.w37.proof.027"] = {
		"In ogni scala c'è un gradino più basso degli altri. Il piede lo trova prima di me.",
		"Basta una mattonella messa al contrario, e il pavimento non lo vedo più.",
		"Undici paletti dove dovrebbero essercene dodici, e al dodicesimo penso per giorni.",
	},
	["cls.mage.muse.w37.proof.028"] = {
		"Un favo, il fango secco che si spacca, un pavimento di mattonelle: le stesse poche forme tornano in posti che non si sono mai incontrati. Quando me ne accorgo, abbasso la voce.",
		"Taglia una mela per traverso e dentro c'è una stella a cinque punte. Nessuno ce l'ha messa per farsi guardare.",
	},
	["cls.mage.muse.w37.proof.029"] = {
		"misura con pollice e mignolo lo spazio fra due bottoni, poi fra i due seguenti, e così via fino al colletto.",
		"conta i punti lungo un polsino, ne perde uno alla cucitura, e torna a cercarlo.",
	},
	["cls.mage.muse.w37.proof.030"] = {
		"Uno su diecimila sembra poco, finché non chiedi come si chiamava quell'uno.",
		"Io non dico «mai». Dico che non l'ho visto, e da quella parte lascio un lume acceso.",
		"Anche la cosa più rara ha una porta da cui entra.",
	},
	["cls.mage.muse.w37.proof.031"] = {
		"Uno specchio scambia destra e sinistra, ma lascia stare il sopra e il sotto. La spiegazione la so, e continua a sembrarmi una scusa.",
		"Metti due specchi uno di fronte all'altro e non finiscono più, ogni volta un po' più verdi. È quel verde che non mi dà pace.",
	},
	["cls.mage.muse.w37.proof.032"] = {
		"piega un dito finché resta solo un forellino, ci guarda attraverso, e pare che il mondo, così nitido, sia una bella sorpresa.",
		"strizza un occhio e guarda nella fessura tra indice e pollice, poi la allarga di un capello, poi di un altro.",
	},
	["cls.mage.muse.w37.proof.033"] = {
		"Smontare un giocattolo a molla è facile. La molla aspetta che tu ti senta al sicuro.",
		"È avanzato un pezzo, e va meglio di prima. Cerco di rispettare la cosa.",
		"Prima regola quando si apre qualcosa: ricordarsi da che parte guardava la molla.",
	},
	["cls.mage.muse.w37.proof.034"] = {
		"Un colpetto a sinistra e funziona. A destra, no. Fornai, fabbri e maghi hanno tutti qualcosa del genere, e tutti abbassano la voce per dirtelo.",
		"In parecchi incantesimi c'è una parola che, per quanto se ne sa, non fa niente. Toglila, e tutto il resto mette il broncio.",
		"Funziona. Che nessuno lo tocchi.",
	},
	["cls.mage.muse.w37.proof.035"] = {
		"Come fa una parola a muovere una cosa? So quale parola, quanto forte, quanto lunga. Il «come» non l'ho mai trovato, e ancora mi incanta.",
		"La gente si appoggia con tutto il peso a cose che nessuno ha mai spiegato. Anch'io, ogni volta che alzo una mano per lanciare un incantesimo.",
	},
	["cls.mage.muse.w37.proof.036"] = {
		"Quello che so starebbe in una scatola piccola. Mi fido soprattutto delle pareti: le ho toccate tutte e quattro.",
		"Dire «non lo so» senza vergogna è come aprire un'imposta. Il buio resta fuori, ma almeno ne vedo la forma.",
	},
	["cls.mage.muse.w37.proof.037"] = {
		"Prima ho detto il contrario, e con la stessa sicurezza. Vale l'ultima versione.",
		"Ritiro tutto. Ad alta voce, così vale.",
		"Hai ragione. Dammi un momento: su quella ci avevo appoggiato un bel po' di altre opinioni.",
	},
	["cls.mage.muse.w37.proof.038"] = {
		"attacca una frase con grande sicurezza, rallenta a metà, e la consegna come domanda.",
		"scuote la testa con decisione, poi con meno decisione, e trasforma l'ultima scossa in un sì.",
	},
	["cls.mage.muse.w37.pull.001"] = {
		"La prima volta tremano tutte e due le ginocchia. La seconda, una. È la terza che terrei d'occhio.",
		"La seconda volta è più facile. È questo che non mi piace.",
		"Pericoloso è il secondo lancio. Al primo c'è ancora lo spavento a tenerti per la giacca.",
	},
	["cls.mage.muse.w37.pull.002"] = {
		"Difficile, facile, automatico. Io cerco di fermarmi a facile.",
		"Prima è fatica, poi è mestiere, poi non te ne accorgi. Lì comincio a preoccuparmi.",
		"Quello che faccio senza pensarci è proprio ciò a cui dovrei pensare.",
	},
	["cls.mage.muse.w37.pull.003"] = {
		"si raddrizza un polsino con la sola volontà, se ne accorge, lo rimette storto e lo sistema con due dita.",
		"lascia cadere un bottone, sta per richiamarlo con una parola, e si china a prenderlo con un grugnito.",
	},
	["cls.mage.muse.w37.pull.004"] = {
		"I bottoni li allaccio con le dita. Non ridere: certi giorni è una scelta.",
		"I lacci me li annodo da me, un'asola per volta. È una questione di principio.",
		"Sì, potrei. Ma prendo la scala a pioli.",
	},
	["cls.mage.muse.w37.pull.005"] = {
		"Quando una tazza cade dal tavolo, vorrei sapere chi si muove per primo: il braccio o quell'altra cosa.",
		"Basta che sbatta un'imposta, e una parte di me è già partita a chiuderla quando alle gambe non è ancora arrivata la notizia.",
	},
	["cls.mage.muse.w37.pull.006"] = {
		"Un secchio portato dalla pompa pesa quello che pesa. Mi fa bene ricordarmelo.",
		"La via lunga, se non altro, chiede il parere delle braccia.",
		"Certe cose le sollevo solo per ricordarmi che pesano.",
	},
	["cls.mage.muse.w37.pull.007"] = {
		"Un giorno su sette senza lanciare niente. A metà giornata so di preciso quante porte apre una persona.",
		"Ogni settimana tengo un giorno vuoto di incantesimi. È lunghissimo, e lo tengo per questo.",
		"Un giorno senza magia. Poi due. È il terzo quello in salita.",
	},
	["cls.mage.muse.w37.pull.008"] = {
		"Quanto ho resistito, al massimo, senza un incantesimo? Te lo so dire all'ora. Ed è questo che non mi piace.",
		"Una settimana senza magia? Chiedi se contava i giorni.",
	},
	["cls.mage.muse.w37.pull.009"] = {
		"incrocia le braccia e le tiene incrociate, come una persona a metà di una promessa.",
		"preme un palmo contro l'altro e li tiene lì finché ciò che voleva cominciare non si rassegna.",
	},
	["cls.mage.muse.w37.pull.010"] = {
		"Dopo un grande incantesimo il mondo torna un po' più piccolo: un tavolo, uno stivale, una voce che chiede qualcosa.",
		"Dopo, le cose sono soltanto cose. Una sedia è una sedia, e devo imparare a farmela bastare.",
	},
	["cls.mage.muse.w37.pull.011"] = {
		"Dopo un grande incantesimo i colori non sbiadiscono davvero. Faccio la prova con qualcosa di rosso: il rosso è a posto, quello spento è il mio sguardo.",
		"Che poco sapore ha la cena, dopo qualcosa di enorme, e che torto si fa a chi ha cucinato.",
		"Dopo è tutto spento. Poi, un giorno, torna il sale.",
	},
	["cls.mage.muse.w37.pull.012"] = {
		"tace come una campana dopo i rintocchi, in attesa di tornare soltanto bronzo.",
		"si guarda intorno con un certo stupore, come se il mondo fosse stato rimesso al suo posto di una misura più piccolo.",
	},
	["cls.mage.muse.w37.pull.013"] = {
		"A volte, nel mezzo di un incantesimo, scopro che sto sorridendo. Preferirei scoprire un errore.",
		"Controllare la faccia. Se sorride prima che l'incantesimo sia finito, c'è da preoccuparsi.",
		"Chi ha dato alla mia bocca il permesso di divertirsi, mentre lancio?",
	},
	["cls.mage.muse.w37.pull.014"] = {
		"Se mi piace la magia? Sì. Se dicessi di no, mi fiderei meno di me.",
		"Chiedi a un mago se gli piace. Da chi risponde «non particolarmente», stai alla larga.",
		"Certo che lanciare mi piace. Per questo vado piano.",
	},
	["cls.mage.muse.w37.pull.015"] = {
		"I dolci vanno tenuti sullo scaffale alto, consigliano. Io allo scaffale alto ci arrivo da qualunque punto della casa.",
		"Mettila dove non ci arrivi. E dove sarebbe?",
	},
	["cls.mage.muse.w37.pull.016"] = {
		"La magia mi piace come il burro piace a un pasticcere. Per mestiere. Quasi sempre.",
		"La magia? Mi piace con moderazione. E smetti di sorridere.",
	},
	["cls.mage.muse.w37.pull.017"] = {
		"si sorprende a sorridere di qualcosa che nessun altro potrebbe vedere, e mette via il sorriso come una lettera arrivata all'indirizzo sbagliato.",
		"lascia che lo sguardo vada lontano e si accenda, poi lo riporta a casa, con qualche sforzo, sulla prima cosa comune che trova.",
	},
	["cls.mage.muse.w37.pull.018"] = {
		"Quando una cosa la fai bene, nessuno ti chiede se andava fatta. Ogni tanto vorrei che me lo chiedessero.",
		"La bravura è un ottimo avvocato. Io perdo sempre.",
	},
	["cls.mage.muse.w37.pull.019"] = {
		"La cosa peggiore che ho visto fare con la magia era fatta benissimo. La gente applaudì prima di capire.",
		"Ho visto un mago brillante rovinare un podere, e ogni gesto era esatto. Ricordo quanto era esatto, e il contadino col cappello in mano.",
	},
	["cls.mage.muse.w37.pull.020"] = {
		"Che dono, dicono. Ce l'ha anche il fiume, quando esce dagli argini.",
		"Che io sia capace dimostra che sono capace. La dimostrazione finisce qui.",
		"Il talento ti fa arrivare prima. Dove, non se lo chiede mai.",
	},
	["cls.mage.muse.w37.shelf.001"] = {
		"Più una lettera aspetta, più bella dev'essere la risposta, e così aspetta. È un debito che cresce da solo.",
		"Scusa il ritardo. Le lettere che devo cominciano tutte così, e qualcuna non è mai andata oltre.",
	},
	["cls.mage.muse.w37.shelf.002"] = {
		"Forse la lettera si è persa per strada. È una spiegazione generosa, e ormai l'ho prestata a quattro lettere.",
		"Il silenzio non è un no. Nei giorni buoni ne ho la certezza.",
	},
	["cls.mage.muse.w37.shelf.003"] = {
		"compone una lettera a mezza voce, arriva al saluto iniziale e lo cambia tre volte.",
		"mormora la fine di una lettera, cari saluti, e poi, più piano, toglie il cari.",
	},
	["cls.mage.muse.w37.shelf.004"] = {
		"Se un tavolo balla, la colpa è del pavimento. Nove volte su dieci ho ragione, e nessuno mi ringrazia.",
		"Dagli un quarto di giro e riprova. Vale per i tavoli e per certe discussioni.",
	},
	["cls.mage.muse.w37.shelf.005"] = {
		"Accorci una gamba del tavolo, poi quella dopo, poi ancora la prima. So come va a finire: con un tavolo bassissimo.",
		"A un tavolo che balla non riesco a stare. Cioè, ci sto. Ma non sento più una parola.",
	},
	["cls.mage.muse.w37.shelf.006"] = {
		"In ogni cassetto di cucina c'è una chiave che non apre niente. Chiedi che cos'è, e la gente abbassa la voce.",
		"Le chiavi sopravvivono alle porte. Mi fa più tristezza di tante rovine.",
	},
	["cls.mage.muse.w37.shelf.007"] = {
		"si tasta una tasca, poi l'altra, poi la prima più piano, come si cercano le chiavi.",
		"gira la mano come per chiudere una porta a chiave, esita, e prova una maniglia che non c'è.",
	},
	["cls.mage.muse.w37.shelf.008"] = {
		"La serratura la controllo due volte. La terza è per far compagnia alle altre.",
		"Avrò chiuso a chiave? Chiuso cosa, poi?",
	},
	["cls.mage.muse.w37.shelf.009"] = {
		"Tappi di sughero. Quarantuno, ognuno con la data. Del vino non saprei dirti nulla. Di chi sedeva a tavola, tutto.",
		"Una fila di tappi su una mensola è un diario per chi preferisce non scrivere.",
	},
	["cls.mage.muse.w37.shelf.010"] = {
		"Una pietra con due strisce è una pietra. Una con tre viene via con me.",
		"Se pendo a sinistra, sono i sassi.",
		"Perché proprio a strisce? Guardane una per un po', e poi me lo richiedi.",
	},
	["cls.mage.muse.w37.shelf.011"] = {
		"Ogni striscia in una pietra è stata per un po' la cima del mondo, con la luce addosso.",
		"Grigio, bianco, grigio. Quella riga bianca e sottile ha richiesto più tempo di tutti i regni messi insieme.",
	},
	["cls.mage.muse.w37.shelf.012"] = {
		"Colleziono mappe sbagliate. Qualcuno ci ha disegnato un lago con tanta sicurezza che mi dispiace per il lago.",
		"La mappa che preferisco ha un'isola proprio dove il cartografo ha appoggiato la tazza.",
	},
	["cls.mage.muse.w37.shelf.013"] = {
		"pesca un bottone da una tasca, se lo porta all'occhio e ispeziona il mondo attraverso i buchi.",
		"mette in ordine tre bottoni sul palmo, prima per grandezza, poi per colore, poi secondo una regola tutta sua.",
	},
	["cls.mage.muse.w37.shelf.014"] = {
		"Colla, una corda ben stretta, e un giorno intero senza sedersi. Una sedia riparata chiede pochissimo, ed è la parte difficile.",
		"La gamba riparata durerà più delle altre tre. Me lo tengo per i giorni storti.",
	},
	["cls.mage.muse.w37.shelf.015"] = {
		"È avanzato un piolo e la sedia regge. Non mi piace. Non mi piace per niente.",
		"Se la sedia l'ho riparata io, siediti su un'altra.",
		"Scricchiola solo quando ci si siede. Per il resto è perfetta.",
	},
	["cls.mage.muse.w37.shelf.016"] = {
		"Una porta dovrebbe far capire da che parte si apre. Non le chiedo altro.",
		"Sul cartello c'era scritto tirare. Ho spinto. Il mio ragionamento era solido.",
		"Spingere, tirare, poi leggere il cartello.",
	},
	["cls.mage.muse.w37.shelf.017"] = {
		"Quattordici gradini a salire, tredici a scendere. Li ho contati nei due sensi, e con quella scala non riesco a fare pace.",
		"Conto i gradini. Non lo decido io. In cima c'è un numero che mi aspetta, e ignorarlo sarebbe scortese.",
		"L'ultimo gradino, quello che non c'è: il ginocchio non si fida mai del conto.",
	},
	["cls.mage.muse.w37.shelf.018"] = {
		"Un quarto d'ora. Se sforo, mi sveglio nella settimana sbagliata.",
		"È un pisolino finché non vengono a cercarti. Dopo diventa un'assenza.",
		"Dormire? No. Pensavo a palpebre chiuse.",
	},
	["cls.mage.muse.w37.shelf.019"] = {
		"Il sonno migliore ti prende a metà di una frase, con qualcuno che continua a parlare piano nella stanza accanto.",
		"In dormiveglia su una sedia, mentre qualcun altro mette via i piatti. Darei parecchio per quel rumore.",
	},
	["cls.mage.muse.w37.shelf.020"] = {
		"Con nove persone davanti, finisco per calcolare il momento esatto del mio turno. Non è mai una buona notizia.",
		"Le sale d'attesa hanno tutte la stessa pianta malata, la stessa panca dura e lo stesso signore che c'era prima di te.",
		"In fila faccio i conti. O quello, o parlare.",
	},
	["cls.mage.muse.w37.shelf.021"] = {
		"Prego, prima tu. Davvero, sto ancora provando la domanda.",
		"Nella fila lenta si chiacchiera meglio. È la mia teoria, e ci sto sempre dentro.",
	},
	["cls.mage.muse.w37.shelf.022"] = {
		"intreccia le mani e fa girare i pollici, nove volte in un senso, nove nell'altro.",
		"congiunge le mani e guarda nel vuoto, come se stessero per chiamare un nome.",
	},
	["cls.mage.muse.w37.shelf.023"] = {
		"Chi alloggia di sopra, in qualunque locanda, possiede un solo stivale pesante e sta cercando l'altro.",
		"Il vicino che martella si sopporta. A toglierti la pace è quello che dà sette colpi e si ferma.",
		"Tonfo, strascico, tonfo. Per esclusione: un armadio, oppure un ballo molto lento.",
	},
	["cls.mage.muse.w37.shelf.024"] = {
		"I rumori di un vicino li impari quando smettono. La tosse, il bollitore, il terzo gradino.",
		"Qualcuno che canticchia dietro una parete sottile, con la certezza che nessuno senta. Non ho mai bussato.",
	},
	["cls.mage.muse.w37.shelf.025"] = {
		"Due stanze, una finestra sopra l'acquaio, un gancio per il mantello. L'ho arredata con tanta cura che mi dispiace non abitarci.",
		"C'è una casa che non avrò mai. So dove cade la luce sul pavimento, e quale asse scricchiola.",
		"Una casa piccola, con una mensola all'altezza giusta. Non è un gran desiderio. Me lo porto dietro da un pezzo.",
	},
	["cls.mage.muse.w37.shelf.026"] = {
		"Un giorno, una porta di casa da dipingere come voglio. Verde. No. Dammi tempo.",
		"Se mai costruirò una casa, i gradini saranno tutti alti uguale. È incredibile quanto sia raro.",
	},
	["cls.mage.muse.w37.shelf.027"] = {
		"Un mese libero. Prima settimana: riparare roba. Seconda: l'orto. Terza: pentirsi dell'orto. Quarta: bagagli in anticipo, con sollievo.",
		"Trenta giorni liberi, dici. Al terzo avrei un elenco, al quinto l'elenco degli elenchi.",
	},
	["cls.mage.muse.w37.shelf.028"] = {
		"Il piatto scheggiato resta. È caduto di mano a qualcuno per il gran ridere. La battuta l'ho persa, la risata no.",
		"La scheggiatura la giro sempre dalla mia parte. Agli ospiti il lato intero.",
	},
	["cls.mage.muse.w37.shelf.029"] = {
		"I vecchi smettono di fingere che le cose piacciano. Io mi sto già esercitando.",
		"Passata una certa età, una sedia si giudica da come ci si rialza.",
	},
	["cls.mage.muse.w37.shelf.030"] = {
		"Le vecchie coppie si completano i gesti a vicenda. Uno va a prendere il sale, e il coperchio è già alzato.",
		"Certe mani vecchie sbucciano una mela in un solo nastro, senza guardare. So quanto costa. E nessuno le chiama maestre.",
	},
	["cls.mage.muse.w37.shelf.031"] = {
		"si guarda a lungo il dorso delle mani, come si legge una vecchia mappa.",
		"segue col pollice una linea del palmo, da un capo all'altro, poi ci chiude sopra la mano.",
	},
	["cls.mage.muse.w37.shelf.032"] = {
		"Certi giorni non hanno dentro niente, e dopo sono proprio quelli che rivorrei.",
		"Nessuna scoperta, nessuna riparazione, niente fumo. Una buona giornata, che nessuno metterà mai per iscritto.",
		"Lascia passare un giorno senza contarlo.",
	},
	["cls.mage.muse.w37.shelf.033"] = {
		"Avevo in programma di non fare niente. È saltato tutto.",
		"Impegni? Nessuno. Ma non dirlo in giro.",
	},
	["cls.mage.muse.w37.shelf.034"] = {
		"Stivali tolti, lettera spedita, bollitore sul fuoco. Per un quarto d'ora non c'è domanda di cui mi serva la risposta.",
		"La contentezza fa pochissimo rumore. Mi è capitato di scambiarla per noia, e di alzarmi, e di andarmene.",
		"Basta così, per ora. Che strana parola, basta.",
	},
	["cls.mage.muse.w37.shelf.035"] = {
		"Certe persone non occupano spazio finché ci sono. Poi se ne vanno, e riempiono la casa.",
		"Avevo messo da parte una storia buffa per qualcuno, poi mi è tornato in mente. La storia è rimasta a me.",
	},
	["cls.mage.muse.w37.shelf.036"] = {
		"si volta come per dire una battuta a qualcuno, e la battuta se la tiene.",
		"sorride per qualcosa di finito da tempo, e si liscia un polsino finché il sorriso non passa.",
	},
	["cls.mage.muse.w37.shelf.037"] = {
		"resta in silenzio per un po', le mani aperte e molli, senza niente dentro e senza cercare niente.",
		"chiude gli occhi, e la ruga sottile che il pensiero lascia sulla fronte si spiana da sola.",
	},
	["cls.mage.muse.w37.sleeve.001"] = {
		"lascia andare un bottone, che resta lì sospeso un momento prima di ricordarsi di cadere.",
		"scuote una manica, e le pieghe se ne vanno tutte insieme, come gente congedata.",
	},
	["cls.mage.muse.w37.sleeve.002"] = {
		"posa due dita su un polsino, e tutti i fili scuciti si voltano dalla stessa parte.",
		"liscia una manica, e il pelo della stoffa continua a muoversi quando la mano si è già fermata.",
	},
	["cls.mage.muse.w37.sleeve.003"] = {
		"dice una parola a voce bassissima, e le maniche si gonfiano piano, come se qualcuno ci si fosse infilato dentro.",
		"dà un colpetto a un polsino, e il rumore arriva un po' più tardi del dovuto.",
	},
	["cls.mage.muse.w37.sleeve.004"] = {
		"Una tasca è un esperimento che nessuno sorveglia. Mettici uno spago e una crosta, aspetta un mese, e ne esce una cosa nuova.",
		"In fondo a ogni tasca c'è una polverina scura. Io l'ho assaggiata. Tu non farlo.",
		"Le tasche sono a strati. La lanugine in cima è recente.",
	},
	["cls.mage.muse.w37.sleeve.005"] = {
		"rovescia una tasca, esamina la lanugine nella cucitura e la divide per colore.",
		"infila la mano in tasca per una cosa, ne tira fuori altre due e le rimette dentro.",
		"si tasta quattro tasche in ordine, poi torna alla prima, nel caso avesse cambiato idea.",
	},
	["cls.mage.muse.w37.sleeve.006"] = {
		"Sbagli la prima asola, e tutte le altre vengono di conseguenza. Ho visto intere carriere così.",
		"Un bottone fuori posto. Tutta la fila l'ha seguito con fiducia.",
		"Mi abbottono dal basso in alto. Se c'è un errore, preferisco che venga a galla vicino alla faccia.",
	},
	["cls.mage.muse.w37.sleeve.007"] = {
		"trova un bottone nell'asola sbagliata, disfa tutta la fila e rifà lo stesso errore partendo dall'altro capo.",
		"gira appena un bottone allentato, poi lo rigira, per capire quanto gli resta.",
	},
	["cls.mage.muse.w37.sleeve.008"] = {
		"Mai fidarsi di un mago col cappello nuovo. Al vecchio è successo qualcosa.",
		"Chiedi a un mago che fine ha fatto il cappello di prima. Poi mettiti comodo, che è lunga.",
		"Il cappello serve a far guardare il cappello.",
	},
	["cls.mage.muse.w37.sleeve.009"] = {
		"Il polsino sinistro è per i conti. Il destro, per cancellare il sinistro.",
		"Mai lavare i polsini a un mago senza chiedere. Potrebbe esserci sopra una risposta.",
		"Polsini immacolati? Allora non si è concluso niente.",
	},
	["cls.mage.muse.w37.sleeve.010"] = {
		"rivolta un polsino, legge qualcosa di minuscolo scritto all'interno e lo ricopre.",
		"controlla l'interno di un polsino, poi dell'altro, e a quanto pare non concordano.",
	},
	["cls.mage.muse.w37.sleeve.011"] = {
		"La stoffa si ricorda di una piega. La spiani, e quella è lì, sottile come una cicatrice. Chissà le mie mani che cosa hanno tenuto.",
		"Lascia piegata una manica per un mese e cercherà quella piega per sempre. Ci penso, quando ripeto troppo spesso certe parole.",
	},
	["cls.mage.muse.w37.sleeve.012"] = {
		"liscia una piega della manica; quella riaffiora, e stavolta ha il permesso di restare.",
		"segue una vecchia piega fin dove svanisce.",
	},
	["cls.mage.muse.w37.sleeve.013"] = {
		"Stoffa da poco, colletto pulito. Dal mento in giù la gente perdona parecchio.",
		"Posso affrontare qualunque cosa, purché abbia il colletto a posto.",
		"Un attimo. Il colletto. Ecco.",
	},
	["cls.mage.muse.w37.sleeve.014"] = {
		"cerca il proprio riflesso in un bottone lucido, vede che ci sta solo un occhio e lo approva.",
		"gira la mano di qua e di là, ammirando le unghie come se fossero opera di qualcun altro.",
	},
	["cls.mage.muse.w37.sleeve.015"] = {
		"C'è chi, tra i maghi, si lega un nastro dentro la manica, dove non si vede. Non serve a nulla. Credo che gli occorra avere addosso una cosa soltanto bella.",
		"Un nastro dentro il polsino non fa niente. Ci ho ragionato da ogni lato: niente. Eppure capisco chi lo porta.",
	},
	["cls.mage.muse.w37.sleeve.016"] = {
		"Questo gomito l'ho cucito io. Infatti il braccio non si piega più.",
		"I miei punti tengono come una promessa fatta alla fiera.",
		"Quella toppa preferisco chiamarla un secondo parere.",
	},
	["cls.mage.muse.w37.sleeve.017"] = {
		"Punti piccoli, tutti della stessa lunghezza, e lo strappo si chiude come se qualcuno l'avesse convinto. Non conosco parola che ci riesca così bene.",
		"Forse c'è una parola che ripara la stoffa come nuova. Preferisco l'ago. Lascia una riga, e mi piace vedere dov'era lo strappo.",
	},
	["cls.mage.muse.w37.sleeve.018"] = {
		"tira una cucitura rammendata, aspetta che ceda e, visto che tiene, tira più forte.",
		"trova un punto storto e guarda altrove.",
	},
	["cls.mage.muse.w37.sleeve.019"] = {
		"confronta una manica con l'altra, tira la più corta, e adesso la più corta è l'altra.",
		"tira giù un polsino; l'altro sale.",
		"pareggia le maniche e resta immobile, perché duri.",
	},
	["cls.mage.muse.w37.sleeve.020"] = {
		"si passa un dito dentro il colletto, come se qualcuno l'avesse stretto per scherzo.",
		"scrolla le spalle finché la stoffa non cade bene.",
	},
	["cls.mage.muse.w37.sleeve.021"] = {
		"tira un filo scucito, un po' troppo.",
		"avvolge un filo scucito attorno al bottone più vicino, dove almeno serve a qualcosa.",
	},
	["cls.mage.muse.w37.sleeve.022"] = {
		"Chiedi al sarto più agio nelle spalle e lui vuol sapere che cosa sollevi. Niente, dico. Alzo molto le braccia.",
		"Maniche un po' corte, dico a ogni sarto. Mi piace vedere quello che faccio.",
	},
	["cls.mage.muse.w37.sleeve.023"] = {
		"Il tacco sinistro si consuma prima del destro. Dunque pendo. Verso che cosa, vorrei saperlo.",
		"Lo stivale sinistro è più vecchio del destro di parecchie miglia, eppure li ho comprati insieme.",
		"Un tacco è più basso dell'altro. A forza di camminare starò girando in tondo.",
	},
	["cls.mage.muse.w37.sleeve.024"] = {
		"Con la caduta lenta le maniche arrivano per ultime. Mi salgono oltre le orecchie e poi scendono anche loro, senza nessuna fretta.",
		"Reggersi l'orlo. Al resto pensa la caduta lenta.",
	},
	["cls.mage.muse.w37.spoon.001"] = {
		"Le cipolle potrei dorarle nel tempo di dire cipolla. Concedo loro un'ora. Ne escono più dolci loro, e un po' anch'io.",
		"Fiamma bassa, padella pesante, nessun impegno. Per un'ora io e le cipolle ci facciamo compagnia.",
		"Cucinare piano: calore con le buone maniere.",
	},
	["cls.mage.muse.w37.spoon.002"] = {
		"La salsa capisce quando le metti fretta. E impazzisce per dispetto.",
		"Mi guardano cucinare aspettando il trucco. Il trucco è mescolare.",
		"No, non gli metto fretta. Lo stufato si offende.",
	},
	["cls.mage.muse.w37.spoon.003"] = {
		"Peso la farina due volte, livello ogni cucchiaio, seguo la ricetta come fosse legge. La torta viene lo stesso a forma di cappello.",
		"Stessa farina, stesse uova, stesso forno, torta diversa. Gradirei una spiegazione scritta.",
		"Una noce di burro. Sì, ma noce di quale albero?",
	},
	["cls.mage.muse.w37.spoon.004"] = {
		"Quanto basta, dice la ricetta. Quanto basta a chi?",
		"Aggiungi il sale, dice, e non esagerare. Più che una ricetta, è una minaccia.",
		"Cuocere fino a cottura, dice la ricetta. Fin lì ci arrivavo.",
	},
	["cls.mage.muse.w37.spoon.005"] = {
		"rimesta l'aria con due dita, assaggia e aggiunge un sale che non c'è.",
		"recita una ricetta a memoria, si ferma alle uova, e si vede che non sa quante.",
		"mormora farina, burro, zucchero, e poi, con una certa tenerezza, burro una seconda volta.",
	},
	["cls.mage.muse.w37.spoon.006"] = {
		"I fagioli ci mettono otto giorni a spuntare. Ho pensato di dar loro una spinta. Preferisco tenermi almeno una cosa a cui non metto fretta.",
		"In un orto il difficile è quella settimana in cui la terra sembra vuota e tu devi lasciarla in pace.",
	},
	["cls.mage.muse.w37.spoon.007"] = {
		"Ho tirato su il ravanello per vedere come andava. Andava benissimo, fino a quel momento.",
		"Il ravanello non ama i controlli. Ho controllato.",
	},
	["cls.mage.muse.w37.spoon.008"] = {
		"tiene due dita a un germoglio di distanza, le allarga di un capello e sembra prendere coraggio.",
		"borbotta una fila di date di semina, ne confonde due e dà la colpa ai fagioli.",
	},
	["cls.mage.muse.w37.spoon.009"] = {
		"Ho già il totale quando chi vende sta ancora cercando il gessetto. Aspetto. Il banco non è mio.",
		"Se mi danno due soldi di resto in più, riattraverso tutto il mercato per rovinarmi l'affare.",
		"Mele, porri, una candela: ventitré. È un vizio.",
	},
	["cls.mage.muse.w37.spoon.010"] = {
		"A trattare sul prezzo sono un disastro: mi appassiono, e finisce che aiuto l'altra parte.",
		"Undici per tre? Allora ventidue per sei. Niente sconto? E allora perché ho detto sei?",
		"E va bene, prezzo pieno. Ma fammi vedere il conto.",
	},
	["cls.mage.muse.w37.spoon.011"] = {
		"borbotta un prezzo, lo dimezza, aggiunge un soldo.",
		"segue un conto a fior di labbra, arriva in fondo e torna indietro a litigare con la metà.",
	},
	["cls.mage.muse.w37.spoon.012"] = {
		"Io non baro a carte. Conto. È come barare, ma si fatica di più.",
		"Guarda pure nelle maniche. Stavo contando.",
		"La seconda partita non me la fa giocare nessuno.",
	},
	["cls.mage.muse.w37.spoon.013"] = {
		"I dadi non hanno memoria. Io sì, ed è per questo che perdo contro chi non ne ha.",
		"Tre sei di fila e tutto il tavolo mi guarda le mani. Me le guardo anch'io. Innocenti, tutte e due.",
		"Dadi truccati? No. Soltanto maligni.",
	},
	["cls.mage.muse.w37.spoon.014"] = {
		"scuote il pugno vuoto accanto all'orecchio, lancia il nulla e si china a leggere il punteggio.",
		"tira due dadi che non ci sono e, a giudicare dalla faccia, perde.",
	},
	["cls.mage.muse.w37.spoon.015"] = {
		"Io penso otto mosse avanti. Il vecchio dall'altra parte della scacchiera ne pensa una, quella giusta, e poi mi offre la rivincita.",
		"In ogni paese c'è qualcuno che non sa scrivere e che a dama non si batte. Lo trovo sempre. E sempre mi siedo.",
		"Perdere a dama contro un mugnaio fa più bene alle mie maniere di qualunque vittoria.",
	},
	["cls.mage.muse.w37.spoon.016"] = {
		"C'è un'ora, nelle partite lunghe, in cui nessuno parla e nessuno ha già voglia di vincere. Se potessi conservare un'ora, terrei quella.",
		"Una partita lasciata a metà tiene legate due persone. Non ho mai fretta di concluderla.",
	},
	["cls.mage.muse.w37.spoon.017"] = {
		"muove un pezzo invisibile su una scacchiera invisibile, stacca la mano e se ne pente subito.",
		"apre a ventaglio certe carte che nessun altro vede, e si sforza di non far capire che sono buone.",
	},
	["cls.mage.muse.w37.spoon.018"] = {
		"La nota so benissimo dov'è. Saprei indicarla col dito.",
		"Canto quello che c'è scritto. Il guaio è chi legge.",
		"Troppo alto? Troppo basso? Facciamo a metà.",
	},
	["cls.mage.muse.w37.spoon.019"] = {
		"prova una nota bassa, la trova occupata e ripiega su quella accanto.",
		"canta quattro parole piano, tutte su una nota.",
	},
	["cls.mage.muse.w37.spoon.020"] = {
		"Canto male, e solo dove nessuno sente. È l'unica cosa che faccio senza la smania di migliorare.",
		"Una cosa, almeno, lasciamola senza esercizio. Il canto va benissimo.",
	},
	["cls.mage.muse.w37.spoon.021"] = {
		"Buongiorno, la pagnotta piccola, come va il ginocchio. Me lo ripeto fino al forno, e poi chiedo del ginocchio della pagnotta.",
		"Qualcuno osserva che le strade sono messe male. Non devo spiegare il perché. Devo dire: eh, già.",
		"Come va: una domanda che vuole una risposta corta.",
	},
	["cls.mage.muse.w37.spoon.022"] = {
		"Chiedi alla gente delle sue scale. Tutti hanno un gradino che scricchiola, e un'opinione in proposito.",
		"Strade brutte, pane caro, di chi è il tetto che perde. Con questi tre argomenti ti siedi ovunque.",
	},
	["cls.mage.muse.w37.spoon.023"] = {
		"annuisce a una storia che nessuno racconta, e ride con educazione in quello che forse è il punto giusto.",
		"prova un'osservazione sulle rape, la trova troppo polemica, e la ritira.",
		"dice «ma pensa!» all'aria, con vero calore.",
	},
	["cls.mage.muse.w37.spoon.024"] = {
		"Chi sa fare due chiacchiere sta facendo una gentilezza, e la fa sembrare niente. Mi ci applico più di quanto dia a vedere.",
		"Hai mangiato?, ti chiedono, e non vogliono nulla in cambio. Conosco domande più difficili. Migliori, non molte.",
	},
	["cls.mage.muse.w37.spoon.025"] = {
		"Lenza, amo, esca, profondità: tutto giusto. È l'acqua che non è d'accordo.",
		"Mai preso niente. Guardo male l'acqua, pare.",
		"Per una persona come me ci sono modi più svelti di procurarsi un pesce. Nessuno si chiama pescare.",
	},
	["cls.mage.muse.w37.spoon.026"] = {
		"La pesca è l'unica attesa che non ti chiede che cosa aspetti.",
		"Due ore a guardare un galleggiante che non si muove, e la testa mi torna come biancheria pulita: piegata, al suo posto.",
		"Fermo il galleggiante e, per una volta, ferma la testa.",
	},
	["cls.mage.muse.w37.spoon.027"] = {
		"Un dolcetto al miele. Poi un secondo, per verificare che il primo non fosse un caso.",
		"Al potere so resistere. Con le prugne candite è un altro discorso.",
		"Penso meglio nei paraggi dello zucchero.",
	},
	["cls.mage.muse.w37.spoon.028"] = {
		"si lecca la punta di un dito, ci trova una traccia di zucchero e passa a controllare le altre.",
		"si tasta una tasca in cerca di un dolce, trova solo briciole, e si mangia le briciole.",
	},
	["cls.mage.muse.w37.spoon.029"] = {
		"Aceto, sale, un vasetto pulito e un mese senza toccarlo. È sull'ultimo ingrediente che sbaglio sempre.",
		"I miei sottaceti vengono sempre aperti troppo presto. Da me. Per vedere.",
	},
	["cls.mage.muse.w37.spoon.030"] = {
		"Un vasetto con la data sul coperchio è una lettera per chi aprirà la dispensa nei mesi freddi.",
		"Prugne, e un anno, in una scrittura attenta. Certe iscrizioni solenni mi hanno commosso meno di quell'etichetta.",
	},
	["cls.mage.muse.w37.spoon.031"] = {
		"I formaggi hanno i nomi più belli che ci siano. A chi li inventa, poi, darei da sistemare le stelle.",
		"Il formaggio lo scelgo dal nome. Con alterne fortune.",
		"Uno molle, uno erborinato, e uno che porta il nome di un paese che smentisce.",
	},
	["cls.mage.muse.w37.spoon.032"] = {
		"La mia scodella la lavo io, a mano, con uno straccio. Si comincia lasciandola a un incantesimo, e si finisce per non vederla più.",
		"Acqua calda, uno straccio, una scodella. Mi tiene della misura giusta.",
	},
	["cls.mage.muse.w37.spoon.033"] = {
		"Sì, per asciugare i piatti un incantesimo ci sarà. C'è anche lo strofinaccio.",
		"Tu lavi, io asciugo. A mano. Coi piatti niente scorciatoie.",
	},
	["cls.mage.muse.w37.spoon.034"] = {
		"Piegare lenzuola, spazzare un gradino, fare legna minuta: lavori che finiscono, restano finiti e si lasciano guardare.",
		"Datemi un pavimento e una scopa. Comincio dall'angolo in fondo, e alla porta arriva una persona migliore.",
		"Sgranare piselli: un mestiere intero senza errori.",
	},
	["cls.mage.muse.w37.spoon.035"] = {
		"piega un lembo di stoffa in quattro, poi in otto, e ferma l'ultima piega con l'unghia del pollice.",
		"toglie un pelucco dalla manica, ne fa una pallina perfetta e ci mette un po' a separarsene.",
		"lucida un bottone col polsino, lo confronta con quello accanto, e attacca anche quello.",
	},
	["cls.mage.muse.w37.spoon.036"] = {
		"Acqua appena tolta dal bollore, conta fino a quaranta, poi versa. Sul tè, tutto il resto è pettegolezzo.",
		"Prima il latte? Vorrei sentire il ragionamento.",
		"Il tè leggero è solo una diceria.",
	},
	["cls.mage.muse.w37.spoon.037"] = {
		"Una tazza o due, la fatica è la stessa. A volte ne prendo ancora due, e una la rimetto a posto.",
		"C'è un tè che non bevo, e so sempre dove si compra.",
	},
	["cls.mage.muse.w37.spoon.038"] = {
		"I compleanni non me li ricordo mai. Mi ricordo di averli dimenticati, con la data esatta.",
		"Al mondo c'è abbastanza gente perché sia sempre il compleanno di qualcuno. Auguri.",
		"Il compleanno di chi? Di già?",
	},
	["cls.mage.muse.w37.spoon.039"] = {
		"Le candeline sulla torta: un piccolo fuoco per ogni anno, e poi chiedono proprio a te di spegnerle.",
		"Per un compleanno metto da parte un'ora e penso a quella persona per bene, dal principio. È un bel regalo. Nessuno sa di averlo ricevuto.",
	},
	["cls.mage.muse.w37.spoon.040"] = {
		"Regalo quello che piacerebbe ricevere a me. Finora nessun altro desiderava una clessidra molto precisa.",
		"Un regalo che va spiegato sono due regali, e il secondo è un discorso.",
		"Hanno detto: bellissimo. Da che parte si tiene?",
	},
	["cls.mage.muse.w37.stare.001"] = {
		"I bambini non mi guardano le mani, mi guardano le tasche. Qualcuno deve avergli detto che esce tutto da lì.",
		"Cinque bambini in fila, e tutti a fissarmi la tasca sinistra. Chissà cosa gli ha promesso, quella tasca.",
	},
	["cls.mage.muse.w37.stare.002"] = {
		"Un bambino vede una luce sopra un palmo e non si chiede come. Darei un mese di studio per guardarla così un minuto solo.",
		"Loro guardano la luce. Io guardo le quattro cose che la reggono. Credo che il posto migliore ce l'abbiano loro.",
	},
	["cls.mage.muse.w37.stare.003"] = {
		"mostra una mano vuota, davanti e dietro, come si fa con i bambini, e lascia una pausa grande quanto un «oh!».",
		"s'inchina a una prima fila immaginaria, poi un po' più giù per chi non ha trovato posto.",
	},
	["cls.mage.muse.w37.stare.004"] = {
		"Ho tenuto accesa una luce grande come un pisello, tonda, immobile, perfetta. Hanno applaudito quello che lanciava in aria le rape.",
		"Il difficile è farla stare ferma, il facile è fare rumore. Il pubblico crede il contrario, e le monete le ha il pubblico.",
		"Niente fumo, niente botto, niente per terra. Che spettacolo noioso, la bravura.",
	},
	["cls.mage.muse.w37.stare.005"] = {
		"conclude uno svolazzo della mano, concede agli applausi un tempo ragionevole e la riabbassa.",
		"fa un inchino che nessuno ha chiesto, poi uno più breve come bis.",
		"manda un bacio modesto alla balconata.",
	},
	["cls.mage.muse.w37.stare.006"] = {
		"Accanto al barile dell'acqua o accanto alla porta sul retro? Da dove un oste mette la sedia si capisce cosa gli hanno raccontato dei maghi.",
		"Chiedo un tavolo tranquillo, e diventano tranquilli anche i tre tavoli intorno.",
		"Ai maghi danno il posto accanto al secchio. Sempre.",
	},
	["cls.mage.muse.w37.stare.007"] = {
		"C'è chi posa il piatto a braccio teso e chi si china a chiedere se è abbastanza caldo. Di questi ultimi ricordo i nomi.",
		"Si è allungata davanti a me per asciugare una macchia, come avrebbe fatto con chiunque. Me lo sono portato dietro per miglia.",
	},
	["cls.mage.muse.w37.stare.008"] = {
		"Le guardie mi frugano la borsa con gran cura, me la restituiscono, e lasciano entrare le mie due mani come niente.",
		"Ogni porta di città ha una regola per le spade. Per me c'è solo uno sguardo lungo, e poi uno più lungo.",
		"Le guardie non perquisiscono mai le dita.",
	},
	["cls.mage.muse.w37.stare.009"] = {
		"prova un sorriso per paesi diffidenti: meno denti, poi ancora meno.",
		"abbassa la voce di un terzo circa, fino alla misura che si usa con chi ha paura, e ci prova dentro una parola.",
	},
	["cls.mage.muse.w37.stare.010"] = {
		"mastica un boccone immaginario sotto sguardi immaginari, con molta semplicità, per far vedere che non c'è trucco.",
		"mastica come una persona normalissima.",
	},
	["cls.mage.muse.w37.stare.011"] = {
		"Quando mi siedo vicino ai soldati la canzone si ferma. Dopo un po' riprende, più bassa, con una strofa in meno.",
		"Con me i soldati ammutoliscono come una strada quando passa un carro carico d'olio da lampade.",
		"Con me i soldati saltano una strofa. So quale.",
	},
	["cls.mage.muse.w37.stare.012"] = {
		"Un vecchio soldato mi ha guardato le mani, poi la sua, bruciata, e mi ha augurato buona giornata. Di rado ho avuto un perdono così intero.",
		"Certi sono stati troppo vicini a un incantesimo, in una guerra o nell'altra. Non lo dicono mai. Guardano solo dov'è la porta.",
		"Si è spostato per farmi posto. Aveva la guancia tutta una cicatrice. Mi sono {g:seduto|seduta}.",
	},
	["cls.mage.muse.w37.stare.013"] = {
		"Finiscila pure, la barzelletta sui maghi. Io so un finale migliore.",
		"Questa la conosco. La versione col secchio fa più ridere.",
		"Per carità, non smettete di ridere per me.",
	},
	["cls.mage.muse.w37.stare.014"] = {
		"Ho acceso in un colpo tutte le candele della casa. «E quelle chi le paga?» ha detto la vecchia.",
		"Ha seguito l'incantesimo da cima a fondo, sferruzzando, e poi mi ha detto che le pestavo il gomitolo.",
		"«Bello, bello. E le patate le sbuccia?»",
	},
	["cls.mage.muse.w37.stare.015"] = {
		"Quella vecchia ha visto due piene, una guerra e un figlio sposarsi male. Non sarò io a farla trasalire. E in questo c'è un gran riposo.",
		"Mi ha dato i fagioli da sgranare e non mi ha chiesto niente. Per una scodella e mezza non sono {g:stato|stata} nessuno di speciale.",
	},
	["cls.mage.muse.w37.stare.016"] = {
		"Il pozzo si è seccato in primavera. Io sono {g:arrivato|arrivata} in autunno. Capisco che la cosa mi metta in cattiva luce.",
		"È secco perché quello a monte è più profondo. Vi faccio il disegno. No? E va bene, colpa mia.",
		"Io quel pozzo nemmeno lo conosco.",
	},
	["cls.mage.muse.w37.stare.017"] = {
		"Un tetto perde, una ruota si spezza, e guardano che giorno passavo io. Allora è stato il postino: passa ogni settimana.",
		"Date pure a me la colpa della campana crepata, se vi aiuta. Ma chiedete chi la suonava.",
		"Pare che fossi io anche la grandine.",
	},
	["cls.mage.muse.w37.stare.018"] = {
		"Con qualcosa dovevano pur prendersela, e un'annata secca non ha una faccia. La mia era lì.",
		"È più facile perdonare un mago che una siccità. Così lascio che comincino da me.",
		"La siccità non aveva faccia. Io sì.",
	},
	["cls.mage.muse.w37.stare.019"] = {
		"Ha detto alla ragazza di essere un mago. Lei gli ha chiesto di farle bollire un uovo. Fidanzamento breve.",
		"Chi si finge mago per far colpo, scelga almeno qualcuno che di maghi non ne ha mai visti.",
	},
	["cls.mage.muse.w37.stare.020"] = {
		"Ho detto che mi occupo di riscaldamento. Bollitori, più che altro. È filato tutto liscio finché qualcuno non ha tirato fuori un bollitore.",
		"Quando bisogna dirglielo? Prima della prima passeggiata è vantarsi. Dopo la terza è una confessione.",
		"Di' «faccio magie» e guarda da che parte si sposta la sedia.",
	},
	["cls.mage.muse.w37.stare.021"] = {
		"Qualcuno ti prende la mano, e poi viene a sapere cosa ci fai. Quel che succede dopo dura un secondo, e in quel secondo io guardo sempre altrove.",
		"Che lo sappia, e che non la lasci. Non chiederei altro.",
	},
	["cls.mage.muse.w37.stare.022"] = {
		"Un guerriero si mette dove arriveranno i guai, apposta. Ho rifatto il conto in più modi. Torna solo se ci metti dentro chi gli sta dietro.",
		"Io calcolo quanto posso restare lontano. Chi porta il ferro calcola quanta gente ci sta dietro la sua schiena.",
	},
	["cls.mage.muse.w37.stare.023"] = {
		"Quaranta passi, dice il cacciatore, guardando appena. Li conto. Quaranta. Li riconto, per dispetto.",
		"Il cacciatore va a occhio, io faccio il calcolo. Stesso numero, solo che il suo è già nel bersaglio.",
		"Ma i cacciatori come fanno, senza conti?",
	},
	["cls.mage.muse.w37.stare.024"] = {
		"Una druida mi ha detto, con dolcezza, che quello che faccio non le piace. Poi ha diviso con me le sue mele. Certi amici hanno diviso meno.",
		"Per un druido sono una persona che fa bollire un ruscello per vedere quanto ci mette. Mi piacerebbe poter dire che è ingiusto.",
	},
	["cls.mage.muse.w37.stare.025"] = {
		"Chiedi a uno stregone quanto costa e ti dà una cifra. Chiedilo a me e cambio discorso. La cosa ha cominciato a darmi fastidio.",
		"La gente tiene maghi e stregoni nello stesso cassetto. Io protesto a lungo. Poi vado a controllare il cassetto.",
	},
	["cls.mage.muse.w37.stare.026"] = {
		"Un fabbro ha detto che il mio calore è «pulito». Da allora non mi si sopporta più.",
		"I fabbri chiedono le cose giuste: quanto caldo, quanto uniforme, e chi paga il carbone.",
		"A che colore porto il ferro? Paglierino. E il fabbro mi ha fatto posto sulla panca.",
	},
	["cls.mage.muse.w37.stare.027"] = {
		"Quello della fiera si cava nove fazzoletti da un orecchio. Di magia non ce n'è una goccia, e non capisco come faccia. Ci sono {g:tornato|tornata} tre volte.",
		"Niente magia, potrei giurarlo. E allora l'uovo dov'è finito?",
		"Il giocoliere mi ha strizzato l'occhio. Sa che non lo so.",
	},
	["cls.mage.muse.w37.stare.028"] = {
		"Un mago di campagna, con tre incanti e una brutta tosse, bada alle porte e alle culle di una valle intera. Laggiù gli vogliono bene. Mi sono {g:inchinato|inchinata} prima io.",
		"Lui ha tre incantesimi e conosce il nome di tutti. Io ho più incantesimi.",
		"Tre incanti, e una valle che riconosce la sua tosse.",
	},
	["cls.mage.muse.w37.stare.029"] = {
		"fa sparire una moneta immaginaria alla maniera delle fiere, solo dita e niente magia, e ne sembra più {g:fiero|fiera} che di qualunque incantesimo.",
		"prova l'imbonimento da baraccone, «signore e signori» compreso, col volume di una confessione.",
	},
	["cls.mage.muse.w37.stare.030"] = {
		"Alle mie battute ridono con un attimo d'anticipo. Così ogni tanto ne racconto una senza finale. Se ridono anche di quella, hanno paura.",
		"Una risata che arriva prima della battuta non riguarda la battuta.",
	},
	["cls.mage.muse.w37.stare.031"] = {
		"«Che potenza» ha detto, e intanto teneva la figlia per il colletto. Ho ringraziato e ho preso la strada più lunga.",
		"«Meraviglioso» dicono, con la schiena schiacciata contro il muro.",
	},
	["cls.mage.muse.w37.stare.032"] = {
		"Un cieco mi ha chiesto di tenere la mano vicino alla fiamma, per vederla. È rimasto lì un bel po'. Non credo che l'abbiano mai guardata meglio.",
		"Un cieco mi ha chiesto fin dove arrivava la fiamma. Gli ho accompagnato la mano fino all'orlo del tepore. «Ecco» ha detto.",
	},
	["cls.mage.muse.w37.stare.033"] = {
		"Diciannove fanno un passo indietro e uno si sporge in avanti. È lui che dovrebbe preoccuparmi. Spero sempre che resti per le domande.",
		"La folla mi fa intorno un cerchio che nemmeno col compasso. E c'è sempre un naso dalla parte sbagliata.",
	},
	["cls.mage.muse.w37.stare.034"] = {
		"Pare che abbia affondato nove navi. Vorrei scambiare due parole con chi le ha contate.",
		"Più forte, per favore. In questa storia ci sono anch'io, e non sento come muoio.",
		"Nelle dicerie mi fanno più {g:alto|alta}, credo.",
	},
	["cls.mage.muse.w37.stare.035"] = {
		"porta una mano all'orecchio, sente o immagina la parola «mago», e assume una posa adatta.",
		"muove le labbra insieme a chi, chissà dove, starà raccontando una diceria, e fa una smorfia alla cifra.",
	},
	["cls.mage.muse.w37.stare.036"] = {
		"Cosa devo a chi ha paura di me? Mani lente. La verità su fin dove arriva. E una via d'uscita in cui non ci sia io.",
		"Il coraggio non me lo deve nessuno. Io devo a tutti un avviso prima di ogni gesto, anche piccolo.",
	},
	["cls.mage.muse.w37.stare.037"] = {
		"La paura su una faccia dura non mi turba. Sono le facce buone. Se ne vergognano, e mi portano una sedia.",
		"Aveva paura di me, e mi ha riempito la scodella fino all'orlo. Non so mai cosa farne, di una cosa così. A parte finire la scodella.",
		"I buoni chiedono scusa di aver sussultato. Vorrei che non lo facessero.",
	},
	["cls.mage.muse.w37.stare.038"] = {
		"tiene le mani basse e aperte, bene in vista, come fa la gente gentile vicino a chi ha paura.",
		"posa una mano sull'altra, la sinistra sulla destra, e le lascia dove chiunque potrebbe vederle.",
	},
	["cls.mage.muse.w37.stare.039"] = {
		"Li vedi mentre decidono. La mano parte, a metà rallenta, poi arriva, stretta un po' troppo forte. Sono quelle che preferisco. Costano qualcosa.",
		"La stretta di chi di me non sa niente fa piacere. Quella di chi ha sentito tutto è un regalo.",
	},
	["cls.mage.muse.w37.stare.040"] = {
		"si strofina il palmo destro finché non torna a una temperatura normale, per riguardo alla prossima stretta di mano.",
		"porge una mano al vuoto, la trova troppo brusca, e la porge una seconda volta, più piano.",
	},
	["cls.mage.muse.w37.stare.041"] = {
		"A tavola piena c'è un vuoto alla mia sinistra, largo più o meno quanto quello che hanno sentito dire.",
		"Il pane me lo fanno girare intorno con grande cortesia. La cortesia la cambierei volentieri con una gomitata.",
	},
	["cls.mage.muse.w37.stare.042"] = {
		"Hanno ringraziato il sindaco, il falegname e il tempo. Il tempo ero io.",
		"Nella loro storia il mio nome è «e poi è finita».",
		"Niente statua, quindi? Meglio così.",
	},
	["cls.mage.muse.w37.stare.043"] = {
		"mette su una faccia misteriosa, la tiene finché è comoda, poi se la gratta.",
		"scruta la lontananza come ci si aspetta da un mago, poi controlla se la lontananza se n'è accorta.",
	},
	["cls.mage.muse.w37.stare.044"] = {
		"socchiude gli occhi e valuta qualcuno che non c'è: peso, umore, obiezioni probabili.",
		"fa un breve conto. Riguarda una persona.",
	},
	["cls.mage.muse.w37.stare.045"] = {
		"incontra uno sguardo inquieto, o il ricordo di uno, e abbassa gli occhi per {g:primo|prima}.",
		"addolcisce il viso a poco a poco, come si abbassa una lampada per chi riposa.",
	},
	["cls.mage.muse.w37.stare.046"] = {
		"accorcia un poco ogni gesto, e l'ultimo lo tralascia del tutto, per riguardo a chi potrebbe guardare.",
		"si tiene un po' di lato, e lascia posto a chi non ha ancora deciso di avvicinarsi.",
	},
	["cls.mage.muse.w37.stare.047"] = {
		"si guarda le mani un po' da lontano, come farebbe un estraneo, e le gira col palmo in su.",
		"fa un passo lento indietro dalla propria ombra, come la gente fa con {g:lui|lei}, e sembra trovarci una ragione.",
	},
	["cls.mage.muse.w37.stare.048"] = {
		"ripone le mani nelle maniche, come si lascia una lama accanto alla porta prima di entrare a cena.",
		"comincia un gesto, pare ricordarsi come si vedono i gesti da fuori, e lo fa finire in un polsino lisciato.",
	},
	["cls.mage.muse.w37.stride.001"] = {
		"A piedi scopro cosa c'è tra due nomi sulla mappa: una donna che vende uova, un muro costruito due volte, odore di pece.",
		"Nessun incantesimo si è mai fermato davanti a una prugna matura.",
		"Le strade lente conservano le minuzie: un cancello dipinto da un lato solo, due iniziali incise sotto un corrimano.",
	},
	["cls.mage.muse.w37.stride.002"] = {
		"Duemila passi e rotti per fare un miglio. Nei «rotti» ci metto le soste.",
		"In salita il passo mi si accorcia di una spanna. Accanto a un chiacchierone, di due.",
		"Conto i passi. Il numero non mi serve: mi serve contare.",
	},
	["cls.mage.muse.w37.stride.003"] = {
		"Anche i maghi camminano. È un trucco antichissimo.",
		"Pensavi che fluttuassi. Lo pensano tutti.",
	},
	["cls.mage.muse.w37.stride.004"] = {
		"muove le labbra su un numero, poi su quello dopo.",
		"batte piano un tallone, quattro e quattro, e tiene il conto di una strada che sta altrove.",
		"misura tre passi con gli occhi e ne aggiunge un quarto, per prudenza.",
	},
	["cls.mage.muse.w37.stride.005"] = {
		"Il titolo della mappa si prende un angolo intero, coi nastri. Sotto i nastri c'è il posto dove devo andare.",
		"Ogni mappa ha una piega, e il valico che mi serve sta sempre lì, nella piega.",
		"Tre cartografi, quattro pareri su dov'è il nord.",
	},
	["cls.mage.muse.w37.stride.006"] = {
		"Sulla mappa ci sono villaggi di cui restano solo i camini. L'inchiostro è ancora bellissimo.",
		"Una mappa dice il vero sul giorno in cui è stata fatta. Dei giorni dopo, non parla.",
		"Nessuno torna a cancellare un villaggio. Così resta lì, con la sua torretta, e c'è gente che si mette in viaggio per raggiungerlo.",
	},
	["cls.mage.muse.w37.stride.007"] = {
		"Dov'è nato il cartografo? Nel puntino più grosso.",
		"Certe città le disegnano piccole. Sono quelle dove il cartografo ha mangiato male.",
	},
	["cls.mage.muse.w37.stride.008"] = {
		"Un pollice per dieci miglia, dice la scala. Allora il mio dito è largo una giornata di cammino.",
		"Una sola goccia d'inchiostro, a quella scala, seppellisce quattro fattorie e un mulino. Guardo bene dove poso il pollice.",
	},
	["cls.mage.muse.w37.stride.009"] = {
		"allunga il pollice davanti a sé, chiude un occhio, poi l'altro, e guarda il pollice saltare di lato.",
		"misura qualcosa di lontano tra pollice e indice, poi si porta quello spazio sotto gli occhi senza stringerlo.",
	},
	["cls.mage.muse.w37.stride.010"] = {
		"«Subito dopo la collina.» Quale? «Eh, la collina.»",
		"In campagna le distanze sono tre: vicino, un bel pezzo, e prendi il mantello.",
		"Il miglio dei pastori è un miglio, più quello che il pastore si è scordato di dire.",
	},
	["cls.mage.muse.w37.stride.011"] = {
		"«Non puoi sbagliare» aggiunge un'ora buona.",
		"Le indicazioni più precise cominciano sempre da un albero che è caduto.",
	},
	["cls.mage.muse.w37.stride.012"] = {
		"Un carrettiere le distanze le dà in carichi. Una madre, in quante volte tocca prendere in braccio il piccolo. Ho smesso di fare conversioni.",
		"I mandriani contano la strada in abbeveratoi. È una misura migliore delle mie: dice quello che serve sapere.",
		"«Come andare dalla levatrice», fa una donna, e intorno annuiscono tutti. Nessuno strumento è così preciso.",
	},
	["cls.mage.muse.w37.stride.013"] = {
		"Le pietre miliari sono sconosciute che mi dicono la verità esatta e non vogliono niente in cambio.",
		"Anche col numero consumato, una pietra miliare fa metà del suo lavoro: dice che qualcuno ha contato.",
		"I numeri sulle pietre miliari li tocco, passando. Una mano e via. In una disputa non saprei difenderlo.",
	},
	["cls.mage.muse.w37.stride.014"] = {
		"Con le pietre miliari non si discute. Si rimisura.",
		"Metti una pietra miliare nel punto sbagliato e mentirà a tutti, con garbo, finché dura la pietra.",
	},
	["cls.mage.muse.w37.stride.015"] = {
		"Comunque si viaggi, la borsa arriva che pesa uguale. Ho controllato, sperando.",
		"Togline un terzo. No, l'altro terzo.",
	},
	["cls.mage.muse.w37.stride.016"] = {
		"Un ago, una camicia asciutta, una domanda. Basta così.",
		"Le cose le peso così: quanto me ne pentirei in cima a una salita.",
		"In camera la borsa è leggera. È verso il terzo scalino che comincia a dire la sua.",
	},
	["cls.mage.muse.w37.stride.017"] = {
		"si tasta la cintura, la borsa, la tasca, sempre in quest'ordine.",
		"risistema quel che porta alla cintura finché i due lati non pesano uguale.",
		"alza una spalla, poi l'altra, e le confronta come un droghiere confronta due sacchi.",
	},
	["cls.mage.muse.w37.stride.018"] = {
		"Quando la gente è dovuta partire in fretta, guardo che cosa ha preso: un piatto buono, un orologio fermo, un vasetto di bottoni.",
		"La chiave è l'ultima cosa che si posa. Anche se la casa è andata. Anche se il paese è sparito dalla mappa.",
	},
	["cls.mage.muse.w37.stride.019"] = {
		"Perdermi? Mai. È una deviazione, con metodo.",
		"Non è che non trovo la strada. Sto raccogliendo prove.",
		"So benissimo dove sono. Sono i nomi qui intorno a essere sbagliati.",
	},
	["cls.mage.muse.w37.stride.020"] = {
		"Lo stesso albero, tre volte? Allora è un rilievo.",
		"Quando non sai dove vai, cammina svelto: la gente si scansa, e qualcuno ti viene dietro.",
		"Mai chiedere la strada al primo che passa. Si chiede al secondo, lasciando intendere che il primo ha deluso.",
	},
	["cls.mage.muse.w37.stride.021"] = {
		"indica a sinistra con grande sicurezza, guarda a destra, e lascia che la mano si adegui.",
		"guarda di qua, guarda di là, e prima della direzione sceglie un'espressione.",
		"compie un giro intero, lento, come un ago di bussola che preferirebbe non pronunciarsi.",
	},
	["cls.mage.muse.w37.stride.022"] = {
		"Solo quando mi perdo guardo tutto. Appena ritrovo la strada, metà si spegne.",
		"Con una strada non ho mai tanto riguardo come quando non so dove porta.",
	},
	["cls.mage.muse.w37.stride.023"] = {
		"Gli equipaggi dei traghetti non si fidano di chi fa magie. Non per le magie: temono che arrivi senza pagare.",
		"Il traghettatore arrotola la cima sempre nello stesso verso. Aspetto l'errore. Non arriva.",
		"Chiedi al traghettatore quanto ci vuole, e lui guarda l'acqua. Sta girando la domanda.",
	},
	["cls.mage.muse.w37.stride.024"] = {
		"Sul traghetto nessuno mi chiede di fare più in fretta.",
		"A bordo di un traghetto non c'è altro da fare che arrivare. Lo consiglio.",
	},
	["cls.mage.muse.w37.stride.025"] = {
		"dondola appena sulle caviglie, fuori tempo con tutto il resto.",
		"allarga i piedi di mezzo passo, come i marinai un attimo prima dell'urto col molo.",
	},
	["cls.mage.muse.w37.stride.026"] = {
		"In mezzo ai ponti mi fermo sempre. Quel punto non è di nessuna delle due rive, e nessuno gli chiede di scegliere.",
		"Un ponte è una lite tra il peso e la testardaggine, e la testardaggine è in vantaggio di una spanna.",
		"Quanto manca all'altra riva? Il ponte risponde in assi.",
	},
	["cls.mage.muse.w37.stride.027"] = {
		"Chi costruisce un ponte fa piano, e per tutti, quello che io faccio in fretta, e per pochi.",
		"Un buon ponte vive più a lungo di chi l'ha promesso.",
	},
	["cls.mage.muse.w37.stride.028"] = {
		"Chi arriva prima della propria lettera deve restare lì mentre gli leggono quello che ha appena detto.",
		"«Arriverò presto», dice la lettera, e a consegnarla sono io.",
	},
	["cls.mage.muse.w37.stride.029"] = {
		"Una lettera sta in viaggio così a lungo che a scriverti è sempre qualcuno di un po' prima.",
		"Certe lettere arrivano quando la mano che le ha scritte non c'è più. E dicono ancora «a presto».",
		"Con una lettera arrivata tardi, che si fa? La si legge in piedi, credo. Poi ci si siede.",
	},
	["cls.mage.muse.w37.stride.030"] = {
		"Risparmi un'ora di strada e la passi su una panca, a chiederti cosa c'era per strada.",
		"Tutte le ore risparmiate in vita mia, messe in fila, farebbero una bella camminata lenta.",
		"Chi arriva per primo vede la stanza prima che si sia data una sistemata.",
	},
	["cls.mage.muse.w37.stride.031"] = {
		"si mette in faccia l'espressione di chi è appena arrivato, e non certo un'ora fa.",
		"si dondola tra punta e tacco, con la pazienza del primo invitato.",
	},
	["cls.mage.muse.w37.stride.032"] = {
		"Mi prende la nostalgia, e quando chiedo di dove, silenzio. A volte una direzione. Mai un nome.",
		"Certe finestre accese, viste passando, mi fanno mancare una stanza dove non ho mai messo piede.",
		"Mi manca un posto. Nessuno di quelli che conosco.",
	},
	["cls.mage.muse.w37.stride.033"] = {
		"volta il viso di poco, si ferma, e resta così, come un ago che ha trovato qualcosa.",
		"accenna a indicare un punto, e la mano torna giù senza averlo scelto.",
		"guarda oltre tutto ciò che ha vicino, come si guarda l'altra riva.",
	},
	["cls.mage.muse.w37.stride.034"] = {
		"allarga le mani per mostrare quanto è lontano, le osserva, e le riavvicina parecchio.",
		"ripete sottovoce delle indicazioni e si pianta ogni volta alla stessa svolta.",
		"mormora «subito dopo la collina» come il nome di uno che ha un debito da saldare.",
	},
	["cls.mage.muse.w37.stride.035"] = {
		"dice il nome di un villaggio con grande cura, sillaba per sillaba, e non aggiunge altro.",
		"comincia a tracciare un percorso sulla manica e liscia la stoffa prima di arrivare in fondo.",
		"elenca piano quattro tappe di un viaggio, in ordine, e la quinta la tace.",
	},
	["cls.mage.muse.w37.stride.036"] = {
		"allunga un passo più del necessario, come sopra un'asse che manca.",
		"posa un piede lentamente, saggia se cede, e solo allora gli affida il resto.",
	},
	["cls.mage.muse.w37.tower.001"] = {
		"L'erba, mi dicono, cresce fino al bordo della vecchia cupola di Dalaran e lì si ferma, in una riga netta. Nessuno le ha detto che la cupola è aperta.",
		"Chi passa accanto a Dalaran abbassa ancora la voce. La cupola si è aperta, l'abitudine è rimasta.",
		"Pare che i contadini dalle parti di Dalaran, arando, girino ancora al largo del bordo della cupola, come altrove si gira intorno a un masso. Chissà perché, mi dà pace.",
	},
	["cls.mage.muse.w37.tower.002"] = {
		"E le consegne, a Dalaran, tutti quegli anni, come le facevano? Sotto quella cupola qualcuno avrà pur finito le candele.",
		"Anni chiusi dentro, e soltanto con degli esperti. Figurati le liti sulle fognature.",
		"A Dalaran i tetti li riparano i maghi? Allora ci piove dentro.",
	},
	["cls.mage.muse.w37.tower.003"] = {
		"dice Dalaran piano, come al capezzale di un malato.",
		"dopo la parola Dalaran tace, e lascia passare un po' di tempo prima di usarne un'altra.",
	},
	["cls.mage.muse.w37.tower.004"] = {
		"Metti sei maghi in un consiglio: la prima votazione è su come si contano i voti.",
		"Il Kirin Tor ha deciso, a quanto sento. La domanda l'aveva fatta il nonno di qualcuno.",
		"Chiedi un sì a un consiglio di maghi e te lo danno. In tre volumi.",
	},
	["cls.mage.muse.w37.tower.005"] = {
		"Un consiglio di maghi è lento perché lì dentro tutti sanno cosa può fare un mago svelto. Io brontolo, ma al loro posto avrei la stessa flemma.",
		"Il rinvio è la cosa più gentile che un consiglio abbia mai prodotto. Parecchie valli sono ancora valli perché qualcuno volle risentire gli argomenti.",
		"La lentezza è il modo in cui un consiglio ammette di avere paura.",
	},
	["cls.mage.muse.w37.tower.006"] = {
		"vota, conta una mano sola, e pare {g:soddisfatto|soddisfatta} del risultato.",
		"soppesa due argomenti muti, uno per palmo, poi aggiorna la seduta con un piccolo inchino.",
	},
	["cls.mage.muse.w37.tower.007"] = {
		"Dietro ogni grande sentenza sulla magia c'è stato un segretario che l'ha trascritta con un piccolo sbaglio, e gli hanno ubbidito per un secolo.",
		"In un consiglio si muore, si litiga, ci si dimette. I verbali restano. Ha governato più a lungo chi teneva la penna.",
		"Datemi il posto del segretario. Alla lunga vince lui.",
	},
	["cls.mage.muse.w37.tower.008"] = {
		"Dopo la Legione, la misura si insegna come i marinai insegnano i nodi: ogni giorno, e con un annegato per esempio.",
		"Dietro ogni noiosa regola sugli incantesimi piccoli c'è la Legione, in piedi. Quasi tutti gli allievi vedono soltanto la regola.",
	},
	["cls.mage.muse.w37.tower.009"] = {
		"Prima di una grande opera, chiediti chi altro potrebbe guardare.",
		"La magia grande si vede da lontanissimo. Quanto lontano, l'ha insegnato la Legione.",
		"Magia piccola. È così che questo mondo se l'è cavata.",
	},
	["cls.mage.muse.w37.tower.010"] = {
		"Il primo che attirò lo sguardo della Legione se ne accorse? Secondo me l'incantesimo riuscì benissimo, e ci furono applausi.",
		"Penso a quell'istante. Lontanissimo, qualcosa si voltò a guardare; e quaggiù qualcuno era felice del risultato.",
		"La Legione sentì gli applausi, e venne.",
	},
	["cls.mage.muse.w37.tower.011"] = {
		"parla piano della Legione Infuocata, le mani ritirate nelle maniche, come chi ripara una lampada.",
		"dice Legione come altri dicono peste.",
	},
	["cls.mage.muse.w37.tower.012"] = {
		"Perché una torre? Perché nessuno fa duecento scalini per una domanda sciocca.",
		"Le torri si fanno per riguardo al vicinato. Se va storta, va storta verso l'alto.",
		"I grandi maghi hanno ginocchia magnifiche. Sono le scale.",
	},
	["cls.mage.muse.w37.tower.013"] = {
		"Ho visto bruciare una torre. Ricordo la tromba delle scale che tirava come un camino, e la calma con cui tutti contavano i presenti.",
		"Una torre di maghi brucia a colori. La gente stava lì ad ammirarla, finché qualcuno domandò chi c'era all'ultimo piano.",
		"Dopo tre giorni le pietre della torre erano ancora tiepide. Ci ho posato una mano, e non saprei dire cosa stessi chiedendo.",
	},
	["cls.mage.muse.w37.tower.014"] = {
		"Nelle vecchie scuole di magia gli scalini sono consumati da un lato solo. Chiunque li abbia saliti teneva una mano al muro.",
		"La conca in uno scalino è il registro più sincero che una scuola lasci: tanti piedi, quasi tutti stanchi, e tutti in salita.",
		"Scalini consumati. C'era sempre chi era in ritardo.",
	},
	["cls.mage.muse.w37.tower.015"] = {
		"si massaggia le ginocchia e maledice le scale a chiocciola.",
		"guarda in su, poi più su, come se la risposta stesse all'ultimo piano e la chiave al pianterreno.",
	},
	["cls.mage.muse.w37.tower.016"] = {
		"Ogni contea ha un mago da cui non va nessuno. Chiedi cos'ha fatto: salta fuori che fu scortese con un mugnaio.",
		"Chiedi a tre paesani perché evitano la vecchia torre. Ne escono nove motivi e un cugino.",
		"Un lume su una torre, e una valle intera fa il giro lungo.",
	},
	["cls.mage.muse.w37.tower.017"] = {
		"Il mago che tutti evitano: lo saprà? Forse pensa soltanto che la valle sia insolitamente tranquilla.",
		"Me lo figuro lassù, il mago solitario, che prova un saluto nel caso qualcuno bussi.",
		"Quarant'anni di gente che cambia strada. A un certo punto avrà pur comprato dei biscotti migliori.",
	},
	["cls.mage.muse.w37.tower.019"] = {
		"Le torri vuote non le deruba nessuno. I ragazzi arrivano alla porta e si ricordano di una commissione.",
		"Luce nella torre o niente luce nella torre? C'è chi in paese discute su cosa sia peggio.",
		"Una torre vuota? Tu bussa lo stesso.",
	},
	["cls.mage.muse.w37.tower.020"] = {
		"Quando crolla una scuola di magia se ne va prima il tetto, poi i muri, poi i nomi. Per ultimi, i segni degli esercizi sul pavimento.",
		"In una scuola in rovina guarda gli stipiti. Iniziali, incise in qualche ora noiosa. Durano più di tutto ciò che si insegnava dentro.",
		"Ogni scuola in rovina aveva una campana. Mi chiedo sempre chi l'abbia suonata l'ultima volta, e se l'abbia suonata come si deve.",
	},
	["cls.mage.muse.w37.tower.021"] = {
		"recita in ordine, adagio, i nomi delle vecchie scuole di magia, e dove ne manca una lascia uno spazio.",
		"comincia sottovoce un elenco di scuole perdute, arriva alla quarta, e le altre non le dice.",
	},
	["cls.mage.muse.w37.tower.022"] = {
		"Rovine con panche di pietra a semicerchio? Lì qualcuno insegnava. In ultima fila ci si divertiva di più.",
		"Muro nero, scolo nel pavimento, ganci per i secchi: una scuola del fuoco, e di gente assennata.",
	},
	["cls.mage.muse.w37.tower.023"] = {
		"Gli alti elfi, ho sentito, avvertono la mancanza della magia come uno scalino che non c'è: ogni volta, nello stesso punto.",
		"Perduta la loro grande fonte di magia, certi alti elfi si ammalarono per la mancanza. Lì ho dovuto interrompere la lettura.",
	},
	["cls.mage.muse.w37.tower.026"] = {
		"Kel'Thuzad aveva dei colleghi. Qualcuno gli sarà pur stato accanto a cena, e l'avrà trovato stanco. È a quel qualcuno che penso.",
		"Cos'avranno detto a Dalaran, una volta saputo di Kel'Thuzad? Che da un po' parlava poco, immagino. Si dice sempre così.",
	},
	["cls.mage.muse.w37.tower.027"] = {
		"Nessuno parte con l'idea di servire un lich. Prima è una domanda, poi una lettera, poi una risposta gentile, molto gentile.",
		"La strada peggiore del mestiere comincia quando ci si sente capiti. Finalmente qualcuno risponde.",
		"La prima lettera di un lich è sempre gentile.",
	},
	["cls.mage.muse.w37.tower.028"] = {
		"Una mente brillante smette di lamentarsi del lavoro? Va' a bussare.",
		"Trattali bene, quelli bravi e col muso lungo. Se non lo fai tu, lo farà qualcuno di peggio.",
		"Imposte chiuse, lettere senza risposta, umore splendido. È il momento di bussare.",
	},
	["cls.mage.muse.w37.tower.029"] = {
		"Le scuole tengono il conto degli apprendisti promossi. Per il resto, chiedi in cucina quante scodelle hanno messo via.",
		"Quando un apprendista non torna, il suo posto resta apparecchiato una settimana. Poi qualcuno accosta le panche.",
		"Un cappotto su un piolo, di una misura che non va bene a nessuno, e nessuno che voglia essere la persona che lo toglie.",
	},
	["cls.mage.muse.w37.tower.030"] = {
		"si sposta un poco, come per far posto su una panca a qualcuno di piccolo.",
		"dice piano un nome, come si chiama un bambino per cena, e non aspetta risposta.",
	},
	["cls.mage.muse.w37.tower.031"] = {
		"Si parte in due, si torna in due. La regola più vecchia di ogni scuola, e l'ha pagata qualcuno di piccolo.",
		"Chi manda fuori un apprendista da solo dovrebbe scrivere la lettera prima.",
		"Gli apprendisti vanno contati. All'andata e al ritorno.",
	},
	["cls.mage.muse.w37.tower.032"] = {
		"In certe città è vietato incantare le banderuole. Pensa a come si arriva a farci una legge.",
		"Ogni legge sulla magia, prima, era una strada con delle case.",
		"Niente incantesimi ai matrimoni. La regola c'è in tanti paesi, e nessuno vuole dirti il motivo.",
	},
	["cls.mage.muse.w37.tower.033"] = {
		"Metà delle leggi sulla magia vieta cose che nessuno sa fare. È una forma di fiducia.",
		"Ho sentito di una vecchia multa per chi ferma la marea con la magia. Sei monete d'argento. Sei, chi l'avrà stabilito?",
	},
	["cls.mage.muse.w37.tower.034"] = {
		"Chi ha pagato i grandi errori dei grandi maghi? Mugnai. Traghettatori. Gente che un mago non l'aveva mai visto.",
		"Il mago che ha sbagliato, di solito, ha una statua. Il villaggio ha una conca dove l'erba cresce un po' strana.",
		"Nei documenti c'è scritto «esito sfortunato». Il villaggio aveva una locanda, un mulino e un ponte.",
	},
	["cls.mage.muse.w37.tower.035"] = {
		"Se mai sbaglio di brutto un incantesimo, che il conto arrivi a me. La storia dice che va sempre a qualcun altro.",
		"A valle dell'errore di un mago ci abita sempre qualcuno. Informati su chi, prima di cominciare.",
	},
	["cls.mage.muse.w37.tower.036"] = {
		"sta per nominare un mago celebre, si ferma, e nomina invece il villaggio distrutto.",
		"racconta un'antica sciagura prima in cifre, e poi, più adagio, in persone.",
		"dice prima i nomi, e solo dopo la data.",
	},
	["cls.mage.muse.w37.tower.037"] = {
		"Dietro un vetro ogni reliquia sembra mansueta. Sul cartellino c'è scritto dormiente. Vorrei conoscere chi ha controllato.",
		"Le reliquie pericolose si mettono in mostra perché tutti vedano che sono ben chiuse. Nel vetro.",
		"Sul cartellino della reliquia: «uso ignoto». E allora chi ha deciso di metterla sul ripiano basso?",
	},
	["cls.mage.muse.w37.tower.038"] = {
		"Un pettine, una lente incrinata, una scarpa: ecco un grande mago, sotto vetro. La grandezza non è la parte che si conserva.",
		"Di quel mago hanno salvato il calamaio e perso le battute. Io avrei fatto cambio.",
		"Un secolo di fama. Poi una scarpa.",
	},
	["cls.mage.muse.w37.tower.039"] = {
		"Non picchiettare sul vetro delle reliquie. La buona educazione non c'entra.",
		"Tre serrature e un cordone intorno a una reliquia. Il cordone è per chi guarda. Le serrature danno verso l'interno.",
		"Sotto vetro? Allora ha dei precedenti.",
	},
	["cls.mage.muse.w37.tower.040"] = {
		"A forza di custodire un segreto, un ordine si scorda quale fosse. Allora custodisce tutto, compreso lo stanzino delle scope.",
		"Alla terza generazione fanno la guardia a una cassa chiusa e a una forte sensazione. È la sorte degli ordini segreti.",
		"A certi pericoli servivano uno steccato e un cartello. Hanno avuto una confraternita, un giuramento, e ai pastori nessuno ha detto niente.",
	},
	["cls.mage.muse.w37.tower.041"] = {
		"Chiedi a un vecchio soldato dei maghi in guerra. Ti parlerà di quello che asciugava gli stivali a tutti.",
		"Nei racconti dei soldati il mago arriva tardi oppure appena in tempo. Mai all'ora stabilita, e mai con un nome.",
		"Dei compagni caduti i soldati ricordano il nome. Dei maghi, «quello alto», o «quello a cui tremavano le mani».",
	},
	["cls.mage.muse.w37.tower.042"] = {
		"si porta un pugno al petto, per poco, in onore di chi non sta su nessun monumento.",
		"raddrizza la schiena, come al passaggio dei vecchi soldati.",
	},
	["cls.mage.muse.w37.tower.043"] = {
		"cita una cronaca con voce solenne, poi aggiunge con la propria la metà che manca.",
		"recita la versione ufficiale di una guerra tenendo una mano alzata, e la abbassa a ogni punto dubbio. Passa parecchio tempo giù.",
	},
	["cls.mage.muse.w37.tower.044"] = {
		"Guerre immense, e i bambini ci saltano già la corda, con quei nomi. Non so se sia un'offesa o la guarigione.",
		"Quanto dura un avvertimento? Quanto l'ultima persona che ha sentito l'odore del fumo.",
		"Dai sessant'anni a una catastrofe e diventa un bel posto per fare merenda.",
	},
	["cls.mage.muse.w37.tower.045"] = {
		"Giurano tutti di non dimenticare. Prova a chiedere l'anno.",
		"Sui monumenti c'è scritto «ricordate» a lettere enormi. Che cosa, in piccolo.",
		"Statua grande. Memoria corta.",
	},
	["cls.mage.muse.w37.tower.046"] = {
		"Ci sarà di certo una protezione magica che fa ancora la guardia a un cancello senza più mura. Nessuno l'ha avvisata. Spero ne vada fiera.",
		"Il mago è ossa, la porta è legna da ardere, e il sigillo continua a chiedere la parola d'ordine.",
		"Un sigillo non sa che la guerra è finita. Bisognerebbe andare a dirglielo, con garbo, nelle parole giuste.",
	},
	["cls.mage.muse.w37.tower.047"] = {
		"si ferma, con cortesia, come se un sigillo antichissimo avesse chiesto la parola d'ordine, e in cambio offre un lieve inchino.",
		"tiene un palmo a poca distanza dal nulla, come chi saluta una porta molto vecchia.",
	},
	["cls.mage.muse.w37.tower.048"] = {
		"Leggi anche il resoconto di chi ha perso. È più breve, e la grafia è peggiore. Avevano fretta.",
		"Quando una cronaca dice «qualche resistenza», domanda chi resisteva, e dove abitava.",
		"Gli scribi dei vincitori avevano l'inchiostro migliore. Questo posso dimostrarlo.",
	},
	["cls.mage.muse.w37.tower.049"] = {
		"Medivh: un mostro in una cronaca, una vittima nell'altra, un profeta nella terza. Un uomo solo, tre scribi, tre cene diverse.",
		"Di Medivh nessuno scrive con semplicità. Ogni cronista ha bisogno che sia stato qualcosa.",
	},
	["cls.mage.muse.w37.tutor.001"] = {
		"Prima lo spiego come l'ho capito io. Poi come lo disegnerei. La terza volta tiro fuori i fagioli. Alla quarta lo sto imparando anch'io.",
		"La prima spiegazione serve a me.",
		"Terza versione, con le mele. Quarta versione, con la verità: quel passaggio non l'ho mai guardato da vicino.",
	},
	["cls.mage.muse.w37.tutor.002"] = {
		"Quando una spiegazione affonda, riparto da un secchio. Un secchio l'hanno visto tutti.",
		"Immagina un secchio. No, abbi pazienza.",
		"Non hai idea di quanta strada si faccia con un solo secchio immaginario.",
	},
	["cls.mage.muse.w37.tutor.003"] = {
		"«Ovviamente» è una parola maleducata.",
		"Tre parole le vieterei in ogni aula: semplicemente, chiaramente, ovviamente. Ognuna chiude una faccia.",
	},
	["cls.mage.muse.w37.tutor.004"] = {
		"costruisce qualcosa di invisibile con le mani, lo guarda dalla parte di chi deve imparare e lo smonta per ricominciare da un altro lato.",
		"dispone nell'aria una spiegazione, prima questo, poi quest'altro, e si ferma al terzo pezzo, che non entra.",
		"sposta un oggetto invisibile da sinistra a destra, pianissimo, con la pazienza che si riserva a chi non ha capito.",
	},
	["cls.mage.muse.w37.tutor.005"] = {
		"Quando qualcuno finalmente capisce, c'è un attimo di quiete. La faccia smette di essere educata. Farei molta strada per vederlo.",
		"Quando è chiaro, le spalle lo sanno prima.",
	},
	["cls.mage.muse.w37.tutor.006"] = {
		"Perché si ferma? Lo potrebbe chiedere un bambino. E io, che su come comincia un incantesimo parlo fino a cena, resto lì.",
		"Una domanda su cento fa tacere l'aula intera, cattedra compresa. Per quella darei via le altre novantanove.",
		"La domanda buona entra chiedendo scusa.",
	},
	["cls.mage.muse.w37.tutor.007"] = {
		"Le domande stupide portatele a me. Quelle intelligenti, di solito, vogliono solo farsi ammirare.",
		"Le domande stupide mi portano via ore.",
	},
	["cls.mage.muse.w37.tutor.008"] = {
		"dice «non lo so» all'aria in tre toni diversi, e si tiene quello con meno scuse dentro.",
		"alza le spalle a palmi aperti, un gesto onesto, di quelli in cui ogni insegnante dovrebbe esercitarsi.",
	},
	["cls.mage.muse.w37.tutor.009"] = {
		"Per chi fa domande sto {g:tranquillo|tranquilla}. Terrei d'occhio chi dice «sì, chiaro» troppo in fretta e guarda la porta.",
		"In un allievo il silenzio può voler dire che ha capito o che sta affogando. Dalla cattedra sembrano uguali.",
		"In un'aula si affoga senza rumore.",
	},
	["cls.mage.muse.w37.tutor.010"] = {
		"«Domande?» è una pessima domanda. Meglio chiedere: «e se va storto, che fai?»",
		"A una classe non chiedere mai se è chiaro. Fallo rispiegare dal più distratto al più alto.",
	},
	["cls.mage.muse.w37.tutor.011"] = {
		"Comincia con un cenno, per educazione. Dopo ti tocca vivere come chi ha capito.",
		"Più aspetto a chiedere, più la domanda diventa semplice, e più mi vergogno.",
		"Quando tutti scrivono, scrivo anch'io. A volte sono perfino parole.",
	},
	["cls.mage.muse.w37.tutor.012"] = {
		"Metti due maghi allo stesso tavolo e conta quanto ci mettono a dire «no, ma».",
		"A un certo tipo di mago fai una domanda, e ti racconta la storia delle domande.",
		"Bel discorso. Che cosa è dimostrato?",
	},
	["cls.mage.muse.w37.tutor.013"] = {
		"annuisce a un lungo discorso che nessun altro sente, in attesa del punto in cui infilare una parola.",
		"alza la mano per parlare, la abbassa, la rialza, come accanto a un collega che non la smette mai.",
	},
	["cls.mage.muse.w37.tutor.014"] = {
		"recita a fior di labbra le due parti di una discussione, e sembra dar ragione alla seconda.",
		"mormora mezza frase, aspetta giusto il tempo di un'interruzione e la finisce con calma soddisfazione.",
	},
	["cls.mage.muse.w37.tutor.015"] = {
		"Il maestro prima incassa e poi dice «esercitati». Gran bel mestiere.",
		"Con quello che chiede un maestro, il minimo è una dimostrazione che riesca.",
		"Le parole più care: «adesso fallo tu».",
	},
	["cls.mage.muse.w37.tutor.016"] = {
		"«Non orribile». Per un mago è amore.",
		"«I tuoi errori sono ben distribuiti». È un complimento. Pare che non si capisca.",
		"I maghi i complimenti li misurano: «meglio, di un terzo circa».",
	},
	["cls.mage.muse.w37.tutor.017"] = {
		"Una parola buona, anche detta male, può tenere su qualcuno per mesi. Dovrei dirne di più ad alta voce.",
		"Il lavoro ben fatto lo noto. Non lo dico.",
		"Penso «ben fatto» e dico «occhio a sinistra». E qualcuno se ne va portandosi dietro solo la sinistra.",
	},
	["cls.mage.muse.w37.tutor.018"] = {
		"prova sottovoce una parola di lode, la trova rigida e ne prova una più corta.",
		"forma le parole «ben fatto» senza voce, come si prova un gradino che potrebbe scricchiolare.",
	},
	["cls.mage.muse.w37.tutor.019"] = {
		"Insegna a contare a un bambino, e da quel momento le scale non sono più soltanto scale.",
		"I bambini che contano fino a venti saltano il quindici. Tutti. Vorrei tanto scoprire che cosa ha fatto il quindici.",
		"Cinque dita piccole. Poi, un'altra mano!",
	},
	["cls.mage.muse.w37.tutor.020"] = {
		"Ad accendere una candela un bambino ci mette un attimo. A restarle accanto finché lo stoppino è freddo, molto di più.",
		"Accendere, lo vogliono fare tutti i bambini. Il compito di spegnere lo darei a quello di cui mi fido di più.",
	},
	["cls.mage.muse.w37.tutor.021"] = {
		"Per insegnare ad aspettare, aspetta.",
		"«Quanto dura un pochino?» Sul tempo è l'unica domanda seria. Io rispondo: quaranta, contando piano.",
	},
	["cls.mage.muse.w37.tutor.022"] = {
		"mostra tre dita, poi quattro, poi tre, come si fa per capire se un bambino segue o tira a indovinare.",
		"abbassa una mano più o meno all'altezza di una testa piccola, e la tiene lì un momento, col palmo in giù.",
	},
	["cls.mage.muse.w37.tutor.023"] = {
		"La migliore scusa che conosca per i compiti non fatti: «li avevo scritti sul ghiaccio, e la strada era lunga».",
		"«È bruciato», in questo mestiere, è una scusa credibile. Così la usano tutti, anche chi studia il gelo.",
		"Certe scuse costano più del compito.",
	},
	["cls.mage.muse.w37.tutor.024"] = {
		"ripete dieci volte lo stesso esercizio con le dita, salta dal sei al nove e controlla se qualcuno se n'è accorto.",
		"allunga le dita una per una, con diligenza, come un allievo che fa i compiti all'ultimo momento.",
	},
	["cls.mage.muse.w37.tutor.025"] = {
		"Alla lavagna la mia scrittura parte dritta e finisce vicino al pavimento.",
		"Su ogni lavagna la cosa importante sta nell'ultimo palmo, minuscola e in discesa.",
		"Da una lavagna si legge la giornata di chi insegna: maiuscole in alto, disperazione nell'angolo in basso.",
	},
	["cls.mage.muse.w37.tutor.026"] = {
		"cancella una lavagna invisibile con la manica, a gesti larghi e stanchi, e salta due volte lo stesso angolo.",
		"si spazzola i polsini come fanno i maestri, davanti, dietro, davanti, per una polvere che non c'è.",
	},
	["cls.mage.muse.w37.tutor.027"] = {
		"Una lavagna illeggibile è un mobile.",
		"Scrivi grande. In fondo c'è sempre uno che non vede, e non lo dirà mai.",
	},
	["cls.mage.muse.w37.tutor.028"] = {
		"Chi è più veloce di me chiede aiuto, e mi scopro a spiegare un po' peggio di come saprei. Brutta cosa, scoprirsi così.",
		"L'invidia ha la voce bassa e ottime maniere. Dice: lascia che ci arrivino da soli.",
		"Quello che a me costa un mese, a un altro costa un pomeriggio. Sorrido. È un sorriso che pesa.",
	},
	["cls.mage.muse.w37.tutor.029"] = {
		"Chi ha talento dovrebbe essere costretto a faticare in pubblico su qualcosa. I bottoni, per esempio.",
		"Talento, sì. Ma il cappello lo trova?",
	},
	["cls.mage.muse.w37.tutor.030"] = {
		"Che mi superino. Non sono un soffitto.",
		"Il mestiere, a guardarlo tutto, è gente che viene superata, uno dopo l'altro, e qualcuno saluta con la mano.",
	},
	["cls.mage.muse.w37.tutor.031"] = {
		"Un cuoco capisce che l'olio è pronto dal rumore di una goccia. A me servirebbero tre strumenti, e la cena sarebbe finita.",
		"Chiedi a un campanaro come fa a contare e risponde: con le ginocchia. Chiedigli in che senso, e va a suonare.",
		"I fabbri leggono il calore dal colore del ferro e non sanno dirti la regola. La regola li farebbe solo rallentare.",
	},
	["cls.mage.muse.w37.tutor.032"] = {
		"Vuoi imparare a prendere i tempi? Guarda chi gira frittelle per quaranta persone.",
		"In fatto di proporzioni, il miglior insegnante è chiunque abbia mai allungato uno stufato per un ospite in più.",
	},
	["cls.mage.muse.w37.tutor.033"] = {
		"Chi non ha studiato si scusa, prima di dirmi una cosa vera. Vorrei che non lo facesse. A prendere appunti dovrei essere io.",
		"«Io non ho studiato», cominciano, e poi arriva l'unica cosa degna d'ascolto di tutta la settimana.",
	},
	["cls.mage.muse.w37.tutor.034"] = {
		"Un giorno un allievo smette di guardarti prima di cominciare. Dovresti esserne felice. Lo sei. Però continui a guardargli le mani.",
		"L'ultima cosa da insegnare è il congedo, e chi fa fatica è il maestro.",
		"Smettono di chiedere. Che silenzio.",
	},
	["cls.mage.muse.w37.tutor.035"] = {
		"solleva appena una mano, come per aiutare, e la lascia scendere piano.",
		"guarda lontano come si guarda qualcuno che se la cava benissimo e non si volta.",
	},
	["cls.mage.muse.w37.tutor.036"] = {
		"Se alla fine un allievo ha ancora bisogno di te, gli hai insegnato soltanto te.",
		"I buoni allievi vanno. I cattivi ti citano.",
	},
	["cls.mage.muse.w37.tutor.037"] = {
		"Se a un apprendista tremano le mani, chiedigli del pranzo. Quando si è ricordato dei fagioli, le mani sono ferme.",
		"Per un apprendista spaventato: sedersi, nominare cinque cose che non siano magiche, poi cominciare.",
		"A chi ha paura non dire mai di calmarsi. Dagli qualcosa da tenere.",
	},
	["cls.mage.muse.w37.tutor.038"] = {
		"Controllo, poi controllo di aver controllato, poi non ricordo più quale delle due cose venisse prima.",
		"Scrupoli, li chiamano. Che gentilezza.",
		"E se a tutti avessero spiegato una cosa importante, proprio mentre ero {g:distratto|distratta}?",
	},
	["cls.mage.muse.w37.tutor.039"] = {
		"Chi ha paura diventa un buon mago, se nessuno lo fa vergognare. Guarda due volte, e quello che può uccidere merita un secondo sguardo.",
		"Datemi l'allievo che trema.",
	},
	["cls.mage.muse.w37.tutor.040"] = {
		"recita qualcosa con voce piccola e uguale, come si raccomanda agli apprendisti prima di un lavoro delicato.",
		"ripassa sottovoce un breve elenco, spunta ogni voce, e ricomincia dalla prima.",
	},
	["cls.mage.muse.w37.tutor.041"] = {
		"Arcimago, Gran Magistro, Custode di non so che. Splendido. Una scala la sai reggere?",
		"Titolo lungo, opere poche.",
		"Chiamami come ti pare, purché tu abbia letto le istruzioni.",
	},
	["cls.mage.muse.w37.tutor.042"] = {
		"Chi pretende il «Maestro» di solito si guarda intorno quando lo dici, per vedere chi ha sentito.",
		"I maestri veri rispondono anche al titolo sbagliato e non se ne accorgono: hanno la testa sul problema.",
	},
	["cls.mage.muse.w37.tutor.043"] = {
		"prova a presentarsi con tre titoli, poi due, poi col solo nome, e si tiene il nome.",
		"abbozza un inchino solenne, di quelli che vanno insieme a un titolo, e lo lascia a metà con un mezzo sorriso.",
	},
	["cls.mage.muse.w37.tutor.044"] = {
		"Sono capace di passare una giornata intera a non fare una domanda da un minuto. Il conto l'ho fatto. Non chiedo lo stesso.",
		"«Mi daresti un'occhiata a questo?» Sei parole, e per evitarle farei un miglio a piedi.",
		"Quando chiedo aiuto inciampo sempre.",
	},
	["cls.mage.muse.w37.tutor.045"] = {
		"Chi mi ricontrolla? Qualcuno di sgarbato.",
		"Quattro occhi vedono meglio di due. Due devono essere diffidenti.",
	},
	["cls.mage.muse.w37.tutor.046"] = {
		"si schiarisce la voce, si mette in faccia una domanda e non chiede niente.",
		"prepara una richiesta in silenzio. Si vede il momento esatto in cui toglie «scusa il disturbo».",
	},
	["cls.mage.muse.w37.tutor.047"] = {
		"Mostri a qualcuno come si fa, e quello va e lo fa, e tu non ci sei. Insegnare è questo. Mi spaventa il giusto.",
		"Dai a uno un martello, e gli hai dato un martello. Insegnagli questo, e gli hai dato tutte le porte della via.",
		"Prima di insegnare una cosa che può uccidere, vorrei vedere come trattano chi porta i piatti in tavola.",
	},
	["cls.mage.muse.w37.tutor.048"] = {
		"Qualcuno, un tempo, insegnò a un altro a scagliare il fuoco. Spero che ci abbia pensato, prima e dopo.",
		"Chi per primo affidò questo mestiere ad altre mani deve aver taciuto un momento, prima di parlare. Mi piace crederlo.",
	},
	["cls.mage.muse.w37.tutor.049"] = {
		"Di quello che insegno rispondo due volte: quando lo imparano e quando lo usano.",
		"Insegnalo piano. Lo useranno in fretta.",
	},
	["cls.mage.muse.w37.tutor.050"] = {
		"Dietro ogni mio gesto c'è una fila di persone che se lo sono mostrato a vicenda, indietro fino a chi non aveva nessuno a cui chiedere.",
		"Una lunga fila di sconosciuti pazienti ha portato tutto questo fino alle mie mani, e nessuno di loro sapeva dove andasse.",
	},
	["cls.mage.muse.w37.tutor.051"] = {
		"rigira una mano e con l'altra ne corregge piano le dita, come si fa con chi impara, senza una parola.",
		"aspetta a mani ferme, con la pazienza di chi lascia che un altro finisca il suo sbaglio.",
	},
]==])
