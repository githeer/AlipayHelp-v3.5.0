//
//  AFDodoModule.m
//  alipayHelp 3.6.1 — 神奇物种（antdodo）模块
//
//  每条 flow 的 operation / 请求体 / 判定字段，按 Sesame-M 的
//  model/task/antDodo/AntDodoRpcCall.java 与 AntDodo.java 的实际调用抄录；
//  行号注释里的 AntDodo.java 行号供复核。
//

#import "AFDodoModule.h"
#import "AFRpcGateway.h"
#import "AntForestManager.h"
#include <stdlib.h>

static NSString *const kAFDodoVersion = @"20241203";
static NSString *const kAFDodoSource = @"af-biodiversity";

#pragma mark - 开关表

static NSArray<NSDictionary *> *AFDodoTable(void) {
    static NSArray<NSDictionary *> *table = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        table = @[
            @{@"key": @"enableDodoCollect", @"section": @"每日日常",
              @"title": @"每日抽卡", @"detail": @"先查今日收集状态，再按剩余次数抽卡", @"on": @YES},
            @{@"key": @"enableDodoTask", @"section": @"每日日常",
              @"title": @"任务领奖", @"detail": @"FINISHED 直接领，TODO 先 finishTask 再领", @"on": @YES},

            @{@"key": @"enableDodoMedal", @"section": @"图鉴",
              @"title": @"图鉴合成勋章", @"detail": @"CAN_GENERATE 的图鉴自动合成", @"on": @NO},

            @{@"key": @"enableDodoScratch", @"section": @"刮卡",
              @"title": @"刮刮卡", @"detail": @"账号被灰度推送 showSpeciesV2 才生效", @"on": @NO},

            @{@"key": @"enableDodoProp", @"section": @"道具",
              @"title": @"自动用道具", @"detail": @"背包里的卡牌道具逐个使用，万能卡先补未集齐的图鉴", @"on": @NO},

            @{@"key": @"enableDodoHelp", @"section": @"好友",
              @"title": @"帮好友抽卡", @"detail": @"按服务端 COLLECT_TO_FRIEND 剩余次数帮好友抽", @"on": @NO},
        ];
    });
    return table;
}

#pragma mark - 小工具

static NSDictionary *AFDodoDictionaryOf(id obj) {
    return [obj isKindOfClass:[NSDictionary class]] ? (NSDictionary *)obj : nil;
}

static NSArray *AFDodoArrayOf(id obj) {
    return [obj isKindOfClass:[NSArray class]] ? (NSArray *)obj : nil;
}

static BOOL AFDodoBoolOf(id obj) {
    if ([obj respondsToSelector:@selector(boolValue)]) return [obj boolValue];
    return NO;
}

static NSInteger AFDodoIntOf(id obj, NSInteger fallback) {
    if ([obj respondsToSelector:@selector(integerValue)]) return [obj integerValue];
    return fallback;
}

static NSString *AFDodoStringOf(id obj) {
    if ([obj isKindOfClass:[NSString class]]) return (NSString *)obj;
    // NSNull 的 description 是 "<null>"，直接发进报文会被服务端当成真实 id。
    if (obj == nil || [obj isKindOfClass:[NSNull class]]) return @"";
    return [obj description];
}

/// 物种回包里动物信息的三段式展示：#[专辑]名字[等级]。
static NSString *AFDodoAnimalInfo(id animal) {
    NSDictionary *dict = AFDodoDictionaryOf(animal);
    if (!dict) return @"";
    NSString *ecosystem = AFDodoStringOf(dict[@"ecosystem"]);
    NSString *name = AFDodoStringOf(dict[@"name"]);
    NSString *level = AFDodoStringOf(dict[@"fantasticLevel"]);
    return [NSString stringWithFormat:@"#[%@]%@[%@]",
            ecosystem.length ? ecosystem : @"未知专辑",
            name.length ? name : @"未知动物",
            level.length ? level : @"Unknown"];
}

#pragma mark - 模块

@interface AFDodoModule ()
@property (nonatomic, strong) NSMutableDictionary<NSString *, NSNumber *> *switches;
@property (nonatomic, weak) id bridge;
@property (nonatomic, copy) NSString *bridgeURL;
@property (nonatomic, assign) BOOL running;
@property (nonatomic, assign) NSUInteger roundSeq;
@property (nonatomic, strong) NSDate *lastRunAt;
// 第一探针（queryAnimalStatus）没回包就说明这个页面的 bridge 不服务物种 RPC，整轮跳过。
@property (nonatomic, assign) BOOL bridgeUsable;
@end

