"""Replayable, evidence-backed manual translations for the short stub methods.

The full-recovery generators (translate_manager.py / translate_all.py) emit
structural stubs.  This file keeps the *human* sentence-by-sentence translations
in one auditable place and applies them to the built sources.  Re-running a
generator never loses them: run `python tools/translate_short_methods.py --all`.

Usage:
    python tools/translate_short_methods.py --batch 1
    python tools/translate_short_methods.py --batch 2
    python tools/translate_short_methods.py --all

Each entry is (relative_target, sign, selector, new_body).  `new_body` is None
=> delete the whole method block (used for a wrongly emitted instance method).
"""
import argparse
import re
from pathlib import Path

CASE = Path(__file__).resolve().parents[1]
REBUILD = CASE / "rebuild"

MGR = "antforest/AntForestManagerV3328Merged.m"
EXT = "RecoveredV3328/classes/AntForestExtModules.m"
GOD = "RecoveredV3328/classes/AntForestGoddessSettingsPanel.m"
TASK = "RecoveredV3328/classes/AntForestTaskListPanel.m"

# ---------------------------------------------------------------------------
# Batch 1 — 15 L2 property(copy) setters.
# Ghidra shows _objc_setProperty_nonatomic_copy was inlined to
#   *(ID *)(self + OFF) = param_3;
# The ivars are already declared explicitly in AntForestManager.h, so a
# hand-written setter does NOT suppress auto-synthesis of the other properties.
# ---------------------------------------------------------------------------
SETTERS = [
    ("setAiFishH5Url",              "0xd5e00", "0x110", "_aiFishH5Url"),
    ("setBridgeProbeHandler",       "0xd5554", "0x88",  "_bridgeProbeHandler"),
    ("setFarmH5Url",                "0xd5eb4", "0x120", "_farmH5Url"),
    ("setLastCleanedOceanUserId",   "0xd5768", "0xc0",  "_lastCleanedOceanUserId"),
    ("setLastManorAnimalId",        "0xd65b0", "0x160", "_lastManorAnimalId"),
    ("setLastManorFeedStatus",      "0xd53cc", "0x50",  "_lastManorFeedStatus"),
    ("setLastManorManureCollectDate", "0xd664c", "0x168", "_lastManorManureCollectDate"),
    ("setLastRpcOperationType",     "0xd67fc", "0x180", "_lastRpcOperationType"),
    ("setLastSilentRankCallbackId", "0xd6850", "0x188", "_lastSilentRankCallbackId"),
    ("setLotteryH5Url",             "0xd6064", "0x140", "_lotteryH5Url"),
    ("setManorH5Url",               "0xd655c", "0x158", "_manorH5Url"),
    ("setMonopolyH5Url",            "0xd5f68", "0x130", "_monopolyH5Url"),
    ("setOceanH5Url",               "0xd5d4c", "0x100", "_oceanH5Url"),
    ("setRewardTaskH5Url",          "0xd5500", "0x80",  "_rewardTaskH5Url"),
    ("setRewardTaskStartTime",      "0xd6190", "0x148", "_rewardTaskStartTime"),
]

BATCH1 = []
for name, addr, off, ivar in SETTERS:
    BATCH1.append((MGR, "-", name + ":", f"""- (void){name}:(id)a0 {{
    // AFP33 M | addr {addr} | property(copy) setter; ivar {ivar} @ self+{off}
    // evidence: capture/decompiled-arm64/objc-methods/AntForestManager/{name}_.c
    // 原文: *(ID *)(self + {off}) = param_3;  (_objc_setProperty_nonatomic_copy)
    {ivar} = [a0 copy];
}}"""))

