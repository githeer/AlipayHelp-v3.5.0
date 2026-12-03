// AFP33 v3.3.28-ci recovered class (GPLv3)
// ivar names come from _OBJC_IVAR_$_ symbols in _cxx_destruct (high confidence).
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

@interface AntForestHomePanel : UIViewController {
    id _timer;  // _timer
    id _statusLabel;  // _statusLabel
    id _totalLabel;  // _totalLabel
    id _todayLabel;  // _todayLabel
    id _logs;  // _logs
    id _logTable;  // _logTable
}
- (void)viewDidLoad;
- (id)statValueLabel;
- (id)statCaptionLabel:(id)a0;
- (id)closeSelf;
- (id)refreshData;
- (id)toggleSwitch:(id)a0;
- (id)openSettings;
- (id)openTaskList;
- (id)copyLogs;
- (NSInteger)tableView:(id)a0 numberOfRowsInSection:(id)a1;
- (id)tableView:(id)a0 cellForRowAtIndexPath:(id)a1;
- (id)logTable;
- (void)setLogTable:(id)a0;
- (id)logs;
- (void)setLogs:(id)a0;
- (id)todayLabel;
- (void)setTodayLabel:(id)a0;
- (id)totalLabel;
- (void)setTotalLabel:(id)a0;
- (id)statusLabel;
- (void)setStatusLabel:(id)a0;
- (id)timer;
- (void)setTimer:(id)a0;
@end
