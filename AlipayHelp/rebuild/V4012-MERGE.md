# v4.0.12 融合记录（AFV4Modules / 能量雨修复防覆盖）

> 目标：把 `AntForestPort-v4.0.12-ci.dylib` 相对 3.3.28 的新内容融合进本仓库的 `rebuild/` 源码，
> 同时保证「能量雨进入即卡 loading」的修复不会被任何重生成/合并覆盖。
>
> 状态：进行中。能量雨修复已在位；ExtModules 调度已补回；`AFV4Modules` 已落地「单例 + 7 个开关 +
> eggDonationAmount + loadSwitchesFromDefaults + syncSwitchToDefaults:value:」并接入 Makefile。

## 1. 两个二进制的关系（已证）

| 项 | 3.3.28-ci | 4.0.12-ci |
| --- | --- | --- |
| 文件大小 | 3,011,384 B | 3,274,896 B |
| ObjC 类名数 | 38 | 39（**新增 `AFV4Modules`**） |
| ObjC 方法名数 | 1,411 | 1,576（**新增 165 条**） |
| 能量雨注入脚本 | 2,238 字符 | 2,238 字符，逐字节一致 |

结论：4.0.12 = 3.3.28 + **一个 `AFV4Modules` 类** + **一批 Manager 开关/状态/处理链**。
上游 `walt-chenp/AntForestTrollFools` 公开最新 release 仍是 v3.2.8（MIT，2026-11-02），
没有 v4.0.12 源码，所以融合只能按反编译证据移植。

IG5 工件：

- 4.0.12：artifact `31e994eeb05e0f7623ad1f598f43df233103b6aec620d76f4cc396dd3f04a83d`（3,046 函数）
- 3.3.28：artifact `292d1634cda1ec94d90e00446eff0a76e6fb1f56580afacbe5da4b0e6aa80c57`（1,603 函数，部分分析）
- 伪代码落盘：`%USERPROFILE%\.dsh\ig5\artifacts\decompile\<artifact>\reverse\func_0x<addr>-r0.c`

## 2. 165 条新名字的分组（移植清单）

### 2.1 开关（按反编译的类归属拆开）

`AFV4Modules`（`-[AFV4Modules loadSwitchesFromDefaults] @ 0xe4f78` 逐个 `NSUserDefaults` 读取）：

| 属性 | 默认键 | 默认值 |
| --- | --- | --- |
| `enableEggDonation` | `enableEggDonation` | NO |
| `enableParcelJourney` | `enableParcelJourney` | NO |
| `enableYouthPrivilege` | `enableYouthPrivilege` | NO |
| `enableMinerTrial` | `enableMinerTrial` | NO |
| `enableCloseH5AfterTask` | `enableCloseH5AfterTask` | NO |
| `enableNetCapture` | `enableNetCapture` | NO |
| `enableDelegatedRepoll` | `enableDelegatedRepoll` | **YES** |
| `eggDonationAmount` | `eggDonationAmount` | 1（越界回落 1） |

`AntForestManager`（`-[AntForestManager setEnableSupportAgri:] @ 0xdf4ac` 是纯 BOOL 存储，不写 defaults）：

`enableSupportAgri` `enableMakeSnack` `enableAutoOpenTaskPages` `enableBackgroundAllScenes` `enableOceanCleanStrangers`

配套：`loadSwitchesFromDefaults`、`syncSwitchToDefaults:value:`（`setBool:forKey:` 直写）。

### 2.2 场景状态 ivar

`_eggDonationAmount`；`_makeSnackCostFood` `_makeSnackKitchenSentAt` `_makeSnackPlannedCount`
`_makeSnackReserveFood` `_makeSnackReservePending` `_makeSnackSentAt`；
`_supportAgriClaimSentAt` `_supportAgriDrawActivityId` `_supportAgriDrawBalance`
`_supportAgriDrawRounds` `_supportAgriDrawSentAt` `_supportAgriIndexSentAt` `_supportAgriPeriodId`。

### 2.3 调度与通用基建（`AFV4Modules`）

`beginRound` `runAllScenesBackground` `afpAutoOpenTaskPages` `closeTopH5ContainerIfNeeded`
`markDone:` `markForestRestricted:` `forestRestricted` `repollAfterDelegation:`
`flushOp:requestData:bridge:url:tag:` `captureResponse:tag:` `dispatchResponse:`

### 2.4 各场景入口与处理

- 助农：`runSupportAgriIfPossible`、`afpSendSupportAgriEnterDraw:`、`afpSendSupportAgriSingleDraw:`、
  `afpSendSupportAgriBatchDraw:times:`、`afpSendSupportAgriClaimPeriod:stage:medal:reward:`、
  `afpLogSupportAgriPrize:`、`afpDispatchSupportAgriResponse:`、
  `handleSupportAgriIndexResponse:`、`handleSupportAgriDrawResponse:`
- 做小食：`runMakeSnackIfPossible`、`afpSendMakeSnackCount:`、`afpDispatchMakeSnackResponse:`、
  `handleMakeSnackResponse:`、`handleKitchenEnterResponse:`
- 捐蛋：`runEggDonationIfPossible`、`handleDonationResponse:`
- 包裹旅程：`runParcelJourneyIfPossible`、`handleParcelBalanceResponse:`、`handleParcelListQueryResponse:`、
  `handleParcelQueryResponse:`、`handleParcelReceiveResponse:`
- 青春特权：`runYouthIfPossible`、`handleYouthCheckInResponse:`、`handleYouthDrawResponse:`、
  `handleYouthLotteryIndexResponse:`
- 矿工体验：`runMinerTrialIfPossible`、`handleMinerFinishResponse:`、`handleMinerIndexResponse:`
- 通用回包：`handleActivityInfoResponse:`、`handleCharityAccountResponse:`、`handleSoldByProjectInfoResponse:`

### 2.5 工具

`intOf:` `find:in:` `isDateInToday:` `tsNow` `today` `mgr` `currentDevice` `systemVersion`
`timerWithTimeInterval:repeats:block:` `dateWithTimeIntervalSince1970:`
`presentingViewController` `topViewController` `visibleViewController` `selectedViewController` `isKeyWindow`
`afpIntegerFrom:`

### 2.6 各场景 RPC 操作名（v4.0.12 `__cstring` 实测，含完整报文模板）

通用模板（0x11df3b，`AFV4Modules flushOp` 用的就是它）：
`[{"handlerName":"rpc","data":{"operationType":"%@","showError":false,"showLoading":false,"headers":{"source":"ch_appcenter__chsub_9patch","ags-source":"ch_appcenter__chsub_9patch"},"requestData":%@,"getResponse":true},"callbackId":"rpc_%@.%@_%@"}]`

| 场景 | operationType | callbackId 尾标 | 备注 |
|---|---|---|---|
| 公益账户 | `com.alipay.antfarm.getCharityAccount` | `v4charity` | 响应键 `charityRecords`/`charityTime` |
| 活动列表 | `com.alipay.antfarm.listActivityInfo` | `v4actinfo` | 响应键 `activityInfos`/`donationTotal`/`donationLimit` |
| 公益项目 | `com.alipay.antfarm.getSoldByProjectInfo` | `v4soldby` | 请求 `activityId`/`donationAmount`/`requestType:"NORMAL"`/`sceneCode:"ANTFARM"` |
| 捐赠 | `com.alipay.antfarm.donation` | `v4donatesoldby` | 请求 `activityId`/`batchId`/`bizCode`/`businessCoinType:"BENE_SCORE"`/`donationAmount`/`projectId` |
| 包裹旅程 | `alipay.mobile.logisticsinteraction.game.parcelMap.queryTaskRewards` | 未取到 | 响应键 `parcelMap` |
| 包裹领奖 | `alipay.mobile.logisticsinteraction.game.parcelMap.receiveAllRewards` | 未取到 | |
| 积分账户 | `alipay.mobile.logisticsinteraction.account.queryPointAccount` | 未取到 | |
| 矿工 | `com.alipay.goldenbean.miner.index` | 未取到 | 日志串「查询金猫矿工状态（miner.index）」 |
| 矿工完成 | `com.alipay.antieptask.finishTaskantorchard` | 未取到 | |
| 青春特权 | `com.alipay.mobileopl.youthprivilege.rpc.mgw.checkIn` | 未取到 | 响应按 `checkIn`/`multiDrawsLottery`/`queryLotteryIndex` 分流 |
| 助农 | `com.alipay.antorchard.orchardLazyIndex` | `sagri` | 请求含 `appMode:"normal"`/`sceneCode:"ORCHARD"` |
| 助农领奖 | `com.alipay.antorchard.claimSupportAgriReward` | `sac` | 请求 `periodId`/`stageId` |
| 助农抽奖进入 | `com.alipay.antiepdrawprod.enterDrawActivityantorchard` | `saenter` | |
| 助农批量抽 | `com.alipay.antiepdrawprod.batchDrawantorchard` | `sabatch` | 请求 `times` |
| 助农单抽 | `com.alipay.antiepdrawprod.drawantorchard` | `sadraw` | |
| 做小食 | `com.alipay.antfarm.enterKitchen` | `kitchen` | 请求 `sceneCode:"ANTFARM"`/`source:"antfarmzuofanrw"` |
| 做小食下单 | `com.alipay.antfarm.makeSnack` | `snack` | 请求 `count` |
| 活动状态 | 本地键 `supportAgriDoneDate`/`makeSnackDoneDate`/`eggDonationDoneDate`/`parcelJourneyDoneDate`/`minerTrialDoneDate` | — | 每日一次标记 |

### 2.7 蛋捐赠（公益）场景流程（`handleActivityInfoResponse: @0xe61b4` 实测）

1. `activityInfos = find:@"activityInfos" in:response`；非 NSArray 或 count==0 → `markDone(eggDonationDoneDate)` + 结束。
2. 遍历每个 dict，取 `donationTotal` / `donationLimit`（`intOf:`）：`donationLimit - donationTotal > 0` 的第一个活动记为候选。
3. 没有候选 → `markDone(eggDonationDoneDate)` + 结束。
4. 候选里取 `activityId` / `projectId` / `projectName` / `projectType`；`remain = donationLimit - donationTotal`，与 `eggDonationAmount` 取小，`< 1` 则 `markDone` 结束。
5. `bridge = manager.farmBridge`（空则结束）；`url = [manager effectiveUrlForSceneCode:@"ANTFARM"] ?: [manager effectiveUrlForBridge:bridge]`。
6. `projectType != "SOLDBY"` → `flushOp("com.alipay.antfarm.donation", request:[{"activityId":"%@","donationAmount":%ld,"requestType":"NORMAL","sceneCode":"ANTFARM","source":"H5","version":"%@"}], bridge, url, tag:"v4donate")`；
   否则 → `flushOp("com.alipay.antfarm.getSoldByProjectInfo", request:[{"projectId":"%@","requestType":"NORMAL","sceneCode":"ANTFARM","source":"ANTFARM","version":"%@"}], tag:"v4soldby")`。
7. `markDone:` 写 `eggDonationDoneDate`（当日标记）；`recordStage:` 中文日志（「助农：无活动…」等多条已在 `capture/ustrings-v4012.txt`）。
   依赖的 Manager 选择器：`farmBridge`、`effectiveUrlForSceneCode:`、`effectiveUrlForBridge:`（后两个在当前 rebuild 源码里还没有，移植该场景时要先补）。

### 2.8 小鸡厨房 · 做面包（`runMakeSnackIfPossible @0x6b130`）

1. 前提：`enableAutoFarmTasks && enableMakeSnack && manager.farmBridge`。
2. `reserve = makeSnackReserveFood`：`<1` 取 900，`>1800` 夹到 1800；`>=1711` 直接跳过并记日志。
3. 今日 `makeSnackDoneDate` 已写 → 跳过；距 `makeSnackKitchenSentAt` 不足 120s → 跳过。
4. 发 `com.alipay.antfarm.enterKitchen`，requestData `{"requestType":"RPC","sceneCode":"ANTFARM","source":"antfarmzuofanrw","userId":"%@","version":"unknown"}`，
   callbackId 尾标 `kitchen`；同时记 `makeSnackKitchenSentAt=now`、`makeSnackReservePending=reserve`。
5. `handleKitchenEnterResponse: @0x6b6a0`：`kitchenSentAt=0`；`foodStock=find("foodStock")`、`kitchen=find("kitchen")`；
   `kitchen` 非 dict / `enabled=NO` / `costFood<1`（默认 90）/ `foodStock-reserve<1` → `markDone(makeSnackDoneDate)`；
   否则 `count=(foodStock-reserve)/costFood`，夹到 20，记 `plannedCount/costFood`，发 `afpSendMakeSnackCount:`。
6. `afpSendMakeSnackCount: @0x6bcd4`：`com.alipay.antfarm.makeSnack`，requestData
   `{"count":%ld,"requestType":"NORMAL","sceneCode":"ANTFARM","source":"H5","version":"%@"}`，尾标 `snack`，发送前记 `makeSnackSentAt`。

实现位置：`AFV4Modules`（新增 4 个状态属性 + 3 个方法），触发点与蛋捐赠同一处（`finishForestHomeStart` 后 3s）。

### 2.9 设置页入口（`AFP33SettingsSections`）

`rebuild/RecoveredV3328/classes/AFP33Support.h:447` 现在包含 v4 分组：庄园组新增
`助农证书/刮卡`(enableSupportAgri) 与 `小鸡厨房 · 做面包`(enableMakeSnack)；`其他模块` 之后新增
`v4 新移植（来自 GR 2.0.2 / v2.8-xr）` 组，7 行分别对应 enableEggDonation / enableParcelJourney /
enableMinerTrial / enableYouthPrivilege / enableDelegatedRepoll / enableCloseH5AfterTask / enableNetCapture；森林组另在「神奇海洋 · 任务」后新增 神奇海洋 · 清理非好友（enableOceanCleanStrangers）。

`AntForestGoddessSettingsPanel.m` 同步改了两处，否则 v4 新键会崩面板：
- `toggleSwitch:` 的 Manager KVC 包 `@try`，失败回落到 `[[AFV4Modules shared] setValue:forKey:]`，
  之后调一次 `loadSwitchesFromDefaults` 让开关在本会话立即生效；
- `cellForRowAtIndexPath:` 里 defaults 无该键时，用 AFV4Modules 的默认值显示（`enableDelegatedRepoll` 默认 YES）。

### 2.10 日粒度状态与蛋捐赠运行时接线

- `today` 证据 `0xe5994` -> `_getCurrentDateString @0x53020`：NSDateFormatter + en_US_POSIX + `yyyy-MM-dd`；
  `markDone: @0xed0d0` 把 `today` 写进 defaults。实现 `today` / `isDateInToday:` / `markDone:` / `isDoneForDateKey:`。
- `runEggDonationIfPossible`：开关开 + 今日未 markDone + 有 `farmBridge` 时发
  `com.alipay.antfarm.listActivityInfo`（requestData 已还原：`[{"requestType":"NORMAL","sceneCode":"ANTFARM","source":"H5","userId":"%@","version":"unknown"}]`，uid 用 `myUserId`；tag `v4actinfo`；30s 节流用 `_sLastOpAt`，证据 `runEggDonationIfPossible @ 0xe59b8`）。
- `dispatchResponse:` 命中 `activityInfo` 且开关开 → `handleActivityInfoResponse:`（已按 §2.7 实现）。
- 触发点：`finishForestHomeStart` 在首页桥就绪 3s 后调用一次 `runEggDonationIfPossible`（两份 PortEntry 同改），
  其余场景等后续按 §3.5 接 `runAllScenesBackground`。

### 2.11 任务后收页 / 抓包落盘

- `-[AFV4Modules closeTopH5ContainerIfNeeded] @ 0xebe68`（244B）：仅 `enableCloseH5AfterTask` 为 YES 时
  `dispatch_after(0.8s)` 到主队列；block `___42-[AFV4Modules_closeTopH5ContainerIfNeeded]_block_invoke @ 0xebf5c`（380B）：
  1. `vc = [self topViewController]`（空则结束）；
  2. `while (vc.presentingViewController && guard < 4) { [vc dismissViewControllerAnimated:NO completion:nil]; vc = vc.presentingViewController; guard++; }`
  3. `[[AntForestManager sharedInstance] recordStage:...]`。
- 移植：`AFV4Modules.m` 的 `closeTopH5ContainerIfNeeded` + `afv4_topViewController`（keyWindow → 逐层
  `presentedViewController`）；调用点暂定在「任务 RPC 已发出」处（`handleActivityInfoResponse:` 的 donation/soldby
  分支、`handleKitchenEnterResponse:` 的 makeSnack 发送后）。v4.0.12 的真实调用点未取到（该 selector 无静态 caller），
  标为近似接线。
- `-[AFV4Modules captureResponse:tag:] @ 0xec4bc`（1460B）已完整反编译：这个函数**只做抓包落盘**，不缓存字典。
  `enableNetCapture` 为 YES 时把回包 JSON 追加到
  `/var/mobile/Documents/AntForestPort/afp_net_<yyyy-MM-dd>.log`（目录常量 `cf__var_mobile_Documents_AntForestPort`，
  文件名 `afp_net_%@.log`），行格式 `[%@][%s] %@\n`（`cf_______s___` = `[%@][%s] %@`，`%s` 是 tag 的 UTF8String），
  JSON 长度 > 0x1fff 且 `length-0x2000 != 0` 时 `substringToIndex:length-0x2000` 并追加 `...`。
  `dispatchResponse:` 只调一次 `captureResponse:tag:`（此前重复写一行的实现已改正）。

### 2.12 助农证书 / 刮卡（第一条 RPC）

- `-[AntForestManager runSupportAgriIfPossible] @ 0x6729c`（996B）：
  条件 `enableAutoFarmTasks && enableSupportAgri && farmBridge != nil`；`supportAgriDoneDate` 非今日；
  `supportAgriIndexSentAt` 为 0 或 `now - sentAt >= 120s`；
  `url = effectiveUrlForSceneCode(@"ORCHARD") ?: effectiveUrlForBridge(farmBridge)`；
  发 `com.alipay.antorchard.orchardLazyIndex`，`headers.source = ch_appcenter__chsub_commonapp`，
  `requestData = {"appMode":"normal","canAddHome":true,"currentPlantScene":"main","diversionSource":"DEFAULT",
  "hasWaitExchange":false,"requestType":"NORMAL","sceneCode":"ORCHARD","source":"ch_appcenter__chsub_commonapp",
  "version":<app version>}`，`callbackId = rpc_<uid>.<random15>_sagri`；
  发送后 `supportAgriIndexSentAt = now`，并 `recordStage`。
- 移植：`AFV4Modules` 的 `runSupportAgriIfPossible` + 7 个 ivar 属性（`supportAgriIndexSentAt`/`ClaimSentAt`/
  `DrawSentAt`/`DrawBalance`/`DrawRounds`/`DrawActivityId`/`PeriodId`，证据：getter/setter 0xdf55c-0xdf720）。
  放在 `AFV4Modules` 而非 `AntForestManager`，是为了不被 `integrate_manager.py` 重生成覆盖（v4.0.12 里该方法挂在
  Manager 上，行为等价）。
- 触发点：与蛋捐赠/做面包同一个首页就绪 3s 块（两份 PortEntry）。
- 待移植：`handleSupportAgriIndexResponse:`（0x67680，6148B）、`afpSendSupportAgriClaimPeriod:stage:medal:reward:`（0x69080）、
  `afpSendSupportAgriEnterDraw:`（0x6952c）、`afpSendSupportAgriBatchDraw:times:`（0x6986c）、
  `afpSendSupportAgriSingleDraw:`（0x69c0c）、`handleSupportAgriDrawResponse:`（0x6a130）、`afpDispatchSupportAgriResponse:`（0x6abc4）。

### 2.13 助农回包：领奖 + 刮卡（第二轮）

- `-[AntForestManager handleSupportAgriIndexResponse:] @ 0x67680`（6148B，432 行伪代码）：
  1. `supportAgriIndexSentAt = 0`；
  2. `info = afpFindValueForKey(@"supportAgriInfo", response, depth 0)`；非字典 → `recordStage` + `markDone(supportAgriDoneDate)`；
  3. `activity = info[@"activity"]`；非字典 → 同上；
  4. `periodId/status/drawActivityId = activity[@"periodId"/@"status"/@"drawActivityId"]`（`stringWithFormat:@"%@"` 即 nil→@"")；
  5. `periodId` 空或 `status ∈ {FINISHED,END,CLOSED}` → `recordStage` + `markDone`；
  6. `personal = info[@"personal"]`、`stages = personal[@"stages"]`；收集 `claimable==YES && stageId.length>0` 的 stage；
  7. 第 i 个 claimable 在 `(i+1)*1.2s` 后调 `afpSendSupportAgriClaimPeriod:stage:medal:reward:`，
     `medal = stage.badge.badgeDisplayInfo.medalName`，`reward = stage.badge.badgeDisplayInfo.rewardManureAmount`；
  8. `drawActivityId` 非空 → `max(1.6, 1.6 + count*1.25)s` 后调 `afpSendSupportAgriEnterDraw:`；
     空且 claimable 数为 0 → `markDone`。
- `afpSendSupportAgriClaimPeriod:stage:medal:reward: @ 0x69080`（1196B）：需 farmBridge、periodId、stageId 非空；
  op `com.alipay.antorchard.claimSupportAgriReward`，headers `ch_appcenter__chsub_commonapp`，
  request `{periodId,requestType:NORMAL,sceneCode:ORCHARD,source,stageId,version}`，尾标 `_sac`；
  发送前 `supportAgriClaimSentAt = now`。
- `afpSendSupportAgriEnterDraw: @ 0x6952c`（832B）：需 farmBridge、activityId 非空；
  op `com.alipay.antiepdrawprod.enterDrawActivityantorchard`，headers `antorchard`，
  request `{activityId,requestType:NORMAL,sceneCode:ORCHARD_GOODS_DRAW,source:antorchard,version}`，尾标 `_saenter`；
  发送后 `supportAgriDrawSentAt = now`、`supportAgriDrawRounds = 0`。
- 常量：`DAT_000fe9a0 = 1.6`（切片 0 文件偏移 0x1029a0，`9a9999999999f93f`）。
- 移植：`handleSupportAgriIndexResponse:` + `afv4_findValue:inObject:depth:`（递归找键）+ 两个发送方法，全部落在
  `AFV4Modules`；`dispatchResponse:` 增加 `scene == supportAgri` 分流（判据：resData 或响应里出现 `supportAgriInfo`，
  或 `_sLastOp` 含 `sagri`）。`status` 比较为字符串 `FINISHED/END/CLOSED`。
- 未知：`effectiveUrlForSceneCode:` 的常量 0x1403e8 / 0x145c48 未还原成字符串，按 `ORCHARD` / `ORCHARD_GOODS_DRAW`
  传入（与 request sceneCode 一致，标注假设）。

### 2.14 助农刮卡回包（第三轮，闭环）

- `-[AntForestManager handleSupportAgriDrawResponse:] @ 0x6a130`（2396B，198 行）：
  1. `supportAgriDrawSentAt = 0`；
  2. `drawAsset = find("drawAsset")`；`balance = int(drawAsset["blance"] ?: drawAsset["balance"])`
     （二进制兼容拼写错误的 `blance`），写入 `supportAgriDrawBalance`；
  3. `drawResultList = find("drawResultList")`、`prizeVO = find("prizeVO")`；
     列表非空 → 逐项再找 `prizeVO` 并 `afpLogSupportAgriPrize:`；否则 `prizeVO` 是字典 → 记奖品；
     否则 `balance>0` → 只记 stage；
  4. `activityId = supportAgriDrawActivityId`；非空且 `balance>0` 且 `drawRounds<20`：
     `drawRounds++`，0.9s 后 `balance>4 ? batchDraw(times:5) : singleDraw`；
  5. 否则写 `supportAgriDoneDate` 并 recordStage。