@interface AFDodoModule (Private)
- (void)runSteps:(NSArray<NSString *> *)steps index:(NSInteger)index;
- (void)performStep:(NSString *)name done:(void (^)(void))done;
- (void)log:(NSString *)line;
- (void)send:(NSString *)operation
          body:(NSDictionary *)body
           tag:(NSString *)tag
          then:(void (^)(BOOL ok, NSDictionary *payload))then;
- (void)sendQueue:(NSArray<NSDictionary *> *)queue index:(NSInteger)index done:(void (^)(void))done;
- (void)flowCollect:(void (^)(void))done;
- (void)collectCards:(NSInteger)remaining done:(void (^)(void))done;
- (void)flowTask:(void (^)(void))done;
- (void)processTasks:(NSArray<NSDictionary *> *)tasks index:(NSInteger)index done:(void (^)(void))done;
- (void)flowMedal:(void (^)(void))done;
- (void)fetchBookPage:(NSInteger)pageStart
          accumulated:(NSMutableArray<NSDictionary *> *)accumulated
                 done:(void (^)(void))done;
- (void)flowScratch:(void (^)(void))done;
- (void)flowProp:(void (^)(void))done;
- (void)flowHelp:(void (^)(void))done;
- (void)runProps:(NSArray<NSDictionary *> *)props index:(NSInteger)index done:(void (^)(void))done;
- (void)useUniversalCard:(NSDictionary *)prop then:(void (^)(BOOL used))then;
- (void)consumeProp:(NSString *)propId propType:(NSString *)propType animalId:(NSString *)animalId
               then:(void (^)(BOOL ok, NSDictionary *payload))then;
- (void)helpFriendRound:(NSInteger)round left:(NSInteger)left
                  queue:(NSArray<NSDictionary *> *)queue done:(void (^)(void))done;
@end

@implementation AFDodoModule

+ (instancetype)shared {
    static AFDodoModule *inst = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        inst = [[AFDodoModule alloc] init];
    });
    return inst;
}

+ (BOOL)isDodoURL:(NSString *)url {
    if (!url.length) return NO;
    NSString *lower = [url lowercaseString];
    return [lower containsString:@"dodo"] || [lower containsString:@"species"];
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
    return @"dodo";
}

- (NSString *)moduleTitle {
    return @"神奇物种";
}

- (void)loadSwitchesFromDefaults {
    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    for (NSDictionary *row in AFDodoTable()) {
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
    NSArray *order = @[@"每日日常", @"图鉴", @"刮卡", @"道具", @"好友"];
    NSMutableArray *groups = [NSMutableArray arrayWithCapacity:order.count];
    for (NSString *section in order) {
        NSMutableArray *items = [NSMutableArray array];
        for (NSDictionary *row in AFDodoTable()) {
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
    if (bridge != self.bridge) [[AFRpcGateway shared] cancelPendingWithTagPrefix:@"dodo_"];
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
    for (NSDictionary *row in AFDodoTable()) {
        if ([self switchOn:row[@"key"]]) { anyOn = YES; break; }
    }
    if (!anyOn) return;
    // 页面回包会反复触发本方法；15 分钟冷却足够覆盖一次「进去点一圈」的强度。
    if (self.lastRunAt && -[self.lastRunAt timeIntervalSinceNow] < 15 * 60) return;
    [self runAutoFlowsForce:NO];
}

- (void)runAutoFlowsForce:(BOOL)force {
    if (self.running) return;

    AntForestManager *manager = [AntForestManager sharedInstance];
    id bridge = self.bridge ?: manager.jsBridge;
    if (!bridge) {
        if (force) [manager addLog:@"物种模块：还没打开过物种页面，先进入页面再执行"];
        return;
    }
    if (self.bridge != bridge) [self attachBridge:bridge url:self.bridgeURL];

    NSMutableArray<NSString *> *steps = [NSMutableArray array];
    if (force || [self switchOn:@"enableDodoCollect"]) [steps addObject:@"collect"];
    if (force || [self switchOn:@"enableDodoTask"]) [steps addObject:@"task"];
    if (force || [self switchOn:@"enableDodoMedal"]) [steps addObject:@"medal"];
    if (force || [self switchOn:@"enableDodoScratch"]) [steps addObject:@"scratch"];
    if (force || [self switchOn:@"enableDodoProp"]) [steps addObject:@"prop"];
    if (force || [self switchOn:@"enableDodoHelp"]) [steps addObject:@"help"];
    if (!steps.count) return;

    self.roundSeq += 1;
    NSUInteger round = self.roundSeq;
    self.running = YES;
    self.lastRunAt = [NSDate date];
    [manager addLog:[NSString stringWithFormat:@"物种模块：本轮 %ld 个环节", (long)steps.count]];
    [self runSteps:steps index:0];

    // 看门狗：flow 漏掉 done 会让 running 卡死；用 roundSeq 避免旧轮次误伤新轮次。
    __weak typeof(self) weakSelf = self;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(180 * NSEC_PER_SEC)),
                   dispatch_get_main_queue(), ^{
        typeof(self) self_ = weakSelf;
        if (!self_ || !self_.running || self_.roundSeq != round) return;
        self_.running = NO;
        [[AntForestManager sharedInstance] addLog:@"物种模块：本轮超时未收齐回包，已释放"];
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
    if (![name isEqualToString:@"collect"] && !self.bridgeUsable) {
        self.running = NO;
        done();
        return;
    }
    if ([name isEqualToString:@"collect"]) { [self flowCollect:done]; return; }
    if ([name isEqualToString:@"task"]) { [self flowTask:done]; return; }
    if ([name isEqualToString:@"medal"]) { [self flowMedal:done]; return; }
    if ([name isEqualToString:@"scratch"]) { [self flowScratch:done]; return; }
    if ([name isEqualToString:@"prop"]) { [self flowProp:done]; return; }
    if ([name isEqualToString:@"help"]) { [self flowHelp:done]; return; }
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
        if (then) then(ok, payload ?: @{});
    }];
}

/// 一串请求逐条发；单条失败只记一行，不中断后面的。
- (void)sendQueue:(NSArray<NSDictionary *> *)queue index:(NSInteger)index done:(void (^)(void))done {
    if (index >= (NSInteger)queue.count) { done(); return; }
    NSDictionary *item = queue[(NSUInteger)index];
    NSString *op = item[@"op"];
    NSDictionary *body = item[@"body"];
    NSString *tag = item[@"tag"];
    NSString *logLine = item[@"log"];

    __weak typeof(self) weakSelf = self;
    [self send:op body:body tag:tag then:^(BOOL ok, NSDictionary *payload) {
        typeof(self) self_ = weakSelf;
        if (!self_) return;
        if (ok && logLine.length) [self_ log:logLine];
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(400 * NSEC_PER_MSEC)),
                       dispatch_get_main_queue(), ^{
            [self_ sendQueue:queue index:index + 1 done:done];
        });
    }];
}

