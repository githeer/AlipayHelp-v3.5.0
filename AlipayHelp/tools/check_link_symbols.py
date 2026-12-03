#!/usr/bin/env python3
"""Prevent duplicate-symbol link errors without a compiler.

The Makefile hands one flat list of .m files to clang, so any two files that
define the same ObjC class or the same non-static C function collide at link
time.  This checker reads `rebuild/Makefile`, expands the wildcard variables
exactly like make does, and reports:

* duplicate `@implementation <Class>` across the compiled set,
* duplicate non-static top-level C function definitions,
* `PortEntry.m` accidentally added to SOURCES (it is the mirror copy of
  PortEntryV3328Merged.m and would duplicate 7 classes).

Usage: python tools/check_link_symbols.py
"""
from __future__ import annotations

import glob
import re
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
REBUILD = ROOT / "rebuild"
MAKEFILE = REBUILD / "Makefile"

WILDCARD_VARS = {
    "RECOVERED_CLASSES": "RecoveredV3328/classes/*.m",
    "RECOVERED_C": "RecoveredV3328/c-functions/*.m",
    "RECOVERED_V4012": "RecoveredV4012/classes/*.m",
}

IMPL_RE = re.compile(r"@implementation\s+([A-Za-z_][A-Za-z0-9_]*)")
# Top-level C definition: line starts with a type-ish prefix, name, '(', and the
# definition body opens on the same or next line.  Declarations ending in ';'
# are skipped.
CFUNC_RE = re.compile(
    r"^(?![ \t])([A-Za-z_][A-Za-z0-9_ *]*?)\b([A-Za-z_][A-Za-z0-9_]*)"
    r"\s*\([^;{}]*\)\s*\{",
    re.M,
)


def sources_from_makefile() -> list[str]:
    text = MAKEFILE.read_text(encoding="utf-8")
    m = re.search(r"^\s*SOURCES\s*:?=\s*(.+)$", text, re.M)
    if not m:
        raise SystemExit("SOURCES not found in rebuild/Makefile")
    raw = m.group(1).replace("\\\n", " ")
    out: list[str] = []
    for tok in raw.split():
        wm = re.fullmatch(r"\$(?:\(([A-Za-z_0-9]+)\)|\{([A-Za-z_0-9]+)\})", tok)
        if wm:
            var = wm.group(1) or wm.group(2)
            pattern = WILDCARD_VARS.get(var)
            if pattern is None:
                raise SystemExit(f"unknown wildcard variable in SOURCES: {var}")
            out.extend(sorted(p.replace("\\", "/") for p in glob.glob(str(REBUILD / pattern))))
            continue
        out.append(tok)
    return out


def container_balance(text: str) -> tuple[int, int]:
    """Count ObjC containers that need a closing @end.

    `@interface`, `@implementation` and a real `@protocol` all require `@end`;
    a forward declaration (`@protocol Foo;`) does not, so it is skipped.
    """
    opens = 0
    ends = 0
    for line in text.splitlines():
        s = line.strip()
        if s.startswith("@interface") or s.startswith("@implementation"):
            opens += 1
        elif s.startswith("@protocol"):
            if not s.endswith(";"):
                opens += 1
        elif s.startswith("@end"):
            ends += 1
    return opens, ends


def main() -> int:
    srcs = sources_from_makefile()
    missing = [s for s in srcs if not (REBUILD / s).exists()]
    bad = 0
    if missing:
        bad += len(missing)
        print("FAIL SOURCES entries missing on disk:", missing)
    if "PortEntry.m" in srcs:
        bad += 1
        print("FAIL PortEntry.m is in SOURCES (duplicates PortEntryV3328Merged.m classes)")

    impls: Counter[str] = Counter()
    funcs: Counter[tuple[str, str]] = Counter()
    for rel in srcs:
        p = REBUILD / rel
        if not p.exists():
            continue
        text = p.read_text(encoding="utf-8", errors="replace")
        for m in IMPL_RE.finditer(text):
            impls[m.group(1)] += 1
        for m in CFUNC_RE.finditer(text):
            prefix = m.group(1)
            if "static" in prefix or "typedef" in prefix:
                continue
            name = m.group(2)
            if name in {"if", "for", "while", "switch"}:
                continue
            funcs[(name, rel)] += 1

    dup_impl = sorted(k for k, v in impls.items() if v > 1)
    dup_funcs = sorted({k for k, v in funcs.items() if v > 1})
    if dup_impl:
        bad += len(dup_impl)
        print("FAIL duplicate @implementation across SOURCES:", dup_impl)
    if dup_funcs:
        bad += len(dup_funcs)
        print("FAIL duplicate global C functions:", dup_funcs[:12])

    # Unbalanced @interface/@implementation/@protocol vs @end is an immediate
    # clang error ("expected a type"/"@end must appear in an Objective-C context").
    unbalanced = []
    for rel in srcs:
        p = REBUILD / rel
        if p.exists():
            opens, ends = container_balance(p.read_text(encoding="utf-8", errors="replace"))
            if opens != ends:
                unbalanced.append((rel, opens, ends))
    if unbalanced:
        bad += len(unbalanced)
        print("FAIL unbalanced ObjC containers (opens != @end):", unbalanced[:8])

    print(f"[LINK] sources={len(srcs)} classes={len(impls)} cfuncs={len(funcs)} duplicates={len(dup_impl) + len(dup_funcs)}")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
