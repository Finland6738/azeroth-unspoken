<!--
Write the title and the description in English. Say what changed and WHY, and say honestly what you did NOT verify
(in particular everything that needs the real game client).
-->

## What and why

<!-- A short summary of the change. -->

## Not verified

<!-- Everything that could not be checked offline (the real client, real Total RP 3...). Write "nothing" if so. -->

## Checklist

Every step or fix PR updates the CHANGELOG, the affected docs and the affected wiki pages **in the same PR**
([CONTRIBUTING.md](../CONTRIBUTING.md), section 8). The wiki is never edited on GitHub: it is published from `docs/wiki/`.

- [ ] **I have read and agree to the [Licensing of contributions](../CONTRIBUTING.md#licensing-of-contributions) in CONTRIBUTING.md** (required), and external contributors have signed off their commits (`git commit -s`, Developer Certificate of Origin).
- [ ] The tests of what I changed pass **on my machine** (no workflow runs them: say here which ran and on which commit). A whole suite, `Tests/run_fast.py` (minutes) or `Tests/run_tests.py` (hours), is the owner's choice: say whether one ran.
- [ ] `python -I -X utf8 tools/kit.py check` passes (`tools/kit.py fetch` first, in a fresh working copy).
- [ ] `CHANGELOG.md` is updated, in the "Unreleased" section, in the group of this step or fix.
- [ ] The docs are updated: `docs/ARCHITECTURE.md`, an ADR in `docs/adr/` if a decision changed (and the ADR index), `AzerothUnspoken/PACK_FORMAT.md` if the pack API changed, `README.md` **and** `README.it.md` for commands, numbers, privacy and status.
- [ ] **The wiki pages in `docs/wiki/` are updated for any user-visible change** (commands, settings, defaults, behavior, privacy, troubleshooting).
- [ ] `docs/G1_checklist.md` is updated if the behavior needs confirmation in the real client.
- [ ] Literary forms (inscriptions, songs, rhymes, hymns, laments) pass the review checklist of [CONTRIBUTING.md](../CONTRIBUTING.md#literary-forms): attributed, original, metre counted, private voice only.
- [ ] No personal data anywhere: no names, emails or personal paths (only `Finland6738` and noreply addresses).
- [ ] If the PR is a pure refactor or tests only and nothing needs documenting: the label `no-docs-needed` is set (otherwise the "Docs rule" check fails for changes under `AzerothUnspoken/` or any other `AzerothUnspoken_*` folder).

Closes #
