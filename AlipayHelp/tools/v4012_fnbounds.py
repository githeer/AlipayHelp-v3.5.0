#!/usr/bin/env python3
"""Decode LC_FUNCTION_STARTS of the v4.0.12 arm64 slice and give exact
function bounds, so literal checks use tight ranges instead of guessed ones.

Usage:
    python tools/v4012_fnbounds.py 0x67680
    python tools/v4012_fnbounds.py --list 0x67000 0x68000
"""
from __future__ import annotations

import io
import os
import struct
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SLICE = os.path.join(ROOT, "capture", "slice-v4012-arm64.dylib")

LC_FUNCTION_STARTS = 0x26


def _uleb(data: bytes, pos: int) -> tuple[int, int]:
    result = 0
    shift = 0
    while True:
        byte = data[pos]
        pos += 1
        result |= (byte & 0x7F) << shift
        if byte & 0x80 == 0:
            return result, pos
        shift += 7


def read_starts(d: bytes) -> list[int]:
    ncmds = struct.unpack_from("<I", d, 16)[0]
    off = 32
    starts: list[int] = []
    for _ in range(ncmds):
        cmd, cmdsize = struct.unpack_from("<II", d, off)
        if cmd == LC_FUNCTION_STARTS:
            dataoff, datasize = struct.unpack_from("<II", d, off + 8)
            base = 0
            cur = base
            pos = dataoff
            end = dataoff + datasize
            while pos < end:
                delta, pos = _uleb(d, pos)
                if delta == 0:
                    break
                cur += delta
                starts.append(cur)
            break
        off += cmdsize
    return starts


def bounds(starts: list[int], ea: int) -> tuple[int | None, int | None]:
    for index, start in enumerate(starts):
        if start == ea:
            end = starts[index + 1] if index + 1 < len(starts) else None
            return start, end
    return None, None


def main(argv: list[str]) -> int:
    d = io.open(SLICE, "rb").read()
    starts = read_starts(d)
    if not starts:
        print("no LC_FUNCTION_STARTS found")
        return 1
    args = [a for a in argv[1:] if not a.startswith("--")]
    if not args:
        print("functions=%d first=0x%x last=0x%x" % (len(starts), starts[0], starts[-1]))
        return 0
    if argv[1] == "--list":
        lo = int(args[0], 16) if args else 0
        hi = int(args[1], 16) if len(args) > 1 else 1 << 62
        for start in starts:
            if lo <= start <= hi:
                print("0x%08x" % start)
        return 0
    ea = int(args[0], 16)
    start, end = bounds(starts, ea)
    if start is None:
        print("0x%x is not a function start" % ea)
        return 2
    if end is None:
        print("0x%08x -> <end of starts> (size unknown)" % start)
        return 0
    print("0x%08x -> 0x%08x (size 0x%x / %d)" % (start, end, end - start, end - start))
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
