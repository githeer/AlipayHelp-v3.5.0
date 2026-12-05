# AntForest TrollFools Port（骨架原版说明）

> **本项目当前发布身份：`alipayHelp 3.5.9`。** 本页是 `AntForestTrollFools-main` 骨架自带的
> 原始说明（含其 v3.2.8 历史版本描述），保留作为来源与许可证记录。当前构建请用
> `make`，产物为 `build/alipayHelp-3.5.9.dylib` 与 `build/alipayHelp-3.5.9-iOS14.dylib`；
> 下方关于 `AntForestPort-v3.2.8.dylib` 的说明不适用于本交付。

- 当前 `3.5.8` 的主要内容：把「收取自己能量」「自动能量雨」两个开关从日志页移进功能设置（位于好友浇水与自动复活之间）、日志页「今日/累计」统计字号 18→13、后台保活与「后台循环 + 自动收取」双绑定（任一开关关闭立即释放定位/音频/后台任务）。3.5.8 起保活优先使用 `location` 后台模式（iOS 17 配合 `CLBackgroundActivitySession`），定位不可用时回退低幅白噪声，并增加 30 秒心跳日志用于判断进程是否被挂起。

## 3.6.4 模块化移植：蚂蚁庄园 + 神奇物种 + 蚂蚁新村 + 模块抽屉柜

### 3.6.4：蚂蚁新村（antstall）

第四个接入抽屉柜的模块，按 `AntStallRpcCall.java`（`VERSION = "0.1.2409191354.26"`，
通用壳带 `systemType: "android"`）与 `AntStall.java` 重写，共 10 条 flow：

| 分组 | 开关 | flow | 关键接口 |
| --- | --- | --- | --- |
| 日常 | `enableStallCollect`（默认开） | 收木兰币 | `self.home` → `self.settle`（`fullShow` 或收益 > 100 才结算） |
| 日常 | `enableStallSign`（默认开） | 每日签到 | `task.list` 的 `signListModel.currentKeySigned` → `sign.today` |
| 日常 | `enableStallTask`（默认开） | 任务领奖 | `task.list` → `com.alipay.antiep.finishTask` → `receiveTaskAward` |
| 日常 | `enableStallManure`（默认开） | 收肥料 | `manure.queryManureInfo` → `manure.collectManure` |
| 互动 | `enableStallThrow`（默认关） | 丢肥料 | `dynamic.loss` → `manure.throwManure`（5 条一批） |
| 互动 | `enableStallTicket`（默认关） | 贴罚单 | `friend.nextTicketFriend` → `friend.home` → `friend.paste.ticket` |
| 互动 | `enableStallSendBack`（默认关） | 请走小摊 | `friend.shop.sendback.pre` → `friend.shop.sendback` |
| 经营 | `enableStallOpenShop`（默认关） | 摆摊 | `shop.list` → `rank.coin.donate` → `friend.home` → `user.shop.open` |
| 经营 | `enableStallCloseShop`（默认关） | 收摊 | `shop.list` → `user.shop.close.pre` → `user.shop.close` |
| 公益 | `enableStallDonate`（默认关） | 助力就业 | `letter.list` → `project.list` → `project.detail` → `project.donate` |

`self.home` 是第一探针：没有回包说明当前页面的 bridge 不服务新村 RPC，整轮跳过；
回包失败（例如账号还没开通新村）只记一行说明，其余环节继续。分享/邀请/淘系/快手这类
必须在别的 App 或真页面完成的任务直接记 ⓘ，不做无效重试。后台总控从 12 个场景扩到 13 个，
最后一块交给 `AFStallModule`。

### 3.5.16：抽抽乐「停留类」机会任务

抽抽乐（每日装扮 / 金豆限定 IP）缺的从来不是抽奖，而是抽奖机会；机会来自任务列表里的
「去杂货铺逛一逛 15s」这类浏览任务。纯 RPC 申报会被服务端拒绝，因此照森林寻宝里
`silentlyPrefetchTaskUrl` 的做法补了一层：

1. 任务项若带 `jumpUrl` / `taskJumpUrl` / `taskUrl` / `url`，先由 `AFManorSilentPrefetch()`
   解出 `url=` 里的真实外链，`NSURLSession` 预取一次，再在 1×1 离屏 `WKWebView` 里真加载
   （不弹窗、不唤起外部 App）；
2. 用 `AFManorSecondsInTitle()` 从标题里读「15s / 30s / 15秒」，等够秒数 +2s 再申报
   `com.alipay.antiep.finishTask`，成功后领奖并重查抽奖次数；
3. 日志会写明「抽抽乐任务 · 停留 15s「去杂货铺逛一逛」」，随后是 ✔/ⓘ 结果。

任务项没有 URL 时仍走原来的纯 RPC 申报；「限时玩游戏」「我的花园世界 N 订单」这类服务端
要求真页面操作的任务只能记 ⓘ 跳过，不重复请求。

按 `references/SESAME-M-ASSESSMENT.md` 的结论开始逐模块移植，已接入庄园与物种两个模块。这一版**没有逐行翻译**
GPL 代码，只按 Sesame-M 的 `AntFarmRpcCall.java`（`VERSION = "1.8.2302070202.46"`）、`AntFarm.java`、
`AntDodoRpcCall.java`（`VERSION = "20241203"`）、`AntDodo.java` 重写 operation、请求体、判定字段与时序；
每条 flow 的出处都写在实现文件的注释里。

