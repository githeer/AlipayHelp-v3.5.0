// 恢复自 AntForestPort-v3.3.28-ci.dylib 符号表（只读静态取证）
// 方法签名有符号证据；参数/返回类型无证据，以 id 占位并标注 TODO。
// 本文件不含目标项目原始代码，不含 UI 文案/图标/资源。

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

@interface AntForestSchedulePanel : NSObject

#pragma mark - Instance methods
- (id)addTime;  // TODO: 返回类型未从静态证据恢复
- (id)close;  // TODO: 返回类型未从静态证据恢复
- (id)editingIndex;  // TODO: 返回类型未从静态证据恢复
- (id)emptyLabel;  // TODO: 返回类型未从静态证据恢复
- (id)handleDeleteButton:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)picker;  // TODO: 返回类型未从静态证据恢复
- (id)saveButton;  // TODO: 返回类型未从静态证据恢复
- (id)setEditingIndex:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)setEmptyLabel:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)setPicker:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)setSaveButton:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)setTableView:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)tableView;  // TODO: 返回类型未从静态证据恢复
- (id)tableView:(id)arg0 cellForRowAtIndexPath:(id)arg1;  // TODO: 参数/返回类型未从静态证据恢复
- (id)tableView:(id)arg0 commitEditingStyle:(id)arg1 forRowAtIndexPath:(id)arg2;  // TODO: 参数/返回类型未从静态证据恢复
- (id)tableView:(id)arg0 didSelectRowAtIndexPath:(id)arg1;  // TODO: 参数/返回类型未从静态证据恢复
- (id)tableView:(id)arg0 numberOfRowsInSection:(id)arg1;  // TODO: 参数/返回类型未从静态证据恢复
- (id)toggle:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)updateEmptyState;  // TODO: 返回类型未从静态证据恢复
- (id)viewDidLoad;  // TODO: 返回类型未从静态证据恢复

@end
