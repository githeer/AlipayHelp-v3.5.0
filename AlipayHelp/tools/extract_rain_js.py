import re

src = open('rebuild/PortEntry.m', encoding='utf-8').read()
i = src.find('__antForestRainCollectorHook')
a = src.rfind('@"', 0, i)
j = a + 2
out = []
while j < len(src):
    c = src[j]
    if c == '\\':
        out.append(src[j:j + 2])
        j += 2
        continue
    if c == '"':
        break
    out.append(c)
    j += 1
s = ''.join(out).replace('\\"', '"').replace('\\\\', '\\')
open('capture/energyrain-script-src.js', 'w', encoding='utf-8').write(s)

b = open('AntForestPort-v4.0.12-ci.dylib', 'rb').read()
k = b.find(b'__antForestRainCollectorHook=1')
st = b.rfind(b'\x00', 0, k) + 1
en = b.find(b'\x00', k)
t = b[st:en].decode('utf-8', 'replace')
open('capture/energyrain-script-bin.js', 'w', encoding='utf-8').write(t)
print('src', len(s), 'bin', len(t), 'identical', s == t)
