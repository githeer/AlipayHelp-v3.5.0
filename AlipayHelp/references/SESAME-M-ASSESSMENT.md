# Sesame-M 移植评估（对照 alipayHelp 3.5.8）

> 调研对象：<https://github.com/aw1y2z/Sesame-M/tree/main>（GPL-3.0，Android/libxposed）
> 评估基线：本地 `alipayHelp` 3.5.8（iOS/TrollFools dylib，MIT）
> 性质：**只读调研，未改动任何代码**。本地仓库仅新增本文件。
> 方法：克隆 Sesame-M 全量源码逐模块读实现；对照本地 `rebuild/`+`capture/` 证据与文档；量化 operation/字段/行数。
> 相关笔记（本机临时目录，可删）：`%TEMP%\sesame-m-research\notes\{local-inventory.md,sesame-mechanism.md}`。

---

## 一、结论先行

**结论：可移植，但移植的不是"代码"，而是"operation + 请求体 + 时序 + 校验语义"。**

1. **协议同源，通道同源。** 双端都是 `alipay.<domain>.<h5>.<op>` 的宿主 H5 RPC；Android 走 `RpcBridgeExtension.rpc`（`hook/ApplicationHook.java:1004`），iOS 本地已实现等价发包原语 `flushOp:requestData:bridge:url:tag:`（`rebuild/RecoveredV4012/classes/AFV4Modules.m:145`），报文模板结构一致（`[{"handlerName":"rpc","data":{…"operationType":…"getResponse":true},"callbackId":…}]`）。**不需要新建通道。**
2. **Sesame-M 业务层几乎不依赖 Android UI。** 全仓 grep 页面打开/小程序入口只命中验证码 UI 与只读抓包（`hook/MiniProgramHook.java:27-33` 明确"只读记录、不改请求"）。14 个模型里除**验证码滑块**、**步数注入**、**保活/唤醒**、**第三方网关（无纸阅读/游戏中心）**外，其余都是"发 RPC + sleep + 解析回包"。
3. **真正的架构差异只有一个：页面耦合度。** Sesame-M 的 RPC 与页面解耦（模块线程直接发包）；本地 3.5.8 是**被动 URL 驱动**——`moduleIdForURL:` / `registerBridge:url:moduleId:` / `runModule:`（`spec.md:42`、`analysis.md:71`），且 `flushOp` 前置条件是 `if (!bridge …) return;`。**这一条决定了是"补几十个 operation"还是"重建整个调度范式"**，必须先做实验验证（见 §六 E1/E2）。
4. **最大隐性成本是配置面与 UI。** Sesame-M 有 **337 个配置字段**、14 个模型、Compose+Miuix 界面；本地只有 ~20 个 `enable*` 开关 + 7 个 UIKit 面板。功能照搬会立刻撞上"没有地方放开关"的问题。
5. **许可证必须先决策。** 本地 `rebuild/LICENSE` 是 **MIT**，Sesame-M 是 **GPL-3.0**。逐段翻译 Java 进 MIT dylib 会让整个分发物成为 GPL 衍生物（上一轮 GR 评估中已按 GPLv3 口径处理，本仓库应统一为 GPL-3.0 或取得作者例外）。

**规模感（量化）**

| 项 | Sesame-M | 本地 3.5.8 |
|---|---|---|
| 业务层 Java 行数 | ≈33.6k（antForest 9,557 / antFarm 6,005 / antMember 4,200 / antSports 2,914 / antOrchard 2,550 / antOcean 1,991 / goldenbeans 1,973 / antStall 1,566 / antDodo 1,064 / protectEcology 866 / greenFinance 705 / antGame 357 / ancientTree 176 / readingDada 83） | 源码 `alipay.* / com.alipay.*` operation **73 个**（`rebuild/AntForestManagerV3328Merged.m` + `AFV4Modules.m`） |
| RPC operation | 源码引用 **183 个** | 二进制静态提取 78 个（v3.3.28-ci）、v4.0.12 另 22 个 |
| 配置字段 | **337** | ~20 开关（`objectForKey:` 命中 77 键，`enable*` 约 20） |
| 模型/分组 | 14 个 Model 类（`model/base/ModelOrder.java`） | 4 个面板 tab（森林/庄园/农场/全部）+ 7 个设置面板 |
| operation 交集 | — | 与二进制 78 个的交集仅 **22 个** |

