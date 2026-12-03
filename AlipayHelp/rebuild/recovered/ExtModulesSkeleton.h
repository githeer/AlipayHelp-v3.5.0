//
//  ExtModulesSkeleton.h
//  v3.3.28-ci 扩展模块注册中心（骨架，手工整理版）
//
//  方法签名来自 dylib 符号表 E-008；类型依据语义给出最小合理推断。
//  与 AntForestExtModules.h（自动生成的原始签名版）并存：本文件用于编译骨架。
//

#import <Foundation/Foundation.h>

@interface AntForestExtModules : NSObject

+ (instancetype)shared;
+ (NSArray<NSString *> *)allModuleIds;
+ (NSString *)titleForModule:(NSString *)moduleId;
+ (NSString *)moduleIdForURL:(NSString *)url;

- (void)registerBridge:(id)bridge url:(NSString *)url moduleId:(NSString *)moduleId;
- (void)unregisterModule:(NSString *)moduleId;
- (BOOL)hasBridgeForModule:(NSString *)moduleId;

- (BOOL)enabledForModule:(NSString *)moduleId;
- (BOOL)cooldownPassedForModule:(NSString *)moduleId now:(NSDate *)now;
- (void)markRunForModule:(NSString *)moduleId now:(NSDate *)now;
- (void)resetCooldownForModule:(NSString *)moduleId;
- (void)resetAllCooldowns;

- (void)runModule:(NSString *)moduleId;
- (void)runAllRegisteredModules;

- (NSString *)statusSummary;
- (NSString *)drainLogForModule:(NSString *)moduleId bridge:(id)bridge;
- (NSString *)todayKey;

@property (nonatomic, assign) BOOL blindTrigger;
@property (nonatomic, strong) NSDictionary<NSString *, id> *bridges;
@property (nonatomic, strong) NSDictionary<NSString *, NSString *> *urls;
@property (nonatomic, strong) NSDictionary<NSString *, NSDate *> *lastRun;
@property (nonatomic, strong) NSDictionary<NSString *, NSNumber *> *daily;

@end