#pragma mark Flow · 0 每日抽卡

- (void)flowCollect:(void (^)(void))done {
    __weak typeof(self) weakSelf = self;
    // 1) 今日是否已经收过：AntDodo.java:226 collect()
    [self send:@"alipay.antdodo.rpc.h5.queryAnimalStatus"
           body:@{ @"source": @"chInfo_ch_appcenter__chsub_9patch" }
            tag:@"dodo_status"
           then:^(BOOL ok, NSDictionary *status) {
        typeof(self) self_ = weakSelf;
        if (!self_) return;
        if (!ok) {
            self_.bridgeUsable = NO;
            [self_ log:@"物种首页没有回包（当前页面可能不是物种首页），本轮跳过其余环节"];
            done();
            return;
        }
        if (AFDodoBoolOf(status[@"collect"])) {
            [self_ log:@"物种：今日卡片已收集完成"];
            done();
            return;
        }
        // 2) 读首页 limits 里的剩余免费次数：AntDodo.java:246 collectAnimalCard()
        [self_ send:@"alipay.antdodo.rpc.h5.homePage" body:@{} tag:@"dodo_home"
               then:^(BOOL ok2, NSDictionary *home) {
            typeof(self) self2 = weakSelf;
            if (!self2) return;
            if (!ok2) { done(); return; }
            NSInteger quota = 0;
            for (id entry in AFDodoArrayOf(home[@"limit"]) ?: @[]) {
                NSDictionary *dict = AFDodoDictionaryOf(entry);
                if (!dict) continue;
                if ([AFDodoStringOf(dict[@"actionCode"]) isEqualToString:@"DAILY_COLLECT"]) {
                    quota = AFDodoIntOf(dict[@"leftFreeQuota"], 0);
                    break;
                }
            }
            if (quota <= 0) {
                [self2 log:@"物种：今日没有剩余抽卡次数"];
                done();
                return;
            }
            [self2 collectCards:MIN(quota, 5) done:done];
        }];
    }];
}

