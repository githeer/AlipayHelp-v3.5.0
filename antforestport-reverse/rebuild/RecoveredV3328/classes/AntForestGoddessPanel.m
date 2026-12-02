// AFP33 v3.3.28-ci recovered implementation (GPLv3)
// 28 selectors recovered; stubs are structural placeholders.
#import "AntForestGoddessPanel.h"
#import "AntForestGoddessSettingsPanel.h"
#import "AFP33Support.h"
#import "UIView+Toast.h"
#import <QuartzCore/QuartzCore.h>

@implementation AntForestGoddessPanel

- (void)viewDidLoad {
    // AFP33 M | -[AntForestGoddessPanel viewDidLoad] | evidence: objc-methods/AntForestGoddessPanel/viewDidLoad.c
    // 694 行伪码中大量是渐变/约束/ARC 展开；此处按语义还原：渐变背景 -> 头部
    // (标题/清空/设置/关闭) -> 统计标签 -> 4 个分类按钮(0x138e00/0x138e18) ->
    // 列表标题 + emptyLabel + logTable -> refreshData -> 1 秒定时器。
    [super viewDidLoad];
    UIView *root = self.view;
    CAGradientLayer *grad = [CAGradientLayer layer];
    grad.frame = [UIScreen mainScreen].bounds;
    grad.colors = @[(id)[UIColor colorWithRed:0.06 green:0.22 blue:0.14 alpha:1.0].CGColor,
                    (id)[UIColor colorWithRed:0.02 green:0.09 blue:0.06 alpha:1.0].CGColor];
    grad.startPoint = CGPointMake(0, 0);
    grad.endPoint = CGPointMake(1, 1);
    UIView *backdrop = [[UIView alloc] initWithFrame:root.bounds];
    backdrop.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    [backdrop.layer addSublayer:grad];
    [root addSubview:backdrop];

    UILabel *title = [[UILabel alloc] init];
    // Evidence __cfstring is @"支付宝小助手 %s" (a %s format, hence UTF8String).
    // Product identity override: this rebuild ships as alipayHelp 3.5.0.
    title.text = [NSString stringWithFormat:@"alipayHelp %s", [@"3.5.0" UTF8String]];
    title.font = [UIFont systemFontOfSize:20.0 weight:UIFontWeightBold];
    title.textColor = [UIColor whiteColor];
    title.translatesAutoresizingMaskIntoConstraints = NO;
    [backdrop addSubview:title];

    NSArray *icons = @[@"trash.fill", @"gearshape.fill", @"xmark"];
    NSArray *actions = @[@"confirmClearLogs", @"openSettings", @"closeSelf"];
    NSMutableArray *topButtons = [NSMutableArray array];
    for (NSUInteger i = 0; i < icons.count; i++) {
        UIButton *b = [UIButton buttonWithType:UIButtonTypeSystem];
        [b setImage:[UIImage systemImageNamed:icons[i]] forState:UIControlStateNormal];
        b.tintColor = [UIColor whiteColor];
        b.translatesAutoresizingMaskIntoConstraints = NO;
        [b addTarget:self action:NSSelectorFromString(actions[i])
            forControlEvents:UIControlEventTouchUpInside];
        [backdrop addSubview:b];
        [topButtons addObject:b];
    }

    UILabel *stat = [[UILabel alloc] init];
    stat.numberOfLines = 2;
    stat.translatesAutoresizingMaskIntoConstraints = NO;
    [backdrop addSubview:stat];
    [self setStatLabel:stat];

    NSArray *tabTitles = AFP33GoddessTabTitles();
    NSArray *tabIcons = AFP33GoddessTabIcons();
    NSMutableArray *buttons = [NSMutableArray array];
    for (NSUInteger i = 0; i < tabTitles.count; i++) {
        UIButton *b = [UIButton buttonWithType:UIButtonTypeSystem];
        b.tag = (NSInteger)i;
        b.layer.cornerRadius = 12.0;
        b.translatesAutoresizingMaskIntoConstraints = NO;
        UIStackView *stack = [[UIStackView alloc] init];
        stack.axis = UILayoutConstraintAxisVertical;
        stack.alignment = UIStackViewAlignmentCenter;
        stack.spacing = 2.0;
        stack.userInteractionEnabled = NO;
        UIImageView *iv = [[UIImageView alloc] initWithImage:
            [UIImage systemImageNamed:(i < tabIcons.count ? tabIcons[i] : @"list.bullet")]];
        UILabel *lab = [[UILabel alloc] init];
        lab.text = tabTitles[i];
        lab.font = [UIFont systemFontOfSize:11.0 weight:UIFontWeightSemibold];
        [stack addArrangedSubview:iv];
        [stack addArrangedSubview:lab];
        stack.translatesAutoresizingMaskIntoConstraints = NO;
        [b addSubview:stack];
        [NSLayoutConstraint activateConstraints:@[
            [stack.centerXAnchor constraintEqualToAnchor:b.centerXAnchor],
            [stack.centerYAnchor constraintEqualToAnchor:b.centerYAnchor],
        ]];
        [b addTarget:self action:@selector(tapLogButton:)
            forControlEvents:UIControlEventTouchUpInside];
        [backdrop addSubview:b];
        [buttons addObject:b];
    }
    [self setButtons:buttons];
    [self setLogCategory:@3];

    UILabel *listTitle = [[UILabel alloc] init];
    listTitle.text = @"运行记录";
    listTitle.font = [UIFont systemFontOfSize:13.0 weight:UIFontWeightSemibold];
    listTitle.textColor = [UIColor colorWithWhite:1.0 alpha:0.85];
    listTitle.translatesAutoresizingMaskIntoConstraints = NO;
    [backdrop addSubview:listTitle];
    [self setListTitleLabel:listTitle];

    UILabel *empty = [[UILabel alloc] init];
    empty.numberOfLines = 0;
    empty.textAlignment = NSTextAlignmentCenter;
    empty.font = [UIFont systemFontOfSize:12.0];
    empty.textColor = [UIColor colorWithWhite:1.0 alpha:0.6];
    empty.translatesAutoresizingMaskIntoConstraints = NO;
    [backdrop addSubview:empty];
    [self setEmptyLabel:empty];

    UITableView *table = [[UITableView alloc] initWithFrame:CGRectZero
                                                      style:UITableViewStylePlain];
    table.dataSource = (id<UITableViewDataSource>)self;
    table.delegate = (id<UITableViewDelegate>)self;
    table.backgroundColor = [UIColor clearColor];
    table.separatorStyle = UITableViewCellSeparatorStyleNone;
    table.rowHeight = UITableViewAutomaticDimension;
    table.translatesAutoresizingMaskIntoConstraints = NO;
    [backdrop addSubview:table];
    [self setLogTable:table];
    [self setLogs:[NSMutableArray array]];

    id safe = backdrop.safeAreaLayoutGuide;
    // Typed locals: a cast receiver followed by a bare property name would be
    // parsed as one message with a colon-less first selector component.
    UIView *topBtn0 = (UIView *)topButtons[0];
    UIView *topBtn1 = (UIView *)topButtons[1];
    UIView *topBtn2 = (UIView *)topButtons[2];
    UIView *firstTab = buttons.count ? (UIView *)buttons[0] : nil;
    [NSLayoutConstraint activateConstraints:@[
        [title.leadingAnchor constraintEqualToAnchor:[safe leadingAnchor] constant:16.0],
        [title.topAnchor constraintEqualToAnchor:[safe topAnchor] constant:12.0],
        [topBtn0.trailingAnchor constraintEqualToAnchor:[safe trailingAnchor] constant:-16.0],
        [topBtn0.centerYAnchor constraintEqualToAnchor:title.centerYAnchor],
        [topBtn1.trailingAnchor constraintEqualToAnchor:topBtn0.leadingAnchor constant:-12.0],
        [topBtn1.centerYAnchor constraintEqualToAnchor:title.centerYAnchor],
        [topBtn2.trailingAnchor constraintEqualToAnchor:topBtn1.leadingAnchor constant:-12.0],
        [topBtn2.centerYAnchor constraintEqualToAnchor:title.centerYAnchor],
        [stat.topAnchor constraintEqualToAnchor:title.bottomAnchor constant:14.0],
        [stat.leadingAnchor constraintEqualToAnchor:[safe leadingAnchor] constant:16.0],
        [stat.trailingAnchor constraintEqualToAnchor:[safe trailingAnchor] constant:-16.0],
        [listTitle.topAnchor constraintEqualToAnchor:firstTab.bottomAnchor constant:14.0],
        [listTitle.leadingAnchor constraintEqualToAnchor:[safe leadingAnchor] constant:16.0],
        [table.topAnchor constraintEqualToAnchor:listTitle.bottomAnchor constant:6.0],
        [table.leadingAnchor constraintEqualToAnchor:[safe leadingAnchor] constant:16.0],
        [table.trailingAnchor constraintEqualToAnchor:[safe trailingAnchor] constant:-16.0],
        [table.bottomAnchor constraintEqualToAnchor:[safe bottomAnchor] constant:-12.0],
        [empty.centerXAnchor constraintEqualToAnchor:table.centerXAnchor],
        [empty.centerYAnchor constraintEqualToAnchor:table.centerYAnchor],
        [empty.widthAnchor constraintEqualToAnchor:table.widthAnchor multiplier:0.86],
    ]];
    CGFloat bw = ([[UIScreen mainScreen] bounds].size.width - 40.0) / (CGFloat)buttons.count;
    for (NSUInteger i = 0; i < buttons.count; i++) {
        UIButton *b = buttons[i];
        [b.topAnchor constraintEqualToAnchor:stat.bottomAnchor constant:12.0].active = YES;
        [b.heightAnchor constraintEqualToConstant:56.0].active = YES;
        [b.widthAnchor constraintEqualToConstant:bw - 6.0].active = YES;
        [b.leadingAnchor constraintEqualToAnchor:[safe leadingAnchor]
                                        constant:16.0 + (CGFloat)i * bw].active = YES;
    }

    [self applyButtonHighlight];
    [self refreshData];
    [self setTimer:[NSTimer scheduledTimerWithTimeInterval:1.0 target:self
                                                  selector:@selector(refreshData)
                                                  userInfo:nil repeats:YES]];
}

