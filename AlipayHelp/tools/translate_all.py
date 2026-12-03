"""Rebuild all v3.3.28 Objective-C classes into compilable sources.

Strategy
--------
* 18 real classes are recovered from `capture/decompile-targets.json`
  (which carries exact `-[Class selector]` / `+[Class selector]` strings).
* 12 classes already exist in the AntForestTrollFools-main skeleton.  For
  these we do NOT create a second @implementation (duplicate symbols).  We
  copy the original source and inject only the *new* selectors before the
  matching @end -> `<name>V3328Merged.m`, placed next to the original so
  relative #imports keep working.
* 6 classes are genuinely new.  We emit a full @interface (with ivars
  inferred from _cxx_destruct offsets) + @implementation into
  `rebuild/RecoveredV3328/classes/`.
* Every method keeps its verbatim Ghidra pseudocode as a comment, its
  address, and its evidence path.  Simple getter/setter pseudocode is
  promoted to a real L1 implementation; the rest are honest structural
  stubs (compilable, not behaviour-equivalent).

This is deliberately conservative: the goal is full *symbol coverage* that
compiles, while the evidence ledger states exactly what is still a stub.
"""
import json
import re
from collections import defaultdict
from pathlib import Path

CASE = Path(__file__).resolve().parents[1]
REBUILD = CASE / "rebuild"
DECOMP = CASE / "capture" / "decompiled-arm64"
TARGETS = CASE / "capture" / "decompile-targets.json"
OUTDIR = REBUILD / "RecoveredV3328"
CLASSDIR = OUTDIR / "classes"
MERGED_DIR = OUTDIR / "merged"          # only a manifest lives here; merged .m sit beside originals
MANIFEST = OUTDIR / "manifest-objc.json"

# skeleton source files that define classes (path relative to rebuild/)
SKELETON_SOURCES = [
    Path("PortEntry.m"),
    Path("antforest/StepSimulator.m"),
    Path("antforest/DebugTool/Tool.m"),
    Path("antforest/DebugTool/UIView+Toast.m"),
]

# Ghidra pseudo class dirs -> real class name in the symbol table
PSEUDO_TO_REAL = {
    "UIView_Toast_": "UIView(Toast)",
    "UIView_Toast__clearToastQueue": "UIView(Toast)",
    "UIView_Toast__cs_activeToasts": "UIView(Toast)",
    "UIView_Toast__cs_toastQueue": "UIView(Toast)",
    "UIView_Toast__hideAllToasts": "UIView(Toast)",
    "UIView_Toast__hideToast": "UIView(Toast)",
    "UIView_Toast__hideToastActivity": "UIView(Toast)",
}
REAL_TO_PSEUDO = defaultdict(list)
for _p, _r in PSEUDO_TO_REAL.items():
    REAL_TO_PSEUDO[_r].append(_p)

SKIP_SELECTORS = {"_cxx_destruct", ".cxx_destruct", "dealloc"}

# ---------------------------------------------------------------- helpers

def full_selector(line: str):
    """Extract complete selector from an ObjC method declaration line."""
    m = re.match(r"^\s*[-+]\s*\([^)]*\)(.*)$", line)
    if not m:
        return None
    rest = m.group(1)
    parts = re.findall(r"([A-Za-z_][A-Za-z0-9_]*)\s*:\s*\([^)]*\)", rest)
    if parts:
        return ":".join(parts) + ":"
    m2 = re.match(r"\s*([A-Za-z_][A-Za-z0-9_]*)\b", rest)
    return m2.group(1) if m2 else None


# UIKit/UIViewController methods whose real return type is known.  Using `id`
# for these produces conflicting-return-type diagnostics against the SDK.
KNOWN_VOID = {
    "viewDidLoad", "viewWillAppear:", "viewDidAppear:", "viewWillDisappear:",
    "viewDidDisappear:", "viewWillLayoutSubviews", "viewDidLayoutSubviews",
    "didReceiveMemoryWarning", "awakeFromNib", "dealloc", "viewDidUnload",
    "touchesBegan:withEvent:", "touchesMoved:withEvent:", "touchesEnded:withEvent:",
}
KNOWN_INTEGER = {
    "tableView:numberOfRowsInSection:", "numberOfSectionsInTableView:",
    "tableView:numberOfRowsInSection:", "collectionView:numberOfItemsInSection:",
}


