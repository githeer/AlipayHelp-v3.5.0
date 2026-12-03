import re, sys
p = r"E:\Downloads\AntForestTrollFools-main\main\AntForestPort-v4.0.12-ci.dylib"
data = open(p, "rb").read()

def find(term):
    idx = 0
    hits = []
    b = term.encode()
    while True:
        i = data.find(b, idx)
        if i < 0:
            break
        hits.append(i)
        idx = i + 1
    return hits

for t in ["startEnergyRain", "energyRain", "EnergyRain", "loading", "Loading", "showLoading", "稍等", "能量雨", "立即开启", "金球", "雨滴"]:
    hs = find(t)
    print(t, len(hs), [hex(h) for h in hs[:12]])

# context around startEnergyRain hits
for h in find("startEnergyRain")[:20]:
    print("CTX", hex(h), data[max(0, h-120):h+160].decode("utf-8", "replace").replace("\n", " "))
