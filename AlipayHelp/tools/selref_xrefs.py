#!/usr/bin/env python3
"""Find code that loads a selector reference (objc_msgSend x1) in the arm64 slice.

Usage:
  python tools/selref_xrefs.py capture/slice-v4012-arm64.dylib dispatchResponse:
  python tools/selref_xrefs.py capture/slice-v4012-arm64.dylib runAllScenesBackground

Why: Ghidra does not link objc_msgSend call sites, so "who calls X" is empty for
selector-only dispatch.  The ARM64 pattern is `adrp x1, page; ldr x1, [x1, #off]`
where the loaded value is a `__objc_selrefs` slot pointing at the method name.
This tool resolves that chain and reports the enclosing function start, decoded
from LC_FUNCTION_STARTS.
"""
from __future__ import annotations

import io
import struct
import sys

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM
from capstone.arm64 import ARM64_OP_IMM, ARM64_OP_MEM, ARM64_OP_REG

LC_FUNCTION_STARTS = 0x26


def u32(buf, off):
    return struct.unpack_from("<I", buf, off)[0]


def u64(buf, off):
    return struct.unpack_from("<Q", buf, off)[0]


def segments(buf):
    ncmds = u32(buf, 16)
    off = 32
    out = []
    for _ in range(ncmds):
        cmd, cmdsize = u32(buf, off), u32(buf, off + 4)
        if cmd == 0x19:  # LC_SEGMENT_64
            segname = buf[off + 8:off + 24].rstrip(b"\x00").decode("ascii", "replace")
            vmaddr = u64(buf, off + 24)
            vmsize = u64(buf, off + 32)
            fileoff = u64(buf, off + 40)
            filesize = u64(buf, off + 48)
            nsects = u32(buf, off + 64)
            sects = []
            so = off + 72
            for _s in range(nsects):
                sectname = buf[so:so + 16].rstrip(b"\x00").decode("ascii", "replace")
                addr = u64(buf, so + 32)
                size = u64(buf, so + 40)
                offset = u32(buf, so + 48)
                sects.append((sectname, addr, size, offset))
                so += 80
            out.append((segname, vmaddr, vmsize, fileoff, filesize, sects))
        off += cmdsize
    return out


def find_section(segs, name):
    for _seg, _va, _vs, _fo, _fs, sects in segs:
        for sect, addr, size, offset in sects:
            if sect == name:
                return addr, size, offset
    return None


def function_starts(buf, segs):
    text_va = next(vm for n, vm, _vs, _fo, _fs, _s in segs if n == "__TEXT")
    off = 32
    ncmds = u32(buf, 16)
    for _ in range(ncmds):
        cmd, cmdsize = u32(buf, off), u32(buf, off + 4)
        if cmd == LC_FUNCTION_STARTS:
            dataoff, datasize = u32(buf, off + 8), u32(buf, off + 12)
            starts, acc, p, end = [], 0, dataoff, dataoff + datasize
            while p < end:
                delta, shift = 0, 0
                while True:
                    b = buf[p]
                    p += 1
                    delta |= (b & 0x7F) << shift
                    shift += 7
                    if not b & 0x80:
                        break
                if delta == 0:
                    break
                acc += delta
                starts.append(text_va + acc)
            return starts
        off += cmdsize
    return []


def enclosing(starts, pc):
    lo, hi = 0, len(starts)
    while lo < hi:
        mid = (lo + hi) // 2
        if starts[mid] <= pc:
            lo = mid + 1
        else:
            hi = mid
    return starts[lo - 1] if lo else None


def main(argv=None):
    argv = argv or sys.argv
    if len(argv) < 3:
        sys.stderr.write(__doc__)
        return 2
    path, selector = argv[1], argv[2]
    buf = io.open(path, "rb").read()
    segs = segments(buf)

    # 1. method name -> slice VA
    name_va = None
    for needle in (selector.encode("ascii") + b"\x00", selector.encode("ascii")):
        pos = buf.find(needle)
        if pos >= 0:
            name_va = pos
            break
    if name_va is None:
        print("selector not found in slice: %r" % selector)
        return 1

    # 2. __objc_selrefs slots holding that VA
    slots = [off for off in range(0, len(buf) - 8, 8) if (u64(buf, off) & 0xFFFFFFFFF) == name_va]
    if not slots:
        print("no selref slot for %s (name VA 0x%x)" % (selector, name_va))
        return 1

    text = find_section(segs, "__text")
    if not text:
        print("no __text section")
        return 1
    text_va, text_size, text_off = text
    starts = function_starts(buf, segs)
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    md.detail = True
    page = {}
    hits = []
    for ins in md.disasm(buf[text_off:text_off + text_size], text_va):
        if ins.mnemonic == "adrp":
            page[ins.reg_name(ins.operands[0].reg)] = ins.operands[1].imm
            continue
        if ins.mnemonic in ("ldr", "ldrsw") and len(ins.operands) == 2:
            op0, op1 = ins.operands
            if op0.type == ARM64_OP_REG and op1.type == ARM64_OP_MEM:
                base = ins.reg_name(op1.mem.base)
                if base in page:
                    addr = page[base] + op1.mem.disp
                    if addr in slots:
                        hits.append((ins.address, ins.reg_name(op0.reg), addr))
            continue
        if ins.mnemonic == "add" and len(ins.operands) == 3:
            op0, op1, op2 = ins.operands
            if op1.type == ARM64_OP_REG and op2.type == ARM64_OP_IMM:  # IMM
                base = ins.reg_name(op1.reg)
                if base in page and page[base] + op2.imm in slots:
                    hits.append((ins.address, ins.reg_name(op0.reg), page[base] + op2.imm))
    for pc, reg, slot in hits:
        fn = enclosing(starts, pc)
        print("0x%08x  %-4s <- slot 0x%08x  fn=0x%08x" % (pc, reg, slot, fn or 0))
    print("%d hit(s) for %s (name 0x%x, %d slot(s))" % (len(hits), selector, name_va, len(slots)))
    return 0


if __name__ == "__main__":
    sys.exit(main())
