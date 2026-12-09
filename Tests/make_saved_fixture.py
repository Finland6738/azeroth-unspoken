"""Makes Tests/fixtures/saved-<version>.lua: the SavedVariables a RELEASE of the addon writes (#484, M-14).

The migrations are tested with the shapes a real release leaves on disk, not with shapes written by hand. This script
runs an unzipped release (the folder of an old tag, from `git archive <tag>`) in the offline client, plays a short
session (NPC dialogues, a person chosen by the user, a few zone changes, a fight) and writes both SavedVariables files as
Lua text. It is run once per release that should stay tested; the generated file is committed.

    git archive v0.3.4 | tar -x -C /tmp/old
    python -I -X utf8 Tests/make_saved_fixture.py /tmp/old/AzerothUnspoken 0.3.4

Tests/check_saved_release.py loads every fixture into the current addon.
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
old = os.path.abspath(sys.argv[1])
version = sys.argv[2]
sys.argv = [sys.argv[0], old]
import harness  # noqa: E402

lua, ns = harness.load_addon(with_example=False, zone="Durotar")
g = lua.globals()
g.P.npc = lua.eval("{ name = 'Pip', guid = 'Creature-0-3134-0-6-1234-0000A2E9A1' }")
for _ in range(3):
    g.ADVANCE(20)
    g.FIRE("GOSSIP_SHOW")
lua.execute("""
    local R = AzerothUnspoken.Relationships
    R:AddPlayer("Aldric-Stormrage", "user")
    R:SetAxis("player", "Aldric-Stormrage", "trust", 55)
    R:SetAxis("player", "Aldric-Stormrage", "affection", 45)
    R:SetNote("player", "Aldric-Stormrage", "He saved my life")
    R:SetLabel("player", "Aldric-Stormrage", "sword brother")
    R:Observe("Aldric-Stormrage", "group")
""")
g.ADVANCE(30)
g.FIRE("PLAYER_REGEN_DISABLED")
g.ADVANCE(20)
g.FIRE("PLAYER_REGEN_ENABLED")
g.ADVANCE(40)
out = os.path.join(HERE, "fixtures", f"saved-{version}.lua")
os.makedirs(os.path.dirname(out), exist_ok=True)
glob = lua.eval("function() return SERIALIZE(AzerothUnspokenDB) end")()
char = lua.eval("function() return SERIALIZE(AzerothUnspokenCharacterDB) end")()
with open(out, "w", encoding="utf-8", newline="\n") as f:
    f.write(f"-- SavedVariables written by release {version} in the offline client (Tests/make_saved_fixture.py).\n")
    f.write("-- Two Lua expressions, one per line: the account file, then the character's file.\n")
    f.write(glob + "\n")
    f.write(char + "\n")
print("written", out, len(glob), len(char))