# ---------------------------------------------------------------------------
# Batch 2 — newly recovered classes + cleanup of a wrongly scoped stub.
# ---------------------------------------------------------------------------
BATCH2 = [
    (EXT, "+", "shared", """+ (id)shared {
    // AFP33 M | addr 0xd739c | +[AntForestExtModules shared]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/shared.c
    // 原文: dispatch_once(&_shared_once, ___block_literal_global); return _shared_inst;
    static AntForestExtModules *inst = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        inst = [[AntForestExtModules alloc] init];
    });
    return inst;
}"""),

    (EXT, "-", "init", """- (id)init {
    // AFP33 M | addr 0xd7464 | -[AntForestExtModules init]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/init.c
    // 原文: [super init] 后依次构造 1 个 NSMapTable + 3 个 NSMutableDictionary，
    //       并把 +0x8 处的 BOOL 清零。ivar 偏移与 AntForestExtModules.h 一致。
    self = [super init];
    if (self) {
        _iv_0x10 = [NSMapTable strongToWeakObjectsMapTable];
        _iv_0x18 = [NSMutableDictionary dictionary];
        _iv_0x20 = [NSMutableDictionary dictionary];
        _iv_0x28 = [NSMutableDictionary dictionary];
        _blindTrigger = NO;
    }
    return self;
}"""),

    (EXT, "+", "allModuleIds", """+ (id)allModuleIds {
    // AFP33 M | addr 0xd75e4 | +[AntForestExtModules allModuleIds]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/allModuleIds.c
    // 原文: return _AFXExtOrder();  —— 0xd7608 处 dispatch_once 初始化的 __NSConstantArray。
    // 数组元素（模块 id 顺序）无法从 __objc_arrayobj 常量段完整取证；这里按二进制中
    // 8 个 enableModuleXxx 开关对应的模块 id 给出等价集合，语义（单例常量数组）一致。
    static NSArray *order = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        order = @[@"antstall", @"dodo", @"goldenbean", @"loanpromo",
                  @"neverland", @"reading", @"sesame", @"sports"];
    });
    return order;
}"""),

    (EXT, "-", "blindTrigger", """- (BOOL)blindTrigger {
    // AFP33 M | addr 0xdb120 | -[AntForestExtModules blindTrigger]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/blindTrigger.c
    // 原文: return *(byte *)(self + 8) & 1;   (OBJC_IVAR_$_..._blindTrigger @ 0x141c00)
    return _blindTrigger;
}"""),

    (EXT, "-", "setBlindTrigger:", """- (void)setBlindTrigger:(BOOL)a0 {
    // AFP33 M | addr 0xdb140 | -[AntForestExtModules setBlindTrigger:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/setBlindTrigger_.c
    // 原文: *(byte *)(self + 8) = (byte)param_3 & 1;
    _blindTrigger = a0 ? YES : NO;
}"""),

    (GOD, "-", "goddessClose", """- (id)goddessClose {
    // AFP33 M | addr 0x2e81c | -[AntForestGoddessSettingsPanel goddessClose]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/goddessClose.c
    // 原文: dismissViewControllerAnimated_completion_(self, 1, 0);
    [self dismissViewControllerAnimated:YES completion:nil];
    return nil;
}"""),

    (TASK, "-", "close", """- (id)close {
    // AFP33 M | addr 0x13dc0 | -[AntForestTaskListPanel close]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/close.c
    // 原文: dismissViewControllerAnimated_completion_(self, 1, 0);
    [self dismissViewControllerAnimated:YES completion:nil];
    return nil;
}"""),

    # 原 dylib 只有 +[AntForestManager sharedLock] (0x4f904)，骨架已实现
    # + (NSLock*)sharedLock。生成器误产了一个 - (id)sharedLock 实例方法占位，删除。
    (MGR, "-", "sharedLock", None),
]

# ---------------------------------------------------------------------------
# Batch 3 — the 10 genuinely short (17..19 line) decompilations at the head of
# the corrected queue.  Every entry is a sentence-by-sentence translation of
# capture/decompiled-arm64/objc-methods/... .c; ARC makes the injected
# objc_retain/objc_release pairs implicit, so they are not re-emitted.
# ---------------------------------------------------------------------------
GODPANEL = "RecoveredV3328/classes/AntForestGoddessPanel.m"
HOMEPANEL = "RecoveredV3328/classes/AntForestHomePanel.m"
GODSETTINGS = "RecoveredV3328/classes/AntForestGoddessSettingsPanel.m"
TASKPANEL_R = "RecoveredV3328/classes/AntForestTaskListPanel.m"
EXT_R = "RecoveredV3328/classes/AntForestExtModules.m"

