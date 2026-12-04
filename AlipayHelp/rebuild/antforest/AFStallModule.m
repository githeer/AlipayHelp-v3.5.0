//
//  AFStallModule.m
//  alipayHelp 3.6.2 — 蚂蚁新村（antstall）模块
//
//  operation / 请求体 / 判定字段按 Sesame-M 的
//  model/task/antStall/AntStallRpcCall.java 与 AntStall.java 抄录；
//  行号注释里的 AntStall.java 行号供复核。
//

#import "AFStallModule.h"
#import "AFRpcGateway.h"
#import "AntForestManager.h"
#include <stdlib.h>
#include <string.h>

static NSString *const kAFStallVersion = @"0.1.2409191354.26";
static NSString *const kAFStallSource = @"ch_appcenter__chsub_9patch";
static NSString *const kAFStallScene = @"ANTSTALL_TASK";
static NSString *const kAFStallIepSource = @"AST";

#pragma mark - 开关表

static NSArray<NSDictionary *> *AFStallTable(void) {
    static NSArray<NSDictionary *> *table = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        table = @[
            @{@"key": @"enableStallCollect", @"section": @"日常",
              @"title": @"收木兰币", @"detail": @"进新村页面时结算自己摊位的收益", @"on": @YES},
            @{@"key": @"enableStallSign", @"section": @"日常",
              @"title": @"每日签到", @"detail": @"按 signListModel.currentKeySigned 判断今天是否已签", @"on": @YES},
            @{@"key": @"enableStallTask", @"section": @"日常",
              @"title": @"任务领奖", @"detail": @"FINISHED 直接领，TODO 先申报再领", @"on": @YES},
            @{@"key": @"enableStallManure", @"section": @"日常",
              @"title": @"收肥料", @"detail": @"queryManureInfo 有肥料就 collectManure", @"on": @YES},

            @{@"key": @"enableStallThrow", @"section": @"互动",
              @"title": @"丢肥料", @"detail": @"按 dynamic.loss 的 5 条一批丢给好友", @"on": @NO},
            @{@"key": @"enableStallTicket", @"section": @"互动",
              @"title": @"贴罚单", @"detail": @"好友席位超时保护时可贴罚单拿木兰币", @"on": @NO},
            @{@"key": @"enableStallSendBack", @"section": @"互动",
              @"title": @"请走小摊", @"detail": @"好友的摊位到期后请走并结算", @"on": @NO},

            @{@"key": @"enableStallOpenShop", @"section": @"经营",
              @"title": @"摆摊", @"detail": @"有空摊位时去热度最高的好友新村摆摊", @"on": @NO},
            @{@"key": @"enableStallCloseShop", @"section": @"经营",
              @"title": @"收摊", @"detail": @"摊位到期后收摊结算", @"on": @NO},

            @{@"key": @"enableStallDonate", @"section": @"公益",
              @"title": @"助力就业", @"detail": @"有信件时捐木兰币给公益项目", @"on": @NO},
            @{@"key": @"enableStallNextVillage", @"section": @"公益",
              @"title": @"解锁新村", @"detail": @"捐赠次数达标后自动切到下一个村", @"on": @NO},
        ];
    });
    return table;
}

#pragma mark - 小工具

static NSDictionary *AFStallDictionaryOf(id obj) {
    return [obj isKindOfClass:[NSDictionary class]] ? (NSDictionary *)obj : nil;
}

static NSArray *AFStallArrayOf(id obj) {
    return [obj isKindOfClass:[NSArray class]] ? (NSArray *)obj : nil;
}

static BOOL AFStallBoolOf(id obj) {
    if ([obj respondsToSelector:@selector(boolValue)]) return [obj boolValue];
    return NO;
}

static NSInteger AFStallIntOf(id obj, NSInteger fallback) {
    if ([obj respondsToSelector:@selector(integerValue)]) return [obj integerValue];
    return fallback;
}

static NSString *AFStallStringOf(id obj) {
    if ([obj isKindOfClass:[NSString class]]) return (NSString *)obj;
    // NSNull 的 description 是 "<null>"，直接发进报文会被服务端当成真实 id。
    if (obj == nil || [obj isKindOfClass:[NSNull class]]) return @"";
    return [obj description];
}

/// 新村通用请求壳：source + systemType + version。
static NSDictionary *AFStallBody(NSString *source) {
    return @{@"source": source.length ? source : kAFStallSource,
             @"systemType": @"android",
             @"version": kAFStallVersion};
}

/// 安全取多层字段：任一层不是字典就返回 nil（避免对 nil 做下标取值）。
static id AFStallPath(id root, NSArray *keys) {
    id cur = root;
    for (id key in keys) {
        NSDictionary *dict = AFStallDictionaryOf(cur);
        if (!dict || ![key isKindOfClass:[NSString class]]) return nil;
        cur = dict[key];
    }
    return cur;
}

/// bizInfo 是 JSON 字符串，解出来才能看 title/actionType/targetUrl。
static NSDictionary *AFStallBizInfo(id raw) {
    if ([raw isKindOfClass:[NSDictionary class]]) return (NSDictionary *)raw;
    NSString *text = AFStallStringOf(raw);
    if (!text.length) return nil;
    NSData *data = [text dataUsingEncoding:NSUTF8StringEncoding];
    if (!data.length) return nil;
    id parsed = [NSJSONSerialization JSONObjectWithData:data options:0 error:NULL];
    return [parsed isKindOfClass:[NSDictionary class]] ? (NSDictionary *)parsed : nil;
}

/// 需要用户去别的 App 或真页面完成的任务，纯 RPC 申报一定失败。
static BOOL AFStallTaskNeedsManual(NSString *taskType, NSString *actionType) {
    if (!taskType.length) return YES;
    NSString *lower = [taskType lowercaseString];
    NSArray *blocked = @[@"p2p_daily_sharer", @"normal_invite_register",
                         @"xlight_variable_award", @"taobao", @"diantao",
                         @"kuaishou", @"xianyu"];
    for (NSString *word in blocked) {
        if ([lower containsString:word]) return YES;
    }
    // 分享/邀请/关注这类没有可申报的 RPC，服务端只会回「任务不存在」。
    if ([actionType length] && ![actionType isEqualToString:@"VISIT_AUTO_FINISH"]) {
        if ([actionType containsString:@"SHARE"] || [actionType containsString:@"INVITE"]
            || [actionType containsString:@"FOLLOW"] || [actionType containsString:@"BUY"]) {
            return YES;
        }
    }
    return NO;
}

#pragma mark - 模块

@interface AFStallModule ()
@property (nonatomic, strong) NSMutableDictionary<NSString *, NSNumber *> *switches;
@property (nonatomic, weak) id bridge;
@property (nonatomic, copy) NSString *bridgeURL;
@property (nonatomic, assign) BOOL running;
@property (nonatomic, assign) NSUInteger roundSeq;
@property (nonatomic, strong) NSDate *lastRunAt;
// 第一探针（self.home）没回包就说明这个页面的 bridge 不服务新村 RPC，整轮跳过。
@property (nonatomic, assign) BOOL bridgeUsable;
// self.home 解析出来的结算上下文。
@property (nonatomic, copy) NSString *assetId;
@property (nonatomic, assign) NSInteger settleCoin;
@property (nonatomic, assign) BOOL fullShow;
@property (nonatomic, assign) BOOL hasReceivable;
@property (nonatomic, assign) NSInteger donateCount;
@property (nonatomic, assign) NSInteger donateLimit;
@property (nonatomic, copy) NSString *villageName;
@property (nonatomic, strong) NSArray<NSDictionary *> *guestSeats;
@end

