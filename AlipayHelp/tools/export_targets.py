#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""导出需要反编译的 ObjC 方法地址清单（从 Python 解析的符号表），供 Ghidra 按地址精确反编译。"""
import json
from pathlib import Path

CASE = Path("E:/Downloads/AntForestTrollFools-main/main/antforestport-reverse")
d = json.loads((CASE / "capture/macho-v3.3.28-ci.json").read_text(encoding="utf-8"))
sl = d["slices"][0]

targets = []
for s in sl["symbols"]:
    nm = s["name"] or ""
    if s["type"] != "SECT":
        continue
    # ObjC 方法 -[Class sel] / +[Class sel]
    if nm.startswith("-[") or nm.startswith("+["):
        if nm.endswith(".cxx_destruct"):
            continue
        targets.append({"address": s["value"], "name": nm, "kind": "objc"})
    elif nm.startswith("_") and "block_invoke" not in nm:
        targets.append({"address": s["value"], "name": nm[1:], "kind": "c"})

out = CASE / "capture/decompile-targets.json"
out.write_text(json.dumps({"count": len(targets), "targets": targets},
                          ensure_ascii=False, indent=2), encoding="utf-8")
objc = sum(1 for t in targets if t["kind"] == "objc")
print(f"[+] {out}: {len(targets)} targets ({objc} objc methods)")