> 注意：交集小**不是**移植障碍。两端调的是同一批服务端接口，iOS 侧没出现过的 operation 很可能仍可调用，差别在"谁来驱动它"。

---

## 二、架构对照

| 维度 | Sesame-M（Android） | 本地 3.5.8（iOS） |
|---|---|---|
| 入口 | libxposed：`Application.attach`（`hook/ApplicationHook.java:329`）后接管，`H5AppRpcUpdate.matchVersion` 恒 false 关版本校验（`:349`） | TrollFools 注入 + ObjC Runtime：单构造函数 `installHooks`（`rebuild/PortEntryV3328Merged.m:3722-3773`），`NSProcessInfo` 加标记 selector 防重入（`:3727`） |
| 发包 | 新通道 `RpcBridgeExtension.rpc`（16 参）/ 旧通道反射 `H5RpcUtil`（`rpc/bridge/NewRpcBridge.java:44`、`OldRpcBridge.java:48`） | ①JS 桥：`_doFlushMessageQueue:url:`（`AntForestManagerV3328Merged.m:743-747`）②`evaluateJavaScript` 注入 `AlipayJSBridge.call('rpc',…)`（`:3377` 等 6 处）③`AFV4Modules flushOp:`（`AFV4Modules.m:145-167`） |
| 页面依赖 | **无**（模块线程可发任意 op） | **强**：按 URL 识别模块并绑定 `PSDJsBridge`，`blindTrigger` 兜底 |
| 调度 | `Handler(Looper).postDelayed` + `AlarmManager` + `PARTIAL_WAKE_LOCK` + 前台通知（`:508`、`:943-947`、`:1267-1271`） | `NSTimer`(≤0→300s)+5s `dispatch_source` 心跳+1s 定时轮询+后台音频/`beginBackgroundTask` ~20min |
| 持久化 | 每 uid 一份 `Status` JSON + `ConfigV2` JSON（`util/Status.java:750-809`） | `NSUserDefaults`（开关/统计/缓存）+ `Documents/AntForestPort/*.log` |
| 并发 | 2N 线程池 + `BaseTask` CAS 单飞 + `RunGeneration` 协作取消（`data/task/BaseTask.java:21,92`） | 主线程 + `pending*` 队列 + 代际计数（`releaseSelfPriorityForCycle:reason:`） |
| 校验语义 | `success`/`isSuccess`、`desc=="处理成功"`、`memo=="SUCCESS"`、`102` 繁忙、`400000040` 不支持→`TaskAlternative`（`util/MessageUtil.java:184-433`） | 已有等价判断（`success`/`isSuccess` 键、`resultMsg`），但**没有** `400000040` 降级与 `102` 退避语义 |

---

## 三、功能覆盖矩阵（按 Sesame-M 的 14 个模型分组）

图例：**✔ 已实现**（本地有等价实现）/ **◐ 部分**（骨架或只覆盖一条路径）/ **✘ 缺失** / **⚠** 可移植但要先解决 iOS 侧前置条件