@interface AFStallModule (Private)
- (void)runSteps:(NSArray<NSString *> *)steps index:(NSInteger)index;
- (void)performStep:(NSString *)name done:(void (^)(void))done;
- (void)log:(NSString *)line;
- (void)send:(NSString *)operation
         body:(NSDictionary *)body
          tag:(NSString *)tag
         then:(void (^)(BOOL ok, NSDictionary *payload))then;
- (void)flowHome:(void (^)(void))done;
- (void)flowSettle:(void (^)(void))done;
- (void)flowSign:(void (^)(void))done;
- (void)flowTask:(void (^)(void))done;
- (void)runTasks:(NSArray<NSDictionary *> *)tasks index:(NSInteger)index done:(void (^)(void))done;
- (void)finishTask:(NSDictionary *)task then:(void (^)(void))then;
- (void)awardTask:(NSDictionary *)task then:(void (^)(void))then;
- (void)flowManure:(void (^)(void))done;
- (void)flowThrow:(void (^)(void))done;
- (void)flowTicket:(void (^)(void))done;
- (void)pasteTicketRound:(NSInteger)round done:(void (^)(void))done;
- (void)pasteTicketForFriend:(NSString *)friendUserId then:(void (^)(void))then;
- (void)flowSendBack:(void (^)(void))done;
- (void)sendBackAt:(NSInteger)index done:(void (^)(void))done;
- (void)flowOpenShop:(void (^)(void))done;
- (void)openShopWithShopId:(NSString *)shopId done:(void (^)(void))done;
- (void)flowCloseShop:(void (^)(void))done;
- (BOOL)shopExpired:(NSDictionary *)shop;
- (void)flowDonate:(void (^)(void))done;
- (void)donateProject:(NSString *)projectId done:(void (^)(void))done;
- (void)unlockNextVillageIfNeeded;
- (NSString *)taskTitleOf:(NSDictionary *)task;
@end

@implementation AFStallModule

+ (instancetype)shared {
    static AFStallModule *inst = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        inst = [[AFStallModule alloc] init];
    });
    return inst;
}

+ (BOOL)isStallURL:(NSString *)url {
    if (!url.length) return NO;
    NSString *lower = [url lowercaseString];
    // 新村的页面域名/路径里固定出现 antstall / ant-stall / 村名编码。
    return [lower containsString:@"antstall"] || [lower containsString:@"ant-stall"]
        || [lower containsString:@"ant_village"] || [lower containsString:@"newvillage"];
}

+ (BOOL)isStallPayload:(NSDictionary *)payload {
    if (![payload isKindOfClass:[NSDictionary class]]) return NO;
    NSDictionary *resData = AFStallDictionaryOf(payload[@"resData"]);
    NSDictionary *body = resData ?: payload;
    if (![body isKindOfClass:[NSDictionary class]]) return NO;
    // 这几个键只有新村接口会返回，单独出现即足以判定。
    NSArray *markers = @[@"astReceivableCoinVO", @"astUserShopList", @"astManureInfoVO",
                         @"astProjectVOS", @"astLossDynamicVOS", @"astPreviewShopSettleVO"];
    for (NSString *key in markers) {
        if (body[key]) return YES;
    }
    NSDictionary *seats = AFStallDictionaryOf(body[@"seatsMap"]);
    if (seats[@"GUEST_01"] || seats[@"GUEST_02"]) return YES;
    NSDictionary *village = AFStallDictionaryOf(body[@"currentVillage"]);
    if (village[@"villageName"] || village[@"donateLimit"]) return YES;
    if ((body[@"taskModels"] || body[@"signListModel"]) && body[@"hasRegister"] != nil) return YES;
    return NO;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        _switches = [NSMutableDictionary dictionary];
        [self loadSwitchesFromDefaults];
    }
    return self;
}

#pragma mark 抽屉柜

- (NSString *)moduleIdentifier {
    return @"stall";
}

- (NSString *)moduleTitle {
    return @"蚂蚁新村";
}

- (void)loadSwitchesFromDefaults {
    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    for (NSDictionary *row in AFStallTable()) {
        NSString *key = row[@"key"];
        BOOL fallback = [row[@"on"] boolValue];
        id stored = [defaults objectForKey:key];
        BOOL on = stored ? [defaults boolForKey:key] : fallback;
        self.switches[key] = @(on);
    }
}

- (BOOL)switchOn:(NSString *)key {
    if (!key.length) return NO;
    NSNumber *v = self.switches[key];
    return v ? v.boolValue : NO;
}

- (void)setSwitch:(NSString *)key on:(BOOL)on {
    if (!key.length) return;
    self.switches[key] = @(on);
    [[NSUserDefaults standardUserDefaults] setBool:on forKey:key];
}

- (NSArray<NSDictionary *> *)settingsGroups {
    NSArray *order = @[@"日常", @"互动", @"经营", @"公益"];
    NSMutableArray *groups = [NSMutableArray arrayWithCapacity:order.count];
    for (NSString *section in order) {
        NSMutableArray *items = [NSMutableArray array];
        for (NSDictionary *row in AFStallTable()) {
            if (![row[@"section"] isEqualToString:section]) continue;
            [items addObject:@{@"key": row[@"key"],
                               @"title": row[@"title"],
                               @"detail": row[@"detail"]}];
        }
        if (items.count) [groups addObject:@{@"section": section, @"items": items}];
    }
    return groups;
}

- (NSString *)statusSummary {
    NSInteger on = 0;
    for (NSNumber *v in self.switches.allValues) {
        if (v.boolValue) on++;
    }
    NSString *bridge = self.bridge ? @"已绑定" : @"未绑定";
    if (!self.lastRunAt) {
        return [NSString stringWithFormat:@"%ld 项已开 · bridge %@", (long)on, bridge];
    }
    NSInteger minutes = (NSInteger)(-[self.lastRunAt timeIntervalSinceNow] / 60.0);
    return [NSString stringWithFormat:@"%ld 项已开 · bridge %@ · %ld 分钟前运行",
            (long)on, bridge, (long)minutes];
}

#pragma mark 运行入口

- (void)attachBridge:(id)bridge url:(NSString *)url {
    if (!bridge) return;
    if (bridge != self.bridge) [[AFRpcGateway shared] cancelPendingWithTagPrefix:@"stall_"];
    self.bridge = bridge;
    // 回包分支拿不到页面 URL 时，沿用上一次绑定到的地址，避免网关日志出现 url=(nil)。
    NSString *resolvedURL = url.length ? url : self.bridgeURL;
    if (!resolvedURL.length) {
        AntForestManager *manager = [AntForestManager sharedInstance];
        if ([manager respondsToSelector:@selector(effectiveUrlForBridge:)]) {
            NSString *effective = [manager effectiveUrlForBridge:bridge];
            if (effective.length) resolvedURL = effective;
        }
    }
    self.bridgeURL = resolvedURL.length ? resolvedURL : nil;
    self.bridgeUsable = YES;
}

