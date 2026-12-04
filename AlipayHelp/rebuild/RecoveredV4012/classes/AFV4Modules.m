//
//  AFV4Modules.m
//  alipayHelp 3.5.0 — v4.0.12 融合层
//
//  只包含当前有反编译证据的实现。方法体与证据地址见 rebuild/V4012-MERGE.md。
//

#import "AFV4Modules.h"
#import "AntForestManager.h"
#import "AFStallModule.h"
#import <UIKit/UIKit.h>

@interface AFV4Modules ()
- (UIViewController *)afv4_topViewController;
- (id)afv4_findValue:(NSString *)key inObject:(id)obj depth:(NSInteger)depth;
@end

// 证据：-[AFV4Modules flushOp:requestData:bridge:url:tag:] @ 0xe5590
//   静态全局 _sLastOp（上次发出的 operationType）与 _sLastOpAt（时间戳）。
static NSString *sLastOp = nil;
static NSString *AFV4Random15(void);
static NSInteger AFV4IntOf(id v);
static NSString *AFV4StringOf(id v);
static NSTimeInterval sLastOpAt = 0;

// 证据：同函数内 [AntForestManager getNumberRandom:0xf] 生成 15 位随机数字串。
static NSString *AFV4Random15(void) {
    NSMutableString *s = [NSMutableString stringWithCapacity:15];
    for (NSInteger i = 0; i < 15; i++) {
        [s appendFormat:@"%d", (int)arc4random_uniform(10)];
    }
    return s;
}

static NSString *AFV4JSONString(id obj) {
    if (!obj) return @"[]";
    if ([obj isKindOfClass:[NSString class]]) return (NSString *)obj;
    if ([NSJSONSerialization isValidJSONObject:obj]) {
        NSData *data = [NSJSONSerialization dataWithJSONObject:obj options:0 error:NULL];
        if (data.length) {
            NSString *s = [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding];
            if (s.length) return s;
        }
    }
    return @"[]";
}

@implementation AFV4Modules

- (void)afpCheckAndTriggerPageActionsForUrl:(NSString *)url {
    // 证据：-[AntForestManager checkAndTriggerPageActionsForUrl:] @ 0x5ebc8（1244B / 100 行）
    //   1) url 为空 → 返回；
    //   2) 命中 pvphome/pvp/pkcontest/pkfind/challenge/arena/listrank → 只更新 lastPkInteractionTime；
    //   3) 按 URL 片段分派：巡护(180020010001293606/monopoly/hsdwy/patrol/guardian)、AI 摸鱼
    //      (180020010001290531/aifish/antaifish)、农场(180020010001263018/farm/orchard)、
    //      海洋(2021003115672468/ocean)、奖励任务(180020010001247580+home.html 或 vitality 或 reward)；
    //   4) 最后 enableBackgroundAllScenes → runAllScenesBackground。
    //   5) 奖励任务分支内还会调 afpAutoOpenTaskPages。
    AntForestManager *m = [AntForestManager sharedInstance];
    if (!url.length) return;
    NSString *u = url.lowercaseString;
    BOOL isPk = [u containsString:@"pvphome"] || [u containsString:@"pvp"] || [u containsString:@"pkcontest"]
        || [u containsString:@"pkfind"] || [u containsString:@"challenge"] || [u containsString:@"arena"]
        || [u containsString:@"listrank"];
    if (isPk) {
        m.lastPkInteractionTime = [[NSDate date] timeIntervalSince1970];
        return;
    }
    if ([u containsString:@"180020010001293606"] || [u containsString:@"monopoly"] || [u containsString:@"hsdwy"]
        || [u containsString:@"patrol"] || [u containsString:@"guardian"]) {
        if (m.enableAutoPatrolNew) {
            [m queryMonopolyTaskListWithForce:YES];
            [m claimAllVisibleMonopolyRewardsOnWebView];
        }
    } else if ([u containsString:@"180020010001290531"] || [u containsString:@"aifish"] || [u containsString:@"antaifish"]) {
        if (m.enableAutoAIFish) {
            [m queryAIFishTaskListWithForce:YES];
            [m claimAllVisibleAIFishRewardsOnWebView];
        }
    } else if ([u containsString:@"180020010001263018"] || [u containsString:@"farm"] || [u containsString:@"orchard"]) {
        if (m.enableAutoFarmTasks) {
            [m queryFarmTaskListWithForce:YES];
            [m claimAllVisibleFarmRewardsOnWebView];
        }
    } else if ([u containsString:@"2021003115672468"] || [u containsString:@"ocean"]) {
        if (m.enableAutoOceanTasks) {
            [m queryOceanTaskListWithForce:YES];
        }
    } else if (([u containsString:@"180020010001247580"] && [u containsString:@"home.html"])
               || [u containsString:@"vitality"] || [u containsString:@"reward"]) {
        if (m.enableAutoRewardTasks) {
            [m queryVitalityTaskListWithForce:YES];
            [m claimAllVisibleRewardTaskRewardsOnWebView];
        }
        [self afpAutoOpenTaskPages];
    }
    if (m.enableBackgroundAllScenes) {
        [self runAllScenesBackground];
    }
}


+ (instancetype)shared {
    // 证据：___21+[AFV4Modules_shared]_block_invoke @ 0xe4e7c
    //   uVar2 = _objc_alloc_init(PTR_AFV4Modules); _shared_inst = uVar2;
    static AFV4Modules *sharedInst = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        sharedInst = [[AFV4Modules alloc] init];
    });
    return sharedInst;
}

- (void)loadSwitchesFromDefaults {
    // 证据：-[AFV4Modules loadSwitchesFromDefaults] @ 0xe4f78
    // 原文对每个开关都是：
    //   id v = [defaults objectForKey:KEY];
    //   BOOL b = (v == nil) ? DEFAULT : [defaults boolForKey:KEY];
    //   再把 b 写回对应属性。
    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];

    self.enableEggDonation    = [defaults objectForKey:@"enableEggDonation"]    ? [defaults boolForKey:@"enableEggDonation"]    : NO;
    self.enableParcelJourney  = [defaults objectForKey:@"enableParcelJourney"]  ? [defaults boolForKey:@"enableParcelJourney"]  : NO;
    self.enableYouthPrivilege = [defaults objectForKey:@"enableYouthPrivilege"] ? [defaults boolForKey:@"enableYouthPrivilege"] : NO;
    self.enableMinerTrial     = [defaults objectForKey:@"enableMinerTrial"]     ? [defaults boolForKey:@"enableMinerTrial"]     : NO;
    self.enableCloseH5AfterTask = [defaults objectForKey:@"enableCloseH5AfterTask"] ? [defaults boolForKey:@"enableCloseH5AfterTask"] : NO;
    self.enableNetCapture     = [defaults objectForKey:@"enableNetCapture"]     ? [defaults boolForKey:@"enableNetCapture"]     : NO;
    // 唯一默认为 YES 的开关
    self.enableDelegatedRepoll = [defaults objectForKey:@"enableDelegatedRepoll"] ? [defaults boolForKey:@"enableDelegatedRepoll"] : YES;

    // eggDonationAmount：缺省 1，越界（<1 或 >10）也回落到 1
    NSInteger amount = [defaults objectForKey:@"eggDonationAmount"] ? [defaults integerForKey:@"eggDonationAmount"] : 1;
    if (amount < 1 || amount > 10) amount = 1;
    self.eggDonationAmount = amount;
}

- (void)syncSwitchToDefaults:(NSString *)key value:(BOOL)value {
    // 证据：-[AFV4Modules syncSwitchToDefaults:value:] @ 0xe53c0
    //   [NSUserDefaults.standardUserDefaults setBool:value forKey:key];
    if (key.length == 0) return;
    [[NSUserDefaults standardUserDefaults] setBool:value forKey:key];
}

#pragma mark - v4.0.12 通用基建

- (void)flushOp:(NSString *)operation requestData:(id)requestData bridge:(id)bridge url:(NSString *)url tag:(NSString *)tag {
    // 证据：-[AFV4Modules flushOp:requestData:bridge:url:tag:] @ 0xe5590
    //   反编译条件：bridge 非空且 operation 非空才发送。
    //   报文模板来自二进制常量（文件偏移 0x2803b6 附近）：
    //     [{"handlerName":"rpc","data":{"operationType":"%@","showError":false,"showLoading":false,
    //       "headers":{"source":"ch_appcenter__chsub_9patch","ags-source":"ch_appcenter__chsub_9patch"},
    //       "requestData":%@,"getResponse":true},"callbackId":"rpc_%@.%@_%@"}]
    //   发送走的是 AntForestManager 的 safeFlushBridge:message:url:。
    if (!bridge || operation.length == 0) return;

    NSString *uid = [AntForestManager sharedInstance].myUserId ?: @"0";
    NSString *message = [NSString stringWithFormat:
        @"[{\"handlerName\":\"rpc\",\"data\":{\"operationType\":\"%@\",\"showError\":false,"
         "\"showLoading\":false,\"headers\":{\"source\":\"ch_appcenter__chsub_9patch\","
         "\"ags-source\":\"ch_appcenter__chsub_9patch\"},\"requestData\":%@,\"getResponse\":true},"
         "\"callbackId\":\"rpc_%@.%@_%@\"}]",
        operation, AFV4JSONString(requestData), uid, AFV4Random15(), tag.length ? tag : @"x"];

    sLastOp = [operation copy];
    sLastOpAt = [NSDate date].timeIntervalSince1970;

    [[AntForestManager sharedInstance] safeFlushBridge:bridge message:message url:url];
}

- (void)captureResponse:(id)response tag:(NSString *)tag {
    // 证据：-[AFV4Modules captureResponse:tag:] @ 0xec4bc（1460B）：
    //   函数的全部内容就是「enableNetCapture 时把回包一行 JSON 追加到 afp_net_日期.log」，
    //   **不缓存字典**。文件路径写死 /var/mobile/Documents/AntForestPort（cf__var_mobile_Documents_AntForestPort），
    //   行格式 [%@][%s] %@\n（日期时间、tag、JSON），JSON 超过 0x1fff 字符时只留末尾 0x2000 并加 "..." 前缀。
    if (!self.enableNetCapture) return;
    [self afv4_writeNetCapture:response tag:tag];
}

- (void)afv4_writeNetCapture:(id)response tag:(NSString *)tag {
    // 证据：cf_afp_net____log = "afp_net_%@.log"；cf_______s___ = "[%@][%s] %@\n"；
    //   cf__var_mobile_Documents_AntForestPort = "/var/mobile/Documents/AntForestPort"；
    //   截断逻辑：length > 0x1fff 且 length - 0x2000 != 0 → substringToIndex(length-0x2000)。
    if (![response isKindOfClass:[NSDictionary class]]) return;
    NSData *jsonData = [NSJSONSerialization isValidJSONObject:response]
        ? [NSJSONSerialization dataWithJSONObject:response options:0 error:NULL] : nil;
    if (!jsonData.length) return;
    NSString *json = [[NSString alloc] initWithData:jsonData encoding:NSUTF8StringEncoding];
    if (!json.length) return;

    if (json.length > 0x1FFF && json.length - 0x2000 != 0) {
        json = [[json substringToIndex:json.length - 0x2000] stringByAppendingString:@"..."];
    }

    NSString *dir = @"/var/mobile/Documents/AntForestPort";
    [[NSFileManager defaultManager] createDirectoryAtPath:dir
                              withIntermediateDirectories:YES attributes:nil error:NULL];
    NSString *path = [dir stringByAppendingPathComponent:
                      [NSString stringWithFormat:@"afp_net_%@.log", [self today]]];

    NSDateFormatter *fmt = [[NSDateFormatter alloc] init];
    fmt.locale = [NSLocale localeWithLocaleIdentifier:@"en_US_POSIX"];
    fmt.dateFormat = @"yyyy-MM-dd HH:mm:ss";
    NSString *stamp = [fmt stringFromDate:[NSDate date]];
    NSString *line = [NSString stringWithFormat:@"[%@][%s] %@\n", stamp,
                      tag.length ? tag.UTF8String : "unknown", json];

    NSFileHandle *fh = [NSFileHandle fileHandleForWritingAtPath:path];
    if (!fh) {
        [[NSFileManager defaultManager] createFileAtPath:path contents:nil attributes:nil];
        fh = [NSFileHandle fileHandleForWritingAtPath:path];
    }
    if (!fh) return;
    @try {
        [fh seekToEndOfFile];
        [fh writeData:[line dataUsingEncoding:NSUTF8StringEncoding]];
        [fh closeFile];
    } @catch (NSException *e) {}
}

- (void)closeTopH5ContainerIfNeeded {
    // 证据：closeTopH5ContainerIfNeeded @ 0xebe68 -> 0.8s 后 block（0xebf5c）：
    //   取 topViewController，沿 presentingViewController 向上最多 4 层，逐层 dismissViewControllerAnimated:NO，
    //   最后 recordStage。开关是 enableCloseH5AfterTask。
    if (!self.enableCloseH5AfterTask) return;
    __weak typeof(self) weakSelf = self;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.8 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        typeof(self) self_ = weakSelf;
        if (!self_) return;
        UIViewController *top = [self_ afv4_topViewController];
        if (!top) return;
        NSInteger guard = 0;
        while (guard < 4) {
            UIViewController *presenter = top.presentingViewController;
            if (!presenter) break;
            [top dismissViewControllerAnimated:NO completion:nil];
            top = presenter;
            guard++;
        }
        [[AntForestManager sharedInstance] recordStage:@"v4 插件 · 已收起任务页面"];
    });
}

- (UIViewController *)afv4_topViewController {
    UIWindow *window = nil;
    for (UIWindow *w in [UIApplication sharedApplication].windows) {
        if (w.isKeyWindow) { window = w; break; }
    }
    UIViewController *vc = window.rootViewController;
    while (vc.presentedViewController) vc = vc.presentedViewController;
    return vc;
}

