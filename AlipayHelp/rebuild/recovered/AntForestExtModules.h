// 恢复自 AntForestPort-v3.3.28-ci.dylib 符号表（只读静态取证）
// 方法签名有符号证据；参数/返回类型无证据，以 id 占位并标注 TODO。
// 本文件不含目标项目原始代码，不含 UI 文案/图标/资源。

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

@interface AntForestExtModules : NSObject

#pragma mark - Instance methods
- (id)blindTrigger;  // TODO: 返回类型未从静态证据恢复
- (id)bridges;  // TODO: 返回类型未从静态证据恢复
- (id)cooldownPassedForModule:(id)arg0 now:(id)arg1;  // TODO: 参数/返回类型未从静态证据恢复
- (id)daily;  // TODO: 返回类型未从静态证据恢复
- (id)drainLogForModule:(id)arg0 bridge:(id)arg1;  // TODO: 参数/返回类型未从静态证据恢复
- (id)enabledForModule:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)hasBridgeForModule:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)init;  // TODO: 返回类型未从静态证据恢复
- (id)lastRun;  // TODO: 返回类型未从静态证据恢复
- (id)markRunForModule:(id)arg0 now:(id)arg1;  // TODO: 参数/返回类型未从静态证据恢复
- (id)registerBridge:(id)arg0 url:(id)arg1 moduleId:(id)arg2;  // TODO: 参数/返回类型未从静态证据恢复
- (id)resetAllCooldowns;  // TODO: 返回类型未从静态证据恢复
- (id)resetCooldownForModule:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)runAllRegisteredModules;  // TODO: 返回类型未从静态证据恢复
- (id)runModule:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)setBlindTrigger:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)setBridges:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)setDaily:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)setLastRun:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)setUrls:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)statusSummary;  // TODO: 返回类型未从静态证据恢复
- (id)todayKey;  // TODO: 返回类型未从静态证据恢复
- (id)unregisterModule:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)urls;  // TODO: 返回类型未从静态证据恢复

#pragma mark - Class methods
+ (id)allModuleIds;  // TODO: 返回类型未从静态证据恢复
+ (id)moduleIdForURL:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
+ (id)shared;  // TODO: 返回类型未从静态证据恢复
+ (id)titleForModule:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复

@end
