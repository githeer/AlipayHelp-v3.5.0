//
//  AFManorModule.m
//  alipayHelp 3.5.9 — 蚂蚁庄园模块
//
//  每条 flow 的 operation / 请求体 / 判定字段，全部按 Sesame-M 的
//  model/task/antFarm/AntFarmRpcCall.java（VERSION = "1.8.2302070202.46"）与
//  model/task/antFarm/AntFarm.java 的实际调用抄录；括号里是上游行号，便于复核。
//

#import "AFManorModule.h"
#import "AFRpcGateway.h"
#import "AntForestManager.h"
#include <stdint.h>
#include <stdlib.h>
#include <string.h>

static NSString *const kAFManorVersion = @"1.8.2302070202.46";
static NSString *const kAFManorTag = @"manor";

#pragma mark - 开关表

// 默认值取保守口径：签到/收鸡蛋是纯只读式动作，默认开；其余默认关，由用户在抽屉柜里显式打开。
static NSArray<NSDictionary *> *AFManorTable(void) {
    static NSArray<NSDictionary *> *table = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        table = @[
            @{@"key": @"enableManorSign", @"section": @"收成与日常",
              @"title": @"每日签到", @"detail": @"打开庄园后自动完成每日签到", @"on": @YES},
            @{@"key": @"enableManorHarvest", @"section": @"收成与日常",
              @"title": @"收取爱心鸡蛋", @"detail": @"harvestProduce，BenevolenceScore ≥ 1 才发", @"on": @YES},
            @{@"key": @"enableManorGift", @"section": @"收成与日常",
              @"title": @"收麦子", @"detail": @"acceptGift，背包放得下才发", @"on": @NO},
            @{@"key": @"enableManorToolAward", @"section": @"收成与日常",
              @"title": @"工具任务领奖", @"detail": @"listToolTaskDetails → receiveToolTaskReward", @"on": @NO},

            @{@"key": @"enableManorDrawMachine", @"section": @"抽奖与宝箱",
              @"title": @"装扮抽抽乐", @"detail": @"每日抽奖机 + IP 抽奖机各抽一次", @"on": @NO},
            @{@"key": @"enableManorGameCenter", @"section": @"抽奖与宝箱",
              @"title": @"小鸡乐园宝箱", @"detail": @"queryGameList 查到 quotaCanUse 才开", @"on": @NO},

            @{@"key": @"enableManorKitchen", @"section": @"小鸡乐园",
              @"title": @"小鸡厨房", @"detail": @"领食材 / 爱心食材店 / 做饭 / 收厨余", @"on": @NO},
            @{@"key": @"enableManorGameScore", @"section": @"小鸡乐园",
              @"title": @"游戏改分", @"detail": @"星星球·登山赛·飞行赛·揍小鸡，每轮最多 3 局", @"on": @NO},

            @{@"key": @"enableManorCompetition", @"section": @"赛季与排位",
              @"title": @"爱心鸡结号赛季领奖", @"detail": @"等级奖励 + 竞赛任务奖励", @"on": @NO},
        ];
    });
    return table;
}

#pragma mark - 小工具

static NSMutableDictionary *AFManorBody(NSString *source, NSString *requestType) {
    return [NSMutableDictionary dictionaryWithDictionary:@{
        @"requestType": requestType.length ? requestType : @"NORMAL",
        @"sceneCode": @"ANTFARM",
        @"source": source.length ? source : @"H5",
        @"version": kAFManorVersion,
    }];
}

static NSDictionary *AFManorDictionaryOf(id obj) {
    return [obj isKindOfClass:[NSDictionary class]] ? (NSDictionary *)obj : nil;
}

static NSArray *AFManorArrayOf(id obj) {
    return [obj isKindOfClass:[NSArray class]] ? (NSArray *)obj : nil;
}

static NSInteger AFManorIntOf(id obj, NSInteger fallback) {
    if ([obj respondsToSelector:@selector(integerValue)]) return [obj integerValue];
    return fallback;
}

static NSString *AFManorStringOf(id obj) {
    if ([obj isKindOfClass:[NSString class]]) return (NSString *)obj;
    // NSNull 的 description 是 "<null>"，直接发进报文会被服务端当成真实 id。
    if (obj == nil || [obj isKindOfClass:[NSNull class]]) return @"";
    return [obj description];
}

/// 服务端「今天没得做」的文案：不是故障，打 ⓘ 而不是 ✖，免得日志里一片红。
static BOOL AFManorSkippableText(NSString *text) {
    if (!text.length) return NO;
    for (NSString *word in @[@"功能未开启", @"次数不足", @"已用完", @"未开启", @"已满", @"无剩余", @"已领完"]) {
        if ([text rangeOfString:word].location != NSNotFound) return YES;
    }
    return NO;
}

// Sesame-M：uuid = UUID 四段各取后半段拼接（每段 8 hex → 取 4 个），md5 = 该串的小写 MD5
// （AntFarmRpcCall.getUuid()/getMD5()）。取错位置服务端校验 md5 会直接判改分无效。
// Java 是 UUID.toString().split("-") 的 5 段各取后一半：8/4/4/4/12 → 4/2/2/2/6，共 16 字符。
/// finishTask 的 outBizNo 需要 8 位随机十六进制（AntFarmRpcCall.finishTask）。
/// 抽抽乐「去 XX 逛一逛 15s」这类浏览任务：森林寻宝那边（silentlyPrefetchTaskUrl）的做法是
/// 先把任务 jumpUrl 在离屏 WebView 里真加载一次（服务端按页面访问记时），再按标题里的秒数等够
/// 才申报。这里搬同一套，仅当任务项真的带 url 字段时才用。
static WKWebView *sAFManorSilentWebView = nil;

static void AFManorSilentPrefetch(NSString *jumpUrl) {
    if (!jumpUrl.length) return;
    NSString *cleanUrl = jumpUrl;
    if ([jumpUrl containsString:@"url="]) {
        NSRange r = [jumpUrl rangeOfString:@"url="];
        NSString *sub = [jumpUrl substringFromIndex:r.location + 4];
        NSRange amp = [sub rangeOfString:@"&"];
        NSString *candidate = (amp.location != NSNotFound) ? [sub substringToIndex:amp.location] : sub;
        NSString *dec = [candidate stringByRemovingPercentEncoding] ?: candidate;
        if ([dec hasPrefix:@"http://"] || [dec hasPrefix:@"https://"]) cleanUrl = dec;
        else cleanUrl = [sub stringByRemovingPercentEncoding] ?: sub;
    }
    if (!([cleanUrl hasPrefix:@"http://"] || [cleanUrl hasPrefix:@"https://"])) return;

    NSURL *reqUrl = [NSURL URLWithString:cleanUrl];
    if (!reqUrl) return;
    NSMutableURLRequest *req = [NSMutableURLRequest requestWithURL:reqUrl
                                                      cachePolicy:NSURLRequestReloadIgnoringLocalCacheData
                                                  timeoutInterval:8.0];
    NSString *ua = @"Mozilla/5.0 (iPhone; CPU iPhone OS 16_2 like Mac OS X) AppleWebKit/605.1.15 "
                   @"(KHTML, like Gecko) Mobile/15E148 Nebula AlipayDefined(nt:WIFI) "
                   @"AliApp(AP/12.12.16.6000) AlipayClient/12.12.16.6000 Language/zh-Hans";
    [req setValue:ua forHTTPHeaderField:@"User-Agent"];
    [[[NSURLSession sharedSession] dataTaskWithRequest:req
                                   completionHandler:^(__unused NSData *d, __unused NSURLResponse *res, __unused NSError *err) {}] resume];

    dispatch_async(dispatch_get_main_queue(), ^{
        @try {
            if (!sAFManorSilentWebView) {
                WKWebViewConfiguration *config = [[WKWebViewConfiguration alloc] init];
                config.applicationNameForUserAgent = @"Nebula AliApp(AP/12.12.16.6000) AlipayClient/12.12.16.6000";
                sAFManorSilentWebView = [[WKWebView alloc] initWithFrame:CGRectMake(0, 0, 1, 1) configuration:config];
                sAFManorSilentWebView.customUserAgent = ua;
                sAFManorSilentWebView.alpha = 0.01;
                sAFManorSilentWebView.hidden = YES;
            }
            [sAFManorSilentWebView loadRequest:req];
        } @catch (NSException *e) {}
    });
}

/// 从标题里读停留秒数：「逛一逛 15s」「浏览30s」→ 15/30；没有就返回 0。

/// 任务项里的跳转链可能不在顶层：森林任务那边就是挂在 `bizInfo`（服务端下发的是 JSON 字符串）
/// 的 `taskJumpUrl` 上（AntForestTask.java:611 的判据）。这里把顶层与 bizInfo/taskExt/extra 里
/// 的候选键都扫一遍，取第一个 http(s) 链接。
static NSString *AFManorTaskJumpURL(NSDictionary *task) {
    if (![task isKindOfClass:[NSDictionary class]]) return nil;
    NSArray *keys = @[@"jumpUrl", @"taskJumpUrl", @"taskUrl", @"url", @"appUrl", @"targetUrl"];
    NSMutableArray *pools = [NSMutableArray arrayWithObject:task];
    for (NSString *wrap in @[@"bizInfo", @"taskExt", @"extra", @"extInfo"]) {
        id v = task[wrap];
        if ([v isKindOfClass:[NSDictionary class]]) {
            [pools addObject:v];
        } else if ([v isKindOfClass:[NSString class]] && [v length]) {
            NSData *d = [v dataUsingEncoding:NSUTF8StringEncoding];
            id parsed = d ? [NSJSONSerialization JSONObjectWithData:d options:0 error:NULL] : nil;
            if ([parsed isKindOfClass:[NSDictionary class]]) [pools addObject:parsed];
        }
    }
    for (NSDictionary *pool in pools) {
        for (NSString *k in keys) {
            NSString *v = AFManorStringOf(pool[k]);
            if ([v hasPrefix:@"http://"] || [v hasPrefix:@"https://"] || [v containsString:@"url="]) {
                return v;
            }
        }
    }
    return nil;
}

static NSInteger AFManorSecondsInTitle(NSString *title) {
    if (!title.length) return 0;
    static NSRegularExpression *re = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        re = [NSRegularExpression regularExpressionWithPattern:@"(\\d{1,3})\\s*(s|S|秒)"
                                                      options:0
                                                        error:NULL];
    });
    NSTextCheckingResult *m = [re firstMatchInString:title options:0 range:NSMakeRange(0, title.length)];
    if (!m) return 0;
    NSString *num = [title substringWithRange:[m rangeAtIndex:1]];
    NSInteger sec = num.integerValue;
    return (sec > 0 && sec <= 120) ? sec : 0;
}

