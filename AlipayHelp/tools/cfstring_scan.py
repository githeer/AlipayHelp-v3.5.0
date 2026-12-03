#!/usr/bin/env python3
"""Resolve CFString constants by scanning the encoded 32-byte records.

In this dylib the CFString records live in __DATA_CONST as four chained
pointers: the last word's low 36 bits are a slice offset to the C string.  Ghidra
prints the address of the record's second word, so we scan a +/-0x40 window for
a word that decodes to a printable ASCII string.

Usage: python tools/cfstring_scan.py 0x14fcc8 0x150008 ...
"""
from __future__ import annotations

import struct
import sys
from pathlib import Path

P = Path(r"E:\Downloads\AntForestTrollFools-main\main\AntForestPort-v4.0.12-ci.dylib")


def main(argv: list[str]) -> int:
    sl = P.read_bytes()[16384:]  # arm64 slice of the fat dylib
    for x in argv[1:]:
        va = int(x, 16)
        best = []
        for delta in range(-0x40, 0x48, 8):
            o = va + delta
            if o < 0 or o + 8 > len(sl):
                continue
            word = struct.unpack("<Q", sl[o:o + 8])[0]
            tgt = word & 0xFFFFFFFFF
            if not (0x100000 < tgt < 0x130000):
                continue
            end = sl.find(b"\x00", tgt)
            if end < 0 or end - tgt > 64:
                continue
            text = sl[tgt:end]
            if len(text) >= 3 and all(0x20 <= c < 0x7F for c in text):
                best.append((abs(delta), hex(o), text.decode()))
        best.sort()
        print(f"{x}: {best[:4]}")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
