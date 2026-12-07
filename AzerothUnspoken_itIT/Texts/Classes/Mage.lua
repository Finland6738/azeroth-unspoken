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
		"Dalaran se ne sta sotto la sua cupola, si dice, a ripararsi dietro lo scudo. Un giorno vorrei vederla, anche solo da fuori.",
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
]==])
