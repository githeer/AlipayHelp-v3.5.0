#!/usr/bin/env python3
"""C99 implicit-function-declaration check for the merged PortEntry files.

Modern clang treats a call to a function with no visible prototype as an
**error** in C99/C11 mode (-Wimplicit-function-declaration is an error by
default since Clang 15).  PortEntryV3328Merged.m defines many file-local C
helpers; if one is called above its definition and no prototype exists, CI
fails with an error nobody can see locally without a compiler.

This checker collects, for each compiled .m file:
  * function definitions (top-level `type name(args) {`,
  * prototypes  (`type name(args);` at top level, before any `{`),
then walks call sites `name(` (outside ObjC message brackets) and verifies that
the name is either defined/prototyped earlier, or defined anywhere at all
(reported as `late` when used before its definition and no prototype).

Usage: python tools/check_c_prototypes.py
"""
from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
REBUILD = ROOT / "rebuild"

FILES = [
    "PortEntryV3328Merged.m",
    "PortEntry.m",
    "antforest/AntForestManagerV3328Merged.m",
    "RecoveredV4012/classes/AFV4Modules.m",
]

FUNC_DEF = re.compile(
    r"^(?![ \t#])([A-Za-z_][A-Za-z0-9_ *]*?)\b([A-Za-z_][A-Za-z0-9_]*)\s*\([^;{}]*\)\s*\{",
    re.M,
)
FUNC_PROTO = re.compile(
    r"^(?![ \t#])([A-Za-z_][A-Za-z0-9_ *]*?)\b([A-Za-z_][A-Za-z0-9_]*)\s*\([^;{}]*\)\s*;",
    re.M,
)

KEYWORDS = {
    "if", "for", "while", "switch", "return", "sizeof", "typeof", "do", "else",
    "void", "int", "char", "short", "long", "float", "double", "unsigned",
}


def strip_comment_lines(text: str) -> str:
    """Mask comments/strings so regexes do not match inside them (keeps offsets)."""
    out = []
    i, n = 0, len(text)
    while i < n:
        c = text[i]
        if c == "/" and i + 1 < n and text[i + 1] == "/":
            while i < n and text[i] != "\n":
                out.append(" ")
                i += 1
        elif c == "/" and i + 1 < n and text[i + 1] == "*":
            out.append("  ")
            i += 2
            while i + 1 < n and not (text[i] == "*" and text[i + 1] == "/"):
                out.append("\n" if text[i] == "\n" else " ")
                i += 1
            out.append("  ")
            i += 2
        elif c in {'"', "'"}:
            quote = c
            out.append(c)
            i += 1
            while i < n and text[i] != quote:
                if text[i] == "\\":
                    out.append("  ")
                    i += 2
                    continue
                out.append("\n" if text[i] == "\n" else " ")
                i += 1
            if i < n:
                out.append(quote)
                i += 1
        else:
            out.append(c)
            i += 1
    return "".join(out)


def analyse(rel: str) -> list[str]:
    path = REBUILD / rel
    text = path.read_text(encoding="utf-8", errors="replace")
    masked = strip_comment_lines(text)

    defs = [(m.start(), m.group(2)) for m in FUNC_DEF.finditer(masked)]
    protos = [(m.start(), m.group(2)) for m in FUNC_PROTO.finditer(masked)]
    name_def = {name: pos for pos, name in defs}
    proto_first = {}
    for pos, name in protos:
        proto_first.setdefault(name, pos)

    declared_at = {}
    for name, pos in name_def.items():
        declared_at[name] = min(pos, proto_first.get(name, pos))
    for name, pos in proto_first.items():
        declared_at[name] = min(declared_at.get(name, pos), pos)

    # Only names that really are file-local C functions can produce an
    # implicit-declaration error; everything else (selectors, @catch, BOOL,
    # ObjC message sends) is filtered out by construction.
    defs_only = set(name_def) | set(proto_first)
    issues = []
    for m in re.finditer(r"([A-Za-z_][A-Za-z0-9_]*)\s*\(", masked):
        name = m.group(1)
        if name not in defs_only:
            continue
        at = declared_at.get(name)
        if at is None or m.start() > at:
            continue
        # exclude definitions/prototypes themselves (their own occurrence)
        if name_def.get(name) == m.start():
            continue
        issues.append(
            f"{rel}: {name}() used at offset {m.start()} before its first "
            f"declaration at offset {at} (no prototype visible -> C99 error)"
        )
    return issues


def main() -> int:
    problems = []
    for rel in FILES:
        if not (REBUILD / rel).exists():
            continue
        problems.extend(analyse(rel))
    if problems:
        for p in problems:
            print("FAIL", p)
        return 1
    print(f"[PROTOTYPES] ok ({len(FILES)} files scanned)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