### 1. 基础/全局（`BaseModel` + `AppConfig`）
| 功能 | 本地 | 备注 |
|---|---|---|
| 执行间隔 `checkInterval`(50min) | ✔ | 本地默认 300s，可配置 |
| 定时执行 `execAtTimeList`、定时唤醒 `wakenAtTimeList` | ◐ | 有定时收取/浇水，无"唤醒+仅能量时段"的精确闹钟模型 |
| 只收能量时段 `energyTime`(0700-0731) | ✘ | 无 |
| 超时重启 `timeoutRestart`、异常等待 `waitWhenException`(60min) | ◐ | 有 `scanDeadlockWatchdog`(35s 强制解锁) 与 `ForestPauseTime`；无完整等价 |
| 新接口开关 `newRpc` | ✔ | 本地已是新通道 |
| RPC 请求列表 `rpcRequestList` | ✘ | 无（调试用途） |
| 配置备份 `backupConfigDays` | ✘ | 无 |
| 气泡/Toast | ✔ | `UIView+Toast` |
| 好友统计（周/累计、排序搜索） | ◐ | 有今日/累计统计，无好友榜统计面板 |

### 2. 森林（`AntForestV2` / `AntForestEnergy` / `AntForestTask` / `AntForestProp` / `AntForestPatrol` / PK / 合种 / 装扮 / 抽抽乐）
| 功能 | 本地 | 依据 |
|---|---|---|
| 收自己能量、收好友能量、一键收、不收取名单 | ✔ | `autoCollectBubbles` `AntForestManagerV3328Merged.m:7161`、`collectEnergy:1920`、`skipUsers` |
| PK 榜（全段位分页） | ✔ | `queryEnergyRanking:7081/:7099`、`fillUserRobFlag:7112` |
| 浇水/返水 | ✔（部分） | `waterTransferOnce:776`、`transferEnergy:808/:809`；`returnWater` 三种档位未完全对齐 |
| 复活好友过期能量 | ✔ | `reviveEnergy:signId:`（Sesame 用 `collectRebornEnergy`，op 名不同） |
| 能量雨（v2 多 canvas/合成触摸/网格兜底） | ✔（更强） | 本地是 JS+合成 `UITouch` 真玩；Sesame 走 `startEnergyRain` 等 RPC（`AntForestGame.java`） |
| 打地鼠（6 秒拼手速） | ✔ | `installEarnEnergyCollector:958`（本地 JS 版） |
| 保护罩检测与 skipUsers、自动续保护罩 | ◐ | 有检测（`protectBubble:578`）；**无** `autoUseShieldCard`/`continuousUseShieldHour` 自动续 |
| 首页动物在岗巡护能量 | ✔ | `queryUsingCreatureInfo:1723`、`collectMonopolyCreatureEnergy:1767/:1802`、`collectAnimalRobEnergy:1815` |
| 保护地巡护（新版） | ◐ | `installPatrolAutoPilot:949`；Sesame 另有独立 `userPatrol` 巡护 op 全套 |
| 寻宝/抽奖 | ◐ | `isLotteryURL:122`、`queryLotteryTaskListWithForce:2837`；Sesame 有 `opengreen` 系列 + `TaskAlternative` 降级 |
| 森林任务/签到/领奖（每日礼盒、阶梯奖） | ✔ | `queryTaskList:2798`、`queryCommonSign:2812/:3066`、`claimVitalityStageAwardsIfNeeded:3339` |
| **道具收集/赠送**（`queryPropList`/`collectProp`/`giveProp`/`queryAnimalPropList`） | ✘ | 6 条流程全缺 |
| **合种浇水/团队**（`teamWater`、`greenmatrix.love.*`） | ✘ | 仅个人浇水；团队模式切换恢复未实现（`AntForestTeam.java:17-19`） |
| **PVP 1V1**（`queryPvpHomeInfo`/`receivePvpRewards`） | ✘ | 131 行，最易补 |
| **装扮**（`listUserDressForBackpack`/`wearDress`/`takeOffDress`） | ✘ | 164 行 |
| **抽抽乐/森林乐园**（`ForestChouChouLe`） | ✘ | 本地只有寻宝 |
| **每日任务礼盒** `collectGiftBox`、`medicalHealth`、`marketBrowseTask`、`greenRent` | ✘ | 小体量 |
| **无纸阅读**（`ReadForestTask`） | ✘ | ⚠ 见 §四-D，需 authCode + 第三方 `m.zhangwenwh.com` |