- `antforest/AFRpcGateway.h/.m`：通用 H5 RPC 收发网关。Sesame-M 的 `ApplicationHook.requestString` 是同步调用，
  iOS 的 bridge 只有异步 flush，所以这里把「请求 → 回包」配成一次异步事务：发包登记 `rpc_<毫秒>.<随机>`
  （与宿主自己发的报文同形），回包在 `transformResponseData` / `handleFarmResponse:` 里交回。
  真机上庄园的回包**不带 `responseId`/`callbackId`**（实测形状是 `[ariverRpcTraceId,header,resData]`），
  因此没有 id 时按「在飞请求的先后顺序」认领最早一条（各 flow 顺序发包），另有 20s 超时、`bridge-mute` 熔断
  （同一 bridge 连续 3 次无回包就跳过本轮剩余请求）、以及「重复签到/已领取」这类幂等回执的良性判定。
  换页时按 tag 前缀取消（庄园 `manor_`、物种 `dodo_`），一个模块换页不会误杀另一个模块在飞的请求。
- `antforest/AFManorModule.h/.m`：庄园模块，10 条纯 RPC flow —— 同步庄园状态（`enterFarm`）、签到、收爱心鸡蛋
  （`harvestProduce`，爱心值 ≥1 才发）、收麦子（`acceptGift`，礼包有 `giftRecord` 且饲料槽剩 ≥10 才发）、
  工具任务领奖（`listToolTaskDetails` → `receiveToolTaskReward`）、装扮抽抽乐（`queryDrawMachineActivity` +
  `drawMachine` ×2）、小鸡乐园宝箱（`queryGameList` → `drawGameCenterAward`）、小鸡厨房（`enterKitchen` →
  今日食材 / 农场食材 / 厨余 / `cook` / 爱心食材店）、小鸡乐园改分（`initFarmGame` → `recordFarmGame`，
  星星球/登山赛/飞行赛/揍小鸡，飞行赛单独一套 RPC/FLAYGAME 报文）、爱心鸡结号赛季奖励
  （`enterDonationCompetitionRank` → `receiveDonationLevelReward`，`listCompetitionTask` → `receiveTaskAwardantfarm`）。
  每条 flow 都有「回包与超时谁先到谁推进」的 once 守卫，任何一条失败都不中断后面的步骤；自动轮次自带 10 分钟冷却
  （manager 的 15 秒体检会把签到、收蛋这类一天一次的动作反复发）。
- `antforest/AFDodoModule.h/.m`：神奇物种模块，6 条纯 RPC flow —— 每日抽卡（`queryAnimalStatus` 判今日是否已收 →
  `homePage` 的 `DAILY_COLLECT.leftFreeQuota` → `collect`，单轮最多 5 次）、任务领奖（`taskList` 的
  `taskGroupInfoList[].taskInfoList[].taskBaseInfo`：`FINISHED` 直接 `receiveTaskAward`，`TODO` 先
  `finishTask` 成功再领）、图鉴合成勋章（`queryBookList` 翻页找 `medalGenerationStatus == CAN_GENERATE` →
  `generateBookMedal`）、刮刮卡（`homePage.showSpeciesV2` 为真才刮，只刮 `scratchable && !scratched`）；
  3.6.0 新增道具（`propList` 逐个 `consumeProp`，`propGroup == UNIVERSAL_CARD` 的万能卡先翻
  `queryBookList` 找「没集齐」的一本 → `queryBookInfo` 取未收集的动物 → 带 `extendInfo.animalId` 使用）
  与帮好友抽卡（`queryFriend` 读 `extend.limit[].leftLimit` 与 `friends[]`，对 `dailyCollect == false`
  的好友逐个 `collect`，单轮最多 3 位）。
- `antforest/AFModuleDrawer.h/.m`：模块抽屉柜（**可折叠单页手风琴**）。设置页只留一行「模块抽屉柜」，进去是
  一屏里每个模块一节：点节标题展开/收起，展开后按模块内部小组列开关，最后一行是「立即执行一轮（无视开关）」；
  节标题下面的状态摘要（已开几项、bridge 是否绑定）随开关改动即时刷新。平铺列表不再增长。
- 开关（NSUserDefaults 同名键）：庄园 `enableManorSign`、`enableManorHarvest`（默认 YES），
  `enableManorGift`、`enableManorToolAward`、`enableManorDrawMachine`、`enableManorGameCenter`、
  `enableManorKitchen`、`enableManorGameScore`、`enableManorCompetition`（默认 NO）；
  物种 `enableDodoCollect`、`enableDodoTask`（默认 YES），`enableDodoMedal`、`enableDodoScratch`、
  `enableDodoProp`、`enableDodoHelp`（默认 NO）。
- 接线：`PortEntry` 的 `transformResponseData` 与 `AntForestManager` 的 `handleFarmResponse:` 各加一处
  `[[AFRpcGateway shared] dispatchResponse:]`；`isManorURL` / `[AFDodoModule isDodoURL:]` 命中时把该页 bridge
  交给对应模块（不看主开关，这样抽屉柜的「立即执行」在主开关关着时也能跑）；`checkAndRunManorAutomations`
  末尾加第 6 步启动庄园模块。原有 1–5 步是页面元素点击式的，与模块的纯 RPC flow 互补。
