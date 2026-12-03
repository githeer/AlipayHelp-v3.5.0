// AFP33 v3.3.28-ci recovered class (GPLv3)
// ivar names come from _OBJC_IVAR_$_ symbols in _cxx_destruct (high confidence).
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

@interface AntForestGoddessPanel : UIViewController {
    id _emptyLabel;  // _emptyLabel
    id _timer;  // _timer
    id _buttons;  // _buttons
    id _listTitleLabel;  // _listTitleLabel
    id _statLabel;  // _statLabel
    id _logs;  // _logs
    id _logTable;  // _logTable
    id _logCategory;  // _logCategory
}
- (void)viewDidLoad;
- (void)viewDidLayoutSubviews;
- (id)confirmClearLogs;
- (id)refreshData;
- (id)classifyLog:(id)a0;
- (id)applyButtonHighlight;
- (id)closeSelf;
- (id)openSettings;
- (id)tapLogButton:(id)a0;
- (NSInteger)tableView:(id)a0 numberOfRowsInSection:(id)a1;
- (id)tableView:(id)a0 cellForRowAtIndexPath:(id)a1;
- (id)logTable;
- (void)setLogTable:(id)a0;
- (id)logs;
- (void)setLogs:(id)a0;
- (id)statLabel;
- (void)setStatLabel:(id)a0;
- (id)listTitleLabel;
- (void)setListTitleLabel:(id)a0;
- (id)buttons;
- (void)setButtons:(id)a0;
- (id)timer;
- (void)setTimer:(id)a0;
- (id)logCategory;
- (void)setLogCategory:(id)a0;
- (id)emptyLabel;
- (void)setEmptyLabel:(id)a0;
@end