- (void)runAutoFlowsIfNeeded {
    BOOL anyOn = NO;
    for (NSDictionary *row in AFStallTable()) {
        if ([self switchOn:row[@"key"]]) { anyOn = YES; break; }
    }
    if (!anyOn) return;
    // 回包会反复触发本方法；10 分钟冷却足够覆盖一次「进去点一圈」的强度。
    if (self.lastRunAt && -[self.lastRunAt timeIntervalSinceNow] < 10 * 60) return;
    [self runAutoFlowsForce:NO];
}

- (void)runAutoFlowsForce:(BOOL)force {
    if (self.running) return;

    AntForestManager *manager = [AntForestManager sharedInstance];
    id bridge = self.bridge ?: manager.jsBridge;
    if (!bridge) {
        if (force) [manager addLog:@"新村模块：还没打开过新村页面，先进入页面再执行"];
        return;
    }
    if (self.bridge != bridge) [self attachBridge:bridge url:self.bridgeURL];

    NSMutableArray<NSString *> *steps = [NSMutableArray array];
    if (force || [self switchOn:@"enableStallCollect"]) {
        [steps addObject:@"home"];
        [steps addObject:@"settle"];
    }
    if (force || [self switchOn:@"enableStallSign"]) [steps addObject:@"sign"];
    if (force || [self switchOn:@"enableStallTask"]) [steps addObject:@"task"];
    if (force || [self switchOn:@"enableStallManure"]) [steps addObject:@"manure"];
    if (force || [self switchOn:@"enableStallThrow"]) [steps addObject:@"throw"];
    if (force || [self switchOn:@"enableStallTicket"]) [steps addObject:@"ticket"];
    if (force || [self switchOn:@"enableStallSendBack"]) [steps addObject:@"sendback"];
    if (force || [self switchOn:@"enableStallOpenShop"]) [steps addObject:@"openshop"];
    if (force || [self switchOn:@"enableStallCloseShop"]) [steps addObject:@"closeshop"];
    if (force || [self switchOn:@"enableStallDonate"]) [steps addObject:@"donate"];
    if (!steps.count) return;

    self.roundSeq += 1;
    NSUInteger round = self.roundSeq;
    self.running = YES;
    self.lastRunAt = [NSDate date];
    [manager addLog:[NSString stringWithFormat:@"新村模块：本轮 %ld 个环节", (long)steps.count]];
    [self runSteps:steps index:0];

    // 看门狗：flow 漏掉 done 会让 running 卡死；用 roundSeq 避免旧轮次误伤新轮次。
    __weak typeof(self) weakSelf = self;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(240 * NSEC_PER_SEC)),
                   dispatch_get_main_queue(), ^{
        typeof(self) self_ = weakSelf;
        if (!self_ || !self_.running || self_.roundSeq != round) return;
        self_.running = NO;
        [[AntForestManager sharedInstance] addLog:@"新村模块：本轮超时未收齐回包，已释放"];
    });
}

- (void)runSteps:(NSArray<NSString *> *)steps index:(NSInteger)index {
    if (index >= steps.count) {
        self.running = NO;
        return;
    }
    NSString *name = steps[index];
    __weak typeof(self) weakSelf = self;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(450 * NSEC_PER_MSEC)),
                   dispatch_get_main_queue(), ^{
        typeof(self) self_ = weakSelf;
        if (!self_) return;
        [self_ performStep:name done:^{
            [self_ runSteps:steps index:index + 1];
        }];
    });
}

- (void)performStep:(NSString *)name done:(void (^)(void))done {
    if (![name isEqualToString:@"home"] && !self.bridgeUsable) {
        self.running = NO;
        done();
        return;
    }
    if ([name isEqualToString:@"home"]) { [self flowHome:done]; return; }
    if ([name isEqualToString:@"settle"]) { [self flowSettle:done]; return; }
    if ([name isEqualToString:@"sign"]) { [self flowSign:done]; return; }
    if ([name isEqualToString:@"task"]) { [self flowTask:done]; return; }
    if ([name isEqualToString:@"manure"]) { [self flowManure:done]; return; }
    if ([name isEqualToString:@"throw"]) { [self flowThrow:done]; return; }
    if ([name isEqualToString:@"ticket"]) { [self flowTicket:done]; return; }
    if ([name isEqualToString:@"sendback"]) { [self flowSendBack:done]; return; }
    if ([name isEqualToString:@"openshop"]) { [self flowOpenShop:done]; return; }
    if ([name isEqualToString:@"closeshop"]) { [self flowCloseShop:done]; return; }
    if ([name isEqualToString:@"donate"]) { [self flowDonate:done]; return; }
    done();
}

#pragma mark 发包

- (void)log:(NSString *)line {
    if (!line.length) return;
    dispatch_async(dispatch_get_main_queue(), ^{
        [[AntForestManager sharedInstance] addLog:line];
    });
}

/// 发包；回包或网关超时都会回调 then，保证流程能往下走。
- (void)send:(NSString *)operation
         body:(NSDictionary *)body
          tag:(NSString *)tag
         then:(void (^)(BOOL ok, NSDictionary *payload))then {
    [[AFRpcGateway shared] sendOperation:operation body:body tag:tag bridge:self.bridge url:self.bridgeURL
                               completion:^(BOOL ok, NSDictionary *payload, NSString *error) {
        then(ok, payload ?: @{});
    }];
}

- (NSString *)taskTitleOf:(NSDictionary *)task {
    NSString *title = AFStallStringOf(task[@"title"]);
    if (title.length) return title;
    NSDictionary *bizInfo = AFStallBizInfo(task[@"bizInfo"]);
    title = AFStallStringOf(bizInfo[@"title"]);
    return title.length ? title : @"新村任务";
}

#pragma mark home / settle

