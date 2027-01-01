"""The one file of the kit that lives in the repository of an addon (ADR 0001, points 7 to 11). It fetches the kit and the
libraries of .pkgmeta at their tags, and passes every other command to the tools of the fetched copy.

It is copied as tools/kit.py into the addon and is never edited there. It needs Python 3.11 or later and no package.

Usage: python -I -X utf8 tools/kit.py <command>
  fetch [--force]           the kit and the libraries of .pkgmeta at their tags; --force also puts back a copy changed by hand
  raise <tag> [--force]     writes the new tag of the kit in .pkgmeta and in the workflows, and replaces tools/kit.py
  use <folder> [--force]    takes a local folder of the kit in place of the tag, to try what is not released
  use --off                 the way back to the tag
  check                     all places name the same tag, the copy and tools/kit.py are the ones of the kit
  test and any other        passed to tools/<command>.py of the fetched copy (test is tools/run_tests.py)

The reading of kit.toml is read_settings(): the tools of the kit use it too.
KIT_ARCHIVES, when set to a folder, takes <folder>/<owner>/<repository>/<tag>.zip in place of the download from GitHub.

Adapted from tools/fetch_libs.py of Azeroth Prestige, Azeroth Accord, Azeroth Threatwarden and Finland Dragon Credit Points,
same author, GPL-3.0.
"""
import sys

if sys.version_info < (3, 11):
    sys.exit("kit: Python 3.11 or later is needed")

import configparser
import hashlib
import http.client
import io
import json
import os
import re
import shutil
import stat
import subprocess
import tempfile
import time
import tomllib
import urllib.error
import urllib.parse
import urllib.request
import zipfile
import zlib
from typing import NamedTuple

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
KIT_REPO = "finland6738/azeroth-kit"   # compared in lower case
MARKER = ".fetched"                    # in every folder this tool made
STAGING_MARKER = ".kit-staging"
CACHE = "tools/.cache"

GITHUB = re.compile(r"^https://github\.com/([\w.-]+)/([\w.-]+?)(?:\.git)?/?$", re.ASCII)
TAG = re.compile(r"^[\w.+-]+(?:/[\w.+-]+)*$", re.ASCII)
KIT_TAG = re.compile(r"^v\d+\.\d+\.\d+(?:-[0-9A-Za-z.]+)?$", re.ASCII)
USES = re.compile(r"(?i)^(\s*(?:-\s+)?uses:\s*['\"]?finland6738/azeroth-kit(?:/[^@\s'\"]*)?@)([^\s'\"#]+)")
RESERVED = re.compile(r"(?i)^(con|prn|aux|nul|com\d|lpt\d)(\.|$)")

RETRY_STATUS = (429, 500, 502, 503, 504)
ATTEMPTS = 5
BACKOFF = 2.0                          # seconds before the second attempt, doubled after each failure
MAX_BYTES = 500 * 1024 * 1024          # of an archive, packed and unpacked
MAX_FILES = 30000

# Never compared and never copied: they appear by themselves where files are used.
NOISE_DIRS = ("__pycache__",)
NOISE_FILES = ("thumbs.db", "desktop.ini", ".ds_store")
# What a local kit folder holds that a tag would not.
LOCAL_DIRS = (".git", ".claude", ".idea", ".vscode", ".venv", ".release", "build", "tools/.cache", "tests/.libs")
LOCAL_FILES = (".git", "tools/local.ini")


class KitError(Exception):
    pass


def redact(text):
    """No token in a message: not the one of a URL, not one that looks like a GitHub token."""
    text = re.sub(r"(https?://)[^/\s'\"]*@", r"\1***@", str(text))
    return re.sub(r"gh[pousr]_[A-Za-z0-9]{16,}|github_pat_\w{16,}", "***", text)


def say(text):
    print(redact(text), flush=True)


# ---------------------------------------------------------------------------------------------------------------- paths

def relative_parts(value):
    """The parts of a relative path written with '/', or None when it could leave its folder or Windows would read it
    as another name."""
    if not isinstance(value, str) or not value or "\\" in value or ":" in value or any(ord(c) < 32 for c in value):
        return None
    parts = value.removesuffix("/").split("/")
    for part in parts:
        if not part or part[-1] in ". " or RESERVED.match(part):   # "" is a leading or double "/"; ".." ends with "."
            return None
    return parts


def is_link(path):
    """A symbolic link or a junction: what is behind it is not ours to replace or delete."""
    if os.path.islink(path):
        return True
    if not os.path.exists(path):
        return False
    parent, name = os.path.split(os.path.abspath(path))
    return os.path.normcase(os.path.realpath(path)) != os.path.normcase(os.path.join(os.path.realpath(parent), name))


def inside(folder, path):
    """Whether path is folder or lies in it, links followed."""
    folder, path = os.path.normcase(os.path.realpath(folder)), os.path.normcase(os.path.realpath(path))
    return path == folder or path.startswith(folder.rstrip(os.sep) + os.sep)


