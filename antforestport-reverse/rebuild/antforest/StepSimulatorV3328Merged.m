#import "StepSimulator.h"
#import "AntForestManager.h"
#import <objc/message.h>
#import <objc/runtime.h>

static NSString * const AFStepSimulatorEnabledKey = @"afStepSimulatorEnabled";
static NSString * const AFStepSimulatorMinKey = @"afStepSimulatorMin";
static NSString * const AFStepSimulatorMaxKey = @"afStepSimulatorMax";
static NSString * const AFStepSimulatorModeKey = @"afStepSimulatorMode";

static const uint32_t AFStepSimulatorFNVOffset = 2166136261u;
static const uint32_t AFStepSimulatorFNVPrime = 16777619u;
static const NSTimeInterval AFStepSimulatorRandomReuseWindow = 1.0;

static NSInteger (*originalAPStepInfoNumberOfSteps)(id, SEL);
static id (*originalCMPedometerDataNumberOfSteps)(id, SEL);
static id (*originalHKStatisticsSumQuantity)(id, SEL);

@interface AFStepSimulator (Reporting)
- (void)reportReadFrom:(NSString *)api realStep:(NSInteger)realStep simulatedStep:(NSInteger)simulatedStep;
@end

static void stepSimulatorHookMarker(id self, SEL _cmd) {}

static NSInteger AFStepSimulatorValue(NSInteger realStep) {
    return [[AFStepSimulator shared] simulatedStepForRealStep:realStep];
}

static NSInteger stepSimulatorAPStepInfoNumberOfSteps(id self, SEL _cmd) {
    NSInteger realStep = originalAPStepInfoNumberOfSteps ? originalAPStepInfoNumberOfSteps(self, _cmd) : 0;
    NSInteger simulated = AFStepSimulatorValue(realStep);
    [[AFStepSimulator shared] reportReadFrom:@"APStepInfo.numberOfSteps" realStep:realStep simulatedStep:simulated];
    return simulated;
}

static id stepSimulatorCMPedometerDataNumberOfSteps(id self, SEL _cmd) {
    id realValue = originalCMPedometerDataNumberOfSteps ? originalCMPedometerDataNumberOfSteps(self, _cmd) : nil;
    if (![realValue respondsToSelector:@selector(integerValue)]) return realValue;
    AFStepSimulator *simulator = AFStepSimulator.shared;
    NSInteger realStep = [realValue integerValue];
    NSInteger simulated = AFStepSimulatorValue(realStep);
    [simulator reportReadFrom:@"CMPedometerData.numberOfSteps" realStep:realStep simulatedStep:simulated];
    return simulator.enabled ? @(simulated) : realValue;
}

static id stepSimulatorHKStatisticsSumQuantity(id self, SEL _cmd) {
    id realQuantity = originalHKStatisticsSumQuantity ? originalHKStatisticsSumQuantity(self, _cmd) : nil;
    AFStepSimulator *simulator = AFStepSimulator.shared;
    if (!simulator.enabled || ![realQuantity respondsToSelector:@selector(doubleValueForUnit:)]) return realQuantity;
    Class unitClass = NSClassFromString(@"HKUnit");
    Class quantityClass = NSClassFromString(@"HKQuantity");
    SEL countUnit = NSSelectorFromString(@"countUnit");
    SEL valueForUnit = NSSelectorFromString(@"doubleValueForUnit:");
    SEL quantityWithUnit = NSSelectorFromString(@"quantityWithUnit:doubleValue:");
    if (!unitClass || !quantityClass || ![unitClass respondsToSelector:countUnit] || ![quantityClass respondsToSelector:quantityWithUnit]) return realQuantity;
    id unit = ((id (*)(id, SEL))objc_msgSend)(unitClass, countUnit);
    if (!unit) return realQuantity;
    double realValue = ((double (*)(id, SEL, id))objc_msgSend)(realQuantity, valueForUnit, unit);
    NSInteger simulated = AFStepSimulatorValue((NSInteger)realValue);
    [simulator reportReadFrom:@"HKStatistics.sumQuantity" realStep:(NSInteger)realValue simulatedStep:simulated];
    return ((id (*)(id, SEL, id, double))objc_msgSend)(quantityClass, quantityWithUnit, unit, (double)simulated) ?: realQuantity;
}

