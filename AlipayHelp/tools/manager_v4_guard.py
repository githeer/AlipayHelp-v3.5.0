"""Loud guard for the v4.0.12 additions that live in the restored Manager file.

`tools/apply_remaining.py` re-writes 26 method bodies inside
`rebuild/antforest/AntForestManagerV3328Merged.m`.  None of the v4 wiring below
lives inside those bodies today, but a future pipeline change (or a manual
rebase) could silently drop them.  This guard fails loudly instead.
"""
from __future__ import annotations

import io
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
MANAGER = ROOT / "rebuild" / "antforest" / "AntForestManagerV3328Merged.m"

CHECKS = [
    ("import", '#import "AFV4Modules.h"', 1),
    ("dispatch-wiring", "[[AFV4Modules shared] dispatchResponse:dict]", 1),
    ("ocean-skip-log", "不是支付宝好友，已拉黑跳过", 1),
    ("ocean-stop-log", "不是支付宝好友，已拉黑并停止本轮清理", 1),
    ("ocean-blacklist-key", 'oceanStrangerUids', 2),
    ("c-prototype-date", "NSString *getCurrentDateString(void);", 1),
    ("ocean-flag-read", "enableOceanCleanStrangers", 1),
]

# 同样的锚点必须在 v4.0.12 切片里真实存在（中文在 __ustring 是 UTF-16LE，ASCII 键是 8 位）。
BINARY_CHECKS = [
    ("不是支付宝好友", "utf-16-le"),
    ("已拉黑跳过", "utf-16-le"),
    ("已拉黑并停止本轮清理", "utf-16-le"),
    ("oceanStrangerUids", "ascii"),
    ("enableOceanCleanStrangers", "ascii"),
    ("getCurrentDateString", "ascii"),
]

SLICE = ROOT / "capture" / "slice-v4012-arm64.dylib"


def check(text: str) -> list[str]:
    problems = []
    for name, needle, minimum in CHECKS:
        if text.count(needle) < minimum:
            problems.append(f"{name}: expected >= {minimum} of {needle!r}, found {text.count(needle)}")
    return problems


def check_binary(problems: list[str]) -> None:
    if not SLICE.exists():
        print(f"[MGR-GUARD] note: {SLICE} missing, skipping binary-side checks")
        return
    data = SLICE.read_bytes()
    for text, enc in BINARY_CHECKS:
        needle = text.encode("utf-16-le") if enc == "utf-16-le" else text.encode("ascii")
        if needle not in data:
            problems.append(f"binary: {text!r} ({enc}) not found in slice")


def main(argv=None) -> int:
    if not MANAGER.exists():
        print(f"[MGR-GUARD] FAILED manager source missing: {MANAGER}")
        return 1
    text = io.open(MANAGER, encoding="utf-8").read()
    problems = check(text)
    check_binary(problems)
    if problems:
        print("[MGR-GUARD] FAILED")
        for p in problems:
            print("  - " + p)
        return 1
    print(f"[MGR-GUARD] ok ({len(CHECKS)} source anchors + {len(BINARY_CHECKS)} binary anchors)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
