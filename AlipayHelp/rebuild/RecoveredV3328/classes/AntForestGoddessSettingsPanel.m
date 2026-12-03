// AFP33 v3.3.28-ci recovered implementation (GPLv3)
// 13 selectors recovered; stubs are structural placeholders.
#import "AntForestGoddessSettingsPanel.h"
#import "AFP33Support.h"
#import "AFV4Modules.h"

@implementation AntForestGoddessSettingsPanel

- (void)viewDidLoad {
    // AFP33 M | -[AntForestGoddessSettingsPanel viewDidLoad] | evidence: objc-methods/AntForestGoddessSettingsPanel/viewDidLoad.c
    // 原文: super -> title/背景 -> 返回按钮(goddessClose) -> setSections(0x139148 常量字典数组)
    //       -> UITableView grouped + dataSource/delegate。sections 由 AFP33Support.h 精确还原。
    [super viewDidLoad];
    self.title = @"功能设置";
    self.view.backgroundColor = [UIColor systemGroupedBackgroundColor];
    self.navigationItem.leftBarButtonItem =
        [[UIBarButtonItem alloc] initWithTitle:@"返回" style:UIBarButtonItemStylePlain
                                        target:self action:@selector(goddessClose)];
    [self setSections:AFP33SettingsSections()];
    UITableView *t = [[UITableView alloc] initWithFrame:self.view.bounds
                                                   style:UITableViewStyleGrouped];
    [self setTable:t];
    t.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    t.dataSource = (id<UITableViewDataSource>)self;
    t.delegate = (id<UITableViewDelegate>)self;
    [self.view addSubview:t];
}

- (id)goddessClose {
    // AFP33 M | addr 0x2e81c | -[AntForestGoddessSettingsPanel goddessClose]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/goddessClose.c
    // 原文: dismissViewControllerAnimated_completion_(self, 1, 0);
    [self dismissViewControllerAnimated:YES completion:nil];
    return nil;
}

- (NSInteger)numberOfSectionsInTableView:(id)a0 {
    // AFP33 M | addr 0x2e854 | -[AntForestGoddessSettingsPanel numberOfSectionsInTableView:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/numberOfSectionsInTableView_.c
    // 原文: self = sections(param_1); return count(self);
    return [(NSArray *)[self sections] count];
}

- (id)tableView:(id)a0 titleForHeaderInSection:(NSInteger)a1 {
    // AFP33 M | addr 0x2e8dc | -[AntForestGoddessSettingsPanel tableView:titleForHeaderInSection:]
    // evidence: .../AntForestGoddessSettingsPanel/tableView_titleForHeaderInSection_.c
    // 原文: sections = sections(self); section = objectAtIndexedSubscript_(sections, param_4);
    //       return objectForKeyedSubscript_(section, cf_t);   cf_t = @"t" @0x128618
    // 原生成签名的 section 参数是 (id) 占位，这里按 UIKit 真实签名修正为 NSInteger（同步改 .h）。
    NSArray *sections = (NSArray *)[self sections];
    if ((NSUInteger)a1 >= sections.count) return nil;
    return sections[a1][@"t"];
}

- (NSInteger)tableView:(id)a0 numberOfRowsInSection:(NSInteger)a1 {
    // AFP33 M | addr 0x2e9a8 | -[AntForestGoddessSettingsPanel tableView:numberOfRowsInSection:]
    // evidence: .../AntForestGoddessSettingsPanel/tableView_numberOfRowsInSection_.c
    // 原文: section = objectAtIndexedSubscript_(sections(self), param_4);
    //       return count(objectForKeyedSubscript_(section, cf_items));  cf_items = @"items" @0x128638
    NSArray *sections = (NSArray *)[self sections];
    if ((NSUInteger)a1 >= sections.count) return 0;
    return [(NSArray *)sections[a1][@"items"] count];
}