### 3. 庄园（`AntFarm`，~90 个 `alipay.antfarm.*` op）
| 功能 | 本地 | 备注 |
|---|---|---|
| 进入庄园、任务列表/做任务/领奖、签到、喂养、收肥料、加速 | ✔ | `enterFarm`、`listFarmTask`、`doFarmTask`、`receiveFarmTaskAward`、`feedAnimal`、`collectManurePot`、`syncAnimalStatus` |
| 小课堂答题 | ✔ | `executeClassroomAnswerScript:5592` |
| 每日捐蛋、厨房做面包 | ✔ | `enableEggDonation`、`enableMakeSnack`（v4 层） |
| 召唤/雇佣/遣返、投喂好友、请走动物、通知好友、爱心捐赠、家庭、睡眠、装扮焕新、收麦子/送麦子、抽奖机、商城买道具、游戏中心、日记 | ✘ | Sesame 5.9k 行 20+ 流程；本地仅 7 条路径 |
| 视频任务（伪造观看：`queryTabVideoUrl`→`videoDeliverModule`→sleep 15.1s→`videoTrigger`） | ✘ | **纯 RPC，极易移植**（`AntFarm.java:1891-1918`） |

### 4. 新村（`AntStall`，21 op）
**✘ 全缺**。本地只有 `ExtModules` 的 `antstall` 模块 id 骨架（`rebuild/RecoveredV3328/classes/AntForestExtModules.m:46-47`）。Sesame 1,566 行、21 个 RPC（摆摊/收摊/贴罚单/丢收肥料/请走小摊/任务/助力就业/解锁新店），**纯 RPC，性价比最高的一批**。

### 5. 农场（`AntOrchard`，27 op）
| 功能 | 本地 | 备注 |
|---|---|---|
| 果园首页/选种/播种/签到/施肥/宝箱 | ◐ | `orchardIndex`、`orchardSelectSeed`、`orchardSpreadManure`、`orchardSign`、`point.queryTreasureBox/openTreasureBox` |
| 抽抽乐、乐园（游戏停留任务）、摇钱树、分享助力、批量施肥(5 次)、`submitUserPlayDurationAction` | ✘ | 停留时长靠直接 RPC 伪造（`AntOrchardGameStayTask`） |

### 6. 保护（`ProtectEcology`，866 行）
合种/碳中和/保护森林/保护动物/保护地/保护海洋：**✘ 基本缺失**（本地只有保护地巡护半边）。op 包括 `cooperateWater`、`queryCooperatePlant`、`queryCooperateRank`、`applyGoldAnimalCert`、`queryTreeForExchange`、`ocean.exchangeTree`、`charityactivity.rubick.*`。

### 7. 古树（`AncientTree`，176 行、4 个 op）
**✘ 全缺**，但是**最容易移植的模块**（`alipay.greenmatrix.rpc.h5.ancienttree.{homePage,districtDetail,projectDetail,protect}`），半天到一天工作量。

### 8. 物种（`AntDodo`，1.1k 行、17 op）
**◐ 只有骨架**：本地 `ExtModules` 有 `dodo` id + JS 注入，无 RPC 实现。Sesame 全 RPC（任务/抽卡/万能卡/图鉴勋章/帮抽/赠送），**可直接移植**。

### 9. 海洋（`AntOcean` + `AntAifish`，2.0k 行、18 op）
| 功能 | 本地 | 备注 |
|---|---|---|
| 海洋任务、清理自己/好友海域、首页、好友页 | ✔ | `queryTaskList:2918`、`cleanOcean:1973`、`cleanFriendOcean:1993`、`queryFriendList:2027` |
| 摸鱼（`antaiFfish.h5.*` 7 op） | ◐ | 本地 `enableAutoAIFish` 走 `listTaskopengreen` scene `ANTAIFISH`（任务页路线），非海洋摸鱼 op 全套 |
| 万能拼图（`combineFish`）、潘多拉/修复海域（`repairSeaArea`）、`switchOceanChapter`、`exchangeProp`、`exchangeTree`、养殖详情 | ✘ | 可直接补 |