@interface AFStepSimulator ()
@property (nonatomic) BOOL enabled;
@property (nonatomic) NSInteger minStep;
@property (nonatomic) NSInteger maxStep;
@property (nonatomic) AFStepSimulatorMode mode;
@property (nonatomic) NSInteger recentRandomStep;
@property (nonatomic) NSTimeInterval recentRandomStepTime;
@property (nonatomic, strong) NSMutableSet<NSString *> *hookedAPIs;
@property (nonatomic, strong) NSMutableSet<NSString *> *reportedAPIs;
- (void)reportReadFrom:(NSString *)api realStep:(NSInteger)realStep simulatedStep:(NSInteger)simulatedStep;
@end

@implementation AFStepSimulator

+ (instancetype)shared {
    static AFStepSimulator *instance;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{ instance = [[self alloc] initPrivate]; });
    return instance;
}

- (instancetype)init { return [AFStepSimulator shared]; }

- (instancetype)initPrivate {
    self = [super init];
    if (self) {
        NSUserDefaults *defaults = NSUserDefaults.standardUserDefaults;
        _enabled = [defaults boolForKey:AFStepSimulatorEnabledKey];
        _minStep = [defaults objectForKey:AFStepSimulatorMinKey] ? [defaults integerForKey:AFStepSimulatorMinKey] : 8000;
        _maxStep = [defaults objectForKey:AFStepSimulatorMaxKey] ? [defaults integerForKey:AFStepSimulatorMaxKey] : 10000;
        _mode = [defaults integerForKey:AFStepSimulatorModeKey];
        _hookedAPIs = NSMutableSet.set;
        _reportedAPIs = NSMutableSet.set;
    }
    return self;
}

- (void)updateEnabled:(BOOL)enabled minStep:(NSInteger)minStep maxStep:(NSInteger)maxStep mode:(AFStepSimulatorMode)mode {
    self.enabled = enabled;
    self.minStep = minStep;
    self.maxStep = maxStep;
    self.mode = mode;
    self.recentRandomStep = 0;
    self.recentRandomStepTime = 0;
    NSUserDefaults *defaults = NSUserDefaults.standardUserDefaults;
    [defaults setBool:enabled forKey:AFStepSimulatorEnabledKey];
    [defaults setInteger:minStep forKey:AFStepSimulatorMinKey];
    [defaults setInteger:maxStep forKey:AFStepSimulatorMaxKey];
    [defaults setInteger:mode forKey:AFStepSimulatorModeKey];
    NSLog(@"[AntForestStepSim] %@ mode=%ld range=%ld-%ld", enabled ? @"enabled" : @"disabled", (long)mode, (long)minStep, (long)maxStep);
    [self installAvailableHooks];
}

- (NSInteger)simulatedStepForRealStep:(NSInteger)realStep {
    if (!self.enabled || self.minStep < 1 || self.maxStep < self.minStep || self.maxStep > 1000000) return realStep;
    uint32_t range = (uint32_t)(self.maxStep - self.minStep + 1);
    if (self.mode == AFStepSimulatorModeRandomOnRead) {
        @synchronized (self) {
            NSTimeInterval now = NSDate.timeIntervalSinceReferenceDate;
            // ponytail: time-window chain detection; use an explicit page-refresh signal if one becomes available.
            if (self.recentRandomStep && now - self.recentRandomStepTime < AFStepSimulatorRandomReuseWindow) return self.recentRandomStep;
            self.recentRandomStep = self.minStep + (NSInteger)arc4random_uniform(range);
            self.recentRandomStepTime = now;
            return self.recentRandomStep;
        }
    }
    NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
    formatter.dateFormat = @"yyyy-MM-dd";
    formatter.locale = [NSLocale localeWithLocaleIdentifier:@"en_US_POSIX"];
    formatter.timeZone = NSTimeZone.localTimeZone;
    NSString *seed = [NSString stringWithFormat:@"%@|%ld|%ld", [formatter stringFromDate:NSDate.date], (long)self.minStep, (long)self.maxStep];
    uint32_t hash = AFStepSimulatorFNVOffset;
    for (const unsigned char *p = (const unsigned char *)seed.UTF8String; p && *p; p++) { hash ^= *p; hash *= AFStepSimulatorFNVPrime; }
    return self.minStep + (NSInteger)(hash % range);
}

