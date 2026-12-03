#!/usr/bin/env python3
"""Disassemble a VA range of the arm64 slice and annotate CFString / selector refs.

Usage:
  python tools/disasm_range.py capture/slice-v4012-arm64.dylib 0xbe200 0xbe450
"""
import io
import struct
import sys

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM
from capstone.arm64 import ARM64_OP_IMM, ARM64_OP_MEM, ARM64_OP_REG


def load(path):
    with io.open(path, "rb") as fp:
        return fp.read()


def u64(buf, off):
    if off < 0 or off + 8 > len(buf):
        return None
    return struct.unpack_from("<Q", buf, off)[0]


def cstr(buf, off, limit=200):
    if off < 0 or off >= len(buf):
        return None
    out = bytearray()
    while off < len(buf) and len(out) < limit:
        ch = buf[off]
        if ch == 0:
            break
        if ch < 0x20 or ch > 0x7E:
            return None
        out.append(ch)
        off += 1
    s = bytes(out).decode("ascii", "strict")
    return s if len(s) >= 3 else None


def ustring(buf, off, limit=400):
    if off < 0 or off >= len(buf):
        return None
    out = []
    while off + 1 < len(buf) and len(out) < limit:
        lo, hi = buf[off], buf[off + 1]
        if lo == 0 and hi == 0:
            break
        out.append(chr(lo | (hi << 8)))
        off += 2
    text = "".join(out)
    return text if text else None


def resolve_ptr_word(word):
    """Chained pointer: low 36 bits are the slice offset."""
    if word is None:
        return None
    return word & 0xFFFFFFFFF


def annotate(buf, addr):
    """Try to describe what a data address holds (string object / selref)."""
    word = u64(buf, addr)
    if word is None:
        return ""
    # CFString object: isa word (0x802...), flags at +8, chars at +0x10, len at +0x18
    if (word >> 52) == 0x802:
        chars = resolve_ptr_word(u64(buf, addr + 0x10))
        ln = u64(buf, addr + 0x18)
        if chars is not None and chars < len(buf):
            txt = ustring(buf, chars, (ln or 40) + 1)
            if txt:
                return '  ; -> CFString "%s"' % txt[:80]
    target = resolve_ptr_word(word)
    if target is None or target == 0 or target >= len(buf):
        return ""
    sel = cstr(buf, target)
    if sel and len(sel) >= 4:
        return '  ; -> "%s"' % sel
    txt = ustring(buf, target)
    if txt and txt.strip():
        return '  ; -> ustring "%s"' % txt[:80]
    return ""


def main(argv):
    if len(argv) < 4:
        sys.stderr.write(__doc__)
        return 2
    path = argv[1]
    start = int(argv[2], 0)
    end = int(argv[3], 0)
    buf = load(path)
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    md.detail = True
    regs = {}
    base = start
    while base < end:
        insns = list(md.disasm(buf[base:end], base))
        if not insns:
            base += 4
            continue
        for ins in insns:
            base = ins.address + ins.size
            note = ""
            if ins.mnemonic == "adrp":
                reg = ins.reg_name(ins.operands[0].reg)
                page = ins.operands[1].imm
                regs[reg] = page
            elif ins.mnemonic in ("add", "sub") and len(ins.operands) == 3:
                if ins.operands[1].type == ARM64_OP_REG and ins.operands[2].type == ARM64_OP_IMM:
                    reg = ins.reg_name(ins.operands[0].reg)
                    src = ins.reg_name(ins.operands[1].reg)
                    if src in regs:
                        addr = regs[src] + ins.operands[2].imm
                        if ins.mnemonic == "sub":
                            addr = regs[src] - ins.operands[2].imm
                        regs[reg] = addr
                        note = annotate(buf, addr)
            elif ins.mnemonic in ("ldr", "ldrb", "ldrh") and len(ins.operands) == 2:
                if ins.operands[0].type == ARM64_OP_REG and ins.operands[1].type == ARM64_OP_MEM:
                    mem = ins.operands[1].mem
                    reg = ins.reg_name(ins.operands[0].reg)
                    src = ins.reg_name(mem.base)
                    if src in regs:
                        addr = regs[src] + mem.disp
                        note = annotate(buf, addr)
                        if ins.mnemonic == "ldr":
                            regs[reg] = addr
            print("0x%08x  %-8s %s%s" % (ins.address, ins.mnemonic, ins.op_str, note))
        if base < end and base % 4:
            base += 4 - base % 4
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
