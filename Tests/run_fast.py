"""The fast suite of Azeroth Unspoken: the code and the documents, without the content counts and the benchmarks (#397, B-39).

Usage: python -I -X utf8 Tests/run_fast.py [addon folder]     (exit code 1 if a check fails)

It runs what a code or documentation change can break, in minutes:
  * every Lua test file of Tests/ except the ones that read the whole content database (harness.CONTENT_LUA_TESTS);
  * the API check against the Forever dump (skipped with a warning when the dump is not there; AU_REQUIRE_API=1 makes
    that a failure, as in CI), the documentation, wiki, link, locale, theme, mockup, privacy, workflow and packaging
    checks, the consistency of versions, numbers and the SavedVariables of releases (Tests/check_consistency.py), and the
    layers and sizes of the code (Tests/check_layers.py).
It does not replace Tests/run_tests.py: the whole suite (content counts, the validator, the benchmarks, the archive)
still runs before a content wave or a release. No workflow runs either suite (ADR 0022).
"""
import os
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import harness  # noqa: E402
from harness import ADDON, ROOT, EXAMPLE, VERSI, PACKS, FAILURES, check, run_lua_test  # noqa: E402

print("TEST LUA (fast: no content files)")
for name in harness.LUA_TESTS:
    if name not in harness.CONTENT_LUA_TESTS:
        run_lua_test(name)

SCRIPTS = (
    ("check_docs.py", [ROOT]),
    ("check_rules.py", []),
    ("check_peoples.py", []),
    ("check_privacy.py", []),
    ("check_user_block.py", []),
    ("check_media.py", []),
    ("check_locale.py", []),
    ("check_theme_colors.py", []),
    ("check_mockups.py", []),
    ("check_package.py", []),
    ("check_consistency.py", [ADDON]),
    ("check_layers.py", []),
)
print("\nSCRIPTS")
api = subprocess.run([sys.executable, "-I", "-X", "utf8", os.path.join(HERE, "check_api.py"), ADDON, EXAMPLE, VERSI]
                     + [os.path.join(ROOT, d) for d in PACKS], capture_output=True, text=True, encoding="utf-8")
print("\n".join("  " + l for l in api.stdout.rstrip().split("\n") if "  ok  " not in l))
if api.stdout.startswith("SALTATO"):
    print("  WARNING: the API check was skipped (no Forever dump)")
    check(not os.environ.get("AU_REQUIRE_API"), "AU_REQUIRE_API: the API dump must be there (check_api.py was skipped)")
else:
    check(api.returncode == 0, "check_api.py: functions and events used are in the dump (or explained)")
for script, args in SCRIPTS:
    proc = subprocess.run([sys.executable, "-I", "-X", "utf8", os.path.join(HERE, script)] + args,
                          capture_output=True, text=True, encoding="utf-8")
    print(f"  {script}")
    print("\n".join("    " + l for l in proc.stdout.rstrip().split("\n") if "  ok  " not in l))
    check(proc.returncode == 0, f"{script}: passes")

print("\n" + ("FAST SUITE: ALL CHECKS PASSED" if not FAILURES else f"FAST SUITE: {len(FAILURES)} CHECKS FAILED"))
sys.exit(1 if FAILURES else 0)
