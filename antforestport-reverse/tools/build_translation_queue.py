"""Build an executable work queue for the remaining behaviour translation.

The full-recovery build gives symbol-complete, compilable sources.  What is
still missing is *behaviour*: methods whose body is a structural stub.  This
script enumerates them, measures their pseudocode size, and sorts short ones
first so the next session can translate in cheap-to-expensive order.
"""
import json
import re
from pathlib import Path

CASE = Path(__file__).resolve().parents[1]
REPORT = CASE / "rebuild" / "ManagerRestored" / "recovery-report.json"
CLASSDIR = CASE / "rebuild" / "RecoveredV3328" / "classes"
OUT_MD = CASE / "rebuild" / "RecoveredV3328" / "TRANSLATION-QUEUE.md"
OUT_JSON = CASE / "rebuild" / "RecoveredV3328" / "translation-queue.json"

rows = []

# --- Manager L2 / L3
report = json.loads(REPORT.read_text(encoding="utf-8"))["methods"]
for sel, info in report.items():
    if not info["level"].startswith(("L2", "L3")):
        continue
    p = CASE / info["decomp"]
    n = len(p.read_text(encoding="utf-8", errors="ignore").splitlines()) if p.exists() else 0
    rows.append({
        "class": "AntForestManager",
        "selector": sel,
        "level": info["level"],
        "address": info["address"],
        "evidence": info["decomp"].replace("\\", "/"),
        "pseudocode_lines": n,
        "target": "rebuild/antforest/AntForestManagerV3328Merged.m",
    })

# --- new classes: methods with a structural-stub TODO
for m in sorted(CLASSDIR.glob("*.m")):
    text = m.read_text(encoding="utf-8", errors="ignore")
    for block in re.split(r"\n(?=[-+]\s*\()", text):
        if "TODO: 行为未还原" not in block:
            continue
        first = block.splitlines()[0]
        addr = re.search(r"addr (0x[0-9a-fA-F]+)", block)
        ev = re.search(r"evidence: (\S+)", block)
        sel = re.match(r"^\s*[-+]\s*\([^)]*\)\s*(.*?)\s*\{", first)
        rows.append({
            "class": m.stem,
            "selector": sel.group(1) if sel else first.strip(),
            "level": "structural-stub",
            "address": addr.group(1) if addr else "-",
            "evidence": ev.group(1) if ev else "-",
            "pseudocode_lines": sum(1 for l in block.splitlines() if l.strip().startswith("//")),
            "target": str(m.relative_to(CASE / "rebuild")).replace("\\", "/"),
        })

rows.sort(key=lambda r: (r["pseudocode_lines"], r["class"], r["selector"]))
buckets = {"<=20 lines": 0, "21-80": 0, "81-200": 0, ">200": 0}
for r in rows:
    n = r["pseudocode_lines"]
    buckets["<=20 lines" if n <= 20 else "21-80" if n <= 80 else "81-200" if n <= 200 else ">200"] += 1

OUT_JSON.write_text(json.dumps({"total": len(rows), "buckets": buckets, "items": rows},
                              indent=2, ensure_ascii=False), encoding="utf-8")

lines = [
    "# 剩余行为翻译队列",
    "",
    f"共 **{len(rows)}** 个方法仍是结构占位（可编译但行为为空）。",
    "按伪代码规模升序排列，建议从短方法开始逐句翻译，每批完成后推送触发 GitHub Actions 验证。",
    "",
    "| 规模 | 数量 |",
    "|---|---:|",
]
for k, v in buckets.items():
    lines.append(f"| {k} | {v} |")
lines += [
    "",
    "## 翻译原则",
    "",
    "1. 打开 `evidence` 指向的 `.c` 伪代码，对照 `references/Sesame-GR/` 的 Java 实现确认 RPC/模块语义。",
    "2. 把 `objc_stub::foo(...)` / `Class::foo(...)` 还原为 `[obj foo:...]`；`param_1`→`self`、`param_2`→`_cmd`、其余为实参。",
    "3. 保持方法签名与 `target` 文件一致；替换掉 `// TODO: 行为未还原` 与 `return nil;` 占位。",
    "4. 每批 ≤10 个方法，改完 `cd rebuild && make`（或推送让 CI 编译），避免大批量引入不可诊断错误。",
    "",
    "## 队列（前 80 条）",
    "",
    "| # | 类 | selector | 层 | 地址 | 伪码行数 | 证据路径 |",
    "|---:|---|---|---|---|---:|---|",
]
for i, r in enumerate(rows[:80], 1):
    lines.append(f"| {i} | `{r['class']}` | `{r['selector']}` | {r['level']} | {r['address']} | "
                 f"{r['pseudocode_lines']} | `{r['evidence']}` |")
lines += [
    "",
    f"完整 {len(rows)} 条见 `translation-queue.json`。",
    "",
    "> 注意：`AntForestManager` 的 144 个 L1 精确方法、4 个 M 人工逐句方法、以及 5 个新类中"
    " 46 个由伪代码提升的 getter/setter 已经是真实实现，不在此队列内。",
]
OUT_MD.write_text("\n".join(lines) + "\n", encoding="utf-8")
print(f"queue: {len(rows)} methods, buckets={buckets}")