### 10. 运动（`AntSports`，2.9k 行、15 流程）
**◐ 只有步数基础**：本地 `AFStepSimulator`（`rebuild/antforest/StepSimulator.m:153-155`）hook `APStepInfo`/`CMPedometerData`/`HKStatistics`；**零 sports RPC**。
⚠ Sesame 侧的关键机制是 **把步数写进宿主计步器**（`AntSports.java:152` hook `PedometerAgent#readDailyStep`、`:196-198` 经 `com.alibaba.health.pedometer.intergation.rpc.RpcManager` 推送）。iOS 需先确认：**行走路线服务端认的是"宿主上报的步数"还是"本地 hook 的返回值"**——这决定运动模块能否移植（见 §六 E4）。

### 11. 会员（`AntMember`，4.2k 行、21 op）
**✘ 全缺**（本地 `ExtModules` 只有 `loanpromo` id）。含：签到日历、任务申报、广告任务（复用浏览任务：`doBrowseTask` + sleep，**不需要真看广告**）、积分球/芝麻粒/芝麻分、游戏中心、我的快递、黄金票、福利金。
⚠ `member.benefits.queryItemsInMemberV2` 在模块线程返回 `XRiverNotFound`，**只能在福利金页面内调用**（`WelfareFund.java:18-19`），此类"页面作用域 op"是移植时唯一的硬钉子。

### 12. 经营（`GreenFinance`，705 行、8 op）
**✘ 全缺**（打卡/收取/捐助/`PointCollectService.batchSteal`）。体量小，**易移植**。

### 13. 金豆（`goldenbeans`，9 文件 1,973 行）
**◐ 只有 v4 的 `enableMinerTrial`**（`com.alipay.goldenbean.miner.index`）。缺签到/挖矿全流程/任务领奖/乐园抽奖/肥料兑换。其中"需看广告"环节 Sesame 主动放弃（`GoldenBeansMiner.java:17`、`:102`），移植时可原样保留该取舍。

### 14. AI 答（`AnswerAI` + `CustomAI`，450 行）
**◐** 本地有庄园小课堂脚本答题（静态题库），无自定义 LLM 接口。Sesame 走用户自填 `customAIUrl`（默认 `https://api.deepseek.com`）。⚠ 引入外部出网依赖（OkHttp），iOS 侧需 `NSURLSession` 直连，注意 ATS 与隐私。

### 15. 其他
- **游戏中心/森林乐园**：Sesame 走第三方 `https://gamesapi2.aslk2018.com`（`GameTask.java:116,321`），需 `authorization`/`alipayMiniMark`（`AlipayMiniMarkHelper.java:44-60`，**Andrioid 侧已注明当前宿主不可用**）。⚠ 高风险，建议放弃或仅保留 RPC 半边。
- **验证码滑块**：本地完全没有（Sesame 用 View 树 + `MotionEvent`，`BaseCaptchaHandler.java:116-129`、`MotionEventSimulator.java:146-179`，且版本门 `≤10.6.58`）。iOS 若要补，只能在 WKWebView 内注手势；否则"系统繁忙需滑动验证"会成为硬停。
- **HTTP 控制面（8080）与小程序抓包**：Android-only 调试设施，**不需要移植**。

---

## 四、可移植性分级

