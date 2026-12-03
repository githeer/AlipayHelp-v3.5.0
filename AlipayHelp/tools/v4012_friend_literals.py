"""Extract CJK / %@ format literals referenced inside matchFriendIdAndBubbles
and report which are absent from the restored Manager source."""
import re
import struct

SLICE = r"capture/slice-v4012-arm64.dylib"
SRC = r"rebuild\antforest\AntForestManagerV3328Merged.m"
LO, HI = 0xbaf70, 0xbaf70 + 0x1ef78

d = open(SLICE, "rb").read()
src = open(SRC, encoding="utf-8").read()


def adrp_page(off):
    w = struct.unpack("<I", d[off:off + 4])[0]
    if (w & 0x9F000000) != 0x90000000:
        return None
    imm = ((w >> 5) & 0x7FFFF) << 2 | ((w >> 29) & 3)
    if imm & (1 << 20):
        imm -= 1 << 21
    return (off & ~0xFFF) + (imm << 12)


def add_imm(off):
    w = struct.unpack("<I", d[off:off + 4])[0]
    if (w & 0xFF800000) != 0x91000000:
        return None
    return ((w >> 10) & 0xFFF) << ((w >> 22) & 3)


def text_at(va):
    if not (0x100000 <= va < 0x162000):
        return None
    w = [struct.unpack("<Q", d[va + i * 8:va + i * 8 + 8])[0] for i in range(4)]
    if (w[0] >> 52) == 0x802 and 0 < w[3] < 400:
        chars = w[2] & 0xFFFFFFFFF
        raw = d[chars:chars + w[3] * 2]
        try:
            s = raw.decode("utf-16-le")
        except Exception:
            return None
        if "\ufffd" in s:
            return None
        return s
    return None


Chinese = re.compile("\u4e00-\u9fff")

seen = {}
off = LO
while off < HI:
    t = adrp_page(off)
    if t is not None:
        a = add_imm(off + 4)
        if a is not None:
            s = text_at(t + a)
            if s and (Chinese.search(s) or "%@" in s) and len(s) >= 4:
                seen.setdefault(s, off)
    off += 4

missing = []
for s, pc in sorted(seen.items()):
    # literal appears in source as @"..." — normalise whitespace
    if s not in src:
        missing.append((hex(pc), s))

print(f"literals={len(seen)} missing_in_source={len(missing)}")
for pc, s in missing:
    print(f"MISSING {pc} {s}")