def read_text(path):
    """(text, had a BOM), line endings untouched."""
    with open(path, "rb") as f:
        data = f.read()
    try:
        return data.decode("utf-8-sig"), data.startswith(b"\xef\xbb\xbf")
    except UnicodeDecodeError:
        raise KitError(f"{os.path.basename(path)} is not UTF-8") from None


def write_bytes(path, data):
    """Whole or not at all."""
    handle, temporary = tempfile.mkstemp(prefix=".kit-", dir=os.path.dirname(path))
    try:
        with os.fdopen(handle, "wb") as f:
            f.write(data)
        os.replace(temporary, path)
    finally:
        if os.path.exists(temporary):
            os.remove(temporary)


# ------------------------------------------------------------------------------------------------------------- kit.toml

class Settings(NamedTuple):
    name: str
    prefix: str
    folders: list
    toc: list
    languages: list
    skip: dict          # check -> why it does not apply
    locales: list       # folders of the language files, [] for the usual ones
    allow: dict         # check -> {file, folder, name...: why it may stay}


ENTRIES = Settings._fields
OPTIONAL = ("skip", "locales", "allow")


def read_settings(root=ROOT):
    """kit.toml of the addon, or a KitError that names every entry that is unknown, missing or wrong."""
    path = os.path.join(root, "kit.toml")
    if not os.path.isfile(path):
        raise KitError("kit.toml is missing at the root of the addon (tools/README.md of the kit has an example)")
    try:
        data = tomllib.loads(read_text(path)[0].replace("\r\n", "\n"))
    except tomllib.TOMLDecodeError as e:
        raise KitError(f"kit.toml is not valid TOML: {e}") from None

    problems = [f"unknown entry '{key}' (known: {', '.join(ENTRIES)})" for key in data if key not in ENTRIES]
    problems += [f"missing entry '{key}'" for key in ENTRIES if key not in OPTIONAL and key not in data]

    def wrong(entry, why):
        problems.append(f"entry '{entry}': {why}")

    def strings(entry):
        value = data.get(entry)
        if entry not in data:
            return []
        if not isinstance(value, list) or not value or not all(isinstance(v, str) for v in value):
            wrong(entry, "a list of texts is expected, not empty")
            return []
        if len(set(value)) != len(value):
            wrong(entry, "a value is repeated")
        return value

    if "name" in data and (not isinstance(data["name"], str) or not data["name"].strip()):
        wrong("name", "a text is expected, not empty")
    if "prefix" in data and not (isinstance(data["prefix"], str) and re.fullmatch(r"[A-Za-z]\w*", data["prefix"], re.ASCII)):
        wrong("prefix", "letters, digits and _ only, beginning with a letter: it begins names of frames")
    folders = strings("folders")
    for folder in folders:
        parts = relative_parts(folder)
        if parts is None or not os.path.isdir(os.path.join(root, *parts)):
            wrong("folders", f"'{folder}' is not a folder of the addon (relative, with /)")
    for toc in strings("toc"):
        parts = relative_parts(toc)
        if parts is None or not toc.endswith(".toc") or not os.path.isfile(os.path.join(root, *parts)):
            wrong("toc", f"'{toc}' is not a .toc file of the addon")
        elif not any(toc.startswith(f.removesuffix("/") + "/") for f in folders):
            wrong("toc", f"'{toc}' is in none of the folders of the entry 'folders'")
    for language in strings("languages"):
        if not re.fullmatch(r"[a-z]{2}[A-Z]{2}", language):
            wrong("languages", f"'{language}' is not written like enUS")
    locales = strings("locales")
    for folder in locales:
        parts = relative_parts(folder)
        if parts is None or not os.path.isdir(os.path.join(root, *parts)):
            wrong("locales", f"'{folder}' is not a folder of the addon (relative, with /)")
    skip = data.get("skip", {})
    if not isinstance(skip, dict):
        wrong("skip", "a table is expected: [skip], then check = \"why it does not apply\"")
    else:
        for check, reason in skip.items():
            if not isinstance(reason, str) or not reason.strip():
                wrong(f"skip.{check}", "the reason why the check does not apply is expected, as a text")
    allow = data.get("allow", {})
    if not isinstance(allow, dict):
        wrong("allow", "a table is expected: [allow.<check>], then what = \"why it may stay\"")
        allow = {}
    for check, exceptions in allow.items():
        if not isinstance(exceptions, dict):
            wrong(f"allow.{check}", "a table is expected: what = \"why it may stay\"")
            continue
        for what, reason in exceptions.items():
            if not isinstance(reason, str) or not reason.strip():
                wrong(f"allow.{check}.{what}", "the reason why it may stay is expected, as a text")

    if problems:
        raise KitError("kit.toml:\n" + "\n".join("  " + p for p in problems))
    return Settings(data["name"], data["prefix"], folders, data["toc"], data["languages"], skip, locales, allow)