/// 逐次抽卡并记下动物名；次数上限 5，避免某次回包异常导致连发。
- (void)collectCards:(NSInteger)remaining done:(void (^)(void))done {
    if (remaining <= 0) { done(); return; }
    __weak typeof(self) weakSelf = self;
    [self send:@"alipay.antdodo.rpc.h5.collect" body:@{} tag:@"dodo_collect"
           then:^(BOOL ok, NSDictionary *payload) {
        typeof(self) self_ = weakSelf;
        if (!self_) return;
        if (ok) {
            NSString *info = AFDodoAnimalInfo(payload[@"animal"]);
            if (info.length) [self_ log:[NSString stringWithFormat:@"物种🦕每日抽卡 %@", info]];
        }
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(350 * NSEC_PER_MSEC)),
                       dispatch_get_main_queue(), ^{
            [self_ collectCards:remaining - 1 done:done];
        });
    }];
}

#pragma mark Flow · 1 任务领奖

- (void)flowTask:(void (^)(void))done {
    __weak typeof(self) weakSelf = self;
    [self send:@"alipay.antdodo.rpc.h5.taskList"
           body:@{ @"version": kAFDodoVersion }
            tag:@"dodo_task_list"
           then:^(BOOL ok, NSDictionary *payload) {
        typeof(self) self_ = weakSelf;
        if (!self_) return;
        if (!ok) { done(); return; }

        NSMutableArray<NSDictionary *> *tasks = [NSMutableArray array];
        for (id groupObj in AFDodoArrayOf(payload[@"taskGroupInfoList"]) ?: @[]) {
            NSDictionary *group = AFDodoDictionaryOf(groupObj);
            for (id taskObj in AFDodoArrayOf(group[@"taskInfoList"]) ?: @[]) {
                NSDictionary *taskInfo = AFDodoDictionaryOf(taskObj);
                NSDictionary *base = AFDodoDictionaryOf(taskInfo[@"taskBaseInfo"]);
                if (!base) continue;
                NSString *status = AFDodoStringOf(base[@"taskStatus"]);
                // 只处理 TODO / FINISHED（AntDodo.taskEntrance 也是用 statusList:[TODO,FINISHED] 查的）。
                if (![status isEqualToString:@"TODO"] && ![status isEqualToString:@"FINISHED"]) continue;
                NSString *sceneCode = AFDodoStringOf(base[@"sceneCode"]);
                NSString *taskType = AFDodoStringOf(base[@"taskType"]);
                if (!sceneCode.length || !taskType.length) continue;

                NSString *title = @"";
                NSString *bizInfoText = AFDodoStringOf(base[@"bizInfo"]);
                if (bizInfoText.length) {
                    NSData *jsonData = [bizInfoText dataUsingEncoding:NSUTF8StringEncoding];
                    NSDictionary *bizInfo = jsonData
                        ? [NSJSONSerialization JSONObjectWithData:jsonData options:0 error:NULL] : nil;
                    if ([bizInfo isKindOfClass:[NSDictionary class]]) title = AFDodoStringOf(bizInfo[@"taskTitle"]);
                }
                [tasks addObject:@{@"sceneCode": sceneCode, @"taskType": taskType,
                                   @"status": status, @"title": title}];
                if (tasks.count >= 10) break; // 单轮最多处理 10 个，异常列表不至于打爆请求
            }
            if (tasks.count >= 10) break;
        }
        if (!tasks.count) {
            [self_ log:@"物种：没有可完成或可领奖的任务"];
            done();
            return;
        }
        [self_ processTasks:tasks index:0 done:done];
    }];
}

