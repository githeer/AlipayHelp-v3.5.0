"""Forensic dump of __cfstring / __cstring / __ustring / __objc_arrayobj.

Produces capture/constants-arm64.json:
  {
    "cfstrings": {"0x....": "decoded text", ...},
    "cstrings":  {"0x....": "decoded text", ...},
    "symbols":   {"cf_xxx": "decoded text", ...}   # Ghidra-style naming
  }

The dylib uses dyld chained pointers for the `isa` and `data` fields of
CFString structs, so raw 64-bit words need masking before use.
"""
import json
import re
import struct
from pathlib import Path

CASE = Path(__file__).resolve().parents[1]
SLICE = CASE / "capture" / "slice-arm64.dylib"
OUT = CASE / "capture" / "constants-arm64.json"


def sections(d):
    ncmds, = struct.unpack_from("<I", d, 16)
    off = 32
    out = []
    for _ in range(ncmds):
        cmd, cs = struct.unpack_from("<II", d, off)
        if cmd == 0x19:  # LC_SEGMENT_64
            nsects, = struct.unpack_from("<I", d, off + 64)
            so = off + 72
            for _ in range(nsects):
                name = d[so:so + 16].rstrip(b"\0").decode("ascii", "replace")
                seg = d[so + 16:so + 32].rstrip(b"\0").decode("ascii", "replace")
                addr, size = struct.unpack_from("<QQ", d, so + 32)
                foff = struct.unpack_from("<I", d, so + 48)[0]
                out.append((name, seg, addr, size, foff))
                so += 80
        off += cs
        if cs == 0:
            break
    return out


def ghidra_name(s):
    """Mirror Ghidra's `cf_<sanitised string>` label convention."""
    if s == "\n":
        return "cf_newline_s_"
    cleaned = re.sub(r"[^A-Za-z0-9_]", "_", s)
    if cleaned and cleaned[0].isdigit():
        cleaned = "_" + cleaned
    return "cf_" + cleaned


def main():
    d = SLICE.read_bytes()
    secs = sections(d)

    def off_of(vm):
        for name, seg, a, s, f in secs:
            if f and a <= vm < a + s:
                return f + (vm - a)
        return None

    def section_at(vm):
        for name, seg, a, s, f in secs:
            if a <= vm < a + s:
                return name
        return None

    cfstrings, cstrings, symbols = {}, {}, {}
    for name, seg, a, s, f in secs:
        if name == "__cfstring":
            for vm in range(a, a + s, 32):
                o = off_of(vm)
                if o is None:
                    continue
                isa, flags, rawp, ln = struct.unpack_from("<QQQQ", d, o)
                ptr = rawp & 0xFFFFFFFF
                po = off_of(ptr)
                if po is None or not (0 < ln < 20000):
                    continue
                kind = section_at(ptr)
                if kind == "__ustring":
                    text = d[po:po + ln * 2].decode("utf-16le", "replace")
                elif kind == "__cstring":
                    text = d[po:po + ln].decode("utf-8", "replace")
                else:
                    continue
                cfstrings[hex(vm)] = text
                symbols.setdefault(ghidra_name(text), text)
        elif name == "__cstring":
            cur = f
            end = f + s
            while cur < end:
                stop = d.find(b"\0", cur, end)
                if stop < 0:
                    stop = end
                raw = d[cur:stop]
                text = raw.decode("utf-8", "replace")
                cstrings[hex(a + (cur - f))] = text
                cur = stop + 1

    payload = {
        "source": str(SLICE.relative_to(CASE)),
        "cfstrings": cfstrings,
        "cstrings": cstrings,
        "symbols": symbols,
        "sections": [{"name": n, "segment": sg, "addr": hex(a),
                      "size": s, "fileoff": f} for n, sg, a, s, f in secs],
    }
    OUT.write_text(json.dumps(payload, ensure_ascii=False, indent=1), encoding="utf-8")
    print(f"cfstrings={len(cfstrings)} cstrings={len(cstrings)} symbols={len(symbols)} -> {OUT}")


if __name__ == "__main__":
    main()
