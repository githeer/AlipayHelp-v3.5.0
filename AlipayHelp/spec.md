# Spec / 实现规格（白话版）

骨架来源：`AntForestTrollFools-main`（用户指定，不使用 3.3.1）。
还原产物定位：可编译的 Objective-C 源码骨架 + 从 dylib 证据恢复的类/方法/常量/字符串，不是逐字节还原原始实现。

### S-001：通用二进制与装载形态
- 行为: 编译产物为 arm64 + arm64e 通用 dylib（MH_DYLIB），只链接系统框架，不链接第三方 Hook 框架；未加密。
- 来源: F-001（E-001）, F-002（E-007）
- 必须一致: 架构、filetype、依赖框架集合。
- 边界: iOS 14 需单独兼容包（main 骨架已有先例）；无 code signature 是 TrollFools 注入场景的正常形态。
- 证据缺口: CI 构建参数无法从产物确定。

### S-002：类与方法结构
- 行为: 保留 main 骨架 7 个类，新增 11 个类；以 `AntForestManager` 为业务逻辑中心，以 `AntForestExtModules` 为模块注册中心，以 `AFStepSimulator` 为步数模拟中心。
- 来源: F-003（E-002/E-006）, F-004（E-003）
- 必须一致: 18 个类名、689 个方法签名、1411 个方法名字符串。
- 边界: 方法体未从静态证据恢复，rebuild 中以带 TODO 的可编译骨架实现，不伪造行为。
- 证据缺口: 参数类型、返回值、ivar 类型需动态或反汇编补证。

### S-003：设置开关体系
- 行为: 用字符串键持久化开关；基础开关（自动收取/自己收取/能量雨/后台循环/定时收取/打开浇水/自动浇水）保持 main 骨架语义；扩展开关控制新增自动化模块。
- 来源: F-006（E-004）
- 必须一致: 键名逐字一致：`enableAutoCollect`, `enableSelfCollect`, `enableAutoRevive`, `enableAutoRain`, `enableAutoEarn`, `enableCleanOcean`, `enableAutoOceanTasks`, `enableAutoRewardTasks`, `enableAutoFarmTasks`, `enableAutoPatrolNew`, `enableAutoAIFish`, `enableAutoManor`, `enableBackgroundLoop`, `enableScheduledCollect`, `enableWaterOnLaunch`, `enableAutoWater`, `enableModuleReading/Sesame/Antstall/Dodo/Neverland/Sports/Goldenbean/Loanpromo`。
- 边界: 默认值除 `10g/18g/33g/66g`, `07:00`, `HH:mm` 外无静态证据。
- 证据缺口: 存储位置（NSUserDefaults 或 plist）未确定。

### S-004：RPC 与自动化任务
- 行为: 按页面 URL/场景识别模块，组装 RPC 调用，处理回包，触发后续任务。
- 来源: F-008（E-005）
- 必须一致: 端点字符串逐字一致（见 E-005）。
- 边界: 不得在还原代码中硬编码任何账号、登录态或他人私有数据。
- 证据缺口: 参数组装、回包分支、失败重试策略未恢复。

### S-005：骨架迁移规则
- 行为: main 骨架的 7 个类与其方法保留；原 C 静态函数按证据强度决定是否迁移为类方法——有同名/近义方法的迁移，无证据的保留为 C 函数并标注。
- 来源: F-009（E-006）
- 必须一致: main 骨架类 0 删除。
- 边界: 不复制 3.3.1 的任何代码（用户明确要求）。
- 证据缺口: 函数→方法的映射为推测，标注为不确定。

### S-006：扩展模块框架
- 行为: 按 URL 识别模块 ID（moduleIdForURL:），注册/注销 bridge，按开关（enabledForModule:）与冷却时间（cooldownPassedForModule:now:）调度模块（runModule:），统一汇总状态（statusSummary）与日志（drainLogForModule:bridge:）。
- 来源: F-010（E-008）, F-006（E-004）
- 必须一致: 方法签名与 8 个 enableModule* 键。
- 边界: 各模块内部脚本无证据，rebuild 中以占位实现 + TODO 标注。
- 证据缺口: 模块执行顺序、冷却时长、blindTrigger 语义未确定。

### S-007：日志与面板
- 行为: 日志写入 `/var/mobile/Documents/AntForestPort/afp_log_latest.txt`；面板提供收取记录、功能设置、定时/浇水配置、 Goddess（寻宝）记录与设置。
- 来源: F-007（E-004）, F-005（E-002/E-003）
- 必须一致: 日志路径、面板类名与方法签名。
- 边界: 不复制原版 UI 文案、图标、颜色与布局；rebuild 使用自绘的等价结构。
- 证据缺口: UI 精确样式未还原。

### S-008：方法体反编译产物
- 行为: 对 arm64 slice 的 2368 个符号地址逐个用 Ghidra 反编译，产出按类/方法组织的 C 伪代码文件。
- 来源: F-011（E-009）
- 必须一致: ObjC 方法按 `objc-methods/<类名>/<方法名>.c` 组织，类名/方法名取自符号表原文；附 `index-by-address.json` 与统计。
- 边界: C 伪代码非原始 ObjC，参数/返回类型为推测；480 个桩/跳板未产出；需在 `README.md` 明确证据边界。
- 证据缺口: 方法体语义正确性需人工核对汇编；动态行为未验证。

约束: 不复制目标项目代码、文案、样式、图片、图标、字体；只写行为与结构。保留 MIT 声明。