- (void)flowHome:(void (^)(void))done {
    __weak typeof(self) weakSelf = self;
    [self send:@"com.alipay.antstall.self.home" body:AFStallBody(kAFStallSource) tag:@"stall_home"
         then:^(BOOL ok, NSDictionary *p) {
        typeof(self) self_ = weakSelf;
        if (!self_) { done(); return; }
        if (!ok) {
            if (p.count > 0) {
                // 服务端回了包（例如未开通），说明 bridge 是通的，后面环节继续。
                self_.bridgeUsable = YES;
                [self_ log:[NSString stringWithFormat:@"新村首页回包失败（%@），继续执行其余环节",
                            [[AFRpcGateway class] errorTextOfPayload:p]]];
            } else {
                self_.bridgeUsable = NO;
                [self_ log:@"新村首页没有回包（当前页面可能不是新村首页），本轮跳过其余环节"];
            }
            done();
            return;
        }

        id hasRegister = p[@"hasRegister"];
        BOOL registered = hasRegister ? AFStallBoolOf(hasRegister) : YES;
        NSString *villageName = AFStallStringOf(p[@"villageName"]);
        if (!registered && villageName.length == 0) {
            [self_ log:@"蚂蚁新村：账号还没开通新村，先手动进一次新村完成开通"];
            self_.bridgeUsable = YES;
            done();
            return;
        }

        NSDictionary *village = AFStallDictionaryOf(p[@"currentVillage"]) ?: p;
        self_.villageName = AFStallStringOf(village[@"villageName"]);
        self_.donateCount = AFStallIntOf(village[@"donateCount"], 0);
        self_.donateLimit = AFStallIntOf(village[@"donateLimit"], 0);

        NSDictionary *receivable = AFStallDictionaryOf(p[@"astReceivableCoinVO"]);
        self_.hasReceivable = AFStallBoolOf(receivable[@"hasCoin"]);
        NSInteger receivableAmount = AFStallIntOf(AFStallPath(receivable, @[@"receivableCoin", @"amount"]), 0);

        NSDictionary *seats = AFStallDictionaryOf(p[@"seatsMap"]);
        NSDictionary *master = AFStallDictionaryOf(seats[@"MASTER"]);
        NSDictionary *coins = AFStallDictionaryOf(AFStallPath(master, @[@"coinsMap", @"MASTER"]));
        self_.assetId = AFStallStringOf(coins[@"assetId"]);
        self_.fullShow = AFStallBoolOf(coins[@"fullShow"]);
        self_.settleCoin = AFStallIntOf(AFStallPath(coins, @[@"money", @"amount"]), 0);

        NSMutableArray<NSDictionary *> *guest = [NSMutableArray array];
        for (NSString *key in @[@"GUEST_01", @"GUEST_02"]) {
            NSDictionary *seat = AFStallDictionaryOf(seats[key]);
            if (seat) [guest addObject:seat];
        }
        self_.guestSeats = guest;

        NSMutableString *line = [NSMutableString stringWithString:@"新村同步 ✔"];
        if (self_.villageName.length) [line appendFormat:@" %@", self_.villageName];
        if (self_.hasReceivable) [line appendFormat:@" · 待领 %ld 木兰币", (long)receivableAmount];
        if (self_.settleCoin > 0) [line appendFormat:@" · 摊位收益 %ld", (long)self_.settleCoin];
        if (self_.donateLimit > 0) [line appendFormat:@" · 捐赠 %ld/%ld", (long)self_.donateCount, (long)self_.donateLimit];
        [self_ log:line];
        done();
    }];
}

- (void)flowSettle:(void (^)(void))done {
    if (!self.assetId.length || (!self.hasReceivable && !self.fullShow && self.settleCoin <= 100)) {
        [self log:@"新村：今天没有可结算的木兰币"];
        done();
        return;
    }
    NSMutableDictionary *body = [AFStallBody(kAFStallSource) mutableCopy];
    body[@"assetId"] = self.assetId;
    body[@"coinType"] = @"MASTER";
    body[@"settleCoin"] = @(MAX(self.settleCoin, 0));
    __weak typeof(self) weakSelf = self;
    [self send:@"com.alipay.antstall.self.settle" body:body tag:@"stall_settle"
         then:^(BOOL ok, NSDictionary *p) {
        typeof(self) self_ = weakSelf;
        if (!self_) { done(); return; }
        if (ok) {
            NSInteger got = AFStallIntOf(p[@"settleIncome"], 0);
            if (got <= 0) got = AFStallIntOf(AFStallPath(p, @[@"settleCoin", @"amount"]), 0);
            [self_ log:(got > 0
                        ? [NSString stringWithFormat:@"新村结算 ✔ 收 %ld 木兰币", (long)got]
                        : @"新村结算 ✔")];
        } else {
            [self_ log:[NSString stringWithFormat:@"新村结算 ⓘ %@",
                        [[AFRpcGateway class] errorTextOfPayload:p]]];
        }
        done();
    }];
}

#pragma mark 签到 / 任务

- (void)flowSign:(void (^)(void))done {
    __weak typeof(self) weakSelf = self;
    [self send:@"com.alipay.antstall.task.list" body:AFStallBody(kAFStallSource) tag:@"stall_tasklist1"
         then:^(BOOL ok, NSDictionary *p) {
        typeof(self) self_ = weakSelf;
        if (!self_) { done(); return; }
        if (!ok) {
            [self_ log:[NSString stringWithFormat:@"新村签到 ⓘ %@",
                        [[AFRpcGateway class] errorTextOfPayload:p]]];
            done();
            return;
        }
        NSDictionary *sign = AFStallDictionaryOf(p[@"signListModel"]);
        if (AFStallBoolOf(sign[@"currentKeySigned"])) {
            [self_ log:@"新村签到 ⓘ 今天已经签过"];
            done();
            return;
        }
        [self_ send:@"com.alipay.antstall.sign.today" body:AFStallBody(kAFStallSource) tag:@"stall_sign"
              then:^(BOOL ok2, NSDictionary *p2) {
            typeof(self) self2_ = weakSelf;
            if (!self2_) { done(); return; }
            if (!ok2) {
                [self2_ log:[NSString stringWithFormat:@"新村签到 ⓘ %@",
                             [[AFRpcGateway class] errorTextOfPayload:p2]]];
                done();
                return;
            }
            NSArray *rewards = AFStallArrayOf(p2[@"signRewardModelList"]);
            NSInteger total = 0;
            for (NSDictionary *item in rewards) {
                if (![item isKindOfClass:[NSDictionary class]]) continue;
                total += AFStallIntOf(item[@"count"], 0);
            }
            [self2_ log:(total > 0
                        ? [NSString stringWithFormat:@"新村签到 ✔ 获得 %ld", (long)total]
                        : @"新村签到 ✔")];
            done();
        }];
    }];
}

- (void)flowTask:(void (^)(void))done {
    __weak typeof(self) weakSelf = self;
    [self send:@"com.alipay.antstall.task.list" body:AFStallBody(kAFStallSource) tag:@"stall_tasklist2"
         then:^(BOOL ok, NSDictionary *p) {
        typeof(self) self_ = weakSelf;
        if (!self_) { done(); return; }
        if (!ok) {
            [self_ log:[NSString stringWithFormat:@"新村任务 ⓘ %@",
                        [[AFRpcGateway class] errorTextOfPayload:p]]];
            done();
            return;
        }
        NSArray *tasks = AFStallArrayOf(p[@"taskModels"]);
        if (!tasks.count) {
            [self_ log:@"新村任务 ⓘ 任务列表为空"];
            done();
            return;
        }
        [self_ runTasks:tasks index:0 done:done];
    }];
}

