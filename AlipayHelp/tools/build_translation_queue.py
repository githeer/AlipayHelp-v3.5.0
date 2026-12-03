"""Build an executable work queue for the remaining behaviour translation.

IMPORTANT: the queue is derived from the *actual built sources*, not from the
stale ManagerRestored/recovery-report.json.  When integrate_manager.py merged
the restored methods into the skeleton, the skeleton's real implementations won
over the structural stubs, so many methods listed by the old queue no longer
need translation.  This script scans the files that Makefile actually compiles,
finds method blocks that still carry a TODO, and sorts them short-first.
"""
import json
import re
from pathlib import Path

CASE = Path(__file__).resolve().parents[1]
REBUILD = CASE / "rebuild"
REPORT = REBUILD / "ManagerRestored" / "recovery-report.json"
CLASSDIR = REBUILD / "RecoveredV3328" / "classes"
OUT_MD = REBUILD / "RecoveredV3328" / "TRANSLATION-QUEUE.md"
OUT_JSON = REBUILD / "RecoveredV3328" / "translation-queue.json"

BUILD_M = [REBUILD / "antforest" / "AntForestManagerV3328Merged.m"] + sorted(CLASSDIR.glob("*.m"))

# Append one line per finished batch.  Kept here (not in the .md) so that
# re-running this generator never drops the progress record.
COMPLETED = [
    "- 第 1 批：Manager 15 个 `property(copy)` setter → 真实 ivar 赋值（`[a0 copy]`）。",
    "- 第 2 批：ExtModules 的 `init` / `shared` / `allModuleIds` / `blindTrigger` / `setBlindTrigger:`，",
    "  `GoddessSettingsPanel.goddessClose`、`TaskListPanel.close` → 逐句翻译；",
    "  补 `AntForestExtModules.h` 的 `BOOL _blindTrigger` (+0x8)；删除误生成的 `- (id)sharedLock` 占位。",
    "- 第 3 批（修正队列后的 10 个 ≤20 行短方法）：Goddess/Home 面板 `closeSelf`、`openSettings`、",
    "  `openTaskList`，四个 tableView 的 `numberOfSections` / `numberOfRows`，`ExtModules.resetAllCooldowns`",
    "  → 逐句翻译；补跨类 `#import`，`AntForestSettingsPanel` 用 `NSClassFromString` 解析（实现在 PortEntryV3328Merged.m）。",
    "- 第 4 批（21–80 行档前 10 项）：ExtModules `todayKey` / `resetCooldownForModule:` / `unregisterModule:`，",
    "  Manager `queryVitalityTaskListThrottled` / `dumpLogToFixedPath`，GoddessSettings 两个 tableView 方法，",
    "  HomePanel `copyLogs` / `statCaptionLabel:` → 逐句翻译；删除误生成的 `-getNumberRandom:`（二进制只有 `+` 类方法）；",
    "  常量从 __cfstring/__ustring 取证（@\"t\"、@\"items\"、@\"%i\"、@\"日志已复制到剪贴板\"），并按 UIKit 真实签名把 section 改为 NSInteger。",
    "- 修正 `translate_short_methods.py` 的删除项重放逻辑，`--all` 现在可幂等重放全部批次。",
    "- **第 5 批（用户「58 个全部攻，不分批了」）**：一次性清空剩余 58 个 TODO。",
    "  取证链：`dump_cfstrings.py`（2288 条 __cfstring / 1441 条 __cstring）、",
    "  `scan_const_refs.py`（逐方法解码 ADRP/ADD/LDR，按地址精确取常量，58/58 命中）、",
    "  `dump_const_arrays.py`（162 个 __objc_arrayobj 静态数组）、`dump_js_bodies.py`（9 个模块 JS 脚本体）。",
    "  产物见 `capture/method-constants.json`、`capture/const-arrays.json`、`capture/ext-js-bodies.json`。",
    "  共享静态数据由 `gen_support_header.py` 生成 `RecoveredV3328/classes/AFP33Support.h`",
    "  （35 个数组 + 9 模块元数据 + 9 段 JS + 任务五级清单 + 设置四分区 + wua 探测表 + 补充查询表）。",
    "  翻译保存在 `tools/remaining_bodies.py`（35 个非 Manager 方法）与",
    "  `tools/remaining_manager_bodies.py`（23 个 Manager 方法），由 `tools/apply_remaining.py` 幂等重放。",
    "  8 个作用域纠偏：`sharedInstance` / `isManorURL:` / `extractNameFromDictionary:` /",
    "  `extractUserIdFromDictionary:` / `isManorResponse:` 的误产 `-` 占位删除（骨架已有 `+` 实现）；",
    "  `noteRpcSent` / `afpDescribeProbe:` / `afpPickWuaFromProbe:` 删除 `-` 占位并重建为 `+` 类方法。",
    "  **队列 58 → 0；`verify.py` 12/12；`translate_short_methods.py --all` 与 `apply_remaining.py` 双重幂等。**",
    "  后续 macOS CI 又暴露两轮生成器语法/类型错误（`$k` 占位重复包引号、`id` 上的 Auto Layout",
    "  点语法、cast 接收者 + 裸属性名），已全部修在生成器里并加回归门禁；",
    "  模板改动后用 `python tools/apply_remaining.py --force` 重放，再跑一次无参数版确认 0 改动。",
    "  最终门禁 run 46839193232（commit 667969c）success，artifact 1,987,859 字节。",
]

