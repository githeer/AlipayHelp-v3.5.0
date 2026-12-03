// AFP33 v3.3.28-ci recovered implementation (GPLv3)
// 24 selectors recovered; stubs are structural placeholders.
#import "AntForestHomePanel.h"
#import "AntForestTaskListPanel.h"
#import "AntForestManager.h"
#import "AFP33Support.h"
#import <QuartzCore/QuartzCore.h>

@implementation AntForestHomePanel

- (void)viewDidLoad {
    // AFP33 M | -[AntForestHomePanel viewDidLoad] | evidence: objc-methods/AntForestHomePanel/viewDidLoad.c
    // 1051 行 Ghidra 伪码中约 2/3 是 ARC 与 NSLayoutConstraint 展开；此处按语义还原完整视图树：
    // 渐变背景 -> 头部(图标/标题/设置/关闭) -> 统计卡(今日/累计) -> 4 个快捷按钮
    // -> 日志表格 -> 约束激活 -> refreshData -> 1 秒定时刷新。
    [super viewDidLoad];
    UIView *root = self.view;
    root.backgroundColor = [UIColor colorWithRed:0.05 green:0.28 blue:0.16 alpha:1.0];
    [self setLogs:[NSMutableArray array]];

    UIView *header = [[UIView alloc] initWithFrame:[UIScreen mainScreen].bounds];
    header.autoresizingMask = UIViewAutoresizingFlexibleWidth;
    CAGradientLayer *grad = [CAGradientLayer layer];
    grad.frame = header.bounds;
    grad.colors = @[(id)[UIColor colorWithRed:0.09 green:0.45 blue:0.24 alpha:1.0].CGColor,
                    (id)[UIColor colorWithRed:0.03 green:0.18 blue:0.10 alpha:1.0].CGColor];
    grad.startPoint = CGPointMake(0, 0);
    grad.endPoint = CGPointMake(1, 1);
    [header.layer addSublayer:grad];
    [root addSubview:header];

    UIImageView *icon = [[UIImageView alloc] initWithImage:
        [UIImage systemImageNamed:@"leaf.fill"]];
    icon.tintColor = [UIColor whiteColor];
    icon.translatesAutoresizingMaskIntoConstraints = NO;
    [header addSubview:icon];

    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = @"蚂蚁森林助手";
    titleLabel.font = [UIFont systemFontOfSize:22.0 weight:UIFontWeightBold];
    titleLabel.textColor = [UIColor whiteColor];
    titleLabel.translatesAutoresizingMaskIntoConstraints = NO;
    [header addSubview:titleLabel];

    UIButton *settings = [UIButton buttonWithType:UIButtonTypeSystem];
    [settings setImage:[UIImage systemImageNamed:@"gearshape.fill"] forState:UIControlStateNormal];
    settings.tintColor = [UIColor whiteColor];
    settings.translatesAutoresizingMaskIntoConstraints = NO;
    [settings addTarget:self action:@selector(openSettings)
        forControlEvents:UIControlEventTouchUpInside];
    [header addSubview:settings];

    UIButton *close = [UIButton buttonWithType:UIButtonTypeSystem];
    [close setImage:[UIImage systemImageNamed:@"xmark.circle.fill"] forState:UIControlStateNormal];
    close.tintColor = [UIColor colorWithWhite:1.0 alpha:0.85];
    close.translatesAutoresizingMaskIntoConstraints = NO;
    [close addTarget:self action:@selector(closeSelf)
        forControlEvents:UIControlEventTouchUpInside];
    [header addSubview:close];

    UIView *card = [[UIView alloc] init];
    card.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.12];
    card.layer.cornerRadius = 16.0;
    card.translatesAutoresizingMaskIntoConstraints = NO;
    [header addSubview:card];
    [self setTodayLabel:[self statValueLabel]];
    [self setTotalLabel:[self statValueLabel]];
    // Generated getters return id; dot syntax on id cannot resolve layout anchors.
    UILabel *todayLabel = (UILabel *)[self todayLabel];
    UILabel *totalLabel = (UILabel *)[self totalLabel];
    UILabel *todayCaption = [self statCaptionLabel:@"今日"];
    UILabel *totalCaption = [self statCaptionLabel:@"累计"];
    for (UIView *v in @[todayLabel, totalLabel, todayCaption, totalCaption]) [card addSubview:v];
    UIView *divider = [[UIView alloc] init];
    divider.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.25];
    divider.translatesAutoresizingMaskIntoConstraints = NO;
    [card addSubview:divider];

    UIView *buttonBar = [[UIView alloc] init];
    buttonBar.translatesAutoresizingMaskIntoConstraints = NO;
    [root addSubview:buttonBar];
    NSArray *titles = AFP33HomeButtonTitles();
    NSArray *images = AFP33HomeButtonIcons();
    NSArray *actions = @[@"openTaskList", @"openSettings", @"openSettings", @"copyLogs"];
    NSMutableArray *buttons = [NSMutableArray array];
    for (NSUInteger i = 0; i < titles.count; i++) {
        UIButton *b = [UIButton buttonWithType:UIButtonTypeSystem];
        b.backgroundColor = [UIColor whiteColor];
        b.layer.cornerRadius = 14.0;
        b.titleLabel.font = [UIFont systemFontOfSize:11.0 weight:UIFontWeightSemibold];
        [b setTitle:titles[i] forState:UIControlStateNormal];
        [b setImage:[UIImage systemImageNamed:images[i]] forState:UIControlStateNormal];
        b.tag = (NSInteger)i;
        b.translatesAutoresizingMaskIntoConstraints = NO;
        [b addTarget:self action:NSSelectorFromString(actions[i])
            forControlEvents:UIControlEventTouchUpInside];
        [buttonBar addSubview:b];
        [buttons addObject:b];
    }

    UITableView *table = [[UITableView alloc] initWithFrame:CGRectZero
                                                      style:UITableViewStylePlain];
    table.dataSource = (id<UITableViewDataSource>)self;
    table.delegate = (id<UITableViewDelegate>)self;
    table.backgroundColor = [UIColor whiteColor];
    table.layer.cornerRadius = 14.0;
    table.separatorStyle = UITableViewCellSeparatorStyleNone;
    table.rowHeight = 34.0;
    table.translatesAutoresizingMaskIntoConstraints = NO;
    [root addSubview:table];
    [self setLogTable:table];

    id safe = header.safeAreaLayoutGuide;
    [NSLayoutConstraint activateConstraints:@[
        [icon.leadingAnchor constraintEqualToAnchor:[safe leadingAnchor] constant:16.0],
        [icon.topAnchor constraintEqualToAnchor:[safe topAnchor] constant:14.0],
        [icon.widthAnchor constraintEqualToConstant:28.0],
        [icon.heightAnchor constraintEqualToConstant:28.0],
        [titleLabel.leadingAnchor constraintEqualToAnchor:icon.trailingAnchor constant:8.0],
        [titleLabel.centerYAnchor constraintEqualToAnchor:icon.centerYAnchor],
        [close.trailingAnchor constraintEqualToAnchor:[safe trailingAnchor] constant:-16.0],
        [close.centerYAnchor constraintEqualToAnchor:icon.centerYAnchor],
        [close.widthAnchor constraintEqualToConstant:30.0],
        [close.heightAnchor constraintEqualToConstant:30.0],
        [settings.trailingAnchor constraintEqualToAnchor:close.leadingAnchor constant:-12.0],
        [settings.centerYAnchor constraintEqualToAnchor:icon.centerYAnchor],
        [settings.widthAnchor constraintEqualToConstant:30.0],
        [settings.heightAnchor constraintEqualToConstant:30.0],
        [card.topAnchor constraintEqualToAnchor:icon.bottomAnchor constant:14.0],
        [card.leadingAnchor constraintEqualToAnchor:[safe leadingAnchor] constant:16.0],
        [card.trailingAnchor constraintEqualToAnchor:[safe trailingAnchor] constant:-16.0],
        [card.heightAnchor constraintEqualToConstant:74.0],
        [todayLabel.topAnchor constraintEqualToAnchor:card.topAnchor constant:10.0],
        [todayLabel.leadingAnchor constraintEqualToAnchor:card.leadingAnchor constant:16.0],
        [totalLabel.topAnchor constraintEqualToAnchor:card.topAnchor constant:10.0],
        [totalLabel.trailingAnchor constraintEqualToAnchor:card.trailingAnchor constant:-16.0],
        [todayCaption.topAnchor constraintEqualToAnchor:todayLabel.bottomAnchor constant:2.0],
        [todayCaption.centerXAnchor constraintEqualToAnchor:todayLabel.centerXAnchor],
        [totalCaption.topAnchor constraintEqualToAnchor:totalLabel.bottomAnchor constant:2.0],
        [totalCaption.centerXAnchor constraintEqualToAnchor:totalLabel.centerXAnchor],
        [divider.centerXAnchor constraintEqualToAnchor:card.centerXAnchor],
        [divider.topAnchor constraintEqualToAnchor:card.topAnchor constant:10.0],
        [divider.widthAnchor constraintEqualToConstant:1.0],
        [divider.heightAnchor constraintEqualToConstant:54.0],
        [buttonBar.topAnchor constraintEqualToAnchor:card.bottomAnchor constant:12.0],
        [buttonBar.leadingAnchor constraintEqualToAnchor:[safe leadingAnchor] constant:16.0],
        [buttonBar.trailingAnchor constraintEqualToAnchor:[safe trailingAnchor] constant:-16.0],
        [buttonBar.heightAnchor constraintEqualToConstant:44.0],
        [table.topAnchor constraintEqualToAnchor:buttonBar.bottomAnchor constant:12.0],
        [table.leadingAnchor constraintEqualToAnchor:[safe leadingAnchor] constant:16.0],
        [table.trailingAnchor constraintEqualToAnchor:[safe trailingAnchor] constant:-16.0],
        [table.bottomAnchor constraintEqualToAnchor:[safe bottomAnchor] constant:-16.0],
    ]];
    CGFloat w = ([[UIScreen mainScreen] bounds].size.width - 44.0) / (CGFloat)buttons.count;
    for (NSUInteger i = 0; i < buttons.count; i++) {
        UIButton *b = buttons[i];
        [b.topAnchor constraintEqualToAnchor:buttonBar.topAnchor].active = YES;
        [b.bottomAnchor constraintEqualToAnchor:buttonBar.bottomAnchor].active = YES;
        [b.widthAnchor constraintEqualToConstant:w].active = YES;
        [b.leadingAnchor constraintEqualToAnchor:buttonBar.leadingAnchor
                                       constant:(CGFloat)i * (w + 4.0)].active = YES;
    }

    [self refreshData];
    [self setTimer:[NSTimer scheduledTimerWithTimeInterval:1.0 target:self
                                                  selector:@selector(refreshData)
                                                  userInfo:nil repeats:YES]];
}

