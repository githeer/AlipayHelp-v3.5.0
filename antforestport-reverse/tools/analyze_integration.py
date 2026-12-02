"""Analyze how ManagerRestored overlaps with the skeleton AntForestManager."""
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1] / "rebuild"
SKEL_M = ROOT / "antforest" / "AntForestManager.m"
SKEL_H = ROOT / "antforest" / "AntForestManager.h"
REST_M = ROOT / "ManagerRestored" / "AntForestManager.m"
REST_H = ROOT / "ManagerRestored" / "AntForestManager.h"


def selectors(text: str) -> set[str]:
    result = set()
    for line in text.splitlines():
        m = re.match(r"^\s*-\s*\([^)]*\)\s*([A-Za-z_][A-Za-z0-9_]*)", line)
        if not m:
            continue
        name = m.group(1)
        colons = line.count(":")
        result.add(f"{name}:{colons}")
    return result


def ivars(text: str) -> set[str]:
    return set(re.findall(r"^\s*(?:id|BOOL|double|int|long long)\s+(_[A-Za-z0-9_]+)\s*;", text, re.M))


def statics(text: str) -> set[str]:
    return set(re.findall(r"^static\s+[^;]*?\b(_[A-Za-z0-9_]+)\s*=", text, re.M))


skel_m = SKEL_M.read_text(encoding="utf-8", errors="ignore")
rest_m = REST_M.read_text(encoding="utf-8", errors="ignore")
skel_h = SKEL_H.read_text(encoding="utf-8", errors="ignore")
rest_h = REST_H.read_text(encoding="utf-8", errors="ignore")

s_sel, r_sel = selectors(skel_m), selectors(rest_m)
new_sel = sorted(s_sel ^ r_sel)
overlap = s_sel & r_sel
r_ivars = ivars(rest_h)
s_ivars = ivars(skel_h)
# skeleton declares most ivars via @property; treat property name or underscore form as present
s_props = set(re.findall(r"@property[^;]*?\b([A-Za-z_][A-Za-z0-9_]*)\s*;", skel_h))
missing_ivars = sorted(i for i in r_ivars if i not in s_ivars and i.lstrip("_") not in s_props)
static_collision = sorted(statics(skel_m) & statics(rest_m))

print(f"skeleton methods: {len(s_sel)}")
print(f"restored methods: {len(r_sel)}")
print(f"overlapping selectors: {len(overlap)}")
print(f"new selectors to add: {len(new_sel)}")
print(f"restored ivars: {len(r_ivars)}, missing in skeleton header: {len(missing_ivars)}")
print(f"static name collisions: {len(static_collision)}")
if missing_ivars:
    print("missing ivars:", ", ".join(missing_ivars[:40]))
if static_collision:
    print("collisions:", ", ".join(static_collision[:40]))
print("sample new selectors:", ", ".join(new_sel[:15]))
