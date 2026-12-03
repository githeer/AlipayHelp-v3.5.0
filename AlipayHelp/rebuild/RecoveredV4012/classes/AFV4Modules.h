//
//  AFV4Modules.h
//  alipayHelp 3.5.5 — v4.0.12 融合层
//
//  证据来源：AntForestPort-v4.0.12-ci.dylib
//    - 类名新增：__objc_classname 38 -> 39，唯一新增 AFV4Modules
//    - +[AFV4Modules shared]       : ___21+[AFV4Modules_shared]_block_invoke @ 0xe4e7c
//    - -[AFV4Modules loadSwitchesFromDefaults] @ 0xe4f78
//    - -[AFV4Modules syncSwitchToDefaults:value:] @ 0xe53c0
//    - 默认键字符串：enableEggDonation / enableParcelJourney / enableYouthPrivilege /
//      enableMinerTrial / enableCloseH5AfterTask / enableNetCapture /
//      enableDelegatedRepoll / eggDonationAmount
//
//  本文件已覆盖 v4.0.12 的 12 个 handle*Response:（含 handleMakeSnackResponse:）、12 个场景入口、后台全场景/自动开页/委派回查、
//  收页/抓包与日粒度状态；仍存疑的调用点与证据缺口见 rebuild/V4012-MERGE.md。
//
//  **类归属说明（第 60 轮审计）**：4.0.12 的 `runAllScenesBackground` 12 个并行块里，
//  下标 6..9（eggDonation / parcelJourney / minerTrial / youthPrivilege）确实发给 `[AFV4Modules shared]`；
//  下标 10..11（supportAgri / makeSnack）是 block 捕获的弱 `self`，即 `AntForestManager` 的方法
//  （证据：0x5e560 与 0x5e5a4 的 `objc_loadWeakRetained` + `param_1+0x20`）。本仓库把这些实现集中在
//  AFV4Modules 里（与 dispatchResponse: 同层，便于 manager_v4_guard 与生成链守卫），语义按二进制原文实现；
//  若后续要严格按类归位，需把 supportAgri/makeSnack 两组搬回 AntForestManager（见文档 §48）。
//

#import <Foundation/Foundation.h>

@interface AFV4Modules : NSObject

+ (instancetype)shared;

// v4.0.12 新增开关（loadSwitchesFromDefaults 逐个读 NSUserDefaults）
@property (nonatomic, assign) BOOL enableEggDonation;        // 默认 NO
@property (nonatomic, assign) BOOL enableParcelJourney;      // 默认 NO
@property (nonatomic, assign) BOOL enableYouthPrivilege;     // 默认 NO
@property (nonatomic, assign) BOOL enableMinerTrial;         // 默认 NO
@property (nonatomic, assign) BOOL enableCloseH5AfterTask;   // 默认 NO
@property (nonatomic, assign) BOOL enableNetCapture;         // 默认 NO
@property (nonatomic, assign) BOOL enableDelegatedRepoll;    // 默认 YES
@property (nonatomic, assign) NSInteger eggDonationAmount;   // 默认 1，夹取 [1,10]

- (void)loadSwitchesFromDefaults;
- (void)syncSwitchToDefaults:(NSString *)key value:(BOOL)value;

// ---- v4.0.12 通用基建（证据：flushOp:requestData:bridge:url:tag: @ 0xe5590、
//      captureResponse:tag: @ 0xec4bc、dispatchResponse: @ 0xecac8）----
// 说明：flushOp 发 RPC；captureResponse 缓存回包；dispatchResponse 按 _sLastOp/响应字段
// 分派到已移植的 handle*Response:（并可按 enableNetCapture 落盘原始回包）。
- (void)flushOp:(NSString *)operation requestData:(id)requestData bridge:(id)bridge url:(NSString *)url tag:(NSString *)tag;
- (void)captureResponse:(id)response tag:(NSString *)tag;
- (void)dispatchResponse:(id)response;

// ---- v4.0.12 日粒度状态（证据：today @ 0xe5994 -> _getCurrentDateString @ 0x53020
//      用 en_US_POSIX + yyyy-MM-dd；markDone: @ 0xed0d0 把 today 写入 defaults）----
- (NSString *)today;
- (BOOL)isDateInToday:(id)date;
- (void)markDone:(NSString *)key;
- (BOOL)isDoneForDateKey:(NSString *)key;

// ---- 森林受限标记（证据：markForestRestricted: / forestRestricted ivar）----
// 二进制只有 getter + 自定义 markForestRestricted:，没有 setForestRestricted:，故 readonly。
@property (nonatomic, assign, readonly) BOOL forestRestricted;
- (void)beginRound;                                  // 证据 0xe5478
- (void)markForestRestricted:(NSString *)reason;     // 森林受限标记
- (void)handleMakeSnackResponse:(id)response;        // 证据 0x6c058


// ---- 场景 handler：activityInfo / 每日捐蛋（证据 @ 0xe61b4），其余 handler 见下 ----
- (void)handleActivityInfoResponse:(id)response;
- (void)runEggDonationIfPossible;