static NSString *AFManorRandomHex8(void) {
    static const char *pool = "0123456789abcdef";
    char buf[9];
    for (int i = 0; i < 8; i++) buf[i] = pool[arc4random_uniform(16)];
    buf[8] = 0;
    return [NSString stringWithUTF8String:buf];
}

/// 「消耗饲料换机会」这类任务：一次任务要重复消耗 N 次，上游按 rightsTimesLimit 连发 doFarmTask。
/// 判据照抄上游 AntFarm.doFarmDrawTask：taskId 含 EXCHANGE / FKDWChuodong / GYG2，或等于 jiatingdongrirongrongwu。
static BOOL AFManorDrawTaskNeedsMultiSend(NSString *taskId) {
    if (!taskId.length) return NO;
    if ([taskId isEqualToString:@"jiatingdongrirongrongwu"]) return YES;
    return [taskId containsString:@"EXCHANGE"]
        || [taskId containsString:@"FKDWChuodong"]
        || [taskId containsString:@"GYG2"];
}

static NSString *AFManorUuid(void) {
    NSString *raw = [[NSUUID UUID].UUIDString stringByReplacingOccurrencesOfString:@"-" withString:@""];
    // 每段在 raw 里的起始位置与段长（对应 8-4-4-4-12）；取每段后半。
    static const NSUInteger starts[5] = {0, 8, 12, 16, 20};
    static const NSUInteger lens[5] = {8, 4, 4, 4, 12};
    NSMutableString *out = [NSMutableString stringWithCapacity:16];
    for (NSInteger i = 0; i < 5; i++) {
        NSUInteger half = lens[i] / 2;
        NSRange r = NSMakeRange(starts[i] + half, half);
        if (NSMaxRange(r) <= raw.length) [out appendString:[raw substringWithRange:r]];
    }
    return out;
}

// 自带 MD5（RFC 1321）：不引 CommonCrypto，避免给动态库新增 libcommonCrypto 链接依赖。
// 算法与 Sesame-M AntFarmRpcCall.getMD5() 一致：uuid 的 UTF-8 字节做标准 MD5，输出小写 hex。
static inline uint32_t AFManorRotl(uint32_t x, uint32_t c) {
    return (x << c) | (x >> (32 - c));
}

static NSString *AFManorMD5(NSString *input) {
    if (!input.length) return @"";
    static const uint32_t kK[64] = {
        0xd76aa478, 0xe8c7b756, 0x242070db, 0xc1bdceee, 0xf57c0faf, 0x4787c62a, 0xa8304613, 0xfd469501,
        0x698098d8, 0x8b44f7af, 0xffff5bb1, 0x895cd7be, 0x6b901122, 0xfd987193, 0xa679438e, 0x49b40821,
        0xf61e2562, 0xc040b340, 0x265e5a51, 0xe9b6c7aa, 0xd62f105d, 0x02441453, 0xd8a1e681, 0xe7d3fbc8,
        0x21e1cde6, 0xc33707d6, 0xf4d50d87, 0x455a14ed, 0xa9e3e905, 0xfcefa3f8, 0x676f02d9, 0x8d2a4c8a,
        0xfffa3942, 0x8771f681, 0x6d9d6122, 0xfde5380c, 0xa4beea44, 0x4bdecfa9, 0xf6bb4b60, 0xbebfbc70,
        0x289b7ec6, 0xeaa127fa, 0xd4ef3085, 0x04881d05, 0xd9d4d039, 0xe6db99e5, 0x1fa27cf8, 0xc4ac5665,
        0xf4292244, 0x432aff97, 0xab9423a7, 0xfc93a039, 0x655b59c3, 0x8f0ccc92, 0xffeff47d, 0x85845dd1,
        0x6fa87e4f, 0xfe2ce6e0, 0xa3014314, 0x4e0811a1, 0xf7537e82, 0xbd3af235, 0x2ad7d2bb, 0xeb86d391,
    };
    static const uint32_t kS[64] = {
        7, 12, 17, 22, 7, 12, 17, 22, 7, 12, 17, 22, 7, 12, 17, 22,
        5, 9, 14, 20, 5, 9, 14, 20, 5, 9, 14, 20, 5, 9, 14, 20,
        4, 11, 16, 23, 4, 11, 16, 23, 4, 11, 16, 23, 4, 11, 16, 23,
        6, 10, 15, 21, 6, 10, 15, 21, 6, 10, 15, 21, 6, 10, 15, 21,
    };

    const char *utf8 = input.UTF8String;
    size_t len = strlen(utf8);
    size_t padded = ((len + 8) / 64 + 1) * 64;
    uint8_t *buf = (uint8_t *)calloc(padded, 1);
    if (!buf) return @"";
    memcpy(buf, utf8, len);
    buf[len] = 0x80;
    uint64_t bits = (uint64_t)len * 8;
    memcpy(buf + padded - 8, &bits, 8);   // 小端设备（arm64）上等价于 LE 写入

    uint32_t a0 = 0x67452301, b0 = 0xefcdab89, c0 = 0x98badcfe, d0 = 0x10325476;
    for (size_t off = 0; off < padded; off += 64) {
        uint32_t m[16];
        for (NSInteger i = 0; i < 16; i++) {
            const uint8_t *p = buf + off + i * 4;
            m[i] = (uint32_t)p[0] | ((uint32_t)p[1] << 8) | ((uint32_t)p[2] << 16) | ((uint32_t)p[3] << 24);
        }
        uint32_t A = a0, B = b0, C = c0, D = d0;
        for (NSInteger i = 0; i < 64; i++) {
            uint32_t F = 0;
            NSInteger g = 0;
            if (i < 16) { F = (B & C) | (~B & D); g = i; }
            else if (i < 32) { F = (D & B) | (~D & C); g = (5 * i + 1) % 16; }
            else if (i < 48) { F = B ^ C ^ D; g = (3 * i + 5) % 16; }
            else { F = C ^ (B | ~D); g = (7 * i) % 16; }
            uint32_t tmp = D;
            D = C;
            C = B;
            B = B + AFManorRotl(F + A + kK[i] + m[g], kS[i]);
            A = tmp;
        }
        a0 += A; b0 += B; c0 += C; d0 += D;
    }
    free(buf);

    NSMutableString *out = [NSMutableString stringWithCapacity:32];
    for (NSInteger i = 0; i < 4; i++) {
        uint32_t v = 0;
        switch (i) {
            case 0: v = a0; break;
            case 1: v = b0; break;
            case 2: v = c0; break;
            default: v = d0; break;
        }
        for (NSInteger j = 0; j < 4; j++) {
            [out appendFormat:@"%02x", (unsigned int)((v >> (j * 8)) & 0xff)];
        }
    }
    return out;
}

#pragma mark - 模块

@interface AFManorModule ()
@property (nonatomic, strong) NSMutableDictionary<NSString *, NSNumber *> *switches;
@property (nonatomic, weak) id bridge;
@property (nonatomic, copy) NSString *bridgeURL;
@property (nonatomic, assign) BOOL running;
@property (nonatomic, assign) NSUInteger roundSeq;
// 从 enterFarm 回包里读到、供后续 flow 判断前置条件的两个状态：
//   benevolenceScore  —— 只有 ≥1 才有爱心鸡蛋可收（AntFarm.java:3953）
//   hasGiftRecord     —— subFarmVO 里有 giftRecord 才有麦子可收（AntFarm.java:4024）
@property (nonatomic, assign) NSInteger benevolenceScore;
@property (nonatomic, assign) BOOL hasGiftRecord;
// 自动轮次的冷却：manager 的 15s 体检会反复调 runAutoFlowsIfNeeded，
// 这里再兜一层 10 分钟，避免签到/收蛋这类一天一次的动作被反复发。
@property (nonatomic, assign) NSTimeInterval lastAutoRunAt;
// 当前 bridge 能不能真正收发庄园 RPC：在「星星球」这类子页上绑到的 bridge 不回包，
// 拿不到 enterFarm 回包时就把整轮跳掉，别让每个 flow 各等 20 秒。
@property (nonatomic, assign) BOOL bridgeUsable;
// 跳过原因的去重日志：体检每 15 秒一次，同一个原因不能每轮都刷屏。
@property (nonatomic, strong) NSMutableDictionary<NSString *, NSNumber *> *onceLogMap;
// 抽抽乐两场（每日装扮 / 金豆 IP）的任务列表会重复出现同一条任务，
// 一轮里只处理一次；今天已经确认做不了的任务也不再每 10 分钟重试一遍。
@property (nonatomic, strong) NSMutableSet<NSString *> *drawSeen;
@property (nonatomic, strong) NSMutableDictionary<NSString *, NSNumber *> *drawSkip;
@end

// 私有方法前置声明：实现都写在本文件下方，先声明可避免旧 clang 把未声明的 selector
// 当成返回 id（在 ARC 下赋给 BOOL/NSInteger 会直接编译不过）。
@interface AFManorModule (Private)
- (void)runSteps:(NSArray<NSString *> *)steps index:(NSInteger)index;
- (void)performStep:(NSString *)name done:(void (^)(void))done;
- (void)send:(NSString *)operation
          body:(NSDictionary *)body
           tag:(NSString *)tag
          then:(void (^)(BOOL ok, NSDictionary *payload))then;
- (void)sendQuiet:(NSString *)operation
             body:(NSDictionary *)body
              tag:(NSString *)tag
             then:(void (^)(BOOL ok, NSDictionary *payload))then;
- (void (^)(void))onceGuard:(void (^)(void))done;
- (void)guardTimeout:(void (^)(void))once seconds:(double)seconds;
- (void)log:(NSString *)text;
- (void)logOnce:(NSString *)text key:(NSString *)key seconds:(NSTimeInterval)seconds;
- (BOOL)drawSkippedToday:(NSString *)key;
- (void)markDrawSkipped:(NSString *)key;
- (void)sendDoFarmTask:(NSString *)bizKey
             sceneCode:(NSString *)taskSceneCode
                   tag:(NSString *)tag
                  then:(void (^)(BOOL ok, NSDictionary *payload))then;
- (void)sendDoFarmTaskTimes:(NSInteger)times
                     bizKey:(NSString *)bizKey
                  sceneCode:(NSString *)taskSceneCode
                        tag:(NSString *)tag
                       then:(void (^)(BOOL ok, NSDictionary *payload))then;
- (NSString *)userId;
- (void)sendBatch:(NSArray<NSDictionary *> *)requests
            index:(NSInteger)index
             done:(void (^)(void))done;
- (void)flowSyncFarm:(void (^)(void))done;
- (void)flowSign:(void (^)(void))done;
- (void)flowHarvest:(void (^)(void))done;
- (void)flowGift:(void (^)(void))done;
- (void)flowToolAward:(void (^)(void))done;
- (void)flowDrawMachine:(void (^)(void))done;
- (void)flowGameCenter:(void (^)(void))done;
- (void)flowKitchen:(void (^)(void))done;
- (void)flowGameScore:(void (^)(void))done;
- (void)flowCompetition:(void (^)(void))done;
- (void)afterDailyDrawWithInfo:(NSDictionary *)dailyInfo done:(void (^)(void))done;
- (void)runCompetitionNow:(void (^)(void))once;
- (void)runDrawTasks:(NSString *)taskSceneCode then:(void (^)(void))then;
- (void)runDrawTaskAt:(NSUInteger)index
                queue:(NSArray *)queue
            sceneCode:(NSString *)taskSceneCode
                 done:(void (^)(void))done;