// 3.5.3：dispatchResponse 曾对每个回包做 12 次**全树递归**查找（afv4_findValue:inObject:depth:），
// 而 -[AntForestManager handleFarmResponse:] 会在森林/庄园的每个大回包上调用它；
// 几 MB 的首页回包 × 12 遍足以把主线程卡住 3–4 秒（真机现象：支付宝前台卡死后自行恢复）。
// 这里改成一次有界 BFS（深度 ≤4、节点上限 4000、数组每层最多看 40 个元素），
// 语义等价于「浅层探测场景键」，代价是一次 O(4000) 遍历。
static NSInteger const kAFV4SceneScanBudget = 4000;

- (NSSet<NSString *> *)afv4_sceneKeysInResponse:(id)response {
    // 3.5.9：只认顶层键（回包根字典 + resData 字典 + data 字典）。
    // 以前按深度 ≤4 的全树 BFS，会把 charity 回包里深层的 awardInfo / donation 也翻出来，
    // 于是 getCharityAccount 的回包被误判成 minerFinish（真机日志已复现），进而调用错 handler。
    // 二进制的 find:in: 只做一层键查找，这里按同一口径收紧，O(顶层键数)。
    static NSArray<NSString *> *sceneKeys = nil;
    static NSSet<NSString *> *sceneKeySet = nil;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        sceneKeys = @[@"charityRecords", @"activityInfos", @"activityInfo", @"batchInfo",
                      @"donation", @"parcelMap", @"taskDetailList", @"rewardAmount",
                      @"minerInfo", @"awardInfo", @"supportAgriInfo", @"drawAsset", @"drawResultList"];
        sceneKeySet = [NSSet setWithArray:sceneKeys];
    });
    NSMutableSet<NSString *> *found = [NSMutableSet set];
    if (![response isKindOfClass:[NSDictionary class]]) return found;

    void (^collect)(NSDictionary *) = ^(NSDictionary *dict) {
        if (![dict isKindOfClass:[NSDictionary class]]) return;
        for (NSString *k in dict) {
            if ([sceneKeySet containsObject:k]) [found addObject:k];
        }
    };
    collect((NSDictionary *)response);
    id resData = ((NSDictionary *)response)[@"resData"];
    if ([resData isKindOfClass:[NSDictionary class]]) {
        collect((NSDictionary *)resData);
        id data = ((NSDictionary *)resData)[@"data"];
        if ([data isKindOfClass:[NSDictionary class]]) collect((NSDictionary *)data);
    }
    id topData = ((NSDictionary *)response)[@"data"];
    if ([topData isKindOfClass:[NSDictionary class]]) collect((NSDictionary *)topData);
    return found;
}

- (void)dispatchResponse:(id)response {
    // 证据：-[AFV4Modules dispatchResponse:] @ 0xecac8
    //   1) 非 NSDictionary 直接返回；
    //   2) captureResponse:tag:（tag = _sLastOp，空则 "unknown"）；
    //   3) 依次探测响应里的场景字段，命中即进入对应 handle*Response:；
    //   4) 都不命中时按 _sLastOp 是否含 youthprivilege/membertangram 再分流
    //      （checkIn / multiDrawsLottery / queryLotteryIndex）。
    //
    //   v4.0.12 的 handle*Response: 共 11 个（charityAccount / activityInfo / soldByProjectInfo /
    //   donation / parcelListQuery / parcelQuery / minerIndex / minerFinish / youthCheckIn /
    //   youthDraw / youthLotteryIndex）——均已按证据移植到本文件同名方法，这里按 scene 分派。
    if (![response isKindOfClass:[NSDictionary class]]) return;

    // 抓包落盘与缓存（enableNetCapture 时由 captureResponse: 写 afp_net_日期.log）。
    [self captureResponse:response tag:sLastOp];

    NSDictionary *dict = (NSDictionary *)response;
    NSDictionary *resData = [self afv4_resDataOf:dict];
    NSString *scene = nil;

    // 场景字段名由 tools/cfstring_scan.py 从 __DATA_CONST 的 CFString 记录解出；
    // 顺序按二进制 dispatchResponse:（0xecac8）的 find:in: 判定顺序：先认回包自带的真实场景键，
    // 再退回 _sLastOp（做面包/厨房/助农发送/包裹领奖/青春这类没有专属键的 RPC）。
    //   0x14fcc8=charityRecords 0x14fda8=activityInfos 0x150008/0x150028=activityInfo+batchInfo
    //   0x150bc8=donation|parcelMap 0x150348=taskDetailList 0x150248=rewardAmount
    //   0x150688=minerInfo    0x1507e8=awardInfo
    // 判定顺序严格按二进制 dispatchResponse:（0xecac8）：先认回包自带的 8 个真实场景键，
    // 都不命中时才按 _sLastOp 处理 youthprivilege/membertangram 三段；
    // 之后是本仓库补齐的扩展分支（supportAgri / 做面包 / 厨房 / 包裹领奖 / 包裹余额），
    // 二进制里这些 handler 没有代码 caller（经 ig5_xrefs 核实），属于我方补的接线，见文档 §47。
    NSSet<NSString *> *sceneKeys = [self afv4_sceneKeysInResponse:dict];
    if ([sceneKeys containsObject:@"charityRecords"]) scene = @"charity";
    else if ([sceneKeys containsObject:@"activityInfos"]) scene = @"activityInfo";
    else if ([sceneKeys containsObject:@"activityInfo"] && [sceneKeys containsObject:@"batchInfo"]) scene = @"soldby";
    else if ([sceneKeys containsObject:@"donation"]) scene = @"donation";
    else if ([sceneKeys containsObject:@"parcelMap"]) scene = @"donation";
    else if ([sceneKeys containsObject:@"taskDetailList"]) scene = @"parcelList";
    else if ([sceneKeys containsObject:@"rewardAmount"]) scene = @"parcelQuery";
    else if ([sceneKeys containsObject:@"minerInfo"]) scene = @"minerIndex";
    else if ([sceneKeys containsObject:@"awardInfo"]) scene = @"minerFinish";
    else if ([sLastOp containsString:@"youthprivilege"] || [sLastOp containsString:@"membertangram"]) {
        if ([sLastOp containsString:@"checkIn"]) scene = @"youthCheckIn";
        else if ([sLastOp containsString:@"multiDrawsLottery"]) scene = @"youthDraw";
        else if ([sLastOp containsString:@"queryLotteryIndex"]) scene = @"youthIndex";
    } else if ([sceneKeys containsObject:@"supportAgriInfo"]) scene = @"supportAgri";
    else if ([sceneKeys containsObject:@"drawAsset"] || [sceneKeys containsObject:@"drawResultList"]) scene = @"supportAgriDraw";
    else if ([sLastOp containsString:@"enterDrawActivityantorchard"] ||
             [sLastOp containsString:@"batchDrawantorchard"] ||
             [sLastOp containsString:@"drawantorchard"]) scene = @"supportAgriDraw";
    else if ([sLastOp containsString:@"orchardLazyIndex"] ||
             [sLastOp containsString:@"claimSupportAgriReward"]) scene = @"supportAgri";
    else if ([sLastOp containsString:@"antfarm.makeSnack"]) scene = @"snack";
    else if ([sLastOp containsString:@"antfarm.enterKitchen"]) scene = @"kitchen";
    else if ([sLastOp containsString:@"receiveAllRewards"]) scene = @"parcelReceive";
    else if ([sLastOp containsString:@"queryPointAccount"]) scene = @"parcelBalance";
    else if (resData[@"snackMachineInfo"] || resData[@"foodStock"]) scene = @"kitchen";

    // 3.5.3：不再为每个 unknown 回包写一条日志（日志面板/磁盘写入也是主线程开销；
    // 真机日志里 5 秒内出现 5 条 scene=unknown op=unknown 纯属噪声）。
    // 3.5.9：同一 (scene, op) 2 秒内只记一条。真机上同一 RPC 会连发多条回包
    // （H5 重试/分片），此前每条都写日志，既刷屏又增加主线程开销。
    static NSTimeInterval sLastClassifyLogAt = 0;
    static NSString *sLastClassifyLogKey = nil;
    NSString *classifyKey = [NSString stringWithFormat:@"%@|%@", scene ?: @"unknown", sLastOp ?: @"unknown"];
    NSTimeInterval classifyNow = [[NSDate date] timeIntervalSince1970];
    if (![sLastClassifyLogKey isEqualToString:classifyKey] || classifyNow - sLastClassifyLogAt >= 2.0) {
        sLastClassifyLogKey = [classifyKey copy];
        sLastClassifyLogAt = classifyNow;
        [[AntForestManager sharedInstance] recordStage:[NSString stringWithFormat:
            @"v4 插件 · 响应归类 scene=%@ op=%@", scene ?: @"unknown", sLastOp ?: @"unknown"]];
    }

    // 分派**不**做开关判断：二进制 dispatchResponse: 里没有任何 enable* getter（反编译已确认），
    // 各场景入口（run*）已在发起点做开关门控；这里再加门控会让「开关关闭后到达的迟到回包」被丢弃，
    // 与 4.0.12 行为不一致。
    if ([scene isEqualToString:@"charity"]) {
        [self handleCharityAccountResponse:response];
    } else if ([scene isEqualToString:@"activityInfo"]) {
        [self handleActivityInfoResponse:response];
    } else if ([scene isEqualToString:@"soldby"]) {
        [self handleSoldByProjectInfoResponse:response];
    } else if ([scene isEqualToString:@"donation"]) {
        [self handleDonationResponse:response];
    } else if ([scene isEqualToString:@"parcelList"]) {
        [self handleParcelListQueryResponse:response];
    } else if ([scene isEqualToString:@"parcelQuery"]) {
        [self handleParcelQueryResponse:response];
    } else if ([scene isEqualToString:@"minerIndex"]) {
        [self handleMinerIndexResponse:response];
    } else if ([scene isEqualToString:@"minerFinish"]) {
        [self handleMinerFinishResponse:response];
    } else if ([scene isEqualToString:@"youthCheckIn"]) {
        [self handleYouthCheckInResponse:response];
    } else if ([scene isEqualToString:@"youthIndex"]) {
        [self handleYouthLotteryIndexResponse:response];
    } else if ([scene isEqualToString:@"youthDraw"]) {
        [self handleYouthDrawResponse:response];
    } else if ([scene isEqualToString:@"supportAgri"]) {
        [self handleSupportAgriIndexResponse:response];
    } else if ([scene isEqualToString:@"supportAgriDraw"]) {
        [self handleSupportAgriDrawResponse:response];
    } else if ([scene isEqualToString:@"snack"]) {
        [self handleMakeSnackResponse:response];
    } else if ([scene isEqualToString:@"kitchen"]) {
        [self handleKitchenEnterResponse:response];
    } else if ([scene isEqualToString:@"parcelReceive"]) {
        [self handleParcelReceiveResponse:response];
    } else if ([scene isEqualToString:@"parcelBalance"]) {
        [self handleParcelBalanceResponse:response];
    }
    // 说明：所有场景入口（run*IfPossible）与 handle*Response: 均已落在此文件；
    // 剩余证据缺口见 rebuild/V4012-MERGE.md（如 autoOpenTaskPages 真实调用点、ocean 失败分支逐行核对）。
}

#pragma mark - 包裹游历（证据：runParcelJourneyIfPossible @ 0xe7b30 起）

static NSString *const kAFV4ParcelFallbackUrl = @"https://render.alipay.com/p/yuyan/180020010001291350/index.html";
// 证据：CFString 对象 0x14fb88（ASCII），被 0xe8218（listQuery）与 0xe8aec（applet trigger）
// 作为 stringWithFormat 的 %@ 实参压栈 —— taskCenInfo 是固定 token，不是任务字段。
static NSString *const kAFV4ParcelTaskCenInfo = @"MZVPQ0DScvD6NjaPJzk8iE31OtnKddQY";

- (id)afv4_parcelBridge {
    AntForestManager *m = [AntForestManager sharedInstance];
    id bridge = m.rewardTaskBridge ?: m.jsBridge ?: m.farmBridge;
    return bridge;
}

- (void)runParcelJourneyIfPossible {
    // 证据：-[AFV4Modules runParcelJourneyIfPossible] @ 0xe7b30（936B）
    //   1) enableParcelJourney 为假 → 返回；
    //   2) bridge = rewardTaskBridge ?: jsBridge ?: farmBridge；无 bridge → 返回；
    //   3) parcelJourneyDoneDate 等于 today → 返回；
    //   4) 节流：_sLastOpAt <= 0 或 now - _sLastOpAt >= 30 才发送；
    //      url = effectiveUrlForBridge(bridge) ?: 180020010001291350/index.html；
    //      flushOp("…parcelMap.queryTaskRewards", [{}], bridge, url, "v4pqtask")。
    if (!self.enableParcelJourney) return;
    AntForestManager *manager = [AntForestManager sharedInstance];
    id bridge = [self afv4_parcelBridge];
    if (!bridge) return;
    if ([[NSUserDefaults standardUserDefaults] stringForKey:@"parcelJourneyDoneDate"] &&
        [[self today] isEqualToString:[[NSUserDefaults standardUserDefaults] stringForKey:@"parcelJourneyDoneDate"]]) {
        return;
    }
    NSTimeInterval now = [[NSDate date] timeIntervalSince1970];
    if (sLastOpAt > 0 && now - sLastOpAt < 30) return;
    NSString *url = [manager effectiveUrlForBridge:bridge];
    if (!url.length) url = kAFV4ParcelFallbackUrl;
    [self flushOp:@"alipay.mobile.logisticsinteraction.game.parcelMap.queryTaskRewards"
       requestData:@"[{}]"
            bridge:bridge
               url:url
               tag:@"v4pqtask"];
    [manager recordStage:@"包裹游历📦：查询待领裹力橙（queryTaskRewards）"];
}

