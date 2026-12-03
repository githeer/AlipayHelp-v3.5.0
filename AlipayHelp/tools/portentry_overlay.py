#!/usr/bin/env python3
"""Energy-rain (能量雨) loading fix guard for the PortEntry sources.

Why this exists
---------------
The 4.0.12 merge / any future re-translation may replace `PortEntryV3328Merged.m`
(or `PortEntry.m`) wholesale.  The energy-rain fix is small but load-bearing:
without it the rain page's bridge responses are clobbered and the H5 page stays
on its loading screen forever.  A silent loss of that fix is very hard to spot,
so this tool turns it into a hard failure of the generation chain.

Modes
-----
    python tools/portentry_overlay.py --check   # verify only (default), exit 1 if missing
    python tools/portentry_overlay.py --apply   # verify, then re-insert the missing hunks
    python tools/portentry_overlay.py --apply --quiet

`--apply` only re-inserts hunks whose anchor text is still present.  When a
future merge rewrote the surrounding function the anchors are gone and the tool
fails loudly instead of guessing -- that is intentional.
"""
from __future__ import annotations

import argparse
import sys
from pathlib import Path

REBUILD = Path(__file__).resolve().parents[1] / "rebuild"
TARGETS = ("PortEntryV3328Merged.m", "PortEntry.m")

# --------------------------------------------------------------------------- #
# verification
# --------------------------------------------------------------------------- #
# name -> (required literals, forbidden literals)
CHECKS = {
    "rain-helpers": (
        [
            "static const void *RainPageBridgeKey = &RainPageBridgeKey;",
            "static BOOL isEnergyRainOperation(NSString *operation) {",
            "static BOOL isRainPageBridge(id bridge) {",
        ],
        [],
    ),
    "rain-detect-tokens": (
        ['containsString:@"2021005113684028"', 'containsString:@"sljyd"'],
        [],
    ),
    "rain-request-mark": (
        [
            "if (isEnergyRainOperation(extractedOp)) {",
            "objc_setAssociatedObject(self, RainPageBridgeKey, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC);",
            'recordStage:[NSString stringWithFormat:@"能量雨',
        ],
        [],
    ),
    "rain-response-passthrough": (
        [
            "if (isRainPageBridge(self)) {",
            "isForestHomeURL(rainUrl)",
        ],
        [],
    ),
    "silent-clobber-narrowed": (
        ['[respId hasPrefix:@"rpc_af_silent_"]'],
        # the pre-fix broad match turned page-side silent RPC replies into an
        # empty success payload -- that is exactly what froze the rain page.
        ['[respId containsString:@"af_silent_"]'],
    ),
    "response-forwarding-is-exception-safe": (
        [
            "} @catch (NSException *e) {",
            "transformResponseData exception",
        ],
        [],
    ),
}

# --------------------------------------------------------------------------- #
# best-effort re-application (only used by --apply, and only if anchors survive)
# --------------------------------------------------------------------------- #
HELPERS_ANCHOR = """static BOOL isEnergyRainURL(NSURL *url) {
    return isEnergyRain(url, nil);
}
"""
HELPERS_BLOCK = """static BOOL isEnergyRainURL(NSURL *url) {
    return isEnergyRain(url, nil);
}

// 能量雨页面桥标记：页面初始化 RPC（queryEnergyRainHome / startEnergyRain …）一旦在请求侧被识别，
// 就把该 bridge 标记为能量雨页面。此后所有回包必须 100% 透传，插件不得做任何改写/启发式，
// 否则页面初始化 RPC 的回包会被 af_silent_ 改写或森林启发式截断，页面永久停在 loading。
static const void *RainPageBridgeKey = &RainPageBridgeKey;

static BOOL isEnergyRainOperation(NSString *operation) {
    if (!operation.length) return NO;
    NSString *lower = [operation lowercaseString];
    return [lower containsString:@"energyrain"] || [lower containsString:@"energy_rain"] || [lower containsString:@"sljyd"];
}

static BOOL isRainPageBridge(id bridge) {
    return bridge && objc_getAssociatedObject(bridge, RainPageBridgeKey) != nil;
}
"""
MARK_ANCHOR = """                    [AntForestManager sharedInstance].lastRpcOperationType = [extractedOp copy];"""
MARK_BLOCK = """                    [AntForestManager sharedInstance].lastRpcOperationType = [extractedOp copy];
                    if (isEnergyRainOperation(extractedOp)) {
                        BOOL wasMarked = isRainPageBridge(self);
                        objc_setAssociatedObject(self, RainPageBridgeKey, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
                        if (!wasMarked) {
                            [[AntForestManager sharedInstance] recordStage:[NSString stringWithFormat:@"能量雨 · 检测到页面 RPC：%@", extractedOp]];
                        }
                    }
"""
PASS_ANCHOR = """static id portTransformResponseData(id self, SEL _cmd, id value) {
    id controller = forestControllerForBridge(self);
    if (isEnergyRain(nil, controller)) {"""
