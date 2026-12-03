"""Keep the two PortEntry sources in sync for the v4.0.12 wiring.

`rebuild/PortEntryV3328Merged.m` is what the Makefile compiles; `rebuild/PortEntry.m`
is its hand-kept mirror.  Only the merged file is load-bearing, but the mirror is
what a future reader/rebase edits first, so drift between them is a real hazard.
The energy-rain hunks are already checked per-file by `portentry_overlay.py`; this
tool covers the v4 wiring (switch reads, page-action dispatcher, ExtModules glue).
"""

from __future__ import annotations

import io
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
TARGETS = ("PortEntryV3328Merged.m", "PortEntry.m")

REQUIRED = [
    '[[AFV4Modules shared] loadSwitchesFromDefaults]',
    '[[AFV4Modules shared] afpCheckAndTriggerPageActionsForUrl:',
    '[AntForestExtModules moduleIdForURL:url]',
    '[[AntForestExtModules shared] registerBridge:',
    '[[AntForestExtModules shared] runModule:',
    'enableSupportAgri',
    'enableMakeSnack',
    'makeSnackReserveFood',
    'enableOceanCleanStrangers',
    'enableBackgroundAllScenes',
    'enableAutoOpenTaskPages',
    # v4 settings rows must stay visible in the settings panel (both sources).
    'v4SwitchKeys',
    '- (void)toggleV4Switch:',
    '@"每日捐蛋"',
    # 3.5.4: log panel tabs (全部 / 森林 / 庄园 / 农场) must exist in both sources.
    '@"全部记录"',
    '@"森林记录"',
    'afLogCategoryForLine',
]

FORBIDDEN = [
    # dispatch moved to -[AntForestManager handleFarmResponse:] so that the reply is
    # dispatched exactly once per farm response (was a temporary hook in PortEntry).
    '[[AFV4Modules shared] dispatchResponse:value]',
    # background scenes must go through the URL gate, never straight from app-active.
    '[[AFV4Modules shared] runAllScenesBackground];',
    'repollAfterDelegation:@"appActive"]',
]


def main() -> int:
    problems = []
    for rel in TARGETS:
        path = ROOT / "rebuild" / rel
        if not path.exists():
            problems.append(f"{rel}: missing")
            continue
        text = io.open(path, encoding="utf-8").read()
        for needle in REQUIRED:
            if needle not in text:
                problems.append(f"{rel}: missing {needle!r}")
        for needle in FORBIDDEN:
            if needle in text:
                problems.append(f"{rel}: forbidden {needle!r}")
    if problems:
        print("[MIRROR] FAILED")
        for p in problems:
            print("  - " + p)
        return 1
    print(f"[MIRROR] ok ({len(TARGETS)} files, {len(REQUIRED)} anchors each)")
    return 0


raise SystemExit(main())