- (void)handleParcelQueryResponse:(id)response {
    // 证据：-[AFV4Modules handleParcelQueryResponse:] @ 0xe7ed8（1032B）
    //   data = find("data")；rewardAmount = int(data.rewardAmount)；
    //   rewardAmount < 1 → flushOp("alipay.promoprod.task.listQuery",
    //        [{"consultAccessFlag":true,"taskCenInfo":"%@"}], tag "v4plist")；
    //   否则 → flushOp("…parcelMap.receiveAllRewards", [{}], tag "v4prcv")。
    AntForestManager *manager = [AntForestManager sharedInstance];
    id data = [self afv4_findValue:@"data" inObject:response depth:0];
    NSInteger rewardAmount = 0;
    if ([data isKindOfClass:[NSDictionary class]]) {
        rewardAmount = AFV4IntOf(((NSDictionary *)data)[@"rewardAmount"]);
    }
    id bridge = [self afv4_parcelBridge];
    if (!bridge) return;
    NSString *url = [manager effectiveUrlForBridge:bridge];
    if (!url.length) url = kAFV4ParcelFallbackUrl;
    if (rewardAmount < 1) {
        // 二进制在 0xe8218 把固定 token 作为 %@ 实参传入（不是任务字段，也不是空串）。
        NSString *request = [NSString stringWithFormat:
            @"[{\"consultAccessFlag\":true,\"taskCenInfo\":\"%@\"}]", kAFV4ParcelTaskCenInfo];
        [self flushOp:@"alipay.promoprod.task.listQuery"
           requestData:request
                bridge:bridge
                   url:url
                   tag:@"v4plist"];
        [manager recordStage:@"包裹游历📦：无待领，查询攒芝麻粒任务（listQuery）"];
    } else {
        [self flushOp:@"alipay.mobile.logisticsinteraction.game.parcelMap.receiveAllRewards"
           requestData:@"[{}]"
                bridge:bridge
                   url:url
                   tag:@"v4prcv"];
        [manager recordStage:[NSString stringWithFormat:
            @"包裹游历📦：待领 %ld 个，一键领取（receiveAllRewards）", (long)rewardAmount]];
    }
}

- (void)handleParcelListQueryResponse:(id)response {
    // 证据：-[AFV4Modules handleParcelListQueryResponse:] @ 0xe82e0（3032B）
    //   tasks = find("taskDetailList")；非数组或空 → markDone(parcelJourneyDoneDate)
    //     + "攒芝麻粒无可做任务，今日完成"；
    //   否则遍历最多 8 条：taskId = task["taskId"] ?: task["appletId"]；
    //     periodTotalCompleteNum >= 1 且 periodCurrentCompleteNum >= periodTotalCompleteNum；
    //     sendCampTriggerType == "USER_TRIGGER"；taskExtProps[TASK_MORPHO_DETAIL] 含 "immediateClaim:true"；
    //     通过后按 (index+1)*0.9s 发 flushOp("alipay.promoprod.applet.trigger",
    //        [{"appletId":"%@","retryFlag":"true","stageCode":"send","taskCenInfo":"%@"}], tag "v4psend")；
    //   一条都没发 → markDone + "无直塞型任务，今日完成"。
    AntForestManager *manager = [AntForestManager sharedInstance];
    id tasks = [self afv4_findValue:@"taskDetailList" inObject:response depth:0];
    if (![tasks isKindOfClass:[NSArray class]] || [(NSArray *)tasks count] == 0) {
        [[NSUserDefaults standardUserDefaults] setObject:[self today] forKey:@"parcelJourneyDoneDate"];
        [manager recordStage:@"包裹游历📦：攒芝麻粒无可做任务，今日完成"];
        return;
    }
    id bridge = [self afv4_parcelBridge];
    if (!bridge) return;
    NSString *url = [manager effectiveUrlForBridge:bridge];
    if (!url.length) url = kAFV4ParcelFallbackUrl;

    NSArray *list = (NSArray *)tasks;
    NSInteger sent = 0;
    for (id item in list) {
        if (sent >= 8) break;
        if (![item isKindOfClass:[NSDictionary class]]) continue;
        NSDictionary *task = (NSDictionary *)item;
        NSString *taskId = AFV4StringOf(task[@"taskId"]) ?: AFV4StringOf(task[@"appletId"]);
        if (!taskId.length) continue;
        NSInteger current = AFV4IntOf(task[@"periodCurrentCompleteNum"]);
        NSInteger total = AFV4IntOf(task[@"periodTotalCompleteNum"]);
        if (total < 1 || current < total) continue;
        NSString *triggerType = AFV4StringOf(task[@"sendCampTriggerType"]);
        if (![triggerType isEqualToString:@"USER_TRIGGER"]) continue;
        id extProps = task[@"taskExtProps"];
        if (![extProps isKindOfClass:[NSDictionary class]]) continue;
        id detail = ((NSDictionary *)extProps)[@"TASK_MORPHO_DETAIL"];
        NSString *detailStr = AFV4StringOf(detail) ?: @"";
        // 证据：0xe8ab4 的字面量是 "immediateClaim":true（键两侧带引号）。
        if (![detailStr containsString:@"\"immediateClaim\":true"]) continue;

        // 二进制字面量（0x150488）：[{"appletId":"%@","retryFlag":"true","stageCode":"send","taskCenInfo":"%@"}]
        // 两个 %@ 分别是 taskId 与固定 token（0xe8aec 压栈），不是 taskExtProps。
        NSString *request = [NSString stringWithFormat:
            @"[{\"appletId\":\"%@\",\"retryFlag\":\"true\",\"stageCode\":\"send\",\"taskCenInfo\":\"%@\"}]",
            taskId, kAFV4ParcelTaskCenInfo];
        sent += 1;
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(sent * 0.9 * NSEC_PER_SEC)),
                       dispatch_get_main_queue(), ^{
            [self flushOp:@"alipay.promoprod.applet.trigger"
               requestData:request
                    bridge:bridge
                       url:url
                       tag:@"v4psend"];
            [manager recordStage:[NSString stringWithFormat:@"包裹游历📦：攒芝麻粒发奖（%@）", taskId]];
        });
    }
    if (sent == 0) {
        [[NSUserDefaults standardUserDefaults] setObject:[self today] forKey:@"parcelJourneyDoneDate"];
        [manager recordStage:@"包裹游历📦：无直塞型任务，今日完成"];
    }
}

- (void)handleParcelReceiveResponse:(id)response {
    // 证据：-[AFV4Modules handleParcelReceiveResponse:] @ 0xe90a4（1216B）
    //   success = bool(find("success"))；errorCode = find("errorCode")；
    //   若 !success 且 errorCode != "S200" → "一键领取未成功 code=%@"；否则 "一键领取成功"；
    //   然后 flushOp("alipay.mobile.logisticsinteraction.account.queryPointAccount", [{}], tag "v4pbal")，
    //   最后 markDone(parcelJourneyDoneDate)。
    AntForestManager *manager = [AntForestManager sharedInstance];
    BOOL success = [([self afv4_findValue:@"success" inObject:response depth:0] ?: @NO) boolValue];
    NSString *errorCode = AFV4StringOf([self afv4_findValue:@"errorCode" inObject:response depth:0]) ?: @"";
    if (!success && ![errorCode isEqualToString:@"S200"]) {
        [manager recordStage:[NSString stringWithFormat:@"包裹游历📦：一键领取未成功 code=%@", errorCode]];
    } else {
        [manager recordStage:@"包裹游历📦：一键领取成功"];
    }
    id bridge = [self afv4_parcelBridge];
    if (bridge) {
        NSString *url = [manager effectiveUrlForBridge:bridge];
        if (!url.length) url = kAFV4ParcelFallbackUrl;
        [self flushOp:@"alipay.mobile.logisticsinteraction.account.queryPointAccount"
           requestData:@"[{}]"
                bridge:bridge
                   url:url
                   tag:@"v4pbal"];
    }
    [[NSUserDefaults standardUserDefaults] setObject:[self today] forKey:@"parcelJourneyDoneDate"];
}

- (void)handleParcelBalanceResponse:(id)response {
    // 证据：-[AFV4Modules handleParcelBalanceResponse:] @ 0xe9564（620B）
    //   data = find("data")；balance = data["balance"] 格式化；非空则 "裹力橙余额 %@"。
    AntForestManager *manager = [AntForestManager sharedInstance];
    id data = [self afv4_findValue:@"data" inObject:response depth:0];
    NSString *balance = @"";
    if ([data isKindOfClass:[NSDictionary class]]) {
        id b = ((NSDictionary *)data)[@"balance"];
        if (b) balance = [NSString stringWithFormat:@"%@", b];
    }
    if (balance.length) {
        [manager recordStage:[NSString stringWithFormat:@"包裹游历📦：裹力橙余额 %@", balance]];
    }
}

#pragma mark - 青春特权（证据：runYouthIfPossible @ 0xeaa00 起）

static NSString *const kAFV4YouthFallbackUrl =
    @"https://render.alipay.com/p/yuyan/180020010001247580/home.html";

- (id)afv4_youthBridge {
    AntForestManager *m = [AntForestManager sharedInstance];
    return m.rewardTaskBridge ?: m.jsBridge ?: m.farmBridge;
}

- (NSString *)afv4_youthUrlForBridge:(id)bridge manager:(AntForestManager *)manager {
    NSString *url = [manager effectiveUrlForBridge:bridge];
    return url.length ? url : kAFV4YouthFallbackUrl;
}

- (void)runYouthIfPossible {
    // 证据：-[AFV4Modules runYouthIfPossible] @ 0xeaa00（940B）
    //   enableYouthPrivilege → bridge = rewardTaskBridge ?: jsBridge ?: farmBridge →
    //   youthDoneDate == today 则返回 → 30s 节流（_sLastOpAt）→
    //   url = effectiveUrlForBridge(bridge) ?: https://render.alipay.com/p/yuyan/180020010001247580/home.html →
    //   flushOp("com.alipay.mobileopl.youthprivilege.rpc.mgw.checkIn",
    //           [{"source":"searchxsth"}], bridge, url, "v4youthin")；
    //   stage「青春特权🎓：签到青春豆（checkIn）」（ustring 0x13ba3a）。
    if (!self.enableYouthPrivilege) return;
    AntForestManager *manager = [AntForestManager sharedInstance];
    id bridge = [self afv4_youthBridge];
    if (!bridge) return;
    if ([[NSUserDefaults standardUserDefaults] stringForKey:@"youthDoneDate"] &&
        [[self today] isEqualToString:[[NSUserDefaults standardUserDefaults] stringForKey:@"youthDoneDate"]]) {
        return;
    }
    NSTimeInterval now = [[NSDate date] timeIntervalSince1970];
    if (sLastOpAt > 0 && now - sLastOpAt < 30) return;
    NSString *url = [self afv4_youthUrlForBridge:bridge manager:manager];
    [self flushOp:@"com.alipay.mobileopl.youthprivilege.rpc.mgw.checkIn"
       requestData:@"[{\"source\":\"searchxsth\"}]"
            bridge:bridge
               url:url
               tag:@"v4youthin"];
    [manager recordStage:@"青春特权🎓：签到青春豆（checkIn）"];
}

- (void)handleYouthCheckInResponse:(id)response {
    // 证据：-[AFV4Modules handleYouthCheckInResponse:] @ 0xeadac（1220B）
    //   success = bool(find("success"))；rc = string(find("resultCode"))；
    //   !success 或 rc != "SUCCESS" → 「签到未通过（rc=%@）」（ustring 0x13ba7e），
    //   否则「签到成功」（ustring 0x13ba66）；
    //   随后发 "alipay.membertangram.biz.rpc.student.queryLotteryIndex"
    //        [{"sceneCode":"STUDENT_MONEY_CHECK_IN"}]，tag "v4youthidx"；
    //   stage「青春特权🎓：查询十连抽首页（queryLotteryIndex）」（ustring 0x13baa6）。
    AntForestManager *manager = [AntForestManager sharedInstance];
    BOOL success = [([self afv4_findValue:@"success" inObject:response depth:0] ?: @NO) boolValue];
    NSString *rc = AFV4StringOf([self afv4_findValue:@"resultCode" inObject:response depth:0]) ?: @"";
    if (!success || ![rc isEqualToString:@"SUCCESS"]) {
        [manager recordStage:[NSString stringWithFormat:@"青春特权🎓：签到未通过（rc=%@）", rc]];
    } else {
        [manager recordStage:@"青春特权🎓：签到成功"];
    }
    id bridge = [self afv4_youthBridge];
    if (!bridge) return;
    NSString *url = [self afv4_youthUrlForBridge:bridge manager:manager];
    [self flushOp:@"alipay.membertangram.biz.rpc.student.queryLotteryIndex"
       requestData:@"[{\"sceneCode\":\"STUDENT_MONEY_CHECK_IN\"}]"
            bridge:bridge
               url:url
               tag:@"v4youthidx"];
    [manager recordStage:@"青春特权🎓：查询十连抽首页（queryLotteryIndex）"];
}

- (void)handleYouthLotteryIndexResponse:(id)response {
    // 证据：-[AFV4Modules handleYouthLotteryIndexResponse:] @ 0xeb270（916B）
    //   bridge 选择同上；url 同上；request 用 UIDevice.systemVersion 填
    //   [{"sceneCode":"STUDENT_MONEY_CHECK_IN","systemVersion":"%@"}]；
    //   flushOp("alipay.membertangram.biz.rpc.student.multiDrawsLottery", …, "v4youthdraw")；
    //   stage「青春特权🎓：青春豆十连抽（multiDrawsLottery）」（ustring 0x13baea）。
    AntForestManager *manager = [AntForestManager sharedInstance];
    id bridge = [self afv4_youthBridge];
    if (!bridge) return;
    NSString *url = [self afv4_youthUrlForBridge:bridge manager:manager];
    NSString *version = [[UIDevice currentDevice] systemVersion] ?: @"";
    NSString *request = [NSString stringWithFormat:
        @"[{\"sceneCode\":\"STUDENT_MONEY_CHECK_IN\",\"systemVersion\":\"%@\"}]", version];
    [self flushOp:@"alipay.membertangram.biz.rpc.student.multiDrawsLottery"
       requestData:request
            bridge:bridge
               url:url
               tag:@"v4youthdraw"];
    [manager recordStage:@"青春特权🎓：青春豆十连抽（multiDrawsLottery）"];
}