# ------------------------------------------------------------------------------------------------------------- .pkgmeta

class External(NamedTuple):
    target: str          # folder in the addon, relative, with /
    url: str
    tag: str
    path: str | None     # folder of the repository to take, or None for all of it
    owner: str
    repo: str
    tag_line: int        # in text.splitlines(), from 0

    @property
    def is_kit(self):
        return f"{self.owner}/{self.repo}".lower() == KIT_REPO


def unquote(value):
    value = (value or "").strip()
    return value[1:-1] if len(value) > 1 and value[0] == value[-1] and value[0] in "'\"" else value


def parse_externals(text):
    """The `externals:` block of .pkgmeta, a deliberately small part of YAML. Only github.com, only tags."""
    entries, in_block, entry_indent, current = [], False, None, None
    for number, raw in enumerate(text.splitlines()):
        line = re.sub(r"(^|\s)#.*$", "", raw).rstrip()
        if not line.strip():
            continue
        where = f".pkgmeta line {number + 1}"
        indent = len(line) - len(line.lstrip(" "))
        if line[indent] == "\t":
            raise KitError(f"{where}: indent with spaces, not with a tab")
        body = line.strip()
        if indent == 0:
            in_block, entry_indent, current = body == "externals:", None, None
            if body.startswith("externals:") and not in_block:
                raise KitError(f"{where}: write `externals:` alone and one folder per line below it")
            continue
        if not in_block:
            continue
        entry_indent = entry_indent or indent
        if indent == entry_indent:
            if not body.endswith(":"):
                raise KitError(f"{where}: an external needs `url` and `tag` on their own lines")
            current = {"target": unquote(body[:-1])}
            entries.append(current)
            continue
        found = re.match(r"^([\w-]+):(?:\s+(.*))?$", body)
        if indent < entry_indent or current is None or not found:
            raise KitError(f"{where}: not understood")
        key, value = found.group(1), unquote(found.group(2))
        if key in ("branch", "commit"):
            raise KitError(f"{where}: `{key}` is not accepted, an external is always at a tag")
        if key in ("url", "tag", "path"):
            current[key] = value
            if key == "tag" and re.search(r"\s#", raw.lstrip()):
                raise KitError(f"{where}: a comment at the end of a `tag:` line: the packager reads it as part of the tag "
                               "and makes no package, so give the comment a line of its own")
            if key == "tag":
                current["tag_line"] = number

    externals, seen = [], set()
    for entry in entries:
        target = entry["target"]
        name = f".pkgmeta external {target!r}"
        parts = relative_parts(target)
        if parts is None or any(p.startswith(".") for p in parts):
            raise KitError(f"{name}: the folder must be a relative path inside the addon, with /, and no name with a dot first")
        target = "/".join(parts)
        if target.casefold() in seen:
            raise KitError(f"{name}: named twice")
        seen.add(target.casefold())
        if not entry.get("url") or not entry.get("tag"):
            raise KitError(f"{name}: needs both url and tag")
        found = GITHUB.match(entry["url"])
        if not found or set(found.groups()) & {".", ".."}:
            raise KitError(f"{name}: only https://github.com/<owner>/<repository> is supported, not {redact(entry['url'])}")
        tag = entry["tag"]
        if not TAG.match(tag) or ".." in tag or tag.startswith("-"):
            raise KitError(f"{name}: '{tag}' cannot be a tag")
        path = entry.get("path")
        if path is not None:
            sub = relative_parts(path)
            if sub is None:
                raise KitError(f"{name}: `path` must be a relative path inside the repository, not {path!r}")
            path = "/".join(sub)
        externals.append(External(target, entry["url"], tag, path, found.group(1), found.group(2), entry["tag_line"]))
    return externals


def read_externals(root):
    path = os.path.join(root, ".pkgmeta")
    if not os.path.isfile(path):
        raise KitError(".pkgmeta is missing at the root of the addon")
    externals = parse_externals(read_text(path)[0])
    for external in externals:
        if not inside(root, os.path.join(root, external.target)):
            raise KitError(f"{external.target} leads outside the addon")
    return externals


def kit_externals(externals):
    """The externals of the kit: the whole one first, then those with `path:`."""
    kits = sorted((e for e in externals if e.is_kit), key=lambda e: e.path is not None)
    if sum(e.path is None for e in kits) != 1:
        raise KitError(".pkgmeta must name the kit (https://github.com/Finland6738/azeroth-kit, without `path`) exactly once")
    return kits


# ------------------------------------------------------------------------------------------------- download and unpacking

