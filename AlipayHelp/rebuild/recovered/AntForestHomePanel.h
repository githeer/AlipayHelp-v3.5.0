// 恢复自 AntForestPort-v3.3.28-ci.dylib 符号表（只读静态取证）
// 方法签名有符号证据；参数/返回类型无证据，以 id 占位并标注 TODO。
// 本文件不含目标项目原始代码，不含 UI 文案/图标/资源。

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

@interface AntForestHomePanel : NSObject

#pragma mark - Instance methods
- (id)closeSelf;  // TODO: 返回类型未从静态证据恢复
- (id)copyLogs;  // TODO: 返回类型未从静态证据恢复
- (id)logTable;  // TODO: 返回类型未从静态证据恢复
- (id)logs;  // TODO: 返回类型未从静态证据恢复
- (id)openSettings;  // TODO: 返回类型未从静态证据恢复
- (id)openTaskList;  // TODO: 返回类型未从静态证据恢复
- (id)refreshData;  // TODO: 返回类型未从静态证据恢复
- (id)setLogTable:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)setLogs:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)setStatusLabel:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)setTimer:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)setTodayLabel:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)setTotalLabel:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)statCaptionLabel:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)statValueLabel;  // TODO: 返回类型未从静态证据恢复
- (id)statusLabel;  // TODO: 返回类型未从静态证据恢复
- (id)tableView:(id)arg0 cellForRowAtIndexPath:(id)arg1;  // TODO: 参数/返回类型未从静态证据恢复
- (id)tableView:(id)arg0 numberOfRowsInSection:(id)arg1;  // TODO: 参数/返回类型未从静态证据恢复
- (id)timer;  // TODO: 返回类型未从静态证据恢复
- (id)todayLabel;  // TODO: 返回类型未从静态证据恢复
- (id)toggleSwitch:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)totalLabel;  // TODO: 返回类型未从静态证据恢复
- (id)viewDidLoad;  // TODO: 返回类型未从静态证据恢复

@end