- (id)statValueLabel {
    // AFP33 M | -[AntForestHomePanel statValueLabel] | evidence: objc-methods/AntForestHomePanel/statValueLabel.c
    // 原文: UILabel alloc/init -> systemFontOfSize:26 weight: -> whiteColor ->
    //       translatesAutoresizingMaskIntoConstraints = NO。
    UILabel *l = [[UILabel alloc] init];
    l.font = [UIFont systemFontOfSize:26.0 weight:UIFontWeightBold];
    l.textColor = [UIColor whiteColor];
    l.translatesAutoresizingMaskIntoConstraints = NO;
    return l;
}

- (id)statCaptionLabel:(id)a0 {
    // AFP33 M | addr 0x274b8 | -[AntForestHomePanel statCaptionLabel:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestHomePanel/statCaptionLabel_.c
    // 原文: UILabel alloc/init -> setText_(param_3)
    //       -> setFont_(UIFont.systemFontOfSize_(11.0))   [0x4026000000000000]
    //       -> setTextColor_(UIColor.colorWithWhite_alpha_(1.0, 0.75)) [0x3ff0.../0x3fe8...]
    //       -> setTranslatesAutoresizingMaskIntoConstraints_(0)
    UILabel *label = [[UILabel alloc] init];
    label.text = (NSString *)a0;
    label.font = [UIFont systemFontOfSize:11.0];
    label.textColor = [UIColor colorWithWhite:1.0 alpha:0.75];
    label.translatesAutoresizingMaskIntoConstraints = NO;
    return label;
}

