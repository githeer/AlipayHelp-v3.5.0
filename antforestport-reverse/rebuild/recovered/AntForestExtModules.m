//
//  AntForestExtModules.m
//  v3.3.28-ci 扩展模块注册中心 — 恢复骨架
//
//  方法签名来自 dylib 符号表（E-008），方法行为未从静态证据恢复。
//  本文件是「可编译的行为占位实现」，每个方法都标注 TODO，不伪造原版逻辑。
//  禁止在此文件中加入任何账号、登录态、他人私有接口数据。
//

#import <Foundation/Foundation.h>
#import "ExtModulesSkeleton.h"
#import "AFPRecoveredConstants.h"

@interface AntForestExtModules ()
@property (nonatomic, strong) NSMutableDictionary<NSString *, id> *bridges;
@property (nonatomic, strong) NSMutableDictionary<NSString *, NSString *> *urls;
@property (nonatomic, strong) NSMutableDictionary<NSString *, NSDate *> *lastRun;
@property (nonatomic, strong) NSMutableDictionary<NSString *, NSNumber *> *daily;
@property (nonatomic, assign) BOOL blindTrigger;
@end

@implementation AntForestExtModules

+ (instancetype)shared {
    static AntForestExtModules *instance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{ instance = [[self alloc] init]; });
    return instance;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        _bridges = [NSMutableDictionary dictionary];
        _urls = [NSMutableDictionary dictionary];
        _lastRun = [NSMutableDictionary dictionary];
        _daily = [NSMutableDictionary dictionary];
        _blindTrigger = NO;
    }
    return self;
}

#pragma mark - 模块标识

+ (NSArray<NSString *> *)allModuleIds {
    // TODO: 完整列表需从 __cstring 中 enableModule* 键与模块注册调用交叉验证
    return @[AFPModuleReading, AFPModuleSesame, AFPModuleAntstall, AFPModuleDodo,
             AFPModuleNeverland, AFPModuleSports, AFPModuleGoldenbean, AFPModuleLoanpromo];
}

+ (NSString *)titleForModule:(NSString *)moduleId {
    // TODO: 展示标题未从静态证据恢复；不包含原版 UI 文案
    return moduleId ?: @"";
}

+ (NSString *)moduleIdForURL:(NSString *)url {
    if (url.length == 0) return nil;
    return [[self shared].urls objectForKey:url];
}

#pragma mark - 注册 / 注销

- (void)registerBridge:(id)bridge url:(NSString *)url moduleId:(NSString *)moduleId {
    if (!bridge || url.length == 0 || moduleId.length == 0) return;  // 边界：空输入
    self.bridges[moduleId] = bridge;
    self.urls[url] = moduleId;
    // TODO: 原版是否在这条路径上触发首次 runModule: 无证据
}

- (void)unregisterModule:(NSString *)moduleId {
    if (moduleId.length == 0) return;
    [self.bridges removeObjectForKey:moduleId];
    for (NSString *url in [self.urls allKeys]) {
        if ([[self.urls objectForKey:url] isEqualToString:moduleId]) {
            [self.urls removeObjectForKey:url];
        }
    }
    [self.lastRun removeObjectForKey:moduleId];
}

- (BOOL)hasBridgeForModule:(NSString *)moduleId {
    return moduleId.length > 0 && self.bridges[moduleId] != nil;
}

#pragma mark - 开关与调度

- (BOOL)enabledForModule:(NSString *)moduleId {
    if (moduleId.length == 0) return NO;
    // TODO: 存储位置（NSUserDefaults / plist）无静态证据，此处用标准 Defaults 占位
    return [[NSUserDefaults standardUserDefaults] boolForKey:moduleId];
}

- (BOOL)cooldownPassedForModule:(NSString *)moduleId now:(NSDate *)now {
    NSDate *last = self.lastRun[moduleId];
    if (!last) return YES;
    // TODO: 冷却时长无静态证据；使用 300 秒占位（与 main 骨架后台循环默认值一致）
    return [now timeIntervalSinceDate:last] >= 300.0;
}

- (void)markRunForModule:(NSString *)moduleId now:(NSDate *)now {
    if (moduleId.length == 0) return;
    self.lastRun[moduleId] = now ?: [NSDate date];
}

- (void)resetCooldownForModule:(NSString *)moduleId {
    if (moduleId.length == 0) return;
    [self.lastRun removeObjectForKey:moduleId];
}

- (void)resetAllCooldowns {
    [self.lastRun removeAllObjects];
    [self.daily removeAllObjects];
}

#pragma mark - 执行（行为占位）

- (void)runModule:(NSString *)moduleId {
    if (![self enabledForModule:moduleId]) return;
    if (![self cooldownPassedForModule:moduleId now:[NSDate date]]) return;
    // TODO: 各模块的内部脚本与 RPC 调用未从静态证据恢复。
    //       此处刻意不实现任何自动化动作；仅记录一次运行标记。
    [self markRunForModule:moduleId now:[NSDate date]];
}

- (void)runAllRegisteredModules {
    for (NSString *moduleId in self.bridges) {
        [self runModule:moduleId];
    }
}

#pragma mark - 状态与日志

- (NSString *)statusSummary {
    NSMutableString *s = [NSMutableString string];
    for (NSString *moduleId in [[self class] allModuleIds]) {
        [s appendFormat:@"%@: %@\n", moduleId,
         [self enabledForModule:moduleId] ? @"ON" : @"OFF"];
    }
    return s.copy;
}

- (NSString *)drainLogForModule:(NSString *)moduleId bridge:(id)bridge {
    // TODO: 原版日志格式无证据；返回空占位，不复制原版文案
    return @"";
}

#pragma mark - todayKey（日期边界）

- (NSString *)todayKey {
    NSDateFormatter *f = [[NSDateFormatter alloc] init];
    f.dateFormat = @"yyyy-MM-dd";
    return [f stringFromDate:[NSDate date]];
}

@end