BATCH3 = [
    (GODPANEL, "-", "closeSelf", """- (id)closeSelf {
    // AFP33 M | addr 0x2d350 | -[AntForestGoddessPanel closeSelf]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/closeSelf.c
    // 原文: self = timer(param_1); invalidate(self); release(self);
    //       dismissViewControllerAnimated_completion_(param_1, 1, 0);
    // timer getter 是 L1 精确还原（return _timer）；release 是 ARC 插入的临时对象释放。
    NSTimer *t = (NSTimer *)[self timer];
    [t invalidate];
    [self dismissViewControllerAnimated:YES completion:nil];
    return nil;
}"""),

    (HOMEPANEL, "-", "closeSelf", """- (id)closeSelf {
    // AFP33 M | addr 0x275ec | -[AntForestHomePanel closeSelf]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestHomePanel/closeSelf.c
    // 原文: self = timer(param_1); invalidate(self); release(self);
    //       dismissViewControllerAnimated_completion_(param_1, 1, 0);
    NSTimer *t = (NSTimer *)[self timer];
    [t invalidate];
    [self dismissViewControllerAnimated:YES completion:nil];
    return nil;
}"""),

    (GODPANEL, "-", "openSettings", """- (id)openSettings {
    // AFP33 M | addr 0x2d3b8 | -[AntForestGoddessPanel openSettings]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/openSettings.c
    // 原文: alloc/init(AntForestGoddessSettingsPanel) -> UINavigationController initWithRootViewController:
    //       setModalPresentationStyle_(nav, 1); presentViewController_animated_completion_(self, nav, 1, 0);
    // 枚举 1 = UIModalPresentationPageSheet；completion 寄存器为 0 即 nil。
    UIViewController *root = [[AntForestGoddessSettingsPanel alloc] init];
    UINavigationController *nav = [[UINavigationController alloc] initWithRootViewController:root];
    nav.modalPresentationStyle = UIModalPresentationPageSheet;
    [self presentViewController:nav animated:YES completion:nil];
    return nil;
}"""),

    (HOMEPANEL, "-", "openSettings", """- (id)openSettings {
    // AFP33 M | addr 0x27c38 | -[AntForestHomePanel openSettings]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestHomePanel/openSettings.c
    // 原文: alloc/init(AntForestSettingsPanel) -> UINavigationController initWithRootViewController:
    //       setModalPresentationStyle_(nav, 1); presentViewController_animated_completion_(self, nav, 1, 0);
    // AntForestSettingsPanel 的 @implementation 在 PortEntryV3328Merged.m（同一 dylib，无对外头文件），
    // 因此用 NSClassFromString 做运行时类解析，语义等价于二进制里的 classref。
    Class settingsClass = NSClassFromString(@"AntForestSettingsPanel");
    UIViewController *root = (UIViewController *)[[settingsClass alloc] init];
    UINavigationController *nav = [[UINavigationController alloc] initWithRootViewController:root];
    nav.modalPresentationStyle = UIModalPresentationPageSheet;
    [self presentViewController:nav animated:YES completion:nil];
    return nil;
}"""),

    (HOMEPANEL, "-", "openTaskList", """- (id)openTaskList {
    // AFP33 M | addr 0x27cdc | -[AntForestHomePanel openTaskList]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestHomePanel/openTaskList.c
    // 原文: alloc/init(AntForestTaskListPanel) -> UINavigationController initWithRootViewController:
    //       setModalPresentationStyle_(nav, 1); presentViewController_animated_completion_(self, nav, 1, 0);
    UIViewController *root = [[AntForestTaskListPanel alloc] init];
    UINavigationController *nav = [[UINavigationController alloc] initWithRootViewController:root];
    nav.modalPresentationStyle = UIModalPresentationPageSheet;
    [self presentViewController:nav animated:YES completion:nil];
    return nil;
}"""),

    (TASKPANEL_R, "-", "numberOfSectionsInTableView:", """- (NSInteger)numberOfSectionsInTableView:(id)a0 {
    // AFP33 M | addr 0x13df8 | -[AntForestTaskListPanel numberOfSectionsInTableView:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/numberOfSectionsInTableView_.c
    // 原文: self = levels(param_1); return count(self);   —— 分区数即 levels 数组的元素个数。
    return [(NSArray *)[self levels] count];
}"""),

    (EXT_R, "-", "resetAllCooldowns", """- (id)resetAllCooldowns {
    // AFP33 M | addr 0xd8d34 | -[AntForestExtModules resetAllCooldowns]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/resetAllCooldowns.c
    // 原文: removeAllObjects(lastRun(param_1)); removeAllObjects(daily(param_1));
    // lastRun/daily getter 是 L1 精确还原（分别指向 +0x20 / +0x28 的 NSMutableDictionary）。
    [(NSMutableDictionary *)[self lastRun] removeAllObjects];
    [(NSMutableDictionary *)[self daily] removeAllObjects];
    return nil;
}"""),

    (GODPANEL, "-", "tableView:numberOfRowsInSection:", """- (NSInteger)tableView:(id)a0 numberOfRowsInSection:(id)a1 {
    // AFP33 M | addr 0x2d5e4 | -[AntForestGoddessPanel tableView:numberOfRowsInSection:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/tableView_numberOfRowsInSection_.c
    // 原文: self = logs(param_1); return count(self);  —— section 参数 (param_4) 未参与计算。
    return [(NSArray *)[self logs] count];
}"""),

    (GODSETTINGS, "-", "numberOfSectionsInTableView:", """- (NSInteger)numberOfSectionsInTableView:(id)a0 {
    // AFP33 M | addr 0x2e854 | -[AntForestGoddessSettingsPanel numberOfSectionsInTableView:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/numberOfSectionsInTableView_.c
    // 原文: self = sections(param_1); return count(self);
    return [(NSArray *)[self sections] count];
}"""),

    (HOMEPANEL, "-", "tableView:numberOfRowsInSection:", """- (NSInteger)tableView:(id)a0 numberOfRowsInSection:(id)a1 {
    // AFP33 M | addr 0x27e68 | -[AntForestHomePanel tableView:numberOfRowsInSection:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestHomePanel/tableView_numberOfRowsInSection_.c
    // 原文: self = logs(param_1); return count(self);  —— section 参数 (param_4) 未参与计算。
    return [(NSArray *)[self logs] count];
}"""),
]