- (void)viewDidLayoutSubviews {
    // AFP33 M | -[AntForestGoddessPanel viewDidLayoutSubviews] | evidence: .../viewDidLayoutSubviews.c
    // 原文: super -> 枚举 self.view.subviews -> 枚举 view.layer.sublayers ->
    //       CAGradientLayer 的 frame 跟随该 view 的 bounds（旋转/尺寸变化时刷新渐变）。
    [super viewDidLayoutSubviews];
    for (UIView *v in self.view.subviews) {
        for (CALayer *layer in v.layer.sublayers) {
            if ([layer isKindOfClass:[CAGradientLayer class]]) {
                layer.frame = v.bounds;
            }
        }
    }
}

- (id)confirmClearLogs {
    // AFP33 M | -[AntForestGoddessPanel confirmClearLogs] | evidence: .../confirmClearLogs.c
    // 原文: UIAlertController(清空日志, 说明) + 取消 + 清空(destructive, block_invoke)
    //       block 内清空 logRecord 并写一条带版本与时间的分隔行。
    UIAlertController *alert =
        [UIAlertController alertControllerWithTitle:@"清空日志" message:@"只清运行记录，能量/克数统计不受影响。清空后会写一条带版本和时间的分隔行。"
                                     preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:@"取消" style:UIAlertActionStyleCancel
                                            handler:nil]];
    __weak typeof(self) weakSelf = self;
    [alert addAction:[UIAlertAction actionWithTitle:@"清空" style:UIAlertActionStyleDestructive
                                            handler:^(__unused UIAlertAction *a) {
        AntForestManager *m = [AntForestManager sharedInstance];
        NSDateFormatter *f = [[NSDateFormatter alloc] init];
        f.dateFormat = @"MM-dd HH:mm:ss";
        NSString *stamp = [f stringFromDate:[NSDate date]];
        NSString *ver = [[[NSBundle mainBundle] objectForInfoDictionaryKey:@"CFBundleShortVersionString"] description] ?: @"-";
        NSString *line = [NSString stringWithFormat:@"===== 日志已清空 · 插件 %s · %@ 起算 =====", [ver UTF8String], stamp];
        NSMutableArray *rec = (NSMutableArray *)[m logRecord];
        [rec removeAllObjects];
        [rec addObject:line];
        [weakSelf refreshData];
    }]];
    [self presentViewController:alert animated:YES completion:nil];
    return nil;
}