- (void)claimDrawTaskAward:(NSString *)taskId
                 awardType:(NSString *)awardType
                 sceneCode:(NSString *)taskSceneCode
                     title:(NSString *)title
                      then:(void (^)(void))then;
- (void)claimDrawTaskAward:(NSString *)taskId
                 awardType:(NSString *)awardType
                 sceneCode:(NSString *)taskSceneCode
                     title:(NSString *)title
                   attempt:(NSInteger)attempt
                      then:(void (^)(void))then;
- (void)repeatBrowseTask:(NSDictionary *)task
               sceneCode:(NSString *)taskSceneCode
                   round:(NSInteger)round
                    then:(void (^)(void))then;
- (void)queryDrawMachineOtherScenes:(NSString *)otherScenes
                              scene:(NSString *)scene
                               then:(void (^)(NSDictionary *info))then;
- (void)drawMachineScene:(NSString *)scene remaining:(NSInteger)remaining done:(void (^)(void))done;
- (void)drawOneChest:(NSInteger)quota remaining:(NSInteger)remaining done:(void (^)(void))done;
- (void)runGame:(NSArray<NSString *> *)games index:(NSInteger)index done:(void (^)(void))done;
- (void)runGameRound:(NSString *)game round:(NSInteger)round done:(void (^)(void))done;
- (NSInteger)randomScoreForGame:(NSString *)game;
@end

@implementation AFManorModule

+ (instancetype)shared {
    static AFManorModule *inst = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        inst = [[AFManorModule alloc] init];
    });
    return inst;
}

#pragma mark 抽屉柜

- (NSString *)moduleIdentifier {
    return @"manor";
}

- (NSString *)moduleTitle {
    return @"蚂蚁庄园";
}

- (instancetype)init {
    self = [super init];
    if (self) {
        _switches = [NSMutableDictionary dictionary];
        [self loadSwitchesFromDefaults];
    }
    return self;
}

#pragma mark 开关

- (void)loadSwitchesFromDefaults {
    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    for (NSDictionary *row in AFManorTable()) {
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
    NSArray *order = @[@"收成与日常", @"抽奖与宝箱", @"小鸡乐园", @"赛季与排位"];
    NSMutableArray *groups = [NSMutableArray arrayWithCapacity:order.count];
    for (NSString *section in order) {
        NSMutableArray *items = [NSMutableArray array];
        for (NSDictionary *row in AFManorTable()) {
            if (![row[@"section"] isEqualToString:section]) continue;
            [items addObject:@{@"key": row[@"key"],
                               @"title": row[@"title"],
                               @"detail": row[@"detail"]}];
        }
        if (items.count) {
            [groups addObject:@{@"section": section, @"items": items}];
        }
    }
    return groups;
}

- (NSString *)statusSummary {
    NSInteger on = 0;
    for (NSNumber *v in self.switches.allValues) {
        if (v.boolValue) on++;
    }
    return [NSString stringWithFormat:@"%ld 项已开 · bridge %@",
            (long)on, self.bridge ? @"已绑定" : @"未绑定"];
}

#pragma mark 运行入口

- (void)attachBridge:(id)bridge url:(NSString *)url {
    if (!bridge) return;
    if (bridge != self.bridge) {
        [[AFRpcGateway shared] cancelPendingWithTagPrefix:@"manor_"];
    }
    self.bridge = bridge;
    self.bridgeURL = url.length ? url : nil;
    // 换页面就重新试探一次：新 bridge 可能是庄园首页，也可能仍是子页。
    self.bridgeUsable = YES;
}

- (void)runAutoFlowsIfNeeded {
    BOOL anyOn = NO;
    NSMutableArray<NSString *> *onKeys = [NSMutableArray array];
    for (NSDictionary *row in AFManorTable()) {
        NSString *key = row[@"key"];
        if ([self switchOn:key]) {
            anyOn = YES;
            [onKeys addObject:key];
        }
    }
    if (!anyOn) {
        [self logOnce:@"庄园模块：抽屉柜里庄园的开关都是关的，自动轮次没有启动（去「模块抽屉柜 → 蚂蚁庄园」打开需要的项，或点「立即执行一次」）"
                  key:@"manor-off" seconds:1800];
        return;
    }
    // 庄园体检由 manager 每 15 秒触发一次；自动轮次必须自带长冷却，否则签到/收爱心蛋会连发。
    NSTimeInterval now = [[NSDate date] timeIntervalSince1970];
    if (self.lastAutoRunAt > 0 && now - self.lastAutoRunAt < 600) {
        NSInteger left = (NSInteger)(600 - (now - self.lastAutoRunAt));
        [self logOnce:[NSString stringWithFormat:@"庄园模块：上一轮刚跑过，冷却还剩 %ld 秒（开关：%@）",
                        (long)left, [onKeys componentsJoinedByString:@","]]
                  key:@"manor-cool" seconds:300];
        return;
    }
    [self runAutoFlowsForce:NO];
}

- (void)runAutoFlowsForce:(BOOL)force {
    if (self.running) return;

    AntForestManager *manager = [AntForestManager sharedInstance];
    id bridge = self.bridge ?: manager.manorBridge;
    if (!bridge) {
        if (force) [manager addLog:@"庄园模块：还没打开过庄园页面，先进入庄园再执行"];
        return;
    }
    if (self.bridge != bridge) [self attachBridge:bridge url:self.bridgeURL ?: manager.manorH5Url];

    NSMutableArray<NSString *> *steps = [NSMutableArray array];
    [steps addObject:@"sync"];                                  // 先刷新 farmId/饲料等状态
    if (force || [self switchOn:@"enableManorSign"]) [steps addObject:@"sign"];
    if (force || [self switchOn:@"enableManorHarvest"]) [steps addObject:@"harvest"];
    if (force || [self switchOn:@"enableManorGift"]) [steps addObject:@"gift"];
    if (force || [self switchOn:@"enableManorToolAward"]) [steps addObject:@"toolAward"];
    if (force || [self switchOn:@"enableManorDrawMachine"]) [steps addObject:@"drawMachine"];
    if (force || [self switchOn:@"enableManorGameCenter"]) [steps addObject:@"gameCenter"];
    if (force || [self switchOn:@"enableManorKitchen"]) [steps addObject:@"kitchen"];
    if (force || [self switchOn:@"enableManorGameScore"]) [steps addObject:@"gameScore"];
    if (force || [self switchOn:@"enableManorCompetition"]) [steps addObject:@"competition"];

    self.roundSeq += 1;
    NSUInteger round = self.roundSeq;
    self.running = YES;
    self.lastAutoRunAt = [[NSDate date] timeIntervalSince1970];
    [manager addLog:[NSString stringWithFormat:@"庄园模块：本轮 %ld 个环节", (long)steps.count - 1]];
    [self runSteps:steps index:0];

    // 看门狗：任何一条 flow 漏掉 done 回调都会让 running 永远为 YES，后面所有轮次静默失效。
    // 用 roundSeq 判断，避免旧轮次的定时器把新轮次提前收尾。
    __weak typeof(self) weakSelf = self;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(300 * NSEC_PER_SEC)),
                   dispatch_get_main_queue(), ^{
        typeof(self) self_ = weakSelf;
        if (!self_ || !self_.running || self_.roundSeq != round) return;
        self_.running = NO;
        [[AntForestManager sharedInstance] addLog:@"庄园模块：本轮超时未收齐回包，已释放"];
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
    // sync 是探针：它拿不到回包就说明这个页面的 bridge 不服务庄园 RPC，后面全部跳过。
    if (![name isEqualToString:@"sync"] && !self.bridgeUsable) {
        self.running = NO;
        done();
        return;
    }
    if ([name isEqualToString:@"sync"]) { [self flowSyncFarm:done]; return; }
    if ([name isEqualToString:@"sign"]) { [self flowSign:done]; return; }
    if ([name isEqualToString:@"harvest"]) { [self flowHarvest:done]; return; }
    if ([name isEqualToString:@"gift"]) { [self flowGift:done]; return; }
    if ([name isEqualToString:@"toolAward"]) { [self flowToolAward:done]; return; }
    if ([name isEqualToString:@"drawMachine"]) { [self flowDrawMachine:done]; return; }
    if ([name isEqualToString:@"gameCenter"]) { [self flowGameCenter:done]; return; }
    if ([name isEqualToString:@"kitchen"]) { [self flowKitchen:done]; return; }
    if ([name isEqualToString:@"gameScore"]) { [self flowGameScore:done]; return; }
    if ([name isEqualToString:@"competition"]) { [self flowCompetition:done]; return; }
    done();
}

#pragma mark 发包

/// 发一条 RPC；每次 flow 都带超时兜底，避免某条回包丢失后整轮卡死。
- (void)send:(NSString *)operation
          body:(NSDictionary *)body
           tag:(NSString *)tag
          then:(void (^)(BOOL ok, NSDictionary *payload))then {
    __weak typeof(self) weakSelf = self;
    [[AFRpcGateway shared] sendOperation:operation body:body tag:tag bridge:self.bridge url:self.bridgeURL
                               completion:^(BOOL ok, NSDictionary *payload, NSString *error) {
        typeof(self) self_ = weakSelf;
        if (!self_) return;
        if (!ok && error.length && ![error isEqualToString:@"no-bridge"]) {
            BOOL skippable = AFManorSkippableText(error);
            dispatch_async(dispatch_get_main_queue(), ^{
                [self_ log:[NSString stringWithFormat:@"%@ %@ %@（%@）",
                             tag, skippable ? @"ⓘ" : @"✖", operation, error]];
            });
        }
        if (then) then(ok, payload);
    }];
}

/// 抽抽乐任务内部用：失败不逐条打红叉，由调用方汇总成一行结果（避免一个任务刷三条日志）。
- (void)sendQuiet:(NSString *)operation
             body:(NSDictionary *)body
              tag:(NSString *)tag
             then:(void (^)(BOOL ok, NSDictionary *payload))then {
    __weak typeof(self) weakSelf = self;
    [[AFRpcGateway shared] sendOperation:operation body:body tag:tag bridge:self.bridge url:self.bridgeURL
                               completion:^(BOOL ok, NSDictionary *payload, __unused NSString *error) {
        typeof(self) self_ = weakSelf;
        if (!self_) return;
        if (then) then(ok, payload);
    }];
}

/// done 只允许生效一次（回包与超时谁先到谁负责推进）。
- (void (^)(void))onceGuard:(void (^)(void))done {
    __block BOOL fired = NO;
    return ^{
        if (fired) return;
        fired = YES;
        if (done) done();
    };
}

- (void)guardTimeout:(void (^)(void))once seconds:(double)seconds {
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(seconds * NSEC_PER_SEC)),
                   dispatch_get_main_queue(), ^{
        once();
    });
}

