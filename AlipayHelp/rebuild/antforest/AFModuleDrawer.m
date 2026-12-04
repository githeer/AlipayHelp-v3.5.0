//
//  AFModuleDrawer.m
//  alipayHelp 3.5.9 — 模块抽屉柜（可折叠的单页分组）
//
//  交互：每个模块一节（一个抽屉），点节标题展开/收起；展开后先按模块内部小组
//  分小标题，再列开关，最后一行是「立即执行一轮」。改动就地生效，节标题下的
//  状态摘要随之刷新。
//

#import "AFModuleDrawer.h"

#pragma mark - 模块登记

static NSMutableArray<id<AFModuleProviding>> *AFModuleProviders(void) {
    static NSMutableArray *providers = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        providers = [NSMutableArray array];
    });
    return providers;
}

#pragma mark - 抽屉柜

@interface AFModuleDrawer ()
@property (nonatomic, copy) NSArray<id<AFModuleProviding>> *providers;
@property (nonatomic, strong) NSMutableSet<NSString *> *expanded;
@property (nonatomic, assign) BOOL didDefaultExpansion;

- (UITableViewCell *)cellForAccessory:(UIView *)accessory;
@end

@implementation AFModuleDrawer

+ (void)registerProvider:(id<AFModuleProviding>)provider {
    if (!provider) return;
    NSMutableArray *providers = AFModuleProviders();
    for (id<AFModuleProviding> existing in providers) {
        if ([[existing moduleIdentifier] isEqualToString:[provider moduleIdentifier]]) return;
    }
    [providers addObject:provider];
}

+ (instancetype)sharedDrawer {
    static AFModuleDrawer *drawer = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        drawer = [[AFModuleDrawer alloc] initWithStyle:UITableViewStyleInsetGrouped];
    });
    return drawer;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = @"模块抽屉柜";
    self.tableView.rowHeight = 62;
    self.expanded = [NSMutableSet set];

    UIBarButtonItem *closeItem = [[UIBarButtonItem alloc] initWithTitle:@"关闭"
                                                                 style:UIBarButtonItemStylePlain
                                                                target:self
                                                                action:@selector(closeDrawer)];
    self.navigationItem.rightBarButtonItem = closeItem;
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    self.providers = [AFModuleProviders() copy];
    // 只有一个模块时默认摊开，省一次点击；用户手动收起过后不再强行展开。
    if (!self.didDefaultExpansion && self.providers.count == 1) {
        [self.expanded addObject:[self.providers.firstObject moduleIdentifier]];
        self.didDefaultExpansion = YES;
    }
    [self.tableView reloadData];
}

- (void)closeDrawer {
    [self dismissViewControllerAnimated:YES completion:nil];
}

#pragma mark 数据

- (id<AFModuleProviding>)providerForSection:(NSInteger)section {
    if (section < 0 || section >= (NSInteger)self.providers.count) return nil;
    return self.providers[(NSUInteger)section];
}

/// 抽屉展开后的行：小组标题行（kind=group）+ 开关行（kind=item）+ 立即执行（kind=run）。
- (NSArray<NSDictionary *> *)rowsForSection:(NSInteger)section {
    id<AFModuleProviding> provider = [self providerForSection:section];
    if (!provider) return @[];

    NSMutableArray<NSDictionary *> *rows = [NSMutableArray array];
    for (NSDictionary *group in [provider settingsGroups]) {
        if (![group isKindOfClass:[NSDictionary class]]) continue;
        NSArray *items = [group[@"items"] isKindOfClass:[NSArray class]] ? group[@"items"] : @[];
        if (items.count == 0) continue;
        NSString *title = group[@"section"];
        if ([title isKindOfClass:[NSString class]] && title.length) {
            [rows addObject:@{ @"kind": @"group", @"title": title }];
        }
        for (NSDictionary *item in items) {
            if ([item isKindOfClass:[NSDictionary class]]) {
                [rows addObject:@{ @"kind": @"item", @"value": item }];
            }
        }
    }
    [rows addObject:@{ @"kind": @"run" }];
    return rows;
}

- (BOOL)isExpandedSection:(NSInteger)section {
    id<AFModuleProviding> provider = [self providerForSection:section];
    if (!provider) return NO;
    return [self.expanded containsObject:[provider moduleIdentifier]];
}

#pragma mark 折叠

- (void)toggleSection:(UIButton *)sender {
    NSInteger section = sender.tag;
    id<AFModuleProviding> provider = [self providerForSection:section];
    if (!provider) return;
    NSString *identifier = [provider moduleIdentifier];
    if ([self.expanded containsObject:identifier]) {
        [self.expanded removeObject:identifier];
    } else {
        [self.expanded addObject:identifier];
    }
    [self.tableView reloadSections:[NSIndexSet indexSetWithIndex:(NSUInteger)section]
                  withRowAnimation:UITableViewRowAnimationFade];
}