- (void)handleYouthDrawResponse:(id)response {
    // 证据：-[AFV4Modules handleYouthDrawResponse:] @ 0xeb604（736B）
    //   success / rc（find("resultCode")）判定同 checkIn；stage「青春特权🎓：十连抽%@（rc=%@）」（ustring 0x13bb2c）；
    //   最后 markDone("youthDoneDate")。
    AntForestManager *manager = [AntForestManager sharedInstance];
    BOOL success = [([self afv4_findValue:@"success" inObject:response depth:0] ?: @NO) boolValue];
    NSString *rc = AFV4StringOf([self afv4_findValue:@"resultCode" inObject:response depth:0]) ?: @"";
    NSString *result = (success && [rc isEqualToString:@"SUCCESS"]) ? @"成功" : @"未通过";
    [manager recordStage:[NSString stringWithFormat:@"青春特权🎓：十连抽%@（rc=%@）", result, rc]];
    [[NSUserDefaults standardUserDefaults] setObject:[self today] forKey:@"youthDoneDate"];
}

#pragma mark - 后台全场景 / 自动开任务页 / 委派回查（证据：runAllScenesBackground @ 0x5d3c0、
//          afpAutoOpenTaskPages @ 0x5e6b4、repollAfterDelegation: @ 0xeb8e4）

- (void)runAllScenesBackground {
    // 证据：-[AntForestManager runAllScenesBackground] @ 0x5d3c0（3320B / 341 行）
    //   enableBackgroundAllScenes → bridge 依次取 rewardTask ?: js ?: farm ?: ocean ?: monopoly ?: aiFish ?: lottery；
    //   无 bridge → 打「后台场景：无可用 Bridge」；120s 节流（静态 sLastAllScenesBg）；
    //   12 个场景块按 1.5s 间隔派发（0..11 × 1.5s），最后 stage「后台场景：已排期 %ld 个」。
    // 本实现：复用 v4 场景入口 + Manager 既有刷新方法，按 1.5s 错峰触发。
    AntForestManager *manager = [AntForestManager sharedInstance];
    if (!manager.enableBackgroundAllScenes) return;
    // 证据：-[AFV4Modules beginRound] @ 0xe5478 清 forestRestricted/_sLastOp/_sLastOpAt；
    // 真实 caller 未静态定位，按「每轮后台场景开始」语义放在这里。
    [self beginRound];
    id bridge = manager.rewardTaskBridge ?: manager.jsBridge ?: manager.farmBridge
        ?: manager.oceanBridge ?: manager.monopolyBridge ?: manager.aiFishBridge ?: manager.lotteryBridge;
    if (!bridge) {
        [manager recordStage:@"后台场景：无可用 Bridge"];
        return;
    }
    static NSTimeInterval sLastAllScenesBg = 0;
    NSTimeInterval now = [[NSDate date] timeIntervalSince1970];
    if (sLastAllScenesBg > 0 && now - sLastAllScenesBg < 120) return;
    sLastAllScenesBg = now;

    // v4.0.12 的 12 个块顺序（block_invoke 1..6 / 7..10 / 11 / 12 实测）：
    //   0 queryVitalityTaskListWithForce:、1 queryFarmTaskListWithForce:、2 queryOceanTaskListWithForce:、
    //   3 queryAIFishTaskListWithForce:、4 queryMonopolyTaskListWithForce:、5 queryLotteryTaskListWithForce:、
    //   6 runEggDonationIfPossible、7 runParcelJourneyIfPossible、8 runMinerTrialIfPossible、
    //   9 runYouthIfPossible、10 runSupportAgriIfPossible、11 runMakeSnackIfPossible。
    NSArray<void (^)(void)> *scenes = @[
        ^{ [manager queryVitalityTaskListWithForce:YES]; },
        ^{ [manager queryFarmTaskListWithForce:YES]; },
        ^{ [manager queryOceanTaskListWithForce:YES]; },
        ^{ [manager queryAIFishTaskListWithForce:YES]; },
        ^{ [manager queryMonopolyTaskListWithForce:YES]; },
        ^{ [manager queryLotteryTaskListWithForce:YES]; },
        ^{ [self runEggDonationIfPossible]; },
        ^{ [self runParcelJourneyIfPossible]; },
        ^{ [self runMinerTrialIfPossible]; },
        ^{ [self runYouthIfPossible]; },
        ^{ [self runSupportAgriIfPossible]; },
        ^{ [self runMakeSnackIfPossible]; },
        // 3.6.2：第 13 个场景接模块移植层（蚂蚁新村）。v4.0.12 原始只有 12 个块，
        // 这一块是本项目新增的扩展位，走 AFStallModule 自己的开关与冷却。
        ^{ [[AFStallModule shared] runAutoFlowsIfNeeded]; },
    ];
    for (NSUInteger i = 0; i < scenes.count; i++) {
        void (^scene)(void) = scenes[i];
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(i * 1.5 * NSEC_PER_SEC)),
                       dispatch_get_main_queue(), ^{ scene(); });
    }
    [manager recordStage:[NSString stringWithFormat:@"后台总控🔁 依次执行 %lu 个任务场景（间隔 1.5s）", (unsigned long)scenes.count]];
}

- (void)afpAutoOpenTaskPages {
    // 证据：-[AntForestManager afpAutoOpenTaskPages] @ 0x5e6b4（1188B / 107 行）
    //   enableAutoOpenTaskPages → jsBridge 非空 → 300s 节流（静态 sLastAutoOpen）→
    //   取 jsBridge.contentView.webView；无 evaluateJavaScript:completionHandler: → 只打日志；
    //   否则注入 JS：pushWindow(farm game url) → 9000ms popWindow → 12000ms pushWindow(h5 index)
    //   → 21000ms popWindow → 返回 "scheduled"。
    //   farm url = effectiveUrlForSceneCode(0x1429a8) ?: https://render.alipay.com/p/yuyan/180020010001263018/game.html?caprMode=sync
    //   第二个 url = effectiveUrlForSceneCode(0x144be8) ?: https://66666674.h5app.alipay.com/www/index.html
    AntForestManager *manager = [AntForestManager sharedInstance];
    if (!manager.enableAutoOpenTaskPages) return;
    id bridge = manager.jsBridge;
    if (!bridge) return;
    static NSTimeInterval sLastAutoOpen = 0;
    NSTimeInterval now = [[NSDate date] timeIntervalSince1970];
    if (sLastAutoOpen > 0 && now - sLastAutoOpen < 300) return;
    sLastAutoOpen = now;
    id contentView = [bridge respondsToSelector:@selector(contentView)] ? [bridge contentView] : nil;
    id webView = [contentView respondsToSelector:@selector(webView)] ? [contentView webView] : nil;
    if (!webView || ![webView respondsToSelector:@selector(evaluateJavaScript:completionHandler:)]) {
        [manager recordStage:@"任务页：当前取不到可用 WebView，跳过自动开页（不影响其他任务）"];
        return;
    }
    NSString *farmUrl = [self afv4_sceneUrlForSceneCode:@"FARM" bridge:bridge] ?: @"";
    if (!farmUrl.length) farmUrl = @"https://render.alipay.com/p/yuyan/180020010001263018/game.html?caprMode=sync";
    NSString *taskUrl = [self afv4_sceneUrlForSceneCode:@"TASK_PAGE" bridge:bridge] ?: @"";
    if (!taskUrl.length) taskUrl = @"https://66666674.h5app.alipay.com/www/index.html";
    NSString *js = [NSString stringWithFormat:
        @"(function(){try{var B=window.AlipayJSBridge;if(!B||!B.call)return 'noBridge';"
         "function P(u){try{B.call('pushWindow',{url:u});}catch(e){}}"
         "function O(){try{B.call('popWindow');}catch(e){}}"
         "P('%@');setTimeout(O,9000);setTimeout(function(){P('%@');},12000);"
         "setTimeout(O,21000);return 'scheduled';}catch(e){return 'err';}})()",
        farmUrl, taskUrl];
    // 二进制 0x144de8：进入开页序列时先打这一行（不是回调里才打）。
    [manager recordStage:@"自动开页：依次打开 农场→庄园 加载任务（9s/12s 后自动返回）"];
    [webView evaluateJavaScript:js completionHandler:^(id result, NSError *error) {
        if (error) {
            [manager recordStage:[NSString stringWithFormat:@"v4 插件 · 自动开页失败：%@", error.localizedDescription]];
        }
    }];
}

- (void)repollAfterDelegation:(NSString *)operation {
    // 证据：-[AFV4Modules repollAfterDelegation:] @ 0xeb8e4（636B）+ block_invoke @ 0xebb60（528B）
    //   enableDelegatedRepoll → farmBridge 非空 → 1..3 轮，每轮 i*1.5s：
    //   url = effectiveUrlForSceneCode("ORCHARD") ?: effectiveUrlForBridge；
    //   request = [{"plantHiddenMMC":"false","requestType":"NORMAL","sceneCode":"ORCHARD",
    //              "source":"ch_appcenter__chsub_9patch","version":"0.1.2411251623.29"}]；
    //   flushOp("com.alipay.antfarm.orchardListTask", …, tag "v4poll%ld")；
    //   最后 stage「委派回查：%@ 重拉 3 轮」（operation 非空时）。
    if (!self.enableDelegatedRepoll) return;
    AntForestManager *manager = [AntForestManager sharedInstance];
    id bridge = manager.farmBridge;
    if (!bridge) return;
    NSString *request = @"[{\"plantHiddenMMC\":\"false\",\"requestType\":\"NORMAL\",\"sceneCode\":\"ORCHARD\",\"source\":\"ch_appcenter__chsub_9patch\",\"version\":\"0.1.2411251623.29\"}]";
    for (NSInteger i = 1; i <= 3; i++) {
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(i * 1.5 * NSEC_PER_SEC)),
                       dispatch_get_main_queue(), ^{
            NSString *url = [self afv4_sceneUrlForSceneCode:@"ORCHARD" bridge:bridge] ?: @"";
            if (!url.length) return;
            [self flushOp:@"com.alipay.antfarm.orchardListTask"
               requestData:request
                    bridge:bridge
                       url:url
                       tag:[NSString stringWithFormat:@"v4poll%ld", (long)i]];
        });
    }
    if (operation.length) {
        [manager recordStage:[NSString stringWithFormat:@"委派回查🔁：%@ 完成后 3 轮重拉（1.5s 间隔）", operation]];
    }
}

#pragma mark - 慈善账户 / SOLDBY 自营捐蛋（证据：handleCharityAccountResponse: @ 0xe5d3c、
//          handleSoldByProjectInfoResponse: @ 0xe6cac、handleDonationResponse: @ 0xe76f8）

static NSString *const kAFV4SoldByVersion = @"12.12.56.8000";
// 证据：handleCharityAccountResponse: (0xe5d3c..0xe61b4) 的 listActivityInfo 版本实参
// 来自 CFString 对象 0x145888（引用 0xe60d0），值 "1.8.2302070202.46"。
static NSString *const kAFV4ListActivityVersion = @"1.8.2302070202.46";
// 证据：助农 5 个 RPC（orchardLazyIndex/claimSupportAgriReward/enterDrawActivityantorchard/
// batchDrawantorchard/drawantorchard）的 version 实参都是同一常量对象 0x145868，
// 引用点 0x6758c / 0x692ec / 0x69748 / 0x69ab4 / 0x69e28，值 "20261022.01"。
static NSString *const kAFV4OrchardVersion = @"20261022.01";
// 证据：runMinerTrialIfPossible 的 miner.index version 实参来自对象 0x14fb68
// （加载点 0xe9b08），值 "20261106.01"。
static NSString *const kAFV4MinerVersion = @"20261106.01";
// makeSnack 报文里 version 的固定字面量（CFString 0x145888 = "1.8.2302070202.46"，
// 证据 -[AntForestManager afpSendMakeSnackCount:] @ 0x6bcd4 的第三个实参）。
static NSString *const kAFV4MakeSnackVersion = @"1.8.2302070202.46";

- (void)handleCharityAccountResponse:(id)response {
    // 证据：-[AFV4Modules handleCharityAccountResponse:] @ 0xe5d3c（1144B）
    //   records = find("charityRecords")；取 firstObject 的 charityTime（秒/毫秒自适应）→ isDateInToday：
    //   今天已捐 → markDone(eggDonationDoneDate) + stage「今日已捐蛋，跳过」；
    //   否则 farmBridge → url → flushOp("com.alipay.antfarm.listActivityInfo",
    //   [{"requestType":"NORMAL","sceneCode":"ANTFARM","source":"H5","version":"%@"}]（%@=12.12.56.8000），tag "v4actinfo")。
    AntForestManager *manager = [AntForestManager sharedInstance];
    id records = [self afv4_findValue:@"charityRecords" inObject:response depth:0];
    BOOL donatedToday = NO;
    if ([records isKindOfClass:[NSArray class]] && [(NSArray *)records count] > 0) {
        id first = [(NSArray *)records firstObject];
        if ([first isKindOfClass:[NSDictionary class]]) {
            id rawTime = ((NSDictionary *)first)[@"charityTime"];
            long long charityTime = [rawTime respondsToSelector:@selector(longLongValue)]
                ? [rawTime longLongValue] : 0;
            if (charityTime > 0) {
                // 小于 1e12 视为秒，否则视为毫秒（与二进制的 1.0/1000.0 分支一致）。
                NSTimeInterval seconds = charityTime < 1000000000000LL
                    ? (NSTimeInterval)charityTime : (NSTimeInterval)charityTime / 1000.0;
                NSDate *date = [NSDate dateWithTimeIntervalSince1970:seconds];
                donatedToday = [[NSCalendar currentCalendar] isDateInToday:date];
            }
        }
    }
    if (donatedToday) {
        [self afv4_markEggDonationDone];
        [manager recordStage:@"捐蛋🥚：今日已捐过，跳过"];
        return;
    }
    id bridge = manager.farmBridge;
    if (!bridge) return;
    NSString *url = [self afv4_sceneUrlForSceneCode:@"ANTFARM" bridge:bridge];
    NSString *request = [NSString stringWithFormat:
        @"[{\"requestType\":\"NORMAL\",\"sceneCode\":\"ANTFARM\",\"source\":\"H5\",\"version\":\"%@\"}]",
        kAFV4ListActivityVersion];
    [self flushOp:@"com.alipay.antfarm.listActivityInfo" requestData:request
            bridge:bridge url:url tag:@"v4actinfo"];
    [manager recordStage:@"捐蛋🥚：拉取可捐项目（listActivityInfo）"];
}

