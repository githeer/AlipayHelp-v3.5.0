#!/usr/bin/env python3
"""把 AntForestManager 的 Ghidra C 伪代码翻译成 ObjC 实现骨架。

策略（严格按证据分层）：
- L1 精确翻译：ivar getter/setter（伪代码只有一次偏移读写），生成可直接编译的 ObjC。
- L2 结构翻译：有明确控制流但调用被 Ghidra 改名的，生成 ObjC 方法 + 伪代码原文注释 + TODO 语义标记。
- L3 引用：>100 行的复杂方法，生成 ObjC 方法签名 + 完整伪代码注释块，标记为待人工翻译。

每条方法都带证据回链：反编译文件路径 + 符号表地址。
不伪造行为，不编造 RPC 参数。
"""
import collections
import json
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
DECOMP = ROOT / "capture/decompiled-arm64/objc-methods/AntForestManager"
OUT = ROOT / "rebuild/ManagerRestored"
SYMDATA = ROOT / "capture/macho-v3.3.28-ci.json"

from manual_overrides import OVERRIDES

TYPES = {"byte": "BOOL", "char": "BOOL", "int": "int", "long_long": "long long",
         "long": "long", "double": "double", "ID": "id", "undefined8": "id", "float": "float"}


def load_method_info():
    d = json.loads(SYMDATA.read_text(encoding="utf-8"))
    sl = d["slices"][0]
    info = {}   # 查找键 -> 地址
    real = {}   # 查找键 -> 真实 selector（带冒号）
    for s in sl["symbols"]:
        n = s["name"] or ""
        m = re.match(r"-\[AntForestManager (.+)\]", n)
        if m:
            sel = m.group(1)
            variants = [sel, sel.replace(":", "_"), sel.replace(":", "_") + ":", sel.replace(":", "")]
            for v in variants:
                info[v] = s["value"]
                real[v] = sel
    return info, real


def effective_lines(text):
    out = []
    for l in text.splitlines():
        s = l.strip()
        if not s or s.startswith("/*") or s.startswith("*") or s.startswith("//") or s == "*/":
            continue
        out.append(s)
    return out


def parse_signature(text):
    m = re.search(r"\n([A-Za-z_][A-Za-z0-9_ *]*)\s+AntForestManager::\s*([^(]+?)\s*\(([^)]*)\)", text, re.S)
    if not m:
        return None
    ret, name, params = m.group(1).strip(), m.group(2).strip(), m.group(3).strip()
    # Ghidra 参数形如 "ID param_3" / "int param_5"；param_1=self, param_2=_cmd 须丢弃
    ptypes = []
    for p in params.split(","):
        p = p.strip()
        if not p:
            continue
        pm = re.search(r"param_(\d+)\s*$", p)
        if pm and int(pm.group(1)) <= 2:
            continue
        # 去掉 "ID param_3" 的参数名，只留类型
        p = re.sub(r"\s+param_\d+\s*$", "", p)
        ptypes.append(p)
    return ret, name, ptypes


def build_ivar_map():
    """从 getter 的单一偏移读取推断 ivar 名与类型。"""
    ivars = {}
    for p in DECOMP.glob("*.c"):
        text = p.read_text(encoding="utf-8", errors="ignore")
        lines = effective_lines(text)
        sig = parse_signature(text)
        if not sig or len(lines) != 4:
            continue
        ret, name, _ = sig
        m = re.search(r"return \*\(([A-Za-z_][A-Za-z0-9_ ]*)\s*\*\)\(param_1 \+ (0x[0-9a-fA-F]+|\d+)\)", text)
        if m and not name.startswith("set"):
            typ, off = m.group(1).strip(), int(m.group(2), 0)
            ivars[off] = (name, TYPES.get(typ, typ), ret)
    return ivars


