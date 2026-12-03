#!/usr/bin/env python3
"""Scan a slice for direct `bl` instructions whose target is a given VA.

Ghidra often reports only selector-stub references for ObjC methods, so this
tool answers the blunt question "is this IMP ever reached by a direct call?".
It is not a substitute for objc_msgSend analysis: a method reached purely
through the selector stub will show zero hits here.
"""
from __future__ import annotations

import sys
from pathlib import Path

try:
    from capstone import CS_ARCH_ARM64, CS_MODE_ARM, Cs
except Exception as exc:  # pragma: no cover
    raise SystemExit(f"capstone missing: {exc}")


def main() -> int:
    if len(sys.argv) < 3:
        print("usage: python tools/bl_scan.py <slice> <target-hex> [start-hex] [end-hex]")
        return 2
    data = Path(sys.argv[1]).read_bytes()
    target = int(sys.argv[2], 16)
    start = int(sys.argv[3], 16) if len(sys.argv) > 3 else 0x4000
    end = int(sys.argv[4], 16) if len(sys.argv) > 4 else min(len(data), 0x130000)

    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    hits = 0
    for ins in md.disasm(data[start:end], start):
        if ins.mnemonic != "bl":
            continue
        try:
            imm = int(ins.op_str.replace("#", "").strip(), 16)
        except ValueError:
            continue
        if imm == target:
            hits += 1
            print(f"0x{ins.address:x}: bl 0x{imm:x}")
    print(f"[BL-SCAN] target=0x{target:x} hits={hits}")
    return 0 if hits else 1


if __name__ == "__main__":
    raise SystemExit(main())
