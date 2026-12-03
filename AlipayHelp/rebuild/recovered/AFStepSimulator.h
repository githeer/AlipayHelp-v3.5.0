// 恢复自 AntForestPort-v3.3.28-ci.dylib 符号表（只读静态取证）
// 方法签名有符号证据；参数/返回类型无证据，以 id 占位并标注 TODO。
// 本文件不含目标项目原始代码，不含 UI 文案/图标/资源。

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

@interface AFStepSimulator : NSObject

#pragma mark - Instance methods
- (id)enabled;  // TODO: 返回类型未从静态证据恢复
- (id)hookStatusText;  // TODO: 返回类型未从静态证据恢复
- (id)hookedAPIs;  // TODO: 返回类型未从静态证据恢复
- (id)init;  // TODO: 返回类型未从静态证据恢复
- (id)initPrivate;  // TODO: 返回类型未从静态证据恢复
- (id)installAvailableHooks;  // TODO: 返回类型未从静态证据恢复
- (id)installHookForClass:(id)arg0 selector:(id)arg1 replacement:(id)arg2 original:(id)arg3 name:(id)arg4;  // TODO: 参数/返回类型未从静态证据恢复
- (id)maxStep;  // TODO: 返回类型未从静态证据恢复
- (id)minStep;  // TODO: 返回类型未从静态证据恢复
- (id)mode;  // TODO: 返回类型未从静态证据恢复
- (id)recentRandomStep;  // TODO: 返回类型未从静态证据恢复
- (id)recentRandomStepTime;  // TODO: 返回类型未从静态证据恢复
- (id)reportReadFrom:(id)arg0 realStep:(id)arg1 simulatedStep:(id)arg2;  // TODO: 参数/返回类型未从静态证据恢复
- (id)reportedAPIs;  // TODO: 返回类型未从静态证据恢复
- (id)setEnabled:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)setHookedAPIs:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)setMaxStep:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)setMinStep:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)setMode:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)setRecentRandomStep:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)setRecentRandomStepTime:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)setReportedAPIs:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)simulatedStepForRealStep:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)updateEnabled:(id)arg0 minStep:(id)arg1 maxStep:(id)arg2 mode:(id)arg3;  // TODO: 参数/返回类型未从静态证据恢复

#pragma mark - Class methods
+ (id)shared;  // TODO: 返回类型未从静态证据恢复

@end
