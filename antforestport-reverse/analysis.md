# Analysis / 分析结果

基准骨架：`AntForestTrollFools-main`（用户指定，不使用 3.3.1）。

## 确定（有 high 证据且已复核）

### F-001：目标是未加密的 arm64 + arm64e 通用动态库
- 结论: `AntForestPort-v3.3.28-ci.dylib` 是 fat32 Mach-O，含 arm64 与 arm64e 两个 MH_DYLIB slice，cryptid=0（未加密），无 code signature。
- 置信度: high
- Evidence: E-001, E-007
- 推理: fat header 的 magic/nfat_arch 与两个 slice 的 filetype/cryptid 直接可读。
- 不确定部分: 无。

### F-002：仅依赖系统框架，无第三方 Hook 框架
- 结论: dylib 只链接 Foundation/UIKit/QuartzCore/CoreGraphics/WebKit/libobjc/libSystem/CoreFoundation；未链接 MobileSubstrate/CaptainHook。install_name 为临时构建路径 `build/.tmp-arm64.dylib`，说明是 CI 中间产物。
- 置信度: high
- Evidence: E-007, E-001
- 推理: LC_LOAD_DYLIB 列表完整，无 Substrate/CaptainHook 条目。
- 不确定部分: 无。

### F-003：v3.3.28-ci 相对 main 骨架做了大规模面向对象重构
- 结论: main 骨架的 7 个类全部保留（0 删除），dylib 额外新增 11 个类；其中 `AntForestManager` 单类承载 332 个方法，取代了原骨架中的大量 C 静态函数。
- 置信度: high
- Evidence: E-002, E-006, E-003
- 推理: 类清单与符号表交叉验证，main 中 6 个 C 函数不再独立出现在 dylib 符号表。
- 不确定部分: 具体哪些 C 函数映射到哪个类方法，静态符号无法逐一证明。

### F-004：v3.3.28-ci 恢复了完整的 Objective-C 方法名与 C 函数名
- 结论: 从 `__objc_methname` 与符号表可恢复 689 个 `-[Class selector]` 完整签名、1411 个方法名字符串、1658 个 C 函数符号。这为源码级还原提供直接依据。
- 置信度: high
- Evidence: E-002, E-003
- 推理: 符号表 N_SECT 条目未 strip。
- 不确定部分: 方法参数类型需从 type encoding 推断，本次未逐项解析。

### F-005：新增「女神/寻宝面板」体系
- 结论: 新增 `AntForestGoddessPanel`(28 方法) 与 `AntForestGoddessSettingsPanel`(13 方法)，带独立的日志分类 `classifyLog:`、统计栏 `statLabel`/`listTitleLabel`、设置表 `toggleSwitch:`。
- 置信度: high
- Evidence: E-002, E-003
- 推理: 类名与方法签名直接来自符号表。
- 不确定部分: 面板具体 UI 布局与文案的排版未从二进制还原。

### F-006：设置键体系从单开关扩展为模块化开关
- 结论: 除 main 骨架已有的 `enableAutoCollect/enableSelfCollect/enableAutoRain/enableBackgroundLoop/enableScheduledCollect/enableWaterOnLaunch/enableAutoWater` 外，新增 `enableAutoRevive`, `enableAutoEarn`, `enableCleanOcean`, `enableAutoOceanTasks`, `enableAutoRewardTasks`, `enableAutoFarmTasks`, `enableAutoPatrolNew`, `enableAutoAIFish`, `enableAutoManor`, `enableModuleReading/Sesame/Antstall/Dodo/Neverland/Sports/Goldenbean/Loanpromo`。
- 置信度: high
- Evidence: E-004
- 推理: 设置键以字符串常量形式出现在 `__cstring`。
- 不确定部分: 默认值（除 10g/18g/33g/66g、07:00、HH:mm）未从静态证据确定。

