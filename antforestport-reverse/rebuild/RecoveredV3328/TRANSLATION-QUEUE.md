# 剩余行为翻译队列

共 **240** 个方法仍是结构占位（可编译但行为为空）。
按伪代码规模升序排列，建议从短方法开始逐句翻译，每批完成后推送触发 GitHub Actions 验证。

| 规模 | 数量 |
|---|---:|
| <=20 lines | 46 |
| 21-80 | 111 |
| 81-200 | 54 |
| >200 | 29 |

## 翻译原则

1. 打开 `evidence` 指向的 `.c` 伪代码，对照 `references/Sesame-GR/` 的 Java 实现确认 RPC/模块语义。
2. 把 `objc_stub::foo(...)` / `Class::foo(...)` 还原为 `[obj foo:...]`；`param_1`→`self`、`param_2`→`_cmd`、其余为实参。
3. 保持方法签名与 `target` 文件一致；替换掉 `// TODO: 行为未还原` 与 `return nil;` 占位。
4. 每批 ≤10 个方法，改完 `cd rebuild && make`（或推送让 CI 编译），避免大批量引入不可诊断错误。

## 队列（前 80 条）

| # | 类 | selector | 层 | 地址 | 伪码行数 | 证据路径 |
|---:|---|---|---|---|---:|---|
| 1 | `AntForestManager` | `autoCollectBubbles` | L2-结构 | 0xabdb8 | 10 | `capture/decompiled-arm64/objc-methods/AntForestManager/autoCollectBubbles.c` |
| 2 | `AntForestManager` | `closeManorTaskPanelOnWebView` | L2-结构 | 0x93da0 | 10 | `capture/decompiled-arm64/objc-methods/AntForestManager/closeManorTaskPanelOnWebView.c` |
| 3 | `AntForestManager` | `executeManorTaskProcessScript` | L2-结构 | 0x93d1c | 10 | `capture/decompiled-arm64/objc-methods/AntForestManager/executeManorTaskProcessScript.c` |
| 4 | `AntForestManager` | `queryAIFishTaskList` | L2-结构 | 0x60880 | 10 | `capture/decompiled-arm64/objc-methods/AntForestManager/queryAIFishTaskList.c` |
| 5 | `AntForestManager` | `queryFarmTaskList` | L2-结构 | 0x60d90 | 10 | `capture/decompiled-arm64/objc-methods/AntForestManager/queryFarmTaskList.c` |
| 6 | `AntForestManager` | `queryLotteryTaskList` | L2-结构 | 0x5f660 | 10 | `capture/decompiled-arm64/objc-methods/AntForestManager/queryLotteryTaskList.c` |
| 7 | `AntForestManager` | `queryManorTaskList` | L2-结构 | 0x93dd4 | 10 | `capture/decompiled-arm64/objc-methods/AntForestManager/queryManorTaskList.c` |
| 8 | `AntForestManager` | `queryMonopolyTaskList` | L2-结构 | 0x5fc8c | 10 | `capture/decompiled-arm64/objc-methods/AntForestManager/queryMonopolyTaskList.c` |
| 9 | `AntForestManager` | `queryOceanTaskList` | L2-结构 | 0x600bc | 10 | `capture/decompiled-arm64/objc-methods/AntForestManager/queryOceanTaskList.c` |
| 10 | `AntForestManager` | `queryVitalityTaskList` | L2-结构 | 0x5d37c | 10 | `capture/decompiled-arm64/objc-methods/AntForestManager/queryVitalityTaskList.c` |
| 11 | `AntForestManager` | `receiveAnimalPartnerEnergy` | L2-结构 | 0x57e7c | 10 | `capture/decompiled-arm64/objc-methods/AntForestManager/receiveAnimalPartnerEnergy.c` |
| 12 | `AntForestManager` | `applyVitalityTask_sceneCode_` | L2-结构 | 0x6814c | 11 | `capture/decompiled-arm64/objc-methods/AntForestManager/applyVitalityTask_sceneCode_.c` |
| 13 | `AntForestManager` | `probeRecords` | L2-结构 | 0x510ac | 11 | `capture/decompiled-arm64/objc-methods/AntForestManager/probeRecords.c` |
| 14 | `AntForestManager` | `signVitalityTask_` | L2-结构 | 0x66160 | 11 | `capture/decompiled-arm64/objc-methods/AntForestManager/signVitalityTask_.c` |
| 15 | `AntForestManager` | `setAiFishH5Url_` | L2-结构 | 0xd5e00 | 12 | `capture/decompiled-arm64/objc-methods/AntForestManager/setAiFishH5Url_.c` |
| 16 | `AntForestManager` | `setBridgeProbeHandler_` | L2-结构 | 0xd5554 | 12 | `capture/decompiled-arm64/objc-methods/AntForestManager/setBridgeProbeHandler_.c` |
| 17 | `AntForestManager` | `setFarmH5Url_` | L2-结构 | 0xd5eb4 | 12 | `capture/decompiled-arm64/objc-methods/AntForestManager/setFarmH5Url_.c` |
| 18 | `AntForestManager` | `setLastCleanedOceanUserId_` | L2-结构 | 0xd5768 | 12 | `capture/decompiled-arm64/objc-methods/AntForestManager/setLastCleanedOceanUserId_.c` |
| 19 | `AntForestManager` | `setLastManorAnimalId_` | L2-结构 | 0xd65b0 | 12 | `capture/decompiled-arm64/objc-methods/AntForestManager/setLastManorAnimalId_.c` |
| 20 | `AntForestManager` | `setLastManorFeedStatus_` | L2-结构 | 0xd53cc | 12 | `capture/decompiled-arm64/objc-methods/AntForestManager/setLastManorFeedStatus_.c` |
| 21 | `AntForestManager` | `setLastManorManureCollectDate_` | L2-结构 | 0xd664c | 12 | `capture/decompiled-arm64/objc-methods/AntForestManager/setLastManorManureCollectDate_.c` |
| 22 | `AntForestManager` | `setLastRpcOperationType_` | L2-结构 | 0xd67fc | 12 | `capture/decompiled-arm64/objc-methods/AntForestManager/setLastRpcOperationType_.c` |
| 23 | `AntForestManager` | `setLastSilentRankCallbackId_` | L2-结构 | 0xd6850 | 12 | `capture/decompiled-arm64/objc-methods/AntForestManager/setLastSilentRankCallbackId_.c` |
| 24 | `AntForestManager` | `setLotteryH5Url_` | L2-结构 | 0xd6064 | 12 | `capture/decompiled-arm64/objc-methods/AntForestManager/setLotteryH5Url_.c` |
| 25 | `AntForestManager` | `setManorH5Url_` | L2-结构 | 0xd655c | 12 | `capture/decompiled-arm64/objc-methods/AntForestManager/setManorH5Url_.c` |
| 26 | `AntForestManager` | `setMonopolyH5Url_` | L2-结构 | 0xd5f68 | 12 | `capture/decompiled-arm64/objc-methods/AntForestManager/setMonopolyH5Url_.c` |
| 27 | `AntForestManager` | `setOceanH5Url_` | L2-结构 | 0xd5d4c | 12 | `capture/decompiled-arm64/objc-methods/AntForestManager/setOceanH5Url_.c` |
| 28 | `AntForestManager` | `setRewardTaskH5Url_` | L2-结构 | 0xd5500 | 12 | `capture/decompiled-arm64/objc-methods/AntForestManager/setRewardTaskH5Url_.c` |
| 29 | `AntForestManager` | `setRewardTaskStartTime_` | L2-结构 | 0xd6190 | 12 | `capture/decompiled-arm64/objc-methods/AntForestManager/setRewardTaskStartTime_.c` |
| 30 | `AntForestManager` | `receiveAnimalEnergyWithPropId_propType_animalId_` | L2-结构 | 0x57dbc | 13 | `capture/decompiled-arm64/objc-methods/AntForestManager/receiveAnimalEnergyWithPropId_propType_animalId_.c` |
| 31 | `AntForestExtModules` | `blindTrigger` | structural-stub | 0xdb120 | 14 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/blindTrigger.c` |
| 32 | `AntForestExtModules` | `setBlindTrigger:(id)a0` | structural-stub | 0xdb140 | 15 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/setBlindTrigger_.c` |
| 33 | `AntForestGoddessSettingsPanel` | `goddessClose` | structural-stub | 0x2e81c | 15 | `capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/goddessClose.c` |
| 34 | `AntForestManager` | `openManorTaskPanelOnWebView` | L2-结构 | 0x93d50 | 15 | `capture/decompiled-arm64/objc-methods/AntForestManager/openManorTaskPanelOnWebView.c` |
| 35 | `AntForestManager` | `sharedLock` | L2-结构 | 0x0 | 15 | `capture/decompiled-arm64/objc-methods/AntForestManager/sharedLock.c` |
| 36 | `AntForestManager` | `reviveEnergy_signId_` | L2-结构 | 0x59464 | 16 | `capture/decompiled-arm64/objc-methods/AntForestManager/reviveEnergy_signId_.c` |
| 37 | `AntForestManager` | `runManorTasks` | L2-结构 | 0x95db8 | 16 | `capture/decompiled-arm64/objc-methods/AntForestManager/runManorTasks.c` |
| 38 | `AntForestExtModules` | `allModuleIds` | structural-stub | 0xd75e4 | 17 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/allModuleIds.c` |
| 39 | `AntForestManager` | `stopAutoCollectTimer` | L2-结构 | 0x51e9c | 17 | `capture/decompiled-arm64/objc-methods/AntForestManager/stopAutoCollectTimer.c` |
| 40 | `AntForestTaskListPanel` | `close` | structural-stub | 0x13dc0 | 17 | `capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/close.c` |
| 41 | `AntForestManager` | `finishManorTask_sceneCode_taskTitle_` | L2-结构 | 0x93e0c | 18 | `capture/decompiled-arm64/objc-methods/AntForestManager/finishManorTask_sceneCode_taskTitle_.c` |
| 42 | `AntForestManager` | `receiveManorTaskAward_sceneCode_taskTitle_awardName_` | L2-结构 | 0x93edc | 18 | `capture/decompiled-arm64/objc-methods/AntForestManager/receiveManorTaskAward_sceneCode_taskTitle_awardName_.c` |
| 43 | `AntForestManager` | `refreshWaterFriends` | L2-结构 | 0x4e528 | 19 | `capture/decompiled-arm64/objc-methods/AntForestManager/refreshWaterFriends.c` |
| 44 | `AntForestExtModules` | `shared` | structural-stub | 0xd739c | 20 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/shared.c` |
| 45 | `AntForestManager` | `executeNextVitalityTask` | L2-结构 | 0x6c23c | 20 | `capture/decompiled-arm64/objc-methods/AntForestManager/executeNextVitalityTask.c` |
| 46 | `AntForestManager` | `notifyActiveH5PageToRefresh` | L2-结构 | 0x6b330 | 20 | `capture/decompiled-arm64/objc-methods/AntForestManager/notifyActiveH5PageToRefresh.c` |
| 47 | `AntForestManager` | `executeClassroomAnswerScript` | L2-结构 | 0x93a84 | 21 | `capture/decompiled-arm64/objc-methods/AntForestManager/executeClassroomAnswerScript.c` |
| 48 | `AntForestManager` | `queryVitalityTaskListThrottled` | L2-结构 | 0x5d3b0 | 21 | `capture/decompiled-arm64/objc-methods/AntForestManager/queryVitalityTaskListThrottled.c` |
| 49 | `AntForestGoddessPanel` | `closeSelf` | structural-stub | 0x2d350 | 22 | `capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/closeSelf.c` |
| 50 | `AntForestHomePanel` | `closeSelf` | structural-stub | 0x275ec | 22 | `capture/decompiled-arm64/objc-methods/AntForestHomePanel/closeSelf.c` |
| 51 | `AntForestManager` | `applyOceanTask_sceneCode_taskTitle_` | L2-结构 | 0x681d8 | 22 | `capture/decompiled-arm64/objc-methods/AntForestManager/applyOceanTask_sceneCode_taskTitle_.c` |
| 52 | `AntForestManager` | `clearProbeLogs` | L2-结构 | 0x50e74 | 22 | `capture/decompiled-arm64/objc-methods/AntForestManager/clearProbeLogs.c` |
| 53 | `AntForestManager` | `setLastManorFoodStockLimit_` | L2-结构 | 0x96f50 | 22 | `capture/decompiled-arm64/objc-methods/AntForestManager/setLastManorFoodStockLimit_.c` |
| 54 | `AntForestManager` | `setLastManorFoodStock_` | L2-结构 | 0x96dcc | 22 | `capture/decompiled-arm64/objc-methods/AntForestManager/setLastManorFoodStock_.c` |
| 55 | `AntForestGoddessPanel` | `openSettings` | structural-stub | 0x2d3b8 | 23 | `capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/openSettings.c` |
| 56 | `AntForestHomePanel` | `openSettings` | structural-stub | 0x27c38 | 23 | `capture/decompiled-arm64/objc-methods/AntForestHomePanel/openSettings.c` |
| 57 | `AntForestHomePanel` | `openTaskList` | structural-stub | 0x27cdc | 23 | `capture/decompiled-arm64/objc-methods/AntForestHomePanel/openTaskList.c` |
| 58 | `AntForestManager` | `receiveOceanTaskAward_sceneCode_taskTitle_awardName_` | L2-结构 | 0x6b20c | 23 | `capture/decompiled-arm64/objc-methods/AntForestManager/receiveOceanTaskAward_sceneCode_taskTitle_awardName_.c` |
| 59 | `AntForestTaskListPanel` | `numberOfSectionsInTableView:(id)a0` | structural-stub | 0x13df8 | 23 | `capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/numberOfSectionsInTableView_.c` |
| 60 | `AntForestExtModules` | `resetAllCooldowns` | structural-stub | 0xd8d34 | 24 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/resetAllCooldowns.c` |
| 61 | `AntForestGoddessPanel` | `tableView:(id)a0 numberOfRowsInSection:(id)a1` | structural-stub | 0x2d5e4 | 24 | `capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/tableView_numberOfRowsInSection_.c` |
| 62 | `AntForestGoddessSettingsPanel` | `numberOfSectionsInTableView:(id)a0` | structural-stub | 0x2e854 | 24 | `capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/numberOfSectionsInTableView_.c` |
| 63 | `AntForestHomePanel` | `tableView:(id)a0 numberOfRowsInSection:(id)a1` | structural-stub | 0x27e68 | 24 | `capture/decompiled-arm64/objc-methods/AntForestHomePanel/tableView_numberOfRowsInSection_.c` |
| 64 | `AntForestManager` | `oceanStopWithReason_` | L2-结构 | 0xa9da4 | 24 | `capture/decompiled-arm64/objc-methods/AntForestManager/oceanStopWithReason_.c` |
| 65 | `AntForestManager` | `getNumberRandom_` | L2-结构 | 0x0 | 25 | `capture/decompiled-arm64/objc-methods/AntForestManager/getNumberRandom_.c` |
| 66 | `AntForestManager` | `reviveStopWithReason_` | L2-结构 | 0x48644 | 25 | `capture/decompiled-arm64/objc-methods/AntForestManager/reviveStopWithReason_.c` |
| 67 | `AntForestExtModules` | `todayKey` | structural-stub | 0xd85e4 | 26 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/todayKey.c` |
| 68 | `AntForestManager` | `dumpLogToFixedPath` | L2-结构 | 0xaf520 | 26 | `capture/decompiled-arm64/objc-methods/AntForestManager/dumpLogToFixedPath.c` |
| 69 | `AntForestManager` | `setFriendsName_` | L2-结构 | 0x967ac | 26 | `capture/decompiled-arm64/objc-methods/AntForestManager/setFriendsName_.c` |
| 70 | `AntForestManager` | `setFriendsRank_` | L2-结构 | 0x96264 | 26 | `capture/decompiled-arm64/objc-methods/AntForestManager/setFriendsRank_.c` |
| 71 | `AntForestManager` | `signFarmDailyWithKey_` | L2-结构 | 0x92814 | 26 | `capture/decompiled-arm64/objc-methods/AntForestManager/signFarmDailyWithKey_.c` |
| 72 | `AntForestManager` | `doAwardCenter` | L2-结构 | 0x66070 | 27 | `capture/decompiled-arm64/objc-methods/AntForestManager/doAwardCenter.c` |
| 73 | `AntForestManager` | `doTreasureBox` | L2-结构 | 0x65f80 | 27 | `capture/decompiled-arm64/objc-methods/AntForestManager/doTreasureBox.c` |
| 74 | `AntForestExtModules` | `resetCooldownForModule:(id)a0` | structural-stub | 0xd8c64 | 28 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/resetCooldownForModule_.c` |
| 75 | `AntForestExtModules` | `unregisterModule:(id)a0` | structural-stub | 0xd7fec | 28 | `capture/decompiled-arm64/objc-methods/AntForestExtModules/unregisterModule_.c` |
| 76 | `AntForestGoddessSettingsPanel` | `tableView:(id)a0 titleForHeaderInSection:(id)a1` | structural-stub | 0x2e8dc | 28 | `capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/tableView_titleForHeaderInSection_.c` |
| 77 | `AntForestManager` | `getUserName_` | L2-结构 | 0xaf398 | 28 | `capture/decompiled-arm64/objc-methods/AntForestManager/getUserName_.c` |
| 78 | `AntForestManager` | `startScheduledWaterTimer` | L2-结构 | 0x4e5a4 | 28 | `capture/decompiled-arm64/objc-methods/AntForestManager/startScheduledWaterTimer.c` |
| 79 | `AntForestManager` | `setLastManorFarmId_` | L2-结构 | 0x96bfc | 29 | `capture/decompiled-arm64/objc-methods/AntForestManager/setLastManorFarmId_.c` |
| 80 | `AntForestManager` | `startScheduledCollectTimer` | L2-结构 | 0x51efc | 29 | `capture/decompiled-arm64/objc-methods/AntForestManager/startScheduledCollectTimer.c` |

完整 240 条见 `translation-queue.json`。

> 注意：`AntForestManager` 的 144 个 L1 精确方法、4 个 M 人工逐句方法、以及 5 个新类中 46 个由伪代码提升的 getter/setter 已经是真实实现，不在此队列内。
