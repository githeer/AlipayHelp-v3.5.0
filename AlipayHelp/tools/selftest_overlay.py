#!/usr/bin/env python3
"""Self-test for tools/portentry_overlay.py.

The guard is only worth having if --apply really heals a merge clobber.
This test works purely in memory (no files are written):

1. collapse每个 patch 的 new→old（模拟修复被合并冲掉），check 必须变红；
   随后 apply_text 必须补回、check 全绿、括号数与原文一致。
2. 删掉任一条不可补的必需字面量后，check 必须保持红（守卫不许猜）。
3. 整块（含锚点）被冲掉后，apply 无法恢复，check 必须保持红（应响亮失败）。
"""
from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
spec = importlib.util.spec_from_file_location(
    "portentry_overlay", ROOT / "tools" / "portentry_overlay.py"
)
po = importlib.util.module_from_spec(spec)
spec.loader.exec_module(po)

PLACEHOLDER = "@@WIPED_BY_MERGE@@"


def brace_delta(text: str) -> int:
    return text.count("{") - text.count("}")


def run_text(target: str, text: str) -> list[str]:
    bad: list[str] = []
    if po.check_text(text):
        bad.append("%s: baseline is already failing" % target)
        return bad

    for name, old, new in po.PATCHES:
        if new not in text:
            bad.append("%s/%s: patch block not present verbatim" % (target, name))
            continue
        broken = text.replace(new, old, 1)
        if not po.check_text(broken):
            bad.append("%s/%s: collapsing hunk did not turn guard red" % (target, name))
            continue
        healed, applied = po.apply_text(broken)
        if name not in applied:
            bad.append("%s/%s: apply_text did not report the patch" % (target, name))
        elif po.check_text(healed):
            bad.append("%s/%s: apply_text did not restore the guard" % (target, name))
        elif brace_delta(healed) != brace_delta(text):
            bad.append("%s/%s: restored text has a different brace balance" % (target, name))

    patch_text = "".join(new for _n, _o, new in po.PATCHES)
    victims = []
    for _name, (required, _forbidden) in po.CHECKS.items():
        for lit in required:
            if lit not in patch_text and lit not in victims:
                victims.append(lit)
    for lit in victims:
        broken = text.replace(lit, PLACEHOLDER)
        if not po.check_text(broken):
            bad.append("%s/literal %r: removing it did not turn guard red" % (target, lit))
            continue
        healed, _applied = po.apply_text(broken)
        if not po.check_text(healed):
            bad.append("%s/literal %r: apply guessed a non-patchable literal" % (target, lit))

    for name, _old, new in po.PATCHES:
        wiped = text.replace(new, PLACEHOLDER, 1)
        if not po.check_text(wiped):
            bad.append("%s/%s: wiping the whole hunk did not fail loudly" % (target, name))
    return bad


def main(argv=None) -> int:
    problems = []
    for target in po.TARGETS:
        path = po.REBUILD / target
        if not path.exists():
            problems.append("%s: missing file" % target)
            continue
        problems.extend(run_text(target, path.read_text(encoding="utf-8")))
    if problems:
        print("[RAIN-GUARD-SELFTEST] FAILED")
        for p in problems:
            print("  - " + p)
        return 1
    print("[RAIN-GUARD-SELFTEST] ok (%d patches x %d files)" % (len(po.PATCHES), len(po.TARGETS)))
    return 0


if __name__ == "__main__":
    sys.exit(main())