- 本机无 clang / iOS SDK，新代码只做了结构性校验：`python tools/run_ci_gates.py` 21/21 全绿（含 braces、
  encoding、imports、link-symbols、method-selectors、settings-layout、mirror-v4），**真机编译由 macOS CI 跑 `make`**。
- 3.5.10 真机修正（对应 alipayHelp 3.5.9 起的日志）：①回包无 id → 顺序认领；②`bridge-mute` 熔断与
  「sync 探针失败即跳过整轮」（星星球等子页的 bridge 不服务庄园主接口）；③`重复签到` 之类幂等回执不再记 ✖；
  ④`enterFarm` 成功时补一行「庄园同步 ✔ 饲料 x/y · 爱心值 n」确认字段解析链路；
  ⑤3.5.12：`enterFarm` 回包失败但**确实回了包**时不再判定 bridge 不可用（与 3.5.8 旧链路撞车会回 `[error,errorMessage,success]`，原先会把 9 个环节砍成 4 个），只有真超时/熔断才跳过整轮；
  ⑥3.5.12：`功能未开启 / 次数不足 / 已用完` 这类「今天没得做」的回执改记 ⓘ 而不是 ✖，抽奖机遇到「次数不足」立刻停止剩余次数。
  ⑦3.5.13：日志面板新增「调试」tab——`保活 / 网关调试 / 后台场景 / 后台总控 / 后台循环 / 任务页` 开头的行不再混在业务记录里，分类器 `afLogCategoryForLine()` 现在返回 `forest/farm/manor/debug` 四类。
  ⑧3.5.14：`flowCompetition` 先查 `com.alipay.antfarm.queryCompetitionEntranceInfo`，`animationInfo.competitionProjectInfo.projectId` 为空即判定账号侧没有开放的捐蛋赛季，跳过 `enterDonationCompetitionRank/listCompetitionTask`（原来每轮盲发两条，服务端只回「功能未开启」）。
  ⑨3.6.0：物种模块补「道具」与「好友」两组——万能卡按图鉴缺口使用、其余道具逐个 `consumeProp`；帮抽先看 `COLLECT_TO_FRIEND` 今日剩余次数，再挑还没被帮过的好友。两项默认关闭，避免一上手就消耗背包。
  ⑩3.6.1：模块绑定的 bridge 没有页面 URL 时沿用上一次的地址（网关日志不再出现 `url=(nil)`）；「领奖励」被服务端拒绝时把 code 与原因写进日志，外站任务（淘宝/快手/闲鱼）直接说明「要在对应 App 里手动完成」，不再只留一句「已跳过」。


## 版本号规则

- 每次改动都递增一个版本号（`3.5.1` → `3.5.2` → …），**版本号同时体现在产物文件名里**：
  `build/alipayHelp-<版本>.dylib`、`build/alipayHelp-<版本>-iOS14.dylib`、CI artifact `<版本>`。
- 唯一来源是 `rebuild/Makefile` 的 `VERSION`；CI 的 artifact 名、release tag 与产物路径都由
  `steps.ver.outputs.value` 现读 Makefile 得到（`tools/check_ci_paths.py` 校验这条链路），因此**只改 Makefile 一处**，
  再同步设置面板的「当前版本：v…」显示即可。
- 当前 `3.5.5` 的主要内容：日志面板按 4.0.12 的做法加了「全部 / 森林 / 庄园 / 农场」四个 tab（对齐二进制文案 `森林记录`/`庄园记录`/`农场记录`/`全部记录` 与 `全部 %ld` 计数），每类有独立空状态提示；其余同 3.5.3 —— 把 `dispatchResponse:` 的 12 次全树递归查找改成一次有界 BFS（深度 ≤4、节点 ≤4000），修掉真机上「森林/庄园回包后主线程卡 3–4 秒」；并停止对 unknown 回包逐条写日志。其余同 3.5.2 —— 设置面板补齐 v4「v4 新移植」10 行开关（3.5.1 之前这些行只写进了未展示的 Goddess 面板，实际设置界面是 `AntForestSettingsPanel`）；其余同 3.5.1 —— 能量雨采集器 v2（多 canvas / `bufferData` / 合成 UITouch / 网格兜底 / 2s 入口延迟 + 两帧确认）与 v4.0.12 融合层（见下）。 3.5.5 修掉真机日志里两处显示问题：保活倒计时不再打印 DBL_MAX 的 309 位数字（归一化为「不受限」），蚂蚁庄园同一次投喂不再写两条矛盾日志。

## v4.0.12 融合层（本仓库增量）

在 3.3.28 还原源码之上，按 `AntForestPort-v4.0.12-ci.dylib` 的证据补了 `AFV4Modules` 一层：

- **开关（8 个 defaults 键）**：`enableEggDonation` / `enableParcelJourney` / `enableYouthPrivilege` /
  `enableMinerTrial` / `enableCloseH5AfterTask` / `enableNetCapture` / `enableDelegatedRepoll` / `eggDonationAmount`；
  默认值与夹取范围逐条来自 `-[AFV4Modules loadSwitchesFromDefaults] @ 0xe4f78`（只有 `enableDelegatedRepoll` 缺省 YES）。
