"""Recover the injected JavaScript bodies for the 9 extension modules.

Each _AFXExtJS* C function appends a sequence of __cfstring fragments to a
NSMutableString.  We decode the function's machine-code constant references
in order and concatenate them, giving the exact script text.

Output: capture/ext-js-bodies.json
"""
import json
import struct
from pathlib import Path

from scan_const_refs import sections, decode

CASE = Path(__file__).resolve().parents[1]
SLICE = CASE / "capture" / "slice-arm64.dylib"
TARGETS = CASE / "capture" / "decompile-targets.json"
CONST = CASE / "capture" / "constants-arm64.json"
OUT = CASE / "capture" / "ext-js-bodies.json"

GROUPS = {
    "prelude": ["AFXExtPrelude"],
    "epilogue": ["AFXExtEpilogue"],
    "drain": ["AFXExtDrainJS"],
    "goldenbean": ["AFXExtJSGoldenbean"],
    "antstall": ["AFXExtJSAntstall"],
    "sports": ["AFXExtJSSports"],
    "neverland": ["AFXExtJSNeverland"],
    "loanpromo": ["AFXExtJSLoanpromo"],
    "reading": ["AFXExtJSReading"],
    "manor_game": ["AFXExtJSManorGame"],
    "dodo": ["AFXExtJSDodo"],
    "sesame": ["AFXExtJSSesame"],
}


def main():
    d = SLICE.read_bytes()
    secs = sections(d)
    const = json.loads(CONST.read_text(encoding="utf-8"))
    cf = {k.lower(): v for k, v in const["cfstrings"].items()}
    targets = json.loads(TARGETS.read_text(encoding="utf-8"))["targets"]
    by_name = {}
    for t in targets:
        n, a = t["name"], int(t["address"], 16)
        # prefer the plain (non block_invoke) function
        if n not in by_name or n.startswith("_"):
            by_name.setdefault(n, a)
    starts = sorted(by_name.values())
    import bisect
    result = {}
    for key, names in GROUPS.items():
        parts, missing = [], []
        for n in names:
            if n not in by_name:
                missing.append(n)
                continue
            st = by_name[n]
            j = bisect.bisect_right(starts, st)
            en = starts[j] if j < len(starts) else st + 0x3000
            for addr, text in decode(d, secs, cf, st, en):
                if text:
                    parts.append(text)
        result[key] = {"text": "".join(parts), "fragments": len(parts),
                       "missing": missing}
    OUT.write_text(json.dumps(result, ensure_ascii=False, indent=1), encoding="utf-8")
    for k, v in result.items():
        print(f"{k:12s} fragments={v['fragments']:3d} chars={len(v['text']):5d} "
              f"missing={v['missing']}")
    print("->", OUT)


if __name__ == "__main__":
    main()
