"""Replay the final 58 evidence-backed translations onto the built sources.

Usage:
    python tools/apply_remaining.py            # apply everything (idempotent)
    python tools/apply_remaining.py --check    # dry run, report what would change

`remaining_bodies.BODIES` maps (target, sign, selector) -> whole method body.
A body of None deletes a generator stub that the dylib never had with that
+/- scope.  Three '+' bodies are new: they are appended before the final @end.

The replayer also:
  * injects the imports the new bodies need (AFP33Support.h et al.),
  * removes the stale `static id _noteRpcSent_*` declarations,
  * mirrors every changed method signature into the matching generated .h,
    so UIKit's NSInteger/BOOL/NSTimeInterval parameters agree with the .m.
"""
import argparse
import re
import sys
from collections import defaultdict
from pathlib import Path

CASE = Path(__file__).resolve().parents[1]
REBUILD = CASE / "rebuild"
sys.path.insert(0, str(CASE / "tools"))

from remaining_bodies import BODIES                       # noqa: E402
from translate_short_methods import selector_of, method_span  # noqa: E402

CLASSES = "RecoveredV3328/classes"
MGR = "antforest/AntForestManagerV3328Merged.m"

# Imports needed by the translated bodies.  -I flags in rebuild/Makefile make
# all of these resolvable from every compiled translation unit.
PREAMBLE = defaultdict(list)
for _f in ("AntForestExtModules.m", "AntForestHomePanel.m",
           "AntForestTaskListPanel.m", "AntForestGoddessPanel.m",
           "AntForestGoddessSettingsPanel.m"):
    PREAMBLE[f"{CLASSES}/{_f}"].append('#import "AFP33Support.h"')
PREAMBLE[MGR] += ['#import "AFP33Support.h"', '#import "AntForestExtModules.h"']
PREAMBLE[f"{CLASSES}/AntForestExtModules.m"].append('#import <objc/message.h>')
PREAMBLE[f"{CLASSES}/AntForestGoddessPanel.m"].append('#import "UIView+Toast.h"')
# CAGradientLayer / CALayer are QuartzCore symbols; UIKit's umbrella header does
# not guarantee their declarations, so import the framework explicitly.
for _f in ("AntForestHomePanel.m", "AntForestGoddessPanel.m"):
    PREAMBLE[f"{CLASSES}/{_f}"].append('#import <QuartzCore/QuartzCore.h>')

# The old generator emitted three untyped file-scope statics for noteRpcSent.
# The real method uses function-local typed statics, so these are stale.
STALE_STATICS = re.compile(r"^static id _noteRpcSent_\w+ = nil;.*$")

HEADER_FOR = {
    MGR: "antforest/AntForestManager.h",
    **{f"{CLASSES}/{n}.m": f"{CLASSES}/{n}.h" for n in (
        "AntForestExtModules", "AntForestHomePanel", "AntForestTaskListPanel",
        "AntForestGoddessPanel", "AntForestGoddessSettingsPanel")},
}


def decl_selector(line):
    """Like selector_of(), but accepts a header declaration ending in ';'."""
    m = re.match(r"^\s*([-+])\s*\([^)]*\)\s*(.*?)\s*[;{]", line)
    if not m:
        return None
    sign, rest = m.group(1), m.group(2)
    parts = re.findall(r"([A-Za-z_][A-Za-z0-9_]*)\s*:\s*\([^)]*\)", rest)
    if parts:
        return sign, ":".join(parts) + ":"
    m2 = re.match(r"\s*([A-Za-z_][A-Za-z0-9_]*)", rest)
    return sign, (m2.group(1) if m2 else rest.strip())


def declaration_of(body):
    first = body.splitlines()[0].strip()
    return first.rstrip("{ ").rstrip() + ";"


def ensure_preamble(rel, lines):
    changed = False
    for imp in PREAMBLE.get(rel, []):
        if any(imp in l for l in lines):
            continue
        pos = max((i for i, l in enumerate(lines) if l.startswith("#import")), default=-1)
        lines.insert(pos + 1, imp + "\n")
        changed = True
    return changed


def strip_stale_statics(lines):
    kept = [l for l in lines if not STALE_STATICS.match(l.rstrip("\n"))]
    return kept, len(kept) != len(lines)


def sync_header(rel, signature_changes, check=False):
    """Mirror changed signatures into the generated header."""
    hp = HEADER_FOR.get(rel)
    if not hp or not signature_changes:
        return 0
    path = REBUILD / hp
    if not path.exists():
        return 0
    lines = path.read_text(encoding="utf-8", errors="ignore").splitlines(keepends=True)
    count = 0
    for key, new_decl in signature_changes.items():
        sign, sel = key
        for i, line in enumerate(lines):
            if decl_selector(line) == (sign, sel) and line.strip() != new_decl:
                if not check:
                    lines[i] = new_decl + "\n"
                count += 1
                print(f"  header      {hp}: {sign}{sel} -> {new_decl}")
                break
    if count and not check:
        path.write_text("".join(lines), encoding="utf-8")
    return count