def return_kind(selector: str) -> str:
    if selector in KNOWN_VOID:
        return "void"
    if selector in KNOWN_INTEGER:
        return "NSInteger"
    # single-argument ObjC property setters return void
    if (selector.startswith("set") and selector.count(":") == 1
            and len(selector) > 4 and selector[3].isupper()):
        return "void"
    return "id"


def decl_for(selector: str, is_class: bool):
    """Build a compilable ObjC method declaration with (id) placeholders."""
    sign = "+" if is_class else "-"
    ret = return_kind(selector)
    if ":" not in selector:
        return f"{sign} ({ret}){selector}"
    parts = selector.rstrip(":").split(":")
    segs = [f"{p}:(id)a{i}" for i, p in enumerate(parts)]
    return f"{sign} ({ret}){' '.join(segs)}"


def selector_to_filename(selector: str) -> str:
    return selector.replace(":", "_")


def pseudocode_for(pseudo_dir: str, selector: str):
    candidates = [
        DECOMP / "objc-methods" / pseudo_dir / (selector_to_filename(selector) + ".c"),
        DECOMP / "objc-methods" / pseudo_dir / (selector + ".c"),
    ]
    for p in candidates:
        if p.exists():
            return p.read_text(encoding="utf-8", errors="ignore"), p
    return None, None


def comment_block(text: str, limit: int | None = None) -> str:
    lines = [l.rstrip() for l in text.splitlines()]
    if limit and len(lines) > limit:
        lines = lines[:limit] + [f"... ({len(lines) - limit} more lines in evidence file)"]
    return "\n".join("// " + l if l else "//" for l in lines)


def infer_ivars(destruct_text: str | None, texts: list[str]) -> dict:
    """Return {symbolic_offset: ivar_name}.

    _cxx_destruct normally names the real ivars via the
    _OBJC_IVAR_$_Class.ivar symbols, e.g. `param_1 + (long)_logs`.  Classes
    without those symbols fall back to numeric offsets.
    """
    ivars = {}
    if destruct_text:
        for m in re.finditer(r"param_1\s*\+\s*\(long\)(_[A-Za-z][A-Za-z0-9_]*)", destruct_text):
            ivars[m.group(1)] = m.group(1)
    for t in texts:
        for m in re.finditer(r"param_1\s*\+\s*(0x[0-9a-fA-F]+)", t):
            off = m.group(1).lower()
            ivars.setdefault(off, "_iv_" + off)
    return ivars


def l1_ivar_ref(pseudocode: str, ivars: dict):
    """Resolve the ivar touched by a trivial getter/setter pseudocode line."""
    m = re.search(r"param_1\s*\+\s*\(long\)(_[A-Za-z][A-Za-z0-9_]*)", pseudocode)
    if m:
        name = m.group(1)
        ivars.setdefault(name, name)
        return name
    m = re.search(r"param_1\s*\+\s*(0x[0-9a-fA-F]+)", pseudocode)
    if m:
        off = m.group(1).lower()
        ivars.setdefault(off, "_iv_" + off)
        return ivars[off]
    return None


def try_l1(pseudocode: str, selector: str, ivars: dict):
    """Promote a trivial getter/setter into a real implementation.

    Ghidra emits nested parentheses for named ivars, e.g.
        return *(ID *)(param_1 + (long)_logs);
        *(ID *)(param_1 + (long)_logs) = param_3;
    so we match on statement shape rather than a single rigid regex.
    """
    if not pseudocode:
        return None
    lines = [l.strip() for l in pseudocode.splitlines()
             if l.strip() and not l.strip().startswith("/*") and not l.strip().startswith("//")]
    if len(lines) > 24:
        return None
    stmts = [l for l in lines if "param_1" in l and ("return" in l or "= param_3" in l)]
    for stmt in stmts:
        ref = l1_ivar_ref(stmt, ivars)
        if not ref:
            continue
        if "return" in stmt and not selector.endswith(":") and return_kind(selector) == "id":
            return f"return {ref};"
        if "= param_3" in stmt and selector.endswith(":") and return_kind(selector) == "void":
            return f"{ref} = a0;"
    return None