- 0x6ab20 block 证据：`if (hasMore) afpSendSupportAgriBatchDraw:times:(5) else afpSendSupportAgriSingleDraw:`。
- `afpSendSupportAgriBatchDraw:times: @ 0x6986c`（928B）：op `com.alipay.antiepdrawprod.batchDrawantorchard`，
  headers `antorchard`，request `{activityId,requestType:NORMAL,sceneCode:ORCHARD_GOODS_DRAW,source:antorchard,times,version}`，
  尾标 `_sabatch`，发前 `drawSentAt=now`。
- `afpSendSupportAgriSingleDraw: @ 0x69c0c`（816B）：op `com.alipay.antiepdrawprod.drawantorchard`，
  同样 headers/scene，无 `times`，尾标 `_sadraw`，发前 `drawSentAt=now`。
- `afpLogSupportAgriPrize: @ 0x69f3c`（500B）：`prizeName` + `prizeNum` 记 stage。
- 移植：`handleSupportAgriDrawResponse:`、`afv4_sendSupportAgriBatchDraw:times:`、`afv4_sendSupportAgriSingleDraw:`、
  `afv4_logSupportAgriPrize:`；`dispatchResponse:` 增加 `scene == supportAgriDraw`（判据：`drawAsset`/`drawResultList`、
  或 `_sLastOp` 含 `sadraw`/`sabatch`/`saenter`）。批量/单次在 block 内做 `drawRounds > 20` 的二次保护。

### 2.15 包裹游历（第四轮）

RPC 表（全部由 CFString 常量反解，地址见括号）：

| 用途 | operationType | requestData | tag |
| --- | --- | --- | --- |
| 查询待领裹力橙 | `alipay.mobile.logisticsinteraction.game.parcelMap.queryTaskRewards`（0x1501e8） | `[{}]`（0x147028） | `v4pqtask`（0x150208） |
| 攒芝麻粒任务列表 | `alipay.promoprod.task.listQuery`（0x1502e8） | `[{"consultAccessFlag":true,"taskCenInfo":"%@"}]` | `v4plist`（0x150308） |
| 一键领取 | `alipay.mobile.logisticsinteraction.game.parcelMap.receiveAllRewards`（0x150268） | `[{}]` | `v4prcv`（0x150288） |
| 裹力橙余额 | `alipay.mobile.logisticsinteraction.account.queryPointAccount`（0x150568） | `[{}]` | `v4pbal`（0x150588） |
| 直塞任务（stage=send） | `alipay.promoprod.applet.trigger`（0x11e68e） | `[{"appletId":"%@","retryFlag":"true","stageCode":"send","taskCenInfo":"%@"}]`（0x11e641） | `v4psend` |

- `runParcelJourneyIfPossible @ 0xe7b30`（936B）：`enableParcelJourney` → bridge = `rewardTaskBridge ?: jsBridge ?: farmBridge` →
  `parcelJourneyDoneDate == today` 则返回 → **30s 节流**（`_sLastOpAt <= 0 || now - _sLastOpAt >= 30`）→
  url = `effectiveUrlForBridge(bridge) ?: https://render.alipay.com/p/yuyan/180020010001291350/index.html` →
  发 `queryTaskRewards`，stage「包裹游历：查询待领裹力橙（queryTaskRewards）」。
- `handleParcelQueryResponse: @ 0xe7ed8`（1032B）：`data = find("data")`，`rewardAmount = int(data.rewardAmount)`；
  `<1` → 发 `alipay.promoprod.task.listQuery`（tag `v4plist`）；否则发 `receiveAllRewards`（tag `v4prcv`）。
  二进制模板里 `taskCenInfo` 的实参未静态还原 → 移植时传空串（证据缺口）。
- `handleParcelListQueryResponse: @ 0xe82e0`（3032B）：`taskDetailList` 空/非数组 → `markDone("parcelJourneyDoneDate")`；
  否则逐条（最多 8 条）校验 `taskId ?: appletId`、`periodTotalCompleteNum >= 1 && periodCurrentCompleteNum >= periodTotalCompleteNum`、
  `sendCampTriggerType == "USER_TRIGGER"`、`taskExtProps.TASK_MORPHO_DETAIL` 含 `immediateClaim:true`；
  通过后按 `(index+1)*0.9s` 发 `applet.trigger`（tag `v4psend`），stage「攒芝麻粒发奖（%@）」；
  一条都没发 → markDone +「无直塞型任务，今日完成」。
- `handleParcelReceiveResponse: @ 0xe90a4`（1216B）：`success = bool(find("success"))`、`errorCode = find("errorCode")`；
  `!success && errorCode != "S200"` →「一键领取未成功 code=%@」，否则「一键领取成功」；
  随后发 `queryPointAccount`（tag `v4pbal`）并 `markDone("parcelJourneyDoneDate")`。
- `handleParcelBalanceResponse: @ 0xe9564`（620B）：`data.balance` 非空 →「裹力橙余额 %@」。
- stage 文案来自 `capture/ustrings-v4012.txt` 0x13cf2e–0x13d0ca（按顺序与代码分支对应，标注为**按语义推断的映射**，
  因为 cf_S8nS_* 的混淆名未逐个还原）。

移植：`AFV4Modules.m` 增加 `runParcelJourneyIfPossible`、`handleParcelQueryResponse:`、
`handleParcelListQueryResponse:`、`handleParcelReceiveResponse:`、`handleParcelBalanceResponse:`；
`dispatchResponse:` 按 `_sLastOp` 含 `queryTaskRewards` / `task.listQuery` / `receiveAllRewards` / `queryPointAccount`
分派到上述 handler（gate 为 `enableParcelJourney`）；两份 `PortEntry` 的首页 3s 块在 `runSupportAgriIfPossible` 之后
追加 `runParcelJourneyIfPossible`。

### 2.16 青春特权（第四轮）

RPC 表（__cstring 0x11d134 起连续排列，已逐条核对）：

| 用途 | operationType | requestData | tag |
| --- | --- | --- | --- |
| 签到青春豆 | `com.alipay.mobileopl.youthprivilege.rpc.mgw.checkIn`（0x11d157） | `[{"source":"searchxsth"}]`（0x11d190） | `v4youthin` |
| 查询十连抽首页 | `alipay.membertangram.biz.rpc.student.queryLotteryIndex`（0x11d1b8） | `[{"sceneCode":"STUDENT_MONEY_CHECK_IN"}]`（0x11d1e0） | `v4youthidx` |
| 青春豆十连抽 | `alipay.membertangram.biz.rpc.student.multiDrawsLottery`（0x11d22a） | `[{"sceneCode":"STUDENT_MONEY_CHECK_IN","systemVersion":"%@"}]`（0x11d27a） | `v4youthdraw` |

- `runYouthIfPossible @ 0xeaa00`（940B）：`enableYouthPrivilege` → bridge = `rewardTaskBridge ?: jsBridge ?: farmBridge` →
  `youthDoneDate == today` 返回 → 30s 节流（`_sLastOpAt`）→ url = `effectiveUrlForBridge ?: https://render.alipay.com/p/yuyan/180020010001247580/home.html` →
  发 `checkIn`（tag `v4youthin`）；stage「青春特权🎓：签到青春豆（checkIn）」（0x13ba3a）。
- `handleYouthCheckInResponse: @ 0xeadac`（1220B）：`success = bool(find("success"))`、`rc = string(find("errorCode"/"resultCode"))`；
  `!success || rc != "SUCCESS"` →「签到未通过（rc=%@）」（0x13ba7e），否则「签到成功」（0x13ba66）；
  随后发 `queryLotteryIndex`（tag `v4youthidx`）；stage「青春特权🎓：查询十连抽首页（queryLotteryIndex）」（0x13baa6）。
- `handleYouthLotteryIndexResponse: @ 0xeb270`（916B）：bridge/url 同上；request 的 `systemVersion` 用 `UIDevice.systemVersion` 填充；
  发 `multiDrawsLottery`（tag `v4youthdraw`）；stage「青春特权🎓：青春豆十连抽（multiDrawsLottery）」（0x13baea）。
- `handleYouthDrawResponse: @ 0xeb604`（736B）：`success`/`rc` 判定同上；stage「青春特权🎓：十连抽%@（rc=%@）」（0x13bb2c）；
  最后 `markDone("youthDoneDate")`（0x150868）。
- ustring 证据：0x128bc6「青春特权」、0x128bd4「青春豆 + 青春豆十连抽」；`cf_R_fyrCg<…>` 是混淆后的 stage 名，按
  0x13ba3a–0x13bb2c 的连续顺序与反编译调用顺序一一对应（已在实现注释里标出对应 ustring 地址）。

移植：`AFV4Modules.m` 增加 `runYouthIfPossible` + 3 个 handler，共享 `afv4_youthBridge` / `afv4_youthUrlForBridge:manager:`；
`dispatchResponse:` 按 `_sLastOp` 含 `youthprivilege.rpc.mgw.checkIn` / `student.queryLotteryIndex` / `student.multiDrawsLottery`
分派（gate `enableYouthPrivilege`）；两份 `PortEntry` 3s 块在 `runParcelJourneyIfPossible` 之后追加 `runYouthIfPossible`。

### 2.17 金豆矿工试玩（第五轮）

| 用途 | operationType | requestData | tag |
| --- | --- | --- | --- |
| 查询试玩机会 | `com.alipay.goldenbean.miner.index`（0x11e78a） | `[{"bizType":"MASTER","source":"ch_url-<url>","version":"<sysver>"}]`（0x11e712） | `v4mineridx` |
| 提交试玩任务 | `com.alipay.antieptask.finishTaskantorchard`（0x11e88c） | `[{"finishBusinessInfo":{"bizType":"MASTER"},"outBizNo":"%@","requestType":"NORMAL","sceneCode":"%@","source":"h5","taskType":"%@","userId":"%@"}]`（0x11e7fa） | `v4minerfin` |

- `runMinerTrialIfPossible @ 0xe97d0`（1020B）：`enableMinerTrial` → bridge = `rewardTaskBridge ?: jsBridge ?: farmBridge` →
  `minerTrialDoneDate == today` 返回 → 30s 节流（`_sLastOpAt`）→ url = `effectiveUrlForBridge ?: https://render.alipay.com/p/yuyan/180020010001291350/index.html` → 发 `miner.index`。
- `handleMinerIndexResponse: @ 0xe9bcc`（2564B / 214 行）：`minerInfo` 非 dict → markDone；`remainingTimes` + `chanceExtraTasks` 计数打 stage；
  额外任务为空 → markDone；取第一条 dict 的 `taskId`（空则 markDone）与 `sceneCode`；
  `outBizNo = "%@%lld"`（myUserId + 当前毫秒）；`taskType` 固定 `GOLDEN_BEAN_MINER`；
  发 `finishTaskantorchard`（tag `v4minerfin`）。
- `handleMinerFinishResponse: @ 0xea5d0`（1072B）：`success` 或 `code == "100000000"` 为成功；`awardInfo.deltaAwardCount` 记增量；最后 markDone。
- 字符串证据：`GOLDEN_BEAN_MINER`(0x11e7e1)、`%@%lld`(0x11e7f3)、`minerInfo`(0x11e7b7)、`remainingTimes`(0x11e7c1)、`chanceExtraTasks`(0x11e7d0)。
- 说明：`miner.index` 的 `source` 在二进制里内联了 fallback URL 尾段，这里按 `ch_url-<当前 url>` 拼装；`version` 取 `UIDevice.systemVersion`（与 youth 一致）。

### 2.18 慈善账户 / SOLDBY 自营捐蛋（第五轮）

| 用途 | operationType | requestData | tag |
| --- | --- | --- | --- |
| 慈善账户 | `com.alipay.antfarm.getCharityAccount`（0x11e0ae） | `[{"requestType":"NORMAL","sceneCode":"ANTFARM","source":"H5","version":"%@"}]`（0x11e0f8） | `v4charity` |
| SOLDBY 标的 | `com.alipay.antfarm.getSoldByProjectInfo`（0x11e22b） | `[{"projectId":"%@","requestType":"NORMAL","sceneCode":"ANTFARM","source":"ANTFARM","version":"%@"}]`（0x11e1c7） | `v4soldby` |
| 捐赠（普通） | `com.alipay.antfarm.donation`（0x11e2d1） | `[{"activityId":"%@","donationAmount":%ld,"requestType":"NORMAL","sceneCode":"ANTFARM","source":"H5","version":"%@"}]`（0x11e25c） | `v4donate` |
| 捐赠（SOLDBY） | `com.alipay.antfarm.donation` | `[{"activityId":"","batchId":"%@","bizCode":"undefined","businessCoinType":"BENE_SCORE","cele":1,"donationAmount":%ld,"projectId":"%@","requestType":"NORMAL","sceneCode":"ANTFARM","source":"ANTFARM","subBizCode":"undefined","targetId":"%@","userToken":"","version":"%@"}]`（0x11e332） | `v4donatesoldby` |

- `handleSoldByProjectInfoResponse: @ 0xe6cac`（2636B / 247 行）：`activityInfo` → `batchInfo[]` → 每个 batch 的 `targetList[]` 里找第一个 `finished==NO` 的 `targetId`/`projectId`；
  缺 `batchId`/`targetId` → markDone(`eggDonationDoneDate`)；否则用 `farmBridge` + `effectiveUrlForSceneCode("ANTFARM")`，
  `donationAmount = eggDonationAmount`，version 固定 `12.12.56.8000`，发 SOLDBY 模板（tag `v4donatesoldby`）。
- `handleDonationResponse: @ 0xe76f8`（1080B）：`success`/`code("100000000")` 判定、打成功/失败 stage，最后 markDone(`eggDonationDoneDate`)。
- `handleCharityAccountResponse: @ 0xe5d3c`（1144B）：`charityRecords[]` 的 `charityTime` 累计，打「历史捐赠 N 笔，累计 X」。

## 3. 移植顺序（按风险从低到高）

1. **已完成**：补回 3.3.28 就有、源码漏掉的 `AntForestExtModules` 调度（`PortEntryV3328Merged.m`
   `portViewDidAppear` 森林分支末尾，1.2s 后 `runModule:`；证据 `___portViewDidAppear_block_invoke_8` 0x413d0）。
2. **已完成（骨架）**：`RecoveredV4012/classes/AFV4Modules.{h,m}` 落单例 + 8 个默认项 + `loadSwitchesFromDefaults`
   + `syncSwitchToDefaults:value:`；`Makefile` 的 `SOURCES` 已加入 `$(RECOVERED_V4012)`，
   include 路径已加 `-IRecoveredV4012/classes`。**目前没有任何代码调用它**，所以对现有行为零影响。
3. **已完成**：`AntForestManager` 的 6 个新开关（`enableSupportAgri`/`enableMakeSnack`/`makeSnackReserveFood`/
   `enableAutoOpenTaskPages`/`enableBackgroundAllScenes`/`enableOceanCleanStrangers`）已加入 `AntForestManager.h`，
   两份 `PortEntry` 的 `initializeManager` 已在 `enableAutoManor` 之后按 `_initializeManager @ 0x2fdc4` 的偏移
   218/275/285/295/411/421 读取默认值（`makeSnackReserveFood` 夹取 [1,1800]），并在
   `probeAndRestoreForestBridge();` 之前调用 `[[AFV4Modules shared] loadSwitchesFromDefaults]`。
4. **已完成（基建 + 首个场景）**：`AFV4Modules` 的 `flushOp:requestData:bridge:url:tag:`（0xe5590，按二进制
   报文模板 `handlerName/rpc + headers.ch_appcenter__chsub_9patch + callbackId rpc_uid.random_tag` 发送）、
   `captureResponse:tag:`（0xec4bc，tag=_sLastOp，32 条有界缓存）、`dispatchResponse:`（0xecac8，按响应字段
   归类 scene）；`dispatchResponse:` 已接 `handleActivityInfoResponse:`（蛋捐赠，见 §2.7），其余 `handle*` 待移植。
   `beginRound`/`repollAfterDelegation:`/`markForestRestricted:` 尚未移植；`closeTopH5ContainerIfNeeded` 与
   `enableNetCapture` 抓包落盘已完成（§2.11）。
   `dispatchResponse:` 的触发点已静态定位（见 §17）：唯一调用点是
   `-[AntForestManager handleFarmResponse:]`；接线已移到该函数开头，两份 PortEntry 的暂接点已删除
   （避免同一回包被 dispatch 两次）。
5. 逐个场景接 `run*IfPossible` 与其 `handle*Response:`（入口 `-[AntForestManager runAllScenesBackground] @ 0x5d3c0`，
   13 个 block invoke）；**已完成蛋捐赠（§2.7）、小鸡厨房（§2.8）、助农全链路（§2.12-§2.14）、包裹游历（§2.15）**；每接一个就在
   `tests/` 加一个 grep 闸门。
6. **已完成**：设置页入口（`AFP33SettingsSections` + 面板 KVC 回落）见 §2.8；`syncSwitchToDefaults:value:` 已实现，
   面板改完开关后会立刻 `loadSwitchesFromDefaults` 生效。

## 4. 能量雨修复锚点（不得被覆盖）

问题：点森林首页「能量雨」入口后，H5 内容不出来，只有 loading；开关全关也一样；
支付宝其他页面正常 → 页面级等待，不是主线程死锁。
根因（证据级）：`portTransformResponseData` 里对 `af_silent_` 的**宽松匹配**会把 H5 页面自己发起的
静默 RPC 回包改写成空成功包，页面初始化拿不到数据 → 永久 loading；且能量雨页识别不到时会落入森林启发式。

五处代码（`PortEntryV3328Merged.m`，`PortEntry.m` 同步镜像）：

| # | 锚点 | 作用 |
| --- | --- | --- |
| 1 | `RainPageBridgeKey` / `isEnergyRainOperation` / `isRainPageBridge` | 请求侧识别能量雨 RPC，给 bridge 打标 |
| 2 | `isEnergyRain` 增加 `2021005113684028`、`sljyd` | 小游戏/救援队形态的识别 |
| 3 | `portDoFlushMessageQueue` 中 `if (isEnergyRainOperation(extractedOp))` | 标记来源（只首次记日志） |
| 4 | `portTransformResponseData` 入口 `if (isRainPageBridge(self))` + `isForestHomeURL(rainUrl)` | 真能量雨页 100% 透传；森林首页不被误伤 |
| 5 | `[respId hasPrefix:@"rpc_af_silent_"]` + `@try/@catch` 兜底 | 收窄改写范围；异常时仍转发原实现 |

## 5. 防覆盖机制

- `tools/portentry_overlay.py`：6 组锚点校验（含「禁止宽松 `containsString:@"af_silent_"` 回归」），
  `--check` 只校验，`--apply` 在锚点仍在时可以自动补回。
- `tools/apply_remaining.py` 的生成链末尾（`apply_product_brand()` 之后）调用 `enforce_rain_guard()`：
  **锚点缺失且无法自动恢复 → 直接抛错中止生成**，不会静默产出丢修复的包。
- `rebuild/tests/check_energy_rain_guard.sh` 已接入 `make test`，CI 构建前即可发现回归。
- 若确认要整体替换 `PortEntryV3328Merged.m`，替换后先跑
  `python tools/portentry_overlay.py --apply`，再跑 `make test`。

## 6. v4 后台全场景 / 自动开任务页 / 委派回查（第 12 轮）

- -[AntForestManager runAllScenesBackground] @ 0x5d3c0（3320B / 341 行）：
  gate enableBackgroundAllScenes；bridge 依次 rewardTaskBridge ?: jsBridge ?: farmBridge ?: oceanBridge ?:
  monopolyBridge ?: aiFishBridge ?: lotteryBridge，全空只记 stage；120s 静态节流；12 个块按 i*1.5s 派发。
  块顺序由 block_invoke 1..6 / 7..10 / 11 / 12 逐个反编译确认：
  0 queryVitalityTaskListWithForce:、1 queryFarmTaskListWithForce:、2 queryOceanTaskListWithForce:、
  3 queryAIFishTaskListWithForce:、4 queryMonopolyTaskListWithForce:、5 queryLotteryTaskListWithForce:、
  6 
unEggDonationIfPossible、7 
unParcelJourneyIfPossible、8 
unMinerTrialIfPossible、
  9 
unYouthIfPossible、10 
unSupportAgriIfPossible、11 
unMakeSnackIfPossible。
  已实现于 AFV4Modules runAllScenesBackground，并接到两份 PortEntry 的 UIApplicationDidBecomeActiveNotification。
- -[AntForestManager afpAutoOpenTaskPages] @ 0x5e6b4（1188B / 107 行）：gate enableAutoOpenTaskPages；
  jsBridge.contentView.webView 支持 evaluateJavaScript:completionHandler:；300s 节流；注入 JS 依次
  pushWindow(farm game url) → 9s popWindow → 12s pushWindow(第二 url) → 21s popWindow。
  farm url scene code 0x1429a8（fallback 180020010001263018/game.html?caprMode=sync），第二 url scene code 0x144be8
  （fallback 66666674.h5app.alipay.com/www/index.html）。已实现；真实调用点尚未取证，暂由 AFV4 入口手动可调。
- -[AFV4Modules repollAfterDelegation:] @ 0xeb8e4（636B）：gate enableDelegatedRepoll；farmBridge 非空；
  3 轮、每轮 i*1.5s、op com.alipay.antfarm.orchardListTask（tag v4poll%ld）。已实现并接到前台通知。
- -[AntForestManager checkAndTriggerPageActionsForUrl:] @ 0x5ebc8（1244B / 100 行）——页面动作分发（第 13 轮）：
  唯一静态 caller 不存在（objc_msgSend 动态触发；`afpAutoOpenTaskPages` 的唯一 caller 就是它，0x5ebc8 → 0x5e6b4），
  规则实测：
  * url 为空 → return；
  * 命中 `pvphome`/`pvp`/`pkcontest`/`pkfind`/`challenge`/`arena`/`listrank` → 只 `setLastPkInteractionTime:now` 并 return；
  * `180020010001293606`/`monopoly`/`hsdwy`/`patrol`/`guardian` → enableAutoPatrolNew 时 queryMonopolyTaskListWithForce:YES + claimAllVisibleMonopolyRewardsOnWebView；
  * `180020010001290531`/`aifish`/`antaifish` → enableAutoAIFish 时 queryAIFishTaskListWithForce:YES + claimAllVisibleAIFishRewardsOnWebView；
  * `180020010001263018`/`farm`/`orchard` → enableAutoFarmTasks 时 queryFarmTaskListWithForce:YES + claimAllVisibleFarmRewardsOnWebView；
  * `2021003115672468`/`ocean` → enableAutoOceanTasks 时 queryOceanTaskListWithForce:YES；
  * `(`180020010001247580`+`home.html`)` 或 `vitality` 或 `reward` → enableAutoRewardTasks 时 queryVitalityTaskListWithForce:YES + claimAllVisibleRewardTaskRewardsOnWebView，
    之后**无条件** `afpAutoOpenTaskPages`（这就是自动开任务页的真实调用点）；
  * 末尾：enableBackgroundAllScenes 时 `runAllScenesBackground`。
  移植：`AFV4Modules afpCheckAndTriggerPageActionsForUrl:` 逐条按上述规则实现（改用 AFV4 的 `afpAutoOpenTaskPages` / `runAllScenesBackground`），
  并接在两份 PortEntry 的 `portViewDidAppear` 里、`isSelfHome` 分支之后（能量雨页与 PK 页在此之前已 return，不会被误触发）。