- (id)closeSelf {
    // AFP33 M | addr 0x275ec | -[AntForestHomePanel closeSelf]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestHomePanel/closeSelf.c
    // 原文: self = timer(param_1); invalidate(self); release(self);
    //       dismissViewControllerAnimated_completion_(param_1, 1, 0);
    NSTimer *t = (NSTimer *)[self timer];
    [t invalidate];
    [self dismissViewControllerAnimated:YES completion:nil];
    return nil;
}

- (id)refreshData {
    // AFP33 M | -[AntForestHomePanel refreshData] | evidence: objc-methods/AntForestHomePanel/refreshData.c
    // 原文: 今日/累计标签；从 logRecord 末尾倒序取最多 60 条 NSString 填入 logs；reloadData。
    AntForestManager *m = [AntForestManager sharedInstance];
    [(UILabel *)[self todayLabel] setText:
        [NSString stringWithFormat:@"%ld", (long)[m todayCollectedEnergy]]];
    [(UILabel *)[self totalLabel] setText:
        [NSString stringWithFormat:@"%ldg", (long)[m totalCollectedEnergy]]];
    NSArray *record = (NSArray *)[m logRecord];
    NSUInteger total = record.count;
    NSUInteger cap = MIN(total, (NSUInteger)60);
    NSMutableArray *logs = [NSMutableArray arrayWithCapacity:cap];
    for (NSUInteger i = total; i > total - cap; i--) {
        id line = record[i - 1];
        if ([line isKindOfClass:[NSString class]]) [logs addObject:line];
    }
    [self setLogs:logs];
    [(UITableView *)[self logTable] reloadData];
    return nil;
}

