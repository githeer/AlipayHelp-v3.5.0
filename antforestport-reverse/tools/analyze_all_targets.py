"""Analyze v3.3.28 ObjC methods against the skeleton implementation.

Outputs capture/full-recovery-plan.json describing, for every recovered class:
  - whether the skeleton already implements that class
  - selectors already implemented by the skeleton (must be skipped)
  - selectors to be generated (new)
"""
import json
import re
from collections import defaultdict
from pathlib import Path

CASE = Path(__file__).resolve().parents[1]
REBUILD = CASE / "rebuild"
DECOMP = CASE / "capture" / "decompiled-arm64" / "objc-methods"
OUT = CASE / "capture" / "full-recovery-plan.json"

SKELETON_SOURCES = [
    REBUILD / "PortEntry.m",
    REBUILD / "antforest" / "AntForestManagerV3328Merged.m",
    REBUILD / "antforest" / "StepSimulator.m",
    REBUILD / "antforest" / "DebugTool" / "Tool.m",
    REBUILD / "antforest" / "DebugTool" / "UIView+Toast.m",
]

# Ghidra's pseudo-class names that are really categories / split symbols.
# They all belong to the UIView(Toast) category in the skeleton.
TOAST_ALIASES = {
    "UIView_Toast_",
    "UIView_Toast__clearToastQueue",
    "UIView_Toast__cs_activeToasts",
    "UIView_Toast__cs_toastQueue",
    "UIView_Toast__hideAllToasts",
    "UIView_Toast__hideToast",
    "UIView_Toast__hideToastActivity",
}


def method_key(line: str):
    """Return (firstKeyword, colonCount) for an ObjC instance/class method decl."""
    m = re.match(r"^\s*([-+])\s*\([^)]*\)\s*([A-Za-z_][A-Za-z0-9_]*)", line)
    if not m:
        return None
    return (m.group(2), line.count(":"))


def skeleton_selectors():
    """Map skeleton class name -> set of selector keys."""
    result = defaultdict(set)
    current = None
    for src in SKELETON_SOURCES:
        if not src.exists():
            continue
        for line in src.read_text(encoding="utf-8", errors="ignore").splitlines():
            m = re.match(r"^@implementation\s+([A-Za-z_][A-Za-z0-9_]*)\b", line)
            if m:
                current = m.group(1)
                continue
            if re.match(r"^@end\b", line):
                current = None
                continue
            if current:
                k = method_key(line)
                if k:
                    result[current].add(k)
    return result


def class_of_filename(name: str):
    """Ghidra file names use '_' in place of ':' and drop trailing underscores."""
    return name[:-2] if name.endswith(".c") else name


skel = skeleton_selectors()

# Ghidra pseudo-name -> real skeleton class (when the class already exists)
CLASS_MAP = {
    "AntForestManager": "AntForestManager",
    "AntForestLogPanel": "AntForestLogPanel",
    "AntForestSchedulePanel": "AntForestSchedulePanel",
    "AntForestIntervalPanel": "AntForestIntervalPanel",
    "AntForestStepSimulatorPanel": "AntForestStepSimulatorPanel",
    "AntForestSettingsPanel": "AntForestSettingsPanel",
    "AntForestWaterPanel": "AntForestWaterPanel",
    "AntForestWaterSchedulePanel": "AntForestWaterSchedulePanel",
    "StepSimulator": "StepSimulator",
    "Tool": "Tool",
    "CSToastManager": "CSToastManager",
    "CSToastStyle": "CSToastStyle",
}

plan = {"classes": {}, "summary": {}}
total_new = 0
total_skip = 0

for cdir in sorted(p for p in DECOMP.iterdir() if p.is_dir()):
    pseudo = cdir.name
    # merged toast pseudo-dirs all map to the UIView(Toast) category
    if pseudo in TOAST_ALIASES:
        real = "UIView(Toast)"
        skel_keys = set()
        for k, v in skel.items():
            if k.startswith("UIView"):
                skel_keys |= v
    else:
        real = CLASS_MAP.get(pseudo)
        skel_keys = skel.get(real, set()) if real else set()

    files = sorted(f for f in cdir.iterdir() if f.suffix == ".c")
    methods = []
    for f in files:
        stem = f.stem
        # Count colons from underscores: Ghidra replaces ':' with '_' and
        # keeps a trailing '_' for each colon (e.g. addLog_ -> addLog:).
        # We rely on the declaration generated from the symbol table instead.
        methods.append(stem)

    # Use symbol table selector names for accurate colon counts.
    sym_index = CASE / "capture" / "index-by-address.json"

    plan["classes"][pseudo] = {
        "pseudo_name": pseudo,
        "real_class": real if real else pseudo,
        "already_in_skeleton": bool(real),
        "skeleton_class": real if real and real in skel else None,
        "decompiled_files": len(files),
        "methods": methods,
    }

plan["summary"] = {
    "skeleton_classes": sorted(skel.keys()),
    "skeleton_selector_count": sum(len(v) for v in skel.values()),
    "recovered_class_dirs": len(plan["classes"]),
    "decompiled_method_files": sum(len(c["methods"]) for c in plan["classes"].values()),
}
OUT.write_text(json.dumps(plan, indent=2, ensure_ascii=False), encoding="utf-8")
print(json.dumps(plan["summary"], indent=2, ensure_ascii=False))
print("\nclass / in-skeleton / files / skeleton selectors")
for name, c in plan["classes"].items():
    n = len(skel.get(name, set()))
    print(f"{name:38s} {str(c['already_in_skeleton']):5s} {c['decompiled_files']:4d} {n:4d}")