def make_method(cls: str, selector: str, is_class: bool, addr: str,
                pseudocode: str | None, evidence: str | None, ivars: dict,
                allow_promotion: bool = True):
    decl = decl_for(selector, is_class)
    arg_names = [f"a{i}" for i in range(selector.count(":"))]
    unused = "\n".join(f"    (void){a};" for a in arg_names)
    if unused:
        unused += "\n"
    layer = "L3"
    if pseudocode:
        n = len([l for l in pseudocode.splitlines() if l.strip()])
        layer = "L1" if n <= 12 else ("L2" if n <= 80 else "L3")
    ev = evidence or "(no pseudocode)"
    body = f"""{decl} {{
    // AFP33 {layer} | addr {addr} | {cls} {'-' if not is_class else '+'}[{selector}]
    // evidence: {ev}
"""
    if pseudocode:
        body += "    // ---- Ghidra pseudocode (verbatim) ----\n"
        body += "\n".join("    " + l for l in comment_block(pseudocode).splitlines()) + "\n"
        body += "    // ---- end pseudocode ----\n"
    l1 = try_l1(pseudocode or "", selector, ivars) if allow_promotion else None
    if l1:
        body += f"    // L1-exact: promoted to a real ivar access from pseudocode\n    {l1}\n"
        promoted = True
    else:
        ret = return_kind(selector)
        tail = "    return nil;\n" if ret == "id" else ("    return 0;\n" if ret == "NSInteger" else "")
        body += f"{unused}    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。\n{tail}"
        promoted = False
    body += "}\n"
    return body, layer, promoted


# ---------------------------------------------------------------- parse targets

targets = json.loads(TARGETS.read_text(encoding="utf-8"))["targets"]
objc_targets = []
for t in targets:
    if t.get("kind") != "objc":
        continue
    m = re.match(r"^([-+])\[([^\s\]]+)\s+(.+)\]$", t["name"])
    if not m:
        continue
    objc_targets.append({
        "scope": "+" if m.group(1) == "+" else "-",
        "class": m.group(2),
        "selector": m.group(3),
        "address": t["address"],
    })

by_class = defaultdict(list)
for t in objc_targets:
    by_class[t["class"]].append(t)

# ---------------------------------------------------------------- skeleton parse

def property_selectors(line: str):
    """Derive getter + setter selectors from an @property declaration."""
    m = re.match(r"^\s*@property\b", line)
    if not m:
        return set()
    pm = re.search(r"\*\s*([A-Za-z_][A-Za-z0-9_]*)\s*;", line)
    if not pm:
        pm = re.search(r"([A-Za-z_][A-Za-z0-9_]*)\s*;", line)
    if not pm:
        return set()
    name = pm.group(1)
    setter = "set" + name[0].upper() + name[1:] + ":"
    return {name, setter}


def collect_class_property_selectors():
    """Map class name -> property-derived selectors.

    Only properties declared inside that class's own @interface are relevant:
    implementing one of them by hand suppresses auto-synthesis and breaks
    the skeleton's `_enabled` / `_maxWidthPercentage` ivars.  Scanning all
    headers globally would over-skip unrelated system classes.
    """
    result = defaultdict(set)
    for p in REBUILD.rglob("*"):
        if p.suffix not in {".h", ".m", ".mm"}:
            continue
        if "RecoveredV3328" in p.parts or "V3328Merged" in p.name:
            continue
        current = None
        for line in p.read_text(encoding="utf-8", errors="ignore").splitlines():
            m = re.match(r"^@interface\s+([A-Za-z_][A-Za-z0-9_]*)", line)
            if m:
                current = m.group(1)
                continue
            if re.match(r"^@end\b", line):
                current = None
                continue
            if current:
                result[current] |= property_selectors(line)
    return result


