#!/usr/bin/env python3
"""List the CFString / ustring literals referenced by an address range of the
v4.0.12 arm64 slice.

Usage:
    python tools/v4012_fnstrings.py 0xeaa00 0xeb604

For every ``adrp+add`` pair it decodes the CFString object (32-byte record:
isa chained 0x802.., flags, chars pointer, length) and prints
``pc  object  text``.  Handy for eyeballing which keys / stage texts a handler
actually uses.

Note: flags 0x7c8 = 8-bit ASCII (length counted in bytes), 0x7d0 = UTF-16LE.
"""
import struct
import sys

try:
    from capstone import CS_ARCH_ARM64, CS_MODE_ARM, Cs
    from capstone.arm64 import ARM64_OP_IMM
except ImportError:  # CI 需要 `python3 -m pip install capstone`
    raise SystemExit("capstone missing: run `python3 -m pip install capstone`")

SLICE = "capture/slice-v4012-arm64.dylib"


def decode(d, obj):
    try:
        isa = struct.unpack_from("<Q", d, obj)[0]
        if (isa >> 52) != 0x802:
            return None
        flags = struct.unpack_from("<Q", d, obj + 0x8)[0]
        chars = struct.unpack_from("<Q", d, obj + 0x10)[0] & 0xFFFFFFFFF
        length = struct.unpack_from("<Q", d, obj + 0x18)[0]
        if flags == 0x7C8:
            return d[chars:chars + length].decode("ascii", "replace")
        if flags == 0x7D0:
            return d[chars:chars + length * 2].decode("utf-16-le", "replace")
    except Exception:
        return None
    return None


def main(argv):
    if len(argv) < 3:
        print(__doc__)
        return 2
    start, end = int(argv[1], 16), int(argv[2], 16)
    d = open(SLICE, "rb").read()
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    md.detail = True
    regs, seen = {}, set()
    for ins in md.disasm(d[start:end], start):
        if ins.mnemonic == "adrp":
            regs[ins.operands[0].reg] = ins.operands[1].imm
        elif ins.mnemonic == "add" and len(ins.operands) == 3:
            a, b, c = ins.operands
            if a.reg == b.reg and c.type == ARM64_OP_IMM:
                base = regs.get(a.reg)
                if base is None:
                    continue
                t = base + c.imm
                if t in seen:
                    continue
                text = decode(d, t)
                if text is not None:
                    seen.add(t)
                    print(f"0x{ins.address:x}  0x{t:x}  {text!r}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