- (id)refreshData {
    // AFP33 M | -[AntForestGoddessPanel refreshData] | evidence: objc-methods/AntForestGoddessPanel/refreshData.c
    // 原文: 从 logRecord 末尾取最多 200 行，按 logCategory(3=全部) 用 classifyLog: 过滤，
    //       最多保留 80 条；拼 statLabel 富文本（今日 g + 累计/森林/庄园/农场/全部计数），
    //       空列表时按分类设置 emptyLabel 文案；首行未变则跳过 reloadData。
    AntForestManager *m = [AntForestManager sharedInstance];
    NSArray *record = (NSArray *)[m logRecord];
    NSUInteger total = record.count;
    NSUInteger window = MIN(total, (NSUInteger)200);
    NSInteger cat = [(NSNumber *)[self logCategory] integerValue];
    NSString *previousFirst = [(NSArray *)[self logs] firstObject];
    NSMutableArray *filtered = [NSMutableArray array];
    for (NSUInteger i = total; i > total - window; i--) {
        id line = record[i - 1];
        if (![line isKindOfClass:[NSString class]]) continue;
        if (cat != 3 && [[self classifyLog:line] integerValue] != cat) continue;
        if (filtered.count >= 80) break;
        [filtered addObject:line];
    }
    if (cat != 3 && filtered.count < 5 && total > window) {
        for (NSUInteger i = total - window; i > 0; i--) {
            id line = record[i - 1];
            if (![line isKindOfClass:[NSString class]]) continue;
            if ([[self classifyLog:line] integerValue] != cat) continue;
            if (filtered.count >= 80) break;
            [filtered addObject:line];
        }
    }
    NSUInteger before = [(NSArray *)[self logs] count];
    [self setLogs:filtered];

    NSMutableAttributedString *stat = [[NSMutableAttributedString alloc]
        initWithString:[NSString stringWithFormat:@"%ld", (long)[m todayCollectedEnergy]]
            attributes:@{NSFontAttributeName: [UIFont systemFontOfSize:34.0 weight:UIFontWeightBold],
                         NSForegroundColorAttributeName: [UIColor blackColor]}];
    [stat appendAttributedString:[[NSAttributedString alloc] initWithString:@"g\n"
        attributes:@{NSFontAttributeName: [UIFont systemFontOfSize:13.0],
                     NSForegroundColorAttributeName: [UIColor grayColor]}]];
    long fc = 0, mc = 0, gc = 0, all = 0;
    for (NSString *line in record) {
        if (![line isKindOfClass:[NSString class]]) continue;
        NSInteger c = [[self classifyLog:line] integerValue];
        all++;
        if (c == 0) fc++; else if (c == 1) mc++; else if (c == 2) gc++;
    }
    [stat appendAttributedString:[[NSAttributedString alloc]
        initWithString:[NSString stringWithFormat:@"累计 %ldg · 森林 %ld · 庄园 %ld · 农场 %ld · 全部 %ld",
                        (long)[m totalCollectedEnergy], fc, mc, gc, all]
            attributes:@{NSFontAttributeName: [UIFont systemFontOfSize:12.0],
                         NSForegroundColorAttributeName: [UIColor grayColor]}]];
    [(UILabel *)[self statLabel] setAttributedText:stat];

    UILabel *empty = (UILabel *)[self emptyLabel];
    empty.hidden = (filtered.count != 0);
    if (filtered.count == 0) {
        if (cat == 1) empty.text = @"暂无庄园日志\n① 未开启「蚂蚁庄园」开关\n② 本次运行还没进过蚂蚁庄园页面\n③ 庄园日志已被更早的记录挤出保留窗口";
        else if (cat == 2) empty.text = @"暂无农场日志\n① 未开启「芭芭农场·做任务」开关\n② 本次运行还没进过芭芭农场页面\n③ 农场日志已被更早的记录挤出保留窗口";
        else if (cat == 0) empty.text = @"暂无森林日志\n① 未开启「自动收取能量」\n② 还没进过蚂蚁森林首页";
        else empty.text = @"暂无日志\n进一次蚂蚁森林或芭芭农场即可产生记录";
    }
    if (before != filtered.count ||
        ![[filtered firstObject] isEqualToString:previousFirst ?: @""]) {
        [(UITableView *)[self logTable] reloadData];
    }
    return nil;
}

