# 剩余行为翻译队列

共 **68** 个方法仍是结构占位（可编译但行为为空）。

> 本队列由 `tools/build_translation_queue.py` 从 **Makefile 实际编译的 .m 文件** 扫描生成，
> 不再使用过时的 `ManagerRestored/recovery-report.json`。合并时骨架的真实实现会覆盖结构占位，
> 因此有 **155** 个旧队列中的 L2/L3 项已由骨架覆盖、不再入队（详见 JSON 的 `covered_by_skeleton`）。

| 规模 | 数量 |
|---|---:|
| <=20 lines | 0 |
| 21-80 | 40 |
| 81-200 | 18 |
| >200 | 10 |

## 已完成批次

- 第 1 批：Manager 15 个 `property(copy)` setter → 真实 ivar 赋值（`[a0 copy]`）。
- 第 2 批：ExtModules 的 `init` / `shared` / `allModuleIds` / `blindTrigger` / `setBlindTrigger:`，
  `GoddessSettingsPanel.goddessClose`、`TaskListPanel.close` → 逐句翻译；
  补 `AntForestExtModules.h` 的 `BOOL _blindTrigger` (+0x8)；删除误生成的 `- (id)sharedLock` 占位。
- 第 3 批（修正队列后的 10 个 ≤20 行短方法）：Goddess/Home 面板 `closeSelf`、`openSettings`、
  `openTaskList`，四个 tableView 的 `numberOfSections` / `numberOfRows`，`ExtModules.resetAllCooldowns`
  → 逐句翻译；补跨类 `#import`，`AntForestSettingsPanel` 用 `NSClassFromString` 解析（实现在 PortEntryV3328Merged.m）。
- 修正 `translate_short_methods.py` 的删除项重放逻辑，`--all` 现在可幂等重放全部 3 批。
- 翻译内容集中在 `tools/translate_short_methods.py`，可用 `--all` 重放，生成器重跑不会丢失。

## 队列口径（2026-12-02 修正）

- 只把「行首 `// TODO:` 标记」的方法视为结构占位；骨架里 `@"TODO"` 状态字符串和
  `// 3. 严禁将 TODO ...` 之类说明性注释不再误收（此前 3 个已实现方法被误入队）。
- 证据路径同时支持 `evidence:` 与 `完整伪代码见:`（含 Windows 反斜杠），伪码行数按真实文件统计；
  此前 13 个 Manager L3 方法（80–308 行伪码）被误算成 3–7 行，现归入相应规模档。

## 翻译原则

1. 打开 `evidence` 指向的 `.c` 伪代码，对照 `references/Sesame-GR/` 的 Java 实现确认 RPC/模块语义。
2. 把 `objc_stub::foo(...)` / `Class::foo(...)` 还原为 `[obj foo:...]`；`param_1`→`self`、`param_2`→`_cmd`、其余为实参。
3. 保持方法签名与 `target` 文件一致；替换掉 `// TODO` 与 `return nil;` 占位。
4. 每批 ≤10 个方法，改完推送让 GitHub Actions 编译验证（`macos-latest` + 7897 代理）。

## 队列（全部 68 条）