- (BOOL)installHookForClass:(Class)cls selector:(SEL)selector replacement:(IMP)replacement original:(IMP *)original name:(NSString *)name {
    if (!cls || !class_getInstanceMethod(cls, selector)) return NO;
    SEL marker = NSSelectorFromString([@"afStepSimulatorHook_" stringByAppendingString:[name stringByReplacingOccurrencesOfString:@"." withString:@"_"]]);
    if (!class_addMethod(cls, marker, (IMP)stepSimulatorHookMarker, "v@:")) return YES;
    Method method = class_getInstanceMethod(cls, selector);
    *original = method_setImplementation(method, replacement);
    [self.hookedAPIs addObject:name];
    NSLog(@"[AntForestStepSim] hooked %@", name);
    return YES;
}

- (void)installAvailableHooks {
    @synchronized (self) {
        [self installHookForClass:NSClassFromString(@"APStepInfo") selector:@selector(numberOfSteps) replacement:(IMP)stepSimulatorAPStepInfoNumberOfSteps original:(IMP *)&originalAPStepInfoNumberOfSteps name:@"APStepInfo.numberOfSteps"];
        [self installHookForClass:NSClassFromString(@"CMPedometerData") selector:@selector(numberOfSteps) replacement:(IMP)stepSimulatorCMPedometerDataNumberOfSteps original:(IMP *)&originalCMPedometerDataNumberOfSteps name:@"CMPedometerData.numberOfSteps"];
        [self installHookForClass:NSClassFromString(@"HKStatistics") selector:@selector(sumQuantity) replacement:(IMP)stepSimulatorHKStatisticsSumQuantity original:(IMP *)&originalHKStatisticsSumQuantity name:@"HKStatistics.sumQuantity"];
    }
}

- (void)reportReadFrom:(NSString *)api realStep:(NSInteger)realStep simulatedStep:(NSInteger)simulatedStep {
    if (!self.enabled) return;
    @synchronized (self) {
        if ([self.reportedAPIs containsObject:api]) return;
        [self.reportedAPIs addObject:api];
        NSLog(@"[AntForestStepSim] hit %@ real=%ld simulated=%ld", api, (long)realStep, (long)simulatedStep);
        if (realStep != simulatedStep && self.reportedAPIs.count == 1) {
            [[AntForestManager sharedInstance] recordStage:[NSString stringWithFormat:@"步数模拟 · 真实 %ld 步 → 模拟 %ld 步", (long)realStep, (long)simulatedStep]];
        }
    }
}

- (NSString *)hookStatusText {
    if (!self.hookedAPIs.count) return @"等待支付宝计步接口加载";
    return [NSString stringWithFormat:@"已挂钩：%@", [[self.hookedAPIs.allObjects sortedArrayUsingSelector:@selector(compare:)] componentsJoinedByString:@"、"]];
}


