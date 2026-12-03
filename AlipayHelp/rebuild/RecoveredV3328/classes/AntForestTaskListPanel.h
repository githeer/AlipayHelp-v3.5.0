// AFP33 v3.3.28-ci recovered class (GPLv3)
// ivar names come from _OBJC_IVAR_$_ symbols in _cxx_destruct (high confidence).
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

@interface AntForestTaskListPanel : UIViewController {
    id _levelTitles;  // _levelTitles
    id _levels;  // _levels
    id _tableView;  // _tableView
}
- (void)viewDidLoad;
- (id)close;
- (NSInteger)numberOfSectionsInTableView:(id)a0;
- (id)tableView:(id)a0 titleForHeaderInSection:(NSInteger)a1;
- (NSInteger)tableView:(id)a0 numberOfRowsInSection:(NSInteger)a1;
- (id)badgeColorForLevel:(NSInteger)a0;
- (id)badgeTextForLevel:(NSInteger)a0;
- (id)tableView:(id)a0 cellForRowAtIndexPath:(id)a1;
- (id)toggleTask:(id)a0;
- (id)tableView;
- (void)setTableView:(id)a0;
- (id)levels;
- (void)setLevels:(id)a0;
- (id)levelTitles;
- (void)setLevelTitles:(id)a0;
@end