PASS_BLOCK = """static id portTransformResponseData(id self, SEL _cmd, id value) {
    if (isRainPageBridge(self)) {
        // 只有“非森林首页”的能量雨页面桥才完全透传：森林首页可能因一次 energyRain 探测请求被误标记，
        // 不能因此丢掉首页的自动化处理；而真正的能量雨页面（URL 不是森林首页）必须 100% 透传回包。
        id rainController = forestControllerForBridge(self);
        NSURL *rainUrl = [rainController respondsToSelector:@selector(url)] ? [rainController url] : nil;
        if (!rainUrl) {
            NSString *rainUrlStr = [[AntForestManager sharedInstance] effectiveUrlForBridge:self];
            if (rainUrlStr.length) rainUrl = [NSURL URLWithString:rainUrlStr];
        }
        if (!rainUrl || !isForestHomeURL(rainUrl)) {
            if (originalTransformResponseData) {
                return originalTransformResponseData(self, _cmd, value);
            }
            return value;
        }
    }
"""
PATCHES = (
    ("rain-helpers", HELPERS_ANCHOR, HELPERS_BLOCK),
    ("rain-request-mark", MARK_ANCHOR, MARK_BLOCK),
    ("rain-response-passthrough", PASS_ANCHOR, PASS_BLOCK),
)


def check_text(text: str):
    failures = []
    for name, (required, forbidden) in CHECKS.items():
        missing = [lit for lit in required if lit not in text]
        present_forbidden = [lit for lit in forbidden if lit in text]
        if missing or present_forbidden:
            failures.append((name, missing, present_forbidden))
    return failures


def apply_text(text: str):
    applied = []
    for name, old, new in PATCHES:
        if old in text and new not in text:
            text = text.replace(old, new, 1)
            applied.append(name)
    return text, applied


def process(path: Path, do_apply: bool, quiet: bool):
    text = path.read_text(encoding="utf-8")
    failures = check_text(text)
    applied = []
    if do_apply and failures:
        new_text, applied = apply_text(text)
        if applied:
            path.write_text(new_text, encoding="utf-8")
            text = new_text
            failures = check_text(text)
    if failures:
        print(f"[RAIN-GUARD] FAILED {path.name}")
        for name, missing, forbidden in failures:
            if missing:
                print(f"  - {name}: missing {missing}")
            if forbidden:
                print(f"  - {name}: forbidden {forbidden}")
        return False
    if not quiet:
        extra = f" (re-applied: {', '.join(applied)})" if applied else ""
        print(f"[RAIN-GUARD] ok {path.name}{extra}")
    return True


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--apply", action="store_true", help="re-insert missing hunks when anchors survive")
    ap.add_argument("--check", action="store_true", help="verify only (default)")
    ap.add_argument("--quiet", action="store_true")
    args = ap.parse_args(argv)
    do_apply = bool(args.apply)
    ok = True
    for name in TARGETS:
        path = REBUILD / name
        if not path.exists():
            print(f"[RAIN-GUARD] missing file: {path}")
            ok = False
            continue
        ok = process(path, do_apply, args.quiet) and ok
    if not ok:
        print(
            "[RAIN-GUARD] 能量雨修复被覆盖或结构已变。请对照 rebuild/V4012-MERGE.md 里的\n"
            "  “能量雨修复锚点”一节恢复后再继续；生成链在这种情况下应当失败而不是静默产出。"
        )
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