def translate_l1(text, ivars):
    """精确翻译：getter/setter 只有一条 ivar 访问语句。"""
    lines = effective_lines(text)
    if len(lines) != 4:
        return None
    sig = parse_signature(text)
    if not sig:
        return None
    ret, name, ptypes = sig
    # getter: return *(T *)(param_1 + N)
    gm = re.search(r"return \*\(([A-Za-z_][A-Za-z0-9_ ]*)\s*\*\)\(param_1 \+ (0x[0-9a-fA-F]+|\d+)\)", text)
    if gm and not name.startswith("set"):
        off = int(gm.group(2), 0)
        if off in ivars:
            iname, itype, _ = ivars[off]
            if name == iname:
                cast = " & 1" if itype == "BOOL" else ""
                return f"- ({itype}){name} {{\n    return _{iname}{cast};\n}}"
    # setter: *(T *)(param_1 + N) = param_2 ... ; or objc_storeStrong
    sm = re.search(r"\*\(([A-Za-z_][A-Za-z0-9_ ]*)\s*\*\)\(param_1 \+ (0x[0-9a-fA-F]+|\d+)\) = param_2", text)
    if sm and name.startswith("set") and name.endswith("_"):
        off = int(sm.group(2), 0)
        pname = name[3:-1]
        if off in ivars:
            iname, itype, _ = ivars[off]
            if pname == iname:
                if itype == "id":
                    return f"- (void)set{iname[0].upper()+iname[1:]}:({itype})value {{\n    _{iname} = value;\n}}"
                return f"- (void)set{iname[0].upper()+iname[1:]}:({itype})value {{\n    _{iname} = value;\n}}"
    # 空方法：只有 return;
    if lines[2] == "return;" and ret == "void":
        return f"- (void){name} {{\n    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）\n}}"
    # 常量返回：return N;
    cm = re.fullmatch(r"return (0x[0-9a-fA-F]+|-?\d+);", lines[2])
    if cm:
        return f"- ({ret}){name} {{\n    return {cm.group(1)};\n}}"
    # 调用另一个无参方法作为返回值: return foo(param_1);
    cm2 = re.fullmatch(r"return ([A-Za-z_][A-Za-z0-9_]*)\(param_1\);", lines[2])
    if cm2:
        return f"- ({ret}){name} {{\n    return [self {cm2.group(1)}];\n}}"
    return None


def translate_simple_branch(text):
    """翻译简单的 if/else if 常量分支（如 waterGrams）。仅当函数体完全由赋值+返回组成。"""
    lines = effective_lines(text)
    if not (5 <= len(lines) <= 20):
        return None
    sig = parse_signature(text)
    if not sig:
        return None
    ret, name, ptypes = sig
    body = "\n".join(lines[2:-1])
    # 模式: lVar = getter(param_1); if (lVar == N) { result = M; } else if ... else { result = M; } return result;
    m = re.search(r"(\w+) = ([A-Za-z_][A-Za-z0-9_]*)\(param_1\);", body)
    if not m:
        return None
    var, getter = m.group(1), m.group(2)
    # 提取所有 if (var == N) { result = V; }
    conds = re.findall(r"if \(%s == (0x[0-9a-fA-F]+|\d+)\) \{\s*(\w+) = (0x[0-9a-fA-F]+|\d+);" % re.escape(var), body, re.S)
    if not conds:
        return None
    result_var = conds[0][1]
    pairs = [(c[0], c[2]) for c in conds]
    # else { result = V; }
    em = re.search(r"else \{\s*%s = (0x[0-9a-fA-F]+|\d+);" % re.escape(result_var), body)
    default = em.group(1) if em else "0"
    rtype = "long long" if ret == "long_long" else ("id" if ret not in TYPES.values() else ret)
    code = f"- ({rtype}){name} {{\n    {rtype} value = {default};\n"
    code += f"    long long key = [self {getter}];\n"
    for cond, val in pairs:
        code += f"    if (key == {cond}) value = {val};\n"
    code += "    return value;\n}"
    return code


