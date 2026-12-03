import re, sys

p = r"E:\Downloads\AntForestTrollFools-main\main\AlipayHelp\AntForestPort-v4.0.12-ci.dylib"
data = open(p, 'rb').read()
strs = re.findall(rb"[ -~]{5,}", data)
pats = [b"antforest", b"alipayhelp", b"4.0.12", b"energyrain", b"68687791", b"68687130", b"startenergyrain", b"rain.html"]
seen = []
for s in strs:
    low = s.lower()
    if any(q in low for q in pats):
        t = s.decode('ascii', 'replace')
        if t not in seen:
            seen.append(t)
print("matches:", len(seen))
for t in seen:
    print(t)
