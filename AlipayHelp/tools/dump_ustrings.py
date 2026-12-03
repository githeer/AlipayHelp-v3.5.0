import re, sys
p = r"E:\Downloads\AntForestTrollFools-main\main\AntForestPort-v4.0.12-ci.dylib"
data = open(p, "rb").read()
out = []
# crude UTF-16LE string extraction: sequences of >=4 chars where chars are printable CJK/ascii
cur = []
start = None
i = 0
n = len(data)
def good(cp):
    if 0x20 <= cp <= 0x7e:
        return True
    if 0x4e00 <= cp <= 0x9fff:
        return True
    if 0x3000 <= cp <= 0x303f:
        return True
    if 0xff00 <= cp <= 0xffef:
        return True
    return False
while i + 1 < n:
    cp = data[i] | (data[i+1] << 8)
    if good(cp):
        if start is None:
            start = i
        cur.append(chr(cp))
        i += 2
    else:
        if cur and len(cur) >= 4:
            s = "".join(cur)
            out.append((start, s))
        cur = []
        start = None
        i += 2
if cur and len(cur) >= 4:
    out.append((start, "".join(cur)))
for off, s in out:
    if any(k in s for k in ["能量雨", "加载", "loading", "立即", "雨", "开始", "开启", "失败"]):
        print(hex(off), repr(s))
print("TOTAL", len(out))
open(r"E:\Downloads\AntForestTrollFools-main\main\AlipayHelp\capture\ustrings-v4012.txt", "w", encoding="utf-8").write("\n".join(f"{hex(o)}\t{s}" for o, s in out))
