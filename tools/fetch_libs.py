r"""The third-party libraries embedded in Azeroth Unspoken: what, from where, at which tag, and the SHA-256 of every
file (ADR 0068, ADR 0069). The files are committed in AzerothUnspoken/Libs/ exactly as they are at the tag, so that
`git archive`, the installer, the worktrees and the tests need no network. Nothing else is allowed under Libs/.

To add or raise a library, change the table below, run the download and commit the files together with it
(docs/third-party.md). A file whose SHA-256 differs from the table is refused and nothing is written.

Usage, from the repository root:
  python -I -X utf8 tools/fetch_libs.py           download the files at their tags into AzerothUnspoken/Libs/
  python -I -X utf8 tools/fetch_libs.py --check   check, without a network, that the files there are those bytes

The checks of Tests/ that judge the project's own code skip a file only when it is one of these, byte for byte
(`pinned`), so nothing of ours can hide under Libs/.
"""
import hashlib
import os
import sys
import urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
LIBS = "AzerothUnspoken/Libs"

# azeroth-lib (MIT): only the modules in use are shipped, each as the one .lua the .toc lists (no .xml). A module is
# one line here, "Name": SHA-256 of AzerothLib-Name-1.0/AzerothLib-Name-1.0.lua at the tag.
AZEROTH_LIB_TAG = "v0.7.1"
AZEROTH_LIB_MODULES = {
    "Jobs": "bcb18e5cbb1157bcd9486a1a9f7af78bd9a7fede1169ca38be9f68b00565c286",   # Core/Packs.lua: work spread over frames
    "Store": "8f8660e2665b545c5fe920b9e3ffab4c0875e39d79f59a5490e1f8cdb505e5e7",  # Core/Config.lua: the saved data
}
# the library's LICENSE: it travels with the first module
AZEROTH_LIB_LICENCE = "6e462e9d79733809bb015ebeed00be08fa0bf06d2325e60d6bd372a152fa4edc"
# never shipped: the addon sends nothing to anybody (ADR 0002)
NEVER = ("Comm",)


def libraries():
    """[{folder, repository, tag, files}] of the libraries that ship. files: (path in the repository, path under
    Libs/<folder>/, SHA-256)."""
    out = [{
        "folder": "LibStub",
        "repository": "WoWUIDev/Ace3",      # LibStub alone: public domain, its header says so
        "tag": "Release-r1403",
        "files": (("LibStub/LibStub.lua", "LibStub.lua",
                   "26401bc42c26d1d1b6f7ad9410aa464edcbe4d32d74ebadeeecd8c0110236f7d"),),
    }]
    refused = sorted(set(AZEROTH_LIB_MODULES) & set(NEVER))
    if refused:
        raise SystemExit(f"never shipped (ADR 0002): {', '.join(refused)}")
    if AZEROTH_LIB_MODULES:
        paths = [(f"AzerothLib-{name}-1.0/AzerothLib-{name}-1.0.lua", sha) for name, sha in AZEROTH_LIB_MODULES.items()]
        out.append({
            "folder": "AzerothLib",
            "repository": "Finland6738/azeroth-lib",
            "tag": AZEROTH_LIB_TAG,
            "files": tuple((p, p, sha) for p, sha in paths) + (("LICENSE", "LICENSE", AZEROTH_LIB_LICENCE),),
        })
    return out


def wanted():
    """{path from the repository root, forward slashes: (url, SHA-256)} of every file that must be under Libs/."""
    out = {}
    for lib in libraries():
        base = f"https://raw.githubusercontent.com/{lib['repository']}/refs/tags/{lib['tag']}/"
        for source, target, sha in lib["files"]:
            out[f"{LIBS}/{lib['folder']}/{target}"] = (base + source, sha)
    return out


def digest(data):
    return hashlib.sha256(data).hexdigest()


def read(path):
    """The bytes as they are on disk (never text mode: the hash must be the same on Windows)."""
    with open(path, "rb") as f:
        return f.read()


def present(root=ROOT):
    """The files there are under Libs/, as paths from the repository root with forward slashes."""
    out = []
    for base, _, names in os.walk(os.path.join(root, *LIBS.split("/"))):
        out += [os.path.relpath(os.path.join(base, n), root).replace(os.sep, "/") for n in names]
    return sorted(out)


def problems(root=ROOT):
    """What is wrong under Libs/, as sentences: a file missing, changed or unknown to the table. No network."""
    table, out = wanted(), []
    for rel, (_, sha) in sorted(table.items()):
        path = os.path.join(root, *rel.split("/"))
        if not os.path.isfile(path):
            out.append(f"{rel}: missing")
        elif digest(read(path)) != sha:
            out.append(f"{rel}: not the pinned bytes")
    out += [f"{rel}: unknown to tools/fetch_libs.py" for rel in present(root) if rel not in table]
    return out


def key(path):
    """A path in the form `pinned` uses, to compare paths written in different ways."""
    return os.path.normcase(os.path.realpath(path))


def pinned(root=ROOT):
    """The files under Libs/ that are third-party code, byte for byte: the only ones a check of our own code skips."""
    out = set()
    for rel, (_, sha) in wanted().items():
        path = os.path.join(root, *rel.split("/"))
        if os.path.isfile(path) and digest(read(path)) == sha:
            out.add(key(path))
    return out


def download(url):
    with urllib.request.urlopen(url, timeout=60) as response:
        return response.read()


def fetch(root=ROOT, opener=download):
    """Downloads every file, checks all the hashes, then writes. Returns the exit code."""
    got, bad = {}, []
    for rel, (url, sha) in sorted(wanted().items()):
        data = opener(url)
        if digest(data) != sha:
            bad.append(f"{rel}: refused, SHA-256 {digest(data)} instead of {sha} ({url})")
        got[rel] = data
    if bad:
        print("\n".join(bad))
        print("Nothing was written.")
        return 1
    for rel, data in got.items():
        path = os.path.join(root, *rel.split("/"))
        os.makedirs(os.path.dirname(path), exist_ok=True)
        with open(path, "wb") as f:
            f.write(data)
        print(f"{rel}: written")
    return report(root)


def report(root=ROOT):
    """Prints the problems of Libs/ and returns the exit code."""
    found = problems(root)
    for line in found:
        print(line)
    if not found:
        print(f"{LIBS}: {len(wanted())} file(s), the pinned bytes and nothing else.")
    return 1 if found else 0


def main(argv):
    if argv == ["--check"]:
        return report()
    if argv:
        print(__doc__)
        return 2
    return fetch()


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
