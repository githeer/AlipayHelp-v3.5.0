#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""把 fat dylib 的 arm64 slice 提取为独立 thin Mach-O 文件，供 Ghidra 分析。"""
import json
import struct
import sys
from pathlib import Path

CASE = Path("E:/Downloads/AntForestTrollFools-main/main/antforestport-reverse")
SRC = CASE.parent / "AntForestPort-v3.3.28-ci.dylib"


def main():
    data = SRC.read_bytes()
    assert struct.unpack_from(">I", data, 0)[0] == 0xCAFEBABE, "不是 fat32"
    nfat = struct.unpack_from(">I", data, 4)[0]
    for i in range(nfat):
        ct, cs, off, size, align = struct.unpack_from(">iiIII", data, 8 + i * 20)
        sub = cs & 0x00FFFFFF
        if ct == 0x0100000C and sub == 0:
            label = "arm64"
        elif ct == 0x0100000C and sub == 2:
            label = "arm64e"
        else:
            continue
        out = CASE / "capture" / f"slice-{label}.dylib"
        out.write_bytes(data[off:off + size])
        print(f"[+] {label}: offset={off} size={size} -> {out}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