# Constants decoded directly from capture/slice-arm64.dylib during batches 3/4.
# Kept here so the evidence survives a queue regeneration.
EVIDENCE_NOTES = [
    "- `__cfstring` 表条目为 32 字节：isa / flags / data(低 32 位为 vmaddr，高位为 chained-pointer 标志) / length。",
    "  中文字符串在 `__ustring`（UTF-16LE），英文在 `__cstring`（UTF-8）。",
    "- `cf_yyyy_MM_dd`=@\"yyyy-MM-dd\" (0x128c78)、`cf_t`=@\"t\" (0x128618)、`cf_items`=@\"items\" (0x128638)、",
    "  `cf__i`=@\"%i\" (0x12bb78)、`cf_newline_s_`=@\"\\n\" (0x127d38)、0x127d58=@\"日志已复制到剪贴板\"。",
    "- 0x126d98=@\"设置 · %@ %@\"；`__objc_arrayobj` 常量数组（isa/count/arraydata 指针）可取元素：",
    "  0x138de8 → `@[enableAutoCollect, enableAutoRain, enableAutoWater, enableAutoManor]`，",
    "  0x138e90 → `@[森林, 庄园, 农场, 全部]`。",
    "- `__TEXT,__const` 中的颜色 double：0xec270=0.66、0xec278=0.8、0xec280=0.02、0xec288=0.05、",
    "  0xec290=0.55、0xec298=0.44；立即数 0x403a…=26.0、0x4026…=11.0、0x3ff0…=1.0、0x3fe8…=0.75。",
    "- **第 5 批新增**：Ghidra 的 `cf_*` 短符号大量重名（`cf_s` 对应多处不同字符串），",
    "  不能按名字映射；`scan_const_refs.py` 直接解码方法机器码的 ADRP/ADD/LDR，按 `__cfstring`",
    "  vmaddr 精确还原，输出 `capture/method-constants.json`（每方法 `$k0..$kN` 即机器码引用顺序）。",
    "  `__cfstring.data` 是 dyld chained pointer，取低 32 位才是真实字符串地址；中文在 `__ustring` UTF-16LE。",
    "- `__objc_arrayobj` 布局：24 字节 header（isa / count / arraydata 指针），指针需 mask 高位标志。",
    "  0x139550 = 9 个扩展模块顺序；0x139478 = 4 组 `[operationType, requestData]` 补充查询；",
    "  0x1393d0 / 0x1393e8 / 0x139400 = wua 探测的 10 个类名 / 6 个 getter / 3 个工厂 SEL。",
    "- 共享空字符串 0x125598 是 nil-fallback 常量，不承载内容，取证时过滤。",
]