- (id)classifyLog:(id)a0 {
    // AFP33 M | -[AntForestGoddessPanel classifyLog:] | evidence: objc-methods/AntForestGoddessPanel/classifyLog_.c
    // 原文: 空串 -> 3；依次匹配 4 组关键词常量数组
    //       0x138e30(扩展)->3 / 0x138e48(农场)->2 / 0x138e60(庄园)->1 / 0x138e78(森林)->0
    //       全不命中 -> 3（全部）。
    NSString *line = [a0 isKindOfClass:[NSString class]] ? a0 : @"";
    if (line.length == 0) return @3;
    NSArray *groups = @[AFP33ExtKeywords(), AFP33FarmKeywords(),
                        AFP33ManorKeywords(), AFP33ForestKeywords()];
    NSArray *levels = @[@3, @2, @1, @0];
    for (NSUInteger g = 0; g < groups.count; g++) {
        for (NSString *kw in (NSArray *)groups[g]) {
            if ([kw isKindOfClass:[NSString class]] && kw.length &&
                [line containsString:kw]) return levels[g];
        }
    }
    return @3;
}

- (id)applyButtonHighlight {
    // AFP33 M | -[AntForestGoddessPanel applyButtonHighlight] | evidence: .../applyButtonHighlight.c
    // 原文: 遍历 buttons；tag == logCategory 的按钮用强调色背景 + 阴影，其余白底；
    //       按钮内 UIStackView 的 UILabel/UIImageView 同步换文字色/tintColor。
    NSInteger current = [(NSNumber *)[self logCategory] integerValue];
    UIColor *accent = [UIColor colorWithRed:0.10 green:0.45 blue:0.24 alpha:1.0];
    UIColor *muted = [UIColor colorWithRed:0.45 green:0.55 blue:0.48 alpha:1.0];
    for (UIView *b in (NSArray *)[self buttons]) {
        BOOL active = (b.tag == current);
        b.backgroundColor = active ? accent : [UIColor whiteColor];
        b.layer.shadowOpacity = active ? 0.35 : 0.0;
        for (UIView *sub in b.subviews) {
            if (![sub isKindOfClass:[UIStackView class]]) continue;
            for (UIView *item in [(UIStackView *)sub arrangedSubviews]) {
                if ([item isKindOfClass:[UILabel class]]) {
                    ((UILabel *)item).textColor = active ? [UIColor whiteColor] : muted;
                } else if ([item isKindOfClass:[UIImageView class]]) {
                    item.tintColor = active ? [UIColor whiteColor] : accent;
                }
            }
        }
    }
    return nil;
}