- **场景（12 个后台块）**：每日捐蛋、包裹游历、金豆矿工试玩、青春特权、助农证书/刮卡、小鸡厨房做面包；
  顺序与接收者见 `V4012-MERGE.md` §6/§48。
- **通用基建**：`flushOp:requestData:bridge:url:tag:`（报文模板与二进制逐字节一致）、`captureResponse:tag:`
  （抓包落盘 `Documents/AntForestPort/afp_net_<日期>.log`）、`dispatchResponse:`（8 个回包键的分派，§47）。
- **接线**：`-[AntForestManager handleFarmResponse:]` 是二进制里 `dispatchResponse:` 的唯一调用点（stub `0xf57e0`，
  `bl` 在 `0xa7778`），已据此接线；首页就绪 3s 后依次触发 eggDonation → makeSnack → supportAgri → parcel → youth → miner。

**本地校验（无需 Xcode）**：

```sh
cd rebuild
make test            # 10 个 sh 断言 + 12 个 python 闸门（本机无 bash 时用 python tools/run_gate.py）
python3 ../tools/portentry_overlay.py --check   # 能量雨修复是否被覆盖
python3 ../tools/selftest_overlay.py            # 覆盖后能否自动补回（纯内存自测）
python3 ../tools/v4012_fnstrings.py 0x6c058 0x6c630   # 任意函数区间实际引用的字符串
```

**已知偏差（有意保留）**：`dispatchResponse:` 里 supportAgri / 做面包 / 厨房 / 包裹领奖 / 包裹余额 这几条扩展分支
在 4.0.12 里没有代码 caller（handler 只有 DATA 引用），本仓库补了分派以便功能可用；`runSupportAgriIfPossible` /
`runMakeSnackIfPossible` 在二进制里属 `AntForestManager`，本仓库集中在 `AFV4Modules`。详见 `V4012-MERGE.md` §47/§48。

**编译验证**：本机无 clang / iOS SDK，只能在 macOS 或 GitHub Actions 上跑 `make`；CI 配置见仓库
`.github/workflows/build.yml`，本地等价预检命令见 `V4012-MERGE.md` §35。

基于iOS巨魔插件的支付宝蚂蚁森林能量自动收取插件，支持巨魔商店 TrollStore + 巨魔注入器 TrollFools 。它不依赖 MobileSubstrate、Theos 或 CaptainHook，使用 Objective-C Runtime Hook 构建为 `arm64 + arm64e` 通用 dylib。

## 来源与致谢

