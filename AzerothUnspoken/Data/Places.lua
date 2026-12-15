-- Luoghi dell'era di Forever (S6c, GDD §7.2): tag e temi di zone, sottozone, capitali, dungeon, incursioni e campi di
-- battaglia. Solo dati: li legge Systems/Place.lua (NS:RegisterPlaces), che costruisce ctx.place.
--
-- Chiavi: il NOME del client inglese (quello di GetRealZoneText / GetInstanceInfo nel client dell'utente).
-- `map` è l'uiMapID di C_Map.GetBestMapForUnit e `id` l'instanceID di GetInstanceInfo. I numeri vengono dalla
-- numerazione di Classic Era e NON sono ancora verificati nel client Forever (build 70658): finché una voce non ha
-- `verified = true`, il luogo si riconosce per nome e il numero serve solo come ultimo ripiego (vedi Place:Lookup).
-- La prova si fa in gioco con `/au place`, che mostra mapID e instanceID letti dal client (docs/G1_checklist.md).
--
-- Campi: tags (atmosfera e temi), mood (atmosfera principale, come NS:RegisterZoneMoods), continent (kalimdor |
-- eastern | zephras), region (the region whose folder holds the packs, if it is not the continent: ADR 0066), faction (chi governa il luogo: Alliance | Horde; assente = conteso o neutrale), capital (true),
-- kind (solo istanze: party | raid | pvp | arena), area (C0, ADR 0048: the area whose regional packs are built while
-- the character is in the zone; absent = the zone's own name in lower-case letters, "Elwynn Forest" -> "elwynnforest";
-- a capital shares the area of the zone around it). Le frasi chiedono i tag con `place = { tags = { ... } }`.
-- Regola del GDD §5.4: i tag descrivono l'atmosfera, non affermano fatti di lore.
local ADDON, NS = ...

NS:RegisterPlaces({
	pack = "base_places",
	continents = { [1414] = "kalimdor", [1415] = "eastern" },
	zones = {
		-- Regni Orientali
		["Elwynn Forest"] = { map = 1429, continent = "eastern", faction = "Alliance", tags = { "forest", "farmland" } },
		["Westfall"] = { map = 1436, continent = "eastern", faction = "Alliance", tags = { "plains", "farmland", "coast" } },
		["Redridge Mountains"] = { map = 1433, continent = "eastern", tags = { "mountain", "wilds" } },
		["Duskwood"] = { map = 1431, continent = "eastern", tags = { "dark", "forest", "cursed" } },
		["Dun Morogh"] = { map = 1426, continent = "eastern", faction = "Alliance", tags = { "snow", "mountain", "dwarven" } },
		["Loch Modan"] = { map = 1432, continent = "eastern", faction = "Alliance", tags = { "mountain", "dwarven" } },
		["Wetlands"] = { map = 1437, continent = "eastern", tags = { "swamp", "wilds" } },
		["Tirisfal Glades"] = { map = 1420, continent = "eastern", faction = "Horde", tags = { "dark", "forsaken", "farmland" } },
		["Silverpine Forest"] = { map = 1421, continent = "eastern", faction = "Horde", tags = { "dark", "forest" } },
		["Hillsbrad Foothills"] = { map = 1424, continent = "eastern", tags = { "plains", "farmland" } },
		["Alterac Mountains"] = { map = 1416, continent = "eastern", tags = { "snow", "mountain", "ruin" } },
		["Arathi Highlands"] = { map = 1417, continent = "eastern", tags = { "plains", "ruin" } },
		["The Hinterlands"] = { map = 1425, continent = "eastern", tags = { "forest", "wilds", "troll" } },
		["Western Plaguelands"] = { map = 1422, continent = "eastern", tags = { "plague", "cursed", "farmland" } },
		["Eastern Plaguelands"] = { map = 1423, continent = "eastern", tags = { "plague", "cursed", "undead" } },
		["Badlands"] = { map = 1418, continent = "eastern", tags = { "desert", "wilds" } },
		["Searing Gorge"] = { map = 1427, continent = "eastern", tags = { "fire", "mountain" } },
		["Burning Steppes"] = { map = 1428, continent = "eastern", tags = { "fire", "wilds" } },
		["Deadwind Pass"] = { map = 1430, continent = "eastern", tags = { "dark", "mountain", "cursed" } },
		["Swamp of Sorrows"] = { map = 1435, continent = "eastern", tags = { "swamp", "ruin" } },
		["Blasted Lands"] = { map = 1419, continent = "eastern", tags = { "fire", "wilds", "cursed" } },
		["Stranglethorn Vale"] = { map = 1434, continent = "eastern", tags = { "jungle", "coast", "troll" } },
		-- PLACES-1 (ADR 0067): the zones WoW Forever adds. Map numbers, names and "contested" from the client tables of
		-- build 1.60.1.71427 (UiMap, AreaTable: no faction), not checked in game. Redridge and Duskwood above are
		-- contested for the same table: in Classic they were the Alliance's.
		["Riverglades"] = { map = 2548, continent = "eastern", tags = { "plains", "farmland", "coast" } },
		-- Dalaran has no uiMapID: the client gives the map of the Alterac Mountains or none. Its name may come as the zone
		-- or as a subzone of Alterac, and `zone = "Dalaran"` is true of both. It shares Alterac's area, so its lines are in
		-- that pack. No mood: a city under repair is neither a city like the capitals nor a ruin.
		["Dalaran"] = { continent = "eastern", area = "alteracmountains", tags = { "human", "arcane" } },
		["Stormwind City"] = { map = 1453, continent = "eastern", faction = "Alliance", capital = true, area = "elwynnforest", tags = { "capital", "human", "port" } },
		["Ironforge"] = { map = 1455, continent = "eastern", faction = "Alliance", capital = true, area = "dunmorogh", tags = { "capital", "dwarven", "mountain" } },
		["Undercity"] = { map = 1458, continent = "eastern", faction = "Horde", capital = true, area = "tirisfalglades", tags = { "capital", "forsaken", "dark" } },
		-- Kalimdor
		["Durotar"] = { map = 1411, continent = "kalimdor", faction = "Horde", tags = { "desert", "orcish" } },
		["Mulgore"] = { map = 1412, continent = "kalimdor", faction = "Horde", tags = { "plains", "tauren" } },
		["The Barrens"] = { map = 1413, continent = "kalimdor", faction = "Horde", tags = { "plains", "wilds" } },
		["Teldrassil"] = { map = 1438, continent = "kalimdor", faction = "Alliance", tags = { "forest", "elven", "sacred" } },
		["Darkshore"] = { map = 1439, continent = "kalimdor", faction = "Alliance", tags = { "coast", "forest", "elven", "ruin" } },
		["Ashenvale"] = { map = 1440, continent = "kalimdor", tags = { "forest", "elven" } },
		["Stonetalon Mountains"] = { map = 1442, continent = "kalimdor", tags = { "mountain", "wilds" } },
		["Thousand Needles"] = { map = 1441, continent = "kalimdor", tags = { "desert", "mountain" } },
		["Desolace"] = { map = 1443, continent = "kalimdor", tags = { "ruin", "wilds" } },
		["Feralas"] = { map = 1444, continent = "kalimdor", tags = { "forest", "elven", "ruin" } },
		["Dustwallow Marsh"] = { map = 1445, continent = "kalimdor", tags = { "swamp", "coast" } },
		["Tanaris"] = { map = 1446, continent = "kalimdor", tags = { "desert", "ruin" } },
		["Azshara"] = { map = 1447, continent = "kalimdor", tags = { "ruin", "coast", "elven" } },
		["Felwood"] = { map = 1448, continent = "kalimdor", tags = { "dark", "forest", "cursed" } },
		["Un'Goro Crater"] = { map = 1449, continent = "kalimdor", tags = { "jungle", "wilds" } },
		["Moonglade"] = { map = 1450, continent = "kalimdor", tags = { "sacred", "forest" } },
		["Silithus"] = { map = 1451, continent = "kalimdor", tags = { "desert", "cursed" } },
		["Winterspring"] = { map = 1452, continent = "kalimdor", tags = { "snow", "mountain", "wilds" } },
		["Shen'dralas"] = { map = 2652, continent = "kalimdor", tags = { "ruin", "elven" } },
		["Mount Hyjal"] = { map = 2482, continent = "kalimdor", tags = { "mountain", "forest", "elven", "sacred" } },
		["Orgrimmar"] = { map = 1454, continent = "kalimdor", faction = "Horde", capital = true, area = "durotar", tags = { "capital", "orcish", "desert" } },
		["Thunder Bluff"] = { map = 1456, continent = "kalimdor", faction = "Horde", capital = true, area = "mulgore", tags = { "capital", "tauren", "plains" } },
		["Darnassus"] = { map = 1457, continent = "kalimdor", faction = "Alliance", capital = true, area = "teldrassil", tags = { "capital", "elven", "sacred" } },
		-- SKY-1 (ADR 0066): the floating island of the Skyborne, levels 1-12, open to both factions (a sanctuary in the
		-- sources; the client says it). It belongs to neither continent, so its `continent` is its own and `region` says
		-- which folder holds its packs. Map number from the client tables of build 1.60.1, not checked in game. No mood:
		-- none of those the lines know (plains, mountain, forest...) is true of an island in the sky. Its capital,
		-- Valanaar, is a subzone (Data/Landmarks.lua).
		["Zephras Isle"] = { map = 2521, continent = "zephras", region = "kalimdor", tags = { "elven", "wilds" } },
	},
	-- sottozone con un'atmosfera propria: le città neutrali e i porti (i tag si aggiungono a quelli della zona)
	subzones = {
		["Booty Bay"] = { tags = { "port", "town", "neutral" } },
		["Ratchet"] = { tags = { "port", "town", "neutral" } },
		["Gadgetzan"] = { tags = { "town", "neutral" } },
		["Everlook"] = { tags = { "town", "neutral" } },
		["Cenarion Hold"] = { tags = { "town", "neutral" } },
		["Goldshire"] = { tags = { "town" } },
		["Lion's Pride Inn"] = { tags = { "inn" } },
		["Razor Hill"] = { tags = { "town" } },
		["The Crossroads"] = { tags = { "town" } },
		["Light's Hope Chapel"] = { tags = { "sacred", "neutral" } },
		["Nijel's Point"] = { tags = { "town" } },
		-- PLACES-1: the refuge of Un'Goro keeps both factions' flight masters (client table TaxiNodes); the port of the
		-- Riverglades is the goblins', the other two are the Horde's and the Alliance's
		["Marshal's Refuge"] = { tags = { "neutral" } },
		["Powderfuse Port"] = { tags = { "port", "town", "neutral" } },
		["Rog'mar"] = { tags = { "town" } },
		["Farholde Keep"] = { tags = { "town" } },
	},
	instances = {
		-- dungeon
		["Ragefire Chasm"] = { id = 389, kind = "party", tags = { "fire", "deep" } },
		["Wailing Caverns"] = { id = 43, kind = "party", tags = { "deep", "cursed" } },
		["The Deadmines"] = { id = 36, kind = "party", tags = { "deep", "port" } },
		["Shadowfang Keep"] = { id = 33, kind = "party", tags = { "dark", "cursed" } },
		["The Stockade"] = { id = 34, kind = "party", tags = { "deep", "prison" } },
		["Blackfathom Deeps"] = { id = 48, kind = "party", tags = { "deep", "ruin", "coast" } },
		["Gnomeregan"] = { id = 90, kind = "party", tags = { "deep", "gnomish" } },
		["Razorfen Kraul"] = { id = 47, kind = "party", tags = { "deep", "wilds" } },
		["Scarlet Monastery"] = { id = 189, kind = "party", tags = { "dark", "sacred" } },
		["Razorfen Downs"] = { id = 129, kind = "party", tags = { "deep", "undead" } },
		["Uldaman"] = { id = 70, kind = "party", tags = { "ruin", "deep" } },
		["Zul'Farrak"] = { id = 209, kind = "party", tags = { "desert", "troll", "ruin" } },
		["Maraudon"] = { id = 349, kind = "party", tags = { "deep", "sacred" } },
		["The Temple of Atal'Hakkar"] = { id = 109, kind = "party", tags = { "swamp", "troll", "ruin" } },
		["Blackrock Depths"] = { id = 230, kind = "party", tags = { "fire", "deep", "dwarven" } },
		["Blackrock Spire"] = { id = 229, kind = "party", tags = { "fire", "dragon" } },
		["Dire Maul"] = { id = 429, kind = "party", tags = { "ruin", "elven" } },
		["Stratholme"] = { id = 329, kind = "party", tags = { "plague", "undead", "ruin" } },
		["Scholomance"] = { id = 289, kind = "party", tags = { "dark", "undead" } },
		-- PLACES-1 (ADR 0067): the dungeons of Forever, by the name and the number of the client table Map (not checked in
		-- game). Five of them share their name with a subzone outside their door (Ruins of Lordaeron, Excavation Site:
		-- Wetlands, Krol'dok Stronghold, Blackmaw Hold, The Shaper's Terrace): a line of the inside adds
		-- `place = { instanceType = "party" }`.
		["The Hall of Thanes"] = { id = 3065, kind = "party", tags = { "deep", "dwarven" } },
		["Ruins of Lordaeron"] = { id = 2999, kind = "party", tags = { "ruin", "undead" } },
		["Excavation Site: Wetlands"] = { id = 2998, kind = "party", tags = { "swamp", "wilds" } },
		["City of Dalaran"] = { id = 2959, kind = "party", tags = { "human", "arcane" } },
		["The Drowned City"] = { id = 2970, kind = "party", tags = { "ruin", "troll", "coast" } },
		["Krol'dok Stronghold"] = { id = 3039, kind = "party", tags = { "wilds" } },
		["Alcaz Prison"] = { id = 2994, kind = "party", tags = { "deep", "prison", "coast" } },
		["Blackmaw Hold"] = { id = 2974, kind = "party", tags = { "wilds", "cursed" } },
		["The Shaper's Terrace"] = { id = 3001, kind = "party", tags = { "wilds" } },
		-- incursioni
		["The Barrow Deeps"] = { id = 3052, kind = "raid", tags = { "deep", "elven", "prison" } },
		["Hyjal Summit"] = { id = 2981, kind = "raid", tags = { "mountain", "elven" } },
		["Molten Core"] = { id = 409, kind = "raid", tags = { "fire", "deep" } },
		["Onyxia's Lair"] = { id = 249, kind = "raid", tags = { "fire", "dragon", "deep" } },
		["Blackwing Lair"] = { id = 469, kind = "raid", tags = { "fire", "dragon" } },
		["Zul'Gurub"] = { id = 309, kind = "raid", tags = { "jungle", "troll", "ruin" } },
		["Ruins of Ahn'Qiraj"] = { id = 509, kind = "raid", tags = { "desert", "ruin", "cursed" } },
		["Ahn'Qiraj"] = { id = 531, kind = "raid", tags = { "desert", "deep", "cursed" } },
		["Naxxramas"] = { id = 533, kind = "raid", tags = { "plague", "undead" } },
		-- campi di battaglia
		["Warsong Gulch"] = { id = 489, map = 1460, kind = "pvp", tags = { "battlefield", "forest" } },
		["Arathi Basin"] = { id = 529, map = 1461, kind = "pvp", tags = { "battlefield", "farmland" } },
		["Darkspear Islands"] = { id = 2997, map = 2524, kind = "pvp", tags = { "battlefield", "coast", "troll" } },
		["Alterac Valley"] = { id = 30, map = 1459, kind = "pvp", tags = { "battlefield", "snow", "mountain" } },
	},
})

-- FX-3 (#335): the names of an Italian client (GetLocale "itIT") for the subzones the rules and the landmarks name in
-- English. Zones need no names here: they are recognised by their uiMapID. Format: ["<name in the client>"] =
-- "<English name>". FX-6 (#540): filled with the names of the towns, city districts and landmarks the content matches,
-- copied from the client's own Italian area names (as collected by the LibBabble-SubZone-3.0 itIT table, generated
-- from client data). A name the Italian client keeps in English (Brill, Kharanos, Thelsamar, Astranaar...) needs no
-- line: it already matches. Names not confirmed are left out, so their lines stay silent on an Italian client; check a
-- handful in game with `/au place` (docs/G1_checklist.md FX3.4, FX6.8).
-- The table is kept in NS.PLACE_NAMES too, so the tests can register it under an Italian client.
NS.PLACE_NAMES = NS.PLACE_NAMES or {}
NS.PLACE_NAMES.itIT = {
	locale = "itIT",
	zones = {},
	subzones = {
		["Borgodoro"] = "Goldshire",
		["Locanda del Fiero Leone"] = "Lion's Pride Inn",
		["Tranciacolle"] = "Razor Hill",
		["Crocevia"] = "The Crossroads",
		["Baia del Bottino"] = "Booty Bay",
		["Porto Paranco"] = "Ratchet",
		["Meccania"] = "Gadgetzan",
		["Lungavista"] = "Everlook",
		["Fortezza Cenariana"] = "Cenarion Hold",
		["Cappella della Luce"] = "Light's Hope Chapel",
		["Presidio di Nijel"] = "Nijel's Point",
		["Abbazia della Contea del Nord"] = "Northshire Abbey",
		["Valle della Contea del Nord"] = "Northshire Valley",
		["Valle Crestafredda"] = "Coldridge Valley",
		["Valle delle Sfide"] = "Valley of Trials",
		["Albamorta"] = "Deathknell",
		["Vallombra"] = "Shadowglen",
		["Campo Narache"] = "Camp Narache",
		["Villaggio di Zoccolo Sanguinario"] = "Bloodhoof Village",
		["Villaggio di Sen'jin"] = "Sen'jin Village",
		["Borgoscuro"] = "Darkshire",
		["Borgolago"] = "Lakeshire",
		["Guardiacolle"] = "Sentinel Hill",
		["Rivoluna"] = "Moonbrook",
		["Riva del Sud"] = "Southshore",
		["Mulino di Tarren"] = "Tarren Mill",
		["Porto di Menethil"] = "Menethil Harbor",
		["Isola di Theramore"] = "Theramore Isle",
		["Presidio di Ventolibero"] = "Freewind Post",
		["Accampamento Mojache"] = "Camp Mojache",
		["Roccaforte di Piumaluna"] = "Feathermoon Stronghold",
		["Rifugio Roccia del Sole"] = "Sun Rock Retreat",
		["Avamposto di Troncorotto"] = "Splintertree Post",
		["Pietrachiusa"] = "Stonard",
		["Requie del Martello"] = "Hammerfall",
		["Forte di Guardiafatua"] = "Nethergarde Keep",
		["Picco dell'Aquila"] = "Aerie Peak",
		["Villaggio degli Zannatorta"] = "Revantusk Village",
		["Forte di Grom'gol"] = "Grom'gol Base Camp",
		["Spedizione di Nesingwary"] = "Nesingwary's Expedition",
		["Felcimura"] = "Brackenwall Village",
		["Predombra"] = "Shadowprey Village",
		["Accampamento di Sanguemarcio"] = "Bloodvenom Post",
		["Nottequieta"] = "Nighthaven",
		["Accampamento di Ventofreddo"] = "Chillwind Camp",
		["Valsalda"] = "Hearthglen",
		["Mano di Tyr"] = "Tyr's Hand",
		["Rovonero"] = "Pyrewood Village",
		["Presidio di Morgan"] = "Morgan's Vigil",
		["Pista dei Miraggi"] = "Mirage Raceway",
		["Fortezza di Angor"] = "Angor Fortress",
		["Cimiero Ardente"] = "Flame Crest",
		["Rilievo del Magma Colante"] = "Fire Plume Ridge",
		["Distretto Commerciale"] = "Trade District",
		["Piazza della Cattedrale"] = "Cathedral Square",
		["Città Vecchia"] = "Old Town",
		["Quartiere dei Maghi"] = "Mage Quarter",
		["Valle degli Eroi"] = "Valley of Heroes",
		["Area del Mercato"] = "The Commons",
		["Grande Forgia"] = "The Great Forge",
		["Rabberciopoli"] = "Tinker Town",
		["Valle della Forza"] = "Valley of Strength",
		["Valle della Saggezza"] = "Valley of Wisdom",
		["Valle dell'Onore"] = "Valley of Honor",
		["Valle degli Spiriti"] = "Valley of Spirits",
		["Varcolargo"] = "The Drag",
		["Spelonca delle Ombre"] = "Cleft of Shadow",
		["Quartiere dei Commerci"] = "Trade Quarter",
		["Quartiere della Magia"] = "Magic Quarter",
		["Quartiere della Guerra"] = "War Quarter",
		["Quartiere Reale"] = "Royal Quarter",
		["Quartiere dei Ladri"] = "Rogues' Quarter",
	},
}
NS:RegisterPlaceNames(NS.PLACE_NAMES.itIT)