- (void)handleSoldByProjectInfoResponse:(id)response {
    // 证据：-[AFV4Modules handleSoldByProjectInfoResponse:] @ 0xe6cac（2636B / 247 行）
    //   activityInfo = find("activityInfo")；batchInfo = find("batchInfo", activityInfo)；
    //   遍历 batchInfo[]：batchId；targetList[] 中第一个 finished==NO 的 target 提供 targetId/projectId；
    //   缺 batchId/targetId → markDone(eggDonationDoneDate)；
    //   否则 farmBridge；url = effectiveUrlForSceneCode("ANTFARM") ?: effectiveUrlForBridge；
    //   donationAmount = eggDonationAmount；version 固定 "12.12.56.8000"；
    //   request 模板见下（activityId 空、bizCode/subBizCode undefined、businessCoinType BENE_SCORE、
    //   cele 1、userToken 空）；flushOp("com.alipay.antfarm.donation", …, "v4donatesoldby")。
    AntForestManager *manager = [AntForestManager sharedInstance];
    id activityInfo = [self afv4_findValue:@"activityInfo" inObject:response depth:0];
    id batchInfo = [self afv4_findValue:@"batchInfo" inObject:activityInfo depth:0];
    NSString *batchId = nil;
    NSString *targetId = nil;
    NSString *projectId = nil;
    if ([batchInfo isKindOfClass:[NSArray class]]) {
        for (id batch in (NSArray *)batchInfo) {
            if (![batch isKindOfClass:[NSDictionary class]]) continue;
            NSString *bid = AFV4StringOf(((NSDictionary *)batch)[@"batchId"]) ?: @"";
            id targets = ((NSDictionary *)batch)[@"targetList"];
            if (![targets isKindOfClass:[NSArray class]]) continue;
            for (id target in (NSArray *)targets) {
                if (![target isKindOfClass:[NSDictionary class]]) continue;
                if ([((NSDictionary *)target)[@"finished"] boolValue]) continue;
                batchId = bid;
                targetId = AFV4StringOf(((NSDictionary *)target)[@"targetId"]) ?: @"";
                projectId = AFV4StringOf(((NSDictionary *)target)[@"projectId"]) ?: @"";
                break;
            }
            if (targetId.length) break;
        }
    }
    if (!batchId.length || !targetId.length) {
        [[NSUserDefaults standardUserDefaults] setObject:[self today] forKey:@"eggDonationDoneDate"];
        [manager recordStage:@"每日捐蛋：SOLDBY 无待捐标的，今日完成"];
        return;
    }
    id bridge = manager.farmBridge;
    if (!bridge) return;
    NSString *url = [self afv4_sceneUrlForSceneCode:@"ANTFARM" bridge:bridge];
    NSString *request = [NSString stringWithFormat:
        @"[{\"activityId\":\"\",\"batchId\":\"%@\",\"bizCode\":\"undefined\",\"businessCoinType\":\"BENE_SCORE\","
         "\"cele\":1,\"donationAmount\":%ld,\"projectId\":\"%@\",\"requestType\":\"NORMAL\","
         "\"sceneCode\":\"ANTFARM\",\"source\":\"ANTFARM\",\"subBizCode\":\"undefined\","
         "\"targetId\":\"%@\",\"userToken\":\"\",\"version\":\"%@\"}]",
        batchId, (long)self.eggDonationAmount, projectId ?: @"", targetId, kAFV4SoldByVersion];
    [self flushOp:@"com.alipay.antfarm.donation"
       requestData:request
            bridge:bridge
               url:url
               tag:@"v4donatesoldby"];
    [manager recordStage:[NSString stringWithFormat:@"捐蛋🥚：自营项目发 15 字段捐赠（target=%@）", projectId ?: @""]];
}

- (void)handleDonationResponse:(id)response {
    // 证据：-[AFV4Modules handleDonationResponse:] @ 0xe76f8（1080B）
    //   0x1436c8=memo、0x1436a8=resultDesc、0x142ac8=SUCCESS、0x142ae8=resultCode、0x145408="100"。
    //   memo 为空时退回 resultDesc；成功判定 = 文本等于 SUCCESS 或 resultCode 等于 "100"。
    //   最后**无条件** markDone(eggDonationDoneDate)（当天只捐一次）。
    //   二进制里还有一处与 cf_bR 的比较未解出字符串，暂按 SUCCESS/100 覆盖。
    AntForestManager *manager = [AntForestManager sharedInstance];
    NSString *memo = AFV4StringOf([self afv4_findValue:@"memo" inObject:response depth:0]) ?: @"";
    if (!memo.length) {
        memo = AFV4StringOf([self afv4_findValue:@"resultDesc" inObject:response depth:0]) ?: @"";
    }
    NSString *rc = AFV4StringOf([self afv4_findValue:@"resultCode" inObject:response depth:0]) ?: @"";
    BOOL ok = [memo isEqualToString:@"SUCCESS"] || [rc isEqualToString:@"100"];
    [manager recordStage:[NSString stringWithFormat:@"捐蛋🥚：%@（memo=%@）",
                        ok ? @"捐赠成功" : @"捐赠未通过", memo]];
    [[NSUserDefaults standardUserDefaults] setObject:[self today] forKey:@"eggDonationDoneDate"];
}

#pragma mark - 金豆矿工试玩（证据：runMinerTrialIfPossible @ 0xe97d0 起）

- (id)afv4_minerBridge {
    AntForestManager *m = [AntForestManager sharedInstance];
    return m.rewardTaskBridge ?: m.jsBridge ?: m.farmBridge;
}

- (NSString *)afv4_minerUrlForBridge:(id)bridge manager:(AntForestManager *)manager {
    NSString *url = [manager effectiveUrlForBridge:bridge];
    return url.length ? url : @"https://render.alipay.com/p/yuyan/180020010001291350/index.html";
}

- (void)runMinerTrialIfPossible {
    // 证据：-[AFV4Modules runMinerTrialIfPossible] @ 0xe97d0（1020B）
    //   enableMinerTrial → bridge = rewardTaskBridge ?: jsBridge ?: farmBridge →
    //   minerTrialDoneDate == today 返回 → 30s 节流（_sLastOpAt）→
    //   url = effectiveUrlForBridge ?: https://render.alipay.com/p/yuyan/180020010001291350/index.html →
    //   flushOp("com.alipay.goldenbean.miner.index",
    //           [{"bizType":"MASTER","source":"ch_url-<url>","version":"%@"}], bridge, url, "v4mineridx")；
    //   stage「矿工试玩：查询试玩机会（miner.index）」。
    if (!self.enableMinerTrial) return;
    AntForestManager *manager = [AntForestManager sharedInstance];
    id bridge = [self afv4_minerBridge];
    if (!bridge) return;
    if ([[NSUserDefaults standardUserDefaults] stringForKey:@"minerTrialDoneDate"] &&
        [[self today] isEqualToString:[[NSUserDefaults standardUserDefaults] stringForKey:@"minerTrialDoneDate"]]) {
        return;
    }
    NSTimeInterval now = [[NSDate date] timeIntervalSince1970];
    if (sLastOpAt > 0 && now - sLastOpAt < 30) return;
    NSString *url = [self afv4_minerUrlForBridge:bridge manager:manager];
    // 二进制里的 source 直接内联了 fallback URL 尾段；用同一模板拼装（version 用系统版本）。
    NSString *source = [NSString stringWithFormat:@"ch_url-%@", url];
    NSString *request = [NSString stringWithFormat:
        @"[{\"bizType\":\"MASTER\",\"source\":\"%@\",\"version\":\"%@\"}]",
        source, kAFV4MinerVersion];
    [self flushOp:@"com.alipay.goldenbean.miner.index"
       requestData:request
            bridge:bridge
               url:url
               tag:@"v4mineridx"];
    [manager recordStage:@"金豆⛏️：查询金猫矿工状态（miner.index）"];
}

- (void)handleMinerIndexResponse:(id)response {
    // 证据：-[AFV4Modules handleMinerIndexResponse:] @ 0xe9bcc（2564B / 214 行）
    //   info = find("minerInfo")；非 dict → markDone(minerTrialDoneDate) +「无试玩信息，今日完成」；
    //   remainingTimes = int(info.remainingTimes)；extra = info.chanceExtraTasks（数组计数）；
    //   stage「剩余 %ld 次，额外机会 %ld」；
    //   chanceExtraTasks 为空/非数组 → markDone；
    //   取第一条 dict：taskId（缺省 markDone）、sceneCode；
    //   outBizNo = "%@%lld"（myUserId + 当前毫秒）；taskType 固定 "GOLDEN_BEAN_MINER"；
    //   request = [{"finishBusinessInfo":{"bizType":"MASTER"},"outBizNo":"%@","requestType":"NORMAL",
    //              "sceneCode":"%@","source":"h5","taskType":"%@","userId":"%@"}]；
    //   flushOp("com.alipay.antieptask.finishTaskantorchard", request, bridge, url, "v4minerfin")；
    //   stage「试玩结项（%@）」（0x1507c8）。
    AntForestManager *manager = [AntForestManager sharedInstance];
    id info = [self afv4_findValue:@"minerInfo" inObject:response depth:0];
    if (![info isKindOfClass:[NSDictionary class]]) {
        [[NSUserDefaults standardUserDefaults] setObject:[self today] forKey:@"minerTrialDoneDate"];
        [manager recordStage:@"金豆⛏️：无矿工数据，跳过"];
        return;
    }
    NSInteger remaining = AFV4IntOf(((NSDictionary *)info)[@"remainingTimes"]);
    id extra = ((NSDictionary *)info)[@"chanceExtraTasks"];
    NSInteger extraCount = [extra isKindOfClass:[NSArray class]] ? (NSInteger)[(NSArray *)extra count] : 0;
    [manager recordStage:[NSString stringWithFormat:
        @"金豆⛏️：剩余下钩 %ld 次，补次数任务 %lu 个", (long)remaining, (unsigned long)extraCount]];
    if (extraCount == 0) {
        [[NSUserDefaults standardUserDefaults] setObject:[self today] forKey:@"minerTrialDoneDate"];
        return;
    }
    NSDictionary *task = nil;
    for (id item in (NSArray *)extra) {
        if ([item isKindOfClass:[NSDictionary class]]) { task = (NSDictionary *)item; break; }
    }
    if (!task) {
        [[NSUserDefaults standardUserDefaults] setObject:[self today] forKey:@"minerTrialDoneDate"];
        return;
    }
    NSString *taskId = AFV4StringOf(task[@"taskId"]) ?: @"";
    if (!taskId.length) {
        [[NSUserDefaults standardUserDefaults] setObject:[self today] forKey:@"minerTrialDoneDate"];
        return;
    }
    // 二进制直接用 stringWithFormat:@"%@" 格式化 raw 值；nil 会得到 "(null)"，这里保持同样的兜底。
    NSString *sceneCode = AFV4StringOf(task[@"sceneCode"]) ?: @"(null)";
    id bridge = [self afv4_minerBridge];
    if (!bridge) return;
    NSString *url = [self afv4_minerUrlForBridge:bridge manager:manager];
    NSString *userId = [manager myUserId] ?: @"";
    long long nowMs = (long long)([[NSDate date] timeIntervalSince1970] * 1000.0);
    NSString *outBizNo = [NSString stringWithFormat:@"%@%lld", userId, nowMs];
    NSString *request = [NSString stringWithFormat:
        @"[{\"finishBusinessInfo\":{\"bizType\":\"MASTER\"},\"outBizNo\":\"%@\",\"requestType\":\"NORMAL\","
         "\"sceneCode\":\"%@\",\"source\":\"h5\",\"taskType\":\"GOLDEN_BEAN_MINER\",\"userId\":\"%@\"}]",
        outBizNo, sceneCode, userId];
    [self flushOp:@"com.alipay.antieptask.finishTaskantorchard"
       requestData:request
            bridge:bridge
               url:url
               tag:@"v4minerfin"];
    [manager recordStage:[NSString stringWithFormat:@"金豆⛏️：试玩结项（%@）", taskId]];
}

- (void)handleMinerFinishResponse:(id)response {
    // 证据：-[AFV4Modules handleMinerFinishResponse:] @ 0xea5d0（1072B / 66 行）
    //   success = bool(find("success"))；code = string(find("code"))；
    //   success 或 code == "100000000" 视为成功；awardInfo.deltaAwardCount 记录增量；
    //   打「完成试玩任务（+%ld）」/「试玩任务未通过（code=%@）」，最后 markDone(minerTrialDoneDate)。
    AntForestManager *manager = [AntForestManager sharedInstance];
    BOOL success = [([self afv4_findValue:@"success" inObject:response depth:0] ?: @NO) boolValue];
    NSString *code = AFV4StringOf([self afv4_findValue:@"code" inObject:response depth:0]) ?: @"";
    NSInteger delta = 0;
    id award = [self afv4_findValue:@"awardInfo" inObject:response depth:0];
    if ([award isKindOfClass:[NSDictionary class]]) {
        delta = AFV4IntOf(((NSDictionary *)award)[@"deltaAwardCount"]);
    }
    if (success || [code isEqualToString:@"100000000"]) {
        [manager recordStage:[NSString stringWithFormat:@"金豆⛏️：试玩补次数成功，获得 %ld 次下钩机会", (long)delta]];
    } else {
        [manager recordStage:[NSString stringWithFormat:@"金豆⛏️：试玩结项未通过 code=%@", code]];
    }
    [[NSUserDefaults standardUserDefaults] setObject:[self today] forKey:@"minerTrialDoneDate"];
}

#pragma mark - 每日捐蛋（证据：handleActivityInfoResponse: @ 0xe61b4）

static NSInteger AFV4IntOf(id v) {
    if ([v respondsToSelector:@selector(integerValue)]) return [v integerValue];
    return 0;
}

