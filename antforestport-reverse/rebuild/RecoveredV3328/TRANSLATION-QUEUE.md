# 剩余行为翻译队列

共 **58** 个方法仍是结构占位（可编译但行为为空）。

> 本队列由 `tools/build_translation_queue.py` 从 **Makefile 实际编译的 .m 文件** 扫描生成，
> 不再使用过时的 `ManagerRestored/recovery-report.json`。合并时骨架的真实实现会覆盖结构占位，
> 因此有 **158** 个旧队列中的 L2/L3 项已由骨架覆盖、不再入队（详见 JSON 的 `covered_by_skeleton`）。

| 规模 | 数量 |
|---|---:|
| <=20 lines | 0 |
| 21-80 | 30 |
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
- 第 4 批（21–80 行档前 10 项）：ExtModules `todayKey` / `resetCooldownForModule:` / `unregisterModule:`，
  Manager `queryVitalityTaskListThrottled` / `dumpLogToFixedPath`，GoddessSettings 两个 tableView 方法，
  HomePanel `copyLogs` / `statCaptionLabel:` → 逐句翻译；删除误生成的 `-getNumberRandom:`（二进制只有 `+` 类方法）；
  常量从 __cfstring/__ustring 取证（@"t"、@"items"、@"%i"、@"日志已复制到剪贴板"），并按 UIKit 真实签名把 section 改为 NSInteger。
- 修正 `translate_short_methods.py` 的删除项重放逻辑，`--all` 现在可幂等重放全部批次。
- 翻译内容集中在 `tools/translate_short_methods.py`，可用 `--all` 重放，生成器重跑不会丢失。

## 队列口径（2026-12-02 修正）

- 只把「行首 `// TODO:` 标记」的方法视为结构占位；骨架里 `@"TODO"` 状态字符串和
  `// 3. 严禁将 TODO ...` 之类说明性注释不再误收（此前 3 个已实现方法被误入队）。
- 证据路径同时支持 `evidence:` 与 `完整伪代码见:`（含 Windows 反斜杠），伪码行数按真实文件统计；
  此前 13 个 Manager L3 方法（80–308 行伪码）被误算成 3–7 行，现归入相应规模档。

## 已取证常量（供后续批次复用）

- `__cfstring` 表条目为 32 字节：isa / flags / data(低 32 位为 vmaddr，高位为 chained-pointer 标志) / length。
  中文字符串在 `__ustring`（UTF-16LE），英文在 `__cstring`（UTF-8）。
- `cf_yyyy_MM_dd`=@"yyyy-MM-dd" (0x128c78)、`cf_t`=@"t" (0x128618)、`cf_items`=@"items" (0x128638)、
  `cf__i`=@"%i" (0x12bb78)、`cf_newline_s_`=@"\n" (0x127d38)、0x127d58=@"日志已复制到剪贴板"。
- 0x126d98=@"设置 · %@ %@"；`__objc_arrayobj` 常量数组（isa/count/arraydata 指针）可取元素：
  0x138de8 → `@[enableAutoCollect, enableAutoRain, enableAutoWater, enableAutoManor]`，
  0x138e90 → `@[森林, 庄园, 农场, 全部]`。
- `__TEXT,__const` 中的颜色 double：0xec270=0.66、0xec278=0.8、0xec280=0.02、0xec288=0.05、
  0xec290=0.55、0xec298=0.44；立即数 0x403a…=26.0、0x4026…=11.0、0x3ff0…=1.0、0x3fe8…=0.75。

## 翻译原则

1. 打开 `evidence` 指向的 `.c` 伪代码，对照 `references/Sesame-GR/` 的 Java 实现确认 RPC/模块语义。
2. 把 `objc_stub::foo(...)` / `Class::foo(...)` 还原为 `[obj foo:...]`；`param_1`→`self`、`param_2`→`_cmd`、其余为实参。
3. 保持方法签名与 `target` 文件一致；替换掉 `// TODO` 与 `return nil;` 占位。
4. 每批 ≤10 个方法，改完推送让 GitHub Actions 编译验证（`macos-latest` + 7897 代理）。

## 队列（全部 58 条）

