#!/usr/bin/env python3
"""Resolve every local #import against the Makefile's include paths.

There is no clang on this machine, so a missing project header is one of the
few compile errors we can still catch deterministically: `#import "X.h"` only
resolves if X.h actually exists next to the source or inside one of the
`-I` directories the Makefile passes to clang.
"""
from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
REBUILD = ROOT / "rebuild"

# Files that actually go through clang (mirror of rebuild/Makefile SOURCES).
TARGETS = [
    "PortEntryV3328Merged.m",
    "PortEntry.m",
    "antforest/AntForestManagerV3328Merged.m",
    "antforest/StepSimulator.m",
    "antforest/DebugTool/Tool.m",
    "antforest/DebugTool/UIView+Toast.m",
]


def all_targets() -> list[str]:
    """Every .m the Makefile compiles: hand-written files + the three wildcards."""
    out = list(TARGETS)
    for pattern in (
        "RecoveredV3328/classes/*.m",
        "RecoveredV3328/c-functions/*.m",
        "RecoveredV4012/classes/*.m",
    ):
        for p in sorted(REBUILD.glob(pattern)):
            rel = p.relative_to(REBUILD).as_posix()
            if rel not in out:
                out.append(rel)
    return out

IMPORT_RE = re.compile(r'#import\s+"([^"]+)"')


def include_dirs() -> list[Path]:
    dirs: list[Path] = []
    makefile = REBUILD / "Makefile"
    if makefile.exists():
        for token in re.findall(r"-I([^\s\\]+)", makefile.read_text(encoding="utf-8")):
            p = (REBUILD / token).resolve()
            if p not in dirs:
                dirs.append(p)
    return dirs


def resolve(name: str, source: Path, dirs: list[Path]) -> Path | None:
    for base in [source.parent] + dirs:
        cand = (base / name).resolve()
        if cand.is_file():
            return cand
    return None


def main(argv=None) -> int:
    dirs = include_dirs()
    if not dirs:
        print("[IMPORTS] no -I paths parsed from rebuild/Makefile")
        return 1
    problems = []
    checked = 0
    visited_headers: set[Path] = set()

    def scan(path: Path, rel: str, depth: int) -> None:
        nonlocal checked
        for name in IMPORT_RE.findall(path.read_text(encoding="utf-8", errors="replace")):
            checked += 1
            resolved = resolve(name, path, dirs)
            if resolved is None:
                problems.append(f'{rel}: #import "{name}" not found in any -I path')
                continue
            # Follow project headers one level deeper so a broken transitive
            # include still fails here instead of at clang time.
            if depth < 2 and resolved.suffix == ".h" and resolved not in visited_headers:
                visited_headers.add(resolved)
                try:
                    rel2 = resolved.relative_to(REBUILD).as_posix()
                except ValueError:
                    rel2 = str(resolved)
                scan(resolved, rel2, depth + 1)

    for rel in all_targets():
        path = REBUILD / rel
        if not path.exists():
            problems.append(f"{rel}: source missing")
            continue
        scan(path, rel, 0)
    if problems:
        print("[IMPORTS] FAILED")
        for p in problems:
            print("  - " + p)
        return 1
    print(f"[IMPORTS] ok ({checked} local imports resolved, {len(dirs)} -I paths)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