- (void)log:(NSString *)text {
    if (!text.length) return;
    [[AntForestManager sharedInstance] addLog:text];
}

/// 同一个原因在 seconds 内只记一次，避免 15 秒一次的体检把日志刷满。
- (void)logOnce:(NSString *)text key:(NSString *)key seconds:(NSTimeInterval)seconds {
    if (!text.length) return;
    if (!self.onceLogMap) self.onceLogMap = [NSMutableDictionary dictionary];
    NSTimeInterval now = [[NSDate date] timeIntervalSince1970];
    NSNumber *last = self.onceLogMap[key ?: text];
    if (last && now - last.doubleValue < seconds) return;
    self.onceLogMap[key ?: text] = @(now);
    [self log:text];
}

- (NSString *)userId {
    NSString *uid = [AntForestManager sharedInstance].myUserId;
    return uid.length ? uid : @"";
}

/// 今天已经确认做不了的机会任务（服务端明确拒绝），当天不再重复申报。
- (BOOL)drawSkippedToday:(NSString *)key {
    if (!key.length) return NO;
    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    NSDictionary *store = [defaults dictionaryForKey:@"AFManorDrawSkip"];
    NSString *day = store[@"day"];
    NSDateFormatter *fmt = [[NSDateFormatter alloc] init];
    fmt.dateFormat = @"yyyyMMdd";
    NSString *today = [fmt stringFromDate:[NSDate date]];
    if (![day isEqualToString:today]) return NO;
    NSArray *keys = store[@"keys"];
    return [keys containsObject:key];
}

- (void)markDrawSkipped:(NSString *)key {
    if (!key.length) return;
    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    NSDateFormatter *fmt = [[NSDateFormatter alloc] init];
    fmt.dateFormat = @"yyyyMMdd";
    NSString *today = [fmt stringFromDate:[NSDate date]];
    NSDictionary *store = [defaults dictionaryForKey:@"AFManorDrawSkip"];
    NSMutableArray *keys = [NSMutableArray array];
    if ([store[@"day"] isEqualToString:today] && [store[@"keys"] isKindOfClass:[NSArray class]]) {
        [keys addObjectsFromArray:store[@"keys"]];
    }
    if (![keys containsObject:key]) [keys addObject:key];
    [defaults setObject:@{@"day": today, @"keys": keys} forKey:@"AFManorDrawSkip"];
}

/// 抽抽乐机会任务的第二条申报通道：任务只有 bizKey（没有 taskId）或 finishTask 被拒时走它。
/// 上游 TaskAlternative.request：{bizKey, requestType:RPC, sceneCode:ANTFARM, source:H5, taskSceneCode, version}
- (void)sendDoFarmTask:(NSString *)bizKey
             sceneCode:(NSString *)taskSceneCode
                   tag:(NSString *)tag
                  then:(void (^)(BOOL ok, NSDictionary *payload))then {
    [self sendDoFarmTaskTimes:1 bizKey:bizKey sceneCode:taskSceneCode tag:tag then:then];
}

- (void)sendDoFarmTaskTimes:(NSInteger)times
                     bizKey:(NSString *)bizKey
                  sceneCode:(NSString *)taskSceneCode
                        tag:(NSString *)tag
                       then:(void (^)(BOOL ok, NSDictionary *payload))then {
    if (!bizKey.length || times <= 0) { then(NO, nil); return; }
    NSMutableDictionary *body = [NSMutableDictionary dictionary];
    body[@"bizKey"] = bizKey;
    body[@"requestType"] = @"RPC";
    body[@"sceneCode"] = @"ANTFARM";
    body[@"source"] = @"H5";
    body[@"taskSceneCode"] = taskSceneCode ?: @"";
    body[@"version"] = kAFManorVersion;

    __weak typeof(self) weakSelf = self;
    [self sendQuiet:@"com.alipay.antfarm.doFarmTask" body:body tag:tag then:^(BOOL ok, NSDictionary *p) {
        typeof(self) self_ = weakSelf;
        if (!self_) { then(ok, p); return; }
        if (!ok || times <= 1) { then(ok, p); return; }
        // 「消耗饲料换机会」这类一次任务要重复消耗 N 次，间隔 1 秒再发，全成功才算成功。
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.0 * NSEC_PER_SEC)),
                       dispatch_get_main_queue(), ^{
            typeof(self) s = weakSelf;
            if (!s) { then(ok, p); return; }
            [s sendDoFarmTaskTimes:(times - 1)
                            bizKey:bizKey
                         sceneCode:taskSceneCode
                               tag:tag
                              then:then];
        });
    }];
}

/// 按 order 逐条发送，失败不中断；用于「列表 → 逐项领奖」的场景。
- (void)sendBatch:(NSArray<NSDictionary *> *)requests
           index:(NSInteger)index
            done:(void (^)(void))done {
    if (index >= requests.count) { if (done) done(); return; }
    NSDictionary *req = requests[index];
    __weak typeof(self) weakSelf = self;
    [self send:req[@"op"] body:req[@"body"] tag:req[@"tag"] then:^(BOOL ok, NSDictionary *payload) {
        typeof(self) self_ = weakSelf;
        if (!self_) return;
        void (^next)(void) = ^{ [self_ sendBatch:requests index:index + 1 done:done]; };
        if (ok && [req[@"log"] length]) {
            dispatch_async(dispatch_get_main_queue(), ^{
                [self_ log:req[@"log"]];
            });
        }
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(500 * NSEC_PER_MSEC)),
                       dispatch_get_main_queue(), next);
    }];
}

#pragma mark Flow · 0 同步庄园状态

- (void)flowSyncFarm:(void (^)(void))done {
    void (^once)(void) = [self onceGuard:done];
    [self guardTimeout:once seconds:8];

    NSMutableDictionary *body = AFManorBody(@"H5", nil);
    body[@"queryLastRecordNum"] = @YES;
    body[@"recall"] = @NO;
    body[@"userId"] = [self userId];

    __weak typeof(self) weakSelf = self;
    [self send:@"com.alipay.antfarm.enterFarm" body:body tag:@"manor_sync" then:^(BOOL ok, NSDictionary *p) {
        typeof(self) self_ = weakSelf;
        if (!self_) return;
        AntForestManager *manager = [AntForestManager sharedInstance];
        if (ok) {
            // Sesame-M 解析的是响应顶层 farmVO（AntFarm.java:738 enterFarm()）：
            //   farmVO.foodStockLimit / farmVO.subFarmVO.foodStock / subFarmVO.farmId
            //   subFarmVO.farmProduce.benevolenceScore / subFarmVO.giftRecord
            // 旧版本把字段当成顶层 subFarmVO，路径全错，收鸡蛋与收麦子会被静默跳过。这里两种都兼容。
            NSDictionary *farmVO = AFManorDictionaryOf(p[@"farmVO"]) ?: p;
            NSDictionary *subFarm = AFManorDictionaryOf(farmVO[@"subFarmVO"])
                                    ?: AFManorDictionaryOf(p[@"subFarmVO"])
                                    ?: farmVO;

            NSString *farmId = AFManorStringOf(subFarm[@"farmId"]);
            if (!farmId.length) farmId = AFManorStringOf(farmVO[@"farmId"]);
            if (farmId.length) manager.lastManorFarmId = farmId;

            NSDictionary *ownAnimal = AFManorDictionaryOf(farmVO[@"ownAnimal"])
                                      ?: AFManorDictionaryOf(p[@"ownAnimal"]);
            NSString *animalId = AFManorStringOf(ownAnimal[@"animalId"]);
            if (!animalId.length) animalId = AFManorStringOf(farmVO[@"animalId"]);
            if (animalId.length) manager.lastManorAnimalId = animalId;

            NSInteger stock = AFManorIntOf(subFarm[@"foodStock"],
                                           AFManorIntOf(farmVO[@"foodStock"], -1));
            if (stock >= 0) manager.lastManorFoodStock = stock;
            NSInteger limit = AFManorIntOf(farmVO[@"foodStockLimit"],
                                           AFManorIntOf(subFarm[@"foodStockLimit"], -1));
            if (limit > 0) manager.lastManorFoodStockLimit = limit;

            // 收取爱心鸡蛋的门槛：subFarmVO.farmProduce.benevolenceScore ≥ 1（AntFarm.java:450 / :2481）。
            NSDictionary *farmProduce = AFManorDictionaryOf(subFarm[@"farmProduce"])
                                        ?: AFManorDictionaryOf(farmVO[@"farmProduce"]);
            self_.benevolenceScore = AFManorIntOf(farmProduce[@"benevolenceScore"],
                                                  AFManorIntOf(subFarm[@"benevolenceScore"], 0));
            // 收麦子的门槛：subFarmVO 里有 giftRecord（AntFarm.java:788）。
            self_.hasGiftRecord = (subFarm[@"giftRecord"] != nil);
            self_.bridgeUsable = YES;
            [self_ log:[NSString stringWithFormat:@"庄园同步 ✔ 饲料 %ld/%ld · 爱心值 %ld%@",
                         (long)manager.lastManorFoodStock,
                         (long)manager.lastManorFoodStockLimit,
                         (long)self_.benevolenceScore,
                         self_.hasGiftRecord ? @" · 有麦子可收" : @""]];
        } else {
            // 服务端回了包但结果失败（常见：同一秒与 3.5.8 旧链路的 enterFarm 撞车，回包是
            // [error,errorMessage,success]）。这只说明这次请求没成，不等于 bridge 不可用 ——
            // 只有真超时/熔断才该跳过整轮，否则一次撞车会把 9 个环节全砍成 4 个。
            if (p.count > 0) {
                NSString *why = [AFRpcGateway errorTextOfPayload:p];
                self_.bridgeUsable = YES;
                [self_ log:[NSString stringWithFormat:@"庄园首页回包失败（%@），继续执行其余环节",
                             why.length ? why : @"未知原因"]];
            } else {
                self_.bridgeUsable = NO;
                [self_ log:@"庄园首页没有回包（当前页面可能不是庄园首页，例如星星球），本轮跳过其余环节"];
            }
        }
        once();
    }];
}

#pragma mark Flow · 1 签到

- (void)flowSign:(void (^)(void))done {
    void (^once)(void) = [self onceGuard:done];
    [self guardTimeout:once seconds:8];
    [self send:@"com.alipay.antfarm.sign" body:AFManorBody(@"H5", nil) tag:@"manor_sign"
        then:^(BOOL ok, NSDictionary *p) {
        if (ok) {
            dispatch_async(dispatch_get_main_queue(), ^{
                [[AntForestManager sharedInstance] addLog:@"庄园签到 ✔"];
            });
        }
        once();
    }];
}

