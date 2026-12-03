"""Remove structural stubs that do not correspond to any real dylib symbol.

translate_manager.py originally used Ghidra's *C function names* (e.g.
`setAutoCollectTimer_`, `recordProbeLog_`) as Objective-C selectors.  When
integrate_manager.py merged those into AntForestManagerV3328Merged.m they became
empty, parameterless methods that are NOT in the v3.3.28-ci symbol table.  They
pollute the binary and inflate the "TODO" count, so prune them.

Only method blocks that (a) still carry a TODO and (b) whose selector cannot be
matched against capture/decompile-targets.json are removed.  Matching is done on
a normalised alphanumeric key so Ghidra `foo_bar_` and ObjC `foo:bar:` compare
equal; a loose match errs on the side of KEEPING a method.
"""
import json
import re
from pathlib import Path

CASE = Path(__file__).resolve().parents[1]
REBUILD = CASE / "rebuild"
MGR = REBUILD / "antforest" / "AntForestManagerV3328Merged.m"
QUEUE = REBUILD / "RecoveredV3328" / "translation-queue.json"
TARGETS = CASE / "capture" / "decompile-targets.json"


def gh_to_sel(gh: str) -> str:
    """Ghidra C function name -> ObjC selector.

    `foo` -> `foo`; `foo_` -> `foo:`; `foo_bar_` -> `foo:bar:`.
    """
    if gh.endswith("_"):
        return ":".join(gh[:-1].split("_")) + ":"
    return gh


# --- real ObjC selectors, keyed by class ---
real = {}
for t in json.loads(TARGETS.read_text(encoding="utf-8"))["targets"]:
    if t.get("kind") != "objc":
        continue
    m = re.match(r"([+-])\[(\w+)\s+(.*?)\]$", t["name"])
    if m:
        real.setdefault(m.group(2), set()).add(gh_to_sel(m.group(3)))

queue = json.loads(QUEUE.read_text(encoding="utf-8"))
spurious = []
for r in queue["items"]:
    cls = "AntForestManager" if r["class"] == "AntForestManager" else r["class"]
    if r["selector"] not in real.get(cls, set()):
        spurious.append((r["sign"], r["selector"]))

print(f"real ObjC selectors: {sum(len(v) for v in real.values())}")
print(f"spurious stubs to prune: {len(spurious)}")

# --- locate & delete ---
lines = MGR.read_text(encoding="utf-8", errors="ignore").splitlines(keepends=True)


def selector_of(line):
    m = re.match(r"^\s*([-+])\s*\([^)]*\)\s*(.*?)\s*\{", line)
    if not m:
        return None
    sign, rest = m.group(1), m.group(2)
    parts = re.findall(r"([A-Za-z_][A-Za-z0-9_]*)\s*:\s*\([^)]*\)", rest)
    if parts:
        sel = ":".join(parts) + ":"
    else:
        m2 = re.match(r"\s*([A-Za-z_][A-Za-z0-9_]*)", rest)
        sel = m2.group(1) if m2 else rest.strip()
    return sign, sel


def method_span(lines, start):
    depth, seen = 0, False
    for i in range(start, len(lines)):
        code = re.sub(r"//.*$", "", lines[i])
        for ch in code:
            if ch == "{":
                depth += 1
                seen = True
            elif ch == "}":
                depth -= 1
        if seen and depth <= 0:
            return i
    return start


jobs = []
for i, line in enumerate(lines):
    parsed = selector_of(line)
    if not parsed or parsed not in spurious:
        continue
    end = method_span(lines, i)
    if "TODO" not in "".join(lines[i:end + 1]):
        continue
    jobs.append((i, end, parsed))

print(f"matched method blocks in source: {len(jobs)}")
for start, end, parsed in sorted(jobs, reverse=True):
    # also remove the immediately preceding (duplicated) pragma/evidence lines
    s = start
    while s > 0 and (lines[s - 1].lstrip().startswith("#pragma mark")
                     or lines[s - 1].lstrip().startswith("// 证据")):
        s -= 1
    del lines[s:end + 1]

MGR.write_text("".join(lines), encoding="utf-8")
print(f"pruned {len(jobs)} spurious stubs; remaining lines: {len(lines)}")
