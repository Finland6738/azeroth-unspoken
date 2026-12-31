-- Azeroth Unspoken: configurazione, SavedVariables, migrazioni e validazione
--   AzerothUnspokenDB          (account)       = { schemaVersion, settings = { ... }, sharedPlayers = { version, players, oldNames } }
--     sharedPlayers: the opt-in list of people shared by the account's characters (#114), created only when the user
--     turns the option on; its own version, shape and rules are in Systems/Relationships.lua
--   AzerothUnspokenCharacterDB (personaggio)   = { schemaVersion, memory, personality, emotion, memories, relationships, arcs, songbook, windows, ui }
--     personality = { version, archetype, base, traits = { [tratto] = valore }, trp3, legacy }  (Systems/Personality.lua)
--     emotion = { version, values = { [emozione] = { v, at } } }                   (Systems/Emotion.lua)
--     memories = { version, nextId, entries, places, flags, stats }                (Systems/LivingMemory.lua)
--     relationships = { version, npcs = { [npcID] = ... }, players = { ["Name-Surname-Forever"] = ... }, oldNames }  (Systems/Relationships.lua)
--     arcs = { version, items = { [id dell'arco] = { state, mode, ... } }, stats }              (Systems/StoryArcs.lua)
local ADDON, NS = ...
---@class AUConfig
---@field SCHEMA_VERSION integer
---@field CHAT_MODES string[]
---@field COMBAT_SETTINGS string[]
---@field CHAT_CHANNELS string[]
---@field defaults AUSettings
---@field presets table<string, table<string, boolean>>
---@field issues string[] problemi corretti dall'ultimo Load
local Config = {}
NS.Config = Config

Config.SCHEMA_VERSION = 7

-- modalità del Chat Gateway (GDD §7.7) e canali selezionabili per le proposte
Config.CHAT_MODES = { "PRIVATE", "PREVIEW", "CONFIRM_TO_SEND", "AUTO_ONLY_IF_ALLOWED" }
-- #185: what a spontaneous line does in combat (pacing.inCombat): shown as usual, written in the chat frame only, held
-- until the fight ends (the default), or not said at all. Chat proposals always wait for the end of the fight.
Config.COMBAT_SETTINGS = { "show", "chatframe", "hold", "silent" }
Config.CHAT_CHANNELS = { "auto", "SAY", "EMOTE", "PARTY", "RAID", "GUILD", "INSTANCE_CHAT" }
-- #118, D15: how often the literary forms speak (literary.frequency): never, rare (the default), normal
Config.LITERARY_FREQUENCIES = { "never", "rare", "normal" }
-- ADR 0060: the channels a Bard piece can be shared on (bard.channel), by the player's click only
Config.BARD_CHANNELS = { "SAY", "EMOTE" }
-- #281: how the addon names the player's own character (names.player): the first name, the last name, or both (the
-- default). The name comes from Total RP 3 (first and last name) or from the WoW name, whose first word is the first name
-- and the rest the surname (Core/ContextResolver.lua, NS:PlayerName)
Config.NAME_STYLES = { "first", "last", "both" }
-- UI-ECO UI-2 (ADR 0058), UI-AC1 (ADR 0064): the look. Azeroth Accord's three themes and its three colour-vision modes
-- (Tests/TestTheme.lua checks that UI/Theme.lua has the same ids), and the font the windows use: the addon's own files
-- (Media/Fonts) or the game's
Config.THEMES = { "nebula", "aurora", "accord" }
Config.VISIONS = { "normal", "rg", "by" }
Config.FONT_SOURCES = { "addon", "game" }
Config.TEXT_SIZES = { "normal", "large", "larger" }   -- UI-AC3 (#503): the text of the main window
-- UI-AC1 (owner, 2026-12-14): how the narrator box marks the voice (ui.narrator.voiceMark): the bar along the left edge, a
-- small square beside the name, a large square beside the text, or a band as tall as the box
Config.VOICE_MARKS = { "bar", "small", "large", "band" }
-- UI-AC4 (#504): how the emote wheel is used (ui.wheel.mode): held on its key, the release plays (the default); or opened with one press,
-- then a click or a number key
Config.WHEEL_MODES = { "hold", "press" }

-- Byte massimi di un messaggio, per canale: la fonte unica del Chat Gateway (che taglia) e del validatore
-- (che segnala le frasi troppo lunghe). SendChatMessage accetta 255 byte. PRIVATE non è un canale: è il
-- limite di leggibilità nel narratore per le voci che non escono mai in chat (inner, npc).
---@type table<string, integer>
Config.CHAT_LIMITS = {
	SAY = 255, YELL = 255, EMOTE = 255, PARTY = 255, RAID = 255, GUILD = 255, INSTANCE_CHAT = 255,
	PRIVATE = 400,
	-- #126, D20: a literary form (category lore) is read in the narrator, never in chat: a tale may reach about 600 bytes
	READING = 600,
}

-- GDD §11.4, più le impostazioni del prototipo
---@class AUChatSettings
---@field mode string PRIVATE | PREVIEW | CONFIRM_TO_SEND | AUTO_ONLY_IF_ALLOWED
---@field channel string "auto" oppure SAY | EMOTE | PARTY | RAID | GUILD | INSTANCE_CHAT
---@field pendingSeconds number quanto resta in attesa una proposta (0: finché il giocatore non la chiude)
---@field floodSeconds number pausa minima tra due invii
---@field maxPerMinute integer invii al minuto, qualunque canale
---@field autoMaxPerMinute integer invii automatici al minuto
---@field respectOOC boolean #191: Total RP 3 says "out of character": nothing is proposed for chat (on by default)
---@field emoteMarkup boolean #191: an emote sent outside /e is wrapped in *...* (off by default)

---@class AUNarratorSettings
---@field duration number secondi di lettura di base
---@field readingSpeed number caratteri al secondo per il tempo di lettura
---@field alpha number opacità dello sfondo, 0.55-1 (il testo resta pieno)
---@field reduceMotion boolean legacy (#177): no longer read since UI-4; Config:Load turned it into ui.animations = false once
---@field fontSize integer
---@field historySize integer
---@field locked boolean il riquadro non si sposta
---@field voiceMark string how the box marks the voice: bar | small | large | band, Config.VOICE_MARKS (UI-AC1)
---@field pos? table posizione salvata { punto, punto relativo, x, y }
---@field historyPos? table the history's own saved place once dragged (#174); nil: above the box, hiding with it

---@class AUDialogueSettings
---@field fontSize integer
---@field alpha number
---@field locked boolean
---@field pos? table posizione salvata { punto, punto relativo, x, y }

---@class AUNPCAliveSettings
---@field autoOffer boolean un'interazione valida propone il dialogo ambientale (il pulsante compare da solo)

---@class AUArcSettings
---@field maxActive integer archi attivi insieme, 1-2 (GDD §7.5)

---@class AUUISettings
---@field showButton boolean
---@field wizardDone boolean
---@field narrator AUNarratorSettings
---@field dialogue AUDialogueSettings finestra dei dialoghi ambientali (S8)
---@field buttonPos? table
---@field buttonOpensEditor boolean il clic sul pulsante "pronuncia" apre l'editor invece di inviare (#189)
---@field windowScale number scale of the addon's windows and of the NPC dialogue window, 0.8-1.5 (#182)
---@field textSize string the text of the main window: normal | large | larger, Config.TEXT_SIZES (UI-AC3, #503)
---@field railLabels boolean the names under the icons of the main window's rail (UI-AC3)
---@field theme string nebula (dark, the default) | aurora (light) | accord (dark teal and gold), Config.THEMES
---@field vision string colour vision: normal (the default) | rg (red-green) | by (blue-yellow), Config.VISIONS (UI-AC1)
---@field neon boolean glows and shadows; off is flat (UI-ECO UI-2)
---@field animations boolean transitions of 120-320 ms; off: every change is immediate (UI-ECO UI-2)
---@field fontSource string addon (the files of Media/Fonts) | game (the game's fonts), Config.FONT_SOURCES (UI-ECO UI-2)

---@class AUOutputSettings
---@field privateNarrator boolean riquadro del narratore (false: ripiego sulla chat locale)
---@field autoPublicSay boolean secondo consenso per l'invio automatico

---@class AURelationSettings
---@field npcAuto boolean gli NPC si calcolano da soli (gossip, quest, mercante)
---@field attraction boolean l'asse facoltativo dell'attrazione (spento di base)
---@field autoRegisterPlayers boolean registra da solo chi si incontra (spento di base: i giocatori li sceglie l'utente)
---@field proposePlayers boolean propone candidati (gruppo, scambi, profili TRP3, risposte in privato)
---@field recognizeTarget boolean riconosce un giocatore noto anche quando è il bersaglio (spento di base, #106)
---@field proximity boolean nameplates and mouseover can recognise a listed player, for this session only (off by default, #113)
---@field sharePlayers boolean the list of people is shared by the account's characters (off by default, #114)
---@field guidAid boolean the observed GUID of a listed player is kept in `seen` and used to ASK about a new character with the same name or a rename (on, #112)
---@field levelNotices boolean the private narrator says when an NPC moves to another level of disposition (on, #214)
---@field promiseNotices boolean the private narrator recalls promises and oaths given to NPCs (on, #216)
---@field favours boolean NPCs at Friend or above may ask small favours the game can check (on, #217)
---@field nicknames boolean NPCs at Close friend or above give the character a nickname, used in their lines (on, #217)
---@field localNotices boolean the private narrator tells the word of you in a town, a title earned there, a rival who noticed (on, #218)
---@field eternalGrudge boolean a named NPC the character attacked stays Hated for ever; off, redemption is very rare and slow (on, #213)
---@field hostilityNotices boolean the private narrator tells an attack remembered, a betrayal seen, guest-right broken, the return home (on, #213)
---@field companion boolean the companion pet's lines (bond, mood, call, dismissal) and the grief for it (on, #220)
---@field letters boolean an NPC you are close to and have not met for weeks writes a letter to the journal (on, #220)
---@field romanceActive boolean active romance: flirt answers in the ambient dialogue and the romance moments; needs the attraction axis (on, ADR 0061)
---@field romanceTone integer the allowed tone of romance: 1 Courteous, 2 Intimate, 3 Explicit (only with romanceAdult and the 18+ pack) (1, ADR 0061)
---@field romanceAdult boolean the 18+ consent of explicit romance texts, in the account; on only in two steps (off, ADR 0061)

---@class AUSettings
---@field locale string codice di due lettere registrato con RegisterLanguage
---@field preset string complete | personal | world | custom
---@field intensity integer 0-100
---@field proseDepth string natural | literary | elevated
---@field modules table<string, boolean>
---@field output AUOutputSettings
---@field chat AUChatSettings
---@field pacing { globalCooldownSeconds: number, recentPhraseWindow: integer, suppressInHighDemand: boolean, inCombat: string }
---@field enabled boolean
---@field chance table<string, number> probabilità scelte dall'utente, per evento
---@field ignored table<string, boolean>
---@field disabledPacks table<string, boolean>
---@field relations AURelationSettings
---@field interlocutor { trp3Others: boolean } S6c: consenso a leggere i profili pubblici TRP3 degli altri giocatori
---@field npcAlive AUNPCAliveSettings NPC Alive (S8)
---@field arcs AUArcSettings Story Arcs (S9)
---@field literary { frequency: string } #118: literary forms never | rare | normal (Config.LITERARY_FREQUENCIES)
---@field bard { enabled: boolean, share: boolean, channel: string } ADR 0060: the Bard box, the Share button, its channel
---@field names { player: string } #281: the character's own name: first | last | both (Config.NAME_STYLES)
---@field ui AUUISettings
---@field retiredNotice string ADR 0063: the version whose notice about the retired folders was printed (Core/Packs.lua)

Config.defaults = {
	locale = "en",          -- lingua delle frasi e dell'interfaccia: codice registrato con RegisterLanguage
	retiredNotice = "",     -- ADR 0063: the version that already said which folders of earlier versions can be deleted
	preset = "complete",
	intensity = 50,
	proseDepth = "literary",
	modules = {
		personal = true, world = true, npc = true,
		memory = true, storyArcs = true, publicChat = true, totalRP3 = true, relations = true, emotion = true,
	},
	output = {
		privateNarrator = true,
		autoPublicSay = false,   -- secondo consenso, necessario oltre alla modalità AUTO_ONLY_IF_ALLOWED
	},
	-- Chat Gateway (GDD §7.7)
	chat = {
		mode = "PRIVATE",        -- PRIVATE | PREVIEW | CONFIRM_TO_SEND | AUTO_ONLY_IF_ALLOWED
		channel = "auto",        -- auto: /s per il personaggio, /e per il narratore; oppure un canale fisso
		pendingSeconds = 25,     -- quanto resta in attesa una proposta; 0 = finché il giocatore non la chiude (#177)
		floodSeconds = 4,        -- pausa minima tra due invii
		maxPerMinute = 6,        -- invii al minuto, qualunque canale
		autoMaxPerMinute = 2,    -- invii automatici al minuto
		respectOOC = true,       -- #191: Total RP 3 says "out of character": the narrator stays private
		emoteMarkup = false,     -- #191: an emote sent on /say or a group channel is written *like this*
	},
	pacing = {
		globalCooldownSeconds = 45,
		recentPhraseWindow = 30,
		suppressInHighDemand = true,
		inCombat = "hold",       -- #185: show | chatframe | hold | silent (Config.COMBAT_SETTINGS)
	},
	enabled = true,
	chance = {},           -- [evento] = probabilità % scelta dall'utente
	ignored = {},          -- [nome incantesimo minuscolo] = true
	disabledPacks = {},    -- [id pacchetto] = true
	-- Relazioni (S6b). I giocatori non entrano in lista senza un'azione dell'utente, salvo autoRegisterPlayers.
	relations = {
		npcAuto = true,
		attraction = false,
		autoRegisterPlayers = false,
		proposePlayers = true,
		-- #106: also recognise a known player when targeted (off: joining a group or an interaction recognise them)
		recognizeTarget = false,
		-- #113: nameplates and mouseover may recognise a player already in the list, for this session only; they never
		-- create a record. Off by default (D11 in #130)
		proximity = false,
		-- #114: the choices about people are kept in the account and shared by all characters. Off by default (D12);
		-- turned on only after a warning (Relationships:StartSharing)
		sharePlayers = false,
		-- #112: the observed GUID is an identity aid (never shown, only ever suggests); off stops reading and storing it
		guidAid = true,
		-- #214: a short private narrator line when an NPC moves to another level of disposition (rare, never in combat)
		levelNotices = true,
		-- #216: promises and oaths to NPCs recalled by the private narrator (rare, never in combat)
		promiseNotices = true,
		-- #217: favours asked by NPCs at Friend or above, and nicknames given at Close friend (private narrator, journal)
		favours = true,
		nicknames = true,
		-- #218: local reputation (word of you in a town, honorary titles, NPC rivalries) told by the private narrator
		localNotices = true,
		-- #213: hostility. The eternal grudge (owner decision: on) and the private notices of attacks and of coming home
		eternalGrudge = true,
		hostilityNotices = true,
		-- #220: the companion pet (its bond, mood, call, dismissal and death) and the letters of NPCs you are close to
		companion = true,
		letters = true,
		-- ADR 0061: active romance (on: turning the attraction axis on is the opt-in), its tone (Courteous) and the 18+
		-- consent of explicit texts (off; two steps to turn on; kept in the account, since age belongs to the player)
		romanceActive = true,
		romanceTone = 1,
		romanceAdult = false,
	},
	-- Interlocutore (S6c): leggere il profilo pubblico Total RP 3 degli altri giocatori è un consenso a parte
	interlocutor = {
		trp3Others = false,
	},
	-- NPC Alive (S8): il dialogo ambientale parte sempre da un'azione del giocatore; `autoOffer` fa solo comparire il
	-- pulsante quando un'interazione valida si apre (ignorato con l'intensità a 0; il comando /au talk funziona sempre)
	npcAlive = {
		autoOffer = true,
	},
	-- Story Arcs (S9): al massimo 1-2 archi attivi insieme. I singoli archi si sospendono, saltano o disattivano dal
	-- diario o con /au stories (stato per personaggio in cdb.arcs); tutti insieme con il modulo `storyArcs`.
	arcs = {
		maxActive = 2,
	},
	-- Literary forms (#118, D15): verses, songs, inscriptions and tales, only in the private narrator (D16). Rare and on by
	-- default: about one every 20-30 minutes at intensity 50, never in combat. "never" turns them off, "normal" doubles them
	literary = {
		frequency = "rare",
	},
	-- The Bard (ADR 0060): the songs, verses and tales the character remembers are shown in a box of their own colour,
	-- titled "Bard" (enabled; off: in the inner voice as before). `share`: the box and the songbook offer Share, which
	-- sends the piece to chat line by line on the player's click only (never automatically); `channel`: SAY or EMOTE
	bard = {
		enabled = true,
		share = true,
		channel = "SAY",
	},
	-- #281: how the character is named before an emote (narrator, emote proposals outside /e, /au test): the first name,
	-- the last name or both (the default: the whole WoW name, or the Total RP 3 first and last name). Without a surname
	-- every choice gives the first name. The game itself writes the WoW name before an emote sent on /e
	names = {
		player = "both",
	},
	ui = {
		showButton = true,
		wizardDone = false,
		narrator = {
			duration = 8,        -- secondi di lettura di base, più il tempo per leggere il testo (readingSpeed)
			readingSpeed = 14,   -- caratteri al secondo (#177): circa 0.07 s per carattere UTF-8
			alpha = 0.8,         -- opacità dello sfondo, 0.55-1; il testo resta sempre pieno (#173)
			reduceMotion = false, -- legacy (#177), only read by the migration in Config:Load; ui.animations replaced it (UI-4)
			fontSize = 14,
			historySize = 30,
			locked = false,      -- true: il riquadro non si sposta
			voiceMark = "bar",   -- UI-AC1: a bar, a small square, a large square or a band in the voice's colour
		},
		dialogue = {
			fontSize = 13,
			alpha = 0.92,        -- opacità dello sfondo, 0.3-1
			locked = false,      -- true: la finestra non si sposta
		},
		-- #182: the scale of the main window, of the setup guide and of the NPC dialogue (SetScale); the narrator box has its own
		-- text size
		windowScale = 1,
		textSize = "normal",   -- UI-AC3 (#503): the text of the main window
		railLabels = false,    -- UI-AC3: the rail shows its icons alone
		-- UI-ECO UI-2 (ADR 0058): the personal look, kept in the account like windowScale. A first run starts in the
		-- dark theme Nebula with the effects on. `animations` is filled from the old narrator.reduceMotion in Config:Load.
		theme = "nebula",
		vision = "normal",   -- UI-AC1 (ADR 0064): the colours of ok, warning and error for a colour-vision deficiency
		neon = true,
		animations = true,
		fontSource = "addon",
		-- ADR 0059: the emote wheel, held on the key AZEROTHUNSPOKEN_WHEEL (unbound until the player binds it). `sets` holds the
		-- presets, each one token per slice, clockwise from the top (the first `slices` are shown); `active` names the preset
		-- shown ("default" always exists, Core/Emotes.lua). `holdDelay` in seconds: 0 opens on press
		wheel = {
			slices = 8,
			labels = true,
			deadZone = 30,
			holdDelay = 0,
			mode = "hold",
			sounds = true,
			active = "default",
			sets = {
				default = { "WAVE", "DANCE", "BOW", "CHEER", "LAUGH", "TRAIN", "MOO", "SALUTE", "THANK", "KISS", "POINT", "ROAR" },
			},
		},
	},
}

-- Pulsante "pronuncia" (#189): true = il clic apre l'editor sulla proposta in attesa invece di inviarla
-- (/au button editor on). Il tasto e /au speak inviano come sempre.
Config.defaults.ui.buttonOpensEditor = false

Config.characterDefaults = {
	memory = { uses = {}, last = {}, recent = {}, lastTone = {}, variant = {} },
	-- Character Soul (S5): archetipo, scelte esplicite sui tratti e consenso a leggere i tratti da Total RP 3.
	-- Vuoto = profilo neutro. I valori dei tratti si controllano in Personality:Sanitize (modello Engine/Traits.lua).
	personality = { version = 2, archetype = "neutral", traits = {}, trp3 = false },
	-- stato emotivo (R4): solo emozioni lente e forti, come valore e time() (Systems/Emotion.lua, ADR 0031)
	emotion = { version = 1, values = {} },
	-- Living Memory (S6): ricordi, luoghi e flag. La forma e le migrazioni interne sono in Systems/LivingMemory.lua
	memories = { version = 3, nextId = 1, entries = {}, places = {}, flags = {}, stats = {} },
	-- Relazioni (S6b): NPC per npcID e giocatori scelti dall'utente. Forma e pulizia in Systems/Relationships.lua
	relationships = { version = 13, npcs = {}, players = {} },
	-- Story Arcs (S9): lo stato di ogni arco; forma e migrazioni interne in Systems/StoryArcs.lua
	arcs = { version = 2, items = {}, stats = {} },
	-- Songbook (#122, ADR 0044): the literary pieces heard and the user's marks, ids and times only (never a text);
	-- shape, bounds and migrations in Systems/Songbook.lua
	songbook = { version = 1, heard = {}, learned = {}, muted = {}, favourite = {} },
	-- UI-ECO UI-3: where this character left each window, by its global name: { point, relativePoint, x, y } on UIParent
	-- (UI/Widgets.lua W.Window). A window never moved has no entry and opens at its first place. UI-AC3: the main window's is its
	-- centre, with its size ({ "CENTER", "CENTER", x, y, w =, h = }, UI/MainWindow.lua); the entries of the windows it replaced are
	-- moved to it, or dropped, when it is first opened.
	windows = {},
	-- UI-AC2: the order this character gave each table: { [table] = { id = column, desc = boolean } } (UI/Widgets/DataTable.lua)
	-- UI-AC3: the page of the main window seen last, "destination:page" ("": none yet; UI/Shell.lua checks that it still exists)
	ui = { tableSort = {}, page = "" },
}

-- regole oltre al tipo, per percorso
Config.rules = {
	preset = { enum = { "complete", "personal", "world", "custom" } },
	intensity = { min = 0, max = 100, integer = true },
	proseDepth = { enum = { "natural", "literary", "elevated" } },
	["arcs.maxActive"] = { min = 1, max = 2, integer = true },
	["relations.romanceTone"] = { min = 1, max = 3, integer = true },
	["chat.mode"] = { enum = Config.CHAT_MODES },
	["chat.channel"] = { enum = Config.CHAT_CHANNELS },
	["chat.pendingSeconds"] = { min = 0, max = 120 },
	["chat.floodSeconds"] = { min = 1, max = 60 },
	["chat.maxPerMinute"] = { min = 1, max = 30, integer = true },
	["chat.autoMaxPerMinute"] = { min = 1, max = 10, integer = true },
	["ui.narrator.duration"] = { min = 2, max = 30 },
	["ui.narrator.readingSpeed"] = { min = 5, max = 40 },
	["ui.narrator.alpha"] = { min = 0.55, max = 1 },
	["ui.narrator.fontSize"] = { min = 12, max = 28, integer = true },   -- no text of the addon is under 12 points (#503)
	["ui.narrator.voiceMark"] = { enum = Config.VOICE_MARKS },
	["ui.narrator.historySize"] = { min = 5, max = 100, integer = true },
	["ui.dialogue.fontSize"] = { min = 12, max = 24, integer = true },
	["ui.dialogue.alpha"] = { min = 0.3, max = 1 },
	["ui.windowScale"] = { min = 0.8, max = 1.5 },
	["ui.textSize"] = { enum = Config.TEXT_SIZES },
	["ui.theme"] = { enum = Config.THEMES },
	["ui.vision"] = { enum = Config.VISIONS },
	["ui.fontSource"] = { enum = Config.FONT_SOURCES },
	["ui.wheel.slices"] = { min = 4, max = 12, integer = true },
	["ui.wheel.deadZone"] = { min = 16, max = 80, integer = true },
	["ui.wheel.holdDelay"] = { min = 0, max = 0.5 },
	["ui.wheel.mode"] = { enum = Config.WHEEL_MODES },
	["pacing.globalCooldownSeconds"] = { min = 0, max = 3600 },
	["pacing.recentPhraseWindow"] = { min = 1, max = 200, integer = true },
	["pacing.inCombat"] = { enum = Config.COMBAT_SETTINGS },
	["literary.frequency"] = { enum = Config.LITERARY_FREQUENCIES },
	["bard.channel"] = { enum = Config.BARD_CHANNELS },
	["names.player"] = { enum = Config.NAME_STYLES },
}

-- tabelle libere: si controllano le singole voci
-- a saved window position (UI-ECO UI-3): two anchor names and two finite offsets
local function WindowPosition(v)
	if type(v) ~= "table" or type(v[1]) ~= "string" or type(v[2]) ~= "string" then return false end
	local function Finite(n) return type(n) == "number" and n == n and math.abs(n) < 100000 end
	-- the size of the main window: both or neither
	local sized = (v.w == nil and v.h == nil) or (Finite(v.w) and Finite(v.h) and v.w > 0 and v.h > 0)
	return Finite(v[3]) and Finite(v[4]) and sized
end

Config.maps = {
	["character.windows"] = WindowPosition,
	["character.ui.tableSort"] = function(v) return type(v) == "table" and type(v.id) == "string" and type(v.desc) == "boolean" end,
	chance = function(v) return type(v) == "number" and v >= 0 and v <= 100 end,
	ignored = function(v) return v == true end,
	disabledPacks = function(v) return v == true end,
	-- ADR 0059: a preset of the wheel is a list of at most 12 emote tokens ("DANCE"); anything else drops the preset (a
	-- missing slice shows its default)
	["ui.wheel.sets"] = function(v)
		if type(v) ~= "table" then return false end
		for k, t in pairs(v) do
			if type(k) ~= "number" or k < 1 or k > 12 or k ~= math.floor(k) then return false end
			if type(t) ~= "string" or not t:match("^[A-Z][A-Z0-9_]*$") or #t > 40 then return false end
		end
		return true
	end,
}

-- Preset del GDD §4.1: combinazioni dei moduli. publicChat, totalRP3 ed emotion non cambiano col preset. The "Social RP"
-- preset and the modules `social` and `audio`, which nothing read, are gone until they do something (#471, M-01; Social RP
-- comes back with step SR-3, #521 and #522, which must also remove them from Config.Retire).
Config.PRESET_ORDER = { "complete", "personal", "world" }
Config.presets = {
	complete = { personal = true, world = true, npc = true, memory = true, storyArcs = true, relations = true },
	personal = { personal = true, world = false, npc = false, memory = true, storyArcs = true, relations = true },
	world = { personal = false, world = true, npc = true, memory = true, storyArcs = false, relations = true },
}

---Applica un preset ai moduli (publicChat, totalRP3 ed emotion non cambiano).
---@param name string complete | personal | world
---@return boolean ok false se il preset non esiste
function Config:ApplyPreset(name)
	local preset = self.presets[name]
	if not preset or not NS.db then return false end
	for module, on in pairs(preset) do NS.db.modules[module] = on end
	NS.db.preset = name
	-- the proximity events follow the relations module (#164)
	if NS.Relationships then NS.Relationships:ApplyProximity() end
	self:Changed("preset")
	return true
end

---------------------------------------------------------------------------
-- Copia e merge
---------------------------------------------------------------------------
local function DeepCopy(v)
	if type(v) ~= "table" then return v end
	local out = {}
	for k, x in pairs(v) do out[k] = DeepCopy(x) end
	return out
end
Config.DeepCopy = DeepCopy

-- Aggiunge a saved ciò che manca rispetto a defaults, ricorsivamente (the saved files are filled by Store, in Config:Load).
-- Non tocca i valori esistenti né le chiavi sconosciute.
function Config.Merge(defaults, saved)
	for k, v in pairs(defaults) do
		if saved[k] == nil then
			saved[k] = DeepCopy(v)
		elseif type(v) == "table" and type(saved[k]) == "table" then
			Config.Merge(v, saved[k])
		end
	end
	return saved
end

---------------------------------------------------------------------------
-- Validazione: un valore sbagliato torna al predefinito, gli altri restano
---------------------------------------------------------------------------
local function InEnum(list, v)
	for _, x in ipairs(list) do
		if x == v then return true end
	end
	return false
end

-- "itIT" -> "it", "de" -> "de"; nil se non ha la forma di un codice lingua
function Config:ShortLocale(v)
	if type(v) ~= "string" then return nil end
	if v:match("^[a-z][a-z]$") then return v end
	if v:match("^[a-z][a-z][A-Z][A-Z]$") then return v:sub(1, 2) end
	return nil
end

-- "itIT", "IT", "enUS" -> "it", "en" if the language is registered, or its folder is installed and ticked (ADR 0063:
-- a language's interface registers only when its folder loads)
function Config:NormalizeLocale(v)
	if type(v) ~= "string" then return nil end
	local Packs = NS.Packs
	local function Known(code) return NS.languages[code] ~= nil or (Packs ~= nil and Packs.catalog ~= nil and Packs:IsAvailable(code)) end
	if Known(v) then return v end
	local short = NS.Lower(v:sub(1, 2))
	if Known(short) then return short end
	return nil
end

local function CheckRule(rule, v)
	if rule.enum and not InEnum(rule.enum, v) then return nil end
	if rule.min or rule.max then
		if type(v) ~= "number" or v ~= v then return nil end
		if rule.integer then v = math.floor(v + 0.5) end
		if rule.min and v < rule.min then v = rule.min end
		if rule.max and v > rule.max then v = rule.max end
	end
	return v
end

-- Restituisce l'elenco dei problemi corretti (stringhe leggibili).
function Config:Validate(settings, defaults, prefix, issues)
	defaults = defaults or self.defaults
	issues = issues or {}
	for k, def in pairs(defaults) do
		local path = prefix and (prefix .. "." .. k) or k
		local v = settings[k]
		if type(v) ~= type(def) then
			settings[k] = DeepCopy(def)
			table.insert(issues, ("%s: %s -> %s"):format(path, tostring(v), tostring(def)))
		elseif self.maps[path] then
			for key, x in pairs(v) do
				if not self.maps[path](x) then
					v[key] = nil
					table.insert(issues, ("%s.%s: %s removed"):format(path, tostring(key), tostring(x)))
				end
			end
		elseif type(def) == "table" then
			self:Validate(v, def, path, issues)
		else
			local rule = self.rules[path]
			local fixed = v
			if rule then fixed = CheckRule(rule, v) end
			if path == "locale" then
				fixed = self:NormalizeLocale(v)
				-- a language registered later (its folder loads after the core, ADR 0063; or an external pack): the choice is
				-- kept in pendingLocale and put back by Packs:SavedLang or NS:RegisterLanguage. Not a repair: no issue
				if fixed == nil and type(v) == "string" then self.pendingLocale = self:ShortLocale(v) end
			end
			if fixed == nil and path == "locale" and self.pendingLocale then
				settings[k] = def
			elseif fixed == nil then
				settings[k] = def
				table.insert(issues, ("%s: %s -> %s"):format(path, tostring(v), tostring(def)))
			elseif fixed ~= v then
				settings[k] = fixed
				table.insert(issues, ("%s: %s -> %s"):format(path, tostring(v), tostring(fixed)))
			end
		end
	end
	return issues
end

---------------------------------------------------------------------------
-- Migrazioni: migrations[tipo][n] porta i dati dalla versione n-1 alla n
---------------------------------------------------------------------------
Config.migrations = {
	global = {
		-- 1: struttura iniziale. Le impostazioni stanno sotto settings.
		[1] = function(db)
			if type(db.settings) ~= "table" then db.settings = {} end
		end,
		-- 2: output.mode (auto|emote|say|self) diventa chat.mode del Chat Gateway.
		-- "self" era la sola anteprima privata; le altre modalità pubblicavano da sole e ora
		-- diventano proposte da confermare: nessuna pubblicazione automatica senza una nuova scelta.
		[2] = function(db)
			local s = db.settings
			if type(s) ~= "table" then return end
			-- only on data that still has the old shape: a file that lost its schemaVersion but already has `chat` keeps
			-- the second consent the user gave (#154)
			if type(s.output) == "table" and (s.output.mode ~= nil or type(s.chat) ~= "table") then
				local old = s.output.mode
				s.output.mode = nil
				if type(s.chat) ~= "table" then s.chat = {} end
				if s.chat.mode == nil then
					s.chat.mode = (old == nil or old == "self") and "PRIVATE" or "CONFIRM_TO_SEND"
				end
				s.output.autoPublicSay = false
			end
		end,
		-- 3: nessun cambiamento alle impostazioni (versione allineata a quella del personaggio, che cambia con S5)
		[3] = function() end,
		-- 4: nessun cambiamento alle impostazioni (versione allineata a quella del personaggio, che cambia con S6)
		[4] = function() end,
		-- 5: nessun cambiamento alle impostazioni esistenti (le nuove, `relations` e il modulo, le aggiunge Fill)
		[5] = function() end,
		-- 6: nessun cambiamento alle impostazioni esistenti (la nuova sezione `arcs` la aggiunge Fill)
		[6] = function() end,
		-- 7: nessun cambiamento alle impostazioni (versione allineata a quella del personaggio, che cambia con #86)
		[7] = function() end,
	},
	character = {
		[1] = function(db)
			if type(db.memory) ~= "table" then db.memory = nil end
		end,
		-- 2: nessun cambiamento ai dati del personaggio (versione allineata a quella globale)
		[2] = function() end,
		-- 3: personality (segnaposto vuoto fino a S4) diventa il profilo del Character Soul. Una tabella vuota o
		-- rovinata parte dal profilo neutro; i campi che mancano li aggiunge Fill, i valori dei tratti li ripulisce
		-- Personality:Sanitize all'avvio.
		[3] = function(db)
			local p = db.personality
			if type(p) ~= "table" then
				db.personality = nil
				return
			end
			if type(p.traits) ~= "table" then p.traits = nil end
			if type(p.archetype) ~= "string" then p.archetype = nil end
			if type(p.trp3) ~= "boolean" then p.trp3 = nil end
			-- the placeholder had no version; a profile that already has one keeps it (Personality:Profile decides what
			-- to do with it), so a repeated migration does not convert a version 2 profile again (#154)
			if p.version == nil then p.version = 1 end
		end,
		-- 4: memories (segnaposto vuoto fino a S5) diventa la Living Memory. Una tabella vuota o rovinata riparte da zero;
		-- i campi che mancano li aggiunge Fill e le voci malformate le scarta LivingMemory:Sanitize all'avvio.
		[4] = function(db)
			local m = db.memories
			if type(m) ~= "table" then
				db.memories = nil
				return
			end
			if next(m) == nil then
				db.memories = nil
				return
			end
			if m.version == nil then m.version = 1 end
		end,
		-- 5: relationships (assente prima di S6b) nasce vuoto con Fill. Una tabella rovinata riparte da zero; le voci
		-- malformate le scarta Relationships:Sanitize all'avvio e i valori degli assi li riporta nei limiti.
		[5] = function(db)
			local r = db.relationships
			if r == nil then return end
			if type(r) ~= "table" then
				db.relationships = nil
				return
			end
			if type(r.npcs) ~= "table" then r.npcs = nil end
			if type(r.players) ~= "table" then r.players = nil end
			if type(r.version) ~= "number" then r.version = 1 end
		end,
		-- 6: arcs (segnaposto vuoto fino a S8) diventa lo stato dei Story Arcs. Una tabella vuota, rovinata o senza
		-- `items` riparte da zero con Fill; la forma interna la ripulisce StoryArcs:Sanitize all'avvio.
		[6] = function(db)
			local a = db.arcs
			if a == nil then return end
			if type(a) ~= "table" or next(a) == nil or type(a.items) ~= "table" then
				db.arcs = nil
				return
			end
			if type(a.version) ~= "number" then a.version = 1 end
		end,
		-- 7: memoria di anti-ripetizione limitata (#86). uses torna entro il tetto (restano le voci più usate) e variant
		-- resta solo per le frasi ancora in uses. I valori malformati li scarta Engine:SanitizeMemory; l'ultimo uso delle
		-- voci senza cooldown (o con il cooldown finito) lo toglie Engine:DecayMemory al caricamento dell'addon di base, prima
		-- dei pacchetti esterni (di un id non ancora registrato resta al massimo 30 giorni, #156). Si perdono solo dati che non cambiano più la scelta: i cooldown restano.
		[7] = function(db)
			local m = db.memory
			if type(m) ~= "table" or type(m.uses) ~= "table" then return end
			local clean = {}
			for id, n in pairs(m.uses) do
				if type(id) == "string" and type(n) == "number" and n == n and n >= 0 and n < math.huge then clean[id] = n end
			end
			m.uses = clean
			NS.Engine.TrimUses(m)
			if type(m.variant) == "table" then
				for id in pairs(m.variant) do
					if m.uses[id] == nil then m.variant[id] = nil end
				end
			end
		end,
	},
}

---What earlier versions saved and nothing reads (#471, #485): the preset "social" becomes "custom" with the modules it
---had set, so the player keeps what they were playing with; the keys never read are removed. Idempotent, and not a schema
---migration: no data that anything reads changes, and a higher schemaVersion would make an older addon read the whole
---file only (ADR 0006 §9).
---@param settings table
---@param char table
function Config.Retire(settings, char)
	if settings.preset == "social" then settings.preset = "custom" end
	if type(settings.modules) == "table" then settings.modules.social, settings.modules.audio = nil, nil end
	if type(settings.output) == "table" then settings.output.publicChatPreview = nil end
	local privacy = settings.privacy
	if type(privacy) == "table" then
		privacy.socialOptIn, privacy.shareMemories, privacy.acceptSceneInvites = nil, nil, nil
		if next(privacy) == nil then settings.privacy = nil end
	end
	if type(char.history) == "table" and next(char.history) == nil then char.history = nil end
end

---------------------------------------------------------------------------
-- Loading: AzerothLib-Store-1.0 opens the two files, migrates them and fills in the defaults (ADR 0069, step U3)
---------------------------------------------------------------------------
-- Opens a saved variable. Store migrates a copy and writes the file only when every step went well. Data of a newer schema,
-- or whose migration failed, is worked on as a copy that is thrown away: the file stays as it was.
---@param name string the saved variable
---@param kind "global"|"character"
---@return table store
local function OpenSaved(name, kind)
	local saved = _G[name]
	-- a schemaVersion written as a text ("5") or with a fraction (8.5) counts as its whole part (#51, #154): for Store it
	-- would be a damaged number, and data of a newer schema would be migrated again from 0. Anything else that is no
	-- number of 0 or more is 0 (`unnumbered`): the migrations are idempotent
	local written, n = nil, nil
	if type(saved) == "table" then written, n = saved.schemaVersion, tonumber(saved.schemaVersion) end
	if n and n >= 0 and n < math.huge then saved.schemaVersion = math.floor(n) end
	local store = LibStub("AzerothLib-Store-1.0"):Open(name, { schema = Config.SCHEMA_VERSION, field = "schemaVersion",
		unnumbered = 0, steps = Config.migrations[kind] })
	if store.readOnly then saved.schemaVersion, store.data.schemaVersion = written, written end
	if store.readOnly == "newer" then
		NS.Diagnostics:Error("config", ("%s schemaVersion %s > %d"):format(kind, tostring(store.found), Config.SCHEMA_VERSION))
	elseif store.readOnly then
		NS.Diagnostics:Error("migrate:" .. kind, store.why or store.readOnly)
	end
	return store
end

-- Lists what Fill is about to replace, in the words of Validate: Store keeps its own list, but only up to 50 entries and
-- without the values. A list (a default with a [1]) is given whole or not at all.
local function NoteTypes(saved, defaults, prefix, issues)
	for k, def in pairs(defaults) do
		local path, v = prefix and (prefix .. "." .. k) or k, saved[k]
		if v ~= nil and (type(v) ~= type(def) or (type(v) == "number" and (v ~= v or math.abs(v) == math.huge))) then
			table.insert(issues, ("%s: %s -> %s"):format(path, tostring(v), tostring(def)))
		elseif type(v) == "table" and def[1] == nil then
			NoteTypes(v, def, path, issues)
		end
	end
end

---Carica e prepara le impostazioni (NS.db) e i dati del personaggio (NS.cdb).
---@return AUSettings
function Config:Load()
	local account, character = OpenSaved("AzerothUnspokenDB", "global"), OpenSaved("AzerothUnspokenCharacterDB", "character")
	self.readOnly = { global = account.readOnly ~= nil, character = character.readOnly ~= nil }
	self.readOnlyWhy = { global = account.readOnly, character = character.readOnly }   -- "newer" | "failed"

	if type(account.data.settings) ~= "table" then account:Fill({ settings = {} }) end
	local settings, char = account.data.settings, character.data
	-- UI-ECO UI-2: a player who had turned the narrator's fades off (reduceMotion, #177) keeps that choice: the new
	-- general setting `animations` starts off for them. Only when `animations` is not there yet, so it runs once.
	local ui = settings.ui
	if type(ui) == "table" and ui.animations == nil and type(ui.narrator) == "table" and ui.narrator.reduceMotion == true then
		ui.animations = false
	end
	Config.Retire(settings, char)
	self.issues = {}
	NoteTypes(settings, self.defaults, nil, self.issues)
	account:Fill({ settings = self.defaults })
	-- the wheel's own preset is a list, which Fill leaves as it is: its missing slices are added here
	Config.Merge(self.defaults.ui.wheel.sets.default, settings.ui.wheel.sets.default)
	self:Validate(settings, nil, nil, self.issues)

	-- a section written by a newer internal version of its module (personality, emotion, memories, relationships,
	-- arcs) is neither completed nor validated: Fill and Validate would reset what this version does not know. The
	-- module sees it as it is and goes read-only (ADR 0006 §5, #154).
	local defaults, versions = DeepCopy(self.characterDefaults), {}
	self.newerSections = {}
	for key, def in pairs(self.characterDefaults) do
		local version, saved = def.version, char[key]
		if version and type(saved) == "table" and type(saved.version) == "number" and saved.version > version
			and saved.version < math.huge then
			self.newerSections[key], defaults[key] = true, nil
		elseif version then
			versions[key], defaults[key].version = version, nil
		end
	end
	NoteTypes(char, defaults, "character", self.issues)
	character:Fill(defaults)
	-- the version of a section is not a default to Fill: a damaged one is judged by Validate and by its module. A section
	-- without one gets today's, as before Store
	for key, version in pairs(versions) do
		defaults[key].version = version
		if char[key].version == nil then char[key].version = version end
	end
	self:Validate(char, defaults, "character", self.issues)
	self.noticed = nil

	NS.db, NS.cdb = settings, char
	-- the account-level table, for the shared list of people (#114): data that will not be saved is not touched or used
	NS.gdb = (not self.readOnly.global) and account.data or nil
	return settings
end

---------------------------------------------------------------------------
-- Data that is not saved: from a newer version (#389), or whose migration failed (ADR 0069). It is read and never written,
-- so what changes in this session is lost. Say it
---------------------------------------------------------------------------
-- the parts in the order the notice names them
Config.READ_ONLY_PARTS = { "settings", "character", "personality", "emotion", "memories", "relationships", "arcs",
	"songbook", "sharedPlayers" }

---The parts of the saved data that are only read: the whole settings or character file (a newer schema, or a failed
---migration), a section of the character (a newer internal version) or the account's shared list of people.
---@return string[] parts of Config.READ_ONLY_PARTS, empty when everything is saved as usual
function Config:ReadOnlyParts()
	local found = {}
	local ro = self.readOnly or {}
	if ro.global then found.settings = true end
	if ro.character then
		found.character = true
	else
		for key in pairs(self.newerSections or {}) do found[key] = true end
	end
	local shared = NS.gdb and NS.gdb.sharedPlayers
	local version = NS.Relationships and NS.Relationships.SHARED_VERSION
	if type(shared) == "table" and version and (tonumber(shared.version) or 0) > version then found.sharedPlayers = true end
	local out = {}
	for _, id in ipairs(self.READ_ONLY_PARTS) do
		if found[id] then table.insert(out, id) end
	end
	return out
end

---Is a file read-only because its migration failed, and not because a newer version wrote it?
---@param kind "global"|"character"
---@return boolean
function Config:MigrationFailed(kind)
	local why = self.readOnlyWhy and self.readOnlyWhy[kind]
	return why ~= nil and why ~= "newer"
end

---The notice about data that is not saved, in the language in use: one line for what could not be
---migrated, one for what a newer version wrote (only this one is solved by an update). nil when everything is saved as usual.
---@return string?
function Config:ReadOnlyNotice()
	local parts = self:ReadOnlyParts()
	if #parts == 0 then return nil end
	local newer, failed, lines = {}, {}, {}
	for _, id in ipairs(parts) do
		local broken = (id == "settings" and self:MigrationFailed("global")) or (id == "character" and self:MigrationFailed("character"))
		table.insert(broken and failed or newer, NS:L("ro_part_" .. id))
	end
	if #failed > 0 then table.insert(lines, NS:L("ro_notice_failed", table.concat(failed, ", "))) end
	if #newer > 0 then table.insert(lines, NS:L("ro_notice", table.concat(newer, ", "))) end
	return table.concat(lines, "\n")
end

---Prints the notice once per session (login or /reload; the settings panel keeps showing it).
---@return boolean said
function Config:NoticeReadOnly()
	if self.noticed or not NS.db then return false end
	local text = self:ReadOnlyNotice()
	if not text then return false end
	self.noticed = true
	NS:Print(text)
	return true
end

---------------------------------------------------------------------------
-- Lettura e scrittura per percorso ("pacing.globalCooldownSeconds")
---------------------------------------------------------------------------
local function Split(path)
	local parts = {}
	for p in path:gmatch("[^.]+") do table.insert(parts, p) end
	return parts
end

---@param path string percorso con punti, es. "ui.narrator.alpha"
---@return any
function Config:Get(path)
	local v = NS.db
	for _, p in ipairs(Split(path)) do
		if type(v) ~= "table" then return nil end
		v = v[p]
	end
	return v
end

-- Restituisce true e il valore salvato, oppure false se il valore non è valido.
---Scrive un'impostazione dopo averla validata.
---@param path string
---@param value any
---@return boolean ok
---@return any? saved il valore salvato (già limitato o normalizzato)
function Config:Set(path, value)
	local parts = Split(path)
	local parent, def = NS.db, self.defaults
	for i = 1, #parts - 1 do
		parent, def = parent and parent[parts[i]], def and def[parts[i]]
	end
	local key = parts[#parts]
	def = def and def[key]
	if type(parent) ~= "table" or def == nil or type(def) == "table" then return false end
	if type(def) == "number" then value = tonumber(value) end
	if type(def) == "boolean" and type(value) == "string" then
		if value == "true" or value == "on" then value = true elseif value == "false" or value == "off" then value = false end
	end
	if type(value) ~= type(def) then return false end
	if self.rules[path] then value = CheckRule(self.rules[path], value) end
	if path == "locale" then value = self:NormalizeLocale(value) end
	if value == nil then return false end
	parent[key] = value
	self:Changed(path)
	return true, value
end

---------------------------------------------------------------------------
-- "Settings changed" (#192): one notice that every open window follows (UI/Widgets.lua W.Window, the settings panel,
-- the narrator and the dialogue window). Config:Set sends it; code that writes NS.db directly calls Config:Changed.
---------------------------------------------------------------------------
Config.listeners = {}
local notifying = false

---@param fn fun(path?: string)
function Config:OnChange(fn)
	table.insert(self.listeners, fn)
end

---Tells the open windows that a setting changed. A listener that changes a setting does not start another round.
---@param path? string the setting, when one is known
function Config:Changed(path)
	if notifying then return end
	notifying = true
	for _, fn in ipairs(self.listeners) do
		local ok, err = pcall(fn, path)
		if not ok and NS.Diagnostics then NS.Diagnostics:Error("config:changed", tostring(err)) end
	end
	notifying = false
end
