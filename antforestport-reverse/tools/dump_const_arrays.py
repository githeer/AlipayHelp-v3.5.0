"""Decode every static NSConstantArray in __objc_arrayobj.

Layout observed in this dylib (24-byte header, dyld chained pointers):
    [0] isa (encoded)  [1] count  [2] packed pointer to __objc_arraydata
Elements are N encoded pointers to __cfstring objects.

Output: capture/const-arrays.json and capture/const-arrays.md
"""
import json
import struct
from pathlib import Path

CASE = Path(__file__).resolve().parents[1]
CONST = CASE / "capture" / "constants-arm64.json"
SLICE = CASE / "capture" / "slice-arm64.dylib"


def main():
    j = json.loads(CONST.read_text(encoding="utf-8"))
    d = SLICE.read_bytes()
    secs = [(s["name"], int(s["addr"], 16), s["size"], s["fileoff"])
            for s in j["sections"]]
    cf = {k.lower(): v for k, v in j["cfstrings"].items()}

    def off_of(vm):
        for n, a, s, f in secs:
            if f and a <= vm < a + s:
                return f + (vm - a)
        return None

    def text_of(raw):
        for cand in (raw & 0xFFFFFFFF, (raw >> 8) & 0xFFFFFFFFFF,
                     raw & 0xFFFFFFFFFF, (raw >> 17) & 0xFFFFFFFF):
            v = cf.get(hex(cand))
            if v is not None:
                return v
        return None

    ao = [s for s in secs if s[0] == "__objc_arrayobj"][0]
    arrays = {}
    for vm in range(ao[1], ao[1] + ao[2], 24):
        o = off_of(vm)
        if o is None:
            continue
        hdr = struct.unpack_from("<QQQ", d, o)
        count, dp = hdr[1], hdr[2] & 0xFFFFFFFF
        if not (0 < count < 200) or off_of(dp) is None:
            continue
        vals = struct.unpack_from("<" + "Q" * count, d, off_of(dp))
        items = []
        for v in vals:
            t = text_of(v)
            items.append({"raw": hex(v), "text": t})
        arrays[hex(vm)] = {"count": count, "items": items}

    (CASE / "capture" / "const-arrays.json").write_text(
        json.dumps(arrays, ensure_ascii=False, indent=1), encoding="utf-8")
    lines = ["# Static NSConstantArray forensics", ""]
    for a, v in arrays.items():
        texts = [i["text"] for i in v["items"]]
        if not any(t is not None for t in texts):
            continue
        lines.append(f"## {a} (count={v['count']})")
        for i, t in zip(v["items"], texts):
            lines.append(f"- {i['raw']}: {t!r}")
        lines.append("")
    (CASE / "capture" / "const-arrays.md").write_text("\n".join(lines), encoding="utf-8")
    print(f"arrays={len(arrays)} -> const-arrays.json / .md")


if __name__ == "__main__":
    main()
