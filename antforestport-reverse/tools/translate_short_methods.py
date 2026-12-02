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

# ---------------------------------------------------------------------------
# Batch 4 — next 10 queue items (9 real translations + 1 spurious-stub removal).
# Constants were recovered from the dylib __cfstring / __ustring sections:
#   cf_yyyy_MM_dd = @"yyyy-MM-dd" (0x128c78), cf_t = @"t" (0x128618),
#   cf_items = @"items" (0x128638), cf__i = @"%i" (0x12bb78),
#   cf_newline_s_ = @"\n" (0x127d38), 0x127d58 = @"日志已复制到剪贴板".
# ---------------------------------------------------------------------------
BATCH4 = [
    (EXT_R, "-", "todayKey", """- (id)todayKey {
    // AFP33 M | addr 0xd85e4 | -[AntForestExtModules todayKey]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/todayKey.c
    // 原文: NSDateFormatter alloc/init -> setDateFormat_(cf_yyyy_MM_dd)
    //       -> stringFromDate_(NSDate.date);  ARC 负责中间的 retain/release。
    NSDateFormatter *f = [[NSDateFormatter alloc] init];
    [f setDateFormat:@"yyyy-MM-dd"];
    return [f stringFromDate:[NSDate date]];
}"""),

    (MGR, "-", "queryVitalityTaskListThrottled", """- (id)queryVitalityTaskListThrottled {
    // AFP33 M | addr 0x5d3b0 | -[AntForestManager queryVitalityTaskListThrottled]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestManager/queryVitalityTaskListThrottled.c
    // 原文: now = NSDate.date.timeIntervalSince1970;
    //       if (60.0 <= now - _lastThrottledQuery) { _lastThrottledQuery = now; queryVitalityTaskListWithForce_(self, 1); }
    // 静态变量原为文件级全局，这里用函数内 static 保持相同的跨调用生命周期。
    static NSTimeInterval lastThrottledQuery = 0;
    NSTimeInterval now = [[NSDate date] timeIntervalSince1970];
    if (now - lastThrottledQuery >= 60.0) {
        lastThrottledQuery = now;
        [self queryVitalityTaskListWithForce:YES];
    }
    return nil;
}"""),

    (EXT_R, "-", "resetCooldownForModule:", """- (id)resetCooldownForModule:(id)a0 {
    // AFP33 M | addr 0xd8c64 | -[AntForestExtModules resetCooldownForModule:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/resetCooldownForModule_.c
    // 原文: if (length(param_3) != 0) { removeObjectForKey_(lastRun(self), param_3);
    //                                  removeObjectForKey_(daily(self), param_3); }
    if ([(NSString *)a0 length] != 0) {
        [(NSMutableDictionary *)[self lastRun] removeObjectForKey:a0];
        [(NSMutableDictionary *)[self daily] removeObjectForKey:a0];
    }
    return nil;
}"""),

    (EXT_R, "-", "unregisterModule:", """- (id)unregisterModule:(id)a0 {
    // AFP33 M | addr 0xd7fec | -[AntForestExtModules unregisterModule:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/unregisterModule_.c
    // 原文: if (length(param_3) != 0) { removeObjectForKey_(bridges(self), param_3);
    //                                  removeObjectForKey_(urls(self), param_3); }
    // bridges 是 +0x10 的 NSMapTable，urls 是 +0x18 的 NSMutableDictionary。
    if ([(NSString *)a0 length] != 0) {
        [(NSMapTable *)[self bridges] removeObjectForKey:a0];
        [(NSMutableDictionary *)[self urls] removeObjectForKey:a0];
    }
    return nil;
}"""),

    (GODSETTINGS, "-", "tableView:titleForHeaderInSection:", """- (id)tableView:(id)a0 titleForHeaderInSection:(NSInteger)a1 {
    // AFP33 M | addr 0x2e8dc | -[AntForestGoddessSettingsPanel tableView:titleForHeaderInSection:]
    // evidence: .../AntForestGoddessSettingsPanel/tableView_titleForHeaderInSection_.c
    // 原文: sections = sections(self); section = objectAtIndexedSubscript_(sections, param_4);
    //       return objectForKeyedSubscript_(section, cf_t);   cf_t = @"t" @0x128618
    // 原生成签名的 section 参数是 (id) 占位，这里按 UIKit 真实签名修正为 NSInteger（同步改 .h）。
    NSArray *sections = (NSArray *)[self sections];
    if ((NSUInteger)a1 >= sections.count) return nil;
    return sections[a1][@"t"];
}"""),

    (GODSETTINGS, "-", "tableView:numberOfRowsInSection:", """- (NSInteger)tableView:(id)a0 numberOfRowsInSection:(NSInteger)a1 {
    // AFP33 M | addr 0x2e9a8 | -[AntForestGoddessSettingsPanel tableView:numberOfRowsInSection:]
    // evidence: .../AntForestGoddessSettingsPanel/tableView_numberOfRowsInSection_.c
    // 原文: section = objectAtIndexedSubscript_(sections(self), param_4);
    //       return count(objectForKeyedSubscript_(section, cf_items));  cf_items = @"items" @0x128638
    NSArray *sections = (NSArray *)[self sections];
    if ((NSUInteger)a1 >= sections.count) return 0;
    return [(NSArray *)sections[a1][@"items"] count];
}"""),

    (HOMEPANEL, "-", "copyLogs", """- (id)copyLogs {
    // AFP33 M | addr 0x27d80 | -[AntForestHomePanel copyLogs]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestHomePanel/copyLogs.c
    // 原文: text = componentsJoinedByString_(logs(self), cf_newline_s_);
    //       UIPasteboard.generalPasteboard.string = text;   cf_newline_s_ = @"\\n" @0x127d38
    //       [AntForestManager.sharedInstance recordStage:(0x127d58)];
    // 0x127d58 是 __ustring 常量 @"日志已复制到剪贴板"（9 字符，已从 __cfstring 表解码）。
    NSArray *logs = (NSArray *)[self logs];
    NSString *text = [logs componentsJoinedByString:@"\\n"];
    [[UIPasteboard generalPasteboard] setString:text];
    [[AntForestManager sharedInstance] recordStage:@"日志已复制到剪贴板"];
    return nil;
}"""),

    (MGR, "-", "dumpLogToFixedPath", """- (BOOL)dumpLogToFixedPath {
    // AFP33 M | addr 0xaf520 | -[AntForestManager dumpLogToFixedPath]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestManager/dumpLogToFixedPath.c
    // 原文: @synchronized(self) { snapshot = copy(logRecord(self)); }
    //       return dumpLogSnapshot_(self, snapshot);
    // dumpLogSnapshot: 目前仍是 L3 结构占位（223 行伪码），此处忠实还原调用链。
    id snapshot = nil;
    @synchronized (self) {
        snapshot = [[self logRecord] copy];
    }
    return [self dumpLogSnapshot:snapshot];
}"""),

    (HOMEPANEL, "-", "statCaptionLabel:", """- (id)statCaptionLabel:(id)a0 {
    // AFP33 M | addr 0x274b8 | -[AntForestHomePanel statCaptionLabel:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestHomePanel/statCaptionLabel_.c
    // 原文: UILabel alloc/init -> setText_(param_3)
    //       -> setFont_(UIFont.systemFontOfSize_(11.0))   [0x4026000000000000]
    //       -> setTextColor_(UIColor.colorWithWhite_alpha_(1.0, 0.75)) [0x3ff0.../0x3fe8...]
    //       -> setTranslatesAutoresizingMaskIntoConstraints_(0)
    UILabel *label = [[UILabel alloc] init];
    label.text = (NSString *)a0;
    label.font = [UIFont systemFontOfSize:11.0];
    label.textColor = [UIColor colorWithWhite:1.0 alpha:0.75];
    label.translatesAutoresizingMaskIntoConstraints = NO;
    return label;
}"""),

    # 二进制只有 +[AntForestManager getNumberRandom:] (0x544e0)；骨架已实现
    # +(NSString*)getNumberRandom:，且逐句与伪码一致（@"" + "%i" + arc4random()%9）。
    # 生成器误产的实例方法占位应删除，而不是再翻译一遍。
    (MGR, "-", "getNumberRandom:", None),
]