#pragma mark Flow · 2 收取爱心鸡蛋

- (void)flowHarvest:(void (^)(void))done {
    void (^once)(void) = [self onceGuard:done];
    [self guardTimeout:once seconds:8];

    AntForestManager *manager = [AntForestManager sharedInstance];
    NSString *farmId = manager.lastManorFarmId;
    if (!farmId.length) { once(); return; }
    // AntFarm.java:3953 —— 爱心值不足 1 时服务端没有可收的产出，直接跳过，省一次无效请求。
    if (self.benevolenceScore < 1) {
        dispatch_async(dispatch_get_main_queue(), ^{
            [manager addLog:@"庄园今天没有爱心鸡蛋可收（爱心值不足）"];
        });
        once();
        return;
    }

    NSMutableDictionary *body = AFManorBody(@"H5", nil);
    body[@"canMock"] = @YES;
    body[@"farmId"] = farmId;
    body[@"giftType"] = @"";

    [self send:@"com.alipay.antfarm.harvestProduce" body:body tag:@"manor_harvest"
        then:^(BOOL ok, NSDictionary *p) {
        if (ok) {
            dispatch_async(dispatch_get_main_queue(), ^{
                [[AntForestManager sharedInstance] addLog:@"庄园收取爱心鸡蛋 ✔"];
            });
        }
        once();
    }];
}

#pragma mark Flow · 3 收麦子

- (void)flowGift:(void (^)(void))done {
    void (^once)(void) = [self onceGuard:done];
    [self guardTimeout:once seconds:8];

    AntForestManager *manager = [AntForestManager sharedInstance];
    // AntFarm.java:4024 —— 只有礼包里有 giftRecord、且饲料槽还剩 ≥10 的空间时才收麦子。
    if (!self.hasGiftRecord) {
        once();
        return;
    }
    NSInteger limit = manager.lastManorFoodStockLimit > 0 ? manager.lastManorFoodStockLimit : 1800;
    if (limit - manager.lastManorFoodStock < 10) {
        dispatch_async(dispatch_get_main_queue(), ^{
            [manager addLog:@"庄园饲料槽快满了，先不收麦子"];
        });
        once();
        return;
    }

    NSMutableDictionary *body = AFManorBody(@"H5", nil);
    body[@"ignoreLimit"] = @NO;

    [self send:@"com.alipay.antfarm.acceptGift" body:body tag:@"manor_gift"
        then:^(BOOL ok, NSDictionary *p) {
        if (ok) {
            dispatch_async(dispatch_get_main_queue(), ^{
                [[AntForestManager sharedInstance] addLog:@"庄园收麦子 ✔"];
            });
        }
        once();
    }];
}

#pragma mark Flow · 4 工具任务领奖

- (void)flowToolAward:(void (^)(void))done {
    void (^once)(void) = [self onceGuard:done];
    [self guardTimeout:once seconds:10];

    __weak typeof(self) weakSelf = self;
    [self send:@"com.alipay.antfarm.listToolTaskDetails" body:AFManorBody(@"H5", nil)
           tag:@"manor_tool_list"
          then:^(BOOL ok, NSDictionary *p) {
        typeof(self) self_ = weakSelf;
        if (!self_) return;
        NSArray *list = AFManorArrayOf(p[@"list"]);
        if (!ok || !list.count) { once(); return; }

        NSMutableArray<NSDictionary *> *requests = [NSMutableArray array];
        for (NSDictionary *item in list) {
            if (![item isKindOfClass:[NSDictionary class]]) continue;
            if (![AFManorStringOf(item[@"taskStatus"]) isEqualToString:@"FINISHED"]) continue;
            NSString *bizInfoText = AFManorStringOf(item[@"bizInfo"]);
            NSDictionary *bizInfo = nil;
            if (bizInfoText.length) {
                NSData *d = [bizInfoText dataUsingEncoding:NSUTF8StringEncoding];
                id parsed = d.length ? [NSJSONSerialization JSONObjectWithData:d options:0 error:NULL] : nil;
                bizInfo = AFManorDictionaryOf(parsed);
            }
            NSString *awardType = AFManorStringOf(bizInfo[@"awardType"]);
            NSString *taskType = AFManorStringOf(item[@"taskType"]);
            NSString *title = AFManorStringOf(bizInfo[@"taskTitle"]);
            NSInteger count = AFManorIntOf(bizInfo[@"awardCount"], 1);
            if (!awardType.length || !taskType.length) continue;

            NSMutableDictionary *body = AFManorBody(@"H5", @"NORMAL");
            body[@"ignoreLimit"] = @NO;
            body[@"rewardCount"] = @(count);
            body[@"rewardType"] = awardType;
            body[@"taskType"] = taskType;

            [requests addObject:@{
                @"op": @"com.alipay.antfarm.receiveToolTaskReward",
                @"body": body,
                @"tag": @"manor_tool_award",
                @"log": [NSString stringWithFormat:@"庄园工具领奖 ✔ %@ +%ld", title, (long)count],
            }];
            if (requests.count >= 6) break;
        }
        if (!requests.count) { once(); return; }
        [self_ sendBatch:requests index:0 done:once];
    }];
}

#pragma mark Flow · 5 装扮抽抽乐

- (void)flowDrawMachine:(void (^)(void))done {
    void (^once)(void) = [self onceGuard:done];
    // 两个抽奖机各可连抽：Sesame-M 用 query 回包的 drawTimes 决定次数（AntFarm.java:3393），
    // 抽之前先做「抽抽乐机会任务」（drawMachine() 的第一步就是 doFarmDrawTask）。
    [self guardTimeout:once seconds:120];

    __weak typeof(self) weakSelf = self;
    [self runDrawTasks:@"ANTFARM_DAILY_DRAW_TASK" then:^{
    [self queryDrawMachineOtherScenes:@"ipDrawMachine" scene:@"dailyDrawMachine"
                                then:^(NSDictionary *dailyInfo) {
        typeof(self) self_ = weakSelf;
        if (!self_) return;
        NSInteger times = AFManorIntOf(dailyInfo[@"drawTimes"], 0);
        if (times <= 0) times = 1;          // 回包没给次数时按一次处理，与服务端默认一致
        times = MIN(times, 3);
        [self_ drawMachineScene:@"dailyDrawMachine" remaining:times done:^{
            typeof(self) self2 = weakSelf;
            if (!self2) return;
            [self2 afterDailyDrawWithInfo:dailyInfo done:once];
        }];
    }];
    }];
}

/// 只在 otherDrawMachineActivityIds 非空时才开 IP 抽奖机（AntFarm.java:3355）。
- (void)afterDailyDrawWithInfo:(NSDictionary *)dailyInfo done:(void (^)(void))done {
    NSArray *others = AFManorArrayOf(dailyInfo[@"otherDrawMachineActivityIds"]);
    if (!others.count) { done(); return; }

    __weak typeof(self) weakSelf = self;
    [self runDrawTasks:@"ANTFARM_IP_DRAW_TASK" then:^{
    [self queryDrawMachineOtherScenes:@"dailyDrawMachine" scene:@"ipDrawMachine"
                                then:^(NSDictionary *ipInfo) {
        typeof(self) self_ = weakSelf;
        if (!self_) return;
        NSInteger times = AFManorIntOf(ipInfo[@"drawTimes"], 0);
        if (times <= 0) times = 1;
        times = MIN(times, 3);
        [self_ drawMachineScene:@"ipDrawMachine" remaining:times done:done];
    }];
    }];
}

- (void)queryDrawMachineOtherScenes:(NSString *)otherScenes
                              scene:(NSString *)scene
                               then:(void (^)(NSDictionary *info))then {
    NSMutableDictionary *body = [NSMutableDictionary dictionary];
    body[@"otherScenes"] = @[otherScenes];
    body[@"requestType"] = @"RPC";
    body[@"scene"] = scene;
    body[@"sceneCode"] = @"ANTFARM";
    body[@"source"] = @"H5";

    __weak typeof(self) weakSelf = self;
    [self send:@"com.alipay.antfarm.queryDrawMachineActivity" body:body tag:@"manor_draw_query"
          then:^(BOOL ok, NSDictionary *p) {
        typeof(self) self_ = weakSelf;
        if (!self_) return;
        if (then) then(ok ? p : nil);
    }];
}

- (void)drawMachineScene:(NSString *)scene remaining:(NSInteger)remaining done:(void (^)(void))done {
    if (remaining <= 0) { done(); return; }

    NSMutableDictionary *body = [NSMutableDictionary dictionary];
    body[@"requestType"] = @"RPC";
    body[@"scene"] = scene;
    body[@"sceneCode"] = @"ANTFARM";
    body[@"source"] = @"H5";

    __weak typeof(self) weakSelf = self;
    [self send:@"com.alipay.antfarm.drawMachine" body:body tag:@"manor_draw_once"
          then:^(BOOL ok, NSDictionary *p) {
        typeof(self) self_ = weakSelf;
        if (!self_) return;
        if (ok) {
            BOOL isIP = [scene isEqualToString:@"ipDrawMachine"];
            [self_ log:isIP ? @"庄园 IP 抽奖机 ✔" : @"庄园每日抽奖机 ✔"];
        } else if (p.count > 0) {
            // 「抽奖次数不足」是当日额度用完，不是故障：记一条说明，别把剩余次数连发成两条 ✖。
            NSString *why = [AFRpcGateway errorTextOfPayload:p];
            if ([why rangeOfString:@"次数不足"].location != NSNotFound ||
                [why rangeOfString:@"已用完"].location != NSNotFound) {
                [self_ log:[NSString stringWithFormat:@"庄园抽奖机：%@", why]];
                done();
                return;
            }
        }
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1500 * NSEC_PER_MSEC)),
                       dispatch_get_main_queue(), ^{
            [self_ drawMachineScene:scene remaining:remaining - 1 done:done];
        });
    }];
}


#pragma mark 抽抽乐机会任务