- (void)runTasks:(NSArray<NSDictionary *> *)tasks index:(NSInteger)index done:(void (^)(void))done {
    if (index >= tasks.count || index >= 10) {
        done();
        return;
    }
    id raw = tasks[index];
    NSDictionary *task = [raw isKindOfClass:[NSDictionary class]] ? raw : nil;
    if (!task) {
        [self runTasks:tasks index:index + 1 done:done];
        return;
    }
    NSString *status = AFStallStringOf(task[@"taskStatus"]);
    __weak typeof(self) weakSelf = self;
    if ([status isEqualToString:@"RECEIVED"] || [status isEqualToString:@"COMPLETED"]) {
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(300 * NSEC_PER_MSEC)),
                       dispatch_get_main_queue(), ^{
            typeof(self) self_ = weakSelf;
            if (self_) [self_ runTasks:tasks index:index + 1 done:done];
        });
        return;
    }
    if ([status isEqualToString:@"FINISHED"]) {
        [self awardTask:task then:^{
            typeof(self) self_ = weakSelf;
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(900 * NSEC_PER_MSEC)),
                           dispatch_get_main_queue(), ^{
                if (self_) [self_ runTasks:tasks index:index + 1 done:done];
            });
        }];
        return;
    }

    NSString *taskType = AFStallStringOf(task[@"taskType"]);
    NSDictionary *bizInfo = AFStallBizInfo(task[@"bizInfo"]);
    NSString *actionType = AFStallStringOf(bizInfo[@"actionType"]);
    NSString *title = [self taskTitleOf:task];
    if (AFStallTaskNeedsManual(taskType, actionType)) {
        [self log:[NSString stringWithFormat:@"新村任务 ⓘ 跳过「%@」（要去别的 App 或真页面完成）", title]];
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(500 * NSEC_PER_MSEC)),
                       dispatch_get_main_queue(), ^{
            typeof(self) self_ = weakSelf;
            if (self_) [self_ runTasks:tasks index:index + 1 done:done];
        });
        return;
    }

    [self finishTask:task then:^{
        typeof(self) self_ = weakSelf;
        if (!self_) { return; }
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(900 * NSEC_PER_MSEC)),
                       dispatch_get_main_queue(), ^{
            typeof(self) self2_ = weakSelf;
            if (!self2_) { return; }
            [self2_ awardTask:task then:^{
                typeof(self) self3_ = weakSelf;
                dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(900 * NSEC_PER_MSEC)),
                               dispatch_get_main_queue(), ^{
                    if (self3_) [self3_ runTasks:tasks index:index + 1 done:done];
                });
            }];
        });
    }];
}

- (void)finishTask:(NSDictionary *)task then:(void (^)(void))then {
    NSString *taskType = AFStallStringOf(task[@"taskType"]);
    if (!taskType.length) { then(); return; }
    long long ms = (long long)([[NSDate date] timeIntervalSince1970] * 1000);
    NSMutableDictionary *body = [NSMutableDictionary dictionary];
    body[@"outBizNo"] = [NSString stringWithFormat:@"%@_%lld", taskType, ms];
    body[@"requestType"] = @"RPC";
    body[@"sceneCode"] = kAFStallScene;
    body[@"source"] = kAFStallIepSource;
    body[@"systemType"] = @"android";
    body[@"taskType"] = taskType;
    body[@"version"] = kAFStallVersion;
    NSString *title = [self taskTitleOf:task];
    __weak typeof(self) weakSelf = self;
    [self send:@"com.alipay.antiep.finishTask" body:body tag:@"stall_finish"
         then:^(BOOL ok, NSDictionary *p) {
        typeof(self) self_ = weakSelf;
        if (!self_) { then(); return; }
        if (ok) {
            [self_ log:[NSString stringWithFormat:@"新村任务 ✔ 完成「%@」", title]];
        } else {
            [self_ log:[NSString stringWithFormat:@"新村任务 ⓘ 「%@」不能纯接口申报（%@），交给领奖判定",
                        title, [[AFRpcGateway class] errorTextOfPayload:p]]];
        }
        then();
    }];
}

- (void)awardTask:(NSDictionary *)task then:(void (^)(void))then {
    NSString *taskType = AFStallStringOf(task[@"taskType"]);
    if (!taskType.length) { then(); return; }
    NSMutableDictionary *body = [NSMutableDictionary dictionary];
    body[@"ignoreLimit"] = @YES;
    body[@"requestType"] = @"RPC";
    body[@"sceneCode"] = kAFStallScene;
    body[@"source"] = kAFStallIepSource;
    body[@"systemType"] = @"android";
    body[@"taskType"] = taskType;
    body[@"version"] = kAFStallVersion;
    NSString *title = [self taskTitleOf:task];
    __weak typeof(self) weakSelf = self;
    [self send:@"com.alipay.antiep.receiveTaskAward" body:body tag:@"stall_award"
         then:^(BOOL ok, NSDictionary *p) {
        typeof(self) self_ = weakSelf;
        if (!self_) { then(); return; }
        if (ok) {
            [self_ log:[NSString stringWithFormat:@"新村任务 ✔ 领奖「%@」", title]];
        } else {
            [self_ log:[NSString stringWithFormat:@"新村任务 ⓘ 「%@」领奖未成功（%@）",
                        title, [[AFRpcGateway class] errorTextOfPayload:p]]];
        }
        then();
    }];
}

#pragma mark 肥料

- (void)flowManure:(void (^)(void))done {
    NSMutableDictionary *body = [AFStallBody(kAFStallSource) mutableCopy];
    body[@"queryManureType"] = @"ANTSTALL";
    __weak typeof(self) weakSelf = self;
    [self send:@"com.alipay.antstall.manure.queryManureInfo" body:body tag:@"stall_manure_q"
         then:^(BOOL ok, NSDictionary *p) {
        typeof(self) self_ = weakSelf;
        if (!self_) { done(); return; }
        if (!ok) {
            [self_ log:[NSString stringWithFormat:@"新村肥料 ⓘ %@",
                        [[AFRpcGateway class] errorTextOfPayload:p]]];
            done();
            return;
        }
        NSDictionary *info = AFStallDictionaryOf(p[@"astManureInfoVO"]);
        if (!AFStallBoolOf(info[@"hasManure"])) {
            [self_ log:@"新村肥料 ⓘ 没有可收的肥料"];
            done();
            return;
        }
        NSInteger manure = AFStallIntOf(info[@"manure"], 0);
        [self_ send:@"com.alipay.antstall.manure.collectManure" body:AFStallBody(kAFStallSource)
                tag:@"stall_manure_c" then:^(BOOL ok2, NSDictionary *p2) {
            typeof(self) self2_ = weakSelf;
            if (!self2_) { done(); return; }
            [self2_ log:(ok2
                        ? [NSString stringWithFormat:@"新村肥料 ✔ 收 %ld", (long)manure]
                        : [NSString stringWithFormat:@"新村肥料 ⓘ %@",
                           [[AFRpcGateway class] errorTextOfPayload:p2]])];
            done();
        }];
    }];
}