- (id)tableView:(id)a0 cellForRowAtIndexPath:(id)a1 {
    // AFP33 M | -[AntForestGoddessSettingsPanel tableView:cellForRowAtIndexPath:] | evidence: .../tableView_cellForRowAtIndexPath_.c
    // 原文: subtitle cell；3 列数据[标题/描述/键]；键以 ACTION: 开头 -> disclosure，
    //       空键 -> "待接入" 标签，否则 -> UISwitch(关联键, 绑定 toggleSwitch:)。
    static NSString *cid = @"AFP33SettingCell";
    NSInteger sec = [(NSIndexPath *)a1 section], row = [(NSIndexPath *)a1 row];
    UITableViewCell *cell = [(UITableView *)a0 dequeueReusableCellWithIdentifier:cid];
    if (!cell) cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle
                                             reuseIdentifier:cid];
    NSArray *sections = (NSArray *)[self sections];
    NSArray *items = (sec >= 0 && sec < (NSInteger)sections.count)
                     ? (NSArray *)sections[sec][@"items"] : nil;
    NSArray *entry = (row >= 0 && row < (NSInteger)items.count &&
                      [items[row] isKindOfClass:[NSArray class]]) ? items[row] : nil;
    NSString *title = (entry.count > 0 && [entry[0] isKindOfClass:[NSString class]]) ? entry[0] : @"";
    NSString *desc  = (entry.count > 1 && [entry[1] isKindOfClass:[NSString class]]) ? entry[1] : @"";
    NSString *key   = (entry.count > 2 && [entry[2] isKindOfClass:[NSString class]]) ? entry[2] : @"";
    cell.textLabel.text = title;
    cell.textLabel.font = [UIFont systemFontOfSize:15.0 weight:UIFontWeightSemibold];
    cell.detailTextLabel.text = desc;
    cell.detailTextLabel.font = [UIFont systemFontOfSize:11.0];
    cell.detailTextLabel.numberOfLines = 2;
    cell.detailTextLabel.textColor = [UIColor secondaryLabelColor];
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    cell.accessoryView = nil;
    cell.accessoryType = UITableViewCellAccessoryNone;
    if ([key hasPrefix:@"ACTION:"]) {
        cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
        cell.textLabel.textColor = [UIColor labelColor];
    } else if (key.length == 0) {
        UILabel *l = [[UILabel alloc] init];
        l.text = @"待接入";
        l.font = [UIFont systemFontOfSize:11.0];
        l.textColor = [UIColor tertiaryLabelColor];
        [l sizeToFit];
        cell.accessoryView = l;
        cell.textLabel.textColor = [UIColor secondaryLabelColor];
    } else {
        UISwitch *sw = [[UISwitch alloc] init];
        BOOL on = [[NSUserDefaults standardUserDefaults] boolForKey:key];
        if (![[NSUserDefaults standardUserDefaults] objectForKey:key]) {
            // 未写过 defaults 时展示 AFV4Modules 的默认值（例如 enableDelegatedRepoll 默认 YES）。
            AntForestManager *mgr = [AntForestManager sharedInstance];
            if (![mgr respondsToSelector:NSSelectorFromString(key)] &&
                [[AFV4Modules shared] respondsToSelector:NSSelectorFromString(key)]) {
                id v = [[AFV4Modules shared] valueForKey:key];
                if ([v respondsToSelector:@selector(boolValue)]) on = [v boolValue];
            }
        }
        sw.on = on;
        objc_setAssociatedObject(sw, @selector(toggleSwitch:), key,
                                 OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        [sw addTarget:self action:@selector(toggleSwitch:)
            forControlEvents:UIControlEventValueChanged];
        cell.accessoryView = sw;
        cell.textLabel.textColor = [UIColor labelColor];
    }
    return cell;
}