### F-007：日志固定写入指定路径
- 结论: 字符串 `/var/mobile/Documents/AntForestPort/afp_log_latest.txt` 存在，配合 `AntForestManager` 的 `dumpLogSnapshot:`, `dumpLogToFixedPath`, `drainLogForModule:bridge:` 方法，日志落盘行为可确认。
- 置信度: high
- Evidence: E-004, E-003
- 推理: 路径字符串与日志相关符号同时出现。
- 不确定部分: 具体写入时机与格式未验证。

### F-008：新增多场景自动任务与 RPC 端点
- 结论: dylib 包含农业/庄园/海洋/运动/抽奖/任务模块的 RPC 端点字符串，配合 `AntForestManager` 中 `checkAndRunManorAutomations`, `handleOceanTaskListResponse:`, `executeFarmScriptOnWebView:`, `answerManorClassroomQuestion`, `exchangeVitalityTaskAsset:...`, `doOrchardChangeSeed` 等方法，可确认 v3.3.28-ci 集成了大范围自动化任务。
- 置信度: high（存在性）/ medium（调用链）
- Evidence: E-005, E-003
- 推理: RPC 字符串与方法名交叉印证。
- 不确定部分: 参数组装与回包处理逻辑需反汇编才能确定。

### F-009：main 骨架的 C 函数被重构为类方法
- 结论: main 中 `portCallRPC`, `isNoiseProbeLog`, `simulateNativeTapOnView`, `collectAnimalEnergyAtHome`, `installForestHomeCollector`, `reportWaterGiftTapResult` 等函数不再以独立符号出现；dylib 中对应出现 `afpFindValueForKey:inObject:depth:`, `afpProbeWuaFromNativeClasses`, `bridgeProbeHandler` 等 `AntForestManager` 方法。
- 置信度: medium
- Evidence: E-006, E-003
- 推理: 符号消失 + 同类功能的方法出现。
- 不确定部分: 无法静态证明一一对应关系。

### F-010：新增可扩展模块注册中心
- 结论: `AntForestExtModules` 提供 `registerBridge:url:moduleId:`, `unregisterModule:`, `enabledForModule:`, `runModule:`, `runAllRegisteredModules`, `cooldownPassedForModule:now:`, `markRunForModule:now:`, `moduleIdForURL:`, `statusSummary`, `blindTrigger` 等方法，构成按 URL 识别模块、按冷却时间调度、统一状态汇总的框架。
- 置信度: high
- Evidence: E-008, E-004
- 推理: 方法签名与 `enableModule*` 开关键相互印证。
- 不确定部分: 各模块的具体执行脚本内容未从静态证据恢复。

### F-011：绝大多数 ObjC 方法体已通过 Ghidra 反编译恢复为可读 C 伪代码
- 结论: 对 arm64 slice 按符号表 2368 个精确地址反编译，1888 个成功，其中 ObjC 方法 696/699 成功；落盘 692 个 ObjC 方法 + 1543 个 C 函数伪代码。`AntForestManager` 恢复 329 个方法。样例 `AntForestSchedulePanel.close` 的伪代码完整呈现了导航栈判断（count==0 或 1 时 dismiss，否则 pop）的控制流。
- 置信度: high（方法存在与归属）/ medium（伪代码逻辑为 Ghidra 推断，需人工核对汇编）
- Evidence: E-009, E-003
- 推理: 符号地址来自 Python Mach-O 解析（high 证据），Ghidra DecompInterface 产出 C 伪代码并已抽样核对可读性。
- 不确定部分: 参数/返回类型是 Ghidra 推测；480 个目标（多为桩/跳板）未产出；伪代码≠可编译 ObjC 源码。

## 不确定（证据不足）
- 方法体已反编译为 C 伪代码（F-011），但**不是原始 ObjC 源码**：参数类型、ivar 访问、控制流细节为 Ghidra 推测，需人工核对；且 480 个桩函数未产出。
- 11 个新增类的 **property 类型与 ivar 布局** 未解析。
- 自动化任务的**触发条件、参数组装、回包分支**未验证。
- 与支付宝运行时的**动态 Hook 点**未在本次静态分析中枚举。
- 用户 UI 的**精确文案、图标、颜色、布局**未还原（不复制资产原则）。