- (id)toggleSwitch:(id)a0 {
    // AFP33 M | -[AntForestHomePanel toggleSwitch:] | evidence: .../toggleSwitch_.c
    // 原文: tag 作为下标从常量数组 0x138de8 取开关键 -> NSUserDefaults 与 Manager 同步 -> recordStage。
    NSInteger tag = [(UISwitch *)a0 tag];
    NSArray *keys = AFP33HomeToggleKeys();
    if (tag < 0 || tag >= (NSInteger)keys.count) return nil;
    NSString *key = keys[tag];
    BOOL on = [(UISwitch *)a0 isOn];
    [[NSUserDefaults standardUserDefaults] setBool:on forKey:key];
    [[AntForestManager sharedInstance] setValue:@(on) forKey:key];
    [[AntForestManager sharedInstance] recordStage:
        [NSString stringWithFormat:@"设置 · %@ %@", key, on ? @"开启" : @"关闭"]];
    return nil;
}

- (id)openSettings {
    // AFP33 M | addr 0x27c38 | -[AntForestHomePanel openSettings]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestHomePanel/openSettings.c
    // 原文: alloc/init(AntForestSettingsPanel) -> UINavigationController initWithRootViewController:
    //       setModalPresentationStyle_(nav, 1); presentViewController_animated_completion_(self, nav, 1, 0);
    // AntForestSettingsPanel 的 @implementation 在 PortEntryV3328Merged.m（同一 dylib，无对外头文件），
    // 因此用 NSClassFromString 做运行时类解析，语义等价于二进制里的 classref。
    Class settingsClass = NSClassFromString(@"AntForestSettingsPanel");
    UIViewController *root = (UIViewController *)[[settingsClass alloc] init];
    UINavigationController *nav = [[UINavigationController alloc] initWithRootViewController:root];
    nav.modalPresentationStyle = UIModalPresentationPageSheet;
    [self presentViewController:nav animated:YES completion:nil];
    return nil;
}

- (id)openTaskList {
    // AFP33 M | addr 0x27cdc | -[AntForestHomePanel openTaskList]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestHomePanel/openTaskList.c
    // 原文: alloc/init(AntForestTaskListPanel) -> UINavigationController initWithRootViewController:
    //       setModalPresentationStyle_(nav, 1); presentViewController_animated_completion_(self, nav, 1, 0);
    UIViewController *root = [[AntForestTaskListPanel alloc] init];
    UINavigationController *nav = [[UINavigationController alloc] initWithRootViewController:root];
    nav.modalPresentationStyle = UIModalPresentationPageSheet;
    [self presentViewController:nav animated:YES completion:nil];
    return nil;
}

- (id)copyLogs {
    // AFP33 M | addr 0x27d80 | -[AntForestHomePanel copyLogs]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestHomePanel/copyLogs.c
    // 原文: text = componentsJoinedByString_(logs(self), cf_newline_s_);
    //       UIPasteboard.generalPasteboard.string = text;   cf_newline_s_ = @"\n" @0x127d38
    //       [AntForestManager.sharedInstance recordStage:(0x127d58)];
    // 0x127d58 是 __ustring 常量 @"日志已复制到剪贴板"（9 字符，已从 __cfstring 表解码）。
    NSArray *logs = (NSArray *)[self logs];
    NSString *text = [logs componentsJoinedByString:@"\n"];
    [[UIPasteboard generalPasteboard] setString:text];
    [[AntForestManager sharedInstance] recordStage:@"日志已复制到剪贴板"];
    return nil;
}

- (NSInteger)tableView:(id)a0 numberOfRowsInSection:(id)a1 {
    // AFP33 M | addr 0x27e68 | -[AntForestHomePanel tableView:numberOfRowsInSection:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestHomePanel/tableView_numberOfRowsInSection_.c
    // 原文: self = logs(param_1); return count(self);  —— section 参数 (param_4) 未参与计算。
    return [(NSArray *)[self logs] count];
}