def parse_skeleton(path: Path):
    lines = path.read_text(encoding="utf-8", errors="ignore").splitlines()
    impls = []
    current = None
    start = 0
    for i, line in enumerate(lines):
        m = re.match(r"^@implementation\s+([A-Za-z_][A-Za-z0-9_]*(?:\s*\([^)]*\))?)", line)
        if m:
            current = re.sub(r"\s*\(([^)]*)\)", r"(\1)", m.group(1))
            start = i
            continue
        if current and re.match(r"^@end\b", line):
            sels = set()
            for sub in lines[start + 1:i]:
                s = full_selector(sub)
                if s:
                    sels.add(s)
            impls.append({"class": current, "start": start, "end": i, "selectors": sels})
            current = None
    return lines, impls


skeleton_by_class = {}
for rel in SKELETON_SOURCES:
    p = REBUILD / rel
    if not p.exists():
        continue
    lines, impls = parse_skeleton(p)
    for impl in impls:
        skeleton_by_class[impl["class"]] = {"path": rel, "lines": lines, "impl": impl}

CLASS_PROPERTIES = collect_class_property_selectors()
# Remove stale merged files from previous runs so no broken copy survives.
for stale in REBUILD.rglob("*V3328Merged.m"):
    if stale.name != "AntForestManagerV3328Merged.m":
        stale.unlink()
print("skeleton implementations:", {k: len(v["impl"]["selectors"]) for k, v in skeleton_by_class.items()})
print("classes with protected properties:", {k: len(v) for k, v in CLASS_PROPERTIES.items() if k in skeleton_by_class})

# Manager is handled by AntForestManagerV3328Merged.m, exclude it here.
by_class.pop("AntForestManager", None)

# ---------------------------------------------------------------- build outputs

CLASSDIR.mkdir(parents=True, exist_ok=True)
MERGED_DIR.mkdir(parents=True, exist_ok=True)

manifest = {
    "source": "capture/decompile-targets.json + capture/decompiled-arm64/objc-methods/",
    "license": "GPLv3 (Sesame-GR fusion)",
    "note": "Full symbol coverage; stubs are structural, not behaviour-equivalent.",
    "classes": {},
    "totals": {},
}
tot_new = tot_skip = tot_l1 = tot_l2 = tot_l3 = tot_promoted = 0

# --- A. classes already in skeleton: inject new selectors into a merged copy
injections = defaultdict(list)   # rel path -> list of (end_line, text)
for cls, items in sorted(by_class.items()):
    if cls not in skeleton_by_class:
        continue
    sk = skeleton_by_class[cls]
    existing = set(sk["impl"]["selectors"]) | CLASS_PROPERTIES.get(cls, set())
    pseudo_dirs = REAL_TO_PSEUDO.get(cls, [cls])
    generated = []
    for t in items:
        sel = t["selector"]
        if sel in existing or sel in SKIP_SELECTORS or "block_invoke" in sel:
            tot_skip += 1
            continue
        pc, ev = None, None
        for pd in pseudo_dirs:
            pc, ev = pseudocode_for(pd, sel)
            if pc:
                break
        text, layer, promoted = make_method(cls, sel, t["scope"] == "+", t["address"], pc,
                                            str(ev.relative_to(CASE)).replace("\\", "/") if ev else None, {},
                                            allow_promotion=False)
        generated.append(text)
        tot_new += 1
        tot_l1 += layer == "L1"
        tot_l2 += layer == "L2"
        tot_l3 += layer == "L3"
        tot_promoted += promoted
    if generated:
        injections[sk["path"]].append((sk["impl"]["end"], "\n// ===== AFP33 v3.3.28-ci restored selectors =====\n" + "\n".join(generated)))
    manifest["classes"][cls] = {
        "kind": "merged-into-skeleton",
        "skeleton_source": str(sk["path"]).replace("\\", "/"),
        "total_targets": len(items),
        "skeleton_selectors": len(existing),
        "generated": len(generated),
        "skipped": len(items) - len(generated),
    }

merged_paths = {}
for rel, ins in injections.items():
    src = REBUILD / rel
    lines = src.read_text(encoding="utf-8", errors="ignore").splitlines()
    for end, text in sorted(ins, key=lambda x: -x[0]):
        lines.insert(end, text)
    out = src.with_name(src.stem + "V3328Merged.m")
    out.write_text("\n".join(lines) + "\n", encoding="utf-8")
    merged_paths[str(rel).replace("\\", "/")] = str(out.relative_to(REBUILD)).replace("\\", "/")
    print(f"merged  {out.relative_to(REBUILD)}  (+{sum(len(x[1].splitlines()) for x in ins)} lines)")