// ===== AFP33 v3.3.28-ci restored selectors =====
- (id)enabled {
    // AFP33 L1 | addr 0xdd7c4 | AFStepSimulator -[enabled]
    // evidence: capture/decompiled-arm64/objc-methods/AFStepSimulator/enabled.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // bool AFStepSimulator::enabled(ID param_1,SEL param_2)
    //
    // {
    //   return *(byte *)(param_1 + 8) & 1;
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (void)setEnabled:(id)a0 {
    // AFP33 L1 | addr 0xdd7e4 | AFStepSimulator -[setEnabled:]
    // evidence: capture/decompiled-arm64/objc-methods/AFStepSimulator/setEnabled_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x14 bytes */
    //
    // void AFStepSimulator::setEnabled_(ID param_1,SEL param_2,bool param_3)
    //
    // {
    //   *(byte *)(param_1 + 8) = (byte)param_3 & 1;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
}

- (id)minStep {
    // AFP33 L1 | addr 0xdd80c | AFStepSimulator -[minStep]
    // evidence: capture/decompiled-arm64/objc-methods/AFStepSimulator/minStep.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // long_long AFStepSimulator::minStep(ID param_1,SEL param_2)
    //
    // {
    //   return *(long_long *)(param_1 + 0x10);
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (void)setMinStep:(id)a0 {
    // AFP33 L1 | addr 0xdd828 | AFStepSimulator -[setMinStep:]
    // evidence: capture/decompiled-arm64/objc-methods/AFStepSimulator/setMinStep_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AFStepSimulator::setMinStep_(ID param_1,SEL param_2,long_long param_3)
    //
    // {
    //   *(long_long *)(param_1 + 0x10) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
}

- (id)maxStep {
    // AFP33 L1 | addr 0xdd84c | AFStepSimulator -[maxStep]
    // evidence: capture/decompiled-arm64/objc-methods/AFStepSimulator/maxStep.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // long_long AFStepSimulator::maxStep(ID param_1,SEL param_2)
    //
    // {
    //   return *(long_long *)(param_1 + 0x18);
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (void)setMaxStep:(id)a0 {
    // AFP33 L1 | addr 0xdd868 | AFStepSimulator -[setMaxStep:]
    // evidence: capture/decompiled-arm64/objc-methods/AFStepSimulator/setMaxStep_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AFStepSimulator::setMaxStep_(ID param_1,SEL param_2,long_long param_3)
    //
    // {
    //   *(long_long *)(param_1 + 0x18) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
}

- (id)mode {
    // AFP33 L1 | addr 0xdd88c | AFStepSimulator -[mode]
    // evidence: capture/decompiled-arm64/objc-methods/AFStepSimulator/mode.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // long_long AFStepSimulator::mode(ID param_1,SEL param_2)
    //
    // {
    //   return *(long_long *)(param_1 + 0x20);
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (void)setMode:(id)a0 {
    // AFP33 L1 | addr 0xdd8a8 | AFStepSimulator -[setMode:]
    // evidence: capture/decompiled-arm64/objc-methods/AFStepSimulator/setMode_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AFStepSimulator::setMode_(ID param_1,SEL param_2,long_long param_3)
    //
    // {
    //   *(long_long *)(param_1 + 0x20) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
}

- (id)recentRandomStep {
    // AFP33 L1 | addr 0xdd8cc | AFStepSimulator -[recentRandomStep]
    // evidence: capture/decompiled-arm64/objc-methods/AFStepSimulator/recentRandomStep.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // long_long AFStepSimulator::recentRandomStep(ID param_1,SEL param_2)
    //
    // {
    //   return *(long_long *)(param_1 + 0x28);
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (void)setRecentRandomStep:(id)a0 {
    // AFP33 L1 | addr 0xdd8e8 | AFStepSimulator -[setRecentRandomStep:]
    // evidence: capture/decompiled-arm64/objc-methods/AFStepSimulator/setRecentRandomStep_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AFStepSimulator::setRecentRandomStep_(ID param_1,SEL param_2,long_long param_3)
    //
    // {
    //   *(long_long *)(param_1 + 0x28) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
}

- (id)recentRandomStepTime {
    // AFP33 L1 | addr 0xdd90c | AFStepSimulator -[recentRandomStepTime]
    // evidence: capture/decompiled-arm64/objc-methods/AFStepSimulator/recentRandomStepTime.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // double AFStepSimulator::recentRandomStepTime(ID param_1,SEL param_2)
    //
    // {
    //   return *(double *)(param_1 + 0x30);
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (void)setRecentRandomStepTime:(id)a0 {
    // AFP33 L1 | addr 0xdd928 | AFStepSimulator -[setRecentRandomStepTime:]
    // evidence: capture/decompiled-arm64/objc-methods/AFStepSimulator/setRecentRandomStepTime_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AFStepSimulator::setRecentRandomStepTime_(ID param_1,SEL param_2,double param_3)
    //
    // {
    //   *(double *)(param_1 + 0x30) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
}

- (id)hookedAPIs {
    // AFP33 L1 | addr 0xdd94c | AFStepSimulator -[hookedAPIs]
    // evidence: capture/decompiled-arm64/objc-methods/AFStepSimulator/hookedAPIs.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AFStepSimulator::hookedAPIs(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + 0x38);
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (void)setHookedAPIs:(id)a0 {
    // AFP33 L1 | addr 0xdd968 | AFStepSimulator -[setHookedAPIs:]
    // evidence: capture/decompiled-arm64/objc-methods/AFStepSimulator/setHookedAPIs_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AFStepSimulator::setHookedAPIs_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + 0x38) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
}

- (id)reportedAPIs {
    // AFP33 L1 | addr 0xdd99c | AFStepSimulator -[reportedAPIs]
    // evidence: capture/decompiled-arm64/objc-methods/AFStepSimulator/reportedAPIs.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AFStepSimulator::reportedAPIs(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + 0x40);
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (void)setReportedAPIs:(id)a0 {
    // AFP33 L1 | addr 0xdd9b8 | AFStepSimulator -[setReportedAPIs:]
    // evidence: capture/decompiled-arm64/objc-methods/AFStepSimulator/setReportedAPIs_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AFStepSimulator::setReportedAPIs_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + 0x40) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
}

@end