def fetch_bytes(url, attempts=ATTEMPTS, backoff=BACKOFF, opener=None, sleep=time.sleep):
    """Reads a URL, retrying with exponential backoff on 429, 5xx, network errors and a download cut short."""
    opener = opener or (lambda u: urllib.request.urlopen(u, timeout=60))
    for attempt in range(1, attempts + 1):
        try:
            chunks, size = [], 0
            with opener(url) as response:
                while chunk := response.read(1 << 16):
                    size += len(chunk)
                    if size > MAX_BYTES:
                        raise KitError(f"{url}: larger than {MAX_BYTES} bytes")
                    chunks.append(chunk)
                if getattr(response, "length", None):   # bytes promised by the server and never received
                    raise http.client.IncompleteRead(b"")
            return b"".join(chunks)
        except urllib.error.HTTPError as e:
            if e.code not in RETRY_STATUS or attempt == attempts:
                raise
            wait = backoff * 2 ** (attempt - 1)
            retry_after = e.headers.get("Retry-After") if e.headers else None
            if retry_after and retry_after.isdigit():
                wait = max(wait, min(int(retry_after), 60))
            reason = f"HTTP {e.code}"
        except (urllib.error.URLError, http.client.HTTPException, TimeoutError, ConnectionError) as e:
            if attempt == attempts:
                raise
            wait = backoff * 2 ** (attempt - 1)
            reason = str(e) or type(e).__name__
        say(f"  {reason}, retrying in {wait:g}s (attempt {attempt}/{attempts})")
        sleep(wait)


def archive_bytes(external):
    """The zip of the tag, as GitHub gives it."""
    name = f"{external.owner}/{external.repo} {external.tag}"
    mirror = os.environ.get("KIT_ARCHIVES")
    if mirror:
        file = os.path.join(mirror, external.owner, external.repo, *(external.tag + ".zip").split("/"))
        if not os.path.isfile(file):
            raise KitError(f"KIT_ARCHIVES has no archive of {name}")
        say(f"  taken from KIT_ARCHIVES, not from GitHub: {name}")
        with open(file, "rb") as f:
            return f.read()
    tag = urllib.parse.quote(external.tag, safe="/.+-_")
    try:
        return fetch_bytes(f"https://codeload.github.com/{external.owner}/{external.repo}/zip/refs/tags/{tag}")
    except urllib.error.HTTPError as e:
        why = "no such tag or repository" if e.code == 404 else "refused"
        raise KitError(f"could not download {name}: {why} (HTTP {e.code})") from None
    except (urllib.error.URLError, http.client.HTTPException, TimeoutError, ConnectionError) as e:
        raise KitError(f"could not download {name}: {e}") from None


def unpack(data, destination, subfolder=None):
    """Writes the files of a GitHub archive into destination, without its top folder, or only those of `subfolder`.
    The archive is not trusted: every name is checked before the first byte is written, and nothing is executed."""
    wanted = subfolder.split("/") if subfolder else []
    try:
        with zipfile.ZipFile(io.BytesIO(data)) as archive:
            infos = archive.infolist()
            if len(infos) > MAX_FILES or sum(i.file_size for i in infos) > MAX_BYTES:
                raise KitError("the archive is too large")
            files, tops, seen = [], set(), set()
            for info in infos:
                name = info.orig_filename          # as written in the archive: zipfile rewrites '\' on Windows
                parts = relative_parts(name)
                if parts is None:
                    raise KitError(f"unsafe path in the archive: {name!r}")
                tops.add(parts[0])
                if name.endswith("/") or stat.S_ISLNK(info.external_attr >> 16):
                    continue
                parts = parts[1:]
                if not parts or parts[:len(wanted)] != wanted or len(parts) == len(wanted) or parts == [MARKER]:
                    continue
                parts = parts[len(wanted):]
                key = "/".join(parts).casefold()
                if key in seen:
                    raise KitError(f"two files of the archive differ only by case: {name!r}")
                seen.add(key)
                files.append((info, parts))
            if len(tops) > 1:
                raise KitError("unsafe archive: GitHub puts everything in one folder, this one does not")
            if not files:
                raise KitError(f"the tag has no folder '{subfolder}'" if subfolder else "the archive is empty")
            for info, parts in files:
                file = os.path.join(destination, *parts)
                os.makedirs(os.path.dirname(file), exist_ok=True)
                with archive.open(info) as source, open(file, "xb") as out:
                    shutil.copyfileobj(source, out)
    except (zipfile.BadZipFile, zlib.error, EOFError, NotImplementedError, RuntimeError) as e:
        raise KitError(f"the archive is damaged or incomplete ({e})") from None


# --------------------------------------------------------------------------------------------------------------- copies