- (void)flowThrow:(void (^)(void))done {
    __weak typeof(self) weakSelf = self;
    [self send:@"com.alipay.antstall.dynamic.loss" body:AFStallBody(kAFStallSource) tag:@"stall_loss"
         then:^(BOOL ok, NSDictionary *p) {
        typeof(self) self_ = weakSelf;
        if (!self_) { done(); return; }
        if (!ok) { done(); return; }
        NSArray *list = AFStallArrayOf(p[@"astLossDynamicVOS"]);
        NSMutableArray *dynamic = [NSMutableArray array];
        for (NSDictionary *item in list) {
            if (![item isKindOfClass:[NSDictionary class]]) continue;
            if (item[@"specialEmojiVO"]) continue;
            NSString *bizId = AFStallStringOf(item[@"bizId"]);
            NSString *bizType = AFStallStringOf(item[@"bizType"]);
            if (!bizId.length || !bizType.length) continue;
            [dynamic addObject:@{@"bizId": bizId, @"bizType": bizType}];
            if (dynamic.count >= 5) break;
        }
        if (!dynamic.count) {
            [self_ log:@"新村丢肥料 ⓘ 没有可丢的肥料"];
            done();
            return;
        }
        NSMutableDictionary *body = [AFStallBody(kAFStallSource) mutableCopy];
        body[@"dynamicList"] = dynamic;
        body[@"sendMsg"] = @NO;
        [self_ send:@"com.alipay.antstall.manure.throwManure" body:body tag:@"stall_throw"
              then:^(BOOL ok2, NSDictionary *p2) {
            typeof(self) self2_ = weakSelf;
            if (!self2_) { done(); return; }
            NSInteger income = AFStallIntOf(p2[@"income"], 0);
            [self2_ log:(ok2
                        ? [NSString stringWithFormat:@"新村丢肥料 ✔ %ld 条%@", (long)dynamic.count,
                           income > 0 ? [NSString stringWithFormat:@" · 获得 %ld", (long)income] : @""]
                        : [NSString stringWithFormat:@"新村丢肥料 ⓘ %@",
                           [[AFRpcGateway class] errorTextOfPayload:p2]])];
            done();
        }];
    }];
}

#pragma mark 贴罚单

- (void)flowTicket:(void (^)(void))done {
    [self pasteTicketRound:0 done:done];
}

- (void)pasteTicketRound:(NSInteger)round done:(void (^)(void))done {
    if (round >= 5) { done(); return; }
    __weak typeof(self) weakSelf = self;
    NSMutableDictionary *body = [AFStallBody(@"ANTFARM") mutableCopy];
    [self send:@"com.alipay.antstall.friend.nextTicketFriend" body:body tag:@"stall_ticket_next"
         then:^(BOOL ok, NSDictionary *p) {
        typeof(self) self_ = weakSelf;
        if (!self_) { done(); return; }
        if (!ok) {
            [self_ log:[NSString stringWithFormat:@"新村贴罚单 ⓘ %@",
                        [[AFRpcGateway class] errorTextOfPayload:p]]];
            done();
            return;
        }
        NSInteger left = AFStallIntOf(p[@"canPasteTicketCount"], 0);
        NSString *friendUserId = AFStallStringOf(p[@"friendUserId"]);
        if (left <= 0 || !friendUserId.length) {
            [self_ log:(round == 0 ? @"新村贴罚单 ⓘ 今天没有可贴的好友" : @"新村贴罚单 ✔ 本轮结束")];
            done();
            return;
        }
        [self_ pasteTicketForFriend:friendUserId then:^{
            typeof(self) self2_ = weakSelf;
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1000 * NSEC_PER_MSEC)),
                           dispatch_get_main_queue(), ^{
                if (self2_) [self2_ pasteTicketRound:round + 1 done:done];
            });
        }];
    }];
}

- (void)pasteTicketForFriend:(NSString *)friendUserId then:(void (^)(void))then {
    NSMutableDictionary *body = [AFStallBody(kAFStallSource) mutableCopy];
    body[@"arouseAppParams"] = @{};
    body[@"friendUserId"] = friendUserId;
    __weak typeof(self) weakSelf = self;
    [self send:@"com.alipay.antstall.friend.home" body:body tag:@"stall_friend_home"
         then:^(BOOL ok, NSDictionary *p) {
        typeof(self) self_ = weakSelf;
        if (!self_) { then(); return; }
        if (!ok) { then(); return; }
        NSDictionary *seats = AFStallDictionaryOf(p[@"seatsMap"]);
        for (NSString *key in @[@"GUEST_01", @"GUEST_02"]) {
            NSDictionary *seat = AFStallDictionaryOf(seats[key]);
            if (!seat) continue;
            if (AFStallBoolOf(seat[@"canOpenShop"]) || !AFStallBoolOf(seat[@"overTicketProtection"])) continue;
            NSMutableDictionary *paste = [AFStallBody(kAFStallSource) mutableCopy];
            paste[@"billNo"] = AFStallStringOf(seat[@"rentLastBill"]);
            paste[@"seatId"] = AFStallStringOf(seat[@"seatId"]);
            paste[@"shopId"] = AFStallStringOf(seat[@"rentLastShop"]);
            paste[@"shopUserId"] = AFStallStringOf(seat[@"rentLastUser"]);
            paste[@"seatUserId"] = AFStallStringOf(seat[@"userId"]);
            [self_ send:@"com.alipay.antstall.friend.paste.ticket" body:paste tag:@"stall_ticket"
                  then:^(BOOL ok2, NSDictionary *p2) {
                typeof(self) self2_ = weakSelf;
                if (!self2_) { then(); return; }
                NSInteger amount = AFStallIntOf(AFStallPath(p2, @[@"pasteIncome", @"amount"]), 0);
                [self2_ log:(ok2
                            ? [NSString stringWithFormat:@"新村贴罚单 ✔ 获得 %ld 木兰币", (long)amount]
                            : [NSString stringWithFormat:@"新村贴罚单 ⓘ %@",
                               [[AFRpcGateway class] errorTextOfPayload:p2]])];
                then();
            }];
            return;
        }
        then();
    }];
}

#pragma mark 请走小摊

- (void)flowSendBack:(void (^)(void))done {
    if (!self.guestSeats.count) {
        [self log:@"新村请走小摊 ⓘ 没有好友席位信息"];
        done();
        return;
    }
    [self sendBackAt:0 done:done];
}

