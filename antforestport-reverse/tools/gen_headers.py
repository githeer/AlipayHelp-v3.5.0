#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Generate class-dump-style Objective-C headers from recovered symbols.

Only method signatures that are directly evidenced by the dylib symbol table
are emitted. Unrecoverable parameter types are represented as `id` with a
TODO marker; nothing is invented.
"""
import json
import re
from pathlib import Path

CASE = Path("E:/Downloads/AntForestTrollFools-main/main/antforestport-reverse")
CAP = CASE / "capture"
OUT = CASE / "rebuild" / "recovered"


def split_selector(sel):
    """Turn 'tableView:didSelectRowAtIndexPath:' into keyword/arg pairs."""
    if ":" not in sel:
        return [sel], []
    parts = sel.split(":")
    keywords = parts[:-1]
    return keywords, ["arg"] * len(keywords)


def method_decl(sel, class_method=False):
    sign = "+" if class_method else "-"
    if ":" not in sel:
        return f"{sign} (id){sel};  // TODO: 返回类型未从静态证据恢复"
    parts = sel.split(":")[:-1]
    args = " ".join(f"{p}:(id)arg{i}" for i, p in enumerate(parts))
    return f"{sign} (id){args};  // TODO: 参数/返回类型未从静态证据恢复"


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    d = json.loads((CAP / "macho-v3.3.28-ci.json").read_text(encoding="utf-8"))
    sl = d["slices"][0]

    classes = {}
    for s in sl["symbols"]:
        n = s["name"]
        if not n:
            continue
        m = re.match(r'^([-+])\[([^\s]+)\s+(.+)\]$', n)
        if not m:
            continue
        is_class, cls, sel = m.groups()
        if sel == ".cxx_destruct":
            continue
        classes.setdefault(cls, {"instance": set(), "class": set()})
        classes[cls]["class" if is_class == "+" else "instance"].add(sel)

    # protocol names from __objc_protolist info (names are in classname section)
    protocols = [s for s in sl["strings_by_section"].get("__objc_classname", [])
                 if s and ("Delegate" in s or "DataSource" in s or "Protocol" in s)]

    index = []
    for cls in sorted(classes):
        safe = re.sub(r'[^A-Za-z0-9_]', '_', cls)
        path = OUT / f"{safe}.h"
        lines = []
        lines.append("// 恢复自 AntForestPort-v3.3.28-ci.dylib 符号表（只读静态取证）")
        lines.append("// 方法签名有符号证据；参数/返回类型无证据，以 id 占位并标注 TODO。")
        lines.append("// 本文件不含目标项目原始代码，不含 UI 文案/图标/资源。")
        lines.append("")
        lines.append("#import <Foundation/Foundation.h>")
        lines.append("#import <UIKit/UIKit.h>")
        lines.append("")
        base = "NSObject"
        if "(" in cls:
            base = "NSObject"
        lines.append(f"@interface {cls} : {base}")
        lines.append("")
        if classes[cls]["instance"]:
            lines.append("#pragma mark - Instance methods")
            for sel in sorted(classes[cls]["instance"]):
                lines.append(method_decl(sel, False))
            lines.append("")
        if classes[cls]["class"]:
            lines.append("#pragma mark - Class methods")
            for sel in sorted(classes[cls]["class"]):
                lines.append(method_decl(sel, True))
            lines.append("")
        lines.append("@end")
        lines.append("")
        path.write_text("\n".join(lines), encoding="utf-8")
        index.append(f"- [`{path.name}`]({path.name}) — {len(classes[cls]['instance']) + len(classes[cls]['class'])} 个方法")

    readme = ["# 恢复的 Objective-C 头文件（class-dump 等价物）", ""]
    readme.append("来源: `capture/macho-v3.3.28-ci.json` 中 arm64 slice 的 N_SECT 符号。")
    readme.append("采集: `tools/macho_forensics.py` + `tools/gen_headers.py`。")
    readme.append("")
    readme.append("## 证据边界")
    readme.append("- 方法名（selector）逐字来自符号表，置信度 high。")
    readme.append("- 参数/返回类型未从静态证据解析，统一用 `id` 占位并标注 TODO。")
    readme.append("- 这些头文件用于结构参考，不是可直接编译的原始接口声明。")
    readme.append("")
    readme.extend(index)
    (OUT / "README.md").write_text("\n".join(readme), encoding="utf-8")

    print(f"[+] generated {len(classes)} headers in {OUT}")
    print(f"    protocols in metadata: {protocols}")


if __name__ == "__main__":
    main()