def walk_files(folder, skip_dirs=(), skip_files=(), skip_paths=()):
    """{relative path with /: full path}. Links are not followed. skip_dirs and skip_files are relative, lower case."""
    found = {}
    skipped = {os.path.normcase(os.path.realpath(p)) for p in skip_paths}
    for here, dirs, files in os.walk(folder):
        relative = os.path.relpath(here, folder).replace(os.sep, "/")
        prefix = "" if relative == "." else relative + "/"
        dirs[:] = [d for d in dirs
                   if d not in NOISE_DIRS and (prefix + d).lower() not in skip_dirs
                   and not is_link(os.path.join(here, d))
                   and os.path.normcase(os.path.realpath(os.path.join(here, d))) not in skipped]
        for name in files:
            if (name.lower() in NOISE_FILES or name.endswith(".pyc") or (prefix + name).lower() in skip_files
                    or prefix + name == MARKER or os.path.islink(os.path.join(here, name))):
                continue
            found[prefix + name] = os.path.join(here, name)
    return found


def hashes(files):
    result = {}
    for name, path in files.items():
        with open(path, "rb") as f:
            result[name] = hashlib.file_digest(f, "sha256").hexdigest()
    return result


def read_marker(folder):
    """What this tool wrote in a folder it made, or None."""
    path = os.path.join(folder, MARKER)
    if not os.path.isfile(path) or os.path.islink(path):
        return None
    try:
        text = read_text(path)[0].strip()
        data = json.loads(text)
    except (KitError, ValueError):
        data = None
        with open(path, "rb") as f:
            text = f.read(500).decode("utf-8", "replace").strip()
    if isinstance(data, dict):
        return data if data.get("by") == "kit.py" else None
    # "url tag": the stamp of tools/fetch_libs.py, which this tool replaces.
    return {"by": "fetch_libs.py"} if re.fullmatch(r"https://github\.com/\S+ \S+", text) else None


def nested(external, externals):
    """The folders of other externals inside this one, relative to it."""
    start = external.target + "/"
    return [e.target[len(start):] for e in externals if e.target.startswith(start)]


def changed_files(folder, marker, excluded=()):
    """The files added, removed or modified by hand since the fetch."""
    recorded = marker.get("files")
    if recorded is None:
        return []

    def outside(name):
        return not any(name == e or name.startswith(e + "/") for e in excluded)

    now = hashes({n: p for n, p in walk_files(folder).items() if outside(n)})
    before = {n: h for n, h in recorded.items() if outside(n)}
    return sorted(n for n in set(now) | set(before) if now.get(n) != before.get(n))


def examine(root, external, externals, force):
    """The marker of the copy, or None when there is none. Refuses a folder that this tool must not replace."""
    folder = os.path.join(root, external.target)
    if is_link(folder):
        raise KitError(f"{external.target} is a link, not a copy: remove the link by hand")
    if not os.path.lexists(folder):
        return None
    if not os.path.isdir(folder):
        raise KitError(f"{external.target} is a file: move it away")
    marker = read_marker(folder)
    if marker is None:
        if not os.listdir(folder):
            return None
        raise KitError(f"{external.target} was not made by this tool: move it away or delete it by hand")
    changed = changed_files(folder, marker, nested(external, externals))
    if changed and not force:
        names = ", ".join(changed[:5]) + (f" and {len(changed) - 5} more" if len(changed) > 5 else "")
        raise KitError(f"{external.target} was changed by hand: {names}. A correction is made in the kit; "
                       "fetch --force puts the copy back as it was")
    return marker


def is_current(marker, external):
    return bool(marker) and (marker.get("url"), marker.get("tag"), marker.get("path")) == \
        (external.url, external.tag, external.path)


def local_files(source, external, root):
    """The files a local kit gives to an external: what a tag would hold, without the addon when it lies inside."""
    if external.path is None:
        return walk_files(source, LOCAL_DIRS, LOCAL_FILES, skip_paths=(root,))
    folder = os.path.join(source, external.path)
    if not os.path.isdir(folder) or not inside(source, folder):
        raise KitError(f"the local kit has no folder '{external.path}'")
    return walk_files(folder, skip_paths=(root,))


def new_staging(root):
    cache = os.path.join(root, CACHE)
    os.makedirs(cache, exist_ok=True)
    ignore = os.path.join(cache, ".gitignore")
    if not os.path.exists(ignore):
        write_bytes(ignore, b"*\n")
    for name in os.listdir(cache):                    # what a fetch that was killed left behind
        folder = os.path.join(cache, name)
        mark = os.path.join(folder, STAGING_MARKER)
        if name.startswith("fetch-") and not is_link(folder) and os.path.isfile(mark) \
                and time.time() - os.path.getmtime(mark) > 3600:
            shutil.rmtree(folder, ignore_errors=True)
    staging = tempfile.mkdtemp(prefix="fetch-", dir=cache)
    write_bytes(os.path.join(staging, STAGING_MARKER), b"")
    return staging


def rename(source, destination):
    """os.rename, with a few tries: on Windows an antivirus can hold a file just written for a moment."""
    for attempt in range(5):
        try:
            return os.rename(source, destination)
        except PermissionError:
            if attempt == 4:
                raise
            time.sleep(0.1 * 2 ** attempt)