def selector_of(line):
    m = re.match(r"^\s*([-+])\s*\([^)]*\)\s*(.*?)\s*\{", line)
    if not m:
        return None
    sign, rest = m.group(1), m.group(2)
    parts = re.findall(r"([A-Za-z_][A-Za-z0-9_]*)\s*:\s*\([^)]*\)", rest)
    if parts:
        sel = ":".join(parts) + ":"
    else:
        m2 = re.match(r"\s*([A-Za-z_][A-Za-z0-9_]*)", rest)
        sel = m2.group(1) if m2 else rest.strip()
    return sign, sel


def method_span(lines, start):
    depth, seen = 0, False
    for i in range(start, len(lines)):
        code = re.sub(r"//.*$", "", lines[i])
        for ch in code:
            if ch == "{":
                depth += 1
                seen = True
            elif ch == "}":
                depth -= 1
        if seen and depth <= 0:
            return i
    return start


def method_blocks(path):
    lines = path.read_text(encoding="utf-8", errors="ignore").splitlines(keepends=True)
    out = []
    for i, line in enumerate(lines):
        parsed = selector_of(line)
        if not parsed:
            continue
        end = method_span(lines, i)
        out.append((parsed[0], parsed[1], "".join(lines[i:end + 1])))
    return out


def evidence_path(block):
    """Locate the pseudocode file referenced by a stub.

    Two stub families exist:
      * generated new classes -> `// evidence: capture/.../foo.c`
      * Manager L3 stubs     -> `// 完整伪代码见: capture\\...\\foo.c` (Windows separators)
    Without handling both, an 80..308-line decompilation was counted as 3 lines.
    """
    ev = re.search(r"(?:evidence:|证据:|完整伪代码见:|伪代码见:)\s*(\S+)", block)
    if not ev:
        return "-"
    rel = ev.group(1).replace("\\", "/").rstrip("）)")
    return rel if (CASE / rel).exists() else "-"


def pseudocode_lines(block):
    rel = evidence_path(block)
    if rel != "-":
        return len((CASE / rel).read_text(encoding="utf-8", errors="ignore").splitlines())
    return sum(1 for l in block.splitlines() if l.strip().startswith("//"))


# Only a `// TODO:` marker *at the start of a comment line* denotes a structural
# placeholder.  Skeleton implementations legitimately contain `@"TODO"` strings
# and prose comments like `// 3. 严禁将 TODO 或 INIT ...` / `// TODO, FINISHED`.
STUB_MARKER = re.compile(r"^\s*//\s*TODO[:：]", re.M)


rows = []
for f in BUILD_M:
    if not f.exists():
        continue
    cls = "AntForestManager" if "AntForestManager" in f.name else f.stem
    target = str(f.relative_to(REBUILD)).replace("\\", "/")
    for sign, sel, block in method_blocks(f):
        if not STUB_MARKER.search(block):
            continue
        addr = re.search(r"addr (0x[0-9a-fA-F]+)|\|\s*(0x[0-9a-fA-F]+)", block)
        evidence = evidence_path(block)
        rows.append({
            "class": cls,
            "sign": sign,
            "selector": sel,
            "address": (addr.group(1) or addr.group(2)) if addr else "-",
            "evidence": evidence,
            "pseudocode_lines": pseudocode_lines(block),
            "target": target,
        })

rows.sort(key=lambda r: (r["pseudocode_lines"], r["class"], r["selector"]))
buckets = {"<=20 lines": 0, "21-80": 0, "81-200": 0, ">200": 0}
for r in rows:
    n = r["pseudocode_lines"]
    buckets["<=20 lines" if n <= 20 else "21-80" if n <= 80 else "81-200" if n <= 200 else ">200"] += 1

# --- methods that the OLD queue listed but the skeleton already implements ---
covered = []
if REPORT.exists():
    report = json.loads(REPORT.read_text(encoding="utf-8"))["methods"]
    mgr_todo = {r["selector"] for r in rows if r["class"] == "AntForestManager"}

    def gh_to_objc(sel):
        # Ghidra C name -> ObjC selector: foo / foo_ / foo_bar_
        return ":".join(sel[:-1].split("_")) + ":" if sel.endswith("_") else sel

    for sel, info in report.items():
        if not info["level"].startswith(("L2", "L3")):
            continue
        objc = gh_to_objc(sel)
        if objc not in mgr_todo and sel not in mgr_todo:
            covered.append({"selector": sel, "objc": objc, "level": info["level"]})

