"""Recover the exact __cfstring constants referenced by each ObjC method.

Ghidra's `cf_*` labels are heavily duplicated (many different strings share
one short label), so name-based lookup is unreliable.  This tool decodes the
arm64 ADRP / ADD / LDR sequences from the method's machine code and resolves
the resulting virtual addresses against the __cfstring table.

Output: capture/method-constants.json
    {"-[Class selector]": [{"addr": "0x...", "text": "..."}, ...], ...}
"""
import json
import re
import struct
from pathlib import Path

CASE = Path(__file__).resolve().parents[1]
SLICE = CASE / "capture" / "slice-arm64.dylib"
TARGETS = CASE / "capture" / "decompile-targets.json"
CONST = CASE / "capture" / "constants-arm64.json"
QUEUE = CASE / "rebuild" / "RecoveredV3328" / "translation-queue.json"
OUT = CASE / "capture" / "method-constants.json"


def sections(d):
    ncmds, = struct.unpack_from("<I", d, 16)
    off, out = 32, []
    for _ in range(ncmds):
        cmd, cs = struct.unpack_from("<II", d, off)
        if cmd == 0x19:
            nsects, = struct.unpack_from("<I", d, off + 64)
            so = off + 72
            for _ in range(nsects):
                name = d[so:so + 16].rstrip(b"\0").decode("ascii", "replace")
                addr, size = struct.unpack_from("<QQ", d, so + 32)
                foff = struct.unpack_from("<I", d, so + 48)[0]
                out.append((name, addr, size, foff))
                so += 80
        off += cs
        if cs == 0:
            break
    return out


def decode(d, secs, cfstrings, start_vm, end_vm):
    """Return ordered list of (addr, text) for cfstring refs in [start,end)."""
    def off_of(vm):
        for name, a, s, f in secs:
            if f and a <= vm < a + s:
                return f + (vm - a)
        return None

    cf = [s for s in secs if s[0] == "__cfstring"][0]
    cf_a, cf_s = cf[1], cf[2]
    text_sec = [s for s in secs if s[0] == "__text"][0]
    o = off_of(start_vm)
    if o is None:
        return []
    n = max(0, min(12000, (end_vm - start_vm) // 4))
    regs = {}
    hits, seen = [], set()

    def record(addr):
        if cf_a <= addr < cf_a + cf_s and (addr - cf_a) % 32 == 0:
            key = hex(addr)
            if key not in seen:
                seen.add(key)
                hits.append((key, cfstrings.get(key, "")))

    for i in range(n):
        pc = start_vm + i * 4
        if off_of(pc) is None:
            break
        w, = struct.unpack_from("<I", d, off_of(pc))
        rd = w & 0x1F
        rn = (w >> 5) & 0x1F
        # ADRP
        if (w & 0x9F000000) == 0x90000000:
            immhi = (w >> 5) & 0x7FFFF
            immlo = (w >> 29) & 3
            imm = (immhi << 2) | immlo
            if imm & (1 << 20):
                imm -= 1 << 21
            regs[rd] = (pc & ~0xFFF) + (imm << 12)
            continue
        # ADR
        if (w & 0x9F000000) == 0x10000000:
            immhi = (w >> 5) & 0x7FFFF
            immlo = (w >> 29) & 3
            imm = (immhi << 2) | immlo
            if imm & (1 << 20):
                imm -= 1 << 21
            regs[rd] = pc + imm
            continue
        # ADD immediate (64-bit)
        if (w & 0xFF000000) in (0x91000000,):
            imm12 = (w >> 10) & 0xFFF
            shift = (w >> 22) & 3
            if rn in regs:
                addr = regs[rn] + (imm12 << (12 if shift == 1 else 0))
                regs[rd] = addr
                record(addr)
            else:
                regs.pop(rd, None)
            continue
        # LDR unsigned immediate (64-bit) / LDRB / LDRSW
        if (w & 0xFFC00000) in (0xF9400000, 0xB9400000, 0x39400000, 0xB9800000):
            imm12 = (w >> 10) & 0xFFF
            scale = 8 if (w & 0xFFC00000) == 0xF9400000 else 4
            if rn in regs:
                record(regs[rn] + imm12 * scale)
            regs.pop(rd, None)
            continue
        # conservative: any instruction writing a register invalidates it
        if (w & 0x9F000000) == 0x90000000 or (w & 0xFF000000) in (0xD5000000,):
            continue
        if rd != 31:
            regs.pop(rd, None)
        if w == 0xD65F03C0:  # ret
            # a function may return early; keep scanning until the known end
            pass
    return hits


def main():
    d = SLICE.read_bytes()
    secs = sections(d)
    const = json.loads(CONST.read_text(encoding="utf-8"))
    cf = {k.lower(): v for k, v in const["cfstrings"].items()}
    targets = json.loads(TARGETS.read_text(encoding="utf-8"))["targets"]
    by_name = {t["name"]: int(t["address"], 16) for t in targets}
    starts = sorted(int(t["address"], 16) for t in targets)
    import bisect
    q = json.loads(QUEUE.read_text(encoding="utf-8"))
    result, missing = {}, []
    for it in q["items"]:
        key = f"{it['sign']}[{it['class']} {it['selector']}]"
        alt = f"{'+' if it['sign'] == '-' else '-'}[{it['class']} {it['selector']}]"
        name = key if key in by_name else (alt if alt in by_name else None)
        if name is None:
            missing.append(key)
            continue
        st = by_name[name]
        j = bisect.bisect_right(starts, st)
        en = starts[j] if j < len(starts) else st + 0x4000
        result[name] = {"address": hex(st),
                        "constants": [{"addr": a, "text": t} for a, t in decode(d, secs, cf, st, en)]}
    OUT.write_text(json.dumps({"methods": result, "missing": missing},
                              ensure_ascii=False, indent=1), encoding="utf-8")
    print(f"methods={len(result)} missing={len(missing)} -> {OUT}")
    for m in missing:
        print("  MISSING", m)
    print("--- badgeTextForLevel ---")
    for k, v in result.items():
        if "badgeTextForLevel" in k or "tapLogButton" in k:
            print(k, [(c["addr"], c["text"]) for c in v["constants"]][:12])


if __name__ == "__main__":
    main()