- (void)processTasks:(NSArray<NSDictionary *> *)tasks index:(NSInteger)index done:(void (^)(void))done {
    if (index >= (NSInteger)tasks.count) { done(); return; }
    NSDictionary *task = tasks[(NSUInteger)index];
    // 回包字段一律走 AFDodoStringOf：服务端可能给 null，直接 isEqualToString/塞进报文会崩或发 null。
    NSString *sceneCode = AFDodoStringOf(task[@"sceneCode"]);
    NSString *taskType = AFDodoStringOf(task[@"taskType"]);
    NSString *title = AFDodoStringOf(task[@"title"]);
    BOOL finished = [AFDodoStringOf(task[@"status"]) isEqualToString:@"FINISHED"];

    __weak typeof(self) weakSelf = self;
    void (^next)(void) = ^{
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(400 * NSEC_PER_MSEC)),
                       dispatch_get_main_queue(), ^{
            [weakSelf processTasks:tasks index:index + 1 done:done];
        });
    };

    if (finished) {
        [self send:@"com.alipay.antiep.receiveTaskAward"
               body:@{ @"ignoreLimit": @0, @"requestType": @"rpc", @"sceneCode": sceneCode,
                       @"source": kAFDodoSource, @"taskType": taskType }
                tag:@"dodo_award"
               then:^(BOOL ok, NSDictionary *payload) {
            if (ok) [weakSelf log:[NSString stringWithFormat:@"物种任务领奖 ✔ %@", title]];
            next();
        }];
        return;
    }

    // TODO：先上报完成，成功后再领奖（AntDodo.java:330 finishTask → receiveTaskAward）
    NSString *uniqueId = [NSString stringWithFormat:@"%lld%u", (long long)([[NSDate date] timeIntervalSince1970] * 1000),
                          (unsigned)arc4random_uniform(1000000)];
    [self send:@"com.alipay.antiep.finishTask"
           body:@{ @"outBizNo": uniqueId, @"requestType": @"rpc", @"sceneCode": sceneCode,
                   @"source": kAFDodoSource, @"taskType": taskType, @"uniqueId": uniqueId }
            tag:@"dodo_finish"
           then:^(BOOL ok, NSDictionary *payload) {
        typeof(self) self_ = weakSelf;
        if (!self_) return;
        if (!ok) {
            [self_ log:[NSString stringWithFormat:@"物种任务做不了（可能需真实行为）：%@", title]];
            next();
            return;
        }
        [self_ send:@"com.alipay.antiep.receiveTaskAward"
               body:@{ @"ignoreLimit": @0, @"requestType": @"rpc", @"sceneCode": sceneCode,
                       @"source": kAFDodoSource, @"taskType": taskType }
                tag:@"dodo_award"
               then:^(BOOL ok2, NSDictionary *payload2) {
            typeof(self) self2 = weakSelf;
            if (!self2) return;
            if (ok2) [self2 log:[NSString stringWithFormat:@"物种任务完成并领奖 ✔ %@", title]];
            next();
        }];
    }];
}

#pragma mark Flow · 2 图鉴合成勋章

- (void)flowMedal:(void (^)(void))done {
    NSMutableArray<NSDictionary *> *books = [NSMutableArray array];
    [self fetchBookPage:0 accumulated:books done:^{
        NSMutableArray<NSDictionary *> *queue = [NSMutableArray array];
        for (NSDictionary *book in books) {
            if (![AFDodoStringOf(book[@"medalGenerationStatus"]) isEqualToString:@"CAN_GENERATE"]) continue;
            NSDictionary *result = AFDodoDictionaryOf(book[@"animalBookResult"]);
            NSString *bookId = AFDodoStringOf(result[@"bookId"]);
            NSString *ecosystem = AFDodoStringOf(result[@"ecosystem"]);
            if (!bookId.length) continue;
            [queue addObject:@{ @"op": @"alipay.antdodo.rpc.h5.generateBookMedal",
                                @"body": @{ @"bookId": bookId },
                                @"tag": @"dodo_medal",
                                @"log": [NSString stringWithFormat:@"物种🦕合成勋章[%@]", ecosystem.length ? ecosystem : @"未知专辑"] }];
            if (queue.count >= 6) break;
        }
        if (!queue.count) {
            [self log:@"物种：没有可合成的图鉴"];
            done();
            return;
        }
        [self sendQueue:queue index:0 done:done];
    }];
}

/// 图鉴列表最多翻 3 页（18/页）；Sesame-M 用小页翻到 hasMore=false，这里限页数防列表异常。
- (void)fetchBookPage:(NSInteger)pageStart accumulated:(NSMutableArray<NSDictionary *> *)accumulated done:(void (^)(void))done {
    if (pageStart >= 54) { done(); return; }
    __weak typeof(self) weakSelf = self;
    // Sesame-M 原样是字符串（AntDodoRpcCall.queryBookList(pageSize, pageStart) 里 "pageStart":"N"），这里保持一致。
    [self send:@"alipay.antdodo.rpc.h5.queryBookList"
           body:@{ @"pageSize": @18,
                   @"pageStart": [NSString stringWithFormat:@"%ld", (long)pageStart],
                   @"v2": @"true" }
            tag:@"dodo_book_list"
           then:^(BOOL ok, NSDictionary *payload) {
        typeof(self) self_ = weakSelf;
        if (!self_) return;
        if (!ok) { done(); return; }
        for (id bookObj in AFDodoArrayOf(payload[@"bookForUserList"]) ?: @[]) {
            NSDictionary *book = AFDodoDictionaryOf(bookObj);
            if (book) [accumulated addObject:book];
        }
        if (AFDodoBoolOf(payload[@"hasMore"])) {
            [self_ fetchBookPage:pageStart + 18 accumulated:accumulated done:done];
        } else {
            done();
        }
    }];
}

#pragma mark Flow · 3 刮刮卡

