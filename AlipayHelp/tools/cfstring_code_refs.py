#!/usr/bin/env python3
"""Find code references to a given UTF-16 literal in a dylib slice.

Usage:
  python tools/cfstring_code_refs.py capture/slice-v4012-arm64.dylib "不是支付宝好友"

Binary layout (verified on AntForestPort-v4.0.12-ci arm64 slice):
  a CFString object is a 32-byte record at 0x??:
    +0x00  chained pointer to the class object (0x80200000000000xx)
    +0x08  flags (0x7c8 / 0x7d0 seen)
    +0x10  chained pointer to the UTF-16 characters (low 36 bits = slice offset)
    +0x18  length in characters
  Code materialises the *object* address (the +0x00 word) via ADRP+ADD; objc
  literal arrays store the same object address. Earlier tools that scanned for
  words pointing at the characters and then allowed ±0x10 matched the
  neighbouring string object instead - that is why this version anchors on the
  object address and only reports exact hits.
"""
import struct
import sys
from pathlib import Path


def sections(d: bytes):
    ncmds, = struct.unpack_from("<I", d, 16)
    off, out = 32, []
    for _ in range(ncmds):
        cmd, cs = struct.unpack_from("<II", d, off)
        if cmd == 0x19:  # LC_SEGMENT_64
            segname = d[off + 8:off + 24].rstrip(b"\0").decode()
            nsects, = struct.unpack_from("<I", d, off + 64)
            so = off + 72
            for _ in range(nsects):
                sect = d[so:so + 16].rstrip(b"\0").decode()
                addr, size = struct.unpack_from("<QQ", d, so + 32)
                foff = struct.unpack_from("<I", d, so + 48)[0]
                out.append((segname, sect, addr, size, foff))
                so += 80
        off += cs
        if cs == 0:
            break
    return out


def va_to_off(secs, va):
    for seg, sect, a, s, f in secs:
        if f and a <= va < a + s:
            return f + (va - a)
    return None


def data_words(d, secs):
    for seg, sect, a, s, f in secs:
        if not f or seg == "__TEXT" or sect in ("__text", "__stubs"):
            continue
        for p in range(f, f + s - 8, 8):
            yield a + (p - f), struct.unpack_from("<Q", d, p)[0]


def main() -> int:
    if len(sys.argv) < 3:
        print(__doc__)
        return 2
    d = Path(sys.argv[1]).read_bytes()
    text = sys.argv[2]
    secs = sections(d)

    needle = text.encode("utf-16-le")
    chars_va = None
    for seg, sect, a, s, f in secs:
        if not f or sect in ("__text", "__stubs"):
            continue
        off = d.find(needle, f, f + s)
        if off >= 0:
            chars_va = a + (off - f)
            print(f"string VA = 0x{chars_va:x} (section {seg},{sect})")
            break
    if chars_va is None:
        print("string not found")
        return 1

    slots = [addr for addr, w in data_words(d, secs)
             if (w & 0xFFFFFFFFF) == (chars_va & 0xFFFFFFFFF)]
    if not slots:
        print("no CFString object found (string may be a C string / dead literal)")
        return 0

    objects = []
    for slot in slots:
        obj = slot - 0x10
        isa_off = va_to_off(secs, obj)
        if isa_off is None:
            continue
        isa, flags = struct.unpack_from("<QQ", d, isa_off)
        length, = struct.unpack_from("<Q", d, isa_off + 0x18) if isa_off + 0x20 <= len(d) else (0,)
        if (isa >> 52) != 0x802 or flags not in (0x7c8, 0x7d0):
            continue
        objects.append((obj, slot, flags, length))
        print(f"  object 0x{obj:x}: flags=0x{flags:x} length={length} chars=0x{chars_va:x}")

    if not objects:
        print("chars found but not inside a recognised string object")
        return 0

    # code references: ADRP+ADD materialising the object address
    text_sec = [x for x in secs if x[1] == "__text"][0]
    seg, sect, a, s, f = text_sec
    targets = {o[0] for o in objects}
    regs, refs = {}, []
    for i in range(s // 4):
        pc = a + i * 4
        w, = struct.unpack_from("<I", d, f + i * 4)
        rd, rn = w & 0x1F, (w >> 5) & 0x1F
        if (w & 0x9F000000) == 0x90000000:  # ADRP
            imm = (((w >> 5) & 0x7FFFF) << 2) | ((w >> 29) & 3)
            if imm & (1 << 20):
                imm -= 1 << 21
            regs[rd] = (pc & ~0xFFF) + (imm << 12)
            continue
        if (w & 0xFF000000) == 0x91000000:  # ADD imm (64-bit)
            imm12 = (w >> 10) & 0xFFF
            if rn in regs:
                addr = regs[rn] + imm12
                regs[rd] = addr
                if addr in targets:
                    refs.append(pc)
                    print(f"  code ref 0x{pc:x} -> object 0x{addr:x}")
            else:
                regs.pop(rd, None)
            continue
        if (w & 0xFF000000) == 0xF9400000:  # LDR imm (64-bit) - one-level array
            imm12 = (w >> 10) & 0xFFF
            if rn in regs:
                base = regs[rn] + imm12 * 8
                off = va_to_off(secs, base)
                if off is not None and off + 8 <= len(d):
                    val, = struct.unpack_from("<Q", d, off)
                    if (val & 0xFFFFFFFFF) in {c & 0xFFFFFFFFF for c in targets}:
                        refs.append(pc)
                        print(f"  array ref 0x{pc:x} -> object 0x{val:x}")
            regs.pop(rd, None)
            continue
        if rd != 31:
            regs.pop(rd, None)

    array_slots = [addr for addr, w in data_words(d, secs)
                   if (w & 0xFFFFFFFFF) in {c & 0xFFFFFFFFF for c in targets}]
    print(f"array slots pointing at object: {len(array_slots)}")
    for sv in array_slots[:10]:
        print(f"  slot 0x{sv:x}")
    print(f"code refs: {len(refs)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