| # | 类 | 方法 | 地址 | 伪码行数 | 证据路径 |
|---:|---|---|---|---:|---|
| 1 | `AntForestHomePanel` | `-statValueLabel` | 0x273bc | 27 | `capture/decompiled-arm64/objc-methods/AntForestHomePanel/statValueLabel.c` |
| 2 | `AntForestManager` | `-doAwardCenter` | - | 27 | `capture/decompiled-arm64/objc-methods/AntForestManager/doAwardCenter.c` |
| 3 | `AntForestManager` | `-doTreasureBox` | - | 27 | `capture/decompiled-arm64/objc-methods/AntForestManager/doTreasureBox.c` |
| 4 | `AntForestTaskListPanel` | `-badgeTextForLevel:` | 0x14374 | 27 | `capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/badgeTextForLevel_.c` |
| 5 | `AntForestGoddessPanel` | `-tapLogButton:` | 0x2d45c | 30 | `capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/tapLogButton_.c` |
| 6 | `AntForestTaskListPanel` | `-tableView:numberOfRowsInSection:` | 0x14080 | 35 | `capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/tableView_numberOfRowsInSection_.c` |
| 7 | `AntForestExtModules` | `+titleForModule:` | 0xd767c | 36 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/titleForModule_.c` |
| 8 | `AntForestManager` | `-sharedInstance` | - | 36 | `capture/decompiled-arm64/objc-methods/AntForestManager/sharedInstance.c` |
| 9 | `AntForestHomePanel` | `-toggleSwitch:` | 0x279a4 | 37 | `capture/decompiled-arm64/objc-methods/AntForestHomePanel/toggleSwitch_.c` |
| 10 | `AntForestTaskListPanel` | `-badgeColorForLevel:` | 0x141f4 | 37 | `capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/badgeColorForLevel_.c` |
| 11 | `AntForestGoddessSettingsPanel` | `-toggleSwitch:` | 0x2f3ec | 39 | `capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/toggleSwitch_.c` |
| 12 | `AntForestManager` | `-noteRpcSent` | - | 39 | `capture/decompiled-arm64/objc-methods/AntForestManager/noteRpcSent.c` |
| 13 | `AntForestGoddessSettingsPanel` | `-tableView:didSelectRowAtIndexPath:` | 0x2f1f0 | 41 | `capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/tableView_didSelectRowAtIndexPath_.c` |
| 14 | `AntForestExtModules` | `-registerBridge:url:moduleId:` | 0xd7db0 | 43 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/registerBridge_url_moduleId_.c` |
| 15 | `AntForestTaskListPanel` | `-tableView:titleForHeaderInSection:` | 0x13e80 | 45 | `capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/tableView_titleForHeaderInSection_.c` |
| 16 | `AntForestExtModules` | `-hasBridgeForModule:` | 0xd80bc | 49 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/hasBridgeForModule_.c` |
| 17 | `AntForestExtModules` | `-cooldownPassedForModule:now:` | 0xd8694 | 50 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/cooldownPassedForModule_now_.c` |
| 18 | `AntForestGoddessPanel` | `-confirmClearLogs` | 0x2b2cc | 50 | `capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/confirmClearLogs.c` |
| 19 | `AntForestGoddessSettingsPanel` | `-viewDidLoad` | 0x2e560 | 53 | `capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/viewDidLoad.c` |
| 20 | `AntForestManager` | `-selectOrchardSeed:` | - | 56 | `capture/decompiled-arm64/objc-methods/AntForestManager/selectOrchardSeed_.c` |
| 21 | `AntForestManager` | `-renewBackgroundTaskIfNeeded` | - | 59 | `capture/decompiled-arm64/objc-methods/AntForestManager/renewBackgroundTaskIfNeeded.c` |
| 22 | `AntForestManager` | `-afpOrchardTaobaoData:` | - | 60 | `capture/decompiled-arm64/objc-methods/AntForestManager/afpOrchardTaobaoData_.c` |
| 23 | `AntForestHomePanel` | `-refreshData` | 0x27654 | 62 | `capture/decompiled-arm64/objc-methods/AntForestHomePanel/refreshData.c` |
| 24 | `AntForestManager` | `-doOrchardChangeSeed` | - | 63 | `capture/decompiled-arm64/objc-methods/AntForestManager/doOrchardChangeSeed.c` |
| 25 | `AntForestManager` | `-isManorURL:` | - | 63 | `capture/decompiled-arm64/objc-methods/AntForestManager/isManorURL_.c` |
| 26 | `AntForestExtModules` | `-runAllRegisteredModules` | 0xdab0c | 65 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/runAllRegisteredModules.c` |
| 27 | `AntForestManager` | `-spreadOrchardManureIfPossible` | - | 65 | `capture/decompiled-arm64/objc-methods/AntForestManager/spreadOrchardManureIfPossible.c` |
| 28 | `AntForestHomePanel` | `-tableView:cellForRowAtIndexPath:` | 0x27efc | 66 | `capture/decompiled-arm64/objc-methods/AntForestHomePanel/tableView_cellForRowAtIndexPath_.c` |
| 29 | `AntForestExtModules` | `-markRunForModule:now:` | 0xd8944 | 67 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/markRunForModule_now_.c` |
| 30 | `AntForestExtModules` | `-statusSummary` | 0xdad2c | 67 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/statusSummary.c` |
| 31 | `AntForestExtModules` | `-enabledForModule:` | 0xd8338 | 82 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/enabledForModule_.c` |
| 32 | `AntForestTaskListPanel` | `-toggleTask:` | 0x14e14 | 82 | `capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/toggleTask_.c` |
| 33 | `AntForestExtModules` | `-drainLogForModule:bridge:` | 0xda418 | 84 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/drainLogForModule_bridge_.c` |
| 34 | `AntForestTaskListPanel` | `-viewDidLoad` | 0x139bc | 84 | `capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/viewDidLoad.c` |
| 35 | `AntForestManager` | `-afpDescribeProbe:` | - | 90 | `capture/decompiled-arm64/objc-methods/AntForestManager/afpDescribeProbe_.c` |
| 36 | `AntForestGoddessPanel` | `-viewDidLayoutSubviews` | 0x2af54 | 102 | `capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/viewDidLayoutSubviews.c` |
| 37 | `AntForestGoddessSettingsPanel` | `-tableView:cellForRowAtIndexPath:` | 0x2ea90 | 117 | `capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/tableView_cellForRowAtIndexPath_.c` |
| 38 | `AntForestManager` | `-afpPickWuaFromProbe:` | - | 118 | `capture/decompiled-arm64/objc-methods/AntForestManager/afpPickWuaFromProbe_.c` |
| 39 | `AntForestManager` | `-handleOrchardManureSpreadResponse:` | - | 128 | `capture/decompiled-arm64/objc-methods/AntForestManager/handleOrchardManureSpreadResponse_.c` |
| 40 | `AntForestManager` | `-extractNameFromDictionary:` | - | 140 | `capture/decompiled-arm64/objc-methods/AntForestManager/extractNameFromDictionary_.c` |
| 41 | `AntForestExtModules` | `-runModule:` | 0xd8db4 | 147 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/runModule_.c` |
| 42 | `AntForestManager` | `-extractUserIdFromDictionary:` | - | 149 | `capture/decompiled-arm64/objc-methods/AntForestManager/extractUserIdFromDictionary_.c` |
| 43 | `AntForestManager` | `-runOrchardDailyExtras` | - | 158 | `capture/decompiled-arm64/objc-methods/AntForestManager/runOrchardDailyExtras.c` |
| 44 | `AntForestManager` | `-afpFindValueForKey:inObject:depth:` | - | 161 | `capture/decompiled-arm64/objc-methods/AntForestManager/afpFindValueForKey_inObject_depth_.c` |
| 45 | `AntForestManager` | `-runExtraModuleQueries` | - | 167 | `capture/decompiled-arm64/objc-methods/AntForestManager/runExtraModuleQueries.c` |
| 46 | `AntForestExtModules` | `+moduleIdForURL:` | 0xd7818 | 178 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/moduleIdForURL_.c` |
| 47 | `AntForestTaskListPanel` | `-tableView:cellForRowAtIndexPath:` | 0x14468 | 184 | `capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/tableView_cellForRowAtIndexPath_.c` |
| 48 | `AntForestGoddessPanel` | `-applyButtonHighlight` | 0x2cce8 | 192 | `capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/applyButtonHighlight.c` |
| 49 | `AntForestGoddessPanel` | `-classifyLog:` | 0x2c63c | 204 | `capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/classifyLog_.c` |
| 50 | `AntForestGoddessPanel` | `-tableView:cellForRowAtIndexPath:` | 0x2d678 | 208 | `capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/tableView_cellForRowAtIndexPath_.c` |
| 51 | `AntForestManager` | `-afpProbeWuaFromNativeClasses` | - | 225 | `capture/decompiled-arm64/objc-methods/AntForestManager/afpProbeWuaFromNativeClasses.c` |
| 52 | `AntForestManager` | `-dumpLogSnapshot:` | - | 232 | `capture/decompiled-arm64/objc-methods/AntForestManager/dumpLogSnapshot_.c` |
| 53 | `AntForestManager` | `-learnSceneCodesFromResponse:fallback:` | - | 240 | `capture/decompiled-arm64/objc-methods/AntForestManager/learnSceneCodesFromResponse_fallback_.c` |
| 54 | `AntForestGoddessPanel` | `-refreshData` | 0x2b7a4 | 249 | `capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/refreshData.c` |
| 55 | `AntForestManager` | `-isManorResponse:` | - | 302 | `capture/decompiled-arm64/objc-methods/AntForestManager/isManorResponse_.c` |
| 56 | `AntForestManager` | `-handleOrchardManureIndexResponse:` | - | 316 | `capture/decompiled-arm64/objc-methods/AntForestManager/handleOrchardManureIndexResponse_.c` |
| 57 | `AntForestGoddessPanel` | `-viewDidLoad` | 0x28540 | 694 | `capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/viewDidLoad.c` |
| 58 | `AntForestHomePanel` | `-viewDidLoad` | 0x238b8 | 1051 | `capture/decompiled-arm64/objc-methods/AntForestHomePanel/viewDidLoad.c` |

完整 58 条见 `translation-queue.json`。
