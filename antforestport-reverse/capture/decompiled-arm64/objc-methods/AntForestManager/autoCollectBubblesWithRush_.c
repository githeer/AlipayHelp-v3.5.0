
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* WARNING: Function: _objc_retainBlock replaced with injection: _objc_retain_fixup */
/* Function Stack Size: 0x14 bytes */

void AntForestManager::autoCollectBubblesWithRush_(ID param_1,SEL param_2,bool param_3)

{
  cfstringStruct *pcVar1;
  undefined *puVar2;
  double dVar3;
  bool bVar4;
  uint uVar5;
  ID IVar6;
  ID IVar7;
  ID IVar8;
  ID IVar9;
  dispatch_time_t dVar10;
  undefined8 uVar11;
  long lVar12;
  double extraout_d0;
  double extraout_d0_00;
  double extraout_d0_01;
  double extraout_d0_02;
  double extraout_d0_03;
  double extraout_d0_04;
  double extraout_d0_05;
  double extraout_d0_06;
  uint local_55c;
  ulong local_528;
  ulong local_520;
  ID local_4d8;
  undefined *local_370;
  undefined4 local_368;
  undefined4 local_364;
  code *local_360;
  undefined *local_358;
  undefined8 local_350;
  long local_348;
  undefined *local_340;
  undefined4 local_338;
  undefined4 local_334;
  code *local_330;
  undefined *local_328;
  undefined8 local_320;
  undefined *local_318;
  undefined4 local_310;
  undefined4 local_30c;
  code *local_308;
  undefined *local_300;
  undefined8 local_2f8;
  undefined *local_2f0;
  undefined4 local_2e8;
  undefined4 local_2e4;
  code *local_2e0;
  undefined *local_2d8;
  undefined8 local_2d0;
  undefined **local_2c8;
  undefined *local_2c0;
  undefined4 local_2b8;
  undefined4 local_2b4;
  code *local_2b0;
  undefined *local_2a8;
  undefined8 local_2a0;
  long local_298;
  undefined *local_290;
  undefined4 local_288;
  undefined4 local_284;
  code *local_280;
  undefined *local_278;
  undefined8 local_270;
  long local_268;
  undefined *local_260;
  undefined4 local_258;
  undefined4 local_254;
  code *local_250;
  undefined *local_248;
  undefined8 local_240;
  long local_238;
  byte local_229;
  ID local_228;
  undefined *local_220;
  undefined4 local_218;
  undefined4 local_214;
  code *local_210;
  undefined *local_208;
  undefined8 local_200;
  long local_1f8;
  byte local_1e9;
  ID local_1e8;
  byte local_1d9;
  ID local_1d8;
  byte local_1cb;
  undefined1 local_1ca;
  byte local_1c9;
  ID local_1c8;
  byte local_1bb;
  byte local_1ba;
  byte local_1b9;
  ID local_1b8;
  long local_1b0;
  byte local_1a1;
  ID local_1a0;
  undefined1 auStack_198 [8];
  long local_190;
  long *local_188;
  ID local_158;
  byte local_14a;
  byte local_149;
  ID local_148;
  ID local_140;
  ID local_138;
  ID local_130;
  undefined *local_128;
  undefined4 local_120;
  undefined4 local_11c;
  code *local_118;
  undefined *local_110;
  undefined8 local_108;
  byte local_100;
  double local_f8;
  byte local_e9;
  ID local_e8;
  byte local_d9;
  ID local_d8;
  byte local_b9;
  SEL local_b8;
  ID local_b0;
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_b9 = (byte)param_3;
  local_b8 = param_2;
  local_b0 = param_1;
  checkAndResetTodayEnergyIfNeeded(param_1);
  objc_stub::probeAndRestoreBridges(local_b0);
  local_d9 = 0;
  local_e9 = 0;
  IVar6 = objc_stub::enableAutoCollect(local_b0);
  bVar4 = true;
  if ((IVar6 & 1) != 0) {
    local_d8 = objc_stub::jsBridge(local_b0);
    local_d9 = 1;
    bVar4 = false;
    if (local_d8 == 0) {
      local_e8 = objc_stub::oceanBridge(local_b0);
      local_e9 = 1;
      bVar4 = local_e8 == 0;
    }
  }
  if ((local_e9 & 1) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_e8);
  }
  if ((local_d9 & 1) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_d8);
  }
  IVar6 = local_b0;
  puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
  if (bVar4) {
    objc_stub::enableAutoCollect(local_b0);
    IVar7 = objc_stub::jsBridge(local_b0);
    IVar8 = objc_stub::oceanBridge(local_b0);
    IVar9 = NSString::stringWithFormat_((ID)puVar2,&::cf_e);
    objc_stub::recordStage_(IVar6);
    (*(code *)PTR__objc_release_00124188)(IVar9);
    (*(code *)PTR__objc_release_00124188)(IVar8);
    (*(code *)PTR__objc_release_00124188)(IVar7);
  }
  else {
    objc_stub::collectMaturedWaitingBubbles(local_b0);
    IVar6 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    NSDate::timeIntervalSince1970(IVar6);
    (*(code *)PTR__objc_release_00124188)(IVar6);
    local_f8 = extraout_d0;
    IVar6 = objc_stub::isScanRunning(local_b0);
    if ((IVar6 & 1) != 0) {
      objc_stub::lastScanStartTime(local_b0);
      dVar3 = local_f8;
      if ((extraout_d0_00 <= 0.0) ||
         (objc_stub::lastScanStartTime(local_b0), dVar3 - extraout_d0_01 <= 30.0)) {
        objc_stub::recordStage_(local_b0,&::cf_e);
        goto LAB_000ad89c;
      }
      objc_stub::recordStage_(local_b0,&::cf_e);
      objc_stub::setIsScanRunning_(local_b0,0);
      _takeLookRunning = 0;
      _takeLookWaitingForFriend = 0;
      _takeLookCurrentFriendId = 0;
      _selfPriorityPending = 0;
    }
    objc_stub::lastPkInteractionTime(local_b0);
    dVar3 = local_f8;
    if ((extraout_d0_02 <= 0.0) ||
       (objc_stub::lastPkInteractionTime(local_b0), 8.0 <= dVar3 - extraout_d0_03)) {
      objc_stub::setLastScanStartTime_(local_b0,local_f8);
      objc_stub::setIsScanRunning_(local_b0,1);
      local_130 = _objc_alloc_init(PTR__OBJC_CLASS___NSDateFormatter_00141728);
      IVar6 = NSLocale::localeWithLocaleIdentifier_
                        ((ID)PTR__OBJC_CLASS___NSLocale_00141870,&cf_en_US_POSIX);
      objc_stub::setLocale_(local_130);
      (*(code *)PTR__objc_release_00124188)(IVar6);
      objc_stub::setDateFormat_(local_130,&cf_HH_mm);
      IVar6 = local_130;
      IVar7 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
      local_138 = objc_stub::stringFromDate_(IVar6);
      (*(code *)PTR__objc_release_00124188)(IVar7);
      local_149 = 0;
      IVar6 = objc_stub::length(local_138);
      if (IVar6 < 5) {
        local_4d8 = 0xffffffffffffffff;
      }
      else {
        local_148 = objc_stub::substringFromIndex_(local_138,IVar6 - 5,3);
        local_149 = 1;
        local_4d8 = objc_stub::integerValue(local_148);
      }
      if ((local_149 & 1) != 0) {
        (*(code *)PTR__objc_release_00124188)(local_148);
      }
      local_140 = local_4d8;
      local_14a = true;
      if ((local_b9 & 1) == 0) {
        IVar6 = objc_stub::hasPrefix_(local_138,&cf_07_);
        local_14a = false;
        if (((IVar6 & 1) != 0) && (local_14a = false, -1 < (long)local_140)) {
          local_14a = (long)local_140 < 0x24;
        }
      }
      _oceanCleanedInCurrentRound = 0;
      _oceanPlanLoggedThisRound = 0;
      _oceanRunning = 0;
      _oceanCurrentUserId = 0;
      _oceanRequestToken = _oceanRequestToken + 1;
      IVar7 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
      IVar6 = _lastCollectStartedAt;
      _lastCollectStartedAt = IVar7;
      (*(code *)PTR__objc_release_00124188)(IVar6);
      _collectionCycle = _collectionCycle + 1;
      objc_stub::setLastRankFetchedIndex_(local_b0,0);
      _sVitalityAutoRefreshRounds = 0;
      _initDailyTaskCache();
      uVar11 = (*(code *)PTR__objc_retain_00124190)(local_b0);
      _objc_sync_enter();
      if (_gVitalityTaskRetryCounts != 0) {
        objc_stub::removeAllObjects(_gVitalityTaskRetryCounts);
      }
      if (_gFarmTaskRetryCounts != 0) {
        objc_stub::removeAllObjects(_gFarmTaskRetryCounts);
      }
      _memset(auStack_198,0,0x40);
      IVar6 = objc_stub::allObjects(_gDailyFailedTasks);
      local_520 = objc_stub::countByEnumeratingWithState_objects_count_
                            (IVar6,auStack_198,auStack_a8,0x10);
      if (local_520 != 0) {
        lVar12 = *local_188;
        local_528 = 0;
        do {
          do {
            if (*local_188 - lVar12 != 0) {
              _objc_enumerationMutation(*local_188 - lVar12,IVar6);
            }
            local_158 = *(ID *)(local_190 + local_528 * 8);
            local_1a1 = 0;
            IVar7 = objc_stub::lowercaseString(local_158);
            IVar8 = objc_stub::containsString_(IVar7,&cf_taobao);
            local_55c = 1;
            if ((IVar8 & 1) == 0) {
              local_1a0 = objc_stub::lowercaseString(local_158);
              local_1a1 = 1;
              IVar8 = objc_stub::containsString_(local_1a0,&cf_tb_);
              local_55c = (uint)IVar8;
            }
            if ((local_1a1 & 1) != 0) {
              (*(code *)PTR__objc_release_00124188)(local_1a0);
            }
            (*(code *)PTR__objc_release_00124188)(IVar7);
            if ((local_55c & 1) != 0) {
              objc_stub::removeObject_(_gDailyFailedTasks,local_158);
            }
            local_528 = local_528 + 1;
          } while (local_528 < local_520);
          local_520 = objc_stub::countByEnumeratingWithState_objects_count_
                                (IVar6,auStack_198,auStack_a8,0x10);
          local_528 = 0;
        } while (local_520 != 0);
      }
      (*(code *)PTR__objc_release_00124188)(IVar6);
      _objc_sync_exit(uVar11);
      (*(code *)PTR__objc_release_00124188)(uVar11);
      local_1b0 = _collectionCycle;
      local_1b9 = 0;
      IVar6 = objc_stub::enableSelfCollect(local_b0);
      bVar4 = false;
      if ((IVar6 & 1) != 0) {
        local_1b8 = objc_stub::jsBridge(local_b0);
        local_1b9 = 1;
        bVar4 = local_1b8 != 0;
      }
      _selfPriorityPending = bVar4;
      if ((local_1b9 & 1) != 0) {
        (*(code *)PTR__objc_release_00124188)(local_1b8);
      }
      _selfPriorityCycle = local_1b0;
      objc_stub::removeAllObjects(_deferredFriendRankIds);
      _deferredRankedFriendIds = 0;
      uVar11 = (*(code *)PTR__objc_retain_00124190)(local_b0);
      _objc_sync_enter();
      objc_stub::removeAllObjects(_pendingCollectBubbles);
      if (_sDoubleCollectCheckedUsers == 0) {
        IVar7 = NSMutableSet::set((ID)PTR__OBJC_CLASS___NSMutableSet_001418d8);
        IVar6 = _sDoubleCollectCheckedUsers;
        _sDoubleCollectCheckedUsers = IVar7;
        (*(code *)PTR__objc_release_00124188)(IVar6);
      }
      else {
        objc_stub::removeAllObjects(_sDoubleCollectCheckedUsers);
      }
      _objc_sync_exit(uVar11);
      (*(code *)PTR__objc_release_00124188)(uVar11);
      objc_stub::removeAllObjects(_shieldReportedFriendsInRound);
      pcVar1 = &cf__;
      if ((local_14a & 1) == 0) {
        pcVar1 = &cf__gnkbc;
      }
      objc_stub::recordStage_(local_b0,pcVar1);
      IVar6 = UIApplication::sharedApplication((ID)PTR__OBJC_CLASS___UIApplication_00141890);
      IVar7 = UIApplication::applicationState(IVar6);
      (*(code *)PTR__objc_release_00124188)(IVar6);
      local_1c9 = 0;
      bVar4 = true;
      local_1ba = IVar7 != 0;
      if (_autoCollectBubblesWithRush__lastRankFetchedDate != 0) {
        local_1c8 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
        local_1c9 = 1;
        NSDate::timeIntervalSinceDate_(local_1c8,_autoCollectBubblesWithRush__lastRankFetchedDate);
        bVar4 = 120.0 < extraout_d0_04;
      }
      if ((local_1c9 & 1) != 0) {
        (*(code *)PTR__objc_release_00124188)(local_1c8);
      }
      local_1bb = bVar4;
      objc_stub::lastPkInteractionTime(local_b0);
      local_1ca = false;
      if (0.0 < extraout_d0_05) {
        objc_stub::lastPkInteractionTime(local_b0);
        local_1ca = local_f8 - extraout_d0_06 < 25.0;
      }
      local_1d9 = 0;
      bVar4 = false;
      if ((!(bool)local_1ca) && (bVar4 = true, (local_14a & 1) == 0)) {
        local_1d8 = objc_stub::friendsRank(local_b0);
        local_1d9 = 1;
        IVar6 = objc_stub::count(local_1d8);
        bVar4 = true;
        if ((IVar6 != 0) &&
           ((bVar4 = false, (local_1bb & 1) != 0 && (bVar4 = true, (local_1ba & 1) == 0)))) {
          IVar6 = objc_stub::enableAutoRevive(local_b0);
          bVar4 = false;
          if ((IVar6 & 1) != 0) {
            uVar5 = _isWithinReviveHours();
            bVar4 = false;
            if ((uVar5 & 1) != 0) {
              lVar12 = _reviveDailyCount();
              bVar4 = lVar12 < 6;
            }
          }
        }
      }
      if ((local_1d9 & 1) != 0) {
        (*(code *)PTR__objc_release_00124188)(local_1d8);
      }
      local_1e9 = 0;
      local_1cb = bVar4;
      IVar6 = objc_stub::enableAutoCollect(local_b0);
      bVar4 = false;
      if (((IVar6 & 1) != 0) && (bVar4 = false, (local_1cb & 1) != 0)) {
        local_1e8 = objc_stub::jsBridge(local_b0);
        local_1e9 = 1;
        bVar4 = local_1e8 != 0;
      }
      if ((local_1e9 & 1) != 0) {
        (*(code *)PTR__objc_release_00124188)(local_1e8);
      }
      if (bVar4) {
        IVar7 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
        IVar6 = _autoCollectBubblesWithRush__lastRankFetchedDate;
        _autoCollectBubblesWithRush__lastRankFetchedDate = IVar7;
        (*(code *)PTR__objc_release_00124188)(IVar6);
        if ((local_14a & 1) == 0) {
          dVar10 = _dispatch_time(0,150000000);
          puVar2 = PTR___dispatch_main_q_00124240;
          local_220 = PTR___NSConcreteStackBlock_00124210;
          local_218 = 0xc2000000;
          local_214 = 0;
          local_210 = ___47__AntForestManager_autoCollectBubblesWithRush___block_invoke_1993;
          local_208 = &___block_descriptor_48_e8_32s_e5_v8__0l;
          local_200 = (*(code *)PTR__objc_retain_00124190)(local_b0);
          local_1f8 = local_1b0;
          _dispatch_after(dVar10,puVar2,&local_220);
          (*(code *)PTR__objc_release_00124188)(puVar2);
          local_200 = 0;
        }
        else {
          objc_stub::queryTotalRank(local_b0);
        }
      }
      local_229 = 0;
      IVar6 = objc_stub::enableSelfCollect(local_b0);
      bVar4 = false;
      if ((IVar6 & 1) != 0) {
        local_228 = objc_stub::jsBridge(local_b0);
        local_229 = 1;
        bVar4 = local_228 != 0;
      }
      if ((local_229 & 1) != 0) {
        (*(code *)PTR__objc_release_00124188)(local_228);
      }
      if (bVar4) {
        _dispatch_async(_globalSerialQueueQuery,&___block_literal_global_1994);
      }
      IVar6 = objc_stub::jsBridge(local_b0);
      (*(code *)PTR__objc_release_00124188)();
      if (IVar6 == 0) {
        dVar10 = _dispatch_time(0,5000000000);
        puVar2 = PTR___dispatch_main_q_00124240;
        local_2c0 = PTR___NSConcreteStackBlock_00124210;
        local_2b8 = 0xc2000000;
        local_2b4 = 0;
        local_2b0 = ___47__AntForestManager_autoCollectBubblesWithRush___block_invoke_5;
        local_2a8 = &___block_descriptor_48_e8_32s_e5_v8__0l;
        local_2a0 = (*(code *)PTR__objc_retain_00124190)(local_b0);
        local_298 = local_1b0;
        _dispatch_after(dVar10,puVar2,&local_2c0);
        (*(code *)PTR__objc_release_00124188)(puVar2);
        local_2a0 = 0;
      }
      else if ((_selfPriorityPending & 1) == 0) {
        dVar10 = _dispatch_time(0,350000000);
        puVar2 = PTR___dispatch_main_q_00124240;
        local_290 = PTR___NSConcreteStackBlock_00124210;
        local_288 = 0xc2000000;
        local_284 = 0;
        local_280 = ___47__AntForestManager_autoCollectBubblesWithRush___block_invoke_4;
        local_278 = &___block_descriptor_48_e8_32s_e5_v8__0l;
        local_270 = (*(code *)PTR__objc_retain_00124190)(local_b0);
        local_268 = local_1b0;
        _dispatch_after(dVar10,puVar2,&local_290);
        (*(code *)PTR__objc_release_00124188)(puVar2);
        local_270 = 0;
      }
      else {
        dVar10 = _dispatch_time(0,2500000000);
        puVar2 = PTR___dispatch_main_q_00124240;
        local_260 = PTR___NSConcreteStackBlock_00124210;
        local_258 = 0xc2000000;
        local_254 = 0;
        local_250 = ___47__AntForestManager_autoCollectBubblesWithRush___block_invoke_3;
        local_248 = &___block_descriptor_48_e8_32s_e5_v8__0l;
        local_240 = (*(code *)PTR__objc_retain_00124190)(local_b0);
        local_238 = local_1b0;
        _dispatch_after(dVar10,puVar2,&local_260);
        (*(code *)PTR__objc_release_00124188)(puVar2);
        local_240 = 0;
      }
      local_2f0 = PTR___NSConcreteStackBlock_00124210;
      local_2e8 = 0xc2000000;
      local_2e4 = 0;
      local_2e0 = ___47__AntForestManager_autoCollectBubblesWithRush___block_invoke_6;
      local_2d8 = &___block_descriptor_40_e8_32s_e5_v8__0l;
      local_2d0 = (*(code *)PTR__objc_retain_00124190)(local_b0);
      local_2c8 = &local_2f0;
      if ((local_14a & 1) == 0) {
        dVar10 = _dispatch_time(0,3000000000);
        puVar2 = PTR___dispatch_main_q_00124240;
        local_340 = PTR___NSConcreteStackBlock_00124210;
        local_338 = 0xc2000000;
        local_334 = 0;
        local_330 = ___47__AntForestManager_autoCollectBubblesWithRush___block_invoke_2007;
        local_328 = &___block_descriptor_40_e8_32bs_e5_v8__0l;
        local_320 = (*(code *)PTR__objc_retain_00124190)(local_2c8);
        _dispatch_after(dVar10,puVar2,&local_340);
        (*(code *)PTR__objc_release_00124188)(puVar2);
        local_320 = 0;
      }
      else {
        objc_stub::recordStage_(local_b0,&cf__);
        dVar10 = _dispatch_time(0,25000000000);
        puVar2 = PTR___dispatch_main_q_00124240;
        local_318 = PTR___NSConcreteStackBlock_00124210;
        local_310 = 0xc2000000;
        local_30c = 0;
        local_308 = ___47__AntForestManager_autoCollectBubblesWithRush___block_invoke_7;
        local_300 = &___block_descriptor_40_e8_32bs_e5_v8__0l;
        local_2f8 = (*(code *)PTR__objc_retain_00124190)(local_2c8);
        _dispatch_after(dVar10,puVar2,&local_318);
        (*(code *)PTR__objc_release_00124188)(puVar2);
        local_2f8 = 0;
      }
      dVar10 = _dispatch_time(0,35000000000);
      puVar2 = PTR___dispatch_main_q_00124240;
      local_370 = PTR___NSConcreteStackBlock_00124210;
      local_368 = 0xc2000000;
      local_364 = 0;
      local_360 = ___47__AntForestManager_autoCollectBubblesWithRush___block_invoke_2_2008;
      local_358 = &___block_descriptor_48_e8_32s_e5_v8__0l;
      local_350 = (*(code *)PTR__objc_retain_00124190)(local_b0);
      local_348 = local_1b0;
      _dispatch_after(dVar10,puVar2,&local_370);
      (*(code *)PTR__objc_release_00124188)(puVar2);
      IVar6 = local_b0;
      IVar7 = objc_stub::failedTimes(local_b0);
      objc_stub::setFailedTimes_(IVar6,(ulong)((int)IVar7 + 1));
      local_350 = 0;
      local_2c8 = (undefined **)0x0;
      local_2d0 = 0;
      local_138 = 0;
      local_130 = 0;
    }
    else {
      objc_stub::recordStage_(local_b0,&::cf_e);
      dVar10 = _dispatch_time(0,5000000000);
      puVar2 = PTR___dispatch_main_q_00124240;
      local_128 = PTR___NSConcreteStackBlock_00124210;
      local_120 = 0xc2000000;
      local_11c = 0;
      local_118 = ___47__AntForestManager_autoCollectBubblesWithRush___block_invoke;
      local_110 = &___block_descriptor_41_e8_32s_e5_v8__0l;
      local_108 = (*(code *)PTR__objc_retain_00124190)(local_b0);
      local_100 = local_b9 & 1;
      _dispatch_after(dVar10,puVar2,&local_128);
      (*(code *)PTR__objc_release_00124188)(puVar2);
      local_108 = 0;
    }
  }
LAB_000ad89c:
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return;
}