def infer_selector(name, ptypes):
    """从方法名推断 ObjC selector（简单情况）。"""
    if not ptypes:
        return name
    # Ghidra 把 selector 冒号转成下划线后缀：foo_bar_baz_ 对应 3 参数
    parts = name.split("_")
    if parts and parts[-1] == "":
        parts = parts[:-1]
    if len(parts) >= len(ptypes):
        head = "_".join(parts[:len(ptypes)])
        tail = "_".join(parts[len(ptypes):])
        return head + ":" * len(ptypes) + (("_" + tail) if tail else "")
    return name + ":" * len(ptypes)


def objc_decl(selector, ptypes, ret):
    """用符号表的真实 selector（带冒号）生成 ObjC 方法声明。"""
    rmap = {"ID": "id", "bool": "BOOL", "undefined8": "id", "long_long": "long long",
            "long": "long", "int": "int", "double": "double", "float": "float", "char": "char"}
    rettype = rmap.get(ret, "id")
    if ":" not in selector:
        return f"- ({rettype}){selector}"
    parts = selector.rstrip(":").split(":")
    if len(parts) != len(ptypes):
        # 参数数不一致时按 selector 段数补齐，用 id 占位
        ptypes = ["id"] * len(parts)
    # 规范化 Ghidra 类型名
    norm = {"ID": "id", "bool": "BOOL", "undefined8": "id", "long_long": "long long",
            "long": "long", "int": "int", "double": "double", "float": "float", "char": "char"}
    ptypes = [norm.get(t, t) for t in ptypes]
    # 类型带指针/结构体无法直译时用 id
    ptypes = [t if t in norm.values() else "id" for t in ptypes]
    # ObjC selector 格式: key1:(T)a0 key2:(T)a1
    decl = ""
    for i, part in enumerate(parts):
        decl += f"{part}:({ptypes[i]})a{i} "
    return f"- ({rettype}){decl.strip()}"


def method_body_l2(text, ivars):
    """把伪代码的 ivar 偏移访问替换为属性名，保留控制流。"""
    lines = text.splitlines()
    out = []
    for l in lines:
        s = l
        # 替换 ivar 读
        def repl_get(m):
            off = int(m.group(2), 0)
            if off in ivars:
                return f"_{ivars[off][0]}"
            return m.group(0)
        s = re.sub(r"\*\(([A-Za-z_][A-Za-z0-9_ ]*)\s*\*\)\(param_1 \+ (0x[0-9a-fA-F]+|\d+)\)", repl_get, s)
        # 替换 self -> self，param_1 -> self
        s = s.replace("param_1", "self")
        # 去掉 Ghidra 警告注释行（保留主体）
        out.append(s)
    return "\n".join(out)