#pragma mark 表格

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return self.providers.count > 0 ? (NSInteger)self.providers.count : 1;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    return self.providers.count > 0 ? 64 : 0;
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    id<AFModuleProviding> provider = [self providerForSection:section];
    if (!provider) return nil;

    CGFloat width = tableView.bounds.size.width;
    UIView *header = [[UIView alloc] initWithFrame:CGRectMake(0, 0, width, 64)];

    // 整个标题区都可点，避免只有小箭头能点。
    UIButton *hit = [UIButton buttonWithType:UIButtonTypeCustom];
    hit.frame = header.bounds;
    hit.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    hit.tag = section;
    hit.accessibilityLabel = [provider moduleTitle];
    [hit addTarget:self action:@selector(toggleSection:) forControlEvents:UIControlEventTouchUpInside];
    [header addSubview:hit];

    UILabel *title = [[UILabel alloc] initWithFrame:CGRectMake(16, 8, width - 64, 22)];
    title.autoresizingMask = UIViewAutoresizingFlexibleWidth;
    title.font = [UIFont systemFontOfSize:16 weight:UIFontWeightSemibold];
    title.text = [provider moduleTitle];
    [header addSubview:title];

    UILabel *status = [[UILabel alloc] initWithFrame:CGRectMake(16, 31, width - 64, 18)];
    status.autoresizingMask = UIViewAutoresizingFlexibleWidth;
    status.font = [UIFont systemFontOfSize:11];
    status.textColor = UIColor.secondaryLabelColor;
    status.text = [provider statusSummary];
    [header addSubview:status];

    BOOL open = [self isExpandedSection:section];
    UIImage *chevron = [UIImage systemImageNamed:(open ? @"chevron.down" : @"chevron.right")];
    if (chevron) {
        UIImageView *arrow = [[UIImageView alloc] initWithImage:chevron];
        arrow.frame = CGRectMake(width - 34, 22, 18, 18);
        arrow.autoresizingMask = UIViewAutoresizingFlexibleLeftMargin;
        arrow.tintColor = UIColor.tertiaryLabelColor;
        arrow.userInteractionEnabled = NO;
        [header addSubview:arrow];
    } else {
        UILabel *arrow = [[UILabel alloc] initWithFrame:CGRectMake(width - 34, 20, 18, 20)];
        arrow.autoresizingMask = UIViewAutoresizingFlexibleLeftMargin;
        arrow.font = [UIFont systemFontOfSize:14];
        arrow.textColor = UIColor.tertiaryLabelColor;
        arrow.text = open ? @"▾" : @"▸";
        [header addSubview:arrow];
    }

    return header;
}

