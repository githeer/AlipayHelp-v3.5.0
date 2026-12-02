#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""S5 verification: recovered headers vs dylib symbol table evidence."""
import json
import re
from pathlib import Path

CASE = Path("E:/Downloads/AntForestTrollFools-main/main/antforestport-reverse")
CAP = CASE / "capture"
REC = CASE / "rebuild" / "recovered"

checks = []


def check(name, ok, detail=""):
    checks.append((name, ok, detail))
    print(("  PASS " if ok else "  FAIL ") + name + (f" — {detail}" if detail else ""))


def main():
    d = json.loads((CAP / "macho-v3.3.28-ci.json").read_text(encoding="utf-8"))
    sl = d["slices"][0]

    # ground truth selectors from symbols
    truth = {}
    for s in sl["symbols"]:
        m = re.match(r'^([-+])\[([^\s]+)\s+(.+)\]$', s["name"] or "")
        if m and m.group(3) != ".cxx_destruct":
            truth.setdefault(m.group(2), set()).add(m.group(3))

    print("== C-001 二进制结构 ==")
    check("fat 通用二进制两个 slice", len(d["slices"]) == 2,
          ", ".join(s["label"] for s in d["slices"]))
    check("两个 slice 均未加密", all(s["encryption"] and s["encryption"]["cryptid"] == 0 for s in d["slices"]))
    check("filetype=MH_DYLIB", all(s["filetype"] == 6 for s in d["slices"]))

    print("== C-002 头文件恢复 ==")
    hdrs = list(REC.glob("*.h"))
    check("生成 18+ 个恢复头文件", len(hdrs) >= 18, f"实际 {len(hdrs)}")
    mismatch = []
    for cls, sels in truth.items():
        fname = re.sub(r'[^A-Za-z0-9_]', '_', cls) + ".h"
        p = REC / fname
        if not p.exists():
            mismatch.append(f"缺文件 {fname}")
            continue
        txt = p.read_text(encoding="utf-8")
        for sel in sels:
            # selector keywords must all appear in the header
            keys = [k for k in sel.split(":") if k]
            if any(k not in txt for k in keys):
                mismatch.append(f"{fname}: {sel}")
    check("所有类的方法签名出现在对应头文件", not mismatch,
          "; ".join(mismatch[:5]) if mismatch else f"{sum(len(v) for v in truth.values())} 个方法逐项匹配")

    print("== C-003 常量键名 ==")
    const = (REC / "AFPRecoveredConstants.h")
    check("常量头文件存在", const.exists())
    if const.exists():
        txt = const.read_text(encoding="utf-8")
        keys = ["enableAutoCollect", "enableModuleGoldenbean", "enableModuleLoanpromo",
                "enableAutoRevive", "afp_log_latest.txt", "drawopengreen"]
        missing = [k for k in keys if k not in txt]
        check("关键设置键/RPC/路径齐全", not missing, f"缺失: {missing}" if missing else "6/6")

    print("== C-004 骨架完整性 ==")
    root = CASE / "rebuild"
    check("main 骨架 PortEntry.m 保留", (root / "PortEntry.m").exists())
    check("main 骨架 Makefile 保留", (root / "Makefile").exists())
    check("main 骨架 antforest/ 保留", (root / "antforest").is_dir())
    check("恢复骨架 .m 存在", (REC / "AntForestExtModules.m").exists())
    check("未使用 3.3.1 源码", not any("3.3.1" in p.read_text(encoding="utf-8", errors="ignore")
                                   for p in root.rglob("*.m") if p.is_file()),
          "rebuild/*.m 中无 3.3.1 引用")

    print("== 汇总 ==")
    passed = sum(1 for _, ok, _ in checks if ok)
    print(f"{passed}/{len(checks)} 通过")
    return 0 if passed == len(checks) else 1


if __name__ == "__main__":
    raise SystemExit(main())
