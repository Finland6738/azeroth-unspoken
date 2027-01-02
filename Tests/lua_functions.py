"""The functions of a Lua file, with their real first and last line, its words and its conditions (CODE-1). Used by
check_layers.py (sizes) and compare_versions.py (coverage).

The lines come from the compiler, not from a reading of the text: the file is compiled by the Lua 5.1 of the harness and
the compiled form (string.dump) says where each function starts and ends. Names are read from the first line.
"""
import re
import struct

from lupa import lua51

_RUNTIME = lua51.LuaRuntime(encoding=None)
_DUMP = _RUNTIME.eval(b"function(src, name) return string.dump(assert(loadstring(src, name))) end")


class Function:
    __slots__ = ("name", "first", "last", "depth", "source")

    def __init__(self, name, first, last, depth):
        self.name, self.first, self.last, self.depth = name, first, last, depth

    @property
    def lines(self):
        return self.last - self.first + 1


class _Reader:
    """The header of Lua 5.1's binary chunks: 12 bytes, then one function with its nested ones inside."""

    def __init__(self, data):
        assert data[:5] == b"\x1bLua\x51", "not a Lua 5.1 chunk"
        self.data, self.at = data, 12
        little, self.int, self.size, self.instruction, self.number = data[6], data[7], data[8], data[9], data[10]
        self.order = "<" if little else ">"

    def _unpack(self, size):
        v = struct.unpack_from(self.order + {4: "I", 8: "Q"}[size], self.data, self.at)[0]
        self.at += size
        return v

    def integer(self):
        return self._unpack(self.int)

    def skip(self, count, size=1):
        """Jumps over `count` things of `size` bytes (count is read first: reading moves the position)."""
        self.at += count * size

    def skip_string(self):
        self.skip(self._unpack(self.size))

    def function(self, out, depth=0):
        self.skip_string()
        first, last = self.integer(), self.integer()
        self.skip(4)                                       # upvalues, parameters, vararg, stack
        self.skip(self.integer(), self.instruction)
        for _ in range(self.integer()):                    # constants
            kind = self.data[self.at]
            self.at += 1
            if kind == 1:
                self.skip(1)
            elif kind == 3:
                self.skip(self.number)
            elif kind == 4:
                self.skip_string()
        out.append((first, last, depth))
        for _ in range(self.integer()):                    # nested functions
            self.function(out, depth + 1)
        self.skip(self.integer(), self.int)                # lines
        for _ in range(self.integer()):                    # locals
            self.skip_string()
            self.skip(2, self.int)
        for _ in range(self.integer()):                    # upvalue names
            self.skip_string()


_NAMED = re.compile(r"function\s+([\w.:]+)\s*\(")
_GIVEN = re.compile(r"([\w.]+|\[[^\]]+\])\s*=\s*function\s*\(")


def functions(path):
    """Every function of a file, the file itself left out: a list of Function in the order of the text."""
    with open(path, encoding="utf-8", newline="") as f:
        return functions_of(f.read())


def functions_of(text):
    """The same, of a text."""
    src, raw = text.encode("utf-8"), []
    _Reader(_DUMP(src, b"@file")).function(raw)
    lines = src.decode("utf-8").split("\n")
    out = []
    for first, last, depth in sorted(raw):
        if depth == 0:
            continue                                       # the chunk
        text = lines[first - 1]
        m = _NAMED.search(text) or _GIVEN.search(text)
        out.append(Function(m.group(1) if m else "(unnamed)", first, last, depth))
    return out


_LONG = re.compile(r"\[(=*)\[")
_NAME = re.compile(r"[A-Za-z_]\w*")
_NUMBER = re.compile(r"0[xX][0-9a-fA-F]+|(?:\d+\.?\d*|\.\d+)(?:[eE][+-]?\d+)?")


def tokens(text):
    """The words of a Lua text with their line, without comments and spaces: [(kind, word, line)], kind one of
    "name", "string", "number", "sign". A name inside a comment or a string is never a name."""
    return [t[:3] for t in _placed(text)]


