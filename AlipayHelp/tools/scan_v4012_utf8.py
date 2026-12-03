import re, sys

p = r"E:\Downloads\AntForestTrollFools-main\main\AlipayHelp\AntForestPort-v4.0.12-ci.dylib"
data = open(p, 'rb').read()

# printable runs: printable ascii + utf8 multibyte, keep runs >= 4 bytes
runs = re.findall(rb"[ -~\x80-\xff]{4,}", data)
pats = ["能量雨", "加载", "loading", "Loading", "稍等", "雨滴", "energy", "Energy", "rain", "Rain", "startEnergy", "ENERGYRAIN", "4.0.12", "版本", "Goddess", "goddess"]

out = []
for r in runs:
    try:
        t = r.decode('utf-8')
    except Exception:
        continue
    if any(q in t for q in pats):
        if t not in out:
            out.append(t)
print("count", len(out))
for t in out[:400]:
    print(repr(t))
