"""Shared harness of the offline tests of Azeroth Unspoken: the simulated client, the loader of the addon and the runner of
one Lua test file. Used by run_tests.py (the whole suite) and run_fast.py (the fast suite, #397)."""
import json, re, subprocess, sys, os
from lupa import lua51

HERE = os.path.dirname(os.path.abspath(__file__))
ADDON = os.path.abspath(sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, "..", "AzerothUnspoken"))
ADDON_NAME = os.path.basename(ADDON)
EXAMPLE = os.path.join(os.path.dirname(ADDON), ADDON_NAME + "_Example")
VERSI = os.path.join(os.path.dirname(ADDON), ADDON_NAME + "_Versi")
ROOT = os.path.dirname(ADDON)


def pack_folders():
    """The folders of the download loaded on demand (#85, #101): their .toc declares a language or a region."""
    out = []
    for d in sorted(os.listdir(ROOT)):
        toc = os.path.join(ROOT, d, d + ".toc")
        text = open(toc, encoding="utf-8").read() if os.path.isfile(toc) else ""
        # R4 (ADR 0061): the 18+ pack (X-AzerothUnspoken-Romance) is not part of the download; TestRomance18 loads it
        if d.startswith(ADDON_NAME + "_") and "## X-AzerothUnspoken-" in text and "## X-AzerothUnspoken-Romance:" not in text:
            out.append(d)
    return out


PACKS = pack_folders()

FAILURES = []
def check(cond, msg):
    if not cond:
        FAILURES.append(msg)
        print("  FALLITO:", msg)
    return cond


def toc_files(folder, name):
    toc = open(os.path.join(folder, name + ".toc"), encoding="utf-8").read().splitlines()
    return [l.strip() for l in toc if l.strip() and not l.lstrip().startswith("#")]


def run_file(lua, path, name, *args):
    src = open(path, encoding="utf-8").read()
    chunk = lua.eval("function(src, name) return assert(loadstring(src, name)) end")(src, "@" + name)
    return chunk(*args)


def load_addon(saved_global=None, saved_char=None, with_example=True, epoch=None, zone=None, packs="all", own=None,
               client_locale=None, before=None):
    """Runtime nuovo: finta API, file nell'ordine del .toc con (ADDON, NS), ADDON_LOADED.
    saved_global/saved_char: SavedVariables come testo Lua (/reload: vedi SERIALIZE nel mock);
    epoch: ora del client (secondi), zone: zona in cui il personaggio entra nel mondo.
    packs: "all" = every language and regional folder in memory and every region built (a development install: the
    validator and the selection see the whole database); "lazy" = folders installed as LoadOnDemand, loaded by
    Core/Packs.lua like in the client; "none" = folders not installed.
    client_locale: None = an English client; a code such as "deDE" or "itIT" makes GetLocale answer it (#484).
    own: None = every line of every class and race (a development install); (class, race) = the character, e.g.
    ("MAGE", "Human"): only its lines are registered, as in the client (C0f, ADR 0053).
    before: a function(lua) called when the simulated client is ready and no file of the addon has run yet."""
    lua = lua51.LuaRuntime(unpack_returned_tuples=True)
    lua.execute(open(os.path.join(HERE, "MockWoWAPI.lua"), encoding="utf-8").read())
    if client_locale is not None:
        lua.execute(f'CLIENT_LOCALE = "{client_locale}"')   # the client's own language (GetLocale), before the addon loads
    if epoch is not None:
        lua.execute(f"FAKE_EPOCH = {epoch}")
    if zone is not None:
        lua.execute(f'P.zone = "{zone}"')
    if own is not None:
        lua.execute(f'AZEROTHUNSPOKEN_ALL_LINES = nil; P.class, P.race = "{own[0]}", "{own[1]}"')
    if saved_global is not None:
        lua.execute("AzerothUnspokenDB = " + saved_global)
    if saved_char is not None:
        lua.execute("AzerothUnspokenCharacterDB = " + saved_char)
    if before is not None:
        before(lua)
    ns = lua.table()
    for f in toc_files(ADDON, ADDON_NAME):
        run_file(lua, os.path.join(ADDON, f.replace("\\", "/")), f, ADDON_NAME, ns)
    if packs != "none":
        lua.globals().INSTALL_PACKS(ROOT.replace("\\", "/"), lua.table_from(PACKS), packs == "all")
    # C0b (ADR 0049): a change of area is spread over frames in the client; the tests build it in one go unless they
    # set a budget themselves (TestPacks does, for the build over frames)
    lua.execute("AzerothUnspoken.Packs.BUDGET_MS = math.huge")
    lua.globals().FIRE("ADDON_LOADED", ADDON_NAME)
    if packs == "all":
        lua.eval("function() AzerothUnspoken.Packs:ActivateAll() end")()
    if with_example:
        for f in toc_files(EXAMPLE, ADDON_NAME + "_Example"):
            run_file(lua, os.path.join(EXAMPLE, f), f, ADDON_NAME + "_Example", lua.table())
        lua.globals().FIRE("ADDON_LOADED", ADDON_NAME + "_Example")
    # come il client: ADDON_LOADED di ogni addon, poi PLAYER_LOGIN, poi PLAYER_ENTERING_WORLD
    lua.globals().ENTER_GAME(True, False)
    return lua, lua.globals().AzerothUnspoken