def swap(root, todo, staging):
    """Puts every staged folder in place of the old one, all of them or none, also when stopped half way."""
    done = []
    try:
        for index, external in enumerate(todo):
            folder, old = os.path.join(root, external.target), None
            os.makedirs(os.path.dirname(folder), exist_ok=True)
            if os.path.lexists(folder):
                old = os.path.join(staging, str(index), "old")
            new = os.path.join(staging, str(index), "new")
            done.append((folder, old, new))             # before anything moves: what moved is read from the disk
            if old:
                rename(folder, old)
            rename(new, folder)
    except BaseException as error:
        try:
            for folder, old, new in reversed(done):
                if not os.path.lexists(new):
                    rename(folder, new)
                if old and os.path.lexists(old):
                    rename(old, folder)
        except OSError:
            os.remove(os.path.join(staging, STAGING_MARKER))       # never deleted by itself now
            raise KitError(f"a copy could not be replaced nor put back ({error}): the old ones are in "
                           f"{os.path.relpath(staging, root)}") from None
        if not isinstance(error, OSError):
            raise
        raise KitError(f"a copy could not be replaced, nothing was changed ({error}): close the programs that have a "
                       "file of it open, then try again") from None


def sync(root, chosen, externals, source=None, force=False, verify=None, quiet=False):
    """Brings the folders of `chosen` to their tags, or to the local kit `source` for those of the kit. Everything is
    fetched and unpacked aside first: when something fails, the old copies are still whole.

    verify(external, folder) is called for each folder about to be put in place, and may refuse it."""
    todo, listings = [], {}
    for external in sorted(chosen, key=lambda e: e.target.count("/")):   # an outer folder before what is inside it
        marker = examine(root, external, externals, force)
        replaced = any(external.target.startswith(t.target + "/") for t in todo)
        if source and external.is_kit:
            listings[external] = local_files(source, external, root)
            current = bool(marker) and marker.get("local") is True and marker.get("path") == external.path
            if current:
                excluded = tuple(nested(external, externals))
                wanted = {n: h for n, h in hashes(listings[external]).items()
                          if not any(n == e or n.startswith(e + "/") for e in excluded)}
                recorded = {n: h for n, h in marker["files"].items()
                            if not any(n == e or n.startswith(e + "/") for e in excluded)}
                current = wanted == recorded
        else:
            current = is_current(marker, external)
        if current and not force and not replaced:
            if not quiet:
                say(f"{external.target}: {'the local kit' if source and external.is_kit else external.tag} already present")
            continue
        todo.append(external)
    if not todo:
        return
    staging = new_staging(root)
    try:
        downloaded = {}
        for index, external in enumerate(todo):
            new = os.path.join(staging, str(index), "new")
            os.makedirs(new)
            if external in listings:
                say(f"{external.target}: copying the local kit")
                for name, path in listings[external].items():
                    file = os.path.join(new, *name.split("/"))
                    os.makedirs(os.path.dirname(file), exist_ok=True)
                    shutil.copyfile(path, file)
                record = {"local": True}
            else:
                say(f"{external.target}: fetching {external.tag} from {external.url}")
                key = (external.owner, external.repo, external.tag)
                if key not in downloaded:
                    downloaded[key] = archive_bytes(external)
                unpack(downloaded[key], new, external.path)
                record = {"url": external.url, "tag": external.tag}
            record.update(by="kit.py", path=external.path, files=hashes(walk_files(new)))
            write_bytes(os.path.join(new, MARKER), json.dumps(record, indent=1, sort_keys=True).encode("utf-8"))
            if verify:
                verify(external, new)
        swap(root, todo, staging)
    finally:
        if os.path.isfile(os.path.join(staging, STAGING_MARKER)) or not os.listdir(staging):
            shutil.rmtree(staging, ignore_errors=True)


# ------------------------------------------------------------------------------------------------------------- commands

def local_ini(root):
    return os.path.join(root, "tools", "local.ini")


def local_kit(root):
    """The folder of `use`, from tools/local.ini, or None."""
    config = configparser.ConfigParser(interpolation=None, strict=False)
    try:
        config.read(local_ini(root), encoding="utf-8-sig")
    except (configparser.Error, UnicodeDecodeError):
        raise KitError("tools/local.ini cannot be read") from None
    folder = config.get("kit", "use", fallback="").strip()
    return os.path.abspath(os.path.join(root, folder)) if folder else None


