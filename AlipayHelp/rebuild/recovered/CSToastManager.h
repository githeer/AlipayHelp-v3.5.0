// 恢复自 AntForestPort-v3.3.28-ci.dylib 符号表（只读静态取证）
// 方法签名有符号证据；参数/返回类型无证据，以 id 占位并标注 TODO。
// 本文件不含目标项目原始代码，不含 UI 文案/图标/资源。

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

@interface CSToastManager : NSObject

#pragma mark - Instance methods
- (id)defaultDuration;  // TODO: 返回类型未从静态证据恢复
- (id)defaultPosition;  // TODO: 返回类型未从静态证据恢复
- (id)init;  // TODO: 返回类型未从静态证据恢复
- (id)isQueueEnabled;  // TODO: 返回类型未从静态证据恢复
- (id)isTapToDismissEnabled;  // TODO: 返回类型未从静态证据恢复
- (id)setDefaultDuration:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)setDefaultPosition:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)setQueueEnabled:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)setSharedStyle:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)setTapToDismissEnabled:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)sharedStyle;  // TODO: 返回类型未从静态证据恢复

#pragma mark - Class methods
+ (id)defaultDuration;  // TODO: 返回类型未从静态证据恢复
+ (id)defaultPosition;  // TODO: 返回类型未从静态证据恢复
+ (id)isQueueEnabled;  // TODO: 返回类型未从静态证据恢复
+ (id)isTapToDismissEnabled;  // TODO: 返回类型未从静态证据恢复
+ (id)setDefaultDuration:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
+ (id)setDefaultPosition:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
+ (id)setQueueEnabled:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
+ (id)setSharedStyle:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
+ (id)setTapToDismissEnabled:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
+ (id)sharedManager;  // TODO: 返回类型未从静态证据恢复
+ (id)sharedStyle;  // TODO: 返回类型未从静态证据恢复

@end
