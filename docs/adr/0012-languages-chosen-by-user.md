# 0012. Languages chosen by the user, independent of the client

- Status: Accepted; items 3, 5 and 8 amended by [ADR 0063](0063-one-folder-per-language-texts-by-context-built-on-demand.md) (LANG-3, 2026-12-08: see "Amended by ADR 0063" below)
- Date: 2026-10-29 (from [ROADMAP.md](../../ROADMAP.md), "Decisions already made", no. 1, and the notes of S1)

## Context

The reference WoW Forever client is in English, but the addon was born for Italian players, and roleplay is often done in the language one prefers to read and write. Tying the addon's language to the client's would force people to read English lines even if they want Italian, and vice versa.

## Decision

1. **The language is chosen in the settings** (`settings.locale`) and applies to the lines and to the addon's interface. It does not depend on `GetLocale()`.
2. **The language code is the short one used by packs** (`it`, `en`, `de`…), not the client's (`itIT`). `Config:NormalizeLocale` also accepts `itIT`/`enUS` and `IT`, and maps them to the short code. The GDD (§11.4) used `itIT`; the roadmap prevails.
3. **Initial languages**: Italian and English. If an interface text is missing in the chosen language, **it falls back to Italian**, then to the key itself (`NS:L`).
4. **Languages are never mixed**: a line only appears in the languages it is written in; each line has one text per language (`it = "…"`, `en = "…"`). A line with no text in the chosen language is not eligible.
5. **Languages are extensible through packs**: `AzerothUnspoken:RegisterLanguage("de", { name = "Deutsch", ui = {…} })` adds a language; `AddTranslations(lang, map)` translates lines from other packs. Interface texts live in `Data/<language>/Interface.lua` (`itIT`, `enUS`).
6. **Localized names** of classes, races, factions and creature types (placeholders `{class}`, `{race}`…) come from the language chosen by the user, with the gender form (`{g:maschile|femminile}`), not from the client's.
7. **The IT and EN variants preserve intention and register**; they are not mechanical calques (GDD §5.4).
8. **Exception**: the key binding names in *Options → Keybindings* (`BINDING_NAME_*`; "Comandi" in the Italian client) use the client's language (`GetLocale() == "itIT"` → Italian, otherwise English), because that screen is read before the user chooses the addon's language.

### Amended by ADR 0063 (LANG-3, 2026-12-08)

- Item 3: a missing interface text falls back to **English**, the core's language (it already did since R1; `NS:L`, and `NS:Grammar` for the localized names of item 6), then to the key.
- Item 5: the interface of every language but English lives in `Interface/` of its own folder (`AzerothUnspoken_itIT/Interface/Interface.lua`...); English stays in `Data/enUS/` of the core. The languages offered are the language folders installed and ticked in the client's AddOns list.
- Item 8 is withdrawn: the key binding names follow **the language chosen in the addon**, like everything else. The core sets the English names (`NS.BINDING_NAMES`); each language folder names them in `Interface/Bindings.lua`, set when that language is in use. The folder of the chosen language loads during the login, before the key bindings window can be opened; whether that window shows names set by a LoadOnDemand folder is unproven in game (ADR 0063, section 8). An Italian client with English chosen now shows English names.

## Alternatives considered

- **Following the client's language.** Simple, but it does not respect the user's preference and makes the addon almost useless for people who play with a client in one language and want to read in another.
- **Mixing languages** (a line in one language, fallback in another). It breaks immersion. Better silence or a different line.
- **A single text file with all the languages.** It does not scale when languages and third-party packs are added.

## Consequences

- Positive: every player reads in the language they prefer; adding a language does not require touching the engine.
- Negative:
  - every new line must be written in at least Italian and English to be complete; whoever writes a new language must translate the existing lines to see them;
  - conditions that depend on names (for example `zone = "Duskwood"`) use the **client's** names (English), not those of the user's language.
- The v2 data schema (step S3) will move the texts per language into separate files (`Data/itIT/`, `Data/enUS/`) with several variants per id, and a validator for missing languages.
- Since R1 ([ADR 0025](0025-language-and-regional-packs-loaded-on-demand.md)) the phrase texts of each language are in their own LoadOnDemand folder (`AzerothUnspoken_enUS`, `AzerothUnspoken_itIT`) and only the chosen language is loaded; the interface strings of every language stay in the base addon. Changing language switches the interface at once and the phrases after a reload.

## References

- GDD §9.
- `Core/Bootstrap.lua` (`RegisterLanguage`, `NS:L`, `NS:Grammar`, `NS:ApplyBindingNames`), `Core/Config.lua` (`NormalizeLocale`), `Data/enUS/Interface.lua`, `AzerothUnspoken_itIT/Interface/Interface.lua` (ADR 0063).
- [PACK_FORMAT.md](../../AzerothUnspoken/PACK_FORMAT.md), "New languages" section.