static NSString *AFV4StringOf(id v) {
    if ([v isKindOfClass:[NSString class]]) return (NSString *)v;
    if ([v respondsToSelector:@selector(stringValue)]) return [v stringValue];
    return nil;
}


- (NSDictionary *)afv4_resDataOf:(NSDictionary *)response {
    id r = response[@"resData"];
    return [r isKindOfClass:[NSDictionary class]] ? (NSDictionary *)r : response;
}

- (NSString *)afv4_sceneUrlForSceneCode:(NSString *)sceneCode bridge:(id)bridge {
    AntForestManager *m = [AntForestManager sharedInstance];
    SEL sel = NSSelectorFromString(@"effectiveUrlForSceneCode:");
    if ([m respondsToSelector:sel]) {
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Warc-performSelector-leaks"
        id u = [m performSelector:sel withObject:sceneCode];
#pragma clang diagnostic pop
        if ([u isKindOfClass:[NSString class]] && [(NSString *)u length]) return (NSString *)u;
        if ([u isKindOfClass:[NSURL class]]) return [(NSURL *)u absoluteString];
    }
    return [m effectiveUrlForBridge:bridge];
}

- (void)afv4_markEggDonationDone {
    // 证据：handleActivityInfoResponse: 的多条分支最终都走 markDone_(&cf_eggDonationDoneDate)。
    [self markDone:@"eggDonationDoneDate"];
}

- (void)handleActivityInfoResponse:(id)response {
    // 证据：-[AFV4Modules handleActivityInfoResponse:] @ 0xe61b4（2808B / 204 行）
    //   1) activityInfos 不是 NSArray 或为空 -> markDone(eggDonationDoneDate)；
    //   2) 遍历，取 donationTotal/donationLimit，第一个 limit-total>0 的为候选；
    //   3) 无候选 -> markDone；
    //   4) remain = min(limit-total, eggDonationAmount)，<1 -> markDone；
    //   5) bridge = manager.farmBridge（空则结束）；url = effectiveUrlForSceneCode("ANTFARM")
    //      ?: effectiveUrlForBridge(bridge)；
    //   6) projectType != "SOLDBY" -> donation(tag v4donate)；否则 getSoldByProjectInfo(tag v4soldby)。
    if (![response isKindOfClass:[NSDictionary class]]) return;
    NSDictionary *resData = [self afv4_resDataOf:(NSDictionary *)response];
    id infosValue = resData[@"activityInfos"];
    if (![infosValue isKindOfClass:[NSArray class]] || [(NSArray *)infosValue count] == 0) {
        [self afv4_markEggDonationDone];
        return;
    }

    NSDictionary *candidate = nil;
    NSInteger total = 0, limit = 0;
    for (id item in (NSArray *)infosValue) {
        if (![item isKindOfClass:[NSDictionary class]]) continue;
        NSDictionary *d = (NSDictionary *)item;
        NSInteger t = AFV4IntOf(d[@"donationTotal"]);
        NSInteger l = AFV4IntOf(d[@"donationLimit"]);
        if (l - t > 0) {
            candidate = d;
            total = t;
            limit = l;
            break;
        }
    }
    if (!candidate) {
        [self afv4_markEggDonationDone];
        return;
    }

    NSString *activityId = AFV4StringOf(candidate[@"activityId"]);
    NSString *projectId = AFV4StringOf(candidate[@"projectId"]);
    NSString *projectType = AFV4StringOf(candidate[@"projectType"]);
    NSInteger remain = limit - total;
    if (remain > self.eggDonationAmount) remain = self.eggDonationAmount;
    if (remain < 1 || activityId.length == 0) {
        [self afv4_markEggDonationDone];
        return;
    }

    AntForestManager *mgr = [AntForestManager sharedInstance];
    id bridge = mgr.farmBridge;
    if (!bridge) return;
    NSString *url = [self afv4_sceneUrlForSceneCode:@"ANTFARM" bridge:bridge];

    if (![projectType isEqualToString:@"SOLDBY"]) {
        NSArray *request = @[@{@"activityId": activityId,
                               @"donationAmount": @(remain),
                               @"requestType": @"NORMAL",
                               @"sceneCode": @"ANTFARM",
                               @"source": @"H5",
                               @"version": @"12.12.56.8000"}];
        [self flushOp:@"com.alipay.antfarm.donation" requestData:request
                bridge:bridge url:url tag:@"v4donate"];
    } else if (projectId.length) {
        NSArray *request = @[@{@"projectId": projectId,
                               @"requestType": @"NORMAL",
                               @"sceneCode": @"ANTFARM",
                               @"source": @"ANTFARM",
                               @"version": kAFV4SoldByVersion}];
        [self flushOp:@"com.alipay.antfarm.getSoldByProjectInfo" requestData:request
                bridge:bridge url:url tag:@"v4soldby"];
    }
    // 注意：4.0.12 的 handleActivityInfoResponse: 里并没有调用 closeTopH5ContainerIfNeeded
    // （该方法静态 callers = 0，selref 0x15da38 只有数据引用），这里不擅自收页。
    [[AntForestManager sharedInstance] recordStage:[NSString stringWithFormat:
        @"捐蛋🥚：已发送捐赠 %ld 枚", (long)remain]];
}

- (void)runEggDonationIfPossible {
    // 证据：runEggDonationIfPossible @ 0xe59b8（900B / 62 行）
    //   enableEggDonation → manager.farmBridge → eggDonationDoneDate != today →
    //   距上次 flushOp >= 30s（_sLastOpAt）→
    //   url = effectiveUrlForSceneCode(@"ANTFARM") ?: effectiveUrlForBridge:；
    //   requestData = [{"requestType":"NORMAL","sceneCode":"ANTFARM","source":"H5",
    //                   "userId":"%@","version":"unknown"}]（NSString stringWithFormat，uid=myUserId）
    //   op = com.alipay.antfarm.getCharityAccount，tag = v4charity（0x14fc68/0x14fc88，已用 cfstring_scan 解析）；
    //   回包由 handleCharityAccountResponse: 串到 listActivityInfo。
    if (!self.enableEggDonation) return;
    id bridge = [AntForestManager sharedInstance].farmBridge;
    if (!bridge) return;
    if ([self isDoneForDateKey:@"eggDonationDoneDate"]) return;
    NSTimeInterval now = [[NSDate date] timeIntervalSince1970];
    if (sLastOpAt > 0 && now - sLastOpAt < 30.0) return;
    NSString *url = [self afv4_sceneUrlForSceneCode:@"ANTFARM" bridge:bridge];
    NSString *uid = [AntForestManager sharedInstance].myUserId ?: @"";
    NSString *request = [NSString stringWithFormat:
        @"[{\"requestType\":\"NORMAL\",\"sceneCode\":\"ANTFARM\",\"source\":\"H5\",\"userId\":\"%@\",\"version\":\"unknown\"}]",
        uid];
    [self flushOp:@"com.alipay.antfarm.getCharityAccount" requestData:request
            bridge:bridge url:url tag:@"v4charity"];
    [[AntForestManager sharedInstance] recordStage:@"捐蛋🥚：查询慈善账户（getCharityAccount）"];
}

#pragma mark - 小鸡厨房 · 做面包（证据：runMakeSnackIfPossible @ 0x6b130）

- (void)runMakeSnackIfPossible {
    // 证据：-[AntForestManager runMakeSnackIfPossible] @ 0x6b130（1392B / 91 行）
    //   前提：enableAutoFarmTasks && enableMakeSnack && farmBridge；
    //   reserve = makeSnackReserveFood（<1 取 900，>0x708(1800) 夹到 1800）；
    //   reserve >= 0x6af(1711) 直接跳过（留足饲料库存）；
    //   今日 makeSnackDoneDate 已写则跳过；距上次 enterKitchen >= 120s 才继续；
    //   userId 取 myUserId，缺省是 **空串**（不是 "-"）；
    //   url = effectiveUrlForBridge(bridge) ?: effectiveUrlForSceneCode("ANTFARM")（顺序：先桥再场景）；
    //   报文：requestData {"requestType":"RPC","sceneCode":"ANTFARM","source":"antfarmzuofanrw",
    //   "userId":"%@","version":"unknown"}，callbackId "rpc_%@.%@_kitchen"，
    //   第二段是 **毫秒时间戳**（1e6 乘法 + fcvtzs + "%ld"），第三段 getNumberRandom:15；
    //   发后写 makeSnackKitchenSentAt / makeSnackReservePending。
    AntForestManager *mgr = [AntForestManager sharedInstance];
    if (!mgr.enableAutoFarmTasks || !mgr.enableMakeSnack) return;
    id bridge = mgr.farmBridge;
    if (!bridge) return;

    NSInteger reserve = mgr.makeSnackReserveFood;
    if (reserve < 1) reserve = 900;
    if (reserve > 1800) reserve = 1800;
    if (reserve >= 1711) {
        [mgr recordStage:@"v4 插件 · 做面包：饲料预留过高，跳过"];
        return;
    }
    if ([self isDoneForDateKey:@"makeSnackDoneDate"]) return;

    NSTimeInterval now = [[NSDate date] timeIntervalSince1970];
    if (self.makeSnackKitchenSentAt > 0 && now - self.makeSnackKitchenSentAt < 120.0) return;

    NSString *uid = mgr.myUserId ?: @"";
    NSString *url = [mgr effectiveUrlForBridge:bridge];
    if (!url.length) url = [self afv4_sceneUrlForSceneCode:@"ANTFARM" bridge:bridge];
    NSString *stamp = [NSString stringWithFormat:@"%lld", (long long)(now * 1000.0)];
    NSString *message = [NSString stringWithFormat:
        @"[{\"handlerName\":\"rpc\",\"data\":{\"operationType\":\"com.alipay.antfarm.enterKitchen\","
         "\"showError\":false,\"showLoading\":false,\"headers\":{\"source\":\"ch_appcenter__chsub_9patch\","
         "\"ags-source\":\"ch_appcenter__chsub_9patch\"},\"requestData\":[{\"requestType\":\"RPC\","
         "\"sceneCode\":\"ANTFARM\",\"source\":\"antfarmzuofanrw\",\"userId\":\"%@\","
         "\"version\":\"unknown\"}],\"getResponse\":true},"
         "\"callbackId\":\"rpc_%@.%@_kitchen\"}]",
        uid, stamp, AFV4Random15()];
    sLastOp = @"com.alipay.antfarm.enterKitchen";
    sLastOpAt = now;
    [mgr safeFlushBridge:bridge message:message url:url];
    self.makeSnackKitchenSentAt = now;
    self.makeSnackReservePending = reserve;
    [mgr recordStage:[NSString stringWithFormat:@"芭芭农场 · 小鸡厨房：查询厨房状态（保留饲料 %ldg）", (long)reserve]];
}

- (void)handleKitchenEnterResponse:(id)response {
    // 证据：handleKitchenEnterResponse: @ 0x6b6a0（1500B / 98 行）
    //   kitchenSentAt = 0；reserve = reservePending（<1 取 900）；
    //   foodStock = find("foodStock")（CFString 0x145f68）；
    //   machine = find("snackMachineInfo")（CFString 0x145f88，**不是 "kitchen"**）；
    //   machine 非 dict → stage 0x145fa8 + markDone(makeSnackDoneDate)；
    //   enabled = bool(machine.enabled)；costFood = int(machine.costFood)，<1 取 90；
    //   !enabled → markDone；foodStock-reserve<1 → stage 0x146068 + markDone；
    //   count = (foodStock-reserve)/costFood，<1 → markDone，>20 夹到 20；
    //   记 plannedCount/costFood 后发 makeSnack（此函数没有 closeTopH5 调用）。
    self.makeSnackKitchenSentAt = 0;
    if (![response isKindOfClass:[NSDictionary class]]) return;
    NSDictionary *resData = [self afv4_resDataOf:(NSDictionary *)response];
    NSInteger reserve = self.makeSnackReservePending;
    if (reserve < 1) reserve = 900;

    NSInteger foodStock = AFV4IntOf(resData[@"foodStock"]);
    id machineValue = resData[@"snackMachineInfo"];
    if (![machineValue isKindOfClass:[NSDictionary class]]) {
        [self markDone:@"makeSnackDoneDate"];
        [[AntForestManager sharedInstance] recordStage:
            @"芭芭农场 · 小鸡厨房：回执里没有 snackMachineInfo（厨房未升级 / 接口口径不同），今日跳过"];
        return;
    }
    NSDictionary *machine = (NSDictionary *)machineValue;
    BOOL enabled = [machine[@"enabled"] boolValue];
    NSInteger costFood = AFV4IntOf(machine[@"costFood"]);
    if (costFood < 1) costFood = 90;

    if (!enabled) {
        [self markDone:@"makeSnackDoneDate"];
        return;
    }
    if (foodStock - reserve < 1) {
        [self markDone:@"makeSnackDoneDate"];
        [[AntForestManager sharedInstance] recordStage:
            @"芭芭农场 · 小鸡厨房：饲料不足以做面包（低于保留值），今日跳过"];
        return;
    }
    NSInteger count = (foodStock - reserve) / costFood;
    if (count < 1) {
        [self markDone:@"makeSnackDoneDate"];
        return;
    }
    if (count > 20) count = 20;
    self.makeSnackPlannedCount = count;
    self.makeSnackCostFood = costFood;
    [self afv4_sendMakeSnackCount:count];
    // 二进制此函数没有 closeTopH5ContainerIfNeeded 调用（见该方法的 callers=0 说明）。
}

