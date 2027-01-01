# 0071. The kit enters in two rounds: first fetched beside the addon, not loaded and not shipped

- Status: Accepted (the owner's yes of 2027-01-01 to the kit in every addon, with the refactor written in the roadmap and not started; that the game does not load it in the first round was proposed to them, without an objection). Applies [ADR 0068](0068-shared-code-comes-from-azeroth-lib-and-the-kit.md)
- Date: 2027-01-01

## Context

[azeroth-kit](https://github.com/Finland6738/azeroth-kit) (GPL-3.0, same owner), the common interface and development tools of the owner's addons, has its first version, `v1.0.0`. It enters each addon in two rounds ([its plan](https://github.com/Finland6738/azeroth-kit/blob/v1.0.0/docs/roadmap/K4-addons.md)). Four facts decide how it enters this one:

- A working copy of it is about 28 MB, tests and documents included. [Its own rule](https://github.com/Finland6738/azeroth-kit/blob/v1.0.0/docs/adr/0001-how-the-kit-reaches-an-addon.md) is that the copy is fetched at a tag, never committed.
- Its `tools/kit.py` reads the tag only from a `.pkgmeta`. This repository had none: `tools/package_release.py` packs what git tracks.
- The third-party libraries are committed in `AzerothUnspoken/Libs/` with their SHA-256 ([ADR 0069](0069-the-port-to-azeroth-lib-takes-jobs-and-store-only.md)), and nothing else may be there.
- `tools/install_addon.py` copies whole addon folders from the disk, also what git ignores.

## Decision

1. **Round 1, now.** The kit is in the repository as a tag, not as files. Nothing in the game loads it and nothing of it is in a zip. The player notices nothing.
2. **It is fetched into `vendor/AzerothKit`**, at the root and outside every addon folder, which git ignores. So the packager, the installer and the checks of `Libs/` need no exception for it, with a fetched copy and without one.
3. **Two jobs, two folders.** `AzerothUnspoken/Libs/` with `tools/fetch_libs.py`: small files of others, committed, that ship. `vendor/` with `tools/kit.py`: the kit, fetched.
4. **`.pkgmeta` holds the tag of the kit and nothing else**: no `package-as`, no `ignore`, and not the libraries. `tools/package_release.py` stays the only packager. No workflow of this repository runs another one, and the repository has no webhook and no secret that would let CurseForge build from it (looked at on 2027-01-01; the settings of the project on CurseForge itself were not seen).
5. **`tools/kit.py` is an exact copy** of the kit's file at the tag, never edited here. `kit.toml` lists the folders of the main package, their `.toc` files and the two languages. The 18+ pack is left out of it, as the packager leaves it out of the main zip ([ADR 0061](0061-active-romance-flirt-answers-an-affinity-table-one-beloved-and-three-tone-tiers.md)).
6. **`tools/kit.py check` is a local check before a pull request**, after `tools/kit.py fetch`. `Tests/check_package.py` has a section for the kit: it fails if a `.toc` or an `.xml` names the kit, if a zip or an addon folder holds it or `kit.toml`, or if `.pkgmeta` says something else. It needs no fetched copy.
7. **Round 2 is the refactor**, planned in [the roadmap of the kit](../roadmap-kit.md) and not started: the owner opens it. Until then no theme, widget, mock client or tool is replaced. From now on each new tag of the kit is taken, with `tools/kit.py raise <tag>`.

## Alternatives considered

- **`AzerothUnspoken/Libs/AzerothKit`, as the sister addons do.** The installer would copy its 28 MB into the game, and `fetch_libs.problems` and the installer would need an exception each, which is where a file could hide.
- **Commit it, as the libraries.** 28 MB, or about 12 MB of what ships, again in the history at every tag, and a copy that is committed gets edited.
- **The tag in the table of `tools/fetch_libs.py`.** `kit.py` reads it only from `.pkgmeta`, and a second place could differ.
- **Move the libraries to `.pkgmeta` too.** One tool for all, but the build, the installer and the tests would then need the network. ADR 0069 chose the opposite.
- **Load it at once.** About 1,200 KB of memory for every player, for nothing to see.

## Consequences

- The tools of the kit need Python 3.11 or later; those of this repository do not change.
- A fresh working copy needs one `tools/kit.py fetch` with a network before `tools/kit.py check`. Everything else works without.
- Each worktree that fetches has its own 28 MB.
- A tag can be moved on GitHub, and `kit.py` trusts it. While nothing ships that is enough; before the kit ships its SHA-256 is pinned too (step KIT-1 of the plan).
- Not tried in the game: there is nothing to try.

## References

`.pkgmeta`, `kit.toml`, `tools/kit.py`, `Tests/check_package.py` (section 8), [docs/roadmap-kit.md](../roadmap-kit.md), [docs/third-party.md](../third-party.md).