# --- B. genuinely new classes: full interface + implementation
for cls, items in sorted(by_class.items()):
    if cls in skeleton_by_class:
        continue
    pseudo_dirs = REAL_TO_PSEUDO.get(cls, [cls])
    texts = []
    destruct_text = None
    for pd in pseudo_dirs:
        d, _ = pseudocode_for(pd, "_cxx_destruct")
        if d:
            destruct_text = d
            break
    for t in items:
        for pd in pseudo_dirs:
            pc, _ = pseudocode_for(pd, t["selector"])
            if pc:
                texts.append(pc)
                break
    ivars = infer_ivars(destruct_text, texts)
    superclass = "UIViewController" if cls.endswith("Panel") else "NSObject"
    m_lines = [
        "// AFP33 v3.3.28-ci recovered implementation (GPLv3)",
        f"// {len(items)} selectors recovered; stubs are structural placeholders.",
        f"#import \"{cls}.h\"",
        "",
        f"@implementation {cls}",
        "",
    ]
    gen = 0
    for t in items:
        sel = t["selector"]
        if sel in SKIP_SELECTORS or "block_invoke" in sel:
            tot_skip += 1
            continue
        pc, ev = None, None
        for pd in pseudo_dirs:
            pc, ev = pseudocode_for(pd, sel)
            if pc:
                break
        text, layer, promoted = make_method(cls, sel, t["scope"] == "+", t["address"], pc,
                                            str(ev.relative_to(CASE)).replace("\\", "/") if ev else None, ivars)
        m_lines.append(text)
        gen += 1
        tot_new += 1
        tot_l1 += layer == "L1"
        tot_l2 += layer == "L2"
        tot_l3 += layer == "L3"
        tot_promoted += promoted
    m_lines += ["@end", ""]
    (CLASSDIR / f"{cls}.m").write_text("\n".join(m_lines), encoding="utf-8")

    # Write the header AFTER method generation: L1 promotion may have added
    # ivars discovered only inside getter/setter pseudocode.
    h_lines = [
        "// AFP33 v3.3.28-ci recovered class (GPLv3)",
        "// ivar names come from _OBJC_IVAR_$_ symbols in _cxx_destruct (high confidence).",
        "#import <Foundation/Foundation.h>",
        "#import <UIKit/UIKit.h>",
        "",
        f"@interface {cls} : {superclass} {{",
    ]
    for off, name in ivars.items():
        h_lines.append(f"    id {name};  // {off}")
    h_lines.append("}")
    for t in items:
        sel = t["selector"]
        if sel in SKIP_SELECTORS or "block_invoke" in sel:
            continue
        h_lines.append(decl_for(sel, t["scope"] == "+") + ";")
    h_lines += ["@end", ""]
    (CLASSDIR / f"{cls}.h").write_text("\n".join(h_lines), encoding="utf-8")
    manifest["classes"][cls] = {
        "kind": "new-class",
        "superclass": superclass,
        "inferred_ivars": len(ivars),
        "total_targets": len(items),
        "generated": gen,
    }
    print(f"new     {cls}.m  ({gen} methods, {len(ivars)} ivars)")

manifest["totals"] = {
    "objc_targets_total": len(objc_targets),
    "manager_handled_separately": 332,
    "methods_generated": tot_new,
    "methods_skipped": tot_skip,
    "L1_structural": tot_l1, "L2_structural": tot_l2, "L3_structural": tot_l3,
    "L1_promoted_real_implementation": tot_promoted,
    "new_classes": sum(1 for c in manifest["classes"].values() if c["kind"] == "new-class"),
    "merged_skeleton_classes": sum(1 for c in manifest["classes"].values() if c["kind"] == "merged-into-skeleton"),
}
manifest["merged_files"] = merged_paths
MANIFEST.write_text(json.dumps(manifest, indent=2, ensure_ascii=False), encoding="utf-8")
print("\n", json.dumps(manifest["totals"], indent=2, ensure_ascii=False))