- (void)afv4_sendMakeSnackCount:(NSInteger)count {
    // 证据：-[AntForestManager afpSendMakeSnackCount:] @ 0x6bcd4（900B / 58 行）。
    //   报文模板（CFString 0x146088，逐字）：
    //     [{"handlerName":"rpc","data":{"operationType":"com.alipay.antfarm.makeSnack","showError":false,
    //      "showLoading":false,"headers":{"source":"ch_appcenter__chsub_9patch","ags-source":"..."},
    //      "requestData":[{"count":%ld,"requestType":"NORMAL","sceneCode":"ANTFARM","source":"H5",
    //      "version":"%@"}],"getResponse":true},"callbackId":"rpc_%@.%@_snack"}]
    //   实参（0x6be3c–0x6bee8 反汇编）：count(%ld) → version 字面量 "1.8.2302070202.46"（CFString 0x145888）
    //   → 毫秒时间戳字符串（stringWithFormat "%ld"，timeIntervalSince1970*1000）→ getNumberRandom:15。
    //   注意：callbackId 第一段用时间戳，不是 myUserId；version 也是固定字面量，不是 bundle 版本。
    if (count < 1) return;
    AntForestManager *mgr = [AntForestManager sharedInstance];
    id bridge = mgr.farmBridge;
    if (!bridge) return;
    NSString *url = [self afv4_sceneUrlForSceneCode:@"ANTFARM" bridge:bridge];
    NSString *stamp = [NSString stringWithFormat:@"%lld",
                       (long long)([[NSDate date] timeIntervalSince1970] * 1000.0)];
    NSString *message = [NSString stringWithFormat:
        @"[{\"handlerName\":\"rpc\",\"data\":{\"operationType\":\"com.alipay.antfarm.makeSnack\","
         "\"showError\":false,\"showLoading\":false,\"headers\":{\"source\":\"ch_appcenter__chsub_9patch\","
         "\"ags-source\":\"ch_appcenter__chsub_9patch\"},\"requestData\":[{\"count\":%ld,"
         "\"requestType\":\"NORMAL\",\"sceneCode\":\"ANTFARM\",\"source\":\"H5\",\"version\":\"%@\"}],"
         "\"getResponse\":true},\"callbackId\":\"rpc_%@.%@_snack\"}]",
        (long)count, kAFV4MakeSnackVersion, stamp, AFV4Random15()];
    sLastOp = @"com.alipay.antfarm.makeSnack";
    sLastOpAt = [[NSDate date] timeIntervalSince1970];
    [mgr safeFlushBridge:bridge message:message url:url];
    self.makeSnackSentAt = sLastOpAt;
    [mgr recordStage:[NSString stringWithFormat:@"v4 插件 · 做面包 %ld 个（单个耗 %ld）",
                                                   (long)count, (long)self.makeSnackCostFood]];
}

#pragma mark - 日粒度状态

- (NSString *)today {
    // 证据：_getCurrentDateString @ 0x53020 -> NSDateFormatter(en_US_POSIX, yyyy-MM-dd)
    NSDateFormatter *fmt = [[NSDateFormatter alloc] init];
    fmt.locale = [NSLocale localeWithLocaleIdentifier:@"en_US_POSIX"];
    fmt.dateFormat = @"yyyy-MM-dd";
    return [fmt stringFromDate:[NSDate date]];
}

- (BOOL)isDateInToday:(id)date {
    if (!date) return NO;
    if ([date isKindOfClass:[NSString class]]) {
        return [(NSString *)date isEqualToString:[self today]];
    }
    if ([date isKindOfClass:[NSDate class]]) {
        return [[NSCalendar currentCalendar] isDateInToday:(NSDate *)date];
    }
    return NO;
}

- (void)markDone:(NSString *)key {
    // 证据：markDone: @ 0xed0d0 -> setObject:today forKey:
    if (!key.length) return;
    [[NSUserDefaults standardUserDefaults] setObject:[self today] forKey:key];
}

- (BOOL)isDoneForDateKey:(NSString *)key {
    if (!key.length) return NO;
    return [self isDateInToday:[[NSUserDefaults standardUserDefaults] objectForKey:key]];
}

#pragma mark - 助农证书 / 刮卡

- (void)runSupportAgriIfPossible {
    // 证据：-[AntForestManager runSupportAgriIfPossible] @ 0x6729c（996B）
    //   条件：enableAutoFarmTasks && enableSupportAgri && farmBridge != nil；
    //   今日 supportAgriDoneDate 未置位；supportAgriIndexSentAt 为 0 或已过 120s；
    //   url = effectiveUrlForSceneCode(@"ORCHARD") ?: effectiveUrlForBridge(farmBridge)；
    //   发 com.alipay.antorchard.orchardLazyIndex（source ch_appcenter__chsub_commonapp，尾标 sagri）。
    AntForestManager *manager = [AntForestManager sharedInstance];
    if (!manager.enableAutoFarmTasks || !manager.enableSupportAgri || !manager.farmBridge) return;
    if ([[NSUserDefaults standardUserDefaults] stringForKey:@"supportAgriDoneDate"].length &&
        [[self today] isEqualToString:[[NSUserDefaults standardUserDefaults] stringForKey:@"supportAgriDoneDate"]]) {
        return;
    }
    NSTimeInterval now = [[NSDate date] timeIntervalSince1970];
    if (self.supportAgriIndexSentAt > 0.0 && now - self.supportAgriIndexSentAt < 120.0) return;

    NSString *url = [self afv4_sceneUrlForSceneCode:@"ORCHARD" bridge:manager.farmBridge];
    NSString *uid = manager.myUserId.length ? manager.myUserId : @"0";
    NSDictionary *request = @{@"appMode": @"normal",
                              @"canAddHome": @YES,
                              @"currentPlantScene": @"main",
                              @"diversionSource": @"DEFAULT",
                              @"hasWaitExchange": @NO,
                              @"requestType": @"NORMAL",
                              @"sceneCode": @"ORCHARD",
                              @"source": @"ch_appcenter__chsub_commonapp",
                              @"version": kAFV4OrchardVersion};
    NSString *requestJSON = AFV4JSONString(request);
    NSString *message = [NSString stringWithFormat:
        @"[{\"handlerName\":\"rpc\",\"data\":{\"operationType\":\"com.alipay.antorchard.orchardLazyIndex\","
         "\"showError\":false,\"showLoading\":false,"
         "\"headers\":{\"source\":\"ch_appcenter__chsub_commonapp\",\"ags-source\":\"ch_appcenter__chsub_commonapp\"},"
         "\"requestData\":%@,\"getResponse\":true},"
         "\"callbackId\":\"rpc_%@.%@_sagri\"}]", requestJSON, uid, AFV4Random15()];
    [manager safeFlushBridge:manager.farmBridge message:message url:url];
    self.supportAgriIndexSentAt = now;
    [manager recordStage:@"芭芭农场 · 助农：查询助农活动（orchardLazyIndex / 20261022.01）"];
}

#pragma mark - 助农回包处理（handleSupportAgriIndexResponse + claim/enterDraw 发送）

- (id)afv4_findValue:(NSString *)key inObject:(id)obj depth:(NSInteger)depth {
    // 证据：afpFindValueForKey:inObject:depth: —— 递归在字典/数组里找第一个同名键的值。
    if (!key.length || depth > 4) return nil;
    if ([obj isKindOfClass:[NSDictionary class]]) {
        id v = [(NSDictionary *)obj objectForKey:key];
        if (v) return v;
        for (id child in [(NSDictionary *)obj allValues]) {
            id r = [self afv4_findValue:key inObject:child depth:depth + 1];
            if (r) return r;
        }
        return nil;
    }
    if ([obj isKindOfClass:[NSArray class]]) {
        for (id child in (NSArray *)obj) {
            id r = [self afv4_findValue:key inObject:child depth:depth + 1];
            if (r) return r;
        }
    }
    return nil;
}

- (void)handleSupportAgriIndexResponse:(id)response {
    // 证据：-[AntForestManager handleSupportAgriIndexResponse:] @ 0x67680（6148B，432 行伪代码）
    //   1) supportAgriIndexSentAt = 0；
    //   2) info = find("supportAgriInfo")；非字典 → markDone(supportAgriDoneDate)；
    //   3) activity = info["activity"]；非字典 → markDone；
    //   4) periodId/status/drawActivityId 取 activity 的 periodId/status/drawActivityId；
    //   5) periodId 空或 status∈{FINISHED,END,CLOSED} → markDone；
    //   6) personal.stages 里 claimable==YES 且 stageId 非空者收集；
    //      第 i 个在 (i+1)*1.2s 后发 claimSupportAgriReward（medal=badge.badgeDisplayInfo.medalName，
    //      reward=badge.badgeDisplayInfo.rewardManureAmount）；
    //   7) drawActivityId 非空 → max(1.6, 1.6 + count*1.25)s 后发 enterDrawActivityantorchard；
    //      否则当 claimable 数为 0 → markDone。
    AntForestManager *manager = [AntForestManager sharedInstance];
    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    NSString *day = [self today];
    self.supportAgriIndexSentAt = 0;

    if (![response isKindOfClass:[NSDictionary class]]) {
        [manager recordStage:@"v4 插件 · 助农回包不是字典"];
        [defaults setObject:day forKey:@"supportAgriDoneDate"];
        return;
    }
    id info = [self afv4_findValue:@"supportAgriInfo" inObject:response depth:0];
    if (![info isKindOfClass:[NSDictionary class]]) {
        [manager recordStage:@"v4 插件 · 助农 supportAgriInfo 缺失"];
        [defaults setObject:day forKey:@"supportAgriDoneDate"];
        return;
    }
    id activity = [(NSDictionary *)info objectForKey:@"activity"];
    if (![activity isKindOfClass:[NSDictionary class]]) {
        [manager recordStage:@"v4 插件 · 助农 activity 缺失"];
        [defaults setObject:day forKey:@"supportAgriDoneDate"];
        return;
    }
    NSString *periodId = [[activity objectForKey:@"periodId"] description] ?: @"";
    NSString *status = [[activity objectForKey:@"status"] description] ?: @"";
    NSString *drawActivityId = [[activity objectForKey:@"drawActivityId"] description] ?: @"";
    [manager recordStage:[NSString stringWithFormat:@"芭芭农场 · 助农：periodId=%@ status=%@ 刮卡活动=%@",
                           periodId, status, drawActivityId]];

    if (!periodId.length || [status isEqualToString:@"FINISHED"] ||
        [status isEqualToString:@"END"] || [status isEqualToString:@"CLOSED"]) {
        [manager recordStage:@"v4 插件 · 助农周期已结束"];
        [defaults setObject:day forKey:@"supportAgriDoneDate"];
        return;
    }
    self.supportAgriPeriodId = periodId;
    self.supportAgriDrawActivityId = drawActivityId.length ? drawActivityId : nil;

    id personal = [(NSDictionary *)info objectForKey:@"personal"];
    id stages = [personal isKindOfClass:[NSDictionary class]] ? [personal objectForKey:@"stages"] : nil;
    NSMutableArray *claimables = [NSMutableArray array];
    if ([stages isKindOfClass:[NSArray class]]) {
        for (id stage in (NSArray *)stages) {
            if (![stage isKindOfClass:[NSDictionary class]]) continue;
            id claimable = [(NSDictionary *)stage objectForKey:@"claimable"];
            BOOL ok = [claimable respondsToSelector:@selector(boolValue)] ? [claimable boolValue] : NO;
            if (!ok) continue;
            NSString *stageId = [[stage objectForKey:@"stageId"] description] ?: @"";
            if (stageId.length) [claimables addObject:stage];
        }
    }
    if (claimables.count) {
        [manager recordStage:[NSString stringWithFormat:@"芭芭农场 · 助农：待领证书 %lu 个，逐个领取中", (unsigned long)claimables.count]];
    }
    for (NSUInteger i = 0; i < claimables.count; i++) {
        NSDictionary *stage = claimables[i];
        NSString *stageId = [[stage objectForKey:@"stageId"] description] ?: @"";
        id badge = [stage objectForKey:@"badge"];
        id display = [badge isKindOfClass:[NSDictionary class]] ? [badge objectForKey:@"badgeDisplayInfo"] : nil;
        NSString *medal = [display isKindOfClass:[NSDictionary class]] ? [[display objectForKey:@"medalName"] description] : @"";
        NSInteger reward = [display isKindOfClass:[NSDictionary class]] ? [[display objectForKey:@"rewardManureAmount"] integerValue] : 0;
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)((i + 1) * 1.2 * NSEC_PER_SEC)),
                       dispatch_get_main_queue(), ^{
            [self afv4_sendSupportAgriClaimPeriod:periodId stage:stageId medal:medal ?: @"" reward:reward];
        });
    }
    if (!drawActivityId.length) {
        if (!claimables.count) {
            [manager recordStage:@"v4 插件 · 助农无奖可领、无刮卡"];
            [defaults setObject:day forKey:@"supportAgriDoneDate"];
        }
        return;
    }
    double delay = 1.6 + (double)claimables.count * 1.25;
    if (delay < 1.6) delay = 1.6;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(delay * NSEC_PER_SEC)),
                   dispatch_get_main_queue(), ^{
        [self afv4_sendSupportAgriEnterDraw:drawActivityId];
    });
}

- (void)afv4_sendSupportAgriClaimPeriod:(NSString *)periodId stage:(NSString *)stageId
                                  medal:(NSString *)medal reward:(NSInteger)reward {
    // 证据：afpSendSupportAgriClaimPeriod:stage:medal:reward: @ 0x69080（1196B）
    //   operationType=com.alipay.antorchard.claimSupportAgriReward，source=ch_appcenter__chsub_commonapp，
    //   requestData={periodId,requestType:NORMAL,sceneCode:ORCHARD,source,stageId,version}，callbackId 尾标 _sac；
    //   发送前 supportAgriClaimSentAt = now。
    AntForestManager *manager = [AntForestManager sharedInstance];
    if (!manager.farmBridge || !periodId.length || !stageId.length) return;
    NSString *url = [self afv4_sceneUrlForSceneCode:@"ORCHARD" bridge:manager.farmBridge];
    NSString *uid = manager.myUserId.length ? manager.myUserId : @"0";
    NSDictionary *request = @{@"periodId": periodId,
                              @"requestType": @"NORMAL",
                              @"sceneCode": @"ORCHARD",
                              @"source": @"ch_appcenter__chsub_commonapp",
                              @"stageId": stageId,
                              @"version": kAFV4OrchardVersion};
    NSString *requestJSON = AFV4JSONString(request);
    NSString *message = [NSString stringWithFormat:
        @"[{\"handlerName\":\"rpc\",\"data\":{\"operationType\":\"com.alipay.antorchard.claimSupportAgriReward\","
         "\"showError\":false,\"showLoading\":false,"
         "\"headers\":{\"source\":\"ch_appcenter__chsub_commonapp\",\"ags-source\":\"ch_appcenter__chsub_commonapp\"},"
         "\"requestData\":%@,\"getResponse\":true},"
         "\"callbackId\":\"rpc_%@.%@_sac\"}]", requestJSON, uid, AFV4Random15()];
    self.supportAgriClaimSentAt = [[NSDate date] timeIntervalSince1970];
    [manager safeFlushBridge:manager.farmBridge message:message url:url];
    [manager recordStage:[NSString stringWithFormat:@"v4 插件 · 助农领奖 stage=%@ 奖章=%@ 肥料=%ld",
                          stageId, medal ?: @"", (long)reward]];
}

