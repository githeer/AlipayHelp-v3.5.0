# 剩余行为翻译队列

共 **82** 个方法仍是结构占位（可编译但行为为空）。

> 本队列由 `tools/build_translation_queue.py` 从 **Makefile 实际编译的 .m 文件** 扫描生成，
> 不再使用过时的 `ManagerRestored/recovery-report.json`。合并时骨架的真实实现会覆盖结构占位，
> 因此有 **153** 个旧队列中的 L2/L3 项已由骨架覆盖、不再入队（详见 JSON 的 `covered_by_skeleton`）。

| 规模 | 数量 |
|---|---:|
| <=20 lines | 26 |
| 21-80 | 41 |
| 81-200 | 10 |
| >200 | 5 |

## 已完成（第 1–2 批）

- 第 1 批：Manager 15 个 `property(copy)` setter → 真实 ivar 赋值（`[a0 copy]`）。
- 第 2 批：ExtModules 的 `init` / `shared` / `allModuleIds` / `blindTrigger` / `setBlindTrigger:`，
  `GoddessSettingsPanel.goddessClose`、`TaskListPanel.close` → 逐句翻译；
  补 `AntForestExtModules.h` 的 `BOOL _blindTrigger` (+0x8)；删除误生成的 `- (id)sharedLock` 占位。
- 翻译内容集中在 `tools/translate_short_methods.py`，可用 `--all` 重放，生成器重跑不会丢失。

## 翻译原则

1. 打开 `evidence` 指向的 `.c` 伪代码，对照 `references/Sesame-GR/` 的 Java 实现确认 RPC/模块语义。
2. 把 `objc_stub::foo(...)` / `Class::foo(...)` 还原为 `[obj foo:...]`；`param_1`→`self`、`param_2`→`_cmd`、其余为实参。
3. 保持方法签名与 `target` 文件一致；替换掉 `// TODO` 与 `return nil;` 占位。
4. 每批 ≤10 个方法，改完推送让 GitHub Actions 编译验证（`macos-latest` + 7897 代理）。

## 队列（前 80 条）