// ---- 小鸡厨房 · 做面包（证据：runMakeSnackIfPossible @ 0x6b130、
//      handleKitchenEnterResponse: @ 0x6b6a0、afpSendMakeSnackCount: @ 0x6bcd4）----
@property (nonatomic, assign) double makeSnackKitchenSentAt;
@property (nonatomic, assign) double makeSnackSentAt;
@property (nonatomic, assign) NSInteger makeSnackReservePending;
@property (nonatomic, assign) NSInteger makeSnackPlannedCount;
@property (nonatomic, assign) NSInteger makeSnackCostFood;
- (void)runMakeSnackIfPossible;
- (void)handleKitchenEnterResponse:(id)response;
- (void)afv4_sendMakeSnackCount:(NSInteger)count;

// ---- 任务后收页 / 抓包落盘（证据：closeTopH5ContainerIfNeeded @ 0xebe68、
//      ustring「完整回包写入 afp_net_日期.log」）----
- (void)closeTopH5ContainerIfNeeded;
- (void)afv4_writeNetCapture:(id)response tag:(NSString *)tag;

// ---- 助农证书 / 刮卡（证据：runSupportAgriIfPossible @ 0x6729c）----
@property (nonatomic, assign) NSTimeInterval supportAgriIndexSentAt;   // 0xdf604/0xdf620
@property (nonatomic, assign) NSTimeInterval supportAgriClaimSentAt;   // 0xdf644/0xdf660
@property (nonatomic, assign) NSTimeInterval supportAgriDrawSentAt;    // 0xdf684/0xdf6a0
@property (nonatomic, assign) NSInteger supportAgriDrawBalance;         // 0xdf6c4/0xdf6e0
@property (nonatomic, assign) NSInteger supportAgriDrawRounds;          // 0xdf704/0xdf720
@property (nonatomic, copy) NSString *supportAgriDrawActivityId;        // 0xdf5b0/0xdf5cc
@property (nonatomic, copy) NSString *supportAgriPeriodId;              // 0xdf55c/0xdf578
- (void)runSupportAgriIfPossible;

// ---- 助农回包（证据：handleSupportAgriIndexResponse: @ 0x67680）----
- (void)handleSupportAgriIndexResponse:(id)response;
- (void)afv4_sendSupportAgriClaimPeriod:(NSString *)periodId stage:(NSString *)stageId
                                  medal:(NSString *)medal reward:(NSInteger)reward;
- (void)afv4_sendSupportAgriEnterDraw:(NSString *)activityId;

// ---- 助农刮卡回包（证据：handleSupportAgriDrawResponse: @ 0x6a130）----
- (void)handleSupportAgriDrawResponse:(id)response;
- (void)afv4_sendSupportAgriBatchDraw:(NSString *)activityId times:(NSInteger)times;
- (void)afv4_sendSupportAgriSingleDraw:(NSString *)activityId;
- (void)afv4_logSupportAgriPrize:(id)prize;

// ---- 包裹游历（证据：runParcelJourneyIfPossible @ 0xe7b30、
//      handleParcelQueryResponse: @ 0xe7ed8、handleParcelListQueryResponse: @ 0xe82e0、
//      handleParcelReceiveResponse: @ 0xe90a4、handleParcelBalanceResponse: @ 0xe9564）----
- (void)runParcelJourneyIfPossible;
- (void)handleParcelQueryResponse:(id)response;
- (void)handleParcelListQueryResponse:(id)response;
- (void)handleParcelReceiveResponse:(id)response;
- (void)handleParcelBalanceResponse:(id)response;

// ---- 青春特权（证据：runYouthIfPossible @ 0xeaa00、handleYouthCheckInResponse: @ 0xeadac、
//      handleYouthLotteryIndexResponse: @ 0xeb270、handleYouthDrawResponse: @ 0xeb604）----
- (void)runYouthIfPossible;
- (void)handleYouthCheckInResponse:(id)response;
- (void)handleYouthLotteryIndexResponse:(id)response;
- (void)handleYouthDrawResponse:(id)response;

// ---- 金豆矿工试玩（证据：runMinerTrialIfPossible @ 0xe97d0、
//      handleMinerIndexResponse: @ 0xe9bcc、handleMinerFinishResponse: @ 0xea5d0）----
- (void)runMinerTrialIfPossible;
- (void)handleMinerIndexResponse:(id)response;
- (void)handleMinerFinishResponse:(id)response;

// ---- 慈善账户 / SOLDBY 自营捐蛋（证据：handleCharityAccountResponse: @ 0xe5d3c、
//      handleSoldByProjectInfoResponse: @ 0xe6cac、handleDonationResponse: @ 0xe76f8）----
- (void)handleCharityAccountResponse:(id)response;
- (void)handleSoldByProjectInfoResponse:(id)response;
- (void)handleDonationResponse:(id)response;

// ---- 页面动作分发（证据：-[AntForestManager checkAndTriggerPageActionsForUrl:] @ 0x5ebc8）----
// 按页面 URL 触发对应场景的查询/领奖，最后按 enableBackgroundAllScenes 调度后台全场景。
- (void)afpCheckAndTriggerPageActionsForUrl:(NSString *)url;

// ---- 后台全场景 / 自动开任务页 / 委派回查（证据：runAllScenesBackground @ 0x5d3c0、
//      afpAutoOpenTaskPages @ 0x5e6b4、repollAfterDelegation: @ 0xeb8e4）----
- (void)runAllScenesBackground;
- (void)afpAutoOpenTaskPages;
- (void)repollAfterDelegation:(NSString *)operation;

@end