- (id)tableView:(id)a0 didSelectRowAtIndexPath:(id)a1 {
    // AFP33 M | -[AntForestGoddessSettingsPanel tableView:didSelectRowAtIndexPath:] | evidence: .../tableView_didSelectRowAtIndexPath_.c
    // 原文: sections[section][@"items"][row][2] 以 "ACTION:" 开头时取 substringFromIndex:7，
    //       NSSelectorFromString -> respondsToSelector -> 调用，然后取消选中。
    NSInteger sec = [(NSIndexPath *)a1 section], row = [(NSIndexPath *)a1 row];
    NSArray *sections = (NSArray *)[self sections];
    if (sec < 0 || sec >= (NSInteger)sections.count) return nil;
    NSArray *items = (NSArray *)sections[sec][@"items"];
    if (row < 0 || row >= (NSInteger)items.count) return nil;
    NSArray *entry = [items[row] isKindOfClass:[NSArray class]] ? items[row] : nil;
    if (entry.count < 3) return nil;
    NSString *action = [entry[2] isKindOfClass:[NSString class]] ? entry[2] : @"";
    if ([action hasPrefix:@"ACTION:"]) {
        SEL sel = NSSelectorFromString([action substringFromIndex:7]);
        if ([self respondsToSelector:sel]) {
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Warc-performSelector-leaks"
            [self performSelector:sel];
#pragma clang diagnostic pop
        }
        [(UITableView *)a0 deselectRowAtIndexPath:a1 animated:YES];
    }
    return nil;
}

- (id)toggleSwitch:(id)a0 {
    // AFP33 M | -[AntForestGoddessSettingsPanel toggleSwitch:] | evidence: .../toggleSwitch_.c
    // 原文: objc_getAssociatedObject(switch, _cmd) 取开关键 -> NSUserDefaults + Manager KVC
    //       -> recordStage("设置 · %@ %@")。
    NSString *key = objc_getAssociatedObject(a0, @selector(toggleSwitch:));
    if (![key isKindOfClass:[NSString class]] || key.length == 0) return nil;
    BOOL on = [(UISwitch *)a0 isOn];
    [[NSUserDefaults standardUserDefaults] setBool:on forKey:key];
    AntForestManager *m = [AntForestManager sharedInstance];
    @try {
        [m setValue:@(on) forKey:key];
    } @catch (NSException *e) {
        // v4.0.12 新开关挂在 AFV4Modules 上，Manager 没有同名属性；KVC 会抛
        // NSUnknownKeyException，这里回落到 AFV4Modules，避免设置面板点开关即崩。
        @try {
            [[AFV4Modules shared] setValue:@(on) forKey:key];
        } @catch (NSException *e2) {}
    }
    // KVC 只改内存属性；下次启动会从 defaults 重新读取。这里立刻同步一次，
    // 让 v4 开关在本次会话内就生效（loadSwitchesFromDefaults 是幂等读取）。
    [[AFV4Modules shared] loadSwitchesFromDefaults];
    [m recordStage:[NSString stringWithFormat:@"设置 · %@ %@", key, on ? @"开启" : @"关闭"]];
    return nil;
}

- (id)table {
    // AFP33 L1 | addr 0x2f688 | AntForestGoddessSettingsPanel -[table]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/table.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestGoddessSettingsPanel::table(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + (long)_table);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _table;
}

- (void)setTable:(id)a0 {
    // AFP33 L1 | addr 0x2f6ac | AntForestGoddessSettingsPanel -[setTable:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/setTable_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestGoddessSettingsPanel::setTable_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + (long)_table) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _table = a0;
}

- (id)sections {
    // AFP33 L1 | addr 0x2f6e8 | AntForestGoddessSettingsPanel -[sections]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/sections.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestGoddessSettingsPanel::sections(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + (long)_sections);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _sections;
}

- (void)setSections:(id)a0 {
    // AFP33 L1 | addr 0x2f70c | AntForestGoddessSettingsPanel -[setSections:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/setSections_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestGoddessSettingsPanel::setSections_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + (long)_sections) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _sections = a0;
}

@end