- (void)afv4_sendSupportAgriEnterDraw:(NSString *)activityId {
    // 证据：afpSendSupportAgriEnterDraw: @ 0x6952c（832B）
    //   operationType=com.alipay.antiepdrawprod.enterDrawActivityantorchard，headers.source=antorchard，
    //   requestData={activityId,requestType:NORMAL,sceneCode:ORCHARD_GOODS_DRAW,source:antorchard,version}，
    //   callbackId 尾标 _saenter；发送后 drawSentAt=now、drawRounds=0。
    AntForestManager *manager = [AntForestManager sharedInstance];
    if (!manager.farmBridge || !activityId.length) return;
    NSString *url = [self afv4_sceneUrlForSceneCode:@"ORCHARD_GOODS_DRAW" bridge:manager.farmBridge];
    NSString *uid = manager.myUserId.length ? manager.myUserId : @"0";
    NSDictionary *request = @{@"activityId": activityId,
                              @"requestType": @"NORMAL",
                              @"sceneCode": @"ORCHARD_GOODS_DRAW",
                              @"source": @"antorchard",
                              @"version": kAFV4OrchardVersion};
    NSString *requestJSON = AFV4JSONString(request);
    NSString *message = [NSString stringWithFormat:
        @"[{\"handlerName\":\"rpc\",\"data\":{\"operationType\":\"com.alipay.antiepdrawprod.enterDrawActivityantorchard\","
         "\"showError\":false,\"showLoading\":false,"
         "\"headers\":{\"source\":\"antorchard\",\"ags-source\":\"antorchard\"},"
         "\"requestData\":%@,\"getResponse\":true},"
         "\"callbackId\":\"rpc_%@.%@_saenter\"}]", requestJSON, uid, AFV4Random15()];
    self.supportAgriDrawSentAt = [[NSDate date] timeIntervalSince1970];
    self.supportAgriDrawRounds = 0;
    [manager safeFlushBridge:manager.farmBridge message:message url:url];
    [manager recordStage:@"芭芭农场 · 助农刮卡：进入刮卡活动（enterDrawActivityantorchard）"];
}

#pragma mark - 助农刮卡回包 + 批量/单次抽奖

- (void)afv4_logSupportAgriPrize:(id)prize {
    // 证据：afpLogSupportAgriPrize: @ 0x69f3c（500B）：prizeName + prizeNum 记日志。
    if (![prize isKindOfClass:[NSDictionary class]]) return;
    NSString *name = [[(NSDictionary *)prize objectForKey:@"prizeName"] description] ?: @"";
    NSInteger num = [[(NSDictionary *)prize objectForKey:@"prizeNum"] integerValue];
    [[AntForestManager sharedInstance] recordStage:[NSString stringWithFormat:
        @"v4 插件 · 助农奖品 %@ × %ld", name, (long)num]];
}

- (void)handleSupportAgriDrawResponse:(id)response {
    // 证据：-[AntForestManager handleSupportAgriDrawResponse:] @ 0x6a130（2396B，198 行伪代码）
    //   1) drawSentAt = 0；
    //   2) drawAsset = find("drawAsset")；balance = int(drawAsset["blance"] ?: drawAsset["balance"])，
    //      写 supportAgriDrawBalance；
    //   3) drawResultList = find("drawResultList")，prizeVO = find("prizeVO")；
    //      列表非空 → 逐项找 prizeVO 后 logPrize；否则 prizeVO 是字典 → logPrize；否则 balance>0 → recordStage；
    //   4) activityId = supportAgriDrawActivityId；若非空且 balance>0 且 drawRounds<20：
    //      drawRounds++，0.9s 后 balance>4 ? batchDraw(times:5) : singleDraw；
    //   5) 否则写 supportAgriDoneDate 并 recordStage。
    AntForestManager *manager = [AntForestManager sharedInstance];
    self.supportAgriDrawSentAt = 0;
    id drawAsset = [self afv4_findValue:@"drawAsset" inObject:response depth:0];
    NSInteger balance = 0;
    if ([drawAsset isKindOfClass:[NSDictionary class]]) {
        id b = [(NSDictionary *)drawAsset objectForKey:@"blance"] ?: [(NSDictionary *)drawAsset objectForKey:@"balance"];
        balance = [b respondsToSelector:@selector(integerValue)] ? [b integerValue] : 0;
    }
    self.supportAgriDrawBalance = balance;

    id drawResultList = [self afv4_findValue:@"drawResultList" inObject:response depth:0];
    id prizeVO = [self afv4_findValue:@"prizeVO" inObject:response depth:0];
    if ([drawResultList isKindOfClass:[NSArray class]] && [(NSArray *)drawResultList count]) {
        for (id item in (NSArray *)drawResultList) {
            id prize = [self afv4_findValue:@"prizeVO" inObject:item depth:0] ?: item;
            if ([prize isKindOfClass:[NSDictionary class]]) [self afv4_logSupportAgriPrize:prize];
        }
    } else if ([prizeVO isKindOfClass:[NSDictionary class]]) {
        [self afv4_logSupportAgriPrize:prizeVO];
    } else if (balance > 0) {
        [manager recordStage:[NSString stringWithFormat:@"v4 插件 · 助农刮卡余额 %ld", (long)balance]];
    }

    NSString *activityId = self.supportAgriDrawActivityId ?: @"";
    if (activityId.length && balance > 0 && self.supportAgriDrawRounds < 20) {
        self.supportAgriDrawRounds += 1;
        BOOL hasMore = balance > 4;
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.9 * NSEC_PER_SEC)),
                       dispatch_get_main_queue(), ^{
            if (self.supportAgriDrawRounds > 20) return; // 二次保护
            if (hasMore) [self afv4_sendSupportAgriBatchDraw:activityId times:5];
            else [self afv4_sendSupportAgriSingleDraw:activityId];
        });
        return;
    }
    [[NSUserDefaults standardUserDefaults] setObject:[self today] forKey:@"supportAgriDoneDate"];
    [manager recordStage:[NSString stringWithFormat:@"v4 插件 · 助农刮卡结束（余额 %ld）", (long)balance]];
}

- (void)afv4_sendSupportAgriBatchDraw:(NSString *)activityId times:(NSInteger)times {
    // 证据：afpSendSupportAgriBatchDraw:times: @ 0x6986c（928B）
    //   需 farmBridge、activityId、times>0；op com.alipay.antiepdrawprod.batchDrawantorchard，headers antorchard，
    //   request {activityId,requestType:NORMAL,sceneCode:ORCHARD_GOODS_DRAW,source:antorchard,times,version}，
    //   尾标 _sabatch；发前 drawSentAt=now。
    AntForestManager *manager = [AntForestManager sharedInstance];
    if (!manager.farmBridge || !activityId.length || times <= 0) return;
    NSString *url = [self afv4_sceneUrlForSceneCode:@"ORCHARD_GOODS_DRAW" bridge:manager.farmBridge];
    NSString *uid = manager.myUserId.length ? manager.myUserId : @"0";
    NSDictionary *request = @{@"activityId": activityId,
                              @"requestType": @"NORMAL",
                              @"sceneCode": @"ORCHARD_GOODS_DRAW",
                              @"source": @"antorchard",
                              @"times": @(times),
                              @"version": kAFV4OrchardVersion};
    NSString *requestJSON = AFV4JSONString(request);
    NSString *message = [NSString stringWithFormat:
        @"[{\"handlerName\":\"rpc\",\"data\":{\"operationType\":\"com.alipay.antiepdrawprod.batchDrawantorchard\","
         "\"showError\":false,\"showLoading\":false,"
         "\"headers\":{\"source\":\"antorchard\",\"ags-source\":\"antorchard\"},"
         "\"requestData\":%@,\"getResponse\":true},"
         "\"callbackId\":\"rpc_%@.%@_sabatch\"}]", requestJSON, uid, AFV4Random15()];
    self.supportAgriDrawSentAt = [[NSDate date] timeIntervalSince1970];
    [manager safeFlushBridge:manager.farmBridge message:message url:url];
    [manager recordStage:[NSString stringWithFormat:@"芭芭农场 · 助农刮卡：连刮 %ld 次（batchDrawantorchard）", (long)times]];
}

- (void)afv4_sendSupportAgriSingleDraw:(NSString *)activityId {
    // 证据：afpSendSupportAgriSingleDraw: @ 0x69c0c（816B）
    //   op com.alipay.antiepdrawprod.drawantorchard，headers antorchard，
    //   request {activityId,requestType:NORMAL,sceneCode:ORCHARD_GOODS_DRAW,source:antorchard,version}，
    //   尾标 _sadraw；发前 drawSentAt=now。
    AntForestManager *manager = [AntForestManager sharedInstance];
    if (!manager.farmBridge || !activityId.length) return;
    NSString *url = [self afv4_sceneUrlForSceneCode:@"ORCHARD_GOODS_DRAW" bridge:manager.farmBridge];
    NSString *uid = manager.myUserId.length ? manager.myUserId : @"0";
    NSDictionary *request = @{@"activityId": activityId,
                              @"requestType": @"NORMAL",
                              @"sceneCode": @"ORCHARD_GOODS_DRAW",
                              @"source": @"antorchard",
                              @"version": kAFV4OrchardVersion};
    NSString *requestJSON = AFV4JSONString(request);
    NSString *message = [NSString stringWithFormat:
        @"[{\"handlerName\":\"rpc\",\"data\":{\"operationType\":\"com.alipay.antiepdrawprod.drawantorchard\","
         "\"showError\":false,\"showLoading\":false,"
         "\"headers\":{\"source\":\"antorchard\",\"ags-source\":\"antorchard\"},"
         "\"requestData\":%@,\"getResponse\":true},"
         "\"callbackId\":\"rpc_%@.%@_sadraw\"}]", requestJSON, uid, AFV4Random15()];
    self.supportAgriDrawSentAt = [[NSDate date] timeIntervalSince1970];
    [manager safeFlushBridge:manager.farmBridge message:message url:url];
    [manager recordStage:@"芭芭农场 · 助农刮卡：单刮 1 次（drawantorchard）"];
}

#pragma mark - 轮次 / 森林受限 / 做面包回包

- (void)beginRound {
    // 证据：-[AFV4Modules beginRound] @ 0xe5478（68B）：
    //   __forestRestricted = 0; _sLastOp = nil; _sLastOpAt = 0;
    _forestRestricted = NO;
    @synchronized([AFV4Modules class]) {
        sLastOp = nil;
        sLastOpAt = 0;
    }
}

- (void)markForestRestricted:(NSString *)reason {
    // 二进制里没有 setForestRestricted:，只直接写 ivar（见头文件 readonly 说明）。
    _forestRestricted = YES;
    [[AntForestManager sharedInstance] recordStage:[NSString stringWithFormat:
        @"v4 插件 · 森林受限：%@", reason.length ? reason : @"unknown"]];
}

- (void)handleMakeSnackResponse:(id)response {
    // 证据：-[AFV4Modules handleMakeSnackResponse:] @ 0x6c058（1408B / 67 行）：
    //   rc = string(find("resultCode")(0x142ae8))、memo = string(find("memo")(0x1436c8))、
    //   n = int(find("snackCount")(0x1460c8))，n<1 时取 makeSnackPlannedCount；
    //   ok = rc=="100"(0x145408) || rc=="SUCCESS"(0x142ac8) || (memo 为 cf_bR) || (n>0 && memo.length==0)；
    //   成功分支先取 makeSnackCostFood，再打「…制作面包 %ld 片，消耗饲料 %ldg」(0x1460e8)，
    //   失败分支打「…做面包未通过 code=%@ memo=%@」(0x146108)；
    //   最后**无条件** setObject:_getCurrentDateString() forKey:"makeSnackDoneDate"(0x145f08)（每天只烤一次）。
    if (![response isKindOfClass:[NSDictionary class]]) return;
    AntForestManager *manager = [AntForestManager sharedInstance];
    NSString *rc = AFV4StringOf([self afv4_findValue:@"resultCode" inObject:response depth:0]) ?: @"";
    NSString *memo = AFV4StringOf([self afv4_findValue:@"memo" inObject:response depth:0]) ?: @"";
    id countValue = [self afv4_findValue:@"snackCount" inObject:response depth:0];
    NSInteger n = [countValue respondsToSelector:@selector(integerValue)] ? [countValue integerValue] : 0;
    if (n < 1) n = self.makeSnackPlannedCount;

    BOOL ok = ([rc isEqualToString:@"100"] || [rc isEqualToString:@"SUCCESS"] ||
               (n > 0 && memo.length == 0));
    if (ok) {
        NSInteger cost = n * self.makeSnackCostFood;
        [manager recordStage:[NSString stringWithFormat:
            @"芭芭农场 · 小鸡厨房🍞 制作面包 %ld 片，消耗饲料 %ldg", (long)n, (long)cost]];
    } else {
        [manager recordStage:[NSString stringWithFormat:
            @"芭芭农场 · 小鸡厨房：做面包未通过 code=%@ memo=%@", rc, memo]];
    }
    self.makeSnackSentAt = 0;
    [[NSUserDefaults standardUserDefaults] setObject:[self today] forKey:@"makeSnackDoneDate"];
}

@end
