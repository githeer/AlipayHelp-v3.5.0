#!/usr/bin/env python3
"""Extract the first arm64 slice of AntForestPort-v4.0.12-ci.dylib.

Output: capture/slice-v4012-arm64.dylib (VA == file offset for __TEXT etc.
sections is preserved by copying the raw slice; section offsets inside a fat
slice stay slice-relative, which is what the scanners expect).
"""
import struct
from pathlib import Path

CASE = Path(__file__).resolve().parents[1]
SRC = CASE / "AntForestPort-v4.0.12-ci.dylib"
OUT = CASE / "capture" / "slice-v4012-arm64.dylib"


def main() -> int:
    d = SRC.read_bytes()
    magic, nfat = struct.unpack_from(">II", d, 0)
    assert magic == 0xCAFEBABE and nfat >= 1, "not a fat binary"
    for i in range(nfat):
        cpu, subtype, off, size, align = struct.unpack_from(">IIIII", d, 8 + i * 20)
        if cpu == 0x0100000C:  # CPU_TYPE_ARM64
            OUT.write_bytes(d[off:off + size])
            print(f"slice {i}: arm64 off=0x{off:x} size={size} -> {OUT} ({OUT.stat().st_size} bytes)")
            return 0
    print("no arm64 slice")
    return 1


if __name__ == "__main__":
    raise SystemExit(main())
