-- Base texts in itIT, ADR 0063: Races/Skyborne. One source per pack, context "race:skyborne": built at login only for a character of this race (LANG-2); the rules are in Data/Registry*.lua of the base addon.
local NS = AzerothUnspoken   -- language pack (LoadOnDemand, #85): the base addon is loaded first

NS:RegisterContextTexts("race:skyborne", "itIT", "base_combat", [==[
	["race.skyborne.battle.sky1.001"] = {
		"Il vento alle spalle, e tu davanti. Mi basta!",
		"Ho imparato a combattere a un passo dall'orlo del cielo. Tu non mi spaventi!",
	},
	["race.skyborne.lowhp.sky1.001"] = {
		"Non qui. Chi saprebbe, quaggiù, che devono darmi al vento?",
		"Respira. C'è più aria di così. Ce n'è sempre stata di più.",
	},
	["race.skyborne.victory.sky1.001"] = {
		"Va' lieve. Il vento prende tutti, alla fine.",
		"È finita. Il resto lo tenga il vento.",
	},
]==])

NS:RegisterContextTexts("race:skyborne", "itIT", "base_exploration", [==[
	["race.skyborne.muse.sky1.001"] = {
		"Dove sono {g:cresciuto|cresciuta} la terra aveva un bordo, e si imparava presto fin dove era prudente andare. Quaggiù continua e basta.",
		"Quaggiù nessuno cerca il bordo prima di sedersi. Non c'è nessun bordo. Io lo cerco lo stesso.",
	},
	["race.skyborne.muse.sky1.002"] = {
		"Cosa darei per una mela delle tempeste. Una come si deve, appena staccata dal ramo.",
		"Qui mi chiedono da dove vengo e io indico in alto. Si fa prima, e non serve mai a niente.",
	},
	["race.skyborne.muse.sky1.003"] = {
		"A casa le cose antiche non sono di nessuno. Se ne ha cura per un po', poi si passano a qualcun altro. Qui ci mettono le serrature.",
		"Mi hanno insegnato che un cimelio è di tutti quelli che verranno dopo. Cerco di trattare così anche le strade prese in prestito.",
	},
	["race.skyborne.muse.sky1.004"] = {
		"I miei anziani mi hanno insegnato a chiedere prima al vento. Ha smesso di rispondere qualche anno fa. Io chiedo ancora.",
		"Gli spiriti del vento hanno taciuto, e non abbiamo mai saputo perché. Quando parliamo, una pausa per loro la lasciamo ancora.",
	},
	["race.skyborne.muse.sky1.005"] = {
		"I magister da cui discendiamo leggevano le linee di faglia come i marinai leggono le stelle. Quaggiù mi basterebbe saper leggere qualcosa.",
		"Diecimila anni di appunti scrupolosi, e non una pagina su come si attraversa un campo pieno di fango.",
	},
]==])

NS:RegisterContextTexts("race:skyborne", "itIT", "base_social", [==[
	["race.skyborne.farewell.sky1.001"] = {
		"Che i venti ti guidino.",
		"Buona strada. E se il vento gira, gira con lui.",
	},
	["race.skyborne.greet.sky1.001"] = {
		"I venti siano con te.",
		"Saluti di burrasca. Da dove vengo io si dice così.",
	},
]==])

NS:RegisterContextTexts("race:skyborne", "itIT", "base_world", [==[
	["race.skyborne.quest_complete.sky1.001"] = {
		"Fatto. A casa gli anziani l'avrebbero prima messo ai voti.",
		"Ecco, finito. Di' pure che {g:è stato l'elfo|è stata l'elfa} che indica il cielo quando si parla di casa.",
	},
]==])