| 级别 | 判定 | 包含内容 | 占比 |
|---|---|---|---|
| **A. 纯 RPC + sleep** | 直接可写，主要工作是抄请求体与状态机 | 古树、物种 Dodo、新村 Stall、农场补强、海洋补强、金豆、经营 GreenFinance、森林道具/PVP/装扮/合种/抽抽乐、庄园 20+ 流程、保护（合种/碳中和/动物）、打地鼠 RPC 版、道具赠送 | 约 **70%** 功能 |
| **B. 需 iOS 侧前置能力** | 先把"通道/页面/调度"解决再写 | 会员（页面作用域 op）、运动（步数注入可见性）、庄园视频任务（已确认纯 RPC，落 A）、能量雨 RPC 版 | 约 **15%** |
| **C. 需第三方网关** | 需 authCode + 外部域名 | 无纸阅读（`m.zhangwenwh.com`）、游戏中心/乐园（`gamesapi2.aslk2018.com` + `alipayMiniMark`） | 约 **5%**，建议弃 |
| **D. 无法移植/需重设计** | Android 机制无 iOS 等价 | 验证码滑块自动化、`AlarmManager` 精确唤醒、`WakeLock`、前台通知保活（iOS 用音频/`beginBackgroundTask` 已有替代）、8080 控制面、Compose/Miuix 界面 | 约 **10%** |

---

## 五、必须先解决的四个前置问题（按影响排序）

### P1. 页面耦合：能不能"不打开对应页面"发包？
本地 `flushOp` 要求 bridge 非空（`AFV4Modules.m:145`），`moduleIdForURL:` 决定跑哪个模块。Android 侧没有这个约束。
→ **E1 实验**：在森林首页 bridge 上发 `com.alipay.antfarm.enterFarm`、`alipay.antstall.self.home`、`alipay.antdodo.rpc.h5.homePage`，看服务端是否正常回包。
- 若**能**：本地可改为"一次绑定、全局发包"，工作量按 §四-A 估，架构不必重构。
- 若**不能**：要么每个模块等对应页面（体验差、被动），要么补"程序化打开页面"（`alipays://` scheme / 直接 push `H5WebViewController`），风险立刻上升一档。

### P2. 原生 RPC 通道：`H5RPCCaller.callRPC:completeBlock:` 能否独立发包？
本地持有 `H5RPCCaller.h` 头（`rebuild/antforest/Headers/H5RPCCaller/H5RPCCaller.h`，含 `DTRpcAsyncCaller *_jsRpc` + `PSDSession *_session`），但 3.5.8 里 `portCallRPC`/`hookRPCProbeMethod` 被 `ENABLE_PROBE_LOGS 0` 编译掉了（`PortEntryV3328Merged.m:3212-3215`、`:3278`），**从未真正用过**。
→ **E2 实验**：用一条现成 `PSDJsBridge` 的 session 构造 `H5RPCCaller`，`callRPC:completeBlock:` 直发一条 op。成功则彻底摆脱 WebView 依赖，P1 一并解决。

### P3. 平台字段：`version`/`source`/`osType` 是否需要 iOS 化？
Sesame-M 按宿主版本选 `20250818`/`20240403`/`20230501`（`AntForestRpcCall.java:21-37`），`source=chInfo_ch_appcenter__chsub_9patch`，`listTaskopengreen` 里带 `osType:"android"`。本地模板用 `source=ch_appcenter__chsub_9patch`（少了 `chInfo_` 前缀）。
→ **E3 实验**：同一 op 用 Android 串 vs iOS 串各发一次，比对回包是否一致（`osType` 是否被服务端校验、`chInfo_` 前缀是否必需）。

### P4. 许可证
MIT ↔ GPL-3.0 不兼容方向明确。三条路：
1. 仓库整体改 **GPL-3.0**（与 GR/Sesame-M 一致，上一轮已接受该口径）——最省事、最干净。
2. 只取"协议事实"（op 名、JSON 形状、时序常数、校验文案），全部独立重写——法律上仍属高风险（逐函数翻译难以主张独立）。
3. 联系 Sesame-M 作者要**双许可/例外**——最稳妥，但要等人。