| # | 类 | 方法 | 地址 | 伪码行数 | 证据路径 |
|---:|---|---|---|---:|---|
| 1 | `AntForestExtModules` | `-todayKey` | 0xd85e4 | 21 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/todayKey.c` |
| 2 | `AntForestManager` | `-queryVitalityTaskListThrottled` | - | 21 | `capture/decompiled-arm64/objc-methods/AntForestManager/queryVitalityTaskListThrottled.c` |
| 3 | `AntForestExtModules` | `-resetCooldownForModule:` | 0xd8c64 | 23 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/resetCooldownForModule_.c` |
| 4 | `AntForestExtModules` | `-unregisterModule:` | 0xd7fec | 23 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/unregisterModule_.c` |
| 5 | `AntForestGoddessSettingsPanel` | `-tableView:titleForHeaderInSection:` | 0x2e8dc | 23 | `capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/tableView_titleForHeaderInSection_.c` |
| 6 | `AntForestGoddessSettingsPanel` | `-tableView:numberOfRowsInSection:` | 0x2e9a8 | 25 | `capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/tableView_numberOfRowsInSection_.c` |
| 7 | `AntForestHomePanel` | `-copyLogs` | 0x27d80 | 25 | `capture/decompiled-arm64/objc-methods/AntForestHomePanel/copyLogs.c` |
| 8 | `AntForestManager` | `-getNumberRandom:` | - | 25 | `capture/decompiled-arm64/objc-methods/AntForestManager/getNumberRandom_.c` |
| 9 | `AntForestManager` | `-dumpLogToFixedPath` | - | 26 | `capture/decompiled-arm64/objc-methods/AntForestManager/dumpLogToFixedPath.c` |
| 10 | `AntForestHomePanel` | `-statCaptionLabel:` | 0x274b8 | 27 | `capture/decompiled-arm64/objc-methods/AntForestHomePanel/statCaptionLabel_.c` |
| 11 | `AntForestHomePanel` | `-statValueLabel` | 0x273bc | 27 | `capture/decompiled-arm64/objc-methods/AntForestHomePanel/statValueLabel.c` |
| 12 | `AntForestManager` | `-doAwardCenter` | - | 27 | `capture/decompiled-arm64/objc-methods/AntForestManager/doAwardCenter.c` |
| 13 | `AntForestManager` | `-doTreasureBox` | - | 27 | `capture/decompiled-arm64/objc-methods/AntForestManager/doTreasureBox.c` |
| 14 | `AntForestTaskListPanel` | `-badgeTextForLevel:` | 0x14374 | 27 | `capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/badgeTextForLevel_.c` |
| 15 | `AntForestGoddessPanel` | `-tapLogButton:` | 0x2d45c | 30 | `capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/tapLogButton_.c` |
| 16 | `AntForestTaskListPanel` | `-tableView:numberOfRowsInSection:` | 0x14080 | 35 | `capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/tableView_numberOfRowsInSection_.c` |
| 17 | `AntForestExtModules` | `+titleForModule:` | 0xd767c | 36 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/titleForModule_.c` |
| 18 | `AntForestManager` | `-sharedInstance` | - | 36 | `capture/decompiled-arm64/objc-methods/AntForestManager/sharedInstance.c` |
| 19 | `AntForestHomePanel` | `-toggleSwitch:` | 0x279a4 | 37 | `capture/decompiled-arm64/objc-methods/AntForestHomePanel/toggleSwitch_.c` |
| 20 | `AntForestTaskListPanel` | `-badgeColorForLevel:` | 0x141f4 | 37 | `capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/badgeColorForLevel_.c` |
| 21 | `AntForestGoddessSettingsPanel` | `-toggleSwitch:` | 0x2f3ec | 39 | `capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/toggleSwitch_.c` |
| 22 | `AntForestManager` | `-noteRpcSent` | - | 39 | `capture/decompiled-arm64/objc-methods/AntForestManager/noteRpcSent.c` |
| 23 | `AntForestGoddessSettingsPanel` | `-tableView:didSelectRowAtIndexPath:` | 0x2f1f0 | 41 | `capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/tableView_didSelectRowAtIndexPath_.c` |
| 24 | `AntForestExtModules` | `-registerBridge:url:moduleId:` | 0xd7db0 | 43 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/registerBridge_url_moduleId_.c` |
| 25 | `AntForestTaskListPanel` | `-tableView:titleForHeaderInSection:` | 0x13e80 | 45 | `capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/tableView_titleForHeaderInSection_.c` |
| 26 | `AntForestExtModules` | `-hasBridgeForModule:` | 0xd80bc | 49 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/hasBridgeForModule_.c` |
| 27 | `AntForestExtModules` | `-cooldownPassedForModule:now:` | 0xd8694 | 50 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/cooldownPassedForModule_now_.c` |
| 28 | `AntForestGoddessPanel` | `-confirmClearLogs` | 0x2b2cc | 50 | `capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/confirmClearLogs.c` |
| 29 | `AntForestGoddessSettingsPanel` | `-viewDidLoad` | 0x2e560 | 53 | `capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/viewDidLoad.c` |
| 30 | `AntForestManager` | `-selectOrchardSeed:` | - | 56 | `capture/decompiled-arm64/objc-methods/AntForestManager/selectOrchardSeed_.c` |
| 31 | `AntForestManager` | `-renewBackgroundTaskIfNeeded` | - | 59 | `capture/decompiled-arm64/objc-methods/AntForestManager/renewBackgroundTaskIfNeeded.c` |
| 32 | `AntForestManager` | `-afpOrchardTaobaoData:` | - | 60 | `capture/decompiled-arm64/objc-methods/AntForestManager/afpOrchardTaobaoData_.c` |
| 33 | `AntForestHomePanel` | `-refreshData` | 0x27654 | 62 | `capture/decompiled-arm64/objc-methods/AntForestHomePanel/refreshData.c` |
| 34 | `AntForestManager` | `-doOrchardChangeSeed` | - | 63 | `capture/decompiled-arm64/objc-methods/AntForestManager/doOrchardChangeSeed.c` |
| 35 | `AntForestManager` | `-isManorURL:` | - | 63 | `capture/decompiled-arm64/objc-methods/AntForestManager/isManorURL_.c` |
| 36 | `AntForestExtModules` | `-runAllRegisteredModules` | 0xdab0c | 65 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/runAllRegisteredModules.c` |
| 37 | `AntForestManager` | `-spreadOrchardManureIfPossible` | - | 65 | `capture/decompiled-arm64/objc-methods/AntForestManager/spreadOrchardManureIfPossible.c` |
| 38 | `AntForestHomePanel` | `-tableView:cellForRowAtIndexPath:` | 0x27efc | 66 | `capture/decompiled-arm64/objc-methods/AntForestHomePanel/tableView_cellForRowAtIndexPath_.c` |
| 39 | `AntForestExtModules` | `-markRunForModule:now:` | 0xd8944 | 67 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/markRunForModule_now_.c` |
| 40 | `AntForestExtModules` | `-statusSummary` | 0xdad2c | 67 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/statusSummary.c` |
| 41 | `AntForestExtModules` | `-enabledForModule:` | 0xd8338 | 82 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/enabledForModule_.c` |
| 42 | `AntForestTaskListPanel` | `-toggleTask:` | 0x14e14 | 82 | `capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/toggleTask_.c` |
| 43 | `AntForestExtModules` | `-drainLogForModule:bridge:` | 0xda418 | 84 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/drainLogForModule_bridge_.c` |
| 44 | `AntForestTaskListPanel` | `-viewDidLoad` | 0x139bc | 84 | `capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/viewDidLoad.c` |
| 45 | `AntForestManager` | `-afpDescribeProbe:` | - | 90 | `capture/decompiled-arm64/objc-methods/AntForestManager/afpDescribeProbe_.c` |
| 46 | `AntForestGoddessPanel` | `-viewDidLayoutSubviews` | 0x2af54 | 102 | `capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/viewDidLayoutSubviews.c` |
| 47 | `AntForestGoddessSettingsPanel` | `-tableView:cellForRowAtIndexPath:` | 0x2ea90 | 117 | `capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/tableView_cellForRowAtIndexPath_.c` |
| 48 | `AntForestManager` | `-afpPickWuaFromProbe:` | - | 118 | `capture/decompiled-arm64/objc-methods/AntForestManager/afpPickWuaFromProbe_.c` |
| 49 | `AntForestManager` | `-handleOrchardManureSpreadResponse:` | - | 128 | `capture/decompiled-arm64/objc-methods/AntForestManager/handleOrchardManureSpreadResponse_.c` |
| 50 | `AntForestManager` | `-extractNameFromDictionary:` | - | 140 | `capture/decompiled-arm64/objc-methods/AntForestManager/extractNameFromDictionary_.c` |
| 51 | `AntForestExtModules` | `-runModule:` | 0xd8db4 | 147 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/runModule_.c` |
| 52 | `AntForestManager` | `-extractUserIdFromDictionary:` | - | 149 | `capture/decompiled-arm64/objc-methods/AntForestManager/extractUserIdFromDictionary_.c` |
| 53 | `AntForestManager` | `-runOrchardDailyExtras` | - | 158 | `capture/decompiled-arm64/objc-methods/AntForestManager/runOrchardDailyExtras.c` |
| 54 | `AntForestManager` | `-afpFindValueForKey:inObject:depth:` | - | 161 | `capture/decompiled-arm64/objc-methods/AntForestManager/afpFindValueForKey_inObject_depth_.c` |
| 55 | `AntForestManager` | `-runExtraModuleQueries` | - | 167 | `capture/decompiled-arm64/objc-methods/AntForestManager/runExtraModuleQueries.c` |
| 56 | `AntForestExtModules` | `+moduleIdForURL:` | 0xd7818 | 178 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/moduleIdForURL_.c` |
| 57 | `AntForestTaskListPanel` | `-tableView:cellForRowAtIndexPath:` | 0x14468 | 184 | `capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/tableView_cellForRowAtIndexPath_.c` |
| 58 | `AntForestGoddessPanel` | `-applyButtonHighlight` | 0x2cce8 | 192 | `capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/applyButtonHighlight.c` |
| 59 | `AntForestGoddessPanel` | `-classifyLog:` | 0x2c63c | 204 | `capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/classifyLog_.c` |
| 60 | `AntForestGoddessPanel` | `-tableView:cellForRowAtIndexPath:` | 0x2d678 | 208 | `capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/tableView_cellForRowAtIndexPath_.c` |
| 61 | `AntForestManager` | `-afpProbeWuaFromNativeClasses` | - | 225 | `capture/decompiled-arm64/objc-methods/AntForestManager/afpProbeWuaFromNativeClasses.c` |
| 62 | `AntForestManager` | `-dumpLogSnapshot:` | - | 232 | `capture/decompiled-arm64/objc-methods/AntForestManager/dumpLogSnapshot_.c` |
| 63 | `AntForestManager` | `-learnSceneCodesFromResponse:fallback:` | - | 240 | `capture/decompiled-arm64/objc-methods/AntForestManager/learnSceneCodesFromResponse_fallback_.c` |
| 64 | `AntForestGoddessPanel` | `-refreshData` | 0x2b7a4 | 249 | `capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/refreshData.c` |
| 65 | `AntForestManager` | `-isManorResponse:` | - | 302 | `capture/decompiled-arm64/objc-methods/AntForestManager/isManorResponse_.c` |
| 66 | `AntForestManager` | `-handleOrchardManureIndexResponse:` | - | 316 | `capture/decompiled-arm64/objc-methods/AntForestManager/handleOrchardManureIndexResponse_.c` |
| 67 | `AntForestGoddessPanel` | `-viewDidLoad` | 0x28540 | 694 | `capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/viewDidLoad.c` |
| 68 | `AntForestHomePanel` | `-viewDidLoad` | 0x238b8 | 1051 | `capture/decompiled-arm64/objc-methods/AntForestHomePanel/viewDidLoad.c` |

完整 68 条见 `translation-queue.json`。
