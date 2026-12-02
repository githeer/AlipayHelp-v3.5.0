// AFP33 v3.3.28-ci recovered class (GPLv3)
// ivar names come from _OBJC_IVAR_$_ symbols in _cxx_destruct (high confidence).
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

@interface AntForestGoddessSettingsPanel : UIViewController {
    id _sections;  // _sections
    id _table;  // _table
}
- (void)viewDidLoad;
- (id)goddessClose;
- (NSInteger)numberOfSectionsInTableView:(id)a0;
- (id)tableView:(id)a0 titleForHeaderInSection:(NSInteger)a1;
- (NSInteger)tableView:(id)a0 numberOfRowsInSection:(NSInteger)a1;
- (id)tableView:(id)a0 cellForRowAtIndexPath:(id)a1;
- (id)tableView:(id)a0 didSelectRowAtIndexPath:(id)a1;
- (id)toggleSwitch:(id)a0;
- (id)table;
- (void)setTable:(id)a0;
- (id)sections;
- (void)setSections:(id)a0;
@end
