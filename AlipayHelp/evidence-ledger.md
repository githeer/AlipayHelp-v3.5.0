# Evidence Ledger / 证据台账

格式：Evidence → Finding → Spec → Check 全链回链；无 Evidence 的结论不得交付。

---

## E-001 — 目标文件格式
- source_type: 静态文件（只读字节）
- tool: `tools/macho_forensics.py`
- locator: `AntForestPort-v3.3.28-ci.dylib` 偏移 0 / 8 / 16384 / 1507328
- raw: fat32 magic `0xCAFEBABE`, nfat_arch=2; arch0 cputype=0x0100000C subtype=0x0 offset=16384 size=1487664; arch1 cputype=0x0100000C subtype=0x80000002 offset=1507328 size=1504056 (arm64e); 两个 slice 均 MH_DYLIB(filetype=6), cryptid=0
- confidence: high
- coverage: 文件级
- limitations: 无法验证运行期行为
- 产物: `capture/macho-v3.3.28-ci.json`
- → F-001, F-002

## E-002 — Objective-C 类清单
- source_type: `__objc_classname` section + 符号表
- tool: `tools/macho_forensics.py`, `tools/gen_evidence.py`
- locator: arm64 slice `__objc_classlist`=17, `__objc_catlist`=1, `__objc_protolist`=6
- raw: 业务类 18 个（含分类 `UIView(Toast)`）。关键类 `AntForestManager`(332 方法), `AntForestExtModules`(29), `AntForestGoddessPanel`(28), `AntForestHomePanel`(24), `AFStepSimulator`(26), `AntForestTaskListPanel`, `AntForestSettingsPanel`, `AntForestWaterPanel` 等
- confidence: high
- coverage: 全部类
- limitations: 类的属性类型/ivar 布局未逐项解析
- 产物: `capture/evidence-report.md`, `capture/source-diff.json`
- → F-003, F-004

## E-003 — 方法选择器
- source_type: `__objc_methname` + N_SECT 符号
- raw: 1411 个方法名字符串；符号表恢复 689 个 `-[Class selector]` 完整签名 + 1658 个 C 函数符号
- confidence: high
- 产物: `capture/evidence-report.md`
- → F-004, F-005

## E-004 — 字符串常量（设置键与默认值）
- source_type: `__cstring` section
- raw: 1440 个字符串。设置键 `enableAutoCollect`, `enableSelfCollect`, `enableAutoRevive`, `enableAutoRain`, `enableAutoEarn`, `enableCleanOcean`, `enableAutoOceanTasks`, `enableAutoRewardTasks`, `enableAutoFarmTasks`, `enableAutoPatrolNew`, `enableAutoAIFish`, `enableAutoManor`, `enableBackgroundLoop`, `enableScheduledCollect`, `enableWaterOnLaunch`, `enableAutoWater`, `enableModuleReading/Sesame/Antstall/Dodo/Neverland/Sports/Goldenbean/Loanpromo`。默认值 `10g/18g/33g/66g`, `07:00`, `HH:mm`。日志路径 `/var/mobile/Documents/AntForestPort/afp_log_latest.txt`
- confidence: high
- limitations: 字符串存在不等于对应功能启用，绑定关系需符号级证据
- 产物: `capture/evidence-report.md`
- → F-006, F-007

## E-005 — RPC 端点字符串
- source_type: `__cstring`
- raw: `antfarm.cook/collectDailyFoodMaterial/useFarmFood`, `ecolife.rpc.h5.tick/queryHomePage`, `mcaplatformunit GreenFinanceTickService.submitTick/batchSelfCollect`, `zcustprod GrowthTaskRpcManager.pushDailyTask`, `yebbffweb.needle.yebHome.moneyTree.trigger`, `antfarm.listOrnaments/saveOrnaments`, `antocean.ocean.h5.queryCultivationList/exchangeTree`, `gamecenteruprod completeBrowseTask/batchReceiveTaskPrize`, `sportsplay.biz.rpc.walk.queryPath/joinPath/go`, `antiepdrawprod enterDrawActivity/drawopengreen`
- confidence: high
- 产物: `capture/evidence-report.md`
- → F-008

