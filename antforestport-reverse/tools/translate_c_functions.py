"""Rebuild all v3.3.28 C functions as compilable, evidence-bearing stubs.

Every symbol in the arm64 symtab (kind='c') gets a compilable definition with
a unique `afp33_c_<addr>` name so it can never collide with the skeleton's
own symbols (block helpers, objc stubs, etc.).  The verbatim Ghidra
pseudocode is kept as a comment; where Ghidra failed, the stub is explicitly
marked `pseudocode-missing`.

Output: rebuild/RecoveredV3328/c-functions/rec_XX.m + manifest.json

These files use the .m extension (pure C bodies are valid Objective-C) so the
existing `-fobjc-arc` clang flags apply without unused-argument warnings.
"""
import json
import re
from pathlib import Path

CASE = Path(__file__).resolve().parents[1]
TARGETS = CASE / "capture" / "decompile-targets.json"
CFUNC_DIR = CASE / "capture" / "decompiled-arm64" / "c-functions"
OUTDIR = CASE / "rebuild" / "RecoveredV3328" / "c-functions"
MANIFEST = OUTDIR / "manifest.json"
PER_FILE = 220

OUTDIR.mkdir(parents=True, exist_ok=True)

# Ghidra used two naming schemes:
#   1) <8-hex-addr>_____<mangled-name>.c   (block helpers, thunks)
#   2) <function-name>.c                    (named C functions)
def norm(s: str) -> str:
    """Normalise a symbol name the way Ghidra normalised it into a filename.

    `objc_msgSend$setLotteryBridge:` -> `objc_msgSend_setLotteryBridge_`
    `__copy_helper_block_e8_32s40s`   -> `copy_helper_block_e8_32s40s`
    """
    return re.sub(r"[^A-Za-z0-9]+", "_", s).strip("_").lower()


by_addr = {}
by_name = {}
for p in CFUNC_DIR.glob("*.c"):
    m = re.match(r"^([0-9a-fA-F]{8})_+", p.name)
    if m:
        by_addr[int(m.group(1), 16)] = p
        rest = p.name[m.end():]
        by_name.setdefault(norm(rest.removesuffix(".c")), p)
    else:
        by_name.setdefault(norm(p.stem), p)


def find_pseudocode(t):
    try:
        addr = int(t["address"], 16)
    except ValueError:
        addr = None
    if addr is not None and addr in by_addr:
        return by_addr[addr]
    n = norm(t["name"])
    if n in by_name:
        return by_name[n]
    return None

targets = json.loads(TARGETS.read_text(encoding="utf-8"))["targets"]
c_targets = [t for t in targets if t.get("kind") == "c"]
print(f"C targets: {len(c_targets)}, pseudocode files: {len(by_addr)}")

records = []
matched = 0
for t in c_targets:
    addr_s = t["address"]
    f = find_pseudocode(t)
    if f:
        matched += 1
    records.append({
        "address": addr_s,
        "original_name": t["name"],
        "stub_symbol": f"afp33_c_{addr_s}",
        "evidence": str(f.relative_to(CASE)).replace("\\", "/") if f else None,
        "pseudocode": f.read_text(encoding="utf-8", errors="ignore") if f else None,
    })

print(f"with pseudocode: {matched}, missing: {len(records) - matched}")

# split into compilable units
chunks = [records[i:i + PER_FILE] for i in range(0, len(records), PER_FILE)]
written = []
for idx, chunk in enumerate(chunks):
    lines = [
        "// AFP33 v3.3.28-ci C-function recovery (GPLv3)",
        f"// chunk {idx + 1}/{len(chunks)} — {len(chunk)} symbols.",
        "// Structural stubs only: verbatim Ghidra pseudocode is kept as comments.",
        "// Unique afp33_c_<addr> names guarantee no collision with the skeleton.",
        "",
    ]
    for r in chunk:
        lines += [
            f"// ---- {r['address']} | {r['original_name']} ----",
            f"// evidence: {r['evidence'] or 'Ghidra decompilation failed (no pseudocode)' }",
        ]
        if r["pseudocode"]:
            for l in r["pseudocode"].splitlines():
                lines.append("// " + l.rstrip() if l.strip() else "//")
        else:
            lines.append("// (no pseudocode: objc_msgSend stub / thunk / empty function body)")
        lines += [
            f"void {r['stub_symbol']}(void) {{",
            "    // TODO: structural stub — behaviour not recovered.",
            "}",
            "",
        ]
    out = OUTDIR / f"rec_{idx:02d}.m"
    out.write_text("\n".join(lines) + "\n", encoding="utf-8")
    written.append(str(out.relative_to(CASE / "rebuild")).replace("\\", "/"))

manifest = {
    "source": "capture/decompile-targets.json + capture/decompiled-arm64/c-functions/",
    "license": "GPLv3 (Sesame-GR fusion)",
    "note": "Symbol-complete but structural; stubs do not reproduce behaviour.",
    "total_c_targets": len(records),
    "with_pseudocode": matched,
    "without_pseudocode": len(records) - matched,
    "files": written,
    "functions": [{k: r[k] for k in ("address", "original_name", "stub_symbol", "evidence")} for r in records],
}
MANIFEST.write_text(json.dumps(manifest, indent=2, ensure_ascii=False), encoding="utf-8")
print("files:", written)