- (void)flowScratch:(void (^)(void))done {
    __weak typeof(self) weakSelf = self;
    [self send:@"alipay.antdodo.rpc.h5.homePage" body:@{} tag:@"dodo_scratch_home"
           then:^(BOOL ok, NSDictionary *payload) {
        typeof(self) self_ = weakSelf;
        if (!self_) return;
        if (!ok) { done(); return; }
        if (!AFDodoBoolOf(payload[@"showSpeciesV2"])) {
            [self_ log:@"物种：账号未推送刮刮卡（showSpeciesV2=false），跳过"];
            done();
            return;
        }

        NSMutableArray<NSDictionary *> *queue = [NSMutableArray array];
        for (id collectionObj in AFDodoArrayOf(payload[@"curCollection"]) ?: @[]) {
            NSDictionary *collection = AFDodoDictionaryOf(collectionObj);
            if (!collection) continue;
            NSDictionary *animal = AFDodoDictionaryOf(collection[@"animal"]);
            NSDictionary *detail = AFDodoDictionaryOf(collection[@"collectDetail"]);
            NSString *animalId = AFDodoStringOf(animal[@"animalId"]);
            NSString *bookId = AFDodoStringOf(animal[@"bookId"]);
            if (!animalId.length || !bookId.length) continue;

            for (id cardObj in AFDodoArrayOf(detail[@"cardList"]) ?: @[]) {
                NSDictionary *card = AFDodoDictionaryOf(cardObj);
                if (!card) continue;
                if (!AFDodoBoolOf(card[@"scratchable"]) || AFDodoBoolOf(card[@"scratched"])) continue;
                NSString *instanceId = AFDodoStringOf(card[@"cardInstanceId"]);
                if (!instanceId.length) continue;
                [queue addObject:@{ @"op": @"alipay.antdodo.rpc.h5.scratchCard",
                                    @"body": @{ @"animalId": animalId, @"bookId": bookId,
                                                @"cardInstanceId": instanceId },
                                    @"tag": @"dodo_scratch",
                                    @"log": [NSString stringWithFormat:@"物种🦕刮刮卡 %@", AFDodoAnimalInfo(animal)] }];
                if (queue.count >= 10) break;
            }
            if (queue.count >= 10) break;
        }
        if (!queue.count) {
            [self_ log:@"物种：没有待刮的卡"];
            done();
            return;
        }
        [self_ sendQueue:queue index:0 done:done];
    }];
}

#pragma mark Flow · 4 道具背包

- (void)flowProp:(void (^)(void))done {
    __weak typeof(self) weakSelf = self;
    [self send:@"alipay.antdodo.rpc.h5.propList" body:@{} tag:@"dodo_prop_list"
           then:^(BOOL ok, NSDictionary *payload) {
        typeof(self) self_ = weakSelf;
        if (!self_) return;
        if (!ok) { done(); return; }
        NSArray *rawProps = AFDodoArrayOf(payload[@"propList"]);
        if (!rawProps.count) {
            [self_ log:@"物种道具 ⓘ 背包里没有道具"];
            done();
            return;
        }
        NSMutableArray<NSDictionary *> *props = [NSMutableArray array];
        for (id raw in rawProps) {
            NSDictionary *prop = AFDodoDictionaryOf(raw);
            if (!prop) continue;
            NSString *propType = AFDodoStringOf(prop[@"propType"]);
            if (!propType.length) continue;
            NSDictionary *config = AFDodoDictionaryOf(prop[@"propConfig"]);
            NSString *group = AFDodoStringOf(config[@"propGroup"]);
            NSString *propId = AFDodoStringOf([AFDodoArrayOf(prop[@"propIdList"]) firstObject]);
            [props addObject:@{ @"propType": propType,
                                @"group": group.length ? group : @"",
                                @"propId": propId,
                                @"name": AFDodoStringOf(config[@"propName"]) }];
            if (props.count >= 6) break;
        }
        if (!props.count) {
            [self_ log:@"物种道具 ⓘ 背包里没有可用道具"];
            done();
            return;
        }
        [self_ log:[NSString stringWithFormat:@"物种道具：背包里 %lu 种待用",
                     (unsigned long)props.count]];
        [self_ runProps:props index:0 done:done];
    }];
}