## E-006 — 与 main 骨架源码的符号 diff（唯一基准；不使用 3.3.1）
- source_type: 源码解析 vs dylib 符号
- tool: `tools/compare_source.py`
- raw: main 骨架 `AntForestTrollFools-main/PortEntry.m` 有 7 个类（IntervalPanel, SchedulePanel, WaterSchedulePanel, WaterPanel, StepSimulatorPanel, SettingsPanel, LogPanel），全部在 dylib 中保留（classes_in_main_not_in_dylib=0）。dylib 新增 11 个类: `AFStepSimulator`, `AntForestExtModules`, `AntForestGoddessPanel`, `AntForestGoddessSettingsPanel`, `AntForestHomePanel`, `AntForestManager`, `AntForestTaskListPanel`, `CSToastManager`, `CSToastStyle`, `Tool`, `UIView(Toast)`。新增 571 个 selector，11 个 main 中的 C 函数未在 dylib 中独立出现 → 推测重构为方法/内联
- confidence: high（类存在性）/ medium（重构方式）
- 产物: `capture/source-diff.json`
- → F-003, F-009

## E-007 — 装载依赖
- source_type: LC_LOAD_DYLIB / LC_ID_DYLIB
- raw: Foundation, UIKit, QuartzCore, CoreGraphics, WebKit, libobjc.A, libSystem, CoreFoundation; install_name=`build/.tmp-arm64.dylib` / `build/.tmp-arm64e.dylib`
- confidence: high
- → F-002

## E-008 — Extension 模块方法
- source_type: 符号表 `-[AntForestExtModules ...]`
- raw: `allModuleIds`, `moduleIdForURL:`, `registerBridge:url:moduleId:`, `unregisterModule:`, `enabledForModule:`, `runModule:`, `runAllRegisteredModules`, `cooldownPassedForModule:now:`, `markRunForModule:now:`, `resetAllCooldowns`, `statusSummary`, `drainLogForModule:bridge:`, `titleForModule:`, `blindTrigger`
- confidence: high
- → F-010

## E-009 — Ghidra 反编译方法体
- source_type: 反编译推断（Ghidra 静态反编译，未运行目标）
- tool: Ghidra 12.2 headless + JDK 25，`tools/ghidra_scripts/ExportByAddress.java`
- locator: `capture/slice-arm64.dylib` 按 `capture/decompile-targets.json` 的 2368 个符号地址
- raw: 2368 目标 → 1888 成功（其中 ObjC 方法 696/699 成功），落盘 692 个 ObjC 方法伪代码 + 1543 个 C 函数伪代码。`AntForestManager` 329 方法、`AntForestExtModules` 29、`AntForestGoddessPanel` 28、`AFStepSimulator` 26 等。样例 `close.c` 完整还原导航栈判断逻辑（pop vs dismiss）
- confidence: high（方法存在与归属）/ medium（伪代码逻辑，需核对汇编）
- limitations: C 伪代码非原始 ObjC；参数/返回类型为推测；480 个桩/跳板未产出
- 产物: `capture/decompiled-arm64/`（含 index-by-address.json 与 README.md）
- → F-011

## 台账索引
| ID | claim 摘要 | Finding | Spec | Check | 置信度 |
|---|---|---|---|---|---|
| E-001 | fat 通用库/未加密 | F-001,F-002 | S-001 | C-001 | high |
| E-002 | 18 个 ObjC 类 | F-003,F-004 | S-002 | C-002 | high |
| E-003 | 689 方法+1658 函数 | F-004,F-005 | S-002 | C-002 | high |
| E-004 | 设置键与默认值 | F-006,F-007 | S-003 | C-003 | high |
| E-005 | RPC 端点 | F-008 | S-004 | C-003 | high |
| E-006 | 与 main 骨架差异 | F-003,F-009 | S-005 | C-004 | high/medium |
| E-007 | 系统依赖 | F-002 | S-001 | C-001 | high |
| E-008 | 扩展模块系统 | F-010 | S-006 | C-002 | high |
| E-009 | Ghidra 方法体反编译 | F-011 | S-008 | C-005 | high/medium |
