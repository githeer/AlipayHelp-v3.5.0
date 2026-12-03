"""Merge restored v3.3.28 AntForestManager methods into the skeleton implementation."""
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1] / "rebuild"
SKEL = ROOT / "antforest" / "AntForestManager.m"
REST = ROOT / "ManagerRestored" / "AntForestManager.m"
OUT = ROOT / "antforest" / "AntForestManagerV3328Merged.m"

SKIP_SELECTORS = {"_cxx_destruct:0"}


def method_key(line: str) -> str | None:
    m = re.match(r"^\s*-\s*\([^)]*\)\s*([A-Za-z_][A-Za-z0-9_]*)", line)
    if not m:
        return None
    return f"{m.group(1)}:{line.count(':')}"


skel_text = SKEL.read_text(encoding="utf-8", errors="ignore")
rest_text = REST.read_text(encoding="utf-8", errors="ignore")
skel_keys = {k for line in skel_text.splitlines() if (k := method_key(line))}

lines = rest_text.splitlines()
impl_idx = next(i for i, l in enumerate(lines) if l.startswith("@implementation"))
end_idx = max(i for i, l in enumerate(lines) if l.strip() == "@end")
body = lines[impl_idx + 1:end_idx]

# static declarations from the restored file (file/class scope, before @implementation)
static_lines = [l for l in lines[:impl_idx] if l.startswith("static ") or l.startswith("// TODO: 类型待确认")]

starts = [i for i, l in enumerate(body) if method_key(l)]
blocks = []
for n, start in enumerate(starts):
    stop = starts[n + 1] if n + 1 < len(starts) else len(body)
    key = method_key(body[start])
    if key in skel_keys or key in SKIP_SELECTORS:
        continue
    # include the immediately preceding #pragma mark / comment block
    prefix = start
    while prefix > 0 and (body[prefix - 1].lstrip().startswith("#pragma") or body[prefix - 1].lstrip().startswith("//")):
        prefix -= 1
    blocks.extend(body[prefix:stop])

addition = "\n".join(static_lines + [""] + blocks).rstrip() + "\n"
pos = skel_text.rfind("\n@end")
if pos == -1:
    raise SystemExit("skeleton @end not found")
merged = skel_text[:pos] + "\n\n// ===== v3.3.28-ci restored methods (GPLv3) =====\n" + addition + skel_text[pos:]
OUT.write_text(merged, encoding="utf-8")
print(f"wrote {OUT}")
print(f"added methods: {len([k for k in {method_key(body[i]) for i in starts} if k and k not in skel_keys and k not in SKIP_SELECTORS])}")