def _placed(text):
    """The same words, each with the place where it starts and ends in the text."""
    out, i, line, n = [], 0, 1, len(text)
    while i < n:
        c, start = text[i], i
        if c == "\n":
            line += 1
            i += 1
        elif c in " \t\r":
            i += 1
        elif text.startswith("--", i):
            m = _LONG.match(text, i + 2)
            if m:
                end = text.index("]" + m.group(1) + "]", m.end()) + len(m.group(1)) + 2
                line += text.count("\n", i, end)
                i = end
            else:
                end = text.find("\n", i)
                i = n if end < 0 else end
        elif c in "\"'":
            j = i + 1
            while text[j] != c:
                j += 2 if text[j] == "\\" else 1
            out.append(("string", text[i + 1:j], line, start, j + 1))
            line += text.count("\n", i, j)
            i = j + 1
        elif c == "[" and _LONG.match(text, i):
            m = _LONG.match(text, i)
            end = text.index("]" + m.group(1) + "]", m.end()) + len(m.group(1)) + 2
            out.append(("string", text[m.end():end - len(m.group(1)) - 2], line, start, end))
            line += text.count("\n", i, end)
            i = end
        elif _NAME.match(text, i):
            m = _NAME.match(text, i)
            out.append(("name", m.group(0), line, start, m.end()))
            i = m.end()
        elif c.isdigit() or (c == "." and i + 1 < n and text[i + 1].isdigit()):
            m = _NUMBER.match(text, i)
            out.append(("number", m.group(0), line, start, m.end()))
            i = m.end()
        else:
            out.append(("sign", c, line, start, i + 1))
            i += 1
    return out


_STARTS = {"return", "and", "or", "if", "elseif", "while", "until", "then", "else", "do", "end", "repeat", "in"}
_OPEN, _CLOSE = set("([{"), set(")]}")


def conditions(text, call="CONDITION"):
    """The conditions of a Lua text, and the same text with each of them passed through `call`(number, value): (new text,
    [(line, condition)]). A condition is what an `if`, an `elseif` or a `while` asks, and every part of it joined by `and` and
    `or`; outside of them, what stands before an `and` or an `or` (a default, `x or 0`, is no condition). The lines stay where
    they are."""
    t = _placed(text)
    words = [w if k != "string" else "" for k, w, *_ in t]
    spans = set()

    def add(a, b):                                         # the words a..b (b left out)
        if a < b:
            spans.add((a, b))

    def begin(k):
        """The first word of what stands before the word k, at the same depth."""
        depth, j = 0, k - 1
        while j >= 0:
            w = words[j]
            if w in _CLOSE:
                depth += 1
            elif w in _OPEN:
                if depth == 0:
                    break
                depth -= 1
            elif depth == 0:
                if w in _STARTS and w != "end" or w in (",", ";"):
                    break
                if w == "=" and words[j - 1] not in ("=", "~", "<", ">") and words[j + 1] != "=":
                    break
            j -= 1
        return j + 1

    def group(a, b):
        """The last part inside a whole (...) that is asked as such: `not (x or y)`."""
        while a < b and words[a] == "not":
            a += 1
        if b - a < 3 or words[a] != "(" or words[b - 1] != ")":
            return
        depth = 0
        for j in range(a, b):
            depth += (words[j] in _OPEN) - (words[j] in _CLOSE)
            if depth == 0 and j < b - 1:
                return                                     # (x) == (y)
        first = begin(b - 1)
        if first > a + 1:
            add(first, b - 1)
            group(first, b - 1)

    for k, w in enumerate(words):
        if w in ("and", "or") and t[k][0] == "name":
            if w == "or" and (t[k + 1][0] in ("string", "number") or words[k + 1] in ("{", "EMPTY", "nil", "true", "false")):
                continue                                   # a value with another one in its place: `x or 0`
            a = begin(k)
            add(a, k)
            group(a, k)
        elif w in ("if", "elseif", "while") and t[k][0] == "name":
            blocks, j = 0, k + 1
            while blocks or words[j] not in ("then", "do"):
                if words[j] in ("function", "if", "do"):   # a function written inside the condition
                    blocks += 1
                elif words[j] == "end":
                    blocks -= 1
                j += 1
            a = begin(j)
            add(a, j)
            group(a, j)
    order = sorted(spans)
    found = [(t[a][2], re.sub(r"\s+", " ", text[t[a][3]:t[b - 1][4]])) for a, b in order]
    put = []
    for n, (a, b) in enumerate(order):
        put.append((t[a][3], 1, -b, f"{call}({n},"))
        put.append((t[b - 1][4], 0, 0, ")"))
    out, at = [], 0
    for place, _, _, piece in sorted(put):
        out += [text[at:place], piece]
        at = place
    return "".join(out) + text[at:], found
