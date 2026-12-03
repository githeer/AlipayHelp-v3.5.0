#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""汇总 Ghidra 反编译产物，生成按类的索引与总体 README。"""
import json
from pathlib import Path

CASE = Path("E:/Downloads/AntForestTrollFools-main/main/antforestport-reverse")
OUT = CASE / "capture/decompiled-arm64"
OBJ = OUT / "objc-methods"
CF = OUT / "c-functions"

idx = json.loads((OUT / "index-by-address.json").read_text(encoding="utf-8"))

# 按类统计
classes = {}
for d in sorted(OBJ.iterdir()):
    if d.is_dir():
        files = list(d.glob("*.c"))
        if files:
            classes[d.name] = len(files)

lines = [
    "# Ghidra 反编译产物 — AntForestPort-v3.3.28-ci (arm64)",
    "",
    "## 采集信息",
    f"- 工具: Ghidra 12.2 headless + JDK 25（见 `tools/ENVIRONMENT.md`）",
    f"- 输入: `capture/slice-arm64.dylib`（从 fat dylib 提取的 arm64 slice）",
    f"- 脚本: `tools/ghidra_scripts/ExportByAddress.java`（按符号表精确地址反编译）",
    f"- 目标清单: `capture/decompile-targets.json`（从 Python 符号表导出 2368 个地址）",
    "",
    "## 统计",
    f"- 目标总数: {idx['stats']['targets']}",
    f"- 反编译成功: {idx['stats']['decompiled']}",
    f"- ObjC 方法成功: {idx['stats']['objc_ok']} / 699",
    f"- 失败: {idx['stats']['failed']}（多为 objc_msgSend 桩/跳板/无函数体区域）",
    f"- 落盘伪代码: ObjC {sum(classes.values())} 个 + C {len(list(CF.glob('*.c')))} 个",
    "",
    "## 按类方法数",
    "",
    "| 类 | 方法数 | 目录 |",
    "|---|---:|---|",
]
for cls, n in sorted(classes.items(), key=lambda x: -x[1]):
    lines.append(f"| {cls} | {n} | `objc-methods/{cls}/` |")

lines += [
    "",
    "## 证据边界（重要）",
    "- 这些是 **C 伪代码**，不是 Objective-C 源码。Ghidra 把 ObjC 调用还原为 `objc_stub::method(...)` 或 `Class::method(...)` 形式。",
    "- 方法名/归属有符号表证据（E-003）；伪代码逻辑来自 Ghidra 反编译，属「中等置信度」——需人工核对汇编。",
    "- 参数/返回类型、ivar 布局仍是 Ghidra 推测（`int param_1`、`ID IVar2` 等），不是原始声明。",
    "- 480 个失败目标未产出伪代码，主要是编译器生成桩函数，不影响业务方法覆盖（ObjC 699 中 696 成功）。",
    "- 不含任何 UI 文案/图标/图片/字体资产；不复制原版代码文本。",
    "",
    "## 如何使用",
    "例如查看 `AntForestManager` 的 `addLog:` 方法体：",
    "```bash",
    "cat objc-methods/AntForestManager/addLog_.c",
    "```",
    "对照 `analysis.md` 的 Finding 与 `evidence-ledger.md` 的 E 编号确认证据强度后，",
    "再人工翻译成 ObjC 并移植到 `rebuild/`（骨架为 AntForestTrollFools-main）。",
]

(OUT / "README.md").write_text("\n".join(lines), encoding="utf-8")
print(f"[+] wrote {OUT / 'README.md'}")
print(f"    classes={len(classes)} objc_files={sum(classes.values())} c_files={len(list(CF.glob('*.c')))}")
