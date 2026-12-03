#!/usr/bin/env python3
"""Diff the ObjC method-name tables of the 3.3.28 and 4.0.12 dylibs.

Outputs capture/methname-diff-v4012.txt (one new name per line) and prints a
coverage report against rebuild/RecoveredV4012/classes/AFV4Modules.{h,m}.
"""
from __future__ import annotations

import io
import struct
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CAP = ROOT / "capture"
SRC = ROOT / "rebuild" / "RecoveredV4012" / "classes"


def fat_slices(data: bytes):
    magic, n = struct.unpack(">II", data[:8])
    if magic not in (0xCAFEBABE, 0xCAFEBABF):
        return [(0, len(data))]
    out = []
    for i in range(n):
        off = 8 + i * 20
        _, _, offset, size, _ = struct.unpack(">IIIII", data[off:off + 20])
        out.append((offset, size))
    return out


def sections(data: bytes, base: int, size: int):
    magic = struct.unpack("<I", data[base:base + 4])[0]
    if magic != 0xFEEDFACF:
        return {}
    ncmds = struct.unpack("<I", data[base + 16:base + 20])[0]
    p = base + 32
    res = {}
    for _ in range(ncmds):
        cmd, cmdsize = struct.unpack("<II", data[p:p + 8])
        if cmd == 0x19:
            segname = data[p + 8:p + 24].rstrip(b"\0").decode("ascii", "replace")
            nsects = struct.unpack("<I", data[p + 64:p + 68])[0]
            q = p + 72
            for _ in range(nsects):
                sect = data[q:q + 16].rstrip(b"\0").decode("ascii", "replace")
                offset = struct.unpack("<I", data[q + 48:q + 52])[0]
                res[(segname, sect)] = (base + offset,)
                q += 80
        p += cmdsize
    return res


def methnames(path: Path):
    data = path.read_bytes()
    names = set()
    for offset, size in fat_slices(data):
        sects = sections(data, offset, size)
        if ("__TEXT", "__objc_methname") not in sects:
            continue
        blob_off = sects[("__TEXT", "__objc_methname")][0]
        end = blob_off
        while end < len(data) and data[end] != 0:
            end += 1
        # the section is not the only thing after it; scan until the next section start
        starts = sorted(v[0] for v in sects.values())
        nxt = next((s for s in starts if s > blob_off), len(data))
        blob = data[blob_off:nxt]
        start = 0
        for i, ch in enumerate(blob):
            if ch == 0:
                if i > start:
                    names.add(blob[start:i].decode("utf-8", "replace"))
                start = i + 1
    return names


def main() -> int:
    a = methnames(ROOT.parent / "AntForestPort-v3.3.28-ci.dylib")
    b = methnames(ROOT.parent / "AntForestPort-v4.0.12-ci.dylib")
    new = sorted(b - a)
    CAP.mkdir(exist_ok=True)
    out = CAP / "methname-diff-v4012.txt"
    io.open(out, "w", encoding="utf-8", newline="\n").write("\n".join(new) + "\n")

    src = ""
    for f in ("AFV4Modules.h", "AFV4Modules.m"):
        src += (SRC / f).read_text(encoding="utf-8")
    missing = [n for n in new if n not in src]
    print(f"3.3.28 names: {len(a)}  4.0.12 names: {len(b)}  new: {len(new)}")
    print(f"written: {out}")
    print(f"#AFV4Modules source: {len(src)} chars")
    print(f"absent from AFV4Modules: {len(missing)}")
    for n in missing:
        print("  -", n)
    return 0


if __name__ == "__main__":
    sys.exit(main())