/// 抽抽乐机会任务：`listFarmTask(taskSceneCode)` → TODO 先 `finishTask` 申报、失败再用 bizKey 走
/// `doFarmTask` → 每条结束都尝试领奖（对应 AntFarm.java:3409 doFarmDrawTask）。
/// 「去杂货铺逛 15s / 玩小游戏」这类要真页面的任务服务端通常拒绝申报，这里只记 ⓘ 跳过。
- (void)runDrawTasks:(NSString *)taskSceneCode then:(void (^)(void))then {
    NSMutableDictionary *body = [NSMutableDictionary dictionary];
    body[@"requestType"] = @"NORMAL";
    body[@"sceneCode"] = @"ANTFARM";
    body[@"signSceneCode"] = @"";
    body[@"source"] = @"H5";
    body[@"taskSceneCode"] = taskSceneCode;
    body[@"topTask"] = @"";

    __weak typeof(self) weakSelf = self;
    [self send:@"com.alipay.antfarm.listFarmTask" body:body tag:@"manor_draw_tasks"
          then:^(BOOL ok, NSDictionary *p) {
        typeof(self) self_ = weakSelf;
        if (!self_) { then(); return; }
        NSArray *tasks = AFManorArrayOf(p[@"farmTaskList"]);
        if (!ok || !tasks.count) { then(); return; }

        NSMutableArray *queue = [NSMutableArray array];
        for (NSDictionary *task in tasks) {
            if (![task isKindOfClass:[NSDictionary class]]) continue;
            if ([AFManorStringOf(task[@"taskStatus"]) isEqualToString:@"RECEIVED"]) continue;
            // 有 taskId 的走 finishTask，只有 bizKey 的走 doFarmTask；两者都没有就不是机会任务。
            if (!AFManorStringOf(task[@"taskId"]).length && !AFManorStringOf(task[@"bizKey"]).length) continue;
            [queue addObject:task];
            if (queue.count >= 8) break;
        }
        if (!queue.count) { then(); return; }

        self_.drawSeen = [NSMutableSet set];

        [self_ log:[NSString stringWithFormat:@"抽抽乐任务：%@ 共 %lu 条待处理",
                    [taskSceneCode isEqualToString:@"ANTFARM_IP_DRAW_TASK"] ? @"金豆场" : @"每日场",
                    (unsigned long)queue.count]];
        [self_ runDrawTaskAt:0 queue:queue sceneCode:taskSceneCode done:then];
    }];
}

- (void)runDrawTaskAt:(NSUInteger)index
                queue:(NSArray *)queue
            sceneCode:(NSString *)taskSceneCode
                 done:(void (^)(void))done {
    if (index >= queue.count) { done(); return; }
    NSDictionary *task = queue[index];
    NSString *title = AFManorStringOf(task[@"title"]);
    NSString *taskId = AFManorStringOf(task[@"taskId"]);
    NSString *bizKey = AFManorStringOf(task[@"bizKey"]);
    NSString *awardType = AFManorStringOf(task[@"awardType"]);
    BOOL finished = [AFManorStringOf(task[@"taskStatus"]) isEqualToString:@"FINISHED"];

    __weak typeof(self) weakSelf = self;
    void (^next)(void) = ^{
        typeof(self) self_ = weakSelf;
        if (!self_) { done(); return; }
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1600 * NSEC_PER_MSEC)),
                       dispatch_get_main_queue(), ^{
            [self_ runDrawTaskAt:index + 1 queue:queue sceneCode:taskSceneCode done:done];
        });
    };

    if (finished) {
        [self claimDrawTaskAward:taskId awardType:awardType sceneCode:taskSceneCode title:title then:next];
        return;
    }

    // 两场（每日装扮 / 金豆 IP）的任务列表有重复条目，一轮里只处理一次。
    NSString *dedupeKey = taskId.length ? taskId
                                       : (bizKey.length ? [title stringByAppendingFormat:@"|%@", bizKey] : title);
    if (!self.drawSeen) self.drawSeen = [NSMutableSet set];
    if (dedupeKey.length && [self.drawSeen containsObject:dedupeKey]) {
        next();
        return;
    }
    if (dedupeKey.length) [self.drawSeen addObject:dedupeKey];

    // 今天已经确认做不了的（比如必须真进芭芭农场），当天不再重复申报。
    if ([self drawSkippedToday:title]) {
        next();
        return;
    }

    // TODO：finishTask 的 taskType 字段上游传的就是 taskId（AntFarmRpcCall.finishTask(taskId, taskSceneCode)）。
    // 但两类任务必须换通道：
    //   ① 没有 taskId、只有 bizKey 的（「去芭芭农场逛一逛」）——用空 taskType 发 finishTask 只会得到「任务不存在」；
    //   ② 一次任务要重复消耗的（「消耗饲料换机会」，taskId 形如 *_EXCHANGE_*）——上游按 rightsTimesLimit 连发 doFarmTask。
    NSInteger remain = AFManorIntOf(task[@"rightsTimesLimit"], 0) - AFManorIntOf(task[@"rightsTimes"], 0);
    if (remain < 1) remain = 1;
    if (remain > 3) remain = 3;
    BOOL multiSend = AFManorDrawTaskNeedsMultiSend(taskId);

    void (^markSkippedAndNext)(NSString *) = ^(NSString *why) {
        typeof(self) s0 = weakSelf;
        if (!s0) { done(); return; }
        // 只有服务端「确定做不了」（任务不存在 / 不支持 rpc / 未开启）才记当日跳过；
        // 限流之类的偶发失败下一轮还要再试（比如喂完鸡之后「消耗饲料换机会」就会变成 FINISHED）。
        BOOL definitive = [why containsString:@"任务不存在"]
                       || [why containsString:@"不支持"]
                       || [why containsString:@"400000040"]
                       || [why containsString:@"未开启"];
        if (definitive) [s0 markDrawSkipped:title];
        [s0 log:[NSString stringWithFormat:@"抽抽乐任务 ⓘ 「%@」%@（%@）",
                  title,
                  definitive ? @"需在支付宝里手动完成一次" : @"这轮没成功，下轮再试",
                  why.length ? why : @"服务端未通过"]];
        next();
    };

    void (^declare)(void) = ^{
        typeof(self) self_ = weakSelf;
        if (!self_) { done(); return; }

        // 没有 taskId 的任务直接走 doFarmTask，别再用空 taskType 撞一次「任务不存在」。
        if (!taskId.length) {
            [self_ sendDoFarmTask:bizKey sceneCode:taskSceneCode tag:@"manor_draw_task_biz"
                            then:^(BOOL ok, NSDictionary *p) {
                typeof(self) s = weakSelf;
                if (!s) { done(); return; }
                if (!ok) { markSkippedAndNext([AFRpcGateway errorTextOfPayload:p]); return; }
                [s log:[NSString stringWithFormat:@"抽抽乐任务 ✔ 完成「%@」", title]];
                [s claimDrawTaskAward:taskId awardType:awardType sceneCode:taskSceneCode title:title then:next];
            }];
            return;
        }

        NSMutableDictionary *fin = [NSMutableDictionary dictionary];
        fin[@"outBizNo"] = [NSString stringWithFormat:@"%@_%lld_%@",
                            taskId,
                            (long long)([[NSDate date] timeIntervalSince1970] * 1000),
                            AFManorRandomHex8()];
        fin[@"requestType"] = @"RPC";
        fin[@"sceneCode"] = taskSceneCode;
        fin[@"source"] = @"ADBASICLIB";
        fin[@"taskType"] = taskId;

        [self_ sendQuiet:@"com.alipay.antiep.finishTask" body:fin tag:@"manor_draw_task_fin"
              then:^(BOOL ok, NSDictionary *p) {
            typeof(self) s1 = weakSelf;
            if (!s1) { done(); return; }
            if (ok) {
                [s1 log:[NSString stringWithFormat:@"抽抽乐任务 ✔ 完成「%@」", title]];
                BOOL browse = AFManorTaskJumpURL(task).length > 0;
                void (^afterClaim)(void) = ^{
                    typeof(self) s3 = weakSelf;
                    if (!s3) { done(); return; }
                    if (browse) [s3 repeatBrowseTask:task sceneCode:taskSceneCode round:2 then:next];
                    else next();
                };
                [s1 claimDrawTaskAward:taskId awardType:awardType sceneCode:taskSceneCode title:title then:afterClaim];
                return;
            }
            NSString *finWhy = [AFRpcGateway errorTextOfPayload:p];
            if (!bizKey.length) { markSkippedAndNext(finWhy); return; }
            // 第二条通道：doFarmTask(bizKey, taskSceneCode)。游戏/商业化类任务服务端拒绝 finishTask 时靠它。
            // 「消耗饲料换机会」这类要按剩余次数连发。
            [s1 sendDoFarmTaskTimes:(multiSend ? remain : 1)
                             bizKey:bizKey
                          sceneCode:taskSceneCode
                                tag:@"manor_draw_task_biz"
                               then:^(BOOL ok2, NSDictionary *p2) {
                typeof(self) s2 = weakSelf;
                if (!s2) { done(); return; }
                if (!ok2) { markSkippedAndNext([AFRpcGateway errorTextOfPayload:p2] ?: finWhy); return; }
                [s2 log:[NSString stringWithFormat:@"抽抽乐任务 ✔ 完成「%@」（第 2 通道）", title]];
                [s2 claimDrawTaskAward:taskId awardType:awardType sceneCode:taskSceneCode title:title then:next];
            }];
        }];
    };

    // 浏览/停留类机会任务（例：「去杂货铺逛一逛 15s」）：照森林寻宝 silentlyPrefetchTaskUrl 的做法，
    // 先把任务跳转链在离屏 WebView 里真加载一次（服务端按页面访问记时），按标题里的秒数等够再申报。
    NSString *jumpUrl = AFManorTaskJumpURL(task);
    if (!jumpUrl.length) {
        NSString *fields = [task.allKeys componentsJoinedByString:@","];
        if (fields.length > 70) fields = [fields substringToIndex:70];
        [self log:[NSString stringWithFormat:@"抽抽乐任务 · 「%@」没有跳转链（字段 %@），直接申报", title, fields]];
        declare();
        return;
    }

    NSInteger dwellSec = AFManorSecondsInTitle(title);
    if (dwellSec <= 0) dwellSec = 15;
    AFManorSilentPrefetch(jumpUrl);
    [self log:[NSString stringWithFormat:@"抽抽乐任务 · 停留 %lds「%@」→ %@",
              (long)dwellSec, title, [NSURL URLWithString:jumpUrl].host ?: @"页面"]];
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)((dwellSec + 2) * NSEC_PER_SEC)),
                   dispatch_get_main_queue(), ^{
        declare();
    });
}

- (void)claimDrawTaskAward:(NSString *)taskId
                 awardType:(NSString *)awardType
                 sceneCode:(NSString *)taskSceneCode
                     title:(NSString *)title
                      then:(void (^)(void))then {
    [self claimDrawTaskAward:taskId
                   awardType:awardType
                   sceneCode:taskSceneCode
                       title:title
                     attempt:0
                        then:then];
}