# the Lua test files, in order; each runs in a runtime of its own (CONTRIBUTING, section 6)
LUA_TESTS = ("TestMock", "TestUtil", "TestCompat", "TestConfig", "TestChanges", "TestEventBus", "TestContext", "TestNames", "TestPlayerNames", "TestChatGateway", "TestNarrator", "TestWizardConsent", "TestWindows", "TestMainWindow",
             "TestDirector", "TestNarrativeDirector", "TestSchema", "TestValidator", "TestSoul", "TestEmotion", "TestMemory", "TestRelations", "TestPlayers", "TestNPCLevels", "TestNPCRomance", "TestRomance", "TestRomanceFrame", "TestRomanceContent", "TestRomanceSameSex", "TestRomance18", "TestPromises", "TestFavours", "TestLocalReputation", "TestHostility", "TestNotices", "TestProximityShared",
             "TestOtherPlace", "TestLocale", "TestNPCAlive", "TestArcs", "TestCommands", "TestProfile", "TestProbeCombat", "TestContent", "TestScale",
             "TestSelection", "TestWorld", "TestDynamism", "TestKeyClaims", "TestPacks", "TestKeyboard", "TestKeyboardCombat", "TestLiterary",
             "TestLiteraryMeta", "TestSongbook", "TestNemesis", "TestCompanion", "TestIdentity", "TestLayout", "TestAssets", "TestTheme", "TestWidgets", "TestEmoteWheel", "TestPopups", "TestBard", "TestClientLocale")
# the files that run on a client in another language than English (#484, M-14): the mock client answers GetLocale with it
CLIENT_LOCALES = {"TestClientLocale": "deDE"}
# the files that read the whole content database (their time grows with every content wave): not in the fast suite
CONTENT_LUA_TESTS = ("TestContent", "TestScale", "TestRomanceContent")


def run_lua_test(name):
    # TestPacks: the folders of the download are loaded by Core/Packs.lua like in the client (#85, #101)
    lt, nst = load_addon(packs="lazy" if name == "TestPacks" else "all", client_locale=CLIENT_LOCALES.get(name))
    # un'installazione nuova parte in inglese (#132); i test dei testi sono scritti in italiano, quindi la lingua si
    # imposta a "it" come farebbe un utente. TestConfig prova invece il predefinito, senza toccare la lingua.
    if name not in ("TestConfig", "TestPacks", "TestClientLocale"):
        nst.db.locale = "it"
    if name == "TestScale":
        # R1: il generatore dell'archivio sintetico (solo per i test, mai nel .toc)
        run_file(lt, os.path.join(HERE, "SyntheticArchive.lua"), "SyntheticArchive.lua")
    if name == "TestRomance18":
        # R4: the 18+ pack is installed from the repository, like a player who downloads it from the GitHub release
        lt.globals().REPO_ROOT = ROOT.replace("\\", "/")
    if name == "TestChanges":
        # CODE-4: the mechanism is tried on a second instance of its file, where nobody listens yet
        lt.globals().REPO_ROOT = ROOT.replace("\\", "/")
    if name == "TestPacks":
        # C0b: the regional files are read back to compare them with the pieces kept in memory
        lt.globals().REPO_ROOT = ROOT.replace("\\", "/")
    run_file(lt, os.path.join(HERE, name + ".lua"), name + ".lua", nst)
    t = lt.globals().T
    print(f"  {name}: {t.passed} superati, {t.failed} falliti")
    for f in t.failures.values():
        check(False, f"{name}: {f}")
