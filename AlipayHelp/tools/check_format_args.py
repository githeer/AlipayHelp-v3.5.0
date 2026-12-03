"""Count stringWithFormat: specifiers vs top-level arguments (static, best effort).

A mismatch does not fail compilation, but `%@`/`%ld` with a missing argument reads
garbage at runtime and typically crashes. This is the only class of error our other
gates cannot see, so it gets its own cheap parser.

Adjacent Objective-C string literals are concatenated by the compiler
(`@"a" @"b"`), so the format text is collected across them before counting.
"""

import io
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
FILES = [
    "rebuild/RecoveredV4012/classes/AFV4Modules.m",
    "rebuild/PortEntryV3328Merged.m",
    "rebuild/PortEntry.m",
]

CALL = re.compile(r'\[NSString\s+stringWithFormat:\s*@"')

SPEC = re.compile(
    r"%(?:%|\d+\$)?(?:[-+ #0']*)(?:\d+(?:\.\d+)?|\.\d+)?"
    r"(?:hh|h|ll|l|q|L|z|t|j)?(?:@|d|i|u|o|x|X|f|e|E|g|G|s|c|p|a|A)"
)


def mask(text: str) -> str:
    out = []
    i, n = 0, len(text)
    while i < n:
        c = text[i]
        if c == '"':
            j = i + 1
            while j < n:
                if text[j] == "\\":
                    j += 2
                    continue
                if text[j] == '"':
                    break
                j += 1
            out.append('"' + " " * (j - i - 1) + '"' if j < n else '"')
            i = j + 1
        elif text.startswith("//", i):
            j = text.find("\n", i)
            j = n if j < 0 else j
            out.append(" " * (j - i))
            i = j
        elif text.startswith("/*", i):
            j = text.find("*/", i)
            j = n if j < 0 else j + 2
            out.append(" " * (j - i))
            i = j
        else:
            out.append(c)
            i += 1
    return "".join(out)


def literal_at(text: str, quote: int) -> tuple[str, int]:
    """Return (content, index just past the closing quote) for a literal starting at `quote`."""
    i = quote + 1
    buf = []
    n = len(text)
    while i < n:
        ch = text[i]
        if ch == "\\":
            buf.append(text[i:i + 2])
            i += 2
            continue
        if ch == '"':
            return "".join(buf), i + 1
        buf.append(ch)
        i += 1
    return "".join(buf), i


def concatenated(text: str, quote: int) -> tuple[str, int]:
    """Collect @"a" @"b" ... and return (joined format, index past last literal)."""
    parts = []
    pos = quote
    while True:
        content, pos = literal_at(text, pos)
        parts.append(content)
        j = pos
        while j < len(text) and text[j] in " \t\r\n":
            j += 1
        if j < len(text) and text[j] == '"':
            pos = j
            continue
        if j < len(text) and text[j] == "@" and j + 1 < len(text) and text[j + 1] == '"':
            pos = j + 1
            continue
        return "".join(parts), pos


def split_args(text: str, start: int) -> list[str]:
    depth = 0
    args, cur = [], []
    i = start
    while i < len(text):
        ch = text[i]
        if ch == '"':
            _, i = literal_at(text, i)
            cur.append('""')
            continue
        if text.startswith("//", i):
            j = text.find("\n", i)
            i = len(text) if j < 0 else j
            continue
        if text.startswith("/*", i):
            j = text.find("*/", i)
            i = len(text) if j < 0 else j + 2
            continue
        if ch in "([{":
            depth += 1
        elif ch in ")]}":
            if depth == 0 and ch == "]":
                args.append("".join(cur).strip())
                return args
            depth -= 1
        elif ch == "," and depth == 0:
            args.append("".join(cur).strip())
            cur = []
            i += 1
            continue
        cur.append(ch)
        i += 1
    args.append("".join(cur).strip())
    return args


def main() -> int:
    bad = 0
    for rel in FILES:
        text = io.open(ROOT / rel, encoding="utf-8").read()
        for m in CALL.finditer(text):
            quote = text.index('@"', m.start()) + 1
            fmt, after = concatenated(text, quote)
            # `after` points at the whitespace before the first argument.
            args = split_args(text, after)
            specs = [s for s in SPEC.findall(fmt) if s != "%%"]
            given = len([a for a in args if a])
            if len(specs) != given:
                line = text.count("\n", 0, m.start()) + 1
                print("MISMATCH %s:%d specs=%d args=%d fmt=%r"
                      % (rel, line, len(specs), given, fmt[:80]))
                bad += 1
    if bad:
        print("[FORMAT] %d mismatches" % bad)
        return 1
    print("[FORMAT] ok (%d files scanned)" % len(FILES))
    return 0


raise SystemExit(main())
