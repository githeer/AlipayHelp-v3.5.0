// 恢复自 AntForestPort-v3.3.28-ci.dylib 符号表（只读静态取证）
// 方法签名有符号证据；参数/返回类型无证据，以 id 占位并标注 TODO。
// 本文件不含目标项目原始代码，不含 UI 文案/图标/资源。

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

@interface Tool : NSObject

#pragma mark - Class methods
+ (id)Alert:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
+ (id)CurTimeFormatStr;  // TODO: 返回类型未从静态证据恢复
+ (id)CurTimestamp;  // TODO: 返回类型未从静态证据恢复
+ (id)Toast:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
+ (id)extractTitleFromXMLString:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复

@end