- (void)runProps:(NSArray<NSDictionary *> *)props index:(NSInteger)index done:(void (^)(void))done {
    if (index >= props.count) { done(); return; }
    NSDictionary *prop = props[index];
    __weak typeof(self) weakSelf = self;
    void (^next)(void) = ^{
        typeof(self) self_ = weakSelf;
        if (!self_) { done(); return; }
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(800 * NSEC_PER_MSEC)),
                       dispatch_get_main_queue(), ^{
            [self_ runProps:props index:index + 1 done:done];
        });
    };

    if ([prop[@"group"] isEqualToString:@"UNIVERSAL_CARD"]) {
        [self useUniversalCard:prop then:^(BOOL used) {
            typeof(self) self_ = weakSelf;
            if (!self_) { done(); return; }
            if (!used) {
                [self_ log:[NSString stringWithFormat:@"物种道具 ⓘ 万能卡没用出去（%@）",
                            prop[@"name"] ?: @"万能卡"]];
            }
            next();
        }];
        return;
    }

    [self consumeProp:prop[@"propId"] propType:prop[@"propType"] animalId:@""
                 then:^(BOOL ok, NSDictionary *payload) {
        typeof(self) self_ = weakSelf;
        if (!self_) { done(); return; }
        if (ok) {
            NSDictionary *config = AFDodoDictionaryOf(payload[@"propConfig"]);
            NSString *name = AFDodoStringOf(config[@"propName"]);
            if (!name.length) name = prop[@"name"];
            NSDictionary *useResult = AFDodoDictionaryOf(payload[@"useResult"]);
            id animal = useResult[@"animal"];
            [self_ log:[NSString stringWithFormat:@"物种道具 ✔ 使用「%@」%@",
                        name.length ? name : @"道具", AFDodoAnimalInfo(animal)]];
        } else {
            [self_ log:[NSString stringWithFormat:@"物种道具 ⓘ 「%@」没使用成功",
                        prop[@"name"] ?: prop[@"propType"]]];
        }
        next();
    }];
}

- (void)consumeProp:(NSString *)propId propType:(NSString *)propType animalId:(NSString *)animalId
               then:(void (^)(BOOL ok, NSDictionary *payload))then {
    if (!propType.length) { if (then) then(NO, @{}); return; }
    NSMutableDictionary *body = [NSMutableDictionary dictionary];
    body[@"propId"] = propId ?: @"";
    body[@"propType"] = propType;
    if (animalId.length) {
        body[@"extendInfo"] = @{ @"animalId": animalId };
    }
    [self send:@"alipay.antdodo.rpc.h5.consumeProp" body:body tag:@"dodo_prop_use" then:then];
}

/// 万能卡：翻图鉴找「还没集齐」的一本，取其中一只动物，把卡用在它身上。
- (void)useUniversalCard:(NSDictionary *)prop then:(void (^)(BOOL used))then {
    NSMutableDictionary *query = [NSMutableDictionary dictionary];
    query[@"pageSize"] = @9;
    query[@"pageStart"] = @"0";
    query[@"v2"] = @"true";
    __weak typeof(self) weakSelf = self;
    [self send:@"alipay.antdodo.rpc.h5.queryBookList" body:query tag:@"dodo_card_books"
           then:^(BOOL ok, NSDictionary *payload) {
        typeof(self) self_ = weakSelf;
        if (!self_ || !ok) { if (then) then(NO); return; }
        NSArray *books = AFDodoArrayOf(payload[@"bookForUserList"]);
        NSString *bookId = @"";
        for (id raw in books) {
            NSDictionary *book = AFDodoDictionaryOf(raw);
            if (!book) continue;
            NSString *collected = AFDodoStringOf(book[@"bookCollectedStatus"]);
            if ([collected isEqualToString:@"COMPLETED"]) continue;
            NSDictionary *result = AFDodoDictionaryOf(book[@"animalBookResult"]);
            bookId = AFDodoStringOf(result[@"bookId"]);
            if (bookId.length) break;
        }
        if (!bookId.length) {
            [self_ log:@"物种道具 ⓘ 图鉴都已集齐，万能卡暂时没用处"];
            if (then) then(NO);
            return;
        }
        [self_ send:@"alipay.antdodo.rpc.h5.queryBookInfo" body:@{ @"bookId": bookId }
               tag:@"dodo_card_info"
              then:^(BOOL ok2, NSDictionary *info) {
            typeof(self) s = weakSelf;
            if (!s || !ok2) { if (then) then(NO); return; }
            NSArray *animals = AFDodoArrayOf(info[@"animalForUserList"]);
            NSString *animalId = @"";
            for (id raw in animals) {
                NSDictionary *entry = AFDodoDictionaryOf(raw);
                if (!entry) continue;
                NSDictionary *detail = AFDodoDictionaryOf(entry[@"collectDetail"]);
                BOOL hasCollected = AFDodoBoolOf(detail[@"hasCollected"]);
                NSDictionary *animal = AFDodoDictionaryOf(entry[@"animal"]);
                NSString *aid = AFDodoStringOf(animal[@"animalId"]);
                if (!aid.length) continue;
                // 优先补「还没收集过」的那只。
                if (!hasCollected) { animalId = aid; break; }
                if (!animalId.length) animalId = aid;
            }
            if (!animalId.length) {
                [s log:@"物种道具 ⓘ 这本图鉴没有可补的动物"];
                if (then) then(NO);
                return;
            }
            [s consumeProp:prop[@"propId"] propType:prop[@"propType"] animalId:animalId
                      then:^(BOOL ok3, __unused NSDictionary *usedPayload) {
                if (ok3) {
                    [s log:[NSString stringWithFormat:@"物种道具 ✔ 万能卡补图鉴 %@", bookId]];
                }
                if (then) then(ok3);
            }];
        }];
    }];
}

