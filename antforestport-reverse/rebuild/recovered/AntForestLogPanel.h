// 恢复自 AntForestPort-v3.3.28-ci.dylib 符号表（只读静态取证）
// 方法签名有符号证据；参数/返回类型无证据，以 id 占位并标注 TODO。
// 本文件不含目标项目原始代码，不含 UI 文案/图标/资源。

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

@interface AntForestLogPanel : NSObject

#pragma mark - Instance methods
- (id)clearLogs;  // TODO: 返回类型未从静态证据恢复
- (id)copyDiagnosticLogs:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)iconWithName:(id)arg0 size:(id)arg1;  // TODO: 参数/返回类型未从静态证据恢复
- (id)intervalButton;  // TODO: 返回类型未从静态证据恢复
- (id)onLogUpdated;  // TODO: 返回类型未从静态证据恢复
- (id)refresh;  // TODO: 返回类型未从静态证据恢复
- (id)setIntervalButton:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)setStatusLabel:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)setTableView:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)setTodayLabel:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)setTotalLabel:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)showIntervalSettings;  // TODO: 返回类型未从静态证据恢复
- (id)showSettings;  // TODO: 返回类型未从静态证据恢复
- (id)statLabelWithPrefix:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)statWithIcon:(id)arg0 label:(id)arg1;  // TODO: 参数/返回类型未从静态证据恢复
- (id)statusLabel;  // TODO: 返回类型未从静态证据恢复
- (id)tableView;  // TODO: 返回类型未从静态证据恢复
- (id)tableView:(id)arg0 cellForRowAtIndexPath:(id)arg1;  // TODO: 参数/返回类型未从静态证据恢复
- (id)tableView:(id)arg0 numberOfRowsInSection:(id)arg1;  // TODO: 参数/返回类型未从静态证据恢复
- (id)todayLabel;  // TODO: 返回类型未从静态证据恢复
- (id)toggleAutoCollect:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)toggleAutoRain:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)toggleBackgroundLoop:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)toggleScheduledCollect:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)toggleSelfCollect:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)topBarButtonWithIcon:(id)arg0 action:(id)arg1 accessibilityLabel:(id)arg2;  // TODO: 参数/返回类型未从静态证据恢复
- (id)totalLabel;  // TODO: 返回类型未从静态证据恢复
- (id)updateIntervalLabel;  // TODO: 返回类型未从静态证据恢复
- (id)viewDidLoad;  // TODO: 返回类型未从静态证据恢复

@end