---

## 六、建议的落地顺序（若决定要做）

**第 0 阶段（不写业务代码，1–3 天）**：做 E1/E2/E3 三个真机实验 + 许可证决策。E1/E2 的结论直接决定后面是"加法"还是"重构"。

**第 1 阶段（内核，1.5–2.5 周）**
- 抽出 `AFRpcService`：`request(method, dataJsonArray, relationJson)` + 3 次重试/600ms/50ms per-method 限流 + `2000` 离线/`102` 繁忙/`400000040` 降级语义（对齐 `MessageUtil.java:184-433`、`TaskAlternative.java:17-27`）。
- 每日 flag/计数器（对齐 `Status.java` 的 `hasFlagToday/flagToday/getIntFlagToday` 与 30 个计数器）。
- 任务队列：模型顺序、`check()`+`run()` 单飞、代际取消、`checkInterval` + 能量时段 5 min 夹紧。

**第 2 阶段（高性价比 A 级模块，3–5 周）**：古树 → 物种 Dodo → 新村 Stall → 经营 GreenFinance → 金豆 → 海洋补强。这批**纯 RPC、无外部依赖、用户感知强**。

**第 3 阶段（大模块，6–9 周）**：庄园补 20+ 流程（含视频任务）→ 森林道具/PVP/装扮/合种/抽抽乐 → 农场抽抽乐/乐园/摇钱树 → 保护（合种/碳中和/动物）。

**第 4 阶段（有条件再做）**：会员（先解 P1 页面作用域）、运动（先解 E4 步数）、能量雨 RPC 版。

**明确不做**：验证码滑块、第三方网关（阅读/游戏中心）、8080 控制面、小程序抓包。

**UI 策略**：不要照搬 337 字段。按"模块 → 3–6 个关键开关"重组，沿用现有叶子面板 + 设置面板分组（森林/庄园/农场/新村/物种/海洋/运动/会员/其他），新增字段走既有 `objectForKey:` 默认值体系，避免一次性重写配置层。

---

## 七、风险清单

| 风险 | 影响 | 缓解 |
|---|---|---|
| 跨域 op 被服务端拒（P1） | 架构级：需重构调度或补开页面 | 先做 E1；若失败，只做"页面已开时顺手跑"的增量功能 |
| 页面作用域 op（`XRiverNotFound`） | 会员/福利金类功能不可用 | 限定在对应页面开启时执行；不做后台全自动 |
| `osType`/`source` 平台校验（P3） | 部分 op 回包异常 | E3 比对；必要时按 op 维护平台串表 |
| 步数注入不可见（P4） | 运动/行走/健康岛不可用 | 先验证服务端步数来源；不行则放弃该模块 |
| 验证码 | 触发风控后全线停摆 | 检测到风险提示即降频 + 通知用户手动过验证 |
| GPL 污染 | 法律风险 | 统一改 GPL-3.0 或取作者许可 |
| 配置面爆炸 | 可用性下降 | 精简为 40–60 个开关，其余固定默认 |
| 与现有实现冲突 | 收能量/庄园双实现打架 | 新模块走统一 `AFRpcService`，旧路径逐步迁移，避免双跑 |

---

## 八、一句话回答"能不能移植"

**能，而且大部分值得移植**——Sesame-M 的功能 70% 是"operation 表 + 请求体 + 时序 + 校验语义"，iOS 侧的发包原语和 hook 面已经具备（甚至能量雨这类 UI 自动化本地比 Android 更强）。

**但不要按"移植代码"的方式做**：先花 1–3 天验证 E1（跨域发包）和 E2（原生 RPC 通道），这两个实验决定是"加法"还是"架构重构"；再统一许可证到 GPL-3.0；然后按 A 级模块（古树/物种/新村/经营/金豆/海洋）分批落地，把庄园与森林的大模块放后半程，UI 只保留 40–60 个开关而不是 337 个。