| # | 类 | 方法 | 地址 | 伪码行数 | 证据路径 |
|---:|---|---|---|---:|---|
| 1 | `AntForestManager` | `-handleOceanTaskListResponse:` | - | 1 | `-` |
| 2 | `AntForestManager` | `-afpDescribeProbe:` | - | 3 | `-` |
| 3 | `AntForestManager` | `-afpFindValueForKey:inObject:depth:` | - | 3 | `-` |
| 4 | `AntForestManager` | `-afpPickWuaFromProbe:` | - | 3 | `-` |
| 5 | `AntForestManager` | `-afpProbeWuaFromNativeClasses` | - | 3 | `-` |
| 6 | `AntForestManager` | `-dumpLogSnapshot:` | - | 3 | `-` |
| 7 | `AntForestManager` | `-extractNameFromDictionary:` | - | 3 | `-` |
| 8 | `AntForestManager` | `-extractUserIdFromDictionary:` | - | 3 | `-` |
| 9 | `AntForestManager` | `-handleOrchardManureIndexResponse:` | - | 3 | `-` |
| 10 | `AntForestManager` | `-handleOrchardManureSpreadResponse:` | - | 3 | `-` |
| 11 | `AntForestManager` | `-isManorResponse:` | - | 3 | `-` |
| 12 | `AntForestManager` | `-learnSceneCodesFromResponse:fallback:` | - | 3 | `-` |
| 13 | `AntForestManager` | `-runExtraModuleQueries` | - | 3 | `-` |
| 14 | `AntForestManager` | `-runOrchardDailyExtras` | - | 3 | `-` |
| 15 | `AntForestManager` | `-handleManorTaskList:` | - | 6 | `-` |
| 16 | `AntForestManager` | `-handleFarmResponse:` | - | 7 | `-` |
| 17 | `AntForestGoddessPanel` | `-closeSelf` | 0x2d350 | 17 | `capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/closeSelf.c` |
| 18 | `AntForestHomePanel` | `-closeSelf` | 0x275ec | 17 | `capture/decompiled-arm64/objc-methods/AntForestHomePanel/closeSelf.c` |
| 19 | `AntForestGoddessPanel` | `-openSettings` | 0x2d3b8 | 18 | `capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/openSettings.c` |
| 20 | `AntForestHomePanel` | `-openSettings` | 0x27c38 | 18 | `capture/decompiled-arm64/objc-methods/AntForestHomePanel/openSettings.c` |
| 21 | `AntForestHomePanel` | `-openTaskList` | 0x27cdc | 18 | `capture/decompiled-arm64/objc-methods/AntForestHomePanel/openTaskList.c` |
| 22 | `AntForestTaskListPanel` | `-numberOfSectionsInTableView:` | 0x13df8 | 18 | `capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/numberOfSectionsInTableView_.c` |
| 23 | `AntForestExtModules` | `-resetAllCooldowns` | 0xd8d34 | 19 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/resetAllCooldowns.c` |
| 24 | `AntForestGoddessPanel` | `-tableView:numberOfRowsInSection:` | 0x2d5e4 | 19 | `capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/tableView_numberOfRowsInSection_.c` |
| 25 | `AntForestGoddessSettingsPanel` | `-numberOfSectionsInTableView:` | 0x2e854 | 19 | `capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/numberOfSectionsInTableView_.c` |
| 26 | `AntForestHomePanel` | `-tableView:numberOfRowsInSection:` | 0x27e68 | 19 | `capture/decompiled-arm64/objc-methods/AntForestHomePanel/tableView_numberOfRowsInSection_.c` |
| 27 | `AntForestExtModules` | `-todayKey` | 0xd85e4 | 21 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/todayKey.c` |
| 28 | `AntForestManager` | `-queryVitalityTaskListThrottled` | - | 21 | `capture/decompiled-arm64/objc-methods/AntForestManager/queryVitalityTaskListThrottled.c）` |
| 29 | `AntForestExtModules` | `-resetCooldownForModule:` | 0xd8c64 | 23 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/resetCooldownForModule_.c` |
| 30 | `AntForestExtModules` | `-unregisterModule:` | 0xd7fec | 23 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/unregisterModule_.c` |
| 31 | `AntForestGoddessSettingsPanel` | `-tableView:titleForHeaderInSection:` | 0x2e8dc | 23 | `capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/tableView_titleForHeaderInSection_.c` |
| 32 | `AntForestGoddessSettingsPanel` | `-tableView:numberOfRowsInSection:` | 0x2e9a8 | 25 | `capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/tableView_numberOfRowsInSection_.c` |
| 33 | `AntForestHomePanel` | `-copyLogs` | 0x27d80 | 25 | `capture/decompiled-arm64/objc-methods/AntForestHomePanel/copyLogs.c` |
| 34 | `AntForestManager` | `-getNumberRandom:` | - | 25 | `capture/decompiled-arm64/objc-methods/AntForestManager/getNumberRandom_.c）` |
| 35 | `AntForestManager` | `-dumpLogToFixedPath` | - | 26 | `capture/decompiled-arm64/objc-methods/AntForestManager/dumpLogToFixedPath.c）` |
| 36 | `AntForestHomePanel` | `-statCaptionLabel:` | 0x274b8 | 27 | `capture/decompiled-arm64/objc-methods/AntForestHomePanel/statCaptionLabel_.c` |
| 37 | `AntForestHomePanel` | `-statValueLabel` | 0x273bc | 27 | `capture/decompiled-arm64/objc-methods/AntForestHomePanel/statValueLabel.c` |
| 38 | `AntForestManager` | `-doAwardCenter` | - | 27 | `capture/decompiled-arm64/objc-methods/AntForestManager/doAwardCenter.c）` |
| 39 | `AntForestManager` | `-doTreasureBox` | - | 27 | `capture/decompiled-arm64/objc-methods/AntForestManager/doTreasureBox.c）` |
| 40 | `AntForestTaskListPanel` | `-badgeTextForLevel:` | 0x14374 | 27 | `capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/badgeTextForLevel_.c` |
| 41 | `AntForestGoddessPanel` | `-tapLogButton:` | 0x2d45c | 30 | `capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/tapLogButton_.c` |
| 42 | `AntForestTaskListPanel` | `-tableView:numberOfRowsInSection:` | 0x14080 | 35 | `capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/tableView_numberOfRowsInSection_.c` |
| 43 | `AntForestExtModules` | `+titleForModule:` | 0xd767c | 36 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/titleForModule_.c` |
| 44 | `AntForestManager` | `-handleVitalityTaskListResponse:` | - | 36 | `-` |
| 45 | `AntForestManager` | `-sharedInstance` | - | 36 | `capture/decompiled-arm64/objc-methods/AntForestManager/sharedInstance.c）` |
| 46 | `AntForestHomePanel` | `-toggleSwitch:` | 0x279a4 | 37 | `capture/decompiled-arm64/objc-methods/AntForestHomePanel/toggleSwitch_.c` |
| 47 | `AntForestTaskListPanel` | `-badgeColorForLevel:` | 0x141f4 | 37 | `capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/badgeColorForLevel_.c` |
| 48 | `AntForestGoddessSettingsPanel` | `-toggleSwitch:` | 0x2f3ec | 39 | `capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/toggleSwitch_.c` |
| 49 | `AntForestManager` | `-noteRpcSent` | - | 39 | `capture/decompiled-arm64/objc-methods/AntForestManager/noteRpcSent.c）` |
| 50 | `AntForestGoddessSettingsPanel` | `-tableView:didSelectRowAtIndexPath:` | 0x2f1f0 | 41 | `capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/tableView_didSelectRowAtIndexPath_.c` |
| 51 | `AntForestExtModules` | `-registerBridge:url:moduleId:` | 0xd7db0 | 43 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/registerBridge_url_moduleId_.c` |
| 52 | `AntForestTaskListPanel` | `-tableView:titleForHeaderInSection:` | 0x13e80 | 45 | `capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/tableView_titleForHeaderInSection_.c` |
| 53 | `AntForestExtModules` | `-hasBridgeForModule:` | 0xd80bc | 49 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/hasBridgeForModule_.c` |
| 54 | `AntForestExtModules` | `-cooldownPassedForModule:now:` | 0xd8694 | 50 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/cooldownPassedForModule_now_.c` |
| 55 | `AntForestGoddessPanel` | `-confirmClearLogs` | 0x2b2cc | 50 | `capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/confirmClearLogs.c` |
| 56 | `AntForestGoddessSettingsPanel` | `-viewDidLoad` | 0x2e560 | 53 | `capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/viewDidLoad.c` |
| 57 | `AntForestManager` | `-selectOrchardSeed:` | - | 56 | `capture/decompiled-arm64/objc-methods/AntForestManager/selectOrchardSeed_.c）` |
| 58 | `AntForestManager` | `-renewBackgroundTaskIfNeeded` | - | 59 | `capture/decompiled-arm64/objc-methods/AntForestManager/renewBackgroundTaskIfNeeded.c）` |
| 59 | `AntForestManager` | `-afpOrchardTaobaoData:` | - | 60 | `capture/decompiled-arm64/objc-methods/AntForestManager/afpOrchardTaobaoData_.c）` |
| 60 | `AntForestHomePanel` | `-refreshData` | 0x27654 | 62 | `capture/decompiled-arm64/objc-methods/AntForestHomePanel/refreshData.c` |
| 61 | `AntForestManager` | `-doOrchardChangeSeed` | - | 63 | `capture/decompiled-arm64/objc-methods/AntForestManager/doOrchardChangeSeed.c）` |
| 62 | `AntForestManager` | `-isManorURL:` | - | 63 | `capture/decompiled-arm64/objc-methods/AntForestManager/isManorURL_.c）` |
| 63 | `AntForestExtModules` | `-runAllRegisteredModules` | 0xdab0c | 65 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/runAllRegisteredModules.c` |
| 64 | `AntForestManager` | `-spreadOrchardManureIfPossible` | - | 65 | `capture/decompiled-arm64/objc-methods/AntForestManager/spreadOrchardManureIfPossible.c）` |
| 65 | `AntForestHomePanel` | `-tableView:cellForRowAtIndexPath:` | 0x27efc | 66 | `capture/decompiled-arm64/objc-methods/AntForestHomePanel/tableView_cellForRowAtIndexPath_.c` |
| 66 | `AntForestExtModules` | `-markRunForModule:now:` | 0xd8944 | 67 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/markRunForModule_now_.c` |
| 67 | `AntForestExtModules` | `-statusSummary` | 0xdad2c | 67 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/statusSummary.c` |
| 68 | `AntForestExtModules` | `-enabledForModule:` | 0xd8338 | 82 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/enabledForModule_.c` |
| 69 | `AntForestTaskListPanel` | `-toggleTask:` | 0x14e14 | 82 | `capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/toggleTask_.c` |
| 70 | `AntForestExtModules` | `-drainLogForModule:bridge:` | 0xda418 | 84 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/drainLogForModule_bridge_.c` |
| 71 | `AntForestTaskListPanel` | `-viewDidLoad` | 0x139bc | 84 | `capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/viewDidLoad.c` |
| 72 | `AntForestGoddessPanel` | `-viewDidLayoutSubviews` | 0x2af54 | 102 | `capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/viewDidLayoutSubviews.c` |
| 73 | `AntForestGoddessSettingsPanel` | `-tableView:cellForRowAtIndexPath:` | 0x2ea90 | 117 | `capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/tableView_cellForRowAtIndexPath_.c` |
| 74 | `AntForestExtModules` | `-runModule:` | 0xd8db4 | 147 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/runModule_.c` |
| 75 | `AntForestExtModules` | `+moduleIdForURL:` | 0xd7818 | 178 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/moduleIdForURL_.c` |
| 76 | `AntForestTaskListPanel` | `-tableView:cellForRowAtIndexPath:` | 0x14468 | 184 | `capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/tableView_cellForRowAtIndexPath_.c` |
| 77 | `AntForestGoddessPanel` | `-applyButtonHighlight` | 0x2cce8 | 192 | `capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/applyButtonHighlight.c` |
| 78 | `AntForestGoddessPanel` | `-classifyLog:` | 0x2c63c | 204 | `capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/classifyLog_.c` |
| 79 | `AntForestGoddessPanel` | `-tableView:cellForRowAtIndexPath:` | 0x2d678 | 208 | `capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/tableView_cellForRowAtIndexPath_.c` |
| 80 | `AntForestGoddessPanel` | `-refreshData` | 0x2b7a4 | 249 | `capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/refreshData.c` |

完整 82 条见 `translation-queue.json`。