# Signature corrections that must be mirrored into the generated headers.
# (The generated headers declare the section parameter as `id`; UIKit passes an NSInteger.)
HEADER_FIXES_BY_BATCH = {
    4: [
        ("RecoveredV3328/classes/AntForestGoddessSettingsPanel.h",
         "- (id)tableView:(id)a0 titleForHeaderInSection:(id)a1;",
         "- (id)tableView:(id)a0 titleForHeaderInSection:(NSInteger)a1;"),
        ("RecoveredV3328/classes/AntForestGoddessSettingsPanel.h",
         "- (NSInteger)tableView:(id)a0 numberOfRowsInSection:(id)a1;",
         "- (NSInteger)tableView:(id)a0 numberOfRowsInSection:(NSInteger)a1;"),
    ],
}

# Extra imports needed by the batches.  Applied idempotently so a generator
# re-run followed by `--all` restores a buildable tree.
PREAMBLE = {
    GODPANEL: ['#import "AntForestGoddessSettingsPanel.h"'],
    HOMEPANEL: ['#import "AntForestTaskListPanel.h"', '#import "AntForestManager.h"'],
}

BATCHES = {1: BATCH1, 2: BATCH2, 3: BATCH3, 4: BATCH4}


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


def apply_header_fixes(n: int):
    for rel, old, new in HEADER_FIXES_BY_BATCH.get(n, []):
        p = REBUILD / rel
        text = p.read_text(encoding="utf-8", errors="ignore")
        if old in text:
            p.write_text(text.replace(old, new), encoding="utf-8")
            print(f"  header fix  {rel}: {old.strip()} -> {new.strip()}")


def apply_batch(n: int):
    total = 0
    apply_header_fixes(n)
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
