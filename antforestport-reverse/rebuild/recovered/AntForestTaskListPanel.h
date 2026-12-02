// 恢复自 AntForestPort-v3.3.28-ci.dylib 符号表（只读静态取证）
// 方法签名有符号证据；参数/返回类型无证据，以 id 占位并标注 TODO。
// 本文件不含目标项目原始代码，不含 UI 文案/图标/资源。

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

@interface AntForestTaskListPanel : NSObject

#pragma mark - Instance methods
- (id)badgeColorForLevel:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)badgeTextForLevel:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)close;  // TODO: 返回类型未从静态证据恢复
- (id)levelTitles;  // TODO: 返回类型未从静态证据恢复
- (id)levels;  // TODO: 返回类型未从静态证据恢复
- (id)numberOfSectionsInTableView:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)setLevelTitles:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)setLevels:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)setTableView:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)tableView;  // TODO: 返回类型未从静态证据恢复
- (id)tableView:(id)arg0 cellForRowAtIndexPath:(id)arg1;  // TODO: 参数/返回类型未从静态证据恢复
- (id)tableView:(id)arg0 numberOfRowsInSection:(id)arg1;  // TODO: 参数/返回类型未从静态证据恢复
- (id)tableView:(id)arg0 titleForHeaderInSection:(id)arg1;  // TODO: 参数/返回类型未从静态证据恢复
- (id)toggleTask:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)viewDidLoad;  // TODO: 返回类型未从静态证据恢复

@end
