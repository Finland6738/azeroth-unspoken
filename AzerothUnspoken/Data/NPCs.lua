-- Registro curato degli NPC (S6c, condiviso con S8 "NPC Alive") e tendenze deboli dell'interlocutore.
-- Solo dati: li legge Systems/Interlocutor.lua (NS:RegisterNPCs, NS:RegisterTendencies).
--
-- NPC per npcID (il sesto campo del GUID "Creature-0-..."): ruolo, temperamento, morale, obiettivi, modo di parlare.
-- Fonte 3 della lista di priorità: valgono di meno di ciò che sceglie l'utente e del profilo Total RP 3, di più del
-- ruolo ricavato da un'interazione. Gli npcID vengono dalla numerazione di Classic Era e NON sono ancora verificati nel
-- client Forever: se un numero non corrisponde, la voce semplicemente non scatta (nessun danno). La prova si fa in
-- gioco con `/au who` davanti all'NPC (docs/G1_checklist.md). La personalità qui è un'interpretazione atmosferica
-- dell'addon, non lore: per i personaggi canonici si dice solo il ruolo (GDD §5.4).
-- N2 (#214): `race` is the game token (Human, Dwarf, NightElf, Scourge...) and gives the race factor of the temperament
-- (Data/Relationships.lua `temperament.races`: long-lived peoples warm and forget slowly). `warmth` (a multiplier on the
-- relationship gains) and `forget` (a multiplier on the slow loss of familiarity) are curated overrides: `warmth`
-- replaces the default of the role and the personality, the race factor still applies. Narration only.
local ADDON, NS = ...

NS:RegisterNPCs({
	pack = "base_npcs",
	-- locandieri e osti delle prime zone
	[295] = { name = "Innkeeper Farley", role = "innkeeper", temperament = "cheerful", speech = "jovial", goals = "profit", race = "Human" },
	[6740] = { name = "Innkeeper Allison", role = "innkeeper", speech = "warm", goals = "profit", race = "Human" },
	[5111] = { name = "Innkeeper Firebrew", role = "innkeeper", temperament = "cheerful", speech = "jovial", race = "Dwarf" },
	[6929] = { name = "Innkeeper Gryshka", role = "innkeeper", temperament = "gruff", speech = "terse", goals = "profit", race = "Orc" },
	[6746] = { name = "Innkeeper Pala", role = "innkeeper", temperament = "stoic", speech = "warm", race = "Tauren" },
	[5688] = { name = "Innkeeper Renee", role = "innkeeper", temperament = "melancholic", speech = "plain", race = "Scourge" },
	-- SKY-1: the innkeeper of Valanaar, on Zephras Isle (an ID of the Forever client, from warcraft.wiki.gg; not checked in
	-- game): only the role
	[255940] = { name = "Donaal Downbreeze", role = "innkeeper", race = "Skyborne" },
	-- guardie e ufficiali di villaggio
	[240] = { name = "Marshal Dughan", role = "guard", temperament = "resolute", speech = "formal", goals = "duty", race = "Human" },
	-- the young deputy who greets every newcomer is quicker to warm than a guard on the walls
	[823] = { name = "Deputy Willem", role = "guard", speech = "formal", goals = "duty", race = "Human", warmth = 1 },
	-- blacksmiths: gruff, slow to warm (a number of Classic Era, to verify in game like the others)
	[514] = { name = "Smith Argus", role = "merchant", temperament = "gruff", speech = "terse", goals = "profit", race = "Human" },
	-- N6 (#218): the weaponsmith of Goldshire, the rival forge of Smith Argus (only the role)
	[54] = { name = "Corina Steele", role = "merchant", race = "Human" },
	-- guardie di città (S8): solo il ruolo, perché il registro le riconosce con certezza per npcID; nessun carattere
	-- inventato. Numeri della numerazione di Classic Era, da verificare in gioco con `/au who` (issue #36)
	[68] = { name = "Stormwind City Guard", role = "guard", race = "Human" },
	[5595] = { name = "Ironforge Guard", role = "guard", race = "Dwarf" },
	[3296] = { name = "Orgrimmar Grunt", role = "guard", race = "Orc" },
	-- capi delle capitali: solo il ruolo
	[1748] = { name = "Highlord Bolvar Fordragon", role = "leader", race = "Human" },
	[2784] = { name = "King Magni Bronzebeard", role = "leader", race = "Dwarf" },
	[7999] = { name = "Tyrande Whisperwind", role = "leader", race = "NightElf" },
	[4949] = { name = "Thrall", role = "leader", race = "Orc" },
	[3057] = { name = "Cairne Bloodhoof", role = "leader", race = "Tauren" },
	-- SKY-1: the Grand Skyseer of the Windshapers (three IDs in the sources). The Supreme Magister of the High Order,
	-- Elaadrin Evengale, and the High Elder, Talaanis Shadowsong, have no known ID yet
	[251968] = { name = "Ayessa Dawnsinger", role = "leader", race = "Skyborne" },
	[253813] = { name = "Ayessa Dawnsinger", role = "leader", race = "Skyborne" },
	[253849] = { name = "Ayessa Dawnsinger", role = "leader", race = "Skyborne" },
	[10181] = { name = "Lady Sylvanas Windrunner", role = "leader" },
})

-- N6 (#218): rivalries between NPCs, in pairs (both ways). Growing close to one makes the other notice: a jealous or an
-- ironic private line and a little less warmth from them (Data/Relationships.lua `rivalries`). Narration only. These
-- are the addon's own atmospheric reading of neighbours in the same trade, never a lore claim (GDD §5.4): innkeepers
-- who compete for the same travellers, two smiths of one village. `kind`: trade | craft | lore. The npcIDs come from
-- the Classic Era numbering and are not verified in Forever (`/au who` in game): a wrong number simply never fires.
NS:RegisterRivalries({
	pack = "base_rivals",
	{ 295, 6740, kind = "trade" },    -- Innkeeper Farley (Goldshire) and Innkeeper Allison (Stormwind)
	{ 5111, 1247, kind = "trade" },   -- Innkeeper Firebrew (Ironforge) and Innkeeper Belm (Kharanos)
	{ 6929, 6928, kind = "trade" },   -- Innkeeper Gryshka (Orgrimmar) and Innkeeper Grosk (Razor Hill)
	{ 6746, 6747, kind = "trade" },   -- Innkeeper Pala (Thunder Bluff) and Innkeeper Kauth (Bloodhoof Village)
	{ 5688, 6741, kind = "trade" },   -- Innkeeper Renee (Brill) and Innkeeper Norman (Undercity)
	{ 514, 54, kind = "craft" },      -- Smith Argus and Corina Steele, the two forges of Goldshire
})

-- Tendenze DEBOLI (fonte 5): solo un piccolo aumento di peso per le frasi con il tag corrispondente
-- (Interlocutor.TENDENCY_MATCH), mai un valore di ctx.other, mai una condizione, mai una morale.
-- La razza e la fazione restano vuote di proposito: nell'ambientazione ogni popolo ha individui di ogni carattere,
-- e il GDD (§5.4) esclude decisioni morali per razza, fazione o classe. La classe suggerisce appena che cosa una
-- persona insegue, per mestiere; un pacchetto può aggiungerne con NS:RegisterTendencies.
NS:RegisterTendencies({
	class = {
		PRIEST = { goals = "faith" },
		PALADIN = { goals = "duty" },
		MAGE = { goals = "knowledge" },
		WARLOCK = { goals = "power" },
		DRUID = { goals = "peace" },
		SHAMAN = { goals = "peace" },
		WARRIOR = { goals = "glory" },
		HUNTER = { goals = "freedom" },
		ROGUE = { goals = "profit" },
	},
	race = {},
	faction = {},
})