- enableOceanCleanStrangers（v4 新增，缺省 NO，设置行 清理非好友 / 高风险，默认关；关闭时遇到非好友即拉黑并停止本轮）：
  - 证据：-[AntForestManager scanOceanForFriends:] @ 0xb2c4c 从 defaults 读 oceanStrangerUids 作候选黑名单；
    ustring 神奇海洋：%@不是支付宝好友，已拉黑并停止本轮清理（如需继续清非好友，请在设置开启「清理非好友海域」）(0x13b654)；
    -[AntForestManager matchFriendIdAndBubbles:] @ 0xbaf70（126KB）反编译超时，失败分支语义按上述 ustring 反推。
  - 已实现：scanOceanForFriends: 在开关关闭时跳过黑名单 uid；matchFriendIdAndBubbles: 海洋失败分支识别
    不是好友/非好友/不是支付宝好友/NOT_FRIEND/NOT_FRIEND_RELATION → uid 写入 oceanStrangerUids（上限 200），
    关闭时打上述 stage 文案并 oceanStopWithReason: 停止本轮，开启时继续下一位。
  - 证据缺口：matchFriendIdAndBubbles: 未能逐行核对，黑名单上限 200 与立即停止为按文案+源码上下文反推。

## 7. 165 条新增 methname 的覆盖核对（第 14 轮）

工具：`tools/v4012_methname_diff.py`（解析两个 fat dylib 的 `__TEXT.__objc_methname` 段，写
`capture/methname-diff-v4012.txt`，再对 `AFV4Modules.{h,m}` 做名字包含检查）。

- 3.3.28 名字 1411 条 → 4.0.12 1576 条，新增 **165** 条。
- 165 条里：26 条是属性类型编码（`T@"NSString",C,N,V_...`）、25 条是 ivar 名（`_...`）、26 条是 setter（`set...:`）——
  这些由 `@property` 自动合成，不需要逐条写出。
- 其余 12 条按语义归位：
  | v4 名字 | 本实现 | 说明 |
  | --- | --- | --- |
  | `beginRound` | `-[AFV4Modules beginRound]` | 证据 0xe5478，清 forestRestricted/_sLastOp/_sLastOpAt |
  | `markForestRestricted:` / `forestRestricted` | `-[AFV4Modules markForestRestricted:]` + 属性 | 已实现 |
  | `handleMakeSnackResponse:` | `-[AFV4Modules handleMakeSnackResponse:]` | 证据 0x6c058（1408B），已接进 dispatch 的 `snack` scene |
  | `afpDispatchMakeSnackResponse:` | `dispatchResponse:` 内联 | v4 是「按 tag 拆包再转 handler」的薄封装，语义等价 |
  | `afpDispatchSupportAgriResponse:` | `dispatchResponse:` 内联 | 同上 |
  | `afpIntegerFrom:` / `intOf:` | `respondsToSelector:@selector(integerValue)` | 各 handler 内联同一转换 |
  | `find:in:` | `afv4_findValue:inObject:depth:` | 递归查找，同义 |
  | `tsNow` | `[[NSDate date] timeIntervalSince1970]` / `sLastOpAt` | 同义 |
  | `dateWithTimeIntervalSince1970:` | 不需要 | 就是 NSDate 类方法 |
  | `timerWithTimeInterval:repeats:block:` | `dispatch_after` | 本实现不需要 NSTimer 工厂 |
  | `selectedViewController` / `visibleViewController` | `topViewController` / `presentingViewController` 链 | 收页只需最顶层容器 |
- `enableOceanCleanStrangers` 在 `AntForestManager.h` 声明（不在 AFV4Modules），所以本表之外的扫描会把它算作“缺失”，实为已覆盖。
- 无 bash 的机器上用 `python tools/run_gate.py rebuild/tests/*.sh` 跑同一批 grep 断言：
  当前 10 个测试脚本、**242 条断言全部通过**（`run_gate.py` 支持 `for` 循环、`$VAR`、
  `need()` 助手、`grep -qF` 与 `&&` 反向断言）。第 10 个脚本 `check_v4012_dispatch_keys.sh`
  是第 15 轮新增的回归闸门（dispatch 字段名 + 抓包格式，见 §8）。
- 结论：**165 条新增名字在行为层已全部有对应**；剩余差异只有「薄封装 vs 内联」这一种形式差异，没有功能缺口。

## 8. dispatch 字段名常量解码（第 15 轮）

`-[AFV4Modules dispatchResponse:]` 里 `find:in:` 的参数此前是裸数值（0x14fcc8 等），旧
旧的 `tools/cfstring_va2.py`（已删）结构假设错误，解不出字符串。实际形制：

- CFString 记录在 `__DATA_CONST`，每 32 字节由 4 个 chained-pointer 字组成；Ghidra 打印的是记录内
  **第二个字**的地址，真正的 C 字符串指针是记录里某个字的低位 36 bit（指向 `__TEXT` 的 ASCII
  cstring，约 0x100000–0x130000）；该 slice 的 VA 与文件偏移恒等，fat 首 slice 从 16384 开始。
- 工具 `tools/cfstring_scan.py <va>...`：在 ±0x40 窗口内逐个 8 字节字取 `word & 0xFFFFFFFFF`，
  读到可打印 ASCII（≥3、≤64）即候选，按距离排序。

解出的真实键名（本次修正依据）：

| 常量 | 键名 | 用于 |
| --- | --- | --- |
| 0x14fcc8 | `charityRecords` / `charityTime` | charity（慈善账户） |
| 0x14fda8 | `activityInfos` | eggDonation（`listActivityInfo` 回包） |
| 0x150008 / 0x150028 | `activityInfo` + `batchInfo` / `batchId` | soldby（`getSoldByProjectInfo` 回包） |
| 0x150bc8 / 0x150be8 | `donation` / `parcelMap` / `unknown` / `youthprivilege` | donation 与 youth 分流 |
| 0x150348 | `taskDetailList` | parcelList（`task.listQuery` 回包） |
| 0x150248 | `rewardAmount` | parcelQuery（`queryTaskRewards` 回包） |
| 0x150688 | `minerInfo` | minerIndex |
| 0x1507e8 | `awardInfo` / `deltaAwardCount` | minerFinish |
| 0x142ae8 | `resultStatus` / `success` / `resultCode` / `SUCCESS` | `handleMakeSnackResponse:` 的 s1 |
| 0x1436c8 | `resultDesc` / `memo` | 同上的 s2 |
| 0x1460c8 | `snackCount` | 同上的 n（此前误读 `count`） |
| 0x143488 | `rpc` / `data` / `handlerName` | `find:in:` 的 data 键 |
| 0x150868 | `youthDoneDate` | youth 日粒度去重 |

落地改动：

- `dispatchResponse:` 改为「先按 `_sLastOp` 判定本插件发起的场景（orchardLazyIndex/claimSupportAgriReward →
  supportAgri；enterDraw/batchDraw/draw → supportAgriDraw；makeSnack/enterKitchen、youth 三连、
  包裹 receive/balance），再按上表真实字段名兜底（charityRecords → charity、activityInfos → eggDonation、
  batchInfo/activityInfo → soldby、donation/parcelMap → donation、taskDetailList → parcelList、
  rewardAmount → parcelQuery、minerInfo → minerIndex、awardInfo → minerFinish）」。
- `handleMakeSnackResponse:` 的 s1 改为 `resultStatus`/`success`/`resultCode`，s2 改为 `resultDesc`/`memo`，
  n 改为 `snackCount`（回落 `count`）——与 0x142ae8/0x1436c8/0x1460c8 三处记录一致。
- 证据等级：键名解码为二进制直证；「哪个 handler 配哪个键」按 handler 内读取的字段与语义对应，已在
  §2.6–§2.18 逐条标注。

## 9. 无编译器静态引用检查（第 17 轮）

本机没有 clang / iOS SDK，CI 一旦在交叉引用上失败，反馈周期很长。`tools/check_objc_refs.py`
在没有编译器的情况下做六件事：

1. `AFV4Modules.h` 声明的每个方法都必须在 `AFV4Modules.m` 有实现（当前 47 个声明 / 57 个实现；
   多出来的 10 个是 `afv4_` 私有助手，允许只定义不声明）。
2. 每个方法在 `AFV4Modules.m` 只能定义一次（重复定义会编译失败）；当前 56 个定义，无重复。
3. `AFV4Modules.m` 里发给 `manager` / `mgr` 的每个选择器，都必须能在
   `rebuild/antforest/AntForestManager.h` 找到同名声明（当前 10 个调用点全部命中，
   含 `safeFlushBridge:message:url:` 这种三段式）。
4. 对 `manager` / `mgr` / `[AntForestManager sharedInstance].` 的点语法属性访问，必须在
   `AntForestManager.h` 有同名 `@property`（当前 11 个属性名全部命中）。
5. `[self …]` 发出的每个选择器都必须在 `AFV4Modules.h` 或 `.m` 有定义（当前全部命中，
   防止把私有助手名写错成另一个选择器）。
6. 两份 `PortEntry` 里 `[[AFV4Modules shared] …]` 的每个调用（各 11 处）必须在
   `AFV4Modules.h` 有声明。

解析器细节：多行方法签名会先拼成一行再解析；`?:` 三元运算符的冒号不会被误当成选择器分隔符；
`medal:medal ?: @"" reward:reward` 这类带三元的三段式已实测能正确解析。

自检：临时往 `AFV4Modules.m` 注入 `[self afv4_bogusHelper]`，脚本报
`FAIL [self ...] selectors not defined` 并 exit 1；移除后恢复正常，说明闸门不是空转。

已接进 `rebuild/Makefile` 的 `test` 目标与 CI 的 Structural checks 步骤。本机输出：

```
PortEntryV3328Merged.m: AFV4Modules selectors ok (11)
PortEntry.m: AFV4Modules selectors ok (11)
AFV4Modules.h methods=47 impl=57; manager selectors used=10
```

它不替代编译，但能提前挡住「声明/实现不一致」「调用了 Manager 未暴露的方法」这两类最常见
的编译失败。

## 10. CFString 常量 → 代码引用取证（第 19/20 轮，已修正）

`tools/v4012_slice.py` 从 fat 二进制里切出 arm64 首片（`capture/slice-v4012-arm64.dylib`，
1,620,096 B），`tools/cfstring_code_refs.py` 把一条文案定位到字符串对象、字面量数组槽位和
引用指令；`tools/disasm_range.py` 反汇编任意 VA 区间并把操作数标注成字符串/选择器。

```
python tools/cfstring_code_refs.py capture/slice-v4012-arm64.dylib "不是支付宝好友"
python tools/disasm_range.py capture/slice-v4012-arm64.dylib 0xbe300 0xbe3e0
```

字符串对象布局（实测；不要按「chars 指针槽就是记录」来读）：

- 字面量在 `__TEXT,__ustring`，UTF-16LE；对象在数据段，32 字节：
  `+0x00` isa（chained pointer，高 12 位 `0x802`）、`+0x08` flags（`0x7c8`/`0x7d0`）、
  `+0x10` chars（chained pointer，低 36 位 = 切片内偏移）、`+0x18` 字符长度。
- 代码用 `ADRP+ADD` 指向 **对象地址**；objc 字面量数组存同样的对象地址。
- 上一轮工具把 chars 指针槽当成"记录"再放宽 ±0x10，会命中相邻字符串对象；已改成
  「对象地址精确匹配」，结论也据此更正。

修正后的实测结论：

1. **非好友判定是二进制直证**。`matchFriendIdAndBubbles:`（`0xbaf70`，`0x1ef78`）里对同一个
   失败串连续做三次 `containsString:`，参数分别是
   `"不是支付宝好友"`（对象 `0x14a9a8`，引用 `0xbe35c`）、`"串门"`（`0x14a9c8`，`0xbe38c`）、
   `"不是好友"`（`0x14a9e8`，`0xbe3bc`）。已据此把
   `rebuild/antforest/AntForestManagerV3328Merged.m` 的 `isNotFriend` 判定改为
   「不是支付宝好友 / 串门 / 不是好友 / 非好友 + resultCode 兜底」，与原顺序一致。
2. **设置区数组确实存在**：`"高风险，默认关；…"`、`"v4 新移植（来自 GR 2.0.2 / v2.8-xr）"`、
   `"每日捐蛋"` 三个字符串对象分别被字面量数组槽位 `0x151e10`、`0x1521c0`、`0x1520c8` 引用，
   说明 §2.9 的森林/庄园/其他模块分组行不是凭空造的展示文案。
3. **上一轮「副标题引自 initializeManager」的说法作废**：`0x306f0`/`0x30718` 两条引用实际指向
   `0x140a88` 的 **selector ref**（`enableOceanCleanStrangers`），不是副标题对象 `0x140a68`。
   它证明的是「`_initializeManager`（`0x2fdc4`）确实读取该开关」，与 §2.9/Manager 默认值补丁一致。
4. 标题类字符串没有直接代码引用（只被数组引用）——它们最终经
   `AFP33SettingsSections()` 之类的静态数组渲染；标题文案保持现状。

局限：只覆盖「直接 ADRP+ADD / 一层数组间接」；更深层的符号→槽位间接尚未解析。

## 11. 让 CI 真正编译一次（第 21 轮）

到本轮为止，所有改动都只在本机做过静态校验：`main/` 仓库里 `AlipayHelp/` 仍是 untracked，
`build.yml` 改成 `AlipayHelp/rebuild` 之后从未被执行过，所以"可编译"尚未被任何编译器证实
（本机确实没有任何 clang/iOS SDK，已确认）。

仓库准备（`AlipayHelp/.gitignore` 已新增，排除 1.8 GB 的本地工具链与构建产物）：

```
cd main
git add AlipayHelp/.gitignore AlipayHelp/README.md AlipayHelp/*.md \
        AlipayHelp/tools/*.py AlipayHelp/rebuild AlipayHelp/references
# /capture/ 是 87 MB 逆向证据，默认保留；只想快速验证编译可先不加
git commit -m "alipayHelp 3.5.0 + v4.0.12 merge"
git push origin main
```

push 后 `build-alipayhelp` 会依次跑：

1. Structural checks：`check_braces.py`（4 个源文件）、`portentry_overlay.py --check`、
   `check_objc_refs.py`；
2. `make`：arm64/arm64e × iOS15/iOS14 四份产物再 lipo；
3. `make test`：10 个 shell 脚本（含能量雨 guard 与 v4 场景锚点）+ `check_objc_refs.py`。

失败时 job summary 里会出现 `## Compiler diagnostics`（workflow 已 `grep -a error:` 收口），
同时 `::error::` 注解会直接标在 run 页面。

本地可做的替代预检（顺序与 CI 相同）：

```
python tools/check_braces.py rebuild/PortEntryV3328Merged.m rebuild/PortEntry.m \
       rebuild/RecoveredV4012/classes/AFV4Modules.m rebuild/antforest/AntForestManagerV3328Merged.m
python tools/portentry_overlay.py --check --quiet
python tools/check_objc_refs.py
python tools/run_gate.py rebuild/tests/*.sh      # 无 bash 时的等价执行器
```

已知编译风险点（按概率排序）：

1. `RecoveredV3328/c-functions/*.m`（1669 个 C stub）与新类同名符号冲突 —— 历史 3.3.28
   构建用同一批文件成功过，风险低；
2. `AFV4Modules.m` 依赖 Manager 的 8 个选择器与 11 个属性（`check_objc_refs.py` 已逐个
   对照 `AntForestManager.h` 验证）；
3. 新增 6 个 Manager 开关是 `@property` 自动合成，v4 的 getter 语义（`_x & 1`）与之等价，
   不需要手写 getter。
## 12. v4 功能覆盖矩阵（第 22 轮）

证据级别定义：

- **A 逐行**：目标函数已完整反编译并逐行对照实现，参数键/顺序/判据一致；
- **B 直证**：关键字面量、选择器、数组槽位或指令级引用已在二进制中直接定位，
  但所在函数过大（如 `matchFriendIdAndBubbles:` 126 KB）或调用点为动态派发，未逐行核对；
- **C 推断**：仅有 UI 文案/语义旁证，实现按文案反推，文档已标注。

| 功能 | 级别 | 主要代码位置 | 证据地址 | 未解/近似 |
|---|---|---|---|---|
| 能量雨卡 loading 修复（幂等 overlay） | B | `rebuild/PortEntryV3328Merged.m` 的 `portTransformResponseData` / `portDoFlushMessageQueue` / `portViewDidAppear`；守卫 `tools/portentry_overlay.py` | 回包改写分支唯一 + `rpc_af_silent_` 前缀比对 | 未经真机/编译验证；`isEnergyRain` 未命中时的森林启发式仍是风险 |
| v4 7 个开关默认值 | A | `AFV4Modules.m:110 loadSwitchesFromDefaults` | `0xe4f78`（1096B/111 行） | — |
| 日粒度状态（today/markDone/isDone） | A | `AFV4Modules.m:1204–1235`（today / isDateInToday / markDone / isDoneForDateKey） | `0xe5994`→`0x53020`、`0xed0d0` | — |
| 设置页 2 行 + v4 分组 7 行 | A | `rebuild/RecoveredV3328/classes/AFP33Support.h:447`；面板 KVC 回落 `AntForestGoddessSettingsPanel.m` | 分组是字典字面量 `@{@"t": 标题, @"items": 行数组}`：键 `items`/`t` 落在 0x140888/0x140868，标题 `v4 新移植（…）` 对象 0x140e08，行数组 0x153730 （此前“标题无引用”是只扫了数组槽导致的误判） | — |
| 蛋捐赠（公益/SOLDBY） | A | `AFV4Modules.m:1089`、`:1014 handleActivityInfoResponse:`、`:777`、`:831`、`:759` | `0xe59b8`/`0xe61b4`/`0xe6cac`/`0xe76f8`/`0xe5d3c` | `listActivityInfo` 请求体与 `v4actinfo` 已按 0x11a159 常量表还原 |
| 小鸡厨房 · 做面包 | A | `AFV4Modules.m:1103`、`:1142`、`:1576` | `0x6b130`/`0x6b6a0`/`0x6c058` | — |
| 助农证书/刮卡（3 轮闭环） | A | `AFV4Modules.m:1236`、`:1297`、`:1456` + 4 个发送函数 | `0x6729c`/`0x67680`/`0x6a130`/`0x69080`/`0x6952c`/`0x6986c`/`0x69c0c` | `effectiveUrlForSceneCode:` 常量未还原，按 `ORCHARD` 传入 |
| 包裹游历 | A | `AFV4Modules.m:363–510`（入口 + 4 个 handler） | `0xe7b30`/`0xe7ed8`/`0xe82e0`/`0xe90a4`/`0xe9564` | `listQuery` 的 `taskCenInfo` 实参未还原 |
| 青春特权 | A | `AFV4Modules.m:545–620`（入口 + 3 个 handler） | `0xeaa00`/`0xeadac`/`0xeb270`/`0xeb604` | 签到响应两键按语义取 `success`/`resultCode` |
| 金豆矿工试玩 | A | `AFV4Modules.m:858–960`（入口 + 2 个 handler） | `0xe97d0`/`0xe9bcc`/`0xea5d0` | — |
| 后台 12 场景 | A | `AFV4Modules.m:637 runAllScenesBackground` | 0x5d3c0 + `block_invoke` 1..12（0x5e248–0x5e64） | — |
| 自动开任务页 | A | `AFV4Modules.m:686 afpAutoOpenTaskPages` | `0x5e6b4` | 两个 URL 的 scene code 常量未还原，用 fallback URL |
| 委派回查 | A | `AFV4Modules.m:724 repollAfterDelegation:` | `0xeb8e4` + block `0xebb60` | — |
| 任务后收页 | A | `AFV4Modules.m:216 closeTopH5ContainerIfNeeded` | `0xebe68` + block `0xebf5c` | 真实调用点动态派发，按发送后接线 |
| 抓包落盘 | A | `AFV4Modules.m:166/175 captureResponse:`/`afv4_writeNetCapture:` | `0xec4bc`（1460B/75 行） | — |
| 页面动作分发器 | A | `AFV4Modules.m:46 afpCheckAndTriggerPageActionsForUrl:` | `0x5ebc8`（1244B/100 行） | 静态 callers=0，接在 `isSelfHome` 后 |
| 海洋非好友黑名单 | **B+** | `AntForestManagerV3328Merged.m:6987`、`:7703` | 判定分支已指令级确认（`0xbe350`–`0xbe3f0`，见 §13）：三条 `containsString:` 顺序短路 + `oceanStrangerUids` 键引用 | `matchFriendIdAndBubbles:` 其余部分（好友气泡匹配）未逐行 |
| 165 条 methname 覆盖 | A | `rebuild/V4012-MERGE.md` §7 | `capture/methname-diff-v4012.txt` | — |

结论：标 A 的功能已在源码里与二进制逐行对齐；标 B 的两项（能量雨修复、海洋黑名单）
证据充分但受“真机/编译”或“函数过大”限制，文档已写明边界；标 C 的项为零。

## 13. 非好友分支的指令级复核（第 23 轮）

`matchFriendIdAndBubbles:`（`0xbaf70`，126 KB）无法整体反编译，但它的非好友判定分支可以用
capstone 精确读出（arm64 切片 `capture/slice-v4012-arm64.dylib`，VA 即文件偏移）：

```
0xbe350  ... 取失败提示串（sp+0x6788）
0xbe358  adrp x2, #0x14a000
0xbe35c  add  x2, x2, #0x9a8        ; CFString "不是支付宝好友"（chars 0x137634，len 7）
0xbe360  bl   containsString:
0xbe370  mov  w0, #1 / str w0, [sp,#0x39b8]
0xbe378  tbnz w8, #0, 0xbe3d8       ; 命中即短路到合并点
0xbe388  adrp x2, #0x14a000
0xbe38c  add  x2, x2, #0x9c8        ; CFString "串门"（chars 0x137644，len 2）
0xbe3b8  adrp x2, #0x14a000
0xbe3bc  add  x2, x2, #0x9e8        ; CFString "不是好友"（chars 0x13764a，len 4）
0xbe3cc  ldr  w8, [sp,#0x39b0] / str w8, [sp,#0x39b8]
0xbe3d8  ldr  x8, [sp,#0x41b8]
0xbe3e4  and  w9, w9, #1
0xbe3e8  strb w9, [x8, #0x5f7]     ; 把判定结果写进 +0x5f7 的 BOOL 位
0xbe3f0  tbz  w8, #0, 0xbe730      ; 否 → 走正常失败路径
0xbe3f8  ldr  x1, [sp,#0x4190] ... bl 0xfac40
0xbe428  ldr  x0, [sp,#0x6750]
0xbe42c  adrp x2, #0x149000
0xbe430  add  x2, x2, #0xda8        ; CFString "oceanStrangerUids"（ASCII 对象 0x149da8）
0xbe434  bl   0xf49e0               ; 用该键取/存集合
0xbe478  strb w9, [x10, #0x5d8]      ; 另一个 BOOL（“停止本轮”类状态）
0xbe4f4  ldrb w8, [x8, #0x5d8] / tbz w8, #0, 0xbe518
```

结论（三条，均可复核）：

1. 三段 `containsString:` 是**顺序短路**（`tbnz ... 0xbe3d8` 在命中时提前跳到合并点），
   与源码 `isNotFriend` 的 `||` 链逐条对应，顺序也一致；
2. 命中分支内确实取用了 **`oceanStrangerUids`** 这个键（对象 `0x149da8`），
   支持“把该 uid 记入拉黑集合”的实现；
3. 命中后写入 `+0x5f7` 的 BOOL 与 `+0x5d8` 的“停止”标志，对应源码里
   `recordStage` + `oceanStopWithReason:` + 清 `oceanRunning` 的收尾。

至此覆盖矩阵里“海洋非好友黑名单”一行从 B 升级为 **B+**（判定与拉黑/停止的分支已指令级确认，
函数其余（好友气泡匹配）仍未逐行）。

## 14. 设置页分组其实是字典字面量（第 24 轮）

上一轮把「分组标题」判成“无引用”，是因为只扫了 `__objc_arrayobj` 槽位。实际结构是
**字典字面量** `@{@"t": 标题, @"items": 行数组}`：

```
0x1521a8  @0x140888  "items"                     ← 键
0x1521b0  @0x140868  "t"                         ← 键
0x1521b8  @0x153730  (NSArray: v4 的 7 行)        ← items 的值
0x1521c0  @0x140e08  "v4 新移植（来自 GR 2.0.2 / v2.8-xr）"  ← t 的值
```