def set_local_kit(root, folder):
    """Writes or removes `use` of [kit] in tools/local.ini, and leaves every other line as it is."""
    path = local_ini(root)
    lines = read_text(path)[0].splitlines() if os.path.isfile(path) else []
    kept, section, header = [], None, None
    for line in lines:
        found = re.match(r"^\s*\[(.+?)\]", line)
        if found:
            section = found.group(1)
        if section == "kit":
            if found:
                header = len(kept)
            elif re.match(r"(?i)^\s*use\s*[=:]", line):
                continue
        kept.append(line)
    if folder:
        if header is None:
            kept += ([""] if kept else []) + ["[kit]"]
            header = len(kept) - 1
        kept.insert(header + 1, f"use = {folder}")
    elif header is not None:
        after = header + 1
        while after < len(kept) and not kept[after].lstrip().startswith("["):
            after += 1
        if not any(line.strip() for line in kept[header + 1:after]):
            del kept[header:after]
            while kept and not kept[-1].strip():
                kept.pop()
    if not kept:
        if os.path.isfile(path):
            os.remove(path)
        return
    os.makedirs(os.path.dirname(path), exist_ok=True)
    write_bytes(path, ("\n".join(kept) + "\n").encode("utf-8"))


def checked_local_kit(folder):
    if not os.path.isfile(os.path.join(folder, "tools", "kit.py")):
        raise KitError(f"the local kit folder is not a kit: it has no tools/kit.py ({folder})")
    return folder


def fetch(root, force=False):
    externals = read_externals(root)
    if not externals:
        raise KitError("no externals in .pkgmeta")
    source = local_kit(root)
    if source:
        say(f"a local kit is in use, not the tag: {source}")
        checked_local_kit(source)
    sync(root, externals, externals, source, force)


def use(root, folder, force=False):
    externals = read_externals(root)
    kits = kit_externals(externals)
    before = local_kit(root)
    if folder is not None:
        folder = os.path.abspath(folder)
        if not os.path.isdir(folder):
            raise KitError(f"not a folder: {folder}")
        checked_local_kit(folder)
        if any(inside(os.path.join(root, e.target), folder) for e in kits) or inside(folder, root) and inside(root, folder):
            raise KitError("the local kit cannot be the addon or its own copy")
    # The setting is written first: a copy of a local kit is never there without it.
    set_local_kit(root, folder)
    try:
        sync(root, kits, externals, folder, force)
    except BaseException:
        set_local_kit(root, before)
        raise
    say("the local kit is in use: `check` fails until `use --off`" if folder else "back to the tag")


def workflows(root):
    folder = os.path.join(root, ".github", "workflows")
    if not os.path.isdir(folder):
        return []
    return [(f".github/workflows/{n}", os.path.join(folder, n))
            for n in sorted(os.listdir(folder)) if n.endswith((".yml", ".yaml"))]


def tag_places(root, externals):
    """[(where, tag)] of every place that names a tag of the kit."""
    places = [(f".pkgmeta:{e.tag_line + 1}", e.tag) for e in externals if e.is_kit]
    for name, path in workflows(root):
        for number, line in enumerate(read_text(path)[0].splitlines(), 1):
            found = USES.match(line)
            if found:
                places.append((f"{name}:{number}", found.group(2)))
    return places


def raise_tag(root, tag, force=False):
    if not KIT_TAG.match(tag):
        raise KitError(f"'{tag}' is not a tag of the kit: they are written vX.Y.Z")
    if local_kit(root):
        raise KitError("a local kit is in use: `python tools/kit.py use --off` first")
    externals = read_externals(root)
    kits = kit_externals(externals)
    pkgmeta = os.path.join(root, ".pkgmeta")
    text, bom = read_text(pkgmeta)
    lines = text.splitlines(keepends=True)
    for external in kits:
        line, count = re.subn(r"^(\s*tag:\s*['\"]?)" + re.escape(external.tag), lambda m: m.group(1) + tag,
                              lines[external.tag_line])
        if count != 1:
            raise KitError(f".pkgmeta line {external.tag_line + 1}: the tag cannot be rewritten")
        lines[external.tag_line] = line
    writes = [(".pkgmeta", pkgmeta, ("\ufeff" if bom else "") + "".join(lines))]
    for name, path in workflows(root):
        old, marked = read_text(path)
        new = "".join(USES.sub(lambda m: m.group(1) + tag, line) for line in old.splitlines(keepends=True))
        if new != old:
            writes.append((name, path, ("\ufeff" if marked else "") + new))

    def verify(external, folder):
        if external.path is None and not os.path.isfile(os.path.join(folder, "tools", "kit.py")):
            raise KitError(f"the kit at {tag} has no tools/kit.py: nothing was changed")

    new_kits = [e._replace(tag=tag) for e in kits]
    sync(root, new_kits, externals, force=force, verify=verify)
    with open(os.path.join(root, new_kits[0].target, "tools", "kit.py"), "rb") as f:
        own = f.read()
    for name, path, content in writes:
        write_bytes(path, content.encode("utf-8"))
        say(f"{name}: {tag}")
    write_bytes(os.path.join(root, "tools", "kit.py"), own)
    say(f"tools/kit.py: the one of {tag}")
    say("Now: `What an addon must do` in the changelog of the kit, the tests, the previews, the changelog of the addon.")