#pragma mark Flow · 5 帮好友抽卡

- (void)flowHelp:(void (^)(void))done {
    __weak typeof(self) weakSelf = self;
    [self send:@"alipay.antdodo.rpc.h5.queryFriend" body:@{ @"sceneCode": @"EXCHANGE" }
           tag:@"dodo_friend_list"
          then:^(BOOL ok, NSDictionary *payload) {
        typeof(self) self_ = weakSelf;
        if (!self_) return;
        if (!ok) { done(); return; }

        NSInteger left = 0;
        NSDictionary *extend = AFDodoDictionaryOf(payload[@"extend"]);
        for (id raw in AFDodoArrayOf(extend[@"limit"]) ?: @[]) {
            NSDictionary *limit = AFDodoDictionaryOf(raw);
            if (!limit) continue;
            if (![AFDodoStringOf(limit[@"actionCode"]) isEqualToString:@"COLLECT_TO_FRIEND"]) continue;
            left = AFDodoIntOf(limit[@"leftLimit"], 0);
            long long startTime = [limit[@"startTime"] longLongValue];
            if (startTime > (long long)([[NSDate date] timeIntervalSince1970] * 1000)) {
                [self_ log:@"物种帮抽 ⓘ 今天的帮抽还没开始"];
                done();
                return;
            }
            break;
        }
        if (left <= 0) {
            [self_ log:@"物种帮抽 ⓘ 今日帮抽次数已用完"];
            done();
            return;
        }

        NSMutableArray<NSDictionary *> *queue = [NSMutableArray array];
        for (id raw in AFDodoArrayOf(payload[@"friends"]) ?: @[]) {
            NSDictionary *friend = AFDodoDictionaryOf(raw);
            if (!friend) continue;
            if (AFDodoBoolOf(friend[@"dailyCollect"])) continue;
            NSString *uid = AFDodoStringOf(friend[@"userId"]);
            if (!uid.length) continue;
            [queue addObject:@{ @"uid": uid,
                                @"name": AFDodoStringOf(friend[@"userName"]) }];
            if (queue.count >= MIN(left, 3)) break;
        }
        if (!queue.count) {
            [self_ log:@"物种帮抽 ⓘ 今天没有可帮的好友"];
            done();
            return;
        }
        [self_ log:[NSString stringWithFormat:@"物种帮抽：可帮 %lu 位好友（剩余 %ld 次）",
                     (unsigned long)queue.count, (long)left]];
        [self_ helpFriendRound:0 left:MIN(left, (NSInteger)queue.count) queue:queue done:done];
    }];
}

- (void)helpFriendRound:(NSInteger)round left:(NSInteger)left
                  queue:(NSArray<NSDictionary *> *)queue done:(void (^)(void))done {
    if (round >= left || round >= (NSInteger)queue.count) { done(); return; }
    NSDictionary *friend = queue[(NSUInteger)round];
    NSString *uid = friend[@"uid"];
    NSMutableDictionary *body = [NSMutableDictionary dictionary];
    body[@"targetUserId"] = @([uid longLongValue]);
    __weak typeof(self) weakSelf = self;
    [self send:@"alipay.antdodo.rpc.h5.collect" body:body tag:@"dodo_help_collect"
           then:^(BOOL ok, NSDictionary *payload) {
        typeof(self) self_ = weakSelf;
        if (!self_) { done(); return; }
        if (ok) {
            NSDictionary *animal = AFDodoDictionaryOf(payload[@"animal"]);
            [self_ log:[NSString stringWithFormat:@"物种帮抽 ✔ %@ %@",
                        friend[@"name"] ?: @"好友", AFDodoAnimalInfo(animal)]];
        } else {
            [self_ log:[NSString stringWithFormat:@"物种帮抽 ⓘ %@ 今天已经帮过了",
                        friend[@"name"] ?: @"好友"]];
        }
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(600 * NSEC_PER_MSEC)),
                       dispatch_get_main_queue(), ^{
            [self_ helpFriendRound:round + 1 left:left queue:queue done:done];
        });
    }];
}

@end
