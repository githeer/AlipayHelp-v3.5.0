#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Compare Objective-C methods declared in source vs recovered from dylib symbols."""
import json
import re
import sys
from pathlib import Path

ROOT = Path("E:/Downloads/AntForestTrollFools-main/main")
CASE = ROOT / "antforestport-reverse"

METHOD_DEF = re.compile(
    r'^\s*[-+]\s*\([^)]*\)\s*([A-Za-z_][A-Za-z0-9_]*)\s*(?::\s*\([^)]*\)\s*[A-Za-z_][A-Za-z0-9_]*\s*)*',
    re.M)
OBJC_IMPL = re.compile(r'@implementation\s+([A-Za-z_][A-Za-z0-9_]*)')


def source_methods(path):
    text = Path(path).read_text(encoding="utf-8", errors="replace")
    # split by @implementation blocks
    classes = {}
    spans = list(OBJC_IMPL.finditer(text))
    for i, m in enumerate(spans):
        cls = m.group(1)
        end = spans[i + 1].start() if i + 1 < len(spans) else len(text)
        block = text[m.end():end]
        methods = set()
        for line in block.splitlines():
            lm = re.match(r'^\s*[-+]\s*\([^)]*\)\s*([A-Za-z_][A-Za-z0-9_]*)\b', line)
            if not lm:
                continue
            sel = lm.group(1)
            # count colons in the declaration to reconstruct selector
            colons = line.count(':')
            sel_full = sel + (':' * colons) if colons else sel
            methods.add(sel_full)
        classes.setdefault(cls, set()).update(methods)
    # C functions
    funcs = set(re.findall(r'^\s*(?:static\s+)?(?:void|int|BOOL|id|NSInteger|CGFloat|NSString\s*\*|NSArray\s*\*|NSDictionary\s*\*)\s+([A-Za-z_][A-Za-z0-9_]*)\s*\(', text, re.M))
    return classes, funcs


def dylib_methods(json_path):
    d = json.loads(Path(json_path).read_text(encoding="utf-8"))
    sl = d["slices"][0]
    classes = {}
    funcs = set()
    for s in sl["symbols"]:
        n = s["name"]
        if not n:
            continue
        m = re.match(r'^[-+]\[([^\s]+)\s+(.+)\]$', n)
        if m:
            classes.setdefault(m.group(1), set()).add(m.group(2))
        elif n.startswith("_") and s["type"] == "SECT":
            funcs.add(n[1:])
    return classes, funcs, sl


def main():
    report = json.loads((CASE / "capture/macho-v3.3.28-ci.json").read_text(encoding="utf-8"))
    sl = report["slices"][0]
    target_classes, target_funcs, _ = dylib_methods(CASE / "capture/macho-v3.3.28-ci.json")

    sources = {
        "main (骨架)": ROOT / "AntForestTrollFools-main/PortEntry.m",
    }
    out = {"target": {"classes": {k: sorted(v) for k, v in target_classes.items()},
                      "funcs": sorted(target_funcs)},
           "sources": {}, "analysis": {}}
    for label, path in sources.items():
        cls, funcs = source_methods(path)
        out["sources"][label] = {"classes": {k: sorted(v) for k, v in cls.items()},
                                 "funcs": sorted(funcs)}
    # class-level diff vs main skeleton
    SK = "main (骨架)"
    src_cls = out["sources"][SK]["classes"]
    out["analysis"]["classes_in_dylib_not_in_main"] = sorted(
        set(target_classes) - set(src_cls))
    out["analysis"]["classes_in_main_not_in_dylib"] = sorted(
        set(src_cls) - set(target_classes))
    all_tgt_methods = set()
    for v in target_classes.values():
        all_tgt_methods |= set(v)
    all_src_methods = set()
    for v in src_cls.values():
        all_src_methods |= set(v)
    out["analysis"]["selectors_in_dylib_not_in_main"] = sorted(
        all_tgt_methods - all_src_methods)
    out["analysis"]["selectors_in_main_not_in_dylib"] = sorted(
        all_src_methods - all_tgt_methods)
    out["analysis"]["funcs_in_dylib_not_in_main"] = sorted(
        set(target_funcs) - set(out["sources"][SK]["funcs"]))
    out["analysis"]["funcs_in_main_not_in_dylib"] = sorted(
        set(out["sources"][SK]["funcs"]) - set(target_funcs))

    dest = CASE / "capture/source-diff.json"
    dest.write_text(json.dumps(out, ensure_ascii=False, indent=2), encoding="utf-8")
    print(f"[+] wrote {dest}")
    for k, v in out["analysis"].items():
        print(f"  {k}: {len(v)}")
        for item in v[:40]:
            print(f"      {item}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