OUT_JSON.write_text(json.dumps({
    "total": len(rows),
    "buckets": buckets,
    "covered_by_skeleton": covered,
    "covered_count": len(covered),
    "items": rows,
}, indent=2, ensure_ascii=False), encoding="utf-8")

lines = [
    "# 剩余行为翻译队列",
    "",
    f"共 **{len(rows)}** 个方法仍是结构占位（可编译但行为为空）。",
    "",
    "> 本队列由 `tools/build_translation_queue.py` 从 **Makefile 实际编译的 .m 文件** 扫描生成，",
    "> 不再使用过时的 `ManagerRestored/recovery-report.json`。合并时骨架的真实实现会覆盖结构占位，",
    f"> 因此有 **{len(covered)}** 个旧队列中的 L2/L3 项已由骨架覆盖、不再入队（详见 JSON 的 `covered_by_skeleton`）。",
    "",
    "| 规模 | 数量 |",
    "|---|---:|",
]
for k, v in buckets.items():
    lines.append(f"| {k} | {v} |")
lines += [
    "",
    "## 已完成批次",
    "",
    *COMPLETED,
    "- 第 1–4 批翻译集中在 `tools/translate_short_methods.py`（`--all` 重放）；",
    "  第 5 批 61 个条目集中在 `tools/remaining_bodies.py` + `tools/remaining_manager_bodies.py`",
    "  （`python tools/apply_remaining.py` 重放）。生成器重跑不会丢失任何成果。",
    "",
    "## 队列口径（2026-12-02 修正）",
    "",
    "- 只把「行首 `// TODO:` 标记」的方法视为结构占位；骨架里 `@\"TODO\"` 状态字符串和",
    "  `// 3. 严禁将 TODO ...` 之类说明性注释不再误收（此前 3 个已实现方法被误入队）。",
    "- 证据路径同时支持 `evidence:` 与 `完整伪代码见:`（含 Windows 反斜杠），伪码行数按真实文件统计；",
    "  此前 13 个 Manager L3 方法（80–308 行伪码）被误算成 3–7 行，现归入相应规模档。",
    "",
    "## 已取证常量（供后续批次复用）",
    "",
    *EVIDENCE_NOTES,
    "",
    "## 翻译原则",
    "",
    "1. 打开 `evidence` 指向的 `.c` 伪代码，对照 `references/Sesame-GR/` 的 Java 实现确认 RPC/模块语义。",
    "2. 把 `objc_stub::foo(...)` / `Class::foo(...)` 还原为 `[obj foo:...]`；`param_1`→`self`、`param_2`→`_cmd`、其余为实参。",
    "3. 保持方法签名与 `target` 文件一致；替换掉 `// TODO` 与 `return nil;` 占位。",
    "4. 生成器重跑后的恢复顺序：`python tools/translate_short_methods.py --all` →",
    "   `python tools/gen_support_header.py` → `python tools/apply_remaining.py` →",
    "   `python tools/verify.py` → `python tools/build_translation_queue.py`。",
    "5. 常量从 `capture/method-constants.json` / `capture/const-arrays.json` 取证，",
    "   不要按 Ghidra 的 `cf_*` 名字猜；提交后由 GitHub Actions（`macos-latest`）编译验证。",
    "",
    f"## 队列（全部 {len(rows)} 条）",
    "",
    "| # | 类 | 方法 | 地址 | 伪码行数 | 证据路径 |",
    "|---:|---|---|---|---:|---|",
]
for i, r in enumerate(rows[:80], 1):
    lines.append(f"| {i} | `{r['class']}` | `{r['sign']}{r['selector']}` | {r['address']} | "
                 f"{r['pseudocode_lines']} | `{r['evidence']}` |")
lines += [
    "",
    f"完整 {len(rows)} 条见 `translation-queue.json`。",
]
OUT_MD.write_text("\n".join(lines) + "\n", encoding="utf-8")
print(f"queue: {len(rows)} methods, buckets={buckets}, covered_by_skeleton={len(covered)}")