def main():
    info, real = load_method_info()
    ivars = build_ivar_map()
    files = sorted(DECOMP.glob("*.c"))
    OUT.mkdir(parents=True, exist_ok=True)

    l1, l2, l3, manual, skipped = [], [], [], [], []

    # 符号表 ivar 清单（供头文件与静态变量过滤共用）
    symdata = json.loads(SYMDATA.read_text(encoding="utf-8"))
    ivar_syms = {}
    for s in symdata["slices"][0]["symbols"]:
        nm = s["name"] or ""
        if "_OBJC_IVAR_$_AntForestManager." in nm:
            ivar_syms[nm.rsplit(".", 1)[-1].lstrip("_")] = True

    parts = []
    for p in files:
        text = p.read_text(encoding="utf-8", errors="ignore")
        sig = parse_signature(text)
        if not sig:
            skipped.append(p.stem)
            continue
        ret, name, ptypes = sig
        # 从符号表反查真实 selector（带冒号）；Ghidra 把冒号变下划线
        addr_raw = info.get(name, 0)
        selector = real.get(name, infer_selector(name, ptypes))
        if isinstance(addr_raw, str):
            addr = int(addr_raw, 0) if addr_raw.startswith("0x") else int(addr_raw)
        else:
            addr = int(addr_raw)
        lines = effective_lines(text)
        nlines = len(lines)

        ov = OVERRIDES.get(name)
        if ov:
            decl, impl = ov
            body = decl + " {\n" + impl + "\n}"
            level = "M-人工逐句"
            manual.append(name)
        else:
            t1 = translate_l1(text, ivars) or translate_simple_branch(text)
            if t1:
                body = t1
                level = "L1-精确"
                l1.append(name)
            elif nlines <= 60:
                body_lines = method_body_l2(text, ivars)
                body = objc_decl(selector, ptypes, ret) + " {\n"
                body += "    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认\n"
                body += "    // 原始伪代码:\n"
                for l in body_lines.splitlines():
                    if l.strip() and not l.strip().startswith("/* Function Stack"):
                        body += "    // " + l + "\n"
                body += "    // TODO: 翻译成 ObjC 语句（证据: " + str(p.relative_to(ROOT)) + "）\n}"
                level = "L2-结构"
                l2.append(name)
            else:
                body = objc_decl(selector, ptypes, ret) + " {\n"
                body += f"    // L3 引用：{nlines} 行伪代码，需人工逐句翻译\n"
                body += f"    // 完整伪代码见: {p.relative_to(ROOT)}\n"
                body += "    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）\n}"
                level = "L3-引用"
                l3.append(name)

        parts.append((name, level, addr, p, body))

    # 收集文件级全局静态变量（伪代码里出现的 _xxx，排除 ivar/系统符号）
    ivar_names = set(ivar_syms) if 'ivar_syms' in dir() else set()
    global_statics = collections.Counter()
    sys_prefix = ("_objc_", "_OBJC_", "_dispatch", "_NS", "_UI", "_arc4random", "_memset",
                  "_class_", "_sel_", "_protocol_", "_pthread", "_CF", "_GCD", "_block_descriptor",
                  "_AntForestManager_", "___")
    for pf in files:
        tt = pf.read_text(encoding="utf-8", errors="ignore")
        for mm in re.finditer(r"\b(_[A-Za-z][A-Za-z0-9_]{4,})\b", tt):
            nm = mm.group(1)
            if nm.startswith(sys_prefix) or nm.lstrip("_") in ivar_names:
                continue
            global_statics[nm] += 1
    # 只保留出现 >=3 次、且不与已知方法名同名的状态变量
    method_names = set(parts_name for parts_name, *_ in parts)
    # 排除 C 函数符号（符号表里 N_SECT 且带下划线前缀的独立函数）
    cfuncs = set()
    for s in symdata["slices"][0]["symbols"]:
        nm = s["name"] or ""
        if nm.startswith("_") and s["type"] in ("SECT", "UND"):
            cfuncs.add(nm)
    statics = [n for n, c in global_statics.items()
               if c >= 3 and n.lstrip("_") not in method_names and n not in cfuncs
               and not n.endswith(("_onceToken", "__onceToken"))]

    hdr = ["// AntForestManager 还原实现 — 从 dylib 反编译 + GR 语义生成",
           "// 许可证: GPLv3（GR 上游要求，用户已确认接受）",
           "// 严格证据分层: M=人工逐句 / L1=精确 ivar 读写 / L2=结构翻译待语义确认 / L3=仅签名+伪代码引用",
           "",
           "#import \"AntForestManager.h\"",
           "",
           "// 文件级静态状态（名字来自反编译；类型由使用方式推断，均标 TODO）"]
    typed_statics = {
        "_sBackgroundPulseTimer": "static dispatch_source_t _sBackgroundPulseTimer = nil;  // 来自 block_invoke 证据",
    }
    for sn in sorted(set(statics) | set(typed_statics)):
        if sn in typed_statics:
            hdr.append(typed_statics[sn])
        else:
            hdr.append(f"static id {sn} = nil;  // TODO: 类型待确认")
    hdr += ["", "@implementation AntForestManager", ""]
    for name, level, addr, p, body in parts:
        hdr.append(f"#pragma mark - {level} | {name} | 0x{addr:x}")
        hdr.append(f"// 证据: {p.relative_to(ROOT)}")
        hdr.append(body)
        hdr.append("")
    hdr.append("@end")
    (OUT / "AntForestManager.m").write_text("\n".join(hdr) + "\n", encoding="utf-8")

    # 生成与实现严格自洽的头文件（Ghidra 名 → 真实 selector）
    # ivar 类型来自反编译偏移读取
    offset_to_type = {}
    for off, (iname, itype, _) in ivars.items():
        offset_to_type[iname] = itype

    ihdr = ["// AntForestManager 还原头文件 — 与 AntForestManager.m 实现严格一致",
            "// 许可证: GPLv3。方法签名来自 dylib 符号表，参数类型来自 Ghidra 推测。",
            "#import <Foundation/Foundation.h>",
            "@interface AntForestManager : NSObject {",
            "    // ivar 名与 81 个 _OBJC_IVAR_$_ 符号一致；类型由反编译偏移读取推断"]
    for iname in sorted(ivar_syms):
        itype = offset_to_type.get(iname, "id")
        ihdr.append(f"    {itype} _{iname};")
    ihdr += ["}", ""]
    for name, level, addr, p, body in parts:
        # 从 body 第一行取方法声明
        first = body.splitlines()[0]
        if first.startswith("- ("):
            decl = first.rstrip()
            if decl.endswith("{"):
                decl = decl[:-1].rstrip()
            ihdr.append(decl + ";")
    ihdr.append("@end")
    # 内部调用声明：从全部伪代码中提取 xxx(param_1...) 形式的 self 调用
    internal = set()
    for p in files:
        t = p.read_text(encoding="utf-8", errors="ignore")
        for m in re.finditer(r"\b([A-Za-z_][A-Za-z0-9_]*)\(param_1(?:,[^)]*)?\)", t):
            internal.add(m.group(1))
    known = set(ivar_syms) | {pp[0] for pp in parts}
    internal -= known
    if internal:
        ihdr += ["", "@interface AntForestManager (RecoveryInternal)"]
        for m in sorted(internal):
            ihdr.append(f"- (id){m};  // 内部调用，签名未从静态证据恢复")
        ihdr.append("@end")
    (OUT / "AntForestManager.h").write_text("\n".join(ihdr) + "\n", encoding="utf-8")

    # 关联每个方法的 block_invoke 证据
    block_by_method = {}
    for cf in (ROOT / "capture/decompiled-arm64/c-functions").glob("*.c"):
        nm = cf.name
        mm = re.search(r"AntForestManager_([A-Za-z0-9_]+?)]_block_invoke", nm)
        if mm:
            key = mm.group(1)
            block_by_method.setdefault(key, []).append(str(cf.relative_to(ROOT)))

    report = {
        "total": len(parts),
        "M_manual": len(manual),
        "L1_exact": len(l1),
        "L2_structural": len(l2),
        "L3_reference": len(l3),
        "manual_methods": manual,
        "skipped": skipped,
        "ivar_map": {hex(k): {"name": v[0], "type": v[1]} for k, v in sorted(ivars.items())},
        "block_invoke_by_method": block_by_method,
        "block_invoke_total": sum(len(v) for v in block_by_method.values()),
        "methods": {name: {"level": level, "address": hex(addr), "decomp": str(p.relative_to(ROOT)),
                           "block_invoke": block_by_method.get(name.rstrip("_"), [])}
                    for name, level, addr, p, body in parts},
    }
    (OUT / "recovery-report.json").write_text(json.dumps(report, ensure_ascii=False, indent=2), encoding="utf-8")
    print(f"生成: {OUT / 'AntForestManager.m'}")
    print(f"总计 {len(parts)} 方法: M 人工 {len(manual)} / L1 精确 {len(l1)} / L2 结构 {len(l2)} / L3 引用 {len(l3)} / 跳过 {len(skipped)}")
    print(f"Ivar 映射: {len(ivars)} 个")


if __name__ == "__main__":
    main()
