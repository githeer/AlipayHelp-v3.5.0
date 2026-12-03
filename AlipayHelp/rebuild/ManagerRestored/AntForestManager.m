// AntForestManager 还原实现 — 从 dylib 反编译 + GR 语义生成
// 许可证: GPLv3（GR 上游要求，用户已确认接受）
// 严格证据分层: M=人工逐句 / L1=精确 ivar 读写 / L2=结构翻译待语义确认 / L3=仅签名+伪代码引用

#import "AntForestManager.h"

// 文件级静态状态（名字来自反编译；类型由使用方式推断，均标 TODO）
static id _addLog__sAutoDumpCounter = nil;  // TODO: 类型待确认
static id _autoCollectBubblesWithRush__lastRankFetchedDate = nil;  // TODO: 类型待确认
static id _collectManorChickenManurePot__sPotDay = nil;  // TODO: 类型待确认
static id _collectManorChickenManurePot__sPotDoneToday = nil;  // TODO: 类型待确认
static id _collectManorChickenManurePot__sPotLastCollect = nil;  // TODO: 类型待确认
static id _collectManorChickenManurePot__sPotOnce = nil;  // TODO: 类型待确认
static id _doFlushMessageQueue_url_ = nil;  // TODO: 类型待确认
static id _handleManorResponse__lastLoggedSignKey = nil;  // TODO: 类型待确认
static id _noteRpcSent_lastReport = nil;  // TODO: 类型待确认
static id _noteRpcSent_windowCount = nil;  // TODO: 类型待确认
static id _noteRpcSent_windowStart = nil;  // TODO: 类型待确认
static id _probeAndRestoreBridges_sIsProbingBridges = nil;  // TODO: 类型待确认
static id _queueAutoReviveForUser__lastLimitLoggedDate = nil;  // TODO: 类型待确认
static dispatch_source_t _sBackgroundPulseTimer = nil;  // 来自 block_invoke 证据
static id _signFarmDailyWithKey__lastSignKey = nil;  // TODO: 类型待确认

@implementation AntForestManager

#pragma mark - L2-结构 | _cxx_destruct | 0x0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\_cxx_destruct.c
- (id)_cxx_destruct {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // void AntForestManager::_cxx_destruct(ID self,SEL param_2)
    // {
    //   _lastSilentRankCallbackId = 0;
    //   _lastRpcOperationType = 0;
    //   _lastManorManureCollectDate = 0;
    //   _lastManorAnimalId = 0;
    //   _manorH5Url = 0;
    //   _objc_destroyWeak(self + 0x150);
    //   _rewardTaskStartTime = 0;
    //   _lotteryH5Url = 0;
    //   _objc_destroyWeak(self + 0x138);
    //   _monopolyH5Url = 0;
    //   _objc_destroyWeak(self + 0x128);
    //   _farmH5Url = 0;
    //   _objc_destroyWeak(self + 0x118);
    //   _aiFishH5Url = 0;
    //   _objc_destroyWeak(self + 0x108);
    //   _oceanH5Url = 0;
    //   _objc_destroyWeak(self + 0xf8);
    //   _waterScheduledTimes = 0;
    //   _waterFriendIds = 0;
    //   _scheduledTimes = 0;
    //   _scheduledWaterTimer = 0;
    //   _scheduledCollectTimer = 0;
    //   _lastCleanedOceanUserId = 0;
    //   _autoCollectTimer = 0;
    //   _logRecord = 0;
    //   _friendsBubbles = 0;
    //   _silentBrowseWebView = 0;
    //   _bridgeProbeHandler = 0;
    //   _rewardTaskH5Url = 0;
    //   _rewardTaskBridge = 0;
    //   _jsBridge = 0;
    //   _lastManorFeedStatus = 0;
    //   *(undefined8 *)(self + 0x48) = 0;
    //   *(undefined8 *)(self + 0x40) = 0;
    //   *(undefined8 *)(self + 0x38) = 0;
    //   *(undefined8 *)(self + 0x30) = 0;
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\_cxx_destruct.c）
}

#pragma mark - L3-引用 | addLog_ | 0xb0018
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\addLog_.c
- (id)addLog:(id)a0 {
    // L3 引用：168 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\addLog_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L2-结构 | advanceTakeLookForFriend_ | 0x55d14
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\advanceTakeLookForFriend_.c
- (id)advanceTakeLookForFriend:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // void AntForestManager::advanceTakeLookForFriend_(ID self,SEL param_2,ID param_3)
    // {
    //   undefined8 uVar1;
    //   ID IVar2;
    //   undefined8 extraout_d0;
    //   undefined *local_68;
    //   undefined4 local_60;
    //   undefined4 local_5c;
    //   code *local_58;
    //   undefined *local_50;
    //   undefined8 local_48;
    //   int local_2c;
    //   ID local_28;
    //   SEL local_20;
    //   ID local_18;
    //   local_28 = param_3;
    //   local_20 = param_2;
    //   local_18 = self;
    //   uVar1 = (*(code *)PTR__objc_retain_00124190)(self);
    //   _objc_sync_enter();
    //   if ((_takeLookRunning & 1) == 0) {
    //     local_2c = 1;
    //   }
    //   else {
    //     IVar2 = objc_stub::length(local_28);
    //     if ((IVar2 == 0) ||
    //        ((IVar2 = objc_stub::length(_takeLookCurrentFriendId), IVar2 != 0 &&
    //         (IVar2 = objc_stub::isEqualToString_(_takeLookCurrentFriendId,local_28), (IVar2 & 1) != 0)))
    //        ) {
    //       _takeLookCurrentFriendId = 0;
    //       _takeLookWaitingForFriend = 0;
    //       IVar2 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    //       NSDate::timeIntervalSince1970(IVar2);
    //       objc_stub::setLastScanStartTime_(local_18,extraout_d0);
    //       (*(code *)PTR__objc_release_00124188)(IVar2);
    //       local_2c = 0;
    //     }
    //     else {
    //       local_2c = 1;
    //     }
    //   }
    //   _objc_sync_exit(uVar1);
    //   (*(code *)PTR__objc_release_00124188)(uVar1);
    //   uVar1 = _globalSerialQueueCollect;
    //   if (local_2c == 0) {
    //     local_68 = PTR___NSConcreteStackBlock_00124210;
    //     local_60 = 0xc2000000;
    //     local_5c = 0;
    //     local_58 = ___45__AntForestManager_advanceTakeLookForFriend___block_invoke;
    //     local_50 = &___block_descriptor_40_e8_32s_e5_v8__0l;
    //     local_48 = (*(code *)PTR__objc_retain_00124190)(local_18);
    //     _dispatch_async(uVar1,&local_68);
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\advanceTakeLookForFriend_.c）
}