- (id)closeSelf {
    // AFP33 M | addr 0x2d350 | -[AntForestGoddessPanel closeSelf]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/closeSelf.c
    // 原文: self = timer(param_1); invalidate(self); release(self);
    //       dismissViewControllerAnimated_completion_(param_1, 1, 0);
    // timer getter 是 L1 精确还原（return _timer）；release 是 ARC 插入的临时对象释放。
    NSTimer *t = (NSTimer *)[self timer];
    [t invalidate];
    [self dismissViewControllerAnimated:YES completion:nil];
    return nil;
}

- (id)openSettings {
    // AFP33 M | addr 0x2d3b8 | -[AntForestGoddessPanel openSettings]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/openSettings.c
    // 原文: alloc/init(AntForestGoddessSettingsPanel) -> UINavigationController initWithRootViewController:
    //       setModalPresentationStyle_(nav, 1); presentViewController_animated_completion_(self, nav, 1, 0);
    // 枚举 1 = UIModalPresentationPageSheet；completion 寄存器为 0 即 nil。
    UIViewController *root = [[AntForestGoddessSettingsPanel alloc] init];
    UINavigationController *nav = [[UINavigationController alloc] initWithRootViewController:root];
    nav.modalPresentationStyle = UIModalPresentationPageSheet;
    [self presentViewController:nav animated:YES completion:nil];
    return nil;
}

