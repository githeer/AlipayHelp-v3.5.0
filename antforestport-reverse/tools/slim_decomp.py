"""Produce a compact, semantics-only view of Ghidra decompilations.

Strips ARC bookkeeping (objc_retain/release/autorelease), stack-clearing
stores, pure variable declarations and warning comments, keeping the calls,
branches, constants and assignments that actually describe behaviour.

Usage:
    python tools/slim_decomp.py                 # all 58 queued items
    python tools/slim_decomp.py <file.c> ...   # explicit files
"""
import json
import re
import sys
from pathlib import Path

CASE = Path(__file__).resolve().parents[1]
QUEUE = CASE / "rebuild" / "RecoveredV3328" / "translation-queue.json"
DECOMP = CASE / "capture" / "decompiled-arm64"

NOISE = (
    "/* WARNING", "/* Function Stack Size", "Restarted to delay",
    "PTR__objc_release_", "PTR__objc_retain_", "PTR__objc_autoreleaseReturnValue_",
    "_objc_retainAutoreleasedReturnValue", "_objc_storeStrong",
    "_objc_retainAutoreleaseReturnValue", "_objc_release(",
    "_objc_initWeak", "_objc_destroyWeak", "_objc_copyWeak",
    "___stack_chk_fail", "PTR____stack_chk_guard_",
)
# A line can be ARC bookkeeping yet still carry the only reference to a
# constant (e.g. `local_18 = retain(&cf_s);`).  Keep those lines.
KEEP = re.compile(r"&cf|cfstringStruct|DAT_|0x[0-9a-f]{12,}|set[A-Z]|"
                  r"stringWithFormat|appendString|addObject|setValue_forKey|"
                  r"numberWith|arrayWith|dictionaryWith")
DECL = re.compile(
    r"^\s*(?:undefined\d?|undefined8|ID|bool|byte|uint|ulong|long|long_long|"
    r"double|float|char|short|int|SEL|code|cfstringStruct)\s*\*?\s*"
    r"[A-Za-z_][A-Za-z0-9_]*\s*(?:\[[^\]]*\])?\s*;\s*$"
)
CLEAR = re.compile(r"^\s*(?:local_[0-9a-f]+|[A-Za-z_][A-Za-z0-9_]*)\s*=\s*0\s*;\s*$")
GUARD = re.compile(r"^\s*if\s*\(\s*\*\(long \*\)PTR____stack_chk_guard_.*$")


def slim(text):
    out = []
    skip_guard = False
    for raw in text.splitlines():
        line = raw.rstrip()
        s = line.strip()
        if not s:
            continue
        if s.endswith("_objc_retain_fixup */"):
            continue
        if any(n in line for n in NOISE) and not KEEP.search(line):
            continue
        if s.startswith("/*") or s.startswith("*"):
            continue
        if DECL.match(line) or CLEAR.match(line):
            continue
        if GUARD.match(line):
            skip_guard = True
            continue
        if skip_guard:
            if "}" in s:
                skip_guard = False
            continue
        out.append(line)
    return "\n".join(out)


def main():
    if len(sys.argv) > 1:
        files = [Path(a) for a in sys.argv[1:]]
    else:
        q = json.loads(QUEUE.read_text(encoding="utf-8"))
        files = [CASE / it["evidence"].replace("\\", "/") for it in q["items"]]
    out = CASE / "capture" / "decompiled-arm64" / "slim"
    out.mkdir(parents=True, exist_ok=True)
    total_before = total_after = 0
    for p in files:
        if not p.exists():
            print("MISSING", p)
            continue
        text = p.read_text(encoding="utf-8", errors="ignore")
        compact = slim(text)
        dst = out / (p.parent.name + "__" + p.name)
        dst.write_text(compact, encoding="utf-8")
        total_before += len(text.splitlines())
        total_after += len(compact.splitlines())
    print(f"{len(files)} files: {total_before} -> {total_after} lines, output {out}")


if __name__ == "__main__":
    main()