#pragma mark - L3-引用 | afpDescribeProbe_ | 0x0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\afpDescribeProbe_.c
- (id)afpDescribeProbe:(id)a0 {
    // L3 引用：80 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\afpDescribeProbe_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L3-引用 | afpFindValueForKey_inObject_depth_ | 0x621ac
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\afpFindValueForKey_inObject_depth_.c
- (id)afpFindValueForKey:(id)a0 inObject:(id)a1 depth:(int)a2 {
    // L3 引用：151 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\afpFindValueForKey_inObject_depth_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L2-结构 | afpOrchardTaobaoData_ | 0x62700
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\afpOrchardTaobaoData_.c
- (id)afpOrchardTaobaoData:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // ID AntForestManager::afpOrchardTaobaoData_(ID self,SEL param_2,ID param_3)
    // {
    //   undefined8 uVar1;
    //   ulong uVar2;
    //   ID IVar3;
    //   undefined8 uVar4;
    //   ID local_88;
    //   ID local_58;
    //   ID local_18;
    //   uVar1 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
    //   uVar2 = _objc_opt_isKindOfClass(param_3,uVar1);
    //   if ((uVar2 & 1) == 0) {
    //     local_18 = 0;
    //   }
    //   else {
    //     IVar3 = afpFindValueForKey_inObject_depth_(self,0x12ca78,param_3,0);
    //     uVar1 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
    //     uVar2 = _objc_opt_isKindOfClass(IVar3,uVar1);
    //     if ((uVar2 & 1) == 0) {
    //       uVar1 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
    //       uVar2 = _objc_opt_isKindOfClass(IVar3,uVar1);
    //       if ((uVar2 & 1) != 0) {
    //         IVar3 = objc_stub::dataUsingEncoding_(IVar3,4);
    //         if (IVar3 == 0) {
    //           local_88 = 0;
    //         }
    //         else {
    //           local_88 = NSJSONSerialization::JSONObjectWithData_options_error_
    //                                ((ID)PTR__OBJC_CLASS___NSJSONSerialization_001418c8,IVar3,0,0);
    //           local_58 = local_88;
    //         }
    //         uVar1 = (*(code *)PTR__objc_retain_00124190)(local_88);
    //         if (IVar3 != 0) {
    //           (*(code *)PTR__objc_release_00124188)(local_58);
    //         }
    //         uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
    //         uVar2 = _objc_opt_isKindOfClass(uVar1,uVar4);
    //         if ((uVar2 & 1) != 0) {
    //           IVar3 = (*(code *)PTR__objc_retain_00124190)(uVar1);
    //           return IVar3;
    //         }
    //       }
    //       local_18 = 0;
    //     }
    //     else {
    //       local_18 = (*(code *)PTR__objc_retain_00124190)(IVar3);
    //     }
    //   }
    //   return local_18;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\afpOrchardTaobaoData_.c）
}

#pragma mark - L3-引用 | afpPickWuaFromProbe_ | 0x0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\afpPickWuaFromProbe_.c
- (id)afpPickWuaFromProbe:(id)a0 {
    // L3 引用：108 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\afpPickWuaFromProbe_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L3-引用 | afpProbeWuaFromNativeClasses | 0x64f6c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\afpProbeWuaFromNativeClasses.c
- (id)afpProbeWuaFromNativeClasses {
    // L3 引用：215 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\afpProbeWuaFromNativeClasses.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L1-精确 | aiFishBridge | 0xd5d84
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\aiFishBridge.c
- (id)aiFishBridge {
    return _aiFishBridge;
}

#pragma mark - L1-精确 | aiFishH5Url | 0xd5de4
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\aiFishH5Url.c
- (id)aiFishH5Url {
    return _aiFishH5Url;
}

#pragma mark - L2-结构 | answerManorClassroomQuestion | 0x93b30
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\answerManorClassroomQuestion.c
- (id)answerManorClassroomQuestion {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    //     */
    // void AntForestManager::answerManorClassroomQuestion(ID self,SEL param_2)
    // {
    //   undefined *puVar1;
    //   bool bVar2;
    //   ID IVar3;
    //   dispatch_time_t dVar4;
    //   undefined *local_60;
    //   undefined4 local_58;
    //   undefined4 local_54;
    //   code *local_50;
    //   undefined *local_48;
    //   undefined8 local_40;
    //   ID local_30;
    //   undefined8 local_28;
    //   SEL local_20;
    //   ID local_18;
    //   local_20 = param_2;
    //   local_18 = self;
    //   bVar2 = enableAutoManor(self);
    //   if ((bVar2 & 1) != 0) {
    //     local_28 = _getCurrentDateString();
    //     IVar3 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    //     local_30 = NSUserDefaults::stringForKey_(IVar3,&cf_lastManorAnswerDate);
    //     (*(code *)PTR__objc_release_00124188)(IVar3);
    //     IVar3 = objc_stub::isEqualToString_(local_30,local_28);
    //     if ((IVar3 & 1) == 0) {
    //       objc_stub::recordStage_(local_18,&cf__Vck_WeQ_V_XRT_3zb1);
    //       objc_stub::executeManorScriptOnWebView_(local_18,&::cf__);
    //       dVar4 = _dispatch_time(0,1200000000);
    //       puVar1 = PTR___dispatch_main_q_00124240;
    //       local_60 = PTR___NSConcreteStackBlock_00124210;
    //       local_58 = 0xc2000000;
    //       local_54 = 0;
    //       local_50 = ___48__AntForestManager_answerManorClassroomQuestion__block_invoke;
    //       local_48 = &___block_descriptor_40_e8_32s_e5_v8__0l;
    //       local_40 = (*(code *)PTR__objc_retain_00124190)(local_18);
    //       _dispatch_after(dVar4,puVar1,&local_60);
    //       (*(code *)PTR__objc_release_00124188)(puVar1);
    //     }
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\answerManorClassroomQuestion.c）
}

#pragma mark - L2-结构 | applyOceanTask_sceneCode_taskTitle_ | 0x681d8
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\applyOceanTask_sceneCode_taskTitle_.c
- (id)applyOceanTask:(id)a0 sceneCode:(id)a1 taskTitle:(id)a2 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // void AntForestManager::applyOceanTask_sceneCode_taskTitle_
    //                (ID self,SEL param_2,ID param_3,ID param_4,ID param_5)
    // {
    //   ID IVar1;
    //   cfstringStruct *local_68;
    //   IVar1 = objc_stub::length(param_4);
    //   if (IVar1 == 0) {
    //     local_68 = &cf_ANTOCEAN_TASK;
    //   }
    //   else {
    //     local_68 = (cfstringStruct *)param_4;
    //   }
    //   applyVitalityTask_sceneCode_taskTitle_(self,param_3,(ID)local_68,param_5);
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\applyOceanTask_sceneCode_taskTitle_.c）
}

#pragma mark - L2-结构 | applyVitalityTask_sceneCode_ | 0x6814c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\applyVitalityTask_sceneCode_.c
- (id)applyVitalityTask:(id)a0 sceneCode:(id)a1 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // void AntForestManager::applyVitalityTask_sceneCode_(ID self,SEL param_2,ID param_3,ID param_4)
    // {
    //   applyVitalityTask_sceneCode_taskTitle_(self,param_3,param_4,0x125598);
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\applyVitalityTask_sceneCode_.c）
}

#pragma mark - L3-引用 | applyVitalityTask_sceneCode_taskTitle_ | 0x670d8
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\applyVitalityTask_sceneCode_taskTitle_.c
- (id)applyVitalityTask:(id)a0 sceneCode:(id)a1 taskTitle:(id)a2 {
    // L3 引用：368 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\applyVitalityTask_sceneCode_taskTitle_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L2-结构 | autoCollectBubbles | 0xabdb8
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\autoCollectBubbles.c
- (id)autoCollectBubbles {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // void AntForestManager::autoCollectBubbles(ID self,SEL param_2)
    // {
    //   autoCollectBubblesWithRush_(self,0);
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\autoCollectBubbles.c）
}

#pragma mark - L2-结构 | autoCollectBubblesOld | 0xaf138
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\autoCollectBubblesOld.c
- (id)autoCollectBubblesOld {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    //     */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // void AntForestManager::autoCollectBubblesOld(ID self,SEL param_2)
    // {
    //   undefined *puVar1;
    //   dispatch_time_t dVar2;
    //   undefined *local_58;
    //   undefined4 local_50;
    //   undefined4 local_4c;
    //   code *local_48;
    //   undefined *local_40;
    //   undefined8 local_38;
    //   SEL local_20;
    //   ID local_18;
    //   local_20 = param_2;
    //   local_18 = self;
    //   takeLook(self);
    //   dVar2 = _dispatch_time(0,2000000000);
    //   puVar1 = PTR___dispatch_main_q_00124240;
    //   local_58 = PTR___NSConcreteStackBlock_00124210;
    //   local_50 = 0xc2000000;
    //   local_4c = 0;
    //   local_48 = ___41__AntForestManager_autoCollectBubblesOld__block_invoke;
    //   local_40 = &___block_descriptor_40_e8_32s_e5_v8__0l;
    //   local_38 = (*(code *)PTR__objc_retain_00124190)(local_18);
    //   _dispatch_after(dVar2,puVar1,&local_58);
    //   (*(code *)PTR__objc_release_00124188)(puVar1);
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\autoCollectBubblesOld.c）
}

#pragma mark - L2-结构 | autoCollectBubblesV1 | 0xae340
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\autoCollectBubblesV1.c
- (id)autoCollectBubblesV1 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    //     */
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // void AntForestManager::autoCollectBubblesV1(ID self,SEL param_2)
    // {
    //   undefined *puVar1;
    //   ID IVar2;
    //   dispatch_time_t dVar3;
    //   ID IVar4;
    //   undefined *local_58;
    //   undefined4 local_50;
    //   undefined4 local_4c;
    //   code *local_48;
    //   undefined *local_40;
    //   undefined8 local_38;
    //   SEL local_20;
    //   ID local_18;
    //   local_20 = param_2;
    //   local_18 = self;
    //   IVar2 = sharedInstance((ID)PTR_AntForestManager_001416e8);
    //   queryTotalRank(IVar2);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   dVar3 = _dispatch_time(0,2000000000);
    //   puVar1 = PTR___dispatch_main_q_00124240;
    //   local_58 = PTR___NSConcreteStackBlock_00124210;
    //   local_50 = 0xc2000000;
    //   local_4c = 0;
    //   local_48 = ___40__AntForestManager_autoCollectBubblesV1__block_invoke;
    //   local_40 = &___block_descriptor_40_e8_32s_e5_v8__0l;
    //   local_38 = (*(code *)PTR__objc_retain_00124190)(local_18);
    //   _dispatch_after(dVar3,puVar1,&local_58);
    //   (*(code *)PTR__objc_release_00124188)(puVar1);
    //   IVar2 = local_18;
    //   IVar4 = objc_stub::failedTimes(local_18);
    //   objc_stub::setFailedTimes_(IVar2,(ulong)((int)IVar4 + 1));
    //   IVar2 = NSNotificationCenter::defaultCenter((ID)PTR__OBJC_CLASS___NSNotificationCenter_001417a8);
    //   NSNotificationCenter::postNotificationName_object_(IVar2,&cf_LogUpdated,0);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\autoCollectBubblesV1.c）
}

#pragma mark - L3-引用 | autoCollectBubblesWithRush_ | 0xabdec
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\autoCollectBubblesWithRush_.c
- (id)autoCollectBubblesWithRush:(BOOL)a0 {
    // L3 引用：535 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\autoCollectBubblesWithRush_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L1-精确 | autoCollectTimer | 0xd56fc
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\autoCollectTimer.c
- (id)autoCollectTimer {
    return _autoCollectTimer;
}

#pragma mark - L1-精确 | bridgeProbeHandler | 0xd5538
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\bridgeProbeHandler.c
- (id)bridgeProbeHandler {
    return _bridgeProbeHandler;
}

#pragma mark - M-人工逐句 | checkAndResetTodayEnergyIfNeeded | 0x5202c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\checkAndResetTodayEnergyIfNeeded.c
- (void)checkAndResetTodayEnergyIfNeeded {
    NSString *dateStr = [self getCurrentDateString];
    if (dateStr.length == 0) return;
    NSUserDefaults *ud = [NSUserDefaults standardUserDefaults];
    NSString *savedDate = [ud stringForKey:@"todayCollectedEnergyDate"];
    BOOL sameDay = savedDate.length != 0 && [savedDate isEqualToString:dateStr];
    if (sameDay) return;
    long long todayEnergy = [self todayCollectedEnergy];
    BOOL hadEnergy = YES;
    if (todayEnergy == 0) {
        hadEnergy = [ud integerForKey:@"todayCollectedEnergy"] != 0;
    }
    [self setTodayCollectedEnergy:0];
    [ud setInteger:0 forKey:@"todayCollectedEnergy"];
    [ud setObject:dateStr forKey:@"todayCollectedEnergyDate"];
    if (savedDate.length != 0) {
        [ud removeObjectForKey:@"oceanLimitReachedToday"];
        [ud removeObjectForKey:@"oceanCleanedFriendsToday"];
        @synchronized (self) {
            [_recordedCollectedBubbles removeAllObjects];
            [_pendingCollectBubbles removeAllObjects];
            [_todayCollectedAnimalKeys removeAllObjects];
        }
    }
    [ud synchronize];
    if (hadEnergy || savedDate.length != 0) {
        dispatch_async(dispatch_get_main_queue(), ^{
            // 证据: 00052320_____52_[AntForestManager_checkAndResetTodayEnergyIfNeeded]_block_invoke.c
            [[NSNotificationCenter defaultCenter] postNotificationName:@"LogUpdated" object:nil];
        });
    }
}

#pragma mark - L3-引用 | checkAndRunManorAutomations | 0x98f04
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\checkAndRunManorAutomations.c
- (id)checkAndRunManorAutomations {
    // L3 引用：83 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\checkAndRunManorAutomations.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L3-引用 | checkAndTriggerPageActionsForUrl_ | 0x5c6c0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\checkAndTriggerPageActionsForUrl_.c
- (id)checkAndTriggerPageActionsForUrl:(id)a0 {
    // L3 引用：85 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\checkAndTriggerPageActionsForUrl_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - M-人工逐句 | checkScanDeadlockWatchdog | 0x51a80
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\checkScanDeadlockWatchdog.c
- (void)checkScanDeadlockWatchdog {
    if (![self isScanRunning]) return;
    NSTimeInterval nowTs = [[NSDate date] timeIntervalSince1970];
    double start = [self lastScanStartTime];
    if (start > 0.0 && nowTs - start > 35.0) {
        [self recordStage:0x12b9f8];
        [self setIsScanRunning:NO];
        _takeLookRunning = NO;
        _takeLookWaitingForFriend = NO;
        _takeLookCurrentFriendId = nil;
        _selfPriorityPending = NO;
    }
}

#pragma mark - L3-引用 | checkScheduledCollect | 0x53f4c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\checkScheduledCollect.c
- (id)checkScheduledCollect {
    // L3 引用：78 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\checkScheduledCollect.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L2-结构 | checkScheduledWater | 0x4e6c8
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\checkScheduledWater.c
- (id)checkScheduledWater {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // void AntForestManager::checkScheduledWater(ID self,SEL param_2)
    // {
    //   bool bVar1;
    //   ID IVar2;
    //   ID IVar3;
    //   ID IVar4;
    //   bVar1 = enableAutoWater(self);
    //   if ((bVar1 & 1) != 0) {
    //     IVar2 = _objc_alloc_init(PTR__OBJC_CLASS___NSDateFormatter_00141728);
    //     NSDateFormatter::setDateFormat_(IVar2,&cf_HH_mm);
    //     IVar3 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    //     IVar4 = NSDateFormatter::stringFromDate_(IVar2);
    //     (*(code *)PTR__objc_release_00124188)(IVar3);
    //     IVar3 = waterScheduledTimes(self);
    //     IVar4 = objc_stub::containsObject_(IVar3,IVar4);
    //     (*(code *)PTR__objc_release_00124188)(IVar3);
    //     if ((IVar4 & 1) != 0) {
    //       NSDateFormatter::setDateFormat_(IVar2,&cf_yyyy_MM_ddHH_mm);
    //       IVar3 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    //       IVar2 = NSDateFormatter::stringFromDate_(IVar2);
    //       (*(code *)PTR__objc_release_00124188)(IVar3);
    //       IVar3 = objc_stub::isEqualToString_(_lastWaterScheduledMinute,IVar2);
    //       if ((IVar3 & 1) == 0) {
    //         _lastWaterScheduledMinute = IVar2;
    //         startWateringSelectedFriendsWithReason_(self,0x12b7f8);
    //       }
    //     }
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\checkScheduledWater.c）
}

#pragma mark - L1-精确 | claimAllVisibleAIFishRewardsOnWebView | 0x91568
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\claimAllVisibleAIFishRewardsOnWebView.c
- (void)claimAllVisibleAIFishRewardsOnWebView {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | claimAllVisibleFarmRewardsOnWebView | 0x8fc14
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\claimAllVisibleFarmRewardsOnWebView.c
- (void)claimAllVisibleFarmRewardsOnWebView {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | claimAllVisibleMonopolyRewardsOnWebView | 0x90918
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\claimAllVisibleMonopolyRewardsOnWebView.c
- (void)claimAllVisibleMonopolyRewardsOnWebView {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | claimAllVisibleRewardTaskRewardsOnWebView | 0x923f4
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\claimAllVisibleRewardTaskRewardsOnWebView.c
- (void)claimAllVisibleRewardTaskRewardsOnWebView {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | claimVitalityStageAwardsIfNeeded | 0x6b31c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\claimVitalityStageAwardsIfNeeded.c
- (void)claimVitalityStageAwardsIfNeeded {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L3-引用 | cleanFriendsOcean_ | 0x59ea8
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\cleanFriendsOcean_.c
- (id)cleanFriendsOcean:(id)a0 {
    // L3 引用：87 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\cleanFriendsOcean_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L3-引用 | cleanMyOcean | 0x598c8
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\cleanMyOcean.c
- (id)cleanMyOcean {
    // L3 引用：121 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\cleanMyOcean.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L2-结构 | cleanMyOceanThoroughly | 0x59508
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\cleanMyOceanThoroughly.c
- (id)cleanMyOceanThoroughly {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // void AntForestManager::cleanMyOceanThoroughly(ID self,SEL param_2)
    // {
    //   bool bVar1;
    //   bool bVar2;
    //   bool bVar3;
    //   bool bVar4;
    //   ulong uVar5;
    //   ID local_38;
    //   ID local_28;
    //   uVar5 = _isWithinTaskActiveHours();
    //   if ((uVar5 & 1) != 0) {
    //     bVar4 = enableCleanOcean(self);
    //     bVar2 = false;
    //     bVar1 = false;
    //     bVar3 = true;
    //     if ((bVar4 & 1) != 0) {
    //       local_28 = jsBridge(self);
    //       bVar2 = true;
    //       bVar3 = false;
    //       bVar1 = local_28 == 0;
    //       if (bVar1) {
    //         local_38 = oceanBridge(self);
    //         bVar3 = local_38 == 0;
    //       }
    //     }
    //     if (bVar1) {
    //       (*(code *)PTR__objc_release_00124188)(local_38);
    //     }
    //     if (bVar2) {
    //       (*(code *)PTR__objc_release_00124188)(local_28);
    //     }
    //     if (!bVar3) {
    //       _myOceanCleanCount = 0;
    //       cleanMyOcean(self);
    //     }
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\cleanMyOceanThoroughly.c）
}

#pragma mark - L2-结构 | clearProbeLogs | 0x50e74
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\clearProbeLogs.c
- (id)clearProbeLogs {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // void AntForestManager::clearProbeLogs(ID self,SEL param_2)
    // {
    //   undefined8 uVar1;
    //   dispatch_queue_t pdVar2;
    //   uVar1 = (*(code *)PTR__objc_retain_00124190)(_patrolProbeLogs);
    //   _objc_sync_enter();
    //   objc_stub::removeAllObjects(_patrolProbeLogs);
    //   _objc_sync_exit(uVar1);
    //   (*(code *)PTR__objc_release_00124188)(uVar1);
    //   pdVar2 = _dispatch_get_global_queue(-0x8000,0);
    //   _dispatch_async(pdVar2,&___block_literal_global_414);
    //   (*(code *)PTR__objc_release_00124188)(pdVar2);
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\clearProbeLogs.c）
}

#pragma mark - L2-结构 | closeManorTaskPanelOnWebView | 0x93da0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\closeManorTaskPanelOnWebView.c
- (id)closeManorTaskPanelOnWebView {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // void AntForestManager::closeManorTaskPanelOnWebView(ID self,SEL param_2)
    // {
    //   executeManorScriptOnWebView_(self,0x12f7f8);
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\closeManorTaskPanelOnWebView.c）
}

#pragma mark - L3-引用 | collectBubbles_bubblesId_ | 0x589a0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\collectBubbles_bubblesId_.c
- (id)collectBubbles:(id)a0 bubblesId:(id)a1 {
    // L3 引用：170 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\collectBubbles_bubblesId_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L3-引用 | collectFarmChickenManure | 0x92408
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\collectFarmChickenManure.c
- (id)collectFarmChickenManure {
    // L3 引用：78 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\collectFarmChickenManure.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L1-精确 | collectInterval | 0xd6798
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\collectInterval.c
- (double)collectInterval {
    return _collectInterval;
}

#pragma mark - L2-结构 | collectManorChickenManure | 0x98dc8
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\collectManorChickenManure.c
- (id)collectManorChickenManure {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // void AntForestManager::collectManorChickenManure(ID self,SEL param_2)
    // {
    //   bool bVar1;
    //   undefined8 uVar2;
    //   ID IVar3;
    //   ID IVar4;
    //   double extraout_d0;
    //   bVar1 = enableAutoManor(self);
    //   if ((bVar1 & 1) != 0) {
    //     uVar2 = _getCurrentDateString();
    //     IVar3 = lastManorManureCollectDate(self);
    //     IVar4 = objc_stub::isEqualToString_(IVar3,uVar2);
    //     (*(code *)PTR__objc_release_00124188)(IVar3);
    //     if ((IVar4 & 1) == 0) {
    //       IVar3 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    //       NSDate::timeIntervalSince1970(IVar3);
    //       (*(code *)PTR__objc_release_00124188)(IVar3);
    //       if (15.0 <= extraout_d0 - _collectManorChickenManure_lastCollectTime) {
    //         _collectManorChickenManure_lastCollectTime = extraout_d0;
    //         executeManorScriptOnWebView_(self,0x12fe38);
    //       }
    //     }
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\collectManorChickenManure.c）
}

#pragma mark - L3-引用 | collectManorChickenManurePot_ | 0x98670
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\collectManorChickenManurePot_.c
- (id)collectManorChickenManurePot:(id)a0 {
    // L3 引用：130 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\collectManorChickenManurePot_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L3-引用 | collectMaturedWaitingBubbles | 0x52380
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\collectMaturedWaitingBubbles.c
- (id)collectMaturedWaitingBubbles {
    // L3 引用：509 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\collectMaturedWaitingBubbles.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L3-引用 | collectMonopolyCreatureEnergyWithCode_shortDay_energy_name_ | 0x56bd8
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\collectMonopolyCreatureEnergyWithCode_shortDay_energy_name_.c
- (id)collectMonopolyCreatureEnergyWithCode:(id)a0 shortDay:(id)a1 energy:(long long)a2 name:(id)a3 {
    // L3 引用：117 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\collectMonopolyCreatureEnergyWithCode_shortDay_energy_name_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L3-引用 | consumeTakeLookFriend_ | 0x556d8
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\consumeTakeLookFriend_.c
- (BOOL)consumeTakeLookFriend:(id)a0 {
    // L3 引用：101 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\consumeTakeLookFriend_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L2-结构 | doAwardCenter | 0x66070
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\doAwardCenter.c
- (id)doAwardCenter {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // void AntForestManager::doAwardCenter(ID self,SEL param_2)
    // {
    //   bool bVar1;
    //   ID IVar2;
    //   double extraout_d0;
    //   bVar1 = enableAutoFarmTasks(self);
    //   if ((bVar1 & 1) != 0) {
    //     IVar2 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    //     NSDate::timeIntervalSince1970(IVar2);
    //     (*(code *)PTR__objc_release_00124188)(IVar2);
    //     if (300.0 <= extraout_d0 - _doAwardCenter_lastAwardTime) {
    //       _doAwardCenter_lastAwardTime = extraout_d0;
    //       IVar2 = (*(code *)PTR__objc_retain_00124190)(&::cf__);
    //       executeFarmScriptOnWebView_(self,IVar2);
    //     }
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\doAwardCenter.c）
}

#pragma mark - L3-引用 | doManorFarmTaskWithBizKey_ | 0x94370
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\doManorFarmTaskWithBizKey_.c
- (id)doManorFarmTaskWithBizKey:(id)a0 {
    // L3 引用：77 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\doManorFarmTaskWithBizKey_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L2-结构 | doOrchardChangeSeed | 0x65944
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\doOrchardChangeSeed.c
- (id)doOrchardChangeSeed {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Restarted to delay deadcode elimination for space: ram */
    // void AntForestManager::doOrchardChangeSeed(ID self,SEL param_2)
    // {
    //   undefined *self;
    //   bool bVar1;
    //   ID IVar2;
    //   ID IVar3;
    //   ID IVar4;
    //   double extraout_d0;
    //   ID local_98;
    //   ID local_48;
    //   bVar1 = enableAutoFarmTasks(self);
    //   if ((bVar1 & 1) != 0) {
    //     IVar2 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    //     NSDate::timeIntervalSince1970(IVar2);
    //     (*(code *)PTR__objc_release_00124188)(IVar2);
    //     if (120.0 <= extraout_d0 - _doOrchardChangeSeed_lastSeedTime) {
    //       _doOrchardChangeSeed_lastSeedTime = extraout_d0;
    //       IVar2 = farmBridge(self);
    //       if (IVar2 == 0) {
    //         local_98 = jsBridge(self);
    //         local_48 = local_98;
    //       }
    //       else {
    //         local_98 = IVar2;
    //       }
    //       IVar3 = (*(code *)PTR__objc_retain_00124190)(local_98);
    //       if (IVar2 == 0) {
    //         (*(code *)PTR__objc_release_00124188)(local_48);
    //       }
    //       (*(code *)PTR__objc_release_00124188)(IVar2);
    //       if (IVar3 == 0) {
    //         IVar2 = (*(code *)PTR__objc_retain_00124190)(&::cf__);
    //         executeFarmScriptOnWebView_(self,IVar2);
    //         recordStage_(self,0x12d1f8);
    //       }
    //       else {
    //         NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__ld);
    //         self = PTR__OBJC_CLASS___NSString_001416d0;
    //         IVar2 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
    //         IVar4 = NSString::stringWithFormat_
    //                           ((ID)self,&
    //                                     cf____handlerName___rpc___data____operationType___com_alipay_antfarm_orchardSeedList___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____from___SEED_LIST___page__0____getResponse__true___callbackId___rpc_______seedl___
    //                           );
    //         (*(code *)PTR__objc_release_00124188)(IVar2);
    //         IVar2 = effectiveUrlForBridge_(self,IVar3);
    //         safeFlushBridge_message_url_(self,IVar3,IVar4,IVar2);
    //         (*(code *)PTR__objc_release_00124188)(IVar2);
    //         recordStage_(self,0x12d1b8);
    //       }
    //     }
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\doOrchardChangeSeed.c）
}

#pragma mark - L2-结构 | doTreasureBox | 0x65f80
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\doTreasureBox.c
- (id)doTreasureBox {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // void AntForestManager::doTreasureBox(ID self,SEL param_2)
    // {
    //   bool bVar1;
    //   ID IVar2;
    //   double extraout_d0;
    //   bVar1 = enableAutoFarmTasks(self);
    //   if ((bVar1 & 1) != 0) {
    //     IVar2 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    //     NSDate::timeIntervalSince1970(IVar2);
    //     (*(code *)PTR__objc_release_00124188)(IVar2);
    //     if (180.0 <= extraout_d0 - _doTreasureBox_lastBoxTime) {
    //       _doTreasureBox_lastBoxTime = extraout_d0;
    //       IVar2 = (*(code *)PTR__objc_retain_00124190)(&::cf__);
    //       executeFarmScriptOnWebView_(self,IVar2);
    //     }
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\doTreasureBox.c）
}

#pragma mark - L3-引用 | dumpLogSnapshot_ | 0xaf624
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\dumpLogSnapshot_.c
- (BOOL)dumpLogSnapshot:(id)a0 {
    // L3 引用：223 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\dumpLogSnapshot_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L2-结构 | dumpLogToFixedPath | 0xaf520
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\dumpLogToFixedPath.c
- (BOOL)dumpLogToFixedPath {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // bool AntForestManager::dumpLogToFixedPath(ID self,SEL param_2)
    // {
    //   bool bVar1;
    //   undefined8 uVar2;
    //   ID self;
    //   ID IVar3;
    //   uVar2 = (*(code *)PTR__objc_retain_00124190)(self);
    //   _objc_sync_enter();
    //   self = logRecord(self);
    //   IVar3 = objc_stub::copy(self);
    //   (*(code *)PTR__objc_release_00124188)(0);
    //   (*(code *)PTR__objc_release_00124188)(self);
    //   _objc_sync_exit(uVar2);
    //   (*(code *)PTR__objc_release_00124188)(uVar2);
    //   bVar1 = dumpLogSnapshot_(self,IVar3);
    //   return bVar1;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\dumpLogToFixedPath.c）
}

#pragma mark - L3-引用 | effectiveUrlForBridge_ | 0x5b3b8
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\effectiveUrlForBridge_.c
- (id)effectiveUrlForBridge:(id)a0 {
    // L3 引用：139 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\effectiveUrlForBridge_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L3-引用 | effectiveUrlForSceneCode_ | 0x5ae48
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\effectiveUrlForSceneCode_.c
- (id)effectiveUrlForSceneCode:(id)a0 {
    // L3 引用：141 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\effectiveUrlForSceneCode_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L1-精确 | enableAutoAIFish | 0xd61c8
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\enableAutoAIFish.c
- (BOOL)enableAutoAIFish {
    return _enableAutoAIFish & 1;
}

#pragma mark - L1-精确 | enableAutoCollect | 0xd5840
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\enableAutoCollect.c
- (BOOL)enableAutoCollect {
    return _enableAutoCollect & 1;
}

#pragma mark - L1-精确 | enableAutoEarn | 0xd5918
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\enableAutoEarn.c
- (BOOL)enableAutoEarn {
    return _enableAutoEarn & 1;
}

#pragma mark - L1-精确 | enableAutoFarmTasks | 0xd6210
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\enableAutoFarmTasks.c
- (BOOL)enableAutoFarmTasks {
    return _enableAutoFarmTasks & 1;
}

#pragma mark - L1-精确 | enableAutoManor | 0xd6258
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\enableAutoManor.c
- (BOOL)enableAutoManor {
    return _enableAutoManor & 1;
}

#pragma mark - L1-精确 | enableAutoOceanTasks | 0xd5c88
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\enableAutoOceanTasks.c
- (BOOL)enableAutoOceanTasks {
    return _enableAutoOceanTasks & 1;
}

#pragma mark - L1-精确 | enableAutoPatrol | 0xd609c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\enableAutoPatrol.c
- (BOOL)enableAutoPatrol {
    return _enableAutoPatrol & 1;
}

#pragma mark - L1-精确 | enableAutoPatrolNew | 0xd60e4
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\enableAutoPatrolNew.c
- (BOOL)enableAutoPatrolNew {
    return _enableAutoPatrolNew & 1;
}

#pragma mark - L1-精确 | enableAutoRain | 0xd58d0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\enableAutoRain.c
- (BOOL)enableAutoRain {
    return _enableAutoRain & 1;
}

#pragma mark - L1-精确 | enableAutoRevive | 0xd5960
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\enableAutoRevive.c
- (BOOL)enableAutoRevive {
    return _enableAutoRevive & 1;
}

#pragma mark - L1-精确 | enableAutoRewardTasks | 0xd612c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\enableAutoRewardTasks.c
- (BOOL)enableAutoRewardTasks {
    return _enableAutoRewardTasks & 1;
}

#pragma mark - L1-精确 | enableAutoWater | 0xd5a88
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\enableAutoWater.c
- (BOOL)enableAutoWater {
    return _enableAutoWater & 1;
}

#pragma mark - L1-精确 | enableBackgroundLoop | 0xd59a8
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\enableBackgroundLoop.c
- (BOOL)enableBackgroundLoop {
    return _enableBackgroundLoop & 1;
}

#pragma mark - L1-精确 | enableCleanOcean | 0xd5c40
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\enableCleanOcean.c
- (BOOL)enableCleanOcean {
    return _enableCleanOcean & 1;
}

#pragma mark - L1-精确 | enableModuleAntstall | 0xd62e8
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\enableModuleAntstall.c
- (BOOL)enableModuleAntstall {
    return _enableModuleAntstall & 1;
}

#pragma mark - L1-精确 | enableModuleDodo | 0xd6450
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\enableModuleDodo.c
- (BOOL)enableModuleDodo {
    return _enableModuleDodo & 1;
}

#pragma mark - L1-精确 | enableModuleGoldenbean | 0xd62a0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\enableModuleGoldenbean.c
- (BOOL)enableModuleGoldenbean {
    return _enableModuleGoldenbean & 1;
}

#pragma mark - L1-精确 | enableModuleLoanpromo | 0xd63c0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\enableModuleLoanpromo.c
- (BOOL)enableModuleLoanpromo {
    return _enableModuleLoanpromo & 1;
}

#pragma mark - L1-精确 | enableModuleNeverland | 0xd6378
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\enableModuleNeverland.c
- (BOOL)enableModuleNeverland {
    return _enableModuleNeverland & 1;
}

#pragma mark - L1-精确 | enableModuleReading | 0xd6408
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\enableModuleReading.c
- (BOOL)enableModuleReading {
    return _enableModuleReading & 1;
}

#pragma mark - L1-精确 | enableModuleSesame | 0xd6498
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\enableModuleSesame.c
- (BOOL)enableModuleSesame {
    return _enableModuleSesame & 1;
}

#pragma mark - L1-精确 | enableModuleSports | 0xd6330
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\enableModuleSports.c
- (BOOL)enableModuleSports {
    return _enableModuleSports & 1;
}

#pragma mark - L1-精确 | enableScheduledCollect | 0xd59f0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\enableScheduledCollect.c
- (BOOL)enableScheduledCollect {
    return _enableScheduledCollect & 1;
}

#pragma mark - L1-精确 | enableSelfCollect | 0xd5888
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\enableSelfCollect.c
- (BOOL)enableSelfCollect {
    return _enableSelfCollect & 1;
}

#pragma mark - L1-精确 | enableWaterOnLaunch | 0xd5ad0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\enableWaterOnLaunch.c
- (BOOL)enableWaterOnLaunch {
    return _enableWaterOnLaunch & 1;
}

#pragma mark - M-人工逐句 | ensureBackgroundPulseTimer | 0x5170c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\ensureBackgroundPulseTimer.c
- (void)ensureBackgroundPulseTimer {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        // 证据: 000517dc_____46_[AntForestManager_ensureBackgroundPulseTimer]_block_invoke.c
        dispatch_queue_t queue = dispatch_queue_create("com.antforest.backgroundPulse", DISPATCH_QUEUE_SERIAL);
        _sBackgroundPulseTimer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, queue);
        dispatch_source_set_timer(_sBackgroundPulseTimer, dispatch_time(0, 0), 5ull * NSEC_PER_SEC,
                                  100ull * NSEC_PER_MSEC);
        __weak typeof(self) weakSelf = self;
        dispatch_source_set_event_handler(_sBackgroundPulseTimer, ^{
            __strong typeof(weakSelf) strongSelf = weakSelf;
            // 事件块 _block_invoke_2 单独反编译，见证据文件 00051934
        });
        dispatch_resume(_sBackgroundPulseTimer);
    });
}

#pragma mark - M-人工逐句 | ensureMaturedBubbleTimer | 0x513e4
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\ensureMaturedBubbleTimer.c
- (void)ensureMaturedBubbleTimer {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        // 伪代码块 ___..._ensureMaturedBubbleTimer__block_invoke 未单独反编译
        // 作用：成熟气泡到点轮询（见 com.antforest.maturedBubble）
    });
}

#pragma mark - L3-引用 | enterManorFarm | 0x9700c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\enterManorFarm.c
- (id)enterManorFarm {
    // L3 引用：131 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\enterManorFarm.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L3-引用 | exchangeVitalityTaskAsset_sceneCode_taskTitle_caQuotaId_ | 0x682bc
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\exchangeVitalityTaskAsset_sceneCode_taskTitle_caQuotaId_.c
- (id)exchangeVitalityTaskAsset:(id)a0 sceneCode:(id)a1 taskTitle:(id)a2 caQuotaId:(id)a3 {
    // L3 引用：62 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\exchangeVitalityTaskAsset_sceneCode_taskTitle_caQuotaId_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L2-结构 | executeAIFishScriptOnWebView_ | 0x9092c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\executeAIFishScriptOnWebView_.c
- (id)executeAIFishScriptOnWebView:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    //     */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // void AntForestManager::executeAIFishScriptOnWebView_(ID self,SEL param_2,ID param_3)
    // {
    //   undefined *puVar1;
    //   ID IVar2;
    //   undefined *local_60;
    //   undefined4 local_58;
    //   undefined4 local_54;
    //   code *local_50;
    //   undefined *local_48;
    //   undefined8 local_40;
    //   undefined8 local_38;
    //   ID local_28;
    //   SEL local_20;
    //   ID local_18;
    //   local_28 = param_3;
    //   local_20 = param_2;
    //   local_18 = self;
    //   IVar2 = objc_stub::length(param_3);
    //   puVar1 = PTR___dispatch_main_q_00124240;
    //   if (IVar2 != 0) {
    //     local_60 = PTR___NSConcreteStackBlock_00124210;
    //     local_58 = 0xc2000000;
    //     local_54 = 0;
    //     local_50 = ___49__AntForestManager_executeAIFishScriptOnWebView___block_invoke;
    //     local_48 = &___block_descriptor_48_e8_32s40s_e5_v8__0l;
    //     local_40 = (*(code *)PTR__objc_retain_00124190)(local_18);
    //     local_38 = (*(code *)PTR__objc_retain_00124190)(local_28);
    //     _dispatch_async(puVar1,&local_60);
    //     (*(code *)PTR__objc_release_00124188)(puVar1);
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\executeAIFishScriptOnWebView_.c）
}

#pragma mark - L2-结构 | executeClassroomAnswerScript | 0x93a84
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\executeClassroomAnswerScript.c
- (id)executeClassroomAnswerScript {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // void AntForestManager::executeClassroomAnswerScript(ID self,SEL param_2)
    // {
    //   undefined8 uVar1;
    //   ID self;
    //   executeManorScriptOnWebView_(self,0x12f718);
    //   uVar1 = _getCurrentDateString();
    //   self = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    //   NSUserDefaults::setObject_forKey_(self,uVar1,&cf_lastManorAnswerDate);
    //   (*(code *)PTR__objc_release_00124188)(self);
    //   recordStage_(self,0x12f758);
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\executeClassroomAnswerScript.c）
}

#pragma mark - L2-结构 | executeFarmScriptOnWebView_ | 0x8ef78
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\executeFarmScriptOnWebView_.c
- (id)executeFarmScriptOnWebView:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    //     */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // void AntForestManager::executeFarmScriptOnWebView_(ID self,SEL param_2,ID param_3)
    // {
    //   undefined *puVar1;
    //   ID IVar2;
    //   undefined *local_60;
    //   undefined4 local_58;
    //   undefined4 local_54;
    //   code *local_50;
    //   undefined *local_48;
    //   undefined8 local_40;
    //   undefined8 local_38;
    //   ID local_28;
    //   SEL local_20;
    //   ID local_18;
    //   local_28 = param_3;
    //   local_20 = param_2;
    //   local_18 = self;
    //   IVar2 = objc_stub::length(param_3);
    //   puVar1 = PTR___dispatch_main_q_00124240;
    //   if (IVar2 != 0) {
    //     local_60 = PTR___NSConcreteStackBlock_00124210;
    //     local_58 = 0xc2000000;
    //     local_54 = 0;
    //     local_50 = ___47__AntForestManager_executeFarmScriptOnWebView___block_invoke;
    //     local_48 = &___block_descriptor_48_e8_32s40s_e5_v8__0l;
    //     local_40 = (*(code *)PTR__objc_retain_00124190)(local_18);
    //     local_38 = (*(code *)PTR__objc_retain_00124190)(local_28);
    //     _dispatch_async(puVar1,&local_60);
    //     (*(code *)PTR__objc_release_00124188)(puVar1);
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\executeFarmScriptOnWebView_.c）
}

#pragma mark - L2-结构 | executeManorScriptOnWebView_ | 0x92938
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\executeManorScriptOnWebView_.c
- (id)executeManorScriptOnWebView:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    //     */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // void AntForestManager::executeManorScriptOnWebView_(ID self,SEL param_2,ID param_3)
    // {
    //   undefined *puVar1;
    //   ID IVar2;
    //   undefined *local_60;
    //   undefined4 local_58;
    //   undefined4 local_54;
    //   code *local_50;
    //   undefined *local_48;
    //   undefined8 local_40;
    //   undefined8 local_38;
    //   ID local_28;
    //   SEL local_20;
    //   ID local_18;
    //   local_28 = param_3;
    //   local_20 = param_2;
    //   local_18 = self;
    //   IVar2 = objc_stub::length(param_3);
    //   puVar1 = PTR___dispatch_main_q_00124240;
    //   if (IVar2 != 0) {
    //     local_60 = PTR___NSConcreteStackBlock_00124210;
    //     local_58 = 0xc2000000;
    //     local_54 = 0;
    //     local_50 = ___48__AntForestManager_executeManorScriptOnWebView___block_invoke;
    //     local_48 = &___block_descriptor_48_e8_32s40s_e5_v8__0l;
    //     local_40 = (*(code *)PTR__objc_retain_00124190)(local_18);
    //     local_38 = (*(code *)PTR__objc_retain_00124190)(local_28);
    //     _dispatch_async(puVar1,&local_60);
    //     (*(code *)PTR__objc_release_00124188)(puVar1);
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\executeManorScriptOnWebView_.c）
}

#pragma mark - L2-结构 | executeManorTaskProcessScript | 0x93d1c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\executeManorTaskProcessScript.c
- (id)executeManorTaskProcessScript {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // void AntForestManager::executeManorTaskProcessScript(ID self,SEL param_2)
    // {
    //   executeManorScriptOnWebView_(self,0x12f7b8);
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\executeManorTaskProcessScript.c）
}

#pragma mark - L2-结构 | executeMonopolyScriptOnWebView_ | 0x8fc28
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\executeMonopolyScriptOnWebView_.c
- (id)executeMonopolyScriptOnWebView:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    //     */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // void AntForestManager::executeMonopolyScriptOnWebView_(ID self,SEL param_2,ID param_3)
    // {
    //   undefined *puVar1;
    //   ID IVar2;
    //   undefined *local_60;
    //   undefined4 local_58;
    //   undefined4 local_54;
    //   code *local_50;
    //   undefined *local_48;
    //   undefined8 local_40;
    //   undefined8 local_38;
    //   ID local_28;
    //   SEL local_20;
    //   ID local_18;
    //   local_28 = param_3;
    //   local_20 = param_2;
    //   local_18 = self;
    //   IVar2 = objc_stub::length(param_3);
    //   puVar1 = PTR___dispatch_main_q_00124240;
    //   if (IVar2 != 0) {
    //     local_60 = PTR___NSConcreteStackBlock_00124210;
    //     local_58 = 0xc2000000;
    //     local_54 = 0;
    //     local_50 = ___51__AntForestManager_executeMonopolyScriptOnWebView___block_invoke;
    //     local_48 = &___block_descriptor_48_e8_32s40s_e5_v8__0l;
    //     local_40 = (*(code *)PTR__objc_retain_00124190)(local_18);
    //     local_38 = (*(code *)PTR__objc_retain_00124190)(local_28);
    //     _dispatch_async(puVar1,&local_60);
    //     (*(code *)PTR__objc_release_00124188)(puVar1);
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\executeMonopolyScriptOnWebView_.c）
}

#pragma mark - L2-结构 | executeNextVitalityTask | 0x6c23c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\executeNextVitalityTask.c
- (id)executeNextVitalityTask {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    //     */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // void AntForestManager::executeNextVitalityTask(ID self,SEL param_2)
    // {
    //   undefined *puVar1;
    //   puVar1 = PTR___dispatch_main_q_00124240;
    //   (*(code *)PTR__objc_retain_00124190)(self);
    //   _dispatch_async(puVar1);
    //   (*(code *)PTR__objc_release_00124188)(puVar1);
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\executeNextVitalityTask.c）
}

#pragma mark - L2-结构 | executeRewardTaskScriptOnWebView_ | 0x9157c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\executeRewardTaskScriptOnWebView_.c
- (id)executeRewardTaskScriptOnWebView:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    //     */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // void AntForestManager::executeRewardTaskScriptOnWebView_(ID self,SEL param_2,ID param_3)
    // {
    //   undefined *puVar1;
    //   ID IVar2;
    //   undefined *local_60;
    //   undefined4 local_58;
    //   undefined4 local_54;
    //   code *local_50;
    //   undefined *local_48;
    //   undefined8 local_40;
    //   undefined8 local_38;
    //   ID local_28;
    //   SEL local_20;
    //   ID local_18;
    //   local_28 = param_3;
    //   local_20 = param_2;
    //   local_18 = self;
    //   IVar2 = objc_stub::length(param_3);
    //   puVar1 = PTR___dispatch_main_q_00124240;
    //   if (IVar2 != 0) {
    //     local_60 = PTR___NSConcreteStackBlock_00124210;
    //     local_58 = 0xc2000000;
    //     local_54 = 0;
    //     local_50 = ___53__AntForestManager_executeRewardTaskScriptOnWebView___block_invoke;
    //     local_48 = &___block_descriptor_48_e8_32s40s_e5_v8__0l;
    //     local_40 = (*(code *)PTR__objc_retain_00124190)(local_18);
    //     local_38 = (*(code *)PTR__objc_retain_00124190)(local_28);
    //     _dispatch_async(puVar1,&local_60);
    //     (*(code *)PTR__objc_release_00124188)(puVar1);
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\executeRewardTaskScriptOnWebView_.c）
}

#pragma mark - L3-引用 | extractNameFromDictionary_ | 0x0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\extractNameFromDictionary_.c
- (id)extractNameFromDictionary:(id)a0 {
    // L3 引用：130 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\extractNameFromDictionary_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L3-引用 | extractUserIdFromDictionary_ | 0x0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\extractUserIdFromDictionary_.c
- (id)extractUserIdFromDictionary:(id)a0 {
    // L3 引用：139 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\extractUserIdFromDictionary_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L1-精确 | failedTimes | 0xd6758
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\failedTimes.c
- (int)failedTimes {
    return _failedTimes;
}

#pragma mark - L1-精确 | farmBridge | 0xd5e38
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\farmBridge.c
- (id)farmBridge {
    return _farmBridge;
}

#pragma mark - L1-精确 | farmH5Url | 0xd5e98
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\farmH5Url.c
- (id)farmH5Url {
    return _farmH5Url;
}

#pragma mark - L3-引用 | feedManorChicken | 0x97658
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\feedManorChicken.c
- (id)feedManorChicken {
    // L3 引用：316 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\feedManorChicken.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L2-结构 | finishManorTask_sceneCode_taskTitle_ | 0x93e0c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\finishManorTask_sceneCode_taskTitle_.c
- (id)finishManorTask:(id)a0 sceneCode:(id)a1 taskTitle:(id)a2 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // void AntForestManager::finishManorTask_sceneCode_taskTitle_
    //                (ID self,SEL param_2,ID param_3,ID param_4,ID param_5)
    // {
    //   bool bVar1;
    //   ID IVar2;
    //   bVar1 = enableAutoManor(self);
    //   if (((bVar1 & 1) != 0) && (IVar2 = objc_stub::length(param_3), IVar2 != 0)) {
    //     doManorFarmTaskWithBizKey_(self,param_3);
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\finishManorTask_sceneCode_taskTitle_.c）
}

#pragma mark - L3-引用 | finishVitalityTask_sceneCode_taskTitle_ | 0x686dc
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\finishVitalityTask_sceneCode_taskTitle_.c
- (id)finishVitalityTask:(id)a0 sceneCode:(id)a1 taskTitle:(id)a2 {
    // L3 引用：438 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\finishVitalityTask_sceneCode_taskTitle_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L3-引用 | friendDisplayNameForUser_ | 0x47ee4
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\friendDisplayNameForUser_.c
- (id)friendDisplayNameForUser:(id)a0 {
    // L3 引用：108 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\friendDisplayNameForUser_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L1-精确 | friendsBubbles | 0xd55dc
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\friendsBubbles.c
- (id)friendsBubbles {
    return _friendsBubbles;
}

#pragma mark - L3-引用 | friendsName | 0x96338
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\friendsName.c
- (id)friendsName {
    // L3 引用：72 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\friendsName.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L3-引用 | friendsRank | 0x95e0c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\friendsRank.c
- (id)friendsRank {
    // L3 引用：70 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\friendsRank.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L2-结构 | getNumberRandom_ | 0x0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\getNumberRandom_.c
- (id)getNumberRandom:(int)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
    // ID AntForestManager::getNumberRandom_(ID self,SEL param_2,int param_3)
    // {
    //   ID IVar1;
    //   int local_34;
    //   ID local_30;
    //   local_30 = (*(code *)PTR__objc_retain_00124190)(&cf___);
    //   for (local_34 = 0; local_34 < (int)param_3; local_34 = local_34 + 1) {
    //     _arc4random();
    //     IVar1 = objc_stub::stringByAppendingFormat_(local_30,&cf__i);
    //     (*(code *)PTR__objc_release_00124188)(local_30);
    //     local_30 = IVar1;
    //   }
    //   IVar1 = (*(code *)PTR__objc_retain_00124190)(local_30);
    //   return IVar1;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\getNumberRandom_.c）
}

#pragma mark - L2-结构 | getUserName_ | 0xaf398
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\getUserName_.c
- (id)getUserName:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
    // ID AntForestManager::getUserName_(ID self,SEL param_2,ID param_3)
    // {
    //   ID IVar1;
    //   cfstringStruct *local_80;
    //   cfstringStruct *local_70;
    //   local_70 = (cfstringStruct *)friendDisplayNameForUser_(self,param_3);
    //   if (local_70 == (cfstringStruct *)0x0) {
    //     if (param_3 == 0) {
    //       local_80 = &cf___;
    //     }
    //     else {
    //       local_80 = (cfstringStruct *)param_3;
    //     }
    //     local_70 = local_80;
    //   }
    //   IVar1 = (*(code *)PTR__objc_retain_00124190)(local_70);
    //   return IVar1;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\getUserName_.c）
}

#pragma mark - L3-引用 | handleAutoReviveResponse_ | 0x49ac8
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\handleAutoReviveResponse_.c
- (id)handleAutoReviveResponse:(id)a0 {
    // L3 引用：365 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\handleAutoReviveResponse_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L3-引用 | handleManorResponse_ | 0x99310
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\handleManorResponse_.c
- (id)handleManorResponse:(id)a0 {
    // L3 引用：1307 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\handleManorResponse_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L3-引用 | handleManorTaskList_ | 0x94bb0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\handleManorTaskList_.c
- (id)handleManorTaskList:(id)a0 {
    // L3 引用：441 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\handleManorTaskList_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L3-引用 | handleOceanTaskListResponse_ | 0x8c21c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\handleOceanTaskListResponse_.c
- (id)handleOceanTaskListResponse:(id)a0 {
    // L3 引用：910 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\handleOceanTaskListResponse_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L3-引用 | handleOrchardManureIndexResponse_ | 0x6296c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\handleOrchardManureIndexResponse_.c
- (id)handleOrchardManureIndexResponse:(id)a0 {
    // L3 引用：308 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\handleOrchardManureIndexResponse_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L3-引用 | handleOrchardManureSpreadResponse_ | 0x63e88
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\handleOrchardManureSpreadResponse_.c
- (id)handleOrchardManureSpreadResponse:(id)a0 {
    // L3 引用：120 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\handleOrchardManureSpreadResponse_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L3-引用 | handleWaterResponse_ | 0x4d204
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\handleWaterResponse_.c
- (id)handleWaterResponse:(id)a0 {
    // L3 引用：246 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\handleWaterResponse_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L2-结构 | intArrToStr_ | 0xab8b8
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\intArrToStr_.c
- (id)intArrToStr:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
    // ID AntForestManager::intArrToStr_(ID self,SEL param_2,ID param_3)
    // {
    //   ID IVar1;
    //   ID IVar2;
    //   long lVar3;
    //   ulong local_148;
    //   ulong local_140;
    //   undefined1 auStack_110 [8];
    //   long local_108;
    //   long *local_100;
    //   undefined8 local_d0;
    //   ID local_c8;
    //   ID local_c0;
    //   SEL local_b8;
    //   ID local_b0;
    //   undefined1 auStack_a8 [128];
    //   long local_28;
    //   local_28 = *(long *)PTR____stack_chk_guard_00124230;
    //   local_c0 = param_3;
    //   local_b8 = param_2;
    //   local_b0 = self;
    //   local_c8 = NSMutableArray::array((ID)PTR__OBJC_CLASS___NSMutableArray_00141730);
    //   _memset(auStack_110,0,0x40);
    //   IVar1 = (*(code *)PTR__objc_retain_00124190)(local_c0);
    //   local_140 = objc_stub::countByEnumeratingWithState_objects_count_
    //                         (IVar1,auStack_110,auStack_a8,0x10);
    //   if (local_140 != 0) {
    //     lVar3 = *local_100;
    //     local_148 = 0;
    //     do {
    //       do {
    //         if (*local_100 - lVar3 != 0) {
    //           _objc_enumerationMutation(*local_100 - lVar3,IVar1);
    //         }
    //         local_d0 = *(undefined8 *)(local_108 + local_148 * 8);
    //         IVar2 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_____);
    //         objc_stub::addObject_(local_c8,IVar2);
    //         local_148 = local_148 + 1;
    //       } while (local_148 < local_140);
    //       local_140 = objc_stub::countByEnumeratingWithState_objects_count_
    //                             (IVar1,auStack_110,auStack_a8,0x10);
    //       local_148 = 0;
    //     } while (local_140 != 0);
    //   }
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   IVar1 = (*(code *)PTR__objc_retain_00124190)(local_c8);
    //   local_c8 = 0;
    //   local_c0 = 0;
    //   if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
    //                     /* WARNING: Subroutine does not return */
    //     ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
    //   }
    //   return IVar1;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\intArrToStr_.c）
}

#pragma mark - L2-结构 | isAnimalEnergyCollectedTodayForCode_name_ | 0x5609c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\isAnimalEnergyCollectedTodayForCode_name_.c
- (BOOL)isAnimalEnergyCollectedTodayForCode:(id)a0 name:(id)a1 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // bool AntForestManager::isAnimalEnergyCollectedTodayForCode_name_
    //                (ID self,SEL param_2,ID param_3,ID param_4)
    // {
    //   bool bVar1;
    //   ID IVar2;
    //   ID self;
    //   ID IVar3;
    //   byte local_11;
    //   IVar2 = _getCurrentDateString();
    //   self = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    //   IVar3 = NSUserDefaults::stringForKey_(self,&cf_todayAnimalEnergyCollectedDate);
    //   IVar2 = objc_stub::isEqualToString_(IVar2,IVar3);
    //   if ((IVar2 & 1) == 0) {
    //     IVar2 = objc_stub::length(param_3);
    //     if (IVar2 != 0) {
    //       IVar2 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_animal______);
    //       IVar3 = objc_stub::containsObject_(_todayCollectedAnimalKeys,IVar2);
    //       if (((IVar3 & 1) == 0) && (IVar2 = NSUserDefaults::boolForKey_(self,IVar2), (IVar2 & 1) == 0))
    //       {
    //         bVar1 = false;
    //       }
    //       else {
    //         local_11 = 1;
    //         bVar1 = true;
    //       }
    //       if (bVar1) goto LAB_000562e8;
    //     }
    //     IVar2 = objc_stub::length(param_4);
    //     if (IVar2 != 0) {
    //       IVar2 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_animal______);
    //       IVar3 = objc_stub::containsObject_(_todayCollectedAnimalKeys,IVar2);
    //       if (((IVar3 & 1) == 0) && (IVar2 = NSUserDefaults::boolForKey_(self,IVar2), (IVar2 & 1) == 0))
    //       {
    //         bVar1 = false;
    //       }
    //       else {
    //         local_11 = 1;
    //         bVar1 = true;
    //       }
    //       if (bVar1) goto LAB_000562e8;
    //     }
    //     local_11 = 0;
    //   }
    //   else {
    //     local_11 = 1;
    //   }
    // LAB_000562e8:
    //   return local_11 & 1;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\isAnimalEnergyCollectedTodayForCode_name_.c）
}

#pragma mark - L1-精确 | isManorChickenEating | 0xd65e8
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\isManorChickenEating.c
- (BOOL)isManorChickenEating {
    return _isManorChickenEating & 1;
}

#pragma mark - L3-引用 | isManorResponse_ | 0x0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\isManorResponse_.c
- (BOOL)isManorResponse:(id)a0 {
    // L3 引用：293 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\isManorResponse_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L2-结构 | isManorURL_ | 0x0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\isManorURL_.c
- (BOOL)isManorURL:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // bool AntForestManager::isManorURL_(ID self,SEL param_2,ID param_3)
    // {
    //   ID IVar1;
    //   ID self;
    //   byte local_54;
    //   byte local_11;
    //   if (param_3 == 0) {
    //     local_11 = 0;
    //   }
    //   else {
    //     IVar1 = objc_stub::absoluteString(param_3);
    //     self = objc_stub::lowercaseString(IVar1);
    //     (*(code *)PTR__objc_release_00124188)(IVar1);
    //     IVar1 = objc_stub::containsString_(self,&cf_180020010001247580);
    //     if (((IVar1 & 1) == 0) &&
    //        (IVar1 = objc_stub::containsString_(self,&cf_home_html), (IVar1 & 1) == 0)) {
    //       IVar1 = objc_stub::containsString_(self,&cf_180020010001263018);
    //       if (((((IVar1 & 1) == 0) &&
    //            (IVar1 = objc_stub::containsString_(self,&cf_68687599), (IVar1 & 1) == 0)) &&
    //           (IVar1 = objc_stub::containsString_(self,&cf_babafarm), (IVar1 & 1) == 0)) &&
    //          (IVar1 = objc_stub::containsString_(self,&cf_alipayfarm), (IVar1 & 1) == 0)) {
    //         IVar1 = objc_stub::containsString_(self,&cf_2021003115672468);
    //         if (((IVar1 & 1) == 0) &&
    //            (IVar1 = objc_stub::containsString_(self,&cf_antocean), (IVar1 & 1) == 0)) {
    //           IVar1 = objc_stub::containsString_(self,&cf_66666674);
    //           local_54 = 1;
    //           if ((IVar1 & 1) == 0) {
    //             IVar1 = objc_stub::containsString_(self,&cf_2017090512380701);
    //             local_54 = 1;
    //             if ((IVar1 & 1) == 0) {
    //               IVar1 = objc_stub::containsString_(self,&cf_antfarm);
    //               local_54 = 1;
    //               if ((IVar1 & 1) == 0) {
    //                 IVar1 = objc_stub::containsString_(self,&cf_ant_farm);
    //                 local_54 = (byte)IVar1;
    //               }
    //             }
    //           }
    //           local_11 = local_54 & 1;
    //         }
    //         else {
    //           local_11 = 0;
    //         }
    //       }
    //       else {
    //         local_11 = 0;
    //       }
    //     }
    //     else {
    //       local_11 = 0;
    //     }
    //   }
    //   return (uint)local_11;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\isManorURL_.c）
}

#pragma mark - L1-精确 | isScanRunning | 0xd66cc
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\isScanRunning.c
- (BOOL)isScanRunning {
    return _isScanRunning & 1;
}

#pragma mark - L1-精确 | jsBridge | 0xd5444
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\jsBridge.c
- (id)jsBridge {
    return _jsBridge;
}

#pragma mark - L1-精确 | lastCleanedOceanUserId | 0xd574c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\lastCleanedOceanUserId.c
- (id)lastCleanedOceanUserId {
    return _lastCleanedOceanUserId;
}

#pragma mark - L1-精确 | lastManorAnimalId | 0xd6594
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\lastManorAnimalId.c
- (id)lastManorAnimalId {
    return _lastManorAnimalId;
}

#pragma mark - L2-结构 | lastManorFarmId | 0x96ad8
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\lastManorFarmId.c
- (id)lastManorFarmId {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // ID AntForestManager::lastManorFarmId(ID self,SEL param_2)
    // {
    //   ID IVar1;
    //   ID self;
    //   undefined8 uVar2;
    //   ID local_18;
    //   IVar1 = objc_stub::length(*(ID *)(self + 0x48));
    //   if (IVar1 == 0) {
    //     IVar1 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    //     self = NSUserDefaults::stringForKey_(IVar1,&cf_antforest_lastManorFarmId);
    //     (*(code *)PTR__objc_release_00124188)(IVar1);
    //     IVar1 = NSUserDefaults::length(self);
    //     if (IVar1 == 0) {
    //       local_18 = 0;
    //     }
    //     else {
    //       IVar1 = NSUserDefaults::copy(self);
    //       uVar2 = *(undefined8 *)(self + 0x48);
    //       *(ID *)(self + 0x48) = IVar1;
    //       (*(code *)PTR__objc_release_00124188)(uVar2);
    //       local_18 = (*(code *)PTR__objc_retain_00124190)(*(undefined8 *)(self + 0x48));
    //     }
    //   }
    //   else {
    //     local_18 = (*(code *)PTR__objc_retain_00124190)(*(undefined8 *)(self + 0x48));
    //   }
    //   return local_18;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\lastManorFarmId.c）
}

#pragma mark - L1-精确 | lastManorFeedStatus | 0xd53b0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\lastManorFeedStatus.c
- (id)lastManorFeedStatus {
    return _lastManorFeedStatus;
}

#pragma mark - L2-结构 | lastManorFoodStock | 0x96cfc
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\lastManorFoodStock.c
- (long long)lastManorFoodStock {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // long_long AntForestManager::lastManorFoodStock(ID self,SEL param_2)
    // {
    //   ID self;
    //   ID IVar1;
    //   long_long local_18;
    //   if (*(long *)(self + 0x60) < 1) {
    //     self = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    //     IVar1 = NSUserDefaults::integerForKey_(self,&cf_antforest_lastManorFoodStock);
    //     (*(code *)PTR__objc_release_00124188)(self);
    //     if ((long)IVar1 < 1) {
    //       local_18 = *(long_long *)(self + 0x60);
    //     }
    //     else {
    //       *(ID *)(self + 0x60) = IVar1;
    //       local_18 = *(long_long *)(self + 0x60);
    //     }
    //   }
    //   else {
    //     local_18 = *(long_long *)(self + 0x60);
    //   }
    //   return local_18;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\lastManorFoodStock.c）
}

#pragma mark - L2-结构 | lastManorFoodStockLimit | 0x96e84
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\lastManorFoodStockLimit.c
- (long long)lastManorFoodStockLimit {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // long_long AntForestManager::lastManorFoodStockLimit(ID self,SEL param_2)
    // {
    //   ID self;
    //   ID IVar1;
    //   long_long local_18;
    //   if (*(long *)(self + 0x68) < 1) {
    //     self = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    //     IVar1 = NSUserDefaults::integerForKey_(self,&cf_antforest_lastManorFoodStockLimit);
    //     (*(code *)PTR__objc_release_00124188)(self);
    //     if ((long)IVar1 < 1) {
    //       local_18 = 0x708;
    //     }
    //     else {
    //       *(ID *)(self + 0x68) = IVar1;
    //       local_18 = *(long_long *)(self + 0x68);
    //     }
    //   }
    //   else {
    //     local_18 = *(long_long *)(self + 0x68);
    //   }
    //   return local_18;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\lastManorFoodStockLimit.c）
}

#pragma mark - L1-精确 | lastManorManureCollectDate | 0xd6630
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\lastManorManureCollectDate.c
- (id)lastManorManureCollectDate {
    return _lastManorManureCollectDate;
}

#pragma mark - L1-精确 | lastManorNextFeedTime | 0xd5404
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\lastManorNextFeedTime.c
- (double)lastManorNextFeedTime {
    return _lastManorNextFeedTime;
}

#pragma mark - L1-精确 | lastPkInteractionTime | 0xd6908
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\lastPkInteractionTime.c
- (double)lastPkInteractionTime {
    return _lastPkInteractionTime;
}

#pragma mark - L1-精确 | lastRankFetchedIndex | 0xd6888
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\lastRankFetchedIndex.c
- (long long)lastRankFetchedIndex {
    return _lastRankFetchedIndex;
}

#pragma mark - L1-精确 | lastRpcOperationType | 0xd67e0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\lastRpcOperationType.c
- (id)lastRpcOperationType {
    return _lastRpcOperationType;
}

#pragma mark - L1-精确 | lastScanStartTime | 0xd6710
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\lastScanStartTime.c
- (double)lastScanStartTime {
    return _lastScanStartTime;
}

#pragma mark - L1-精确 | lastSilentRankCallbackId | 0xd6834
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\lastSilentRankCallbackId.c
- (id)lastSilentRankCallbackId {
    return _lastSilentRankCallbackId;
}

#pragma mark - L1-精确 | lastSilentTaskTransitTimestamp | 0xd68c8
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\lastSilentTaskTransitTimestamp.c
- (double)lastSilentTaskTransitTimestamp {
    return _lastSilentTaskTransitTimestamp;
}

#pragma mark - L3-引用 | learnSceneCodesFromResponse_fallback_ | 0x743b0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\learnSceneCodesFromResponse_fallback_.c
- (id)learnSceneCodesFromResponse:(id)a0 fallback:(id)a1 {
    // L3 引用：231 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\learnSceneCodesFromResponse_fallback_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L1-精确 | logRecord | 0xd562c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\logRecord.c
- (id)logRecord {
    return _logRecord;
}

#pragma mark - L1-精确 | lotteryBridge | 0xd5fe8
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\lotteryBridge.c
- (id)lotteryBridge {
    return _lotteryBridge;
}

#pragma mark - L1-精确 | lotteryH5Url | 0xd6048
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\lotteryH5Url.c
- (id)lotteryH5Url {
    return _lotteryH5Url;
}

#pragma mark - L1-精确 | manorBridge | 0xd64e0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\manorBridge.c
- (id)manorBridge {
    return _manorBridge;
}

#pragma mark - L1-精确 | manorH5Url | 0xd6540
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\manorH5Url.c
- (id)manorH5Url {
    return _manorH5Url;
}

#pragma mark - L1-精确 | manorManureIndexSentAt | 0xd6988
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\manorManureIndexSentAt.c
- (double)manorManureIndexSentAt {
    return _manorManureIndexSentAt;
}

#pragma mark - L1-精确 | manorManureOldTotal | 0xd6948
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\manorManureOldTotal.c
- (long long)manorManureOldTotal {
    return _manorManureOldTotal;
}

#pragma mark - L1-精确 | manorManureSpreadSentAt | 0xd69c8
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\manorManureSpreadSentAt.c
- (double)manorManureSpreadSentAt {
    return _manorManureSpreadSentAt;
}

#pragma mark - L1-精确 | manorTaskPanelOpened | 0xd6684
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\manorTaskPanelOpened.c
- (BOOL)manorTaskPanelOpened {
    return _manorTaskPanelOpened & 1;
}

#pragma mark - L2-结构 | markAnimalEnergyCollectedTodayForCode_name_reason_ | 0x5633c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\markAnimalEnergyCollectedTodayForCode_name_reason_.c
- (id)markAnimalEnergyCollectedTodayForCode:(id)a0 name:(id)a1 reason:(id)a2 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // void AntForestManager::markAnimalEnergyCollectedTodayForCode_name_reason_
    //                (ID self,SEL param_2,ID param_3,ID param_4,ID param_5)
    // {
    //   undefined8 uVar1;
    //   ID IVar2;
    //   ID IVar3;
    //   ID IVar4;
    //   double extraout_d0;
    //   cfstringStruct *local_c0;
    //   cfstringStruct *local_b8;
    //   uVar1 = _getCurrentDateString();
    //   IVar2 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    //   NSUserDefaults::setObject_forKey_(IVar2,uVar1,&cf_todayAnimalEnergyCollectedDate);
    //   if (_todayCollectedAnimalKeys == 0) {
    //     IVar3 = NSMutableSet::set((ID)PTR__OBJC_CLASS___NSMutableSet_001418d8);
    //     IVar4 = _todayCollectedAnimalKeys;
    //     _todayCollectedAnimalKeys = IVar3;
    //     (*(code *)PTR__objc_release_00124188)(IVar4);
    //   }
    //   IVar4 = objc_stub::length(param_3);
    //   if (IVar4 != 0) {
    //     IVar4 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_animal______);
    //     objc_stub::addObject_(_todayCollectedAnimalKeys,IVar4);
    //     NSUserDefaults::setBool_forKey_(IVar2,1,IVar4);
    //   }
    //   IVar4 = objc_stub::length(param_4);
    //   if (IVar4 != 0) {
    //     IVar4 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_animal______);
    //     objc_stub::addObject_(_todayCollectedAnimalKeys,IVar4);
    //     NSUserDefaults::setBool_forKey_(IVar2,1,IVar4);
    //   }
    //   NSUserDefaults::synchronize(IVar2);
    //   IVar2 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    //   NSDate::timeIntervalSince1970(IVar2);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   if (300.0 < extraout_d0 - _markAnimalEnergyCollectedTodayForCode_name_reason__lastLockLogTime) {
    //     _markAnimalEnergyCollectedTodayForCode_name_reason__lastLockLogTime = extraout_d0;
    //     IVar2 = objc_stub::length(param_4);
    //     if (IVar2 == 0) {
    //       IVar2 = objc_stub::length(param_3);
    //       if (IVar2 == 0) {
    //         local_c0 = &cf__bO4O;
    //       }
    //       else {
    //         local_c0 = (cfstringStruct *)param_3;
    //       }
    //       local_b8 = local_c0;
    //     }
    //     else {
    //       local_b8 = (cfstringStruct *)param_4;
    //     }
    //     (*(code *)PTR__objc_retain_00124190)(local_b8);
    //     IVar2 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&::cf_e);
    //     recordStage_(self,IVar2);
    //     (*(code *)PTR__objc_release_00124188)(IVar2);
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\markAnimalEnergyCollectedTodayForCode_name_reason_.c）
}

#pragma mark - L1-精确 | monopolyBridge | 0xd5eec
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\monopolyBridge.c
- (id)monopolyBridge {
    return _monopolyBridge;
}

#pragma mark - L1-精确 | monopolyDrawerOpened | 0xd5fa0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\monopolyDrawerOpened.c
- (BOOL)monopolyDrawerOpened {
    return _monopolyDrawerOpened & 1;
}

#pragma mark - L1-精确 | monopolyH5Url | 0xd5f4c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\monopolyH5Url.c
- (id)monopolyH5Url {
    return _monopolyH5Url;
}

#pragma mark - L2-结构 | myUserId | 0x96880
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\myUserId.c
- (id)myUserId {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // ID AntForestManager::myUserId(ID self,SEL param_2)
    // {
    //   ID IVar1;
    //   ID self;
    //   undefined8 uVar2;
    //   ID local_18;
    //   IVar1 = objc_stub::length(*(ID *)(self + 0x40));
    //   if (IVar1 == 0) {
    //     IVar1 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    //     self = NSUserDefaults::stringForKey_(IVar1,&cf_lastKnownUserId);
    //     (*(code *)PTR__objc_release_00124188)(IVar1);
    //     IVar1 = NSUserDefaults::length(self);
    //     if (IVar1 == 0) {
    //       local_18 = 0;
    //     }
    //     else {
    //       IVar1 = NSUserDefaults::copy(self);
    //       uVar2 = *(undefined8 *)(self + 0x40);
    //       *(ID *)(self + 0x40) = IVar1;
    //       (*(code *)PTR__objc_release_00124188)(uVar2);
    //       local_18 = (*(code *)PTR__objc_retain_00124190)(*(undefined8 *)(self + 0x40));
    //     }
    //   }
    //   else {
    //     local_18 = (*(code *)PTR__objc_retain_00124190)(*(undefined8 *)(self + 0x40));
    //   }
    //   return local_18;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\myUserId.c）
}

#pragma mark - L2-结构 | noteRpcSent | 0x0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\noteRpcSent.c
- (id)noteRpcSent {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // void AntForestManager::noteRpcSent(ID self,SEL param_2)
    // {
    //   undefined8 uVar1;
    //   ID IVar2;
    //   ID IVar3;
    //   double extraout_d0;
    //   uVar1 = (*(code *)PTR__objc_retain_00124190)(self);
    //   _objc_sync_enter();
    //   IVar2 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    //   NSDate::timeIntervalSince1970(IVar2);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   if (_noteRpcSent_windowStart <= 0.0) {
    //     _noteRpcSent_windowStart = extraout_d0;
    //     _noteRpcSent_lastReport = extraout_d0;
    //   }
    //   _noteRpcSent_windowCount = _noteRpcSent_windowCount + 1;
    //   _noteRpcSent_totalCount = _noteRpcSent_totalCount + 1;
    //   if (300.0 <= extraout_d0 - _noteRpcSent_lastReport) {
    //     IVar2 = sharedInstance((ID)PTR_AntForestManager_001416e8);
    //     IVar3 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__);
    //     recordStage_(IVar2,IVar3);
    //     (*(code *)PTR__objc_release_00124188)(IVar3);
    //     (*(code *)PTR__objc_release_00124188)(IVar2);
    //     _noteRpcSent_windowCount = 0;
    //     _noteRpcSent_windowStart = extraout_d0;
    //     _noteRpcSent_lastReport = extraout_d0;
    //   }
    //   _objc_sync_exit(uVar1);
    //   (*(code *)PTR__objc_release_00124188)(uVar1);
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\noteRpcSent.c）
}

#pragma mark - L2-结构 | notifyActiveH5PageToRefresh | 0x6b330
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\notifyActiveH5PageToRefresh.c
- (id)notifyActiveH5PageToRefresh {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    //     */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // void AntForestManager::notifyActiveH5PageToRefresh(ID self,SEL param_2)
    // {
    //   undefined *puVar1;
    //   puVar1 = PTR___dispatch_main_q_00124240;
    //   (*(code *)PTR__objc_retain_00124190)(self);
    //   _dispatch_async(puVar1);
    //   (*(code *)PTR__objc_release_00124188)(puVar1);
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\notifyActiveH5PageToRefresh.c）
}

#pragma mark - L1-精确 | oceanBridge | 0xd5cd0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\oceanBridge.c
- (id)oceanBridge {
    return _oceanBridge;
}

#pragma mark - L1-精确 | oceanH5Url | 0xd5d30
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\oceanH5Url.c
- (id)oceanH5Url {
    return _oceanH5Url;
}

#pragma mark - L3-引用 | oceanSendNext | 0xa9e94
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\oceanSendNext.c
- (id)oceanSendNext {
    // L3 引用：171 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\oceanSendNext.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L2-结构 | oceanStopWithReason_ | 0xa9da4
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\oceanStopWithReason_.c
- (id)oceanStopWithReason:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // void AntForestManager::oceanStopWithReason_(ID self,SEL param_2,ID param_3)
    // {
    //   ID IVar1;
    //   _oceanRunning = 0;
    //   _oceanCurrentUserId = 0;
    //   _oceanRequestToken = _oceanRequestToken + 1;
    //   objc_stub::removeAllObjects(_oceanQueue);
    //   IVar1 = objc_stub::length(param_3);
    //   if (IVar1 != 0) {
    //     IVar1 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__yGYwmm);
    //     recordStage_(self,IVar1);
    //     (*(code *)PTR__objc_release_00124188)(IVar1);
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\oceanStopWithReason_.c）
}

#pragma mark - L1-精确 | openFarmTaskPanelOnWebView | 0x8fc00
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\openFarmTaskPanelOnWebView.c
- (void)openFarmTaskPanelOnWebView {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L2-结构 | openManorTaskPanelOnWebView | 0x93d50
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\openManorTaskPanelOnWebView.c
- (id)openManorTaskPanelOnWebView {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // void AntForestManager::openManorTaskPanelOnWebView(ID self,SEL param_2)
    // {
    //   bool bVar1;
    //   bVar1 = enableAutoManor(self);
    //   if ((bVar1 & 1) != 0) {
    //     executeManorScriptOnWebView_(self,0x12f7d8);
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\openManorTaskPanelOnWebView.c）
}

#pragma mark - L1-精确 | openMonopolyTaskPanelOnWebView | 0x90904
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\openMonopolyTaskPanelOnWebView.c
- (void)openMonopolyTaskPanelOnWebView {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L2-结构 | probeAndRestoreBridges | 0x5d0dc
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\probeAndRestoreBridges.c
- (id)probeAndRestoreBridges {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Removing unreachable block (ram,0x0005d30c) */
    // /* WARNING: Removing unreachable block (ram,0x0005d2ec) */
    // void AntForestManager::probeAndRestoreBridges(ID self,SEL param_2)
    // {
    //   bool bVar1;
    //   ID IVar2;
    //   ID IVar3;
    //   if ((_probeAndRestoreBridges_sIsProbingBridges & 1) == 0) {
    //     _probeAndRestoreBridges_sIsProbingBridges = 1;
    //     IVar2 = bridgeProbeHandler(self);
    //     (*(code *)PTR__objc_release_00124188)();
    //     if (IVar2 != 0) {
    //       IVar2 = bridgeProbeHandler(self);
    //       (**(code **)(IVar2 + 0x10))();
    //       (*(code *)PTR__objc_release_00124188)(IVar2);
    //     }
    //     IVar2 = rewardTaskBridge(self);
    //     bVar1 = false;
    //     if (IVar2 == 0) {
    //       IVar3 = jsBridge(self);
    //       bVar1 = IVar3 != 0;
    //       (*(code *)PTR__objc_release_00124188)(IVar3);
    //     }
    //     (*(code *)PTR__objc_release_00124188)(IVar2);
    //     if (bVar1) {
    //       IVar2 = jsBridge(self);
    //       setRewardTaskBridge_(self,IVar2);
    //       (*(code *)PTR__objc_release_00124188)(IVar2);
    //     }
    //     _probeAndRestoreBridges_sIsProbingBridges = 0;
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\probeAndRestoreBridges.c）
}

#pragma mark - L2-结构 | probeRecords | 0x510ac
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\probeRecords.c
- (id)probeRecords {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    //     */
    // ID AntForestManager::probeRecords(ID self,SEL param_2)
    // {
    //   return (ID)PTR____NSArray0__struct_00124328;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\probeRecords.c）
}

#pragma mark - L2-结构 | queryAccount_ | 0xab6d4
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryAccount_.c
- (id)queryAccount:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // void AntForestManager::queryAccount_(ID self,SEL param_2,ID param_3)
    // {
    //   undefined *self;
    //   ID IVar1;
    //   ID IVar2;
    //   ID IVar3;
    //   self = PTR__OBJC_CLASS___NSString_001416d0;
    //   IVar1 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    //   NSDate::timeIntervalSince1970(IVar1);
    //   NSString::stringWithFormat_((ID)self,&cf__ld);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   getNumberRandom_((ID)PTR_AntForestManager_001416e8,0x10);
    //   IVar1 = NSString::stringWithFormat_
    //                     ((ID)PTR__OBJC_CLASS___NSString_001416d0,
    //                      &
    //                      cf____handlerName___APSocialNebulaPlugin_queryExistingAccounts___data____uids_________callbackId___APSocialNebulaPlugin_queryExistingAccounts_________
    //                     );
    //   IVar2 = (*(code *)PTR__objc_retain_00124190)
    //                     (&cf_https___render_alipay_com_p_yuyan_180020010001247580_home_html);
    //   IVar3 = jsBridge(self);
    //   (*(code *)PTR__objc_release_00124188)();
    //   if (IVar3 != 0) {
    //     IVar3 = jsBridge(self);
    //     safeFlushBridge_message_url_(self,IVar3,IVar1,IVar2);
    //     (*(code *)PTR__objc_release_00124188)(IVar3);
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryAccount_.c）
}

#pragma mark - L2-结构 | queryAIFishTaskList | 0x60880
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryAIFishTaskList.c
- (id)queryAIFishTaskList {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // void AntForestManager::queryAIFishTaskList(ID self,SEL param_2)
    // {
    //   queryAIFishTaskListWithForce_(self,0);
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryAIFishTaskList.c）
}

#pragma mark - L3-引用 | queryAIFishTaskListWithForce_ | 0x608b4
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryAIFishTaskListWithForce_.c
- (id)queryAIFishTaskListWithForce:(BOOL)a0 {
    // L3 引用：106 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\queryAIFishTaskListWithForce_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L2-结构 | queryFarmTaskList | 0x60d90
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryFarmTaskList.c
- (id)queryFarmTaskList {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // void AntForestManager::queryFarmTaskList(ID self,SEL param_2)
    // {
    //   queryFarmTaskListWithForce_(self,0);
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryFarmTaskList.c）
}

#pragma mark - L3-引用 | queryFarmTaskListWithForce_ | 0x60dc4
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryFarmTaskListWithForce_.c
- (id)queryFarmTaskListWithForce:(BOOL)a0 {
    // L3 引用：64 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\queryFarmTaskListWithForce_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L2-结构 | queryFriendsBubbles_ | 0x58694
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryFriendsBubbles_.c
- (id)queryFriendsBubbles:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // void AntForestManager::queryFriendsBubbles_(ID self,SEL param_2,ID param_3)
    // {
    //   undefined *self;
    //   u_int32_t uVar1;
    //   ID IVar2;
    //   ID IVar3;
    //   ID IVar4;
    //   IVar2 = sharedLock((ID)PTR_AntForestManager_001416e8);
    //   objc_stub::lock(IVar2);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   (*(code *)PTR__objc_retain_00124190)(&cf_20241025);
    //   self = PTR__OBJC_CLASS___NSString_001416d0;
    //   IVar2 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    //   NSDate::timeIntervalSince1970(IVar2);
    //   NSString::stringWithFormat_((ID)self,&cf__ld);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
    //   NSString::stringWithFormat_
    //             ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_rpc_af_silent_friend______);
    //   IVar2 = NSString::stringWithFormat_
    //                     ((ID)PTR__OBJC_CLASS___NSString_001416d0,
    //                      &
    //                      cf____handlerName___rpc___data____operationType___alipay_antforest_forest_h5_queryFriendHomePage___showError__false__showLoading__false__requestData_____userId________version________source___chInfo_ch_appcenter__chsub_9patch___fromAct___TAKE_LOOK___configVersionMap____wateringBubbleConfig___0____skipWhackMole__false__activityParam______currentEnergy__99999999__currentVitalityAmount__8888888_____callbackId________
    //                     );
    //   IVar3 = (*(code *)PTR__objc_retain_00124190)
    //                     (&
    //                      cf_https___render_alipay_com_p_yuyan_180020010001247580_home_html___webview_options___bc_3D3194732
    //                     );
    //   IVar4 = jsBridge(self);
    //   (*(code *)PTR__objc_release_00124188)();
    //   if (IVar4 != 0) {
    //     recordStage_(self,0x12c018);
    //     IVar4 = jsBridge(self);
    //     safeFlushBridge_message_url_(self,IVar4,IVar2,IVar3);
    //     (*(code *)PTR__objc_release_00124188)(IVar4);
    //   }
    //   uVar1 = _arc4random_uniform(0x8c);
    //   NSThread::sleepForTimeInterval_
    //             ((ID)PTR__OBJC_CLASS___NSThread_00141908,DAT_000ec250 + (double)uVar1 / 1000.0);
    //   IVar2 = sharedLock((ID)PTR_AntForestManager_001416e8);
    //   objc_stub::unlock(IVar2);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryFriendsBubbles_.c）
}

#pragma mark - L2-结构 | queryLotteryTaskList | 0x5f660
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryLotteryTaskList.c
- (id)queryLotteryTaskList {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // void AntForestManager::queryLotteryTaskList(ID self,SEL param_2)
    // {
    //   queryLotteryTaskListWithForce_(self,0);
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryLotteryTaskList.c）
}

#pragma mark - L3-引用 | queryLotteryTaskListWithForce_ | 0x5f694
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryLotteryTaskListWithForce_.c
- (id)queryLotteryTaskListWithForce:(BOOL)a0 {
    // L3 引用：118 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\queryLotteryTaskListWithForce_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L3-引用 | queryManorFarmTasks | 0x93fd0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryManorFarmTasks.c
- (id)queryManorFarmTasks {
    // L3 引用：78 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\queryManorFarmTasks.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L2-结构 | queryManorTaskList | 0x93dd4
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryManorTaskList.c
- (id)queryManorTaskList {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // void AntForestManager::queryManorTaskList(ID self,SEL param_2)
    // {
    //   enableAutoManor(self);
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryManorTaskList.c）
}

#pragma mark - L2-结构 | queryMonopolyTaskList | 0x5fc8c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryMonopolyTaskList.c
- (id)queryMonopolyTaskList {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // void AntForestManager::queryMonopolyTaskList(ID self,SEL param_2)
    // {
    //   queryMonopolyTaskListWithForce_(self,0);
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryMonopolyTaskList.c）
}

#pragma mark - L3-引用 | queryMonopolyTaskListWithForce_ | 0x5fcc0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryMonopolyTaskListWithForce_.c
- (id)queryMonopolyTaskListWithForce:(BOOL)a0 {
    // L3 引用：75 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\queryMonopolyTaskListWithForce_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L2-结构 | queryMyBubbles | 0x58394
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryMyBubbles.c
- (id)queryMyBubbles {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Restarted to delay deadcode elimination for space: ram */
    // void AntForestManager::queryMyBubbles(ID self,SEL param_2)
    // {
    //   undefined *self;
    //   ID IVar1;
    //   ID IVar2;
    //   ID IVar3;
    //   double extraout_d0;
    //   IVar1 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    //   NSDate::timeIntervalSince1970(IVar1);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   if (10.0 <= extraout_d0 - _lastMyBubblesQueryTime) {
    //     _lastMyBubblesQueryTime = extraout_d0;
    //     recordStage_(self,0x12bf98);
    //     IVar1 = sharedLock((ID)PTR_AntForestManager_001416e8);
    //     objc_stub::lock(IVar1);
    //     (*(code *)PTR__objc_release_00124188)(IVar1);
    //     (*(code *)PTR__objc_retain_00124190)(&cf_20241025);
    //     self = PTR__OBJC_CLASS___NSString_001416d0;
    //     IVar1 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    //     NSDate::timeIntervalSince1970(IVar1);
    //     NSString::stringWithFormat_((ID)self,&cf__ld);
    //     (*(code *)PTR__objc_release_00124188)(IVar1);
    //     getNumberRandom_((ID)PTR_AntForestManager_001416e8,0x10);
    //     IVar1 = NSString::stringWithFormat_
    //                       ((ID)PTR__OBJC_CLASS___NSString_001416d0,
    //                        &
    //                        cf____handlerName___rpc___data____operationType___alipay_antforest_forest_h5_queryHomePage___showError__false__showLoading__false__requestData_____version________source___chInfo_ch_appcenter__chsub_9patch___configVersionMap____wateringBubbleConfig___0____skipWhackMole__false__activityParam_________callbackId___rpc_________
    //                       );
    //     IVar2 = (*(code *)PTR__objc_retain_00124190)
    //                       (&
    //                        cf_https___render_alipay_com_p_yuyan_180020010001247580_home_html___webview_options___bc_3D3194732
    //                       );
    //     IVar3 = jsBridge(self);
    //     (*(code *)PTR__objc_release_00124188)();
    //     if (IVar3 != 0) {
    //       IVar3 = jsBridge(self);
    //       safeFlushBridge_message_url_(self,IVar3,IVar1,IVar2);
    //       (*(code *)PTR__objc_release_00124188)(IVar3);
    //       queryUsingCreatureInfo(self);
    //     }
    //     NSThread::sleepForTimeInterval_((ID)PTR__OBJC_CLASS___NSThread_00141908,DAT_000ec250);
    //     IVar1 = sharedLock((ID)PTR_AntForestManager_001416e8);
    //     objc_stub::unlock(IVar1);
    //     (*(code *)PTR__objc_release_00124188)(IVar1);
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryMyBubbles.c）
}

#pragma mark - L3-引用 | queryOceanFriendList | 0x5a38c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryOceanFriendList.c
- (id)queryOceanFriendList {
    // L3 引用：195 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\queryOceanFriendList.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L2-结构 | queryOceanTaskList | 0x600bc
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryOceanTaskList.c
- (id)queryOceanTaskList {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // void AntForestManager::queryOceanTaskList(ID self,SEL param_2)
    // {
    //   queryOceanTaskListWithForce_(self,0);
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryOceanTaskList.c）
}

#pragma mark - L3-引用 | queryOceanTaskListWithForce_ | 0x600f0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryOceanTaskListWithForce_.c
- (id)queryOceanTaskListWithForce:(BOOL)a0 {
    // L3 引用：108 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\queryOceanTaskListWithForce_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L2-结构 | queryRankPage_ | 0xaadfc
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryRankPage_.c
- (id)queryRankPage:(long long)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // void AntForestManager::queryRankPage_(ID self,SEL param_2,long_long param_3)
    // {
    //   undefined *self;
    //   bool bVar1;
    //   bool bVar2;
    //   ID IVar3;
    //   ID IVar4;
    //   ID IVar5;
    //   bVar2 = enableAutoCollect(self);
    //   bVar1 = true;
    //   if ((bVar2 & 1) != 0) {
    //     IVar3 = jsBridge(self);
    //     bVar1 = IVar3 == 0;
    //     (*(code *)PTR__objc_release_00124188)(IVar3);
    //   }
    //   if (!bVar1) {
    //     (*(code *)PTR__objc_retain_00124190)(&cf_20241025);
    //     self = PTR__OBJC_CLASS___NSString_001416d0;
    //     IVar3 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    //     NSDate::timeIntervalSince1970(IVar3);
    //     NSString::stringWithFormat_((ID)self,&cf__ld);
    //     (*(code *)PTR__objc_release_00124188)(IVar3);
    //     getNumberRandom_((ID)PTR_AntForestManager_001416e8,0x10);
    //     IVar3 = NSString::stringWithFormat_
    //                       ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_rpc_af_silent_rank_______p_ld);
    //     setLastSilentRankCallbackId_(self,IVar3);
    //     IVar3 = NSString::stringWithFormat_
    //                       ((ID)PTR__OBJC_CLASS___NSString_001416d0,
    //                        &
    //                        cf____handlerName___rpc___data____operationType___alipay_antmember_forest_h5_queryEnergyRanking___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____rankType___energyRank___periodType___total___version________startIndex___ld__pageSize__200__contactsStatus___N___source___chInfo_ch_appcenter__chsub_9patch_____getResponse__true___callbackId________
    //                       );
    //     IVar4 = (*(code *)PTR__objc_retain_00124190)
    //                       (&cf_https___render_alipay_com_p_yuyan_180020010001247580_home_html);
    //     IVar5 = NSString::stringWithFormat_
    //                       ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cfstringStruct_00130c58);
    //     recordStage_(self,IVar5);
    //     (*(code *)PTR__objc_release_00124188)(IVar5);
    //     IVar5 = jsBridge(self);
    //     safeFlushBridge_message_url_(self,IVar5,IVar3,IVar4);
    //     (*(code *)PTR__objc_release_00124188)(IVar5);
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryRankPage_.c）
}

#pragma mark - L2-结构 | queryRobFlag_ | 0xab440
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryRobFlag_.c
- (id)queryRobFlag:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // void AntForestManager::queryRobFlag_(ID self,SEL param_2,ID param_3)
    // {
    //   undefined *self;
    //   u_int32_t uVar1;
    //   ID IVar2;
    //   ID IVar3;
    //   ID IVar4;
    //   IVar2 = sharedLock((ID)PTR_AntForestManager_001416e8);
    //   objc_stub::lock(IVar2);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   self = PTR__OBJC_CLASS___NSString_001416d0;
    //   IVar2 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    //   NSDate::timeIntervalSince1970(IVar2);
    //   NSString::stringWithFormat_((ID)self,&cf__ld);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   getNumberRandom_((ID)PTR_AntForestManager_001416e8,0x10);
    //   IVar2 = NSString::stringWithFormat_
    //                     ((ID)PTR__OBJC_CLASS___NSString_001416d0,
    //                      &
    //                      cf____handlerName___rpc___data____operationType___alipay_antforest_forest_h5_fillUserRobFlag___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____userIdList________source___chInfo_ch_appcenter__chsub_9patch_____getResponse__true___callbackId___rpc_________
    //                     );
    //   IVar3 = (*(code *)PTR__objc_retain_00124190)
    //                     (&cf_https___render_alipay_com_p_yuyan_180020010001247580_home_html);
    //   IVar4 = jsBridge(self);
    //   (*(code *)PTR__objc_release_00124188)();
    //   if (IVar4 != 0) {
    //     IVar4 = jsBridge(self);
    //     safeFlushBridge_message_url_(self,IVar4,IVar2,IVar3);
    //     (*(code *)PTR__objc_release_00124188)(IVar4);
    //   }
    //   uVar1 = _arc4random_uniform(100);
    //   NSThread::sleepForTimeInterval_
    //             ((ID)PTR__OBJC_CLASS___NSThread_00141908,(double)uVar1 / 1000.0 + 0.15);
    //   IVar2 = sharedLock((ID)PTR_AntForestManager_001416e8);
    //   objc_stub::unlock(IVar2);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryRobFlag_.c）
}

#pragma mark - L2-结构 | queryTotalRank | 0xab154
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryTotalRank.c
- (id)queryTotalRank {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // void AntForestManager::queryTotalRank(ID self,SEL param_2)
    // {
    //   undefined *self;
    //   ID IVar1;
    //   ID IVar2;
    //   ID IVar3;
    //   double extraout_d0;
    //   double dVar4;
    //   IVar1 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    //   NSDate::timeIntervalSince1970(IVar1);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   dVar4 = lastPkInteractionTime(self);
    //   if ((dVar4 <= 0.0) || (dVar4 = lastPkInteractionTime(self), 25.0 <= extraout_d0 - dVar4)) {
    //     (*(code *)PTR__objc_retain_00124190)(&cf_20241025);
    //     self = PTR__OBJC_CLASS___NSString_001416d0;
    //     IVar1 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    //     NSDate::timeIntervalSince1970(IVar1);
    //     NSString::stringWithFormat_((ID)self,&cf__ld);
    //     (*(code *)PTR__objc_release_00124188)(IVar1);
    //     getNumberRandom_((ID)PTR_AntForestManager_001416e8,0x10);
    //     IVar1 = NSString::stringWithFormat_
    //                       ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_rpc_af_silent_rank______);
    //     setLastSilentRankCallbackId_(self,IVar1);
    //     IVar1 = NSString::stringWithFormat_
    //                       ((ID)PTR__OBJC_CLASS___NSString_001416d0,
    //                        &
    //                        cf____handlerName___rpc___data____operationType___alipay_antmember_forest_h5_queryEnergyRanking___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____rankType___energyRank___periodType___total___version________startNum__1__startIndex__0__pageSize__200__contactsStatus___N___source___chInfo_ch_appcenter__chsub_9patch_____getResponse__true___callbackId________
    //                       );
    //     IVar2 = (*(code *)PTR__objc_retain_00124190)
    //                       (&cf_https___render_alipay_com_p_yuyan_180020010001247580_home_html);
    //     IVar3 = jsBridge(self);
    //     (*(code *)PTR__objc_release_00124188)();
    //     if (IVar3 != 0) {
    //       recordStage_(self,0x130cd8);
    //       IVar3 = jsBridge(self);
    //       safeFlushBridge_message_url_(self,IVar3,IVar1,IVar2);
    //       (*(code *)PTR__objc_release_00124188)(IVar3);
    //     }
    //   }
    //   else {
    //     recordStage_(self,0x130c78);
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryTotalRank.c）
}

#pragma mark - L3-引用 | queryUsingCreatureInfo | 0x56728
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryUsingCreatureInfo.c
- (id)queryUsingCreatureInfo {
    // L3 引用：86 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\queryUsingCreatureInfo.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L2-结构 | queryVitalityTaskList | 0x5d37c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryVitalityTaskList.c
- (id)queryVitalityTaskList {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // void AntForestManager::queryVitalityTaskList(ID self,SEL param_2)
    // {
    //   queryVitalityTaskListWithForce_(self,0);
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryVitalityTaskList.c）
}

#pragma mark - L2-结构 | queryVitalityTaskListThrottled | 0x5d3b0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryVitalityTaskListThrottled.c
- (id)queryVitalityTaskListThrottled {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // void AntForestManager::queryVitalityTaskListThrottled(ID self,SEL param_2)
    // {
    //   ID self;
    //   double extraout_d0;
    //   self = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    //   NSDate::timeIntervalSince1970(self);
    //   (*(code *)PTR__objc_release_00124188)(self);
    //   if (60.0 <= extraout_d0 - _queryVitalityTaskListThrottled_lastThrottledQuery) {
    //     _queryVitalityTaskListThrottled_lastThrottledQuery = extraout_d0;
    //     queryVitalityTaskListWithForce_(self,1);
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryVitalityTaskListThrottled.c）
}

#pragma mark - L3-引用 | queryVitalityTaskListWithForce_ | 0x5d45c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\queryVitalityTaskListWithForce_.c
- (id)queryVitalityTaskListWithForce:(BOOL)a0 {
    // L3 引用：477 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\queryVitalityTaskListWithForce_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L3-引用 | queueAutoReviveForUser_ | 0x49644
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\queueAutoReviveForUser_.c
- (id)queueAutoReviveForUser:(id)a0 {
    // L3 引用：85 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\queueAutoReviveForUser_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L2-结构 | receiveAnimalEnergyWithPropId_propType_animalId_ | 0x57dbc
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\receiveAnimalEnergyWithPropId_propType_animalId_.c
- (id)receiveAnimalEnergyWithPropId:(id)a0 propType:(id)a1 animalId:(id)a2 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // void AntForestManager::receiveAnimalEnergyWithPropId_propType_animalId_
    //                (ID self,SEL param_2,ID param_3,ID param_4,ID param_5)
    // {
    //   receiveAnimalEnergyWithPropId_propType_animalId_energy_name_isCollected_
    //             (self,param_3,param_4,param_5,0,0x125598,0);
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\receiveAnimalEnergyWithPropId_propType_animalId_.c）
}

#pragma mark - L3-引用 | receiveAnimalEnergyWithPropId_propType_animalId_energy_name_isCollected_ | 0x57388
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\receiveAnimalEnergyWithPropId_propType_animalId_energy_name_isCollected_.c
- (id)receiveAnimalEnergyWithPropId:(id)a0 propType:(id)a1 animalId:(id)a2 energy:(long long)a3 name:(id)a4 isCollected:(BOOL)a5 {
    // L3 引用：206 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\receiveAnimalEnergyWithPropId_propType_animalId_energy_name_isCollected_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L2-结构 | receiveAnimalPartnerEnergy | 0x57e7c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\receiveAnimalPartnerEnergy.c
- (id)receiveAnimalPartnerEnergy {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // void AntForestManager::receiveAnimalPartnerEnergy(ID self,SEL param_2)
    // {
    //   queryUsingCreatureInfo(self);
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\receiveAnimalPartnerEnergy.c）
}

#pragma mark - L3-引用 | receiveManorFarmTaskAwardWithTaskId_title_ | 0x94748
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\receiveManorFarmTaskAwardWithTaskId_title_.c
- (id)receiveManorFarmTaskAwardWithTaskId:(id)a0 title:(id)a1 {
    // L3 引用：81 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\receiveManorFarmTaskAwardWithTaskId_title_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L2-结构 | receiveManorTaskAward_sceneCode_taskTitle_awardName_ | 0x93edc
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\receiveManorTaskAward_sceneCode_taskTitle_awardName_.c
- (id)receiveManorTaskAward:(id)a0 sceneCode:(id)a1 taskTitle:(id)a2 awardName:(id)a3 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // void AntForestManager::receiveManorTaskAward_sceneCode_taskTitle_awardName_
    //                (ID self,SEL param_2,ID param_3,ID param_4,ID param_5,ID param_6)
    // {
    //   bool bVar1;
    //   ID IVar2;
    //   bVar1 = enableAutoManor(self);
    //   if (((bVar1 & 1) != 0) && (IVar2 = objc_stub::length(param_3), IVar2 != 0)) {
    //     receiveManorFarmTaskAwardWithTaskId_title_(self,param_3,param_5);
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\receiveManorTaskAward_sceneCode_taskTitle_awardName_.c）
}

#pragma mark - L2-结构 | receiveOceanTaskAward_sceneCode_taskTitle_awardName_ | 0x6b20c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\receiveOceanTaskAward_sceneCode_taskTitle_awardName_.c
- (id)receiveOceanTaskAward:(id)a0 sceneCode:(id)a1 taskTitle:(id)a2 awardName:(id)a3 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // void AntForestManager::receiveOceanTaskAward_sceneCode_taskTitle_awardName_
    //                (ID self,SEL param_2,ID param_3,ID param_4,ID param_5,ID param_6)
    // {
    //   ID IVar1;
    //   cfstringStruct *local_78;
    //   IVar1 = objc_stub::length(param_4);
    //   if (IVar1 == 0) {
    //     local_78 = &cf_ANTOCEAN_TASK;
    //   }
    //   else {
    //     local_78 = (cfstringStruct *)param_4;
    //   }
    //   receiveVitalityTaskAward_sceneCode_taskTitle_awardName_
    //             (self,param_3,(ID)local_78,param_5,param_6);
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\receiveOceanTaskAward_sceneCode_taskTitle_awardName_.c）
}

#pragma mark - L3-引用 | receiveVitalityTaskAward_sceneCode_taskTitle_awardName_ | 0x69adc
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\receiveVitalityTaskAward_sceneCode_taskTitle_awardName_.c
- (id)receiveVitalityTaskAward:(id)a0 sceneCode:(id)a1 taskTitle:(id)a2 awardName:(id)a3 {
    // L3 引用：489 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\receiveVitalityTaskAward_sceneCode_taskTitle_awardName_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L3-引用 | recordCollectedEnergyFromResponse_ | 0xb0a1c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\recordCollectedEnergyFromResponse_.c
- (id)recordCollectedEnergyFromResponse:(id)a0 {
    // L3 引用：591 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\recordCollectedEnergyFromResponse_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L1-精确 | recordProbeLog_ | 0x50e28
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\recordProbeLog_.c
- (void)recordProbeLog_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L2-结构 | recordStage_ | 0x4f9cc
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\recordStage_.c
- (id)recordStage:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // void AntForestManager::recordStage_(ID self,SEL param_2,ID param_3)
    // {
    //   undefined *self;
    //   ID IVar1;
    //   ID IVar2;
    //   undefined8 uVar3;
    //   IVar1 = objc_stub::length(param_3);
    //   if ((IVar1 != 0) && (IVar1 = objc_stub::hasPrefix_(param_3,&::cf_e), (IVar1 & 1) == 0)) {
    //     IVar1 = (*(code *)PTR__objc_retain_00124190)(param_3);
    //     IVar2 = objc_stub::hasPrefix_(IVar1,&cf_6eS);
    //     if ((IVar2 & 1) == 0) {
    //       IVar2 = objc_stub::hasPrefix_(IVar1,&cf_6eS);
    //       if ((IVar2 & 1) != 0) {
    //         IVar2 = objc_stub::length(0x12b898);
    //         objc_stub::substringFromIndex_(IVar1,IVar2);
    //         (*(code *)PTR__objc_release_00124188)(IVar1);
    //       }
    //     }
    //     else {
    //       IVar2 = objc_stub::length(0x12b878);
    //       objc_stub::substringFromIndex_(IVar1,IVar2);
    //       (*(code *)PTR__objc_release_00124188)(IVar1);
    //     }
    //     IVar1 = logRecord(self);
    //     (*(code *)PTR__objc_release_00124188)();
    //     self = PTR__OBJC_CLASS___NSString_001416d0;
    //     if (IVar1 != 0) {
    //       uVar3 = _getCurrentDateTimeString();
    //       IVar1 = NSString::stringWithFormat_((ID)self,&cf_____);
    //       addLog_(self,IVar1);
    //       (*(code *)PTR__objc_release_00124188)(IVar1);
    //       (*(code *)PTR__objc_release_00124188)(uVar3);
    //     }
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\recordStage_.c）
}

#pragma mark - L2-结构 | refreshWaterFriends | 0x4e528
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\refreshWaterFriends.c
- (id)refreshWaterFriends {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // void AntForestManager::refreshWaterFriends(ID self,SEL param_2)
    // {
    //   ID self;
    //   self = friendsRank(self);
    //   objc_stub::removeAllObjects(self);
    //   (*(code *)PTR__objc_release_00124188)(self);
    //   _waterFriendRefreshPending = 1;
    //   queryTotalRank(self);
    //   recordStage_(self,0x12b7b8);
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\refreshWaterFriends.c）
}

#pragma mark - L3-引用 | registerBridge_withUrl_ | 0x5bcc4
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\registerBridge_withUrl_.c
- (id)registerBridge:(id)a0 withUrl:(id)a1 {
    // L3 引用：195 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\registerBridge_withUrl_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L3-引用 | releaseSelfPriorityForCycle_reason_ | 0x4f464
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\releaseSelfPriorityForCycle_reason_.c
- (id)releaseSelfPriorityForCycle:(id)a0 reason:(id)a1 {
    // L3 引用：108 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\releaseSelfPriorityForCycle_reason_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L2-结构 | renewBackgroundTaskIfNeeded | 0x510c8
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\renewBackgroundTaskIfNeeded.c
- (id)renewBackgroundTaskIfNeeded {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // void AntForestManager::renewBackgroundTaskIfNeeded(ID self,SEL param_2)
    // {
    //   undefined *self;
    //   ID IVar1;
    //   ID IVar2;
    //   double extraout_d0;
    //   undefined *local_60;
    //   undefined4 local_58;
    //   undefined4 local_54;
    //   code *local_50;
    //   undefined *local_48;
    //   undefined1 auStack_40 [8];
    //   undefined1 auStack_38 [16];
    //   ID local_28;
    //   SEL local_20;
    //   ID local_18;
    //   local_20 = param_2;
    //   local_18 = self;
    //   local_28 = UIApplication::sharedApplication((ID)PTR__OBJC_CLASS___UIApplication_00141890);
    //   IVar1 = UIApplication::applicationState(local_28);
    //   if ((IVar1 == 2) &&
    //      (((_sBgTaskActive & 1) == 0 ||
    //       (objc_stub::backgroundTimeRemaining(local_28), extraout_d0 <= 30.0)))) {
    //     if ((_sBgTaskActive & 1) != 0) {
    //       objc_stub::endBackgroundTask_(local_28,_sBgTaskId);
    //       _sBgTaskActive = 0;
    //     }
    //     _objc_initWeak(auStack_38,local_18);
    //     IVar1 = local_28;
    //     local_60 = PTR___NSConcreteStackBlock_00124210;
    //     local_58 = 0xc2000000;
    //     local_54 = 0;
    //     local_50 = ___47__AntForestManager_renewBackgroundTaskIfNeeded__block_invoke;
    //     local_48 = &___block_descriptor_40_e8_32w_e5_v8__0l;
    //     _objc_copyWeak(auStack_40,auStack_38);
    //     _sBgTaskId = objc_stub::beginBackgroundTaskWithExpirationHandler_(IVar1,&local_60);
    //     IVar1 = local_18;
    //     self = PTR__OBJC_CLASS___NSString_001416d0;
    //     _sBgTaskActive = _sBgTaskId != *(ID *)PTR__UIBackgroundTaskInvalid_00124050;
    //     if ((bool)_sBgTaskActive) {
    //       objc_stub::backgroundTimeRemaining(local_28);
    //       IVar2 = NSString::stringWithFormat_((ID)self,&cf_TSO_m_3ugbLzSiRYO);
    //       objc_stub::recordStage_(IVar1);
    //       (*(code *)PTR__objc_release_00124188)(IVar2);
    //     }
    //     _objc_destroyWeak(auStack_40);
    //     _objc_destroyWeak(auStack_38);
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\renewBackgroundTaskIfNeeded.c）
}

#pragma mark - L2-结构 | reportClickTime | 0x592ac
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\reportClickTime.c
- (id)reportClickTime {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // void AntForestManager::reportClickTime(ID self,SEL param_2)
    // {
    //   undefined *self;
    //   ID IVar1;
    //   ID IVar2;
    //   ID IVar3;
    //   self = PTR__OBJC_CLASS___NSString_001416d0;
    //   IVar1 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    //   NSDate::timeIntervalSince1970(IVar1);
    //   NSString::stringWithFormat_((ID)self,&cf__ld);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
    //   IVar1 = NSString::stringWithFormat_
    //                     ((ID)PTR__OBJC_CLASS___NSString_001416d0,
    //                      &
    //                      cf____handlerName___reportClickTime___data______callbackId___reportClickTime_________
    //                     );
    //   IVar2 = NSString::stringWithFormat_
    //                     ((ID)PTR__OBJC_CLASS___NSString_001416d0,
    //                      &
    //                      cf_https___render_alipay_com_p_yuyan_180020010001247580_home_html_caprMode_sync___webview_options___bc__3D3194732
    //                     );
    //   IVar3 = jsBridge(self);
    //   (*(code *)PTR__objc_release_00124188)();
    //   if (IVar3 != 0) {
    //     IVar3 = jsBridge(self);
    //     objc_stub::_doFlushMessageQueue_url_(IVar3,IVar1,IVar2);
    //     (*(code *)PTR__objc_release_00124188)(IVar3);
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\reportClickTime.c）
}

#pragma mark - L3-引用 | requestNextTakeLook | 0x55130
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\requestNextTakeLook.c
- (id)requestNextTakeLook {
    // L3 引用：102 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\requestNextTakeLook.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L2-结构 | reviveEnergy_signId_ | 0x59464
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\reviveEnergy_signId_.c
- (id)reviveEnergy:(id)a0 signId:(id)a1 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // void AntForestManager::reviveEnergy_signId_(ID self,SEL param_2,ID param_3,ID param_4)
    // {
    //   ID IVar1;
    //   IVar1 = objc_stub::length(param_4);
    //   if (IVar1 != 0) {
    //     signVitalityTask_sceneCode_(self,param_4,0x12c138);
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\reviveEnergy_signId_.c）
}

#pragma mark - L2-结构 | reviveRefreshRewardIfNeeded | 0x483b4
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\reviveRefreshRewardIfNeeded.c
- (id)reviveRefreshRewardIfNeeded {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    //     */
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // void AntForestManager::reviveRefreshRewardIfNeeded(ID self,SEL param_2)
    // {
    //   undefined *puVar1;
    //   bool bVar2;
    //   bool bVar3;
    //   dispatch_time_t dVar4;
    //   undefined *local_58;
    //   undefined4 local_50;
    //   undefined4 local_4c;
    //   code *local_48;
    //   undefined *local_40;
    //   undefined8 local_38;
    //   byte local_29;
    //   ID local_28;
    //   SEL local_20;
    //   ID local_18;
    //   local_29 = 0;
    //   bVar2 = true;
    //   local_20 = param_2;
    //   local_18 = self;
    //   if ((_reviveRewardRefreshNeeded & 1) != 0) {
    //     bVar3 = enableSelfCollect(self);
    //     bVar2 = true;
    //     if ((bVar3 & 1) != 0) {
    //       local_28 = objc_stub::jsBridge(local_18);
    //       local_29 = 1;
    //       bVar2 = local_28 == 0;
    //     }
    //   }
    //   if ((local_29 & 1) != 0) {
    //     (*(code *)PTR__objc_release_00124188)(local_28);
    //   }
    //   if (!bVar2) {
    //     _reviveRewardRefreshNeeded = 0;
    //     dVar4 = _dispatch_time(0,1200000000);
    //     puVar1 = PTR___dispatch_main_q_00124240;
    //     local_58 = PTR___NSConcreteStackBlock_00124210;
    //     local_50 = 0xc2000000;
    //     local_4c = 0;
    //     local_48 = ___47__AntForestManager_reviveRefreshRewardIfNeeded__block_invoke;
    //     local_40 = &___block_descriptor_40_e8_32s_e5_v8__0l;
    //     local_38 = (*(code *)PTR__objc_retain_00124190)(local_18);
    //     _dispatch_after(dVar4,puVar1,&local_58);
    //     (*(code *)PTR__objc_release_00124188)(puVar1);
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\reviveRefreshRewardIfNeeded.c）
}

#pragma mark - L3-引用 | reviveSendNext | 0x48740
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\reviveSendNext.c
- (id)reviveSendNext {
    // L3 引用：227 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\reviveSendNext.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L2-结构 | reviveStopWithReason_ | 0x48644
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\reviveStopWithReason_.c
- (id)reviveStopWithReason:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // void AntForestManager::reviveStopWithReason_(ID self,SEL param_2,ID param_3)
    // {
    //   ID IVar1;
    //   _reviveRunning = 0;
    //   _reviveCurrentUserId = 0;
    //   _reviveRequestToken = _reviveRequestToken + 1;
    //   objc_stub::removeAllObjects(_reviveQueue);
    //   IVar1 = objc_stub::length(param_3);
    //   if (IVar1 != 0) {
    //     IVar1 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_Y_m);
    //     recordStage_(self,IVar1);
    //     (*(code *)PTR__objc_release_00124188)(IVar1);
    //   }
    //   reviveRefreshRewardIfNeeded(self);
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\reviveStopWithReason_.c）
}

#pragma mark - L1-精确 | rewardTaskBridge | 0xd5494
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\rewardTaskBridge.c
- (id)rewardTaskBridge {
    return _rewardTaskBridge;
}

#pragma mark - L1-精确 | rewardTaskH5Url | 0xd54e4
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\rewardTaskH5Url.c
- (id)rewardTaskH5Url {
    return _rewardTaskH5Url;
}

#pragma mark - L1-精确 | rewardTaskStartTime | 0xd6174
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\rewardTaskStartTime.c
- (id)rewardTaskStartTime {
    return _rewardTaskStartTime;
}

#pragma mark - L3-引用 | runExtraModuleQueries | 0x73cc4
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\runExtraModuleQueries.c
- (id)runExtraModuleQueries {
    // L3 引用：156 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\runExtraModuleQueries.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L2-结构 | runManorTasks | 0x95db8
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\runManorTasks.c
- (id)runManorTasks {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // void AntForestManager::runManorTasks(ID self,SEL param_2)
    // {
    //   bool bVar1;
    //   bVar1 = enableAutoManor(self);
    //   if ((bVar1 & 1) != 0) {
    //     queryManorFarmTasks(self);
    //     executeManorTaskProcessScript(self);
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\runManorTasks.c）
}

#pragma mark - L3-引用 | runOrchardDailyExtras | 0x611b0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\runOrchardDailyExtras.c
- (id)runOrchardDailyExtras {
    // L3 引用：148 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\runOrchardDailyExtras.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L2-结构 | safeFlushBridge_message_url_ | 0x58120
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\safeFlushBridge_message_url_.c
- (id)safeFlushBridge:(id)a0 message:(id)a1 url:(id)a2 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    //     */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // void AntForestManager::safeFlushBridge_message_url_
    //                (ID self,SEL param_2,ID param_3,ID param_4,ID param_5)
    // {
    //   undefined *puVar1;
    //   ID IVar2;
    //   ulong uVar3;
    //   undefined *local_78;
    //   undefined4 local_70;
    //   undefined4 local_6c;
    //   code *local_68;
    //   undefined *local_60;
    //   undefined8 local_58;
    //   undefined8 local_50;
    //   undefined8 local_48;
    //   ID local_38;
    //   ID local_30;
    //   ID local_28;
    //   SEL local_20;
    //   ID local_18;
    //   if ((param_3 != 0) &&
    //      (local_38 = param_5, local_30 = param_4, local_28 = param_3, local_20 = param_2,
    //      local_18 = self, IVar2 = objc_stub::length(param_4), IVar2 != 0)) {
    //     noteRpcSent((ID)PTR_AntForestManager_001416e8);
    //     IVar2 = NSThread::isMainThread((ID)PTR__OBJC_CLASS___NSThread_00141908);
    //     puVar1 = PTR___dispatch_main_q_00124240;
    //     if ((IVar2 & 1) == 0) {
    //       local_78 = PTR___NSConcreteStackBlock_00124210;
    //       local_70 = 0xc2000000;
    //       local_6c = 0;
    //       local_68 = ___48__AntForestManager_safeFlushBridge_message_url___block_invoke;
    //       local_60 = &___block_descriptor_56_e8_32s40s48s_e5_v8__0l;
    //       local_58 = (*(code *)PTR__objc_retain_00124190)(local_28);
    //       local_50 = (*(code *)PTR__objc_retain_00124190)(local_30);
    //       local_48 = (*(code *)PTR__objc_retain_00124190)(local_38);
    //       _dispatch_async(puVar1,&local_78);
    //       (*(code *)PTR__objc_release_00124188)(puVar1);
    //     }
    //     else {
    //       uVar3 = _objc_opt_respondsToSelector(local_28,PTR_s__doFlushMessageQueue_url__0013f460);
    //       if ((uVar3 & 1) != 0) {
    //         objc_stub::_doFlushMessageQueue_url_(local_28,local_30,local_38);
    //       }
    //     }
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\safeFlushBridge_message_url_.c）
}

#pragma mark - L3-引用 | scanOceanForFriends_ | 0xaa764
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\scanOceanForFriends_.c
- (id)scanOceanForFriends:(id)a0 {
    // L3 引用：138 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\scanOceanForFriends_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L3-引用 | scanRankedFriends_cycle_ | 0xabae8
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\scanRankedFriends_cycle_.c
- (id)scanRankedFriends:(id)a0 cycle:(id)a1 {
    // L3 引用：66 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\scanRankedFriends_cycle_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L1-精确 | scheduledCollectTimer | 0xd57a0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\scheduledCollectTimer.c
- (id)scheduledCollectTimer {
    return _scheduledCollectTimer;
}

#pragma mark - L1-精确 | scheduledTimes | 0xd5a38
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\scheduledTimes.c
- (id)scheduledTimes {
    return _scheduledTimes;
}

#pragma mark - L1-精确 | scheduledWaterTimer | 0xd57f0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\scheduledWaterTimer.c
- (id)scheduledWaterTimer {
    return _scheduledWaterTimer;
}

#pragma mark - L2-结构 | selectOrchardSeed_ | 0x65c88
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\selectOrchardSeed_.c
- (id)selectOrchardSeed:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // void AntForestManager::selectOrchardSeed_(ID self,SEL param_2,ID param_3)
    // {
    //   undefined *puVar1;
    //   ID IVar2;
    //   ID IVar3;
    //   ID IVar4;
    //   ID local_80;
    //   ID local_50;
    //   IVar2 = objc_stub::length(param_3);
    //   if (IVar2 != 0) {
    //     IVar2 = farmBridge(self);
    //     if (IVar2 == 0) {
    //       local_80 = jsBridge(self);
    //       local_50 = local_80;
    //     }
    //     else {
    //       local_80 = IVar2;
    //     }
    //     IVar3 = (*(code *)PTR__objc_retain_00124190)(local_80);
    //     if (IVar2 == 0) {
    //       (*(code *)PTR__objc_release_00124188)(local_50);
    //     }
    //     (*(code *)PTR__objc_release_00124188)(IVar2);
    //     puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
    //     if (IVar3 == 0) {
    //       recordStage_(self,0x12d218);
    //     }
    //     else {
    //       IVar2 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    //       NSDate::timeIntervalSince1970(IVar2);
    //       NSString::stringWithFormat_((ID)puVar1,&cf__ld);
    //       (*(code *)PTR__objc_release_00124188)(IVar2);
    //       puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
    //       IVar2 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
    //       IVar4 = NSString::stringWithFormat_
    //                         ((ID)puVar1,
    //                          &
    //                          cf____handlerName___rpc___data____operationType___com_alipay_antfarm_orchardSelectSeed___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____supplyUpgrade__false__seedCode__________getResponse__true___callbackId___rpc_______seeds___
    //                         );
    //       (*(code *)PTR__objc_release_00124188)(IVar2);
    //       IVar2 = effectiveUrlForBridge_(self,IVar3);
    //       safeFlushBridge_message_url_(self,IVar3,IVar4,IVar2);
    //       (*(code *)PTR__objc_release_00124188)(IVar2);
    //     }
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\selectOrchardSeed_.c）
}

#pragma mark - L1-精确 | setAiFishBridge_ | 0xd5db0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setAiFishBridge_.c
- (void)setAiFishBridge_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L2-结构 | setAiFishH5Url_ | 0xd5e00
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setAiFishH5Url_.c
- (id)setAiFishH5Url:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_setProperty_nonatomic_copy replaced with injection:
    //    _objc_setProperty_fixup */
    // void AntForestManager::setAiFishH5Url_(ID self,SEL param_2,ID param_3)
    // {
    //   _aiFishH5Url = param_3;
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\setAiFishH5Url_.c）
}

#pragma mark - L1-精确 | setAutoCollectTimer_ | 0xd5718
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setAutoCollectTimer_.c
- (void)setAutoCollectTimer_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L2-结构 | setBridgeProbeHandler_ | 0xd5554
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setBridgeProbeHandler_.c
- (id)setBridgeProbeHandler:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_setProperty_nonatomic_copy replaced with injection:
    //    _objc_setProperty_fixup */
    // void AntForestManager::setBridgeProbeHandler_(ID self,SEL param_2,ID param_3,undefined4 param_4)
    // {
    //   _bridgeProbeHandler = param_3;
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\setBridgeProbeHandler_.c）
}

#pragma mark - L1-精确 | setCollectInterval_ | 0xd67bc
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setCollectInterval_.c
- (void)setCollectInterval_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setEnableAutoAIFish_ | 0xd61e8
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setEnableAutoAIFish_.c
- (void)setEnableAutoAIFish_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setEnableAutoCollect_ | 0xd5860
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setEnableAutoCollect_.c
- (void)setEnableAutoCollect_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setEnableAutoEarn_ | 0xd5938
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setEnableAutoEarn_.c
- (void)setEnableAutoEarn_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setEnableAutoFarmTasks_ | 0xd6230
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setEnableAutoFarmTasks_.c
- (void)setEnableAutoFarmTasks_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setEnableAutoManor_ | 0xd6278
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setEnableAutoManor_.c
- (void)setEnableAutoManor_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setEnableAutoOceanTasks_ | 0xd5ca8
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setEnableAutoOceanTasks_.c
- (void)setEnableAutoOceanTasks_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setEnableAutoPatrol_ | 0xd60bc
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setEnableAutoPatrol_.c
- (void)setEnableAutoPatrol_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setEnableAutoPatrolNew_ | 0xd6104
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setEnableAutoPatrolNew_.c
- (void)setEnableAutoPatrolNew_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setEnableAutoRain_ | 0xd58f0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setEnableAutoRain_.c
- (void)setEnableAutoRain_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setEnableAutoRevive_ | 0xd5980
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setEnableAutoRevive_.c
- (void)setEnableAutoRevive_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setEnableAutoRewardTasks_ | 0xd614c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setEnableAutoRewardTasks_.c
- (void)setEnableAutoRewardTasks_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setEnableAutoWater_ | 0xd5aa8
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setEnableAutoWater_.c
- (void)setEnableAutoWater_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setEnableBackgroundLoop_ | 0xd59c8
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setEnableBackgroundLoop_.c
- (void)setEnableBackgroundLoop_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setEnableCleanOcean_ | 0xd5c60
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setEnableCleanOcean_.c
- (void)setEnableCleanOcean_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setEnableModuleAntstall_ | 0xd6308
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setEnableModuleAntstall_.c
- (void)setEnableModuleAntstall_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setEnableModuleDodo_ | 0xd6470
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setEnableModuleDodo_.c
- (void)setEnableModuleDodo_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setEnableModuleGoldenbean_ | 0xd62c0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setEnableModuleGoldenbean_.c
- (void)setEnableModuleGoldenbean_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setEnableModuleLoanpromo_ | 0xd63e0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setEnableModuleLoanpromo_.c
- (void)setEnableModuleLoanpromo_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setEnableModuleNeverland_ | 0xd6398
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setEnableModuleNeverland_.c
- (void)setEnableModuleNeverland_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setEnableModuleReading_ | 0xd6428
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setEnableModuleReading_.c
- (void)setEnableModuleReading_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setEnableModuleSesame_ | 0xd64b8
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setEnableModuleSesame_.c
- (void)setEnableModuleSesame_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setEnableModuleSports_ | 0xd6350
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setEnableModuleSports_.c
- (void)setEnableModuleSports_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setEnableScheduledCollect_ | 0xd5a10
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setEnableScheduledCollect_.c
- (void)setEnableScheduledCollect_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setEnableSelfCollect_ | 0xd58a8
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setEnableSelfCollect_.c
- (void)setEnableSelfCollect_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setEnableWaterOnLaunch_ | 0xd5af0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setEnableWaterOnLaunch_.c
- (void)setEnableWaterOnLaunch_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setFailedTimes_ | 0xd6774
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setFailedTimes_.c
- (void)setFailedTimes_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setFarmBridge_ | 0xd5e64
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setFarmBridge_.c
- (void)setFarmBridge_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L2-结构 | setFarmH5Url_ | 0xd5eb4
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setFarmH5Url_.c
- (id)setFarmH5Url:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_setProperty_nonatomic_copy replaced with injection:
    //    _objc_setProperty_fixup */
    // void AntForestManager::setFarmH5Url_(ID self,SEL param_2,ID param_3)
    // {
    //   _farmH5Url = param_3;
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\setFarmH5Url_.c）
}

#pragma mark - L1-精确 | setFriendsBubbles_ | 0xd55f8
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setFriendsBubbles_.c
- (void)setFriendsBubbles_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L2-结构 | setFriendsName_ | 0x967ac
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setFriendsName_.c
- (id)setFriendsName:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // void AntForestManager::setFriendsName_(ID self,SEL param_2,ID param_3)
    // {
    //   ID local_48;
    //   ID local_30;
    //   if (param_3 == 0) {
    //     local_48 = NSMutableDictionary::dictionary((ID)PTR__OBJC_CLASS___NSMutableDictionary_00141868);
    //     local_30 = local_48;
    //   }
    //   else {
    //     local_48 = param_3;
    //   }
    //   *(ID *)(self + 0x38) = local_48;
    //   if (param_3 == 0) {
    //     (*(code *)PTR__objc_release_00124188)(local_30);
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\setFriendsName_.c）
}

#pragma mark - L2-结构 | setFriendsRank_ | 0x96264
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setFriendsRank_.c
- (id)setFriendsRank:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // void AntForestManager::setFriendsRank_(ID self,SEL param_2,ID param_3)
    // {
    //   ID local_48;
    //   ID local_30;
    //   if (param_3 == 0) {
    //     local_48 = NSMutableDictionary::dictionary((ID)PTR__OBJC_CLASS___NSMutableDictionary_00141868);
    //     local_30 = local_48;
    //   }
    //   else {
    //     local_48 = param_3;
    //   }
    //   *(ID *)(self + 0x30) = local_48;
    //   if (param_3 == 0) {
    //     (*(code *)PTR__objc_release_00124188)(local_30);
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\setFriendsRank_.c）
}

#pragma mark - L1-精确 | setIsManorChickenEating_ | 0xd6608
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setIsManorChickenEating_.c
- (void)setIsManorChickenEating_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setIsScanRunning_ | 0xd66ec
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setIsScanRunning_.c
- (void)setIsScanRunning_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setJsBridge_ | 0xd5460
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setJsBridge_.c
- (void)setJsBridge_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L2-结构 | setLastCleanedOceanUserId_ | 0xd5768
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setLastCleanedOceanUserId_.c
- (id)setLastCleanedOceanUserId:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_setProperty_nonatomic_copy replaced with injection:
    //    _objc_setProperty_fixup */
    // void AntForestManager::setLastCleanedOceanUserId_(ID self,SEL param_2,ID param_3)
    // {
    //   _lastCleanedOceanUserId = param_3;
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\setLastCleanedOceanUserId_.c）
}

#pragma mark - L2-结构 | setLastManorAnimalId_ | 0xd65b0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setLastManorAnimalId_.c
- (id)setLastManorAnimalId:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_setProperty_nonatomic_copy replaced with injection:
    //    _objc_setProperty_fixup */
    // void AntForestManager::setLastManorAnimalId_(ID self,SEL param_2,ID param_3)
    // {
    //   _lastManorAnimalId = param_3;
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\setLastManorAnimalId_.c）
}

#pragma mark - L2-结构 | setLastManorFarmId_ | 0x96bfc
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setLastManorFarmId_.c
- (id)setLastManorFarmId:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // void AntForestManager::setLastManorFarmId_(ID self,SEL param_2,ID param_3)
    // {
    //   ID IVar1;
    //   undefined8 uVar2;
    //   IVar1 = objc_stub::copy(param_3);
    //   uVar2 = *(undefined8 *)(self + 0x48);
    //   *(ID *)(self + 0x48) = IVar1;
    //   (*(code *)PTR__objc_release_00124188)(uVar2);
    //   IVar1 = objc_stub::length(*(ID *)(self + 0x48));
    //   if (IVar1 != 0) {
    //     IVar1 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    //     NSUserDefaults::setObject_forKey_
    //               (IVar1,*(undefined8 *)(self + 0x48),&cf_antforest_lastManorFarmId);
    //     (*(code *)PTR__objc_release_00124188)(IVar1);
    //     IVar1 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    //     NSUserDefaults::synchronize(IVar1);
    //     (*(code *)PTR__objc_release_00124188)(IVar1);
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\setLastManorFarmId_.c）
}

#pragma mark - L2-结构 | setLastManorFeedStatus_ | 0xd53cc
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setLastManorFeedStatus_.c
- (id)setLastManorFeedStatus:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_setProperty_nonatomic_copy replaced with injection:
    //    _objc_setProperty_fixup */
    // void AntForestManager::setLastManorFeedStatus_(ID self,SEL param_2,ID param_3)
    // {
    //   _lastManorFeedStatus = param_3;
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\setLastManorFeedStatus_.c）
}

#pragma mark - L2-结构 | setLastManorFoodStock_ | 0x96dcc
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setLastManorFoodStock_.c
- (id)setLastManorFoodStock:(long long)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // void AntForestManager::setLastManorFoodStock_(ID self,SEL param_2,long_long param_3)
    // {
    //   ID IVar1;
    //   *(long_long *)(self + 0x60) = param_3;
    //   if (-1 < (long)param_3) {
    //     IVar1 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    //     NSUserDefaults::setInteger_forKey_(IVar1,param_3,&cf_antforest_lastManorFoodStock);
    //     (*(code *)PTR__objc_release_00124188)(IVar1);
    //     IVar1 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    //     NSUserDefaults::synchronize(IVar1);
    //     (*(code *)PTR__objc_release_00124188)(IVar1);
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\setLastManorFoodStock_.c）
}

#pragma mark - L2-结构 | setLastManorFoodStockLimit_ | 0x96f50
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setLastManorFoodStockLimit_.c
- (id)setLastManorFoodStockLimit:(long long)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // void AntForestManager::setLastManorFoodStockLimit_(ID self,SEL param_2,long_long param_3)
    // {
    //   ID IVar1;
    //   *(long_long *)(self + 0x68) = param_3;
    //   if (0 < (long)param_3) {
    //     IVar1 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    //     NSUserDefaults::setInteger_forKey_(IVar1,param_3,&cf_antforest_lastManorFoodStockLimit);
    //     (*(code *)PTR__objc_release_00124188)(IVar1);
    //     IVar1 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    //     NSUserDefaults::synchronize(IVar1);
    //     (*(code *)PTR__objc_release_00124188)(IVar1);
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\setLastManorFoodStockLimit_.c）
}

#pragma mark - L2-结构 | setLastManorManureCollectDate_ | 0xd664c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setLastManorManureCollectDate_.c
- (id)setLastManorManureCollectDate:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_setProperty_nonatomic_copy replaced with injection:
    //    _objc_setProperty_fixup */
    // void AntForestManager::setLastManorManureCollectDate_(ID self,SEL param_2,ID param_3)
    // {
    //   _lastManorManureCollectDate = param_3;
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\setLastManorManureCollectDate_.c）
}

#pragma mark - L1-精确 | setLastManorNextFeedTime_ | 0xd5420
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setLastManorNextFeedTime_.c
- (void)setLastManorNextFeedTime_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setLastPkInteractionTime_ | 0xd6924
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setLastPkInteractionTime_.c
- (void)setLastPkInteractionTime_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setLastRankFetchedIndex_ | 0xd68a4
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setLastRankFetchedIndex_.c
- (void)setLastRankFetchedIndex_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L2-结构 | setLastRpcOperationType_ | 0xd67fc
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setLastRpcOperationType_.c
- (id)setLastRpcOperationType:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_setProperty_nonatomic_copy replaced with injection:
    //    _objc_setProperty_fixup */
    // void AntForestManager::setLastRpcOperationType_(ID self,SEL param_2,ID param_3)
    // {
    //   _lastRpcOperationType = param_3;
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\setLastRpcOperationType_.c）
}

#pragma mark - L1-精确 | setLastScanStartTime_ | 0xd6734
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setLastScanStartTime_.c
- (void)setLastScanStartTime_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L2-结构 | setLastSilentRankCallbackId_ | 0xd6850
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setLastSilentRankCallbackId_.c
- (id)setLastSilentRankCallbackId:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_setProperty_nonatomic_copy replaced with injection:
    //    _objc_setProperty_fixup */
    // void AntForestManager::setLastSilentRankCallbackId_(ID self,SEL param_2,ID param_3)
    // {
    //   _lastSilentRankCallbackId = param_3;
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\setLastSilentRankCallbackId_.c）
}

#pragma mark - L1-精确 | setLastSilentTaskTransitTimestamp_ | 0xd68e4
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setLastSilentTaskTransitTimestamp_.c
- (void)setLastSilentTaskTransitTimestamp_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setLogRecord_ | 0xd5648
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setLogRecord_.c
- (void)setLogRecord_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setLotteryBridge_ | 0xd6014
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setLotteryBridge_.c
- (void)setLotteryBridge_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L2-结构 | setLotteryH5Url_ | 0xd6064
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setLotteryH5Url_.c
- (id)setLotteryH5Url:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_setProperty_nonatomic_copy replaced with injection:
    //    _objc_setProperty_fixup */
    // void AntForestManager::setLotteryH5Url_(ID self,SEL param_2,ID param_3)
    // {
    //   _lotteryH5Url = param_3;
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\setLotteryH5Url_.c）
}

#pragma mark - L1-精确 | setManorBridge_ | 0xd650c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setManorBridge_.c
- (void)setManorBridge_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L2-结构 | setManorH5Url_ | 0xd655c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setManorH5Url_.c
- (id)setManorH5Url:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_setProperty_nonatomic_copy replaced with injection:
    //    _objc_setProperty_fixup */
    // void AntForestManager::setManorH5Url_(ID self,SEL param_2,ID param_3)
    // {
    //   _manorH5Url = param_3;
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\setManorH5Url_.c）
}

#pragma mark - L1-精确 | setManorManureIndexSentAt_ | 0xd69a4
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setManorManureIndexSentAt_.c
- (void)setManorManureIndexSentAt_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setManorManureOldTotal_ | 0xd6964
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setManorManureOldTotal_.c
- (void)setManorManureOldTotal_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setManorManureSpreadSentAt_ | 0xd69e4
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setManorManureSpreadSentAt_.c
- (void)setManorManureSpreadSentAt_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setManorTaskPanelOpened_ | 0xd66a4
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setManorTaskPanelOpened_.c
- (void)setManorTaskPanelOpened_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setMonopolyBridge_ | 0xd5f18
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setMonopolyBridge_.c
- (void)setMonopolyBridge_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setMonopolyDrawerOpened_ | 0xd5fc0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setMonopolyDrawerOpened_.c
- (void)setMonopolyDrawerOpened_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L2-结构 | setMonopolyH5Url_ | 0xd5f68
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setMonopolyH5Url_.c
- (id)setMonopolyH5Url:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_setProperty_nonatomic_copy replaced with injection:
    //    _objc_setProperty_fixup */
    // void AntForestManager::setMonopolyH5Url_(ID self,SEL param_2,ID param_3)
    // {
    //   _monopolyH5Url = param_3;
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\setMonopolyH5Url_.c）
}

#pragma mark - L2-结构 | setMyUserId_ | 0x969a4
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setMyUserId_.c
- (id)setMyUserId:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // void AntForestManager::setMyUserId_(ID self,SEL param_2,ID param_3)
    // {
    //   undefined8 uVar1;
    //   ulong uVar2;
    //   ID IVar3;
    //   uVar1 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
    //   uVar2 = _objc_opt_isKindOfClass(param_3,uVar1);
    //   if (((uVar2 & 1) != 0) && (IVar3 = objc_stub::length(param_3), IVar3 != 0)) {
    //     IVar3 = objc_stub::copy(param_3);
    //     uVar1 = *(undefined8 *)(self + 0x40);
    //     *(ID *)(self + 0x40) = IVar3;
    //     (*(code *)PTR__objc_release_00124188)(uVar1);
    //     IVar3 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    //     NSUserDefaults::setObject_forKey_(IVar3,*(undefined8 *)(self + 0x40),&cf_lastKnownUserId);
    //     (*(code *)PTR__objc_release_00124188)(IVar3);
    //     IVar3 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    //     NSUserDefaults::synchronize(IVar3);
    //     (*(code *)PTR__objc_release_00124188)(IVar3);
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\setMyUserId_.c）
}

#pragma mark - L1-精确 | setOceanBridge_ | 0xd5cfc
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setOceanBridge_.c
- (void)setOceanBridge_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L2-结构 | setOceanH5Url_ | 0xd5d4c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setOceanH5Url_.c
- (id)setOceanH5Url:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_setProperty_nonatomic_copy replaced with injection:
    //    _objc_setProperty_fixup */
    // void AntForestManager::setOceanH5Url_(ID self,SEL param_2,ID param_3)
    // {
    //   _oceanH5Url = param_3;
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\setOceanH5Url_.c）
}

#pragma mark - L1-精确 | setRewardTaskBridge_ | 0xd54b0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setRewardTaskBridge_.c
- (void)setRewardTaskBridge_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L2-结构 | setRewardTaskH5Url_ | 0xd5500
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setRewardTaskH5Url_.c
- (id)setRewardTaskH5Url:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_setProperty_nonatomic_copy replaced with injection:
    //    _objc_setProperty_fixup */
    // void AntForestManager::setRewardTaskH5Url_(ID self,SEL param_2,ID param_3)
    // {
    //   _rewardTaskH5Url = param_3;
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\setRewardTaskH5Url_.c）
}

#pragma mark - L2-结构 | setRewardTaskStartTime_ | 0xd6190
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setRewardTaskStartTime_.c
- (id)setRewardTaskStartTime:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_setProperty_nonatomic_copy replaced with injection:
    //    _objc_setProperty_fixup */
    // void AntForestManager::setRewardTaskStartTime_(ID self,SEL param_2,ID param_3)
    // {
    //   _rewardTaskStartTime = param_3;
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\setRewardTaskStartTime_.c）
}

#pragma mark - L1-精确 | setScheduledCollectTimer_ | 0xd57bc
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setScheduledCollectTimer_.c
- (void)setScheduledCollectTimer_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setScheduledTimes_ | 0xd5a54
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setScheduledTimes_.c
- (void)setScheduledTimes_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setScheduledWaterTimer_ | 0xd580c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setScheduledWaterTimer_.c
- (void)setScheduledWaterTimer_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setSilentBrowseWebView_ | 0xd55a8
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setSilentBrowseWebView_.c
- (void)setSilentBrowseWebView_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setTodayCollectedEnergy_ | 0xd56d8
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setTodayCollectedEnergy_.c
- (void)setTodayCollectedEnergy_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setTotalCollectedEnergy_ | 0xd5698
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setTotalCollectedEnergy_.c
- (void)setTotalCollectedEnergy_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setWaterEnergyId_ | 0xd5b7c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setWaterEnergyId_.c
- (void)setWaterEnergyId_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setWaterFriendIds_ | 0xd5bbc
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setWaterFriendIds_.c
- (void)setWaterFriendIds_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setWaterReminderEnabled_ | 0xd5b38
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setWaterReminderEnabled_.c
- (void)setWaterReminderEnabled_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L1-精确 | setWaterScheduledTimes_ | 0xd5c0c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\setWaterScheduledTimes_.c
- (void)setWaterScheduledTimes_ {
    // TODO: 行为未从静态证据恢复（Ghidra 伪代码仅含 return）
}

#pragma mark - L2-结构 | sharedInstance | 0x0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\sharedInstance.c
- (id)sharedInstance {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    //     */
    // ID AntForestManager::sharedInstance(ID self,SEL param_2)
    // {
    //   undefined *local_58;
    //   undefined4 local_50;
    //   undefined4 local_4c;
    //   code *local_48;
    //   undefined *local_40;
    //   ID local_38;
    //   SEL local_30;
    //   ID local_28;
    //   undefined **local_20;
    //   undefined8 *local_18;
    //   local_20 = &local_58;
    //   local_58 = PTR___NSConcreteStackBlock_00124210;
    //   local_50 = 0xc0000000;
    //   local_4c = 0;
    //   local_48 = ___34__AntForestManager_sharedInstance__block_invoke;
    //   local_40 = &___block_descriptor_40_e5_v8__0l;
    //   local_18 = &_sharedInstance_onceToken;
    //   if (_sharedInstance_onceToken + 1 != 0) {
    //     local_38 = self;
    //     local_30 = param_2;
    //     local_28 = self;
    //     _dispatch_once(_sharedInstance_onceToken + 1,&_sharedInstance_onceToken,local_20);
    //   }
    //   return _afm;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\sharedInstance.c）
}

#pragma mark - L2-结构 | sharedLock | 0x0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\sharedLock.c
- (id)sharedLock {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    //     */
    // ID AntForestManager::sharedLock(ID self,SEL param_2)
    // {
    //   if (_sharedLock_onceToken + 1 != 0) {
    //     _dispatch_once(_sharedLock_onceToken + 1,&_sharedLock_onceToken,&___block_literal_global_354);
    //   }
    //   return _sharedLock_sharedLock;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\sharedLock.c）
}

#pragma mark - L2-结构 | signFarmDailyWithKey_ | 0x92814
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\signFarmDailyWithKey_.c
- (id)signFarmDailyWithKey:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // void AntForestManager::signFarmDailyWithKey_(ID self,SEL param_2,ID param_3)
    // {
    //   ID IVar1;
    //   ID IVar2;
    //   IVar1 = objc_stub::isEqualToString_(_signFarmDailyWithKey__lastSignKey,param_3);
    //   if ((IVar1 & 1) == 0) {
    //     IVar2 = objc_stub::copy(param_3);
    //     IVar1 = _signFarmDailyWithKey__lastSignKey;
    //     _signFarmDailyWithKey__lastSignKey = IVar2;
    //     (*(code *)PTR__objc_release_00124188)(IVar1);
    //     IVar1 = NSString::stringWithFormat_
    //                       ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_Q_Wck_WgbLke___0R_);
    //     recordStage_(self,IVar1);
    //     (*(code *)PTR__objc_release_00124188)(IVar1);
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\signFarmDailyWithKey_.c）
}

#pragma mark - L3-引用 | signManorDaily | 0x93638
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\signManorDaily.c
- (id)signManorDaily {
    // L3 引用：83 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\signManorDaily.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L2-结构 | signVitalityTask_ | 0x66160
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\signVitalityTask_.c
- (id)signVitalityTask:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // void AntForestManager::signVitalityTask_(ID self,SEL param_2,ID param_3)
    // {
    //   signVitalityTask_sceneCode_(self,param_3,0x12c5b8);
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\signVitalityTask_.c）
}

#pragma mark - L3-引用 | signVitalityTask_sceneCode_ | 0x661c4
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\signVitalityTask_sceneCode_.c
- (id)signVitalityTask:(id)a0 sceneCode:(id)a1 {
    // L3 引用：320 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\signVitalityTask_sceneCode_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L1-精确 | silentBrowseWebView | 0xd558c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\silentBrowseWebView.c
- (id)silentBrowseWebView {
    return _silentBrowseWebView;
}

#pragma mark - L2-结构 | spreadOrchardManureIfPossible | 0x61e10
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\spreadOrchardManureIfPossible.c
- (id)spreadOrchardManureIfPossible {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // void AntForestManager::spreadOrchardManureIfPossible(ID self,SEL param_2)
    // {
    //   undefined *puVar1;
    //   bool bVar2;
    //   ID IVar3;
    //   undefined8 uVar4;
    //   ID IVar5;
    //   ID IVar6;
    //   ID IVar7;
    //   double extraout_d0;
    //   ID local_a0;
    //   ID local_60;
    //   bVar2 = enableAutoFarmTasks(self);
    //   if (((bVar2 & 1) != 0) && (IVar3 = farmBridge(self), IVar3 != 0)) {
    //     uVar4 = _getCurrentDateString();
    //     IVar5 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    //     IVar5 = NSUserDefaults::stringForKey_(IVar5,&cf_orchardManureDoneDate);
    //     IVar6 = NSUserDefaults::isEqualToString_(IVar5,uVar4);
    //     (*(code *)PTR__objc_release_00124188)(IVar5);
    //     if ((IVar6 & 1) == 0) {
    //       IVar5 = effectiveUrlForSceneCode_(self,0x128198);
    //       if (IVar5 == 0) {
    //         local_a0 = effectiveUrlForBridge_(self,IVar3);
    //         local_60 = local_a0;
    //       }
    //       else {
    //         local_a0 = IVar5;
    //       }
    //       IVar6 = (*(code *)PTR__objc_retain_00124190)(local_a0);
    //       if (IVar5 == 0) {
    //         (*(code *)PTR__objc_release_00124188)(local_60);
    //       }
    //       (*(code *)PTR__objc_release_00124188)(IVar5);
    //       puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
    //       IVar5 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    //       NSDate::timeIntervalSince1970(IVar5);
    //       NSString::stringWithFormat_((ID)puVar1,&cf__ld);
    //       (*(code *)PTR__objc_release_00124188)(IVar5);
    //       puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
    //       IVar5 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
    //       IVar7 = NSString::stringWithFormat_
    //                         ((ID)puVar1,
    //                          &
    //                          cf____handlerName___rpc___data____operationType___com_alipay_antfarm_orchardIndex___showError__false__showLoading__false__headers____source___ch_appcenter__chsub_9patch___ags_source___ch_appcenter__chsub_9patch____requestData_____inHomepage___true___requestType___NORMAL___sceneCode___ORCHARD___source___ch_appcenter__chsub_9patch___version___0_1_2411251623_29_____getResponse__true___callbackId___rpc_______oidx___
    //                         );
    //       (*(code *)PTR__objc_release_00124188)(IVar5);
    //       safeFlushBridge_message_url_(self,IVar3,IVar7,IVar6);
    //       IVar3 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    //       NSDate::timeIntervalSince1970(IVar3);
    //       setManorManureIndexSentAt_(self,extraout_d0);
    //       (*(code *)PTR__objc_release_00124188)(IVar3);
    //       recordStage_(self,0x12ca58);
    //     }
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\spreadOrchardManureIfPossible.c）
}

#pragma mark - L2-结构 | startAutoCollectTimerWithInterval_ | 0x51b9c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\startAutoCollectTimerWithInterval_.c
- (id)startAutoCollectTimerWithInterval:(double)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // void AntForestManager::startAutoCollectTimerWithInterval_(ID self,SEL param_2,double param_3)
    // {
    //   bool bVar1;
    //   ID IVar2;
    //   ID IVar3;
    //   undefined8 in_x6;
    //   undefined8 in_x7;
    //   long lVar4;
    //   double dVar5;
    //   double local_80;
    //   double local_28;
    //   local_28 = param_3;
    //   if (param_3 <= 0.0) {
    //     local_28 = 300.0;
    //   }
    //   IVar2 = autoCollectTimer(self);
    //   IVar3 = objc_stub::isValid(IVar2);
    //   bVar1 = false;
    //   if ((IVar3 & 1) != 0) {
    //     dVar5 = collectInterval(self);
    //     bVar1 = dVar5 == local_28;
    //   }
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   if (!bVar1) {
    //     IVar2 = autoCollectTimer(self);
    //     objc_stub::invalidate(IVar2);
    //     (*(code *)PTR__objc_release_00124188)(IVar2);
    //     setAutoCollectTimer_(self,0);
    //     setCollectInterval_(self,local_28);
    //     setFailedTimes_(self,0);
    //     local_80 = local_28 / 60.0;
    //     if (local_80 <= 1.0) {
    //       local_80 = 1.0;
    //     }
    //     lVar4 = (long)local_80;
    //     IVar2 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_TS_s__TR_);
    //     recordStage_(self,IVar2);
    //     (*(code *)PTR__objc_release_00124188)(IVar2);
    //     IVar2 = NSTimer::timerWithTimeInterval_target_selector_userInfo_repeats_
    //                       ((ID)PTR__OBJC_CLASS___NSTimer_00141848,local_28,self,
    //                        PTR_s_autoCollectBubbles_0013f5d8,0,1,in_x6,in_x7,lVar4);
    //     setAutoCollectTimer_(self,IVar2);
    //     (*(code *)PTR__objc_release_00124188)(IVar2);
    //     IVar2 = NSRunLoop::mainRunLoop((ID)PTR__OBJC_CLASS___NSRunLoop_001418e8);
    //     IVar3 = autoCollectTimer(self);
    //     NSRunLoop::addTimer_forMode_(IVar2,IVar3,*(undefined8 *)PTR__NSRunLoopCommonModes_00124318);
    //     (*(code *)PTR__objc_release_00124188)(IVar3);
    //     (*(code *)PTR__objc_release_00124188)(IVar2);
    //     ensureBackgroundPulseTimer(self);
    //     ensureMaturedBubbleTimer(self);
    //     IVar2 = autoCollectTimer(self);
    //     objc_stub::fire(IVar2);
    //     (*(code *)PTR__objc_release_00124188)(IVar2);
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\startAutoCollectTimerWithInterval_.c）
}

#pragma mark - L2-结构 | startLaunchWateringThenCollect | 0x4d0b4
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\startLaunchWateringThenCollect.c
- (id)startLaunchWateringThenCollect {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // void AntForestManager::startLaunchWateringThenCollect(ID self,SEL param_2)
    // {
    //   bool bVar1;
    //   ID self;
    //   ID IVar2;
    //   bVar1 = enableAutoCollect(self);
    //   if ((_waterLaunchAttempted & 1) == 0) {
    //     _waterLaunchAttempted = 1;
    //     if ((_waterRunning & 1) == 0) {
    //       self = waterFriendIds(self);
    //       IVar2 = objc_stub::count(self);
    //       (*(code *)PTR__objc_release_00124188)(self);
    //       if (IVar2 == 0) {
    //         recordStage_(self,0x12b578);
    //         if ((bVar1 & 1) != 0) {
    //           autoCollectBubbles(self);
    //         }
    //       }
    //       else {
    //         _collectAfterLaunchWater = (byte)bVar1 & 1;
    //         startWateringSelectedFriendsWithReason_(self,0x12b598);
    //       }
    //     }
    //     else {
    //       recordStage_(self,0x12b558);
    //       if ((bVar1 & 1) != 0) {
    //         autoCollectBubbles(self);
    //       }
    //     }
    //   }
    //   else if ((bVar1 & 1) != 0) {
    //     autoCollectBubbles(self);
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\startLaunchWateringThenCollect.c）
}

#pragma mark - L2-结构 | startScheduledCollectTimer | 0x51efc
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\startScheduledCollectTimer.c
- (id)startScheduledCollectTimer {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // void AntForestManager::startScheduledCollectTimer(ID self,SEL param_2)
    // {
    //   ID IVar1;
    //   ID IVar2;
    //   IVar1 = scheduledCollectTimer(self);
    //   objc_stub::invalidate(IVar1);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   IVar1 = NSTimer::timerWithTimeInterval_target_selector_userInfo_repeats_
    //                     ((ID)PTR__OBJC_CLASS___NSTimer_00141848,0x3ff0000000000000,self,
    //                      PTR_s_checkScheduledCollect_0013f6b0,0,1);
    //   setScheduledCollectTimer_(self,IVar1);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   IVar1 = NSRunLoop::mainRunLoop((ID)PTR__OBJC_CLASS___NSRunLoop_001418e8);
    //   IVar2 = scheduledCollectTimer(self);
    //   NSRunLoop::addTimer_forMode_(IVar1,IVar2,*(undefined8 *)PTR__NSRunLoopCommonModes_00124318);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   ensureBackgroundPulseTimer(self);
    //   checkScheduledCollect(self);
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\startScheduledCollectTimer.c）
}

#pragma mark - L2-结构 | startScheduledWaterTimer | 0x4e5a4
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\startScheduledWaterTimer.c
- (id)startScheduledWaterTimer {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // void AntForestManager::startScheduledWaterTimer(ID self,SEL param_2)
    // {
    //   ID IVar1;
    //   ID IVar2;
    //   IVar1 = scheduledWaterTimer(self);
    //   objc_stub::invalidate(IVar1);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   IVar1 = NSTimer::timerWithTimeInterval_target_selector_userInfo_repeats_
    //                     ((ID)PTR__OBJC_CLASS___NSTimer_00141848,0x3ff0000000000000,self,
    //                      PTR_s_checkScheduledWater_0013f6b8,0,1);
    //   setScheduledWaterTimer_(self,IVar1);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   IVar1 = NSRunLoop::mainRunLoop((ID)PTR__OBJC_CLASS___NSRunLoop_001418e8);
    //   IVar2 = scheduledWaterTimer(self);
    //   NSRunLoop::addTimer_forMode_(IVar1,IVar2,*(undefined8 *)PTR__NSRunLoopCommonModes_00124318);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   checkScheduledWater(self);
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\startScheduledWaterTimer.c）
}

#pragma mark - L2-结构 | startTakeLookContinuation | 0x55000
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\startTakeLookContinuation.c
- (id)startTakeLookContinuation {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // void AntForestManager::startTakeLookContinuation(ID self,SEL param_2)
    // {
    //   bool bVar1;
    //   undefined8 uVar2;
    //   uVar2 = (*(code *)PTR__objc_retain_00124190)(self);
    //   _objc_sync_enter();
    //   bVar1 = (_takeLookRunning & 1) == 0;
    //   if (bVar1) {
    //     _takeLookRunning = 1;
    //     _takeLookWaitingForFriend = 0;
    //     _takeLookCurrentFriendId = 0;
    //     _takeLookRounds = 0;
    //     _takeLookPass = 1;
    //     _takeLookTotalRounds = 0;
    //     _takeLookRequestToken = _takeLookRequestToken + 1;
    //     objc_stub::removeAllObjects(_takeLookVisitedFriends);
    //   }
    //   _objc_sync_exit(uVar2);
    //   (*(code *)PTR__objc_release_00124188)(uVar2);
    //   if (bVar1) {
    //     recordStage_(self,0x12bc58);
    //     requestNextTakeLook(self);
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\startTakeLookContinuation.c）
}

#pragma mark - L3-引用 | startWateringSelectedFriendsWithReason_ | 0x4cd10
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\startWateringSelectedFriendsWithReason_.c
- (id)startWateringSelectedFriendsWithReason:(id)a0 {
    // L3 引用：65 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\startWateringSelectedFriendsWithReason_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L2-结构 | stopAutoCollectTimer | 0x51e9c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\stopAutoCollectTimer.c
- (id)stopAutoCollectTimer {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // void AntForestManager::stopAutoCollectTimer(ID self,SEL param_2)
    // {
    //   ID self;
    //   self = autoCollectTimer(self);
    //   objc_stub::invalidate(self);
    //   (*(code *)PTR__objc_release_00124188)(self);
    //   setAutoCollectTimer_(self,0);
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\stopAutoCollectTimer.c）
}

#pragma mark - L3-引用 | takeLook | 0x545dc
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\takeLook.c
- (id)takeLook {
    // L3 引用：185 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\takeLook.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L1-精确 | todayCollectedEnergy | 0xd56bc
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\todayCollectedEnergy.c
- (long long)todayCollectedEnergy {
    return _todayCollectedEnergy;
}

#pragma mark - L1-精确 | totalCollectedEnergy | 0xd567c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\totalCollectedEnergy.c
- (long long)totalCollectedEnergy {
    return _totalCollectedEnergy;
}

#pragma mark - L3-引用 | updateWaterFriendListFromResponse_ | 0x4e8b4
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\updateWaterFriendListFromResponse_.c
- (id)updateWaterFriendListFromResponse:(id)a0 {
    // L3 引用：278 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\updateWaterFriendListFromResponse_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L3-引用 | urlForSceneCode_bridge_ | 0x5cb6c
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\urlForSceneCode_bridge_.c
- (id)urlForSceneCode:(id)a0 bridge:(id)a1 {
    // L3 引用：116 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\urlForSceneCode_bridge_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L3-引用 | waterDisplayNameForUser_ | 0x47af4
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\waterDisplayNameForUser_.c
- (id)waterDisplayNameForUser:(id)a0 {
    // L3 引用：79 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\waterDisplayNameForUser_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L1-精确 | waterEnergyId | 0xd5b60
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\waterEnergyId.c
- (long long)waterEnergyId {
    return _waterEnergyId;
}

#pragma mark - L2-结构 | waterFinishCurrentFriendWithStatus_ | 0x4b494
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\waterFinishCurrentFriendWithStatus_.c
- (id)waterFinishCurrentFriendWithStatus:(id)a0 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // void AntForestManager::waterFinishCurrentFriendWithStatus_(ID self,SEL param_2,ID param_3)
    // {
    //   ID IVar1;
    //   waterDisplayNameForUser_(self,_waterCurrentUserId);
    //   IVar1 = objc_stub::length(param_3);
    //   if (IVar1 != 0) {
    //     IVar1 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_Gm4l);
    //     recordStage_(self,IVar1);
    //     (*(code *)PTR__objc_release_00124188)(IVar1);
    //   }
    //   _waterQueueIndex = _waterQueueIndex + 1;
    //   _waterCurrentUserId = 0;
    //   _waterCurrentBizNo = 0;
    //   _waterTargetCount = 0;
    //   _waterSucceededCount = 0;
    //   _waterRetryCount = 0;
    //   _waterAwaitingTransfer = 0;
    //   _waterAwaitingLimit = 0;
    //   _waterAwaitingHome = 0;
    //   _waterRequestToken = _waterRequestToken + 1;
    //   objc_stub::performSelector_withObject_afterDelay_
    //             (self,0x3ff8000000000000,PTR_s_waterStartNextFriend_00140f18,0);
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\waterFinishCurrentFriendWithStatus_.c）
}

#pragma mark - L1-精确 | waterFriendIds | 0xd5ba0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\waterFriendIds.c
- (id)waterFriendIds {
    return _waterFriendIds;
}

#pragma mark - L1-精确 | waterGrams | 0x470e0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\waterGrams.c
- (long long)waterGrams {
    long long value = 10;
    long long key = [self waterEnergyId];
    if (key == 0x28) value = 0x12;
    if (key == 0x29) value = 0x21;
    if (key == 0x2a) value = 0x42;
    return value;
}

#pragma mark - L1-精确 | waterReminderEnabled | 0xd5b18
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\waterReminderEnabled.c
- (BOOL)waterReminderEnabled {
    return _waterReminderEnabled & 1;
}

#pragma mark - L3-引用 | waterRequestFriendHome | 0x4bd68
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\waterRequestFriendHome.c
- (id)waterRequestFriendHome {
    // L3 引用：61 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\waterRequestFriendHome.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L2-结构 | waterRequestLimit | 0x4c090
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\waterRequestLimit.c
- (id)waterRequestLimit {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    //     */
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // void AntForestManager::waterRequestLimit(ID self,SEL param_2)
    // {
    //   undefined *puVar1;
    //   ID IVar2;
    //   dispatch_time_t dVar3;
    //   cfstringStruct *local_58;
    //   cfstringStruct *local_50;
    //   cfstringStruct *local_48;
    //   cfstringStruct *local_40;
    //   cfstringStruct *local_38;
    //   cfstringStruct *local_30;
    //   undefined8 local_28;
    //   cfstringStruct *local_20;
    //   long local_18;
    //   local_18 = *(long *)PTR____stack_chk_guard_00124230;
    //   _waterRequestToken = _waterRequestToken + 1;
    //   _waterAwaitingHome = 0;
    //   _waterAwaitingLimit = 1;
    //   _waterRetryCount = 0;
    //   local_58 = &cf_queryBizType;
    //   local_38 = &cf_waterLimit;
    //   local_50 = &cf_source;
    //   local_30 = &cf_SELF_HOME;
    //   local_48 = &cf_targetUserId;
    //   local_28 = _waterCurrentUserId;
    //   local_40 = &cf_version;
    //   local_20 = &cf_20230501;
    //   IVar2 = NSDictionary::dictionaryWithObjects_forKeys_count_
    //                     ((ID)PTR__OBJC_CLASS___NSDictionary_00141748,&local_38,&local_58,4);
    //   waterSendRPC_body_(self,0x12b1f8,IVar2);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   dVar3 = _dispatch_time(0,3000000000);
    //   puVar1 = PTR___dispatch_main_q_00124240;
    //   (*(code *)PTR__objc_retain_00124190)(self);
    //   _dispatch_after(dVar3,puVar1);
    //   (*(code *)PTR__objc_release_00124188)(puVar1);
    //   if (*(long *)PTR____stack_chk_guard_00124230 - local_18 != 0) {
    //                     /* WARNING: Subroutine does not return */
    //     ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_18);
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\waterRequestLimit.c）
}

#pragma mark - L1-精确 | waterScheduledTimes | 0xd5bf0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\waterScheduledTimes.c
- (id)waterScheduledTimes {
    return _waterScheduledTimes;
}

#pragma mark - L3-引用 | waterSendRPC_body_ | 0x4b8f8
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\waterSendRPC_body_.c
- (id)waterSendRPC:(id)a0 body:(id)a1 {
    // L3 引用：86 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\waterSendRPC_body_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L2-结构 | waterStartNextFriend | 0x4c888
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\waterStartNextFriend.c
- (id)waterStartNextFriend {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Restarted to delay deadcode elimination for space: ram */
    // void AntForestManager::waterStartNextFriend(ID self,SEL param_2)
    // {
    //   ulong uVar1;
    //   ID IVar2;
    //   ID IVar3;
    //   ID IVar4;
    //   long local_d0;
    //   uint local_94;
    //   uVar1 = _waterQueueIndex;
    //   if ((_waterRunning & 1) != 0) {
    //     IVar2 = objc_stub::count(_waterQueue);
    //     if (uVar1 < IVar2) {
    //       IVar3 = objc_stub::objectAtIndexedSubscript_(_waterQueue,_waterQueueIndex);
    //       IVar2 = _waterCurrentUserId;
    //       _waterCurrentUserId = IVar3;
    //       (*(code *)PTR__objc_release_00124188)(IVar2);
    //       IVar3 = objc_stub::length(_waterCurrentUserId);
    //       IVar2 = _waterCurrentUserId;
    //       local_94 = 1;
    //       if (IVar3 != 0) {
    //         IVar3 = myUserId(self);
    //         IVar2 = objc_stub::isEqualToString_(IVar2);
    //         local_94 = (uint)IVar2;
    //         (*(code *)PTR__objc_release_00124188)(IVar3);
    //       }
    //       if ((local_94 & 1) == 0) {
    //         IVar2 = _waterDailyCounts();
    //         IVar3 = objc_stub::objectForKeyedSubscript_(IVar2,_waterCurrentUserId);
    //         IVar4 = objc_stub::integerValue(IVar3);
    //         (*(code *)PTR__objc_release_00124188)(IVar3);
    //         (*(code *)PTR__objc_release_00124188)(IVar2);
    //         local_d0 = 3 - IVar4;
    //         if (local_d0 < 1) {
    //           local_d0 = 0;
    //         }
    //         if (local_d0 == 0) {
    //           waterFinishCurrentFriendWithStatus_(self,0x12b4b8);
    //         }
    //         else {
    //           _waterTargetCount = local_d0;
    //           _waterSucceededCount = 0;
    //           _waterRetryCount = 0;
    //           _waterTransferRetryCount = 0;
    //           waterRequestFriendHome(self);
    //         }
    //       }
    //       else {
    //         waterFinishCurrentFriendWithStatus_(self,0x12b498);
    //       }
    //     }
    //     else {
    //       IVar2 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&::cf__);
    //       waterStopWithReason_(self,IVar2);
    //       (*(code *)PTR__objc_release_00124188)(IVar2);
    //     }
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\waterStartNextFriend.c）
}

#pragma mark - L3-引用 | waterStopWithReason_ | 0x4b608
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\waterStopWithReason_.c
- (id)waterStopWithReason:(id)a0 {
    // L3 引用：64 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\waterStopWithReason_.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L3-引用 | waterTransferOnce | 0x4c340
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\waterTransferOnce.c
- (id)waterTransferOnce {
    // L3 引用：120 行伪代码，需人工逐句翻译
    // 完整伪代码见: capture\decompiled-arm64\objc-methods\AntForestManager\waterTransferOnce.c
    // TODO: 实现（建议先用 GR 对应模块确认 RPC 语义）
}

#pragma mark - L2-结构 | webView_decidePolicyForNavigationAction_decisionHandler_ | 0x6c0c0
// 证据: capture\decompiled-arm64\objc-methods\AntForestManager\webView_decidePolicyForNavigationAction_decisionHandler_.c
- (id)webView:(id)a0 decidePolicyForNavigationAction:(id)a1 decisionHandler:(id)a2 {
    // L2 结构翻译：控制流来自 Ghidra，调用语义待 GR 对照确认
    // 原始伪代码:
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // void AntForestManager::webView_decidePolicyForNavigationAction_decisionHandler_
    //                (ID self,SEL param_2,ID param_3,ID param_4,ID param_5,undefined4 param_6)
    // {
    //   ID IVar1;
    //   ID IVar2;
    //   IVar1 = objc_stub::request(param_4);
    //   IVar2 = objc_stub::URL(IVar1);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   IVar1 = objc_stub::scheme(IVar2);
    //   IVar2 = objc_stub::lowercaseString(IVar1);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   IVar1 = objc_stub::isEqualToString_(IVar2,&cf_http);
    //   if (((IVar1 & 1) == 0) && (IVar1 = objc_stub::isEqualToString_(IVar2,&cf_https), (IVar1 & 1) == 0)
    //      ) {
    //     (**(code **)(param_5 + 0x10))(param_5,0);
    //   }
    //   else {
    //     (**(code **)(param_5 + 0x10))(param_5,1);
    //   }
    //   return;
    // }
    // TODO: 翻译成 ObjC 语句（证据: capture\decompiled-arm64\objc-methods\AntForestManager\webView_decidePolicyForNavigationAction_decisionHandler_.c）
}

@end