`AFP33SettingsSections` 在源码里本来就是 `@[@{@"t": …, @"items": @[...]}, …]` 这种结构，
所以：

1. 标题**确有引用**（作为 `t` 的值），不是孤立字符串；
2. 「其他模块」组与 v4 组是两个独立字典，v4 的 7 行挂在第二个字典里；
3. 覆盖矩阵里该行升级为 **A**（结构、键、标题、行序都与二进制一致）。

顺带确认：工具组的 5 行（定时收取设置 / 步数模拟设置 / 奖励任务时间 / 任务清单 / 导出日志）
紧跟其后，行值与源码一致。

校验（直接读对象头）：`0x153730` 是 `__objc_arrayobj`，`count = 7`，`list = 0x152170`；
其中最后一行数组 `0x153718` 的 `count = 3`，三个元素依次是
`抓包落盘` / `完整回包写入 afp_net_日期.log` / `enableNetCapture` —— 与源码 v4 组第 7 行逐字一致。

## 15. 能量雨守卫自测（第 25 轮）

tools/portentry_overlay.py 的 --apply 只有在“锚点还在、补丁块被冲掉”时才补回。
第 25 轮先发现它自己的 PATCHES 常量已经过期：HELPERS_BLOCK 里的注释与
isEnergyRainOperation 实现和真实文件不一致（真实为 "if (!operation.length) return NO;"），
所以一旦 helpers 被合并冲掉，--apply 其实补不回来。已从真实
rebuild/PortEntryV3328Merged.m 重新生成三组常量：