- (void)sendBackAt:(NSInteger)index done:(void (^)(void))done {
    if (index >= (NSInteger)self.guestSeats.count) { done(); return; }
    NSDictionary *seat = self.guestSeats[index];
    NSString *rentLastUser = AFStallStringOf(seat[@"rentLastUser"]);
    NSString *status = AFStallStringOf(seat[@"status"]);
    if (!rentLastUser.length || [status isEqualToString:@"FREE"]) {
        [self sendBackAt:index + 1 done:done];
        return;
    }
    NSMutableDictionary *pre = [AFStallBody(kAFStallSource) mutableCopy];
    pre[@"billNo"] = AFStallStringOf(seat[@"rentLastBill"]);
    pre[@"seatId"] = AFStallStringOf(seat[@"seatId"]);
    pre[@"shopId"] = AFStallStringOf(seat[@"rentLastShop"]);
    pre[@"shopUserId"] = rentLastUser;
    __weak typeof(self) weakSelf = self;
    [self send:@"com.alipay.antstall.friend.shop.sendback.pre" body:pre tag:@"stall_sb_pre"
         then:^(BOOL ok, NSDictionary *p) {
        typeof(self) self_ = weakSelf;
        if (!self_) { done(); return; }
        if (!ok) {
            [self_ sendBackAt:index + 1 done:done];
            return;
        }
        NSInteger income = AFStallIntOf(AFStallPath(p, @[@"astPreviewShopSettleVO", @"income", @"amount"]), 0);
        NSMutableDictionary *back = [AFStallBody(kAFStallSource) mutableCopy];
        back[@"seatId"] = AFStallStringOf(seat[@"seatId"]);
        [self_ send:@"com.alipay.antstall.friend.shop.sendback" body:back tag:@"stall_sb"
              then:^(BOOL ok2, NSDictionary *p2) {
            typeof(self) self2_ = weakSelf;
            if (!self2_) { done(); return; }
            [self2_ log:(ok2
                        ? [NSString stringWithFormat:@"新村请走小摊 ✔ 获得 %ld 木兰币", (long)income]
                        : [NSString stringWithFormat:@"新村请走小摊 ⓘ %@",
                           [[AFRpcGateway class] errorTextOfPayload:p2]])];
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1000 * NSEC_PER_MSEC)),
                           dispatch_get_main_queue(), ^{
                typeof(self) self3_ = weakSelf;
                if (self3_) [self3_ sendBackAt:index + 1 done:done];
            });
        }];
    }];
}

#pragma mark 摆摊 / 收摊

- (void)flowOpenShop:(void (^)(void))done {
    NSMutableDictionary *body = [AFStallBody(kAFStallSource) mutableCopy];
    body[@"freeTop"] = @NO;
    __weak typeof(self) weakSelf = self;
    [self send:@"com.alipay.antstall.shop.list" body:body tag:@"stall_shop_list"
         then:^(BOOL ok, NSDictionary *p) {
        typeof(self) self_ = weakSelf;
        if (!self_) { done(); return; }
        if (!ok) {
            [self_ log:[NSString stringWithFormat:@"新村摆摊 ⓘ %@",
                        [[AFRpcGateway class] errorTextOfPayload:p]]];
            done();
            return;
        }
        NSArray *shops = AFStallArrayOf(p[@"astUserShopList"]);
        NSString *shopId = nil;
        for (NSDictionary *shop in shops) {
            if (![shop isKindOfClass:[NSDictionary class]]) continue;
            if (![AFStallStringOf(shop[@"status"]) isEqualToString:@"FREE"]) continue;
            shopId = AFStallStringOf(shop[@"shopId"]);
            if (shopId.length) break;
        }
        if (!shopId.length) {
            [self_ log:@"新村摆摊 ⓘ 没有空闲摊位"];
            done();
            return;
        }
        [self_ openShopWithShopId:shopId done:done];
    }];
}

- (void)openShopWithShopId:(NSString *)shopId done:(void (^)(void))done {
    NSMutableDictionary *body = [AFStallBody(@"ANTFARM") mutableCopy];
    __weak typeof(self) weakSelf = self;
    [self send:@"com.alipay.antstall.rank.coin.donate" body:body tag:@"stall_rank"
         then:^(BOOL ok, NSDictionary *p) {
        typeof(self) self_ = weakSelf;
        if (!self_) { done(); return; }
        if (!ok) { done(); return; }
        NSArray *ranks = AFStallArrayOf(p[@"friendRankList"]);
        NSMutableArray<NSDictionary *> *candidates = [NSMutableArray array];
        for (NSDictionary *rank in ranks) {
            if (![rank isKindOfClass:[NSDictionary class]]) continue;
            if (!AFStallBoolOf(rank[@"canOpenShop"])) continue;
            if (!AFStallStringOf(rank[@"userId"]).length) continue;
            [candidates addObject:rank];
        }
        [candidates sortUsingComparator:^NSComparisonResult(NSDictionary *a, NSDictionary *b) {
            return [@(AFStallIntOf(b[@"hot"], 0)) compare:@(AFStallIntOf(a[@"hot"], 0))];
        }];
        for (NSDictionary *rank in candidates) {
            NSString *userId = AFStallStringOf(rank[@"userId"]);
            NSMutableDictionary *home = [AFStallBody(kAFStallSource) mutableCopy];
            home[@"arouseAppParams"] = @{};
            home[@"friendUserId"] = userId;
            [self_ send:@"com.alipay.antstall.friend.home" body:home tag:@"stall_open_home"
                  then:^(BOOL ok2, NSDictionary *p2) {
                typeof(self) self2_ = weakSelf;
                if (!self2_) { done(); return; }
                if (!ok2) { done(); return; }
                NSDictionary *seats = AFStallDictionaryOf(p2[@"seatsMap"]);
                NSString *seatId = nil;
                for (NSString *key in @[@"GUEST_02", @"GUEST_01"]) {
                    NSDictionary *seat = AFStallDictionaryOf(seats[key]);
                    if (!seat) continue;
                    if (AFStallBoolOf(seat[@"canOpenShop"])) {
                        seatId = AFStallStringOf(seat[@"seatId"]);
                        if (seatId.length) break;
                    }
                }
                if (!seatId.length) { done(); return; }
                NSMutableDictionary *open = [AFStallBody(kAFStallSource) mutableCopy];
                open[@"friendSeatId"] = seatId;
                open[@"friendUserId"] = userId;
                open[@"shopId"] = shopId;
                [self2_ send:@"com.alipay.antstall.user.shop.open" body:open tag:@"stall_open"
                       then:^(BOOL ok3, NSDictionary *p3) {
                    typeof(self) self3_ = weakSelf;
                    if (!self3_) { done(); return; }
                    [self3_ log:(ok3 ? @"新村摆摊 ✔ 已摆到好友新村"
                                     : [NSString stringWithFormat:@"新村摆摊 ⓘ %@",
                                        [[AFRpcGateway class] errorTextOfPayload:p3]])];
                    done();
                }];
            }];
            return;
        }
        [self log:@"新村摆摊 ⓘ 好友列表里没有可摆的席位"];
        done();
    }];
}

