"""Evidence-backed translations for the 23 AntForestManager stubs in the final queue.

Registering through the caller's `add`/`drop`/`K` keeps one auditable BODIES map
and one constant-resolution path (capture/method-constants.json keyed by the
exact __cfstring addresses referenced by each method's arm64 code).

Eight queue entries were emitted with the wrong +/- scope: the dylib has only
`+[AntForestManager ...]`.  Five of them are already implemented as class
methods by the skeleton, so their instance stubs are deleted outright.  The
other three (noteRpcSent / afpDescribeProbe: / afpPickWuaFromProbe:) are deleted
and re-added below as real `+` methods, with declarations in AFP33Support.h.
"""
MGR = "antforest/AntForestManagerV3328Merged.m"


def register(add, drop, K):
    C = "AntForestManager"

    # -----------------------------------------------------------------------
    # 1. Two JS-injection tasks (5 min / 3 min throttles).
    # -----------------------------------------------------------------------
    add(MGR, "-", "doAwardCenter", r"""- (id)doAwardCenter {
    // AFP33 M | -[AntForestManager doAwardCenter] | evidence: .../doAwardCenter.c
    // 原文: enableAutoFarmTasks && (now - _doAwardCenter_lastAwardTime) >= 300.0
    //       -> 更新时间戳; executeFarmScriptOnWebView:(0x12d278 的 JS 常量)。
    if (![self enableAutoFarmTasks]) return nil;
    static NSTimeInterval lastAwardTime = 0;
    NSTimeInterval now = [[NSDate date] timeIntervalSince1970];
    if (now - lastAwardTime >= 300.0) {
        lastAwardTime = now;
        [self executeFarmScriptOnWebView:$k0];
    }
    return nil;
}""", K("-", C, "doAwardCenter"))

    add(MGR, "-", "doTreasureBox", r"""- (id)doTreasureBox {
    // AFP33 M | -[AntForestManager doTreasureBox] | evidence: .../doTreasureBox.c
    // 原文: 与 doAwardCenter 同构，节流 180.0 秒，JS 常量 @0x12d258。
    if (![self enableAutoFarmTasks]) return nil;
    static NSTimeInterval lastBoxTime = 0;
    NSTimeInterval now = [[NSDate date] timeIntervalSince1970];
    if (now - lastBoxTime >= 180.0) {
        lastBoxTime = now;
        [self executeFarmScriptOnWebView:$k0];
    }
    return nil;
}""", K("-", C, "doTreasureBox"))

    # -----------------------------------------------------------------------
    # 2. Wrongly scoped stubs: five skeleton '+' implementations already cover
    #    these, three are re-added below with the correct '+' scope.
    # -----------------------------------------------------------------------
    for sel in ("sharedInstance", "isManorURL:", "extractNameFromDictionary:",
                "extractUserIdFromDictionary:", "isManorResponse:"):
        drop(MGR, "-", sel)
    for sel in ("noteRpcSent", "afpDescribeProbe:", "afpPickWuaFromProbe:"):
        drop(MGR, "-", sel)

    add(MGR, "+", "noteRpcSent", r"""+ (void)noteRpcSent {
    // AFP33 M | +[AntForestManager noteRpcSent] | evidence: .../noteRpcSent.c
    // 原文: @synchronized(self) 下累加 windowCount/totalCount；距 lastReport >= 300s
    //       时用 0x12a... 的模板向 sharedInstance recordStage，并重置窗口。
    static NSTimeInterval windowStart = 0.0, lastReport = 0.0;
    static unsigned long windowCount = 0, totalCount = 0;
    @synchronized (self) {
        NSTimeInterval now = [[NSDate date] timeIntervalSince1970];
        if (windowStart <= 0.0) { windowStart = now; lastReport = now; }
        windowCount += 1;
        totalCount += 1;
        if (now - lastReport >= 300.0) {
            NSString *line = [NSString stringWithFormat:$k0,
                              (long)((now - windowStart) / 60.0),
                              windowCount, totalCount];
            [[AntForestManager sharedInstance] recordStage:line];
            windowCount = 0;
            windowStart = now;
            lastReport = now;
        }
    }
}""", K("+", C, "noteRpcSent"))

    add(MGR, "+", "afpDescribeProbe:", r"""+ (id)afpDescribeProbe:(id)a0 {
    // AFP33 M | +[AntForestManager afpDescribeProbe:] | evidence: .../afpDescribeProbe_.c
    // 原文: 按 '\\n' 拆行；每行取 '=' 之前的键，最多收集 3 个；用 ',' 拼接，空则回落 '未知'。
    NSArray *lines = [(NSString *)a0 componentsSeparatedByString:$k0];
    NSMutableArray *keys = [NSMutableArray array];
    for (NSString *line in lines) {
        NSRange r = [line rangeOfString:$k1];
        if (r.location != NSNotFound) [keys addObject:[line substringToIndex:r.location]];
        if (keys.count > 2) break;
    }
    if (keys.count == 0) return $k3;
    return [keys componentsJoinedByString:$k2];
}""", K("+", C, "afpDescribeProbe:"))

    add(MGR, "+", "afpPickWuaFromProbe:", r"""+ (id)afpPickWuaFromProbe:(id)a0 {
    // AFP33 M | +[AntForestManager afpPickWuaFromProbe:] | evidence: .../afpPickWuaFromProbe_.c
    // 原文: 按 '\\n' 拆行、'=' 分键值；值长 >=16 且键(小写)含 'wua' 时取最长者，
    //       否则回落全局最长值（local_e8）。
    if ([(NSString *)a0 length] == 0) return nil;
    NSString *bestWua = nil, *longest = nil;
    for (NSString *line in [(NSString *)a0 componentsSeparatedByString:$k0]) {
        NSRange r = [line rangeOfString:$k1];
        if (r.location == NSNotFound) continue;
        NSString *key = [line substringToIndex:r.location];
        NSString *val = [line substringFromIndex:r.location + 1];
        if (val.length < 16) continue;
        if ([[key lowercaseString] containsString:$k2] && val.length > bestWua.length)
            bestWua = val;
        if (val.length > longest.length) longest = val;
    }
    return bestWua ?: longest;
}""", K("+", C, "afpPickWuaFromProbe:"))

    # -----------------------------------------------------------------------
    # 3. Orchard / farm RPC helpers.
    # -----------------------------------------------------------------------
    add(MGR, "-", "selectOrchardSeed:", r"""- (id)selectOrchardSeed:(id)a0 {
    // AFP33 M | -[AntForestManager selectOrchardSeed:] | evidence: .../selectOrchardSeed_.c
    // 原文: seedCode 为空直接返回；farmBridge ?: jsBridge；无 Bridge 记录跳过原因；
    //       否则用 %ld 毫秒时间戳 + getNumberRandom:15 拼 callbackId 后 safeFlushBridge。
    if ([(NSString *)a0 length] == 0) return nil;
    id bridge = [self farmBridge] ?: [self jsBridge];
    if (!bridge) { [self recordStage:$k0]; return nil; }
    NSString *ts = [NSString stringWithFormat:$k1,
                    (long)([[NSDate date] timeIntervalSince1970] * 1000.0)];
    NSString *msg = [NSString stringWithFormat:$k2, a0, ts,
                     [AntForestManager getNumberRandom:15]];
    [self safeFlushBridge:bridge message:msg url:[self effectiveUrlForBridge:bridge]];
    return nil;
}""", K("-", C, "selectOrchardSeed:"))

    add(MGR, "-", "renewBackgroundTaskIfNeeded", r"""- (id)renewBackgroundTaskIfNeeded {
    // AFP33 M | -[AntForestManager renewBackgroundTaskIfNeeded] | evidence: .../renewBackgroundTaskIfNeeded.c
    // 原文: 仅 UIApplicationStateBackground；未激活或剩余 <=30s 时结束旧任务并重新申请，
    //       expirationHandler 记录到期提示，成功后记录剩余秒数。
    UIApplication *app = [UIApplication sharedApplication];
    if (app.applicationState != UIApplicationStateBackground) return nil;
    static UIBackgroundTaskIdentifier taskId = 0;
    static BOOL active = NO;
    if (!active || app.backgroundTimeRemaining <= 30.0) {
        if (active) [app endBackgroundTask:taskId];
        __weak AntForestManager *weakSelf = self;
        taskId = [app beginBackgroundTaskWithExpirationHandler:^{
            [weakSelf recordStage:$k1];
        }];
        active = (taskId != UIBackgroundTaskInvalid);
        if (active) {
            [self recordStage:[NSString stringWithFormat:$k0, app.backgroundTimeRemaining]];
        }
    }
    return nil;
}""", K("-", C, "renewBackgroundTaskIfNeeded"))

    add(MGR, "-", "afpOrchardTaobaoData:", r"""- (id)afpOrchardTaobaoData:(id)a0 {
    // AFP33 M | -[AntForestManager afpOrchardTaobaoData:] | evidence: .../afpOrchardTaobaoData_.c
    // 原文: 递归找 'taobaoData'；字典直接返回，字符串按 UTF-8 -> NSJSONSerialization 再试字典。
    if (![a0 isKindOfClass:[NSDictionary class]]) return nil;
    id v = [self afpFindValueForKey:$k0 inObject:a0 depth:0];
    if ([v isKindOfClass:[NSDictionary class]]) return v;
    if ([v isKindOfClass:[NSString class]]) {
        NSData *data = [(NSString *)v dataUsingEncoding:NSUTF8StringEncoding];
        if (data) {
            id obj = [NSJSONSerialization JSONObjectWithData:data options:0 error:NULL];
            if ([obj isKindOfClass:[NSDictionary class]]) return obj;
        }
    }
    return nil;
}""", K("-", C, "afpOrchardTaobaoData:"))

    add(MGR, "-", "doOrchardChangeSeed", r"""- (id)doOrchardChangeSeed {
    // AFP33 M | -[AntForestManager doOrchardChangeSeed] | evidence: .../doOrchardChangeSeed.c
    // 原文: 120s 节流；无 Bridge 走 JS 自动换种脚本并记 '果园扩展...'；
    //       有 Bridge 则 ObjC 直发 orchardSeedList 并记 '已发起种子列表查询'。
    if (![self enableAutoFarmTasks]) return nil;
    static NSTimeInterval lastSeedTime = 0;
    NSTimeInterval now = [[NSDate date] timeIntervalSince1970];
    if (now - lastSeedTime < 120.0) return nil;
    lastSeedTime = now;
    id bridge = [self farmBridge] ?: [self jsBridge];
    if (!bridge) {
        [self executeFarmScriptOnWebView:$k3];
        [self recordStage:$k4];
        return nil;
    }
    NSString *ts = [NSString stringWithFormat:$k0, (long)(now * 1000.0)];
    NSString *msg = [NSString stringWithFormat:$k1, ts,
                     [AntForestManager getNumberRandom:15]];
    [self safeFlushBridge:bridge message:msg url:[self effectiveUrlForBridge:bridge]];
    [self recordStage:$k2];
    return nil;
}""", K("-", C, "doOrchardChangeSeed"))

    add(MGR, "-", "spreadOrchardManureIfPossible", r"""- (id)spreadOrchardManureIfPossible {
    // AFP33 M | -[AntForestManager spreadOrchardManureIfPossible] | evidence: .../spreadOrchardManureIfPossible.c
    // 原文: 今日已施肥则跳过；effectiveUrlForSceneCode('ORCHARD') ?: effectiveUrlForBridge；
    //       发 orchardIndex 查询前置条件并记录时间戳/阶段。
    if (![self enableAutoFarmTasks]) return nil;
    id bridge = [self farmBridge];
    if (!bridge) return nil;
    NSString *today = getCurrentDateString();
    NSUserDefaults *ud = [NSUserDefaults standardUserDefaults];
    if ([[ud stringForKey:$k0] isEqualToString:today]) return nil;
    NSString *url = [self effectiveUrlForSceneCode:$k1] ?: [self effectiveUrlForBridge:bridge];
    NSString *ts = [NSString stringWithFormat:$k2,
                    (long)([[NSDate date] timeIntervalSince1970] * 1000.0)];
    NSString *msg = [NSString stringWithFormat:$k3, ts,
                     [AntForestManager getNumberRandom:15]];
    [self safeFlushBridge:bridge message:msg url:url];
    _manorManureIndexSentAt = [[NSDate date] timeIntervalSince1970];
    [self recordStage:$k4];
    return nil;
}""", K("-", C, "spreadOrchardManureIfPossible"))

    add(MGR, "-", "afpFindValueForKey:inObject:depth:", r"""- (id)afpFindValueForKey:(id)a0 inObject:(id)a1 depth:(int)a2 {
    // AFP33 M | -[AntForestManager afpFindValueForKey:inObject:depth:] | evidence: .../afpFindValueForKey_inObject_depth_.c
    // 原文: depth>3 或对象为空返回 nil；字典先直取 key，未命中则遍历 allKeys 递归；
    //       数组逐元素递归；命中即返回（短路）。
    if (a2 > 3 || !a1) return nil;
    if ([a1 isKindOfClass:[NSDictionary class]]) {
        NSDictionary *d = (NSDictionary *)a1;
        id hit = d[a0];
        if (hit) return hit;
        for (id k in [d allKeys]) {
            id found = [self afpFindValueForKey:a0 inObject:d[k] depth:a2 + 1];
            if (found) return found;
        }
        return nil;
    }
    if ([a1 isKindOfClass:[NSArray class]]) {
        for (id item in (NSArray *)a1) {
            id found = [self afpFindValueForKey:a0 inObject:item depth:a2 + 1];
            if (found) return found;
        }
    }
    return nil;
}""", K("-", C, "afpFindValueForKey:inObject:depth:"))

    add(MGR, "-", "afpProbeWuaFromNativeClasses", r"""- (id)afpProbeWuaFromNativeClasses {
    // AFP33 M | -[AntForestManager afpProbeWuaFromNativeClasses] | evidence: .../afpProbeWuaFromNativeClasses.c
    // 类名表 0x1393d0、SEL 表 0x1393e8、工厂 SEL 表 0x139400 均由 __objc_arrayobj 精确还原。
    // 原文: 先对类对象直接调用 6 个 wua getter；未命中则通过 sharedInstance/shared/
    //       defaultManager 取实例再调用同一组 getter；NSString 且长度 >=16 即返回。
    for (NSString *className in AFP33WuaClassNames()) {
        Class cls = NSClassFromString(className);
        if (!cls) continue;
        for (NSString *selName in AFP33WuaSelectors()) {
            SEL sel = NSSelectorFromString(selName);
            if (![cls respondsToSelector:sel]) continue;
            id value = ((id (*)(id, SEL))objc_msgSend)(cls, sel);
            if ([value isKindOfClass:[NSString class]] && [(NSString *)value length] >= 16)
                return value;
        }
        for (NSString *factoryName in AFP33WuaFactorySelectors()) {
            SEL fsel = NSSelectorFromString(factoryName);
            if (![cls respondsToSelector:fsel]) continue;
            id instance = ((id (*)(id, SEL))objc_msgSend)(cls, fsel);
            if (!instance) continue;
            for (NSString *selName in AFP33WuaSelectors()) {
                SEL sel = NSSelectorFromString(selName);
                if (![instance respondsToSelector:sel]) continue;
                id value = ((id (*)(id, SEL))objc_msgSend)(instance, sel);
                if ([value isKindOfClass:[NSString class]] && [(NSString *)value length] >= 16)
                    return value;
            }
        }
    }
    return nil;
}""", K("-", C, "afpProbeWuaFromNativeClasses"))

    # -----------------------------------------------------------------------
    # 4. Response handlers.
    # -----------------------------------------------------------------------
    add(MGR, "-", "handleOrchardManureSpreadResponse:", r"""- (id)handleOrchardManureSpreadResponse:(id)a0 {
    // AFP33 M | -[AntForestManager handleOrchardManureSpreadResponse:] | evidence: .../handleOrchardManureSpreadResponse_.c
    // 原文: 清 spreadSentAt；resultCode != 100 记录拒绝原因；否则从 taobaoData 取
    //       stageText / totalValue，算与 manorManureOldTotal 的增量；增量 <=1 时写今日完成日期。
    _manorManureSpreadSentAt = 0.0;
    NSDictionary *resp = (NSDictionary *)a0;
    NSString *code = [NSString stringWithFormat:$k1, resp[$k0]];
    NSString *desc = [NSString stringWithFormat:$k1, resp[$k2]];
    if (![code isEqualToString:$k3]) {
        [self recordStage:[NSString stringWithFormat:$k5,
                           code.length ? code : $k4, desc.length ? desc : $k4]];
        return nil;
    }
    NSDictionary *data = [self afpOrchardTaobaoData:resp];
    NSString *stage = [data[$k7] isKindOfClass:[NSString class]] ? data[$k7] : $k9;
    id totalObj = data[$k8];
    long long total = [totalObj respondsToSelector:@selector(longLongValue)]
                      ? [totalObj longLongValue] : -1;
    long long old = [self manorManureOldTotal];
    long long delta = (total >= 0 && old >= 1) ? total - old : -1;
    if (delta >= 0) {
        NSString *deltaText = [NSString stringWithFormat:$k11, (long)delta];
        [self recordStage:[NSString stringWithFormat:$k12, stage,
                           (long)old, (long)total, deltaText]];
        if (delta <= 1) {
            [[NSUserDefaults standardUserDefaults] setObject:getCurrentDateString()
                                                      forKey:$k13];
            [self recordStage:$k14];
        }
    }
    return nil;
}""", K("-", C, "handleOrchardManureSpreadResponse:"))

    add(MGR, "-", "handleOrchardManureIndexResponse:", r"""- (id)handleOrchardManureIndexResponse:(id)a0 {
    // AFP33 M | -[AntForestManager handleOrchardManureIndexResponse:] | evidence: .../handleOrchardManureIndexResponse_.c
    // 原文: 清 indexSentAt；resultCode !=100 记录拒绝；无 taobaoData 跳过；
    //       合并 gameInfo/accountInfo/plantInfo/seedStage 后校验剩余次数和快乐值；
    //       wua 三级兜底 null -> native -> nowua，按当日 tried 串去重，最后发 orchardSpreadManure。
    _manorManureIndexSentAt = 0.0;
    NSDictionary *resp = (NSDictionary *)a0;
    NSString *code = [NSString stringWithFormat:$k1, resp[$k0]];
    if (![code isEqualToString:$k2]) {
        NSString *desc = [NSString stringWithFormat:$k1, resp[$k4]];
        [self recordStage:[NSString stringWithFormat:$k5,
                           code.length ? code : $k3, desc.length ? desc : $k3]];
        return nil;
    }
    NSDictionary *data = [self afpOrchardTaobaoData:resp];
    if (!data) { [self recordStage:$k6]; return nil; }

    NSMutableDictionary *info = [NSMutableDictionary dictionaryWithDictionary:data];
    for (NSString *section in @[$k7, $k8, $k9, $k10]) {
        id sub = data[section];
        if ([sub isKindOfClass:[NSDictionary class]]) [info addEntriesFromDictionary:sub];
    }
    id hp = info[$k11] ?: $k12;
    long long happy = [hp respondsToSelector:@selector(longLongValue)] ? [hp longLongValue] : 0;
    id costObj = info[$k13];
    long long cost = [costObj respondsToSelector:@selector(longLongValue)] ? [costObj longLongValue] : 0;
    id leftObj = info[$k14];
    long long left = [leftObj respondsToSelector:@selector(longLongValue)] ? [leftObj longLongValue] : 0;
    id totalObj = data[$k15];
    long long total = [totalObj respondsToSelector:@selector(longLongValue)] ? [totalObj longLongValue] : 0;
    _manorManureOldTotal = total;
    [self recordStage:[NSString stringWithFormat:$k16,
                       (long)happy, (long)cost, (long)left, (long)total]];
    if (left < 1) { [self recordStage:$k17]; return nil; }
    if (cost > 0 && happy < cost) {
        [self recordStage:[NSString stringWithFormat:$k18, (long)happy, (long)cost]];
        return nil;
    }

    NSString *today = getCurrentDateString();
    NSUserDefaults *ud = [NSUserDefaults standardUserDefaults];
    NSString *triedKey = [NSString stringWithFormat:$k19, today];
    NSString *tried = [ud stringForKey:triedKey] ?: @"";
    NSString *wua = nil, *tag = nil;
    if (![tried containsString:$k20]) {
        wua = $k21;
        tag = $k20;
        [self recordStage:$k22];
    } else {
        NSString *native = [self afpProbeWuaFromNativeClasses];
        if (native.length && ![tried containsString:$k23]) {
            [self recordStage:[NSString stringWithFormat:$k24,
                               (unsigned long)native.length]];
            wua = native;
            tag = $k23;
        } else if (![tried containsString:$k25]) {
            wua = nil;
            tag = $k25;
            [self recordStage:$k26];
        } else {
            [self recordStage:$k27];
            return nil;
        }
    }

    id bridge = [self farmBridge];
    if (!bridge) return nil;
    NSString *url = [self effectiveUrlForSceneCode:$k28] ?: [self effectiveUrlForBridge:bridge];
    NSString *ts = [NSString stringWithFormat:$k29,
                    (long)([[NSDate date] timeIntervalSince1970] * 1000.0)];
    NSString *requestData = wua ? [NSString stringWithFormat:$k30, wua] : $k31;
    NSString *msg = [NSString stringWithFormat:$k32, requestData, ts,
                     [AntForestManager getNumberRandom:15]];
    [ud setObject:[tried stringByAppendingString:tag] forKey:triedKey];
    [self safeFlushBridge:bridge message:msg url:url];
    _manorManureSpreadSentAt = [[NSDate date] timeIntervalSince1970];
    [self recordStage:[NSString stringWithFormat:$k33, tag]];
    return nil;
}""", K("-", C, "handleOrchardManureIndexResponse:"))

    # -----------------------------------------------------------------------
    # 5. Scheduled / batched work.
    # -----------------------------------------------------------------------
    add(MGR, "-", "runOrchardDailyExtras", r"""- (id)runOrchardDailyExtras {
    // AFP33 M | -[AntForestManager runOrchardDailyExtras] | evidence: .../runOrchardDailyExtras.c
    // 原文: 按 orchardSignDate / orchardFertPacketDate / orchardDrawDate 三个每日键去重，
    //       分别在 0s / 1.5s / 3.0s 发签到、肥料包、抽奖；4.5s 后触发施肥流程。
    if (![self enableAutoFarmTasks]) return nil;
    id bridge = [self farmBridge];
    if (!bridge) return nil;
    NSString *url = [self effectiveUrlForSceneCode:$k0] ?: [self effectiveUrlForBridge:bridge];
    NSString *today = getCurrentDateString();
    NSUserDefaults *ud = [NSUserDefaults standardUserDefaults];

    if (![[ud stringForKey:$k1] isEqualToString:today]) {
        NSString *ts = [NSString stringWithFormat:$k2,
                        (long)([[NSDate date] timeIntervalSince1970] * 1000.0)];
        NSString *msg = [NSString stringWithFormat:$k3, ts,
                         [AntForestManager getNumberRandom:15]];
        [self safeFlushBridge:bridge message:msg url:url];
        [ud setObject:today forKey:$k1];
        [self recordStage:$k4];
    }
    if (![[ud stringForKey:$k5] isEqualToString:today]) {
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.5 * NSEC_PER_SEC)),
                       dispatch_get_main_queue(), ^{
            NSString *day = getCurrentDateString();
            if ([[ud stringForKey:$k5] isEqualToString:day]) return;
            NSString *ts = [NSString stringWithFormat:$k2,
                            (long)([[NSDate date] timeIntervalSince1970] * 1000.0)];
            NSString *msg = [NSString stringWithFormat:$k7, ts,
                             [AntForestManager getNumberRandom:15]];
            [self safeFlushBridge:bridge message:msg url:url];
            [ud setObject:day forKey:$k5];
            [self recordStage:$k8];
        });
    }
    if (![[ud stringForKey:$k6] isEqualToString:today]) {
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(3.0 * NSEC_PER_SEC)),
                       dispatch_get_main_queue(), ^{
            NSString *day = getCurrentDateString();
            if ([[ud stringForKey:$k6] isEqualToString:day]) return;
            NSString *ts = [NSString stringWithFormat:$k2,
                            (long)([[NSDate date] timeIntervalSince1970] * 1000.0)];
            NSString *msg = [NSString stringWithFormat:$k9, ts,
                             [AntForestManager getNumberRandom:15]];
            [self safeFlushBridge:bridge message:msg url:url];
            [ud setObject:day forKey:$k6];
            [self recordStage:$k10];
        });
    }
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(4.5 * NSEC_PER_SEC)),
                   dispatch_get_main_queue(), ^{
        [self spreadOrchardManureIfPossible];
    });
    return nil;
}""", K("-", C, "runOrchardDailyExtras"))

    add(MGR, "-", "runExtraModuleQueries", r"""- (id)runExtraModuleQueries {
    // AFP33 M | -[AntForestManager runExtraModuleQueries] | evidence: .../runExtraModuleQueries.c
    // 原文: 300s 节流 -> ExtModules.shared runAllRegisteredModules -> 按 0x139478 的
    //       4 组 [operationType, requestData] 逐条以 0.8s 间隔排入主队列。
    if (![self enableAutoFarmTasks]) return nil;
    static NSTimeInterval lastExtraModule = 0;
    NSTimeInterval now = [[NSDate date] timeIntervalSince1970];
    if (now - lastExtraModule < 300.0) return nil;
    lastExtraModule = now;
    [[AntForestExtModules shared] runAllRegisteredModules];
    id bridge = [self rewardTaskBridge] ?: [self jsBridge];
    if (!bridge) return nil;
    NSString *url = [self effectiveUrlForBridge:bridge];
    NSUInteger scheduled = 0;
    for (NSArray *row in (NSArray *)AFP33ExtraQueries()) {
        if (row.count < 2) continue;
        NSString *ts = [NSString stringWithFormat:$k0, (long)(now * 1000.0)];
        NSString *msg = [NSString stringWithFormat:$k1, row[0], row[1], ts,
                         [AntForestManager getNumberRandom:15], (unsigned long)scheduled];
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW,
                       (int64_t)(0.8 * (double)scheduled * NSEC_PER_SEC)),
                       dispatch_get_main_queue(), ^{
            [self safeFlushBridge:bridge message:msg url:url];
        });
        scheduled += 1;
    }
    if (scheduled) {
        [self recordStage:[NSString stringWithFormat:$k2, (unsigned long)scheduled]];
    }
    return nil;
}""", K("-", C, "runExtraModuleQueries"))

    add(MGR, "-", "learnSceneCodesFromResponse:fallback:", r"""- (id)learnSceneCodesFromResponse:(id)a0 fallback:(id)a1 {
    // AFP33 M | -[AntForestManager learnSceneCodesFromResponse:fallback:] | evidence: .../learnSceneCodesFromResponse_fallback_.c
    // 原文: response + fallback 两个字典做 <=600 节点的 BFS；每节点按 sceneCode /
    //       iepSceneCode / taskSceneCode 取场景码（长度 >2），并入 NSUserDefaults 的
    //       afpLearnedSceneCodes，新增时记录增量与累计。
    NSMutableSet *learned = [NSMutableSet set];
    NSMutableArray *queue = [NSMutableArray array];
    if ([a0 isKindOfClass:[NSDictionary class]]) [queue addObject:a0];
    if ([a1 isKindOfClass:[NSDictionary class]] && a1 != a0) [queue addObject:a1];
    NSUInteger visited = 0;
    while (queue.count && visited < 600) {
        NSDictionary *node = [queue lastObject];
        [queue removeLastObject];
        visited += 1;
        if (![node isKindOfClass:[NSDictionary class]]) continue;
        id scene = node[$k0] ?: node[$k1] ?: node[$k2];
        if ([scene isKindOfClass:[NSString class]] && [(NSString *)scene length] > 2)
            [learned addObject:scene];
        for (id value in [node allValues]) {
            if ([value isKindOfClass:[NSDictionary class]]) {
                [queue addObject:value];
            } else if ([value isKindOfClass:[NSArray class]]) {
                for (id item in (NSArray *)value) {
                    if ([item isKindOfClass:[NSDictionary class]]) [queue addObject:item];
                }
            }
        }
    }
    if (learned.count == 0) return nil;
    NSUserDefaults *ud = [NSUserDefaults standardUserDefaults];
    NSArray *saved = [ud arrayForKey:$k3] ?: @[];
    NSMutableSet *all = [NSMutableSet setWithArray:saved];
    NSUInteger before = all.count;
    [all unionSet:learned];
    if (all.count > before) {
        [ud setObject:[all allObjects] forKey:$k3];
        [self recordStage:[NSString stringWithFormat:$k4,
                           (unsigned long)(all.count - before),
                           (unsigned long)all.count]];
    }
    return nil;
}""", K("-", C, "learnSceneCodesFromResponse:fallback:"))

    # -----------------------------------------------------------------------
    # 6. Log export (BOOL return, three candidate directories, keep 5 files).
    # -----------------------------------------------------------------------
    add(MGR, "-", "dumpLogSnapshot:", r"""- (BOOL)dumpLogSnapshot:(id)a0 {
    // AFP33 M | -[AntForestManager dumpLogSnapshot:] | evidence: .../dumpLogSnapshot_.c
    // 原文: 空数组直接 YES；写头部 4 行 + 每条记录一行；候选目录为固定路径、
    //       Documents/AntForestPort、NSTemporaryDirectory()/AntForestPort；
    //       每个目录写 latest + 时间戳文件，按 compare: 排序后仅保留 5 个历史文件。
    NSArray *logs = (NSArray *)a0;
    if (logs.count == 0) return YES;
    NSMutableString *text = [NSMutableString string];
    [text appendString:$k0];
    [text appendFormat:$k1, getCurrentDateTimeString()];
    [text appendFormat:$k2, (unsigned long)logs.count];
    [text appendString:$k3];
    for (id line in logs) [text appendFormat:$k4, line];

    NSFileManager *fm = [NSFileManager defaultManager];
    NSMutableArray *dirs = [NSMutableArray arrayWithObject:$k5];
    NSString *doc = [NSSearchPathForDirectoriesInDomains(NSDocumentDirectory,
                        NSUserDomainMask, YES) firstObject];
    if (doc.length) [dirs addObject:[doc stringByAppendingPathComponent:$k6]];
    [dirs addObject:[NSTemporaryDirectory() stringByAppendingPathComponent:$k6]];

    NSDateFormatter *f = [[NSDateFormatter alloc] init];
    [f setDateFormat:$k7];
    NSString *stamp = [f stringFromDate:[NSDate date]];
    for (NSString *dir in dirs) {
        if (dir.length == 0) continue;
        if (![fm fileExistsAtPath:dir]) {
            [fm createDirectoryAtPath:dir withIntermediateDirectories:YES
                           attributes:nil error:NULL];
        }
        NSString *latest = [dir stringByAppendingPathComponent:$k8];
        if (![text writeToFile:latest atomically:YES encoding:NSUTF8StringEncoding error:NULL])
            continue;
        NSString *named = [NSString stringWithFormat:$k9, stamp];
        [text writeToFile:[dir stringByAppendingPathComponent:named]
               atomically:YES encoding:NSUTF8StringEncoding error:NULL];
        NSMutableArray *old = [NSMutableArray array];
        for (NSString *name in [fm contentsOfDirectoryAtPath:dir error:NULL] ?: @[]) {
            if ([name hasPrefix:$k10] && ![name isEqualToString:$k8]) [old addObject:name];
        }
        [old sortUsingSelector:@selector(compare:)];
        while (old.count > 5) {
            [fm removeItemAtPath:[dir stringByAppendingPathComponent:[old firstObject]]
                           error:NULL];
            [old removeObjectAtIndex:0];
        }
        return YES;
    }
    return NO;
}""", K("-", C, "dumpLogSnapshot:"))
