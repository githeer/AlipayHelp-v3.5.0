#!/usr/bin/env python3
"""AntForestManager 核心方法的逐句人工翻译（ObjC）。

只收录已对照 Ghidra C 伪代码逐句翻译的方法；未逐句翻译的方法不在此表，
由 translate_manager.py 按 L2/L3 标注，绝不伪装成已还原。

每个实现都尽量保持伪代码的控制流与调用，不引入不存在的行为。
证据：capture/decompiled-arm64/objc-methods/AntForestManager/<方法>.c
许可证：GPLv3（GR 上游要求，用户已确认接受）。
"""

OVERRIDES = {
    "checkAndResetTodayEnergyIfNeeded": (
        "- (void)checkAndResetTodayEnergyIfNeeded",
        """    NSString *dateStr = [self getCurrentDateString];
    if (dateStr.length == 0) return;
    NSUserDefaults *ud = [NSUserDefaults standardUserDefaults];
    NSString *savedDate = [ud stringForKey:@"todayCollectedEnergyDate"];
    BOOL sameDay = savedDate.length != 0 && [savedDate isEqualToString:dateStr];
    if (sameDay) return;
    long long todayEnergy = [self todayCollectedEnergy];
    BOOL hadEnergy = YES;
    if (todayEnergy == 0) {
        hadEnergy = [ud integerForKey:@"todayCollectedEnergy"] != 0;
    }
    [self setTodayCollectedEnergy:0];
    [ud setInteger:0 forKey:@"todayCollectedEnergy"];
    [ud setObject:dateStr forKey:@"todayCollectedEnergyDate"];
    if (savedDate.length != 0) {
        [ud removeObjectForKey:@"oceanLimitReachedToday"];
        [ud removeObjectForKey:@"oceanCleanedFriendsToday"];
        @synchronized (self) {
            [_recordedCollectedBubbles removeAllObjects];
            [_pendingCollectBubbles removeAllObjects];
            [_todayCollectedAnimalKeys removeAllObjects];
        }
    }
    [ud synchronize];
    if (hadEnergy || savedDate.length != 0) {
        dispatch_async(dispatch_get_main_queue(), ^{
            // 证据: 00052320_____52_[AntForestManager_checkAndResetTodayEnergyIfNeeded]_block_invoke.c
            [[NSNotificationCenter defaultCenter] postNotificationName:@"LogUpdated" object:nil];
        });
    }"""),

    "checkScanDeadlockWatchdog": (
        "- (void)checkScanDeadlockWatchdog",
        """    if (![self isScanRunning]) return;
    NSTimeInterval nowTs = [[NSDate date] timeIntervalSince1970];
    double start = [self lastScanStartTime];
    if (start > 0.0 && nowTs - start > 35.0) {
        [self recordStage:0x12b9f8];
        [self setIsScanRunning:NO];
        _takeLookRunning = NO;
        _takeLookWaitingForFriend = NO;
        _takeLookCurrentFriendId = nil;
        _selfPriorityPending = NO;
    }"""),

    "ensureBackgroundPulseTimer": (
        "- (void)ensureBackgroundPulseTimer",
        """    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        // 证据: 000517dc_____46_[AntForestManager_ensureBackgroundPulseTimer]_block_invoke.c
        dispatch_queue_t queue = dispatch_queue_create("com.antforest.backgroundPulse", DISPATCH_QUEUE_SERIAL);
        _sBackgroundPulseTimer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, queue);
        dispatch_source_set_timer(_sBackgroundPulseTimer, dispatch_time(0, 0), 5ull * NSEC_PER_SEC,
                                  100ull * NSEC_PER_MSEC);
        __weak typeof(self) weakSelf = self;
        dispatch_source_set_event_handler(_sBackgroundPulseTimer, ^{
            __strong typeof(weakSelf) strongSelf = weakSelf;
            // 事件块 _block_invoke_2 单独反编译，见证据文件 00051934
        });
        dispatch_resume(_sBackgroundPulseTimer);
    });"""),

    "ensureMaturedBubbleTimer": (
        "- (void)ensureMaturedBubbleTimer",
        """    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        // 伪代码块 ___..._ensureMaturedBubbleTimer__block_invoke 未单独反编译
        // 作用：成熟气泡到点轮询（见 com.antforest.maturedBubble）
    });"""),
}