- (id)tapLogButton:(id)a0 {
    // AFP33 M | -[AntForestGoddessPanel tapLogButton:] | evidence: objc-methods/AntForestGoddessPanel/tapLogButton_.c
    // 原文: setLogCategory(tag) -> applyButtonHighlight -> refreshData -> Toast(1.2s, bottom)。
    NSInteger tag = [(UIButton *)a0 tag];
    [self setLogCategory:@(MIN(MAX(tag, 0), 3))];
    [self applyButtonHighlight];
    [self refreshData];
    NSArray *names = AFP33LogCategoryNames();
    NSString *name = (tag >= 0 && tag < (NSInteger)names.count) ? names[tag] : (NSString *)names.lastObject;
    [self.view makeToast:[NSString stringWithFormat:@"显示：%@记录 · 后台继续运行", name]
                duration:1.2 position:CSToastPositionBottom];
    return nil;
}

- (NSInteger)tableView:(id)a0 numberOfRowsInSection:(id)a1 {
    // AFP33 M | addr 0x2d5e4 | -[AntForestGoddessPanel tableView:numberOfRowsInSection:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/tableView_numberOfRowsInSection_.c
    // 原文: self = logs(param_1); return count(self);  —— section 参数 (param_4) 未参与计算。
    return [(NSArray *)[self logs] count];
}

- (id)tableView:(id)a0 cellForRowAtIndexPath:(id)a1 {
    // AFP33 M | -[AntForestGoddessPanel tableView:cellForRowAtIndexPath:] | evidence: .../tableView_cellForRowAtIndexPath_.c
    // 原文: 复用 cell -> 两个 UILabel(tag 1001 首行 / 1002 正文) + 7 条约束；
    //       用日志里的第一个 \n 拆成标题行与正文行。
    static NSString *cid = @"AFP33GoddessLogCell";
    UITableViewCell *cell = [(UITableView *)a0 dequeueReusableCellWithIdentifier:cid];
    if (!cell) {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault
                                      reuseIdentifier:cid];
        cell.selectionStyle = UITableViewCellSelectionStyleNone;
        cell.backgroundColor = [UIColor clearColor];
        UILabel *head = [[UILabel alloc] init];
        head.tag = 1001;
        head.font = [UIFont fontWithName:@"Menlo" size:10.0] ?: [UIFont systemFontOfSize:10.0];
        head.textColor = [UIColor colorWithWhite:1.0 alpha:0.65];
        head.translatesAutoresizingMaskIntoConstraints = NO;
        [cell.contentView addSubview:head];
        UILabel *body = [[UILabel alloc] init];
        body.tag = 1002;
        body.font = [UIFont systemFontOfSize:13.0];
        body.textColor = [UIColor whiteColor];
        body.numberOfLines = 3;
        body.translatesAutoresizingMaskIntoConstraints = NO;
        [cell.contentView addSubview:body];
        [NSLayoutConstraint activateConstraints:@[
            [head.leadingAnchor constraintEqualToAnchor:cell.contentView.leadingAnchor constant:4.0],
            [head.topAnchor constraintEqualToAnchor:cell.contentView.topAnchor constant:8.0],
            [head.trailingAnchor constraintEqualToAnchor:cell.contentView.trailingAnchor constant:-4.0],
            [body.leadingAnchor constraintEqualToAnchor:head.leadingAnchor],
            [body.trailingAnchor constraintEqualToAnchor:head.trailingAnchor],
            [body.topAnchor constraintEqualToAnchor:head.bottomAnchor constant:2.0],
            [body.bottomAnchor constraintEqualToAnchor:cell.contentView.bottomAnchor constant:-16.0],
        ]];
    }
    NSArray *logs = (NSArray *)[self logs];
    NSInteger row = [(NSIndexPath *)a1 row];
    NSString *text = (row >= 0 && row < (NSInteger)logs.count &&
                      [logs[row] isKindOfClass:[NSString class]]) ? logs[row] : @"";
    NSRange nl = [text rangeOfString:@"\n"];
    NSString *headText = (nl.location == NSNotFound) ? @"" : [text substringToIndex:nl.location];
    NSString *bodyText = (nl.location == NSNotFound) ? text
                        : [text substringFromIndex:nl.location + nl.length];
    [(UILabel *)[cell.contentView viewWithTag:1001] setText:headText];
    [(UILabel *)[cell.contentView viewWithTag:1002] setText:bodyText];
    return cell;
}