def check(root):
    """The list of what is wrong; empty when all is well."""
    problems = []

    def attempt(action):
        try:
            return action()
        except KitError as e:
            problems.append(str(e))

    attempt(lambda: read_settings(root))
    externals = attempt(lambda: read_externals(root))
    kits = externals is not None and attempt(lambda: kit_externals(externals))
    if not kits:
        return problems
    places = tag_places(root, externals)
    if len({tag for _, tag in places}) > 1:
        problems.append("two places name different tags of the kit:\n"
                        + "\n".join(f"  {where}: {tag}" for where, tag in places))
    if attempt(lambda: local_kit(root)):
        problems.append("a local kit is in use (tools/local.ini): `python tools/kit.py use --off` before a commit or a release")
        return problems
    whole = True
    for external in kits:
        marker = attempt(lambda: examine(root, external, externals, False) or {})
        if marker is not None and not is_current(marker, external):
            problems.append(f"{external.target} is not the copy of {external.tag}: run `python tools/kit.py fetch`")
        whole = whole and marker is not None and is_current(marker, external)
    if whole:
        theirs = os.path.join(root, kits[0].target, "tools", "kit.py")
        ours = os.path.join(root, "tools", "kit.py")

        def content(path):
            with open(path, "rb") as f:
                return f.read().replace(b"\r\n", b"\n")

        if not os.path.isfile(theirs):
            problems.append(f"the kit at {kits[0].tag} has no tools/kit.py")
        elif not os.path.isfile(ours) or content(ours) != content(theirs):
            problems.append(f"tools/kit.py is not the one of the kit at {kits[0].tag}: "
                            f"`python tools/kit.py raise {kits[0].tag}` puts it back")
    return problems


def run_tool(root, command, arguments):
    """Runs tools/<command>.py of the fetched copy, in the root of the addon."""
    tool = "run_tests" if command == "test" else command.replace("-", "_")
    if not re.fullmatch(r"[a-z][a-z0-9_]*", tool) or tool == "kit":
        raise KitError(f"unknown command '{command}' (`python tools/kit.py help`)")
    externals = read_externals(root)
    kits = kit_externals(externals)
    source = local_kit(root)
    if source:
        say(f"a local kit is in use, not the tag: {source}")
        sync(root, kits, externals, checked_local_kit(source), quiet=True)   # what was just edited there is what runs
    for external in externals:
        if source and external.is_kit:
            continue
        folder = os.path.join(root, external.target)
        if not is_current(read_marker(folder), external):
            raise KitError(f"{external.target} is not the copy of {external.tag}: run `python tools/kit.py fetch` first")
    copy = os.path.join(root, kits[0].target)
    script = os.path.join(copy, "tools", tool + ".py")
    if not os.path.isfile(script):
        tools = os.path.join(copy, "tools")
        there = sorted(n[:-3] for n in (os.listdir(tools) if os.path.isdir(tools) else ())
                       if n.endswith(".py") and n != "kit.py")
        which = "the local kit" if source else f"the kit at {kits[0].tag}"
        raise KitError(f"`{command}`: {which} has no tools/{tool}.py. Its tools: {', '.join(there) or 'none'}")
    read_settings(root)
    environment = dict(os.environ, KIT_ADDON_ROOT=root, KIT_DIR=copy)
    sys.stdout.flush()
    return subprocess.run([sys.executable, "-X", "utf8", "-B", script, *arguments], cwd=root, env=environment).returncode


def usage():
    print(__doc__.split("Usage: ")[1].split("\n\nThe reading")[0])


def main(argv=None, root=ROOT):
    argv = sys.argv[1:] if argv is None else argv
    command, arguments = (argv[0], argv[1:]) if argv else (None, [])
    if command in (None, "help", "-h", "--help"):
        usage()
        return 0 if command else 2
    try:
        force = "--force" in arguments
        rest = [a for a in arguments if a != "--force"]
        if command == "fetch" and not rest:
            fetch(root, force)
        elif command == "raise" and len(rest) == 1:
            raise_tag(root, rest[0], force)
        elif command == "use" and len(rest) == 1:
            use(root, None if rest[0] == "--off" else rest[0], force)
        elif command == "check" and not arguments:
            problems = check(root)
            for problem in problems:
                say(problem)
            say(f"kit check: {len(problems)} problem(s)." if problems else "kit check: ok.")
            return 1 if problems else 0
        elif command in ("fetch", "raise", "use", "check"):
            usage()
            return 2
        else:
            return run_tool(root, command, arguments)
        return 0
    except (KitError, OSError) as e:
        print(redact(f"kit: {e}"), file=sys.stderr)
        return 1
    except KeyboardInterrupt:
        print("kit: stopped", file=sys.stderr)
        return 130


if __name__ == "__main__":
    sys.exit(main())
