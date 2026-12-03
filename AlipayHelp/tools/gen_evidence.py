#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Generate human-readable evidence reports from parsed Mach-O JSON."""
import json
import re
from pathlib import Path

CASE = Path("E:/Downloads/AntForestTrollFools-main/main/antforestport-reverse")
CAP = CASE / "capture"


def main():
    d = json.loads((CAP / "macho-v3.3.28-ci.json").read_text(encoding="utf-8"))
    sl = d["slices"][0]

    # ---- organized class -> methods ----
    classes = {}
    cfuncs = set()
    blocks = []
    for s in sl["symbols"]:
        n = s["name"]
        if not n:
            continue
        m = re.match(r'^(?:__\d+)?-?\[?([^\s\]]+)\s+(.+)\]$', n)
        m2 = re.match(r'^[-+]\[([^\s]+)\s+(.+)\]$', n)
        if m2:
            classes.setdefault(m2.group(1), set()).add(m2.group(2))
        elif n.startswith("_") and s["type"] == "SECT" and "block_invoke" not in n:
            cfuncs.add(n[1:])

    lines = []
    lines.append("# Mach-O 取证报告 — AntForestPort-v3.3.28-ci.dylib")
    lines.append("")
    lines.append(f"- 源文件: {d['file']}")
    lines.append(f"- 大小: {d['file_size']} bytes")
    lines.append(f"- 格式: {d['format']} (arm64 + arm64e)")
    lines.append(f"- 采集工具: tools/macho_forensics.py (纯 Python 静态解析，只读)")
    lines.append(f"- 采集时间: 2026-12-02")
    lines.append("")
    lines.append("## 1. 装载信息")
    lines.append("")
    lines.append(f"- install_name: {sl.get('install_name')}")
    lines.append(f"- filetype: {sl['filetype']} (MH_DYLIB=6)")
    lines.append(f"- flags: {sl['flags']}")
    lines.append(f"- UUID arm64: " + next((lc.get('uuid') for lc in sl['load_commands'] if lc['name']=='LC_UUID'), '?'))
    lines.append("- 依赖框架: " + ", ".join(x['name'].split('/')[-1] for x in sl['linked_dylibs']))
    lines.append("- 加密: LC_ENCRYPTION_INFO_64 cryptid=0 (未加密)")
    lines.append("- 签名: 无 LC_CODE_SIGNATURE (TrollStore/TrollFools 注入场景)")
    lines.append("")
    lines.append("## 2. Objective-C 类与方法 (-[Class selector])")
    lines.append(f"类数: {len(classes)}, 方法总数: {sum(len(v) for v in classes.values())}")
    lines.append("")
    for cls in sorted(classes):
        lines.append(f"### {cls}")
        lines.append("")
        for sel in sorted(classes[cls]):
            lines.append(f"- `{sel}`")
        lines.append("")

    lines.append("## 3. C 函数符号")
    lines.append(f"共 {len(cfuncs)} 个")
    lines.append("")
    for f in sorted(cfuncs):
        lines.append(f"- `{f}`")
    lines.append("")

    lines.append("## 4. 字符串常量 (按 __cstring)")
    lines.append("")
    for s in sl["strings_by_section"].get("__cstring", []):
        lines.append(f"- {s}")

    (CAP / "evidence-report.md").write_text("\n".join(lines), encoding="utf-8")
    print(f"[+] wrote {CAP / 'evidence-report.md'}")
    print(f"    classes={len(classes)} methods={sum(len(v) for v in classes.values())} "
          f"cfuncs={len(cfuncs)}")


if __name__ == "__main__":
    main()
