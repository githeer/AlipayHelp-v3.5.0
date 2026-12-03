import os
p = r"E:\Downloads\AntForestTrollFools-main\main\AntForestPort-v4.0.12-ci.dylib"
data = open(p, "rb").read()
print("size", len(data), os.path.getsize(p))
for enc in ["utf-8", "utf-16-le", "gbk"]:
    for t in ["能量雨", "自动能量雨", "立即开启", "稍等片刻"]:
        try:
            b = t.encode(enc)
        except Exception as e:
            print(enc, t, "enc-fail", e); continue
        print(enc, t, data.count(b))