/// 同一块抽抽乐每天给 3 次「逛一逛」机会，但任务列表只列一条、进度只在页面上；
/// 因此对浏览类任务续做第 2、3 次：预热 → 停够 → 申报，服务端不再接受就立刻停。
- (void)repeatBrowseTask:(NSDictionary *)task
               sceneCode:(NSString *)taskSceneCode
                   round:(NSInteger)round
                    then:(void (^)(void))then {
    if (round > 3) { then(); return; }
    NSString *title = AFManorStringOf(task[@"title"]);
    NSString *taskId = AFManorStringOf(task[@"taskId"]);
    NSString *jumpUrl = AFManorTaskJumpURL(task);
    if (!jumpUrl.length || !taskId.length) { then(); return; }

    NSInteger dwell = AFManorSecondsInTitle(title);
    if (dwell <= 0) dwell = 15;
    AFManorSilentPrefetch(jumpUrl);

    __weak typeof(self) weakSelf = self;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)((dwell + 2) * NSEC_PER_SEC)),
                   dispatch_get_main_queue(), ^{
        typeof(self) self_ = weakSelf;
        if (!self_) { then(); return; }
        NSMutableDictionary *fin = [NSMutableDictionary dictionary];
        fin[@"outBizNo"] = [NSString stringWithFormat:@"%@_%lld_%@",
                            taskId,
                            (long long)([[NSDate date] timeIntervalSince1970] * 1000),
                            AFManorRandomHex8()];
        fin[@"requestType"] = @"RPC";
        fin[@"sceneCode"] = taskSceneCode;
        fin[@"source"] = @"ADBASICLIB";
        fin[@"taskType"] = taskId;
        [self_ sendQuiet:@"com.alipay.antiep.finishTask" body:fin tag:@"manor_draw_task_rep"
                 then:^(BOOL ok, NSDictionary *p) {
            typeof(self) s = weakSelf;
            if (!s) { then(); return; }
            if (!ok) {
                [s log:[NSString stringWithFormat:@"抽抽乐任务 · 「%@」已做满 %ld 次", title, (long)(round - 1)]];
                then();
                return;
            }
            [s log:[NSString stringWithFormat:@"抽抽乐任务 ✔ 第 %ld 次「%@」", (long)round, title]];
            [s repeatBrowseTask:task sceneCode:taskSceneCode round:round + 1 then:then];
        }];
    });
}

- (void)claimDrawTaskAward:(NSString *)taskId
                 awardType:(NSString *)awardType
                 sceneCode:(NSString *)taskSceneCode
                     title:(NSString *)title
                   attempt:(NSInteger)attempt
                      then:(void (^)(void))then {
    NSMutableDictionary *body = [NSMutableDictionary dictionary];
    body[@"awardType"] = awardType ?: @"";
    body[@"requestType"] = @"RPC";
    body[@"sceneCode"] = @"ANTFARM";
    body[@"source"] = @"H5";
    body[@"taskId"] = taskId;
    body[@"taskSceneCode"] = taskSceneCode;

    __weak typeof(self) weakSelf = self;
    // 领奖用 sendQuiet：服务端限流（「服务器正在开小差」）会重试，不该每试一次就打一条红叉。
    [self sendQuiet:@"com.alipay.antfarm.receiveFarmTaskAward" body:body tag:@"manor_draw_award"
          then:^(BOOL ok, NSDictionary *p) {
        typeof(self) self_ = weakSelf;
        if (!self_) { then(); return; }
        if (ok) {
            NSInteger times = AFManorIntOf(p[@"drawTimes"], -1);
            [self_ log:(times > 0
                       ? [NSString stringWithFormat:@"抽抽乐机会 ✔ %@（现有 %ld 次）", title, (long)times]
                       : [NSString stringWithFormat:@"抽抽乐机会 ✔ %@", title])];
            then();
            return;
        }
        // 「服务器正在开小差，请稍后再试」是服务端限流，不是任务失败：隔 3s / 6s 各再试一次，
        // 仍然失败才记一行 ⓘ，避免一次连发刷出多条红叉。
        if (attempt < 2) {
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)((3.0 + 3.0 * attempt) * NSEC_PER_SEC)),
                           dispatch_get_main_queue(), ^{
                typeof(self) s = weakSelf;
                if (!s) { then(); return; }
                [s claimDrawTaskAward:taskId
                            awardType:awardType
                            sceneCode:taskSceneCode
                                title:title
                              attempt:attempt + 1
                                 then:then];
            });
            return;
        }
        [self_ log:[NSString stringWithFormat:@"抽抽乐机会 ⓘ %@（领奖稍后再试）", title]];
        then();
    }];
}


#pragma mark Flow · 6 小鸡乐园宝箱

- (void)flowGameCenter:(void (^)(void))done {
    void (^once)(void) = [self onceGuard:done];
    [self guardTimeout:once seconds:15];

    NSMutableDictionary *body = AFManorBody(@"H5", nil);
    body[@"bizType"] = @"ANTFARM";
    body[@"commonDegradeFilterRequest"] = @{@"deviceLevel": @"high",
                                            @"platform": @"Android",
                                            @"unityDeviceLevel": @"high"};
    body[@"recentAppRecordList"] = @[];

    __weak typeof(self) weakSelf = self;
    [self send:@"com.alipay.charitygamecenter.queryGameList" body:body tag:@"manor_gc_query"
          then:^(BOOL ok, NSDictionary *p) {
        typeof(self) self_ = weakSelf;
        if (!self_) return;
        if (!ok) { once(); return; }
        NSDictionary *rights = AFManorDictionaryOf(p[@"gameCenterDrawRights"]);
        NSInteger quota = AFManorIntOf(rights[@"quotaCanUse"], 0);
        if (quota <= 0) {
            dispatch_async(dispatch_get_main_queue(), ^{
                [[AntForestManager sharedInstance] addLog:@"庄园宝箱：当前没有可开次数"];
            });
            once();
            return;
        }
        [self_ drawOneChest:quota remaining:quota done:once];
    }];
}

- (void)drawOneChest:(NSInteger)quota remaining:(NSInteger)remaining done:(void (^)(void))done {
    if (remaining <= 0) { done(); return; }

    NSMutableDictionary *body = AFManorBody(@"H5", nil);
    body[@"drawTimes"] = @1;

    __weak typeof(self) weakSelf = self;
    [self send:@"com.alipay.antfarm.drawGameCenterAward" body:body tag:@"manor_gc_draw"
          then:^(BOOL ok, NSDictionary *p) {
        typeof(self) self_ = weakSelf;
        if (!self_) return;
        if (!ok) { done(); return; }
        NSArray *awards = AFManorArrayOf(p[@"gameCenterDrawAwardList"]);
        if (awards.count) {
            NSMutableString *text = [NSMutableString stringWithString:@"庄园宝箱 ✔"];
            for (NSDictionary *award in awards) {
                if (![award isKindOfClass:[NSDictionary class]]) continue;
                [text appendFormat:@" %@×%@", AFManorStringOf(award[@"awardName"]),
                 @(AFManorIntOf(award[@"awardCount"], 0))];
            }
            [self_ log:text];
        }
        NSDictionary *rights = AFManorDictionaryOf(p[@"gameCenterDrawRights"]);
        NSInteger next = rights ? AFManorIntOf(rights[@"quotaCanUse"], 0) : (remaining - 1);
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(400 * NSEC_PER_MSEC)),
                       dispatch_get_main_queue(), ^{
            [self_ drawOneChest:quota remaining:next done:done];
        });
    }];
}

#pragma mark Flow · 7 小鸡厨房

- (void)flowKitchen:(void (^)(void))done {
    void (^once)(void) = [self onceGuard:done];
    [self guardTimeout:once seconds:20];

    NSMutableDictionary *enterBody = AFManorBody(@"antfarmzuofanrw", @"RPC");
    enterBody[@"version"] = @"unknown";
    enterBody[@"userId"] = [self userId];

    __weak typeof(self) weakSelf = self;
    [self send:@"com.alipay.antfarm.enterKitchen" body:enterBody tag:@"manor_kitchen_enter"
          then:^(BOOL ok, NSDictionary *p) {
        typeof(self) self_ = weakSelf;
        if (!self_) return;
        if (!ok) { once(); return; }

        NSMutableArray<NSDictionary *> *requests = [NSMutableArray array];

        // 1) 今日食材（AntFarm.java:2545-2564）
        if ([p[@"canCollectDailyFoodMaterial"] boolValue]) {
            NSInteger amount = AFManorIntOf(p[@"dailyFoodMaterialAmount"], 0);
            if (amount > 0) {
                NSMutableDictionary *body = AFManorBody(@"antfarmzuofanrw", @"RPC");
                body[@"version"] = @"unknown";
                body[@"collectDailyFoodMaterialAmount"] = @(amount);
                [requests addObject:@{@"op": @"com.alipay.antfarm.collectDailyFoodMaterial",
                                      @"body": body, @"tag": @"manor_kitchen_daily",
                                      @"log": [NSString stringWithFormat:@"小鸡厨房 ✔ 今日食材 %ldg", (long)amount]}];
            }
        }

        // 2) 农场食材（orchardFoodMaterialStatus.foodStatus == FINISHED，AntFarm.java:2548-2557）
        NSDictionary *orchardStatus = AFManorDictionaryOf(p[@"orchardFoodMaterialStatus"]);
        if ([AFManorStringOf(orchardStatus[@"foodStatus"]) isEqualToString:@"FINISHED"]) {
            NSMutableDictionary *body = [NSMutableDictionary dictionary];
            body[@"collect"] = @YES;
            body[@"requestType"] = @"RPC";
            body[@"sceneCode"] = @"ORCHARD";
            body[@"source"] = @"VILLA";
            body[@"version"] = @"unknown";
            [requests addObject:@{@"op": @"com.alipay.antorchard.farmFoodMaterialCollect",
                                  @"body": body, @"tag": @"manor_kitchen_orchard",
                                  @"log": @"小鸡厨房 ✔ 农场食材"}];
        }

        // 3) 厨余（garbageAmount > 0）
        NSInteger garbage = AFManorIntOf(p[@"garbageAmount"], 0);
        if (garbage > 0) {
            NSMutableDictionary *body = AFManorBody(@"VILLA", @"RPC");
            body[@"version"] = @"unknown";
            [requests addObject:@{@"op": @"com.alipay.antfarm.collectKitchenGarbage",
                                  @"body": body, @"tag": @"manor_kitchen_garbage",
                                  @"log": @"小鸡厨房 ✔ 收集厨余"}];
        }

        // 4) 做饭（cookTimesAllowed 次，AntFarm.java:2604-2614）
        NSInteger cookTimes = AFManorIntOf(p[@"cookTimesAllowed"], 0);
        for (NSInteger i = 0; i < cookTimes && i < 5; i++) {
            NSMutableDictionary *body = AFManorBody(@"antfarmzuofanrw", @"RPC");
            body[@"version"] = @"unknown";
            body[@"userId"] = [self userId];
            [requests addObject:@{@"op": @"com.alipay.antfarm.cook",
                                  @"body": body, @"tag": @"manor_kitchen_cook",
                                  @"log": @"小鸡厨房 ✔ 做菜"}];
        }

        // 5) 爱心食材店（queryFoodMaterialPack → collectDailyLimitedFoodMaterial，AntFarm.java:2576-2591）
        NSMutableDictionary *packBody = AFManorBody(@"kitchen", @"RPC");
        packBody[@"version"] = @"unknown";
        [self_ send:@"com.alipay.antfarm.queryFoodMaterialPack" body:packBody tag:@"manor_kitchen_pack"
              then:^(BOOL packOK, NSDictionary *packP) {
            if (packOK && [packP[@"canCollectDailyLimitedFoodMaterial"] boolValue]) {
                NSInteger amount = AFManorIntOf(packP[@"dailyLimitedFoodMaterialAmount"], 0);
                if (amount > 0) {
                    NSMutableDictionary *body = AFManorBody(@"kitchen", @"RPC");
                    body[@"version"] = @"unknown";
                    body[@"collectDailyLimitedFoodMaterialAmount"] = @(amount);
                    [self_ send:@"com.alipay.antfarm.collectDailyLimitedFoodMaterial" body:body
                           tag:@"manor_kitchen_limited"
                          then:^(BOOL limitedOK, NSDictionary *limitedP) {
                        if (limitedOK) {
                            [self_ log:[NSString stringWithFormat:@"小鸡厨房 ✔ 爱心食材店 %ldg", (long)amount]];
                        }
                        [self_ sendBatch:requests index:0 done:once];
                    }];
                    return;
                }
            }
            [self_ sendBatch:requests index:0 done:once];
        }];
    }];
}

