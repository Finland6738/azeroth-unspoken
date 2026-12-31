# 0022. Automatic rules: CI, a docs check and the wiki sync

- Status: Accepted, amended on 2026-11-25 and on 2026-12-26 (the tests left the workflows: point 1 no longer holds)
- Date: 2026-10-29 (task R1)

## Context

The project is developed by one owner and by automated sessions, one PR at a time ([ADR 0009](0009-git-flow-branch-pr-squash.md)). Until now the rules were written down and followed by discipline: tests were run by hand before the PR, and the documentation and the player's manual ([ADR 0013](0013-github-wiki.md)) were kept up to date only if the session remembered. Two things drifted or could drift: the tests could be skipped, and `docs/`, `CHANGELOG.md` and `docs/wiki/` could fall behind the code. ADR 0013 left two things to this task: the sync of the wiki on every merge, and the check that enforces "a change of behavior updates `docs/wiki/`".

## Decision

Three GitHub Actions workflows, a PR template, and a protection of `main`.

1. **CI (`.github/workflows/ci.yml`), job `Tests`**, on every pull request and every push to `main`: Ubuntu, Python, `lupa` pinned, then the **whole** suite (`Tests/run_tests.py`), which includes the addon tests, `check_api.py`, the examples and relative links of the docs (and, since #162, the commands, ADR links, ADR index and module list they quote), the wiki checks, the privacy scan of every tracked file (`Tests/check_privacy.py`) and the checks of the rules themselves (`Tests/check_rules.py`). The public API dump ([ADR 0010](0010-forever-api-dump-as-reference.md)) is shallow-cloned **into the runner's temporary folder only**, never committed, and passed with `AU_API_JSON`. `AU_REQUIRE_API=1` turns a missing dump from a skipped check into a failure, so CI never passes by skipping. The job's limit is 75 minutes (raised from 20 to 40 after W12, #268, when a slow runner needed 19-20 minutes for the whole suite, and to 75 after W20, when the release PR #280 needed 31 minutes).
2. **Docs rule (`.github/workflows/docs-check.yml`), job `Docs rule`**, on pull requests (and again when a label is added or removed). The rule is in `tools/check_pr_docs.py`:
   - if the PR changes anything under `AzerothUnspoken/` or any other `AzerothUnspoken_*` folder (the pack guide `AzerothUnspoken/PACK_FORMAT.md` is documentation and does not count as an addon change), it must **also** change `CHANGELOG.md` **and** at least one of `docs/` (which includes `docs/wiki/`), `README.md`, `README.it.md`, `AzerothUnspoken/PACK_FORMAT.md`;
   - unless the PR has the label **`no-docs-needed`**, for pure refactors or tests only;
   - the failure says exactly what to update. The check cannot know whether a change is user-visible: the PR template asks for the wiki pages explicitly, and the reviewer (the owner or the session itself) answers that.
3. **Wiki sync (`.github/workflows/wiki-sync.yml`)**, on a push to `main` that changes `docs/wiki/**` (or the sync tool or the workflow), and by manual dispatch. It runs `tools/sync_wiki.py` with the workflow token (`permissions: contents: write`) and commits as `github-actions[bot]`. The token goes in an HTTP header, never in a URL. If the wiki repository does not exist yet, the job **passes with a warning**. Runs are serialized (`concurrency`, never cancelled), so two merges in a row publish in order. **The wiki is never edited on GitHub:** a change made there is overwritten by the next sync.
4. **PR template (`.github/pull_request_template.md`)** with the checklist: tests, CHANGELOG, docs, wiki pages, in-game checklist, no personal data, `Closes #N`.
5. **Branch protection on `main`**: the checks `Tests` and `Docs rule` must pass before a merge; **no required reviews** (one maintainer plus automated sessions); the rule applies to administrators too, because the sessions work with the owner's token and would otherwise bypass it; no force pushes; no deletion. Branches do not have to be up to date with `main` (so a green PR is not made stale by another merge), and the squash merge keeps the history linear.
6. **Actions are pinned to a commit** (with the version in a comment), the workflows declare the least permissions they need, and no workflow runs code from a pull request with write access or secrets (`pull_request`, read-only token).

**Amendment (owner, 2026-11-25): until release 1.0, `Tests` is not a required check.** The full suite took about 30 minutes on CI after W22, and every PR had already run it locally (about 26 minutes), so each content wave waited twice for the same tests. Now only `Docs rule` is required. `Tests` still runs on every PR and on every push to `main`. Before each merge, the last run on `main` must be green; a red run is fixed by the next PR before anything else. Before release 1.0, `Tests` becomes required again, and the release needs it green. What CI adds over the local run (a Linux random stream, `check_api.py` with the API dump) is therefore found at most one merge later, not before.

**Amendment (owner, 2026-12-26): no workflow runs the tests.** `.github/workflows/ci.yml`, with its jobs `Tests` and `Fast checks`, is removed: nothing runs the suites on a push or on a pull request, and there is no manual run either. This replaces point 1 of the decision and the amendment above, the return of `Tests` as a required check before 1.0 included. `Docs rule`, `Wiki sync`, `Content coverage` and the advisory sign-off check stay: they do not run the suites, and `Docs rule` is still the one required check. `Tests/check_rules.py` fails if a workflow runs a suite again.

What this costs, and what stands in for it:

- The local run is the only proof, so the PR says which suite ran and on which commit. The whole suite takes from one to two and a half hours on a desktop, the fast one minutes.
- Nobody runs the tests on Linux any more, where the random stream differs, nor on a clean machine: a test that passes only here stays hidden.
- `check_api.py` needs the API dump ([ADR 0010](0010-forever-api-dump-as-reference.md)) on the developer's machine. Without it the check is skipped with a warning, unless `AU_REQUIRE_API=1` is set.

## Update (2026-12-31): the suites are the owner's choice

**The two suites are the owner's choice** (owner, 2026-12-31): the maintainer's sessions run the checks and the test files their change touches, then ask the owner once whether to run the whole suite, the fast one or neither. They go on without waiting: no answer means neither. They never start `run_tests.py` or `run_fast.py` without a yes. The PR says what ran. What is lost: without a suite, a change can break a part it does not seem to touch and reach `main` unseen, until somebody runs one.

## Alternatives considered

- **Reviews required before merge.** There is nobody to review: the project is maintained by one person and automated sessions. Rejected; CI is the gate.
- **A bot that edits the PR to add the missing docs.** It cannot know what changed for the player. Rejected: a failing check with a precise message is cheaper and honest.
- **Checking that the wiki changed whenever the addon changed.** Too many false positives (a fix that changes nothing visible). The "docs" alternatives plus the label `no-docs-needed` and the PR checklist were chosen instead.
- **Letting the owner bypass the checks as an administrator.** Convenient, but it would also let the automated sessions merge red PRs. The owner can still switch the protection off in the settings in an emergency.
- **Syncing the wiki from a separate workflow run after CI.** The merge to `main` already required green checks; one more layer adds complexity without adding safety.

## Consequences

- Positive: no merge with failing tests; the CHANGELOG and the docs travel with the code; the wiki is published without a manual step and cannot diverge from `docs/wiki/`.
- Negative: a PR that touches the addon needs a CHANGELOG entry and a doc (or the label); the first run of the wiki sync on `main` is the first real proof that the workflow token can push to the wiki; if the wiki repository is deleted, the sync only warns.
- The docs rule runs `tools/check_pr_docs.py` from the pull request itself, so a PR could edit the rule; the owner sees that in the diff. This is accepted for a one-maintainer project.
- What the CI does not prove: anything that needs the real client ([G1](../G1_checklist.md)).

## References

- [CONTRIBUTING.md](../../CONTRIBUTING.md), section 8; [ROADMAP.md](../../ROADMAP.md), "Git flow" and task R1.
- `.github/workflows/`, `.github/pull_request_template.md`, `tools/check_pr_docs.py`, `tools/sync_wiki.py`, `Tests/check_rules.py`, `Tests/check_privacy.py`.
- [ADR 0007](0007-offline-tests-with-lupa-and-mock.md), [ADR 0009](0009-git-flow-branch-pr-squash.md), [ADR 0013](0013-github-wiki.md).
