// AFP33 v3.3.28-ci recovered implementation (GPLv3)
// 16 selectors recovered; stubs are structural placeholders.
#import "AntForestTaskListPanel.h"
#import "AFP33Support.h"

@implementation AntForestTaskListPanel

- (void)viewDidLoad {
    // AFP33 M | -[AntForestTaskListPanel viewDidLoad] | evidence: objc-methods/AntForestTaskListPanel/viewDidLoad.c
    // 原文: super -> title -> systemGroupedBackgroundColor -> 返回按钮 ->
    //       levels(5 个常量数组)/levelTitles(0x138d70) -> UITableView grouped -> dataSource/delegate。
    [super viewDidLoad];
    self.title = @"任务清单";
    self.view.backgroundColor = [UIColor systemGroupedBackgroundColor];
    self.navigationItem.leftBarButtonItem =
        [[UIBarButtonItem alloc] initWithTitle:@"返回" style:UIBarButtonItemStylePlain
                                        target:self action:@selector(close)];
    [self setLevels:AFP33TaskLevels()];
    [self setLevelTitles:AFP33LevelTitles()];
    UITableView *t = [[UITableView alloc] initWithFrame:self.view.bounds
                                                   style:UITableViewStyleGrouped];
    t.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    t.dataSource = (id<UITableViewDataSource>)self;
    t.delegate = (id<UITableViewDelegate>)self;
    t.backgroundColor = [UIColor clearColor];
    [self.view addSubview:t];
    [self setTableView:t];
}

- (id)close {
    // AFP33 M | addr 0x13dc0 | -[AntForestTaskListPanel close]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/close.c
    // 原文: dismissViewControllerAnimated_completion_(self, 1, 0);
    [self dismissViewControllerAnimated:YES completion:nil];
    return nil;
}

- (NSInteger)numberOfSectionsInTableView:(id)a0 {
    // AFP33 M | addr 0x13df8 | -[AntForestTaskListPanel numberOfSectionsInTableView:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/numberOfSectionsInTableView_.c
    // 原文: self = levels(param_1); return count(self);   —— 分区数即 levels 数组的元素个数。
    return [(NSArray *)[self levels] count];
}

- (id)tableView:(id)a0 titleForHeaderInSection:(NSInteger)a1 {
    // AFP33 M | -[AntForestTaskListPanel tableView:titleForHeaderInSection:] | evidence: .../tableView_titleForHeaderInSection_.c
    // 原文: section 越界 -> nil；否则 "%@ · %lu 项"（levelTitles[section] + levels[section].count）。
    NSArray *levels = (NSArray *)[self levels];
    NSArray *titles = (NSArray *)[self levelTitles];
    if (a1 < 0 || a1 >= (NSInteger)levels.count) return nil;
    return [NSString stringWithFormat:@"%@ · %lu 项",
            (a1 < (NSInteger)titles.count ? titles[a1] : @"-"),
            (unsigned long)[(NSArray *)levels[a1] count]];
}

- (NSInteger)tableView:(id)a0 numberOfRowsInSection:(NSInteger)a1 {
    // AFP33 M | -[AntForestTaskListPanel tableView:numberOfRowsInSection:] | evidence: .../tableView_numberOfRowsInSection_.c
    // 原文: section 越界 -> 0；否则 levels[section].count。
    NSArray *levels = (NSArray *)[self levels];
    if (a1 < 0 || a1 >= (NSInteger)levels.count) return 0;
    return [(NSArray *)levels[a1] count];
}

- (id)badgeColorForLevel:(NSInteger)a0 {
    // AFP33 M | -[AntForestTaskListPanel badgeColorForLevel:] | evidence: .../badgeColorForLevel_.c
    // 原文: 5 档颜色；0/1/2/4 为 __const 段 double 组合，3 为 systemGrayColor。
    switch (a0) {
        case 0: return [UIColor colorWithRed:0.0 green:0.20 blue:0.85 alpha:1.0];
        case 1: return [UIColor colorWithRed:0.10 green:0.85 blue:0.30 alpha:1.0];
        case 2: return [UIColor colorWithRed:0.85 green:0.55 blue:0.10 alpha:1.0];
        case 3: return [UIColor systemGrayColor];
        default: return [UIColor colorWithRed:0.70 green:0.30 blue:0.25 alpha:1.0];
    }
}

- (id)badgeTextForLevel:(NSInteger)a0 {
    // AFP33 M | -[AntForestTaskListPanel badgeTextForLevel:] | evidence: .../badgeTextForLevel_.c
    // 原文: 0..4 分别返回 __cfstring 0x126cd8/0x126cf8/0x126d18/0x126d38/0x126d58。
    switch (a0) {
        case 0: return @"闭环";
        case 1: return @"扩展";
        case 2: return @"仅查询";
        case 3: return @"待接";
        default: return @"未覆盖";
    }
}