- (void)flowCloseShop:(void (^)(void))done {
    NSMutableDictionary *body = [AFStallBody(kAFStallSource) mutableCopy];
    body[@"freeTop"] = @NO;
    __weak typeof(self) weakSelf = self;
    [self send:@"com.alipay.antstall.shop.list" body:body tag:@"stall_shop_list2"
         then:^(BOOL ok, NSDictionary *p) {
        typeof(self) self_ = weakSelf;
        if (!self_) { done(); return; }
        if (!ok) { done(); return; }
        NSArray *shops = AFStallArrayOf(p[@"astUserShopList"]);
        for (NSDictionary *shop in shops) {
            if (![shop isKindOfClass:[NSDictionary class]]) continue;
            if (![AFStallStringOf(shop[@"status"]) isEqualToString:@"OPEN"]) continue;
            NSString *shopId = AFStallStringOf(shop[@"shopId"]);
            NSString *billNo = AFStallStringOf(shop[@"rentLastBill"]);
            if (!shopId.length) continue;
            if (![self_ shopExpired:shop]) {
                [self_ log:@"新村收摊 ⓘ 摊位还没到期"];
                done();
                return;
            }
            NSMutableDictionary *pre = [AFStallBody(kAFStallSource) mutableCopy];
            pre[@"billNo"] = billNo;
            pre[@"shopId"] = shopId;
            [self_ send:@"com.alipay.antstall.user.shop.close.pre" body:pre tag:@"stall_close_pre"
                  then:^(BOOL ok2, NSDictionary *p2) {
                typeof(self) self2_ = weakSelf;
                if (!self2_) { done(); return; }
                if (!ok2) { done(); return; }
                NSInteger income = AFStallIntOf(AFStallPath(p2, @[@"astPreviewShopSettleVO", @"income", @"amount"]), 0);
                NSMutableDictionary *close = [AFStallBody(kAFStallSource) mutableCopy];
                close[@"shopId"] = shopId;
                [self2_ send:@"com.alipay.antstall.user.shop.close" body:close tag:@"stall_close"
                       then:^(BOOL ok3, NSDictionary *p3) {
                    typeof(self) self3_ = weakSelf;
                    if (!self3_) { done(); return; }
                    [self3_ log:(ok3
                                ? [NSString stringWithFormat:@"新村收摊 ✔ 获得 %ld 木兰币", (long)income]
                                : [NSString stringWithFormat:@"新村收摊 ⓘ %@",
                                   [[AFRpcGateway class] errorTextOfPayload:p3]])];
                    done();
                }];
            }];
            return;
        }
        [self log:@"新村收摊 ⓘ 没有开着的摊位"];
        done();
    }];
}

/// 摊位是否已到收摊时间（服务端只给 gmtLastRent，本地按 120 分钟判断）。
- (BOOL)shopExpired:(NSDictionary *)shop {
    NSDictionary *env = AFStallDictionaryOf(shop[@"rentLastEnv"]);
    NSString *gmtLastRent = AFStallStringOf(env[@"gmtLastRent"]);
    if (!gmtLastRent.length) return YES;
    NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
    formatter.dateFormat = @"yyyy-MM-dd HH:mm:ss";
    formatter.timeZone = [NSTimeZone timeZoneForSecondsFromGMT:8 * 3600];
    NSDate *date = [formatter dateFromString:gmtLastRent];
    if (!date) return YES;
    return -[date timeIntervalSinceNow] > 120 * 60;
}

#pragma mark 公益

- (void)flowDonate:(void (^)(void))done {
    NSMutableDictionary *body = [AFStallBody(@"ANTFARM") mutableCopy];
    __weak typeof(self) weakSelf = self;
    [self send:@"com.alipay.antstall.letter.list" body:body tag:@"stall_letters"
         then:^(BOOL ok, NSDictionary *p) {
        typeof(self) self_ = weakSelf;
        if (!self_) { done(); return; }
        if (!ok) {
            [self_ log:[NSString stringWithFormat:@"新村助力就业 ⓘ %@",
                        [[AFRpcGateway class] errorTextOfPayload:p]]];
            done();
            return;
        }
        NSArray *letters = AFStallArrayOf(p[@"letterList"]);
        if (!letters.count) {
            [self_ log:@"新村助力就业 ⓘ 今天没有收到信件"];
            done();
            return;
        }
        [self_ send:@"com.alipay.antstall.project.list" body:AFStallBody(kAFStallSource) tag:@"stall_project_list"
              then:^(BOOL ok2, NSDictionary *p2) {
            typeof(self) self2_ = weakSelf;
            if (!self2_) { done(); return; }
            if (!ok2) { done(); return; }
            NSArray *projects = AFStallArrayOf(p2[@"astProjectVOS"]);
            for (NSDictionary *project in projects) {
                if (![project isKindOfClass:[NSDictionary class]]) continue;
                if (![AFStallStringOf(project[@"status"]) isEqualToString:@"ONLINE"]) continue;
                NSString *projectId = AFStallStringOf(project[@"projectId"]);
                if (projectId.length) {
                    [self2_ donateProject:projectId done:done];
                    return;
                }
            }
            [self2_ log:@"新村助力就业 ⓘ 没有进行中的项目"];
            done();
        }];
    }];
}

- (void)donateProject:(NSString *)projectId done:(void (^)(void))done {
    NSMutableDictionary *body = [AFStallBody(kAFStallSource) mutableCopy];
    body[@"projectId"] = projectId;
    __weak typeof(self) weakSelf = self;
    [self send:@"com.alipay.antstall.project.detail" body:body tag:@"stall_project_detail"
         then:^(BOOL ok, NSDictionary *p) {
        typeof(self) self_ = weakSelf;
        if (!self_) { done(); return; }
        if (!ok) { done(); return; }
        NSInteger coin = AFStallIntOf(AFStallPath(p, @[@"astUserInfoVO", @"currentCoin", @"cent"]), 0);
        NSInteger need = AFStallIntOf(AFStallPath(p, @[@"astProjectVO", @"jobModel", @"donateAmount", @"cent"]), 0);
        if (need > 0 && coin < need) {
            [self_ log:[NSString stringWithFormat:@"新村助力就业 ⓘ 木兰币不足（%ld/%ld）", (long)coin, (long)need]];
            done();
            return;
        }
        NSMutableDictionary *donate = [AFStallBody(kAFStallSource) mutableCopy];
        donate[@"bizNo"] = [[NSUUID UUID] UUIDString];
        donate[@"projectId"] = projectId;
        [self_ send:@"com.alipay.antstall.project.donate" body:donate tag:@"stall_project_donate"
              then:^(BOOL ok2, NSDictionary *p2) {
            typeof(self) self2_ = weakSelf;
            if (!self2_) { done(); return; }
            if (!ok2) {
                [self2_ log:[NSString stringWithFormat:@"新村助力就业 ⓘ %@",
                             [[AFRpcGateway class] errorTextOfPayload:p2]]];
                done();
                return;
            }
            NSString *title = AFStallStringOf(AFStallPath(p2, @[@"donateBillVO", @"projectTitle"]));
            NSInteger amount = AFStallIntOf(AFStallPath(p2, @[@"donateBillVO", @"donateAmount"]), 0);
            [self2_ log:[NSString stringWithFormat:@"新村助力就业 ✔ %@ %ld 木兰币",
                         title.length ? title : @"公益项目", (long)(amount / 100)]];
            if (self2_.donateLimit > 0 && self2_.donateCount + 1 >= self2_.donateLimit) {
                [self2_ unlockNextVillageIfNeeded];
            }
            done();
        }];
    }];
}

- (void)unlockNextVillageIfNeeded {
    if (![self switchOn:@"enableStallNextVillage"]) return;
    NSMutableDictionary *body = [AFStallBody(@"ANTFARM") mutableCopy];
    __weak typeof(self) weakSelf = self;
    [self send:@"com.alipay.antstall.user.ast.next.village" body:body tag:@"stall_next_village"
         then:^(BOOL ok, NSDictionary *p) {
        typeof(self) self_ = weakSelf;
        if (!self_) { return; }
        [self_ log:(ok ? @"新村解锁 ✔ 已切到下一个村" : @"新村解锁 ⓘ 暂时不能解锁新村")];
    }];
}

@end