- (NSString *)tableView:(UITableView *)tableView titleForFooterInSection:(NSInteger)section {
    // 空态由 cell 自己给提示，这里再来一条会重复显示两遍。
    if (self.providers.count == 0) return nil;
    return @"改动即时生效；「立即执行」无视开关跑一轮。";
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    if (self.providers.count == 0) return 1;
    if (![self isExpandedSection:section]) return 0;
    return (NSInteger)[self rowsForSection:section].count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    id<AFModuleProviding> provider = [self providerForSection:indexPath.section];
    if (!provider) {
        static NSString *const emptyID = @"AFModuleEmptyCell";
        UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:emptyID];
        if (!cell) {
            cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:emptyID];
            cell.textLabel.text = @"还没有模块接入抽屉柜";
            cell.textLabel.font = [UIFont systemFontOfSize:14];
            cell.textLabel.textColor = UIColor.secondaryLabelColor;
            cell.selectionStyle = UITableViewCellSelectionStyleNone;
        }
        return cell;
    }

    NSArray<NSDictionary *> *rows = [self rowsForSection:indexPath.section];
    if (indexPath.row < 0 || indexPath.row >= (NSInteger)rows.count) {
        return [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:nil];
    }
    NSDictionary *row = rows[(NSUInteger)indexPath.row];
    NSString *kind = row[@"kind"];

    if ([kind isEqualToString:@"group"]) {
        static NSString *const groupID = @"AFModuleGroupCell";
        UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:groupID];
        if (!cell) {
            cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:groupID];
            cell.textLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightSemibold];
            cell.textLabel.textColor = UIColor.secondaryLabelColor;
            cell.selectionStyle = UITableViewCellSelectionStyleNone;
        }
        cell.textLabel.text = row[@"title"];
        return cell;
    }

    if ([kind isEqualToString:@"run"]) {
        static NSString *const runID = @"AFModuleRunCell";
        UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:runID];
        if (!cell) {
            cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:runID];
            cell.textLabel.font = [UIFont systemFontOfSize:15 weight:UIFontWeightSemibold];
            cell.textLabel.textAlignment = NSTextAlignmentCenter;
        }
        cell.textLabel.text = @"立即执行一轮（无视开关）";
        cell.textLabel.textColor = UIColor.linkColor;
        return cell;
    }

    static NSString *const reuse = @"AFModuleSwitchCell";
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:reuse];
    if (!cell) {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:reuse];
        cell.selectionStyle = UITableViewCellSelectionStyleNone;
        UISwitch *toggle = [[UISwitch alloc] init];
        [toggle addTarget:self action:@selector(toggleChanged:) forControlEvents:UIControlEventValueChanged];
        cell.accessoryView = toggle;
    }

    NSDictionary *item = row[@"value"];
    NSString *key = item[@"key"];
    cell.textLabel.text = item[@"title"];
    cell.textLabel.font = [UIFont systemFontOfSize:15 weight:UIFontWeightMedium];
    cell.textLabel.textColor = UIColor.labelColor;
    cell.detailTextLabel.text = item[@"detail"];
    cell.detailTextLabel.font = [UIFont systemFontOfSize:11];
    cell.detailTextLabel.textColor = UIColor.secondaryLabelColor;
    cell.detailTextLabel.numberOfLines = 2;

    UISwitch *toggle = (UISwitch *)cell.accessoryView;
    if ([key isKindOfClass:[NSString class]]) toggle.on = [provider switchOn:key];
    toggle.tag = indexPath.row;
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    id<AFModuleProviding> provider = [self providerForSection:indexPath.section];
    if (!provider) return;

    NSArray<NSDictionary *> *rows = [self rowsForSection:indexPath.section];
    if (indexPath.row < 0 || indexPath.row >= (NSInteger)rows.count) return;
    NSDictionary *row = rows[(NSUInteger)indexPath.row];
    NSString *kind = row[@"kind"];

    if ([kind isEqualToString:@"group"]) return;

    if ([kind isEqualToString:@"run"]) {
        [provider runAutoFlowsForce:YES];
        [tableView reloadSections:[NSIndexSet indexSetWithIndex:(NSUInteger)indexPath.section]
                  withRowAnimation:UITableViewRowAnimationNone];
        UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"已开始执行"
                                                                      message:[provider statusSummary]
                                                               preferredStyle:UIAlertControllerStyleAlert];
        [alert addAction:[UIAlertAction actionWithTitle:@"好" style:UIAlertActionStyleDefault handler:nil]];
        [self presentViewController:alert animated:YES completion:nil];
        return;
    }

    // 点整行也能拨开关，和右侧 UISwitch 等价。
    NSDictionary *item = row[@"value"];
    NSString *key = item[@"key"];
    if (![key isKindOfClass:[NSString class]]) return;
    [provider setSwitch:key on:![provider switchOn:key]];
    [tableView reloadSections:[NSIndexSet indexSetWithIndex:(NSUInteger)indexPath.section]
              withRowAnimation:UITableViewRowAnimationNone];
}

- (void)toggleChanged:(UISwitch *)sender {
    UITableViewCell *cell = [self cellForAccessory:sender];
    if (!cell) return;
    NSIndexPath *indexPath = [self.tableView indexPathForCell:cell];
    if (!indexPath) return;
    id<AFModuleProviding> provider = [self providerForSection:indexPath.section];
    if (!provider) return;
    NSArray<NSDictionary *> *rows = [self rowsForSection:indexPath.section];
    if (indexPath.row < 0 || indexPath.row >= (NSInteger)rows.count) return;
    NSDictionary *row = rows[(NSUInteger)indexPath.row];
    if (![row[@"kind"] isEqualToString:@"item"]) return;
    NSString *key = row[@"value"][@"key"];
    if (![key isKindOfClass:[NSString class]]) return;
    [provider setSwitch:key on:sender.on];
    // 节标题下的状态摘要要跟着变，重载该节最省事。
    [self.tableView reloadSections:[NSIndexSet indexSetWithIndex:(NSUInteger)indexPath.section]
                  withRowAnimation:UITableViewRowAnimationNone];
}

- (UITableViewCell *)cellForAccessory:(UIView *)accessory {
    UIView *view = accessory.superview;
    while (view && ![view isKindOfClass:[UITableViewCell class]]) {
        view = view.superview;
    }
    return (UITableViewCell *)view;
}

@end