本项目基于 [qsirwyk/AntForestOneCollect](https://github.com/qsirwyk/AntForestOneCollect) 二次开发，保留原项目的 MIT 许可证与版权声明。感谢原作者 qsirwyk 的开源贡献。

> 请自行评估账号、服务规则与设备安全风险。本项目不提供绕过风控或安全机制的功能。

## 效果图

| 收取记录面板（v3.2.8 正式版） | 功能设置面板 |
| :---: | :---: |
| ![收取记录面板](docs/ui-preview.png) | ![功能设置面板](docs/ui-settings.png) |

功能包括：

- 右侧悬浮叶子按钮：首页首次打开或从后台返回后完整显示；静置约 2 秒自动贴边缩小。左侧向右滑、右侧向左滑可展开，拖动位置会保存在本机。
- 收取记录面板：紧凑统计与四项收取控制；通过右上角“功能设置”管理定时收取、步数模拟、好友浇水和赚能量开关；支持“清空日志”与“复制日志”。
- 自动收取总开关：控制常规自动收取；关闭后好友/自己收取、后台循环与定时收取都会暂停。
- 收取自己能量：独立开关；开启后每轮优先查询并提交自己的成熟能量收取，再继续扫描好友能量。
- 自动能量雨：可独立开关；开启后进入能量雨并点击“立即开启”，插件会自动点击屏幕内正在下降的能量。
- 自动赚能量（打地鼠玩法）：在“功能设置”独立开关；手动进入并开启活动后，自动识别活动 Canvas 内出现的好友头像并点击；仅在活动专用页面生效，不影响森林首页收取。
- 循环收取（面板中显示为“后台循环”）：可独立开关；支持设置 1～60 分钟间隔，默认 5 分钟；v3.5.2 起内置保活可在退到桌面后继续运行，但仍受支付宝 H5/WebView 后台限制。
- 定时收取：在“功能设置”独立开关；在设置的时间点触发整点秒级收取。
- 步数模拟：独立开关；自定义每日步数区间与随机步数，同步上传至支付宝运动。
- 好友浇水：支持手动、定时与打开蚂蚁森林自动浇水三种模式；可配置每位好友浇水克数（10g / 18g / 33g / 66g）与目标好友列表。
- 神奇海洋（自动任务）：独立开关；自动扫描海洋日常任务、拼图任务并一键完成与领奖。
- 领奖励 & 森林寻宝：独立开关；自动完成每日签到、安全浏览/逛一逛任务，并自动领取今日累计阶梯大奖；手动进入寻宝活动页面后自动执行大奖抽奖。支持自定义每日开始时间。
- AI摸鱼：独立开关；自动完成摸鱼日常任务与涂鸦机会领取。
- 芭芭农场：独立开关；自动完成日常浏览、部分游戏、连续签到任务与肥料批量领取。
- 蚂蚁庄园：独立开关；自动每日签到、小课堂智能满分答题、智能防重喂养、自动收取小鸡金色肥料，以及一键批量领取已完成的饲料奖励。
- 新版保护地（大富翁）：独立开关；手动进入保护地后自动巡护走步、科普满分答题、步数兑换、最优物种派遣与碎片合成。
- 首页动物在岗巡护能量：实时自动感知保护地动物在岗巡护产出的能量球并自动收取入账。
- 自动复活好友过期能量：独立开关；扫描好友排行榜时自动复活好友可复活的过期能量。
- 保护罩检测：精准识别好友是否处于能量保护罩中，自动跳过不可收好友。
- 收取日志：最新记录显示在顶部；保留开关状态、本轮扫描开始/结束、浇水赠能、好友浇水和成功收取结果，并区分自己与好友能量。
- 能量统计：今日显示 g；累计满 1,000 g 后按两位小数换算为 kg；收取成功回包会去重计入统计。

> v3.2.8 正式版：iOS 15 及以上请使用 [`AntForestPort-v3.2.8.dylib`](build/AntForestPort-v3.2.8.dylib)；iOS 14 请使用独立兼容包 [`AntForestPort-v3.2.8-iOS14.dylib`](build/AntForestPort-v3.2.8-iOS14.dylib)。全面修复每日零点面板“今日克数”统计自动归零，强化早间 07:00~07:30 黄金时段等待气泡到点毫秒级蹲守秒收与保护罩好友智能跳过加速，完美兼容钻石/铂金等全段位 PK 榜无限下滑翻页，同时保持 1v1 能量挑战与好友过期能量复活（`+5g`）稳定运行。产物均为 `arm64 + arm64e` 通用 dylib。

## v3.2.8 正式版更新说明

- **✨ 彻底修复每日零点（00:00）面板“今日克数”统计不重置问题**：
  - **全链路跨日自动归零与面板实时刷新**：新增 `checkAndResetTodayEnergyIfNeeded`，在后台脉冲定时器（5 秒级）、秒级轮询定时器、系统跨零点通知（`UIApplicationSignificantTimeChangeNotification`）、前后台切换以及打开/刷新控制面板时自动校验日期，跨零点即刻将 `todayCollectedEnergy` 归零并刷新面板 UI；
  - **剔除巡护动物 RPC 假阳性误计入**：严格校验巡护动物收取回包的真实 `collectedEnergy > 0`，杜绝零点后非动物回包因继承 `lastRpcOperationType` 误触发默认 `+60g` 导致今日统计提前锁死。
- **⚡️ 深度强化早间 07:00 ~ 07:30 黄金时段能量收取能力**：
  - **保护罩好友到期时间内存缓存与 `takeLook` 智能跳过（`skipUsers`）**：自动记录处于能量保护罩中的好友及其到期时间戳，在有效期内将其自动加入 `takeLook`（找能量）的 `skipUsers` 列表与排行榜跳过名单，彻底避免早高峰在保护罩好友主页反复空转耗时；
  - **等待气泡（`WAITING`）多球累加存储与到点毫秒级蹲守秒收**：按好友维度完整保存全部待成熟气泡的 `overTime` 时间戳及排行榜 `canCollectLaterTime` 预告时间，每秒自动比对并在成熟瞬间 0 延迟触发抢收（同时兼容旧版归档 `NSNumber` 气泡主键类型防闪退）；
  - **07:00 ~ 07:30 黄金档多波次高频巡航与 `takeLook` 状态机防打断**：在 07:00 准点极速冲刺基础上，07:00 ~ 07:30 期间自动高频补扫，并修复非候选气泡回包提前打断“找能量”续查的问题。
- **🛡️ 全段位 PK 榜（含钻石/铂金段位）分页隔离与日志输出优化**：
  - **完整识别全段位 PK 榜特征与 `fillUserRobFlag` 分页保护**：补全晋级线/保级线/降级线（`promoteLineEnergy` / `keepLineEnergy` / `demoteLineEnergy` / `relegateLineEnergy` / `rankDisplayParamsVO` / `challengeRankLevel`）识别与 25 秒静默避让，绝不污染 H5 本地 `friendRanking` 缓存，保障 PK 榜 20 名以后无限流畅加载；
  - **收取日志可读性优化**：精简冗余底层 RPC 报错码提示，统一面板日志前缀与状态描述。
- 🏷️ 控制板版本号规范更新：控制板主标题下正式更新为 `当前版本：v3.2.8 正式版`。

## 使用限制

- 退到桌面后不保证 H5/RPC 回包及实际收取；回到蚂蚁森林首页时会立即尝试补跑一次。v3.5.2 的内置保活说明见下文“内置后台保活”。

## iOS 14 独立版本

- iOS 14 请使用独立包 `alipayHelp-3.5.9-iOS14.dylib`；该兼容包基于当前 v3.5.9 源码构建，不替代 iOS 15+ 的标准包。
- 该包移除了 iOS 15 才提供的 `UISheetPresentationControllerDetent` 与 `customDetent` 引用，面板使用 iOS 14 可用的标准 PageSheet。
- 已在 iPhone 12 Pro Max、iOS 14.2.1、支付宝 12.12.10、TrollFools 环境完成注入与功能验证。

## 使用说明

1. 使用巨魔注入器 TrollFools 注入 `alipayHelp-3.5.9.dylib`（构建产物见 [build/](build/)）；iOS 14 使用 `alipayHelp-3.5.9-iOS14.dylib`。
2. 注入前移除旧的 `AntForestProbe.dylib` 或旧版插件，避免两个 dylib 同时 Hook 同一方法。
3. 完全杀掉并重开支付宝，进入蚂蚁森林。
4. 点击右侧叶子按钮；需要调整位置时，直接拖动叶子图标。静置约 2 秒后叶子会自动贴边缩小；左侧向右滑、右侧向左滑可再次展开。
5. 在收取记录面板中按需打开“自动收取”、“收取自己能量”和“自动能量雨”。“收取自己能量”仅在自动收取已开启时生效；能量雨保持独立。面板中的“复制日志”仅导出正式收取记录。
6. “后台循环”可单独开关，点击分钟按钮可设置 1～60 分钟间隔；在蚂蚁森林首页前台时，首次开启自动收取且后台循环已开启会立即执行一次。
7. 点击右上角齿轮进入“功能设置”：可管理多个每日固定收取时刻（点选修改、左滑删除）、“步数模拟”、“好友浇水设置”、“神奇海洋（自动任务）”、“领奖励 & 森林寻宝”、“AI摸鱼”、“芭芭农场”、“蚂蚁庄园”、“新版保护地（大富翁）”、“赚能量（打地鼠玩法）”和“自动复活好友过期能量”独立开关。好友浇水支持手动执行、定时执行，以及“打开蚂蚁森林自动浇水”独立开关。
8. 如需收取能量雨，进入能量雨页面并手动点击“立即开启”；开始后无需再手动点击雨滴。
9. 如需使用赚能量，手动进入并开启活动；活动开始后无需手动点击好友头像，插件会自动处理当前局。该玩法每日机会由支付宝规则控制。
   如出现没有自动收集能量雨滴，立即退出能量雨界面，保留能量雨次数，不妨碍下次使用。
   若点「能量雨」入口后页面一直停留在 loading，见 [ENERGY-RAIN-FIX.md](ENERGY-RAIN-FIX.md)（原因、改动点、设备验证方法与防覆盖机制）。
   
设备控制台出现下列日志，表示注入入口已安装：

```text
[AntForestPort] installed: view=1 appearance=1 response=1
```

## 内置后台保活（v3.5.8）

从 v3.5.8 起，`alipayHelp` 自带保活模块（`antforest/BackgroundKeepAlive.m`），**不再需要注入 ImmortalizerJailed**。v3.5.8 针对 iOS 17 上「无声音频被系统判定为无效媒体会话」的问题，改为**定位 + 低幅白噪声双保险**：两者都声明时同时开启；定位被拒/不可用且 `audio` 可用时回退低幅白噪声；两者都不可用时只剩约 20 分钟的后台任务续期，日志会明确写出，不假装能永久保活。

> ⚠️ 如果你曾同时注入 ImmortalizerJailed：请先在 TrollFools 中移除它，再只保留 `alipayHelp`。ImmortalizerJailed 会丢弃 `FBSWorkspaceScenesClient` 的 scene 更新和 completion，在支付宝 12.12.38 / iOS 17 上可能导致整机（连同状态栏）卡住约一分钟；本模块不 Hook 场景、不伪造 `applicationState`、不创建浮窗，因此不会复现该问题。

### 保活原理

1. 进程启动时读取支付宝自己的 `Info.plist` 中的 `UIBackgroundModes`，分别判断是否声明了 `location` 与 `audio`（最终以 `保活 · 初始化...` 日志为准）。
2. **定位 + 低幅噪声双保险**：如果声明了 `location`，进入后台前用 `CLLocationManager`（3km 精度 / 20m 过滤）持续定位；iOS 17 额外持有 `CLBackgroundActivitySession`，尝试让“使用期间”授权也能在后台继续活动。状态栏会出现定位指示，回到前台立即停止。定位启动成功后，如果同时声明了 `audio`，再叠加低幅白噪声，避免定位会话被系统收紧时彻底失去保活。若心跳在后台停止，可把定位权限改为“始终允许”再试（代码会改走 `allowsBackgroundLocationUpdates` 路径，无需重新注入）。
3. **回退低幅白噪声**：定位不可用或被拒绝时，如果声明了 `audio`，循环播放运行时生成的 `keepalive-noise.caf`（8kHz、±40/32768 ≈ -58dB、音量 0.02）。它不是数字静音，避免 iOS 14+ 把全 0 音频当成无效媒体会话。
4. **最后兜底**：两者都不可用时，退化为有限次 `beginBackgroundTask` 续期（约 20 分钟），并在日志中明确提示，不假装能永久保活。
5. 跟随收取面板的“后台循环 + 自动收取”双开关：任一关闭会立即停止定位/音频/后台任务。

### 使用步骤

1. 使用 TrollFools **只注入** `alipayHelp-3.5.9.dylib`（不要同时注入 ImmortalizerJailed）。
2. 完全杀掉并重开支付宝，进入蚂蚁森林首页。
3. 在收取记录面板开启“自动收取”和“后台循环”。如果是升级后第一次使用，请把“后台循环”**关一次再开一次**，以触发定位权限申请。
4. 系统弹出定位权限时选择“使用期间允许”；如果不想看到定位指示，也可以拒绝——`audio` 可用时会自动回退低幅白噪声，否则日志会明确提示只能短时保活。
5. 退到桌面即可，不要从多任务界面划掉支付宝。

### 如何确认是否生效

- 收取记录面板会出现 `保活 · ...` 日志；第一次切后台后重点看：
  - `保活 · 初始化：... audio 可用=是/否，location 可用=是/否`
  - `保活 · 定位保活已启动...`：定位保活生效（状态栏有定位指示）。
  - `保活 · 低幅噪声已启动（循环、音量 0.02、MixWithOthers）`：音频保活生效；两者都声明时通常两条都会出现。
  - `保活 · 心跳 #1 ... #12`：每 30 秒一条；如果心跳在中途停止，说明进程被系统挂起。先把定位权限改为“始终允许”再试；仍然停止，请把最后一条心跳和 `保活 · 心跳结束` 一起反馈。
- 也可查看文件日志：`Library/Caches/alipayhelp/keepalive.log`（通过 Filza 或“复制日志”导出）。
- 如果两种后台模式都没有声明，请在 Issue 中附上 `保活 · 初始化` 那行日志；这属于支付宝自身 `Info.plist` 的限制，TrollFools 注入 dylib 无法修改它。

注意：

- 定位保活会显示系统定位指示并增加少量耗电；它通常比无声音频可靠，但不需要精确坐标，精度已降到 3km。
- 退到桌面后，支付宝的 H5/WebView 仍可能被系统暂停网络回包，因此不能承诺每次后台都实际收取；回到森林首页时会立即补跑一次。
- 后台循环默认间隔为 5 分钟，可调整为 1～60 分钟。
- 能量雨依赖可见的 WebGL 页面和触摸事件，仍需在前台进入能量雨并点击“立即开启”。

## 当前兼容范围

发布产物均为 `arm64 + arm64e` 通用 dylib：

| 项目 | 当前状态 |
| --- | --- |
| CPU 架构 | A11 及以下使用 `arm64`；A12 及以上使用 `arm64e` |
| iOS | 标准包支持 iOS 15 及以上；iOS 14 继续使用独立 `alipayHelp-3.5.9-iOS14.dylib` |
| 屏幕尺寸 | 使用 Auto Layout；标准版、Plus、Pro、Pro Max 均应自适应 |
| 非越狱 | 需要巨魔商店 TrollStore 与巨魔注入器 TrollFools 都支持目标系统 |
| 越狱 | 可手动注入 dylib；暂未提供 rootful/rootless `.deb` 包 |

“支持巨魔商店 TrollStore”并不等于必然兼容：巨魔注入器 TrollFools 的注入能力、支付宝版本、私有类和响应字段也必须匹配。

典型设备：iPhone X、iPhone 8/8 Plus、iPhone 7 等为 `arm64`；iPhone XS/XR、iPhone 11 至 iPhone 16 系列为 `arm64e`。

## 已验证环境

以下是探针及正式移植版的真机验证结果：

| 项目 | 结果 |
| --- | --- |
| 设备 | iPhone 14 Pro（A16，`arm64e`） |
| 系统 | iOS 16.2 |
| 安装环境 | 非越狱：巨魔商店 TrollStore + 巨魔注入器 TrollFools |
| 支付宝 | 12.12.6、12.12.8、12.12.10、12.12.12 |
| 探针结果 | `H5WebViewController` 与 `PSDJsBridge` / `RVKJsBridge` Hook 成功 |
| 森林首页 | 新版顶层 `bubbles`、`userBaseInfo` 已确认 |
| 好友气泡 | `id`、`userId`、`collectStatus`、`overTime` 等字段已确认 |
| 好友排行榜 | `friendRanking`、`myself`、`totalDatas` 已确认 |
| 自动能量雨 | 已确认能识别下降中的能量并自动收取 |
| 自动赚能量（打地鼠玩法） | 已验证自动点击与正常结算；仅活动专用页面生效 |
| iOS 15.7 验证 | iPhone 13 Pro Max、支付宝 12.12.10；叶子面板可打开，自动收取的排行与好友状态查询正常 |
| iOS 15.0.1 验证 | iPhone X（A11，`arm64`）；通用 dylib 可通过 TrollFools 注入并正常使用 |
| iOS 14.2.1 验证 | iPhone 12 Pro Max（A14，`arm64e`）、支付宝 12.12.10；iOS 14 独立包注入及功能正常 |
| 内置后台保活 | v3.5.8 起定位 + 低幅白噪声双保险（iOS 17 `CLBackgroundActivitySession` + `CLLocationManager`），定位不可用时回退低幅白噪声，最后才是约 20 分钟的后台任务续期；带 30 秒心跳日志。代码已接入，但需在 macOS 上重新构建后真机验证；iOS 17.0 / 支付宝 12.12.38 尚待反馈 |
| 巨魔真后台（旧方案） | 旧版配合 ImmortalizerJailed 可在 iOS 16.2 维持定时器，但会丢 scene 回调，支付宝 12.12.38 / iOS 17 上已出现整机卡死；v3.5.2 起不再推荐 |

## 构建

需要完整 Xcode：

```sh
DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer make
```

本地构建产物为 `build/alipayHelp-3.5.9.dylib`（iOS 15+）与 `build/alipayHelp-3.5.9-iOS14.dylib`（iOS 14）；TrollFools 注入的是这两个新产物，不是旧的 `AntForestPort-v3.2.8.dylib`。

GitHub Release 的通用 dylib 按 `alipayHelp-3.5.9.dylib` 命名。

## 开发分支约定

- `main`：正式主干分支与发布线（当前为 v3.2.8 正式版）。
- `release/v2.8.3-1`：上一正式维护线。
- `release/v2.8.3-1-ios14`：iOS 14 独立兼容构建，单独发布，不影响 iOS 15+ 正式包。
- `feature/earn-energy-probe`：保留“赚能量”玩法的实验与诊断记录；已验证的自动点击逻辑已合入正式开发线。
- 后续每项新功能或缺陷修复均从独立 `feature/...` 或 `fix/...` 分支开发；真机验证后再合入新的 `release/...` 分支，避免实验代码影响稳定版。

## 反馈

- TG 讨论群：[iOS_AntFore](https://t.me/iOS_AntFore)，用于日常交流、使用讨论和问题收集。
- TG 频道：[AntFore](https://t.me/AntFore)，用于发布版本与项目动态。
- GitHub [Issues](../../issues) 用于提交可复现的问题、兼容性反馈和设备日志，便于持续跟踪处理。

### 获取 `[AntForestPort]` 设备控制台日志

1. 用数据线连接 iPhone，解锁设备并在 iPhone 上选择“信任此电脑”。
2. 在 Mac 打开“控制台”App，左侧选择该 iPhone，点击“开始流式传输”。
3. 在搜索框输入 `AntForestPort`。
4. 完全杀掉并重开支付宝，进入蚂蚁森林，并按需要点击右侧叶子按钮或开启自动收取。
5. 复制出现的 `[AntForestPort]` 行并附到 Issue。

也可在 Xcode 中打开 `Window → Devices and Simulators → 你的 iPhone → Open Console`，再搜索 `AntForestPort`。

正常注入时会看到：

```text
[AntForestPort] installed: view=1 appearance=1 response=1
```

请同时附上从启动支付宝到复现问题前后的相关行；不要提交账号、手机号、用户 ID 或能量球 ID 等敏感内容。

Issue 请附上：

- 设备型号与 CPU 架构
- iOS、支付宝、巨魔商店 TrollStore 与巨魔注入器 TrollFools 版本
- 注入方式
- `[AntForestPort]` 相关设备控制台日志
- 是否出现浮窗、是否闪退、是否能打开日志面板

### 3.6.5：抽抽乐机会任务的第二条申报通道

- 「去芭芭农场逛一逛」这类只有 izKey、没有 	askId 的任务，之前用空 	askType 发 inishTask，只能拿到「任务不存在」。现在分两条通道：有 	askId 先 com.alipay.antiep.finishTask，被拒再按上游 TaskAlternative.request 的形态发 com.alipay.antfarm.doFarmTask（{bizKey, requestType:RPC, sceneCode:ANTFARM, source:H5, taskSceneCode, version}）。
- 「消耗饲料换机会」这类 	askId 含 EXCHANGE/FKDWChuodong/GYG2 的任务，按 ightsTimesLimit - rightsTimes 连发 doFarmTask（1 秒间隔），再领奖。
- 领奖 eceiveFarmTaskAward 改走静默发送，限流「服务器正在开小差」按 3s / 6s 重试两次，不再每试一次打一条红叉。
- 两场（每日装扮 / 金豆 IP）重复出现的同一条任务，一轮只处理一次；服务端明确判「任务不存在 / 不支持 rpc / 未开启」的，记当日跳过，下一轮不再空转（但一旦变成 FINISHED 仍会领奖）。
### 3.6.6：修 3.6.5 的编译错误（dispatch_after 收尾写成 ];）

- 3.6.5 的 sendDoFarmTaskTimes: 里 dispatch_after(...) 的 block 尾部误写成 }];，clang 报 AFManorModule.m:738:10: error: expected ')'，并级联出文件尾 1712:5: error: expected ']'。
- 已改为 });，并把 	imes - 1 用括号包住（[obj msg:a - 1 b:c] 里的 - 会被当成二元消息选择器）。
### 3.6.7：定时任务可诊断（调度心跳 / 上次触发）

- checkScheduledCollect 每 5 分钟写一次心跳（AFSchedBeatSec/AFSchedBeatHM），到点触发时写 AFSchedLastFire 并记「定时任务 · 触发 07:00（自动收取=1，森林桥接=0，海洋桥接=0）」。
- 回到前台时补一行「定时任务 · 调度心跳 @HH:mm / 上次触发 …」，用来区分「进程整夜没活」与「活着但森林页 bridge 没绑定」。