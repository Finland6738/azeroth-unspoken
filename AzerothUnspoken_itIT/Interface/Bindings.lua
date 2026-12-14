-- Azeroth Unspoken: i nomi dei tasti in italiano (ADR 0063 §7). Seguono la lingua scelta nell'addon, non quella del
-- client: il nucleo imposta i nomi inglesi, NS:ApplyBindingNames mette questi quando l'italiano è la lingua in uso.
local NS = AzerothUnspoken   -- the Italian folder (LoadOnDemand, ADR 0063): the core is loaded first

NS:RegisterLanguage("it", {
	bindings = {
		SPEAK = "Conferma e pronuncia la frase proposta (o improvvisa)",
		PAUSE = "Pausa immediata del narratore (attiva/disattiva)",
		REROLL = "Cambia la frase proposta con un'altra",
		NPC = "Dialogo con l'NPC (apri/chiudi)",
		DISCARD = "Scarta la frase proposta",
		EDIT = "Modifica la frase proposta (mai in combattimento)",
		CHANNEL = "Canale successivo per la frase proposta",
		HISTORY = "Cronologia del narratore (apri/chiudi)",
		JOURNAL = "Diario (apri/chiudi)",
		RELATIONS = "Relazioni (apri/chiudi)",
		SOUL = "Anima (apri/chiudi)",
		SETTINGS = "Impostazioni (apri/chiudi)",
		ANSWER1 = "Dialogo con l'NPC: risposta 1",
		ANSWER2 = "Dialogo con l'NPC: risposta 2",
		ANSWER3 = "Dialogo con l'NPC: risposta 3",
		ANSWER4 = "Dialogo con l'NPC: risposta 4",
		ANSWER5 = "Dialogo con l'NPC: risposta 5",
		WHEEL = "Ruota delle emote (tieni premuto, rilascia per scegliere)",
		WHEEL_NEXT = "Ruota delle emote: preset successivo",
	},
})