def apply_file(rel, entries, check=False, force=False):
    p = REBUILD / rel
    lines = p.read_text(encoding="utf-8", errors="ignore").splitlines(keepends=True)
    changed_preamble = ensure_preamble(rel, lines)
    lines, changed_statics = strip_stale_statics(lines)

    jobs, appends = [], []
    for (sign, sel), key in entries:
        body = BODIES[key]
        hit = None
        for i, line in enumerate(lines):
            if selector_of(line) == (sign, sel):
                hit = i
                break
        if hit is None:
            if body is None:
                print(f"  skip (already deleted)   {rel} {sign}{sel}")
                continue
            # A brand-new '+' method: append before the implementation's @end.
            appends.append((sign, sel, key, body))
            continue
        end = method_span(lines, hit)
        old = "".join(lines[hit:end + 1])
        if "AFP33 M" in old and not force:
            print(f"  skip (already translated) {rel} {sign}{sel}")
            continue
        jobs.append((hit, end, sign, sel, key, body))

    signature_changes = {}
    for hit, end, sign, sel, key, body in jobs:
        if body is not None:
            signature_changes[(sign, sel)] = declaration_of(body)
    if not check:
        sync_header(rel, signature_changes, check=False)
    else:
        sync_header(rel, signature_changes, check=True)

    for hit, end, sign, sel, key, body in sorted(jobs, key=lambda x: -x[0]):
        replacement = "\n" if body is None else body + "\n"
        if not check:
            lines[hit:end + 1] = [replacement]
        print(f"  {'deleted  ' if body is None else 'translated'} {rel} {sign}{sel}")

    for sign, sel, key, body in appends:
        if not check:
            at = max(i for i, l in enumerate(lines) if l.strip() == "@end")
            lines[at:at] = ["\n", body, "\n"]
        print(f"  added     {rel} {sign}{sel}")

    if not check and (jobs or appends or changed_preamble or changed_statics):
        p.write_text("".join(lines), encoding="utf-8")
    if changed_preamble:
        print(f"  imports   {rel}: +{len(PREAMBLE.get(rel, []))}")
    if changed_statics:
        print(f"  cleanup   {rel}: removed stale _noteRpcSent_* statics")
    return len(jobs) + len(appends)


BAD_LITERAL = re.compile(r'@"@"|"@"')
UNRESOLVED = re.compile(r'\$k\d+')


def validate_written_files(targets):
    """Regression gate for the bug that broke CI run 46836676742.

    `$k<N>` placeholders render as *complete* ObjC string literals; wrapping
    one in another pair of quotes yields `@"@"text""` and a cascade of parse
    errors.  Only the files this replayer writes are scanned — the untouched
    skeleton legitimately contains `@"@"` (XMLReader.m).
    """
    bad = []
    for rel in sorted(targets):
        text = (REBUILD / rel).read_text(encoding="utf-8", errors="ignore")
        for n, line in enumerate(text.splitlines(), 1):
            if BAD_LITERAL.search(line) or UNRESOLVED.search(line):
                bad.append(f"{rel}:{n}: {line.strip()[:100]}")
    if bad:
        raise RuntimeError("malformed ObjC literals / unresolved constant placeholders:\n  "
                           + "\n  ".join(bad[:20]))


# Product identity for THIS rebuilt project.  Applied here, in the final pass of
# the documented replay chain, so re-running translate_all.py / integrate_manager.py
# cannot silently restore the source binary's log tags.  Evidence-derived data
# paths (/var/mobile/Documents/AntForestPort, afp_log_latest.txt) and evidence
# comments stay untouched on purpose: they describe the binary we reverse-engineered.
BRAND_FILES = (MGR, "PortEntryV3328Merged.m")
BRAND_MAP = (
    ("[AntForestPort]", "[alipayHelp]"),
    ("# AntForestPort 日志", "# alipayHelp 日志"),
    ("AntForestPort-Ocean 收取日志", "alipayHelp 收取日志"),
)


def apply_product_brand():
    touched = 0
    for rel in BRAND_FILES:
        p = REBUILD / rel
        if not p.exists():
            continue
        text = p.read_text(encoding="utf-8", errors="ignore")
        new = text
        for old, repl in BRAND_MAP:
            new = new.replace(old, repl)
        if new != text:
            p.write_text(new, encoding="utf-8")
            touched += 1
    return touched


def enforce_rain_guard():
    """Fail loudly if the 能量雨 loading fix was dropped by a regeneration/merge.

    The guard lives in `portentry_overlay.py`; `--apply` re-inserts the hunks
    whose anchors survived, and raises if a merge rewrote them away.
    """
    import portentry_overlay
    rc = portentry_overlay.main(["--apply", "--quiet"])
    if rc != 0:
        raise RuntimeError(
            "能量雨修复锚点缺失且无法自动恢复，生成链中止（见 rebuild/V4012-MERGE.md）"
        )
    print("energy-rain guard: ok (检测/标记/回包透传/af_silent 收窄/异常兜底 全部在位)")

    # v4.0.12 融合层：Manager 侧的接线/文案/黑名单不能被重生成静默冲掉。
    import manager_v4_guard
    if manager_v4_guard.main([]) != 0:
        raise RuntimeError(
            "v4.0.12 Manager 侧锚点缺失（dispatchResponse 接线 / 海洋黑名单 / C 原型 / AFV4Modules 导入），"
            "生成链中止（见 rebuild/V4012-MERGE.md）"
        )


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--check", action="store_true")
    ap.add_argument("--force", action="store_true",
                    help="re-apply every body even if it is already translated")
    a = ap.parse_args()
    by_file = defaultdict(list)
    for (rel, sign, sel), body in BODIES.items():
        by_file[rel].append(((sign, sel), (rel, sign, sel)))
    total = 0
    for rel in sorted(by_file):
        print(f"=== {rel} ({len(by_file[rel])} entries)")
        if a.check and not (REBUILD / rel).exists():
            raise RuntimeError(f"missing target {rel}")
        total += apply_file(rel, by_file[rel], check=a.check, force=a.force)
    print(f"{'would change' if a.check else 'changed'}: {total} method blocks; "
          f"BODIES={len(BODIES)}")
    if not a.check:
        branded = apply_product_brand()
        validate_written_files(by_file)
        print(f"product brand: alipayHelp 3.5.0 ({branded} files updated)")
        print("literal gate: clean (no nested literals, no unresolved $k placeholders)")
        enforce_rain_guard()


if __name__ == "__main__":
    main()
