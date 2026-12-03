"""Extract the injected energy-rain collector script from the ObjC string literal.

Usage (repo root = AlipayHelp/):
    python tools/extract_rain_js.py

Writes:
    capture/energyrain-script-src.js  -- the literal currently compiled into PortEntry (v2)
    capture/energyrain-script-bin.js  -- the original literal found in AntForestPort-v4.0.12-ci.dylib

`identical` is expected to be False after the v2 collector rewrite; the bin copy stays as
evidence of what 4.0.12 shipped.
"""

import io


def extract_literal(path):
    s = io.open(path, encoding="utf-8").read()
    key = 'NSString *script = @"'
    i = s.find(key)
    if i < 0:
        return None
    j = i + len(key)
    out = []
    while j < len(s):
        ch = s[j]
        if ch == "\\":
            out.append(s[j + 1])
            j += 2
            continue
        if ch == '"':
            break
        out.append(ch)
        j += 1
    return "".join(out)


src = extract_literal("rebuild/PortEntryV3328Merged.m") or extract_literal("rebuild/PortEntry.m")
if not src:
    raise SystemExit("no script literal found in PortEntry sources")
io.open("capture/energyrain-script-src.js", "w", encoding="utf-8", newline="\n").write(src)

b = open("AntForestPort-v4.0.12-ci.dylib", "rb").read()
k = b.find(b"__antForestRainCollectorHook=1")
if k < 0:
    raise SystemExit("binary marker not found")
st = b.rfind(b"\x00", 0, k) + 1
en = b.find(b"\x00", k)
t = b[st:en].decode("utf-8", "replace")
io.open("capture/energyrain-script-bin.js", "w", encoding="utf-8", newline="\n").write(t)

print("src", len(src), "bin", len(t), "identical", src == t)