# Extra imports needed by batch 3.  Applied idempotently so a generator re-run
# followed by `--all` restores a buildable tree.
PREAMBLE = {
    GODPANEL: ['#import "AntForestGoddessSettingsPanel.h"'],
    HOMEPANEL: ['#import "AntForestTaskListPanel.h"'],
}

BATCHES = {1: BATCH1, 2: BATCH2, 3: BATCH3}


# ---------------------------------------------------------------------------
# Method-block location / replacement
# ---------------------------------------------------------------------------
def selector_of(line: str):
    m = re.match(r"^\s*([-+])\s*\([^)]*\)\s*(.*?)\s*\{", line)
    if not m:
        return None
    sign, rest = m.group(1), m.group(2)
    parts = re.findall(r"([A-Za-z_][A-Za-z0-9_]*)\s*:\s*\([^)]*\)", rest)
    if parts:
        sel = ":".join(parts) + ":"
    else:
        m2 = re.match(r"\s*([A-Za-z_][A-Za-z0-9_]*)", rest)
        sel = m2.group(1) if m2 else rest.strip()
    return sign, sel


def method_span(lines, start):
    """Return index of the line closing the method that starts at `start`.

    Braces inside `//` comments (Ghidra pseudocode is embedded verbatim as
    line comments, including `// {` and `// }`) must be ignored.
    """
    depth = 0
    seen = False
    for i in range(start, len(lines)):
        code = re.sub(r"//.*$", "", lines[i])
        for ch in code:
            if ch == "{":
                depth += 1
                seen = True
            elif ch == "}":
                depth -= 1
        if seen and depth <= 0:
            return i
    raise RuntimeError(f"unbalanced braces from line {start + 1}")


def ensure_preamble(rel, lines):
    """Insert the extra #imports a batch needs, once, after the last #import."""
    for imp in PREAMBLE.get(rel, []):
        if any(imp in l for l in lines):
            continue
        pos = max((i for i, l in enumerate(lines) if l.startswith("#import")), default=-1)
        lines.insert(pos + 1, imp + "\n")


def apply_batch(n: int):
    total = 0
    by_file = {}
    for target, sign, sel, body in BATCHES[n]:
        by_file.setdefault(target, []).append((sign, sel, body))

    for rel, entries in by_file.items():
        p = REBUILD / rel
        lines = p.read_text(encoding="utf-8", errors="ignore").splitlines(keepends=True)
        ensure_preamble(rel, lines)
        # locate once, then replace from the bottom up so indices stay valid
        jobs = []
        for sign, sel, body in entries:
            hit = None
            for i, line in enumerate(lines):
                parsed = selector_of(line)
                if parsed == (sign, sel):
                    hit = i
                    break
            if hit is None:
                # A `body is None` entry is a deletion; replaying after the
                # deletion already happened is a no-op, not an error.
                if body is None:
                    print(f"  skip (already deleted) {rel} {sign}{sel}")
                    continue
                raise RuntimeError(f"[{rel}] method not found: {sign}{sel}")
            end = method_span(lines, hit)
            jobs.append((hit, end, sign, sel, body))
        for hit, end, sign, sel, body in sorted(jobs, key=lambda x: -x[0]):
            old = "".join(lines[hit:end + 1])
            if "AFP33 M" in old:
                print(f"  skip (already translated) {rel} {sign}{sel}")
                continue
            replacement = "\n" if body is None else body + "\n"
            lines[hit:end + 1] = [replacement]
            total += 1
            action = "deleted" if body is None else "translated"
            print(f"  {action:10s} {rel} {sign}{sel}")
        p.write_text("".join(lines), encoding="utf-8")
    print(f"batch {n}: {total} methods changed")
    return total


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--batch", type=int, choices=sorted(BATCHES))
    ap.add_argument("--all", action="store_true")
    a = ap.parse_args()
    if a.all:
        for n in sorted(BATCHES):
            apply_batch(n)
    elif a.batch:
        apply_batch(a.batch)
    else:
        ap.error("need --batch or --all")


if __name__ == "__main__":
    main()