- (id)logTable {
    // AFP33 L1 | addr 0x2e1a0 | AntForestGoddessPanel -[logTable]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/logTable.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestGoddessPanel::logTable(ID param_1,SEL param_2)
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
    // AFP33 L1 | addr 0x2e1c4 | AntForestGoddessPanel -[setLogTable:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/setLogTable_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestGoddessPanel::setLogTable_(ID param_1,SEL param_2,ID param_3)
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
    // AFP33 L1 | addr 0x2e200 | AntForestGoddessPanel -[logs]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/logs.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestGoddessPanel::logs(ID param_1,SEL param_2)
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
    // AFP33 L1 | addr 0x2e224 | AntForestGoddessPanel -[setLogs:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/setLogs_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestGoddessPanel::setLogs_(ID param_1,SEL param_2,ID param_3)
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

- (id)statLabel {
    // AFP33 L1 | addr 0x2e260 | AntForestGoddessPanel -[statLabel]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/statLabel.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestGoddessPanel::statLabel(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + (long)_statLabel);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _statLabel;
}

- (void)setStatLabel:(id)a0 {
    // AFP33 L1 | addr 0x2e284 | AntForestGoddessPanel -[setStatLabel:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/setStatLabel_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestGoddessPanel::setStatLabel_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + (long)_statLabel) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _statLabel = a0;
}

- (id)listTitleLabel {
    // AFP33 L1 | addr 0x2e2c0 | AntForestGoddessPanel -[listTitleLabel]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/listTitleLabel.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestGoddessPanel::listTitleLabel(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + (long)_listTitleLabel);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _listTitleLabel;
}

- (void)setListTitleLabel:(id)a0 {
    // AFP33 L1 | addr 0x2e2e4 | AntForestGoddessPanel -[setListTitleLabel:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/setListTitleLabel_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestGoddessPanel::setListTitleLabel_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + (long)_listTitleLabel) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _listTitleLabel = a0;
}

- (id)buttons {
    // AFP33 L1 | addr 0x2e320 | AntForestGoddessPanel -[buttons]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/buttons.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestGoddessPanel::buttons(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + (long)_buttons);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _buttons;
}

- (void)setButtons:(id)a0 {
    // AFP33 L1 | addr 0x2e344 | AntForestGoddessPanel -[setButtons:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/setButtons_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestGoddessPanel::setButtons_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + (long)_buttons) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _buttons = a0;
}

- (id)timer {
    // AFP33 L1 | addr 0x2e380 | AntForestGoddessPanel -[timer]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/timer.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestGoddessPanel::timer(ID param_1,SEL param_2)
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
    // AFP33 L1 | addr 0x2e3a4 | AntForestGoddessPanel -[setTimer:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/setTimer_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestGoddessPanel::setTimer_(ID param_1,SEL param_2,ID param_3)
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

- (id)logCategory {
    // AFP33 L1 | addr 0x2e3e0 | AntForestGoddessPanel -[logCategory]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/logCategory.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // long_long AntForestGoddessPanel::logCategory(ID param_1,SEL param_2)
    //
    // {
    //   return *(long_long *)(param_1 + (long)_logCategory);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _logCategory;
}

- (void)setLogCategory:(id)a0 {
    // AFP33 L1 | addr 0x2e404 | AntForestGoddessPanel -[setLogCategory:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/setLogCategory_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestGoddessPanel::setLogCategory_(ID param_1,SEL param_2,long_long param_3)
    //
    // {
    //   *(long_long *)(param_1 + (long)_logCategory) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _logCategory = a0;
}

- (id)emptyLabel {
    // AFP33 L1 | addr 0x2e430 | AntForestGoddessPanel -[emptyLabel]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/emptyLabel.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestGoddessPanel::emptyLabel(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + (long)_emptyLabel);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _emptyLabel;
}

- (void)setEmptyLabel:(id)a0 {
    // AFP33 L1 | addr 0x2e454 | AntForestGoddessPanel -[setEmptyLabel:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/setEmptyLabel_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestGoddessPanel::setEmptyLabel_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + (long)_emptyLabel) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _emptyLabel = a0;
}

@end