- (id)tableView:(id)a0 cellForRowAtIndexPath:(id)a1 {
    // AFP33 M | -[AntForestTaskListPanel tableView:cellForRowAtIndexPath:] | evidence: .../tableView_cellForRowAtIndexPath_.c
    // 原文: 复用 cell(subtitle) -> levels[section][row] 的标题/描述/开关键 ->
    //       徽章文本与颜色 -> 有开关键时挂 UISwitch(tag=section*1000+row) 并绑定 toggleTask:。
    static NSString *cid = @"AFP33TaskCell";
    NSInteger sec = [(NSIndexPath *)a1 section], row = [(NSIndexPath *)a1 row];
    UITableViewCell *cell = [(UITableView *)a0 dequeueReusableCellWithIdentifier:cid];
    if (!cell) cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle
                                             reuseIdentifier:cid];
    NSArray *levels = (NSArray *)[self levels];
    NSArray *entry = (sec >= 0 && sec < (NSInteger)levels.count &&
                      row >= 0 && row < (NSInteger)[levels[sec] count])
                     ? levels[sec][row] : nil;
    NSString *title = ([entry count] > 0 && [entry[0] isKindOfClass:[NSString class]]) ? entry[0] : @"";
    NSString *desc  = ([entry count] > 1 && [entry[1] isKindOfClass:[NSString class]]) ? entry[1] : @"";
    NSString *key   = ([entry count] > 2 && [[entry lastObject] isKindOfClass:[NSString class]])
                      ? [entry lastObject] : @"";
    cell.textLabel.text = title;
    cell.detailTextLabel.text = desc;
    cell.detailTextLabel.numberOfLines = 2;
    cell.selectionStyle = UITableViewCellSelectionStyleNone;

    NSInteger level = MIN(MAX(sec, 0), 4);
    UILabel *badge = [[UILabel alloc] init];
    badge.text = [self badgeTextForLevel:level];
    badge.font = [UIFont systemFontOfSize:11.0 weight:UIFontWeightSemibold];
    badge.textColor = [self badgeColorForLevel:level];
    [badge sizeToFit];
    cell.accessoryView = badge;

    if (key.length) {
        UISwitch *sw = [[UISwitch alloc] init];
        sw.on = [[NSUserDefaults standardUserDefaults] boolForKey:key];
        sw.tag = sec * 1000 + row;
        [sw addTarget:self action:@selector(toggleTask:)
            forControlEvents:UIControlEventValueChanged];
        UIView *holder = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 82, 32)];
        [holder addSubview:badge];
        [holder addSubview:sw];
        sw.frame = CGRectMake(36, 0, 46, 32);
        cell.accessoryView = holder;
    }
    return cell;
}

- (id)toggleTask:(id)a0 {
    // AFP33 M | -[AntForestTaskListPanel toggleTask:] | evidence: .../toggleTask_.c
    // 原文: tag/1000 = section，tag%1000 = row；取该行第 3 列开关键（末列），
    //       写 NSUserDefaults 与 Manager KVC，再 recordStage("设置 · %@ %@")。
    NSInteger tag = [(UISwitch *)a0 tag];
    NSInteger sec = tag / 1000, row = tag % 1000;
    NSArray *levels = (NSArray *)[self levels];
    if (sec < 0 || sec >= (NSInteger)levels.count) return nil;
    NSArray *items = (NSArray *)levels[sec];
    if (row < 0 || row >= (NSInteger)items.count) return nil;
    NSArray *entry = [items[row] isKindOfClass:[NSArray class]] ? items[row] : nil;
    if (!entry.count) return nil;
    NSString *key = [entry lastObject];
    if (![key isKindOfClass:[NSString class]] || key.length == 0) return nil;
    BOOL on = [(UISwitch *)a0 isOn];
    [[NSUserDefaults standardUserDefaults] setBool:on forKey:key];
    AntForestManager *m = [AntForestManager sharedInstance];
    [m setValue:@(on) forKey:key];
    [m recordStage:[NSString stringWithFormat:@"设置 · %@ %@",
                    ([entry[0] isKindOfClass:[NSString class]] ? entry[0] : key),
                    on ? @"开启" : @"关闭"]];
    return nil;
}

- (id)tableView {
    // AFP33 L1 | addr 0x15310 | AntForestTaskListPanel -[tableView]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/tableView.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestTaskListPanel::tableView(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + (long)_tableView);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _tableView;
}

- (void)setTableView:(id)a0 {
    // AFP33 L1 | addr 0x15334 | AntForestTaskListPanel -[setTableView:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/setTableView_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestTaskListPanel::setTableView_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + (long)_tableView) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _tableView = a0;
}

- (id)levels {
    // AFP33 L1 | addr 0x15370 | AntForestTaskListPanel -[levels]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/levels.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestTaskListPanel::levels(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + (long)_levels);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _levels;
}

- (void)setLevels:(id)a0 {
    // AFP33 L1 | addr 0x15394 | AntForestTaskListPanel -[setLevels:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/setLevels_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestTaskListPanel::setLevels_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + (long)_levels) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _levels = a0;
}

- (id)levelTitles {
    // AFP33 L1 | addr 0x153d0 | AntForestTaskListPanel -[levelTitles]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/levelTitles.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestTaskListPanel::levelTitles(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + (long)_levelTitles);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _levelTitles;
}

- (void)setLevelTitles:(id)a0 {
    // AFP33 L1 | addr 0x153f4 | AntForestTaskListPanel -[setLevelTitles:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/setLevelTitles_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestTaskListPanel::setLevelTitles_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + (long)_levelTitles) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _levelTitles = a0;
}

@end