#pragma mark Flow · 8 小鸡乐园改分

- (void)flowGameScore:(void (^)(void))done {
    void (^once)(void) = [self onceGuard:done];
    [self guardTimeout:once seconds:30];

    NSArray<NSString *> *games = @[@"starGame", @"jumpGame", @"flyGame", @"hitGame"];
    [self runGame:games index:0 done:once];
}

- (void)runGame:(NSArray<NSString *> *)games index:(NSInteger)index done:(void (^)(void))done {
    if (index >= games.count) { done(); return; }
    __weak typeof(self) weakSelf = self;
    [self runGameRound:games[index] round:0 done:^{
        typeof(self) self_ = weakSelf;
        if (!self_) return;
        [self_ runGame:games index:index + 1 done:done];
    }];
}

- (void)runGameRound:(NSString *)game round:(NSInteger)round done:(void (^)(void))done {
    if (round >= 3) { done(); return; }
    // flyGame（运动会飞行）在 Sesame-M 里是独立的报文形状：RPC/FLAYGAME/version 空。
    BOOL flyGame = [game isEqualToString:@"flyGame"];
    NSMutableDictionary *initBody = [NSMutableDictionary dictionary];
    initBody[@"gameType"] = game;
    initBody[@"requestType"] = flyGame ? @"RPC" : @"NORMAL";
    initBody[@"sceneCode"] = flyGame ? @"FLAYGAME" : @"ANTFARM";
    initBody[@"source"] = flyGame ? @"FARM_game_yundongfly" : @"H5";
    initBody[@"toolTypes"] = flyGame ? @"ACCELERATETOOL,SHARETOOL,NONE"
                                     : @"STEALTOOL,ACCELERATETOOL,SHARETOOL";
    if (flyGame) initBody[@"version"] = @"";

    __weak typeof(self) weakSelf = self;
    [self send:@"com.alipay.antfarm.initFarmGame" body:initBody tag:@"manor_game_init"
          then:^(BOOL ok, NSDictionary *p) {
        typeof(self) self_ = weakSelf;
        if (!self_) return;
        if (!ok) { done(); return; }
        NSDictionary *gameAward = AFManorDictionaryOf(p[@"gameAward"]);
        if ([gameAward[@"level3Get"] boolValue]) { done(); return; }
        if (AFManorIntOf(p[@"remainingGameCount"], 1) <= 0) { done(); return; }

        NSInteger score = [self_ randomScoreForGame:game];
        NSString *uuid = AFManorUuid();
        NSMutableDictionary *recordBody = [NSMutableDictionary dictionary];
        recordBody[@"gameType"] = game;
        recordBody[@"md5"] = AFManorMD5(uuid);
        recordBody[@"score"] = @(score);
        recordBody[@"uuid"] = uuid;
        if (flyGame) {
            // AntFarmRpcCall.recordFarmGame：飞行业务另带 foodCount、空 version。
            recordBody[@"foodCount"] = @(score / 50);
            recordBody[@"requestType"] = @"RPC";
            recordBody[@"sceneCode"] = @"FLAYGAME";
            recordBody[@"source"] = @"ANTFARM";
            recordBody[@"toolTypes"] = @"ACCELERATETOOL,SHARETOOL,NONE";
            recordBody[@"version"] = @"";
        } else {
            recordBody[@"requestType"] = @"NORMAL";
            recordBody[@"sceneCode"] = @"ANTFARM";
            recordBody[@"source"] = @"H5";
            recordBody[@"toolTypes"] = @"STEALTOOL,ACCELERATETOOL,SHARETOOL";
        }

        [self_ send:@"com.alipay.antfarm.recordFarmGame" body:recordBody tag:@"manor_game_record"
              then:^(BOOL recordOK, NSDictionary *recordP) {
            if (recordOK) {
                NSInteger receiveFood = AFManorIntOf(recordP[@"receiveFoodCount"], 0);
                NSString *text = [NSString stringWithFormat:@"小鸡乐园 ✔ %@ 得分 %ld%@",
                                  game, (long)score,
                                  receiveFood > 0 ? [NSString stringWithFormat:@" 肥料+%ld", (long)receiveFood] : @""];
                [self_ log:text];
            }
            NSInteger remaining = AFManorIntOf(recordP[@"remainingGameCount"], 0);
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2 * NSEC_PER_SEC)),
                           dispatch_get_main_queue(), ^{
                if (recordOK && remaining > 0) {
                    [self_ runGameRound:game round:round + 1 done:done];
                } else {
                    done();
                }
            });
        }];
    }];
}

- (NSInteger)randomScoreForGame:(NSString *)game {
    // AntFarmRpcCall.RandomScore：star 300–400 / jump 2500–2700 / fly 4000–8000 / hit 80–120
    if ([game isEqualToString:@"starGame"]) return 300 + (NSInteger)arc4random_uniform(101);
    if ([game isEqualToString:@"jumpGame"]) return 2500 + (NSInteger)arc4random_uniform(201);
    if ([game isEqualToString:@"flyGame"]) return 4000 + (NSInteger)arc4random_uniform(4001);
    if ([game isEqualToString:@"hitGame"]) return 80 + (NSInteger)arc4random_uniform(41);
    return 210;
}

#pragma mark Flow · 9 爱心鸡结号赛季奖励

- (void)flowCompetition:(void (^)(void))done {
    void (^once)(void) = [self onceGuard:done];
    [self guardTimeout:once seconds:25];

    // 「爱心鸡结号」是服务端赛季制活动：账号没开放赛季时，排名/任务两个接口都只回「功能未开启」。
    // 先查入口信息，没有 competitionProjectInfo 就本轮跳过，别每轮盲发两条制造噪音。
    __weak typeof(self) weakSelf = self;
    [self send:@"com.alipay.antfarm.queryCompetitionEntranceInfo" body:AFManorBody(@"H5", nil)
           tag:@"manor_comp_entry"
          then:^(BOOL ok, NSDictionary *entry) {
        typeof(self) self_ = weakSelf;
        if (!self_) { once(); return; }
        NSDictionary *anim = AFManorDictionaryOf(entry[@"animationInfo"]);
        NSDictionary *project = AFManorDictionaryOf(anim[@"competitionProjectInfo"]);
        if (!ok || !AFManorStringOf(project[@"projectId"]).length) {
            [self_ log:@"爱心鸡结号：账号侧没有开放的捐蛋赛季（服务端返回「功能未开启」），本轮跳过；开关已开，无需再动"];
            once();
            return;
        }
        [self_ runCompetitionNow:once];
    }];
}

- (void)runCompetitionNow:(void (^)(void))once {
    __weak typeof(self) weakSelf = self;
    [self send:@"com.alipay.antfarm.enterDonationCompetitionRank" body:AFManorBody(@"H5", nil)
           tag:@"manor_comp_rank"
          then:^(BOOL ok, NSDictionary *p) {
        typeof(self) self_ = weakSelf;
        if (!self_) return;

        NSMutableArray<NSDictionary *> *requests = [NSMutableArray array];
        NSArray *levelList = AFManorArrayOf(p[@"levelAwardInfoList"]);
        for (NSDictionary *item in levelList) {
            if (![item isKindOfClass:[NSDictionary class]]) continue;
            if (![AFManorStringOf(item[@"status"]) isEqualToString:@"unclaimed"]) continue;
            NSString *rightsId = AFManorStringOf(item[@"rightsId"]);
            if (!rightsId.length) continue;

            NSMutableDictionary *body = AFManorBody(@"H5", nil);
            body[@"rightsId"] = rightsId;
            [requests addObject:@{@"op": @"com.alipay.antfarm.receiveDonationLevelReward",
                                  @"body": body, @"tag": @"manor_comp_level",
                                  @"log": [NSString stringWithFormat:@"爱心鸡结号 ✔ 等级奖励 %@",
                                           AFManorStringOf(item[@"levelName"])]}];
            if (requests.count >= 8) break;
        }

        [self_ send:@"com.alipay.antfarm.listCompetitionTask" body:AFManorBody(@"H5", nil)
               tag:@"manor_comp_tasks"
              then:^(BOOL tasksOK, NSDictionary *tasksP) {
            NSArray *taskList = AFManorArrayOf(tasksP[@"taskList"]);
            for (NSDictionary *task in taskList) {
                if (![task isKindOfClass:[NSDictionary class]]) continue;
                NSInteger canReceive = AFManorIntOf(task[@"canReceiveAwardCount"], 0);
                NSString *taskType = AFManorStringOf(task[@"taskType"]);
                if (canReceive <= 0 || !taskType.length) continue;

                NSMutableDictionary *body = [NSMutableDictionary dictionary];
                body[@"awardCountForReceive"] = @(canReceive);
                body[@"ignoreLimit"] = @YES;
                body[@"requestType"] = @"RPC";
                body[@"sceneCode"] = @"ANTFARM_PK_COMPETITION";
                body[@"source"] = @"antfarm";
                body[@"taskType"] = taskType;
                [requests addObject:@{@"op": @"com.alipay.antieptask.receiveTaskAwardantfarm",
                                      @"body": body, @"tag": @"manor_comp_task",
                                      @"log": [NSString stringWithFormat:@"爱心鸡结号 ✔ 任务奖励 %@",
                                               AFManorStringOf(task[@"title"])]}];
                if (requests.count >= 12) break;
            }
            if (!requests.count) {
                dispatch_async(dispatch_get_main_queue(), ^{
                    [[AntForestManager sharedInstance] addLog:@"爱心鸡结号：本轮没有可领奖励"];
                });
                once();
                return;
            }
            [self_ sendBatch:requests index:0 done:once];
        }];
    }];
}

@end