- (id)tableView:(id)a0 cellForRowAtIndexPath:(id)a1 {
    // AFP33 M | -[AntForestHomePanel tableView:cellForRowAtIndexPath:] | evidence: .../tableView_cellForRowAtIndexPath_.c
    // 原文: 复用 cell；Menlo 11pt（回退 system 11pt）、自定义文字色、2 行、不可选中；
    //       用 logs[row] 填充 textLabel。
    static NSString *cid = @"AFP33HomeLogCell";
    UITableViewCell *cell = [(UITableView *)a0 dequeueReusableCellWithIdentifier:cid];
    if (!cell) {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault
                                      reuseIdentifier:cid];
        UIFont *font = [UIFont fontWithName:@"Menlo" size:11.0] ?: [UIFont systemFontOfSize:11.0];
        cell.textLabel.font = font;
        cell.textLabel.numberOfLines = 2;
        cell.selectionStyle = UITableViewCellSelectionStyleNone;
        cell.backgroundColor = [UIColor clearColor];
    }
    NSArray *logs = (NSArray *)[self logs];
    NSInteger row = [(NSIndexPath *)a1 row];
    cell.textLabel.text = (row >= 0 && row < (NSInteger)logs.count) ? logs[row] : @"";
    return cell;
}

- (id)logTable {
    // AFP33 L1 | addr 0x28248 | AntForestHomePanel -[logTable]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestHomePanel/logTable.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestHomePanel::logTable(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + (long)_logTable);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _logTable;
}

- (void)setLogTable:(id)a0 {
    // AFP33 L1 | addr 0x2826c | AntForestHomePanel -[setLogTable:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestHomePanel/setLogTable_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestHomePanel::setLogTable_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + (long)_logTable) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _logTable = a0;
}

- (id)logs {
    // AFP33 L1 | addr 0x282a8 | AntForestHomePanel -[logs]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestHomePanel/logs.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestHomePanel::logs(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + (long)_logs);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _logs;
}

- (void)setLogs:(id)a0 {
    // AFP33 L1 | addr 0x282cc | AntForestHomePanel -[setLogs:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestHomePanel/setLogs_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestHomePanel::setLogs_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + (long)_logs) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _logs = a0;
}

- (id)todayLabel {
    // AFP33 L1 | addr 0x28308 | AntForestHomePanel -[todayLabel]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestHomePanel/todayLabel.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestHomePanel::todayLabel(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + (long)_todayLabel);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _todayLabel;
}

- (void)setTodayLabel:(id)a0 {
    // AFP33 L1 | addr 0x2832c | AntForestHomePanel -[setTodayLabel:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestHomePanel/setTodayLabel_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestHomePanel::setTodayLabel_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + (long)_todayLabel) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _todayLabel = a0;
}

- (id)totalLabel {
    // AFP33 L1 | addr 0x28368 | AntForestHomePanel -[totalLabel]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestHomePanel/totalLabel.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestHomePanel::totalLabel(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + (long)_totalLabel);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _totalLabel;
}

- (void)setTotalLabel:(id)a0 {
    // AFP33 L1 | addr 0x2838c | AntForestHomePanel -[setTotalLabel:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestHomePanel/setTotalLabel_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestHomePanel::setTotalLabel_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + (long)_totalLabel) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _totalLabel = a0;
}

- (id)statusLabel {
    // AFP33 L1 | addr 0x283c8 | AntForestHomePanel -[statusLabel]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestHomePanel/statusLabel.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestHomePanel::statusLabel(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + (long)_statusLabel);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _statusLabel;
}

- (void)setStatusLabel:(id)a0 {
    // AFP33 L1 | addr 0x283ec | AntForestHomePanel -[setStatusLabel:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestHomePanel/setStatusLabel_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestHomePanel::setStatusLabel_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + (long)_statusLabel) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _statusLabel = a0;
}

- (id)timer {
    // AFP33 L1 | addr 0x28428 | AntForestHomePanel -[timer]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestHomePanel/timer.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestHomePanel::timer(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + (long)_timer);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _timer;
}

- (void)setTimer:(id)a0 {
    // AFP33 L1 | addr 0x2844c | AntForestHomePanel -[setTimer:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestHomePanel/setTimer_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestHomePanel::setTimer_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + (long)_timer) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _timer = a0;
}

@end