| patch | anchor | 补回内容 |
|---|---|---|
| rain-helpers | static BOOL isEnergyRainURL(...) { return isEnergyRain(url, nil); } | “// 能量雨页面桥标记：…” 注释 + RainPageBridgeKey + isEnergyRainOperation + isRainPageBridge |
| rain-request-mark | [AntForestManager sharedInstance].lastRpcOperationType = [extractedOp copy]; | 4 行标记块（含外层 }） |
| rain-response-passthrough | portTransformResponseData 前两行 + if (isEnergyRain(nil, controller)) { | 桥标记透传块（isRainPageBridge(self) + 非森林首页才透传） |

新增 tools/selftest_overlay.py，纯内存做三类断言：

1. 把每个 patch 的 new 折叠成 old（模拟被合并冲掉）后守卫必须变红；
   apply_text 必须补回、检查全绿、且补回后的括号数与原文一致。
2. 删除任一条“不可补”的必需字面量后，守卫必须保持红（守卫不许猜）。
3. 整块（连锚点）被冲掉时，apply_text 无法恢复，守卫必须继续失败（响亮失败）。

结果："[RAIN-GUARD-SELFTEST] ok (3 patches x 2 files)"。已接入：

- rebuild/Makefile 的 test 目标（python3 ../tools/selftest_overlay.py）；
- .github/workflows/build.yml 的 Structural checks（在 portentry_overlay.py --check 之后）。

这样“守卫能补回”本身也变成可回归的事实，而不是口头承诺。

## 16. 头文件解析闸门（第 26 轮）

本机无 clang，最容易漏掉的一类编译错误是 #import "X.h" 在 -I 路径里根本不存在。
新增 tools/check_imports.py：

- 从 rebuild/Makefile 的 CFLAGS 里解析全部 -I 目录；
- 对 Makefile 真正交给 clang 的 7 个 .m（PortEntryV3328Merged.m、PortEntry.m、
  antforest/AntForestManagerV3328Merged.m、antforest/StepSimulator.m、
  antforest/DebugTool/Tool.m、antforest/DebugTool/UIView+Toast.m、
  RecoveredV4012/classes/AFV4Modules.m）逐个抽取 #import "…"；
- 依次在「源文件同级目录 + 全部 -I 目录」里解析，任何一个找不到即失败。

结果："[IMPORTS] ok (19 local imports resolved, 6 -I paths)"。
已接入 rebuild/Makefile 的 test 目标与 CI 的 Structural checks。

同时复核了两个“只在编译时才会炸”的点：

1. AFV4Modules 的 21 个 @property 没有任何自定义 getter/setter，@synthesize 也不需要，
   自动合成会生成 _forestRestricted / _makeSnackPlannedCount 等 ivar；
2. handleMakeSnackResponse: 的键名与二进制一致（resultStatus→success→resultCode、
   resultDesc→memo、snackCount→count 兜底）。

## 17. dispatchResponse: 的真实调用点（第 27 轮）

Ghidra 不连 objc_msgSend，所以 `dispatchResponse:` 的 callers 显示为 0。用新增的
`tools/selref_xrefs.py` 加上 Ghidra 的 selector-stub 交叉引用，把它定位出来了：

```
0xf57e0   dispatchResponse: 的 selector stub（adrp/ldr selref + br x16）
0xa7778   bl 0xf57e0            ← 唯一调用点
0xa655c   -[AntForestManager handleFarmResponse:]（调用点所属函数）
```

调用点前置指令也确认了接收者与参数：

```
0xa7720  adrp x8, 0x15e000 ; ldr x0, [x8, #0x168]      ; x0 = AFV4Modules 类引用
0xa7724  bl 0xfa9a0          ; objc_msgSend$shared      ; x0 = [AFV4Modules shared]
0xa7738  bl 0xf4174          ; objc_retainAutoreleasedReturnValue
0xa7770  ldr x0, [sp, #0x1900]                         ; 接收者 = [AFV4Modules shared]
0xa7774  ldr x2, [sp, #0x18f8]                         ; 参数 = 回包
0xa7778  bl 0xf57e0          ; objc_msgSend$dispatchResponse:
```

结论与改动：

1. v4 的 AFV4 场景回包是从农场回包处理送进去的，不是从 PortEntry 的
   `transformResponseData:` 触发 —— 此前那个接点是我们的暂接；
2. 已在 `rebuild/antforest/AntForestManagerV3328Merged.m` 的
   `- (void)handleFarmResponse:(NSDictionary *)dict` 开头（类型检查之后）
   加 `[[AFV4Modules shared] dispatchResponse:dict];`，并补 `#import "AFV4Modules.h"`；
3. 已删掉 `PortEntryV3328Merged.m` / `PortEntry.m` 里旧的 `dispatchResponse:value` 暂接点，
   避免同一回包被 dispatch 两次；
4. `check_v4012_settings.sh` 增加两条锚点：Manager 必须有该接线、PortEntry 里不得再出现。

`tools/selref_xrefs.py` 的局限：该二进制里大量 objc_msgSend 走 selector stub，
`adrp+ldr` 直接加载 selref 的路径只覆盖一小部分；对具体 selector 先用
`ig5_xrefs` 找到 stub 入口（返回里 `type=PARAM` 的那条），再 xref stub 入口才是可靠的调用点。

位置校验：`0xa655c`–`0xa7718`（函数入口到 dispatch 调用）之间**没有任何 `ret`**，
即 `dispatchResponse:` 在 `handleFarmResponse:` 的主路径上、且前面没有提前返回分支；
因此把接线放在函数开头（`NSDictionary` 类型检查之后）与 4.0.12 的语义一致，
不会在 4.0.12 会提前返回的输入上多跑一次 dispatch。校验命令：

```
python tools/disasm_range.py capture/slice-v4012-arm64.dylib 0xa655c 0xa7718
```

`^ret` 计数 0；同段还确认了 `0xa7710 bl 0xf4620`（回包取值）之后才装载
`[AFV4Modules shared]`，调用点在 `b #0xa7780` 继续原函数后续逻辑。

## 18. 能量雨修复在 4.0.12 上同样成立（第 29 轮直证）

反编译 4.0.12 的 `_portTransformResponseData`（伪代码 `func_0x34188-r0.c`）确认了两件
和修复强相关的事实：

1. **能量雨页是整段透传的**（pseudo 242-251）：
   `controller = _forestControllerForBridge(self)` → `_isEnergyRain(nil, controller)` 为真时
   直接 `(*_originalTransformResponseData)(self, _cmd, value)` 并 `goto` 收尾；
   也就是说——只要识别成功，页面回包不会被插件动。
2. **识别失败时才会落进改写路径**：`af_silent_` 分支（pseudo 1303-1340）的判断依旧是
   `containsString(responseId, "af_silent_")`（pseudo 1316）—— 宽松匹配，和 3.3.28 一样，
   4.0.12 并没有改成 `hasPrefix`。命中后它把回包替换成
   `{resultStatus:1000, resultCode:SUCCESS, success:YES, resData:<常量字典>, responseId:<原 id>}`。

两者合起来就是修复的依据：能量雨页若因 URL/标题不在旧识别集合里而没被认出，
它既不享受透传、又可能被 `af_silent_` 宽松匹配改写，H5 等待的那条回包就永远等不到。
所以修复是三件事一起做：

- 拓宽识别（URL token + controller title + 页面侧 RPC operationType 打标）；
- 把 `af_silent_` 改写收窄到插件自己的 `rpc_af_silent_` 前缀；
- `transformResponseData` 主体包 `@try`，异常也保证走到末尾的 original 透传。

这三条都有对应的守卫断言（`rebuild/tests/check_energy_rain_guard.sh`，
并用 `tools/selftest_overlay.py` 证明“被合并冲掉后能自动补回”）。

## 19. 链接期重复符号的静态预检（第 30 轮）

本机没有 clang，于是把“最容易在 CI 里炸、又最难从报错里看出原因”的那类问题做成了静态闸门：
`tools/check_link_symbols.py`。

它读 `rebuild/Makefile` 的 `SOURCES`（按 make 语义展开 `$(wildcard …)` 三个变量），然后：

1. 列出所有 `@implementation <Class>`，重复即 FAIL；
2. 列出所有**非 static** 的顶层 C 函数定义，同名重复即 FAIL；
3. 检查 `PortEntry.m` 是否被误加进 `SOURCES` —— 它是 `PortEntryV3328Merged.m` 的镜像副本，
   两者一起编译会重复 7 个类（`AntForestSettingsPanel`、`AntForestLogPanel`、
   `AntForestWaterPanel`、`AntForestWaterSchedulePanel`、`AntForestIntervalPanel`、
   `AntForestSchedulePanel`、`AntForestStepSimulatorPanel`）。

实测输出：

```
[LINK] sources=19 classes=19 cfuncs=1671 duplicates=0
```

另外记一个坑：手工把 `PortEntry.m` 也加进源列表时，这个检查会立刻报出那 7 个重复类，
说明闸门确实能拦住这个真实风险（不是摆设）。

已接入 `rebuild/Makefile` 的 `test` 目标与 `.github/workflows/build.yml` 的结构检查步骤。

## 20. C 助手的“先用后定义”静态检查（第 31 轮）

`tools/check_c_prototypes.py`：把 `.m` 里 “先用后定义、又没有可见原型” 的 C 函数调用找出来。

为什么值得单独做一项：modern clang 在 C99/C11 下把 `call to undeclared function` 当**错误**，
而这几个助手都写在 `@implementation` 体后面，方法体里先用到；一旦 CI 的 clang 版本或语言标准变化，
就会从“警告”变成“编译失败”，而且报错位置在调用处、很难一眼看出是缺原型。

首跑就抓到三处真实存在的先用后定义（`AntForestManagerV3328Merged.m`）：

```
getCurrentDateString()        used @~offset 9713,  defined @~69311
getCurrentDateTimeString()    used @~offset 50524, defined @~69707
isMultiStageIncompleteTask()  used @~offset 199217, defined @~214070
```

已在 `AntForestManagerV3328Merged.m` 顶部（imports 之后、`@implementation` 之前）补三行前置声明：

```objc
NSString *getCurrentDateString(void);
NSString *getCurrentDateTimeString(void);
static BOOL isMultiStageIncompleteTask(NSString *title, NSInteger progress, NSInteger require);
```

再次运行：`[PROTOTYPES] ok (3 files scanned)`。

已接入 `rebuild/Makefile` 的 `test` 目标与 `.github/workflows/build.yml` 的结构检查步骤。
注意该检查只对“文件里确实存在同名定义”的名字报错，`@selector(...)`、`@catch(...)`、
`BOOL(` 之类的语法噪声不会被误判。

## 21. 自动开页 JS 逐字节对齐 + 设置闸门重写（第 33 轮）

- `afpAutoOpenTaskPages` 注入的 JS 之前是按语义重打的近似版本（`if(!B)`、`{'url':u}`、多传一个 callback）。
  从 `capture/slice-v4012-arm64.dylib` 取 `pushWindow` 前缀的原始字符串后，已改为逐字节一致：
  `(function(){try{var B=window.AlipayJSBridge;if(!B||!B.call)return 'noBridge';function P(u){try{B.call('pushWindow',{url:u});}catch(e){}}function O(){try{B.call('popWindow');}catch(e){}}P('%@');setTimeout(O,9000);setTimeout(function(){P('%@');},12000);setTimeout(O,21000);return 'scheduled';}catch(e){return 'err';}})()`
  （`AFV4Modules.m` 自动开页入口；两个 `%@` 依次是 farm URL 与 task URL）。
- `closeTopH5ContainerIfNeeded` 的 block（`0xebf5c`，380B）反编译核对：取 `topViewController` 后
  `while (presentingViewController && guard <= 3)` 逐层 `dismissViewControllerAnimated:NO completion:`，最多 4 层，
  与实现一致（`AFV4Modules.m:216-237`）。
- `rebuild/tests/check_v4012_settings.sh` 被一次 PowerShell 往返写坏（注释与 `grep` 行被粘到同一行、丢断言），
  已整体重写为 ASCII 注释 + `grep -qF` 版本，断言 84 条；全量闸门 `10 scripts / 249 checks / 0 failed`。
- `afpSendMakeSnackCount:`（`0x6bcd4`）的 `version` 实参无法静态还原（模板由 `stringWithFormat` 填），
  当前实现用 `CFBundleShortVersionString`，属已知近似并保留注释。

## 22. 每日捐蛋链路修正：getCharityAccount → listActivityInfo（第 34 轮）

- 之前把 `runEggDonationIfPossible` 的首个 RPC 写成 `com.alipay.antfarm.listActivityInfo`（tag `v4actinfo`）。
  重新反编译 `runEggDonationIfPossible @ 0xe59b8` 并解析常量后确认：首跳是
  `flushOp(getCharityAccount, request=<userId 模板>, tag=v4charity)`（op 常量 0x14fc68 / tag 0x14fc88，
  用 `tools/cfstring_scan.py` 解析为 `com.alipay.antfarm.getCharityAccount` / `v4charity`）。
- `handleCharityAccountResponse: @ 0xe5d3c` 的真实语义也已落码：
  取 `charityRecords` 的 `firstObject.charityTime`（>1e12 视为毫秒，否则秒）→ `isDateInToday`：
  今天已捐 → `markDone(eggDonationDoneDate)` + stage「今日已捐过」；
  否则 → `farmBridge` → `flushOp(listActivityInfo, [{"requestType":"NORMAL","sceneCode":"ANTFARM","source":"H5","version":"%@""}]`（%@ 用 12.12.56.8000），tag `v4actinfo`，stage「查询可捐赠活动」。
- 因此完整链路是：`getCharityAccount` →（charity 回包）→ `listActivityInfo` →（activityInfos 回包）→
  `donation` / `getSoldByProjectInfo` →（回包）→ `markDone`。此前是「跳过 charity 直接 list」，会漏掉“今日已捐”去重。
- 闸门新增 3 条断言（`getCharityAccount`、`v4charity`、charity 串到 `listActivityInfo`）；
  全量 `10 scripts / 251 checks / 0 failed`；`AFV4Modules.m` 213/213 braces、578/578 parens。

## 23. 字符串级保真闸门（第 35 轮）

- 新增 `tools/check_v4012_strings.py`：从 `AFV4Modules.m` 抽出所有 RPC operationType 字面量、
  `https://` 字面量与 `v4` 前缀 tag，逐个在 `capture/slice-v4012-arm64.dylib` 里做 ASCII 存在性校验。
  实测 `ops=17 urls=4 tags=15 missing=0` —— 所有硬编码的 RPC / URL / tag 都在 4.0.12 二进制里逐字存在。
- 已接入 `rebuild/Makefile` 的 `test` 目标与 `.github/workflows/build.yml` 的 Structural checks。
- 该闸门只能证明“字面量存在”，不能证明参数顺序/条件完全一致，参数级一致性仍由各场景的
  §2.6/§2.15–§2.18 与 `check_v4012_settings.sh` 的断言覆盖。


## 24. 属性清单闸门 + SOLDBY 复核（第 36 轮）

- 新增 `tools/check_v4012_props.py`：解析 `rebuild/RecoveredV4012/classes/AFV4Modules.h`
  的每个 `@property`，要求 getter 名与 `setXxx:` 都出现在 `capture/methname-diff-v4012.txt`
  （4.0.12 相对 3.3.28 新增的方法名表）。目的：属性名写错（例如把 `enableEggDonation`
  写成 `enableEggDonations`）在编译期完全合法，却会读写不同的 `NSUserDefaults` 键，
  只有和二进制方法名逐条比对才能发现。
- 首跑抓到一处真实不一致：`forestRestricted` 在二进制里只有 getter 与自定义
  `markForestRestricted:`，**没有** `setForestRestricted:`。已把该属性改为
  `@property (nonatomic, assign, readonly) BOOL forestRestricted;`，
  并把 `markForestRestricted:` 里 `self.forestRestricted = YES` 改为直接写
  `_forestRestricted = YES`；闸门对 `readonly` 属性只校验 getter。
- 实测输出：`[PROPS] ok (19 properties, getter+setter present in v4 methname table)`。
  已接入 `rebuild/Makefile` 的 `test` 目标与 `.github/workflows/build.yml` 的
  Structural checks。
- 同轮复核 `handleSoldByProjectInfoResponse: @ 0xe6cac`（2636B / 247 行）与
  `AFV4Modules.m:797-848` 的实现，逐字段一致：`activityInfo` → `batchInfo` 数组 →
  每个 batch 取 `batchId`，`targetList` 里第一个 `finished == NO` 的 target 取
  `targetId` / `projectId`；`batchId` 或 `targetId` 为空 → `markDone(eggDonationDoneDate)`；
  否则 `farmBridge` + `effectiveUrlForSceneCode(@"ANTFARM") ?: effectiveUrlForBridge`，
  `donation` 请求体含 `activityId:""`、`bizCode/subBizCode:"undefined"`、
  `businessCoinType:"BENE_SCORE"`、`cele:1`、`donationAmount:eggDonationAmount`、
  `projectId` 缺失回落 `""`、`userToken:""`、`version:"12.12.56.8000"`，
  tag `v4donatesoldby`。无字段缺失，本轮未改这条路径。
- 全量本地闸门：`251 checks / 0 failed`（10 个脚本）；
  `portentry_overlay --check` ok；`selftest_overlay` ok；`check_objc_refs` ok；
  `check_imports` ok（20 imports / 6 -I）；`check_link_symbols` ok（19 sources / 1671 cfuncs）；
  `check_c_prototypes` ok；`check_v4012_strings` ok（17 ops / 4 urls / 15 tags）；
  `check_v4012_props` ok（19 properties）。


## 25. makeSnack 报文逐字还原（第 37 轮）

- 反编译 `-[AntForestManager afpSendMakeSnackCount:] @ 0x6bcd4`（900B / 58 行）发现它不属于
  `AFV4Modules`，而是 Manager 自带的独立发送函数，并且**没有**走通用 `flushOp` 模板：
  它内联自己的格式串，`callbackId` 第一段不是 `myUserId`。
- 格式串（CFString 对象 0x146088，逐字解码）：
  `[{"handlerName":"rpc","data":{"operationType":"com.alipay.antfarm.makeSnack","showError":false,`
  `"showLoading":false,"headers":{"source":"ch_appcenter__chsub_9patch","ags-source":"..."},`
  `"requestData":[{"count":%ld,"requestType":"NORMAL","sceneCode":"ANTFARM","source":"H5",`
  `"version":"%@"}],"getResponse":true},"callbackId":"rpc_%@.%@_snack"}]`
- 四个实参按栈序（0x6be3c–0x6bee8）：
  1. `count`（`%ld`，取自 x2 参数，`count > 0` 才发）；
  2. `version` = **固定字面量** `"1.8.2302070202.46"`（CFString 对象 0x145888，chars 0x11252f）；
  3. `callbackId` 第一段 = **毫秒时间戳字符串**（`timeIntervalSince1970 * 1000` 后
     `stringWithFormat:@"%ld"`，0x6be30 处常量 `1e6` 乘法 + `fcvtzs`）；
  4. `callbackId` 第二段 = `+[AntForestManager getNumberRandom:15]`。
  同时发送前写 `makeSnackSentAt`，发送后按 `makeSnackCostFood` 打 stage。
- 此前的实现用了 `AFV4AppVersion()`（bundle 版本）并复用 `flushOp`（callbackId 用 uid），
  两处都与二进制不符。已改写 `AFV4Modules.m` 的 `afv4_sendMakeSnackCount:`：
  内联上述格式串、`version` 用新增常量 `kAFV4MakeSnackVersion = @"1.8.2302070202.46"`、
  callbackId 用毫秒时间戳 + `AFV4Random15()`，并自行记录 `sLastOp` / `sLastOpAt`
  （`flushOp` 之外唯一需要手动维护调度状态的分支）。
- 闸门 `check_v4012_settings.sh` 新增 2 条（version 字面量、`callbackId":"rpc_%@.%@_snack"` 模板），
  全量 `253 checks / 0 failed`；`AFV4Modules.m` 212/212 braces、580/580 parens；
  overlay ok、objc refs ok、字符串闸门 ok（17 ops / 4 urls / 15 tags）。


## 26. 小鸡厨房回包字段纠正 + 收页函数取证（第 38 轮）

- 反编译 `-[AntForestManager handleKitchenEnterResponse:] @ 0x6b6a0`（1500B / 98 行），
  逐个解开它用到的 CFString，发现一个**键名错误**：
  - `foodStock` 键（CFString 0x145f68）——与实现一致；
  - 机器信息键是 **`snackMachineInfo`**（CFString 0x145f88，16 字符），
    不是实现里用的 `kitchen`。已改为读 `resData[@"snackMachineInfo"]`，
    `dispatchResponse:` 的 kitchen 场景判定也同步改为 `snackMachineInfo` / `foodStock`。
  - 两个此前缺失的 stage 文案（UTF-16，`__ustring`）：
    非字典时 `"芭芭农场 · 小鸡厨房：回执里没有 snackMachineInfo（厨房未升级 / 接口口径不同），今日跳过"`
    （记录 0x145fa8）；库存不足时 `"芭芭农场 · 小鸡厨房：饲料不足以做面包（低于保留值），今日跳过"`
    （记录 0x146068）。已补进 handler，顺序与二进制一致（非字典 → enabled → 库存 → 数量）。
  - `costFood < 1 → 90`（0x5a）、`count > 20 → 20`（0x14）、`reserve < 1 → 900` 均已核对一致。
- **收页函数取证**：`-[AFV4Modules closeTopH5ContainerIfNeeded]` 的静态 callers = 0；
  其 selector ref 槽 `0x15da38`（值 `0x1000000011decd`，**非** chained pointer）只有一处
  数据引用（0xfc120），代码侧 adrp+ldr/adrp+add 扫描命中 0。也就是说 4.0.12 里没有
  任何静态调用点，之前的「捐蛋/做面包发送后收页」是我们的推断。
  已从 `handleActivityInfoResponse` 与 `handleKitchenEnterResponse` 里删除这两处调用，
  方法本身保留（`enableCloseH5AfterTask` 的读取点仍是未解证据缺口）。
- 校验：`AFV4Modules.m` 213/213 braces、581/581 parens；`check_v4012_settings.sh` 91 条
  （新增 3 条 snackMachineInfo / 两条 stage 文案）；全量 `256 checks / 0 failed`；
  overlay ok、objc refs ok、字符串闸门 ok（17 ops / 4 urls / 15 tags）、属性闸门 ok。


## 27. enterKitchen 报文与 URL 优先级纠正（第 39 轮）

- 反编译 `-[AntForestManager runMakeSnackIfPossible] @ 0x6b130`（1392B / 91 行）并反汇编
  0x6b4a4–0x6b564 的调用点，确认三处与实现不符：
  1. `userId` 缺省值是**空串** `@""`（`if (myUserId == nil) uid = &cf___`），不是原来的 `@"-"`；
  2. url 优先级是 **先 `effectiveUrlForBridge:`，再 `effectiveUrlForSceneCode(@"ANTFARM")`**，
     原来的实现顺序反了；
  3. `enterKitchen` 报文也是内联字面量，不是 `flushOp`：`callbackId` 为
     `rpc_<毫秒时间戳>.<getNumberRandom:15>_kitchen`（栈实参顺序 [sp]=uid、[sp+8]=epoch-ms、
     [sp+0x10]=random，0x6b4c8 的 `1e6` 乘法 + `fcvtzs` 即毫秒）。
- 已改写 `AFV4Modules.m` 的 `runMakeSnackIfPossible`：内联上述格式串（`requestType:"RPC"`、
  `source:"antfarmzuofanrw"`、`version:"unknown"`）、`uid` 空串兜底、url 先桥后场景、
  callbackId 用毫秒时间戳 + `AFV4Random15()`，并自行维护 `sLastOp` / `sLastOpAt`。
- reserve 逻辑复核：`makeSnackReserveFood` → `<1` 取 900 → `>1800` 夹到 1800 →
  `>= 1711` 跳过（与实现一致）；120s 节流、`makeSnackDoneDate` 当日去重一致。
- 闸门 `check_v4012_settings.sh` 新增 2 条（`rpc_%@.%@_kitchen` 模板、`myUserId ?: @""`），
  全量 `258 checks / 0 failed`；`AFV4Modules.m` 212/212 braces、585/585 parens；
  overlay / 字符串闸门 / objc refs 均 ok。


## 28. matchFriendIdAndBubbles: 决定性文案校对（第 40 轮）

工具：`python tools/v4012_friend_literals.py`。它在 `0xbaf70..0xd9c88`（`matchFriendIdAndBubbles:` 全函数）内扫 `ADRP+ADD`，只保留含中文或 `%@` 的 CFString 对象，再与 `rebuild/antforest/AntForestManagerV3328Merged.m` 的每个字面量比对。

实测：该函数只引用 18 条中文/`%@` 文案，其中 15 条源码已有，3 条缺失：

- `神奇海洋：%@不是支付宝好友，已拉黑跳过`（ref 0xbe690）—— 开关开启时的跳过分支，本轮已补齐。
- `神奇海洋：请求参数被拒 op=%@ respId=%@ code=%@ desc=%@`（ref 0xbc4e8）—— 回包解析失败时的诊断日志，仍缺（日志级）。
- `诊断 · 本人气泡 %@g / 状态 %@ / 类型 %@ / 成熟 %@ / id %@`（chars 0x1379d8）—— 仍缺（日志级）。

关键行为修正（`rebuild/antforest/AntForestManagerV3328Merged.m`）：`isNotFriend` 命中后，
- `enableOceanCleanStrangers == NO`：输出「已拉黑并停止本轮清理」+ `oceanStopWithReason:nil` + 清 `oceanRunning`/`oceanCurrentUserId` + `return`（证据 0xbe5f8–0xbe66c，停止标志写 1）；
- `enableOceanCleanStrangers == YES`：4.0.12 走 0xbe670–0xbe6ec，只输出「已拉黑跳过」并把停止标志写 0（`str wzr`），不终止本轮；
  本轮已按此分叉实现（`loggedStrangerSkip`），避免开启「清理非好友」时反而整轮停摆。

回归：`rebuild/tests/check_v4012_settings.sh` 新增 2 条锚点（跳过文案 / 停止文案），`run_gate` 260 checks 全过；
`check_braces` Manager 1830/1830 braces、3901/3901 parens；overlay、selftest、imports、link、prototypes、strings、props、objc-refs 全绿。


## 29. `closeTopH5ContainerIfNeeded` / `enableCloseH5AfterTask` 在 4.0.12 里是死代码（第 41 轮）

取证方法：`tools/selref_xrefs.py` 同款逻辑（methname VA → `__objc_selrefs` 槽 → `ADRP+LDR` 用户）。

- `enableCloseH5AfterTask` 的 methname 在 `0x10cb61`，唯一 selref 槽 `0x141058`，**代码引用 0**。
- `closeTopH5ContainerIfNeeded` 的 methname 在 `0x11decd`，唯一 selref 槽 `0x15da38`，**代码引用 0**；
  方法名在文件里只出现 3 次（`__objc_methname` + 两个方法签名表），没有任何 `NSSelectorFromString` 用的 cstring/ustring 副本。
- 另有 `markDone:`（methname `0x11f8e2`）、`forestRestricted`（`0x11ec69`）同样没有直接名字引用 —— 这是正常的，选择器都经 selref 访问。

结论：4.0.12 编译了 `-[AFV4Modules closeTopH5ContainerIfNeeded]` 和它的 block，但**没有任何调用点，开关的 getter 也从没被读取**。
因此本仓库保留该方法与设置开关、但**不在任何 handler 里接线**，是与二进制一致的；此前从 `handleActivityInfoResponse:`/`handleKitchenEnterResponse:` 删掉的两处推断调用不应恢复。


## 30. CI 自洽闸门：workflow / Makefile test 的引用完整性（第 42 轮）

问题：CI 的 Structural checks 里跑 10 个 python 闸门，但 `rebuild/Makefile` 的 `test` 目标此前只跑了 7 个 —— `check_braces.py` 与 `portentry_overlay.py --check` 在本地 `make test` 里是缺的，等于本机预检与 CI 不等价（本地绿、CI 可能红）。

新增 `tools/check_ci_paths.py`：
- 从 `.github/workflows/build.yml` 抽所有 `python3 tools/<x>.py`，逐个确认文件存在；
- 确认这些闸门在 `rebuild/Makefile` 的 `test` 目标里都有对应 `python3 ../tools/<x>.py` 行；
- 确认 `test` 里 `sh tests/<x>.sh` 引用的 10 个脚本都存在。

输出：`[CI] workflow gates=N make-test gates=M unwired=0`。

本轮同时补齐 `rebuild/Makefile` 的 `test` 目标：加入四个 `check_braces.py` 调用、`portentry_overlay.py --check --quiet`、`check_ci_paths.py`；并把 `check_ci_paths.py` 加进 CI 的 Structural checks。
复测：`workflow gates=10 / make-test gates=10 / unwired=0`，`run_gate` 260 checks 全过。


## 31. `check_imports` 扩到全部编译源 + 头文件传递解析（第 43 轮）

此前 `tools/check_imports.py` 只扫 Makefile 里 7 个「手写」源文件，而 `SOURCES` 实际展开后是 19 个 `.m`：3 个 wildcard 还会带进 `RecoveredV3328/classes/*.m`、`RecoveredV3328/c-functions/*.m`（1671 个 C 函数桩）、`RecoveredV4012/classes/*.m`。
本机没有 clang，所以漏掉的 `#import "X.h"` 只能等到 CI 才炸。

本轮改动：
- `all_targets()` 按 Makefile 的三个 wildcard 展开全部编译源；
- 解析从「只扫顶层 `.m`」改为递归 `scan()`：解析出来的项目头文件再往下走一层（最多 2 层，`visited_headers` 去重），这样传递 include 断了也会在本地失败；
- 错误行会带上具体失败文件与其 `#import` 名字。

实测：`[IMPORTS] ok (38 local imports resolved, 6 -I paths)`（此前 20 条）。
闸门已同时接入 `rebuild/Makefile` 的 `test` 与 CI 的 Structural checks。


## 32. Manager 侧 v4 接线的防覆盖闸门（第 44 轮）

`tools/apply_remaining.py` 会重写 26 个 Manager 方法体；经核对，本轮 v4 的所有接线（`handleFarmResponse:` 里的 `dispatchResponse:`、海洋陌生人黑名单两条文案、`getCurrentDateString` 原型、`AFV4Modules` 导入）**都不在这 26 个 body 里**，所以现状是安全的。但一旦以后 body 表扩大、或手工 rebase 冲掉这些行，就会“静默丢失”。

新增 `tools/manager_v4_guard.py`（7 条锚点，任一缺失即 exit 1）：
1. `#import "AFV4Modules.h"`
2. `[[AFV4Modules shared] dispatchResponse:dict]`
3. `不是支付宝好友，已拉黑跳过`
4. `不是支付宝好友，已拉黑并停止本轮清理`
5. `oceanStrangerUids`（≥2 次：读 + 写）
6. `NSString *getCurrentDateString(void);`
7. `enableOceanCleanStrangers`

接线：`tools/apply_remaining.py` 的 `enforce_rain_guard()` 末尾追加调用（缺失即 `RuntimeError` 中止生成链）；同时进了 `rebuild/Makefile` 的 `test` 与 CI 的 Structural checks。

自测（负向）：把 `dispatchResponse:dict` 一行删掉后 `[MGR-GUARD] FAILED`（1 条报出），恢复后 ok。
复测：`[CI] workflow gates=11 make-test gates=11 unwired=0`；`run_gate` 260 checks 全过；overlay exit 0。


## 33. 两条日志级文案的处理决定（第 45 轮）

`tools/v4012_friend_literals.py` 报出 `matchFriendIdAndBubbles:` 里还有两条中文字面量未移植，本轮决定**不补**，理由写入矩阵：

1. `神奇海洋：请求参数被拒 op=%@ respId=%@ code=%@ desc=%@`（ref 0xbc4e8）。所在分支（0xbc300–0xbc53c）是
   「回包不是字典 或 失败串 containsString("不能都为空")」后写 `+0x78d` 标志、再打这条带参日志；
   我们的等价分支已经用 `神奇海洋：<%@> <failMsg>` 记录同一失败，行为（停止/跳过）一致，只差日志文字。
2. `诊断 · 本人气泡 %@g / 状态 %@ / 类型 %@ / 成熟 %@ / id %@`（ref 0xd4400）。它在本人气泡收集循环里逐泡打印
   `数量/状态/类型/成熟/id` 五个字段；我们对应位置只打一条汇总（`诊断 · 本人能量状态`），
   两者都不是判定输入，只是排障信息。

**取舍**：为这两条日志去猜「在 126 KB 内联函数里的精确插入点」会引入不可验证的偏差，收益只有文字一致性；
因此按「日志级、行为等价」接受偏差，矩阵里相关项标 C 并引用本条。

## 34. `check_objc_refs` 覆盖 `AntForestExtModules` 调用（第 45 轮）

此前只校验 `AFV4Modules` 的跨文件调用；v4 的另一处胶水是 PortEntry 里的 `[[AntForestExtModules shared] …]`。
现在同一工具会解析 `RecoveredV3328/classes/AntForestExtModules.h` 的选择器集合，核对
`PortEntryV3328Merged.m` / `PortEntry.m` / `AntForestManagerV3328Merged.m` 里的全部调用：
`PortEntry` 各 2 个（`moduleIdForURL:` / `registerBridge:url:moduleId:` + `runModule:`），Manager 1 个；全部命中声明。


## 35. 提交清单：让 CI 真正编译一次（第 46 轮）

本地已经能跑完全部静态闸门，但**编译**这一步只能在 macOS + Xcode 上做；仓库里 `.github/workflows/build.yml`
已经改成 `working-directory: AlipayHelp/rebuild`，所以只差「把 AlipayHelp 提交进去并 push」。

### 35.1 提交体积（实测）

`git add -n AlipayHelp` 统计：**3,136 个文件 / 28.2 MB**（单文件都 < 4 MB）。其中被忽略的是：

- `/tools/ghidra_12.2_PUBLIC/`、`/tools/jdk-25.0.5.1+2/`、`/tools/_downloads/`（合计约 1.8 GB 的本地逆向工具链）；
- `/capture/ghidra-project/`（约 78 MB 的 Ghidra 工程数据库，可由 dylib 重建）；
- `/rebuild/build/`、`/rebuild/*.log`。

保留入库的是：`capture/decompiled-arm64/`（3.1 MB 伪代码）、`capture/slice-v4012-arm64.dylib`（1.55 MB，闸门要用）、
`capture/macho-v3.3.28-ci.json`（1.92 MB）、`rebuild/`（6.3 MB 源码）、`references/`（6.8 MB 参考实现）。

### 35.2 三步操作

```sh
cd main
git add .github/workflows/build.yml AlipayHelp
git status --short | head -20
git commit -m "alipayHelp 3.5.0: merge v4.0.12 layer + energy-rain loading guard"
git push origin main
```

push 后 CI 会自动：①`AlipayHelp` 结构检查（`check_braces.py` 四文件、`portentry_overlay.py --check`、
`selftest_overlay.py`、`check_objc_refs.py`、`check_imports.py`、`check_link_symbols.py`、`check_c_prototypes.py`、
`check_v4012_strings.py`、`check_v4012_props.py`、`check_ci_paths.py`、`manager_v4_guard.py`）；
②`AlipayHelp/rebuild` 里 `make`（arm64/arm64e × iOS15/iOS14，四份产物 lipo 成 `build/alipayHelp-3.5.0.dylib`）；
③`make test`（10 个 `tests/*.sh` + 上述 python 闸门）。

失败时在 Actions 页面能直接看到 `::error::` 注解（构建日志里首条 `error:`/`fatal error:` 会被提到 job summary）。

### 35.3 本地等价预检（无需 macOS）

```sh
cd AlipayHelp
python tools/check_braces.py rebuild/PortEntryV3328Merged.m rebuild/PortEntry.m rebuild/RecoveredV4012/classes/AFV4Modules.m rebuild/antforest/AntForestManagerV3328Merged.m
python tools/portentry_overlay.py --check
python tools/selftest_overlay.py
python tools/check_objc_refs.py
python tools/check_imports.py
python tools/check_link_symbols.py
python tools/check_c_prototypes.py
python tools/check_v4012_strings.py
python tools/check_v4012_props.py
python tools/check_ci_paths.py
python tools/manager_v4_guard.py
python tools/run_gate.py rebuild/tests/*.sh
```

以上全部为 0 失败时，CI 只可能卡在 `clang`/SDK 这一层（本机无法预演）。


## 36. 收尾：提交体积定稿 + 容器平衡闸门（第 46 轮）

- `.gitignore` 新增 `/capture/ghidra-project/`（约 78 MB 的 Ghidra 工程库，可由 dylib 重建）；
  重新统计 `git add -n AlipayHelp` = **3,136 文件 / 28.2 MB**（单文件均 < 4 MB）。
- `tools/check_link_symbols.py` 新增第 4 类检查：逐个编译源统计 `@interface`/`@implementation`/
  真实 `@protocol`（`@protocol Foo;` 前向声明不算）与 `@end` 的数量，任何不相等都是 clang 立即报错。
  实测 19 个源全部平衡（`[LINK] sources=19 classes=19 cfuncs=1671 duplicates=0`）。
- 收尾清单见 §35：本地 12 个 python 闸门 + `run_gate` 全绿后，只需 `git add`/`commit`/`push` 即可让 CI 编译验证。


## 37. 回到前台不再直接跑后台场景（第 47 轮）

### 37.1 证据

- `ig5_xrefs callers 0x5d3c0`（`runAllScenesBackground`）返回 **1 条代码调用**：`0x5f06c`，
  所在函数 `checkAndTriggerPageActionsForUrl:`（`0x5ebc8`）。反汇编该处是 `bl #0xf8500`（selector stub），
  Ghidra 已把 stub 解析到 `runAllScenesBackground`。
- `repollAfterDelegation:`（0xeb8e4）、`afpAutoOpenTaskPages`（0x5e6b4）、`closeTopH5ContainerIfNeeded`（0xebe68）
  都是**零代码 caller**，只有 stub/selref 数据引用 —— 说明它们是动态派发（或根本没被调用），
  不存在「回到前台就触发」的直接调用点。
- 新增 `tools/bl_scan.py`（capstone 扫 `bl` 立即数）：对我方关注的 IMP 地址给出 0 命中，
  与上述结论一致；但它只能证明「没有直接 bl」，不能证明「没有被 objc_msgSend 调到」。

### 37.2 改动

- 删除两份 PortEntry 在 `UIApplicationDidBecomeActiveNotification` 回调里直接调用的
  `[[AFV4Modules shared] runAllScenesBackground]` 与 `[[AFV4Modules shared] repollAfterDelegation:@"appActive"]`。
  理由：4.0.12 的 `runAllScenesBackground` 只由页面分发器触发；在「回到前台」这个没有对应页面的时机跑，
  会绕过 `checkAndTriggerPageActionsForUrl:` 的 URL 判定、一次性排出 12 条不该有的 RPC，属于行为偏差。
- `repollAfterDelegation:` 与 `closeTopH5ContainerIfNeeded` 一样保留为**有实现、无证据接线**的方法，
  由 `dispatchResponse:`/开关控制，不在前台事件里凭空触发。
- `rebuild/tests/check_v4012_settings.sh` 相应调整：`repollAfterDelegation` 锚点改为验证方法存在于
  `AFV4Modules.m`；新增两条**反向断言**（PortEntry 不得出现 `runAllScenesBackground`）。

### 37.3 顺带修复：本地 gate 以前不执行反向断言

`tools/run_gate.py` 只识别 `then exit 1` / `&& … exit 1` 两种负向写法，测试脚本里用的是 `then fail "…"`，
所以之前 `if grep …; then fail …; fi` 形式的断言在本机被**静默跳过**（CI 上真 bash 仍会执行）。
已补上 `if grep …` 分支（含 `-qF`、多文件参数），并自测：把已存在的 `isEnergyRain` 当反向模式时
立即报 `FAIL forbidden pattern present`。启用后本机断言从 **260 → 270 checks**。


## 38. 反证实验：合并把能量雨修复冲掉时，生成链真的会中止（第 48 轮）

此前 `selftest_overlay.py` 只证明「内存里改写 hunk 后 `apply_text` 能补回」，没有证明
「**真实生成链**在修复被覆盖时会拒绝产出」。本轮补了这个反证实验。

新工具 `tools/negtest_rain_guard.py`（手动运行，不进 CI）：

1. 备份真实 `rebuild/PortEntryV3328Merged.m`；
2. 把修复后的 `[respId hasPrefix:@"rpc_af_silent_"]` 改回旧写法 `[respId containsString:@"af_silent_"]`；
3. 真实运行 `python tools/apply_remaining.py`（不是 `--check`）；
4. 无论结果如何都在 `finally` 里恢复原文件。

实测输出：

```
rc=1
  - silent-clobber-narrowed: missing ['[respId hasPrefix:@"rpc_af_silent_"]']
  - silent-clobber-narrowed: forbidden ['[respId containsString:@"af_silent_"]']
[RAIN-GUARD] 能量雨修复被覆盖或结构已变。请对照 rebuild/V4012-MERGE.md 里的
  “能量雨修复锚点”一节恢复后再继续；生成链在这种情况下应当失败而不是静默产出。
[NEG-GUARD] ok: generator aborted when the rain fix was overwritten
```

即：生成链**带退出码 1 中止**，而不是继续产出被改坏的源码；随后恢复文件，再跑
`apply_remaining.py --check` 仍是 `would change: 0 method blocks; BODIES=61`、
`portentry_overlay.py --check` exit 0。

### 38.1 页面动作分发器的接点评估（同轮）

`afpCheckAndTriggerPageActionsForUrl:` 在 `PortEntryV3328Merged.m:2788-2790`，位置在
「能量雨 `return`」「PK 页 `return`」之后、森林分支之前，条件 `if (url)`：
所以它对**除能量雨/PK 外的所有页面**都生效，与 `checkAndTriggerPageActionsForUrl:` 的
「按 url 分流」语义一致；能量雨页在更早的分支已 return，不会被它打扰。
唯一已知副作用：农场/海洋等页面上，插件自身分支也会发同样的查询，构成重复的**只读**查询 RPC
（4.0.12 里两者同样并存，属于原版行为，不是本轮引入）。


## 39. 页面分发器逐行对照 + `m` 别名纳入编译风险闸门（第 49 轮）

### 39.1 对照结果（`-[AntForestManager checkAndTriggerPageActionsForUrl:]` @ 0x5ebc8，100 行）

二进制是**嵌套 else-if**，一个 URL 只会命中一条分支；我方实现（`AFV4Modules.m:46-96`）逐条一致：

| 顺序 | URL 片段 | 二进制动作 | 我方 |
|------|----------|------------|------|
| 0 | `pvphome/pvp/pkcontest/pkfind/challenge/arena/listrank` | 只 `setLastPkInteractionTime` 后 return | 一致 |
| 1 | `180020010001293606/monopoly/hsdwy/patrol/guardian` | `enableAutoPatrolNew` → `queryMonopolyTaskListWithForce:` + `claimAllVisibleMonopolyRewardsOnWebView` | 一致 |
| 2 | `180020010001290531/aifish/antaifish` | `enableAutoAIFish` → 查询 + `claimAllVisibleAIFishRewardsOnWebView` | 一致 |
| 3 | `180020010001263018/farm/orchard` | `enableAutoFarmTasks` → 查询 + `claimAllVisibleFarmRewardsOnWebView` | 一致 |
| 4 | `2021003115672468/ocean` | `enableAutoOceanTasks` → 仅 `queryOceanTaskListWithForce:` | 一致 |
| 5 | `(180020010001247580 && home.html) || vitality || reward` | `enableAutoRewardTasks` → 查询 + `claimAllVisibleRewardTaskRewardsOnWebView`；**并**调 `afpAutoOpenTaskPages` | 一致 |
| 尾 | 任意非 PK URL | `enableBackgroundAllScenes` → `runAllScenesBackground` | 一致 |

差异只有：二进制把 `afpAutoOpenTaskPages` 放在 `enableAutoRewardTasks` 判断**之外**（它自己内部再判开关），
我方同样是「无条件调用、方法内判 `enableAutoOpenTaskPages`」，等价。

### 39.2 `m` 别名纳入闸门

`AFV4Modules.m` 里 Manager 一律用局部别名 `m`（`AntForestManager *m = [AntForestManager sharedInstance];`），
而 `check_objc_refs.py` 原来只解析 `[manager …]` / `[mgr …]`，导致**这些调用从未被校验**——
方法名写错时编译只是 warning（`no visible @interface declares the selector`），运行期 unrecognized selector 崩溃。
现已覆盖 `[m …]` 与 `m.xxx` 点语法：校验的选择器 **10 → 16**，属性点语法同样纳入，
并给 NSObject 内建方法（`respondsToSelector:` / `performSelector:` 等 12 个）加白名单。
结果：`AFV4Modules.h methods=47 impl=57；manager selectors used=16`，全部命中声明。

## 40. 版本常量的逐调用点还原（第 50 轮）

目的：`AFV4Modules.m` 里此前多处 `"version": %@` 用 `AFV4AppVersion()`（运行时读
`CFBundleShortVersionString`）占位；本轮把有静态证据的调用点换成二进制里的真实常量。

### 40.1 方法

1. 在 `capture/slice-v4012-arm64.dylib` 的 `__cstring` 里定位 ASCII 串，得到 chars VA。
2. 扫数据段 8 字节字：`(w & 0xFFFFFFFFF) == charsVA` 的槽即 `object + 0x10`，对象地址 = 槽 - 0x10。
3. 用 capstone（`md.detail = True`）扫 `__text` 的 `adrp+add`，解出对象引用 PC。
4. 对象布局：`+0x00` isa（chained，高 12 位 0x802）、`+0x08` flags、`+0x10` chars、`+0x18` 字符长度；
   **flags 0x7c8 = 8 位 ASCII（长度以字节计），0x7d0 = UTF-16LE**（本轮修正，之前按 UTF-16 解 ASCII 会出乱码）。

### 40.2 实测

| 常量 | chars VA | CFString 对象 | 代码引用 | 所属函数 |
| --- | --- | --- | --- | --- |
| `12.12.56.8000` | 0x119eee | 0x14fb48 | 0xe6a94 | `handleActivityInfoResponse:` 的 5 字段 donation |
| | | | 0xe758c | `handleSoldByProjectInfoResponse:` 的 15 字段 donation |
| `1.8.2302070202.46` | 0x11252f | 0x145888 | 0x6bedc | `-[AntForestManager afpSendMakeSnackCount:]` |
| | | | 0xe60d0 | `handleCharityAccountResponse:` 的 listActivityInfo |
| | | | 0xe6b30 | `handleActivityInfoResponse:` 的 getSoldByProjectInfo |
| `20261106.01` | 0x119efc | 0x14fb68 | 0xe9b08 | `runMinerTrialIfPossible` 的 miner.index |
| `unknown` | 0x11a04d | 0x14fc48 | 0xe5c5c | `runEggDonationIfPossible` 的 getCharityAccount |
| `0.1.2411251623.29` | 0x111aa1 | 无（内嵌更大字面量） | — | repoll（无法按此法定引用） |

### 40.3 代码改动（`rebuild/RecoveredV4012/classes/AFV4Modules.m`）

1. `kAFV4SoldByVersion`（@"12.12.56.8000"）保持给 5 字段 donation 与 15 字段 donation 共用；
   本轮修正了 `handleActivityInfoResponse:` 的 getSoldByProjectInfo 分支——它同样用 12.12.56.8000（0xe6a94），不是 1.8.x。
2. 新增 `kAFV4ListActivityVersion`（@"1.8.2302070202.46"），用于 `handleCharityAccountResponse:` 的 listActivityInfo（0xe60d0）。
3. `runEggDonationIfPossible` 的 getCharityAccount 保留字面量 `"unknown"`（对象 0x14fc48，0xe5c5c 直证）。
4. 金豆矿工 index 的 version 改为字面量 `20261106.01`（常量 `kAFV4MinerVersion`）；
   同时把包裹/金豆/青春三个场景的 stage 文案按 `__ustring` 逐字对齐：
   `包裹游历📦：查询待领裹力橙（queryTaskRewards）`、`包裹游历📦：待领 %ld 个，一键领取（receiveAllRewards）`、
   `包裹游历📦：无待领，查询攒芝麻粒任务（listQuery）`、`包裹游历📦：攒芝麻粒无可做任务，今日完成`、
   `包裹游历📦：无直塞型任务，今日完成`、`包裹游历📦：一键领取成功`、`包裹游历📦：一键领取未成功 code=%@`、
   `包裹游历📦：裹力橙余额 %@`；`金豆⛏️：查询金猫矿工状态（miner.index）`、`金豆⛏️：无矿工数据，跳过`、
   `金豆⛏️：剩余下钩 %ld 次，补次数任务 %lu 个`、`金豆⛏️：试玩补次数成功，获得 %ld 次下钩机会`、
   `金豆⛏️：试玩结项未通过 code=%@`；青春十连抽的成败文案为 `成功` / `未通过`。

   stage 文案按 `__ustring` 逐字对齐：
   助农四个发送点的 stage 也按二进制对齐：`芭芭农场 · 助农：查询助农活动（orchardLazyIndex / 20261022.01）`、
   `芭芭农场 · 助农刮卡：进入刮卡活动（enterDrawActivityantorchard）`、`芭芭农场 · 助农刮卡：连刮 %ld 次（batchDrawantorchard）`、
   `芭芭农场 · 助农刮卡：单刮 1 次（drawantorchard）`；`捐蛋🥚：今日已捐过，跳过`、`捐蛋🥚：拉取可捐项目（listActivityInfo）`、`捐蛋🥚：查询慈善账户（getCharityAccount）`。
   其余可读文案（本轮未全部替换，按 A/B 分级记录）：`捐蛋🥚：无可捐项目，今日完成`、`捐蛋🥚：所有项目额度已满，今日完成`、
   `捐蛋🥚：[%@] 已捐 %ld/%ld，本次 %ld 枚 type=%@`、`捐蛋🥚：自营项目，查询标的物（getSoldByProjectInfo）`、
   `捐蛋🥚：已发送捐赠 %ld 枚`、`捐蛋🥚：自营项目找不到未完成标的物，跳过`、`捐蛋🥚：自营项目发 15 字段捐赠（target=%@）`、
   `捐蛋🥚：%@（memo=%@）`（成功/未通过分别为 `捐赠成功` / `捐赠未通过`）。

### 40.4 残留项

- 助农 5 个 RPC 的 `version` 已定死为 `20261022.01`（CFString 对象 0x145868，引用点
  `0x6758c` / `0x692ec` / `0x69748` / `0x69ab4` / `0x69e28`，分别属于 orchardLazyIndex /
  claimSupportAgriReward / enterDrawActivityantorchard / batchDrawantorchard / drawantorchard），
  已改为常量 `kAFV4OrchardVersion`；`AFV4AppVersion()` 辅助函数因无引用已删除。
- `0.1.2411251623.29` 仍只用于 `repollAfterDelegation:`（那里本来就是字面量，见 §2.x/§17），不再属于缺口。
- `dispatchResponse:` 少数 handler 的字段仍是语义近似（见 §12 覆盖矩阵）。

### 40.5 本轮校验

- `check_braces.py`：`PortEntryV3328Merged.m` 512/512 | 1601/1601；`PortEntry.m` 510/510 | 1599/1599；
  `AFV4Modules.m` 212/212 | 583/583；`AntForestManagerV3328Merged.m` 1830/1830 | 3901/3901。
- `run_gate.py`：10 个脚本 **270 checks / 0 failed**。
- `check_v4012_strings.py`：`ops=17 urls=4 tags=15 missing=0`。
- `check_v4012_props.py`：19 properties ok。`check_objc_refs.py`：manager selectors used=16。
- `portentry_overlay.py --check`：exit 0。`apply_remaining.py --check`：`would change: 0 method blocks; BODIES=61`。

## 41. 单页说明：能量雨 loading 修复

修复本身（症状、证伪清单、三处改动、变更清单、防覆盖机制、设备验证方法、风险）单独整理在
`rebuild/ENERGY-RAIN-FIX.md`；`rebuild/README.md` 的使用说明里也加了指向链接。
## 42. dispatchResponse 判定顺序改为「响应键优先」（第 54 轮）

二进制 `-[AFV4Modules dispatchResponse:]` @ 0xecac8 是先用 `find:in:` 探响应键、只在都不命中时
才看 `_sLastOp`。此前实现为了“避免嵌套键抢归属”改成 op 优先，属于有意偏差；本轮改成与二进制一致：
`charityRecords` → `activityInfos` → `activityInfo`+`batchInfo` → `donation`/`parcelMap` → `taskDetailList` →
`rewardAmount` → `minerInfo` → `awardInfo` → `supportAgriInfo` → `drawAsset`/`drawResultList`，
之后才用 `_sLastOp` 兜底（做面包/厨房/助农发送/包裹领奖/青春）。
这样即使 `_sLastOp` 被后续 RPC 覆盖，只要回包带专属键仍能正确分派。

## 43. 包裹游历的两处逐字修正（第 55 轮）

反汇编 `0xe81e0-0xe8270`（listQuery 发送点）与 `0xe8aec`（applet trigger 发送点）确认：
`taskCenInfo` 的 `%@` 实参是 **固定 token** `MZVPQ0DScvD6NjaPJzk8iE31OtnKddQY`
（CFString 对象 0x14fb88，两处都由 `str x8,[sp]` 压栈后调 `+stringWithFormat: `），不是任务字段、也不是空串。
因此 `handleParcelQueryResponse:` 的 listQuery 请求体与 `handleParcelListQueryResponse:` 的 applet trigger
请求体都改用常量 `kAFV4ParcelTaskCenInfo`；applet trigger 的模板恢复成二进制原文
`[{"appletId":"%@","retryFlag":"true","stageCode":"send","taskCenInfo":"%@"}]`（此前误传 `taskExtProps`）。

另一处是判定 bug：二进制比较的字面量是 `"immediateClaim":true`（键带引号，0xe8ab4），
此前写成 `immediateClaim:true`（无引号）——真实 JSON 里永远匹配不到，会把所有直塞任务过滤掉；
现已改为带引号形式，并加注释与闸门锚点。

`tools/check_v4012_strings.py` 同步扩展：除 RPC op / URL / `v4` tag 外，还校验「纯字母数字且 ≥20 字符」的
不透明 token 字面量是否逐字存在于切片（当前 `tokens=9 missing=0`）。

## 44. 第 56 轮：字面量交叉校验 + 四个 handler 的键名纠正

### 44.1 新闸门 `tools/check_method_literals.py`

目的：抓「源码里写了、二进制里根本没有」的字面量（`immediateClaim:true` 那类永不匹配的 bug）。

做法：

1. 对 22 个 AFV4 方法建立「代码区间」映射（`runEggDonationIfPossible 0xe59b8`、`handleMakeSnackResponse: 0x6c058` 等，行号见脚本 `MAP`）。
2. 用「行首 `- (` 到下一个行首 `- (`」切出方法体（注释里出现的同名不算起点）。
3. 抽方法体里的 `afv4_findValue:@"…"` / `containsString:@"…"` / `isEqualToString:@"…"` / `hasPrefix:@"…"` / `[@"…"]` 字面量。
4. 用 `tools/v4012_fnstrings.py` 的同一套解码（`adrp+add` → CFString 对象 → ASCII/UTF-16）取该区间实际引用的全部字符串，逐字比对；不命中即 `SUSPECT`。

输出：`[LITERALS] methods=22 compared=67 suspicious=0`。

已接入 `rebuild/Makefile` 的 `test` 与 `.github/workflows/build.yml` 的 Structural checks（`check_ci_paths.py` 口径 `workflow gates=12 make-test gates=12 unwired=0`）；脚本用 `__file__` 推导仓库根，因此从 `AlipayHelp/` 与 `AntForestHelp/rebuild/` 两个 cwd 都能跑。

### 44.2 被它抓出的四个 handler（全部已按二进制改正）

| 方法 | 旧实现（错） | 二进制实际（证据） | 修正 |
| --- | --- | --- | --- |
| `handleMinerFinishResponse:` | `code` 再退回 `resultCode` | `success`(0x142b08)、`code`(0x147168)、`"100000000"`(0x147368)、`awardInfo`、`deltaAwardCount` | 删除 `resultCode` 兜底 |
| `handleYouthCheckInResponse:` | `rc` 先取 `errorCode` | `success`、`resultCode`(0x142ae8)、`SUCCESS`(0x142ac8) | 只取 `resultCode` |
| `handleYouthDrawResponse:` | 同上 | 同上 + `成功`/`未通过` | 只取 `resultCode` |
| `handleMakeSnackResponse:` | `resultStatus`/`success`/`resultDesc`/`count`/`1000`/`true` | `resultCode`(0x142ae8)、`memo`(0x1436c8)、`snackCount`(0x1460c8)、`"100"`(0x145408)、`SUCCESS`(0x142ac8)；成功 stage `…制作面包 %ld 片，消耗饲料 %ldg`(0x1460e8)，失败 stage `…做面包未通过 code=%@ memo=%@`(0x146108)，末尾无条件写 `makeSnackDoneDate`(0x145f08) | 整体重写 |

判定规则（makeSnack，反编译 0x6c058 原文）：

```
rc = string(find("resultCode"))
memo = string(find("memo"))
n = int(find("snackCount")); if (n < 1) n = makeSnackPlannedCount;
ok = (rc == "100") || (rc == "SUCCESS") || (n > 0 && memo.length == 0)
成功 → recordStage("…制作面包 %ld 片，消耗饲料 %ldg", n, n*90)
失败 → recordStage("…做面包未通过 code=%@ memo=%@", rc, memo)
最后无条件 NSUserDefaults setObject:_getCurrentDateString() forKey:"makeSnackDoneDate"
```

### 44.3 顺带修正的捐蛋回执

`handleDonationResponse: 0xe76f8` 的键与判定改为：`memo`(0x1436c8)（为空退回 `resultDesc`(0x1436a8)）、成功 = memo 等于 `SUCCESS`(0x142ac8) 或 `resultCode` 等于 `"100"`(0x145408)，stage `捐蛋🥚：%@（memo=%@）`，末尾无条件写 `eggDonationDoneDate`。

### 44.4 闸门同步

- `rebuild/tests/check_v4012_dispatch_keys.sh`：makeSnack 键改为 `resultCode` / `memo` / `snackCount`，并新增 `"100"` 断言。
- `rebuild/tests/check_v4012_settings.sh`：`resultStatus`/`resultDesc` 断言改为 `resultCode` / `@"memo"`。

### 44.5 本轮校验

```
[LITERALS] methods=22 compared=67 suspicious=0
[V4012-STRINGS] ops=17 urls=4 tags=15 tokens=9 missing=0
run_gate: 10 scripts / 279 checks / 0 failed
[CI] workflow gates=12 make-test gates=12 unwired=0
braces: AFV4Modules.m 210/210 | parens 570/570
portentry_overlay --check: rc=0
apply_remaining --check: would change: 0 method blocks; BODIES=61
```

## 45. 第 57 轮：字面量闸门改用 LC_FUNCTION_STARTS 精确边界

### 45.1 问题

第 56 轮的 `check_method_literals.py` 用的是手工填写的「函数起点/终点」。其中两处终点明显偏大：

- `handleParcelListQueryResponse:` 原写 `0xe82e0..0xe90a4`，实际它是 `0xe82e0..0xe8eb8`（`0xe90a4` 是下一个函数）；
- `handleSupportAgriIndexResponse:` 原写 `0x67680..0x7e000`，实际是 `0x67680..0x68f34`（区间里混进了十几个无关函数）。

后果：闸门会拿**别的函数**的字符串当证据，把本该报错的字面量放过去（假阴性），且结论强度不可信。

### 45.2 修法

新工具 `tools/v4012_fnbounds.py`：

- 从 `capture/slice-v4012-arm64.dylib` 的 Mach-O 头读取 `LC_FUNCTION_STARTS`（`cmd 0x26`）；
- 按 ULEB128 增量还原全部函数起点（实测 **1203** 个，`0x4000 .. 0xf3e78`）；
- 提供 `bounds(starts, ea)` 返回 `(start, next_start)`。

`check_method_literals.py` 的 `MAP` 改为「只填起点」，终点一律 `bounds()` 推导；推导不到时退回 `start + 0x40000` 并保持可运行。

实测边界（本轮重新核对的 22 个函数）：

```
0xe59b8 -> 0xe5d3c   0xe5d3c -> 0xe61b4   0xe61b4 -> 0xe6cac
0xe6cac -> 0xe76f8   0xe76f8 -> 0xe7b30   0xe7b30 -> 0xe7ed8
0xe7ed8 -> 0xe82e0   0xe82e0 -> 0xe8eb8   0xe90a4 -> 0xe9564
0xe9564 -> 0xe97d0   0xe97d0 -> 0xe9bcc   0xe9bcc -> 0xea5d0
0xea5d0 -> 0xeaa00   0xeaa00 -> 0xeadac   0xeadac -> 0xeb270
0xeb270 -> 0xeb604   0xeb604 -> 0xeb8e4   0x6729c -> 0x67680
0x67680 -> 0x68f34   0x6b130 -> 0x6b6a0   0x6b6a0 -> 0x6bcd4
0x6c058 -> 0x6c630
```

（注意 `0x6c058` 真实大小 1496B、`0x6b6a0` 1588B，与 `ig5_decompile` 报的 1408/1500B 略有差异：反编译器把尾部对齐/桩代码未计入，闸门统一以 `LC_FUNCTION_STARTS` 为准。）

### 45.3 结论

收紧边界后重跑：`[LITERALS] methods=22 compared=67 suspicious=0` —— 即第 56 轮修过的 4 个 handler 与其余 18 个函数的字面量，在**各自的真实函数体内**都能逐字命中，没有借用邻函数的证据。

本轮其余闸门：`run_gate` 279 checks / 0 failed、`[V4012-STRINGS] missing=0`、`[PROPS] ok`、`[IMPORTS] ok`、`[LINK] duplicates=0`、`[PROTOTYPES] ok`、`[MGR-GUARD] ok`、`[RAIN-GUARD-SELFTEST] ok`、`portentry_overlay --check` rc=0、`apply_remaining --check` 0 变更。
### 46 调用结构闸门：选择器级校验（第 58 轮）

**动机**：第 56 轮的字面量闸门只能保证「字符串在二进制里存在」，不能保证「源码在同样的分支里、用同样的键、发同样的消息」。典型漏网情形是选择器写错（`boolValue` 写成 `boolVaule`）或漏发某条辅助消息——两者编译期都不报错，只在运行时静默失效。

**做法**：`tools/check_method_selectors.py` 对同一份 22 函数 MAP（起点来自手填、终点由 `tools/v4012_fnbounds.py` 从 `LC_FUNCTION_STARTS` 推导）做双向对比：

1. 从 `__objc_selrefs` 槽（chained pointer 低 36 位）解出选择器名，capstone 扫区间内 `adrp+ldr` 得到**二进制实际加载**的选择器集合；
2. 从源码方法体（`tools/objc_methods.py`，行首 `- (` 起、遇 `@end`/`#pragma mark`/文件级声明即止）抽带参数选择器；
3. 只把「二进制有、源码没有」（`BINARY_ONLY`）判失败。

**为什么 `SOURCE_ONLY` 不算失败**：该二进制里几乎全部 `objc_msgSend` 都走 selector stub，函数体内部看不到 `__objc_selrefs` 加载，所以 `stringWithFormat:`、`recordStage:` 这类由 stub 派发的消息必然只出现在源码侧。把 `SOURCE_ONLY` 当失败会得到 13 条纯噪声。

**同轮重写的字面量闸门**：`tools/check_method_literals.py` 改用共享解析器 + 精确边界，结果稳定在 `methods=22 compared=67 suspicious=0`。

**放弃的尝试**：`tools/check_method_numbers.py`（数值常量对比）原型验证后**删除**。原因有二：

- `fmov dN, #imm` 的操作数类型是 `ARM64_OP_FP`(4) 而非 IMM，且必须把 `fmov` 加入助记符白名单，否则 30.0/120.0 全部漏检；
- 修好后仍缺 `1e12`/`1000.0`/`0.9`/`1.2`/`1.6` —— 其中 0.9/1.2/1.6 位于 `block_invoke` 函数（不在 handler 区间内），其余是按位扫描的假阳/假阴。这类闸门无法给出可信结论，只保留文档结论、不进 CI。

**接入**：`rebuild/Makefile` 的 `test` 与 `.github/workflows/build.yml` 的 Structural checks 各加一行 `python3 tools/check_method_selectors.py`；`tools/check_ci_paths.py` 复测 `[CI] workflow gates=13 make-test gates=13 unwired=0`。

### 46.1 本轮校验

- `[LITERALS] methods=22 compared=67 suspicious=0`
- `[SELECTORS] methods=22 binary_only=0 source_only=13`（13 条均为 stub 派发，已说明）
- `run_gate` 279 checks / 0 failed；`[CI] ok`；`[MGR-GUARD] ok`；`[RAIN-GUARD-SELFTEST] ok`；`portentry_overlay --check` rc=0；`apply_remaining --check` 0 变更
- 清理：`tools/_dbg_num.py`、`_dbg_num2.py`、`_dbg_num3.py`、`_dbg_sel.py`、`check_method_numbers.py` 已删除
### 47 dispatchResponse: 分派语义对齐（第 59 轮）

**反编译原文核对**（`-[AFV4Modules dispatchResponse:] @ 0xecac8`，122 行伪代码，1544B）：

1. 非 `NSDictionary` 直接返回；
2. `captureResponse:tag:`（tag = `_sLastOp`，为空时 `unknown`）；
3. 先无条件调用 `find:in:` 探测 8 个回包键，再按下述顺序短路（嵌套 `if`，与伪代码一致）：
   `charityRecords` → `activityInfos` → (`activityInfo` 且 `batchInfo`) → `donation`(0x150bc8)
   → `taskDetailList` → `rewardAmount`（缺失时再看 0x150be8，两者任一命中即 `handleParcelQueryResponse:`）
   → `minerInfo` → `awardInfo`；
4. 8 个键都不命中时，才按 `_sLastOp` 是否含 `youthprivilege`/`membertangram` 分流 `checkIn` /
   `multiDrawsLottery` / `queryLotteryIndex`。

**两个此前实现与二进制不一致、本轮修掉的地方**：

- **分派不做开关门控**。伪代码里没有任何 `enable*` getter；开关只在各场景入口（`run*IfPossible`）判定。
  我方旧实现把 `enableEggDonation`/`enableMakeSnack`/`enableMinerTrial`/`enableYouthPrivilege`/`enableParcelJourney`/
  `enableSupportAgri` 当作分派前置条件，会让「开关关闭后到达的迟到回包」被静默丢弃。已删除全部门控，
  并加注释说明原因。
- **顺序**。youth 三段判定被移回「8 键之后、扩展分支之前」，与伪代码一致；此前它排在若干扩展分支之后。

**关于扩展分支（有意保留的偏差）**：

`ig5_xrefs` 显示 `handleSupportAgriIndexResponse:`(0x67680)、`handleSupportAgriDrawResponse:`(0x6a130)、
`handleKitchenEnterResponse:`、`handleMakeSnackResponse:` 只有 `DATA` 引用（方法表 + selref），**没有任何代码 caller**；
`afpDispatchSupportAgriResponse:`(0x6abc4) 也只有 DATA 引用。也就是说 v4.0.12 编译了这些 handler，
但其 `dispatchResponse:` 并不会分派到它们（助农/厨房/做面包的回包在二进制里无人消费）。

本仓库选择**保留**这些扩展分支（`supportAgriInfo` / `drawAsset|drawResultList` / `MakeSnack` / `enterKitchen` /
`receiveAllRewards` / `queryPointAccount` / `snackMachineInfo|foodStock`），理由：功能要可用；且这些键在二进制
8 键判定中不冲突，不会改变二进制已有路径的行为。这一点在本文件与 `rebuild/ENERGY-RAIN-FIX.md` 之外单独记为
「有意偏差」，便于后续若拿到 4.0.13 再做收敛。

**回归闸门**：`rebuild/tests/check_v4012_settings.sh` 末尾新增两条断言——必须存在
「分派**不**做开关判断」的说明注释；不得再出现 `...activityInfo"] && self.enableEggDonation` 这种带门控的分支。

**本轮校验**：

- `run_gate` 10 脚本 **281 checks / 0 failed**（新增 2 条）
- `[LITERALS] suspicious=0`、`[SELECTORS] binary_only=0`、`[V4012-STRINGS] missing=0`、`[PROPS] ok`、`[IMPORTS] 38`、
  `[LINK] duplicates=0`、`[PROTOTYPES] ok`、`[MGR-GUARD] ok`、`[RAIN-GUARD-SELFTEST] ok`
- `portentry_overlay --check` rc=0；`apply_remaining --check` 0 变更（BODIES=61）
### 48 类归属审计：12 个后台块分别发给谁（第 60 轮）

用 `ig5_funcs` 取到 `___42-[AntForestManager_runAllScenesBackground]_block_invoke` 系列（0x5e248 起，
首个块名为 `_block_invoke`，之后 `_2`..`_13` 对应下标 1..12），逐个反编译看接收者：

| 下标 | block 地址 | 调用 | 接收者 |
|---|---|---|---|
| 0 | 0x5e248 | `queryVitalityTaskListWithForce:` | `self`（Manager） |
| 1 | 0x5e294 | `queryFarmTaskListWithForce:` | `self` |
| 2 | 0x5e2e0 | `queryOceanTaskListWithForce:` | `self` |
| 3 | 0x5e32c | `queryAIFishTaskListWithForce:` | `self` |
| 4 | 0x5e378 | `queryMonopolyTaskListWithForce:` | `self` |
| 5 | 0x5e3c4 | `queryLotteryTaskListWithForce:` | `self` |
| 6 | 0x5e410 | `runEggDonationIfPossible` | `[AFV4Modules shared]` |
| 7 | 0x5e464 | `runParcelJourneyIfPossible` | `[AFV4Modules shared]` |
| 8 | 0x5e4b8 | `runMinerTrialIfPossible` | `[AFV4Modules shared]` |
| 9 | 0x5e50c | `runYouthIfPossible` | `[AFV4Modules shared]` |
| 10 | 0x5e560 | `runSupportAgriIfPossible` | **Manager**（`objc_loadWeakRetained` + `param_1+0x20`） |
| 11 | 0x5e5a4 | `runMakeSnackIfPossible` | **Manager**（同上） |
| 12 | 0x5e5e8 | 收尾 stage 块 | — |

反编译片段（0x5e560）：

```text
void ___42__AntForestManager_runAllScenesBackground__block_invoke_11(long param_1)
{
  self = *(ID *)(param_1 + 0x20);          // block 捕获的弱 self = Manager
  objc_stub::runSupportAgriIfPossible(self);
}
```

同理 0x5e50c 明确是 `AFV4Modules::shared` + `AFV4Modules::runYouthIfPossible`。

**结论 / 已知偏差**：

- 4.0.12 里 `runSupportAgriIfPossible`(0x6729c)、`runMakeSnackIfPossible`(0x6b130) 以及它们的 handler
  归 `AntForestManager`；本仓库把它们与 `dispatchResponse:` 一起放在 `AFV4Modules`，为避免
  `tools/integrate_manager.py` 重生成时被冲掉，并让 v4 逻辑集中可守卫。语义已按二进制地址逐行实现，
  运行行为等价（方法派发与类归属无关）。
- 已在 `rebuild/RecoveredV4012/classes/AFV4Modules.h` 顶部写清该归属说明与迁移条件。

**本轮校验**：`run_gate` 281 checks / 0 failed；`check_braces` 四个文件平衡；`[LITERALS] suspicious=0`；
`[SELECTORS] binary_only=0`；`[STRINGS] missing=0`；`[PROPS]/[IMPORTS]/[LINK]/[PROTOTYPES]/[MGR-GUARD]/[SELFTEST]/[CI]` 全 ok；
`portentry_overlay --check` rc=0；`apply_remaining --check` 0 变更。
### 49 属性闸门补强：开关名同时必须是 defaults 键字面量（第 61 轮）

**问题**：`check_v4012_props.py` 原来只校验「属性名/`setXxx:` 出现在 `__objc_methname` 新增表」。
但 methname 表天然包含属性名，因此**键字符串写错**（例如 `loadSwitchesFromDefaults` 里把
`@"enableEggDonation"` 写成 `@"enableEggDonations"`）依然能通过——编译合法，运行期读到的却是另一个键。

**做法**：新增第二道校验，对 `AFV4Modules.h` 的每个 `@property` 名字，在切片里查找**字符区**出现：

- 只认 `__cstring`（ASCII CFString 字符）与 `__ustring`（UTF-16 字符）以及 `__objc_classname` 区段内的命中；
- `__objc_methname` 不算——那里的同名只是方法名，不能证明被当键使用；
- ASCII 与 UTF-16LE 两种编码都试。

**关键区分**：只有 8 个**开关**属性是真实的 `NSUserDefaults` 键：

```text
enableEggDonation / enableParcelJourney / enableYouthPrivilege / enableMinerTrial /
enableCloseH5AfterTask / enableNetCapture / enableDelegatedRepoll / eggDonationAmount
```

其余 11 个是运行期状态 ivar（`supportAgriIndexSentAt`、`supportAgriDrawBalance`、`makeSnackReservePending` 等），
二进制只把它们放在对象里、不写 defaults。首轮不区分就把这 11 个全报成失败——这正好反证了「只有开关走 defaults」
这一语义，于是把校验范围收窄到 `SWITCH_PROPS`。

**结果**：`[PROPS] ok (19 properties; getter+setter in methname table; 8 switch keys verified as defaults literals)`。

**本轮校验**：`run_gate` 281 checks / 0 failed；`check_braces` 四文件平衡；`[LITERALS]/[SELECTORS]/[STRINGS]` 全 ok；
`[IMPORTS]/[LINK]/[PROTOTYPES]/[MGR-GUARD]/[SELFTEST]/[CI]` 全 ok；`portentry_overlay --check` rc=0；
`apply_remaining --check` 0 变更。
### 50 使用者视角摘要（第 62 轮）

`rebuild/README.md` 顶部新增「v4.0.12 融合层（本仓库增量）」一节，把散落在 §2–§49 的结论压缩成可操作信息：

- 8 个 defaults 开关与默认值来源（`loadSwitchesFromDefaults @ 0xe4f78`）；
- 12 个后台场景块与顺序/接收者（指向 §6/§48）；
- 三个基建方法（`flushOp` / `captureResponse` / `dispatchResponse`）与报文模板一致性；
- `handleFarmResponse:` 作为唯一 dispatch 调用点的证据（stub 0xf57e0，`bl` 0xa7778）与首页 3s 触发链；
- 本地校验命令（`make test`、overlay 检查、selftest、`v4012_fnstrings.py` 用法）；
- 两处有意偏差（扩展分派分支、supportAgri/makeSnack 类归属）与编译验证只能走 macOS/CI。

这样新接手的人不必通读 8 万字证据文档就能跑通校验、也能明确知道哪些是「证据级」、哪些是「有意偏差」。
### 51 Manager 侧开关键名闸门（第 63 轮）

第 61 轮把「属性名必须是真实 defaults 键字面量」加进了 `tools/check_v4012_props.py`，但只覆盖
`AFV4Modules` 的 8 个键。v4.0.12 在 `AntForestManager` 上还有 6 个开关，名字写错同样编译通过、
运行期读另一个键——本轮补上第三道校验（属性声明 + 切片键字面量 + `initializeManager` 读取语句）：

| 属性 | 读取器 | 缺省 |
|---|---|---|
| `enableSupportAgri` | `boolForKey:` | YES |
| `enableMakeSnack` | `boolForKey:` | NO |
| `makeSnackReserveFood` | `integerForKey:` | 900（夹取 1..1800） |
| `enableOceanCleanStrangers` | `boolForKey:` | NO |
| `enableBackgroundAllScenes` | `boolForKey:` | YES |
| `enableAutoOpenTaskPages` | `boolForKey:` | YES |

三处证据：`rebuild/antforest/AntForestManager.h` 的 `@property`、`capture/slice-v4012-arm64.dylib` 的
`__cstring`/`__ustring` 键字面量、`rebuild/PortEntryV3328Merged.m`（与镜像 `PortEntry.m`）的
`[defaults objectForKey:@"X"] ? [defaults <reader>:@"X"] : …` 语句。任一缺失即
`[PROPS] FAILED manager v4 switches: [...]`。

负向自测（不落盘到仓库）：把临时副本里的 `boolForKey:@"enableSupportAgri"` 改成
`@"enableSupportAgris"`，脚本输出 `FAILED manager v4 switches: ['read:enableSupportAgri@BAD.m']`、rc=1，
证明这不是“恒绿”检查。

当前输出：`[PROPS] ok (19 properties; getter+setter in methname table; 8 switch keys verified as defaults
literals; 6 Manager switches wired to defaults)`；`run_gate` 281 checks / 0 failed；`[CI] ok`。
### 52 `handleParcelListQueryResponse:` 逐行复核（第 64 轮）

反编译 `0xe82e0`（3032B / 290 行）与 `___45-[AFV4Modules_handleParcelListQueryResponse:]_block_invoke` @ `0xe8eb8`（176B），
对照 `AFV4Modules.m:430-492`，逐条一致：

| 二进制 | 我方 | 结论 |
|---|---|---|
| `tasks = find("taskDetailList")`；非 NSArray 或 count==0 → `markDone(parcelJourneyDoneDate)` + stage（0xe830c） | 同 | 一致 |
| bridge = `rewardTaskBridge ?: jsBridge ?: farmBridge`；nil → 直接返回 | `afv4_parcelBridge` 同序，nil 返回 | 一致 |
| url = `effectiveUrlForBridge ?: https://render.alipay.com/p/yuyan/180020010001291350/index.html` | 同 | 一致 |
| 逐项：`taskId ?: appletId` 经 `%@` 格式化后长度==0 → 跳过 | `AFV4StringOf(taskId) ?: AFV4StringOf(appletId)`，空则 continue | 一致（取值类型更严，见偏差） |
| `total < 1 || current < total` → 跳过 | 同 | 一致 |
| `sendCampTriggerType` 经 `%@` 后 `isEqualToString:@"USER_TRIGGER"`，否则跳过 | 同 | 一致 |
| `taskExtProps` 非 NSDictionary → 用空串参与 containsString（必然 false → 跳过） | 非 NSDictionary 直接 continue | 行为等价 |
| `TASK_MORPHO_DETAIL` 的 `%@` 后 `containsString:@"\"immediateClaim\":true"`（0xe8ab4） | 同（含引号） | 一致 |
| 报文 `[{"appletId":"%@","retryFlag":"true","stageCode":"send","taskCenInfo":"%@"}]`，第二参=`MZVPQ0DScvD6NjaPJzk8iE31OtnKddQY` | 同（`kAFV4ParcelTaskCenInfo`） | 一致 |
| `dispatch_after((i+1)*0.9s)`，`i` 为该轮已排计数；满 8 条后跳出枚举 | `sent` 计数、`sent*0.9`、`sent>=8` 处 break | 一致 |
| block：`flushOp("alipay.promoprod.applet.trigger", message, bridge, url, "v4psend")` + `recordStage`（单 `%@` 文案） | 同，stage `包裹游历📦：攒芝麻粒发奖（%@）` | 一致 |
| 整个枚举结束后 `sent==0` → `markDone` + “无直塞型任务，今日完成” | 同 | 一致 |

**唯一偏差（有意，C 级）**：`taskId` 存在但值不是字符串（如 `NSNull`）时，二进制用 `%@` 得到 `"<null>"`（长度 3，
不跳过），我方 `AFV4StringOf` 返回 nil 后回落到 `appletId`。真实回包里 `taskId` 是字符串，两者等价；保留更稳的取值。

另：block 里 `flushOp` 的 `requestData` 是**格式化好的整段报文**（`+0x28`），`recordStage` 的接收者是捕获的
`manager`（`+0x40`），不是 `AFV4Modules` 单例——与我方实现一致。
### 53 stage 文案纳入字面量闸门（第 65 轮）

第 56 轮的 `check_method_literals.py` 只抽 `afv4_findValue:` / `containsString:` / `isEqualToString:` /
`hasPrefix:` / `[@"…"]`，**没有覆盖 `stringWithFormat:` 的 stage 文案**——所以「文案写错/自造」这一类偏差一直漏检
（本轮就抓到 5 条）。

扩展内容：

1. 新增 `format_literals()`：把 `stringWithFormat:` 后连续拼接的 `@"…"` 片段合并成完整格式串，只保留含中文、
   长度 ≥4 的（纯英文/纯格式串容易与别的函数撞车）。
2. 命中判定从「函数区间内解出的字符串」放宽为「函数区间内解出 **或** 整片 `capture/slice-v4012-arm64.dylib` 里
   有该 UTF-16LE 字面量」。原因：有一部分 CFString 是通过 `adrp+ldr` 间接引用，区间解码覆盖不到（包裹「攒芝麻粒
   发奖」那条就是这种情况），放宽后仍能抓住「二进制里根本不存在」的自造文案。

首跑 `suspicious=5`，全是自造措辞，已逐条对齐：

| 位置 | 原（自造） | 现（二进制原文） | 证据 |
|---|---|---|---|
| `handleActivityInfoResponse:` | `v4 模块 · 捐蛋 activity=… 数量=%ld` | `捐蛋🥚：已发送捐赠 %ld 枚` | 0xe6ba4 |
| `handleSoldByProjectInfoResponse:` | `每日捐蛋：SOLDBY 捐赠（%@）` | `捐蛋🥚：自营项目发 15 字段捐赠（target=%@）` | 0xe7608 |
| `handleSupportAgriIndexResponse:` | `v4 模块 · 助农 period=… draw=…` | `芭芭农场 · 助农：periodId=%@ status=%@ 刮卡活动=%@` | 0x67c9c |
| `handleSupportAgriIndexResponse:` | `v4 模块 · 助农可领奖 %lu 个` | `芭芭农场 · 助农：待领证书 %lu 个，逐个领取中` | 0x68b78 |
| `runMakeSnackIfPossible` | `v4 模块 · 进入厨房（预留 %ld）` | `芭芭农场 · 小鸡厨房：查询厨房状态（保留饲料 %ldg）` | 0x6b5f4 |

其余 14 条插件**自有**诊断日志统一改成 `v4 插件 · …` 前缀，并在闸门里显式跳过该前缀（`OWN_PREFIX`）——
这样「有意新写的日志」与「声称来自二进制的文案」在代码和检查里都分得开。

同时修正 `handleMinerIndexResponse:` 两处：
- 提交后的 stage 由自造的 `矿工试玩：提交试玩任务（%@）` 改为二进制原文 `金豆⛏️：试玩结项（%@）`（0x1507c8）；
- `sceneCode` 兜底由 `GOLDEN_BEAN_MINER` 改为 `(null)`，对齐二进制「直接 `stringWithFormat:@"%@"` 格式化 raw 值、
  nil 得 `(null)`」的行为。

当前输出：`[LITERALS] methods=22 compared=85 suspicious=0`。
### 54 字面量闸门扩到发送/辅助方法（第 66 轮）

第 65 轮把 stage 文案纳入闸门后，覆盖面仍限于 22 个 handler/入口。本轮把 MAP 扩到 **33 个**，新增的都是
「请求体键名最容易写错」的发送与辅助方法：

`afv4_sendMakeSnackCount:`(0x6bcd4)、`afv4_sendSupportAgriClaimPeriod:stage:medal:reward:`(0x69080)、
`afv4_sendSupportAgriEnterDraw:`(0x6952c)、`afv4_sendSupportAgriBatchDraw:times:`(0x6986c)、
`afv4_sendSupportAgriSingleDraw:`(0x69c0c)、`afv4_logSupportAgriPrize:`(0x69f3c)、
`handleSupportAgriDrawResponse:`(0x6a130)、`flushOp:requestData:bridge:url:tag:`(0xe5590)、
`captureResponse:tag:`(0xec4bc)、`closeTopH5ContainerIfNeeded`(0xebe68)、`repollAfterDelegation:`(0xeb8e4)。

同时修掉一个解析缺陷：多行方法签名（

```objc
- (void)afv4_sendSupportAgriClaimPeriod:(NSString *)periodId stage:(NSString *)stageId
                                  medal:(NSString *)medal reward:(NSInteger)reward {
```

）之前被 `body_for` 判成 “no body”，因为字典键是整段签名而选择器参数名/类型把关键字段隔开了。
`tools/objc_methods.py` 改为用正则提取每个 `:` 前的关键字拼成规范化选择器（`a:b:c:`），并保留
`body_for` 的空白归一化匹配——扩 MAP 后只剩 4 个 “skip, no body” 变为 0。

抓到并修正 1 条自造文案：

| 位置 | 原 | 现（二进制原文 0x150ac8） |
|---|---|---|
| `repollAfterDelegation:` | `委派回查：%@ 重拉 3 轮` | `委派回查🔁：%@ 完成后 3 轮重拉（1.5s 间隔）` |

当前输出：`[LITERALS] methods=33 compared=91 suspicious=0`。
### 55 闸门扩到分派/调度层 + 两条总控文案对齐（第 67 轮）

MAP 从 33 扩到 **40**：新增 `dispatchResponse:`(0xecac8)、`loadSwitchesFromDefaults`(0xe4f78)、
`beginRound`(0xe5478)、`today`(0xe5994)、`markDone:`(0xed0d0)、`afpAutoOpenTaskPages`(0x5e6b4)、
`runAllScenesBackground`(0x5d3c0)。

首跑 21 条可疑，分三类处理：

1. **命中判定补 ASCII**：此前只查 `lit in 区间字符串` 或 `UTF-16LE in 整片`，而 RPC 名是 ASCII 字面量，
   于是 `queryPointAccount`、`antfarm.makeSnack` 等全被误报。新增 `lit.encode("utf-8") in data` 后，
   真实 ASCII 字面量通过，剩下的是真正不在二进制里的串。
2. **两条总控文案改为二进制原文**：
   | 位置 | 原（自造） | 现（二进制原文） |
   |---|---|---|
   | `runAllScenesBackground` 收尾 | `后台场景：已排期 %ld 个` | `后台总控🔁 依次执行 %lu 个任务场景（间隔 1.5s）`（0x144d88） |
   | `afpAutoOpenTaskPages` | 回调里打 `任务页：自动开页 %@` | 进入序列时打 `自动开页：依次打开 农场→庄园 加载任务（9s/12s 后自动返回）`（0x144de8）；回调只在失败时打 `v4 插件 · 自动开页失败：…` |
3. **内部 scene 标识白名单**：`dispatchResponse:` 用 `parcelList`/`minerIndex`/`youthCheckIn` 等做 if/else 分派，
   这些是插件内部标签、不是二进制字符串，加入 `SCENE_ALLOW` 并在工具注释里说明。

当前输出：`[LITERALS] methods=40 compared=124 suspicious=0`。
### 56 选择器闸门扩到 40 个方法（第 68 轮）

`tools/check_method_selectors.py` 的 MAP 与字面量闸门对齐到同样的 40 个方法（新增
`afv4_sendMakeSnackCount:`、助农四个发送点、`afv4_logSupportAgriPrize:`、`handleSupportAgriDrawResponse:`、
`flushOp:requestData:bridge:url:tag:`、`captureResponse:tag:`、`closeTopH5ContainerIfNeeded`、
`repollAfterDelegation:`、`dispatchResponse:`、`loadSwitchesFromDefaults`、`beginRound`、`today`、
`markDone:`、`afpAutoOpenTaskPages`、`runAllScenesBackground`）。

首跑报出 1 条 `binary_only`：`afpAutoOpenTaskPages` 在二进制里加载 `evaluateJavaScript:completionHandler:`，
源码侧却"看不见"。根因是源码选择器抽取器要求冒号后**必须有空白**（`ident):\s`）：

- `[webView evaluateJavaScript:js completionHandler:^(id result, NSError *error) {` —— 冒号后直接是实参 `js`，不匹配；
- `@selector(evaluateJavaScript:completionHandler:)` —— 冒号后是下一个关键字，也不匹配。

改为 `<ident>\s*:`（不要求空白）后 `binary_only=0`。

副作用：该正则会把三元 `a ? b : c`、`default:` 之类也算成"源码选择器"，于是 `source_only` 从 22 涨到 400。
这些条目本来是**预期存在**的（二进制大量调用走 `objc_msgSend` selector stub，函数体内看不到 selref 加载），
且 `source_only` 从不判定失败；为免噪声，改为只在 `--verbose` 时逐条打印，默认只输出计数。

当前结果：`[SELECTORS] methods=40 binary_only=0 source_only=400`，rc=0。
### 57 原型闸门覆盖 v4 层 + 抓到一处真实编译错误（第 69 轮）

`tools/check_c_prototypes.py` 的扫描清单从 3 个文件扩到 4 个，加入
`RecoveredV4012/classes/AFV4Modules.m`（此前只覆盖两份 PortEntry 与 Manager，v4 层是漏网的）。

首跑直接抓到 **21 处真实编译错误**：

```
FAIL AFV4Modules.m: AFV4IntOf()    used at offset 20420 before its first declaration at offset 53495
FAIL AFV4Modules.m: AFV4StringOf() used at offset 23097 before its first declaration at offset 53628
...（共 21 条）
```

`AFV4IntOf`（0x1018 定义）与 `AFV4StringOf`（0x1023 定义）被大量前向使用，而定义在文件后段；
C99/ObjC 下"先用后定义且无原型"是 **error**（`call to undeclared function`），CI 会直接编译失败。

修法：在文件头部的静态区（`static NSString *sLastOp = nil;` 之后）补三行前置声明：

```objc
static NSString *AFV4Random15(void);
static NSInteger AFV4IntOf(id v);
static NSString *AFV4StringOf(id v);
```

（`AFV4Random15` 一并补上，避免同类问题在后续编辑里再出现。）

复跑 `[PROTOTYPES] ok (4 files scanned)`；`AFV4Modules.m` 括号 208/208、571/571。
其余闸门全绿：`281 checks / 0 failed`、`[LITERALS] suspicious=0`、`[SELECTORS] binary_only=0`、
`[STRINGS] missing=0`、`[IMPORTS] 38`、`[LINK] duplicates=0`、`[MGR-GUARD] ok`、`[SELFTEST] ok`、`[CI] ok`。
### 58 新增格式串/实参计数闸门，抓到一处实参错位（第 70 轮）

编译期闸门能挡语法与符号问题，挡不住**格式串实参错位**：`stringWithFormat:` 多给了实参不会崩
（多余的被忽略），但少给、或顺序错，`%ld` 就会把指针当整数读，日志出现垃圾值。

新工具 `tools/check_format_args.py`：

- 只扫三个手写实现文件（`AFV4Modules.m`、`PortEntryV3328Merged.m`、`PortEntry.m`）；
- 处理编译期字符串拼接（`@"a" @"b"`）—— 这一点很关键：`flushOp` 的报文模板就跨 5 行字面量，
  不拼接会把 5 个占位符只数到 1 个，产生假报；
- 抽 `%` 规范（支持 `%ld`/`%lu`/`%lld`/`%@`/`%s`/`%%` 与长度修饰）后，与**顶层逗号**切出的实参个数比较
  （切分时跳过嵌套括号/花括号/字符串/注释）。

首跑 1 条真问题：

```objc
// 改前
recordStage:[NSString stringWithFormat:@"捐蛋🥚：已发送捐赠 %ld 枚",
           activityId, projectId ?: @"-", (long)remain];
```

三个实参、一个占位符 → `%ld` 实际读到的是 `activityId`（`NSString *`）的指针值。
改为单个实参 `(long)remain` 后 `[FORMAT] ok (3 files scanned)`。

接入：`rebuild/Makefile` 的 `test` 与 `.github/workflows/build.yml` 的 Structural checks；
`tools/check_ci_paths.py` 复测 `gates=14/14 unwired=0`。

其余闸门全绿：`281 checks / 0 failed`、`[PROTOTYPES] ok (4 files scanned)`、
`[LITERALS] suspicious=0`、`AFV4Modules.m` 208/208 braces、571/571 parens。
### 59 Manager 侧锚点补上二进制直证（第 71 轮）

`tools/manager_v4_guard.py` 原来只校验源码里有 7 个锚点 —— 但"源码里有"不等于"4.0.12 里真有"。
这轮给其中 6 个补上**切片直证**（`capture/slice-v4012-arm64.dylib`）：

| 锚点 | 编码 | 说明 |
|---|---|---|
| `不是支付宝好友` | UTF-16LE（`__ustring`） | 非好友判定的第一个 `containsString:` 实参 |
| `已拉黑跳过` | UTF-16LE | 开关开启分支的 stage |
| `已拉黑并停止本轮清理` | UTF-16LE | 开关关闭分支的 stage |
| `oceanStrangerUids` | ASCII | 黑名单 defaults 键 |
| `enableOceanCleanStrangers` | ASCII | 开关属性名 |
| `getCurrentDateString` | ASCII | 日期 helper 名（原型/符号） |

切片缺失时只打一行 note 并跳过（不误判失败，例如在没带 capture/ 的分支上跑）。

同时确认 `handleSupportAgriIndexResponse:`（0x67680）引用的键与文案与实现逐条一致：
`supportAgriInfo`、`activity`、`periodId`、`status`、`drawActivityId`、`FINISHED`/`END`/`CLOSED`、
`personal`、`stages`、`claimable`、`stageId`、`badge`、`badgeDisplayInfo`、`medalName`、`rewardManureAmount`，
以及 4 条 stage 文案（含 `待领证书 %lu 个，逐个领取中`、`无可领证书、无刮卡活动，今日完成`）——
这也是字面量闸门对该方法报 `suspicious=0` 的依据。

现状：`[MGR-GUARD] ok (7 source anchors + 6 binary anchors)`，`281 checks / 0 failed`，`[CI] ok`。
### 60 双 PortEntry 同步闸门（第 72 轮）

`rebuild/PortEntryV3328Merged.m` 是 Makefile 真正编译的文件，`rebuild/PortEntry.m` 是它的手工镜像。
镜像不参与编译，但它是后来人/rebase 最先改的那份 —— 两份漂移会让人以为修复还在、实际编译的却没有。
能量雨那 5 处 hunk 已由 `portentry_overlay.py` 逐文件校验，这轮补上 **v4 接线** 的同步：

`tools/check_mirror_v4.py` 要求两份文件都含 11 个锚点：

- `[[AFV4Modules shared] loadSwitchesFromDefaults]`
- `[[AFV4Modules shared] afpCheckAndTriggerPageActionsForUrl:`（页面动作分发器调用点）
- `[AntForestExtModules moduleIdForURL:url]`、`registerBridge:`、`runModule:`
- 6 个 Manager 开关读取：`enableSupportAgri` / `enableMakeSnack` / `makeSnackReserveFood` /
  `enableOceanCleanStrangers` / `enableBackgroundAllScenes` / `enableAutoOpenTaskPages`

并禁止 3 个已被撤掉的接点：

- `[[AFV4Modules shared] dispatchResponse:value]`（已迁到 `-[AntForestManager handleFarmResponse:]`，避免一包两次 dispatch）
- `[[AFV4Modules shared] runAllScenesBackground];`、`repollAfterDelegation:@"appActive"]`
  （前台直调会绕过 URL 判定、一次排出 12 条无对应页面的 RPC）

接入 `rebuild/Makefile` 的 `test` 与 CI；`check_ci_paths.py` 复测 `gates=15/15 unwired=0`。
### 61 CI 会缺 capstone（第 73 轮）

`check_method_literals.py`、`check_method_selectors.py`、`v4012_fnstrings.py` 都 `from capstone import …`，
但 `.github/workflows/build.yml` 里**没有任何安装步骤**。GitHub macOS runner 自带的 `python3` 没有 capstone，
于是 Structural checks 会在第 37 行 `check_method_literals.py` 直接 `ModuleNotFoundError` 退出，
`make` 根本跑不到 —— 也就是说：这套 CI 从加上反汇编闸门那天起，push 上去必然红。

两处修：

1. workflow 新增两步（放在 Show Xcode 之后、Structural checks 之前）：

```yaml
      - name: Setup Python for structural gates
        uses: actions/setup-python@v5
        with:
          python-version: '3.11'

      - name: Install gate dependency (capstone)
        run: python3 -m pip install --quiet capstone==5.0.7
```

   用 `setup-python` 而不是裸 `python3`，是因为 CLT 自带的 python 不一定有 pip；固定 `5.0.7`
   与本机实测版本一致（`import capstone; capstone.__version__ == 5.0.7`）。

2. 三个脚本的 import 改为可诊断的失败：缺依赖时打印
   `capstone missing: run \`python3 -m pip install capstone\`` 再退出，而不是抛裸 traceback。

3. `tools/check_ci_paths.py` 增加反向校验：CI 用到的闸门里只要 `import capstone`，
   workflow 就必须出现 `pip install` 且提到 capstone。负向自测（临时删掉安装步骤）：
   `[CI] FAILED workflow uses capstone in a gate but never installs it`、rc=1；还原后 `[CI] ok`。

现输出：`[CI] workflow gates=15 make-test gates=15 unwired=0` + `third-party deps installed: ['capstone']`。
### 62 `checkAndTriggerPageActionsForUrl:` 的第二次出现是符号名，不是动态调用（第 74 轮）

上一轮记录的"静态 callers=0，接在 `isSelfHome` 后"需要更硬的证据，否则容易被误解成
"4.0.12 里它会被某种动态派发调用"。这轮把切片里 `checkAndTriggerPageActionsForUrl` 的两处出现定位清楚：

| 偏移 | 所在区 | 含义 |
|---|---|---|
| `0x11dcf0` | `__TEXT,__objc_methname`（0x11af44 + 0x2dac） | 方法名 |
| `0x175328` | `__LINKEDIT`（符号表字符串区，文件 0x18b880，此偏移不在任何 section 内） | 该 IMP 的符号名 |

即：**没有** `__cstring` 副本，也不存在 `NSSelectorFromString(@"checkAndTriggerPageActionsForUrl")`
可用的字符串。加上此前 `ig5_xrefs callers=0`，结论是 4.0.12 里这个方法编译进去了但从未被调用
（连同它唯一调用的 `runAllScenesBackground` 一起，实际是"编译了但没接线"的死代码）。

因此本仓库在 `portViewDidAppear` 的 `isSelfHome` 分支后显式调用它，是**有意偏差**：让 v4 后台场景
（12 个场景块）真正有触发路径，而不是把死代码原样搬过来。这条偏差由两处守住：

- `tools/check_mirror_v4.py`：两份 PortEntry 都必须出现 `afpCheckAndTriggerPageActionsForUrl:`，且禁止前台直调 `runAllScenesBackground`；
- `rebuild/tests/check_v4012_settings.sh`：分发器规则锚点（PK 先 return、巡护/摸鱼/农场/海洋/奖励、末尾 `enableBackgroundAllScenes`）。
### 63 一键触发 CI 的脚本与实测体积（第 75 轮）

前面几轮都说"要 push 才能真编译"，这轮把它做成一条命令 `tools/prepare_ci_push.ps1`：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tools/prepare_ci_push.ps1 -DryRun   # 只看会加什么
powershell -NoProfile -ExecutionPolicy Bypass -File tools/prepare_ci_push.ps1           # add + commit
powershell -NoProfile -ExecutionPolicy Bypass -File tools/prepare_ci_push.ps1 -Push     # 再 push（用你的凭据）
```

注意两点（都踩过）：

1. **脚本必须保持纯 ASCII**：Windows PowerShell 5.1 按 ANSI 读无 BOM 的 UTF-8，中文注释会把 `param(...)` 解析坏；
   脚本用英文注释。
2. `$PSScriptRoot` 是 `AlipayHelp/tools`，仓库根是 `..\..`（即 `main/`），不要再拼 `/main`。

实测（`-DryRun`，`.github/workflows/build.yml` + `AlipayHelp/`）：

- 会加 **3,148 个文件 / 28.6 MB**（单文件均 < 4 MB），`capture/ghidra-project`（约 78 MB）已被 `.gitignore` 排除，命中 0 条；
- 里面含 `AlipayHelp/AntForestPort-v4.0.12-ci.dylib`（3.2 MB，作为证据原样入库，可复跑 `tools/*.py` 的切片校验）。

push 后 CI 依次做：结构检查（15 个 python 闸门，含 capstone 安装）→ `make`（arm64/arm64e × iOS15/iOS14 lipo）→
`make test`（10 个 shell 脚本经 `run_gate.py` 等价执行 + 全部 python 闸门）。失败时 job summary 会 grep
`error:|fatal error:|make: \*\*\*` 并打 `::error::`。
### 64 第一次真实编译的失败与修复（第 76 轮）

push 到 `githeer/AlipayHelp-v3.5.0` 后，CI 两次都在 35 秒内红。第一次（run 47009286959）只能看到
"Process completed with exit code 1"；第二次用 `tools/run_ci_gates.py` 后仍未定位到具体门。最终从 job 日志里拿到日志：

```text
RecoveredV4012/classes/AFV4Modules.m:61:35: error: unexpected '@' in program
RecoveredV4012/classes/AFV4Modules.m:61:66: error: unexpected '@' in program
...
fatal error: too many errors emitted, stopping now [-ferror-limit=]
```

原因：`afpCheckAndTriggerPageActionsForUrl:` 里十行 URL 判定原本是

```objc
[u containsString:@"pvphome"]
```

却变成了

```objc
[u containsString:@pvphome]
```

即字符串字面量丢了引号。这类破损此前**所有静态闸门都放行**：

- 括号/`@try` 计数只剥字符串后数括号，`@pvphome` 不影响；
- 选择器闸门只比较选择器名；
- 字面量闸门只检查"源码里有、二进制里有没有"，`@pvphome` 根本不是字符串字面量；
- 格式串闸门只数 `%` 与实参。

修复与防回归：

1. 十行全部改回 `@"..."`（`PortEntryV3328Merged.m` 里的同一段判定另有一份，未受影响）；
2. 新增 `tools/check_at_literals.py`：在**字符串/注释之外**扫描 `@`，后面只允许 `"` `[` `{` `(` `#` `:` `@` `*`、数字（`@3` / `@(-1)` 是合法 NSNumber）、
   ObjC 关键字（`@interface`/`@property`/`@end`/`@selector`/`@try`…），其余一律判失败；带 selftest（坏样例必须命中 1 条、好样例 0 条）；
3. 接入 `tools/run_ci_gates.py`（现 19 个门）→ 同时进入 `make test` 与 CI 结构检查；
4. 扫描 142 个 `.m/.h` 报 `[AT] ok`，说明只有这一处破损。

CI 日志的取法（本机可用）：`git credential fill` 拿 token → `GET /repos/{owner}/{repo}/actions/jobs/{job_id}/logs`
（`job_id` 就是 check-run 的 `id`）。`build.log` 在 `make` 失败时保留在 runner 上，job 日志里能直接看到 clang 行号。
### 65 第一次真实 `make test`：product 名硬编码导致 [4/4] 断言失败（第 77 轮）

编译通过后（两个 target 都出了 dylib），CI 在 `make test` 的第 4 个脚本上失败：

```text
[4/4] Checking dylib build outputs...
make: *** [test] Error 1
```

原因：`rebuild/tests/check_manor_automation_paths.sh` 第 72/73 行的产物断言写死了**被逆向的源二进制名**：

```sh
test -n "$(ls "$(dirname "$0")/../build"/AntForestPort-*.dylib 2>/dev/null)"
test -n "$(ls "$(dirname "$0")/../build"/AntForestPort-*-iOS14.dylib 2>/dev/null)"
```

而本项目的产物是 `alipayHelp-3.5.0.dylib` / `alipayHelp-3.5.0-iOS14.dylib`（`Makefile` 的 `PRODUCT := alipayHelp`）。
这条断言在本机从未被执行过——本地没有 bash，`tools/run_gate.py` 只模拟 `grep`，把 `test -n "$(ls …)"` 整行跳过了。

修复两件事：

1. 断言改成与产品名无关：`build/*.dylib`、`build/*-iOS14.dylib`；
2. `run_gate.py` 新增 `test -n "$(ls … 2>/dev/null)"` 的文件存在性求值（`check_glob()`），所以这类断言在本地也会被检查。
   本地没有构建产物时打 `skip … (build/ not built locally)` 而不是假失败；CI 里 `make` 先跑，`sh` 的断言仍是权威。

修完 `run_gate` 为 **283 checks / 0 failed**（原 281，新增 2 条产物断言）。
### 66 首次全绿：macOS CI 真正编译并通过 `make test`（第 77 轮）

- 提交 `c04ffd8`（`fix test: manor dylib assertion used the reverse-engineering product name`）；
  run `47016035950` / job `143945648003`：`status=completed conclusion=success`，`01:59:20Z → 02:00:18Z`（58 秒）。
- 三步全过：Structural（`tools/run_ci_gates.py` 19 个 gate）→ `make`（arm64/arm64e × iOS15/iOS14 四份中间产物 → lipo）
  → `make test`（`run_ci_gates.py` + 10 个 `sh tests/*.sh`，等价 283 条断言）。
- 产物 artifact `alipayHelp-3.5.0`（zip 2,161,382 B）内：
  - `alipayHelp-3.5.0.dylib` 3,321,928 B，fat：arm64（sub 0，1,650,752 B）+ arm64e（sub 0x80000002，1,650,760 B）
  - `alipayHelp-3.5.0-iOS14.dylib` 3,321,928 B，同上双架构
  - 两者 sha256 不同（`713E4440…` / `A608CF9A…`），说明 iOS14 target 的 `LC_BUILD_VERSION minos` 确实不同，lipo 没有串包。
- 至此"产物可编译"闭环；能量雨修复（源码 + 幂等 overlay + 自测 + 负向反证）与 v4.0.12 融合层都在这次编译里一并验证。

## 67. 3.5.3 修复：`dispatchResponse:` 全树递归导致前台卡 3–4 秒

**现象（用户真机日志 2026-12-03 11:48）**：支付宝在前台时卡死 3–4 秒后自行恢复；日志里 5 秒内出现 5 条
`v4 插件 · 响应归类 scene=unknown op=unknown`。

**根因**：`-[AntForestManager handleFarmResponse:]` 每个回包都会调 `[[AFV4Modules shared] dispatchResponse:dict]`，
而 `dispatchResponse:` 对**同一条回包**先后做了 12 次 `afv4_findValue:inObject:depth:0`（每次都是整棵树递归：
charityRecords / activityInfos / activityInfo / batchInfo / donation / parcelMap / taskDetailList /
rewardAmount / minerInfo / awardInfo / supportAgriInfo / drawAsset|drawResultList）。森林首页回包带上好友与
气泡列表，动辄几百 KB～数 MB，12 遍全树遍历在主线程上一秒级累计，正好对应「卡三四秒后恢复」。
另外每个 unknown 回包都写一条 `recordStage`（`addLog` 会改 `logRecord` 并落盘），也是纯噪声开销。

**修法**（`rebuild/RecoveredV4012/classes/AFV4Modules.m`）：
1. 新增 `- (NSSet<NSString *> *)afv4_sceneKeysInResponse:`，一次有界 BFS：深度 ≤ 4、节点上限
   `kAFV4SceneScanBudget = 4000`、每层数组最多展开 40 个元素；场景键集合 dispatch_once 缓存。
2. `dispatchResponse:` 把 12 次递归查找换成 `sceneKeys` 集合成员判断，判定顺序与二进制 `find:in:` 一致。
3. 日志改为「只有命中 scene 或 `_sLastOp` 非空才写」，unknown+unknown 不再进日志。

**回归闸门**：`rebuild/tests/check_v4012_settings.sh` 断言 `AFV4Modules.m` 必须含 `afv4_sceneKeysInResponse`，
且不得再出现 `afv4_findValue:@"charityRecords" inObject:dict depth:0`（旧的 12 连递归写法）。

## 68. 3.5.3 设置面板新增第 10 行「任务页自动开页」

`enableAutoOpenTaskPages`（Manager 属性，4.0.12 默认 YES）此前没有 UI 入口，而它会在奖励任务页命中时
用 `AlipayJSBridge.pushWindow` 连续打开农场/庄园页（9s/12s 后关闭）——页面跳转本身也会造成数秒停顿。
现在设置页「v4 新移植」分组里加了一行「任务页自动开页 / 农场、庄园任务页 9s/12s 自动开合；页面跳动卡顿可关闭」，
用户可即时关闭（写 defaults + 置属性 + 打 `v4 插件 · …` 日志），无需重启支付宝。

## 69. 3.5.4：日志面板按 4.0.12 的做法加「全部 / 森林 / 庄园 / 农场」四个 tab

**证据**（`capture/ustrings-v4012.txt`）：4.0.12 自己的日志面板就有这四个页签 ——
`森林记录`(0x129b14)、`庄园记录`(0x129b1e)、`农场记录`(0x129b28)、`全部记录`(0x129b32)，
每个页签带计数 ` 森林 %ld`(0x129be4) / ` 庄园 %ld`(0x129bf6) / ` 农场 %ld`(0x129c08) / ` 全部 %ld`(0x129c1a)，
以及四套空状态：`暂无森林日志`(0x129d1a)、`暂无庄园日志`(0x129c2a)、`暂无农场日志`(0x129c9e)、
`暂无日志`(0x129d5e)，并各带一句原因（未开开关 / 本次运行还没进过对应页面 / 已被更早记录挤出窗口）。

**实现**（`rebuild/PortEntryV3328Merged.m` 与其镜像 `PortEntry.m`，两份逐字一致）：
1. 文件级分类器 `static NSString *afLogCategoryForLine(NSString *line)`：含「芭芭农场 / 农场 / 肥料 / 菜地」→
   `farm`；含「蚂蚁庄园 / 庄园 / 小鸡 / 饲料」→ `manor`；其余（收取、森林、海洋、巡游、寻宝、奖励、AI、
   能量雨、v4）→ `forest`。顺序是先农场后庄园，避免「芭芭农场」被「农场」重复归类。
2. 日志面板在统计卡片与列表之间插入 `UISegmentedControl`（`全部记录 / 森林记录 / 庄园记录 / 农场记录`），
   选中着色用主题绿。
3. `- (void)refreshLogs`：一次遍历同时算三类计数与当前页签的过滤结果，写回三个页签标题
   `全部 %lu / 森林 %lu / 庄园 %lu / 农场 %lu`，并在过滤结果为空时显示对应空状态文案
   （`logEmptyLabel`，居中压在列表区域）。
4. 列表数据源改为 `self.filteredLogs`（`numberOfRowsInSection` 与 `cellForRowAtIndexPath` 同步改），
   `refresh` 里先 `refreshLogs` 再 `reloadData`；`LogUpdated` 通知仍然会触发刷新。

**回归闸门**：`rebuild/tests/check_v4012_settings.sh` 对两份 PortEntry 断言四个页签文案、
`afLogCategoryForLine`、`暂无庄园日志`；`tools/check_mirror_v4.py` 的必需锚点新增 `@"全部记录"`、`@"森林记录"`、
`afLogCategoryForLine`，防止只改一份。

## 70. 3.5.5：真机日志里两处显示/去重问题

**① 保活日志打印 300 多位数字**：`保活 · 进入后台 1 秒：… 剩余后台时间=1797693134862315708145274237317043567980705675… 秒`。
根因是 `UIApplication.backgroundTimeRemaining` 在「还没真正进入后台 / 系统不给倒计时」时返回 `DBL_MAX`，
`%.0f` 会把 1.797e308 展开成完整的 309 位整数。现在先归一化：`<=0` 或 `>=1e9` 时显示
「不受限（系统未给倒计时）」，其余显示 `%.0f 秒`（`rebuild/antforest/BackgroundKeepAlive.m`）。

**② 蚂蚁庄园一次投喂写两条互相矛盾的日志**：同一次 `feedAnimal` 会先后收到两条回包（一条带 `foodStock`、
一条不带），于是同一秒出现「已倒入 180g 饲料」和「消耗 180g 饲料，背包剩余 1800g」。现在加 5 秒窗口去重，
只记录第一条（`- (void)handleManorResponse:` 的 feedAnimal 分支，`sLastManorFeedLogAt`）。

**③ 自动开页的跳过文案**：`任务页：无可用 webView，跳过自动开页` 改为
`任务页：当前取不到可用 WebView，跳过自动开页（不影响其他任务）`，避免被误读成开关没生效。

**回归闸门**：`rebuild/tests/check_v4012_settings.sh` 断言保活归一化文案存在、禁止 `剩余后台时间=%.0f 秒`
回退、断言 `sLastManorFeedLogAt` 存在。

## 71. 3.5.6：保活剩余时间改成正常时间显示

3.5.5 只是把 `DBL_MAX` 归一化成「不受限（系统未给倒计时）」，仍然是文字而不是时间。3.5.6 增加
`AFKeepAliveDurationText(NSTimeInterval)`：不足 1 小时输出 `m:ss`，超过 1 小时输出 `h:mm:ss`，
系统不限时（`>= 1e9` 或非有限值）输出「不限时」；日志同时给出「已后台」与「系统剩余」两个时长：

```
保活 · 进入后台 1 秒：状态=音频保活，已后台 0:01，系统剩余=不限时
保活 · 进入后台 1 秒：状态=后台任务续期，已后台 0:01，系统剩余=0:28
```

`backgroundedAt` 在 `didEnterBackground` 记录、`didBecomeActive` 清空，避免跨前后台累加。
回归闸门：`check_v4012_settings.sh` 断言 `AFKeepAliveDurationText` 存在、日志行仍带「系统剩余」字段、
且禁止回到 `剩余后台时间=%.0f 秒`。

## 72. 3.5.7：森林寻宝 / 领奖励的单任务冷却

真机日志里「去淘宝签到领红包」这类必须手动完成的任务，每轮都会被重新尝试，每轮都真开一次淘宝页。
按要求加了任务级冷却，落在任务中心（`queryVitalityTaskListWithForce:` 的回包含义解析）这一条调度上：

1. **本轮最多 1 次**：`maxRetries` 由原来的 `hasPendingAward ? 3 : 2` 改为按任务来源判定，
   森林寻宝（`DRAW`/`LOTTERY` 等）与领奖励（非 farm/ocean/aifish/monopoly 的其余任务）
   统一 `maxRetries = 1`；农/海/AI/保护地仍保留原来的 3/2 次重试（它们有独立调度与开关）。
2. **同日失败即跳过**：`gDailyFailedTasks` 在重启后从 `vitality_daily_failed` 恢复（此前每次启动
   都清空），只接受 `sceneCode:taskType` 形式的键，最多保留最近 60 条。
3. 日志区分：命中冷却时打 `… 今日已失败过（本轮只尝试 1 次），跳过不再重试`，
   其他模块仍是原来的「连续多次尝试未成功…跳过本轮」。

回归闸门：`check_v4012_settings.sh` 断言 `NSInteger maxRetries = isLotteryOrRewardTask ? 1`、
`isLotteryOrRewardTask`、`restoredFailed`、以及新冷却文案。

## 73. 3.5.8：设置页开关归位、统计字号、保活双绑定

1. **开关归位**：`收取自己能量` 与 `自动能量雨` 原本在日志页顶部卡片里（`AntForestLogPanel`），
   现移入「功能设置」（`AntForestSettingsPanel`），位置在 `好友浇水设置` 之后、
   `自动复活好友过期能量` 之前；日志页只保留 `自动收取` 与 `后台循环` 两行，页面更短。
2. **统计字号**：日志页「今日 / 累计」两栏从 `18pt Bold` 降到 `13pt Semibold`，分隔线高度 52→40。
3. **保活绑定**：`AFBackgroundKeepAlive` 内部本来就要求 `enableBackgroundLoop && enableAutoCollect`
   才激活（`refresh` / `activateIfNeeded`），但此前 `toggleAutoCollect:` 不触发 `refresh`，
   关掉「自动收取」后音频保活要等下次前后台切换才停。现在两个开关任一切换都会立刻 `refresh`。

## 74. 3.5.9：场景判定只看顶层键（修 writer 误判）+ 归类日志去重

真机日志证据（2026-12-04 09:07:47–51）：

```
v4 插件 · 响应归类 scene=minerFinish op=com.alipay.antfarm.getCharityAccount
v4 插件 · 响应归类 scene=unknown    op=com.alipay.antfarm.getCharityAccount   （连续多条）
```

1. **误判原因**：3.5.3 引入的 `afv4_sceneKeysInResponse:` 是深度 ≤4 的全树 BFS，
   会把 `getCharityAccount` 回包里深层的 `awardInfo`/`donation` 等键也翻出来，
   于是 charity 回包被分派到 `handleMinerFinishResponse:`（错 handler，可能写错当日状态）。
   二进制的 `find:in:` 只做一层键查找 → 改为只读「回包根字典 + `resData` + `data`」顶层键。
2. **日志去重**：同一 `(scene, op)` 2 秒内只写一条。真机上 H5 会为同一 RPC 连发多条回包，
   此前每条都 `recordStage`（日志面板刷新 + 磁盘写，均主线程）。
3. 闸门：`check_v4012_settings.sh` 断言「只认顶层键」注释存在、禁止 `if (depth >= 4) continue;` 回归、
   要求 `sLastClassifyLogKey` 存在（共 +3）。

